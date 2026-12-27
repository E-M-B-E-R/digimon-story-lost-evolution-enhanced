#!/usr/bin/env python3
"""Decode the wild-encounter data in STAGE_DATA.PAK (traced from ARM9 0x020B32F8..0x020B3864).

STAGE_DATA.PAK entries
  0     265 map records of 0x40 bytes (16 u32):
          [0] map id (matched by stage_find_map_record, 0x020B35BC)
          [3] default stage id, used when flags bit 0x10 is set (0x020B3420)
          [6] music (docs/sound_list.md), -1 = none
          [8] flags: bit0/1/2 select how the two condition flags [12]/[13] are tested, 0x10 = has default stage
          [12],[13] event-flag conditions (-1 = none)
          [14] group size  [15] percent: with rand(100) >= [15] the battle has [14] enemies, else 1
  1     247 drop rows of 0x30 bytes = 6 x (chance in 1/1000, item id); rolled once per enemy
  2..   one entry per stage = "encounter table": u32 h0,h1 (battle frequency, see docs/encounters.md),count,16 then `count` x 7 u32:
          [0] enemy species id (script species id space, see docs/digimon_data.md)
          [1],[2],[3],[4] event-flag conditions: -1 none, n>0 flag n must be set, n<0 flag -n must be clear
          [5] weight in the random pick  [6] drop row index in entry 1

Usage: encounters.py [extracted_dir]
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pak  # noqa: E402
import species_table  # noqa: E402
import tables  # noqa: E402


def s32(x):
    return x - (1 << 32) if x >= 1 << 31 else x


def cond(v):
    v = s32(v)
    return "-" if v == -1 else ("flag %d set" % v if v > 0 else "flag %d clear" % -v)


def load(ex):
    d = open(os.path.join(ex, "data/STAGE_DATA.PAK"), "rb").read()
    es = pak.entries(d)
    raw = [pak.read_entry(d, e) for e in es]
    maps = [struct.unpack_from("<16I", raw[0], i * 64) for i in range(len(raw[0]) // 64)]
    drops = [struct.unpack_from("<12I", raw[1], i * 48) for i in range(len(raw[1]) // 48)]
    stages = {i: tables.decode_stage(raw[i]) for i in range(2, len(raw))}
    return maps, drops, stages


def main(argv):
    ex = argv[1] if len(argv) > 1 else os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "extracted")
    names = {r["id"]: r["name"] for r in species_table.load(ex)}
    maps, drops, stages = load(ex)
    print("== maps (%d) ==" % len(maps))
    for m in maps:
        print("map %-5d default_stage %-5s flags 0x%X  cond %s / %s  group %d @ %d%%" % (
            m[0], s32(m[3]), m[8], cond(m[12]), cond(m[13]), m[14], m[15]))
    print("\n== stage encounter tables ==")
    for sid, st in stages.items():
        if st["kind"] != "records":
            continue
        print("stage %d (header %s)" % (sid, st["header"]))
        for r in st["records"]:
            print("  enemy %-4d %-16s weight %-3d drop row %-3s  %s" % (
                r[0], names.get(r[0], "(special/boss id)"), r[5], s32(r[6]) if r[6] != 0xFFFFFFFF else "-",
                ", ".join(cond(x) for x in r[1:5] if s32(x) != -1)))
    print("\n== drop rows (%d) ==" % len(drops))
    for i, d in enumerate(drops):
        pairs = [(d[j], d[j + 1]) for j in range(0, 12, 2) if d[j + 1] != 0xFFFFFFFF or d[j]]
        print("row %-3d %s" % (i, "  ".join("%.1f%% item %d" % (c / 10, it) for c, it in pairs if it != 0xFFFFFFFF)))


if __name__ == "__main__":
    main(sys.argv)
