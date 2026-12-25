"""Multiply the scan data gained from each scan by 6.

`battle_scan_gain` (overlay 2, 0x02252800) returns the scan percentage for one scan (stage based +
random + equipment bonus), or -1/-2 for errors. Its caller stores the value for the result display and
passes it to `dex_set_scan_rate`, so scaling the return value (0x0225290C, `mov r0, r5` right before the
`pop {r3, r4, r5, pc}`) keeps the display and the stored amount consistent. The `bl` there is safe because
lr was already pushed. The helper lives in arm9 free space. The dex caps the total at 255.
"""
import armasm

ADDR = 0x0225290C
HELPER = 0x02146D64  # arm9 free space (src/freespace.txt), after the EXP helper of patch 70


def apply(rom):
    code = armasm.asm(HELPER, """
        add r0, r5, r5, lsl #1
        lsl r0, r0, #1
        bx lr
    """)
    rom.arm9.patch(HELPER, code, expect=bytes(len(code)))
    rom.overlay(2).patch(ADDR, armasm.asm(ADDR, f"bl {HELPER:#x}"),
                         expect=armasm.asm(ADDR, "mov r0, r5"))
    rom.log("Scan gain x6 (0x0225290C)")
