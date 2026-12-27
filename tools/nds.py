#!/usr/bin/env python3
"""Extract and rebuild a Nintendo DS ROM byte-for-byte.

  nds.py extract <rom.nds> <outdir>   split ROM into components + manifest.json
  nds.py build <outdir> <rom.nds>     reassemble ROM from components

Every byte of the ROM not covered by a component (padding, gaps) is stored in
<outdir>/gaps.bin-style "gap" files so the rebuild is exact.
"""
import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import checks  # noqa: E402


def u32(d, o):
    return struct.unpack_from("<I", d, o)[0]


def u16(d, o):
    return struct.unpack_from("<H", d, o)[0]


def parse_fnt(d, fnt_off, fnt_size):
    """Return {file_id: path} and list of directories."""
    fnt = d[fnt_off:fnt_off + fnt_size]
    paths = {}
    dirs = []

    def walk(dir_id, prefix):
        off, first_id, _parent = struct.unpack_from("<IHH", fnt, (dir_id & 0xFFF) * 8)
        fid = first_id
        while True:
            t = fnt[off]
            off += 1
            if t == 0:
                break
            ln = t & 0x7F
            name = fnt[off:off + ln].decode("shift_jis", "replace")
            off += ln
            if t & 0x80:
                sub = u16(fnt, off)
                off += 2
                p = prefix + name + "/"
                dirs.append(p)
                walk(sub, p)
            else:
                paths[fid] = prefix + name
                fid += 1

    walk(0xF000, "")
    return paths, dirs


def extract(rom, out):
    d = checks.read_rom(rom)
    os.makedirs(out, exist_ok=True)
    regions = []  # (offset, size, relpath)

    def add(off, size, rel):
        if size == 0:
            return
        p = os.path.join(out, rel)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        open(p, "wb").write(d[off:off + size])
        regions.append((off, size, rel))

    arm9_off, arm9_size = u32(d, 0x20), u32(d, 0x2C)
    arm7_off, arm7_size = u32(d, 0x30), u32(d, 0x3C)
    fnt_off, fnt_size = u32(d, 0x40), u32(d, 0x44)
    fat_off, fat_size = u32(d, 0x48), u32(d, 0x4C)
    y9_off, y9_size = u32(d, 0x50), u32(d, 0x54)
    y7_off, y7_size = u32(d, 0x58), u32(d, 0x5C)
    icon = u32(d, 0x68)
    total = u32(d, 0x80)

    add(0, 0x4000, "header.bin")
    # ARM9 binary includes optional nitro footer (0xDEC00621) right after it
    footer = 0xC if u32(d, arm9_off + arm9_size) == 0xDEC00621 else 0
    add(arm9_off, arm9_size + footer, "arm9.bin")
    add(arm7_off, arm7_size, "arm7.bin")
    add(fnt_off, fnt_size, "fnt.bin")
    add(fat_off, fat_size, "fat.bin")
    add(y9_off, y9_size, "y9.bin")
    add(y7_off, y7_size, "y7.bin")
    add(icon, 0x840, "banner.bin")

    fat = [struct.unpack_from("<II", d, fat_off + i * 8) for i in range(fat_size // 8)]
    ovl_ids = set()
    ovls = []
    for i in range(y9_size // 32):
        oid, ram, sz, bss, _, _, fid, _ = struct.unpack_from("<8I", d, y9_off + i * 32)
        ovl_ids.add(fid)
        ovls.append(fid)
        s, e = fat[fid]
        add(s, e - s, "overlays/overlay9_%04d.bin" % oid)
    paths, _ = parse_fnt(d, fnt_off, fnt_size)
    files = []
    for fid, (s, e) in enumerate(fat):
        if fid in ovl_ids:
            files.append({"id": fid, "overlay": True})
            continue
        rel = "data/" + paths.get(fid, "unnamed/%04d.bin" % fid)
        add(s, e - s, rel)
        files.append({"id": fid, "path": rel})

    # Everything not covered by a region (padding, secure area gaps, trailer)
    regions.sort()
    gaps = []
    pos = 0
    for off, size, _ in regions:
        if off > pos:
            gaps.append((pos, off - pos))
        pos = max(pos, off + size)
    if pos < len(d):
        gaps.append((pos, len(d) - pos))
    gap_list = []
    for off, size in gaps:
        rel = "gaps/%08x.bin" % off
        p = os.path.join(out, rel)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        # Store gaps only if not pure zero/0xFF fill, to keep the tree small
        chunk = d[off:off + size]
        fill = chunk[0]
        if chunk.count(fill) == len(chunk) and fill in (0, 0xFF):
            gap_list.append({"offset": off, "size": size, "fill": fill})
        else:
            open(p, "wb").write(chunk)
            gap_list.append({"offset": off, "size": size, "file": rel})

    manifest = {
        "size": len(d),
        "regions": [{"offset": o, "size": s, "file": r} for o, s, r in regions],
        "gaps": gap_list,
        "overlays": ovls,
        "files": files,
    }
    json.dump(manifest, open(os.path.join(out, "manifest.json"), "w"), indent=1)
    print("extracted %d regions, %d gaps" % (len(regions), len(gap_list)))


def build(src, rom):
    m = json.load(open(os.path.join(src, "manifest.json")))
    buf = bytearray(m["size"])
    for g in m["gaps"]:
        if "file" in g:
            buf[g["offset"]:g["offset"] + g["size"]] = open(os.path.join(src, g["file"]), "rb").read()
        elif g["fill"]:
            buf[g["offset"]:g["offset"] + g["size"]] = bytes([g["fill"]]) * g["size"]
    for r in m["regions"]:
        data = open(os.path.join(src, r["file"]), "rb").read()
        assert len(data) == r["size"], r["file"]
        buf[r["offset"]:r["offset"] + r["size"]] = data
    open(rom, "wb").write(buf)
    print("built %s (%d bytes)" % (rom, len(buf)))


if __name__ == "__main__":
    if len(sys.argv) != 4 or sys.argv[1] not in ("extract", "build"):
        sys.exit(__doc__)
    (extract if sys.argv[1] == "extract" else build)(sys.argv[2], sys.argv[3])
