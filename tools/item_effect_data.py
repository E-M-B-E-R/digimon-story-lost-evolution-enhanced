#!/usr/bin/env python3
"""Editable item effect records (the seven per-category tables in ARM9).

The `effect` field of an item (data/items.txt) is an index into the table of the item's category; 0x020ACC0C turns
it into a pointer at boot.  The table addresses were checked against the boot code and the record counts.
Field meanings: docs/items.md.  File format: tools/records.py.

  item_effect_data.py export [extracted_dir] [out.txt]    -> data/item_effects.txt
  item_effect_data.py apply  <rom.nds> <out.nds> [txt]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import item_data  # noqa: E402
import records  # noqa: E402
from species_data import FAMILIES  # noqa: E402

KINDS = ("none", "restore_hp", "restore_mp", "cure_confusion", "cure_paralysis", "cure_poison", "cure_sleep",
         "cure_all", "full_restore", "revive", "gate_disk", "exp")
EQUIPMENT = ("dagger", "sword", "hammer", "spear", "gun", "whip", "bow", "claws", "armor", "shield", "ring")
FARM_EFFECTS = ("none", "max_hp", "max_mp", "attack", "defense", "speed") + tuple("exp_" + f for f in FAMILIES) \
    + ("friendship",)
BONUSES = ("attack", "defense", "speed", "accuracy", "evasion", "critical", "escape_chance", "damage_bonus",
           "bits_bonus", "exp_bonus", "poison_resist", "confusion_resist", "death_resist", "paralysis_resist",
           "sleep_resist")

EQUIP_FIELDS = [("type", "u16", EQUIPMENT), ("families", "u16", list(FAMILIES))] + [(b, "s16") for b in BONUSES]


def item_of(names, category, effect):
    """The original item that uses an effect record: "24 Novice Dagger"."""
    if not hasattr(names, "effect_items"):
        t = item_data.LAYOUT
        names.effect_items = {}
        for i in range(t.count):
            v = t.original(names, i)
            names.effect_items[v["category"], v["effect"]] = "%d %s" % (i, names.message(v["name_msg"]))
    return names.effect_items.get((category, effect), "unused")


def layout(category, addr, size, count, fields):
    return records.Layout(item_data.CATEGORIES[category], addr, size, count, fields,
                          lambda names, rec, v: item_of(names, category, rec))


TABLE = records.File("item_effects", [
    layout(0, 0x02124478, 10, 24, [
        ("unk_00", "u8"), ("unk_01", "u8"), ("use_skill", "u16", "skill"), ("kind", "u16", KINDS),
        ("amount", "u16", "amount"), ("target_flags", "u16", "hex")]),
    layout(1, 0x02126BE8, 34, 132, EQUIP_FIELDS),
    layout(2, 0x02125928, 34, 70, EQUIP_FIELDS),
    layout(3, 0x02125400, 22, 60, [
        ("unk_00", "s16"), ("unk_02", "s16"), ("unk_04", "u16", "hex"), ("unk_06", "u16", "hex"),
        ("effect", "u16", FARM_EFFECTS), ("amount", "u16"), ("family_amount", "u16"), ("limit", "s16"),
        ("unk_10", "s16"), ("unk_12", "u16", "hex"), ("unk_14", "u16", "hex")]),
    layout(4, 0x0212500C, 4, 253, [("unk_00", "u16"), ("unk_02", "u16", "hex")]),
    layout(5, 0x02124C18, 4, 253, [("plate_item", "u16"), ("unk_02", "u16", "hex")]),
    layout(6, 0x021246C4, 4, 161, [("event_flag", "u16"), ("unk_02", "u16", "hex")]),
], ["Item effect records, one list per item category.  Fields: docs/items.md.",
    "The number after the category is the item's `effect` in data/items.txt; the comment shows the item.",
    "families: who can equip it (words of docs/data_tables.md, or `all`).  Resists: 10 = 1%."])
export, apply = TABLE.export, TABLE.apply

if __name__ == "__main__":
    TABLE.main(sys.argv, __doc__)
