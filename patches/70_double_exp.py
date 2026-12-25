"""Multiply the EXP awarded for defeating enemies by 10.

`battle_calc_reward` (overlay 2, 0x02240214; param 0 = EXP, param 1 = Bits) sums the per-enemy values, applies
percent bonuses and then adds a flat bonus. The EXP branch ends with `b 0x022402F0`; it is redirected to a
helper in arm9 free space that multiplies the final total (r4) by 10 before returning. The result screen,
EXP distribution and payout all call this function, so the displayed and awarded values agree.
"""
import armasm

JUMP = 0x022402B4
HELPER = 0x02146D58  # arm9 free space (src/freespace.txt)
RETURN = 0x022402F0


def apply(rom):
    code = armasm.asm(HELPER, f"""
        add r4, r4, r4, lsl #2
        lsl r4, r4, #1
        b {RETURN:#x}
    """)
    rom.arm9.patch(HELPER, code, expect=bytes(len(code)))
    rom.overlay(2).patch(JUMP, armasm.asm(JUMP, f"b {HELPER:#x}"),
                         expect=armasm.asm(JUMP, f"b {RETURN:#x}"))
    rom.log("Battle EXP x10")
