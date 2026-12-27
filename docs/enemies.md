# Enemy records and battle units

Wild encounter enemy ids (`data/encounters.txt`) are **not** species ids. They index a table of 582 enemy
records of 0x38 bytes at ARM9 `0x0213782C` (`enemy_get_record`, `0x020AC8B0`; returns 0 for out-of-range ids).
Each record names the species and carries the level, HP, stats, skills and rewards. Edit them with
`data/enemies.txt` (`tools/enemy_data.py`; file format: `docs/data_tables.md`).

## Code path
```
script op 96 -> encounter_build_wild_party        stores enemy ids at battle_struct+0xC+2i
   -> battle entry 0x02254E6C (overlay 2)         reads those ids
        battle_setup_enemy(slot 6+i, enemy id, flag)   fills the unit (0x114 bytes) at 0x0225FB7C + slot*0x114
          species_get_info(record.species), copies stats, skills and rewards
```
The player's team uses slots 0-5 and enemies use slots 6 and up. The fields of a unit: [battle](battle.md).

## Record layout (u16 words; species, level, HP, stats, skill word 13, Bits and EXP boot-verified in-game; rest inferred)
| word | field | meaning |
|---|---|---|
| 0 | `species` | species id (script ids, `docs/digimon_data.md`) |
| 1 | `flags`, `level` | low byte: flags (bits 1-7 are copied to unit+0x6F); high byte: level (verified: 0x32 showed Lv 50) |
| 2-3 | `hp` | HP (u32, verified: 9999 gave visibly more HP; copied to unit+0x34/+0x38) |
| 4 | `attack` | attack (verified: 999 hit far harder) |
| 5 | `defense` | defense (verified: 999 made hits do almost nothing) |
| 6 | `speed` | speed (verified: 999 acted first every turn) |
| 7 | `evasion`, `accuracy` | two bytes, added to the hit formulas ([battle](battle.md)); evasion can be negative |
| 8 | `critical` | low byte: chance of a critical hit in percent. The high byte (`unk_11`) is unknown |
| 9-12 | `trait_1` to `trait_4` | traits, by name ([digimon_data](digimon_data.md)) |
| 13-16 | `skill_1` to `skill_4` | skill ids (0xFFFF = none); word 13 verified: id 1 gave the enemy "Frothy Spit" |
| 17-20 | `skill_1_chance` to `skill_4_chance` | chance of each skill in percent (inferred: the four add up to 100 in all 582 records and are 0 exactly where the skill slot is empty) |
| 22-23 | `bits` | Bits reward, u32 (`battle_calc_reward` sums unit+0x24) |
| 24-25 | `exp` | EXP reward, u32 (unit+0x20) |

The other fields (`unk_XX`) are not understood yet.

## How the battle unit is built from a record (`battle_setup_enemy`, `0x0225309C`)
For an enemy slot the record is `r6`:

| record offset | goes to | note |
|---|---|---|
| +0 (s16) | unit+0x28 | species id |
| +2 low byte >> 1 | unit+0x6F; bit 0 -> unit+0x72 | flags |
| +3 | unit+0x70 | level |
| +4 (u32) | unit+0x34, +0x38 | HP |
| +8, +0xA, +0xC (s16), +0xE (s8) | unit+0x90..0x9C | stats via `0x02023CB0` (attack, defense, speed, evasion) |
| +0xF | unit+0xA0 | accuracy, via `0x02023CF8` |
| +0x10, +0x11 | unit+0xAA, +0xAC | critical chance, unknown |
| +0x12 + 2i (words 9-12) | unit+0x62 + 2i | traits |
| +0x1A + 2i (words 13-16) | unit+0x40 + 2i | skill ids, used directly as skill table indexes |
| +0x22 + 2i (words 17-20) | unit+0x50 + 2i | chance of each skill (inferred) |
| +0x2C | unit+0x24 | Bits reward |
| +0x30 | unit+0x20 | EXP reward |

If the first skill id is negative the unit gets default skill 0x206 (518). The species record is only used for
other unit fields (+0x6A, +0xAE..+0xB1, ...), not for the skill list.

## Scripted battles (bosses and tamers)
Fixed fights are set up by event scripts, not by `STAGE_DATA.PAK`. Before script op 96 (`encounter_start`) the
script runs a few ops that fill the battle struct (`0x022328F0 + 0xC`):

| op | handler | effect |
|---|---|---|
| 101 | `0x020A0BA0` | five operands: enemy id per formation slot (-1 = empty); writes ids at +0xC and slot numbers at +0x1C |
| 102 | `0x020A0C20` | bit mask, sets battle options in byte +0x21, such as no Escape ([list](script_commands.md)) |
| 103 | `0x020A0CAC` | stores the music of the battle at +0x26 |
| 104 | `0x020A0CC8` | stores the background of the battle at +0x24 |
| 105 | `0x020A0CE4` | `EncounterStructInit` (clears the struct from the context values) |

Op 96 only rolls a wild party when the first enemy id is still -1, so a script that used op 101 gets exactly
those enemies. `data/battles.txt` (`tools/battles.py`) lists all 189 op-101 sites (script, offset, enemy ids with
names) and `make build` applies edits. The enemy ids index `data/enemies.txt`.

A record can be used by many battles and encounters. To change one boss or tamer fight only, change its line in `data/battles.txt`.
