# Digimon data (species, save records, give-Digimon chain)

Items marked (?) are inferred, not verified.

## Two species id spaces
* **Script / runtime ids (0..742)** - used by script ops 142/143 and the save. Master table: `tools/species_table.py`
  (index at `0x02154278`, 0x38-byte stat records at `0x021325EC`, 0x14-byte text records at `0x02129FC8`, name msg at text+0xE).
  Examples: 77 Agumon, 80 Dorumon, 85 Palmon, 90 ToyAgumon, 101 Falcomon, 109 Kudamon. Ids 0-53 are eggs.
* **BPDATA.BIN index** (253 records, battle data) is offset from the script id by about 18 for normal Digimon (Agumon: script 77, BPDATA 59).

The whole save is described in [save_data](save_data.md).

## Digimon record (0x78 bytes, partly inferred)
+0x00 u64 uid, +0x08 owner, +0x0C s16 species, +0x0E char[0x12] nickname, +0x24 flags (0x40 set on creation),
+0x28/+0x2A HP max/cur, +0x2C MP, +0x30..+0x34 other stats (?), +0x38 u16 scan rate (100-255, scales stats),
+0x36 u16 aptitude, +0x3A friendship (1-100), +0x3C level, +0x3D highest level, +0x40 u32 EXP, +0x44 u16 EXP (?), +0x46..+0x4C four skill slots (0xFFFF = empty), +0x4E weapon, +0x50 armor, +0x5C 12-byte sub-struct.

## Give-Digimon chain
Script op 142 `scan_rate_set(species, pct)` calls `dex_set_scan_rate`. Script op 143 `give_digimon(species, level)` calls
`party_create_digimon`, which calls `digimon_init_record`. The new uid goes to the script result registers.
Scripts use 0x64 (100%) before granting. Farm Island friends are in script 0006; partner recruits (Agumon, Gabumon) in 0019/0021.
`data/gifts.txt` lists all of these places with their species and level.

## Editing species stats
`data/species.txt` lists every 0x38-byte stat record with named fields (`docs/data_tables.md`), and `make build`
writes it back. Several script ids may share one record.

| offset | field | meaning |
|---|---|---|
| +2 | `stage` | evolution stage, `digiegg` to `mega`, then `special` (Omnimon, Armagemon, ...) |
| +3 | `family` | nine groups, tested against the `families` of equipment at `0x020C7540`; the names are the ones the game shows (`text/MESPAK01.tsv` 7:0 to 7:8) |
| +6 to +0xE | `hp`, `mp`, `attack`, `defense`, `speed` | base stats, in the order `digimon_init_record` copies them |
| +0x10 | `evasion` | chance to dodge, see [battle](battle.md) |
| +0x12 | `growth_flags` | bits 0-2: growth class used to scale the stats; bits 3-7: field skill (1 Bulldoze, 2 Tree Cut, 3 Ice Melt, 4 Dig, 5 Dive); bits 10-15: a mask of six choices, one of which is picked at random for a new Digimon (`0x020B0A08`) |
| +0x14 | `support_trait` | the menu calls it Support Skill: a trait that works on the neighbours in battle |
| +0x16 to +0x1C | `trait_1` to `trait_4` | traits, see below |
| +0x1E to +0x28 | `skill_1` to `skill_6` | skills; `skill_1` goes into the first slot of a new Digimon. `skill_6` is inferred: only 25 records use it, always with a valid skill id |

Agumon has Petite
Breath, Sharp Claw and Pepper Breath, Numemon Petite Water, Hydro Water, Nume-Sludge. The number of skills a Digimon
can use is derived from `skill_2` to `skill_4` (`0x0225B648`). The other fields are not yet understood.

## Traits
72 records of 10 bytes at ARM9 `0x02124948`: u16 1, u16 kind, s16 value, u16 name (`text/MESPAK00.tsv`), u16 description
(`text/MESPAK04.tsv`). Tables use the name (`Sniper`), or the number for "None", which exists twice (44 and 71). `none` is an empty slot. Some kinds:

