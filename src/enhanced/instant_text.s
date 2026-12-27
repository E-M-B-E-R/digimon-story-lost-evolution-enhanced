; Dialogue text appears all at once instead of one character at a time.
;
; msg_box_task (0x020A4C54) stores the number of characters to reveal per step at task+0x5C: -1 (whole page) if the
; window has flag 0x8, otherwise 1. Here it uses the page's character count (task+0x58) instead of 1.
; It has to be the real count, not -1: the task adds it to its position and only goes to the next page when the position
; reaches the page's count, so -1 made messages of several pages skip their later boxes.
@module arm9
@org 0x020A4DAC arm
    ldreq r0, [r5, #0x58]           ; was: moveq r0, #1
