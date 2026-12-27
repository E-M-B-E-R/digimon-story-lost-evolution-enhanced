#!/usr/bin/env python3
"""Build a ROM from the asm/ sources.

Also applies the code in src/ (hooks.py), the event scripts (script_asm.py), the game text (text_data.py) and every
data/*.txt table.

Some bytes can be edited in more than one place (a table in data/ is also `.word`s in asm/, a gift is also a
script operand).  Each source is compared with the original ROM: the edited one wins over the unedited one,
and two different edits of the same place stop the build.

Usage: build_asm.py <base.nds> <out.nds> [asm_dir]

Every module (arm9, overlay9_NNNN) is reassembled from its listing and written back
into the base ROM; modules whose bytes did not change are left untouched, so an
unmodified tree reproduces the original ROM exactly.

Editing rules
  * `.word` / `.hword` / `.byte` lines: just change the value.
  * Instruction lines carry the original encoding after the address
    (`; 02000220 0bdf`).  To change an instruction, edit its text and DELETE the
    hex bytes (keep `; 02000220`).  The line is then assembled with keystone.
  * Inside a function, lines may be added (without `; address`), deleted and moved.  The function is then laid
    out again and moved to free space if it no longer fits (relocate.py).
  * Labels (`Name::`, `.loc_XXXXXXXX`) may be used as operands of edited lines.
"""
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import armasm  # noqa: E402
import relocate  # noqa: E402
from rompatch import Rom  # noqa: E402
import data_text  # noqa: E402
import gifts  # noqa: E402
import graphics  # noqa: E402
import sound  # noqa: E402
import item_gifts  # noqa: E402
import map_data  # noqa: E402
import script_asm  # noqa: E402
import species_data  # noqa: E402
import enemy_data  # noqa: E402
import item_data  # noqa: E402
import text_data  # noqa: E402
import skill_data  # noqa: E402
import checks  # noqa: E402
import shop_data  # noqa: E402
import quest_data  # noqa: E402
import item_effect_data  # noqa: E402
import evolution_data  # noqa: E402
import evolution_req_data  # noqa: E402
import battles  # noqa: E402

INSN = re.compile(r"^\s+(\S+)(?:\s+(.*?))?\s*; ([0-9A-F]{8})(?: ([0-9a-f]+))?$")
DATA = {".word": 4, ".hword": 2, ".byte": 1}
LABEL = re.compile(r"^(\.?[A-Za-z_][\w.]*)::?$")
IDENT = re.compile(r"\.?[A-Za-z_][\w.]*")


HEAD = re.compile(r"^; (arm|thumb) at 0x([0-9A-F]{8}), 0x([0-9A-F]+) bytes")
WORD_LABEL = re.compile(r"^\.?[A-Za-z_][\w.]*(\s*[+-]\s*\w+)?$")
_PARSED = {}


class Function:
    """A function of the listing and its lines (relocate.Item) in the order of the file."""

    def __init__(self, name, start, size, thumb, where):
        self.name, self.start, self.end, self.thumb, self.where = name, start, start + size, thumb, where
        self.items, self.new, self.mixed = [], False, False

    def reshaped(self):
        """True if lines were added, removed or moved."""
        if self.new:
            return True
        pos = self.start
        for i in self.items:
            if i.addr != pos:
                return True
            if i.data:
                pos += DATA[i.mn]
            elif i.raw:
                pos += len(i.raw)
            elif not self.thumb:
                if "=" in i.op:             # ldr rN, =value needs room for the value
                    return True
                pos += 4
            else:
                pos += 4 if i.mn in ("bl", "blx") and i.op not in relocate.REGS else 2
        return pos != self.end


