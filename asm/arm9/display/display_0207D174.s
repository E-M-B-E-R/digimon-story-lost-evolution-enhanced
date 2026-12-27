; display/display_0207D174.s  0x0207D174-0x0207FF7C  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Sub_0207D174::
; Uses multiply instructions
; arm at 0x0207D174, 0xA4 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0207D174 f8432de9
	movs     r4, r3                   ; 0207D178 0340b0e1
	mov      r7, r0                   ; 0207D17C 0070a0e1
	mov      r6, r1                   ; 0207D180 0160a0e1
	cmpne    r4, #2                   ; 0207D184 02005413
	muleq    r0, r7, r6               ; 0207D188 97060000
	mov      r5, r2                   ; 0207D18C 0250a0e1
	lsleq    r8, r0, #1               ; 0207D190 8080a001
	beq      .loc_0207D1AC            ; 0207D194 0400000a
	cmp      r4, #1                   ; 0207D198 010054e3
	muleq    r8, r7, r6               ; 0207D19C 97060800
	beq      .loc_0207D1AC            ; 0207D1A0 0100000a
	mov      r0, #0                   ; 0207D1A4 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207D1A8 f883bde8
.loc_0207D1AC:
	ldr      r1, [sp, #0x20]          ; 0207D1AC 20109de5
	cmp      r1, #0                   ; 0207D1B0 000051e3
	bne      .loc_0207D1DC            ; 0207D1B4 0800001a
	ldr      r0, [pc, #0x54]          ; 0207D1B8 54009fe5
	add      r1, r8, #0xc             ; 0207D1BC 0c1088e2
	ldr      r0, [r0]                 ; 0207D1C0 000090e5
	mov      r2, #4                   ; 0207D1C4 0420a0e3
	bl       HeapAlloc                ; 0207D1C8 3fadfeeb
	movs     sb, r0                   ; 0207D1CC 0090b0e1
	beq      .loc_0207D1E8            ; 0207D1D0 0400000a
	bl       AllocCountInc            ; 0207D1D4 cff3ffeb
	b        .loc_0207D1E8            ; 0207D1D8 020000ea
.loc_0207D1DC:
	add      r0, r8, #0xc             ; 0207D1DC 0c0088e2
	blx      r1                       ; 0207D1E0 31ff2fe1
	mov      sb, r0                   ; 0207D1E4 0090a0e1
.loc_0207D1E8:
	strh     r7, [sb]                 ; 0207D1E8 b070c9e1
	strh     r6, [sb, #2]             ; 0207D1EC b260c9e1
	strh     r5, [sb, #4]             ; 0207D1F0 b450c9e1
	strh     r4, [sb, #6]             ; 0207D1F4 b640c9e1
	mov      r2, r8                   ; 0207D1F8 0820a0e1
	add      r0, sb, #0xc             ; 0207D1FC 0c0089e2
	mov      r1, #0                   ; 0207D200 0010a0e3
	str      r8, [sb, #8]             ; 0207D204 088089e5
	bl       MiCpuFill8               ; 0207D208 5e2bfeeb
	mov      r0, sb                   ; 0207D20C 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207D210 f883bde8
	.word    0x02173614          ; 0207D214


Sub_0207D218::
; General logic (not yet identified)
; arm at 0x0207D218, 0x14 bytes
; calls: Sub_0207D174
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0207D218 08402de9
	mov      ip, #0                   ; 0207D21C 00c0a0e3
	str      ip, [sp]                 ; 0207D220 00c08de5
	bl       Sub_0207D174             ; 0207D224 d2ffffeb
	pop      {r3, pc}                 ; 0207D228 0880bde8


Sub_0207D22C::
; General logic (not yet identified)
; arm at 0x0207D22C, 0x2C bytes
; calls: AllocCountDec, HeapFree
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 0207D22C 10402de9
	movs     r4, r0                   ; 0207D230 0040b0e1
	beq      .loc_0207D23C            ; 0207D234 0000000a
	bl       AllocCountDec            ; 0207D238 bcf3ffeb
.loc_0207D23C:
	ldr      r0, [pc, #0x10]          ; 0207D23C 10009fe5
	mov      r1, r4                   ; 0207D240 0410a0e1
	ldr      r0, [r0]                 ; 0207D244 000090e5
	bl       HeapFree                 ; 0207D248 2badfeeb
	mov      r0, #1                   ; 0207D24C 0100a0e3
	pop      {r4, pc}                 ; 0207D250 1080bde8
	.word    0x02173614          ; 0207D254


Sub_0207D258::
; General logic (not yet identified)
; arm at 0x0207D258, 0x208 bytes
; calls: RectClip, Sub_0207DC28, Sub_0207DD54
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0207D258 f8472de9
	sub      sp, sp, #0x2c            ; 0207D25C 2cd04de2
	mov      r8, r0                   ; 0207D260 0080a0e1
	mov      r7, r2                   ; 0207D264 0270a0e1
	ldrh     sb, [r8, #4]             ; 0207D268 b490d8e1
	ldrh     r0, [r7, #4]             ; 0207D26C b400d7e1
	mov      r6, r3                   ; 0207D270 0360a0e1
	mov      r4, #0                   ; 0207D274 0040a0e3
	cmp      sb, r0                   ; 0207D278 000059e1
	addne    sp, sp, #0x2c            ; 0207D27C 2cd08d12
	movne    r0, r4                   ; 0207D280 0400a011
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0207D284 f887bd18
	ldrh     r2, [r8, #6]             ; 0207D288 b620d8e1
	ldrh     r0, [r7, #6]             ; 0207D28C b600d7e1
	cmp      r2, r0                   ; 0207D290 000052e1
	addne    sp, sp, #0x2c            ; 0207D294 2cd08d12
	movne    r0, r4                   ; 0207D298 0400a011
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0207D29C f887bd18
	cmp      sb, #1                   ; 0207D2A0 010059e3
	bne      .loc_0207D2B4            ; 0207D2A4 0200001a
	ldrb     r0, [sp, #0x50]          ; 0207D2A8 5000dde5
	cmp      r0, #0                   ; 0207D2AC 000050e3
	strbne   r4, [sp, #0x50]          ; 0207D2B0 5040cd15
.loc_0207D2B4:
	cmp      r1, #0                   ; 0207D2B4 000051e3
	bne      .loc_0207D2E0            ; 0207D2B8 0800001a
	ldrh     r1, [r8]                 ; 0207D2BC b010d8e1
	ldrh     r0, [r8, #2]             ; 0207D2C0 b200d8e1
	strh     r4, [sp, #0x24]          ; 0207D2C4 b442cde1
	lsr      r1, r1, #3               ; 0207D2C8 a111a0e1
	lsr      r0, r0, #3               ; 0207D2CC a001a0e1
	strh     r4, [sp, #0x26]          ; 0207D2D0 b642cde1
	strh     r1, [sp, #0x28]          ; 0207D2D4 b812cde1
	strh     r0, [sp, #0x2a]          ; 0207D2D8 ba02cde1
	b        .loc_0207D35C            ; 0207D2DC 1e0000ea
.loc_0207D2E0:
	ldrh     r2, [r1]                 ; 0207D2E0 b020d1e1
	add      r0, sp, #0x1c            ; 0207D2E4 1c008de2
	ldrh     lr, [r1, #2]             ; 0207D2E8 b2e0d1e1
	ldrh     ip, [r1, #4]             ; 0207D2EC b4c0d1e1
	ldrh     r3, [r1, #6]             ; 0207D2F0 b630d1e1
	ldrh     sl, [r8]                 ; 0207D2F4 b0a0d8e1
	ldrh     sb, [r8, #2]             ; 0207D2F8 b290d8e1
	strh     r3, [sp, #0x2a]          ; 0207D2FC ba32cde1
	strh     r4, [r0]                 ; 0207D300 b040c0e1
	strh     r2, [sp, #0x24]          ; 0207D304 b422cde1
	strh     r4, [r0, #2]             ; 0207D308 b240c0e1
	strh     r4, [r0, #4]             ; 0207D30C b440c0e1
	lsr      r1, sl, #3               ; 0207D310 aa11a0e1
	strh     r1, [sp, #0x20]          ; 0207D314 b012cde1
	strh     r4, [r0, #6]             ; 0207D318 b640c0e1
	lsr      r0, sb, #3               ; 0207D31C a901a0e1
	strh     r0, [sp, #0x22]          ; 0207D320 b202cde1
	ldrh     r2, [sp, #0x1c]          ; 0207D324 bc21dde1
	ldrh     r1, [sp, #0x1e]          ; 0207D328 be11dde1
	strh     lr, [sp, #0x26]          ; 0207D32C b6e2cde1
	strh     ip, [sp, #0x28]          ; 0207D330 b8c2cde1
	sub      r3, sp, #8               ; 0207D334 08304de2
	strh     r2, [r3]                 ; 0207D338 b020c3e1
	strh     r1, [r3, #2]             ; 0207D33C b210c3e1
	ldrh     r0, [sp, #0x20]          ; 0207D340 b002dde1
	ldrh     r1, [sp, #0x22]          ; 0207D344 b212dde1
	strh     r0, [r3, #4]             ; 0207D348 b400c3e1
	strh     r1, [r3, #6]             ; 0207D34C b610c3e1
	add      r0, sp, #0x24            ; 0207D350 24008de2
	ldm      r3, {r1, r2}             ; 0207D354 060093e8
	bl       RectClip                 ; 0207D358 f8f1ffeb
.loc_0207D35C:
	cmp      r6, #0                   ; 0207D35C 000056e3
	moveq    sb, #0                   ; 0207D360 0090a003
	moveq    sl, sb                   ; 0207D364 09a0a001
	ldrh     r0, [r7, #2]             ; 0207D368 b200d7e1
	ldrshne  sb, [r6]                 ; 0207D36C f090d611
	ldrshne  sl, [r6, #2]             ; 0207D370 f2a0d611
	add      r6, sp, #0x14            ; 0207D374 14608de2
	ldrh     r1, [r7]                 ; 0207D378 b010d7e1
	ldrsh    r3, [sp, #0x28]          ; 0207D37C f832dde1
	ldrsh    r2, [sp, #0x2a]          ; 0207D380 fa22dde1
	strh     r4, [r6, #6]             ; 0207D384 b640c6e1
	strh     r4, [r6, #4]             ; 0207D388 b440c6e1
	strh     r2, [sp, #0x12]          ; 0207D38C b221cde1
	strh     r4, [r6]                 ; 0207D390 b040c6e1
	strh     r0, [sp, #0x1a]          ; 0207D394 ba01cde1
	strh     r4, [r6, #2]             ; 0207D398 b240c6e1
	strh     r1, [sp, #0x18]          ; 0207D39C b811cde1
	ldrh     r0, [sp, #0x14]          ; 0207D3A0 b401dde1
	ldrh     r1, [sp, #0x16]          ; 0207D3A4 b611dde1
	strh     sb, [sp, #0xc]           ; 0207D3A8 bc90cde1
	strh     sl, [sp, #0xe]           ; 0207D3AC bea0cde1
	strh     r3, [sp, #0x10]          ; 0207D3B0 b031cde1
	sub      r2, sp, #8               ; 0207D3B4 08204de2
	strh     r0, [r2]                 ; 0207D3B8 b000c2e1
	strh     r1, [r2, #2]             ; 0207D3BC b210c2e1
	ldrh     r0, [sp, #0x18]          ; 0207D3C0 b801dde1
	ldrh     r1, [sp, #0x1a]          ; 0207D3C4 ba11dde1
	strh     r0, [r2, #4]             ; 0207D3C8 b400c2e1
	strh     r1, [r2, #6]             ; 0207D3CC b610c2e1
	add      r0, sp, #0xc             ; 0207D3D0 0c008de2
	ldm      r2, {r1, r2}             ; 0207D3D4 060092e8
	bl       RectClip                 ; 0207D3D8 d8f1ffeb
	ldrsh    r2, [sp, #0x10]          ; 0207D3DC f021dde1
	ldrsh    r1, [sp, #0x12]          ; 0207D3E0 f211dde1
	ldrh     r0, [r8, #6]             ; 0207D3E4 b600d8e1
	strh     r2, [sp, #0x28]          ; 0207D3E8 b822cde1
	strh     r1, [sp, #0x2a]          ; 0207D3EC ba12cde1
	cmp      r0, #1                   ; 0207D3F0 010050e3
	ldrsh    r3, [sp, #0xc]           ; 0207D3F4 fc30dde1
	ldrsh    r2, [sp, #0xe]           ; 0207D3F8 fe20dde1
	bne      .loc_0207D420            ; 0207D3FC 0700001a
	ldrh     r4, [sp, #0x54]          ; 0207D400 b445dde1
	str      r2, [sp]                 ; 0207D404 00208de5
	add      r1, sp, #0x24            ; 0207D408 24108de2
	mov      r0, r8                   ; 0207D40C 0800a0e1
	mov      r2, r7                   ; 0207D410 0720a0e1
	str      r4, [sp, #4]             ; 0207D414 04408de5
	bl       Sub_0207DC28             ; 0207D418 020200eb
	b        .loc_0207D450            ; 0207D41C 0b0000ea
.loc_0207D420:
	cmp      r0, #0                   ; 0207D420 000050e3
	cmpne    r0, #2                   ; 0207D424 02005013
	bne      .loc_0207D454            ; 0207D428 0900001a
	ldrb     r0, [sp, #0x50]          ; 0207D42C 5000dde5
	ldrh     r4, [sp, #0x54]          ; 0207D430 b445dde1
	str      r2, [sp]                 ; 0207D434 00208de5
	str      r0, [sp, #4]             ; 0207D438 04008de5
	add      r1, sp, #0x24            ; 0207D43C 24108de2
	mov      r0, r8                   ; 0207D440 0800a0e1
	mov      r2, r7                   ; 0207D444 0720a0e1
	str      r4, [sp, #8]             ; 0207D448 08408de5
	bl       Sub_0207DD54             ; 0207D44C 400200eb
.loc_0207D450:
	mov      r5, r0                   ; 0207D450 0050a0e1
.loc_0207D454:
	mov      r0, r5                   ; 0207D454 0500a0e1
	add      sp, sp, #0x2c            ; 0207D458 2cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0207D45C f887bde8


Sub_0207D460::
; General logic (not yet identified)
; arm at 0x0207D460, 0x94 bytes
; calls: Thunk_0207CAD8, Sub_0207DF2C, Sub_0207E42C, Sub_0207E22C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207D460 f8402de9
	mov      r7, r0                   ; 0207D464 0070a0e1
	mov      r6, r1                   ; 0207D468 0160a0e1
	mov      r5, r2                   ; 0207D46C 0250a0e1
	mov      r4, r3                   ; 0207D470 0340a0e1
	bl       Thunk_0207CAD8           ; 0207D474 97fdffeb
	cmp      r0, #2                   ; 0207D478 020050e3
	bhi      .loc_0207D4A0            ; 0207D47C 0700008a
	ldr      ip, [sp, #0x18]          ; 0207D480 18c09de5
	mov      r0, r7                   ; 0207D484 0700a0e1
	mov      r1, r6                   ; 0207D488 0610a0e1
	mov      r2, r5                   ; 0207D48C 0520a0e1
	mov      r3, r4                   ; 0207D490 0430a0e1
	str      ip, [sp]                 ; 0207D494 00c08de5
	bl       Sub_0207DF2C             ; 0207D498 a30200eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0207D49C f880bde8
.loc_0207D4A0:
	cmp      r0, #4                   ; 0207D4A0 040050e3
	bne      .loc_0207D4C8            ; 0207D4A4 0700001a
	ldr      ip, [sp, #0x18]          ; 0207D4A8 18c09de5
	mov      r0, r7                   ; 0207D4AC 0700a0e1
	mov      r1, r6                   ; 0207D4B0 0610a0e1
	mov      r2, r5                   ; 0207D4B4 0520a0e1
	mov      r3, r4                   ; 0207D4B8 0430a0e1
	str      ip, [sp]                 ; 0207D4BC 00c08de5
	bl       Sub_0207E42C             ; 0207D4C0 d90300eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0207D4C4 f880bde8
.loc_0207D4C8:
	cmp      r0, #3                   ; 0207D4C8 030050e3
	movne    r0, #0                   ; 0207D4CC 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0207D4D0 f880bd18
	ldr      ip, [sp, #0x18]          ; 0207D4D4 18c09de5
	mov      r0, r7                   ; 0207D4D8 0700a0e1
	mov      r1, r6                   ; 0207D4DC 0610a0e1
	mov      r2, r5                   ; 0207D4E0 0520a0e1
	mov      r3, r4                   ; 0207D4E4 0430a0e1
	str      ip, [sp]                 ; 0207D4E8 00c08de5
	bl       Sub_0207E22C             ; 0207D4EC 4e0300eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0207D4F0 f880bde8


GfxDrawClipped::
; General logic (not yet identified)
; arm at 0x0207D4F4, 0x158 bytes
; calls: Thunk_0207CAD8, Thunk_0207CB44, Sub_0207CB50, Sub_0207CB64, RectClip, GfxSub_0207E90C, GfxSub_0207EAB4, GfxSub_0207E6C8
; called from 63 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207D4F4 f8412de9
	sub      sp, sp, #0x1c            ; 0207D4F8 1cd04de2
	mov      r6, r0                   ; 0207D4FC 0060a0e1
	mov      r5, r1                   ; 0207D500 0150a0e1
	mov      r8, r2                   ; 0207D504 0280a0e1
	mov      r7, r3                   ; 0207D508 0370a0e1
	bl       Thunk_0207CAD8           ; 0207D50C 71fdffeb
	mov      r4, r0                   ; 0207D510 0040a0e1
	mov      r0, r6                   ; 0207D514 0600a0e1
	mov      r1, r5                   ; 0207D518 0510a0e1
	bl       Thunk_0207CB44           ; 0207D51C 88fdffeb
	mov      r1, #0                   ; 0207D520 0010a0e3
	ldrsh    r3, [sp, #0x38]          ; 0207D524 f833dde1
	ldrsh    r2, [sp, #0x3c]          ; 0207D528 fc23dde1
	strh     r7, [sp, #0x16]          ; 0207D52C b671cde1
	mov      r7, r0                   ; 0207D530 0070a0e1
	strh     r8, [sp, #0x14]          ; 0207D534 b481cde1
	strh     r3, [sp, #0x18]          ; 0207D538 b831cde1
	strh     r2, [sp, #0x1a]          ; 0207D53C ba21cde1
	strh     r1, [sp, #0xc]           ; 0207D540 bc10cde1
	strh     r1, [sp, #0xe]           ; 0207D544 be10cde1
	bl       Sub_0207CB50             ; 0207D548 80fdffeb
	strh     r0, [sp, #0x10]          ; 0207D54C b001cde1
	mov      r0, r7                   ; 0207D550 0700a0e1
	bl       Sub_0207CB64             ; 0207D554 82fdffeb
	strh     r0, [sp, #0x12]          ; 0207D558 b201cde1
	ldrh     r3, [sp, #0xc]           ; 0207D55C bc30dde1
	sub      ip, sp, #8               ; 0207D560 08c04de2
	ldrh     r2, [sp, #0xe]           ; 0207D564 be20dde1
	strh     r3, [ip]                 ; 0207D568 b030cce1
	ldrh     r1, [sp, #0x10]          ; 0207D56C b011dde1
	strh     r2, [ip, #2]             ; 0207D570 b220cce1
	add      r0, sp, #0x14            ; 0207D574 14008de2
	strh     r1, [ip, #4]             ; 0207D578 b410cce1
	ldrh     r1, [sp, #0x12]          ; 0207D57C b211dde1
	strh     r1, [ip, #6]             ; 0207D580 b610cce1
	ldm      ip, {r1, r2}             ; 0207D584 06009ce8
	bl       RectClip                 ; 0207D588 6cf1ffeb
	cmp      r4, #3                   ; 0207D58C 030054e3
	bne      .loc_0207D5CC            ; 0207D590 0d00001a
	ldrsh    r2, [sp, #0x18]          ; 0207D594 f821dde1
	ldrh     r1, [sp, #0x40]          ; 0207D598 b014dde1
	mov      r0, r6                   ; 0207D59C 0600a0e1
	str      r2, [sp]                 ; 0207D5A0 00208de5
	ldrsh    r3, [sp, #0x1a]          ; 0207D5A4 fa31dde1
	and      r2, r1, #0xff            ; 0207D5A8 ff2001e2
	mov      r1, r5                   ; 0207D5AC 0510a0e1
	str      r3, [sp, #4]             ; 0207D5B0 04308de5
	str      r2, [sp, #8]             ; 0207D5B4 08208de5
	ldrsh    r2, [sp, #0x14]          ; 0207D5B8 f421dde1
	ldrsh    r3, [sp, #0x16]          ; 0207D5BC f631dde1
	bl       GfxSub_0207E90C          ; 0207D5C0 d10400eb
	add      sp, sp, #0x1c            ; 0207D5C4 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207D5C8 f881bde8
.loc_0207D5CC:
	cmp      r4, #4                   ; 0207D5CC 040054e3
	bne      .loc_0207D608            ; 0207D5D0 0c00001a
	ldrsh    r1, [sp, #0x18]          ; 0207D5D4 f811dde1
	ldrh     r2, [sp, #0x40]          ; 0207D5D8 b024dde1
	mov      r0, r6                   ; 0207D5DC 0600a0e1
	str      r1, [sp]                 ; 0207D5E0 00108de5
	ldrsh    r3, [sp, #0x1a]          ; 0207D5E4 fa31dde1
	mov      r1, r5                   ; 0207D5E8 0510a0e1
	str      r3, [sp, #4]             ; 0207D5EC 04308de5
	str      r2, [sp, #8]             ; 0207D5F0 08208de5
	ldrsh    r2, [sp, #0x14]          ; 0207D5F4 f421dde1
	ldrsh    r3, [sp, #0x16]          ; 0207D5F8 f631dde1
	bl       GfxSub_0207EAB4          ; 0207D5FC 2c0500eb
	add      sp, sp, #0x1c            ; 0207D600 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207D604 f881bde8
.loc_0207D608:
	cmp      r4, #2                   ; 0207D608 020054e3
	addhi    sp, sp, #0x1c            ; 0207D60C 1cd08d82
	movhi    r0, #1                   ; 0207D610 0100a083
	pophi    {r3, r4, r5, r6, r7, r8, pc} ; 0207D614 f881bd88
	ldrsh    r1, [sp, #0x18]          ; 0207D618 f811dde1
	ldrh     r2, [sp, #0x40]          ; 0207D61C b024dde1
	mov      r0, r6                   ; 0207D620 0600a0e1
	str      r1, [sp]                 ; 0207D624 00108de5
	ldrsh    r3, [sp, #0x1a]          ; 0207D628 fa31dde1
	mov      r1, r5                   ; 0207D62C 0510a0e1
	str      r3, [sp, #4]             ; 0207D630 04308de5
	str      r2, [sp, #8]             ; 0207D634 08208de5
	ldrsh    r2, [sp, #0x14]          ; 0207D638 f421dde1
	ldrsh    r3, [sp, #0x16]          ; 0207D63C f631dde1
	bl       GfxSub_0207E6C8          ; 0207D640 200400eb
	add      sp, sp, #0x1c            ; 0207D644 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207D648 f881bde8


Sub_0207D64C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0207D64C, 0x98 bytes
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207D64C 70402de9
	ldr      r4, [sp, #0x10]          ; 0207D650 10409de5
	cmp      r4, #0                   ; 0207D654 000054e3
	bne      .loc_0207D6C4            ; 0207D658 1900001a
	lsr      lr, r0, #0x1f            ; 0207D65C a0efa0e1
	lsr      r6, r1, #0x1f            ; 0207D660 a16fa0e1
	lsr      ip, r0, #5               ; 0207D664 a0c2a0e1
	rsb      r4, lr, r0, lsl #27      ; 0207D668 804d6ee0
	rsb      r5, r6, r1, lsl #27      ; 0207D66C 815d66e0
	lsr      r0, r1, #5               ; 0207D670 a102a0e1
	cmp      ip, r2, lsr #5           ; 0207D674 a2025ce1
	add      r1, lr, r4, ror #27      ; 0207D678 e41d8ee0
	lsreq    r4, r2, #0x1f            ; 0207D67C a24fa001
	rsbeq    lr, r4, r2, lsl #27      ; 0207D680 82ed6400
	addeq    r4, r4, lr, ror #27      ; 0207D684 ee4d8400
	movne    r4, #0x20                ; 0207D688 2040a013
	cmp      r0, r3, lsr #5           ; 0207D68C a30250e1
	lsreq    lr, r3, #0x1f            ; 0207D690 a3efa001
	rsbeq    r3, lr, r3, lsl #27      ; 0207D694 833d6e00
	addeq    r3, lr, r3, ror #27      ; 0207D698 e33d8e00
	movne    r3, #0x20                ; 0207D69C 2030a013
	lsl      r3, r3, #5               ; 0207D6A0 8332a0e1
	mul      r3, ip, r3               ; 0207D6A4 9c0303e0
	lsl      r2, r2, #5               ; 0207D6A8 8222a0e1
	mla      r2, r0, r2, r3           ; 0207D6AC 903222e0
	add      r5, r6, r5, ror #27      ; 0207D6B0 e55d86e0
	mla      r0, r4, r5, r2           ; 0207D6B4 942520e0
	add      r0, r1, r0               ; 0207D6B8 000081e0
	lsl      r0, r0, #1               ; 0207D6BC 8000a0e1
	pop      {r4, r5, r6, pc}         ; 0207D6C0 7080bde8
.loc_0207D6C4:
	cmp      r4, #1                   ; 0207D6C4 010054e3
	mlaeq    r0, r1, r2, r0           ; 0207D6C8 91022000
	popeq    {r4, r5, r6, pc}         ; 0207D6CC 7080bd08
	cmp      r4, #2                   ; 0207D6D0 020054e3
	mlaeq    r0, r1, r2, r0           ; 0207D6D4 91022000
	lsleq    r0, r0, #1               ; 0207D6D8 8000a001
	movne    r0, #0                   ; 0207D6DC 0000a013
	pop      {r4, r5, r6, pc}         ; 0207D6E0 7080bde8


Sub_0207D6E4::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0207D6E4, 0x12C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0207D6E4 f0472de9
	ldrh     r4, [r0, #6]             ; 0207D6E8 b640d0e1
	mov      r8, #0                   ; 0207D6EC 0080a0e3
	cmp      r4, #1                   ; 0207D6F0 010054e3
	bne      .loc_0207D740            ; 0207D6F4 1100001a
	add      r5, r0, #0xc             ; 0207D6F8 0c5080e2
	cmp      r2, #0                   ; 0207D6FC 000052e3
	movlt    r0, #1                   ; 0207D700 0100a0b3
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0207D704 f087bdb8
	ldr      r1, [r0, #8]             ; 0207D708 081090e5
	mov      r4, r8                   ; 0207D70C 0840a0e1
	cmp      r1, #0                   ; 0207D710 000051e3
	bls      .loc_0207D804            ; 0207D714 3a00009a
.loc_0207D718:
	ldrb     r1, [r5, r4]             ; 0207D718 0410d5e7
	add      r1, r1, r2               ; 0207D71C 021081e0
	add      r1, r8, r1               ; 0207D720 011088e0
	strb     r1, [r5, r4]             ; 0207D724 0410c5e7
	ldr      r1, [r0, #8]             ; 0207D728 081090e5
	add      r4, r4, #1               ; 0207D72C 014084e2
	cmp      r4, r1                   ; 0207D730 010054e1
	add      r8, r8, r3               ; 0207D734 038088e0
	blo      .loc_0207D718            ; 0207D738 f6ffff3a
	b        .loc_0207D804            ; 0207D73C 300000ea
.loc_0207D740:
	cmp      r4, #0                   ; 0207D740 000054e3
	beq      .loc_0207D750            ; 0207D744 0100000a
	cmp      r4, #2                   ; 0207D748 020054e3
	bne      .loc_0207D7FC            ; 0207D74C 2a00001a
.loc_0207D750:
	ldr      r4, [r0, #8]             ; 0207D750 084090e5
	add      sb, r0, #0xc             ; 0207D754 0c9080e2
	lsrs     r4, r4, #1               ; 0207D758 a440b0e1
	mov      ip, #0                   ; 0207D75C 00c0a0e3
	beq      .loc_0207D804            ; 0207D760 2700000a
	lsr      r5, r1, #0x1f            ; 0207D764 a15fa0e1
	rsb      r4, r5, r1, lsl #28      ; 0207D768 014e65e0
	add      r4, r5, r4, ror #28      ; 0207D76C 644e85e0
	ldr      lr, [pc, #0x94]          ; 0207D770 94e09fe5
	and      r4, r4, #0xff            ; 0207D774 ff4004e2
.loc_0207D778:
	lsl      r5, ip, #1               ; 0207D778 8c50a0e1
	ldrh     r5, [sb, r5]             ; 0207D77C b55099e1
	cmp      r2, #0                   ; 0207D780 000052e3
	and      sl, r5, lr               ; 0207D784 0ea005e0
	lsl      sl, sl, #0x10            ; 0207D788 0aa8a0e1
	lsr      sl, sl, #0x10            ; 0207D78C 2aa8a0e1
	addge    sl, sl, r2               ; 0207D790 02a08aa0
	addge    sl, r8, sl               ; 0207D794 0aa088a0
	and      r6, r5, #0x400           ; 0207D798 016b05e2
	and      r7, r5, #0x800           ; 0207D79C 027b05e2
	andge    sl, sl, lr               ; 0207D7A0 0ea00aa0
	and      r5, r5, #0xf000          ; 0207D7A4 0f5a05e2
	asr      r6, r6, #0xa             ; 0207D7A8 4665a0e1
	lslge    sl, sl, #0x10            ; 0207D7AC 0aa8a0a1
	asr      r7, r7, #0xb             ; 0207D7B0 c775a0e1
	asr      r5, r5, #0xc             ; 0207D7B4 4556a0e1
	lsrge    sl, sl, #0x10            ; 0207D7B8 2aa8a0a1
	and      r6, r6, #0xff            ; 0207D7BC ff6006e2
	and      r7, r7, #0xff            ; 0207D7C0 ff7007e2
	orr      r6, sl, r6, lsl #10      ; 0207D7C4 06658ae1
	orr      r7, r6, r7, lsl #11      ; 0207D7C8 877586e1
	lsl      r6, ip, #1               ; 0207D7CC 8c60a0e1
	and      r5, r5, #0xff            ; 0207D7D0 ff5005e2
	cmp      r1, #0                   ; 0207D7D4 000051e3
	movge    r5, r4                   ; 0207D7D8 0450a0a1
	orr      r5, r7, r5, lsl #12      ; 0207D7DC 055687e1
	strh     r5, [sb, r6]             ; 0207D7E0 b65089e1
	ldr      r5, [r0, #8]             ; 0207D7E4 085090e5
	add      ip, ip, #1               ; 0207D7E8 01c08ce2
	cmp      ip, r5, lsr #1           ; 0207D7EC a5005ce1
	add      r8, r8, r3               ; 0207D7F0 038088e0
	blo      .loc_0207D778            ; 0207D7F4 dfffff3a
	b        .loc_0207D804            ; 0207D7F8 010000ea
.loc_0207D7FC:
	mov      r0, r8                   ; 0207D7FC 0800a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0207D800 f087bde8
.loc_0207D804:
	mov      r0, #1                   ; 0207D804 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0207D808 f087bde8
	.word    0x000003FF          ; 0207D80C


Sub_0207D810::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207D810, 0x1E0 bytes
; calls: Thunk_0207CAD8, Thunk_0207CB44, Sub_0207CB50, Sub_0207CB64, Sub_0207D64C, Sub_0207B604
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207D810 f04f2de9
	sub      sp, sp, #0x24            ; 0207D814 24d04de2
	str      r2, [sp, #4]             ; 0207D818 04208de5
	ldr      r2, [sp, #0x50]          ; 0207D81C 50209de5
	ldr      r8, [sp, #0x4c]          ; 0207D820 4c809de5
	mov      sl, r0                   ; 0207D824 00a0a0e1
	mov      fp, r1                   ; 0207D828 01b0a0e1
	mov      sb, r3                   ; 0207D82C 0390a0e1
	str      r2, [sp, #0x50]          ; 0207D830 50208de5
	bl       Thunk_0207CAD8           ; 0207D834 a7fcffeb
	cmp      r0, #0                   ; 0207D838 000050e3
	addne    sp, sp, #0x24            ; 0207D83C 24d08d12
	movne    r0, #0                   ; 0207D840 0000a013
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207D844 f08fbd18
	mov      r0, sl                   ; 0207D848 0a00a0e1
	mov      r1, fp                   ; 0207D84C 0b10a0e1
	bl       Thunk_0207CB44           ; 0207D850 bbfcffeb
	mov      r4, r0                   ; 0207D854 0040a0e1
	cmn      r4, #1                   ; 0207D858 010074e3
	addeq    sp, sp, #0x24            ; 0207D85C 24d08d02
	moveq    r0, #0                   ; 0207D860 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207D864 f08fbd08
	bl       Sub_0207CB50             ; 0207D868 b8fcffeb
	mov      r6, r0                   ; 0207D86C 0060a0e1
	mov      r0, r4                   ; 0207D870 0400a0e1
	bl       Sub_0207CB64             ; 0207D874 bafcffeb
	mov      r7, r0                   ; 0207D878 0070a0e1
	cmp      r8, #0                   ; 0207D87C 000058e3
	ldr      r0, [sp, #0x50]          ; 0207D880 50009de5
	movlt    r8, #0                   ; 0207D884 0080a0b3
	cmp      r0, #0                   ; 0207D888 000050e3
	movlt    r0, #0                   ; 0207D88C 0000a0b3
	strlt    r0, [sp, #0x50]          ; 0207D890 50008db5
	cmp      r8, r6                   ; 0207D894 060058e1
	ldr      r0, [sp, #0x50]          ; 0207D898 50009de5
	movgt    r8, r6                   ; 0207D89C 0680a0c1
	cmp      r0, r7                   ; 0207D8A0 070050e1
	ldr      r0, [sp, #4]             ; 0207D8A4 04009de5
	movgt    r8, r7                   ; 0207D8A8 0780a0c1
	cmp      r0, #0x20                ; 0207D8AC 200050e3
	bge      .loc_0207D8D0            ; 0207D8B0 060000aa
	add      r0, r0, r8               ; 0207D8B4 080080e0
	cmp      r0, #0x20                ; 0207D8B8 200050e3
	ldrgt    r0, [sp, #4]             ; 0207D8BC 04009dc5
	rsbgt    r0, r0, #0x20            ; 0207D8C0 200060c2
	subgt    r1, r8, r0               ; 0207D8C4 001048c0
	strgt    r1, [sp, #0x18]          ; 0207D8C8 18108dc5
	bgt      .loc_0207D8DC            ; 0207D8CC 020000ca
.loc_0207D8D0:
	mov      r1, #0                   ; 0207D8D0 0010a0e3
	mov      r0, r8                   ; 0207D8D4 0800a0e1
	str      r1, [sp, #0x18]          ; 0207D8D8 18108de5
.loc_0207D8DC:
	ldr      r1, [sp, #0x50]          ; 0207D8DC 50109de5
	ldr      r5, [sp, #0x48]          ; 0207D8E0 48509de5
	cmp      r1, #0                   ; 0207D8E4 000051e3
	mov      r4, #0                   ; 0207D8E8 0040a0e3
	ble      .loc_0207D9E4            ; 0207D8EC 3c0000da
	lsl      r1, r0, #1               ; 0207D8F0 8010a0e1
	str      r1, [sp, #0x14]          ; 0207D8F4 14108de5
	ldr      r1, [sp, #4]             ; 0207D8F8 04109de5
	add      r0, r1, r0               ; 0207D8FC 000081e0
	str      r0, [sp, #0x10]          ; 0207D900 10008de5
	ldr      r0, [sp, #0x18]          ; 0207D904 18009de5
	lsl      r0, r0, #1               ; 0207D908 8000a0e1
	str      r0, [sp, #0xc]           ; 0207D90C 0c008de5
	mov      r0, r1                   ; 0207D910 0100a0e1
	lsl      r0, r0, #0x10            ; 0207D914 0008a0e1
	lsr      r0, r0, #0x10            ; 0207D918 2008a0e1
	str      r0, [sp, #0x1c]          ; 0207D91C 1c008de5
	ldr      r0, [sp, #0x10]          ; 0207D920 10009de5
	lsl      r0, r0, #0x10            ; 0207D924 0008a0e1
	lsr      r0, r0, #0x10            ; 0207D928 2008a0e1
	str      r0, [sp, #0x20]          ; 0207D92C 20008de5
.loc_0207D930:
	mov      r0, #0                   ; 0207D930 0000a0e3
	add      r1, sb, r4               ; 0207D934 041089e0
	str      r0, [sp]                 ; 0207D938 00008de5
	lsl      r1, r1, #0x10            ; 0207D93C 0118a0e1
	ldr      r0, [sp, #0x1c]          ; 0207D940 1c009de5
	lsr      r1, r1, #0x10            ; 0207D944 2118a0e1
	mov      r2, r6                   ; 0207D948 0620a0e1
	mov      r3, r7                   ; 0207D94C 0730a0e1
	bl       Sub_0207D64C             ; 0207D950 3dffffeb
	mul      r3, r8, r4               ; 0207D954 980403e0
	ldr      r1, [sp, #0x14]          ; 0207D958 14109de5
	mov      r2, r0                   ; 0207D95C 0020a0e1
	str      r1, [sp]                 ; 0207D960 00108de5
	mov      r0, sl                   ; 0207D964 0a00a0e1
	mov      r1, fp                   ; 0207D968 0b10a0e1
	add      r3, r5, r3, lsl #1       ; 0207D96C 833085e0
	bl       Sub_0207B604             ; 0207D970 23f7ffeb
	ldr      r0, [sp, #0x18]          ; 0207D974 18009de5
	cmp      r0, #0                   ; 0207D978 000050e3
	beq      .loc_0207D9D4            ; 0207D97C 1400000a
	mov      r0, #0                   ; 0207D980 0000a0e3
	str      r0, [sp]                 ; 0207D984 00008de5
	add      r0, sb, r4               ; 0207D988 040089e0
	str      r0, [sp, #8]             ; 0207D98C 08008de5
	ldr      r1, [sp, #8]             ; 0207D990 08109de5
	ldr      r0, [sp, #0x20]          ; 0207D994 20009de5
	lsl      r1, r1, #0x10            ; 0207D998 0118a0e1
	lsr      r1, r1, #0x10            ; 0207D99C 2118a0e1
	mov      r2, r6                   ; 0207D9A0 0620a0e1
	mov      r3, r7                   ; 0207D9A4 0730a0e1
	bl       Sub_0207D64C             ; 0207D9A8 27ffffeb
	ldr      r2, [sp, #8]             ; 0207D9AC 08209de5
	ldr      r1, [sp, #0x10]          ; 0207D9B0 10109de5
	mla      r1, r8, r2, r1           ; 0207D9B4 981221e0
	add      r3, r5, r1, lsl #1       ; 0207D9B8 813085e0
	ldr      r1, [sp, #0xc]           ; 0207D9BC 0c109de5
	mov      r2, r0                   ; 0207D9C0 0020a0e1
	str      r1, [sp]                 ; 0207D9C4 00108de5
	mov      r0, sl                   ; 0207D9C8 0a00a0e1
	mov      r1, fp                   ; 0207D9CC 0b10a0e1
	bl       Sub_0207B604             ; 0207D9D0 0bf7ffeb
.loc_0207D9D4:
	ldr      r0, [sp, #0x50]          ; 0207D9D4 50009de5
	add      r4, r4, #1               ; 0207D9D8 014084e2
	cmp      r4, r0                   ; 0207D9DC 000054e1
	blt      .loc_0207D930            ; 0207D9E0 d2ffffba
.loc_0207D9E4:
	mov      r0, #1                   ; 0207D9E4 0100a0e3
	add      sp, sp, #0x24            ; 0207D9E8 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207D9EC f08fbde8


Sub_0207D9F0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207D9F0, 0xCC bytes
; calls: Memcpy_02007EA8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207D9F0 f84f2de9
	mov      sl, r0                   ; 0207D9F4 00a0a0e1
	ldrh     r0, [sl, #6]             ; 0207D9F8 b600dae1
	ldr      r7, [sp, #0x28]          ; 0207D9FC 28709de5
	ldr      r6, [sp, #0x2c]          ; 0207DA00 2c609de5
	cmp      r0, #0                   ; 0207DA04 000050e3
	mov      sb, r1                   ; 0207DA08 0190a0e1
	mov      r8, r2                   ; 0207DA0C 0280a0e1
	mov      fp, r3                   ; 0207DA10 03b0a0e1
	movne    r0, #0                   ; 0207DA14 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207DA18 f88fbd18
	ldrh     r0, [sl, #4]             ; 0207DA1C b400dae1
	cmp      r0, #0                   ; 0207DA20 000050e3
	movne    r0, #0                   ; 0207DA24 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207DA28 f88fbd18
	ldrh     r2, [sl]                 ; 0207DA2C b020dae1
	ldrh     r3, [sl, #2]             ; 0207DA30 b230dae1
	cmp      r7, #0                   ; 0207DA34 000057e3
	movlt    r7, #0                   ; 0207DA38 0070a0b3
	cmp      r6, #0                   ; 0207DA3C 000056e3
	movlt    r6, #0                   ; 0207DA40 0060a0b3
	cmp      r7, r2                   ; 0207DA44 020057e1
	movgt    r7, r2                   ; 0207DA48 0270a0c1
	cmp      r6, r3                   ; 0207DA4C 030056e1
	movgt    r7, r3                   ; 0207DA50 0370a0c1
	add      r0, sb, r7               ; 0207DA54 070089e0
	cmp      r0, r2                   ; 0207DA58 020050e1
	mov      r1, r7                   ; 0207DA5C 0710a0e1
	add      r0, r8, r6               ; 0207DA60 060088e0
	subgt    r1, r2, sb               ; 0207DA64 091042c0
	cmp      r0, r3                   ; 0207DA68 030050e1
	subgt    r6, r3, r8               ; 0207DA6C 086043c0
	cmp      r6, #0                   ; 0207DA70 000056e3
	add      r5, sl, #0xc             ; 0207DA74 0c508ae2
	mov      r4, #0                   ; 0207DA78 0040a0e3
	ble      .loc_0207DAB4            ; 0207DA7C 0c0000da
	lsl      r0, r1, #1               ; 0207DA80 8100a0e1
	str      r0, [sp]                 ; 0207DA84 00008de5
.loc_0207DA88:
	ldrh     r1, [sl]                 ; 0207DA88 b010dae1
	add      r0, r8, r4               ; 0207DA8C 040088e0
	mul      ip, r7, r4               ; 0207DA90 97040ce0
	mla      r3, r1, r0, sb           ; 0207DA94 919023e0
	ldr      r2, [sp]                 ; 0207DA98 00209de5
	add      r0, fp, ip, lsl #1       ; 0207DA9C 8c008be0
	add      r1, r5, r3, lsl #1       ; 0207DAA0 831085e0
	bl       Memcpy_02007EA8          ; 0207DAA4 ff28feeb
	add      r4, r4, #1               ; 0207DAA8 014084e2
	cmp      r4, r6                   ; 0207DAAC 060054e1
	blt      .loc_0207DA88            ; 0207DAB0 f4ffffba
.loc_0207DAB4:
	mov      r0, #1                   ; 0207DAB4 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207DAB8 f88fbde8


Sub_0207DABC::
; Leaf function (calls nothing)
; arm at 0x0207DABC, 0x16C bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207DABC 38402de9
	cmp      r0, #0                   ; 0207DAC0 000050e3
	cmpne    r1, #0                   ; 0207DAC4 00005113
	cmpne    r2, #0                   ; 0207DAC8 00005213
	cmpne    r3, #0                   ; 0207DACC 00005313
	mov      ip, #0                   ; 0207DAD0 00c0a0e3
	moveq    r0, #0                   ; 0207DAD4 0000a003
	popeq    {r3, r4, r5, pc}         ; 0207DAD8 3880bd08
	ldr      r5, [r1]                 ; 0207DADC 005091e5
	cmp      r5, #0                   ; 0207DAE0 000055e3
	bge      .loc_0207DB08            ; 0207DAE4 070000aa
	ldr      r4, [r0]                 ; 0207DAE8 004090e5
	rsb      r5, r5, #0               ; 0207DAEC 005065e2
	add      r4, r4, r5               ; 0207DAF0 054084e0
	str      r4, [r0]                 ; 0207DAF4 004080e5
	ldr      r4, [r2]                 ; 0207DAF8 004092e5
	sub      r4, r4, r5               ; 0207DAFC 054044e0
	str      r4, [r2]                 ; 0207DB00 004082e5
	str      ip, [r1]                 ; 0207DB04 00c081e5
.loc_0207DB08:
	ldr      r5, [r1, #4]             ; 0207DB08 045091e5
	cmp      r5, #0                   ; 0207DB0C 000055e3
	bge      .loc_0207DB34            ; 0207DB10 070000aa
	ldr      r4, [r0, #4]             ; 0207DB14 044090e5
	rsb      r5, r5, #0               ; 0207DB18 005065e2
	add      r4, r4, r5               ; 0207DB1C 054084e0
	str      r4, [r0, #4]             ; 0207DB20 044080e5
	ldr      r4, [r3]                 ; 0207DB24 004093e5
	sub      r4, r4, r5               ; 0207DB28 054044e0
	str      r4, [r3]                 ; 0207DB2C 004083e5
	str      ip, [r1, #4]             ; 0207DB30 04c081e5
.loc_0207DB34:
	ldr      lr, [r1]                 ; 0207DB34 00e091e5
	ldr      r5, [r2]                 ; 0207DB38 005092e5
	ldrh     r4, [sp, #0x18]          ; 0207DB3C b841dde1
	add      lr, lr, r5               ; 0207DB40 05e08ee0
	cmp      lr, r4                   ; 0207DB44 04005ee1
	subgt    r4, lr, r4               ; 0207DB48 04404ec0
	subgt    r4, r5, r4               ; 0207DB4C 044045c0
	strgt    r4, [r2]                 ; 0207DB50 004082c5
	ldr      r5, [r1, #4]             ; 0207DB54 045091e5
	ldr      lr, [r3]                 ; 0207DB58 00e093e5
	ldrh     r4, [sp, #0x1c]          ; 0207DB5C bc41dde1
	add      r5, r5, lr               ; 0207DB60 0e5085e0
	cmp      r5, r4                   ; 0207DB64 040055e1
	subgt    r4, r5, r4               ; 0207DB68 044045c0
	subgt    r4, lr, r4               ; 0207DB6C 04404ec0
	strgt    r4, [r3]                 ; 0207DB70 004083c5
	ldr      lr, [r0]                 ; 0207DB74 00e090e5
	cmp      lr, #0                   ; 0207DB78 00005ee3
	bge      .loc_0207DBA0            ; 0207DB7C 070000aa
	ldr      r4, [r1]                 ; 0207DB80 004091e5
	rsb      lr, lr, #0               ; 0207DB84 00e06ee2
	add      r4, r4, lr               ; 0207DB88 0e4084e0
	str      r4, [r1]                 ; 0207DB8C 004081e5
	ldr      r4, [r2]                 ; 0207DB90 004092e5
	sub      r4, r4, lr               ; 0207DB94 0e4044e0
	str      r4, [r2]                 ; 0207DB98 004082e5
	str      ip, [r0]                 ; 0207DB9C 00c080e5
.loc_0207DBA0:
	ldr      r4, [r0, #4]             ; 0207DBA0 044090e5
	cmp      r4, #0                   ; 0207DBA4 000054e3
	bge      .loc_0207DBCC            ; 0207DBA8 070000aa
	ldr      lr, [r1, #4]             ; 0207DBAC 04e091e5
	rsb      r4, r4, #0               ; 0207DBB0 004064e2
	add      lr, lr, r4               ; 0207DBB4 04e08ee0
	str      lr, [r1, #4]             ; 0207DBB8 04e081e5
	ldr      r1, [r3]                 ; 0207DBBC 001093e5
	sub      r1, r1, r4               ; 0207DBC0 041041e0
	str      r1, [r3]                 ; 0207DBC4 001083e5
	str      ip, [r0, #4]             ; 0207DBC8 04c080e5
.loc_0207DBCC:
	ldr      lr, [r0]                 ; 0207DBCC 00e090e5
	ldr      ip, [r2]                 ; 0207DBD0 00c092e5
	ldrh     r1, [sp, #0x10]          ; 0207DBD4 b011dde1
	add      lr, lr, ip               ; 0207DBD8 0ce08ee0
	cmp      lr, r1                   ; 0207DBDC 01005ee1
	subgt    r1, lr, r1               ; 0207DBE0 01104ec0
	subgt    r1, ip, r1               ; 0207DBE4 01104cc0
	strgt    r1, [r2]                 ; 0207DBE8 001082c5
	ldr      ip, [r0, #4]             ; 0207DBEC 04c090e5
	ldr      r1, [r3]                 ; 0207DBF0 001093e5
	ldrh     r0, [sp, #0x14]          ; 0207DBF4 b401dde1
	add      ip, ip, r1               ; 0207DBF8 01c08ce0
	cmp      ip, r0                   ; 0207DBFC 00005ce1
	subgt    r0, ip, r0               ; 0207DC00 00004cc0
	subgt    r0, r1, r0               ; 0207DC04 000041c0
	strgt    r0, [r3]                 ; 0207DC08 000083c5
	ldr      r0, [r2]                 ; 0207DC0C 000092e5
	cmp      r0, #0                   ; 0207DC10 000050e3
	ldrgt    r0, [r3]                 ; 0207DC14 000093c5
	cmpgt    r0, #0                   ; 0207DC18 000050c3
	movgt    r0, #1                   ; 0207DC1C 0100a0c3
	movle    r0, #0                   ; 0207DC20 0000a0d3
	pop      {r3, r4, r5, pc}         ; 0207DC24 3880bde8


Sub_0207DC28::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207DC28, 0x12C bytes
; calls: Sub_0207D64C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207DC28 f84f2de9
	sub      sp, sp, #0x20            ; 0207DC2C 20d04de2
	mov      sl, r0                   ; 0207DC30 00a0a0e1
	mov      sb, r1                   ; 0207DC34 0190a0e1
	ldrh     r1, [sl]                 ; 0207DC38 b010dae1
	ldrsh    r0, [sb, #2]             ; 0207DC3C f200d9e1
	ldrsh    r5, [sb, #6]             ; 0207DC40 f650d9e1
	ldrh     r4, [sl, #2]             ; 0207DC44 b240dae1
	lsl      r1, r1, #0xd             ; 0207DC48 8116a0e1
	add      r5, r0, r5               ; 0207DC4C 055080e0
	str      r0, [sp, #0x14]          ; 0207DC50 14008de5
	cmp      r0, r5                   ; 0207DC54 050050e1
	lsr      r0, r1, #0x10            ; 0207DC58 2108a0e1
	lsl      r4, r4, #0xd             ; 0207DC5C 8446a0e1
	str      r0, [sp, #0xc]           ; 0207DC60 0c008de5
	lsr      r0, r4, #0x10            ; 0207DC64 2408a0e1
	str      r0, [sp, #0x10]          ; 0207DC68 10008de5
	ldrlt    r0, [sp, #0x14]          ; 0207DC6C 14009db5
	mov      fp, r2                   ; 0207DC70 02b0a0e1
	str      r3, [sp, #4]             ; 0207DC74 04308de5
	ldr      r8, [sp, #0x48]          ; 0207DC78 48809de5
	cmplt    r0, r5                   ; 0207DC7C 050050b1
	bge      .loc_0207DD48            ; 0207DC80 300000aa
	ldrh     r0, [sp, #0x4c]          ; 0207DC84 bc04dde1
	str      r0, [sp, #8]             ; 0207DC88 08008de5
.loc_0207DC8C:
	ldrsh    r6, [sb]                 ; 0207DC8C f060d9e1
	ldrsh    r0, [sb, #4]             ; 0207DC90 f400d9e1
	ldr      r7, [sp, #4]             ; 0207DC94 04709de5
	add      r0, r6, r0               ; 0207DC98 000086e0
	cmp      r6, r0                   ; 0207DC9C 000056e1
	bge      .loc_0207DD24            ; 0207DCA0 1f0000aa
	ldr      r0, [sp, #0x14]          ; 0207DCA4 14009de5
	add      r5, sl, #0xc             ; 0207DCA8 0c508ae2
	lsl      r0, r0, #0x10            ; 0207DCAC 0008a0e1
	lsr      r0, r0, #0x10            ; 0207DCB0 2008a0e1
	str      r0, [sp, #0x18]          ; 0207DCB4 18008de5
	ldrh     r0, [sp, #0x4c]          ; 0207DCB8 bc04dde1
	add      r4, fp, #0xc             ; 0207DCBC 0c408be2
	str      r0, [sp, #0x1c]          ; 0207DCC0 1c008de5
.loc_0207DCC4:
	ldrh     r1, [sl, #6]             ; 0207DCC4 b610dae1
	lsl      r0, r6, #0x10            ; 0207DCC8 0608a0e1
	lsr      r0, r0, #0x10            ; 0207DCCC 2008a0e1
	str      r1, [sp]                 ; 0207DCD0 00108de5
	ldr      r1, [sp, #0x18]          ; 0207DCD4 18109de5
	ldr      r2, [sp, #0xc]           ; 0207DCD8 0c209de5
	ldr      r3, [sp, #0x10]          ; 0207DCDC 10309de5
	bl       Sub_0207D64C             ; 0207DCE0 59feffeb
	ldr      r1, [sp, #0x1c]          ; 0207DCE4 1c109de5
	ldrh     r2, [fp]                 ; 0207DCE8 b020dbe1
	cmp      r1, #0                   ; 0207DCEC 000051e3
	ldrbeq   r0, [r5, r0]             ; 0207DCF0 0000d507
	mla      r1, r2, r8, r7           ; 0207DCF4 927821e0
	ldrbne   r2, [r5, r0]             ; 0207DCF8 0020d517
	ldrne    r0, [sp, #8]             ; 0207DCFC 08009d15
	add      r6, r6, #1               ; 0207DD00 016086e2
	addne    r0, r2, r0               ; 0207DD04 00008210
	strb     r0, [r4, r1]             ; 0207DD08 0100c4e7
	ldrsh    r1, [sb]                 ; 0207DD0C f010d9e1
	ldrsh    r0, [sb, #4]             ; 0207DD10 f400d9e1
	add      r7, r7, #1               ; 0207DD14 017087e2
	add      r0, r1, r0               ; 0207DD18 000081e0
	cmp      r6, r0                   ; 0207DD1C 000056e1
	blt      .loc_0207DCC4            ; 0207DD20 e7ffffba
.loc_0207DD24:
	ldrsh    r2, [sb, #2]             ; 0207DD24 f220d9e1
	ldrsh    r1, [sb, #6]             ; 0207DD28 f610d9e1
	ldr      r0, [sp, #0x14]          ; 0207DD2C 14009de5
	add      r8, r8, #1               ; 0207DD30 018088e2
	add      r0, r0, #1               ; 0207DD34 010080e2
	add      r1, r2, r1               ; 0207DD38 011082e0
	str      r0, [sp, #0x14]          ; 0207DD3C 14008de5
	cmp      r0, r1                   ; 0207DD40 010050e1
	blt      .loc_0207DC8C            ; 0207DD44 d0ffffba
.loc_0207DD48:
	mov      r0, #1                   ; 0207DD48 0100a0e3
	add      sp, sp, #0x20            ; 0207DD4C 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207DD50 f88fbde8


Sub_0207DD54::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207DD54, 0x1D8 bytes
; calls: Sub_0207D64C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207DD54 f84f2de9
	sub      sp, sp, #0x28            ; 0207DD58 28d04de2
	mov      fp, r0                   ; 0207DD5C 00b0a0e1
	mov      r4, r1                   ; 0207DD60 0140a0e1
	ldrh     r1, [fp]                 ; 0207DD64 b010dbe1
	ldrsh    r0, [r4, #2]             ; 0207DD68 f200d4e1
	ldrsh    r6, [r4, #6]             ; 0207DD6C f660d4e1
	ldrh     r5, [fp, #2]             ; 0207DD70 b250dbe1
	lsl      r1, r1, #0xd             ; 0207DD74 8116a0e1
	add      r6, r0, r6               ; 0207DD78 066080e0
	str      r0, [sp, #0x1c]          ; 0207DD7C 1c008de5
	cmp      r0, r6                   ; 0207DD80 060050e1
	lsr      r0, r1, #0x10            ; 0207DD84 2108a0e1
	lsl      r5, r5, #0xd             ; 0207DD88 8556a0e1
	str      r0, [sp, #0x14]          ; 0207DD8C 14008de5
	lsr      r0, r5, #0x10            ; 0207DD90 2508a0e1
	str      r0, [sp, #0x18]          ; 0207DD94 18008de5
	ldrlt    r0, [sp, #0x1c]          ; 0207DD98 1c009db5
	str      r2, [sp, #4]             ; 0207DD9C 04208de5
	str      r3, [sp, #8]             ; 0207DDA0 08308de5
	ldr      sl, [sp, #0x50]          ; 0207DDA4 50a09de5
	cmplt    r0, r6                   ; 0207DDA8 060050b1
	bge      .loc_0207DF1C            ; 0207DDAC 5a0000aa
	ldrb     r2, [sp, #0x54]          ; 0207DDB0 5420dde5
	ldrh     r0, [sp, #0x58]          ; 0207DDB4 b805dde1
	lsr      r1, r2, #0x1f            ; 0207DDB8 a21fa0e1
	str      r0, [sp, #0x10]          ; 0207DDBC 10008de5
	rsb      r0, r1, r2, lsl #28      ; 0207DDC0 020e61e0
	add      r0, r1, r0, ror #28      ; 0207DDC4 600e81e0
	str      r0, [sp, #0xc]           ; 0207DDC8 0c008de5
.loc_0207DDCC:
	ldrsh    r8, [r4]                 ; 0207DDCC f080d4e1
	ldrsh    r0, [r4, #4]             ; 0207DDD0 f400d4e1
	ldr      sb, [sp, #8]             ; 0207DDD4 08909de5
	add      r0, r8, r0               ; 0207DDD8 000088e0
	cmp      r8, r0                   ; 0207DDDC 000058e1
	bge      .loc_0207DEF8            ; 0207DDE0 440000aa
	ldr      r0, [sp, #0x1c]          ; 0207DDE4 1c009de5
	ldrh     r5, [sp, #0x58]          ; 0207DDE8 b855dde1
	lsl      r0, r0, #0x10            ; 0207DDEC 0008a0e1
	lsr      r0, r0, #0x10            ; 0207DDF0 2008a0e1
	str      r0, [sp, #0x20]          ; 0207DDF4 20008de5
	ldr      r0, [sp, #4]             ; 0207DDF8 04009de5
	ldrb     r6, [sp, #0x54]          ; 0207DDFC 5460dde5
	add      r0, r0, #0xc             ; 0207DE00 0c0080e2
	add      r7, fp, #0xc             ; 0207DE04 0c708be2
	str      r0, [sp, #0x24]          ; 0207DE08 24008de5
.loc_0207DE0C:
	ldrh     r1, [fp, #6]             ; 0207DE0C b610dbe1
	lsl      r0, r8, #0x10            ; 0207DE10 0808a0e1
	lsr      r0, r0, #0x10            ; 0207DE14 2008a0e1
	str      r1, [sp]                 ; 0207DE18 00108de5
	ldr      r1, [sp, #0x20]          ; 0207DE1C 20109de5
	ldr      r2, [sp, #0x14]          ; 0207DE20 14209de5
	ldr      r3, [sp, #0x18]          ; 0207DE24 18309de5
	bl       Sub_0207D64C             ; 0207DE28 07feffeb
	ldr      r1, [sp, #4]             ; 0207DE2C 04109de5
	cmp      r6, #0                   ; 0207DE30 000056e3
	ldrh     r1, [r1]                 ; 0207DE34 b010d1e1
	cmpeq    r5, #0                   ; 0207DE38 00005503
	ldrheq   r0, [r7, r0]             ; 0207DE3C b0009701
	mla      r2, r1, sl, sb           ; 0207DE40 919a22e0
	ldr      r1, [sp, #0x24]          ; 0207DE44 24109de5
	add      r1, r1, r2, lsl #1       ; 0207DE48 821081e0
	strheq   r0, [r1]                 ; 0207DE4C b000c101
	beq      .loc_0207DEDC            ; 0207DE50 2100000a
	ldrh     ip, [r7, r0]             ; 0207DE54 b0c097e1
	ldr      r0, [pc, #0xc8]          ; 0207DE58 c8009fe5
	cmp      r5, #0                   ; 0207DE5C 000055e3
	and      r0, ip, r0               ; 0207DE60 00000ce0
	and      r2, ip, #0x800           ; 0207DE64 022b0ce2
	and      r3, ip, #0x400           ; 0207DE68 013b0ce2
	and      ip, ip, #0xf000          ; 0207DE6C 0fca0ce2
	lsl      r0, r0, #0x10            ; 0207DE70 0008a0e1
	asr      r2, r2, #0xb             ; 0207DE74 c225a0e1
	asr      r3, r3, #0xa             ; 0207DE78 4335a0e1
	asr      ip, ip, #0xc             ; 0207DE7C 4cc6a0e1
	lsr      r0, r0, #0x10            ; 0207DE80 2008a0e1
	and      r2, r2, #0xff            ; 0207DE84 ff2002e2
	and      r3, r3, #0xff            ; 0207DE88 ff3003e2
	and      ip, ip, #0xff            ; 0207DE8C ffc00ce2
	beq      .loc_0207DEAC            ; 0207DE90 0500000a
	ldr      lr, [sp, #0x10]          ; 0207DE94 10e09de5
	add      lr, r0, lr               ; 0207DE98 0ee080e0
	ldr      r0, [pc, #0x84]          ; 0207DE9C 84009fe5
	and      r0, lr, r0               ; 0207DEA0 00000ee0
	lsl      r0, r0, #0x10            ; 0207DEA4 0008a0e1
	lsr      r0, r0, #0x10            ; 0207DEA8 2008a0e1
.loc_0207DEAC:
	cmp      r6, #0                   ; 0207DEAC 000056e3
	beq      .loc_0207DECC            ; 0207DEB0 0500000a
	ldr      lr, [sp, #0xc]           ; 0207DEB4 0ce09de5
	add      ip, ip, lr               ; 0207DEB8 0ec08ce0
	lsr      lr, ip, #0x1f            ; 0207DEBC acefa0e1
	rsb      ip, lr, ip, lsl #28      ; 0207DEC0 0cce6ee0
	add      ip, lr, ip, ror #28      ; 0207DEC4 6cce8ee0
	and      ip, ip, #0xff            ; 0207DEC8 ffc00ce2
.loc_0207DECC:
	orr      r0, r0, r3, lsl #10      ; 0207DECC 030580e1
	orr      r0, r0, r2, lsl #11      ; 0207DED0 820580e1
	orr      r0, r0, ip, lsl #12      ; 0207DED4 0c0680e1
	strh     r0, [r1]                 ; 0207DED8 b000c1e1
.loc_0207DEDC:
	add      r8, r8, #1               ; 0207DEDC 018088e2
	add      sb, sb, #1               ; 0207DEE0 019089e2
	ldrsh    r1, [r4]                 ; 0207DEE4 f010d4e1
	ldrsh    r0, [r4, #4]             ; 0207DEE8 f400d4e1
	add      r0, r1, r0               ; 0207DEEC 000081e0
	cmp      r8, r0                   ; 0207DEF0 000058e1
	blt      .loc_0207DE0C            ; 0207DEF4 c4ffffba
.loc_0207DEF8:
	ldrsh    r2, [r4, #2]             ; 0207DEF8 f220d4e1
	ldrsh    r1, [r4, #6]             ; 0207DEFC f610d4e1
	ldr      r0, [sp, #0x1c]          ; 0207DF00 1c009de5
	add      sl, sl, #1               ; 0207DF04 01a08ae2
	add      r0, r0, #1               ; 0207DF08 010080e2
	add      r1, r2, r1               ; 0207DF0C 011082e0
	str      r0, [sp, #0x1c]          ; 0207DF10 1c008de5
	cmp      r0, r1                   ; 0207DF14 010050e1
	blt      .loc_0207DDCC            ; 0207DF18 abffffba
.loc_0207DF1C:
	mov      r0, #1                   ; 0207DF1C 0100a0e3
	add      sp, sp, #0x28            ; 0207DF20 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207DF24 f88fbde8
	.word    0x000003FF          ; 0207DF28


Sub_0207DF2C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207DF2C, 0x300 bytes
; calls: Thunk_0207CB44, Sub_0207CB50, Sub_0207CB64, Sub_0207DABC, Sub_0207D64C, Sub_0207B604
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207DF2C f84f2de9
	sub      sp, sp, #0x40            ; 0207DF30 40d04de2
	ldr      r8, [sp, #0x68]          ; 0207DF34 68809de5
	mov      sl, r0                   ; 0207DF38 00a0a0e1
	ldrh     r4, [r8, #6]             ; 0207DF3C b640d8e1
	mov      sb, r1                   ; 0207DF40 0190a0e1
	str      r2, [sp, #0x10]          ; 0207DF44 10208de5
	cmp      r4, #0                   ; 0207DF48 000054e3
	str      r3, [sp, #0x14]          ; 0207DF4C 14308de5
	addne    sp, sp, #0x40            ; 0207DF50 40d08d12
	movne    r0, #0                   ; 0207DF54 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207DF58 f88fbd18
	ldrh     r2, [r8, #4]             ; 0207DF5C b420d8e1
	cmp      r2, #1                   ; 0207DF60 010052e3
	addeq    sp, sp, #0x40            ; 0207DF64 40d08d02
	moveq    r0, #0                   ; 0207DF68 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207DF6C f88fbd08
	bl       Thunk_0207CB44           ; 0207DF70 f3faffeb
	mov      r5, r0                   ; 0207DF74 0050a0e1
	cmn      r5, #1                   ; 0207DF78 010075e3
	addeq    sp, sp, #0x40            ; 0207DF7C 40d08d02
	moveq    r0, #0                   ; 0207DF80 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207DF84 f88fbd08
	bl       Sub_0207CB50             ; 0207DF88 f0faffeb
	mov      r4, r0                   ; 0207DF8C 0040a0e1
	mov      r0, r5                   ; 0207DF90 0500a0e1
	bl       Sub_0207CB64             ; 0207DF94 f2faffeb
	ldrh     r1, [r8]                 ; 0207DF98 b010d8e1
	mov      r5, r0                   ; 0207DF9C 0050a0e1
	mov      r6, #0                   ; 0207DFA0 0060a0e3
	str      r1, [sp, #0x3c]          ; 0207DFA4 3c108de5
	ldrh     r3, [r8, #2]             ; 0207DFA8 b230d8e1
	add      r0, sp, #0x30            ; 0207DFAC 30008de2
	add      r1, sp, #0x28            ; 0207DFB0 28108de2
	str      r3, [sp, #0x38]          ; 0207DFB4 38308de5
	ldr      r3, [sp, #0x10]          ; 0207DFB8 10309de5
	add      r2, sp, #0x3c            ; 0207DFBC 3c208de2
	str      r3, [sp, #0x28]          ; 0207DFC0 28308de5
	ldr      r3, [sp, #0x14]          ; 0207DFC4 14309de5
	str      r3, [sp, #0x2c]          ; 0207DFC8 2c308de5
	str      r6, [sp, #0x30]          ; 0207DFCC 30608de5
	str      r6, [sp, #0x34]          ; 0207DFD0 34608de5
	ldrh     r7, [r8]                 ; 0207DFD4 b070d8e1
	add      r3, sp, #0x38            ; 0207DFD8 38308de2
	str      r7, [sp]                 ; 0207DFDC 00708de5
	ldrh     r7, [r8, #2]             ; 0207DFE0 b270d8e1
	str      r7, [sp, #4]             ; 0207DFE4 04708de5
	str      r4, [sp, #8]             ; 0207DFE8 08408de5
	str      r5, [sp, #0xc]           ; 0207DFEC 0c508de5
	bl       Sub_0207DABC             ; 0207DFF0 b1feffeb
	cmp      r0, #0                   ; 0207DFF4 000050e3
	addeq    sp, sp, #0x40            ; 0207DFF8 40d08d02
	moveq    r0, #1                   ; 0207DFFC 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E000 f88fbd08
	cmp      r4, #0x20                ; 0207E004 200054e3
	ldreq    r0, [sp, #0x30]          ; 0207E008 30009d05
	mov      r2, r6                   ; 0207E00C 0620a0e1
	cmpeq    r0, #0                   ; 0207E010 00005003
	ldreq    r0, [sp, #0x28]          ; 0207E014 28009d05
	cmpeq    r0, #0                   ; 0207E018 00005003
	ldreq    r0, [sp, #0x3c]          ; 0207E01C 3c009d05
	cmpeq    r0, #0x20                ; 0207E020 20005003
	moveq    r6, #1                   ; 0207E024 0160a003
	cmp      r4, #0x40                ; 0207E028 400054e3
	cmpeq    r5, #0x20                ; 0207E02C 20005503
	bne      .loc_0207E064            ; 0207E030 0b00001a
	ldr      r0, [sp, #0x30]          ; 0207E034 30009de5
	lsr      r1, r0, #0x1f            ; 0207E038 a01fa0e1
	rsb      r0, r1, r0, lsl #27      ; 0207E03C 800d61e0
	adds     r0, r1, r0, ror #27      ; 0207E040 e00d91e0
	bne      .loc_0207E064            ; 0207E044 0600001a
	ldr      r0, [sp, #0x28]          ; 0207E048 28009de5
	lsr      r1, r0, #0x1f            ; 0207E04C a01fa0e1
	rsb      r0, r1, r0, lsl #27      ; 0207E050 800d61e0
	adds     r0, r1, r0, ror #27      ; 0207E054 e00d91e0
	ldreq    r0, [sp, #0x3c]          ; 0207E058 3c009d05
	cmpeq    r0, #0x20                ; 0207E05C 20005003
	moveq    r6, #1                   ; 0207E060 0160a003
.loc_0207E064:
	cmp      r6, #0                   ; 0207E064 000056e3
	beq      .loc_0207E0D4            ; 0207E068 1900000a
	str      r2, [sp]                 ; 0207E06C 00208de5
	ldr      r0, [sp, #0x28]          ; 0207E070 28009de5
	ldr      r1, [sp, #0x2c]          ; 0207E074 2c109de5
	lsl      r0, r0, #0x10            ; 0207E078 0008a0e1
	lsl      r1, r1, #0x10            ; 0207E07C 0118a0e1
	mov      r2, r4                   ; 0207E080 0420a0e1
	mov      r3, r5                   ; 0207E084 0530a0e1
	lsr      r0, r0, #0x10            ; 0207E088 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E08C 2118a0e1
	bl       Sub_0207D64C             ; 0207E090 6dfdffeb
	ldr      r3, [sp, #0x3c]          ; 0207E094 3c309de5
	ldr      r1, [sp, #0x38]          ; 0207E098 38109de5
	mov      r2, r0                   ; 0207E09C 0020a0e1
	mul      r0, r3, r1               ; 0207E0A0 930100e0
	lsl      r0, r0, #1               ; 0207E0A4 8000a0e1
	str      r0, [sp]                 ; 0207E0A8 00008de5
	ldrh     r1, [r8]                 ; 0207E0AC b010d8e1
	ldr      r3, [sp, #0x30]          ; 0207E0B0 30309de5
	ldr      r0, [sp, #0x34]          ; 0207E0B4 34009de5
	add      r4, r8, #0xc             ; 0207E0B8 0c4088e2
	mla      r3, r1, r0, r3           ; 0207E0BC 913023e0
	mov      r0, sl                   ; 0207E0C0 0a00a0e1
	mov      r1, sb                   ; 0207E0C4 0910a0e1
	add      r3, r4, r3, lsl #1       ; 0207E0C8 833084e0
	bl       Sub_0207B604             ; 0207E0CC 4cf5ffeb
	b        .loc_0207E220            ; 0207E0D0 520000ea
.loc_0207E0D4:
	ldr      r2, [sp, #0x28]          ; 0207E0D4 28209de5
	add      r6, r8, #0xc             ; 0207E0D8 0c6088e2
	cmp      r2, #0x20                ; 0207E0DC 200052e3
	bge      .loc_0207E100            ; 0207E0E0 060000aa
	ldr      r1, [sp, #0x3c]          ; 0207E0E4 3c109de5
	add      r0, r2, r1               ; 0207E0E8 010082e0
	cmp      r0, #0x20                ; 0207E0EC 200050e3
	rsbgt    r0, r2, #0x20            ; 0207E0F0 200062c2
	strgt    r0, [sp, #0x24]          ; 0207E0F4 24008dc5
	subgt    fp, r1, r0               ; 0207E0F8 00b041c0
	bgt      .loc_0207E10C            ; 0207E0FC 020000ca
.loc_0207E100:
	ldr      r0, [sp, #0x3c]          ; 0207E100 3c009de5
	mov      fp, #0                   ; 0207E104 00b0a0e3
	str      r0, [sp, #0x24]          ; 0207E108 24008de5
.loc_0207E10C:
	ldr      r0, [sp, #0x38]          ; 0207E10C 38009de5
	mov      r7, #0                   ; 0207E110 0070a0e3
	cmp      r0, #0                   ; 0207E114 000050e3
	ble      .loc_0207E220            ; 0207E118 400000da
	ldr      r0, [sp, #0x24]          ; 0207E11C 24009de5
	ldr      r1, [sp, #0x10]          ; 0207E120 10109de5
	lsl      r0, r0, #1               ; 0207E124 8000a0e1
	str      r0, [sp, #0x20]          ; 0207E128 20008de5
	ldr      r0, [sp, #0x24]          ; 0207E12C 24009de5
	add      r0, r1, r0               ; 0207E130 000081e0
	str      r0, [sp, #0x1c]          ; 0207E134 1c008de5
	lsl      r0, fp, #1               ; 0207E138 8b00a0e1
	str      r0, [sp, #0x18]          ; 0207E13C 18008de5
.loc_0207E140:
	mov      r0, #0                   ; 0207E140 0000a0e3
	str      r0, [sp]                 ; 0207E144 00008de5
	ldr      r1, [sp, #0x2c]          ; 0207E148 2c109de5
	ldr      r0, [sp, #0x28]          ; 0207E14C 28009de5
	add      r1, r1, r7               ; 0207E150 071081e0
	lsl      r0, r0, #0x10            ; 0207E154 0008a0e1
	lsl      r1, r1, #0x10            ; 0207E158 0118a0e1
	lsr      r0, r0, #0x10            ; 0207E15C 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E160 2118a0e1
	mov      r2, r4                   ; 0207E164 0420a0e1
	mov      r3, r5                   ; 0207E168 0530a0e1
	bl       Sub_0207D64C             ; 0207E16C 36fdffeb
	ldr      r1, [sp, #0x20]          ; 0207E170 20109de5
	mov      r2, r0                   ; 0207E174 0020a0e1
	str      r1, [sp]                 ; 0207E178 00108de5
	ldr      lr, [sp, #0x34]          ; 0207E17C 34e09de5
	ldrh     r3, [r8]                 ; 0207E180 b030d8e1
	ldr      ip, [sp, #0x30]          ; 0207E184 30c09de5
	add      lr, lr, r7               ; 0207E188 07e08ee0
	mla      ip, r3, lr, ip           ; 0207E18C 93ce2ce0
	mov      r0, sl                   ; 0207E190 0a00a0e1
	mov      r1, sb                   ; 0207E194 0910a0e1
	add      r3, r6, ip, lsl #1       ; 0207E198 8c3086e0
	bl       Sub_0207B604             ; 0207E19C 18f5ffeb
	cmp      fp, #0                   ; 0207E1A0 00005be3
	beq      .loc_0207E210            ; 0207E1A4 1900000a
	mov      r0, #0                   ; 0207E1A8 0000a0e3
	str      r0, [sp]                 ; 0207E1AC 00008de5
	ldr      r1, [sp, #0x2c]          ; 0207E1B0 2c109de5
	ldr      r2, [sp, #0x28]          ; 0207E1B4 28209de5
	ldr      r0, [sp, #0x24]          ; 0207E1B8 24009de5
	add      r1, r1, r7               ; 0207E1BC 071081e0
	add      r0, r2, r0               ; 0207E1C0 000082e0
	lsl      r0, r0, #0x10            ; 0207E1C4 0008a0e1
	lsl      r1, r1, #0x10            ; 0207E1C8 0118a0e1
	lsr      r0, r0, #0x10            ; 0207E1CC 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E1D0 2118a0e1
	mov      r2, r4                   ; 0207E1D4 0420a0e1
	mov      r3, r5                   ; 0207E1D8 0530a0e1
	bl       Sub_0207D64C             ; 0207E1DC 1afdffeb
	ldr      r1, [sp, #0x18]          ; 0207E1E0 18109de5
	mov      r2, r0                   ; 0207E1E4 0020a0e1
	str      r1, [sp]                 ; 0207E1E8 00108de5
	ldr      r3, [sp, #0x14]          ; 0207E1EC 14309de5
	ldrh     lr, [r8]                 ; 0207E1F0 b0e0d8e1
	add      ip, r3, r7               ; 0207E1F4 07c083e0
	ldr      r3, [sp, #0x1c]          ; 0207E1F8 1c309de5
	mov      r0, sl                   ; 0207E1FC 0a00a0e1
	mla      r3, lr, ip, r3           ; 0207E200 9e3c23e0
	mov      r1, sb                   ; 0207E204 0910a0e1
	add      r3, r6, r3, lsl #1       ; 0207E208 833086e0
	bl       Sub_0207B604             ; 0207E20C fcf4ffeb
.loc_0207E210:
	add      r7, r7, #1               ; 0207E210 017087e2
	ldr      r0, [sp, #0x38]          ; 0207E214 38009de5
	cmp      r7, r0                   ; 0207E218 000057e1
	blt      .loc_0207E140            ; 0207E21C c7ffffba
.loc_0207E220:
	mov      r0, #1                   ; 0207E220 0100a0e3
	add      sp, sp, #0x40            ; 0207E224 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E228 f88fbde8


Sub_0207E22C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207E22C, 0x200 bytes
; calls: Thunk_0207CB44, Sub_0207CB50, Sub_0207CB64, Sub_0207DABC, Sub_0207D64C, Sub_0207B604
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E22C f84f2de9
	sub      sp, sp, #0x28            ; 0207E230 28d04de2
	ldr      sb, [sp, #0x50]          ; 0207E234 50909de5
	mov      sl, r0                   ; 0207E238 00a0a0e1
	ldrh     r4, [sb, #6]             ; 0207E23C b640d9e1
	mov      fp, r1                   ; 0207E240 01b0a0e1
	mov      r6, r2                   ; 0207E244 0260a0e1
	cmp      r4, #1                   ; 0207E248 010054e3
	mov      r7, r3                   ; 0207E24C 0370a0e1
	addne    sp, sp, #0x28            ; 0207E250 28d08d12
	movne    r0, #0                   ; 0207E254 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E258 f88fbd18
	ldrh     r2, [sb, #4]             ; 0207E25C b420d9e1
	cmp      r2, #1                   ; 0207E260 010052e3
	addne    sp, sp, #0x28            ; 0207E264 28d08d12
	movne    r0, #0                   ; 0207E268 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E26C f88fbd18
	bl       Thunk_0207CB44           ; 0207E270 33faffeb
	mov      r5, r0                   ; 0207E274 0050a0e1
	cmn      r5, #1                   ; 0207E278 010075e3
	addeq    sp, sp, #0x28            ; 0207E27C 28d08d02
	moveq    r0, #0                   ; 0207E280 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E284 f88fbd08
	bl       Sub_0207CB50             ; 0207E288 30faffeb
	mov      r4, r0                   ; 0207E28C 0040a0e1
	mov      r0, r5                   ; 0207E290 0500a0e1
	bl       Sub_0207CB64             ; 0207E294 32faffeb
	lsr      r3, r6, #0x1f            ; 0207E298 a63fa0e1
	ldrh     r1, [sb]                 ; 0207E29C b010d9e1
	rsb      r2, r3, r6, lsl #31      ; 0207E2A0 862f63e0
	mov      r5, r0                   ; 0207E2A4 0050a0e1
	adds     r0, r3, r2, ror #31      ; 0207E2A8 e20f93e0
	str      r1, [sp, #0x24]          ; 0207E2AC 24108de5
	ldrh     r8, [sb, #2]             ; 0207E2B0 b280d9e1
	addne    r0, r6, #1               ; 0207E2B4 01008612
	lslne    r0, r0, #0x10            ; 0207E2B8 0008a011
	addne    r1, r1, #1               ; 0207E2BC 01108112
	asrne    r6, r0, #0x10            ; 0207E2C0 4068a011
	add      r0, r6, r1               ; 0207E2C4 010086e0
	lsr      r2, r0, #0x1f            ; 0207E2C8 a02fa0e1
	str      r8, [sp, #0x20]          ; 0207E2CC 20808de5
	mov      r8, #0                   ; 0207E2D0 0080a0e3
	rsb      r0, r2, r0, lsl #31      ; 0207E2D4 800f62e0
	strne    r1, [sp, #0x24]          ; 0207E2D8 24108d15
	adds     r0, r2, r0, ror #31      ; 0207E2DC e00f92e0
	subne    r1, r1, #1               ; 0207E2E0 01104112
	strne    r1, [sp, #0x24]          ; 0207E2E4 24108d15
	str      r6, [sp, #0x10]          ; 0207E2E8 10608de5
	str      r7, [sp, #0x14]          ; 0207E2EC 14708de5
	str      r8, [sp, #0x18]          ; 0207E2F0 18808de5
	str      r8, [sp, #0x1c]          ; 0207E2F4 1c808de5
	ldrh     r2, [sb]                 ; 0207E2F8 b020d9e1
	add      r0, sp, #0x18            ; 0207E2FC 18008de2
	add      r1, sp, #0x10            ; 0207E300 10108de2
	str      r2, [sp]                 ; 0207E304 00208de5
	ldrh     r6, [sb, #2]             ; 0207E308 b260d9e1
	add      r2, sp, #0x24            ; 0207E30C 24208de2
	add      r3, sp, #0x20            ; 0207E310 20308de2
	str      r6, [sp, #4]             ; 0207E314 04608de5
	str      r4, [sp, #8]             ; 0207E318 08408de5
	str      r5, [sp, #0xc]           ; 0207E31C 0c508de5
	bl       Sub_0207DABC             ; 0207E320 e5fdffeb
	cmp      r0, #0                   ; 0207E324 000050e3
	addeq    sp, sp, #0x28            ; 0207E328 28d08d02
	moveq    r0, #1                   ; 0207E32C 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E330 f88fbd08
	ldr      r7, [sp, #0x24]          ; 0207E334 24709de5
	cmp      r7, r4                   ; 0207E338 040057e1
	bne      .loc_0207E3A4            ; 0207E33C 1800001a
	mov      r0, #1                   ; 0207E340 0100a0e3
	str      r0, [sp]                 ; 0207E344 00008de5
	ldr      r0, [sp, #0x10]          ; 0207E348 10009de5
	ldr      r1, [sp, #0x14]          ; 0207E34C 14109de5
	lsl      r0, r0, #0x10            ; 0207E350 0008a0e1
	lsl      r1, r1, #0x10            ; 0207E354 0118a0e1
	mov      r2, r4                   ; 0207E358 0420a0e1
	mov      r3, r5                   ; 0207E35C 0530a0e1
	lsr      r0, r0, #0x10            ; 0207E360 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E364 2118a0e1
	bl       Sub_0207D64C             ; 0207E368 b7fcffeb
	ldr      r3, [sp, #0x24]          ; 0207E36C 24309de5
	ldr      r1, [sp, #0x20]          ; 0207E370 20109de5
	mov      r2, r0                   ; 0207E374 0020a0e1
	mul      r0, r3, r1               ; 0207E378 930100e0
	str      r0, [sp]                 ; 0207E37C 00008de5
	ldrh     r0, [sb]                 ; 0207E380 b000d9e1
	ldr      r1, [sp, #0x1c]          ; 0207E384 1c109de5
	add      r3, sb, #0xc             ; 0207E388 0c3089e2
	add      r0, r0, #1               ; 0207E38C 010080e2
	mla      r3, r1, r0, r3           ; 0207E390 913023e0
	mov      r0, sl                   ; 0207E394 0a00a0e1
	mov      r1, fp                   ; 0207E398 0b10a0e1
	bl       Sub_0207B604             ; 0207E39C 98f4ffeb
	b        .loc_0207E420            ; 0207E3A0 1e0000ea
.loc_0207E3A4:
	ldr      r0, [sp, #0x20]          ; 0207E3A4 20009de5
	add      r6, sb, #0xc             ; 0207E3A8 0c6089e2
	cmp      r0, #0                   ; 0207E3AC 000050e3
	ble      .loc_0207E420            ; 0207E3B0 1a0000da
.loc_0207E3B4:
	mov      r0, #1                   ; 0207E3B4 0100a0e3
	str      r0, [sp]                 ; 0207E3B8 00008de5
	ldr      r0, [sp, #0x14]          ; 0207E3BC 14009de5
	ldr      r2, [sp, #0x10]          ; 0207E3C0 10209de5
	add      r1, r0, r8               ; 0207E3C4 081080e0
	lsl      r0, r2, #0x10            ; 0207E3C8 0208a0e1
	lsl      r1, r1, #0x10            ; 0207E3CC 0118a0e1
	mov      r2, r4                   ; 0207E3D0 0420a0e1
	mov      r3, r5                   ; 0207E3D4 0530a0e1
	lsr      r0, r0, #0x10            ; 0207E3D8 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E3DC 2118a0e1
	bl       Sub_0207D64C             ; 0207E3E0 99fcffeb
	str      r7, [sp]                 ; 0207E3E4 00708de5
	ldr      r1, [sp, #0x1c]          ; 0207E3E8 1c109de5
	mov      r2, r0                   ; 0207E3EC 0020a0e1
	add      r3, r1, r8               ; 0207E3F0 083081e0
	ldrh     ip, [sb]                 ; 0207E3F4 b0c0d9e1
	ldr      lr, [sp, #0x18]          ; 0207E3F8 18e09de5
	mov      r0, sl                   ; 0207E3FC 0a00a0e1
	mla      r3, ip, r3, lr           ; 0207E400 9ce323e0
	mov      r1, fp                   ; 0207E404 0b10a0e1
	add      r3, r6, r3               ; 0207E408 033086e0
	bl       Sub_0207B604             ; 0207E40C 7cf4ffeb
	ldr      r0, [sp, #0x20]          ; 0207E410 20009de5
	add      r8, r8, #1               ; 0207E414 018088e2
	cmp      r8, r0                   ; 0207E418 000058e1
	blt      .loc_0207E3B4            ; 0207E41C e4ffffba
.loc_0207E420:
	mov      r0, #1                   ; 0207E420 0100a0e3
	add      sp, sp, #0x28            ; 0207E424 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E428 f88fbde8


Sub_0207E42C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207E42C, 0x1D4 bytes
; calls: Thunk_0207CB44, Sub_0207CB50, Sub_0207CB64, Sub_0207DABC, Sub_0207D64C, Sub_0207B604
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E42C f84f2de9
	sub      sp, sp, #0x28            ; 0207E430 28d04de2
	ldr      sb, [sp, #0x50]          ; 0207E434 50909de5
	mov      sl, r0                   ; 0207E438 00a0a0e1
	ldrh     r4, [sb, #6]             ; 0207E43C b640d9e1
	mov      fp, r1                   ; 0207E440 01b0a0e1
	mov      r6, r2                   ; 0207E444 0260a0e1
	cmp      r4, #2                   ; 0207E448 020054e3
	mov      r7, r3                   ; 0207E44C 0370a0e1
	addne    sp, sp, #0x28            ; 0207E450 28d08d12
	movne    r0, #0                   ; 0207E454 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E458 f88fbd18
	ldrh     r2, [sb, #4]             ; 0207E45C b420d9e1
	cmp      r2, #2                   ; 0207E460 020052e3
	addne    sp, sp, #0x28            ; 0207E464 28d08d12
	movne    r0, #0                   ; 0207E468 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E46C f88fbd18
	bl       Thunk_0207CB44           ; 0207E470 b3f9ffeb
	mov      r5, r0                   ; 0207E474 0050a0e1
	cmn      r5, #1                   ; 0207E478 010075e3
	addeq    sp, sp, #0x28            ; 0207E47C 28d08d02
	moveq    r0, #0                   ; 0207E480 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E484 f88fbd08
	bl       Sub_0207CB50             ; 0207E488 b0f9ffeb
	mov      r4, r0                   ; 0207E48C 0040a0e1
	mov      r0, r5                   ; 0207E490 0500a0e1
	bl       Sub_0207CB64             ; 0207E494 b2f9ffeb
	ldrh     r1, [sb]                 ; 0207E498 b010d9e1
	mov      r8, #0                   ; 0207E49C 0080a0e3
	mov      r5, r0                   ; 0207E4A0 0050a0e1
	str      r1, [sp, #0x24]          ; 0207E4A4 24108de5
	ldrh     r3, [sb, #2]             ; 0207E4A8 b230d9e1
	add      r0, sp, #0x18            ; 0207E4AC 18008de2
	add      r1, sp, #0x10            ; 0207E4B0 10108de2
	str      r3, [sp, #0x20]          ; 0207E4B4 20308de5
	str      r7, [sp, #0x14]          ; 0207E4B8 14708de5
	str      r8, [sp, #0x18]          ; 0207E4BC 18808de5
	str      r8, [sp, #0x1c]          ; 0207E4C0 1c808de5
	str      r6, [sp, #0x10]          ; 0207E4C4 10608de5
	ldrh     r6, [sb]                 ; 0207E4C8 b060d9e1
	add      r2, sp, #0x24            ; 0207E4CC 24208de2
	add      r3, sp, #0x20            ; 0207E4D0 20308de2
	str      r6, [sp]                 ; 0207E4D4 00608de5
	ldrh     r6, [sb, #2]             ; 0207E4D8 b260d9e1
	str      r6, [sp, #4]             ; 0207E4DC 04608de5
	str      r4, [sp, #8]             ; 0207E4E0 08408de5
	str      r5, [sp, #0xc]           ; 0207E4E4 0c508de5
	bl       Sub_0207DABC             ; 0207E4E8 73fdffeb
	cmp      r0, #0                   ; 0207E4EC 000050e3
	addeq    sp, sp, #0x28            ; 0207E4F0 28d08d02
	moveq    r0, #1                   ; 0207E4F4 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E4F8 f88fbd08
	ldr      r1, [sp, #0x24]          ; 0207E4FC 24109de5
	cmp      r1, r4                   ; 0207E500 040051e1
	bne      .loc_0207E574            ; 0207E504 1a00001a
	mov      r0, #2                   ; 0207E508 0200a0e3
	str      r0, [sp]                 ; 0207E50C 00008de5
	ldr      r0, [sp, #0x10]          ; 0207E510 10009de5
	ldr      r1, [sp, #0x14]          ; 0207E514 14109de5
	lsl      r0, r0, #0x10            ; 0207E518 0008a0e1
	lsl      r1, r1, #0x10            ; 0207E51C 0118a0e1
	mov      r2, r4                   ; 0207E520 0420a0e1
	mov      r3, r5                   ; 0207E524 0530a0e1
	lsr      r0, r0, #0x10            ; 0207E528 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E52C 2118a0e1
	bl       Sub_0207D64C             ; 0207E530 45fcffeb
	ldr      r3, [sp, #0x24]          ; 0207E534 24309de5
	ldr      r1, [sp, #0x20]          ; 0207E538 20109de5
	mov      r2, r0                   ; 0207E53C 0020a0e1
	mul      r0, r3, r1               ; 0207E540 930100e0
	lsl      r0, r0, #1               ; 0207E544 8000a0e1
	str      r0, [sp]                 ; 0207E548 00008de5
	ldrh     r1, [sb]                 ; 0207E54C b010d9e1
	ldr      r3, [sp, #0x18]          ; 0207E550 18309de5
	ldr      r0, [sp, #0x1c]          ; 0207E554 1c009de5
	add      r4, sb, #0xc             ; 0207E558 0c4089e2
	mla      r3, r1, r0, r3           ; 0207E55C 913023e0
	mov      r0, sl                   ; 0207E560 0a00a0e1
	mov      r1, fp                   ; 0207E564 0b10a0e1
	add      r3, r4, r3, lsl #1       ; 0207E568 833084e0
	bl       Sub_0207B604             ; 0207E56C 24f4ffeb
	b        .loc_0207E5F4            ; 0207E570 1f0000ea
.loc_0207E574:
	ldr      r0, [sp, #0x20]          ; 0207E574 20009de5
	lsl      r7, r1, #1               ; 0207E578 8170a0e1
	cmp      r0, #0                   ; 0207E57C 000050e3
	add      r6, sb, #0xc             ; 0207E580 0c6089e2
	ble      .loc_0207E5F4            ; 0207E584 1a0000da
.loc_0207E588:
	mov      r0, #2                   ; 0207E588 0200a0e3
	str      r0, [sp]                 ; 0207E58C 00008de5
	ldr      r0, [sp, #0x14]          ; 0207E590 14009de5
	ldr      r2, [sp, #0x10]          ; 0207E594 10209de5
	add      r1, r0, r8               ; 0207E598 081080e0
	lsl      r0, r2, #0x10            ; 0207E59C 0208a0e1
	lsl      r1, r1, #0x10            ; 0207E5A0 0118a0e1
	mov      r2, r4                   ; 0207E5A4 0420a0e1
	mov      r3, r5                   ; 0207E5A8 0530a0e1
	lsr      r0, r0, #0x10            ; 0207E5AC 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E5B0 2118a0e1
	bl       Sub_0207D64C             ; 0207E5B4 24fcffeb
	str      r7, [sp]                 ; 0207E5B8 00708de5
	ldr      r1, [sp, #0x1c]          ; 0207E5BC 1c109de5
	mov      r2, r0                   ; 0207E5C0 0020a0e1
	add      r3, r1, r8               ; 0207E5C4 083081e0
	ldrh     ip, [sb]                 ; 0207E5C8 b0c0d9e1
	ldr      lr, [sp, #0x18]          ; 0207E5CC 18e09de5
	mov      r0, sl                   ; 0207E5D0 0a00a0e1
	mla      r3, ip, r3, lr           ; 0207E5D4 9ce323e0
	mov      r1, fp                   ; 0207E5D8 0b10a0e1
	add      r3, r6, r3, lsl #1       ; 0207E5DC 833086e0
	bl       Sub_0207B604             ; 0207E5E0 07f4ffeb
	ldr      r0, [sp, #0x20]          ; 0207E5E4 20009de5
	add      r8, r8, #1               ; 0207E5E8 018088e2
	cmp      r8, r0                   ; 0207E5EC 000058e1
	blt      .loc_0207E588            ; 0207E5F0 e4ffffba
.loc_0207E5F4:
	mov      r0, #1                   ; 0207E5F4 0100a0e3
	add      sp, sp, #0x28            ; 0207E5F8 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207E5FC f88fbde8


Sub_0207E600::
; Leaf function (calls nothing)
; arm at 0x0207E600, 0xC8 bytes
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0207E600 10402de9
	cmp      r0, #0                   ; 0207E604 000050e3
	cmpne    r1, #0                   ; 0207E608 00005113
	cmpne    r2, #0                   ; 0207E60C 00005213
	cmpne    r3, #0                   ; 0207E610 00005313
	moveq    r0, #0                   ; 0207E614 0000a003
	popeq    {r4, pc}                 ; 0207E618 1080bd08
	ldr      r4, [r2]                 ; 0207E61C 004092e5
	cmp      r4, #0                   ; 0207E620 000054e3
	ldrhlt   r4, [sp, #8]             ; 0207E624 b840ddb1
	strlt    r4, [r2]                 ; 0207E628 004082b5
	ldr      r4, [r3]                 ; 0207E62C 004093e5
	cmp      r4, #0                   ; 0207E630 000054e3
	ldrhlt   r4, [sp, #0xc]           ; 0207E634 bc40ddb1
	strlt    r4, [r3]                 ; 0207E638 004083b5
	ldr      lr, [r0]                 ; 0207E63C 00e090e5
	cmp      lr, #0                   ; 0207E640 00005ee3
	ldrlt    ip, [r2]                 ; 0207E644 00c092b5
	movlt    r4, #0                   ; 0207E648 0040a0b3
	addlt    ip, ip, lr               ; 0207E64C 0ec08cb0
	strlt    ip, [r2]                 ; 0207E650 00c082b5
	strlt    r4, [r0]                 ; 0207E654 004080b5
	ldr      r4, [r1]                 ; 0207E658 004091e5
	cmp      r4, #0                   ; 0207E65C 000054e3
	ldrlt    lr, [r3]                 ; 0207E660 00e093b5
	movlt    ip, #0                   ; 0207E664 00c0a0b3
	addlt    lr, lr, r4               ; 0207E668 04e08eb0
	strlt    lr, [r3]                 ; 0207E66C 00e083b5
	strlt    ip, [r1]                 ; 0207E670 00c081b5
	ldr      lr, [r0]                 ; 0207E674 00e090e5
	ldr      r0, [r2]                 ; 0207E678 000092e5
	ldrh     ip, [sp, #8]             ; 0207E67C b8c0dde1
	add      r0, lr, r0               ; 0207E680 00008ee0
	cmp      r0, ip                   ; 0207E684 0c0050e1
	subgt    r0, ip, lr               ; 0207E688 0e004cc0
	strgt    r0, [r2]                 ; 0207E68C 000082c5
	ldr      ip, [r1]                 ; 0207E690 00c091e5
	ldr      r0, [r3]                 ; 0207E694 000093e5
	ldrh     r1, [sp, #0xc]           ; 0207E698 bc10dde1
	add      r0, ip, r0               ; 0207E69C 00008ce0
	cmp      r0, r1                   ; 0207E6A0 010050e1
	subgt    r0, r1, ip               ; 0207E6A4 0c0041c0
	strgt    r0, [r3]                 ; 0207E6A8 000083c5
	ldr      r0, [r2]                 ; 0207E6AC 000092e5
	cmp      r0, #0                   ; 0207E6B0 000050e3
	ldrgt    r0, [r3]                 ; 0207E6B4 000093c5
	cmpgt    r0, #0                   ; 0207E6B8 000050c3
	movgt    r0, #1                   ; 0207E6BC 0100a0c3
	movle    r0, #0                   ; 0207E6C0 0000a0d3
	pop      {r4, pc}                 ; 0207E6C4 1080bde8


GfxSub_0207E6C8::
; General logic (not yet identified)
; arm at 0x0207E6C8, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0207E6C8 0f002de9


Sub_0207E6CC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207E6CC, 0x240 bytes
; calls: Thunk_0207CB44, Sub_0207CB50, Sub_0207CB64, Sub_0207E600, Sub_0207D64C, Sub_0207B704
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E6CC f84f2de9
	sub      sp, sp, #0x10            ; 0207E6D0 10d04de2
	mov      sl, r0                   ; 0207E6D4 00a0a0e1
	mov      sb, r1                   ; 0207E6D8 0190a0e1
	ldr      r8, [sp, #0x50]          ; 0207E6DC 50809de5
	mov      r6, #0                   ; 0207E6E0 0060a0e3
	bl       Thunk_0207CB44           ; 0207E6E4 16f9ffeb
	mov      r5, r0                   ; 0207E6E8 0050a0e1
	cmn      r5, #1                   ; 0207E6EC 010075e3
	addeq    sp, sp, #0x10            ; 0207E6F0 10d08d02
	moveq    r0, r6                   ; 0207E6F4 0600a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E6F8 f84fbd08
	addeq    sp, sp, #0x10            ; 0207E6FC 10d08d02
	bxeq     lr                       ; 0207E700 1eff2f01
	bl       Sub_0207CB50             ; 0207E704 11f9ffeb
	mov      r4, r0                   ; 0207E708 0040a0e1
	mov      r0, r5                   ; 0207E70C 0500a0e1
	bl       Sub_0207CB64             ; 0207E710 13f9ffeb
	mov      r5, r0                   ; 0207E714 0050a0e1
	add      r0, sp, #0x40            ; 0207E718 40008de2
	add      r1, sp, #0x44            ; 0207E71C 44108de2
	add      r2, sp, #0x48            ; 0207E720 48208de2
	add      r3, sp, #0x4c            ; 0207E724 4c308de2
	stm      sp, {r4, r5}             ; 0207E728 30008de8
	bl       Sub_0207E600             ; 0207E72C b3ffffeb
	cmp      r0, #0                   ; 0207E730 000050e3
	addeq    sp, sp, #0x10            ; 0207E734 10d08d02
	moveq    r0, #1                   ; 0207E738 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E73C f84fbd08
	addeq    sp, sp, #0x10            ; 0207E740 10d08d02
	bxeq     lr                       ; 0207E744 1eff2f01
	cmp      r4, #0x20                ; 0207E748 200054e3
	ldreq    r1, [sp, #0x40]          ; 0207E74C 40109d05
	mov      r0, r6                   ; 0207E750 0600a0e1
	cmpeq    r1, #0                   ; 0207E754 00005103
	ldreq    r1, [sp, #0x48]          ; 0207E758 48109d05
	cmpeq    r1, #0x20                ; 0207E75C 20005103
	moveq    r0, #1                   ; 0207E760 0100a003
	cmp      r4, #0x40                ; 0207E764 400054e3
	cmpeq    r5, #0x20                ; 0207E768 20005503
	bne      .loc_0207E78C            ; 0207E76C 0600001a
	ldr      r1, [sp, #0x40]          ; 0207E770 40109de5
	lsr      r2, r1, #0x1f            ; 0207E774 a12fa0e1
	rsb      r1, r2, r1, lsl #27      ; 0207E778 811d62e0
	adds     r1, r2, r1, ror #27      ; 0207E77C e11d92e0
	ldreq    r1, [sp, #0x48]          ; 0207E780 48109d05
	cmpeq    r1, #0x20                ; 0207E784 20005103
	moveq    r0, #1                   ; 0207E788 0100a003
.loc_0207E78C:
	cmp      r0, #0                   ; 0207E78C 000050e3
	beq      .loc_0207E7F8            ; 0207E790 1800000a
	str      r6, [sp]                 ; 0207E794 00608de5
	ldr      r0, [sp, #0x40]          ; 0207E798 40009de5
	ldr      r1, [sp, #0x44]          ; 0207E79C 44109de5
	lsl      r0, r0, #0x10            ; 0207E7A0 0008a0e1
	lsl      r1, r1, #0x10            ; 0207E7A4 0118a0e1
	mov      r2, r4                   ; 0207E7A8 0420a0e1
	mov      r3, r5                   ; 0207E7AC 0530a0e1
	lsr      r0, r0, #0x10            ; 0207E7B0 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E7B4 2118a0e1
	bl       Sub_0207D64C             ; 0207E7B8 a3fbffeb
	ldr      r3, [sp, #0x48]          ; 0207E7BC 48309de5
	ldr      r1, [sp, #0x4c]          ; 0207E7C0 4c109de5
	mov      r2, r0                   ; 0207E7C4 0020a0e1
	mul      r0, r3, r1               ; 0207E7C8 930100e0
	lsl      r4, r0, #1               ; 0207E7CC 8040a0e1
	mov      r0, sl                   ; 0207E7D0 0a00a0e1
	mov      r1, sb                   ; 0207E7D4 0910a0e1
	mov      r3, r8                   ; 0207E7D8 0830a0e1
	str      r4, [sp]                 ; 0207E7DC 00408de5
	bl       Sub_0207B704             ; 0207E7E0 c7f3ffeb
	add      sp, sp, #0x10            ; 0207E7E4 10d08de2
	mov      r0, #1                   ; 0207E7E8 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E7EC f84fbde8
	add      sp, sp, #0x10            ; 0207E7F0 10d08de2
	bx       lr                       ; 0207E7F4 1eff2fe1
.loc_0207E7F8:
	ldr      r2, [sp, #0x40]          ; 0207E7F8 40209de5
	cmp      r2, #0x20                ; 0207E7FC 200052e3
	bge      .loc_0207E81C            ; 0207E800 050000aa
	ldr      r1, [sp, #0x48]          ; 0207E804 48109de5
	add      r0, r2, r1               ; 0207E808 010082e0
	cmp      r0, #0x20                ; 0207E80C 200050e3
	rsbgt    fp, r2, #0x20            ; 0207E810 20b062c2
	subgt    r7, r1, fp               ; 0207E814 0b7041c0
	bgt      .loc_0207E824            ; 0207E818 010000ca
.loc_0207E81C:
	ldr      fp, [sp, #0x48]          ; 0207E81C 48b09de5
	mov      r7, #0                   ; 0207E820 0070a0e3
.loc_0207E824:
	ldr      r0, [sp, #0x4c]          ; 0207E824 4c009de5
	mov      r6, #0                   ; 0207E828 0060a0e3
	cmp      r0, #0                   ; 0207E82C 000050e3
	ble      .loc_0207E8F8            ; 0207E830 300000da
	lsl      r0, fp, #1               ; 0207E834 8b00a0e1
	str      r0, [sp, #0xc]           ; 0207E838 0c008de5
	lsl      r0, r7, #1               ; 0207E83C 8700a0e1
	str      r0, [sp, #8]             ; 0207E840 08008de5
.loc_0207E844:
	mov      r0, #0                   ; 0207E844 0000a0e3
	str      r0, [sp]                 ; 0207E848 00008de5
	ldr      r0, [sp, #0x44]          ; 0207E84C 44009de5
	ldr      r2, [sp, #0x40]          ; 0207E850 40209de5
	add      r1, r0, r6               ; 0207E854 061080e0
	lsl      r0, r2, #0x10            ; 0207E858 0208a0e1
	lsl      r1, r1, #0x10            ; 0207E85C 0118a0e1
	mov      r2, r4                   ; 0207E860 0420a0e1
	lsr      r0, r0, #0x10            ; 0207E864 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E868 2118a0e1
	mov      r3, r5                   ; 0207E86C 0530a0e1
	bl       Sub_0207D64C             ; 0207E870 75fbffeb
	ldr      r1, [sp, #0xc]           ; 0207E874 0c109de5
	mov      r2, r0                   ; 0207E878 0020a0e1
	str      r1, [sp]                 ; 0207E87C 00108de5
	mov      r0, sl                   ; 0207E880 0a00a0e1
	mov      r1, sb                   ; 0207E884 0910a0e1
	mov      r3, r8                   ; 0207E888 0830a0e1
	bl       Sub_0207B704             ; 0207E88C 9cf3ffeb
	cmp      r7, #0                   ; 0207E890 000057e3
	beq      .loc_0207E8E8            ; 0207E894 1300000a
	mov      r0, #0                   ; 0207E898 0000a0e3
	str      r0, [sp]                 ; 0207E89C 00008de5
	ldr      r1, [sp, #0x40]          ; 0207E8A0 40109de5
	ldr      r0, [sp, #0x44]          ; 0207E8A4 44009de5
	add      r2, r1, fp               ; 0207E8A8 0b2081e0
	add      r1, r0, r6               ; 0207E8AC 061080e0
	lsl      r0, r2, #0x10            ; 0207E8B0 0208a0e1
	lsl      r1, r1, #0x10            ; 0207E8B4 0118a0e1
	mov      r2, r4                   ; 0207E8B8 0420a0e1
	lsr      r0, r0, #0x10            ; 0207E8BC 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E8C0 2118a0e1
	mov      r3, r5                   ; 0207E8C4 0530a0e1
	bl       Sub_0207D64C             ; 0207E8C8 5ffbffeb
	ldr      r1, [sp, #8]             ; 0207E8CC 08109de5
	mov      r2, r0                   ; 0207E8D0 0020a0e1
	str      r1, [sp]                 ; 0207E8D4 00108de5
	mov      r0, sl                   ; 0207E8D8 0a00a0e1
	mov      r1, sb                   ; 0207E8DC 0910a0e1
	mov      r3, r8                   ; 0207E8E0 0830a0e1
	bl       Sub_0207B704             ; 0207E8E4 86f3ffeb
.loc_0207E8E8:
	ldr      r0, [sp, #0x4c]          ; 0207E8E8 4c009de5
	add      r6, r6, #1               ; 0207E8EC 016086e2
	cmp      r6, r0                   ; 0207E8F0 000056e1
	blt      .loc_0207E844            ; 0207E8F4 d2ffffba
.loc_0207E8F8:
	mov      r0, #1                   ; 0207E8F8 0100a0e3
	add      sp, sp, #0x10            ; 0207E8FC 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E900 f84fbde8
	add      sp, sp, #0x10            ; 0207E904 10d08de2
	bx       lr                       ; 0207E908 1eff2fe1


GfxSub_0207E90C::
; General logic (not yet identified)
; arm at 0x0207E90C, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0207E90C 0f002de9


Sub_0207E910::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207E910, 0x1A4 bytes
; calls: Thunk_0207CB44, Sub_0207CB50, Sub_0207CB64, Sub_0207E600, Sub_0207D64C, Sub_0207B684
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E910 f84f2de9
	sub      sp, sp, #8               ; 0207E914 08d04de2
	mov      sl, r0                   ; 0207E918 00a0a0e1
	mov      sb, r1                   ; 0207E91C 0190a0e1
	bl       Thunk_0207CB44           ; 0207E920 87f8ffeb
	mov      r5, r0                   ; 0207E924 0050a0e1
	cmn      r5, #1                   ; 0207E928 010075e3
	addeq    sp, sp, #8               ; 0207E92C 08d08d02
	moveq    r0, #0                   ; 0207E930 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E934 f84fbd08
	addeq    sp, sp, #0x10            ; 0207E938 10d08d02
	bxeq     lr                       ; 0207E93C 1eff2f01
	bl       Sub_0207CB50             ; 0207E940 82f8ffeb
	mov      r4, r0                   ; 0207E944 0040a0e1
	mov      r0, r5                   ; 0207E948 0500a0e1
	bl       Sub_0207CB64             ; 0207E94C 84f8ffeb
	ldr      r3, [sp, #0x38]          ; 0207E950 38309de5
	mov      r5, r0                   ; 0207E954 0050a0e1
	lsr      r1, r3, #0x1f            ; 0207E958 a31fa0e1
	rsb      r0, r1, r3, lsl #31      ; 0207E95C 830f61e0
	adds     r0, r1, r0, ror #31      ; 0207E960 e00f91e0
	ldrne    r0, [sp, #0x40]          ; 0207E964 40009d15
	addne    r3, r3, #1               ; 0207E968 01308312
	addne    r0, r0, #1               ; 0207E96C 01008012
	strne    r0, [sp, #0x40]          ; 0207E970 40008d15
	ldr      r2, [sp, #0x40]          ; 0207E974 40209de5
	strne    r3, [sp, #0x38]          ; 0207E978 38308d15
	add      r0, r3, r2               ; 0207E97C 020083e0
	lsr      r1, r0, #0x1f            ; 0207E980 a01fa0e1
	rsb      r0, r1, r0, lsl #31      ; 0207E984 800f61e0
	adds     r0, r1, r0, ror #31      ; 0207E988 e00f91e0
	subne    r0, r2, #1               ; 0207E98C 01004212
	strne    r0, [sp, #0x40]          ; 0207E990 40008d15
	add      r0, sp, #0x38            ; 0207E994 38008de2
	add      r1, sp, #0x3c            ; 0207E998 3c108de2
	add      r2, sp, #0x40            ; 0207E99C 40208de2
	add      r3, sp, #0x44            ; 0207E9A0 44308de2
	stm      sp, {r4, r5}             ; 0207E9A4 30008de8
	bl       Sub_0207E600             ; 0207E9A8 14ffffeb
	cmp      r0, #0                   ; 0207E9AC 000050e3
	addeq    sp, sp, #8               ; 0207E9B0 08d08d02
	moveq    r0, #1                   ; 0207E9B4 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207E9B8 f84fbd08
	addeq    sp, sp, #0x10            ; 0207E9BC 10d08d02
	bxeq     lr                       ; 0207E9C0 1eff2f01
	ldr      r6, [sp, #0x40]          ; 0207E9C4 40609de5
	cmp      r6, r4                   ; 0207E9C8 040056e1
	bne      .loc_0207EA34            ; 0207E9CC 1800001a
	mov      r6, #1                   ; 0207E9D0 0160a0e3
	str      r6, [sp]                 ; 0207E9D4 00608de5
	ldr      r0, [sp, #0x38]          ; 0207E9D8 38009de5
	ldr      r1, [sp, #0x3c]          ; 0207E9DC 3c109de5
	lsl      r0, r0, #0x10            ; 0207E9E0 0008a0e1
	lsl      r1, r1, #0x10            ; 0207E9E4 0118a0e1
	mov      r2, r4                   ; 0207E9E8 0420a0e1
	mov      r3, r5                   ; 0207E9EC 0530a0e1
	lsr      r0, r0, #0x10            ; 0207E9F0 2008a0e1
	lsr      r1, r1, #0x10            ; 0207E9F4 2118a0e1
	bl       Sub_0207D64C             ; 0207E9F8 13fbffeb
	mov      r2, r0                   ; 0207E9FC 0020a0e1
	ldr      r1, [sp, #0x40]          ; 0207EA00 40109de5
	ldr      r0, [sp, #0x44]          ; 0207EA04 44009de5
	ldrb     r3, [sp, #0x48]          ; 0207EA08 4830dde5
	mul      r4, r1, r0               ; 0207EA0C 910004e0
	mov      r0, sl                   ; 0207EA10 0a00a0e1
	mov      r1, sb                   ; 0207EA14 0910a0e1
	str      r4, [sp]                 ; 0207EA18 00408de5
	bl       Sub_0207B684             ; 0207EA1C 18f3ffeb
	add      sp, sp, #8               ; 0207EA20 08d08de2
	mov      r0, r6                   ; 0207EA24 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207EA28 f84fbde8
	add      sp, sp, #0x10            ; 0207EA2C 10d08de2
	bx       lr                       ; 0207EA30 1eff2fe1
.loc_0207EA34:
	ldr      r0, [sp, #0x44]          ; 0207EA34 44009de5
	mov      r7, #0                   ; 0207EA38 0070a0e3
	cmp      r0, #0                   ; 0207EA3C 000050e3
	ble      .loc_0207EAA0            ; 0207EA40 160000da
	ldrb     r8, [sp, #0x48]          ; 0207EA44 4880dde5
	mov      fp, #1                   ; 0207EA48 01b0a0e3
.loc_0207EA4C:
	str      fp, [sp]                 ; 0207EA4C 00b08de5
	ldr      r0, [sp, #0x3c]          ; 0207EA50 3c009de5
	ldr      r2, [sp, #0x38]          ; 0207EA54 38209de5
	add      r1, r0, r7               ; 0207EA58 071080e0
	lsl      r0, r2, #0x10            ; 0207EA5C 0208a0e1
	lsl      r1, r1, #0x10            ; 0207EA60 0118a0e1
	mov      r2, r4                   ; 0207EA64 0420a0e1
	mov      r3, r5                   ; 0207EA68 0530a0e1
	lsr      r0, r0, #0x10            ; 0207EA6C 2008a0e1
	lsr      r1, r1, #0x10            ; 0207EA70 2118a0e1
	bl       Sub_0207D64C             ; 0207EA74 f4faffeb
	mov      r2, r0                   ; 0207EA78 0020a0e1
	mov      r0, sl                   ; 0207EA7C 0a00a0e1
	str      r6, [sp]                 ; 0207EA80 00608de5
	mov      r1, sb                   ; 0207EA84 0910a0e1
	mov      r3, r8                   ; 0207EA88 0830a0e1
	bl       Sub_0207B684             ; 0207EA8C fcf2ffeb
	ldr      r0, [sp, #0x44]          ; 0207EA90 44009de5
	add      r7, r7, #1               ; 0207EA94 017087e2
	cmp      r7, r0                   ; 0207EA98 000057e1
	blt      .loc_0207EA4C            ; 0207EA9C eaffffba
.loc_0207EAA0:
	mov      r0, #1                   ; 0207EAA0 0100a0e3
	add      sp, sp, #8               ; 0207EAA4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207EAA8 f84fbde8
	add      sp, sp, #0x10            ; 0207EAAC 10d08de2
	bx       lr                       ; 0207EAB0 1eff2fe1


GfxSub_0207EAB4::
; General logic (not yet identified)
; arm at 0x0207EAB4, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0207EAB4 0f002de9


Sub_0207EAB8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207EAB8, 0x16C bytes
; calls: Thunk_0207CB44, Sub_0207CB50, Sub_0207CB64, Sub_0207E600, Sub_0207D64C, Sub_0207B704
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207EAB8 f84f2de9
	sub      sp, sp, #8               ; 0207EABC 08d04de2
	mov      sl, r0                   ; 0207EAC0 00a0a0e1
	mov      sb, r1                   ; 0207EAC4 0190a0e1
	ldr      r8, [sp, #0x48]          ; 0207EAC8 48809de5
	bl       Thunk_0207CB44           ; 0207EACC 1cf8ffeb
	mov      r5, r0                   ; 0207EAD0 0050a0e1
	cmn      r5, #1                   ; 0207EAD4 010075e3
	addeq    sp, sp, #8               ; 0207EAD8 08d08d02
	moveq    r0, #0                   ; 0207EADC 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207EAE0 f84fbd08
	addeq    sp, sp, #0x10            ; 0207EAE4 10d08d02
	bxeq     lr                       ; 0207EAE8 1eff2f01
	bl       Sub_0207CB50             ; 0207EAEC 17f8ffeb
	mov      r4, r0                   ; 0207EAF0 0040a0e1
	mov      r0, r5                   ; 0207EAF4 0500a0e1
	bl       Sub_0207CB64             ; 0207EAF8 19f8ffeb
	mov      r5, r0                   ; 0207EAFC 0050a0e1
	add      r0, sp, #0x38            ; 0207EB00 38008de2
	add      r1, sp, #0x3c            ; 0207EB04 3c108de2
	add      r2, sp, #0x40            ; 0207EB08 40208de2
	add      r3, sp, #0x44            ; 0207EB0C 44308de2
	stm      sp, {r4, r5}             ; 0207EB10 30008de8
	bl       Sub_0207E600             ; 0207EB14 b9feffeb
	cmp      r0, #0                   ; 0207EB18 000050e3
	addeq    sp, sp, #8               ; 0207EB1C 08d08d02
	moveq    r0, #1                   ; 0207EB20 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207EB24 f84fbd08
	addeq    sp, sp, #0x10            ; 0207EB28 10d08d02
	bxeq     lr                       ; 0207EB2C 1eff2f01
	ldr      r1, [sp, #0x40]          ; 0207EB30 40109de5
	cmp      r1, r4                   ; 0207EB34 040051e1
	bne      .loc_0207EBA4            ; 0207EB38 1900001a
	mov      r0, #2                   ; 0207EB3C 0200a0e3
	str      r0, [sp]                 ; 0207EB40 00008de5
	ldr      r0, [sp, #0x38]          ; 0207EB44 38009de5
	ldr      r1, [sp, #0x3c]          ; 0207EB48 3c109de5
	lsl      r0, r0, #0x10            ; 0207EB4C 0008a0e1
	lsl      r1, r1, #0x10            ; 0207EB50 0118a0e1
	mov      r2, r4                   ; 0207EB54 0420a0e1
	mov      r3, r5                   ; 0207EB58 0530a0e1
	lsr      r0, r0, #0x10            ; 0207EB5C 2008a0e1
	lsr      r1, r1, #0x10            ; 0207EB60 2118a0e1
	bl       Sub_0207D64C             ; 0207EB64 b8faffeb
	ldr      r3, [sp, #0x40]          ; 0207EB68 40309de5
	ldr      r1, [sp, #0x44]          ; 0207EB6C 44109de5
	mov      r2, r0                   ; 0207EB70 0020a0e1
	mul      r0, r3, r1               ; 0207EB74 930100e0
	lsl      r4, r0, #1               ; 0207EB78 8040a0e1
	mov      r0, sl                   ; 0207EB7C 0a00a0e1
	mov      r1, sb                   ; 0207EB80 0910a0e1
	mov      r3, r8                   ; 0207EB84 0830a0e1
	str      r4, [sp]                 ; 0207EB88 00408de5
	bl       Sub_0207B704             ; 0207EB8C dcf2ffeb
	add      sp, sp, #8               ; 0207EB90 08d08de2
	mov      r0, #1                   ; 0207EB94 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207EB98 f84fbde8
	add      sp, sp, #0x10            ; 0207EB9C 10d08de2
	bx       lr                       ; 0207EBA0 1eff2fe1
.loc_0207EBA4:
	ldr      r0, [sp, #0x44]          ; 0207EBA4 44009de5
	lsl      r6, r1, #1               ; 0207EBA8 8160a0e1
	cmp      r0, #0                   ; 0207EBAC 000050e3
	mov      r7, #0                   ; 0207EBB0 0070a0e3
	ble      .loc_0207EC10            ; 0207EBB4 150000da
	mov      fp, #2                   ; 0207EBB8 02b0a0e3
.loc_0207EBBC:
	str      fp, [sp]                 ; 0207EBBC 00b08de5
	ldr      r0, [sp, #0x3c]          ; 0207EBC0 3c009de5
	ldr      r2, [sp, #0x38]          ; 0207EBC4 38209de5
	add      r1, r0, r7               ; 0207EBC8 071080e0
	lsl      r0, r2, #0x10            ; 0207EBCC 0208a0e1
	lsl      r1, r1, #0x10            ; 0207EBD0 0118a0e1
	mov      r2, r4                   ; 0207EBD4 0420a0e1
	mov      r3, r5                   ; 0207EBD8 0530a0e1
	lsr      r0, r0, #0x10            ; 0207EBDC 2008a0e1
	lsr      r1, r1, #0x10            ; 0207EBE0 2118a0e1
	bl       Sub_0207D64C             ; 0207EBE4 98faffeb
	mov      r2, r0                   ; 0207EBE8 0020a0e1
	mov      r0, sl                   ; 0207EBEC 0a00a0e1
	str      r6, [sp]                 ; 0207EBF0 00608de5
	mov      r1, sb                   ; 0207EBF4 0910a0e1
	mov      r3, r8                   ; 0207EBF8 0830a0e1
	bl       Sub_0207B704             ; 0207EBFC c0f2ffeb
	ldr      r0, [sp, #0x44]          ; 0207EC00 44009de5
	add      r7, r7, #1               ; 0207EC04 017087e2
	cmp      r7, r0                   ; 0207EC08 000057e1
	blt      .loc_0207EBBC            ; 0207EC0C eaffffba
.loc_0207EC10:
	mov      r0, #1                   ; 0207EC10 0100a0e3
	add      sp, sp, #8               ; 0207EC14 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207EC18 f84fbde8
	add      sp, sp, #0x10            ; 0207EC1C 10d08de2
	bx       lr                       ; 0207EC20 1eff2fe1


Sub_0207EC24::
; Leaf function (calls nothing)
; arm at 0x0207EC24, 0x18 bytes
; called from 5 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0207EC24 0cc09fe5
	mov      r3, r1                   ; 0207EC28 0130a0e1
	mov      r1, #0                   ; 0207EC2C 0010a0e3
	mov      r2, #1                   ; 0207EC30 0120a0e3
	bx       ip                       ; 0207EC34 1cff2fe1
	; func pointer -> Sub_0207EF80
	.word    0x0207EF80          ; 0207EC38


ObjSub_0207EC3C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0207EC3C, 0x64 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0207EC3C 08402de9
	cmp      r1, #0                   ; 0207EC40 000051e3
	ldreq    r0, [r0, #8]             ; 0207EC44 08009005
	popeq    {r3, pc}                 ; 0207EC48 0880bd08
	ldr      r0, [r0]                 ; 0207EC4C 000090e5
	ldrh     lr, [r1]                 ; 0207EC50 b0e0d1e1
	cmp      r0, #3                   ; 0207EC54 030050e3
	moveq    r0, #0x10                ; 0207EC58 1000a003
	movne    r0, #0x100               ; 0207EC5C 010ca013
	mov      r3, #0                   ; 0207EC60 0030a0e3
	mov      ip, r3                   ; 0207EC64 03c0a0e1
	cmp      lr, #0                   ; 0207EC68 00005ee3
	lsl      r2, r0, #1               ; 0207EC6C 8020a0e1
	ble      .loc_0207EC94            ; 0207EC70 070000da
	ldr      r1, [r1, #4]             ; 0207EC74 041091e5
.loc_0207EC78:
	lsl      r0, r3, #1               ; 0207EC78 8300a0e1
	ldrh     r0, [r1, r0]             ; 0207EC7C b00091e1
	add      r3, r3, #1               ; 0207EC80 013083e2
	cmp      r0, ip                   ; 0207EC84 0c0050e1
	movgt    ip, r0                   ; 0207EC88 00c0a0c1
	cmp      r3, lr                   ; 0207EC8C 0e0053e1
	blt      .loc_0207EC78            ; 0207EC90 f8ffffba
.loc_0207EC94:
	add      r0, ip, #1               ; 0207EC94 01008ce2
	mul      r0, r2, r0               ; 0207EC98 920000e0
	pop      {r3, pc}                 ; 0207EC9C 0880bde8


Sub_0207ECA0::
; Leaf function (calls nothing)
; arm at 0x0207ECA0, 0x38 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 0207ECA0 000051e3
	bne      .loc_0207ECD0            ; 0207ECA4 0900001a
	ldr      r1, [r0]                 ; 0207ECA8 001090e5
	cmp      r1, #3                   ; 0207ECAC 030051e3
	ldr      r1, [r0, #8]             ; 0207ECB0 081090e5
	asreq    r0, r1, #3               ; 0207ECB4 c101a001
	addeq    r0, r1, r0, lsr #28      ; 0207ECB8 200e8100
	asreq    r0, r0, #4               ; 0207ECBC 4002a001
	asrne    r0, r1, #7               ; 0207ECC0 c103a011
	addne    r0, r1, r0, lsr #24      ; 0207ECC4 200c8110
	asrne    r0, r0, #8               ; 0207ECC8 4004a011
	bx       lr                       ; 0207ECCC 1eff2fe1
.loc_0207ECD0:
	ldrh     r0, [r1]                 ; 0207ECD0 b000d1e1
	bx       lr                       ; 0207ECD4 1eff2fe1


Memcpy_0207ECD8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0207ECD8, 0x4C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0207ECD8 08402de9
	mov      r3, #0                   ; 0207ECDC 0030a0e3
	mov      r2, r3                   ; 0207ECE0 0320a0e1
.loc_0207ECE4:
	mov      ip, r2                   ; 0207ECE4 02c0a0e1
	add      lr, r0, r3, lsl #5       ; 0207ECE8 83e280e0
.loc_0207ECEC:
	lsl      r1, ip, #1               ; 0207ECEC 8c10a0e1
	ldrh     r1, [lr, r1]             ; 0207ECF0 b1109ee1
	cmp      r1, #0                   ; 0207ECF4 000051e3
	bne      .loc_0207ED08            ; 0207ECF8 0200001a
	add      ip, ip, #1               ; 0207ECFC 01c08ce2
	cmp      ip, #0x10                ; 0207ED00 10005ce3
	blt      .loc_0207ECEC            ; 0207ED04 f8ffffba
.loc_0207ED08:
	cmp      ip, #0x10                ; 0207ED08 10005ce3
	beq      .loc_0207ED1C            ; 0207ED0C 0200000a
	add      r3, r3, #1               ; 0207ED10 013083e2
	cmp      r3, #0x10                ; 0207ED14 100053e3
	blt      .loc_0207ECE4            ; 0207ED18 f1ffffba
.loc_0207ED1C:
	mov      r0, r3                   ; 0207ED1C 0300a0e1
	pop      {r3, pc}                 ; 0207ED20 0880bde8


Sub_0207ED24::
; General logic (not yet identified)
; arm at 0x0207ED24, 0x3C bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207ED24 38402de9
	ldr      r4, [pc, #0x24]          ; 0207ED28 24409fe5
	mov      r5, #0                   ; 0207ED2C 0050a0e3
	ldr      r0, [pc, #0x20]          ; 0207ED30 20009fe5
	mov      r1, r5                   ; 0207ED34 0510a0e1
	mov      r2, r4                   ; 0207ED38 0420a0e1
	bl       MiCpuFill8               ; 0207ED3C 9124feeb
	ldr      r0, [pc, #0x14]          ; 0207ED40 14009fe5
	mov      r1, r5                   ; 0207ED44 0510a0e1
	mov      r2, r4                   ; 0207ED48 0420a0e1
	bl       MiCpuFill8               ; 0207ED4C 8d24feeb
	pop      {r3, r4, r5, pc}         ; 0207ED50 3880bde8
	.word    0x00000A04          ; 0207ED54
	.word    0x0221C414          ; 0207ED58
	.word    0x0221BA10          ; 0207ED5C


Display_0207ED60::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Contains a loop
; arm at 0x0207ED60, 0x1A0 bytes, class: display
; calls: Sub_0207B4D4, Thunk_02004548, Thunk_02004558
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0207ED60 f8432de9
	ldr      r0, [pc, #0x170]         ; 0207ED64 70019fe5
	ldrh     r0, [r0]                 ; 0207ED68 b000d0e1
	tst      r0, #1                   ; 0207ED6C 010010e3
	beq      .loc_0207ED88            ; 0207ED70 0400000a
	ldr      r2, [pc, #0x164]         ; 0207ED74 64219fe5
	mov      r0, #0xf                 ; 0207ED78 0f00a0e3
	mov      r1, #0                   ; 0207ED7C 0010a0e3
	mov      r3, #0x200               ; 0207ED80 023ca0e3
	bl       Sub_0207B4D4             ; 0207ED84 d2f1ffeb
.loc_0207ED88:
	ldr      r0, [pc, #0x14c]         ; 0207ED88 4c019fe5
	ldrh     r0, [r0]                 ; 0207ED8C b000d0e1
	tst      r0, #2                   ; 0207ED90 020010e3
	beq      .loc_0207EE40            ; 0207ED94 2900000a
	bl       Thunk_02004548           ; 0207ED98 ea15feeb
	cmp      r0, #0                   ; 0207ED9C 000050e3
	beq      .loc_0207EE40            ; 0207EDA0 2600000a
	mov      r4, #0                   ; 0207EDA4 0040a0e3
	cmp      r0, #0x20                ; 0207EDA8 200050e3
	orreq    r4, r4, #3               ; 0207EDAC 03408403
	beq      .loc_0207EE04            ; 0207EDB0 1300000a
	cmp      r0, #0x40                ; 0207EDB4 400050e3
	orreq    r4, r4, #0xc             ; 0207EDB8 0c408403
	beq      .loc_0207EE04            ; 0207EDBC 1000000a
	cmp      r0, #0x10                ; 0207EDC0 100050e3
	beq      .loc_0207EDD0            ; 0207EDC4 0100000a
	cmp      r0, #0x60                ; 0207EDC8 600050e3
	bne      .loc_0207EE04            ; 0207EDCC 0c00001a
.loc_0207EDD0:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x10c]         ; 0207EDD0 0c019fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r0]                 ; 0207EDD4 b010d0e1
	lsl      r0, r1, #0x12            ; 0207EDD8 0109a0e1
	lsrs     r0, r0, #0x1f            ; 0207EDDC a00fb0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x100]         ; 0207EDE0 00019fe5
	strh     r1, [sp, #2]             ; 0207EDE4 b210cde1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r0]                 ; 0207EDE8 b010d0e1
	orreq    r4, r4, #1               ; 0207EDEC 01408403
	lsl      r0, r1, #0x12            ; 0207EDF0 0109a0e1
	lsrs     r0, r0, #0x1f            ; 0207EDF4 a00fb0e1
	orreq    r4, r4, #2               ; 0207EDF8 02408403
	strh     r1, [sp]                 ; 0207EDFC b010cde1
	orr      r4, r4, #0xc             ; 0207EE00 0c4084e3
.loc_0207EE04:
	ldr      r6, [pc, #0xe0]          ; 0207EE04 e0609fe5
	mov      sb, #0                   ; 0207EE08 0090a0e3
	mov      r7, #0x11                ; 0207EE0C 1170a0e3
	mov      r5, #0x800               ; 0207EE10 025ba0e3
	mov      r8, #1                   ; 0207EE14 0180a0e3
.loc_0207EE18:
	tst      r4, r8, lsl sb           ; 0207EE18 180914e1
	beq      .loc_0207EE34            ; 0207EE1C 0400000a
	mov      r0, r7                   ; 0207EE20 0700a0e1
	mov      r2, r6                   ; 0207EE24 0620a0e1
	mov      r3, r5                   ; 0207EE28 0530a0e1
	lsl      r1, sb, #0xd             ; 0207EE2C 8916a0e1
	bl       Sub_0207B4D4             ; 0207EE30 a7f1ffeb
.loc_0207EE34:
	add      sb, sb, #1               ; 0207EE34 019089e2
	cmp      sb, #4                   ; 0207EE38 040059e3
	blt      .loc_0207EE18            ; 0207EE3C f5ffffba
.loc_0207EE40:
	ldr      r2, [pc, #0x94]          ; 0207EE40 94209fe5
	ldr      r0, [pc, #0xa4]          ; 0207EE44 a4009fe5
	ldrh     r3, [r2]                 ; 0207EE48 b030d2e1
	ldr      r1, [pc, #0xa0]          ; 0207EE4C a0109fe5
	and      r0, r3, r0               ; 0207EE50 000003e0
	strh     r0, [r2]                 ; 0207EE54 b000c2e1
	ldrh     r0, [r1]                 ; 0207EE58 b000d1e1
	tst      r0, #1                   ; 0207EE5C 010010e3
	beq      .loc_0207EE78            ; 0207EE60 0400000a
	ldr      r2, [pc, #0x8c]          ; 0207EE64 8c209fe5
	mov      r0, #0x1f                ; 0207EE68 1f00a0e3
	mov      r1, #0                   ; 0207EE6C 0010a0e3
	mov      r3, #0x200               ; 0207EE70 023ca0e3
	bl       Sub_0207B4D4             ; 0207EE74 96f1ffeb
.loc_0207EE78:
	ldr      r0, [pc, #0x74]          ; 0207EE78 74009fe5
	ldrh     r0, [r0]                 ; 0207EE7C b000d0e1
	tst      r0, #2                   ; 0207EE80 020010e3
	beq      .loc_0207EEC4            ; 0207EE84 0e00000a
	bl       Thunk_02004558           ; 0207EE88 b215feeb
	cmp      r0, #0                   ; 0207EE8C 000050e3
	beq      .loc_0207EEC4            ; 0207EE90 0b00000a
	ldr      r5, [pc, #0x60]          ; 0207EE94 60509fe5
	mov      r7, #0                   ; 0207EE98 0070a0e3
	mov      r6, #0x21                ; 0207EE9C 2160a0e3
	mov      r4, #0x800               ; 0207EEA0 024ba0e3
.loc_0207EEA4:
	mov      r0, r6                   ; 0207EEA4 0600a0e1
	mov      r2, r5                   ; 0207EEA8 0520a0e1
	mov      r3, r4                   ; 0207EEAC 0430a0e1
	lsl      r1, r7, #0xd             ; 0207EEB0 8716a0e1
	bl       Sub_0207B4D4             ; 0207EEB4 86f1ffeb
	add      r7, r7, #1               ; 0207EEB8 017087e2
	cmp      r7, #4                   ; 0207EEBC 040057e3
	blt      .loc_0207EEA4            ; 0207EEC0 f7ffffba
.loc_0207EEC4:
	ldr      r1, [pc, #0x28]          ; 0207EEC4 28109fe5
	ldr      r0, [pc, #0x20]          ; 0207EEC8 20009fe5
	ldrh     r2, [r1]                 ; 0207EECC b020d1e1
	and      r0, r2, r0               ; 0207EED0 000002e0
	strh     r0, [r1]                 ; 0207EED4 b000c1e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207EED8 f883bde8
	.word    0x0221CE14          ; 0207EEDC
	.word    0x0221C414          ; 0207EEE0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000008          ; 0207EEE4
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0207EEE8
	.word    0x0221C614          ; 0207EEEC
	.word    0x0000FFFC          ; 0207EEF0
	.word    0x0221C410          ; 0207EEF4
	.word    0x0221BA10          ; 0207EEF8
	.word    0x0221BC10          ; 0207EEFC


Sub_0207EF00::
; General logic (not yet identified)
; arm at 0x0207EF00, 0x80 bytes
; calls: Sub_0207F0D0, Sub_0207F1C8
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0207EF00 08402de9
	cmp      r0, #0                   ; 0207EF04 000050e3
	ldreq    r0, [pc, #0x68]          ; 0207EF08 68009f05
	beq      .loc_0207EF24            ; 0207EF0C 0400000a
	cmp      r0, #1                   ; 0207EF10 010050e3
	ldreq    r0, [pc, #0x60]          ; 0207EF14 60009f05
	beq      .loc_0207EF24            ; 0207EF18 0100000a
	mvn      r0, #0                   ; 0207EF1C 0000e0e3
	pop      {r3, pc}                 ; 0207EF20 0880bde8
.loc_0207EF24:
	ldr      ip, [r2]                 ; 0207EF24 00c092e5
	cmp      ip, #3                   ; 0207EF28 03005ce3
	bne      .loc_0207EF40            ; 0207EF2C 0300001a
	cmp      r1, #0x10                ; 0207EF30 100051e3
	blo      .loc_0207EF60            ; 0207EF34 0900003a
	mvn      r0, #0                   ; 0207EF38 0000e0e3
	pop      {r3, pc}                 ; 0207EF3C 0880bde8
.loc_0207EF40:
	cmp      ip, #4                   ; 0207EF40 04005ce3
	bne      .loc_0207EF58            ; 0207EF44 0300001a
	cmp      r1, #4                   ; 0207EF48 040051e3
	blo      .loc_0207EF60            ; 0207EF4C 0300003a
	mvn      r0, #0                   ; 0207EF50 0000e0e3
	pop      {r3, pc}                 ; 0207EF54 0880bde8
.loc_0207EF58:
	mvn      r0, #0                   ; 0207EF58 0000e0e3
	pop      {r3, pc}                 ; 0207EF5C 0880bde8
.loc_0207EF60:
	cmp      r3, #0                   ; 0207EF60 000053e3
	bne      .loc_0207EF70            ; 0207EF64 0100001a
	bl       Sub_0207F0D0             ; 0207EF68 580000eb
	pop      {r3, pc}                 ; 0207EF6C 0880bde8
.loc_0207EF70:
	bl       Sub_0207F1C8             ; 0207EF70 940000eb
	pop      {r3, pc}                 ; 0207EF74 0880bde8
	.word    0x0221C414          ; 0207EF78
	.word    0x0221BA10          ; 0207EF7C


Sub_0207EF80::
; General logic (not yet identified)
; arm at 0x0207EF80, 0x5C bytes
; calls: Sub_0207F328
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207EF80 f8402de9
	movs     r7, r0                   ; 0207EF84 0070b0e1
	mov      r6, r1                   ; 0207EF88 0160a0e1
	mov      r5, r2                   ; 0207EF8C 0250a0e1
	mov      r4, r3                   ; 0207EF90 0340a0e1
	cmpne    r7, #3                   ; 0207EF94 03005713
	bne      .loc_0207EFB0            ; 0207EF98 0400001a
	ldr      r0, [pc, #0x30]          ; 0207EF9C 30009fe5
	mov      r1, r6                   ; 0207EFA0 0610a0e1
	mov      r2, r5                   ; 0207EFA4 0520a0e1
	mov      r3, r4                   ; 0207EFA8 0430a0e1
	bl       Sub_0207F328             ; 0207EFAC dd0000eb
.loc_0207EFB0:
	cmp      r7, #1                   ; 0207EFB0 010057e3
	cmpne    r7, #3                   ; 0207EFB4 03005713
	popne    {r3, r4, r5, r6, r7, pc} ; 0207EFB8 f880bd18
	ldr      r0, [pc, #0x14]          ; 0207EFBC 14009fe5
	mov      r1, r6                   ; 0207EFC0 0610a0e1
	mov      r2, r5                   ; 0207EFC4 0520a0e1
	mov      r3, r4                   ; 0207EFC8 0430a0e1
	bl       Sub_0207F328             ; 0207EFCC d50000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0207EFD0 f880bde8
	.word    0x0221C414          ; 0207EFD4
	.word    0x0221BA10          ; 0207EFD8


Sub_0207EFDC::
; General logic (not yet identified)
; arm at 0x0207EFDC, 0x34 bytes
; calls: Sub_0207F380
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0207EFDC 08402de9
	cmp      r0, #0                   ; 0207EFE0 000050e3
	bne      .loc_0207EFF4            ; 0207EFE4 0200001a
	ldr      r0, [pc, #0x18]          ; 0207EFE8 18009fe5
	bl       Sub_0207F380             ; 0207EFEC e30000eb
	pop      {r3, pc}                 ; 0207EFF0 0880bde8
.loc_0207EFF4:
	cmp      r0, #1                   ; 0207EFF4 010050e3
	popne    {r3, pc}                 ; 0207EFF8 0880bd18
	ldr      r0, [pc, #8]             ; 0207EFFC 08009fe5
	bl       Sub_0207F380             ; 0207F000 de0000eb
	pop      {r3, pc}                 ; 0207F004 0880bde8
	.word    0x0221C414          ; 0207F008
	.word    0x0221BA10          ; 0207F00C


Sub_0207F010::
; Leaf function (calls nothing)
; arm at 0x0207F010, 0x2C bytes
; called from 3 known site(s)
	.arm
	cmp      r0, #0                   ; 0207F010 000050e3
	ldreq    r0, [pc, #0x18]          ; 0207F014 18009f05
	addeq    r0, r0, r1, lsl #1       ; 0207F018 81008000
	bxeq     lr                       ; 0207F01C 1eff2f01
	cmp      r0, #1                   ; 0207F020 010050e3
	ldreq    r0, [pc, #0xc]           ; 0207F024 0c009f05
	addeq    r0, r0, r1, lsl #1       ; 0207F028 81008000
	movne    r0, #0                   ; 0207F02C 0000a013
	bx       lr                       ; 0207F030 1eff2fe1
	.word    0x0221C414          ; 0207F034
	.word    0x0221BA10          ; 0207F038


Sub_0207F03C::
; General logic (not yet identified)
; arm at 0x0207F03C, 0x34 bytes
; calls: Sub_0207F2EC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0207F03C 08402de9
	mov      r3, #0                   ; 0207F040 0030a0e3
	cmp      r0, #0                   ; 0207F044 000050e3
	ldreq    r3, [pc, #0x18]          ; 0207F048 18309f05
	cmp      r0, #1                   ; 0207F04C 010050e3
	ldreq    r3, [pc, #0x14]          ; 0207F050 14309f05
	cmp      r3, #0                   ; 0207F054 000053e3
	popeq    {r3, pc}                 ; 0207F058 0880bd08
	mov      r0, r3                   ; 0207F05C 0300a0e1
	bl       Sub_0207F2EC             ; 0207F060 a10000eb
	pop      {r3, pc}                 ; 0207F064 0880bde8
	.word    0x0221C414          ; 0207F068
	.word    0x0221BA10          ; 0207F06C


Sub_0207F070::
; Contains a loop
; arm at 0x0207F070, 0x60 bytes
; calls: Memcpy_0207ECD8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207F070 f8402de9
	mov      r7, r1                   ; 0207F074 0170a0e1
	cmp      r0, #3                   ; 0207F078 030050e3
	mov      r6, r2                   ; 0207F07C 0260a0e1
	lsleq    r0, r7, #4               ; 0207F080 0702a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0207F084 f880bd08
	cmp      r0, #4                   ; 0207F088 040050e3
	bne      .loc_0207F0C8            ; 0207F08C 0d00001a
	mov      r5, #0                   ; 0207F090 0050a0e3
	mov      r4, r5                   ; 0207F094 0540a0e1
	cmp      r7, #0                   ; 0207F098 000057e3
	ble      .loc_0207F0C0            ; 0207F09C 070000da
.loc_0207F0A0:
	add      r0, r6, r4, lsl #9       ; 0207F0A0 840486e0
	bl       Memcpy_0207ECD8          ; 0207F0A4 0bffffeb
	cmp      r0, #0x10                ; 0207F0A8 100050e3
	add      r5, r5, r0               ; 0207F0AC 005085e0
	blt      .loc_0207F0C0            ; 0207F0B0 020000ba
	add      r4, r4, #1               ; 0207F0B4 014084e2
	cmp      r4, r7                   ; 0207F0B8 070054e1
	blt      .loc_0207F0A0            ; 0207F0BC f7ffffba
.loc_0207F0C0:
	lsl      r0, r5, #4               ; 0207F0C0 0502a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0207F0C4 f880bde8
.loc_0207F0C8:
	mov      r0, #0                   ; 0207F0C8 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0207F0CC f880bde8


Sub_0207F0D0::
; Contains a loop
; arm at 0x0207F0D0, 0xF8 bytes
; calls: Sub_0207F070, Memcpy_02007EA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207F0D0 f84f2de9
	mov      r8, r2                   ; 0207F0D4 0280a0e1
	ldr      r2, [r8]                 ; 0207F0D8 002098e5
	mov      sl, r0                   ; 0207F0DC 00a0a0e1
	mov      sb, r1                   ; 0207F0E0 0190a0e1
	cmp      r2, #3                   ; 0207F0E4 030052e3
	ldr      r0, [r8, #8]             ; 0207F0E8 080098e5
	bne      .loc_0207F130            ; 0207F0EC 0f00001a
	ldr      r2, [r8, #0xc]           ; 0207F0F0 0c2098e5
	lsr      r1, r0, #5               ; 0207F0F4 a012a0e1
	mov      r0, #3                   ; 0207F0F8 0300a0e3
	bl       Sub_0207F070             ; 0207F0FC dbffffeb
	mov      r2, r0                   ; 0207F100 0020a0e1
	lsl      r1, sb, #0x14            ; 0207F104 091aa0e1
	ldr      r0, [r8, #0xc]           ; 0207F108 0c0098e5
	add      r1, sl, r1, lsr #15      ; 0207F10C a1178ae0
	lsl      r2, r2, #1               ; 0207F110 8220a0e1
	bl       Memcpy_02007EA8          ; 0207F114 6323feeb
	add      r1, sl, #0xa00           ; 0207F118 0a1c8ae2
	ldrh     r2, [r1]                 ; 0207F11C b020d1e1
	lsl      r0, sb, #5               ; 0207F120 8902a0e1
	orr      r2, r2, #1               ; 0207F124 012082e3
	strh     r2, [r1]                 ; 0207F128 b020c1e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207F12C f88fbde8
.loc_0207F130:
	lsr      r4, r0, #9               ; 0207F130 a044a0e1
	mov      r5, #0                   ; 0207F134 0050a0e3
	cmp      r4, #0                   ; 0207F138 000054e3
	ble      .loc_0207F1A0            ; 0207F13C 170000da
	mov      fp, r5                   ; 0207F140 05b0a0e1
.loc_0207F144:
	ldr      r1, [r8, #0xc]           ; 0207F144 0c1098e5
	ldr      r0, [r8, #4]             ; 0207F148 040098e5
	add      r6, r1, r5, lsl #8       ; 0207F14C 056481e0
	cmp      r0, #0                   ; 0207F150 000050e3
	moveq    r7, fp                   ; 0207F154 0b70a001
	beq      .loc_0207F170            ; 0207F158 0400000a
	add      r0, sb, r5               ; 0207F15C 050089e0
	lsl      r0, r0, #8               ; 0207F160 0004a0e1
	add      r0, r0, #0x100           ; 0207F164 010c80e2
	lsl      r0, r0, #0x10            ; 0207F168 0008a0e1
	lsr      r7, r0, #0x10            ; 0207F16C 2078a0e1
.loc_0207F170:
	ldr      r0, [r8]                 ; 0207F170 000098e5
	mov      r1, #1                   ; 0207F174 0110a0e3
	mov      r2, r6                   ; 0207F178 0620a0e1
	bl       Sub_0207F070             ; 0207F17C bbffffeb
	mov      r2, r0                   ; 0207F180 0020a0e1
	mov      r0, r6                   ; 0207F184 0600a0e1
	add      r1, sl, r7, lsl #1       ; 0207F188 87108ae0
	lsl      r2, r2, #1               ; 0207F18C 8220a0e1
	bl       Memcpy_02007EA8          ; 0207F190 4423feeb
	add      r5, r5, #1               ; 0207F194 015085e2
	cmp      r5, r4                   ; 0207F198 040055e1
	blt      .loc_0207F144            ; 0207F19C e8ffffba
.loc_0207F1A0:
	ldr      r1, [r8, #4]             ; 0207F1A0 041098e5
	lsl      r0, sb, #9               ; 0207F1A4 8904a0e1
	cmp      r1, #0                   ; 0207F1A8 000051e3
	add      r1, sl, #0xa00           ; 0207F1AC 0a1c8ae2
	ldrh     r2, [r1]                 ; 0207F1B0 b020d1e1
	orrne    r2, r2, #2               ; 0207F1B4 02208213
	strhne   r2, [r1]                 ; 0207F1B8 b020c111
	orreq    r2, r2, #1               ; 0207F1BC 01208203
	strheq   r2, [r1]                 ; 0207F1C0 b020c101
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207F1C4 f88fbde8


Sub_0207F1C8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207F1C8, 0x124 bytes
; calls: Sub_0207F070, Memcpy_02007EA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207F1C8 f84f2de9
	mov      r4, r2                   ; 0207F1CC 0240a0e1
	ldr      r2, [r4]                 ; 0207F1D0 002094e5
	mov      r6, r0                   ; 0207F1D4 0060a0e1
	mov      fp, r3                   ; 0207F1D8 03b0a0e1
	mov      r5, r1                   ; 0207F1DC 0150a0e1
	mov      r0, #0x10                ; 0207F1E0 1000a0e3
	cmp      r2, #3                   ; 0207F1E4 030052e3
	movne    r0, #0x100               ; 0207F1E8 010ca013
	ldrh     r1, [fp]                 ; 0207F1EC b010dbe1
	lsl      r0, r0, #1               ; 0207F1F0 8000a0e1
	str      r0, [sp]                 ; 0207F1F4 00008de5
	mov      sb, #0                   ; 0207F1F8 0090a0e3
	cmp      r1, #0                   ; 0207F1FC 000051e3
	ble      .loc_0207F2A0            ; 0207F200 260000da
.loc_0207F204:
	ldr      r0, [sp]                 ; 0207F204 00009de5
	ldr      r1, [fp, #4]             ; 0207F208 04109be5
	mul      r7, sb, r0               ; 0207F20C 990007e0
	ldr      r0, [r4]                 ; 0207F210 000094e5
	ldr      r8, [r4, #0xc]           ; 0207F214 0c8094e5
	cmp      r0, #3                   ; 0207F218 030050e3
	lsl      r0, sb, #1               ; 0207F21C 8900a0e1
	ldrh     sl, [r1, r0]             ; 0207F220 b0a091e1
	bne      .loc_0207F248            ; 0207F224 0700001a
	mov      r0, #3                   ; 0207F228 0300a0e3
	mov      r1, #1                   ; 0207F22C 0110a0e3
	add      r2, r8, r7               ; 0207F230 072088e0
	bl       Sub_0207F070             ; 0207F234 8dffffeb
	add      r1, r5, sl               ; 0207F238 0a1085e0
	lsl      r1, r1, #0x14            ; 0207F23C 011aa0e1
	add      r1, r6, r1, lsr #15      ; 0207F240 a11786e0
	b        .loc_0207F280            ; 0207F244 0d0000ea
.loc_0207F248:
	ldr      r0, [r4, #4]             ; 0207F248 040094e5
	cmp      r0, #0                   ; 0207F24C 000050e3
	moveq    sl, #0                   ; 0207F250 00a0a003
	beq      .loc_0207F26C            ; 0207F254 0400000a
	add      r0, r5, sl               ; 0207F258 0a0085e0
	lsl      r0, r0, #8               ; 0207F25C 0004a0e1
	add      r0, r0, #0x100           ; 0207F260 010c80e2
	lsl      r0, r0, #0x10            ; 0207F264 0008a0e1
	lsr      sl, r0, #0x10            ; 0207F268 20a8a0e1
.loc_0207F26C:
	mov      r0, #4                   ; 0207F26C 0400a0e3
	mov      r1, #1                   ; 0207F270 0110a0e3
	add      r2, r8, r7               ; 0207F274 072088e0
	bl       Sub_0207F070             ; 0207F278 7cffffeb
	add      r1, r6, sl, lsl #1       ; 0207F27C 8a1086e0
.loc_0207F280:
	mov      r2, r0                   ; 0207F280 0020a0e1
	add      r0, r8, r7               ; 0207F284 070088e0
	lsl      r2, r2, #1               ; 0207F288 8220a0e1
	bl       Memcpy_02007EA8          ; 0207F28C 0523feeb
	ldrh     r0, [fp]                 ; 0207F290 b000dbe1
	add      sb, sb, #1               ; 0207F294 019089e2
	cmp      sb, r0                   ; 0207F298 000059e1
	blt      .loc_0207F204            ; 0207F29C d8ffffba
.loc_0207F2A0:
	ldr      r0, [r4]                 ; 0207F2A0 000094e5
	cmp      r0, #3                   ; 0207F2A4 030050e3
	bne      .loc_0207F2C4            ; 0207F2A8 0500001a
	add      r1, r6, #0xa00           ; 0207F2AC 0a1c86e2
	ldrh     r2, [r1]                 ; 0207F2B0 b020d1e1
	lsl      r0, r5, #5               ; 0207F2B4 8502a0e1
	orr      r2, r2, #1               ; 0207F2B8 012082e3
	strh     r2, [r1]                 ; 0207F2BC b020c1e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207F2C0 f88fbde8
.loc_0207F2C4:
	ldr      r1, [r4, #4]             ; 0207F2C4 041094e5
	lsl      r0, r5, #9               ; 0207F2C8 8504a0e1
	cmp      r1, #0                   ; 0207F2CC 000051e3
	add      r1, r6, #0xa00           ; 0207F2D0 0a1c86e2
	ldrh     r2, [r1]                 ; 0207F2D4 b020d1e1
	orrne    r2, r2, #2               ; 0207F2D8 02208213
	strhne   r2, [r1]                 ; 0207F2DC b020c111
	orreq    r2, r2, #1               ; 0207F2E0 01208203
	strheq   r2, [r1]                 ; 0207F2E4 b020c101
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207F2E8 f88fbde8


Sub_0207F2EC::
; Leaf function (calls nothing)
; arm at 0x0207F2EC, 0x3C bytes
; called from 3 known site(s)
	.arm
	cmp      r1, #0x100               ; 0207F2EC 010c51e3
	mov      r3, #1                   ; 0207F2F0 0130a0e3
	movge    r3, #2                   ; 0207F2F4 0230a0a3
	add      r1, r1, r2               ; 0207F2F8 021081e0
	cmp      r1, #0x100               ; 0207F2FC 010c51e3
	mov      ip, #1                   ; 0207F300 01c0a0e3
	add      r1, r0, #0xa00           ; 0207F304 0a1c80e2
	orr      r3, r3, #0               ; 0207F308 003083e3
	movge    ip, #2                   ; 0207F30C 02c0a0a3
	orr      r0, r3, ip               ; 0207F310 0c0083e1
	ldrh     r2, [r1]                 ; 0207F314 b020d1e1
	lsl      r0, r0, #0x10            ; 0207F318 0008a0e1
	orr      r0, r2, r0, lsr #16      ; 0207F31C 200882e1
	strh     r0, [r1]                 ; 0207F320 b000c1e1
	bx       lr                       ; 0207F324 1eff2fe1


Sub_0207F328::
; General logic (not yet identified)
; arm at 0x0207F328, 0x58 bytes
; calls: Memset_02007E90, Sub_0207F2EC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207F328 70402de9
	movs     r5, r1                   ; 0207F32C 0150b0e1
	movmi    r5, #0                   ; 0207F330 0050a043
	cmp      r5, #0x500               ; 0207F334 050c55e3
	ldrge    r5, [pc, #0x3c]          ; 0207F338 3c509fa5
	mov      r6, r0                   ; 0207F33C 0060a0e1
	mov      r4, r2                   ; 0207F340 0240a0e1
	adds     r0, r5, r4               ; 0207F344 040095e0
	movmi    r4, #0                   ; 0207F348 0040a043
	add      r0, r5, r4               ; 0207F34C 040085e0
	cmp      r0, #0x500               ; 0207F350 050c50e3
	rsbge    r4, r5, #0x500           ; 0207F354 054c65a2
	mov      r0, r3                   ; 0207F358 0300a0e1
	add      r1, r6, r5, lsl #1       ; 0207F35C 851086e0
	lsl      r2, r4, #1               ; 0207F360 8420a0e1
	bl       Memset_02007E90          ; 0207F364 c922feeb
	mov      r0, r6                   ; 0207F368 0600a0e1
	mov      r1, r5                   ; 0207F36C 0510a0e1
	mov      r2, r4                   ; 0207F370 0420a0e1
	bl       Sub_0207F2EC             ; 0207F374 dcffffeb
	pop      {r4, r5, r6, pc}         ; 0207F378 7080bde8
	.word    0x000004FF          ; 0207F37C


Sub_0207F380::
; General logic (not yet identified)
; arm at 0x0207F380, 0x58 bytes
; calls: Memcpy_02007EA8, Sub_0207F2EC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207F380 70402de9
	movs     r5, r1                   ; 0207F384 0150b0e1
	movmi    r5, #0                   ; 0207F388 0050a043
	cmp      r5, #0x500               ; 0207F38C 050c55e3
	ldrge    r5, [pc, #0x3c]          ; 0207F390 3c509fa5
	mov      r6, r0                   ; 0207F394 0060a0e1
	mov      r4, r2                   ; 0207F398 0240a0e1
	adds     r0, r5, r4               ; 0207F39C 040095e0
	movmi    r4, #0                   ; 0207F3A0 0040a043
	add      r0, r5, r4               ; 0207F3A4 040085e0
	cmp      r0, #0x500               ; 0207F3A8 050c50e3
	rsbge    r4, r5, #0x500           ; 0207F3AC 054c65a2
	mov      r0, r3                   ; 0207F3B0 0300a0e1
	add      r1, r6, r5, lsl #1       ; 0207F3B4 851086e0
	lsl      r2, r4, #1               ; 0207F3B8 8420a0e1
	bl       Memcpy_02007EA8          ; 0207F3BC b922feeb
	mov      r0, r6                   ; 0207F3C0 0600a0e1
	mov      r1, r5                   ; 0207F3C4 0510a0e1
	mov      r2, r4                   ; 0207F3C8 0420a0e1
	bl       Sub_0207F2EC             ; 0207F3CC c6ffffeb
	pop      {r4, r5, r6, pc}         ; 0207F3D0 7080bde8
	.word    0x000004FF          ; 0207F3D4


Sub_0207F3D8::
; General logic (not yet identified)
; arm at 0x0207F3D8, 0x3C bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207F3D8 38402de9
	ldr      r4, [pc, #0x24]          ; 0207F3DC 24409fe5
	mov      r5, #0                   ; 0207F3E0 0050a0e3
	ldr      r0, [pc, #0x20]          ; 0207F3E4 20009fe5
	mov      r1, r5                   ; 0207F3E8 0510a0e1
	mov      r2, r4                   ; 0207F3EC 0420a0e1
	bl       MiCpuFill8               ; 0207F3F0 e422feeb
	ldr      r0, [pc, #0x14]          ; 0207F3F4 14009fe5
	mov      r1, r5                   ; 0207F3F8 0510a0e1
	mov      r2, r4                   ; 0207F3FC 0420a0e1
	bl       MiCpuFill8               ; 0207F400 e022feeb
	pop      {r3, r4, r5, pc}         ; 0207F404 3880bde8
	.word    0x00001204          ; 0207F408
	.word    0x0221E01C          ; 0207F40C
	.word    0x0221CE18          ; 0207F410


Sub_0207F414::
; General logic (not yet identified)
; arm at 0x0207F414, 0xFC bytes
; calls: Sub_0207B4D4, Sub_020045EC, Sub_02004664
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0207F414 08402de9
	ldr      r0, [pc, #0xd4]          ; 0207F418 d4009fe5
	ldrh     r0, [r0]                 ; 0207F41C b000d0e1
	tst      r0, #1                   ; 0207F420 010010e3
	beq      .loc_0207F43C            ; 0207F424 0400000a
	ldr      r2, [pc, #0xc8]          ; 0207F428 c8209fe5
	mov      r0, #0xe                 ; 0207F42C 0e00a0e3
	mov      r1, #0                   ; 0207F430 0010a0e3
	mov      r3, #0x200               ; 0207F434 023ca0e3
	bl       Sub_0207B4D4             ; 0207F438 25f0ffeb
.loc_0207F43C:
	ldr      r0, [pc, #0xb0]          ; 0207F43C b0009fe5
	ldrh     r0, [r0]                 ; 0207F440 b000d0e1
	tst      r0, #2                   ; 0207F444 020010e3
	beq      .loc_0207F470            ; 0207F448 0800000a
	bl       Sub_020045EC             ; 0207F44C 6614feeb
	movs     r3, r0                   ; 0207F450 0030b0e1
	beq      .loc_0207F470            ; 0207F454 0500000a
	ldr      r2, [pc, #0x9c]          ; 0207F458 9c209fe5
	cmp      r3, #0x1000              ; 0207F45C 010a53e3
	movhi    r3, #0x1000              ; 0207F460 013aa083
	mov      r0, #0x10                ; 0207F464 1000a0e3
	mov      r1, #0                   ; 0207F468 0010a0e3
	bl       Sub_0207B4D4             ; 0207F46C 18f0ffeb
.loc_0207F470:
	ldr      r2, [pc, #0x7c]          ; 0207F470 7c209fe5
	ldr      r0, [pc, #0x84]          ; 0207F474 84009fe5
	ldrh     r3, [r2]                 ; 0207F478 b030d2e1
	ldr      r1, [pc, #0x80]          ; 0207F47C 80109fe5
	and      r0, r3, r0               ; 0207F480 000003e0
	strh     r0, [r2]                 ; 0207F484 b000c2e1
	ldrh     r0, [r1]                 ; 0207F488 b000d1e1
	tst      r0, #1                   ; 0207F48C 010010e3
	beq      .loc_0207F4A8            ; 0207F490 0400000a
	ldr      r2, [pc, #0x6c]          ; 0207F494 6c209fe5
	mov      r0, #0x1e                ; 0207F498 1e00a0e3
	mov      r1, #0                   ; 0207F49C 0010a0e3
	mov      r3, #0x200               ; 0207F4A0 023ca0e3
	bl       Sub_0207B4D4             ; 0207F4A4 0af0ffeb
.loc_0207F4A8:
	ldr      r0, [pc, #0x54]          ; 0207F4A8 54009fe5
	ldrh     r0, [r0]                 ; 0207F4AC b000d0e1
	tst      r0, #2                   ; 0207F4B0 020010e3
	beq      .loc_0207F4DC            ; 0207F4B4 0800000a
	bl       Sub_02004664             ; 0207F4B8 6914feeb
	movs     r3, r0                   ; 0207F4BC 0030b0e1
	beq      .loc_0207F4DC            ; 0207F4C0 0500000a
	ldr      r2, [pc, #0x40]          ; 0207F4C4 40209fe5
	cmp      r3, #0x1000              ; 0207F4C8 010a53e3
	movhi    r3, #0x1000              ; 0207F4CC 013aa083
	mov      r0, #0x20                ; 0207F4D0 2000a0e3
	mov      r1, #0                   ; 0207F4D4 0010a0e3
	bl       Sub_0207B4D4             ; 0207F4D8 fdefffeb
.loc_0207F4DC:
	ldr      r1, [pc, #0x20]          ; 0207F4DC 20109fe5
	ldr      r0, [pc, #0x18]          ; 0207F4E0 18009fe5
	ldrh     r2, [r1]                 ; 0207F4E4 b020d1e1
	and      r0, r2, r0               ; 0207F4E8 000002e0
	strh     r0, [r1]                 ; 0207F4EC b000c1e1
	pop      {r3, pc}                 ; 0207F4F0 0880bde8
	.word    0x0221F21C          ; 0207F4F4
	.word    0x0221E01C          ; 0207F4F8
	.word    0x0221E21C          ; 0207F4FC
	.word    0x0000FFFC          ; 0207F500
	.word    0x0221E018          ; 0207F504
	.word    0x0221CE18          ; 0207F508
	.word    0x0221D018          ; 0207F50C


ObjSub_0207F510::
; General logic (not yet identified)
; arm at 0x0207F510, 0xA8 bytes
; calls: ObjSub_0207F700, ObjSub_0207F7D4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0207F510 08402de9
	cmp      r0, #0                   ; 0207F514 000050e3
	ldreq    r0, [pc, #0x90]          ; 0207F518 90009f05
	beq      .loc_0207F534            ; 0207F51C 0400000a
	cmp      r0, #1                   ; 0207F520 010050e3
	ldreq    r0, [pc, #0x88]          ; 0207F524 88009f05
	beq      .loc_0207F534            ; 0207F528 0100000a
	mvn      r0, #0                   ; 0207F52C 0000e0e3
	pop      {r3, pc}                 ; 0207F530 0880bde8
.loc_0207F534:
	ldr      ip, [r3]                 ; 0207F534 00c093e5
	cmp      ip, #3                   ; 0207F538 03005ce3
	bne      .loc_0207F558            ; 0207F53C 0500001a
	cmp      r1, #0x10                ; 0207F540 100051e3
	mvnhs    r0, #0                   ; 0207F544 0000e023
	pophs    {r3, pc}                 ; 0207F548 0880bd28
	cmp      r2, #0                   ; 0207F54C 000052e3
	movne    r2, #0                   ; 0207F550 0020a013
	b        .loc_0207F590            ; 0207F554 0d0000ea
.loc_0207F558:
	cmp      ip, #4                   ; 0207F558 04005ce3
	bne      .loc_0207F588            ; 0207F55C 0900001a
	ldr      ip, [r3, #4]             ; 0207F560 04c093e5
	cmp      ip, #0                   ; 0207F564 00005ce3
	mvneq    r0, #0                   ; 0207F568 0000e003
	popeq    {r3, pc}                 ; 0207F56C 0880bd08
	cmp      r1, #8                   ; 0207F570 080051e3
	mvnhs    r0, #0                   ; 0207F574 0000e023
	pophs    {r3, pc}                 ; 0207F578 0880bd28
	cmp      r2, #0x10                ; 0207F57C 100052e3
	movhs    r2, #0                   ; 0207F580 0020a023
	b        .loc_0207F590            ; 0207F584 010000ea
.loc_0207F588:
	mvn      r0, #0                   ; 0207F588 0000e0e3
	pop      {r3, pc}                 ; 0207F58C 0880bde8
.loc_0207F590:
	ldr      ip, [sp, #8]             ; 0207F590 08c09de5
	cmp      ip, #0                   ; 0207F594 00005ce3
	bne      .loc_0207F5A4            ; 0207F598 0100001a
	bl       ObjSub_0207F700          ; 0207F59C 570000eb
	pop      {r3, pc}                 ; 0207F5A0 0880bde8
.loc_0207F5A4:
	str      ip, [sp]                 ; 0207F5A4 00c08de5
	bl       ObjSub_0207F7D4          ; 0207F5A8 890000eb
	pop      {r3, pc}                 ; 0207F5AC 0880bde8
	.word    0x0221E01C          ; 0207F5B0
	.word    0x0221CE18          ; 0207F5B4


ObjSub_0207F5B8::
; Leaf function (calls nothing)
; arm at 0x0207F5B8, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r1]                 ; 0207F5B8 001091e5
	cmp      r1, #3                   ; 0207F5BC 030051e3
	lsleq    r0, r0, #5               ; 0207F5C0 8002a001
	bxeq     lr                       ; 0207F5C4 1eff2f01
	lsl      r0, r0, #9               ; 0207F5C8 8004a0e1
	cmp      r1, #4                   ; 0207F5CC 040051e3
	mvnne    r0, #0                   ; 0207F5D0 0000e013
	bx       lr                       ; 0207F5D4 1eff2fe1


Sub_0207F5D8::
; General logic (not yet identified)
; arm at 0x0207F5D8, 0x34 bytes
; calls: Sub_0207F904
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0207F5D8 08402de9
	cmp      r0, #0                   ; 0207F5DC 000050e3
	bne      .loc_0207F5F0            ; 0207F5E0 0200001a
	ldr      r0, [pc, #0x18]          ; 0207F5E4 18009fe5
	bl       Sub_0207F904             ; 0207F5E8 c50000eb
	pop      {r3, pc}                 ; 0207F5EC 0880bde8
.loc_0207F5F0:
	cmp      r0, #1                   ; 0207F5F0 010050e3
	popne    {r3, pc}                 ; 0207F5F4 0880bd18
	ldr      r0, [pc, #8]             ; 0207F5F8 08009fe5
	bl       Sub_0207F904             ; 0207F5FC c00000eb
	pop      {r3, pc}                 ; 0207F600 0880bde8
	.word    0x0221E01C          ; 0207F604
	.word    0x0221CE18          ; 0207F608


Sub_0207F60C::
; General logic (not yet identified)
; arm at 0x0207F60C, 0x34 bytes
; calls: Sub_0207F95C
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 0207F60C 08402de9
	cmp      r0, #0                   ; 0207F610 000050e3
	bne      .loc_0207F624            ; 0207F614 0200001a
	ldr      r0, [pc, #0x18]          ; 0207F618 18009fe5
	bl       Sub_0207F95C             ; 0207F61C ce0000eb
	pop      {r3, pc}                 ; 0207F620 0880bde8
.loc_0207F624:
	cmp      r0, #1                   ; 0207F624 010050e3
	popne    {r3, pc}                 ; 0207F628 0880bd18
	ldr      r0, [pc, #8]             ; 0207F62C 08009fe5
	bl       Sub_0207F95C             ; 0207F630 c90000eb
	pop      {r3, pc}                 ; 0207F634 0880bde8
	.word    0x0221E01C          ; 0207F638
	.word    0x0221CE18          ; 0207F63C


PaletteGetPtr::
; Leaf function (calls nothing)
; arm at 0x0207F640, 0x2C bytes
; called from 3 known site(s)
	.arm
	cmp      r0, #0                   ; 0207F640 000050e3
	ldreq    r0, [pc, #0x18]          ; 0207F644 18009f05
	addeq    r0, r0, r1, lsl #1       ; 0207F648 81008000
	bxeq     lr                       ; 0207F64C 1eff2f01
	cmp      r0, #1                   ; 0207F650 010050e3
	ldreq    r0, [pc, #0xc]           ; 0207F654 0c009f05
	addeq    r0, r0, r1, lsl #1       ; 0207F658 81008000
	movne    r0, #0                   ; 0207F65C 0000a013
	bx       lr                       ; 0207F660 1eff2fe1
	.word    0x0221E01C          ; 0207F664
	.word    0x0221CE18          ; 0207F668


PaletteMarkChanged::
; General logic (not yet identified)
; arm at 0x0207F66C, 0x34 bytes
; calls: Sub_0207F8C8
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0207F66C 08402de9
	mov      r3, #0                   ; 0207F670 0030a0e3
	cmp      r0, #0                   ; 0207F674 000050e3
	ldreq    r3, [pc, #0x18]          ; 0207F678 18309f05
	cmp      r0, #1                   ; 0207F67C 010050e3
	ldreq    r3, [pc, #0x14]          ; 0207F680 14309f05
	cmp      r3, #0                   ; 0207F684 000053e3
	popeq    {r3, pc}                 ; 0207F688 0880bd08
	mov      r0, r3                   ; 0207F68C 0300a0e1
	bl       Sub_0207F8C8             ; 0207F690 8c0000eb
	pop      {r3, pc}                 ; 0207F694 0880bde8
	.word    0x0221E01C          ; 0207F698
	.word    0x0221CE18          ; 0207F69C


ObjSub_0207F6A0::
; Contains a loop
; arm at 0x0207F6A0, 0x60 bytes
; calls: Memcpy_0207ECD8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207F6A0 f8402de9
	mov      r7, r1                   ; 0207F6A4 0170a0e1
	cmp      r0, #3                   ; 0207F6A8 030050e3
	mov      r6, r2                   ; 0207F6AC 0260a0e1
	lsleq    r0, r7, #4               ; 0207F6B0 0702a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0207F6B4 f880bd08
	cmp      r0, #4                   ; 0207F6B8 040050e3
	bne      .loc_0207F6F8            ; 0207F6BC 0d00001a
	mov      r5, #0                   ; 0207F6C0 0050a0e3
	mov      r4, r5                   ; 0207F6C4 0540a0e1
	cmp      r7, #0                   ; 0207F6C8 000057e3
	ble      .loc_0207F6F0            ; 0207F6CC 070000da
.loc_0207F6D0:
	add      r0, r6, r4, lsl #9       ; 0207F6D0 840486e0
	bl       Memcpy_0207ECD8          ; 0207F6D4 7ffdffeb
	cmp      r0, #0x10                ; 0207F6D8 100050e3
	add      r5, r5, r0               ; 0207F6DC 005085e0
	blt      .loc_0207F6F0            ; 0207F6E0 020000ba
	add      r4, r4, #1               ; 0207F6E4 014084e2
	cmp      r4, r7                   ; 0207F6E8 070054e1
	blt      .loc_0207F6D0            ; 0207F6EC f7ffffba
.loc_0207F6F0:
	lsl      r0, r5, #4               ; 0207F6F0 0502a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0207F6F4 f880bde8
.loc_0207F6F8:
	mov      r0, #0                   ; 0207F6F8 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0207F6FC f880bde8


ObjSub_0207F700::
; Contains a loop
; arm at 0x0207F700, 0xD4 bytes
; calls: ObjSub_0207F6A0, Memcpy_02007EA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207F700 f84f2de9
	mov      r7, r3                   ; 0207F704 0370a0e1
	ldr      r3, [r7]                 ; 0207F708 003097e5
	mov      sl, r0                   ; 0207F70C 00a0a0e1
	mov      sb, r1                   ; 0207F710 0190a0e1
	mov      r8, r2                   ; 0207F714 0280a0e1
	cmp      r3, #3                   ; 0207F718 030053e3
	ldr      r0, [r7, #8]             ; 0207F71C 080097e5
	bne      .loc_0207F760            ; 0207F720 0e00001a
	ldr      r2, [r7, #0xc]           ; 0207F724 0c2097e5
	lsr      r1, r0, #5               ; 0207F728 a012a0e1
	mov      r0, #3                   ; 0207F72C 0300a0e3
	bl       ObjSub_0207F6A0          ; 0207F730 daffffeb
	mov      r2, r0                   ; 0207F734 0020a0e1
	ldr      r0, [r7, #0xc]           ; 0207F738 0c0097e5
	add      r1, sl, sb, lsl #5       ; 0207F73C 89128ae0
	lsl      r2, r2, #1               ; 0207F740 8220a0e1
	bl       Memcpy_02007EA8          ; 0207F744 d721feeb
	add      r1, sl, #0x1200          ; 0207F748 121c8ae2
	ldrh     r2, [r1]                 ; 0207F74C b020d1e1
	lsl      r0, sb, #5               ; 0207F750 8902a0e1
	orr      r2, r2, #1               ; 0207F754 012082e3
	strh     r2, [r1]                 ; 0207F758 b020c1e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207F75C f88fbde8
.loc_0207F760:
	lsr      r4, r0, #9               ; 0207F760 a044a0e1
	mov      r5, #0                   ; 0207F764 0050a0e3
	cmp      r4, #0                   ; 0207F768 000054e3
	ble      .loc_0207F7BC            ; 0207F76C 120000da
	mov      fp, #1                   ; 0207F770 01b0a0e3
.loc_0207F774:
	ldr      r1, [r7, #0xc]           ; 0207F774 0c1097e5
	ldr      r0, [r7]                 ; 0207F778 000097e5
	add      r6, r1, r5, lsl #8       ; 0207F77C 056481e0
	mov      r1, fp                   ; 0207F780 0b10a0e1
	mov      r2, r6                   ; 0207F784 0620a0e1
	bl       ObjSub_0207F6A0          ; 0207F788 c4ffffeb
	mov      r2, r0                   ; 0207F78C 0020a0e1
	add      r0, sb, r5               ; 0207F790 050089e0
	lsl      r0, r0, #8               ; 0207F794 0004a0e1
	add      r0, r0, #0x100           ; 0207F798 010c80e2
	add      r1, r0, r8, lsl #4       ; 0207F79C 081280e0
	mov      r0, r6                   ; 0207F7A0 0600a0e1
	add      r1, sl, r1, lsl #1       ; 0207F7A4 81108ae0
	lsl      r2, r2, #1               ; 0207F7A8 8220a0e1
	bl       Memcpy_02007EA8          ; 0207F7AC bd21feeb
	add      r5, r5, #1               ; 0207F7B0 015085e2
	cmp      r5, r4                   ; 0207F7B4 040055e1
	blt      .loc_0207F774            ; 0207F7B8 edffffba
.loc_0207F7BC:
	add      r1, sl, #0x1200          ; 0207F7BC 121c8ae2
	ldrh     r2, [r1]                 ; 0207F7C0 b020d1e1
	lsl      r0, sb, #9               ; 0207F7C4 8904a0e1
	orr      r2, r2, #2               ; 0207F7C8 022082e3
	strh     r2, [r1]                 ; 0207F7CC b020c1e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207F7D0 f88fbde8


ObjSub_0207F7D4::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207F7D4, 0xF4 bytes
; calls: ObjSub_0207F6A0, Memcpy_02007EA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207F7D4 f84f2de9
	sub      sp, sp, #8               ; 0207F7D8 08d04de2
	mov      fp, r3                   ; 0207F7DC 03b0a0e1
	ldr      r3, [fp]                 ; 0207F7E0 00309be5
	mov      sl, r0                   ; 0207F7E4 00a0a0e1
	ldr      r8, [sp, #0x30]          ; 0207F7E8 30809de5
	mov      sb, r1                   ; 0207F7EC 0190a0e1
	mov      r0, #0x10                ; 0207F7F0 1000a0e3
	cmp      r3, #3                   ; 0207F7F4 030053e3
	movne    r0, #0x100               ; 0207F7F8 010ca013
	ldrh     r1, [r8]                 ; 0207F7FC b010d8e1
	lsl      r0, r0, #1               ; 0207F800 8000a0e1
	str      r2, [sp]                 ; 0207F804 00208de5
	str      r0, [sp, #4]             ; 0207F808 04008de5
	mov      r6, #0                   ; 0207F80C 0060a0e3
	cmp      r1, #0                   ; 0207F810 000051e3
	ble      .loc_0207F89C            ; 0207F814 200000da
.loc_0207F818:
	ldr      r0, [sp, #4]             ; 0207F818 04009de5
	ldr      r1, [r8, #4]             ; 0207F81C 041098e5
	mul      r4, r6, r0               ; 0207F820 960004e0
	ldr      r0, [fp]                 ; 0207F824 00009be5
	ldr      r5, [fp, #0xc]           ; 0207F828 0c509be5
	cmp      r0, #3                   ; 0207F82C 030050e3
	lsl      r0, r6, #1               ; 0207F830 8600a0e1
	ldrh     r7, [r1, r0]             ; 0207F834 b07091e1
	mov      r1, #1                   ; 0207F838 0110a0e3
	bne      .loc_0207F858            ; 0207F83C 0500001a
	mov      r0, #3                   ; 0207F840 0300a0e3
	add      r2, r5, r4               ; 0207F844 042085e0
	bl       ObjSub_0207F6A0          ; 0207F848 94ffffeb
	add      r1, sb, r7               ; 0207F84C 071089e0
	add      r1, sl, r1, lsl #5       ; 0207F850 81128ae0
	b        .loc_0207F87C            ; 0207F854 080000ea
.loc_0207F858:
	mov      r0, #4                   ; 0207F858 0400a0e3
	add      r2, r5, r4               ; 0207F85C 042085e0
	bl       ObjSub_0207F6A0          ; 0207F860 8effffeb
	add      r1, sb, r7               ; 0207F864 071089e0
	lsl      r1, r1, #8               ; 0207F868 0114a0e1
	add      r2, r1, #0x100           ; 0207F86C 012c81e2
	ldr      r1, [sp]                 ; 0207F870 00109de5
	add      r1, r2, r1, lsl #4       ; 0207F874 011282e0
	add      r1, sl, r1, lsl #1       ; 0207F878 81108ae0
.loc_0207F87C:
	mov      r2, r0                   ; 0207F87C 0020a0e1
	add      r0, r5, r4               ; 0207F880 040085e0
	lsl      r2, r2, #1               ; 0207F884 8220a0e1
	bl       Memcpy_02007EA8          ; 0207F888 8621feeb
	ldrh     r0, [r8]                 ; 0207F88C b000d8e1
	add      r6, r6, #1               ; 0207F890 016086e2
	cmp      r6, r0                   ; 0207F894 000056e1
	blt      .loc_0207F818            ; 0207F898 deffffba
.loc_0207F89C:
	add      r1, sl, #0x1200          ; 0207F89C 121c8ae2
	ldrh     r2, [r1]                 ; 0207F8A0 b020d1e1
	ldr      r0, [fp]                 ; 0207F8A4 00009be5
	cmp      r0, #3                   ; 0207F8A8 030050e3
	lsleq    r0, sb, #5               ; 0207F8AC 8902a001
	orreq    r2, r2, #1               ; 0207F8B0 01208203
	lslne    r0, sb, #9               ; 0207F8B4 8904a011
	orrne    r2, r2, #2               ; 0207F8B8 02208213
	strh     r2, [r1]                 ; 0207F8BC b020c1e1
	add      sp, sp, #8               ; 0207F8C0 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207F8C4 f88fbde8


Sub_0207F8C8::
; Leaf function (calls nothing)
; arm at 0x0207F8C8, 0x3C bytes
; called from 3 known site(s)
	.arm
	cmp      r1, #0x100               ; 0207F8C8 010c51e3
	mov      r3, #1                   ; 0207F8CC 0130a0e3
	movge    r3, #2                   ; 0207F8D0 0230a0a3
	add      r1, r1, r2               ; 0207F8D4 021081e0
	cmp      r1, #0x100               ; 0207F8D8 010c51e3
	mov      ip, #1                   ; 0207F8DC 01c0a0e3
	add      r1, r0, #0x1200          ; 0207F8E0 121c80e2
	orr      r3, r3, #0               ; 0207F8E4 003083e3
	movge    ip, #2                   ; 0207F8E8 02c0a0a3
	orr      r0, r3, ip               ; 0207F8EC 0c0083e1
	ldrh     r2, [r1]                 ; 0207F8F0 b020d1e1
	lsl      r0, r0, #0x10            ; 0207F8F4 0008a0e1
	orr      r0, r2, r0, lsr #16      ; 0207F8F8 200882e1
	strh     r0, [r1]                 ; 0207F8FC b000c1e1
	bx       lr                       ; 0207F900 1eff2fe1


Sub_0207F904::
; General logic (not yet identified)
; arm at 0x0207F904, 0x58 bytes
; calls: Memset_02007E90, Sub_0207F8C8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207F904 70402de9
	movs     r5, r1                   ; 0207F908 0150b0e1
	movmi    r5, #0                   ; 0207F90C 0050a043
	cmp      r5, #0x900               ; 0207F910 090c55e3
	ldrge    r5, [pc, #0x3c]          ; 0207F914 3c509fa5
	mov      r6, r0                   ; 0207F918 0060a0e1
	mov      r4, r2                   ; 0207F91C 0240a0e1
	adds     r0, r5, r4               ; 0207F920 040095e0
	movmi    r4, #0                   ; 0207F924 0040a043
	add      r0, r5, r4               ; 0207F928 040085e0
	cmp      r0, #0x900               ; 0207F92C 090c50e3
	rsbge    r4, r5, #0x900           ; 0207F930 094c65a2
	mov      r0, r3                   ; 0207F934 0300a0e1
	add      r1, r6, r5, lsl #1       ; 0207F938 851086e0
	lsl      r2, r4, #1               ; 0207F93C 8420a0e1
	bl       Memset_02007E90          ; 0207F940 5221feeb
	mov      r0, r6                   ; 0207F944 0600a0e1
	mov      r1, r5                   ; 0207F948 0510a0e1
	mov      r2, r4                   ; 0207F94C 0420a0e1
	bl       Sub_0207F8C8             ; 0207F950 dcffffeb
	pop      {r4, r5, r6, pc}         ; 0207F954 7080bde8
	.word    0x000008FF          ; 0207F958


Sub_0207F95C::
; General logic (not yet identified)
; arm at 0x0207F95C, 0x58 bytes
; calls: Memcpy_02007EA8, Sub_0207F8C8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207F95C 70402de9
	movs     r5, r1                   ; 0207F960 0150b0e1
	movmi    r5, #0                   ; 0207F964 0050a043
	cmp      r5, #0x900               ; 0207F968 090c55e3
	ldrge    r5, [pc, #0x3c]          ; 0207F96C 3c509fa5
	mov      r6, r0                   ; 0207F970 0060a0e1
	mov      r4, r2                   ; 0207F974 0240a0e1
	adds     r0, r5, r4               ; 0207F978 040095e0
	movmi    r4, #0                   ; 0207F97C 0040a043
	add      r0, r5, r4               ; 0207F980 040085e0
	cmp      r0, #0x900               ; 0207F984 090c50e3
	rsbge    r4, r5, #0x900           ; 0207F988 094c65a2
	mov      r0, r3                   ; 0207F98C 0300a0e1
	add      r1, r6, r5, lsl #1       ; 0207F990 851086e0
	lsl      r2, r4, #1               ; 0207F994 8420a0e1
	bl       Memcpy_02007EA8          ; 0207F998 4221feeb
	mov      r0, r6                   ; 0207F99C 0600a0e1
	mov      r1, r5                   ; 0207F9A0 0510a0e1
	mov      r2, r4                   ; 0207F9A4 0420a0e1
	bl       Sub_0207F8C8             ; 0207F9A8 c6ffffeb
	pop      {r4, r5, r6, pc}         ; 0207F9AC 7080bde8
	.word    0x000008FF          ; 0207F9B0


ObjSub_0207F9B4::
; General logic (not yet identified)
; arm at 0x0207F9B4, 0x64 bytes
; calls: ObjSub_0207EC3C, ObjSub_0207FA18, ObjSub_0207FA3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207F9B4 f8402de9
	mov      r7, r0                   ; 0207F9B8 0070a0e1
	mov      r6, r1                   ; 0207F9BC 0160a0e1
	mov      r5, r2                   ; 0207F9C0 0250a0e1
	lsl      r2, r7, #0x10            ; 0207F9C4 0728a0e1
	mov      r0, r6                   ; 0207F9C8 0600a0e1
	mov      r1, r5                   ; 0207F9CC 0510a0e1
	lsr      r4, r2, #0xd             ; 0207F9D0 a246a0e1
	bl       ObjSub_0207EC3C          ; 0207F9D4 98fcffeb
	mov      r1, #0x10000             ; 0207F9D8 0118a0e3
	rsb      r1, r1, #0               ; 0207F9DC 001061e2
	and      r2, r7, r1               ; 0207F9E0 012007e0
	lsr      r2, r2, #0x10            ; 0207F9E4 2228a0e1
	cmp      r0, r2, lsl #3           ; 0207F9E8 820150e1
	asrhi    r0, r1, #0x10            ; 0207F9EC 4108a081
	pophi    {r3, r4, r5, r6, r7, pc} ; 0207F9F0 f880bd88
	cmp      r5, #0                   ; 0207F9F4 000055e3
	mov      r0, r4                   ; 0207F9F8 0400a0e1
	mov      r1, r6                   ; 0207F9FC 0610a0e1
	bne      .loc_0207FA0C            ; 0207FA00 0100001a
	bl       ObjSub_0207FA18          ; 0207FA04 030000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0207FA08 f880bde8
.loc_0207FA0C:
	mov      r2, r5                   ; 0207FA0C 0520a0e1
	bl       ObjSub_0207FA3C          ; 0207FA10 090000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0207FA14 f880bde8


ObjSub_0207FA18::
; General logic (not yet identified)
; arm at 0x0207FA18, 0x24 bytes
; calls: Sub_0207B4D4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0207FA18 10402de9
	mov      r4, r0                   ; 0207FA1C 0040a0e1
	ldr      r2, [r1, #0xc]           ; 0207FA20 0c2091e5
	ldr      r3, [r1, #8]             ; 0207FA24 083091e5
	mov      r1, r4                   ; 0207FA28 0410a0e1
	mov      r0, #1                   ; 0207FA2C 0100a0e3
	bl       Sub_0207B4D4             ; 0207FA30 a7eeffeb
	mov      r0, r4                   ; 0207FA34 0400a0e1
	pop      {r4, pc}                 ; 0207FA38 1080bde8


ObjSub_0207FA3C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207FA3C, 0x74 bytes
; calls: Sub_0207B4D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0207FA3C f8432de9
	mov      r8, r1                   ; 0207FA40 0180a0e1
	ldr      r1, [r8]                 ; 0207FA44 001098e5
	mov      r7, r2                   ; 0207FA48 0270a0e1
	mov      sb, r0                   ; 0207FA4C 0090a0e1
	cmp      r1, #3                   ; 0207FA50 030051e3
	moveq    r1, #0x10                ; 0207FA54 1010a003
	movne    r1, #0x100               ; 0207FA58 011ca013
	ldrh     r0, [r7]                 ; 0207FA5C b000d7e1
	lsl      r6, r1, #1               ; 0207FA60 8160a0e1
	mov      r5, #0                   ; 0207FA64 0050a0e3
	cmp      r0, #0                   ; 0207FA68 000050e3
	ble      .loc_0207FAA8            ; 0207FA6C 0d0000da
	mov      r4, #1                   ; 0207FA70 0140a0e3
.loc_0207FA74:
	ldr      r1, [r7, #4]             ; 0207FA74 041097e5
	lsl      r0, r5, #1               ; 0207FA78 8500a0e1
	ldrh     r3, [r1, r0]             ; 0207FA7C b03091e1
	ldr      r2, [r8, #0xc]           ; 0207FA80 0c2098e5
	mov      r0, r4                   ; 0207FA84 0400a0e1
	mla      r1, r3, r6, sb           ; 0207FA88 939621e0
	mla      r2, r5, r6, r2           ; 0207FA8C 952622e0
	mov      r3, r6                   ; 0207FA90 0630a0e1
	bl       Sub_0207B4D4             ; 0207FA94 8eeeffeb
	ldrh     r0, [r7]                 ; 0207FA98 b000d7e1
	add      r5, r5, #1               ; 0207FA9C 015085e2
	cmp      r5, r0                   ; 0207FAA0 000055e1
	blt      .loc_0207FA74            ; 0207FAA4 f2ffffba
.loc_0207FAA8:
	mov      r0, sb                   ; 0207FAA8 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207FAAC f883bde8


Sub_0207FAB0::
; General logic (not yet identified)
; arm at 0x0207FAB0, 0x24 bytes
; calls: Display_0208013C, Sub_0207F3D8, Sub_0207ED24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0207FAB0 08402de9
	bl       Display_0208013C         ; 0207FAB4 a00100eb
	bl       Sub_0207F3D8             ; 0207FAB8 46feffeb
	bl       Sub_0207ED24             ; 0207FABC 98fcffeb
	ldr      r0, [pc, #8]             ; 0207FAC0 08009fe5
	mov      r1, #0                   ; 0207FAC4 0010a0e3
	str      r1, [r0]                 ; 0207FAC8 001080e5
	pop      {r3, pc}                 ; 0207FACC 0880bde8
	.word    0x0221F220          ; 0207FAD0


Memcpy_0207FAD4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0207FAD4, 0x7C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207FAD4 f8402de9
	mov      r5, #0                   ; 0207FAD8 0050a0e3
	cmp      r5, #2                   ; 0207FADC 020055e3
	popge    {r3, r4, r5, r6, r7, pc} ; 0207FAE0 f880bda8
	ldr      lr, [pc, #0x60]          ; 0207FAE4 60e09fe5
	mov      r3, r5                   ; 0207FAE8 0530a0e1
	mov      r2, #0x1000              ; 0207FAEC 012aa0e3
	mov      r4, r5                   ; 0207FAF0 0540a0e1
	mov      r0, #0x1c                ; 0207FAF4 1c00a0e3
	mov      r1, #0x8c                ; 0207FAF8 8c10a0e3
.loc_0207FAFC:
	mov      r6, r4                   ; 0207FAFC 0460a0e1
	cmp      r4, #5                   ; 0207FB00 050054e3
	bge      .loc_0207FB3C            ; 0207FB04 0c0000aa
	mla      r7, r5, r1, lr           ; 0207FB08 95e127e0
.loc_0207FB0C:
	mul      ip, r6, r0               ; 0207FB0C 96000ce0
	str      r3, [r7, ip]             ; 0207FB10 0c3087e7
	add      ip, r7, ip               ; 0207FB14 0cc087e0
	str      r3, [ip, #4]             ; 0207FB18 04308ce5
	str      r3, [ip, #8]             ; 0207FB1C 08308ce5
	str      r3, [ip, #0xc]           ; 0207FB20 0c308ce5
	str      r3, [ip, #0x10]          ; 0207FB24 10308ce5
	str      r2, [ip, #0x14]          ; 0207FB28 14208ce5
	add      r6, r6, #1               ; 0207FB2C 016086e2
	str      r2, [ip, #0x18]          ; 0207FB30 18208ce5
	cmp      r6, #5                   ; 0207FB34 050056e3
	blt      .loc_0207FB0C            ; 0207FB38 f3ffffba
.loc_0207FB3C:
	add      r5, r5, #1               ; 0207FB3C 015085e2
	cmp      r5, #2                   ; 0207FB40 020055e3
	blt      .loc_0207FAFC            ; 0207FB44 ecffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0207FB48 f880bde8
	.word    0x0221F26C          ; 0207FB4C


BgSetScroll::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0207FB50, 0x38 bytes
; called from 25 known site(s)
	.arm
	push     {r4, lr}                 ; 0207FB50 10402de9
	mov      lr, #0x8c                ; 0207FB54 8ce0a0e3
	mov      ip, #0x1c                ; 0207FB58 1cc0a0e3
	mul      r4, r0, lr               ; 0207FB5C 900e04e0
	ldr      lr, [pc, #0x18]          ; 0207FB60 18e09fe5
	ldr      r0, [pc, #0x18]          ; 0207FB64 18009fe5
	mul      ip, r1, ip               ; 0207FB68 910c0ce0
	add      r1, lr, r4               ; 0207FB6C 04108ee0
	str      r2, [ip, r1]             ; 0207FB70 01208ce7
	add      r0, r0, r4               ; 0207FB74 040080e0
	str      r3, [ip, r0]             ; 0207FB78 00308ce7
	pop      {r4, pc}                 ; 0207FB7C 1080bde8
	.word    0x0221F26C          ; 0207FB80
	.word    0x0221F270          ; 0207FB84


Sub_0207FB88::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0207FB88, 0x58 bytes
; called from 9 known site(s)
	.arm
	push     {r4, lr}                 ; 0207FB88 10402de9
	cmp      r2, #0                   ; 0207FB8C 000052e3
	beq      .loc_0207FBB0            ; 0207FB90 0600000a
	ldr      r4, [pc, #0x3c]          ; 0207FB94 3c409fe5
	mov      ip, #0x8c                ; 0207FB98 8cc0a0e3
	mov      lr, #0x1c                ; 0207FB9C 1ce0a0e3
	mul      lr, r1, lr               ; 0207FBA0 910e0ee0
	mla      ip, r0, ip, r4           ; 0207FBA4 904c2ce0
	ldr      ip, [lr, ip]             ; 0207FBA8 0cc09ee7
	str      ip, [r2]                 ; 0207FBAC 00c082e5
.loc_0207FBB0:
	cmp      r3, #0                   ; 0207FBB0 000053e3
	popeq    {r4, pc}                 ; 0207FBB4 1080bd08
	ldr      lr, [pc, #0x1c]          ; 0207FBB8 1ce09fe5
	mov      r2, #0x8c                ; 0207FBBC 8c20a0e3
	mov      ip, #0x1c                ; 0207FBC0 1cc0a0e3
	mul      ip, r1, ip               ; 0207FBC4 910c0ce0
	mla      r1, r0, r2, lr           ; 0207FBC8 90e221e0
	ldr      r0, [ip, r1]             ; 0207FBCC 01009ce7
	str      r0, [r3]                 ; 0207FBD0 000083e5
	pop      {r4, pc}                 ; 0207FBD4 1080bde8
	.word    0x0221F26C          ; 0207FBD8
	.word    0x0221F270          ; 0207FBDC


Sub_0207FBE0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0207FBE0, 0x4C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207FBE0 38402de9
	mov      lr, #0x8c                ; 0207FBE4 8ce0a0e3
	mov      ip, #0x1c                ; 0207FBE8 1cc0a0e3
	mul      r5, r0, lr               ; 0207FBEC 900e05e0
	ldr      r4, [pc, #0x28]          ; 0207FBF0 28409fe5
	ldr      lr, [pc, #0x28]          ; 0207FBF4 28e09fe5
	ldr      r0, [pc, #0x28]          ; 0207FBF8 28009fe5
	mul      ip, r1, ip               ; 0207FBFC 910c0ce0
	add      r1, r4, r5               ; 0207FC00 051084e0
	str      r2, [ip, r1]             ; 0207FC04 01208ce7
	add      r2, lr, r5               ; 0207FC08 05208ee0
	ldr      r1, [sp, #0x10]          ; 0207FC0C 10109de5
	str      r3, [ip, r2]             ; 0207FC10 02308ce7
	add      r0, r0, r5               ; 0207FC14 050080e0
	str      r1, [ip, r0]             ; 0207FC18 00108ce7
	pop      {r3, r4, r5, pc}         ; 0207FC1C 3880bde8
	.word    0x0221F274          ; 0207FC20
	.word    0x0221F278          ; 0207FC24
	.word    0x0221F27C          ; 0207FC28


Math_0207FC2C::
; Uses multiply instructions
; arm at 0x0207FC2C, 0x6C bytes, class: math
; calls: Math_020011F8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207FC2C f8402de9
	mov      r4, r0                   ; 0207FC30 0040a0e1
	cmp      r2, #0                   ; 0207FC34 000052e3
	mov      r7, r1                   ; 0207FC38 0170a0e1
	mov      r6, r3                   ; 0207FC3C 0360a0e1
	moveq    r0, #0                   ; 0207FC40 0000a003
	beq      .loc_0207FC50            ; 0207FC44 0100000a
	mov      r0, r2                   ; 0207FC48 0200a0e1
	bl       Math_020011F8            ; 0207FC4C 6905feeb
.loc_0207FC50:
	mov      r2, #0x8c                ; 0207FC50 8c20a0e3
	mul      r5, r4, r2               ; 0207FC54 940205e0
	mov      r1, #0x1c                ; 0207FC58 1c10a0e3
	mul      r4, r7, r1               ; 0207FC5C 970104e0
	ldr      r2, [pc, #0x28]          ; 0207FC60 28209fe5
	cmp      r6, #0                   ; 0207FC64 000056e3
	add      r1, r2, r5               ; 0207FC68 051082e0
	str      r0, [r4, r1]             ; 0207FC6C 010084e7
	moveq    r0, #0                   ; 0207FC70 0000a003
	beq      .loc_0207FC80            ; 0207FC74 0100000a
	mov      r0, r6                   ; 0207FC78 0600a0e1
	bl       Math_020011F8            ; 0207FC7C 5d05feeb
.loc_0207FC80:
	ldr      r1, [pc, #0xc]           ; 0207FC80 0c109fe5
	add      r1, r1, r5               ; 0207FC84 051081e0
	str      r0, [r4, r1]             ; 0207FC88 010084e7
	pop      {r3, r4, r5, r6, r7, pc} ; 0207FC8C f880bde8
	.word    0x0221F280          ; 0207FC90
	.word    0x0221F284          ; 0207FC94


BgSetPriorities::
; Leaf function (calls nothing)
; arm at 0x0207FC98, 0x120 bytes
; called from 22 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207FC98 70402de9
	sub      sp, sp, #0x10            ; 0207FC9C 10d04de2
	cmp      r1, #4                   ; 0207FCA0 040051e3
	cmpne    r2, #4                   ; 0207FCA4 04005213
	cmpne    r3, #4                   ; 0207FCA8 04005313
	ldrne    r4, [sp, #0x20]          ; 0207FCAC 20409d15
	add      lr, sp, #0               ; 0207FCB0 00e08de2
	mov      ip, #0                   ; 0207FCB4 00c0a0e3
	cmpne    r4, #4                   ; 0207FCB8 04005413
	addeq    sp, sp, #0x10            ; 0207FCBC 10d08d02
	str      ip, [lr]                 ; 0207FCC0 00c08ee5
	str      ip, [lr, #4]             ; 0207FCC4 04c08ee5
	str      ip, [lr, #8]             ; 0207FCC8 08c08ee5
	str      ip, [lr, #0xc]           ; 0207FCCC 0cc08ee5
	popeq    {r4, r5, r6, pc}         ; 0207FCD0 7080bd08
	ldr      r5, [lr, r1, lsl #2]     ; 0207FCD4 01519ee7
	add      r5, r5, #1               ; 0207FCD8 015085e2
	str      r5, [lr, r1, lsl #2]     ; 0207FCDC 01518ee7
	ldr      r5, [lr, r2, lsl #2]     ; 0207FCE0 02519ee7
	add      r5, r5, #1               ; 0207FCE4 015085e2
	str      r5, [lr, r2, lsl #2]     ; 0207FCE8 02518ee7
	ldr      r5, [lr, r3, lsl #2]     ; 0207FCEC 03519ee7
	add      r5, r5, #1               ; 0207FCF0 015085e2
	str      r5, [lr, r3, lsl #2]     ; 0207FCF4 03518ee7
	ldr      r5, [lr, r4, lsl #2]     ; 0207FCF8 04519ee7
	add      r5, r5, #1               ; 0207FCFC 015085e2
	str      r5, [lr, r4, lsl #2]     ; 0207FD00 04518ee7
	ldr      r5, [sp]                 ; 0207FD04 00509de5
	cmp      r5, #1                   ; 0207FD08 010055e3
	ldreq    r5, [sp, #4]             ; 0207FD0C 04509d05
	cmpeq    r5, #1                   ; 0207FD10 01005503
	ldreq    r5, [sp, #8]             ; 0207FD14 08509d05
	cmpeq    r5, #1                   ; 0207FD18 01005503
	ldreq    r5, [sp, #0xc]           ; 0207FD1C 0c509d05
	cmpeq    r5, #1                   ; 0207FD20 01005503
	addne    sp, sp, #0x10            ; 0207FD24 10d08d12
	popne    {r4, r5, r6, pc}         ; 0207FD28 7080bd18
	cmp      r0, #0                   ; 0207FD2C 000050e3
	bne      .loc_0207FD64            ; 0207FD30 0b00001a
	ldr      r6, [pc, #0x70]          ; 0207FD34 70609fe5
	ldr      lr, [pc, #0x70]          ; 0207FD38 70e09fe5
	str      ip, [r6, r1, lsl #2]     ; 0207FD3C 01c186e7
	ldr      r5, [lr]                 ; 0207FD40 00509ee5
	mov      ip, #1                   ; 0207FD44 01c0a0e3
	orr      r5, r5, #2               ; 0207FD48 025085e3
	str      ip, [r6, r2, lsl #2]     ; 0207FD4C 02c186e7
	mov      ip, #2                   ; 0207FD50 02c0a0e3
	str      ip, [r6, r3, lsl #2]     ; 0207FD54 03c186e7
	mov      ip, #3                   ; 0207FD58 03c0a0e3
	str      ip, [r6, r4, lsl #2]     ; 0207FD5C 04c186e7
	str      r5, [lr]                 ; 0207FD60 00508ee5
.loc_0207FD64:
	cmp      r0, #1                   ; 0207FD64 010050e3
	addne    sp, sp, #0x10            ; 0207FD68 10d08d12
	popne    {r4, r5, r6, pc}         ; 0207FD6C 7080bd18
	ldr      r0, [pc, #0x38]          ; 0207FD70 38009fe5
	ldr      r5, [pc, #0x38]          ; 0207FD74 38509fe5
	mov      lr, #0                   ; 0207FD78 00e0a0e3
	ldr      ip, [r0]                 ; 0207FD7C 00c090e5
	str      lr, [r5, r1, lsl #2]     ; 0207FD80 01e185e7
	mov      lr, #1                   ; 0207FD84 01e0a0e3
	orr      r1, ip, #4               ; 0207FD88 04108ce3
	str      lr, [r5, r2, lsl #2]     ; 0207FD8C 02e185e7
	mov      r2, #2                   ; 0207FD90 0220a0e3
	str      r2, [r5, r3, lsl #2]     ; 0207FD94 032185e7
	mov      r2, #3                   ; 0207FD98 0320a0e3
	str      r2, [r5, r4, lsl #2]     ; 0207FD9C 042185e7
	str      r1, [r0]                 ; 0207FDA0 001080e5
	add      sp, sp, #0x10            ; 0207FDA4 10d08de2
	pop      {r4, r5, r6, pc}         ; 0207FDA8 7080bde8
	.word    0x0221F24C          ; 0207FDAC
	.word    0x0221F220          ; 0207FDB0
	.word    0x0221F25C          ; 0207FDB4


Sub_0207FDB8::
; Leaf function (calls nothing)
; arm at 0x0207FDB8, 0x84 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0207FDB8 10402de9
	cmp      r0, #0                   ; 0207FDBC 000050e3
	bne      .loc_0207FDF8            ; 0207FDC0 0c00001a
	ldr      ip, [pc, #0x6c]          ; 0207FDC4 6cc09fe5
	and      r4, r1, #3               ; 0207FDC8 034001e2
	ldr      lr, [sp, #8]             ; 0207FDCC 08e09de5
	str      r4, [ip, #0x2c]          ; 0207FDD0 2c408ce5
	and      r4, r2, #3               ; 0207FDD4 034002e2
	str      r4, [ip, #0x30]          ; 0207FDD8 30408ce5
	and      r4, r3, #3               ; 0207FDDC 034003e2
	str      r4, [ip, #0x34]          ; 0207FDE0 34408ce5
	and      lr, lr, #3               ; 0207FDE4 03e00ee2
	str      lr, [ip, #0x38]          ; 0207FDE8 38e08ce5
	ldr      lr, [ip]                 ; 0207FDEC 00e09ce5
	orr      lr, lr, #2               ; 0207FDF0 02e08ee3
	str      lr, [ip]                 ; 0207FDF4 00e08ce5
.loc_0207FDF8:
	cmp      r0, #1                   ; 0207FDF8 010050e3
	popne    {r4, pc}                 ; 0207FDFC 1080bd18
	ldr      r0, [pc, #0x30]          ; 0207FE00 30009fe5
	and      ip, r1, #3               ; 0207FE04 03c001e2
	ldr      r1, [sp, #8]             ; 0207FE08 08109de5
	str      ip, [r0, #0x3c]          ; 0207FE0C 3cc080e5
	and      r2, r2, #3               ; 0207FE10 032002e2
	str      r2, [r0, #0x40]          ; 0207FE14 402080e5
	and      r2, r3, #3               ; 0207FE18 032003e2
	str      r2, [r0, #0x44]          ; 0207FE1C 442080e5
	and      r1, r1, #3               ; 0207FE20 031001e2
	str      r1, [r0, #0x48]          ; 0207FE24 481080e5
	ldr      r1, [r0]                 ; 0207FE28 001090e5
	orr      r1, r1, #4               ; 0207FE2C 041081e3
	str      r1, [r0]                 ; 0207FE30 001080e5
	pop      {r4, pc}                 ; 0207FE34 1080bde8
	.word    0x0221F220          ; 0207FE38


BgShowLayers::
; Leaf function (calls nothing)
; arm at 0x0207FE3C, 0x38 bytes
; called from 3 known site(s)
	.arm
	cmp      r0, #0                   ; 0207FE3C 000050e3
	ldreq    r2, [pc, #0x28]          ; 0207FE40 28209f05
	streq    r1, [r2, #4]             ; 0207FE44 04108205
	ldreq    r3, [r2]                 ; 0207FE48 00309205
	orreq    r3, r3, #8               ; 0207FE4C 08308303
	streq    r3, [r2]                 ; 0207FE50 00308205
	cmp      r0, #1                   ; 0207FE54 010050e3
	ldreq    r0, [pc, #0x10]          ; 0207FE58 10009f05
	streq    r1, [r0, #8]             ; 0207FE5C 08108005
	ldreq    r1, [r0]                 ; 0207FE60 00109005
	orreq    r1, r1, #0x10            ; 0207FE64 10108103
	streq    r1, [r0]                 ; 0207FE68 00108005
	bx       lr                       ; 0207FE6C 1eff2fe1
	.word    0x0221F220          ; 0207FE70


Sub_0207FE74::
; General logic (not yet identified)
; arm at 0x0207FE74, 0x34 bytes
; calls: BlendSetPercent
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 0207FE74 08402de9
	mov      r3, r2                   ; 0207FE78 0230a0e1
	cmp      r3, #0x64                ; 0207FE7C 640053e3
	movgt    r3, #0x64                ; 0207FE80 6430a0c3
	bgt      .loc_0207FE90            ; 0207FE84 010000ca
	cmp      r3, #0                   ; 0207FE88 000053e3
	movlt    r3, #0                   ; 0207FE8C 0030a0b3
.loc_0207FE90:
	mvn      r2, r1                   ; 0207FE90 0120e0e1
	rsb      ip, r3, #0x64            ; 0207FE94 64c063e2
	and      r2, r2, #0x3f            ; 0207FE98 3f2002e2
	str      ip, [sp]                 ; 0207FE9C 00c08de5
	bl       BlendSetPercent          ; 0207FEA0 070000eb
	pop      {r3, pc}                 ; 0207FEA4 0880bde8


Sub_0207FEA8::
; General logic (not yet identified)
; arm at 0x0207FEA8, 0x1C bytes
; calls: BlendSetPercent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0207FEA8 08402de9
	mvn      ip, r1                   ; 0207FEAC 01c0e0e1
	str      r3, [sp]                 ; 0207FEB0 00308de5
	mov      r3, r2                   ; 0207FEB4 0230a0e1
	and      r2, ip, #0x3f            ; 0207FEB8 3f200ce2
	bl       BlendSetPercent          ; 0207FEBC 000000eb
	pop      {r3, pc}                 ; 0207FEC0 0880bde8


BlendSetPercent::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0207FEC4, 0x88 bytes
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207FEC4 70402de9
	ldr      ip, [sp, #0x10]          ; 0207FEC8 10c09de5
	ldr      r5, [pc, #0x70]          ; 0207FECC 70509fe5
	lsl      r4, r3, #4               ; 0207FED0 0342a0e1
	lsl      r6, ip, #4               ; 0207FED4 0c62a0e1
	smull    ip, r3, r5, r4           ; 0207FED8 95c4c3e0
	lsr      lr, r4, #0x1f            ; 0207FEDC a4efa0e1
	smull    r4, ip, r5, r6           ; 0207FEE0 9546cce0
	lsr      r4, r6, #0x1f            ; 0207FEE4 a64fa0e1
	cmp      r0, #0                   ; 0207FEE8 000050e3
	add      r3, lr, r3, asr #5       ; 0207FEEC c3328ee0
	add      ip, r4, ip, asr #5       ; 0207FEF0 ccc284e0
	bne      .loc_0207FF18            ; 0207FEF4 0700001a
	ldr      r4, [pc, #0x48]          ; 0207FEF8 48409fe5
	str      r1, [r4, #0xc]           ; 0207FEFC 0c1084e5
	str      r2, [r4, #0x10]          ; 0207FF00 102084e5
	str      r3, [r4, #0x14]          ; 0207FF04 143084e5
	str      ip, [r4, #0x18]          ; 0207FF08 18c084e5
	ldr      r5, [r4]                 ; 0207FF0C 005094e5
	orr      r5, r5, #0x20            ; 0207FF10 205085e3
	str      r5, [r4]                 ; 0207FF14 005084e5
.loc_0207FF18:
	cmp      r0, #1                   ; 0207FF18 010050e3
	popne    {r4, r5, r6, pc}         ; 0207FF1C 7080bd18
	ldr      r0, [pc, #0x20]          ; 0207FF20 20009fe5
	str      r1, [r0, #0x1c]          ; 0207FF24 1c1080e5
	str      r2, [r0, #0x20]          ; 0207FF28 202080e5
	str      r3, [r0, #0x24]          ; 0207FF2C 243080e5
	str      ip, [r0, #0x28]          ; 0207FF30 28c080e5
	ldr      r1, [r0]                 ; 0207FF34 001090e5
	orr      r1, r1, #0x40            ; 0207FF38 401081e3
	str      r1, [r0]                 ; 0207FF3C 001080e5
	pop      {r4, r5, r6, pc}         ; 0207FF40 7080bde8
	.word    0x51EB851F          ; 0207FF44
	.word    0x0221F220          ; 0207FF48


BlendOff::
; Leaf function (calls nothing)
; arm at 0x0207FF4C, 0x30 bytes
; called from 7 known site(s)
	.arm
	cmp      r0, #0                   ; 0207FF4C 000050e3
	ldreq    r1, [pc, #0x20]          ; 0207FF50 20109f05
	ldreq    r2, [r1]                 ; 0207FF54 00209105
	orreq    r2, r2, #0x80            ; 0207FF58 80208203
	streq    r2, [r1]                 ; 0207FF5C 00208105
	cmp      r0, #1                   ; 0207FF60 010050e3
	ldreq    r0, [pc, #0xc]           ; 0207FF64 0c009f05
	ldreq    r1, [r0]                 ; 0207FF68 00109005
	orreq    r1, r1, #0x100           ; 0207FF6C 011c8103
	streq    r1, [r0]                 ; 0207FF70 00108005
	bx       lr                       ; 0207FF74 1eff2fe1
	.word    0x0221F220          ; 0207FF78

