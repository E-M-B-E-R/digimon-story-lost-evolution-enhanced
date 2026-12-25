"""HP/MP gauges drain 8x faster.

The three battle gauge updaters (overlay 2) each retarget a bar with
rate = 4096 * FRACTION * (old - new); FRACTION is 0.01 (about 100 frames per drain). Each updater has
its own copy of the float literal, so all three are changed: 0.01 -> 0.08.
See docs/battle_animation.md.
"""
import struct

OLD = struct.pack("<f", 0.01)
NEW = struct.pack("<f", 0.08)
LITERALS = (0x022427CC, 0x02247E6C, 0x0223BE0C)


def apply(rom):
    ov = rom.overlay(2)
    for a in LITERALS:
        ov.patch(a, NEW, expect=OLD)
    rom.log("HP/MP bar drain fraction 0.01 -> 0.08 (8x)")
