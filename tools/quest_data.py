#!/usr/bin/env python3
"""Editable sub-quest rewards (SUBQUEST.PAK entry 0: 52 records of 0x108 bytes).

  quest_data.py export [extracted_dir] [out.txt]    -> data/quests.txt
  quest_data.py apply  <rom.nds> <out.nds> [txt]

Script op 172 (handler 0x020A2A18, run when a quest is handed in) reads the reward from the
quest record: three item slots (item id at +0x1C/+0x1E/+0x20, count at +0x22/+0x24/+0x26; -1 =
empty), then Bits at +0x28 and a second number at +0x2C (shown with text 0x903; it is 1500-2500
in the original, probably EXP).  The remaining bytes (script ids, flags, message ids) are kept.

Line format (everything after '#' is a comment):
  <quest> <item0> <item1> <item2> <count0> <count1> <count2> <bits> <reward2>
Item ids are indexes into data/items.txt.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import checks  # noqa: E402
import tables  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "quests.txt")
PAK_NAME = "SUBQUEST.PAK"
REC, COUNT = 0x108, 52
ITEM_TABLE, ARM9_BASE = 0x021559B0, 0x02000000


def fields(rec):
    items = struct.unpack_from("<3h", rec, 0x1C)
    counts = struct.unpack_from("<3h", rec, 0x22)
    bits, extra = struct.unpack_from("<II", rec, 0x28)
    return list(items) + list(counts) + [bits, extra]


def export(ex, out):
    data = open(os.path.join(ex, "pak", "SUBQUEST", "0000.bin"), "rb").read()
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    names = tables._names(ex)

    def item_name(i):
        if i < 0:
            return "-"
        m = struct.unpack_from("<H", arm9, ITEM_TABLE + i * 16 + 4 - ARM9_BASE)[0]
        return names[m] if m < len(names) else "?"

    L = ["# Sub-quest rewards.  See tools/quest_data.py.  Edit, then `make build`.",
         "# <quest> <item0> <item1> <item2> <count0> <count1> <count2> <bits> <reward2>"]
    for q in range(COUNT):
        f = fields(data[q * REC:(q + 1) * REC])
        L.append("%d %s  # %s" % (q, " ".join(map(str, f)),
                                  ", ".join(item_name(i) for i in f[:3] if i >= 0) or "-"))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d quests)" % (out, COUNT))


def apply(rom, txt=DEFAULT_TXT):
    if not os.path.exists(txt):
        return False
    p = rom.pak(PAK_NAME)
    ent = p.entries[0]
    before = bytes(ent)
    rows = checks.Rows(txt)
    for n, w in rows:
        with rows.line(n):
            checks.columns(w, ("quest", "item0", "item1", "item2", "count0", "count1", "count2", "bits", "reward2"))
            quest = checks.number(w[0], "quest", 0, COUNT - 1)
            rows.once(n, quest, "quest %d" % quest)
            items = [checks.number(x, "item", 0, checks.ITEMS - 1, none=-1) for x in w[1:4]]
            counts = [checks.number(x, "count", 0, 0x7FFF, none=-1) for x in w[4:7]]
            for i, (item, count) in enumerate(zip(items, counts)):
                if item >= 0 and count < 1:
                    raise ValueError("item%d is %d, but count%d is %d" % (i, item, i, count))
            o = quest * REC
            struct.pack_into("<3h", ent, o + 0x1C, *items)
            struct.pack_into("<3h", ent, o + 0x22, *counts)
            struct.pack_into("<II", ent, o + 0x28, checks.number(w[7], "bits", 0, 0xFFFFFFFF),
                             checks.number(w[8], "reward2", 0, 0xFFFFFFFF))
    rows.done()
    return bytes(ent) != before


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        export(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted"),
               argv[3] if len(argv) > 3 else DEFAULT_TXT)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_TXT)
        rom.finish(argv[3])
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
