; wifi_hw/wifi_hw_02393B50.s  0x02393B50-0x02397768  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_02393B50::
; General logic (not yet identified)
; arm at 0x02393B50, 0x94 bytes, class: wifi_hw
; calls: Sub_02398D0C, WifiHw_02398F90
; called from 0 known site(s)
	.arm
	push     {r2, r3, r4, lr}         ; 02393B50 1c402de9
	ldr      r4, [r0, #4]             ; 02393B54 044090e5
	ldr      r1, [pc, #0x80]          ; 02393B58 80109fe5
	str      r4, [r1, #0x54c]         ; 02393B5C 4c4581e5
	ldr      r2, [r0, #8]             ; 02393B60 082090e5
	str      r2, [r1, #0x550]         ; 02393B64 502581e5
	str      r2, [r4]                 ; 02393B68 002084e5
	ldr      r1, [r0, #0xc]           ; 02393B6C 0c1090e5
	str      r1, [r4, #8]             ; 02393B70 081084e5
	ldr      r0, [r0, #0x10]          ; 02393B74 100090e5
	bl       Sub_02398D0C             ; 02393B78 631400eb
	add      r0, sp, #2               ; 02393B7C 02008de2
	add      r1, sp, #0               ; 02393B80 00108de2
	bl       WifiHw_02398F90          ; 02393B84 011500eb
	cmp      r0, #0                   ; 02393B88 000050e3
	bne      .loc_02393BB8            ; 02393B8C 0900001a
	bl       #0x33b7854               ; 02393B90 2f8f40eb
	mov      r1, #0                   ; 02393B94 0010a0e3
	strh     r1, [r0]                 ; 02393B98 b010c0e1
	mov      r1, #1                   ; 02393B9C 0110a0e3
	strh     r1, [r0, #2]             ; 02393BA0 b210c0e1
	ldrh     r1, [sp, #2]             ; 02393BA4 b210dde1
	strh     r1, [r0, #4]             ; 02393BA8 b410c0e1
	ldrh     r1, [sp]                 ; 02393BAC b010dde1
	strh     r1, [r0, #6]             ; 02393BB0 b610c0e1
	b        .loc_02393BD4            ; 02393BB4 060000ea
.loc_02393BB8:
	ldr      r0, [r4]                 ; 02393BB8 000094e5
	mov      r1, #2                   ; 02393BBC 0210a0e3
	strh     r1, [r0]                 ; 02393BC0 b010c0e1
	bl       #0x33b7854               ; 02393BC4 228f40eb
	mov      r1, #0                   ; 02393BC8 0010a0e3
	strh     r1, [r0]                 ; 02393BCC b010c0e1
	strh     r1, [r0, #2]             ; 02393BD0 b210c0e1
.loc_02393BD4:
	bl       #0x33b7808               ; 02393BD4 0b8f40eb
	pop      {r2, r3, r4, lr}         ; 02393BD8 1c40bde8
	bx       lr                       ; 02393BDC 1eff2fe1
	.word    0x027F87B4          ; 02393BE0


Sub_02393BE4::
; Uses multiply instructions
; Contains a loop
; arm at 0x02393BE4, 0x358 bytes
; calls: Sub_02398378, Thunk_02396A50, Sub_023918E4, Sub_023986C0, Sub_023959A4, Sub_02393AF4, Sub_02393F3C, Sub_02393A3C ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02393BE4 f04f2de9
	sub      sp, sp, #0x20c           ; 02393BE8 83df4de2
	ldr      r0, [pc, #0x338]         ; 02393BEC 38039fe5
	mov      r6, #0                   ; 02393BF0 0060a0e3
	ldr      r8, [r0, #0x550]         ; 02393BF4 508590e5
	mov      fp, #1                   ; 02393BF8 01b0a0e3
	mov      r4, r6                   ; 02393BFC 0640a0e1
	bl       #0x33ae3cc               ; 02393C00 f16940eb
	ldr      r1, [r8, #0xc]           ; 02393C04 0c1098e5
	mov      r5, r0                   ; 02393C08 0050a0e1
	cmp      r1, #1                   ; 02393C0C 010051e3
	bne      .loc_02393C50            ; 02393C10 0e00001a
	ldr      r1, [pc, #0x314]         ; 02393C14 14139fe5
	mov      r0, r4                   ; 02393C18 0400a0e1
	bl       Sub_02398378             ; 02393C1C d51100eb
	str      r4, [r8, #0xc]           ; 02393C20 0c4088e5
	mov      r4, fp                   ; 02393C24 0b40a0e1
	bl       Thunk_02396A50           ; 02393C28 880b00eb
	bl       Sub_023918E4             ; 02393C2C 2cf7ffeb
	ldrh     r0, [r8]                 ; 02393C30 b000d8e1
	cmp      r0, #0xa                 ; 02393C34 0a0050e3
	moveq    r0, #8                   ; 02393C38 0800a003
	strheq   r0, [r8]                 ; 02393C3C b000c801
	beq      .loc_02393C50            ; 02393C40 0200000a
	cmp      r0, #9                   ; 02393C44 090050e3
	moveq    r0, #7                   ; 02393C48 0700a003
	strheq   r0, [r8]                 ; 02393C4C b000c801
.loc_02393C50:
	ldrh     r1, [r8]                 ; 02393C50 b010d8e1
	add      r0, r1, #0xf9            ; 02393C54 f90081e2
	add      r0, r0, #0xff00          ; 02393C58 ff0c80e2
	lsl      r0, r0, #0x10            ; 02393C5C 0008a0e1
	lsr      r0, r0, #0x10            ; 02393C60 2008a0e1
	cmp      r0, #1                   ; 02393C64 010050e3
	bhi      .loc_02393C84            ; 02393C68 0500008a
	add      r0, r8, #0x100           ; 02393C6C 010c88e2
	ldrh     sb, [r0, #0x82]          ; 02393C70 b298d0e1
	mov      sl, #1                   ; 02393C74 01a0a0e3
	cmp      r1, #7                   ; 02393C78 070051e3
	movne    sl, #0                   ; 02393C7C 00a0a013
	b        .loc_02393C88            ; 02393C80 000000ea
.loc_02393C84:
	mov      sb, #0                   ; 02393C84 0090a0e3
.loc_02393C88:
	add      r0, r8, #0x100           ; 02393C88 010c88e2
	strh     r6, [r0, #0x82]          ; 02393C8C b268c0e1
	strh     r6, [r8, #0x86]          ; 02393C90 b668c8e1
	str      r6, [r8, #0x14]          ; 02393C94 146088e5
	str      r6, [r8, #0x10]          ; 02393C98 106088e5
	str      r6, [r8, #0x1c]          ; 02393C9C 1c6088e5
	mov      r0, r5                   ; 02393CA0 0500a0e1
	strh     r6, [r8, #0xc2]          ; 02393CA4 b26cc8e1
	bl       #0x33ae3e0               ; 02393CA8 cc6940eb
	cmp      r4, #0                   ; 02393CAC 000054e3
	beq      .loc_02393CBC            ; 02393CB0 0100000a
	ldr      r0, [pc, #0x274]         ; 02393CB4 74029fe5
	bl       Sub_023986C0             ; 02393CB8 801200eb
.loc_02393CBC:
	cmp      sl, #0                   ; 02393CBC 00005ae3
	strhne   r6, [r8, #0xf6]          ; 02393CC0 b66fc811
	cmp      sb, #0                   ; 02393CC4 000059e3
	beq      .loc_02393D10            ; 02393CC8 1000000a
	mov      r7, #0                   ; 02393CCC 0070a0e3
	add      r5, r8, #0x128           ; 02393CD0 4a5f88e2
	add      r4, r8, #0x8a            ; 02393CD4 8a4088e2
.loc_02393CD8:
	tst      sb, fp, lsl r7           ; 02393CD8 1b0719e1
	beq      .loc_02393D04            ; 02393CDC 0800000a
	cmp      r7, #0                   ; 02393CE0 000057e3
	addeq    r2, r4, #0x100           ; 02393CE4 012c8402
	subne    r1, r7, #1               ; 02393CE8 01104712
	movne    r0, #6                   ; 02393CEC 0600a013
	mlane    r2, r1, r0, r5           ; 02393CF0 91502210
	lsl      r1, r7, #0x10            ; 02393CF4 0718a0e1
	mov      r0, sl                   ; 02393CF8 0a00a0e1
	lsr      r1, r1, #0x10            ; 02393CFC 2118a0e1
	bl       Sub_023959A4             ; 02393D00 270700eb
.loc_02393D04:
	add      r7, r7, #1               ; 02393D04 017087e2
	cmp      r7, #0x10                ; 02393D08 100057e3
	blt      .loc_02393CD8            ; 02393D0C f1ffffba
.loc_02393D10:
	add      r0, r8, #0x128           ; 02393D10 4a0f88e2
	mov      r1, #0                   ; 02393D14 0010a0e3
	mov      r2, #0x5a                ; 02393D18 5a20a0e3
	bl       #0x33ae6b4               ; 02393D1C 646a40eb
	add      r0, sp, #0xc             ; 02393D20 0c008de2
	bl       Sub_02393AF4             ; 02393D24 72ffffeb
	ldrh     r1, [r0, #4]             ; 02393D28 b410d0e1
	cmp      r1, #0                   ; 02393D2C 000051e3
	beq      .loc_02393D40            ; 02393D30 0200000a
	mov      r0, #0x308               ; 02393D34 c20fa0e3
.loc_02393D38:
	bl       Sub_02393F3C             ; 02393D38 7f0000eb
	b        .loc_02393F20            ; 02393D3C 770000ea
.loc_02393D40:
	ldrh     r4, [r0, #6]             ; 02393D40 b640d0e1
	add      r0, sp, #0xc             ; 02393D44 0c008de2
	bl       Sub_02393A3C             ; 02393D48 3bffffeb
	ldrh     r1, [r0, #4]             ; 02393D4C b410d0e1
	cmp      r1, #0                   ; 02393D50 000051e3
	beq      .loc_02393D60            ; 02393D54 0100000a
	mov      r0, #0x284               ; 02393D58 a10fa0e3
	b        .loc_02393D38            ; 02393D5C f5ffffea
.loc_02393D60:
	ldrh     r1, [r0, #6]             ; 02393D60 b610d0e1
	cmp      r4, #0x20                ; 02393D64 200054e3
	bgt      .loc_02393D9C            ; 02393D68 0b0000ca
	bge      .loc_02393E7C            ; 02393D6C 420000aa
	cmp      r4, #0                   ; 02393D70 000054e3
	bgt      .loc_02393D80            ; 02393D74 010000ca
	beq      .loc_02393E9C            ; 02393D78 4700000a
	b        .loc_02393F04            ; 02393D7C 600000ea
.loc_02393D80:
	cmp      r4, #0x12                ; 02393D80 120054e3
	bgt      .loc_02393F04            ; 02393D84 5e0000ca
	cmp      r4, #0x10                ; 02393D88 100054e3
	blt      .loc_02393F04            ; 02393D8C 5c0000ba
	beq      .loc_02393EB8            ; 02393D90 4800000a
	cmp      r4, #0x11                ; 02393D94 110054e3
	b        .loc_02393F04            ; 02393D98 590000ea
.loc_02393D9C:
	cmp      r4, #0x30                ; 02393D9C 300054e3
	bgt      .loc_02393DAC            ; 02393DA0 010000ca
	beq      .loc_02393DB4            ; 02393DA4 0200000a
	b        .loc_02393F04            ; 02393DA8 550000ea
.loc_02393DAC:
	cmp      r4, #0x40                ; 02393DAC 400054e3
	bne      .loc_02393F04            ; 02393DB0 5300001a
.loc_02393DB4:
	add      r0, r1, #0xfe            ; 02393DB4 fe0081e2
	add      r0, r0, #0xff00          ; 02393DB8 ff0c80e2
	lsl      r0, r0, #0x10            ; 02393DBC 0008a0e1
	lsr      r0, r0, #0x10            ; 02393DC0 2008a0e1
	cmp      r0, #1                   ; 02393DC4 010050e3
	bhi      .loc_02393E40            ; 02393DC8 1c00008a
	add      r4, sp, #6               ; 02393DCC 06408de2
	add      r0, r8, #0x8a            ; 02393DD0 8a0088e2
	mov      r1, r4                   ; 02393DD4 0410a0e1
	add      r0, r0, #0x100           ; 02393DD8 010c80e2
	mov      r2, #6                   ; 02393DDC 0620a0e3
	bl       #0x33ae748               ; 02393DE0 586a40eb
	mov      r5, #0                   ; 02393DE4 0050a0e3
	mov      r7, #3                   ; 02393DE8 0370a0e3
	b        .loc_02393E34            ; 02393DEC 100000ea
.loc_02393DF0:
	ldrh     r0, [r8]                 ; 02393DF0 b000d8e1
	cmp      r0, #8                   ; 02393DF4 080050e3
	bne      .loc_02393E7C            ; 02393DF8 1f00001a
	add      r0, sp, #0xc             ; 02393DFC 0c008de2
	mov      r1, r4                   ; 02393E00 0410a0e1
	mov      r2, r7                   ; 02393E04 0720a0e1
	bl       Sub_023931CC             ; 02393E08 effcffeb
	ldrh     r0, [r0, #4]             ; 02393E0C b400d0e1
	cmp      r0, #0                   ; 02393E10 000050e3
	beq      .loc_02393E28            ; 02393E14 0300000a
	cmp      r0, #7                   ; 02393E18 070050e3
	cmpne    r0, #0xc                 ; 02393E1C 0c005013
	beq      .loc_02393E30            ; 02393E20 0200000a
	b        .loc_02393E7C            ; 02393E24 140000ea
.loc_02393E28:
	strh     r7, [r8]                 ; 02393E28 b070c8e1
	b        .loc_02393E7C            ; 02393E2C 120000ea
.loc_02393E30:
	add      r5, r5, #1               ; 02393E30 015085e2
.loc_02393E34:
	cmp      r5, #2                   ; 02393E34 020055e3
	blt      .loc_02393DF0            ; 02393E38 ecffffba
	b        .loc_02393E7C            ; 02393E3C 0e0000ea
.loc_02393E40:
	cmp      r1, #1                   ; 02393E40 010051e3
	bne      .loc_02393E7C            ; 02393E44 0c00001a
	add      r5, sp, #0               ; 02393E48 00508de2
	mov      r1, #0xff                ; 02393E4C ff10a0e3
	mov      r0, r5                   ; 02393E50 0500a0e1
	mov      r2, #6                   ; 02393E54 0620a0e3
	bl       #0x33ae6b4               ; 02393E58 156a40eb
	mov      r4, #3                   ; 02393E5C 0340a0e3
	add      r0, sp, #0xc             ; 02393E60 0c008de2
	mov      r1, r5                   ; 02393E64 0510a0e1
	mov      r2, r4                   ; 02393E68 0420a0e1
	bl       Sub_023931CC             ; 02393E6C d6fcffeb
	ldrh     r0, [r0, #4]             ; 02393E70 b400d0e1
	cmp      r0, #0                   ; 02393E74 000050e3
	strheq   r4, [r8]                 ; 02393E78 b040c801
.loc_02393E7C:
	add      r0, sp, #0xc             ; 02393E7C 0c008de2
	mov      r1, #1                   ; 02393E80 0110a0e3
	bl       Sub_02392F7C             ; 02393E84 3cfcffeb
	ldrh     r1, [r0, #4]             ; 02393E88 b410d0e1
	cmp      r1, #0                   ; 02393E8C 000051e3
	beq      .loc_02393E9C            ; 02393E90 0100000a
	mov      r0, #0                   ; 02393E94 0000a0e3
	b        .loc_02393D38            ; 02393E98 a6ffffea
.loc_02393E9C:
	add      r0, sp, #0xc             ; 02393E9C 0c008de2
	bl       Sub_02393A68             ; 02393EA0 f0feffeb
	ldrh     r1, [r0, #4]             ; 02393EA4 b410d0e1
	cmp      r1, #0                   ; 02393EA8 000051e3
	beq      .loc_02393EB8            ; 02393EAC 0100000a
	ldr      r0, [pc, #0x7c]          ; 02393EB0 7c009fe5
	b        .loc_02393D38            ; 02393EB4 9fffffea
.loc_02393EB8:
	add      r0, r8, #0x100           ; 02393EB8 010c88e2
	ldrh     r0, [r0, #0xee]          ; 02393EBC be0ed0e1
	cmp      r0, #0                   ; 02393EC0 000050e3
	bne      .loc_02393EF0            ; 02393EC4 0900001a
	add      r0, sp, #0xc             ; 02393EC8 0c008de2
	mov      r1, fp                   ; 02393ECC 0b10a0e1
	bl       Sub_02393768             ; 02393ED0 24feffeb
	ldrh     r1, [r0, #4]             ; 02393ED4 b410d0e1
	cmp      r1, #0                   ; 02393ED8 000051e3
	beq      .loc_02393EE8            ; 02393EDC 0100000a
	ldr      r0, [pc, #0x50]          ; 02393EE0 50009fe5
	b        .loc_02393D38            ; 02393EE4 93ffffea
.loc_02393EE8:
	add      r0, r8, #0x100           ; 02393EE8 010c88e2
	strh     fp, [r0, #0xee]          ; 02393EEC bebec0e1
.loc_02393EF0:
	mov      r0, #2                   ; 02393EF0 0200a0e3
	strh     r0, [r8]                 ; 02393EF4 b000c8e1
	str      r6, [r8, #0x198]         ; 02393EF8 986188e5
	bl       Sub_023919FC             ; 02393EFC bef6ffeb
	b        .loc_02393F10            ; 02393F00 020000ea
.loc_02393F04:
	mov      r0, #0x308               ; 02393F04 c20fa0e3
	mov      r1, #0                   ; 02393F08 0010a0e3
	b        .loc_02393D38            ; 02393F0C 89ffffea
.loc_02393F10:
	bl       #0x33b7854               ; 02393F10 4f8e40eb
	strh     fp, [r0]                 ; 02393F14 b0b0c0e1
	strh     r6, [r0, #2]             ; 02393F18 b260c0e1
	bl       #0x33b7808               ; 02393F1C 398e40eb
.loc_02393F20:
	add      sp, sp, #0x20c           ; 02393F20 83df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02393F24 f04fbde8
	bx       lr                       ; 02393F28 1eff2fe1
	.word    0x027F87B4          ; 02393F2C
	.word    0x0000FFFF          ; 02393F30
	.word    0x00000302          ; 02393F34
	.word    0x0000020E          ; 02393F38


Sub_02393F3C::
; Leaf function (calls nothing)
; arm at 0x02393F3C, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02393F3C 38402de9
	mov      r5, r0                   ; 02393F40 0050a0e1
	mov      r4, r1                   ; 02393F44 0140a0e1
	bl       #0x33b7854               ; 02393F48 418e40eb
	mov      r1, #1                   ; 02393F4C 0110a0e3
	strh     r1, [r0]                 ; 02393F50 b010c0e1
	strh     r1, [r0, #2]             ; 02393F54 b210c0e1
	strh     r5, [r0, #4]             ; 02393F58 b450c0e1
	strh     r4, [r0, #6]             ; 02393F5C b640c0e1
	bl       #0x33b7808               ; 02393F60 288e40eb
	pop      {r3, r4, r5, lr}         ; 02393F64 3840bde8
	bx       lr                       ; 02393F68 1eff2fe1


Sub_02393F6C::
; General logic (not yet identified)
; arm at 0x02393F6C, 0x9C bytes
; calls: Sub_02393A50
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02393F6C 70402de9
	sub      sp, sp, #0x200           ; 02393F70 02dc4de2
	ldr      r0, [pc, #0x88]          ; 02393F74 88009fe5
	mov      r5, #2                   ; 02393F78 0250a0e3
	ldr      r6, [r0, #0x550]         ; 02393F7C 506590e5
	ldrh     r0, [r6]                 ; 02393F80 b000d6e1
	cmp      r0, #2                   ; 02393F84 020050e3
	beq      .loc_02393FA0            ; 02393F88 0400000a
	bl       #0x33b7854               ; 02393F8C 308e40eb
	strh     r5, [r0]                 ; 02393F90 b050c0e1
	mov      r1, #3                   ; 02393F94 0310a0e3
	strh     r1, [r0, #2]             ; 02393F98 b210c0e1
	b        .loc_02393FF4            ; 02393F9C 140000ea
.loc_02393FA0:
	add      r0, sp, #0               ; 02393FA0 00008de2
	bl       Sub_02393A50             ; 02393FA4 a9feffeb
	ldrh     r4, [r0, #4]             ; 02393FA8 b440d0e1
	cmp      r4, #0                   ; 02393FAC 000054e3
	beq      .loc_02393FD4            ; 02393FB0 0700000a
	bl       #0x33b7854               ; 02393FB4 268e40eb
	strh     r5, [r0]                 ; 02393FB8 b050c0e1
	mov      r1, #1                   ; 02393FBC 0110a0e3
	strh     r1, [r0, #2]             ; 02393FC0 b210c0e1
	add      r1, r1, #0x300           ; 02393FC4 031c81e2
	strh     r1, [r0, #4]             ; 02393FC8 b410c0e1
	strh     r4, [r0, #6]             ; 02393FCC b640c0e1
	b        .loc_02393FF4            ; 02393FD0 070000ea
.loc_02393FD4:
	mov      r0, #1                   ; 02393FD4 0100a0e3
	strh     r0, [r6]                 ; 02393FD8 b000c6e1
	bl       #0x33b38d8               ; 02393FDC 3d7e40eb
	mov      r4, #0                   ; 02393FE0 0040a0e3
	strh     r4, [r6]                 ; 02393FE4 b040c6e1
	bl       #0x33b7854               ; 02393FE8 198e40eb
	strh     r5, [r0]                 ; 02393FEC b050c0e1
	strh     r4, [r0, #2]             ; 02393FF0 b240c0e1
.loc_02393FF4:
	bl       #0x33b7808               ; 02393FF4 038e40eb
	add      sp, sp, #0x200           ; 02393FF8 02dc8de2
	pop      {r4, r5, r6, lr}         ; 02393FFC 7040bde8
	bx       lr                       ; 02394000 1eff2fe1
	.word    0x027F87B4          ; 02394004


Sub_02394008::
; General logic (not yet identified)
; arm at 0x02394008, 0xA8 bytes
; calls: Sub_02393824
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02394008 70402de9
	sub      sp, sp, #0x200           ; 0239400C 02dc4de2
	ldr      r1, [pc, #0x90]          ; 02394010 90109fe5
	ldr      r0, [r0, #4]             ; 02394014 040090e5
	ldr      r6, [r1, #0x550]         ; 02394018 506591e5
	mov      r2, #0x40                ; 0239401C 4020a0e3
	add      r1, r6, #0xe8            ; 02394020 e81086e2
	mov      r4, #7                   ; 02394024 0740a0e3
	bl       #0x33ae748               ; 02394028 c66940eb
	add      r0, r6, #0x100           ; 0239402C 010c86e2
	ldrh     r1, [r0, #0x1a]          ; 02394030 ba11d0e1
	ldrh     r0, [r0, #0xf4]          ; 02394034 b40fd0e1
	mov      r5, #1                   ; 02394038 0150a0e3
	tst      r0, r5, lsl r1           ; 0239403C 150110e1
	bne      .loc_02394054            ; 02394040 0300001a
	bl       #0x33b7854               ; 02394044 028e40eb
	strh     r4, [r0]                 ; 02394048 b040c0e1
	mov      r1, #6                   ; 0239404C 0610a0e3
	b        .loc_02394094            ; 02394050 0f0000ea
.loc_02394054:
	ldrh     r1, [r6, #0xf8]          ; 02394054 b81fd6e1
	add      r0, sp, #0               ; 02394058 00008de2
	bl       Sub_02393824             ; 0239405C f0fdffeb
	ldrh     r6, [r0, #4]             ; 02394060 b460d0e1
	cmp      r6, #0                   ; 02394064 000056e3
	beq      .loc_02394088            ; 02394068 0600000a
	bl       #0x33b7854               ; 0239406C f88d40eb
	strh     r4, [r0]                 ; 02394070 b040c0e1
	ldr      r1, [pc, #0x30]          ; 02394074 30109fe5
	strh     r5, [r0, #2]             ; 02394078 b250c0e1
	strh     r1, [r0, #4]             ; 0239407C b410c0e1
	strh     r6, [r0, #6]             ; 02394080 b660c0e1
	b        .loc_02394098            ; 02394084 030000ea
.loc_02394088:
	bl       #0x33b7854               ; 02394088 f18d40eb
	strh     r4, [r0]                 ; 0239408C b040c0e1
	mov      r1, #0                   ; 02394090 0010a0e3
.loc_02394094:
	strh     r1, [r0, #2]             ; 02394094 b210c0e1
.loc_02394098:
	bl       #0x33b7808               ; 02394098 da8d40eb
	add      sp, sp, #0x200           ; 0239409C 02dc8de2
	pop      {r4, r5, r6, lr}         ; 023940A0 7040bde8
	bx       lr                       ; 023940A4 1eff2fe1
	.word    0x027F87B4          ; 023940A8
	.word    0x00000212          ; 023940AC


Sub_023940B0::
; Contains a loop
; arm at 0x023940B0, 0x254 bytes
; calls: Sub_02391680, Sub_02393A80, Sub_02394304, Sub_02392FC8, Sub_023915BC, Sub_023932BC, Sub_02391A30, Sub_02391A78
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023940B0 f84f2de9
	sub      sp, sp, #0x2b8           ; 023940B4 aedf4de2
	ldr      r1, [pc, #0x240]         ; 023940B8 40129fe5
	add      fp, sp, #0xb8            ; 023940BC b8b08de2
	ldr      r7, [r1, #0x550]         ; 023940C0 507591e5
	mov      r4, #1                   ; 023940C4 0140a0e3
	ldrh     r1, [r7]                 ; 023940C8 b010d7e1
	mov      r6, #8                   ; 023940CC 0860a0e3
	cmp      r1, #2                   ; 023940D0 020051e3
	mov      r5, #0                   ; 023940D4 0050a0e3
	bne      .loc_023940E8            ; 023940D8 0200001a
	ldr      r1, [r7, #0xc8]          ; 023940DC c81097e5
	tst      r1, #1                   ; 023940E0 010011e3
	beq      .loc_02394104            ; 023940E4 0600000a
.loc_023940E8:
	bl       #0x33b7854               ; 023940E8 d98d40eb
	strh     r6, [r0]                 ; 023940EC b060c0e1
	mov      r1, #3                   ; 023940F0 0310a0e3
.loc_023940F4:
	strh     r1, [r0, #2]             ; 023940F4 b210c0e1
	strh     r5, [r0, #8]             ; 023940F8 b850c0e1
	bl       #0x33b7808               ; 023940FC c18d40eb
	b        .loc_023942F4            ; 02394100 7b0000ea
.loc_02394104:
	add      r1, r7, #0x100           ; 02394104 011c87e2
	ldrh     r2, [r1, #0x1a]          ; 02394108 ba21d1e1
	mov      sb, r4                   ; 0239410C 0490a0e1
	ldrh     r3, [r1, #0xf6]          ; 02394110 b63fd1e1
	lsl      r2, sb, r2               ; 02394114 1922a0e1
	ldr      r8, [r0, #4]             ; 02394118 048090e5
	tst      r3, r2, asr #1           ; 0239411C c20013e1
	bne      .loc_02394134            ; 02394120 0300001a
	bl       #0x33b7854               ; 02394124 ca8d40eb
	strh     r6, [r0]                 ; 02394128 b060c0e1
	mov      r1, #6                   ; 0239412C 0610a0e3
	b        .loc_023940F4            ; 02394130 efffffea
.loc_02394134:
	strh     sb, [r7, #0xe6]          ; 02394134 b69ec7e1
	strh     r5, [r1, #0x88]          ; 02394138 b858c1e1
	bl       #0x33ae3cc               ; 0239413C a26840eb
	add      r1, r7, #0x100           ; 02394140 011c87e2
	strh     r5, [r1, #0x82]          ; 02394144 b258c1e1
	strh     r5, [r7, #0x86]          ; 02394148 b658c7e1
	bl       #0x33ae3e0               ; 0239414C a36840eb
	add      r2, r7, #0x100           ; 02394150 012c87e2
	mov      r1, fp                   ; 02394154 0b10a0e1
	mov      r0, r6                   ; 02394158 0600a0e1
	strh     sb, [r2, #0xee]          ; 0239415C be9ec2e1
	bl       Sub_02391680             ; 02394160 46f5ffeb
	cmp      r0, #0                   ; 02394164 000050e3
	beq      .loc_023942F4            ; 02394168 6100000a
	mov      r0, fp                   ; 0239416C 0b00a0e1
	bl       Sub_02393A80             ; 02394170 42feffeb
	ldrh     r1, [r0, #4]             ; 02394174 b410d0e1
	cmp      r1, #0                   ; 02394178 000051e3
	beq      .loc_0239418C            ; 0239417C 0200000a
	rsb      r0, sb, #0x304           ; 02394180 c10f69e2
.loc_02394184:
	bl       Sub_02394304             ; 02394184 5e0000eb
	b        .loc_023942F4            ; 02394188 590000ea
.loc_0239418C:
	cmp      r8, #0                   ; 0239418C 000058e3
	moveq    sb, r5                   ; 02394190 0590a001
	lsl      r0, sb, #0x10            ; 02394194 0908a0e1
	lsr      r8, r0, #0x10            ; 02394198 2088a0e1
	mov      sl, #0                   ; 0239419C 00a0a0e3
	mov      r0, fp                   ; 023941A0 0b00a0e1
	mov      r1, r8                   ; 023941A4 0810a0e1
	mov      r2, sl                   ; 023941A8 0a20a0e1
	mov      r3, r4                   ; 023941AC 0430a0e1
	bl       Sub_02392FC8             ; 023941B0 84fbffeb
	ldrh     r1, [r0, #4]             ; 023941B4 b410d0e1
	cmp      r1, #0                   ; 023941B8 000051e3
	beq      .loc_023941C8            ; 023941BC 0100000a
	mov      r0, r4                   ; 023941C0 0400a0e1
	b        .loc_02394184            ; 023941C4 eeffffea
.loc_023941C8:
	mov      r0, sl                   ; 023941C8 0a00a0e1
	add      r1, sp, #0x38            ; 023941CC 38108de2
	add      sb, r7, #0xe8            ; 023941D0 e89087e2
	mov      r2, #0x80                ; 023941D4 8020a0e3
	strh     r8, [r7, #0xc6]          ; 023941D8 b68cc7e1
	bl       #0x33ae608               ; 023941DC 096940eb
	add      r0, sp, #0x38            ; 023941E0 38008de2
	mov      r1, sb                   ; 023941E4 0910a0e1
	bl       Sub_023915BC             ; 023941E8 f3f4ffeb
	add      r8, sp, #0x18            ; 023941EC 18808de2
	mov      r0, sl                   ; 023941F0 0a00a0e1
	mov      r1, r8                   ; 023941F4 0810a0e1
	mov      r2, #0x20                ; 023941F8 2020a0e3
	bl       #0x33ae608               ; 023941FC 016940eb
	ldr      r3, [sb, #8]             ; 02394200 083099e5
	mov      r2, r8                   ; 02394204 0820a0e1
	strh     r3, [sp, #0x18]          ; 02394208 b831cde1
	mov      r0, fp                   ; 0239420C 0b00a0e1
	ldr      fp, [sb, #8]             ; 02394210 08b099e5
	mov      r8, #2                   ; 02394214 0280a0e3
	lsr      fp, fp, #0x10            ; 02394218 2bb8a0e1
	strh     fp, [sp, #0x1a]          ; 0239421C bab1cde1
	ldrh     fp, [sb, #0xc]           ; 02394220 bcb0d9e1
	mov      r3, #3                   ; 02394224 0330a0e3
	strh     fp, [sp, #0x1c]          ; 02394228 bcb1cde1
	strh     sl, [sp, #0x1e]          ; 0239422C bea1cde1
	str      r8, [sp]                 ; 02394230 00808de5
	ldrh     r8, [sb, #0x32]          ; 02394234 b283d9e1
	mov      r1, #0x20                ; 02394238 2010a0e3
	str      r8, [sp, #4]             ; 0239423C 04808de5
	str      r3, [sp, #8]             ; 02394240 08308de5
	str      r3, [sp, #0xc]           ; 02394244 0c308de5
	ldrh     r3, [sb, #4]             ; 02394248 b430d9e1
	add      r3, r3, #0x10            ; 0239424C 103083e2
	lsl      r3, r3, #0x10            ; 02394250 0338a0e1
	lsr      r3, r3, #0x10            ; 02394254 2338a0e1
	str      r3, [sp, #0x10]          ; 02394258 10308de5
	add      r3, sp, #0x38            ; 0239425C 38308de2
	str      r3, [sp, #0x14]          ; 02394260 14308de5
	ldrh     r3, [sb, #0x18]          ; 02394264 b831d9e1
	bl       Sub_023932BC             ; 02394268 13fcffeb
	ldrh     r1, [r0, #4]             ; 0239426C b410d0e1
	cmp      r1, #0                   ; 02394270 000051e3
	beq      .loc_02394280            ; 02394274 0100000a
	mov      r0, #9                   ; 02394278 0900a0e3
	b        .loc_02394184            ; 0239427C c0ffffea
.loc_02394280:
	ldrh     r0, [sb, #0x14]          ; 02394280 b401d9e1
	cmp      r0, #0                   ; 02394284 000050e3
	ldrh     r0, [sb, #0x34]          ; 02394288 b403d9e1
	movne    sl, #0x2a                ; 0239428C 2aa0a013
	add      r0, r0, sl               ; 02394290 0a0080e0
	lsl      r0, r0, #0x10            ; 02394294 0008a0e1
	lsr      r0, r0, #0x10            ; 02394298 2008a0e1
	bl       Sub_02391A30             ; 0239429C e3f5ffeb
	ldrh     r0, [sb, #0x14]          ; 023942A0 b401d9e1
	mov      r1, #6                   ; 023942A4 0610a0e3
	cmp      r0, #0                   ; 023942A8 000050e3
	ldrh     r0, [sb, #0x36]          ; 023942AC b603d9e1
	moveq    r1, #0                   ; 023942B0 0010a003
	add      r0, r0, r1               ; 023942B4 010080e0
	lsl      r0, r0, #0x10            ; 023942B8 0008a0e1
	lsr      r0, r0, #0x10            ; 023942BC 2008a0e1
	bl       Sub_02391A78             ; 023942C0 ecf5ffeb
	bl       #0x33b7854               ; 023942C4 628d40eb
	mov      r1, #7                   ; 023942C8 0710a0e3
	strh     r1, [r7]                 ; 023942CC b010c7e1
	strh     r6, [r0]                 ; 023942D0 b060c0e1
	strh     r5, [r0, #2]             ; 023942D4 b250c0e1
	strh     r5, [r0, #8]             ; 023942D8 b850c0e1
	ldrh     r1, [r7, #0x30]          ; 023942DC b013d7e1
	strh     r1, [r0, #0x2c]          ; 023942E0 bc12c0e1
	ldrh     r1, [r7, #0x32]          ; 023942E4 b213d7e1
	strh     r1, [r0, #0x2e]          ; 023942E8 be12c0e1
	bl       #0x33b7808               ; 023942EC 458d40eb
	strh     r4, [r7, #0xc2]          ; 023942F0 b24cc7e1
.loc_023942F4:
	add      sp, sp, #0x2b8           ; 023942F4 aedf8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023942F8 f84fbde8
	bx       lr                       ; 023942FC 1eff2fe1
	.word    0x027F87B4          ; 02394300


Sub_02394304::
; Leaf function (calls nothing)
; arm at 0x02394304, 0x3C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02394304 38402de9
	mov      r5, r0                   ; 02394308 0050a0e1
	mov      r4, r1                   ; 0239430C 0140a0e1
	bl       #0x33b7854               ; 02394310 4f8d40eb
	mov      r1, #8                   ; 02394314 0810a0e3
	strh     r1, [r0]                 ; 02394318 b010c0e1
	mov      r1, #1                   ; 0239431C 0110a0e3
	strh     r1, [r0, #2]             ; 02394320 b210c0e1
	mov      r1, #0                   ; 02394324 0010a0e3
	strh     r1, [r0, #8]             ; 02394328 b810c0e1
	strh     r5, [r0, #4]             ; 0239432C b450c0e1
	strh     r4, [r0, #6]             ; 02394330 b640c0e1
	bl       #0x33b7808               ; 02394334 338d40eb
	pop      {r3, r4, r5, lr}         ; 02394338 3840bde8
	bx       lr                       ; 0239433C 1eff2fe1


Sub_02394340::
; Uses multiply instructions
; Contains a loop
; arm at 0x02394340, 0x1B8 bytes
; calls: Sub_023931CC, Sub_023959A4, Sub_02392F7C, Sub_023944F8, Sub_02393A68, Sub_023919FC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02394340 f84f2de9
	sub      sp, sp, #0x208           ; 02394344 82df4de2
	ldr      r0, [pc, #0x1a0]         ; 02394348 a0019fe5
	mov      r7, #3                   ; 0239434C 0370a0e3
	ldr      sl, [r0, #0x550]         ; 02394350 50a590e5
	mov      r5, #1                   ; 02394354 0150a0e3
	ldrh     r0, [sl]                 ; 02394358 b000dae1
	mov      r6, #0                   ; 0239435C 0060a0e3
	cmp      r0, #7                   ; 02394360 070050e3
	beq      .loc_0239437C            ; 02394364 0400000a
	bl       #0x33b7854               ; 02394368 398d40eb
	mov      r1, #9                   ; 0239436C 0910a0e3
	strh     r1, [r0]                 ; 02394370 b010c0e1
	strh     r7, [r0, #2]             ; 02394374 b270c0e1
	b        .loc_023944E0            ; 02394378 580000ea
.loc_0239437C:
	strh     r6, [sl, #0xf6]          ; 0239437C b66fcae1
	mov      r8, r5                   ; 02394380 0580a0e1
.loc_02394384:
	add      r0, sl, #0x100           ; 02394384 010c8ae2
	ldrh     r0, [r0, #0x82]          ; 02394388 b208d0e1
	tst      r0, r5, lsl r8           ; 0239438C 150810e1
	beq      .loc_02394450            ; 02394390 2e00000a
	add      r0, sl, #0x128           ; 02394394 4a0f8ae2
	sub      r1, r8, #1               ; 02394398 011048e2
	mov      r2, #6                   ; 0239439C 0620a0e3
	mla      r0, r1, r2, r0           ; 023943A0 910220e0
	add      r4, sp, #0               ; 023943A4 00408de2
	mov      r1, r4                   ; 023943A8 0410a0e1
	bl       #0x33ae748               ; 023943AC e56840eb
	mov      sb, #0                   ; 023943B0 0090a0e3
	add      fp, sp, #8               ; 023943B4 08b08de2
	b        .loc_023943EC            ; 023943B8 0b0000ea
.loc_023943BC:
	mov      r0, fp                   ; 023943BC 0b00a0e1
	mov      r1, r4                   ; 023943C0 0410a0e1
	mov      r2, r7                   ; 023943C4 0720a0e1
	bl       Sub_023931CC             ; 023943C8 7ffbffeb
	ldrh     r0, [r0, #4]             ; 023943CC b400d0e1
	cmp      r0, #0                   ; 023943D0 000050e3
	beq      .loc_023943F4            ; 023943D4 0600000a
	cmp      r0, #7                   ; 023943D8 070050e3
	beq      .loc_023943E8            ; 023943DC 0100000a
	cmp      r0, #0xc                 ; 023943E0 0c0050e3
	bne      .loc_023943F4            ; 023943E4 0200001a
.loc_023943E8:
	add      sb, sb, #1               ; 023943E8 019089e2
.loc_023943EC:
	cmp      sb, #2                   ; 023943EC 020059e3
	blt      .loc_023943BC            ; 023943F0 f1ffffba
.loc_023943F4:
	bl       #0x33ae3cc               ; 023943F4 f46740eb
	add      r2, sl, #0x100           ; 023943F8 012c8ae2
	ldrh     r3, [r2, #0x82]          ; 023943FC b238d2e1
	tst      r3, r5, lsl r8           ; 02394400 150813e1
	beq      .loc_0239444C            ; 02394404 1000000a
	mvn      r1, r5, lsl r8           ; 02394408 1518e0e1
	lsl      r1, r1, #0x10            ; 0239440C 0118a0e1
	and      r3, r3, r1, lsr #16      ; 02394410 213803e0
	strh     r3, [r2, #0x82]          ; 02394414 b238c2e1
	ldrh     r2, [sl, #0x86]          ; 02394418 b628dae1
	and      r1, r2, r1, lsr #16      ; 0239441C 211802e0
	strh     r1, [sl, #0x86]          ; 02394420 b618cae1
	add      r1, sl, r8, lsl #3       ; 02394424 88118ae0
	str      r6, [r1, #0x738]         ; 02394428 386781e5
	str      r6, [r1, #0x73c]         ; 0239442C 3c6781e5
	bl       #0x33ae3e0               ; 02394430 ea6740eb
	lsl      r0, r8, #0x10            ; 02394434 0808a0e1
	lsr      r1, r0, #0x10            ; 02394438 2018a0e1
	add      r2, sp, #0               ; 0239443C 00208de2
	mov      r0, #1                   ; 02394440 0100a0e3
	bl       Sub_023959A4             ; 02394444 560500eb
	b        .loc_02394450            ; 02394448 000000ea
.loc_0239444C:
	bl       #0x33ae3e0               ; 0239444C e36740eb
.loc_02394450:
	add      r8, r8, #1               ; 02394450 018088e2
	cmp      r8, #0x10                ; 02394454 100058e3
	blt      .loc_02394384            ; 02394458 c9ffffba
	add      r4, sp, #8               ; 0239445C 08408de2
	mov      r1, #1                   ; 02394460 0110a0e3
	mov      r0, r4                   ; 02394464 0400a0e1
	bl       Sub_02392F7C             ; 02394468 c3faffeb
	ldrh     r1, [r0, #4]             ; 0239446C b410d0e1
	cmp      r1, #0                   ; 02394470 000051e3
	beq      .loc_02394484            ; 02394474 0200000a
	mov      r0, #0                   ; 02394478 0000a0e3
.loc_0239447C:
	bl       Sub_023944F8             ; 0239447C 1d0000eb
	b        .loc_023944E4            ; 02394480 170000ea
.loc_02394484:
	strh     r6, [sl, #0xc2]          ; 02394484 b26ccae1
	strh     r7, [sl]                 ; 02394488 b070cae1
	mov      r0, r4                   ; 0239448C 0400a0e1
	bl       Sub_02393A68             ; 02394490 74fdffeb
	ldrh     r1, [r0, #4]             ; 02394494 b410d0e1
	cmp      r1, #0                   ; 02394498 000051e3
	beq      .loc_023944A8            ; 0239449C 0100000a
	ldr      r0, [pc, #0x4c]          ; 023944A0 4c009fe5
	b        .loc_0239447C            ; 023944A4 f4ffffea
.loc_023944A8:
	mov      r0, #2                   ; 023944A8 0200a0e3
	strh     r0, [sl]                 ; 023944AC b000cae1
	str      r6, [sl, #0x198]         ; 023944B0 98618ae5
	add      r0, sl, #0x100           ; 023944B4 010c8ae2
	mov      r1, r6                   ; 023944B8 0610a0e1
	strh     r6, [r0, #0x96]          ; 023944BC b669c0e1
	add      r0, sl, #0x19c           ; 023944C0 670f8ae2
	mov      r2, #0x50                ; 023944C4 5020a0e3
	bl       #0x33ae6b4               ; 023944C8 796840eb
	bl       Sub_023919FC             ; 023944CC 4af5ffeb
	bl       #0x33b7854               ; 023944D0 df8c40eb
	mov      r1, #9                   ; 023944D4 0910a0e3
	strh     r1, [r0]                 ; 023944D8 b010c0e1
	strh     r6, [r0, #2]             ; 023944DC b260c0e1
.loc_023944E0:
	bl       #0x33b7808               ; 023944E0 c88c40eb
.loc_023944E4:
	add      sp, sp, #0x208           ; 023944E4 82df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023944E8 f84fbde8
	bx       lr                       ; 023944EC 1eff2fe1
	.word    0x027F87B4          ; 023944F0
	.word    0x00000302          ; 023944F4


Sub_023944F8::
; Leaf function (calls nothing)
; arm at 0x023944F8, 0x34 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023944F8 38402de9
	mov      r5, r0                   ; 023944FC 0050a0e1
	mov      r4, r1                   ; 02394500 0140a0e1
	bl       #0x33b7854               ; 02394504 d28c40eb
	mov      r1, #9                   ; 02394508 0910a0e3
	strh     r1, [r0]                 ; 0239450C b010c0e1
	mov      r1, #1                   ; 02394510 0110a0e3
	strh     r1, [r0, #2]             ; 02394514 b210c0e1
	strh     r5, [r0, #4]             ; 02394518 b450c0e1
	strh     r4, [r0, #6]             ; 0239451C b640c0e1
	bl       #0x33b7808               ; 02394520 b88c40eb
	pop      {r3, r4, r5, lr}         ; 02394524 3840bde8
	bx       lr                       ; 02394528 1eff2fe1


Sub_0239452C::
; Contains a loop
; arm at 0x0239452C, 0x2F4 bytes
; calls: Sub_02393AF4, Sub_02394D2C, Sub_02391680, Sub_02393A80, Sub_02392FC8, Sub_02393020, Sub_02394820, Sub_0239187C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0239452C f84f2de9
	sub      sp, sp, #0x248           ; 02394530 92df4de2
	ldr      r1, [pc, #0x2dc]         ; 02394534 dc129fe5
	mov      r4, #0                   ; 02394538 0040a0e3
	ldr      sl, [r1, #0x550]         ; 0239453C 50a591e5
	mov      r5, #6                   ; 02394540 0650a0e3
	ldrh     r1, [sl]                 ; 02394544 b010dae1
	mov      r6, #4                   ; 02394548 0460a0e3
	cmp      r1, #2                   ; 0239454C 020051e3
	cmpne    r1, #3                   ; 02394550 03005113
	mov      r7, #0xa                 ; 02394554 0a70a0e3
	cmpne    r1, #5                   ; 02394558 05005113
	beq      .loc_02394574            ; 0239455C 0400000a
	bl       #0x33b7854               ; 02394560 bb8c40eb
	strh     r7, [r0]                 ; 02394564 b070c0e1
	mov      r1, #3                   ; 02394568 0310a0e3
	strh     r1, [r0, #2]             ; 0239456C b210c0e1
	b        .loc_023945E8            ; 02394570 1c0000ea
.loc_02394574:
	ldr      r1, [r0, #4]             ; 02394574 041090e5
	add      r2, sl, #0x100           ; 02394578 012c8ae2
	str      r1, [sl, #0x184]         ; 0239457C 84118ae5
	ldrh     r8, [r0, #2]             ; 02394580 b280d0e1
	add      r1, sp, #0x10            ; 02394584 10108de2
	strh     r8, [r2, #0x90]          ; 02394588 b089c2e1
	ldrh     sb, [r0, #8]             ; 0239458C b890d0e1
	add      r0, r0, #0xa             ; 02394590 0a0080e2
	mov      r2, #6                   ; 02394594 0620a0e3
	bl       #0x33ae748               ; 02394598 6a6840eb
	ldrh     r1, [sp, #0x10]          ; 0239459C b011dde1
	ldr      r0, [pc, #0x274]         ; 023945A0 74029fe5
	cmp      r1, r0                   ; 023945A4 000051e1
	beq      .loc_023945BC            ; 023945A8 0300000a
	tst      r1, #1                   ; 023945AC 010011e3
	subne    r0, r0, #1               ; 023945B0 01004012
	andne    r0, r1, r0               ; 023945B4 00000110
	strhne   r0, [sp, #0x10]          ; 023945B8 b001cd11
.loc_023945BC:
	cmp      r8, #0                   ; 023945BC 000058e3
	bne      .loc_023945C8            ; 023945C0 0000001a
	b        .loc_023945DC            ; 023945C4 040000ea
.loc_023945C8:
	add      r0, sl, #0x100           ; 023945C8 010c8ae2
	ldrh     r0, [r0, #0xf4]          ; 023945CC b40fd0e1
	mov      fp, #1                   ; 023945D0 01b0a0e3
	tst      r0, fp, lsl r8           ; 023945D4 1b0810e1
	bne      .loc_023945F0            ; 023945D8 0400001a
.loc_023945DC:
	bl       #0x33b7854               ; 023945DC 9c8c40eb
	strh     r7, [r0]                 ; 023945E0 b070c0e1
	strh     r5, [r0, #2]             ; 023945E4 b250c0e1
.loc_023945E8:
	strh     r6, [r0, #8]             ; 023945E8 b860c0e1
	b        .loc_02394808            ; 023945EC 850000ea
.loc_023945F0:
	mov      r0, #2                   ; 023945F0 0200a0e3
	strh     r0, [sl, #0xe6]          ; 023945F4 b60ecae1
	add      r0, sp, #0x48            ; 023945F8 48008de2
	bl       Sub_02393AF4             ; 023945FC 3cfdffeb
	ldrh     r1, [r0, #4]             ; 02394600 b410d0e1
	cmp      r1, #0                   ; 02394604 000051e3
	beq      .loc_0239461C            ; 02394608 0300000a
	mov      r0, #0x308               ; 0239460C c20fa0e3
.loc_02394610:
	mov      r2, #0                   ; 02394610 0020a0e3
.loc_02394614:
	bl       Sub_02394D2C             ; 02394614 c40100eb
	b        .loc_0239480C            ; 02394618 7b0000ea
.loc_0239461C:
	ldrh     r0, [r0, #6]             ; 0239461C b600d0e1
	cmp      r0, #0x10                ; 02394620 100050e3
	bne      .loc_02394690            ; 02394624 1900001a
	add      r1, sp, #0x48            ; 02394628 48108de2
	mov      r0, #0xa                 ; 0239462C 0a00a0e3
	bl       Sub_02391680             ; 02394630 12f4ffeb
	cmp      r0, #0                   ; 02394634 000050e3
	beq      .loc_0239480C            ; 02394638 7300000a
	add      r0, sp, #0x48            ; 0239463C 48008de2
	bl       Sub_02393A80             ; 02394640 0efdffeb
	ldrh     r1, [r0, #4]             ; 02394644 b410d0e1
	cmp      r1, #0                   ; 02394648 000051e3
	beq      .loc_02394658            ; 0239464C 0100000a
	rsb      r0, fp, #0x304           ; 02394650 c10f6be2
	b        .loc_02394610            ; 02394654 edffffea
.loc_02394658:
	mov      r0, #3                   ; 02394658 0300a0e3
	strh     r0, [sl]                 ; 0239465C b000cae1
	add      r0, sp, #0x48            ; 02394660 48008de2
	mov      r1, fp                   ; 02394664 0b10a0e1
	mov      r2, r4                   ; 02394668 0420a0e1
	mov      r3, fp                   ; 0239466C 0b30a0e1
	bl       Sub_02392FC8             ; 02394670 54faffeb
	ldrh     r1, [r0, #4]             ; 02394674 b410d0e1
	cmp      r1, #0                   ; 02394678 000051e3
	beq      .loc_0239468C            ; 0239467C 0200000a
	mov      r0, fp                   ; 02394680 0b00a0e1
	mov      r2, r4                   ; 02394684 0420a0e1
	b        .loc_02394614            ; 02394688 e1ffffea
.loc_0239468C:
	strh     fp, [sl, #0xc6]          ; 0239468C b6bccae1
.loc_02394690:
	ldr      r0, [pc, #0x184]         ; 02394690 84019fe5
	mov      fp, #5                   ; 02394694 05b0a0e3
	add      r5, sp, #0x26            ; 02394698 26508de2
	strh     fp, [sl]                 ; 0239469C b0b0cae1
	mov      r1, r5                   ; 023946A0 0510a0e1
	mov      r2, #0x20                ; 023946A4 2020a0e3
	bl       #0x33ae608               ; 023946A8 d66740eb
	strb     r8, [sp, #0x16]          ; 023946AC 1680cde5
	add      r0, sp, #0x17            ; 023946B0 17008de2
	mov      r1, r4                   ; 023946B4 0410a0e1
	mov      r2, #0xf                 ; 023946B8 0f20a0e3
	bl       #0x33ae6b4               ; 023946BC fc6740eb
	str      r5, [sp]                 ; 023946C0 00508de5
	mov      r1, #1                   ; 023946C4 0110a0e3
	str      r1, [sp, #4]             ; 023946C8 04108de5
	add      r2, sp, #0x16            ; 023946CC 16208de2
	str      r2, [sp, #8]             ; 023946D0 08208de5
	mov      r1, #0x20                ; 023946D4 2010a0e3
	add      r0, sp, #0x48            ; 023946D8 48008de2
	add      r1, r1, #0xfe            ; 023946DC fe1081e2
	str      sb, [sp, #0xc]           ; 023946E0 0c908de5
	add      r2, sp, #0x10            ; 023946E4 10208de2
	mov      r3, r4                   ; 023946E8 0430a0e1
	bl       Sub_02393020             ; 023946EC 4bfaffeb
	mov      r5, r0                   ; 023946F0 0050a0e1
	ldrh     r1, [r5, #4]             ; 023946F4 b410d5e1
	cmp      r1, #0                   ; 023946F8 000051e3
	beq      .loc_0239470C            ; 023946FC 0200000a
	mov      r2, r4                   ; 02394700 0420a0e1
	mov      r0, #2                   ; 02394704 0200a0e3
	b        .loc_02394614            ; 02394708 c1ffffea
.loc_0239470C:
	bl       #0x33b7854               ; 0239470C 508c40eb
	ldrh     r1, [r5, #8]             ; 02394710 b810d5e1
	mov      sb, r0                   ; 02394714 0090a0e1
	cmp      r1, #0                   ; 02394718 000051e3
	strheq   r7, [sb]                 ; 0239471C b070c901
	strheq   r4, [sb, #2]             ; 02394720 b240c901
	strheq   r6, [sb, #8]             ; 02394724 b860c901
	strheq   r8, [sb, #0x10]          ; 02394728 b081c901
	strheq   r4, [sb, #0x12]          ; 0239472C b241c901
	beq      .loc_02394804            ; 02394730 3300000a
	ldr      r1, [sl, #0x184]         ; 02394734 84119ae5
	mov      r0, r4                   ; 02394738 0400a0e1
	mov      r2, #0x80                ; 0239473C 8020a0e3
	add      r1, r1, #0x40            ; 02394740 401081e2
	bl       #0x33ae608               ; 02394744 af6740eb
	ldrh     r0, [r5, #0xa]           ; 02394748 ba00d5e1
	ldr      r1, [sl, #0x184]         ; 0239474C 84119ae5
	lsl      r2, r0, #1               ; 02394750 8020a0e1
	add      r0, r5, #0xa             ; 02394754 0a0085e2
	bl       #0x33ae748               ; 02394758 fa6740eb
	strh     r7, [sb]                 ; 0239475C b070c9e1
	strh     r4, [sb, #2]             ; 02394760 b240c9e1
	strh     fp, [sb, #8]             ; 02394764 b8b0c9e1
	ldrh     r0, [r5, #0x40]          ; 02394768 b004d5e1
	strh     r0, [sb, #0x10]          ; 0239476C b001c9e1
	ldrh     r0, [r5, #0xc]           ; 02394770 bc00d5e1
	and      r0, r0, #0xff            ; 02394774 ff0000e2
	bl       Sub_02394820             ; 02394778 280000eb
	mov      sl, r0                   ; 0239477C 00a0a0e1
	bl       Sub_0239187C             ; 02394780 3df4ffeb
	strh     r0, [sb, #0x12]          ; 02394784 b201c9e1
	mov      r0, sl                   ; 02394788 0a00a0e1
	bl       Sub_02394834             ; 0239478C 280000eb
	ldrh     r1, [r5, #0x14]          ; 02394790 b411d5e1
	add      r0, r5, #0xe             ; 02394794 0e0085e2
	strh     r1, [sb, #0x14]          ; 02394798 b411c9e1
	add      r1, sb, #0xa             ; 0239479C 0a1089e2
	mov      r2, #6                   ; 023947A0 0620a0e3
	bl       #0x33ae748               ; 023947A4 e76740eb
	mov      r2, #0x20                ; 023947A8 2020a0e3
	add      r0, r5, #0x16            ; 023947AC 160085e2
	add      r1, sb, #0x16            ; 023947B0 161089e2
	bl       #0x33ae620               ; 023947B4 996740eb
	ldrh     r0, [r5, #0x46]          ; 023947B8 b604d5e1
	strh     r0, [sb, #0x36]          ; 023947BC b603c9e1
	cmp      r0, #0x80                ; 023947C0 800050e3
	strhhi   r7, [sb]                 ; 023947C4 b070c981
	strhhi   r4, [sb, #2]             ; 023947C8 b240c981
	strhhi   r6, [sb, #8]             ; 023947CC b860c981
	strhhi   r8, [sb, #0x10]          ; 023947D0 b081c981
	strhhi   r4, [sb, #0x12]          ; 023947D4 b241c981
	bhi      .loc_02394804            ; 023947D8 0900008a
	mov      r0, r4                   ; 023947DC 0400a0e1
	mov      r2, #0x80                ; 023947E0 8020a0e3
	add      r1, sb, #0x38            ; 023947E4 381089e2
	bl       #0x33ae608               ; 023947E8 866740eb
	ldrh     r1, [sb, #0x36]          ; 023947EC b613d9e1
	add      r0, r5, #0x4a            ; 023947F0 4a0085e2
	add      r2, r1, #1               ; 023947F4 012081e2
	add      r1, sb, #0x38            ; 023947F8 381089e2
	bic      r2, r2, #1               ; 023947FC 0120c2e3
	bl       #0x33ae620               ; 02394800 866740eb
.loc_02394804:
	mov      r0, sb                   ; 02394804 0900a0e1
.loc_02394808:
	bl       #0x33b7808               ; 02394808 fe8b40eb
.loc_0239480C:
	add      sp, sp, #0x248           ; 0239480C 92df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02394810 f84fbde8
	bx       lr                       ; 02394814 1eff2fe1
	.word    0x027F87B4          ; 02394818
	.word    0x0000FFFF          ; 0239481C


Sub_02394820::
; Leaf function (calls nothing)
; arm at 0x02394820, 0x14 bytes
; called from 2 known site(s)
	.arm
	tst      r0, #2                   ; 02394820 020010e3
	asr      r0, r0, #2               ; 02394824 4001a0e1
	addeq    r0, r0, #0x19            ; 02394828 19008002
	and      r0, r0, #0xff            ; 0239482C ff0000e2
	bx       lr                       ; 02394830 1eff2fe1


Sub_02394834::
; Leaf function (calls nothing)
; arm at 0x02394834, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 02394834 10209fe5
	ldrh     r1, [r2]                 ; 02394838 b010d2e1
	eor      r0, r0, r1, lsl #1       ; 0239483C 810020e0
	eor      r0, r0, r0, lsr #16      ; 02394840 200820e0
	strh     r0, [r2]                 ; 02394844 b000c2e1
	bx       lr                       ; 02394848 1eff2fe1
	.word    0x02FFFF98          ; 0239484C


Sub_02394850::
; Contains a loop
; arm at 0x02394850, 0x4DC bytes
; calls: Sub_02393AF4, Sub_02394D2C, Sub_02391680, Sub_02393A80, Sub_02392FC8, Sub_02393768, Sub_023936F4, Sub_02393020 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02394850 f84f2de9
	sub      sp, sp, #0xc8            ; 02394854 c8d04de2
	sub      sp, sp, #0x400           ; 02394858 01db4de2
	ldr      r1, [pc, #0x4b4]         ; 0239485C b4149fe5
	mov      sb, r0                   ; 02394860 0090a0e1
	ldr      r7, [r1, #0x550]         ; 02394864 507591e5
	ldrh     r1, [r7]                 ; 02394868 b010d7e1
	cmp      r1, #2                   ; 0239486C 020051e3
	cmpne    r1, #3                   ; 02394870 03005113
	cmpne    r1, #5                   ; 02394874 05005113
	beq      .loc_02394890            ; 02394878 0400000a
	bl       #0x33b7854               ; 0239487C f48b40eb
	mov      r1, #0x26                ; 02394880 2610a0e3
	strh     r1, [r0]                 ; 02394884 b010c0e1
	mov      r1, #3                   ; 02394888 0310a0e3
	b        .loc_02394984            ; 0239488C 3c0000ea
.loc_02394890:
	ldr      r0, [sb, #4]             ; 02394890 040099e5
	add      r1, sp, #0x18            ; 02394894 18108de2
	str      r0, [r7, #0x184]         ; 02394898 840187e5
	ldrh     sl, [sb, #2]             ; 0239489C b2a0d9e1
	add      r0, r7, #0x100           ; 023948A0 010c87e2
	strh     sl, [r0, #0x90]          ; 023948A4 b0a9c0e1
	ldrh     r3, [sb, #0xa]           ; 023948A8 ba30d9e1
	add      r0, sb, #0xc             ; 023948AC 0c0089e2
	str      r3, [sp, #0x10]          ; 023948B0 10308de5
	mov      r2, #6                   ; 023948B4 0620a0e3
	bl       #0x33ae748               ; 023948B8 a26740eb
	ldrh     r5, [sb, #0x12]          ; 023948BC b251d9e1
	ldrh     fp, [sb, #0x36]          ; 023948C0 b6b3d9e1
	cmp      r5, #2                   ; 023948C4 020055e3
	beq      .loc_023948D8            ; 023948C8 0200000a
	cmp      r5, #3                   ; 023948CC 030055e3
	beq      .loc_023948E4            ; 023948D0 0300000a
	b        .loc_023948F0            ; 023948D4 050000ea
.loc_023948D8:
	mov      r6, #1                   ; 023948D8 0160a0e3
	mov      r5, #0                   ; 023948DC 0050a0e3
	b        .loc_023948F4            ; 023948E0 030000ea
.loc_023948E4:
	mov      r6, #1                   ; 023948E4 0160a0e3
	mov      r5, r6                   ; 023948E8 0650a0e1
	b        .loc_023948F4            ; 023948EC 000000ea
.loc_023948F0:
	mov      r6, #0                   ; 023948F0 0060a0e3
.loc_023948F4:
	add      r1, sp, #0x4e            ; 023948F4 4e108de2
	add      r0, sb, #0x16            ; 023948F8 160089e2
	mov      r2, #0x20                ; 023948FC 2020a0e3
	ldrh     r4, [sb, #0x14]          ; 02394900 b441d9e1
	bl       #0x33ae748               ; 02394904 8f6740eb
	ldrh     r1, [sp, #0x18]          ; 02394908 b811dde1
	ldr      r0, [pc, #0x408]         ; 0239490C 08049fe5
	ldrh     r8, [sb, #8]             ; 02394910 b880d9e1
	cmp      r1, r0                   ; 02394914 000051e1
	beq      .loc_0239492C            ; 02394918 0300000a
	tst      r1, #1                   ; 0239491C 010011e3
	subne    r0, r0, #1               ; 02394920 01004012
	andne    r0, r1, r0               ; 02394924 00000110
	strhne   r0, [sp, #0x18]          ; 02394928 b801cd11
.loc_0239492C:
	add      r1, r7, #0x100           ; 0239492C 011c87e2
	ldrh     r1, [r1, #0xf4]          ; 02394930 b41fd1e1
	lsl      r0, sl, #0x11            ; 02394934 8a08a0e1
	ands     sl, r1, r0, lsr #16      ; 02394938 20a811e0
	beq      .loc_02394974            ; 0239493C 0c00000a
	ldr      r0, [r7, #0xc8]          ; 02394940 c80097e5
	tst      r0, #1                   ; 02394944 010010e3
	beq      .loc_02394954            ; 02394948 0100000a
	cmp      r5, #1                   ; 0239494C 010055e3
	bne      .loc_02394974            ; 02394950 0700001a
.loc_02394954:
	ldr      r0, [sb, #4]             ; 02394954 040099e5
	cmp      r0, #0                   ; 02394958 000050e3
	beq      .loc_02394974            ; 0239495C 0400000a
	tst      r0, #3                   ; 02394960 030010e3
	bne      .loc_02394974            ; 02394964 0200001a
	ldrh     r0, [sb, #8]             ; 02394968 b800d9e1
	cmp      r0, #0x40                ; 0239496C 400050e3
	bhs      .loc_02394994            ; 02394970 0700002a
.loc_02394974:
	bl       #0x33b7854               ; 02394974 b68b40eb
	mov      r1, #0x26                ; 02394978 2610a0e3
	strh     r1, [r0]                 ; 0239497C b010c0e1
	mov      r1, #6                   ; 02394980 0610a0e3
.loc_02394984:
	strh     r1, [r0, #2]             ; 02394984 b210c0e1
	mov      r1, #4                   ; 02394988 0410a0e3
	strh     r1, [r0, #8]             ; 0239498C b810c0e1
	b        .loc_02394D04            ; 02394990 db0000ea
.loc_02394994:
	mov      r0, #2                   ; 02394994 0200a0e3
	strh     r0, [r7, #0xe6]          ; 02394998 b60ec7e1
	add      r0, sp, #0x70            ; 0239499C 70008de2
	bl       Sub_02393AF4             ; 023949A0 53fcffeb
	ldrh     r1, [r0, #4]             ; 023949A4 b410d0e1
	cmp      r1, #0                   ; 023949A8 000051e3
	beq      .loc_023949C0            ; 023949AC 0300000a
	mov      r0, #0x308               ; 023949B0 c20fa0e3
.loc_023949B4:
	mov      r2, #1                   ; 023949B4 0120a0e3
.loc_023949B8:
	bl       Sub_02394D2C             ; 023949B8 db0000eb
	b        .loc_02394D08            ; 023949BC d10000ea
.loc_023949C0:
	ldrh     r0, [r0, #6]             ; 023949C0 b600d0e1
	cmp      r0, #0x10                ; 023949C4 100050e3
	bne      .loc_02394A34            ; 023949C8 1900001a
	mov      r0, #0x26                ; 023949CC 2600a0e3
	add      r1, sp, #0x70            ; 023949D0 70108de2
	bl       Sub_02391680             ; 023949D4 29f3ffeb
	cmp      r0, #0                   ; 023949D8 000050e3
	beq      .loc_02394D08            ; 023949DC c900000a
	add      r0, sp, #0x70            ; 023949E0 70008de2
	bl       Sub_02393A80             ; 023949E4 25fcffeb
	ldrh     r1, [r0, #4]             ; 023949E8 b410d0e1
	cmp      r1, #0                   ; 023949EC 000051e3
	beq      .loc_023949FC            ; 023949F0 0100000a
	ldr      r0, [pc, #0x324]         ; 023949F4 24039fe5
	b        .loc_023949B4            ; 023949F8 edffffea
.loc_023949FC:
	mov      r0, #3                   ; 023949FC 0300a0e3
	strh     r0, [r7]                 ; 02394A00 b000c7e1
	mov      r1, #1                   ; 02394A04 0110a0e3
	add      r0, sp, #0x70            ; 02394A08 70008de2
	mov      r2, #0                   ; 02394A0C 0020a0e3
	mov      r3, r1                   ; 02394A10 0130a0e1
	bl       Sub_02392FC8             ; 02394A14 6bf9ffeb
	ldrh     r1, [r0, #4]             ; 02394A18 b410d0e1
	mov      r0, #1                   ; 02394A1C 0100a0e3
	cmp      r1, #0                   ; 02394A20 000051e3
	beq      .loc_02394A30            ; 02394A24 0100000a
	mov      r2, r0                   ; 02394A28 0020a0e1
	b        .loc_023949B8            ; 02394A2C e1ffffea
.loc_02394A30:
	strh     r0, [r7, #0xc6]          ; 02394A30 b60cc7e1
.loc_02394A34:
	add      r0, r7, #0x100           ; 02394A34 010c87e2
	ldrh     r0, [r0, #0xee]          ; 02394A38 be0ed0e1
	cmp      r5, #0                   ; 02394A3C 000055e3
	bne      .loc_02394A74            ; 02394A40 0b00001a
	cmp      r0, #1                   ; 02394A44 010050e3
	bne      .loc_02394AA8            ; 02394A48 1600001a
	add      r0, sp, #0x70            ; 02394A4C 70008de2
	mov      r1, #0                   ; 02394A50 0010a0e3
	bl       Sub_02393768             ; 02394A54 43fbffeb
	ldrh     r1, [r0, #4]             ; 02394A58 b410d0e1
	cmp      r1, #0                   ; 02394A5C 000051e3
	beq      .loc_02394A68            ; 02394A60 0000000a
	b        .loc_02394A94            ; 02394A64 0a0000ea
.loc_02394A68:
	add      r1, r7, #0x100           ; 02394A68 011c87e2
	mov      r0, #0                   ; 02394A6C 0000a0e3
	b        .loc_02394AA4            ; 02394A70 0b0000ea
.loc_02394A74:
	cmp      r0, #0                   ; 02394A74 000050e3
	bne      .loc_02394AA8            ; 02394A78 0a00001a
	add      r0, sp, #0x70            ; 02394A7C 70008de2
	mov      r1, #1                   ; 02394A80 0110a0e3
	bl       Sub_02393768             ; 02394A84 37fbffeb
	ldrh     r1, [r0, #4]             ; 02394A88 b410d0e1
	cmp      r1, #0                   ; 02394A8C 000051e3
	beq      .loc_02394A9C            ; 02394A90 0100000a
.loc_02394A94:
	ldr      r0, [pc, #0x288]         ; 02394A94 88029fe5
	b        .loc_023949B4            ; 02394A98 c5ffffea
.loc_02394A9C:
	add      r1, r7, #0x100           ; 02394A9C 011c87e2
	mov      r0, #1                   ; 02394AA0 0100a0e3
.loc_02394AA4:
	strh     r0, [r1, #0xee]          ; 02394AA4 be0ec1e1
.loc_02394AA8:
	cmp      r6, #1                   ; 02394AA8 010056e3
	bne      .loc_02394AFC            ; 02394AAC 1200001a
	add      r6, sp, #0x2e            ; 02394AB0 2e608de2
	mov      r1, #0xff                ; 02394AB4 ff10a0e3
	mov      r0, r6                   ; 02394AB8 0600a0e1
	mov      r2, #0x20                ; 02394ABC 2020a0e3
	bl       #0x33ae6b4               ; 02394AC0 fb6640eb
	cmp      fp, #0x20                ; 02394AC4 20005be3
	bhi      .loc_02394ADC            ; 02394AC8 0300008a
	mov      r0, r6                   ; 02394ACC 0600a0e1
	mov      r2, fp                   ; 02394AD0 0b20a0e1
	mov      r1, #0                   ; 02394AD4 0010a0e3
	bl       #0x33ae6b4               ; 02394AD8 f56640eb
.loc_02394ADC:
	add      r1, sp, #0x2e            ; 02394ADC 2e108de2
	add      r0, sp, #0x70            ; 02394AE0 70008de2
	bl       Sub_023936F4             ; 02394AE4 02fbffeb
	ldrh     r1, [r0, #4]             ; 02394AE8 b410d0e1
	cmp      r1, #0                   ; 02394AEC 000051e3
	beq      .loc_02394AFC            ; 02394AF0 0100000a
	ldr      r0, [pc, #0x22c]         ; 02394AF4 2c029fe5
	b        .loc_023949B4            ; 02394AF8 adffffea
.loc_02394AFC:
	mov      sb, #0                   ; 02394AFC 0090a0e3
	mov      r0, #5                   ; 02394B00 0500a0e3
	add      r6, sp, #0x1e            ; 02394B04 1e608de2
	strh     r0, [r7]                 ; 02394B08 b000c7e1
	mov      r0, r6                   ; 02394B0C 0600a0e1
	mov      r1, sb                   ; 02394B10 0910a0e1
	mov      r2, #0x10                ; 02394B14 1020a0e3
	bl       #0x33ae6b4               ; 02394B18 e56640eb
	mov      r1, #1                   ; 02394B1C 0110a0e3
.loc_02394B20:
	mov      r0, #1                   ; 02394B20 0100a0e3
	tst      sl, r0, lsl r1           ; 02394B24 10011ae1
	addne    r0, sb, #1               ; 02394B28 01008912
	lslne    r0, r0, #0x10            ; 02394B2C 0008a011
	strbne   r1, [r6, sb]             ; 02394B30 0910c617
	lsrne    sb, r0, #0x10            ; 02394B34 2098a011
	add      r0, r1, #1               ; 02394B38 010081e2
	lsl      r0, r0, #0x10            ; 02394B3C 0008a0e1
	lsr      r1, r0, #0x10            ; 02394B40 2018a0e1
	cmp      r1, #0xf                 ; 02394B44 0f0051e3
	blo      .loc_02394B20            ; 02394B48 f4ffff3a
	sub      r0, r8, #0x40            ; 02394B4C 400048e2
	mov      r1, #0x42                ; 02394B50 4210a0e3
	bl       #0x33ab638               ; 02394B54 b75a40eb
	add      r1, sp, #0x4e            ; 02394B58 4e108de2
	stm      sp, {r1, r5}             ; 02394B5C 22008de8
	mov      r1, r0                   ; 02394B60 0010a0e1
	add      r3, sp, #0x1e            ; 02394B64 1e308de2
	str      r3, [sp, #8]             ; 02394B68 08308de5
	ldr      r3, [sp, #0x10]          ; 02394B6C 10309de5
	sub      r1, r8, r1, lsl #1       ; 02394B70 811048e0
	str      r3, [sp, #0xc]           ; 02394B74 0c308de5
	add      r0, sp, #0x70            ; 02394B78 70008de2
	add      r1, r1, #0x5e            ; 02394B7C 5e1081e2
	add      r2, sp, #0x18            ; 02394B80 18208de2
	mov      r3, r4                   ; 02394B84 0430a0e1
	bl       Sub_02393020             ; 02394B88 24f9ffeb
	mov      r5, r0                   ; 02394B8C 0050a0e1
	ldrh     r1, [r5, #4]             ; 02394B90 b410d5e1
	cmp      r1, #0                   ; 02394B94 000051e3
	beq      .loc_02394BA4            ; 02394B98 0100000a
	mov      r0, #2                   ; 02394B9C 0200a0e3
	b        .loc_023949B4            ; 02394BA0 83ffffea
.loc_02394BA4:
	bl       #0x33b7854               ; 02394BA4 2a8b40eb
	ldrh     r1, [r5, #8]             ; 02394BA8 b810d5e1
	mov      r6, r0                   ; 02394BAC 0060a0e1
	cmp      r1, #0                   ; 02394BB0 000051e3
	bne      .loc_02394BE0            ; 02394BB4 0900001a
	mov      r0, #0x26                ; 02394BB8 2600a0e3
	strh     r0, [r6]                 ; 02394BBC b000c6e1
	mov      r0, #0                   ; 02394BC0 0000a0e3
	strh     r0, [r6, #2]             ; 02394BC4 b200c6e1
	mov      r0, #4                   ; 02394BC8 0400a0e3
	strh     r0, [r6, #8]             ; 02394BCC b800c6e1
	mov      r0, #0                   ; 02394BD0 0000a0e3
	strh     r0, [r6, #0xe]           ; 02394BD4 be00c6e1
	asr      r0, sl, #1               ; 02394BD8 ca00a0e1
	b        .loc_02394CFC            ; 02394BDC 460000ea
.loc_02394BE0:
	ldr      sb, [r7, #0x184]         ; 02394BE0 849197e5
	mov      r7, #0                   ; 02394BE4 0070a0e3
	mov      r2, r8                   ; 02394BE8 0820a0e1
	mov      r0, r7                   ; 02394BEC 0700a0e1
	mov      r1, sb                   ; 02394BF0 0910a0e1
	add      r8, r5, #0xa             ; 02394BF4 0a8085e2
	bl       #0x33ae608               ; 02394BF8 826640eb
	b        .loc_02394CCC            ; 02394BFC 320000ea
.loc_02394C00:
	ldrh     r1, [r8]                 ; 02394C00 b010d8e1
	mov      r0, r8                   ; 02394C04 0800a0e1
	lsl      r1, r1, #0x11            ; 02394C08 8118a0e1
	lsr      fp, r1, #0x10            ; 02394C0C 21b8a0e1
	mov      r1, sb                   ; 02394C10 0910a0e1
	mov      r2, fp                   ; 02394C14 0b20a0e1
	bl       #0x33ae748               ; 02394C18 ca6640eb
	cmp      r4, #0                   ; 02394C1C 000054e3
	beq      .loc_02394C88            ; 02394C20 1800000a
	ldrh     r2, [sb, #0xa]           ; 02394C24 ba20d9e1
	cmp      r2, #0                   ; 02394C28 000052e3
	moveq    r0, #0                   ; 02394C2C 0000a003
	beq      .loc_02394C6C            ; 02394C30 0d00000a
	cmp      r2, #0x20                ; 02394C34 200052e3
	movhi    r0, #0                   ; 02394C38 0000a083
	bhi      .loc_02394C6C            ; 02394C3C 0a00008a
	mov      r1, #0                   ; 02394C40 0010a0e3
	b        .loc_02394C60            ; 02394C44 050000ea
.loc_02394C48:
	add      r0, sb, r1               ; 02394C48 010089e0
	ldrb     r0, [r0, #0xc]           ; 02394C4C 0c00d0e5
	cmp      r0, #0                   ; 02394C50 000050e3
	movne    r0, #1                   ; 02394C54 0100a013
	bne      .loc_02394C6C            ; 02394C58 0300001a
	add      r1, r1, #1               ; 02394C5C 011081e2
.loc_02394C60:
	cmp      r1, r2                   ; 02394C60 020051e1
	blt      .loc_02394C48            ; 02394C64 f7ffffba
	mov      r0, #0                   ; 02394C68 0000a0e3
.loc_02394C6C:
	cmp      r0, #0                   ; 02394C6C 000050e3
	bne      .loc_02394C88            ; 02394C70 0400001a
	add      r0, sp, #0x4e            ; 02394C74 4e008de2
	add      r1, sb, #0xc             ; 02394C78 0c1089e2
	mov      r2, #0x20                ; 02394C7C 2020a0e3
	strh     r4, [sb, #0xa]           ; 02394C80 ba40c9e1
	bl       #0x33ae748               ; 02394C84 af6640eb
.loc_02394C88:
	add      r0, r6, r7, lsl #2       ; 02394C88 070186e0
	str      sb, [r0, #0x10]          ; 02394C8C 109080e5
	ldrh     r0, [r8, #2]             ; 02394C90 b200d8e1
	and      r0, r0, #0xff            ; 02394C94 ff0000e2
	bl       Sub_02394820             ; 02394C98 e0feffeb
	str      r0, [sp, #0x14]          ; 02394C9C 14008de5
	bl       Sub_0239187C             ; 02394CA0 f5f2ffeb
	add      r1, r6, r7, lsl #1       ; 02394CA4 871086e0
	strh     r0, [r1, #0x50]          ; 02394CA8 b005c1e1
	ldr      r0, [sp, #0x14]          ; 02394CAC 14009de5
	bl       Sub_02394834             ; 02394CB0 dffeffeb
	add      sb, sb, fp               ; 02394CB4 0b9089e0
	tst      sb, #2                   ; 02394CB8 020019e3
	addne    r0, sb, #2               ; 02394CBC 02008912
	add      r8, r8, fp               ; 02394CC0 0b8088e0
	bicne    sb, r0, #3               ; 02394CC4 0390c013
	add      r7, r7, #1               ; 02394CC8 017087e2
.loc_02394CCC:
	ldrh     r0, [r5, #8]             ; 02394CCC b800d5e1
	cmp      r7, r0                   ; 02394CD0 000057e1
	blt      .loc_02394C00            ; 02394CD4 c9ffffba
	mov      r0, #0x26                ; 02394CD8 2600a0e3
	strh     r0, [r6]                 ; 02394CDC b000c6e1
	mov      r0, #0                   ; 02394CE0 0000a0e3
	strh     r0, [r6, #2]             ; 02394CE4 b200c6e1
	mov      r0, #5                   ; 02394CE8 0500a0e3
	strh     r0, [r6, #8]             ; 02394CEC b800c6e1
	ldrh     r1, [r5, #8]             ; 02394CF0 b810d5e1
	asr      r0, sl, #1               ; 02394CF4 ca00a0e1
	strh     r1, [r6, #0xe]           ; 02394CF8 be10c6e1
.loc_02394CFC:
	strh     r0, [r6, #0xa]           ; 02394CFC ba00c6e1
	mov      r0, r6                   ; 02394D00 0600a0e1
.loc_02394D04:
	bl       #0x33b7808               ; 02394D04 bf8a40eb
.loc_02394D08:
	add      sp, sp, #0xc8            ; 02394D08 c8d08de2
	add      sp, sp, #0x400           ; 02394D0C 01db8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02394D10 f84fbde8
	bx       lr                       ; 02394D14 1eff2fe1
	.word    0x027F87B4          ; 02394D18
	.word    0x0000FFFF          ; 02394D1C
	.word    0x00000303          ; 02394D20
	.word    0x0000020E          ; 02394D24
	.word    0x0000020D          ; 02394D28


Sub_02394D2C::
; Leaf function (calls nothing)
; arm at 0x02394D2C, 0x48 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02394D2C 70402de9
	mov      r4, r2                   ; 02394D30 0240a0e1
	mov      r6, r0                   ; 02394D34 0060a0e1
	mov      r5, r1                   ; 02394D38 0150a0e1
	bl       #0x33b7854               ; 02394D3C c48a40eb
	mov      r1, #0x26                ; 02394D40 2610a0e3
	cmp      r4, #0                   ; 02394D44 000054e3
	moveq    r1, #0xa                 ; 02394D48 0a10a003
	strh     r1, [r0]                 ; 02394D4C b010c0e1
	mov      r1, #1                   ; 02394D50 0110a0e3
	strh     r1, [r0, #2]             ; 02394D54 b210c0e1
	mov      r1, #4                   ; 02394D58 0410a0e3
	strh     r1, [r0, #8]             ; 02394D5C b810c0e1
	strh     r6, [r0, #4]             ; 02394D60 b460c0e1
	strh     r5, [r0, #6]             ; 02394D64 b650c0e1
	bl       #0x33b7808               ; 02394D68 a68a40eb
	pop      {r4, r5, r6, lr}         ; 02394D6C 7040bde8
	bx       lr                       ; 02394D70 1eff2fe1


Sub_02394D74::
; Contains a loop
; arm at 0x02394D74, 0xC4 bytes
; calls: Sub_02393A68, Sub_02394E38, Sub_02393768
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02394D74 f8402de9
	sub      sp, sp, #0x200           ; 02394D78 02dc4de2
	ldr      r0, [pc, #0xac]          ; 02394D7C ac009fe5
	add      r6, sp, #0               ; 02394D80 00608de2
	ldr      r7, [r0, #0x550]         ; 02394D84 507590e5
	ldrh     r0, [r7]                 ; 02394D88 b000d7e1
	cmp      r0, #5                   ; 02394D8C 050050e3
	beq      .loc_02394DA8            ; 02394D90 0400000a
	bl       #0x33b7854               ; 02394D94 ae8a40eb
	mov      r1, #0xb                 ; 02394D98 0b10a0e3
	strh     r1, [r0]                 ; 02394D9C b010c0e1
	mov      r1, #3                   ; 02394DA0 0310a0e3
	b        .loc_02394E1C            ; 02394DA4 1c0000ea
.loc_02394DA8:
	mov      r0, r6                   ; 02394DA8 0600a0e1
	bl       Sub_02393A68             ; 02394DAC 2dfbffeb
	ldrh     r1, [r0, #4]             ; 02394DB0 b410d0e1
	cmp      r1, #0                   ; 02394DB4 000051e3
	beq      .loc_02394DC8            ; 02394DB8 0200000a
	ldr      r0, [pc, #0x70]          ; 02394DBC 70009fe5
.loc_02394DC0:
	bl       Sub_02394E38             ; 02394DC0 1c0000eb
	b        .loc_02394E24            ; 02394DC4 160000ea
.loc_02394DC8:
	mov      r5, #2                   ; 02394DC8 0250a0e3
	strh     r5, [r7]                 ; 02394DCC b050c7e1
	add      r0, r7, #0x100           ; 02394DD0 010c87e2
	ldrh     r0, [r0, #0xee]          ; 02394DD4 be0ed0e1
	cmp      r0, #0                   ; 02394DD8 000050e3
	bne      .loc_02394E0C            ; 02394DDC 0a00001a
	mov      r4, #1                   ; 02394DE0 0140a0e3
	mov      r0, r6                   ; 02394DE4 0600a0e1
	mov      r1, r4                   ; 02394DE8 0410a0e1
	bl       Sub_02393768             ; 02394DEC 5dfaffeb
	ldrh     r1, [r0, #4]             ; 02394DF0 b410d0e1
	cmp      r1, #0                   ; 02394DF4 000051e3
	beq      .loc_02394E04            ; 02394DF8 0100000a
	add      r0, r5, #0x20c           ; 02394DFC 830f85e2
	b        .loc_02394DC0            ; 02394E00 eeffffea
.loc_02394E04:
	add      r0, r7, #0x100           ; 02394E04 010c87e2
	strh     r4, [r0, #0xee]          ; 02394E08 be4ec0e1
.loc_02394E0C:
	bl       #0x33b7854               ; 02394E0C 908a40eb
	mov      r1, #0xb                 ; 02394E10 0b10a0e3
	strh     r1, [r0]                 ; 02394E14 b010c0e1
	mov      r1, #0                   ; 02394E18 0010a0e3
.loc_02394E1C:
	strh     r1, [r0, #2]             ; 02394E1C b210c0e1
	bl       #0x33b7808               ; 02394E20 788a40eb
.loc_02394E24:
	add      sp, sp, #0x200           ; 02394E24 02dc8de2
	pop      {r3, r4, r5, r6, r7, lr} ; 02394E28 f840bde8
	bx       lr                       ; 02394E2C 1eff2fe1
	.word    0x027F87B4          ; 02394E30
	.word    0x00000302          ; 02394E34


Sub_02394E38::
; Leaf function (calls nothing)
; arm at 0x02394E38, 0x34 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02394E38 38402de9
	mov      r5, r0                   ; 02394E3C 0050a0e1
	mov      r4, r1                   ; 02394E40 0140a0e1
	bl       #0x33b7854               ; 02394E44 828a40eb
	mov      r1, #0xb                 ; 02394E48 0b10a0e3
	strh     r1, [r0]                 ; 02394E4C b010c0e1
	mov      r1, #1                   ; 02394E50 0110a0e3
	strh     r1, [r0, #2]             ; 02394E54 b210c0e1
	strh     r5, [r0, #4]             ; 02394E58 b450c0e1
	strh     r4, [r0, #6]             ; 02394E5C b640c0e1
	bl       #0x33b7808               ; 02394E60 688a40eb
	pop      {r3, r4, r5, lr}         ; 02394E64 3840bde8
	bx       lr                       ; 02394E68 1eff2fe1


Sub_02394E6C::
; Contains a loop
; arm at 0x02394E6C, 0x520 bytes
; calls: Sub_02391680, Sub_023938D4, Sub_0239538C, Sub_0239369C, Sub_02393A80, Sub_02392FC8, Sub_023930D4, Sub_0239314C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02394E6C f84f2de9
	sub      sp, sp, #0x250           ; 02394E70 25de4de2
	ldr      r1, [pc, #0x4fc]         ; 02394E74 fc149fe5
	mov      sb, r0                   ; 02394E78 0090a0e1
	ldr      sl, [r1, #0x550]         ; 02394E7C 50a591e5
	ldr      r8, [r1, #0x54c]         ; 02394E80 4c8591e5
	ldrh     r1, [sl]                 ; 02394E84 b010dae1
	mov      fp, #3                   ; 02394E88 03b0a0e3
	cmp      r1, #2                   ; 02394E8C 020051e3
	mov      r7, #0xc                 ; 02394E90 0c70a0e3
	mov      r6, #6                   ; 02394E94 0660a0e3
	mov      r5, #1                   ; 02394E98 0150a0e3
	mov      r4, #0                   ; 02394E9C 0040a0e3
	bne      .loc_02394EB0            ; 02394EA0 0200001a
	ldr      r0, [sl, #0xc8]          ; 02394EA4 c8009ae5
	tst      r0, #1                   ; 02394EA8 010010e3
	beq      .loc_02394EC0            ; 02394EAC 0300000a
.loc_02394EB0:
	bl       #0x33b7854               ; 02394EB0 678a40eb
	strh     r7, [r0]                 ; 02394EB4 b070c0e1
	strh     fp, [r0, #2]             ; 02394EB8 b2b0c0e1
.loc_02394EBC:
	b        .loc_02395188            ; 02394EBC b10000ea
.loc_02394EC0:
	ldr      r0, [sb, #4]             ; 02394EC0 040099e5
	add      r1, r8, #0x10            ; 02394EC4 101088e2
	mov      r2, #0xc0                ; 02394EC8 c020a0e3
	bl       #0x33ae748               ; 02394ECC 1d6640eb
	ldrh     r0, [r8, #0x4c]          ; 02394ED0 bc04d8e1
	cmp      r0, #0x10                ; 02394ED4 100050e3
	blo      .loc_02394EFC            ; 02394ED8 0700003a
	ldrb     r0, [r8, #0x5b]          ; 02394EDC 5b00d8e5
	tst      r0, #1                   ; 02394EE0 010010e3
	bne      .loc_02394EFC            ; 02394EE4 0400001a
	bl       #0x33b7854               ; 02394EE8 598a40eb
	strh     r7, [r0]                 ; 02394EEC b070c0e1
	mov      r1, #0xb                 ; 02394EF0 0b10a0e3
	strh     r1, [r0, #2]             ; 02394EF4 b210c0e1
	b        .loc_02394EBC            ; 02394EF8 efffffea
.loc_02394EFC:
	ldrh     r1, [r8, #0x46]          ; 02394EFC b614d8e1
	add      r0, sl, #0x100           ; 02394F00 010c8ae2
	ldrh     r0, [r0, #0xf4]          ; 02394F04 b40fd0e1
	lsl      r1, r5, r1               ; 02394F08 1511a0e1
	tst      r1, r0                   ; 02394F0C 000011e1
	beq      .loc_02394F20            ; 02394F10 0200000a
	rsb      r0, r5, #0x2000          ; 02394F14 020a65e2
	tst      r0, r1, asr #1           ; 02394F18 c10010e1
	bne      .loc_02394F30            ; 02394F1C 0300001a
.loc_02394F20:
	bl       #0x33b7854               ; 02394F20 4b8a40eb
	strh     r7, [r0]                 ; 02394F24 b070c0e1
	strh     r6, [r0, #2]             ; 02394F28 b260c0e1
	b        .loc_02394EBC            ; 02394F2C e2ffffea
.loc_02394F30:
	bl       #0x33b7854               ; 02394F30 478a40eb
	strh     r7, [r0]                 ; 02394F34 b070c0e1
	strh     r4, [r0, #2]             ; 02394F38 b240c0e1
	strh     r6, [r0, #8]             ; 02394F3C b860c0e1
	bl       #0x33b7808               ; 02394F40 308a40eb
	add      r1, sl, #0x100           ; 02394F44 011c8ae2
	ldrh     r0, [r1, #0xec]          ; 02394F48 bc0ed1e1
	cmp      r0, #1                   ; 02394F4C 010050e3
	ldrh     r0, [r8, #0x3e]          ; 02394F50 be03d8e1
	bne      .loc_02394F6C            ; 02394F54 0400001a
	tst      r0, #1                   ; 02394F58 010010e3
	strhne   r5, [r1, #0xec]          ; 02394F5C bc5ec111
	moveq    r0, #2                   ; 02394F60 0200a003
	strheq   r0, [r1, #0xec]          ; 02394F64 bc0ec101
	b        .loc_02394F7C            ; 02394F68 030000ea
.loc_02394F6C:
	tst      r0, #2                   ; 02394F6C 020010e3
	movne    r0, #2                   ; 02394F70 0200a013
	strhne   r0, [r1, #0xec]          ; 02394F74 bc0ec111
	strheq   r5, [r1, #0xec]          ; 02394F78 bc5ec101
.loc_02394F7C:
	ldrh     r0, [r8, #0x3c]          ; 02394F7C bc03d8e1
	add      r1, sp, #0x50            ; 02394F80 50108de2
	tst      r0, #0x20                ; 02394F84 200010e3
	add      r0, sl, #0x100           ; 02394F88 010c8ae2
	strhne   r5, [r0, #0xee]          ; 02394F8C be5ec011
	strheq   r4, [r0, #0xee]          ; 02394F90 be4ec001
	ldrh     r0, [r8, #0x4c]          ; 02394F94 bc04d8e1
	cmp      r0, #0                   ; 02394F98 000050e3
	strheq   fp, [sl, #0xe6]          ; 02394F9C b6beca01
	movne    r0, #2                   ; 02394FA0 0200a013
	strhne   r0, [sl, #0xe6]          ; 02394FA4 b60eca11
	mov      r0, #0xc                 ; 02394FA8 0c00a0e3
	bl       Sub_02391680             ; 02394FAC b3f1ffeb
	cmp      r0, #0                   ; 02394FB0 000050e3
	beq      .loc_0239536C            ; 02394FB4 ec00000a
	add      r0, sp, #0x50            ; 02394FB8 50008de2
	mov      r1, r4                   ; 02394FBC 0410a0e1
	bl       Sub_023938D4             ; 02394FC0 43faffeb
	ldrh     r1, [r0, #4]             ; 02394FC4 b410d0e1
	cmp      r1, #0                   ; 02394FC8 000051e3
	beq      .loc_02394FE0            ; 02394FCC 0300000a
	ldr      r0, [pc, #0x3a4]         ; 02394FD0 a4039fe5
.loc_02394FD4:
	mov      r2, r4                   ; 02394FD4 0420a0e1
.loc_02394FD8:
	bl       Sub_0239538C             ; 02394FD8 eb0000eb
	b        .loc_0239536C            ; 02394FDC e20000ea
.loc_02394FE0:
	ldrh     r0, [r8, #0x4c]          ; 02394FE0 bc04d8e1
	cmp      r0, #0x10                ; 02394FE4 100050e3
	bhs      .loc_0239503C            ; 02394FE8 1300002a
	ldrh     r1, [r8, #0x42]          ; 02394FEC b214d8e1
	cmp      r1, #0                   ; 02394FF0 000051e3
	moveq    r0, #1                   ; 02394FF4 0100a003
	beq      .loc_02395008            ; 02394FF8 0200000a
	ldr      r0, [pc, #0x37c]         ; 02394FFC 7c039fe5
	bl       #0x33ab42c               ; 02395000 095940eb
	add      r0, r0, #1               ; 02395004 010080e2
.loc_02395008:
	lsl      r0, r0, #0x10            ; 02395008 0008a0e1
	lsr      r0, r0, #0x10            ; 0239500C 2008a0e1
	cmp      r0, #0xff                ; 02395010 ff0050e3
	movhi    r0, #0xff                ; 02395014 ff00a083
	lsl      r1, r0, #0x10            ; 02395018 0018a0e1
	add      r0, sp, #0x50            ; 0239501C 50008de2
	lsr      r1, r1, #0x10            ; 02395020 2118a0e1
	bl       Sub_0239369C             ; 02395024 9cf9ffeb
	ldrh     r1, [r0, #4]             ; 02395028 b410d0e1
	cmp      r1, #0                   ; 0239502C 000051e3
	beq      .loc_0239503C            ; 02395030 0100000a
	ldr      r0, [pc, #0x348]         ; 02395034 48039fe5
	b        .loc_02395054            ; 02395038 050000ea
.loc_0239503C:
	add      r0, sp, #0x50            ; 0239503C 50008de2
	bl       Sub_02393A80             ; 02395040 8efaffeb
	ldrh     r1, [r0, #4]             ; 02395044 b410d0e1
	cmp      r1, #0                   ; 02395048 000051e3
	beq      .loc_0239505C            ; 0239504C 0200000a
	ldr      r0, [pc, #0x330]         ; 02395050 30039fe5
.loc_02395054:
	mov      r2, #0                   ; 02395054 0020a0e3
	b        .loc_02394FD8            ; 02395058 deffffea
.loc_0239505C:
	strh     fp, [sl]                 ; 0239505C b0b0cae1
	ldr      r0, [sb, #0x20]          ; 02395060 200099e5
	mov      r2, r4                   ; 02395064 0420a0e1
	cmp      r0, #0                   ; 02395068 000050e3
	movne    r0, #1                   ; 0239506C 0100a013
	moveq    r0, #0                   ; 02395070 0000a003
	lsl      r0, r0, #0x10            ; 02395074 0008a0e1
	lsr      fp, r0, #0x10            ; 02395078 20b8a0e1
	add      r0, sp, #0x50            ; 0239507C 50008de2
	mov      r1, fp                   ; 02395080 0b10a0e1
	mov      r3, r5                   ; 02395084 0530a0e1
	bl       Sub_02392FC8             ; 02395088 cef7ffeb
	ldrh     r1, [r0, #4]             ; 0239508C b410d0e1
	cmp      r1, #0                   ; 02395090 000051e3
	beq      .loc_023950A0            ; 02395094 0100000a
	mov      r0, r5                   ; 02395098 0500a0e1
	b        .loc_02394FD4            ; 0239509C ccffffea
.loc_023950A0:
	strh     fp, [sl, #0xc6]          ; 023950A0 b6bccae1
	add      r1, sp, #0xc             ; 023950A4 0c108de2
	add      r0, r8, #0x10            ; 023950A8 100088e2
	mov      r2, #0x40                ; 023950AC 4020a0e3
	bl       #0x33ae748               ; 023950B0 a46540eb
	ldrh     r0, [sl, #0xe6]          ; 023950B4 b60edae1
	cmp      r0, #2                   ; 023950B8 020050e3
	bne      .loc_023950F8            ; 023950BC 0d00001a
	mov      r0, #0x20                ; 023950C0 2000a0e3
	strh     r0, [sp, #0x16]          ; 023950C4 b601cde1
	ldr      r0, [r8, #0x54]          ; 023950C8 540098e5
	add      r1, sp, #0x20            ; 023950CC 20108de2
	strh     r0, [sp, #0x18]          ; 023950D0 b801cde1
	ldr      r2, [r8, #0x54]          ; 023950D4 542098e5
	add      r0, sb, #8               ; 023950D8 080089e2
	lsr      r2, r2, #0x10            ; 023950DC 2228a0e1
	strh     r2, [sp, #0x1a]          ; 023950E0 ba21cde1
	ldrh     r3, [r8, #0x58]          ; 023950E4 b835d8e1
	mov      r2, #0x18                ; 023950E8 1820a0e3
	strh     r3, [sp, #0x1c]          ; 023950EC bc31cde1
	strh     r4, [sp, #0x1e]          ; 023950F0 be41cde1
	bl       #0x33ae748               ; 023950F4 936540eb
.loc_023950F8:
	add      r2, sp, #0xc             ; 023950F8 0c208de2
	add      r0, sp, #0x50            ; 023950FC 50008de2
	mov      r1, #0x7d0               ; 02395100 7d1ea0e3
	bl       Sub_023930D4             ; 02395104 f2f7ffeb
	ldrh     r1, [r0, #4]             ; 02395108 b410d0e1
	cmp      r1, #0                   ; 0239510C 000051e3
	ldrheq   r2, [r0, #6]             ; 02395110 b620d001
	cmpeq    r2, #0                   ; 02395114 00005203
	beq      .loc_02395128            ; 02395118 0200000a
	ldrh     r2, [r0, #6]             ; 0239511C b620d0e1
	mov      r0, #3                   ; 02395120 0300a0e3
	b        .loc_02394FD8            ; 02395124 abffffea
.loc_02395128:
	add      r1, sl, #0x8a            ; 02395128 8a108ae2
	mov      r2, r6                   ; 0239512C 0620a0e1
	add      r0, r0, #8               ; 02395130 080080e2
	add      r1, r1, #0x100           ; 02395134 011c81e2
	bl       #0x33ae748               ; 02395138 826540eb
	add      fp, sp, #6               ; 0239513C 06b08de2
	add      r0, sl, #0x8a            ; 02395140 8a008ae2
	add      r0, r0, #0x100           ; 02395144 010c80e2
	mov      r1, fp                   ; 02395148 0b10a0e1
	mov      r2, r6                   ; 0239514C 0620a0e1
	bl       #0x33ae748               ; 02395150 7c6540eb
	ldrh     r2, [sb, #0x26]          ; 02395154 b622d9e1
	mov      r1, fp                   ; 02395158 0b10a0e1
	mov      r3, #0x7d0               ; 0239515C 7d3ea0e3
	add      r0, sp, #0x50            ; 02395160 50008de2
	bl       Sub_0239314C             ; 02395164 f8f7ffeb
	ldrh     r1, [r0, #4]             ; 02395168 b410d0e1
	cmp      r1, #0xc                 ; 0239516C 0c0051e3
	ldrheq   r2, [r0, #6]             ; 02395170 b620d001
	cmpeq    r2, #0x13                ; 02395174 13005203
	bne      .loc_02395194            ; 02395178 0500001a
.loc_0239517C:
	bl       #0x33b7854               ; 0239517C b48940eb
	strh     r7, [r0]                 ; 02395180 b070c0e1
	strh     r7, [r0, #2]             ; 02395184 b270c0e1
.loc_02395188:
	strh     r6, [r0, #8]             ; 02395188 b860c0e1
	bl       #0x33b7808               ; 0239518C 9d8940eb
	b        .loc_0239536C            ; 02395190 750000ea
.loc_02395194:
	cmp      r1, #0                   ; 02395194 000051e3
	ldrheq   r2, [r0, #6]             ; 02395198 b620d001
	cmpeq    r2, #0                   ; 0239519C 00005203
	beq      .loc_023951B0            ; 023951A0 0200000a
	ldrh     r2, [r0, #6]             ; 023951A4 b620d0e1
	mov      r0, #4                   ; 023951A8 0400a0e3
	b        .loc_02394FD8            ; 023951AC 89ffffea
.loc_023951B0:
	add      sb, sp, #0               ; 023951B0 00908de2
	add      r0, sl, #0x8a            ; 023951B4 8a008ae2
	mov      r1, sb                   ; 023951B8 0910a0e1
	mov      r2, r6                   ; 023951BC 0620a0e1
	add      r0, r0, #0x100           ; 023951C0 010c80e2
	bl       #0x33ae748               ; 023951C4 5f6540eb
	add      r0, sp, #0x50            ; 023951C8 50008de2
	mov      r1, sb                   ; 023951CC 0910a0e1
	mov      r2, #1                   ; 023951D0 0120a0e3
	mov      r3, #0x7d0               ; 023951D4 7d3ea0e3
	bl       Sub_02393240             ; 023951D8 18f8ffeb
	mov      sb, r0                   ; 023951DC 0090a0e1
	bl       #0x33ae3cc               ; 023951E0 796440eb
	ldrh     r2, [sb, #4]             ; 023951E4 b420d9e1
	mov      fp, r0                   ; 023951E8 00b0a0e1
	cmp      r2, #0xc                 ; 023951EC 0c0052e3
	ldrheq   r1, [sb, #6]             ; 023951F0 b610d901
	cmpeq    r1, #0x13                ; 023951F4 13005103
	bne      .loc_02395204            ; 023951F8 0100001a
	bl       #0x33ae3e0               ; 023951FC 776440eb
	b        .loc_0239517C            ; 02395200 ddffffea
.loc_02395204:
	cmp      r2, #0                   ; 02395204 000052e3
	ldrheq   r0, [sb, #6]             ; 02395208 b600d901
	cmpeq    r0, #0                   ; 0239520C 00005003
	beq      .loc_0239522C            ; 02395210 0500000a
	mov      r0, fp                   ; 02395214 0b00a0e1
	bl       #0x33ae3e0               ; 02395218 706440eb
	ldrh     r1, [sb, #4]             ; 0239521C b410d9e1
	ldrh     r2, [sb, #6]             ; 02395220 b620d9e1
	mov      r0, #6                   ; 02395224 0600a0e3
	b        .loc_02394FD8            ; 02395228 6affffea
.loc_0239522C:
	ldrh     r1, [sb, #8]             ; 0239522C b810d9e1
	add      r0, sl, #0x100           ; 02395230 010c8ae2
	strh     r1, [r0, #0x88]          ; 02395234 b818c0e1
	ldrh     r0, [r8, #0x58]          ; 02395238 b805d8e1
	add      r1, sl, #0x1f8           ; 0239523C 7e1f8ae2
	strh     r0, [sl, #0xba]          ; 02395240 ba0bcae1
	mov      r0, #1                   ; 02395244 0100a0e3
	mov      r2, #0x10                ; 02395248 1020a0e3
	bl       #0x33ae608               ; 0239524C ed6440eb
	ldrh     r0, [r8, #0x12]          ; 02395250 b201d8e1
	and      r0, r0, #0xff            ; 02395254 ff0000e2
	tst      r0, #2                   ; 02395258 020010e3
	asr      r0, r0, #2               ; 0239525C 4001a0e1
	addeq    r0, r0, #0x19            ; 02395260 19008002
	and      r6, r0, #0xff            ; 02395264 ff6000e2
	mov      r0, r6                   ; 02395268 0600a0e1
	bl       Sub_0239187C             ; 0239526C 82f1ffeb
	strh     r0, [sl, #0xbc]          ; 02395270 bc0bcae1
	mov      r0, r6                   ; 02395274 0600a0e1
	bl       Memcpy_02391808          ; 02395278 62f1ffeb
	bl       #0x33ae3cc               ; 0239527C 526440eb
	add      r1, sl, #0x100           ; 02395280 011c8ae2
	strh     r5, [r1, #0x82]          ; 02395284 b258c1e1
	strh     r5, [sl, #0x86]          ; 02395288 b658cae1
	ldr      r1, [sl, #0x7bc]         ; 0239528C bc179ae5
	ldr      r2, [sl, #0x7b8]         ; 02395290 b8279ae5
	cmp      r1, r4                   ; 02395294 040051e1
	mov      r6, r0                   ; 02395298 0060a0e1
	cmpeq    r2, r4                   ; 0239529C 04005201
	beq      .loc_023952B8            ; 023952A0 0400000a
	bl       #0x33ad924               ; 023952A4 9e6140eb
	orr      r0, r0, r5               ; 023952A8 050080e1
	str      r0, [sl, #0x738]         ; 023952AC 38078ae5
	orr      r0, r1, r4               ; 023952B0 040081e1
	str      r0, [sl, #0x73c]         ; 023952B4 3c078ae5
.loc_023952B8:
	mov      r0, #8                   ; 023952B8 0800a0e3
	strh     r0, [sl]                 ; 023952BC b000cae1
	ldrb     r0, [r8, #0x5b]          ; 023952C0 5b00d8e5
	tst      r0, #4                   ; 023952C4 040010e3
	movne    r1, #0x2a                ; 023952C8 2a10a013
	ldrh     r0, [r8, #0x5c]          ; 023952CC bc05d8e1
	moveq    r1, #0                   ; 023952D0 0010a003
	add      r0, r0, r1               ; 023952D4 010080e0
	lsl      r0, r0, #0x10            ; 023952D8 0008a0e1
	lsr      r0, r0, #0x10            ; 023952DC 2008a0e1
	bl       Sub_02391A30             ; 023952E0 d2f1ffeb
	ldrb     r0, [r8, #0x5b]          ; 023952E4 5b00d8e5
	tst      r0, #4                   ; 023952E8 040010e3
	movne    r1, #6                   ; 023952EC 0610a013
	ldrh     r0, [r8, #0x5e]          ; 023952F0 be05d8e1
	moveq    r1, #0                   ; 023952F4 0010a003
	add      r0, r0, r1               ; 023952F8 010080e0
	lsl      r0, r0, #0x10            ; 023952FC 0008a0e1
	lsr      r0, r0, #0x10            ; 02395300 2008a0e1
	bl       Sub_02391A78             ; 02395304 dbf1ffeb
	mov      r0, r6                   ; 02395308 0600a0e1
	bl       #0x33ae3e0               ; 0239530C 336440eb
	strh     r5, [sl, #0xc2]          ; 02395310 b25ccae1
	bl       #0x33b7854               ; 02395314 4e8940eb
	mov      r5, r0                   ; 02395318 0050a0e1
	strh     r7, [r5]                 ; 0239531C b070c5e1
	strh     r4, [r5, #2]             ; 02395320 b240c5e1
	mov      r0, #7                   ; 02395324 0700a0e3
	strh     r0, [r5, #8]             ; 02395328 b800c5e1
	add      r0, sl, #0x100           ; 0239532C 010c8ae2
	ldrh     r2, [r0, #0x88]          ; 02395330 b828d0e1
	add      r1, sl, #0x8a            ; 02395334 8a108ae2
	strh     r2, [r5, #0xa]           ; 02395338 ba20c5e1
	add      r0, r1, #0x100           ; 0239533C 010c81e2
	add      r1, r5, #0x10            ; 02395340 101085e2
	mov      r2, #6                   ; 02395344 0620a0e3
	bl       #0x33ae748               ; 02395348 fe6440eb
	ldrh     r1, [sl, #0x30]          ; 0239534C b013dae1
	mov      r0, r5                   ; 02395350 0500a0e1
	strh     r1, [r5, #0x16]          ; 02395354 b611c5e1
	ldrh     r1, [sl, #0x32]          ; 02395358 b213dae1
	strh     r1, [r5, #0x18]          ; 0239535C b811c5e1
	bl       #0x33b7808               ; 02395360 288940eb
	mov      r0, fp                   ; 02395364 0b00a0e1
	bl       #0x33ae3e0               ; 02395368 1c6440eb
.loc_0239536C:
	add      sp, sp, #0x250           ; 0239536C 25de8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02395370 f84fbde8
	bx       lr                       ; 02395374 1eff2fe1
	.word    0x027F87B4          ; 02395378
	.word    0x00000216          ; 0239537C
	.word    0x00002710          ; 02395380
	.word    0x0000020B          ; 02395384
	.word    0x00000303          ; 02395388


Sub_0239538C::
; Leaf function (calls nothing)
; arm at 0x0239538C, 0x3C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239538C 70402de9
	mov      r6, r0                   ; 02395390 0060a0e1
	mov      r5, r1                   ; 02395394 0150a0e1
	mov      r4, r2                   ; 02395398 0240a0e1
	bl       #0x33b7854               ; 0239539C 2c8940eb
	mov      r1, #0xc                 ; 023953A0 0c10a0e3
	strh     r1, [r0]                 ; 023953A4 b010c0e1
	mov      r1, #1                   ; 023953A8 0110a0e3
	strh     r1, [r0, #2]             ; 023953AC b210c0e1
	strh     r6, [r0, #4]             ; 023953B0 b460c0e1
	strh     r5, [r0, #6]             ; 023953B4 b650c0e1
	strh     r4, [r0, #0xe]           ; 023953B8 be40c0e1
	bl       #0x33b7808               ; 023953BC 118940eb
	pop      {r4, r5, r6, lr}         ; 023953C0 7040bde8
	bx       lr                       ; 023953C4 1eff2fe1


Sub_023953C8::
; General logic (not yet identified)
; arm at 0x023953C8, 0x50 bytes
; calls: Sub_02395418
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023953C8 38402de9
	ldr      r1, [r0, #4]             ; 023953CC 041090e5
	mov      r4, #0                   ; 023953D0 0040a0e3
	lsl      r3, r1, #0x10            ; 023953D4 0138a0e1
	add      r2, sp, #0               ; 023953D8 00208de2
	mov      r1, r4                   ; 023953DC 0410a0e1
	lsr      r5, r3, #0x10            ; 023953E0 2358a0e1
	bl       Sub_02395418             ; 023953E4 0b0000eb
	cmp      r0, #1                   ; 023953E8 010050e3
	bne      .loc_02395410            ; 023953EC 0700001a
	bl       #0x33b7854               ; 023953F0 178940eb
	mov      r1, #0xd                 ; 023953F4 0d10a0e3
	strh     r1, [r0]                 ; 023953F8 b010c0e1
	strh     r4, [r0, #2]             ; 023953FC b240c0e1
	strh     r5, [r0, #8]             ; 02395400 b850c0e1
	ldrh     r1, [sp]                 ; 02395404 b010dde1
	strh     r1, [r0, #0xa]           ; 02395408 ba10c0e1
	bl       #0x33b7808               ; 0239540C fd8840eb
.loc_02395410:
	pop      {r3, r4, r5, lr}         ; 02395410 3840bde8
	bx       lr                       ; 02395414 1eff2fe1


Sub_02395418::
; Uses multiply instructions
; Contains a loop
; arm at 0x02395418, 0x58C bytes
; calls: Sub_02398378, Thunk_02396A50, Sub_023918E4, Sub_023931CC, Sub_02395AAC, Sub_02395A68, Sub_023986C0, Sub_02392F7C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02395418 f04f2de9
	sub      sp, sp, #0x224           ; 0239541C 89df4de2
	ldr      r3, [pc, #0x574]         ; 02395420 74359fe5
	ldr      r4, [r0, #4]             ; 02395424 044090e5
	movs     sl, r1                   ; 02395428 01a0b0e1
	lsl      r1, r4, #0x10            ; 0239542C 0418a0e1
	ldrne    r0, [r0, #8]             ; 02395430 08009015
	mov      r5, #0                   ; 02395434 0050a0e3
	moveq    r0, #0                   ; 02395438 0000a003
	lsl      r0, r0, #0x10            ; 0239543C 0008a0e1
	ldr      r8, [r3, #0x550]         ; 02395440 508593e5
	lsr      sb, r1, #0x10            ; 02395444 2198a0e1
	ldrh     r1, [r8]                 ; 02395448 b010d8e1
	lsr      r0, r0, #0x10            ; 0239544C 2008a0e1
	add      r4, sp, #0x1e            ; 02395450 1e408de2
	str      r2, [sp]                 ; 02395454 00208de5
	str      r0, [sp, #8]             ; 02395458 08008de5
	cmp      r1, #9                   ; 0239545C 090051e3
	mov      r6, r5                   ; 02395460 0560a0e1
	beq      .loc_02395470            ; 02395464 0100000a
	cmp      r1, #7                   ; 02395468 070051e3
	bne      .loc_02395480            ; 0239546C 0300001a
.loc_02395470:
	ldr      r0, [r8, #0xc]           ; 02395470 0c0098e5
	cmp      r0, #1                   ; 02395474 010050e3
	moveq    r6, #1                   ; 02395478 0160a003
	b        .loc_02395580            ; 0239547C 3f0000ea
.loc_02395480:
	cmp      r1, #0xa                 ; 02395480 0a0051e3
	beq      .loc_02395490            ; 02395484 0100000a
	cmp      r1, #8                   ; 02395488 080051e3
	bne      .loc_0239554C            ; 0239548C 2e00001a
.loc_02395490:
	bl       #0x33ae3cc               ; 02395490 cd6340eb
	add      r1, r8, #0x100           ; 02395494 011c88e2
	ldrh     r1, [r1, #0x82]          ; 02395498 b218d1e1
	mov      r7, r0                   ; 0239549C 0070a0e1
	cmp      r1, #0                   ; 023954A0 000051e3
	bne      .loc_023954E8            ; 023954A4 0f00001a
	bl       #0x33ae3e0               ; 023954A8 cc6340eb
	cmp      sl, #0                   ; 023954AC 00005ae3
	bne      .loc_023954E0            ; 023954B0 0a00001a
	bl       #0x33b7854               ; 023954B4 e68840eb
	mov      r1, #0xd                 ; 023954B8 0d10a0e3
	strh     r1, [r0]                 ; 023954BC b010c0e1
	mov      r1, #3                   ; 023954C0 0310a0e3
	strh     r1, [r0, #2]             ; 023954C4 b210c0e1
	mov      r1, #0                   ; 023954C8 0010a0e3
	strh     r1, [r0, #4]             ; 023954CC b410c0e1
	strh     r1, [r0, #6]             ; 023954D0 b610c0e1
	strh     sb, [r0, #8]             ; 023954D4 b890c0e1
	strh     r1, [r0, #0xa]           ; 023954D8 ba10c0e1
	bl       #0x33b7808               ; 023954DC c98840eb
.loc_023954E0:
	mov      r0, #0                   ; 023954E0 0000a0e3
	b        .loc_02395990            ; 023954E4 290100ea
.loc_023954E8:
	ldr      r0, [r8, #0xc]           ; 023954E8 0c0098e5
	cmp      r0, #1                   ; 023954EC 010050e3
	bne      .loc_02395524            ; 023954F0 0b00001a
	mov      r0, #0                   ; 023954F4 0000a0e3
	mov      r1, r0                   ; 023954F8 0010a0e1
	bl       Sub_02398378             ; 023954FC 9d0b00eb
	mov      r0, #0                   ; 02395500 0000a0e3
	str      r0, [r8, #0xc]           ; 02395504 0c0088e5
	mov      r6, #1                   ; 02395508 0160a0e3
	bl       Thunk_02396A50           ; 0239550C 4f0500eb
	bl       Sub_023918E4             ; 02395510 f3f0ffeb
	ldrh     r0, [r8]                 ; 02395514 b000d8e1
	cmp      r0, #0xa                 ; 02395518 0a0050e3
	moveq    r0, #8                   ; 0239551C 0800a003
	strheq   r0, [r8]                 ; 02395520 b000c801
.loc_02395524:
	add      r2, r8, #0x100           ; 02395524 012c88e2
	mov      r1, #0                   ; 02395528 0010a0e3
	strh     r1, [r2, #0x82]          ; 0239552C b218c2e1
	strh     r1, [r8, #0x86]          ; 02395530 b618c8e1
	str      r1, [r8, #0x14]          ; 02395534 141088e5
	str      r1, [r8, #0x10]          ; 02395538 101088e5
	mov      r0, r7                   ; 0239553C 0700a0e1
	str      r1, [r8, #0x1c]          ; 02395540 1c1088e5
	bl       #0x33ae3e0               ; 02395544 a56340eb
	b        .loc_02395580            ; 02395548 0c0000ea
.loc_0239554C:
	cmp      sl, #0                   ; 0239554C 00005ae3
	bne      .loc_0239557C            ; 02395550 0900001a
	bl       #0x33b7854               ; 02395554 be8840eb
	mov      r1, #0xd                 ; 02395558 0d10a0e3
	strh     r1, [r0]                 ; 0239555C b010c0e1
	mov      r1, #3                   ; 02395560 0310a0e3
	strh     r1, [r0, #2]             ; 02395564 b210c0e1
	strh     r5, [r0, #4]             ; 02395568 b450c0e1
	strh     r5, [r0, #6]             ; 0239556C b650c0e1
	strh     sb, [r0, #8]             ; 02395570 b890c0e1
	strh     r5, [r0, #0xa]           ; 02395574 ba50c0e1
	bl       #0x33b7808               ; 02395578 a28840eb
.loc_0239557C:
	b        .loc_023954E0            ; 0239557C d7ffffea
.loc_02395580:
	ldrh     r0, [r8]                 ; 02395580 b000d8e1
	cmp      r0, #0xa                 ; 02395584 0a0050e3
	beq      .loc_02395594            ; 02395588 0100000a
	cmp      r0, #8                   ; 0239558C 080050e3
	bne      .loc_0239579C            ; 02395590 8100001a
.loc_02395594:
	add      r0, r8, #0x8a            ; 02395594 8a0088e2
	mov      r1, r4                   ; 02395598 0410a0e1
	add      r0, r0, #0x100           ; 0239559C 010c80e2
	mov      r2, #6                   ; 023955A0 0620a0e3
	bl       #0x33ae748               ; 023955A4 676440eb
	mov      r5, #0                   ; 023955A8 0050a0e3
	b        .loc_02395630            ; 023955AC 1f0000ea
.loc_023955B0:
	add      r0, sp, #0x24            ; 023955B0 24008de2
	mov      r1, r4                   ; 023955B4 0410a0e1
	mov      r2, #3                   ; 023955B8 0320a0e3
	bl       Sub_023931CC             ; 023955BC 02f7ffeb
	ldrh     r1, [r0, #4]             ; 023955C0 b410d0e1
	cmp      r1, #7                   ; 023955C4 070051e3
	bgt      .loc_023955EC            ; 023955C8 070000ca
	bge      .loc_023955F4            ; 023955CC 080000aa
	cmp      r1, #1                   ; 023955D0 010051e3
	bgt      .loc_023955FC            ; 023955D4 080000ca
	cmp      r1, #0                   ; 023955D8 000051e3
	blt      .loc_023955FC            ; 023955DC 060000ba
	cmpne    r1, #1                   ; 023955E0 01005113
	beq      .loc_02395638            ; 023955E4 1300000a
	b        .loc_023955FC            ; 023955E8 030000ea
.loc_023955EC:
	cmp      r1, #0xc                 ; 023955EC 0c0051e3
	bne      .loc_023955FC            ; 023955F0 0100001a
.loc_023955F4:
	add      r5, r5, #1               ; 023955F4 015085e2
	b        .loc_02395630            ; 023955F8 0c0000ea
.loc_023955FC:
	cmp      sl, #0                   ; 023955FC 00005ae3
	mov      r2, sb                   ; 02395600 0920a0e1
	mov      r0, #5                   ; 02395604 0500a0e3
	mov      r3, #0                   ; 02395608 0030a0e3
	beq      .loc_02395618            ; 0239560C 0100000a
	bl       Sub_02395AAC             ; 02395610 250100eb
	b        .loc_0239561C            ; 02395614 000000ea
.loc_02395618:
	bl       Sub_02395A68             ; 02395618 120100eb
.loc_0239561C:
	cmp      r6, #0                   ; 0239561C 000056e3
	beq      .loc_0239562C            ; 02395620 0100000a
	mov      r0, #1                   ; 02395624 0100a0e3
	bl       Sub_023986C0             ; 02395628 240c00eb
.loc_0239562C:
	b        .loc_023954E0            ; 0239562C abffffea
.loc_02395630:
	cmp      r5, #2                   ; 02395630 020055e3
	blt      .loc_023955B0            ; 02395634 ddffffba
.loc_02395638:
	mov      r0, #0                   ; 02395638 0000a0e3
	strh     r0, [r8, #0xc2]          ; 0239563C b20cc8e1
	mov      r0, #3                   ; 02395640 0300a0e3
	mov      r5, #1                   ; 02395644 0150a0e3
	strh     r0, [r8]                 ; 02395648 b000c8e1
	add      r0, sp, #0x24            ; 0239564C 24008de2
	mov      r1, r5                   ; 02395650 0510a0e1
	bl       Sub_02392F7C             ; 02395654 48f6ffeb
	ldrh     r1, [r0, #4]             ; 02395658 b410d0e1
	cmp      r1, #0                   ; 0239565C 000051e3
	beq      .loc_02395698            ; 02395660 0c00000a
	cmp      sl, #0                   ; 02395664 00005ae3
	mov      r0, #0                   ; 02395668 0000a0e3
	mov      r2, sb                   ; 0239566C 0920a0e1
	mov      r3, r5                   ; 02395670 0530a0e1
	beq      .loc_02395680            ; 02395674 0100000a
	bl       Sub_02395AAC             ; 02395678 0b0100eb
	b        .loc_02395684            ; 0239567C 000000ea
.loc_02395680:
	bl       Sub_02395A68             ; 02395680 f80000eb
.loc_02395684:
	cmp      r6, #0                   ; 02395684 000056e3
	beq      .loc_02395694            ; 02395688 0100000a
	mov      r0, #1                   ; 0239568C 0100a0e3
	bl       Sub_023986C0             ; 02395690 0a0c00eb
.loc_02395694:
	b        .loc_023954E0            ; 02395694 91ffffea
.loc_02395698:
	add      r0, sp, #0x24            ; 02395698 24008de2
	bl       Sub_02393A68             ; 0239569C f1f8ffeb
	ldrh     r1, [r0, #4]             ; 023956A0 b410d0e1
	cmp      r1, #0                   ; 023956A4 000051e3
	beq      .loc_023956E0            ; 023956A8 0c00000a
	ldr      r0, [pc, #0x2ec]         ; 023956AC ec029fe5
	cmp      sl, #0                   ; 023956B0 00005ae3
	mov      r2, sb                   ; 023956B4 0920a0e1
	mov      r3, r5                   ; 023956B8 0530a0e1
	beq      .loc_023956C8            ; 023956BC 0100000a
	bl       Sub_02395AAC             ; 023956C0 f90000eb
	b        .loc_023956CC            ; 023956C4 000000ea
.loc_023956C8:
	bl       Sub_02395A68             ; 023956C8 e60000eb
.loc_023956CC:
	cmp      r6, #0                   ; 023956CC 000056e3
	beq      .loc_023956DC            ; 023956D0 0100000a
	mov      r0, #1                   ; 023956D4 0100a0e3
	bl       Sub_023986C0             ; 023956D8 f80b00eb
.loc_023956DC:
	b        .loc_023954E0            ; 023956DC 7fffffea
.loc_023956E0:
	mov      r0, #2                   ; 023956E0 0200a0e3
	strh     r0, [r8]                 ; 023956E4 b000c8e1
	mov      r0, #0                   ; 023956E8 0000a0e3
	mov      r1, r0                   ; 023956EC 0010a0e1
	str      r0, [r8, #0x198]         ; 023956F0 980188e5
	add      r4, r8, #0x100           ; 023956F4 014c88e2
	mov      r3, r1                   ; 023956F8 0130a0e1
	add      r0, r8, #0x19c           ; 023956FC 670f88e2
	mov      r2, #0x50                ; 02395700 5020a0e3
	strh     r3, [r4, #0x96]          ; 02395704 b639c4e1
	bl       #0x33ae6b4               ; 02395708 e96340eb
	bl       Sub_023919FC             ; 0239570C baf0ffeb
	cmp      sl, #1                   ; 02395710 01005ae3
	bne      .loc_02395778            ; 02395714 1700001a
	bl       #0x33b7854               ; 02395718 4d8840eb
	mov      r4, r0                   ; 0239571C 0040a0e1
	mov      r0, #0xc                 ; 02395720 0c00a0e3
	strh     r0, [r4]                 ; 02395724 b000c4e1
	mov      r0, #0                   ; 02395728 0000a0e3
	strh     r0, [r4, #2]             ; 0239572C b200c4e1
	mov      r0, #9                   ; 02395730 0900a0e3
	strh     r0, [r4, #8]             ; 02395734 b800c4e1
	ldr      r0, [sp, #8]             ; 02395738 08009de5
	mov      r2, #6                   ; 0239573C 0620a0e3
	strh     r0, [r4, #0xc]           ; 02395740 bc00c4e1
	add      r0, r8, #0x100           ; 02395744 010c88e2
	ldrh     r1, [r0, #0x88]          ; 02395748 b818d0e1
	add      r0, sp, #0x1e            ; 0239574C 1e008de2
	strh     r1, [r4, #0xa]           ; 02395750 ba10c4e1
	add      r1, r4, #0x10            ; 02395754 101084e2
	bl       #0x33ae748               ; 02395758 fa6340eb
	ldrh     r1, [r8, #0x30]          ; 0239575C b013d8e1
	mov      r0, r4                   ; 02395760 0400a0e1
	strh     r1, [r4, #0x16]          ; 02395764 b611c4e1
	ldrh     r1, [r8, #0x32]          ; 02395768 b213d8e1
	strh     r1, [r4, #0x18]          ; 0239576C b811c4e1
	bl       #0x33b7808               ; 02395770 248840eb
	b        .loc_02395788            ; 02395774 030000ea
.loc_02395778:
	mov      r0, #0                   ; 02395778 0000a0e3
	add      r2, sp, #0x1e            ; 0239577C 1e208de2
	mov      r1, r0                   ; 02395780 0010a0e1
	bl       Sub_023959A4             ; 02395784 860000eb
.loc_02395788:
	cmp      r6, #0                   ; 02395788 000056e3
	beq      .loc_02395980            ; 0239578C 7b00000a
	mov      r0, #1                   ; 02395790 0100a0e3
	bl       Sub_023986C0             ; 02395794 c90b00eb
	b        .loc_02395980            ; 02395798 780000ea
.loc_0239579C:
	mov      r7, #1                   ; 0239579C 0170a0e3
	b        .loc_02395978            ; 023957A0 740000ea
.loc_023957A4:
	mov      r0, #1                   ; 023957A4 0100a0e3
	lsl      fp, r0, r7               ; 023957A8 10b7a0e1
	add      r0, r8, #0x100           ; 023957AC 010c88e2
	ldrh     r0, [r0, #0x82]          ; 023957B0 b208d0e1
	and      r0, r0, sb               ; 023957B4 090000e0
	tst      fp, r0                   ; 023957B8 00001be1
	beq      .loc_02395974            ; 023957BC 6c00000a
	lsl      r0, r7, #0x10            ; 023957C0 0708a0e1
	lsr      r0, r0, #0x10            ; 023957C4 2008a0e1
	str      r0, [sp, #4]             ; 023957C8 04008de5
	add      r0, r8, #0x128           ; 023957CC 4a0f88e2
	sub      r1, r7, #1               ; 023957D0 011047e2
	mov      r2, #6                   ; 023957D4 0620a0e3
	str      r0, [sp, #0xc]           ; 023957D8 0c008de5
	mul      r0, r1, r2               ; 023957DC 910200e0
	ldr      r1, [sp, #0xc]           ; 023957E0 0c109de5
	str      r0, [sp, #0x10]          ; 023957E4 10008de5
	add      r0, r1, r0               ; 023957E8 000081e0
	add      r1, sp, #0x18            ; 023957EC 18108de2
	bl       #0x33ae748               ; 023957F0 d46340eb
	mov      r4, #0                   ; 023957F4 0040a0e3
	b        .loc_0239585C            ; 023957F8 170000ea
.loc_023957FC:
	add      r0, sp, #0x24            ; 023957FC 24008de2
	add      r1, sp, #0x18            ; 02395800 18108de2
	mov      r2, #3                   ; 02395804 0320a0e3
	bl       Sub_023931CC             ; 02395808 6ff6ffeb
	ldrh     r1, [r0, #4]             ; 0239580C b410d0e1
	cmp      r1, #0                   ; 02395810 000051e3
	beq      .loc_02395864            ; 02395814 1200000a
	cmp      r1, #7                   ; 02395818 070051e3
	cmpne    r1, #0xc                 ; 0239581C 0c005113
	addeq    r4, r4, #1               ; 02395820 01408402
	beq      .loc_0239585C            ; 02395824 0c00000a
	cmp      sl, #0                   ; 02395828 00005ae3
	mov      r2, sb                   ; 0239582C 0920a0e1
	mov      r0, #5                   ; 02395830 0500a0e3
	mov      r3, r5                   ; 02395834 0530a0e1
	beq      .loc_02395844            ; 02395838 0100000a
	bl       Sub_02395AAC             ; 0239583C 9a0000eb
	b        .loc_02395848            ; 02395840 000000ea
.loc_02395844:
	bl       Sub_02395A68             ; 02395844 870000eb
.loc_02395848:
	cmp      r6, #0                   ; 02395848 000056e3
	beq      .loc_02395858            ; 0239584C 0100000a
	mov      r0, #1                   ; 02395850 0100a0e3
	bl       Sub_023986C0             ; 02395854 990b00eb
.loc_02395858:
	b        .loc_023954E0            ; 02395858 20ffffea
.loc_0239585C:
	cmp      r4, #2                   ; 0239585C 020054e3
	blt      .loc_023957FC            ; 02395860 e5ffffba
.loc_02395864:
	bl       #0x33ae3cc               ; 02395864 d86240eb
	add      r1, r8, #0x100           ; 02395868 011c88e2
	ldrh     r2, [r1, #0x82]          ; 0239586C b228d1e1
	str      r0, [sp, #0x14]          ; 02395870 14008de5
	tst      r2, fp                   ; 02395874 0b0012e1
	beq      .loc_02395970            ; 02395878 3c00000a
	ldr      r3, [sp, #0xc]           ; 0239587C 0c309de5
	ldr      r0, [sp, #0x10]          ; 02395880 10009de5
	mov      r4, #1                   ; 02395884 0140a0e3
	add      r0, r3, r0               ; 02395888 000083e0
	ldr      r3, [sp, #4]             ; 0239588C 04309de5
	lsl      r3, r4, r3               ; 02395890 1433a0e1
	lsl      r3, r3, #0x10            ; 02395894 0338a0e1
	orr      r5, r5, r3, lsr #16      ; 02395898 235885e1
	mvn      r3, fp                   ; 0239589C 0b30e0e1
	lsl      r3, r3, #0x10            ; 023958A0 0338a0e1
	and      r2, r2, r3, lsr #16      ; 023958A4 232802e0
	strh     r2, [r1, #0x82]          ; 023958A8 b228c1e1
	ldr      r1, [sp, #4]             ; 023958AC 04109de5
	ldrh     r4, [r8, #0x86]          ; 023958B0 b648d8e1
	add      r2, r8, r1, lsl #3       ; 023958B4 812188e0
	and      r1, r4, r3, lsr #16      ; 023958B8 231804e0
	strh     r1, [r8, #0x86]          ; 023958BC b618c8e1
	mov      r1, #0                   ; 023958C0 0010a0e3
	str      r1, [r2, #0x738]         ; 023958C4 381782e5
	mov      r4, #6                   ; 023958C8 0640a0e3
	str      r1, [r2, #0x73c]         ; 023958CC 3c1782e5
	mov      r2, r4                   ; 023958D0 0420a0e1
	bl       #0x33ae6b4               ; 023958D4 766340eb
	ldr      r0, [sp, #0x14]          ; 023958D8 14009de5
	bl       #0x33ae3e0               ; 023958DC bf6240eb
	cmp      sl, #1                   ; 023958E0 01005ae3
	bne      .loc_02395944            ; 023958E4 1600001a
	bl       #0x33b7854               ; 023958E8 d98740eb
	mov      r2, r4                   ; 023958EC 0420a0e1
	mov      r4, r0                   ; 023958F0 0040a0e1
	mov      r0, #8                   ; 023958F4 0800a0e3
	strh     r0, [r4]                 ; 023958F8 b000c4e1
	mov      r0, #0                   ; 023958FC 0000a0e3
	strh     r0, [r4, #2]             ; 02395900 b200c4e1
	mov      r0, #9                   ; 02395904 0900a0e3
	strh     r0, [r4, #8]             ; 02395908 b800c4e1
	ldr      r0, [sp, #8]             ; 0239590C 08009de5
	add      r1, r4, #0xa             ; 02395910 0a1084e2
	strh     r0, [r4, #0x12]          ; 02395914 b201c4e1
	ldr      r0, [sp, #4]             ; 02395918 04009de5
	strh     r0, [r4, #0x10]          ; 0239591C b001c4e1
	add      r0, sp, #0x18            ; 02395920 18008de2
	bl       #0x33ae748               ; 02395924 876340eb
	ldrh     r1, [r8, #0x30]          ; 02395928 b013d8e1
	mov      r0, r4                   ; 0239592C 0400a0e1
	strh     r1, [r4, #0x2c]          ; 02395930 bc12c4e1
	ldrh     r1, [r8, #0x32]          ; 02395934 b213d8e1
	strh     r1, [r4, #0x2e]          ; 02395938 be12c4e1
	bl       #0x33b7808               ; 0239593C b18740eb
	b        .loc_02395958            ; 02395940 040000ea
.loc_02395944:
	lsl      r1, r7, #0x10            ; 02395944 0718a0e1
	mov      r0, #1                   ; 02395948 0100a0e3
	lsr      r1, r1, #0x10            ; 0239594C 2118a0e1
	add      r2, sp, #0x18            ; 02395950 18208de2
	bl       Sub_023959A4             ; 02395954 120000eb
.loc_02395958:
	cmp      r6, #0                   ; 02395958 000056e3
	beq      .loc_02395974            ; 0239595C 0400000a
	lsl      r0, fp, #0x10            ; 02395960 0b08a0e1
	lsr      r0, r0, #0x10            ; 02395964 2008a0e1
	bl       Sub_023986C0             ; 02395968 540b00eb
	b        .loc_02395974            ; 0239596C 000000ea
.loc_02395970:
	bl       #0x33ae3e0               ; 02395970 9a6240eb
.loc_02395974:
	add      r7, r7, #1               ; 02395974 017087e2
.loc_02395978:
	cmp      r7, #0x10                ; 02395978 100057e3
	blt      .loc_023957A4            ; 0239597C 88ffffba
.loc_02395980:
	ldr      r0, [sp]                 ; 02395980 00009de5
	cmp      r0, #0                   ; 02395984 000050e3
	strhne   r5, [r0]                 ; 02395988 b050c011
	mov      r0, #1                   ; 0239598C 0100a0e3
.loc_02395990:
	add      sp, sp, #0x224           ; 02395990 89df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02395994 f04fbde8
	bx       lr                       ; 02395998 1eff2fe1
	.word    0x027F87B4          ; 0239599C
	.word    0x00000302          ; 023959A0


Sub_023959A4::
; Leaf function (calls nothing)
; arm at 0x023959A4, 0xC4 bytes
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 023959A4 f0412de9
	ldr      r3, [pc, #0xb0]          ; 023959A8 b0309fe5
	mov      r8, r0                   ; 023959AC 0080a0e1
	ldr      r5, [r3, #0x550]         ; 023959B0 505593e5
	mov      r7, r1                   ; 023959B4 0170a0e1
	mov      r6, r2                   ; 023959B8 0260a0e1
	bl       #0x33b7854               ; 023959BC a48740eb
	mov      r4, r0                   ; 023959C0 0040a0e1
	mov      r0, #0                   ; 023959C4 0000a0e3
	strh     r0, [r4, #2]             ; 023959C8 b200c4e1
	cmp      r8, #0                   ; 023959CC 000058e3
	mov      r1, #0x1a                ; 023959D0 1a10a0e3
	mov      r2, #6                   ; 023959D4 0620a0e3
	beq      .loc_02395A14            ; 023959D8 0d00000a
	mov      r0, #8                   ; 023959DC 0800a0e3
	strh     r0, [r4]                 ; 023959E0 b000c4e1
	strh     r1, [r4, #8]             ; 023959E4 b810c4e1
	ldr      r0, [pc, #0x74]          ; 023959E8 74009fe5
	add      r1, r4, #0xa             ; 023959EC 0a1084e2
	strh     r0, [r4, #0x12]          ; 023959F0 b201c4e1
	strh     r7, [r4, #0x10]          ; 023959F4 b071c4e1
	mov      r0, r6                   ; 023959F8 0600a0e1
	bl       #0x33ae748               ; 023959FC 516340eb
	ldrh     r0, [r5, #0x30]          ; 02395A00 b003d5e1
	strh     r0, [r4, #0x2c]          ; 02395A04 bc02c4e1
	ldrh     r0, [r5, #0x32]          ; 02395A08 b203d5e1
	strh     r0, [r4, #0x2e]          ; 02395A0C be02c4e1
	b        .loc_02395A50            ; 02395A10 0e0000ea
.loc_02395A14:
	mov      r0, #0xc                 ; 02395A14 0c00a0e3
	strh     r0, [r4]                 ; 02395A18 b000c4e1
	ldr      r0, [pc, #0x40]          ; 02395A1C 40009fe5
	strh     r1, [r4, #8]             ; 02395A20 b810c4e1
	strh     r0, [r4, #0xc]           ; 02395A24 bc00c4e1
	add      r0, r5, #0x100           ; 02395A28 010c85e2
	ldrh     r1, [r0, #0x88]          ; 02395A2C b818d0e1
	mov      r0, r6                   ; 02395A30 0600a0e1
	strh     r1, [r4, #0xa]           ; 02395A34 ba10c4e1
	add      r1, r4, #0x10            ; 02395A38 101084e2
	bl       #0x33ae748               ; 02395A3C 416340eb
	ldrh     r0, [r5, #0x30]          ; 02395A40 b003d5e1
	strh     r0, [r4, #0x16]          ; 02395A44 b601c4e1
	ldrh     r0, [r5, #0x32]          ; 02395A48 b203d5e1
	strh     r0, [r4, #0x18]          ; 02395A4C b801c4e1
.loc_02395A50:
	mov      r0, r4                   ; 02395A50 0400a0e1
	bl       #0x33b7808               ; 02395A54 6b8740eb
	pop      {r4, r5, r6, r7, r8, lr} ; 02395A58 f041bde8
	bx       lr                       ; 02395A5C 1eff2fe1
	.word    0x027F87B4          ; 02395A60
	.word    0x0000F001          ; 02395A64


Sub_02395A68::
; Leaf function (calls nothing)
; arm at 0x02395A68, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02395A68 f8402de9
	mov      r7, r0                   ; 02395A6C 0070a0e1
	mov      r6, r1                   ; 02395A70 0160a0e1
	mov      r5, r2                   ; 02395A74 0250a0e1
	mov      r4, r3                   ; 02395A78 0340a0e1
	bl       #0x33b7854               ; 02395A7C 748740eb
	mov      r1, #0xd                 ; 02395A80 0d10a0e3
	strh     r1, [r0]                 ; 02395A84 b010c0e1
	mov      r1, #1                   ; 02395A88 0110a0e3
	strh     r1, [r0, #2]             ; 02395A8C b210c0e1
	strh     r7, [r0, #4]             ; 02395A90 b470c0e1
	strh     r6, [r0, #6]             ; 02395A94 b660c0e1
	strh     r5, [r0, #8]             ; 02395A98 b850c0e1
	strh     r4, [r0, #0xa]           ; 02395A9C ba40c0e1
	bl       #0x33b7808               ; 02395AA0 588740eb
	pop      {r3, r4, r5, r6, r7, lr} ; 02395AA4 f840bde8
	bx       lr                       ; 02395AA8 1eff2fe1


Sub_02395AAC::
; Leaf function (calls nothing)
; arm at 0x02395AAC, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02395AAC f8402de9
	mov      r7, r0                   ; 02395AB0 0070a0e1
	mov      r6, r1                   ; 02395AB4 0160a0e1
	mov      r5, r2                   ; 02395AB8 0250a0e1
	mov      r4, r3                   ; 02395ABC 0340a0e1
	bl       #0x33b7854               ; 02395AC0 638740eb
	mov      r1, #0x25                ; 02395AC4 2510a0e3
	strh     r1, [r0]                 ; 02395AC8 b010c0e1
	mov      r1, #1                   ; 02395ACC 0110a0e3
	strh     r1, [r0, #2]             ; 02395AD0 b210c0e1
	strh     r7, [r0, #4]             ; 02395AD4 b470c0e1
	strh     r6, [r0, #6]             ; 02395AD8 b660c0e1
	strh     r5, [r0, #8]             ; 02395ADC b850c0e1
	strh     r4, [r0, #0xa]           ; 02395AE0 ba40c0e1
	bl       #0x33b7808               ; 02395AE4 478740eb
	pop      {r3, r4, r5, r6, r7, lr} ; 02395AE8 f840bde8
	bx       lr                       ; 02395AEC 1eff2fe1


Sub_02395AF0::
; Uses multiply instructions
; Contains a loop
; arm at 0x02395AF0, 0x384 bytes
; calls: Sub_023986C0, Sub_023971F0, Sub_02399274, Sub_0239193C, Sub_02396A64, Sub_023938D4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02395AF0 f04f2de9
	sub      sp, sp, #0x20c           ; 02395AF4 83df4de2
	ldr      r1, [pc, #0x368]         ; 02395AF8 68139fe5
	mov      sl, r0                   ; 02395AFC 00a0a0e1
	ldr      r0, [sl, #4]             ; 02395B00 04009ae5
	ldr      r8, [r1, #0x550]         ; 02395B04 508591e5
	str      r0, [sp, #8]             ; 02395B08 08008de5
	ldr      r0, [sl, #0xc]           ; 02395B0C 0c009ae5
	ldrh     r1, [r8, #0x9c]          ; 02395B10 bc19d8e1
	str      r0, [sp, #4]             ; 02395B14 04008de5
	ldr      r5, [sl, #8]             ; 02395B18 08509ae5
	ldr      r6, [sl, #0x10]          ; 02395B1C 10609ae5
	ldr      r0, [pc, #0x344]         ; 02395B20 44039fe5
	cmp      r1, #0                   ; 02395B24 000051e3
	mov      r4, #1                   ; 02395B28 0140a0e3
	mov      fp, #0xa                 ; 02395B2C 0ab0a0e3
	mov      r7, #0                   ; 02395B30 0070a0e3
	bne      .loc_02395B80            ; 02395B34 1100001a
	ldrh     r1, [r8, #0x3c]          ; 02395B38 bc13d8e1
	add      r1, r1, #0x1f            ; 02395B3C 1f1081e2
	bic      r1, r1, #0x1f            ; 02395B40 1f10c1e3
	cmp      r6, r1                   ; 02395B44 010056e1
	add      r1, r8, #0x100           ; 02395B48 011c88e2
	ldrh     r1, [r1, #0x88]          ; 02395B4C b818d1e1
	movlo    r7, #6                   ; 02395B50 0670a033
	cmp      r1, #0                   ; 02395B54 000051e3
	ldrheq   r2, [r8, #0x3e]          ; 02395B58 be23d801
	ldrheq   r1, [r8, #0xf8]          ; 02395B5C b81fd801
	addeq    r2, r2, #0xc             ; 02395B60 0c208202
	muleq    r1, r2, r1               ; 02395B64 92010100
	addeq    r1, r1, #0x29            ; 02395B68 29108102
	ldrhne   r1, [r8, #0x3e]          ; 02395B6C be13d811
	addne    r1, r1, #0x51            ; 02395B70 51108112
	bic      r1, r1, #0x1f            ; 02395B74 1f10c1e3
	cmp      r5, r1                   ; 02395B78 010055e1
	movlo    r7, #6                   ; 02395B7C 0670a033
.loc_02395B80:
	ldrh     r1, [r8, #0xe6]          ; 02395B80 b61ed8e1
	cmp      r1, #2                   ; 02395B84 020051e3
	bne      .loc_02395BAC            ; 02395B88 0700001a
	add      r0, r0, #0x1000          ; 02395B8C 010a80e2
	ldr      r1, [r0, #0x54c]         ; 02395B90 4c1590e5
	add      r0, r8, #0x100           ; 02395B94 010c88e2
	ldrh     r1, [r1, #0x46]          ; 02395B98 b614d1e1
	ldrh     r0, [r0, #0xf6]          ; 02395B9C b60fd0e1
	lsl      r1, r4, r1               ; 02395BA0 1411a0e1
	tst      r0, r1, asr #1           ; 02395BA4 c10010e1
	moveq    r7, #6                   ; 02395BA8 0670a003
.loc_02395BAC:
	cmp      r7, #0                   ; 02395BAC 000057e3
	beq      .loc_02395BC8            ; 02395BB0 0400000a
	bl       #0x33b7854               ; 02395BB4 268740eb
	mov      r1, #0xe                 ; 02395BB8 0e10a0e3
	strh     r1, [r0]                 ; 02395BBC b010c0e1
	strh     r7, [r0, #2]             ; 02395BC0 b270c0e1
	b        .loc_02395E54            ; 02395BC4 a20000ea
.loc_02395BC8:
	ldr      r0, [r8, #0xc]           ; 02395BC8 0c0098e5
	cmp      r0, #0                   ; 02395BCC 000050e3
	mov      r0, #0                   ; 02395BD0 0000a0e3
	strne    r0, [r8, #0xc]           ; 02395BD4 0c008815
	movne    r0, #1                   ; 02395BD8 0100a013
	cmp      r0, #0                   ; 02395BDC 000050e3
	beq      .loc_02395BEC            ; 02395BE0 0100000a
	ldr      r0, [pc, #0x284]         ; 02395BE4 84029fe5
	bl       Sub_023986C0             ; 02395BE8 b40a00eb
.loc_02395BEC:
	bl       Sub_023971F0             ; 02395BEC 7f0500eb
	bl       #0x33ae3cc               ; 02395BF0 f56140eb
	str      r0, [sp]                 ; 02395BF4 00008de5
	add      r0, sl, #0x14            ; 02395BF8 14008ae2
	mov      r1, #0                   ; 02395BFC 0010a0e3
	bl       Sub_02399274             ; 02395C00 9b0d00eb
	ldr      r0, [pc, #0x25c]         ; 02395C04 5c029fe5
	ldr      r7, [sl, #0x30]          ; 02395C08 30709ae5
	ldr      sb, [r0, #0x550]         ; 02395C0C 509590e5
	ldrh     r0, [sb]                 ; 02395C10 b000d9e1
	cmp      r0, #9                   ; 02395C14 090050e3
	cmpne    r0, #0xa                 ; 02395C18 0a005013
	beq      .loc_02395CEC            ; 02395C1C 3200000a
	bl       #0x33ae3cc               ; 02395C20 e96140eb
	tst      r7, #4                   ; 02395C24 040017e3
	ldrhne   r1, [sl, #0x38]          ; 02395C28 b813da11
	ldrheq   r1, [sb, #0x5c]          ; 02395C2C bc15d901
	lsl      r1, r1, #0x10            ; 02395C30 0118a0e1
	lsrs     r1, r1, #0x10            ; 02395C34 2118b0e1
	moveq    r1, #0x10                ; 02395C38 1010a003
	tst      r7, #1                   ; 02395C3C 010017e3
	ldrhne   r2, [sl, #0x34]          ; 02395C40 b423da11
	ldrheq   r2, [sb, #0x58]          ; 02395C44 b825d901
	lsl      r2, r2, #0x10            ; 02395C48 0228a0e1
	lsrs     r3, r2, #0x10            ; 02395C4C 2238b0e1
	moveq    r3, #0x10                ; 02395C50 1030a003
	cmp      r3, r1                   ; 02395C54 010053e1
	movhi    r3, r1                   ; 02395C58 0130a081
	tst      r7, #2                   ; 02395C5C 020017e3
	ldrhne   r2, [sl, #0x36]          ; 02395C60 b623da11
	ldrheq   r2, [sb, #0x5a]          ; 02395C64 ba25d901
	lsl      r2, r2, #0x10            ; 02395C68 0228a0e1
	lsrs     ip, r2, #0x10            ; 02395C6C 22c8b0e1
	add      r2, sb, #0x700           ; 02395C70 072c89e2
	strh     r1, [r2, #0xc4]          ; 02395C74 b41cc2e1
	moveq    ip, #0x10                ; 02395C78 10c0a003
	cmp      ip, r1                   ; 02395C7C 01005ce1
	strh     r3, [r2, #0xc0]          ; 02395C80 b03cc2e1
	movhi    ip, r1                   ; 02395C84 01c0a081
	strh     ip, [r2, #0xc2]          ; 02395C88 b2ccc2e1
	ldrsh    r2, [sb, #0x62]          ; 02395C8C f226d9e1
	cmp      r2, r1                   ; 02395C90 010052e1
	strhgt   r1, [sb, #0x62]          ; 02395C94 b216c9c1
	tst      r7, #0x200               ; 02395C98 020c17e3
	ldrhne   r2, [sl, #0x3a]          ; 02395C9C ba23da11
	add      r1, sb, #0x700           ; 02395CA0 071c89e2
	ldrheq   r2, [sb, #0x98]          ; 02395CA4 b829d901
	tst      r7, #0x400               ; 02395CA8 010b17e3
	strh     r2, [r1, #0xca]          ; 02395CAC ba2cc1e1
	ldrbne   r2, [sl, #0x3c]          ; 02395CB0 3c20da15
	add      r1, sb, #0x700           ; 02395CB4 071c89e2
	ldrheq   r2, [sb, #0x92]          ; 02395CB8 b229d901
	tst      r7, #0x800               ; 02395CBC 020b17e3
	strh     r2, [r1, #0xc6]          ; 02395CC0 b62cc1e1
	ldrbne   r2, [sl, #0x3d]          ; 02395CC4 3d20da15
	add      r1, sb, #0x700           ; 02395CC8 071c89e2
	ldrheq   r2, [sb, #0x94]          ; 02395CCC b429d901
	tst      r7, #0x1000              ; 02395CD0 010a17e3
	strh     r2, [r1, #0xc8]          ; 02395CD4 b82cc1e1
	ldrbne   r2, [sl, #0x3e]          ; 02395CD8 3e20da15
	add      r1, sb, #0x700           ; 02395CDC 071c89e2
	ldrheq   r2, [sb, #0x9a]          ; 02395CE0 ba29d901
	strh     r2, [r1, #0xcc]          ; 02395CE4 bc2cc1e1
	bl       #0x33ae3e0               ; 02395CE8 bc6140eb
.loc_02395CEC:
	ldrh     r0, [r8]                 ; 02395CEC b000d8e1
	add      r0, r0, #0xf9            ; 02395CF0 f90080e2
	add      r0, r0, #0xff00          ; 02395CF4 ff0c80e2
	lsl      r0, r0, #0x10            ; 02395CF8 0008a0e1
	lsr      r0, r0, #0x10            ; 02395CFC 2008a0e1
	cmp      r0, #1                   ; 02395D00 010050e3
	bhi      .loc_02395E38            ; 02395D04 4b00008a
	mov      r7, #0                   ; 02395D08 0070a0e3
	strh     r7, [r8, #0x84]          ; 02395D0C b478c8e1
	strh     r7, [r8, #0x5e]          ; 02395D10 be75c8e1
	strh     r4, [r8, #0x60]          ; 02395D14 b046c8e1
	strh     r7, [r8, #0x88]          ; 02395D18 b878c8e1
	strh     r7, [r8, #0x9e]          ; 02395D1C be79c8e1
	mov      r0, #0x3c                ; 02395D20 3c00a0e3
	strh     r0, [r8, #0xa0]          ; 02395D24 b00ac8e1
	str      r7, [r8, #0x734]         ; 02395D28 347788e5
	strh     r7, [r8, #0x8c]          ; 02395D2C bc78c8e1
	strh     r7, [r8, #0x8e]          ; 02395D30 be78c8e1
	strh     r7, [r8, #0x90]          ; 02395D34 b079c8e1
	ldr      r0, [sp, #8]             ; 02395D38 08009de5
	strh     r7, [r8, #0x66]          ; 02395D3C b676c8e1
	str      r0, [r8, #0x74]          ; 02395D40 740088e5
	strh     r5, [r8, #0x72]          ; 02395D44 b257c8e1
	add      r0, r0, r5               ; 02395D48 050080e0
	str      r0, [r8, #0x78]          ; 02395D4C 780088e5
	ldr      r0, [sp, #4]             ; 02395D50 04009de5
	strh     r7, [r8, #0x70]          ; 02395D54 b077c8e1
	str      r0, [r8, #0x7c]          ; 02395D58 7c0088e5
	strh     r6, [r8, #0x80]          ; 02395D5C b068c8e1
	strh     r7, [r8, #0x62]          ; 02395D60 b276c8e1
	strh     r7, [r8, #0x64]          ; 02395D64 b476c8e1
	strh     r7, [r8, #0x68]          ; 02395D68 b876c8e1
	strh     r7, [r8, #0x6a]          ; 02395D6C ba76c8e1
	rsb      r0, r4, #0x10000         ; 02395D70 010864e2
	strh     r0, [r8, #0xbe]          ; 02395D74 be0bc8e1
	strh     r4, [r8, #0xc0]          ; 02395D78 b04cc8e1
	bl       #0x33ad924               ; 02395D7C e85e40eb
	orr      r1, r1, #0               ; 02395D80 001081e3
	orr      r2, r0, r4               ; 02395D84 042080e1
.loc_02395D88:
	add      r0, r8, r7, lsl #3       ; 02395D88 870188e0
	str      r2, [r0, #0x738]         ; 02395D8C 382780e5
	add      r7, r7, #1               ; 02395D90 017087e2
	str      r1, [r0, #0x73c]         ; 02395D94 3c1780e5
	cmp      r7, #0x10                ; 02395D98 100057e3
	blt      .loc_02395D88            ; 02395D9C f9ffffba
	bl       Sub_0239193C             ; 02395DA0 e5eeffeb
	mov      r0, #0                   ; 02395DA4 0000a0e3
	strh     r0, [r8, #0xce]          ; 02395DA8 be0cc8e1
	bl       Sub_02396A64             ; 02395DAC 2c0300eb
	ldrh     r0, [r8]                 ; 02395DB0 b000d8e1
	cmp      r0, #8                   ; 02395DB4 080050e3
	strheq   fp, [r8]                 ; 02395DB8 b0b0c801
	beq      .loc_02395DCC            ; 02395DBC 0200000a
	cmp      r0, #7                   ; 02395DC0 070050e3
	moveq    r0, #9                   ; 02395DC4 0900a003
	strheq   r0, [r8]                 ; 02395DC8 b000c801
.loc_02395DCC:
	bl       #0x33b7854               ; 02395DCC a08640eb
	mov      r1, #0xe                 ; 02395DD0 0e10a0e3
	strh     r1, [r0]                 ; 02395DD4 b010c0e1
	mov      r1, #0                   ; 02395DD8 0010a0e3
	strh     r1, [r0, #2]             ; 02395DDC b210c0e1
	strh     fp, [r0, #4]             ; 02395DE0 b4b0c0e1
	bl       #0x33b7808               ; 02395DE4 878640eb
	ldr      r0, [sp]                 ; 02395DE8 00009de5
	str      r4, [r8, #0xc]           ; 02395DEC 0c4088e5
	bl       #0x33ae3e0               ; 02395DF0 7a6140eb
	add      r0, sp, #0xc             ; 02395DF4 0c008de2
	mov      r1, r4                   ; 02395DF8 0410a0e1
	bl       Sub_023938D4             ; 02395DFC b4f6ffeb
	mov      r5, r0                   ; 02395E00 0050a0e1
	ldrh     r0, [r5, #4]             ; 02395E04 b400d5e1
	cmp      r0, #0                   ; 02395E08 000050e3
	beq      .loc_02395E5C            ; 02395E0C 1200000a
	bl       #0x33b7854               ; 02395E10 8f8640eb
	mov      r1, #0xe                 ; 02395E14 0e10a0e3
	strh     r1, [r0]                 ; 02395E18 b010c0e1
	strh     r4, [r0, #2]             ; 02395E1C b240c0e1
	add      r1, fp, #0x20c           ; 02395E20 831f8be2
	strh     r1, [r0, #4]             ; 02395E24 b410c0e1
	ldrh     r1, [r5, #4]             ; 02395E28 b410d5e1
	strh     r1, [r0, #6]             ; 02395E2C b610c0e1
	bl       #0x33b7808               ; 02395E30 748640eb
	b        .loc_02395E5C            ; 02395E34 080000ea
.loc_02395E38:
	ldr      r0, [sp]                 ; 02395E38 00009de5
	bl       #0x33ae3e0               ; 02395E3C 676140eb
	bl       #0x33b7854               ; 02395E40 838640eb
	mov      r1, #0xe                 ; 02395E44 0e10a0e3
	strh     r1, [r0]                 ; 02395E48 b010c0e1
	mov      r1, #3                   ; 02395E4C 0310a0e3
	strh     r1, [r0, #2]             ; 02395E50 b210c0e1
.loc_02395E54:
	strh     fp, [r0, #4]             ; 02395E54 b4b0c0e1
	bl       #0x33b7808               ; 02395E58 6a8640eb
.loc_02395E5C:
	add      sp, sp, #0x20c           ; 02395E5C 83df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02395E60 f04fbde8
	bx       lr                       ; 02395E64 1eff2fe1
	.word    0x027F87B4          ; 02395E68
	.word    0x027F77B4          ; 02395E6C
	.word    0x0000FFFF          ; 02395E70


Sub_02395E74::
; General logic (not yet identified)
; arm at 0x02395E74, 0x140 bytes
; calls: Sub_02398224
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02395E74 f04f2de9
	sub      sp, sp, #0x14            ; 02395E78 14d04de2
	ldr      r1, [pc, #0x128]         ; 02395E7C 28119fe5
	ldr      r2, [r0, #0x10]          ; 02395E80 102090e5
	ldr      sl, [r1, #0x550]         ; 02395E84 50a591e5
	ldr      r5, [r0, #8]             ; 02395E88 085090e5
	add      r4, sl, #0x100           ; 02395E8C 014c8ae2
	ldr      r3, [r0, #0x14]          ; 02395E90 143090e5
	ldrh     r8, [r4, #0x88]          ; 02395E94 b888d4e1
	lsl      r1, r5, #0x10            ; 02395E98 0518a0e1
	ldrh     sb, [r4, #0x82]          ; 02395E9C b298d4e1
	ldr      fp, [r0, #4]             ; 02395EA0 04b090e5
	ldr      r5, [r0, #0xc]           ; 02395EA4 0c5090e5
	cmp      r8, #0                   ; 02395EA8 000058e3
	ldr      r6, [r0, #0x18]          ; 02395EAC 186090e5
	ldr      r7, [r0, #0x1c]          ; 02395EB0 1c7090e5
	lsl      r2, r2, #0x10            ; 02395EB4 0228a0e1
	lsr      r0, r2, #0x10            ; 02395EB8 2208a0e1
	str      r0, [sp, #0x10]          ; 02395EBC 10008de5
	ldr      r0, [sl, #0xc]           ; 02395EC0 0c009ae5
	movne    r5, #1                   ; 02395EC4 0150a013
	cmp      r0, #0                   ; 02395EC8 000050e3
	lsl      r3, r3, #0x10            ; 02395ECC 0338a0e1
	lsr      r4, r1, #0x10            ; 02395ED0 2148a0e1
	lsr      r1, r3, #0x10            ; 02395ED4 2318a0e1
	moveq    r8, #3                   ; 02395ED8 0380a003
	beq      .loc_02395F0C            ; 02395EDC 0a00000a
	tst      r5, sb                   ; 02395EE0 090015e1
	moveq    r8, #0                   ; 02395EE4 0080a003
	beq      .loc_02395F0C            ; 02395EE8 0700000a
	str      fp, [sp]                 ; 02395EEC 00b08de5
	stmib    sp, {r4, r6}             ; 02395EF0 50008de9
	ldr      r2, [sp, #0x10]          ; 02395EF4 10209de5
	mov      r0, sb                   ; 02395EF8 0900a0e1
	mov      r3, r5                   ; 02395EFC 0530a0e1
	str      r7, [sp, #0xc]           ; 02395F00 0c708de5
	bl       Sub_02398224             ; 02395F04 c60800eb
	mov      r8, r0                   ; 02395F08 0080a0e1
.loc_02395F0C:
	cmp      r8, #2                   ; 02395F0C 020058e3
	beq      .loc_02395FA0            ; 02395F10 2200000a
	bl       #0x33b7854               ; 02395F14 4e8640eb
	mov      r1, #0x81                ; 02395F18 8110a0e3
	strh     r1, [r0]                 ; 02395F1C b010c0e1
	strh     r8, [r0, #2]             ; 02395F20 b280c0e1
	mov      r1, #0x14                ; 02395F24 1410a0e3
	strh     r1, [r0, #8]             ; 02395F28 b810c0e1
	ldr      r1, [sp, #0x10]          ; 02395F2C 10109de5
	cmp      r8, #0xa                 ; 02395F30 0a0058e3
	strh     r1, [r0, #0xa]           ; 02395F34 ba10c0e1
	and      r1, r5, sb               ; 02395F38 091005e0
	strh     r5, [r0, #0xc]           ; 02395F3C bc50c0e1
	movne    r1, #0                   ; 02395F40 0010a013
	strh     r1, [r0, #0xe]           ; 02395F44 be10c0e1
	mov      r1, #0                   ; 02395F48 0010a0e3
	strh     r1, [r0, #0x10]          ; 02395F4C b011c0e1
	strh     r4, [r0, #0x18]          ; 02395F50 b841c0e1
	str      fp, [r0, #0x14]          ; 02395F54 14b080e5
	str      r6, [r0, #0x1c]          ; 02395F58 1c6080e5
	ldr      r1, [pc, #0x4c]          ; 02395F5C 4c109fe5
	str      r7, [r0, #0x20]          ; 02395F60 207080e5
	strh     r1, [r0, #0x1a]          ; 02395F64 ba11c0e1
	add      r1, sl, #0x100           ; 02395F68 011c8ae2
	ldrh     r1, [r1, #0x88]          ; 02395F6C b818d1e1
	ldrh     r2, [sl, #0x30]          ; 02395F70 b023dae1
	cmp      r1, #0                   ; 02395F74 000051e3
	ldrh     r3, [sl, #0x32]          ; 02395F78 b233dae1
	moveq    r1, r2                   ; 02395F7C 0210a001
	movne    r1, r3                   ; 02395F80 0310a011
	strh     r1, [r0, #0x24]          ; 02395F84 b412c0e1
	add      r1, sl, #0x100           ; 02395F88 011c8ae2
	ldrh     r1, [r1, #0x88]          ; 02395F8C b818d1e1
	cmp      r1, #0                   ; 02395F90 000051e3
	movne    r3, r2                   ; 02395F94 0230a011
	strh     r3, [r0, #0x26]          ; 02395F98 b632c0e1
	bl       #0x33b7808               ; 02395F9C 198640eb
.loc_02395FA0:
	add      sp, sp, #0x14            ; 02395FA0 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02395FA4 f04fbde8
	bx       lr                       ; 02395FA8 1eff2fe1
	.word    0x027F87B4          ; 02395FAC
	.word    0x0000FFFF          ; 02395FB0


Sub_02395FB4::
; Contains a loop
; arm at 0x02395FB4, 0x11C bytes
; calls: Sub_02398378, Thunk_02396A50, Sub_023918E4, Sub_023938D4, Sub_023960D0, Sub_0239359C, Sub_023986C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02395FB4 f8402de9
	sub      sp, sp, #0x200           ; 02395FB8 02dc4de2
	ldr      r0, [pc, #0x100]         ; 02395FBC 00019fe5
	mov      r4, #0                   ; 02395FC0 0040a0e3
	ldr      r7, [r0, #0x550]         ; 02395FC4 507590e5
	mov      r5, r4                   ; 02395FC8 0450a0e1
	ldrh     r0, [r7]                 ; 02395FCC b000d7e1
	cmp      r0, #9                   ; 02395FD0 090050e3
	cmpne    r0, #0xa                 ; 02395FD4 0a005013
	beq      .loc_02395FF4            ; 02395FD8 0500000a
	bl       #0x33b7854               ; 02395FDC 1c8640eb
	mov      r1, #0x10                ; 02395FE0 1010a0e3
	strh     r1, [r0]                 ; 02395FE4 b010c0e1
	mov      r1, #3                   ; 02395FE8 0310a0e3
	strh     r1, [r0, #2]             ; 02395FEC b210c0e1
	b        .loc_023960B4            ; 02395FF0 2f0000ea
.loc_02395FF4:
	bl       #0x33ae3cc               ; 02395FF4 f46040eb
	ldr      r1, [r7, #0xc]           ; 02395FF8 0c1097e5
	mov      r6, r0                   ; 02395FFC 0060a0e1
	cmp      r1, #1                   ; 02396000 010051e3
	bne      .loc_02396018            ; 02396004 0300001a
	ldr      r1, [pc, #0xb8]          ; 02396008 b8109fe5
	mov      r0, #0                   ; 0239600C 0000a0e3
	bl       Sub_02398378             ; 02396010 d80800eb
	mov      r5, #1                   ; 02396014 0150a0e3
.loc_02396018:
	str      r4, [r7, #0xc]           ; 02396018 0c4087e5
	bl       Thunk_02396A50           ; 0239601C 8b0200eb
	bl       Sub_023918E4             ; 02396020 2feeffeb
	ldrh     r0, [r7]                 ; 02396024 b000d7e1
	cmp      r0, #0xa                 ; 02396028 0a0050e3
	moveq    r0, #8                   ; 0239602C 0800a003
	strheq   r0, [r7]                 ; 02396030 b000c701
	beq      .loc_02396044            ; 02396034 0200000a
	cmp      r0, #9                   ; 02396038 090050e3
	moveq    r0, #7                   ; 0239603C 0700a003
	strheq   r0, [r7]                 ; 02396040 b000c701
.loc_02396044:
	mov      r0, r6                   ; 02396044 0600a0e1
	bl       #0x33ae3e0               ; 02396048 e46040eb
	add      r6, sp, #0               ; 0239604C 00608de2
	mov      r1, #0                   ; 02396050 0010a0e3
	mov      r0, r6                   ; 02396054 0600a0e1
	bl       Sub_023938D4             ; 02396058 1df6ffeb
	ldrh     r1, [r0, #4]             ; 0239605C b410d0e1
	cmp      r1, #0                   ; 02396060 000051e3
	beq      .loc_02396074            ; 02396064 0200000a
	ldr      r0, [pc, #0x5c]          ; 02396068 5c009fe5
.loc_0239606C:
	bl       Sub_023960D0             ; 0239606C 170000eb
	b        .loc_023960B8            ; 02396070 100000ea
.loc_02396074:
	mov      r0, r6                   ; 02396074 0600a0e1
	mov      r1, #7                   ; 02396078 0710a0e3
	bl       Sub_0239359C             ; 0239607C 46f5ffeb
	ldrh     r1, [r0, #4]             ; 02396080 b410d0e1
	cmp      r1, #0                   ; 02396084 000051e3
	beq      .loc_02396094            ; 02396088 0100000a
	mov      r0, #0x104               ; 0239608C 410fa0e3
	b        .loc_0239606C            ; 02396090 f5ffffea
.loc_02396094:
	cmp      r5, #0                   ; 02396094 000055e3
	beq      .loc_023960A4            ; 02396098 0100000a
	ldr      r0, [pc, #0x24]          ; 0239609C 24009fe5
	bl       Sub_023986C0             ; 023960A0 860900eb
.loc_023960A4:
	bl       #0x33b7854               ; 023960A4 ea8540eb
	mov      r1, #0x10                ; 023960A8 1010a0e3
	strh     r1, [r0]                 ; 023960AC b010c0e1
	strh     r4, [r0, #2]             ; 023960B0 b240c0e1
.loc_023960B4:
	bl       #0x33b7808               ; 023960B4 d38540eb
.loc_023960B8:
	add      sp, sp, #0x200           ; 023960B8 02dc8de2
	pop      {r3, r4, r5, r6, r7, lr} ; 023960BC f840bde8
	bx       lr                       ; 023960C0 1eff2fe1
	.word    0x027F87B4          ; 023960C4
	.word    0x0000FFFF          ; 023960C8
	.word    0x00000216          ; 023960CC


Sub_023960D0::
; Leaf function (calls nothing)
; arm at 0x023960D0, 0x34 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023960D0 38402de9
	mov      r5, r0                   ; 023960D4 0050a0e1
	mov      r4, r1                   ; 023960D8 0140a0e1
	bl       #0x33b7854               ; 023960DC dc8540eb
	mov      r1, #0x10                ; 023960E0 1010a0e3
	strh     r1, [r0]                 ; 023960E4 b010c0e1
	mov      r1, #1                   ; 023960E8 0110a0e3
	strh     r1, [r0, #2]             ; 023960EC b210c0e1
	strh     r5, [r0, #4]             ; 023960F0 b450c0e1
	strh     r4, [r0, #6]             ; 023960F4 b640c0e1
	bl       #0x33b7808               ; 023960F8 c28540eb
	pop      {r3, r4, r5, lr}         ; 023960FC 3840bde8
	bx       lr                       ; 02396100 1eff2fe1


Sub_02396104::
; Leaf function (calls nothing)
; arm at 0x02396104, 0x88 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02396104 f8402de9
	ldr      r1, [pc, #0x78]          ; 02396108 78109fe5
	ldr      r2, [r0, #8]             ; 0239610C 082090e5
	ldr      r4, [r1, #0x550]         ; 02396110 504591e5
	lsl      r5, r2, #0x10            ; 02396114 0258a0e1
	ldr      r6, [r0, #4]             ; 02396118 046090e5
	lsr      r7, r5, #0x10            ; 0239611C 2578a0e1
	bl       #0x33ae3cc               ; 02396120 a96040eb
	str      r6, [r4, #0xb0]          ; 02396124 b06084e5
	strh     r7, [r4, #0xb8]          ; 02396128 b87bc4e1
	add      r1, r6, r5, lsr #16      ; 0239612C 251886e0
	str      r1, [r4, #0xb4]          ; 02396130 b41084e5
	mov      r5, #0                   ; 02396134 0050a0e3
	strh     r5, [r4, #0xae]          ; 02396138 be5ac4e1
	str      r5, [r4, #0xa8]          ; 0239613C a85084e5
	strh     r5, [r4, #0xac]          ; 02396140 bc5ac4e1
	str      r5, [r4, #0x18]          ; 02396144 185084e5
	mov      r1, #0xb                 ; 02396148 0b10a0e3
	strh     r1, [r4]                 ; 0239614C b010c4e1
	mov      r6, r0                   ; 02396150 0060a0e1
	bl       #0x33b7854               ; 02396154 be8540eb
	mov      r1, #0x11                ; 02396158 1110a0e3
	strh     r1, [r0]                 ; 0239615C b010c0e1
	strh     r5, [r0, #2]             ; 02396160 b250c0e1
	mov      r1, #0xe                 ; 02396164 0e10a0e3
	strh     r1, [r0, #4]             ; 02396168 b410c0e1
	bl       #0x33b7808               ; 0239616C a58540eb
	mov      r1, #1                   ; 02396170 0110a0e3
	mov      r0, r6                   ; 02396174 0600a0e1
	str      r1, [r4, #0x10]          ; 02396178 101084e5
	bl       #0x33ae3e0               ; 0239617C 976040eb
	pop      {r3, r4, r5, r6, r7, lr} ; 02396180 f840bde8
	bx       lr                       ; 02396184 1eff2fe1
	.word    0x027F87B4          ; 02396188


Sub_0239618C::
; General logic (not yet identified)
; arm at 0x0239618C, 0xFC bytes
; calls: Sub_023933FC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239618C 70402de9
	sub      sp, sp, #0x230           ; 02396190 23de4de2
	ldr      r1, [pc, #0xe8]          ; 02396194 e8109fe5
	mov      r5, r0                   ; 02396198 0050a0e1
	ldr      r4, [r1, #0x550]         ; 0239619C 504591e5
	add      r0, r5, #4               ; 023961A0 040085e2
	add      r1, r4, #0xa2            ; 023961A4 a21084e2
	mov      r2, #6                   ; 023961A8 0620a0e3
	bl       #0x33ae748               ; 023961AC 656140eb
	ldr      r0, [r5, #0xc]           ; 023961B0 0c0095e5
	mov      r6, #0                   ; 023961B4 0060a0e3
	str      r0, [r4, #0xa8]          ; 023961B8 a80084e5
	ldr      r0, [r5, #0x10]          ; 023961BC 100095e5
	add      r1, sp, #0               ; 023961C0 00108de2
	strh     r0, [r4, #0xac]          ; 023961C4 bc0ac4e1
	mov      r0, #1                   ; 023961C8 0100a0e3
	str      r0, [r4, #0x18]          ; 023961CC 180084e5
	mov      r0, r6                   ; 023961D0 0600a0e1
	mov      r2, #0x30                ; 023961D4 3020a0e3
	bl       #0x33ae608               ; 023961D8 0a6140eb
	strh     r6, [sp]                 ; 023961DC b060cde1
	ldr      r1, [r5, #0x10]          ; 023961E0 101095e5
	mov      r6, #6                   ; 023961E4 0660a0e3
	strh     r1, [sp, #6]             ; 023961E8 b610cde1
	add      r0, r4, #0x100           ; 023961EC 010c84e2
	ldrh     r0, [r0, #0xec]          ; 023961F0 bc0ed0e1
	mov      r3, #0x14                ; 023961F4 1430a0e3
	cmp      r0, #2                   ; 023961F8 020050e3
	movne    r3, #0xa                 ; 023961FC 0a30a013
	add      r1, sp, #0x18            ; 02396200 18108de2
	mov      r2, r6                   ; 02396204 0620a0e1
	add      r0, r5, #4               ; 02396208 040085e2
	strb     r3, [sp, #0xe]           ; 0239620C 0e30cde5
	bl       #0x33ae748               ; 02396210 4c6140eb
	add      r1, sp, #0x1e            ; 02396214 1e108de2
	mov      r2, r6                   ; 02396218 0620a0e1
	add      r0, r4, #0xe0            ; 0239621C e00084e2
	bl       #0x33ae748               ; 02396220 486140eb
	ldr      r2, [r5, #0xc]           ; 02396224 0c2095e5
	add      r0, sp, #0x30            ; 02396228 30008de2
	add      r1, sp, #0               ; 0239622C 00108de2
	str      r2, [sp, #0x2c]          ; 02396230 2c208de5
	bl       Sub_023933FC             ; 02396234 70f4ffeb
	mov      r4, r0                   ; 02396238 0040a0e1
	bl       #0x33b7854               ; 0239623C 848540eb
	mov      r1, #0x12                ; 02396240 1210a0e3
	strh     r1, [r0]                 ; 02396244 b010c0e1
	ldrh     r1, [r4, #4]             ; 02396248 b410d4e1
	cmp      r1, #0                   ; 0239624C 000051e3
	moveq    r1, #0                   ; 02396250 0010a003
	movne    r1, #1                   ; 02396254 0110a013
	strh     r1, [r0, #2]             ; 02396258 b210c0e1
	ldrh     r1, [r4, #4]             ; 0239625C b410d4e1
	cmp      r1, #0                   ; 02396260 000051e3
	movne    r1, #0x100               ; 02396264 011ca013
	strhne   r1, [r0, #4]             ; 02396268 b410c011
	ldrhne   r1, [r4, #4]             ; 0239626C b410d411
	strhne   r1, [r0, #6]             ; 02396270 b610c011
	bl       #0x33b7808               ; 02396274 638540eb
	add      sp, sp, #0x230           ; 02396278 23de8de2
	pop      {r4, r5, r6, lr}         ; 0239627C 7040bde8
	bx       lr                       ; 02396280 1eff2fe1
	.word    0x027F87B4          ; 02396284


Sub_02396288::
; General logic (not yet identified)
; arm at 0x02396288, 0xA8 bytes
; calls: Sub_0239359C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02396288 70402de9
	sub      sp, sp, #0x200           ; 0239628C 02dc4de2
	ldr      r0, [pc, #0x94]          ; 02396290 94009fe5
	mov      r5, #0x13                ; 02396294 1350a0e3
	ldr      r6, [r0, #0x550]         ; 02396298 506590e5
	bl       #0x33ae3cc               ; 0239629C 4a6040eb
	ldrh     r1, [r6]                 ; 023962A0 b010d6e1
	cmp      r1, #0xb                 ; 023962A4 0b0051e3
	beq      .loc_023962C4            ; 023962A8 0500000a
	bl       #0x33ae3e0               ; 023962AC 4b6040eb
	bl       #0x33b7854               ; 023962B0 678540eb
	strh     r5, [r0]                 ; 023962B4 b050c0e1
	mov      r1, #3                   ; 023962B8 0310a0e3
	strh     r1, [r0, #2]             ; 023962BC b210c0e1
	b        .loc_0239631C            ; 023962C0 150000ea
.loc_023962C4:
	mov      r4, #0                   ; 023962C4 0040a0e3
	str      r4, [r6, #0x10]          ; 023962C8 104086e5
	mov      r1, #8                   ; 023962CC 0810a0e3
	strh     r1, [r6]                 ; 023962D0 b010c6e1
	bl       #0x33ae3e0               ; 023962D4 416040eb
	add      r0, sp, #0               ; 023962D8 00008de2
	mov      r1, #7                   ; 023962DC 0710a0e3
	bl       Sub_0239359C             ; 023962E0 adf4ffeb
	ldrh     r6, [r0, #4]             ; 023962E4 b460d0e1
	cmp      r6, #0                   ; 023962E8 000056e3
	beq      .loc_02396310            ; 023962EC 0700000a
	bl       #0x33b7854               ; 023962F0 578540eb
	strh     r5, [r0]                 ; 023962F4 b050c0e1
	mov      r1, #1                   ; 023962F8 0110a0e3
	strh     r1, [r0, #2]             ; 023962FC b210c0e1
	mov      r1, #0x104               ; 02396300 411fa0e3
	strh     r1, [r0, #4]             ; 02396304 b410c0e1
	strh     r6, [r0, #6]             ; 02396308 b660c0e1
	b        .loc_0239631C            ; 0239630C 020000ea
.loc_02396310:
	bl       #0x33b7854               ; 02396310 4f8540eb
	strh     r5, [r0]                 ; 02396314 b050c0e1
	strh     r4, [r0, #2]             ; 02396318 b240c0e1
.loc_0239631C:
	bl       #0x33b7808               ; 0239631C 398540eb
	add      sp, sp, #0x200           ; 02396320 02dc8de2
	pop      {r4, r5, r6, lr}         ; 02396324 7040bde8
	bx       lr                       ; 02396328 1eff2fe1
	.word    0x027F87B4          ; 0239632C


Sub_02396330::
; Leaf function (calls nothing)
; arm at 0x02396330, 0x9C bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02396330 10402de9
	ldr      r1, [pc, #0x8c]          ; 02396334 8c109fe5
	ldr      r2, [r0, #4]             ; 02396338 042090e5
	ldr      r3, [r1, #0x550]         ; 0239633C 503591e5
	mov      r4, #0                   ; 02396340 0040a0e3
	add      r1, r3, #0x100           ; 02396344 011c83e2
	strh     r2, [r1, #0x96]          ; 02396348 b629c1e1
	ldrh     r1, [r1, #0x96]          ; 0239634C b619d1e1
	cmp      r1, #3                   ; 02396350 030051e3
	bhi      .loc_0239637C            ; 02396354 0800008a
	add      r1, pc, r1, lsl #1       ; 02396358 81108fe0
	ldrh     r1, [r1, #4]             ; 0239635C b410d1e1
	add      pc, pc, r1               ; 02396360 01f08fe0
	.word    0x00080004          ; 02396364
	.word    0x00080008          ; 02396368
.loc_0239636C:
	b        .loc_0239637C            ; 0239636C 020000ea
.loc_02396370:
	mov      r1, #1                   ; 02396370 0110a0e3
	str      r1, [r3, #0x198]         ; 02396374 981183e5
	b        .loc_02396380            ; 02396378 000000ea
.loc_0239637C:
	str      r4, [r3, #0x198]         ; 0239637C 984183e5
.loc_02396380:
	ldr      r1, [r3, #0x198]         ; 02396380 981193e5
	mov      r2, #0x50                ; 02396384 5020a0e3
	cmp      r1, #1                   ; 02396388 010051e3
	bne      .loc_023963A0            ; 0239638C 0300001a
	ldr      r0, [r0, #8]             ; 02396390 080090e5
	add      r1, r3, #0x19c           ; 02396394 671f83e2
	bl       #0x33ae748               ; 02396398 ea6040eb
	b        .loc_023963AC            ; 0239639C 020000ea
.loc_023963A0:
	add      r0, r3, #0x19c           ; 023963A0 670f83e2
	mov      r1, #0                   ; 023963A4 0010a0e3
	bl       #0x33ae6b4               ; 023963A8 c16040eb
.loc_023963AC:
	bl       #0x33b7854               ; 023963AC 288540eb
	mov      r1, #0x14                ; 023963B0 1410a0e3
	strh     r1, [r0]                 ; 023963B4 b010c0e1
	strh     r4, [r0, #2]             ; 023963B8 b240c0e1
	bl       #0x33b7808               ; 023963BC 118540eb
	pop      {r4, lr}                 ; 023963C0 1040bde8
	bx       lr                       ; 023963C4 1eff2fe1
	.word    0x027F87B4          ; 023963C8


Sub_023963CC::
; General logic (not yet identified)
; arm at 0x023963CC, 0xEC bytes
; calls: Sub_02393644
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023963CC 70402de9
	sub      sp, sp, #0x200           ; 023963D0 02dc4de2
	ldr      r1, [pc, #0xd8]          ; 023963D4 d8109fe5
	mov      r6, r0                   ; 023963D8 0060a0e1
	ldr      r5, [r1, #0x550]         ; 023963DC 505591e5
	ldr      r1, [r6, #4]             ; 023963E0 041096e5
	add      r0, r5, #0x100           ; 023963E4 010c85e2
	strh     r1, [r0, #0x96]          ; 023963E8 b619c0e1
	ldrh     r0, [r0, #0x96]          ; 023963EC b609d0e1
	mov      r4, #0                   ; 023963F0 0040a0e3
	cmp      r0, #3                   ; 023963F4 030050e3
	bhi      .loc_02396420            ; 023963F8 0800008a
	add      r0, pc, r0, lsl #1       ; 023963FC 80008fe0
	ldrh     r0, [r0, #4]             ; 02396400 b400d0e1
	add      pc, pc, r0               ; 02396404 00f08fe0
	.word    0x00080004          ; 02396408
	.word    0x00080008          ; 0239640C
.loc_02396410:
	b        .loc_02396420            ; 02396410 020000ea
.loc_02396414:
	mov      r0, #1                   ; 02396414 0100a0e3
	str      r0, [r5, #0x198]         ; 02396418 980185e5
	b        .loc_02396424            ; 0239641C 000000ea
.loc_02396420:
	str      r4, [r5, #0x198]         ; 02396420 984185e5
.loc_02396424:
	ldr      r0, [r5, #0x198]         ; 02396424 980195e5
	mov      r2, #0x50                ; 02396428 5020a0e3
	cmp      r0, #1                   ; 0239642C 010050e3
	bne      .loc_02396444            ; 02396430 0300001a
	ldr      r0, [r6, #8]             ; 02396434 080096e5
	add      r1, r5, #0x19c           ; 02396438 671f85e2
	bl       #0x33ae748               ; 0239643C c16040eb
	b        .loc_02396450            ; 02396440 020000ea
.loc_02396444:
	add      r0, r5, #0x19c           ; 02396444 670f85e2
	mov      r1, #0                   ; 02396448 0010a0e3
	bl       #0x33ae6b4               ; 0239644C 986040eb
.loc_02396450:
	ldr      r1, [r6, #0xc]           ; 02396450 0c1096e5
	add      r0, sp, #0               ; 02396454 00008de2
	strh     r1, [r5, #0xc4]          ; 02396458 b41cc5e1
	ldrh     r1, [r5, #0xc4]          ; 0239645C b41cd5e1
	bl       Sub_02393644             ; 02396460 77f4ffeb
	ldrh     r5, [r0, #4]             ; 02396464 b450d0e1
	cmp      r5, #0                   ; 02396468 000055e3
	beq      .loc_02396494            ; 0239646C 0800000a
	bl       #0x33b7854               ; 02396470 f78440eb
	mov      r2, #0x14                ; 02396474 1420a0e3
	mov      r1, #1                   ; 02396478 0110a0e3
	strh     r2, [r0]                 ; 0239647C b020c0e1
	strh     r1, [r0, #2]             ; 02396480 b210c0e1
	rsb      r1, r1, #0x208           ; 02396484 821f61e2
	strh     r1, [r0, #4]             ; 02396488 b410c0e1
	strh     r5, [r0, #6]             ; 0239648C b650c0e1
	bl       #0x33b7808               ; 02396490 dc8440eb
.loc_02396494:
	bl       #0x33b7854               ; 02396494 ee8440eb
	mov      r1, #0x27                ; 02396498 2710a0e3
	strh     r1, [r0]                 ; 0239649C b010c0e1
	strh     r4, [r0, #2]             ; 023964A0 b240c0e1
	bl       #0x33b7808               ; 023964A4 d78440eb
	add      sp, sp, #0x200           ; 023964A8 02dc8de2
	pop      {r4, r5, r6, lr}         ; 023964AC 7040bde8
	bx       lr                       ; 023964B0 1eff2fe1
	.word    0x027F87B4          ; 023964B4


Sub_023964B8::
; General logic (not yet identified)
; arm at 0x023964B8, 0xF8 bytes
; calls: Sub_023915BC, Sub_02393984
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023964B8 38402de9
	sub      sp, sp, #0x280           ; 023964BC 0add4de2
	ldr      r1, [pc, #0xe0]          ; 023964C0 e0109fe5
	ldr      r2, [r0, #4]             ; 023964C4 042090e5
	ldr      r5, [r1, #0x550]         ; 023964C8 505591e5
	add      r4, sp, #0               ; 023964CC 00408de2
	str      r2, [r5, #0xe8]          ; 023964D0 e82085e5
	ldr      r1, [r0, #8]             ; 023964D4 081090e5
	strh     r1, [r5, #0xec]          ; 023964D8 bc1ec5e1
	ldr      r1, [r0, #0xc]           ; 023964DC 0c1090e5
	str      r1, [r5, #0xf0]          ; 023964E0 f01085e5
	ldr      r1, [r0, #0x10]          ; 023964E4 101090e5
	strh     r1, [r5, #0xf4]          ; 023964E8 b41fc5e1
	ldr      r0, [r0, #0x14]          ; 023964EC 140090e5
	and      r0, r0, #0xff            ; 023964F0 ff0000e2
	tst      r0, #1                   ; 023964F4 010010e3
	movne    r1, #1                   ; 023964F8 0110a013
	moveq    r1, #0                   ; 023964FC 0010a003
	strh     r1, [r5, #0xf6]          ; 02396500 b61fc5e1
	tst      r0, #2                   ; 02396504 020010e3
	movne    r1, #1                   ; 02396508 0110a013
	moveq    r1, #0                   ; 0239650C 0010a003
	strh     r1, [r5, #0xfa]          ; 02396510 ba1fc5e1
	tst      r0, #4                   ; 02396514 040010e3
	movne    r1, #1                   ; 02396518 0110a013
	moveq    r1, #0                   ; 0239651C 0010a003
	strh     r1, [r5, #0xfc]          ; 02396520 bc1fc5e1
	tst      r0, #8                   ; 02396524 080010e3
	movne    r0, #1                   ; 02396528 0100a013
	moveq    r0, #0                   ; 0239652C 0000a003
	strh     r0, [r5, #0xfe]          ; 02396530 be0fc5e1
	mov      r0, r4                   ; 02396534 0400a0e1
	add      r1, r5, #0xe8            ; 02396538 e81085e2
	bl       Sub_023915BC             ; 0239653C 1eecffeb
	ldrh     r1, [r5, #0xec]          ; 02396540 bc1ed5e1
	add      r0, sp, #0x80            ; 02396544 80008de2
	add      r1, r1, #0x10            ; 02396548 101081e2
	lsl      r1, r1, #0x10            ; 0239654C 0118a0e1
	mov      r2, r4                   ; 02396550 0420a0e1
	lsr      r1, r1, #0x10            ; 02396554 2118a0e1
	bl       Sub_02393984             ; 02396558 09f5ffeb
	mov      r4, r0                   ; 0239655C 0040a0e1
	bl       #0x33b7854               ; 02396560 bb8440eb
	mov      r1, #0x18                ; 02396564 1810a0e3
	strh     r1, [r0]                 ; 02396568 b010c0e1
	ldrh     r1, [r4, #4]             ; 0239656C b410d4e1
	cmp      r1, #0                   ; 02396570 000051e3
	moveq    r1, #0                   ; 02396574 0010a003
	movne    r1, #1                   ; 02396578 0110a013
	strh     r1, [r0, #2]             ; 0239657C b210c0e1
	ldrh     r1, [r4, #4]             ; 02396580 b410d4e1
	cmp      r1, #0                   ; 02396584 000051e3
	ldrne    r1, [pc, #0x1c]          ; 02396588 1c109f15
	strhne   r1, [r0, #4]             ; 0239658C b410c011
	ldrhne   r1, [r4, #4]             ; 02396590 b410d411
	strhne   r1, [r0, #6]             ; 02396594 b610c011
	bl       #0x33b7808               ; 02396598 9a8440eb
	add      sp, sp, #0x280           ; 0239659C 0add8de2
	pop      {r3, r4, r5, lr}         ; 023965A0 3840bde8
	bx       lr                       ; 023965A4 1eff2fe1
	.word    0x027F87B4          ; 023965A8
	.word    0x00000245          ; 023965AC


Sub_023965B0::
; General logic (not yet identified)
; arm at 0x023965B0, 0x70 bytes
; calls: Sub_0239387C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 023965B0 10402de9
	sub      sp, sp, #0x200           ; 023965B4 02dc4de2
	ldr      r1, [r0, #4]             ; 023965B8 041090e5
	add      r0, sp, #0               ; 023965BC 00008de2
	lsl      r1, r1, #0x10            ; 023965C0 0118a0e1
	lsr      r1, r1, #0x10            ; 023965C4 2118a0e1
	bl       Sub_0239387C             ; 023965C8 abf4ffeb
	ldrh     r4, [r0, #4]             ; 023965CC b440d0e1
	cmp      r4, #0                   ; 023965D0 000054e3
	beq      .loc_023965FC            ; 023965D4 0800000a
	bl       #0x33b7854               ; 023965D8 9d8440eb
	mov      r2, #0x19                ; 023965DC 1920a0e3
	mov      r1, #1                   ; 023965E0 0110a0e3
	strh     r2, [r0]                 ; 023965E4 b020c0e1
	strh     r1, [r0, #2]             ; 023965E8 b210c0e1
	add      r1, r1, #0x214           ; 023965EC 851f81e2
	strh     r1, [r0, #4]             ; 023965F0 b410c0e1
	strh     r4, [r0, #6]             ; 023965F4 b640c0e1
	b        .loc_02396610            ; 023965F8 040000ea
.loc_023965FC:
	bl       #0x33b7854               ; 023965FC 948440eb
	mov      r1, #0x19                ; 02396600 1910a0e3
	strh     r1, [r0]                 ; 02396604 b010c0e1
	mov      r1, #0                   ; 02396608 0010a0e3
	strh     r1, [r0, #2]             ; 0239660C b210c0e1
.loc_02396610:
	bl       #0x33b7808               ; 02396610 7c8440eb
	add      sp, sp, #0x200           ; 02396614 02dc8de2
	pop      {r4, lr}                 ; 02396618 1040bde8
	bx       lr                       ; 0239661C 1eff2fe1


Sub_02396620::
; Leaf function (calls nothing)
; arm at 0x02396620, 0x24 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02396620 08402de9
	bl       #0x33b7854               ; 02396624 8a8440eb
	mov      r1, #0x1a                ; 02396628 1a10a0e3
	strh     r1, [r0]                 ; 0239662C b010c0e1
	mov      r1, #4                   ; 02396630 0410a0e3
	strh     r1, [r0, #2]             ; 02396634 b210c0e1
	bl       #0x33b7808               ; 02396638 728440eb
	pop      {r3, lr}                 ; 0239663C 0840bde8
	bx       lr                       ; 02396640 1eff2fe1


Sub_02396644::
; Leaf function (calls nothing)
; arm at 0x02396644, 0x24 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02396644 08402de9
	bl       #0x33b7854               ; 02396648 818440eb
	mov      r1, #0x1b                ; 0239664C 1b10a0e3
	strh     r1, [r0]                 ; 02396650 b010c0e1
	mov      r1, #4                   ; 02396654 0410a0e3
	strh     r1, [r0, #2]             ; 02396658 b210c0e1
	bl       #0x33b7808               ; 0239665C 698440eb
	pop      {r3, lr}                 ; 02396660 0840bde8
	bx       lr                       ; 02396664 1eff2fe1


Sub_02396668::
; Uses multiply instructions
; Contains a loop
; arm at 0x02396668, 0x124 bytes
; calls: Sub_023937C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02396668 f8402de9
	sub      sp, sp, #0x200           ; 0239666C 02dc4de2
	ldr      r3, [r0, #0xc]           ; 02396670 0c3090e5
	ldmib    r0, {r1, r2}             ; 02396674 060090e9
	ldr      r0, [r0, #0x10]          ; 02396678 100090e5
	lsl      r1, r1, #0x10            ; 0239667C 0118a0e1
	lsl      r4, r0, #0x10            ; 02396680 0048a0e1
	lsl      r2, r2, #0x10            ; 02396684 0228a0e1
	lsl      r3, r3, #0x10            ; 02396688 0338a0e1
	ldr      ip, [pc, #0xec]          ; 0239668C ecc09fe5
	lsr      r6, r4, #0x10            ; 02396690 2468a0e1
	add      r0, sp, #0               ; 02396694 00008de2
	lsr      r1, r1, #0x10            ; 02396698 2118a0e1
	lsr      r2, r2, #0x10            ; 0239669C 2228a0e1
	lsr      r3, r3, #0x10            ; 023966A0 2338a0e1
	ldr      r4, [ip, #0x550]         ; 023966A4 50459ce5
	mov      r5, #0                   ; 023966A8 0050a0e3
	bl       Sub_023937C0             ; 023966AC 43f4ffeb
	ldrh     r7, [r0, #4]             ; 023966B0 b470d0e1
	cmp      r7, #0                   ; 023966B4 000057e3
	beq      .loc_023966E0            ; 023966B8 0800000a
	bl       #0x33b7854               ; 023966BC 648440eb
	mov      r2, #0x1d                ; 023966C0 1d20a0e3
	mov      r1, #1                   ; 023966C4 0110a0e3
	strh     r2, [r0]                 ; 023966C8 b020c0e1
	strh     r1, [r0, #2]             ; 023966CC b210c0e1
	add      r1, r1, #0x210           ; 023966D0 211e81e2
	strh     r1, [r0, #4]             ; 023966D4 b410c0e1
	strh     r7, [r0, #6]             ; 023966D8 b670c0e1
	b        .loc_02396770            ; 023966DC 230000ea
.loc_023966E0:
	ldr      r0, [pc, #0x9c]          ; 023966E0 9c009fe5
	cmp      r6, r0                   ; 023966E4 000056e1
	beq      .loc_02396730            ; 023966E8 1000000a
	cmp      r6, #0                   ; 023966EC 000056e3
	moveq    r1, #1                   ; 023966F0 0110a003
	moveq    r0, r5                   ; 023966F4 0500a001
	beq      .loc_02396724            ; 023966F8 0900000a
	mov      r0, #0x64                ; 023966FC 6400a0e3
	mul      r1, r6, r0               ; 02396700 960001e0
	ldr      r0, [pc, #0x7c]          ; 02396704 7c009fe5
	umull    r3, r2, r1, r0           ; 02396708 913082e0
	mla      r2, r1, r5, r2           ; 0239670C 912522e0
	asr      r1, r1, #0x1f            ; 02396710 c11fa0e1
	mla      r2, r1, r0, r2           ; 02396714 912022e0
	lsr      r1, r3, #6               ; 02396718 2313a0e1
	lsr      r0, r2, #6               ; 0239671C 2203a0e1
	orr      r1, r1, r2, lsl #26      ; 02396720 021d81e1
.loc_02396724:
	str      r1, [r4, #0x7b8]         ; 02396724 b81784e5
	str      r0, [r4, #0x7bc]         ; 02396728 bc0784e5
	b        .loc_02396738            ; 0239672C 010000ea
.loc_02396730:
	str      r5, [r4, #0x7b8]         ; 02396730 b85784e5
	str      r5, [r4, #0x7bc]         ; 02396734 bc5784e5
.loc_02396738:
	bl       #0x33ad924               ; 02396738 795c40eb
	orr      r1, r1, #0               ; 0239673C 001081e3
	orr      r2, r0, #1               ; 02396740 012080e3
	mov      r3, #0                   ; 02396744 0030a0e3
.loc_02396748:
	add      r0, r4, r3, lsl #3       ; 02396748 830184e0
	str      r2, [r0, #0x738]         ; 0239674C 382780e5
	add      r3, r3, #1               ; 02396750 013083e2
	str      r1, [r0, #0x73c]         ; 02396754 3c1780e5
	cmp      r3, #0x10                ; 02396758 100053e3
	blt      .loc_02396748            ; 0239675C f9ffffba
	bl       #0x33b7854               ; 02396760 3b8440eb
	mov      r1, #0x1d                ; 02396764 1d10a0e3
	strh     r1, [r0]                 ; 02396768 b010c0e1
	strh     r5, [r0, #2]             ; 0239676C b250c0e1
.loc_02396770:
	bl       #0x33b7808               ; 02396770 248440eb
	add      sp, sp, #0x200           ; 02396774 02dc8de2
	pop      {r3, r4, r5, r6, r7, lr} ; 02396778 f840bde8
	bx       lr                       ; 0239677C 1eff2fe1
	.word    0x027F87B4          ; 02396780
	.word    0x0000FFFF          ; 02396784
	.word    0x000082EA          ; 02396788


Sub_0239678C::
; Contains a loop
; arm at 0x0239678C, 0x198 bytes
; calls: Sub_02393AF4, Sub_02396924, Sub_02391680, Sub_02393A80, Sub_02392FC8, Sub_0239337C, Sub_02393A68
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0239678C f04f2de9
	sub      sp, sp, #0x214           ; 02396790 85df4de2
	ldr      r1, [pc, #0x17c]         ; 02396794 7c119fe5
	mov      r8, r0                   ; 02396798 0080a0e1
	ldr      sl, [r1, #0x550]         ; 0239679C 50a591e5
	add      fp, sp, #0x14            ; 023967A0 14b08de2
	ldrh     r0, [sl]                 ; 023967A4 b000dae1
	cmp      r0, #2                   ; 023967A8 020050e3
	beq      .loc_023967C8            ; 023967AC 0500000a
	bl       #0x33b7854               ; 023967B0 278440eb
	mov      r1, #0x1e                ; 023967B4 1e10a0e3
	strh     r1, [r0]                 ; 023967B8 b010c0e1
	mov      r1, #3                   ; 023967BC 0310a0e3
	strh     r1, [r0, #2]             ; 023967C0 b210c0e1
	b        .loc_02396908            ; 023967C4 4f0000ea
.loc_023967C8:
	mov      r0, fp                   ; 023967C8 0b00a0e1
	bl       Sub_02393AF4             ; 023967CC c8f4ffeb
	ldrh     r1, [r0, #4]             ; 023967D0 b410d0e1
	cmp      r1, #0                   ; 023967D4 000051e3
	beq      .loc_023967E8            ; 023967D8 0200000a
	mov      r0, #0x308               ; 023967DC c20fa0e3
.loc_023967E0:
	bl       Sub_02396924             ; 023967E0 4f0000eb
	b        .loc_0239690C            ; 023967E4 480000ea
.loc_023967E8:
	ldrh     r1, [r0, #6]             ; 023967E8 b610d0e1
	mov      r0, #2                   ; 023967EC 0200a0e3
	strh     r0, [sl, #0xe6]          ; 023967F0 b60ecae1
	cmp      r1, #0x10                ; 023967F4 100051e3
	bne      .loc_02396864            ; 023967F8 1900001a
	mov      r1, fp                   ; 023967FC 0b10a0e1
	mov      r0, #0xa                 ; 02396800 0a00a0e3
	bl       Sub_02391680             ; 02396804 9debffeb
	cmp      r0, #0                   ; 02396808 000050e3
	beq      .loc_0239690C            ; 0239680C 3e00000a
	mov      r0, fp                   ; 02396810 0b00a0e1
	bl       Sub_02393A80             ; 02396814 99f4ffeb
	ldrh     r1, [r0, #4]             ; 02396818 b410d0e1
	cmp      r1, #0                   ; 0239681C 000051e3
	beq      .loc_0239682C            ; 02396820 0100000a
	ldr      r0, [pc, #0xf0]          ; 02396824 f0009fe5
	b        .loc_023967E0            ; 02396828 ecffffea
.loc_0239682C:
	mov      r0, #3                   ; 0239682C 0300a0e3
	mov      r4, #1                   ; 02396830 0140a0e3
	strh     r0, [sl]                 ; 02396834 b000cae1
	mov      r0, fp                   ; 02396838 0b00a0e1
	mov      r1, r4                   ; 0239683C 0410a0e1
	mov      r3, r4                   ; 02396840 0430a0e1
	mov      r2, #0                   ; 02396844 0020a0e3
	bl       Sub_02392FC8             ; 02396848 def1ffeb
	ldrh     r1, [r0, #4]             ; 0239684C b410d0e1
	cmp      r1, #0                   ; 02396850 000051e3
	beq      .loc_02396860            ; 02396854 0100000a
	mov      r0, r4                   ; 02396858 0400a0e1
	b        .loc_023967E0            ; 0239685C dfffffea
.loc_02396860:
	strh     r4, [sl, #0xc6]          ; 02396860 b64ccae1
.loc_02396864:
	ldrh     r6, [r8, #2]             ; 02396864 b260d8e1
	add      r5, sp, #4               ; 02396868 04508de2
	mov      r4, #0                   ; 0239686C 0040a0e3
	ldrh     r7, [r8, #4]             ; 02396870 b470d8e1
	ldrh     sb, [r8, #6]             ; 02396874 b690d8e1
	ldrh     r8, [r8, #8]             ; 02396878 b880d8e1
	mov      r0, r5                   ; 0239687C 0500a0e1
	mov      r1, r4                   ; 02396880 0410a0e1
	mov      r2, #0x10                ; 02396884 1020a0e3
	bl       #0x33ae6b4               ; 02396888 895f40eb
	strb     sb, [sp, #4]             ; 0239688C 0490cde5
	str      r5, [sp]                 ; 02396890 00508de5
	mov      r0, fp                   ; 02396894 0b00a0e1
	mov      r1, r6                   ; 02396898 0610a0e1
	mov      r2, r7                   ; 0239689C 0720a0e1
	mov      r3, r8                   ; 023968A0 0830a0e1
	bl       Sub_0239337C             ; 023968A4 b4f2ffeb
	ldrh     r1, [r0, #4]             ; 023968A8 b410d0e1
	cmp      r1, #0                   ; 023968AC 000051e3
	beq      .loc_023968BC            ; 023968B0 0100000a
	mov      r0, #0xa                 ; 023968B4 0a00a0e3
	b        .loc_023967E0            ; 023968B8 c8ffffea
.loc_023968BC:
	ldrh     r1, [r0, #8]             ; 023968BC b810d0e1
	mov      r0, fp                   ; 023968C0 0b00a0e1
	and      r5, r1, #0xff            ; 023968C4 ff5001e2
	lsl      r1, r1, #8               ; 023968C8 0114a0e1
	lsr      r6, r1, #0x10            ; 023968CC 2168a0e1
	bl       Sub_02393A68             ; 023968D0 64f4ffeb
	ldrh     r1, [r0, #4]             ; 023968D4 b410d0e1
	cmp      r1, #0                   ; 023968D8 000051e3
	beq      .loc_023968E8            ; 023968DC 0100000a
	ldr      r0, [pc, #0x38]          ; 023968E0 38009fe5
	b        .loc_023967E0            ; 023968E4 bdffffea
.loc_023968E8:
	mov      r0, #2                   ; 023968E8 0200a0e3
	strh     r0, [sl]                 ; 023968EC b000cae1
	bl       #0x33b7854               ; 023968F0 d78340eb
	mov      r1, #0x1e                ; 023968F4 1e10a0e3
	strh     r1, [r0]                 ; 023968F8 b010c0e1
	strh     r4, [r0, #2]             ; 023968FC b240c0e1
	strh     r5, [r0, #8]             ; 02396900 b850c0e1
	strh     r6, [r0, #0xa]           ; 02396904 ba60c0e1
.loc_02396908:
	bl       #0x33b7808               ; 02396908 be8340eb
.loc_0239690C:
	add      sp, sp, #0x214           ; 0239690C 85df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02396910 f04fbde8
	bx       lr                       ; 02396914 1eff2fe1
	.word    0x027F87B4          ; 02396918
	.word    0x00000303          ; 0239691C
	.word    0x00000302          ; 02396920


Sub_02396924::
; Leaf function (calls nothing)
; arm at 0x02396924, 0x34 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02396924 38402de9
	mov      r5, r0                   ; 02396928 0050a0e1
	mov      r4, r1                   ; 0239692C 0140a0e1
	bl       #0x33b7854               ; 02396930 c78340eb
	mov      r1, #0x1e                ; 02396934 1e10a0e3
	strh     r1, [r0]                 ; 02396938 b010c0e1
	mov      r1, #1                   ; 0239693C 0110a0e3
	strh     r1, [r0, #2]             ; 02396940 b210c0e1
	strh     r5, [r0, #4]             ; 02396944 b450c0e1
	strh     r4, [r0, #6]             ; 02396948 b640c0e1
	bl       #0x33b7808               ; 0239694C ad8340eb
	pop      {r3, r4, r5, lr}         ; 02396950 3840bde8
	bx       lr                       ; 02396954 1eff2fe1


Sub_02396958::
; General logic (not yet identified)
; arm at 0x02396958, 0x64 bytes
; calls: Sub_02393AAC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02396958 10402de9
	sub      sp, sp, #0x200           ; 0239695C 02dc4de2
	add      r0, sp, #0               ; 02396960 00008de2
	bl       Sub_02393AAC             ; 02396964 50f4ffeb
	ldrh     r4, [r0, #4]             ; 02396968 b440d0e1
	cmp      r4, #0                   ; 0239696C 000054e3
	beq      .loc_02396998            ; 02396970 0800000a
	bl       #0x33b7854               ; 02396974 b68340eb
	mov      r2, #0x1f                ; 02396978 1f20a0e3
	mov      r1, #1                   ; 0239697C 0110a0e3
	strh     r2, [r0]                 ; 02396980 b020c0e1
	strh     r1, [r0, #2]             ; 02396984 b210c0e1
	add      r1, r1, #0x304           ; 02396988 c11f81e2
	strh     r1, [r0, #4]             ; 0239698C b410c0e1
	strh     r4, [r0, #6]             ; 02396990 b640c0e1
	b        .loc_023969AC            ; 02396994 040000ea
.loc_02396998:
	bl       #0x33b7854               ; 02396998 ad8340eb
	mov      r1, #0x1f                ; 0239699C 1f10a0e3
	strh     r1, [r0]                 ; 023969A0 b010c0e1
	mov      r1, #0                   ; 023969A4 0010a0e3
	strh     r1, [r0, #2]             ; 023969A8 b210c0e1
.loc_023969AC:
	bl       #0x33b7808               ; 023969AC 958340eb
	add      sp, sp, #0x200           ; 023969B0 02dc8de2
	pop      {r4, lr}                 ; 023969B4 1040bde8
	bx       lr                       ; 023969B8 1eff2fe1


Sub_023969BC::
; General logic (not yet identified)
; arm at 0x023969BC, 0x80 bytes
; calls: Sub_02393ADC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023969BC 38402de9
	sub      sp, sp, #0x200           ; 023969C0 02dc4de2
	add      r0, sp, #0               ; 023969C4 00008de2
	bl       Sub_02393ADC             ; 023969C8 43f4ffeb
	mov      r5, r0                   ; 023969CC 0050a0e1
	ldrh     r4, [r5, #4]             ; 023969D0 b440d5e1
	cmp      r4, #0                   ; 023969D4 000054e3
	beq      .loc_02396A00            ; 023969D8 0800000a
	bl       #0x33b7854               ; 023969DC 9c8340eb
	mov      r2, #0x20                ; 023969E0 2020a0e3
	mov      r1, #1                   ; 023969E4 0110a0e3
	strh     r2, [r0]                 ; 023969E8 b020c0e1
	strh     r1, [r0, #2]             ; 023969EC b210c0e1
	rsb      r1, r1, #0x308           ; 023969F0 c21f61e2
	strh     r1, [r0, #4]             ; 023969F4 b410c0e1
	strh     r4, [r0, #6]             ; 023969F8 b640c0e1
	b        .loc_02396A2C            ; 023969FC 0a0000ea
.loc_02396A00:
	bl       #0x33b7854               ; 02396A00 938340eb
	mov      r4, r0                   ; 02396A04 0040a0e1
	mov      r0, #0x20                ; 02396A08 2000a0e3
	strh     r0, [r4]                 ; 02396A0C b000c4e1
	mov      r3, #0                   ; 02396A10 0030a0e3
	add      r0, r5, #8               ; 02396A14 080085e2
	add      r1, r4, #8               ; 02396A18 081084e2
	mov      r2, #0xb4                ; 02396A1C b420a0e3
	strh     r3, [r4, #2]             ; 02396A20 b230c4e1
	bl       #0x33ae620               ; 02396A24 fd5e40eb
	mov      r0, r4                   ; 02396A28 0400a0e1
.loc_02396A2C:
	bl       #0x33b7808               ; 02396A2C 758340eb
	add      sp, sp, #0x200           ; 02396A30 02dc8de2
	pop      {r3, r4, r5, lr}         ; 02396A34 3840bde8
	bx       lr                       ; 02396A38 1eff2fe1


Thunk_02396A3C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02396A3C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02396A3C 04009fe5
	ldr      ip, [pc, #4]             ; 02396A40 04c09fe5
	bx       ip                       ; 02396A44 1cff2fe1
	.word    0x0380A494          ; 02396A48
	.word    0x037FE09C          ; 02396A4C


Thunk_02396A50::
; Thunk/veneer: forwards control to another routine
; arm at 0x02396A50, 0x14 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02396A50 04009fe5
	ldr      ip, [pc, #4]             ; 02396A54 04c09fe5
	bx       ip                       ; 02396A58 1cff2fe1
	.word    0x0380A494          ; 02396A5C
	.word    0x037FE250          ; 02396A60


Sub_02396A64::
; Leaf function (calls nothing)
; arm at 0x02396A64, 0xA8 bytes
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, lr}         ; 02396A64 1c402de9
	ldr      r1, [pc, #0x8c]          ; 02396A68 8c109fe5
	ldr      r0, [pc, #0x8c]          ; 02396A6C 8c009fe5
	ldr      r4, [r1, #0x550]         ; 02396A70 504591e5
	ldrh     r1, [r4, #0xe6]          ; 02396A74 b61ed4e1
	cmp      r1, #1                   ; 02396A78 010051e3
	bne      .loc_02396AB0            ; 02396A7C 0b00001a
	ldr      r1, [r0]                 ; 02396A80 001090e5
	cmp      r1, #0                   ; 02396A84 000051e3
	beq      .loc_02396A90            ; 02396A88 0000000a
	bl       #0x33ae120               ; 02396A8C a35d40eb
.loc_02396A90:
	ldr      r0, [pc, #0x68]          ; 02396A90 68009fe5
	mov      r1, #0xcb                ; 02396A94 cb10a0e3
	mov      ip, #3                   ; 02396A98 03c0a0e3
	ldr      r3, [pc, #0x60]          ; 02396A9C 60309fe5
	add      r2, r1, #0x3c            ; 02396AA0 3c2081e2
	str      ip, [sp]                 ; 02396AA4 00c08de5
	bl       #0x33adf80               ; 02396AA8 345d40eb
	b        .loc_02396AF4            ; 02396AAC 100000ea
.loc_02396AB0:
	cmp      r1, #2                   ; 02396AB0 020051e3
	bne      .loc_02396AF4            ; 02396AB4 0e00001a
	mov      r1, #0                   ; 02396AB8 0010a0e3
	str      r1, [r4, #0x1c]          ; 02396ABC 1c1084e5
	ldr      r1, [r0]                 ; 02396AC0 001090e5
	cmp      r1, #0                   ; 02396AC4 000051e3
	beq      .loc_02396AD0            ; 02396AC8 0000000a
	bl       #0x33ae120               ; 02396ACC 935d40eb
.loc_02396AD0:
	ldr      r0, [pc, #0x28]          ; 02396AD0 28009fe5
	mov      r2, #1                   ; 02396AD4 0120a0e3
	mov      r1, #0xc8                ; 02396AD8 c810a0e3
	ldr      r3, [pc, #0x24]          ; 02396ADC 24309fe5
	str      r2, [sp]                 ; 02396AE0 00208de5
	add      r2, r1, #0x3f            ; 02396AE4 3f2081e2
	bl       #0x33adf80               ; 02396AE8 245d40eb
	mov      r0, #0                   ; 02396AEC 0000a0e3
	str      r0, [r4, #0xd8]          ; 02396AF0 d80084e5
.loc_02396AF4:
	pop      {r2, r3, r4, lr}         ; 02396AF4 1c40bde8
	bx       lr                       ; 02396AF8 1eff2fe1
	.word    0x027F87B4          ; 02396AFC
	.word    0x0380A494          ; 02396B00
	.word    0x027E6F5C          ; 02396B04
	.word    0x027E6C3C          ; 02396B08


WifiHw_02396B0C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); WiFi hardware
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02396B0C, 0x150 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02396B0C 38402de9
	ldr      r1, [pc, #0x11c]         ; 02396B10 1c119fe5
	ldr      r2, [pc, #0x11c]         ; 02396B14 1c219fe5
	ldr      r0, [r1, #0x550]         ; 02396B18 500591e5
	ldrh     r3, [r2]                 ; 02396B1C b030d2e1
	mov      ip, #0                   ; 02396B20 00c0a0e3
	str      r3, [r0, #0xd0]          ; 02396B24 d03080e5
	ldr      r2, [r0, #0xd4]          ; 02396B28 d42090e5
	cmp      r2, r3                   ; 02396B2C 030052e1
	beq      .loc_02396BE0            ; 02396B30 2a00000a
	str      r3, [r0, #0xd4]          ; 02396B34 d43080e5
	ldr      r1, [r1, #0x550]         ; 02396B38 501591e5
	; HW: WiFi hardware
	ldr      r3, [pc, #0xf8]          ; 02396B3C f8309fe5
	ldr      r2, [r1, #0xd0]          ; 02396B40 d02091e5
	lsl      r2, r2, #6               ; 02396B44 0223a0e1
	str      r2, [r1, #0xd0]          ; 02396B48 d02081e5
	; HW: WiFi hardware
	ldrh     r2, [r3]                 ; 02396B4C b020d3e1
	; HW: WiFi hardware
	ldrh     r5, [r3, #2]             ; 02396B50 b250d3e1
	; HW: WiFi hardware
	ldrh     lr, [r3]                 ; 02396B54 b0e0d3e1
	cmp      r2, lr                   ; 02396B58 0e0052e1
	; HW: WiFi hardware
	ldrhhi   r5, [r3, #2]             ; 02396B5C b250d381
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r3, [pc, #0xd8]          ; 02396B60 d8309fe5
	ldr      r2, [pc, #0xd8]          ; 02396B64 d8209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r4, [r3]                 ; 02396B68 b040d3e1
	orr      r5, lr, r5, lsl #16      ; 02396B6C 05588ee1
	sub      lr, r2, r4               ; 02396B70 04e042e0
	ldr      r3, [pc, #0xcc]          ; 02396B74 cc309fe5
	ldr      r2, [r1, #0xd0]          ; 02396B78 d02091e5
	and      r4, r5, r3               ; 02396B7C 034005e0
	rsb      lr, lr, lr, lsl #7       ; 02396B80 8ee36ee0
	add      lr, lr, r4, lsl #1       ; 02396B84 84e08ee0
	and      r5, r3, lr, lsr #1       ; 02396B88 ae5003e0
	cmp      r2, r5                   ; 02396B8C 050052e1
	strhi    ip, [r1, #0xd8]          ; 02396B90 d8c08185
	bhi      .loc_02396BE0            ; 02396B94 1100008a
	mov      r4, #1                   ; 02396B98 0140a0e3
	b        .loc_02396BD4            ; 02396B9C 0c0000ea
.loc_02396BA0:
	ldr      r2, [r1, #0xd0]          ; 02396BA0 d02091e5
	add      r2, r2, #0x4b            ; 02396BA4 4b2082e2
	add      r3, r2, #0x4100          ; 02396BA8 413c82e2
	str      r3, [r1, #0xd0]          ; 02396BAC d03081e5
	cmp      r3, r5                   ; 02396BB0 050053e1
	bls      .loc_02396BD0            ; 02396BB4 0500009a
	ldr      r2, [pc, #0x8c]          ; 02396BB8 8c209fe5
	sub      r3, r3, r5               ; 02396BBC 053043e0
	str      r3, [r1, #0xd8]          ; 02396BC0 d83081e5
	cmp      r3, r2                   ; 02396BC4 020053e1
	strhi    ip, [r1, #0xd8]          ; 02396BC8 d8c08185
	b        .loc_02396BE0            ; 02396BCC 030000ea
.loc_02396BD0:
	add      r4, r4, #1               ; 02396BD0 014084e2
.loc_02396BD4:
	cmp      r4, #0x1e                ; 02396BD4 1e0054e3
	blt      .loc_02396BA0            ; 02396BD8 f0ffffba
	str      ip, [r1, #0xd8]          ; 02396BDC d8c081e5
.loc_02396BE0:
	ldr      r1, [r0, #0xd8]          ; 02396BE0 d81090e5
	cmp      r1, #0x7f                ; 02396BE4 7f0051e3
	bls      .loc_02396C08            ; 02396BE8 0600009a
	ldr      r0, [pc, #0x5c]          ; 02396BEC 5c009fe5
	mov      r1, #0xd0                ; 02396BF0 d010a0e3
	mov      ip, #2                   ; 02396BF4 02c0a0e3
	ldr      r3, [pc, #0x54]          ; 02396BF8 54309fe5
	add      r2, r1, #0x37            ; 02396BFC 372081e2
	str      ip, [sp]                 ; 02396C00 00c08de5
	b        .loc_02396C28            ; 02396C04 070000ea
.loc_02396C08:
	mov      r2, #1                   ; 02396C08 0120a0e3
	str      r2, [r0, #0x1c]          ; 02396C0C 1c2080e5
	mov      r1, #4                   ; 02396C10 0410a0e3
	str      r1, [sp]                 ; 02396C14 00108de5
	ldrsh    r1, [r0, #0x42]          ; 02396C18 f214d0e1
	ldr      r0, [pc, #0x2c]          ; 02396C1C 2c009fe5
	ldr      r3, [pc, #0x30]          ; 02396C20 30309fe5
	rsb      r2, r2, #0x108           ; 02396C24 422f62e2
.loc_02396C28:
	bl       #0x33adf80               ; 02396C28 d45c40eb
	pop      {r3, r4, r5, lr}         ; 02396C2C 3840bde8
	bx       lr                       ; 02396C30 1eff2fe1
	.word    0x027F87B4          ; 02396C34
	.word    0x0380FFF0          ; 02396C38
	; HW: WiFi hardware
	.word    0x048080F8          ; 02396C3C
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000006          ; 02396C40
	.word    0x00000107          ; 02396C44
	.word    0x003FFFC0          ; 02396C48
	.word    0x0000400E          ; 02396C4C
	.word    0x0380A494          ; 02396C50
	.word    0x027E6D8C          ; 02396C54
	.word    0x027E6E4C          ; 02396C58


Display_02396C5C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02396C5C, 0xC0 bytes, class: display
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02396C5C 08402de9
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0xa0]          ; 02396C60 a0109fe5
	ldr      r0, [pc, #0xa0]          ; 02396C64 a0009fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     ip, [r1]                 ; 02396C68 b0c0d1e1
	ldr      r0, [r0, #0x550]         ; 02396C6C 500590e5
	cmp      ip, #0xd0                ; 02396C70 d0005ce3
	blt      .loc_02396CD4            ; 02396C74 160000ba
	cmp      ip, #0xd2                ; 02396C78 d2005ce3
	bge      .loc_02396CD4            ; 02396C7C 140000aa
	ldr      r1, [r0, #0xd8]          ; 02396C80 d81090e5
	cmp      r1, #0x7f                ; 02396C84 7f0051e3
	blo      .loc_02396CD4            ; 02396C88 1100003a
	mov      r3, #1                   ; 02396C8C 0130a0e3
	b        .loc_02396CAC            ; 02396C90 050000ea
.loc_02396C94:
	ldr      r2, [r0, #0xd8]          ; 02396C94 d82090e5
	rsb      r1, r3, r3, lsl #6       ; 02396C98 031363e0
	add      r1, r1, #0x7f            ; 02396C9C 7f1081e2
	cmp      r2, r1                   ; 02396CA0 010052e1
	blo      .loc_02396CB4            ; 02396CA4 0200003a
	add      r3, r3, #1               ; 02396CA8 013083e2
.loc_02396CAC:
	cmp      r3, #7                   ; 02396CAC 070053e3
	blt      .loc_02396C94            ; 02396CB0 f7ffffba
.loc_02396CB4:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x4c]          ; 02396CB4 4c109fe5
	rsb      r2, r3, #1               ; 02396CB8 012063e2
	add      r2, ip, r2               ; 02396CBC 02208ce0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r2, [r1]                 ; 02396CC0 b020c1e1
	ldr      r2, [r0, #0xd8]          ; 02396CC4 d82090e5
	rsb      r1, r3, r3, lsl #6       ; 02396CC8 031363e0
	sub      r1, r2, r1               ; 02396CCC 011042e0
	str      r1, [r0, #0xd8]          ; 02396CD0 d81080e5
.loc_02396CD4:
	ldr      r1, [r0, #0xd8]          ; 02396CD4 d81090e5
	ldr      r2, [pc, #0x30]          ; 02396CD8 30209fe5
	cmp      r1, #0x7f                ; 02396CDC 7f0051e3
	movhs    r1, #0                   ; 02396CE0 0010a023
	strhs    r1, [r0, #0x1c]          ; 02396CE4 1c108025
	mov      r1, #4                   ; 02396CE8 0410a0e3
	str      r1, [sp]                 ; 02396CEC 00108de5
	ldrsh    r1, [r0, #0x42]          ; 02396CF0 f214d0e1
	ldr      r0, [pc, #0x18]          ; 02396CF4 18009fe5
	ldr      r3, [pc, #0x18]          ; 02396CF8 18309fe5
	bl       #0x33adf80               ; 02396CFC 9f5c40eb
	pop      {r3, lr}                 ; 02396D00 0840bde8
	bx       lr                       ; 02396D04 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000006          ; 02396D08
	.word    0x027F87B4          ; 02396D0C
	.word    0x00000107          ; 02396D10
	.word    0x0380A494          ; 02396D14
	.word    0x027E6E4C          ; 02396D18


Display_02396D1C::
; General logic (not yet identified)
; arm at 0x02396D1C, 0x110 bytes, class: display
; calls: Memcpy_02391994, Sub_02396F30
; called from 0 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 02396D1C 7c402de9
	ldr      r0, [pc, #0xf4]          ; 02396D20 f4009fe5
	ldr      r6, [r0, #0x550]         ; 02396D24 506590e5
	ldr      r0, [r6, #0xc]           ; 02396D28 0c0096e5
	cmp      r0, #1                   ; 02396D2C 010050e3
	bne      .loc_02396E14            ; 02396D30 3700001a
	ldr      r0, [pc, #0xe4]          ; 02396D34 e4009fe5
	mov      r4, #1                   ; 02396D38 0140a0e3
	mov      r1, #0xc8                ; 02396D3C c810a0e3
	ldr      r3, [pc, #0xdc]          ; 02396D40 dc309fe5
	str      r4, [sp]                 ; 02396D44 00408de5
	add      r2, r1, #0x3f            ; 02396D48 3f2081e2
	bl       #0x33adf80               ; 02396D4C 8b5c40eb
	ldr      r0, [r6, #0x7bc]         ; 02396D50 bc0796e5
	ldr      r1, [r6, #0x7b8]         ; 02396D54 b81796e5
	cmp      r0, #0                   ; 02396D58 000050e3
	cmpeq    r1, #0                   ; 02396D5C 00005103
	mov      r5, #0                   ; 02396D60 0050a0e3
	beq      .loc_02396E10            ; 02396D64 2900000a
	bl       #0x33ad924               ; 02396D68 ed5a40eb
	ldr      r2, [r6, #0x73c]         ; 02396D6C 3c2796e5
	ldr      r3, [r6, #0x738]         ; 02396D70 383796e5
	cmp      r2, r5                   ; 02396D74 050052e1
	cmpeq    r3, r5                   ; 02396D78 05005301
	orr      ip, r1, r5               ; 02396D7C 05c081e1
	orr      r0, r0, r4               ; 02396D80 040080e1
	beq      .loc_02396E10            ; 02396D84 2100000a
	ldr      r1, [r6, #0x7b8]         ; 02396D88 b81796e5
	subs     r3, r0, r3               ; 02396D8C 033050e0
	ldr      r0, [r6, #0x7bc]         ; 02396D90 bc0796e5
	sbc      r2, ip, r2               ; 02396D94 0220cce0
	cmp      r2, r0                   ; 02396D98 000052e1
	cmpeq    r3, r1                   ; 02396D9C 01005301
	bls      .loc_02396E10            ; 02396DA0 1a00009a
	str      r5, [r6, #0x738]         ; 02396DA4 385786e5
	str      r5, [r6, #0x73c]         ; 02396DA8 3c5786e5
	bl       Memcpy_02391994          ; 02396DAC f8eaffeb
	movs     r1, r0                   ; 02396DB0 0010b0e1
	beq      .loc_02396DDC            ; 02396DB4 0800000a
	mov      r0, #0x25                ; 02396DB8 2500a0e3
	str      r0, [r1]                 ; 02396DBC 000081e5
	ldr      r0, [pc, #0x60]          ; 02396DC0 60009fe5
	str      r5, [r1, #4]             ; 02396DC4 045081e5
	add      r3, r4, #0x8000          ; 02396DC8 023984e2
	mov      r2, r5                   ; 02396DCC 0520a0e1
	str      r3, [r1, #8]             ; 02396DD0 083081e5
	bl       #0x33acb00               ; 02396DD4 495740eb
	mov      r5, r0                   ; 02396DD8 0050a0e1
.loc_02396DDC:
	cmp      r5, #0                   ; 02396DDC 000055e3
	bne      .loc_02396E14            ; 02396DE0 0b00001a
	bl       #0x33b7854               ; 02396DE4 9a8240eb
	mov      r1, #0x80                ; 02396DE8 8010a0e3
	strh     r1, [r0]                 ; 02396DEC b010c0e1
	mov      r1, #8                   ; 02396DF0 0810a0e3
	strh     r1, [r0, #2]             ; 02396DF4 b210c0e1
	mov      r1, #0x16                ; 02396DF8 1610a0e3
	strh     r1, [r0, #4]             ; 02396DFC b410c0e1
	mov      r1, #0x25                ; 02396E00 2510a0e3
	strh     r1, [r0, #6]             ; 02396E04 b610c0e1
	bl       #0x33b7808               ; 02396E08 7e8240eb
	b        .loc_02396E14            ; 02396E0C 000000ea
.loc_02396E10:
	bl       Sub_02396F30             ; 02396E10 460000eb
.loc_02396E14:
	pop      {r2, r3, r4, r5, r6, lr} ; 02396E14 7c40bde8
	bx       lr                       ; 02396E18 1eff2fe1
	.word    0x027F87B4          ; 02396E1C
	.word    0x0380A494          ; 02396E20
	.word    0x027E6C3C          ; 02396E24
	.word    0x027F783C          ; 02396E28


Display_02396E2C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); WiFi hardware
; Leaf function (calls nothing)
; arm at 0x02396E2C, 0xB8 bytes, class: display
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02396E2C 08402de9
	ldr      r0, [pc, #0x94]          ; 02396E30 94009fe5
	ldr      r0, [r0, #0x550]         ; 02396E34 500590e5
	ldrh     r1, [r0, #0xdc]          ; 02396E38 bc1dd0e1
	cmp      r1, #0x3c                ; 02396E3C 3c0051e3
	blo      .loc_02396E68            ; 02396E40 0800003a
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x84]          ; 02396E44 84209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r2]                 ; 02396E48 b010d2e1
	cmp      r1, #0xcb                ; 02396E4C cb0051e3
	blt      .loc_02396E70            ; 02396E50 060000ba
	cmp      r1, #0xd2                ; 02396E54 d20051e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strhlt   r1, [r2]                 ; 02396E58 b010c2b1
	movlt    r1, #0                   ; 02396E5C 0010a0b3
	strhlt   r1, [r0, #0xdc]          ; 02396E60 bc1dc0b1
	b        .loc_02396E70            ; 02396E64 010000ea
.loc_02396E68:
	add      r1, r1, #1               ; 02396E68 011081e2
	strh     r1, [r0, #0xdc]          ; 02396E6C bc1dc0e1
.loc_02396E70:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x58]          ; 02396E70 58109fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x58]          ; 02396E74 58209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     lr, [r1]                 ; 02396E78 b0e0d1e1
	; HW: WiFi hardware
	ldrh     r1, [r2]                 ; 02396E7C b010d2e1
	; HW: WiFi hardware
	ldrh     r3, [r2, #2]             ; 02396E80 b230d2e1
	; HW: WiFi hardware
	ldrh     ip, [r2]                 ; 02396E84 b0c0d2e1
	cmp      r1, ip                   ; 02396E88 0c0051e1
	; HW: WiFi hardware
	ldrhhi   r3, [r2, #2]             ; 02396E8C b230d281
	ldr      r1, [pc, #0x40]          ; 02396E90 40109fe5
	orr      r3, ip, r3, lsl #16      ; 02396E94 03388ce1
	rsb      r2, lr, lr, lsl #7       ; 02396E98 8e236ee0
	rsb      r2, r2, r3, lsl #1       ; 02396E9C 832062e0
	lsr      r3, r2, #7               ; 02396EA0 a233a0e1
	strh     r3, [r1]                 ; 02396EA4 b030c1e1
	mov      r2, #5                   ; 02396EA8 0520a0e3
	str      r2, [sp]                 ; 02396EAC 00208de5
	ldrsh    r1, [r0, #0x40]          ; 02396EB0 f014d0e1
	ldr      r0, [pc, #0x20]          ; 02396EB4 20009fe5
	ldr      r3, [pc, #0x20]          ; 02396EB8 20309fe5
	rsb      r2, r2, #0x10c           ; 02396EBC 432f62e2
	bl       #0x33adf80               ; 02396EC0 2e5c40eb
	pop      {r3, lr}                 ; 02396EC4 0840bde8
	bx       lr                       ; 02396EC8 1eff2fe1
	.word    0x027F87B4          ; 02396ECC
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000006          ; 02396ED0
	; HW: WiFi hardware
	.word    0x048080F8          ; 02396ED4
	.word    0x0380FFF0          ; 02396ED8
	.word    0x0380A494          ; 02396EDC
	.word    0x027E7014          ; 02396EE0


Sub_02396EE4::
; General logic (not yet identified)
; arm at 0x02396EE4, 0x4C bytes
; calls: Sub_02396F30
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02396EE4 08402de9
	ldr      r0, [pc, #0x34]          ; 02396EE8 34009fe5
	ldr      r0, [r0, #0x550]         ; 02396EEC 500590e5
	ldr      r0, [r0, #0xc]           ; 02396EF0 0c0090e5
	cmp      r0, #1                   ; 02396EF4 010050e3
	bne      .loc_02396F1C            ; 02396EF8 0700001a
	ldr      r0, [pc, #0x24]          ; 02396EFC 24009fe5
	mov      r1, #0xcb                ; 02396F00 cb10a0e3
	mov      ip, #3                   ; 02396F04 03c0a0e3
	ldr      r3, [pc, #0x1c]          ; 02396F08 1c309fe5
	add      r2, r1, #0x3c            ; 02396F0C 3c2081e2
	str      ip, [sp]                 ; 02396F10 00c08de5
	bl       #0x33adf80               ; 02396F14 195c40eb
	bl       Sub_02396F30             ; 02396F18 040000eb
.loc_02396F1C:
	pop      {r3, lr}                 ; 02396F1C 0840bde8
	bx       lr                       ; 02396F20 1eff2fe1
	.word    0x027F87B4          ; 02396F24
	.word    0x0380A494          ; 02396F28
	.word    0x027E6F5C          ; 02396F2C


Sub_02396F30::
; General logic (not yet identified)
; arm at 0x02396F30, 0xB0 bytes
; calls: Memcpy_02391994
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02396F30 70402de9
	ldr      r0, [pc, #0x9c]          ; 02396F34 9c009fe5
	mov      r4, #0                   ; 02396F38 0040a0e3
	ldr      r6, [r0, #0x550]         ; 02396F3C 506590e5
	ldr      r5, [pc, #0x94]          ; 02396F40 94509fe5
	bl       #0x33ae3cc               ; 02396F44 205d40eb
	ldrh     r1, [r6, #0xce]          ; 02396F48 be1cd6e1
	cmp      r1, #1                   ; 02396F4C 010051e3
	bne      .loc_02396F5C            ; 02396F50 0100001a
	bl       #0x33ae3e0               ; 02396F54 215d40eb
	b        .loc_02396FD0            ; 02396F58 1c0000ea
.loc_02396F5C:
	mov      r1, #1                   ; 02396F5C 0110a0e3
	strh     r1, [r6, #0xce]          ; 02396F60 be1cc6e1
	bl       #0x33ae3e0               ; 02396F64 1d5d40eb
	bl       Memcpy_02391994          ; 02396F68 89eaffeb
	movs     r1, r0                   ; 02396F6C 0010b0e1
	moveq    r0, r4                   ; 02396F70 0400a001
	beq      .loc_02396F8C            ; 02396F74 0400000a
	mov      r3, #0x1c                ; 02396F78 1c30a0e3
	add      r0, r5, #0x88            ; 02396F7C 880085e2
	mov      r2, r4                   ; 02396F80 0420a0e1
	str      r3, [r1]                 ; 02396F84 003081e5
	bl       #0x33acb00               ; 02396F88 dc5640eb
.loc_02396F8C:
	cmp      r0, #0                   ; 02396F8C 000050e3
	bne      .loc_02396FD0            ; 02396F90 0e00001a
	strh     r4, [r6, #0xce]          ; 02396F94 be4cc6e1
	add      r0, r5, #0x1000          ; 02396F98 010a85e2
	ldr      r0, [r0, #0x54c]         ; 02396F9C 4c0590e5
	cmp      r0, #0                   ; 02396FA0 000050e3
	beq      .loc_02396FD0            ; 02396FA4 0900000a
	bl       #0x33b7854               ; 02396FA8 298240eb
	mov      r1, #0x80                ; 02396FAC 8010a0e3
	strh     r1, [r0]                 ; 02396FB0 b010c0e1
	mov      r1, #8                   ; 02396FB4 0810a0e3
	strh     r1, [r0, #2]             ; 02396FB8 b210c0e1
	mov      r1, #0x16                ; 02396FBC 1610a0e3
	strh     r1, [r0, #4]             ; 02396FC0 b410c0e1
	mov      r1, #0x1c                ; 02396FC4 1c10a0e3
	strh     r1, [r0, #6]             ; 02396FC8 b610c0e1
	bl       #0x33b7808               ; 02396FCC 0d8240eb
.loc_02396FD0:
	pop      {r4, r5, r6, lr}         ; 02396FD0 7040bde8
	bx       lr                       ; 02396FD4 1eff2fe1
	.word    0x027F87B4          ; 02396FD8
	.word    0x027F77B4          ; 02396FDC


WifiHw_02396FE0::
; General logic (not yet identified)
; arm at 0x02396FE0, 0x180 bytes, class: wifi_hw
; calls: Sub_023917C4, Strlen_02391840, WifiHw_02397768, Sub_023972A8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02396FE0 70402de9
	ldr      r0, [pc, #0x16c]         ; 02396FE4 6c019fe5
	mov      r5, #0                   ; 02396FE8 0050a0e3
	ldr      r6, [r0, #0x550]         ; 02396FEC 506590e5
	mov      r4, #1                   ; 02396FF0 0140a0e3
	strh     r5, [r6, #0xce]          ; 02396FF4 be5cc6e1
	strh     r4, [r6, #0x88]          ; 02396FF8 b848c6e1
	ldrh     r0, [r6, #0xc0]          ; 02396FFC b00cd6e1
	sub      r0, r0, #1               ; 02397000 010040e2
	strh     r0, [r6, #0xc0]          ; 02397004 b00cc6e1
	ldrh     r0, [r6, #0xc0]          ; 02397008 b00cd6e1
	cmp      r0, #0                   ; 0239700C 000050e3
	bne      .loc_02397048            ; 02397010 0c00001a
	ldrh     r1, [r6, #0xbe]          ; 02397014 be1bd6e1
	rsb      r0, r4, #0x10000         ; 02397018 010864e2
	cmp      r1, r0                   ; 0239701C 000051e1
	moveq    r0, #4                   ; 02397020 0400a003
	strheq   r0, [r6, #0xbe]          ; 02397024 be0bc601
	ldrh     r0, [r6, #0xbe]          ; 02397028 be0bd6e1
	and      r0, r0, #0xff            ; 0239702C ff0000e2
	bl       Sub_023917C4             ; 02397030 e3e9ffeb
	bl       Strlen_02391840          ; 02397034 01eaffeb
	ldr      r1, [pc, #0x11c]         ; 02397038 1c119fe5
	strh     r0, [r6, #0xbc]          ; 0239703C bc0bc6e1
	strh     r1, [r6, #0xbe]          ; 02397040 be1bc6e1
	strh     r4, [r6, #0xc0]          ; 02397044 b04cc6e1
.loc_02397048:
	ldrh     r0, [r6]                 ; 02397048 b000d6e1
	cmp      r0, #9                   ; 0239704C 090050e3
	bne      .loc_02397124            ; 02397050 3300001a
	bl       #0x33ae3cc               ; 02397054 dc5c40eb
	add      r1, r6, #0x100           ; 02397058 011c86e2
	ldrh     r1, [r1, #0x82]          ; 0239705C b218d1e1
	cmp      r1, #0                   ; 02397060 000051e3
	bne      .loc_02397074            ; 02397064 0200001a
	strh     r5, [r6, #0x62]          ; 02397068 b256c6e1
	bl       #0x33ae3e0               ; 0239706C db5c40eb
	b        .loc_02397150            ; 02397070 360000ea
.loc_02397074:
	ldrsh    r3, [r6, #0x62]          ; 02397074 f236d6e1
	mov      r1, #1                   ; 02397078 0110a0e3
	cmp      r3, #0                   ; 0239707C 000053e3
	ldrshgt  r2, [r6, #0x64]          ; 02397080 f426d6c1
	cmpgt    r2, #0                   ; 02397084 000052c3
	movgt    r1, #0                   ; 02397088 0010a0c3
	cmp      r3, #0                   ; 0239708C 000053e3
	strhlt   r5, [r6, #0x62]          ; 02397090 b256c6b1
	add      r2, r6, #0x700           ; 02397094 072c86e2
	ldrsh    r3, [r6, #0x62]          ; 02397098 f236d6e1
	ldrsh    r2, [r2, #0xc2]          ; 0239709C f22cd2e1
	add      r2, r3, r2               ; 023970A0 022083e0
	strh     r2, [r6, #0x62]          ; 023970A4 b226c6e1
	ldrsh    r2, [r6, #0x62]          ; 023970A8 f226d6e1
	cmp      r2, #0x100               ; 023970AC 010c52e3
	movgt    r2, #0x100               ; 023970B0 012ca0c3
	strhgt   r2, [r6, #0x62]          ; 023970B4 b226c6c1
	add      r2, r6, #0x700           ; 023970B8 072c86e2
	ldrh     r2, [r2, #0xc4]          ; 023970BC b42cd2e1
	cmp      r1, #0                   ; 023970C0 000051e3
	strh     r2, [r6, #0x64]          ; 023970C4 b426c6e1
	ldrshne  r1, [r6, #0x62]          ; 023970C8 f216d611
	cmpne    r1, #0                   ; 023970CC 00005113
	ldrshgt  r1, [r6, #0x64]          ; 023970D0 f416d6c1
	cmpgt    r1, #0                   ; 023970D4 000051c3
	movgt    r5, #1                   ; 023970D8 0150a0c3
	movle    r5, #0                   ; 023970DC 0050a0d3
	bl       #0x33ae3e0               ; 023970E0 be5c40eb
	cmp      r5, #0                   ; 023970E4 000055e3
	beq      .loc_023970F4            ; 023970E8 0100000a
	ldr      r0, [pc, #0x68]          ; 023970EC 68009fe5
	bl       WifiHw_02397768          ; 023970F0 9c0100eb
.loc_023970F4:
	add      r0, r6, #0x700           ; 023970F4 070c86e2
	ldrh     r0, [r0, #0xc6]          ; 023970F8 b60cd0e1
	cmp      r0, #1                   ; 023970FC 010050e3
	ldrheq   r0, [r6, #0xa0]          ; 02397100 b00ad601
	subeq    r0, r0, #1               ; 02397104 01004002
	strheq   r0, [r6, #0xa0]          ; 02397108 b00ac601
	ldrheq   r0, [r6, #0xa0]          ; 0239710C b00ad601
	cmpeq    r0, #0                   ; 02397110 00005003
	strheq   r4, [r6, #0x9e]          ; 02397114 be49c601
	moveq    r0, #0x3c                ; 02397118 3c00a003
	strheq   r0, [r6, #0xa0]          ; 0239711C b00ac601
	b        .loc_02397150            ; 02397120 0a0000ea
.loc_02397124:
	cmp      r0, #0xa                 ; 02397124 0a0050e3
	bne      .loc_02397150            ; 02397128 0800001a
	bl       #0x33ae3cc               ; 0239712C a65c40eb
	ldr      r1, [r6, #0x734]         ; 02397130 341796e5
	cmp      r1, #1                   ; 02397134 010051e3
	strhne   r5, [r6, #0x60]          ; 02397138 b056c611
	movne    r5, #1                   ; 0239713C 0150a013
	bl       #0x33ae3e0               ; 02397140 a65c40eb
	cmp      r5, #1                   ; 02397144 010055e3
	bne      .loc_02397150            ; 02397148 0000001a
	bl       Sub_023972A8             ; 0239714C 550000eb
.loc_02397150:
	pop      {r4, r5, r6, lr}         ; 02397150 7040bde8
	bx       lr                       ; 02397154 1eff2fe1
	.word    0x027F87B4          ; 02397158
	.word    0x0000FFFF          ; 0239715C


WifiHw_02397160::
; General logic (not yet identified)
; arm at 0x02397160, 0x34 bytes, class: wifi_hw
; calls: WifiHw_02397768
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02397160 08402de9
	ldr      r1, [pc, #0x24]          ; 02397164 24109fe5
	ldr      r1, [r1, #0x550]         ; 02397168 501591e5
	ldrh     r1, [r1]                 ; 0239716C b010d1e1
	cmp      r1, #9                   ; 02397170 090051e3
	bne      .loc_02397188            ; 02397174 0300001a
	ldr      r0, [r0, #4]             ; 02397178 040090e5
	lsl      r0, r0, #0x10            ; 0239717C 0008a0e1
	lsr      r0, r0, #0x10            ; 02397180 2008a0e1
	bl       WifiHw_02397768          ; 02397184 770100eb
.loc_02397188:
	pop      {r3, lr}                 ; 02397188 0840bde8
	bx       lr                       ; 0239718C 1eff2fe1
	.word    0x027F87B4          ; 02397190


WifiHw_02397194::
; General logic (not yet identified)
; arm at 0x02397194, 0x28 bytes, class: wifi_hw
; calls: Sub_023972A8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02397194 08402de9
	ldr      r0, [pc, #0x18]          ; 02397198 18009fe5
	ldr      r0, [r0, #0x550]         ; 0239719C 500590e5
	ldrh     r0, [r0]                 ; 023971A0 b000d0e1
	cmp      r0, #0xa                 ; 023971A4 0a0050e3
	bne      .loc_023971B0            ; 023971A8 0000001a
	bl       Sub_023972A8             ; 023971AC 3d0000eb
.loc_023971B0:
	pop      {r3, lr}                 ; 023971B0 0840bde8
	bx       lr                       ; 023971B4 1eff2fe1
	.word    0x027F87B4          ; 023971B8


WifiHw_023971BC::
; General logic (not yet identified)
; arm at 0x023971BC, 0x34 bytes, class: wifi_hw
; calls: WifiHw_02398134
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 023971BC 08402de9
	ldr      r1, [pc, #0x24]          ; 023971C0 24109fe5
	ldr      r1, [r1, #0x550]         ; 023971C4 501591e5
	ldrh     r1, [r1]                 ; 023971C8 b010d1e1
	cmp      r1, #9                   ; 023971CC 090051e3
	bne      .loc_023971E4            ; 023971D0 0300001a
	ldr      r0, [r0, #4]             ; 023971D4 040090e5
	lsl      r0, r0, #0x10            ; 023971D8 0008a0e1
	lsr      r0, r0, #0x10            ; 023971DC 2008a0e1
	bl       WifiHw_02398134          ; 023971E0 d30300eb
.loc_023971E4:
	pop      {r3, lr}                 ; 023971E4 0840bde8
	bx       lr                       ; 023971E8 1eff2fe1
	.word    0x027F87B4          ; 023971EC


Sub_023971F0::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x023971F0, 0xB8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023971F0 38402de9
	ldr      r0, [pc, #0xa4]          ; 023971F4 a4009fe5
	ldr      r5, [r0, #0x550]         ; 023971F8 505590e5
	add      r0, r5, #0x31c           ; 023971FC c70f85e2
	add      r0, r0, #0x400           ; 02397200 010b80e2
	bl       #0x33accc0               ; 02397204 ad5640eb
	mov      r4, #0                   ; 02397208 0040a0e3
	mov      r0, r4                   ; 0239720C 0400a0e1
	add      r1, r5, #0x2f8           ; 02397210 be1f85e2
	mov      r2, #0x400               ; 02397214 012ba0e3
	bl       #0x33ae608               ; 02397218 fa5c40eb
.loc_0239721C:
	add      r0, r4, #1               ; 0239721C 010084e2
	lsl      r0, r0, #0x10            ; 02397220 0008a0e1
	add      r1, r5, r4, lsl #5       ; 02397224 841285e0
	lsr      r4, r0, #0x10            ; 02397228 2048a0e1
	add      r0, r1, #0x200           ; 0239722C 020c81e2
	strh     r4, [r0, #0xf8]          ; 02397230 b84fc0e1
	cmp      r4, #0x1f                ; 02397234 1f0054e3
	blo      .loc_0239721C            ; 02397238 f7ffff3a
	ldr      r2, [pc, #0x60]          ; 0239723C 60209fe5
	add      r0, r5, r4, lsl #5       ; 02397240 840285e0
	add      r0, r0, #0x200           ; 02397244 020c80e2
	strh     r2, [r0, #0xf8]          ; 02397248 b82fc0e1
	add      r0, r5, #0x600           ; 0239724C 060c85e2
	mov      r3, #0                   ; 02397250 0030a0e3
	strh     r3, [r0, #0xf8]          ; 02397254 b83fc0e1
	strh     r4, [r0, #0xfa]          ; 02397258 ba4fc0e1
.loc_0239725C:
	add      r1, r5, r3, lsl #2       ; 0239725C 031185e0
	add      r0, r1, #0x700           ; 02397260 070c81e2
	strh     r2, [r0, #0xc]           ; 02397264 bc20c0e1
	strh     r2, [r0, #0xe]           ; 02397268 be20c0e1
	add      r0, r1, #0x600           ; 0239726C 060c81e2
	add      r1, r3, #1               ; 02397270 011083e2
	strh     r2, [r0, #0xfc]          ; 02397274 bc2fc0e1
	lsl      r1, r1, #0x10            ; 02397278 0118a0e1
	lsr      r3, r1, #0x10            ; 0239727C 2138a0e1
	strh     r2, [r0, #0xfe]          ; 02397280 be2fc0e1
	cmp      r3, #4                   ; 02397284 040053e3
	blo      .loc_0239725C            ; 02397288 f3ffff3a
	add      r0, r5, #0x31c           ; 0239728C c70f85e2
	add      r0, r0, #0x400           ; 02397290 010b80e2
	bl       #0x33acd14               ; 02397294 9e5640eb
	pop      {r3, r4, r5, lr}         ; 02397298 3840bde8
	bx       lr                       ; 0239729C 1eff2fe1
	.word    0x027F87B4          ; 023972A0
	.word    0x0000FFFF          ; 023972A4


Sub_023972A8::
; Contains a loop
; arm at 0x023972A8, 0x4C0 bytes
; calls: Sub_023934A4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023972A8 f04f2de9
	sub      sp, sp, #0x25c           ; 023972AC 97df4de2
	ldr      r0, [pc, #0x4a8]         ; 023972B0 a8049fe5
	ldr      sb, [r0, #0x550]         ; 023972B4 509590e5
	add      r1, sb, #0x100           ; 023972B8 011c89e2
	ldrh     r0, [r1, #0x82]          ; 023972BC b208d1e1
	cmp      r0, #0                   ; 023972C0 000050e3
	beq      .loc_02397754            ; 023972C4 2201000a
	mov      r0, #0                   ; 023972C8 0000a0e3
	strh     r0, [sp, #0x58]          ; 023972CC b805cde1
	ldrh     sl, [sb, #0x38]          ; 023972D0 b8a3d9e1
	ldrh     r3, [sb, #0x80]          ; 023972D4 b038d9e1
	str      r0, [sp, #0x10]          ; 023972D8 10008de5
	add      r0, sl, #0x1f            ; 023972DC 1f008ae2
	bic      r2, r0, #0x1f            ; 023972E0 1f20c0e3
	add      r0, sp, #0x58            ; 023972E4 58008de2
	cmp      r3, r2                   ; 023972E8 020053e1
	ldr      r8, [sb, #0x7c]          ; 023972EC 7c8099e5
	str      r0, [sp, #0x30]          ; 023972F0 30008de5
	movlt    r7, #1                   ; 023972F4 0170a0b3
	blt      .loc_02397720            ; 023972F8 080100ba
	ldrh     r0, [r1, #0x88]          ; 023972FC b808d1e1
	cmp      r0, #0x10                ; 02397300 100050e3
	movhs    r7, #1                   ; 02397304 0170a023
	bhs      .loc_02397720            ; 02397308 0401002a
	ldrh     r0, [sb]                 ; 0239730C b000d9e1
	cmp      r0, #9                   ; 02397310 090050e3
	moveq    r0, #1                   ; 02397314 0100a003
	streq    r0, [sp, #0x10]          ; 02397318 10008d05
	beq      .loc_0239732C            ; 0239731C 0200000a
	cmp      r0, #0xa                 ; 02397320 0a0050e3
	movne    r7, #1                   ; 02397324 0170a013
	bne      .loc_02397720            ; 02397328 fc00001a
.loc_0239732C:
	ldr      r0, [sp, #0x30]          ; 0239732C 30009de5
	mov      r6, #0                   ; 02397330 0060a0e3
	cmp      sl, #0                   ; 02397334 00005ae3
	strh     r6, [r0]                 ; 02397338 b060c0e1
	movlt    r7, #1                   ; 0239733C 0170a0b3
	blt      .loc_02397720            ; 02397340 f60000ba
	mov      r0, #1                   ; 02397344 0100a0e3
	str      r0, [sp, #0x14]          ; 02397348 14008de5
	ldr      r0, [sp, #0x10]          ; 0239734C 10009de5
	cmp      r0, #0                   ; 02397350 000050e3
	beq      .loc_0239736C            ; 02397354 0400000a
	add      r0, sb, #0x700           ; 02397358 070c89e2
	ldrh     r0, [r0, #0xc6]          ; 0239735C b60cd0e1
	cmp      r0, #0                   ; 02397360 000050e3
	strne    r6, [sp, #0x14]          ; 02397364 14608d15
	b        .loc_02397370            ; 02397368 000000ea
.loc_0239736C:
	str      r6, [sp, #0x14]          ; 0239736C 14608de5
.loc_02397370:
	add      r0, sb, #0x31c           ; 02397370 c70f89e2
	mov      r1, #0                   ; 02397374 0010a0e3
	add      r0, r0, #0x400           ; 02397378 010b80e2
	str      r1, [sp, #0xc]           ; 0239737C 0c108de5
	mov      r7, #1                   ; 02397380 0170a0e3
	bl       #0x33accc0               ; 02397384 4d5640eb
	ldr      r0, [sb, #0x734]         ; 02397388 340799e5
	cmp      r0, #1                   ; 0239738C 010050e3
	bne      .loc_023973A4            ; 02397390 0300001a
	add      r0, sb, #0x31c           ; 02397394 c70f89e2
	add      r0, r0, #0x400           ; 02397398 010b80e2
	bl       #0x33acd14               ; 0239739C 5c5640eb
	b        .loc_02397720            ; 023973A0 de0000ea
.loc_023973A4:
	add      r0, sb, #0x2f8           ; 023973A4 be0f89e2
	ldr      fp, [sp, #0xc]           ; 023973A8 0cb09de5
	str      r7, [sb, #0x734]         ; 023973AC 347789e5
	str      r0, [sp, #0x18]          ; 023973B0 18008de5
	b        .loc_02397700            ; 023973B4 d10000ea
.loc_023973B8:
	add      r0, sb, #0x30c           ; 023973B8 c30f89e2
	lsl      r1, fp, #2               ; 023973BC 0b11a0e1
	add      r0, r0, #0x400           ; 023973C0 010b80e2
	ldrh     r5, [r0, r1]             ; 023973C4 b15090e1
	add      r0, r0, fp, lsl #2       ; 023973C8 0b0180e0
	str      r0, [sp, #0x1c]          ; 023973CC 1c008de5
	add      r0, sb, #0x2fc           ; 023973D0 bf0f89e2
	add      r0, r0, #0x400           ; 023973D4 010b80e2
	add      r0, r0, fp, lsl #2       ; 023973D8 0b0180e0
	str      r0, [sp, #0x20]          ; 023973DC 20008de5
	ldr      r0, [sp, #0x1c]          ; 023973E0 1c009de5
	str      r0, [sp, #0x24]          ; 023973E4 24008de5
	ldr      r0, [pc, #0x374]         ; 023973E8 74039fe5
	str      r0, [sp, #0x28]          ; 023973EC 28008de5
	str      r0, [sp, #0x34]          ; 023973F0 34008de5
	str      r0, [sp, #0x38]          ; 023973F4 38008de5
	add      r0, sb, #0x100           ; 023973F8 010c89e2
	str      r0, [sp, #0x3c]          ; 023973FC 3c008de5
	ldr      r0, [sp, #0x28]          ; 02397400 28009de5
	sub      r0, r0, #0x8000          ; 02397404 020940e2
	str      r0, [sp, #0x40]          ; 02397408 40008de5
	ldr      r0, [sp, #0x28]          ; 0239740C 28009de5
	str      r0, [sp, #0x44]          ; 02397410 44008de5
	add      r0, sb, #0x700           ; 02397414 070c89e2
	str      r0, [sp, #0x48]          ; 02397418 48008de5
	ldr      r0, [sp, #0x28]          ; 0239741C 28009de5
	str      r0, [sp, #0x4c]          ; 02397420 4c008de5
	str      r0, [sp, #0x50]          ; 02397424 50008de5
	str      r0, [sp, #0x54]          ; 02397428 54008de5
	b        .loc_023976E8            ; 0239742C ad0000ea
.loc_02397430:
	ldr      r0, [sp, #0x18]          ; 02397430 18009de5
	ldr      r2, [sp, #0xc]           ; 02397434 0c209de5
	add      r4, r0, r5, lsl #5       ; 02397438 854280e0
	ldrh     r0, [r4, #2]             ; 0239743C b200d4e1
	mov      r1, #1                   ; 02397440 0110a0e3
	str      r0, [sp, #8]             ; 02397444 08008de5
	tst      r2, r1, lsl r0           ; 02397448 110012e1
	bne      .loc_023976A4            ; 0239744C 9400001a
	ldr      r0, [sp, #0x14]          ; 02397450 14009de5
	cmp      r0, #0                   ; 02397454 000050e3
	ldr      r0, [sp, #8]             ; 02397458 08009de5
	orr      r0, r2, r1, lsl r0       ; 0239745C 110082e1
	str      r0, [sp, #0xc]           ; 02397460 0c008de5
	ldrh     r0, [r4, #6]             ; 02397464 b600d4e1
	and      r1, r0, r1               ; 02397468 011000e0
	str      r1, [sp, #0x2c]          ; 0239746C 2c108de5
	beq      .loc_0239747C            ; 02397470 0100000a
	bics     r1, r1, #1               ; 02397474 0110d1e3
	bne      .loc_023976A4            ; 02397478 8900001a
.loc_0239747C:
	ldr      r1, [sp, #8]             ; 0239747C 08109de5
	mov      r2, #2                   ; 02397480 0220a0e3
	tst      r1, #8                   ; 02397484 080011e3
	movne    r1, #1                   ; 02397488 0110a013
	strne    r1, [sp, #4]             ; 0239748C 04108d15
	moveq    r1, #0                   ; 02397490 0010a003
	streq    r1, [sp, #4]             ; 02397494 04108d05
	ldr      r1, [sp, #0x10]          ; 02397498 10109de5
	mov      r3, #0                   ; 0239749C 0030a0e3
	cmp      r1, #0                   ; 023974A0 000051e3
	orrne    r1, r0, #1               ; 023974A4 01108013
	ldrne    r0, [sp, #0x38]          ; 023974A8 38009d15
	cmpne    r1, r0                   ; 023974AC 00005111
	movne    r0, #1                   ; 023974B0 0100a013
	strne    r0, [sp]                 ; 023974B4 00008d15
	moveq    r0, #0                   ; 023974B8 0000a003
	streq    r0, [sp]                 ; 023974BC 00008d05
	ldrh     r0, [r4, #0xe]           ; 023974C0 be00d4e1
	and      r1, r0, #1               ; 023974C4 011000e2
	cmp      r1, #1                   ; 023974C8 010051e3
	addeq    r0, r0, #1               ; 023974CC 01008002
	strheq   r0, [r4, #0xe]           ; 023974D0 be00c401
	ldr      r0, [sp, #4]             ; 023974D4 04009de5
	ldrh     r1, [r4, #0xe]           ; 023974D8 be10d4e1
	cmp      r0, #0                   ; 023974DC 000050e3
	moveq    r2, #0                   ; 023974E0 0020a003
	cmp      r7, #0                   ; 023974E4 000057e3
	moveq    r3, #2                   ; 023974E8 0230a003
	ldr      r0, [sp]                 ; 023974EC 00009de5
	add      r1, r1, r3               ; 023974F0 031081e0
	cmp      r0, #0                   ; 023974F4 000050e3
	movne    r0, #2                   ; 023974F8 0200a013
	moveq    r0, #0                   ; 023974FC 0000a003
	add      r1, r1, r2               ; 02397500 021081e0
	add      r0, r0, r1               ; 02397504 010080e0
	cmp      r0, sl                   ; 02397508 0a0050e1
	bgt      .loc_023976A4            ; 0239750C 640000ca
	cmp      r7, #0                   ; 02397510 000057e3
	moveq    r0, #0                   ; 02397514 0000a003
	streq    r8, [sp, #0x30]          ; 02397518 30808d05
	strheq   r0, [r8], #2             ; 0239751C b200c800
	ldr      r0, [sp, #0x30]          ; 02397520 30009de5
	ldrh     r2, [r4, #2]             ; 02397524 b220d4e1
	ldrh     r1, [r4, #0xe]           ; 02397528 be10d4e1
	lsl      r2, r2, #8               ; 0239752C 0224a0e1
	lsr      r1, r1, #1               ; 02397530 a110a0e1
	ldrh     r0, [r0]                 ; 02397534 b000d0e1
	and      r2, r2, #0xf00           ; 02397538 0f2c02e2
	and      r1, r1, #0xff            ; 0239753C ff1001e2
	orr      r1, r2, r1               ; 02397540 011082e1
	lsl      r1, r1, #0x10            ; 02397544 0118a0e1
	orr      r1, r0, r1, lsr #16      ; 02397548 211880e1
	ldr      r0, [sp, #0x30]          ; 0239754C 30009de5
	addeq    r6, r6, #2               ; 02397550 02608602
	strh     r1, [r0]                 ; 02397554 b010c0e1
	ldr      r0, [r4, #0x14]          ; 02397558 140094e5
	ldrh     r2, [r4, #0xe]           ; 0239755C be20d4e1
	mov      r1, r8                   ; 02397560 0810a0e1
	subeq    sl, sl, #2               ; 02397564 02a04a02
	bl       #0x33ae620               ; 02397568 2c5c40eb
	ldrh     r1, [r4, #0xe]           ; 0239756C be10d4e1
	ldr      r0, [sp, #4]             ; 02397570 04009de5
	add      r6, r6, r1               ; 02397574 016086e0
	cmp      r0, #1                   ; 02397578 010050e3
	bic      r0, r1, #1               ; 0239757C 0100c1e3
	add      r8, r8, r0               ; 02397580 008088e0
	sub      sl, sl, r1               ; 02397584 01a04ae0
	bne      .loc_023975E0            ; 02397588 1400001a
	ldrh     r0, [r4, #0x10]          ; 0239758C b001d4e1
	tst      r0, #1                   ; 02397590 010010e3
	asreq    r2, r0, #1               ; 02397594 c020a001
	beq      .loc_023975CC            ; 02397598 0b00000a
	ldr      r0, [sp, #0x3c]          ; 0239759C 3c009de5
	ldrh     r1, [r4, #2]             ; 023975A0 b210d4e1
	ldrh     r0, [r0, #0x88]          ; 023975A4 b808d0e1
	lsl      r1, r1, #0x1d            ; 023975A8 811ea0e1
	add      r0, sb, r0, lsl #4       ; 023975AC 000289e0
	add      r0, r0, r1, lsr #28      ; 023975B0 210e80e0
	add      r0, r0, #0x100           ; 023975B4 010c80e2
	ldrh     r2, [r0, #0xf8]          ; 023975B8 b82fd0e1
	add      r1, r2, #1               ; 023975BC 011082e2
	strh     r1, [r0, #0xf8]          ; 023975C0 b81fc0e1
	lsl      r0, r2, #1               ; 023975C4 8200a0e1
	strh     r0, [r4, #0x10]          ; 023975C8 b001c4e1
.loc_023975CC:
	ldr      r0, [sp, #0x40]          ; 023975CC 40009de5
	add      r6, r6, #2               ; 023975D0 026086e2
	and      r0, r2, r0               ; 023975D4 000002e0
	strh     r0, [r8], #2             ; 023975D8 b200c8e0
	sub      sl, sl, #2               ; 023975DC 02a04ae2
.loc_023975E0:
	ldr      r0, [sp]                 ; 023975E0 00009de5
	cmp      r0, #1                   ; 023975E4 010050e3
	bne      .loc_02397610            ; 023975E8 0800001a
	ldr      r0, [sp, #0x30]          ; 023975EC 30009de5
	add      r6, r6, #2               ; 023975F0 026086e2
	ldrh     r0, [r0]                 ; 023975F4 b000d0e1
	sub      sl, sl, #2               ; 023975F8 02a04ae2
	orr      r1, r0, #0x1000          ; 023975FC 011a80e3
	ldr      r0, [sp, #0x30]          ; 02397600 30009de5
	strh     r1, [r0]                 ; 02397604 b010c0e1
	ldrh     r0, [r4, #6]             ; 02397608 b600d4e1
	strh     r0, [r8], #2             ; 0239760C b200c8e0
.loc_02397610:
	ldr      r0, [sp, #0x1c]          ; 02397610 1c009de5
	cmp      r7, #1                   ; 02397614 010057e3
	ldrh     r0, [r0, #2]             ; 02397618 b200d0e1
	moveq    r7, #0                   ; 0239761C 0070a003
	cmp      r0, r5                   ; 02397620 050050e1
	ldreq    r1, [sp, #0x28]          ; 02397624 28109d05
	ldreq    r0, [sp, #0x1c]          ; 02397628 1c009d05
	strheq   r1, [r0, #2]             ; 0239762C b210c001
	ldrh     r1, [r4]                 ; 02397630 b010d4e1
	ldr      r0, [sp, #0x24]          ; 02397634 24009de5
	strh     r1, [r0]                 ; 02397638 b010c0e1
	ldr      r0, [sp, #0x34]          ; 0239763C 34009de5
	strh     r0, [r4]                 ; 02397640 b000c4e1
	ldr      r0, [sp, #0x20]          ; 02397644 20009de5
	ldrh     r1, [r0, #2]             ; 02397648 b210d0e1
	ldr      r0, [sp, #0x44]          ; 0239764C 44009de5
	cmp      r1, r0                   ; 02397650 000051e1
	ldreq    r0, [sp, #0x20]          ; 02397654 20009d05
	lslne    r1, r1, #5               ; 02397658 8112a011
	strheq   r5, [r0]                 ; 0239765C b050c001
	ldrne    r0, [sp, #0x18]          ; 02397660 18009d15
	strhne   r5, [r0, r1]             ; 02397664 b1508011
	ldr      r0, [sp, #8]             ; 02397668 08009de5
	mov      r1, #1                   ; 0239766C 0110a0e3
	mvn      r1, r1, lsl r0           ; 02397670 1110e0e1
	ldr      r0, [sp, #0xc]           ; 02397674 0c009de5
	and      r0, r0, r1               ; 02397678 010000e0
	str      r0, [sp, #0xc]           ; 0239767C 0c008de5
	ldr      r0, [sp, #0x20]          ; 02397680 20009de5
	strh     r5, [r0, #2]             ; 02397684 b250c0e1
	ldr      r0, [sp, #0x2c]          ; 02397688 2c009de5
	ldr      r5, [sp, #0x28]          ; 0239768C 28509de5
	strh     r0, [r4, #0xa]           ; 02397690 ba00c4e1
	ldr      r0, [sp, #0x48]          ; 02397694 48009de5
	ldrh     r0, [r0, #0xc8]          ; 02397698 b80cd0e1
	cmp      r0, #1                   ; 0239769C 010050e3
	beq      .loc_02397710            ; 023976A0 1a00000a
.loc_023976A4:
	ldr      r0, [sp, #0x4c]          ; 023976A4 4c009de5
	str      r5, [sp, #0x28]          ; 023976A8 28508de5
	cmp      r5, r0                   ; 023976AC 000055e1
	ldrne    r0, [sp, #0x18]          ; 023976B0 18009d15
	addne    r0, r0, r5, lsl #5       ; 023976B4 85028010
	strne    r0, [sp, #0x24]          ; 023976B8 24008d15
	ldreq    r0, [sp, #0x1c]          ; 023976BC 1c009d05
	streq    r0, [sp, #0x24]          ; 023976C0 24008d05
	ldr      r0, [sp, #0x50]          ; 023976C4 50009de5
	cmp      r5, r0                   ; 023976C8 000055e1
	ldrne    r0, [sp, #0x18]          ; 023976CC 18009d15
	lslne    r1, r5, #5               ; 023976D0 8512a011
	ldrhne   r0, [r0, r1]             ; 023976D4 b1009011
	ldreq    r0, [sp, #0x1c]          ; 023976D8 1c009d05
	ldrheq   r0, [r0]                 ; 023976DC b000d001
	lsl      r0, r0, #0x10            ; 023976E0 0008a0e1
	lsr      r5, r0, #0x10            ; 023976E4 2058a0e1
.loc_023976E8:
	ldr      r0, [sp, #0x54]          ; 023976E8 54009de5
	cmp      r5, r0                   ; 023976EC 000055e1
	beq      .loc_023976FC            ; 023976F0 0100000a
	cmp      sl, #2                   ; 023976F4 02005ae3
	bgt      .loc_02397430            ; 023976F8 4cffffca
.loc_023976FC:
	add      fp, fp, #1               ; 023976FC 01b08be2
.loc_02397700:
	cmp      fp, #4                   ; 02397700 04005be3
	bhs      .loc_02397710            ; 02397704 0100002a
	cmp      sl, #2                   ; 02397708 02005ae3
	bgt      .loc_023973B8            ; 0239770C 29ffffca
.loc_02397710:
	add      r0, sb, #0x31c           ; 02397710 c70f89e2
	add      r0, r0, #0x400           ; 02397714 010b80e2
	bl       #0x33acd14               ; 02397718 7d5540eb
	mov      r7, #0                   ; 0239771C 0070a0e3
.loc_02397720:
	cmp      r7, #1                   ; 02397720 010057e3
	beq      .loc_02397754            ; 02397724 0a00000a
	ldr      r0, [sb, #0x1c]          ; 02397728 1c0099e5
	lsl      r1, r6, #0x10            ; 0239772C 0618a0e1
	cmp      r0, #1                   ; 02397730 010050e3
	ldrheq   r0, [sp, #0x58]          ; 02397734 b805dd01
	lsr      r1, r1, #0x10            ; 02397738 2118a0e1
	orreq    r0, r0, #0x8000          ; 0239773C 02098003
	strheq   r0, [sp, #0x58]          ; 02397740 b805cd01
	ldrh     r2, [sp, #0x58]          ; 02397744 b825dde1
	ldr      r3, [sb, #0x7c]          ; 02397748 7c3099e5
	add      r0, sp, #0x5c            ; 0239774C 5c008de2
	bl       Sub_023934A4             ; 02397750 53efffeb
.loc_02397754:
	add      sp, sp, #0x25c           ; 02397754 97df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02397758 f04fbde8
	bx       lr                       ; 0239775C 1eff2fe1
	.word    0x027F87B4          ; 02397760
	.word    0x0000FFFF          ; 02397764

