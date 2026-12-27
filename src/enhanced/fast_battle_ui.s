; Turn-order plates, status signs, damage numbers and HP panel slides play 2x faster.
;
; The battle UI update (0x0223F32C) calls one updater per widget. The routines here run the updater a second time in the
; same frame, so every position, limit and end state stays the original one. The battle sequencer waits for all of
; these to finish, so turns get shorter too.
@module overlay9_0002
@org 0x0223F348 arm
    bl PanelsTwice                  ; was: bl UnitPanelsUpdate
@org 0x0223F34C arm
    bl PlatesTwice                  ; was: bl BattleSub_022435B8
@org 0x0223F378 arm
    bl SignsTwice                   ; was: bl BattleSignsUpdate

@module arm9
; Plates: only while something moves, so idle blinking keeps its speed.
@free PlatesTwice arm
    push {r4, lr}
    bl 0x022435b8
    bl TurnPlatesMoving
    cmp r0, #0
    popeq {r4, pc}
    pop {r4, lr}
    b 0x022435b8

; Pop-up signs ("ATTACK DOWN!", MISS, CRITICAL!, LEVEL UP!, ...): always.
@free SignsTwice arm
    push {r4, lr}
    bl 0x022442bc
    pop {r4, lr}
    b 0x022442bc

; HP panels: only in the six slide states and while no menu is open, because the same function reads the menu buttons.
; [0x0225F900] is the battle UI state; +0x500 is the menu state (0 = none), +0x4FC the panel state.
@free PanelsTwice arm
    push {r4, lr}
    bl 0x022489ac
    mov r0, #0x2200000
    orr r0, r0, #0x5f000
    ldr r0, [r0, #0x900]
    ldr r1, [r0, #0x500]
    cmp r1, #0
    bne done
    ldr r1, [r0, #0x4fc]
    sub r2, r1, #0                  ; 0x065   (compared in two halves: not all are ARM immediates)
    cmp r2, #0x65
    beq again
    sub r2, r1, #0                  ; 0x0C8
    cmp r2, #0xc8
    beq again
    sub r2, r1, #0x100              ; 0x12D
    cmp r2, #0x2d
    beq again
    sub r2, r1, #0x100              ; 0x190
    cmp r2, #0x90
    beq again
    sub r2, r1, #0x300              ; 0x3E9
    cmp r2, #0xe9
    beq again
    sub r2, r1, #0x400              ; 0x44C
    cmp r2, #0x4c
    beq again
done:
    pop {r4, pc}
again:
    pop {r4, lr}
    b 0x022489ac

; Damage and heal numbers (task 0x02111994)
@org 0x02111D1C arm
    add r0, r0, #2                  ; bounce counter, was #1
@org 0x02111D5C arm
    mov r0, #0xf                    ; hold for 15 frames, was 30
