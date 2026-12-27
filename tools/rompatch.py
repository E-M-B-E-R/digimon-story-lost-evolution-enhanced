#!/usr/bin/env python3
"""Apply patch scripts to the ROM and write a new .nds.

Usage: rompatch.py <orig.nds> <out.nds> [patch.py ...]
       (no patch list = every patches/*.py in name order, skipping those with ENABLED = False;
        explicitly listed patches always run)

A patch script defines `apply(rom)`.  `rom` is a Rom (see below):
    rom.arm9                    Blob of the decompressed ARM9 (base 0x02000000)
    rom.overlay(n)              Blob of decompressed overlay n (base from the overlay table)
    rom.extra                   bytearray loaded at EXTRA_BASE at boot; empty unless new code or records are added (add_extra)
    rom.file("MSG/MESPAK03.PAK")  bytearray of a data file (path relative to data/)
    rom.pak("MAP_INFO.PAK")     Pak: .entries[i] is a bytearray, edit in place or assign
    rom.force_rewrite("arm9", 0, ...)  store modules uncompressed even if unchanged
    rom.log(msg)

Blob helpers (addresses are RAM addresses):
    u8/u16/u32(addr), set8/16/32(addr, v), read(addr, n),
    patch(addr, new_bytes, expect=old_bytes)  (refuses to apply if `expect` differs)
    find(bytes) -> list of addresses

Only files that actually changed are written.  Files that still fit are
rewritten in place; larger ones are appended to the end of the ROM and the
FAT/header are repointed.  Behind a big archive, its neighbours move instead if they are smaller.  A patch run with no patches yields the original ROM
byte for byte.  Code (ARM9/overlays) is stored uncompressed when modified.
"""
import glob
import importlib.util
import json
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import pak as pakmod  # noqa: E402
import checks  # noqa: E402
from disasm import blz_decompress  # noqa: E402

ARM9_BASE = 0x02000000
# Extra code block: loaded at boot right after the last overlay, where the game's heap used to start.
EXTRA_BASE = 0x02278380
EXTRA_MAX = 0x20000
BIG_FILE = 0x400000         # files from this size on stay where they are when they grow, if moving what is behind them is cheaper
HEAP_START = 0x02006514     # literal of the SDK's "start of the main memory arena" function, holds EXTRA_BASE


class Blob:
    def __init__(self, data, base):
        self.data = bytearray(data)
        self.orig = bytes(data)  # contents in the unmodified ROM
        self.base = base

    def _o(self, addr, n=1):
        o = addr - self.base
        if o < 0 or o + n > len(self.data):
            raise IndexError("address 0x%08X outside blob" % addr)
        return o

    def read(self, addr, n):
        o = self._o(addr, n)
        return bytes(self.data[o:o + n])

    def u8(self, a): return self.read(a, 1)[0]
    def u16(self, a): return struct.unpack("<H", self.read(a, 2))[0]
    def u32(self, a): return struct.unpack("<I", self.read(a, 4))[0]

    def write(self, addr, b):
        o = self._o(addr, len(b))
        self.data[o:o + len(b)] = b

    def set8(self, a, v): self.write(a, struct.pack("<B", v))
    def set16(self, a, v): self.write(a, struct.pack("<H", v))
    def set32(self, a, v): self.write(a, struct.pack("<I", v))

    def patch(self, addr, new, expect=None):
        if expect is not None and self.read(addr, len(expect)) != bytes(expect):
            raise ValueError("patch at 0x%08X: expected %s, found %s" % (
                addr, bytes(expect).hex(), self.read(addr, len(expect)).hex()))
        self.write(addr, bytes(new))

    def find(self, pat):
        out, i = [], self.data.find(pat)
        while i >= 0:
            out.append(self.base + i)
            i = self.data.find(pat, i + 1)
        return out


class _Lazy:
    """List whose items are made when first used: an archive can hold thousands of compressed entries."""

    def __init__(self, n, load):
        self.n, self.load, self.loaded = n, load, {}

    def _index(self, i):
        if not -self.n <= i < self.n:
            raise IndexError("entry %d of %d" % (i, self.n))
        return i % self.n

    def __len__(self):
        return self.n

    def __getitem__(self, i):
        i = self._index(i)
        if i not in self.loaded:
            self.loaded[i] = self.load(i)
        return self.loaded[i]

    def __setitem__(self, i, v):
        self.loaded[self._index(i)] = v