class Module:
    """pieces: addr -> bytes | ('asm', mnemonic, operands, thumb, where); labels: name -> addr; thumb: addr -> bool for code"""

    def __init__(self, moddir):
        files = sorted(os.path.join(d, f) for d, _, fs in os.walk(moddir) for f in fs if f.endswith(".s"))
        self.pieces, self.labels, self.thumb, self.functions = {}, {}, {}, []
        for path in files:
            self.read(path)

    def read(self, path):
        pieces, pending, waiting = self.pieces, [], []      # labels for the next address; labels for the next line
        thumb, name, func = False, None, None
        for ln, line in enumerate(open(path), 1):
            line = line.rstrip("\n")
            m = INSN.match(line)
            if not m:
                s = line.strip()
                if not s or s == ".text" or s.startswith(".include"):
                    continue
                if s[0] == ";":
                    h = HEAD.match(s)
                    if h and name:
                        func = Function(name, int(h.group(2), 16), int(h.group(3), 16), h.group(1) == "thumb", "%s:%d" % (path, ln))
                        self.functions.append(func)
                        name = None
                    continue
                if s in (".thumb", ".arm"):
                    thumb = s == ".thumb"
                    continue
                m = LABEL.match(s.split(";")[0].rstrip())
                if m:
                    pending.append(m.group(1))
                    if s.split(";")[0].rstrip().endswith("::"):
                        name, func, waiting = m.group(1), None, []
                    else:
                        waiting.append(m.group(1))
                    continue
                # a line without an address: new code
                if func is None:
                    sys.exit("%s:%d: '%s' has no `; address`. New lines can only be added inside a function; new functions and "
                             "tables go into src/ (docs/hooks.md)" % (path, ln, s))
                parts = s.split(";")[0].split(None, 1)
                func.items.append(relocate.Item(None, parts[0], parts[1].strip() if len(parts) > 1 else "", None,
                                                "%s:%d" % (path, ln), waiting))
                func.new, waiting = True, []
                continue
            mn, op, addr, raw = m.groups()
            op = op or ""
            a = int(addr, 16)
            for n in pending:
                self.labels[n] = a
            pending = []
            if a in pieces:
                sys.exit("%s:%d: address %s is already used by an earlier line. Delete the `; address` of a copied line"
                         % (path, ln, addr))
            if mn in DATA:
                try:
                    pieces[a] = int(op, 16).to_bytes(DATA[mn], "little")
                except (ValueError, OverflowError):
                    if mn != ".word" or not WORD_LABEL.match(op):
                        sys.exit("%s:%d: %s needs one hexadecimal number from 0x0 to 0x%X, not '%s'"
                                 % (path, ln, mn, 256 ** DATA[mn] - 1, op))
                    pieces[a] = ("asm", mn, op, thumb, "%s:%d" % (path, ln))
            elif raw:
                pieces[a] = bytes.fromhex(raw)
                self.thumb[a] = thumb
            else:
                pieces[a] = ("asm", mn, op, thumb, "%s:%d" % (path, ln))
                self.thumb[a] = thumb
            if func:
                if func.start <= a < func.end:
                    func.items.append(relocate.Item(a, mn, op, pieces[a] if raw else None, "%s:%d" % (path, ln), waiting))
                    func.mixed |= thumb != func.thumb and mn not in DATA
                else:
                    func = None
            waiting = []


def module(moddir):
    if moddir not in _PARSED:
        _PARSED[moddir] = Module(moddir)
    return _PARSED[moddir]


def all_labels(asm_dir):
    """The labels of all ARM9 modules.  Labels with the same name in two overlays have the same address."""
    if asm_dir not in _PARSED:
        _PARSED[asm_dir] = out = {}
        for n in sorted(os.listdir(asm_dir), reverse=True):
            if n == "arm9" or n.startswith("overlay9_"):
                out.update(module(os.path.join(asm_dir, n)).labels)
    return _PARSED[asm_dir]


def parse_module(moddir):
    """Return (pieces, labels).  pieces: addr -> bytes | ('asm', mnemonic, operands, thumb, where)."""
    m = module(moddir)
    return m.pieces, m.labels


