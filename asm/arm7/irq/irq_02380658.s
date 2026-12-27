; irq/irq_02380658.s  0x02380658-0x02381038  (irq)
; Interrupt control and waiting (IME/IE/IF, IntrWait/Halt). Categories are heuristic.

	.text


Arm7Sub_02380658::
; Thunk/veneer: forwards control to another routine
; arm at 0x02380658, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc]                 ; 02380658 00c09fe5
	bx       ip                       ; 0238065C 1cff2fe1
	.word    0x037FB30D          ; 02380660


Thunk_02380664::
; Thunk/veneer: forwards control to another routine
; arm at 0x02380664, 0xC bytes
; called from 4 known site(s)
	.arm
	ldr      ip, [pc]                 ; 02380664 00c09fe5
	bx       ip                       ; 02380668 1cff2fe1
	.word    0x037FB2DB          ; 0238066C


Arm7Sub_02380670::
; General logic (not yet identified)
; arm at 0x02380670, 0xBC bytes
; calls: Arm7Sub_023853FC, Arm7Sub_02385410, Arm7Sub_02385790, Arm7Sub_02386AC8, Arm7Sub_023854F8, Arm7Sub_02385838, OsHaltForever, Arm7Sub_0238575C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02380670 38402de9
	mov      r5, #8                   ; 02380674 0850a0e3
	mov      r0, r5                   ; 02380678 0500a0e1
	bl       Arm7Sub_023853FC         ; 0238067C 5e1300eb
	mov      r4, r0                   ; 02380680 0040a0e1
	mov      r0, r5                   ; 02380684 0500a0e1
	bl       Arm7Sub_02385410         ; 02380688 601300eb
	mov      r1, r0                   ; 0238068C 0010a0e1
	mov      r0, r5                   ; 02380690 0500a0e1
	mov      r2, r4                   ; 02380694 0420a0e1
	mov      r3, #1                   ; 02380698 0130a0e3
	bl       Arm7Sub_02385790         ; 0238069C 3b1400eb
	mov      r4, r0                   ; 023806A0 0040a0e1
	mov      r0, r5                   ; 023806A4 0500a0e1
	bl       Arm7Sub_023853FC         ; 023806A8 531300eb
	sub      r2, r0, r4               ; 023806AC 042040e0
	mov      r0, r4                   ; 023806B0 0400a0e1
	mov      r1, #0                   ; 023806B4 0010a0e3
	bl       Arm7Sub_02386AC8         ; 023806B8 021900eb
	mov      r1, r4                   ; 023806BC 0410a0e1
	mov      r0, r5                   ; 023806C0 0500a0e1
	bl       Arm7Sub_023854F8         ; 023806C4 8b1300eb
	mov      r0, r5                   ; 023806C8 0500a0e1
	bl       Arm7Sub_023853FC         ; 023806CC 4a1300eb
	mov      r4, r0                   ; 023806D0 0040a0e1
	mov      r0, r5                   ; 023806D4 0500a0e1
	bl       Arm7Sub_02385410         ; 023806D8 4c1300eb
	mov      r1, r0                   ; 023806DC 0010a0e1
	mov      r2, r4                   ; 023806E0 0420a0e1
	mov      r0, r5                   ; 023806E4 0500a0e1
	bl       Arm7Sub_02385838         ; 023806E8 521400eb
	movs     r5, r0                   ; 023806EC 0050b0e1
	bpl      .loc_023806F8            ; 023806F0 0000005a
	bl       OsHaltForever            ; 023806F4 7b1800eb
.loc_023806F8:
	mov      r4, #8                   ; 023806F8 0840a0e3
	mov      r0, r4                   ; 023806FC 0400a0e1
	mov      r1, r5                   ; 02380700 0510a0e1
	bl       Arm7Sub_0238575C         ; 02380704 141400eb
	mov      r0, r4                   ; 02380708 0400a0e1
	mov      r1, r5                   ; 0238070C 0510a0e1
	bl       Arm7Sub_023858D8         ; 02380710 701400eb
	cmp      r0, #0x2100              ; 02380714 210c50e3
	bhs      .loc_02380720            ; 02380718 0000002a
	bl       OsHaltForever            ; 0238071C 711800eb
.loc_02380720:
	mov      r0, r5                   ; 02380720 0500a0e1
	pop      {r3, r4, r5, lr}         ; 02380724 3840bde8
	bx       lr                       ; 02380728 1eff2fe1


