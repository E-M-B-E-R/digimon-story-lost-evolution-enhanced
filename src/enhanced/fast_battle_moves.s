; Battle move effects play 2x faster. Digimon sprites keep their speed.
; The general sprite speed (0x02084BAC) is left alone, because it also drives the Digimon and the menus.
@module arm9

; The frame timer of the 8 effect slots (btleff_slots_tick) advances by 2 per frame.
@org 0x0208E104 arm
    add r0, r0, #2                  ; was: add r0, r0, #1

; Effect sprites (btleff_spawn_sprite) get animation speed 2.0 right after they are created.
@org 0x0208EB94 arm
    bl EffectSpriteFast             ; was: ldr r1, =0x022326B0
@free EffectSpriteFast arm          ; r0 = the new sprite; returns it, and r1 = the table the replaced line loaded
    push {r4, lr}
    mov r4, r0
    mov r1, #0x2000
    bl ObjSetAnimSpeed
    mov r0, r4
    ldr r1, =0x022326b0
    pop {r4, lr}
    bx lr