| Kind | | Examples |
|---|---|---|
| 1, 2, 3 | attack, defense, speed | 52 Attack +1 (5) to 57 Attack +6 (100) |
| 4, 5 | accuracy, evasion | 17 Sniper (20), 20 Evasion (4) |
| 6 to 10 | resists poison, confusion, death, paralysis, sleep | 0 Poison Prevention (250) |
| 18, 19 | resists stun; status effects on enemies last longer | 42 Stun Barrier, 40 Skill User |
| 20, 21 | critical chance, running away | 23 Critical (1), 26 Runner (9) |

## Weaknesses and resistances
58 records of 6 bytes at ARM9 `0x02124568`: family, type (the low byte of `unk_04`), two elements that are resisted, two that are weak (-1 = none).
The game looks for the family and type of a species at start-up. Elements are the numbers used in `data/skills.txt`. There is no file in `data/`
for this table yet; change the numbers in `asm/arm9`.

## Digivolution tree (`data/evolution.txt`, `tools/evolution_data.py`)
The game stores the evolution lines as a 35-record table at `0x0215AB08` (0x18 bytes each; `0x020CF544` indexes it).
Each record has a pointer to a node list and the main chain of the line:

| offset | meaning |
|---|---|
| +0 | u32 pointer to the node list (0x02141xxx-0x02142xxx) |
| +4 | name message id (`Agumon Tree`, MESPAK00) |
| +6 | second id (name id + 364, unknown use) |
| +8 | 6 x u16 species ids: key Digimon, in-training, rookie, champion, ultimate, mega (0xFFFF = none) |
| +20 | extra species id (a special form such as Gallantmon CM), 0xFFFF = none |

The node list is the tree grid shown in the Digivolution Tree screen: 12-byte nodes
`col, row, kind, flag, species(u16), w6, w8, links`. Row 5 is the baby, 4 rookie, 3 champion, 2 ultimate, 1 mega and
row 0 the special forms. `kind` 0 is a normal species node, 3 a special node (species ids 531-536, the "Spots Eggs",
whose extra words are not understood), and 255 ends the list. `links` is one bit per line to another node (`0x020CF600`):
bits 0-4 go to columns 0-4 of the row above, bits 5-9 to columns 0-4 of the row below, bit 10 to the left and bit 11 to the right.
Both ends of a line have their bit. Bits 12-15 are not understood. The screen has 5 columns
and 6 rows with one node each. New nodes can be added ([adding_content](adding_content.md)).
The per-evolution requirements are a separate table (next section).

### Digivolution requirements (`data/evolution_requirements.txt`, `tools/evolution_req_data.py`)
Found at ARM9 `0x02127D70`: 314 records of 0x1C bytes, one per species id 54..367 (id, id, then 5 u32 condition
slots `type | value<<8`, `0xFF` = empty). Types: 0 level, 2 attack, 3 defense, 4 speed, 5 level cap,
6 aptitude, 7 friendship, 8 species befriended now, 9 befriended species, 11 item id (Digimentals / Spirits),
10 revived species. Verified against the GameFAQs evolution guide by garmmon (Koromon Lv5, Greymon Lv17 + FND 50,
GeoGreymon Lv19 ATK 115, MetalGreymon Lv27 DEF 100 FND 70, Baihumon Lv61 ATK 360 SPD 300 Apt 10). Levels are the
game's own values.

Note: the Conditions screen text is static (MESPAK04, string index = species id). `evolution_req_data.py` regenerates the string of any record you edit, so the display follows the table; unedited records keep their original text.

## Scan gain per scan (traced)

`battle_scan_gain` (overlay 2, `0x02252800`) computes the scan percentage gained by one scan: returns -2 if the
target has flag `0x20`, -1 for an invalid species, otherwise the stage-based gain plus a random part plus the
equipment bonus (accumulated in `r5`, returned at `0x0225290C`). Its only caller (`0x0223FDD8`) stores the value
for the result display and calls `dex_set_scan_rate` (`0x020AE754`; the rate is an 8-bit field capped at 255).
