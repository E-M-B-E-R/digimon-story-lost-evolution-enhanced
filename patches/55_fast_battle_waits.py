"""Battle flow runs 2x faster: fixed frame waits in the battle overlay are halved.

Digimon idle sprites are untouched (they stay at the default animation speed; patch 50 only speeds up
effect sprites). Changed overlay 2 compare thresholds:
* 0x0223C8C4 / 0x0223C97C: the two 50-frame screen-effect waits -> 25 frames.
* 0x022456D0: the enemy sprite fade-out (blend alpha 100 -> 0, shown when an enemy faints) steps 10 per frame (5x)
  instead of 2. Start and end values are multiples of 10, so the equality check that ends the fade still hits.
* 0x022417DC / 0x02241824 / 0x02241B18 / 0x02241B60: 6-frame counters of the result screen -> 3 frames.
"""
import armasm

SITES = [
    (0x0223C8C4, "r0", 0x32, 0x19),
    (0x0223C97C, "r0", 0x32, 0x19),
    (0x022417DC, "r1", 6, 3),
    (0x02241824, "r1", 6, 3),
    (0x02241B18, "r1", 6, 3),
    (0x02241B60, "r1", 6, 3),
]


def apply(rom):
    ov = rom.overlay(2)
    fade = 0x022456D0
    ov.patch(fade, armasm.asm(fade, "sub r0, r0, #10"), expect=armasm.asm(fade, "sub r0, r0, #2"))
    for addr, reg, old, new in SITES:
        ov.patch(addr, armasm.asm(addr, f"cmp {reg}, #{new}"),
                 expect=armasm.asm(addr, f"cmp {reg}, #{old}"))
    rom.log(f"Battle waits halved at {len(SITES)} sites")
