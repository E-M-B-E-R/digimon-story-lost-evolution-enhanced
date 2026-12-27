; The player and the partner Digimon that follow walk 2x faster on the field.
;
; field_actors_update (0x020A6954: manager, input_enabled, map w, map h) runs once per frame. A longer step would stop short of
; walls and spread the followers out, so the update runs a second time instead, for the player and followers only: path,
; collision and spacing stay the original ones. The second pass only runs while the player has control and holds the
; D-pad. NPCs and scripted movement keep their speed, because scripts time themselves around it.
;
; Bit 8 of input_enabled (kept at [sp, #4] by the update) marks the second pass.
; Encounters are counted per frame, not per pass, so there are about half as many battles per distance walked.
@module arm9
@org 0x020AC1C4 arm
    bl FieldUpdateTwice             ; was: bl FieldActorsUpdate
@org 0x020AC294 arm
    bl FieldUpdateTwice             ; was: bl FieldActorsUpdate

@free FieldUpdateTwice arm
    push {r4, lr}
    push {r0-r3}
    bl FieldActorsUpdate
    bl PadGetHeld
    tst r0, #0xf0
    beq out
    ldr r1, [sp, #4]
    cmp r1, #1
    bne out
    ldm sp, {r0-r3}
    orr r1, r1, #0x100
    bl FieldActorsUpdate
out:
    add sp, sp, #0x10
    mov r0, #1
    pop {r4, pc}

; Which actors take part. r0 = actor or 0 -> r6 = actor, flag Z set = skip it.
; The second pass skips all but the player and followers, detached followers (0x800) and scripted moves.
@free FieldActorFilter arm
    movs r6, r0
    bxeq lr
    ldr r1, [sp, #4]
    tst r1, #0x100
    beq run
    ldr r1, [r6, #8]
    tst r1, #0x740
    bxeq lr
    tst r1, #0x800
    ldreq r1, [r6, #0x1c]
    tsteq r1, #0x10000
    bne skip
run:
    cmp r6, #0
    bx lr
skip:
    cmp r6, r6
    bx lr

@org 0x020A6980 arm
    bl FieldActorFilter             ; was: movs r6, r0
@org 0x020A69D8 arm
    ldrb r1, [sp, #4]               ; was: ldr. Leaves out the marker bit

; Walk animation at 2x in the second pass. Replaces the 1.5x case, which the game never reaches.
@org 0x020A6CA0 arm
    ldr r0, [sp, #4]
    tst r0, #0x100
    ldr r0, [r6, #0x10]
    movne r1, #0x2000
    bne 0x020a6cbc
    mov r0, r0
