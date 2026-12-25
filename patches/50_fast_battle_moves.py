"""Battle move (BTLEFF) effects play 2x faster; Digimon sprites keep their default speed.

* The frame timer of the 8 BTLEFFPK effect slots (`btleff_slots_tick`, 0x0208E104) advances 2 frames per tick.
* Effect sprites are spawned by `btleff_spawn_sprite` (0x0208EAFC); right after its ObjCreate call the sprite
  is given animation speed 0x2000 (2x) with `obj_set_anim_speed`. The global default (0x02084BAC) is left
  alone because it also drives the Digimon and the UI.
The sprite hook replaces the `ldr r1, =table` after ObjCreate with a call to a stub in arm9 free space.
"""
import armasm

STUB = 0x0214691C  # arm9 free space (src/freespace.txt)
HOOK = 0x0208EB94
TIMER = 0x0208E104
SET_SPEED = 0x02085648


def apply(rom):
    a9 = rom.arm9
    old = armasm.asm(HOOK, "ldr r1, [pc, #8]")
    assert a9.read(HOOK, 4) == old
    table_ptr = a9.u32(HOOK + 8 + 8)  # the literal the original ldr loaded
    assert a9.read(STUB, 0x40) == bytes(0x40), "free space is not empty"
    code = f"""
        push {{r4, lr}}
        mov r4, r0
        mov r1, #0x2000
        bl {SET_SPEED:#x}
        mov r0, r4
        ldr r1, [pc, #4]
        pop {{r4, lr}}
        bx lr
        .word {table_ptr:#x}
    """
    blob = armasm.asm(STUB, code)
    a9.patch(STUB, blob, expect=bytes(len(blob)))
    a9.patch(HOOK, armasm.asm(HOOK, f"bl {STUB:#x}"), expect=old)
    a9.patch(TIMER, armasm.asm(TIMER, "add r0, r0, #2"),
             expect=armasm.asm(TIMER, "add r0, r0, #1"))
    rom.log(f"Battle effects 2x: spawn hook -> {STUB:#x}, effect timer +2")
