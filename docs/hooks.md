# Adding code (hooks)

`src/*.s` holds new code; `make build` assembles it (`tools/hooks.py`) after the `asm/` modules.

```
@module arm9                 ; or overlay9_0002
@free MyRoutine arm          ; new code, placed automatically; `MyRoutine` is a symbol
    add r0, r0, #5
    bx  lr

@org 0x020A0410 arm          ; overwrite existing code in place with a jump to it
    ldr pc, =MyRoutine       ; (or `b`/`bl MyRoutine` when in range)
    .word MyRoutine
```
Any label of the `asm/` listings (e.g. `Display_02000A78`) can be used as an operand; edited code keeps working
after the listings are renamed only if the label name is updated.  Preserve r4-r11 in new functions.
Thumb functions need `.word Name+1` when their address is stored for `bx`.

## Where new code goes
You do not pick addresses. The build places each `@free` block and `@hook` stub in the first place with room:

1. The zero-filled ranges of `src/freespace.txt` (about 2.2 KB in the ARM9). The build refuses to place code over
   non-zero bytes.
2. The extra code block, up to 128 KB at `0x02278380`. It is always in memory, so hooks in overlays can use it too.

The extra code block is only added when something needs it, and only as large as needed. `make` prints its size. You can
also keep variables and tables there (`.word`, `.space`); like all ARM9 data they are not saved with the game.

### How the extra code block works
- `0x02278380` is where the last overlay ends and the game's heap used to start. The heap start comes from one constant
  at `0x02006514`. The build raises it past the block, so the game never touches that memory.
- The start-up code (`0x020009FC`) copies a list of blocks from the end of the ARM9 image to their addresses (the
  "autoload" list, two entries in the original). The build adds a third entry.
- The heap is one pool made at boot from all memory up to `0x023E0000` (`0x0207A058`), so it just becomes smaller by the
  size of the block.

Lowest free heap seen in melonDS:

| scene | original size (1437 KB) | with 124 KB of new code (1314 KB) |
|---|---|---|
| title | 1066 KB | 937 KB |
| field | 763 KB | 640 KB |
| battle (Susanoomon, Omnimon, IPDramon FM) | 497 KB | 374 KB |

Only a few scenes were measured. A hack that also makes the game load more at once (bigger maps, more sprites) should be
tested in its heaviest scenes.

## `@hook` and `@replace`

- `@hook <addr>` (ARM only) replaces the instruction at `<addr>` with a branch to a stub in free space. The stub saves r0-r3, r12, lr and flags, runs your code, restores them, runs the displaced instruction and returns to `addr+4`. Branches, calls, returns and PC-relative instructions cannot be displaced.
- `@replace <Name> <addr> <size> [arm|thumb]` replaces a whole function. If the new code fits it stays in place, else it moves to free space and the old address jumps to it, as with [functions of `asm/` that change their length](asm.md#functions-that-change-their-length). (`pinned` in older files has no effect.)
- `python tools/extract_func.py <module> <Name|0xADDR>` writes a verified, editable `src/funcs/<Name>.s`. Edit it, then `make build`. The same can be done in `asm/` itself; a file of its own is easier to share and survives `make asm`. Functions that do not disassemble cleanly are refused.

The ARM9 is ARMv5TE. The build refuses instructions it does not have, such as `movw`/`movt`, `uxtb` or `cbz`, because
they freeze the DS. The usual cause is an immediate that is not an encodable rotated byte (`mov r0, #286`). Use
`ldr r0, =286`, or build it with two instructions (`mov r0, #0x100` / `add r0, r0, #0x1E`).

A block that would overwrite an edit made in `asm/`, `data/` or another block also stops the build. An unedited
`src/funcs/*.s` file is ignored, so it never undoes an edit elsewhere.