class Pak:
    def __init__(self, raw):
        self.raw = raw
        ents = pakmod.entries(raw)
        self.flags = [e[3] for e in ents]
        self.orig = _Lazy(len(ents), lambda i: bytes(pakmod.read_entry(raw, ents[i])))
        self.entries = _Lazy(len(ents), lambda i: bytearray(self.orig[i]))
        self.count = len(ents)              # entries of the game; add() puts new ones after them

    def changed(self, i):
        return i in self.entries.loaded and bytes(self.entries[i]) != self.orig[i]

    def add(self, data=b"", like=0):
        """Add an entry, stored the way entry `like` is; returns its number."""
        i = len(self.orig)
        self.flags.append(self.flags[like])
        self.orig.n = self.entries.n = i + 1
        self.orig[i], self.entries[i] = bytes(data), bytearray(data)
        return i

    def dirty(self):
        return len(self.orig) > self.count or any(self.changed(i) for i in self.entries.loaded)

    def build(self):
        ents = pakmod.entries(self.raw)
        items = []
        for i, ent in enumerate(ents + [None] * (len(self.orig) - self.count)):
            if ent is None or self.changed(i):
                items.append(("new", (bytes(self.entries[i]), not self.flags[i] & pakmod.RAW)))
            else:
                items.append(("keep", ent))
        # Unchanged entries keep their original stored bytes (exact LZSS stream).
        hdr = 0x10 + 16 * len(items)
        body = bytearray()
        table = []
        for kind, v in items:
            off = hdr + len(body)
            if kind == "keep":
                _, size, stored, flags = v
                body += self.raw[v[0]:v[0] + stored]
                table.append((off, size, stored, flags))
            else:
                data, comp = v
                if comp:
                    z = pakmod.lzss_encode(data)
                    st = struct.pack("<I", len(z)) + z
                    table.append((off, len(data), len(st), 0))
                else:
                    st = data
                    table.append((off, len(data), len(st), pakmod.RAW))
                body += st
            body += b"\0" * (-len(body) % 4)
        out = bytearray(struct.pack("<I4s8x", len(items), b"2.01"))
        for t in table:
            out += struct.pack("<IIII", *t)
        return bytes(out + body)


def crc16(data, crc=0xFFFF):
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc


