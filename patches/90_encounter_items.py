"""Encounter-control key items: increase, disable, reset (start in the key items list of a new game).

* Items 948-950 (placeholder key items "QTTU".."QTTW") are renamed increase / disable / reset. They stay category 6
  (key items: owned while the event flag in their effect record is set), so they show up in the Key Items screen.
  Their ownership flags are moved to 4980-4982 (the original ones are not guaranteed unused).
* The Key Items screen only lets you look; its per-frame handler (`0x020D5424`) is hooked at 0x020D547C so that
  pressing A on a highlighted increase / disable / reset applies the action (the item is never consumed).
* State = two save-backed event flags: 4990 = increased, 4991 = disabled (mutually exclusive; both clear =
  default). increase/disable are no-ops if already in that state; reset clears both (default rate, enabled).
* `field_encounter_step_check` (0x020AA4CC) subtracts the per-frame step from the counter at 0x020AA568;
  the stub there multiplies the step by 4 (increased) or zeroes it (disabled).
* New game: the epilogue of the new-game init (0x020ACE4C) grants one of each item (sets the ownership flags).
"""
import struct
import armasm
import tables

ITEMS = (948, 949, 950)
NAMES = ("increase", "disable", "reset")
DESCS = ("Press A: wild encounter\nrate x4.",
         "Press A: turn off wild\nencounters.",
         "Press A: default rate,\nencounters on.")
FLAG_INC, FLAG_DIS = 4990, 4991
FLAG_SET, FLAG_CLEAR, FLAG_TEST = 0x020AD05C, 0x020AD09C, 0x020AD0DC
ADD_ITEM = 0x020AD428
TABLE, REC = 0x021559B0, 0x10
STEP_SITE, KEY_SITE, INIT_RET = 0x020AA568, 0x020D547C, 0x020ACE4C
SOUND = 0x020930A8
KEY_EFFECTS, OWN_FLAGS = 0x021246C4, (4980, 4981, 4982)
FREE = 0x02146980


def build(a9, addr, text):
    code = armasm.asm(addr, text)
    a9.patch(addr, code, expect=bytes(len(code)))
    return addr + len(code)


def apply(rom):
    a9 = rom.arm9
    step = FREE
    step_end = build(a9, step, f"""
        push {{r0-r2, lr}}
        mov r0, #0x1300
        add r0, r0, #{FLAG_DIS - 0x1300}
        bl {FLAG_TEST:#x}
        cmp r0, #0
        bne off
        mov r0, #0x1300
        add r0, r0, #{FLAG_INC - 0x1300}
        bl {FLAG_TEST:#x}
        cmp r0, #0
        bne fast
        pop {{r0-r2, lr}}
        sub r1, r2, r1
        bx lr
    fast:
        pop {{r0-r2, lr}}
        sub r1, r2, r1, lsl #2
        bx lr
    off:
        pop {{r0-r2, lr}}
        mov r1, r2
        bx lr
    """)
    use_start = step_end
    key = build(a9, use_start, f"""
        push {{r0-r3, lr}}
        tst r7, #1
        beq done
        ldr r0, [r6, #0x8c]
        add r0, r0, #0x200
        ldrsh r0, [r0, #0x18]
        bl apply
        mov r0, #1
        bl {SOUND:#x}
    done:
        pop {{r0-r3, lr}}
        tst r7, #2
        bx lr
    apply:
        push {{r4, lr}}
        sub r4, r0, #{ITEMS[0]}
        cmp r4, #3
        popcs {{r4, pc}}
        cmp r4, #2
        beq reset
        mov r0, #0x1300
        add r0, r0, #{FLAG_INC - 0x1300}
        add r0, r0, r4
        bl {FLAG_TEST:#x}
        cmp r0, #0
        popne {{r4, pc}}
        mov r0, #0x1300
        add r0, r0, #{FLAG_DIS - 0x1300}
        sub r0, r0, r4
        bl {FLAG_CLEAR:#x}
        mov r0, #0x1300
        add r0, r0, #{FLAG_INC - 0x1300}
        add r0, r0, r4
        bl {FLAG_SET:#x}
        pop {{r4, pc}}
    reset:
        mov r0, #0x1300
        add r0, r0, #{FLAG_INC - 0x1300}
        bl {FLAG_CLEAR:#x}
        mov r0, #0x1300
        add r0, r0, #{FLAG_DIS - 0x1300}
        bl {FLAG_CLEAR:#x}
        pop {{r4, pc}}
    """)
    init = key
    init_start = init
    end = build(a9, init_start, "\n".join(
        f"mov r0, #{ITEMS[0]}\nadd r0, r0, #{i - ITEMS[0]}\nmov r1, #1\nbl {ADD_ITEM:#x}" for i in ITEMS) + "\npop {r4, r5, r6, pc}")
    assert end <= 0x02146D58, hex(end)

    a9.patch(STEP_SITE, armasm.asm(STEP_SITE, f"bl {step:#x}"),
             expect=armasm.asm(STEP_SITE, "sub r1, r2, r1"))
    a9.patch(KEY_SITE, armasm.asm(KEY_SITE, f"bl {use_start:#x}"),
             expect=armasm.asm(KEY_SITE, "tst r7, #2"))
    a9.patch(INIT_RET, armasm.asm(INIT_RET, f"b {init_start:#x}"),
             expect=armasm.asm(INIT_RET, "pop {r4, r5, r6, pc}"))

    for n, item in enumerate(ITEMS):
        rec = struct.unpack("<8H", bytes(a9.read(TABLE + item * REC, REC)))
        assert rec[0] == 0x0306 and 156 + n == rec[6]
        eff = KEY_EFFECTS + 4 * rec[6]
        a9.patch(eff, struct.pack("<H", OWN_FLAGS[n]), expect=struct.pack("<H", 2695 + n))

    p0 = rom.pak("MSG/MESPAK00.PAK")
    names = tables.decode_msg_page(bytes(p0.entries[0]))
    p4 = rom.pak("MSG/MESPAK04.PAK")
    pages = {}
    for n, item in enumerate(ITEMS):
        o = struct.unpack("<8H", bytes(a9.read(TABLE + item * REC, REC)))
        names[o[2]] = NAMES[n]
        pg = pages.setdefault(o[3] // 50, tables.decode_msg_page(bytes(p4.entries[o[3] // 50])))
        pg[o[3] % 50] = DESCS[n]
    p0.entries[0][:] = tables.encode_msg_page(names)
    for k, v in pages.items():
        p4.entries[k][:] = tables.encode_msg_page(v)
    rom.log("encounter items: increase / disable / reset (new-game inventory)")
