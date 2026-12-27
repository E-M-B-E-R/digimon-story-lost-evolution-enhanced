# Battle animation timing

## HP / MP bar drain speed

Gauge bars are generic "BAR_" objects (arm9): `Sub_0209AC94` = `bar_set(bar, newTarget, rate)`,
per-frame update at `0x0209B030`. The bar value is 20.12 fixed point and moves by `rate` per
frame (falling mode subtracts, rising mode adds; a negative rate is treated as 0).

`battle_hp_mp_bar_retarget` (overlay 2, `0x02242634`) runs for each battle unit slot and, when the
unit's HP (`unit+0x34`) or MP (`unit+0x3C`) differs from the bar target, calls `bar_set` with

    rate = round(4096.0 * 0.01 * (oldTarget - newValue))     ; 20.12 units per frame

so the bar drains by 1% of the change per frame: about 100 frames (~1.7 s) for any damage
amount. Verified from the disassembly (soft-float calls `0x02023CB0` int->float,
`0x020246D8` multiply, `0x02024358` float->int).

Editable constants (32-bit float literals in the overlay 2 literal pool):

| Address | Value | Meaning |
|---|---|---|
| `0x022427CC` | `0x3C23D70A` (0.01) | fraction of the change per frame. `0x3CA3D70A` (0.02) = twice as fast, `0x3D23D70A` (0.04) = four times |
| `0x022427C0` | `0x45800000` (4096.0) | 20.12 scale; leave alone |

The same pair appears at `0x02247E6C`/`0x02247E60` (a second bar-update function in
`unknown_02243A6C.s`, which also calls `bar_set` at `0x02247C5C`, `0x02247CEC`, `0x02247DE8`), and
other 0.01 literals sit at `0x0223BE0C`, `0x02251248`, `0x02251748`. Other `bar_set` callers:
`0x0223BD24`/`0x0223BD6C` (`battle_draw_hp_text_a`), `0x020B8E3C`, `0x02113698`.
Boot test results: patching only `0x022427CC` did **not** change the bar speed. The bars are driven by
three updaters that each have their own copy of the literal: `0x02242634` (literal `0x022427CC`),
`0x02247B9C` (literal `0x02247E6C`) and `0x0223BC4C` (literal `0x0223BE0C`). All three must be
changed together. A factor of 100.0 makes the bar jump instantly, 0.02 (2x) was too small to notice,
and 0.1 (10x, `0x3DCCCCCD`) was confirmed visibly faster in a boot test. Use roughly 0.04-0.1 for
a noticeable speed-up. The copies at `0x02251248`/`0x02251748` are not used by these.

## Sprite animation speed (attack / effect animations)

Battle sprites are the same "objects" used everywhere in arm9 (`obj_create`, `0x020849AC`), animated
with the standard NNS cell-animation player (`SPR_NANR.PAK` data):

1. `obj_tick_list` (`0x02085C28`) runs `obj_tick` (`0x02085C60`) for every object in three lists each frame.
2. `obj_tick` calls `nns_anim_tick(obj+0x48, obj+0xBC)` unless `obj+0x28` bit 0 (paused) is set.
3. `nns_anim_tick` (`0x02029110`) adds `frames * controllerSpeed` (20.12 fixed point) to the
   animation clock and steps to the next frame whenever the clock reaches the frame's duration.
   Anything waiting on "animation finished" follows automatically.

`obj+0xBC` is the per-object tick, 0x1000 = 1.0 frame per game frame. `obj_create` initialises it
with `mov r0, #0x1000` at **`0x02084BAC`** (`01 0A A0 E3`). `obj_set_anim_speed`
(`0x02085648`, `handle, speed`) overwrites it; only the field actor update calls it (every
frame: 0x1000; the 0x1800 case is never reached), so field actors are unaffected by the default.
`patches/56_fast_walk.py` uses 0x2000 for the player and followers while they walk.

### 2x speed
Change the word at `0x02084BAC` to `02 0A A0 E3` (`mov r0, #0x2000`). Every sprite animation that
keeps the default then runs at 2x: battle attack/effect/Digimon animations plus menu and UI sprite
animations (cursors, icons). Field actors keep their own speed. Other values: `0x1800` = 1.5x,
`0x4000` = 4x. For battle only, leave the default alone and call
`obj_set_anim_speed(handle, 0x2000)` after each battle object is created (spawn sites are in
overlay 2, e.g. the setup around `0x02245874`). Boot test: `build/test_anim2x.nds` (patch not committed).

