#!/usr/bin/env python3
"""Editable list of every Digimon the scripts hand out (script ops 142 and 143).

  gifts.py export [extracted_dir] [out.txt]    -> data/gifts.txt
  gifts.py apply  <rom.nds> <out.nds> [txt]

Line format (everything after '#' is a comment):
  <script> <offset> give_digimon <species> <level>
  <script> <offset> scan_rate_set <species> <percent>
`script` is the SCRIPT_DATA_ROM.PAK entry number, `offset` the byte offset of the instruction
in that script (as shown by `make scripts`).  Species ids are the script/runtime ids of
docs/digimon_data.md.  Only the two argument values can be changed; lines whose offset no longer
holds the expected opcode are rejected.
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

DEFAULT_TXT = os.path.join(ROOT, "data", "gifts.txt")
OPS = {142: "scan_rate_set", 143: "give_digimon"}
BYNAME = {v: k for k, v in OPS.items()}
PAK_NAME = "SCRIPT_DATA_ROM.PAK"


def export(ex, out):
    names = {r["id"]: r["name"] for r in species_table.load(ex)}
    d = os.path.join(ex, "pak", "SCRIPT_DATA_ROM")
    L = ["# Digimon handed out by scripts.  <script> <offset> <op> <species> <level|percent>",
         "# Edit the species/level, then `make build`.  See docs/digimon_data.md."]
    n = 0
    for f in sorted(os.listdir(d)):
        raw = open(os.path.join(d, f), "rb").read()
        if raw[:4] != b"daeh":
            continue
        s = script_dis.Script(raw)
        for pc, (op, args) in sorted(s.insns.items()):
            if op in OPS and all(a >= 0 for a in args):
                L.append("%d 0x%X %s %d %d  # %s" % (int(f[:4]), pc, OPS[op], args[0], args[1], names.get(args[0], "?")))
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
            checks.columns(w, ("script", "offset", "operation", "species", "level or percent"))
            if w[2] not in BYNAME:
                raise ValueError("unknown operation '%s' (%s)" % (w[2], " or ".join(BYNAME)))
            species = checks.number(w[3], "species", 0, checks.SPECIES - 1)
            v = checks.number(w[4], "level", 1, checks.MAX_LEVEL) if w[2] == "give_digimon" else \
                checks.number(w[4], "percent", 0, 255)
            changed |= script_asm.apply_row(p, rows, n, w, BYNAME[w[2]], (species, v))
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
