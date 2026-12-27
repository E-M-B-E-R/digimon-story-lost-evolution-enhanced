# Skill table

650 records of 0x1E bytes (15 u16 words) at ARM9 `0x0212D9C0`; the table ends exactly at the species stat table
(`0x021325EC`). The record pointer table `0x02153850` is filled at boot by `0x020ACA00`
(`0x0212D9C0 + 30 * id`) and read by `0x020AC828`. Skill ids are the ones in enemy records (`data/enemies.txt`)
and the species stats. `data/skills.txt` (`tools/skill_data.py export`) lists every record with its
name and named fields (`docs/data_tables.md`); `make build` applies edits.

Field names in `data/skills.txt`: `unk_00` (word 0), `mp_cost` (1), `element` and `kind` (2), `effect_a_type`,
`effect_a_subtype`, `effect_a_value` (3-4), `effect_b_*` (5-6), `flags` (7), `duration` and `accuracy` (8), `critical_bonus`,
`stun_chance` (9), `knock_back_chance`, `unk_15` (10), `use_msg_1`, `use_msg_2` (11-12), `name_msg` (13), `description_msg` (14).
Type 255 is written -1. Files made before these names existed (`unk_10`, `unk_12` to `unk_14`) still work.

Byte offsets read by the overlay 2 accessors (`asm/overlay9_0002/unknown/unknown_0223BC00.s`,
0x0223EB58-0x0223EDB8):

| word | offset | read as | meaning (confidence) |
|---|---|---|---|
| 0 | +0 | u16 | no accessor reads it. 2-80 on normal skills, 99 on boss/placeholder skills (484-503, 612+). Unknown (maybe learn level) |
| 1 | +2 | s16 | MP cost (boot-verified: the enemy AI at `0x02257248` picks the cheapest affordable attack skill, so a Numemon with skills 1-4 only used Frothy Spit, cost 1): `0x0223EC9C` subtracts a unit-stat percentage from it and the result is compared with the unit's current MP (enemies have 9999) |
| 2 | +4 (s8), +5 | | +4 = element/attack type 0-5 (0 wind-like, 1 dark, 2 neutral/steel, 3 fire, 4 water/ice, 5 thunder/light, from skill names; medium). +5 = kind: 0 attack, 1 buff/support, 2 recovery (from names; medium) |
| 3 | +6, +7 | s8, s8 | effect A: type, sub-type |
| 4 | +8 | s16 | effect A value (boot-verified on skill 1: 999 gave maximum damage) |
| 5 | +0xA, +0xB | s8, s8 | effect B: type, sub-type (type 255 = none) |
| 6 | +0xC | s16 | effect B value |
| 7 | +0xE | u16 | flags, see below |
| 8 | +0x10, +0x11 | u8, u8 | +0x11 is accuracy in percent (95-130, 255 = heals; boot-verified: Ice Blast with 0 always missed, Frothy Spit at 95 missed now and then), read by `0x022510A8` through `0x0223ED28`. +0x10 is how many turns a change or status lasts (from the code) |
| 9 | +0x12, +0x13 | u8, u8 | chance of a critical hit in percent, added to the normal chance (`0x0223EDA0`, checked against the code); chance to stun in percent (`0x0223ED68`), reduced by the target's stun resistance |
| 10 | +0x14 | u8 | chance in percent to knock the target back, so that a reserve Digimon takes its place (`0x0223ED84`). 0 except on 11 skills |
| 11-12 | +0x16.. | | message ids (use text) |
| 13 | +0x1A | s16 | name message id (969 + id) |
| 14 | +0x1C | | description message id |

Flags word (+0xE): bits 11-15 are read as a 5-bit target mask by `0x0223EB80` (default 4 when there is no record):
bit 13 alone (0x2000) is the single-target value, 0x3000/0x7000 add neighbouring targets, 0xF800 is every
target. Bits 4-7 are read by `0x0223EBF0` (value 0 or 1, set on all-target skills and the HP/MP Disk style
items). Bits 8-10 are read by `0x0223ED44`; non-zero marks a support skill, and the battle code at `0x022578F4`
takes a different path for it than for attacks.

Effect types, from `battle_action_effect` (`0x02258B98`):

| Type | | Value |
|---|---|---|
| 0 | damage | power |
| 1, 2 | damage, and the user gets part of it back as HP (1) or MP (2) | power |
| 3, 4, 5 | change attack, defense, speed | percent, negative lowers |
| 6 | counter stance | |
| 7 | instant death | chance in 1/1000 |
| 8, 9, 10, 11 | confusion, poison, paralysis, sleep | chance in 1/1000 |
| 12, 13 | restore HP, MP | amount |
| 14, 16 | cure a status, cure poison | |
| 15 | revive | percent of the highest HP |

Resistances lower the chances of types 7 to 11. As effect B a type is added to the damage of effect A.

* Boot-verified: type 0 with the value as power; effect B (3,1) on an enemy attack shows the attack-down graphic, and "Offense has returned to
  normal" appears at the start of the target's next turn.
* The formulas for damage, hits and critical hits are in [battle](battle.md).

Each skill has two effect slots. The battle action builder (`0x02257A04`, `0x02257B38`) loops i = 0, 1 and calls
the accessors `0x0223EC18` (+6 / +0xA), `0x0223EC44` (+7 / +0xB) and `0x0223EC70` (+8 / +0xC) with i, then
passes the three values to `0x02258B98`. The skill id passed in is the one in the action struct (+2), with no
offset added.

Boot tests (enemy id 0 set to use skill 1, one word changed at a time):
* skill 1 word 4 (3) = 999: the enemy's attack was a critical hit with maximum damage.
* skill 2 word 4 (30) = 999 with the enemy on skill 1 only: normal damage, so an edit of a skill record affects only that skill.
