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
  h1 220-340 (roughly 250-330 frames, i.e. 4-5 seconds of walking at 60 fps).  Larger h0/h1 means more
  battles; `h0 >= h1` or a negative value disables the zone.
* Frames are counted, not distance (`docs/field_movement.md`).
* The map records' `group_size` / `group_percent` only set how many enemies join a battle, and the weights in a stage
  table only choose which enemy appears; neither changes how often battles start.
* The 50000 counter start value is the literal at `0x020AA084` (shared by every map).

## Data layout
See the header of `tools/encounters.py`.  Summary:
* entry 0: 265 map records of 16 u32 (map id, row of `data/maps.txt`, default stage, place name, music, flags, flag conditions, group size, group percent).
* entry 1: 247 drop rows, 6 x (chance in 1/1000, item id).
* entries 2..: stage encounter tables, 7 u32 per record: enemy id, four event-flag conditions,
  weight, drop row.  Records usually come in pairs of sets: one gated on flag 1210 clear and one on 1210 set
  (early-game and later-game enemies for the same stage).

## Which Digimon appear
* The first number of an encounter row is an **enemy id**, not a species id: a row of `data/enemies.txt` ([enemies](enemies.md)), which holds the
  species, level, stats and rewards.
* Changing the enemy id picks another enemy record. Changing the species inside a record changes every place that uses the record.
* Enemy ids from 428 on depend on late event flags (such as 2975) and are special or boss enemies.
* Tamer and boss teams are not here but in `data/battles.txt`. `BPLAYER.BIN` does not hold teams either: its entries are lists of x, y pairs that look
  like places in the battle arena, and no code uses it by name.

## Editing
`data/encounters.txt` (`tools/data_text.py`) holds every map record, drop row and stage table; its comments show the columns and species. A
stage table can get longer or shorter. New maps, drop rows and stages: [adding_content](adding_content.md).

## Addresses
* The check at `0x020AA568` computes `counter(obj+0x210) -= step(obj+0x214)`; `obj+0x218` counts down to the next re-roll.
* Event flags are bits, tested by `0x020AD0DC`, set by `0x020AD05C` and cleared by `0x020AD09C`. See [flags](flags.md).
