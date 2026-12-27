#!/usr/bin/env python3
"""Editable species stat records (the 376 x 0x38-byte table at 0x021325EC in ARM9).

Ids here are stat record numbers; the comment on each record lists the species that use it.
Field meanings: docs/digimon_data.md.  File format: tools/records.py.

  species_data.py export [extracted_dir] [out.txt]    -> data/species.txt
  species_data.py apply  <rom.nds> <out.nds> [txt]
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import records  # noqa: E402
import species_table  # noqa: E402

STAGES = ("digiegg", "in_training", "rookie", "champion", "ultimate", "mega", "special")
FAMILIES = ("mythical", "beast", "angel", "demon", "water", "machine", "bird", "insect", "plant")


def users(names, rec, values):
    """The species that use a stat record: "77 Agumon"."""
    if not hasattr(names, "stat_users"):
        names.stat_users = {}
        for sid in names.msgs["species"]:
            s = struct.unpack_from("<I", names.arm9, species_table.INDEX + sid * 8 - records.BASE)[0]
            names.stat_users.setdefault(s, []).append("%d %s" % (sid, names.name("species", sid)))
    return ", ".join(names.stat_users.get(rec, ["unused"]))


LAYOUT = records.Layout(
    "species", species_table.STATS, species_table.STAT_SIZE, 376,
    [("unk_00", "u16", "hex"), ("stage", "u8", STAGES, (0, 6)), ("family", "u8", FAMILIES, (0, 8)), ("unk_04", "u16", "hex"),
     ("hp", "s16"), ("mp", "s16"), ("attack", "s16"), ("defense", "s16"), ("speed", "s16"),
     ("evasion", "s8"), ("unk_11", "s8"), ("growth_flags", "u16", "hex"),
     ("support_trait", "u16", "trait"), ("trait_1", "u16", "trait"), ("trait_2", "u16", "trait"),
     ("trait_3", "u16", "trait"), ("trait_4", "u16", "trait")]
    + [("skill_%d" % (i + 1), "u16", "skill") for i in range(6)]
    + [("unk_%02X" % o, "u16", "hex") for o in range(0x2A, 0x38, 2)],
    users, old={"unk_10": "evasion", "unk_14": "support_trait", "unk_16": "trait_1", "unk_18": "trait_2",
                "unk_1A": "trait_3", "unk_1C": "trait_4"})
TABLE = records.File("species", [LAYOUT],
    ["Species stat records (ARM9 0x021325EC, 0x38 bytes each).  Fields: docs/digimon_data.md.",
     "hp to speed are the base stats.  growth_flags: bits 0-2 are the growth class."])
export, apply = TABLE.export, TABLE.apply

if __name__ == "__main__":
    TABLE.main(sys.argv, __doc__)
