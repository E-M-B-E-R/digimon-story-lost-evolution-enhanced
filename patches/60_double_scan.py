"""Double the scan data gained from each scan.

`battle_scan_gain` (overlay 2, 0x02252800) returns the scan percentage for one scan (stage based +
random + equipment bonus), or -1/-2 for errors. Its caller stores the value for the result display and
passes it to `dex_set_scan_rate`, so doubling the return value (0x0225290C) keeps the display and the
stored amount consistent. The dex caps the total at 255.
"""
import armasm

ADDR = 0x0225290C


def apply(rom):
    rom.overlay(2).patch(ADDR, armasm.asm(ADDR, "lsl r0, r5, #1"),
                         expect=armasm.asm(ADDR, "mov r0, r5"))
    rom.log("Scan gain doubled (0x0225290C)")
