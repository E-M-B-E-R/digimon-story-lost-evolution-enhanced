#!/usr/bin/env python3
"""Make and apply BPS patches: the difference between the original ROM and a hack, to share without sharing the ROM.

    bps.py create <original.nds> <hack.nds> <out.bps> [rom.sha1]   make a patch, then apply it as a check
    bps.py apply <original.nds> <patch.bps> <out.nds>              what a player does (any BPS program works too)

With a rom.sha1 file, `create` refuses any other original, because the patch would only work on that file.
Format: "BPS1", numbers (source size, target size, metadata size), commands, CRC-32 of source, target and patch.
See docs/patching.md.
"""
import hashlib
import os
import struct
import sys
import zlib

SOURCE_READ, TARGET_READ, SOURCE_COPY, TARGET_COPY = range(4)
CHUNK = 4096      # step for comparing the two ROMs in place
BLOCK = 16        # the original of a moved file is indexed in blocks of this size
SHORT = 6         # shortest repeat worth a copy command


def number(n):
    out = bytearray()
    while True:
        x, n = n & 0x7F, n >> 7
        if n == 0:
            out.append(x | 0x80)
            return bytes(out)
        out.append(x)
        n -= 1


def same(a, i, b, j, limit):
    """How many bytes from a[i] and b[j] on are equal, at most `limit`."""
    n, step = 0, 64
    while n < limit:
        k = min(step, limit - n)
        if a[i + n:i + n + k] == b[j + n:j + n + k]:
            n += k
            step = min(step * 4, 1 << 20)
        elif k == 1:
            break
        else:
            step = max(k // 4, 1)
    return n


def nds_files(rom):
    """File id -> (start, end), plus the ARM9 as id -1."""
    fat, size = struct.unpack_from("<II", rom, 0x48)
    out = {i: struct.unpack_from("<II", rom, fat + 8 * i) for i in range(size // 8)}
    off, _, _, n = struct.unpack_from("<4I", rom, 0x20)
    out[-1] = (off, off + n)
    return out


class Writer:
    def __init__(self, source, target):
        self.source, self.target = source, target
        self.out = bytearray(b"BPS1" + number(len(source)) + number(len(target)) + number(0))
        self.pos = self.new = 0
        self.src_rel = self.dst_rel = 0
        self.pending = 0        # start of bytes not written yet

    def command(self, kind, length, data=b""):
        self.out += number((length - 1) << 2 | kind) + data
        self.pos += length

    def flush(self, upto):
        n = upto - self.pending
        if n:
            self.command(TARGET_READ, n, self.target[self.pending:upto])
            self.new += n

    def read_source(self, at, length):
        self.flush(at)
        self.command(SOURCE_READ, length)
        self.pending = at + length

    def copy(self, kind, at, frm, length):
        self.flush(at)
        rel = self.src_rel if kind == SOURCE_COPY else self.dst_rel
        d = frm - rel
        self.command(kind, length, number(abs(d) << 1 | (d < 0)))
        if kind == SOURCE_COPY:
            self.src_rel = frm + length
        else:
            self.dst_rel = frm + length
        self.pending = at + length

    def finish(self):
        self.flush(len(self.target))
        assert self.pos == len(self.target)
        self.out += struct.pack("<II", zlib.crc32(self.source), zlib.crc32(self.target))
        self.out += struct.pack("<I", zlib.crc32(self.out))
        return bytes(self.out)


def changed_ranges(source, target):
    """Parts of the target that differ from the source at the same place, at CHUNK precision."""
    out = []
    for p in range(0, len(target), CHUNK):
        if source[p:p + CHUNK] != target[p:p + CHUNK]:
            if out and out[-1][1] == p:
                out[-1][1] = min(p + CHUNK, len(target))
            else:
                out.append([p, min(p + CHUNK, len(target))])
    return out


def create(source, target):
    """-> (patch, number of bytes stored in it as they are)"""
    w = Writer(source, target)
    old = nds_files(source)
    files = sorted((a, b, i) for i, (a, b) in nds_files(target).items() if b > a)
    cuts = sorted({c for a, b, _ in files for c in (a, b)})
    done = 0
    for lo, hi in changed_ranges(source, target):
        if lo > done:
            w.read_source(done, lo - done)
        edges = [lo] + [c for c in cuts if lo < c < hi] + [hi]
        for a, b in zip(edges, edges[1:]):
            owner = next((i for s, e, i in files if s <= a < e), None)
            encode(w, a, b, old.get(owner, (0, 0)))
        done = hi
    if done < len(target):
        w.read_source(done, len(target) - done)
    return w.finish(), w.new


def encode(w, lo, hi, original):
    """Write target[lo:hi].  `original` is where the same file is in the source."""
    source, target = w.source, w.target
    s, e = original
    index = {}
    for p in range(s, e - BLOCK + 1, BLOCK):
        index.setdefault(source[p:p + BLOCK], p)
    seen, p, shift = {}, lo, None
    while p < hi:
        n = same(source, p, target, p, min(hi, len(source)) - p) if p < len(source) else 0
        if n >= 4:
            w.read_source(p, n)
            p += n
            continue
        best, kind, frm, at = 0, None, 0, p
        if shift is not None and 0 <= p + shift < len(source):     # carry on behind the last copy
            n = same(source, p + shift, target, p, min(hi - p, len(source) - p - shift))
            if n >= SHORT:
                best, kind, frm = n, SOURCE_COPY, p + shift
        if best < 32:
            q = index.get(target[p:p + BLOCK])
            if q is not None:
                n = same(source, q, target, p, min(hi - p, len(source) - q))
                back = 0
                while back < p - w.pending and back < q and source[q - back - 1] == target[p - back - 1]:
                    back += 1
                if n + back > best:
                    best, kind, frm, at = n + back, SOURCE_COPY, q - back, p - back
        key = target[p:p + SHORT]
        if best < 32:
            q = seen.get(key)
            if q is not None:
                n = same(target, q, target, p, hi - p)
                if n > best:
                    best, kind, frm, at = n, TARGET_COPY, q, p
        seen[key] = p
        if best >= SHORT:
            w.copy(kind, at, frm, best)
            if kind == SOURCE_COPY:
                shift = frm - at
            for k in range(p + 1, min(at + best, p + 32)):
                seen[target[k:k + SHORT]] = k
            p = at + best
        else:
            p += 1


def apply(source, patch):
    def num():
        nonlocal p
        n, shift = 0, 1
        while True:
            x = patch[p]
            p += 1
            n += (x & 0x7F) * shift
            if x & 0x80:
                return n
            shift <<= 7
            n += shift

    if patch[:4] != b"BPS1" or len(patch) < 19:
        raise ValueError("this is not a BPS patch")
    want_source, want_target, want_patch = struct.unpack("<3I", patch[-12:])
    if zlib.crc32(patch[:-4]) != want_patch:
        raise ValueError("the patch file is damaged")
    p = 4
    source_size, target_size, meta = num(), num(), num()
    p += meta
    if len(source) != source_size or zlib.crc32(source) != want_source:
        raise ValueError("this patch is for another ROM (it needs %d bytes with CRC-32 %08X; this file has %d with %08X)"
                         % (source_size, want_source, len(source), zlib.crc32(source)))
    out, src_rel, dst_rel = bytearray(), 0, 0
    while p < len(patch) - 12:
        n = num()
        kind, n = n & 3, (n >> 2) + 1
        if kind == SOURCE_READ:
            out += source[len(out):len(out) + n]
        elif kind == TARGET_READ:
            out += patch[p:p + n]
            p += n
        else:
            d = num()
            d = -(d >> 1) if d & 1 else d >> 1
            if kind == SOURCE_COPY:
                src_rel += d
                out += source[src_rel:src_rel + n]
                src_rel += n
            else:
                dst_rel += d
                gap = len(out) - dst_rel
                piece = bytes(out[dst_rel:dst_rel + n])
                out += (piece * (n // gap + 1))[:n] if gap < n else piece
                dst_rel += n
    if len(out) != target_size or zlib.crc32(out) != want_target:
        raise ValueError("the result does not match the patch")
    return bytes(out)


def read(path):
    with open(path, "rb") as f:
        return f.read()


def main(argv):
    if len(argv) >= 5 and argv[1] == "create":
        source, target = read(argv[2]), read(argv[3])
        if len(argv) > 5:
            want, have = read(argv[5]).decode().split()[0], hashlib.sha1(source).hexdigest()
            if have != want:
                sys.exit("%s is not the original ROM (SHA-1 %s, expected %s), so nobody else could use the patch"
                         % (argv[2], have, want))
        if source == target:
            sys.exit("%s is the same as the original ROM: there is nothing to put in a patch" % argv[3])
        patch, new = create(source, target)
        if apply(source, patch) != target:
            sys.exit("internal error: the patch does not give the same ROM back")
        os.makedirs(os.path.dirname(argv[4]) or ".", exist_ok=True)
        with open(argv[4], "wb") as f:
            f.write(patch)
        print("wrote %s: %s bytes, checked by applying it" % (argv[4], format(len(patch), ",")))
        print("players apply it to the ROM with SHA-1 %s" % hashlib.sha1(source).hexdigest())
    elif len(argv) == 5 and argv[1] == "apply":
        if os.path.exists(argv[4]) and os.path.samefile(argv[2], argv[4]):
            sys.exit("choose another name for the result: %s is the original ROM" % argv[4])
        try:
            out = apply(read(argv[2]), read(argv[3]))
        except (ValueError, IndexError) as e:
            sys.exit("%s: %s" % (argv[3], e or "the patch file is damaged"))
        with open(argv[4], "wb") as f:
            f.write(out)
        print("wrote %s" % argv[4])
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