Not affected: fixed-length waits counted in frames (the 50-frame waits below), HP bar drain, camera
moves, sound, and BTLEFFPK effect timing (see below). Edit those separately.

## Other battle timers found

- `0x0223C800`: a small state machine with two 50-frame (`cmp #50`) waits at `0x0223C8B0` and
  `0x0223C968` (it starts and stops a screen effect; it is not part of BTLEFF).
- `0x0223DFA8`: 6-frame counter. `0x02241810`, `0x02241B04`, `0x02241B4C`: 6-frame counters in
  `battle_result_screen`.

## BTLEFF.BIN battle effect scripts

`BTLEFF.BIN` (174528 bytes) is 1300 u32 offsets followed by 1300 scripts, loaded with
`BTLEFFPK.PAK` by `battle_load_effect_data` (`0x0223F188`). Each script is a list of 8-byte commands
`(s16 op, s16 a, s16 b, s16 c)` ended by a negative op. `tools/btleff.py [id]` prints them. The
interpreter is `btleff_script_run` (arm9 `0x0208ED34`, current pointer at `0x0223271C`).

| op | meaning (a, b, c) |
|----|-------------------|
| 0 | `fade_target`: screen brightness target = a + 31 (a is -8..0) |
| 1 | `fade_wait`: ramp the brightness one step per frame toward the target, then continue |
| 4 | `spawn_sprite`: effect sprite id a at x = b, y = c (`0x0208DF28`) |
| 5, 8 | `spawn_frmd`: start BTLEFFPK entry a at (b, c) in the next effect slot (`0x0208DD44`); 8 is the same with flag 1 |
| 6 | `marker`: publish event number a (20, 60, ...); battle logic polls and clears it (`0x0208ED1C`) |
| 7 | `wait_effects`: wait until no effect slot is playing (`0x0208DECC`) |
| 9 | `set_flags`: non-zero a / b set coordinate-mode bits 0 / 1 in `0x02232736` |
| 10 | float based motion (a = vector index, c = duration), 63 scripts; not fully decoded |

So there are **no frame counts in BTLEFF.BIN**. Effect timing comes from each BTLEFFPK entry and the
playback code, and the script waits for it with op 7. Example, script 10: fade, spawn two sprites,
marker 3, wait, spawn two FRMD effects, marker 60, wait, fade back, end.

### Effect (FRMD) timing

Each `BTLEFFPK.PAK` entry starts with `FRMD`, a u32 frame count at +4 and 12-byte frame records at
+0x18; the first s16 of a record is the frame duration. `btleff_slots_tick` (`0x0208E000`) adds one
tick per frame at `0x0208E104` (`add r0, r0, #1`) and goes to the next frame when
`duration < ticks >> 1`, so a frame lasts `2 * duration + 2` ticks.

**2x effect speed:** change the word at `0x0208E104` from `01 00 80 E2` to `02 00 80 E2`
(`add r0, r0, #2`). Scripts stay in step because op 7 waits for the slots to finish.

Sprite effects (op 4) are ordinary sprite objects and follow the sprite speed constant at
`0x02084BAC`. The HP/MP bar drain is three constants (`0x0223BE0C`, `0x022427CC`, `0x02247E6C`, above). Boot test of all three
(sprite 2x, effect timer 2x, HP bar 0.02): `build/test_effect2x.nds` (patch not committed).

## HP/MP bar speed: the three updaters

The three overlay 2 bar updaters are `battle_hp_mp_bar_retarget` (`0x02242634`, literal `0x022427CC`),
`battle_hp_mp_bar_retarget_b` (`0x02247B9C`, literal `0x02247E6C`) and `battle_draw_hp_text_a`
(`0x0223BC4C`, literal `0x0223BE0C`). Each stores `0.01` as its own float literal, so a speed change has to
hit all three. `patches/40_fast_hp_bars.py` sets them to `0.08` (8x faster drain).

## Speeding up only the move effects

