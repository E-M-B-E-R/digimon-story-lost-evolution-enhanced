"""Dialogue text appears all at once instead of one character at a time.

The message box task (`msg_box_task`, ARM9 0x020A4C54) stores the per-frame reveal count at task+0x5C
when it starts a page: -1 (draw the whole page) if the window has flag 0x8, otherwise 1 character.
Making the second case -1 as well draws every page in a single frame.
"""
import armasm

ADDR = 0x020A4DA8  # subne r0, r4, #1 ; moveq r0, #1
OLD = armasm.asm(ADDR, "subne r0, r4, #1") + armasm.asm(ADDR + 4, "moveq r0, #1")
NEW = armasm.asm(ADDR, "subne r0, r4, #1") + armasm.asm(ADDR + 4, "mvneq r0, #0")


def apply(rom):
    rom.arm9.patch(ADDR, NEW, expect=OLD)
    rom.log("Dialogue text is drawn instantly (0x020A4DA8)")
