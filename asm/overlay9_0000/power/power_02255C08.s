; power/power_02255C08.s  0x02255C08-0x0225A844  (power)
; Power control. Categories are heuristic.

	.text


Sub_02255C08::
; Contains a loop
; arm at 0x02255C08, 0x6E0 bytes
; calls: Sub_02259920, Sub_02257250, Sub_022572E0, Sub_02254C88, Memcpy_022594E8, Sub_02256874, UiFindEntryByMask, Sub_0225DF3C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02255C08 f8402de9
	mvn      r4, #0                   ; 02255C0C 0040e0e3
	mov      r7, #1                   ; 02255C10 0170a0e3
	mov      r6, #0                   ; 02255C14 0060a0e3
	bl       TaskGetCurrent           ; 02255C18 488df8eb
	mov      r5, r0                   ; 02255C1C 0050a0e1
	ldr      r0, [r5, #0x28]          ; 02255C20 280095e5
	cmp      r0, #0                   ; 02255C24 000050e3
	subne    r0, r0, #1               ; 02255C28 01004012
	strne    r0, [r5, #0x28]          ; 02255C2C 28008515
	popne    {r3, r4, r5, r6, r7, pc} ; 02255C30 f880bd18
	ldr      r0, [r5, #0x24]          ; 02255C34 240095e5
	cmp      r0, r4                   ; 02255C38 040050e1
	strne    r0, [r5, #0x20]          ; 02255C3C 20008515
	strne    r4, [r5, #0x24]          ; 02255C40 24408515
	ldr      r2, [r5, #0x20]          ; 02255C44 202095e5
	cmp      r2, #0x3e8               ; 02255C48 fa0f52e3
	bgt      .loc_02255CD4            ; 02255C4C 200000ca
	bge      .loc_02256160            ; 02255C50 420100aa
	cmp      r2, #0x34                ; 02255C54 340052e3
	bgt      .loc_02255CA0            ; 02255C58 100000ca
	bge      .loc_02256070            ; 02255C5C 030100aa
	cmp      r2, #0x32                ; 02255C60 320052e3
	bgt      .loc_02255C94            ; 02255C64 0a0000ca
	bge      .loc_02256048            ; 02255C68 f60000aa
	cmp      r2, #2                   ; 02255C6C 020052e3
	bgt      .loc_022562A8            ; 02255C70 8c0100ca
	cmp      r2, #0                   ; 02255C74 000052e3
	blt      .loc_022562A8            ; 02255C78 8a0100ba
	beq      .loc_02255D64            ; 02255C7C 3800000a
	cmp      r2, #1                   ; 02255C80 010052e3
	beq      .loc_02255F24            ; 02255C84 a600000a
	cmp      r2, #2                   ; 02255C88 020052e3
	beq      .loc_02255FC4            ; 02255C8C cc00000a
	b        .loc_022562A8            ; 02255C90 840100ea
.loc_02255C94:
	cmp      r2, #0x33                ; 02255C94 330052e3
	beq      .loc_02256060            ; 02255C98 f000000a
	b        .loc_022562A8            ; 02255C9C 810100ea
.loc_02255CA0:
	cmp      r2, #0x190               ; 02255CA0 190e52e3
	bgt      .loc_02255CB8            ; 02255CA4 030000ca
	bge      .loc_02256124            ; 02255CA8 1d0100aa
	cmp      r2, #0xc8                ; 02255CAC c80052e3
	beq      .loc_02256094            ; 02255CB0 f700000a
	b        .loc_022562A8            ; 02255CB4 7b0100ea
.loc_02255CB8:
	cmp      r2, #0x258               ; 02255CB8 960f52e3
	bgt      .loc_02255CC8            ; 02255CBC 010000ca
	beq      .loc_02256138            ; 02255CC0 1c01000a
	b        .loc_022562A8            ; 02255CC4 770100ea
.loc_02255CC8:
	cmp      r2, #0x320               ; 02255CC8 320e52e3
	beq      .loc_0225613C            ; 02255CCC 1a01000a
	b        .loc_022562A8            ; 02255CD0 740100ea
.loc_02255CD4:
	ldr      r1, [pc, #0x5dc]         ; 02255CD4 dc159fe5
	cmp      r2, r1                   ; 02255CD8 010052e1
	bgt      .loc_02255D24            ; 02255CDC 100000ca
	bge      .loc_0225621C            ; 02255CE0 4d0100aa
	cmp      r2, #0x4b0               ; 02255CE4 4b0e52e3
	bgt      .loc_02255D00            ; 02255CE8 040000ca
	bge      .loc_0225618C            ; 02255CEC 260100aa
	ldr      r0, [pc, #0x5c4]         ; 02255CF0 c4059fe5
	cmp      r2, r0                   ; 02255CF4 000052e1
	beq      .loc_02256174            ; 02255CF8 1d01000a
	b        .loc_022562A8            ; 02255CFC 690100ea
.loc_02255D00:
	sub      r0, r1, #2               ; 02255D00 020041e2
	cmp      r2, r0                   ; 02255D04 000052e1
	bgt      .loc_02255D14            ; 02255D08 010000ca
	beq      .loc_022561A8            ; 02255D0C 2501000a
	b        .loc_022562A8            ; 02255D10 640100ea
.loc_02255D14:
	sub      r0, r1, #1               ; 02255D14 010041e2
	cmp      r2, r0                   ; 02255D18 000052e1
	beq      .loc_022561B4            ; 02255D1C 2401000a
	b        .loc_022562A8            ; 02255D20 600100ea
.loc_02255D24:
	ldr      r0, [pc, #0x594]         ; 02255D24 94059fe5
	cmp      r2, r0                   ; 02255D28 000052e1
	bgt      .loc_02255D40            ; 02255D2C 030000ca
	bge      .loc_02256238            ; 02255D30 400100aa
	cmp      r2, #0x640               ; 02255D34 190d52e3
	streq    r0, [r5, #0x24]          ; 02255D38 24008505
	b        .loc_022562A8            ; 02255D3C 590100ea
.loc_02255D40:
	ldr      r0, [pc, #0x57c]         ; 02255D40 7c059fe5
	cmp      r2, r0                   ; 02255D44 000052e1
	bgt      .loc_02255D54            ; 02255D48 010000ca
	beq      .loc_02256258            ; 02255D4C 4101000a
	b        .loc_022562A8            ; 02255D50 540100ea
.loc_02255D54:
	add      r0, r0, #1               ; 02255D54 010080e2
	cmp      r2, r0                   ; 02255D58 000052e1
	beq      .loc_02256294            ; 02255D5C 4c01000a
	b        .loc_022562A8            ; 02255D60 500100ea
.loc_02255D64:
	mov      r0, #1                   ; 02255D64 0100a0e3
	bl       ModeChange               ; 02255D68 67b7f8eb
	bl       Sub_020E2718             ; 02255D6C 6932faeb
	ldr      r0, [r5, #0x38]          ; 02255D70 380095e5
	bl       Sub_020E27AC             ; 02255D74 8c32faeb
	ldr      r1, [pc, #0x548]         ; 02255D78 48159fe5
	str      r0, [r5, #0x3c]          ; 02255D7C 3c0085e5
	ldr      r0, [r1]                 ; 02255D80 000091e5
	mov      r1, #0x30                ; 02255D84 3010a0e3
	mov      r2, #4                   ; 02255D88 0420a0e3
	bl       HeapAlloc                ; 02255D8C 4e4af7eb
	movs     r4, r0                   ; 02255D90 0040b0e1
	beq      .loc_02255D9C            ; 02255D94 0000000a
	bl       AllocCountInc            ; 02255D98 de90f8eb
.loc_02255D9C:
	str      r4, [r5, #0x64]          ; 02255D9C 644085e5
	ldr      r0, [r5, #0x3c]          ; 02255DA0 3c0095e5
	mvn      r1, #0                   ; 02255DA4 0010e0e3
	ldr      r0, [r0, #8]             ; 02255DA8 080090e5
	bl       InventoryAddItem         ; 02255DAC 9d5df9eb
	ldr      r0, [r5, #0x3c]          ; 02255DB0 3c0095e5
	ldr      r0, [r0, #8]             ; 02255DB4 080090e5
	bl       Sub_020AD4C0             ; 02255DB8 c05df9eb
	mov      r0, #0x9b                ; 02255DBC 9b00a0e3
	bl       EventFlagTest            ; 02255DC0 c55cf9eb
	cmp      r0, #0                   ; 02255DC4 000050e3
	mov      r1, #0x10                ; 02255DC8 1010a0e3
	beq      .loc_02255DD8            ; 02255DCC 0100000a
	mov      r0, #0x20                ; 02255DD0 2000a0e3
	b        .loc_02255DDC            ; 02255DD4 000000ea
.loc_02255DD8:
	mov      r0, #0                   ; 02255DD8 0000a0e3
.loc_02255DDC:
	bl       Sub_02259920             ; 02255DDC cf0e00eb
	bl       Sub_02257250             ; 02255DE0 1a0500eb
	mov      r0, r5                   ; 02255DE4 0500a0e1
	bl       Sub_022572E0             ; 02255DE8 3c0500eb
	ldr      r0, [r5, #0x3c]          ; 02255DEC 3c0095e5
	; ptr 0x02262520
	ldr      r1, [pc, #0x4d4]         ; 02255DF0 d4149fe5
	ldr      r2, [r0, #0x10]          ; 02255DF4 102090e5
	mov      r0, #0x30                ; 02255DF8 3000a0e3
	lsl      r2, r2, #1               ; 02255DFC 8220a0e1
	ldrsh    r1, [r1, r2]             ; 02255E00 f21091e1
	bl       Sub_02254C88             ; 02255E04 9ffbffeb
	str      r0, [r5, #0x30]          ; 02255E08 300085e5
	bl       Memcpy_022594E8          ; 02255E0C b50d00eb
	mov      r1, r0                   ; 02255E10 0010a0e1
	str      r1, [r5, #0x2c]          ; 02255E14 2c1085e5
	ldr      r0, [r5, #0x38]          ; 02255E18 380095e5
	bl       Sub_02256874             ; 02255E1C 940200eb
	ldr      r0, [r5, #0x2c]          ; 02255E20 2c0095e5
	mov      r1, #0x10                ; 02255E24 1010a0e3
	bl       UiFindEntryByMask        ; 02255E28 7e0200eb
	str      r0, [r5, #0x54]          ; 02255E2C 540085e5
	ldr      r0, [r5, #0x2c]          ; 02255E30 2c0095e5
	mov      r1, #0x40                ; 02255E34 4010a0e3
	bl       UiFindEntryByMask        ; 02255E38 7a0200eb
	str      r0, [r5, #0x5c]          ; 02255E3C 5c0085e5
	ldr      r0, [r5, #0x2c]          ; 02255E40 2c0095e5
	mov      r1, #0x80                ; 02255E44 8010a0e3
	bl       UiFindEntryByMask        ; 02255E48 760200eb
	str      r0, [r5, #0x58]          ; 02255E4C 580085e5
	ldr      r0, [r5, #0x2c]          ; 02255E50 2c0095e5
	mov      r1, #0x20                ; 02255E54 2010a0e3
	bl       UiFindEntryByMask        ; 02255E58 720200eb
	ldr      r3, [r5, #0x3c]          ; 02255E5C 3c3095e5
	ldrsh    r1, [r0, #0x18]          ; 02255E60 f811d0e1
	ldrsh    r2, [r0, #0x16]          ; 02255E64 f621d0e1
	ldr      r0, [r3, #0x1c]          ; 02255E68 1c0093e5
	ldr      r3, [r3, #0x24]          ; 02255E6C 243093e5
	bl       Sub_0225DF3C             ; 02255E70 312000eb
	mov      r0, #1                   ; 02255E74 0100a0e3
	bl       Sub_0225468C             ; 02255E78 03faffeb
	ldr      r0, [r5, #0x1c]          ; 02255E7C 1c0095e5
	tst      r0, #0x100000            ; 02255E80 010610e3
	beq      .loc_02255EEC            ; 02255E84 1800000a
	mov      r4, #0                   ; 02255E88 0040a0e3
.loc_02255E8C:
	ldr      r0, [r5, #0x2c]          ; 02255E8C 2c0095e5
	ldr      r1, [r0, r4, lsl #6]     ; 02255E90 041390e7
	tst      r1, #1                   ; 02255E94 010011e3
	beq      .loc_02255EA8            ; 02255E98 0200000a
	add      r0, r0, r4, lsl #6       ; 02255E9C 040380e0
	and      r1, r1, #0x3fc           ; 02255EA0 ff1f01e2
	bl       Sub_022566B8             ; 02255EA4 030200eb
.loc_02255EA8:
	add      r4, r4, #1               ; 02255EA8 014084e2
	cmp      r4, #6                   ; 02255EAC 060054e3
	blt      .loc_02255E8C            ; 02255EB0 f5ffffba
	mov      r0, r5                   ; 02255EB4 0500a0e1
	bl       Sub_0225640C             ; 02255EB8 530100eb
	bl       UiMgrGet                 ; 02255EBC 660200eb
	ldr      r4, [r0, #0x2c]          ; 02255EC0 2c4090e5
	mov      r1, #4                   ; 02255EC4 0410a0e3
	mov      r0, r4                   ; 02255EC8 0400a0e1
	bl       UiFindEntryByMask        ; 02255ECC 550200eb
	bl       Sub_02259714             ; 02255ED0 0f0e00eb
	mov      r0, r4                   ; 02255ED4 0400a0e1
	mov      r1, #8                   ; 02255ED8 0810a0e3
	bl       UiFindEntryByMask        ; 02255EDC 510200eb
	bl       Sub_02259714             ; 02255EE0 0b0e00eb
	; ptr 0x02262E38
	ldr      r0, [pc, #0x3e4]         ; 02255EE4 e4039fe5
	b        .loc_02255F14            ; 02255EE8 090000ea
.loc_02255EEC:
	bl       Sub_0225EB8C             ; 02255EEC 262300eb
	ldr      r0, [r5, #0x3c]          ; 02255EF0 3c0095e5
	ldr      r0, [r0]                 ; 02255EF4 000090e5
	tst      r0, #0x1c                ; 02255EF8 1c0010e3
	beq      .loc_02255F0C            ; 02255EFC 0200000a
	bl       Sub_0225EEF8             ; 02255F00 fc2300eb
	; ptr 0x02262850
	ldr      r0, [pc, #0x3c8]         ; 02255F04 c8039fe5
	b        .loc_02255F14            ; 02255F08 010000ea
.loc_02255F0C:
	bl       Sub_0225EFC4             ; 02255F0C 2c2400eb
	; ptr 0x02262834
	ldr      r0, [pc, #0x3c0]         ; 02255F10 c0039fe5
.loc_02255F14:
	mov      r1, #0                   ; 02255F14 0010a0e3
	bl       Sub_0225C7D8             ; 02255F18 2e1a00eb
	str      r0, [r5, #0x60]          ; 02255F1C 600085e5
	b        .loc_02256210            ; 02255F20 ba0000ea
.loc_02255F24:
	ldr      r0, [r5, #0x60]          ; 02255F24 600095e5
	bl       Power_0225C888           ; 02255F28 561a00eb
	cmp      r0, #0                   ; 02255F2C 000050e3
	bne      .loc_022562A8            ; 02255F30 dc00001a
	ldr      r0, [r5, #0x1c]          ; 02255F34 1c0095e5
	tst      r0, #0x100000            ; 02255F38 010610e3
	movne    r1, #2                   ; 02255F3C 0210a013
	ldrne    r0, [pc, #0x378]         ; 02255F40 78039f15
	strne    r1, [r5, #0x40]          ; 02255F44 40108515
	strne    r0, [r5, #0x24]          ; 02255F48 24008515
	bne      .loc_022562A8            ; 02255F4C d500001a
	ldr      r0, [r5, #0x3c]          ; 02255F50 3c0095e5
	ldr      r0, [r0]                 ; 02255F54 000090e5
	tst      r0, #0x1c                ; 02255F58 1c0010e3
	beq      .loc_02255FA8            ; 02255F5C 1100000a
	mov      r4, #0                   ; 02255F60 0040a0e3
.loc_02255F64:
	ldr      r0, [r5, #0x2c]          ; 02255F64 2c0095e5
	ldr      r1, [r0, r4, lsl #6]     ; 02255F68 041390e7
	tst      r1, #1                   ; 02255F6C 010011e3
	beq      .loc_02255F80            ; 02255F70 0200000a
	add      r0, r0, r4, lsl #6       ; 02255F74 040380e0
	and      r1, r1, #0x3fc           ; 02255F78 ff1f01e2
	bl       Sub_022566B8             ; 02255F7C cd0100eb
.loc_02255F80:
	add      r4, r4, #1               ; 02255F80 014084e2
	cmp      r4, #6                   ; 02255F84 060054e3
	blt      .loc_02255F64            ; 02255F88 f5ffffba
	mov      r0, r5                   ; 02255F8C 0500a0e1
	bl       Sub_0225640C             ; 02255F90 1d0100eb
	bl       Sub_02256624             ; 02255F94 a20100eb
	mov      r1, #0                   ; 02255F98 0010a0e3
	; ptr 0x02262BA4
	ldr      r0, [pc, #0x338]         ; 02255F9C 38039fe5
	str      r1, [r5, #0x40]          ; 02255FA0 401085e5
	b        .loc_02255FB8            ; 02255FA4 030000ea
.loc_02255FA8:
	bl       Sub_02256624             ; 02255FA8 9d0100eb
	; ptr 0x02262C3C
	ldr      r0, [pc, #0x32c]         ; 02255FAC 2c039fe5
	mov      r1, #0                   ; 02255FB0 0010a0e3
	str      r7, [r5, #0x40]          ; 02255FB4 407085e5
.loc_02255FB8:
	bl       Sub_0225C7D8             ; 02255FB8 061a00eb
	str      r0, [r5, #0x60]          ; 02255FBC 600085e5
	b        .loc_02256210            ; 02255FC0 920000ea
.loc_02255FC4:
	ldr      r0, [r5, #0x60]          ; 02255FC4 600095e5
	bl       Power_0225C888           ; 02255FC8 2e1a00eb
	cmp      r0, #0                   ; 02255FCC 000050e3
	bne      .loc_022562A8            ; 02255FD0 b400001a
	bl       Sub_02254B8C             ; 02255FD4 ecfaffeb
	bl       Memcpy_02253B68          ; 02255FD8 e2f6ffeb
	ldr      r0, [r5, #0x3c]          ; 02255FDC 3c0095e5
	ldr      r0, [r0]                 ; 02255FE0 000090e5
	tst      r0, #0x1c                ; 02255FE4 1c0010e3
	beq      .loc_02256014            ; 02255FE8 0900000a
	mov      r0, #0                   ; 02255FEC 0000a0e3
	mov      r1, r0                   ; 02255FF0 0010a0e1
	bl       Sub_02253A40             ; 02255FF4 91f6ffeb
	mov      r0, #1                   ; 02255FF8 0100a0e3
	mov      r1, r0                   ; 02255FFC 0010a0e1
	bl       Sub_02253A40             ; 02256000 8ef6ffeb
	mov      r0, #2                   ; 02256004 0200a0e3
	mov      r1, r0                   ; 02256008 0010a0e1
	bl       Sub_02253A40             ; 0225600C 8bf6ffeb
	b        .loc_02256038            ; 02256010 080000ea
.loc_02256014:
	mov      r0, #3                   ; 02256014 0300a0e3
	mov      r1, #0                   ; 02256018 0010a0e3
	bl       Sub_02253A40             ; 0225601C 87f6ffeb
	mov      r0, #4                   ; 02256020 0400a0e3
	mov      r1, #1                   ; 02256024 0110a0e3
	bl       Sub_02253A40             ; 02256028 84f6ffeb
	mov      r0, #5                   ; 0225602C 0500a0e3
	mov      r1, #2                   ; 02256030 0210a0e3
	bl       Sub_02253A40             ; 02256034 81f6ffeb
.loc_02256038:
	mov      r0, #1                   ; 02256038 0100a0e3
	bl       Sub_02253508             ; 0225603C 31f5ffeb
	mov      r0, #0x32                ; 02256040 3200a0e3
	b        .loc_02256230            ; 02256044 790000ea
.loc_02256048:
	bl       Sub_022536DC             ; 02256048 a3f5ffeb
	cmp      r0, #0                   ; 0225604C 000050e3
	beq      .loc_022562A8            ; 02256050 9400000a
	mov      r0, #0xa                 ; 02256054 0a00a0e3
	str      r0, [r5, #0x28]          ; 02256058 280085e5
	b        .loc_02256210            ; 0225605C 6b0000ea
.loc_02256060:
	bl       Sub_0225F148             ; 02256060 382400eb
	bl       Sub_02253834             ; 02256064 f2f5ffeb
	bl       Sub_0225E93C             ; 02256068 332200eb
	b        .loc_02256210            ; 0225606C 670000ea
.loc_02256070:
	bl       Sub_0225F168             ; 02256070 3c2400eb
	cmp      r0, #0                   ; 02256074 000050e3
	beq      .loc_022562A8            ; 02256078 8a00000a
	bl       Sub_02253850             ; 0225607C f3f5ffeb
	cmp      r0, #0                   ; 02256080 000050e3
	beq      .loc_022562A8            ; 02256084 8700000a
	bl       Sub_0225F28C             ; 02256088 7f2400eb
	mov      r0, #0                   ; 0225608C 0000a0e3
	b        .loc_022560F8            ; 02256090 180000ea
.loc_02256094:
	bl       PadGetPressed            ; 02256094 c990f8eb
	ldr      r0, [r5, #0x50]          ; 02256098 500095e5
	cmp      r0, #0                   ; 0225609C 000050e3
	subne    r0, r0, #1               ; 022560A0 01004012
	strne    r0, [r5, #0x50]          ; 022560A4 50008515
	cmpne    r0, #1                   ; 022560A8 01005013
	bge      .loc_022560B4            ; 022560AC 000000aa
	bl       Sub_02256528             ; 022560B0 1c0100eb
.loc_022560B4:
	mov      r0, r5                   ; 022560B4 0500a0e1
	bl       Sub_02257404             ; 022560B8 d10400eb
	ldr      r1, [r5, #0x40]          ; 022560BC 401095e5
	mov      r6, r0                   ; 022560C0 0060a0e1
	cmp      r6, r1                   ; 022560C4 010056e1
	beq      .loc_022560E0            ; 022560C8 0400000a
	bl       Sub_0225E95C             ; 022560CC 222200eb
	bl       Sub_0225F28C             ; 022560D0 6d2400eb
	str      r6, [r5, #0x40]          ; 022560D4 406085e5
	mov      r0, #0x3e8               ; 022560D8 fa0fa0e3
	b        .loc_02256230            ; 022560DC 530000ea
.loc_022560E0:
	bl       Memcpy_0225393C          ; 022560E0 15f6ffeb
	mov      r6, r0                   ; 022560E4 0060a0e1
	cmp      r6, r4                   ; 022560E8 040056e1
	beq      .loc_02256104            ; 022560EC 0400000a
	bl       Sub_0225F28C             ; 022560F0 652400eb
	mov      r0, r6                   ; 022560F4 0600a0e1
.loc_022560F8:
	bl       Sub_022539B4             ; 022560F8 2df6ffeb
.loc_022560FC:
	mov      r0, #0x258               ; 022560FC 960fa0e3
	b        .loc_02256230            ; 02256100 4a0000ea
.loc_02256104:
	bl       Sub_0225387C             ; 02256104 dcf5ffeb
	cmp      r0, #0                   ; 02256108 000050e3
	beq      .loc_022562A8            ; 0225610C 6500000a
	mov      r0, #0xf0                ; 02256110 f000a0e3
	bl       SoundEffectPlay          ; 02256114 2ed8f8eb
	bl       Sub_0225F28C             ; 02256118 5b2400eb
	ldr      r0, [pc, #0x1c0]         ; 0225611C c0019fe5
	b        .loc_02256230            ; 02256120 420000ea
.loc_02256124:
	mov      r0, r5                   ; 02256124 0500a0e1
	bl       Sub_022575D8             ; 02256128 2a0500eb
	cmp      r0, #0                   ; 0225612C 000050e3
	beq      .loc_022562A8            ; 02256130 5c00000a
	b        .loc_0225614C            ; 02256134 040000ea
.loc_02256138:
	b        .loc_02256228            ; 02256138 3a0000ea
.loc_0225613C:
	mov      r0, r5                   ; 0225613C 0500a0e1
	bl       Sub_02257728             ; 02256140 780500eb
	cmp      r0, #0                   ; 02256144 000050e3
	beq      .loc_022562A8            ; 02256148 5600000a
.loc_0225614C:
	ldr      r1, [r5, #0x1c]          ; 0225614C 1c1095e5
	mov      r0, #0xc8                ; 02256150 c800a0e3
	bic      r1, r1, #2               ; 02256154 0210c1e3
	str      r1, [r5, #0x1c]          ; 02256158 1c1085e5
	b        .loc_02256230            ; 0225615C 330000ea
.loc_02256160:
	ldr      r1, [r5, #0x40]          ; 02256160 401095e5
	mov      r0, #0                   ; 02256164 0000a0e3
	bl       Sub_02253CC0             ; 02256168 d4f6ffeb
	ldr      r0, [pc, #0x148]         ; 0225616C 48019fe5
	b        .loc_02256230            ; 02256170 2e0000ea
.loc_02256174:
	bl       Sub_02254108             ; 02256174 e3f7ffeb
	cmp      r0, #0                   ; 02256178 000050e3
	beq      .loc_022562A8            ; 0225617C 4900000a
	mov      r0, r5                   ; 02256180 0500a0e1
	bl       Sub_02257350             ; 02256184 710400eb
	b        .loc_02256230            ; 02256188 280000ea
.loc_0225618C:
	bl       Sub_0225F0AC             ; 0225618C c62300eb
	bl       Sub_0225EFC4             ; 02256190 8b2300eb
	bl       Sub_0225F28C             ; 02256194 3c2400eb
	mov      r0, #0                   ; 02256198 0000a0e3
	bl       Sub_022539B4             ; 0225619C 04f6ffeb
	bl       Sub_0225E93C             ; 022561A0 e52100eb
	b        .loc_022560FC            ; 022561A4 d4ffffea
.loc_022561A8:
	mov      r0, #0                   ; 022561A8 0000a0e3
	bl       Sub_02253508             ; 022561AC d5f4ffeb
	b        .loc_02256210            ; 022561B0 160000ea
.loc_022561B4:
	bl       Sub_022536DC             ; 022561B4 48f5ffeb
	cmp      r0, #0                   ; 022561B8 000050e3
	beq      .loc_022562A8            ; 022561BC 3900000a
	mvn      r0, #0                   ; 022561C0 0000e0e3
	bl       Sub_02253BB8             ; 022561C4 7bf6ffeb
	mov      r4, r0                   ; 022561C8 0040a0e1
	mov      r0, #1                   ; 022561CC 0100a0e3
	bl       Sub_02253508             ; 022561D0 ccf4ffeb
	cmp      r4, #0                   ; 022561D4 000054e3
	mov      r1, #0x10                ; 022561D8 1010a0e3
	bne      .loc_022561F4            ; 022561DC 0400001a
	mov      r0, r6                   ; 022561E0 0600a0e1
	bl       Sub_02259920             ; 022561E4 cd0d00eb
	mov      r0, r6                   ; 022561E8 0600a0e1
	mov      r1, r6                   ; 022561EC 0610a0e1
	b        .loc_02256204            ; 022561F0 030000ea
.loc_022561F4:
	mov      r0, #0x20                ; 022561F4 2000a0e3
	bl       Sub_02259920             ; 022561F8 c80d00eb
	mov      r0, #0                   ; 022561FC 0000a0e3
	mov      r1, r0                   ; 02256200 0010a0e1
.loc_02256204:
	bl       Sub_02259934             ; 02256204 ca0d00eb
	mov      r0, #0xf1                ; 02256208 f100a0e3
	bl       SoundEffectPlay          ; 0225620C f0d7f8eb
.loc_02256210:
	ldr      r0, [r5, #0x20]          ; 02256210 200095e5
	add      r0, r0, #1               ; 02256214 010080e2
	b        .loc_02256230            ; 02256218 040000ea
.loc_0225621C:
	bl       Sub_022536DC             ; 0225621C 2ef5ffeb
	cmp      r0, #0                   ; 02256220 000050e3
	beq      .loc_022562A8            ; 02256224 1f00000a
.loc_02256228:
	bl       Sub_0225F2E4             ; 02256228 2d2400eb
	mov      r0, #0xc8                ; 0225622C c800a0e3
.loc_02256230:
	str      r0, [r5, #0x24]          ; 02256230 240085e5
	b        .loc_022562A8            ; 02256234 1b0000ea
.loc_02256238:
	mvn      r0, #0                   ; 02256238 0000e0e3
	bl       MusicStop                ; 0225623C a3d7f8eb
	bl       Sub_0225F194             ; 02256240 d32300eb
	bl       Sub_0225E91C             ; 02256244 b42100eb
	bl       Sub_022537F8             ; 02256248 6af5ffeb
	bl       Sub_02254B8C             ; 0225624C 4efaffeb
	ldr      r0, [pc, #0x6c]          ; 02256250 6c009fe5
	b        .loc_02256230            ; 02256254 f5ffffea
.loc_02256258:
	bl       Sub_0225F1B4             ; 02256258 d52300eb
	cmp      r0, #0                   ; 0225625C 000050e3
	beq      .loc_022562A8            ; 02256260 1000000a
	bl       Sub_02254BAC             ; 02256264 50faffeb
	cmp      r0, #0                   ; 02256268 000050e3
	beq      .loc_022562A8            ; 0225626C 0d00000a
	bl       Sub_0225E97C             ; 02256270 c12100eb
	cmp      r0, #0                   ; 02256274 000050e3
	beq      .loc_022562A8            ; 02256278 0a00000a
	bl       Sub_02253818             ; 0225627C 65f5ffeb
	cmp      r0, #0                   ; 02256280 000050e3
	beq      .loc_022562A8            ; 02256284 0700000a
	ldr      r0, [r5, #0x20]          ; 02256288 200095e5
	add      r0, r0, #1               ; 0225628C 010080e2
	str      r0, [r5, #0x24]          ; 02256290 240085e5
.loc_02256294:
	mov      r0, #3                   ; 02256294 0300a0e3
	mov      r1, #0                   ; 02256298 0010a0e3
	bl       Sub_0207EC24             ; 0225629C 60a2f8eb
	mov      r0, r5                   ; 022562A0 0500a0e1
	bl       TaskDelete               ; 022562A4 9b8bf8eb
.loc_022562A8:
	ldr      r0, [r5, #0x30]          ; 022562A8 300095e5
	bl       Sub_0225535C             ; 022562AC 2afcffeb
	bl       Sub_02255660             ; 022562B0 eafcffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 022562B4 f880bde8
	.word    0x0000057A          ; 022562B8
	.word    0x000003E9          ; 022562BC
	.word    0x00000708          ; 022562C0
	.word    0x00002710          ; 022562C4
	.word    0x02173614          ; 022562C8
	.word    0x02262520          ; 022562CC
	.word    0x02262E38          ; 022562D0
	.word    0x02262850          ; 022562D4
	.word    0x02262834          ; 022562D8
	.word    0x02262BA4          ; 022562DC
	.word    0x02262C3C          ; 022562E0
	.word    0x00000578          ; 022562E4


Sub_022562E8::
; Contains a loop
; arm at 0x022562E8, 0x124 bytes
; calls: UiMgrGet
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022562E8 f0472de9
	mov      r5, r0                   ; 022562EC 0050a0e1
	mov      r4, r1                   ; 022562F0 0140a0e1
	mov      r8, r2                   ; 022562F4 0280a0e1
	mov      r7, r3                   ; 022562F8 0370a0e1
	mov      r6, #2                   ; 022562FC 0260a0e3
	bl       UiMgrGet                 ; 02256300 550100eb
	cmn      r5, #1                   ; 02256304 010075e3
	moveq    r5, r6                   ; 02256308 0650a001
	cmn      r4, #1                   ; 0225630C 010074e3
	moveq    r4, #2                   ; 02256310 0240a003
	cmn      r8, #1                   ; 02256314 010078e3
	moveq    r8, #0x17                ; 02256318 1780a003
	cmn      r7, #1                   ; 0225631C 010077e3
	moveq    r7, #0x10                ; 02256320 1070a003
	mov      r2, #0x19                ; 02256324 1920a0e3
	mov      r1, #0x12                ; 02256328 1210a0e3
	add      lr, r4, r7               ; 0225632C 07e084e0
	add      ip, r5, r8               ; 02256330 08c085e0
	mov      r3, #0                   ; 02256334 0030a0e3
	mov      sl, r2                   ; 02256338 02a0a0e1
	mov      r7, r1                   ; 0225633C 0170a0e1
.loc_02256340:
	ldr      sb, [r0, #0x2c]          ; 02256340 2c9090e5
	ldr      r8, [sb, r3, lsl #6]     ; 02256344 038399e7
	tst      r8, #1                   ; 02256348 010018e3
	beq      .loc_022563FC            ; 0225634C 2a00000a
	add      r8, sb, r3, lsl #6       ; 02256350 038389e0
	str      r5, [r8, #0x2c]          ; 02256354 2c5088e5
	ldr      r8, [r0, #0x2c]          ; 02256358 2c8090e5
	add      r8, r8, r3, lsl #6       ; 0225635C 038388e0
	str      r4, [r8, #0x30]          ; 02256360 304088e5
	ldr      r8, [r0, #0x2c]          ; 02256364 2c8090e5
	add      r8, r8, r3, lsl #6       ; 02256368 038388e0
	str      ip, [r8, #0x34]          ; 0225636C 34c088e5
	ldr      r8, [r0, #0x2c]          ; 02256370 2c8090e5
	add      r8, r8, r3, lsl #6       ; 02256374 038388e0
	str      lr, [r8, #0x38]          ; 02256378 38e088e5
	ldr      r8, [r0, #0x2c]          ; 0225637C 2c8090e5
	add      sb, r8, r3, lsl #6       ; 02256380 039388e0
	ldr      r8, [sb, #0x2c]          ; 02256384 2c8099e5
	cmp      r8, #0x19                ; 02256388 190058e3
	strge    r2, [sb, #0x2c]          ; 0225638C 2c2089a5
	bge      .loc_0225639C            ; 02256390 010000aa
	cmp      r8, #2                   ; 02256394 020058e3
	strle    r6, [sb, #0x2c]          ; 02256398 2c6089d5
.loc_0225639C:
	ldr      r8, [r0, #0x2c]          ; 0225639C 2c8090e5
	add      sb, r8, r3, lsl #6       ; 022563A0 039388e0
	ldr      r8, [sb, #0x30]          ; 022563A4 308099e5
	cmp      r8, #0x12                ; 022563A8 120058e3
	strge    r1, [sb, #0x30]          ; 022563AC 301089a5
	bge      .loc_022563BC            ; 022563B0 010000aa
	cmp      r8, #2                   ; 022563B4 020058e3
	strle    r6, [sb, #0x30]          ; 022563B8 306089d5
.loc_022563BC:
	ldr      r8, [r0, #0x2c]          ; 022563BC 2c8090e5
	add      sb, r8, r3, lsl #6       ; 022563C0 039388e0
	ldr      r8, [sb, #0x34]          ; 022563C4 348099e5
	cmp      r8, #0x19                ; 022563C8 190058e3
	strge    sl, [sb, #0x34]          ; 022563CC 34a089a5
	bge      .loc_022563DC            ; 022563D0 010000aa
	cmp      r8, #2                   ; 022563D4 020058e3
	strle    r6, [sb, #0x34]          ; 022563D8 346089d5
.loc_022563DC:
	ldr      r8, [r0, #0x2c]          ; 022563DC 2c8090e5
	add      sb, r8, r3, lsl #6       ; 022563E0 039388e0
	ldr      r8, [sb, #0x38]          ; 022563E4 388099e5
	cmp      r8, #0x12                ; 022563E8 120058e3
	strge    r7, [sb, #0x38]          ; 022563EC 387089a5
	bge      .loc_022563FC            ; 022563F0 010000aa
	cmp      r8, #2                   ; 022563F4 020058e3
	strle    r6, [sb, #0x38]          ; 022563F8 386089d5
.loc_022563FC:
	add      r3, r3, #1               ; 022563FC 013083e2
	cmp      r3, #6                   ; 02256400 060053e3
	blt      .loc_02256340            ; 02256404 cdffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02256408 f087bde8


Sub_0225640C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225640C, 0xD0 bytes
; calls: UiFindEntryByMask
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225640C 70402de9
	mov      r4, r0                   ; 02256410 0040a0e1
	ldr      r0, [r4, #0x2c]          ; 02256414 2c0094e5
	mov      r1, #0x20                ; 02256418 2010a0e3
	bl       UiFindEntryByMask        ; 0225641C 010100eb
	mov      r3, #0                   ; 02256420 0030a0e3
	ldr      r2, [r4, #0x54]          ; 02256424 542094e5
	sub      r1, r3, #1               ; 02256428 011043e2
	strh     r3, [r2, #0xe]           ; 0225642C be30c2e1
	ldr      r2, [r4, #0x54]          ; 02256430 542094e5
	strh     r3, [r2, #0xc]           ; 02256434 bc30c2e1
	ldr      r2, [r4, #0x54]          ; 02256438 542094e5
	ldr      r2, [r2, #8]             ; 0225643C 082092e5
	cmp      r2, r1                   ; 02256440 010052e1
	popeq    {r4, r5, r6, pc}         ; 02256444 7080bd08
	mov      r3, #2                   ; 02256448 0230a0e3
.loc_0225644C:
	mov      r1, #0x1b                ; 0225644C 1b10a0e3
	mul      ip, r3, r1               ; 02256450 93010ce0
	mov      r2, #2                   ; 02256454 0220a0e3
	mov      lr, #6                   ; 02256458 06e0a0e3
.loc_0225645C:
	add      r5, r2, ip               ; 0225645C 0c5082e0
	mul      r1, r5, lr               ; 02256460 950e01e0
	ldr      r5, [r0, #0x20]          ; 02256464 205090e5
	add      r5, r5, r1               ; 02256468 015085e0
	ldrh     r5, [r5, #4]             ; 0225646C b450d5e1
	lsl      r5, r5, #0x1f            ; 02256470 855fa0e1
	lsrs     r5, r5, #0x1f            ; 02256474 a55fb0e1
	beq      .loc_022564C0            ; 02256478 1000000a
	ldr      r5, [r4, #0x54]          ; 0225647C 545094e5
	ldr      r5, [r5, #0x20]          ; 02256480 205095e5
	add      r6, r5, r1               ; 02256484 016085e0
	ldrh     r1, [r6, #4]             ; 02256488 b410d6e1
	lsl      r5, r1, #0x1f            ; 0225648C 815fa0e1
	lsrs     r5, r5, #0x1f            ; 02256490 a55fb0e1
	beq      .loc_022564C0            ; 02256494 0900000a
	orr      r1, r1, #0x80            ; 02256498 801081e3
	strh     r1, [r6, #4]             ; 0225649C b410c6e1
	ldr      r5, [r4, #0x54]          ; 022564A0 545094e5
	ldrsh    r1, [r5, #0xe]           ; 022564A4 fe10d5e1
	add      r1, r1, #1               ; 022564A8 011081e2
	strh     r1, [r5, #0xe]           ; 022564AC be10c5e1
	ldr      r5, [r4, #0x54]          ; 022564B0 545094e5
	ldrsh    r1, [r5, #0xc]           ; 022564B4 fc10d5e1
	add      r1, r1, #1               ; 022564B8 011081e2
	strh     r1, [r5, #0xc]           ; 022564BC bc10c5e1
.loc_022564C0:
	add      r2, r2, #1               ; 022564C0 012082e2
	cmp      r2, #0x19                ; 022564C4 190052e3
	blt      .loc_0225645C            ; 022564C8 e3ffffba
	add      r3, r3, #1               ; 022564CC 013083e2
	cmp      r3, #0x12                ; 022564D0 120053e3
	blt      .loc_0225644C            ; 022564D4 dcffffba
	pop      {r4, r5, r6, pc}         ; 022564D8 7080bde8


Sub_022564DC::
; General logic (not yet identified)
; arm at 0x022564DC, 0x14 bytes
; calls: UiMgrGet
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022564DC 10402de9
	mov      r4, r0                   ; 022564E0 0040a0e1
	bl       UiMgrGet                 ; 022564E4 dc0000eb
	str      r4, [r0, #0x50]          ; 022564E8 504080e5
	pop      {r4, pc}                 ; 022564EC 1080bde8


Sub_022564F0::
; General logic (not yet identified)
; arm at 0x022564F0, 0x38 bytes
; calls: Sub_022565A0, Sub_022564DC
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 022564F0 08402de9
	mov      r0, #0x80                ; 022564F4 8000a0e3
	bl       Sub_022565A0             ; 022564F8 280000eb
	ldr      r1, [r0]                 ; 022564FC 001090e5
	orr      r1, r1, #0x200           ; 02256500 021c81e3
	str      r1, [r0]                 ; 02256504 001080e5
	mov      r0, #0x20                ; 02256508 2000a0e3
	bl       Sub_022565A0             ; 0225650C 230000eb
	ldr      r1, [r0]                 ; 02256510 001090e5
	orr      r1, r1, #0x200           ; 02256514 021c81e3
	str      r1, [r0]                 ; 02256518 001080e5
	mov      r0, #0x14                ; 0225651C 1400a0e3
	bl       Sub_022564DC             ; 02256520 edffffeb
	pop      {r3, pc}                 ; 02256524 0880bde8


Sub_02256528::
; General logic (not yet identified)
; arm at 0x02256528, 0x30 bytes
; calls: Sub_022565A0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02256528 08402de9
	mov      r0, #0x80                ; 0225652C 8000a0e3
	bl       Sub_022565A0             ; 02256530 1a0000eb
	ldr      r1, [r0]                 ; 02256534 001090e5
	bic      r1, r1, #0x200           ; 02256538 021cc1e3
	str      r1, [r0]                 ; 0225653C 001080e5
	mov      r0, #0x20                ; 02256540 2000a0e3
	bl       Sub_022565A0             ; 02256544 150000eb
	ldr      r1, [r0]                 ; 02256548 001090e5
	bic      r1, r1, #0x200           ; 0225654C 021cc1e3
	str      r1, [r0]                 ; 02256550 001080e5
	pop      {r3, pc}                 ; 02256554 0880bde8


Thunk_02256558::
; Thunk/veneer: forwards control to another routine
; arm at 0x02256558, 0xC bytes
; called from 20 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02256558 00c09fe5
	bx       ip                       ; 0225655C 1cff2fe1
	; func pointer -> UiMgrGet
	.word    0x0225685C          ; 02256560


Sub_02256564::
; General logic (not yet identified)
; arm at 0x02256564, 0x3C bytes
; calls: Thunk_02256558, Sub_0225AFC8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02256564 10402de9
	bl       Thunk_02256558           ; 02256568 faffffeb
	movs     r4, r0                   ; 0225656C 0040b0e1
	popeq    {r4, pc}                 ; 02256570 1080bd08
	ldr      r0, [r4, #0x1c]          ; 02256574 1c0094e5
	tst      r0, #0x100000            ; 02256578 010610e3
	popne    {r4, pc}                 ; 0225657C 1080bd18
	tst      r0, #0x4000              ; 02256580 010910e3
	popne    {r4, pc}                 ; 02256584 1080bd18
	ldr      r0, [r4, #0x64]          ; 02256588 640094e5
	bl       Sub_0225AFC8             ; 0225658C 8d1200eb
	ldr      r0, [r4, #0x1c]          ; 02256590 1c0094e5
	orr      r0, r0, #0x4000          ; 02256594 010980e3
	str      r0, [r4, #0x1c]          ; 02256598 1c0084e5
	pop      {r4, pc}                 ; 0225659C 1080bde8


Sub_022565A0::
; General logic (not yet identified)
; arm at 0x022565A0, 0x28 bytes
; calls: UiMgrGet, UiFindEntryByMask
; called from 15 known site(s)
	.arm
	push     {r4, lr}                 ; 022565A0 10402de9
	mov      r4, r0                   ; 022565A4 0040a0e1
	bl       UiMgrGet                 ; 022565A8 ab0000eb
	cmp      r0, #0                   ; 022565AC 000050e3
	moveq    r0, #0                   ; 022565B0 0000a003
	popeq    {r4, pc}                 ; 022565B4 1080bd08
	ldr      r0, [r0, #0x2c]          ; 022565B8 2c0090e5
	mov      r1, r4                   ; 022565BC 0410a0e1
	bl       UiFindEntryByMask        ; 022565C0 980000eb
	pop      {r4, pc}                 ; 022565C4 1080bde8


Sub_022565C8::
; Contains a loop
; arm at 0x022565C8, 0x5C bytes
; calls: UiMgrGet, Memcpy_02253784
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022565C8 f0412de9
	bl       UiMgrGet                 ; 022565CC a20000eb
	ldr      r7, [pc, #0x48]          ; 022565D0 48709fe5
	mov      r5, #0                   ; 022565D4 0050a0e3
	mov      r4, r0                   ; 022565D8 0040a0e1
	mov      r8, r5                   ; 022565DC 0580a0e1
	sub      r6, r7, #0x3e8           ; 022565E0 fa6f47e2
.loc_022565E4:
	ldr      r1, [r4, #0x2c]          ; 022565E4 2c1094e5
	ldr      r0, [r1, r5, lsl #6]     ; 022565E8 050391e7
	tst      r0, #1                   ; 022565EC 010010e3
	addne    r0, r1, r5, lsl #6       ; 022565F0 05038110
	ldrne    r0, [r0, #8]             ; 022565F4 08009015
	cmpne    r0, r6                   ; 022565F8 06005011
	beq      .loc_0225660C            ; 022565FC 0200000a
	mov      r1, r8                   ; 02256600 0810a0e1
	mov      r2, r7                   ; 02256604 0720a0e1
	bl       Sub_02086CB0             ; 02256608 a8c1f8eb
.loc_0225660C:
	add      r5, r5, #1               ; 0225660C 015085e2
	cmp      r5, #6                   ; 02256610 060055e3
	blt      .loc_022565E4            ; 02256614 f2ffffba
	bl       Memcpy_02253784          ; 02256618 59f4ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0225661C f081bde8
	.word    0x000003E7          ; 02256620


Sub_02256624::
; Contains a loop
; arm at 0x02256624, 0x60 bytes
; calls: UiMgrGet, Memcpy_02253710
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02256624 f8402de9
	bl       UiMgrGet                 ; 02256628 8b0000eb
	ldr      r7, [pc, #0x4c]          ; 0225662C 4c709fe5
	mov      r4, r0                   ; 02256630 0040a0e1
	mov      r5, #0                   ; 02256634 0050a0e3
	mvn      r6, #0                   ; 02256638 0060e0e3
.loc_0225663C:
	ldr      r1, [r4, #0x2c]          ; 0225663C 2c1094e5
	ldr      r0, [r1, r5, lsl #6]     ; 02256640 050391e7
	tst      r0, #1                   ; 02256644 010010e3
	addne    r0, r1, r5, lsl #6       ; 02256648 05038110
	ldrne    r0, [r0, #8]             ; 0225664C 08009015
	cmpne    r0, r6                   ; 02256650 06005011
	beq      .loc_0225666C            ; 02256654 0400000a
	ldr      r1, [r7, #0xc]           ; 02256658 0c1097e5
	ldr      r2, [r7]                 ; 0225665C 002097e5
	add      r1, r1, #0x10            ; 02256660 101081e2
	add      r2, r2, #0x10            ; 02256664 102082e2
	bl       Sub_02086CB0             ; 02256668 90c1f8eb
.loc_0225666C:
	add      r5, r5, #1               ; 0225666C 015085e2
	cmp      r5, #6                   ; 02256670 060055e3
	blt      .loc_0225663C            ; 02256674 f0ffffba
	bl       Memcpy_02253710          ; 02256678 24f4ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0225667C f880bde8
	.word    0x02263E90          ; 02256680


Sub_02256684::
; Contains a loop
; arm at 0x02256684, 0x34 bytes
; calls: Sub_022566B8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02256684 38402de9
	mov      r5, r0                   ; 02256688 0050a0e1
	mov      r4, #0                   ; 0225668C 0040a0e3
.loc_02256690:
	ldr      r1, [r5, r4, lsl #6]     ; 02256690 041395e7
	tst      r1, #1                   ; 02256694 010011e3
	beq      .loc_022566A8            ; 02256698 0200000a
	add      r0, r5, r4, lsl #6       ; 0225669C 040385e0
	and      r1, r1, #0x3fc           ; 022566A0 ff1f01e2
	bl       Sub_022566B8             ; 022566A4 030000eb
.loc_022566A8:
	add      r4, r4, #1               ; 022566A8 014084e2
	cmp      r4, #6                   ; 022566AC 060054e3
	blt      .loc_02256690            ; 022566B0 f6ffffba
	pop      {r3, r4, r5, pc}         ; 022566B4 3880bde8


Sub_022566B8::
; Uses multiply instructions
; arm at 0x022566B8, 0x170 bytes
; calls: Sub_02257184, Sub_0225705C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022566B8 f8402de9
	sub      sp, sp, #0x20            ; 022566BC 20d04de2
	mov      r6, r0                   ; 022566C0 0060a0e1
	ldr      r0, [r6, #8]             ; 022566C4 080096e5
	mov      r5, r1                   ; 022566C8 0150a0e1
	cmn      r0, #1                   ; 022566CC 010070e3
	addne    sp, sp, #0x20            ; 022566D0 20d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 022566D4 f880bd18
	ldr      r4, [r6, #4]             ; 022566D8 044096e5
	mov      r7, #0                   ; 022566DC 0070a0e3
	strh     r7, [r6, #0x14]          ; 022566E0 b471c6e1
	strh     r7, [r6, #0xe]           ; 022566E4 be70c6e1
	cmp      r4, #0                   ; 022566E8 000054e3
	and      r5, r5, #0x3fc           ; 022566EC ff5f05e2
	beq      .loc_02256808            ; 022566F0 4400000a
	ldr      r0, [pc, #0x11c]         ; 022566F4 1c019fe5
	mov      r3, #0xc0                ; 022566F8 c030a0e3
	ldr      r1, [r0, #0xc]           ; 022566FC 0c1090e5
	mov      r2, #0x80                ; 02256700 8020a0e3
	add      r1, r1, #0x10            ; 02256704 101081e2
	str      r4, [sp]                 ; 02256708 00408de5
	strh     r7, [sp, #4]             ; 0225670C b470cde1
	strh     r7, [sp, #6]             ; 02256710 b670cde1
	strh     r3, [sp, #8]             ; 02256714 b830cde1
	strh     r2, [sp, #0xa]           ; 02256718 ba20cde1
	strh     r3, [sp, #0xc]           ; 0225671C bc30cde1
	strh     r2, [sp, #0xe]           ; 02256720 be20cde1
	str      r1, [sp, #0x10]          ; 02256724 10108de5
	ldr      r0, [r0]                 ; 02256728 000090e5
	ands     r4, r5, #0x40            ; 0225672C 404015e2
	add      r0, r0, #0x10            ; 02256730 100080e2
	str      r0, [sp, #0x14]          ; 02256734 14008de5
	ldrb     r0, [r6, #0x3c]          ; 02256738 3c00d6e5
	ldr      r7, [pc, #0xd8]          ; 0225673C d8709fe5
	strb     r0, [sp, #0x18]          ; 02256740 1800cde5
	movne    r0, #0x10                ; 02256744 1000a013
	strbne   r0, [sp, #0x1c]          ; 02256748 1c00cd15
	moveq    r0, #0x1f                ; 0225674C 1f00a003
	strbeq   r0, [sp, #0x1c]          ; 02256750 1c00cd05
	add      r0, sp, #0               ; 02256754 00008de2
	strh     r7, [sp, #0x1a]          ; 02256758 ba71cde1
	bl       Sub_02086A3C             ; 0225675C b6c0f8eb
	ldrsh    r2, [r6, #0x16]          ; 02256760 f621d6e1
	sub      r1, r7, #0x8000          ; 02256764 021947e2
	str      r0, [r6, #8]             ; 02256768 080086e5
	cmp      r2, r1                   ; 0225676C 010052e1
	bne      .loc_02256788            ; 02256770 0400001a
	bl       Sub_02257184             ; 02256774 820200eb
	mov      r1, #0xa                 ; 02256778 0a10a0e3
	mul      r1, r0, r1               ; 0225677C 900101e0
	lsl      r0, r1, #0x10            ; 02256780 0108a0e1
	asr      r2, r0, #0x10            ; 02256784 4028a0e1
.loc_02256788:
	cmp      r4, #0                   ; 02256788 000054e3
	beq      .loc_022567A4            ; 0225678C 0400000a
	ldr      r0, [pc, #0x88]          ; 02256790 88009fe5
	cmp      r2, r0                   ; 02256794 000052e1
	movge    r2, r0                   ; 02256798 0020a0a1
	bge      .loc_022567DC            ; 0225679C 0e0000aa
	b        .loc_022567D4            ; 022567A0 0b0000ea
.loc_022567A4:
	tst      r5, #0x20                ; 022567A4 200015e3
	beq      .loc_022567C0            ; 022567A8 0400000a
	ldr      r0, [pc, #0x70]          ; 022567AC 70009fe5
	cmp      r2, r0                   ; 022567B0 000052e1
	movge    r2, r0                   ; 022567B4 0020a0a1
	bge      .loc_022567DC            ; 022567B8 070000aa
	b        .loc_022567D4            ; 022567BC 040000ea
.loc_022567C0:
	tst      r5, #0x100               ; 022567C0 010c15e3
	beq      .loc_022567DC            ; 022567C4 0400000a
	cmp      r2, #0x64                ; 022567C8 640052e3
	movge    r2, #0x64                ; 022567CC 6420a0a3
	bge      .loc_022567DC            ; 022567D0 010000aa
.loc_022567D4:
	cmp      r2, #0                   ; 022567D4 000052e3
	movle    r2, #0                   ; 022567D8 0020a0d3
.loc_022567DC:
	ldr      r0, [r6, #8]             ; 022567DC 080096e5
	ldr      r1, [r6, #0x20]          ; 022567E0 201096e5
	strh     r2, [r6, #0x16]          ; 022567E4 b621c6e1
	strh     r2, [r6, #0x18]          ; 022567E8 b821c6e1
	bl       Sub_0225705C             ; 022567EC 1a0200eb
	strh     r0, [r6, #0x14]          ; 022567F0 b401c6e1
	ldrsh    r0, [r6, #0x14]          ; 022567F4 f401d6e1
	add      sp, sp, #0x20            ; 022567F8 20d08de2
	strh     r0, [r6, #0xe]           ; 022567FC be00c6e1
	strh     r0, [r6, #0xc]           ; 02256800 bc00c6e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02256804 f880bde8
.loc_02256808:
	ldrsh    r0, [r6, #0x16]          ; 02256808 f601d6e1
	strh     r0, [r6, #0x18]          ; 0225680C b801c6e1
	add      sp, sp, #0x20            ; 02256810 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02256814 f880bde8
	.word    0x02263E90          ; 02256818
	.word    0x00007FFF          ; 0225681C
	.word    0x000003E7          ; 02256820
	.word    0x0000270F          ; 02256824


UiFindEntryByMask::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02256828, 0x34 bytes, class: strlen
; called from 12 known site(s)
	.arm
	mov      ip, #0                   ; 02256828 00c0a0e3
	mov      r3, ip                   ; 0225682C 0c30a0e1
.loc_02256830:
	ldr      r2, [r0, r3, lsl #6]     ; 02256830 032390e7
	tst      r2, #1                   ; 02256834 010012e3
	beq      .loc_02256848            ; 02256838 0200000a
	tst      r1, r2                   ; 0225683C 020011e1
	addne    ip, r0, r3, lsl #6       ; 02256840 03c38010
	bne      .loc_02256854            ; 02256844 0200001a
.loc_02256848:
	add      r3, r3, #1               ; 02256848 013083e2
	cmp      r3, #6                   ; 0225684C 060053e3
	blt      .loc_02256830            ; 02256850 f6ffffba
.loc_02256854:
	mov      r0, ip                   ; 02256854 0c00a0e1
	bx       lr                       ; 02256858 1eff2fe1


UiMgrGet::
; Leaf function (calls nothing)
; arm at 0x0225685C, 0x18 bytes
; called from 14 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0225685C 0c009fe5
	ldr      r0, [r0, #4]             ; 02256860 040090e5
	cmp      r0, #0                   ; 02256864 000050e3
	moveq    r0, #0                   ; 02256868 0000a003
	bx       lr                       ; 0225686C 1eff2fe1
	.word    0x02263E90          ; 02256870


Sub_02256874::
; Contains a loop
; arm at 0x02256874, 0x1C0 bytes
; calls: Sub_02259530, Sub_02256B54, Sub_02256CF8, Sub_02256A34
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02256874 78402de9
	sub      sp, sp, #0xc             ; 02256878 0cd04de2
	mov      r5, r0                   ; 0225687C 0050a0e1
	mov      r6, r1                   ; 02256880 0160a0e1
	bl       Sub_020E27AC             ; 02256884 c82ffaeb
	mov      r4, r0                   ; 02256888 0040a0e1
	mov      r0, #0                   ; 0225688C 0000a0e3
.loc_02256890:
	add      ip, r4, r0, lsl #4       ; 02256890 00c284e0
	ldr      r2, [ip, #0x40]          ; 02256894 40209ce5
	tst      r2, #0x20                ; 02256898 200012e3
	beq      .loc_022568CC            ; 0225689C 0a00000a
	ldrsh    r1, [ip, #0x38]          ; 022568A0 f813dce1
	mov      r0, r6                   ; 022568A4 0600a0e1
	str      r1, [sp]                 ; 022568A8 00108de5
	ldrsh    r1, [ip, #0x3a]          ; 022568AC fa13dce1
	stmib    sp, {r1, r2}             ; 022568B0 06008de9
	ldrsh    r2, [ip, #0x3e]          ; 022568B4 fe23dce1
	ldrsh    r3, [ip, #0x3c]          ; 022568B8 fc33dce1
	ldr      r1, [ip, #0x34]          ; 022568BC 34109ce5
	and      r2, r2, #0xff            ; 022568C0 ff2002e2
	bl       Sub_02259530             ; 022568C4 190b00eb
	b        .loc_022568D8            ; 022568C8 020000ea
.loc_022568CC:
	add      r0, r0, #1               ; 022568CC 010080e2
	cmp      r0, #4                   ; 022568D0 040050e3
	blt      .loc_02256890            ; 022568D4 edffffba
.loc_022568D8:
	mov      r0, #0x64                ; 022568D8 6400a0e3
	str      r0, [sp]                 ; 022568DC 00008de5
	str      r0, [sp, #4]             ; 022568E0 04008de5
	mov      r0, #0x80                ; 022568E4 8000a0e3
	str      r0, [sp, #8]             ; 022568E8 08008de5
	ldr      r1, [r4, #0x20]          ; 022568EC 201094e5
	mov      r0, r6                   ; 022568F0 0600a0e1
	lsl      r1, r1, #0x10            ; 022568F4 0118a0e1
	asr      r3, r1, #0x10            ; 022568F8 4138a0e1
	mov      r1, #2                   ; 022568FC 0210a0e3
	mov      r2, #0x19                ; 02256900 1920a0e3
	bl       Sub_02259530             ; 02256904 090b00eb
	ldr      r0, [r4]                 ; 02256908 000094e5
	tst      r0, #2                   ; 0225690C 020010e3
	beq      .loc_02256920            ; 02256910 0200000a
	mov      r0, r5                   ; 02256914 0500a0e1
	mov      r1, r6                   ; 02256918 0610a0e1
	bl       Sub_02256B54             ; 0225691C 8c0000eb
.loc_02256920:
	mov      r0, #0x64                ; 02256920 6400a0e3
	str      r0, [sp]                 ; 02256924 00008de5
	str      r0, [sp, #4]             ; 02256928 04008de5
	mov      r0, #0x40                ; 0225692C 4000a0e3
	str      r0, [sp, #8]             ; 02256930 08008de5
	ldr      r0, [r4, #0x18]          ; 02256934 180094e5
	ldr      r1, [r4, #0x14]          ; 02256938 141094e5
	lsl      r2, r0, #0x10            ; 0225693C 0028a0e1
	mov      r0, r6                   ; 02256940 0600a0e1
	asr      r3, r2, #0x10            ; 02256944 4238a0e1
	mov      r2, #0x18                ; 02256948 1820a0e3
	bl       Sub_02259530             ; 0225694C f70a00eb
	ldr      r0, [r4]                 ; 02256950 000094e5
	tst      r0, #1                   ; 02256954 010010e3
	beq      .loc_02256968            ; 02256958 0200000a
	mov      r0, r5                   ; 0225695C 0500a0e1
	mov      r1, r6                   ; 02256960 0610a0e1
	bl       Sub_02256CF8             ; 02256964 e30000eb
.loc_02256968:
	ldr      r0, [r4]                 ; 02256968 000094e5
	mov      r5, #0                   ; 0225696C 0050a0e3
	tst      r0, #0x1c                ; 02256970 1c0010e3
	beq      .loc_022569C8            ; 02256974 1300000a
.loc_02256978:
	add      ip, r4, r5, lsl #4       ; 02256978 05c284e0
	ldr      r0, [ip, #0x40]          ; 0225697C 40009ce5
	tst      r0, #0x1c                ; 02256980 1c0010e3
	beq      .loc_022569B8            ; 02256984 0b00000a
	ldrsh    r2, [ip, #0x38]          ; 02256988 f823dce1
	orr      r1, r0, #0x400           ; 0225698C 011b80e3
	mov      r0, r6                   ; 02256990 0600a0e1
	str      r2, [sp]                 ; 02256994 00208de5
	ldrsh    r2, [ip, #0x3a]          ; 02256998 fa23dce1
	str      r2, [sp, #4]             ; 0225699C 04208de5
	str      r1, [sp, #8]             ; 022569A0 08108de5
	ldrsh    r2, [ip, #0x3e]          ; 022569A4 fe23dce1
	ldrsh    r3, [ip, #0x3c]          ; 022569A8 fc33dce1
	ldr      r1, [ip, #0x34]          ; 022569AC 34109ce5
	and      r2, r2, #0xff            ; 022569B0 ff2002e2
	bl       Sub_02259530             ; 022569B4 dd0a00eb
.loc_022569B8:
	add      r5, r5, #1               ; 022569B8 015085e2
	cmp      r5, #4                   ; 022569BC 040055e3
	blt      .loc_02256978            ; 022569C0 ecffffba
	b        .loc_02256A1C            ; 022569C4 140000ea
.loc_022569C8:
	add      ip, r4, r5, lsl #4       ; 022569C8 05c284e0
	ldr      r0, [ip, #0x40]          ; 022569CC 40009ce5
	tst      r0, #0x10                ; 022569D0 100010e3
	beq      .loc_02256A08            ; 022569D4 0b00000a
	ldrsh    r2, [ip, #0x38]          ; 022569D8 f823dce1
	orr      r1, r0, #0x400           ; 022569DC 011b80e3
	mov      r0, r6                   ; 022569E0 0600a0e1
	str      r2, [sp]                 ; 022569E4 00208de5
	ldrsh    r2, [ip, #0x3a]          ; 022569E8 fa23dce1
	str      r2, [sp, #4]             ; 022569EC 04208de5
	str      r1, [sp, #8]             ; 022569F0 08108de5
	ldrsh    r2, [ip, #0x3e]          ; 022569F4 fe23dce1
	ldrsh    r3, [ip, #0x3c]          ; 022569F8 fc33dce1
	ldr      r1, [ip, #0x34]          ; 022569FC 34109ce5
	and      r2, r2, #0xff            ; 02256A00 ff2002e2
	bl       Sub_02259530             ; 02256A04 c90a00eb
.loc_02256A08:
	add      r5, r5, #1               ; 02256A08 015085e2
	cmp      r5, #4                   ; 02256A0C 040055e3
	blt      .loc_022569C8            ; 02256A10 ecffffba
	mov      r0, r6                   ; 02256A14 0600a0e1
	bl       Sub_02256A34             ; 02256A18 050000eb
.loc_02256A1C:
	ldr      r0, [pc, #0xc]           ; 02256A1C 0c009fe5
	mov      r1, #0                   ; 02256A20 0010a0e3
	str      r1, [r0, #8]             ; 02256A24 081080e5
	add      sp, sp, #0xc             ; 02256A28 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02256A2C 7880bde8
	.word    0x02263E90          ; 02256A30


Sub_02256A34::
; Uses multiply instructions
; Contains a loop
; arm at 0x02256A34, 0x120 bytes
; calls: Sub_02260920, Sub_02259530, UiFindEntryByMask
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02256A34 f0432de9
	sub      sp, sp, #0xc             ; 02256A38 0cd04de2
	mov      r5, r0                   ; 02256A3C 0050a0e1
	mov      r0, #3                   ; 02256A40 0300a0e3
	bl       Sub_02260920             ; 02256A44 b52700eb
	mov      r2, #0x64                ; 02256A48 6420a0e3
	str      r2, [sp]                 ; 02256A4C 00208de5
	cmp      r0, #3                   ; 02256A50 030050e3
	mov      r1, #1                   ; 02256A54 0110a0e3
	str      r2, [sp, #4]             ; 02256A58 04208de5
	mov      r4, #0x100               ; 02256A5C 014ca0e3
	moveq    r1, #0                   ; 02256A60 0010a003
	mov      r0, r5                   ; 02256A64 0500a0e1
	mov      r2, #0x17                ; 02256A68 1720a0e3
	mov      r3, #0                   ; 02256A6C 0030a0e3
	str      r4, [sp, #8]             ; 02256A70 08408de5
	bl       Sub_02259530             ; 02256A74 ad0a00eb
	mov      r0, r5                   ; 02256A78 0500a0e1
	mov      r1, r4                   ; 02256A7C 0410a0e1
	bl       UiFindEntryByMask        ; 02256A80 68ffffeb
	mov      r4, r0                   ; 02256A84 0040a0e1
	mov      r0, r5                   ; 02256A88 0500a0e1
	mov      r1, #0x20                ; 02256A8C 2010a0e3
	bl       UiFindEntryByMask        ; 02256A90 64ffffeb
	mov      ip, #2                   ; 02256A94 02c0a0e3
.loc_02256A98:
	mov      r1, #0x1b                ; 02256A98 1b10a0e3
	mov      r2, #0xa2                ; 02256A9C a220a0e3
	mul      lr, ip, r1               ; 02256AA0 9c010ee0
	mov      r6, #6                   ; 02256AA4 0660a0e3
	mul      r5, ip, r2               ; 02256AA8 9c0205e0
	mov      r3, #2                   ; 02256AAC 0230a0e3
	mov      r1, #0                   ; 02256AB0 0010a0e3
	mov      r7, r6                   ; 02256AB4 0670a0e1
.loc_02256AB8:
	add      r8, r3, lr               ; 02256AB8 0e8083e0
	mul      r2, r8, r7               ; 02256ABC 980702e0
	ldr      r8, [r0, #0x20]          ; 02256AC0 208090e5
	add      r8, r8, r2               ; 02256AC4 028088e0
	ldrh     r8, [r8, #4]             ; 02256AC8 b480d8e1
	lsl      r8, r8, #0x1f            ; 02256ACC 888fa0e1
	lsrs     r8, r8, #0x1f            ; 02256AD0 a88fb0e1
	beq      .loc_02256B34            ; 02256AD4 1600000a
	ldr      r8, [r4, #0x20]          ; 02256AD8 208094e5
	add      sb, r8, r2               ; 02256ADC 029088e0
	ldrh     r8, [sb, #4]             ; 02256AE0 b480d9e1
	bic      r8, r8, #1               ; 02256AE4 0180c8e3
	orr      r8, r8, #1               ; 02256AE8 018088e3
	strh     r8, [sb, #4]             ; 02256AEC b480c9e1
	ldr      r8, [r4, #0x20]          ; 02256AF0 208094e5
	add      sb, r8, r2               ; 02256AF4 029088e0
	ldrh     r8, [sb, #4]             ; 02256AF8 b480d9e1
	orr      r8, r8, #0x80            ; 02256AFC 808088e3
	strh     r8, [sb, #4]             ; 02256B00 b480c9e1
	ldr      r8, [r4, #0x20]          ; 02256B04 208094e5
	add      r8, r8, r2               ; 02256B08 028088e0
	ldrh     r2, [r8, #4]             ; 02256B0C b420d8e1
	orr      r2, r2, #0x10            ; 02256B10 102082e3
	strh     r2, [r8, #4]             ; 02256B14 b420c8e1
	ldr      r2, [r4, #0x20]          ; 02256B18 202094e5
	add      r2, r5, r2               ; 02256B1C 022085e0
	mla      r2, r3, r6, r2           ; 02256B20 932622e0
	strh     r1, [r2, #2]             ; 02256B24 b210c2e1
	ldrsh    r2, [r4, #0x14]          ; 02256B28 f421d4e1
	add      r2, r2, #1               ; 02256B2C 012082e2
	strh     r2, [r4, #0x14]          ; 02256B30 b421c4e1
.loc_02256B34:
	add      r3, r3, #1               ; 02256B34 013083e2
	cmp      r3, #0x19                ; 02256B38 190053e3
	blt      .loc_02256AB8            ; 02256B3C ddffffba
	add      ip, ip, #1               ; 02256B40 01c08ce2
	cmp      ip, #0x12                ; 02256B44 12005ce3
	blt      .loc_02256A98            ; 02256B48 d2ffffba
	add      sp, sp, #0xc             ; 02256B4C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02256B50 f083bde8


Sub_02256B54::
; Uses multiply instructions
; Contains a loop
; arm at 0x02256B54, 0x1A4 bytes
; calls: UiFindEntryByMask, Sub_022586DC, Sub_02257FBC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02256B54 f84f2de9
	mov      r7, r1                   ; 02256B58 0170a0e1
	mov      r4, r0                   ; 02256B5C 0040a0e1
	bl       Sub_020E27AC             ; 02256B60 112ffaeb
	mov      r6, r0                   ; 02256B64 0060a0e1
	mov      r0, r7                   ; 02256B68 0700a0e1
	mov      r1, #0x80                ; 02256B6C 8010a0e3
	bl       UiFindEntryByMask        ; 02256B70 2cffffeb
	movs     r5, r0                   ; 02256B74 0050b0e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256B78 f88fbd08
	mov      r0, r7                   ; 02256B7C 0700a0e1
	mov      r1, #0x20                ; 02256B80 2010a0e3
	bl       UiFindEntryByMask        ; 02256B84 27ffffeb
	cmp      r0, #0                   ; 02256B88 000050e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256B8C f88fbd08
	mov      r1, #0                   ; 02256B90 0010a0e3
	strh     r1, [r5, #0x14]          ; 02256B94 b411c5e1
	strh     r1, [r5, #0xe]           ; 02256B98 be10c5e1
	mov      r7, #2                   ; 02256B9C 0270a0e3
.loc_02256BA0:
	mov      r1, #0x1b                ; 02256BA0 1b10a0e3
	mov      r2, #0xa2                ; 02256BA4 a220a0e3
	mul      r8, r7, r1               ; 02256BA8 970108e0
	mov      sl, #6                   ; 02256BAC 06a0a0e3
	mul      sb, r7, r2               ; 02256BB0 970209e0
	mov      r3, #2                   ; 02256BB4 0230a0e3
	mov      fp, sl                   ; 02256BB8 0ab0a0e1
.loc_02256BBC:
	add      r1, r3, r8               ; 02256BBC 081083e0
	mul      r2, r1, fp               ; 02256BC0 910b02e0
	ldr      r1, [r0, #0x20]          ; 02256BC4 201090e5
	add      r1, r1, r2               ; 02256BC8 021081e0
	ldrh     r1, [r1, #4]             ; 02256BCC b410d1e1
	lsl      r1, r1, #0x1f            ; 02256BD0 811fa0e1
	lsrs     r1, r1, #0x1f            ; 02256BD4 a11fb0e1
	beq      .loc_02256C28            ; 02256BD8 1200000a
	ldr      r1, [r5, #0x20]          ; 02256BDC 201095e5
	add      r1, r1, r2               ; 02256BE0 021081e0
	ldrh     ip, [r1, #4]             ; 02256BE4 b4c0d1e1
	bic      ip, ip, #1               ; 02256BE8 01c0cce3
	orr      ip, ip, #1               ; 02256BEC 01c08ce3
	strh     ip, [r1, #4]             ; 02256BF0 b4c0c1e1
	ldr      r1, [r5, #0x20]          ; 02256BF4 201095e5
	add      r2, r1, r2               ; 02256BF8 022081e0
	ldrh     r1, [r2, #4]             ; 02256BFC b410d2e1
	orr      r1, r1, #0x80            ; 02256C00 801081e3
	strh     r1, [r2, #4]             ; 02256C04 b410c2e1
	ldr      r2, [r5, #0x20]          ; 02256C08 202095e5
	ldr      r1, [r6, #0x20]          ; 02256C0C 201096e5
	add      r2, sb, r2               ; 02256C10 022089e0
	mla      r2, r3, sl, r2           ; 02256C14 932a22e0
	strh     r1, [r2, #2]             ; 02256C18 b210c2e1
	ldrsh    r1, [r5, #0x14]          ; 02256C1C f411d5e1
	add      r1, r1, #1               ; 02256C20 011081e2
	strh     r1, [r5, #0x14]          ; 02256C24 b411c5e1
.loc_02256C28:
	add      r3, r3, #1               ; 02256C28 013083e2
	cmp      r3, #0x19                ; 02256C2C 190053e3
	blt      .loc_02256BBC            ; 02256C30 e1ffffba
	add      r7, r7, #1               ; 02256C34 017087e2
	cmp      r7, #0x12                ; 02256C38 120057e3
	blt      .loc_02256BA0            ; 02256C3C d7ffffba
	mov      r0, r4                   ; 02256C40 0400a0e1
	mov      r1, #1                   ; 02256C44 0110a0e3
	bl       Sub_020E2818             ; 02256C48 f22efaeb
	mov      r7, r0                   ; 02256C4C 0070a0e1
	ldr      r0, [r7]                 ; 02256C50 000097e5
	mov      r8, #0                   ; 02256C54 0080a0e3
	strh     r0, [r5, #0xe]           ; 02256C58 be00c5e1
	ldrsh    r0, [r5, #0xe]           ; 02256C5C fe00d5e1
	cmp      r0, #0                   ; 02256C60 000050e3
	ble      .loc_02256CDC            ; 02256C64 1c0000da
	mov      r4, r8                   ; 02256C68 0840a0e1
	mov      fp, #6                   ; 02256C6C 06b0a0e3
.loc_02256C70:
	add      r0, r7, r8, lsl #3       ; 02256C70 880187e0
	ldr      r2, [r0, #0x20]          ; 02256C74 202090e5
	ldr      r1, [r0, #0x24]          ; 02256C78 241090e5
	add      sl, r2, #2               ; 02256C7C 02a082e2
	add      sb, r1, #2               ; 02256C80 029081e2
	ldr      r0, [r6, #0x20]          ; 02256C84 200096e5
	mov      r2, sl                   ; 02256C88 0a20a0e1
	lsl      r1, r0, #0x10            ; 02256C8C 0018a0e1
	mov      r0, r5                   ; 02256C90 0500a0e1
	mov      r3, sb                   ; 02256C94 0930a0e1
	asr      r1, r1, #0x10            ; 02256C98 4118a0e1
	bl       Sub_022586DC             ; 02256C9C 8e0600eb
	mov      r0, #0x1b                ; 02256CA0 1b00a0e3
	mla      r0, sb, r0, sl           ; 02256CA4 99a020e0
	mul      r2, r0, fp               ; 02256CA8 900b02e0
	ldr      r0, [r5, #0x20]          ; 02256CAC 200095e5
	add      r8, r8, #1               ; 02256CB0 018088e2
	add      r1, r0, r2               ; 02256CB4 021080e0
	ldrh     r0, [r1, #4]             ; 02256CB8 b400d1e1
	orr      r0, r0, #0x10            ; 02256CBC 100080e3
	strh     r0, [r1, #4]             ; 02256CC0 b400c1e1
	ldr      r0, [r5, #0x20]          ; 02256CC4 200095e5
	add      r0, r0, r2               ; 02256CC8 020080e0
	strh     r4, [r0, #2]             ; 02256CCC b240c0e1
	ldrsh    r0, [r5, #0xe]           ; 02256CD0 fe00d5e1
	cmp      r8, r0                   ; 02256CD4 000058e1
	blt      .loc_02256C70            ; 02256CD8 e4ffffba
.loc_02256CDC:
	mov      r0, r5                   ; 02256CDC 0500a0e1
	bl       Sub_02257FBC             ; 02256CE0 b50400eb
	mov      r0, r7                   ; 02256CE4 0700a0e1
	bl       Sub_020E2834             ; 02256CE8 d12efaeb
	ldrsh    r0, [r5, #0xe]           ; 02256CEC fe00d5e1
	strh     r0, [r5, #0xc]           ; 02256CF0 bc00c5e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256CF4 f88fbde8


Sub_02256CF8::
; Uses multiply instructions
; Contains a loop
; arm at 0x02256CF8, 0x180 bytes
; calls: UiFindEntryByMask, Sub_02259000, Sub_02259060, Sub_02255A08, Sub_0225921C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02256CF8 f0472de9
	mov      r5, r1                   ; 02256CFC 0150a0e1
	mov      r6, r0                   ; 02256D00 0060a0e1
	mov      r0, r5                   ; 02256D04 0500a0e1
	mov      r1, #0x20                ; 02256D08 2010a0e3
	bl       UiFindEntryByMask        ; 02256D0C c5feffeb
	movs     r4, r0                   ; 02256D10 0040b0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02256D14 f087bd08
	mov      r0, r5                   ; 02256D18 0500a0e1
	mov      r1, #0x40                ; 02256D1C 4010a0e3
	bl       UiFindEntryByMask        ; 02256D20 c0feffeb
	movs     r5, r0                   ; 02256D24 0050b0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02256D28 f087bd08
	mov      r0, #0                   ; 02256D2C 0000a0e3
	strh     r0, [r5, #0x14]          ; 02256D30 b401c5e1
	strh     r0, [r5, #0xe]           ; 02256D34 be00c5e1
	mov      ip, #2                   ; 02256D38 02c0a0e3
.loc_02256D3C:
	mov      r0, #0x1b                ; 02256D3C 1b00a0e3
	mov      r1, #0xa2                ; 02256D40 a210a0e3
	mul      r7, ip, r0               ; 02256D44 9c0007e0
	mov      r8, #6                   ; 02256D48 0680a0e3
	mul      lr, ip, r1               ; 02256D4C 9c010ee0
	mov      r3, #2                   ; 02256D50 0230a0e3
	mov      r0, #0                   ; 02256D54 0000a0e3
	mov      sb, r8                   ; 02256D58 0890a0e1
.loc_02256D5C:
	add      r1, r3, r7               ; 02256D5C 071083e0
	mul      r2, r1, sb               ; 02256D60 910902e0
	ldr      r1, [r4, #0x20]          ; 02256D64 201094e5
	add      r1, r1, r2               ; 02256D68 021081e0
	ldrh     r1, [r1, #4]             ; 02256D6C b410d1e1
	lsl      r1, r1, #0x1f            ; 02256D70 811fa0e1
	lsrs     r1, r1, #0x1f            ; 02256D74 a11fb0e1
	beq      .loc_02256DC4            ; 02256D78 1100000a
	ldr      r1, [r5, #0x20]          ; 02256D7C 201095e5
	add      r1, r1, r2               ; 02256D80 021081e0
	ldrh     sl, [r1, #4]             ; 02256D84 b4a0d1e1
	bic      sl, sl, #1               ; 02256D88 01a0cae3
	orr      sl, sl, #1               ; 02256D8C 01a08ae3
	strh     sl, [r1, #4]             ; 02256D90 b4a0c1e1
	ldr      r1, [r5, #0x20]          ; 02256D94 201095e5
	add      r2, r1, r2               ; 02256D98 022081e0
	ldrh     r1, [r2, #4]             ; 02256D9C b410d2e1
	orr      r1, r1, #0x80            ; 02256DA0 801081e3
	strh     r1, [r2, #4]             ; 02256DA4 b410c2e1
	ldr      r1, [r5, #0x20]          ; 02256DA8 201095e5
	add      r1, lr, r1               ; 02256DAC 01108ee0
	mla      r1, r3, r8, r1           ; 02256DB0 931821e0
	strh     r0, [r1, #2]             ; 02256DB4 b200c1e1
	ldrsh    r1, [r5, #0x14]          ; 02256DB8 f411d5e1
	add      r1, r1, #1               ; 02256DBC 011081e2
	strh     r1, [r5, #0x14]          ; 02256DC0 b411c5e1
.loc_02256DC4:
	add      r3, r3, #1               ; 02256DC4 013083e2
	cmp      r3, #0x19                ; 02256DC8 190053e3
	blt      .loc_02256D5C            ; 02256DCC e2ffffba
	add      ip, ip, #1               ; 02256DD0 01c08ce2
	cmp      ip, #0x12                ; 02256DD4 12005ce3
	blt      .loc_02256D3C            ; 02256DD8 d7ffffba
	mov      r7, #0                   ; 02256DDC 0070a0e3
	mov      r0, r6                   ; 02256DE0 0600a0e1
	mov      r1, r7                   ; 02256DE4 0710a0e1
	bl       Sub_020E2818             ; 02256DE8 8a2efaeb
	mov      r4, r0                   ; 02256DEC 0040a0e1
	mov      r0, r6                   ; 02256DF0 0600a0e1
	bl       Sub_020E27AC             ; 02256DF4 6c2efaeb
	ldr      r1, [r4]                 ; 02256DF8 001094e5
	mov      r6, r0                   ; 02256DFC 0060a0e1
	strh     r1, [r5, #0xe]           ; 02256E00 be10c5e1
	ldrsh    r0, [r5, #0xe]           ; 02256E04 fe00d5e1
	cmp      r0, #0                   ; 02256E08 000050e3
	ble      .loc_02256E48            ; 02256E0C 0d0000da
.loc_02256E10:
	add      r0, r4, r7, lsl #3       ; 02256E10 870184e0
	ldr      r1, [r6, #0x18]          ; 02256E14 181096e5
	ldr      r2, [r0, #0x20]          ; 02256E18 202090e5
	ldr      r3, [r0, #0x24]          ; 02256E1C 243090e5
	lsl      r1, r1, #0x10            ; 02256E20 0118a0e1
	mov      r0, r5                   ; 02256E24 0500a0e1
	asr      r1, r1, #0x10            ; 02256E28 4118a0e1
	add      r2, r2, #2               ; 02256E2C 022082e2
	add      r3, r3, #2               ; 02256E30 023083e2
	bl       Sub_02259000             ; 02256E34 710800eb
	ldrsh    r0, [r5, #0xe]           ; 02256E38 fe00d5e1
	add      r7, r7, #1               ; 02256E3C 017087e2
	cmp      r7, r0                   ; 02256E40 000057e1
	blt      .loc_02256E10            ; 02256E44 f1ffffba
.loc_02256E48:
	mov      r1, #0                   ; 02256E48 0010a0e3
	mov      r0, r5                   ; 02256E4C 0500a0e1
	mov      r2, r1                   ; 02256E50 0120a0e1
	bl       Sub_02259060             ; 02256E54 810800eb
	bl       Sub_02255A08             ; 02256E58 eafaffeb
	mov      r0, r5                   ; 02256E5C 0500a0e1
	bl       Sub_0225921C             ; 02256E60 ed0800eb
	mov      r0, r4                   ; 02256E64 0400a0e1
	bl       Sub_020E2834             ; 02256E68 712efaeb
	ldrsh    r0, [r5, #0xe]           ; 02256E6C fe00d5e1
	strh     r0, [r5, #0xc]           ; 02256E70 bc00c5e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02256E74 f087bde8


Sub_02256E78::
; Leaf function (calls nothing)
; arm at 0x02256E78, 0x7C bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02256E78 38402de9
	lsr      lr, r0, #0x1f            ; 02256E7C a0efa0e1
	rsb      ip, lr, r0, lsl #31      ; 02256E80 80cf6ee0
	lsl      r4, r0, #3               ; 02256E84 8041a0e1
	lsl      r5, r1, #3               ; 02256E88 8151a0e1
	adds     ip, lr, ip, ror #31      ; 02256E8C eccf9ee0
	beq      .loc_02256EBC            ; 02256E90 0900000a
	cmp      r0, #0                   ; 02256E94 000050e3
	blt      .loc_02256EAC            ; 02256E98 030000ba
	cmp      r0, #0x20                ; 02256E9C 200050e3
	bge      .loc_02256EAC            ; 02256EA0 010000aa
	cmp      r1, #0x18                ; 02256EA4 180051e3
	blo      .loc_02256EB4            ; 02256EA8 0100003a
.loc_02256EAC:
	mov      r0, #0                   ; 02256EAC 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02256EB0 3880bde8
.loc_02256EB4:
	sub      r5, r5, #4               ; 02256EB4 045045e2
	b        .loc_02256EDC            ; 02256EB8 070000ea
.loc_02256EBC:
	cmp      r0, #0                   ; 02256EBC 000050e3
	blt      .loc_02256ED4            ; 02256EC0 030000ba
	cmp      r0, #0x20                ; 02256EC4 200050e3
	bge      .loc_02256ED4            ; 02256EC8 010000aa
	cmp      r1, #0x17                ; 02256ECC 170051e3
	blo      .loc_02256EDC            ; 02256ED0 0100003a
.loc_02256ED4:
	mov      r0, #0                   ; 02256ED4 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02256ED8 3880bde8
.loc_02256EDC:
	add      r0, r4, #3               ; 02256EDC 030084e2
	str      r0, [r2]                 ; 02256EE0 000082e5
	add      r0, r5, #4               ; 02256EE4 040085e2
	str      r0, [r3]                 ; 02256EE8 000083e5
	mov      r0, #1                   ; 02256EEC 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02256EF0 3880bde8


Sub_02256EF4::
; Leaf function (calls nothing)
; arm at 0x02256EF4, 0x7C bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02256EF4 38402de9
	lsr      lr, r0, #0x1f            ; 02256EF8 a0efa0e1
	rsb      ip, lr, r0, lsl #31      ; 02256EFC 80cf6ee0
	lsl      r4, r0, #3               ; 02256F00 8041a0e1
	lsl      r5, r1, #3               ; 02256F04 8151a0e1
	adds     ip, lr, ip, ror #31      ; 02256F08 eccf9ee0
	beq      .loc_02256F38            ; 02256F0C 0900000a
	cmp      r0, #0                   ; 02256F10 000050e3
	blt      .loc_02256F28            ; 02256F14 030000ba
	cmp      r0, #0x17                ; 02256F18 170050e3
	bge      .loc_02256F28            ; 02256F1C 010000aa
	cmp      r1, #0x10                ; 02256F20 100051e3
	blo      .loc_02256F30            ; 02256F24 0100003a
.loc_02256F28:
	mov      r0, #0                   ; 02256F28 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02256F2C 3880bde8
.loc_02256F30:
	sub      r5, r5, #4               ; 02256F30 045045e2
	b        .loc_02256F58            ; 02256F34 070000ea
.loc_02256F38:
	cmp      r0, #0                   ; 02256F38 000050e3
	blt      .loc_02256F50            ; 02256F3C 030000ba
	cmp      r0, #0x17                ; 02256F40 170050e3
	bge      .loc_02256F50            ; 02256F44 010000aa
	cmp      r1, #0xf                 ; 02256F48 0f0051e3
	blo      .loc_02256F58            ; 02256F4C 0100003a
.loc_02256F50:
	mov      r0, #0                   ; 02256F50 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02256F54 3880bde8
.loc_02256F58:
	add      r0, r4, #3               ; 02256F58 030084e2
	str      r0, [r2]                 ; 02256F5C 000082e5
	add      r0, r5, #4               ; 02256F60 040085e2
	str      r0, [r3]                 ; 02256F64 000083e5
	mov      r0, #1                   ; 02256F68 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02256F6C 3880bde8


Sub_02256F70::
; General logic (not yet identified)
; arm at 0x02256F70, 0x3C bytes
; calls: Sub_02256E78
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02256F70 38402de9
	mov      r5, r2                   ; 02256F74 0250a0e1
	mov      r4, r3                   ; 02256F78 0340a0e1
	bl       Sub_02256E78             ; 02256F7C bdffffeb
	ldr      r1, [pc, #0x20]          ; 02256F80 20109fe5
	ldr      r3, [r5]                 ; 02256F84 003095e5
	ldr      r2, [r1, #0xc]           ; 02256F88 0c2091e5
	add      r2, r3, r2               ; 02256F8C 022083e0
	str      r2, [r5]                 ; 02256F90 002085e5
	ldr      r2, [r4]                 ; 02256F94 002094e5
	ldr      r1, [r1]                 ; 02256F98 001091e5
	add      r1, r2, r1               ; 02256F9C 011082e0
	str      r1, [r4]                 ; 02256FA0 001084e5
	pop      {r3, r4, r5, pc}         ; 02256FA4 3880bde8
	.word    0x02263E90          ; 02256FA8


Sub_02256FAC::
; Leaf function (calls nothing)
; arm at 0x02256FAC, 0xB0 bytes
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 02256FAC 08402de9
	mvn      lr, #0                   ; 02256FB0 00e0e0e3
	str      lr, [r2]                 ; 02256FB4 00e082e5
	ldr      ip, [pc, #0x98]          ; 02256FB8 98c09fe5
	str      lr, [r3]                 ; 02256FBC 00e083e5
	ldr      lr, [ip, #0xc]           ; 02256FC0 0ce09ce5
	ldr      ip, [ip]                 ; 02256FC4 00c09ce5
	sub      r0, r0, lr               ; 02256FC8 0e0040e0
	cmp      r0, #4                   ; 02256FCC 040050e3
	sub      ip, r1, ip               ; 02256FD0 0cc041e0
	blt      .loc_02256FE0            ; 02256FD4 010000ba
	cmp      r0, #0xdc                ; 02256FD8 dc0050e3
	ble      .loc_02256FE8            ; 02256FDC 010000da
.loc_02256FE0:
	mov      r0, #0                   ; 02256FE0 0000a0e3
	pop      {r3, pc}                 ; 02256FE4 0880bde8
.loc_02256FE8:
	sub      r1, r0, #4               ; 02256FE8 041040e2
	asr      r0, r1, #2               ; 02256FEC 4101a0e1
	add      r0, r1, r0, lsr #29      ; 02256FF0 a00e81e0
	asr      lr, r0, #3               ; 02256FF4 c0e1a0e1
	lsr      r1, lr, #0x1f            ; 02256FF8 ae1fa0e1
	rsb      r0, r1, lr, lsl #31      ; 02256FFC 8e0f61e0
	adds     r0, r1, r0, ror #31      ; 02257000 e00f91e0
	bne      .loc_02257030            ; 02257004 0900001a
	cmp      ip, #4                   ; 02257008 04005ce3
	blt      .loc_02257018            ; 0225700C 010000ba
	cmp      ip, #0x9c                ; 02257010 9c005ce3
	ble      .loc_02257020            ; 02257014 010000da
.loc_02257018:
	mov      r0, #0                   ; 02257018 0000a0e3
	pop      {r3, pc}                 ; 0225701C 0880bde8
.loc_02257020:
	sub      r1, ip, #4               ; 02257020 04104ce2
	asr      r0, r1, #2               ; 02257024 4101a0e1
	add      r0, r1, r0, lsr #29      ; 02257028 a00e81e0
	b        .loc_02257044            ; 0225702C 040000ea
.loc_02257030:
	cmp      ip, #0xa0                ; 02257030 a0005ce3
	movhs    r0, #0                   ; 02257034 0000a023
	pophs    {r3, pc}                 ; 02257038 0880bd28
	asr      r0, ip, #2               ; 0225703C 4c01a0e1
	add      r0, ip, r0, lsr #29      ; 02257040 a00e8ce0
.loc_02257044:
	asr      r0, r0, #3               ; 02257044 c001a0e1
	str      lr, [r2]                 ; 02257048 00e082e5
	str      r0, [r3]                 ; 0225704C 000083e5
	mov      r0, #1                   ; 02257050 0100a0e3
	pop      {r3, pc}                 ; 02257054 0880bde8
	.word    0x02263E90          ; 02257058


Sub_0225705C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225705C, 0x128 bytes
; calls: Sub_02256EF4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225705C f04f2de9
	sub      sp, sp, #0xc             ; 02257060 0cd04de2
	mov      r6, r0                   ; 02257064 0060a0e1
	mov      sl, r1                   ; 02257068 01a0a0e1
	str      r2, [sp]                 ; 0225706C 00208de5
	bl       Sub_02086D20             ; 02257070 2abff8eb
	mov      r4, r0                   ; 02257074 0040a0e1
	mov      r0, r6                   ; 02257078 0600a0e1
	bl       Sub_02086D48             ; 0225707C 31bff8eb
	mov      r5, r0                   ; 02257080 0050a0e1
	mov      r0, r6                   ; 02257084 0600a0e1
	bl       Sub_02086D74             ; 02257088 39bff8eb
	mov      r8, #0                   ; 0225708C 0080a0e3
	ldr      r2, [pc, #0xe8]          ; 02257090 e8209fe5
	mov      r0, sl                   ; 02257094 0a00a0e1
	mov      r1, r8                   ; 02257098 0810a0e1
	bl       MiCpuFill8               ; 0225709C b9c3f6eb
	mov      r7, r8                   ; 022570A0 0870a0e1
.loc_022570A4:
	mov      r0, #0x1b                ; 022570A4 1b00a0e3
	mul      r1, r7, r0               ; 022570A8 970001e0
	mov      r0, #0xa2                ; 022570AC a200a0e3
	mla      sb, r7, r0, sl           ; 022570B0 97a029e0
	add      fp, r1, #0x36            ; 022570B4 36b081e2
	mov      r6, #0                   ; 022570B8 0060a0e3
.loc_022570BC:
	mov      r0, r6                   ; 022570BC 0600a0e1
	mov      r1, r7                   ; 022570C0 0710a0e1
	add      r2, sp, #8               ; 022570C4 08208de2
	add      r3, sp, #4               ; 022570C8 04308de2
	bl       Sub_02256EF4             ; 022570CC 88ffffeb
	cmp      r0, #0                   ; 022570D0 000050e3
	beq      .loc_0225715C            ; 022570D4 2000000a
	ldr      r0, [sp, #4]             ; 022570D8 04009de5
	ldr      r3, [sp, #8]             ; 022570DC 08309de5
	add      r2, r0, #2               ; 022570E0 022080e2
	mul      r1, r2, r5               ; 022570E4 920501e0
	add      r2, r3, #2               ; 022570E8 022083e2
	add      r2, r4, r2               ; 022570EC 022084e0
	ldrb     ip, [r2, r1]             ; 022570F0 01c0d2e7
	cmp      ip, #0                   ; 022570F4 00005ce3
	addeq    ip, r0, #5               ; 022570F8 05c08002
	muleq    r0, ip, r5               ; 022570FC 9c050000
	ldrbeq   r2, [r2, r0]             ; 02257100 0020d207
	cmpeq    r2, #0                   ; 02257104 00005203
	addeq    r2, r3, #8               ; 02257108 08208302
	addeq    r2, r4, r2               ; 0225710C 02208400
	ldrbeq   r1, [r2, r1]             ; 02257110 0110d207
	cmpeq    r1, #0                   ; 02257114 00005103
	ldrbeq   r0, [r2, r0]             ; 02257118 0000d207
	cmpeq    r0, #0                   ; 0225711C 00005003
	beq      .loc_0225715C            ; 02257120 0d00000a
	add      r0, r6, #2               ; 02257124 020086e2
	add      r1, r0, fp               ; 02257128 0b1080e0
	mov      r0, #6                   ; 0225712C 0600a0e3
	mla      r0, r1, r0, sl           ; 02257130 91a020e0
	mov      r1, #6                   ; 02257134 0610a0e3
	ldrh     r2, [r0, #4]             ; 02257138 b420d0e1
	mla      r1, r6, r1, sb           ; 0225713C 969121e0
	bic      r2, r2, #1               ; 02257140 0120c2e3
	orr      r2, r2, #1               ; 02257144 012082e3
	strh     r2, [r0, #4]             ; 02257148 b420c0e1
	ldr      r0, [sp]                 ; 0225714C 00009de5
	add      r1, r1, #0x100           ; 02257150 011c81e2
	strh     r0, [r1, #0x52]          ; 02257154 b205c1e1
	add      r8, r8, #1               ; 02257158 018088e2
.loc_0225715C:
	add      r6, r6, #1               ; 0225715C 016086e2
	cmp      r6, #0x17                ; 02257160 170056e3
	blt      .loc_022570BC            ; 02257164 d4ffffba
	add      r7, r7, #1               ; 02257168 017087e2
	cmp      r7, #0x10                ; 0225716C 100057e3
	blt      .loc_022570A4            ; 02257170 cbffffba
	mov      r0, r8                   ; 02257174 0800a0e1
	add      sp, sp, #0xc             ; 02257178 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225717C f08fbde8
	.word    0x00000CA8          ; 02257180


Sub_02257184::
; Uses multiply instructions
; Contains a loop
; arm at 0x02257184, 0xCC bytes
; calls: Sub_02256EF4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02257184 f84f2de9
	sub      sp, sp, #8               ; 02257188 08d04de2
	mov      r4, r0                   ; 0225718C 0040a0e1
	bl       Sub_02086D20             ; 02257190 e2bef8eb
	mov      r6, r0                   ; 02257194 0060a0e1
	mov      r0, r4                   ; 02257198 0400a0e1
	bl       Sub_02086D48             ; 0225719C e9bef8eb
	mov      r7, r0                   ; 022571A0 0070a0e1
	mov      r0, r4                   ; 022571A4 0400a0e1
	bl       Sub_02086D74             ; 022571A8 f1bef8eb
	mov      sl, #0                   ; 022571AC 00a0a0e3
	mov      sb, sl                   ; 022571B0 0a90a0e1
	add      r5, sp, #4               ; 022571B4 04508de2
	add      r4, sp, #0               ; 022571B8 00408de2
	mov      fp, sl                   ; 022571BC 0ab0a0e1
.loc_022571C0:
	mov      r8, fp                   ; 022571C0 0b80a0e1
.loc_022571C4:
	mov      r0, r8                   ; 022571C4 0800a0e1
	mov      r1, sb                   ; 022571C8 0910a0e1
	mov      r2, r5                   ; 022571CC 0520a0e1
	mov      r3, r4                   ; 022571D0 0430a0e1
	bl       Sub_02256EF4             ; 022571D4 46ffffeb
	cmp      r0, #0                   ; 022571D8 000050e3
	beq      .loc_0225722C            ; 022571DC 1200000a
	ldr      r0, [sp]                 ; 022571E0 00009de5
	ldr      r3, [sp, #4]             ; 022571E4 04309de5
	add      r2, r0, #2               ; 022571E8 022080e2
	mul      r1, r2, r7               ; 022571EC 920701e0
	add      r2, r3, #2               ; 022571F0 022083e2
	add      r2, r6, r2               ; 022571F4 022086e0
	ldrb     ip, [r2, r1]             ; 022571F8 01c0d2e7
	cmp      ip, #0                   ; 022571FC 00005ce3
	addeq    ip, r0, #5               ; 02257200 05c08002
	muleq    r0, ip, r7               ; 02257204 9c070000
	ldrbeq   r2, [r2, r0]             ; 02257208 0020d207
	cmpeq    r2, #0                   ; 0225720C 00005203
	addeq    r2, r3, #8               ; 02257210 08208302
	addeq    r2, r6, r2               ; 02257214 02208600
	ldrbeq   r1, [r2, r1]             ; 02257218 0110d207
	cmpeq    r1, #0                   ; 0225721C 00005103
	ldrbeq   r0, [r2, r0]             ; 02257220 0000d207
	cmpeq    r0, #0                   ; 02257224 00005003
	addne    sl, sl, #1               ; 02257228 01a08a12
.loc_0225722C:
	add      r8, r8, #1               ; 0225722C 018088e2
	cmp      r8, #0x17                ; 02257230 170058e3
	blt      .loc_022571C4            ; 02257234 e2ffffba
	add      sb, sb, #1               ; 02257238 019089e2
	cmp      sb, #0x10                ; 0225723C 100059e3
	blt      .loc_022571C0            ; 02257240 deffffba
	mov      r0, sl                   ; 02257244 0a00a0e1
	add      sp, sp, #8               ; 02257248 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225724C f88fbde8


Sub_02257250::
; General logic (not yet identified)
; arm at 0x02257250, 0x90 bytes
; calls: Sub_02255A08
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02257250 08402de9
	mov      r0, #9                   ; 02257254 0900a0e3
	bl       SoundMark                ; 02257258 0ad3f8eb
	mov      r0, #0x18                ; 0225725C 1800a0e3
	bl       SoundMark                ; 02257260 08d3f8eb
	mov      r0, #0x26                ; 02257264 2600a0e3
	bl       SoundMark                ; 02257268 06d3f8eb
	mov      r0, #0xd0                ; 0225726C d000a0e3
	bl       SoundMark                ; 02257270 04d3f8eb
	mov      r0, #0xd1                ; 02257274 d100a0e3
	bl       SoundMark                ; 02257278 02d3f8eb
	mov      r0, #0xd8                ; 0225727C d800a0e3
	bl       SoundMark                ; 02257280 00d3f8eb
	mov      r0, #0xda                ; 02257284 da00a0e3
	bl       SoundMark                ; 02257288 fed2f8eb
	mov      r0, #0xdb                ; 0225728C db00a0e3
	bl       SoundMark                ; 02257290 fcd2f8eb
	mov      r0, #0xdd                ; 02257294 dd00a0e3
	bl       SoundMark                ; 02257298 fad2f8eb
	mov      r0, #0xde                ; 0225729C de00a0e3
	bl       SoundMark                ; 022572A0 f8d2f8eb
	mov      r0, #0xe1                ; 022572A4 e100a0e3
	bl       SoundMark                ; 022572A8 f6d2f8eb
	mov      r0, #0xf1                ; 022572AC f100a0e3
	bl       SoundMark                ; 022572B0 f4d2f8eb
	mov      r0, #0xf4                ; 022572B4 f400a0e3
	bl       SoundMark                ; 022572B8 f2d2f8eb
	mov      r0, #0xf5                ; 022572BC f500a0e3
	bl       SoundMark                ; 022572C0 f0d2f8eb
	mov      r0, #0xe2                ; 022572C4 e200a0e3
	bl       SoundMark                ; 022572C8 eed2f8eb
	mov      r0, #0xe4                ; 022572CC e400a0e3
	bl       SoundMark                ; 022572D0 ecd2f8eb
	bl       SoundLoadMarked          ; 022572D4 f6d2f8eb
	bl       Sub_02255A08             ; 022572D8 caf9ffeb
	pop      {r3, pc}                 ; 022572DC 0880bde8


Sub_022572E0::
; Leaf function (calls nothing)
; arm at 0x022572E0, 0x70 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 022572E0 f0402de9
	sub      sp, sp, #0xc             ; 022572E4 0cd04de2
	mov      r7, #0x62                ; 022572E8 6270a0e3
	mov      r0, r7                   ; 022572EC 0700a0e1
	bl       ImageLoad                ; 022572F0 8cc3f8eb
	mov      r6, #0x63                ; 022572F4 6360a0e3
	mov      r0, r6                   ; 022572F8 0600a0e1
	bl       ImageLoad                ; 022572FC 89c3f8eb
	mov      r5, #0                   ; 02257300 0050a0e3
	str      r5, [sp]                 ; 02257304 00508de5
	mov      r4, #1                   ; 02257308 0140a0e3
	str      r5, [sp, #4]             ; 0225730C 04508de5
	mov      r0, r5                   ; 02257310 0500a0e1
	mov      r2, r7                   ; 02257314 0720a0e1
	mov      r3, r4                   ; 02257318 0430a0e1
	mov      r1, #3                   ; 0225731C 0310a0e3
	str      r5, [sp, #8]             ; 02257320 08508de5
	bl       Sub_02087A48             ; 02257324 c7c1f8eb
	mov      r0, #2                   ; 02257328 0200a0e3
	stm      sp, {r0, r5}             ; 0225732C 21008de8
	mov      r2, r6                   ; 02257330 0620a0e1
	mov      r0, r5                   ; 02257334 0500a0e1
	mov      r1, r4                   ; 02257338 0410a0e1
	mov      r3, r4                   ; 0225733C 0430a0e1
	str      r5, [sp, #8]             ; 02257340 08508de5
	bl       Sub_02087A48             ; 02257344 bfc1f8eb
	add      sp, sp, #0xc             ; 02257348 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0225734C f080bde8


Sub_02257350::
; General logic (not yet identified)
; arm at 0x02257350, 0xB4 bytes
; calls: Memcpy_02253B68, Sub_02253A40, Sub_0225E93C, Sub_0225F2E4, Sub_02256A34, Sub_0225EAF0, Sub_0225F194, Sub_0225E91C ...
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02257350 08402de9
	ldr      r1, [r0, #0x40]          ; 02257354 401090e5
	mvn      r2, #0                   ; 02257358 0020e0e3
	cmp      r1, #4                   ; 0225735C 040051e3
	addls    pc, pc, r1, lsl #2       ; 02257360 01f18f90
	b        .loc_022573F4            ; 02257364 220000ea
.loc_02257368:
	b        .loc_0225737C            ; 02257368 030000ea
.loc_0225736C:
	b        .loc_022573B4            ; 0225736C 100000ea
.loc_02257370:
	b        .loc_022573C4            ; 02257370 130000ea
.loc_02257374:
	b        .loc_022573E0            ; 02257374 190000ea
.loc_02257378:
	b        .loc_022573CC            ; 02257378 130000ea
.loc_0225737C:
	bl       Memcpy_02253B68          ; 0225737C f9f1ffeb
	mov      r0, #0                   ; 02257380 0000a0e3
	mov      r1, r0                   ; 02257384 0010a0e1
	bl       Sub_02253A40             ; 02257388 acf1ffeb
	mov      r0, #1                   ; 0225738C 0100a0e3
	mov      r1, r0                   ; 02257390 0010a0e1
	bl       Sub_02253A40             ; 02257394 a9f1ffeb
	mov      r0, #2                   ; 02257398 0200a0e3
	mov      r1, r0                   ; 0225739C 0010a0e1
	bl       Sub_02253A40             ; 022573A0 a6f1ffeb
	bl       Sub_0225E93C             ; 022573A4 641d00eb
	bl       Sub_0225F2E4             ; 022573A8 cd1f00eb
	mov      r2, #0xc8                ; 022573AC c820a0e3
	b        .loc_022573F4            ; 022573B0 0f0000ea
.loc_022573B4:
	ldr      r0, [r0, #0x2c]          ; 022573B4 2c0090e5
	bl       Sub_02256A34             ; 022573B8 9dfdffeb
	mov      r2, #0x4b0               ; 022573BC 4b2ea0e3
	b        .loc_022573F4            ; 022573C0 0b0000ea
.loc_022573C4:
	ldr      r2, [pc, #0x30]          ; 022573C4 30209fe5
	b        .loc_022573F4            ; 022573C8 090000ea
.loc_022573CC:
	bl       Sub_0225EAF0             ; 022573CC c71d00eb
	cmp      r0, #0                   ; 022573D0 000050e3
	ldrgt    r2, [pc, #0x20]          ; 022573D4 20209fc5
	bgt      .loc_022573F4            ; 022573D8 050000ca
	b        .loc_022573E0            ; 022573DC ffffffea
.loc_022573E0:
	bl       Sub_0225F194             ; 022573E0 6b1f00eb
	bl       Sub_0225E91C             ; 022573E4 4c1d00eb
	bl       Sub_022537F8             ; 022573E8 02f1ffeb
	bl       Sub_02254B8C             ; 022573EC e6f5ffeb
	ldr      r2, [pc, #8]             ; 022573F0 08209fe5
.loc_022573F4:
	mov      r0, r2                   ; 022573F4 0200a0e1
	pop      {r3, pc}                 ; 022573F8 0880bde8
	.word    0x00000708          ; 022573FC
	.word    0x00002710          ; 02257400


Sub_02257404::
; General logic (not yet identified)
; arm at 0x02257404, 0x7C bytes
; calls: Sub_0225EAF0, Sub_0225E900
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02257404 10402de9
	mov      r4, r0                   ; 02257408 0040a0e1
	bl       Sub_0225EAF0             ; 0225740C b71d00eb
	cmp      r0, #0                   ; 02257410 000050e3
	moveq    r0, #3                   ; 02257414 0300a003
	popeq    {r4, pc}                 ; 02257418 1080bd08
	bl       Sub_0225E900             ; 0225741C 371d00eb
	tst      r0, #0x10                ; 02257420 100010e3
	movne    r0, #4                   ; 02257424 0400a013
	popne    {r4, pc}                 ; 02257428 1080bd18
	ldr      r0, [r4, #0x58]          ; 0225742C 580094e5
	ldrsh    r0, [r0, #0xe]           ; 02257430 fe00d0e1
	cmp      r0, #1                   ; 02257434 010050e3
	ldrlt    r0, [r4, #0x5c]          ; 02257438 5c0094b5
	ldrshlt  r0, [r0, #0xe]           ; 0225743C fe00d0b1
	cmplt    r0, #1                   ; 02257440 010050b3
	ldrlt    r0, [r4, #0x54]          ; 02257444 540094b5
	ldrshlt  r0, [r0, #0xe]           ; 02257448 fe00d0b1
	cmplt    r0, #1                   ; 0225744C 010050b3
	ldrlt    r0, [pc, #0x24]          ; 02257450 24009fb5
	ldrlt    r0, [r0, #8]             ; 02257454 080090b5
	cmplt    r0, #1                   ; 02257458 010050b3
	movlt    r0, #2                   ; 0225745C 0200a0b3
	poplt    {r4, pc}                 ; 02257460 1080bdb8
	ldr      r0, [r4, #0x54]          ; 02257464 540094e5
	ldrsh    r0, [r0, #0xe]           ; 02257468 fe00d0e1
	cmp      r0, #1                   ; 0225746C 010050e3
	movlt    r0, #1                   ; 02257470 0100a0b3
	movge    r0, #0                   ; 02257474 0000a0a3
	pop      {r4, pc}                 ; 02257478 1080bde8
	.word    0x02263E90          ; 0225747C


Sub_02257480::
; Leaf function (calls nothing)
; arm at 0x02257480, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02257480 10009fe5
	ldr      r0, [r0, #4]             ; 02257484 040090e5
	cmp      r0, #0                   ; 02257488 000050e3
	moveq    r0, #1                   ; 0225748C 0100a003
	movne    r0, #0                   ; 02257490 0000a013
	bx       lr                       ; 02257494 1eff2fe1
	.word    0x02263E90          ; 02257498


Sub_0225749C::
; General logic (not yet identified)
; arm at 0x0225749C, 0x84 bytes
; calls: Sub_02254E5C, Sub_022596D0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225749C 10402de9
	bl       TaskGetCurrent           ; 022574A0 2687f8eb
	mov      r4, r0                   ; 022574A4 0040a0e1
	mov      r0, #0x7f                ; 022574A8 7f00a0e3
	bl       MusicSetVolume           ; 022574AC e1d3f8eb
	mov      r0, #0x62                ; 022574B0 6200a0e3
	bl       ImageFree                ; 022574B4 23c3f8eb
	mov      r0, #0x63                ; 022574B8 6300a0e3
	bl       ImageFree                ; 022574BC 21c3f8eb
	ldr      r0, [r4, #0x30]          ; 022574C0 300094e5
	bl       Sub_02254E5C             ; 022574C4 64f6ffeb
	ldr      r0, [r4, #0x2c]          ; 022574C8 2c0094e5
	bl       Sub_022596D0             ; 022574CC 7f0800eb
	bl       Sub_020E2754             ; 022574D0 9f2cfaeb
	ldr      r4, [r4, #0x64]          ; 022574D4 644094e5
	cmp      r4, #0                   ; 022574D8 000054e3
	beq      .loc_022574E4            ; 022574DC 0000000a
	bl       AllocCountDec            ; 022574E0 128bf8eb
.loc_022574E4:
	ldr      r0, [pc, #0x2c]          ; 022574E4 2c009fe5
	mov      r1, r4                   ; 022574E8 0410a0e1
	ldr      r0, [r0]                 ; 022574EC 000090e5
	bl       HeapFree                 ; 022574F0 8144f7eb
	bl       Display_02083B54         ; 022574F4 96b1f8eb
	bl       SoundFreeLoaded          ; 022574F8 84d2f8eb
	bl       Sub_0208C178             ; 022574FC 1dd3f8eb
	mov      r0, #3                   ; 02257500 0300a0e3
	bl       Gx3d_02079980            ; 02257504 1d89f8eb
	ldr      r0, [pc, #0xc]           ; 02257508 0c009fe5
	mov      r1, #0                   ; 0225750C 0010a0e3
	str      r1, [r0, #4]             ; 02257510 041080e5
	pop      {r4, pc}                 ; 02257514 1080bde8
	.word    0x02173614          ; 02257518
	.word    0x02263E90          ; 0225751C


Sub_02257520::
; General logic (not yet identified)
; arm at 0x02257520, 0x2C bytes
; calls: UiMgrGet
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02257520 08402de9
	bl       UiMgrGet                 ; 02257524 ccfcffeb
	cmp      r0, #0                   ; 02257528 000050e3
	beq      .loc_0225753C            ; 0225752C 0200000a
	ldr      r0, [r0, #0x1c]          ; 02257530 1c0090e5
	tst      r0, #2                   ; 02257534 020010e3
	bne      .loc_02257544            ; 02257538 0100001a
.loc_0225753C:
	mov      r0, #1                   ; 0225753C 0100a0e3
	pop      {r3, pc}                 ; 02257540 0880bde8
.loc_02257544:
	mov      r0, #0                   ; 02257544 0000a0e3
	pop      {r3, pc}                 ; 02257548 0880bde8


Sub_0225754C::
; Leaf function (calls nothing)
; arm at 0x0225754C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225754C 14009fe5
	ldr      r1, [r0, #4]             ; 02257550 041090e5
	cmp      r1, #0                   ; 02257554 000051e3
	ldrne    r0, [r1, #0x1c]          ; 02257558 1c009115
	orrne    r0, r0, #0x40            ; 0225755C 40008013
	strne    r0, [r1, #0x1c]          ; 02257560 1c008115
	bx       lr                       ; 02257564 1eff2fe1
	.word    0x02263E90          ; 02257568


Sub_0225756C::
; Leaf function (calls nothing)
; arm at 0x0225756C, 0x3C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x30]          ; 0225756C 30009fe5
	ldr      r2, [r0, #4]             ; 02257570 042090e5
	cmp      r2, #0                   ; 02257574 000052e3
	bxeq     lr                       ; 02257578 1eff2f01
	mov      r1, #0x190               ; 0225757C 191ea0e3
	str      r1, [r2, #0x24]          ; 02257580 241082e5
	ldr      r1, [r0, #4]             ; 02257584 041090e5
	mov      r2, #0                   ; 02257588 0020a0e3
	str      r2, [r1, #0x44]          ; 0225758C 442081e5
	ldr      r1, [r0, #4]             ; 02257590 041090e5
	ldr      r0, [r1, #0x1c]          ; 02257594 1c0091e5
	orr      r0, r0, #2               ; 02257598 020080e3
	str      r0, [r1, #0x1c]          ; 0225759C 1c0081e5
	bx       lr                       ; 022575A0 1eff2fe1
	.word    0x02263E90          ; 022575A4


Sub_022575A8::
; General logic (not yet identified)
; arm at 0x022575A8, 0x30 bytes
; calls: UiMgrGet
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022575A8 08402de9
	bl       UiMgrGet                 ; 022575AC aafcffeb
	cmp      r0, #0                   ; 022575B0 000050e3
	popeq    {r3, pc}                 ; 022575B4 0880bd08
	mov      r1, #0x320               ; 022575B8 321ea0e3
	str      r1, [r0, #0x24]          ; 022575BC 241080e5
	ldr      r2, [r0, #0x1c]          ; 022575C0 1c2090e5
	mov      r1, #0                   ; 022575C4 0010a0e3
	orr      r2, r2, #2               ; 022575C8 022082e3
	str      r2, [r0, #0x1c]          ; 022575CC 1c2080e5
	str      r1, [r0, #0x44]          ; 022575D0 441080e5
	pop      {r3, pc}                 ; 022575D4 0880bde8


Sub_022575D8::
; Contains a loop
; arm at 0x022575D8, 0x150 bytes
; calls: Sub_02257D1C, UiFindEntryByMask, Sub_02257A04, Sub_022577E0, Sub_02258BB8, Sub_02257EAC, Memcpy_0225981C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022575D8 f0412de9
	mov      r6, r0                   ; 022575DC 0060a0e1
	ldr      r0, [r6, #0x44]          ; 022575E0 440096e5
	mov      r5, #0                   ; 022575E4 0050a0e3
	cmp      r0, #0                   ; 022575E8 000050e3
	beq      .loc_02257604            ; 022575EC 0400000a
	cmp      r0, #0xc8                ; 022575F0 c80050e3
	beq      .loc_02257620            ; 022575F4 0900000a
	cmp      r0, #0xc9                ; 022575F8 c90050e3
	beq      .loc_022576D4            ; 022575FC 3400000a
	b        .loc_0225771C            ; 02257600 450000ea
.loc_02257604:
	ldr      r0, [r6, #0x2c]          ; 02257604 2c0096e5
	ldr      r1, [r6, #0x1c]          ; 02257608 1c1096e5
	bl       Sub_02257D1C             ; 0225760C c20100eb
	mov      r0, #0xc8                ; 02257610 c800a0e3
	str      r5, [r6, #0x48]          ; 02257614 485086e5
	str      r5, [r6, #0x4c]          ; 02257618 4c5086e5
	b        .loc_02257718            ; 0225761C 3d0000ea
.loc_02257620:
	; ptr 0x02262534
	ldr      r4, [pc, #0xfc]          ; 02257620 fc409fe5
	mov      r7, r5                   ; 02257624 0570a0e1
.loc_02257628:
	ldr      r1, [r6, #0x48]          ; 02257628 481096e5
	ldr      r0, [r6, #0x2c]          ; 0225762C 2c0096e5
	ldr      r1, [r4, r1, lsl #2]     ; 02257630 011194e7
	bl       UiFindEntryByMask        ; 02257634 7bfcffeb
	mov      r8, r0                   ; 02257638 0080a0e1
	ldr      r0, [r6, #0x2c]          ; 0225763C 2c0096e5
	ldr      r2, [r6, #0x1c]          ; 02257640 1c2096e5
	mov      r1, r8                   ; 02257644 0810a0e1
	bl       Sub_02257A04             ; 02257648 ed0000eb
	cmp      r0, #0                   ; 0225764C 000050e3
	beq      .loc_02257694            ; 02257650 0f00000a
	ldr      r0, [r8]                 ; 02257654 000098e5
	tst      r0, #0x1c                ; 02257658 1c0010e3
	beq      .loc_02257670            ; 0225765C 0300000a
	ldr      r1, [r6, #0x30]          ; 02257660 301096e5
	mov      r0, r8                   ; 02257664 0800a0e1
	bl       Sub_022577E0             ; 02257668 5c0000eb
	b        .loc_02257684            ; 0225766C 040000ea
.loc_02257670:
	tst      r0, #0x80                ; 02257670 800010e3
	beq      .loc_02257684            ; 02257674 0200000a
	ldr      r1, [r6, #0x30]          ; 02257678 301096e5
	mov      r0, r8                   ; 0225767C 0800a0e1
	bl       Sub_02258BB8             ; 02257680 4c0500eb
.loc_02257684:
	ldr      r0, [r6, #0x44]          ; 02257684 440096e5
	add      r0, r0, #1               ; 02257688 010080e2
	str      r0, [r6, #0x44]          ; 0225768C 440086e5
	b        .loc_022576C4            ; 02257690 0b0000ea
.loc_02257694:
	ldr      r0, [r6, #0x4c]          ; 02257694 4c0096e5
	add      r0, r0, #1               ; 02257698 010080e2
	cmp      r0, #4                   ; 0225769C 040050e3
	str      r0, [r6, #0x4c]          ; 022576A0 4c0086e5
	movge    r5, #1                   ; 022576A4 0150a0a3
	bge      .loc_022576C4            ; 022576A8 050000aa
	ldr      r0, [r6, #0x48]          ; 022576AC 480096e5
	add      r0, r0, #1               ; 022576B0 010080e2
	str      r0, [r6, #0x48]          ; 022576B4 480086e5
	cmp      r0, #4                   ; 022576B8 040050e3
	strge    r7, [r6, #0x48]          ; 022576BC 487086a5
	b        .loc_02257628            ; 022576C0 d8ffffea
.loc_022576C4:
	ldr      r0, [r6, #0x1c]          ; 022576C4 1c0096e5
	bic      r0, r0, #0x40            ; 022576C8 4000c0e3
	str      r0, [r6, #0x1c]          ; 022576CC 1c0086e5
	b        .loc_0225771C            ; 022576D0 110000ea
.loc_022576D4:
	ldr      r2, [r6, #0x48]          ; 022576D4 482096e5
	; ptr 0x02262534
	ldr      r1, [pc, #0x44]          ; 022576D8 44109fe5
	ldr      r0, [r6, #0x2c]          ; 022576DC 2c0096e5
	ldr      r1, [r1, r2, lsl #2]     ; 022576E0 021191e7
	bl       UiFindEntryByMask        ; 022576E4 4ffcffeb
	mov      r4, r0                   ; 022576E8 0040a0e1
	bl       Sub_02257EAC             ; 022576EC ee0100eb
	ldr      r0, [r4, #8]             ; 022576F0 080094e5
	ldr      r1, [r4, #0x1c]          ; 022576F4 1c1094e5
	bl       Memcpy_0225981C          ; 022576F8 470800eb
	ldr      r0, [r6, #0x48]          ; 022576FC 480096e5
	str      r5, [r6, #0x4c]          ; 02257700 4c5086e5
	add      r0, r0, #1               ; 02257704 010080e2
	str      r0, [r6, #0x48]          ; 02257708 480086e5
	cmp      r0, #4                   ; 0225770C 040050e3
	strge    r5, [r6, #0x48]          ; 02257710 485086a5
	mov      r0, #0xc8                ; 02257714 c800a0e3
.loc_02257718:
	str      r0, [r6, #0x44]          ; 02257718 440086e5
.loc_0225771C:
	mov      r0, r5                   ; 0225771C 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02257720 f081bde8
	.word    0x02262534          ; 02257724


Sub_02257728::
; General logic (not yet identified)
; arm at 0x02257728, 0xB8 bytes
; calls: UiFindEntryByMask, Sub_022577E0, Sub_02258BB8, Sub_02257EAC, Memcpy_0225981C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02257728 70402de9
	mov      r5, r0                   ; 0225772C 0050a0e1
	ldr      r0, [r5, #0x44]          ; 02257730 440095e5
	mov      r4, #0                   ; 02257734 0040a0e3
	cmp      r0, #0                   ; 02257738 000050e3
	beq      .loc_0225774C            ; 0225773C 0200000a
	cmp      r0, #0xc8                ; 02257740 c80050e3
	beq      .loc_0225775C            ; 02257744 0400000a
	b        .loc_022577D4            ; 02257748 210000ea
.loc_0225774C:
	mov      r0, #0xc8                ; 0225774C c800a0e3
	str      r4, [r5, #0x48]          ; 02257750 484085e5
	str      r4, [r5, #0x4c]          ; 02257754 4c4085e5
	str      r0, [r5, #0x44]          ; 02257758 440085e5
.loc_0225775C:
	ldr      r2, [r5, #0x48]          ; 0225775C 482095e5
	; ptr 0x02262534
	ldr      r1, [pc, #0x74]          ; 02257760 74109fe5
	ldr      r0, [r5, #0x2c]          ; 02257764 2c0095e5
	ldr      r1, [r1, r2, lsl #2]     ; 02257768 021191e7
	bl       UiFindEntryByMask        ; 0225776C 2dfcffeb
	movs     r6, r0                   ; 02257770 0060b0e1
	beq      .loc_022577B4            ; 02257774 0e00000a
	ldr      r1, [r6]                 ; 02257778 001096e5
	tst      r1, #0x1c                ; 0225777C 1c0011e3
	beq      .loc_02257790            ; 02257780 0200000a
	ldr      r1, [r5, #0x30]          ; 02257784 301095e5
	bl       Sub_022577E0             ; 02257788 140000eb
	b        .loc_022577A0            ; 0225778C 030000ea
.loc_02257790:
	tst      r1, #0x80                ; 02257790 800011e3
	beq      .loc_022577A0            ; 02257794 0100000a
	ldr      r1, [r5, #0x30]          ; 02257798 301095e5
	bl       Sub_02258BB8             ; 0225779C 050500eb
.loc_022577A0:
	mov      r0, r6                   ; 022577A0 0600a0e1
	bl       Sub_02257EAC             ; 022577A4 c00100eb
	ldr      r0, [r6, #8]             ; 022577A8 080096e5
	ldr      r1, [r6, #0x1c]          ; 022577AC 1c1096e5
	bl       Memcpy_0225981C          ; 022577B0 190800eb
.loc_022577B4:
	ldr      r1, [r5, #0x48]          ; 022577B4 481095e5
	ldr      r0, [r5, #0x4c]          ; 022577B8 4c0095e5
	add      r1, r1, #1               ; 022577BC 011081e2
	add      r0, r0, #1               ; 022577C0 010080e2
	cmp      r0, #4                   ; 022577C4 040050e3
	str      r1, [r5, #0x48]          ; 022577C8 481085e5
	str      r0, [r5, #0x4c]          ; 022577CC 4c0085e5
	moveq    r4, #1                   ; 022577D0 0140a003
.loc_022577D4:
	mov      r0, r4                   ; 022577D4 0400a0e1
	pop      {r4, r5, r6, pc}         ; 022577D8 7080bde8
	.word    0x02262534          ; 022577DC


Sub_022577E0::
; Uses multiply instructions
; Contains a loop
; arm at 0x022577E0, 0x224 bytes
; calls: Sub_02256F70, Sub_02254FF0, Sub_022559BC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022577E0 f04f2de9
	sub      sp, sp, #0x24            ; 022577E4 24d04de2
	mov      sl, r0                   ; 022577E8 00a0a0e1
	ldr      r0, [sl]                 ; 022577EC 00009ae5
	str      r1, [sp, #0xc]           ; 022577F0 0c108de5
	tst      r0, #0x200               ; 022577F4 020c10e3
	addne    sp, sp, #0x24            ; 022577F8 24d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022577FC f08fbd18
	tst      r0, #0x1c                ; 02257800 1c0010e3
	addeq    sp, sp, #0x24            ; 02257804 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257808 f08fbd08
	ldr      r6, [sl, #0x30]          ; 0225780C 30609ae5
	ldr      r0, [sl, #0x38]          ; 02257810 38009ae5
	ldr      r7, [sl, #0x24]          ; 02257814 24709ae5
	cmp      r6, r0                   ; 02257818 000056e1
	ldr      r8, [sl, #0x20]          ; 0225781C 20809ae5
	addge    sp, sp, #0x24            ; 02257820 24d08da2
	popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257824 f08fbda8
.loc_02257828:
	ldr      r5, [sl, #0x2c]          ; 02257828 2c509ae5
	ldr      r0, [sl, #0x34]          ; 0225782C 34009ae5
	cmp      r5, r0                   ; 02257830 000055e1
	bge      .loc_022579E4            ; 02257834 6a0000aa
	mov      r0, #0x1b                ; 02257838 1b00a0e3
	mul      r0, r6, r0               ; 0225783C 960000e0
	str      r0, [sp, #0x14]          ; 02257840 14008de5
	mvn      r0, #0                   ; 02257844 0000e0e3
	str      r0, [sp, #0x18]          ; 02257848 18008de5
	mov      fp, #0x1b                ; 0225784C 1bb0a0e3
	mov      r4, #6                   ; 02257850 0640a0e3
.loc_02257854:
	ldr      r0, [sp, #0x14]          ; 02257854 14009de5
	add      r2, r5, r0               ; 02257858 002085e0
	mov      r0, #6                   ; 0225785C 0600a0e3
	mul      r1, r2, r0               ; 02257860 920001e0
	add      r0, r7, r1               ; 02257864 010087e0
	str      r0, [sp, #0x10]          ; 02257868 10008de5
	ldrh     r0, [r0, #4]             ; 0225786C b400d0e1
	lsl      r0, r0, #0x1a            ; 02257870 000da0e1
	lsrs     r0, r0, #0x1f            ; 02257874 a00fb0e1
	beq      .loc_022579D4            ; 02257878 5500000a
	ldr      r0, [sp, #0x10]          ; 0225787C 10009de5
	add      sb, r8, r1               ; 02257880 019088e0
	ldrsh    r2, [sb, #2]             ; 02257884 f220d9e1
	ldrsh    r0, [r0, #2]             ; 02257888 f200d0e1
	ldrsh    r1, [sl, #0x16]          ; 0225788C f611dae1
	sub      r0, r2, r0               ; 02257890 000042e0
	lsl      r0, r0, #0x10            ; 02257894 0008a0e1
	cmp      r1, r0, asr #16          ; 02257898 400851e1
	asr      r0, r0, #0x10            ; 0225789C 4008a0e1
	movle    r0, r1                   ; 022578A0 0100a0d1
	ble      .loc_022578B0            ; 022578A4 010000da
	cmp      r0, #0                   ; 022578A8 000050e3
	movle    r0, #0                   ; 022578AC 0000a0d3
.loc_022578B0:
	strh     r0, [sb, #2]             ; 022578B0 b200c9e1
	cmp      r0, #1                   ; 022578B4 010050e3
	bge      .loc_022579D4            ; 022578B8 450000aa
	ldrh     r0, [sb, #4]             ; 022578BC b400d9e1
	lsl      r0, r0, #0x1b            ; 022578C0 800da0e1
	lsrs     r0, r0, #0x1f            ; 022578C4 a00fb0e1
	bne      .loc_022579D4            ; 022578C8 4100001a
	mov      r0, r5                   ; 022578CC 0500a0e1
	mov      r1, r6                   ; 022578D0 0610a0e1
	add      r2, sp, #0x20            ; 022578D4 20208de2
	add      r3, sp, #0x1c            ; 022578D8 1c308de2
	bl       Sub_02256F70             ; 022578DC a3fdffeb
	mov      r0, #2                   ; 022578E0 0200a0e3
	bl       RandRange                ; 022578E4 4286f8eb
	str      r0, [sp]                 ; 022578E8 00008de5
	ldr      r0, [sp, #0x18]          ; 022578EC 18009de5
	mov      r3, #8                   ; 022578F0 0830a0e3
	str      r0, [sp, #4]             ; 022578F4 04008de5
	mov      r0, #0                   ; 022578F8 0000a0e3
	str      r0, [sp, #8]             ; 022578FC 08008de5
	ldr      r1, [sp, #0x20]          ; 02257900 20109de5
	ldr      r2, [sp, #0x1c]          ; 02257904 1c209de5
	ldr      r0, [sp, #0xc]           ; 02257908 0c009de5
	add      r1, r1, #5               ; 0225790C 051081e2
	add      r2, r2, #4               ; 02257910 042082e2
	bl       Sub_02254FF0             ; 02257914 b5f5ffeb
	mov      r0, #0x10                ; 02257918 1000a0e3
	bl       Sub_022559BC             ; 0225791C 26f8ffeb
	ldr      r0, [sl]                 ; 02257920 00009ae5
	tst      r0, #0x10                ; 02257924 100010e3
	beq      .loc_02257954            ; 02257928 0900000a
	ldrh     r0, [sb, #4]             ; 0225792C b400d9e1
	lsl      r0, r0, #0x18            ; 02257930 000ca0e1
	lsrs     r0, r0, #0x1f            ; 02257934 a00fb0e1
	beq      .loc_02257954            ; 02257938 0500000a
	ldrsh    r1, [sl, #0xe]           ; 0225793C fe10dae1
	ldrsh    r0, [sl, #0x10]          ; 02257940 f001dae1
	sub      r1, r1, #1               ; 02257944 011041e2
	strh     r1, [sl, #0xe]           ; 02257948 be10cae1
	add      r0, r0, #1               ; 0225794C 010080e2
	strh     r0, [sl, #0x10]          ; 02257950 b001cae1
.loc_02257954:
	lsr      r1, r5, #0x1f            ; 02257954 a51fa0e1
	rsb      r0, r1, r5, lsl #31      ; 02257958 850f61e0
	ldrh     r2, [sb, #4]             ; 0225795C b420d9e1
	adds     r0, r1, r0, ror #31      ; 02257960 e00f91e0
	orr      r0, r2, #0x10            ; 02257964 100082e3
	strh     r0, [sb, #4]             ; 02257968 b400c9e1
	ldr      r0, [sp, #0x10]          ; 0225796C 10009de5
	; ptr 0x0226257C
	ldrne    r2, [pc, #0x84]          ; 02257970 84209f15
	ldrh     r0, [r0, #4]             ; 02257974 b400d0e1
	; ptr 0x02262544
	ldreq    r2, [pc, #0x80]          ; 02257978 80209f05
	orr      r1, r0, #0x10            ; 0225797C 101080e3
	ldr      r0, [sp, #0x10]          ; 02257980 10009de5
	strh     r1, [r0, #4]             ; 02257984 b410c0e1
	mov      r1, #0                   ; 02257988 0010a0e3
.loc_0225798C:
	add      r0, r2, r1, lsl #3       ; 0225798C 810182e0
	ldr      r3, [r2, r1, lsl #3]     ; 02257990 813192e7
	ldr      r0, [r0, #4]             ; 02257994 040090e5
	add      r3, r5, r3               ; 02257998 033085e0
	add      r0, r6, r0               ; 0225799C 000086e0
	mla      r3, r0, fp, r3           ; 022579A0 903b23e0
	mul      r0, r3, r4               ; 022579A4 930400e0
	add      r3, r8, r0               ; 022579A8 003088e0
	ldrh     r3, [r3, #4]             ; 022579AC b430d3e1
	add      r1, r1, #1               ; 022579B0 011081e2
	lsl      r3, r3, #0x19            ; 022579B4 833ca0e1
	lsrs     r3, r3, #0x1f            ; 022579B8 a33fb0e1
	addne    r3, r7, r0               ; 022579BC 00308710
	ldrhne   r0, [r3, #4]             ; 022579C0 b400d311
	orrne    r0, r0, #0x20            ; 022579C4 20008013
	strhne   r0, [r3, #4]             ; 022579C8 b400c311
	cmp      r1, #6                   ; 022579CC 060051e3
	blt      .loc_0225798C            ; 022579D0 edffffba
.loc_022579D4:
	add      r5, r5, #1               ; 022579D4 015085e2
	ldr      r0, [sl, #0x34]          ; 022579D8 34009ae5
	cmp      r5, r0                   ; 022579DC 000055e1
	blt      .loc_02257854            ; 022579E0 9bffffba
.loc_022579E4:
	ldr      r0, [sl, #0x38]          ; 022579E4 38009ae5
	add      r6, r6, #1               ; 022579E8 016086e2
	cmp      r6, r0                   ; 022579EC 000056e1
	blt      .loc_02257828            ; 022579F0 8cffffba
	add      sp, sp, #0x24            ; 022579F4 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022579F8 f08fbde8
	.word    0x0226257C          ; 022579FC
	.word    0x02262544          ; 02257A00


Sub_02257A04::
; Uses multiply instructions
; Contains a loop
; arm at 0x02257A04, 0x318 bytes
; calls: UiFindEntryByMask
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02257A04 f84f2de9
	sub      sp, sp, #0x10            ; 02257A08 10d04de2
	str      r1, [sp]                 ; 02257A0C 00108de5
	mov      r1, #0                   ; 02257A10 0010a0e3
	str      r1, [sp, #0xc]           ; 02257A14 0c108de5
	mov      r6, r1                   ; 02257A18 0160a0e1
	ldr      r1, [sp]                 ; 02257A1C 00109de5
	mov      r5, r2                   ; 02257A20 0250a0e1
	cmp      r1, #0                   ; 02257A24 000051e3
	ldreq    r0, [sp, #0xc]           ; 02257A28 0c009d05
	ldr      fp, [r1, #0x20]          ; 02257A2C 20b091e5
	ldr      r4, [r1, #0x24]          ; 02257A30 244091e5
	addeq    sp, sp, #0x10            ; 02257A34 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257A38 f88fbd08
	ldr      r1, [r1]                 ; 02257A3C 001091e5
	tst      r1, #0x9c                ; 02257A40 9c0011e3
	ldreq    r0, [sp, #0xc]           ; 02257A44 0c009d05
	addeq    sp, sp, #0x10            ; 02257A48 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257A4C f88fbd08
	tst      r1, #0x800               ; 02257A50 020b11e3
	ldreq    r0, [sp, #0xc]           ; 02257A54 0c009d05
	addeq    sp, sp, #0x10            ; 02257A58 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257A5C f88fbd08
	tst      r1, #0x80                ; 02257A60 800011e3
	beq      .loc_02257A70            ; 02257A64 0100000a
	mov      r1, #0x10                ; 02257A68 1010a0e3
	b        .loc_02257A8C            ; 02257A6C 060000ea
.loc_02257A70:
	tst      r1, #0x10                ; 02257A70 100011e3
	beq      .loc_02257A80            ; 02257A74 0100000a
	mov      r1, #8                   ; 02257A78 0810a0e3
	b        .loc_02257A8C            ; 02257A7C 020000ea
.loc_02257A80:
	tst      r1, #8                   ; 02257A80 080011e3
	beq      .loc_02257A94            ; 02257A84 0200000a
	mov      r1, #4                   ; 02257A88 0410a0e3
.loc_02257A8C:
	bl       UiFindEntryByMask        ; 02257A8C 65fbffeb
	mov      r6, r0                   ; 02257A90 0060a0e1
.loc_02257A94:
	ldr      r0, [sp]                 ; 02257A94 00009de5
	ldr      lr, [r0, #0x30]          ; 02257A98 30e090e5
	ldr      r2, [r0, #0x38]          ; 02257A9C 382090e5
	cmp      lr, r2                   ; 02257AA0 02005ee1
	bge      .loc_02257C64            ; 02257AA4 6e0000aa
	and      r0, r5, #0x40            ; 02257AA8 400005e2
	str      r0, [sp, #8]             ; 02257AAC 08008de5
.loc_02257AB0:
	ldr      r0, [sp]                 ; 02257AB0 00009de5
	ldr      r1, [r0, #0x2c]          ; 02257AB4 2c1090e5
	ldr      r0, [r0, #0x34]          ; 02257AB8 340090e5
	add      ip, r1, #1               ; 02257ABC 01c081e2
	sub      r0, r0, #1               ; 02257AC0 010040e2
	cmp      ip, r0                   ; 02257AC4 00005ce1
	bge      .loc_02257C50            ; 02257AC8 600000aa
	mov      r0, #0x1b                ; 02257ACC 1b00a0e3
	mul      r0, lr, r0               ; 02257AD0 9e0000e0
	str      r0, [sp, #4]             ; 02257AD4 04008de5
.loc_02257AD8:
	ldr      r0, [sp, #4]             ; 02257AD8 04009de5
	add      r1, ip, r0               ; 02257ADC 00108ce0
	mov      r0, #6                   ; 02257AE0 0600a0e3
	mla      r0, r1, r0, r4           ; 02257AE4 914020e0
	ldrh     r1, [r0, #4]             ; 02257AE8 b410d0e1
	lsl      r2, r1, #0x1d            ; 02257AEC 812ea0e1
	lsrs     r2, r2, #0x1f            ; 02257AF0 a22fb0e1
	beq      .loc_02257C38            ; 02257AF4 4f00000a
	lsl      r1, r1, #0x1e            ; 02257AF8 011fa0e1
	lsrs     r1, r1, #0x1f            ; 02257AFC a11fb0e1
	movne    r1, #1                   ; 02257B00 0110a013
	strne    r1, [sp, #0xc]           ; 02257B04 0c108d15
	ldr      r1, [sp, #8]             ; 02257B08 08109de5
	cmp      r1, #0                   ; 02257B0C 000051e3
	ldrh     r1, [r0, #4]             ; 02257B10 b410d0e1
	movne    sb, #0                   ; 02257B14 0090a013
	bic      r1, r1, #4               ; 02257B18 0410c1e3
	strh     r1, [r0, #4]             ; 02257B1C b410c0e1
	ldrsh    r3, [r0]                 ; 02257B20 f030d0e1
	bne      .loc_02257B54            ; 02257B24 0a00001a
	ldr      r1, [sp]                 ; 02257B28 00109de5
	ldrsh    r0, [r0, #2]             ; 02257B2C f200d0e1
	ldrsh    r1, [r1, #0x28]          ; 02257B30 f812d1e1
	smulbb   r5, r3, r1               ; 02257B34 830165e1
	ldr      r1, [pc, #0x1d0]         ; 02257B38 d0119fe5
	smull    r2, r7, r1, r5           ; 02257B3C 9125c7e0
	lsr      r1, r5, #0x1f            ; 02257B40 a51fa0e1
	add      r7, r1, r7, asr #5       ; 02257B44 c77281e0
	sub      r0, r0, r7               ; 02257B48 070040e0
	lsl      r0, r0, #0x10            ; 02257B4C 0008a0e1
	asr      sb, r0, #0x10            ; 02257B50 4098a0e1
.loc_02257B54:
	cmp      sb, #1                   ; 02257B54 010059e3
	blt      .loc_02257C38            ; 02257B58 360000ba
	lsr      r1, ip, #0x1f            ; 02257B5C ac1fa0e1
	rsb      r0, r1, ip, lsl #31      ; 02257B60 8c0f61e0
	adds     r0, r1, r0, ror #31      ; 02257B64 e00f91e0
	; ptr 0x0226257C
	ldrne    sl, [pc, #0x1a4]         ; 02257B68 a4a19f15
	mov      r5, #0                   ; 02257B6C 0050a0e3
	; ptr 0x02262544
	ldreq    sl, [pc, #0x1a0]         ; 02257B70 a0a19f05
.loc_02257B74:
	add      r1, sl, r5, lsl #3       ; 02257B74 85118ae0
	ldr      r0, [sl, r5, lsl #3]     ; 02257B78 85019ae7
	ldr      r1, [r1, #4]             ; 02257B7C 041091e5
	add      r0, ip, r0               ; 02257B80 00008ce0
	add      r2, lr, r1               ; 02257B84 01208ee0
	mov      r1, #0x1b                ; 02257B88 1b10a0e3
	mla      r1, r2, r1, r0           ; 02257B8C 920121e0
	mov      r0, #6                   ; 02257B90 0600a0e3
	mul      r8, r1, r0               ; 02257B94 910008e0
	add      r7, fp, r8               ; 02257B98 08708be0
	ldrh     r0, [r7, #4]             ; 02257B9C b400d7e1
	lsl      r0, r0, #0x1f            ; 02257BA0 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02257BA4 a00fb0e1
	beq      .loc_02257C10            ; 02257BA8 1800000a
	add      r0, r4, r8               ; 02257BAC 080084e0
	ldrh     r1, [r0, #4]             ; 02257BB0 b410d0e1
	lsl      r1, r1, #0x17            ; 02257BB4 811ba0e1
	lsrs     r1, r1, #0x1f            ; 02257BB8 a11fb0e1
	bne      .loc_02257C10            ; 02257BBC 1300001a
	ldrsh    r0, [r0, #2]             ; 02257BC0 f200d0e1
	cmp      r0, sb                   ; 02257BC4 090050e1
	bge      .loc_02257C10            ; 02257BC8 100000aa
	cmp      r6, #0                   ; 02257BCC 000056e3
	beq      .loc_02257BF0            ; 02257BD0 0600000a
	beq      .loc_02257C10            ; 02257BD4 0d00000a
	ldr      r0, [r6, #0x20]          ; 02257BD8 200096e5
	add      r0, r0, r8               ; 02257BDC 080080e0
	ldrh     r0, [r0, #4]             ; 02257BE0 b400d0e1
	lsl      r0, r0, #0x1b            ; 02257BE4 800da0e1
	lsrs     r0, r0, #0x1f            ; 02257BE8 a00fb0e1
	beq      .loc_02257C10            ; 02257BEC 0700000a
.loc_02257BF0:
	strh     r3, [r4, r8]             ; 02257BF0 b83084e1
	add      r2, r4, r8               ; 02257BF4 082084e0
	strh     sb, [r2, #2]             ; 02257BF8 b290c2e1
	ldrh     r1, [r2, #4]             ; 02257BFC b410d2e1
	mov      r0, #1                   ; 02257C00 0100a0e3
	str      r0, [sp, #0xc]           ; 02257C04 0c008de5
	orr      r0, r1, #0x28            ; 02257C08 280081e3
	strh     r0, [r2, #4]             ; 02257C0C b400c2e1
.loc_02257C10:
	ldrh     r0, [r7, #4]             ; 02257C10 b400d7e1
	add      r5, r5, #1               ; 02257C14 015085e2
	lsl      r0, r0, #0x19            ; 02257C18 800ca0e1
	lsrs     r0, r0, #0x1f            ; 02257C1C a00fb0e1
	addne    r1, r4, r8               ; 02257C20 08108410
	ldrhne   r0, [r1, #4]             ; 02257C24 b400d111
	orrne    r0, r0, #0x20            ; 02257C28 20008013
	strhne   r0, [r1, #4]             ; 02257C2C b400c111
	cmp      r5, #6                   ; 02257C30 060055e3
	blt      .loc_02257B74            ; 02257C34 ceffffba
.loc_02257C38:
	ldr      r0, [sp]                 ; 02257C38 00009de5
	add      ip, ip, #1               ; 02257C3C 01c08ce2
	ldr      r0, [r0, #0x34]          ; 02257C40 340090e5
	sub      r0, r0, #1               ; 02257C44 010040e2
	cmp      ip, r0                   ; 02257C48 00005ce1
	blt      .loc_02257AD8            ; 02257C4C a1ffffba
.loc_02257C50:
	ldr      r0, [sp]                 ; 02257C50 00009de5
	add      lr, lr, #1               ; 02257C54 01e08ee2
	ldr      r2, [r0, #0x38]          ; 02257C58 382090e5
	cmp      lr, r2                   ; 02257C5C 02005ee1
	blt      .loc_02257AB0            ; 02257C60 92ffffba
.loc_02257C64:
	ldr      r0, [sp, #0xc]           ; 02257C64 0c009de5
	cmp      r0, #0                   ; 02257C68 000050e3
	ldrne    r0, [sp]                 ; 02257C6C 00009d15
	ldrne    r1, [r0, #0x30]          ; 02257C70 30109015
	cmpne    r1, r2                   ; 02257C74 02005111
	bge      .loc_02257D04            ; 02257C78 210000aa
	mov      r5, #6                   ; 02257C7C 0650a0e3
	mov      r6, #0x1b                ; 02257C80 1b60a0e3
.loc_02257C84:
	ldr      r0, [sp]                 ; 02257C84 00009de5
	ldr      r2, [r0, #0x2c]          ; 02257C88 2c2090e5
	ldr      r0, [r0, #0x34]          ; 02257C8C 340090e5
	cmp      r2, r0                   ; 02257C90 000052e1
	bge      .loc_02257CF0            ; 02257C94 150000aa
	mul      r0, r1, r6               ; 02257C98 910600e0
.loc_02257C9C:
	add      r3, r2, r0               ; 02257C9C 003082e0
	mul      r7, r3, r5               ; 02257CA0 930507e0
	ldr      r3, [sp]                 ; 02257CA4 00309de5
	ldr      r3, [r3, #0x24]          ; 02257CA8 243093e5
	add      r3, r3, r7               ; 02257CAC 073083e0
	ldrh     r3, [r3, #4]             ; 02257CB0 b430d3e1
	lsl      r3, r3, #0x1c            ; 02257CB4 033ea0e1
	lsrs     r3, r3, #0x1f            ; 02257CB8 a33fb0e1
	beq      .loc_02257CDC            ; 02257CBC 0600000a
	add      r7, r4, r7               ; 02257CC0 077084e0
	ldrh     r3, [r7, #4]             ; 02257CC4 b430d7e1
	bic      r3, r3, #8               ; 02257CC8 0830c3e3
	strh     r3, [r7, #4]             ; 02257CCC b430c7e1
	ldrh     r3, [r7, #4]             ; 02257CD0 b430d7e1
	orr      r3, r3, #4               ; 02257CD4 043083e3
	strh     r3, [r7, #4]             ; 02257CD8 b430c7e1
.loc_02257CDC:
	ldr      r3, [sp]                 ; 02257CDC 00309de5
	add      r2, r2, #1               ; 02257CE0 012082e2
	ldr      r3, [r3, #0x34]          ; 02257CE4 343093e5
	cmp      r2, r3                   ; 02257CE8 030052e1
	blt      .loc_02257C9C            ; 02257CEC eaffffba
.loc_02257CF0:
	ldr      r0, [sp]                 ; 02257CF0 00009de5
	add      r1, r1, #1               ; 02257CF4 011081e2
	ldr      r0, [r0, #0x38]          ; 02257CF8 380090e5
	cmp      r1, r0                   ; 02257CFC 000051e1
	blt      .loc_02257C84            ; 02257D00 dfffffba
.loc_02257D04:
	ldr      r0, [sp, #0xc]           ; 02257D04 0c009de5
	add      sp, sp, #0x10            ; 02257D08 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257D0C f88fbde8
	.word    0x51EB851F          ; 02257D10
	.word    0x0226257C          ; 02257D14
	.word    0x02262544          ; 02257D18


Sub_02257D1C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02257D1C, 0x190 bytes
; calls: UiFindEntryByMask, Sub_0225872C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02257D1C f84f2de9
	sub      sp, sp, #8               ; 02257D20 08d04de2
	mov      fp, #0                   ; 02257D24 00b0a0e3
	str      r0, [sp]                 ; 02257D28 00008de5
	str      fp, [sp, #4]             ; 02257D2C 04b08de5
	and      r8, r1, #0x40            ; 02257D30 408001e2
.loc_02257D34:
	; ptr 0x02262534
	ldr      r2, [pc, #0x168]         ; 02257D34 68219fe5
	ldr      r1, [sp, #4]             ; 02257D38 04109de5
	ldr      r0, [sp]                 ; 02257D3C 00009de5
	ldr      r1, [r2, r1, lsl #2]     ; 02257D40 011192e7
	mov      r6, #0                   ; 02257D44 0060a0e3
	bl       UiFindEntryByMask        ; 02257D48 b6faffeb
	movs     r7, r0                   ; 02257D4C 0070b0e1
	beq      .loc_02257E84            ; 02257D50 4b00000a
	ldr      r0, [r7]                 ; 02257D54 000097e5
	tst      r0, #0x10                ; 02257D58 100010e3
	beq      .loc_02257D6C            ; 02257D5C 0200000a
	ldr      r0, [sp]                 ; 02257D60 00009de5
	mov      r1, #0x80                ; 02257D64 8010a0e3
	b        .loc_02257D90            ; 02257D68 080000ea
.loc_02257D6C:
	tst      r0, #8                   ; 02257D6C 080010e3
	beq      .loc_02257D80            ; 02257D70 0200000a
	ldr      r0, [sp]                 ; 02257D74 00009de5
	mov      r1, #0x10                ; 02257D78 1010a0e3
	b        .loc_02257D90            ; 02257D7C 030000ea
.loc_02257D80:
	tst      r0, #4                   ; 02257D80 040010e3
	beq      .loc_02257D98            ; 02257D84 0300000a
	ldr      r0, [sp]                 ; 02257D88 00009de5
	mov      r1, #8                   ; 02257D8C 0810a0e3
.loc_02257D90:
	bl       UiFindEntryByMask        ; 02257D90 a4faffeb
	mov      r6, r0                   ; 02257D94 0060a0e1
.loc_02257D98:
	cmp      r6, #0                   ; 02257D98 000056e3
	ldrne    r5, [r7, #0x30]          ; 02257D9C 30509715
	ldrne    r0, [r7, #0x38]          ; 02257DA0 38009715
	cmpne    r5, r0                   ; 02257DA4 00005511
	bge      .loc_02257E84            ; 02257DA8 350000aa
.loc_02257DAC:
	ldr      r4, [r7, #0x2c]          ; 02257DAC 2c4097e5
	ldr      r0, [r7, #0x34]          ; 02257DB0 340097e5
	cmp      r4, r0                   ; 02257DB4 000054e1
	bge      .loc_02257E74            ; 02257DB8 2d0000aa
	mov      r0, #0x1b                ; 02257DBC 1b00a0e3
	mul      sb, r5, r0               ; 02257DC0 950009e0
.loc_02257DC4:
	add      r1, r4, sb               ; 02257DC4 091084e0
	mov      r0, #6                   ; 02257DC8 0600a0e3
	mul      r2, r1, r0               ; 02257DCC 910002e0
	ldr      r3, [r7, #0x24]          ; 02257DD0 243097e5
	add      r1, r3, r2               ; 02257DD4 021083e0
	ldrh     r0, [r1, #4]             ; 02257DD8 b400d1e1
	lsl      r0, r0, #0x1e            ; 02257DDC 000fa0e1
	lsrs     r0, r0, #0x1f            ; 02257DE0 a00fb0e1
	beq      .loc_02257E64            ; 02257DE4 1e00000a
	cmp      r8, #0                   ; 02257DE8 000058e3
	movne    r0, #0                   ; 02257DEC 0000a013
	bne      .loc_02257E1C            ; 02257DF0 0900001a
	ldrsh    sl, [r3, r2]             ; 02257DF4 f2a093e1
	ldrsh    r0, [r7, #0x2a]          ; 02257DF8 fa02d7e1
	smulbb   ip, r0, sl               ; 02257DFC 800a6ce1
	ldr      r0, [pc, #0xa0]          ; 02257E00 a0009fe5
	smull    r3, lr, r0, ip           ; 02257E04 903ccee0
	lsr      r0, ip, #0x1f            ; 02257E08 ac0fa0e1
	add      lr, r0, lr, asr #5       ; 02257E0C cee280e0
	sub      r0, sl, lr               ; 02257E10 0e004ae0
	lsl      r0, r0, #0x10            ; 02257E14 0008a0e1
	asr      r0, r0, #0x10            ; 02257E18 4008a0e1
.loc_02257E1C:
	ldrsh    r1, [r1, #2]             ; 02257E1C f210d1e1
	ldr      r3, [r7, #0x20]          ; 02257E20 203097e5
	add      r3, r3, r2               ; 02257E24 023083e0
	ldrsh    r3, [r3, #2]             ; 02257E28 f230d3e1
	sub      r1, r3, r1               ; 02257E2C 011043e0
	cmp      r1, #1                   ; 02257E30 010051e3
	bge      .loc_02257E64            ; 02257E34 0a0000aa
	ldr      r1, [r6, #0x20]          ; 02257E38 201096e5
	add      r1, r1, r2               ; 02257E3C 021081e0
	ldrh     r1, [r1, #4]             ; 02257E40 b410d1e1
	lsl      r1, r1, #0x1f            ; 02257E44 811fa0e1
	lsrs     r1, r1, #0x1f            ; 02257E48 a11fb0e1
	beq      .loc_02257E64            ; 02257E4C 0400000a
	mov      r1, r4                   ; 02257E50 0410a0e1
	mov      r2, r5                   ; 02257E54 0520a0e1
	mov      r3, r6                   ; 02257E58 0630a0e1
	bl       Sub_0225872C             ; 02257E5C 320200eb
	mov      fp, #1                   ; 02257E60 01b0a0e3
.loc_02257E64:
	add      r4, r4, #1               ; 02257E64 014084e2
	ldr      r0, [r7, #0x34]          ; 02257E68 340097e5
	cmp      r4, r0                   ; 02257E6C 000054e1
	blt      .loc_02257DC4            ; 02257E70 d3ffffba
.loc_02257E74:
	ldr      r0, [r7, #0x38]          ; 02257E74 380097e5
	add      r5, r5, #1               ; 02257E78 015085e2
	cmp      r5, r0                   ; 02257E7C 000055e1
	blt      .loc_02257DAC            ; 02257E80 c9ffffba
.loc_02257E84:
	ldr      r0, [sp, #4]             ; 02257E84 04009de5
	add      r0, r0, #1               ; 02257E88 010080e2
	str      r0, [sp, #4]             ; 02257E8C 04008de5
	cmp      r0, #4                   ; 02257E90 040050e3
	blt      .loc_02257D34            ; 02257E94 a6ffffba
	mov      r0, fp                   ; 02257E98 0b00a0e1
	add      sp, sp, #8               ; 02257E9C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257EA0 f88fbde8
	.word    0x02262534          ; 02257EA4
	.word    0x51EB851F          ; 02257EA8


Sub_02257EAC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02257EAC, 0x110 bytes
; calls: Sub_0225805C, Sub_022592EC, Sub_02257FBC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02257EAC f84f2de9
	mov      sl, r0                   ; 02257EB0 00a0a0e1
	ldr      r1, [sl, #4]             ; 02257EB4 04109ae5
	cmp      r1, #0                   ; 02257EB8 000051e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257EBC f88fbd08
	ldr      r1, [sl]                 ; 02257EC0 00109ae5
	tst      r1, #0x1c                ; 02257EC4 1c0011e3
	beq      .loc_02257FAC            ; 02257EC8 3700000a
	ldr      r5, [sl, #0x30]          ; 02257ECC 30509ae5
	ldr      r0, [sl, #0x38]          ; 02257ED0 38009ae5
	ldr      r7, [sl, #0x24]          ; 02257ED4 24709ae5
	ldr      r6, [sl, #0x20]          ; 02257ED8 20609ae5
	cmp      r5, r0                   ; 02257EDC 000055e1
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257EE0 f88fbda8
.loc_02257EE4:
	ldr      r4, [sl, #0x2c]          ; 02257EE4 2c409ae5
	ldr      r0, [sl, #0x34]          ; 02257EE8 34009ae5
	cmp      r4, r0                   ; 02257EEC 000054e1
	bge      .loc_02257F98            ; 02257EF0 280000aa
	mov      r0, #0x1b                ; 02257EF4 1b00a0e3
	mul      r8, r5, r0               ; 02257EF8 950008e0
	mvn      fp, #0                   ; 02257EFC 00b0e0e3
.loc_02257F00:
	add      r1, r4, r8               ; 02257F00 081084e0
	mov      r0, #6                   ; 02257F04 0600a0e3
	mul      sb, r1, r0               ; 02257F08 910009e0
	add      r0, r7, sb               ; 02257F0C 090087e0
	ldrh     r0, [r0, #4]             ; 02257F10 b400d0e1
	lsl      r0, r0, #0x1a            ; 02257F14 000da0e1
	lsrs     r0, r0, #0x1f            ; 02257F18 a00fb0e1
	beq      .loc_02257F88            ; 02257F1C 1900000a
	mov      r0, sl                   ; 02257F20 0a00a0e1
	mov      r1, r4                   ; 02257F24 0410a0e1
	mov      r2, r5                   ; 02257F28 0520a0e1
	bl       Sub_0225805C             ; 02257F2C 4a0000eb
	mov      r3, r0                   ; 02257F30 0030a0e1
	cmp      r3, fp                   ; 02257F34 0b0053e1
	beq      .loc_02257F6C            ; 02257F38 0b00000a
	add      r1, r6, sb               ; 02257F3C 091086e0
	ldrh     r0, [r1, #4]             ; 02257F40 b400d1e1
	cmp      r3, #0                   ; 02257F44 000053e3
	mov      r2, r5                   ; 02257F48 0520a0e1
	biceq    r0, r0, #0x40            ; 02257F4C 4000c003
	orrne    r0, r0, #0x40            ; 02257F50 40008013
	strh     r0, [r1, #4]             ; 02257F54 b400c1e1
	mov      ip, #0                   ; 02257F58 00c0a0e3
	mov      r0, sl                   ; 02257F5C 0a00a0e1
	mov      r1, r4                   ; 02257F60 0410a0e1
	str      ip, [sp]                 ; 02257F64 00c08de5
	bl       Sub_022592EC             ; 02257F68 df0400eb
.loc_02257F6C:
	add      r1, r7, sb               ; 02257F6C 091087e0
	ldrh     r0, [r1, #4]             ; 02257F70 b400d1e1
	bic      r0, r0, #0x20            ; 02257F74 2000c0e3
	strh     r0, [r1, #4]             ; 02257F78 b400c1e1
	ldrh     r0, [r1, #4]             ; 02257F7C b400d1e1
	orr      r0, r0, #0x100           ; 02257F80 010c80e3
	strh     r0, [r1, #4]             ; 02257F84 b400c1e1
.loc_02257F88:
	ldr      r0, [sl, #0x34]          ; 02257F88 34009ae5
	add      r4, r4, #1               ; 02257F8C 014084e2
	cmp      r4, r0                   ; 02257F90 000054e1
	blt      .loc_02257F00            ; 02257F94 d9ffffba
.loc_02257F98:
	ldr      r0, [sl, #0x38]          ; 02257F98 38009ae5
	add      r5, r5, #1               ; 02257F9C 015085e2
	cmp      r5, r0                   ; 02257FA0 000055e1
	blt      .loc_02257EE4            ; 02257FA4 ceffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257FA8 f88fbde8
.loc_02257FAC:
	tst      r1, #0x180               ; 02257FAC 060d11e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257FB0 f88fbd08
	bl       Sub_02257FBC             ; 02257FB4 000000eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257FB8 f88fbde8


Sub_02257FBC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02257FBC, 0xA0 bytes
; calls: Sub_02258138, Sub_022592EC
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02257FBC f84f2de9
	mov      sl, r0                   ; 02257FC0 00a0a0e1
	ldr      r7, [sl, #0x30]          ; 02257FC4 30709ae5
	ldr      r0, [sl, #0x38]          ; 02257FC8 38009ae5
	ldr      r8, [sl, #0x24]          ; 02257FCC 24809ae5
	cmp      r7, r0                   ; 02257FD0 000057e1
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257FD4 f88fbda8
	mov      r5, #0                   ; 02257FD8 0050a0e3
	mov      r4, #6                   ; 02257FDC 0640a0e3
	mov      fp, #0x1b                ; 02257FE0 1bb0a0e3
.loc_02257FE4:
	ldr      r6, [sl, #0x2c]          ; 02257FE4 2c609ae5
	ldr      r0, [sl, #0x34]          ; 02257FE8 34009ae5
	cmp      r6, r0                   ; 02257FEC 000056e1
	bge      .loc_02258048            ; 02257FF0 140000aa
	mul      sb, r7, fp               ; 02257FF4 970b09e0
.loc_02257FF8:
	add      r1, r6, sb               ; 02257FF8 091086e0
	mla      r0, r1, r4, r8           ; 02257FFC 918420e0
	ldrh     r0, [r0, #4]             ; 02258000 b400d0e1
	lsl      r0, r0, #0x1a            ; 02258004 000da0e1
	lsrs     r0, r0, #0x1f            ; 02258008 a00fb0e1
	beq      .loc_02258038            ; 0225800C 0900000a
	mov      r0, sl                   ; 02258010 0a00a0e1
	mov      r1, r6                   ; 02258014 0610a0e1
	mov      r2, r7                   ; 02258018 0720a0e1
	bl       Sub_02258138             ; 0225801C 450000eb
	mov      r3, r0                   ; 02258020 0030a0e1
	mov      r0, sl                   ; 02258024 0a00a0e1
	str      r5, [sp]                 ; 02258028 00508de5
	mov      r1, r6                   ; 0225802C 0610a0e1
	mov      r2, r7                   ; 02258030 0720a0e1
	bl       Sub_022592EC             ; 02258034 ac0400eb
.loc_02258038:
	ldr      r0, [sl, #0x34]          ; 02258038 34009ae5
	add      r6, r6, #1               ; 0225803C 016086e2
	cmp      r6, r0                   ; 02258040 000056e1
	blt      .loc_02257FF8            ; 02258044 ebffffba
.loc_02258048:
	ldr      r0, [sl, #0x38]          ; 02258048 38009ae5
	add      r7, r7, #1               ; 0225804C 017087e2
	cmp      r7, r0                   ; 02258050 000057e1
	blt      .loc_02257FE4            ; 02258054 e2ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02258058 f88fbde8


Sub_0225805C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225805C, 0xDC bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0225805C f0472de9
	lsr      r4, r1, #0x1f            ; 02258060 a14fa0e1
	rsb      r3, r4, r1, lsl #31      ; 02258064 813f64e0
	adds     r3, r4, r3, ror #31      ; 02258068 e33f94e0
	mov      r3, #0x1b                ; 0225806C 1b30a0e3
	mla      r5, r2, r3, r1           ; 02258070 921325e0
	mov      r3, #6                   ; 02258074 0630a0e3
	mul      r6, r5, r3               ; 02258078 950306e0
	ldr      r4, [r0, #0x24]          ; 0225807C 244090e5
	; ptr 0x0226257C
	ldrne    r7, [pc, #0xa8]          ; 02258080 a8709f15
	add      r3, r4, r6               ; 02258084 063084e0
	ldrh     r3, [r3, #4]             ; 02258088 b430d3e1
	ldr      lr, [r0, #0x20]          ; 0225808C 20e090e5
	mvn      r0, #0                   ; 02258090 0000e0e3
	lsl      r3, r3, #0x1b            ; 02258094 833da0e1
	; ptr 0x02262544
	ldreq    r7, [pc, #0x94]          ; 02258098 94709f05
	lsrs     r3, r3, #0x1f            ; 0225809C a33fb0e1
	bne      .loc_022580B8            ; 022580A0 0400001a
	add      r3, lr, r6               ; 022580A4 06308ee0
	ldrh     r3, [r3, #4]             ; 022580A8 b430d3e1
	lsl      r3, r3, #0x1b            ; 022580AC 833da0e1
	lsrs     r3, r3, #0x1f            ; 022580B0 a33fb0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 022580B4 f087bd08
.loc_022580B8:
	mov      r0, #0                   ; 022580B8 0000a0e3
	mov      r5, r0                   ; 022580BC 0050a0e1
	mov      r6, #1                   ; 022580C0 0160a0e3
	mov      r8, #0x1b                ; 022580C4 1b80a0e3
	mov      sb, #6                   ; 022580C8 0690a0e3
.loc_022580CC:
	add      r3, r7, r5, lsl #3       ; 022580CC 853187e0
	ldr      sl, [r3]                 ; 022580D0 00a093e5
	ldr      r3, [r3, #4]             ; 022580D4 043093e5
	add      sl, r1, sl               ; 022580D8 0aa081e0
	add      r3, r2, r3               ; 022580DC 033082e0
	mla      sl, r3, r8, sl           ; 022580E0 93a82ae0
	mul      ip, sl, sb               ; 022580E4 9a090ce0
	add      r3, lr, ip               ; 022580E8 0c308ee0
	ldrh     r3, [r3, #4]             ; 022580EC b430d3e1
	lsl      sl, r3, #0x1f            ; 022580F0 83afa0e1
	lsrs     sl, sl, #0x1f            ; 022580F4 aaafb0e1
	beq      .loc_0225811C            ; 022580F8 0700000a
	add      ip, r4, ip               ; 022580FC 0cc084e0
	ldrh     ip, [ip, #4]             ; 02258100 b4c0dce1
	lsl      ip, ip, #0x1b            ; 02258104 8ccda0e1
	lsrs     ip, ip, #0x1f            ; 02258108 accfb0e1
	bne      .loc_0225811C            ; 0225810C 0200001a
	lsl      r3, r3, #0x1b            ; 02258110 833da0e1
	lsrs     r3, r3, #0x1f            ; 02258114 a33fb0e1
	orreq    r0, r0, r6               ; 02258118 06008001
.loc_0225811C:
	add      r5, r5, #1               ; 0225811C 015085e2
	cmp      r5, #6                   ; 02258120 060055e3
	lsl      r6, r6, #1               ; 02258124 8660a0e1
	blt      .loc_022580CC            ; 02258128 e7ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225812C f087bde8
	.word    0x0226257C          ; 02258130
	.word    0x02262544          ; 02258134


Sub_02258138::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02258138, 0x178 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02258138 f0412de9
	lsr      r4, r1, #0x1f            ; 0225813C a14fa0e1
	rsb      r3, r4, r1, lsl #31      ; 02258140 813f64e0
	adds     r3, r4, r3, ror #31      ; 02258144 e33f94e0
	; ptr 0x0226257C
	ldrne    r4, [pc, #0x158]         ; 02258148 58419f15
	ldr      ip, [r0, #0x20]          ; 0225814C 20c090e5
	ldr      lr, [r0, #0x24]          ; 02258150 24e090e5
	ldr      r0, [r0]                 ; 02258154 000090e5
	; ptr 0x02262544
	ldreq    r4, [pc, #0x14c]         ; 02258158 4c419f05
	mov      r3, #0                   ; 0225815C 0030a0e3
	tst      r0, #0x100               ; 02258160 010c10e3
	beq      .loc_02258200            ; 02258164 2500000a
	mov      r0, #0x1b                ; 02258168 1b00a0e3
	mla      r5, r2, r0, r1           ; 0225816C 921025e0
	mov      r0, #6                   ; 02258170 0600a0e3
	mul      r6, r5, r0               ; 02258174 950006e0
	add      r0, lr, r6               ; 02258178 06008ee0
	ldrh     r0, [r0, #4]             ; 0225817C b400d0e1
	lsl      r0, r0, #0x1a            ; 02258180 000da0e1
	lsrs     r0, r0, #0x1f            ; 02258184 a00fb0e1
	beq      .loc_022582A0            ; 02258188 4400000a
	add      r0, ip, r6               ; 0225818C 06008ce0
	ldrh     r0, [r0, #4]             ; 02258190 b400d0e1
	lsl      r0, r0, #0x1b            ; 02258194 800da0e1
	lsrs     r0, r0, #0x1f            ; 02258198 a00fb0e1
	bne      .loc_022582A0            ; 0225819C 3f00001a
	mov      lr, #1                   ; 022581A0 01e0a0e3
	mov      r0, #0                   ; 022581A4 0000a0e3
	mov      r5, #0x1b                ; 022581A8 1b50a0e3
	mov      r6, #6                   ; 022581AC 0660a0e3
.loc_022581B0:
	add      r7, r4, r0, lsl #3       ; 022581B0 807184e0
	ldr      r8, [r7]                 ; 022581B4 008097e5
	ldr      r7, [r7, #4]             ; 022581B8 047097e5
	add      r8, r1, r8               ; 022581BC 088081e0
	add      r7, r2, r7               ; 022581C0 077082e0
	mla      r8, r7, r5, r8           ; 022581C4 978528e0
	mla      r7, r8, r6, ip           ; 022581C8 98c627e0
	ldrh     r7, [r7, #4]             ; 022581CC b470d7e1
	lsl      r8, r7, #0x1f            ; 022581D0 878fa0e1
	lsrs     r8, r8, #0x1f            ; 022581D4 a88fb0e1
	beq      .loc_022581E8            ; 022581D8 0200000a
	lsl      r7, r7, #0x1b            ; 022581DC 877da0e1
	lsrs     r7, r7, #0x1f            ; 022581E0 a77fb0e1
	beq      .loc_022581EC            ; 022581E4 0000000a
.loc_022581E8:
	orr      r3, r3, lr               ; 022581E8 0e3083e1
.loc_022581EC:
	add      r0, r0, #1               ; 022581EC 010080e2
	cmp      r0, #6                   ; 022581F0 060050e3
	lsl      lr, lr, #1               ; 022581F4 8ee0a0e1
	blt      .loc_022581B0            ; 022581F8 ecffffba
	b        .loc_02258298            ; 022581FC 250000ea
.loc_02258200:
	tst      r0, #0x80                ; 02258200 800010e3
	beq      .loc_022582A0            ; 02258204 2500000a
	mov      r0, #0x1b                ; 02258208 1b00a0e3
	mla      r5, r2, r0, r1           ; 0225820C 921025e0
	mov      r0, #6                   ; 02258210 0600a0e3
	mul      r6, r5, r0               ; 02258214 950006e0
	add      r0, lr, r6               ; 02258218 06008ee0
	ldrh     r0, [r0, #4]             ; 0225821C b400d0e1
	lsl      r0, r0, #0x1a            ; 02258220 000da0e1
	lsrs     r0, r0, #0x1f            ; 02258224 a00fb0e1
	beq      .loc_022582A0            ; 02258228 1c00000a
	add      r0, ip, r6               ; 0225822C 06008ce0
	ldrh     r0, [r0, #4]             ; 02258230 b400d0e1
	lsl      r0, r0, #0x1b            ; 02258234 800da0e1
	lsrs     r0, r0, #0x1f            ; 02258238 a00fb0e1
	beq      .loc_022582A0            ; 0225823C 1700000a
	mov      r0, #1                   ; 02258240 0100a0e3
	mov      lr, #0                   ; 02258244 00e0a0e3
	mov      r5, #0x1b                ; 02258248 1b50a0e3
	mov      r6, #6                   ; 0225824C 0660a0e3
.loc_02258250:
	add      r7, r4, lr, lsl #3       ; 02258250 8e7184e0
	ldr      r8, [r7]                 ; 02258254 008097e5
	ldr      r7, [r7, #4]             ; 02258258 047097e5
	add      r8, r1, r8               ; 0225825C 088081e0
	add      r7, r2, r7               ; 02258260 077082e0
	mla      r8, r7, r5, r8           ; 02258264 978528e0
	mla      r7, r8, r6, ip           ; 02258268 98c627e0
	ldrh     r7, [r7, #4]             ; 0225826C b470d7e1
	lsl      r8, r7, #0x18            ; 02258270 078ca0e1
	lsrs     r8, r8, #0x1f            ; 02258274 a88fb0e1
	beq      .loc_02258288            ; 02258278 0200000a
	lsl      r7, r7, #0x1b            ; 0225827C 877da0e1
	lsrs     r7, r7, #0x1f            ; 02258280 a77fb0e1
	orreq    r3, r3, r0               ; 02258284 00308301
.loc_02258288:
	add      lr, lr, #1               ; 02258288 01e08ee2
	cmp      lr, #6                   ; 0225828C 06005ee3
	lsl      r0, r0, #1               ; 02258290 8000a0e1
	blt      .loc_02258250            ; 02258294 edffffba
.loc_02258298:
	cmp      r3, #0                   ; 02258298 000053e3
	moveq    r3, #0x40                ; 0225829C 4030a003
.loc_022582A0:
	mov      r0, r3                   ; 022582A0 0300a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 022582A4 f081bde8
	.word    0x0226257C          ; 022582A8
	.word    0x02262544          ; 022582AC


Sub_022582B0::
; Uses multiply instructions
; Contains a loop
; arm at 0x022582B0, 0x35C bytes
; calls: UiMgrGet, UiFindEntryByMask, Sub_022559BC, Sub_0225C4D8, Sub_0225C5F4, Sub_0225EA80, Sub_022564F0, Sub_02254E04 ...
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022582B0 f04f2de9
	sub      sp, sp, #0x14            ; 022582B4 14d04de2
	mov      r5, #0                   ; 022582B8 0050a0e3
	mov      r7, r3                   ; 022582BC 0370a0e1
	mov      r6, r5                   ; 022582C0 0560a0e1
	tst      r7, #0x80                ; 022582C4 800017e3
	mov      sl, r0                   ; 022582C8 00a0a0e1
	mov      sb, r1                   ; 022582CC 0190a0e1
	mov      r8, r2                   ; 022582D0 0280a0e1
	orrne    r6, r5, #0x100000        ; 022582D4 01668513
	bne      .loc_022582F0            ; 022582D8 0400001a
	tst      r7, #0x100               ; 022582DC 010c17e3
	orrne    r6, r5, #0x40000         ; 022582E0 01678513
	bne      .loc_022582F0            ; 022582E4 0100001a
	tst      r7, #0x200               ; 022582E8 020c17e3
	orrne    r6, r5, #0x80000         ; 022582EC 02678513
.loc_022582F0:
	bl       UiMgrGet                 ; 022582F0 59f9ffeb
	mov      fp, r0                   ; 022582F4 00b0a0e1
	ldr      r0, [fp, #0x2c]          ; 022582F8 2c009be5
	mov      r1, #4                   ; 022582FC 0410a0e3
	bl       UiFindEntryByMask        ; 02258300 48f9ffeb
	movs     r4, r0                   ; 02258304 0040b0e1
	beq      .loc_022583E4            ; 02258308 3500000a
	mov      r0, #0x1b                ; 0225830C 1b00a0e3
	mla      r3, r8, r0, sb           ; 02258310 989023e0
	mov      r0, #6                   ; 02258314 0600a0e3
	mul      r1, r3, r0               ; 02258318 930001e0
	mov      r2, #0                   ; 0225831C 0020a0e3
.loc_02258320:
	ldr      r0, [r4, r2, lsl #6]     ; 02258320 020394e7
	tst      r0, #0x1c                ; 02258324 1c0010e3
	beq      .loc_022583E4            ; 02258328 2d00000a
	ldr      r0, [r4]                 ; 0225832C 000094e5
	tst      r0, #0x200               ; 02258330 020c10e3
	bne      .loc_022583D8            ; 02258334 2700001a
	add      r0, r4, r2, lsl #6       ; 02258338 020384e0
	ldr      r3, [r0, #0x20]          ; 0225833C 203090e5
	add      r3, r3, r1               ; 02258340 013083e0
	ldrh     r3, [r3, #4]             ; 02258344 b430d3e1
	lsl      ip, r3, #0x1f            ; 02258348 83cfa0e1
	lsrs     ip, ip, #0x1f            ; 0225834C accfb0e1
	beq      .loc_022583D8            ; 02258350 2000000a
	lsl      r3, r3, #0x1b            ; 02258354 833da0e1
	lsrs     r3, r3, #0x1f            ; 02258358 a33fb0e1
	bne      .loc_022583D8            ; 0225835C 1d00001a
	ldr      r2, [r0, #0x24]          ; 02258360 242090e5
	cmp      sl, #0                   ; 02258364 00005ae3
	strh     sl, [r2, r1]             ; 02258368 b1a082e1
	ldr      r2, [r0, #0x24]          ; 0225836C 242090e5
	add      r2, r2, r1               ; 02258370 012082e0
	strh     sl, [r2, #2]             ; 02258374 b2a0c2e1
	ldr      r2, [r0, #0x24]          ; 02258378 242090e5
	add      r3, r2, r1               ; 0225837C 013082e0
	ldrh     r2, [r3, #4]             ; 02258380 b420d3e1
	orr      r2, r2, #2               ; 02258384 022082e3
	strh     r2, [r3, #4]             ; 02258388 b420c3e1
	ldr      r2, [r0, #0x24]          ; 0225838C 242090e5
	add      r3, r2, r1               ; 02258390 013082e0
	ldrh     r2, [r3, #4]             ; 02258394 b420d3e1
	orr      r2, r2, #4               ; 02258398 042082e3
	strh     r2, [r3, #4]             ; 0225839C b420c3e1
	ldr      r2, [r0, #0x24]          ; 022583A0 242090e5
	add      r2, r2, r1               ; 022583A4 012082e0
	ldrh     r1, [r2, #4]             ; 022583A8 b410d2e1
	orr      r1, r1, #0x20            ; 022583AC 201081e3
	strh     r1, [r2, #4]             ; 022583B0 b410c2e1
	ldrgt    r1, [r0]                 ; 022583B4 001090c5
	orrgt    r1, r1, #0x800           ; 022583B8 021b81c3
	strgt    r1, [r0]                 ; 022583BC 001080c5
	tst      r7, #4                   ; 022583C0 040017e3
	bne      .loc_022583D0            ; 022583C4 0100001a
	orr      r0, r6, #4               ; 022583C8 040086e3
	bl       Sub_022559BC             ; 022583CC 7af5ffeb
.loc_022583D0:
	mov      r5, #2                   ; 022583D0 0250a0e3
	b        .loc_022583E4            ; 022583D4 020000ea
.loc_022583D8:
	add      r2, r2, #1               ; 022583D8 012082e2
	cmp      r2, #3                   ; 022583DC 030052e3
	blt      .loc_02258320            ; 022583E0 ceffffba
.loc_022583E4:
	cmp      r5, #0                   ; 022583E4 000055e3
	bne      .loc_022584B4            ; 022583E8 3100001a
	ldr      r0, [fp, #0x2c]          ; 022583EC 2c009be5
	mov      r1, #0x80                ; 022583F0 8010a0e3
	bl       UiFindEntryByMask        ; 022583F4 0bf9ffeb
	movs     r4, r0                   ; 022583F8 0040b0e1
	beq      .loc_022584B4            ; 022583FC 2c00000a
	ldr      r0, [r4]                 ; 02258400 000094e5
	tst      r0, #0x200               ; 02258404 020c10e3
	bne      .loc_022584B4            ; 02258408 2900001a
	mov      r0, #0x1b                ; 0225840C 1b00a0e3
	mla      r1, r8, r0, sb           ; 02258410 989021e0
	mov      r0, #6                   ; 02258414 0600a0e3
	mul      r0, r1, r0               ; 02258418 910000e0
	ldr      r1, [r4, #0x20]          ; 0225841C 201094e5
	add      r1, r1, r0               ; 02258420 001081e0
	ldrh     r1, [r1, #4]             ; 02258424 b410d1e1
	lsl      r2, r1, #0x1f            ; 02258428 812fa0e1
	lsrs     r2, r2, #0x1f            ; 0225842C a22fb0e1
	beq      .loc_022584B4            ; 02258430 1f00000a
	lsl      r1, r1, #0x1b            ; 02258434 811da0e1
	lsrs     r1, r1, #0x1f            ; 02258438 a11fb0e1
	bne      .loc_022584B4            ; 0225843C 1c00001a
	ldr      r1, [r4, #0x24]          ; 02258440 241094e5
	cmp      sl, #0                   ; 02258444 00005ae3
	strh     sl, [r1, r0]             ; 02258448 b0a081e1
	ldr      r1, [r4, #0x24]          ; 0225844C 241094e5
	add      r1, r1, r0               ; 02258450 001081e0
	strh     sl, [r1, #2]             ; 02258454 b2a0c1e1
	ldr      r1, [r4, #0x24]          ; 02258458 241094e5
	add      r2, r1, r0               ; 0225845C 002081e0
	ldrh     r1, [r2, #4]             ; 02258460 b410d2e1
	orr      r1, r1, #2               ; 02258464 021081e3
	strh     r1, [r2, #4]             ; 02258468 b410c2e1
	ldr      r1, [r4, #0x24]          ; 0225846C 241094e5
	add      r2, r1, r0               ; 02258470 002081e0
	ldrh     r1, [r2, #4]             ; 02258474 b410d2e1
	orr      r1, r1, #4               ; 02258478 041081e3
	strh     r1, [r2, #4]             ; 0225847C b410c2e1
	ldr      r1, [r4, #0x24]          ; 02258480 241094e5
	add      r1, r1, r0               ; 02258484 001081e0
	ldrh     r0, [r1, #4]             ; 02258488 b400d1e1
	orr      r0, r0, #0x20            ; 0225848C 200080e3
	strh     r0, [r1, #4]             ; 02258490 b400c1e1
	ldrgt    r0, [r4]                 ; 02258494 000094c5
	orrgt    r0, r0, #0x800           ; 02258498 020b80c3
	strgt    r0, [r4]                 ; 0225849C 000084c5
	tst      r7, #4                   ; 022584A0 040017e3
	bne      .loc_022584B0            ; 022584A4 0100001a
	orr      r0, r6, #1               ; 022584A8 010086e3
	bl       Sub_022559BC             ; 022584AC 42f5ffeb
.loc_022584B0:
	mov      r5, #3                   ; 022584B0 0350a0e3
.loc_022584B4:
	cmp      r5, #0                   ; 022584B4 000055e3
	bne      .loc_02258558            ; 022584B8 2600001a
	ldr      r0, [fp, #0x2c]          ; 022584BC 2c009be5
	mov      r1, #0x20                ; 022584C0 2010a0e3
	bl       UiFindEntryByMask        ; 022584C4 d7f8ffeb
	movs     r4, r0                   ; 022584C8 0040b0e1
	beq      .loc_02258558            ; 022584CC 2100000a
	ldr      r0, [r4]                 ; 022584D0 000094e5
	tst      r0, #0x200               ; 022584D4 020c10e3
	bne      .loc_02258558            ; 022584D8 1e00001a
	mov      r1, #0x1b                ; 022584DC 1b10a0e3
	mla      r2, r8, r1, sb           ; 022584E0 989122e0
	ldr      r3, [r4, #0x20]          ; 022584E4 203094e5
	mov      r1, #6                   ; 022584E8 0610a0e3
	mla      r1, r2, r1, r3           ; 022584EC 923121e0
	ldrh     r1, [r1, #4]             ; 022584F0 b410d1e1
	lsl      r1, r1, #0x1f            ; 022584F4 811fa0e1
	lsrs     r1, r1, #0x1f            ; 022584F8 a11fb0e1
	beq      .loc_02258558            ; 022584FC 1500000a
	cmp      sl, #0                   ; 02258500 00005ae3
	orrgt    r0, r0, #0x800           ; 02258504 020b80c3
	mov      r5, #0                   ; 02258508 0050a0e3
	strgt    r0, [r4]                 ; 0225850C 000084c5
	ldr      r1, [pc, #0xf0]          ; 02258510 f0109fe5
	mov      r3, r5                   ; 02258514 0530a0e1
	mov      r0, #3                   ; 02258518 0300a0e3
	mov      r2, #0x78                ; 0225851C 7820a0e3
	bl       Sub_0225C4D8             ; 02258520 ec0f00eb
	sub      r0, r5, #1               ; 02258524 010045e2
	bl       Sub_0225C5F4             ; 02258528 311000eb
	tst      r7, #4                   ; 0225852C 040017e3
	bne      .loc_0225853C            ; 02258530 0100001a
	mov      r0, #2                   ; 02258534 0200a0e3
	bl       Sub_022559BC             ; 02258538 1ff5ffeb
.loc_0225853C:
	bl       Sub_0225EA80             ; 0225853C 4f1900eb
	bl       Sub_022564F0             ; 02258540 eaf7ffeb
	mov      r0, #0xa                 ; 02258544 0a00a0e3
	mov      r1, #0x1e                ; 02258548 1e10a0e3
	mov      r2, #8                   ; 0225854C 0820a0e3
	bl       Sub_02254E04             ; 02258550 2bf2ffeb
	mov      r5, #4                   ; 02258554 0450a0e3
.loc_02258558:
	cmp      r5, #0                   ; 02258558 000055e3
	beq      .loc_022585CC            ; 0225855C 1a00000a
	tst      r7, #0x18                ; 02258560 180017e3
	beq      .loc_022585CC            ; 02258564 1800000a
	bl       UiMgrGet                 ; 02258568 bbf8ffeb
	mov      sl, r0                   ; 0225856C 00a0a0e1
	add      r2, sp, #0x10            ; 02258570 10208de2
	add      r3, sp, #0xc             ; 02258574 0c308de2
	mov      r0, sb                   ; 02258578 0900a0e1
	mov      r1, r8                   ; 0225857C 0810a0e1
	bl       Sub_02256F70             ; 02258580 7afaffeb
	mov      r0, #2                   ; 02258584 0200a0e3
	bl       RandRange                ; 02258588 1983f8eb
	ldr      r1, [r4]                 ; 0225858C 001094e5
	mov      r8, r0                   ; 02258590 0080a0e1
	tst      r1, #0x1c                ; 02258594 1c0011e3
	movne    sb, #0                   ; 02258598 0090a013
	mov      r0, #2                   ; 0225859C 0200a0e3
	moveq    sb, #4                   ; 022585A0 0490a003
	bl       RandRange                ; 022585A4 1283f8eb
	add      r0, r0, #1               ; 022585A8 010080e2
	stm      sp, {r0, r8, sb}         ; 022585AC 01038de8
	ldr      r1, [sp, #0x10]          ; 022585B0 10109de5
	ldr      r2, [sp, #0xc]           ; 022585B4 0c209de5
	ldr      r0, [sl, #0x30]          ; 022585B8 30009ae5
	sub      r1, r1, #5               ; 022585BC 051041e2
	sub      r2, r2, #5               ; 022585C0 052042e2
	mov      r3, #0xb                 ; 022585C4 0b30a0e3
	bl       Sub_02254FF0             ; 022585C8 88f2ffeb
.loc_022585CC:
	cmp      r5, #0                   ; 022585CC 000055e3
	bne      .loc_022585FC            ; 022585D0 0900001a
	cmp      r4, #0                   ; 022585D4 000054e3
	beq      .loc_022585E8            ; 022585D8 0200000a
	ldr      r0, [r4]                 ; 022585DC 000094e5
	tst      r0, #0x200               ; 022585E0 020c10e3
	bne      .loc_022585FC            ; 022585E4 0400001a
.loc_022585E8:
	tst      r7, #4                   ; 022585E8 040017e3
	bne      .loc_022585F8            ; 022585EC 0100001a
	orr      r0, r6, #8               ; 022585F0 080086e3
	bl       Sub_022559BC             ; 022585F4 f0f4ffeb
.loc_022585F8:
	mov      r5, #1                   ; 022585F8 0150a0e3
.loc_022585FC:
	mov      r0, r5                   ; 022585FC 0500a0e1
	add      sp, sp, #0x14            ; 02258600 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02258604 f08fbde8
	.word    0x00000FE8          ; 02258608


Sub_0225860C::
; Uses multiply instructions
; arm at 0x0225860C, 0x9C bytes
; calls: Sub_022565A0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225860C 70402de9
	mov      r4, r0                   ; 02258610 0040a0e1
	mov      r0, #0x100               ; 02258614 010ca0e3
	mov      r6, r1                   ; 02258618 0160a0e1
	mov      r5, r2                   ; 0225861C 0250a0e1
	bl       Sub_022565A0             ; 02258620 def7ffeb
	cmp      r0, #0                   ; 02258624 000050e3
	popeq    {r4, r5, r6, pc}         ; 02258628 7080bd08
	mov      r1, #0x1b                ; 0225862C 1b10a0e3
	mla      r2, r5, r1, r6           ; 02258630 956122e0
	mov      r1, #6                   ; 02258634 0610a0e3
	mul      r1, r2, r1               ; 02258638 920101e0
	ldr      r2, [r0, #0x20]          ; 0225863C 202090e5
	add      r2, r2, r1               ; 02258640 012082e0
	ldrsh    r2, [r2, #2]             ; 02258644 f220d2e1
	cmp      r2, #0                   ; 02258648 000052e3
	popne    {r4, r5, r6, pc}         ; 0225864C 7080bd18
	ldr      r2, [r0, #0x24]          ; 02258650 242090e5
	add      r3, r2, r1               ; 02258654 013082e0
	ldrh     r2, [r3, #4]             ; 02258658 b420d3e1
	orr      r2, r2, #2               ; 0225865C 022082e3
	strh     r2, [r3, #4]             ; 02258660 b420c3e1
	ldr      r2, [r0, #0x24]          ; 02258664 242090e5
	add      r3, r2, r1               ; 02258668 013082e0
	ldrh     r2, [r3, #4]             ; 0225866C b420d3e1
	orr      r2, r2, #0x20            ; 02258670 202082e3
	strh     r2, [r3, #4]             ; 02258674 b420c3e1
	ldr      r2, [r0, #0x24]          ; 02258678 242090e5
	add      r2, r2, r1               ; 0225867C 012082e0
	strh     r4, [r2, #2]             ; 02258680 b240c2e1
	ldr      r2, [r0, #0x24]          ; 02258684 242090e5
	strh     r4, [r2, r1]             ; 02258688 b14082e1
	ldrsh    r1, [r0, #0xe]           ; 0225868C fe10d0e1
	add      r1, r1, #1               ; 02258690 011081e2
	strh     r1, [r0, #0xe]           ; 02258694 be10c0e1
	ldrsh    r1, [r0, #0x12]          ; 02258698 f211d0e1
	add      r1, r1, #1               ; 0225869C 011081e2
	strh     r1, [r0, #0x12]          ; 022586A0 b211c0e1
	pop      {r4, r5, r6, pc}         ; 022586A4 7080bde8


Sub_022586A8::
; General logic (not yet identified)
; arm at 0x022586A8, 0x34 bytes
; calls: Sub_022565A0, Sub_022586DC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022586A8 70402de9
	mov      r6, r0                   ; 022586AC 0060a0e1
	mov      r0, #0x80                ; 022586B0 8000a0e3
	mov      r5, r1                   ; 022586B4 0150a0e1
	mov      r4, r2                   ; 022586B8 0240a0e1
	bl       Sub_022565A0             ; 022586BC b7f7ffeb
	cmp      r0, #0                   ; 022586C0 000050e3
	popeq    {r4, r5, r6, pc}         ; 022586C4 7080bd08
	mov      r1, r6                   ; 022586C8 0610a0e1
	mov      r2, r5                   ; 022586CC 0520a0e1
	mov      r3, r4                   ; 022586D0 0430a0e1
	bl       Sub_022586DC             ; 022586D4 000000eb
	pop      {r4, r5, r6, pc}         ; 022586D8 7080bde8


Sub_022586DC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022586DC, 0x50 bytes
; called from 2 known site(s)
	.arm
	mov      ip, #0x1b                ; 022586DC 1bc0a0e3
	mla      ip, r3, ip, r2           ; 022586E0 932c2ce0
	mov      r2, #6                   ; 022586E4 0620a0e3
	mul      r2, ip, r2               ; 022586E8 9c0202e0
	ldr      r3, [r0, #0x24]          ; 022586EC 243090e5
	add      ip, r3, r2               ; 022586F0 02c083e0
	ldrh     r3, [ip, #4]             ; 022586F4 b430dce1
	orr      r3, r3, #2               ; 022586F8 023083e3
	strh     r3, [ip, #4]             ; 022586FC b430cce1
	ldr      r3, [r0, #0x24]          ; 02258700 243090e5
	add      ip, r3, r2               ; 02258704 02c083e0
	ldrh     r3, [ip, #4]             ; 02258708 b430dce1
	orr      r3, r3, #0x20            ; 0225870C 203083e3
	strh     r3, [ip, #4]             ; 02258710 b430cce1
	ldr      r3, [r0, #0x24]          ; 02258714 243090e5
	add      r3, r3, r2               ; 02258718 023083e0
	strh     r1, [r3, #2]             ; 0225871C b210c3e1
	ldr      r0, [r0, #0x24]          ; 02258720 240090e5
	strh     r1, [r0, r2]             ; 02258724 b21080e1
	bx       lr                       ; 02258728 1eff2fe1


Sub_0225872C::
; Uses multiply instructions
; arm at 0x0225872C, 0x1C4 bytes
; calls: UiMgrGet, Sub_022559BC, Sub_0225EA80, Sub_022564F0, Sub_02254E04, Sub_0225C4D8, Sub_0225C5F4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225872C f8402de9
	mov      r4, r3                   ; 02258730 0340a0e1
	ldr      r3, [r4]                 ; 02258734 003094e5
	mov      r7, r0                   ; 02258738 0070a0e1
	mov      r6, r1                   ; 0225873C 0160a0e1
	mov      r5, r2                   ; 02258740 0250a0e1
	tst      r3, #0x200               ; 02258744 020c13e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02258748 f880bd18
	bl       UiMgrGet                 ; 0225874C 42f8ffeb
	cmp      r7, #0                   ; 02258750 000057e3
	ldrgt    r0, [r4]                 ; 02258754 000094c5
	orrgt    r0, r0, #0x800           ; 02258758 020b80c3
	strgt    r0, [r4]                 ; 0225875C 000084c5
	mov      r0, #0x1b                ; 02258760 1b00a0e3
	mla      r2, r5, r0, r6           ; 02258764 956022e0
	ldr      r0, [r4]                 ; 02258768 000094e5
	tst      r0, #0x1c                ; 0225876C 1c0010e3
	beq      .loc_022587FC            ; 02258770 2100000a
	mov      r0, #6                   ; 02258774 0600a0e3
	mul      r1, r2, r0               ; 02258778 920001e0
	ldr      r0, [r4, #0x20]          ; 0225877C 200094e5
	add      r0, r0, r1               ; 02258780 010080e0
	ldrh     r0, [r0, #4]             ; 02258784 b400d0e1
	lsl      r2, r0, #0x1f            ; 02258788 802fa0e1
	lsrs     r2, r2, #0x1f            ; 0225878C a22fb0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02258790 f880bd08
	lsl      r0, r0, #0x1b            ; 02258794 800da0e1
	lsrs     r0, r0, #0x1f            ; 02258798 a00fb0e1
	popne    {r3, r4, r5, r6, r7, pc} ; 0225879C f880bd18
	ldr      r2, [r4, #0x24]          ; 022587A0 242094e5
	mov      r0, #4                   ; 022587A4 0400a0e3
	strh     r7, [r2, r1]             ; 022587A8 b17082e1
	ldr      r2, [r4, #0x24]          ; 022587AC 242094e5
	add      r2, r2, r1               ; 022587B0 012082e0
	strh     r7, [r2, #2]             ; 022587B4 b270c2e1
	ldr      r2, [r4, #0x24]          ; 022587B8 242094e5
	add      r3, r2, r1               ; 022587BC 013082e0
	ldrh     r2, [r3, #4]             ; 022587C0 b420d3e1
	orr      r2, r2, #2               ; 022587C4 022082e3
	strh     r2, [r3, #4]             ; 022587C8 b420c3e1
	ldr      r2, [r4, #0x24]          ; 022587CC 242094e5
	add      r3, r2, r1               ; 022587D0 013082e0
	ldrh     r2, [r3, #4]             ; 022587D4 b420d3e1
	orr      r2, r2, #4               ; 022587D8 042082e3
	strh     r2, [r3, #4]             ; 022587DC b420c3e1
	ldr      r2, [r4, #0x24]          ; 022587E0 242094e5
	add      r2, r2, r1               ; 022587E4 012082e0
	ldrh     r1, [r2, #4]             ; 022587E8 b410d2e1
	orr      r1, r1, #0x20            ; 022587EC 201081e3
	strh     r1, [r2, #4]             ; 022587F0 b410c2e1
	bl       Sub_022559BC             ; 022587F4 70f4ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 022587F8 f880bde8
.loc_022587FC:
	tst      r0, #0x80                ; 022587FC 800010e3
	beq      .loc_02258884            ; 02258800 1f00000a
	mov      r0, #6                   ; 02258804 0600a0e3
	mul      r0, r2, r0               ; 02258808 920000e0
	ldr      r1, [r4, #0x20]          ; 0225880C 201094e5
	add      r1, r1, r0               ; 02258810 001081e0
	ldrh     r1, [r1, #4]             ; 02258814 b410d1e1
	lsl      r2, r1, #0x1f            ; 02258818 812fa0e1
	lsrs     r2, r2, #0x1f            ; 0225881C a22fb0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02258820 f880bd08
	lsl      r1, r1, #0x1b            ; 02258824 811da0e1
	lsrs     r1, r1, #0x1f            ; 02258828 a11fb0e1
	popne    {r3, r4, r5, r6, r7, pc} ; 0225882C f880bd18
	ldr      r1, [r4, #0x24]          ; 02258830 241094e5
	strh     r7, [r1, r0]             ; 02258834 b07081e1
	ldr      r1, [r4, #0x24]          ; 02258838 241094e5
	add      r1, r1, r0               ; 0225883C 001081e0
	strh     r7, [r1, #2]             ; 02258840 b270c1e1
	ldr      r1, [r4, #0x24]          ; 02258844 241094e5
	add      r2, r1, r0               ; 02258848 002081e0
	ldrh     r1, [r2, #4]             ; 0225884C b410d2e1
	orr      r1, r1, #2               ; 02258850 021081e3
	strh     r1, [r2, #4]             ; 02258854 b410c2e1
	ldr      r1, [r4, #0x24]          ; 02258858 241094e5
	add      r2, r1, r0               ; 0225885C 002081e0
	ldrh     r1, [r2, #4]             ; 02258860 b410d2e1
	orr      r1, r1, #4               ; 02258864 041081e3
	strh     r1, [r2, #4]             ; 02258868 b410c2e1
	ldr      r1, [r4, #0x24]          ; 0225886C 241094e5
	add      r1, r1, r0               ; 02258870 001081e0
	ldrh     r0, [r1, #4]             ; 02258874 b400d1e1
	orr      r0, r0, #0x20            ; 02258878 200080e3
	strh     r0, [r1, #4]             ; 0225887C b400c1e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02258880 f880bde8
.loc_02258884:
	tst      r0, #0x20                ; 02258884 200010e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02258888 f880bd08
	ldr      r1, [r4, #0x20]          ; 0225888C 201094e5
	mov      r0, #6                   ; 02258890 0600a0e3
	mla      r0, r2, r0, r1           ; 02258894 921020e0
	ldrh     r0, [r0, #4]             ; 02258898 b400d0e1
	lsl      r0, r0, #0x1f            ; 0225889C 800fa0e1
	lsrs     r0, r0, #0x1f            ; 022588A0 a00fb0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 022588A4 f880bd08
	bl       Sub_0225EA80             ; 022588A8 741800eb
	bl       Sub_022564F0             ; 022588AC 0ff7ffeb
	mov      r5, #8                   ; 022588B0 0850a0e3
	mov      r2, r5                   ; 022588B4 0520a0e1
	mov      r0, #0xa                 ; 022588B8 0a00a0e3
	mov      r1, #0x1e                ; 022588BC 1e10a0e3
	bl       Sub_02254E04             ; 022588C0 4ff1ffeb
	mov      r4, #0                   ; 022588C4 0040a0e3
	add      r1, r5, #0xfe0           ; 022588C8 fe1e85e2
	mov      r0, #3                   ; 022588CC 0300a0e3
	mov      r2, #0x78                ; 022588D0 7820a0e3
	mov      r3, r4                   ; 022588D4 0430a0e1
	bl       Sub_0225C4D8             ; 022588D8 fe0e00eb
	sub      r0, r4, #1               ; 022588DC 010044e2
	bl       Sub_0225C5F4             ; 022588E0 430f00eb
	mov      r0, #2                   ; 022588E4 0200a0e3
	bl       Sub_022559BC             ; 022588E8 33f4ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 022588EC f880bde8


Sub_022588F0::
; Uses multiply instructions
; Contains a loop
; arm at 0x022588F0, 0xC8 bytes
; calls: UiMgrGet
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022588F0 f0472de9
	bl       UiMgrGet                 ; 022588F4 d8f7ffeb
	movs     r8, r0                   ; 022588F8 0080b0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 022588FC f087bd08
	mov      r7, #0                   ; 02258900 0070a0e3
.loc_02258904:
	ldr      r0, [r8, #0x2c]          ; 02258904 2c0098e5
	ldr      r1, [r0, r7, lsl #6]     ; 02258908 071390e7
	tst      r1, #1                   ; 0225890C 010011e3
	beq      .loc_022589A8            ; 02258910 2400000a
	add      r1, r0, r7, lsl #6       ; 02258914 071380e0
	ldr      r3, [r1, #0x34]          ; 02258918 343091e5
	ldr      r2, [r1, #0x2c]          ; 0225891C 2c2091e5
	ldr      sb, [r1, #0x30]          ; 02258920 309091e5
	ldr      r1, [r1, #0x38]          ; 02258924 381091e5
	sub      r2, r3, r2               ; 02258928 022043e0
	cmp      sb, r1                   ; 0225892C 010059e1
	add      r2, r2, #1               ; 02258930 012082e2
	bge      .loc_02258984            ; 02258934 120000aa
	mov      r1, #6                   ; 02258938 0610a0e3
	mul      sl, r2, r1               ; 0225893C 92010ae0
	mov      r6, #0                   ; 02258940 0060a0e3
	mov      r4, #0x1b                ; 02258944 1b40a0e3
	mov      r5, r1                   ; 02258948 0150a0e1
.loc_0225894C:
	add      r1, r0, r7, lsl #6       ; 0225894C 071380e0
	ldr      r0, [r1, #0x2c]          ; 02258950 2c0091e5
	ldr      r2, [r1, #0x24]          ; 02258954 242091e5
	mla      r1, sb, r4, r0           ; 02258958 990421e0
	mla      r0, r1, r5, r2           ; 0225895C 912520e0
	mov      r1, r6                   ; 02258960 0610a0e1
	mov      r2, sl                   ; 02258964 0a20a0e1
	bl       MiCpuFill8               ; 02258968 86bdf6eb
	ldr      r0, [r8, #0x2c]          ; 0225896C 2c0098e5
	add      sb, sb, #1               ; 02258970 019089e2
	add      r1, r0, r7, lsl #6       ; 02258974 071380e0
	ldr      r1, [r1, #0x38]          ; 02258978 381091e5
	cmp      sb, r1                   ; 0225897C 010059e1
	blt      .loc_0225894C            ; 02258980 f1ffffba
.loc_02258984:
	add      r0, r0, r7, lsl #6       ; 02258984 070380e0
	ldr      r0, [r0, #0x1c]          ; 02258988 1c0090e5
	mov      r1, #0                   ; 0225898C 0010a0e3
	mov      r2, #0x100               ; 02258990 012ca0e3
	bl       MiCpuFill8               ; 02258994 7bbdf6eb
	ldr      r1, [r8, #0x2c]          ; 02258998 2c1098e5
	ldr      r0, [r1, r7, lsl #6]     ; 0225899C 070391e7
	bic      r0, r0, #0x800           ; 022589A0 020bc0e3
	str      r0, [r1, r7, lsl #6]     ; 022589A4 070381e7
.loc_022589A8:
	add      r7, r7, #1               ; 022589A8 017087e2
	cmp      r7, #6                   ; 022589AC 060057e3
	blt      .loc_02258904            ; 022589B0 d3ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022589B4 f087bde8


Sub_022589B8::
; Uses multiply instructions
; Contains a loop
; arm at 0x022589B8, 0x200 bytes
; calls: Sub_022586A8, Sub_022559BC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022589B8 f84f2de9
	mov      sl, r0                   ; 022589BC 00a0a0e1
	ldr      r6, [sl, #0x30]          ; 022589C0 30609ae5
	ldr      r0, [sl, #0x38]          ; 022589C4 38009ae5
	ldr      r7, [sl, #0x24]          ; 022589C8 24709ae5
	ldr      r8, [sl, #0x20]          ; 022589CC 20809ae5
	cmp      r6, r0                   ; 022589D0 000056e1
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022589D4 f88fbda8
.loc_022589D8:
	ldr      r5, [sl, #0x2c]          ; 022589D8 2c509ae5
	ldr      r0, [sl, #0x34]          ; 022589DC 34009ae5
	cmp      r5, r0                   ; 022589E0 000055e1
	bge      .loc_02258B90            ; 022589E4 690000aa
	mov      r0, #0x1b                ; 022589E8 1b00a0e3
	mul      r0, r6, r0               ; 022589EC 960000e0
	str      r0, [sp]                 ; 022589F0 00008de5
	mov      fp, #0x1b                ; 022589F4 1bb0a0e3
	mov      r4, #6                   ; 022589F8 0640a0e3
.loc_022589FC:
	ldr      r0, [sp]                 ; 022589FC 00009de5
	add      r1, r5, r0               ; 02258A00 001085e0
	mov      r0, #6                   ; 02258A04 0600a0e3
	mul      r2, r1, r0               ; 02258A08 910002e0
	add      sb, r8, r2               ; 02258A0C 029088e0
	ldrh     r0, [sb, #4]             ; 02258A10 b400d9e1
	lsl      r0, r0, #0x1f            ; 02258A14 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02258A18 a00fb0e1
	beq      .loc_02258B80            ; 02258A1C 5700000a
	add      r1, r7, r2               ; 02258A20 021087e0
	ldrh     r0, [r1, #4]             ; 02258A24 b400d1e1
	lsl      r0, r0, #0x1a            ; 02258A28 000da0e1
	lsrs     r0, r0, #0x1f            ; 02258A2C a00fb0e1
	beq      .loc_02258B80            ; 02258A30 5200000a
	ldrsh    r0, [r1, #2]             ; 02258A34 f200d1e1
	ldrsh    r1, [sb, #2]             ; 02258A38 f210d9e1
	add      r0, r1, r0               ; 02258A3C 000081e0
	lsl      r0, r0, #0x10            ; 02258A40 0008a0e1
	asr      r0, r0, #0x10            ; 02258A44 4008a0e1
	cmp      r0, #0x64                ; 02258A48 640050e3
	movge    r0, #0x64                ; 02258A4C 6400a0a3
	bge      .loc_02258A5C            ; 02258A50 010000aa
	cmp      r0, #0                   ; 02258A54 000050e3
	movle    r0, #0                   ; 02258A58 0000a0d3
.loc_02258A5C:
	strh     r0, [sb, #2]             ; 02258A5C b200c9e1
	cmp      r0, #1                   ; 02258A60 010050e3
	ldrh     r0, [sb, #4]             ; 02258A64 b400d9e1
	lsl      r0, r0, #0x1b            ; 02258A68 800da0e1
	bge      .loc_02258ADC            ; 02258A6C 1a0000aa
	lsrs     r0, r0, #0x1f            ; 02258A70 a00fb0e1
	bne      .loc_02258A90            ; 02258A74 0500001a
	ldr      r0, [pc, #0x124]         ; 02258A78 24019fe5
	ldr      r0, [r0, #8]             ; 02258A7C 080090e5
	cmp      r0, #0                   ; 02258A80 000050e3
	subgt    r1, r0, #1               ; 02258A84 011040c2
	ldrgt    r0, [pc, #0x114]         ; 02258A88 14019fc5
	strgt    r1, [r0, #8]             ; 02258A8C 081080c5
.loc_02258A90:
	ldr      r0, [pc, #0x110]         ; 02258A90 10019fe5
	mov      r1, r5                   ; 02258A94 0510a0e1
	mov      r2, r6                   ; 02258A98 0620a0e1
	bl       Sub_022586A8             ; 02258A9C 01ffffeb
	ldrh     r0, [sb, #4]             ; 02258AA0 b400d9e1
	orr      r0, r0, #0x10            ; 02258AA4 100080e3
	strh     r0, [sb, #4]             ; 02258AA8 b400c9e1
	ldrsh    r1, [sl, #0x10]          ; 02258AAC f011dae1
	ldr      r0, [pc, #0xf4]          ; 02258AB0 f4009fe5
	cmp      r1, r0                   ; 02258AB4 000051e1
	movlt    r0, r1                   ; 02258AB8 0100a0b1
	addlt    r0, r0, #1               ; 02258ABC 010080b2
	strhlt   r0, [sl, #0x10]          ; 02258AC0 b001cab1
	mov      r0, #0x400               ; 02258AC4 010ba0e3
	bl       Sub_022559BC             ; 02258AC8 bbf3ffeb
	ldrsh    r0, [sl, #0xe]           ; 02258ACC fe00dae1
	sub      r0, r0, #1               ; 02258AD0 010040e2
	strh     r0, [sl, #0xe]           ; 02258AD4 be00cae1
	b        .loc_02258B00            ; 02258AD8 080000ea
.loc_02258ADC:
	lsrs     r0, r0, #0x1f            ; 02258ADC a00fb0e1
	ldrne    r0, [pc, #0xbc]          ; 02258AE0 bc009f15
	ldrne    r0, [r0, #8]             ; 02258AE4 08009015
	addne    r1, r0, #1               ; 02258AE8 01108012
	ldrne    r0, [pc, #0xb0]          ; 02258AEC b0009f15
	strne    r1, [r0, #8]             ; 02258AF0 08108015
	ldrh     r0, [sb, #4]             ; 02258AF4 b400d9e1
	bic      r0, r0, #0x10            ; 02258AF8 1000c0e3
	strh     r0, [sb, #4]             ; 02258AFC b400c9e1
.loc_02258B00:
	lsr      r1, r5, #0x1f            ; 02258B00 a51fa0e1
	rsb      r0, r1, r5, lsl #31      ; 02258B04 850f61e0
	adds     r0, r1, r0, ror #31      ; 02258B08 e00f91e0
	; ptr 0x0226257C
	ldrne    r2, [pc, #0x9c]          ; 02258B0C 9c209f15
	mov      r0, #0                   ; 02258B10 0000a0e3
	; ptr 0x02262544
	ldreq    r2, [pc, #0x98]          ; 02258B14 98209f05
.loc_02258B18:
	ldr      r3, [r2, r0, lsl #3]     ; 02258B18 803192e7
	add      r1, r2, r0, lsl #3       ; 02258B1C 801182e0
	add      r3, r5, r3               ; 02258B20 033085e0
	ldr      r1, [r1, #4]             ; 02258B24 041091e5
	add      r1, r6, r1               ; 02258B28 011086e0
	mla      r3, r1, fp, r3           ; 02258B2C 913b23e0
	mul      r1, r3, r4               ; 02258B30 930401e0
	add      r3, r8, r1               ; 02258B34 013088e0
	ldrh     r3, [r3, #4]             ; 02258B38 b430d3e1
	lsl      sb, r3, #0x1f            ; 02258B3C 839fa0e1
	lsrs     sb, sb, #0x1f            ; 02258B40 a99fb0e1
	beq      .loc_02258B74            ; 02258B44 0a00000a
	lsl      r3, r3, #0x1b            ; 02258B48 833da0e1
	lsrs     r3, r3, #0x1f            ; 02258B4C a33fb0e1
	beq      .loc_02258B64            ; 02258B50 0300000a
	add      r3, r7, r1               ; 02258B54 013087e0
	ldrsh    r3, [r3, #2]             ; 02258B58 f230d3e1
	cmp      r3, #0                   ; 02258B5C 000053e3
	ble      .loc_02258B74            ; 02258B60 030000da
.loc_02258B64:
	add      r3, r7, r1               ; 02258B64 013087e0
	ldrh     r1, [r3, #4]             ; 02258B68 b410d3e1
	orr      r1, r1, #0x20            ; 02258B6C 201081e3
	strh     r1, [r3, #4]             ; 02258B70 b410c3e1
.loc_02258B74:
	add      r0, r0, #1               ; 02258B74 010080e2
	cmp      r0, #6                   ; 02258B78 060050e3
	blt      .loc_02258B18            ; 02258B7C e5ffffba
.loc_02258B80:
	add      r5, r5, #1               ; 02258B80 015085e2
	ldr      r0, [sl, #0x34]          ; 02258B84 34009ae5
	cmp      r5, r0                   ; 02258B88 000055e1
	blt      .loc_022589FC            ; 02258B8C 9affffba
.loc_02258B90:
	ldr      r0, [sl, #0x38]          ; 02258B90 38009ae5
	add      r6, r6, #1               ; 02258B94 016086e2
	cmp      r6, r0                   ; 02258B98 000056e1
	blt      .loc_022589D8            ; 02258B9C 8dffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02258BA0 f88fbde8
	.word    0x02263E90          ; 02258BA4
	.word    0xFFFFD8F1          ; 02258BA8
	.word    0x000003E7          ; 02258BAC
	.word    0x0226257C          ; 02258BB0
	.word    0x02262544          ; 02258BB4


Sub_02258BB8::
; Uses multiply instructions
; Contains a loop
; arm at 0x02258BB8, 0x2AC bytes
; calls: Sub_02256F70, Sub_02254FF0, Sub_0225EA80, Sub_022564F0, Sub_02254E04, Sub_0225C4D8, Sub_0225C5F4, Sub_022559BC ...
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02258BB8 f84f2de9
	sub      sp, sp, #0x28            ; 02258BBC 28d04de2
	mov      sl, r0                   ; 02258BC0 00a0a0e1
	ldr      r6, [sl, #0x30]          ; 02258BC4 30609ae5
	ldr      r0, [sl, #0x38]          ; 02258BC8 38009ae5
	ldr      r7, [sl, #0x24]          ; 02258BCC 24709ae5
	ldr      r8, [sl, #0x20]          ; 02258BD0 20809ae5
	str      r1, [sp, #0xc]           ; 02258BD4 0c108de5
	cmp      r6, r0                   ; 02258BD8 000056e1
	addge    sp, sp, #0x28            ; 02258BDC 28d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02258BE0 f88fbda8
.loc_02258BE4:
	ldr      r5, [sl, #0x2c]          ; 02258BE4 2c509ae5
	ldr      r0, [sl, #0x34]          ; 02258BE8 34009ae5
	cmp      r5, r0                   ; 02258BEC 000055e1
	bge      .loc_02258E40            ; 02258BF0 920000aa
	mov      r0, #0x1b                ; 02258BF4 1b00a0e3
	mul      r0, r6, r0               ; 02258BF8 960000e0
	str      r0, [sp, #0x14]          ; 02258BFC 14008de5
	mvn      r0, #0                   ; 02258C00 0000e0e3
	str      r0, [sp, #0x18]          ; 02258C04 18008de5
	add      r0, r0, #0x3e8           ; 02258C08 fa0f80e2
	str      r0, [sp, #0x1c]          ; 02258C0C 1c008de5
	mov      fp, #0x1b                ; 02258C10 1bb0a0e3
	mov      r4, #6                   ; 02258C14 0640a0e3
.loc_02258C18:
	ldr      r0, [sp, #0x14]          ; 02258C18 14009de5
	add      r1, r5, r0               ; 02258C1C 001085e0
	mov      r0, #6                   ; 02258C20 0600a0e3
	mul      r2, r1, r0               ; 02258C24 910002e0
	add      sb, r8, r2               ; 02258C28 029088e0
	ldrh     r0, [sb, #4]             ; 02258C2C b400d9e1
	lsl      r0, r0, #0x1f            ; 02258C30 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02258C34 a00fb0e1
	beq      .loc_02258E30            ; 02258C38 7c00000a
	add      r0, r7, r2               ; 02258C3C 020087e0
	str      r0, [sp, #0x10]          ; 02258C40 10008de5
	ldrh     r0, [r0, #4]             ; 02258C44 b400d0e1
	lsl      r0, r0, #0x1a            ; 02258C48 000da0e1
	lsrs     r0, r0, #0x1f            ; 02258C4C a00fb0e1
	ldrne    r0, [sp, #0x10]          ; 02258C50 10009d15
	ldrshne  r2, [r0, #2]             ; 02258C54 f220d011
	cmpne    r2, #0                   ; 02258C58 00005213
	beq      .loc_02258E30            ; 02258C5C 7300000a
	ldrsh    r0, [sb, #2]             ; 02258C60 f200d9e1
	ldrsh    r1, [sl, #0x16]          ; 02258C64 f611dae1
	sub      r0, r0, r2               ; 02258C68 020040e0
	lsl      r0, r0, #0x10            ; 02258C6C 0008a0e1
	cmp      r1, r0, asr #16          ; 02258C70 400851e1
	asr      r0, r0, #0x10            ; 02258C74 4008a0e1
	movle    r0, r1                   ; 02258C78 0100a0d1
	ble      .loc_02258C88            ; 02258C7C 010000da
	cmp      r0, #0                   ; 02258C80 000050e3
	movle    r0, #0                   ; 02258C84 0000a0d3
.loc_02258C88:
	strh     r0, [sb, #2]             ; 02258C88 b200c9e1
	cmp      r0, #1                   ; 02258C8C 010050e3
	bge      .loc_02258D74            ; 02258C90 370000aa
	ldr      r0, [sp, #0xc]           ; 02258C94 0c009de5
	cmp      r0, #0                   ; 02258C98 000050e3
	beq      .loc_02258CF0            ; 02258C9C 1300000a
	mov      r0, r5                   ; 02258CA0 0500a0e1
	mov      r1, r6                   ; 02258CA4 0610a0e1
	add      r2, sp, #0x24            ; 02258CA8 24208de2
	add      r3, sp, #0x20            ; 02258CAC 20308de2
	bl       Sub_02256F70             ; 02258CB0 aef8ffeb
	mov      r0, #2                   ; 02258CB4 0200a0e3
	bl       RandRange                ; 02258CB8 4d81f8eb
	add      r0, r0, #1               ; 02258CBC 010080e2
	str      r0, [sp]                 ; 02258CC0 00008de5
	ldr      r0, [sp, #0x18]          ; 02258CC4 18009de5
	mov      r3, #8                   ; 02258CC8 0830a0e3
	str      r0, [sp, #4]             ; 02258CCC 04008de5
	mov      r0, #4                   ; 02258CD0 0400a0e3
	str      r0, [sp, #8]             ; 02258CD4 08008de5
	ldr      r1, [sp, #0x24]          ; 02258CD8 24109de5
	ldr      r2, [sp, #0x20]          ; 02258CDC 20209de5
	ldr      r0, [sp, #0xc]           ; 02258CE0 0c009de5
	add      r1, r1, #5               ; 02258CE4 051081e2
	add      r2, r2, #4               ; 02258CE8 042082e2
	bl       Sub_02254FF0             ; 02258CEC bff0ffeb
.loc_02258CF0:
	bl       Sub_0225EA80             ; 02258CF0 621700eb
	bl       Sub_022564F0             ; 02258CF4 fdf5ffeb
	mov      r0, #0xa                 ; 02258CF8 0a00a0e3
	mov      r1, #0x1e                ; 02258CFC 1e10a0e3
	mov      r2, #8                   ; 02258D00 0820a0e3
	bl       Sub_02254E04             ; 02258D04 3ef0ffeb
	ldr      r1, [pc, #0x148]         ; 02258D08 48119fe5
	mov      r0, #3                   ; 02258D0C 0300a0e3
	mov      r2, #0x78                ; 02258D10 7820a0e3
	mov      r3, #0                   ; 02258D14 0030a0e3
	bl       Sub_0225C4D8             ; 02258D18 ee0d00eb
	ldr      r0, [sp, #0x18]          ; 02258D1C 18009de5
	bl       Sub_0225C5F4             ; 02258D20 330e00eb
	mov      r0, #2                   ; 02258D24 0200a0e3
	bl       Sub_022559BC             ; 02258D28 23f3ffeb
	ldrh     r0, [sb, #4]             ; 02258D2C b400d9e1
	lsl      r0, r0, #0x1b            ; 02258D30 800da0e1
	lsrs     r0, r0, #0x1f            ; 02258D34 a00fb0e1
	bne      .loc_02258DD0            ; 02258D38 2400001a
	ldrsh    r0, [sl, #0x12]          ; 02258D3C f201dae1
	ldrsh    r1, [sl, #0xe]           ; 02258D40 fe10dae1
	add      r0, r0, #1               ; 02258D44 010080e2
	add      r1, r1, #1               ; 02258D48 011081e2
	strh     r0, [sl, #0x12]          ; 02258D4C b201cae1
	ldr      r0, [sp, #0x10]          ; 02258D50 10009de5
	strh     r1, [sl, #0xe]           ; 02258D54 be10cae1
	ldrh     r0, [r0, #4]             ; 02258D58 b400d0e1
	orr      r1, r0, #0x10            ; 02258D5C 101080e3
	ldr      r0, [sp, #0x10]          ; 02258D60 10009de5
	strh     r1, [r0, #4]             ; 02258D64 b410c0e1
	ldrh     r0, [sb, #4]             ; 02258D68 b400d9e1
	orr      r0, r0, #0x10            ; 02258D6C 100080e3
	b        .loc_02258DCC            ; 02258D70 150000ea
.loc_02258D74:
	ldrh     r0, [sb, #4]             ; 02258D74 b400d9e1
	lsl      r0, r0, #0x1b            ; 02258D78 800da0e1
	lsrs     r0, r0, #0x1f            ; 02258D7C a00fb0e1
	beq      .loc_02258DD0            ; 02258D80 1200000a
	ldr      r0, [sp, #0x18]          ; 02258D84 18009de5
	mov      r1, r5                   ; 02258D88 0510a0e1
	add      r0, r0, #0x3e8           ; 02258D8C fa0f80e2
	mov      r2, r6                   ; 02258D90 0620a0e1
	bl       Sub_02258F74             ; 02258D94 760000eb
	mov      r0, #0x400               ; 02258D98 010ba0e3
	bl       Sub_022559BC             ; 02258D9C 06f3ffeb
	ldrsh    r1, [sl, #0x10]          ; 02258DA0 f011dae1
	ldr      r0, [sp, #0x1c]          ; 02258DA4 1c009de5
	cmp      r1, r0                   ; 02258DA8 000051e1
	movlt    r0, r1                   ; 02258DAC 0100a0b1
	addlt    r0, r0, #1               ; 02258DB0 010080b2
	strhlt   r0, [sl, #0x10]          ; 02258DB4 b001cab1
	ldrsh    r0, [sl, #0xe]           ; 02258DB8 fe00dae1
	sub      r0, r0, #1               ; 02258DBC 010040e2
	strh     r0, [sl, #0xe]           ; 02258DC0 be00cae1
	ldrh     r0, [sb, #4]             ; 02258DC4 b400d9e1
	bic      r0, r0, #0x10            ; 02258DC8 1000c0e3
.loc_02258DCC:
	strh     r0, [sb, #4]             ; 02258DCC b400c9e1
.loc_02258DD0:
	lsr      r1, r5, #0x1f            ; 02258DD0 a51fa0e1
	rsb      r0, r1, r5, lsl #31      ; 02258DD4 850f61e0
	adds     r0, r1, r0, ror #31      ; 02258DD8 e00f91e0
	; ptr 0x0226257C
	ldrne    r2, [pc, #0x78]          ; 02258DDC 78209f15
	mov      r1, #0                   ; 02258DE0 0010a0e3
	; ptr 0x02262544
	ldreq    r2, [pc, #0x74]          ; 02258DE4 74209f05
.loc_02258DE8:
	add      r0, r2, r1, lsl #3       ; 02258DE8 810182e0
	ldr      r3, [r2, r1, lsl #3]     ; 02258DEC 813192e7
	ldr      r0, [r0, #4]             ; 02258DF0 040090e5
	add      r3, r5, r3               ; 02258DF4 033085e0
	add      r0, r6, r0               ; 02258DF8 000086e0
	mla      r3, r0, fp, r3           ; 02258DFC 903b23e0
	mul      r0, r3, r4               ; 02258E00 930400e0
	add      r3, r8, r0               ; 02258E04 003088e0
	ldrh     r3, [r3, #4]             ; 02258E08 b430d3e1
	add      r1, r1, #1               ; 02258E0C 011081e2
	lsl      r3, r3, #0x1f            ; 02258E10 833fa0e1
	lsrs     r3, r3, #0x1f            ; 02258E14 a33fb0e1
	addne    r3, r7, r0               ; 02258E18 00308710
	ldrhne   r0, [r3, #4]             ; 02258E1C b400d311
	orrne    r0, r0, #0x20            ; 02258E20 20008013
	strhne   r0, [r3, #4]             ; 02258E24 b400c311
	cmp      r1, #6                   ; 02258E28 060051e3
	blt      .loc_02258DE8            ; 02258E2C edffffba
.loc_02258E30:
	add      r5, r5, #1               ; 02258E30 015085e2
	ldr      r0, [sl, #0x34]          ; 02258E34 34009ae5
	cmp      r5, r0                   ; 02258E38 000055e1
	blt      .loc_02258C18            ; 02258E3C 75ffffba
.loc_02258E40:
	ldr      r0, [sl, #0x38]          ; 02258E40 38009ae5
	add      r6, r6, #1               ; 02258E44 016086e2
	cmp      r6, r0                   ; 02258E48 000056e1
	blt      .loc_02258BE4            ; 02258E4C 64ffffba
	add      sp, sp, #0x28            ; 02258E50 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02258E54 f88fbde8
	.word    0x00000FE8          ; 02258E58
	.word    0x0226257C          ; 02258E5C
	.word    0x02262544          ; 02258E60


Sub_02258E64::
; Uses multiply instructions
; arm at 0x02258E64, 0x110 bytes
; calls: Sub_022565A0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02258E64 f8402de9
	mov      r5, r0                   ; 02258E68 0050a0e1
	mov      r0, #0x100               ; 02258E6C 010ca0e3
	mov      r7, r1                   ; 02258E70 0170a0e1
	mov      r6, r2                   ; 02258E74 0260a0e1
	bl       Sub_022565A0             ; 02258E78 c8f5ffeb
	mov      r4, r0                   ; 02258E7C 0040a0e1
	mov      r0, #0x80                ; 02258E80 8000a0e3
	bl       Sub_022565A0             ; 02258E84 c5f5ffeb
	cmp      r4, #0                   ; 02258E88 000054e3
	cmpne    r0, #0                   ; 02258E8C 00005013
	beq      .loc_02258F6C            ; 02258E90 3500000a
	mov      r1, #0x1b                ; 02258E94 1b10a0e3
	mla      r2, r6, r1, r7           ; 02258E98 967122e0
	mov      r1, #6                   ; 02258E9C 0610a0e3
	mul      r1, r2, r1               ; 02258EA0 920101e0
	ldr      r2, [r0, #0x20]          ; 02258EA4 202090e5
	add      r2, r2, r1               ; 02258EA8 012082e0
	ldrh     r2, [r2, #4]             ; 02258EAC b420d2e1
	lsl      r2, r2, #0x18            ; 02258EB0 022ca0e1
	lsrs     r2, r2, #0x1f            ; 02258EB4 a22fb0e1
	moveq    r0, #0                   ; 02258EB8 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02258EBC f880bd08
	ldr      r2, [r4, #0x20]          ; 02258EC0 202094e5
	add      r2, r2, r1               ; 02258EC4 012082e0
	ldrh     r2, [r2, #4]             ; 02258EC8 b420d2e1
	lsl      r3, r2, #0x1f            ; 02258ECC 823fa0e1
	lsrs     r3, r3, #0x1f            ; 02258ED0 a33fb0e1
	beq      .loc_02258F30            ; 02258ED4 1500000a
	lsl      r2, r2, #0x1b            ; 02258ED8 822da0e1
	lsrs     r2, r2, #0x1f            ; 02258EDC a22fb0e1
	bne      .loc_02258F30            ; 02258EE0 1200001a
	ldr      r2, [r4, #0x24]          ; 02258EE4 242094e5
	rsb      r0, r5, #0               ; 02258EE8 000065e2
	add      r5, r2, r1               ; 02258EEC 015082e0
	ldrh     r3, [r5, #4]             ; 02258EF0 b430d5e1
	lsl      r0, r0, #0x10            ; 02258EF4 0008a0e1
	asr      r2, r0, #0x10            ; 02258EF8 4028a0e1
	orr      r0, r3, #2               ; 02258EFC 020083e3
	strh     r0, [r5, #4]             ; 02258F00 b400c5e1
	ldr      r0, [r4, #0x24]          ; 02258F04 240094e5
	add      r3, r0, r1               ; 02258F08 013080e0
	ldrh     r0, [r3, #4]             ; 02258F0C b400d3e1
	orr      r0, r0, #0x20            ; 02258F10 200080e3
	strh     r0, [r3, #4]             ; 02258F14 b400c3e1
	ldr      r0, [r4, #0x24]          ; 02258F18 240094e5
	add      r0, r0, r1               ; 02258F1C 010080e0
	strh     r2, [r0, #2]             ; 02258F20 b220c0e1
	ldr      r0, [r4, #0x24]          ; 02258F24 240094e5
	strh     r2, [r0, r1]             ; 02258F28 b12080e1
	b        .loc_02258F6C            ; 02258F2C 0e0000ea
.loc_02258F30:
	ldr      r2, [r0, #0x24]          ; 02258F30 242090e5
	add      r3, r2, r1               ; 02258F34 013082e0
	ldrh     r2, [r3, #4]             ; 02258F38 b420d3e1
	orr      r2, r2, #2               ; 02258F3C 022082e3
	strh     r2, [r3, #4]             ; 02258F40 b420c3e1
	ldr      r2, [r0, #0x24]          ; 02258F44 242090e5
	add      r3, r2, r1               ; 02258F48 013082e0
	ldrh     r2, [r3, #4]             ; 02258F4C b420d3e1
	orr      r2, r2, #0x20            ; 02258F50 202082e3
	strh     r2, [r3, #4]             ; 02258F54 b420c3e1
	ldr      r2, [r0, #0x24]          ; 02258F58 242090e5
	add      r2, r2, r1               ; 02258F5C 012082e0
	strh     r5, [r2, #2]             ; 02258F60 b250c2e1
	ldr      r0, [r0, #0x24]          ; 02258F64 240090e5
	strh     r5, [r0, r1]             ; 02258F68 b15080e1
.loc_02258F6C:
	mov      r0, #1                   ; 02258F6C 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02258F70 f880bde8


Sub_02258F74::
; Uses multiply instructions
; arm at 0x02258F74, 0x8C bytes
; calls: Sub_022565A0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02258F74 70402de9
	mov      r4, r0                   ; 02258F78 0040a0e1
	mov      r0, #0x40                ; 02258F7C 4000a0e3
	mov      r6, r1                   ; 02258F80 0160a0e1
	mov      r5, r2                   ; 02258F84 0250a0e1
	bl       Sub_022565A0             ; 02258F88 84f5ffeb
	cmp      r0, #0                   ; 02258F8C 000050e3
	moveq    r0, #0                   ; 02258F90 0000a003
	popeq    {r4, r5, r6, pc}         ; 02258F94 7080bd08
	mov      r1, #0x1b                ; 02258F98 1b10a0e3
	mla      r2, r5, r1, r6           ; 02258F9C 956122e0
	mov      r1, #6                   ; 02258FA0 0610a0e3
	mul      r1, r2, r1               ; 02258FA4 920101e0
	ldr      r2, [r0, #0x24]          ; 02258FA8 242090e5
	add      r3, r2, r1               ; 02258FAC 013082e0
	ldrh     r2, [r3, #4]             ; 02258FB0 b420d3e1
	orr      r2, r2, #2               ; 02258FB4 022082e3
	strh     r2, [r3, #4]             ; 02258FB8 b420c3e1
	ldr      r2, [r0, #0x24]          ; 02258FBC 242090e5
	add      r3, r2, r1               ; 02258FC0 013082e0
	ldrh     r2, [r3, #4]             ; 02258FC4 b420d3e1
	orr      r2, r2, #0x20            ; 02258FC8 202082e3
	strh     r2, [r3, #4]             ; 02258FCC b420c3e1
	ldr      r2, [r0, #0x24]          ; 02258FD0 242090e5
	add      r2, r2, r1               ; 02258FD4 012082e0
	strh     r4, [r2, #2]             ; 02258FD8 b240c2e1
	ldr      r2, [r0, #0x24]          ; 02258FDC 242090e5
	strh     r4, [r2, r1]             ; 02258FE0 b14082e1
	ldr      r0, [r0, #0x20]          ; 02258FE4 200090e5
	add      r0, r0, r1               ; 02258FE8 010080e0
	ldrsh    r0, [r0, #2]             ; 02258FEC f200d0e1
	cmp      r0, #0                   ; 02258FF0 000050e3
	movne    r0, #1                   ; 02258FF4 0100a013
	moveq    r0, #0                   ; 02258FF8 0000a003
	pop      {r4, r5, r6, pc}         ; 02258FFC 7080bde8


Sub_02259000::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02259000, 0x60 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02259000 08402de9
	mov      ip, #0x1b                ; 02259004 1bc0a0e3
	mla      ip, r3, ip, r2           ; 02259008 932c2ce0
	mov      r2, #6                   ; 0225900C 0620a0e3
	mul      r2, ip, r2               ; 02259010 9c0202e0
	ldr      r3, [r0, #0x24]          ; 02259014 243090e5
	rsb      r1, r1, #0               ; 02259018 001061e2
	add      lr, r3, r2               ; 0225901C 02e083e0
	ldrh     ip, [lr, #4]             ; 02259020 b4c0dee1
	lsl      r1, r1, #0x10            ; 02259024 0118a0e1
	asr      r3, r1, #0x10            ; 02259028 4138a0e1
	orr      r1, ip, #2               ; 0225902C 02108ce3
	strh     r1, [lr, #4]             ; 02259030 b410cee1
	ldr      r1, [r0, #0x24]          ; 02259034 241090e5
	add      ip, r1, r2               ; 02259038 02c081e0
	ldrh     r1, [ip, #4]             ; 0225903C b410dce1
	orr      r1, r1, #0x20            ; 02259040 201081e3
	strh     r1, [ip, #4]             ; 02259044 b410cce1
	ldr      r1, [r0, #0x24]          ; 02259048 241090e5
	add      r1, r1, r2               ; 0225904C 021081e0
	strh     r3, [r1, #2]             ; 02259050 b230c1e1
	ldr      r0, [r0, #0x24]          ; 02259054 240090e5
	strh     r3, [r0, r2]             ; 02259058 b23080e1
	pop      {r3, pc}                 ; 0225905C 0880bde8


Sub_02259060::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02259060, 0x1BC bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02259060 f84f2de9
	sub      sp, sp, #0x10            ; 02259064 10d04de2
	mov      sl, r0                   ; 02259068 00a0a0e1
	ldr      r0, [sl, #0x30]          ; 0225906C 30009ae5
	ldr      r2, [sl, #0x38]          ; 02259070 38209ae5
	str      r0, [sp, #0xc]           ; 02259074 0c008de5
	cmp      r0, r2                   ; 02259078 020050e1
	ldr      r0, [sl, #0x24]          ; 0225907C 24009ae5
	ldr      fp, [sl, #0x20]          ; 02259080 20b09ae5
	str      r0, [sp, #8]             ; 02259084 08008de5
	mov      sb, r1                   ; 02259088 0190a0e1
	addge    sp, sp, #0x10            ; 0225908C 10d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02259090 f88fbda8
.loc_02259094:
	ldr      r4, [sl, #0x2c]          ; 02259094 2c409ae5
	ldr      r0, [sl, #0x34]          ; 02259098 34009ae5
	cmp      r4, r0                   ; 0225909C 000054e1
	bge      .loc_022591F8            ; 022590A0 540000aa
	ldr      r0, [sp, #0xc]           ; 022590A4 0c009de5
	mov      r1, #0x1b                ; 022590A8 1b10a0e3
	mul      r1, r0, r1               ; 022590AC 900101e0
	str      r1, [sp, #4]             ; 022590B0 04108de5
.loc_022590B4:
	ldr      r0, [sp, #4]             ; 022590B4 04009de5
	add      r1, r4, r0               ; 022590B8 001084e0
	mov      r0, #6                   ; 022590BC 0600a0e3
	mul      r8, r1, r0               ; 022590C0 910008e0
	add      r6, fp, r8               ; 022590C4 08608be0
	ldrh     r0, [r6, #4]             ; 022590C8 b400d6e1
	lsl      r0, r0, #0x1f            ; 022590CC 800fa0e1
	lsrs     r0, r0, #0x1f            ; 022590D0 a00fb0e1
	beq      .loc_022591E8            ; 022590D4 4300000a
	ldr      r0, [sp, #8]             ; 022590D8 08009de5
	add      r0, r0, r8               ; 022590DC 080080e0
	ldrh     r1, [r0, #4]             ; 022590E0 b410d0e1
	lsl      r1, r1, #0x1a            ; 022590E4 011da0e1
	lsrs     r1, r1, #0x1f            ; 022590E8 a11fb0e1
	beq      .loc_022591E8            ; 022590EC 3d00000a
	cmp      sb, #0                   ; 022590F0 000059e3
	beq      .loc_02259110            ; 022590F4 0500000a
	beq      .loc_022591DC            ; 022590F8 3700000a
	ldr      r1, [sb, #0x20]          ; 022590FC 201099e5
	add      r1, r1, r8               ; 02259100 081081e0
	ldrsh    r1, [r1, #2]             ; 02259104 f210d1e1
	cmp      r1, #0                   ; 02259108 000051e3
	bne      .loc_022591DC            ; 0225910C 3200001a
.loc_02259110:
	ldrsh    r7, [r6, #2]             ; 02259110 f270d6e1
	ldrsh    r0, [r0, #2]             ; 02259114 f200d0e1
	sub      r0, r7, r0               ; 02259118 000047e0
	lsl      r1, r0, #0x10            ; 0225911C 0018a0e1
	ldr      r0, [pc, #0xf0]          ; 02259120 f0009fe5
	asr      r5, r1, #0x10            ; 02259124 4158a0e1
	cmp      r0, r1, asr #16          ; 02259128 410850e1
	movle    r5, r0                   ; 0225912C 0050a0d1
	ble      .loc_0225913C            ; 02259130 010000da
	cmp      r5, #0                   ; 02259134 000055e3
	movle    r5, #0                   ; 02259138 0050a0d3
.loc_0225913C:
	ldrsh    r2, [sl, #0x16]          ; 0225913C f621dae1
	mov      r0, r5                   ; 02259140 0500a0e1
	asr      r1, r2, #1               ; 02259144 c210a0e1
	add      r1, r2, r1, lsr #30      ; 02259148 211f82e0
	asr      r1, r1, #2               ; 0225914C 4111a0e1
	str      r1, [sp]                 ; 02259150 00108de5
	bl       MathSdivSoft             ; 02259154 832bf7eb
	add      r1, fp, r8               ; 02259158 08108be0
	strh     r5, [r1, #2]             ; 0225915C b250c1e1
	mov      r5, r0                   ; 02259160 0050a0e1
	ldr      r1, [sp]                 ; 02259164 00109de5
	mov      r0, r7                   ; 02259168 0700a0e1
	bl       MathSdivSoft             ; 0225916C 7d2bf7eb
	cmp      r5, r0                   ; 02259170 000055e1
	beq      .loc_022591E8            ; 02259174 1b00000a
	ldrh     r0, [r6, #4]             ; 02259178 b400d6e1
	lsl      r1, r0, #0x1b            ; 0225917C 801da0e1
	lsrs     r1, r1, #0x1f            ; 02259180 a11fb0e1
	bne      .loc_022591B4            ; 02259184 0a00001a
	cmp      r5, #0                   ; 02259188 000055e3
	bne      .loc_022591E8            ; 0225918C 1500001a
	orr      r0, r0, #0x10            ; 02259190 100080e3
	strh     r0, [r6, #4]             ; 02259194 b400c6e1
	ldrsh    r1, [sl, #0xe]           ; 02259198 fe10dae1
	ldrsh    r0, [sl, #0x10]          ; 0225919C f001dae1
	sub      r1, r1, #1               ; 022591A0 011041e2
	add      r0, r0, #1               ; 022591A4 010080e2
	strh     r1, [sl, #0xe]           ; 022591A8 be10cae1
	strh     r0, [sl, #0x10]          ; 022591AC b001cae1
	b        .loc_022591E8            ; 022591B0 0c0000ea
.loc_022591B4:
	ldrsh    r1, [sl, #0xe]           ; 022591B4 fe10dae1
	ldrsh    r0, [sl, #0x12]          ; 022591B8 f201dae1
	add      r1, r1, #1               ; 022591BC 011081e2
	add      r0, r0, #1               ; 022591C0 010080e2
	strh     r1, [sl, #0xe]           ; 022591C4 be10cae1
	strh     r0, [sl, #0x12]          ; 022591C8 b201cae1
	ldrh     r0, [r6, #4]             ; 022591CC b400d6e1
	bic      r0, r0, #0x10            ; 022591D0 1000c0e3
	strh     r0, [r6, #4]             ; 022591D4 b400c6e1
	b        .loc_022591E8            ; 022591D8 020000ea
.loc_022591DC:
	ldrh     r1, [r0, #4]             ; 022591DC b410d0e1
	bic      r1, r1, #0x20            ; 022591E0 2010c1e3
	strh     r1, [r0, #4]             ; 022591E4 b410c0e1
.loc_022591E8:
	ldr      r0, [sl, #0x34]          ; 022591E8 34009ae5
	add      r4, r4, #1               ; 022591EC 014084e2
	cmp      r4, r0                   ; 022591F0 000054e1
	blt      .loc_022590B4            ; 022591F4 aeffffba
.loc_022591F8:
	ldr      r0, [sp, #0xc]           ; 022591F8 0c009de5
	ldr      r1, [sl, #0x38]          ; 022591FC 38109ae5
	add      r0, r0, #1               ; 02259200 010080e2
	str      r0, [sp, #0xc]           ; 02259204 0c008de5
	cmp      r0, r1                   ; 02259208 010050e1
	blt      .loc_02259094            ; 0225920C a0ffffba
	add      sp, sp, #0x10            ; 02259210 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02259214 f88fbde8
	.word    0x000003E7          ; 02259218


Sub_0225921C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225921C, 0xD0 bytes
; calls: Sub_022592EC
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225921C f84f2de9
	mov      sl, r0                   ; 02259220 00a0a0e1
	ldr      r6, [sl, #0x30]          ; 02259224 30609ae5
	ldr      r0, [sl, #0x38]          ; 02259228 38009ae5
	ldr      r7, [sl, #0x24]          ; 0225922C 24709ae5
	ldr      r8, [sl, #0x20]          ; 02259230 20809ae5
	cmp      r6, r0                   ; 02259234 000056e1
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02259238 f88fbda8
	; ptr 0x02262528
	ldr      fp, [pc, #0xa4]          ; 0225923C a4b09fe5
	mov      r4, #0                   ; 02259240 0040a0e3
.loc_02259244:
	ldr      r5, [sl, #0x2c]          ; 02259244 2c509ae5
	ldr      r0, [sl, #0x34]          ; 02259248 34009ae5
	cmp      r5, r0                   ; 0225924C 000055e1
	bge      .loc_022592D4            ; 02259250 1f0000aa
	mov      r0, #0x1b                ; 02259254 1b00a0e3
	mul      sb, r6, r0               ; 02259258 960009e0
.loc_0225925C:
	add      r1, r5, sb               ; 0225925C 091085e0
	mov      r0, #6                   ; 02259260 0600a0e3
	mul      r2, r1, r0               ; 02259264 910002e0
	add      r1, r7, r2               ; 02259268 021087e0
	add      r0, r8, r2               ; 0225926C 020088e0
	ldrh     r2, [r1, #4]             ; 02259270 b420d1e1
	ldrh     r1, [r0, #4]             ; 02259274 b410d0e1
	lsl      r2, r2, #0x1a            ; 02259278 022da0e1
	lsl      r1, r1, #0x1f            ; 0225927C 811fa0e1
	lsr      r2, r2, #0x1f            ; 02259280 a22fa0e1
	lsrs     r1, r1, #0x1f            ; 02259284 a11fb0e1
	cmpne    r2, #0                   ; 02259288 00005213
	beq      .loc_022592C4            ; 0225928C 0c00000a
	ldrsh    r2, [sl, #0x16]          ; 02259290 f621dae1
	ldrsh    r0, [r0, #2]             ; 02259294 f200d0e1
	asr      r1, r2, #1               ; 02259298 c210a0e1
	add      r1, r2, r1, lsr #30      ; 0225929C 211f82e0
	asr      r1, r1, #2               ; 022592A0 4111a0e1
	bl       MathSdivSoft             ; 022592A4 2f2bf7eb
	lsl      r0, r0, #1               ; 022592A8 8000a0e1
	ldrsh    r3, [fp, r0]             ; 022592AC f0309be1
	mov      r0, sl                   ; 022592B0 0a00a0e1
	mov      r1, r5                   ; 022592B4 0510a0e1
	mov      r2, r6                   ; 022592B8 0620a0e1
	str      r4, [sp]                 ; 022592BC 00408de5
	bl       Sub_022592EC             ; 022592C0 090000eb
.loc_022592C4:
	ldr      r0, [sl, #0x34]          ; 022592C4 34009ae5
	add      r5, r5, #1               ; 022592C8 015085e2
	cmp      r5, r0                   ; 022592CC 000055e1
	blt      .loc_0225925C            ; 022592D0 e1ffffba
.loc_022592D4:
	ldr      r0, [sl, #0x38]          ; 022592D4 38009ae5
	add      r6, r6, #1               ; 022592D8 016086e2
	cmp      r6, r0                   ; 022592DC 000056e1
	blt      .loc_02259244            ; 022592E0 d7ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022592E4 f88fbde8
	.word    0x02262528          ; 022592E8


Sub_022592EC::
; Uses multiply instructions
; Contains a loop
; arm at 0x022592EC, 0x1BC bytes
; calls: UiMgrGet, Sub_02256E78, Memset_022597F4
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022592EC f84f2de9
	sub      sp, sp, #8               ; 022592F0 08d04de2
	mov      sl, r0                   ; 022592F4 00a0a0e1
	mov      r5, r1                   ; 022592F8 0150a0e1
	mov      sb, r2                   ; 022592FC 0290a0e1
	mov      r7, r3                   ; 02259300 0370a0e1
	ldr      fp, [sp, #0x30]          ; 02259304 30b09de5
	mov      r4, #0                   ; 02259308 0040a0e3
	bl       UiMgrGet                 ; 0225930C 52f5ffeb
	ldr      r0, [sl, #8]             ; 02259310 08009ae5
	bl       Sub_02086D20             ; 02259314 81b6f8eb
	mov      r6, r0                   ; 02259318 0060a0e1
	ldr      r0, [sl, #8]             ; 0225931C 08009ae5
	bl       Sub_02086D48             ; 02259320 88b6f8eb
	mov      r8, r0                   ; 02259324 0080a0e1
	ldr      r0, [sl, #8]             ; 02259328 08009ae5
	bl       Sub_02086D74             ; 0225932C 90b6f8eb
	ldr      r0, [sl]                 ; 02259330 00009ae5
	tst      r0, #1                   ; 02259334 010010e3
	addeq    sp, sp, #8               ; 02259338 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225933C f88fbd08
	add      r2, sp, #4               ; 02259340 04208de2
	add      r3, sp, #0               ; 02259344 00308de2
	sub      r0, r5, #2               ; 02259348 020045e2
	sub      r1, sb, #2               ; 0225934C 021049e2
	bl       Sub_02256E78             ; 02259350 c8f6ffeb
	ldr      r3, [pc, #0x148]         ; 02259354 48319fe5
	lsr      r0, r7, #0x1f            ; 02259358 a70fa0e1
	smull    r1, r2, r3, r7           ; 0225935C 9317c2e0
	smull    r1, r5, r3, r7           ; 02259360 9317c5e0
	ldr      r1, [sl]                 ; 02259364 00109ae5
	add      r2, r0, r2, asr #1       ; 02259368 c22080e0
	mov      sb, #5                   ; 0225936C 0590a0e3
	smull    r2, r3, sb, r2           ; 02259370 9922c3e0
	sub      r2, r7, r2               ; 02259374 022047e0
	mov      r3, #0xb                 ; 02259378 0b30a0e3
	mul      r3, r2, r3               ; 0225937C 920303e0
	tst      r1, #0x1c                ; 02259380 1c0011e3
	add      r7, r3, #0xc0            ; 02259384 c07083e2
	add      r5, r0, r5, asr #1       ; 02259388 c55080e0
	beq      .loc_02259400            ; 0225938C 1b00000a
	mov      sb, r4                   ; 02259390 0490a0e1
	mov      r1, r4                   ; 02259394 0410a0e1
	mov      r3, r4                   ; 02259398 0430a0e1
.loc_0225939C:
	add      r0, r3, r5, lsl #3       ; 0225939C 850183e0
	mla      r4, r8, r0, r6           ; 022593A0 986024e0
	mov      r2, r1                   ; 022593A4 0120a0e1
.loc_022593A8:
	ldr      r0, [sp, #4]             ; 022593A8 04009de5
	ldr      ip, [sp]                 ; 022593AC 00c09de5
	add      r0, r2, r0               ; 022593B0 000082e0
	add      ip, r3, ip               ; 022593B4 0cc083e0
	mla      r0, r8, ip, r0           ; 022593B8 980c20e0
	ldrb     ip, [r6, r0]             ; 022593BC 00c0d6e7
	cmp      ip, #0                   ; 022593C0 00005ce3
	beq      .loc_022593E4            ; 022593C4 0600000a
	add      ip, r2, r7               ; 022593C8 07c082e0
	ldrb     ip, [r4, ip]             ; 022593CC 0cc0d4e7
	cmp      ip, #0xff                ; 022593D0 ff005ce3
	strbeq   sb, [r6, r0]             ; 022593D4 0090c607
	beq      .loc_022593E4            ; 022593D8 0100000a
	cmp      ip, #0                   ; 022593DC 00005ce3
	strbne   ip, [r6, r0]             ; 022593E0 00c0c617
.loc_022593E4:
	add      r2, r2, #1               ; 022593E4 012082e2
	cmp      r2, #0xb                 ; 022593E8 0b0052e3
	blt      .loc_022593A8            ; 022593EC edffffba
	add      r3, r3, #1               ; 022593F0 013083e2
	cmp      r3, #8                   ; 022593F4 080053e3
	blt      .loc_0225939C            ; 022593F8 e7ffffba
	b        .loc_02259480            ; 022593FC 1f0000ea
.loc_02259400:
	tst      r1, #0x1c0               ; 02259400 070d11e3
	beq      .loc_02259480            ; 02259404 1d00000a
	mov      sb, r4                   ; 02259408 0490a0e1
.loc_0225940C:
	add      r0, sb, r5, lsl #3       ; 0225940C 850189e0
	mla      r1, r8, r0, r6           ; 02259410 986021e0
	mov      r2, r4                   ; 02259414 0420a0e1
.loc_02259418:
	ldr      r0, [sp, #4]             ; 02259418 04009de5
	ldr      ip, [sp]                 ; 0225941C 00c09de5
	add      r0, r2, r0               ; 02259420 000082e0
	add      ip, sb, ip               ; 02259424 0cc089e0
	mla      ip, r8, ip, r0           ; 02259428 980c2ce0
	add      r3, r2, r7               ; 0225942C 073082e0
	ldrb     r0, [r1, r3]             ; 02259430 0300d1e7
	cmp      r0, #0xf                 ; 02259434 0f0050e3
	strbeq   r4, [r6, ip]             ; 02259438 0c40c607
	beq      .loc_02259448            ; 0225943C 0100000a
	cmp      r0, #0                   ; 02259440 000050e3
	strbne   r0, [r6, ip]             ; 02259444 0c00c617
.loc_02259448:
	add      r2, r2, #1               ; 02259448 012082e2
	cmp      r2, #0xb                 ; 0225944C 0b0052e3
	blt      .loc_02259418            ; 02259450 f0ffffba
	cmp      fp, #1                   ; 02259454 01005be3
	bne      .loc_02259474            ; 02259458 0500001a
	ldr      r1, [sp]                 ; 0225945C 00109de5
	ldr      r0, [sl, #8]             ; 02259460 08009ae5
	add      r1, r1, sb               ; 02259464 091081e0
	mul      r1, r8, r1               ; 02259468 980101e0
	mov      r2, r8                   ; 0225946C 0820a0e1
	bl       Sub_02086DA0             ; 02259470 4ab6f8eb
.loc_02259474:
	add      sb, sb, #1               ; 02259474 019089e2
	cmp      sb, #8                   ; 02259478 080059e3
	blt      .loc_0225940C            ; 0225947C e2ffffba
.loc_02259480:
	cmp      fp, #0                   ; 02259480 00005be3
	addne    sp, sp, #8               ; 02259484 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02259488 f88fbd18
	ldr      r0, [sl, #0x1c]          ; 0225948C 1c009ae5
	ldr      r1, [sp]                 ; 02259490 00109de5
	mov      r2, #8                   ; 02259494 0820a0e3
	bl       Memset_022597F4          ; 02259498 d50000eb
	add      sp, sp, #8               ; 0225949C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022594A0 f88fbde8
	.word    0x66666667          ; 022594A4


Sub_022594A8::
; General logic (not yet identified)
; arm at 0x022594A8, 0x40 bytes
; calls: UiMgrGet, UiFindEntryByMask, Sub_02259714, Sub_022597BC
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 022594A8 10402de9
	bl       UiMgrGet                 ; 022594AC eaf4ffeb
	ldr      r4, [r0, #0x2c]          ; 022594B0 2c4090e5
	mov      r1, #4                   ; 022594B4 0410a0e3
	mov      r0, r4                   ; 022594B8 0400a0e1
	bl       UiFindEntryByMask        ; 022594BC d9f4ffeb
	bl       Sub_02259714             ; 022594C0 930000eb
	mov      r0, r4                   ; 022594C4 0400a0e1
	mov      r1, #8                   ; 022594C8 0810a0e3
	bl       UiFindEntryByMask        ; 022594CC d5f4ffeb
	bl       Sub_02259714             ; 022594D0 8f0000eb
	mov      r0, r4                   ; 022594D4 0400a0e1
	mov      r1, #0x10                ; 022594D8 1010a0e3
	bl       UiFindEntryByMask        ; 022594DC d1f4ffeb
	bl       Sub_022597BC             ; 022594E0 b50000eb
	pop      {r4, pc}                 ; 022594E4 1080bde8


Memcpy_022594E8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022594E8, 0x48 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022594E8 10402de9
	ldr      r0, [pc, #0x38]          ; 022594EC 38009fe5
	mov      r1, #0x180               ; 022594F0 061da0e3
	ldr      r0, [r0]                 ; 022594F4 000090e5
	mov      r2, #4                   ; 022594F8 0420a0e3
	bl       HeapAlloc                ; 022594FC 723cf7eb
	movs     r4, r0                   ; 02259500 0040b0e1
	beq      .loc_0225950C            ; 02259504 0000000a
	bl       AllocCountInc            ; 02259508 0283f8eb
.loc_0225950C:
	mov      r1, #0                   ; 0225950C 0010a0e3
	mov      r0, r1                   ; 02259510 0100a0e1
.loc_02259514:
	str      r0, [r4, r1, lsl #6]     ; 02259514 010384e7
	add      r1, r1, #1               ; 02259518 011081e2
	cmp      r1, #6                   ; 0225951C 060051e3
	blt      .loc_02259514            ; 02259520 fbffffba
	mov      r0, r4                   ; 02259524 0400a0e1
	pop      {r4, pc}                 ; 02259528 1080bde8
	.word    0x02173614          ; 0225952C


Sub_02259530::
; Contains a loop
; arm at 0x02259530, 0x1A0 bytes
; calls: Sub_022566B8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02259530 f84f2de9
	ldr      r7, [sp, #0x28]          ; 02259534 28709de5
	mov      sl, r1                   ; 02259538 01a0a0e1
	cmp      r7, #0x64                ; 0225953C 640057e3
	mov      sb, r2                   ; 02259540 0290a0e1
	mov      r8, r3                   ; 02259544 0380a0e1
	ldr      r6, [sp, #0x2c]          ; 02259548 2c609de5
	movge    r7, #0x64                ; 0225954C 6470a0a3
	bge      .loc_0225955C            ; 02259550 010000aa
	cmp      r7, #1                   ; 02259554 010057e3
	movle    r7, #1                   ; 02259558 0170a0d3
.loc_0225955C:
	cmp      r6, #0x64                ; 0225955C 640056e3
	movge    r6, #0x64                ; 02259560 6460a0a3
	bge      .loc_02259570            ; 02259564 010000aa
	cmp      r6, #1                   ; 02259568 010056e3
	movle    r6, #1                   ; 0225956C 0160a0d3
.loc_02259570:
	mov      r2, #0                   ; 02259570 0020a0e3
.loc_02259574:
	ldr      r1, [r0, r2, lsl #6]     ; 02259574 021390e7
	tst      r1, #1                   ; 02259578 010011e3
	addeq    r5, r0, r2, lsl #6       ; 0225957C 02538000
	beq      .loc_02259590            ; 02259580 0200000a
	add      r2, r2, #1               ; 02259584 012082e2
	cmp      r2, #6                   ; 02259588 060052e3
	blt      .loc_02259574            ; 0225958C f8ffffba
.loc_02259590:
	cmp      r2, #6                   ; 02259590 060052e3
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02259594 f88fbda8
	mov      r4, #0                   ; 02259598 0040a0e3
	mov      fp, #0x40                ; 0225959C 40b0a0e3
	mov      r0, r5                   ; 022595A0 0500a0e1
	mov      r1, r4                   ; 022595A4 0410a0e1
	mov      r2, fp                   ; 022595A8 0b20a0e1
	bl       MiCpuFill8               ; 022595AC 75baf6eb
	ldr      r1, [sp, #0x30]          ; 022595B0 30109de5
	sub      r0, fp, #0x41            ; 022595B4 41004be2
	orr      r1, r1, #1               ; 022595B8 011081e3
	str      r1, [r5]                 ; 022595BC 001085e5
	strh     r7, [r5, #0x28]          ; 022595C0 b872c5e1
	strh     r6, [r5, #0x2a]          ; 022595C4 ba62c5e1
	strb     sb, [r5, #0x3c]          ; 022595C8 3c90c5e5
	str      r0, [r5, #8]             ; 022595CC 080085e5
	strh     r8, [r5, #0x16]          ; 022595D0 b681c5e1
	strh     r4, [r5, #0x18]          ; 022595D4 b841c5e1
	strh     r4, [r5, #0xe]           ; 022595D8 be40c5e1
	strh     r4, [r5, #0x14]          ; 022595DC b441c5e1
	strh     r4, [r5, #0x10]          ; 022595E0 b041c5e1
	ldr      r0, [pc, #0xdc]          ; 022595E4 dc009fe5
	strh     r4, [r5, #0x12]          ; 022595E8 b241c5e1
	ldr      r0, [r0]                 ; 022595EC 000090e5
	mov      r1, #0x100               ; 022595F0 011ca0e3
	mov      r2, #4                   ; 022595F4 0420a0e3
	bl       HeapAlloc                ; 022595F8 333cf7eb
	movs     r4, r0                   ; 022595FC 0040b0e1
	beq      .loc_02259608            ; 02259600 0000000a
	bl       AllocCountInc            ; 02259604 c382f8eb
.loc_02259608:
	mov      r0, r4                   ; 02259608 0400a0e1
	mov      r1, #0                   ; 0225960C 0010a0e3
	mov      r2, #0x100               ; 02259610 012ca0e3
	str      r4, [r5, #0x1c]          ; 02259614 1c4085e5
	bl       MiCpuFill8               ; 02259618 5abaf6eb
	ldr      r0, [pc, #0xa4]          ; 0225961C a4009fe5
	ldr      r1, [pc, #0xa4]          ; 02259620 a4109fe5
	ldr      r0, [r0]                 ; 02259624 000090e5
	mov      r2, #4                   ; 02259628 0420a0e3
	bl       HeapAlloc                ; 0225962C 263cf7eb
	movs     r4, r0                   ; 02259630 0040b0e1
	beq      .loc_0225963C            ; 02259634 0000000a
	bl       AllocCountInc            ; 02259638 b682f8eb
.loc_0225963C:
	ldr      r0, [pc, #0x84]          ; 0225963C 84009fe5
	str      r4, [r5, #0x20]          ; 02259640 204085e5
	ldr      r0, [r0]                 ; 02259644 000090e5
	ldr      r1, [pc, #0x7c]          ; 02259648 7c109fe5
	mov      r2, #4                   ; 0225964C 0420a0e3
	bl       HeapAlloc                ; 02259650 1d3cf7eb
	movs     r6, r0                   ; 02259654 0060b0e1
	beq      .loc_02259660            ; 02259658 0000000a
	bl       AllocCountInc            ; 0225965C ad82f8eb
.loc_02259660:
	mov      r4, #0                   ; 02259660 0040a0e3
	ldr      r2, [pc, #0x60]          ; 02259664 60209fe5
	mov      r0, r6                   ; 02259668 0600a0e1
	mov      r1, r4                   ; 0225966C 0410a0e1
	str      r6, [r5, #0x24]          ; 02259670 246085e5
	bl       MiCpuFill8               ; 02259674 43baf6eb
	mov      r2, #2                   ; 02259678 0220a0e3
	str      r2, [r5, #0x2c]          ; 0225967C 2c2085e5
	str      r2, [r5, #0x30]          ; 02259680 302085e5
	mov      r2, #0x19                ; 02259684 1920a0e3
	mov      r1, #0x12                ; 02259688 1210a0e3
	str      r2, [r5, #0x34]          ; 0225968C 342085e5
	sub      r0, r1, #0x13            ; 02259690 130041e2
	str      r1, [r5, #0x38]          ; 02259694 381085e5
	cmp      sl, r0                   ; 02259698 00005ae1
	streq    r4, [r5, #4]             ; 0225969C 04408505
	beq      .loc_022596B0            ; 022596A0 0200000a
	mov      r0, sl                   ; 022596A4 0a00a0e1
	bl       Sub_020869A0             ; 022596A8 bcb4f8eb
	str      r0, [r5, #4]             ; 022596AC 040085e5
.loc_022596B0:
	ldr      r1, [sp, #0x30]          ; 022596B0 30109de5
	tst      r1, #0x400               ; 022596B4 010b11e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022596B8 f88fbd18
	mov      r0, r5                   ; 022596BC 0500a0e1
	bl       Sub_022566B8             ; 022596C0 fcf3ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022596C4 f88fbde8
	.word    0x02173614          ; 022596C8
	.word    0x00000CA8          ; 022596CC


Sub_022596D0::
; Contains a loop
; arm at 0x022596D0, 0x44 bytes
; calls: Sub_02259714
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022596D0 38402de9
	mov      r5, r0                   ; 022596D4 0050a0e1
	mov      r4, #0                   ; 022596D8 0040a0e3
.loc_022596DC:
	add      r0, r5, r4, lsl #6       ; 022596DC 040385e0
	bl       Sub_02259714             ; 022596E0 0b0000eb
	add      r4, r4, #1               ; 022596E4 014084e2
	cmp      r4, #6                   ; 022596E8 060054e3
	blt      .loc_022596DC            ; 022596EC faffffba
	cmp      r5, #0                   ; 022596F0 000055e3
	beq      .loc_022596FC            ; 022596F4 0000000a
	bl       AllocCountDec            ; 022596F8 8c82f8eb
.loc_022596FC:
	ldr      r0, [pc, #0xc]           ; 022596FC 0c009fe5
	mov      r1, r5                   ; 02259700 0510a0e1
	ldr      r0, [r0]                 ; 02259704 000090e5
	bl       HeapFree                 ; 02259708 fb3bf7eb
	pop      {r3, r4, r5, pc}         ; 0225970C 3880bde8
	.word    0x02173614          ; 02259710


Sub_02259714::
; Leaf function (calls nothing)
; arm at 0x02259714, 0xA8 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02259714 38402de9
	movs     r4, r0                   ; 02259718 0040b0e1
	popeq    {r3, r4, r5, pc}         ; 0225971C 3880bd08
	ldr      r0, [r4]                 ; 02259720 000094e5
	tst      r0, #1                   ; 02259724 010010e3
	popeq    {r3, r4, r5, pc}         ; 02259728 3880bd08
	ldr      r0, [r4, #8]             ; 0225972C 080094e5
	mvn      r5, #0                   ; 02259730 0050e0e3
	cmp      r0, r5                   ; 02259734 050050e1
	beq      .loc_0225974C            ; 02259738 0300000a
	bl       Sub_02086C78             ; 0225973C 4db5f8eb
	ldr      r0, [r4, #4]             ; 02259740 040094e5
	bl       Sub_020869F4             ; 02259744 aab4f8eb
	str      r5, [r4, #8]             ; 02259748 085084e5
.loc_0225974C:
	ldr      r5, [r4, #0x20]          ; 0225974C 205094e5
	cmp      r5, #0                   ; 02259750 000055e3
	beq      .loc_0225975C            ; 02259754 0000000a
	bl       AllocCountDec            ; 02259758 7482f8eb
.loc_0225975C:
	ldr      r0, [pc, #0x54]          ; 0225975C 54009fe5
	mov      r1, r5                   ; 02259760 0510a0e1
	ldr      r0, [r0]                 ; 02259764 000090e5
	bl       HeapFree                 ; 02259768 e33bf7eb
	ldr      r5, [r4, #0x24]          ; 0225976C 245094e5
	cmp      r5, #0                   ; 02259770 000055e3
	beq      .loc_0225977C            ; 02259774 0000000a
	bl       AllocCountDec            ; 02259778 6c82f8eb
.loc_0225977C:
	ldr      r0, [pc, #0x34]          ; 0225977C 34009fe5
	mov      r1, r5                   ; 02259780 0510a0e1
	ldr      r0, [r0]                 ; 02259784 000090e5
	bl       HeapFree                 ; 02259788 db3bf7eb
	ldr      r5, [r4, #0x1c]          ; 0225978C 1c5094e5
	cmp      r5, #0                   ; 02259790 000055e3
	beq      .loc_0225979C            ; 02259794 0000000a
	bl       AllocCountDec            ; 02259798 6482f8eb
.loc_0225979C:
	ldr      r0, [pc, #0x14]          ; 0225979C 14009fe5
	mov      r1, r5                   ; 022597A0 0510a0e1
	ldr      r0, [r0]                 ; 022597A4 000090e5
	bl       HeapFree                 ; 022597A8 d33bf7eb
	mov      r0, #0                   ; 022597AC 0000a0e3
	str      r0, [r4]                 ; 022597B0 000084e5
	pop      {r3, r4, r5, pc}         ; 022597B4 3880bde8
	.word    0x02173614          ; 022597B8


Sub_022597BC::
; Leaf function (calls nothing)
; arm at 0x022597BC, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022597BC 38402de9
	movs     r5, r0                   ; 022597C0 0050b0e1
	popeq    {r3, r4, r5, pc}         ; 022597C4 3880bd08
	ldr      r0, [r5]                 ; 022597C8 000095e5
	tst      r0, #1                   ; 022597CC 010010e3
	ldrne    r0, [r5, #8]             ; 022597D0 08009515
	mvnne    r4, #0                   ; 022597D4 0040e013
	cmpne    r0, r4                   ; 022597D8 04005011
	popeq    {r3, r4, r5, pc}         ; 022597DC 3880bd08
	bl       Sub_02086C78             ; 022597E0 24b5f8eb
	ldr      r0, [r5, #4]             ; 022597E4 040095e5
	bl       Sub_020869F4             ; 022597E8 81b4f8eb
	str      r4, [r5, #8]             ; 022597EC 084085e5
	pop      {r3, r4, r5, pc}         ; 022597F0 3880bde8


Memset_022597F4::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022597F4, 0x28 bytes, class: memset
; called from 1 known site(s)
	.arm
	cmp      r2, #0                   ; 022597F4 000052e3
	mov      r3, #0                   ; 022597F8 0030a0e3
	bxle     lr                       ; 022597FC 1eff2fd1
	add      r1, r0, r1               ; 02259800 011080e0
	mov      r0, #1                   ; 02259804 0100a0e3
.loc_02259808:
	strb     r0, [r1, r3]             ; 02259808 0300c1e7
	add      r3, r3, #1               ; 0225980C 013083e2
	cmp      r3, r2                   ; 02259810 020053e1
	blt      .loc_02259808            ; 02259814 fbffffba
	bx       lr                       ; 02259818 1eff2fe1


Memcpy_0225981C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225981C, 0x7C bytes, class: memcpy
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225981C f0412de9
	mov      r8, r0                   ; 02259820 0080a0e1
	mov      r7, r1                   ; 02259824 0170a0e1
	bl       Sub_02086D48             ; 02259828 46b5f8eb
	mov      r4, r0                   ; 0225982C 0040a0e1
	mov      r0, r8                   ; 02259830 0800a0e1
	bl       Sub_02086D74             ; 02259834 4eb5f8eb
	movs     r5, r0                   ; 02259838 0050b0e1
	mov      r2, #0                   ; 0225983C 0020a0e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02259840 f081bd08
.loc_02259844:
	ldrsb    r0, [r7, r2]             ; 02259844 d20097e1
	cmp      r0, #0                   ; 02259848 000050e3
	beq      .loc_02259888            ; 0225984C 0d00000a
	mov      r6, r2                   ; 02259850 0260a0e1
	b        .loc_0225985C            ; 02259854 000000ea
.loc_02259858:
	add      r6, r6, #1               ; 02259858 016086e2
.loc_0225985C:
	cmp      r6, r5                   ; 0225985C 050056e1
	bhs      .loc_02259870            ; 02259860 0200002a
	ldrsb    r0, [r7, r6]             ; 02259864 d60097e1
	cmp      r0, #0                   ; 02259868 000050e3
	bne      .loc_02259858            ; 0225986C f9ffff1a
.loc_02259870:
	sub      r0, r6, r2               ; 02259870 020046e0
	mul      r1, r2, r4               ; 02259874 920401e0
	mul      r2, r4, r0               ; 02259878 940002e0
	mov      r0, r8                   ; 0225987C 0800a0e1
	bl       Sub_02086DA0             ; 02259880 46b5f8eb
	mov      r2, r6                   ; 02259884 0620a0e1
.loc_02259888:
	add      r2, r2, #1               ; 02259888 012082e2
	cmp      r2, r5                   ; 0225988C 050052e1
	blo      .loc_02259844            ; 02259890 ebffff3a
	pop      {r4, r5, r6, r7, r8, pc} ; 02259894 f081bde8


Sub_02259898::
; Leaf function (calls nothing)
; arm at 0x02259898, 0x44 bytes
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02259898 08402de9
	lsr      lr, r0, #0x1f            ; 0225989C a0efa0e1
	rsb      ip, lr, r0, lsl #31      ; 022598A0 80cf6ee0
	adds     ip, lr, ip, ror #31      ; 022598A4 eccf9ee0
	; ptr 0x0226257C
	ldrne    lr, [pc, #0x24]          ; 022598A8 24e09f15
	; ptr 0x02262544
	ldreq    lr, [pc, #0x24]          ; 022598AC 24e09f05
	ldr      ip, [lr, r2, lsl #3]     ; 022598B0 82c19ee7
	add      r2, lr, r2, lsl #3       ; 022598B4 82218ee0
	add      r0, r0, ip               ; 022598B8 0c0080e0
	str      r0, [r3]                 ; 022598BC 000083e5
	ldr      r2, [r2, #4]             ; 022598C0 042092e5
	ldr      r0, [sp, #8]             ; 022598C4 08009de5
	add      r1, r1, r2               ; 022598C8 021081e0
	str      r1, [r0]                 ; 022598CC 001080e5
	pop      {r3, pc}                 ; 022598D0 0880bde8
	.word    0x0226257C          ; 022598D4
	.word    0x02262544          ; 022598D8


Ov0Sub_022598DC::
; Leaf function (calls nothing)
; arm at 0x022598DC, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022598DC 08402de9
	lsr      lr, r0, #0x1f            ; 022598E0 a0efa0e1
	rsb      ip, lr, r0, lsl #31      ; 022598E4 80cf6ee0
	adds     ip, lr, ip, ror #31      ; 022598E8 eccf9ee0
	; ptr 0x02262614
	ldrne    lr, [pc, #0x24]          ; 022598EC 24e09f15
	; ptr 0x022625B4
	ldreq    lr, [pc, #0x24]          ; 022598F0 24e09f05
	ldr      ip, [lr, r2, lsl #3]     ; 022598F4 82c19ee7
	add      r2, lr, r2, lsl #3       ; 022598F8 82218ee0
	add      r0, r0, ip               ; 022598FC 0c0080e0
	str      r0, [r3]                 ; 02259900 000083e5
	ldr      r2, [r2, #4]             ; 02259904 042092e5
	ldr      r0, [sp, #8]             ; 02259908 08009de5
	add      r1, r1, r2               ; 0225990C 021081e0
	str      r1, [r0]                 ; 02259910 001080e5
	pop      {r3, pc}                 ; 02259914 0880bde8
	.word    0x02262614          ; 02259918
	.word    0x022625B4          ; 0225991C


Sub_02259920::
; Leaf function (calls nothing)
; arm at 0x02259920, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 02259920 08209fe5
	str      r0, [r2, #0xc]           ; 02259924 0c0082e5
	str      r1, [r2]                 ; 02259928 001082e5
	bx       lr                       ; 0225992C 1eff2fe1
	.word    0x02263E90          ; 02259930


Sub_02259934::
; Contains a loop
; arm at 0x02259934, 0x64 bytes
; calls: UiMgrGet
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02259934 f0412de9
	mov      r7, r0                   ; 02259938 0070a0e1
	mov      r6, r1                   ; 0225993C 0160a0e1
	bl       UiMgrGet                 ; 02259940 c5f3ffeb
	ldr      r8, [pc, #0x48]          ; 02259944 48809fe5
	mov      r4, r0                   ; 02259948 0040a0e1
	mov      r5, #0                   ; 0225994C 0050a0e3
.loc_02259950:
	ldr      r2, [r4, #0x2c]          ; 02259950 2c2094e5
	ldr      r0, [r2, r5, lsl #6]     ; 02259954 050392e7
	tst      r0, #1                   ; 02259958 010010e3
	beq      .loc_02259984            ; 0225995C 0800000a
	ldr      r1, [r8, #0xc]           ; 02259960 0c1098e5
	ldr      r0, [r8]                 ; 02259964 000098e5
	add      r3, r2, r5, lsl #6       ; 02259968 053382e0
	add      r1, r1, r7               ; 0225996C 071081e0
	add      r2, r0, r6               ; 02259970 062080e0
	ldr      r0, [r3, #8]             ; 02259974 080093e5
	add      r1, r1, #0x10            ; 02259978 101081e2
	add      r2, r2, #0x10            ; 0225997C 102082e2
	bl       Sub_02086CB0             ; 02259980 cab4f8eb
.loc_02259984:
	add      r5, r5, #1               ; 02259984 015085e2
	cmp      r5, #6                   ; 02259988 060055e3
	blt      .loc_02259950            ; 0225998C efffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 02259990 f081bde8
	.word    0x02263E90          ; 02259994


Sub_02259998::
; General logic (not yet identified)
; arm at 0x02259998, 0x18 bytes
; calls: Sub_02256874, Sub_02256684
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02259998 10402de9
	mov      r4, r1                   ; 0225999C 0140a0e1
	bl       Sub_02256874             ; 022599A0 b3f3ffeb
	mov      r0, r4                   ; 022599A4 0400a0e1
	bl       Sub_02256684             ; 022599A8 35f3ffeb
	pop      {r4, pc}                 ; 022599AC 1080bde8


Sub_022599B0::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022599B0, 0x1AC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022599B0 f8402de9
	ldr      r1, [pc, #0x18c]         ; 022599B4 8c119fe5
	mov      r5, r0                   ; 022599B8 0050a0e1
	ldr      r0, [r1]                 ; 022599BC 000091e5
	cmp      r0, #0                   ; 022599C0 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 022599C4 f880bd18
	; func pointer
	ldr      r0, [pc, #0x17c]         ; 022599C8 7c019fe5
	mov      r1, #0x200               ; 022599CC 021ca0e3
	bl       TaskCreate               ; 022599D0 957df8eb
	; func pointer
	ldr      r2, [pc, #0x174]         ; 022599D4 74219fe5
	mov      r4, r0                   ; 022599D8 0040a0e1
	mov      r1, #0                   ; 022599DC 0010a0e3
	str      r2, [r4, #0x10]          ; 022599E0 102084e5
	str      r1, [r4, #0x20]          ; 022599E4 201084e5
	sub      r0, r1, #1               ; 022599E8 010041e2
	str      r0, [r4, #0x24]          ; 022599EC 240084e5
	str      r1, [r4, #0x28]          ; 022599F0 281084e5
	ldr      r0, [pc, #0x158]         ; 022599F4 58019fe5
	mov      r1, #0x110               ; 022599F8 111ea0e3
	ldr      r0, [r0]                 ; 022599FC 000090e5
	mov      r2, #4                   ; 02259A00 0420a0e3
	bl       HeapAlloc                ; 02259A04 303bf7eb
	movs     r6, r0                   ; 02259A08 0060b0e1
	beq      .loc_02259A14            ; 02259A0C 0000000a
	bl       AllocCountInc            ; 02259A10 c081f8eb
.loc_02259A14:
	ldr      r0, [pc, #0x138]         ; 02259A14 38019fe5
	str      r6, [r4, #0x38]          ; 02259A18 386084e5
	ldr      r0, [r0]                 ; 02259A1C 000090e5
	mov      r1, #0x50                ; 02259A20 5010a0e3
	mov      r2, #4                   ; 02259A24 0420a0e3
	bl       HeapAlloc                ; 02259A28 273bf7eb
	movs     r6, r0                   ; 02259A2C 0060b0e1
	beq      .loc_02259A38            ; 02259A30 0000000a
	bl       AllocCountInc            ; 02259A34 b781f8eb
.loc_02259A38:
	str      r6, [r4, #0x58]          ; 02259A38 586084e5
	ldr      r1, [r5]                 ; 02259A3C 001095e5
	mov      r0, #0                   ; 02259A40 0000a0e3
	str      r1, [r4, #0x1c]          ; 02259A44 1c1084e5
	ldr      r1, [r5, #8]             ; 02259A48 081095e5
	mvn      ip, #0                   ; 02259A4C 00c0e0e3
	str      r1, [r4, #0x2c]          ; 02259A50 2c1084e5
	ldr      r1, [r5, #0xc]           ; 02259A54 0c1095e5
	mov      lr, r0                   ; 02259A58 00e0a0e1
	str      r1, [r4, #0x30]          ; 02259A5C 301084e5
	ldrsh    r1, [r5, #0x10]          ; 02259A60 f011d5e1
	mov      r2, #0x44                ; 02259A64 4420a0e3
	strh     r1, [r4, #0x34]          ; 02259A68 b413c4e1
	ldrsh    r1, [r5, #0x12]          ; 02259A6C f211d5e1
	strh     r1, [r4, #0x36]          ; 02259A70 b613c4e1
.loc_02259A74:
	mul      r1, r0, r2               ; 02259A74 900201e0
	add      r6, r5, r0, lsl #1       ; 02259A78 806085e0
	ldr      r3, [r4, #0x38]          ; 02259A7C 383094e5
	ldrsh    r6, [r6, #0x14]          ; 02259A80 f461d6e1
	add      r3, r3, r1               ; 02259A84 013083e0
	mov      r7, lr                   ; 02259A88 0e70a0e1
	strh     r6, [r3, #4]             ; 02259A8C b460c3e1
.loc_02259A90:
	ldr      r3, [r4, #0x38]          ; 02259A90 383094e5
	add      r3, r1, r3               ; 02259A94 033081e0
	add      r3, r3, r7, lsl #2       ; 02259A98 073183e0
	add      r7, r7, #1               ; 02259A9C 017087e2
	str      ip, [r3, #8]             ; 02259AA0 08c083e5
	cmp      r7, #3                   ; 02259AA4 030057e3
	blt      .loc_02259A90            ; 02259AA8 f8ffffba
	add      r0, r0, #1               ; 02259AAC 010080e2
	cmp      r0, #4                   ; 02259AB0 040050e3
	blt      .loc_02259A74            ; 02259AB4 eeffffba
	ldrsh    r0, [r5, #0x1c]          ; 02259AB8 fc01d5e1
	ldr      r1, [pc, #0x94]          ; 02259ABC 94109fe5
	strh     r0, [r4, #0x40]          ; 02259AC0 b004c4e1
	ldrsh    r2, [r5, #0x1e]          ; 02259AC4 fe21d5e1
	ldr      r0, [r4, #0x58]          ; 02259AC8 580094e5
	str      r2, [r0]                 ; 02259ACC 002080e5
	ldr      r2, [r5, #0x28]          ; 02259AD0 282095e5
	ldr      r0, [r4, #0x58]          ; 02259AD4 580094e5
	str      r2, [r0, #8]             ; 02259AD8 082080e5
	ldr      r2, [r5, #0x24]          ; 02259ADC 242095e5
	ldr      r0, [r4, #0x58]          ; 02259AE0 580094e5
	str      r2, [r0, #4]             ; 02259AE4 042080e5
	ldr      r2, [r5, #0x24]          ; 02259AE8 242095e5
	ldr      r0, [r4, #0x58]          ; 02259AEC 580094e5
	str      r2, [r0, #0xc]           ; 02259AF0 0c2080e5
	ldr      r3, [r5, #0x28]          ; 02259AF4 283095e5
	ldr      r0, [r5, #0x24]          ; 02259AF8 240095e5
	ldr      r2, [r4, #0x58]          ; 02259AFC 582094e5
	sub      r3, r3, r0               ; 02259B00 003043e0
	smull    r0, r5, r1, r3           ; 02259B04 9103c5e0
	add      r5, r3, r5               ; 02259B08 055083e0
	lsr      r0, r3, #0x1f            ; 02259B0C a30fa0e1
	add      r5, r0, r5, asr #4       ; 02259B10 455280e0
	str      r5, [r2, #0x10]          ; 02259B14 105082e5
	ldr      r1, [r4, #0x58]          ; 02259B18 581094e5
	ldr      r0, [r1, #0x10]          ; 02259B1C 100091e5
	cmp      r0, #0xa                 ; 02259B20 0a0050e3
	movge    r0, #0xa                 ; 02259B24 0a00a0a3
	strge    r0, [r1, #0x10]          ; 02259B28 100081a5
	bge      .loc_02259B3C            ; 02259B2C 020000aa
	cmp      r0, #1                   ; 02259B30 010050e3
	movle    r0, #1                   ; 02259B34 0100a0d3
	strle    r0, [r1, #0x10]          ; 02259B38 100081d5
.loc_02259B3C:
	ldr      r0, [pc, #4]             ; 02259B3C 04009fe5
	str      r4, [r0]                 ; 02259B40 004080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02259B44 f880bde8
	.word    0x02263EA0          ; 02259B48
	; func pointer -> Sub_02259B5C
	.word    0x02259B5C          ; 02259B4C
	; func pointer -> Sub_0225AE70
	.word    0x0225AE70          ; 02259B50
	.word    0x02173614          ; 02259B54
	.word    0x88888889          ; 02259B58


Sub_02259B5C::
; General logic (not yet identified)
; arm at 0x02259B5C, 0x4B8 bytes
; calls: Sub_0225A014, Sub_0225A9CC, Sub_0225C4A4, Sub_0225C640, Sub_0225ADC4, Sub_0225C4D8, Sub_0225A908, Sub_0225A384 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02259B5C 70402de9
	mov      r5, #0x3c                ; 02259B60 3c50a0e3
	bl       TaskGetCurrent           ; 02259B64 757df8eb
	mov      r6, r0                   ; 02259B68 0060a0e1
	ldr      r0, [r6, #0x28]          ; 02259B6C 280096e5
	cmp      r0, #0                   ; 02259B70 000050e3
	beq      .loc_02259B84            ; 02259B74 0200000a
	subs     r0, r0, #1               ; 02259B78 010050e2
	str      r0, [r6, #0x28]          ; 02259B7C 280086e5
	popne    {r4, r5, r6, pc}         ; 02259B80 7080bd18
.loc_02259B84:
	ldr      r1, [r6, #0x24]          ; 02259B84 241096e5
	mvn      r0, #0                   ; 02259B88 0000e0e3
	cmp      r1, r0                   ; 02259B8C 000051e1
	strne    r1, [r6, #0x20]          ; 02259B90 20108615
	strne    r0, [r6, #0x24]          ; 02259B94 24008615
	ldr      r0, [r6, #0x20]          ; 02259B98 200096e5
	ldr      r4, [pc, #0x45c]         ; 02259B9C 5c449fe5
	cmp      r0, r4                   ; 02259BA0 040050e1
	bgt      .loc_02259C34            ; 02259BA4 220000ca
	bge      .loc_02259EF8            ; 02259BA8 d20000aa
	sub      r1, r4, #0xca            ; 02259BAC ca1044e2
	cmp      r0, r1                   ; 02259BB0 010050e1
	bgt      .loc_02259C08            ; 02259BB4 130000ca
	bge      .loc_02259E4C            ; 02259BB8 a30000aa
	cmp      r0, #0xcf                ; 02259BBC cf0050e3
	bgt      .loc_02259BFC            ; 02259BC0 0d0000ca
	subs     r1, r0, #0xc8            ; 02259BC4 c81050e2
	addpl    pc, pc, r1, lsl #2       ; 02259BC8 01f18f50
	b        .loc_02259BF0            ; 02259BCC 070000ea
.loc_02259BD0:
	b        .loc_02259CB4            ; 02259BD0 370000ea
.loc_02259BD4:
	b        .loc_02259CD8            ; 02259BD4 3f0000ea
.loc_02259BD8:
	b        .loc_02259CF8            ; 02259BD8 460000ea
.loc_02259BDC:
	b        .loc_02259D24            ; 02259BDC 500000ea
.loc_02259BE0:
	b        .loc_02259D60            ; 02259BE0 5e0000ea
.loc_02259BE4:
	b        .loc_02259DBC            ; 02259BE4 740000ea
.loc_02259BE8:
	b        .loc_02259E00            ; 02259BE8 840000ea
.loc_02259BEC:
	b        .loc_02259E14            ; 02259BEC 880000ea
.loc_02259BF0:
	cmp      r0, #0                   ; 02259BF0 000050e3
	beq      .loc_02259CA0            ; 02259BF4 2900000a
	pop      {r4, r5, r6, pc}         ; 02259BF8 7080bde8
.loc_02259BFC:
	cmp      r0, #0x190               ; 02259BFC 190e50e3
	beq      .loc_02259E24            ; 02259C00 8700000a
	pop      {r4, r5, r6, pc}         ; 02259C04 7080bde8
.loc_02259C08:
	sub      r1, r4, #2               ; 02259C08 021044e2
	cmp      r0, r1                   ; 02259C0C 010050e1
	bgt      .loc_02259C24            ; 02259C10 030000ca
	bge      .loc_02259EA4            ; 02259C14 a20000aa
	cmp      r0, #0x258               ; 02259C18 960f50e3
	beq      .loc_02259E74            ; 02259C1C 9400000a
	pop      {r4, r5, r6, pc}         ; 02259C20 7080bde8
.loc_02259C24:
	sub      r1, r4, #1               ; 02259C24 011044e2
	cmp      r0, r1                   ; 02259C28 010050e1
	beq      .loc_02259EC8            ; 02259C2C a500000a
	pop      {r4, r5, r6, pc}         ; 02259C30 7080bde8
.loc_02259C34:
	ldr      r2, [pc, #0x3c8]         ; 02259C34 c8239fe5
	cmp      r0, r2                   ; 02259C38 020050e1
	bgt      .loc_02259C70            ; 02259C3C 0b0000ca
	popge    {r4, r5, r6, pc}         ; 02259C40 7080bda8
	cmp      r0, #0x320               ; 02259C44 320e50e3
	bgt      .loc_02259C5C            ; 02259C48 030000ca
	bge      .loc_02259F80            ; 02259C4C cb0000aa
	cmp      r0, #0x25c               ; 02259C50 970f50e3
	beq      .loc_02259F28            ; 02259C54 b300000a
	pop      {r4, r5, r6, pc}         ; 02259C58 7080bde8
.loc_02259C5C:
	ldr      r1, [pc, #0x3a4]         ; 02259C5C a4139fe5
	cmp      r0, r1                   ; 02259C60 010050e1
	addeq    r0, r2, #1               ; 02259C64 01008202
	streq    r0, [r6, #0x24]          ; 02259C68 24008605
	pop      {r4, r5, r6, pc}         ; 02259C6C 7080bde8
.loc_02259C70:
	add      r1, r2, #2               ; 02259C70 021082e2
	cmp      r0, r1                   ; 02259C74 010050e1
	bgt      .loc_02259C90            ; 02259C78 040000ca
	bge      .loc_02259FBC            ; 02259C7C ce0000aa
	add      r1, r2, #1               ; 02259C80 011082e2
	cmp      r0, r1                   ; 02259C84 010050e1
	beq      .loc_02259F98            ; 02259C88 c200000a
	pop      {r4, r5, r6, pc}         ; 02259C8C 7080bde8
.loc_02259C90:
	add      r1, r2, #3               ; 02259C90 031082e2
	cmp      r0, r1                   ; 02259C94 010050e1
	beq      .loc_02259FE4            ; 02259C98 d100000a
	pop      {r4, r5, r6, pc}         ; 02259C9C 7080bde8
.loc_02259CA0:
	mov      r0, r6                   ; 02259CA0 0600a0e1
	bl       Sub_0225A014             ; 02259CA4 da0000eb
	mov      r0, #0xc8                ; 02259CA8 c800a0e3
	str      r0, [r6, #0x24]          ; 02259CAC 240086e5
	pop      {r4, r5, r6, pc}         ; 02259CB0 7080bde8
.loc_02259CB4:
	mov      r0, r6                   ; 02259CB4 0600a0e1
	mov      r1, #8                   ; 02259CB8 0810a0e3
	bl       Sub_0225A9CC             ; 02259CBC 420300eb
	cmp      r0, #0                   ; 02259CC0 000050e3
	strne    r5, [r6, #0x28]          ; 02259CC4 28508615
	ldrne    r0, [r6, #0x20]          ; 02259CC8 20009615
	addne    r0, r0, #1               ; 02259CCC 01008012
	strne    r0, [r6, #0x24]          ; 02259CD0 24008615
	pop      {r4, r5, r6, pc}         ; 02259CD4 7080bde8
.loc_02259CD8:
	mov      r0, #0x1a                ; 02259CD8 1a00a0e3
	mov      r1, #0x78                ; 02259CDC 7810a0e3
	mov      r2, #0x20                ; 02259CE0 2020a0e3
	bl       Sub_0225C4A4             ; 02259CE4 ee0900eb
	ldr      r0, [r6, #0x20]          ; 02259CE8 200096e5
	add      r0, r0, #1               ; 02259CEC 010080e2
	str      r0, [r6, #0x24]          ; 02259CF0 240086e5
	pop      {r4, r5, r6, pc}         ; 02259CF4 7080bde8
.loc_02259CF8:
	bl       Sub_0225C640             ; 02259CF8 500a00eb
	cmp      r0, #0                   ; 02259CFC 000050e3
	popne    {r4, r5, r6, pc}         ; 02259D00 7080bd18
	mov      r0, #0x1b                ; 02259D04 1b00a0e3
	mov      r1, #0x78                ; 02259D08 7810a0e3
	mov      r2, #0x20                ; 02259D0C 2020a0e3
	bl       Sub_0225C4A4             ; 02259D10 e30900eb
	ldr      r0, [r6, #0x20]          ; 02259D14 200096e5
	add      r0, r0, #1               ; 02259D18 010080e2
	str      r0, [r6, #0x24]          ; 02259D1C 240086e5
	pop      {r4, r5, r6, pc}         ; 02259D20 7080bde8
.loc_02259D24:
	bl       Sub_0225C640             ; 02259D24 450a00eb
	cmp      r0, #0                   ; 02259D28 000050e3
	popne    {r4, r5, r6, pc}         ; 02259D2C 7080bd18
	ldr      r0, [r6, #0x1c]          ; 02259D30 1c0096e5
	tst      r0, #1                   ; 02259D34 010010e3
	subne    r0, r4, #0x158           ; 02259D38 560f4412
	moveq    r0, #0x104               ; 02259D3C 410fa003
	bl       SoundEffectPlay          ; 02259D40 23c9f8eb
	mov      r0, r6                   ; 02259D44 0600a0e1
	mov      r1, #1                   ; 02259D48 0110a0e3
	bl       Sub_0225ADC4             ; 02259D4C 1c0400eb
	ldr      r0, [r6, #0x20]          ; 02259D50 200096e5
	add      r0, r0, #1               ; 02259D54 010080e2
	str      r0, [r6, #0x24]          ; 02259D58 240086e5
	pop      {r4, r5, r6, pc}         ; 02259D5C 7080bde8
.loc_02259D60:
	ldrsh    r0, [r6, #0x40]          ; 02259D60 f004d6e1
	cmp      r0, #0x64                ; 02259D64 640050e3
	moveq    r0, #0x1c                ; 02259D68 1c00a003
	beq      .loc_02259DA0            ; 02259D6C 0b00000a
	cmp      r0, #0x5a                ; 02259D70 5a0050e3
	movge    r0, #0x1d                ; 02259D74 1d00a0a3
	bge      .loc_02259DA0            ; 02259D78 080000aa
	cmp      r0, #0x50                ; 02259D7C 500050e3
	movge    r0, #0x1e                ; 02259D80 1e00a0a3
	bge      .loc_02259DA0            ; 02259D84 050000aa
	cmp      r0, #0x46                ; 02259D88 460050e3
	movge    r0, #0x1f                ; 02259D8C 1f00a0a3
	bge      .loc_02259DA0            ; 02259D90 020000aa
	cmp      r0, #0x32                ; 02259D94 320050e3
	movge    r0, #0x20                ; 02259D98 2000a0a3
	movlt    r0, #0x21                ; 02259D9C 2100a0b3
.loc_02259DA0:
	mov      r1, #0x78                ; 02259DA0 7810a0e3
	mov      r2, #0x20                ; 02259DA4 2020a0e3
	bl       Sub_0225C4A4             ; 02259DA8 bd0900eb
	ldr      r0, [r6, #0x20]          ; 02259DAC 200096e5
	add      r0, r0, #1               ; 02259DB0 010080e2
	str      r0, [r6, #0x24]          ; 02259DB4 240086e5
	pop      {r4, r5, r6, pc}         ; 02259DB8 7080bde8
.loc_02259DBC:
	bl       Sub_0225C640             ; 02259DBC 1f0a00eb
	cmp      r0, #0                   ; 02259DC0 000050e3
	popne    {r4, r5, r6, pc}         ; 02259DC4 7080bd18
	ldr      r0, [r6, #0x1c]          ; 02259DC8 1c0096e5
	tst      r0, #1                   ; 02259DCC 010010e3
	movne    r0, #0xcf                ; 02259DD0 cf00a013
	strne    r0, [r6, #0x24]          ; 02259DD4 24008615
	popne    {r4, r5, r6, pc}         ; 02259DD8 7080bd18
	mov      r0, #8                   ; 02259DDC 0800a0e3
	add      r1, r0, #0xff0           ; 02259DE0 ff1e80e2
	mov      r2, #0x78                ; 02259DE4 7820a0e3
	mov      r3, #0x20                ; 02259DE8 2030a0e3
	bl       Sub_0225C4D8             ; 02259DEC b90900eb
	ldr      r0, [r6, #0x20]          ; 02259DF0 200096e5
	add      r0, r0, #1               ; 02259DF4 010080e2
	str      r0, [r6, #0x24]          ; 02259DF8 240086e5
	pop      {r4, r5, r6, pc}         ; 02259DFC 7080bde8
.loc_02259E00:
	bl       Sub_0225C640             ; 02259E00 0e0a00eb
	cmp      r0, #0                   ; 02259E04 000050e3
	moveq    r0, #0xcf                ; 02259E08 cf00a003
	streq    r0, [r6, #0x24]          ; 02259E0C 24008605
	pop      {r4, r5, r6, pc}         ; 02259E10 7080bde8
.loc_02259E14:
	ldr      r0, [r6, #0x1c]          ; 02259E14 1c0096e5
	orr      r0, r0, #0x80            ; 02259E18 800080e3
	str      r0, [r6, #0x1c]          ; 02259E1C 1c0086e5
	pop      {r4, r5, r6, pc}         ; 02259E20 7080bde8
.loc_02259E24:
	mov      r0, r6                   ; 02259E24 0600a0e1
	mov      r1, #1                   ; 02259E28 0110a0e3
	bl       Sub_0225A908             ; 02259E2C b50200eb
	mov      r0, r6                   ; 02259E30 0600a0e1
	mov      r1, #0                   ; 02259E34 0010a0e3
	bl       Sub_0225ADC4             ; 02259E38 e10300eb
	ldr      r0, [r6, #0x20]          ; 02259E3C 200096e5
	add      r0, r0, #1               ; 02259E40 010080e2
	str      r0, [r6, #0x24]          ; 02259E44 240086e5
	pop      {r4, r5, r6, pc}         ; 02259E48 7080bde8
.loc_02259E4C:
	mov      r0, r6                   ; 02259E4C 0600a0e1
	mov      r1, #0x208               ; 02259E50 821fa0e3
	bl       Sub_0225A9CC             ; 02259E54 dc0200eb
	cmp      r0, #0                   ; 02259E58 000050e3
	popeq    {r4, r5, r6, pc}         ; 02259E5C 7080bd08
	mov      r0, r6                   ; 02259E60 0600a0e1
	bl       Sub_0225A384             ; 02259E64 460100eb
	mov      r0, #0x258               ; 02259E68 960fa0e3
	str      r0, [r6, #0x24]          ; 02259E6C 240086e5
	pop      {r4, r5, r6, pc}         ; 02259E70 7080bde8
.loc_02259E74:
	mov      r0, r6                   ; 02259E74 0600a0e1
	bl       Sub_0225A478             ; 02259E78 7e0100eb
	mov      r0, r6                   ; 02259E7C 0600a0e1
	mov      r1, #4                   ; 02259E80 0410a0e3
	bl       Sub_0225A908             ; 02259E84 9f0200eb
	mov      r0, r6                   ; 02259E88 0600a0e1
	mov      r1, #0x300               ; 02259E8C 031ca0e3
	bl       Sub_0225A9CC             ; 02259E90 cd0200eb
	ldr      r0, [r6, #0x20]          ; 02259E94 200096e5
	add      r0, r0, #1               ; 02259E98 010080e2
	str      r0, [r6, #0x24]          ; 02259E9C 240086e5
	pop      {r4, r5, r6, pc}         ; 02259EA0 7080bde8
.loc_02259EA4:
	ldr      r1, [pc, #0x160]         ; 02259EA4 60119fe5
	mov      r0, r6                   ; 02259EA8 0600a0e1
	bl       Sub_0225A9CC             ; 02259EAC c60200eb
	cmp      r0, #0                   ; 02259EB0 000050e3
	strne    r5, [r6, #0x28]          ; 02259EB4 28508615
	ldrne    r0, [r6, #0x20]          ; 02259EB8 20009615
	addne    r0, r0, #1               ; 02259EBC 01008012
	strne    r0, [r6, #0x24]          ; 02259EC0 24008615
	pop      {r4, r5, r6, pc}         ; 02259EC4 7080bde8
.loc_02259EC8:
	mov      r1, #0                   ; 02259EC8 0010a0e3
	mov      r0, r6                   ; 02259ECC 0600a0e1
	mov      r2, r1                   ; 02259ED0 0120a0e1
	mov      r3, #1                   ; 02259ED4 0130a0e3
	bl       Memcpy_0225ACCC          ; 02259ED8 7b0300eb
	ldr      r0, [pc, #0x12c]         ; 02259EDC 2c019fe5
	bl       SoundEffectPlay          ; 02259EE0 bbc8f8eb
	str      r5, [r6, #0x28]          ; 02259EE4 285086e5
	ldr      r0, [r6, #0x20]          ; 02259EE8 200096e5
	add      r0, r0, #1               ; 02259EEC 010080e2
	str      r0, [r6, #0x24]          ; 02259EF0 240086e5
	pop      {r4, r5, r6, pc}         ; 02259EF4 7080bde8
.loc_02259EF8:
	mov      r1, #0                   ; 02259EF8 0010a0e3
	mov      r0, r6                   ; 02259EFC 0600a0e1
	mov      r2, r1                   ; 02259F00 0120a0e1
	mov      r3, #1                   ; 02259F04 0130a0e3
	bl       Memcpy_0225AD48          ; 02259F08 8e0300eb
	ldr      r0, [pc, #0xfc]          ; 02259F0C fc009fe5
	bl       SoundEffectPlay          ; 02259F10 afc8f8eb
	str      r5, [r6, #0x28]          ; 02259F14 285086e5
	ldr      r0, [r6, #0x20]          ; 02259F18 200096e5
	add      r0, r0, #1               ; 02259F1C 010080e2
	str      r0, [r6, #0x24]          ; 02259F20 240086e5
	pop      {r4, r5, r6, pc}         ; 02259F24 7080bde8
.loc_02259F28:
	mov      r0, r6                   ; 02259F28 0600a0e1
	bl       Sub_0225ABB8             ; 02259F2C 210300eb
	cmp      r0, #0                   ; 02259F30 000050e3
	beq      .loc_02259F4C            ; 02259F34 0400000a
	mov      r0, #0x14                ; 02259F38 1400a0e3
	bl       SoundEffectStop          ; 02259F3C e6c8f8eb
	mov      r0, #0x320               ; 02259F40 320ea0e3
	str      r0, [r6, #0x24]          ; 02259F44 240086e5
	b        .loc_02259F68            ; 02259F48 060000ea
.loc_02259F4C:
	mov      r4, #0x14                ; 02259F4C 1440a0e3
	mov      r1, #3                   ; 02259F50 0310a0e3
	mov      r0, r4                   ; 02259F54 0400a0e1
	str      r1, [r6, #0x28]          ; 02259F58 281086e5
	bl       SoundEffectStop          ; 02259F5C dec8f8eb
	mov      r0, r4                   ; 02259F60 0400a0e1
	bl       SoundEffectPlay          ; 02259F64 9ac8f8eb
.loc_02259F68:
	mov      r1, #0                   ; 02259F68 0010a0e3
	mov      r0, r6                   ; 02259F6C 0600a0e1
	mov      r2, r1                   ; 02259F70 0120a0e1
	mov      r3, #1                   ; 02259F74 0130a0e3
	bl       Sub_0225AC0C             ; 02259F78 230300eb
	pop      {r4, r5, r6, pc}         ; 02259F7C 7080bde8
.loc_02259F80:
	mov      r0, r6                   ; 02259F80 0600a0e1
	bl       Power_0225A7B8           ; 02259F84 0b0200eb
	cmp      r0, #0                   ; 02259F88 000050e3
	ldreq    r0, [pc, #0x74]          ; 02259F8C 74009f05
	streq    r0, [r6, #0x24]          ; 02259F90 24008605
	pop      {r4, r5, r6, pc}         ; 02259F94 7080bde8
.loc_02259F98:
	mov      r0, #3                   ; 02259F98 0300a0e3
	mov      r1, #1                   ; 02259F9C 0110a0e3
	mov      r2, #0                   ; 02259FA0 0020a0e3
	mov      r3, #0x3c                ; 02259FA4 3c30a0e3
	bl       ScreenEffectStart        ; 02259FA8 0f7ef8eb
	ldr      r0, [r6, #0x20]          ; 02259FAC 200096e5
	add      r0, r0, #1               ; 02259FB0 010080e2
	str      r0, [r6, #0x24]          ; 02259FB4 240086e5
	pop      {r4, r5, r6, pc}         ; 02259FB8 7080bde8
.loc_02259FBC:
	mov      r0, #3                   ; 02259FBC 0300a0e3
	bl       ScreenEffectIsIdle       ; 02259FC0 567ef8eb
	cmp      r0, #0                   ; 02259FC4 000050e3
	popeq    {r4, r5, r6, pc}         ; 02259FC8 7080bd08
	ldr      r0, [r6, #0x5c]          ; 02259FCC 5c0096e5
	bl       Sub_0208D648             ; 02259FD0 9ccdf8eb
	ldr      r0, [r6, #0x20]          ; 02259FD4 200096e5
	add      r0, r0, #1               ; 02259FD8 010080e2
	str      r0, [r6, #0x24]          ; 02259FDC 240086e5
	pop      {r4, r5, r6, pc}         ; 02259FE0 7080bde8
.loc_02259FE4:
	ldr      r0, [r6, #0x5c]          ; 02259FE4 5c0096e5
	bl       Sub_0208D678             ; 02259FE8 a2cdf8eb
	cmp      r0, #0                   ; 02259FEC 000050e3
	popne    {r4, r5, r6, pc}         ; 02259FF0 7080bd18
	mov      r0, r6                   ; 02259FF4 0600a0e1
	bl       TaskDelete               ; 02259FF8 467cf8eb
	pop      {r4, r5, r6, pc}         ; 02259FFC 7080bde8
	.word    0x0000025B          ; 0225A000
	.word    0x0000270F          ; 0225A004
	.word    0x00000708          ; 0225A008
	.word    0x00000408          ; 0225A00C
	.word    0x00000102          ; 0225A010


Sub_0225A014::
; General logic (not yet identified)
; arm at 0x0225A014, 0x60 bytes
; calls: Sub_0225A074, Sub_0225A908, Sub_0225A9CC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225A014 38402de9
	sub      sp, sp, #0x10            ; 0225A018 10d04de2
	; ptr 0x02260AC0
	ldr      r1, [pc, #0x4c]          ; 0225A01C 4c109fe5
	add      ip, sp, #0               ; 0225A020 00c08de2
	mov      r5, r0                   ; 0225A024 0050a0e1
	ldm      r1, {r0, r1, r2, r3}     ; 0225A028 0f0091e8
	stm      ip, {r0, r1, r2, r3}     ; 0225A02C 0f008ce8
	ldr      r0, [r5, #0x30]          ; 0225A030 300095e5
	mov      r4, #0                   ; 0225A034 0040a0e3
	ldr      r0, [ip, r0, lsl #2]     ; 0225A038 00019ce7
	mov      r1, r4                   ; 0225A03C 0410a0e1
	bl       Sub_0208D0C8             ; 0225A040 20ccf8eb
	str      r0, [r5, #0x5c]          ; 0225A044 5c0085e5
	mov      r0, r5                   ; 0225A048 0500a0e1
	bl       Sub_0225A074             ; 0225A04C 080000eb
	mov      r0, r5                   ; 0225A050 0500a0e1
	mov      r1, #2                   ; 0225A054 0210a0e3
	bl       Sub_0225A908             ; 0225A058 2a0200eb
	mov      r0, r5                   ; 0225A05C 0500a0e1
	mov      r1, r4                   ; 0225A060 0410a0e1
	bl       Sub_0225A9CC             ; 0225A064 580200eb
	add      sp, sp, #0x10            ; 0225A068 10d08de2
	pop      {r3, r4, r5, pc}         ; 0225A06C 3880bde8
	.word    0x02260AC0          ; 0225A070


Sub_0225A074::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225A074, 0x310 bytes
; calls: Memcpy_0225AEEC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225A074 f04f2de9
	sub      sp, sp, #0x54            ; 0225A078 54d04de2
	; ptr 0x02260AA8
	ldr      r2, [pc, #0x2ec]         ; 0225A07C ec229fe5
	; ptr 0x02260AB8
	ldr      r1, [pc, #0x2ec]         ; 0225A080 ec129fe5
	ldrh     r5, [r2, #4]             ; 0225A084 b450d2e1
	ldrh     r4, [r1]                 ; 0225A088 b040d1e1
	ldrh     r3, [r1, #2]             ; 0225A08C b230d1e1
	ldrh     r7, [r2]                 ; 0225A090 b070d2e1
	strh     r4, [sp, #0x20]          ; 0225A094 b042cde1
	strh     r3, [sp, #0x22]          ; 0225A098 b232cde1
	ldrh     r3, [r1, #4]             ; 0225A09C b430d1e1
	ldrh     r1, [r1, #6]             ; 0225A0A0 b610d1e1
	ldrh     r6, [r2, #2]             ; 0225A0A4 b260d2e1
	mov      r8, #0                   ; 0225A0A8 0080a0e3
	add      r4, sp, #0x1c            ; 0225A0AC 1c408de2
	strh     r3, [sp, #0x24]          ; 0225A0B0 b432cde1
	strh     r6, [sp, #0x2a]          ; 0225A0B4 ba62cde1
	strh     r5, [sp, #0x2c]          ; 0225A0B8 bc52cde1
	mov      sl, r0                   ; 0225A0BC 00a0a0e1
	strh     r1, [sp, #0x26]          ; 0225A0C0 b612cde1
	strh     r8, [r4]                 ; 0225A0C4 b080c4e1
	strh     r8, [r4, #2]             ; 0225A0C8 b280c4e1
	ldr      r0, [sl, #0x2c]          ; 0225A0CC 2c009ae5
	ldr      r1, [sl, #0x30]          ; 0225A0D0 30109ae5
	mov      r3, r8                   ; 0225A0D4 0830a0e1
	mov      r2, #0x100               ; 0225A0D8 012ca0e3
	strh     r7, [sp, #0x28]          ; 0225A0DC b872cde1
	mov      r5, r8                   ; 0225A0E0 0850a0e1
	add      r6, sp, #0x20            ; 0225A0E4 20608de2
	bl       BgSetScroll              ; 0225A0E8 9896f8eb
	mov      r0, #0x40                ; 0225A0EC 4000a0e3
	str      r0, [sp]                 ; 0225A0F0 00008de5
	mov      r0, #0x20                ; 0225A0F4 2000a0e3
	stmib    sp, {r0, r8}             ; 0225A0F8 01018de9
	ldr      r0, [sl, #0x2c]          ; 0225A0FC 2c009ae5
	ldr      r1, [sl, #0x30]          ; 0225A100 30109ae5
	mov      r2, r8                   ; 0225A104 0820a0e1
	mov      r3, r8                   ; 0225A108 0830a0e1
	bl       GfxDrawClipped           ; 0225A10C f88cf8eb
	mov      r7, #0x76                ; 0225A110 7670a0e3
	mov      r0, r7                   ; 0225A114 0700a0e1
	bl       ImageLoad                ; 0225A118 02b8f8eb
	mov      r0, #1                   ; 0225A11C 0100a0e3
	str      r0, [sp]                 ; 0225A120 00008de5
	ldrsh    r1, [sl, #0x34]          ; 0225A124 f413dae1
	mov      r3, r7                   ; 0225A128 0730a0e1
	mov      r0, #7                   ; 0225A12C 0700a0e3
	and      r1, r1, #0xff            ; 0225A130 ff1001e2
	stmib    sp, {r1, r6}             ; 0225A134 42008de9
	str      r4, [sp, #0xc]           ; 0225A138 0c408de5
	ldr      r1, [sl, #0x2c]          ; 0225A13C 2c109ae5
	ldr      r2, [sl, #0x30]          ; 0225A140 30209ae5
	bl       Sub_02087A8C             ; 0225A144 50b6f8eb
.loc_0225A148:
	ldr      r1, [sl, #0x38]          ; 0225A148 38109ae5
	mov      r0, #0x44                ; 0225A14C 4400a0e3
	mla      r7, r8, r0, r1           ; 0225A150 981027e0
	ldrsh    r0, [r7, #4]             ; 0225A154 f400d7e1
	add      r2, sp, #0x16            ; 0225A158 16208de2
	mov      r1, #3                   ; 0225A15C 0310a0e3
	bl       Memcpy_0225AEEC          ; 0225A160 610300eb
	mov      sb, #0                   ; 0225A164 0090a0e3
	mvn      r4, #0                   ; 0225A168 0040e0e3
	mov      r6, #0x65                ; 0225A16C 6560a0e3
	mov      fp, #0x69                ; 0225A170 69b0a0e3
.loc_0225A174:
	lsl      r1, sb, #1               ; 0225A174 8910a0e1
	add      r0, sp, #0x16            ; 0225A178 16008de2
	ldrsh    r0, [r0, r1]             ; 0225A17C f10090e1
	cmp      r0, r4                   ; 0225A180 040050e1
	addeq    r0, r7, sb, lsl #2       ; 0225A184 09018700
	streq    r4, [r0, #8]             ; 0225A188 08408005
	beq      .loc_0225A1E4            ; 0225A18C 1400000a
	str      r0, [sp, #0x40]          ; 0225A190 40008de5
	str      r6, [sp, #0x30]          ; 0225A194 30608de5
	ldr      r1, [r7, #0x34]          ; 0225A198 341097e5
	ldr      r0, [pc, #0x1d4]         ; 0225A19C d4019fe5
	rsb      r1, r1, #0xa0            ; 0225A1A0 a01061e2
	add      r1, r1, sb, lsl #3       ; 0225A1A4 891181e0
	str      r1, [sp, #0x34]          ; 0225A1A8 34108de5
	ldr      r2, [r7, #0x38]          ; 0225A1AC 382097e5
	mov      r1, #2                   ; 0225A1B0 0210a0e3
	rsb      r2, r2, #0x19            ; 0225A1B4 192062e2
	add      r2, r2, r8, lsl #5       ; 0225A1B8 882282e0
	str      r2, [sp, #0x38]          ; 0225A1BC 38208de5
	strb     fp, [sp, #0x48]          ; 0225A1C0 48b0cde5
	strb     r5, [sp, #0x49]          ; 0225A1C4 4950cde5
	add      r2, sp, #0x30            ; 0225A1C8 30208de2
	str      r2, [sp]                 ; 0225A1CC 00208de5
	mov      r2, r5                   ; 0225A1D0 0520a0e1
	mov      r3, r5                   ; 0225A1D4 0530a0e1
	bl       ObjCreate                ; 0225A1D8 f3a9f8eb
	add      r1, r7, sb, lsl #2       ; 0225A1DC 091187e0
	str      r0, [r1, #8]             ; 0225A1E0 080081e5
.loc_0225A1E4:
	add      sb, sb, #1               ; 0225A1E4 019089e2
	cmp      sb, #3                   ; 0225A1E8 030059e3
	blt      .loc_0225A174            ; 0225A1EC e0ffffba
	add      r8, r8, #1               ; 0225A1F0 018088e2
	cmp      r8, #4                   ; 0225A1F4 040058e3
	blt      .loc_0225A148            ; 0225A1F8 d2ffffba
	ldrsh    r0, [sl, #0x40]          ; 0225A1FC f004dae1
	add      r2, sp, #0x10            ; 0225A200 10208de2
	mov      r1, #3                   ; 0225A204 0310a0e3
	bl       Memcpy_0225AEEC          ; 0225A208 370300eb
	mov      sb, #0                   ; 0225A20C 0090a0e3
	mvn      r4, #0                   ; 0225A210 0040e0e3
	mov      r8, #0x65                ; 0225A214 6580a0e3
	add      r7, sp, #0x28            ; 0225A218 28708de2
	mov      r6, #0x2c                ; 0225A21C 2c60a0e3
	mov      fp, #0x64                ; 0225A220 64b0a0e3
	mov      r5, #2                   ; 0225A224 0250a0e3
.loc_0225A228:
	lsl      r1, sb, #1               ; 0225A228 8910a0e1
	add      r0, sp, #0x10            ; 0225A22C 10008de2
	ldrsh    r0, [r0, r1]             ; 0225A230 f10090e1
	cmp      r0, r4                   ; 0225A234 040050e1
	addeq    r0, sl, sb, lsl #2       ; 0225A238 09018a00
	streq    r4, [r0, #0x44]          ; 0225A23C 44408005
	beq      .loc_0225A290            ; 0225A240 1200000a
	str      r0, [sp, #0x40]          ; 0225A244 40008de5
	ldrsh    r0, [r7, r1]             ; 0225A248 f10097e1
	mov      r1, #0                   ; 0225A24C 0010a0e3
	strb     r1, [sp, #0x49]          ; 0225A250 4910cde5
	str      r0, [sp, #0x34]          ; 0225A254 34008de5
	str      r8, [sp, #0x30]          ; 0225A258 30808de5
	str      r6, [sp, #0x38]          ; 0225A25C 38608de5
	ldr      r0, [pc, #0x114]         ; 0225A260 14019fe5
	strb     fp, [sp, #0x48]          ; 0225A264 48b0cde5
	add      r1, sp, #0x30            ; 0225A268 30108de2
	str      r1, [sp]                 ; 0225A26C 00108de5
	mov      r1, r5                   ; 0225A270 0510a0e1
	mov      r2, #1                   ; 0225A274 0120a0e3
	mov      r3, #0                   ; 0225A278 0030a0e3
	bl       ObjCreate                ; 0225A27C caa9f8eb
	add      r1, sl, sb, lsl #2       ; 0225A280 09118ae0
	str      r0, [r1, #0x44]          ; 0225A284 440081e5
	mov      r1, r5                   ; 0225A288 0510a0e1
	bl       ObjFlagsSet              ; 0225A28C 7cabf8eb
.loc_0225A290:
	add      sb, sb, #1               ; 0225A290 019089e2
	cmp      sb, #3                   ; 0225A294 030059e3
	blt      .loc_0225A228            ; 0225A298 e2ffffba
	mov      r0, #0x65                ; 0225A29C 6500a0e3
	str      r0, [sp, #0x30]          ; 0225A2A0 30008de5
	ldrsh    r0, [sl, #0x40]          ; 0225A2A4 f004dae1
	mov      r6, #0                   ; 0225A2A8 0060a0e3
	cmp      r0, #0x50                ; 0225A2AC 500050e3
	movle    r1, #0xa0                ; 0225A2B0 a010a0d3
	movle    r0, #0x20                ; 0225A2B4 2000a0d3
	strle    r6, [sp, #0x40]          ; 0225A2B8 40608dd5
	strle    r1, [sp, #0x34]          ; 0225A2BC 34108dd5
	strle    r0, [sp, #0x38]          ; 0225A2C0 38008dd5
	ble      .loc_0225A2E0            ; 0225A2C4 050000da
	mov      r2, #1                   ; 0225A2C8 0120a0e3
	mov      r1, #0x80                ; 0225A2CC 8010a0e3
	mov      r0, #0x10                ; 0225A2D0 1000a0e3
	str      r2, [sp, #0x40]          ; 0225A2D4 40208de5
	str      r1, [sp, #0x34]          ; 0225A2D8 34108de5
	str      r0, [sp, #0x38]          ; 0225A2DC 38008de5
.loc_0225A2E0:
	mov      r4, #2                   ; 0225A2E0 0240a0e3
	mov      r7, #0x68                ; 0225A2E4 6870a0e3
	ldr      r0, [pc, #0x90]          ; 0225A2E8 90009fe5
	add      r5, sp, #0x30            ; 0225A2EC 30508de2
	mov      r1, r4                   ; 0225A2F0 0410a0e1
	mov      r2, r4                   ; 0225A2F4 0420a0e1
	mov      r3, r6                   ; 0225A2F8 0630a0e1
	strb     r7, [sp, #0x48]          ; 0225A2FC 4870cde5
	strb     r6, [sp, #0x49]          ; 0225A300 4960cde5
	str      r5, [sp]                 ; 0225A304 00508de5
	bl       ObjCreate                ; 0225A308 a7a9f8eb
	mov      r1, r4                   ; 0225A30C 0410a0e1
	str      r0, [sl, #0x50]          ; 0225A310 50008ae5
	bl       ObjFlagsSet              ; 0225A314 5aabf8eb
	mov      r1, #0x65                ; 0225A318 6510a0e3
	mov      r0, #0xa                 ; 0225A31C 0a00a0e3
	mov      r2, #0x98                ; 0225A320 9820a0e3
	str      r1, [sp, #0x30]          ; 0225A324 30108de5
	mov      r1, #0x40                ; 0225A328 4010a0e3
	str      r0, [sp, #0x40]          ; 0225A32C 40008de5
	mov      r0, #0x67                ; 0225A330 6700a0e3
	str      r1, [sp, #0x38]          ; 0225A334 38108de5
	strb     r0, [sp, #0x48]          ; 0225A338 4800cde5
	mov      r1, r4                   ; 0225A33C 0410a0e1
	mov      r3, r6                   ; 0225A340 0630a0e1
	strb     r6, [sp, #0x49]          ; 0225A344 4960cde5
	str      r2, [sp, #0x34]          ; 0225A348 34208de5
	add      r0, r2, #0x920           ; 0225A34C 920e82e2
	mov      r2, #1                   ; 0225A350 0120a0e3
	str      r5, [sp]                 ; 0225A354 00508de5
	bl       ObjCreate                ; 0225A358 93a9f8eb
	mov      r1, r4                   ; 0225A35C 0410a0e1
	str      r0, [sl, #0x54]          ; 0225A360 54008ae5
	bl       ObjFlagsSet              ; 0225A364 46abf8eb
	add      sp, sp, #0x54            ; 0225A368 54d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225A36C f08fbde8
	.word    0x02260AA8          ; 0225A370
	.word    0x02260AB8          ; 0225A374
	.word    0x000009B4          ; 0225A378
	.word    0x000009B8          ; 0225A37C
	.word    0x000009B5          ; 0225A380


Sub_0225A384::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225A384, 0xF4 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0225A384 f8472de9
	sub      sp, sp, #0xc             ; 0225A388 0cd04de2
	mov      r7, #0                   ; 0225A38C 0070a0e3
	mov      sb, r0                   ; 0225A390 0090a0e1
	mvn      r4, #0                   ; 0225A394 0040e0e3
	mov      r5, r7                   ; 0225A398 0750a0e1
	mov      sl, #0x44                ; 0225A39C 44a0a0e3
.loc_0225A3A0:
	ldr      r0, [sb, #0x38]          ; 0225A3A0 380099e5
	mov      r8, r5                   ; 0225A3A4 0580a0e1
	mla      r6, r7, sl, r0           ; 0225A3A8 970a26e0
.loc_0225A3AC:
	add      r0, r6, r8, lsl #2       ; 0225A3AC 080186e0
	ldr      r0, [r0, #8]             ; 0225A3B0 080090e5
	cmp      r0, r4                   ; 0225A3B4 040050e1
	beq      .loc_0225A3C8            ; 0225A3B8 0200000a
	bl       ObjDestroy               ; 0225A3BC 78aaf8eb
	add      r0, r6, r8, lsl #2       ; 0225A3C0 080186e0
	str      r4, [r0, #8]             ; 0225A3C4 084080e5
.loc_0225A3C8:
	add      r8, r8, #1               ; 0225A3C8 018088e2
	cmp      r8, #3                   ; 0225A3CC 030058e3
	blt      .loc_0225A3AC            ; 0225A3D0 f5ffffba
	add      r7, r7, #1               ; 0225A3D4 017087e2
	cmp      r7, #4                   ; 0225A3D8 040057e3
	blt      .loc_0225A3A0            ; 0225A3DC efffffba
	mov      r5, #0                   ; 0225A3E0 0050a0e3
	mvn      r4, #0                   ; 0225A3E4 0040e0e3
.loc_0225A3E8:
	add      r0, sb, r5, lsl #2       ; 0225A3E8 050189e0
	ldr      r0, [r0, #0x44]          ; 0225A3EC 440090e5
	cmp      r0, r4                   ; 0225A3F0 040050e1
	beq      .loc_0225A404            ; 0225A3F4 0200000a
	bl       ObjDestroy               ; 0225A3F8 69aaf8eb
	add      r0, sb, r5, lsl #2       ; 0225A3FC 050189e0
	str      r4, [r0, #0x44]          ; 0225A400 444080e5
.loc_0225A404:
	add      r5, r5, #1               ; 0225A404 015085e2
	cmp      r5, #3                   ; 0225A408 030055e3
	blt      .loc_0225A3E8            ; 0225A40C f5ffffba
	ldr      r0, [sb, #0x50]          ; 0225A410 500099e5
	bl       ObjDestroy               ; 0225A414 62aaf8eb
	mvn      r4, #0                   ; 0225A418 0040e0e3
	ldr      r0, [sb, #0x54]          ; 0225A41C 540099e5
	str      r4, [sb, #0x50]          ; 0225A420 504089e5
	bl       ObjDestroy               ; 0225A424 5eaaf8eb
	mov      r0, #0x76                ; 0225A428 7600a0e3
	str      r4, [sb, #0x54]          ; 0225A42C 544089e5
	bl       ImageFree                ; 0225A430 44b7f8eb
	mov      r4, #0                   ; 0225A434 0040a0e3
	ldr      r0, [sb, #0x2c]          ; 0225A438 2c0099e5
	ldr      r1, [sb, #0x30]          ; 0225A43C 301099e5
	mov      r2, r4                   ; 0225A440 0420a0e1
	mov      r3, r4                   ; 0225A444 0430a0e1
	bl       BgSetScroll              ; 0225A448 c095f8eb
	mov      r0, #0x40                ; 0225A44C 4000a0e3
	str      r0, [sp]                 ; 0225A450 00008de5
	mov      r0, #0x20                ; 0225A454 2000a0e3
	stmib    sp, {r0, r4}             ; 0225A458 11008de9
	ldr      r0, [sb, #0x2c]          ; 0225A45C 2c0099e5
	ldr      r1, [sb, #0x30]          ; 0225A460 301099e5
	mov      r2, r4                   ; 0225A464 0420a0e1
	mov      r3, r4                   ; 0225A468 0430a0e1
	bl       GfxDrawClipped           ; 0225A46C 208cf8eb
	add      sp, sp, #0xc             ; 0225A470 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225A474 f887bde8


Sub_0225A478::
; Contains a loop
; arm at 0x0225A478, 0x2C4 bytes
; calls: Memcpy_0225AEEC, Sub_0225A73C, Sub_0225A9CC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225A478 f84f2de9
	sub      sp, sp, #0x58            ; 0225A47C 58d04de2
	; ptr 0x02260AB0
	ldr      r1, [pc, #0x2ac]         ; 0225A480 ac129fe5
	mov      r4, #0x6d                ; 0225A484 6d40a0e3
	ldrh     r3, [r1]                 ; 0225A488 b030d1e1
	ldrh     r2, [r1, #2]             ; 0225A48C b220d1e1
	mov      sl, r0                   ; 0225A490 00a0a0e1
	strh     r3, [sp, #0x20]          ; 0225A494 b032cde1
	strh     r2, [sp, #0x22]          ; 0225A498 b222cde1
	ldrh     r2, [r1, #4]             ; 0225A49C b420d1e1
	ldrh     r1, [r1, #6]             ; 0225A4A0 b610d1e1
	add      r5, sp, #0x1c            ; 0225A4A4 1c508de2
	mov      sb, #0                   ; 0225A4A8 0090a0e3
	mov      r0, r4                   ; 0225A4AC 0400a0e1
	strh     r2, [sp, #0x24]          ; 0225A4B0 b422cde1
	strh     r1, [sp, #0x26]          ; 0225A4B4 b612cde1
	strh     sb, [r5]                 ; 0225A4B8 b090c5e1
	strh     sb, [r5, #2]             ; 0225A4BC b290c5e1
	add      r6, sp, #0x20            ; 0225A4C0 20608de2
	bl       ImageLoad                ; 0225A4C4 17b7f8eb
	mov      r0, #1                   ; 0225A4C8 0100a0e3
	str      r0, [sp]                 ; 0225A4CC 00008de5
	ldrsh    r1, [sl, #0x34]          ; 0225A4D0 f413dae1
	mov      r3, r4                   ; 0225A4D4 0430a0e1
	mov      r0, #7                   ; 0225A4D8 0700a0e3
	and      r1, r1, #0xff            ; 0225A4DC ff1001e2
	stmib    sp, {r1, r6}             ; 0225A4E0 42008de9
	str      r5, [sp, #0xc]           ; 0225A4E4 0c508de5
	ldr      r1, [sl, #0x2c]          ; 0225A4E8 2c109ae5
	ldr      r2, [sl, #0x30]          ; 0225A4EC 30209ae5
	bl       Sub_02087A8C             ; 0225A4F0 65b5f8eb
	ldr      r0, [sl, #0x58]          ; 0225A4F4 58009ae5
	add      r8, sp, #0x4c            ; 0225A4F8 4c808de2
	ldr      r0, [r0, #0xc]           ; 0225A4FC 0c0090e5
	mov      r1, #6                   ; 0225A500 0610a0e3
	mov      r2, r8                   ; 0225A504 0820a0e1
	bl       Memcpy_0225AEEC          ; 0225A508 770200eb
	mov      r7, #0x65                ; 0225A50C 6570a0e3
	mov      r6, #0x8c                ; 0225A510 8c60a0e3
	mov      fp, #0x69                ; 0225A514 69b0a0e3
	mov      r5, #2                   ; 0225A518 0250a0e3
	mvn      r4, #0                   ; 0225A51C 0040e0e3
.loc_0225A520:
	lsl      r0, sb, #1               ; 0225A520 8900a0e1
	ldrsh    r1, [r8, r0]             ; 0225A524 f01098e1
	lsl      r0, sb, #4               ; 0225A528 0902a0e1
	add      r0, r0, #0x91            ; 0225A52C 910080e2
	cmp      r1, r4                   ; 0225A530 040051e1
	moveq    r1, #0                   ; 0225A534 0010a003
	str      r0, [sp, #0x2c]          ; 0225A538 2c008de5
	mov      r0, #0                   ; 0225A53C 0000a0e3
	str      r1, [sp, #0x38]          ; 0225A540 38108de5
	strb     r0, [sp, #0x41]          ; 0225A544 4100cde5
	str      r7, [sp, #0x28]          ; 0225A548 28708de5
	str      r6, [sp, #0x30]          ; 0225A54C 30608de5
	strb     fp, [sp, #0x40]          ; 0225A550 40b0cde5
	add      r2, sp, #0x28            ; 0225A554 28208de2
	str      r2, [sp]                 ; 0225A558 00208de5
	mov      r2, #0                   ; 0225A55C 0020a0e3
	ldr      r0, [pc, #0x1d0]         ; 0225A560 d0019fe5
	mov      r1, r5                   ; 0225A564 0510a0e1
	mov      r3, r2                   ; 0225A568 0230a0e1
	bl       ObjCreate                ; 0225A56C 0ea9f8eb
	ldr      r2, [sl, #0x58]          ; 0225A570 58209ae5
	lsl      r1, sb, #1               ; 0225A574 8910a0e1
	add      r2, r2, sb, lsl #2       ; 0225A578 092182e0
	str      r0, [r2, #0x2c]          ; 0225A57C 2c0082e5
	ldrsh    r0, [r8, r1]             ; 0225A580 f10098e1
	cmp      r0, r4                   ; 0225A584 040050e1
	bne      .loc_0225A5A0            ; 0225A588 0400001a
	ldr      r0, [sl, #0x58]          ; 0225A58C 58009ae5
	mov      r1, r5                   ; 0225A590 0510a0e1
	add      r0, r0, sb, lsl #2       ; 0225A594 090180e0
	ldr      r0, [r0, #0x2c]          ; 0225A598 2c0090e5
	bl       ObjFlagsSet              ; 0225A59C b8aaf8eb
.loc_0225A5A0:
	add      sb, sb, #1               ; 0225A5A0 019089e2
	cmp      sb, #6                   ; 0225A5A4 060059e3
	blt      .loc_0225A520            ; 0225A5A8 dcffffba
	ldrsh    r0, [sl, #0x40]          ; 0225A5AC f004dae1
	add      r2, sp, #0x16            ; 0225A5B0 16208de2
	mov      r1, #3                   ; 0225A5B4 0310a0e3
	bl       Memcpy_0225AEEC          ; 0225A5B8 4b0200eb
	mov      sb, #0                   ; 0225A5BC 0090a0e3
	mvn      r4, #0                   ; 0225A5C0 0040e0e3
	mov      r8, #0x65                ; 0225A5C4 6580a0e3
	mov      r7, #0x34                ; 0225A5C8 3470a0e3
	mov      r6, #0x69                ; 0225A5CC 6960a0e3
	add      fp, sp, #0x28            ; 0225A5D0 28b08de2
	mov      r5, #2                   ; 0225A5D4 0250a0e3
.loc_0225A5D8:
	lsl      r1, sb, #1               ; 0225A5D8 8910a0e1
	add      r0, sp, #0x16            ; 0225A5DC 16008de2
	ldrsh    r1, [r0, r1]             ; 0225A5E0 f11090e1
	cmp      r1, r4                   ; 0225A5E4 040051e1
	ldreq    r0, [sl, #0x58]          ; 0225A5E8 58009a05
	addeq    r0, r0, sb, lsl #2       ; 0225A5EC 09018000
	streq    r4, [r0, #0x14]          ; 0225A5F0 14408005
	beq      .loc_0225A654            ; 0225A5F4 1600000a
	lsl      r0, sb, #4               ; 0225A5F8 0902a0e1
	add      r0, r0, #0xc1            ; 0225A5FC c10080e2
	str      r0, [sp, #0x2c]          ; 0225A600 2c008de5
	mov      r0, #0                   ; 0225A604 0000a0e3
	str      r1, [sp, #0x38]          ; 0225A608 38108de5
	strb     r0, [sp, #0x41]          ; 0225A60C 4100cde5
	mov      r2, #0                   ; 0225A610 0020a0e3
	str      r8, [sp, #0x28]          ; 0225A614 28808de5
	str      r7, [sp, #0x30]          ; 0225A618 30708de5
	strb     r6, [sp, #0x40]          ; 0225A61C 4060cde5
	ldr      r0, [pc, #0x110]         ; 0225A620 10019fe5
	mov      r1, r5                   ; 0225A624 0510a0e1
	str      fp, [sp]                 ; 0225A628 00b08de5
	mov      r3, r2                   ; 0225A62C 0230a0e1
	bl       ObjCreate                ; 0225A630 dda8f8eb
	ldr      r2, [sl, #0x58]          ; 0225A634 58209ae5
	mov      r1, r5                   ; 0225A638 0510a0e1
	add      r2, r2, sb, lsl #2       ; 0225A63C 092182e0
	str      r0, [r2, #0x14]          ; 0225A640 140082e5
	ldr      r0, [sl, #0x58]          ; 0225A644 58009ae5
	add      r0, r0, sb, lsl #2       ; 0225A648 090180e0
	ldr      r0, [r0, #0x14]          ; 0225A64C 140090e5
	bl       ObjFlagsSet              ; 0225A650 8baaf8eb
.loc_0225A654:
	add      sb, sb, #1               ; 0225A654 019089e2
	cmp      sb, #3                   ; 0225A658 030059e3
	blt      .loc_0225A5D8            ; 0225A65C ddffffba
	ldr      r0, [sl, #0x58]          ; 0225A660 58009ae5
	add      r8, sp, #0x10            ; 0225A664 10808de2
	ldr      r0, [r0]                 ; 0225A668 000090e5
	mov      r2, r8                   ; 0225A66C 0820a0e1
	mov      r1, #3                   ; 0225A670 0310a0e3
	bl       Memcpy_0225AEEC          ; 0225A674 1c0200eb
	mov      sb, #0                   ; 0225A678 0090a0e3
	mvn      r4, #0                   ; 0225A67C 0040e0e3
	mov      r7, #0x65                ; 0225A680 6570a0e3
	mov      r6, #0x2c                ; 0225A684 2c60a0e3
	mov      fp, #0x69                ; 0225A688 69b0a0e3
	mov      r5, #2                   ; 0225A68C 0250a0e3
.loc_0225A690:
	lsl      r0, sb, #1               ; 0225A690 8900a0e1
	ldrsh    r1, [r8, r0]             ; 0225A694 f01098e1
	cmp      r1, r4                   ; 0225A698 040051e1
	ldreq    r0, [sl, #0x58]          ; 0225A69C 58009a05
	addeq    r0, r0, sb, lsl #2       ; 0225A6A0 09018000
	streq    r4, [r0, #0x20]          ; 0225A6A4 20408005
	beq      .loc_0225A70C            ; 0225A6A8 1700000a
	lsl      r0, sb, #4               ; 0225A6AC 0902a0e1
	add      r0, r0, #0x98            ; 0225A6B0 980080e2
	str      r0, [sp, #0x2c]          ; 0225A6B4 2c008de5
	mov      r0, #0                   ; 0225A6B8 0000a0e3
	str      r1, [sp, #0x38]          ; 0225A6BC 38108de5
	strb     r0, [sp, #0x41]          ; 0225A6C0 4100cde5
	str      r7, [sp, #0x28]          ; 0225A6C4 28708de5
	str      r6, [sp, #0x30]          ; 0225A6C8 30608de5
	strb     fp, [sp, #0x40]          ; 0225A6CC 40b0cde5
	add      r3, sp, #0x28            ; 0225A6D0 28308de2
	ldr      r0, [pc, #0x5c]          ; 0225A6D4 5c009fe5
	mov      r2, #0                   ; 0225A6D8 0020a0e3
	str      r3, [sp]                 ; 0225A6DC 00308de5
	mov      r1, r5                   ; 0225A6E0 0510a0e1
	mov      r3, r2                   ; 0225A6E4 0230a0e1
	bl       ObjCreate                ; 0225A6E8 afa8f8eb
	ldr      r2, [sl, #0x58]          ; 0225A6EC 58209ae5
	mov      r1, r5                   ; 0225A6F0 0510a0e1
	add      r2, r2, sb, lsl #2       ; 0225A6F4 092182e0
	str      r0, [r2, #0x20]          ; 0225A6F8 200082e5
	ldr      r0, [sl, #0x58]          ; 0225A6FC 58009ae5
	add      r0, r0, sb, lsl #2       ; 0225A700 090180e0
	ldr      r0, [r0, #0x20]          ; 0225A704 200090e5
	bl       ObjFlagsSet              ; 0225A708 5daaf8eb
.loc_0225A70C:
	add      sb, sb, #1               ; 0225A70C 019089e2
	cmp      sb, #3                   ; 0225A710 030059e3
	blt      .loc_0225A690            ; 0225A714 ddffffba
	mov      r0, sl                   ; 0225A718 0a00a0e1
	bl       Sub_0225A73C             ; 0225A71C 060000eb
	mov      r0, sl                   ; 0225A720 0a00a0e1
	mov      r1, #0                   ; 0225A724 0010a0e3
	bl       Sub_0225A9CC             ; 0225A728 a70000eb
	add      sp, sp, #0x58            ; 0225A72C 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225A730 f88fbde8
	.word    0x02260AB0          ; 0225A734
	.word    0x000009B3          ; 0225A738


Sub_0225A73C::
; Contains a loop
; arm at 0x0225A73C, 0x7C bytes
; calls: Sub_0225C7D8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225A73C f8432de9
	ldr      sb, [pc, #0x64]          ; 0225A740 64909fe5
	mov      r8, r0                   ; 0225A744 0080a0e1
	mov      r6, #0                   ; 0225A748 0060a0e3
	mov      r5, #0xb8                ; 0225A74C b850a0e3
	mov      r4, #4                   ; 0225A750 0440a0e3
.loc_0225A754:
	ldr      r0, [sb]                 ; 0225A754 000099e5
	mov      r1, r5                   ; 0225A758 0510a0e1
	mov      r2, r4                   ; 0225A75C 0420a0e1
	bl       HeapAlloc                ; 0225A760 d937f7eb
	movs     r7, r0                   ; 0225A764 0070b0e1
	beq      .loc_0225A770            ; 0225A768 0000000a
	bl       AllocCountInc            ; 0225A76C 697ef8eb
.loc_0225A770:
	ldr      r0, [r8, #0x58]          ; 0225A770 580098e5
	add      r0, r0, r6, lsl #2       ; 0225A774 060180e0
	add      r6, r6, #1               ; 0225A778 016086e2
	str      r7, [r0, #0x44]          ; 0225A77C 447080e5
	cmp      r6, #3                   ; 0225A780 030056e3
	blt      .loc_0225A754            ; 0225A784 f2ffffba
	ldr      r1, [r8, #0x58]          ; 0225A788 581098e5
	; ptr 0x022628B0
	ldr      r0, [pc, #0x1c]          ; 0225A78C 1c009fe5
	ldr      r1, [r1, #0x44]          ; 0225A790 441091e5
	bl       Sub_0225C7D8             ; 0225A794 0f0800eb
	ldr      r1, [r8, #0x58]          ; 0225A798 581098e5
	; ptr 0x02262880
	ldr      r0, [pc, #0x10]          ; 0225A79C 10009fe5
	ldr      r1, [r1, #0x48]          ; 0225A7A0 481091e5
	bl       Sub_0225C7D8             ; 0225A7A4 0b0800eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225A7A8 f883bde8
	.word    0x02173614          ; 0225A7AC
	.word    0x022628B0          ; 0225A7B0
	.word    0x02262880          ; 0225A7B4


Power_0225A7B8::
; Contains a loop
; arm at 0x0225A7B8, 0x44 bytes, class: power
; calls: Power_0225C888
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225A7B8 70402de9
	mov      r5, #0                   ; 0225A7BC 0050a0e3
	mov      r6, r0                   ; 0225A7C0 0060a0e1
	mov      r4, r5                   ; 0225A7C4 0540a0e1
.loc_0225A7C8:
	ldr      r0, [r6, #0x58]          ; 0225A7C8 580096e5
	add      r0, r0, r4, lsl #2       ; 0225A7CC 040180e0
	ldr      r0, [r0, #0x44]          ; 0225A7D0 440090e5
	bl       Power_0225C888           ; 0225A7D4 2b0800eb
	cmp      r0, #0                   ; 0225A7D8 000050e3
	add      r4, r4, #1               ; 0225A7DC 014084e2
	addne    r5, r5, #1               ; 0225A7E0 01508512
	cmp      r4, #2                   ; 0225A7E4 020054e3
	blt      .loc_0225A7C8            ; 0225A7E8 f6ffffba
	mov      r0, #1                   ; 0225A7EC 0100a0e3
	cmp      r5, #0                   ; 0225A7F0 000055e3
	moveq    r0, #0                   ; 0225A7F4 0000a003
	pop      {r4, r5, r6, pc}         ; 0225A7F8 7080bde8


Memcpy_0225A7FC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225A7FC, 0x48 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225A7FC f8402de9
	ldr      r4, [pc, #0x38]          ; 0225A800 38409fe5
	mov      r7, r0                   ; 0225A804 0070a0e1
	mov      r5, #0                   ; 0225A808 0050a0e3
.loc_0225A80C:
	ldr      r0, [r7, #0x58]          ; 0225A80C 580097e5
	add      r0, r0, r5, lsl #2       ; 0225A810 050180e0
	ldr      r6, [r0, #0x44]          ; 0225A814 446090e5
	cmp      r6, #0                   ; 0225A818 000056e3
	beq      .loc_0225A824            ; 0225A81C 0000000a
	bl       AllocCountDec            ; 0225A820 427ef8eb
.loc_0225A824:
	ldr      r0, [r4]                 ; 0225A824 000094e5
	mov      r1, r6                   ; 0225A828 0610a0e1
	bl       HeapFree                 ; 0225A82C b237f7eb
	add      r5, r5, #1               ; 0225A830 015085e2
	cmp      r5, #3                   ; 0225A834 030055e3
	blt      .loc_0225A80C            ; 0225A838 f3ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0225A83C f880bde8
	.word    0x02173614          ; 0225A840