def assemble(piece, addr, labels):
    _, mn, op, thumb, where = piece
    op = IDENT.sub(lambda t: "0x%x" % labels[t.group(0)] if t.group(0) in labels else t.group(0), op)
    try:
        return armasm.asm(addr, "%s %s" % (mn, op), thumb)
    except armasm.AsmError as e:
        sys.exit("%s: cannot assemble '%s %s': %s" % (where, mn, op, e))


def build_module(moddir, orig=None, units=None):
    """(base address, bytes).  Functions that changed their length go to the list `units` (relocate.Unit); the bytes
    then hold their original code with the edited numbers."""
    mod = module(moddir)
    pieces, labels = dict(mod.pieces), mod.labels
    if units is not None:
        labels = {**all_labels(os.path.dirname(moddir)), **labels}
    base = pos = min(min(pieces), min((f.start for f in mod.functions), default=1 << 32))
    for f in mod.functions:
        if not f.reshaped():
            continue
        if units is None:
            sys.exit("%s: the length of %s was changed" % (f.where, f.name))
        if f.mixed:
            sys.exit("%s: the length of %s cannot change: it mixes ARM and Thumb code" % (f.where, f.name))
        old = bytearray(orig[f.start - base:f.end - base])
        for i in f.items:
            p = pieces.pop(i.addr, None)
            if i.data and p is not None:
                p = assemble(p, i.addr, labels) if isinstance(p, tuple) else p
                old[i.addr - f.start:i.addr - f.start + len(p)] = p
        pieces[f.start] = bytes(old)
        units.append(relocate.Unit(f.name, os.path.basename(moddir), f.start, f.end - f.start, f.thumb, list(f.items), f.where))
        units[-1].code_follows = f.end in mod.thumb or any(g.start == f.end for g in mod.functions)
    out, order = bytearray(), sorted(pieces)
    for k, a in enumerate(order):
        if a != pos:
            sys.exit("%s: the line for address %08X is missing or cannot be read (the next one is %08X). Lines outside of "
                     "functions must keep their `; address`" % (moddir, pos, a) if a > pos else
                     "%s: the line at %08X overlaps the one before it" % (moddir, a))
        p = pieces[a]
        if isinstance(p, tuple):
            where = p[4]
            p = assemble(p, a, labels)
            size = order[k + 1] - a if k + 1 < len(order) else len(p)
            if len(p) != size:
                sys.exit("%s: edited instruction at 0x%08X is %d bytes, original slot is %d" % (where, a, len(p), size))
        out += p
        pos += len(p)
    return base, bytes(out)


def diff_words(a, b, base):
    """Addresses of the 4-byte words that differ between two equally long images."""
    out = []
    for p in range(0, len(a), 4096):
        if a[p:p + 4096] != b[p:p + 4096]:
            out += [base + o for o in range(p, min(p + 4096, len(a)), 4) if a[o:o + 4] != b[o:o + 4]]
    return out


def find_line(moddir, addr):
    """"path:line" of the listing line(s) that hold the word at `addr`."""
    want = re.compile("; (%s)( |$)" % "|".join("%08X" % (addr + i) for i in range(4)))
    for d, _, fs in os.walk(moddir):
        for f in sorted(fs):
            if f.endswith(".s"):
                for n, line in enumerate(open(os.path.join(d, f)), 1):
                    if want.search(line):
                        return "%s:%d" % (os.path.join(d, f), n)
    return "%s 0x%08X" % (moddir, addr)


# Tables stored inside a code module, which asm/ also lists as raw words
MODULE_TABLES = [(enemy_data, "enemies"), (item_data, "items"), (skill_data, "skills"),
                 (item_effect_data, "item_effects"), (shop_data, "shops"), (evolution_data, "evolution"),
                 (evolution_req_data, "evolution_requirements"), (species_data, "species"), (map_data, "maps")]

RECORD_TABLES = (enemy_data, item_data, skill_data, item_effect_data, species_data)   # these can also give warnings

def module_blob(rom, name):
    if name == "arm9":
        return rom.arm9
    oid = int(name.split("_")[1])
    return rom.overlay(next(i for i, o in enumerate(rom.ovl) if o["id"] == oid))


