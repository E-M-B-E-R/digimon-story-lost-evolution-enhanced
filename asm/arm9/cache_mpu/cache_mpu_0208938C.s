; cache_mpu/cache_mpu_0208938C.s  0x0208938C-0x0208DA1C  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


CacheMpu_0208938C::
; General logic (not yet identified)
; arm at 0x0208938C, 0x6C bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_0207919C, Sub_02089530
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208938C 70402de9
	ldr      r4, [pc, #0x54]          ; 02089390 54409fe5
	mov      r6, r0                   ; 02089394 0060a0e1
	ldr      r0, [r4]                 ; 02089398 000094e5
	cmp      r0, #0                   ; 0208939C 000050e3
	movne    r0, #0                   ; 020893A0 0000a013
	popne    {r4, r5, r6, pc}         ; 020893A4 7080bd18
	; func pointer
	ldr      r0, [pc, #0x40]          ; 020893A8 40009fe5
	; func pointer
	ldr      r1, [pc, #0x40]          ; 020893AC 40109fe5
	mov      r2, #0x200               ; 020893B0 022ca0e3
	bl       CacheMpu_02079040        ; 020893B4 21bfffeb
	mov      r5, r0                   ; 020893B8 0050a0e1
	bl       Sub_0207919C             ; 020893BC 76bfffeb
	str      r0, [r4]                 ; 020893C0 000084e5
	mov      r2, #0                   ; 020893C4 0020a0e3
	str      r2, [r5, #0xac]          ; 020893C8 ac2085e5
	str      r2, [r5, #0xb4]          ; 020893CC b42085e5
	str      r2, [r5, #0xb0]          ; 020893D0 b02085e5
	str      r2, [r5, #0xb8]          ; 020893D4 b82085e5
	mov      r0, r5                   ; 020893D8 0500a0e1
	mov      r1, r6                   ; 020893DC 0610a0e1
	str      r2, [r5, #0xbc]          ; 020893E0 bc2085e5
	bl       Sub_02089530             ; 020893E4 510000eb
	pop      {r4, r5, r6, pc}         ; 020893E8 7080bde8
	.word    0x02231138          ; 020893EC
	; func pointer -> Sub_02089500
	.word    0x02089500          ; 020893F0
	; func pointer -> Sub_02089510
	.word    0x02089510          ; 020893F4


Sub_020893F8::
; General logic (not yet identified)
; arm at 0x020893F8, 0x1C bytes
; calls: Sub_02089368
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020893F8 08402de9
	bl       Sub_02089368             ; 020893FC d9ffffeb
	ldr      r1, [r0, #0x38]          ; 02089400 381090e5
	orr      r1, r1, #1               ; 02089404 011081e3
	str      r1, [r0, #0x38]          ; 02089408 381080e5
	mov      r0, #1                   ; 0208940C 0100a0e3
	pop      {r3, pc}                 ; 02089410 0880bde8


Sub_02089414::
; Leaf function (calls nothing)
; arm at 0x02089414, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02089414 10009fe5
	ldr      r0, [r0]                 ; 02089418 000090e5
	cmp      r0, #0                   ; 0208941C 000050e3
	moveq    r0, #1                   ; 02089420 0100a003
	movne    r0, #0                   ; 02089424 0000a013
	bx       lr                       ; 02089428 1eff2fe1
	.word    0x02231138          ; 0208942C


Sub_02089430::
; General logic (not yet identified)
; arm at 0x02089430, 0x68 bytes
; calls: Sub_02089368
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02089430 38402de9
	mov      r5, r0                   ; 02089434 0050a0e1
	mov      r4, r1                   ; 02089438 0140a0e1
	bl       Sub_02089368             ; 0208943C c9ffffeb
	cmp      r0, #0                   ; 02089440 000050e3
	moveq    r0, #0                   ; 02089444 0000a003
	popeq    {r3, r4, r5, pc}         ; 02089448 3880bd08
	cmp      r5, #0                   ; 0208944C 000055e3
	blt      .loc_02089460            ; 02089450 020000ba
	ldr      r1, [r0, #0x3c]          ; 02089454 3c1090e5
	cmp      r5, r1                   ; 02089458 010055e1
	ble      .loc_02089464            ; 0208945C 000000da
.loc_02089460:
	mov      r5, #0                   ; 02089460 0050a0e3
.loc_02089464:
	cmp      r4, #0                   ; 02089464 000054e3
	blt      .loc_02089478            ; 02089468 020000ba
	ldr      r1, [r0, #0x3c]          ; 0208946C 3c1090e5
	cmp      r4, r1                   ; 02089470 010054e1
	ble      .loc_0208947C            ; 02089474 000000da
.loc_02089478:
	ldr      r4, [r0, #0x3c]          ; 02089478 3c4090e5
.loc_0208947C:
	str      r5, [r0, #0x44]          ; 0208947C 445080e5
	str      r4, [r0, #0x48]          ; 02089480 484080e5
	ldr      r1, [r0, #0x38]          ; 02089484 381090e5
	orr      r1, r1, #2               ; 02089488 021081e3
	str      r1, [r0, #0x38]          ; 0208948C 381080e5
	mov      r0, #1                   ; 02089490 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02089494 3880bde8


Sub_02089498::
; General logic (not yet identified)
; arm at 0x02089498, 0x68 bytes
; calls: Sub_02089368
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02089498 38402de9
	mov      r5, r0                   ; 0208949C 0050a0e1
	mov      r4, r1                   ; 020894A0 0140a0e1
	bl       Sub_02089368             ; 020894A4 afffffeb
	cmp      r0, #0                   ; 020894A8 000050e3
	moveq    r0, #0                   ; 020894AC 0000a003
	popeq    {r3, r4, r5, pc}         ; 020894B0 3880bd08
	cmp      r5, #0                   ; 020894B4 000055e3
	blt      .loc_020894C8            ; 020894B8 020000ba
	ldr      r1, [r0, #0x3c]          ; 020894BC 3c1090e5
	cmp      r5, r1                   ; 020894C0 010055e1
	ble      .loc_020894CC            ; 020894C4 000000da
.loc_020894C8:
	mov      r5, #0                   ; 020894C8 0050a0e3
.loc_020894CC:
	cmp      r4, #0                   ; 020894CC 000054e3
	blt      .loc_020894E0            ; 020894D0 020000ba
	ldr      r1, [r0, #0x3c]          ; 020894D4 3c1090e5
	cmp      r4, r1                   ; 020894D8 010054e1
	ble      .loc_020894E4            ; 020894DC 000000da
.loc_020894E0:
	ldr      r4, [r0, #0x3c]          ; 020894E0 3c4090e5
.loc_020894E4:
	str      r5, [r0, #0x4c]          ; 020894E4 4c5080e5
	str      r4, [r0, #0x50]          ; 020894E8 504080e5
	ldr      r1, [r0, #0x38]          ; 020894EC 381090e5
	orr      r1, r1, #4               ; 020894F0 041081e3
	str      r1, [r0, #0x38]          ; 020894F4 381080e5
	mov      r0, #1                   ; 020894F8 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020894FC 3880bde8


Sub_02089500::
; General logic (not yet identified)
; arm at 0x02089500, 0x10 bytes
; calls: TaskGetCurrent, Sub_020896EC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02089500 08402de9
	bl       TaskGetCurrent           ; 02089504 0dbfffeb
	bl       Sub_020896EC             ; 02089508 770000eb
	pop      {r3, pc}                 ; 0208950C 0880bde8


Sub_02089510::
; General logic (not yet identified)
; arm at 0x02089510, 0x20 bytes
; calls: TaskGetCurrent, Sub_020898FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02089510 08402de9
	bl       TaskGetCurrent           ; 02089514 09bfffeb
	bl       Sub_020898FC             ; 02089518 f70000eb
	ldr      r0, [pc, #8]             ; 0208951C 08009fe5
	mov      r1, #0                   ; 02089520 0010a0e3
	str      r1, [r0]                 ; 02089524 001080e5
	pop      {r3, pc}                 ; 02089528 0880bde8
	.word    0x02231138          ; 0208952C


Sub_02089530::
; General logic (not yet identified)
; arm at 0x02089530, 0x1BC bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, Sub_0200B318, Sub_0200B2EC, Sub_0200B3E4, Sub_020899A4, Sub_020899EC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02089530 70402de9
	sub      sp, sp, #8               ; 02089534 08d04de2
	mov      r5, r0                   ; 02089538 0050a0e1
	mov      r4, #0                   ; 0208953C 0040a0e3
	mov      ip, r1                   ; 02089540 01c0a0e1
	str      r4, [r5, #0x34]          ; 02089544 344085e5
	add      r6, r5, #0x1c            ; 02089548 1c6085e2
	ldm      ip!, {r0, r1, r2, r3}    ; 0208954C 0f00bce8
	stm      r6!, {r0, r1, r2, r3}    ; 02089550 0f00a6e8
	ldm      ip, {r0, r1}             ; 02089554 03009ce8
	stm      r6, {r0, r1}             ; 02089558 030086e8
	ldr      r0, [pc, #0x180]         ; 0208955C 80019fe5
	mov      r1, #0x10000             ; 02089560 0118a0e3
	ldr      r0, [r0]                 ; 02089564 000090e5
	mov      r2, #4                   ; 02089568 0420a0e3
	bl       HeapAlloc                ; 0208956C 567cfeeb
	movs     r6, r0                   ; 02089570 0060b0e1
	beq      .loc_0208957C            ; 02089574 0000000a
	bl       AllocCountInc            ; 02089578 e6c2ffeb
.loc_0208957C:
	mov      r0, r6                   ; 0208957C 0600a0e1
	mov      r1, #0                   ; 02089580 0010a0e3
	mov      r2, #0x10000             ; 02089584 0128a0e3
	str      r6, [r5, #0xb4]          ; 02089588 b46085e5
	bl       MiCpuFill8               ; 0208958C 7dfafdeb
	ldr      r0, [pc, #0x14c]         ; 02089590 4c019fe5
	mov      r1, #0x4000              ; 02089594 0119a0e3
	ldr      r0, [r0]                 ; 02089598 000090e5
	mov      r2, #4                   ; 0208959C 0420a0e3
	bl       HeapAlloc                ; 020895A0 497cfeeb
	movs     r6, r0                   ; 020895A4 0060b0e1
	beq      .loc_020895B0            ; 020895A8 0000000a
	bl       AllocCountInc            ; 020895AC d9c2ffeb
.loc_020895B0:
	mov      r0, r6                   ; 020895B0 0600a0e1
	mov      r1, r4                   ; 020895B4 0410a0e1
	str      r6, [r5, #0xb0]          ; 020895B8 b06085e5
	mov      r2, #0x4000              ; 020895BC 0129a0e3
	bl       MiCpuFill8               ; 020895C0 70fafdeb
	ldr      r3, [r5, #0xb0]          ; 020895C4 b03095e5
	ldr      r1, [r5, #0x28]          ; 020895C8 281095e5
	add      r2, r3, #0x2000          ; 020895CC 022a83e2
	; ptr 0x02152780
	ldr      r0, [pc, #0x110]         ; 020895D0 10019fe5
	str      r3, [r5, #0xb8]          ; 020895D4 b83085e5
	str      r2, [r5, #0xbc]          ; 020895D8 bc2085e5
	add      r6, sp, #0               ; 020895DC 00608de2
	ldr      r1, [r0, r1, lsl #2]     ; 020895E0 011190e7
	mov      r0, r6                   ; 020895E4 0600a0e1
	bl       Sub_0200B318             ; 020895E8 4a07feeb
	cmp      r0, #0                   ; 020895EC 000050e3
	addeq    sp, sp, #8               ; 020895F0 08d08d02
	moveq    r0, r4                   ; 020895F4 0400a001
	popeq    {r4, r5, r6, pc}         ; 020895F8 7080bd08
	add      r0, r5, #0x54            ; 020895FC 540085e2
	bl       Sub_0200B2EC             ; 02089600 3907feeb
	add      r0, r5, #0x54            ; 02089604 540085e2
	ldm      r6, {r1, r2}             ; 02089608 060096e8
	bl       Sub_0200B3E4             ; 0208960C 7407feeb
	cmp      r0, #0                   ; 02089610 000050e3
	addeq    sp, sp, #8               ; 02089614 08d08d02
	moveq    r0, r4                   ; 02089618 0400a001
	popeq    {r4, r5, r6, pc}         ; 0208961C 7080bd08
	add      r0, r5, #0x54            ; 02089620 540085e2
	add      r1, r5, #0x9c            ; 02089624 9c1085e2
	bl       Sub_020899A4             ; 02089628 dd0000eb
	cmp      r0, #0                   ; 0208962C 000050e3
	addeq    sp, sp, #8               ; 02089630 08d08d02
	moveq    r0, r4                   ; 02089634 0400a001
	popeq    {r4, r5, r6, pc}         ; 02089638 7080bd08
	ldr      r0, [pc, #0xa0]          ; 0208963C a0009fe5
	ldr      r1, [r5, #0x9c]          ; 02089640 9c1095e5
	ldr      r0, [r0]                 ; 02089644 000090e5
	lsl      r1, r1, #4               ; 02089648 0112a0e1
	mov      r2, #4                   ; 0208964C 0420a0e3
	bl       HeapAlloc                ; 02089650 1d7cfeeb
	movs     r6, r0                   ; 02089654 0060b0e1
	beq      .loc_02089660            ; 02089658 0000000a
	bl       AllocCountInc            ; 0208965C adc2ffeb
.loc_02089660:
	ldr      r1, [r5, #0x9c]          ; 02089660 9c1095e5
	mov      r2, r6                   ; 02089664 0620a0e1
	add      r0, r5, #0x54            ; 02089668 540085e2
	str      r6, [r5, #0xac]          ; 0208966C ac6085e5
	bl       Sub_020899EC             ; 02089670 dd0000eb
	cmp      r0, #0                   ; 02089674 000050e3
	addeq    sp, sp, #8               ; 02089678 08d08d02
	moveq    r0, #0                   ; 0208967C 0000a003
	popeq    {r4, r5, r6, pc}         ; 02089680 7080bd08
	ldr      r1, [r5, #0x9c]          ; 02089684 9c1095e5
	ldr      r0, [r5, #0x2c]          ; 02089688 2c0095e5
	sub      r1, r1, #2               ; 0208968C 021041e2
	str      r1, [r5, #0x3c]          ; 02089690 3c1085e5
	str      r4, [r5, #0x40]          ; 02089694 404085e5
	cmp      r0, #0                   ; 02089698 000050e3
	blt      .loc_020896A8            ; 0208969C 010000ba
	cmp      r0, r1                   ; 020896A0 010050e1
	ble      .loc_020896AC            ; 020896A4 000000da
.loc_020896A8:
	str      r4, [r5, #0x2c]          ; 020896A8 2c4085e5
.loc_020896AC:
	ldr      r1, [r5, #0x30]          ; 020896AC 301095e5
	cmp      r1, #0                   ; 020896B0 000051e3
	blt      .loc_020896C4            ; 020896B4 020000ba
	ldr      r0, [r5, #0x3c]          ; 020896B8 3c0095e5
	cmp      r1, r0                   ; 020896BC 000051e1
	ble      .loc_020896CC            ; 020896C0 010000da
.loc_020896C4:
	ldr      r0, [r5, #0x3c]          ; 020896C4 3c0095e5
	str      r0, [r5, #0x30]          ; 020896C8 300085e5
.loc_020896CC:
	str      r4, [r5, #0x38]          ; 020896CC 384085e5
	str      r4, [r5, #0xd8]          ; 020896D0 d84085e5
	str      r4, [r5, #0xdc]          ; 020896D4 dc4085e5
	mov      r0, #1                   ; 020896D8 0100a0e3
	add      sp, sp, #8               ; 020896DC 08d08de2
	pop      {r4, r5, r6, pc}         ; 020896E0 7080bde8
	.word    0x02173614          ; 020896E4
	.word    0x02152780          ; 020896E8


Sub_020896EC::
; Contains a loop
; arm at 0x020896EC, 0x210 bytes
; calls: Sub_02089A38, Sub_02089B04, Sub_02089BDC, Sub_02089CB8, Sub_02089D34, Sub_02089E1C, Sub_02089E80, Sub_02089E94 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020896EC 18402de9
	sub      sp, sp, #0xc             ; 020896F0 0cd04de2
	mov      r4, r0                   ; 020896F4 0040a0e1
	ldr      r1, [r4, #0x34]          ; 020896F8 341094e5
	cmp      r1, #0x12c               ; 020896FC 4b0f51e3
	bgt      .loc_0208972C            ; 02089700 090000ca
	bge      .loc_020897C4            ; 02089704 2e0000aa
	cmp      r1, #0x64                ; 02089708 640051e3
	bgt      .loc_02089720            ; 0208970C 030000ca
	bge      .loc_02089784            ; 02089710 1b0000aa
	cmp      r1, #0                   ; 02089714 000051e3
	beq      .loc_02089754            ; 02089718 0d00000a
	b        .loc_020898D8            ; 0208971C 6d0000ea
.loc_02089720:
	cmp      r1, #0xc8                ; 02089720 c80051e3
	beq      .loc_020897A8            ; 02089724 1f00000a
	b        .loc_020898D8            ; 02089728 6a0000ea
.loc_0208972C:
	cmp      r1, #0x190               ; 0208972C 190e51e3
	bgt      .loc_02089748            ; 02089730 040000ca
	bge      .loc_0208980C            ; 02089734 340000aa
	ldr      r0, [pc, #0x1b8]         ; 02089738 b8019fe5
	cmp      r1, r0                   ; 0208973C 000051e1
	beq      .loc_020897DC            ; 02089740 2500000a
	b        .loc_020898D8            ; 02089744 630000ea
.loc_02089748:
	cmp      r1, #0x3e8               ; 02089748 fa0f51e3
	beq      .loc_020898B4            ; 0208974C 5800000a
	b        .loc_020898D8            ; 02089750 600000ea
.loc_02089754:
	bl       Sub_02089A38             ; 02089754 b70000eb
	mov      r0, r4                   ; 02089758 0400a0e1
	bl       Sub_02089B04             ; 0208975C e80000eb
	ldr      r1, [r4, #0x40]          ; 02089760 401094e5
	mov      r0, r4                   ; 02089764 0400a0e1
	bl       Sub_02089BDC             ; 02089768 1b0100eb
	ldr      r1, [r4, #0x40]          ; 0208976C 401094e5
	mov      r0, #0x64                ; 02089770 6400a0e3
	add      r1, r1, #1               ; 02089774 011081e2
	str      r1, [r4, #0x40]          ; 02089778 401084e5
.loc_0208977C:
	str      r0, [r4, #0x34]          ; 0208977C 340084e5
	b        .loc_020898E0            ; 02089780 560000ea
.loc_02089784:
	ldr      r0, [r4, #0x38]          ; 02089784 380094e5
	mov      r1, #0                   ; 02089788 0010a0e3
	tst      r0, #1                   ; 0208978C 010010e3
	movne    r0, #0x3e8               ; 02089790 fa0fa013
	str      r1, [r4, #0xd8]          ; 02089794 d81084e5
	strne    r0, [r4, #0x34]          ; 02089798 34008415
	bne      .loc_020898E0            ; 0208979C 4f00001a
	mov      r0, #0xc8                ; 020897A0 c800a0e3
	str      r0, [r4, #0x34]          ; 020897A4 340084e5
.loc_020897A8:
	ldr      r1, [r4, #0x40]          ; 020897A8 401094e5
	mov      r0, r4                   ; 020897AC 0400a0e1
	bl       Sub_02089CB8             ; 020897B0 400100eb
	cmp      r0, #0                   ; 020897B4 000050e3
	beq      .loc_020898E0            ; 020897B8 4800000a
	mov      r0, #0x12c               ; 020897BC 4b0fa0e3
	str      r0, [r4, #0x34]          ; 020897C0 340084e5
.loc_020897C4:
	mov      r0, r4                   ; 020897C4 0400a0e1
	bl       Sub_02089D34             ; 020897C8 590100eb
	cmp      r0, #0                   ; 020897CC 000050e3
	beq      .loc_020898E0            ; 020897D0 4200000a
	ldr      r0, [pc, #0x11c]         ; 020897D4 1c019fe5
	str      r0, [r4, #0x34]          ; 020897D8 340084e5
.loc_020897DC:
	mov      r0, r4                   ; 020897DC 0400a0e1
	bl       Sub_02089E1C             ; 020897E0 8d0100eb
	cmp      r0, #0                   ; 020897E4 000050e3
	beq      .loc_020898E0            ; 020897E8 3c00000a
	mov      r0, r4                   ; 020897EC 0400a0e1
	bl       Sub_02089E80             ; 020897F0 a20100eb
	cmp      r0, #0                   ; 020897F4 000050e3
	moveq    r0, #0x12c               ; 020897F8 4b0fa003
	streq    r0, [r4, #0x34]          ; 020897FC 34008405
	beq      .loc_020898E0            ; 02089800 3600000a
	mov      r0, #0x190               ; 02089804 190ea0e3
	str      r0, [r4, #0x34]          ; 02089808 340084e5
.loc_0208980C:
	ldr      r0, [r4, #0x38]          ; 0208980C 380094e5
	tst      r0, #1                   ; 02089810 010010e3
	movne    r0, #0x3e8               ; 02089814 fa0fa013
	strne    r0, [r4, #0x34]          ; 02089818 34008415
	bne      .loc_020898E0            ; 0208981C 2f00001a
	ldr      r0, [r4, #0xd8]          ; 02089820 d80094e5
	cmp      r0, #3                   ; 02089824 030050e3
	blt      .loc_020898E0            ; 02089828 2c0000ba
	mov      r0, r4                   ; 0208982C 0400a0e1
	bl       Sub_02089E94             ; 02089830 970100eb
	ldr      r1, [r4, #0x40]          ; 02089834 401094e5
	ldr      r0, [r4, #0x38]          ; 02089838 380094e5
	add      r1, r1, #1               ; 0208983C 011081e2
	str      r1, [r4, #0x40]          ; 02089840 401084e5
	tst      r0, #2                   ; 02089844 020010e3
	beq      .loc_02089868            ; 02089848 0600000a
	ldr      r2, [r4, #0x44]          ; 0208984C 442094e5
	ldr      r1, [r4, #0x48]          ; 02089850 481094e5
	bic      r0, r0, #2               ; 02089854 0200c0e3
	str      r2, [r4, #0x2c]          ; 02089858 2c2084e5
	str      r1, [r4, #0x30]          ; 0208985C 301084e5
	str      r0, [r4, #0x38]          ; 02089860 380084e5
	str      r2, [r4, #0x40]          ; 02089864 402084e5
.loc_02089868:
	ldr      r1, [r4, #0x40]          ; 02089868 401094e5
	ldr      r0, [r4, #0x30]          ; 0208986C 300094e5
	cmp      r1, r0                   ; 02089870 000051e1
	blt      .loc_020898A4            ; 02089874 0a0000ba
	ldr      r0, [r4, #0x38]          ; 02089878 380094e5
	tst      r0, #4                   ; 0208987C 040010e3
	beq      .loc_0208989C            ; 02089880 0500000a
	ldr      r2, [r4, #0x4c]          ; 02089884 4c2094e5
	ldr      r1, [r4, #0x50]          ; 02089888 501094e5
	bic      r0, r0, #4               ; 0208988C 0400c0e3
	str      r2, [r4, #0x2c]          ; 02089890 2c2084e5
	str      r1, [r4, #0x30]          ; 02089894 301084e5
	str      r0, [r4, #0x38]          ; 02089898 380084e5
.loc_0208989C:
	ldr      r0, [r4, #0x2c]          ; 0208989C 2c0094e5
	str      r0, [r4, #0x40]          ; 020898A0 400084e5
.loc_020898A4:
	ldr      r1, [r4, #0xd8]          ; 020898A4 d81094e5
	mov      r0, #0x64                ; 020898A8 6400a0e3
	str      r1, [r4, #0xdc]          ; 020898AC dc1084e5
	b        .loc_0208977C            ; 020898B0 b1ffffea
.loc_020898B4:
	mov      r0, #0x20                ; 020898B4 2000a0e3
	mov      r2, #0                   ; 020898B8 0020a0e3
	str      r0, [sp]                 ; 020898BC 00008de5
	stmib    sp, {r0, r2}             ; 020898C0 05008de9
	ldr      r0, [r4, #0x1c]          ; 020898C4 1c0094e5
	ldr      r1, [r4, #0x20]          ; 020898C8 201094e5
	mov      r3, r2                   ; 020898CC 0230a0e1
	bl       GfxDrawClipped           ; 020898D0 07cfffeb
	b        .loc_020898D8            ; 020898D4 ffffffea
.loc_020898D8:
	mov      r0, r4                   ; 020898D8 0400a0e1
	bl       TaskDelete               ; 020898DC 0dbeffeb
.loc_020898E0:
	ldr      r1, [r4, #0xd8]          ; 020898E0 d81094e5
	mov      r0, #1                   ; 020898E4 0100a0e3
	add      r1, r1, #1               ; 020898E8 011081e2
	str      r1, [r4, #0xd8]          ; 020898EC d81084e5
	add      sp, sp, #0xc             ; 020898F0 0cd08de2
	pop      {r3, r4, pc}             ; 020898F4 1880bde8
	.word    0x0000015E          ; 020898F8


Sub_020898FC::
; General logic (not yet identified)
; arm at 0x020898FC, 0xA8 bytes
; calls: Sub_0200B4C0, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020898FC 38402de9
	mov      r4, r0                   ; 02089900 0040a0e1
	add      r0, r4, #0x54            ; 02089904 540084e2
	bl       Sub_0200B4C0             ; 02089908 ec06feeb
	ldr      r5, [r4, #0xb4]          ; 0208990C b45094e5
	cmp      r5, #0                   ; 02089910 000055e3
	beq      .loc_02089938            ; 02089914 0700000a
	beq      .loc_02089920            ; 02089918 0000000a
	bl       AllocCountDec            ; 0208991C 03c2ffeb
.loc_02089920:
	ldr      r0, [pc, #0x78]          ; 02089920 78009fe5
	mov      r1, r5                   ; 02089924 0510a0e1
	ldr      r0, [r0]                 ; 02089928 000090e5
	bl       HeapFree                 ; 0208992C 727bfeeb
	mov      r0, #0                   ; 02089930 0000a0e3
	str      r0, [r4, #0xb4]          ; 02089934 b40084e5
.loc_02089938:
	ldr      r5, [r4, #0xb0]          ; 02089938 b05094e5
	cmp      r5, #0                   ; 0208993C 000055e3
	beq      .loc_0208996C            ; 02089940 0900000a
	beq      .loc_0208994C            ; 02089944 0000000a
	bl       AllocCountDec            ; 02089948 f8c1ffeb
.loc_0208994C:
	ldr      r0, [pc, #0x4c]          ; 0208994C 4c009fe5
	mov      r1, r5                   ; 02089950 0510a0e1
	ldr      r0, [r0]                 ; 02089954 000090e5
	bl       HeapFree                 ; 02089958 677bfeeb
	mov      r0, #0                   ; 0208995C 0000a0e3
	str      r0, [r4, #0xb0]          ; 02089960 b00084e5
	str      r0, [r4, #0xb8]          ; 02089964 b80084e5
	str      r0, [r4, #0xbc]          ; 02089968 bc0084e5
.loc_0208996C:
	ldr      r5, [r4, #0xac]          ; 0208996C ac5094e5
	cmp      r5, #0                   ; 02089970 000055e3
	beq      .loc_02089998            ; 02089974 0700000a
	beq      .loc_02089980            ; 02089978 0000000a
	bl       AllocCountDec            ; 0208997C ebc1ffeb
.loc_02089980:
	ldr      r0, [pc, #0x18]          ; 02089980 18009fe5
	mov      r1, r5                   ; 02089984 0510a0e1
	ldr      r0, [r0]                 ; 02089988 000090e5
	bl       HeapFree                 ; 0208998C 5a7bfeeb
	mov      r0, #0                   ; 02089990 0000a0e3
	str      r0, [r4, #0xac]          ; 02089994 ac0084e5
.loc_02089998:
	mov      r0, #1                   ; 02089998 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0208999C 3880bde8
	.word    0x02173614          ; 020899A0


Sub_020899A4::
; General logic (not yet identified)
; arm at 0x020899A4, 0x48 bytes
; calls: Sub_0200B584, Sub_0200B5B0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020899A4 70402de9
	mov      r4, #0                   ; 020899A8 0040a0e3
	mov      r5, r1                   ; 020899AC 0150a0e1
	mov      r1, r4                   ; 020899B0 0410a0e1
	mov      r2, r4                   ; 020899B4 0420a0e1
	mov      r6, r0                   ; 020899B8 0060a0e1
	bl       Sub_0200B584             ; 020899BC f006feeb
	cmp      r0, #0                   ; 020899C0 000050e3
	moveq    r0, r4                   ; 020899C4 0400a001
	popeq    {r4, r5, r6, pc}         ; 020899C8 7080bd08
	mov      r0, r6                   ; 020899CC 0600a0e1
	mov      r1, r5                   ; 020899D0 0510a0e1
	mov      r2, #0x10                ; 020899D4 1020a0e3
	bl       Sub_0200B5B0             ; 020899D8 f406feeb
	cmp      r0, #0x10                ; 020899DC 100050e3
	moveq    r4, #1                   ; 020899E0 0140a003
	mov      r0, r4                   ; 020899E4 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020899E8 7080bde8


Sub_020899EC::
; General logic (not yet identified)
; arm at 0x020899EC, 0x4C bytes
; calls: Sub_0200B584, Sub_0200B5B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020899EC f8402de9
	mov      r4, #0                   ; 020899F0 0040a0e3
	mov      r6, r1                   ; 020899F4 0160a0e1
	mov      r5, r2                   ; 020899F8 0250a0e1
	mov      r2, r4                   ; 020899FC 0420a0e1
	mov      r1, #0x10                ; 02089A00 1010a0e3
	mov      r7, r0                   ; 02089A04 0070a0e1
	bl       Sub_0200B584             ; 02089A08 dd06feeb
	cmp      r0, #0                   ; 02089A0C 000050e3
	moveq    r0, r4                   ; 02089A10 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 02089A14 f880bd08
	lsl      r2, r6, #4               ; 02089A18 0622a0e1
	mov      r0, r7                   ; 02089A1C 0700a0e1
	mov      r1, r5                   ; 02089A20 0510a0e1
	bl       Sub_0200B5B0             ; 02089A24 e106feeb
	cmp      r0, r6, lsl #4           ; 02089A28 060250e1
	moveq    r4, #1                   ; 02089A2C 0140a003
	mov      r0, r4                   ; 02089A30 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02089A34 f880bde8


Sub_02089A38::
; General logic (not yet identified)
; arm at 0x02089A38, 0xCC bytes
; calls: HeapAlloc, AllocCountInc, Sub_0200B584, Sub_0200B5B0, Sub_02089F5C, Sub_0200894C, AllocCountDec, HeapFree ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02089A38 70402de9
	sub      sp, sp, #8               ; 02089A3C 08d04de2
	mov      r4, r0                   ; 02089A40 0040a0e1
	ldr      r1, [r4, #0xac]          ; 02089A44 ac1094e5
	ldr      r0, [pc, #0xb0]          ; 02089A48 b0009fe5
	ldr      r1, [r1, #4]             ; 02089A4C 041091e5
	ldr      r0, [r0]                 ; 02089A50 000090e5
	mov      r2, #4                   ; 02089A54 0420a0e3
	bl       HeapAlloc                ; 02089A58 1b7bfeeb
	movs     r6, r0                   ; 02089A5C 0060b0e1
	beq      .loc_02089A68            ; 02089A60 0000000a
	bl       AllocCountInc            ; 02089A64 abc1ffeb
.loc_02089A68:
	ldr      r1, [r4, #0xac]          ; 02089A68 ac1094e5
	add      r0, r4, #0x54            ; 02089A6C 540084e2
	ldr      r1, [r1]                 ; 02089A70 001091e5
	mov      r2, #0                   ; 02089A74 0020a0e3
	bl       Sub_0200B584             ; 02089A78 c106feeb
	ldr      r0, [r4, #0xac]          ; 02089A7C ac0094e5
	mov      r1, r6                   ; 02089A80 0610a0e1
	ldr      r2, [r0, #8]             ; 02089A84 082090e5
	add      r0, r4, #0x54            ; 02089A88 540084e2
	bl       Sub_0200B5B0             ; 02089A8C c706feeb
	ldr      r0, [r6]                 ; 02089A90 000096e5
	lsr      r0, r0, #8               ; 02089A94 2004a0e1
	bl       Sub_02089F5C             ; 02089A98 2f0100eb
	mov      r5, r0                   ; 02089A9C 0050a0e1
	mov      r0, r6                   ; 02089AA0 0600a0e1
	mov      r1, r5                   ; 02089AA4 0510a0e1
	bl       Sub_0200894C             ; 02089AA8 a7fbfdeb
	cmp      r6, #0                   ; 02089AAC 000056e3
	beq      .loc_02089AB8            ; 02089AB0 0000000a
	bl       AllocCountDec            ; 02089AB4 9dc1ffeb
.loc_02089AB8:
	ldr      r0, [pc, #0x40]          ; 02089AB8 40009fe5
	mov      r1, r6                   ; 02089ABC 0610a0e1
	ldr      r0, [r0]                 ; 02089AC0 000090e5
	bl       HeapFree                 ; 02089AC4 0c7bfeeb
	add      r1, sp, #4               ; 02089AC8 04108de2
	mov      r0, r5                   ; 02089ACC 0500a0e1
	bl       Sub_02028E1C             ; 02089AD0 d17cfeeb
	ldr      r1, [sp, #4]             ; 02089AD4 04109de5
	mov      r2, #0                   ; 02089AD8 0020a0e3
	ldr      r0, [r1, #8]             ; 02089ADC 080091e5
	add      r3, r1, #0xc             ; 02089AE0 0c3081e2
	str      r0, [sp]                 ; 02089AE4 00008de5
	ldr      r0, [r4, #0x1c]          ; 02089AE8 1c0094e5
	ldr      r1, [r4, #0x20]          ; 02089AEC 201094e5
	bl       Sub_0207B604             ; 02089AF0 c3c6ffeb
	mov      r0, #1                   ; 02089AF4 0100a0e3
	add      sp, sp, #8               ; 02089AF8 08d08de2
	pop      {r4, r5, r6, pc}         ; 02089AFC 7080bde8
	.word    0x02173614          ; 02089B00


Sub_02089B04::
; General logic (not yet identified)
; arm at 0x02089B04, 0xD8 bytes
; calls: HeapAlloc, AllocCountInc, Sub_0200B584, Sub_0200B5B0, Sub_02089F5C, Sub_0200894C, AllocCountDec, HeapFree ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02089B04 70402de9
	sub      sp, sp, #8               ; 02089B08 08d04de2
	mov      r4, r0                   ; 02089B0C 0040a0e1
	ldr      r1, [r4, #0xac]          ; 02089B10 ac1094e5
	ldr      r0, [pc, #0xbc]          ; 02089B14 bc009fe5
	ldr      r1, [r1, #0x14]          ; 02089B18 141091e5
	ldr      r0, [r0]                 ; 02089B1C 000090e5
	mov      r2, #4                   ; 02089B20 0420a0e3
	bl       HeapAlloc                ; 02089B24 e87afeeb
	movs     r6, r0                   ; 02089B28 0060b0e1
	beq      .loc_02089B34            ; 02089B2C 0000000a
	bl       AllocCountInc            ; 02089B30 78c1ffeb
.loc_02089B34:
	ldr      r1, [r4, #0xac]          ; 02089B34 ac1094e5
	add      r0, r4, #0x54            ; 02089B38 540084e2
	ldr      r1, [r1, #0x10]          ; 02089B3C 101091e5
	mov      r2, #0                   ; 02089B40 0020a0e3
	bl       Sub_0200B584             ; 02089B44 8e06feeb
	ldr      r0, [r4, #0xac]          ; 02089B48 ac0094e5
	mov      r1, r6                   ; 02089B4C 0610a0e1
	ldr      r2, [r0, #0x18]          ; 02089B50 182090e5
	add      r0, r4, #0x54            ; 02089B54 540084e2
	bl       Sub_0200B5B0             ; 02089B58 9406feeb
	ldr      r0, [r6]                 ; 02089B5C 000096e5
	lsr      r0, r0, #8               ; 02089B60 2004a0e1
	bl       Sub_02089F5C             ; 02089B64 fc0000eb
	mov      r5, r0                   ; 02089B68 0050a0e1
	mov      r0, r6                   ; 02089B6C 0600a0e1
	mov      r1, r5                   ; 02089B70 0510a0e1
	bl       Sub_0200894C             ; 02089B74 74fbfdeb
	cmp      r6, #0                   ; 02089B78 000056e3
	beq      .loc_02089B84            ; 02089B7C 0000000a
	bl       AllocCountDec            ; 02089B80 6ac1ffeb
.loc_02089B84:
	ldr      r0, [pc, #0x4c]          ; 02089B84 4c009fe5
	mov      r1, r6                   ; 02089B88 0610a0e1
	ldr      r0, [r0]                 ; 02089B8C 000090e5
	bl       HeapFree                 ; 02089B90 d97afeeb
	add      r1, sp, #0               ; 02089B94 00108de2
	mov      r0, r5                   ; 02089B98 0500a0e1
	bl       Sub_02028DC0             ; 02089B9C 877cfeeb
	cmp      r0, #0                   ; 02089BA0 000050e3
	moveq    r0, #0                   ; 02089BA4 0000a003
	streq    r0, [sp]                 ; 02089BA8 00008d05
	add      r1, sp, #4               ; 02089BAC 04108de2
	mov      r0, r5                   ; 02089BB0 0500a0e1
	bl       Sub_02028D84             ; 02089BB4 727cfeeb
	ldr      r0, [r4, #0x1c]          ; 02089BB8 1c0094e5
	ldr      r1, [r4, #0x24]          ; 02089BBC 241094e5
	ldr      r2, [sp, #4]             ; 02089BC0 04209de5
	ldr      r3, [sp]                 ; 02089BC4 00309de5
	bl       Sub_0207EF00             ; 02089BC8 ccd4ffeb
	mov      r0, #1                   ; 02089BCC 0100a0e3
	add      sp, sp, #8               ; 02089BD0 08d08de2
	pop      {r4, r5, r6, pc}         ; 02089BD4 7080bde8
	.word    0x02173614          ; 02089BD8


Sub_02089BDC::
; General logic (not yet identified)
; arm at 0x02089BDC, 0xDC bytes
; calls: HeapAlloc, AllocCountInc, Sub_0200B584, Sub_0200B5B0, Sub_02089F5C, Sub_0200894C, AllocCountDec, HeapFree ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02089BDC 70402de9
	sub      sp, sp, #8               ; 02089BE0 08d04de2
	mov      r6, r0                   ; 02089BE4 0060a0e1
	ldr      r2, [r6, #0xac]          ; 02089BE8 ac2096e5
	mov      r5, r1                   ; 02089BEC 0150a0e1
	add      r1, r2, r5, lsl #4       ; 02089BF0 051282e0
	ldr      r0, [pc, #0xb8]          ; 02089BF4 b8009fe5
	ldr      r1, [r1, #0x24]          ; 02089BF8 241091e5
	ldr      r0, [r0]                 ; 02089BFC 000090e5
	mov      r2, #4                   ; 02089C00 0420a0e3
	bl       HeapAlloc                ; 02089C04 b07afeeb
	movs     r4, r0                   ; 02089C08 0040b0e1
	beq      .loc_02089C14            ; 02089C0C 0000000a
	bl       AllocCountInc            ; 02089C10 40c1ffeb
.loc_02089C14:
	ldr      r1, [r6, #0xac]          ; 02089C14 ac1096e5
	add      r0, r6, #0x54            ; 02089C18 540086e2
	add      r1, r1, r5, lsl #4       ; 02089C1C 051281e0
	ldr      r1, [r1, #0x20]          ; 02089C20 201091e5
	mov      r2, #0                   ; 02089C24 0020a0e3
	bl       Sub_0200B584             ; 02089C28 5506feeb
	ldr      r0, [r6, #0xac]          ; 02089C2C ac0096e5
	mov      r1, r4                   ; 02089C30 0410a0e1
	add      r0, r0, r5, lsl #4       ; 02089C34 050280e0
	ldr      r2, [r0, #0x28]          ; 02089C38 282090e5
	add      r0, r6, #0x54            ; 02089C3C 540086e2
	bl       Sub_0200B5B0             ; 02089C40 5a06feeb
	ldr      r0, [r4]                 ; 02089C44 000094e5
	lsr      r0, r0, #8               ; 02089C48 2004a0e1
	bl       Sub_02089F5C             ; 02089C4C c20000eb
	mov      r5, r0                   ; 02089C50 0050a0e1
	mov      r0, r4                   ; 02089C54 0400a0e1
	mov      r1, r5                   ; 02089C58 0510a0e1
	bl       Sub_0200894C             ; 02089C5C 3afbfdeb
	cmp      r4, #0                   ; 02089C60 000054e3
	beq      .loc_02089C6C            ; 02089C64 0000000a
	bl       AllocCountDec            ; 02089C68 30c1ffeb
.loc_02089C6C:
	ldr      r0, [pc, #0x40]          ; 02089C6C 40009fe5
	mov      r1, r4                   ; 02089C70 0410a0e1
	ldr      r0, [r0]                 ; 02089C74 000090e5
	bl       HeapFree                 ; 02089C78 9f7afeeb
	add      r1, sp, #4               ; 02089C7C 04108de2
	mov      r0, r5                   ; 02089C80 0500a0e1
	bl       Sub_02028D38             ; 02089C84 2b7cfeeb
	ldr      r3, [sp, #4]             ; 02089C88 04309de5
	mov      r2, #0                   ; 02089C8C 0020a0e3
	ldr      r0, [r3, #0x10]          ; 02089C90 100093e5
	str      r0, [sp]                 ; 02089C94 00008de5
	ldr      r0, [r6, #0x1c]          ; 02089C98 1c0096e5
	ldr      r1, [r6, #0x20]          ; 02089C9C 201096e5
	ldr      r3, [r3, #0x14]          ; 02089CA0 143093e5
	bl       Sub_0207B55C             ; 02089CA4 2cc6ffeb
	mov      r0, #1                   ; 02089CA8 0100a0e3
	add      sp, sp, #8               ; 02089CAC 08d08de2
	pop      {r4, r5, r6, pc}         ; 02089CB0 7080bde8
	.word    0x02173614          ; 02089CB4


Sub_02089CB8::
; General logic (not yet identified)
; arm at 0x02089CB8, 0x7C bytes
; calls: Sub_0200B584, Sub_0200B604
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02089CB8 70402de9
	mov      r4, r0                   ; 02089CBC 0040a0e1
	ldr      r0, [r4, #0xac]          ; 02089CC0 ac0094e5
	mov      r6, #0                   ; 02089CC4 0060a0e3
	add      r1, r0, r1, lsl #4       ; 02089CC8 011280e0
	ldr      r0, [r1, #0x24]          ; 02089CCC 240091e5
	mov      r5, #1                   ; 02089CD0 0150a0e3
	str      r0, [r4, #0xc8]          ; 02089CD4 c80084e5
	str      r6, [r4, #0xc0]          ; 02089CD8 c06084e5
	str      r6, [r4, #0xc4]          ; 02089CDC c46084e5
	str      r6, [r4, #0xcc]          ; 02089CE0 cc6084e5
	str      r5, [r4, #0xd0]          ; 02089CE4 d05084e5
	str      r6, [r4, #0xd4]          ; 02089CE8 d46084e5
	ldr      r1, [r1, #0x20]          ; 02089CEC 201091e5
	mov      r2, r6                   ; 02089CF0 0620a0e1
	add      r0, r4, #0x54            ; 02089CF4 540084e2
	bl       Sub_0200B584             ; 02089CF8 2106feeb
	cmp      r0, #0                   ; 02089CFC 000050e3
	moveq    r0, r6                   ; 02089D00 0600a001
	popeq    {r4, r5, r6, pc}         ; 02089D04 7080bd08
	ldr      r1, [r4, #0xcc]          ; 02089D08 cc1094e5
	add      r0, r4, #0x54            ; 02089D0C 540084e2
	add      r1, r4, r1, lsl #2       ; 02089D10 011184e0
	ldr      r1, [r1, #0xb8]          ; 02089D14 b81091e5
	mov      r2, #0x2000              ; 02089D18 022aa0e3
	bl       Sub_0200B604             ; 02089D1C 3806feeb
	ldr      r1, [r4, #0xcc]          ; 02089D20 cc1094e5
	add      r1, r4, r1, lsl #2       ; 02089D24 011184e0
	str      r0, [r1, #0xc0]          ; 02089D28 c00081e5
	mov      r0, r5                   ; 02089D2C 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02089D30 7080bde8


Sub_02089D34::
; General logic (not yet identified)
; arm at 0x02089D34, 0xE8 bytes
; calls: Sub_0200B13C, Sub_02008AEC, Sub_02008B30, Sub_0200B604
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02089D34 10402de9
	mov      r4, r0                   ; 02089D38 0040a0e1
	add      r0, r4, #0x54            ; 02089D3C 540084e2
	bl       Sub_0200B13C             ; 02089D40 fd04feeb
	cmp      r0, #0                   ; 02089D44 000050e3
	moveq    r0, #0                   ; 02089D48 0000a003
	popeq    {r4, pc}                 ; 02089D4C 1080bd08
	ldr      r3, [r4, #0xcc]          ; 02089D50 cc3094e5
	ldr      r2, [r4, #0xd0]          ; 02089D54 d02094e5
	mov      r1, #0                   ; 02089D58 0010a0e3
	ldr      r0, [r4, #0xd4]          ; 02089D5C d40094e5
	eor      r3, r3, #1               ; 02089D60 013023e2
	eor      r2, r2, #1               ; 02089D64 012022e2
	str      r3, [r4, #0xcc]          ; 02089D68 cc3084e5
	str      r2, [r4, #0xd0]          ; 02089D6C d02084e5
	str      r1, [r4, #0xf4]          ; 02089D70 f41084e5
	str      r1, [r4, #0xf8]          ; 02089D74 f81084e5
	cmp      r0, #0                   ; 02089D78 000050e3
	bne      .loc_02089DBC            ; 02089D7C 0e00001a
	add      r0, r4, r2, lsl #2       ; 02089D80 020184e0
	ldr      r1, [r4, #0xb4]          ; 02089D84 b41094e5
	ldr      r2, [r0, #0xb8]          ; 02089D88 b82090e5
	add      r0, r4, #0xe0            ; 02089D8C e00084e2
	bl       Sub_02008AEC             ; 02089D90 55fbfdeb
	ldr      r0, [r4, #0xd0]          ; 02089D94 d00094e5
	ldr      r2, [pc, #0x78]          ; 02089D98 78209fe5
	add      r0, r4, r0, lsl #2       ; 02089D9C 000184e0
	ldr      r1, [r0, #0xb8]          ; 02089DA0 b81090e5
	add      r0, r4, #0xe0            ; 02089DA4 e00084e2
	add      r1, r1, #4               ; 02089DA8 041081e2
	bl       Sub_02008B30             ; 02089DAC 5ffbfdeb
	mov      r1, #0x2000              ; 02089DB0 021aa0e3
	str      r0, [r4, #0xf4]          ; 02089DB4 f40084e5
	str      r1, [r4, #0xf8]          ; 02089DB8 f81084e5
.loc_02089DBC:
	ldr      r0, [r4, #0xd0]          ; 02089DBC d00094e5
	ldr      r2, [r4, #0xd4]          ; 02089DC0 d42094e5
	add      r0, r4, r0, lsl #2       ; 02089DC4 000184e0
	ldr      r0, [r0, #0xc0]          ; 02089DC8 c00090e5
	ldr      r1, [r4, #0xc8]          ; 02089DCC c81094e5
	add      r3, r2, r0               ; 02089DD0 003082e0
	add      r0, r3, #0x2000          ; 02089DD4 020a83e2
	mov      r2, #0x2000              ; 02089DD8 022aa0e3
	cmp      r0, r1                   ; 02089DDC 010050e1
	subhs    r2, r1, r3               ; 02089DE0 03204120
	str      r3, [r4, #0xd4]          ; 02089DE4 d43084e5
	cmp      r2, #0                   ; 02089DE8 000052e3
	ble      .loc_02089E10            ; 02089DEC 070000da
	ldr      r1, [r4, #0xcc]          ; 02089DF0 cc1094e5
	add      r0, r4, #0x54            ; 02089DF4 540084e2
	add      r1, r4, r1, lsl #2       ; 02089DF8 011184e0
	ldr      r1, [r1, #0xb8]          ; 02089DFC b81091e5
	bl       Sub_0200B604             ; 02089E00 ff05feeb
	ldr      r1, [r4, #0xcc]          ; 02089E04 cc1094e5
	add      r1, r4, r1, lsl #2       ; 02089E08 011184e0
	str      r0, [r1, #0xc0]          ; 02089E0C c00081e5
.loc_02089E10:
	mov      r0, #1                   ; 02089E10 0100a0e3
	pop      {r4, pc}                 ; 02089E14 1080bde8
	.word    0x00001FFC          ; 02089E18


Sub_02089E1C::
; General logic (not yet identified)
; arm at 0x02089E1C, 0x64 bytes
; calls: Sub_02008B30
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02089E1C 38402de9
	mov      r4, r0                   ; 02089E20 0040a0e1
	ldr      r3, [r4, #0xf8]          ; 02089E24 f83094e5
	cmp      r3, #0x2000              ; 02089E28 020a53e3
	movge    r0, #1                   ; 02089E2C 0100a0a3
	popge    {r3, r4, r5, pc}         ; 02089E30 3880bda8
	add      r0, r3, #0x2000          ; 02089E34 020a83e2
	cmp      r0, #0x2000              ; 02089E38 020a50e3
	ldr      r0, [r4, #0xd0]          ; 02089E3C d00094e5
	mov      r5, #0x2000              ; 02089E40 025aa0e3
	add      r0, r4, r0, lsl #2       ; 02089E44 000184e0
	ldr      r1, [r0, #0xb8]          ; 02089E48 b81090e5
	rsbgt    r5, r3, #0x2000          ; 02089E4C 025a63c2
	mov      r2, r5                   ; 02089E50 0520a0e1
	add      r0, r4, #0xe0            ; 02089E54 e00084e2
	add      r1, r1, r3               ; 02089E58 031081e0
	bl       Sub_02008B30             ; 02089E5C 33fbfdeb
	ldr      r1, [r4, #0xf8]          ; 02089E60 f81094e5
	str      r0, [r4, #0xf4]          ; 02089E64 f40084e5
	add      r0, r1, r5               ; 02089E68 050081e0
	str      r0, [r4, #0xf8]          ; 02089E6C f80084e5
	cmp      r0, #0x2000              ; 02089E70 020a50e3
	movge    r0, #1                   ; 02089E74 0100a0a3
	movlt    r0, #0                   ; 02089E78 0000a0b3
	pop      {r3, r4, r5, pc}         ; 02089E7C 3880bde8


Sub_02089E80::
; Leaf function (calls nothing)
; arm at 0x02089E80, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0xf4]          ; 02089E80 f40090e5
	cmp      r0, #0                   ; 02089E84 000050e3
	moveq    r0, #1                   ; 02089E88 0100a003
	movne    r0, #0                   ; 02089E8C 0000a013
	bx       lr                       ; 02089E90 1eff2fe1


Sub_02089E94::
; General logic (not yet identified)
; arm at 0x02089E94, 0x44 bytes
; calls: Sub_02028D38, Sub_0207B55C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02089E94 10402de9
	sub      sp, sp, #8               ; 02089E98 08d04de2
	mov      r4, r0                   ; 02089E9C 0040a0e1
	ldr      r0, [r4, #0xb4]          ; 02089EA0 b40094e5
	add      r1, sp, #4               ; 02089EA4 04108de2
	bl       Sub_02028D38             ; 02089EA8 a27bfeeb
	ldr      r3, [sp, #4]             ; 02089EAC 04309de5
	mov      r2, #0                   ; 02089EB0 0020a0e3
	ldr      r0, [r3, #0x10]          ; 02089EB4 100093e5
	str      r0, [sp]                 ; 02089EB8 00008de5
	ldr      r0, [r4, #0x1c]          ; 02089EBC 1c0094e5
	ldr      r1, [r4, #0x20]          ; 02089EC0 201094e5
	ldr      r3, [r3, #0x14]          ; 02089EC4 143093e5
	bl       Sub_0207B55C             ; 02089EC8 a3c5ffeb
	mov      r0, #1                   ; 02089ECC 0100a0e3
	add      sp, sp, #8               ; 02089ED0 08d08de2
	pop      {r4, pc}                 ; 02089ED4 1080bde8


Sub_02089ED8::
; General logic (not yet identified)
; arm at 0x02089ED8, 0x34 bytes
; calls: TaskCreate
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02089ED8 10402de9
	ldr      r4, [pc, #0x1c]          ; 02089EDC 1c409fe5
	mov      r2, #0                   ; 02089EE0 0020a0e3
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02089EE4 18009fe5
	ldr      r1, [pc, #0x18]          ; 02089EE8 18109fe5
	str      r2, [r4, #4]             ; 02089EEC 042084e5
	bl       TaskCreate               ; 02089EF0 4dbcffeb
	ldr      r0, [r0, #0x14]          ; 02089EF4 140090e5
	str      r0, [r4]                 ; 02089EF8 000084e5
	pop      {r4, pc}                 ; 02089EFC 1080bde8
	.word    0x0223113C          ; 02089F00
	; func pointer -> Sub_02089F0C
	.word    0x02089F0C          ; 02089F04
	.word    0x0000F00B          ; 02089F08


Sub_02089F0C::
; Contains a loop
; arm at 0x02089F0C, 0x50 bytes
; calls: AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02089F0C f8402de9
	ldr      r5, [pc, #0x3c]          ; 02089F10 3c509fe5
	ldr      r7, [r5, #4]             ; 02089F14 047095e5
	cmp      r7, #0                   ; 02089F18 000057e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02089F1C f880bd08
	ldr      r4, [pc, #0x30]          ; 02089F20 30409fe5
.loc_02089F24:
	cmp      r7, #0                   ; 02089F24 000057e3
	ldr      r6, [r7]                 ; 02089F28 006097e5
	beq      .loc_02089F34            ; 02089F2C 0000000a
	bl       AllocCountDec            ; 02089F30 7ec0ffeb
.loc_02089F34:
	ldr      r0, [r4]                 ; 02089F34 000094e5
	mov      r1, r7                   ; 02089F38 0710a0e1
	bl       HeapFree                 ; 02089F3C ee79feeb
	mov      r7, r6                   ; 02089F40 0670a0e1
	str      r6, [r5, #4]             ; 02089F44 046085e5
	cmp      r6, #0                   ; 02089F48 000056e3
	bne      .loc_02089F24            ; 02089F4C f4ffff1a
	pop      {r3, r4, r5, r6, r7, pc} ; 02089F50 f880bde8
	.word    0x0223113C          ; 02089F54
	.word    0x02173614          ; 02089F58


Sub_02089F5C::
; General logic (not yet identified)
; arm at 0x02089F5C, 0x58 bytes
; calls: HeapAlloc, AllocCountInc
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02089F5C 10402de9
	ldr      r1, [pc, #0x44]          ; 02089F60 44109fe5
	ldr      r1, [r1]                 ; 02089F64 001091e5
	cmp      r1, #0                   ; 02089F68 000051e3
	moveq    r0, #0                   ; 02089F6C 0000a003
	popeq    {r4, pc}                 ; 02089F70 1080bd08
	ldr      r2, [pc, #0x34]          ; 02089F74 34209fe5
	add      r1, r0, #4               ; 02089F78 041080e2
	ldr      r0, [r2]                 ; 02089F7C 000092e5
	mvn      r2, #3                   ; 02089F80 0320e0e3
	bl       HeapAlloc                ; 02089F84 d079feeb
	movs     r4, r0                   ; 02089F88 0040b0e1
	beq      .loc_02089F94            ; 02089F8C 0000000a
	bl       AllocCountInc            ; 02089F90 60c0ffeb
.loc_02089F94:
	ldr      r1, [pc, #0x10]          ; 02089F94 10109fe5
	add      r0, r4, #4               ; 02089F98 040084e2
	ldr      r2, [r1, #4]             ; 02089F9C 042091e5
	str      r2, [r4]                 ; 02089FA0 002084e5
	str      r4, [r1, #4]             ; 02089FA4 044081e5
	pop      {r4, pc}                 ; 02089FA8 1080bde8
	.word    0x0223113C          ; 02089FAC
	.word    0x02173614          ; 02089FB0


BitsetSet::
; General logic (not yet identified)
; arm at 0x02089FB4, 0x50 bytes
; calls: BitsetTest
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02089FB4 38402de9
	movs     r4, r1                   ; 02089FB8 0140b0e1
	mov      r5, r0                   ; 02089FBC 0050a0e1
	beq      .loc_02089FCC            ; 02089FC0 0100000a
	cmp      r5, #0                   ; 02089FC4 000055e3
	bge      .loc_02089FD4            ; 02089FC8 010000aa
.loc_02089FCC:
	mov      r0, #0                   ; 02089FCC 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02089FD0 3880bde8
.loc_02089FD4:
	bl       BitsetTest               ; 02089FD4 1f0000eb
	asr      r1, r5, #4               ; 02089FD8 4512a0e1
	add      r1, r5, r1, lsr #27      ; 02089FDC a11d85e0
	asr      ip, r1, #5               ; 02089FE0 c1c2a0e1
	lsr      r2, r5, #0x1f            ; 02089FE4 a52fa0e1
	rsb      r1, r2, r5, lsl #27      ; 02089FE8 851d62e0
	ldr      r3, [r4, ip, lsl #2]     ; 02089FEC 0c3194e7
	add      r1, r2, r1, ror #27      ; 02089FF0 e11d82e0
	mov      r2, #1                   ; 02089FF4 0120a0e3
	orr      r1, r3, r2, lsl r1       ; 02089FF8 121183e1
	str      r1, [r4, ip, lsl #2]     ; 02089FFC 0c1184e7
	pop      {r3, r4, r5, pc}         ; 0208A000 3880bde8


BitsetClear::
; General logic (not yet identified)
; arm at 0x0208A004, 0x54 bytes
; calls: BitsetTest
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208A004 38402de9
	movs     r4, r1                   ; 0208A008 0140b0e1
	mov      r5, r0                   ; 0208A00C 0050a0e1
	beq      .loc_0208A01C            ; 0208A010 0100000a
	cmp      r5, #0                   ; 0208A014 000055e3
	bge      .loc_0208A024            ; 0208A018 010000aa
.loc_0208A01C:
	mov      r0, #0                   ; 0208A01C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0208A020 3880bde8
.loc_0208A024:
	bl       BitsetTest               ; 0208A024 0b0000eb
	asr      r1, r5, #4               ; 0208A028 4512a0e1
	lsr      r3, r5, #0x1f            ; 0208A02C a53fa0e1
	add      r1, r5, r1, lsr #27      ; 0208A030 a11d85e0
	rsb      r2, r3, r5, lsl #27      ; 0208A034 852d63e0
	asr      ip, r1, #5               ; 0208A038 c1c2a0e1
	add      r1, r3, r2, ror #27      ; 0208A03C e21d83e0
	mov      r2, #1                   ; 0208A040 0120a0e3
	mvn      r1, r2, lsl r1           ; 0208A044 1211e0e1
	ldr      r2, [r4, ip, lsl #2]     ; 0208A048 0c2194e7
	and      r1, r2, r1               ; 0208A04C 011002e0
	str      r1, [r4, ip, lsl #2]     ; 0208A050 0c1184e7
	pop      {r3, r4, r5, pc}         ; 0208A054 3880bde8


BitsetTest::
; Leaf function (calls nothing)
; arm at 0x0208A058, 0x44 bytes
; called from 3 known site(s)
	.arm
	cmp      r1, #0                   ; 0208A058 000051e3
	beq      .loc_0208A068            ; 0208A05C 0100000a
	cmp      r0, #0                   ; 0208A060 000050e3
	bge      .loc_0208A070            ; 0208A064 010000aa
.loc_0208A068:
	mov      r0, #0                   ; 0208A068 0000a0e3
	bx       lr                       ; 0208A06C 1eff2fe1
.loc_0208A070:
	asr      r2, r0, #4               ; 0208A070 4022a0e1
	add      r3, r0, r2, lsr #27      ; 0208A074 a23d80e0
	lsr      r2, r0, #0x1f            ; 0208A078 a02fa0e1
	asr      r3, r3, #5               ; 0208A07C c332a0e1
	rsb      r0, r2, r0, lsl #27      ; 0208A080 800d62e0
	add      r2, r2, r0, ror #27      ; 0208A084 e02d82e0
	ldr      r1, [r1, r3, lsl #2]     ; 0208A088 031191e7
	mov      r0, #1                   ; 0208A08C 0100a0e3
	tst      r1, r0, lsl r2           ; 0208A090 100211e1
	moveq    r0, #0                   ; 0208A094 0000a003
	bx       lr                       ; 0208A098 1eff2fe1


Sub_0208A09C::
; General logic (not yet identified)
; arm at 0x0208A09C, 0x54 bytes
; calls: TaskGetCurrent, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0208A09C 10402de9
	bl       TaskGetCurrent           ; 0208A0A0 26bcffeb
	mov      r4, r0                   ; 0208A0A4 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 0208A0A8 1c0094e5
	cmp      r0, #0                   ; 0208A0AC 000050e3
	bgt      .loc_0208A0E4            ; 0208A0B0 0b0000ca
	ldr      r0, [r4, #0x20]          ; 0208A0B4 200094e5
	cmp      r0, #0                   ; 0208A0B8 000050e3
	bne      .loc_0208A0C4            ; 0208A0BC 0000001a
	b        .loc_0208A0CC            ; 0208A0C0 010000ea
.loc_0208A0C4:
	cmp      r0, #1                   ; 0208A0C4 010050e3
	bne      .loc_0208A0D8            ; 0208A0C8 0200001a
.loc_0208A0CC:
	ldr      r0, [r4, #0x28]          ; 0208A0CC 280094e5
	ldr      r1, [r4, #0x24]          ; 0208A0D0 241094e5
	blx      r1                       ; 0208A0D4 31ff2fe1
.loc_0208A0D8:
	mov      r0, r4                   ; 0208A0D8 0400a0e1
	bl       TaskDelete               ; 0208A0DC 0dbcffeb
	pop      {r4, pc}                 ; 0208A0E0 1080bde8
.loc_0208A0E4:
	sub      r0, r0, #1               ; 0208A0E4 010040e2
	str      r0, [r4, #0x1c]          ; 0208A0E8 1c0084e5
	pop      {r4, pc}                 ; 0208A0EC 1080bde8


Sub_0208A0F0::
; General logic (not yet identified)
; arm at 0x0208A0F0, 0x38 bytes
; calls: TaskCreate
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208A0F0 70402de9
	mov      r6, r0                   ; 0208A0F4 0060a0e1
	; func pointer
	ldr      r0, [pc, #0x24]          ; 0208A0F8 24009fe5
	mov      r5, r2                   ; 0208A0FC 0250a0e1
	mov      r4, r3                   ; 0208A100 0340a0e1
	bl       TaskCreate               ; 0208A104 c8bbffeb
	str      r6, [r0, #0x1c]          ; 0208A108 1c6080e5
	mov      r1, #1                   ; 0208A10C 0110a0e3
	str      r1, [r0, #0x20]          ; 0208A110 201080e5
	str      r5, [r0, #0x24]          ; 0208A114 245080e5
	str      r4, [r0, #0x28]          ; 0208A118 284080e5
	ldr      r0, [r0, #0x14]          ; 0208A11C 140090e5
	pop      {r4, r5, r6, pc}         ; 0208A120 7080bde8
	; func pointer -> Sub_0208A09C
	.word    0x0208A09C          ; 0208A124


FsLookupPath::
; General logic (not yet identified)
; arm at 0x0208A128, 0x2C bytes
; calls: Sub_0200B318
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 0208A128 08402de9
	movs     r2, r0                   ; 0208A12C 0020b0e1
	moveq    r0, #0                   ; 0208A130 0000a003
	popeq    {r3, pc}                 ; 0208A134 0880bd08
	cmp      r1, #0                   ; 0208A138 000051e3
	moveq    r0, #0                   ; 0208A13C 0000a003
	popeq    {r3, pc}                 ; 0208A140 0880bd08
	mov      r0, r1                   ; 0208A144 0100a0e1
	mov      r1, r2                   ; 0208A148 0210a0e1
	bl       Sub_0200B318             ; 0208A14C 7104feeb
	pop      {r3, pc}                 ; 0208A150 0880bde8


Thunk_0208A154::
; Thunk/veneer: forwards control to another routine
; arm at 0x0208A154, 0x10 bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0208A154 04c09fe5
	mov      r1, #0                   ; 0208A158 0010a0e3
	bx       ip                       ; 0208A15C 1cff2fe1
	; func pointer -> Sub_0208A164
	.word    0x0208A164          ; 0208A160


Sub_0208A164::
; General logic (not yet identified)
; arm at 0x0208A164, 0x4C bytes
; calls: FsLookupPath, Sub_0208A214
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208A164 38402de9
	sub      sp, sp, #8               ; 0208A168 08d04de2
	cmp      r0, #0                   ; 0208A16C 000050e3
	mov      r5, r1                   ; 0208A170 0150a0e1
	addeq    sp, sp, #8               ; 0208A174 08d08d02
	moveq    r0, #0                   ; 0208A178 0000a003
	popeq    {r3, r4, r5, pc}         ; 0208A17C 3880bd08
	add      r4, sp, #0               ; 0208A180 00408de2
	mov      r1, r4                   ; 0208A184 0410a0e1
	bl       FsLookupPath             ; 0208A188 e6ffffeb
	cmp      r0, #0                   ; 0208A18C 000050e3
	addeq    sp, sp, #8               ; 0208A190 08d08d02
	moveq    r0, #0                   ; 0208A194 0000a003
	popeq    {r3, r4, r5, pc}         ; 0208A198 3880bd08
	mov      r2, r5                   ; 0208A19C 0520a0e1
	ldm      r4, {r0, r1}             ; 0208A1A0 030094e8
	bl       Sub_0208A214             ; 0208A1A4 1a0000eb
	add      sp, sp, #8               ; 0208A1A8 08d08de2
	pop      {r3, r4, r5, pc}         ; 0208A1AC 3880bde8


FsLoadFile::
; Thunk/veneer: forwards control to another routine
; arm at 0x0208A1B0, 0x10 bytes
; called from 5 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0208A1B0 04c09fe5
	mov      r2, #0                   ; 0208A1B4 0020a0e3
	bx       ip                       ; 0208A1B8 1cff2fe1
	; func pointer -> ScriptSub_0208A1C0
	.word    0x0208A1C0          ; 0208A1BC


ScriptSub_0208A1C0::
; General logic (not yet identified)
; arm at 0x0208A1C0, 0x54 bytes
; calls: FsLookupPath, Sub_0208A270
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208A1C0 70402de9
	sub      sp, sp, #8               ; 0208A1C4 08d04de2
	cmp      r0, #0                   ; 0208A1C8 000050e3
	mov      r6, r1                   ; 0208A1CC 0160a0e1
	mov      r5, r2                   ; 0208A1D0 0250a0e1
	addeq    sp, sp, #8               ; 0208A1D4 08d08d02
	moveq    r0, #0                   ; 0208A1D8 0000a003
	popeq    {r4, r5, r6, pc}         ; 0208A1DC 7080bd08
	add      r4, sp, #0               ; 0208A1E0 00408de2
	mov      r1, r4                   ; 0208A1E4 0410a0e1
	bl       FsLookupPath             ; 0208A1E8 ceffffeb
	cmp      r0, #0                   ; 0208A1EC 000050e3
	addeq    sp, sp, #8               ; 0208A1F0 08d08d02
	moveq    r0, #0                   ; 0208A1F4 0000a003
	popeq    {r4, r5, r6, pc}         ; 0208A1F8 7080bd08
	mov      r2, r6                   ; 0208A1FC 0620a0e1
	mov      r3, r5                   ; 0208A200 0530a0e1
	ldm      r4, {r0, r1}             ; 0208A204 030094e8
	bl       Sub_0208A270             ; 0208A208 180000eb
	add      sp, sp, #8               ; 0208A20C 08d08de2
	pop      {r4, r5, r6, pc}         ; 0208A210 7080bde8


Sub_0208A214::
; General logic (not yet identified)
; arm at 0x0208A214, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0208A214 0f002de9


Sub_0208A218::
; General logic (not yet identified)
; arm at 0x0208A218, 0x24 bytes
; calls: Sub_0208A338
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0208A218 08402de9
	add      r0, sp, #8               ; 0208A21C 08008de2
	mov      r3, #0                   ; 0208A220 0030a0e3
	str      r3, [sp]                 ; 0208A224 00308de5
	ldm      r0, {r0, r1}             ; 0208A228 030090e8
	bl       Sub_0208A338             ; 0208A22C 410000eb
	pop      {r3, lr}                 ; 0208A230 0840bde8
	add      sp, sp, #0x10            ; 0208A234 10d08de2
	bx       lr                       ; 0208A238 1eff2fe1


Sub_0208A23C::
; General logic (not yet identified)
; arm at 0x0208A23C, 0x4 bytes
; called from 8 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0208A23C 0f002de9


Sub_0208A240::
; General logic (not yet identified)
; arm at 0x0208A240, 0x30 bytes
; calls: Sub_0208A4F8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0208A240 08402de9
	sub      sp, sp, #8               ; 0208A244 08d04de2
	mov      r3, #0                   ; 0208A248 0030a0e3
	add      r0, sp, #0x10            ; 0208A24C 10008de2
	str      r3, [sp]                 ; 0208A250 00308de5
	str      r3, [sp, #4]             ; 0208A254 04308de5
	ldm      r0, {r0, r1}             ; 0208A258 030090e8
	bl       Sub_0208A4F8             ; 0208A25C a50000eb
	add      sp, sp, #8               ; 0208A260 08d08de2
	pop      {r3, lr}                 ; 0208A264 0840bde8
	add      sp, sp, #0x10            ; 0208A268 10d08de2
	bx       lr                       ; 0208A26C 1eff2fe1


Sub_0208A270::
; General logic (not yet identified)
; arm at 0x0208A270, 0x34 bytes
; calls: Sub_0208A4F8
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0208A270 0f002de9
	push     {r3, lr}                 ; 0208A274 08402de9
	sub      sp, sp, #8               ; 0208A278 08d04de2
	mov      r1, #0                   ; 0208A27C 0010a0e3
	str      r1, [sp]                 ; 0208A280 00108de5
	add      r0, sp, #0x10            ; 0208A284 10008de2
	str      r1, [sp, #4]             ; 0208A288 04108de5
	ldm      r0, {r0, r1}             ; 0208A28C 030090e8
	bl       Sub_0208A4F8             ; 0208A290 980000eb
	add      sp, sp, #8               ; 0208A294 08d08de2
	pop      {r3, lr}                 ; 0208A298 0840bde8
	add      sp, sp, #0x10            ; 0208A29C 10d08de2
	bx       lr                       ; 0208A2A0 1eff2fe1


FsReadFileRange::
; General logic (not yet identified)
; arm at 0x0208A2A4, 0x5C bytes
; calls: FsLookupPath, FsReadRange
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0208A2A4 f0402de9
	sub      sp, sp, #0xc             ; 0208A2A8 0cd04de2
	cmp      r0, #0                   ; 0208A2AC 000050e3
	mov      r7, r1                   ; 0208A2B0 0170a0e1
	mov      r6, r2                   ; 0208A2B4 0260a0e1
	mov      r5, r3                   ; 0208A2B8 0350a0e1
	addeq    sp, sp, #0xc             ; 0208A2BC 0cd08d02
	moveq    r0, #0                   ; 0208A2C0 0000a003
	popeq    {r4, r5, r6, r7, pc}     ; 0208A2C4 f080bd08
	add      r4, sp, #4               ; 0208A2C8 04408de2
	mov      r1, r4                   ; 0208A2CC 0410a0e1
	bl       FsLookupPath             ; 0208A2D0 94ffffeb
	cmp      r0, #0                   ; 0208A2D4 000050e3
	addeq    sp, sp, #0xc             ; 0208A2D8 0cd08d02
	moveq    r0, #0                   ; 0208A2DC 0000a003
	popeq    {r4, r5, r6, r7, pc}     ; 0208A2E0 f080bd08
	str      r5, [sp]                 ; 0208A2E4 00508de5
	mov      r2, r7                   ; 0208A2E8 0720a0e1
	mov      r3, r6                   ; 0208A2EC 0630a0e1
	ldm      r4, {r0, r1}             ; 0208A2F0 030094e8
	bl       FsReadRange              ; 0208A2F4 010000eb
	add      sp, sp, #0xc             ; 0208A2F8 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0208A2FC f080bde8


FsReadRange::
; General logic (not yet identified)
; arm at 0x0208A300, 0x38 bytes
; calls: Sub_0208A4F8
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0208A300 0f002de9
	push     {r3, lr}                 ; 0208A304 08402de9
	sub      sp, sp, #8               ; 0208A308 08d04de2
	ldr      r1, [sp, #0x20]          ; 0208A30C 20109de5
	str      r3, [sp]                 ; 0208A310 00308de5
	add      r0, sp, #0x10            ; 0208A314 10008de2
	str      r1, [sp, #4]             ; 0208A318 04108de5
	mov      r3, #0                   ; 0208A31C 0030a0e3
	ldm      r0, {r0, r1}             ; 0208A320 030090e8
	bl       Sub_0208A4F8             ; 0208A324 730000eb
	add      sp, sp, #8               ; 0208A328 08d08de2
	pop      {r3, lr}                 ; 0208A32C 0840bde8
	add      sp, sp, #0x10            ; 0208A330 10d08de2
	bx       lr                       ; 0208A334 1eff2fe1


Sub_0208A338::
; General logic (not yet identified)
; arm at 0x0208A338, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0208A338 0f002de9


Sub_0208A33C::
; General logic (not yet identified)
; arm at 0x0208A33C, 0x1BC bytes
; calls: Sub_0200B2EC, Sub_0200B3E4, Thunk_0200B68C, HeapAlloc, AllocCountInc, Sub_0200B4C0, Sub_0200B5B0, AllocCountDec ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208A33C f0412de9
	sub      sp, sp, #0x48            ; 0208A340 48d04de2
	add      r8, sp, #0               ; 0208A344 00808de2
	mov      r0, r8                   ; 0208A348 0800a0e1
	mov      r6, r2                   ; 0208A34C 0260a0e1
	mov      r5, r3                   ; 0208A350 0350a0e1
	ldr      r7, [pc, #0x198]         ; 0208A354 98719fe5
	mov      r4, #0                   ; 0208A358 0040a0e3
	bl       Sub_0200B2EC             ; 0208A35C e203feeb
	add      r1, sp, #0x60            ; 0208A360 60108de2
	mov      r0, r8                   ; 0208A364 0800a0e1
	ldm      r1, {r1, r2}             ; 0208A368 060091e8
	bl       Sub_0200B3E4             ; 0208A36C 1c04feeb
	cmp      r0, #0                   ; 0208A370 000050e3
	beq      .loc_0208A4E0            ; 0208A374 5900000a
	mov      r0, r8                   ; 0208A378 0800a0e1
	bl       Thunk_0200B68C           ; 0208A37C c204feeb
	mov      r8, r0                   ; 0208A380 0080a0e1
	cmp      r5, #0                   ; 0208A384 000055e3
	beq      .loc_0208A3A8            ; 0208A388 0600000a
	ldr      r0, [sp, #0x70]          ; 0208A38C 70009de5
	cmp      r0, r8                   ; 0208A390 080050e1
	addlo    sp, sp, #0x48            ; 0208A394 48d08d32
	movlo    r0, r4                   ; 0208A398 0400a031
	poplo    {r4, r5, r6, r7, r8, lr} ; 0208A39C f041bd38
	addlo    sp, sp, #0x10            ; 0208A3A0 10d08d32
	bxlo     lr                       ; 0208A3A4 1eff2f31
.loc_0208A3A8:
	cmp      r8, #0                   ; 0208A3A8 000058e3
	beq      .loc_0208A4E0            ; 0208A3AC 4b00000a
	mov      r4, r5                   ; 0208A3B0 0540a0e1
	cmp      r5, #0                   ; 0208A3B4 000055e3
	bne      .loc_0208A420            ; 0208A3B8 1800001a
	cmp      r6, #0                   ; 0208A3BC 000056e3
	bne      .loc_0208A3E4            ; 0208A3C0 0700001a
	ldr      r0, [r7]                 ; 0208A3C4 000097e5
	mov      r1, r8                   ; 0208A3C8 0810a0e1
	mov      r2, #4                   ; 0208A3CC 0420a0e3
	bl       HeapAlloc                ; 0208A3D0 bd78feeb
	movs     r4, r0                   ; 0208A3D4 0040b0e1
	beq      .loc_0208A420            ; 0208A3D8 1000000a
	bl       AllocCountInc            ; 0208A3DC 4dbfffeb
	b        .loc_0208A420            ; 0208A3E0 0e0000ea
.loc_0208A3E4:
	cmp      r6, #0                   ; 0208A3E4 000056e3
	ldr      r0, [r7]                 ; 0208A3E8 000097e5
	mov      r1, r8                   ; 0208A3EC 0810a0e1
	bne      .loc_0208A40C            ; 0208A3F0 0500001a
	mov      r2, #4                   ; 0208A3F4 0420a0e3
	bl       HeapAlloc                ; 0208A3F8 b378feeb
	movs     r4, r0                   ; 0208A3FC 0040b0e1
	beq      .loc_0208A420            ; 0208A400 0600000a
	bl       AllocCountInc            ; 0208A404 43bfffeb
	b        .loc_0208A420            ; 0208A408 040000ea
.loc_0208A40C:
	mov      r2, r6                   ; 0208A40C 0620a0e1
	bl       HeapAlloc                ; 0208A410 ad78feeb
	movs     r4, r0                   ; 0208A414 0040b0e1
	beq      .loc_0208A420            ; 0208A418 0000000a
	bl       AllocCountInc            ; 0208A41C 3dbfffeb
.loc_0208A420:
	cmp      r4, #0                   ; 0208A420 000054e3
	bne      .loc_0208A444            ; 0208A424 0600001a
	add      r0, sp, #0               ; 0208A428 00008de2
	bl       Sub_0200B4C0             ; 0208A42C 2304feeb
	add      sp, sp, #0x48            ; 0208A430 48d08de2
	mov      r0, #0                   ; 0208A434 0000a0e3
	pop      {r4, r5, r6, r7, r8, lr} ; 0208A438 f041bde8
	add      sp, sp, #0x10            ; 0208A43C 10d08de2
	bx       lr                       ; 0208A440 1eff2fe1
.loc_0208A444:
	add      r6, sp, #0               ; 0208A444 00608de2
	mov      r1, r4                   ; 0208A448 0410a0e1
	mov      r0, r6                   ; 0208A44C 0600a0e1
	mov      r2, r8                   ; 0208A450 0820a0e1
	bl       Sub_0200B5B0             ; 0208A454 5504feeb
	cmn      r0, #1                   ; 0208A458 010070e3
	bne      .loc_0208A49C            ; 0208A45C 0e00001a
	cmp      r5, #0                   ; 0208A460 000055e3
	beq      .loc_0208A480            ; 0208A464 0500000a
	cmp      r4, #0                   ; 0208A468 000054e3
	beq      .loc_0208A474            ; 0208A46C 0000000a
	bl       AllocCountDec            ; 0208A470 2ebfffeb
.loc_0208A474:
	ldr      r0, [r7]                 ; 0208A474 000097e5
	mov      r1, r4                   ; 0208A478 0410a0e1
	bl       HeapFree                 ; 0208A47C 9e78feeb
.loc_0208A480:
	add      r0, sp, #0               ; 0208A480 00008de2
	bl       Sub_0200B4C0             ; 0208A484 0d04feeb
	add      sp, sp, #0x48            ; 0208A488 48d08de2
	mov      r0, #0                   ; 0208A48C 0000a0e3
	pop      {r4, r5, r6, r7, r8, lr} ; 0208A490 f041bde8
	add      sp, sp, #0x10            ; 0208A494 10d08de2
	bx       lr                       ; 0208A498 1eff2fe1
.loc_0208A49C:
	mov      r0, r6                   ; 0208A49C 0600a0e1
	bl       Sub_0200B4C0             ; 0208A4A0 0604feeb
	cmp      r0, #0                   ; 0208A4A4 000050e3
	bne      .loc_0208A4E0            ; 0208A4A8 0c00001a
	cmp      r5, #0                   ; 0208A4AC 000055e3
	beq      .loc_0208A4CC            ; 0208A4B0 0500000a
	cmp      r4, #0                   ; 0208A4B4 000054e3
	beq      .loc_0208A4C0            ; 0208A4B8 0000000a
	bl       AllocCountDec            ; 0208A4BC 1bbfffeb
.loc_0208A4C0:
	ldr      r0, [r7]                 ; 0208A4C0 000097e5
	mov      r1, r4                   ; 0208A4C4 0410a0e1
	bl       HeapFree                 ; 0208A4C8 8b78feeb
.loc_0208A4CC:
	add      sp, sp, #0x48            ; 0208A4CC 48d08de2
	mov      r0, #0                   ; 0208A4D0 0000a0e3
	pop      {r4, r5, r6, r7, r8, lr} ; 0208A4D4 f041bde8
	add      sp, sp, #0x10            ; 0208A4D8 10d08de2
	bx       lr                       ; 0208A4DC 1eff2fe1
.loc_0208A4E0:
	mov      r0, r4                   ; 0208A4E0 0400a0e1
	add      sp, sp, #0x48            ; 0208A4E4 48d08de2
	pop      {r4, r5, r6, r7, r8, lr} ; 0208A4E8 f041bde8
	add      sp, sp, #0x10            ; 0208A4EC 10d08de2
	bx       lr                       ; 0208A4F0 1eff2fe1
	.word    0x02173614          ; 0208A4F4


Sub_0208A4F8::
; General logic (not yet identified)
; arm at 0x0208A4F8, 0x3E8 bytes
; calls: Sub_0200B2EC, Sub_0200B3E4, Sub_0200B584, Sub_0200B4C0, Sub_0200B5B0, HeapAlloc, AllocCountInc, AllocCountDec ...
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0208A4F8 0f002de9
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A4FC f8432de9
	sub      sp, sp, #0x58            ; 0208A500 58d04de2
	add      r4, sp, #0x10            ; 0208A504 10408de2
	mov      r0, r4                   ; 0208A508 0400a0e1
	mov      sb, r2                   ; 0208A50C 0290a0e1
	mov      r6, r3                   ; 0208A510 0360a0e1
	ldr      r5, [sp, #0x88]          ; 0208A514 88509de5
	mov      r8, #0                   ; 0208A518 0080a0e3
	ldr      r7, [pc, #0x3b8]         ; 0208A51C b8739fe5
	bl       Sub_0200B2EC             ; 0208A520 7103feeb
	add      r1, sp, #0x78            ; 0208A524 78108de2
	mov      r0, r4                   ; 0208A528 0400a0e1
	ldm      r1, {r1, r2}             ; 0208A52C 060091e8
	bl       Sub_0200B3E4             ; 0208A530 ab03feeb
	cmp      r0, #0                   ; 0208A534 000050e3
	addeq    sp, sp, #0x58            ; 0208A538 58d08d02
	moveq    r0, r8                   ; 0208A53C 0800a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A540 f843bd08
	addeq    sp, sp, #0x10            ; 0208A544 10d08d02
	bxeq     lr                       ; 0208A548 1eff2f01
	lsl      r1, sb, #4               ; 0208A54C 0912a0e1
	mov      r0, r4                   ; 0208A550 0400a0e1
	mov      r2, r8                   ; 0208A554 0820a0e1
	add      r1, r1, #0x10            ; 0208A558 101081e2
	bl       Sub_0200B584             ; 0208A55C 0804feeb
	cmp      r0, #0                   ; 0208A560 000050e3
	bne      .loc_0208A584            ; 0208A564 0600001a
	mov      r0, r4                   ; 0208A568 0400a0e1
	bl       Sub_0200B4C0             ; 0208A56C d303feeb
	add      sp, sp, #0x58            ; 0208A570 58d08de2
	mov      r0, r8                   ; 0208A574 0800a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A578 f843bde8
	add      sp, sp, #0x10            ; 0208A57C 10d08de2
	bx       lr                       ; 0208A580 1eff2fe1
.loc_0208A584:
	add      r1, sp, #0               ; 0208A584 00108de2
	mov      r0, r4                   ; 0208A588 0400a0e1
	mov      r2, #0x10                ; 0208A58C 1020a0e3
	bl       Sub_0200B5B0             ; 0208A590 0604feeb
	cmp      r0, #0x10                ; 0208A594 100050e3
	beq      .loc_0208A5B8            ; 0208A598 0600000a
	mov      r0, r4                   ; 0208A59C 0400a0e1
	bl       Sub_0200B4C0             ; 0208A5A0 c603feeb
	add      sp, sp, #0x58            ; 0208A5A4 58d08de2
	mov      r0, r8                   ; 0208A5A8 0800a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A5AC f843bde8
	add      sp, sp, #0x10            ; 0208A5B0 10d08de2
	bx       lr                       ; 0208A5B4 1eff2fe1
.loc_0208A5B8:
	cmp      r5, #0                   ; 0208A5B8 000055e3
	beq      .loc_0208A5E0            ; 0208A5BC 0700000a
	ldr      r1, [sp, #0x8c]          ; 0208A5C0 8c109de5
	ldr      r0, [sp, #4]             ; 0208A5C4 04009de5
	cmp      r1, r0                   ; 0208A5C8 000051e1
	addlo    sp, sp, #0x58            ; 0208A5CC 58d08d32
	movlo    r0, r8                   ; 0208A5D0 0800a031
	poplo    {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A5D4 f843bd38
	addlo    sp, sp, #0x10            ; 0208A5D8 10d08d32
	bxlo     lr                       ; 0208A5DC 1eff2f31
.loc_0208A5E0:
	ldr      r1, [sp]                 ; 0208A5E0 00109de5
	mov      r0, r4                   ; 0208A5E4 0400a0e1
	mov      r2, r8                   ; 0208A5E8 0820a0e1
	bl       Sub_0200B584             ; 0208A5EC e403feeb
	cmp      r0, #0                   ; 0208A5F0 000050e3
	bne      .loc_0208A614            ; 0208A5F4 0600001a
	mov      r0, r4                   ; 0208A5F8 0400a0e1
	bl       Sub_0200B4C0             ; 0208A5FC af03feeb
	add      sp, sp, #0x58            ; 0208A600 58d08de2
	mov      r0, r8                   ; 0208A604 0800a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A608 f843bde8
	add      sp, sp, #0x10            ; 0208A60C 10d08de2
	bx       lr                       ; 0208A610 1eff2fe1
.loc_0208A614:
	mov      r4, r5                   ; 0208A614 0540a0e1
	cmp      r5, #0                   ; 0208A618 000055e3
	bne      .loc_0208A684            ; 0208A61C 1800001a
	cmp      r6, #0                   ; 0208A620 000056e3
	bne      .loc_0208A648            ; 0208A624 0700001a
	ldr      r0, [r7]                 ; 0208A628 000097e5
	ldr      r1, [sp, #4]             ; 0208A62C 04109de5
	mov      r2, #4                   ; 0208A630 0420a0e3
	bl       HeapAlloc                ; 0208A634 2478feeb
	movs     r4, r0                   ; 0208A638 0040b0e1
	beq      .loc_0208A684            ; 0208A63C 1000000a
	bl       AllocCountInc            ; 0208A640 b4beffeb
	b        .loc_0208A684            ; 0208A644 0e0000ea
.loc_0208A648:
	cmp      r6, #0                   ; 0208A648 000056e3
	ldr      r1, [sp, #4]             ; 0208A64C 04109de5
	ldr      r0, [r7]                 ; 0208A650 000097e5
	bne      .loc_0208A670            ; 0208A654 0500001a
	mov      r2, #4                   ; 0208A658 0420a0e3
	bl       HeapAlloc                ; 0208A65C 1a78feeb
	movs     r4, r0                   ; 0208A660 0040b0e1
	beq      .loc_0208A684            ; 0208A664 0600000a
	bl       AllocCountInc            ; 0208A668 aabeffeb
	b        .loc_0208A684            ; 0208A66C 040000ea
.loc_0208A670:
	mov      r2, r6                   ; 0208A670 0620a0e1
	bl       HeapAlloc                ; 0208A674 1478feeb
	movs     r4, r0                   ; 0208A678 0040b0e1
	beq      .loc_0208A684            ; 0208A67C 0000000a
	bl       AllocCountInc            ; 0208A680 a4beffeb
.loc_0208A684:
	cmp      r4, #0                   ; 0208A684 000054e3
	bne      .loc_0208A6A8            ; 0208A688 0600001a
	add      r0, sp, #0x10            ; 0208A68C 10008de2
	bl       Sub_0200B4C0             ; 0208A690 8a03feeb
	add      sp, sp, #0x58            ; 0208A694 58d08de2
	mov      r0, #0                   ; 0208A698 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A69C f843bde8
	add      sp, sp, #0x10            ; 0208A6A0 10d08de2
	bx       lr                       ; 0208A6A4 1eff2fe1
.loc_0208A6A8:
	ldr      r0, [sp, #0xc]           ; 0208A6A8 0c009de5
	tst      r0, #0x80000000          ; 0208A6AC 020110e3
	beq      .loc_0208A70C            ; 0208A6B0 1500000a
	ldr      r2, [sp, #8]             ; 0208A6B4 08209de5
	add      r0, sp, #0x10            ; 0208A6B8 10008de2
	mov      r1, r4                   ; 0208A6BC 0410a0e1
	bl       Sub_0200B5B0             ; 0208A6C0 ba03feeb
	ldr      r1, [sp, #8]             ; 0208A6C4 08109de5
	cmp      r0, r1                   ; 0208A6C8 010050e1
	beq      .loc_0208A884            ; 0208A6CC 6c00000a
	cmp      r5, #0                   ; 0208A6D0 000055e3
	beq      .loc_0208A6F0            ; 0208A6D4 0500000a
	cmp      r4, #0                   ; 0208A6D8 000054e3
	beq      .loc_0208A6E4            ; 0208A6DC 0000000a
	bl       AllocCountDec            ; 0208A6E0 92beffeb
.loc_0208A6E4:
	ldr      r0, [r7]                 ; 0208A6E4 000097e5
	mov      r1, r4                   ; 0208A6E8 0410a0e1
	bl       HeapFree                 ; 0208A6EC 0278feeb
.loc_0208A6F0:
	add      r0, sp, #0x10            ; 0208A6F0 10008de2
	bl       Sub_0200B4C0             ; 0208A6F4 7103feeb
	add      sp, sp, #0x58            ; 0208A6F8 58d08de2
	mov      r0, #0                   ; 0208A6FC 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A700 f843bde8
	add      sp, sp, #0x10            ; 0208A704 10d08de2
	bx       lr                       ; 0208A708 1eff2fe1
.loc_0208A70C:
	mvn      r8, #0xf                 ; 0208A70C 0f80e0e3
	cmp      r6, #0                   ; 0208A710 000056e3
	movlt    r8, #0x10                ; 0208A714 1080a0b3
	cmp      r8, #0                   ; 0208A718 000058e3
	ldr      r1, [sp, #8]             ; 0208A71C 08109de5
	ldr      r0, [r7]                 ; 0208A720 000097e5
	bne      .loc_0208A740            ; 0208A724 0500001a
	mov      r2, #4                   ; 0208A728 0420a0e3
	bl       HeapAlloc                ; 0208A72C e677feeb
	movs     r6, r0                   ; 0208A730 0060b0e1
	beq      .loc_0208A754            ; 0208A734 0600000a
	bl       AllocCountInc            ; 0208A738 76beffeb
	b        .loc_0208A754            ; 0208A73C 040000ea
.loc_0208A740:
	mov      r2, r8                   ; 0208A740 0820a0e1
	bl       HeapAlloc                ; 0208A744 e077feeb
	movs     r6, r0                   ; 0208A748 0060b0e1
	beq      .loc_0208A754            ; 0208A74C 0000000a
	bl       AllocCountInc            ; 0208A750 70beffeb
.loc_0208A754:
	cmp      r6, #0                   ; 0208A754 000056e3
	bne      .loc_0208A798            ; 0208A758 0e00001a
	cmp      r5, #0                   ; 0208A75C 000055e3
	beq      .loc_0208A77C            ; 0208A760 0500000a
	cmp      r4, #0                   ; 0208A764 000054e3
	beq      .loc_0208A770            ; 0208A768 0000000a
	bl       AllocCountDec            ; 0208A76C 6fbeffeb
.loc_0208A770:
	ldr      r0, [r7]                 ; 0208A770 000097e5
	mov      r1, r4                   ; 0208A774 0410a0e1
	bl       HeapFree                 ; 0208A778 df77feeb
.loc_0208A77C:
	add      r0, sp, #0x10            ; 0208A77C 10008de2
	bl       Sub_0200B4C0             ; 0208A780 4e03feeb
	add      sp, sp, #0x58            ; 0208A784 58d08de2
	mov      r0, #0                   ; 0208A788 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A78C f843bde8
	add      sp, sp, #0x10            ; 0208A790 10d08de2
	bx       lr                       ; 0208A794 1eff2fe1
.loc_0208A798:
	ldr      r2, [sp, #8]             ; 0208A798 08209de5
	add      r0, sp, #0x10            ; 0208A79C 10008de2
	mov      r1, r6                   ; 0208A7A0 0610a0e1
	bl       Sub_0200B5B0             ; 0208A7A4 8103feeb
	ldr      r1, [sp, #8]             ; 0208A7A8 08109de5
	cmp      r0, r1                   ; 0208A7AC 010050e1
	beq      .loc_0208A808            ; 0208A7B0 1400000a
	cmp      r6, #0                   ; 0208A7B4 000056e3
	beq      .loc_0208A7C0            ; 0208A7B8 0000000a
	bl       AllocCountDec            ; 0208A7BC 5bbeffeb
.loc_0208A7C0:
	ldr      r0, [r7]                 ; 0208A7C0 000097e5
	mov      r1, r6                   ; 0208A7C4 0610a0e1
	bl       HeapFree                 ; 0208A7C8 cb77feeb
	cmp      r5, #0                   ; 0208A7CC 000055e3
	beq      .loc_0208A7EC            ; 0208A7D0 0500000a
	cmp      r4, #0                   ; 0208A7D4 000054e3
	beq      .loc_0208A7E0            ; 0208A7D8 0000000a
	bl       AllocCountDec            ; 0208A7DC 53beffeb
.loc_0208A7E0:
	ldr      r0, [r7]                 ; 0208A7E0 000097e5
	mov      r1, r4                   ; 0208A7E4 0410a0e1
	bl       HeapFree                 ; 0208A7E8 c377feeb
.loc_0208A7EC:
	add      r0, sp, #0x10            ; 0208A7EC 10008de2
	bl       Sub_0200B4C0             ; 0208A7F0 3203feeb
	add      sp, sp, #0x58            ; 0208A7F4 58d08de2
	mov      r0, #0                   ; 0208A7F8 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A7FC f843bde8
	add      sp, sp, #0x10            ; 0208A800 10d08de2
	bx       lr                       ; 0208A804 1eff2fe1
.loc_0208A808:
	cmp      r8, #0                   ; 0208A808 000058e3
	ldr      r0, [r7]                 ; 0208A80C 000097e5
	mov      r1, #0x1000              ; 0208A810 011aa0e3
	bne      .loc_0208A830            ; 0208A814 0500001a
	mov      r2, #4                   ; 0208A818 0420a0e3
	bl       HeapAlloc                ; 0208A81C aa77feeb
	movs     r8, r0                   ; 0208A820 0080b0e1
	beq      .loc_0208A844            ; 0208A824 0600000a
	bl       AllocCountInc            ; 0208A828 3abeffeb
	b        .loc_0208A844            ; 0208A82C 040000ea
.loc_0208A830:
	mov      r2, r8                   ; 0208A830 0820a0e1
	bl       HeapAlloc                ; 0208A834 a477feeb
	movs     r8, r0                   ; 0208A838 0080b0e1
	beq      .loc_0208A844            ; 0208A83C 0000000a
	bl       AllocCountInc            ; 0208A840 34beffeb
.loc_0208A844:
	mov      r0, r6                   ; 0208A844 0600a0e1
	mov      r1, r4                   ; 0208A848 0410a0e1
	mov      r2, r8                   ; 0208A84C 0820a0e1
	bl       Sub_0208A8E0             ; 0208A850 220000eb
	cmp      r8, #0                   ; 0208A854 000058e3
	beq      .loc_0208A860            ; 0208A858 0000000a
	bl       AllocCountDec            ; 0208A85C 33beffeb
.loc_0208A860:
	ldr      r0, [r7]                 ; 0208A860 000097e5
	mov      r1, r8                   ; 0208A864 0810a0e1
	bl       HeapFree                 ; 0208A868 a377feeb
	cmp      r6, #0                   ; 0208A86C 000056e3
	beq      .loc_0208A878            ; 0208A870 0000000a
	bl       AllocCountDec            ; 0208A874 2dbeffeb
.loc_0208A878:
	ldr      r0, [r7]                 ; 0208A878 000097e5
	mov      r1, r6                   ; 0208A87C 0610a0e1
	bl       HeapFree                 ; 0208A880 9d77feeb
.loc_0208A884:
	add      r0, sp, #0x10            ; 0208A884 10008de2
	bl       Sub_0200B4C0             ; 0208A888 0c03feeb
	cmp      r0, #0                   ; 0208A88C 000050e3
	bne      .loc_0208A8C8            ; 0208A890 0c00001a
	cmp      r5, #0                   ; 0208A894 000055e3
	beq      .loc_0208A8B4            ; 0208A898 0500000a
	cmp      r4, #0                   ; 0208A89C 000054e3
	beq      .loc_0208A8A8            ; 0208A8A0 0000000a
	bl       AllocCountDec            ; 0208A8A4 21beffeb
.loc_0208A8A8:
	ldr      r0, [r7]                 ; 0208A8A8 000097e5
	mov      r1, r4                   ; 0208A8AC 0410a0e1
	bl       HeapFree                 ; 0208A8B0 9177feeb
.loc_0208A8B4:
	add      sp, sp, #0x58            ; 0208A8B4 58d08de2
	mov      r0, #0                   ; 0208A8B8 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A8BC f843bde8
	add      sp, sp, #0x10            ; 0208A8C0 10d08de2
	bx       lr                       ; 0208A8C4 1eff2fe1
.loc_0208A8C8:
	mov      r0, r4                   ; 0208A8C8 0400a0e1
	add      sp, sp, #0x58            ; 0208A8CC 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A8D0 f843bde8
	add      sp, sp, #0x10            ; 0208A8D4 10d08de2
	bx       lr                       ; 0208A8D8 1eff2fe1
	.word    0x02173614          ; 0208A8DC


Sub_0208A8E0::
; Contains a loop
; arm at 0x0208A8E0, 0xEC bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208A8E0 f8432de9
	ldr      r5, [pc, #0xe4]          ; 0208A8E4 e4509fe5
	mov      r6, r2                   ; 0208A8E8 0260a0e1
	mov      r8, r0                   ; 0208A8EC 0080a0e1
	mov      r4, #0                   ; 0208A8F0 0040a0e3
	mov      r7, r1                   ; 0208A8F4 0170a0e1
	mov      r0, r6                   ; 0208A8F8 0600a0e1
	mov      r1, r4                   ; 0208A8FC 0410a0e1
	mov      r2, r5                   ; 0208A900 0520a0e1
	bl       MiCpuFill8               ; 0208A904 9ff5fdeb
	ldr      r0, [r8], #4             ; 0208A908 040098e4
.loc_0208A90C:
	cmp      r0, #0                   ; 0208A90C 000050e3
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208A910 f883bdd8
	lsl      r1, r4, #0xf             ; 0208A914 8417a0e1
	lsr      r4, r1, #0x10            ; 0208A918 2148a0e1
	tst      r4, #0x100               ; 0208A91C 010c14e3
	bne      .loc_0208A93C            ; 0208A920 0500001a
	subs     r0, r0, #1               ; 0208A924 010050e2
	ldrb     r1, [r8], #1             ; 0208A928 0110d8e4
	popmi    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208A92C f883bd48
	orr      r1, r1, #0xff00          ; 0208A930 ff1c81e3
	lsl      r1, r1, #0x10            ; 0208A934 0118a0e1
	lsr      r4, r1, #0x10            ; 0208A938 2148a0e1
.loc_0208A93C:
	tst      r4, #1                   ; 0208A93C 010014e3
	beq      .loc_0208A96C            ; 0208A940 0900000a
	subs     r0, r0, #1               ; 0208A944 010050e2
	ldrb     r1, [r8], #1             ; 0208A948 0110d8e4
	popmi    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208A94C f883bd48
	and      r3, r1, #0xff            ; 0208A950 ff3001e2
	strb     r3, [r7], #1             ; 0208A954 0130c7e4
	ldr      r1, [pc, #0x74]          ; 0208A958 74109fe5
	add      r2, r5, #1               ; 0208A95C 012085e2
	strb     r3, [r6, r5]             ; 0208A960 0530c6e7
	and      r5, r2, r1               ; 0208A964 015002e0
	b        .loc_0208A90C            ; 0208A968 e7ffffea
.loc_0208A96C:
	ldrb     r3, [r8]                 ; 0208A96C 0030d8e5
	subs     r1, r0, #1               ; 0208A970 011050e2
	popmi    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208A974 f883bd48
	ldrb     r1, [r8, #1]             ; 0208A978 0110d8e5
	add      r8, r8, #2               ; 0208A97C 028088e2
	subs     r0, r0, #2               ; 0208A980 020050e2
	popmi    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208A984 f883bd48
	and      r2, r1, #0xf0            ; 0208A988 f02001e2
	and      r1, r1, #0xf             ; 0208A98C 0f1001e2
	add      sb, r1, #2               ; 0208A990 029081e2
	ldr      r1, [pc, #0x38]          ; 0208A994 38109fe5
	orr      ip, r3, r2, lsl #4       ; 0208A998 02c283e1
	mov      lr, #0                   ; 0208A99C 00e0a0e3
.loc_0208A9A0:
	add      r2, ip, lr               ; 0208A9A0 0e208ce0
	and      r2, r2, r1               ; 0208A9A4 012002e0
	ldrb     r3, [r6, r2]             ; 0208A9A8 0230d6e7
	add      lr, lr, #1               ; 0208A9AC 01e08ee2
	add      r2, r5, #1               ; 0208A9B0 012085e2
	strb     r3, [r7], #1             ; 0208A9B4 0130c7e4
	strb     r3, [r6, r5]             ; 0208A9B8 0530c6e7
	cmp      lr, sb                   ; 0208A9BC 09005ee1
	and      r5, r2, r1               ; 0208A9C0 015002e0
	ble      .loc_0208A9A0            ; 0208A9C4 f5ffffda
	b        .loc_0208A90C            ; 0208A9C8 cfffffea


Sub_0208A9CC::
; General logic (not yet identified)
; arm at 0x0208A9CC, 0xC bytes
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208A9CC f883bde8
	.word    0x00000FEE          ; 0208A9D0
	.word    0x00000FFF          ; 0208A9D4


Sub_0208A9D8::
; Contains a loop
; arm at 0x0208A9D8, 0x40 bytes
; calls: OverlayLoad
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208A9D8 f8402de9
	ldr      r5, [pc, #0x2c]          ; 0208A9DC 2c509fe5
	; ptr 0x021219D4
	ldr      r4, [pc, #0x2c]          ; 0208A9E0 2c409fe5
	mov      r7, #0                   ; 0208A9E4 0070a0e3
	mvn      r6, #0                   ; 0208A9E8 0060e0e3
.loc_0208A9EC:
	ldr      r0, [r4, r7, lsl #2]     ; 0208A9EC 070194e7
	str      r6, [r5, r7, lsl #2]     ; 0208A9F0 076185e7
	cmp      r0, r6                   ; 0208A9F4 060050e1
	beq      .loc_0208AA00            ; 0208A9F8 0000000a
	bl       OverlayLoad              ; 0208A9FC 050000eb
.loc_0208AA00:
	add      r7, r7, #1               ; 0208AA00 017087e2
	cmp      r7, #2                   ; 0208AA04 020057e3
	blt      .loc_0208A9EC            ; 0208AA08 f7ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0208AA0C f880bde8
	.word    0x02231144          ; 0208AA10
	.word    0x021219D4          ; 0208AA14


OverlayLoad::
; General logic (not yet identified)
; arm at 0x0208AA18, 0x90 bytes
; calls: OverlaySub_0208AAA8, OverlaySub_0200BC28
; called from 17 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208AA18 70402de9
	movs     r5, r0                   ; 0208AA1C 0050b0e1
	bmi      .loc_0208AA2C            ; 0208AA20 0100004a
	cmp      r5, #6                   ; 0208AA24 060055e3
	blt      .loc_0208AA34            ; 0208AA28 010000ba
.loc_0208AA2C:
	mov      r0, #0                   ; 0208AA2C 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0208AA30 7080bde8
.loc_0208AA34:
	; ptr 0x021219E0
	ldr      r0, [pc, #0x5c]          ; 0208AA34 5c009fe5
	; ptr 0x021219DC
	ldr      r1, [pc, #0x5c]          ; 0208AA38 5c109fe5
	ldr      r4, [r0, r5, lsl #4]     ; 0208AA3C 054290e7
	ldr      r0, [pc, #0x58]          ; 0208AA40 58009fe5
	ldr      r6, [r1, r5, lsl #4]     ; 0208AA44 056291e7
	ldr      r0, [r0, r4, lsl #2]     ; 0208AA48 040190e7
	cmp      r5, r0                   ; 0208AA4C 000055e1
	moveq    r0, #1                   ; 0208AA50 0100a003
	popeq    {r4, r5, r6, pc}         ; 0208AA54 7080bd08
	cmn      r0, #1                   ; 0208AA58 010070e3
	beq      .loc_0208AA68            ; 0208AA5C 0100000a
	mov      r0, r4                   ; 0208AA60 0400a0e1
	bl       OverlaySub_0208AAA8      ; 0208AA64 0f0000eb
.loc_0208AA68:
	mov      r1, r6                   ; 0208AA68 0610a0e1
	mov      r0, #0                   ; 0208AA6C 0000a0e3
	bl       OverlaySub_0200BC28      ; 0208AA70 6c04feeb
	; ptr 0x021219E4
	ldr      r0, [pc, #0x28]          ; 0208AA74 28009fe5
	ldr      r0, [r0, r5, lsl #4]     ; 0208AA78 050290e7
	cmp      r0, #0                   ; 0208AA7C 000050e3
	beq      .loc_0208AA88            ; 0208AA80 0000000a
	blx      r0                       ; 0208AA84 30ff2fe1
.loc_0208AA88:
	ldr      r1, [pc, #0x10]          ; 0208AA88 10109fe5
	mov      r0, #1                   ; 0208AA8C 0100a0e3
	str      r5, [r1, r4, lsl #2]     ; 0208AA90 045181e7
	pop      {r4, r5, r6, pc}         ; 0208AA94 7080bde8
	.word    0x021219E0          ; 0208AA98
	.word    0x021219DC          ; 0208AA9C
	.word    0x02231144          ; 0208AAA0
	.word    0x021219E4          ; 0208AAA4


OverlaySub_0208AAA8::
; General logic (not yet identified)
; arm at 0x0208AAA8, 0x78 bytes
; calls: OverlaySub_0200BC7C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208AAA8 70402de9
	movs     r4, r0                   ; 0208AAAC 0040b0e1
	bmi      .loc_0208AABC            ; 0208AAB0 0100004a
	cmp      r4, #2                   ; 0208AAB4 020054e3
	blt      .loc_0208AAC4            ; 0208AAB8 010000ba
.loc_0208AABC:
	mov      r0, #0                   ; 0208AABC 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0208AAC0 7080bde8
.loc_0208AAC4:
	ldr      r0, [pc, #0x48]          ; 0208AAC4 48009fe5
	ldr      r6, [r0, r4, lsl #2]     ; 0208AAC8 046190e7
	cmn      r6, #1                   ; 0208AACC 010076e3
	moveq    r0, #1                   ; 0208AAD0 0100a003
	popeq    {r4, r5, r6, pc}         ; 0208AAD4 7080bd08
	; ptr 0x021219E8
	ldr      r0, [pc, #0x38]          ; 0208AAD8 38009fe5
	ldr      r0, [r0, r6, lsl #4]     ; 0208AADC 060290e7
	cmp      r0, #0                   ; 0208AAE0 000050e3
	beq      .loc_0208AAEC            ; 0208AAE4 0000000a
	blx      r0                       ; 0208AAE8 30ff2fe1
.loc_0208AAEC:
	; ptr 0x021219DC
	ldr      r0, [pc, #0x28]          ; 0208AAEC 28009fe5
	mov      r5, #0                   ; 0208AAF0 0050a0e3
	ldr      r1, [r0, r6, lsl #4]     ; 0208AAF4 061290e7
	mov      r0, r5                   ; 0208AAF8 0500a0e1
	bl       OverlaySub_0200BC7C      ; 0208AAFC 5e04feeb
	ldr      r0, [pc, #0xc]           ; 0208AB00 0c009fe5
	sub      r1, r5, #1               ; 0208AB04 011045e2
	str      r1, [r0, r4, lsl #2]     ; 0208AB08 041180e7
	mov      r0, #1                   ; 0208AB0C 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0208AB10 7080bde8
	.word    0x02231144          ; 0208AB14
	.word    0x021219E8          ; 0208AB18
	.word    0x021219DC          ; 0208AB1C


Sub_0208AB20::
; General logic (not yet identified)
; arm at 0x0208AB20, 0x2C bytes
; calls: TaskFindById
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0208AB20 08402de9
	bl       TaskFindById             ; 0208AB24 8cb9ffeb
	cmp      r0, #0                   ; 0208AB28 000050e3
	moveq    r0, #0                   ; 0208AB2C 0000a003
	popeq    {r3, pc}                 ; 0208AB30 0880bd08
	ldr      r2, [r0, #0x1c]          ; 0208AB34 1c2090e5
	ldr      r1, [pc, #8]             ; 0208AB38 08109fe5
	cmp      r2, r1                   ; 0208AB3C 010052e1
	movne    r0, #0                   ; 0208AB40 0000a013
	pop      {r3, pc}                 ; 0208AB44 0880bde8
	.word    0x50414E4D          ; 0208AB48


Sub_0208AB4C::
; General logic (not yet identified)
; arm at 0x0208AB4C, 0x38 bytes
; calls: Sub_02079104
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0208AB4C 08402de9
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0208AB50 1c009fe5
	ldr      r1, [pc, #0x1c]          ; 0208AB54 1c109fe5
	mov      r2, #1                   ; 0208AB58 0120a0e3
	bl       Sub_02079104             ; 0208AB5C 68b9ffeb
	; func pointer
	ldr      r2, [pc, #0x14]          ; 0208AB60 14209fe5
	ldr      r1, [pc, #0x14]          ; 0208AB64 14109fe5
	str      r2, [r0, #0x10]          ; 0208AB68 102080e5
	str      r1, [r0, #0x1c]          ; 0208AB6C 1c1080e5
	pop      {r3, pc}                 ; 0208AB70 0880bde8
	; func pointer -> Sub_0208B040
	.word    0x0208B040          ; 0208AB74
	.word    0x00000601          ; 0208AB78
	; func pointer -> Sub_0208B09C
	.word    0x0208B09C          ; 0208AB7C
	.word    0x50414E4D          ; 0208AB80


Sub_0208AB84::
; General logic (not yet identified)
; arm at 0x0208AB84, 0x3C bytes
; calls: PaletteMarkChanged, Sub_0207F03C
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 0208AB84 08402de9
	mov      r2, r0                   ; 0208AB88 0020a0e1
	ldr      r0, [r2, #0x24]          ; 0208AB8C 240092e5
	tst      r0, #8                   ; 0208AB90 080010e3
	popne    {r3, pc}                 ; 0208AB94 0880bd18
	ldr      r0, [r2, #0x2c]          ; 0208AB98 2c0092e5
	ldr      r1, [r2, #0x40]          ; 0208AB9C 401092e5
	cmp      r0, #0                   ; 0208ABA0 000050e3
	ldr      r0, [r2, #0x28]          ; 0208ABA4 280092e5
	ldr      r2, [r2, #0x44]          ; 0208ABA8 442092e5
	bne      .loc_0208ABB8            ; 0208ABAC 0100001a
	bl       PaletteMarkChanged       ; 0208ABB0 add2ffeb
	pop      {r3, pc}                 ; 0208ABB4 0880bde8
.loc_0208ABB8:
	bl       Sub_0207F03C             ; 0208ABB8 1fd1ffeb
	pop      {r3, pc}                 ; 0208ABBC 0880bde8


Sub_0208ABC0::
; General logic (not yet identified)
; arm at 0x0208ABC0, 0x2C bytes
; calls: PaletteGetPtr, Sub_0207F010
; called from 12 known site(s)
	.arm
	push     {r3, lr}                 ; 0208ABC0 08402de9
	mov      r1, r0                   ; 0208ABC4 0010a0e1
	ldr      r0, [r1, #0x2c]          ; 0208ABC8 2c0091e5
	cmp      r0, #0                   ; 0208ABCC 000050e3
	ldr      r0, [r1, #0x28]          ; 0208ABD0 280091e5
	ldr      r1, [r1, #0x40]          ; 0208ABD4 401091e5
	bne      .loc_0208ABE4            ; 0208ABD8 0100001a
	bl       PaletteGetPtr            ; 0208ABDC 97d2ffeb
	pop      {r3, pc}                 ; 0208ABE0 0880bde8
.loc_0208ABE4:
	bl       Sub_0207F010             ; 0208ABE4 09d1ffeb
	pop      {r3, pc}                 ; 0208ABE8 0880bde8


Sub_0208ABEC::
; Leaf function (calls nothing)
; arm at 0x0208ABEC, 0x2C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, r1                   ; 0208ABEC 010050e1
	bxeq     lr                       ; 0208ABF0 1eff2f01
	bge      .loc_0208AC08            ; 0208ABF4 030000aa
	add      r0, r0, r2               ; 0208ABF8 020080e0
	cmp      r0, r1                   ; 0208ABFC 010050e1
	movgt    r0, r1                   ; 0208AC00 0100a0c1
	bx       lr                       ; 0208AC04 1eff2fe1
.loc_0208AC08:
	sub      r0, r0, r2               ; 0208AC08 020040e0
	cmp      r0, r1                   ; 0208AC0C 010050e1
	movlt    r0, r1                   ; 0208AC10 0100a0b1
	bx       lr                       ; 0208AC14 1eff2fe1


Sub_0208AC18::
; General logic (not yet identified)
; arm at 0x0208AC18, 0x78 bytes
; calls: Sub_0208ABEC
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208AC18 f0412de9
	mov      r8, r1                   ; 0208AC1C 0180a0e1
	mov      r7, r2                   ; 0208AC20 0270a0e1
	and      r4, r0, #0x3e0           ; 0208AC24 3e4e00e2
	and      r3, r0, #0x7c00          ; 0208AC28 1f3b00e2
	and      r0, r0, #0x1f            ; 0208AC2C 1f0000e2
	and      r1, r8, #0x1f            ; 0208AC30 1f1008e2
	and      r2, r7, #0x1f            ; 0208AC34 1f2007e2
	asr      r5, r4, #5               ; 0208AC38 c452a0e1
	asr      r6, r3, #0xa             ; 0208AC3C 4365a0e1
	bl       Sub_0208ABEC             ; 0208AC40 e9ffffeb
	and      r1, r8, #0x3e0           ; 0208AC44 3e1e08e2
	and      r2, r7, #0x3e0           ; 0208AC48 3e2e07e2
	mov      r4, r0                   ; 0208AC4C 0040a0e1
	mov      r0, r5                   ; 0208AC50 0500a0e1
	asr      r1, r1, #5               ; 0208AC54 c112a0e1
	asr      r2, r2, #5               ; 0208AC58 c222a0e1
	bl       Sub_0208ABEC             ; 0208AC5C e2ffffeb
	and      r1, r8, #0x7c00          ; 0208AC60 1f1b08e2
	and      r2, r7, #0x7c00          ; 0208AC64 1f2b07e2
	mov      r5, r0                   ; 0208AC68 0050a0e1
	mov      r0, r6                   ; 0208AC6C 0600a0e1
	asr      r1, r1, #0xa             ; 0208AC70 4115a0e1
	asr      r2, r2, #0xa             ; 0208AC74 4225a0e1
	bl       Sub_0208ABEC             ; 0208AC78 dbffffeb
	orr      r1, r4, r5, lsl #5       ; 0208AC7C 851284e1
	orr      r0, r1, r0, lsl #10      ; 0208AC80 000581e1
	lsl      r0, r0, #0x10            ; 0208AC84 0008a0e1
	lsr      r0, r0, #0x10            ; 0208AC88 2008a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0208AC8C f081bde8


Sub_0208AC90::
; General logic (not yet identified)
; arm at 0x0208AC90, 0x24 bytes
; calls: PaletteAnimStart
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 0208AC90 08402de9
	sub      sp, sp, #8               ; 0208AC94 08d04de2
	ldr      lr, [sp, #0x10]          ; 0208AC98 10e09de5
	mov      ip, #0                   ; 0208AC9C 00c0a0e3
	str      lr, [sp]                 ; 0208ACA0 00e08de5
	str      ip, [sp, #4]             ; 0208ACA4 04c08de5
	bl       PaletteAnimStart         ; 0208ACA8 010000eb
	add      sp, sp, #8               ; 0208ACAC 08d08de2
	pop      {r3, pc}                 ; 0208ACB0 0880bde8


PaletteAnimStart::
; General logic (not yet identified)
; arm at 0x0208ACB4, 0x8C bytes
; calls: Sub_0208AFE0, Sub_0208AB4C, PaletteSub_0208B0C4, TaskDelete
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0208ACB4 f8412de9
	sub      sp, sp, #0xc             ; 0208ACB8 0cd04de2
	mov      r8, r0                   ; 0208ACBC 0080a0e1
	mov      r7, r1                   ; 0208ACC0 0170a0e1
	mov      r6, r2                   ; 0208ACC4 0260a0e1
	mov      r4, r3                   ; 0208ACC8 0340a0e1
	bl       Sub_0208AFE0             ; 0208ACCC c30000eb
	cmp      r0, #0                   ; 0208ACD0 000050e3
	addeq    sp, sp, #0xc             ; 0208ACD4 0cd08d02
	moveq    r0, #0                   ; 0208ACD8 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0208ACDC f881bd08
	ldr      r5, [sp, #0x2c]          ; 0208ACE0 2c509de5
	cmp      r4, #0                   ; 0208ACE4 000054e3
	moveq    r4, #1                   ; 0208ACE8 0140a003
	cmp      r5, #0                   ; 0208ACEC 000055e3
	movle    r5, #0                   ; 0208ACF0 0050a0d3
	bl       Sub_0208AB4C             ; 0208ACF4 94ffffeb
	str      r4, [sp]                 ; 0208ACF8 00408de5
	ldr      r1, [sp, #0x28]          ; 0208ACFC 28109de5
	mov      r2, r7                   ; 0208AD00 0720a0e1
	str      r1, [sp, #4]             ; 0208AD04 04108de5
	mov      r1, r8                   ; 0208AD08 0810a0e1
	mov      r3, r6                   ; 0208AD0C 0630a0e1
	mov      r4, r0                   ; 0208AD10 0040a0e1
	str      r5, [sp, #8]             ; 0208AD14 08508de5
	bl       PaletteSub_0208B0C4      ; 0208AD18 e90000eb
	cmp      r0, #0                   ; 0208AD1C 000050e3
	addne    sp, sp, #0xc             ; 0208AD20 0cd08d12
	ldrne    r0, [r4, #0x14]          ; 0208AD24 14009415
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 0208AD28 f881bd18
	mov      r0, r4                   ; 0208AD2C 0400a0e1
	bl       TaskDelete               ; 0208AD30 f8b8ffeb
	mov      r0, #0                   ; 0208AD34 0000a0e3
	add      sp, sp, #0xc             ; 0208AD38 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0208AD3C f881bde8


FieldSub_0208AD40::
; General logic (not yet identified)
; arm at 0x0208AD40, 0x2C bytes
; calls: FieldSub_0208AD6C
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0208AD40 00402de9
	sub      sp, sp, #0xc             ; 0208AD44 0cd04de2
	ldr      lr, [sp, #0x10]          ; 0208AD48 10e09de5
	ldr      ip, [sp, #0x14]          ; 0208AD4C 14c09de5
	str      lr, [sp]                 ; 0208AD50 00e08de5
	str      ip, [sp, #4]             ; 0208AD54 04c08de5
	mov      ip, #0                   ; 0208AD58 00c0a0e3
	str      ip, [sp, #8]             ; 0208AD5C 08c08de5
	bl       FieldSub_0208AD6C        ; 0208AD60 010000eb
	add      sp, sp, #0xc             ; 0208AD64 0cd08de2
	ldm      sp!, {pc}                ; 0208AD68 0080bde8


FieldSub_0208AD6C::
; General logic (not yet identified)
; arm at 0x0208AD6C, 0xB0 bytes
; calls: Sub_0208AFE0, Sub_0208AB4C, FieldSub_0208B2E0, TaskDelete
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208AD6C f0412de9
	sub      sp, sp, #0x10            ; 0208AD70 10d04de2
	ldr      r7, [sp, #0x28]          ; 0208AD74 28709de5
	mov      r6, r0                   ; 0208AD78 0060a0e1
	mov      r5, r1                   ; 0208AD7C 0150a0e1
	mov      r4, r2                   ; 0208AD80 0240a0e1
	mov      r8, r3                   ; 0208AD84 0380a0e1
	bl       Sub_0208AFE0             ; 0208AD88 940000eb
	cmp      r0, #0                   ; 0208AD8C 000050e3
	addeq    sp, sp, #0x10            ; 0208AD90 10d08d02
	moveq    r0, #0                   ; 0208AD94 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0208AD98 f081bd08
	ldr      r0, [sp, #0x30]          ; 0208AD9C 30009de5
	cmp      r8, #0                   ; 0208ADA0 000058e3
	moveq    r8, #1                   ; 0208ADA4 0180a003
	cmp      r0, #0                   ; 0208ADA8 000050e3
	movle    r0, #0                   ; 0208ADAC 0000a0d3
	strle    r0, [sp, #0x30]          ; 0208ADB0 30008dd5
	cmp      r7, #0                   ; 0208ADB4 000057e3
	ble      .loc_0208ADC4            ; 0208ADB8 010000da
	cmp      r7, r4                   ; 0208ADBC 040057e1
	blt      .loc_0208ADC8            ; 0208ADC0 000000ba
.loc_0208ADC4:
	sub      r7, r4, #1               ; 0208ADC4 017044e2
.loc_0208ADC8:
	bl       Sub_0208AB4C             ; 0208ADC8 5fffffeb
	str      r8, [sp]                 ; 0208ADCC 00808de5
	mov      r3, r4                   ; 0208ADD0 0430a0e1
	ldr      r1, [sp, #0x2c]          ; 0208ADD4 2c109de5
	str      r7, [sp, #4]             ; 0208ADD8 04708de5
	str      r1, [sp, #8]             ; 0208ADDC 08108de5
	ldr      ip, [sp, #0x30]          ; 0208ADE0 30c09de5
	mov      r1, r6                   ; 0208ADE4 0610a0e1
	mov      r2, r5                   ; 0208ADE8 0520a0e1
	mov      r4, r0                   ; 0208ADEC 0040a0e1
	str      ip, [sp, #0xc]           ; 0208ADF0 0cc08de5
	bl       FieldSub_0208B2E0        ; 0208ADF4 390100eb
	cmp      r0, #0                   ; 0208ADF8 000050e3
	addne    sp, sp, #0x10            ; 0208ADFC 10d08d12
	ldrne    r0, [r4, #0x14]          ; 0208AE00 14009415
	popne    {r4, r5, r6, r7, r8, pc} ; 0208AE04 f081bd18
	mov      r0, r4                   ; 0208AE08 0400a0e1
	bl       TaskDelete               ; 0208AE0C c1b8ffeb
	mov      r0, #0                   ; 0208AE10 0000a0e3
	add      sp, sp, #0x10            ; 0208AE14 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0208AE18 f081bde8


Sub_0208AE1C::
; General logic (not yet identified)
; arm at 0x0208AE1C, 0x7C bytes
; calls: Sub_0208AFE0, Sub_0208AB4C, Sub_0208B530, TaskDelete
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0208AE1C f0402de9
	sub      sp, sp, #0xc             ; 0208AE20 0cd04de2
	mov      r7, r0                   ; 0208AE24 0070a0e1
	mov      r6, r1                   ; 0208AE28 0160a0e1
	mov      r5, r2                   ; 0208AE2C 0250a0e1
	mov      r4, r3                   ; 0208AE30 0340a0e1
	bl       Sub_0208AFE0             ; 0208AE34 690000eb
	cmp      r0, #0                   ; 0208AE38 000050e3
	addeq    sp, sp, #0xc             ; 0208AE3C 0cd08d02
	moveq    r0, #0                   ; 0208AE40 0000a003
	popeq    {r4, r5, r6, r7, pc}     ; 0208AE44 f080bd08
	bl       Sub_0208AB4C             ; 0208AE48 3fffffeb
	str      r4, [sp]                 ; 0208AE4C 00408de5
	ldrh     r1, [sp, #0x20]          ; 0208AE50 b012dde1
	ldr      ip, [sp, #0x24]          ; 0208AE54 24c09de5
	mov      r2, r6                   ; 0208AE58 0620a0e1
	str      r1, [sp, #4]             ; 0208AE5C 04108de5
	mov      r1, r7                   ; 0208AE60 0710a0e1
	mov      r3, r5                   ; 0208AE64 0530a0e1
	mov      r4, r0                   ; 0208AE68 0040a0e1
	str      ip, [sp, #8]             ; 0208AE6C 08c08de5
	bl       Sub_0208B530             ; 0208AE70 ae0100eb
	cmp      r0, #0                   ; 0208AE74 000050e3
	addne    sp, sp, #0xc             ; 0208AE78 0cd08d12
	ldrne    r0, [r4, #0x14]          ; 0208AE7C 14009415
	popne    {r4, r5, r6, r7, pc}     ; 0208AE80 f080bd18
	mov      r0, r4                   ; 0208AE84 0400a0e1
	bl       TaskDelete               ; 0208AE88 a2b8ffeb
	mov      r0, #0                   ; 0208AE8C 0000a0e3
	add      sp, sp, #0xc             ; 0208AE90 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0208AE94 f080bde8


Sub_0208AE98::
; General logic (not yet identified)
; arm at 0x0208AE98, 0x28 bytes
; calls: PaletteFlashStart
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0208AE98 18402de9
	sub      sp, sp, #0xc             ; 0208AE9C 0cd04de2
	ldrh     r4, [sp, #0x18]          ; 0208AEA0 b841dde1
	ldr      lr, [sp, #0x1c]          ; 0208AEA4 1ce09de5
	mov      ip, #0                   ; 0208AEA8 00c0a0e3
	stm      sp, {r4, lr}             ; 0208AEAC 10408de8
	str      ip, [sp, #8]             ; 0208AEB0 08c08de5
	bl       PaletteFlashStart        ; 0208AEB4 010000eb
	add      sp, sp, #0xc             ; 0208AEB8 0cd08de2
	pop      {r3, r4, pc}             ; 0208AEBC 1880bde8


PaletteFlashStart::
; General logic (not yet identified)
; arm at 0x0208AEC0, 0x8C bytes
; calls: Sub_0208AFE0, Sub_0208AB4C, PaletteSub_0208B85C, TaskDelete
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208AEC0 f0412de9
	sub      sp, sp, #0x10            ; 0208AEC4 10d04de2
	mov      r8, r0                   ; 0208AEC8 0080a0e1
	mov      r7, r1                   ; 0208AECC 0170a0e1
	mov      r6, r2                   ; 0208AED0 0260a0e1
	mov      r4, r3                   ; 0208AED4 0340a0e1
	bl       Sub_0208AFE0             ; 0208AED8 400000eb
	cmp      r0, #0                   ; 0208AEDC 000050e3
	addeq    sp, sp, #0x10            ; 0208AEE0 10d08d02
	moveq    r0, #0                   ; 0208AEE4 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0208AEE8 f081bd08
	ldr      r5, [sp, #0x30]          ; 0208AEEC 30509de5
	cmp      r5, #0                   ; 0208AEF0 000055e3
	movle    r5, #0                   ; 0208AEF4 0050a0d3
	bl       Sub_0208AB4C             ; 0208AEF8 13ffffeb
	str      r4, [sp]                 ; 0208AEFC 00408de5
	ldrh     r2, [sp, #0x28]          ; 0208AF00 b822dde1
	ldr      r1, [sp, #0x2c]          ; 0208AF04 2c109de5
	mov      r3, r6                   ; 0208AF08 0630a0e1
	str      r2, [sp, #4]             ; 0208AF0C 04208de5
	str      r1, [sp, #8]             ; 0208AF10 08108de5
	mov      r1, r8                   ; 0208AF14 0810a0e1
	mov      r2, r7                   ; 0208AF18 0720a0e1
	mov      r4, r0                   ; 0208AF1C 0040a0e1
	str      r5, [sp, #0xc]           ; 0208AF20 0c508de5
	bl       PaletteSub_0208B85C      ; 0208AF24 4c0200eb
	cmp      r0, #0                   ; 0208AF28 000050e3
	addne    sp, sp, #0x10            ; 0208AF2C 10d08d12
	ldrne    r0, [r4, #0x14]          ; 0208AF30 14009415
	popne    {r4, r5, r6, r7, r8, pc} ; 0208AF34 f081bd18
	mov      r0, r4                   ; 0208AF38 0400a0e1
	bl       TaskDelete               ; 0208AF3C 75b8ffeb
	mov      r0, #0                   ; 0208AF40 0000a0e3
	add      sp, sp, #0x10            ; 0208AF44 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0208AF48 f081bde8


PaletteAnimIsRunning::
; General logic (not yet identified)
; arm at 0x0208AF4C, 0x18 bytes
; calls: Sub_0208AB20
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 0208AF4C 08402de9
	bl       Sub_0208AB20             ; 0208AF50 f2feffeb
	cmp      r0, #0                   ; 0208AF54 000050e3
	movne    r0, #1                   ; 0208AF58 0100a013
	moveq    r0, #0                   ; 0208AF5C 0000a003
	pop      {r3, pc}                 ; 0208AF60 0880bde8


Sub_0208AF64::
; General logic (not yet identified)
; arm at 0x0208AF64, 0x34 bytes
; calls: Sub_0208AB20
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0208AF64 10402de9
	mov      r4, r1                   ; 0208AF68 0140a0e1
	bl       Sub_0208AB20             ; 0208AF6C ebfeffeb
	cmp      r0, #0                   ; 0208AF70 000050e3
	moveq    r0, #0                   ; 0208AF74 0000a003
	popeq    {r4, pc}                 ; 0208AF78 1080bd08
	ldr      r1, [r0, #0x20]          ; 0208AF7C 201090e5
	cmp      r4, #0                   ; 0208AF80 000054e3
	orrne    r1, r1, #2               ; 0208AF84 02108113
	biceq    r1, r1, #2               ; 0208AF88 0210c103
	str      r1, [r0, #0x20]          ; 0208AF8C 201080e5
	mov      r0, #1                   ; 0208AF90 0100a0e3
	pop      {r4, pc}                 ; 0208AF94 1080bde8


Sub_0208AF98::
; General logic (not yet identified)
; arm at 0x0208AF98, 0x28 bytes
; calls: Sub_0208AB20
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208AF98 08402de9
	bl       Sub_0208AB20             ; 0208AF9C dffeffeb
	cmp      r0, #0                   ; 0208AFA0 000050e3
	moveq    r0, #0                   ; 0208AFA4 0000a003
	popeq    {r3, pc}                 ; 0208AFA8 0880bd08
	ldr      r0, [r0, #0x20]          ; 0208AFAC 200090e5
	tst      r0, #2                   ; 0208AFB0 020010e3
	movne    r0, #1                   ; 0208AFB4 0100a013
	moveq    r0, #0                   ; 0208AFB8 0000a003
	pop      {r3, pc}                 ; 0208AFBC 0880bde8


PaletteAnimStop::
; General logic (not yet identified)
; arm at 0x0208AFC0, 0x20 bytes
; calls: Sub_0208AB20, TaskDelete
; called from 18 known site(s)
	.arm
	push     {r3, lr}                 ; 0208AFC0 08402de9
	bl       Sub_0208AB20             ; 0208AFC4 d5feffeb
	cmp      r0, #0                   ; 0208AFC8 000050e3
	moveq    r0, #0                   ; 0208AFCC 0000a003
	popeq    {r3, pc}                 ; 0208AFD0 0880bd08
	bl       TaskDelete               ; 0208AFD4 4fb8ffeb
	mov      r0, #1                   ; 0208AFD8 0100a0e3
	pop      {r3, pc}                 ; 0208AFDC 0880bde8


Sub_0208AFE0::
; Leaf function (calls nothing)
; arm at 0x0208AFE0, 0x60 bytes
; called from 4 known site(s)
	.arm
	tst      r0, #4                   ; 0208AFE0 040010e3
	beq      .loc_0208B010            ; 0208AFE4 0900000a
	cmp      r1, #0                   ; 0208AFE8 000051e3
	blt      .loc_0208B008            ; 0208AFEC 050000ba
	cmp      r1, #0x500               ; 0208AFF0 050c51e3
	addlt    r0, r1, r2               ; 0208AFF4 020081b0
	cmplt    r0, #0x500               ; 0208AFF8 050c50b3
	bge      .loc_0208B008            ; 0208AFFC 010000aa
	cmp      r2, #0                   ; 0208B000 000052e3
	bge      .loc_0208B038            ; 0208B004 0b0000aa
.loc_0208B008:
	mov      r0, #0                   ; 0208B008 0000a0e3
	bx       lr                       ; 0208B00C 1eff2fe1
.loc_0208B010:
	cmp      r1, #0                   ; 0208B010 000051e3
	blt      .loc_0208B030            ; 0208B014 050000ba
	cmp      r1, #0x900               ; 0208B018 090c51e3
	addlt    r0, r1, r2               ; 0208B01C 020081b0
	cmplt    r0, #0x900               ; 0208B020 090c50b3
	bge      .loc_0208B030            ; 0208B024 010000aa
	cmp      r2, #0                   ; 0208B028 000052e3
	bge      .loc_0208B038            ; 0208B02C 010000aa
.loc_0208B030:
	mov      r0, #0                   ; 0208B030 0000a0e3
	bx       lr                       ; 0208B034 1eff2fe1
.loc_0208B038:
	mov      r0, #1                   ; 0208B038 0100a0e3
	bx       lr                       ; 0208B03C 1eff2fe1


Sub_0208B040::
; General logic (not yet identified)
; arm at 0x0208B040, 0x5C bytes
; calls: TaskGetCurrent, Sub_0208AB84, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208B040 38402de9
	bl       TaskGetCurrent           ; 0208B044 3db8ffeb
	mov      r4, r0                   ; 0208B048 0040a0e1
	ldr      r1, [r4, #0x20]          ; 0208B04C 201094e5
	tst      r1, #2                   ; 0208B050 020011e3
	popne    {r3, r4, r5, pc}         ; 0208B054 3880bd18
	ldr      r2, [r4, #0x50]          ; 0208B058 502094e5
	; ptr 0x021527B8
	ldr      r1, [pc, #0x34]          ; 0208B05C 34109fe5
	ldr      r1, [r1, r2, lsl #2]     ; 0208B060 021191e7
	cmp      r1, #0                   ; 0208B064 000051e3
	popeq    {r3, r4, r5, pc}         ; 0208B068 3880bd08
	blx      r1                       ; 0208B06C 31ff2fe1
	mov      r5, r0                   ; 0208B070 0050a0e1
	tst      r5, #2                   ; 0208B074 020015e3
	beq      .loc_0208B084            ; 0208B078 0100000a
	mov      r0, r4                   ; 0208B07C 0400a0e1
	bl       Sub_0208AB84             ; 0208B080 bffeffeb
.loc_0208B084:
	tst      r5, #1                   ; 0208B084 010015e3
	popeq    {r3, r4, r5, pc}         ; 0208B088 3880bd08
	mov      r0, r4                   ; 0208B08C 0400a0e1
	bl       TaskDelete               ; 0208B090 20b8ffeb
	pop      {r3, r4, r5, pc}         ; 0208B094 3880bde8
	.word    0x021527B8          ; 0208B098


Sub_0208B09C::
; General logic (not yet identified)
; arm at 0x0208B09C, 0x28 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0208B09C 08402de9
	bl       TaskGetCurrent           ; 0208B0A0 26b8ffeb
	ldr      r2, [r0, #0x50]          ; 0208B0A4 502090e5
	; ptr 0x021527D0
	ldr      r1, [pc, #0x10]          ; 0208B0A8 10109fe5
	ldr      r1, [r1, r2, lsl #2]     ; 0208B0AC 021191e7
	cmp      r1, #0                   ; 0208B0B0 000051e3
	popeq    {r3, pc}                 ; 0208B0B4 0880bd08
	blx      r1                       ; 0208B0B8 31ff2fe1
	pop      {r3, pc}                 ; 0208B0BC 0880bde8
	.word    0x021527D0          ; 0208B0C0


PaletteSub_0208B0C4::
; General logic (not yet identified)
; arm at 0x0208B0C4, 0xE4 bytes
; calls: HeapAlloc, AllocCountInc, Memset_02007E90, Sub_0208ABC0, Memcpy_02007EA8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208B0C4 70402de9
	mov      r5, r0                   ; 0208B0C8 0050a0e1
	str      r1, [r5, #0x24]          ; 0208B0CC 241085e5
	ldr      r0, [r5, #0x24]          ; 0208B0D0 240095e5
	mov      r6, #0                   ; 0208B0D4 0060a0e3
	tst      r1, #2                   ; 0208B0D8 020011e3
	mov      r4, r3                   ; 0208B0DC 0340a0e1
	mov      ip, #0                   ; 0208B0E0 00c0a0e3
	str      r6, [r5, #0x20]          ; 0208B0E4 206085e5
	movne    r6, #1                   ; 0208B0E8 0160a013
	tst      r0, #4                   ; 0208B0EC 040010e3
	ldr      r0, [sp, #0x10]          ; 0208B0F0 10009de5
	str      r6, [r5, #0x28]          ; 0208B0F4 286085e5
	movne    r6, #1                   ; 0208B0F8 0160a013
	moveq    r6, #0                   ; 0208B0FC 0060a003
	ldr      lr, [sp, #0x14]          ; 0208B100 14e09de5
	ldr      r3, [sp, #0x18]          ; 0208B104 18309de5
	mov      r1, #1                   ; 0208B108 0110a0e3
	str      r0, [r5, #0x54]          ; 0208B10C 540085e5
	cmp      r4, #0x10                ; 0208B110 100054e3
	addlt    r0, r5, #0x64            ; 0208B114 640085b2
	str      r6, [r5, #0x2c]          ; 0208B118 2c6085e5
	str      lr, [r5, #0x30]          ; 0208B11C 30e085e5
	str      ip, [r5, #0x34]          ; 0208B120 34c085e5
	str      ip, [r5, #0x38]          ; 0208B124 38c085e5
	str      r3, [r5, #0x3c]          ; 0208B128 3c3085e5
	str      r2, [r5, #0x40]          ; 0208B12C 402085e5
	str      r4, [r5, #0x44]          ; 0208B130 444085e5
	str      r1, [r5, #0x50]          ; 0208B134 501085e5
	str      ip, [r5, #0x58]          ; 0208B138 58c085e5
	strlt    r0, [r5, #0x48]          ; 0208B13C 480085b5
	blt      .loc_0208B174            ; 0208B140 0b0000ba
	ldr      r0, [pc, #0x58]          ; 0208B144 58009fe5
	lsl      r1, r4, #1               ; 0208B148 8410a0e1
	ldr      r0, [r0]                 ; 0208B14C 000090e5
	mov      r2, #4                   ; 0208B150 0420a0e3
	bl       HeapAlloc                ; 0208B154 5c75feeb
	movs     r6, r0                   ; 0208B158 0060b0e1
	beq      .loc_0208B164            ; 0208B15C 0000000a
	bl       AllocCountInc            ; 0208B160 ecbbffeb
.loc_0208B164:
	ldr      r0, [r5, #0x20]          ; 0208B164 200095e5
	str      r6, [r5, #0x48]          ; 0208B168 486085e5
	orr      r0, r0, #0x80000000      ; 0208B16C 020180e3
	str      r0, [r5, #0x20]          ; 0208B170 200085e5
.loc_0208B174:
	lsl      r4, r4, #1               ; 0208B174 8440a0e1
	ldr      r1, [r5, #0x48]          ; 0208B178 481095e5
	mov      r2, r4                   ; 0208B17C 0420a0e1
	mov      r0, #0                   ; 0208B180 0000a0e3
	bl       Memset_02007E90          ; 0208B184 41f3fdeb
	mov      r0, r5                   ; 0208B188 0500a0e1
	bl       Sub_0208ABC0             ; 0208B18C 8bfeffeb
	ldr      r1, [r5, #0x48]          ; 0208B190 481095e5
	mov      r2, r4                   ; 0208B194 0420a0e1
	bl       Memcpy_02007EA8          ; 0208B198 42f3fdeb
	mov      r0, #1                   ; 0208B19C 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0208B1A0 7080bde8
	.word    0x02173614          ; 0208B1A4


Sub_0208B1A8::
; Contains a loop
; arm at 0x0208B1A8, 0x100 bytes
; calls: Sub_0208ABC0, MathSdivSoft, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208B1A8 f0412de9
	mov      r8, r0                   ; 0208B1AC 0080a0e1
	ldr      r1, [r8, #0x34]          ; 0208B1B0 341098e5
	ldr      r0, [r8, #0x30]          ; 0208B1B4 300098e5
	add      r1, r1, #0x1000          ; 0208B1B8 011a81e2
	str      r1, [r8, #0x34]          ; 0208B1BC 341088e5
	cmp      r1, r0                   ; 0208B1C0 000051e1
	mov      r4, #0                   ; 0208B1C4 0040a0e3
	blt      .loc_0208B2A0            ; 0208B1C8 340000ba
.loc_0208B1CC:
	mov      r0, r8                   ; 0208B1CC 0800a0e1
	ldr      r5, [r8, #0x48]          ; 0208B1D0 485098e5
	bl       Sub_0208ABC0             ; 0208B1D4 79feffeb
	ldr      r3, [r8, #0x44]          ; 0208B1D8 443098e5
	mov      r6, r0                   ; 0208B1DC 0060a0e1
	cmp      r3, #0                   ; 0208B1E0 000053e3
	mov      r7, #0                   ; 0208B1E4 0070a0e3
	ble      .loc_0208B220            ; 0208B1E8 0c0000da
.loc_0208B1EC:
	ldr      r2, [r8, #0x54]          ; 0208B1EC 542098e5
	add      r0, r7, r3               ; 0208B1F0 030087e0
	mov      r1, r3                   ; 0208B1F4 0310a0e1
	add      r0, r2, r0               ; 0208B1F8 000082e0
	bl       MathSdivSoft             ; 0208B1FC 5963feeb
	lsl      r0, r7, #1               ; 0208B200 8700a0e1
	ldrh     r2, [r5, r0]             ; 0208B204 b02095e1
	lsl      r0, r1, #1               ; 0208B208 8100a0e1
	add      r7, r7, #1               ; 0208B20C 017087e2
	strh     r2, [r6, r0]             ; 0208B210 b02086e1
	ldr      r3, [r8, #0x44]          ; 0208B214 443098e5
	cmp      r7, r3                   ; 0208B218 030057e1
	blt      .loc_0208B1EC            ; 0208B21C f2ffffba
.loc_0208B220:
	mov      r0, r6                   ; 0208B220 0600a0e1
	mov      r1, r5                   ; 0208B224 0510a0e1
	lsl      r2, r3, #1               ; 0208B228 8320a0e1
	bl       Memcpy_02007EA8          ; 0208B22C 1df3fdeb
	ldr      r2, [r8, #0x54]          ; 0208B230 542098e5
	ldr      r1, [r8, #0x34]          ; 0208B234 341098e5
	ldr      r0, [r8, #0x30]          ; 0208B238 300098e5
	cmp      r2, #0                   ; 0208B23C 000052e3
	sub      r0, r1, r0               ; 0208B240 000041e0
	str      r0, [r8, #0x34]          ; 0208B244 340088e5
	ldr      r1, [r8, #0x58]          ; 0208B248 581098e5
	rsble    r2, r2, #0               ; 0208B24C 002062d2
	add      r1, r1, r2               ; 0208B250 021081e0
	ldr      r0, [r8, #0x44]          ; 0208B254 440098e5
	orr      r4, r4, #2               ; 0208B258 024084e3
	str      r1, [r8, #0x58]          ; 0208B25C 581088e5
	cmp      r1, r0                   ; 0208B260 000051e1
	blt      .loc_0208B290            ; 0208B264 090000ba
	ldr      r1, [r8, #0x38]          ; 0208B268 381098e5
	ldr      r0, [r8, #0x3c]          ; 0208B26C 3c0098e5
	add      r1, r1, #1               ; 0208B270 011081e2
	mov      r2, #0                   ; 0208B274 0020a0e3
	str      r2, [r8, #0x58]          ; 0208B278 582088e5
	str      r1, [r8, #0x38]          ; 0208B27C 381088e5
	cmp      r0, #0                   ; 0208B280 000050e3
	ble      .loc_0208B290            ; 0208B284 010000da
	cmp      r1, r0                   ; 0208B288 000051e1
	orrge    r4, r4, #1               ; 0208B28C 014084a3
.loc_0208B290:
	ldr      r1, [r8, #0x34]          ; 0208B290 341098e5
	ldr      r0, [r8, #0x30]          ; 0208B294 300098e5
	cmp      r1, r0                   ; 0208B298 000051e1
	bge      .loc_0208B1CC            ; 0208B29C caffffaa
.loc_0208B2A0:
	mov      r0, r4                   ; 0208B2A0 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0208B2A4 f081bde8


Sub_0208B2A8::
; General logic (not yet identified)
; arm at 0x0208B2A8, 0x38 bytes
; calls: AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0208B2A8 10402de9
	ldr      r1, [r0, #0x20]          ; 0208B2AC 201090e5
	tst      r1, #0x80000000          ; 0208B2B0 020111e3
	popeq    {r4, pc}                 ; 0208B2B4 1080bd08
	ldr      r4, [r0, #0x48]          ; 0208B2B8 484090e5
	cmp      r4, #0                   ; 0208B2BC 000054e3
	beq      .loc_0208B2C8            ; 0208B2C0 0000000a
	bl       AllocCountDec            ; 0208B2C4 99bbffeb
.loc_0208B2C8:
	ldr      r0, [pc, #0xc]           ; 0208B2C8 0c009fe5
	mov      r1, r4                   ; 0208B2CC 0410a0e1
	ldr      r0, [r0]                 ; 0208B2D0 000090e5
	bl       HeapFree                 ; 0208B2D4 0875feeb
	pop      {r4, pc}                 ; 0208B2D8 1080bde8
	.word    0x02173614          ; 0208B2DC


FieldSub_0208B2E0::
; General logic (not yet identified)
; arm at 0x0208B2E0, 0xF0 bytes
; calls: HeapAlloc, AllocCountInc, Memset_02007E90, Sub_0208ABC0, Memcpy_02007EA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208B2E0 f8402de9
	mov      r5, r0                   ; 0208B2E4 0050a0e1
	str      r1, [r5, #0x24]          ; 0208B2E8 241085e5
	ldr      r0, [r5, #0x24]          ; 0208B2EC 240095e5
	mov      r6, #0                   ; 0208B2F0 0060a0e3
	tst      r1, #2                   ; 0208B2F4 020011e3
	mov      r4, r3                   ; 0208B2F8 0340a0e1
	mov      lr, #0                   ; 0208B2FC 00e0a0e3
	str      r6, [r5, #0x20]          ; 0208B300 206085e5
	movne    r6, #1                   ; 0208B304 0160a013
	tst      r0, #4                   ; 0208B308 040010e3
	ldr      r0, [sp, #0x1c]          ; 0208B30C 1c009de5
	str      r6, [r5, #0x28]          ; 0208B310 286085e5
	movne    r7, #1                   ; 0208B314 0170a013
	moveq    r7, #0                   ; 0208B318 0070a003
	ldr      r6, [sp, #0x20]          ; 0208B31C 20609de5
	ldr      ip, [sp, #0x24]          ; 0208B320 24c09de5
	ldr      r1, [sp, #0x18]          ; 0208B324 18109de5
	mov      r3, #2                   ; 0208B328 0230a0e3
	str      r0, [r5, #0x5c]          ; 0208B32C 5c0085e5
	cmp      r4, #0x10                ; 0208B330 100054e3
	addlt    r0, r5, #0x64            ; 0208B334 640085b2
	str      r7, [r5, #0x2c]          ; 0208B338 2c7085e5
	str      r6, [r5, #0x30]          ; 0208B33C 306085e5
	str      lr, [r5, #0x34]          ; 0208B340 34e085e5
	str      lr, [r5, #0x38]          ; 0208B344 38e085e5
	str      ip, [r5, #0x3c]          ; 0208B348 3cc085e5
	str      r2, [r5, #0x40]          ; 0208B34C 402085e5
	str      r4, [r5, #0x44]          ; 0208B350 444085e5
	str      r3, [r5, #0x50]          ; 0208B354 503085e5
	str      r1, [r5, #0x54]          ; 0208B358 541085e5
	str      lr, [r5, #0x58]          ; 0208B35C 58e085e5
	str      lr, [r5, #0x60]          ; 0208B360 60e085e5
	strlt    r0, [r5, #0x48]          ; 0208B364 480085b5
	blt      .loc_0208B39C            ; 0208B368 0b0000ba
	ldr      r0, [pc, #0x58]          ; 0208B36C 58009fe5
	lsl      r1, r4, #1               ; 0208B370 8410a0e1
	ldr      r0, [r0]                 ; 0208B374 000090e5
	mov      r2, #4                   ; 0208B378 0420a0e3
	bl       HeapAlloc                ; 0208B37C d274feeb
	movs     r6, r0                   ; 0208B380 0060b0e1
	beq      .loc_0208B38C            ; 0208B384 0000000a
	bl       AllocCountInc            ; 0208B388 62bbffeb
.loc_0208B38C:
	ldr      r0, [r5, #0x20]          ; 0208B38C 200095e5
	str      r6, [r5, #0x48]          ; 0208B390 486085e5
	orr      r0, r0, #0x80000000      ; 0208B394 020180e3
	str      r0, [r5, #0x20]          ; 0208B398 200085e5
.loc_0208B39C:
	lsl      r4, r4, #1               ; 0208B39C 8440a0e1
	ldr      r1, [r5, #0x48]          ; 0208B3A0 481095e5
	mov      r2, r4                   ; 0208B3A4 0420a0e1
	mov      r0, #0                   ; 0208B3A8 0000a0e3
	bl       Memset_02007E90          ; 0208B3AC b7f2fdeb
	mov      r0, r5                   ; 0208B3B0 0500a0e1
	bl       Sub_0208ABC0             ; 0208B3B4 01feffeb
	ldr      r1, [r5, #0x48]          ; 0208B3B8 481095e5
	mov      r2, r4                   ; 0208B3BC 0420a0e1
	bl       Memcpy_02007EA8          ; 0208B3C0 b8f2fdeb
	mov      r0, #1                   ; 0208B3C4 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0208B3C8 f880bde8
	.word    0x02173614          ; 0208B3CC


Sub_0208B3D0::
; Contains a loop
; arm at 0x0208B3D0, 0x128 bytes
; calls: Sub_0208ABC0, MathSdivSoft, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208B3D0 f0412de9
	mov      r8, r0                   ; 0208B3D4 0080a0e1
	ldr      r1, [r8, #0x34]          ; 0208B3D8 341098e5
	ldr      r0, [r8, #0x30]          ; 0208B3DC 300098e5
	add      r1, r1, #0x1000          ; 0208B3E0 011a81e2
	str      r1, [r8, #0x34]          ; 0208B3E4 341088e5
	cmp      r1, r0                   ; 0208B3E8 000051e1
	mov      r4, #0                   ; 0208B3EC 0040a0e3
	blt      .loc_0208B4F0            ; 0208B3F0 3e0000ba
.loc_0208B3F4:
	mov      r0, r8                   ; 0208B3F4 0800a0e1
	ldr      r5, [r8, #0x48]          ; 0208B3F8 485098e5
	bl       Sub_0208ABC0             ; 0208B3FC effdffeb
	ldr      r3, [r8, #0x44]          ; 0208B400 443098e5
	mov      r6, r0                   ; 0208B404 0060a0e1
	cmp      r3, #0                   ; 0208B408 000053e3
	mov      r7, #0                   ; 0208B40C 0070a0e3
	ble      .loc_0208B448            ; 0208B410 0c0000da
.loc_0208B414:
	ldr      r2, [r8, #0x54]          ; 0208B414 542098e5
	add      r0, r7, r3               ; 0208B418 030087e0
	mov      r1, r3                   ; 0208B41C 0310a0e1
	add      r0, r2, r0               ; 0208B420 000082e0
	bl       MathSdivSoft             ; 0208B424 cf62feeb
	lsl      r0, r7, #1               ; 0208B428 8700a0e1
	ldrh     r2, [r5, r0]             ; 0208B42C b02095e1
	lsl      r0, r1, #1               ; 0208B430 8100a0e1
	add      r7, r7, #1               ; 0208B434 017087e2
	strh     r2, [r6, r0]             ; 0208B438 b02086e1
	ldr      r3, [r8, #0x44]          ; 0208B43C 443098e5
	cmp      r7, r3                   ; 0208B440 030057e1
	blt      .loc_0208B414            ; 0208B444 f2ffffba
.loc_0208B448:
	mov      r0, r6                   ; 0208B448 0600a0e1
	mov      r1, r5                   ; 0208B44C 0510a0e1
	lsl      r2, r3, #1               ; 0208B450 8320a0e1
	bl       Memcpy_02007EA8          ; 0208B454 93f2fdeb
	ldr      r2, [r8, #0x54]          ; 0208B458 542098e5
	ldr      r1, [r8, #0x34]          ; 0208B45C 341098e5
	ldr      r0, [r8, #0x30]          ; 0208B460 300098e5
	cmp      r2, #0                   ; 0208B464 000052e3
	sub      r0, r1, r0               ; 0208B468 000041e0
	str      r0, [r8, #0x34]          ; 0208B46C 340088e5
	ldr      r1, [r8, #0x58]          ; 0208B470 581098e5
	rsble    r2, r2, #0               ; 0208B474 002062d2
	add      r1, r1, r2               ; 0208B478 021081e0
	ldr      r0, [r8, #0x5c]          ; 0208B47C 5c0098e5
	orr      r4, r4, #2               ; 0208B480 024084e3
	str      r1, [r8, #0x58]          ; 0208B484 581088e5
	cmp      r1, r0                   ; 0208B488 000051e1
	blt      .loc_0208B4E0            ; 0208B48C 130000ba
	ldr      r1, [r8, #0x54]          ; 0208B490 541098e5
	ldr      r0, [r8, #0x60]          ; 0208B494 600098e5
	rsb      r2, r1, #0               ; 0208B498 002061e2
	mov      r1, #0                   ; 0208B49C 0010a0e3
	cmp      r0, #0                   ; 0208B4A0 000050e3
	str      r1, [r8, #0x58]          ; 0208B4A4 581088e5
	ldrne    r1, [r8, #0x38]          ; 0208B4A8 38109815
	ldrne    r0, [r8, #0x3c]          ; 0208B4AC 3c009815
	addne    r1, r1, #1               ; 0208B4B0 01108112
	strne    r1, [r8, #0x38]          ; 0208B4B4 38108815
	str      r2, [r8, #0x54]          ; 0208B4B8 542088e5
	cmpne    r0, #0                   ; 0208B4BC 00005013
	ble      .loc_0208B4CC            ; 0208B4C0 010000da
	cmp      r1, r0                   ; 0208B4C4 000051e1
	orrge    r4, r4, #1               ; 0208B4C8 014084a3
.loc_0208B4CC:
	ldr      r0, [r8, #0x60]          ; 0208B4CC 600098e5
	cmp      r0, #0                   ; 0208B4D0 000050e3
	moveq    r0, #1                   ; 0208B4D4 0100a003
	movne    r0, #0                   ; 0208B4D8 0000a013
	str      r0, [r8, #0x60]          ; 0208B4DC 600088e5
.loc_0208B4E0:
	ldr      r1, [r8, #0x34]          ; 0208B4E0 341098e5
	ldr      r0, [r8, #0x30]          ; 0208B4E4 300098e5
	cmp      r1, r0                   ; 0208B4E8 000051e1
	bge      .loc_0208B3F4            ; 0208B4EC c0ffffaa
.loc_0208B4F0:
	mov      r0, r4                   ; 0208B4F0 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0208B4F4 f081bde8


Sub_0208B4F8::
; General logic (not yet identified)
; arm at 0x0208B4F8, 0x38 bytes
; calls: AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0208B4F8 10402de9
	ldr      r1, [r0, #0x20]          ; 0208B4FC 201090e5
	tst      r1, #0x80000000          ; 0208B500 020111e3
	popeq    {r4, pc}                 ; 0208B504 1080bd08
	ldr      r4, [r0, #0x48]          ; 0208B508 484090e5
	cmp      r4, #0                   ; 0208B50C 000054e3
	beq      .loc_0208B518            ; 0208B510 0000000a
	bl       AllocCountDec            ; 0208B514 05bbffeb
.loc_0208B518:
	ldr      r0, [pc, #0xc]           ; 0208B518 0c009fe5
	mov      r1, r4                   ; 0208B51C 0410a0e1
	ldr      r0, [r0]                 ; 0208B520 000090e5
	bl       HeapFree                 ; 0208B524 7474feeb
	pop      {r4, pc}                 ; 0208B528 1080bde8
	.word    0x02173614          ; 0208B52C


Sub_0208B530::
; General logic (not yet identified)
; arm at 0x0208B530, 0x180 bytes
; calls: HeapAlloc, AllocCountInc, Memset_02007E90, Sub_0208ABC0, Memcpy_02007EA8, Sub_0208AB84
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208B530 f8402de9
	mov      r5, r0                   ; 0208B534 0050a0e1
	str      r1, [r5, #0x24]          ; 0208B538 241085e5
	ldr      r0, [r5, #0x24]          ; 0208B53C 240095e5
	mov      r6, #0                   ; 0208B540 0060a0e3
	tst      r1, #2                   ; 0208B544 020011e3
	str      r6, [r5, #0x20]          ; 0208B548 206085e5
	movne    r6, #1                   ; 0208B54C 0160a013
	mov      ip, #0                   ; 0208B550 00c0a0e3
	mov      r4, r3                   ; 0208B554 0340a0e1
	tst      r0, #4                   ; 0208B558 040010e3
	ldrh     r1, [sp, #0x18]          ; 0208B55C b811dde1
	ldrh     r0, [sp, #0x1c]          ; 0208B560 bc01dde1
	str      r6, [r5, #0x28]          ; 0208B564 286085e5
	movne    r6, #1                   ; 0208B568 0160a013
	moveq    r6, #0                   ; 0208B56C 0060a003
	ldr      lr, [sp, #0x20]          ; 0208B570 20e09de5
	mov      r3, #3                   ; 0208B574 0330a0e3
	strh     r1, [r5, #0x54]          ; 0208B578 b415c5e1
	cmp      r4, #0x10                ; 0208B57C 100054e3
	strh     r0, [r5, #0x56]          ; 0208B580 b605c5e1
	addlt    r1, r5, #0x64            ; 0208B584 641085b2
	addlt    r0, r5, #0x84            ; 0208B588 840085b2
	str      r6, [r5, #0x2c]          ; 0208B58C 2c6085e5
	str      lr, [r5, #0x30]          ; 0208B590 30e085e5
	str      ip, [r5, #0x34]          ; 0208B594 34c085e5
	str      ip, [r5, #0x38]          ; 0208B598 38c085e5
	str      ip, [r5, #0x3c]          ; 0208B59C 3cc085e5
	str      r2, [r5, #0x40]          ; 0208B5A0 402085e5
	str      r4, [r5, #0x44]          ; 0208B5A4 444085e5
	str      r3, [r5, #0x50]          ; 0208B5A8 503085e5
	strlt    r1, [r5, #0x48]          ; 0208B5AC 481085b5
	strlt    r0, [r5, #0x4c]          ; 0208B5B0 4c0085b5
	blt      .loc_0208B610            ; 0208B5B4 150000ba
	ldr      r0, [pc, #0xec]          ; 0208B5B8 ec009fe5
	lsl      r7, r4, #1               ; 0208B5BC 8470a0e1
	ldr      r0, [r0]                 ; 0208B5C0 000090e5
	mov      r1, r7                   ; 0208B5C4 0710a0e1
	mov      r2, #4                   ; 0208B5C8 0420a0e3
	bl       HeapAlloc                ; 0208B5CC 3e74feeb
	movs     r6, r0                   ; 0208B5D0 0060b0e1
	beq      .loc_0208B5DC            ; 0208B5D4 0000000a
	bl       AllocCountInc            ; 0208B5D8 cebaffeb
.loc_0208B5DC:
	ldr      r0, [pc, #0xc8]          ; 0208B5DC c8009fe5
	str      r6, [r5, #0x48]          ; 0208B5E0 486085e5
	ldr      r0, [r0]                 ; 0208B5E4 000090e5
	mov      r1, r7                   ; 0208B5E8 0710a0e1
	mov      r2, #4                   ; 0208B5EC 0420a0e3
	bl       HeapAlloc                ; 0208B5F0 3574feeb
	movs     r6, r0                   ; 0208B5F4 0060b0e1
	beq      .loc_0208B600            ; 0208B5F8 0000000a
	bl       AllocCountInc            ; 0208B5FC c5baffeb
.loc_0208B600:
	ldr      r0, [r5, #0x20]          ; 0208B600 200095e5
	str      r6, [r5, #0x4c]          ; 0208B604 4c6085e5
	orr      r0, r0, #0x80000000      ; 0208B608 020180e3
	str      r0, [r5, #0x20]          ; 0208B60C 200085e5
.loc_0208B610:
	lsl      r6, r4, #1               ; 0208B610 8460a0e1
	mov      r4, #0                   ; 0208B614 0040a0e3
	ldr      r1, [r5, #0x48]          ; 0208B618 481095e5
	mov      r0, r4                   ; 0208B61C 0400a0e1
	mov      r2, r6                   ; 0208B620 0620a0e1
	bl       Memset_02007E90          ; 0208B624 19f2fdeb
	ldr      r1, [r5, #0x4c]          ; 0208B628 4c1095e5
	mov      r0, r4                   ; 0208B62C 0400a0e1
	mov      r2, r6                   ; 0208B630 0620a0e1
	bl       Memset_02007E90          ; 0208B634 15f2fdeb
	mov      r0, r5                   ; 0208B638 0500a0e1
	bl       Sub_0208ABC0             ; 0208B63C 5ffdffeb
	ldr      r2, [r5, #0x44]          ; 0208B640 442095e5
	ldr      r1, [r5, #0x4c]          ; 0208B644 4c1095e5
	lsl      r2, r2, #1               ; 0208B648 8220a0e1
	mov      r4, r0                   ; 0208B64C 0040a0e1
	bl       Memcpy_02007EA8          ; 0208B650 14f2fdeb
	ldr      r0, [r5, #0x24]          ; 0208B654 240095e5
	ldr      r2, [r5, #0x44]          ; 0208B658 442095e5
	tst      r0, #0x20                ; 0208B65C 200010e3
	beq      .loc_0208B694            ; 0208B660 0b00000a
	ldrh     r0, [r5, #0x54]          ; 0208B664 b405d5e1
	ldr      r1, [r5, #0x48]          ; 0208B668 481095e5
	lsl      r2, r2, #1               ; 0208B66C 8220a0e1
	bl       Memset_02007E90          ; 0208B670 06f2fdeb
	ldr      r2, [r5, #0x44]          ; 0208B674 442095e5
	ldrh     r0, [r5, #0x54]          ; 0208B678 b405d5e1
	mov      r1, r4                   ; 0208B67C 0410a0e1
	lsl      r2, r2, #1               ; 0208B680 8220a0e1
	bl       Memset_02007E90          ; 0208B684 01f2fdeb
	mov      r0, r5                   ; 0208B688 0500a0e1
	bl       Sub_0208AB84             ; 0208B68C 3cfdffeb
	b        .loc_0208B6A4            ; 0208B690 030000ea
.loc_0208B694:
	ldr      r0, [r5, #0x4c]          ; 0208B694 4c0095e5
	ldr      r1, [r5, #0x48]          ; 0208B698 481095e5
	lsl      r2, r2, #1               ; 0208B69C 8220a0e1
	bl       Memcpy_02007EA8          ; 0208B6A0 00f2fdeb
.loc_0208B6A4:
	mov      r0, #1                   ; 0208B6A4 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0208B6A8 f880bde8
	.word    0x02173614          ; 0208B6AC


Sub_0208B6B0::
; Contains a loop
; arm at 0x0208B6B0, 0x124 bytes
; calls: Sub_0208ABC0, Sub_0208AC18, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208B6B0 f8432de9
	mov      sb, r0                   ; 0208B6B4 0090a0e1
	ldr      r1, [sb, #0x34]          ; 0208B6B8 341099e5
	ldr      r0, [sb, #0x30]          ; 0208B6BC 300099e5
	add      r1, r1, #0x1000          ; 0208B6C0 011a81e2
	str      r1, [sb, #0x34]          ; 0208B6C4 341089e5
	cmp      r1, r0                   ; 0208B6C8 000051e1
	mov      r4, #0                   ; 0208B6CC 0040a0e3
	blt      .loc_0208B7CC            ; 0208B6D0 3d0000ba
.loc_0208B6D4:
	mov      r0, sb                   ; 0208B6D4 0900a0e1
	ldr      r5, [sb, #0x48]          ; 0208B6D8 485099e5
	bl       Sub_0208ABC0             ; 0208B6DC 37fdffeb
	ldr      r2, [sb, #0x44]          ; 0208B6E0 442099e5
	mov      r8, #0                   ; 0208B6E4 0080a0e3
	mov      r6, r0                   ; 0208B6E8 0060a0e1
	mov      r7, r8                   ; 0208B6EC 0870a0e1
	cmp      r2, #0                   ; 0208B6F0 000052e3
	ble      .loc_0208B770            ; 0208B6F4 1d0000da
.loc_0208B6F8:
	ldr      r0, [sb, #0x24]          ; 0208B6F8 240099e5
	tst      r0, #0x20                ; 0208B6FC 200010e3
	beq      .loc_0208B734            ; 0208B700 0b00000a
	ldr      r1, [sb, #0x4c]          ; 0208B704 4c1099e5
	lsl      r2, r7, #1               ; 0208B708 8720a0e1
	ldrh     r0, [r5, r2]             ; 0208B70C b20095e1
	ldrh     r1, [r1, r2]             ; 0208B710 b21091e1
	ldrh     r2, [sb, #0x56]          ; 0208B714 b625d9e1
	bl       Sub_0208AC18             ; 0208B718 3efdffeb
	lsl      r2, r7, #1               ; 0208B71C 8720a0e1
	strh     r0, [r6, r2]             ; 0208B720 b20086e1
	ldr      r0, [sb, #0x4c]          ; 0208B724 4c0099e5
	ldrh     r1, [r6, r2]             ; 0208B728 b21096e1
	ldrh     r0, [r0, r2]             ; 0208B72C b20090e1
	b        .loc_0208B758            ; 0208B730 080000ea
.loc_0208B734:
	lsl      r0, r7, #1               ; 0208B734 8700a0e1
	ldrh     r0, [r5, r0]             ; 0208B738 b00095e1
	ldrh     r1, [sb, #0x54]          ; 0208B73C b415d9e1
	ldrh     r2, [sb, #0x56]          ; 0208B740 b625d9e1
	bl       Sub_0208AC18             ; 0208B744 33fdffeb
	lsl      r2, r7, #1               ; 0208B748 8720a0e1
	strh     r0, [r6, r2]             ; 0208B74C b20086e1
	ldrh     r1, [sb, #0x54]          ; 0208B750 b415d9e1
	ldrh     r0, [r6, r2]             ; 0208B754 b20096e1
.loc_0208B758:
	ldr      r2, [sb, #0x44]          ; 0208B758 442099e5
	add      r7, r7, #1               ; 0208B75C 017087e2
	cmp      r1, r0                   ; 0208B760 000051e1
	addeq    r8, r8, #1               ; 0208B764 01808802
	cmp      r7, r2                   ; 0208B768 020057e1
	blt      .loc_0208B6F8            ; 0208B76C e1ffffba
.loc_0208B770:
	mov      r0, r6                   ; 0208B770 0600a0e1
	mov      r1, r5                   ; 0208B774 0510a0e1
	lsl      r2, r2, #1               ; 0208B778 8220a0e1
	bl       Memcpy_02007EA8          ; 0208B77C c9f1fdeb
	ldr      r0, [sb, #0x44]          ; 0208B780 440099e5
	ldr      r2, [sb, #0x34]          ; 0208B784 342099e5
	ldr      r1, [sb, #0x30]          ; 0208B788 301099e5
	cmp      r8, r0                   ; 0208B78C 000058e1
	sub      r0, r2, r1               ; 0208B790 010042e0
	str      r0, [sb, #0x34]          ; 0208B794 340089e5
	orr      r4, r4, #2               ; 0208B798 024084e3
	blt      .loc_0208B7BC            ; 0208B79C 060000ba
	ldr      r0, [sb, #0x24]          ; 0208B7A0 240099e5
	orr      r4, r4, #1               ; 0208B7A4 014084e3
	tst      r0, #0x40                ; 0208B7A8 400010e3
	ldrne    r0, [sb, #0x20]          ; 0208B7AC 20009915
	bicne    r4, r4, #1               ; 0208B7B0 0140c413
	orrne    r0, r0, #2               ; 0208B7B4 02008013
	strne    r0, [sb, #0x20]          ; 0208B7B8 20008915
.loc_0208B7BC:
	ldr      r1, [sb, #0x34]          ; 0208B7BC 341099e5
	ldr      r0, [sb, #0x30]          ; 0208B7C0 300099e5
	cmp      r1, r0                   ; 0208B7C4 000051e1
	bge      .loc_0208B6D4            ; 0208B7C8 c1ffffaa
.loc_0208B7CC:
	mov      r0, r4                   ; 0208B7CC 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208B7D0 f883bde8


Sub_0208B7D4::
; General logic (not yet identified)
; arm at 0x0208B7D4, 0x88 bytes
; calls: Sub_0208ABC0, Memcpy_02007EA8, Sub_0208AB84, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208B7D4 38402de9
	mov      r5, r0                   ; 0208B7D8 0050a0e1
	ldr      r1, [r5, #0x24]          ; 0208B7DC 241095e5
	tst      r1, #0x80                ; 0208B7E0 800011e3
	beq      .loc_0208B808            ; 0208B7E4 0700000a
	bl       Sub_0208ABC0             ; 0208B7E8 f4fcffeb
	ldr      r2, [r5, #0x44]          ; 0208B7EC 442095e5
	mov      r1, r0                   ; 0208B7F0 0010a0e1
	ldr      r0, [r5, #0x4c]          ; 0208B7F4 4c0095e5
	lsl      r2, r2, #1               ; 0208B7F8 8220a0e1
	bl       Memcpy_02007EA8          ; 0208B7FC a9f1fdeb
	mov      r0, r5                   ; 0208B800 0500a0e1
	bl       Sub_0208AB84             ; 0208B804 defcffeb
.loc_0208B808:
	ldr      r0, [r5, #0x20]          ; 0208B808 200095e5
	tst      r0, #0x80000000          ; 0208B80C 020110e3
	popeq    {r3, r4, r5, pc}         ; 0208B810 3880bd08
	ldr      r4, [r5, #0x48]          ; 0208B814 484095e5
	cmp      r4, #0                   ; 0208B818 000054e3
	beq      .loc_0208B824            ; 0208B81C 0000000a
	bl       AllocCountDec            ; 0208B820 42baffeb
.loc_0208B824:
	ldr      r0, [pc, #0x2c]          ; 0208B824 2c009fe5
	mov      r1, r4                   ; 0208B828 0410a0e1
	ldr      r0, [r0]                 ; 0208B82C 000090e5
	bl       HeapFree                 ; 0208B830 b173feeb
	ldr      r4, [r5, #0x4c]          ; 0208B834 4c4095e5
	cmp      r4, #0                   ; 0208B838 000054e3
	beq      .loc_0208B844            ; 0208B83C 0000000a
	bl       AllocCountDec            ; 0208B840 3abaffeb
.loc_0208B844:
	ldr      r0, [pc, #0xc]           ; 0208B844 0c009fe5
	mov      r1, r4                   ; 0208B848 0410a0e1
	ldr      r0, [r0]                 ; 0208B84C 000090e5
	bl       HeapFree                 ; 0208B850 a973feeb
	pop      {r3, r4, r5, pc}         ; 0208B854 3880bde8
	.word    0x02173614          ; 0208B858


PaletteSub_0208B85C::
; General logic (not yet identified)
; arm at 0x0208B85C, 0x19C bytes
; calls: HeapAlloc, AllocCountInc, Memset_02007E90, Sub_0208ABC0, Memcpy_02007EA8, Sub_0208AB84
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208B85C f0412de9
	mov      r5, r0                   ; 0208B860 0050a0e1
	str      r1, [r5, #0x24]          ; 0208B864 241085e5
	ldr      r0, [r5, #0x24]          ; 0208B868 240095e5
	mov      r6, #0                   ; 0208B86C 0060a0e3
	tst      r1, #2                   ; 0208B870 020011e3
	mov      r8, #0                   ; 0208B874 0080a0e3
	mov      r4, r3                   ; 0208B878 0340a0e1
	str      r6, [r5, #0x20]          ; 0208B87C 206085e5
	movne    r6, #1                   ; 0208B880 0160a013
	tst      r0, #4                   ; 0208B884 040010e3
	movne    r7, #1                   ; 0208B888 0170a013
	ldrh     r1, [sp, #0x1c]          ; 0208B88C bc11dde1
	moveq    r7, #0                   ; 0208B890 0070a003
	ldr      r0, [r5, #0x24]          ; 0208B894 240095e5
	ldrh     r3, [sp, #0x18]          ; 0208B898 b831dde1
	str      r6, [r5, #0x28]          ; 0208B89C 286085e5
	ldr      r6, [sp, #0x20]          ; 0208B8A0 20609de5
	ldr      lr, [sp, #0x24]          ; 0208B8A4 24e09de5
	mov      ip, #4                   ; 0208B8A8 04c0a0e3
	str      r8, [r5, #0x34]          ; 0208B8AC 348085e5
	str      r8, [r5, #0x38]          ; 0208B8B0 388085e5
	tst      r0, #0x20                ; 0208B8B4 200010e3
	movne    r8, #1                   ; 0208B8B8 0180a013
	and      r0, r8, #0xff            ; 0208B8BC ff0008e2
	strh     r1, [r5, #0x56]          ; 0208B8C0 b615c5e1
	cmp      r4, #0x10                ; 0208B8C4 100054e3
	strb     r0, [r5, #0x59]          ; 0208B8C8 5900c5e5
	addlt    r1, r5, #0x64            ; 0208B8CC 641085b2
	addlt    r0, r5, #0x84            ; 0208B8D0 840085b2
	str      r7, [r5, #0x2c]          ; 0208B8D4 2c7085e5
	str      r6, [r5, #0x30]          ; 0208B8D8 306085e5
	str      lr, [r5, #0x3c]          ; 0208B8DC 3ce085e5
	str      r2, [r5, #0x40]          ; 0208B8E0 402085e5
	str      r4, [r5, #0x44]          ; 0208B8E4 444085e5
	str      ip, [r5, #0x50]          ; 0208B8E8 50c085e5
	strh     r3, [r5, #0x54]          ; 0208B8EC b435c5e1
	strb     r8, [r5, #0x58]          ; 0208B8F0 5880c5e5
	strlt    r1, [r5, #0x48]          ; 0208B8F4 481085b5
	strlt    r0, [r5, #0x4c]          ; 0208B8F8 4c0085b5
	blt      .loc_0208B958            ; 0208B8FC 150000ba
	ldr      r0, [pc, #0xec]          ; 0208B900 ec009fe5
	lsl      r7, r4, #1               ; 0208B904 8470a0e1
	ldr      r0, [r0]                 ; 0208B908 000090e5
	mov      r1, r7                   ; 0208B90C 0710a0e1
	mov      r2, #4                   ; 0208B910 0420a0e3
	bl       HeapAlloc                ; 0208B914 6c73feeb
	movs     r6, r0                   ; 0208B918 0060b0e1
	beq      .loc_0208B924            ; 0208B91C 0000000a
	bl       AllocCountInc            ; 0208B920 fcb9ffeb
.loc_0208B924:
	ldr      r0, [pc, #0xc8]          ; 0208B924 c8009fe5
	str      r6, [r5, #0x48]          ; 0208B928 486085e5
	ldr      r0, [r0]                 ; 0208B92C 000090e5
	mov      r1, r7                   ; 0208B930 0710a0e1
	mov      r2, #4                   ; 0208B934 0420a0e3
	bl       HeapAlloc                ; 0208B938 6373feeb
	movs     r6, r0                   ; 0208B93C 0060b0e1
	beq      .loc_0208B948            ; 0208B940 0000000a
	bl       AllocCountInc            ; 0208B944 f3b9ffeb
.loc_0208B948:
	ldr      r0, [r5, #0x20]          ; 0208B948 200095e5
	str      r6, [r5, #0x4c]          ; 0208B94C 4c6085e5
	orr      r0, r0, #0x80000000      ; 0208B950 020180e3
	str      r0, [r5, #0x20]          ; 0208B954 200085e5
.loc_0208B958:
	lsl      r6, r4, #1               ; 0208B958 8460a0e1
	mov      r4, #0                   ; 0208B95C 0040a0e3
	ldr      r1, [r5, #0x48]          ; 0208B960 481095e5
	mov      r0, r4                   ; 0208B964 0400a0e1
	mov      r2, r6                   ; 0208B968 0620a0e1
	bl       Memset_02007E90          ; 0208B96C 47f1fdeb
	ldr      r1, [r5, #0x4c]          ; 0208B970 4c1095e5
	mov      r0, r4                   ; 0208B974 0400a0e1
	mov      r2, r6                   ; 0208B978 0620a0e1
	bl       Memset_02007E90          ; 0208B97C 43f1fdeb
	mov      r0, r5                   ; 0208B980 0500a0e1
	bl       Sub_0208ABC0             ; 0208B984 8dfcffeb
	ldr      r2, [r5, #0x44]          ; 0208B988 442095e5
	ldr      r1, [r5, #0x4c]          ; 0208B98C 4c1095e5
	lsl      r2, r2, #1               ; 0208B990 8220a0e1
	mov      r4, r0                   ; 0208B994 0040a0e1
	bl       Memcpy_02007EA8          ; 0208B998 42f1fdeb
	ldr      r0, [r5, #0x24]          ; 0208B99C 240095e5
	ldr      r2, [r5, #0x44]          ; 0208B9A0 442095e5
	tst      r0, #0x20                ; 0208B9A4 200010e3
	beq      .loc_0208B9DC            ; 0208B9A8 0b00000a
	ldrh     r0, [r5, #0x54]          ; 0208B9AC b405d5e1
	ldr      r1, [r5, #0x48]          ; 0208B9B0 481095e5
	lsl      r2, r2, #1               ; 0208B9B4 8220a0e1
	bl       Memset_02007E90          ; 0208B9B8 34f1fdeb
	ldr      r2, [r5, #0x44]          ; 0208B9BC 442095e5
	ldrh     r0, [r5, #0x54]          ; 0208B9C0 b405d5e1
	mov      r1, r4                   ; 0208B9C4 0410a0e1
	lsl      r2, r2, #1               ; 0208B9C8 8220a0e1
	bl       Memset_02007E90          ; 0208B9CC 2ff1fdeb
	mov      r0, r5                   ; 0208B9D0 0500a0e1
	bl       Sub_0208AB84             ; 0208B9D4 6afcffeb
	b        .loc_0208B9EC            ; 0208B9D8 030000ea
.loc_0208B9DC:
	ldr      r0, [r5, #0x4c]          ; 0208B9DC 4c0095e5
	ldr      r1, [r5, #0x48]          ; 0208B9E0 481095e5
	lsl      r2, r2, #1               ; 0208B9E4 8220a0e1
	bl       Memcpy_02007EA8          ; 0208B9E8 2ef1fdeb
.loc_0208B9EC:
	mov      r0, #1                   ; 0208B9EC 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0208B9F0 f081bde8
	.word    0x02173614          ; 0208B9F4


Sub_0208B9F8::
; Contains a loop
; arm at 0x0208B9F8, 0x15C bytes
; calls: Sub_0208ABC0, Sub_0208AC18, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208B9F8 f8432de9
	mov      sb, r0                   ; 0208B9FC 0090a0e1
	ldr      r1, [sb, #0x34]          ; 0208BA00 341099e5
	ldr      r0, [sb, #0x30]          ; 0208BA04 300099e5
	add      r1, r1, #0x1000          ; 0208BA08 011a81e2
	str      r1, [sb, #0x34]          ; 0208BA0C 341089e5
	cmp      r1, r0                   ; 0208BA10 000051e1
	mov      r4, #0                   ; 0208BA14 0040a0e3
	blt      .loc_0208BB4C            ; 0208BA18 4b0000ba
.loc_0208BA1C:
	mov      r0, sb                   ; 0208BA1C 0900a0e1
	ldr      r5, [sb, #0x48]          ; 0208BA20 485099e5
	bl       Sub_0208ABC0             ; 0208BA24 65fcffeb
	ldr      r2, [sb, #0x44]          ; 0208BA28 442099e5
	mov      r8, #0                   ; 0208BA2C 0080a0e3
	mov      r6, r0                   ; 0208BA30 0060a0e1
	mov      r7, r8                   ; 0208BA34 0870a0e1
	cmp      r2, #0                   ; 0208BA38 000052e3
	ble      .loc_0208BAB8            ; 0208BA3C 1d0000da
.loc_0208BA40:
	ldrb     r0, [sb, #0x59]          ; 0208BA40 5900d9e5
	cmp      r0, #1                   ; 0208BA44 010050e3
	bne      .loc_0208BA7C            ; 0208BA48 0b00001a
	ldr      r1, [sb, #0x4c]          ; 0208BA4C 4c1099e5
	lsl      r2, r7, #1               ; 0208BA50 8720a0e1
	ldrh     r0, [r5, r2]             ; 0208BA54 b20095e1
	ldrh     r1, [r1, r2]             ; 0208BA58 b21091e1
	ldrh     r2, [sb, #0x56]          ; 0208BA5C b625d9e1
	bl       Sub_0208AC18             ; 0208BA60 6cfcffeb
	lsl      r2, r7, #1               ; 0208BA64 8720a0e1
	strh     r0, [r6, r2]             ; 0208BA68 b20086e1
	ldr      r0, [sb, #0x4c]          ; 0208BA6C 4c0099e5
	ldrh     r1, [r6, r2]             ; 0208BA70 b21096e1
	ldrh     r0, [r0, r2]             ; 0208BA74 b20090e1
	b        .loc_0208BAA0            ; 0208BA78 080000ea
.loc_0208BA7C:
	lsl      r0, r7, #1               ; 0208BA7C 8700a0e1
	ldrh     r0, [r5, r0]             ; 0208BA80 b00095e1
	ldrh     r1, [sb, #0x54]          ; 0208BA84 b415d9e1
	ldrh     r2, [sb, #0x56]          ; 0208BA88 b625d9e1
	bl       Sub_0208AC18             ; 0208BA8C 61fcffeb
	lsl      r2, r7, #1               ; 0208BA90 8720a0e1
	strh     r0, [r6, r2]             ; 0208BA94 b20086e1
	ldrh     r1, [sb, #0x54]          ; 0208BA98 b415d9e1
	ldrh     r0, [r6, r2]             ; 0208BA9C b20096e1
.loc_0208BAA0:
	ldr      r2, [sb, #0x44]          ; 0208BAA0 442099e5
	add      r7, r7, #1               ; 0208BAA4 017087e2
	cmp      r1, r0                   ; 0208BAA8 000051e1
	addeq    r8, r8, #1               ; 0208BAAC 01808802
	cmp      r7, r2                   ; 0208BAB0 020057e1
	blt      .loc_0208BA40            ; 0208BAB4 e1ffffba
.loc_0208BAB8:
	mov      r0, r6                   ; 0208BAB8 0600a0e1
	mov      r1, r5                   ; 0208BABC 0510a0e1
	lsl      r2, r2, #1               ; 0208BAC0 8220a0e1
	bl       Memcpy_02007EA8          ; 0208BAC4 f7f0fdeb
	ldr      r0, [sb, #0x44]          ; 0208BAC8 440099e5
	ldr      r2, [sb, #0x34]          ; 0208BACC 342099e5
	ldr      r1, [sb, #0x30]          ; 0208BAD0 301099e5
	cmp      r8, r0                   ; 0208BAD4 000058e1
	sub      r0, r2, r1               ; 0208BAD8 010042e0
	str      r0, [sb, #0x34]          ; 0208BADC 340089e5
	orr      r4, r4, #2               ; 0208BAE0 024084e3
	blt      .loc_0208BB3C            ; 0208BAE4 140000ba
	ldr      r0, [sb, #0x24]          ; 0208BAE8 240099e5
	ldrb     r1, [sb, #0x59]          ; 0208BAEC 5910d9e5
	tst      r0, #0x40                ; 0208BAF0 400010e3
	ldrne    r0, [sb, #0x20]          ; 0208BAF4 20009915
	orrne    r0, r0, #2               ; 0208BAF8 02008013
	strne    r0, [sb, #0x20]          ; 0208BAFC 20008915
	ldrb     r0, [sb, #0x58]          ; 0208BB00 5800d9e5
	cmp      r1, r0                   ; 0208BB04 000051e1
	ldrne    r1, [sb, #0x38]          ; 0208BB08 38109915
	ldrne    r0, [sb, #0x3c]          ; 0208BB0C 3c009915
	addne    r1, r1, #1               ; 0208BB10 01108112
	strne    r1, [sb, #0x38]          ; 0208BB14 38108915
	cmpne    r0, #0                   ; 0208BB18 00005013
	ble      .loc_0208BB28            ; 0208BB1C 010000da
	cmp      r1, r0                   ; 0208BB20 000051e1
	orrge    r4, r4, #1               ; 0208BB24 014084a3
.loc_0208BB28:
	ldrb     r0, [sb, #0x59]          ; 0208BB28 5900d9e5
	cmp      r0, #0                   ; 0208BB2C 000050e3
	moveq    r0, #1                   ; 0208BB30 0100a003
	movne    r0, #0                   ; 0208BB34 0000a013
	strb     r0, [sb, #0x59]          ; 0208BB38 5900c9e5
.loc_0208BB3C:
	ldr      r1, [sb, #0x34]          ; 0208BB3C 341099e5
	ldr      r0, [sb, #0x30]          ; 0208BB40 300099e5
	cmp      r1, r0                   ; 0208BB44 000051e1
	bge      .loc_0208BA1C            ; 0208BB48 b3ffffaa
.loc_0208BB4C:
	mov      r0, r4                   ; 0208BB4C 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208BB50 f883bde8


Sub_0208BB54::
; General logic (not yet identified)
; arm at 0x0208BB54, 0x88 bytes
; calls: Sub_0208ABC0, Memcpy_02007EA8, Sub_0208AB84, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208BB54 38402de9
	mov      r5, r0                   ; 0208BB58 0050a0e1
	ldr      r1, [r5, #0x24]          ; 0208BB5C 241095e5
	tst      r1, #0x80                ; 0208BB60 800011e3
	beq      .loc_0208BB88            ; 0208BB64 0700000a
	bl       Sub_0208ABC0             ; 0208BB68 14fcffeb
	ldr      r2, [r5, #0x44]          ; 0208BB6C 442095e5
	mov      r1, r0                   ; 0208BB70 0010a0e1
	ldr      r0, [r5, #0x4c]          ; 0208BB74 4c0095e5
	lsl      r2, r2, #1               ; 0208BB78 8220a0e1
	bl       Memcpy_02007EA8          ; 0208BB7C c9f0fdeb
	mov      r0, r5                   ; 0208BB80 0500a0e1
	bl       Sub_0208AB84             ; 0208BB84 fefbffeb
.loc_0208BB88:
	ldr      r0, [r5, #0x20]          ; 0208BB88 200095e5
	tst      r0, #0x80000000          ; 0208BB8C 020110e3
	popeq    {r3, r4, r5, pc}         ; 0208BB90 3880bd08
	ldr      r4, [r5, #0x48]          ; 0208BB94 484095e5
	cmp      r4, #0                   ; 0208BB98 000054e3
	beq      .loc_0208BBA4            ; 0208BB9C 0000000a
	bl       AllocCountDec            ; 0208BBA0 62b9ffeb
.loc_0208BBA4:
	ldr      r0, [pc, #0x2c]          ; 0208BBA4 2c009fe5
	mov      r1, r4                   ; 0208BBA8 0410a0e1
	ldr      r0, [r0]                 ; 0208BBAC 000090e5
	bl       HeapFree                 ; 0208BBB0 d172feeb
	ldr      r4, [r5, #0x4c]          ; 0208BBB4 4c4095e5
	cmp      r4, #0                   ; 0208BBB8 000054e3
	beq      .loc_0208BBC4            ; 0208BBBC 0000000a
	bl       AllocCountDec            ; 0208BBC0 5ab9ffeb
.loc_0208BBC4:
	ldr      r0, [pc, #0xc]           ; 0208BBC4 0c009fe5
	mov      r1, r4                   ; 0208BBC8 0410a0e1
	ldr      r0, [r0]                 ; 0208BBCC 000090e5
	bl       HeapFree                 ; 0208BBD0 c972feeb
	pop      {r3, r4, r5, pc}         ; 0208BBD4 3880bde8
	.word    0x02173614          ; 0208BBD8


Sub_0208BBDC::
; Contains a loop
; arm at 0x0208BBDC, 0xD0 bytes
; calls: Sub_0208ABC0, Sub_0208AC18, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0208BBDC f0472de9
	mov      sl, r0                   ; 0208BBE0 00a0a0e1
	ldr      r1, [sl, #0x34]          ; 0208BBE4 34109ae5
	ldr      r0, [sl, #0x30]          ; 0208BBE8 30009ae5
	add      r1, r1, #0x1000          ; 0208BBEC 011a81e2
	str      r1, [sl, #0x34]          ; 0208BBF0 34108ae5
	cmp      r1, r0                   ; 0208BBF4 000051e1
	mov      r4, #0                   ; 0208BBF8 0040a0e3
	blt      .loc_0208BCA4            ; 0208BBFC 280000ba
.loc_0208BC00:
	mov      r0, sl                   ; 0208BC00 0a00a0e1
	ldr      r5, [sl, #0x48]          ; 0208BC04 48509ae5
	bl       Sub_0208ABC0             ; 0208BC08 ecfbffeb
	ldr      r2, [sl, #0x44]          ; 0208BC0C 44209ae5
	mov      sb, #0                   ; 0208BC10 0090a0e3
	mov      r6, r0                   ; 0208BC14 0060a0e1
	mov      r8, sb                   ; 0208BC18 0980a0e1
	cmp      r2, #0                   ; 0208BC1C 000052e3
	ldr      r7, [sl, #0x54]          ; 0208BC20 54709ae5
	ble      .loc_0208BC64            ; 0208BC24 0e0000da
.loc_0208BC28:
	lsl      r1, r8, #1               ; 0208BC28 8810a0e1
	ldrh     r0, [r5, r1]             ; 0208BC2C b10095e1
	ldrh     r1, [r7, r1]             ; 0208BC30 b11097e1
	ldrh     r2, [sl, #0x58]          ; 0208BC34 b825dae1
	bl       Sub_0208AC18             ; 0208BC38 f6fbffeb
	lsl      r2, r8, #1               ; 0208BC3C 8820a0e1
	strh     r0, [r6, r2]             ; 0208BC40 b20086e1
	ldrh     r1, [r6, r2]             ; 0208BC44 b21096e1
	ldrh     r0, [r7, r2]             ; 0208BC48 b20097e1
	ldr      r2, [sl, #0x44]          ; 0208BC4C 44209ae5
	add      r8, r8, #1               ; 0208BC50 018088e2
	cmp      r1, r0                   ; 0208BC54 000051e1
	addeq    sb, sb, #1               ; 0208BC58 01908902
	cmp      r8, r2                   ; 0208BC5C 020058e1
	blt      .loc_0208BC28            ; 0208BC60 f0ffffba
.loc_0208BC64:
	mov      r0, r6                   ; 0208BC64 0600a0e1
	mov      r1, r5                   ; 0208BC68 0510a0e1
	lsl      r2, r2, #1               ; 0208BC6C 8220a0e1
	bl       Memcpy_02007EA8          ; 0208BC70 8cf0fdeb
	ldr      r0, [sl, #0x44]          ; 0208BC74 44009ae5
	ldr      r2, [sl, #0x34]          ; 0208BC78 34209ae5
	ldr      r1, [sl, #0x30]          ; 0208BC7C 30109ae5
	cmp      sb, r0                   ; 0208BC80 000059e1
	sub      r0, r2, r1               ; 0208BC84 010042e0
	str      r0, [sl, #0x34]          ; 0208BC88 34008ae5
	orr      r4, r4, #2               ; 0208BC8C 024084e3
	ldr      r1, [sl, #0x34]          ; 0208BC90 34109ae5
	ldr      r0, [sl, #0x30]          ; 0208BC94 30009ae5
	orrge    r4, r4, #1               ; 0208BC98 014084a3
	cmp      r1, r0                   ; 0208BC9C 000051e1
	bge      .loc_0208BC00            ; 0208BCA0 d6ffffaa
.loc_0208BCA4:
	mov      r0, r4                   ; 0208BCA4 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0208BCA8 f087bde8


Sub_0208BCAC::
; General logic (not yet identified)
; arm at 0x0208BCAC, 0x88 bytes
; calls: Sub_0208ABC0, Memcpy_02007EA8, Sub_0208AB84, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208BCAC 38402de9
	mov      r5, r0                   ; 0208BCB0 0050a0e1
	ldr      r1, [r5, #0x24]          ; 0208BCB4 241095e5
	tst      r1, #0x80                ; 0208BCB8 800011e3
	beq      .loc_0208BCE0            ; 0208BCBC 0700000a
	bl       Sub_0208ABC0             ; 0208BCC0 befbffeb
	ldr      r2, [r5, #0x44]          ; 0208BCC4 442095e5
	mov      r1, r0                   ; 0208BCC8 0010a0e1
	ldr      r0, [r5, #0x4c]          ; 0208BCCC 4c0095e5
	lsl      r2, r2, #1               ; 0208BCD0 8220a0e1
	bl       Memcpy_02007EA8          ; 0208BCD4 73f0fdeb
	mov      r0, r5                   ; 0208BCD8 0500a0e1
	bl       Sub_0208AB84             ; 0208BCDC a8fbffeb
.loc_0208BCE0:
	ldr      r0, [r5, #0x20]          ; 0208BCE0 200095e5
	tst      r0, #0x80000000          ; 0208BCE4 020110e3
	popeq    {r3, r4, r5, pc}         ; 0208BCE8 3880bd08
	ldr      r4, [r5, #0x48]          ; 0208BCEC 484095e5
	cmp      r4, #0                   ; 0208BCF0 000054e3
	beq      .loc_0208BCFC            ; 0208BCF4 0000000a
	bl       AllocCountDec            ; 0208BCF8 0cb9ffeb
.loc_0208BCFC:
	ldr      r0, [pc, #0x2c]          ; 0208BCFC 2c009fe5
	mov      r1, r4                   ; 0208BD00 0410a0e1
	ldr      r0, [r0]                 ; 0208BD04 000090e5
	bl       HeapFree                 ; 0208BD08 7b72feeb
	ldr      r4, [r5, #0x4c]          ; 0208BD0C 4c4095e5
	cmp      r4, #0                   ; 0208BD10 000054e3
	beq      .loc_0208BD1C            ; 0208BD14 0000000a
	bl       AllocCountDec            ; 0208BD18 04b9ffeb
.loc_0208BD1C:
	ldr      r0, [pc, #0xc]           ; 0208BD1C 0c009fe5
	mov      r1, r4                   ; 0208BD20 0410a0e1
	ldr      r0, [r0]                 ; 0208BD24 000090e5
	bl       HeapFree                 ; 0208BD28 7372feeb
	pop      {r3, r4, r5, pc}         ; 0208BD2C 3880bde8
	.word    0x02173614          ; 0208BD30


Sub_0208BD34::
; Contains a loop
; arm at 0x0208BD34, 0xFC bytes
; calls: TaskCreate, Thunk_02025988, SoundLoad, Sub_02026D98, MusicSetVolume, SoundSetVolume
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208BD34 f8402de9
	; func pointer
	ldr      r0, [pc, #0xd8]          ; 0208BD38 d8009fe5
	mov      r1, #0xf000              ; 0208BD3C 0f1aa0e3
	bl       TaskCreate               ; 0208BD40 b9b4ffeb
	mov      r4, r0                   ; 0208BD44 0040a0e1
	ldr      r2, [r4, #0x14]          ; 0208BD48 142094e5
	ldr      r1, [pc, #0xc8]          ; 0208BD4C c8109fe5
	add      r0, r4, #0x28            ; 0208BD50 280084e2
	str      r2, [r1]                 ; 0208BD54 002081e5
	bl       Thunk_02025988           ; 0208BD58 0a67feeb
	mov      r5, #0                   ; 0208BD5C 0050a0e3
	add      r6, r4, #0x2c            ; 0208BD60 2c6084e2
	b        .loc_0208BD74            ; 0208BD64 020000ea
.loc_0208BD68:
	add      r0, r6, r5, lsl #2       ; 0208BD68 050186e0
	bl       Thunk_02025988           ; 0208BD6C 0567feeb
	add      r5, r5, #1               ; 0208BD70 015085e2
.loc_0208BD74:
	cmp      r5, #0xf                 ; 0208BD74 0f0055e3
	blt      .loc_0208BD68            ; 0208BD78 faffffba
	mvn      r0, #0                   ; 0208BD7C 0000e0e3
	str      r0, [r4, #0x1c]          ; 0208BD80 1c0084e5
	str      r0, [r4, #0x20]          ; 0208BD84 200084e5
	mov      r5, #0                   ; 0208BD88 0050a0e3
	str      r0, [r4, #0x24]          ; 0208BD8C 240084e5
	mov      r1, r5                   ; 0208BD90 0510a0e1
	ldr      r0, [pc, #0x84]          ; 0208BD94 84009fe5
	b        .loc_0208BDA4            ; 0208BD98 010000ea
.loc_0208BD9C:
	strb     r1, [r0, r5]             ; 0208BD9C 0510c0e7
	add      r5, r5, #1               ; 0208BDA0 015085e2
.loc_0208BDA4:
	cmp      r5, #0x110               ; 0208BDA4 110e55e3
	blt      .loc_0208BD9C            ; 0208BDA8 fbffffba
	mov      r5, #0                   ; 0208BDAC 0050a0e3
	; ptr 0x02121A44
	ldr      r7, [pc, #0x6c]          ; 0208BDB0 6c709fe5
	mov      r6, #1                   ; 0208BDB4 0160a0e3
	b        .loc_0208BDD8            ; 0208BDB8 060000ea
.loc_0208BDBC:
	lsl      r0, r5, #1               ; 0208BDBC 8500a0e1
	ldrsh    r0, [r7, r0]             ; 0208BDC0 f00097e1
	mov      r1, r6                   ; 0208BDC4 0610a0e1
	bl       SoundLoad                ; 0208BDC8 d20100eb
	cmp      r0, #0                   ; 0208BDCC 000050e3
	beq      .loc_0208BDE0            ; 0208BDD0 0200000a
	add      r5, r5, #1               ; 0208BDD4 015085e2
.loc_0208BDD8:
	cmp      r5, #0xd                 ; 0208BDD8 0d0055e3
	blt      .loc_0208BDBC            ; 0208BDDC f6ffffba
.loc_0208BDE0:
	ldr      r0, [pc, #0x40]          ; 0208BDE0 40009fe5
	ldr      r0, [r0]                 ; 0208BDE4 000090e5
	bl       Sub_02026D98             ; 0208BDE8 ea6bfeeb
	ldr      r1, [pc, #0x38]          ; 0208BDEC 38109fe5
	str      r0, [r4, #0x1c]          ; 0208BDF0 1c0084e5
	ldr      r0, [r1]                 ; 0208BDF4 000091e5
	bl       Sub_02026D98             ; 0208BDF8 e66bfeeb
	mov      r5, #0x7f                ; 0208BDFC 7f50a0e3
	str      r0, [r4, #0x24]          ; 0208BE00 240084e5
	mov      r0, r5                   ; 0208BE04 0500a0e1
	bl       MusicSetVolume           ; 0208BE08 8a0100eb
	mov      r0, r5                   ; 0208BE0C 0500a0e1
	bl       SoundSetVolume           ; 0208BE10 900100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0208BE14 f880bde8
	; func pointer -> Thunk_0208C494
	.word    0x0208C494          ; 0208BE18
	.word    0x0223114C          ; 0208BE1C
	.word    0x02231160          ; 0208BE20
	.word    0x02121A44          ; 0208BE24
	.word    0x02183860          ; 0208BE28
	.word    0x02183864          ; 0208BE2C


Sub_0208BE30::
; General logic (not yet identified)
; arm at 0x0208BE30, 0x18 bytes
; calls: Thunk_0202576C, Sub_02025938
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208BE30 08402de9
	mov      r0, #0                   ; 0208BE34 0000a0e3
	bl       Thunk_0202576C           ; 0208BE38 4b66feeb
	mov      r0, #1                   ; 0208BE3C 0100a0e3
	bl       Sub_02025938             ; 0208BE40 bc66feeb
	pop      {r3, pc}                 ; 0208BE44 0880bde8


Sub_0208BE48::
; General logic (not yet identified)
; arm at 0x0208BE48, 0x18 bytes
; calls: Sub_02025938, Thunk_0202576C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208BE48 08402de9
	mov      r0, #0                   ; 0208BE4C 0000a0e3
	bl       Sub_02025938             ; 0208BE50 b866feeb
	mov      r0, #0x7f                ; 0208BE54 7f00a0e3
	bl       Thunk_0202576C           ; 0208BE58 4366feeb
	pop      {r3, pc}                 ; 0208BE5C 0880bde8


ScriptSub_0208BE60::
; General logic (not yet identified)
; arm at 0x0208BE60, 0x28 bytes
; calls: SoundLoad
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208BE60 08402de9
	ldr      r1, [pc, #0x18]          ; 0208BE64 18109fe5
	ldrb     r1, [r1, r0]             ; 0208BE68 0010d1e7
	tst      r1, #6                   ; 0208BE6C 060011e3
	movne    r0, #1                   ; 0208BE70 0100a013
	popne    {r3, pc}                 ; 0208BE74 0880bd18
	mov      r1, #0                   ; 0208BE78 0010a0e3
	bl       SoundLoad                ; 0208BE7C a50100eb
	pop      {r3, pc}                 ; 0208BE80 0880bde8
	.word    0x02231160          ; 0208BE84


SoundMark::
; Leaf function (calls nothing)
; arm at 0x0208BE88, 0x2C bytes
; called from 3 known site(s)
	.arm
	cmp      r0, #0                   ; 0208BE88 000050e3
	bxlt     lr                       ; 0208BE8C 1eff2fb1
	cmp      r0, #0x110               ; 0208BE90 110e50e3
	bxge     lr                       ; 0208BE94 1eff2fa1
	ldr      r2, [pc, #0x10]          ; 0208BE98 10209fe5
	ldrb     r1, [r2, r0]             ; 0208BE9C 0010d2e7
	tst      r1, #6                   ; 0208BEA0 060011e3
	orreq    r1, r1, #1               ; 0208BEA4 01108103
	strbeq   r1, [r2, r0]             ; 0208BEA8 0010c207
	bx       lr                       ; 0208BEAC 1eff2fe1
	.word    0x02231160          ; 0208BEB0


SoundLoadMarked::
; Contains a loop
; arm at 0x0208BEB4, 0x5C bytes
; calls: SoundLoad
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208BEB4 70402de9
	mov      r6, #0                   ; 0208BEB8 0060a0e3
	mov      r4, r6                   ; 0208BEBC 0640a0e1
	ldr      r5, [pc, #0x44]          ; 0208BEC0 44509fe5
	b        .loc_0208BEFC            ; 0208BEC4 0c0000ea
.loc_0208BEC8:
	ldrb     r0, [r5, r6]             ; 0208BEC8 0600d5e7
	tst      r0, #1                   ; 0208BECC 010010e3
	beq      .loc_0208BEF8            ; 0208BED0 0800000a
	mov      r0, r6                   ; 0208BED4 0600a0e1
	mov      r1, r4                   ; 0208BED8 0410a0e1
	bl       SoundLoad                ; 0208BEDC 8d0100eb
	cmp      r0, #0                   ; 0208BEE0 000050e3
	moveq    r0, r4                   ; 0208BEE4 0400a001
	popeq    {r4, r5, r6, pc}         ; 0208BEE8 7080bd08
	ldrb     r0, [r5, r6]             ; 0208BEEC 0600d5e7
	and      r0, r0, #0xfe            ; 0208BEF0 fe0000e2
	strb     r0, [r5, r6]             ; 0208BEF4 0600c5e7
.loc_0208BEF8:
	add      r6, r6, #1               ; 0208BEF8 016086e2
.loc_0208BEFC:
	cmp      r6, #0x110               ; 0208BEFC 110e56e3
	blt      .loc_0208BEC8            ; 0208BF00 f0ffffba
	mov      r0, #1                   ; 0208BF04 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0208BF08 7080bde8
	.word    0x02231160          ; 0208BF0C


SoundFreeLoaded::
; Contains a loop
; arm at 0x0208BF10, 0xD0 bytes
; calls: TaskFindById, Thunk_0207AD6C, Sub_02025A6C, Strlen_0208C498, Sub_0208C368, Sub_02026DE4
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208BF10 f8432de9
	ldr      r0, [pc, #0xb8]          ; 0208BF14 b8009fe5
	ldr      r0, [r0]                 ; 0208BF18 000090e5
	bl       TaskFindById             ; 0208BF1C 8eb4ffeb
	movs     r5, r0                   ; 0208BF20 0050b0e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208BF24 f883bd08
	bl       Thunk_0207AD6C           ; 0208BF28 8fbbffeb
	mov      r4, #0                   ; 0208BF2C 0040a0e3
	add      r7, r5, #0x2c            ; 0208BF30 2c7085e2
	mov      r8, r4                   ; 0208BF34 0480a0e1
	mov      sb, #1                   ; 0208BF38 0190a0e3
	ldr      r6, [pc, #0x94]          ; 0208BF3C 94609fe5
	b        .loc_0208BF94            ; 0208BF40 130000ea
.loc_0208BF44:
	add      r0, r5, r4, lsl #2       ; 0208BF44 040185e0
	ldr      r0, [r0, #0x2c]          ; 0208BF48 2c0090e5
	cmp      r0, #0                   ; 0208BF4C 000050e3
	movne    r0, sb                   ; 0208BF50 0900a011
	moveq    r0, r8                   ; 0208BF54 0800a001
	cmp      r0, #0                   ; 0208BF58 000050e3
	beq      .loc_0208BF90            ; 0208BF5C 0b00000a
	add      r0, r7, r4, lsl #2       ; 0208BF60 040187e0
	bl       Sub_02025A6C             ; 0208BF64 c066feeb
	bl       Strlen_0208C498          ; 0208BF68 4a0100eb
	cmp      r0, #0                   ; 0208BF6C 000050e3
	blt      .loc_0208BF90            ; 0208BF70 060000ba
	cmp      r0, #0x110               ; 0208BF74 110e50e3
	bge      .loc_0208BF90            ; 0208BF78 040000aa
	ldrb     r0, [r6, r0]             ; 0208BF7C 0000d6e7
	tst      r0, #4                   ; 0208BF80 040010e3
	bne      .loc_0208BF90            ; 0208BF84 0100001a
	mov      r0, r4                   ; 0208BF88 0400a0e1
	bl       Sub_0208C368             ; 0208BF8C f50000eb
.loc_0208BF90:
	add      r4, r4, #1               ; 0208BF90 014084e2
.loc_0208BF94:
	cmp      r4, #0xf                 ; 0208BF94 0f0054e3
	blt      .loc_0208BF44            ; 0208BF98 e9ffffba
	ldr      r0, [pc, #0x38]          ; 0208BF9C 38009fe5
	ldr      r1, [r5, #0x1c]          ; 0208BFA0 1c1095e5
	ldr      r0, [r0]                 ; 0208BFA4 000090e5
	bl       Sub_02026DE4             ; 0208BFA8 8d6bfeeb
	mov      r4, #0                   ; 0208BFAC 0040a0e3
	ldr      r1, [pc, #0x20]          ; 0208BFB0 20109fe5
	b        .loc_0208BFC8            ; 0208BFB4 030000ea
.loc_0208BFB8:
	ldrb     r0, [r1, r4]             ; 0208BFB8 0400d1e7
	and      r0, r0, #0xfc            ; 0208BFBC fc0000e2
	strb     r0, [r1, r4]             ; 0208BFC0 0400c1e7
	add      r4, r4, #1               ; 0208BFC4 014084e2
.loc_0208BFC8:
	cmp      r4, #0x110               ; 0208BFC8 110e54e3
	blt      .loc_0208BFB8            ; 0208BFCC f9ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208BFD0 f883bde8
	.word    0x0223114C          ; 0208BFD4
	.word    0x02231160          ; 0208BFD8
	.word    0x02183860          ; 0208BFDC


MusicPlay::
; music_play(id): does nothing when it is already playing.
; arm at 0x0208BFE0, 0xDC bytes
; calls: TaskFindById, MusicGetCurrent, MusicIsPlaying, Sub_0208C0BC, Thunk_0207AD58, Sub_02026DE4, CacheMpu_02026F58, Sub_0202782C
; called from 17 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208BFE0 70402de9
	movs     r5, r0                   ; 0208BFE4 0050b0e1
	popmi    {r4, r5, r6, pc}         ; 0208BFE8 7080bd48
	cmp      r5, #0x3d                ; 0208BFEC 3d0055e3
	popge    {r4, r5, r6, pc}         ; 0208BFF0 7080bda8
	ldr      r0, [pc, #0xb4]          ; 0208BFF4 b4009fe5
	ldr      r0, [r0]                 ; 0208BFF8 000090e5
	bl       TaskFindById             ; 0208BFFC 56b4ffeb
	movs     r4, r0                   ; 0208C000 0040b0e1
	popeq    {r4, r5, r6, pc}         ; 0208C004 7080bd08
	; ptr 0x02121A60
	ldr      r0, [pc, #0xa4]          ; 0208C008 a4009fe5
	lsl      r1, r5, #1               ; 0208C00C 8510a0e1
	ldrsh    r6, [r0, r1]             ; 0208C010 f16090e1
	bl       MusicGetCurrent          ; 0208C014 3f0000eb
	cmp      r5, r0                   ; 0208C018 000055e1
	popeq    {r4, r5, r6, pc}         ; 0208C01C 7080bd08
	bl       MusicIsPlaying           ; 0208C020 4d0000eb
	cmp      r0, #0                   ; 0208C024 000050e3
	beq      .loc_0208C030            ; 0208C028 0000000a
	bl       Sub_0208C0BC             ; 0208C02C 220000eb
.loc_0208C030:
	bl       Thunk_0207AD58           ; 0208C030 48bbffeb
	ldr      r0, [r4, #0x20]          ; 0208C034 200094e5
	cmp      r0, r6                   ; 0208C038 060050e1
	beq      .loc_0208C074            ; 0208C03C 0c00000a
	mvn      r5, #0                   ; 0208C040 0050e0e3
	cmp      r0, r5                   ; 0208C044 050050e1
	beq      .loc_0208C060            ; 0208C048 0400000a
	ldr      r0, [pc, #0x64]          ; 0208C04C 64009fe5
	ldr      r1, [r4, #0x24]          ; 0208C050 241094e5
	ldr      r0, [r0]                 ; 0208C054 000090e5
	bl       Sub_02026DE4             ; 0208C058 616bfeeb
	str      r5, [r4, #0x20]          ; 0208C05C 205084e5
.loc_0208C060:
	ldr      r1, [pc, #0x50]          ; 0208C060 50109fe5
	mov      r0, r6                   ; 0208C064 0600a0e1
	ldr      r1, [r1]                 ; 0208C068 001091e5
	bl       CacheMpu_02026F58        ; 0208C06C b96bfeeb
	str      r6, [r4, #0x20]          ; 0208C070 206084e5
.loc_0208C074:
	mov      r1, r6                   ; 0208C074 0610a0e1
	add      r0, r4, #0x28            ; 0208C078 280084e2
	bl       Sub_0202782C             ; 0208C07C ea6dfeeb
	cmp      r0, #0                   ; 0208C080 000050e3
	popne    {r4, r5, r6, pc}         ; 0208C084 7080bd18
	ldr      r0, [r4, #0x20]          ; 0208C088 200094e5
	mvn      r5, #0                   ; 0208C08C 0050e0e3
	cmp      r0, r5                   ; 0208C090 050050e1
	popeq    {r4, r5, r6, pc}         ; 0208C094 7080bd08
	ldr      r0, [pc, #0x18]          ; 0208C098 18009fe5
	ldr      r1, [r4, #0x24]          ; 0208C09C 241094e5
	ldr      r0, [r0]                 ; 0208C0A0 000090e5
	bl       Sub_02026DE4             ; 0208C0A4 4e6bfeeb
	str      r5, [r4, #0x20]          ; 0208C0A8 205084e5
	pop      {r4, r5, r6, pc}         ; 0208C0AC 7080bde8
	.word    0x0223114C          ; 0208C0B0
	.word    0x02121A60          ; 0208C0B4
	.word    0x02183864          ; 0208C0B8


Sub_0208C0BC::
; General logic (not yet identified)
; arm at 0x0208C0BC, 0x14 bytes
; calls: Thunk_0207AD58, MusicStop
; called from 9 known site(s)
	.arm
	push     {r3, lr}                 ; 0208C0BC 08402de9
	bl       Thunk_0207AD58           ; 0208C0C0 24bbffeb
	mov      r0, #0                   ; 0208C0C4 0000a0e3
	bl       MusicStop                ; 0208C0C8 000000eb
	pop      {r3, pc}                 ; 0208C0CC 0880bde8


MusicStop::
; General logic (not yet identified)
; arm at 0x0208C0D0, 0x48 bytes
; calls: TaskFindById, Thunk_0207AD58, Thunk_02025928
; called from 15 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208C0D0 38402de9
	ldr      r1, [pc, #0x38]          ; 0208C0D4 38109fe5
	mov      r5, r0                   ; 0208C0D8 0050a0e1
	ldr      r0, [r1]                 ; 0208C0DC 000091e5
	bl       TaskFindById             ; 0208C0E0 1db4ffeb
	movs     r4, r0                   ; 0208C0E4 0040b0e1
	popeq    {r3, r4, r5, pc}         ; 0208C0E8 3880bd08
	bl       Thunk_0207AD58           ; 0208C0EC 19bbffeb
	ldr      r0, [r4, #0x28]          ; 0208C0F0 280094e5
	cmp      r0, #0                   ; 0208C0F4 000050e3
	popeq    {r3, r4, r5, pc}         ; 0208C0F8 3880bd08
	cmp      r5, #0                   ; 0208C0FC 000055e3
	movlt    r5, #0x10                ; 0208C100 1050a0b3
	mov      r1, r5                   ; 0208C104 0510a0e1
	add      r0, r4, #0x28            ; 0208C108 280084e2
	bl       Thunk_02025928           ; 0208C10C 0566feeb
	pop      {r3, r4, r5, pc}         ; 0208C110 3880bde8
	.word    0x0223114C          ; 0208C114


MusicGetCurrent::
; General logic (not yet identified)
; arm at 0x0208C118, 0x44 bytes
; calls: TaskFindById, Thunk_0207AD58, Sub_02025A6C, MusicSub_0208C4D8
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 0208C118 10402de9
	ldr      r0, [pc, #0x34]          ; 0208C11C 34009fe5
	ldr      r0, [r0]                 ; 0208C120 000090e5
	bl       TaskFindById             ; 0208C124 0cb4ffeb
	movs     r4, r0                   ; 0208C128 0040b0e1
	mvneq    r0, #0                   ; 0208C12C 0000e003
	popeq    {r4, pc}                 ; 0208C130 1080bd08
	bl       Thunk_0207AD58           ; 0208C134 07bbffeb
	ldr      r0, [r4, #0x28]          ; 0208C138 280094e5
	cmp      r0, #0                   ; 0208C13C 000050e3
	mvneq    r0, #0                   ; 0208C140 0000e003
	popeq    {r4, pc}                 ; 0208C144 1080bd08
	add      r0, r4, #0x28            ; 0208C148 280084e2
	bl       Sub_02025A6C             ; 0208C14C 4666feeb
	bl       MusicSub_0208C4D8        ; 0208C150 e00000eb
	pop      {r4, pc}                 ; 0208C154 1080bde8
	.word    0x0223114C          ; 0208C158


MusicIsPlaying::
; General logic (not yet identified)
; arm at 0x0208C15C, 0x1C bytes
; calls: Thunk_0207AD58, MusicGetCurrent
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0208C15C 08402de9
	bl       Thunk_0207AD58           ; 0208C160 fcbaffeb
	bl       MusicGetCurrent          ; 0208C164 ebffffeb
	cmn      r0, #1                   ; 0208C168 010070e3
	movne    r0, #1                   ; 0208C16C 0100a013
	moveq    r0, #0                   ; 0208C170 0000a003
	pop      {r3, pc}                 ; 0208C174 0880bde8


Sub_0208C178::
; General logic (not yet identified)
; arm at 0x0208C178, 0x5C bytes
; calls: TaskFindById, Thunk_0207AD58, MusicIsPlaying, Sub_0208C0BC, Sub_02026DE4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208C178 38402de9
	ldr      r0, [pc, #0x48]          ; 0208C17C 48009fe5
	ldr      r0, [r0]                 ; 0208C180 000090e5
	bl       TaskFindById             ; 0208C184 f4b3ffeb
	movs     r5, r0                   ; 0208C188 0050b0e1
	popeq    {r3, r4, r5, pc}         ; 0208C18C 3880bd08
	bl       Thunk_0207AD58           ; 0208C190 f0baffeb
	bl       MusicIsPlaying           ; 0208C194 f0ffffeb
	cmp      r0, #0                   ; 0208C198 000050e3
	beq      .loc_0208C1A4            ; 0208C19C 0000000a
	bl       Sub_0208C0BC             ; 0208C1A0 c5ffffeb
.loc_0208C1A4:
	ldr      r0, [r5, #0x20]          ; 0208C1A4 200095e5
	mvn      r4, #0                   ; 0208C1A8 0040e0e3
	cmp      r0, r4                   ; 0208C1AC 040050e1
	popeq    {r3, r4, r5, pc}         ; 0208C1B0 3880bd08
	ldr      r0, [pc, #0x14]          ; 0208C1B4 14009fe5
	ldr      r1, [r5, #0x24]          ; 0208C1B8 241095e5
	ldr      r0, [r0]                 ; 0208C1BC 000090e5
	bl       Sub_02026DE4             ; 0208C1C0 076bfeeb
	str      r4, [r5, #0x20]          ; 0208C1C4 204085e5
	pop      {r3, r4, r5, pc}         ; 0208C1C8 3880bde8
	.word    0x0223114C          ; 0208C1CC
	.word    0x02183864          ; 0208C1D0


SoundEffectPlay::
; sound_effect_play(id): returns the slot used or -1.
; arm at 0x0208C1D4, 0xF4 bytes
; calls: TaskFindById, Thunk_0207AD6C, SoundLoad, SoundFreeLoaded, Sub_0202782C
; called from 92 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208C1D4 f8402de9
	movs     r6, r0                   ; 0208C1D8 0060b0e1
	bmi      .loc_0208C1E8            ; 0208C1DC 0100004a
	cmp      r6, #0x110               ; 0208C1E0 110e56e3
	blt      .loc_0208C1F0            ; 0208C1E4 010000ba
.loc_0208C1E8:
	mvn      r0, #0                   ; 0208C1E8 0000e0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0208C1EC f880bde8
.loc_0208C1F0:
	ldr      r0, [pc, #0xc4]          ; 0208C1F0 c4009fe5
	ldr      r0, [r0]                 ; 0208C1F4 000090e5
	bl       TaskFindById             ; 0208C1F8 d7b3ffeb
	movs     r5, r0                   ; 0208C1FC 0050b0e1
	mvneq    r0, #0                   ; 0208C200 0000e003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0208C204 f880bd08
	mov      r4, #0                   ; 0208C208 0040a0e3
	mov      r0, r4                   ; 0208C20C 0400a0e1
	mov      r1, #1                   ; 0208C210 0110a0e3
	b        .loc_0208C238            ; 0208C214 070000ea
.loc_0208C218:
	add      r2, r5, r4, lsl #2       ; 0208C218 042185e0
	ldr      r2, [r2, #0x2c]          ; 0208C21C 2c2092e5
	cmp      r2, #0                   ; 0208C220 000052e3
	movne    r2, r1                   ; 0208C224 0120a011
	moveq    r2, r0                   ; 0208C228 0020a001
	cmp      r2, #0                   ; 0208C22C 000052e3
	beq      .loc_0208C240            ; 0208C230 0200000a
	add      r4, r4, #1               ; 0208C234 014084e2
.loc_0208C238:
	cmp      r4, #0xf                 ; 0208C238 0f0054e3
	blt      .loc_0208C218            ; 0208C23C f5ffffba
.loc_0208C240:
	cmp      r4, #0xf                 ; 0208C240 0f0054e3
	mvneq    r0, #0                   ; 0208C244 0000e003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0208C248 f880bd08
	bl       Thunk_0207AD6C           ; 0208C24C c6baffeb
	ldr      r0, [pc, #0x68]          ; 0208C250 68009fe5
	ldrb     r0, [r0, r6]             ; 0208C254 0600d0e7
	tst      r0, #6                   ; 0208C258 060010e3
	bne      .loc_0208C294            ; 0208C25C 0c00001a
	mov      r7, #0                   ; 0208C260 0070a0e3
	mov      r0, r6                   ; 0208C264 0600a0e1
	mov      r1, r7                   ; 0208C268 0710a0e1
	bl       SoundLoad                ; 0208C26C a90000eb
	cmp      r0, #0                   ; 0208C270 000050e3
	bne      .loc_0208C294            ; 0208C274 0600001a
	bl       SoundFreeLoaded          ; 0208C278 24ffffeb
	mov      r0, r6                   ; 0208C27C 0600a0e1
	mov      r1, r7                   ; 0208C280 0710a0e1
	bl       SoundLoad                ; 0208C284 a30000eb
	cmp      r0, #0                   ; 0208C288 000050e3
	subeq    r0, r7, #1               ; 0208C28C 01004702
	popeq    {r3, r4, r5, r6, r7, pc} ; 0208C290 f880bd08
.loc_0208C294:
	; ptr 0x02121ADC
	ldr      r0, [pc, #0x28]          ; 0208C294 28009fe5
	lsl      r1, r6, #1               ; 0208C298 8610a0e1
	ldrsh    r1, [r0, r1]             ; 0208C29C f11090e1
	add      r0, r5, #0x2c            ; 0208C2A0 2c0085e2
	add      r0, r0, r4, lsl #2       ; 0208C2A4 040180e0
	bl       Sub_0202782C             ; 0208C2A8 5f6dfeeb
	cmp      r0, #1                   ; 0208C2AC 010050e3
	moveq    r0, r4                   ; 0208C2B0 0400a001
	mvnne    r0, #0                   ; 0208C2B4 0000e013
	pop      {r3, r4, r5, r6, r7, pc} ; 0208C2B8 f880bde8
	.word    0x0223114C          ; 0208C2BC
	.word    0x02231160          ; 0208C2C0
	.word    0x02121ADC          ; 0208C2C4


Sub_0208C2C8::
; General logic (not yet identified)
; arm at 0x0208C2C8, 0x14 bytes
; calls: Thunk_0207AD6C, SoundEffectStop
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0208C2C8 08402de9
	bl       Thunk_0207AD6C           ; 0208C2CC a6baffeb
	mvn      r0, #0                   ; 0208C2D0 0000e0e3
	bl       SoundEffectStop          ; 0208C2D4 000000eb
	pop      {r3, pc}                 ; 0208C2D8 0880bde8


SoundEffectStop::
; Contains a loop
; arm at 0x0208C2DC, 0x8C bytes
; calls: TaskFindById, Thunk_0207AD6C, Sub_02025A6C, Strlen_0208C498, Thunk_02025928
; called from 12 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208C2DC f8432de9
	mov      r7, r0                   ; 0208C2E0 0070a0e1
	mvn      r8, #0                   ; 0208C2E4 0080e0e3
	cmp      r7, r8                   ; 0208C2E8 080057e1
	poplt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208C2EC f883bdb8
	cmp      r7, #0x110               ; 0208C2F0 110e57e3
	popge    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208C2F4 f883bda8
	ldr      r0, [pc, #0x64]          ; 0208C2F8 64009fe5
	ldr      r0, [r0]                 ; 0208C2FC 000090e5
	bl       TaskFindById             ; 0208C300 95b3ffeb
	movs     r6, r0                   ; 0208C304 0060b0e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208C308 f883bd08
	bl       Thunk_0207AD6C           ; 0208C30C 96baffeb
	mov      r5, #0                   ; 0208C310 0050a0e3
	add      r4, r6, #0x2c            ; 0208C314 2c4086e2
	mov      sb, r5                   ; 0208C318 0590a0e1
.loc_0208C31C:
	cmp      r7, r8                   ; 0208C31C 080057e1
	beq      .loc_0208C338            ; 0208C320 0400000a
	add      r0, r4, r5, lsl #2       ; 0208C324 050184e0
	bl       Sub_02025A6C             ; 0208C328 cf65feeb
	bl       Strlen_0208C498          ; 0208C32C 590000eb
	cmp      r7, r0                   ; 0208C330 000057e1
	bne      .loc_0208C354            ; 0208C334 0600001a
.loc_0208C338:
	add      r0, r6, r5, lsl #2       ; 0208C338 050186e0
	ldr      r0, [r0, #0x2c]          ; 0208C33C 2c0090e5
	cmp      r0, #0                   ; 0208C340 000050e3
	beq      .loc_0208C354            ; 0208C344 0200000a
	mov      r1, sb                   ; 0208C348 0910a0e1
	add      r0, r4, r5, lsl #2       ; 0208C34C 050184e0
	bl       Thunk_02025928           ; 0208C350 7465feeb
.loc_0208C354:
	add      r5, r5, #1               ; 0208C354 015085e2
	cmp      r5, #0xf                 ; 0208C358 0f0055e3
	blt      .loc_0208C31C            ; 0208C35C eeffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208C360 f883bde8
	.word    0x0223114C          ; 0208C364


Sub_0208C368::
; General logic (not yet identified)
; arm at 0x0208C368, 0x58 bytes
; calls: TaskFindById, Thunk_0207AD6C, Thunk_02025928
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208C368 38402de9
	ldr      r1, [pc, #0x48]          ; 0208C36C 48109fe5
	mov      r5, r0                   ; 0208C370 0050a0e1
	ldr      r0, [r1]                 ; 0208C374 000091e5
	bl       TaskFindById             ; 0208C378 77b3ffeb
	movs     r4, r0                   ; 0208C37C 0040b0e1
	popeq    {r3, r4, r5, pc}         ; 0208C380 3880bd08
	cmp      r5, #0                   ; 0208C384 000055e3
	poplt    {r3, r4, r5, pc}         ; 0208C388 3880bdb8
	cmp      r5, #0xf                 ; 0208C38C 0f0055e3
	popge    {r3, r4, r5, pc}         ; 0208C390 3880bda8
	bl       Thunk_0207AD6C           ; 0208C394 74baffeb
	add      r0, r4, r5, lsl #2       ; 0208C398 050184e0
	ldr      r0, [r0, #0x2c]          ; 0208C39C 2c0090e5
	cmp      r0, #0                   ; 0208C3A0 000050e3
	popeq    {r3, r4, r5, pc}         ; 0208C3A4 3880bd08
	add      r0, r4, #0x2c            ; 0208C3A8 2c0084e2
	add      r0, r0, r5, lsl #2       ; 0208C3AC 050180e0
	mov      r1, #0                   ; 0208C3B0 0010a0e3
	bl       Thunk_02025928           ; 0208C3B4 5b65feeb
	pop      {r3, r4, r5, pc}         ; 0208C3B8 3880bde8
	.word    0x0223114C          ; 0208C3BC


SoundEffectIsPlaying::
; Contains a loop
; arm at 0x0208C3C0, 0x78 bytes
; calls: TaskFindById, Thunk_0207AD6C, Sub_02025A6C, Strlen_0208C498
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208C3C0 f0412de9
	ldr      r1, [pc, #0x68]          ; 0208C3C4 68109fe5
	mov      r4, r0                   ; 0208C3C8 0040a0e1
	ldr      r0, [r1]                 ; 0208C3CC 000091e5
	bl       TaskFindById             ; 0208C3D0 61b3ffeb
	movs     r8, r0                   ; 0208C3D4 0080b0e1
	moveq    r0, #0                   ; 0208C3D8 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0208C3DC f081bd08
	bl       Thunk_0207AD6C           ; 0208C3E0 61baffeb
	mov      r7, #0                   ; 0208C3E4 0070a0e3
	add      r6, r8, #0x2c            ; 0208C3E8 2c6088e2
	mvn      r5, #0                   ; 0208C3EC 0050e0e3
.loc_0208C3F0:
	cmp      r4, r5                   ; 0208C3F0 050054e1
	beq      .loc_0208C40C            ; 0208C3F4 0400000a
	add      r0, r6, r7, lsl #2       ; 0208C3F8 070186e0
	bl       Sub_02025A6C             ; 0208C3FC 9a65feeb
	bl       Strlen_0208C498          ; 0208C400 240000eb
	cmp      r4, r0                   ; 0208C404 000054e1
	bne      .loc_0208C420            ; 0208C408 0400001a
.loc_0208C40C:
	add      r0, r8, r7, lsl #2       ; 0208C40C 070188e0
	ldr      r0, [r0, #0x2c]          ; 0208C410 2c0090e5
	cmp      r0, #0                   ; 0208C414 000050e3
	movne    r0, #1                   ; 0208C418 0100a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0208C41C f081bd18
.loc_0208C420:
	add      r7, r7, #1               ; 0208C420 017087e2
	cmp      r7, #0xf                 ; 0208C424 0f0057e3
	blt      .loc_0208C3F0            ; 0208C428 f0ffffba
	mov      r0, #0                   ; 0208C42C 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0208C430 f081bde8
	.word    0x0223114C          ; 0208C434


MusicSetVolume::
; Leaf function (calls nothing)
; arm at 0x0208C438, 0x20 bytes
; called from 3 known site(s)
	.arm
	movs     r1, r0                   ; 0208C438 0010b0e1
	movmi    r1, #0                   ; 0208C43C 0010a043
	cmp      r1, #0x7f                ; 0208C440 7f0051e3
	; func pointer
	ldr      ip, [pc, #8]             ; 0208C444 08c09fe5
	movgt    r1, #0x7f                ; 0208C448 7f10a0c3
	mov      r0, #0                   ; 0208C44C 0000a0e3
	bx       ip                       ; 0208C450 1cff2fe1
	; func pointer -> SoundSub_02025844
	.word    0x02025844          ; 0208C454


SoundSetVolume::
; Contains a loop
; arm at 0x0208C458, 0x3C bytes
; calls: SoundSub_02025844
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208C458 38402de9
	movs     r5, r0                   ; 0208C45C 0050b0e1
	movmi    r5, #0                   ; 0208C460 0050a043
	cmp      r5, #0x7f                ; 0208C464 7f0055e3
	movgt    r5, #0x7f                ; 0208C468 7f50a0c3
	mov      r4, #0                   ; 0208C46C 0040a0e3
.loc_0208C470:
	cmp      r4, #0                   ; 0208C470 000054e3
	beq      .loc_0208C484            ; 0208C474 0200000a
	mov      r0, r4                   ; 0208C478 0400a0e1
	mov      r1, r5                   ; 0208C47C 0510a0e1
	bl       SoundSub_02025844        ; 0208C480 ef64feeb
.loc_0208C484:
	add      r4, r4, #1               ; 0208C484 014084e2
	cmp      r4, #0x20                ; 0208C488 200054e3
	blt      .loc_0208C470            ; 0208C48C f7ffffba
	pop      {r3, r4, r5, pc}         ; 0208C490 3880bde8


Thunk_0208C494::
; Thunk/veneer: forwards control to another routine
; arm at 0x0208C494, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 0208C494 1eff2fe1


Strlen_0208C498::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0208C498, 0x40 bytes, class: strlen
; called from 3 known site(s)
	.arm
	cmp      r0, #0                   ; 0208C498 000050e3
	mvnlt    r0, #0                   ; 0208C49C 0000e0b3
	bxlt     lr                       ; 0208C4A0 1eff2fb1
	; ptr 0x02121ADC
	ldr      r2, [pc, #0x28]          ; 0208C4A4 28209fe5
	mov      r3, #0                   ; 0208C4A8 0030a0e3
.loc_0208C4AC:
	lsl      r1, r3, #1               ; 0208C4AC 8310a0e1
	ldrsh    r1, [r2, r1]             ; 0208C4B0 f11092e1
	cmp      r0, r1                   ; 0208C4B4 010050e1
	moveq    r0, r3                   ; 0208C4B8 0300a001
	bxeq     lr                       ; 0208C4BC 1eff2f01
	add      r3, r3, #1               ; 0208C4C0 013083e2
	cmp      r3, #0x110               ; 0208C4C4 110e53e3
	blt      .loc_0208C4AC            ; 0208C4C8 f7ffffba
	mvn      r0, #0                   ; 0208C4CC 0000e0e3
	bx       lr                       ; 0208C4D0 1eff2fe1
	.word    0x02121ADC          ; 0208C4D4


MusicSub_0208C4D8::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0208C4D8, 0x40 bytes, class: strlen
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 0208C4D8 000050e3
	mvnlt    r0, #0                   ; 0208C4DC 0000e0b3
	bxlt     lr                       ; 0208C4E0 1eff2fb1
	; ptr 0x02121A60
	ldr      r2, [pc, #0x28]          ; 0208C4E4 28209fe5
	mov      r3, #0                   ; 0208C4E8 0030a0e3
.loc_0208C4EC:
	lsl      r1, r3, #1               ; 0208C4EC 8310a0e1
	ldrsh    r1, [r2, r1]             ; 0208C4F0 f11092e1
	cmp      r0, r1                   ; 0208C4F4 010050e1
	moveq    r0, r3                   ; 0208C4F8 0300a001
	bxeq     lr                       ; 0208C4FC 1eff2f01
	add      r3, r3, #1               ; 0208C500 013083e2
	cmp      r3, #0x3d                ; 0208C504 3d0053e3
	blt      .loc_0208C4EC            ; 0208C508 f7ffffba
	mvn      r0, #0                   ; 0208C50C 0000e0e3
	bx       lr                       ; 0208C510 1eff2fe1
	.word    0x02121A60          ; 0208C514


SoundLoad::
; General logic (not yet identified)
; arm at 0x0208C518, 0x98 bytes, class: cache_mpu
; calls: Thunk_0207AD6C, CacheMpu_02026F58
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208C518 38402de9
	movs     r4, r0                   ; 0208C51C 0040b0e1
	mov      r5, r1                   ; 0208C520 0150a0e1
	bmi      .loc_0208C530            ; 0208C524 0100004a
	cmp      r4, #0x110               ; 0208C528 110e54e3
	blt      .loc_0208C538            ; 0208C52C 010000ba
.loc_0208C530:
	mov      r0, #0                   ; 0208C530 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0208C534 3880bde8
.loc_0208C538:
	cmp      r5, #0                   ; 0208C538 000055e3
	bne      .loc_0208C554            ; 0208C53C 0400001a
	ldr      r0, [pc, #0x5c]          ; 0208C540 5c009fe5
	ldrb     r0, [r0, r4]             ; 0208C544 0400d0e7
	tst      r0, #4                   ; 0208C548 040010e3
	movne    r0, #1                   ; 0208C54C 0100a013
	popne    {r3, r4, r5, pc}         ; 0208C550 3880bd18
.loc_0208C554:
	bl       Thunk_0207AD6C           ; 0208C554 04baffeb
	ldr      r1, [pc, #0x48]          ; 0208C558 48109fe5
	; ptr 0x02121ADC
	ldr      r0, [pc, #0x48]          ; 0208C55C 48009fe5
	lsl      r2, r4, #1               ; 0208C560 8420a0e1
	ldrsh    r0, [r0, r2]             ; 0208C564 f20090e1
	ldr      r1, [r1]                 ; 0208C568 001091e5
	bl       CacheMpu_02026F58        ; 0208C56C 796afeeb
	cmp      r0, #0                   ; 0208C570 000050e3
	moveq    r0, #0                   ; 0208C574 0000a003
	popeq    {r3, r4, r5, pc}         ; 0208C578 3880bd08
	cmp      r5, #0                   ; 0208C57C 000055e3
	ldrne    r1, [pc, #0x1c]          ; 0208C580 1c109f15
	ldrbne   r0, [r1, r4]             ; 0208C584 0400d117
	ldreq    r1, [pc, #0x14]          ; 0208C588 14109f05
	orrne    r0, r0, #4               ; 0208C58C 04008013
	ldrbeq   r0, [r1, r4]             ; 0208C590 0400d107
	orreq    r0, r0, #2               ; 0208C594 02008003
	strb     r0, [r1, r4]             ; 0208C598 0400c1e7
	mov      r0, #1                   ; 0208C59C 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0208C5A0 3880bde8
	.word    0x02231160          ; 0208C5A4
	.word    0x02183860          ; 0208C5A8
	.word    0x02121ADC          ; 0208C5AC


Sub_0208C5B0::
; Leaf function (calls nothing)
; arm at 0x0208C5B0, 0x20 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 0208C5B0 0010a0e3
	ldr      r0, [pc, #0xc]           ; 0208C5B4 0c009fe5
	orr      r1, r1, #6               ; 0208C5B8 061081e3
	; func pointer
	ldr      ip, [pc, #8]             ; 0208C5BC 08c09fe5
	str      r1, [r0, #4]             ; 0208C5C0 041080e5
	bx       ip                       ; 0208C5C4 1cff2fe1
	.word    0x02231270          ; 0208C5C8
	; func pointer -> Sub_02088CB8
	.word    0x02088CB8          ; 0208C5CC


SoftReset::
; Accesses hardware: 3D render regs (DISP3DCNT/capture/master bright)
; arm at 0x0208C5D0, 0x68 bytes, class: gx3d
; calls: Sub_02001A3C, SoftSub_02002440, SoftSub_020024A4, SoftSub_0200741C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208C5D0 f8402de9
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	ldr      r5, [pc, #0x54]          ; 0208C5D4 54509fe5
	mov      r4, #0x10                ; 0208C5D8 1040a0e3
	mov      r7, r0                   ; 0208C5DC 0070a0e1
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	mov      r0, r5                   ; 0208C5E0 0500a0e1
	mov      r1, r4                   ; 0208C5E4 0410a0e1
	bl       Sub_02001A3C             ; 0208C5E8 13d5fdeb
	mov      r1, r4                   ; 0208C5EC 0410a0e1
	add      r0, r5, #0x1000          ; 0208C5F0 010a85e2
	bl       Sub_02001A3C             ; 0208C5F4 10d5fdeb
	ldr      r6, [pc, #0x34]          ; 0208C5F8 34609fe5
	mov      r5, #0                   ; 0208C5FC 0050a0e3
	mov      r4, #2                   ; 0208C600 0240a0e3
	mov      r0, r6                   ; 0208C604 0600a0e1
	mov      r1, r5                   ; 0208C608 0510a0e1
	mov      r2, r4                   ; 0208C60C 0420a0e1
	bl       SoftSub_02002440         ; 0208C610 8ad7fdeb
	mov      r0, r6                   ; 0208C614 0600a0e1
	mov      r1, r5                   ; 0208C618 0510a0e1
	mov      r2, r4                   ; 0208C61C 0420a0e1
	bl       SoftSub_020024A4         ; 0208C620 9fd7fdeb
	mov      r0, r7                   ; 0208C624 0700a0e1
	bl       SoftSub_0200741C         ; 0208C628 7bebfdeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0208C62C f880bde8
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	.word    0x0400006C          ; 0208C630
	.word    0x02231270          ; 0208C634


ScriptSub_0208C638::
; Thunk/veneer: forwards control to another routine
; arm at 0x0208C638, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0208C638 04009fe5
	ldr      r0, [r0]                 ; 0208C63C 000090e5
	bx       lr                       ; 0208C640 1eff2fe1
	.word    0x02FFFC20          ; 0208C644


SoftResetAllow::
; Leaf function (calls nothing)
; arm at 0x0208C648, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0208C648 0c009fe5
	ldr      r1, [r0, #4]             ; 0208C64C 041090e5
	orr      r1, r1, #2               ; 0208C650 021081e3
	str      r1, [r0, #4]             ; 0208C654 041080e5
	bx       lr                       ; 0208C658 1eff2fe1
	.word    0x02231270          ; 0208C65C


SoftResetForbid::
; Leaf function (calls nothing)
; arm at 0x0208C660, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0208C660 0c009fe5
	ldr      r1, [r0, #4]             ; 0208C664 041090e5
	bic      r1, r1, #2               ; 0208C668 0210c1e3
	str      r1, [r0, #4]             ; 0208C66C 041080e5
	bx       lr                       ; 0208C670 1eff2fe1
	.word    0x02231270          ; 0208C674


Sub_0208C678::
; Leaf function (calls nothing)
; arm at 0x0208C678, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0208C678 0c009fe5
	ldr      r1, [r0, #4]             ; 0208C67C 041090e5
	orr      r1, r1, #4               ; 0208C680 041081e3
	str      r1, [r0, #4]             ; 0208C684 041080e5
	bx       lr                       ; 0208C688 1eff2fe1
	.word    0x02231270          ; 0208C68C


Sub_0208C690::
; Leaf function (calls nothing)
; arm at 0x0208C690, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0208C690 0c009fe5
	ldr      r1, [r0, #4]             ; 0208C694 041090e5
	bic      r1, r1, #4               ; 0208C698 0410c1e3
	str      r1, [r0, #4]             ; 0208C69C 041080e5
	bx       lr                       ; 0208C6A0 1eff2fe1
	.word    0x02231270          ; 0208C6A4


Gx3d_0208C6A8::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Leaf function (calls nothing)
; arm at 0x0208C6A8, 0x14 bytes, class: gx3d
; called from 0 known site(s)
	.arm
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [pc, #8]             ; 0208C6A8 08009fe5
	mov      r1, #1                   ; 0208C6AC 0110a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0]                 ; 0208C6B0 001080e5
	bx       lr                       ; 0208C6B4 1eff2fe1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000540          ; 0208C6B8


Sub_0208C6BC::
; General logic (not yet identified)
; arm at 0x0208C6BC, 0x34 bytes
; calls: Sub_0207AD80, Memcpy_0208C8E4, RandRange
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0208C6BC 08402de9
	bl       Sub_0207AD80             ; 0208C6C0 aeb9ffeb
	bl       Memcpy_0208C8E4          ; 0208C6C4 860000eb
	ldr      r0, [pc, #0x18]          ; 0208C6C8 18009fe5
	bl       RandRange                ; 0208C6CC c8b2ffeb
	ldr      r0, [pc, #0x14]          ; 0208C6D0 14009fe5
	add      r0, r0, #0x3000          ; 0208C6D4 030a80e2
	ldr      r1, [r0, #0xff8]         ; 0208C6D8 f81f90e5
	orr      r1, r1, #1               ; 0208C6DC 011081e3
	str      r1, [r0, #0xff8]         ; 0208C6E0 f81f80e5
	pop      {r3, pc}                 ; 0208C6E4 0880bde8
	.word    0x0000FFFF          ; 0208C6E8
	.word    0x027E0000          ; 0208C6EC


Sub_0208C6F0::
; Leaf function (calls nothing)
; arm at 0x0208C6F0, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0208C6F0 10009fe5
	add      r0, r0, #0x3000          ; 0208C6F4 030a80e2
	ldr      r1, [r0, #0xff8]         ; 0208C6F8 f81f90e5
	orr      r1, r1, #0x2000          ; 0208C6FC 021a81e3
	str      r1, [r0, #0xff8]         ; 0208C700 f81f80e5
	bx       lr                       ; 0208C704 1eff2fe1
	.word    0x027E0000          ; 0208C708


Sub_0208C70C::
; General logic (not yet identified)
; arm at 0x0208C70C, 0x6C bytes
; calls: Power_0200EBBC, Sub_0208BE30, Sub_0207A384, Thunk_0207A3A0, Sub_0207B334, Thunk_0207B350, TaskCreate
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208C70C 10402de9
	mov      r0, #0                   ; 0208C710 0000a0e3
	bl       Power_0200EBBC           ; 0208C714 2809feeb
	bl       Sub_0208BE30             ; 0208C718 c4fdffeb
	bl       Sub_0207A384             ; 0208C71C 18b7ffeb
	mov      r4, #1                   ; 0208C720 0140a0e3
	mov      r0, r4                   ; 0208C724 0400a0e1
	bl       Thunk_0207A3A0           ; 0208C728 1cb7ffeb
	bl       Sub_0207B334             ; 0208C72C 00bbffeb
	mov      r0, r4                   ; 0208C730 0400a0e1
	bl       Thunk_0207B350           ; 0208C734 05bbffeb
	; func pointer
	ldr      r0, [pc, #0x28]          ; 0208C738 28009fe5
	ldr      r1, [pc, #0x28]          ; 0208C73C 28109fe5
	bl       TaskCreate               ; 0208C740 39b2ffeb
	; func pointer
	ldr      r2, [pc, #0x24]          ; 0208C744 24209fe5
	mov      r1, #8                   ; 0208C748 0810a0e3
	str      r2, [r0, #0x10]          ; 0208C74C 102080e5
	strh     r1, [r0, #0x1c]          ; 0208C750 bc11c0e1
	ldr      r0, [pc, #0x18]          ; 0208C754 18009fe5
	ldr      r1, [r0]                 ; 0208C758 001090e5
	orr      r1, r1, #8               ; 0208C75C 081081e3
	str      r1, [r0]                 ; 0208C760 001080e5
	pop      {r4, pc}                 ; 0208C764 1080bde8
	; func pointer -> Sub_0208C778
	.word    0x0208C778          ; 0208C768
	.word    0x00000605          ; 0208C76C
	; func pointer -> Sub_0208C7D4
	.word    0x0208C7D4          ; 0208C770
	.word    0x02231274          ; 0208C774


Sub_0208C778::
; General logic (not yet identified)
; arm at 0x0208C778, 0x5C bytes
; calls: TaskGetCurrent, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0208C778 08402de9
	bl       TaskGetCurrent           ; 0208C77C 6fb2ffeb
	ldrsh    r1, [r0, #0x1c]          ; 0208C780 fc11d0e1
	cmp      r1, #0                   ; 0208C784 000051e3
	subgt    r1, r1, #1               ; 0208C788 011041c2
	strhgt   r1, [r0, #0x1c]          ; 0208C78C bc11c0c1
	popgt    {r3, pc}                 ; 0208C790 0880bdc8
	ldr      r0, [pc, #0x30]          ; 0208C794 30009fe5
	ldrh     r0, [r0]                 ; 0208C798 b000d0e1
	and      r0, r0, #0x8000          ; 0208C79C 020900e2
	asrs     r0, r0, #0xf             ; 0208C7A0 c007b0e1
	beq      .loc_0208C7C0            ; 0208C7A4 0500000a
	ldr      r0, [pc, #0x20]          ; 0208C7A8 20009fe5
	ldr      r0, [r0]                 ; 0208C7AC 000090e5
	tst      r0, #4                   ; 0208C7B0 040010e3
	bne      .loc_0208C7C0            ; 0208C7B4 0100001a
	tst      r0, #0x80                ; 0208C7B8 800010e3
	popeq    {r3, pc}                 ; 0208C7BC 0880bd08
.loc_0208C7C0:
	bl       TaskGetCurrent           ; 0208C7C0 5eb2ffeb
	bl       TaskDelete               ; 0208C7C4 53b2ffeb
	pop      {r3, pc}                 ; 0208C7C8 0880bde8
	.word    0x02FFFFA8          ; 0208C7CC
	.word    0x02231274          ; 0208C7D0


Sub_0208C7D4::
; General logic (not yet identified)
; arm at 0x0208C7D4, 0x70 bytes
; calls: Sub_0208BE48, Sub_0207A384, Thunk_0207A3A0, Sub_0207B334, Thunk_0207B350, Sub_0208C844
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0208C7D4 10402de9
	bl       Sub_0208BE48             ; 0208C7D8 9afdffeb
	bl       Sub_0207A384             ; 0208C7DC e8b6ffeb
	mov      r4, #0                   ; 0208C7E0 0040a0e3
	mov      r0, r4                   ; 0208C7E4 0400a0e1
	bl       Thunk_0207A3A0           ; 0208C7E8 ecb6ffeb
	bl       Sub_0207B334             ; 0208C7EC d0baffeb
	mov      r0, r4                   ; 0208C7F0 0400a0e1
	bl       Thunk_0207B350           ; 0208C7F4 d5baffeb
	ldr      r0, [pc, #0x3c]          ; 0208C7F8 3c009fe5
	ldr      r1, [r0]                 ; 0208C7FC 001090e5
	bic      r2, r1, #8               ; 0208C800 0820c1e3
	str      r2, [r0]                 ; 0208C804 002080e5
	tst      r2, #0x80                ; 0208C808 800012e3
	bne      .loc_0208C834            ; 0208C80C 0800001a
	tst      r2, #8                   ; 0208C810 080012e3
	bne      .loc_0208C834            ; 0208C814 0600001a
	ldr      r1, [pc, #0x20]          ; 0208C818 20109fe5
	ldrh     r1, [r1]                 ; 0208C81C b010d1e1
	and      r1, r1, #0x8000          ; 0208C820 021901e2
	asrs     r1, r1, #0xf             ; 0208C824 c117b0e1
	orrne    r1, r2, #0x100           ; 0208C828 011c8213
	strne    r1, [r0]                 ; 0208C82C 00108015
	popne    {r4, pc}                 ; 0208C830 1080bd18
.loc_0208C834:
	bl       Sub_0208C844             ; 0208C834 020000eb
	pop      {r4, pc}                 ; 0208C838 1080bde8
	.word    0x02231274          ; 0208C83C
	.word    0x02FFFFA8          ; 0208C840


Sub_0208C844::
; General logic (not yet identified)
; arm at 0x0208C844, 0x1C bytes
; calls: Power_0200EBBC, Display_02001974, Gx3d_020799FC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208C844 08402de9
	mov      r0, #1                   ; 0208C848 0100a0e3
	bl       Power_0200EBBC           ; 0208C84C da08feeb
	bl       Display_02001974         ; 0208C850 47d4fdeb
	mov      r0, #3                   ; 0208C854 0300a0e3
	bl       Gx3d_020799FC            ; 0208C858 67b4ffeb
	pop      {r3, pc}                 ; 0208C85C 0880bde8


Display_0208C860::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0208C860, 0x54 bytes, class: display
; calls: DataTablesInit, Memcpy_020A5614, Sub_02106458, Memcpy_020DFE70, Sub_020AACC8, Memcpy_0209B394, BackupInit, NewGameInit ...
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208C860 10402de9
	bl       DataTablesInit           ; 0208C864 d57f00eb
	bl       Memcpy_020A5614          ; 0208C868 696300eb
	bl       Sub_02106458             ; 0208C86C f9e601eb
	bl       Memcpy_020DFE70          ; 0208C870 7e4d01eb
	bl       Sub_020AACC8             ; 0208C874 137900eb
	bl       Memcpy_0209B394          ; 0208C878 c53a00eb
	ldr      r0, [pc, #0x2c]          ; 0208C87C 2c009fe5
	bl       BackupInit               ; 0208C880 253d00eb
	mov      r4, #0                   ; 0208C884 0040a0e3
	mov      r0, r4                   ; 0208C888 0400a0e1
	bl       NewGameInit              ; 0208C88C 288100eb
	bl       Sub_0209CB4C             ; 0208C890 ad4000eb
	mov      r0, r4                   ; 0208C894 0400a0e1
	bl       ModeChange               ; 0208C898 9bdcffeb
	mov      r0, r4                   ; 0208C89C 0400a0e1
	mov      r1, r4                   ; 0208C8A0 0410a0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r2, #0x4000000           ; 0208C8A4 0123a0e3
	bl       ScriptLoad               ; 0208C8A8 d34000eb
	pop      {r4, pc}                 ; 0208C8AC 1080bde8
	.word    0x00001001          ; 0208C8B0


Memcpy_0208C8B4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0208C8B4, 0x30 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	mov      r3, #0                   ; 0208C8B4 0030a0e3
	ldr      r1, [pc, #0x1c]          ; 0208C8B8 1c109fe5
	ldr      r0, [pc, #0x1c]          ; 0208C8BC 1c009fe5
	mov      r2, r3                   ; 0208C8C0 0320a0e1
.loc_0208C8C4:
	str      r2, [r1, r3, lsl #2]     ; 0208C8C4 032181e7
	str      r2, [r0, r3, lsl #2]     ; 0208C8C8 032180e7
	add      r3, r3, #1               ; 0208C8CC 013083e2
	cmp      r3, #2                   ; 0208C8D0 020053e3
	blt      .loc_0208C8C4            ; 0208C8D4 faffffba
	bx       lr                       ; 0208C8D8 1eff2fe1
	.word    0x02231284          ; 0208C8DC
	.word    0x0223127C          ; 0208C8E0


Memcpy_0208C8E4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0208C8E4, 0x3C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208C8E4 70402de9
	ldr      r4, [pc, #0x28]          ; 0208C8E8 28409fe5
	ldr      r5, [pc, #0x28]          ; 0208C8EC 28509fe5
	mov      r6, #0                   ; 0208C8F0 0060a0e3
.loc_0208C8F4:
	ldr      r1, [r5, r6, lsl #2]     ; 0208C8F4 061195e7
	cmp      r1, #0                   ; 0208C8F8 000051e3
	beq      .loc_0208C908            ; 0208C8FC 0100000a
	ldr      r0, [r4, r6, lsl #2]     ; 0208C900 060194e7
	blx      r1                       ; 0208C904 31ff2fe1
.loc_0208C908:
	add      r6, r6, #1               ; 0208C908 016086e2
	cmp      r6, #2                   ; 0208C90C 020056e3
	blt      .loc_0208C8F4            ; 0208C910 f7ffffba
	pop      {r4, r5, r6, pc}         ; 0208C914 7080bde8
	.word    0x0223127C          ; 0208C918
	.word    0x02231284          ; 0208C91C


Sub_0208C920::
; Leaf function (calls nothing)
; arm at 0x0208C920, 0x28 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208C920 08402de9
	ldr      ip, [pc, #0x14]          ; 0208C924 14c09fe5
	mov      lr, #0                   ; 0208C928 00e0a0e3
	ldr      r3, [pc, #0x10]          ; 0208C92C 10309fe5
	str      lr, [ip, r2, lsl #2]     ; 0208C930 02e18ce7
	str      r1, [r3, r2, lsl #2]     ; 0208C934 021183e7
	str      r0, [ip, r2, lsl #2]     ; 0208C938 02018ce7
	pop      {r3, pc}                 ; 0208C93C 0880bde8
	.word    0x02231284          ; 0208C940
	.word    0x0223127C          ; 0208C944


Sub_0208C948::
; General logic (not yet identified)
; arm at 0x0208C948, 0x38 bytes
; calls: Sub_0208C920
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208C948 08402de9
	ldr      r1, [pc, #0x20]          ; 0208C94C 20109fe5
	mov      r2, r0                   ; 0208C950 0020a0e1
	ldr      r0, [r1, r2, lsl #2]     ; 0208C954 020191e7
	cmp      r0, #0                   ; 0208C958 000050e3
	popeq    {r3, pc}                 ; 0208C95C 0880bd08
	; ptr 0x021527E8
	ldr      r1, [pc, #0x10]          ; 0208C960 10109fe5
	; func pointer
	ldr      r0, [pc, #0x10]          ; 0208C964 10009fe5
	add      r1, r1, r2, lsl #2       ; 0208C968 021181e0
	bl       Sub_0208C920             ; 0208C96C ebffffeb
	pop      {r3, pc}                 ; 0208C970 0880bde8
	.word    0x02231284          ; 0208C974
	.word    0x021527E8          ; 0208C978
	; func pointer -> Sub_0208C980
	.word    0x0208C980          ; 0208C97C


Sub_0208C980::
; General logic (not yet identified)
; arm at 0x0208C980, 0x28 bytes
; calls: Sub_02007CAC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0208C980 10402de9
	mov      r4, r0                   ; 0208C984 0040a0e1
	ldr      r0, [r4]                 ; 0208C988 000094e5
	bl       Sub_02007CAC             ; 0208C98C c6ecfdeb
	ldr      r1, [r4]                 ; 0208C990 001094e5
	ldr      r0, [pc, #8]             ; 0208C994 08009fe5
	mov      r2, #0                   ; 0208C998 0020a0e3
	str      r2, [r0, r1, lsl #2]     ; 0208C99C 012180e7
	pop      {r4, pc}                 ; 0208C9A0 1080bde8
	.word    0x02231284          ; 0208C9A4


Display_0208C9A8::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0208C9A8, 0x1C bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r2, [pc, #0x10]          ; 0208C9A8 10209fe5
	; HW: Engine B display regs
	ldr      r1, [r2]                 ; 0208C9AC 001092e5
	bic      r1, r1, #0xe000          ; 0208C9B0 0e1ac1e3
	orr      r0, r1, r0, lsl #13      ; 0208C9B4 800681e1
	; HW: Engine B display regs
	str      r0, [r2]                 ; 0208C9B8 000082e5
	bx       lr                       ; 0208C9BC 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001000          ; 0208C9C0


Display_0208C9C4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0208C9C4, 0x18 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r2, #0x4000000           ; 0208C9C4 0123a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r2]                 ; 0208C9C8 001092e5
	bic      r1, r1, #0xe000          ; 0208C9CC 0e1ac1e3
	orr      r0, r1, r0, lsl #13      ; 0208C9D0 800681e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [r2]                 ; 0208C9D4 000082e5
	bx       lr                       ; 0208C9D8 1eff2fe1


Display_0208C9DC::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0208C9DC, 0x28 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r2, [pc, #0x1c]          ; 0208C9DC 1c209fe5
	cmp      r1, #0                   ; 0208C9E0 000051e3
	; HW: Engine B display regs
	ldrh     r1, [r2]                 ; 0208C9E4 b010d2e1
	bic      r1, r1, #0x3f            ; 0208C9E8 3f10c1e3
	orr      r1, r1, r0               ; 0208C9EC 001081e1
	; HW: Engine B display regs
	ldr      r0, [pc, #8]             ; 0208C9F0 08009fe5
	orrne    r1, r1, #0x20            ; 0208C9F4 20108113
	; HW: Engine B display regs
	strh     r1, [r0]                 ; 0208C9F8 b010c0e1
	bx       lr                       ; 0208C9FC 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001048          ; 0208CA00


Display_0208CA04::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0208CA04, 0x28 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x1c]          ; 0208CA04 1c209fe5
	cmp      r1, #0                   ; 0208CA08 000051e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r2]                 ; 0208CA0C b010d2e1
	bic      r1, r1, #0x3f            ; 0208CA10 3f10c1e3
	orr      r1, r1, r0               ; 0208CA14 001081e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #8]             ; 0208CA18 08009fe5
	orrne    r1, r1, #0x20            ; 0208CA1C 20108113
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0]                 ; 0208CA20 b010c0e1
	bx       lr                       ; 0208CA24 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000048          ; 0208CA28


Display_0208CA2C::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0208CA2C, 0x28 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r2, [pc, #0x1c]          ; 0208CA2C 1c209fe5
	cmp      r1, #0                   ; 0208CA30 000051e3
	; HW: Engine B display regs
	ldrh     r1, [r2]                 ; 0208CA34 b010d2e1
	bic      r1, r1, #0x3f00          ; 0208CA38 3f1cc1e3
	orr      r1, r1, r0, lsl #8       ; 0208CA3C 001481e1
	; HW: Engine B display regs
	ldr      r0, [pc, #8]             ; 0208CA40 08009fe5
	orrne    r1, r1, #0x2000          ; 0208CA44 021a8113
	; HW: Engine B display regs
	strh     r1, [r0]                 ; 0208CA48 b010c0e1
	bx       lr                       ; 0208CA4C 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001048          ; 0208CA50


Display_0208CA54::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0208CA54, 0x28 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x1c]          ; 0208CA54 1c209fe5
	cmp      r1, #0                   ; 0208CA58 000051e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r2]                 ; 0208CA5C b010d2e1
	bic      r1, r1, #0x3f00          ; 0208CA60 3f1cc1e3
	orr      r1, r1, r0, lsl #8       ; 0208CA64 001481e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #8]             ; 0208CA68 08009fe5
	orrne    r1, r1, #0x2000          ; 0208CA6C 021a8113
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0]                 ; 0208CA70 b010c0e1
	bx       lr                       ; 0208CA74 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000048          ; 0208CA78


Display_0208CA7C::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0208CA7C, 0x28 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r2, [pc, #0x1c]          ; 0208CA7C 1c209fe5
	cmp      r1, #0                   ; 0208CA80 000051e3
	; HW: Engine B display regs
	ldrh     r1, [r2]                 ; 0208CA84 b010d2e1
	bic      r1, r1, #0x3f            ; 0208CA88 3f10c1e3
	orr      r1, r1, r0               ; 0208CA8C 001081e1
	; HW: Engine B display regs
	ldr      r0, [pc, #8]             ; 0208CA90 08009fe5
	orrne    r1, r1, #0x20            ; 0208CA94 20108113
	; HW: Engine B display regs
	strh     r1, [r0]                 ; 0208CA98 b010c0e1
	bx       lr                       ; 0208CA9C 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400104A          ; 0208CAA0


Display_0208CAA4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0208CAA4, 0x28 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x1c]          ; 0208CAA4 1c209fe5
	cmp      r1, #0                   ; 0208CAA8 000051e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r2]                 ; 0208CAAC b010d2e1
	bic      r1, r1, #0x3f            ; 0208CAB0 3f10c1e3
	orr      r1, r1, r0               ; 0208CAB4 001081e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #8]             ; 0208CAB8 08009fe5
	orrne    r1, r1, #0x20            ; 0208CABC 20108113
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0]                 ; 0208CAC0 b010c0e1
	bx       lr                       ; 0208CAC4 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400004A          ; 0208CAC8


Display_0208CACC::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0208CACC, 0x34 bytes, class: display
; called from 0 known site(s)
	.arm
	lsl      ip, r0, #8               ; 0208CACC 00c4a0e1
	lsl      r0, r1, #8               ; 0208CAD0 0104a0e1
	and      ip, ip, #0xff00          ; 0208CAD4 ffcc0ce2
	and      r1, r2, #0xff            ; 0208CAD8 ff1002e2
	; HW: Engine B display regs
	ldr      r2, [pc, #0x18]          ; 0208CADC 18209fe5
	orr      ip, ip, r1               ; 0208CAE0 01c08ce1
	and      r1, r0, #0xff00          ; 0208CAE4 ff1c00e2
	and      r0, r3, #0xff            ; 0208CAE8 ff0003e2
	; HW: Engine B display regs
	strh     ip, [r2]                 ; 0208CAEC b0c0c2e1
	orr      r0, r1, r0               ; 0208CAF0 000081e1
	; HW: Engine B display regs
	strh     r0, [r2, #4]             ; 0208CAF4 b400c2e1
	bx       lr                       ; 0208CAF8 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001040          ; 0208CAFC


Display_0208CB00::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0208CB00, 0x34 bytes, class: display
; called from 0 known site(s)
	.arm
	lsl      ip, r0, #8               ; 0208CB00 00c4a0e1
	lsl      r0, r1, #8               ; 0208CB04 0104a0e1
	and      ip, ip, #0xff00          ; 0208CB08 ffcc0ce2
	and      r1, r2, #0xff            ; 0208CB0C ff1002e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x18]          ; 0208CB10 18209fe5
	orr      ip, ip, r1               ; 0208CB14 01c08ce1
	and      r1, r0, #0xff00          ; 0208CB18 ff1c00e2
	and      r0, r3, #0xff            ; 0208CB1C ff0003e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     ip, [r2]                 ; 0208CB20 b0c0c2e1
	orr      r0, r1, r0               ; 0208CB24 000081e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r2, #4]             ; 0208CB28 b400c2e1
	bx       lr                       ; 0208CB2C 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000040          ; 0208CB30


Display_0208CB34::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0208CB34, 0x34 bytes, class: display
; called from 0 known site(s)
	.arm
	lsl      ip, r0, #8               ; 0208CB34 00c4a0e1
	lsl      r0, r1, #8               ; 0208CB38 0104a0e1
	and      ip, ip, #0xff00          ; 0208CB3C ffcc0ce2
	and      r1, r2, #0xff            ; 0208CB40 ff1002e2
	; HW: Engine B display regs
	ldr      r2, [pc, #0x18]          ; 0208CB44 18209fe5
	orr      ip, ip, r1               ; 0208CB48 01c08ce1
	and      r1, r0, #0xff00          ; 0208CB4C ff1c00e2
	and      r0, r3, #0xff            ; 0208CB50 ff0003e2
	; HW: Engine B display regs
	strh     ip, [r2]                 ; 0208CB54 b0c0c2e1
	orr      r0, r1, r0               ; 0208CB58 000081e1
	; HW: Engine B display regs
	strh     r0, [r2, #4]             ; 0208CB5C b400c2e1
	bx       lr                       ; 0208CB60 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001042          ; 0208CB64


Display_0208CB68::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0208CB68, 0x34 bytes, class: display
; called from 0 known site(s)
	.arm
	lsl      ip, r0, #8               ; 0208CB68 00c4a0e1
	lsl      r0, r1, #8               ; 0208CB6C 0104a0e1
	and      ip, ip, #0xff00          ; 0208CB70 ffcc0ce2
	and      r1, r2, #0xff            ; 0208CB74 ff1002e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x18]          ; 0208CB78 18209fe5
	orr      ip, ip, r1               ; 0208CB7C 01c08ce1
	and      r1, r0, #0xff00          ; 0208CB80 ff1c00e2
	and      r0, r3, #0xff            ; 0208CB84 ff0003e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     ip, [r2]                 ; 0208CB88 b0c0c2e1
	orr      r0, r1, r0               ; 0208CB8C 000081e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r2, #4]             ; 0208CB90 b400c2e1
	bx       lr                       ; 0208CB94 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000042          ; 0208CB98


Sub_0208CB9C::
; General logic (not yet identified)
; arm at 0x0208CB9C, 0x8C bytes
; calls: TaskCreate
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208CB9C f8402de9
	mov      r4, r0                   ; 0208CBA0 0040a0e1
	mov      r7, r1                   ; 0208CBA4 0170a0e1
	; func pointer
	ldr      r0, [pc, #0x6c]          ; 0208CBA8 6c009fe5
	ldr      r1, [pc, #0x6c]          ; 0208CBAC 6c109fe5
	mov      r6, r2                   ; 0208CBB0 0260a0e1
	mov      r5, r3                   ; 0208CBB4 0350a0e1
	bl       TaskCreate               ; 0208CBB8 1bb1ffeb
	mov      r3, #0                   ; 0208CBBC 0030a0e3
	ldr      r1, [pc, #0x5c]          ; 0208CBC0 5c109fe5
	str      r3, [r0, #0x20]          ; 0208CBC4 203080e5
	str      r1, [r0, #0x1c]          ; 0208CBC8 1c1080e5
	str      r7, [r0, #0x28]          ; 0208CBCC 287080e5
	str      r6, [r0, #0x2c]          ; 0208CBD0 2c6080e5
	str      r5, [r0, #0x30]          ; 0208CBD4 305080e5
	str      r4, [r0, #0x3c]          ; 0208CBD8 3c4080e5
	mov      r2, #0x10                ; 0208CBDC 1020a0e3
	strh     r2, [r0, #0x50]          ; 0208CBE0 b025c0e1
	mov      r1, #0x1f                ; 0208CBE4 1f10a0e3
	str      r1, [r0, #0x48]          ; 0208CBE8 481080e5
	cmp      r4, #0                   ; 0208CBEC 000054e3
	ldreq    r1, [sp, #0x18]          ; 0208CBF0 18109d05
	str      r3, [r0, #0x4c]          ; 0208CBF4 4c3080e5
	streq    r1, [r0, #0x24]          ; 0208CBF8 24108005
	streq    r2, [r0, #0x34]          ; 0208CBFC 34208005
	ldrne    r2, [sp, #0x18]          ; 0208CC00 18209d15
	movne    r1, #0x11                ; 0208CC04 1110a013
	orrne    r2, r2, #1               ; 0208CC08 01208213
	strne    r2, [r0, #0x24]          ; 0208CC0C 24208015
	strne    r1, [r0, #0x34]          ; 0208CC10 34108015
	ldr      r0, [r0, #0x14]          ; 0208CC14 140090e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0208CC18 f880bde8
	; func pointer -> Sub_0208CC28
	.word    0x0208CC28          ; 0208CC1C
	.word    0x00000602          ; 0208CC20
	.word    0x43495248          ; 0208CC24


Sub_0208CC28::
; General logic (not yet identified)
; arm at 0x0208CC28, 0xE8 bytes
; calls: TaskGetCurrent, Sub_0208D0C8, Sub_0208D6AC, Sub_0208CD94, CacheMpu_02079258, Sub_0208D648, Sub_0208D678, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0208CC28 10402de9
	bl       TaskGetCurrent           ; 0208CC2C 43b1ffeb
	mov      r4, r0                   ; 0208CC30 0040a0e1
	ldr      r2, [r4, #0x20]          ; 0208CC34 202094e5
	cmp      r2, #0                   ; 0208CC38 000052e3
	bgt      .loc_0208CC48            ; 0208CC3C 010000ca
	beq      .loc_0208CC7C            ; 0208CC40 0d00000a
	pop      {r4, pc}                 ; 0208CC44 1080bde8
.loc_0208CC48:
	ldr      r1, [pc, #0xb0]          ; 0208CC48 b0109fe5
	cmp      r2, r1                   ; 0208CC4C 010052e1
	popgt    {r4, pc}                 ; 0208CC50 1080bdc8
	sub      r0, r1, #2               ; 0208CC54 020041e2
	cmp      r2, r0                   ; 0208CC58 000052e1
	poplt    {r4, pc}                 ; 0208CC5C 1080bdb8
	popeq    {r4, pc}                 ; 0208CC60 1080bd08
	sub      r0, r1, #1               ; 0208CC64 010041e2
	cmp      r2, r0                   ; 0208CC68 000052e1
	beq      .loc_0208CCB8            ; 0208CC6C 1100000a
	cmp      r2, r1                   ; 0208CC70 010052e1
	beq      .loc_0208CCE4            ; 0208CC74 1a00000a
	pop      {r4, pc}                 ; 0208CC78 1080bde8
.loc_0208CC7C:
	ldr      r0, [r4, #0x34]          ; 0208CC7C 340094e5
	mov      r1, #1                   ; 0208CC80 0110a0e3
	bl       Sub_0208D0C8             ; 0208CC84 0f0100eb
	str      r0, [r4, #0x38]          ; 0208CC88 380084e5
	bl       Sub_0208D6AC             ; 0208CC8C 860200eb
	ldr      r1, [r4, #0x28]          ; 0208CC90 281094e5
	ldr      r2, [r4, #0x2c]          ; 0208CC94 2c2094e5
	ldr      r3, [r4, #0x30]          ; 0208CC98 303094e5
	bl       Sub_0208CD94             ; 0208CC9C 3c0000eb
	; func pointer
	ldr      r0, [pc, #0x5c]          ; 0208CCA0 5c009fe5
	mov      r1, r4                   ; 0208CCA4 0410a0e1
	bl       CacheMpu_02079258        ; 0208CCA8 6ab1ffeb
	ldr      r0, [pc, #0x54]          ; 0208CCAC 54009fe5
	str      r0, [r4, #0x20]          ; 0208CCB0 200084e5
	pop      {r4, pc}                 ; 0208CCB4 1080bde8
.loc_0208CCB8:
	ldr      r2, [r4, #0x3c]          ; 0208CCB8 3c2094e5
	; ptr 0x02152820
	ldr      r1, [pc, #0x48]          ; 0208CCBC 48109fe5
	mov      r0, #0                   ; 0208CCC0 0000a0e3
	ldr      r1, [r1, r2, lsl #2]     ; 0208CCC4 021191e7
	blx      r1                       ; 0208CCC8 31ff2fe1
	ldr      r0, [r4, #0x38]          ; 0208CCCC 380094e5
	bl       Sub_0208D648             ; 0208CCD0 5c0200eb
	ldr      r0, [r4, #0x20]          ; 0208CCD4 200094e5
	add      r0, r0, #1               ; 0208CCD8 010080e2
	str      r0, [r4, #0x20]          ; 0208CCDC 200084e5
	pop      {r4, pc}                 ; 0208CCE0 1080bde8
.loc_0208CCE4:
	ldr      r0, [r4, #0x38]          ; 0208CCE4 380094e5
	bl       Sub_0208D678             ; 0208CCE8 620200eb
	cmp      r0, #0                   ; 0208CCEC 000050e3
	popne    {r4, pc}                 ; 0208CCF0 1080bd18
	mov      r0, r4                   ; 0208CCF4 0400a0e1
	bl       TaskDelete               ; 0208CCF8 06b1ffeb
	pop      {r4, pc}                 ; 0208CCFC 1080bde8
	.word    0x00002711          ; 0208CD00
	; func pointer -> Sub_0208CD10
	.word    0x0208CD10          ; 0208CD04
	.word    0x0000270F          ; 0208CD08
	.word    0x02152820          ; 0208CD0C


Sub_0208CD10::
; Leaf function (calls nothing)
; arm at 0x0208CD10, 0x84 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208CD10 38402de9
	mov      r5, r0                   ; 0208CD14 0050a0e1
	ldr      r1, [r5, #0x3c]          ; 0208CD18 3c1095e5
	; ptr 0x02152820
	ldr      r0, [pc, #0x60]          ; 0208CD1C 60009fe5
	mov      r4, #1                   ; 0208CD20 0140a0e3
	ldr      r1, [r0, r1, lsl #2]     ; 0208CD24 011190e7
	mov      r0, r4                   ; 0208CD28 0400a0e1
	blx      r1                       ; 0208CD2C 31ff2fe1
	ldr      r2, [r5, #0x3c]          ; 0208CD30 3c2095e5
	; ptr 0x02152818
	ldr      r1, [pc, #0x4c]          ; 0208CD34 4c109fe5
	ldr      r0, [r5, #0x48]          ; 0208CD38 480095e5
	ldr      r2, [r1, r2, lsl #2]     ; 0208CD3C 022191e7
	mov      r1, r4                   ; 0208CD40 0410a0e1
	blx      r2                       ; 0208CD44 32ff2fe1
	ldr      r2, [r5, #0x3c]          ; 0208CD48 3c2095e5
	; ptr 0x02152808
	ldr      r1, [pc, #0x38]          ; 0208CD4C 38109fe5
	ldr      r0, [r5, #0x4c]          ; 0208CD50 4c0095e5
	ldr      r2, [r1, r2, lsl #2]     ; 0208CD54 022191e7
	mov      r1, r4                   ; 0208CD58 0410a0e1
	blx      r2                       ; 0208CD5C 32ff2fe1
	ldr      r5, [r5, #0x3c]          ; 0208CD60 3c5095e5
	mov      r0, #0                   ; 0208CD64 0000a0e3
	mov      r1, r0                   ; 0208CD68 0010a0e1
	mov      r2, r0                   ; 0208CD6C 0020a0e1
	mov      r3, #0xc0                ; 0208CD70 c030a0e3
	; ptr 0x02152800
	ldr      r4, [pc, #0x14]          ; 0208CD74 14409fe5
	ldr      r4, [r4, r5, lsl #2]     ; 0208CD78 054194e7
	blx      r4                       ; 0208CD7C 34ff2fe1
	pop      {r3, r4, r5, pc}         ; 0208CD80 3880bde8
	.word    0x02152820          ; 0208CD84
	.word    0x02152818          ; 0208CD88
	.word    0x02152808          ; 0208CD8C
	.word    0x02152800          ; 0208CD90


Sub_0208CD94::
; Contains a loop
; arm at 0x0208CD94, 0xB4 bytes
; calls: MiCpuFill8, Sub_0208CE48
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208CD94 f84f2de9
	mov      r5, #0                   ; 0208CD98 0050a0e3
	mov      sb, r1                   ; 0208CD9C 0190a0e1
	mov      r8, r2                   ; 0208CDA0 0280a0e1
	mov      r1, r5                   ; 0208CDA4 0510a0e1
	mov      r2, #0x180               ; 0208CDA8 062da0e3
	mov      sl, r0                   ; 0208CDAC 00a0a0e1
	mov      r7, r3                   ; 0208CDB0 0370a0e1
	bl       MiCpuFill8               ; 0208CDB4 73ecfdeb
	cmp      sb, #0                   ; 0208CDB8 000059e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208CDBC f88fbd08
	mov      r4, sb                   ; 0208CDC0 0940a0e1
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208CDC4 f88fbdb8
.loc_0208CDC8:
	sub      fp, r8, sb               ; 0208CDC8 09b048e0
	mov      r0, sl                   ; 0208CDCC 0a00a0e1
	mov      r1, fp                   ; 0208CDD0 0b10a0e1
	add      r2, r8, sb               ; 0208CDD4 092088e0
	sub      r3, r7, r5               ; 0208CDD8 053047e0
	bl       Sub_0208CE48             ; 0208CDDC 190000eb
	sub      r6, r8, r5               ; 0208CDE0 056048e0
	mov      r0, sl                   ; 0208CDE4 0a00a0e1
	mov      r1, r6                   ; 0208CDE8 0610a0e1
	add      r2, r8, r5               ; 0208CDEC 052088e0
	sub      r3, r7, sb               ; 0208CDF0 093047e0
	bl       Sub_0208CE48             ; 0208CDF4 130000eb
	mov      r1, fp                   ; 0208CDF8 0b10a0e1
	mov      r0, sl                   ; 0208CDFC 0a00a0e1
	add      r2, r8, sb               ; 0208CE00 092088e0
	add      r3, r7, r5               ; 0208CE04 053087e0
	bl       Sub_0208CE48             ; 0208CE08 0e0000eb
	mov      r1, r6                   ; 0208CE0C 0610a0e1
	mov      r0, sl                   ; 0208CE10 0a00a0e1
	add      r2, r8, r5               ; 0208CE14 052088e0
	add      r3, r7, sb               ; 0208CE18 093087e0
	bl       Sub_0208CE48             ; 0208CE1C 090000eb
	lsl      r0, r5, #1               ; 0208CE20 8500a0e1
	add      r0, r0, #1               ; 0208CE24 010080e2
	subs     r4, r4, r0               ; 0208CE28 004054e0
	submi    r0, sb, #1               ; 0208CE2C 01004942
	add      r5, r5, #1               ; 0208CE30 015085e2
	submi    sb, sb, #1               ; 0208CE34 01904942
	addmi    r4, r4, r0, lsl #1       ; 0208CE38 80408440
	cmp      sb, r5                   ; 0208CE3C 050059e1
	bge      .loc_0208CDC8            ; 0208CE40 e0ffffaa
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208CE44 f88fbde8


Sub_0208CE48::
; Leaf function (calls nothing)
; arm at 0x0208CE48, 0x54 bytes
; called from 1 known site(s)
	.arm
	cmp      r3, #0                   ; 0208CE48 000053e3
	bxlt     lr                       ; 0208CE4C 1eff2fb1
	cmp      r3, #0xbf                ; 0208CE50 bf0053e3
	bxgt     lr                       ; 0208CE54 1eff2fc1
	cmp      r3, #0                   ; 0208CE58 000053e3
	moveq    r3, #0xbf                ; 0208CE5C bf30a003
	subne    r3, r3, #1               ; 0208CE60 01304312
	cmp      r1, #0xff                ; 0208CE64 ff0051e3
	movgt    r1, #0xff                ; 0208CE68 ff10a0c3
	bgt      .loc_0208CE78            ; 0208CE6C 010000ca
	cmp      r1, #0                   ; 0208CE70 000051e3
	movlt    r1, #0                   ; 0208CE74 0010a0b3
.loc_0208CE78:
	cmp      r2, #0xff                ; 0208CE78 ff0052e3
	movgt    r2, #0xff                ; 0208CE7C ff20a0c3
	bgt      .loc_0208CE8C            ; 0208CE80 010000ca
	cmp      r2, #0                   ; 0208CE84 000052e3
	movlt    r2, #0                   ; 0208CE88 0020a0b3
.loc_0208CE8C:
	orr      r2, r2, r1, lsl #8       ; 0208CE8C 012482e1
	lsl      r1, r3, #1               ; 0208CE90 8310a0e1
	strh     r2, [r0, r1]             ; 0208CE94 b12080e1
	bx       lr                       ; 0208CE98 1eff2fe1


Sub_0208CE9C::
; General logic (not yet identified)
; arm at 0x0208CE9C, 0x3C bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208CE9C 08402de9
	bl       TaskFindById             ; 0208CEA0 adb0ffeb
	cmp      r0, #0                   ; 0208CEA4 000050e3
	popeq    {r3, pc}                 ; 0208CEA8 0880bd08
	ldr      r2, [r0, #0x1c]          ; 0208CEAC 1c2090e5
	ldr      r1, [pc, #0x18]          ; 0208CEB0 18109fe5
	cmp      r2, r1                   ; 0208CEB4 010052e1
	ldreq    r2, [r0, #0x20]          ; 0208CEB8 20209005
	ldreq    r1, [pc, #0x10]          ; 0208CEBC 10109f05
	cmpeq    r2, r1                   ; 0208CEC0 01005201
	addeq    r1, r1, #1               ; 0208CEC4 01108102
	streq    r1, [r0, #0x20]          ; 0208CEC8 20108005
	pop      {r3, pc}                 ; 0208CECC 0880bde8
	.word    0x43495248          ; 0208CED0
	.word    0x0000270F          ; 0208CED4


Sub_0208CED8::
; Contains a loop
; arm at 0x0208CED8, 0x118 bytes
; calls: TaskFindById, Sub_0208D6EC, Sub_0208CD94, RandRange, Sub_0208D72C, CacheMpu_02079258
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208CED8 f84f2de9
	mov      r6, r1                   ; 0208CEDC 0160a0e1
	mov      r5, r2                   ; 0208CEE0 0250a0e1
	mov      r4, r3                   ; 0208CEE4 0340a0e1
	bl       TaskFindById             ; 0208CEE8 9bb0ffeb
	movs     r7, r0                   ; 0208CEEC 0070b0e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208CEF0 f88fbd08
	ldr      r1, [r7, #0x1c]          ; 0208CEF4 1c1097e5
	ldr      r0, [pc, #0xe8]          ; 0208CEF8 e8009fe5
	cmp      r1, r0                   ; 0208CEFC 000051e1
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208CF00 f88fbd18
	str      r6, [r7, #0x28]          ; 0208CF04 286087e5
	str      r5, [r7, #0x2c]          ; 0208CF08 2c5087e5
	str      r4, [r7, #0x30]          ; 0208CF0C 304087e5
	ldr      r0, [r7, #0x38]          ; 0208CF10 380097e5
	bl       Sub_0208D6EC             ; 0208CF14 f40100eb
	mov      r1, r6                   ; 0208CF18 0610a0e1
	mov      r2, r5                   ; 0208CF1C 0520a0e1
	mov      r3, r4                   ; 0208CF20 0430a0e1
	mov      r8, r0                   ; 0208CF24 0080a0e1
	bl       Sub_0208CD94             ; 0208CF28 99ffffeb
	ldr      r0, [r7, #0x24]          ; 0208CF2C 240097e5
	tst      r0, #2                   ; 0208CF30 020010e3
	beq      .loc_0208CFB4            ; 0208CF34 1e00000a
	mov      sb, #0                   ; 0208CF38 0090a0e3
	mov      r5, #0xff                ; 0208CF3C ff50a0e3
	mov      r4, sb                   ; 0208CF40 0940a0e1
	mov      fp, r5                   ; 0208CF44 05b0a0e1
.loc_0208CF48:
	lsl      r0, sb, #1               ; 0208CF48 8900a0e1
	ldrh     r6, [r8, r0]             ; 0208CF4C b06098e1
	cmp      r6, #0                   ; 0208CF50 000056e3
	beq      .loc_0208CFA8            ; 0208CF54 1300000a
	ldrh     r0, [r7, #0x50]          ; 0208CF58 b005d7e1
	and      sl, r6, #0xff            ; 0208CF5C ffa006e2
	bl       RandRange                ; 0208CF60 a3b0ffeb
	rsb      r6, r0, r6, asr #8       ; 0208CF64 466460e0
	ldrh     r0, [r7, #0x50]          ; 0208CF68 b005d7e1
	bl       RandRange                ; 0208CF6C a0b0ffeb
	cmp      r6, #0xff                ; 0208CF70 ff0056e3
	add      sl, sl, r0               ; 0208CF74 00a08ae0
	movgt    r6, r5                   ; 0208CF78 0560a0c1
	bgt      .loc_0208CF88            ; 0208CF7C 010000ca
	cmp      r6, #0                   ; 0208CF80 000056e3
	movlt    r6, r4                   ; 0208CF84 0460a0b1
.loc_0208CF88:
	cmp      sl, #0xff                ; 0208CF88 ff005ae3
	movgt    sl, fp                   ; 0208CF8C 0ba0a0c1
	bgt      .loc_0208CF9C            ; 0208CF90 010000ca
	cmp      sl, #0                   ; 0208CF94 00005ae3
	movlt    sl, #0                   ; 0208CF98 00a0a0b3
.loc_0208CF9C:
	orr      r1, sl, r6, lsl #8       ; 0208CF9C 06148ae1
	lsl      r0, sb, #1               ; 0208CFA0 8900a0e1
	strh     r1, [r8, r0]             ; 0208CFA4 b01088e1
.loc_0208CFA8:
	add      sb, sb, #1               ; 0208CFA8 019089e2
	cmp      sb, #0x100               ; 0208CFAC 010c59e3
	blt      .loc_0208CF48            ; 0208CFB0 e4ffffba
.loc_0208CFB4:
	ldr      r0, [r7, #0x38]          ; 0208CFB4 380097e5
	bl       Sub_0208D72C             ; 0208CFB8 db0100eb
	add      r2, r8, #0x100           ; 0208CFBC 012c88e2
	ldrh     r3, [r2, #0x7e]          ; 0208CFC0 be37d2e1
	; func pointer
	ldr      r0, [pc, #0x20]          ; 0208CFC4 20009fe5
	mov      r1, r7                   ; 0208CFC8 0710a0e1
	asr      r3, r3, #8               ; 0208CFCC 4334a0e1
	str      r3, [r7, #0x40]          ; 0208CFD0 403087e5
	ldrh     r2, [r2, #0x7e]          ; 0208CFD4 be27d2e1
	and      r2, r2, #0xff            ; 0208CFD8 ff2002e2
	str      r2, [r7, #0x44]          ; 0208CFDC 442087e5
	bl       CacheMpu_02079258        ; 0208CFE0 9cb0ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208CFE4 f88fbde8
	.word    0x43495248          ; 0208CFE8
	; func pointer -> Sub_0208CFF0
	.word    0x0208CFF0          ; 0208CFEC


Sub_0208CFF0::
; Leaf function (calls nothing)
; arm at 0x0208CFF0, 0x30 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0208CFF0 08402de9
	mov      r2, r0                   ; 0208CFF4 0020a0e1
	ldr      r3, [r2, #0x3c]          ; 0208CFF8 3c3092e5
	; ptr 0x02152800
	ldr      r1, [pc, #0x18]          ; 0208CFFC 18109fe5
	ldr      r0, [r2, #0x40]          ; 0208D000 400092e5
	ldr      r2, [r2, #0x44]          ; 0208D004 442092e5
	ldr      ip, [r1, r3, lsl #2]     ; 0208D008 03c191e7
	mov      r1, #0                   ; 0208D00C 0010a0e3
	mov      r3, #0xc0                ; 0208D010 c030a0e3
	blx      ip                       ; 0208D014 3cff2fe1
	pop      {r3, pc}                 ; 0208D018 0880bde8
	.word    0x02152800          ; 0208D01C


Sub_0208D020::
; General logic (not yet identified)
; arm at 0x0208D020, 0x2C bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0208D020 10402de9
	mov      r4, r1                   ; 0208D024 0140a0e1
	bl       TaskFindById             ; 0208D028 4bb0ffeb
	cmp      r0, #0                   ; 0208D02C 000050e3
	popeq    {r4, pc}                 ; 0208D030 1080bd08
	ldr      r2, [r0, #0x1c]          ; 0208D034 1c2090e5
	ldr      r1, [pc, #8]             ; 0208D038 08109fe5
	cmp      r2, r1                   ; 0208D03C 010052e1
	strheq   r4, [r0, #0x50]          ; 0208D040 b045c001
	pop      {r4, pc}                 ; 0208D044 1080bde8
	.word    0x43495248          ; 0208D048


Sub_0208D04C::
; General logic (not yet identified)
; arm at 0x0208D04C, 0x34 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D04C 38402de9
	mov      r5, r1                   ; 0208D050 0150a0e1
	mov      r4, r2                   ; 0208D054 0240a0e1
	bl       TaskFindById             ; 0208D058 3fb0ffeb
	cmp      r0, #0                   ; 0208D05C 000050e3
	popeq    {r3, r4, r5, pc}         ; 0208D060 3880bd08
	ldr      r2, [r0, #0x1c]          ; 0208D064 1c2090e5
	ldr      r1, [pc, #0xc]           ; 0208D068 0c109fe5
	cmp      r2, r1                   ; 0208D06C 010052e1
	streq    r5, [r0, #0x48]          ; 0208D070 48508005
	streq    r4, [r0, #0x4c]          ; 0208D074 4c408005
	pop      {r3, r4, r5, pc}         ; 0208D078 3880bde8
	.word    0x43495248          ; 0208D07C


Sub_0208D080::
; General logic (not yet identified)
; arm at 0x0208D080, 0x48 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D080 08402de9
	bl       TaskFindById             ; 0208D084 34b0ffeb
	cmp      r0, #0                   ; 0208D088 000050e3
	beq      .loc_0208D0A0            ; 0208D08C 0300000a
	ldr      r2, [r0, #0x1c]          ; 0208D090 1c2090e5
	ldr      r1, [pc, #0x24]          ; 0208D094 24109fe5
	cmp      r2, r1                   ; 0208D098 010052e1
	beq      .loc_0208D0A8            ; 0208D09C 0100000a
.loc_0208D0A0:
	mov      r0, #1                   ; 0208D0A0 0100a0e3
	pop      {r3, pc}                 ; 0208D0A4 0880bde8
.loc_0208D0A8:
	ldr      r1, [r0, #0x20]          ; 0208D0A8 201090e5
	ldr      r0, [pc, #0x10]          ; 0208D0AC 10009fe5
	cmp      r1, r0                   ; 0208D0B0 000051e1
	moveq    r0, #1                   ; 0208D0B4 0100a003
	movne    r0, #0                   ; 0208D0B8 0000a013
	pop      {r3, pc}                 ; 0208D0BC 0880bde8
	.word    0x43495248          ; 0208D0C0
	.word    0x0000270F          ; 0208D0C4


Sub_0208D0C8::
; General logic (not yet identified)
; arm at 0x0208D0C8, 0x30 bytes
; calls: Sub_0208D0F8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D0C8 08402de9
	sub      sp, sp, #8               ; 0208D0CC 08d04de2
	mov      r2, #1                   ; 0208D0D0 0120a0e3
	mov      r3, r0                   ; 0208D0D4 0030a0e1
	str      r2, [sp]                 ; 0208D0D8 00208de5
	mov      r0, #0                   ; 0208D0DC 0000a0e3
	str      r1, [sp, #4]             ; 0208D0E0 04108de5
	mov      r1, r0                   ; 0208D0E4 0010a0e1
	mov      r2, r0                   ; 0208D0E8 0020a0e1
	bl       Sub_0208D0F8             ; 0208D0EC 010000eb
	add      sp, sp, #8               ; 0208D0F0 08d08de2
	pop      {r3, pc}                 ; 0208D0F4 0880bde8


Sub_0208D0F8::
; General logic (not yet identified)
; arm at 0x0208D0F8, 0x1A8 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, Sub_0207FB88, MiCpuFill8, Sub_0208D4B0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208D0F8 f0412de9
	mov      r8, r0                   ; 0208D0FC 0080a0e1
	mov      r7, r1                   ; 0208D100 0170a0e1
	; func pointer
	ldr      r0, [pc, #0x17c]         ; 0208D104 7c019fe5
	ldr      r1, [pc, #0x17c]         ; 0208D108 7c119fe5
	mov      r6, r2                   ; 0208D10C 0260a0e1
	mov      r5, r3                   ; 0208D110 0350a0e1
	bl       TaskCreate               ; 0208D114 c4afffeb
	ldr      r3, [pc, #0x170]         ; 0208D118 70319fe5
	mov      r4, r0                   ; 0208D11C 0040a0e1
	lsl      r2, r8, #0x10            ; 0208D120 0828a0e1
	asr      r0, r2, #0x10            ; 0208D124 4208a0e1
	mov      r1, #0                   ; 0208D128 0010a0e3
	str      r3, [r4, #0x1c]          ; 0208D12C 1c3084e5
	str      r1, [r4, #0x20]          ; 0208D130 201084e5
	str      r1, [r4, #0x3c]          ; 0208D134 3c1084e5
	sub      r3, r1, #1               ; 0208D138 013041e2
	str      r3, [r4, #0x40]          ; 0208D13C 403084e5
	str      r3, [r4, #0x44]          ; 0208D140 443084e5
	ldr      r3, [sp, #0x18]          ; 0208D144 18309de5
	ldr      r2, [sp, #0x1c]          ; 0208D148 1c209de5
	str      r3, [r4, #0x38]          ; 0208D14C 383084e5
	str      r2, [r4, #0x50]          ; 0208D150 502084e5
	str      r0, [r4, #0x24]          ; 0208D154 240084e5
	lsl      r0, r7, #0xc             ; 0208D158 0706a0e1
	str      r0, [r4, #0x30]          ; 0208D15C 300084e5
	str      r6, [r4, #0x28]          ; 0208D160 286084e5
	; ptr 0x02152828
	ldr      r0, [pc, #0x128]         ; 0208D164 28019fe5
	str      r1, [r4, #0x2c]          ; 0208D168 2c1084e5
	ldr      r2, [r0, r5, lsl #2]     ; 0208D16C 052190e7
	ldr      r0, [pc, #0x120]         ; 0208D170 20019fe5
	str      r2, [r4, #0x34]          ; 0208D174 342084e5
	str      r1, [r4, #0x54]          ; 0208D178 541084e5
	ldr      r0, [r0]                 ; 0208D17C 000090e5
	mov      r1, #0x400               ; 0208D180 011ba0e3
	mov      r2, #4                   ; 0208D184 0420a0e3
	bl       HeapAlloc                ; 0208D188 4f6dfeeb
	movs     r6, r0                   ; 0208D18C 0060b0e1
	beq      .loc_0208D198            ; 0208D190 0000000a
	bl       AllocCountInc            ; 0208D194 dfb3ffeb
.loc_0208D198:
	ldr      r0, [pc, #0xf8]          ; 0208D198 f8009fe5
	str      r6, [r4, #0x58]          ; 0208D19C 586084e5
	ldr      r0, [r0]                 ; 0208D1A0 000090e5
	mov      r1, #0x400               ; 0208D1A4 011ba0e3
	mov      r2, #4                   ; 0208D1A8 0420a0e3
	bl       HeapAlloc                ; 0208D1AC 466dfeeb
	movs     r6, r0                   ; 0208D1B0 0060b0e1
	beq      .loc_0208D1BC            ; 0208D1B4 0000000a
	bl       AllocCountInc            ; 0208D1B8 d6b3ffeb
.loc_0208D1BC:
	; func pointer
	ldr      r0, [pc, #0xd8]          ; 0208D1BC d8009fe5
	str      r6, [r4, #0x5c]          ; 0208D1C0 5c6084e5
	str      r0, [r4, #0x10]          ; 0208D1C4 100084e5
	cmp      r5, #0x10                ; 0208D1C8 100055e3
	bhs      .loc_0208D238            ; 0208D1CC 1900002a
	lsr      r0, r5, #2               ; 0208D1D0 2501a0e1
	tst      r0, #1                   ; 0208D1D4 010010e3
	ldrne    r0, [r4, #0x3c]          ; 0208D1D8 3c009415
	orrne    r0, r0, #4               ; 0208D1DC 04008013
	strne    r0, [r4, #0x3c]          ; 0208D1E0 3c008415
	cmp      r5, #8                   ; 0208D1E4 080055e3
	bhs      .loc_0208D210            ; 0208D1E8 0800002a
	ldr      r0, [r4, #0x3c]          ; 0208D1EC 3c0094e5
	and      r1, r5, #3               ; 0208D1F0 031005e2
	orr      r0, r0, #1               ; 0208D1F4 010080e3
	str      r0, [r4, #0x3c]          ; 0208D1F8 3c0084e5
	add      r2, r4, #0x48            ; 0208D1FC 482084e2
	add      r3, r4, #0x4c            ; 0208D200 4c3084e2
	mov      r0, #0                   ; 0208D204 0000a0e3
	str      r1, [r4, #0x40]          ; 0208D208 401084e5
	b        .loc_0208D234            ; 0208D20C 080000ea
.loc_0208D210:
	ldr      r1, [r4, #0x3c]          ; 0208D210 3c1094e5
	sub      r0, r5, #8               ; 0208D214 080045e2
	orr      r1, r1, #2               ; 0208D218 021081e3
	str      r1, [r4, #0x3c]          ; 0208D21C 3c1084e5
	and      r1, r0, #3               ; 0208D220 031000e2
	add      r2, r4, #0x48            ; 0208D224 482084e2
	add      r3, r4, #0x4c            ; 0208D228 4c3084e2
	mov      r0, #1                   ; 0208D22C 0100a0e3
	str      r1, [r4, #0x44]          ; 0208D230 441084e5
.loc_0208D234:
	bl       Sub_0207FB88             ; 0208D234 53caffeb
.loc_0208D238:
	ldr      r0, [sp, #0x18]          ; 0208D238 18009de5
	tst      r0, #1                   ; 0208D23C 010010e3
	beq      .loc_0208D270            ; 0208D240 0a00000a
	mov      r6, #0                   ; 0208D244 0060a0e3
	mov      r5, #0x400               ; 0208D248 015ba0e3
	ldr      r0, [r4, #0x58]          ; 0208D24C 580094e5
	mov      r1, r6                   ; 0208D250 0610a0e1
	mov      r2, r5                   ; 0208D254 0520a0e1
	bl       MiCpuFill8               ; 0208D258 4aebfdeb
	ldr      r0, [r4, #0x5c]          ; 0208D25C 5c0094e5
	mov      r1, r6                   ; 0208D260 0610a0e1
	mov      r2, r5                   ; 0208D264 0520a0e1
	bl       MiCpuFill8               ; 0208D268 46ebfdeb
	b        .loc_0208D280            ; 0208D26C 030000ea
.loc_0208D270:
	ldr      r0, [r4, #0x58]          ; 0208D270 580094e5
	mov      r1, r7                   ; 0208D274 0710a0e1
	mov      r2, r8                   ; 0208D278 0820a0e1
	bl       Sub_0208D4B0             ; 0208D27C 8b0000eb
.loc_0208D280:
	ldr      r0, [r4, #0x14]          ; 0208D280 140094e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0208D284 f081bde8
	; func pointer -> Sub_0208D2A0
	.word    0x0208D2A0          ; 0208D288
	.word    0x00000602          ; 0208D28C
	.word    0x52415348          ; 0208D290
	.word    0x02152828          ; 0208D294
	.word    0x02173614          ; 0208D298
	; func pointer -> Sub_0208D45C
	.word    0x0208D45C          ; 0208D29C


Sub_0208D2A0::
; General logic (not yet identified)
; arm at 0x0208D2A0, 0x1BC bytes
; calls: TaskGetCurrent, Sub_0208C920, Sub_0208D6AC, Sub_0207FB88, BgSetScroll, Sub_0208C948, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D2A0 38402de9
	sub      sp, sp, #8               ; 0208D2A4 08d04de2
	bl       TaskGetCurrent           ; 0208D2A8 a4afffeb
	mov      r4, r0                   ; 0208D2AC 0040a0e1
	ldr      r3, [r4, #0x20]          ; 0208D2B0 203094e5
	cmp      r3, #0                   ; 0208D2B4 000053e3
	bgt      .loc_0208D2C8            ; 0208D2B8 020000ca
	beq      .loc_0208D308            ; 0208D2BC 1100000a
	add      sp, sp, #8               ; 0208D2C0 08d08de2
	pop      {r3, r4, r5, pc}         ; 0208D2C4 3880bde8
.loc_0208D2C8:
	ldr      r2, [pc, #0x17c]         ; 0208D2C8 7c219fe5
	cmp      r3, r2                   ; 0208D2CC 020053e1
	addgt    sp, sp, #8               ; 0208D2D0 08d08dc2
	popgt    {r3, r4, r5, pc}         ; 0208D2D4 3880bdc8
	sub      r1, r2, #2               ; 0208D2D8 021042e2
	cmp      r3, r1                   ; 0208D2DC 010053e1
	addlt    sp, sp, #8               ; 0208D2E0 08d08db2
	poplt    {r3, r4, r5, pc}         ; 0208D2E4 3880bdb8
	beq      .loc_0208D33C            ; 0208D2E8 1300000a
	sub      r1, r2, #1               ; 0208D2EC 011042e2
	cmp      r3, r1                   ; 0208D2F0 010053e1
	beq      .loc_0208D3E8            ; 0208D2F4 3b00000a
	cmp      r3, r2                   ; 0208D2F8 020053e1
	beq      .loc_0208D440            ; 0208D2FC 4f00000a
	add      sp, sp, #8               ; 0208D300 08d08de2
	pop      {r3, r4, r5, pc}         ; 0208D304 3880bde8
.loc_0208D308:
	ldr      r0, [r4, #0x38]          ; 0208D308 380094e5
	ldr      r2, [r4, #0x50]          ; 0208D30C 502094e5
	tst      r0, #1                   ; 0208D310 010010e3
	beq      .loc_0208D320            ; 0208D314 0100000a
	; func pointer
	ldr      r0, [pc, #0x130]         ; 0208D318 30019fe5
	b        .loc_0208D324            ; 0208D31C 000000ea
.loc_0208D320:
	; func pointer
	ldr      r0, [pc, #0x12c]         ; 0208D320 2c019fe5
.loc_0208D324:
	mov      r1, r4                   ; 0208D324 0410a0e1
	bl       Sub_0208C920             ; 0208D328 7cfdffeb
	ldr      r0, [pc, #0x124]         ; 0208D32C 24019fe5
	add      sp, sp, #8               ; 0208D330 08d08de2
	str      r0, [r4, #0x20]          ; 0208D334 200084e5
	pop      {r3, r4, r5, pc}         ; 0208D338 3880bde8
.loc_0208D33C:
	ldr      r0, [r4, #0x3c]          ; 0208D33C 3c0094e5
	tst      r0, #3                   ; 0208D340 030010e3
	addeq    sp, sp, #8               ; 0208D344 08d08d02
	popeq    {r3, r4, r5, pc}         ; 0208D348 3880bd08
	ldr      r0, [r4, #0x14]          ; 0208D34C 140094e5
	bl       Sub_0208D6AC             ; 0208D350 d50000eb
	ldr      r2, [r4, #0x2c]          ; 0208D354 2c2094e5
	ldr      r1, [r4, #0x3c]          ; 0208D358 3c1094e5
	asr      r2, r2, #0xc             ; 0208D35C 4226a0e1
	lsl      r2, r2, #1               ; 0208D360 8220a0e1
	ldrsh    r5, [r0, r2]             ; 0208D364 f25090e1
	tst      r1, #1                   ; 0208D368 010011e3
	add      r2, sp, #4               ; 0208D36C 04208de2
	add      r3, sp, #0               ; 0208D370 00308de2
	beq      .loc_0208D3B0            ; 0208D374 0d00000a
	ldr      r1, [r4, #0x40]          ; 0208D378 401094e5
	mov      r0, #0                   ; 0208D37C 0000a0e3
	bl       Sub_0207FB88             ; 0208D380 00caffeb
	ldr      r0, [r4, #0x3c]          ; 0208D384 3c0094e5
	tst      r0, #4                   ; 0208D388 040010e3
	strne    r5, [sp]                 ; 0208D38C 00508d15
	streq    r5, [sp, #4]             ; 0208D390 04508d05
	ldr      r1, [r4, #0x40]          ; 0208D394 401094e5
	ldr      r2, [sp, #4]             ; 0208D398 04209de5
	ldr      r3, [sp]                 ; 0208D39C 00309de5
	mov      r0, #0                   ; 0208D3A0 0000a0e3
	bl       BgSetScroll              ; 0208D3A4 e9c9ffeb
	add      sp, sp, #8               ; 0208D3A8 08d08de2
	pop      {r3, r4, r5, pc}         ; 0208D3AC 3880bde8
.loc_0208D3B0:
	ldr      r1, [r4, #0x44]          ; 0208D3B0 441094e5
	mov      r0, #1                   ; 0208D3B4 0100a0e3
	bl       Sub_0207FB88             ; 0208D3B8 f2c9ffeb
	ldr      r0, [r4, #0x3c]          ; 0208D3BC 3c0094e5
	tst      r0, #4                   ; 0208D3C0 040010e3
	strne    r5, [sp]                 ; 0208D3C4 00508d15
	streq    r5, [sp, #4]             ; 0208D3C8 04508d05
	ldr      r1, [r4, #0x44]          ; 0208D3CC 441094e5
	ldr      r2, [sp, #4]             ; 0208D3D0 04209de5
	ldr      r3, [sp]                 ; 0208D3D4 00309de5
	mov      r0, #1                   ; 0208D3D8 0100a0e3
	bl       BgSetScroll              ; 0208D3DC dbc9ffeb
	add      sp, sp, #8               ; 0208D3E0 08d08de2
	pop      {r3, r4, r5, pc}         ; 0208D3E4 3880bde8
.loc_0208D3E8:
	ldr      r0, [r4, #0x50]          ; 0208D3E8 500094e5
	bl       Sub_0208C948             ; 0208D3EC 55fdffeb
	ldr      r0, [r4, #0x3c]          ; 0208D3F0 3c0094e5
	tst      r0, #1                   ; 0208D3F4 010010e3
	beq      .loc_0208D410            ; 0208D3F8 0400000a
	ldr      r1, [r4, #0x40]          ; 0208D3FC 401094e5
	ldr      r2, [r4, #0x48]          ; 0208D400 482094e5
	ldr      r3, [r4, #0x4c]          ; 0208D404 4c3094e5
	mov      r0, #0                   ; 0208D408 0000a0e3
	b        .loc_0208D428            ; 0208D40C 050000ea
.loc_0208D410:
	tst      r0, #2                   ; 0208D410 020010e3
	beq      .loc_0208D42C            ; 0208D414 0400000a
	ldr      r1, [r4, #0x44]          ; 0208D418 441094e5
	ldr      r2, [r4, #0x48]          ; 0208D41C 482094e5
	ldr      r3, [r4, #0x4c]          ; 0208D420 4c3094e5
	mov      r0, #1                   ; 0208D424 0100a0e3
.loc_0208D428:
	bl       BgSetScroll              ; 0208D428 c8c9ffeb
.loc_0208D42C:
	ldr      r0, [r4, #0x20]          ; 0208D42C 200094e5
	add      sp, sp, #8               ; 0208D430 08d08de2
	add      r0, r0, #1               ; 0208D434 010080e2
	str      r0, [r4, #0x20]          ; 0208D438 200084e5
	pop      {r3, r4, r5, pc}         ; 0208D43C 3880bde8
.loc_0208D440:
	bl       TaskDelete               ; 0208D440 34afffeb
	add      sp, sp, #8               ; 0208D444 08d08de2
	pop      {r3, r4, r5, pc}         ; 0208D448 3880bde8
	.word    0x00002711          ; 0208D44C
	; func pointer -> CacheMpu_0208D574
	.word    0x0208D574          ; 0208D450
	; func pointer -> CacheMpu_0208D5C8
	.word    0x0208D5C8          ; 0208D454
	.word    0x0000270F          ; 0208D458


Sub_0208D45C::
; General logic (not yet identified)
; arm at 0x0208D45C, 0x54 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D45C 38402de9
	bl       TaskGetCurrent           ; 0208D460 36afffeb
	mov      r4, r0                   ; 0208D464 0040a0e1
	ldr      r5, [r4, #0x58]          ; 0208D468 585094e5
	cmp      r5, #0                   ; 0208D46C 000055e3
	beq      .loc_0208D478            ; 0208D470 0000000a
	bl       AllocCountDec            ; 0208D474 2db3ffeb
.loc_0208D478:
	ldr      r0, [pc, #0x2c]          ; 0208D478 2c009fe5
	mov      r1, r5                   ; 0208D47C 0510a0e1
	ldr      r0, [r0]                 ; 0208D480 000090e5
	bl       HeapFree                 ; 0208D484 9c6cfeeb
	ldr      r4, [r4, #0x5c]          ; 0208D488 5c4094e5
	cmp      r4, #0                   ; 0208D48C 000054e3
	beq      .loc_0208D498            ; 0208D490 0000000a
	bl       AllocCountDec            ; 0208D494 25b3ffeb
.loc_0208D498:
	ldr      r0, [pc, #0xc]           ; 0208D498 0c009fe5
	mov      r1, r4                   ; 0208D49C 0410a0e1
	ldr      r0, [r0]                 ; 0208D4A0 000090e5
	bl       HeapFree                 ; 0208D4A4 946cfeeb
	pop      {r3, r4, r5, pc}         ; 0208D4A8 3880bde8
	.word    0x02173614          ; 0208D4AC


Sub_0208D4B0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0208D4B0, 0xC4 bytes
; calls: MathSdivSoft
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208D4B0 f84f2de9
	mov      sb, r0                   ; 0208D4B4 0090a0e1
	mov      r0, #0x100               ; 0208D4B8 010ca0e3
	mov      r7, r1                   ; 0208D4BC 0170a0e1
	lsl      r8, r2, #0xc             ; 0208D4C0 0286a0e1
	bl       MathSdivSoft             ; 0208D4C4 a75afeeb
	add      r0, r0, #1               ; 0208D4C8 010080e2
	mul      r6, r0, r7               ; 0208D4CC 900706e0
	mov      r4, #0                   ; 0208D4D0 0040a0e3
	mov      r5, r4                   ; 0208D4D4 0450a0e1
	cmp      r6, #0                   ; 0208D4D8 000056e3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208D4DC f88fbdd8
	mov      r1, r7                   ; 0208D4E0 0710a0e1
	mov      r0, #0x168               ; 0208D4E4 5a0fa0e3
	asr      r7, r8, #0x1f            ; 0208D4E8 c87fa0e1
	bl       MathSdivSoft             ; 0208D4EC 9d5afeeb
	; ptr 0x0211C428
	ldr      r2, [pc, #0x74]          ; 0208D4F0 74209fe5
	ldr      r1, [pc, #0x74]          ; 0208D4F4 74109fe5
.loc_0208D4F8:
	mov      r3, r4                   ; 0208D4F8 0430a0e1
	cmp      r4, #0                   ; 0208D4FC 000054e3
	bge      .loc_0208D50C            ; 0208D500 010000aa
.loc_0208D504:
	adds     r3, r3, #0x168           ; 0208D504 5a3f93e2
	bmi      .loc_0208D504            ; 0208D508 fdffff4a
.loc_0208D50C:
	smull    sl, lr, r1, r3           ; 0208D50C 91a3cee0
	add      lr, r3, lr               ; 0208D510 0ee083e0
	lsr      sl, r3, #0x1f            ; 0208D514 a3afa0e1
	add      lr, sl, lr, asr #8       ; 0208D518 4ee48ae0
	mov      ip, #0x168               ; 0208D51C 5acfa0e3
	smull    lr, sl, ip, lr           ; 0208D520 9ceecae0
	sub      lr, r3, lr               ; 0208D524 0ee043e0
	ldr      ip, [r2, lr, lsl #2]     ; 0208D528 0ec192e7
	lsl      r3, r5, #1               ; 0208D52C 8530a0e1
	umull    fp, lr, r8, ip           ; 0208D530 98bc8ee0
	asr      sl, ip, #0x1f            ; 0208D534 ccafa0e1
	mla      lr, r8, sl, lr           ; 0208D538 98ea2ee0
	adds     fp, fp, #0x800           ; 0208D53C 02bb9be2
	mla      lr, r7, ip, lr           ; 0208D540 97ec2ee0
	adc      sl, lr, #0               ; 0208D544 00a0aee2
	lsr      fp, fp, #0xc             ; 0208D548 2bb6a0e1
	orr      fp, fp, sl, lsl #20      ; 0208D54C 0aba8be1
	add      r5, r5, #1               ; 0208D550 015085e2
	asr      sl, fp, #0xc             ; 0208D554 4ba6a0e1
	add      r4, r4, r0               ; 0208D558 004084e0
	strh     sl, [sb, r3]             ; 0208D55C b3a089e1
	cmp      r5, r6                   ; 0208D560 060055e1
	blt      .loc_0208D4F8            ; 0208D564 e3ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208D568 f88fbde8
	.word    0x0211C428          ; 0208D56C
	.word    0xB60B60B7          ; 0208D570


CacheMpu_0208D574::
; General logic (not yet identified)
; arm at 0x0208D574, 0x54 bytes, class: cache_mpu
; calls: Sub_02007CAC, CacheMpu_02007E1C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D574 38402de9
	mov      r5, r0                   ; 0208D578 0050a0e1
	ldr      r0, [r5, #0x38]          ; 0208D57C 380095e5
	tst      r0, #2                   ; 0208D580 020010e3
	ldrne    r1, [r5, #0x54]          ; 0208D584 54109515
	bicne    r0, r0, #2               ; 0208D588 0200c013
	eorne    r1, r1, #1               ; 0208D58C 01102112
	strne    r1, [r5, #0x54]          ; 0208D590 54108515
	strne    r0, [r5, #0x38]          ; 0208D594 38008515
	ldr      r0, [r5, #0x54]          ; 0208D598 540095e5
	cmp      r0, #0                   ; 0208D59C 000050e3
	ldrne    r4, [r5, #0x5c]          ; 0208D5A0 5c409515
	ldr      r0, [r5, #0x50]          ; 0208D5A4 500095e5
	ldreq    r4, [r5, #0x58]          ; 0208D5A8 58409505
	bl       Sub_02007CAC             ; 0208D5AC bee9fdeb
	ldr      r0, [r5, #0x50]          ; 0208D5B0 500095e5
	ldr      r2, [r5, #0x34]          ; 0208D5B4 342095e5
	mov      r1, r4                   ; 0208D5B8 0410a0e1
	mov      r3, #2                   ; 0208D5BC 0230a0e3
	bl       CacheMpu_02007E1C        ; 0208D5C0 15eafdeb
	pop      {r3, r4, r5, pc}         ; 0208D5C4 3880bde8


CacheMpu_0208D5C8::
; General logic (not yet identified)
; arm at 0x0208D5C8, 0x80 bytes, class: cache_mpu
; calls: Sub_02007CAC, CacheMpu_02007E1C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D5C8 38402de9
	mov      r5, r0                   ; 0208D5CC 0050a0e1
	ldr      r0, [r5, #0x38]          ; 0208D5D0 380095e5
	ldr      r2, [r5, #0x2c]          ; 0208D5D4 2c2095e5
	tst      r0, #2                   ; 0208D5D8 020010e3
	ldrne    r1, [r5, #0x54]          ; 0208D5DC 54109515
	bicne    r0, r0, #2               ; 0208D5E0 0200c013
	eorne    r1, r1, #1               ; 0208D5E4 01102112
	strne    r1, [r5, #0x54]          ; 0208D5E8 54108515
	strne    r0, [r5, #0x38]          ; 0208D5EC 38008515
	ldr      r0, [r5, #0x54]          ; 0208D5F0 540095e5
	ldr      r1, [r5, #0x28]          ; 0208D5F4 281095e5
	cmp      r0, #0                   ; 0208D5F8 000050e3
	ldrne    r4, [r5, #0x5c]          ; 0208D5FC 5c409515
	add      r1, r2, r1               ; 0208D600 011082e0
	ldr      r0, [r5, #0x30]          ; 0208D604 300095e5
	ldreq    r4, [r5, #0x58]          ; 0208D608 58409505
	cmp      r1, r0                   ; 0208D60C 000051e1
	str      r1, [r5, #0x2c]          ; 0208D610 2c1085e5
	subge    r0, r1, r0               ; 0208D614 000041a0
	strge    r0, [r5, #0x2c]          ; 0208D618 2c0085a5
	ldr      r0, [r5, #0x50]          ; 0208D61C 500095e5
	bl       Sub_02007CAC             ; 0208D620 a1e9fdeb
	ldr      r1, [r5, #0x2c]          ; 0208D624 2c1095e5
	ldr      r0, [r5, #0x50]          ; 0208D628 500095e5
	asr      r1, r1, #0xc             ; 0208D62C 4116a0e1
	add      r1, r1, #1               ; 0208D630 011081e2
	ldr      r2, [r5, #0x34]          ; 0208D634 342095e5
	add      r1, r4, r1, lsl #1       ; 0208D638 811084e0
	mov      r3, #2                   ; 0208D63C 0230a0e3
	bl       CacheMpu_02007E1C        ; 0208D640 f5e9fdeb
	pop      {r3, r4, r5, pc}         ; 0208D644 3880bde8


Sub_0208D648::
; General logic (not yet identified)
; arm at 0x0208D648, 0x30 bytes
; calls: TaskFindById
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D648 08402de9
	bl       TaskFindById             ; 0208D64C c2aeffeb
	cmp      r0, #0                   ; 0208D650 000050e3
	popeq    {r3, pc}                 ; 0208D654 0880bd08
	ldr      r2, [r0, #0x1c]          ; 0208D658 1c2090e5
	ldr      r1, [pc, #0xc]           ; 0208D65C 0c109fe5
	cmp      r2, r1                   ; 0208D660 010052e1
	ldreq    r1, [pc, #8]             ; 0208D664 08109f05
	streq    r1, [r0, #0x20]          ; 0208D668 20108005
	pop      {r3, pc}                 ; 0208D66C 0880bde8
	.word    0x52415348          ; 0208D670
	.word    0x00002710          ; 0208D674


Sub_0208D678::
; General logic (not yet identified)
; arm at 0x0208D678, 0x34 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D678 08402de9
	bl       TaskFindById             ; 0208D67C b6aeffeb
	cmp      r0, #0                   ; 0208D680 000050e3
	beq      .loc_0208D698            ; 0208D684 0300000a
	ldr      r1, [r0, #0x1c]          ; 0208D688 1c1090e5
	ldr      r0, [pc, #0x14]          ; 0208D68C 14009fe5
	cmp      r1, r0                   ; 0208D690 000051e1
	beq      .loc_0208D6A0            ; 0208D694 0100000a
.loc_0208D698:
	mov      r0, #0                   ; 0208D698 0000a0e3
	pop      {r3, pc}                 ; 0208D69C 0880bde8
.loc_0208D6A0:
	mov      r0, #1                   ; 0208D6A0 0100a0e3
	pop      {r3, pc}                 ; 0208D6A4 0880bde8
	.word    0x52415348          ; 0208D6A8


Sub_0208D6AC::
; General logic (not yet identified)
; arm at 0x0208D6AC, 0x40 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D6AC 08402de9
	bl       TaskFindById             ; 0208D6B0 a9aeffeb
	cmp      r0, #0                   ; 0208D6B4 000050e3
	beq      .loc_0208D6CC            ; 0208D6B8 0300000a
	ldr      r2, [r0, #0x1c]          ; 0208D6BC 1c2090e5
	ldr      r1, [pc, #0x20]          ; 0208D6C0 20109fe5
	cmp      r2, r1                   ; 0208D6C4 010052e1
	beq      .loc_0208D6D4            ; 0208D6C8 0100000a
.loc_0208D6CC:
	mov      r0, #0                   ; 0208D6CC 0000a0e3
	pop      {r3, pc}                 ; 0208D6D0 0880bde8
.loc_0208D6D4:
	ldr      r1, [r0, #0x54]          ; 0208D6D4 541090e5
	cmp      r1, #0                   ; 0208D6D8 000051e3
	ldrne    r0, [r0, #0x5c]          ; 0208D6DC 5c009015
	ldreq    r0, [r0, #0x58]          ; 0208D6E0 58009005
	pop      {r3, pc}                 ; 0208D6E4 0880bde8
	.word    0x52415348          ; 0208D6E8


Sub_0208D6EC::
; General logic (not yet identified)
; arm at 0x0208D6EC, 0x40 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D6EC 08402de9
	bl       TaskFindById             ; 0208D6F0 99aeffeb
	cmp      r0, #0                   ; 0208D6F4 000050e3
	beq      .loc_0208D70C            ; 0208D6F8 0300000a
	ldr      r2, [r0, #0x1c]          ; 0208D6FC 1c2090e5
	ldr      r1, [pc, #0x20]          ; 0208D700 20109fe5
	cmp      r2, r1                   ; 0208D704 010052e1
	beq      .loc_0208D714            ; 0208D708 0100000a
.loc_0208D70C:
	mov      r0, #0                   ; 0208D70C 0000a0e3
	pop      {r3, pc}                 ; 0208D710 0880bde8
.loc_0208D714:
	ldr      r1, [r0, #0x54]          ; 0208D714 541090e5
	cmp      r1, #0                   ; 0208D718 000051e3
	ldrne    r0, [r0, #0x58]          ; 0208D71C 58009015
	ldreq    r0, [r0, #0x5c]          ; 0208D720 5c009005
	pop      {r3, pc}                 ; 0208D724 0880bde8
	.word    0x52415348          ; 0208D728


Sub_0208D72C::
; General logic (not yet identified)
; arm at 0x0208D72C, 0x30 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D72C 08402de9
	bl       TaskFindById             ; 0208D730 89aeffeb
	cmp      r0, #0                   ; 0208D734 000050e3
	popeq    {r3, pc}                 ; 0208D738 0880bd08
	ldr      r2, [r0, #0x1c]          ; 0208D73C 1c2090e5
	ldr      r1, [pc, #0x10]          ; 0208D740 10109fe5
	cmp      r2, r1                   ; 0208D744 010052e1
	ldreq    r1, [r0, #0x38]          ; 0208D748 38109005
	orreq    r1, r1, #2               ; 0208D74C 02108103
	streq    r1, [r0, #0x38]          ; 0208D750 38108005
	pop      {r3, pc}                 ; 0208D754 0880bde8
	.word    0x52415348          ; 0208D758


Sub_0208D75C::
; Leaf function (calls nothing)
; arm at 0x0208D75C, 0x24 bytes
; called from 9 known site(s)
	.arm
	cmp      r0, #0                   ; 0208D75C 000050e3
	beq      .loc_0208D774            ; 0208D760 0300000a
	ldr      r2, [r0]                 ; 0208D764 002090e5
	ldr      r1, [pc, #0xc]           ; 0208D768 0c109fe5
	cmp      r2, r1                   ; 0208D76C 010052e1
	bxeq     lr                       ; 0208D770 1eff2f01
.loc_0208D774:
	mov      r0, #0                   ; 0208D774 0000a0e3
	bx       lr                       ; 0208D778 1eff2fe1
	.word    0x4D535452          ; 0208D77C


Sub_0208D780::
; General logic (not yet identified)
; arm at 0x0208D780, 0x54 bytes
; calls: HeapAlloc, AllocCountInc, CacheMpu_0208DA1C
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D780 38402de9
	ldr      r1, [pc, #0x40]          ; 0208D784 40109fe5
	mov      r5, r0                   ; 0208D788 0050a0e1
	ldr      r0, [r1]                 ; 0208D78C 000091e5
	mov      r1, #0x10                ; 0208D790 1010a0e3
	mov      r2, #4                   ; 0208D794 0420a0e3
	bl       HeapAlloc                ; 0208D798 cb6bfeeb
	movs     r4, r0                   ; 0208D79C 0040b0e1
	beq      .loc_0208D7A8            ; 0208D7A0 0000000a
	bl       AllocCountInc            ; 0208D7A4 5bb2ffeb
.loc_0208D7A8:
	ldr      r2, [pc, #0x20]          ; 0208D7A8 20209fe5
	mov      r0, r4                   ; 0208D7AC 0400a0e1
	mov      r1, r5                   ; 0208D7B0 0510a0e1
	str      r2, [r4]                 ; 0208D7B4 002084e5
	bl       CacheMpu_0208DA1C        ; 0208D7B8 970000eb
	cmp      r0, #0                   ; 0208D7BC 000050e3
	moveq    r0, #0                   ; 0208D7C0 0000a003
	movne    r0, r4                   ; 0208D7C4 0400a011
	pop      {r3, r4, r5, pc}         ; 0208D7C8 3880bde8
	.word    0x02173614          ; 0208D7CC
	.word    0x4D535452          ; 0208D7D0


Sub_0208D7D4::
; General logic (not yet identified)
; arm at 0x0208D7D4, 0x40 bytes
; calls: Sub_0208D75C, Sub_0208DBC4, AllocCountDec, HeapFree
; called from 14 known site(s)
	.arm
	push     {r4, lr}                 ; 0208D7D4 10402de9
	bl       Sub_0208D75C             ; 0208D7D8 dfffffeb
	movs     r4, r0                   ; 0208D7DC 0040b0e1
	moveq    r0, #0                   ; 0208D7E0 0000a003
	popeq    {r4, pc}                 ; 0208D7E4 1080bd08
	bl       Sub_0208DBC4             ; 0208D7E8 f50000eb
	cmp      r4, #0                   ; 0208D7EC 000054e3
	beq      .loc_0208D7F8            ; 0208D7F0 0000000a
	bl       AllocCountDec            ; 0208D7F4 4db2ffeb
.loc_0208D7F8:
	ldr      r0, [pc, #0x10]          ; 0208D7F8 10009fe5
	mov      r1, r4                   ; 0208D7FC 0410a0e1
	ldr      r0, [r0]                 ; 0208D800 000090e5
	bl       HeapFree                 ; 0208D804 bc6bfeeb
	mov      r0, #1                   ; 0208D808 0100a0e3
	pop      {r4, pc}                 ; 0208D80C 1080bde8
	.word    0x02173614          ; 0208D810


Sub_0208D814::
; General logic (not yet identified)
; arm at 0x0208D814, 0x34 bytes
; calls: Sub_0208D75C, ObjSetPosition
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D814 38402de9
	mov      r5, r1                   ; 0208D818 0150a0e1
	mov      r4, r2                   ; 0208D81C 0240a0e1
	bl       Sub_0208D75C             ; 0208D820 cdffffeb
	cmp      r0, #0                   ; 0208D824 000050e3
	moveq    r0, #0                   ; 0208D828 0000a003
	popeq    {r3, r4, r5, pc}         ; 0208D82C 3880bd08
	ldr      r0, [r0, #0xc]           ; 0208D830 0c0090e5
	mov      r1, r5                   ; 0208D834 0510a0e1
	mov      r2, r4                   ; 0208D838 0420a0e1
	bl       ObjSetPosition           ; 0208D83C 88ddffeb
	mov      r0, #1                   ; 0208D840 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0208D844 3880bde8


Sub_0208D848::
; General logic (not yet identified)
; arm at 0x0208D848, 0x28 bytes
; calls: Sub_0208D75C, Sub_0208DBF0
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D848 08402de9
	bl       Sub_0208D75C             ; 0208D84C c2ffffeb
	cmp      r0, #0                   ; 0208D850 000050e3
	moveq    r0, #0                   ; 0208D854 0000a003
	popeq    {r3, pc}                 ; 0208D858 0880bd08
	mvn      r1, #0                   ; 0208D85C 0010e0e3
	mov      r2, #0                   ; 0208D860 0020a0e3
	bl       Sub_0208DBF0             ; 0208D864 e10000eb
	mov      r0, #1                   ; 0208D868 0100a0e3
	pop      {r3, pc}                 ; 0208D86C 0880bde8


Sub_0208D870::
; General logic (not yet identified)
; arm at 0x0208D870, 0x70 bytes
; calls: Sub_0208D75C, SpeciesGetInfo, MsgGetStringBank7, Memcpy_0201AD98, Sub_0208DBF0
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D870 38402de9
	mov      r5, r1                   ; 0208D874 0150a0e1
	bl       Sub_0208D75C             ; 0208D878 b7ffffeb
	movs     r4, r0                   ; 0208D87C 0040b0e1
	moveq    r0, #0                   ; 0208D880 0000a003
	popeq    {r3, r4, r5, pc}         ; 0208D884 3880bd08
	mov      r0, r5                   ; 0208D888 0500a0e1
	bl       SpeciesGetInfo           ; 0208D88C d17b00eb
	cmp      r0, #0                   ; 0208D890 000050e3
	ldrne    r0, [r0, #4]             ; 0208D894 04009015
	cmpne    r0, #0                   ; 0208D898 00005013
	bne      .loc_0208D8A4            ; 0208D89C 0000001a
	b        .loc_0208D8C0            ; 0208D8A0 060000ea
.loc_0208D8A4:
	ldrsh    r0, [r0, #0xe]           ; 0208D8A4 fe00d0e1
	bl       MsgGetStringBank7        ; 0208D8A8 f1e201eb
	movs     r5, r0                   ; 0208D8AC 0050b0e1
	beq      .loc_0208D8C0            ; 0208D8B0 0200000a
	bl       Memcpy_0201AD98          ; 0208D8B4 3735feeb
	cmp      r0, #0                   ; 0208D8B8 000050e3
	bne      .loc_0208D8CC            ; 0208D8BC 0200001a
.loc_0208D8C0:
	mov      r0, #0                   ; 0208D8C0 0000a0e3
	bl       MsgGetStringBank7        ; 0208D8C4 eae201eb
	mov      r5, r0                   ; 0208D8C8 0050a0e1
.loc_0208D8CC:
	mov      r0, r4                   ; 0208D8CC 0400a0e1
	mov      r2, r5                   ; 0208D8D0 0520a0e1
	mvn      r1, #0                   ; 0208D8D4 0010e0e3
	bl       Sub_0208DBF0             ; 0208D8D8 c40000eb
	pop      {r3, r4, r5, pc}         ; 0208D8DC 3880bde8


Sub_0208D8E0::
; General logic (not yet identified)
; arm at 0x0208D8E0, 0x4 bytes
; called from 7 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0208D8E0 0f002de9


Sub_0208D8E4::
; General logic (not yet identified)
; arm at 0x0208D8E4, 0x6C bytes
; calls: Sub_0208D75C, Sub_0201B818, Sub_0208DBF0
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0208D8E4 30402de9
	sub      sp, sp, #0x44            ; 0208D8E8 44d04de2
	bl       Sub_0208D75C             ; 0208D8EC 9affffeb
	movs     r5, r0                   ; 0208D8F0 0050b0e1
	addeq    sp, sp, #0x44            ; 0208D8F4 44d08d02
	moveq    r0, #0                   ; 0208D8F8 0000a003
	popeq    {r4, r5, lr}             ; 0208D8FC 3040bd08
	addeq    sp, sp, #0x10            ; 0208D900 10d08d02
	bxeq     lr                       ; 0208D904 1eff2f01
	add      r0, sp, #0x54            ; 0208D908 54008de2
	bic      r1, r0, #3               ; 0208D90C 0310c0e3
	add      r4, sp, #0               ; 0208D910 00408de2
	add      r3, r1, #4               ; 0208D914 043081e2
	ldr      r2, [sp, #0x54]          ; 0208D918 54209de5
	mov      r0, r4                   ; 0208D91C 0400a0e1
	mov      r1, #0x40                ; 0208D920 4010a0e3
	bl       Sub_0201B818             ; 0208D924 bb37feeb
	mov      r3, #0                   ; 0208D928 0030a0e3
	mov      r0, r5                   ; 0208D92C 0500a0e1
	mov      r2, r4                   ; 0208D930 0420a0e1
	sub      r1, r3, #1               ; 0208D934 011043e2
	strb     r3, [sp, #0x40]          ; 0208D938 4030cde5
	bl       Sub_0208DBF0             ; 0208D93C ab0000eb
	add      sp, sp, #0x44            ; 0208D940 44d08de2
	pop      {r4, r5, lr}             ; 0208D944 3040bde8
	add      sp, sp, #0x10            ; 0208D948 10d08de2
	bx       lr                       ; 0208D94C 1eff2fe1


Sub_0208D950::
; General logic (not yet identified)
; arm at 0x0208D950, 0x28 bytes
; calls: Sub_0208D75C, Sub_0208DBF0
; called from 10 known site(s)
	.arm
	push     {r4, lr}                 ; 0208D950 10402de9
	mov      r4, r1                   ; 0208D954 0140a0e1
	bl       Sub_0208D75C             ; 0208D958 7fffffeb
	cmp      r0, #0                   ; 0208D95C 000050e3
	moveq    r0, #0                   ; 0208D960 0000a003
	popeq    {r4, pc}                 ; 0208D964 1080bd08
	mov      r2, r4                   ; 0208D968 0420a0e1
	mvn      r1, #0                   ; 0208D96C 0010e0e3
	bl       Sub_0208DBF0             ; 0208D970 9e0000eb
	pop      {r4, pc}                 ; 0208D974 1080bde8


Sub_0208D978::
; General logic (not yet identified)
; arm at 0x0208D978, 0x2C bytes
; calls: Sub_0208D75C, Sub_0208DBF0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D978 38402de9
	mov      r5, r1                   ; 0208D97C 0150a0e1
	mov      r4, r2                   ; 0208D980 0240a0e1
	bl       Sub_0208D75C             ; 0208D984 74ffffeb
	cmp      r0, #0                   ; 0208D988 000050e3
	moveq    r0, #0                   ; 0208D98C 0000a003
	popeq    {r3, r4, r5, pc}         ; 0208D990 3880bd08
	mov      r1, r5                   ; 0208D994 0510a0e1
	mov      r2, r4                   ; 0208D998 0420a0e1
	bl       Sub_0208DBF0             ; 0208D99C 930000eb
	pop      {r3, r4, r5, pc}         ; 0208D9A0 3880bde8


Sub_0208D9A4::
; General logic (not yet identified)
; arm at 0x0208D9A4, 0x3C bytes
; calls: Sub_0208D75C, ObjFlagsClear, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208D9A4 10402de9
	mov      r4, r1                   ; 0208D9A8 0140a0e1
	bl       Sub_0208D75C             ; 0208D9AC 6affffeb
	cmp      r0, #0                   ; 0208D9B0 000050e3
	moveq    r0, #0                   ; 0208D9B4 0000a003
	popeq    {r4, pc}                 ; 0208D9B8 1080bd08
	cmp      r4, #0                   ; 0208D9BC 000054e3
	ldr      r0, [r0, #0xc]           ; 0208D9C0 0c0090e5
	mov      r1, #2                   ; 0208D9C4 0210a0e3
	beq      .loc_0208D9D4            ; 0208D9C8 0100000a
	bl       ObjFlagsClear            ; 0208D9CC b6ddffeb
	b        .loc_0208D9D8            ; 0208D9D0 000000ea
.loc_0208D9D4:
	bl       ObjFlagsSet              ; 0208D9D4 aaddffeb
.loc_0208D9D8:
	mov      r0, #1                   ; 0208D9D8 0100a0e3
	pop      {r4, pc}                 ; 0208D9DC 1080bde8


Sub_0208D9E0::
; General logic (not yet identified)
; arm at 0x0208D9E0, 0x3C bytes
; calls: Sub_0208D75C, ObjFlagsSet, ObjFlagsClear
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208D9E0 10402de9
	mov      r4, r1                   ; 0208D9E4 0140a0e1
	bl       Sub_0208D75C             ; 0208D9E8 5bffffeb
	cmp      r0, #0                   ; 0208D9EC 000050e3
	moveq    r0, #0                   ; 0208D9F0 0000a003
	popeq    {r4, pc}                 ; 0208D9F4 1080bd08
	cmp      r4, #0                   ; 0208D9F8 000054e3
	ldr      r0, [r0, #0xc]           ; 0208D9FC 0c0090e5
	mov      r1, #0x10                ; 0208DA00 1010a0e3
	beq      .loc_0208DA10            ; 0208DA04 0100000a
	bl       ObjFlagsSet              ; 0208DA08 9dddffeb
	b        .loc_0208DA14            ; 0208DA0C 000000ea
.loc_0208DA10:
	bl       ObjFlagsClear            ; 0208DA10 a5ddffeb
.loc_0208DA14:
	mov      r0, #1                   ; 0208DA14 0100a0e3
	pop      {r4, pc}                 ; 0208DA18 1080bde8

