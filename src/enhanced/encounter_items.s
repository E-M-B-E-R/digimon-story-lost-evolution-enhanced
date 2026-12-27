; Three Key Items that control wild encounters: increase (948), disable (949) and reset (950).
;
; They were unused Key Items. Owning a Key Item is an event flag; theirs are 4980 to 4982 (data/item_effects.txt). The names
; and descriptions are messages 2567 to 2569 of text/MESPAK00.tsv and 2074 to 2076 of text/MESPAK04.tsv.
; State: flag 4990 = increased, 4991 = disabled, never both. Neither: normal rate. All flags are in the save file.
; Flag numbers are built with two instructions, because 0x137E is not an ARM immediate.
@module arm9

; field_encounter_step_check subtracts a number from the encounter counter at every step.
@org 0x020AA568 arm
    bl EncounterStep                ; was: sub r1, r2, r1
@free EncounterStep arm             ; r2 = counter, r1 = amount -> r1 = new counter
    push {r0-r2, lr}
    mov r0, #0x1300
    add r0, r0, #0x7f               ; 4991 disabled
    bl EventFlagTest
    cmp r0, #0
    bne off
    mov r0, #0x1300
    add r0, r0, #0x7e               ; 4990 increased
    bl EventFlagTest
    cmp r0, #0
    bne fast
    pop {r0-r2, lr}
    sub r1, r2, r1
    bx lr
fast:
    pop {r0-r2, lr}
    sub r1, r2, r1, lsl #3          ; 8x
    bx lr
off:
    pop {r0-r2, lr}
    mov r1, r2
    bx lr

; The Key Items screen (0x020D1688): button A uses the marked item. It is not used up.
@org 0x020D16E0 arm
    bl KeyItemsButtonA              ; was: tst r7, #2
@free KeyItemsButtonA arm           ; r7 = pressed buttons, r6 = screen
    push {r0-r3, lr}
    tst r7, #1
    beq done
    ldr r0, [r6, #0x8c]
    add r0, r0, #0x200
    ldrsh r0, [r0, #0x18]
    bl apply
done:
    pop {r0-r3, lr}
    tst r7, #2
    bx lr
apply:                              ; r0 = item id
    push {r4, lr}
    sub r4, r0, #948
    cmp r4, #3
    popcs {r4, pc}
    cmp r4, #2
    beq reset
    mov r0, #0x1300                 ; increase (r4 = 0) or disable (r4 = 1): nothing to do if its flag is set
    add r0, r0, #0x7e
    add r0, r0, r4
    bl EventFlagTest
    cmp r0, #0
    popne {r4, pc}
    mov r0, #0x1300                 ; clear the other flag, then set this one
    add r0, r0, #0x7f
    sub r0, r0, r4
    bl EventFlagClear
    mov r0, #0x1300
    add r0, r0, #0x7e
    add r0, r0, r4
    bl EventFlagSet
    pop {r4, pc}
reset:
    mov r0, #0x1300
    add r0, r0, #0x7e
    bl EventFlagClear
    mov r0, #0x1300
    add r0, r0, #0x7f
    bl EventFlagClear
    pop {r4, pc}

; A new game starts with the three items (end of the new-game set-up 0x020ACD34).
@org 0x020ACE4C arm
    b NewGameItems                  ; was: pop {r4, r5, r6, pc}
@free NewGameItems arm
    mov r0, #948
    mov r1, #1
    bl InventoryAddItem
    mov r0, #948
    add r0, r0, #1
    mov r1, #1
    bl InventoryAddItem
    mov r0, #948
    add r0, r0, #2
    mov r1, #1
    bl InventoryAddItem
    pop {r4, r5, r6, pc}