class Rom:
    def __init__(self, path, extracted=None):
        self.buf = bytearray(open(path, "rb").read())
        self.orig_size = len(self.buf)
        ex = extracted or os.path.join(ROOT, "extracted")
        m = json.load(open(os.path.join(ex, "manifest.json")))
        self.paths = {f["path"][5:]: f["id"] for f in m["files"] if "path" in f}
        self.ovl_files = {}
        self.fat_off = self.u32(0x48)
        self.y9_off = self.u32(0x50)
        self.n_ovl = self.u32(0x54) // 32
        self.ovl = []
        for i in range(self.n_ovl):
            oid, ram, rsz, bss, a, b, fid, comp = struct.unpack_from("<8I", self.buf, self.y9_off + i * 32)
            self.ovl.append(dict(id=oid, ram=ram, fid=fid, comp=comp))
        self._arm9 = None
        self.extra = bytearray()
        self._force = set()
        self._ovl_blobs = {}
        self._files = {}
        self._paks = {}
        self.free = []                      # places in the ROM that files left
        self.messages = []
        self.relocated = []                 # functions that were laid out again (hooks.py)

    def u32(self, o):
        return struct.unpack_from("<I", self.buf, o)[0]

    def log(self, msg):
        self.messages.append(msg)
        print("  " + msg)

    # --- accessors -------------------------------------------------------
    @property
    def arm9(self):
        if self._arm9 is None:
            off, size = self.u32(0x20), self.u32(0x2C)
            comp = bytes(self.buf[off:off + size])
            self._arm9_footer = bytes(self.buf[off + size:off + size + 12])
            self._arm9_comp = comp
            data = blz_decompress(comp) if self._is_arm9_compressed(comp) else comp
            self._arm9 = Blob(data, ARM9_BASE)
            self._arm9_orig = bytes(data)
        return self._arm9

    @staticmethod
    def _module_params(data):
        i = data.find(struct.pack("<I", 0x2106C0DE))
        return i - 0x1C if i > 0 else None

    def _is_arm9_compressed(self, data):
        mp = self._module_params(data)
        return mp is not None and struct.unpack_from("<I", data, mp + 0x10)[0] != 0

    def overlay(self, n):
        if n not in self._ovl_blobs:
            o = self.ovl[n]
            s, e = struct.unpack_from("<II", self.buf, self.fat_off + o["fid"] * 8)
            raw = bytes(self.buf[s:e])
            data = blz_decompress(raw) if o["comp"] >> 24 else raw
            self._ovl_blobs[n] = (Blob(data, o["ram"]), bytes(data))
        return self._ovl_blobs[n][0]

    def _fid(self, rel):
        return self.paths[rel]

    def file(self, rel):
        if rel not in self._files:
            s, e = struct.unpack_from("<II", self.buf, self.fat_off + self._fid(rel) * 8)
            data = bytearray(self.buf[s:e])
            self._files[rel] = (data, bytes(data))
        return self._files[rel][0]

    def pak(self, rel):
        if rel not in self._paks:
            s, e = struct.unpack_from("<II", self.buf, self.fat_off + self._fid(rel) * 8)
            self._paks[rel] = Pak(bytes(self.buf[s:e]))
        return self._paks[rel]

    def add_extra(self, data, align=4):
        """Put new data or code into memory that is always there; returns its address."""
        self.extra += bytes(-len(self.extra) % align)
        addr = EXTRA_BASE + len(self.extra)
        self.extra += data
        if len(self.extra) > EXTRA_MAX:
            sys.exit("the extra code block is full: new records and new code need %d bytes, it holds %d" % (len(self.extra), EXTRA_MAX))
        return addr

    def places(self, addr):
        """Where the ARM9 word that was at `addr` is now: functions of asm/ may have moved.  Empty if it is gone."""
        out = [addr]
        for r in self.relocated:
            if r["module"] == "arm9":
                if r["start"] <= addr < r["end"]:
                    out = [] if r["gone"](addr) else out
                    if not r["copies"].get(addr):
                        return []
                out = out + r["copies"].get(addr, [])
        return out

    def code_word(self, addr):
        """A word of the ARM9 code, or of the extra code block."""
        if addr >= EXTRA_BASE:
            return struct.unpack_from("<I", self.extra, addr - EXTRA_BASE)[0]
        return self.arm9.u32(addr)

    def set_code_word(self, addr, value):
        if addr >= EXTRA_BASE:
            struct.pack_into("<I", self.extra, addr - EXTRA_BASE, value)
        else:
            self.arm9.set32(addr, value)

    def patch_word(self, addr, value):
        """Change a word of the ARM9 code after the edits of asm/ are in; stops if one of them is at the same place."""
        old = struct.unpack_from("<I", self.arm9.orig, addr - ARM9_BASE)[0]
        places = self.places(addr)
        if not places or any(self.code_word(a) not in (old, value) for a in places):
            sys.exit("asm/arm9 or src/ changes the word at 0x%08X, which new records of data/ or sound/ need too" % addr)
        for a in places:
            self.set_code_word(a, value)

    def memory(self, addr, size):
        """Bytes at an address of a built ROM's ARM9 image or of its extra code block."""
        body = bytes(self.arm9.data)
        start, end, at = struct.unpack_from("<3I", body, self._module_params(body) - 4)
        at -= ARM9_BASE
        for o in range(start - ARM9_BASE, end - ARM9_BASE, 12):
            ram, n = struct.unpack_from("<2I", body, o)
            if ram <= addr < ram + n:
                return body[at + addr - ram:at + addr - ram + size]
            at += n
        return body[addr - ARM9_BASE:addr - ARM9_BASE + size]

    def force_rewrite(self, *names):
        """Store these modules uncompressed even if unchanged ("arm9", overlay ids).
        Useful as a boot test of the uncompressed-code path."""
        for n in names:
            (self.arm9 if n == "arm9" else self.overlay(n))
            self._force.add(n)

    # --- writing ---------------------------------------------------------
    def _store(self, files):
        """Write the new contents of [(file id, data)]: in place where they fit, else into the space that other
        files left or at the end of the ROM."""
        place = lambda fid: struct.unpack_from("<II", self.buf, self.fat_off + fid * 8)
        rest = []
        for fid, data in sorted(files, key=lambda f: len(f[1])):
            s, e = place(fid)
            if len(data) <= e - s:
                self._put(fid, s, data)
            elif len(data) < BIG_FILE:
                rest.append((fid, data))
                self._release(fid)
        for fid, data in sorted(files, key=lambda f: len(f[1])):
            s, e = place(fid)
            if len(data) > e - s and len(data) >= BIG_FILE:
                if self._make_room(s, e, len(data)):
                    self._put(fid, s, data)
                else:
                    rest.append((fid, data))
                    self._release(fid)
        for fid, data in sorted(rest, key=lambda f: -len(f[1])):
            self._put(fid, self._append(data), data)

    def _put(self, fid, s, data):
        self.buf[s:s + len(data)] = data
        struct.pack_into("<II", self.buf, self.fat_off + fid * 8, s, s + len(data))

    def _release(self, fid):
        """Give up the place of a file that is written elsewhere."""
        s, e = struct.unpack_from("<II", self.buf, self.fat_off + fid * 8)
        struct.pack_into("<II", self.buf, self.fat_off + fid * 8, 0, 0)
        if e > s:
            self.buf[s:e] = b"\xFF" * (e - s)
            e += -e % 4                     # files start at multiples of 4: join neighbours
            for a, b in self.free[:]:
                if a <= e and b >= s:
                    self.free.remove((a, b))
                    s, e = min(a, s), max(b, e)
            self.free.append((s, e))

    def _make_room(self, s, e, size):
        """Move the files behind a big one, if that takes less space than moving the big one."""
        fat = [struct.unpack_from("<II", self.buf, self.fat_off + i * 8) for i in range(self.u32(0x4C) // 8)]
        other = [(self.u32(o), self.u32(n)) for o, n in ((0x20, 0x2C), (0x30, 0x3C), (0x40, 0x44), (0x48, 0x4C), (0x50, 0x54), (0x58, 0x5C))]
        other.append((self.u32(0x68), 0x840))
        behind = [(a, i) for i, (a, b) in enumerate(fat) if b > a and a < s + size and b > e]
        if s + size > len(self.buf) or any(n and a < s + size and a + n > e for a, n in other):
            return False
        if sum(fat[i][1] - fat[i][0] for _, i in behind) >= size:
            return False
        moved = [(i, bytes(self.buf[a:fat[i][1]])) for a, i in sorted(behind)]
        for i, _ in moved:
            self._release(i)
        self.free = [p for a, b in self.free for p in ((a, min(b, s)), (max(a, s + size), b)) if p[1] > p[0]]
        for i, data in moved:
            self._put(i, self._append(data), data)
        return True

    def _append(self, data):
        """Place for data: the smallest free one that is large enough, else the end of the ROM."""
        for a, b in sorted(self.free, key=lambda p: p[1] - p[0]):
            at = a + -a % 0x200
            if at + len(data) <= b:
                self.free.remove((a, b))
                self.free += [p for p in ((a, at), (at + len(data) + -len(data) % 4, b)) if p[1] > p[0]]
                self.buf[at:at + len(data)] = data
                return at
        self.buf += b"\xFF" * (-len(self.buf) % 0x200)
        s = len(self.buf)
        self.buf += data
        return s

    def _with_extra(self, body):
        """Add rom.extra to the ARM9 image as a third autoload block and start the heap after it.

        The start-up code (0x020009FC) copies each block of the autoload list from the end of the image to its
        address, then clears the memory the image occupied beyond its static part.  The list follows the data."""
        if not self.extra:
            return body
        if len(self.extra) > EXTRA_MAX:
            sys.exit("the extra code block is %d bytes, the limit is %d" % (len(self.extra), EXTRA_MAX))
        size = len(self.extra) + -len(self.extra) % 32
        heap = self.places(HEAP_START)              # its function may have moved into the extra block itself
        if not heap or any(self.code_word(a) != EXTRA_BASE for a in heap):
            sys.exit("cannot load the extra code block: the heap start (0x%08X) was edited" % HEAP_START)
        for a in heap:
            if a >= EXTRA_BASE:
                self.set_code_word(a, EXTRA_BASE + size)
        data = bytes(self.extra) + b"\0" * (size - len(self.extra))
        mp = self._module_params(body) - 4         # list start, list end, data start, BSS start, BSS end, ...
        start, end = (a - ARM9_BASE for a in struct.unpack_from("<II", body, mp))
        if end != len(body) or end - start != 24:
            sys.exit("cannot load the extra code block: the autoload list was edited")
        blocks = bytes(body[start:end]) + struct.pack("<3I", EXTRA_BASE, len(data), 0)
        body[start:] = data + blocks
        struct.pack_into("<II", body, mp, ARM9_BASE + start + len(data), ARM9_BASE + len(body))
        for a in heap:
            if a < EXTRA_BASE:
                struct.pack_into("<I", body, a - ARM9_BASE, EXTRA_BASE + size)
        return body

    def finish(self, out):
        changed = []
        if self.extra or (self._arm9 is not None and (
                bytes(self._arm9.data) != self._arm9_orig or "arm9" in self._force)):
            body = self._with_extra(bytearray(self.arm9.data))
            mp = self._module_params(body)
            struct.pack_into("<I", body, mp + 0x10, 0)  # compressed_static_end = 0 -> stored uncompressed
            off = self._append(bytes(body) + self._arm9_footer)
            struct.pack_into("<I", self.buf, 0x20, off)
            struct.pack_into("<I", self.buf, 0x2C, len(body))
            changed.append("arm9")
        files = []
        for n, (blob, orig) in self._ovl_blobs.items():
            if bytes(blob.data) != orig or n in self._force:
                o = self.ovl[n]
                files.append((o["fid"], bytes(blob.data)))
                struct.pack_into("<I", self.buf, self.y9_off + n * 32 + 28, 0)  # not BLZ-compressed
                changed.append("overlay%d" % n)
        edited = [(rel, bytes(data)) for rel, (data, orig) in self._files.items() if bytes(data) != orig]
        edited += [(rel, p.build()) for rel, p in self._paks.items() if p.dirty()]
        self._store(files + [(self._fid(rel), data) for rel, data in edited])
        changed += [rel for rel, _ in edited]
        total = len(self.buf)
        if total != self.orig_size:
            self.buf += b"\xFF" * (-len(self.buf) % 4)
            struct.pack_into("<I", self.buf, 0x80, len(self.buf))
            cap = 0
            while (0x20000 << cap) < len(self.buf):
                cap += 1
            self.buf[0x14] = max(self.buf[0x14], cap)
        if changed:
            struct.pack_into("<H", self.buf, 0x15E, crc16(self.buf[:0x15E]))
        open(out, "wb").write(self.buf)
        return changed


def load_patch(path):
    spec = importlib.util.spec_from_file_location(os.path.basename(path)[:-3], path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def main(argv):
    if len(argv) < 3:
        sys.exit(__doc__)
    src, out = argv[1], argv[2]
    explicit = bool(argv[3:])
    files = argv[3:] or sorted(glob.glob(os.path.join(ROOT, "patches", "*.py")))
    checks.read_rom(src)
    rom = Rom(src)
    for f in files:
        mod = load_patch(f)
        if not explicit and not getattr(mod, "ENABLED", True):
            continue
        print("patch %s" % os.path.basename(f))
        mod.apply(rom)
    changed = rom.finish(out)
    print("wrote %s (%d bytes); changed: %s" % (out, len(rom.buf), ", ".join(changed) or "nothing"))


if __name__ == "__main__":
    main(sys.argv)
