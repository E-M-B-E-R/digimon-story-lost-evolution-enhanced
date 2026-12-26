"""Field actors (player and partner Digimon) move 2x faster outside of battle.

Actor movement speed is set at 0x020A745C..0x020A749C: per axis `speed = fixed12(distance_component * scalar)`
stored at actor+0x68 / +0x6C, which the per-frame actor update (0x020A7DE0) feeds to a move-toward helper
(0x02079BE8) as the maximum step. Shifting the 20.12 result by 11 instead of 12 doubles it.
The walking animation (actor update, 0x020A6CB0, speed 0x1800 while moving) is raised to 0x3000 so the legs keep up;
standing animations keep 0x1000.
"""
import armasm

SPEED_SITES = [
    (0x020A7474, "lsr r2, r3, #0xc", "lsr r2, r3, #0xb"),
    (0x020A7478, "orr r2, r2, r1, lsl #20", "orr r2, r2, r1, lsl #21"),
    (0x020A7494, "lsr r2, r3, #0xc", "lsr r2, r3, #0xb"),
    (0x020A7498, "orr r2, r2, r1, lsl #20", "orr r2, r2, r1, lsl #21"),
    (0x020A6CB0, "mov r1, #0x1800", "mov r1, #0x3000"),
]


def apply(rom):
    a9 = rom.arm9
    for addr, old, new in SPEED_SITES:
        a9.patch(addr, armasm.asm(addr, new), expect=armasm.asm(addr, old))
    rom.log("Field actor walk speed 2x (movement step and walk animation)")
