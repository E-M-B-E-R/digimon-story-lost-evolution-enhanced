"""Encounter-control key items: increase, disable, reset (start in the inventory of a new game).

* Items 948-950 (placeholder "QTTU".."QTTW") become cat-0 items sharing the Gate Disk effect record
  (kind 10 = "use immediately" from the field menu), renamed increase / disable / reset.
* Using one hits `Sub_020D4704`'s call site in the field item-menu state machine (0x020D4204). The hook applies
  the action and returns without consuming the item or setting event flag 0x77 (the Gate Disk teleport);
  any other item falls through to the original routine.
* State = two save-backed event flags: 4990 = increased, 4991 = disabled (mutually exclusive; both clear =
  default). increase/disable are no-ops if already in that state; reset clears both (default rate, enabled).
* `field_encounter_step_check` (0x020AA4CC) subtracts the per-frame step from the counter at 0x020AA568;
  the stub there multiplies the step by 4 (increased) or zeroes it (disabled).
* New game: the epilogue of the new-game init (0x020ACE4C) grants one of each item.
Using these items in battle behaves like a Gate Disk (the battle code keys on the same effect kind).
"""
import struct
import armasm
import tables

ITEMS = (948, 949, 950)
NAMES = ("increase", "disable", "reset")
DESCS = ("Quadruples the wild\nencounter rate.",
         "Turns off wild\nencounters.",
         "Restores the default\nencounter rate and\nre-enables encounters.")
FLAG_INC, FLAG_DIS = 4990, 4991
FLAG_SET, FLAG_CLEAR, FLAG_TEST = 0x020AD05C, 0x020AD09C, 0x020AD0DC
ADD_ITEM = 0x020AD428
TABLE, REC = 0x021559B0, 0x10
STEP_SITE, USE_SITE, INIT_RET = 0x020AA568, 0x020D4204, 0x020ACE4C
ORIG_USE = 0x020D4704
FREE = 0x02146980


def build(a9, addr, text):
    code = armasm.asm(addr, text)
    a9.patch(addr, code, expect=bytes(len(code)))
    return addr + len(code)


def apply(rom):
    a9 = rom.arm9
    step = FREE
    use = build(a9, step, f"""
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
    init = build(a9, use, f"""
        push {{r4, lr}}
        ldr r1, [r0, #0x8c]
        add r1, r1, #0x200
        ldrsh r1, [r1, #0x18]
        sub r4, r1, #{ITEMS[0]}
        cmp r4, #3
        bhs orig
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
    orig:
        pop {{r4, lr}}
        b {ORIG_USE:#x}
    """)
    end = build(a9, init, "\n".join(
        f"mov r0, #{ITEMS[0]}\nadd r0, r0, #{i - ITEMS[0]}\nmov r1, #1\nbl {ADD_ITEM:#x}" for i in ITEMS) + "\npop {r4, r5, r6, pc}")
    assert end <= 0x02146D58, hex(end)

    a9.patch(STEP_SITE, armasm.asm(STEP_SITE, f"bl {step:#x}"),
             expect=armasm.asm(STEP_SITE, "sub r1, r2, r1"))
    a9.patch(USE_SITE, armasm.asm(USE_SITE, f"bl {use:#x}"),
             expect=armasm.asm(USE_SITE, f"bl {ORIG_USE:#x}"))
    a9.patch(INIT_RET, armasm.asm(INIT_RET, f"b {init:#x}"),
             expect=armasm.asm(INIT_RET, "pop {r4, r5, r6, pc}"))

    gate = bytes(a9.read(TABLE + 18 * REC, REC))
    assert struct.unpack_from("<H", gate, 12)[0] == 18
    for n, item in enumerate(ITEMS):
        addr = TABLE + item * REC
        old = bytearray(a9.read(addr, REC))
        w = list(struct.unpack("<8H", gate))
        o = struct.unpack("<8H", bytes(old))
        w[2], w[3] = o[2], o[3]
        w[4] = w[5] = 0
        a9.patch(addr, struct.pack("<8H", *w), expect=bytes(old))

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
