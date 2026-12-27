# Battle animation timing

## HP / MP bar drain speed

Gauge bars are generic "BAR_" objects (arm9): `bar_set(bar, newTarget, rate)` (`0x0209AC94`),
per-frame update at `0x0209B030`. The bar value is 20.12 fixed point and moves by `rate` per
frame (falling mode subtracts, rising mode adds; a negative rate is treated as 0).

`battle_hp_mp_bar_retarget` (overlay 2, `0x02242634`) runs for each battle unit slot and, when the
unit's HP (`unit+0x34`) or MP (`unit+0x3C`) differs from the bar target, calls `bar_set` with

    rate = round(4096.0 * 0.01 * (oldTarget - newValue))     ; 20.12 units per frame

so the bar drains by 1% of the change per frame: about 100 frames (~1.7 s) for any damage
amount. Verified from the disassembly (soft-float calls `0x02023CB0` int->float,
`0x020246D8` multiply, `0x02024358` float->int).

Constants (32-bit float literals in the overlay 2 literal pool):

| Address | Value | Meaning |
|---|---|---|
| `0x022427CC` | `0x3C23D70A` (0.01) | fraction of the change per frame |
| `0x022427C0` | `0x45800000` (4096.0) | 20.12 scale |

Three functions of overlay 2 update the bars, each with its own copy of the 0.01:

| Function | Address | 0.01 at |
|---|---|---|
| `battle_hp_mp_bar_retarget` | `0x02242634` | `0x022427CC` |
| `battle_hp_mp_bar_retarget_b` | `0x02247B9C` | `0x02247E6C` (4096.0 at `0x02247E60`) |
| `battle_draw_hp_text_a` | `0x0223BC4C` | `0x0223BE0C` |

The bars do not use the 0.01 at `0x02251248` and `0x02251748`. Other callers of `bar_set`: `0x020B8E3C`, `0x02113698`.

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
frame: 0x1000; its 0x1800 case is never reached, see `docs/field_movement.md`), so field actors are unaffected by the default.

Fixed-length waits counted in frames (below), HP bar drain, camera moves, sound and BTLEFFPK effect timing do not
use this clock.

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

Scripts stay in step with the effects because op 7 waits for the slots to finish.

Sprite effects (op 4) are ordinary sprite objects and follow the sprite speed constant at `0x02084BAC`.

## Effect sprite creation

`btleff_spawn_sprite` (`0x0208EAFC`) is where BTLEFF op 4 creates an effect sprite: `obj_create`
(`0x020849AC`) at `0x0208EB90`, then the handle is stored in the table at `0x022326B0`
(`str r0, [r1, r6, lsl #2]` at `0x0208EB98`).
The FRMD frame-table effects use their own timer (`0x0208E104`).

## Battle rewards

`battle_calc_reward` (`0x02240214`) adds up what a battle gives. Parameter 0 returns EXP, 1 Bits. It sums the EXP (unit+0x20) or Bits
(unit+0x24) of every enemy, adds the percent bonuses of the equipment (effect 0x17 EXP, 0x16 Bits) and, for EXP, a flat bonus.

* `battle_result_setup` (`0x02240304`) stores and awards the EXP.
* `battle_result_screen` (`0x02240E24`) shows it and pays the Bits.

## Battle sequencer

The battle flow is a list of operations handled through the function table at `0x0225F5A4` (overlay 2, ops
`0x00`-`0x25`). A handler is called every frame and returns 1 when it is finished, so most battle pauses are a handler
that waits for an animation or counts down a fixed number of frames.

| Op | Handler | Use |
|---|---|---|
| `0x06` | `0x0225C7A4` | hit results; waits for the numbers (`0x0225C940`) and the signs (`0x0225C94C`) |
| `0x0B` | `0x0225D174` | clears unit status byte `+0x74` for the given slots and refreshes the bars |
| `0x0C` | `0x0225D1E8` | every unit at 0 HP dies |
| `0x0D` | `0x0225D394` | one unit is removed |
| `0x0F` | `0x0225D5F0` | a Digimon fades out, changes position and fades back in |

## Enemy death fade

Enemy battle sprites use a blend value, 0..100, kept in bytes `+0x23C` (current) and `+0x23D` (target) of the battle
display state. `0x02245600` steps it toward the target every frame and `0x022455D0` applies it.

* **Vanishing:** `0x022451FC` (`unit bit mask`) sets 0 -> 100. The step is +2 at `0x02245658` (50 frames); at 100 the
  sprite's bit in the hidden mask (`+0x23F`) is set. Used by ops `0x0C`, `0x0D` and `0x0F`.
* **Appearing:** `0x02245230` clears the hidden bit and sets 100 -> 0. The step is -2 at `0x022456D0`.

Both steps end on an equality check. Ops `0x0C` and `0x0D` also wait 60 frames
(`0x0225D20C`, `0x0225D3B8`) before the turn plate is removed.

## Battle UI animations

`0x0223F32C` (overlay 2) is the per-frame battle UI update; it calls one updater per widget. The UI state is at
`[0x0225F900]`.

| Widget | Updater | Called at | Timing | "Still running" check |
|---|---|---|---|---|
| Turn-order plates, current-turn panel | `0x022435B8` | `0x0223F34C` | plates 4 px/frame, panel 8 px/frame, marker 25-frame wait | `0x02242158` (moving count, `+0x6FA`) |
| Pop-up signs | `0x022442BC` | `0x0223F378` | 1 px up every 2nd frame, about 40 frames | `0x02244198` |
| HP panels (state `+0x4FC`) and battle menus (state `+0x500`) | `0x022489AC` | `0x0223F348` | panels slide 8 px/frame | `0x02247B2C` |
| Damage / heal numbers | ARM9 task `0x02111994`, spawned by `0x021117BC` | - | 34-frame bounce, then 30-frame hold | `0x02111918` |

* **Plates:** 6 records of 0x34 bytes; state at `+0x58C`, x at `+0x590`, y at `+0x594`. State `0x64` drops to its slot
  (`0x02242CCC`), `0xC8` slides out to the left, `0x12C` drops off the bottom.
* **Signs:** 5 slots of 0x14 bytes, spawned by `0x02243F54`. The sprite id is `0x697 + kind`, 44 kinds: MISS, CRITICAL!,
  stat and resistance changes (1693 = "ATTACK DOWN!"), status effects, LEVEL UP!, WEAK, RESIST. The last two do not rise.
* **HP panels:** the slide states are `0x65, 0xC8, 0x12D, 0x190, 0x3E9, 0x44C`. The same function reads the menu buttons.
* **Numbers:** the bounce counter is advanced at `0x02111D1C`; the hold is set at `0x02111D5C`.
* **Text banners** at the top of the screen are drawn by `0x02246D34`; its last argument is the time, normally 60 frames.