def main(rom_path, out_path, asm_dir="asm"):
    checks.read_rom(rom_path)
    rom = Rom(rom_path)
    changed, warnings, conflicts, units = [], [], [], []
    names = [n for n in sorted(os.listdir(asm_dir)) if os.path.isdir(os.path.join(asm_dir, n))]
    blobs = {n: module_blob(rom, n) for n in names if n == "arm9" or n.startswith("overlay9_")}

    owner = {}  # (module, word address) -> data file that edited it
    for tool, stem in MODULE_TABLES:
        before = {n: bytes(b.data) for n, b in blobs.items()}
        if tool.apply(rom, warnings=warnings) if tool in RECORD_TABLES else tool.apply(rom):
            path = "data/%s.txt" % stem
            changed.append(path)
            for n, b in blobs.items():
                owner.update({(n, a): path for a in diff_words(before[n], b.data, b.base)})

    for name in names:
        moddir = os.path.join(asm_dir, name)
        base, data = build_module(moddir, *((blobs[name].orig, units) if name in blobs else ()))
        if name == "arm7":
            off, size = rom.u32(0x30), rom.u32(0x3C)
            if data != bytes(rom.buf[off:off + size]):
                warnings.append("asm/arm7 is edited, but ARM7 is not rebuilt yet: those edits are NOT in the ROM")
        if name not in blobs:
            continue
        blob = blobs[name]
        if blob.base != base or len(blob.data) != len(data):
            sys.exit("%s: size/base mismatch with the ROM (0x%X/%d vs 0x%X/%d)"
                     % (name, base, len(data), blob.base, len(blob.data)))
        edits = diff_words(blob.orig, data, base)
        for a in edits:
            o = a - base
            new, cur = data[o:o + 4], bytes(blob.data[o:o + 4])
            if cur != new and cur != blob.orig[o:o + 4]:
                conflicts.append("%s: 0x%08X is also edited in %s (asm %s, table %s, original %s)" % (
                    find_line(moddir, a), a, owner.get((name, a), "data/"),
                    *("0x%08X" % int.from_bytes(x, "little") for x in (new, cur, blob.orig[o:o + 4]))))
            blob.data[o:o + 4] = new
        if edits:
            changed.append(name)
    if conflicts:
        sys.exit("\n".join(conflicts[:20]) + "\n%d conflicting word(s): change one of the two files back" % len(conflicts))

    import hooks
    if units:
        changed += [n for n in sorted({u.module for u in units}) if n not in changed]
    if hooks.apply(rom, units=units, asm_dir=asm_dir):
        changed.append("new code" + (", %d bytes in the extra code block" % len(rom.extra) if rom.extra else ""))
    # scripts first: gifts/item_gifts/battles merge into operands of the same script files
    for tool, path in [(data_text, "data/encounters.txt"), (script_asm, "data/scripts"), (gifts, "data/gifts.txt"),
                       (item_gifts, "data/item_gifts.txt"), (battles, "data/battles.txt"),
                       (quest_data, "data/quests.txt")]:
        if tool.apply(rom, warnings=warnings) if tool is script_asm else tool.apply(rom):
            changed.append(path)
    # after evolution_req_data, which regenerates some descriptions: a string edited by hand wins
    if text_data.apply(rom, warnings=warnings):
        changed.append("text")
    pictures = graphics.apply(rom, warnings=warnings)
    if pictures:
        changed.append("graphics (%d)" % pictures)
    songs = sound.apply(rom, warnings=warnings)
    if songs:
        changed.append("sound (%d)" % songs)
    rom.finish(out_path)
    if len(rom.buf) > 0x4000000:
        warnings.append("the ROM is %.1f MB; above 64 MB some flashcards and emulators may refuse it" % (len(rom.buf) / 0x100000))
    print("built %s (modules changed: %s)" % (out_path, ", ".join(changed) or "none"))
    for w in warnings:
        print("WARNING: " + w, file=sys.stderr)


if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    main(*sys.argv[1:4])
