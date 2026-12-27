#!/usr/bin/env python3
"""Editable skill table (650 x 0x1E-byte records at 0x0212D9C0 in ARM9).

Skill ids are the ones in enemy and species records.  The record pointer table (0x02153850, filled by 0x020ACA00 as
0x0212D9C0 + 30 * id) shows where records start.  Field meanings: docs/skills.md.  File format: tools/records.py.
The line `animation <skill>` is not part of the record: it picks the battle animation (BTLEFF.BIN).

  skill_data.py export [extracted_dir] [out.txt]    -> data/skills.txt
  skill_data.py apply  <rom.nds> <out.nds> [txt]
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import records  # noqa: E402

EFFECTS = "BTLEFF.BIN"


def check(v):
    import text_data
    for field, pack in (("name_msg", 0), ("description_msg", 4)):
        if v[field] >= text_data.count(pack):
            raise ValueError("%s %d is not in text/%s.tsv" % (field, v[field], text_data.file_name(pack)))
    return []


LAYOUT = records.Layout(
    "skill", records.SKILLS, records.SKILL_SIZE, records.SKILL_COUNT,
    [("unk_00", "u16"), ("mp_cost", "s16"), ("element", "s8", None, (0, 5)), ("kind", "s8", None, (0, 2)),
     ("effect_a_type", "s8"), ("effect_a_subtype", "s8"), ("effect_a_value", "s16"),
     ("effect_b_type", "s8"), ("effect_b_subtype", "s8"), ("effect_b_value", "s16"),
     ("flags", "u16", "hex"), ("duration", "u8"), ("accuracy", "u8"),
     ("critical_bonus", "u8"), ("stun_chance", "u8"), ("knock_back_chance", "u8"), ("unk_15", "u8"),
     ("use_msg_1", "u16"), ("use_msg_2", "u16"), ("name_msg", "u16"), ("description_msg", "u16", "message4")],
    lambda names, rec, v: names.message(v["name_msg"]), check,
    {"unk_10": "duration", "unk_12": "critical_bonus", "unk_13": "stun_chance", "unk_14": "knock_back_chance"},
    # skill_get_record sets up the table of pointers and has the id in r4: mov r0, r4; pop {r4, lr}
    records.Grow(0x020AC844, 1023, (0xE1A00004, 0xE8BD4010), 0x02153850), [("animation", "u16", "skill")])
TABLE = records.File("skills", [LAYOUT],
    ["Skill records (ARM9 0x0212D9C0, 0x1E bytes each).  Fields: docs/skills.md.",
     "element: 0 wind, 1 dark, 2 neutral, 3 fire, 4 water, 5 thunder.  kind: 0 attack, 1 support, 2 recovery.",
     "(Both lists are inferred from the skill names.)  effect_a_value is the power of an attack.",
     "effect type -1 = no effect.  flags: bits 11-15 are the target mask."])
export = TABLE.export


def apply(rom, txt=None, warnings=None):
    changed = TABLE.apply(rom, txt, warnings)
    side = getattr(TABLE, "side", {}) if os.path.exists(txt or TABLE.path) else {}
    source = {rec: s.get("animation", s.get("copy", 0)) for (_, rec), s in side.items() if s}
    if source:
        animations(rom.file(EFFECTS), source)
    return changed or bool(source)


def animations(data, source):
    """BTLEFF.BIN: two scripts per skill, for your side and the enemy's.  source: {skill: the skill whose scripts it plays}"""
    first = struct.unpack_from("<I", data, 0)[0]
    old = struct.unpack_from("<%dI" % (first // 4), data)
    count = max([len(old) // 2] + [r + 1 for r in source])

    def plays(rec):
        src = source.get(rec, rec)
        while src * 8 >= first:                      # a new skill has no scripts of its own
            src = source.get(src, 0)
        return src

    more = 8 * count - first
    offs = [old[2 * plays(rec) + k] + more for rec in range(count) for k in (0, 1)]
    data[:first] = struct.pack("<%dI" % len(offs), *offs)

if __name__ == "__main__":
    TABLE.main(sys.argv, __doc__)
