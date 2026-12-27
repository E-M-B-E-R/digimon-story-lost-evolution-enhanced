#!/usr/bin/env python3
"""Editable Digivolution requirements (what a Digimon must meet to become each species).

  evolution_req_data.py export [extracted_dir] [out.txt]    -> data/evolution_requirements.txt
  evolution_req_data.py apply  <rom.nds> <out.nds> [txt]

Table: 314 records of 0x1C bytes at 0x02127D70, one per species id 54..367 (id = 54 + index).
  +0 u32 species id   +4 u32 species id again   +8 5 x u32 condition slots
A slot is  type | (value << 8);  0xFF means the slot is empty.  Condition types (checked against the
GameFAQs evolution guide by garmmon, e.g. Geo/Metal/WarGreymon):
   0 level >= value                    7 friendship >= value
   2 attack >= value                   8 species id must be befriended now
   3 defense >= value                  9 must have befriended species id
   4 speed >= value                   10 species id must be revived (its tree plate fitted)
   5 level cap >= value              11 input item (Digimental/Spirit) item id
   6 aptitude (times evolved/degenerated) >= value
Type 1 is unused.  The first slot is always the level requirement.

Editing a record also regenerates its Conditions-screen text in MESPAK04 (string index = species id).

Text format (data/evolution_requirements.txt):
  <species id> <slot0> .. <slot4>   # name        slots are  type:value  or  -  (empty)
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import checks  # noqa: E402
import item_data  # noqa: E402
import records  # noqa: E402
import species_table  # noqa: E402
import tables  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "evolution_requirements.txt")
BASE = species_table.BASE
TABLE, REC_SIZE, FIRST_ID, COUNT, SLOTS = 0x02127D70, 0x1C, 54, 314, 5
TYPES = {0: "level", 2: "attack", 3: "defense", 4: "speed", 5: "levelcap", 6: "aptitude",
         7: "friendship", 8: "befriended_now", 9: "befriended", 10: "revived", 11: "item"}


def export(ex, out):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    names = {r["id"]: r["name"] for r in species_table.load(ex)}
    L = ["# Digivolution requirements (ARM9 0x02127D70).  <species id> <5 slots type:value | ->  # name",
         "# Types: 0 level, 2 attack, 3 defense, 4 speed, 5 level cap, 6 aptitude, 7 friendship, 8 species id befriended now,",
         "# 9 befriended species id, 10 revived species id, 11 item id.  See tools/evolution_req_data.py.  Edit, then `make build`."]
    for i in range(COUNT):
        a = TABLE - BASE + i * REC_SIZE
        sid, sid2 = struct.unpack_from("<2I", arm9, a)
        assert sid == sid2 == FIRST_ID + i, hex(a)
        slots = struct.unpack_from("<%dI" % SLOTS, arm9, a + 8)
        txt = " ".join("-" if s == 0xFF else "%d:%d" % (s & 0xFF, s >> 8) for s in slots)
        L.append("%d %s  # %s" % (sid, txt, names.get(sid, "?")))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d records)" % (out, COUNT))


LABELS = {2: "Attack", 3: "Defense", 4: "Speed", 5: "Max Level", 6: "Ability", 7: "Friendship"}
PER_PAGE = 50


def _item_names():
    names = records.Names.from_extracted()
    return {i: names.message(v["name_msg"]) for i, v in item_data.TABLE.load(names)["item"].items()}


def _condition_text(words, names, items, kind):
    out = []
    for w in words:
        if w == 0xFF:
            continue
        t, v = w & 0xFF, w >> 8
        if t == 0:
            out.append("Required %s Level: %d" % (kind, v))
        elif t == 10:
            out.append("Revived " + names.get(v, "?"))
        elif t in (8, 9):
            out.append("Befriended " + names.get(v, "?"))
        elif t == 11:
            out.append(items.get(v, "?"))
        else:
            out.append("%s: %d" % (LABELS.get(t, "?"), v))
    return "\n".join(out)


def _update_text(rom, changed):
    """The Conditions screen shows static strings (MESPAK04, string index = species id), not the
    table.  Rewrite the string of every record whose slots were edited."""
    pak = rom.pak("MSG/MESPAK04.PAK")
    ex = os.path.join(ROOT, "extracted")
    names = {r["id"]: r["name"] for r in species_table.load(ex)}
    items = _item_names()
    for sid, words in changed:
        page, idx = divmod(sid, PER_PAGE)
        strs = tables.decode_msg_page(pak.entries[page])
        kind = "Degeneration" if strs[idx].startswith("Required Degeneration") else "Digivolution"
        strs[idx] = _condition_text(words, names, items, kind)
        pak.entries[page] = bytearray(tables.encode_msg_page(strs))


def parse_slot(tok):
    """`type:value` or `-` -> the stored word"""
    if tok == "-":
        return 0xFF
    kind, colon, value = tok.partition(":")
    if not colon:
        raise ValueError("'%s' is not a condition like 0:20, or - for none" % tok)
    t = checks.integer(kind, "condition type")
    if t not in TYPES:
        raise ValueError("condition type %d does not exist (%s)" % (t, ", ".join("%d %s" % k for k in TYPES.items())))
    hi = {0: checks.MAX_LEVEL, 8: checks.SPECIES - 1, 9: checks.SPECIES - 1, 10: checks.SPECIES - 1,
          11: checks.ITEMS - 1}.get(t, 0xFFFFFF)
    return t | checks.number(value, "item" if t == 11 else "species" if 8 <= t <= 10 else TYPES[t], 0, hi) << 8


def apply(rom, txt=DEFAULT_TXT):
    if not os.path.exists(txt):
        return False
    blob = rom.arm9
    before = bytes(blob.data)
    edited = []
    rows = checks.Rows(txt)
    for n, w in rows:
        with rows.line(n):
            checks.columns(w, ["species"] + ["condition %d" % (i + 1) for i in range(SLOTS)])
            sid = checks.number(w[0], "species", FIRST_ID, FIRST_ID + COUNT - 1)
            rows.once(n, sid, "species %d" % sid)
            words = [parse_slot(tok) for tok in w[1:]]
            at = TABLE + (sid - FIRST_ID) * REC_SIZE + 8
            packed = struct.pack("<%dI" % SLOTS, *words)
            if blob.read(at, len(packed)) != packed:
                edited.append((sid, words))
            blob.write(at, packed)
    rows.done()
    if edited:
        _update_text(rom, edited)
    return bytes(blob.data) != before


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
