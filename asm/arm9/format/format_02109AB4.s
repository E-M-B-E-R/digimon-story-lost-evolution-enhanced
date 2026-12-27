; format/format_02109AB4.s  0x02109AB4-0x0210A01C  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_02109AB4::
; Uses multiply instructions
; arm at 0x02109AB4, 0xE4 bytes, class: format
; calls: Sub_020DFF58, Format_02109D90
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02109AB4 10402de9
	mov      r4, r0                   ; 02109AB8 0040a0e1
	ldr      r2, [r4, #0x48]          ; 02109ABC 482094e5
	mov      r1, #0x3c                ; 02109AC0 3c10a0e3
	mul      r3, r2, r1               ; 02109AC4 920103e0
	ldr      ip, [r4, #0x44]          ; 02109AC8 44c094e5
	mov      r0, #0xc                 ; 02109ACC 0c00a0e3
	mul      r2, ip, r0               ; 02109AD0 9c0002e0
	ldr      r1, [r4, #0x3c]          ; 02109AD4 3c1094e5
	add      r0, r1, r3               ; 02109AD8 030081e0
	add      r0, r0, r2               ; 02109ADC 020080e0
	ldr      r0, [r0, #0x10]          ; 02109AE0 100090e5
	cmp      r0, #0                   ; 02109AE4 000050e3
	moveq    r0, #0                   ; 02109AE8 0000a003
	streq    r0, [r4, #0x30]          ; 02109AEC 30008405
	beq      .loc_02109B78            ; 02109AF0 2000000a
	add      r0, r1, #0xc             ; 02109AF4 0c0081e2
	add      r0, r0, r3               ; 02109AF8 030080e0
	add      r2, r0, r2               ; 02109AFC 022080e0
	ldr      r0, [r2, #4]             ; 02109B00 040092e5
	ldrsb    r0, [r0, #2]             ; 02109B04 d200d0e1
	cmp      r0, #0                   ; 02109B08 000050e3
	bne      .loc_02109B64            ; 02109B0C 1400001a
	mov      r0, #2                   ; 02109B10 0200a0e3
	str      r0, [r4, #0x30]          ; 02109B14 300084e5
	ldrh     r0, [r2, #8]             ; 02109B18 b800d2e1
	lsl      r1, r0, #0x11            ; 02109B1C 8018a0e1
	lsr      r1, r1, #0x1f            ; 02109B20 a11fa0e1
	cmp      r1, #1                   ; 02109B24 010051e3
	bne      .loc_02109B3C            ; 02109B28 0300001a
	lsl      r0, r0, #0x10            ; 02109B2C 0008a0e1
	lsrs     r0, r0, #0x1f            ; 02109B30 a00fb0e1
	moveq    r0, #0                   ; 02109B34 0000a003
	streq    r0, [r4, #0x30]          ; 02109B38 30008405
.loc_02109B3C:
	ldrh     r0, [r2, #0xa]           ; 02109B3C ba00d2e1
	lsl      r1, r0, #0x11            ; 02109B40 8018a0e1
	lsr      r1, r1, #0x1f            ; 02109B44 a11fa0e1
	cmp      r1, #1                   ; 02109B48 010051e3
	bne      .loc_02109B78            ; 02109B4C 0900001a
	lsl      r0, r0, #0x10            ; 02109B50 0008a0e1
	lsrs     r0, r0, #0x1f            ; 02109B54 a00fb0e1
	moveq    r0, #0                   ; 02109B58 0000a003
	streq    r0, [r4, #0x30]          ; 02109B5C 30008405
	b        .loc_02109B78            ; 02109B60 040000ea
.loc_02109B64:
	cmp      r0, #3                   ; 02109B64 030050e3
	moveq    r0, #1                   ; 02109B68 0100a003
	streq    r0, [r4, #0x30]          ; 02109B6C 30008405
	movne    r0, #0                   ; 02109B70 0000a013
	strne    r0, [r4, #0x30]          ; 02109B74 30008415
.loc_02109B78:
	ldr      r0, [r4, #0x2c]          ; 02109B78 2c0094e5
	ldr      r1, [r4, #0x30]          ; 02109B7C 301094e5
	bl       Sub_020DFF58             ; 02109B80 f458ffeb
	ldr      r1, [r4, #0x44]          ; 02109B84 441094e5
	ldr      r2, [r4, #0x48]          ; 02109B88 482094e5
	mov      r0, r4                   ; 02109B8C 0400a0e1
	bl       Format_02109D90          ; 02109B90 7e0000eb
	pop      {r4, pc}                 ; 02109B94 1080bde8


Format_02109B98::
; General logic (not yet identified)
; arm at 0x02109B98, 0x1F8 bytes, class: format
; calls: Thunk_02088138, Sub_02087A48, Sub_02088154, Sub_020881FC, Sub_0208D780, ObjCreate, EvolutionGetLine, MsgGetStringBank7 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02109B98 f0472de9
	sub      sp, sp, #0x60            ; 02109B9C 60d04de2
	; ptr 0x021454F0
	ldr      r2, [pc, #0x1dc]         ; 02109BA0 dc219fe5
	; ptr 0x021454DC
	ldr      r1, [pc, #0x1dc]         ; 02109BA4 dc119fe5
	ldrh     r5, [r2]                 ; 02109BA8 b050d2e1
	ldrh     r4, [r2, #2]             ; 02109BAC b240d2e1
	ldrh     r3, [r1]                 ; 02109BB0 b030d1e1
	strh     r5, [sp, #0x10]          ; 02109BB4 b051cde1
	strh     r4, [sp, #0x12]          ; 02109BB8 b241cde1
	ldrh     r5, [r2, #4]             ; 02109BBC b450d2e1
	ldrh     r2, [r2, #6]             ; 02109BC0 b620d2e1
	mov      r7, #0x33                ; 02109BC4 3370a0e3
	mov      r4, r0                   ; 02109BC8 0040a0e1
	strh     r5, [sp, #0x14]          ; 02109BCC b451cde1
	strh     r2, [sp, #0x16]          ; 02109BD0 b621cde1
	ldrh     r1, [r1, #2]             ; 02109BD4 b210d1e1
	mov      r0, r7                   ; 02109BD8 0700a0e1
	add      r5, sp, #0x10            ; 02109BDC 10508de2
	strh     r3, [sp, #0xc]           ; 02109BE0 bc30cde1
	strh     r1, [sp, #0xe]           ; 02109BE4 be10cde1
	add      r8, sp, #0xc             ; 02109BE8 0c808de2
	bl       Thunk_02088138           ; 02109BEC 51f9fdeb
	mov      sl, #1                   ; 02109BF0 01a0a0e3
	mov      r6, #6                   ; 02109BF4 0660a0e3
	mov      sb, #0                   ; 02109BF8 0090a0e3
	str      r6, [sp]                 ; 02109BFC 00608de5
	mov      r0, sl                   ; 02109C00 0a00a0e1
	mov      r1, sb                   ; 02109C04 0910a0e1
	mov      r2, r7                   ; 02109C08 0720a0e1
	mov      r3, sl                   ; 02109C0C 0a30a0e1
	stmib    sp, {r5, r8}             ; 02109C10 20018de9
	bl       Sub_02087A48             ; 02109C14 8bf7fdeb
	mov      r0, r7                   ; 02109C18 0700a0e1
	bl       Sub_02088154             ; 02109C1C 4cf9fdeb
	mov      r0, r7                   ; 02109C20 0700a0e1
	bl       Sub_020881FC             ; 02109C24 74f9fdeb
	mov      r8, #2                   ; 02109C28 0280a0e3
	str      r6, [sp, #0x48]          ; 02109C2C 48608de5
	mov      r7, #5                   ; 02109C30 0570a0e3
	mov      r0, #0x18                ; 02109C34 1800a0e3
	add      r6, sp, #0x3c            ; 02109C38 3c608de2
	str      r0, [sp, #0x4c]          ; 02109C3C 4c008de5
	str      sl, [sp, #0x3c]          ; 02109C40 3ca08de5
	str      sb, [sp, #0x54]          ; 02109C44 54908de5
	str      sb, [sp, #0x58]          ; 02109C48 58908de5
	str      sb, [sp, #0x50]          ; 02109C4C 50908de5
	str      r8, [sp, #0x40]          ; 02109C50 40808de5
	str      r8, [sp, #0x5c]          ; 02109C54 5c808de5
	str      r7, [sp, #0x44]          ; 02109C58 44708de5
	mov      r0, r6                   ; 02109C5C 0600a0e1
	bl       Sub_0208D780             ; 02109C60 c60efeeb
	str      r0, [r4, #0x58]          ; 02109C64 580084e5
	ldr      r1, [sp, #0x40]          ; 02109C68 40109de5
	mov      r0, #3                   ; 02109C6C 0300a0e3
	str      r0, [sp, #0x5c]          ; 02109C70 5c008de5
	sub      r0, r0, #0x13            ; 02109C74 130040e2
	orr      r1, r1, #1               ; 02109C78 011081e3
	str      r0, [sp, #0x4c]          ; 02109C7C 4c008de5
	mov      r5, #0x10                ; 02109C80 1050a0e3
	mov      r0, r6                   ; 02109C84 0600a0e1
	str      r8, [sp, #0x44]          ; 02109C88 44808de5
	str      r1, [sp, #0x40]          ; 02109C8C 40108de5
	str      r5, [sp, #0x50]          ; 02109C90 50508de5
	bl       Sub_0208D780             ; 02109C94 b90efeeb
	str      r0, [r4, #0x5c]          ; 02109C98 5c0084e5
	mov      r2, #4                   ; 02109C9C 0420a0e3
	sub      r1, r2, #0x84            ; 02109CA0 841042e2
	str      r1, [sp, #0x4c]          ; 02109CA4 4c108de5
	sub      r1, r2, #0x64            ; 02109CA8 641042e2
	str      r8, [sp, #0x40]          ; 02109CAC 40808de5
	mov      r0, r6                   ; 02109CB0 0600a0e1
	str      sb, [sp, #0x3c]          ; 02109CB4 3c908de5
	str      sl, [sp, #0x44]          ; 02109CB8 44a08de5
	str      sb, [sp, #0x48]          ; 02109CBC 48908de5
	str      sb, [sp, #0x54]          ; 02109CC0 54908de5
	str      sb, [sp, #0x58]          ; 02109CC4 58908de5
	str      r2, [sp, #0x5c]          ; 02109CC8 5c208de5
	str      r1, [sp, #0x50]          ; 02109CCC 50108de5
	bl       Sub_0208D780             ; 02109CD0 aa0efeeb
	str      r0, [r4, #0x60]          ; 02109CD4 600084e5
	ldr      r3, [pc, #0xac]          ; 02109CD8 ac309fe5
	mov      r0, #0x23                ; 02109CDC 2300a0e3
	str      r0, [sp, #0x28]          ; 02109CE0 28008de5
	mov      r0, #8                   ; 02109CE4 0800a0e3
	str      r3, [sp, #0x18]          ; 02109CE8 18308de5
	str      r0, [sp, #0x1c]          ; 02109CEC 1c008de5
	str      r5, [sp, #0x20]          ; 02109CF0 20508de5
	strb     sb, [sp, #0x30]          ; 02109CF4 3090cde5
	strb     sb, [sp, #0x31]          ; 02109CF8 3190cde5
	add      r3, sp, #0x18            ; 02109CFC 18308de2
	str      r3, [sp]                 ; 02109D00 00308de5
	mov      r1, sl                   ; 02109D04 0a10a0e1
	mov      r2, r7                   ; 02109D08 0720a0e1
	mov      r0, #0x37                ; 02109D0C 3700a0e3
	mov      r3, sb                   ; 02109D10 0930a0e1
	bl       ObjCreate                ; 02109D14 24ebfdeb
	str      r0, [r4, #0x54]          ; 02109D18 540084e5
	ldr      r0, [r4, #0x24]          ; 02109D1C 240094e5
	ldrsh    r0, [r0]                 ; 02109D20 f000d0e1
	bl       EvolutionGetLine         ; 02109D24 0616ffeb
	cmp      r0, #0                   ; 02109D28 000050e3
	addeq    sp, sp, #0x60            ; 02109D2C 60d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02109D30 f087bd08
	ldrsh    r0, [r0, #4]             ; 02109D34 f400d0e1
	cmp      r0, #0                   ; 02109D38 000050e3
	movlt    r0, sb                   ; 02109D3C 0900a0b1
	bl       MsgGetStringBank7        ; 02109D40 cbf1ffeb
	mov      r1, r0                   ; 02109D44 0010a0e1
	ldr      r0, [r4, #0x58]          ; 02109D48 580094e5
	bl       Sub_0208D950             ; 02109D4C ff0efeeb
	ldr      r0, [r4, #0x24]          ; 02109D50 240094e5
	ldrsh    r0, [r0]                 ; 02109D54 f000d0e1
	bl       Sub_0210C28C             ; 02109D58 4b0900eb
	cmp      r0, #0                   ; 02109D5C 000050e3
	addlt    sp, sp, #0x60            ; 02109D60 60d08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02109D64 f087bdb8
	mov      r1, #0                   ; 02109D68 0010a0e3
	bl       Sub_02106018             ; 02109D6C a9f0ffeb
	mov      r1, r0                   ; 02109D70 0010a0e1
	ldr      r0, [r4, #0x54]          ; 02109D74 540094e5
	bl       ObjSetAnim               ; 02109D78 60ecfdeb
	add      sp, sp, #0x60            ; 02109D7C 60d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02109D80 f087bde8
	.word    0x021454F0          ; 02109D84
	.word    0x021454DC          ; 02109D88
	.word    0x00020065          ; 02109D8C


Format_02109D90::
; References strings: "%d%%"
; Uses multiply instructions
; arm at 0x02109D90, 0x1E0 bytes, class: format
; calls: SpeciesGetInfo, ItemGetRecord, Sub_0208D848, MsgGetStringBank7, Sub_0208D950, Sub_020AD690, Sub_0208D814, Sub_0208D8E0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02109D90 f04f2de9
	sub      sp, sp, #0xc             ; 02109D94 0cd04de2
	mov      r4, r0                   ; 02109D98 0040a0e1
	ldr      r0, [r4, #0x3c]          ; 02109D9C 3c0094e5
	mov      r3, #0xc                 ; 02109DA0 0c30a0e3
	add      r5, r0, #0xc             ; 02109DA4 0c5080e2
	mov      r0, #0x3c                ; 02109DA8 3c00a0e3
	mla      r5, r2, r0, r5           ; 02109DAC 925025e0
	mul      r2, r1, r3               ; 02109DB0 910302e0
	ldrh     r0, [r5, r2]             ; 02109DB4 b20095e1
	add      r5, r5, r2               ; 02109DB8 025085e0
	tst      r0, #1                   ; 02109DBC 010010e3
	beq      .loc_02109E34            ; 02109DC0 1b00000a
	tst      r0, #8                   ; 02109DC4 080010e3
	beq      .loc_02109E2C            ; 02109DC8 1700000a
	ldr      r1, [r5, #4]             ; 02109DCC 041095e5
	mov      r6, #0                   ; 02109DD0 0060a0e3
	ldrsb    r0, [r1, #2]             ; 02109DD4 d200d1e1
	cmp      r0, #0                   ; 02109DD8 000050e3
	ldrsh    r0, [r1, #4]             ; 02109DDC f400d1e1
	bne      .loc_02109DFC            ; 02109DE0 0500001a
	bl       SpeciesGetInfo           ; 02109DE4 7b8afeeb
	cmp      r0, #0                   ; 02109DE8 000050e3
	ldrne    r0, [r0, #4]             ; 02109DEC 04009015
	cmpne    r0, #0                   ; 02109DF0 00005013
	ldrshne  r6, [r0, #0xc]           ; 02109DF4 fc60d011
	b        .loc_02109E38            ; 02109DF8 0e0000ea
.loc_02109DFC:
	bl       ItemGetRecord            ; 02109DFC b88afeeb
	cmp      r0, #0                   ; 02109E00 000050e3
	ldrshne  r6, [r0, #4]             ; 02109E04 f460d011
	ldr      r0, [r5, #4]             ; 02109E08 040095e5
	ldrsb    r0, [r0, #2]             ; 02109E0C d200d0e1
	cmp      r0, #3                   ; 02109E10 030050e3
	bne      .loc_02109E38            ; 02109E14 0700001a
	ldrh     r0, [r5, #8]             ; 02109E18 b800d5e1
	lsl      r0, r0, #0x11            ; 02109E1C 8008a0e1
	lsrs     r0, r0, #0x1f            ; 02109E20 a00fb0e1
	moveq    r6, #3                   ; 02109E24 0360a003
	b        .loc_02109E38            ; 02109E28 020000ea
.loc_02109E2C:
	mov      r6, #0x208               ; 02109E2C 826fa0e3
	b        .loc_02109E38            ; 02109E30 000000ea
.loc_02109E34:
	sub      r6, r3, #0xd             ; 02109E34 0d6043e2
.loc_02109E38:
	cmp      r6, #0                   ; 02109E38 000056e3
	bge      .loc_02109E4C            ; 02109E3C 020000aa
	ldr      r0, [r4, #0x5c]          ; 02109E40 5c0094e5
	bl       Sub_0208D848             ; 02109E44 7f0efeeb
	b        .loc_02109E60            ; 02109E48 040000ea
.loc_02109E4C:
	mov      r0, r6                   ; 02109E4C 0600a0e1
	bl       MsgGetStringBank7        ; 02109E50 87f1ffeb
	mov      r1, r0                   ; 02109E54 0010a0e1
	ldr      r0, [r4, #0x5c]          ; 02109E58 5c0094e5
	bl       Sub_0208D950             ; 02109E5C bb0efeeb
.loc_02109E60:
	ldr      r1, [r5, #4]             ; 02109E60 041095e5
	mvn      fp, #0                   ; 02109E64 00b0e0e3
	cmp      r1, #0                   ; 02109E68 000051e3
	beq      .loc_02109E88            ; 02109E6C 0500000a
	ldrsb    r0, [r1, #2]             ; 02109E70 d200d1e1
	cmp      r0, #0                   ; 02109E74 000050e3
	bne      .loc_02109E88            ; 02109E78 0200001a
	ldrsh    r0, [r1, #4]             ; 02109E7C f400d1e1
	bl       Sub_020AD690             ; 02109E80 028efeeb
	mov      fp, r0                   ; 02109E84 00b0a0e1
.loc_02109E88:
	cmp      fp, #0                   ; 02109E88 00005be3
	bge      .loc_02109EA0            ; 02109E8C 030000aa
	ldr      r0, [r4, #0x60]          ; 02109E90 600094e5
	bl       Sub_0208D848             ; 02109E94 6b0efeeb
	add      sp, sp, #0xc             ; 02109E98 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02109E9C f08fbde8
.loc_02109EA0:
	; ptr 0x021454E8
	ldr      r2, [pc, #0xbc]          ; 02109EA0 bc209fe5
	; ptr 0x021454E0
	ldr      r1, [pc, #0xbc]          ; 02109EA4 bc109fe5
	ldrb     r0, [r2]                 ; 02109EA8 0000d2e5
	ldrb     sl, [r2, #1]             ; 02109EAC 01a0d2e5
	ldrb     sb, [r2, #2]             ; 02109EB0 0290d2e5
	ldrb     r8, [r2, #3]             ; 02109EB4 0380d2e5
	ldrb     r7, [r2, #4]             ; 02109EB8 0470d2e5
	ldrb     r6, [r2, #5]             ; 02109EBC 0560d2e5
	ldrb     r5, [r1]                 ; 02109EC0 0050d1e5
	ldrb     lr, [r1, #1]             ; 02109EC4 01e0d1e5
	ldrb     ip, [r1, #2]             ; 02109EC8 02c0d1e5
	ldrb     r3, [r1, #3]             ; 02109ECC 0330d1e5
	ldrb     r2, [r1, #4]             ; 02109ED0 0420d1e5
	ldrb     r1, [r1, #5]             ; 02109ED4 0510d1e5
	strb     r0, [sp, #6]             ; 02109ED8 0600cde5
	strb     sl, [sp, #7]             ; 02109EDC 07a0cde5
	strb     sb, [sp, #8]             ; 02109EE0 0890cde5
	ldr      r0, [r4, #0x48]          ; 02109EE4 480094e5
	add      sl, sp, #6               ; 02109EE8 06a08de2
	add      sb, sp, #0               ; 02109EEC 00908de2
	strb     r8, [sp, #9]             ; 02109EF0 0980cde5
	strb     r7, [sp, #0xa]           ; 02109EF4 0a70cde5
	strb     r6, [sp, #0xb]           ; 02109EF8 0b60cde5
	ldrb     r6, [sl, r0]             ; 02109EFC 0060dae7
	strb     r5, [sp]                 ; 02109F00 0050cde5
	strb     lr, [sp, #1]             ; 02109F04 01e0cde5
	lsl      r6, r6, #3               ; 02109F08 8661a0e1
	asr      r5, r6, #1               ; 02109F0C c650a0e1
	add      r5, r6, r5, lsr #30      ; 02109F10 255f86e0
	strb     ip, [sp, #2]             ; 02109F14 02c0cde5
	strb     r3, [sp, #3]             ; 02109F18 0330cde5
	strb     r1, [sp, #5]             ; 02109F1C 0510cde5
	strb     r2, [sp, #4]             ; 02109F20 0420cde5
	ldrb     r2, [sb, r0]             ; 02109F24 0020d9e7
	asr      r5, r5, #2               ; 02109F28 4551a0e1
	ldr      r0, [r4, #0x60]          ; 02109F2C 600094e5
	lsl      r3, r2, #3               ; 02109F30 8231a0e1
	asr      r2, r3, #1               ; 02109F34 c320a0e1
	add      r2, r3, r2, lsr #30      ; 02109F38 222f83e0
	asr      r2, r2, #2               ; 02109F3C 4221a0e1
	add      r1, r5, #0x80            ; 02109F40 801085e2
	add      r2, r2, #0x60            ; 02109F44 602082e2
	bl       Sub_0208D814             ; 02109F48 310efeeb
	ldr      r0, [r4, #0x60]          ; 02109F4C 600094e5
	; string "%d%%"
	ldr      r1, [pc, #0x14]          ; 02109F50 14109fe5
	mov      r2, fp                   ; 02109F54 0b20a0e1
	bl       Sub_0208D8E0             ; 02109F58 600efeeb
	add      sp, sp, #0xc             ; 02109F5C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02109F60 f08fbde8
	.word    0x021454E8          ; 02109F64
	.word    0x021454E0          ; 02109F68
	; ptr to string "%d%%"
	.word    0x0215B404          ; 02109F6C


Sub_02109F70::
; General logic (not yet identified)
; arm at 0x02109F70, 0x6C bytes
; calls: ObjDestroy, Sub_0208D7D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02109F70 38402de9
	mov      r5, r0                   ; 02109F74 0050a0e1
	ldr      r0, [r5, #0x54]          ; 02109F78 540095e5
	mvn      r4, #0                   ; 02109F7C 0040e0e3
	cmp      r0, r4                   ; 02109F80 040050e1
	beq      .loc_02109F90            ; 02109F84 0100000a
	bl       ObjDestroy               ; 02109F88 85ebfdeb
	str      r4, [r5, #0x54]          ; 02109F8C 544085e5
.loc_02109F90:
	ldr      r0, [r5, #0x58]          ; 02109F90 580095e5
	cmp      r0, #0                   ; 02109F94 000050e3
	beq      .loc_02109FA8            ; 02109F98 0200000a
	bl       Sub_0208D7D4             ; 02109F9C 0c0efeeb
	mov      r0, #0                   ; 02109FA0 0000a0e3
	str      r0, [r5, #0x58]          ; 02109FA4 580085e5
.loc_02109FA8:
	ldr      r0, [r5, #0x5c]          ; 02109FA8 5c0095e5
	cmp      r0, #0                   ; 02109FAC 000050e3
	beq      .loc_02109FC0            ; 02109FB0 0200000a
	bl       Sub_0208D7D4             ; 02109FB4 060efeeb
	mov      r0, #0                   ; 02109FB8 0000a0e3
	str      r0, [r5, #0x5c]          ; 02109FBC 5c0085e5
.loc_02109FC0:
	ldr      r0, [r5, #0x60]          ; 02109FC0 600095e5
	cmp      r0, #0                   ; 02109FC4 000050e3
	popeq    {r3, r4, r5, pc}         ; 02109FC8 3880bd08
	bl       Sub_0208D7D4             ; 02109FCC 000efeeb
	mov      r0, #0                   ; 02109FD0 0000a0e3
	str      r0, [r5, #0x60]          ; 02109FD4 600085e5
	pop      {r3, r4, r5, pc}         ; 02109FD8 3880bde8


Sub_02109FDC::
; General logic (not yet identified)
; arm at 0x02109FDC, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02109FDC 08402de9
	ldr      r0, [pc, #0x14]          ; 02109FE0 14009fe5
	ldr      r0, [r0]                 ; 02109FE4 000090e5
	cmp      r0, #0                   ; 02109FE8 000050e3
	moveq    r0, #0                   ; 02109FEC 0000a003
	popeq    {r3, pc}                 ; 02109FF0 0880bd08
	bl       TaskFindById             ; 02109FF4 58bcfdeb
	pop      {r3, pc}                 ; 02109FF8 0880bde8
	.word    0x0223BB74          ; 02109FFC


Sub_0210A000::
; Leaf function (calls nothing)
; arm at 0x0210A000, 0x1C bytes
; called from 2 known site(s)
	.arm
	mov      r1, #0                   ; 0210A000 0010a0e3
	str      r1, [r0]                 ; 0210A004 001080e5
	strh     r1, [r0, #8]             ; 0210A008 b810c0e1
	strh     r1, [r0, #0xa]           ; 0210A00C ba10c0e1
	strh     r1, [r0, #0xc]           ; 0210A010 bc10c0e1
	strh     r1, [r0, #0xe]           ; 0210A014 be10c0e1
	bx       lr                       ; 0210A018 1eff2fe1

