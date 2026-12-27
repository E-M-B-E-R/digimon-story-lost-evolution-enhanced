#!/usr/bin/env python3
"""Editable list of every item the event scripts hand out (script op 121, handler 0x020A1E0C).

  item_gifts.py export [extracted_dir] [out.txt]    -> data/item_gifts.txt
  item_gifts.py apply  <rom.nds> <out.nds> [txt]

Line format (everything after '#' is a comment):
  <script> <offset> give_item <item id> <count>
`script` is the SCRIPT_DATA_ROM.PAK entry number, `offset` the byte offset of the instruction
in that script (as shown by `make scripts`).  Item ids index data/items.txt.  Only the two
argument values can be changed; lines whose offset no longer holds op 121 are rejected.
Sites whose item or count is a script variable are skipped.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import checks  # noqa: E402
import script_asm  # noqa: E402
import script_dis  # noqa: E402
import species_table  # noqa: E402
import tables  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "item_gifts.txt")
OP = 121
PAK_NAME = "SCRIPT_DATA_ROM.PAK"
ITEM_TABLE, ITEM_RECORDS = 0x021559B0, 953


def item_names(ex):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    msgs = tables._names(ex)
    out = []
    for i in range(ITEM_RECORDS):
        mid = struct.unpack_from("<H", arm9, ITEM_TABLE + i * 0x10 + 4 - species_table.BASE)[0]
        out.append(msgs[mid] if mid < len(msgs) else "?")
    return out


def export(ex, out):
    names = item_names(ex)
    d = os.path.join(ex, "pak", "SCRIPT_DATA_ROM")
    L = ["# Items handed out by event scripts (op 121).  <script> <offset> give_item <item id> <count>",
         "# Edit the item/count, then `make build`.  Item ids: data/items.txt.  See docs/items.md."]
    n = 0
    for f in sorted(os.listdir(d)):
        raw = open(os.path.join(d, f), "rb").read()
        if raw[:4] != b"daeh":
            continue
        s = script_dis.Script(raw)
        for pc, (op, args) in sorted(s.insns.items()):
            if op == OP and all(a >= 0 for a in args):
                nm = names[args[0]] if args[0] < len(names) else "?"
                L.append("%d 0x%X give_item %d %d  # %s" % (int(f[:4]), pc, args[0], args[1], nm))
                n += 1
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d sites)" % (out, n))


def apply(rom, txt=DEFAULT_TXT):
    if not os.path.exists(txt):
        return False
    p = rom.pak(PAK_NAME)
    changed = False
    rows = checks.Rows(txt)
    for n, w in rows:
        with rows.line(n):
            checks.columns(w, ("script", "offset", "operation", "item", "count"))
            if w[2] != "give_item":
                raise ValueError("unknown operation '%s' (give_item)" % w[2])
            args = checks.number(w[3], "item", 0, ITEM_RECORDS - 1), checks.number(w[4], "count", 0, 0x7FFFFFFF)
            changed |= script_asm.apply_row(p, rows, n, w, OP, args)
    rows.done()
    return changed


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        export(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted"),
               argv[3] if len(argv) > 3 else DEFAULT_TXT)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_TXT)
        print("changed:", rom.finish(argv[3]) or "none")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
