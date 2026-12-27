#!/usr/bin/env python3
"""Editable item table (953 x 0x10-byte records at 0x021559B0 in ARM9).

Read through the getter at 0x020AC8E4.  Item ids are the ids used by drop rows, shops and scripts.
Field meanings: docs/items.md.  File format: tools/records.py.

  item_data.py export [extracted_dir] [out.txt]    -> data/items.txt
  item_data.py apply  <rom.nds> <out.nds> [txt]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import records  # noqa: E402

CATEGORIES = ("consumable", "weapon", "guard", "farm_goods", "digiplate", "digiplate_link", "key_item")


def check(v):
    import item_effect_data
    import text_data
    word, rows = CATEGORIES[v["category"]], item_effect_data.TABLE.layouts[v["category"]].count
    if v["effect"] >= rows:
        raise ValueError("effect %d does not exist: data/item_effects.txt has %s 0 to %d" % (v["effect"], word, rows - 1))
    for field, pack in (("name_msg", 0), ("description_msg", 4)):
        if v[field] >= text_data.count(pack):
            raise ValueError("%s %d is not in text/%s.tsv" % (field, v[field], text_data.file_name(pack)))
    return []


LAYOUT = records.Layout(
    "item", 0x021559B0, 0x10, 953,
    [("category", "u8", CATEGORIES, (0, 6)), ("unk_01", "u8", "hex"), ("unk_02", "u16"),
     ("name_msg", "u16"), ("description_msg", "u16", "message4"),
     ("price", "u32"), ("effect", "u16"), ("unk_0E", "u16", "hex")],
    lambda names, rec, v: names.message(v["name_msg"]), check)
TABLE = records.File("items", [LAYOUT],
    ["Item records (ARM9 0x021559B0, 0x10 bytes each).  Fields: docs/items.md.",
     "name_msg is a message id of text/MESPAK00.tsv; to rename an item, edit its text there.",
     "effect is the row of the item's category in data/item_effects.txt."])
export, apply = TABLE.export, TABLE.apply

if __name__ == "__main__":
    TABLE.main(sys.argv, __doc__)
