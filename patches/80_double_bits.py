"""Double the Bits (money) from battles and quests.

* Battles: `battle_calc_reward` (overlay 2, 0x02240214) adds the per-enemy Bits at 0x0224024C; doubling it
  doubles the displayed and paid amount.
* Sub-quests: SUBQUEST.PAK entry 0 holds 52 records of 0x108 bytes; the Bits reward is the u32 at +0x28
  (paid by the quest routine at 0x020D627C, shown from the same field).
* Script op 122 (`script_op_122`, 0x020A1E54) adds a signed amount of Bits (also used for costs); positive
  amounts are doubled via a helper in arm9 free space so the shown and granted amounts match.
Shop sales, item effects and other Bits sources are left alone.
"""
import struct
import armasm

BATTLE = 0x0224024C
OP122 = 0x020A1E5C
HELPER = 0x0214693C + 0x20  # arm9 free space after the battle-move stub (patch 50)
REC, BITS_OFF = 0x108, 0x28


def apply(rom):
    ov = rom.overlay(2)
    ov.patch(BATTLE, armasm.asm(BATTLE, "addne r4, r4, r1, lsl #1"),
             expect=armasm.asm(BATTLE, "addne r4, r4, r1"))

    a9 = rom.arm9
    old = armasm.asm(OP122, "mov r4, r0")
    code = armasm.asm(HELPER, """
        cmp r0, #0
        addgt r0, r0, r0
        mov r4, r0
        bx lr
    """)
    a9.patch(HELPER, code, expect=bytes(len(code)))
    a9.patch(OP122, armasm.asm(OP122, f"bl {HELPER:#x}"), expect=old)

    entry = rom.pak("SUBQUEST.PAK").entries[0]
    assert len(entry) % REC == 0
    for off in range(0, len(entry), REC):
        (v,) = struct.unpack_from("<I", entry, off + BITS_OFF)
        struct.pack_into("<I", entry, off + BITS_OFF, min(v * 2, 999999))
    rom.log("Bits doubled: battles, sub-quests, script op 122")
