# Wild encounters (STAGE_DATA.PAK)

Decoder: `.venv/bin/python tools/encounters.py` (prints every map, stage table and drop row).
Code path, all in ARM9 and named in `symbols/arm9.sym`:

```
script op 96 encounter_start
  -> encounter_build_wild_party(battle_struct, map_id)        0x020A0410
       stage_data_open / drop_table_open                         (entry 0 / entry 1 of STAGE_DATA.PAK)
       stage_encounters_load(stage_id)                           (entry stage_id+2)
       group size: 1, or map word 14 when rand_range(100) >= map word 15
       per enemy: stage_encounter_pick  (weighted, flag-gated)  -> enemy id  -> battle_struct+0xC+2i
                  drop_row_roll(row)                              -> item id   -> battle_struct+0x2A+2i
  -> task 0x020A052C: transition effect, then the battle
```
`battle_struct` is the global at `0x022328F0 + 0xC`.  Stage id comes from script op 96's map
(`stage_map_default_stage`) or from op 99's argument.

## How often battles trigger
Walking battles are not random per step in a script; the map keeps a counter that ARM9 code updates every frame
(`field_encounter_step_check`, `0x020AA4CC`).  The event that starts the battle is registered by script op 99
(`script_op_099_stage_trigger` -> `script_encounter_zone_set` -> `field_encounter_zone_set`), which stores the
stage table's first two header words **h0** and **h1** (`stage <id> <h0> <h1>` in `data/encounters.txt`):

* The counter starts at 50000 (`field_encounter_counter_reset`).
* Only frames where the player is moving count.  Each one subtracts a step value `h0 + rand_range(h1 - h0)`;
  the step value is re-rolled every 100 frames.
* When the counter reaches 0 the event runs (script op 96 `encounter_start`) and the counter resets.
* So a battle starts after about `50000 / ((h0 + h1) / 2)` moving frames.  Typical values are h0 70-130 and
  h1 220-340 (roughly 250-330 frames, i.e. 4-5 seconds of walking at 60 fps).  **Larger h0/h1 = more battles**;
  scale both by the same factor to change the rate (halve them for twice as many battles, or set them so that
  `h0 >= h1` or negative to disable the zone).
* The map records' `group_size` / `group_percent` only set how many enemies join a battle, and the weights in a stage
  table only choose which enemy appears; neither changes how often battles start.
* The 50000 counter start value is the literal at `0x020AA084` (shared by every map).

Boot-tested: multiplying every stage's h0/h1 by 8 made battles about 8x more frequent while walking.

## Data layout
See the header of `tools/encounters.py`.  Summary:
* entry 0: 265 map records of 16 u32 (map id, default stage, flags, flag conditions, group size, group percent).
* entry 1: 247 drop rows, 6 x (chance in 1/1000, item id).
* entries 2..: stage encounter tables, 7 u32 per record: enemy id, four event-flag conditions,
  weight, drop row.  Records usually come in pairs of sets: one gated on flag 1210 clear and one on 1210 set
  (early-game and later-game enemies for the same stage).

## What this means for randomizing
* **Wild Digimon:** change the enemy id (record word 0) of the stage tables.  Enemy ids are **not**
  species ids: they index the enemy record table (`docs/enemies.md`, `data/enemies.txt`), whose word 0 is the species.
  Ids 428+ are gated by high flags (e.g. 2975): treat them as special/boss enemies and leave them alone.
* The enemy's species, level, stats and rewards come from its record in `data/enemies.txt`; changing only the
  enemy id in an encounter table picks a different record, changing the record's species changes every use of it.

## Corrections to earlier assumptions
* `BPLAYER.BIN` is **not** tamer teams.  Its entries are a count followed by (x,y) pairs, which look like
  battle-arena cell lists; no code references it by name.
* Tamer (trainer) opponent teams are not in STAGE_DATA or BPLAYER.  They are most likely set up by scripts
  or by the battle ops in overlay 2 and are still to be found.

## Editing (text -> ROM)
`data/encounters.txt` holds every map record, drop row and stage table as plain numbers with the species
name as a comment.  Edit it and run `make build`; `tools/build_asm.py` applies it through
`tools/data_text.py` (same-size or resized tables are both repacked).  Regenerate the file from a fresh
extract with `.venv/bin/python tools/data_text.py export`.  An unedited file rebuilds the original ROM exactly.

## Step value and item-menu use (traced)
* At `0x020AA568` the check computes `counter(obj+0x210) -= step(obj+0x214)`; step is re-rolled every 100 frames
  (`obj+0x218` countdown).  Scaling or zeroing the step is therefore the simplest way to change the rate globally.
* Field item use: `0x020D4130` (menu state machine) calls `0x020D46A0`; effect kind 10 (Gate Disk) is used at
  once through `0x020D4704` (consume + event flag 0x77), other kinds go to the Digimon select state.
* Event flags are bits tested/set/cleared by `0x020AD0DC` / `0x020AD05C` / `0x020AD09C` (limit 5000; scripts use <= 2996).
