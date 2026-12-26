"""Dialogue text appears all at once instead of one character at a time.

The message box task (`msg_box_task`, ARM9 0x020A4C54) stores the per-frame reveal count at task+0x5C
when it starts a page: -1 (draw the whole page) if the window has flag 0x8, otherwise 1 character.
Using the page's character count (task+0x58) as the reveal count draws every page in a single frame. It must be
the real count, not -1: the task advances its position by the reveal count and only moves on to the next page
once that position reaches the page's count, so -1 made multi-page messages redraw and skip their later boxes.
Windows with flag 0x8 keep the original -1 (they only ever show one page).
"""
import armasm

ADDR = 0x020A4DA8  # subne r0, r4, #1 ; moveq r0, #1
OLD = armasm.asm(ADDR, "subne r0, r4, #1") + armasm.asm(ADDR + 4, "moveq r0, #1")
NEW = armasm.asm(ADDR, "subne r0, r4, #1") + armasm.asm(ADDR + 4, "ldreq r0, [r5, #0x58]")


def apply(rom):
    rom.arm9.patch(ADDR, NEW, expect=OLD)
    rom.log("Dialogue text is drawn instantly (0x020A4DA8)")
