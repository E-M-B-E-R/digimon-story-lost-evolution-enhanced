; Enemy Digimon vanish 2x faster when they are defeated.
;
; The fade steps from 0 to 100 and ends on an equality check, so the step must divide 100. The battle sequencer (ops 0x0C
; and 0x0D) also waits a fixed time before it removes the turn plate, so both have to change.
; The opposite fade at 0x022456D0 is a Digimon that appears; it keeps its speed. Op 0x0F (a Digimon changes its position)
; shares the first fade; its waits are unchanged.
@module overlay9_0002
@org 0x02245658 arm
    add r0, r1, #4                  ; was #2: 25 frames instead of 50
@org 0x0225D20C arm
    mov r7, #0x1e                   ; was #0x3c: 30 frames instead of 60
@org 0x0225D3B8 arm
    mov r5, #0x1e                   ; was #0x3c
