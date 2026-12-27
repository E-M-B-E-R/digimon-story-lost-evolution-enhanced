"""Player and the partner Digimon following it walk 2x faster on the field.

The field actor update (0x020A6954: manager, input_enabled, map w, map h) runs once per frame:
* the player (actor flag 0x40) steps 2 px along the D-pad (0x020A7C44), collides, and pushes its position on a
  40-entry trail;
* each follower (actor flags 0x100 / 0x200 / 0x400) copies trail entry 10 / 20 / 30 (0x020A6748).

Instead of a longer step (which stops up to 3 px short of walls and doubles the followers' spacing), the
update is run a second time per frame for the player and followers only, so the path, collision and spacing
stay the original ones. The second pass only runs while the player has control and holds the D-pad: NPCs and
scripted (cutscene) movement keep their speed, because scripts time themselves around it.

The second pass is marked by bit 8 of the input_enabled argument (kept at [sp, #4] by the update).
Encounters are counted per frame, not per pass, so there are about half as many battles per distance walked.
"""
import armasm

STUB = 0x0214A1E8  # arm9 free space (src/freespace.txt)
UPDATE, KEYS_HELD = 0x020A6954, 0x0207A3B0
CALLERS = (0x020AC1C4, 0x020AC294)


def apply(rom):
    a9 = rom.arm9

    def build(addr, text):
        code = armasm.asm(addr, text)
        a9.patch(addr, code, expect=bytes(len(code)))
        return addr + len(code)

    def replace(addr, old, new):
        a9.patch(addr, armasm.asm(addr, new), expect=armasm.asm(addr, old))

    # Per-actor filter: returns Z set to skip the actor (r0 = actor or 0), else r6 = actor.
    # The second pass skips actors that are not player/follower, are detached (0x800) or in a scripted move.
    actor_filter = build(STUB, f"""
        push {{r4, lr}}
        push {{r0-r3}}
        bl {UPDATE:#x}
        bl {KEYS_HELD:#x}
        tst r0, #0xf0
        beq out
        ldr r1, [sp, #4]
        cmp r1, #1
        bne out
        ldm sp, {{r0-r3}}
        orr r1, r1, #0x100
        bl {UPDATE:#x}
    out:
        add sp, sp, #0x10
        mov r0, #1
        pop {{r4, pc}}
    """)
    build(actor_filter, """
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
    """)

    for site in CALLERS:
        replace(site, f"bl {UPDATE:#x}", f"bl {STUB:#x}")
    replace(0x020A6980, "movs r6, r0", f"bl {actor_filter:#x}")
    # Compare input_enabled without the marker bit.
    replace(0x020A69D8, "ldr r1, [sp, #4]", "ldrb r1, [sp, #4]")
    # Animation speed 2x in the second pass. Replaces a 1.5x case for flag bit 1, which is always clear here.
    replace(0x020A6CA0,
            "and r0, r1, #3\ncmp r0, #3\nldr r0, [r6, #0x10]\nbne 0x20a6cb8\nmov r1, #0x1800\nb 0x20a6cbc",
            "ldr r0, [sp, #4]\ntst r0, #0x100\nldr r0, [r6, #0x10]\nmovne r1, #0x2000\nbne 0x20a6cbc\nmov r0, r0")
    rom.log("Player and followers walk 2x faster (second field update per frame)")