Sub_0238072C::
; General logic (not yet identified)
; arm at 0x0238072C, 0x24 bytes
; calls: Sub_0238BBC8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0238072C 08402de9
	ldr      r0, [pc, #0x14]          ; 02380730 14009fe5
	ldr      r0, [r0]                 ; 02380734 000090e5
	cmp      r0, #0                   ; 02380738 000050e3
	beq      .loc_02380744            ; 0238073C 0000000a
	bl       Sub_0238BBC8             ; 02380740 202d00eb
.loc_02380744:
	pop      {r3, lr}                 ; 02380744 0840bde8
	bx       lr                       ; 02380748 1eff2fe1
	.word    0x03809B9C          ; 0238074C


Sub_02380750::
; Contains a loop
; arm at 0x02380750, 0xA4 bytes
; calls: Sub_02384FA0, Irq_02380978, IrqDisableMask, IrqEnableMask, Irq_023808C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02380750 f8432de9
	ldr      r7, [pc, #0xa0]          ; 02380754 a0709fe5
	mov      r0, #0                   ; 02380758 0000a0e3
	ldr      r8, [r7]                 ; 0238075C 008097e5
	ldr      r4, [pc, #0x98]          ; 02380760 98409fe5
	strh     r0, [r8, #0x10]          ; 02380764 b001c8e1
	ldr      sb, [pc, #0x94]          ; 02380768 94909fe5
	strh     r0, [r8, #0x14]          ; 0238076C b401c8e1
	add      r6, sp, #0               ; 02380770 00608de2
	mov      r5, r0                   ; 02380774 0050a0e1
.loc_02380778:
	ldr      r0, [r7]                 ; 02380778 000097e5
	mov      r1, r6                   ; 0238077C 0610a0e1
	ldr      r0, [r0, #0x308]         ; 02380780 080390e5
	mov      r2, r5                   ; 02380784 0520a0e1
	bl       Sub_02384FA0             ; 02380788 041200eb
	cmp      r0, #0                   ; 0238078C 000050e3
	beq      .loc_0238079C            ; 02380790 0100000a
	mov      r0, r6                   ; 02380794 0600a0e1
	bl       Irq_02380978             ; 02380798 760000eb
.loc_0238079C:
	mov      r0, r4                   ; 0238079C 0400a0e1
	bl       IrqDisableMask           ; 023807A0 3c0e00eb
	ldrh     r1, [r8, #0x10]          ; 023807A4 b011d8e1
	strh     r1, [r8, #0x12]          ; 023807A8 b211c8e1
	lsl      r1, r1, #1               ; 023807AC 8110a0e1
	ldrh     r1, [r8, r1]             ; 023807B0 b11098e1
	cmp      r1, sb                   ; 023807B4 090051e1
	bne      .loc_023807D0            ; 023807B8 0400001a
	ldrh     r1, [r8, #0x10]          ; 023807BC b011d8e1
	add      r1, r1, #1               ; 023807C0 011081e2
	strh     r1, [r8, #0x10]          ; 023807C4 b011c8e1
	bl       IrqEnableMask            ; 023807C8 240e00eb
	b        .loc_02380778            ; 023807CC e9ffffea
.loc_023807D0:
	bl       IrqEnableMask            ; 023807D0 220e00eb
	ldrh     r0, [r8, #0x12]          ; 023807D4 b201d8e1
	bl       Irq_023808C0             ; 023807D8 380000eb
	strh     r0, [r8, #0x14]          ; 023807DC b401c8e1
	ldrh     r0, [r8, #0x14]          ; 023807E0 b401d8e1
	add      r0, r8, r0, lsl #3       ; 023807E4 800188e0
	ldr      r0, [r0, #0xc0]          ; 023807E8 c00090e5
	mov      lr, pc                   ; 023807EC 0fe0a0e1
	bx       r0                       ; 023807F0 10ff2fe1


Thunk_023807F4::
; Thunk/veneer: forwards control to another routine
; arm at 0x023807F4, 0x14 bytes
; called from 0 known site(s)
	.arm
	strh     sb, [r8, #0x14]          ; 023807F4 b491c8e1
	b        .loc_02380778            ; 023807F8 deffffea
	.word    0x0380FFF4          ; 023807FC
	.word    0x01000010          ; 02380800
	.word    0x0000FFFF          ; 02380804


Irq_02380808::
; General logic (not yet identified)
; arm at 0x02380808, 0xB8 bytes, class: irq
; calls: IrqDisableMask, IrqEnableMask, Sub_02384F14
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02380808 f8402de9
	ldr      r2, [pc, #0xa4]          ; 0238080C a4209fe5
	mov      r7, r0                   ; 02380810 0070a0e1
	ldr      r4, [r2]                 ; 02380814 004092e5
	ldr      r0, [pc, #0x9c]          ; 02380818 9c009fe5
	mov      r6, r1                   ; 0238081C 0160a0e1
	add      r5, r4, #0xbc            ; 02380820 bc5084e2
	bl       IrqDisableMask           ; 02380824 1b0e00eb
	add      r2, r5, r6, lsl #3       ; 02380828 862185e0
	ldrh     r1, [r2, #2]             ; 0238082C b210d2e1
	lsl      ip, r6, #3               ; 02380830 86c1a0e1
	cmp      r1, #0                   ; 02380834 000051e3
	bne      .loc_02380880            ; 02380838 1000001a
	mov      r3, #1                   ; 0238083C 0130a0e3
	strh     r3, [r2, #2]             ; 02380840 b230c2e1
	rsb      r1, r3, #0x10000         ; 02380844 011863e2
	strh     r1, [r5, ip]             ; 02380848 bc1085e1
	add      r1, r4, r7, lsl #1       ; 0238084C 871084e0
	ldrh     r2, [r1, #8]             ; 02380850 b820d1e1
	rsb      r1, r3, #0x10000         ; 02380854 011863e2
	cmp      r2, r1                   ; 02380858 010052e1
	lsl      r1, r7, #1               ; 0238085C 8710a0e1
	strheq   r6, [r4, r1]             ; 02380860 b1608401
	addne    r1, r4, r2, lsl #3       ; 02380864 82118410
	strhne   r6, [r1, #0xbc]          ; 02380868 bc6bc111
	add      r1, r4, r7, lsl #1       ; 0238086C 871084e0
	strh     r6, [r1, #8]             ; 02380870 b860c1e1
	ldrh     r1, [r4, #0x10]          ; 02380874 b011d4e1
	cmp      r7, r1                   ; 02380878 010057e1
	strhlt   r7, [r4, #0x10]          ; 0238087C b071c4b1
.loc_02380880:
	bl       IrqEnableMask            ; 02380880 f60d00eb
	cmp      r7, #3                   ; 02380884 030057e3
	beq      .loc_023808B0            ; 02380888 0800000a
	ldrh     r0, [r4, #0x12]          ; 0238088C b201d4e1
	cmp      r0, #3                   ; 02380890 030050e3
	bne      .loc_023808B0            ; 02380894 0500001a
	ldr      r0, [pc, #0x18]          ; 02380898 18009fe5
	mov      r1, #0                   ; 0238089C 0010a0e3
	ldr      r0, [r0]                 ; 023808A0 000090e5
	mov      r2, r1                   ; 023808A4 0120a0e1
	ldr      r0, [r0, #0x308]         ; 023808A8 080390e5
	bl       Sub_02384F14             ; 023808AC 981100eb
.loc_023808B0:
	pop      {r3, r4, r5, r6, r7, lr} ; 023808B0 f840bde8
	bx       lr                       ; 023808B4 1eff2fe1
	.word    0x0380FFF4          ; 023808B8
	.word    0x01000010          ; 023808BC


Irq_023808C0::
; General logic (not yet identified)
; arm at 0x023808C0, 0x78 bytes, class: irq
; calls: IrqDisableMask, IrqEnableMask
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023808C0 38402de9
	ldr      r1, [pc, #0x60]          ; 023808C4 60109fe5
	mov      r5, r0                   ; 023808C8 0050a0e1
	ldr      r0, [pc, #0x5c]          ; 023808CC 5c009fe5
	ldr      r4, [r1]                 ; 023808D0 004091e5
	bl       IrqDisableMask           ; 023808D4 ef0d00eb
	lsl      lr, r5, #1               ; 023808D8 85e0a0e1
	ldrh     r5, [r4, lr]             ; 023808DC be5094e1
	ldr      r2, [pc, #0x4c]          ; 023808E0 4c209fe5
	cmp      r5, r2                   ; 023808E4 020055e1
	beq      .loc_0238091C            ; 023808E8 0b00000a
	add      ip, r4, #0xbc            ; 023808EC bcc084e2
	add      r1, ip, r5, lsl #3       ; 023808F0 85118ce0
	mov      r3, #0                   ; 023808F4 0030a0e3
	strh     r3, [r1, #2]             ; 023808F8 b230c1e1
	lsl      r3, r5, #3               ; 023808FC 8531a0e1
	ldrh     r1, [ip, r3]             ; 02380900 b3109ce1
	cmp      r1, r2                   ; 02380904 020051e1
	strheq   r2, [r4, lr]             ; 02380908 be208401
	addeq    r1, r4, lr               ; 0238090C 0e108400
	strheq   r2, [r1, #8]             ; 02380910 b820c101
	strhne   r1, [r4, lr]             ; 02380914 be108411
	strhne   r2, [ip, r3]             ; 02380918 b3208c11
.loc_0238091C:
	bl       IrqEnableMask            ; 0238091C cf0d00eb
	mov      r0, r5                   ; 02380920 0500a0e1
	pop      {r3, r4, r5, lr}         ; 02380924 3840bde8
	bx       lr                       ; 02380928 1eff2fe1
	.word    0x0380FFF4          ; 0238092C
	.word    0x01000010          ; 02380930
	.word    0x0000FFFF          ; 02380934


Irq_02380938::
; General logic (not yet identified)
; arm at 0x02380938, 0x40 bytes, class: irq
; calls: Sub_02384FA0, Irq_02380978, Irq_02380808
; called from 0 known site(s)
	.arm
	push     {r2, r3, r4, lr}         ; 02380938 1c402de9
	ldr      r0, [pc, #0x30]          ; 0238093C 30009fe5
	add      r4, sp, #0               ; 02380940 00408de2
	ldr      r0, [r0]                 ; 02380944 000090e5
	mov      r1, r4                   ; 02380948 0410a0e1
	ldr      r0, [r0, #0x308]         ; 0238094C 080390e5
	mov      r2, #1                   ; 02380950 0120a0e3
	bl       Sub_02384FA0             ; 02380954 911100eb
	mov      r0, r4                   ; 02380958 0400a0e1
	bl       Irq_02380978             ; 0238095C 050000eb
	mov      r0, #3                   ; 02380960 0300a0e3
	mov      r1, #0xc                 ; 02380964 0c10a0e3
	bl       Irq_02380808             ; 02380968 a6ffffeb
	pop      {r2, r3, r4, lr}         ; 0238096C 1c40bde8
	bx       lr                       ; 02380970 1eff2fe1
	.word    0x0380FFF4          ; 02380974


Irq_02380978::
; General logic (not yet identified)
; arm at 0x02380978, 0x38 bytes, class: irq
; calls: Irq_023809B0, Irq_02380808
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02380978 08402de9
	ldr      r1, [r0]                 ; 0238097C 001090e5
	cmp      r1, #0                   ; 02380980 000051e3
	beq      .loc_023809A4            ; 02380984 0600000a
	ldr      r0, [pc, #0x1c]          ; 02380988 1c009fe5
	ldr      r0, [r0]                 ; 0238098C 000090e5
	add      r0, r0, #0x200           ; 02380990 020c80e2
	bl       Irq_023809B0             ; 02380994 050000eb
	mov      r0, #2                   ; 02380998 0200a0e3
	mov      r1, #0xb                 ; 0238099C 0b10a0e3
	bl       Irq_02380808             ; 023809A0 98ffffeb
.loc_023809A4:
	pop      {r3, lr}                 ; 023809A4 0840bde8
	bx       lr                       ; 023809A8 1eff2fe1
	.word    0x0380FFF4          ; 023809AC


Irq_023809B0::
; General logic (not yet identified)
; arm at 0x023809B0, 0x70 bytes, class: irq
; calls: IrqDisableMask, IrqEnableMask
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023809B0 38402de9
	mov      r5, r0                   ; 023809B4 0050a0e1
	mov      r0, #0x1000000           ; 023809B8 0104a0e3
	mov      r4, r1                   ; 023809BC 0140a0e1
	bl       IrqDisableMask           ; 023809C0 b40d00eb
	ldrh     r1, [r5, #8]             ; 023809C4 b810d5e1
	cmp      r1, #0                   ; 023809C8 000051e3
	mvneq    r1, #0                   ; 023809CC 0010e003
	streq    r1, [r4]                 ; 023809D0 00108405
	ldrne    r1, [r5, #4]             ; 023809D4 04109515
	streq    r4, [r5]                 ; 023809D8 00408505
	strne    r1, [r4]                 ; 023809DC 00108415
	strne    r4, [r1, #4]             ; 023809E0 04408115
	mvn      r1, #0                   ; 023809E4 0010e0e3
	str      r1, [r4, #4]             ; 023809E8 041084e5
	ldrh     r2, [r5, #0xa]           ; 023809EC ba20d5e1
	ldr      r1, [pc, #0x24]          ; 023809F0 24109fe5
	strh     r2, [r4, #8]             ; 023809F4 b820c4e1
	strh     r1, [r4, #0xa]           ; 023809F8 ba10c4e1
	ldrh     r1, [r5, #8]             ; 023809FC b810d5e1
	str      r4, [r5, #4]             ; 02380A00 044085e5
	add      r1, r1, #1               ; 02380A04 011081e2
	strh     r1, [r5, #8]             ; 02380A08 b810c5e1
	bl       IrqEnableMask            ; 02380A0C 930d00eb
	mov      r0, #0                   ; 02380A10 0000a0e3
	pop      {r3, r4, r5, lr}         ; 02380A14 3840bde8
	bx       lr                       ; 02380A18 1eff2fe1
	.word    0x0000BF1D          ; 02380A1C


Irq_02380A20::
; General logic (not yet identified)
; arm at 0x02380A20, 0xBC bytes, class: irq
; calls: IrqDisableMask, IrqEnableMask
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02380A20 70402de9
	mov      r4, r1                   ; 02380A24 0140a0e1
	ldrh     r2, [r4, #0xa]           ; 02380A28 ba20d4e1
	ldr      r1, [pc, #0xa4]          ; 02380A2C a4109fe5
	mov      r5, r0                   ; 02380A30 0050a0e1
	cmp      r2, r1                   ; 02380A34 010052e1
	mvn      r6, #0                   ; 02380A38 0060e0e3
	movne    r0, #1                   ; 02380A3C 0100a013
	bne      .loc_02380AD0            ; 02380A40 2200001a
	ldrh     r1, [r4, #8]             ; 02380A44 b810d4e1
	ldrh     r0, [r5, #0xa]           ; 02380A48 ba00d5e1
	cmp      r1, r0                   ; 02380A4C 000051e1
	movne    r0, #2                   ; 02380A50 0200a013
	bne      .loc_02380AD0            ; 02380A54 1d00001a
	mov      r0, #0x1000000           ; 02380A58 0104a0e3
	bl       IrqDisableMask           ; 02380A5C 8d0d00eb
	ldrh     r1, [r5, #8]             ; 02380A60 b810d5e1
	sub      r1, r1, #1               ; 02380A64 011041e2
	strh     r1, [r5, #8]             ; 02380A68 b810c5e1
	ldrh     r1, [r5, #8]             ; 02380A6C b810d5e1
	cmp      r1, #0                   ; 02380A70 000051e3
	streq    r6, [r5]                 ; 02380A74 00608505
	streq    r6, [r5, #4]             ; 02380A78 04608505
	beq      .loc_02380AC0            ; 02380A7C 0f00000a
	ldr      r1, [r5]                 ; 02380A80 001095e5
	cmp      r4, r1                   ; 02380A84 010054e1
	ldreq    r1, [r4, #4]             ; 02380A88 04109405
	streq    r1, [r5]                 ; 02380A8C 00108505
	streq    r6, [r1]                 ; 02380A90 00608105
	beq      .loc_02380AC0            ; 02380A94 0900000a
	ldr      r1, [r5, #4]             ; 02380A98 041095e5
	cmp      r4, r1                   ; 02380A9C 010054e1
	ldreq    r1, [r4]                 ; 02380AA0 00109405
	streq    r1, [r5, #4]             ; 02380AA4 04108505
	streq    r6, [r1, #4]             ; 02380AA8 04608105
	ldrne    r2, [r4]                 ; 02380AAC 00209415
	ldrne    r1, [r4, #4]             ; 02380AB0 04109415
	strne    r2, [r1]                 ; 02380AB4 00208115
	ldmne    r4, {r1, r2}             ; 02380AB8 06009418
	strne    r2, [r1, #4]             ; 02380ABC 04208115
.loc_02380AC0:
	mov      r5, #0                   ; 02380AC0 0050a0e3
	strh     r5, [r4, #8]             ; 02380AC4 b850c4e1
	bl       IrqEnableMask            ; 02380AC8 640d00eb
	mov      r0, r5                   ; 02380ACC 0500a0e1
.loc_02380AD0:
	pop      {r4, r5, r6, lr}         ; 02380AD0 7040bde8
	bx       lr                       ; 02380AD4 1eff2fe1
	.word    0x0000BF1D          ; 02380AD8


Irq_02380ADC::
; General logic (not yet identified)
; arm at 0x02380ADC, 0x98 bytes, class: irq
; calls: Sub_023855DC, Irq_02380C60
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02380ADC 70402de9
	ldr      r2, [pc, #0x84]          ; 02380AE0 84209fe5
	movs     r3, r1                   ; 02380AE4 0130b0e1
	ldr      r1, [r2]                 ; 02380AE8 001092e5
	mov      r5, #0                   ; 02380AEC 0050a0e3
	mov      r4, r0                   ; 02380AF0 0040a0e1
	moveq    r0, r5                   ; 02380AF4 0500a001
	beq      .loc_02380B64            ; 02380AF8 1900000a
	ldr      r0, [r1, #0x17c]         ; 02380AFC 7c0191e5
	cmp      r0, #0                   ; 02380B00 000050e3
	beq      .loc_02380B14            ; 02380B04 0200000a
	cmp      r0, #1                   ; 02380B08 010050e3
	beq      .loc_02380B28            ; 02380B0C 0500000a
	b        .loc_02380B3C            ; 02380B10 090000ea
.loc_02380B14:
	ldr      r0, [r1, #0x180]         ; 02380B14 800191e5
	ldr      r1, [r1, #0x184]         ; 02380B18 841191e5
	add      r2, r3, #0xc             ; 02380B1C 0c2083e2
	bl       Sub_023855DC             ; 02380B20 ad1200eb
	b        .loc_02380B38            ; 02380B24 030000ea
.loc_02380B28:
	ldr      r1, [r1, #0x180]         ; 02380B28 801191e5
	add      r0, r3, #0xc             ; 02380B2C 0c0083e2
	mov      lr, pc                   ; 02380B30 0fe0a0e1
	bx       r1                       ; 02380B34 11ff2fe1
.loc_02380B38:
	mov      r6, r0                   ; 02380B38 0060a0e1
.loc_02380B3C:
	cmp      r6, #0                   ; 02380B3C 000056e3
	moveq    r0, #0                   ; 02380B40 0000a003
	beq      .loc_02380B64            ; 02380B44 0600000a
	ldr      r0, [pc, #0x20]          ; 02380B48 20009fe5
	mov      r1, r6                   ; 02380B4C 0610a0e1
	strh     r0, [r6, #0xa]           ; 02380B50 ba00c6e1
	mov      r0, r4                   ; 02380B54 0400a0e1
	strh     r5, [r6, #8]             ; 02380B58 b850c6e1
	bl       Irq_02380C60             ; 02380B5C 3f0000eb
	mov      r0, r6                   ; 02380B60 0600a0e1
.loc_02380B64:
	pop      {r4, r5, r6, lr}         ; 02380B64 7040bde8
	bx       lr                       ; 02380B68 1eff2fe1
	.word    0x0380FFF4          ; 02380B6C
	.word    0x0000BF1D          ; 02380B70


Irq_02380B74::
; General logic (not yet identified)
; arm at 0x02380B74, 0x80 bytes, class: irq
; calls: Irq_02380A20, Sub_023856F0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02380B74 70402de9
	mov      r4, r1                   ; 02380B78 0140a0e1
	ldr      r5, [pc, #0x68]          ; 02380B7C 68509fe5
	ldrh     r3, [r4, #0xa]           ; 02380B80 ba30d4e1
	ldr      r2, [pc, #0x64]          ; 02380B84 64209fe5
	ldr      r5, [r5]                 ; 02380B88 005095e5
	cmp      r3, r2                   ; 02380B8C 020053e1
	movne    r0, #1                   ; 02380B90 0100a013
	bne      .loc_02380BE4            ; 02380B94 1200001a
	bl       Irq_02380A20             ; 02380B98 a0ffffeb
	movs     r6, r0                   ; 02380B9C 0060b0e1
	bne      .loc_02380BE0            ; 02380BA0 0e00001a
	ldr      r0, [r5, #0x17c]         ; 02380BA4 7c0195e5
	cmp      r0, #0                   ; 02380BA8 000050e3
	beq      .loc_02380BBC            ; 02380BAC 0200000a
	cmp      r0, #1                   ; 02380BB0 010050e3
	beq      .loc_02380BD0            ; 02380BB4 0500000a
	b        .loc_02380BE0            ; 02380BB8 080000ea
.loc_02380BBC:
	ldr      r0, [r5, #0x180]         ; 02380BBC 800195e5
	ldr      r1, [r5, #0x184]         ; 02380BC0 841195e5
	mov      r2, r4                   ; 02380BC4 0420a0e1
	bl       Sub_023856F0             ; 02380BC8 c81200eb
	b        .loc_02380BE0            ; 02380BCC 030000ea
.loc_02380BD0:
	ldr      r1, [r5, #0x184]         ; 02380BD0 841195e5
	mov      r0, r4                   ; 02380BD4 0400a0e1
	mov      lr, pc                   ; 02380BD8 0fe0a0e1
	bx       r1                       ; 02380BDC 11ff2fe1
.loc_02380BE0:
	mov      r0, r6                   ; 02380BE0 0600a0e1
.loc_02380BE4:
	pop      {r4, r5, r6, lr}         ; 02380BE4 7040bde8
	bx       lr                       ; 02380BE8 1eff2fe1
	.word    0x0380FFF4          ; 02380BEC
	.word    0x0000BF1D          ; 02380BF0


Irq_02380BF4::
; General logic (not yet identified)
; arm at 0x02380BF4, 0x6C bytes, class: irq
; calls: IrqDisableMask, Irq_02380A20, Irq_02380C60, IrqEnableMask
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02380BF4 f8402de9
	mov      r6, r2                   ; 02380BF8 0260a0e1
	ldrh     r3, [r6, #0xa]           ; 02380BFC ba30d6e1
	ldr      r2, [pc, #0x54]          ; 02380C00 54209fe5
	mov      r4, r0                   ; 02380C04 0040a0e1
	cmp      r3, r2                   ; 02380C08 020053e1
	mov      r7, r1                   ; 02380C0C 0170a0e1
	movne    r0, #1                   ; 02380C10 0100a013
	bne      .loc_02380C54            ; 02380C14 0e00001a
	mov      r0, #0x1000000           ; 02380C18 0104a0e3
	bl       IrqDisableMask           ; 02380C1C 1d0d00eb
	mov      r5, r0                   ; 02380C20 0050a0e1
	mov      r0, r4                   ; 02380C24 0400a0e1
	mov      r1, r6                   ; 02380C28 0610a0e1
	bl       Irq_02380A20             ; 02380C2C 7bffffeb
	movs     r4, r0                   ; 02380C30 0040b0e1
	bne      .loc_02380C48            ; 02380C34 0300001a
	mov      r0, r7                   ; 02380C38 0700a0e1
	mov      r1, r6                   ; 02380C3C 0610a0e1
	bl       Irq_02380C60             ; 02380C40 060000eb
	mov      r4, r0                   ; 02380C44 0040a0e1
.loc_02380C48:
	mov      r0, r5                   ; 02380C48 0500a0e1
	bl       IrqEnableMask            ; 02380C4C 030d00eb
	mov      r0, r4                   ; 02380C50 0400a0e1
.loc_02380C54:
	pop      {r3, r4, r5, r6, r7, lr} ; 02380C54 f840bde8
	bx       lr                       ; 02380C58 1eff2fe1
	.word    0x0000BF1D          ; 02380C5C


Irq_02380C60::
; General logic (not yet identified)
; arm at 0x02380C60, 0x8C bytes, class: irq
; calls: IrqDisableMask, IrqEnableMask
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02380C60 38402de9
	mov      r4, r1                   ; 02380C64 0140a0e1
	ldrh     r2, [r4, #0xa]           ; 02380C68 ba20d4e1
	ldr      r1, [pc, #0x74]          ; 02380C6C 74109fe5
	mov      r5, r0                   ; 02380C70 0050a0e1
	cmp      r2, r1                   ; 02380C74 010052e1
	movne    r0, #1                   ; 02380C78 0100a013
	bne      .loc_02380CE0            ; 02380C7C 1700001a
	ldrh     r0, [r4, #8]             ; 02380C80 b800d4e1
	cmp      r0, #0                   ; 02380C84 000050e3
	movne    r0, #2                   ; 02380C88 0200a013
	bne      .loc_02380CE0            ; 02380C8C 1300001a
	mov      r0, #0x1000000           ; 02380C90 0104a0e3
	bl       IrqDisableMask           ; 02380C94 ff0c00eb
	ldrh     r1, [r5, #8]             ; 02380C98 b810d5e1
	cmp      r1, #0                   ; 02380C9C 000051e3
	mvneq    r1, #0                   ; 02380CA0 0010e003
	streq    r1, [r4]                 ; 02380CA4 00108405
	ldrne    r1, [r5, #4]             ; 02380CA8 04109515
	streq    r4, [r5]                 ; 02380CAC 00408505
	strne    r1, [r4]                 ; 02380CB0 00108415
	strne    r4, [r1, #4]             ; 02380CB4 04408115
	mvn      r1, #0                   ; 02380CB8 0010e0e3
	str      r1, [r4, #4]             ; 02380CBC 041084e5
	ldrh     r1, [r5, #0xa]           ; 02380CC0 ba10d5e1
	strh     r1, [r4, #8]             ; 02380CC4 b810c4e1
	ldrh     r1, [r5, #8]             ; 02380CC8 b810d5e1
	str      r4, [r5, #4]             ; 02380CCC 044085e5
	add      r1, r1, #1               ; 02380CD0 011081e2
	strh     r1, [r5, #8]             ; 02380CD4 b810c5e1
	bl       IrqEnableMask            ; 02380CD8 e00c00eb
	mov      r0, #0                   ; 02380CDC 0000a0e3
.loc_02380CE0:
	pop      {r3, r4, r5, lr}         ; 02380CE0 3840bde8
	bx       lr                       ; 02380CE4 1eff2fe1
	.word    0x0000BF1D          ; 02380CE8


Thunk_02380CEC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02380CEC, 0x8 bytes, class: irq
; called from 0 known site(s)
	.arm
	ldr      r0, [r0, #4]             ; 02380CEC 040090e5
	bx       lr                       ; 02380CF0 1eff2fe1


Irq_02380CF4::
; General logic (not yet identified)
; arm at 0x02380CF4, 0x2C0 bytes, class: irq
; calls: Irq_02380FB4, Irq_02380808
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02380CF4 f8432de9
	ldr      r6, [pc, #0x294]         ; 02380CF8 94629fe5
	mov      ip, #0                   ; 02380CFC 00c0a0e3
	ldr      r1, [r6]                 ; 02380D00 001096e5
	mov      r4, ip                   ; 02380D04 0c40a0e1
	add      r0, r1, #0x24            ; 02380D08 240081e2
	add      r7, r0, #0x400           ; 02380D0C 017b80e2
	ldrh     r0, [r7, #4]             ; 02380D10 b400d7e1
	mov      r8, #6                   ; 02380D14 0680a0e3
	cmp      r0, #0                   ; 02380D18 000050e3
	mov      r2, #1                   ; 02380D1C 0120a0e3
	bne      .loc_02380F8C            ; 02380D20 9900001a
	ldr      r0, [r1, #0x200]         ; 02380D24 000291e5
	sub      r1, ip, #1               ; 02380D28 01104ce2
	str      r0, [r7]                 ; 02380D2C 000087e5
	cmp      r0, r1                   ; 02380D30 010050e1
	beq      .loc_02380F8C            ; 02380D34 9400000a
	ldr      r1, [r6]                 ; 02380D38 001096e5
	ldrh     r5, [r0, #0xe]           ; 02380D3C be50d0e1
	add      lr, r1, #0x300           ; 02380D40 03ec81e2
	ldrh     r1, [lr, #0x3e]          ; 02380D44 be13dee1
	add      r5, r0, r5, lsl #1       ; 02380D48 855080e0
	cmp      r1, #0                   ; 02380D4C 000051e3
	strhne   r2, [r5, #0x12]          ; 02380D50 b221c511
	strhne   r8, [r5, #0x14]          ; 02380D54 b481c511
	bne      .loc_02380F48            ; 02380D58 7a00001a
	ldrh     r1, [r0, #0xc]           ; 02380D5C bc10d0e1
	ldrh     r8, [r5, #0x10]          ; 02380D60 b081d5e1
	cmp      r1, r8                   ; 02380D64 080051e1
	movne    r0, #0xd                 ; 02380D68 0d00a013
	strhne   r0, [r5, #0x14]          ; 02380D6C b401c511
	bne      .loc_02380F48            ; 02380D70 7400001a
	and      r8, r1, #0xff00          ; 02380D74 ff8c01e2
	cmp      r8, #0x100               ; 02380D78 010c58e3
	bgt      .loc_02380D90            ; 02380D7C 030000ca
	bge      .loc_02380DDC            ; 02380D80 150000aa
	cmp      r8, #0                   ; 02380D84 000058e3
	beq      .loc_02380DAC            ; 02380D88 0700000a
	b        .loc_02380EB4            ; 02380D8C 480000ea
.loc_02380D90:
	cmp      r8, #0x200               ; 02380D90 020c58e3
	bgt      .loc_02380DA0            ; 02380D94 010000ca
	beq      .loc_02380DFC            ; 02380D98 1700000a
	b        .loc_02380EB4            ; 02380D9C 440000ea
.loc_02380DA0:
	cmp      r8, #0x300               ; 02380DA0 030c58e3
	beq      .loc_02380EA0            ; 02380DA4 3d00000a
	b        .loc_02380EB4            ; 02380DA8 410000ea
.loc_02380DAC:
	ldrh     r4, [r7, #4]             ; 02380DAC b440d7e1
	ldr      r3, [pc, #0x1e0]         ; 02380DB0 e0319fe5
	tst      r4, #1                   ; 02380DB4 010014e3
	and      r1, r1, #0xff            ; 02380DB8 ff1001e2
	mov      r4, r2                   ; 02380DBC 0240a0e1
	mov      sb, #0xb                 ; 02380DC0 0b90a0e3
	movne    ip, #2                   ; 02380DC4 02c0a013
	bne      .loc_02380EBC            ; 02380DC8 3b00001a
	ldrh     r8, [lr, #0x4c]          ; 02380DCC bc84dee1
	cmp      r8, #0x20                ; 02380DD0 200058e3
	movlo    ip, r4                   ; 02380DD4 04c0a031
	b        .loc_02380EBC            ; 02380DD8 370000ea
.loc_02380DDC:
	ldrh     r4, [lr, #0x4c]          ; 02380DDC bc44dee1
	ldr      r3, [pc, #0x1b4]         ; 02380DE0 b4319fe5
	cmp      r4, #0x40                ; 02380DE4 400054e3
	and      r1, r1, #0xff            ; 02380DE8 ff1001e2
	mov      r4, #2                   ; 02380DEC 0240a0e3
	mov      sb, #5                   ; 02380DF0 0590a0e3
	movne    ip, r2                   ; 02380DF4 02c0a011
	b        .loc_02380EBC            ; 02380DF8 2f0000ea
.loc_02380DFC:
	and      r1, r1, #0xff            ; 02380DFC ff1001e2
	cmp      r1, #0x40                ; 02380E00 400051e3
	bhs      .loc_02380E20            ; 02380E04 0500002a
	ldrh     r3, [lr, #0x4c]          ; 02380E08 bc34dee1
	mov      r4, #4                   ; 02380E0C 0440a0e3
	cmp      r3, #0x10                ; 02380E10 100053e3
	ldr      r3, [pc, #0x184]         ; 02380E14 84319fe5
	movlo    ip, r2                   ; 02380E18 02c0a031
	b        .loc_02380E74            ; 02380E1C 140000ea
.loc_02380E20:
	cmp      r1, #0x80                ; 02380E20 800051e3
	bhs      .loc_02380E4C            ; 02380E24 0800002a
	ldrh     r3, [lr, #0x4c]          ; 02380E28 bc34dee1
	sub      r1, r1, #0x40            ; 02380E2C 401041e2
	cmp      r3, #0x40                ; 02380E30 400053e3
	lsl      r1, r1, #0x10            ; 02380E34 0118a0e1
	ldr      r3, [pc, #0x164]         ; 02380E38 64319fe5
	movne    ip, r2                   ; 02380E3C 02c0a011
	lsr      r1, r1, #0x10            ; 02380E40 2118a0e1
	mov      r4, #8                   ; 02380E44 0840a0e3
	b        .loc_02380E98            ; 02380E48 120000ea
.loc_02380E4C:
	ldrh     r3, [lr, #0x4c]          ; 02380E4C bc34dee1
	cmp      r1, #0xc0                ; 02380E50 c00051e3
	bhs      .loc_02380E7C            ; 02380E54 0800002a
	cmp      r3, #0x10                ; 02380E58 100053e3
	sub      r1, r1, #0x80            ; 02380E5C 801041e2
	lsl      r1, r1, #0x10            ; 02380E60 0118a0e1
	ldr      r3, [pc, #0x13c]         ; 02380E64 3c319fe5
	movlo    ip, r2                   ; 02380E68 02c0a031
	lsr      r1, r1, #0x10            ; 02380E6C 2118a0e1
	mov      r4, #0x10                ; 02380E70 1040a0e3
.loc_02380E74:
	mov      sb, #0x18                ; 02380E74 1890a0e3
	b        .loc_02380EBC            ; 02380E78 0f0000ea
.loc_02380E7C:
	cmp      r3, #0x10                ; 02380E7C 100053e3
	sub      r1, r1, #0xc0            ; 02380E80 c01041e2
	lsl      r1, r1, #0x10            ; 02380E84 0118a0e1
	ldr      r3, [pc, #0x11c]         ; 02380E88 1c319fe5
	movlo    ip, r2                   ; 02380E8C 02c0a031
	lsr      r1, r1, #0x10            ; 02380E90 2118a0e1
	mov      r4, #0x20                ; 02380E94 2040a0e3
.loc_02380E98:
	mov      sb, #6                   ; 02380E98 0690a0e3
	b        .loc_02380EBC            ; 02380E9C 060000ea
.loc_02380EA0:
	ldr      r3, [pc, #0x108]         ; 02380EA0 08319fe5
	and      r1, r1, #0xff            ; 02380EA4 ff1001e2
	mov      r4, #0x40                ; 02380EA8 4040a0e3
	mov      sb, #0xb                 ; 02380EAC 0b90a0e3
	b        .loc_02380EBC            ; 02380EB0 010000ea
.loc_02380EB4:
	mov      r1, #1                   ; 02380EB4 0110a0e3
	mov      sb, #0                   ; 02380EB8 0090a0e3
.loc_02380EBC:
	cmp      r1, sb                   ; 02380EBC 090051e1
	movhi    ip, #3                   ; 02380EC0 03c0a083
	bhi      .loc_02380EEC            ; 02380EC4 0800008a
	lsl      lr, r1, #3               ; 02380EC8 81e1a0e1
	ldrh     sb, [r0, #0xe]           ; 02380ECC be90d0e1
	ldrh     r8, [r3, lr]             ; 02380ED0 be8093e1
	cmp      sb, r8                   ; 02380ED4 080059e1
	addhs    lr, r3, lr               ; 02380ED8 0ee08320
	ldrhhs   r8, [r5, #0x12]          ; 02380EDC b281d521
	ldrhhs   lr, [lr, #2]             ; 02380EE0 b2e0de21
	cmphs    r8, lr                   ; 02380EE4 0e005821
	movlo    ip, #4                   ; 02380EE8 04c0a033
.loc_02380EEC:
	cmp      ip, #0                   ; 02380EEC 00005ce3
	strhne   r2, [r5, #0x12]          ; 02380EF0 b221c511
	strhne   ip, [r5, #0x14]          ; 02380EF4 b4c1c511
	bne      .loc_02380F48            ; 02380EF8 1200001a
	ldrh     r2, [r7, #4]             ; 02380EFC b420d7e1
	add      r1, r3, r1, lsl #3       ; 02380F00 811183e0
	orr      r2, r2, r4               ; 02380F04 042082e1
	strh     r2, [r7, #4]             ; 02380F08 b420c7e1
	ldr      r2, [r1, #4]             ; 02380F0C 042091e5
	add      r1, r5, #0x10            ; 02380F10 101085e2
	mov      lr, pc                   ; 02380F14 0fe0a0e1
	bx       r2                       ; 02380F18 12ff2fe1
	.word    0xE1C501B4          ; 02380F1C
	.word    0xE1D501B4          ; 02380F20
	.word    0xE3500080          ; 02380F24
	.word    0x0A000017          ; 02380F28
	.word    0xE3500081          ; 02380F2C
	.word    0x01D710B4          ; 02380F30
	.word    0x01E00004          ; 02380F34
	.word    0x01A00800          ; 02380F38
	.word    0x00010820          ; 02380F3C
	.word    0x01C700B4          ; 02380F40
	.word    0x0A000008          ; 02380F44
.loc_02380F48:
	ldrh     r1, [r7, #4]             ; 02380F48 b410d7e1
	mvn      r0, r4                   ; 02380F4C 0400e0e1
	lsl      r0, r0, #0x10            ; 02380F50 0008a0e1
	and      r0, r1, r0, lsr #16      ; 02380F54 200801e0
	strh     r0, [r7, #4]             ; 02380F58 b400c7e1
	ldr      r0, [r6]                 ; 02380F5C 000096e5
	ldr      r1, [r7]                 ; 02380F60 001097e5
	add      r0, r0, #0x200           ; 02380F64 020c80e2
	bl       Irq_02380FB4             ; 02380F68 110000eb
	ldr      r0, [r6]                 ; 02380F6C 000096e5
	add      r0, r0, #0x200           ; 02380F70 020c80e2
	ldrh     r0, [r0, #8]             ; 02380F74 b800d0e1
	cmp      r0, #0                   ; 02380F78 000050e3
	beq      .loc_02380F8C            ; 02380F7C 0200000a
	mov      r0, #2                   ; 02380F80 0200a0e3
	mov      r1, #0xb                 ; 02380F84 0b10a0e3
	bl       Irq_02380808             ; 02380F88 1efeffeb
.loc_02380F8C:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 02380F8C f843bde8
	bx       lr                       ; 02380F90 1eff2fe1
	.word    0x0380FFF4          ; 02380F94
	.word    0x027F6248          ; 02380F98
	.word    0x027F61C0          ; 02380F9C
	.word    0x027F63B8          ; 02380FA0
	.word    0x027F6218          ; 02380FA4
	.word    0x027F62F8          ; 02380FA8
	.word    0x027F61E8          ; 02380FAC
	.word    0x027F62A0          ; 02380FB0


Irq_02380FB4::
; General logic (not yet identified)
; arm at 0x02380FB4, 0x84 bytes, class: irq
; calls: Irq_02380BF4, Irq_02380808, Sub_02384F14, Irq_02380A20
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02380FB4 70402de9
	ldr      r4, [pc, #0x74]          ; 02380FB8 74409fe5
	mov      r6, r0                   ; 02380FBC 0060a0e1
	ldr      r3, [r4]                 ; 02380FC0 003094e5
	mov      r5, r1                   ; 02380FC4 0150a0e1
	add      r2, r3, #0x100           ; 02380FC8 012c83e2
	ldrh     r2, [r2, #0xfc]          ; 02380FCC bc2fd2e1
	cmp      r2, #0                   ; 02380FD0 000052e3
	beq      .loc_02380FF4            ; 02380FD4 0600000a
	mov      r2, r5                   ; 02380FD8 0520a0e1
	add      r1, r3, #0x1f4           ; 02380FDC 7d1f83e2
	bl       Irq_02380BF4             ; 02380FE0 03ffffeb
	mov      r0, #2                   ; 02380FE4 0200a0e3
	mov      r1, #0x13                ; 02380FE8 1310a0e3
	bl       Irq_02380808             ; 02380FEC 05feffeb
	b        .loc_0238102C            ; 02380FF0 0d0000ea
.loc_02380FF4:
	ldr      r0, [r3, #0x304]         ; 02380FF4 040393e5
	mov      r2, #0                   ; 02380FF8 0020a0e3
	bl       Sub_02384F14             ; 02380FFC c40f00eb
	cmp      r0, #0                   ; 02381000 000050e3
	beq      .loc_02381018            ; 02381004 0300000a
	mov      r0, r6                   ; 02381008 0600a0e1
	mov      r1, r5                   ; 0238100C 0510a0e1
	bl       Irq_02380A20             ; 02381010 82feffeb
	b        .loc_0238102C            ; 02381014 040000ea
.loc_02381018:
	ldr      r1, [r4]                 ; 02381018 001094e5
	mov      r0, r6                   ; 0238101C 0600a0e1
	mov      r2, r5                   ; 02381020 0520a0e1
	add      r1, r1, #0x1f4           ; 02381024 7d1f81e2
	bl       Irq_02380BF4             ; 02381028 f1feffeb
.loc_0238102C:
	pop      {r4, r5, r6, lr}         ; 0238102C 7040bde8
	bx       lr                       ; 02381030 1eff2fe1
	.word    0x0380FFF4          ; 02381034

