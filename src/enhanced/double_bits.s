; Bits from battles and from scripts are doubled. Quest rewards are doubled in data/quests.txt.
; Shop sales, item effects and other Bits are unchanged.

; Battles: battle_calc_reward adds the Bits of each enemy twice.
@module overlay9_0002
@org 0x0224024C arm
    addne r4, r4, r1, lsl #1        ; was: addne r4, r4, r1

; Scripts: op 122 adds an amount that is negative for costs. Only positive ones are doubled, before they are shown and paid.
@module arm9
@org 0x020A1E5C arm
    bl ScriptBits2x                 ; was: mov r4, r0
@free ScriptBits2x arm
    cmp r0, #0
    addgt r0, r0, r0
    mov r4, r0
    bx lr
