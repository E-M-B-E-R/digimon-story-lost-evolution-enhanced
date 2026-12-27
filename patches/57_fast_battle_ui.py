"""Battle UI animations play 2x faster: turn-order plates, status signs, damage numbers, HP panel slides.

The per-frame battle UI update (overlay 2, 0x0223F32C) calls one updater per widget. The stubs here run the
updater a second time in the same frame, so every position, limit and end state stays the original one:
* turn-order plates and the current-turn panel (0x022435B8; plates drop / slide 4 px per frame, the panel 8):
  repeated only while something is moving (0x02242158), so idle blinking keeps its speed.
* pop-up signs (0x022442BC; "ATTACK DOWN!", MISS, CRITICAL!, WEAK, LEVEL UP!, ... = sprites 0x697 + kind):
  always repeated; a sign rises 20 px and lasts 40 updates.
* HP panels (0x022489AC): repeated only in the six slide states and while no menu is active, because the same
  function reads the menu input.
Damage / heal numbers are a task (0x02111994): the bounce counter advances by 2 and the hold is 15 frames
instead of 30. The battle sequencer waits for all of these to finish, so turns get shorter too.
"""
import armasm

STUB = 0x0214A300  # arm9 free space (src/freespace.txt), after the walk stubs of patch 56
PLATES, PLATES_BUSY = 0x022435B8, 0x02242158
SIGNS, PANELS = 0x022442BC, 0x022489AC
SLIDES = (0x65, 0xC8, 0x12D, 0x190, 0x3E9, 0x44C)  # battle UI state +0x4FC


def apply(rom):
    a9, ov = rom.arm9, rom.overlay(2)

    def build(addr, text):
        code = armasm.asm(addr, text)
        a9.patch(addr, code, expect=bytes(len(code)))
        return addr + len(code)

    def replace(blob, addr, old, new):
        blob.patch(addr, armasm.asm(addr, new), expect=armasm.asm(addr, old))

    plates = STUB
    signs = build(plates, f"""
        push {{r4, lr}}
        bl {PLATES:#x}
        bl {PLATES_BUSY:#x}
        cmp r0, #0
        popeq {{r4, pc}}
        pop {{r4, lr}}
        b {PLATES:#x}
    """)
    panels = build(signs, f"""
        push {{r4, lr}}
        bl {SIGNS:#x}
        pop {{r4, lr}}
        b {SIGNS:#x}
    """)
    # 0x0225F900 holds the battle UI state pointer; +0x500 is the menu state (0 = none).
    # The slide state numbers are not all ARM immediates, so they are compared in two halves.
    checks = "\n".join(f"sub r2, r1, #{s & 0xF00}\ncmp r2, #{s & 0xFF}\nbeq again" for s in SLIDES)
    build(panels, f"""
        push {{r4, lr}}
        bl {PANELS:#x}
        mov r0, #0x2200000
        orr r0, r0, #0x5f000
        ldr r0, [r0, #0x900]
        ldr r1, [r0, #0x500]
        cmp r1, #0
        bne done
        ldr r1, [r0, #0x4fc]
        {checks}
    done:
        pop {{r4, pc}}
    again:
        pop {{r4, lr}}
        b {PANELS:#x}
    """)
    for site, func, stub in ((0x0223F348, PANELS, panels), (0x0223F34C, PLATES, plates),
                             (0x0223F378, SIGNS, signs)):
        replace(ov, site, f"bl {func:#x}", f"bl {stub:#x}")

    replace(a9, 0x02111D1C, "add r0, r0, #1", "add r0, r0, #2")
    replace(a9, 0x02111D5C, "mov r0, #0x1e", "mov r0, #0xf")
    rom.log("Battle UI 2x: turn plates, status signs, damage numbers, HP panel slides")
