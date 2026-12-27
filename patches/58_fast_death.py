"""Enemy Digimon death animation plays 2x faster.

On defeat the battle sequencer (op 0x0C, 0x0225D1E8; op 0x0D, 0x0225D394, for a single removed unit) calls
0x022451FC, which ramps the sprite blend value from 0 up to 100 in 0x02245600 and then hides the sprite. The
sequencer waits a fixed 60 frames before it removes the turn plate.
* Ramp step 2 -> 4 per frame (50 -> 25 frames; 100 is a multiple of 4, so the equality check still hits).
* Wait 60 -> 30 frames in both ops.
The opposite ramp (100 -> 0 at 0x022456D0) is a Digimon appearing, not dying, and keeps its speed. Sequencer op
0x0F (a Digimon fades out, changes position and fades back in) shares the first ramp; its waits are unchanged.
"""
import armasm

SITES = [
    (0x02245658, "add r0, r1, #2", "add r0, r1, #4"),
    (0x0225D20C, "mov r7, #0x3c", "mov r7, #0x1e"),
    (0x0225D3B8, "mov r5, #0x3c", "mov r5, #0x1e"),
]


def apply(rom):
    ov = rom.overlay(2)
    for addr, old, new in SITES:
        ov.patch(addr, armasm.asm(addr, new), expect=armasm.asm(addr, old))
    rom.log("Enemy death animation 2x (fade and wait)")