`btleff_spawn_sprite` (`0x0208EAFC`) is where BTLEFF op 4 creates an effect sprite: `ObjCreate`
(`0x020849AC`) at `0x0208EB90`, then the handle is stored in the table at `0x022326B0`
(`str r0, [r1, r6, lsl #2]` at `0x0208EB98`). Calling `obj_set_anim_speed(handle, 0x2000)` right after the
create speeds up only effect sprites, whereas the global default at `0x02084BAC` also changes Digimon and UI.
The FRMD effect timer (`0x0208E104`) is advanced by 2 instead of 1 to speed up the frame-table effects.
`patches/50_fast_battle_moves.py` does both, using a 32-byte stub in arm9 free space at `0x0214691C`.

## Battle rewards (traced)

`battle_calc_reward` (overlay 2, `0x02240214`): param 0 returns EXP, param 1 Bits. Loop at `0x02240240`..: per-enemy
EXP (`[enemy+0x20]`, `0x02240244`) or Bits (`[enemy+0x24]`, `0x0224024C`) is summed, percent bonuses are applied,
then a flat bonus is added to EXP at `0x022402B0`. The result screen, EXP distribution and Bits payout (callers
`0x02240358`, `0x02241364`, `0x022413BC`) share it. `patches/70_double_exp.py` multiplies the EXP total by 8 (a helper at the `b` at `0x022402B4`) and `80_double_bits.py` shifts the
per-enemy Bits left by 1.

## Battle waits (patch 55)

`patches/55_fast_battle_waits.py` halves the fixed frame waits: the two 50-frame compares (`0x0223C8C4`,
`0x0223C97C`) become 25, and the four result-screen 6-frame compares (`0x022417DC`, `0x02241824`,
`0x02241B18`, `0x02241B60`) become 3. Digimon idle sprites are never touched, so they keep speed 0x1000.

## Enemy death fade (patch 58)

Enemy battle sprites use a blend value kept in bytes `+0x23C` (current) and `+0x23D` (target), 0..100, of the battle
display state. `0x02245600` (per frame) steps it toward the target and `0x022455D0` applies it.

* **Dying / leaving:** `0x022451FC` sets 0 -> 100. The step is +2 at `0x02245658` (50 frames); at 100 the sprite's
  hidden bit (`+0x23F`) is set. Used by sequencer ops `0x0C` (`0x0225D1E8`, every unit at 0 HP), `0x0D` (`0x0225D394`,
  one unit) and `0x0F` (`0x0225D5F0`, fade out, change position, fade in).
* **Appearing:** `0x02245230` clears the hidden bit and sets 100 -> 0. The step is -2 at `0x022456D0`.

Ops `0x0C` and `0x0D` also wait 60 frames (`0x0225D20C`, `0x0225D3B8`) before removing the turn plate, so the wait has to
be shortened along with the fade. `patches/58_fast_death.py` halves both. An earlier attempt changed `0x022456D0`, the
appearing direction, which is why it had no effect on deaths.

## Battle UI animations (patch 57)

`0x0223F32C` (overlay 2) is the per-frame battle UI update; it calls one updater per widget. The UI state is at
`[0x0225F900]`.

| Widget | Updater | Timing | "Still running" check used by the sequencer |
|---|---|---|---|
| Turn-order plates, current-turn panel | `0x022435B8` | plates 4 px/frame, panel 8 px/frame, target marker 25-frame wait | `0x02242158` (count of moving plates, `+0x6FA`) |
| Pop-up signs (sprite `0x697 + kind`, 44 kinds; 1693 = "ATTACK DOWN!") | `0x022442BC`, spawned by `0x02243F54` | rises 1 px every 2nd frame, 40 frames | `0x02244198` |
| Damage / heal numbers | task `0x02111994`, spawned by `0x021117BC` | 34-frame bounce, then 30-frame hold | `0x02111918` |
| HP panels (state `+0x4FC`) and battle menus (state `+0x500`) | `0x022489AC` | 8 px/frame in states `0x65, 0xC8, 0x12D, 0x190, 0x3E9, 0x44C` | `0x02247B2C` |

`patches/57_fast_battle_ui.py` runs the first, second and fourth updater twice per frame (plates only while moving,
panels only in the slide states with no menu active) and doubles the number counter. After a hit the sequencer
waits for both the numbers and the signs (`0x0225C940`), so they have to be changed together.

Unchanged: text banners at the top of the screen (`0x02246D34`, last argument = 60 frames).
