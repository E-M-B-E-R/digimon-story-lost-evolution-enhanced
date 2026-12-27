#!/usr/bin/env python3
"""Check that asm/*.s listings are lossless: rebuild each binary from the
listing and compare it with the decompressed original.

Usage: verify_asm.py <extracted_dir> <asm_dir>
"""
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(__file__))
from disasm import blz_decompress  # noqa: E402

LINE = re.compile(r"^\s+(\S+)\s+(.*?)\s*; ([0-9A-F]{8})(?: ([0-9a-f]+))?$")


def rebuild(moddir):
    """Concatenate every chunk file of a module in address order."""
    pieces = {}
    files = sorted(os.path.join(d, f) for d, _, fs in os.walk(moddir) for f in fs if f.endswith(".s"))
    for path in files:
        for line in open(path):
            m = LINE.match(line.rstrip("\n"))
            if not m:
                continue
            mn, op, addr, raw = m.groups()
            if mn == ".word":
                b = struct.pack("<I", int(op, 16))
            elif mn == ".hword":
                b = struct.pack("<H", int(op, 16))
            elif mn == ".byte":
                b = bytes([int(op, 16)])
            elif not raw:
                return None  # hand-edited instruction
            else:
                b = bytes.fromhex(raw)
            pieces[int(addr, 16)] = b
    out = bytearray()
    pos = min(pieces)
    for a in sorted(pieces):
        if a != pos:
            return None
        out += pieces[a]
        pos += len(pieces[a])
    return bytes(out)


def reference(ex):
    """{module: decompressed bytes in the original ROM}"""
    hdr = open(os.path.join(ex, "header.bin"), "rb").read()
    arm9 = open(os.path.join(ex, "arm9.bin"), "rb").read()[: struct.unpack_from("<I", hdr, 0x2C)[0]]
    ref = {"arm9": blz_decompress(arm9), "arm7": open(os.path.join(ex, "arm7.bin"), "rb").read()}
    y9 = open(os.path.join(ex, "y9.bin"), "rb").read()
    for n in range(len(y9) // 32):
        oid, *_, comp = struct.unpack_from("<8I", y9, n * 32)
        d = open(os.path.join(ex, "overlays", "overlay9_%04d.bin" % oid), "rb").read()
        ref["overlay9_%04d" % oid] = blz_decompress(d) if comp >> 24 else d
    return ref


def main(ex, asm):
    ref = reference(ex)
    ok = True
    for name, data in ref.items():
        good = rebuild(os.path.join(asm, name)) == data
        ok &= good
        print("%-16s %s" % (name, "OK" if good else "MISMATCH"))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main(*sys.argv[1:3])
