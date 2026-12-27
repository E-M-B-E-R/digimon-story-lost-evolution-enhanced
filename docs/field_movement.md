# Field (overworld) movement

Traced from the ARM9 code; the walking parts were also run in an emulator harness on the original routines.

## Per-frame update

`0x020A6954` (`manager, input_enabled, map w, map h`) updates up to 0x30 field actors, once per frame. It has two call
sites, `0x020AC1C4` and `0x020AC294`. `chr_get` (`0x020A6920`) returns the actor for an index. Positions are 20.12
fixed point.

| Actor offset | Meaning |
|---|---|
| `+0x08` | type flags (below) |
| `+0x10` | sprite object handle |
| `+0x1C` | per-frame state; bits 0-4 are cleared at the start of each update, bit 0 = moving; bit 16 = scripted move in progress |
| `+0x28`, `+0x2C` | current x, y |
| `+0x30`, `+0x34` | wanted x, y for this frame, before collision and map limits |
| `+0x38`, `+0x3C` | x, y distance moved this frame |
| `+0x40` | facing direction |
| `+0x58` | scripted-move flags (bit 1 = start a move); target x, y at `+0x60`, `+0x64`, speed per axis at `+0x68`, `+0x6C` |
| `+0x80` | position trail (actors with flag 0x80) |

| Flag in `+0x08` | Meaning |
|---|---|
| `0x40` | player: reads the D-pad |
| `0x80` | records its position on the trail |
| `0x100`, `0x200`, `0x400` | follower 1, 2, 3 |
| `0x800` | follower is detached and does not use the trail |

## Player

`0x020A7C44` (`actor, input_enabled`) reads the held keys (`0x0207A3B0`) and moves 2 px per frame (`0x2000`) on each
pressed axis; on a diagonal the y step is halved to 1 px. Collision is applied afterwards to the distance at `+0x38` by `0x020A7D78` (-> `0x020A8708`), for actors with type flag 2 or 4.

There is no running: the update would play the walk animation at 1.5x (`0x1800`, `0x020A6CB0`) when bits 0 and 1 of
`+0x1C` are both set, but no code was found that sets bit 1 after it is cleared.

## Following Digimon

Actors with flag 0x80 push x, y and direction (3 halfwords) on a 40-entry trail every frame in which bit 0 of
`+0x1C` is set. `0x020A6748` gives a follower trail entry 10, 20 or 30, so followers have no speed of their own: they repeat the
player's path a fixed number of entries behind.

## Scripted moves

`0x020A73B8` starts a move to a target position and `0x020A7DE0` steps it every frame. It is used by NPCs and cutscenes, not
by D-pad walking.
