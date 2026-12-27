; timer/timer_0238799C.s  0x0238799C-0x0238A770  (timer)
; Hardware timers. Categories are heuristic.

	.text


Thunk_0238799C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0238799C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0238799C 04009fe5
	ldr      ip, [pc, #4]             ; 023879A0 04c09fe5
	bx       ip                       ; 023879A4 1cff2fe1
	.word    0x03808044          ; 023879A8
	.word    0x037FDDF8          ; 023879AC


Sub_023879B0::
; Leaf function (calls nothing)
; arm at 0x023879B0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 023879B0 0c009fe5
	ldr      ip, [pc, #0xc]           ; 023879B4 0cc09fe5
	mov      r1, #2                   ; 023879B8 0210a0e3
	mov      r2, #0                   ; 023879BC 0020a0e3
	bx       ip                       ; 023879C0 1cff2fe1
	.word    0x03808024          ; 023879C4
	.word    0x037FCC30          ; 023879C8


Thunk_023879CC::
; Thunk/veneer: forwards control to another routine
; arm at 0x023879CC, 0x4 bytes
; called from 2 known site(s)
	.arm
	bx       lr                       ; 023879CC 1eff2fe1


Thunk_023879D0::
; Thunk/veneer: forwards control to another routine
; arm at 0x023879D0, 0x4 bytes
; called from 2 known site(s)
	.arm
	bx       lr                       ; 023879D0 1eff2fe1


Sub_023879D4::
; Leaf function (calls nothing)
; arm at 0x023879D4, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 023879D4 0c009fe5
	ldr      ip, [pc, #0xc]           ; 023879D8 0cc09fe5
	mov      r1, #1                   ; 023879DC 0110a0e3
	mov      r2, #0                   ; 023879E0 0020a0e3
	bx       ip                       ; 023879E4 1cff2fe1
	.word    0x03808024          ; 023879E8
	.word    0x037FCC30          ; 023879EC


Sub_023879F0::
; Contains a loop
; arm at 0x023879F0, 0xE4 bytes
; calls: Sub_02384EEC, Sub_02385EC8, Memcpy_02387B3C, Memcpy_02388880, Memcpy_0238A528, Gx3d_023870A4, Gx3d_023871DC, Thunk_023871CC ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 023879F0 f0412de9
	sub      sp, sp, #0x10            ; 023879F4 10d04de2
	ldr      r4, [pc, #0xc4]          ; 023879F8 c4409fe5
	mov      r6, #8                   ; 023879FC 0860a0e3
	ldr      r1, [pc, #0xc0]          ; 02387A00 c0109fe5
	mov      r0, r4                   ; 02387A04 0400a0e1
	mov      r2, r6                   ; 02387A08 0620a0e1
	bl       Sub_02384EEC             ; 02387A0C 36f5ffeb
	ldr      r5, [pc, #0xb4]          ; 02387A10 b4509fe5
	mov      r0, r5                   ; 02387A14 0500a0e1
	bl       Sub_02385EC8             ; 02387A18 2af9ffeb
	bl       Memcpy_02387B3C          ; 02387A1C 460000eb
	bl       Memcpy_02388880          ; 02387A20 960300eb
	bl       Memcpy_0238A528          ; 02387A24 bf0a00eb
	bl       Gx3d_023870A4            ; 02387A28 9dfdffeb
	mov      r7, #0                   ; 02387A2C 0070a0e3
	mov      r0, r7                   ; 02387A30 0700a0e1
	mov      r1, r7                   ; 02387A34 0710a0e1
	mov      r2, r7                   ; 02387A38 0720a0e1
	mov      r3, r7                   ; 02387A3C 0730a0e1
	bl       Gx3d_023871DC            ; 02387A40 e5fdffeb
	mov      r0, #0x7f                ; 02387A44 7f00a0e3
	bl       Thunk_023871CC           ; 02387A48 dffdffeb
	bl       Timer_02385D38           ; 02387A4C b9f8ffeb
	add      r3, r6, #0xaa0           ; 02387A50 aa3e86e2
	ldr      r6, [pc, #0x74]          ; 02387A54 74609fe5
	mov      r2, r0                   ; 02387A58 0020a0e1
	stmib    sp, {r6, r7}             ; 02387A5C c0008de9
	mov      r0, r5                   ; 02387A60 0500a0e1
	adds     r5, r2, #0x10000         ; 02387A64 015892e2
	adc      r2, r1, #0               ; 02387A68 0020a1e2
	mov      r1, r5                   ; 02387A6C 0510a0e1
	str      r7, [sp]                 ; 02387A70 00708de5
	bl       Timer_02386068           ; 02387A74 7bf9ffeb
	add      r6, sp, #0xc             ; 02387A78 0c608de2
	mov      r5, #1                   ; 02387A7C 0150a0e3
.loc_02387A80:
	mov      r0, r4                   ; 02387A80 0400a0e1
	mov      r1, r6                   ; 02387A84 0610a0e1
	mov      r2, r5                   ; 02387A88 0520a0e1
	mov      r8, r7                   ; 02387A8C 0780a0e1
	bl       Sub_02384FA0             ; 02387A90 42f5ffeb
	ldr      r0, [sp, #0xc]           ; 02387A94 0c009de5
	cmp      r0, #1                   ; 02387A98 010050e3
	moveq    r8, r5                   ; 02387A9C 0580a001
	bl       Sub_02387B90             ; 02387AA0 3a0000eb
	bl       Gx3d_0238A770            ; 02387AA4 310b00eb
	mov      r0, r8                   ; 02387AA8 0800a0e1
	bl       Sub_023888E4             ; 02387AAC 8c0300eb
	mov      r0, r8                   ; 02387AB0 0800a0e1
	bl       Sub_02387D7C             ; 02387AB4 b00000eb
	bl       Sub_0238A4A0             ; 02387AB8 780a00eb
	bl       Sub_023878B8             ; 02387ABC 7dffffeb
	b        .loc_02387A80            ; 02387AC0 eeffffea
	.word    0x03808024          ; 02387AC4
	.word    0x03808004          ; 02387AC8
	.word    0x03808044          ; 02387ACC
	.word    0x037FF6F0          ; 02387AD0


Sub_02387AD4::
; Leaf function (calls nothing)
; arm at 0x02387AD4, 0x50 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02387AD4 38402de9
	ldr      r4, [sp, #0x10]          ; 02387AD8 10409de5
	lsl      r5, r0, #3               ; 02387ADC 8051a0e1
	cmp      r4, #0                   ; 02387AE0 000054e3
	movne    r4, #0                   ; 02387AE4 0040a013
	moveq    r4, #1                   ; 02387AE8 0140a003
	lsl      ip, r4, #2               ; 02387AEC 04c1a0e1
	ldr      lr, [sp, #0x14]          ; 02387AF0 14e09de5
	orr      r1, ip, r1, lsl #3       ; 02387AF4 81118ce1
	orr      ip, r1, lr, lsl #1       ; 02387AF8 8ec081e1
	ldr      r4, [sp, #0x18]          ; 02387AFC 18409de5
	add      r0, r0, #0x4000000       ; 02387B00 010380e2
	orr      r4, r4, ip               ; 02387B04 0c4084e1
	strb     r4, [r0, #0x508]         ; 02387B08 0845c0e5
	add      r1, r5, #0x4000000       ; 02387B0C 011385e2
	str      r2, [r1, #0x510]         ; 02387B10 102581e5
	add      r0, r1, #0x500           ; 02387B14 050c81e2
	strh     r3, [r0, #0x14]          ; 02387B18 b431c0e1
	pop      {r3, r4, r5, lr}         ; 02387B1C 3840bde8
	bx       lr                       ; 02387B20 1eff2fe1


Sub_02387B24::
; Leaf function (calls nothing)
; arm at 0x02387B24, 0x18 bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, #0x4000000       ; 02387B24 010380e2
	ldrb     r0, [r0, #0x508]         ; 02387B28 0805d0e5
	tst      r0, #0x80                ; 02387B2C 800010e3
	movne    r0, #1                   ; 02387B30 0100a013
	moveq    r0, #0                   ; 02387B34 0000a003
	bx       lr                       ; 02387B38 1eff2fe1


Memcpy_02387B3C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02387B3C, 0x54 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x44]          ; 02387B3C 44209fe5
	mov      ip, #0                   ; 02387B40 00c0a0e3
	mov      r0, #0x54                ; 02387B44 5400a0e3
.loc_02387B48:
	mul      r1, ip, r0               ; 02387B48 9c0001e0
	strb     ip, [r2, r1]             ; 02387B4C 01c0c2e7
	add      r3, r2, r1               ; 02387B50 013082e0
	ldrb     r1, [r3, #3]             ; 02387B54 0310d3e5
	add      ip, ip, #1               ; 02387B58 01c08ce2
	bic      r1, r1, #0xf8            ; 02387B5C f810c1e3
	and      r1, r1, #0xff            ; 02387B60 ff1001e2
	bic      r1, r1, #1               ; 02387B64 0110c1e3
	strb     r1, [r3, #3]             ; 02387B68 0310c3e5
	cmp      ip, #0x10                ; 02387B6C 10005ce3
	blt      .loc_02387B48            ; 02387B70 f4ffffba
	ldr      r0, [pc, #0x10]          ; 02387B74 10009fe5
	mov      r1, #0                   ; 02387B78 0010a0e3
	str      r1, [r0, #4]             ; 02387B7C 041080e5
	str      r1, [r0]                 ; 02387B80 001080e5
	bx       lr                       ; 02387B84 1eff2fe1
	.word    0x0380853C          ; 02387B88
	.word    0x03808514          ; 02387B8C


Sub_02387B90::
; Uses multiply instructions
; Contains a loop
; arm at 0x02387B90, 0x1EC bytes
; calls: Sub_02387430, Sub_02387214, Sub_023872E0, Sub_0238738C, Sub_023874D0, Sub_02387458, Sub_023874E8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02387B90 f0472de9
	sub      sp, sp, #0x18            ; 02387B94 18d04de2
	ldr      r7, [pc, #0x1d8]         ; 02387B98 d8719fe5
	mov      r6, #0                   ; 02387B9C 0060a0e3
	mov      sb, r6                   ; 02387BA0 0690a0e1
	mov      r4, #2                   ; 02387BA4 0240a0e3
	mov      r5, #1                   ; 02387BA8 0150a0e3
	mov      sl, #0x54                ; 02387BAC 54a0a0e3
.loc_02387BB0:
	mla      r8, sb, sl, r7           ; 02387BB0 997a28e0
	ldrb     r0, [r8, #3]             ; 02387BB4 0300d8e5
	lsl      r0, r0, #0x18            ; 02387BB8 000ca0e1
	lsrs     r0, r0, #0x1b            ; 02387BBC a00db0e1
	beq      .loc_02387D10            ; 02387BC0 5200000a
	tst      r0, #2                   ; 02387BC4 020010e3
	beq      .loc_02387BD8            ; 02387BC8 0200000a
	mov      r0, sb                   ; 02387BCC 0900a0e1
	mov      r1, r6                   ; 02387BD0 0610a0e1
	bl       Sub_02387430             ; 02387BD4 15feffeb
.loc_02387BD8:
	ldrb     r0, [r8, #3]             ; 02387BD8 0300d8e5
	lsl      r0, r0, #0x18            ; 02387BDC 000ca0e1
	lsr      r0, r0, #0x1b            ; 02387BE0 a00da0e1
	tst      r0, #1                   ; 02387BE4 010010e3
	beq      .loc_02387CB4            ; 02387BE8 3100000a
	ldrb     r0, [r8, #1]             ; 02387BEC 0100d8e5
	cmp      r0, #0                   ; 02387BF0 000050e3
	beq      .loc_02387C0C            ; 02387BF4 0400000a
	cmp      r0, #1                   ; 02387BF8 010050e3
	beq      .loc_02387C64            ; 02387BFC 1800000a
	cmp      r0, #2                   ; 02387C00 020050e3
	beq      .loc_02387C90            ; 02387C04 2100000a
	b        .loc_02387D10            ; 02387C08 400000ea
.loc_02387C0C:
	ldrb     r0, [r8, #0x39]          ; 02387C0C 3900d8e5
	ldrh     ip, [r8, #0x24]          ; 02387C10 b4c2d8e1
	cmp      r0, #0                   ; 02387C14 000050e3
	ldrh     r0, [r8, #0x3e]          ; 02387C18 be03d8e1
	mov      r3, r5                   ; 02387C1C 0530a0e1
	str      r0, [sp]                 ; 02387C20 00008de5
	ldr      r2, [r8, #0x40]          ; 02387C24 402098e5
	and      r1, ip, #0xff            ; 02387C28 ff100ce2
	str      r2, [sp, #4]             ; 02387C2C 04208de5
	str      r1, [sp, #8]             ; 02387C30 08108de5
	asr      r0, ip, #8               ; 02387C34 4c04a0e1
	str      r0, [sp, #0xc]           ; 02387C38 0c008de5
	ldrh     r1, [r8, #0x26]          ; 02387C3C b612d8e1
	moveq    r3, r4                   ; 02387C40 0430a001
	str      r1, [sp, #0x10]          ; 02387C44 10108de5
	ldrb     r1, [r8, #0x23]          ; 02387C48 2310d8e5
	mov      r0, sb                   ; 02387C4C 0900a0e1
	str      r1, [sp, #0x14]          ; 02387C50 14108de5
	ldr      r1, [r8, #0x44]          ; 02387C54 441098e5
	ldrb     r2, [r8, #0x38]          ; 02387C58 3820d8e5
	bl       Sub_02387214             ; 02387C5C 6cfdffeb
	b        .loc_02387D10            ; 02387C60 2a0000ea
.loc_02387C64:
	ldrh     r3, [r8, #0x24]          ; 02387C64 b432d8e1
	ldrh     r1, [r8, #0x26]          ; 02387C68 b612d8e1
	mov      r0, sb                   ; 02387C6C 0900a0e1
	str      r1, [sp]                 ; 02387C70 00108de5
	ldrb     r1, [r8, #0x23]          ; 02387C74 2310d8e5
	and      r2, r3, #0xff            ; 02387C78 ff2003e2
	str      r1, [sp, #4]             ; 02387C7C 04108de5
	ldr      r1, [r8, #0x44]          ; 02387C80 441098e5
	asr      r3, r3, #8               ; 02387C84 4334a0e1
	bl       Sub_023872E0             ; 02387C88 94fdffeb
	b        .loc_02387D10            ; 02387C8C 1f0000ea
.loc_02387C90:
	ldrh     r2, [r8, #0x24]          ; 02387C90 b422d8e1
	ldrb     r1, [r8, #0x23]          ; 02387C94 2310d8e5
	mov      r0, sb                   ; 02387C98 0900a0e1
	str      r1, [sp]                 ; 02387C9C 00108de5
	ldrh     r3, [r8, #0x26]          ; 02387CA0 b632d8e1
	and      r1, r2, #0xff            ; 02387CA4 ff1002e2
	asr      r2, r2, #8               ; 02387CA8 4224a0e1
	bl       Sub_0238738C             ; 02387CAC b6fdffeb
	b        .loc_02387D10            ; 02387CB0 160000ea
.loc_02387CB4:
	tst      r0, #4                   ; 02387CB4 040010e3
	beq      .loc_02387CC8            ; 02387CB8 0200000a
	ldrh     r1, [r8, #0x26]          ; 02387CBC b612d8e1
	mov      r0, sb                   ; 02387CC0 0900a0e1
	bl       Sub_023874D0             ; 02387CC4 01feffeb
.loc_02387CC8:
	ldrb     r0, [r8, #3]             ; 02387CC8 0300d8e5
	lsl      r0, r0, #0x18            ; 02387CCC 000ca0e1
	lsr      r0, r0, #0x1b            ; 02387CD0 a00da0e1
	tst      r0, #8                   ; 02387CD4 080010e3
	beq      .loc_02387CF0            ; 02387CD8 0400000a
	ldrh     r2, [r8, #0x24]          ; 02387CDC b422d8e1
	mov      r0, sb                   ; 02387CE0 0900a0e1
	and      r1, r2, #0xff            ; 02387CE4 ff1002e2
	asr      r2, r2, #8               ; 02387CE8 4224a0e1
	bl       Sub_02387458             ; 02387CEC d9fdffeb
.loc_02387CF0:
	ldrb     r0, [r8, #3]             ; 02387CF0 0300d8e5
	lsl      r0, r0, #0x18            ; 02387CF4 000ca0e1
	lsr      r0, r0, #0x1b            ; 02387CF8 a00da0e1
	tst      r0, #0x10                ; 02387CFC 100010e3
	beq      .loc_02387D10            ; 02387D00 0200000a
	ldrb     r1, [r8, #0x23]          ; 02387D04 2310d8e5
	mov      r0, sb                   ; 02387D08 0900a0e1
	bl       Sub_023874E8             ; 02387D0C f5fdffeb
.loc_02387D10:
	add      sb, sb, #1               ; 02387D10 019089e2
	cmp      sb, #0x10                ; 02387D14 100059e3
	blt      .loc_02387BB0            ; 02387D18 a4ffffba
	ldr      r3, [pc, #0x54]          ; 02387D1C 54309fe5
	mov      r4, #0                   ; 02387D20 0040a0e3
	mov      r1, #0x54                ; 02387D24 5410a0e3
.loc_02387D28:
	mla      r5, r4, r1, r3           ; 02387D28 943125e0
	ldrb     r0, [r5, #3]             ; 02387D2C 0300d5e5
	lsl      r0, r0, #0x18            ; 02387D30 000ca0e1
	lsrs     r0, r0, #0x1b            ; 02387D34 a00db0e1
	beq      .loc_02387D60            ; 02387D38 0800000a
	tst      r0, #1                   ; 02387D3C 010010e3
	lslne    r0, r4, #4               ; 02387D40 0402a011
	addne    r0, r0, #0x4000000       ; 02387D44 01038012
	ldrbne   r2, [r0, #0x403]         ; 02387D48 0324d015
	orrne    r2, r2, #0x80            ; 02387D4C 80208213
	strbne   r2, [r0, #0x403]         ; 02387D50 0324c015
	ldrb     r0, [r5, #3]             ; 02387D54 0300d5e5
	bic      r0, r0, #0xf8            ; 02387D58 f800c0e3
	strb     r0, [r5, #3]             ; 02387D5C 0300c5e5
.loc_02387D60:
	add      r4, r4, #1               ; 02387D60 014084e2
	cmp      r4, #0x10                ; 02387D64 100054e3
	blt      .loc_02387D28            ; 02387D68 eeffffba
	add      sp, sp, #0x18            ; 02387D6C 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 02387D70 f047bde8
	bx       lr                       ; 02387D74 1eff2fe1
	.word    0x0380853C          ; 02387D78


Sub_02387D7C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02387D7C, 0x378 bytes
; calls: Sub_02387560, Sub_023881C0, Sub_02383648, Sub_023887A4, Memcpy_02388738, Sub_023877E0, Sub_023876BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02387D7C f84f2de9
	mov      fp, #0x8000              ; 02387D80 02b9a0e3
	mov      sl, r0                   ; 02387D84 00a0a0e1
	mov      r5, #0                   ; 02387D88 0050a0e3
	rsb      fp, fp, #0               ; 02387D8C 00b06be2
.loc_02387D90:
	ldr      r0, [pc, #0x34c]         ; 02387D90 4c039fe5
	mov      r1, #0x54                ; 02387D94 5410a0e3
	mla      r4, r5, r1, r0           ; 02387D98 950124e0
	ldrb     r2, [r4, #3]             ; 02387D9C 0320d4e5
	mov      r6, #0                   ; 02387DA0 0060a0e3
	lsl      r0, r2, #0x1f            ; 02387DA4 820fa0e1
	mov      r7, r6                   ; 02387DA8 0670a0e1
	mov      r8, r6                   ; 02387DAC 0680a0e1
	lsrs     r0, r0, #0x1f            ; 02387DB0 a00fb0e1
	beq      .loc_023880D0            ; 02387DB4 c500000a
	lsl      r0, r2, #0x1e            ; 02387DB8 020fa0e1
	lsrs     r0, r0, #0x1f            ; 02387DBC a00fb0e1
	beq      .loc_02387DEC            ; 02387DC0 0900000a
	bic      r1, r2, #0xf8            ; 02387DC4 f810c2e3
	lsl      r0, r2, #0x18            ; 02387DC8 020ca0e1
	lsr      r0, r0, #0x1b            ; 02387DCC a00da0e1
	orr      r0, r0, #1               ; 02387DD0 010080e3
	lsl      r0, r0, #0x1b            ; 02387DD4 800da0e1
	orr      r0, r1, r0, lsr #24      ; 02387DD8 200c81e1
	and      r0, r0, #0xff            ; 02387DDC ff0000e2
	bic      r0, r0, #2               ; 02387DE0 0200c0e3
	strb     r0, [r4, #3]             ; 02387DE4 0300c4e5
	b        .loc_02387E28            ; 02387DE8 0e0000ea
.loc_02387DEC:
	mov      r0, r5                   ; 02387DEC 0500a0e1
	bl       Sub_02387560             ; 02387DF0 dafdffeb
	cmp      r0, #0                   ; 02387DF4 000050e3
	bne      .loc_02387E28            ; 02387DF8 0a00001a
	ldr      r3, [r4, #0x48]          ; 02387DFC 483094e5
	cmp      r3, #0                   ; 02387E00 000053e3
	moveq    r0, r6                   ; 02387E04 0600a001
	strbeq   r0, [r4, #0x22]          ; 02387E08 2200c405
	beq      .loc_02387E24            ; 02387E0C 0400000a
	ldr      r2, [r4, #0x4c]          ; 02387E10 4c2094e5
	mov      r0, r4                   ; 02387E14 0400a0e1
	mov      r1, #1                   ; 02387E18 0110a0e3
	mov      lr, pc                   ; 02387E1C 0fe0a0e1
	bx       r3                       ; 02387E20 13ff2fe1
.loc_02387E24:
	b        .loc_02387FF0            ; 02387E24 710000ea
.loc_02387E28:
	ldrb     r0, [r4, #9]             ; 02387E28 0900d4e5
	ldrb     r1, [r4, #8]             ; 02387E2C 0810d4e5
	lsl      r2, r0, #1               ; 02387E30 8020a0e1
	ldr      r0, [pc, #0x2ac]         ; 02387E34 ac029fe5
	ldrsh    r2, [r0, r2]             ; 02387E38 f22090e1
	ldrb     r0, [r4, #5]             ; 02387E3C 0500d4e5
	add      r6, r6, r2               ; 02387E40 026086e0
	sub      r0, r1, r0               ; 02387E44 000041e0
	add      r7, r7, r0, lsl #6       ; 02387E48 007387e0
	mov      r0, r4                   ; 02387E4C 0400a0e1
	mov      r1, sl                   ; 02387E50 0a10a0e1
	bl       Sub_023881C0             ; 02387E54 d90000eb
	ldrsh    r3, [r4, #0x32]          ; 02387E58 f233d4e1
	add      r6, r6, r0               ; 02387E5C 006086e0
	cmp      r3, #0                   ; 02387E60 000053e3
	moveq    r0, #0                   ; 02387E64 0000a003
	beq      .loc_02387EB0            ; 02387E68 1000000a
	ldr      r0, [r4, #0x14]          ; 02387E6C 140094e5
	ldr      r2, [r4, #0x18]          ; 02387E70 182094e5
	cmp      r0, r2                   ; 02387E74 020050e1
	movge    r0, #0                   ; 02387E78 0000a0a3
	bge      .loc_02387EB0            ; 02387E7C 0b0000aa
	sub      r0, r2, r0               ; 02387E80 000042e0
	smull    r0, r1, r3, r0           ; 02387E84 9300c1e0
	asr      r3, r2, #0x1f            ; 02387E88 c23fa0e1
	bl       Sub_02383648             ; 02387E8C ededffeb
	cmp      sl, #0                   ; 02387E90 00005ae3
	beq      .loc_02387EB0            ; 02387E94 0500000a
	ldrb     r1, [r4, #3]             ; 02387E98 0310d4e5
	lsl      r1, r1, #0x1d            ; 02387E9C 811ea0e1
	lsrs     r1, r1, #0x1f            ; 02387EA0 a11fb0e1
	ldrne    r1, [r4, #0x14]          ; 02387EA4 14109415
	addne    r1, r1, #1               ; 02387EA8 01108112
	strne    r1, [r4, #0x14]          ; 02387EAC 14108415
.loc_02387EB0:
	add      r2, r7, r0               ; 02387EB0 002087e0
	ldrsh    r1, [r4, #0xc]           ; 02387EB4 fc10d4e1
	ldrsh    r0, [r4, #6]             ; 02387EB8 f600d4e1
	add      r1, r6, r1               ; 02387EBC 011086e0
	add      r6, r1, r0               ; 02387EC0 006081e0
	ldrsh    r1, [r4, #0xe]           ; 02387EC4 fe10d4e1
	add      r0, r4, #0x28            ; 02387EC8 280084e2
	add      r7, r2, r1               ; 02387ECC 017082e0
	bl       Sub_023887A4             ; 02387ED0 330200eb
	mov      sb, r0                   ; 02387ED4 0090a0e1
	asr      r1, r0, #0x1f            ; 02387ED8 c01fa0e1
	cmp      r1, #0                   ; 02387EDC 000051e3
	cmpeq    r0, #0                   ; 02387EE0 00005003
	beq      .loc_02387F3C            ; 02387EE4 1400000a
	ldrb     r2, [r4, #0x28]          ; 02387EE8 2820d4e5
	cmp      r2, #0                   ; 02387EEC 000052e3
	beq      .loc_02387F28            ; 02387EF0 0c00000a
	cmp      r2, #1                   ; 02387EF4 010052e3
	beq      .loc_02387F10            ; 02387EF8 0400000a
	cmp      r2, #2                   ; 02387EFC 020052e3
	lsleq    r1, r1, #6               ; 02387F00 0113a001
	orreq    r1, r1, r0, lsr #26      ; 02387F04 201d8101
	lsleq    sb, r0, #6               ; 02387F08 0093a001
	b        .loc_02387F34            ; 02387F0C 080000ea
.loc_02387F10:
	mov      r2, #0x3c                ; 02387F10 3c20a0e3
	umull    sb, r3, r0, r2           ; 02387F14 909283e0
	mov      r0, #0x3c                ; 02387F18 3c00a0e3
	mla      r3, r1, r0, r3           ; 02387F1C 913023e0
	mov      r1, r3                   ; 02387F20 0310a0e1
	b        .loc_02387F34            ; 02387F24 020000ea
.loc_02387F28:
	lsl      r1, r1, #6               ; 02387F28 0113a0e1
	orr      r1, r1, r0, lsr #26      ; 02387F2C 201d81e1
	lsl      sb, r0, #6               ; 02387F30 0093a0e1
.loc_02387F34:
	lsr      sb, sb, #0xe             ; 02387F34 2997a0e1
	orr      sb, sb, r1, lsl #18      ; 02387F38 019989e1
.loc_02387F3C:
	cmp      sl, #0                   ; 02387F3C 00005ae3
	beq      .loc_02387F4C            ; 02387F40 0100000a
	add      r0, r4, #0x28            ; 02387F44 280084e2
	bl       Memcpy_02388738          ; 02387F48 fa0100eb
.loc_02387F4C:
	ldrb     r0, [r4, #0x28]          ; 02387F4C 2800d4e5
	cmp      r0, #0                   ; 02387F50 000050e3
	beq      .loc_02387F78            ; 02387F54 0700000a
	cmp      r0, #1                   ; 02387F58 010050e3
	beq      .loc_02387F6C            ; 02387F5C 0200000a
	cmp      r0, #2                   ; 02387F60 020050e3
	addeq    r8, r8, sb               ; 02387F64 09808800
	b        .loc_02387F7C            ; 02387F68 030000ea
.loc_02387F6C:
	cmp      r6, fp                   ; 02387F6C 0b0056e1
	addgt    r6, r6, sb               ; 02387F70 096086c0
	b        .loc_02387F7C            ; 02387F74 000000ea
.loc_02387F78:
	add      r7, r7, sb               ; 02387F78 097087e0
.loc_02387F7C:
	ldrsb    r1, [r4, #0xa]           ; 02387F7C da10d4e1
	ldrb     r0, [r4, #4]             ; 02387F80 0400d4e5
	add      r8, r8, r1               ; 02387F84 018088e0
	cmp      r0, #0x7f                ; 02387F88 7f0050e3
	mulne    r0, r8, r0               ; 02387F8C 98000010
	addne    r0, r0, #0x40            ; 02387F90 40008012
	asrne    r8, r0, #7               ; 02387F94 c083a011
	ldrsb    r1, [r4, #0xb]           ; 02387F98 db10d4e1
	ldrb     r0, [r4, #2]             ; 02387F9C 0200d4e5
	add      r8, r8, r1               ; 02387FA0 018088e0
	cmp      r0, #3                   ; 02387FA4 030050e3
	bne      .loc_02388004            ; 02387FA8 1500001a
	ldr      r0, [pc, #0x138]         ; 02387FAC 38019fe5
	cmp      r6, r0                   ; 02387FB0 000056e1
	bgt      .loc_02388004            ; 02387FB4 120000ca
	ldrb     r0, [r4, #3]             ; 02387FB8 0300d4e5
	bic      r0, r0, #0xf8            ; 02387FBC f800c0e3
	orr      r0, r0, #0x10            ; 02387FC0 100080e3
	strb     r0, [r4, #3]             ; 02387FC4 0300c4e5
	ldr      r3, [r4, #0x48]          ; 02387FC8 483094e5
	cmp      r3, #0                   ; 02387FCC 000053e3
	moveq    r0, #0                   ; 02387FD0 0000a003
	strbeq   r0, [r4, #0x22]          ; 02387FD4 2200c405
	beq      .loc_02387FF0            ; 02387FD8 0400000a
	ldr      r2, [r4, #0x4c]          ; 02387FDC 4c2094e5
	mov      r0, r4                   ; 02387FE0 0400a0e1
	mov      r1, #1                   ; 02387FE4 0110a0e3
	mov      lr, pc                   ; 02387FE8 0fe0a0e1
	bx       r3                       ; 02387FEC 13ff2fe1
.loc_02387FF0:
	mov      r0, #0                   ; 02387FF0 0000a0e3
	strh     r0, [r4, #0x24]          ; 02387FF4 b402c4e1
	ldrb     r0, [r4, #3]             ; 02387FF8 0300d4e5
	bic      r0, r0, #1               ; 02387FFC 0100c0e3
	b        .loc_023880CC            ; 02388000 310000ea
.loc_02388004:
	mov      r0, r6                   ; 02388004 0600a0e1
	bl       Sub_023877E0             ; 02388008 f4fdffeb
	mov      r6, r0                   ; 0238800C 0060a0e1
	ldrh     r0, [r4, #0x3c]          ; 02388010 bc03d4e1
	mov      r1, r7                   ; 02388014 0710a0e1
	bl       Sub_023876BC             ; 02388018 a7fdffeb
	ldrb     r1, [r4, #1]             ; 0238801C 0110d4e5
	cmp      r1, #1                   ; 02388020 010051e3
	ldreq    r1, [pc, #0xc4]          ; 02388024 c4109f05
	andeq    r0, r0, r1               ; 02388028 01000000
	adds     r8, r8, #0x40            ; 0238802C 408098e2
	movmi    r8, #0                   ; 02388030 0080a043
	bmi      .loc_02388040            ; 02388034 0100004a
	cmp      r8, #0x7f                ; 02388038 7f0058e3
	movgt    r8, #0x7f                ; 0238803C 7f80a0c3
.loc_02388040:
	ldrh     r1, [r4, #0x24]          ; 02388040 b412d4e1
	cmp      r6, r1                   ; 02388044 010056e1
	beq      .loc_02388070            ; 02388048 0800000a
	strh     r6, [r4, #0x24]          ; 0238804C b462c4e1
	ldrb     r1, [r4, #3]             ; 02388050 0310d4e5
	bic      r2, r1, #0xf8            ; 02388054 f820c1e3
	lsl      r1, r1, #0x18            ; 02388058 011ca0e1
	lsr      r1, r1, #0x1b            ; 0238805C a11da0e1
	orr      r1, r1, #8               ; 02388060 081081e3
	lsl      r1, r1, #0x1b            ; 02388064 811da0e1
	orr      r1, r2, r1, lsr #24      ; 02388068 211c82e1
	strb     r1, [r4, #3]             ; 0238806C 0310c4e5
.loc_02388070:
	ldrh     r1, [r4, #0x26]          ; 02388070 b612d4e1
	cmp      r0, r1                   ; 02388074 010050e1
	beq      .loc_023880A0            ; 02388078 0800000a
	strh     r0, [r4, #0x26]          ; 0238807C b602c4e1
	ldrb     r0, [r4, #3]             ; 02388080 0300d4e5
	bic      r1, r0, #0xf8            ; 02388084 f810c0e3
	lsl      r0, r0, #0x18            ; 02388088 000ca0e1
	lsr      r0, r0, #0x1b            ; 0238808C a00da0e1
	orr      r0, r0, #4               ; 02388090 040080e3
	lsl      r0, r0, #0x1b            ; 02388094 800da0e1
	orr      r0, r1, r0, lsr #24      ; 02388098 200c81e1
	strb     r0, [r4, #3]             ; 0238809C 0300c4e5
.loc_023880A0:
	ldrb     r0, [r4, #0x23]          ; 023880A0 2300d4e5
	cmp      r8, r0                   ; 023880A4 000058e1
	beq      .loc_023880D0            ; 023880A8 0800000a
	strb     r8, [r4, #0x23]          ; 023880AC 2380c4e5
	ldrb     r0, [r4, #3]             ; 023880B0 0300d4e5
	bic      r1, r0, #0xf8            ; 023880B4 f810c0e3
	lsl      r0, r0, #0x18            ; 023880B8 000ca0e1
	lsr      r0, r0, #0x1b            ; 023880BC a00da0e1
	orr      r0, r0, #0x10            ; 023880C0 100080e3
	lsl      r0, r0, #0x1b            ; 023880C4 800da0e1
	orr      r0, r1, r0, lsr #24      ; 023880C8 200c81e1
.loc_023880CC:
	strb     r0, [r4, #3]             ; 023880CC 0300c4e5
.loc_023880D0:
	add      r5, r5, #1               ; 023880D0 015085e2
	cmp      r5, #0x10                ; 023880D4 100055e3
	blt      .loc_02387D90            ; 023880D8 2cffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023880DC f84fbde8
	bx       lr                       ; 023880E0 1eff2fe1
	.word    0x0380853C          ; 023880E4
	.word    0x038076CC          ; 023880E8
	.word    0xFFFFFD2D          ; 023880EC
	.word    0x0000FFFC          ; 023880F0


Sub_023880F4::
; General logic (not yet identified)
; arm at 0x023880F4, 0x3C bytes
; calls: Sub_02388848
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 023880F4 10402de9
	mov      r4, r0                   ; 023880F8 0040a0e1
	mov      r0, #0                   ; 023880FC 0000a0e3
	strb     r0, [r4, #1]             ; 02388100 0100c4e5
	mov      lr, r2                   ; 02388104 02e0a0e1
	add      ip, r4, #0x38            ; 02388108 38c084e2
	ldm      r1, {r0, r1, r2}         ; 0238810C 070091e8
	stm      ip, {r0, r1, r2}         ; 02388110 07008ce8
	mov      r0, r4                   ; 02388114 0400a0e1
	mov      r1, r3                   ; 02388118 0310a0e1
	str      lr, [r4, #0x44]          ; 0238811C 44e084e5
	bl       Sub_02388848             ; 02388120 c80100eb
	mov      r0, #1                   ; 02388124 0100a0e3
	pop      {r4, lr}                 ; 02388128 1040bde8
	bx       lr                       ; 0238812C 1eff2fe1


Sub_02388130::
; General logic (not yet identified)
; arm at 0x02388130, 0x4C bytes
; calls: Sub_02388848
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02388130 10402de9
	ldrb     r3, [r0]                 ; 02388134 0030d0e5
	cmp      r3, #8                   ; 02388138 080053e3
	movlo    r0, #0                   ; 0238813C 0000a033
	blo      .loc_02388170            ; 02388140 0a00003a
	cmp      r3, #0xd                 ; 02388144 0d0053e3
	movhi    r0, #0                   ; 02388148 0000a083
	bhi      .loc_02388170            ; 0238814C 0700008a
	ldr      r3, [pc, #0x20]          ; 02388150 20309fe5
	str      r1, [r0, #0x44]          ; 02388154 441080e5
	mov      r4, #1                   ; 02388158 0140a0e3
	mov      r1, r2                   ; 0238815C 0210a0e1
	strb     r4, [r0, #1]             ; 02388160 0140c0e5
	strh     r3, [r0, #0x3c]          ; 02388164 bc33c0e1
	bl       Sub_02388848             ; 02388168 b60100eb
	mov      r0, r4                   ; 0238816C 0400a0e1
.loc_02388170:
	pop      {r4, lr}                 ; 02388170 1040bde8
	bx       lr                       ; 02388174 1eff2fe1
	.word    0x00001F46          ; 02388178


Sub_0238817C::
; General logic (not yet identified)
; arm at 0x0238817C, 0x44 bytes
; calls: Sub_02388848
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238817C 08402de9
	ldrb     r2, [r0]                 ; 02388180 0020d0e5
	cmp      r2, #0xe                 ; 02388184 0e0052e3
	movlo    r0, #0                   ; 02388188 0000a033
	blo      .loc_023881B4            ; 0238818C 0800003a
	cmp      r2, #0xf                 ; 02388190 0f0052e3
	movhi    r0, #0                   ; 02388194 0000a083
	bhi      .loc_023881B4            ; 02388198 0500008a
	ldr      r2, [pc, #0x18]          ; 0238819C 18209fe5
	mov      r3, #2                   ; 023881A0 0230a0e3
	strb     r3, [r0, #1]             ; 023881A4 0130c0e5
	strh     r2, [r0, #0x3c]          ; 023881A8 bc23c0e1
	bl       Sub_02388848             ; 023881AC a50100eb
	mov      r0, #1                   ; 023881B0 0100a0e3
.loc_023881B4:
	pop      {r3, lr}                 ; 023881B4 0840bde8
	bx       lr                       ; 023881B8 1eff2fe1
	.word    0x00001F46          ; 023881BC


Sub_023881C0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x023881C0, 0xA8 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 023881C0 000051e3
	beq      .loc_02388258            ; 023881C4 2300000a
	ldrb     r1, [r0, #2]             ; 023881C8 0210d0e5
	cmp      r1, #3                   ; 023881CC 030051e3
	bhi      .loc_02388258            ; 023881D0 2000008a
	add      r1, pc, r1, lsl #1       ; 023881D4 81108fe0
	ldrh     r1, [r1, #4]             ; 023881D8 b410d1e1
	add      pc, pc, r1               ; 023881DC 01f08fe0
	.word    0x002C0004          ; 023881E0
	.word    0x00640074          ; 023881E4
.loc_023881E8:
	ldr      r2, [r0, #0x10]          ; 023881E8 102090e5
	ldrb     r1, [r0, #0x1c]          ; 023881EC 1c10d0e5
	rsb      r2, r2, #0               ; 023881F0 002062e2
	mul      r1, r2, r1               ; 023881F4 920101e0
	asr      r1, r1, #8               ; 023881F8 4114a0e1
	rsbs     r1, r1, #0               ; 023881FC 001071e2
	str      r1, [r0, #0x10]          ; 02388200 101080e5
	moveq    r1, #1                   ; 02388204 0110a003
	strbeq   r1, [r0, #2]             ; 02388208 0210c005
	b        .loc_02388258            ; 0238820C 110000ea
.loc_02388210:
	ldrb     r2, [r0, #0x1d]          ; 02388210 1d20d0e5
	ldr      r1, [pc, #0x48]          ; 02388214 48109fe5
	lsl      r2, r2, #1               ; 02388218 8220a0e1
	ldrsh    r3, [r1, r2]             ; 0238821C f23091e1
	ldr      r2, [r0, #0x10]          ; 02388220 102090e5
	ldrh     r1, [r0, #0x1e]          ; 02388224 be11d0e1
	lsl      ip, r3, #7               ; 02388228 83c3a0e1
	sub      r1, r2, r1               ; 0238822C 011042e0
	str      r1, [r0, #0x10]          ; 02388230 101080e5
	cmp      r1, r3, lsl #7           ; 02388234 830351e1
	movle    r1, #2                   ; 02388238 0210a0d3
	strle    ip, [r0, #0x10]          ; 0238823C 10c080d5
	strble   r1, [r0, #2]             ; 02388240 0210c0d5
	b        .loc_02388258            ; 02388244 030000ea
.loc_02388248:
	ldr      r2, [r0, #0x10]          ; 02388248 102090e5
	ldrh     r1, [r0, #0x20]          ; 0238824C b012d0e1
	sub      r1, r2, r1               ; 02388250 011042e0
	str      r1, [r0, #0x10]          ; 02388254 101080e5
.loc_02388258:
	ldr      r0, [r0, #0x10]          ; 02388258 100090e5
	asr      r0, r0, #7               ; 0238825C c003a0e1
	bx       lr                       ; 02388260 1eff2fe1
	.word    0x038076CC          ; 02388264


Sub_02388268::
; Leaf function (calls nothing)
; arm at 0x02388268, 0x20 bytes
; called from 2 known site(s)
	.arm
	cmp      r1, #0x6d                ; 02388268 6d0051e3
	ldrge    r2, [pc, #0x10]          ; 0238826C 10209fa5
	rsblt    r1, r1, #0xff            ; 02388270 ff1061b2
	rsbge    r1, r1, #0x7f            ; 02388274 7f1061a2
	ldrbge   r1, [r2, r1]             ; 02388278 0110d2a7
	strb     r1, [r0, #0x1c]          ; 0238827C 1c10c0e5
	bx       lr                       ; 02388280 1eff2fe1
	.word    0x038077E0          ; 02388284


Sub_02388288::
; General logic (not yet identified)
; arm at 0x02388288, 0x1C bytes
; calls: Sub_023887F4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02388288 10402de9
	mov      r4, r0                   ; 0238828C 0040a0e1
	mov      r0, r1                   ; 02388290 0100a0e1
	bl       Sub_023887F4             ; 02388294 560100eb
	strh     r0, [r4, #0x1e]          ; 02388298 be01c4e1
	pop      {r4, lr}                 ; 0238829C 1040bde8
	bx       lr                       ; 023882A0 1eff2fe1


Thunk_023882A4::
; Thunk/veneer: forwards control to another routine
; arm at 0x023882A4, 0x8 bytes
; called from 2 known site(s)
	.arm
	strb     r1, [r0, #0x1d]          ; 023882A4 1d10c0e5
	bx       lr                       ; 023882A8 1eff2fe1


Sub_023882AC::
; General logic (not yet identified)
; arm at 0x023882AC, 0x1C bytes
; calls: Sub_023887F4
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 023882AC 10402de9
	mov      r4, r0                   ; 023882B0 0040a0e1
	mov      r0, r1                   ; 023882B4 0100a0e1
	bl       Sub_023887F4             ; 023882B8 4d0100eb
	strh     r0, [r4, #0x20]          ; 023882BC b002c4e1
	pop      {r4, lr}                 ; 023882C0 1040bde8
	bx       lr                       ; 023882C4 1eff2fe1


Thunk_023882C8::
; Thunk/veneer: forwards control to another routine
; arm at 0x023882C8, 0xC bytes
; called from 2 known site(s)
	.arm
	mov      r1, #3                   ; 023882C8 0310a0e3
	strb     r1, [r0, #2]             ; 023882CC 0210c0e5
	bx       lr                       ; 023882D0 1eff2fe1


Sub_023882D4::
; Leaf function (calls nothing)
; arm at 0x023882D4, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldrb     r0, [r0, #3]             ; 023882D4 0300d0e5
	lsl      r0, r0, #0x1f            ; 023882D8 800fa0e1
	lsr      r0, r0, #0x1f            ; 023882DC a00fa0e1
	bx       lr                       ; 023882E0 1eff2fe1


Sub_023882E4::
; Uses multiply instructions
; Contains a loop
; arm at 0x023882E4, 0x1CC bytes
; calls: Sub_02388714
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023882E4 f84f2de9
	ldr      r4, [pc, #0x1ac]         ; 023882E8 ac419fe5
	mov      r6, r1                   ; 023882EC 0160a0e1
	ldr      r1, [r4, #4]             ; 023882F0 041094e5
	mov      r5, r3                   ; 023882F4 0350a0e1
	mvn      r1, r1                   ; 023882F8 0110e0e1
	cmp      r2, #0                   ; 023882FC 000052e3
	and      r0, r0, r1               ; 02388300 010000e0
	ldreq    r1, [r4]                 ; 02388304 00109405
	mov      r4, #0                   ; 02388308 0040a0e3
	mvneq    r1, r1                   ; 0238830C 0110e001
	andeq    r0, r0, r1               ; 02388310 01000000
	ldr      r3, [pc, #0x184]         ; 02388314 84319fe5
	ldr      fp, [pc, #0x184]         ; 02388318 84b19fe5
	mov      r7, #0                   ; 0238831C 0070a0e3
	mov      sb, r4                   ; 02388320 0490a0e1
	mvn      r1, #0                   ; 02388324 0010e0e3
.loc_02388328:
	ldrb     r2, [fp, sb]             ; 02388328 0920dbe7
	mov      r8, #1                   ; 0238832C 0180a0e3
	tst      r0, r8, lsl r2           ; 02388330 180210e1
	beq      .loc_023883AC            ; 02388334 1c00000a
	ldr      r8, [pc, #0x168]         ; 02388338 68819fe5
	mov      sl, #0x54                ; 0238833C 54a0a0e3
	mla      sl, r2, sl, r8           ; 02388340 928a2ae0
	cmp      r4, #0                   ; 02388344 000054e3
	moveq    r4, sl                   ; 02388348 0a40a001
	beq      .loc_023883AC            ; 0238834C 1600000a
	ldrb     r8, [r4, #0x22]          ; 02388350 2280d4e5
	ldrb     r2, [sl, #0x22]          ; 02388354 2220dae5
	cmp      r2, r8                   ; 02388358 080052e1
	bhi      .loc_023883AC            ; 0238835C 1200008a
	bne      .loc_023883A8            ; 02388360 1000001a
	ldrh     r2, [r4, #0x24]          ; 02388364 b422d4e1
	ldrh     r8, [sl, #0x24]          ; 02388368 b482dae1
	lsl      ip, r2, #0x18            ; 0238836C 02cca0e1
	lsr      ip, ip, #0x14            ; 02388370 2ccaa0e1
	ldrb     r2, [r3, r2, asr #8]     ; 02388374 4224d3e7
	lsl      lr, r8, #0x18            ; 02388378 08eca0e1
	asr      r2, ip, r2               ; 0238837C 5c22a0e1
	lsr      ip, lr, #0x14            ; 02388380 2ecaa0e1
	ldrb     r8, [r3, r8, asr #8]     ; 02388384 4884d3e7
	cmp      r2, ip, asr r8           ; 02388388 5c0852e1
	beq      .loc_0238839C            ; 0238838C 0200000a
	movlt    r2, #1                   ; 02388390 0120a0b3
	movge    r2, r1                   ; 02388394 0120a0a1
	b        .loc_023883A0            ; 02388398 000000ea
.loc_0238839C:
	mov      r2, r7                   ; 0238839C 0720a0e1
.loc_023883A0:
	cmp      r2, #0                   ; 023883A0 000052e3
	bge      .loc_023883AC            ; 023883A4 000000aa
.loc_023883A8:
	mov      r4, sl                   ; 023883A8 0a40a0e1
.loc_023883AC:
	add      sb, sb, #1               ; 023883AC 019089e2
	cmp      sb, #0x10                ; 023883B0 100059e3
	blt      .loc_02388328            ; 023883B4 dbffffba
	cmp      r4, #0                   ; 023883B8 000054e3
	moveq    r0, #0                   ; 023883BC 0000a003
	beq      .loc_02388494            ; 023883C0 3300000a
	ldrb     r0, [r4, #0x22]          ; 023883C4 2200d4e5
	cmp      r6, r0                   ; 023883C8 000056e1
	movlt    r0, #0                   ; 023883CC 0000a0b3
	blt      .loc_02388494            ; 023883D0 2f0000ba
	ldr      r3, [r4, #0x48]          ; 023883D4 483094e5
	cmp      r3, #0                   ; 023883D8 000053e3
	beq      .loc_023883F4            ; 023883DC 0400000a
	ldr      r2, [r4, #0x4c]          ; 023883E0 4c2094e5
	mov      r0, r4                   ; 023883E4 0400a0e1
	mov      r1, #0                   ; 023883E8 0010a0e3
	mov      lr, pc                   ; 023883EC 0fe0a0e1
	bx       r3                       ; 023883F0 13ff2fe1
.loc_023883F4:
	ldrb     r0, [r4, #3]             ; 023883F4 0300d4e5
	mov      r2, #0x7f                ; 023883F8 7f20a0e3
	bic      r0, r0, #0xf8            ; 023883FC f800c0e3
	orr      r0, r0, #0x10            ; 02388400 100080e3
	and      r0, r0, #0xff            ; 02388404 ff0000e2
	bic      r1, r0, #1               ; 02388408 0110c0e3
	strb     r1, [r4, #3]             ; 0238840C 0310c4e5
	str      r7, [r4, #0x50]          ; 02388410 507084e5
	ldr      r0, [sp, #0x28]          ; 02388414 28009de5
	str      r5, [r4, #0x48]          ; 02388418 485084e5
	str      r0, [r4, #0x4c]          ; 0238841C 4c0084e5
	and      r0, r1, #0xff            ; 02388420 ff0001e2
	str      r7, [r4, #0x34]          ; 02388424 347084e5
	strb     r6, [r4, #0x22]          ; 02388428 2260c4e5
	bic      r0, r0, #2               ; 0238842C 0200c0e3
	and      r0, r0, #0xff            ; 02388430 ff0000e2
	strh     r2, [r4, #0x24]          ; 02388434 b422c4e1
	orr      r0, r0, #4               ; 02388438 040080e3
	strb     r0, [r4, #3]             ; 0238843C 0300c4e5
	mov      r0, #0x3c                ; 02388440 3c00a0e3
	strb     r0, [r4, #8]             ; 02388444 0800c4e5
	strb     r0, [r4, #5]             ; 02388448 0500c4e5
	strb     r2, [r4, #9]             ; 0238844C 0920c4e5
	strb     r7, [r4, #0xa]           ; 02388450 0a70c4e5
	strh     r7, [r4, #0xc]           ; 02388454 bc70c4e1
	strh     r7, [r4, #6]             ; 02388458 b670c4e1
	strh     r7, [r4, #0xe]           ; 0238845C be70c4e1
	strb     r7, [r4, #0xb]           ; 02388460 0b70c4e5
	strb     r2, [r4, #4]             ; 02388464 0420c4e5
	strh     r7, [r4, #0x32]          ; 02388468 b273c4e1
	str      r7, [r4, #0x18]          ; 0238846C 187084e5
	str      r7, [r4, #0x14]          ; 02388470 147084e5
	ldr      r1, [pc, #0x30]          ; 02388474 30109fe5
	strb     r7, [r4, #0x1c]          ; 02388478 1c70c4e5
	strh     r1, [r4, #0x1e]          ; 0238847C be11c4e1
	strb     r2, [r4, #0x1d]          ; 02388480 1d20c4e5
	add      r0, r4, #0x28            ; 02388484 280084e2
	strh     r1, [r4, #0x20]          ; 02388488 b012c4e1
	bl       Sub_02388714             ; 0238848C a00000eb
	mov      r0, r4                   ; 02388490 0400a0e1
.loc_02388494:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02388494 f84fbde8
	bx       lr                       ; 02388498 1eff2fe1
	.word    0x03808514          ; 0238849C
	.word    0x038077CC          ; 023884A0
	.word    0x038077D0          ; 023884A4
	.word    0x0380853C          ; 023884A8
	.word    0x0000FFFF          ; 023884AC


Sub_023884B0::
; Leaf function (calls nothing)
; arm at 0x023884B0, 0x14 bytes
; called from 5 known site(s)
	.arm
	cmp      r0, #0                   ; 023884B0 000050e3
	movne    r1, #0                   ; 023884B4 0010a013
	strne    r1, [r0, #0x48]          ; 023884B8 48108015
	strne    r1, [r0, #0x4c]          ; 023884BC 4c108015
	bx       lr                       ; 023884C0 1eff2fe1


Sub_023884C4::
; Uses multiply instructions
; Contains a loop
; arm at 0x023884C4, 0xB0 bytes
; calls: Sub_02387430, Sub_023884B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023884C4 f84f2de9
	mov      r5, #0                   ; 023884C8 0050a0e3
	ldr      r7, [pc, #0x98]          ; 023884CC 98709fe5
	ldr      r4, [pc, #0x98]          ; 023884D0 98409fe5
	mov      sl, r0                   ; 023884D4 00a0a0e1
	mov      sb, r5                   ; 023884D8 0590a0e1
	mov      r6, #1                   ; 023884DC 0160a0e3
	mov      fp, #0x54                ; 023884E0 54b0a0e3
	b        .loc_02388554            ; 023884E4 1a0000ea
.loc_023884E8:
	tst      sl, #1                   ; 023884E8 01001ae3
	beq      .loc_0238854C            ; 023884EC 1600000a
	ldr      r0, [r4, #4]             ; 023884F0 040094e5
	mla      r8, sb, fp, r7           ; 023884F4 997b28e0
	tst      r0, r6, lsl sb           ; 023884F8 160910e1
	bne      .loc_0238854C            ; 023884FC 1200001a
	ldr      r3, [r8, #0x48]          ; 02388500 483098e5
	cmp      r3, #0                   ; 02388504 000053e3
	beq      .loc_02388520            ; 02388508 0400000a
	ldr      r2, [r8, #0x4c]          ; 0238850C 4c2098e5
	mov      r0, r8                   ; 02388510 0800a0e1
	mov      r1, #0                   ; 02388514 0010a0e3
	mov      lr, pc                   ; 02388518 0fe0a0e1
	bx       r3                       ; 0238851C 13ff2fe1
.loc_02388520:
	mov      r0, sb                   ; 02388520 0900a0e1
	mov      r1, r5                   ; 02388524 0510a0e1
	bl       Sub_02387430             ; 02388528 c0fbffeb
	strb     r5, [r8, #0x22]          ; 0238852C 2250c8e5
	mov      r0, r8                   ; 02388530 0800a0e1
	bl       Sub_023884B0             ; 02388534 ddffffeb
	ldrb     r0, [r8, #3]             ; 02388538 0300d8e5
	bic      r0, r0, #0xf8            ; 0238853C f800c0e3
	and      r0, r0, #0xff            ; 02388540 ff0000e2
	bic      r0, r0, #1               ; 02388544 0100c0e3
	strb     r0, [r8, #3]             ; 02388548 0300c8e5
.loc_0238854C:
	add      sb, sb, #1               ; 0238854C 019089e2
	lsr      sl, sl, #1               ; 02388550 aaa0a0e1
.loc_02388554:
	cmp      sb, #0x10                ; 02388554 100059e3
	bge      .loc_02388564            ; 02388558 010000aa
	cmp      sl, #0                   ; 0238855C 00005ae3
	bne      .loc_023884E8            ; 02388560 e0ffff1a
.loc_02388564:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02388564 f84fbde8
	bx       lr                       ; 02388568 1eff2fe1
	.word    0x0380853C          ; 0238856C
	.word    0x03808514          ; 02388570


Sub_02388574::
; Uses multiply instructions
; Contains a loop
; arm at 0x02388574, 0xD4 bytes
; calls: Sub_02387430, Sub_023884B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02388574 f84f2de9
	mov      sl, r0                   ; 02388578 00a0a0e1
	ldr      r4, [pc, #0xbc]          ; 0238857C bc409fe5
	ldr      r5, [pc, #0xbc]          ; 02388580 bc509fe5
	mov      sb, r1                   ; 02388584 0190a0e1
	mov      r7, sl                   ; 02388588 0a70a0e1
	mov      r8, #0                   ; 0238858C 0080a0e3
	mov      fp, #1                   ; 02388590 01b0a0e3
	b        .loc_0238860C            ; 02388594 1c0000ea
.loc_02388598:
	tst      r7, #1                   ; 02388598 010017e3
	beq      .loc_02388604            ; 0238859C 1800000a
	mov      r0, #0x54                ; 023885A0 5400a0e3
	ldr      r1, [r4, #4]             ; 023885A4 041094e5
	mla      r6, r8, r0, r5           ; 023885A8 985026e0
	tst      r1, fp, lsl r8           ; 023885AC 1b0811e1
	bne      .loc_02388604            ; 023885B0 1300001a
	ldr      r3, [r6, #0x48]          ; 023885B4 483096e5
	cmp      r3, #0                   ; 023885B8 000053e3
	beq      .loc_023885D4            ; 023885BC 0400000a
	ldr      r2, [r6, #0x4c]          ; 023885C0 4c2096e5
	mov      r0, r6                   ; 023885C4 0600a0e1
	mov      r1, #0                   ; 023885C8 0010a0e3
	mov      lr, pc                   ; 023885CC 0fe0a0e1
	bx       r3                       ; 023885D0 13ff2fe1
.loc_023885D4:
	mov      r0, r8                   ; 023885D4 0800a0e1
	mov      r1, #0                   ; 023885D8 0010a0e3
	bl       Sub_02387430             ; 023885DC 93fbffeb
	mov      r0, #0                   ; 023885E0 0000a0e3
	strb     r0, [r6, #0x22]          ; 023885E4 2200c6e5
	mov      r0, r6                   ; 023885E8 0600a0e1
	bl       Sub_023884B0             ; 023885EC afffffeb
	ldrb     r0, [r6, #3]             ; 023885F0 0300d6e5
	bic      r0, r0, #0xf8            ; 023885F4 f800c0e3
	and      r0, r0, #0xff            ; 023885F8 ff0000e2
	bic      r0, r0, #1               ; 023885FC 0100c0e3
	strb     r0, [r6, #3]             ; 02388600 0300c6e5
.loc_02388604:
	add      r8, r8, #1               ; 02388604 018088e2
	lsr      r7, r7, #1               ; 02388608 a770a0e1
.loc_0238860C:
	cmp      r8, #0x10                ; 0238860C 100058e3
	bge      .loc_0238861C            ; 02388610 010000aa
	cmp      r7, #0                   ; 02388614 000057e3
	bne      .loc_02388598            ; 02388618 deffff1a
.loc_0238861C:
	tst      sb, #1                   ; 0238861C 010019e3
	ldrne    r0, [r4]                 ; 02388620 00009415
	orrne    r0, r0, sl               ; 02388624 0a008011
	strne    r0, [r4]                 ; 02388628 00008415
	ldreq    r0, [r4, #4]             ; 0238862C 04009405
	orreq    r0, r0, sl               ; 02388630 0a008001
	streq    r0, [r4, #4]             ; 02388634 04008405
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02388638 f84fbde8
	bx       lr                       ; 0238863C 1eff2fe1
	.word    0x03808514          ; 02388640
	.word    0x0380853C          ; 02388644


Sub_02388648::
; Leaf function (calls nothing)
; arm at 0x02388648, 0x34 bytes
; called from 1 known site(s)
	.arm
	tst      r1, #1                   ; 02388648 010011e3
	ldrne    r1, [pc, #0x24]          ; 0238864C 24109f15
	mvnne    r0, r0                   ; 02388650 0000e011
	ldrne    r2, [r1]                 ; 02388654 00209115
	andne    r0, r2, r0               ; 02388658 00000210
	strne    r0, [r1]                 ; 0238865C 00008115
	ldreq    r1, [pc, #0x10]          ; 02388660 10109f05
	mvneq    r0, r0                   ; 02388664 0000e001
	ldreq    r2, [r1, #4]             ; 02388668 04209105
	andeq    r0, r2, r0               ; 0238866C 00000200
	streq    r0, [r1, #4]             ; 02388670 04008105
	bx       lr                       ; 02388674 1eff2fe1
	.word    0x03808514          ; 02388678


Sub_0238867C::
; Leaf function (calls nothing)
; arm at 0x0238867C, 0x1C bytes
; called from 1 known site(s)
	.arm
	tst      r0, #1                   ; 0238867C 010010e3
	ldrne    r0, [pc, #0xc]           ; 02388680 0c009f15
	ldrne    r0, [r0]                 ; 02388684 00009015
	ldreq    r0, [pc, #4]             ; 02388688 04009f05
	ldreq    r0, [r0, #4]             ; 0238868C 04009005
	bx       lr                       ; 02388690 1eff2fe1
	.word    0x03808514          ; 02388694


Sub_02388698::
; Uses multiply instructions
; Contains a loop
; arm at 0x02388698, 0x7C bytes
; calls: Sub_02387430
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02388698 f8432de9
	ldr      r5, [pc, #0x6c]          ; 0238869C 6c509fe5
	mov      r6, #0                   ; 023886A0 0060a0e3
	mov      r8, r0                   ; 023886A4 0080a0e1
	mov      r7, r1                   ; 023886A8 0170a0e1
	mov      r4, r6                   ; 023886AC 0640a0e1
	mov      sb, #0x54                ; 023886B0 5490a0e3
.loc_023886B4:
	mla      r2, r6, sb, r5           ; 023886B4 965922e0
	ldrb     r1, [r2, #3]             ; 023886B8 0310d2e5
	lsl      r0, r1, #0x1f            ; 023886BC 810fa0e1
	lsrs     r0, r0, #0x1f            ; 023886C0 a00fb0e1
	beq      .loc_023886F8            ; 023886C4 0b00000a
	ldrb     r0, [r2, #1]             ; 023886C8 0100d2e5
	cmp      r0, #0                   ; 023886CC 000050e3
	bne      .loc_023886F8            ; 023886D0 0800001a
	ldr      r0, [r2, #0x44]          ; 023886D4 440092e5
	cmp      r8, r0                   ; 023886D8 000058e1
	cmpls    r0, r7                   ; 023886DC 07005091
	bhi      .loc_023886F8            ; 023886E0 0400008a
	bic      r3, r1, #2               ; 023886E4 0230c1e3
	mov      r0, r6                   ; 023886E8 0600a0e1
	mov      r1, r4                   ; 023886EC 0410a0e1
	strb     r3, [r2, #3]             ; 023886F0 0330c2e5
	bl       Sub_02387430             ; 023886F4 4dfbffeb
.loc_023886F8:
	add      r0, r6, #1               ; 023886F8 010086e2
	and      r6, r0, #0xff            ; 023886FC ff6000e2
	cmp      r6, #0x10                ; 02388700 100056e3
	blo      .loc_023886B4            ; 02388704 eaffff3a
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 02388708 f843bde8
	bx       lr                       ; 0238870C 1eff2fe1
	.word    0x0380853C          ; 02388710


Sub_02388714::
; Leaf function (calls nothing)
; arm at 0x02388714, 0x24 bytes
; called from 2 known site(s)
	.arm
	mov      r3, #0                   ; 02388714 0030a0e3
	mov      r2, #1                   ; 02388718 0120a0e3
	mov      r1, #0x10                ; 0238871C 1010a0e3
	strb     r3, [r0]                 ; 02388720 0030c0e5
	strb     r3, [r0, #2]             ; 02388724 0230c0e5
	strb     r2, [r0, #3]             ; 02388728 0320c0e5
	strb     r1, [r0, #1]             ; 0238872C 0110c0e5
	strh     r3, [r0, #4]             ; 02388730 b430c0e1
	bx       lr                       ; 02388734 1eff2fe1


Memcpy_02388738::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02388738, 0x6C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldrh     r2, [r0, #6]             ; 02388738 b620d0e1
	ldrh     r1, [r0, #4]             ; 0238873C b410d0e1
	cmp      r2, r1                   ; 02388740 010052e1
	addlo    r1, r2, #1               ; 02388744 01108232
	strhlo   r1, [r0, #6]             ; 02388748 b610c031
	bxlo     lr                       ; 0238874C 1eff2f31
	ldrb     r1, [r0, #1]             ; 02388750 0110d0e5
	ldrh     r2, [r0, #8]             ; 02388754 b820d0e1
	lsl      ip, r1, #6               ; 02388758 01c3a0e1
	add      r1, r2, r1, lsl #6       ; 0238875C 011382e0
	lsr      r3, r1, #8               ; 02388760 2134a0e1
	b        .loc_0238876C            ; 02388764 000000ea
.loc_02388768:
	sub      r3, r3, #0x80            ; 02388768 803043e2
.loc_0238876C:
	cmp      r3, #0x80                ; 0238876C 800053e3
	bhs      .loc_02388768            ; 02388770 fcffff2a
	ldrh     r2, [r0, #8]             ; 02388774 b820d0e1
	lsl      r1, ip, #0x10            ; 02388778 0c18a0e1
	add      r1, r2, r1, lsr #16      ; 0238877C 211882e0
	strh     r1, [r0, #8]             ; 02388780 b810c0e1
	ldrh     r2, [r0, #8]             ; 02388784 b820d0e1
	lsl      r1, r3, #0x18            ; 02388788 031ca0e1
	and      r2, r2, #0xff            ; 0238878C ff2002e2
	strh     r2, [r0, #8]             ; 02388790 b820c0e1
	ldrh     r2, [r0, #8]             ; 02388794 b820d0e1
	orr      r1, r2, r1, lsr #16      ; 02388798 211882e1
	strh     r1, [r0, #8]             ; 0238879C b810c0e1
	bx       lr                       ; 023887A0 1eff2fe1


Sub_023887A4::
; Uses multiply instructions
; arm at 0x023887A4, 0x50 bytes
; calls: Sub_02387860
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 023887A4 10402de9
	mov      r4, r0                   ; 023887A8 0040a0e1
	ldrb     r0, [r4, #2]             ; 023887AC 0200d4e5
	cmp      r0, #0                   ; 023887B0 000050e3
	moveq    r0, #0                   ; 023887B4 0000a003
	beq      .loc_023887EC            ; 023887B8 0b00000a
	ldrh     r1, [r4, #6]             ; 023887BC b610d4e1
	ldrh     r0, [r4, #4]             ; 023887C0 b400d4e1
	cmp      r1, r0                   ; 023887C4 000051e1
	movlo    r0, #0                   ; 023887C8 0000a033
	blo      .loc_023887EC            ; 023887CC 0600003a
	ldrh     r0, [r4, #8]             ; 023887D0 b800d4e1
	lsr      r0, r0, #8               ; 023887D4 2004a0e1
	bl       Sub_02387860             ; 023887D8 20fcffeb
	ldrb     r1, [r4, #2]             ; 023887DC 0210d4e5
	ldrb     r2, [r4, #3]             ; 023887E0 0320d4e5
	mul      r0, r1, r0               ; 023887E4 910000e0
	mul      r0, r2, r0               ; 023887E8 920000e0
.loc_023887EC:
	pop      {r4, lr}                 ; 023887EC 1040bde8
	bx       lr                       ; 023887F0 1eff2fe1


Sub_023887F4::
; General logic (not yet identified)
; arm at 0x023887F4, 0x54 bytes
; calls: Sub_02383840
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 023887F4 08402de9
	cmp      r0, #0x7f                ; 023887F8 7f0050e3
	ldreq    r0, [pc, #0x40]          ; 023887FC 40009f05
	beq      .loc_0238883C            ; 02388800 0d00000a
	cmp      r0, #0x7e                ; 02388804 7e0050e3
	moveq    r0, #0x3c00              ; 02388808 0f0ba003
	beq      .loc_0238883C            ; 0238880C 0a00000a
	cmp      r0, #0x32                ; 02388810 320050e3
	lsllt    r0, r0, #1               ; 02388814 8000a0b1
	addlt    r0, r0, #1               ; 02388818 010080b2
	lsllt    r0, r0, #0x10            ; 0238881C 0008a0b1
	lsrlt    r0, r0, #0x10            ; 02388820 2008a0b1
	blt      .loc_0238883C            ; 02388824 040000ba
	rsb      r1, r0, #0x7e            ; 02388828 7e1060e2
	mov      r0, #0x1e00              ; 0238882C 1e0ca0e3
	bl       Sub_02383840             ; 02388830 02ecffeb
	lsl      r0, r0, #0x10            ; 02388834 0008a0e1
	lsr      r0, r0, #0x10            ; 02388838 2008a0e1
.loc_0238883C:
	pop      {r3, lr}                 ; 0238883C 0840bde8
	bx       lr                       ; 02388840 1eff2fe1
	.word    0x0000FFFF          ; 02388844


Sub_02388848::
; Leaf function (calls nothing)
; arm at 0x02388848, 0x38 bytes
; called from 3 known site(s)
	.arm
	ldrb     r2, [r0, #3]             ; 02388848 0320d0e5
	ldr      ip, [pc, #0x28]          ; 0238884C 28c09fe5
	mov      r3, #0                   ; 02388850 0030a0e3
	orr      r2, r2, #2               ; 02388854 022082e3
	bic      r2, r2, #1               ; 02388858 0120c2e3
	orr      r2, r2, #1               ; 0238885C 012082e3
	str      ip, [r0, #0x10]          ; 02388860 10c080e5
	strb     r3, [r0, #2]             ; 02388864 0230c0e5
	str      r1, [r0, #0x34]          ; 02388868 341080e5
	strh     r3, [r0, #0x30]          ; 0238886C b033c0e1
	strh     r3, [r0, #0x2e]          ; 02388870 be32c0e1
	strb     r2, [r0, #3]             ; 02388874 0320c0e5
	bx       lr                       ; 02388878 1eff2fe1
	.word    0xFFFE9680          ; 0238887C


Memcpy_02388880::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02388880, 0x64 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02388880 08402de9
	ldr      r3, [pc, #0x50]          ; 02388884 50309fe5
	mov      lr, #0                   ; 02388888 00e0a0e3
	mov      r0, #0x24                ; 0238888C 2400a0e3
.loc_02388890:
	mul      r2, lr, r0               ; 02388890 9e0002e0
	ldrb     r1, [r3, r2]             ; 02388894 0210d3e7
	add      ip, r3, r2               ; 02388898 02c083e0
	bic      r1, r1, #1               ; 0238889C 0110c1e3
	strb     r1, [r3, r2]             ; 023888A0 0210c3e7
	strb     lr, [ip, #1]             ; 023888A4 01e0cce5
	add      lr, lr, #1               ; 023888A8 01e08ee2
	cmp      lr, #0x10                ; 023888AC 10005ee3
	blt      .loc_02388890            ; 023888B0 f6ffffba
	ldr      r1, [pc, #0x24]          ; 023888B4 24109fe5
	mov      r2, #0                   ; 023888B8 0020a0e3
.loc_023888BC:
	ldrb     r0, [r1, r2, lsl #6]     ; 023888BC 0203d1e7
	bic      r0, r0, #1               ; 023888C0 0100c0e3
	strb     r0, [r1, r2, lsl #6]     ; 023888C4 0203c1e7
	add      r2, r2, #1               ; 023888C8 012082e2
	cmp      r2, #0x20                ; 023888CC 200052e3
	blt      .loc_023888BC            ; 023888D0 f9ffffba
	pop      {r3, lr}                 ; 023888D4 0840bde8
	bx       lr                       ; 023888D8 1eff2fe1
	.word    0x03808A7C          ; 023888DC
	.word    0x03808CBC          ; 023888E0


Sub_023888E4::
; Uses multiply instructions
; Contains a loop
; arm at 0x023888E4, 0x158 bytes
; calls: Sub_02389624, Sub_02389434, Sub_023893B0, Sub_023894CC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 023888E4 f0472de9
	mov      r7, #0                   ; 023888E8 0070a0e3
	mov      sl, r0                   ; 023888EC 00a0a0e1
	mov      r6, r7                   ; 023888F0 0760a0e1
	mov      r4, #1                   ; 023888F4 0140a0e3
.loc_023888F8:
	mov      r0, #0x24                ; 023888F8 2400a0e3
	mul      r0, r6, r0               ; 023888FC 960000e0
	ldr      r2, [pc, #0x12c]         ; 02388900 2c219fe5
	ldrb     r1, [r2, r0]             ; 02388904 0010d2e7
	add      r5, r2, r0               ; 02388908 005082e0
	lsl      r0, r1, #0x1f            ; 0238890C 810fa0e1
	lsrs     r0, r0, #0x1f            ; 02388910 a00fb0e1
	beq      .loc_02388A10            ; 02388914 3d00000a
	lsl      r0, r1, #0x1e            ; 02388918 010fa0e1
	lsrs     r0, r0, #0x1f            ; 0238891C a00fb0e1
	beq      .loc_02388A00            ; 02388920 3600000a
	cmp      sl, #0                   ; 02388924 00005ae3
	beq      .loc_023889D0            ; 02388928 2800000a
	lsl      r0, r1, #0x1d            ; 0238892C 810ea0e1
	lsrs     r0, r0, #0x1f            ; 02388930 a00fb0e1
	bne      .loc_023889D0            ; 02388934 2500001a
	mov      sb, #0                   ; 02388938 0090a0e3
	b        .loc_02388950            ; 0238893C 030000ea
.loc_02388940:
	ldrh     r0, [r5, #0x1c]          ; 02388940 bc01d5e1
	add      sb, sb, #1               ; 02388944 019089e2
	sub      r0, r0, #0xf0            ; 02388948 f00040e2
	strh     r0, [r5, #0x1c]          ; 0238894C bc01c5e1
.loc_02388950:
	ldrh     r0, [r5, #0x1c]          ; 02388950 bc01d5e1
	cmp      r0, #0xf0                ; 02388954 f00050e3
	bhs      .loc_02388940            ; 02388958 f8ffff2a
	mov      r8, #0                   ; 0238895C 0080a0e3
	b        .loc_02388988            ; 02388960 080000ea
.loc_02388964:
	mov      r0, r5                   ; 02388964 0500a0e1
	mov      r1, r4                   ; 02388968 0410a0e1
	bl       Sub_02389624             ; 0238896C 2c0300eb
	cmp      r0, #0                   ; 02388970 000050e3
	beq      .loc_02388984            ; 02388974 0200000a
	mov      r0, r5                   ; 02388978 0500a0e1
	bl       Sub_02389434             ; 0238897C ac0200eb
	b        .loc_02388990            ; 02388980 020000ea
.loc_02388984:
	add      r8, r8, #1               ; 02388984 018088e2
.loc_02388988:
	cmp      r8, sb                   ; 02388988 090058e1
	blt      .loc_02388964            ; 0238898C f4ffffba
.loc_02388990:
	ldr      r0, [pc, #0xa0]          ; 02388990 a0009fe5
	ldr      r2, [r0]                 ; 02388994 002090e5
	cmp      r2, #0                   ; 02388998 000052e3
	ldrbne   r1, [r5, #1]             ; 0238899C 0110d515
	movne    r0, #0x24                ; 023889A0 2400a013
	mlane    r2, r1, r0, r2           ; 023889A4 91202210
	ldrne    r0, [r2, #0x40]          ; 023889A8 40009215
	addne    r0, r0, r8               ; 023889AC 08008010
	strne    r0, [r2, #0x40]          ; 023889B0 40008215
	ldrh     r2, [r5, #0x18]          ; 023889B4 b821d5e1
	ldrh     r0, [r5, #0x1a]          ; 023889B8 ba01d5e1
	ldrh     r1, [r5, #0x1c]          ; 023889BC bc11d5e1
	mul      r0, r2, r0               ; 023889C0 920000e0
	lsl      r0, r0, #8               ; 023889C4 0004a0e1
	add      r0, r1, r0, lsr #16      ; 023889C8 200881e0
	strh     r0, [r5, #0x1c]          ; 023889CC bc01c5e1
.loc_023889D0:
	mov      r8, #0                   ; 023889D0 0080a0e3
.loc_023889D4:
	mov      r0, r5                   ; 023889D4 0500a0e1
	mov      r1, r8                   ; 023889D8 0810a0e1
	bl       Sub_023893B0             ; 023889DC 730200eb
	cmp      r0, #0                   ; 023889E0 000050e3
	beq      .loc_023889F4            ; 023889E4 0200000a
	mov      r1, r5                   ; 023889E8 0510a0e1
	mov      r2, r4                   ; 023889EC 0420a0e1
	bl       Sub_023894CC             ; 023889F0 b50200eb
.loc_023889F4:
	add      r8, r8, #1               ; 023889F4 018088e2
	cmp      r8, #0x10                ; 023889F8 100058e3
	blt      .loc_023889D4            ; 023889FC f4ffffba
.loc_02388A00:
	ldrb     r0, [r5]                 ; 02388A00 0000d5e5
	lsl      r0, r0, #0x1f            ; 02388A04 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02388A08 a00fb0e1
	orrne    r7, r7, r4, lsl r6       ; 02388A0C 14768711
.loc_02388A10:
	add      r6, r6, #1               ; 02388A10 016086e2
	cmp      r6, #0x10                ; 02388A14 100056e3
	blt      .loc_023888F8            ; 02388A18 b6ffffba
	ldr      r0, [pc, #0x14]          ; 02388A1C 14009fe5
	ldr      r0, [r0]                 ; 02388A20 000090e5
	cmp      r0, #0                   ; 02388A24 000050e3
	strne    r7, [r0, #4]             ; 02388A28 04708015
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 02388A2C f047bde8
	bx       lr                       ; 02388A30 1eff2fe1
	.word    0x03808A7C          ; 02388A34
	.word    0x03808538          ; 02388A38


Sub_02388A3C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02388A3C, 0x1C0 bytes
; calls: Sub_02389434, Memcpy_0238A0D8, Sub_02389238, Sub_023890EC, Sub_02388BFC, Sub_02389128
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02388A3C f0472de9
	mov      r6, r0                   ; 02388A40 0060a0e1
	mov      r8, #0x24                ; 02388A44 2480a0e3
	mul      sb, r6, r8               ; 02388A48 960809e0
	ldr      sl, [pc, #0x19c]         ; 02388A4C 9ca19fe5
	mov      r5, r1                   ; 02388A50 0150a0e1
	ldrb     r0, [sl, sb]             ; 02388A54 0900dae7
	mov      r4, r2                   ; 02388A58 0240a0e1
	lsl      r0, r0, #0x1f            ; 02388A5C 800fa0e1
	mov      r7, r3                   ; 02388A60 0370a0e1
	add      sb, sl, sb               ; 02388A64 09908ae0
	lsrs     r0, r0, #0x1f            ; 02388A68 a00fb0e1
	beq      .loc_02388A78            ; 02388A6C 0100000a
	mov      r0, sb                   ; 02388A70 0900a0e1
	bl       Sub_02389434             ; 02388A74 6e0200eb
.loc_02388A78:
	ldrb     r1, [sb]                 ; 02388A78 0010d9e5
	mov      r0, #0x78                ; 02388A7C 7800a0e3
	bic      r1, r1, #4               ; 02388A80 0410c1e3
	strb     r1, [sb]                 ; 02388A84 0010c9e5
	str      r7, [sb, #0x20]          ; 02388A88 207089e5
	strh     r0, [sb, #0x18]          ; 02388A8C b801c9e1
	mov      r0, #0x100               ; 02388A90 010ca0e3
	strh     r0, [sb, #0x1a]          ; 02388A94 ba01c9e1
	mov      r0, #0xf0                ; 02388A98 f000a0e3
	strh     r0, [sb, #0x1c]          ; 02388A9C bc01c9e1
	mov      r0, #0x7f                ; 02388AA0 7f00a0e3
	strb     r0, [sb, #5]             ; 02388AA4 0500c9e5
	mov      r2, #0                   ; 02388AA8 0020a0e3
	strh     r2, [sb, #6]             ; 02388AAC b620c9e1
	mov      r0, #0x40                ; 02388AB0 4000a0e3
	strb     r0, [sb, #4]             ; 02388AB4 0400c9e5
	mov      r1, #0xff                ; 02388AB8 ff10a0e3
.loc_02388ABC:
	add      r0, sb, r2               ; 02388ABC 020089e0
	add      r2, r2, #1               ; 02388AC0 012082e2
	strb     r1, [r0, #8]             ; 02388AC4 0810c0e5
	cmp      r2, #0x10                ; 02388AC8 100052e3
	blt      .loc_02388ABC            ; 02388ACC faffffba
	ldr      r0, [pc, #0x11c]         ; 02388AD0 1c019fe5
	ldr      r1, [r0]                 ; 02388AD4 001090e5
	cmp      r1, #0                   ; 02388AD8 000051e3
	beq      .loc_02388B14            ; 02388ADC 0c00000a
	ldrb     r2, [sb, #1]             ; 02388AE0 0120d9e5
	mov      r7, #0                   ; 02388AE4 0070a0e3
	mla      r1, r2, r8, r1           ; 02388AE8 921821e0
	str      r7, [r1, #0x40]          ; 02388AEC 407081e5
	mvn      r3, #0                   ; 02388AF0 0030e0e3
.loc_02388AF4:
	ldr      r1, [r0]                 ; 02388AF4 001090e5
	ldrb     r2, [sb, #1]             ; 02388AF8 0120d9e5
	mla      r1, r2, r8, r1           ; 02388AFC 921821e0
	add      r1, r1, r7, lsl #1       ; 02388B00 871081e0
	add      r7, r7, #1               ; 02388B04 017087e2
	strh     r3, [r1, #0x20]          ; 02388B08 b032c1e1
	cmp      r7, #0x10                ; 02388B0C 100057e3
	blt      .loc_02388AF4            ; 02388B10 f7ffffba
.loc_02388B14:
	bl       Memcpy_0238A0D8          ; 02388B14 6f0500eb
	movs     r8, r0                   ; 02388B18 0080b0e1
	bmi      .loc_02388BE8            ; 02388B1C 3100004a
	ldr      r7, [pc, #0xd0]          ; 02388B20 d0709fe5
	add      sl, r7, r8, lsl #6       ; 02388B24 08a387e0
	mov      r0, sl                   ; 02388B28 0a00a0e1
	bl       Sub_02389238             ; 02388B2C c10100eb
	str      r5, [sl, #0x24]          ; 02388B30 24508ae5
	add      r0, r5, r4               ; 02388B34 040085e0
	str      r0, [sl, #0x28]          ; 02388B38 28008ae5
	strb     r8, [sb, #8]             ; 02388B3C 0880c9e5
	ldr      r0, [sl, #0x28]          ; 02388B40 28009ae5
	bl       Sub_023890EC             ; 02388B44 680100eb
	mov      r0, sl                   ; 02388B48 0a00a0e1
	bl       Sub_02388BFC             ; 02388B4C 2a0000eb
	cmp      r0, #0xfe                ; 02388B50 fe0050e3
	ldrne    r0, [sl, #0x28]          ; 02388B54 28009a15
	subne    r0, r0, #1               ; 02388B58 01004012
	strne    r0, [sl, #0x28]          ; 02388B5C 28008a15
	bne      .loc_02388BB4            ; 02388B60 1300001a
	mov      r0, sl                   ; 02388B64 0a00a0e1
	bl       Sub_02389128             ; 02388B68 6e0100eb
	lsl      r0, r0, #0xf             ; 02388B6C 8007a0e1
	lsr      r8, r0, #0x10            ; 02388B70 2088a0e1
	mov      r5, #1                   ; 02388B74 0150a0e3
	b        .loc_02388BAC            ; 02388B78 0b0000ea
.loc_02388B7C:
	tst      r8, #1                   ; 02388B7C 010018e3
	beq      .loc_02388BA0            ; 02388B80 0600000a
	bl       Memcpy_0238A0D8          ; 02388B84 530500eb
	movs     r4, r0                   ; 02388B88 0040b0e1
	bmi      .loc_02388BB4            ; 02388B8C 0800004a
	add      r0, r7, r4, lsl #6       ; 02388B90 040387e0
	bl       Sub_02389238             ; 02388B94 a70100eb
	add      r0, sb, r5               ; 02388B98 050089e0
	strb     r4, [r0, #8]             ; 02388B9C 0840c0e5
.loc_02388BA0:
	lsl      r0, r8, #0xf             ; 02388BA0 8807a0e1
	add      r5, r5, #1               ; 02388BA4 015085e2
	lsr      r8, r0, #0x10            ; 02388BA8 2088a0e1
.loc_02388BAC:
	cmp      r8, #0                   ; 02388BAC 000058e3
	bne      .loc_02388B7C            ; 02388BB0 f1ffff1a
.loc_02388BB4:
	ldrb     r1, [sb]                 ; 02388BB4 0010d9e5
	ldr      r0, [pc, #0x34]          ; 02388BB8 34009fe5
	bic      r1, r1, #1               ; 02388BBC 0110c1e3
	ldr      r2, [r0]                 ; 02388BC0 002090e5
	orr      r0, r1, #1               ; 02388BC4 010081e3
	and      r0, r0, #0xff            ; 02388BC8 ff0000e2
	bic      r0, r0, #2               ; 02388BCC 0200c0e3
	strb     r0, [sb]                 ; 02388BD0 0000c9e5
	cmp      r2, #0                   ; 02388BD4 000052e3
	ldrne    r1, [r2, #4]             ; 02388BD8 04109215
	movne    r0, #1                   ; 02388BDC 0100a013
	orrne    r0, r1, r0, lsl r6       ; 02388BE0 10068111
	strne    r0, [r2, #4]             ; 02388BE4 04008215
.loc_02388BE8:
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 02388BE8 f047bde8
	bx       lr                       ; 02388BEC 1eff2fe1
	.word    0x03808A7C          ; 02388BF0
	.word    0x03808538          ; 02388BF4
	.word    0x03808CBC          ; 02388BF8


Sub_02388BFC::
; General logic (not yet identified)
; arm at 0x02388BFC, 0x60 bytes
; calls: Sub_023890EC
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02388BFC 38402de9
	ldr      r1, [pc, #0x4c]          ; 02388C00 4c109fe5
	mov      r5, r0                   ; 02388C04 0050a0e1
	ldr      r4, [r5, #0x28]          ; 02388C08 284095e5
	ldr      r0, [r1, #4]             ; 02388C0C 040091e5
	cmp      r4, r0                   ; 02388C10 000054e1
	blo      .loc_02388C24            ; 02388C14 0200003a
	ldr      r0, [r1, #8]             ; 02388C18 080091e5
	cmp      r4, r0                   ; 02388C1C 000054e1
	blo      .loc_02388C2C            ; 02388C20 0100003a
.loc_02388C24:
	mov      r0, r4                   ; 02388C24 0400a0e1
	bl       Sub_023890EC             ; 02388C28 2f0100eb
.loc_02388C2C:
	ldr      r0, [pc, #0x20]          ; 02388C2C 20009fe5
	ldr      r1, [r5, #0x28]          ; 02388C30 281095e5
	ldr      r2, [r0, #4]             ; 02388C34 042090e5
	ldr      r0, [pc, #0x18]          ; 02388C38 18009fe5
	sub      r2, r4, r2               ; 02388C3C 022044e0
	ldrb     r0, [r0, r2]             ; 02388C40 0200d0e7
	add      r1, r1, #1               ; 02388C44 011081e2
	str      r1, [r5, #0x28]          ; 02388C48 281085e5
	pop      {r3, r4, r5, lr}         ; 02388C4C 3840bde8
	bx       lr                       ; 02388C50 1eff2fe1
	.word    0x0380851C          ; 02388C54
	.word    0x03808528          ; 02388C58


Sub_02388C5C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02388C5C, 0x20 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0x24                ; 02388C5C 2410a0e3
	mul      r1, r0, r1               ; 02388C60 900101e0
	ldr      r2, [pc, #0xc]           ; 02388C64 0c209fe5
	ldrb     r0, [r2, r1]             ; 02388C68 0100d2e7
	orr      r0, r0, #2               ; 02388C6C 020080e3
	strb     r0, [r2, r1]             ; 02388C70 0100c2e7
	bx       lr                       ; 02388C74 1eff2fe1
	.word    0x03808A7C          ; 02388C78


Sub_02388C7C::
; Uses multiply instructions
; arm at 0x02388C7C, 0x30 bytes
; calls: Sub_02388A3C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02388C7C 10402de9
	mov      r4, r0                   ; 02388C80 0040a0e1
	bl       Sub_02388A3C             ; 02388C84 6cffffeb
	mov      r0, #0x24                ; 02388C88 2400a0e3
	mul      r1, r4, r0               ; 02388C8C 940001e0
	ldr      r2, [pc, #0x10]          ; 02388C90 10209fe5
	ldrb     r0, [r2, r1]             ; 02388C94 0100d2e7
	orr      r0, r0, #2               ; 02388C98 020080e3
	strb     r0, [r2, r1]             ; 02388C9C 0100c2e7
	pop      {r4, lr}                 ; 02388CA0 1040bde8
	bx       lr                       ; 02388CA4 1eff2fe1
	.word    0x03808A7C          ; 02388CA8


Sub_02388CAC::
; Uses multiply instructions
; arm at 0x02388CAC, 0x5C bytes
; calls: Sub_02389434
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02388CAC 10402de9
	mov      r4, r0                   ; 02388CB0 0040a0e1
	mov      r0, #0x24                ; 02388CB4 2400a0e3
	mul      r1, r4, r0               ; 02388CB8 940001e0
	ldr      r2, [pc, #0x3c]          ; 02388CBC 3c209fe5
	ldrb     r0, [r2, r1]             ; 02388CC0 0100d2e7
	lsl      r0, r0, #0x1f            ; 02388CC4 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02388CC8 a00fb0e1
	beq      .loc_02388CF8            ; 02388CCC 0900000a
	add      r0, r2, r1               ; 02388CD0 010082e0
	bl       Sub_02389434             ; 02388CD4 d60100eb
	ldr      r0, [pc, #0x24]          ; 02388CD8 24009fe5
	ldr      r2, [r0]                 ; 02388CDC 002090e5
	cmp      r2, #0                   ; 02388CE0 000052e3
	movne    r0, #1                   ; 02388CE4 0100a013
	ldrne    r1, [r2, #4]             ; 02388CE8 04109215
	mvnne    r0, r0, lsl r4           ; 02388CEC 1004e011
	andne    r0, r1, r0               ; 02388CF0 00000110
	strne    r0, [r2, #4]             ; 02388CF4 04008215
.loc_02388CF8:
	pop      {r4, lr}                 ; 02388CF8 1040bde8
	bx       lr                       ; 02388CFC 1eff2fe1
	.word    0x03808A7C          ; 02388D00
	.word    0x03808538          ; 02388D04


Sub_02388D08::
; Uses multiply instructions
; Contains a loop
; arm at 0x02388D08, 0x78 bytes
; calls: Sub_023893B0, Sub_02389314, Sub_0238937C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02388D08 f0412de9
	mov      r2, #0x24                ; 02388D0C 2420a0e3
	mul      r4, r0, r2               ; 02388D10 900204e0
	ldr      r5, [pc, #0x60]          ; 02388D14 60509fe5
	and      r0, r1, #0xff            ; 02388D18 ff0001e2
	ldrb     r2, [r5, r4]             ; 02388D1C 0420d5e7
	lsl      r0, r0, #0x1f            ; 02388D20 800fa0e1
	bic      r2, r2, #4               ; 02388D24 0420c2e3
	orr      r0, r2, r0, lsr #29      ; 02388D28 a00e82e1
	strb     r0, [r5, r4]             ; 02388D2C 0400c5e7
	cmp      r1, #0                   ; 02388D30 000051e3
	beq      .loc_02388D74            ; 02388D34 0e00000a
	mov      r8, #0                   ; 02388D38 0080a0e3
	mov      r6, #0x7f                ; 02388D3C 7f60a0e3
.loc_02388D40:
	mov      r1, r8                   ; 02388D40 0810a0e1
	add      r0, r5, r4               ; 02388D44 040085e0
	bl       Sub_023893B0             ; 02388D48 980100eb
	movs     r7, r0                   ; 02388D4C 0070b0e1
	beq      .loc_02388D68            ; 02388D50 0400000a
	mov      r2, r6                   ; 02388D54 0620a0e1
	add      r1, r5, r4               ; 02388D58 041085e0
	bl       Sub_02389314             ; 02388D5C 6c0100eb
	mov      r0, r7                   ; 02388D60 0700a0e1
	bl       Sub_0238937C             ; 02388D64 840100eb
.loc_02388D68:
	add      r8, r8, #1               ; 02388D68 018088e2
	cmp      r8, #0x10                ; 02388D6C 100058e3
	blt      .loc_02388D40            ; 02388D70 f2ffffba
.loc_02388D74:
	pop      {r4, r5, r6, r7, r8, lr} ; 02388D74 f041bde8
	bx       lr                       ; 02388D78 1eff2fe1
	.word    0x03808A7C          ; 02388D7C


Sub_02388D80::
; Uses multiply instructions
; Contains a loop
; arm at 0x02388D80, 0xC8 bytes
; calls: Sub_023893B0, Sub_02389314, Sub_0238937C, Thunk_0238799C, Sub_02389624, Sub_02389434, Timer_02387954
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02388D80 f8432de9
	ldr      r3, [pc, #0xb4]          ; 02388D84 b4309fe5
	mov      r2, #0x24                ; 02388D88 2420a0e3
	mla      r7, r0, r2, r3           ; 02388D8C 903227e0
	mov      r5, #0                   ; 02388D90 0050a0e3
	mov      sb, r1                   ; 02388D94 0190a0e1
	mov      r8, r5                   ; 02388D98 0580a0e1
	mov      r4, #0x7f                ; 02388D9C 7f40a0e3
.loc_02388DA0:
	mov      r0, r7                   ; 02388DA0 0700a0e1
	mov      r1, r8                   ; 02388DA4 0810a0e1
	bl       Sub_023893B0             ; 02388DA8 800100eb
	movs     r6, r0                   ; 02388DAC 0060b0e1
	beq      .loc_02388DC8            ; 02388DB0 0400000a
	mov      r1, r7                   ; 02388DB4 0710a0e1
	mov      r2, r4                   ; 02388DB8 0420a0e1
	bl       Sub_02389314             ; 02388DBC 540100eb
	mov      r0, r6                   ; 02388DC0 0600a0e1
	bl       Sub_0238937C             ; 02388DC4 6c0100eb
.loc_02388DC8:
	add      r8, r8, #1               ; 02388DC8 018088e2
	cmp      r8, #0x10                ; 02388DCC 100058e3
	blt      .loc_02388DA0            ; 02388DD0 f2ffffba
	bl       Thunk_0238799C           ; 02388DD4 f0faffeb
	mov      r4, #0                   ; 02388DD8 0040a0e3
	b        .loc_02388E04            ; 02388DDC 080000ea
.loc_02388DE0:
	mov      r0, r7                   ; 02388DE0 0700a0e1
	mov      r1, r5                   ; 02388DE4 0510a0e1
	bl       Sub_02389624             ; 02388DE8 0d0200eb
	cmp      r0, #0                   ; 02388DEC 000050e3
	beq      .loc_02388E00            ; 02388DF0 0200000a
	mov      r0, r7                   ; 02388DF4 0700a0e1
	bl       Sub_02389434             ; 02388DF8 8d0100eb
	b        .loc_02388E0C            ; 02388DFC 020000ea
.loc_02388E00:
	add      r4, r4, #1               ; 02388E00 014084e2
.loc_02388E04:
	cmp      r4, sb                   ; 02388E04 090054e1
	blo      .loc_02388DE0            ; 02388E08 f4ffff3a
.loc_02388E0C:
	bl       Timer_02387954           ; 02388E0C d0faffeb
	ldr      r0, [pc, #0x2c]          ; 02388E10 2c009fe5
	ldr      r3, [r0]                 ; 02388E14 003090e5
	cmp      r3, #0                   ; 02388E18 000053e3
	ldrbne   r1, [r7, #1]             ; 02388E1C 0110d715
	movne    r0, #0x24                ; 02388E20 2400a013
	mulne    r2, r1, r0               ; 02388E24 91000210
	addne    r1, r3, #0x40            ; 02388E28 40108312
	ldrne    r0, [r1, r2]             ; 02388E2C 02009117
	addne    r0, r0, r4               ; 02388E30 04008010
	strne    r0, [r1, r2]             ; 02388E34 02008117
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 02388E38 f843bde8
	bx       lr                       ; 02388E3C 1eff2fe1
	.word    0x03808A7C          ; 02388E40
	.word    0x03808538          ; 02388E44


Sub_02388E48::
; Uses multiply instructions
; Contains a loop
; arm at 0x02388E48, 0x6C bytes
; calls: Sub_023893B0, Sub_0238A118
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02388E48 f0412de9
	mov      r3, #0x24                ; 02388E4C 2430a0e3
	mul      r4, r0, r3               ; 02388E50 900304e0
	ldr      r5, [pc, #0x54]          ; 02388E54 54509fe5
	mov      r8, r1                   ; 02388E58 0180a0e1
	mov      r7, r2                   ; 02388E5C 0270a0e1
	mov      r6, #0                   ; 02388E60 0060a0e3
	b        .loc_02388E98            ; 02388E64 0b0000ea
.loc_02388E68:
	tst      r8, #1                   ; 02388E68 010018e3
	beq      .loc_02388E90            ; 02388E6C 0700000a
	mov      r1, r6                   ; 02388E70 0610a0e1
	add      r0, r5, r4               ; 02388E74 040085e0
	bl       Sub_023893B0             ; 02388E78 4c0100eb
	cmp      r0, #0                   ; 02388E7C 000050e3
	beq      .loc_02388E90            ; 02388E80 0200000a
	mov      r2, r7                   ; 02388E84 0720a0e1
	add      r1, r5, r4               ; 02388E88 041085e0
	bl       Sub_0238A118             ; 02388E8C a10400eb
.loc_02388E90:
	add      r6, r6, #1               ; 02388E90 016086e2
	lsr      r8, r8, #1               ; 02388E94 a880a0e1
.loc_02388E98:
	cmp      r6, #0x10                ; 02388E98 100056e3
	bge      .loc_02388EA8            ; 02388E9C 010000aa
	cmp      r8, #0                   ; 02388EA0 000058e3
	bne      .loc_02388E68            ; 02388EA4 efffff1a
.loc_02388EA8:
	pop      {r4, r5, r6, r7, r8, lr} ; 02388EA8 f041bde8
	bx       lr                       ; 02388EAC 1eff2fe1
	.word    0x03808A7C          ; 02388EB0


Sub_02388EB4::
; Uses multiply instructions
; Contains a loop
; arm at 0x02388EB4, 0x70 bytes
; calls: Sub_023893B0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02388EB4 f0412de9
	mov      r3, #0x24                ; 02388EB8 2430a0e3
	mul      r4, r0, r3               ; 02388EBC 900304e0
	lsl      r0, r2, #0x10            ; 02388EC0 0208a0e1
	ldr      r5, [pc, #0x54]          ; 02388EC4 54509fe5
	mov      r7, r1                   ; 02388EC8 0170a0e1
	mov      r6, #0                   ; 02388ECC 0060a0e3
	lsr      r8, r0, #0x10            ; 02388ED0 2088a0e1
	b        .loc_02388F08            ; 02388ED4 0b0000ea
.loc_02388ED8:
	tst      r7, #1                   ; 02388ED8 010017e3
	beq      .loc_02388F00            ; 02388EDC 0700000a
	mov      r1, r6                   ; 02388EE0 0610a0e1
	add      r0, r5, r4               ; 02388EE4 040085e0
	bl       Sub_023893B0             ; 02388EE8 300100eb
	cmp      r0, #0                   ; 02388EEC 000050e3
	strhne   r8, [r0, #0x1e]          ; 02388EF0 be81c011
	ldrbne   r1, [r0]                 ; 02388EF4 0010d015
	orrne    r1, r1, #0x80            ; 02388EF8 80108113
	strbne   r1, [r0]                 ; 02388EFC 0010c015
.loc_02388F00:
	add      r6, r6, #1               ; 02388F00 016086e2
	lsr      r7, r7, #1               ; 02388F04 a770a0e1
.loc_02388F08:
	cmp      r6, #0x10                ; 02388F08 100056e3
	bge      .loc_02388F18            ; 02388F0C 010000aa
	cmp      r7, #0                   ; 02388F10 000057e3
	bne      .loc_02388ED8            ; 02388F14 efffff1a
.loc_02388F18:
	pop      {r4, r5, r6, r7, r8, lr} ; 02388F18 f041bde8
	bx       lr                       ; 02388F1C 1eff2fe1
	.word    0x03808A7C          ; 02388F20


Sub_02388F24::
; Uses multiply instructions
; Contains a loop
; arm at 0x02388F24, 0x8C bytes
; calls: Sub_023893B0, Sub_02389434
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02388F24 f84f2de9
	ldr      r6, [pc, #0x7c]          ; 02388F28 7c609fe5
	mov      r7, #0                   ; 02388F2C 0070a0e3
	mov      sl, r0                   ; 02388F30 00a0a0e1
	mov      sb, r1                   ; 02388F34 0190a0e1
	mov      fp, r7                   ; 02388F38 07b0a0e1
	mov      r4, #0x24                ; 02388F3C 2440a0e3
.loc_02388F40:
	mul      r5, r7, r4               ; 02388F40 970405e0
	ldrb     r0, [r6, r5]             ; 02388F44 0500d6e7
	lsl      r0, r0, #0x1f            ; 02388F48 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02388F4C a00fb0e1
	beq      .loc_02388F98            ; 02388F50 1000000a
	mov      r8, fp                   ; 02388F54 0b80a0e1
	b        .loc_02388F90            ; 02388F58 0c0000ea
.loc_02388F5C:
	mov      r1, r8                   ; 02388F5C 0810a0e1
	add      r0, r6, r5               ; 02388F60 050086e0
	bl       Sub_023893B0             ; 02388F64 110100eb
	cmp      r0, #0                   ; 02388F68 000050e3
	beq      .loc_02388F8C            ; 02388F6C 0600000a
	ldr      r0, [r0, #0x28]          ; 02388F70 280090e5
	cmp      sl, r0                   ; 02388F74 00005ae1
	cmpls    r0, sb                   ; 02388F78 09005091
	bhi      .loc_02388F8C            ; 02388F7C 0200008a
	add      r0, r6, r5               ; 02388F80 050086e0
	bl       Sub_02389434             ; 02388F84 2a0100eb
	b        .loc_02388F98            ; 02388F88 020000ea
.loc_02388F8C:
	add      r8, r8, #1               ; 02388F8C 018088e2
.loc_02388F90:
	cmp      r8, #0x10                ; 02388F90 100058e3
	blt      .loc_02388F5C            ; 02388F94 f0ffffba
.loc_02388F98:
	add      r7, r7, #1               ; 02388F98 017087e2
	cmp      r7, #0x10                ; 02388F9C 100057e3
	blt      .loc_02388F40            ; 02388FA0 e6ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02388FA4 f84fbde8
	bx       lr                       ; 02388FA8 1eff2fe1
	.word    0x03808A7C          ; 02388FAC


Sub_02388FB0::
; Uses multiply instructions
; Contains a loop
; arm at 0x02388FB0, 0x5C bytes
; calls: Sub_02389434
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02388FB0 f0412de9
	ldr      r4, [pc, #0x4c]          ; 02388FB4 4c409fe5
	mov      r7, r0                   ; 02388FB8 0070a0e1
	mov      r6, r1                   ; 02388FBC 0160a0e1
	mov      r5, #0                   ; 02388FC0 0050a0e3
	mov      r8, #0x24                ; 02388FC4 2480a0e3
.loc_02388FC8:
	mul      r0, r5, r8               ; 02388FC8 950800e0
	ldrb     r1, [r4, r0]             ; 02388FCC 0010d4e7
	add      r0, r4, r0               ; 02388FD0 000084e0
	lsl      r1, r1, #0x1f            ; 02388FD4 811fa0e1
	lsrs     r1, r1, #0x1f            ; 02388FD8 a11fb0e1
	beq      .loc_02388FF4            ; 02388FDC 0400000a
	ldr      r1, [r0, #0x20]          ; 02388FE0 201090e5
	cmp      r7, r1                   ; 02388FE4 010057e1
	cmpls    r1, r6                   ; 02388FE8 06005191
	bhi      .loc_02388FF4            ; 02388FEC 0000008a
	bl       Sub_02389434             ; 02388FF0 0f0100eb
.loc_02388FF4:
	add      r5, r5, #1               ; 02388FF4 015085e2
	cmp      r5, #0x10                ; 02388FF8 100055e3
	blt      .loc_02388FC8            ; 02388FFC f1ffffba
	pop      {r4, r5, r6, r7, r8, lr} ; 02389000 f041bde8
	bx       lr                       ; 02389004 1eff2fe1
	.word    0x03808A7C          ; 02389008


Sub_0238900C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0238900C, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238900C 08402de9
	ldr      lr, [pc, #0x34]          ; 02389010 34e09fe5
	mov      ip, #0x24                ; 02389014 24c0a0e3
	mla      ip, r0, ip, lr           ; 02389018 90ec2ce0
	cmp      r3, #1                   ; 0238901C 010053e3
	beq      .loc_02389038            ; 02389020 0400000a
	cmp      r3, #2                   ; 02389024 020053e3
	beq      .loc_02389040            ; 02389028 0400000a
	cmp      r3, #4                   ; 0238902C 040053e3
	streq    r2, [ip, r1]             ; 02389030 01208c07
	b        .loc_02389044            ; 02389034 020000ea
.loc_02389038:
	strb     r2, [ip, r1]             ; 02389038 0120cce7
	b        .loc_02389044            ; 0238903C 000000ea
.loc_02389040:
	strh     r2, [ip, r1]             ; 02389040 b1208ce1
.loc_02389044:
	pop      {r3, lr}                 ; 02389044 0840bde8
	bx       lr                       ; 02389048 1eff2fe1
	.word    0x03808A7C          ; 0238904C


Sub_02389050::
; Uses multiply instructions
; Contains a loop
; arm at 0x02389050, 0x9C bytes
; calls: Sub_023893B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02389050 f84f2de9
	mov      r4, #0x24                ; 02389054 2440a0e3
	mul      r5, r0, r4               ; 02389058 900405e0
	mov      r8, r3                   ; 0238905C 0380a0e1
	lsl      r0, r8, #0x10            ; 02389060 0808a0e1
	ldr      r7, [sp, #0x28]          ; 02389064 28709de5
	mov      sl, r1                   ; 02389068 01a0a0e1
	mov      sb, r2                   ; 0238906C 0290a0e1
	mov      r6, #0                   ; 02389070 0060a0e3
	lsr      fp, r0, #0x10            ; 02389074 20b8a0e1
	and      r4, r8, #0xff            ; 02389078 ff4008e2
	b        .loc_023890D0            ; 0238907C 130000ea
.loc_02389080:
	tst      sl, #1                   ; 02389080 01001ae3
	beq      .loc_023890C8            ; 02389084 0f00000a
	ldr      r0, [pc, #0x58]          ; 02389088 58009fe5
	mov      r1, r6                   ; 0238908C 0610a0e1
	add      r0, r0, r5               ; 02389090 050080e0
	bl       Sub_023893B0             ; 02389094 c50000eb
	cmp      r0, #0                   ; 02389098 000050e3
	beq      .loc_023890C8            ; 0238909C 0900000a
	cmp      r7, #1                   ; 023890A0 010057e3
	beq      .loc_023890BC            ; 023890A4 0400000a
	cmp      r7, #2                   ; 023890A8 020057e3
	beq      .loc_023890C4            ; 023890AC 0400000a
	cmp      r7, #4                   ; 023890B0 040057e3
	streq    r8, [r0, sb]             ; 023890B4 09808007
	b        .loc_023890C8            ; 023890B8 020000ea
.loc_023890BC:
	strb     r4, [r0, sb]             ; 023890BC 0940c0e7
	b        .loc_023890C8            ; 023890C0 000000ea
.loc_023890C4:
	strh     fp, [r0, sb]             ; 023890C4 b9b080e1
.loc_023890C8:
	add      r6, r6, #1               ; 023890C8 016086e2
	lsr      sl, sl, #1               ; 023890CC aaa0a0e1
.loc_023890D0:
	cmp      r6, #0x10                ; 023890D0 100056e3
	bge      .loc_023890E0            ; 023890D4 010000aa
	cmp      sl, #0                   ; 023890D8 00005ae3
	bne      .loc_02389080            ; 023890DC e7ffff1a
.loc_023890E0:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023890E0 f84fbde8
	bx       lr                       ; 023890E4 1eff2fe1
	.word    0x03808A7C          ; 023890E8


Sub_023890EC::
; Leaf function (calls nothing)
; arm at 0x023890EC, 0x3C bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x30]          ; 023890EC 30109fe5
	bic      r2, r0, #3               ; 023890F0 0320c0e3
	str      r2, [r1, #4]             ; 023890F4 042081e5
	add      r0, r2, #0x10            ; 023890F8 100082e2
	str      r0, [r1, #8]             ; 023890FC 080081e5
	ldr      r0, [r2]                 ; 02389100 000092e5
	str      r0, [r1, #0xc]           ; 02389104 0c0081e5
	ldr      r0, [r2, #4]             ; 02389108 040092e5
	str      r0, [r1, #0x10]          ; 0238910C 100081e5
	ldr      r0, [r2, #8]             ; 02389110 080092e5
	str      r0, [r1, #0x14]          ; 02389114 140081e5
	ldr      r0, [r2, #0xc]           ; 02389118 0c0092e5
	str      r0, [r1, #0x18]          ; 0238911C 180081e5
	bx       lr                       ; 02389120 1eff2fe1
	.word    0x0380851C          ; 02389124


Sub_02389128::
; General logic (not yet identified)
; arm at 0x02389128, 0x28 bytes
; calls: Sub_02388BFC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02389128 38402de9
	mov      r5, r0                   ; 0238912C 0050a0e1
	bl       Sub_02388BFC             ; 02389130 b1feffeb
	mov      r4, r0                   ; 02389134 0040a0e1
	mov      r0, r5                   ; 02389138 0500a0e1
	bl       Sub_02388BFC             ; 0238913C aefeffeb
	lsl      r0, r0, #0x18            ; 02389140 000ca0e1
	orr      r0, r4, r0, lsr #16      ; 02389144 200884e1
	pop      {r3, r4, r5, lr}         ; 02389148 3840bde8
	bx       lr                       ; 0238914C 1eff2fe1


Sub_02389150::
; General logic (not yet identified)
; arm at 0x02389150, 0x30 bytes
; calls: Sub_02388BFC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02389150 38402de9
	mov      r5, r0                   ; 02389154 0050a0e1
	bl       Sub_02388BFC             ; 02389158 a7feffeb
	mov      r4, r0                   ; 0238915C 0040a0e1
	mov      r0, r5                   ; 02389160 0500a0e1
	bl       Sub_02388BFC             ; 02389164 a4feffeb
	orr      r4, r4, r0, lsl #8       ; 02389168 004484e1
	mov      r0, r5                   ; 0238916C 0500a0e1
	bl       Sub_02388BFC             ; 02389170 a1feffeb
	orr      r0, r4, r0, lsl #16      ; 02389174 000884e1
	pop      {r3, r4, r5, lr}         ; 02389178 3840bde8
	bx       lr                       ; 0238917C 1eff2fe1


Sub_02389180::
; Uses multiply instructions
; Contains a loop
; arm at 0x02389180, 0xB8 bytes
; calls: Sub_02388BFC, Sub_02389128, Sub_0238A098, Sub_023878B8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02389180 70402de9
	mov      r4, r0                   ; 02389184 0040a0e1
	mov      r6, r1                   ; 02389188 0160a0e1
	cmp      r2, #4                   ; 0238918C 040052e3
	bhi      .loc_0238922C            ; 02389190 2500008a
	add      r1, pc, r2, lsl #1       ; 02389194 82108fe0
	ldrh     r1, [r1, #4]             ; 02389198 b410d1e1
	add      pc, pc, r1               ; 0238919C 01f08fe0
	.word    0x00140008          ; 023891A0
	.word    0x0058001C          ; 023891A4
	.word    0x003A003C          ; 023891A8
.loc_023891AC:
	bl       Sub_02388BFC             ; 023891AC 92feffeb
.loc_023891B0:
	mov      r5, r0                   ; 023891B0 0050a0e1
	b        .loc_0238922C            ; 023891B4 1c0000ea
.loc_023891B8:
	bl       Sub_02389128             ; 023891B8 daffffeb
	b        .loc_023891B0            ; 023891BC fbffffea
.loc_023891C0:
	mov      r5, #0                   ; 023891C0 0050a0e3
.loc_023891C4:
	mov      r0, r4                   ; 023891C4 0400a0e1
	bl       Sub_02388BFC             ; 023891C8 8bfeffeb
	and      r1, r0, #0x7f            ; 023891CC 7f1000e2
	tst      r0, #0x80                ; 023891D0 800010e3
	orr      r5, r1, r5, lsl #7       ; 023891D4 855381e1
	bne      .loc_023891C4            ; 023891D8 f9ffff1a
	b        .loc_0238922C            ; 023891DC 120000ea
.loc_023891E0:
	bl       Sub_02388BFC             ; 023891E0 85feffeb
	mov      r1, r0                   ; 023891E4 0010a0e1
	mov      r0, r6                   ; 023891E8 0600a0e1
	bl       Sub_0238A098             ; 023891EC a90300eb
	cmp      r0, #0                   ; 023891F0 000050e3
	ldrshne  r5, [r0]                 ; 023891F4 f050d011
	b        .loc_0238922C            ; 023891F8 0b0000ea
.loc_023891FC:
	bl       Sub_02389128             ; 023891FC c9ffffeb
	lsl      r5, r0, #0x10            ; 02389200 0058a0e1
	mov      r0, r4                   ; 02389204 0400a0e1
	bl       Sub_02389128             ; 02389208 c6ffffeb
	lsl      r0, r0, #0x10            ; 0238920C 0008a0e1
	asr      r4, r0, #0x10            ; 02389210 4048a0e1
	bl       Sub_023878B8             ; 02389214 a7f9ffeb
	sub      r1, r4, r5, asr #16      ; 02389218 451844e0
	add      r1, r1, #1               ; 0238921C 011081e2
	mul      r1, r0, r1               ; 02389220 900101e0
	asr      r0, r1, #0x10            ; 02389224 4108a0e1
	add      r5, r0, r5, asr #16      ; 02389228 455880e0
.loc_0238922C:
	mov      r0, r5                   ; 0238922C 0500a0e1
	pop      {r4, r5, r6, lr}         ; 02389230 7040bde8
	bx       lr                       ; 02389234 1eff2fe1


Sub_02389238::
; General logic (not yet identified)
; arm at 0x02389238, 0xCC bytes
; calls: Sub_02388714
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02389238 f8402de9
	mov      r5, r0                   ; 0238923C 0050a0e1
	ldrb     r0, [r5]                 ; 02389240 0000d5e5
	mov      r4, #0                   ; 02389244 0040a0e3
	orr      r0, r0, #2               ; 02389248 020080e3
	bic      r0, r0, #4               ; 0238924C 0400c0e3
	and      r0, r0, #0xff            ; 02389250 ff0000e2
	bic      r0, r0, #8               ; 02389254 0800c0e3
	and      r0, r0, #0xff            ; 02389258 ff0000e2
	bic      r0, r0, #0x10            ; 0238925C 1000c0e3
	and      r0, r0, #0xff            ; 02389260 ff0000e2
	bic      r0, r0, #0x20            ; 02389264 2000c0e3
	and      r0, r0, #0xff            ; 02389268 ff0000e2
	mov      ip, #0xff                ; 0238926C ffc0a0e3
	mov      lr, #0x7f                ; 02389270 7fe0a0e3
	orr      r0, r0, #0x40            ; 02389274 400080e3
	bic      r7, r0, #0x80            ; 02389278 8070c0e3
	add      r1, ip, #0xff00          ; 0238927C ff1c8ce2
	mov      r6, #0x40                ; 02389280 4060a0e3
	mov      r3, #2                   ; 02389284 0230a0e3
	mov      r2, #0x3c                ; 02389288 3c20a0e3
	add      r0, r5, #0x18            ; 0238928C 180085e2
	str      r4, [r5, #0x24]          ; 02389290 244085e5
	str      r4, [r5, #0x28]          ; 02389294 284085e5
	strb     r7, [r5]                 ; 02389298 0070c5e5
	strb     r4, [r5, #0x3b]          ; 0238929C 3b40c5e5
	strh     r4, [r5, #2]             ; 023892A0 b240c5e1
	strb     r6, [r5, #0x12]          ; 023892A4 1260c5e5
	strb     lr, [r5, #4]             ; 023892A8 04e0c5e5
	strb     lr, [r5, #5]             ; 023892AC 05e0c5e5
	strh     r4, [r5, #0xa]           ; 023892B0 ba40c5e1
	strb     r4, [r5, #8]             ; 023892B4 0840c5e5
	strb     r4, [r5, #9]             ; 023892B8 0940c5e5
	strb     r4, [r5, #6]             ; 023892BC 0640c5e5
	strh     r4, [r5, #0xc]           ; 023892C0 bc40c5e1
	strb     ip, [r5, #0xe]           ; 023892C4 0ec0c5e5
	strb     ip, [r5, #0xf]           ; 023892C8 0fc0c5e5
	strb     ip, [r5, #0x10]          ; 023892CC 10c0c5e5
	strb     ip, [r5, #0x11]          ; 023892D0 11c0c5e5
	strb     lr, [r5, #1]             ; 023892D4 01e0c5e5
	strb     r3, [r5, #7]             ; 023892D8 0730c5e5
	strb     r2, [r5, #0x14]          ; 023892DC 1420c5e5
	strb     r4, [r5, #0x15]          ; 023892E0 1540c5e5
	strh     r4, [r5, #0x16]          ; 023892E4 b641c5e1
	strb     r4, [r5, #0x13]          ; 023892E8 1340c5e5
	strh     r1, [r5, #0x1e]          ; 023892EC be11c5e1
	bl       Sub_02388714             ; 023892F0 07fdffeb
	str      r4, [r5, #0x20]          ; 023892F4 204085e5
	str      r4, [r5, #0x3c]          ; 023892F8 3c4085e5
	pop      {r3, r4, r5, r6, r7, lr} ; 023892FC f840bde8
	bx       lr                       ; 02389300 1eff2fe1


Sub_02389304::
; Leaf function (calls nothing)
; arm at 0x02389304, 0x10 bytes
; called from 1 known site(s)
	.arm
	add      r2, r1, r2               ; 02389304 022081e0
	str      r1, [r0, #0x24]          ; 02389308 241080e5
	str      r2, [r0, #0x28]          ; 0238930C 282080e5
	bx       lr                       ; 02389310 1eff2fe1


Sub_02389314::
; Contains a loop
; arm at 0x02389314, 0x68 bytes
; calls: Sub_023894CC, Sub_023882D4, Sub_023882AC, Thunk_023882C8
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02389314 f8402de9
	mov      r7, r2                   ; 02389318 0270a0e1
	mov      r4, r0                   ; 0238931C 0040a0e1
	mov      r2, #0                   ; 02389320 0020a0e3
	bl       Sub_023894CC             ; 02389324 680000eb
	ldr      r5, [r4, #0x3c]          ; 02389328 3c5094e5
	and      r6, r7, #0xff            ; 0238932C ff6007e2
	mov      r4, #1                   ; 02389330 0140a0e3
	b        .loc_0238936C            ; 02389334 0c0000ea
.loc_02389338:
	mov      r0, r5                   ; 02389338 0500a0e1
	bl       Sub_023882D4             ; 0238933C e4fbffeb
	cmp      r0, #0                   ; 02389340 000050e3
	beq      .loc_02389368            ; 02389344 0700000a
	cmp      r7, #0                   ; 02389348 000057e3
	blt      .loc_0238935C            ; 0238934C 020000ba
	mov      r0, r5                   ; 02389350 0500a0e1
	mov      r1, r6                   ; 02389354 0610a0e1
	bl       Sub_023882AC             ; 02389358 d3fbffeb
.loc_0238935C:
	mov      r0, r5                   ; 0238935C 0500a0e1
	strb     r4, [r5, #0x22]          ; 02389360 2240c5e5
	bl       Thunk_023882C8           ; 02389364 d7fbffeb
.loc_02389368:
	ldr      r5, [r5, #0x50]          ; 02389368 505095e5
.loc_0238936C:
	cmp      r5, #0                   ; 0238936C 000055e3
	bne      .loc_02389338            ; 02389370 f0ffff1a
	pop      {r3, r4, r5, r6, r7, lr} ; 02389374 f840bde8
	bx       lr                       ; 02389378 1eff2fe1


Sub_0238937C::
; Contains a loop
; arm at 0x0238937C, 0x34 bytes
; calls: Sub_023884B0
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238937C 38402de9
	mov      r5, r0                   ; 02389380 0050a0e1
	ldr      r4, [r5, #0x3c]          ; 02389384 3c4095e5
	b        .loc_02389398            ; 02389388 020000ea
.loc_0238938C:
	mov      r0, r4                   ; 0238938C 0400a0e1
	bl       Sub_023884B0             ; 02389390 46fcffeb
	ldr      r4, [r4, #0x50]          ; 02389394 504094e5
.loc_02389398:
	cmp      r4, #0                   ; 02389398 000054e3
	bne      .loc_0238938C            ; 0238939C faffff1a
	mov      r0, #0                   ; 023893A0 0000a0e3
	str      r0, [r5, #0x3c]          ; 023893A4 3c0085e5
	pop      {r3, r4, r5, lr}         ; 023893A8 3840bde8
	bx       lr                       ; 023893AC 1eff2fe1


Sub_023893B0::
; Leaf function (calls nothing)
; arm at 0x023893B0, 0x2C bytes
; called from 9 known site(s)
	.arm
	cmp      r1, #0xf                 ; 023893B0 0f0051e3
	movgt    r0, #0                   ; 023893B4 0000a0c3
	bxgt     lr                       ; 023893B8 1eff2fc1
	add      r0, r0, r1               ; 023893BC 010080e0
	ldrb     r1, [r0, #8]             ; 023893C0 0810d0e5
	cmp      r1, #0xff                ; 023893C4 ff0051e3
	moveq    r0, #0                   ; 023893C8 0000a003
	ldrne    r0, [pc, #4]             ; 023893CC 04009f15
	addne    r0, r0, r1, lsl #6       ; 023893D0 01038010
	bx       lr                       ; 023893D4 1eff2fe1
	.word    0x03808CBC          ; 023893D8


Sub_023893DC::
; General logic (not yet identified)
; arm at 0x023893DC, 0x58 bytes
; calls: Sub_023893B0, Sub_02389314, Sub_0238937C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023893DC 70402de9
	mov      r6, r0                   ; 023893E0 0060a0e1
	mov      r4, r1                   ; 023893E4 0140a0e1
	bl       Sub_023893B0             ; 023893E8 f0ffffeb
	movs     r5, r0                   ; 023893EC 0050b0e1
	beq      .loc_02389428            ; 023893F0 0c00000a
	mov      r1, r6                   ; 023893F4 0610a0e1
	mvn      r2, #0                   ; 023893F8 0020e0e3
	bl       Sub_02389314             ; 023893FC c4ffffeb
	mov      r0, r5                   ; 02389400 0500a0e1
	bl       Sub_0238937C             ; 02389404 dcffffeb
	add      ip, r6, #8               ; 02389408 08c086e2
	ldrb     r2, [ip, r4]             ; 0238940C 0420dce7
	ldr      r3, [pc, #0x18]          ; 02389410 18309fe5
	mov      r0, #0xff                ; 02389414 ff00a0e3
	ldrb     r1, [r3, r2, lsl #6]     ; 02389418 0213d3e7
	bic      r1, r1, #1               ; 0238941C 0110c1e3
	strb     r1, [r3, r2, lsl #6]     ; 02389420 0213c3e7
	strb     r0, [ip, r4]             ; 02389424 0400cce7
.loc_02389428:
	pop      {r4, r5, r6, lr}         ; 02389428 7040bde8
	bx       lr                       ; 0238942C 1eff2fe1
	.word    0x03808CBC          ; 02389430


Sub_02389434::
; Contains a loop
; arm at 0x02389434, 0x38 bytes
; calls: Sub_023893DC
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02389434 38402de9
	mov      r5, r0                   ; 02389438 0050a0e1
	mov      r4, #0                   ; 0238943C 0040a0e3
.loc_02389440:
	mov      r0, r5                   ; 02389440 0500a0e1
	mov      r1, r4                   ; 02389444 0410a0e1
	bl       Sub_023893DC             ; 02389448 e3ffffeb
	add      r4, r4, #1               ; 0238944C 014084e2
	cmp      r4, #0x10                ; 02389450 100054e3
	blt      .loc_02389440            ; 02389454 f9ffffba
	ldrb     r0, [r5]                 ; 02389458 0000d5e5
	bic      r0, r0, #1               ; 0238945C 0100c0e3
	strb     r0, [r5]                 ; 02389460 0000c5e5
	pop      {r3, r4, r5, lr}         ; 02389464 3840bde8
	bx       lr                       ; 02389468 1eff2fe1


Sub_0238946C::
; Contains a loop
; arm at 0x0238946C, 0x60 bytes
; calls: Sub_023884B0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238946C 38402de9
	mov      r5, r0                   ; 02389470 0050a0e1
	mov      r4, r2                   ; 02389474 0240a0e1
	cmp      r1, #1                   ; 02389478 010051e3
	bne      .loc_0238948C            ; 0238947C 0200001a
	mov      r1, #0                   ; 02389480 0010a0e3
	strb     r1, [r5, #0x22]          ; 02389484 2210c5e5
	bl       Sub_023884B0             ; 02389488 08fcffeb
.loc_0238948C:
	ldr      r1, [r4, #0x3c]          ; 0238948C 3c1094e5
	cmp      r1, r5                   ; 02389490 050051e1
	bne      .loc_023894B8            ; 02389494 0700001a
	ldr      r0, [r5, #0x50]          ; 02389498 500095e5
	str      r0, [r4, #0x3c]          ; 0238949C 3c0084e5
	b        .loc_023894C4            ; 023894A0 070000ea
.loc_023894A4:
	cmp      r0, r5                   ; 023894A4 050050e1
	ldreq    r0, [r5, #0x50]          ; 023894A8 50009505
	streq    r0, [r1, #0x50]          ; 023894AC 50008105
	beq      .loc_023894C4            ; 023894B0 0300000a
	mov      r1, r0                   ; 023894B4 0010a0e1
.loc_023894B8:
	ldr      r0, [r1, #0x50]          ; 023894B8 500091e5
	cmp      r0, #0                   ; 023894BC 000050e3
	bne      .loc_023894A4            ; 023894C0 f7ffff1a
.loc_023894C4:
	pop      {r3, r4, r5, lr}         ; 023894C4 3840bde8
	bx       lr                       ; 023894C8 1eff2fe1


Sub_023894CC::
; Uses multiply instructions
; Contains a loop
; arm at 0x023894CC, 0x158 bytes
; calls: Thunk_023882C8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023894CC f84f2de9
	mov      sl, r0                   ; 023894D0 00a0a0e1
	ldrb     r0, [sl, #7]             ; 023894D4 0700dae5
	ldrb     r6, [sl, #4]             ; 023894D8 0460dae5
	ldrb     r3, [sl, #5]             ; 023894DC 0530dae5
	ldrb     fp, [r1, #5]             ; 023894E0 05b0d1e5
	lsl      r5, r0, #6               ; 023894E4 0053a0e1
	lsl      r8, r3, #1               ; 023894E8 8380a0e1
	ldrb     r4, [sl, #1]             ; 023894EC 0140dae5
	ldrsb    r7, [sl, #6]             ; 023894F0 d670dae1
	lsl      sb, r6, #1               ; 023894F4 8690a0e1
	ldr      r0, [pc, #0x120]         ; 023894F8 20019fe5
	mul      r6, r7, r5               ; 023894FC 970506e0
	lsl      r3, fp, #1               ; 02389500 8b30a0e1
	ldrsh    sb, [r0, sb]             ; 02389504 f99090e1
	ldrsh    r7, [r0, r8]             ; 02389508 f87090e1
	ldrsh    r0, [r0, r3]             ; 0238950C f30090e1
	add      r8, sb, r7               ; 02389510 078089e0
	ldrsb    r3, [sl, #8]             ; 02389514 d830dae1
	cmp      r4, #0x7f                ; 02389518 7f0054e3
	mulne    r4, r3, r4               ; 0238951C 93040410
	addne    r3, r4, #0x40            ; 02389520 40308412
	mov      r4, #0x8000              ; 02389524 0249a0e3
	ldrsh    r5, [sl, #0xc]           ; 02389528 fc50dae1
	mov      sb, r2                   ; 0238952C 0290a0e1
	add      r2, r5, r6, asr #7       ; 02389530 c62385e0
	ldrsh    r7, [sl, #0xa]           ; 02389534 fa70dae1
	ldrsh    r1, [r1, #6]             ; 02389538 f610d1e1
	ldrsb    r5, [sl, #9]             ; 0238953C d950dae1
	asrne    r3, r3, #7               ; 02389540 c333a011
	add      r0, r0, r8               ; 02389544 080080e0
	rsb      r4, r4, #0               ; 02389548 004064e2
	cmp      r0, r4                   ; 0238954C 040050e1
	movlt    r0, r4                   ; 02389550 0400a0b1
	mov      r4, #0x8000              ; 02389554 0249a0e3
	add      r1, r7, r1               ; 02389558 011087e0
	rsb      r4, r4, #0               ; 0238955C 004064e2
	cmp      r1, r4                   ; 02389560 040051e1
	movlt    r1, r4                   ; 02389564 0410a0b1
	add      r3, r3, r5               ; 02389568 053083e0
	mvn      r4, #0x7f                ; 0238956C 7f40e0e3
	cmp      r3, r4                   ; 02389570 040053e1
	movlt    r3, r4                   ; 02389574 0430a0b1
	blt      .loc_02389584            ; 02389578 010000ba
	cmp      r3, #0x7f                ; 0238957C 7f0053e3
	movgt    r3, #0x7f                ; 02389580 7f30a0c3
.loc_02389584:
	lsl      r0, r0, #0x10            ; 02389584 0008a0e1
	lsl      r2, r2, #0x10            ; 02389588 0228a0e1
	lsl      r3, r3, #0x18            ; 0238958C 033ca0e1
	lsl      r1, r1, #0x10            ; 02389590 0118a0e1
	ldr      r8, [sl, #0x3c]          ; 02389594 3c809ae5
	asr      r6, r0, #0x10            ; 02389598 4068a0e1
	asr      r5, r2, #0x10            ; 0238959C 4258a0e1
	asr      r4, r3, #0x18            ; 023895A0 434ca0e1
	asr      r7, r1, #0x10            ; 023895A4 4178a0e1
	mov      fp, #1                   ; 023895A8 01b0a0e3
	b        .loc_02389610            ; 023895AC 170000ea
.loc_023895B0:
	strh     r7, [r8, #6]             ; 023895B0 b670c8e1
	ldrb     r0, [r8, #2]             ; 023895B4 0200d8e5
	cmp      r0, #3                   ; 023895B8 030050e3
	beq      .loc_0238960C            ; 023895BC 1200000a
	strh     r6, [r8, #0xc]           ; 023895C0 bc60c8e1
	strh     r5, [r8, #0xe]           ; 023895C4 be50c8e1
	strb     r4, [r8, #0xb]           ; 023895C8 0b40c8e5
	ldrb     r0, [sl, #1]             ; 023895CC 0100dae5
	strb     r0, [r8, #4]             ; 023895D0 0400c8e5
	ldrh     r0, [sl, #0x18]          ; 023895D4 b801dae1
	strh     r0, [r8, #0x28]          ; 023895D8 b802c8e1
	ldrh     r0, [sl, #0x1a]          ; 023895DC ba01dae1
	strh     r0, [r8, #0x2a]          ; 023895E0 ba02c8e1
	ldrh     r0, [sl, #0x1c]          ; 023895E4 bc01dae1
	strh     r0, [r8, #0x2c]          ; 023895E8 bc02c8e1
	ldr      r0, [r8, #0x34]          ; 023895EC 340098e5
	cmp      r0, #0                   ; 023895F0 000050e3
	bne      .loc_0238960C            ; 023895F4 0400001a
	cmp      sb, #0                   ; 023895F8 000059e3
	beq      .loc_0238960C            ; 023895FC 0200000a
	mov      r0, r8                   ; 02389600 0800a0e1
	strb     fp, [r8, #0x22]          ; 02389604 22b0c8e5
	bl       Thunk_023882C8           ; 02389608 2efbffeb
.loc_0238960C:
	ldr      r8, [r8, #0x50]          ; 0238960C 508098e5
.loc_02389610:
	cmp      r8, #0                   ; 02389610 000058e3
	bne      .loc_023895B0            ; 02389614 e5ffff1a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02389618 f84fbde8
	bx       lr                       ; 0238961C 1eff2fe1
	.word    0x038076CC          ; 02389620


Sub_02389624::
; Uses multiply instructions
; Contains a loop
; arm at 0x02389624, 0xA74 bytes
; calls: Sub_023893B0, Sub_023890EC, Sub_02388BFC, Sub_02389180, Sub_0238A194, Sub_023882E4, Sub_0238A31C, Sub_023884B0 ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02389624 f04f2de9
	sub      sp, sp, #0x24            ; 02389628 24d04de2
	mov      r2, #0                   ; 0238962C 0020a0e3
	str      r2, [sp, #0x10]          ; 02389630 10208de5
	str      r1, [sp, #8]             ; 02389634 08108de5
	mov      r7, r0                   ; 02389638 0070a0e1
	mov      sl, r2                   ; 0238963C 02a0a0e1
.loc_02389640:
	mov      r0, r7                   ; 02389640 0700a0e1
	mov      r1, sl                   ; 02389644 0a10a0e1
	bl       Sub_023893B0             ; 02389648 58ffffeb
	movs     r8, r0                   ; 0238964C 0080b0e1
	ldrne    r0, [r8, #0x28]          ; 02389650 28009815
	cmpne    r0, #0                   ; 02389654 00005013
	beq      .loc_0238A064            ; 02389658 8102000a
	ldr      r0, [r8, #0x3c]          ; 0238965C 3c0098e5
	b        .loc_0238969C            ; 02389660 0d0000ea
.loc_02389664:
	ldr      r1, [r0, #0x34]          ; 02389664 341090e5
	cmp      r1, #0                   ; 02389668 000051e3
	subgt    r1, r1, #1               ; 0238966C 011041c2
	strgt    r1, [r0, #0x34]          ; 02389670 341080c5
	ldrb     r1, [r0, #3]             ; 02389674 0310d0e5
	lsl      r1, r1, #0x1d            ; 02389678 811ea0e1
	lsrs     r1, r1, #0x1f            ; 0238967C a11fb0e1
	bne      .loc_02389698            ; 02389680 0400001a
	ldr      r2, [r0, #0x14]          ; 02389684 142090e5
	ldr      r1, [r0, #0x18]          ; 02389688 181090e5
	cmp      r2, r1                   ; 0238968C 010052e1
	addlt    r1, r2, #1               ; 02389690 011082b2
	strlt    r1, [r0, #0x14]          ; 02389694 141080b5
.loc_02389698:
	ldr      r0, [r0, #0x50]          ; 02389698 500090e5
.loc_0238969C:
	cmp      r0, #0                   ; 0238969C 000050e3
	bne      .loc_02389664            ; 023896A0 efffff1a
	ldrb     r1, [r8]                 ; 023896A4 0010d8e5
	lsl      r0, r1, #0x1b            ; 023896A8 810da0e1
	lsrs     r0, r0, #0x1f            ; 023896AC a00fb0e1
	beq      .loc_023896CC            ; 023896B0 0500000a
	ldr      r0, [r8, #0x3c]          ; 023896B4 3c0098e5
	cmp      r0, #0                   ; 023896B8 000050e3
	movne    r0, #0                   ; 023896BC 0000a013
	bne      .loc_0238A048            ; 023896C0 6002001a
	bic      r0, r1, #0x10            ; 023896C4 1000c1e3
	strb     r0, [r8]                 ; 023896C8 0000c8e5
.loc_023896CC:
	ldr      r0, [r8, #0x20]          ; 023896CC 200098e5
	cmp      r0, #0                   ; 023896D0 000050e3
	subgt    r0, r0, #1               ; 023896D4 010040c2
	strgt    r0, [r8, #0x20]          ; 023896D8 200088c5
	cmpgt    r0, #0                   ; 023896DC 000050c3
	movgt    r0, #0                   ; 023896E0 0000a0c3
	bgt      .loc_0238A048            ; 023896E4 570200ca
	ldr      r0, [r8, #0x28]          ; 023896E8 280098e5
	bl       Sub_023890EC             ; 023896EC 7efeffeb
	ldr      r0, [pc, #0x994]         ; 023896F0 94099fe5
	sub      fp, r0, #0x10000         ; 023896F4 01b840e2
	b        .loc_0238A028            ; 023896F8 4a0200ea
.loc_023896FC:
	mov      r0, r8                   ; 023896FC 0800a0e1
	mov      sb, #0                   ; 02389700 0090a0e3
	mov      r4, #1                   ; 02389704 0140a0e3
	bl       Sub_02388BFC             ; 02389708 3bfdffeb
	mov      r6, r0                   ; 0238970C 0060a0e1
	cmp      r6, #0xa2                ; 02389710 a20056e3
	bne      .loc_02389730            ; 02389714 0500001a
	mov      r0, r8                   ; 02389718 0800a0e1
	bl       Sub_02388BFC             ; 0238971C 36fdffeb
	mov      r6, r0                   ; 02389720 0060a0e1
	ldrb     r0, [r8]                 ; 02389724 0000d8e5
	lsl      r0, r0, #0x19            ; 02389728 800ca0e1
	lsr      r4, r0, #0x1f            ; 0238972C a04fa0e1
.loc_02389730:
	cmp      r6, #0xa0                ; 02389730 a00056e3
	bne      .loc_0238974C            ; 02389734 0400001a
	mov      r0, r8                   ; 02389738 0800a0e1
	bl       Sub_02388BFC             ; 0238973C 2efdffeb
	mov      r6, r0                   ; 02389740 0060a0e1
	mov      r5, #3                   ; 02389744 0350a0e3
	mov      sb, #1                   ; 02389748 0190a0e3
.loc_0238974C:
	cmp      r6, #0xa1                ; 0238974C a10056e3
	bne      .loc_02389768            ; 02389750 0400001a
	mov      r0, r8                   ; 02389754 0800a0e1
	bl       Sub_02388BFC             ; 02389758 27fdffeb
	mov      r6, r0                   ; 0238975C 0060a0e1
	mov      r5, #4                   ; 02389760 0450a0e3
	mov      sb, #1                   ; 02389764 0190a0e3
.loc_02389768:
	tst      r6, #0x80                ; 02389768 800016e3
	bne      .loc_023899E8            ; 0238976C 9d00001a
	mov      r0, r8                   ; 02389770 0800a0e1
	bl       Sub_02388BFC             ; 02389774 20fdffeb
	str      r0, [sp, #0xc]           ; 02389778 0c008de5
	mov      r2, r5                   ; 0238977C 0520a0e1
	cmp      sb, #0                   ; 02389780 000059e3
	moveq    r2, #2                   ; 02389784 0220a003
	mov      r0, r8                   ; 02389788 0800a0e1
	mov      r1, r7                   ; 0238978C 0710a0e1
	bl       Sub_02389180             ; 02389790 7afeffeb
	cmp      r4, #0                   ; 02389794 000054e3
	mov      r4, r0                   ; 02389798 0040a0e1
	ldrsb    r0, [r8, #0x13]          ; 0238979C d301d8e1
	add      sb, r6, r0               ; 023897A0 009086e0
	beq      .loc_0238A028            ; 023897A4 1f02000a
	cmp      sb, #0                   ; 023897A8 000059e3
	movlt    sb, #0                   ; 023897AC 0090a0b3
	blt      .loc_023897BC            ; 023897B0 010000ba
	cmp      sb, #0x7f                ; 023897B4 7f0059e3
	movgt    sb, #0x7f                ; 023897B8 7f90a0c3
.loc_023897BC:
	ldrb     r1, [r8]                 ; 023897BC 0010d8e5
	lsl      r0, r1, #0x1d            ; 023897C0 810ea0e1
	lsrs     r0, r0, #0x1f            ; 023897C4 a00fb0e1
	bne      .loc_023899BC            ; 023897C8 7b00001a
	ldr      r0, [sp, #8]             ; 023897CC 08009de5
	cmp      r0, #0                   ; 023897D0 000050e3
	beq      .loc_023899BC            ; 023897D4 7800000a
	lsl      r0, r1, #0x1c            ; 023897D8 010ea0e1
	mov      r6, #0                   ; 023897DC 0060a0e3
	lsrs     r0, r0, #0x1f            ; 023897E0 a00fb0e1
	ldrne    r6, [r8, #0x3c]          ; 023897E4 3c609815
	cmpne    r6, #0                   ; 023897E8 00005613
	strbne   sb, [r6, #8]             ; 023897EC 0890c615
	ldrne    r0, [sp, #0xc]           ; 023897F0 0c009d15
	strbne   r0, [r6, #9]             ; 023897F4 0900c615
	cmp      r6, #0                   ; 023897F8 000056e3
	bne      .loc_023898F0            ; 023897FC 3b00001a
	ldr      r0, [r7, #0x20]          ; 02389800 200097e5
	ldrh     r1, [r8, #2]             ; 02389804 b210d8e1
	mov      r2, sb                   ; 02389808 0920a0e1
	add      r3, sp, #0x16            ; 0238980C 16308de2
	bl       Sub_0238A194             ; 02389810 5f0200eb
	cmp      r0, #0                   ; 02389814 000050e3
	beq      .loc_023899BC            ; 02389818 6700000a
	ldrb     r0, [sp, #0x16]          ; 0238981C 1600dde5
	cmp      r0, #4                   ; 02389820 040050e3
	bhi      .loc_023899BC            ; 02389824 6400008a
	add      r0, pc, r0, lsl #1       ; 02389828 80008fe0
	ldrh     r0, [r0, #4]             ; 0238982C b400d0e1
	add      pc, pc, r0               ; 02389830 00f08fe0
	.word    0x00080184          ; 02389834
	.word    0x00180010          ; 02389838
	.word    0x00060008          ; 0238983C
.loc_02389840:
	ldr      r1, [pc, #0x844]         ; 02389840 44189fe5
	b        .loc_02389854            ; 02389844 020000ea
.loc_02389848:
	mov      r1, #0x3f00              ; 02389848 3f1ca0e3
	b        .loc_02389854            ; 0238984C 000000ea
.loc_02389850:
	mov      r1, #0xc000              ; 02389850 0319a0e3
.loc_02389854:
	ldrh     r0, [r8, #0x1e]          ; 02389854 be01d8e1
	ldr      r3, [pc, #0x830]         ; 02389858 30389fe5
	str      r8, [sp]                 ; 0238985C 00808de5
	ldrb     r2, [r8]                 ; 02389860 0020d8e5
	and      r0, r1, r0               ; 02389864 000001e0
	lsl      r2, r2, #0x18            ; 02389868 022ca0e1
	ldrb     r6, [r7, #4]             ; 0238986C 0460d7e5
	ldrb     r1, [r8, #0x12]          ; 02389870 1210d8e5
	lsr      r2, r2, #0x1f            ; 02389874 a22fa0e1
	add      r1, r6, r1               ; 02389878 011086e0
	bl       Sub_023882E4             ; 0238987C 98faffeb
	movs     r6, r0                   ; 02389880 0060b0e1
	beq      .loc_023899BC            ; 02389884 4c00000a
	ldrb     r0, [r8]                 ; 02389888 0000d8e5
	lsl      r0, r0, #0x1c            ; 0238988C 000ea0e1
	lsrs     r0, r0, #0x1f            ; 02389890 a00fb0e1
	movne    r3, fp                   ; 02389894 0b30a011
	bne      .loc_023898A8            ; 02389898 0200001a
	mov      r3, r4                   ; 0238989C 0430a0e1
	cmp      r4, #0                   ; 023898A0 000054e3
	movle    r3, fp                   ; 023898A4 0b30a0d1
.loc_023898A8:
	ldr      r2, [sp, #0xc]           ; 023898A8 0c209de5
	ldr      r1, [r7, #0x20]          ; 023898AC 201097e5
	mov      r0, r6                   ; 023898B0 0600a0e1
	str      r1, [sp]                 ; 023898B4 00108de5
	add      r1, sp, #0x16            ; 023898B8 16108de2
	str      r1, [sp, #4]             ; 023898BC 04108de5
	mov      r1, sb                   ; 023898C0 0910a0e1
	bl       Sub_0238A31C             ; 023898C4 940200eb
	cmp      r0, #0                   ; 023898C8 000050e3
	bne      .loc_023898E4            ; 023898CC 0400001a
	mov      r0, #0                   ; 023898D0 0000a0e3
	strb     r0, [r6, #0x22]          ; 023898D4 2200c6e5
	mov      r0, r6                   ; 023898D8 0600a0e1
	bl       Sub_023884B0             ; 023898DC f3faffeb
	b        .loc_023899BC            ; 023898E0 350000ea
.loc_023898E4:
	ldr      r0, [r8, #0x3c]          ; 023898E4 3c0098e5
	str      r0, [r6, #0x50]          ; 023898E8 500086e5
	str      r6, [r8, #0x3c]          ; 023898EC 3c6088e5
.loc_023898F0:
	ldrb     r1, [r8, #0xe]           ; 023898F0 0e10d8e5
	cmp      r1, #0xff                ; 023898F4 ff0051e3
	beq      .loc_02389904            ; 023898F8 0100000a
	mov      r0, r6                   ; 023898FC 0600a0e1
	bl       Sub_02388268             ; 02389900 58faffeb
.loc_02389904:
	ldrb     r1, [r8, #0xf]           ; 02389904 0f10d8e5
	cmp      r1, #0xff                ; 02389908 ff0051e3
	beq      .loc_02389918            ; 0238990C 0100000a
	mov      r0, r6                   ; 02389910 0600a0e1
	bl       Sub_02388288             ; 02389914 5bfaffeb
.loc_02389918:
	ldrb     r1, [r8, #0x10]          ; 02389918 1010d8e5
	cmp      r1, #0xff                ; 0238991C ff0051e3
	beq      .loc_0238992C            ; 02389920 0100000a
	mov      r0, r6                   ; 02389924 0600a0e1
	bl       Thunk_023882A4           ; 02389928 5dfaffeb
.loc_0238992C:
	ldrb     r1, [r8, #0x11]          ; 0238992C 1110d8e5
	cmp      r1, #0xff                ; 02389930 ff0051e3
	beq      .loc_02389940            ; 02389934 0100000a
	mov      r0, r6                   ; 02389938 0600a0e1
	bl       Sub_023882AC             ; 0238993C 5afaffeb
.loc_02389940:
	ldrsh    r0, [r8, #0x16]          ; 02389940 f601d8e1
	strh     r0, [r6, #0x32]          ; 02389944 b203c6e1
	ldrb     r0, [r8]                 ; 02389948 0000d8e5
	lsl      r0, r0, #0x1a            ; 0238994C 000da0e1
	lsrs     r0, r0, #0x1f            ; 02389950 a00fb0e1
	ldrbne   r0, [r8, #0x14]          ; 02389954 1400d815
	ldrshne  r1, [r6, #0x32]          ; 02389958 f213d611
	subne    r0, r0, sb               ; 0238995C 09004010
	lslne    r0, r0, #0x16            ; 02389960 000ba011
	addne    r0, r1, r0, asr #16      ; 02389964 40088110
	strhne   r0, [r6, #0x32]          ; 02389968 b203c611
	ldrb     r0, [r8, #0x15]          ; 0238996C 1500d8e5
	cmp      r0, #0                   ; 02389970 000050e3
	bne      .loc_02389998            ; 02389974 0700001a
	mov      r0, r4                   ; 02389978 0400a0e1
	cmp      r4, #0                   ; 0238997C 000054e3
	movle    r0, fp                   ; 02389980 0b00a0d1
	str      r0, [r6, #0x18]          ; 02389984 180086e5
	ldrb     r0, [r6, #3]             ; 02389988 0300d6e5
	bic      r0, r0, #4               ; 0238998C 0400c0e3
	strb     r0, [r6, #3]             ; 02389990 0300c6e5
	b        .loc_023899B4            ; 02389994 060000ea
.loc_02389998:
	mul      r1, r0, r0               ; 02389998 900001e0
	ldrsh    r0, [r6, #0x32]          ; 0238999C f203d6e1
	cmp      r0, #0                   ; 023899A0 000050e3
	rsblt    r0, r0, #0               ; 023899A4 000060b2
	mul      r0, r1, r0               ; 023899A8 910000e0
	asr      r0, r0, #0xb             ; 023899AC c005a0e1
	str      r0, [r6, #0x18]          ; 023899B0 180086e5
.loc_023899B4:
	mov      r0, #0                   ; 023899B4 0000a0e3
	str      r0, [r6, #0x14]          ; 023899B8 140086e5
.loc_023899BC:
	strb     sb, [r8, #0x14]          ; 023899BC 1490c8e5
	ldrb     r0, [r8]                 ; 023899C0 0000d8e5
	lsl      r0, r0, #0x1e            ; 023899C4 000fa0e1
	lsrs     r0, r0, #0x1f            ; 023899C8 a00fb0e1
	beq      .loc_0238A028            ; 023899CC 9501000a
	str      r4, [r8, #0x20]          ; 023899D0 204088e5
	cmp      r4, #0                   ; 023899D4 000054e3
	ldrbeq   r0, [r8]                 ; 023899D8 0000d805
	orreq    r0, r0, #0x10            ; 023899DC 10008003
	strbeq   r0, [r8]                 ; 023899E0 0000c805
	b        .loc_0238A028            ; 023899E4 8f0100ea
.loc_023899E8:
	and      r0, r6, #0xf0            ; 023899E8 f00006e2
	cmp      r0, #0xc0                ; 023899EC c00050e3
	bgt      .loc_02389A1C            ; 023899F0 090000ca
	bge      .loc_02389B60            ; 023899F4 590000aa
	cmp      r0, #0x90                ; 023899F8 900050e3
	bgt      .loc_02389A10            ; 023899FC 030000ca
	bge      .loc_02389A88            ; 02389A00 200000aa
	cmp      r0, #0x80                ; 02389A04 800050e3
	beq      .loc_02389A40            ; 02389A08 0c00000a
	b        .loc_0238A028            ; 02389A0C 850100ea
.loc_02389A10:
	cmp      r0, #0xb0                ; 02389A10 b00050e3
	beq      .loc_02389DDC            ; 02389A14 f000000a
	b        .loc_0238A028            ; 02389A18 820100ea
.loc_02389A1C:
	cmp      r0, #0xe0                ; 02389A1C e00050e3
	bgt      .loc_02389A34            ; 02389A20 030000ca
	bge      .loc_02389D88            ; 02389A24 d70000aa
	cmp      r0, #0xd0                ; 02389A28 d00050e3
	beq      .loc_02389B60            ; 02389A2C 4b00000a
	b        .loc_0238A028            ; 02389A30 7c0100ea
.loc_02389A34:
	cmp      r0, #0xf0                ; 02389A34 f00050e3
	beq      .loc_02389F8C            ; 02389A38 5301000a
	b        .loc_0238A028            ; 02389A3C 790100ea
.loc_02389A40:
	mov      r2, r5                   ; 02389A40 0520a0e1
	cmp      sb, #0                   ; 02389A44 000059e3
	moveq    r2, #2                   ; 02389A48 0220a003
	mov      r0, r8                   ; 02389A4C 0800a0e1
	mov      r1, r7                   ; 02389A50 0710a0e1
	bl       Sub_02389180             ; 02389A54 c9fdffeb
	cmp      r4, #0                   ; 02389A58 000054e3
	beq      .loc_0238A028            ; 02389A5C 7101000a
	cmp      r6, #0x80                ; 02389A60 800056e3
	beq      .loc_02389A74            ; 02389A64 0200000a
	cmp      r6, #0x81                ; 02389A68 810056e3
	beq      .loc_02389A7C            ; 02389A6C 0200000a
	b        .loc_0238A028            ; 02389A70 6c0100ea
.loc_02389A74:
	str      r0, [r8, #0x20]          ; 02389A74 200088e5
	b        .loc_0238A028            ; 02389A78 6a0100ea
.loc_02389A7C:
	cmp      r0, #0x10000             ; 02389A7C 010850e3
	strhlt   r0, [r8, #2]             ; 02389A80 b200c8b1
	b        .loc_0238A028            ; 02389A84 670100ea
.loc_02389A88:
	cmp      r6, #0x93                ; 02389A88 930056e3
	beq      .loc_02389AA4            ; 02389A8C 0400000a
	cmp      r6, #0x94                ; 02389A90 940056e3
	beq      .loc_02389B04            ; 02389A94 1a00000a
	cmp      r6, #0x95                ; 02389A98 950056e3
	beq      .loc_02389B1C            ; 02389A9C 1e00000a
	b        .loc_0238A028            ; 02389AA0 600100ea
.loc_02389AA4:
	mov      r0, r8                   ; 02389AA4 0800a0e1
	bl       Sub_02388BFC             ; 02389AA8 53fcffeb
	mov      r6, r0                   ; 02389AAC 0060a0e1
	mov      r0, r8                   ; 02389AB0 0800a0e1
	bl       Sub_02389150             ; 02389AB4 a5fdffeb
	cmp      r4, #0                   ; 02389AB8 000054e3
	mov      sb, r0                   ; 02389ABC 0090a0e1
	beq      .loc_0238A028            ; 02389AC0 5801000a
	mov      r1, r6                   ; 02389AC4 0610a0e1
	mov      r0, r7                   ; 02389AC8 0700a0e1
	bl       Sub_023893B0             ; 02389ACC 37feffeb
	movs     r4, r0                   ; 02389AD0 0040b0e1
	cmpne    r4, r8                   ; 02389AD4 08005411
	beq      .loc_0238A028            ; 02389AD8 5201000a
	mov      r1, r7                   ; 02389ADC 0710a0e1
	mov      r2, fp                   ; 02389AE0 0b20a0e1
	bl       Sub_02389314             ; 02389AE4 0afeffeb
	mov      r0, r4                   ; 02389AE8 0400a0e1
	bl       Sub_0238937C             ; 02389AEC 22feffeb
	mov      r0, r4                   ; 02389AF0 0400a0e1
	mov      r2, sb                   ; 02389AF4 0920a0e1
	ldr      r1, [r8, #0x24]          ; 02389AF8 241098e5
	bl       Sub_02389304             ; 02389AFC 00feffeb
	b        .loc_0238A028            ; 02389B00 480100ea
.loc_02389B04:
	mov      r0, r8                   ; 02389B04 0800a0e1
	bl       Sub_02389150             ; 02389B08 90fdffeb
	cmp      r4, #0                   ; 02389B0C 000054e3
	ldrne    r1, [r8, #0x24]          ; 02389B10 24109815
	addne    r0, r1, r0               ; 02389B14 00008110
	b        .loc_02389FD0            ; 02389B18 2c0100ea
.loc_02389B1C:
	mov      r0, r8                   ; 02389B1C 0800a0e1
	bl       Sub_02389150             ; 02389B20 8afdffeb
	cmp      r4, #0                   ; 02389B24 000054e3
	beq      .loc_0238A028            ; 02389B28 3e01000a
	ldrb     r1, [r8, #0x3b]          ; 02389B2C 3b10d8e5
	cmp      r1, #3                   ; 02389B30 030051e3
	bhs      .loc_0238A028            ; 02389B34 3b01002a
	add      r1, r8, r1, lsl #2       ; 02389B38 011188e0
	ldr      r2, [r8, #0x28]          ; 02389B3C 282098e5
	str      r2, [r1, #0x2c]          ; 02389B40 2c2081e5
	ldrb     r1, [r8, #0x3b]          ; 02389B44 3b10d8e5
	add      r1, r1, #1               ; 02389B48 011081e2
	strb     r1, [r8, #0x3b]          ; 02389B4C 3b10c8e5
	ldr      r1, [r8, #0x24]          ; 02389B50 241098e5
	add      r0, r1, r0               ; 02389B54 000081e0
.loc_02389B58:
	str      r0, [r8, #0x28]          ; 02389B58 280088e5
	b        .loc_0238A028            ; 02389B5C 310100ea
.loc_02389B60:
	mov      r2, r5                   ; 02389B60 0520a0e1
	cmp      sb, #0                   ; 02389B64 000059e3
	moveq    r2, #0                   ; 02389B68 0020a003
	mov      r0, r8                   ; 02389B6C 0800a0e1
	mov      r1, r7                   ; 02389B70 0710a0e1
	bl       Sub_02389180             ; 02389B74 81fdffeb
	cmp      r4, #0                   ; 02389B78 000054e3
	strb     r0, [sp, #0x14]          ; 02389B7C 1400cde5
	beq      .loc_0238A028            ; 02389B80 2801000a
	sub      r1, r6, #0xc0            ; 02389B84 c01046e2
	cmp      r1, #0x17                ; 02389B88 170051e3
	bhi      .loc_0238A028            ; 02389B8C 2501008a
	add      r1, pc, r1, lsl #1       ; 02389B90 81108fe0
	ldrh     r1, [r1, #4]             ; 02389B94 b410d1e1
	add      pc, pc, r1               ; 02389B98 01f08fe0
	.word    0x002C01B8          ; 02389B9C
	.word    0x01A00044          ; 02389BA0
	.word    0x005001AC          ; 02389BA4
	.word    0x0068005C          ; 02389BA8
	.word    0x016C0124          ; 02389BAC
	.word    0x0098008C          ; 02389BB0
	.word    0x00B000A4          ; 02389BB4
	.word    0x00800188          ; 02389BB8
	.word    0x00C800BC          ; 02389BBC
	.word    0x00E000D4          ; 02389BC0
	.word    0x003800EC          ; 02389BC4
	.word    0x015801C8          ; 02389BC8
.loc_02389BCC:
	and      r0, r0, #0xff            ; 02389BCC ff0000e2
	strb     r0, [r8, #4]             ; 02389BD0 0400c8e5
	b        .loc_0238A028            ; 02389BD4 130100ea
.loc_02389BD8:
	and      r0, r0, #0xff            ; 02389BD8 ff0000e2
	strb     r0, [r8, #5]             ; 02389BDC 0500c8e5
	b        .loc_0238A028            ; 02389BE0 100100ea
.loc_02389BE4:
	and      r0, r0, #0xff            ; 02389BE4 ff0000e2
	strb     r0, [r7, #5]             ; 02389BE8 0500c7e5
	b        .loc_0238A028            ; 02389BEC 0d0100ea
.loc_02389BF0:
	and      r0, r0, #0xff            ; 02389BF0 ff0000e2
	strb     r0, [r8, #7]             ; 02389BF4 0700c8e5
	b        .loc_0238A028            ; 02389BF8 0a0100ea
.loc_02389BFC:
	and      r0, r0, #0xff            ; 02389BFC ff0000e2
	strb     r0, [r8, #0x12]          ; 02389C00 1200c8e5
	b        .loc_0238A028            ; 02389C04 070100ea
.loc_02389C08:
	and      r0, r0, #0xff            ; 02389C08 ff0000e2
	lsl      r0, r0, #0x1f            ; 02389C0C 800fa0e1
	ldrb     r1, [r8]                 ; 02389C10 0010d8e5
	bic      r1, r1, #2               ; 02389C14 0210c1e3
	orr      r0, r1, r0, lsr #30      ; 02389C18 200f81e1
	b        .loc_02389F84            ; 02389C1C d80000ea
.loc_02389C20:
	and      r0, r0, #0xff            ; 02389C20 ff0000e2
	strb     r0, [r8, #0x15]          ; 02389C24 1500c8e5
	b        .loc_0238A028            ; 02389C28 fe0000ea
.loc_02389C2C:
	and      r0, r0, #0xff            ; 02389C2C ff0000e2
	strb     r0, [r8, #0x1a]          ; 02389C30 1a00c8e5
	b        .loc_0238A028            ; 02389C34 fb0000ea
.loc_02389C38:
	and      r0, r0, #0xff            ; 02389C38 ff0000e2
	strb     r0, [r8, #0x19]          ; 02389C3C 1900c8e5
	b        .loc_0238A028            ; 02389C40 f80000ea
.loc_02389C44:
	and      r0, r0, #0xff            ; 02389C44 ff0000e2
	strb     r0, [r8, #0x18]          ; 02389C48 1800c8e5
	b        .loc_0238A028            ; 02389C4C f50000ea
.loc_02389C50:
	and      r0, r0, #0xff            ; 02389C50 ff0000e2
	strb     r0, [r8, #0x1b]          ; 02389C54 1b00c8e5
	b        .loc_0238A028            ; 02389C58 f20000ea
.loc_02389C5C:
	and      r0, r0, #0xff            ; 02389C5C ff0000e2
	strb     r0, [r8, #0xe]           ; 02389C60 0e00c8e5
	b        .loc_0238A028            ; 02389C64 ef0000ea
.loc_02389C68:
	and      r0, r0, #0xff            ; 02389C68 ff0000e2
	strb     r0, [r8, #0xf]           ; 02389C6C 0f00c8e5
	b        .loc_0238A028            ; 02389C70 ec0000ea
.loc_02389C74:
	and      r0, r0, #0xff            ; 02389C74 ff0000e2
	strb     r0, [r8, #0x10]          ; 02389C78 1000c8e5
	b        .loc_0238A028            ; 02389C7C e90000ea
.loc_02389C80:
	and      r0, r0, #0xff            ; 02389C80 ff0000e2
	strb     r0, [r8, #0x11]          ; 02389C84 1100c8e5
	b        .loc_0238A028            ; 02389C88 e60000ea
.loc_02389C8C:
	ldrb     r1, [r8, #0x3b]          ; 02389C8C 3b10d8e5
	cmp      r1, #3                   ; 02389C90 030051e3
	bhs      .loc_0238A028            ; 02389C94 e300002a
	add      r2, r8, r1, lsl #2       ; 02389C98 012188e0
	and      r1, r0, #0xff            ; 02389C9C ff1000e2
	ldr      r0, [r8, #0x28]          ; 02389CA0 280098e5
	str      r0, [r2, #0x2c]          ; 02389CA4 2c0082e5
	ldrb     r0, [r8, #0x3b]          ; 02389CA8 3b00d8e5
	add      r0, r8, r0               ; 02389CAC 000088e0
	strb     r1, [r0, #0x38]          ; 02389CB0 3810c0e5
	ldrb     r0, [r8, #0x3b]          ; 02389CB4 3b00d8e5
	add      r0, r0, #1               ; 02389CB8 010080e2
	strb     r0, [r8, #0x3b]          ; 02389CBC 3b00c8e5
	b        .loc_0238A028            ; 02389CC0 d80000ea
.loc_02389CC4:
	and      r0, r0, #0xff            ; 02389CC4 ff0000e2
	lsl      r1, r0, #0x1f            ; 02389CC8 801fa0e1
	ldrb     r2, [r8]                 ; 02389CCC 0020d8e5
	mov      r0, r8                   ; 02389CD0 0800a0e1
	bic      r2, r2, #8               ; 02389CD4 0820c2e3
	orr      r1, r2, r1, lsr #28      ; 02389CD8 211e82e1
	strb     r1, [r8]                 ; 02389CDC 0010c8e5
	mov      r1, r7                   ; 02389CE0 0710a0e1
	mov      r2, fp                   ; 02389CE4 0b20a0e1
	bl       Sub_02389314             ; 02389CE8 89fdffeb
	mov      r0, r8                   ; 02389CEC 0800a0e1
	bl       Sub_0238937C             ; 02389CF0 a1fdffeb
	b        .loc_0238A028            ; 02389CF4 cb0000ea
.loc_02389CF8:
	and      r2, r0, #0xff            ; 02389CF8 ff2000e2
	mov      r0, r8                   ; 02389CFC 0800a0e1
	mov      r1, r7                   ; 02389D00 0710a0e1
	bl       Sub_0238A118             ; 02389D04 030100eb
	b        .loc_0238A028            ; 02389D08 c60000ea
.loc_02389D0C:
	and      r1, r0, #0xff            ; 02389D0C ff1000e2
	ldrsb    r0, [r8, #0x13]          ; 02389D10 d301d8e1
	add      r0, r1, r0               ; 02389D14 000081e0
	strb     r0, [r8, #0x14]          ; 02389D18 1400c8e5
	ldrb     r0, [r8]                 ; 02389D1C 0000d8e5
	orr      r0, r0, #0x20            ; 02389D20 200080e3
	b        .loc_02389F84            ; 02389D24 960000ea
.loc_02389D28:
	and      r0, r0, #0xff            ; 02389D28 ff0000e2
	lsl      r0, r0, #0x1f            ; 02389D2C 800fa0e1
	ldrb     r1, [r8]                 ; 02389D30 0010d8e5
	bic      r1, r1, #0x20            ; 02389D34 2010c1e3
	orr      r0, r1, r0, lsr #26      ; 02389D38 200d81e1
	b        .loc_02389F84            ; 02389D3C 900000ea
.loc_02389D40:
	ldrsb    r0, [sp, #0x14]          ; 02389D40 d401dde1
	strb     r0, [r8, #0x13]          ; 02389D44 1300c8e5
	b        .loc_0238A028            ; 02389D48 b60000ea
.loc_02389D4C:
	ldrsb    r0, [sp, #0x14]          ; 02389D4C d401dde1
	strb     r0, [r8, #6]             ; 02389D50 0600c8e5
	b        .loc_0238A028            ; 02389D54 b30000ea
.loc_02389D58:
	and      r0, r0, #0xff            ; 02389D58 ff0000e2
	sub      r0, r0, #0x40            ; 02389D5C 400040e2
	strb     r0, [r8, #8]             ; 02389D60 0800c8e5
	b        .loc_0238A028            ; 02389D64 af0000ea
.loc_02389D68:
	ldr      r1, [pc, #0x324]         ; 02389D68 24139fe5
	ldr      r1, [r1]                 ; 02389D6C 001091e5
	cmp      r1, #0                   ; 02389D70 000051e3
	beq      .loc_0238A028            ; 02389D74 ab00000a
	and      r1, r0, #0xff            ; 02389D78 ff1000e2
	mov      r0, r7                   ; 02389D7C 0700a0e1
	bl       Sub_0238A098             ; 02389D80 c40000eb
	b        .loc_0238A028            ; 02389D84 a70000ea
.loc_02389D88:
	mov      r2, r5                   ; 02389D88 0520a0e1
	cmp      sb, #0                   ; 02389D8C 000059e3
	moveq    r2, #1                   ; 02389D90 0120a003
	mov      r0, r8                   ; 02389D94 0800a0e1
	mov      r1, r7                   ; 02389D98 0710a0e1
	bl       Sub_02389180             ; 02389D9C f7fcffeb
	lsl      r0, r0, #0x10            ; 02389DA0 0008a0e1
	cmp      r4, #0                   ; 02389DA4 000054e3
	asr      r0, r0, #0x10            ; 02389DA8 4008a0e1
	beq      .loc_0238A028            ; 02389DAC 9d00000a
	cmp      r6, #0xe0                ; 02389DB0 e00056e3
	beq      .loc_02389DD4            ; 02389DB4 0600000a
	cmp      r6, #0xe1                ; 02389DB8 e10056e3
	beq      .loc_02389DCC            ; 02389DBC 0200000a
	cmp      r6, #0xe3                ; 02389DC0 e30056e3
	strheq   r0, [r8, #0x16]          ; 02389DC4 b601c801
	b        .loc_0238A028            ; 02389DC8 960000ea
.loc_02389DCC:
	strh     r0, [r7, #0x18]          ; 02389DCC b801c7e1
	b        .loc_0238A028            ; 02389DD0 940000ea
.loc_02389DD4:
	strh     r0, [r8, #0x1c]          ; 02389DD4 bc01c8e1
	b        .loc_0238A028            ; 02389DD8 920000ea
.loc_02389DDC:
	mov      r0, r8                   ; 02389DDC 0800a0e1
	bl       Sub_02388BFC             ; 02389DE0 85fbffeb
	cmp      sb, #0                   ; 02389DE4 000059e3
	mov      r2, r5                   ; 02389DE8 0520a0e1
	mov      sb, r0                   ; 02389DEC 0090a0e1
	moveq    r2, #1                   ; 02389DF0 0120a003
	mov      r0, r8                   ; 02389DF4 0800a0e1
	mov      r1, r7                   ; 02389DF8 0710a0e1
	bl       Sub_02389180             ; 02389DFC dffcffeb
	lsl      r0, r0, #0x10            ; 02389E00 0008a0e1
	mov      r1, sb                   ; 02389E04 0910a0e1
	asr      sb, r0, #0x10            ; 02389E08 4098a0e1
	mov      r0, r7                   ; 02389E0C 0700a0e1
	bl       Sub_0238A098             ; 02389E10 a00000eb
	cmp      r4, #0                   ; 02389E14 000054e3
	mov      r4, r0                   ; 02389E18 0040a0e1
	cmpne    r4, #0                   ; 02389E1C 00005413
	beq      .loc_0238A028            ; 02389E20 8000000a
	sub      r0, r6, #0xb0            ; 02389E24 b00046e2
	cmp      r0, #0xd                 ; 02389E28 0d0050e3
	bhi      .loc_0238A028            ; 02389E2C 7d00008a
	add      r0, pc, r0, lsl #1       ; 02389E30 80008fe0
	ldrh     r0, [r0, #4]             ; 02389E34 b400d0e1
	add      pc, pc, r0               ; 02389E38 00f08fe0
	.word    0x00200018          ; 02389E3C
	.word    0x0038002C          ; 02389E40
	.word    0x00600048          ; 02389E44
	.word    0x01E80084          ; 02389E48
	.word    0x00D000BC          ; 02389E4C
	.word    0x00F800E4          ; 02389E50
	.word    0x0120010C          ; 02389E54
.loc_02389E58:
	strh     sb, [r4]                 ; 02389E58 b090c4e1
	b        .loc_0238A028            ; 02389E5C 710000ea
.loc_02389E60:
	ldrsh    r0, [r4]                 ; 02389E60 f000d4e1
	add      r0, r0, sb               ; 02389E64 090080e0
	b        .loc_02389EF4            ; 02389E68 210000ea
.loc_02389E6C:
	ldrsh    r0, [r4]                 ; 02389E6C f000d4e1
	sub      r0, r0, sb               ; 02389E70 090040e0
	b        .loc_02389EF4            ; 02389E74 1e0000ea
.loc_02389E78:
	ldrsh    r0, [r4]                 ; 02389E78 f000d4e1
	mul      r1, r0, sb               ; 02389E7C 900901e0
	strh     r1, [r4]                 ; 02389E80 b010c4e1
	b        .loc_0238A028            ; 02389E84 670000ea
.loc_02389E88:
	cmp      sb, #0                   ; 02389E88 000059e3
	beq      .loc_0238A028            ; 02389E8C 6500000a
	mov      r1, sb                   ; 02389E90 0910a0e1
	ldrsh    r0, [r4]                 ; 02389E94 f000d4e1
	bl       Sub_02383840             ; 02389E98 68e6ffeb
	b        .loc_02389EF4            ; 02389E9C 140000ea
.loc_02389EA0:
	cmp      sb, #0                   ; 02389EA0 000059e3
	ldrshge  r0, [r4]                 ; 02389EA4 f000d4a1
	lslge    r0, r0, sb               ; 02389EA8 1009a0a1
	strhge   r0, [r4]                 ; 02389EAC b000c4a1
	ldrshlt  r1, [r4]                 ; 02389EB0 f010d4b1
	rsblt    r0, sb, #0               ; 02389EB4 000069b2
	asrlt    r0, r1, r0               ; 02389EB8 5100a0b1
	strhlt   r0, [r4]                 ; 02389EBC b000c4b1
	b        .loc_0238A028            ; 02389EC0 580000ea
.loc_02389EC4:
	cmp      sb, #0                   ; 02389EC4 000059e3
	rsblt    r0, sb, #0               ; 02389EC8 000069b2
	lsllt    r0, r0, #0x10            ; 02389ECC 0008a0b1
	mov      r6, #0                   ; 02389ED0 0060a0e3
	asrlt    sb, r0, #0x10            ; 02389ED4 4098a0b1
	movlt    r6, #1                   ; 02389ED8 0160a0b3
	bl       Sub_023878B8             ; 02389EDC 75f6ffeb
	add      r1, sb, #1               ; 02389EE0 011089e2
	mul      r1, r0, r1               ; 02389EE4 900101e0
	asr      r0, r1, #0x10            ; 02389EE8 4108a0e1
	cmp      r6, #0                   ; 02389EEC 000056e3
	rsbne    r0, r0, #0               ; 02389EF0 00006012
.loc_02389EF4:
	strh     r0, [r4]                 ; 02389EF4 b000c4e1
	b        .loc_0238A028            ; 02389EF8 4a0000ea
.loc_02389EFC:
	ldrsh    r0, [r4]                 ; 02389EFC f000d4e1
	cmp      r0, sb                   ; 02389F00 090050e1
	moveq    r0, #1                   ; 02389F04 0100a003
	movne    r0, #0                   ; 02389F08 0000a013
	b        .loc_02389F70            ; 02389F0C 170000ea
.loc_02389F10:
	ldrsh    r0, [r4]                 ; 02389F10 f000d4e1
	cmp      r0, sb                   ; 02389F14 090050e1
	movge    r0, #1                   ; 02389F18 0100a0a3
	movlt    r0, #0                   ; 02389F1C 0000a0b3
	b        .loc_02389F70            ; 02389F20 120000ea
.loc_02389F24:
	ldrsh    r0, [r4]                 ; 02389F24 f000d4e1
	cmp      r0, sb                   ; 02389F28 090050e1
	movgt    r0, #1                   ; 02389F2C 0100a0c3
	movle    r0, #0                   ; 02389F30 0000a0d3
	b        .loc_02389F70            ; 02389F34 0d0000ea
.loc_02389F38:
	ldrsh    r0, [r4]                 ; 02389F38 f000d4e1
	cmp      r0, sb                   ; 02389F3C 090050e1
	movle    r0, #1                   ; 02389F40 0100a0d3
	movgt    r0, #0                   ; 02389F44 0000a0c3
	b        .loc_02389F70            ; 02389F48 080000ea
.loc_02389F4C:
	ldrsh    r0, [r4]                 ; 02389F4C f000d4e1
	cmp      r0, sb                   ; 02389F50 090050e1
	movlt    r0, #1                   ; 02389F54 0100a0b3
	movge    r0, #0                   ; 02389F58 0000a0a3
	b        .loc_02389F70            ; 02389F5C 030000ea
.loc_02389F60:
	ldrsh    r0, [r4]                 ; 02389F60 f000d4e1
	cmp      r0, sb                   ; 02389F64 090050e1
	movne    r0, #1                   ; 02389F68 0100a013
	moveq    r0, #0                   ; 02389F6C 0000a003
.loc_02389F70:
	ldrb     r1, [r8]                 ; 02389F70 0010d8e5
	and      r0, r0, #0xff            ; 02389F74 ff0000e2
	lsl      r0, r0, #0x1f            ; 02389F78 800fa0e1
	bic      r1, r1, #0x40            ; 02389F7C 4010c1e3
	orr      r0, r1, r0, lsr #25      ; 02389F80 a00c81e1
.loc_02389F84:
	strb     r0, [r8]                 ; 02389F84 0000c8e5
	b        .loc_0238A028            ; 02389F88 260000ea
.loc_02389F8C:
	cmp      r4, #0                   ; 02389F8C 000054e3
	beq      .loc_0238A028            ; 02389F90 2400000a
	sub      r0, r6, #0xfc            ; 02389F94 fc0046e2
	cmp      r0, #3                   ; 02389F98 030050e3
	bhi      .loc_0238A028            ; 02389F9C 2100008a
	add      r0, pc, r0, lsl #1       ; 02389FA0 80008fe0
	ldrh     r0, [r0, #4]             ; 02389FA4 b400d0e1
	add      pc, pc, r0               ; 02389FA8 00f08fe0
	.word    0x00040028          ; 02389FAC
	.word    0x00700078          ; 02389FB0
.loc_02389FB4:
	ldrb     r0, [r8, #0x3b]          ; 02389FB4 3b00d8e5
	cmp      r0, #0                   ; 02389FB8 000050e3
	subne    r0, r0, #1               ; 02389FBC 01004012
	strbne   r0, [r8, #0x3b]          ; 02389FC0 3b00c815
	andne    r0, r0, #0xff            ; 02389FC4 ff000012
	addne    r0, r8, r0, lsl #2       ; 02389FC8 00018810
	ldrne    r0, [r0, #0x2c]          ; 02389FCC 2c009015
.loc_02389FD0:
	strne    r0, [r8, #0x28]          ; 02389FD0 28008815
	b        .loc_0238A028            ; 02389FD4 130000ea
.loc_02389FD8:
	ldrb     r0, [r8, #0x3b]          ; 02389FD8 3b00d8e5
	cmp      r0, #0                   ; 02389FDC 000050e3
	beq      .loc_0238A028            ; 02389FE0 1000000a
	add      r1, r8, r0               ; 02389FE4 001088e0
	ldrb     r0, [r1, #0x37]          ; 02389FE8 3700d1e5
	cmp      r0, #0                   ; 02389FEC 000050e3
	beq      .loc_0238A00C            ; 02389FF0 0500000a
	sub      r0, r0, #1               ; 02389FF4 010040e2
	ands     r0, r0, #0xff            ; 02389FF8 ff0010e2
	ldrbeq   r0, [r8, #0x3b]          ; 02389FFC 3b00d805
	subeq    r0, r0, #1               ; 0238A000 01004002
	strbeq   r0, [r8, #0x3b]          ; 0238A004 3b00c805
	beq      .loc_0238A028            ; 0238A008 0600000a
.loc_0238A00C:
	strb     r0, [r1, #0x37]          ; 0238A00C 3700c1e5
	ldrb     r0, [r8, #0x3b]          ; 0238A010 3b00d8e5
	add      r0, r8, r0, lsl #2       ; 0238A014 000188e0
	ldr      r0, [r0, #0x28]          ; 0238A018 280090e5
	b        .loc_02389B58            ; 0238A01C cdfeffea
.loc_0238A020:
	mvn      r0, #0                   ; 0238A020 0000e0e3
	b        .loc_0238A048            ; 0238A024 070000ea
.loc_0238A028:
	ldr      r0, [r8, #0x20]          ; 0238A028 200098e5
	cmp      r0, #0                   ; 0238A02C 000050e3
	bne      .loc_0238A044            ; 0238A030 0300001a
	ldrb     r0, [r8]                 ; 0238A034 0000d8e5
	lsl      r0, r0, #0x1b            ; 0238A038 800da0e1
	lsrs     r0, r0, #0x1f            ; 0238A03C a00fb0e1
	beq      .loc_023896FC            ; 0238A040 adfdff0a
.loc_0238A044:
	mov      r0, #0                   ; 0238A044 0000a0e3
.loc_0238A048:
	cmp      r0, #0                   ; 0238A048 000050e3
	moveq    r0, #1                   ; 0238A04C 0100a003
	streq    r0, [sp, #0x10]          ; 0238A050 10008d05
	beq      .loc_0238A064            ; 0238A054 0200000a
	mov      r0, r7                   ; 0238A058 0700a0e1
	mov      r1, sl                   ; 0238A05C 0a10a0e1
	bl       Sub_023893DC             ; 0238A060 ddfcffeb
.loc_0238A064:
	add      sl, sl, #1               ; 0238A064 01a08ae2
	cmp      sl, #0x10                ; 0238A068 10005ae3
	blt      .loc_02389640            ; 0238A06C 73fdffba
	ldr      r0, [sp, #0x10]          ; 0238A070 10009de5
	cmp      r0, #0                   ; 0238A074 000050e3
	moveq    r0, #1                   ; 0238A078 0100a003
	movne    r0, #0                   ; 0238A07C 0000a013
	add      sp, sp, #0x24            ; 0238A080 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238A084 f04fbde8
	bx       lr                       ; 0238A088 1eff2fe1
	.word    0x0000FFFF          ; 0238A08C
	.word    0x03801188          ; 0238A090
	.word    0x0380851C          ; 0238A094


Sub_0238A098::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0238A098, 0x40 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x34]          ; 0238A098 34209fe5
	ldr      r3, [r2]                 ; 0238A09C 003092e5
	cmp      r3, #0                   ; 0238A0A0 000053e3
	moveq    r0, #0                   ; 0238A0A4 0000a003
	bxeq     lr                       ; 0238A0A8 1eff2f01
	cmp      r1, #0x10                ; 0238A0AC 100051e3
	ldrblt   r2, [r0, #1]             ; 0238A0B0 0120d0b5
	addlt    r3, r3, #0x20            ; 0238A0B4 203083b2
	movlt    r0, #0x24                ; 0238A0B8 2400a0b3
	mlalt    r0, r2, r0, r3           ; 0238A0BC 923020b0
	addlt    r0, r0, r1, lsl #1       ; 0238A0C0 810080b0
	addge    r2, r3, #0x260           ; 0238A0C4 262e83a2
	subge    r0, r1, #0x10            ; 0238A0C8 100041a2
	addge    r0, r2, r0, lsl #1       ; 0238A0CC 800082a0
	bx       lr                       ; 0238A0D0 1eff2fe1
	.word    0x03808538          ; 0238A0D4


Memcpy_0238A0D8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238A0D8, 0x40 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x34]          ; 0238A0D8 34309fe5
	mov      r0, #0                   ; 0238A0DC 0000a0e3
	b        .loc_0238A104            ; 0238A0E0 070000ea
.loc_0238A0E4:
	ldrb     r1, [r3, r0, lsl #6]     ; 0238A0E4 0013d3e7
	lsl      r2, r1, #0x1f            ; 0238A0E8 812fa0e1
	lsrs     r2, r2, #0x1f            ; 0238A0EC a22fb0e1
	biceq    r1, r1, #1               ; 0238A0F0 0110c103
	orreq    r1, r1, #1               ; 0238A0F4 01108103
	strbeq   r1, [r3, r0, lsl #6]     ; 0238A0F8 0013c307
	bxeq     lr                       ; 0238A0FC 1eff2f01
	add      r0, r0, #1               ; 0238A100 010080e2
.loc_0238A104:
	cmp      r0, #0x20                ; 0238A104 200050e3
	blt      .loc_0238A0E4            ; 0238A108 f5ffffba
	mvn      r0, #0                   ; 0238A10C 0000e0e3
	bx       lr                       ; 0238A110 1eff2fe1
	.word    0x03808CBC          ; 0238A114


Sub_0238A118::
; Contains a loop
; arm at 0x0238A118, 0x7C bytes
; calls: Sub_02389314, Sub_0238937C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0238A118 10402de9
	mov      r4, r0                   ; 0238A11C 0040a0e1
	cmp      r2, #3                   ; 0238A120 030052e3
	bhi      .loc_0238A18C            ; 0238A124 1800008a
	add      r2, pc, r2, lsl #1       ; 0238A128 82208fe0
	ldrh     r2, [r2, #4]             ; 0238A12C b420d2e1
	add      pc, pc, r2               ; 0238A130 02f08fe0
	.word    0x00140004          ; 0238A134
	.word    0x00380020          ; 0238A138
.loc_0238A13C:
	ldrb     r0, [r4]                 ; 0238A13C 0000d4e5
	bic      r0, r0, #4               ; 0238A140 0400c0e3
.loc_0238A144:
	strb     r0, [r4]                 ; 0238A144 0000c4e5
	b        .loc_0238A18C            ; 0238A148 0f0000ea
.loc_0238A14C:
	ldrb     r0, [r4]                 ; 0238A14C 0000d4e5
	orr      r0, r0, #4               ; 0238A150 040080e3
	b        .loc_0238A144            ; 0238A154 faffffea
.loc_0238A158:
	ldrb     r3, [r4]                 ; 0238A158 0030d4e5
	mvn      r2, #0                   ; 0238A15C 0020e0e3
	orr      r3, r3, #4               ; 0238A160 043083e3
	strb     r3, [r4]                 ; 0238A164 0030c4e5
	bl       Sub_02389314             ; 0238A168 69fcffeb
	b        .loc_0238A18C            ; 0238A16C 060000ea
.loc_0238A170:
	ldrb     r3, [r4]                 ; 0238A170 0030d4e5
	mov      r2, #0x7f                ; 0238A174 7f20a0e3
	orr      r3, r3, #4               ; 0238A178 043083e3
	strb     r3, [r4]                 ; 0238A17C 0030c4e5
	bl       Sub_02389314             ; 0238A180 63fcffeb
	mov      r0, r4                   ; 0238A184 0400a0e1
	bl       Sub_0238937C             ; 0238A188 7bfcffeb
.loc_0238A18C:
	pop      {r4, lr}                 ; 0238A18C 1040bde8
	bx       lr                       ; 0238A190 1eff2fe1


Sub_0238A194::
; Uses multiply instructions
; Contains a loop
; arm at 0x0238A194, 0x148 bytes
; calls: Thunk_023879CC, Thunk_023879D0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238A194 f8402de9
	movs     r7, r1                   ; 0238A198 0170b0e1
	mov      r6, r0                   ; 0238A19C 0060a0e1
	mov      r5, r2                   ; 0238A1A0 0250a0e1
	mov      r4, r3                   ; 0238A1A4 0340a0e1
	movmi    r0, #0                   ; 0238A1A8 0000a043
	bmi      .loc_0238A2D4            ; 0238A1AC 4800004a
	bl       Thunk_023879CC           ; 0238A1B0 05f6ffeb
	ldr      r0, [r6, #0x38]          ; 0238A1B4 380096e5
	cmp      r7, r0                   ; 0238A1B8 000057e1
	blo      .loc_0238A1CC            ; 0238A1BC 0200003a
.loc_0238A1C0:
	bl       Thunk_023879D0           ; 0238A1C0 02f6ffeb
	mov      r0, #0                   ; 0238A1C4 0000a0e3
	b        .loc_0238A2D4            ; 0238A1C8 410000ea
.loc_0238A1CC:
	add      r0, r6, r7, lsl #2       ; 0238A1CC 070186e0
	ldr      r1, [r0, #0x3c]          ; 0238A1D0 3c1090e5
	and      r0, r1, #0xff            ; 0238A1D4 ff0001e2
	strb     r1, [r4]                 ; 0238A1D8 0010c4e5
	cmp      r0, #0x11                ; 0238A1DC 110050e3
	bhi      .loc_0238A2C8            ; 0238A1E0 3800008a
	add      r0, pc, r0, lsl #1       ; 0238A1E4 80008fe0
	ldrh     r0, [r0, #4]             ; 0238A1E8 b400d0e1
	add      pc, pc, r0               ; 0238A1EC 00f08fe0
	.word    0x002000D4          ; 0238A1F0
	.word    0x00200020          ; 0238A1F4
	.word    0x00200020          ; 0238A1F8
	.word    0x00D400D4          ; 0238A1FC
	.word    0x00D400D4          ; 0238A200
	.word    0x00D400D4          ; 0238A204
	.word    0x00D400D4          ; 0238A208
	.word    0x00D400D4          ; 0238A20C
	.word    0x00880040          ; 0238A210
.loc_0238A214:
	add      r3, r6, r1, lsr #8       ; 0238A214 213486e0
	add      r2, r4, #2               ; 0238A218 022084e2
	mov      r1, #5                   ; 0238A21C 0510a0e3
.loc_0238A220:
	ldrh     r0, [r3], #2             ; 0238A220 b200d3e0
	subs     r1, r1, #1               ; 0238A224 011051e2
	strh     r0, [r2], #2             ; 0238A228 b200c2e0
	bne      .loc_0238A220            ; 0238A22C fbffff1a
	b        .loc_0238A2CC            ; 0238A230 250000ea
.loc_0238A234:
	ldrb     r0, [r6, r1, lsr #8]     ; 0238A234 2104d6e7
	add      r2, r6, r1, lsr #8       ; 0238A238 212486e0
	ldrb     r1, [r2, #1]             ; 0238A23C 0110d2e5
	cmp      r5, r0                   ; 0238A240 000055e1
	blt      .loc_0238A250            ; 0238A244 010000ba
	cmp      r5, r1                   ; 0238A248 010055e1
	ble      .loc_0238A254            ; 0238A24C 000000da
.loc_0238A250:
	b        .loc_0238A1C0            ; 0238A250 daffffea
.loc_0238A254:
	sub      r1, r5, r0               ; 0238A254 001045e0
	mov      r0, #0xc                 ; 0238A258 0c00a0e3
	mla      r0, r1, r0, r2           ; 0238A25C 912020e0
	add      r2, r0, #2               ; 0238A260 022080e2
	mov      r1, #6                   ; 0238A264 0610a0e3
.loc_0238A268:
	ldrh     r0, [r2], #2             ; 0238A268 b200d2e0
	subs     r1, r1, #1               ; 0238A26C 011051e2
	strh     r0, [r4], #2             ; 0238A270 b200c4e0
	bne      .loc_0238A268            ; 0238A274 fbffff1a
	b        .loc_0238A2CC            ; 0238A278 130000ea
.loc_0238A27C:
	add      r2, r6, r1, lsr #8       ; 0238A27C 212486e0
	mov      r1, #0                   ; 0238A280 0010a0e3
	b        .loc_0238A298            ; 0238A284 030000ea
.loc_0238A288:
	add      r1, r1, #1               ; 0238A288 011081e2
	cmp      r1, #8                   ; 0238A28C 080051e3
	blt      .loc_0238A298            ; 0238A290 000000ba
	b        .loc_0238A1C0            ; 0238A294 c9ffffea
.loc_0238A298:
	ldrb     r0, [r2, r1]             ; 0238A298 0100d2e7
	cmp      r5, r0                   ; 0238A29C 000055e1
	bgt      .loc_0238A288            ; 0238A2A0 f8ffffca
	mov      r0, #0xc                 ; 0238A2A4 0c00a0e3
	mla      r0, r1, r0, r2           ; 0238A2A8 912020e0
	add      r2, r0, #8               ; 0238A2AC 082080e2
	mov      r1, #6                   ; 0238A2B0 0610a0e3
.loc_0238A2B4:
	ldrh     r0, [r2], #2             ; 0238A2B4 b200d2e0
	subs     r1, r1, #1               ; 0238A2B8 011051e2
	strh     r0, [r4], #2             ; 0238A2BC b200c4e0
	bne      .loc_0238A2B4            ; 0238A2C0 fbffff1a
	b        .loc_0238A2CC            ; 0238A2C4 000000ea
.loc_0238A2C8:
	b        .loc_0238A1C0            ; 0238A2C8 bcffffea
.loc_0238A2CC:
	bl       Thunk_023879D0           ; 0238A2CC bff5ffeb
	mov      r0, #1                   ; 0238A2D0 0100a0e3
.loc_0238A2D4:
	pop      {r3, r4, r5, r6, r7, lr} ; 0238A2D4 f840bde8
	bx       lr                       ; 0238A2D8 1eff2fe1


Sub_0238A2DC::
; General logic (not yet identified)
; arm at 0x0238A2DC, 0x40 bytes
; calls: Thunk_023879CC, Thunk_023879D0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238A2DC 38402de9
	mov      r5, r0                   ; 0238A2E0 0050a0e1
	mov      r4, r1                   ; 0238A2E4 0140a0e1
	bl       Thunk_023879CC           ; 0238A2E8 b7f5ffeb
	add      r0, r5, r4, lsl #2       ; 0238A2EC 040185e0
	ldr      r4, [r0, #0x3c]          ; 0238A2F0 3c4090e5
	cmp      r4, #0                   ; 0238A2F4 000054e3
	beq      .loc_0238A308            ; 0238A2F8 0200000a
	cmp      r4, #0x2000000           ; 0238A2FC 020454e3
	addlo    r4, r5, r4               ; 0238A300 04408530
	b        .loc_0238A30C            ; 0238A304 000000ea
.loc_0238A308:
	mov      r4, #0                   ; 0238A308 0040a0e3
.loc_0238A30C:
	bl       Thunk_023879D0           ; 0238A30C aff5ffeb
	mov      r0, r4                   ; 0238A310 0400a0e1
	pop      {r3, r4, r5, lr}         ; 0238A314 3840bde8
	bx       lr                       ; 0238A318 1eff2fe1


Sub_0238A31C::
; General logic (not yet identified)
; arm at 0x0238A31C, 0x148 bytes
; calls: Sub_0238A2DC, Sub_023880F4, Sub_02388130, Sub_0238817C, Sub_02388268, Sub_02388288, Thunk_023882A4, Sub_023882AC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238A31C f8432de9
	ldr      r5, [sp, #0x24]          ; 0238A320 24509de5
	mov      r8, r1                   ; 0238A324 0180a0e1
	ldrb     r4, [r5, #0xa]           ; 0238A328 0a40d5e5
	ldrb     r1, [r5]                 ; 0238A32C 0010d5e5
	cmp      r4, #0xff                ; 0238A330 ff0054e3
	mov      r6, r3                   ; 0238A334 0360a0e1
	mov      sb, r0                   ; 0238A338 0090a0e1
	mov      r7, r2                   ; 0238A33C 0270a0e1
	mvneq    r6, #0                   ; 0238A340 0060e003
	moveq    r4, #0                   ; 0238A344 0040a003
	cmp      r1, #4                   ; 0238A348 040051e3
	bhi      .loc_0238A3FC            ; 0238A34C 2a00008a
	add      r0, pc, r1, lsl #1       ; 0238A350 81008fe0
	ldrh     r0, [r0, #4]             ; 0238A354 b400d0e1
	add      pc, pc, r0               ; 0238A358 00f08fe0
	.word    0x0008009C          ; 0238A35C
	.word    0x008C0078          ; 0238A360
	.word    0x00060008          ; 0238A364
.loc_0238A368:
	cmp      r1, #1                   ; 0238A368 010051e3
	bne      .loc_0238A3AC            ; 0238A36C 0e00001a
	ldr      r2, [sp, #0x20]          ; 0238A370 20209de5
	ldrh     r0, [r5, #4]             ; 0238A374 b400d5e1
	ldrh     r1, [r5, #2]             ; 0238A378 b210d5e1
	add      r0, r2, r0, lsl #3       ; 0238A37C 800182e0
	ldr      r0, [r0, #0x18]          ; 0238A380 180090e5
	cmp      r0, #0                   ; 0238A384 000050e3
	moveq    r1, #0                   ; 0238A388 0010a003
	beq      .loc_0238A3B8            ; 0238A38C 0900000a
	ldr      r2, [r0, #0x38]          ; 0238A390 382090e5
	cmp      r1, r2                   ; 0238A394 020051e1
	movhs    r1, #0                   ; 0238A398 0010a023
	bhs      .loc_0238A3B8            ; 0238A39C 0500002a
	bl       Sub_0238A2DC             ; 0238A3A0 cdffffeb
	mov      r1, r0                   ; 0238A3A4 0010a0e1
	b        .loc_0238A3B8            ; 0238A3A8 020000ea
.loc_0238A3AC:
	ldrh     r1, [r5, #4]             ; 0238A3AC b410d5e1
	ldrh     r0, [r5, #2]             ; 0238A3B0 b200d5e1
	orr      r1, r0, r1, lsl #16      ; 0238A3B4 011880e1
.loc_0238A3B8:
	cmp      r1, #0                   ; 0238A3B8 000051e3
	moveq    r0, #0                   ; 0238A3BC 0000a003
	beq      .loc_0238A400            ; 0238A3C0 0e00000a
	mov      r0, sb                   ; 0238A3C4 0900a0e1
	mov      r3, r6                   ; 0238A3C8 0630a0e1
	add      r2, r1, #0xc             ; 0238A3CC 0c2081e2
	bl       Sub_023880F4             ; 0238A3D0 47f7ffeb
	b        .loc_0238A400            ; 0238A3D4 090000ea
.loc_0238A3D8:
	ldrh     r1, [r5, #2]             ; 0238A3D8 b210d5e1
	mov      r0, sb                   ; 0238A3DC 0900a0e1
	mov      r2, r6                   ; 0238A3E0 0620a0e1
	bl       Sub_02388130             ; 0238A3E4 51f7ffeb
	b        .loc_0238A400            ; 0238A3E8 040000ea
.loc_0238A3EC:
	mov      r0, sb                   ; 0238A3EC 0900a0e1
	mov      r1, r6                   ; 0238A3F0 0610a0e1
	bl       Sub_0238817C             ; 0238A3F4 60f7ffeb
	b        .loc_0238A400            ; 0238A3F8 000000ea
.loc_0238A3FC:
	mov      r0, #0                   ; 0238A3FC 0000a0e3
.loc_0238A400:
	cmp      r0, #0                   ; 0238A400 000050e3
	moveq    r0, #0                   ; 0238A404 0000a003
	beq      .loc_0238A45C            ; 0238A408 1300000a
	strb     r8, [sb, #8]             ; 0238A40C 0880c9e5
	ldrb     r1, [r5, #6]             ; 0238A410 0610d5e5
	mov      r0, sb                   ; 0238A414 0900a0e1
	strb     r1, [sb, #5]             ; 0238A418 0510c9e5
	strb     r7, [sb, #9]             ; 0238A41C 0970c9e5
	ldrb     r1, [r5, #7]             ; 0238A420 0710d5e5
	bl       Sub_02388268             ; 0238A424 8ff7ffeb
	ldrb     r1, [r5, #8]             ; 0238A428 0810d5e5
	mov      r0, sb                   ; 0238A42C 0900a0e1
	bl       Sub_02388288             ; 0238A430 94f7ffeb
	ldrb     r1, [r5, #9]             ; 0238A434 0910d5e5
	mov      r0, sb                   ; 0238A438 0900a0e1
	bl       Thunk_023882A4           ; 0238A43C 98f7ffeb
	mov      r0, sb                   ; 0238A440 0900a0e1
	mov      r1, r4                   ; 0238A444 0410a0e1
	bl       Sub_023882AC             ; 0238A448 97f7ffeb
	ldrb     r1, [r5, #0xb]           ; 0238A44C 0b10d5e5
	mov      r0, #1                   ; 0238A450 0100a0e3
	sub      r1, r1, #0x40            ; 0238A454 401041e2
	strb     r1, [sb, #0xa]           ; 0238A458 0a10c9e5
.loc_0238A45C:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238A45C f843bde8
	bx       lr                       ; 0238A460 1eff2fe1


Sub_0238A464::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0238A464, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc, #0x14]          ; 0238A464 14c09fe5
	mov      r3, #0x24                ; 0238A468 2430a0e3
	ldr      ip, [ip]                 ; 0238A46C 00c09ce5
	mla      r3, r0, r3, ip           ; 0238A470 90c323e0
	add      r0, r3, r1, lsl #1       ; 0238A474 810083e0
	strh     r2, [r0, #0x20]          ; 0238A478 b022c0e1
	bx       lr                       ; 0238A47C 1eff2fe1
	.word    0x03808538          ; 0238A480


Sub_0238A484::
; Leaf function (calls nothing)
; arm at 0x0238A484, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 0238A484 10209fe5
	ldr      r2, [r2]                 ; 0238A488 002092e5
	add      r0, r2, r0, lsl #1       ; 0238A48C 800082e0
	add      r0, r0, #0x200           ; 0238A490 020c80e2
	strh     r1, [r0, #0x60]          ; 0238A494 b016c0e1
	bx       lr                       ; 0238A498 1eff2fe1
	.word    0x03808538          ; 0238A49C


Sub_0238A4A0::
; Contains a loop
; arm at 0x0238A4A0, 0x88 bytes
; calls: Sub_02387560, Sub_02387B24
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238A4A0 f8402de9
	ldr      r0, [pc, #0x78]          ; 0238A4A4 78009fe5
	mov      r4, #0                   ; 0238A4A8 0040a0e3
	ldr      r0, [r0]                 ; 0238A4AC 000090e5
	mov      r5, r4                   ; 0238A4B0 0450a0e1
	cmp      r0, #0                   ; 0238A4B4 000050e3
	beq      .loc_0238A51C            ; 0238A4B8 1700000a
	mov      r7, r4                   ; 0238A4BC 0470a0e1
	mov      r6, #1                   ; 0238A4C0 0160a0e3
.loc_0238A4C4:
	mov      r0, r7                   ; 0238A4C4 0700a0e1
	bl       Sub_02387560             ; 0238A4C8 24f4ffeb
	cmp      r0, #0                   ; 0238A4CC 000050e3
	lslne    r0, r6, r7               ; 0238A4D0 1607a011
	lslne    r0, r0, #0x10            ; 0238A4D4 0008a011
	add      r7, r7, #1               ; 0238A4D8 017087e2
	orrne    r4, r4, r0, lsr #16      ; 0238A4DC 20488411
	cmp      r7, #0x10                ; 0238A4E0 100057e3
	blt      .loc_0238A4C4            ; 0238A4E4 f6ffffba
	mov      r0, #0                   ; 0238A4E8 0000a0e3
	bl       Sub_02387B24             ; 0238A4EC 8cf5ffeb
	cmp      r0, #0                   ; 0238A4F0 000050e3
	mov      r0, #1                   ; 0238A4F4 0100a0e3
	orrne    r5, r5, #1               ; 0238A4F8 01508513
	bl       Sub_02387B24             ; 0238A4FC 88f5ffeb
	cmp      r0, #0                   ; 0238A500 000050e3
	ldr      r0, [pc, #0x18]          ; 0238A504 18009fe5
	orrne    r5, r5, #2               ; 0238A508 02508513
	ldr      r1, [r0]                 ; 0238A50C 001090e5
	strh     r4, [r1, #8]             ; 0238A510 b840c1e1
	ldr      r0, [r0]                 ; 0238A514 000090e5
	strh     r5, [r0, #0xa]           ; 0238A518 ba50c0e1
.loc_0238A51C:
	pop      {r3, r4, r5, r6, r7, lr} ; 0238A51C f840bde8
	bx       lr                       ; 0238A520 1eff2fe1
	.word    0x03808538          ; 0238A524


Memcpy_0238A528::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238A528, 0x2C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x20]          ; 0238A528 20109fe5
	mov      r3, #0                   ; 0238A52C 0030a0e3
	mov      r2, r3                   ; 0238A530 0320a0e1
.loc_0238A534:
	add      r0, r1, r3, lsl #6       ; 0238A534 030381e0
	strb     r2, [r0, #0xf80]         ; 0238A538 802fc0e5
	add      r3, r3, #1               ; 0238A53C 013083e2
	strb     r2, [r0, #0xf81]         ; 0238A540 812fc0e5
	cmp      r3, #8                   ; 0238A544 080053e3
	blt      .loc_0238A534            ; 0238A548 f9ffffba
	bx       lr                       ; 0238A54C 1eff2fe1
	.word    0x0380853C          ; 0238A550


Timer_0238A554::
; General logic (not yet identified)
; arm at 0x0238A554, 0x64 bytes, class: timer
; calls: Timer_023860DC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0238A554 f0412de9
	ldr      ip, [pc, #0x54]          ; 0238A558 54c09fe5
	ldr      r5, [sp, #0x18]          ; 0238A55C 18509de5
	ldrb     r4, [ip, r0, lsl #6]     ; 0238A560 0043dce7
	mov      r8, r1                   ; 0238A564 0180a0e1
	mov      r7, r2                   ; 0238A568 0270a0e1
	mov      r6, r3                   ; 0238A56C 0360a0e1
	cmp      r4, #0                   ; 0238A570 000054e3
	add      r4, ip, r0, lsl #6       ; 0238A574 00438ce0
	beq      .loc_0238A58C            ; 0238A578 0300000a
	add      r0, r4, #0x14            ; 0238A57C 140084e2
	bl       Timer_023860DC           ; 0238A580 d5eeffeb
	mov      r0, #0                   ; 0238A584 0000a0e3
	strb     r0, [r4]                 ; 0238A588 0000c4e5
.loc_0238A58C:
	str      r8, [r4, #4]             ; 0238A58C 048084e5
	str      r7, [r4, #8]             ; 0238A590 087084e5
	str      r6, [r4, #0xc]           ; 0238A594 0c6084e5
	ldr      r0, [sp, #0x1c]          ; 0238A598 1c009de5
	str      r5, [r4, #0x10]          ; 0238A59C 105084e5
	strb     r0, [r4, #1]             ; 0238A5A0 0100c4e5
	mov      r0, #0                   ; 0238A5A4 0000a0e3
	strb     r0, [r4, #2]             ; 0238A5A8 0200c4e5
	pop      {r4, r5, r6, r7, r8, lr} ; 0238A5AC f041bde8
	bx       lr                       ; 0238A5B0 1eff2fe1
	.word    0x038094BC          ; 0238A5B4


Timer_0238A5B8::
; General logic (not yet identified)
; arm at 0x0238A5B8, 0xB4 bytes, class: timer
; calls: Timer_023860DC, Sub_02385EC8, Timer_02385FF8, Timer_02385D38, Timer_02386068
; called from 1 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} ; 0238A5B8 fe432de9
	ldr      r1, [pc, #0xa0]          ; 0238A5BC a0109fe5
	mov      sb, r0                   ; 0238A5C0 0090a0e1
	ldrb     r0, [r1, sb, lsl #6]     ; 0238A5C4 0903d1e7
	add      r8, r1, sb, lsl #6       ; 0238A5C8 098381e0
	cmp      r0, #0                   ; 0238A5CC 000050e3
	beq      .loc_0238A5E4            ; 0238A5D0 0300000a
	add      r0, r8, #0x14            ; 0238A5D4 140088e2
	bl       Timer_023860DC           ; 0238A5D8 bfeeffeb
	mov      r0, #0                   ; 0238A5DC 0000a0e3
	strb     r0, [r8]                 ; 0238A5E0 0000c8e5
.loc_0238A5E4:
	ldrb     r1, [r8, #1]             ; 0238A5E4 0110d8e5
	ldr      r7, [r8, #0xc]           ; 0238A5E8 0c7098e5
	ldr      r6, [r8, #0x10]          ; 0238A5EC 106098e5
	add      r0, r8, #0x14            ; 0238A5F0 140088e2
	ldr      r5, [r8, #4]             ; 0238A5F4 045098e5
	ldr      r4, [r8, #8]             ; 0238A5F8 084098e5
	orr      sb, sb, r1, lsl #8       ; 0238A5FC 019489e1
	bl       Sub_02385EC8             ; 0238A600 30eeffeb
	cmp      r6, #0                   ; 0238A604 000056e3
	cmpeq    r7, #0                   ; 0238A608 00005703
	bne      .loc_0238A62C            ; 0238A60C 0600001a
	ldr      r3, [pc, #0x50]          ; 0238A610 50309fe5
	mov      r1, r5                   ; 0238A614 0510a0e1
	mov      r2, r4                   ; 0238A618 0420a0e1
	add      r0, r8, #0x14            ; 0238A61C 140088e2
	str      sb, [sp]                 ; 0238A620 00908de5
	bl       Timer_02385FF8           ; 0238A624 73eeffeb
	b        .loc_0238A654            ; 0238A628 090000ea
.loc_0238A62C:
	bl       Timer_02385D38           ; 0238A62C c1edffeb
	ldr      r2, [pc, #0x30]          ; 0238A630 30209fe5
	adds     r0, r5, r0               ; 0238A634 000095e0
	stmib    sp, {r2, sb}             ; 0238A638 04028de9
	adc      r2, r4, r1               ; 0238A63C 0120a4e0
	mov      r1, r0                   ; 0238A640 0010a0e1
	mov      r3, r7                   ; 0238A644 0730a0e1
	add      r0, r8, #0x14            ; 0238A648 140088e2
	str      r6, [sp]                 ; 0238A64C 00608de5
	bl       Timer_02386068           ; 0238A650 84eeffeb
.loc_0238A654:
	mov      r0, #1                   ; 0238A654 0100a0e3
	strb     r0, [r8]                 ; 0238A658 0000c8e5
	pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} ; 0238A65C fe43bde8
	bx       lr                       ; 0238A660 1eff2fe1
	.word    0x038094BC          ; 0238A664
	.word    0x038023C8          ; 0238A668


Timer_0238A66C::
; General logic (not yet identified)
; arm at 0x0238A66C, 0x40 bytes, class: timer
; calls: Timer_023860DC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0238A66C 10402de9
	ldr      r2, [pc, #0x30]          ; 0238A670 30209fe5
	ldrb     r1, [r2, r0, lsl #6]     ; 0238A674 0013d2e7
	add      r4, r2, r0, lsl #6       ; 0238A678 004382e0
	cmp      r1, #0                   ; 0238A67C 000051e3
	beq      .loc_0238A6A0            ; 0238A680 0600000a
	add      r0, r4, #0x14            ; 0238A684 140084e2
	bl       Timer_023860DC           ; 0238A688 93eeffeb
	ldrb     r1, [r4, #1]             ; 0238A68C 0110d4e5
	mov      r0, #0                   ; 0238A690 0000a0e3
	add      r1, r1, #1               ; 0238A694 011081e2
	strb     r1, [r4, #1]             ; 0238A698 0110c4e5
	strb     r0, [r4]                 ; 0238A69C 0000c4e5
.loc_0238A6A0:
	pop      {r4, lr}                 ; 0238A6A0 1040bde8
	bx       lr                       ; 0238A6A4 1eff2fe1
	.word    0x038094BC          ; 0238A6A8


Ipc_0238A6AC::
; Contains a loop
; arm at 0x0238A6AC, 0x80 bytes, class: ipc
; calls: Ipc_02386EC8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238A6AC f8402de9
	ldr      r1, [pc, #0x70]          ; 0238A6B0 70109fe5
	mov      r5, r0                   ; 0238A6B4 0050a0e1
	lsl      r0, r5, #0x18            ; 0238A6B8 050ca0e1
	add      r4, r1, r0, lsr #18      ; 0238A6BC 204981e0
	ldrb     r0, [r4, #1]             ; 0238A6C0 0100d4e5
	lsr      r1, r5, #8               ; 0238A6C4 2514a0e1
	and      r1, r1, #0xff            ; 0238A6C8 ff1001e2
	cmp      r1, r0                   ; 0238A6CC 000051e1
	bne      .loc_0238A720            ; 0238A6D0 1200001a
	ldrb     r0, [r4, #2]             ; 0238A6D4 0200d4e5
	mov      r7, #7                   ; 0238A6D8 0770a0e3
	cmp      r0, #0xff                ; 0238A6DC ff0050e3
	addlo    r0, r0, #1               ; 0238A6E0 01008032
	strblo   r0, [r4, #2]             ; 0238A6E4 0200c435
	mov      r6, #0                   ; 0238A6E8 0060a0e3
	b        .loc_0238A714            ; 0238A6EC 080000ea
.loc_0238A6F0:
	mov      r0, r7                   ; 0238A6F0 0700a0e1
	mov      r1, r5                   ; 0238A6F4 0510a0e1
	mov      r2, r6                   ; 0238A6F8 0620a0e1
	bl       Ipc_02386EC8             ; 0238A6FC f1f1ffeb
	cmp      r0, #0                   ; 0238A700 000050e3
	blt      .loc_0238A720            ; 0238A704 050000ba
	ldrb     r0, [r4, #2]             ; 0238A708 0200d4e5
	sub      r0, r0, #1               ; 0238A70C 010040e2
	strb     r0, [r4, #2]             ; 0238A710 0200c4e5
.loc_0238A714:
	ldrb     r0, [r4, #2]             ; 0238A714 0200d4e5
	cmp      r0, #0                   ; 0238A718 000050e3
	bne      .loc_0238A6F0            ; 0238A71C f3ffff1a
.loc_0238A720:
	pop      {r3, r4, r5, r6, r7, lr} ; 0238A720 f840bde8
	bx       lr                       ; 0238A724 1eff2fe1
	.word    0x038094BC          ; 0238A728


Arm7Sub_0238A72C::
; General logic (not yet identified)
; arm at 0x0238A72C, 0x44 bytes
; calls: Sub_02384EEC, Sub_02386E58
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238A72C 08402de9
	ldr      r0, [pc, #0x28]          ; 0238A730 28009fe5
	ldr      r1, [pc, #0x28]          ; 0238A734 28109fe5
	mov      r2, #8                   ; 0238A738 0820a0e3
	bl       Sub_02384EEC             ; 0238A73C eae9ffeb
	ldr      r1, [pc, #0x20]          ; 0238A740 20109fe5
	mov      r0, #7                   ; 0238A744 0700a0e3
	bl       Sub_02386E58             ; 0238A748 c2f1ffeb
	ldr      r0, [pc, #0x18]          ; 0238A74C 18009fe5
	mov      r1, #0                   ; 0238A750 0010a0e3
	str      r1, [r0]                 ; 0238A754 001080e5
	pop      {r3, lr}                 ; 0238A758 0840bde8
	bx       lr                       ; 0238A75C 1eff2fe1
	.word    0x038096BC          ; 0238A760
	.word    0x038096DC          ; 0238A764
	.word    0x03802AF8          ; 0238A768
	.word    0x03808538          ; 0238A76C

