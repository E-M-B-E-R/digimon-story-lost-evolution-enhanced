#!/usr/bin/env python3
"""Editable text form of the wild-encounter data (STAGE_DATA.PAK) and its build step.

  data_text.py export [extracted_dir] [out.txt]    -> data/encounters.txt
  data_text.py apply  <rom.nds> <out.nds> [txt]    -> apply the text file to a ROM

Text format (comments start with '#', numbers are decimal or 0x hex, -1 = none):
  map  <16 words>                       one per map record  (see encounters.py for the fields)
  drop <6 x (chance_per_mille item)>    one per drop row
  stage <id> <h0> <h1>                  starts the encounter table of stage <id> (PAK entry id+2); h0<h1 set how often battles trigger
    <enemy> <cond1> <cond2> <cond3> <cond4> <weight> <drop_row>
Only stages listed in the file are rewritten, and only if they differ from the ROM.
Order of `map`/`drop` lines is the table order.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import checks  # noqa: E402
import encounters  # noqa: E402
import species_table  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "encounters.txt")
PAK_NAME = "STAGE_DATA.PAK"


def fmt(words):
    return " ".join(str(encounters.s32(w)) for w in words)


def export(ex, out):
    names = {r["id"]: r["name"] for r in species_table.load(ex)}
    maps, drops, stages = encounters.load(ex)
    L = ["# Wild encounter data (STAGE_DATA.PAK).  Edit, then `make build`.  See docs/encounters.md.",
         "# map: id, ?, ?, default_stage, ?, ?, music, ?, flags, ?, ?, ?, cond1, cond2, group_size, group_percent"]
    for m in maps:
        L.append("map  " + fmt(m))
    L += ["", "# drop: 6 x (chance in 1/1000, item id)"]
    for d in drops:
        L.append("drop " + fmt(d))
    L += ["", "# stage <id> <h0> <h1> (battle frequency: h0/h1 = min/max per-frame step value, bigger = more battles), then: enemy cond1 cond2 cond3 cond4 weight drop_row",
          "# cond: -1 none, n>0 flag n must be set, n<0 flag -n must be clear"]
    for sid, st in stages.items():
        if st["kind"] != "records":
            continue
        L.append("")
        L.append("stage %d %d %d" % (sid - 2, *st["header"]))
        for r in st["records"]:
            L.append("  %s  # %s" % (fmt(r), names.get(r[0], "special/boss id")))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d maps, %d drop rows, %d stages)" % (out, len(maps), len(drops), len(stages)))


MAP_FIELDS = 16
MAP_ROWS, STAGES = checks.MAP_ROWS, checks.STAGES
# The game compares with the number of records in one instruction each; not every number fits into it, so empty
# records fill the table up.  (address, instruction without the number, records that the number leaves out, original count)
MAP_COUNT = 0x020B35D0, 0xE26C1000, 1, 265      # rsb r1, ip, #count - 1
DROP_COUNT = 0x020B384C, 0xE3500000, 0, 247     # cmp r0, #count
MAX_STAGE = 0x4240                              # the game's buffer for one stage


def parse(path):
    maps, drops, stages, cur = [], [], {}, None
    rows, used = checks.Rows(path), []
    word = lambda x, what: checks.number(x, what, -0x80000000, 0xFFFFFFFF) & 0xFFFFFFFF
    for n, w in rows:
        with rows.line(n):
            if w[0] == "map":
                checks.columns(w[1:], ["value %d" % (i + 1) for i in range(MAP_FIELDS)])
                rows.once(n, ("map", checks.integer(w[1], "map id")), "map %s" % w[1])
                checks.number(w[2], "map picture row (data/maps.txt)", 0, MAP_ROWS - 1)
                checks.number(w[4], "stage", 0, STAGES - 1, none=-1)
                maps.append([word(x, "value") for x in w[1:]])
            elif w[0] == "drop":
                checks.columns(w[1:], [t % i for i in range(1, 7) for t in ("chance %d", "item %d")])
                drops.append(None)      # keeps the numbering when the row is bad
                v = []
                for chance, item in zip(w[1::2], w[2::2]):
                    v += [checks.number(chance, "chance", 0, 1000),
                          checks.number(item, "item", 0, checks.ITEMS - 1, none=-1) & 0xFFFFFFFF]
                drops[-1] = v
            elif w[0] == "stage":
                cur = None
                checks.columns(w[1:], ("stage", "h0", "h1"))
                sid = checks.number(w[1], "stage", 0, STAGES - 1)
                cur = {"kind": "records", "header": (0, 0), "records": []}
                rows.once(n, ("stage", sid), "stage %d" % sid)
                h = checks.number(w[2], "h0", 0, 0x7FFFFFFF), checks.number(w[3], "h1", 0, 0x7FFFFFFF)
                if h[0] > h[1]:
                    raise ValueError("h0 (%d) is the lower limit and must not be above h1 (%d)" % h)
                cur["header"] = h
                stages[sid + 2] = cur
            else:
                checks.integer(w[0], "expected `map`, `drop`, `stage` or an enemy id")
                if cur is None:
                    if not stages and not rows.bad:
                        raise ValueError("this enemy comes before any `stage` line")
                    continue            # the stage line itself was bad
                checks.columns(w, ("enemy", "cond1", "cond2", "cond3", "cond4", "weight", "drop_row"))
                v = [checks.number(w[0], "enemy", 0, checks.ENEMIES - 1)]
                v += [checks.number(x, "event flag", 1 - checks.FLAGS, checks.FLAGS - 1) & 0xFFFFFFFF for x in w[1:5]]
                v += [checks.number(w[5], "weight", 0, 0x7FFFFFFF), checks.number(w[6], "drop row", 0, 0x7FFFFFFF)]
                used.append((n, v[6]))
                cur["records"].append(tuple(v))
    if drops:
        for n, row in used:
            if row >= len(drops):
                rows.error(n, "drop row %d does not exist (0 to %d)" % (row, len(drops) - 1))
    rows.done()
    return maps, drops, stages


def fill(rom, records, empty, count):
    """Join the records, with empty ones up to a number the game can compare with."""
    addr, code, less, least = count
    n = max(len(records), least)
    while (n - less) > 255 and (n - less) % 4:
        n += 1
    if n - less >= 1024:
        raise ValueError("data/encounters.txt: %d records of one kind; the game can have %d" % (len(records), 1020 + less))
    if n > least:
        v = n - less
        rom.patch_word(addr, code | (v if v < 256 else 0xF00 | v >> 2))
    return b"".join(records) + empty * (n - len(records))


def apply(rom, txt=DEFAULT_TXT):
    """Apply the text file to an open rompatch.Rom; returns True if anything changed."""
    import tables
    if not os.path.exists(txt):
        return False
    maps, drops, stages = parse(txt)
    p = rom.pak(PAK_NAME)
    if maps:
        p.entries[0][:] = fill(rom, [struct.pack("<16I", *m) for m in maps], struct.pack("<16i", 0x7FFFFFFF, *[-1] * 15), MAP_COUNT)
    if drops:
        p.entries[1][:] = fill(rom, [struct.pack("<12I", *d) for d in drops], struct.pack("<12i", *[0, -1] * 6), DROP_COUNT)
    for i, st in sorted(stages.items()):
        if i > len(p.orig):
            sys.exit("%s: stage %d is missing: new stages have no gaps" % (checks.shown(txt), len(p.orig) - 2))
        if i == len(p.orig):
            p.add(like=2)
        p.entries[i][:] = tables.encode_stage(st)
        if len(p.entries[i]) > MAX_STAGE:
            sys.exit("%s: stage %d has %d enemies, the game has room for %d" % (
                checks.shown(txt), i - 2, len(st["records"]), (MAX_STAGE - 16) // 28))
    return p.dirty()


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        ex = argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted")
        export(ex, argv[3] if len(argv) > 3 else DEFAULT_TXT)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_TXT)
        print("changed:", rom.finish(argv[3]) or "none")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
