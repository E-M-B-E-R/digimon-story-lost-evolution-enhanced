; timer/timer_0238D324.s  0x0238D324-0x0238F98C  (timer)
; Hardware timers. Categories are heuristic.

	.text


Arm7Sub_0238D324::
; Accesses hardware: TIMER0-3
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238D324, 0x50 bytes, class: timer
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x38]          ; 0238D324 38009fe5
	mov      r3, #0                   ; 0238D328 0030a0e3
	str      r3, [r0, #0x20]          ; 0238D32C 203080e5
	ldr      r0, [pc, #0x30]          ; 0238D330 30009fe5
	mov      r2, r3                   ; 0238D334 0320a0e1
.loc_0238D338:
	lsl      r1, r3, #1               ; 0238D338 8310a0e1
	add      r3, r3, #1               ; 0238D33C 013083e2
	strh     r2, [r0, r1]             ; 0238D340 b12080e1
	cmp      r3, #0x10                ; 0238D344 100053e3
	blt      .loc_0238D338            ; 0238D348 faffffba
	; HW: TIMER0-3
	ldr      r2, [pc, #0x18]          ; 0238D34C 18209fe5
	ldr      r0, [pc, #0x18]          ; 0238D350 18009fe5
	; HW: TIMER0-3
	ldrh     r1, [r2]                 ; 0238D354 b010d2e1
	and      r0, r1, r0               ; 0238D358 000001e0
	; HW: TIMER0-3
	strh     r0, [r2]                 ; 0238D35C b000c2e1
	bx       lr                       ; 0238D360 1eff2fe1
	.word    0x03809CE0          ; 0238D364
	.word    0x03809CE0          ; 0238D368
	; HW: TIMER0-3
	.word    0x0400010E          ; 0238D36C
	.word    0x0000FF7F          ; 0238D370


Timer_0238D374::
; Accesses hardware: TIMER0-3
; Contains a loop
; arm at 0x0238D374, 0x26C bytes, class: timer
; calls: Sub_0238B138, Ipc_0238B004, Timer_0238D5E0, OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0238D374 f0412de9
	tst      r0, #0x2000000           ; 0238D378 020410e3
	mov      r6, #1                   ; 0238D37C 0160a0e3
	mov      r5, #3                   ; 0238D380 0350a0e3
	mov      r7, #0                   ; 0238D384 0070a0e3
	beq      .loc_0238D3A8            ; 0238D388 0600000a
	ldr      r1, [pc, #0x238]         ; 0238D38C 38129fe5
	mov      r3, r7                   ; 0238D390 0730a0e1
.loc_0238D394:
	lsl      r2, r3, #1               ; 0238D394 8320a0e1
	add      r3, r3, #1               ; 0238D398 013083e2
	strh     r7, [r1, r2]             ; 0238D39C b27081e1
	cmp      r3, #0x10                ; 0238D3A0 100053e3
	blt      .loc_0238D394            ; 0238D3A4 faffffba
.loc_0238D3A8:
	ldr      r1, [pc, #0x21c]         ; 0238D3A8 1c129fe5
	and      r2, r0, #0xf0000         ; 0238D3AC 0f2800e2
	lsr      r2, r2, #0x10            ; 0238D3B0 2228a0e1
	lsl      r2, r2, #1               ; 0238D3B4 8220a0e1
	strh     r0, [r1, r2]             ; 0238D3B8 b20081e1
	tst      r0, #0x1000000           ; 0238D3BC 010410e3
	beq      .loc_0238D5C4            ; 0238D3C0 7f00000a
	ldr      r4, [pc, #0x204]         ; 0238D3C4 04429fe5
	ldrh     r0, [r4]                 ; 0238D3C8 b000d4e1
	and      r1, r0, #0xff00          ; 0238D3CC ff1c00e2
	lsl      r1, r1, #8               ; 0238D3D0 0114a0e1
	lsr      r8, r1, #0x10            ; 0238D3D4 2188a0e1
	sub      r1, r8, #0x40            ; 0238D3D8 401048e2
	cmp      r1, #3                   ; 0238D3DC 030051e3
	bhi      .loc_0238D5B8            ; 0238D3E0 7400008a
	add      r1, pc, r1, lsl #1       ; 0238D3E4 81108fe0
	ldrh     r1, [r1, #4]             ; 0238D3E8 b410d1e1
	add      pc, pc, r1               ; 0238D3EC 01f08fe0
	.word    0x003C0004          ; 0238D3F0
	.word    0x014C00FC          ; 0238D3F4
.loc_0238D3F8:
	and      r3, r0, #0xff            ; 0238D3F8 ff3000e2
	mov      r1, r8                   ; 0238D3FC 0810a0e1
	mov      r0, #2                   ; 0238D400 0200a0e3
	mov      r2, #1                   ; 0238D404 0120a0e3
	bl       Sub_0238B138             ; 0238D408 4af7ffeb
	cmp      r0, #0                   ; 0238D40C 000050e3
	bne      .loc_0238D420            ; 0238D410 0200001a
	mov      r0, r8                   ; 0238D414 0800a0e1
	mov      r1, #4                   ; 0238D418 0410a0e3
	bl       Ipc_0238B004             ; 0238D41C f8f6ffeb
.loc_0238D420:
	ldr      r0, [pc, #0x1ac]         ; 0238D420 ac019fe5
	strh     r7, [r0]                 ; 0238D424 b070c0e1
	str      r7, [r0, #-4]            ; 0238D428 047000e5
	b        .loc_0238D5C4            ; 0238D42C 640000ea
.loc_0238D430:
	ldr      r1, [r4, #0x20]          ; 0238D430 201094e5
	cmp      r1, #0                   ; 0238D434 000051e3
	beq      .loc_0238D440            ; 0238D438 0000000a
	b        .loc_0238D54C            ; 0238D43C 420000ea
.loc_0238D440:
	and      r0, r0, #0xff            ; 0238D440 ff0000e2
	strh     r0, [r4, #0x24]          ; 0238D444 b402c4e1
	ldrh     r1, [r4, #2]             ; 0238D448 b210d4e1
	ldrh     r0, [r4, #4]             ; 0238D44C b400d4e1
	orr      r2, r0, r1, lsl #16      ; 0238D450 012880e1
	cmp      r2, #0x2000000           ; 0238D454 020452e3
	blo      .loc_0238D464            ; 0238D458 0100003a
	cmp      r2, #0x2400000           ; 0238D45C 090552e3
	blo      .loc_0238D468            ; 0238D460 0000003a
.loc_0238D464:
	b        .loc_0238D570            ; 0238D464 410000ea
.loc_0238D468:
	str      r2, [r4, #0x28]          ; 0238D468 282084e5
	ldrh     r1, [r4, #6]             ; 0238D46C b610d4e1
	ldrh     r0, [r4, #8]             ; 0238D470 b800d4e1
	orr      r1, r0, r1, lsl #16      ; 0238D474 011880e1
	add      r0, r2, r1               ; 0238D478 010082e0
	cmp      r0, #0x2400000           ; 0238D47C 090550e3
	bls      .loc_0238D488            ; 0238D480 0000009a
	b        .loc_0238D570            ; 0238D484 390000ea
.loc_0238D488:
	str      r1, [r4, #0x30]          ; 0238D488 301084e5
	ldrh     r1, [r4, #0xa]           ; 0238D48C ba10d4e1
	ldrh     r0, [r4, #0xc]           ; 0238D490 bc00d4e1
	orr      r0, r0, r1, lsl #16      ; 0238D494 010880e1
	bl       Timer_0238D5E0           ; 0238D498 500000eb
	cmp      r0, #0                   ; 0238D49C 000050e3
	bne      .loc_0238D4A8            ; 0238D4A0 0000001a
	b        .loc_0238D570            ; 0238D4A4 310000ea
.loc_0238D4A8:
	str      r7, [r4, #0x2c]          ; 0238D4A8 2c7084e5
	ldrh     r0, [r4, #0x24]          ; 0238D4AC b402d4e1
	mov      r1, r8                   ; 0238D4B0 0810a0e1
	and      r3, r0, #7               ; 0238D4B4 073000e2
	mov      r2, r7                   ; 0238D4B8 0720a0e1
	mov      r0, #2                   ; 0238D4BC 0200a0e3
	strh     r3, [r4, #0x26]          ; 0238D4C0 b632c4e1
	bl       Sub_0238B138             ; 0238D4C4 1bf7ffeb
	cmp      r0, #0                   ; 0238D4C8 000050e3
	ldrne    r0, [pc, #0x100]         ; 0238D4CC 00019f15
	strhne   r7, [r0]                 ; 0238D4D0 b070c011
	strne    r7, [r0, #-4]            ; 0238D4D4 04700015
	strne    r6, [r4, #0x20]          ; 0238D4D8 20608415
	bne      .loc_0238D5C4            ; 0238D4DC 3800001a
	mov      r0, r8                   ; 0238D4E0 0800a0e1
	mov      r1, #4                   ; 0238D4E4 0410a0e3
	bl       Ipc_0238B004             ; 0238D4E8 c5f6ffeb
	b        .loc_0238D5C4            ; 0238D4EC 340000ea
.loc_0238D4F0:
	ldr      r0, [r4, #0x20]          ; 0238D4F0 200094e5
	cmp      r0, #2                   ; 0238D4F4 020050e3
	beq      .loc_0238D500            ; 0238D4F8 0000000a
	b        .loc_0238D54C            ; 0238D4FC 120000ea
.loc_0238D500:
	mov      r1, r8                   ; 0238D500 0810a0e1
	mov      r0, #2                   ; 0238D504 0200a0e3
	mov      r2, #0                   ; 0238D508 0020a0e3
	bl       Sub_0238B138             ; 0238D50C 09f7ffeb
	cmp      r0, #0                   ; 0238D510 000050e3
	; HW: TIMER0-3
	ldrne    r2, [pc, #0xbc]          ; 0238D514 bc209f15
	strne    r5, [r4, #0x20]          ; 0238D518 20508415
	; HW: TIMER0-3
	ldrhne   r1, [r2]                 ; 0238D51C b010d211
	ldrne    r0, [pc, #0xb4]          ; 0238D520 b4009f15
	andne    r0, r1, r0               ; 0238D524 00000110
	; HW: TIMER0-3
	strhne   r0, [r2]                 ; 0238D528 b000c211
	bne      .loc_0238D5C4            ; 0238D52C 2400001a
	mov      r0, r8                   ; 0238D530 0800a0e1
	mov      r1, #4                   ; 0238D534 0410a0e3
	bl       Ipc_0238B004             ; 0238D538 b1f6ffeb
	b        .loc_0238D5C4            ; 0238D53C 200000ea
.loc_0238D540:
	ldr      r0, [r4, #0x20]          ; 0238D540 200094e5
	cmp      r0, #2                   ; 0238D544 020050e3
	beq      .loc_0238D558            ; 0238D548 0200000a
.loc_0238D54C:
	mov      r0, r8                   ; 0238D54C 0800a0e1
	mov      r1, #3                   ; 0238D550 0310a0e3
	b        .loc_0238D5C0            ; 0238D554 190000ea
.loc_0238D558:
	ldrh     r1, [r4, #2]             ; 0238D558 b210d4e1
	ldrh     r0, [r4, #4]             ; 0238D55C b400d4e1
	orr      r0, r0, r1, lsl #16      ; 0238D560 010880e1
	bl       Timer_0238D5E0           ; 0238D564 1d0000eb
	cmp      r0, #0                   ; 0238D568 000050e3
	bne      .loc_0238D57C            ; 0238D56C 0200001a
.loc_0238D570:
	mov      r0, r8                   ; 0238D570 0800a0e1
	mov      r1, #2                   ; 0238D574 0210a0e3
	b        .loc_0238D5C0            ; 0238D578 100000ea
.loc_0238D57C:
	bl       OsDisableIrq             ; 0238D57C 97e4ffeb
	; HW: TIMER0-3
	ldr      r3, [pc, #0x50]          ; 0238D580 50309fe5
	ldr      r1, [pc, #0x50]          ; 0238D584 50109fe5
	; HW: TIMER0-3
	ldrh     r2, [r3]                 ; 0238D588 b020d3e1
	and      r1, r2, r1               ; 0238D58C 011002e0
	; HW: TIMER0-3
	strh     r1, [r3]                 ; 0238D590 b010c3e1
	ldrh     r1, [r4, #0x34]          ; 0238D594 b413d4e1
	; HW: TIMER0-3
	strh     r1, [r3, #-2]            ; 0238D598 b21043e1
	ldrh     r1, [r4, #0x36]          ; 0238D59C b613d4e1
	orr      r1, r1, #0xc0            ; 0238D5A0 c01081e3
	; HW: TIMER0-3
	strh     r1, [r3]                 ; 0238D5A4 b010c3e1
	bl       OsRestoreIrq             ; 0238D5A8 91e4ffeb
	mov      r0, r8                   ; 0238D5AC 0800a0e1
	mov      r1, #0                   ; 0238D5B0 0010a0e3
	b        .loc_0238D5C0            ; 0238D5B4 010000ea
.loc_0238D5B8:
	mov      r0, r8                   ; 0238D5B8 0800a0e1
	mov      r1, #1                   ; 0238D5BC 0110a0e3
.loc_0238D5C0:
	bl       Ipc_0238B004             ; 0238D5C0 8ff6ffeb
.loc_0238D5C4:
	pop      {r4, r5, r6, r7, r8, lr} ; 0238D5C4 f041bde8
	bx       lr                       ; 0238D5C8 1eff2fe1
	.word    0x03809CE0          ; 0238D5CC
	.word    0x03809CE0          ; 0238D5D0
	.word    0x02FFFF94          ; 0238D5D4
	; HW: TIMER0-3
	.word    0x0400010E          ; 0238D5D8
	.word    0x0000FF7F          ; 0238D5DC


Timer_0238D5E0::
; Leaf function (calls nothing)
; arm at 0x0238D5E0, 0x88 bytes, class: timer
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x7c]          ; 0238D5E0 7c109fe5
	cmp      r0, #0x10000             ; 0238D5E4 010850e3
	movlo    r2, #0                   ; 0238D5E8 0020a033
	strhlo   r2, [r1, #0x36]          ; 0238D5EC b623c131
	rsblo    r0, r0, #0x10000         ; 0238D5F0 01086032
	mov      r3, #1                   ; 0238D5F4 0130a0e3
	strhlo   r0, [r1, #0x34]          ; 0238D5F8 b403c131
	movlo    r0, r3                   ; 0238D5FC 0300a031
	bxlo     lr                       ; 0238D600 1eff2f31
	cmp      r0, #0x400000            ; 0238D604 010550e3
	lsrlo    r0, r0, #6               ; 0238D608 2003a031
	rsblo    r2, r0, #0x10000         ; 0238D60C 01286032
	strhlo   r3, [r1, #0x36]          ; 0238D610 b633c131
	movlo    r0, r3                   ; 0238D614 0300a031
	strhlo   r2, [r1, #0x34]          ; 0238D618 b423c131
	bxlo     lr                       ; 0238D61C 1eff2f31
	cmp      r0, #0x1000000           ; 0238D620 010450e3
	movlo    r2, #2                   ; 0238D624 0220a033
	lsrlo    r0, r0, #8               ; 0238D628 2004a031
	strhlo   r2, [r1, #0x36]          ; 0238D62C b623c131
	rsblo    r0, r0, #0x10000         ; 0238D630 01086032
	strhlo   r0, [r1, #0x34]          ; 0238D634 b403c131
	movlo    r0, r3                   ; 0238D638 0300a031
	bxlo     lr                       ; 0238D63C 1eff2f31
	cmp      r0, #0x4000000           ; 0238D640 010350e3
	movlo    r2, #3                   ; 0238D644 0320a033
	lsrlo    r0, r0, #0xa             ; 0238D648 2005a031
	strhlo   r2, [r1, #0x36]          ; 0238D64C b623c131
	rsblo    r0, r0, #0x10000         ; 0238D650 01086032
	strhlo   r0, [r1, #0x34]          ; 0238D654 b403c131
	movlo    r0, r3                   ; 0238D658 0300a031
	movhs    r0, #0                   ; 0238D65C 0000a023
	bx       lr                       ; 0238D660 1eff2fe1
	.word    0x03809CE0          ; 0238D664


Timer_0238D668::
; Accesses hardware: TIMER0-3
; arm at 0x0238D668, 0x1F8 bytes, class: timer
; calls: OsDisableIrq, Sub_0238B0C8, OsRestoreIrq, Sub_0238B0E4, Spi_0238DB3C, Spi_0238D9FC, Ipc_0238B004, Sub_0238B0FC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238D668 f8432de9
	mov      r6, r0                   ; 0238D66C 0060a0e1
	ldr      r1, [r6, #4]             ; 0238D670 041096e5
	ldr      r7, [pc, #0x1cc]         ; 0238D674 cc719fe5
	cmp      r1, #0x40                ; 0238D678 400051e3
	mov      r5, #2                   ; 0238D67C 0250a0e3
	mov      r4, #0                   ; 0238D680 0040a0e3
	beq      .loc_0238D69C            ; 0238D684 0400000a
	cmp      r1, #0x41                ; 0238D688 410051e3
	beq      .loc_0238D738            ; 0238D68C 2900000a
	cmp      r1, #0x42                ; 0238D690 420051e3
	beq      .loc_0238D7B8            ; 0238D694 4700000a
	b        .loc_0238D840            ; 0238D698 680000ea
.loc_0238D69C:
	bl       OsDisableIrq             ; 0238D69C 4fe4ffeb
	mov      r4, r0                   ; 0238D6A0 0040a0e1
	mov      r0, r5                   ; 0238D6A4 0500a0e1
	bl       Sub_0238B0C8             ; 0238D6A8 86f6ffeb
	cmp      r0, #0                   ; 0238D6AC 000050e3
	bne      .loc_0238D6C8            ; 0238D6B0 0400001a
	mov      r0, r4                   ; 0238D6B4 0400a0e1
	bl       OsRestoreIrq             ; 0238D6B8 4de4ffeb
	ldr      r0, [r6, #4]             ; 0238D6BC 040096e5
	mov      r1, #4                   ; 0238D6C0 0410a0e3
	b        .loc_0238D79C            ; 0238D6C4 340000ea
.loc_0238D6C8:
	mov      r0, r5                   ; 0238D6C8 0500a0e1
	bl       Sub_0238B0E4             ; 0238D6CC 84f6ffeb
	mov      r0, r4                   ; 0238D6D0 0400a0e1
	bl       OsRestoreIrq             ; 0238D6D4 46e4ffeb
	ldr      r0, [r6, #8]             ; 0238D6D8 080096e5
	and      r0, r0, #1               ; 0238D6DC 010000e2
	cmp      r0, #1                   ; 0238D6E0 010050e3
	bne      .loc_0238D6FC            ; 0238D6E4 0400001a
	bl       Spi_0238DB3C             ; 0238D6E8 130100eb
	ldr      r1, [r6, #8]             ; 0238D6EC 081096e5
	tst      r1, #2                   ; 0238D6F0 020011e3
	eorne    r0, r0, #0x8000          ; 0238D6F4 02092012
	b        .loc_0238D70C            ; 0238D6F8 030000ea
.loc_0238D6FC:
	bl       Spi_0238D9FC             ; 0238D6FC be0000eb
	ldr      r1, [r6, #8]             ; 0238D700 081096e5
	tst      r1, #2                   ; 0238D704 020011e3
	eorne    r0, r0, #0x80            ; 0238D708 80002012
.loc_0238D70C:
	ldr      r1, [pc, #0x138]         ; 0238D70C 38119fe5
	strh     r0, [r1]                 ; 0238D710 b000c1e1
	str      r1, [r1, #-4]            ; 0238D714 041001e5
	ldr      r0, [r6, #4]             ; 0238D718 040096e5
	mov      r1, #0                   ; 0238D71C 0010a0e3
	lsl      r0, r0, #0x10            ; 0238D720 0008a0e1
	lsr      r0, r0, #0x10            ; 0238D724 2008a0e1
	bl       Ipc_0238B004             ; 0238D728 35f6ffeb
	mov      r0, #2                   ; 0238D72C 0200a0e3
	bl       Sub_0238B0FC             ; 0238D730 71f6ffeb
	b        .loc_0238D840            ; 0238D734 410000ea
.loc_0238D738:
	ldr      r0, [r7, #0x20]          ; 0238D738 200097e5
	cmp      r0, #1                   ; 0238D73C 010050e3
	bne      .loc_0238D7A8            ; 0238D740 1800001a
	strh     r4, [r7, #0x3a]          ; 0238D744 ba43c7e1
	strh     r4, [r7, #0x38]          ; 0238D748 b843c7e1
	bl       OsDisableIrq             ; 0238D74C 23e4ffeb
	mov      r8, #0x40                ; 0238D750 4080a0e3
	mov      sb, r0                   ; 0238D754 0090a0e1
	mov      r0, r8                   ; 0238D758 0800a0e1
	bl       IrqEnableMask            ; 0238D75C 3fdaffeb
	ldr      r1, [pc, #0xe8]          ; 0238D760 e8109fe5
	mov      r0, r8                   ; 0238D764 0800a0e1
	bl       Memcpy_0238DC60          ; 0238D768 3c0100eb
	bl       Sub_0238DC88             ; 0238D76C 450100eb
	ldrh     r1, [r7, #0x34]          ; 0238D770 b413d7e1
	; HW: TIMER0-3
	ldr      r2, [pc, #0xd8]          ; 0238D774 d8209fe5
	mov      r0, sb                   ; 0238D778 0900a0e1
	; HW: TIMER0-3
	strh     r1, [r2]                 ; 0238D77C b010c2e1
	ldrh     r1, [r7, #0x36]          ; 0238D780 b613d7e1
	orr      r1, r1, #0xc0            ; 0238D784 c01081e3
	; HW: TIMER0-3
	strh     r1, [r2, #2]             ; 0238D788 b210c2e1
	str      r5, [r7, #0x20]          ; 0238D78C 205087e5
	bl       OsRestoreIrq             ; 0238D790 17e4ffeb
	ldr      r0, [r6, #4]             ; 0238D794 040096e5
	mov      r1, r4                   ; 0238D798 0410a0e1
.loc_0238D79C:
	lsl      r0, r0, #0x10            ; 0238D79C 0008a0e1
	lsr      r0, r0, #0x10            ; 0238D7A0 2008a0e1
	b        .loc_0238D83C            ; 0238D7A4 240000ea
.loc_0238D7A8:
	lsl      r0, r1, #0x10            ; 0238D7A8 0108a0e1
	lsr      r0, r0, #0x10            ; 0238D7AC 2008a0e1
	mov      r1, #3                   ; 0238D7B0 0310a0e3
	b        .loc_0238D83C            ; 0238D7B4 200000ea
.loc_0238D7B8:
	ldr      r1, [r7, #0x20]          ; 0238D7B8 201097e5
	sub      r0, r1, #3               ; 0238D7BC 030041e2
	cmp      r0, #1                   ; 0238D7C0 010050e3
	bhi      .loc_0238D824            ; 0238D7C4 1600008a
	; HW: TIMER0-3
	ldr      r2, [pc, #0x88]          ; 0238D7C8 88209fe5
	ldr      r0, [pc, #0x88]          ; 0238D7CC 88009fe5
	; HW: TIMER0-3
	ldrh     r1, [r2]                 ; 0238D7D0 b010d2e1
	and      r0, r1, r0               ; 0238D7D4 000001e0
	; HW: TIMER0-3
	strh     r0, [r2]                 ; 0238D7D8 b000c2e1
	bl       OsDisableIrq             ; 0238D7DC ffe3ffeb
	mov      r5, r0                   ; 0238D7E0 0050a0e1
	mov      r1, r4                   ; 0238D7E4 0410a0e1
	mov      r0, #0x40                ; 0238D7E8 4000a0e3
	bl       Memcpy_0238DC60          ; 0238D7EC 1b0100eb
	bl       Sub_0238DCE0             ; 0238D7F0 3a0100eb
	mov      r0, r5                   ; 0238D7F4 0500a0e1
	bl       OsRestoreIrq             ; 0238D7F8 fde3ffeb
	ldr      r0, [r7, #0x20]          ; 0238D7FC 200097e5
	mov      r1, r4                   ; 0238D800 0410a0e1
	cmp      r0, #3                   ; 0238D804 030050e3
	bne      .loc_0238D814            ; 0238D808 0100001a
	mov      r0, #0x42                ; 0238D80C 4200a0e3
	b        .loc_0238D818            ; 0238D810 000000ea
.loc_0238D814:
	mov      r0, #0x51                ; 0238D814 5100a0e3
.loc_0238D818:
	bl       Ipc_0238B004             ; 0238D818 f9f5ffeb
	str      r4, [r7, #0x20]          ; 0238D81C 204087e5
	b        .loc_0238D840            ; 0238D820 060000ea
.loc_0238D824:
	cmp      r1, #3                   ; 0238D824 030051e3
	mov      r1, #3                   ; 0238D828 0310a0e3
	bne      .loc_0238D838            ; 0238D82C 0100001a
	mov      r0, #0x42                ; 0238D830 4200a0e3
	b        .loc_0238D83C            ; 0238D834 000000ea
.loc_0238D838:
	mov      r0, #0x51                ; 0238D838 5100a0e3
.loc_0238D83C:
	bl       Ipc_0238B004             ; 0238D83C f0f5ffeb
.loc_0238D840:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238D840 f843bde8
	bx       lr                       ; 0238D844 1eff2fe1
	.word    0x03809CE0          ; 0238D848
	.word    0x02FFFF94          ; 0238D84C
	.word    0x0380557C          ; 0238D850
	; HW: TIMER0-3
	.word    0x0400010C          ; 0238D854
	; HW: TIMER0-3
	.word    0x0400010E          ; 0238D858
	.word    0x0000FF7F          ; 0238D85C


Irq_0238D860::
; Accesses hardware: IME/IE/IF interrupt regs
; arm at 0x0238D860, 0x34 bytes, class: irq
; calls: Timer_0238D894
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0238D860 08402de9
	bl       Timer_0238D894           ; 0238D864 0a0000eb
	ldr      r3, [pc, #0x1c]          ; 0238D868 1c309fe5
	; HW: IME/IE/IF interrupt regs
	ldr      r0, [pc, #0x1c]          ; 0238D86C 1c009fe5
	ldr      r2, [r3]                 ; 0238D870 002093e5
	mov      r1, #0x40                ; 0238D874 4010a0e3
	orr      r2, r2, #0x40            ; 0238D878 402082e3
	str      r2, [r3]                 ; 0238D87C 002083e5
	; HW: IME/IE/IF interrupt regs
	str      r1, [r0]                 ; 0238D880 001080e5
	pop      {r3, lr}                 ; 0238D884 0840bde8
	bx       lr                       ; 0238D888 1eff2fe1
	.word    0x0380FFF8          ; 0238D88C
	; HW: IME/IE/IF interrupt regs
	.word    0x04000214          ; 0238D890


Timer_0238D894::
; Accesses hardware: TIMER0-3
; arm at 0x0238D894, 0x168 bytes, class: timer
; calls: Sub_0238B208, Sub_0238B0C8, Spi_0238DB3C, Spi_0238D9FC, Ipc_0238B004, Sub_0238B138
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0238D894 f0402de9
	ldr      r4, [pc, #0x14c]         ; 0238D898 4c419fe5
	ldrh     r5, [r4, #0x26]          ; 0238D89C b652d4e1
	and      r0, r5, #4               ; 0238D8A0 040005e2
	cmp      r0, #4                   ; 0238D8A4 040050e3
	ldrh     r6, [r4, #0x38]          ; 0238D8A8 b863d4e1
	ldrhne   r7, [r4, #0x3a]          ; 0238D8AC ba73d411
	ldreq    r7, [pc, #0x138]         ; 0238D8B0 38719f05
	bl       Sub_0238B208             ; 0238D8B4 53f6ffeb
	cmp      r0, #0                   ; 0238D8B8 000050e3
	bne      .loc_0238D900            ; 0238D8BC 0f00001a
	mov      r0, #2                   ; 0238D8C0 0200a0e3
	bl       Sub_0238B0C8             ; 0238D8C4 fff5ffeb
	cmp      r0, #0                   ; 0238D8C8 000050e3
	beq      .loc_0238D900            ; 0238D8CC 0b00000a
	and      r0, r5, #1               ; 0238D8D0 010005e2
	cmp      r0, #1                   ; 0238D8D4 010050e3
	bne      .loc_0238D8F0            ; 0238D8D8 0400001a
	bl       Spi_0238DB3C             ; 0238D8DC 960000eb
	tst      r5, #2                   ; 0238D8E0 020015e3
	moveq    r7, r0                   ; 0238D8E4 0070a001
	eorne    r7, r0, #0x8000          ; 0238D8E8 02792012
	b        .loc_0238D900            ; 0238D8EC 030000ea
.loc_0238D8F0:
	bl       Spi_0238D9FC             ; 0238D8F0 410000eb
	tst      r5, #2                   ; 0238D8F4 020015e3
	moveq    r7, r0                   ; 0238D8F8 0070a001
	eorne    r7, r0, #0x80            ; 0238D8FC 80702012
.loc_0238D900:
	and      r0, r5, #1               ; 0238D900 010005e2
	ldr      r3, [pc, #0xe8]          ; 0238D904 e8309fe5
	ldr      r1, [r4, #0x2c]          ; 0238D908 2c1094e5
	cmp      r0, #1                   ; 0238D90C 010050e3
	bne      .loc_0238D930            ; 0238D910 0600001a
	ldr      r2, [r4, #0x28]          ; 0238D914 282094e5
	strh     r7, [r2, r1]!            ; 0238D918 b170a2e1
	str      r2, [r3, #0x390]         ; 0238D91C 902383e5
	add      r3, r3, #0x394           ; 0238D920 e53f83e2
	strh     r7, [r3]                 ; 0238D924 b070c3e1
	add      r1, r1, #2               ; 0238D928 021081e2
	b        .loc_0238D968            ; 0238D92C 0d0000ea
.loc_0238D930:
	and      r7, r7, #0xff            ; 0238D930 ff7007e2
	tst      r1, #1                   ; 0238D934 010011e3
	bne      .loc_0238D948            ; 0238D938 0200001a
	mov      r6, r7                   ; 0238D93C 0760a0e1
	add      r1, r1, #1               ; 0238D940 011081e2
	b        .loc_0238D968            ; 0238D944 070000ea
.loc_0238D948:
	orr      r0, r6, r7, lsl #8       ; 0238D948 070486e1
	ldr      r2, [r4, #0x28]          ; 0238D94C 282094e5
	sub      r1, r1, #1               ; 0238D950 011041e2
	strh     r0, [r2, r1]!            ; 0238D954 b100a2e1
	str      r2, [r3, #0x390]         ; 0238D958 902383e5
	add      r3, r3, #0x394           ; 0238D95C e53f83e2
	strh     r0, [r3]                 ; 0238D960 b000c3e1
	add      r1, r1, #2               ; 0238D964 021081e2
.loc_0238D968:
	strh     r6, [r4, #0x38]          ; 0238D968 b863c4e1
	strh     r7, [r4, #0x3a]          ; 0238D96C ba73c4e1
	ldr      r0, [r4, #0x30]          ; 0238D970 300094e5
	cmp      r1, r0                   ; 0238D974 000051e1
	movhs    r1, #0                   ; 0238D978 0010a023
	str      r1, [r4, #0x2c]          ; 0238D97C 2c1084e5
	blo      .loc_0238D9E4            ; 0238D980 1700003a
	ldrh     r0, [r4, #0x24]          ; 0238D984 b402d4e1
	and      r0, r0, #0x10            ; 0238D988 100000e2
	cmp      r0, #0x10                ; 0238D98C 100050e3
	bne      .loc_0238D9A4            ; 0238D990 0300001a
	mov      r0, #0x51                ; 0238D994 5100a0e3
	mov      r1, #0                   ; 0238D998 0010a0e3
	bl       Ipc_0238B004             ; 0238D99C 98f5ffeb
	b        .loc_0238D9E4            ; 0238D9A0 0f0000ea
.loc_0238D9A4:
	mov      r0, #2                   ; 0238D9A4 0200a0e3
	mov      r1, #0x42                ; 0238D9A8 4210a0e3
	mov      r2, #0                   ; 0238D9AC 0020a0e3
	bl       Sub_0238B138             ; 0238D9B0 e0f5ffeb
	cmp      r0, #0                   ; 0238D9B4 000050e3
	bne      .loc_0238D9CC            ; 0238D9B8 0300001a
	mov      r0, #0x51                ; 0238D9BC 5100a0e3
	mov      r1, #4                   ; 0238D9C0 0410a0e3
	bl       Ipc_0238B004             ; 0238D9C4 8ef5ffeb
	b        .loc_0238D9E4            ; 0238D9C8 050000ea
.loc_0238D9CC:
	mov      r0, #4                   ; 0238D9CC 0400a0e3
	str      r0, [r4, #0x20]          ; 0238D9D0 200084e5
	; HW: TIMER0-3
	ldr      r1, [pc, #0x1c]          ; 0238D9D4 1c109fe5
	; HW: TIMER0-3
	ldrh     r0, [r1]                 ; 0238D9D8 b000d1e1
	bic      r0, r0, #0x80            ; 0238D9DC 8000c0e3
	; HW: TIMER0-3
	strh     r0, [r1]                 ; 0238D9E0 b000c1e1
.loc_0238D9E4:
	pop      {r4, r5, r6, r7, lr}     ; 0238D9E4 f040bde8
	bx       lr                       ; 0238D9E8 1eff2fe1
	.word    0x03809CE0          ; 0238D9EC
	.word    0x0000FFFF          ; 0238D9F0
	.word    0x02FFFC00          ; 0238D9F4
	; HW: TIMER0-3
	.word    0x0400010E          ; 0238D9F8


Spi_0238D9FC::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238D9FC, 0x110 bytes, class: spi
; calls: Spi_0238DB0C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238D9FC 70402de9
	ldr      r5, [pc, #0xec]          ; 0238DA00 ec509fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0xec]          ; 0238DA04 ec209fe5
.loc_0238DA08:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238DA08 b000d2e1
	tst      r0, #0x80                ; 0238DA0C 800010e3
	bne      .loc_0238DA08            ; 0238DA10 fcffff1a
	ldr      r1, [pc, #0xe0]          ; 0238DA14 e0109fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0xe0]          ; 0238DA18 e0009fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238DA1C b010c2e1
	mov      r1, #0xec                ; 0238DA20 ec10a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238DA24 b010c0e1
	sub      r6, r0, #2               ; 0238DA28 026040e2
.loc_0238DA2C:
	ldrh     r0, [r6]                 ; 0238DA2C b000d6e1
	tst      r0, #0x80                ; 0238DA30 800010e3
	bne      .loc_0238DA2C            ; 0238DA34 fcffff1a
	bl       Spi_0238DB0C             ; 0238DA38 330000eb
	ldr      r1, [pc, #0xc0]          ; 0238DA3C c0109fe5
	lsl      r4, r0, #0x18            ; 0238DA40 004ca0e1
	strh     r1, [r6]                 ; 0238DA44 b010c6e1
	bl       Spi_0238DB0C             ; 0238DA48 2f0000eb
	ldr      r1, [pc, #0xb4]          ; 0238DA4C b4109fe5
	orr      r0, r0, r4, lsr #16      ; 0238DA50 240880e1
	and      r1, r0, r1               ; 0238DA54 011000e0
	ldr      r0, [r5, #0x10]          ; 0238DA58 100095e5
	lsl      r1, r1, #9               ; 0238DA5C 8114a0e1
	add      r2, r0, r1, lsr #16      ; 0238DA60 212880e0
	str      r2, [r5, #0x10]          ; 0238DA64 102085e5
	ldr      r0, [r5, #0xc]           ; 0238DA68 0c0095e5
	add      r0, r0, #1               ; 0238DA6C 010080e2
	str      r0, [r5, #0xc]           ; 0238DA70 0c0085e5
	cmp      r0, #0x1000              ; 0238DA74 010a50e3
	blo      .loc_0238DAC8            ; 0238DA78 1200003a
	ldrsb    r3, [r5]                 ; 0238DA7C d030d5e1
	lsr      r0, r2, #0xc             ; 0238DA80 2206a0e1
	sub      r0, r0, #0x80            ; 0238DA84 800040e2
	lsl      r0, r0, #0x18            ; 0238DA88 000ca0e1
	cmp      r3, r0, asr #24          ; 0238DA8C 400c53e1
	asr      r0, r0, #0x18            ; 0238DA90 400ca0e1
	cmplt    r3, #0xc                 ; 0238DA94 0c0053b3
	addlt    r0, r3, #1               ; 0238DA98 010083b2
	strblt   r0, [r5]                 ; 0238DA9C 0000c5b5
	blt      .loc_0238DABC            ; 0238DAA0 050000ba
	cmp      r0, r3                   ; 0238DAA4 030050e1
	bge      .loc_0238DABC            ; 0238DAA8 030000aa
	cmn      r3, #0xc                 ; 0238DAAC 0c0073e3
	ldrsbgt  r0, [r5]                 ; 0238DAB0 d000d5c1
	subgt    r0, r0, #1               ; 0238DAB4 010040c2
	strbgt   r0, [r5]                 ; 0238DAB8 0000c5c5
.loc_0238DABC:
	mov      r0, #0                   ; 0238DABC 0000a0e3
	str      r0, [r5, #0xc]           ; 0238DAC0 0c0085e5
	str      r0, [r5, #0x10]          ; 0238DAC4 100085e5
.loc_0238DAC8:
	ldrsb    r0, [r5]                 ; 0238DAC8 d000d5e1
	rsb      r0, r0, r1, lsr #16      ; 0238DACC 210860e0
	cmp      r0, #0xff                ; 0238DAD0 ff0050e3
	movgt    r0, #0xff                ; 0238DAD4 ff00a0c3
	bgt      .loc_0238DAE4            ; 0238DAD8 010000ca
	cmp      r0, #0                   ; 0238DADC 000050e3
	movlt    r0, #0                   ; 0238DAE0 0000a0b3
.loc_0238DAE4:
	lsl      r0, r0, #0x10            ; 0238DAE4 0008a0e1
	lsr      r0, r0, #0x10            ; 0238DAE8 2008a0e1
	pop      {r4, r5, r6, lr}         ; 0238DAEC 7040bde8
	bx       lr                       ; 0238DAF0 1eff2fe1
	.word    0x03809D1C          ; 0238DAF4
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238DAF8
	.word    0x00008A01          ; 0238DAFC
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238DB00
	.word    0x00008201          ; 0238DB04
	.word    0x00007F80          ; 0238DB08


Spi_0238DB0C::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238DB0C, 0x30 bytes, class: spi
; called from 2 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x24]          ; 0238DB0C 24009fe5
	mov      r1, #0                   ; 0238DB10 0010a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238DB14 b010c0e1
	sub      r1, r0, #2               ; 0238DB18 021040e2
.loc_0238DB1C:
	ldrh     r0, [r1]                 ; 0238DB1C b000d1e1
	tst      r0, #0x80                ; 0238DB20 800010e3
	bne      .loc_0238DB1C            ; 0238DB24 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #8]             ; 0238DB28 08009fe5
	ldrh     r0, [r0]                 ; 0238DB2C b000d0e1
	and      r0, r0, #0xff            ; 0238DB30 ff0000e2
	bx       lr                       ; 0238DB34 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238DB38


Spi_0238DB3C::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238DB3C, 0x124 bytes, class: spi
; calls: Spi_0238DB0C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238DB3C 70402de9
	ldr      r5, [pc, #0xfc]          ; 0238DB40 fc509fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0xfc]          ; 0238DB44 fc209fe5
.loc_0238DB48:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238DB48 b000d2e1
	tst      r0, #0x80                ; 0238DB4C 800010e3
	bne      .loc_0238DB48            ; 0238DB50 fcffff1a
	ldr      r1, [pc, #0xf0]          ; 0238DB54 f0109fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0xf0]          ; 0238DB58 f0009fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238DB5C b010c2e1
	mov      r1, #0xe4                ; 0238DB60 e410a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238DB64 b010c0e1
	sub      r6, r0, #2               ; 0238DB68 026040e2
.loc_0238DB6C:
	ldrh     r0, [r6]                 ; 0238DB6C b000d6e1
	tst      r0, #0x80                ; 0238DB70 800010e3
	bne      .loc_0238DB6C            ; 0238DB74 fcffff1a
	bl       Spi_0238DB0C             ; 0238DB78 e3ffffeb
	ldr      r1, [pc, #0xd0]          ; 0238DB7C d0109fe5
	lsl      r4, r0, #0x18            ; 0238DB80 004ca0e1
	strh     r1, [r6]                 ; 0238DB84 b010c6e1
	bl       Spi_0238DB0C             ; 0238DB88 dfffffeb
	ldr      r1, [pc, #0xc4]          ; 0238DB8C c4109fe5
	orr      r0, r0, r4, lsr #16      ; 0238DB90 240880e1
	and      r2, r0, r1               ; 0238DB94 012000e0
	ldr      r0, [r5, #4]             ; 0238DB98 040095e5
	lsl      r2, r2, #0x11            ; 0238DB9C 8228a0e1
	add      r3, r0, r2, lsr #16      ; 0238DBA0 223880e0
	str      r3, [r5, #4]             ; 0238DBA4 043085e5
	ldr      r0, [r5, #8]             ; 0238DBA8 080095e5
	add      r0, r0, #1               ; 0238DBAC 010080e2
	str      r0, [r5, #8]             ; 0238DBB0 080085e5
	cmp      r0, #0x100               ; 0238DBB4 010c50e3
	blo      .loc_0238DC14            ; 0238DBB8 1500003a
	lsl      r0, r1, #1               ; 0238DBBC 8100a0e1
	and      r0, r0, r3, lsr #8       ; 0238DBC0 230400e0
	sub      r0, r0, #0x8000          ; 0238DBC4 020940e2
	ldrsh    r1, [r5, #2]             ; 0238DBC8 f210d5e1
	lsl      r0, r0, #0x10            ; 0238DBCC 0008a0e1
	cmp      r1, r0, asr #16          ; 0238DBD0 400851e1
	asr      r0, r0, #0x10            ; 0238DBD4 4008a0e1
	cmplt    r1, #0xc00               ; 0238DBD8 030b51b3
	addlt    r0, r1, #0x10            ; 0238DBDC 100081b2
	strhlt   r0, [r5, #2]             ; 0238DBE0 b200c5b1
	blt      .loc_0238DC08            ; 0238DBE4 070000ba
	cmp      r0, r1                   ; 0238DBE8 010050e1
	bge      .loc_0238DC08            ; 0238DBEC 050000aa
	mov      r0, #0xc00               ; 0238DBF0 030ba0e3
	rsb      r0, r0, #0               ; 0238DBF4 000060e2
	cmp      r1, r0                   ; 0238DBF8 000051e1
	ldrshgt  r0, [r5, #2]             ; 0238DBFC f200d5c1
	subgt    r0, r0, #0x10            ; 0238DC00 100040c2
	strhgt   r0, [r5, #2]             ; 0238DC04 b200c5c1
.loc_0238DC08:
	mov      r0, #0                   ; 0238DC08 0000a0e3
	str      r0, [r5, #8]             ; 0238DC0C 080085e5
	str      r0, [r5, #4]             ; 0238DC10 040085e5
.loc_0238DC14:
	ldrsh    r1, [r5, #2]             ; 0238DC14 f210d5e1
	ldr      r0, [pc, #0x3c]          ; 0238DC18 3c009fe5
	rsb      r1, r1, r2, lsr #16      ; 0238DC1C 221861e0
	cmp      r1, r0                   ; 0238DC20 000051e1
	movgt    r1, r0                   ; 0238DC24 0010a0c1
	bgt      .loc_0238DC34            ; 0238DC28 010000ca
	cmp      r1, #0                   ; 0238DC2C 000051e3
	movlt    r1, #0                   ; 0238DC30 0010a0b3
.loc_0238DC34:
	lsl      r0, r1, #0x10            ; 0238DC34 0108a0e1
	lsr      r0, r0, #0x10            ; 0238DC38 2008a0e1
	pop      {r4, r5, r6, lr}         ; 0238DC3C 7040bde8
	bx       lr                       ; 0238DC40 1eff2fe1
	.word    0x03809D1C          ; 0238DC44
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238DC48
	.word    0x00008A01          ; 0238DC4C
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238DC50
	.word    0x00008201          ; 0238DC54
	.word    0x00007FF8          ; 0238DC58
	.word    0x0000FFF0          ; 0238DC5C


Memcpy_0238DC60::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238DC60, 0x28 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x1c]          ; 0238DC60 1c209fe5
	mov      r3, #0                   ; 0238DC64 0030a0e3
.loc_0238DC68:
	tst      r0, #1                   ; 0238DC68 010010e3
	strne    r1, [r2, r3, lsl #2]     ; 0238DC6C 03118217
	add      r3, r3, #1               ; 0238DC70 013083e2
	cmp      r3, #0x19                ; 0238DC74 190053e3
	lsr      r0, r0, #1               ; 0238DC78 a000a0e1
	blt      .loc_0238DC68            ; 0238DC7C f9ffffba
	bx       lr                       ; 0238DC80 1eff2fe1
	.word    0x03807AD8          ; 0238DC84


Sub_0238DC88::
; General logic (not yet identified)
; arm at 0x0238DC88, 0x58 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238DC88 38402de9
	ldr      r5, [pc, #0x40]          ; 0238DC8C 40509fe5
	ldr      r4, [pc, #0x40]          ; 0238DC90 40409fe5
	ldr      r2, [r5]                 ; 0238DC94 002095e5
	cmp      r2, r4                   ; 0238DC98 040052e1
	beq      .loc_0238DCCC            ; 0238DC9C 0a00000a
	ldr      r0, [pc, #0x34]          ; 0238DCA0 34009fe5
	mov      r1, #0                   ; 0238DCA4 0010a0e3
	str      r1, [r0]                 ; 0238DCA8 001080e5
	sub      r1, r5, #0x17c           ; 0238DCAC 5f1f45e2
	str      r1, [r0, #4]             ; 0238DCB0 041080e5
	mov      r1, #0x40                ; 0238DCB4 4010a0e3
	str      r1, [r0, #8]             ; 0238DCB8 081080e5
	str      r2, [r0, #0xc]           ; 0238DCBC 0c2080e5
	bl       OsDisableIrq             ; 0238DCC0 c6e2ffeb
	str      r4, [r5]                 ; 0238DCC4 004085e5
	bl       OsRestoreIrq             ; 0238DCC8 c9e2ffeb
.loc_0238DCCC:
	pop      {r3, r4, r5, lr}         ; 0238DCCC 3840bde8
	bx       lr                       ; 0238DCD0 1eff2fe1
	.word    0x0380FFFC          ; 0238DCD4
	.word    0x03805A3C          ; 0238DCD8
	.word    0x03809D30          ; 0238DCDC


Sub_0238DCE0::
; General logic (not yet identified)
; arm at 0x0238DCE0, 0x40 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0238DCE0 10402de9
	ldr      r4, [pc, #0x28]          ; 0238DCE4 28409fe5
	ldr      r0, [pc, #0x28]          ; 0238DCE8 28009fe5
	ldr      r1, [r4]                 ; 0238DCEC 001094e5
	cmp      r1, r0                   ; 0238DCF0 000051e1
	bne      .loc_0238DD0C            ; 0238DCF4 0400001a
	bl       OsDisableIrq             ; 0238DCF8 b8e2ffeb
	ldr      r1, [pc, #0x18]          ; 0238DCFC 18109fe5
	ldr      r1, [r1, #0xc]           ; 0238DD00 0c1091e5
	str      r1, [r4]                 ; 0238DD04 001084e5
	bl       OsRestoreIrq             ; 0238DD08 b9e2ffeb
.loc_0238DD0C:
	pop      {r4, lr}                 ; 0238DD0C 1040bde8
	bx       lr                       ; 0238DD10 1eff2fe1
	.word    0x0380FFFC          ; 0238DD14
	.word    0x03805A3C          ; 0238DD18
	.word    0x03809D30          ; 0238DD1C


Irq_0238DD20::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs
; Leaf function (calls nothing)
; arm at 0x0238DD20, 0x34 bytes, class: irq
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 0238DD20 01c3a0e3
	; HW: IME/IE/IF interrupt regs
	add      r1, ip, #0x208           ; 0238DD24 821f8ce2
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r1]                 ; 0238DD28 b000d1e1
	tst      r0, r0                   ; 0238DD2C 000010e1
	bxeq     lr                       ; 0238DD30 1eff2f01
	; HW: IME/IE/IF interrupt regs
	ldr      r3, [ip, #0x210]         ; 0238DD34 10329ce5
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [ip, #0x214]         ; 0238DD38 14129ce5
	ands     r2, r1, r3               ; 0238DD3C 032011e0
	bxeq     lr                       ; 0238DD40 1eff2f01
	ldr      r0, [pc, #0x140]         ; 0238DD44 40019fe5
	tst      r2, r0                   ; 0238DD48 000012e1
	; HW: IME/IE/IF interrupt regs
	streq    r2, [ip, #0x214]         ; 0238DD4C 14228c05
	bxeq     lr                       ; 0238DD50 1eff2f01


Irq_0238DD54::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238DD54, 0xB8 bytes, class: irq
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0238DD54 00402de9
	mrs      r0, spsr                 ; 0238DD58 00004fe1
	stmdb    sp!, {r0}                ; 0238DD5C 01002de9
	stmdb    sp, {sp, lr} ^           ; 0238DD60 00604de9
	sub      sp, sp, #8               ; 0238DD64 08d04de2
	mov      r0, #0x9f                ; 0238DD68 9f00a0e3
	msr      cpsr_c, r0               ; 0238DD6C 00f021e1
	ldr      r1, [pc, #0x118]         ; 0238DD70 18119fe5
	ldrh     r0, [r1, #2]             ; 0238DD74 b200d1e1
	add      r0, r0, #1               ; 0238DD78 010080e2
	strh     r0, [r1, #2]             ; 0238DD7C b200c1e1
	ldr      r1, [pc, #0x10c]         ; 0238DD80 0c119fe5
	cmp      r0, #1                   ; 0238DD84 010050e3
	moveq    r0, sp                   ; 0238DD88 0d00a001
	ldreq    sp, [r1, #4]             ; 0238DD8C 04d09105
	streq    r0, [r1, #4]             ; 0238DD90 04008105
	stmdb    sp!, {r3}                ; 0238DD94 08002de9
	ldr      r1, [pc, #0xf8]          ; 0238DD98 f8109fe5
	ldr      r0, [r1]                 ; 0238DD9C 000091e5
	tst      r0, r2                   ; 0238DDA0 020010e1
	strne    r0, [ip, #0x214]         ; 0238DDA4 14028c15
	ldrne    r0, [r1, #4]             ; 0238DDA8 04009115
	ldrne    r3, [pc, #0xe8]          ; 0238DDAC e8309f15
	ldrne    r0, [r3, r0, lsl #2]     ; 0238DDB0 00019317
	bne      .loc_0238DDFC            ; 0238DDB4 1000001a
	mov      r3, #1                   ; 0238DDB8 0130a0e3
.loc_0238DDBC:
	ldr      r0, [r1, r3, lsl #3]     ; 0238DDBC 830191e7
	tst      r0, r2                   ; 0238DDC0 020010e1
	addeq    r3, r3, #1               ; 0238DDC4 01308302
	beq      .loc_0238DDBC            ; 0238DDC8 fbffff0a
	str      r0, [ip, #0x214]         ; 0238DDCC 14028ce5
	add      r0, r1, r3, lsl #3       ; 0238DDD0 830181e0
	ldr      r2, [r0, #4]             ; 0238DDD4 042090e5
	ldr      r3, [pc, #0xbc]          ; 0238DDD8 bc309fe5
	ldr      r0, [r3, r2, lsl #2]     ; 0238DDDC 020193e7
	ldr      r2, [pc, #0xa8]          ; 0238DDE0 a8209fe5
	ldrh     r3, [r2, #2]             ; 0238DDE4 b230d2e1
	cmp      r3, #1                   ; 0238DDE8 010053e3
	ldreq    r2, [r1]                 ; 0238DDEC 00209105
	streq    r2, [ip, #0x210]         ; 0238DDF0 10228c05
	moveq    r2, #0x1f                ; 0238DDF4 1f20a003
	msreq    cpsr_c, r2               ; 0238DDF8 02f02101
.loc_0238DDFC:
	ldr      r1, [ip, #0x210]         ; 0238DDFC 10129ce5
	stmdb    sp!, {r1}                ; 0238DE00 02002de9
	add      lr, pc, #0               ; 0238DE04 00e08fe2
	bx       r0                       ; 0238DE08 10ff2fe1


Irq_0238DE0C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs
; Leaf function (calls nothing)
; arm at 0x0238DE0C, 0x98 bytes, class: irq
; called from 0 known site(s)
	.arm
	mov      r0, #0x9f                ; 0238DE0C 9f00a0e3
	msr      cpsr_c, r0               ; 0238DE10 00f021e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 0238DE14 01c3a0e3
	ldm      sp!, {r0}                ; 0238DE18 0100bde8
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [ip, #0x210]         ; 0238DE1C 10129ce5
	eor      r2, r0, r1               ; 0238DE20 012020e0
	and      r1, r2, r1               ; 0238DE24 011002e0
	and      r0, r2, r0               ; 0238DE28 000002e0
	ldm      sp!, {r3}                ; 0238DE2C 0800bde8
	orr      r3, r3, r1               ; 0238DE30 013083e1
	bic      r3, r3, r0               ; 0238DE34 0030c3e1
	; HW: IME/IE/IF interrupt regs
	str      r3, [ip, #0x210]         ; 0238DE38 10328ce5
	ldr      r2, [pc, #0x4c]          ; 0238DE3C 4c209fe5
	ldr      r3, [pc, #0x4c]          ; 0238DE40 4c309fe5
	ldrh     r0, [r2, #2]             ; 0238DE44 b200d2e1
	subs     r1, r0, #1               ; 0238DE48 011050e2
	strh     r1, [r2, #2]             ; 0238DE4C b210c2e1
	moveq    r0, sp                   ; 0238DE50 0d00a001
	ldreq    sp, [r3, #4]             ; 0238DE54 04d09305
	streq    r0, [r3, #4]             ; 0238DE58 04008305
	mov      r0, #0x92                ; 0238DE5C 9200a0e3
	msr      cpsr_c, r0               ; 0238DE60 00f021e1
	ldm      sp, {sp, lr} ^           ; 0238DE64 0060dde8
	mov      r0, r0                   ; 0238DE68 0000a0e1
	add      sp, sp, #8               ; 0238DE6C 08d08de2
	ldm      sp!, {r0}                ; 0238DE70 0100bde8
	msr      spsr_fc, r0              ; 0238DE74 00f069e1
	tst      r1, r1                   ; 0238DE78 010011e1
	ldreq    r0, [pc, #0x1c]          ; 0238DE7C 1c009f05
	addeq    lr, pc, #0               ; 0238DE80 00e08f02
	bxeq     r0                       ; 0238DE84 10ff2f01
	ldm      sp!, {pc}                ; 0238DE88 0080bde8
	.word    0x01DF3FFF          ; 0238DE8C
	.word    0x03807C84          ; 0238DE90
	.word    0x03809D30          ; 0238DE94
	.word    0x038077F4          ; 0238DE98
	.word    0x03807AD8          ; 0238DE9C
	.word    0x037FB9A0          ; 0238DEA0


Arm7Sub_0238DEA4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0238DEA4, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc]                 ; 0238DEA4 00c09fe5
	bx       ip                       ; 0238DEA8 1cff2fe1
	.word    0x03805BCC          ; 0238DEAC


Sub_0238DEB0::
; General logic (not yet identified)
; arm at 0x0238DEB0, 0xA8 bytes
; calls: Sub_0238DFA8, Sub_0238DFF8, Sub_023848B4, Sub_02384BB0, Sub_0238DFD0, Sub_0238EBF4, Thunk_0238685C, Sub_0238EE8C
; called from 0 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, lr} ; 0238DEB0 3e402de9
	ldr      r5, [pc, #0x8c]          ; 0238DEB4 8c509fe5
	ldr      r0, [r5, #4]             ; 0238DEB8 040095e5
	cmp      r0, #0                   ; 0238DEBC 000050e3
	bne      .loc_0238DF40            ; 0238DEC0 1e00001a
	ldr      r0, [pc, #0x80]          ; 0238DEC4 80009fe5
	mov      r4, #1                   ; 0238DEC8 0140a0e3
	mov      r2, #0                   ; 0238DECC 0020a0e3
	mov      r1, #4                   ; 0238DED0 0410a0e3
	str      r4, [r5, #4]             ; 0238DED4 044085e5
	str      r2, [r0]                 ; 0238DED8 002080e5
	str      r1, [r5, #8]             ; 0238DEDC 081085e5
	bl       Sub_0238DFA8             ; 0238DEE0 300000eb
	add      r0, r5, #0xd8            ; 0238DEE4 d80085e2
	add      r0, r0, #0x400           ; 0238DEE8 010b80e2
	bl       Sub_0238DFF8             ; 0238DEEC 410000eb
	mov      r0, #0x400               ; 0238DEF0 010ba0e3
	str      r0, [sp]                 ; 0238DEF4 00008de5
	ldr      r0, [r5, #8]             ; 0238DEF8 080095e5
	add      r2, r5, #0xd8            ; 0238DEFC d82085e2
	add      r3, r5, #0xc4            ; 0238DF00 c43085e2
	str      r0, [sp, #4]             ; 0238DF04 04008de5
	ldr      r1, [pc, #0x40]          ; 0238DF08 40109fe5
	add      r0, r5, #0x20            ; 0238DF0C 200085e2
	add      r2, r2, #0x400           ; 0238DF10 012b82e2
	add      r3, r3, #0x400           ; 0238DF14 013b83e2
	bl       Sub_023848B4             ; 0238DF18 65daffeb
	add      r0, r5, #0x20            ; 0238DF1C 200085e2
	bl       Sub_02384BB0             ; 0238DF20 22dbffeb
	bl       Sub_0238DFD0             ; 0238DF24 290000eb
	bl       Sub_0238EBF4             ; 0238DF28 310300eb
	bl       Thunk_0238685C           ; 0238DF2C 4ae2ffeb
	cmp      r0, #1                   ; 0238DF30 010050e3
	ldreq    r0, [pc, #0x18]          ; 0238DF34 18009f05
	streq    r4, [r0]                 ; 0238DF38 00408005
	bl       Sub_0238EE8C             ; 0238DF3C d20300eb
.loc_0238DF40:
	pop      {r1, r2, r3, r4, r5, lr} ; 0238DF40 3e40bde8
	bx       lr                       ; 0238DF44 1eff2fe1
	.word    0x03809D60          ; 0238DF48
	.word    0x0380A274          ; 0238DF4C
	.word    0x03805E94          ; 0238DF50
	.word    0x03809D40          ; 0238DF54


Arm7Sub_0238DF58::
; General logic (not yet identified)
; arm at 0x0238DF58, 0x44 bytes
; calls: OsDisableIrq, Sub_02384C08, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238DF58 70402de9
	mov      r6, r0                   ; 0238DF5C 0060a0e1
	bl       OsDisableIrq             ; 0238DF60 1ee2ffeb
	ldr      r2, [pc, #0x28]          ; 0238DF64 28209fe5
	mov      r4, r0                   ; 0238DF68 0040a0e1
	ldr      r5, [r2, #8]             ; 0238DF6C 085092e5
	ldr      r0, [pc, #0x20]          ; 0238DF70 20009fe5
	mov      r1, r6                   ; 0238DF74 0610a0e1
	str      r6, [r2, #8]             ; 0238DF78 086082e5
	bl       Sub_02384C08             ; 0238DF7C 21dbffeb
	mov      r0, r4                   ; 0238DF80 0400a0e1
	bl       OsRestoreIrq             ; 0238DF84 1ae2ffeb
	mov      r0, r5                   ; 0238DF88 0500a0e1
	pop      {r4, r5, r6, lr}         ; 0238DF8C 7040bde8
	bx       lr                       ; 0238DF90 1eff2fe1
	.word    0x03809D60          ; 0238DF94
	.word    0x03809D80          ; 0238DF98


Arm7Sub_0238DF9C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0238DF9C, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0238DF9C 00009fe5
	bx       lr                       ; 0238DFA0 1eff2fe1
	.word    0x02FFFA80          ; 0238DFA4


Sub_0238DFA8::
; Leaf function (calls nothing)
; arm at 0x0238DFA8, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x1c]          ; 0238DFA8 1c209fe5
	mov      r0, #0                   ; 0238DFAC 0000a0e3
	mvn      r1, #2                   ; 0238DFB0 0210e0e3
	str      r1, [r2, #0xc]           ; 0238DFB4 0c1082e5
	str      r0, [r2, #0x10]          ; 0238DFB8 100082e5
	str      r0, [r2, #0x1c]          ; 0238DFBC 1c0082e5
	str      r0, [r2, #0x18]          ; 0238DFC0 180082e5
	str      r0, [r2, #0x14]          ; 0238DFC4 140082e5
	bx       lr                       ; 0238DFC8 1eff2fe1
	.word    0x03809D60          ; 0238DFCC


Sub_0238DFD0::
; Leaf function (calls nothing)
; arm at 0x0238DFD0, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x14]          ; 0238DFD0 14309fe5
	mov      r2, #0x80000000          ; 0238DFD4 0221a0e3
	ldr      r1, [pc, #0x10]          ; 0238DFD8 10109fe5
	ldr      ip, [pc, #0x10]          ; 0238DFDC 10c09fe5
	mov      r0, #0xb                 ; 0238DFE0 0b00a0e3
	str      r2, [r3]                 ; 0238DFE4 002083e5
	bx       ip                       ; 0238DFE8 1cff2fe1
	.word    0x03809D60          ; 0238DFEC
	.word    0x03806AC8          ; 0238DFF0
	.word    0x037FEB74          ; 0238DFF4


Sub_0238DFF8::
; Leaf function (calls nothing)
; arm at 0x0238DFF8, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #0xc]           ; 0238DFF8 0c1090e5
	mov      r2, #0                   ; 0238DFFC 0020a0e3
	bic      r1, r1, #1               ; 0238E000 0110c1e3
	str      r2, [r0]                 ; 0238E004 002080e5
	str      r1, [r0, #0xc]           ; 0238E008 0c1080e5
	str      r2, [r0, #8]             ; 0238E00C 082080e5
	str      r2, [r0, #4]             ; 0238E010 042080e5
	bx       lr                       ; 0238E014 1eff2fe1


Sub_0238E018::
; Leaf function (calls nothing)
; arm at 0x0238E018, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238E018 08402de9
	mov      lr, #0                   ; 0238E01C 00e0a0e3
	str      lr, [r0]                 ; 0238E020 00e080e5
	stmib    r0, {r1, r2}             ; 0238E024 060080e9
	ldr      ip, [sp, #8]             ; 0238E028 08c09de5
	str      r3, [r0, #0xc]           ; 0238E02C 0c3080e5
	str      ip, [r0, #0x10]          ; 0238E030 10c080e5
	pop      {r3, lr}                 ; 0238E034 0840bde8
	bx       lr                       ; 0238E038 1eff2fe1


Sub_0238E03C::
; Contains a loop
; arm at 0x0238E03C, 0xD4 bytes
; calls: OsDisableIrq, Sub_02384B34, OsRestoreIrq, Thunk_02384CB4, Sub_02384C08
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238E03C f8402de9
	mov      r6, r0                   ; 0238E040 0060a0e1
	mov      r4, r1                   ; 0238E044 0140a0e1
	mov      r7, r3                   ; 0238E048 0370a0e1
	cmp      r2, #0                   ; 0238E04C 000052e3
	bne      .loc_0238E094            ; 0238E050 0f00001a
	bl       OsDisableIrq             ; 0238E054 e1e1ffeb
	mov      r5, r0                   ; 0238E058 0050a0e1
	mov      r0, r6                   ; 0238E05C 0600a0e1
	b        .loc_0238E068            ; 0238E060 000000ea
.loc_0238E064:
	mov      r0, r1                   ; 0238E064 0100a0e1
.loc_0238E068:
	ldr      r1, [r0]                 ; 0238E068 001090e5
	cmp      r1, #0                   ; 0238E06C 000051e3
	bne      .loc_0238E064            ; 0238E070 fbffff1a
	str      r4, [r0]                 ; 0238E074 004080e5
	cmp      r0, r6                   ; 0238E078 060050e1
	bne      .loc_0238E088            ; 0238E07C 0100001a
	add      r0, r6, #4               ; 0238E080 040086e2
	bl       Sub_02384B34             ; 0238E084 aadaffeb
.loc_0238E088:
	mov      r0, r5                   ; 0238E088 0500a0e1
	bl       OsRestoreIrq             ; 0238E08C d8e1ffeb
	b        .loc_0238E104            ; 0238E090 1b0000ea
.loc_0238E094:
	ldr      r0, [pc, #0x70]          ; 0238E094 70009fe5
	cmp      r7, #0                   ; 0238E098 000057e3
	ldr      r6, [r0, #4]             ; 0238E09C 046090e5
	mov      r5, #0                   ; 0238E0A0 0050a0e3
	beq      .loc_0238E0C0            ; 0238E0A4 0500000a
	mov      r0, r6                   ; 0238E0A8 0600a0e1
	bl       Thunk_02384CB4           ; 0238E0AC 00dbffeb
	mov      r5, r0                   ; 0238E0B0 0050a0e1
	ldr      r1, [r4, #4]             ; 0238E0B4 041094e5
	mov      r0, r6                   ; 0238E0B8 0600a0e1
	bl       Sub_02384C08             ; 0238E0BC d1daffeb
.loc_0238E0C0:
	ldr      r1, [r4, #0xc]           ; 0238E0C0 0c1094e5
	cmp      r1, #0                   ; 0238E0C4 000051e3
	beq      .loc_0238E0D8            ; 0238E0C8 0200000a
	mov      r0, r4                   ; 0238E0CC 0400a0e1
	mov      lr, pc                   ; 0238E0D0 0fe0a0e1
	bx       r1                       ; 0238E0D4 11ff2fe1
.loc_0238E0D8:
	ldr      r1, [r4, #0x10]          ; 0238E0D8 101094e5
	cmp      r1, #0                   ; 0238E0DC 000051e3
	beq      .loc_0238E0F0            ; 0238E0E0 0200000a
	mov      r0, r4                   ; 0238E0E4 0400a0e1
	mov      lr, pc                   ; 0238E0E8 0fe0a0e1
	bx       r1                       ; 0238E0EC 11ff2fe1
.loc_0238E0F0:
	cmp      r7, #0                   ; 0238E0F0 000057e3
	beq      .loc_0238E104            ; 0238E0F4 0200000a
	mov      r0, r6                   ; 0238E0F8 0600a0e1
	mov      r1, r5                   ; 0238E0FC 0510a0e1
	bl       Sub_02384C08             ; 0238E100 c0daffeb
.loc_0238E104:
	pop      {r3, r4, r5, r6, r7, lr} ; 0238E104 f840bde8
	bx       lr                       ; 0238E108 1eff2fe1
	.word    0x03807C84          ; 0238E10C


Sub_0238E110::
; Contains a loop
; arm at 0x0238E110, 0x68 bytes
; calls: OsDisableIrq, Sub_02384AE0, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238E110 f8402de9
	mov      r4, r0                   ; 0238E114 0040a0e1
	mov      r7, r1                   ; 0238E118 0170a0e1
	mov      r5, #0                   ; 0238E11C 0050a0e3
	bl       OsDisableIrq             ; 0238E120 aee1ffeb
	mov      r6, r0                   ; 0238E124 0060a0e1
	b        .loc_0238E148            ; 0238E128 060000ea
.loc_0238E12C:
	ldr      r5, [r4]                 ; 0238E12C 005094e5
	cmp      r5, #0                   ; 0238E130 000055e3
	bne      .loc_0238E158            ; 0238E134 0700001a
	cmp      r7, #0                   ; 0238E138 000057e3
	beq      .loc_0238E158            ; 0238E13C 0500000a
	add      r0, r4, #4               ; 0238E140 040084e2
	bl       Sub_02384AE0             ; 0238E144 65daffeb
.loc_0238E148:
	ldr      r0, [r4, #0xc]           ; 0238E148 0c0094e5
	lsl      r0, r0, #0x1f            ; 0238E14C 800fa0e1
	lsrs     r0, r0, #0x1f            ; 0238E150 a00fb0e1
	beq      .loc_0238E12C            ; 0238E154 f4ffff0a
.loc_0238E158:
	cmp      r5, #0                   ; 0238E158 000055e3
	ldrne    r0, [r5]                 ; 0238E15C 00009515
	strne    r0, [r4]                 ; 0238E160 00008415
	mov      r0, r6                   ; 0238E164 0600a0e1
	bl       OsRestoreIrq             ; 0238E168 a1e1ffeb
	mov      r0, r5                   ; 0238E16C 0500a0e1
	pop      {r3, r4, r5, r6, r7, lr} ; 0238E170 f840bde8
	bx       lr                       ; 0238E174 1eff2fe1


Sub_0238E178::
; Contains a loop
; arm at 0x0238E178, 0x50 bytes
; calls: Sub_02384C08, Sub_0238E110, Sub_0238E03C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238E178 38402de9
	ldr      r1, [pc, #0x40]          ; 0238E17C 40109fe5
	mov      r5, r0                   ; 0238E180 0050a0e1
	ldr      r0, [r1, #4]             ; 0238E184 040091e5
	mov      r1, #0                   ; 0238E188 0010a0e3
	bl       Sub_02384C08             ; 0238E18C 9ddaffeb
	mov      r4, #1                   ; 0238E190 0140a0e3
.loc_0238E194:
	mov      r0, r5                   ; 0238E194 0500a0e1
	mov      r1, r4                   ; 0238E198 0410a0e1
	bl       Sub_0238E110             ; 0238E19C dbffffeb
	movs     r1, r0                   ; 0238E1A0 0010b0e1
	beq      .loc_0238E1BC            ; 0238E1A4 0400000a
	mov      r0, r5                   ; 0238E1A8 0500a0e1
	mov      r2, r4                   ; 0238E1AC 0420a0e1
	mov      r3, r4                   ; 0238E1B0 0430a0e1
	bl       Sub_0238E03C             ; 0238E1B4 a0ffffeb
	b        .loc_0238E194            ; 0238E1B8 f5ffffea
.loc_0238E1BC:
	pop      {r3, r4, r5, lr}         ; 0238E1BC 3840bde8
	bx       lr                       ; 0238E1C0 1eff2fe1
	.word    0x03807C84          ; 0238E1C4


Card_0238E1C8::
; Contains a loop
; arm at 0x0238E1C8, 0xA4 bytes, class: card
; calls: Sub_02384CBC, Card_0238E26C
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0238E1C8 f0412de9
	mov      r5, r0                   ; 0238E1CC 0050a0e1
	mov      r4, r1                   ; 0238E1D0 0140a0e1
	adds     r1, r5, r4               ; 0238E1D4 041095e0
	beq      .loc_0238E260            ; 0238E1D8 2000000a
	cmp      r5, #0                   ; 0238E1DC 000055e3
	beq      .loc_0238E1E8            ; 0238E1E0 0000000a
	bl       Sub_02384CBC             ; 0238E1E4 b4daffeb
.loc_0238E1E8:
	cmp      r4, #0                   ; 0238E1E8 000054e3
	beq      .loc_0238E23C            ; 0238E1EC 1200000a
	sub      r7, r4, r5               ; 0238E1F0 057044e0
	mov      r4, #0                   ; 0238E1F4 0040a0e3
	mov      r5, #1                   ; 0238E1F8 0150a0e3
	mov      r6, #5                   ; 0238E1FC 0560a0e3
	b        .loc_0238E21C            ; 0238E200 050000ea
.loc_0238E204:
	mov      r8, r7                   ; 0238E204 0780a0e1
	cmp      r7, #5                   ; 0238E208 050057e3
	movge    r8, r6                   ; 0238E20C 0680a0a1
	mov      r0, r8                   ; 0238E210 0800a0e1
	bl       Sub_02384CBC             ; 0238E214 a8daffeb
	sub      r7, r7, r8               ; 0238E218 087047e0
.loc_0238E21C:
	bl       Card_0238E26C            ; 0238E21C 120000eb
	tst      r0, #1                   ; 0238E220 010010e3
	moveq    r0, r5                   ; 0238E224 0500a001
	movne    r0, r4                   ; 0238E228 0400a011
	cmp      r0, #0                   ; 0238E22C 000050e3
	bne      .loc_0238E23C            ; 0238E230 0100001a
	cmp      r7, #0                   ; 0238E234 000057e3
	bgt      .loc_0238E204            ; 0238E238 f1ffffca
.loc_0238E23C:
	bl       Card_0238E26C            ; 0238E23C 0a0000eb
	tst      r0, #1                   ; 0238E240 010010e3
	moveq    r0, #1                   ; 0238E244 0100a003
	movne    r0, #0                   ; 0238E248 0000a013
	cmp      r0, #0                   ; 0238E24C 000050e3
	ldreq    r0, [pc, #0x10]          ; 0238E250 10009f05
	moveq    r1, #4                   ; 0238E254 0410a003
	ldreq    r0, [r0]                 ; 0238E258 00009005
	streq    r1, [r0]                 ; 0238E25C 00108005
.loc_0238E260:
	pop      {r4, r5, r6, r7, r8, lr} ; 0238E260 f041bde8
	bx       lr                       ; 0238E264 1eff2fe1
	.word    0x03809D60          ; 0238E268


Card_0238E26C::
; General logic (not yet identified)
; arm at 0x0238E26C, 0x5C bytes, class: card
; calls: Card_0238E308
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238E26C 38402de9
	ldr      ip, [pc, #0x40]          ; 0238E270 40c09fe5
	mov      r5, #0                   ; 0238E274 0050a0e3
	mov      r4, #1                   ; 0238E278 0140a0e3
	mov      lr, #2                   ; 0238E27C 02e0a0e3
	ldr      r0, [pc, #0x34]          ; 0238E280 34009fe5
	ldr      r3, [pc, #0x34]          ; 0238E284 34309fe5
	mov      r1, r5                   ; 0238E288 0510a0e1
	mov      r2, r4                   ; 0238E28C 0420a0e1
	str      lr, [ip, #4]             ; 0238E290 04e08ce5
	bl       Card_0238E308            ; 0238E294 1b0000eb
	ldr      r3, [pc, #0x24]          ; 0238E298 24309fe5
	add      r1, sp, #0               ; 0238E29C 00108de2
	mov      r0, r5                   ; 0238E2A0 0500a0e1
	mov      r2, r4                   ; 0238E2A4 0420a0e1
	bl       Card_0238E308            ; 0238E2A8 160000eb
	ldrb     r0, [sp]                 ; 0238E2AC 0000dde5
	pop      {r3, r4, r5, lr}         ; 0238E2B0 3840bde8
	bx       lr                       ; 0238E2B4 1eff2fe1
	.word    0x0380A260          ; 0238E2B8
	.word    0x038078A6          ; 0238E2BC
	.word    0x038061C8          ; 0238E2C0
	.word    0x03806188          ; 0238E2C4


Card_0238E2C8::
; General logic (not yet identified)
; arm at 0x0238E2C8, 0x40 bytes, class: card
; calls: Card_0238E1C8
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 0238E2C8 10402de9
	mov      r4, #0                   ; 0238E2CC 0040a0e3
	mov      r0, r4                   ; 0238E2D0 0400a0e1
	mov      r1, #0x32                ; 0238E2D4 3210a0e3
	bl       Card_0238E1C8            ; 0238E2D8 baffffeb
	ldr      r0, [pc, #0x20]          ; 0238E2DC 20009fe5
	ldr      r2, [r0]                 ; 0238E2E0 002090e5
	ldr      r0, [r2]                 ; 0238E2E4 000092e5
	cmp      r0, #4                   ; 0238E2E8 040050e3
	moveq    r1, #6                   ; 0238E2EC 0610a003
	moveq    r0, r4                   ; 0238E2F0 0400a001
	streq    r1, [r2]                 ; 0238E2F4 00108205
	movne    r0, #1                   ; 0238E2F8 0100a013
	pop      {r4, lr}                 ; 0238E2FC 1040bde8
	bx       lr                       ; 0238E300 1eff2fe1
	.word    0x03809D60          ; 0238E304


Card_0238E308::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Contains a loop
; arm at 0x0238E308, 0xD4 bytes, class: card
; calls: Timer_0238E414
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238E308 f84f2de9
	ldr      r4, [pc, #0xec]          ; 0238E30C ec409fe5
	ldr      r7, [pc, #0xec]          ; 0238E310 ec709fe5
	ldr      r4, [r4]                 ; 0238E314 004094e5
	ldr      r6, [pc, #0xe8]          ; 0238E318 e8609fe5
	ldr      r4, [r4, #4]             ; 0238E31C 044094e5
	mov      sl, r2                   ; 0238E320 02a0a0e1
	asr      r2, r4, #0x10            ; 0238E324 4428a0e1
	and      r2, r2, #0xff            ; 0238E328 ff2002e2
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r5, [pc, #0xd8]          ; 0238E32C d8509fe5
	stmib    r7, {r0, r1}             ; 0238E330 030087e9
	mov      r8, #1                   ; 0238E334 0180a0e3
	mov      fp, #0                   ; 0238E338 00b0a0e3
	cmp      r2, #0xff                ; 0238E33C ff0052e3
	mov      sb, r3                   ; 0238E340 0390a0e1
	movne    r8, fp                   ; 0238E344 0b80a011
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strh     r6, [r5]                 ; 0238E348 b060c5e1
	add      r4, r6, #2               ; 0238E34C 024086e2
	b        .loc_0238E3E0            ; 0238E350 220000ea
.loc_0238E354:
	ldr      r0, [pc, #0xb4]          ; 0238E354 b4009fe5
	ldr      r0, [r0]                 ; 0238E358 000090e5
	cmp      r0, #0                   ; 0238E35C 000050e3
	cmpne    r8, #0                   ; 0238E360 00005813
	beq      .loc_0238E3A4            ; 0238E364 0e00000a
	bl       Timer_0238E414           ; 0238E368 290000eb
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strh     r4, [r5]                 ; 0238E36C b040c5e1
.loc_0238E370:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldrh     r0, [r5]                 ; 0238E370 b000d5e1
	tst      r0, #0x80                ; 0238E374 800010e3
	bne      .loc_0238E370            ; 0238E378 fcffff1a
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strh     fp, [r5, #2]             ; 0238E37C b2b0c5e1
.loc_0238E380:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldrh     r0, [r5]                 ; 0238E380 b000d5e1
	tst      r0, #0x80                ; 0238E384 800010e3
	bne      .loc_0238E380            ; 0238E388 fcffff1a
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldrh     r0, [r5, #2]             ; 0238E38C b200d5e1
	strh     r0, [sp]                 ; 0238E390 b000cde1
	ldr      r0, [pc, #0x74]          ; 0238E394 74009fe5
	str      fp, [r0]                 ; 0238E398 00b080e5
	bl       Timer_0238E414           ; 0238E39C 1c0000eb
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strh     r6, [r5]                 ; 0238E3A0 b060c5e1
.loc_0238E3A4:
	ldr      r0, [r7]                 ; 0238E3A4 000097e5
	subs     r0, r0, #1               ; 0238E3A8 010050e2
	str      r0, [r7]                 ; 0238E3AC 000087e5
	moveq    r0, #0xa000              ; 0238E3B0 0a0aa003
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strheq   r0, [r5]                 ; 0238E3B4 b000c501
	ldreq    r0, [pc, #0x50]          ; 0238E3B8 50009f05
	moveq    r1, #1                   ; 0238E3BC 0110a003
	streq    r1, [r0]                 ; 0238E3C0 00108005
.loc_0238E3C4:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldrh     r0, [r5]                 ; 0238E3C4 b000d5e1
	tst      r0, #0x80                ; 0238E3C8 800010e3
	bne      .loc_0238E3C4            ; 0238E3CC fcffff1a
	mov      r0, r7                   ; 0238E3D0 0700a0e1
	mov      lr, pc                   ; 0238E3D4 0fe0a0e1
	bx       sb                       ; 0238E3D8 19ff2fe1


Card_0238E3DC::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Leaf function (calls nothing)
; arm at 0x0238E3DC, 0x38 bytes, class: card
; called from 0 known site(s)
	.arm
	sub      sl, sl, #1               ; 0238E3DC 01a04ae2
.loc_0238E3E0:
	cmp      sl, #0                   ; 0238E3E0 00005ae3
	bne      .loc_0238E354            ; 0238E3E4 daffff1a
	ldr      r0, [r7]                 ; 0238E3E8 000097e5
	cmp      r0, #0                   ; 0238E3EC 000050e3
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldreq    r0, [pc, #0x14]          ; 0238E3F0 14009f05
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strheq   fp, [r0]                 ; 0238E3F4 b0b0c001
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238E3F8 f84fbde8
	bx       lr                       ; 0238E3FC 1eff2fe1
	.word    0x03809D60          ; 0238E400
	.word    0x0380A264          ; 0238E404
	.word    0x0000A040          ; 0238E408
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A0          ; 0238E40C
	.word    0x03807BD8          ; 0238E410


Timer_0238E414::
; Uses multiply instructions
; Contains a loop
; arm at 0x0238E414, 0x58 bytes, class: timer
; calls: Thunk_02385DDC, Thunk_023837F8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0238E414 f0412de9
	bl       Thunk_02385DDC           ; 0238E418 6fdeffeb
	mov      r6, #0                   ; 0238E41C 0060a0e3
	ldr      r7, [pc, #0x40]          ; 0238E420 40709fe5
	mov      r8, r0                   ; 0238E424 0080a0e1
	mov      r5, r6                   ; 0238E428 0650a0e1
	mov      r4, #0xfa00              ; 0238E42C fa4ca0e3
.loc_0238E430:
	bl       Thunk_02385DDC           ; 0238E430 69deffeb
	sub      r2, r0, r8               ; 0238E434 082040e0
	umull    r0, r1, r2, r4           ; 0238E438 920481e0
	mla      r1, r2, r5, r1           ; 0238E43C 921521e0
	asr      r2, r2, #0x1f            ; 0238E440 c22fa0e1
	mla      r1, r2, r4, r1           ; 0238E444 921421e0
	mov      r2, r7                   ; 0238E448 0720a0e1
	mov      r3, r6                   ; 0238E44C 0630a0e1
	bl       Thunk_023837F8           ; 0238E450 e8d4ffeb
	cmp      r1, #0                   ; 0238E454 000051e3
	cmpeq    r0, #0x32                ; 0238E458 32005003
	blo      .loc_0238E430            ; 0238E45C f3ffff3a
	pop      {r4, r5, r6, r7, r8, lr} ; 0238E460 f041bde8
	bx       lr                       ; 0238E464 1eff2fe1
	.word    0x000082EA          ; 0238E468


Card_0238E46C::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238E46C, 0x40 bytes, class: card
; called from 0 known site(s)
	.arm
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r1, [pc, #0x34]          ; 0238E46C 34109fe5
	mov      r2, #0                   ; 0238E470 0020a0e3
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strh     r2, [r1]                 ; 0238E474 b020c1e1
	sub      r2, r1, #2               ; 0238E478 022041e2
.loc_0238E47C:
	ldrh     r1, [r2]                 ; 0238E47C b010d2e1
	tst      r1, #0x80                ; 0238E480 800011e3
	bne      .loc_0238E47C            ; 0238E484 fcffff1a
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r2, [pc, #0x18]          ; 0238E488 18209fe5
	ldr      r1, [r0, #8]             ; 0238E48C 081090e5
	ldrh     r2, [r2]                 ; 0238E490 b020d2e1
	strb     r2, [r1]                 ; 0238E494 0020c1e5
	ldr      r1, [r0, #8]             ; 0238E498 081090e5
	add      r1, r1, #1               ; 0238E49C 011081e2
	str      r1, [r0, #8]             ; 0238E4A0 081080e5
	bx       lr                       ; 0238E4A4 1eff2fe1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A2          ; 0238E4A8


Card_0238E4AC::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238E4AC, 0x48 bytes, class: card
; called from 0 known site(s)
	.arm
	push     {r2, r3}                 ; 0238E4AC 0c002de9
	ldr      r1, [r0, #4]             ; 0238E4B0 041090e5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r2, [pc, #0x34]          ; 0238E4B4 34209fe5
	ldrb     r1, [r1]                 ; 0238E4B8 0010d1e5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strh     r1, [r2]                 ; 0238E4BC b010c2e1
	ldr      r1, [r0, #4]             ; 0238E4C0 041090e5
	add      r1, r1, #1               ; 0238E4C4 011081e2
	str      r1, [r0, #4]             ; 0238E4C8 041080e5
	sub      r1, r2, #2               ; 0238E4CC 021042e2
.loc_0238E4D0:
	ldrh     r0, [r1]                 ; 0238E4D0 b000d1e1
	tst      r0, #0x80                ; 0238E4D4 800010e3
	bne      .loc_0238E4D0            ; 0238E4D8 fcffff1a
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [pc, #0xc]           ; 0238E4DC 0c009fe5
	ldrh     r0, [r0]                 ; 0238E4E0 b000d0e1
	strh     r0, [sp]                 ; 0238E4E4 b000cde1
	pop      {r2, r3}                 ; 0238E4E8 0c00bde8
	bx       lr                       ; 0238E4EC 1eff2fe1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A2          ; 0238E4F0


Card_0238E4F4::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238E4F4, 0x64 bytes, class: card
; called from 0 known site(s)
	.arm
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r1, [pc, #0x58]          ; 0238E4F4 58109fe5
	mov      r2, #0                   ; 0238E4F8 0020a0e3
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strh     r2, [r1]                 ; 0238E4FC b020c1e1
	sub      r2, r1, #2               ; 0238E500 022041e2
.loc_0238E504:
	ldrh     r1, [r2]                 ; 0238E504 b010d2e1
	tst      r1, #0x80                ; 0238E508 800011e3
	bne      .loc_0238E504            ; 0238E50C fcffff1a
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r2, [pc, #0x3c]          ; 0238E510 3c209fe5
	ldr      r1, [r0, #4]             ; 0238E514 041090e5
	ldrh     r2, [r2]                 ; 0238E518 b020d2e1
	ldrb     r1, [r1]                 ; 0238E51C 0010d1e5
	and      r2, r2, #0xff            ; 0238E520 ff2002e2
	cmp      r2, r1                   ; 0238E524 010052e1
	beq      .loc_0238E544            ; 0238E528 0500000a
	ldr      r1, [r0]                 ; 0238E52C 001090e5
	mov      r2, #0                   ; 0238E530 0020a0e3
	cmp      r1, #1                   ; 0238E534 010051e3
	movhi    r1, #1                   ; 0238E538 0110a083
	str      r2, [r0, #0xc]           ; 0238E53C 0c2080e5
	strhi    r1, [r0]                 ; 0238E540 00108085
.loc_0238E544:
	ldr      r1, [r0, #4]             ; 0238E544 041090e5
	add      r1, r1, #1               ; 0238E548 011081e2
	str      r1, [r0, #4]             ; 0238E54C 041080e5
	bx       lr                       ; 0238E550 1eff2fe1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A2          ; 0238E554


Card_0238E558::
; General logic (not yet identified)
; arm at 0x0238E558, 0x34 bytes, class: card
; calls: Card_0238E308
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 0238E558 08402de9
	ldr      ip, [pc, #0x1c]          ; 0238E55C 1cc09fe5
	mov      r2, #1                   ; 0238E560 0120a0e3
	ldr      r0, [pc, #0x18]          ; 0238E564 18009fe5
	ldr      r3, [pc, #0x18]          ; 0238E568 18309fe5
	mov      r1, #0                   ; 0238E56C 0010a0e3
	str      r2, [ip, #4]             ; 0238E570 04208ce5
	bl       Card_0238E308            ; 0238E574 63ffffeb
	pop      {r3, lr}                 ; 0238E578 0840bde8
	bx       lr                       ; 0238E57C 1eff2fe1
	.word    0x0380A260          ; 0238E580
	.word    0x038078A5          ; 0238E584
	.word    0x038061C8          ; 0238E588


Card_0238E58C::
; General logic (not yet identified)
; arm at 0x0238E58C, 0x94 bytes, class: card
; calls: Card_0238E308
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 0238E58C 08402de9
	ldr      r2, [pc, #0x80]          ; 0238E590 80209fe5
	ldr      r2, [r2]                 ; 0238E594 002092e5
	ldr      r2, [r2, #0x28]          ; 0238E598 282092e5
	cmp      r2, #1                   ; 0238E59C 010052e3
	beq      .loc_0238E5D0            ; 0238E5A0 0a00000a
	cmp      r2, #2                   ; 0238E5A4 020052e3
	beq      .loc_0238E5E8            ; 0238E5A8 0e00000a
	cmp      r2, #3                   ; 0238E5AC 030052e3
	lsreq    r3, r0, #8               ; 0238E5B0 2034a001
	andeq    r3, r3, #0xff00          ; 0238E5B4 ff3c0302
	andeq    ip, r0, #0xff00          ; 0238E5B8 ffcc0002
	orreq    r1, r1, r3               ; 0238E5BC 03108101
	orreq    r1, r1, ip, lsl #8       ; 0238E5C0 0c148101
	orreq    r0, r1, r0, lsl #24      ; 0238E5C4 000c8101
	streq    r0, [sp]                 ; 0238E5C8 00008d05
	b        .loc_0238E5FC            ; 0238E5CC 0a0000ea
.loc_0238E5D0:
	lsr      r3, r0, #5               ; 0238E5D0 a032a0e1
	and      r3, r3, #8               ; 0238E5D4 083003e2
	lsl      ip, r0, #0x18            ; 0238E5D8 00cca0e1
	orr      r0, r1, r3               ; 0238E5DC 030081e1
	orr      r0, r0, ip, lsr #16      ; 0238E5E0 2c0880e1
	b        .loc_0238E5F8            ; 0238E5E4 030000ea
.loc_0238E5E8:
	and      r3, r0, #0xff00          ; 0238E5E8 ff3c00e2
	lsl      ip, r0, #0x18            ; 0238E5EC 00cca0e1
	orr      r0, r1, r3               ; 0238E5F0 030081e1
	orr      r0, r0, ip, lsr #8       ; 0238E5F4 2c0480e1
.loc_0238E5F8:
	str      r0, [sp]                 ; 0238E5F8 00008de5
.loc_0238E5FC:
	ldr      r3, [pc, #0x18]          ; 0238E5FC 18309fe5
	add      r0, sp, #0               ; 0238E600 00008de2
	add      r2, r2, #1               ; 0238E604 012082e2
	mov      r1, #0                   ; 0238E608 0010a0e3
	bl       Card_0238E308            ; 0238E60C 3dffffeb
	pop      {r3, lr}                 ; 0238E610 0840bde8
	bx       lr                       ; 0238E614 1eff2fe1
	.word    0x03809D60          ; 0238E618
	.word    0x038061C8          ; 0238E61C


Card_0238E620::
; General logic (not yet identified)
; arm at 0x0238E620, 0x58 bytes, class: card
; calls: Card_0238E26C, Card_0238EA70
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0238E620 10402de9
	ldr      r0, [pc, #0x44]          ; 0238E624 44009fe5
	ldr      r0, [r0]                 ; 0238E628 000090e5
	ldrb     r4, [r0, #0x54]          ; 0238E62C 5440d0e5
	cmp      r4, #0xff                ; 0238E630 ff0054e3
	beq      .loc_0238E668            ; 0238E634 0b00000a
	ldr      r0, [pc, #0x34]          ; 0238E638 34009fe5
	ldr      r0, [r0]                 ; 0238E63C 000090e5
	cmp      r0, #0                   ; 0238E640 000050e3
	bne      .loc_0238E668            ; 0238E644 0700001a
	bl       Card_0238E26C            ; 0238E648 07ffffeb
	cmp      r4, r0                   ; 0238E64C 000054e1
	beq      .loc_0238E65C            ; 0238E650 0100000a
	mov      r0, r4                   ; 0238E654 0400a0e1
	bl       Card_0238EA70            ; 0238E658 040100eb
.loc_0238E65C:
	ldr      r0, [pc, #0x10]          ; 0238E65C 10009fe5
	mov      r1, #1                   ; 0238E660 0110a0e3
	str      r1, [r0]                 ; 0238E664 001080e5
.loc_0238E668:
	pop      {r4, lr}                 ; 0238E668 1040bde8
	bx       lr                       ; 0238E66C 1eff2fe1
	.word    0x03809D60          ; 0238E670
	.word    0x0380A260          ; 0238E674


Card_0238E678::
; General logic (not yet identified)
; arm at 0x0238E678, 0x6C bytes, class: card
; calls: Card_0238E2C8, Card_0238E58C, Card_0238E308
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238E678 70402de9
	mov      r6, r0                   ; 0238E67C 0060a0e1
	mov      r5, r1                   ; 0238E680 0150a0e1
	mov      r4, r2                   ; 0238E684 0240a0e1
	bl       Card_0238E2C8            ; 0238E688 0effffeb
	cmp      r0, #0                   ; 0238E68C 000050e3
	beq      .loc_0238E6D0            ; 0238E690 0e00000a
	ldr      r0, [pc, #0x3c]          ; 0238E694 3c009fe5
	ldr      r2, [pc, #0x3c]          ; 0238E698 3c209fe5
	ldr      r1, [r0]                 ; 0238E69C 001090e5
	mov      r0, r6                   ; 0238E6A0 0600a0e1
	ldr      r3, [r1, #0x28]          ; 0238E6A4 283091e5
	mov      r1, #3                   ; 0238E6A8 0310a0e3
	add      r3, r3, #1               ; 0238E6AC 013083e2
	add      r3, r3, r4               ; 0238E6B0 043083e0
	str      r3, [r2, #4]             ; 0238E6B4 043082e5
	bl       Card_0238E58C            ; 0238E6B8 b3ffffeb
	ldr      r3, [pc, #0x1c]          ; 0238E6BC 1c309fe5
	mov      r1, r5                   ; 0238E6C0 0510a0e1
	mov      r2, r4                   ; 0238E6C4 0420a0e1
	mov      r0, #0                   ; 0238E6C8 0000a0e3
	bl       Card_0238E308            ; 0238E6CC 0dffffeb
.loc_0238E6D0:
	pop      {r4, r5, r6, lr}         ; 0238E6D0 7040bde8
	bx       lr                       ; 0238E6D4 1eff2fe1
	.word    0x03809D60          ; 0238E6D8
	.word    0x0380A260          ; 0238E6DC
	.word    0x03806188          ; 0238E6E0


Sub_0238E6E4::
; Contains a loop
; arm at 0x0238E6E4, 0xB8 bytes
; calls: Card_0238E2C8, Card_0238E558, Card_0238E58C, Card_0238E308, Card_0238E1C8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238E6E4 f84f2de9
	mov      sl, r0                   ; 0238E6E8 00a0a0e1
	mov      sb, r1                   ; 0238E6EC 0190a0e1
	mov      r8, r2                   ; 0238E6F0 0280a0e1
	bl       Card_0238E2C8            ; 0238E6F4 f3feffeb
	cmp      r0, #0                   ; 0238E6F8 000050e3
	beq      .loc_0238E788            ; 0238E6FC 2100000a
	ldr      r0, [pc, #0x88]          ; 0238E700 88009fe5
	ldr      fp, [pc, #0x88]          ; 0238E704 88b09fe5
	ldr      r5, [r0]                 ; 0238E708 005090e5
	ldr      r6, [r5, #0x24]          ; 0238E70C 246095e5
	sub      r4, r6, #1               ; 0238E710 014046e2
	b        .loc_0238E780            ; 0238E714 190000ea
.loc_0238E718:
	and      r0, sl, r4               ; 0238E718 04000ae0
	sub      r7, r6, r0               ; 0238E71C 007046e0
	cmp      r7, r8                   ; 0238E720 080057e1
	movhi    r7, r8                   ; 0238E724 0870a081
	bl       Card_0238E558            ; 0238E728 8affffeb
	ldr      r1, [r5, #0x28]          ; 0238E72C 281095e5
	mov      r0, sl                   ; 0238E730 0a00a0e1
	add      r1, r1, #1               ; 0238E734 011081e2
	add      r1, r1, r7               ; 0238E738 071081e0
	str      r1, [fp, #4]             ; 0238E73C 04108be5
	mov      r1, #2                   ; 0238E740 0210a0e3
	bl       Card_0238E58C            ; 0238E744 90ffffeb
	ldr      r3, [pc, #0x48]          ; 0238E748 48309fe5
	mov      r0, sb                   ; 0238E74C 0900a0e1
	mov      r1, #0                   ; 0238E750 0010a0e3
	mov      r2, r7                   ; 0238E754 0720a0e1
	bl       Card_0238E308            ; 0238E758 eafeffeb
	ldr      r0, [r5, #0x2c]          ; 0238E75C 2c0095e5
	mov      r1, #0                   ; 0238E760 0010a0e3
	bl       Card_0238E1C8            ; 0238E764 97feffeb
	ldr      r0, [r5]                 ; 0238E768 000095e5
	cmp      r0, #0                   ; 0238E76C 000050e3
	bne      .loc_0238E788            ; 0238E770 0400001a
	add      sb, sb, r7               ; 0238E774 079089e0
	add      sl, sl, r7               ; 0238E778 07a08ae0
	sub      r8, r8, r7               ; 0238E77C 078048e0
.loc_0238E780:
	cmp      r8, #0                   ; 0238E780 000058e3
	bne      .loc_0238E718            ; 0238E784 e3ffff1a
.loc_0238E788:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238E788 f84fbde8
	bx       lr                       ; 0238E78C 1eff2fe1
	.word    0x03809D60          ; 0238E790
	.word    0x0380A260          ; 0238E794
	.word    0x038061C8          ; 0238E798


Sub_0238E79C::
; Contains a loop
; arm at 0x0238E79C, 0xB8 bytes
; calls: Card_0238E2C8, Card_0238E558, Card_0238E58C, Card_0238E308, Card_0238E1C8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238E79C f84f2de9
	mov      sl, r0                   ; 0238E7A0 00a0a0e1
	mov      sb, r1                   ; 0238E7A4 0190a0e1
	mov      r8, r2                   ; 0238E7A8 0280a0e1
	bl       Card_0238E2C8            ; 0238E7AC c5feffeb
	cmp      r0, #0                   ; 0238E7B0 000050e3
	beq      .loc_0238E840            ; 0238E7B4 2100000a
	ldr      r0, [pc, #0x88]          ; 0238E7B8 88009fe5
	ldr      fp, [pc, #0x88]          ; 0238E7BC 88b09fe5
	ldr      r5, [r0]                 ; 0238E7C0 005090e5
	ldr      r6, [r5, #0x24]          ; 0238E7C4 246095e5
	sub      r4, r6, #1               ; 0238E7C8 014046e2
	b        .loc_0238E838            ; 0238E7CC 190000ea
.loc_0238E7D0:
	and      r0, sl, r4               ; 0238E7D0 04000ae0
	sub      r7, r6, r0               ; 0238E7D4 007046e0
	cmp      r7, r8                   ; 0238E7D8 080057e1
	movhi    r7, r8                   ; 0238E7DC 0870a081
	bl       Card_0238E558            ; 0238E7E0 5cffffeb
	ldr      r1, [r5, #0x28]          ; 0238E7E4 281095e5
	mov      r0, sl                   ; 0238E7E8 0a00a0e1
	add      r1, r1, #1               ; 0238E7EC 011081e2
	add      r1, r1, r7               ; 0238E7F0 071081e0
	str      r1, [fp, #4]             ; 0238E7F4 04108be5
	mov      r1, #0xa                 ; 0238E7F8 0a10a0e3
	bl       Card_0238E58C            ; 0238E7FC 62ffffeb
	ldr      r3, [pc, #0x48]          ; 0238E800 48309fe5
	mov      r0, sb                   ; 0238E804 0900a0e1
	mov      r1, #0                   ; 0238E808 0010a0e3
	mov      r2, r7                   ; 0238E80C 0720a0e1
	bl       Card_0238E308            ; 0238E810 bcfeffeb
	ldr      r0, [r5, #0x30]          ; 0238E814 300095e5
	ldr      r1, [r5, #0x34]          ; 0238E818 341095e5
	bl       Card_0238E1C8            ; 0238E81C 69feffeb
	ldr      r0, [r5]                 ; 0238E820 000095e5
	cmp      r0, #0                   ; 0238E824 000050e3
	bne      .loc_0238E840            ; 0238E828 0400001a
	add      sb, sb, r7               ; 0238E82C 079089e0
	add      sl, sl, r7               ; 0238E830 07a08ae0
	sub      r8, r8, r7               ; 0238E834 078048e0
.loc_0238E838:
	cmp      r8, #0                   ; 0238E838 000058e3
	bne      .loc_0238E7D0            ; 0238E83C e3ffff1a
.loc_0238E840:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238E840 f84fbde8
	bx       lr                       ; 0238E844 1eff2fe1
	.word    0x03809D60          ; 0238E848
	.word    0x0380A260          ; 0238E84C
	.word    0x038061C8          ; 0238E850


Card_0238E854::
; General logic (not yet identified)
; arm at 0x0238E854, 0x88 bytes, class: card
; calls: Card_0238E2C8, Card_0238E58C, Card_0238E308
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238E854 f8432de9
	mov      r8, r0                   ; 0238E858 0080a0e1
	mov      r7, r1                   ; 0238E85C 0170a0e1
	mov      r6, r2                   ; 0238E860 0260a0e1
	bl       Card_0238E2C8            ; 0238E864 97feffeb
	cmp      r0, #0                   ; 0238E868 000050e3
	beq      .loc_0238E8C8            ; 0238E86C 1500000a
	ldr      r0, [pc, #0x58]          ; 0238E870 58009fe5
	ldr      sb, [pc, #0x58]          ; 0238E874 58909fe5
	ldr      r5, [r0]                 ; 0238E878 005090e5
	mov      r4, #1                   ; 0238E87C 0140a0e3
	str      r4, [sb, #0x10]          ; 0238E880 104089e5
	ldr      r1, [r5, #0x28]          ; 0238E884 281095e5
	mov      r0, r8                   ; 0238E888 0800a0e1
	add      r1, r1, #1               ; 0238E88C 011081e2
	add      r2, r1, r6               ; 0238E890 062081e0
	mov      r1, #3                   ; 0238E894 0310a0e3
	str      r2, [sb, #4]             ; 0238E898 042089e5
	bl       Card_0238E58C            ; 0238E89C 3affffeb
	ldr      r3, [pc, #0x30]          ; 0238E8A0 30309fe5
	mov      r0, r7                   ; 0238E8A4 0700a0e1
	mov      r2, r6                   ; 0238E8A8 0620a0e1
	mov      r1, #0                   ; 0238E8AC 0010a0e3
	bl       Card_0238E308            ; 0238E8B0 94feffeb
	ldr      r0, [r5]                 ; 0238E8B4 000095e5
	cmp      r0, #0                   ; 0238E8B8 000050e3
	ldreq    r0, [sb, #0x10]          ; 0238E8BC 10009905
	cmpeq    r0, #0                   ; 0238E8C0 00005003
	streq    r4, [r5]                 ; 0238E8C4 00408505
.loc_0238E8C8:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238E8C8 f843bde8
	bx       lr                       ; 0238E8CC 1eff2fe1
	.word    0x03809D60          ; 0238E8D0
	.word    0x0380A260          ; 0238E8D4
	.word    0x03806210          ; 0238E8D8


Card_0238E8DC::
; Contains a loop
; arm at 0x0238E8DC, 0x9C bytes, class: card
; calls: Card_0238E2C8, Card_0238E558, Card_0238E58C, Card_0238E1C8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238E8DC f8432de9
	ldr      r2, [pc, #0x88]          ; 0238E8E0 88209fe5
	mov      r7, r0                   ; 0238E8E4 0070a0e1
	ldr      r4, [r2]                 ; 0238E8E8 004092e5
	mov      r6, r1                   ; 0238E8EC 0160a0e1
	ldr      r5, [r4, #0x1c]          ; 0238E8F0 1c5094e5
	orr      r0, r7, r6               ; 0238E8F4 060087e1
	sub      r1, r5, #1               ; 0238E8F8 011045e2
	tst      r1, r0                   ; 0238E8FC 000011e1
	movne    r0, #2                   ; 0238E900 0200a013
	strne    r0, [r4]                 ; 0238E904 00008415
	bne      .loc_0238E968            ; 0238E908 1600001a
	bl       Card_0238E2C8            ; 0238E90C 6dfeffeb
	cmp      r0, #0                   ; 0238E910 000050e3
	beq      .loc_0238E968            ; 0238E914 1300000a
	ldr      r8, [pc, #0x54]          ; 0238E918 54809fe5
	mov      sb, #0xd8                ; 0238E91C d890a0e3
	b        .loc_0238E960            ; 0238E920 0e0000ea
.loc_0238E924:
	bl       Card_0238E558            ; 0238E924 0bffffeb
	ldr      r1, [r4, #0x28]          ; 0238E928 281094e5
	mov      r0, r7                   ; 0238E92C 0700a0e1
	add      r1, r1, #1               ; 0238E930 011081e2
	str      r1, [r8, #4]             ; 0238E934 041088e5
	mov      r1, sb                   ; 0238E938 0910a0e1
	bl       Card_0238E58C            ; 0238E93C 12ffffeb
	ldr      r0, [r4, #0x40]          ; 0238E940 400094e5
	ldr      r1, [r4, #0x44]          ; 0238E944 441094e5
	bl       Card_0238E1C8            ; 0238E948 1efeffeb
	ldr      r0, [r4]                 ; 0238E94C 000094e5
	cmp      r0, #0                   ; 0238E950 000050e3
	bne      .loc_0238E968            ; 0238E954 0300001a
	add      r7, r7, r5               ; 0238E958 057087e0
	sub      r6, r6, r5               ; 0238E95C 056046e0
.loc_0238E960:
	cmp      r6, #0                   ; 0238E960 000056e3
	bne      .loc_0238E924            ; 0238E964 eeffff1a
.loc_0238E968:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238E968 f843bde8
	bx       lr                       ; 0238E96C 1eff2fe1
	.word    0x03809D60          ; 0238E970
	.word    0x0380A260          ; 0238E974


Card_0238E978::
; Contains a loop
; arm at 0x0238E978, 0x9C bytes, class: card
; calls: Card_0238E2C8, Card_0238E558, Card_0238E58C, Card_0238E1C8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238E978 f8432de9
	ldr      r2, [pc, #0x88]          ; 0238E97C 88209fe5
	mov      r7, r0                   ; 0238E980 0070a0e1
	ldr      r4, [r2]                 ; 0238E984 004092e5
	mov      r6, r1                   ; 0238E988 0160a0e1
	ldr      r5, [r4, #0x20]          ; 0238E98C 205094e5
	orr      r0, r7, r6               ; 0238E990 060087e1
	sub      r1, r5, #1               ; 0238E994 011045e2
	tst      r1, r0                   ; 0238E998 000011e1
	movne    r0, #2                   ; 0238E99C 0200a013
	strne    r0, [r4]                 ; 0238E9A0 00008415
	bne      .loc_0238EA04            ; 0238E9A4 1600001a
	bl       Card_0238E2C8            ; 0238E9A8 46feffeb
	cmp      r0, #0                   ; 0238E9AC 000050e3
	beq      .loc_0238EA04            ; 0238E9B0 1300000a
	ldr      r8, [pc, #0x54]          ; 0238E9B4 54809fe5
	mov      sb, #0x20                ; 0238E9B8 2090a0e3
	b        .loc_0238E9FC            ; 0238E9BC 0e0000ea
.loc_0238E9C0:
	bl       Card_0238E558            ; 0238E9C0 e4feffeb
	ldr      r1, [r4, #0x28]          ; 0238E9C4 281094e5
	mov      r0, r7                   ; 0238E9C8 0700a0e1
	add      r1, r1, #1               ; 0238E9CC 011081e2
	str      r1, [r8, #4]             ; 0238E9D0 041088e5
	mov      r1, sb                   ; 0238E9D4 0910a0e1
	bl       Card_0238E58C            ; 0238E9D8 ebfeffeb
	ldr      r0, [r4, #0x48]          ; 0238E9DC 480094e5
	ldr      r1, [r4, #0x4c]          ; 0238E9E0 4c1094e5
	bl       Card_0238E1C8            ; 0238E9E4 f7fdffeb
	ldr      r0, [r4]                 ; 0238E9E8 000094e5
	cmp      r0, #0                   ; 0238E9EC 000050e3
	bne      .loc_0238EA04            ; 0238E9F0 0300001a
	add      r7, r7, r5               ; 0238E9F4 057087e0
	sub      r6, r6, r5               ; 0238E9F8 056046e0
.loc_0238E9FC:
	cmp      r6, #0                   ; 0238E9FC 000056e3
	bne      .loc_0238E9C0            ; 0238EA00 eeffff1a
.loc_0238EA04:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0238EA04 f843bde8
	bx       lr                       ; 0238EA08 1eff2fe1
	.word    0x03809D60          ; 0238EA0C
	.word    0x0380A260          ; 0238EA10


Card_0238EA14::
; General logic (not yet identified)
; arm at 0x0238EA14, 0x5C bytes, class: card
; calls: Card_0238E2C8, Card_0238E558, Card_0238E308, Card_0238E1C8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0238EA14 10402de9
	bl       Card_0238E2C8            ; 0238EA18 2afeffeb
	cmp      r0, #0                   ; 0238EA1C 000050e3
	beq      .loc_0238EA58            ; 0238EA20 0c00000a
	ldr      r0, [pc, #0x34]          ; 0238EA24 34009fe5
	ldr      r4, [r0]                 ; 0238EA28 004090e5
	bl       Card_0238E558            ; 0238EA2C c9feffeb
	ldr      r1, [pc, #0x2c]          ; 0238EA30 2c109fe5
	mov      r2, #1                   ; 0238EA34 0120a0e3
	ldr      r0, [pc, #0x28]          ; 0238EA38 28009fe5
	ldr      r3, [pc, #0x28]          ; 0238EA3C 28309fe5
	str      r2, [r1, #4]             ; 0238EA40 042081e5
	mov      r1, #0                   ; 0238EA44 0010a0e3
	bl       Card_0238E308            ; 0238EA48 2efeffeb
	ldr      r0, [r4, #0x38]          ; 0238EA4C 380094e5
	ldr      r1, [r4, #0x3c]          ; 0238EA50 3c1094e5
	bl       Card_0238E1C8            ; 0238EA54 dbfdffeb
.loc_0238EA58:
	pop      {r4, lr}                 ; 0238EA58 1040bde8
	bx       lr                       ; 0238EA5C 1eff2fe1
	.word    0x03809D60          ; 0238EA60
	.word    0x0380A260          ; 0238EA64
	.word    0x038078A4          ; 0238EA68
	.word    0x038061C8          ; 0238EA6C


Card_0238EA70::
; Contains a loop
; arm at 0x0238EA70, 0x98 bytes, class: card
; calls: Card_0238E2C8, Card_0238E558, Card_0238E308, Card_0238E1C8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238EA70 f84f2de9
	mov      r4, r0                   ; 0238EA74 0040a0e1
	bl       Card_0238E2C8            ; 0238EA78 12feffeb
	cmp      r0, #0                   ; 0238EA7C 000050e3
	beq      .loc_0238EAF4            ; 0238EA80 1b00000a
	ldr      r0, [pc, #0x70]          ; 0238EA84 70009fe5
	strb     r4, [sp, #1]             ; 0238EA88 0140cde5
	mov      r1, #1                   ; 0238EA8C 0110a0e3
	ldr      sb, [r0]                 ; 0238EA90 009090e5
	ldr      r5, [pc, #0x64]          ; 0238EA94 64509fe5
	ldr      r4, [pc, #0x64]          ; 0238EA98 64409fe5
	strb     r1, [sp]                 ; 0238EA9C 0010cde5
	mov      sl, #0xa                 ; 0238EAA0 0aa0a0e3
	add      r7, sp, #0               ; 0238EAA4 00708de2
	mov      r8, #2                   ; 0238EAA8 0280a0e3
	mov      r6, #0                   ; 0238EAAC 0060a0e3
	mov      fp, #5                   ; 0238EAB0 05b0a0e3
.loc_0238EAB4:
	bl       Card_0238E558            ; 0238EAB4 a7feffeb
	mov      r0, r7                   ; 0238EAB8 0700a0e1
	mov      r1, r6                   ; 0238EABC 0610a0e1
	str      r8, [r4, #4]             ; 0238EAC0 048084e5
	mov      r2, r8                   ; 0238EAC4 0820a0e1
	mov      r3, r5                   ; 0238EAC8 0530a0e1
	bl       Card_0238E308            ; 0238EACC 0dfeffeb
	mov      r0, fp                   ; 0238EAD0 0b00a0e1
	mov      r1, r6                   ; 0238EAD4 0610a0e1
	bl       Card_0238E1C8            ; 0238EAD8 bafdffeb
	ldr      r0, [sb]                 ; 0238EADC 000099e5
	cmp      r0, #4                   ; 0238EAE0 040050e3
	bne      .loc_0238EAF4            ; 0238EAE4 0200001a
	sub      sl, sl, #1               ; 0238EAE8 01a04ae2
	cmp      sl, #0                   ; 0238EAEC 00005ae3
	bgt      .loc_0238EAB4            ; 0238EAF0 efffffca
.loc_0238EAF4:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238EAF4 f84fbde8
	bx       lr                       ; 0238EAF8 1eff2fe1
	.word    0x03809D60          ; 0238EAFC
	.word    0x038061C8          ; 0238EB00
	.word    0x0380A260          ; 0238EB04


Card_0238EB08::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238EB08, 0x84 bytes, class: card
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238EB08 38402de9
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r3, [pc, #0x70]          ; 0238EB0C 70309fe5
	lsl      r0, r0, #0x18            ; 0238EB10 000ca0e1
	orr      r2, r0, r1, lsr #8       ; 0238EB14 212480e1
	lsl      r1, r1, #0x18            ; 0238EB18 011ca0e1
.loc_0238EB1C:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [r3]                 ; 0238EB1C 000093e5
	tst      r0, #0x80000000          ; 0238EB20 020110e3
	bne      .loc_0238EB1C            ; 0238EB24 fcffff1a
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [pc, #0x58]          ; 0238EB28 58009fe5
	and      ip, r2, #0xff0000        ; 0238EB2C ffc802e2
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldrh     r4, [r0]                 ; 0238EB30 b040d0e1
	and      r3, r1, #0xff0000        ; 0238EB34 ff3801e2
	bic      r4, r4, #0x2000          ; 0238EB38 024ac4e3
	orr      r5, r4, #0xc000          ; 0238EB3C 035984e3
	and      lr, r2, #0xff000000      ; 0238EB40 ffe402e2
	lsr      ip, ip, #8               ; 0238EB44 2cc4a0e1
	and      r4, r2, #0xff00          ; 0238EB48 ff4c02e2
	orr      ip, ip, lr, lsr #24      ; 0238EB4C 2ecc8ce1
	orr      r4, ip, r4, lsl #8       ; 0238EB50 04448ce1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strh     r5, [r0]                 ; 0238EB54 b050c0e1
	orr      r4, r4, r2, lsl #24      ; 0238EB58 024c84e1
	and      ip, r1, #0xff000000      ; 0238EB5C ffc401e2
	lsr      r2, r3, #8               ; 0238EB60 2324a0e1
	and      r3, r1, #0xff00          ; 0238EB64 ff3c01e2
	orr      r2, r2, ip, lsr #24      ; 0238EB68 2c2c82e1
	orr      r2, r2, r3, lsl #8       ; 0238EB6C 032482e1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r4, [r0, #8]             ; 0238EB70 084080e5
	orr      r1, r2, r1, lsl #24      ; 0238EB74 011c82e1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r1, [r0, #0xc]           ; 0238EB78 0c1080e5
	pop      {r3, r4, r5, lr}         ; 0238EB7C 3840bde8
	bx       lr                       ; 0238EB80 1eff2fe1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 0238EB84
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A0          ; 0238EB88


Card_0238EB8C::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands); Game card data
; Contains a loop
; arm at 0x0238EB8C, 0x5C bytes, class: card
; calls: Card_0238EB08
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0238EB8C 10402de9
	mov      r4, #0                   ; 0238EB90 0040a0e3
	mov      r1, r4                   ; 0238EB94 0410a0e1
	mov      r0, #0xb8                ; 0238EB98 b800a0e3
	bl       Card_0238EB08            ; 0238EB9C d9ffffeb
	ldr      r0, [pc, #0x34]          ; 0238EBA0 34009fe5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r1, [pc, #0x34]          ; 0238EBA4 34109fe5
	ldr      r2, [r0]                 ; 0238EBA8 002090e5
	sub      r0, r4, #0x2000          ; 0238EBAC 020a44e2
	bic      r2, r2, #0x7000000       ; 0238EBB0 0724c2e3
	orr      r2, r2, #0xa7000000      ; 0238EBB4 a72482e3
	and      r0, r2, r0               ; 0238EBB8 000002e0
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r0, [r1]                 ; 0238EBBC 000081e5
.loc_0238EBC0:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [r1]                 ; 0238EBC0 000091e5
	tst      r0, #0x800000            ; 0238EBC4 020510e3
	beq      .loc_0238EBC0            ; 0238EBC8 fcffff0a
	; HW: Game card data
	ldr      r0, [pc, #0x10]          ; 0238EBCC 10009fe5
	ldr      r0, [r0]                 ; 0238EBD0 000090e5
	pop      {r4, lr}                 ; 0238EBD4 1040bde8
	bx       lr                       ; 0238EBD8 1eff2fe1
	.word    0x02FFFAE0          ; 0238EBDC
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 0238EBE0
	; HW: Game card data
	.word    0x04100010          ; 0238EBE4


Arm7Sub_0238EBE8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0238EBE8, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc]                 ; 0238EBE8 00c09fe5
	bx       ip                       ; 0238EBEC 1cff2fe1
	.word    0x038068A8          ; 0238EBF0


Sub_0238EBF4::
; Leaf function (calls nothing)
; arm at 0x0238EBF4, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0238EBF4 08009fe5
	mov      r1, #0                   ; 0238EBF8 0010a0e3
	str      r1, [r0]                 ; 0238EBFC 001080e5
	bx       lr                       ; 0238EC00 1eff2fe1
	.word    0x0380A278          ; 0238EC04


Sub_0238EC08::
; General logic (not yet identified)
; arm at 0x0238EC08, 0x178 bytes
; calls: Memcpy_02384440, Sub_023843D4, Card_0238E620, Card_0238EB8C, Card_0238E678, Sub_0238E79C, Sub_0238E6E4, Card_0238E854 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238EC08 70402de9
	ldr      r5, [pc, #0x168]         ; 0238EC0C 68519fe5
	mov      r1, #1                   ; 0238EC10 0110a0e3
	ldr      r3, [r5]                 ; 0238EC14 003095e5
	ldr      r0, [r5, #0x4e8]         ; 0238EC18 e80495e5
	ldr      r2, [r3, #0x58]          ; 0238EC1C 582093e5
	mov      r4, #3                   ; 0238EC20 0340a0e3
	tst      r2, r1, lsl r0           ; 0238EC24 110012e1
	streq    r4, [r3]                 ; 0238EC28 00408305
	beq      .loc_0238ED74            ; 0238EC2C 5000000a
	bl       Memcpy_02384440          ; 0238EC30 02d6ffeb
	lsl      r0, r0, #0x10            ; 0238EC34 0008a0e1
	lsr      r6, r0, #0x10            ; 0238EC38 2068a0e1
	mov      r0, r6                   ; 0238EC3C 0600a0e1
	bl       Sub_023843D4             ; 0238EC40 e3d5ffeb
	ldr      r0, [r5]                 ; 0238EC44 000095e5
	mov      r1, #0                   ; 0238EC48 0010a0e3
	str      r1, [r0]                 ; 0238EC4C 001080e5
	ldr      r0, [r5, #0x4e8]         ; 0238EC50 e80495e5
	cmp      r0, #0xf                 ; 0238EC54 0f0050e3
	bhi      .loc_0238ED5C            ; 0238EC58 3f00008a
	add      r0, pc, r0, lsl #1       ; 0238EC5C 80008fe0
	ldrh     r0, [r0, #4]             ; 0238EC60 b400d0e1
	add      pc, pc, r0               ; 0238EC64 00f08fe0
	.word    0x00F800F8          ; 0238EC68
	.word    0x0024001C          ; 0238EC6C
	.word    0x00F00034          ; 0238EC70
	.word    0x00500038          ; 0238EC74
	.word    0x00800068          ; 0238EC78
	.word    0x009800F0          ; 0238EC7C
	.word    0x00C800C0          ; 0238EC80
	.word    0x00AC00DC          ; 0238EC84
.loc_0238EC88:
	bl       Card_0238E620            ; 0238EC88 64feffeb
	b        .loc_0238ED64            ; 0238EC8C 340000ea
.loc_0238EC90:
	bl       Card_0238EB8C            ; 0238EC90 bdffffeb
	ldr      r1, [r5]                 ; 0238EC94 001095e5
	str      r0, [r1, #8]             ; 0238EC98 080081e5
	b        .loc_0238ED64            ; 0238EC9C 300000ea
.loc_0238ECA0:
	b        .loc_0238ED5C            ; 0238ECA0 2d0000ea
.loc_0238ECA4:
	ldr      r2, [r5]                 ; 0238ECA4 002095e5
	ldr      r0, [r2, #0xc]           ; 0238ECA8 0c0092e5
	ldr      r1, [r2, #0x10]          ; 0238ECAC 101092e5
	ldr      r2, [r2, #0x14]          ; 0238ECB0 142092e5
	bl       Card_0238E678            ; 0238ECB4 6ffeffeb
	b        .loc_0238ED64            ; 0238ECB8 290000ea
.loc_0238ECBC:
	ldr      r2, [r5]                 ; 0238ECBC 002095e5
	ldr      r0, [r2, #0x10]          ; 0238ECC0 100092e5
	ldr      r1, [r2, #0xc]           ; 0238ECC4 0c1092e5
	ldr      r2, [r2, #0x14]          ; 0238ECC8 142092e5
	bl       Sub_0238E79C             ; 0238ECCC b2feffeb
	b        .loc_0238ED64            ; 0238ECD0 230000ea
.loc_0238ECD4:
	ldr      r2, [r5]                 ; 0238ECD4 002095e5
	ldr      r0, [r2, #0x10]          ; 0238ECD8 100092e5
	ldr      r1, [r2, #0xc]           ; 0238ECDC 0c1092e5
	ldr      r2, [r2, #0x14]          ; 0238ECE0 142092e5
	bl       Sub_0238E6E4             ; 0238ECE4 7efeffeb
	b        .loc_0238ED64            ; 0238ECE8 1d0000ea
.loc_0238ECEC:
	ldr      r2, [r5]                 ; 0238ECEC 002095e5
	ldr      r0, [r2, #0x10]          ; 0238ECF0 100092e5
	ldr      r1, [r2, #0xc]           ; 0238ECF4 0c1092e5
	ldr      r2, [r2, #0x14]          ; 0238ECF8 142092e5
	bl       Card_0238E854            ; 0238ECFC d4feffeb
	b        .loc_0238ED64            ; 0238ED00 170000ea
.loc_0238ED04:
	ldr      r1, [r5]                 ; 0238ED04 001095e5
	ldr      r0, [r1, #0x10]          ; 0238ED08 100091e5
	ldr      r1, [r1, #0x14]          ; 0238ED0C 141091e5
	bl       Card_0238E8DC            ; 0238ED10 f1feffeb
	b        .loc_0238ED64            ; 0238ED14 120000ea
.loc_0238ED18:
	ldr      r1, [r5]                 ; 0238ED18 001095e5
	ldr      r0, [r1, #0x10]          ; 0238ED1C 100091e5
	ldr      r1, [r1, #0x14]          ; 0238ED20 141091e5
	bl       Card_0238E978            ; 0238ED24 13ffffeb
	b        .loc_0238ED64            ; 0238ED28 0d0000ea
.loc_0238ED2C:
	bl       Card_0238EA14            ; 0238ED2C 38ffffeb
	b        .loc_0238ED64            ; 0238ED30 0b0000ea
.loc_0238ED34:
	bl       Card_0238E26C            ; 0238ED34 4cfdffeb
	ldr      r1, [r5]                 ; 0238ED38 001095e5
	ldr      r1, [r1, #0x10]          ; 0238ED3C 101091e5
	strb     r0, [r1]                 ; 0238ED40 0000c1e5
	b        .loc_0238ED64            ; 0238ED44 060000ea
.loc_0238ED48:
	ldr      r0, [r5]                 ; 0238ED48 000095e5
	ldr      r0, [r0, #0xc]           ; 0238ED4C 0c0090e5
	ldrb     r0, [r0]                 ; 0238ED50 0000d0e5
	bl       Card_0238EA70            ; 0238ED54 45ffffeb
	b        .loc_0238ED64            ; 0238ED58 010000ea
.loc_0238ED5C:
	ldr      r0, [r5]                 ; 0238ED5C 000095e5
	str      r4, [r0]                 ; 0238ED60 004080e5
.loc_0238ED64:
	mov      r0, r6                   ; 0238ED64 0600a0e1
	bl       Sub_023843F0             ; 0238ED68 a0d5ffeb
	mov      r0, r6                   ; 0238ED6C 0600a0e1
	bl       Sub_023844D8             ; 0238ED70 d8d5ffeb
.loc_0238ED74:
	pop      {r4, r5, r6, lr}         ; 0238ED74 7040bde8
	bx       lr                       ; 0238ED78 1eff2fe1
	.word    0x03809D60          ; 0238ED7C


Ipc_0238ED80::
; Contains a loop
; arm at 0x0238ED80, 0x2C bytes, class: ipc
; calls: Ipc_02386EC8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238ED80 38402de9
	mov      r5, #0xb                 ; 0238ED84 0b50a0e3
	mov      r4, #1                   ; 0238ED88 0140a0e3
.loc_0238ED8C:
	mov      r0, r5                   ; 0238ED8C 0500a0e1
	mov      r1, r4                   ; 0238ED90 0410a0e1
	mov      r2, r4                   ; 0238ED94 0420a0e1
	bl       Ipc_02386EC8             ; 0238ED98 4ae0ffeb
	cmp      r0, #0                   ; 0238ED9C 000050e3
	blt      .loc_0238ED8C            ; 0238EDA0 f9ffffba
	pop      {r3, r4, r5, lr}         ; 0238EDA4 3840bde8
	bx       lr                       ; 0238EDA8 1eff2fe1


Sub_0238EDAC::
; General logic (not yet identified)
; arm at 0x0238EDAC, 0xE0 bytes
; calls: OsHaltForever, Sub_0238E018, Sub_0238E03C
; called from 0 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 0238EDAC 7c402de9
	cmp      r0, #0xb                 ; 0238EDB0 0b0050e3
	mov      r4, #0                   ; 0238EDB4 0040a0e3
	bne      .loc_0238EE78            ; 0238EDB8 2e00001a
	cmp      r2, #0                   ; 0238EDBC 000052e3
	beq      .loc_0238EE78            ; 0238EDC0 2c00000a
	ldr      r5, [pc, #0xb4]          ; 0238EDC4 b4509fe5
	mov      r6, r4                   ; 0238EDC8 0460a0e1
	ldr      r0, [r5]                 ; 0238EDCC 000095e5
	cmp      r0, #0                   ; 0238EDD0 000050e3
	strne    r1, [r5, #0x4e8]         ; 0238EDD4 e8148515
	ldr      r0, [r5, #0x4e8]         ; 0238EDD8 e80495e5
	cmp      r0, #0xf                 ; 0238EDDC 0f0050e3
	bhi      .loc_0238EE30            ; 0238EDE0 1200008a
	add      r0, pc, r0, lsl #1       ; 0238EDE4 80008fe0
	ldrh     r0, [r0, #4]             ; 0238EDE8 b400d0e1
	add      pc, pc, r0               ; 0238EDEC 00f08fe0
	.word    0x003C001C          ; 0238EDF0
	.word    0x00340034          ; 0238EDF4
	.word    0x00340034          ; 0238EDF8
	.word    0x00340034          ; 0238EDFC
	.word    0x00340034          ; 0238EE00
	.word    0x00340034          ; 0238EE04
	.word    0x00340034          ; 0238EE08
	.word    0x00340034          ; 0238EE0C
.loc_0238EE10:
	ldr      r0, [r5]                 ; 0238EE10 000095e5
	cmp      r0, #0x80000000          ; 0238EE14 020150e3
	streq    r4, [r5]                 ; 0238EE18 00408505
	strne    r1, [r5]                 ; 0238EE1C 00108515
	movne    r6, #1                   ; 0238EE20 0160a013
	b        .loc_0238EE34            ; 0238EE24 020000ea
.loc_0238EE28:
	mov      r6, #1                   ; 0238EE28 0160a0e3
	b        .loc_0238EE34            ; 0238EE2C 000000ea
.loc_0238EE30:
	bl       OsHaltForever            ; 0238EE30 acdeffeb
.loc_0238EE34:
	cmp      r6, #0                   ; 0238EE34 000056e3
	beq      .loc_0238EE78            ; 0238EE38 0e00000a
	ldr      r0, [pc, #0x40]          ; 0238EE3C 40009fe5
	ldr      r3, [pc, #0x40]          ; 0238EE40 40309fe5
	str      r0, [sp]                 ; 0238EE44 00008de5
	add      r0, r5, #0xc4            ; 0238EE48 c40085e2
	ldr      r1, [r5, #8]             ; 0238EE4C 081095e5
	mov      r2, r4                   ; 0238EE50 0420a0e1
	add      r0, r0, #0x400           ; 0238EE54 010b80e2
	bl       Sub_0238E018             ; 0238EE58 6efcffeb
	add      r0, r5, #0xd8            ; 0238EE5C d80085e2
	add      r1, r5, #0xc4            ; 0238EE60 c41085e2
	mov      r2, r4                   ; 0238EE64 0420a0e1
	add      r0, r0, #0x400           ; 0238EE68 010b80e2
	add      r1, r1, #0x400           ; 0238EE6C 011b81e2
	mov      r3, #1                   ; 0238EE70 0130a0e3
	bl       Sub_0238E03C             ; 0238EE74 70fcffeb
.loc_0238EE78:
	pop      {r2, r3, r4, r5, r6, lr} ; 0238EE78 7c40bde8
	bx       lr                       ; 0238EE7C 1eff2fe1
	.word    0x03809D60          ; 0238EE80
	.word    0x03806A9C          ; 0238EE84
	.word    0x03806924          ; 0238EE88


Sub_0238EE8C::
; Contains a loop
; arm at 0x0238EE8C, 0x64 bytes
; calls: Thunk_02386D70, Sub_02386EA4, Sub_02386E58
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238EE8C 38402de9
	ldr      r4, [pc, #0x50]          ; 0238EE90 50409fe5
	ldr      r0, [r4, #8]             ; 0238EE94 080094e5
	cmp      r0, #0                   ; 0238EE98 000050e3
	bne      .loc_0238EEE0            ; 0238EE9C 0f00001a
	mov      r0, #1                   ; 0238EEA0 0100a0e3
	str      r0, [r4, #8]             ; 0238EEA4 080084e5
	bl       Thunk_02386D70           ; 0238EEA8 b0dfffeb
	mov      r0, #0                   ; 0238EEAC 0000a0e3
	str      r0, [r4, #0x10]          ; 0238EEB0 100084e5
	str      r0, [r4, #0xc]           ; 0238EEB4 0c0084e5
	mov      r5, #0xe                 ; 0238EEB8 0e50a0e3
	mov      r4, r0                   ; 0238EEBC 0040a0e1
.loc_0238EEC0:
	mov      r0, r5                   ; 0238EEC0 0500a0e1
	mov      r1, r4                   ; 0238EEC4 0410a0e1
	bl       Sub_02386EA4             ; 0238EEC8 f5dfffeb
	cmp      r0, #0                   ; 0238EECC 000050e3
	beq      .loc_0238EEC0            ; 0238EED0 faffff0a
	ldr      r1, [pc, #0x10]          ; 0238EED4 10109fe5
	mov      r0, r5                   ; 0238EED8 0500a0e1
	bl       Sub_02386E58             ; 0238EEDC dddfffeb
.loc_0238EEE0:
	pop      {r3, r4, r5, lr}         ; 0238EEE0 3840bde8
	bx       lr                       ; 0238EEE4 1eff2fe1
	.word    0x0380A27C          ; 0238EEE8
	.word    0x03806C0C          ; 0238EEEC


Sub_0238EEF0::
; General logic (not yet identified)
; arm at 0x0238EEF0, 0x44 bytes
; calls: Sub_023869F0, Sub_0238F66C, OsDisableIrq, Gx3d_02387110, OsRestoreIrq, OsHaltForever
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0238EEF0 10402de9
	and      r0, r1, #0x3f            ; 0238EEF4 3f0001e2
	cmp      r0, #1                   ; 0238EEF8 010050e3
	bne      .loc_0238EF28            ; 0238EEFC 0900001a
	bl       Sub_023869F0             ; 0238EF00 badeffeb
	mov      r0, #0                   ; 0238EF04 0000a0e3
	bl       Sub_0238F66C             ; 0238EF08 d70100eb
	bl       OsDisableIrq             ; 0238EF0C 33deffeb
	mov      r4, r0                   ; 0238EF10 0040a0e1
	bl       Gx3d_02387110            ; 0238EF14 7de0ffeb
	bl       #0x13695e4               ; 0238EF18 b169bfeb
	mov      r0, r4                   ; 0238EF1C 0400a0e1
	bl       OsRestoreIrq             ; 0238EF20 33deffeb
	b        .loc_0238EF28            ; 0238EF24 ffffffea
.loc_0238EF28:
	bl       OsHaltForever            ; 0238EF28 6edeffeb
	pop      {r4, lr}                 ; 0238EF2C 1040bde8
	bx       lr                       ; 0238EF30 1eff2fe1


Arm7Sub_0238EF34::
; General logic (not yet identified)
; arm at 0x0238EF34, 0x48 bytes, class: irq
; calls: Arm7Sub_0238EF7C, Arm7Sub_0238F008
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238EF34 08402de9
	ldr      r0, [pc, #0x34]          ; 0238EF38 34009fe5
	ldr      r0, [r0, #0xc]           ; 0238EF3C 0c0090e5
	cmp      r0, #0                   ; 0238EF40 000050e3
	bne      .loc_0238EF64            ; 0238EF44 0600001a
	ldr      r0, [pc, #0x28]          ; 0238EF48 28009fe5
	ldrb     r0, [r0]                 ; 0238EF4C 0000d0e5
	tst      r0, #0x80                ; 0238EF50 800010e3
	beq      .loc_0238EF60            ; 0238EF54 0100000a
	bl       Arm7Sub_0238EF7C         ; 0238EF58 070000eb
	b        .loc_0238EF64            ; 0238EF5C 000000ea
.loc_0238EF60:
	bl       Arm7Sub_0238F008         ; 0238EF60 280000eb
.loc_0238EF64:
	ldr      r0, [pc, #8]             ; 0238EF64 08009fe5
	ldr      r0, [r0, #0xc]           ; 0238EF68 0c0090e5
	pop      {r3, lr}                 ; 0238EF6C 0840bde8
	bx       lr                       ; 0238EF70 1eff2fe1
	.word    0x0380A27C          ; 0238EF74
	.word    0x02FFFA9F          ; 0238EF78


Arm7Sub_0238EF7C::
; General logic (not yet identified)
; arm at 0x0238EF7C, 0x8C bytes, class: irq
; calls: Memcpy_02384440, Arm7Sub_02384410, Arm7Sub_0238EBE8, Sub_023843F0, Sub_023844D8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238EF7C 38402de9
	mov      r5, #1                   ; 0238EF80 0150a0e3
	bl       Memcpy_02384440          ; 0238EF84 2dd5ffeb
	mov      r4, r0                   ; 0238EF88 0040a0e1
	sub      r0, r5, #4               ; 0238EF8C 040045e2
	cmp      r4, r0                   ; 0238EF90 000054e1
	beq      .loc_0238EFE0            ; 0238EF94 1100000a
	lsl      r0, r4, #0x10            ; 0238EF98 0408a0e1
	lsr      r0, r0, #0x10            ; 0238EF9C 2008a0e1
	bl       Arm7Sub_02384410         ; 0238EFA0 1ad5ffeb
	cmp      r0, #0                   ; 0238EFA4 000050e3
	bne      .loc_0238EFD4            ; 0238EFA8 0900001a
	ldr      r0, [pc, #0x4c]          ; 0238EFAC 4c009fe5
	ldr      r0, [r0]                 ; 0238EFB0 000090e5
	str      r0, [sp]                 ; 0238EFB4 00008de5
	bl       Arm7Sub_0238EBE8         ; 0238EFB8 0affffeb
	ldr      r1, [sp]                 ; 0238EFBC 00109de5
	cmp      r0, r1                   ; 0238EFC0 010050e1
	lsl      r0, r4, #0x10            ; 0238EFC4 0408a0e1
	lsr      r0, r0, #0x10            ; 0238EFC8 2008a0e1
	movne    r5, #0                   ; 0238EFCC 0050a013
	bl       Sub_023843F0             ; 0238EFD0 06d5ffeb
.loc_0238EFD4:
	lsl      r0, r4, #0x10            ; 0238EFD4 0408a0e1
	lsr      r0, r0, #0x10            ; 0238EFD8 2008a0e1
	bl       Sub_023844D8             ; 0238EFDC 3dd5ffeb
.loc_0238EFE0:
	ldr      r1, [pc, #0x1c]          ; 0238EFE0 1c109fe5
	mov      r2, #1                   ; 0238EFE4 0120a0e3
	cmp      r5, #0                   ; 0238EFE8 000055e3
	movne    r2, #0                   ; 0238EFEC 0020a013
	str      r2, [r1, #0xc]           ; 0238EFF0 0c2081e5
	mov      r0, r5                   ; 0238EFF4 0500a0e1
	pop      {r3, r4, r5, lr}         ; 0238EFF8 3840bde8
	bx       lr                       ; 0238EFFC 1eff2fe1
	.word    0x02FFFC00          ; 0238F000
	.word    0x0380A27C          ; 0238F004


Arm7Sub_0238F008::
; Accesses hardware: IME/IE/IF interrupt regs
; Leaf function (calls nothing)
; arm at 0x0238F008, 0x2C bytes, class: irq
; called from 1 known site(s)
	.arm
	; HW: IME/IE/IF interrupt regs
	ldr      r0, [pc, #0x1c]          ; 0238F008 1c009fe5
	mov      r2, #1                   ; 0238F00C 0120a0e3
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [r0]                 ; 0238F010 001090e5
	mov      r0, r2                   ; 0238F014 0200a0e1
	tst      r1, #0x100000            ; 0238F018 010611e3
	ldrne    r1, [pc, #0xc]           ; 0238F01C 0c109f15
	movne    r0, #0                   ; 0238F020 0000a013
	strne    r2, [r1, #0xc]           ; 0238F024 0c208115
	bx       lr                       ; 0238F028 1eff2fe1
	; HW: IME/IE/IF interrupt regs
	.word    0x04000214          ; 0238F02C
	.word    0x0380A27C          ; 0238F030


Arm7Sub_0238F034::
; Contains a loop
; arm at 0x0238F034, 0xF0 bytes
; calls: Thunk_0238685C, Arm7Sub_0238EF34, Arm7Sub_0238DF9C, Thunk_023841F0, Ipc_02386EC8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238F034 f8402de9
	ldr      r5, [pc, #0xd8]          ; 0238F038 d8509fe5
	ldr      r0, [r5, #4]             ; 0238F03C 040095e5
	cmp      r0, #0                   ; 0238F040 000050e3
	bne      .loc_0238F110            ; 0238F044 3100001a
	bl       Thunk_0238685C           ; 0238F048 03deffeb
	cmp      r0, #1                   ; 0238F04C 010050e3
	bne      .loc_0238F110            ; 0238F050 2e00001a
	ldr      r4, [pc, #0xc0]          ; 0238F054 c0409fe5
	ldr      r2, [r4, #4]             ; 0238F058 042094e5
	cmn      r2, #1                   ; 0238F05C 010072e3
	ldreq    r0, [pc, #0xb8]          ; 0238F060 b8009f05
	ldreq    r0, [r0]                 ; 0238F064 00009005
	addeq    r0, r0, #0xa             ; 0238F068 0a008002
	streq    r0, [r4, #4]             ; 0238F06C 04008405
	beq      .loc_0238F110            ; 0238F070 2600000a
	ldr      r1, [pc, #0xa4]          ; 0238F074 a4109fe5
	ldr      r0, [r1]                 ; 0238F078 000091e5
	cmp      r0, r2                   ; 0238F07C 020050e1
	blo      .loc_0238F110            ; 0238F080 2200003a
	ldr      r0, [r1]                 ; 0238F084 000091e5
	add      r0, r0, #0xa             ; 0238F088 0a0080e2
	str      r0, [r4, #4]             ; 0238F08C 040084e5
	bl       Arm7Sub_0238EF34         ; 0238F090 a7ffffeb
	cmp      r0, #0                   ; 0238F094 000050e3
	beq      .loc_0238F0C0            ; 0238F098 0800000a
	mov      r0, #1                   ; 0238F09C 0100a0e3
	str      r0, [r5, #4]             ; 0238F0A0 040085e5
	bl       Arm7Sub_0238DF9C         ; 0238F0A4 bcfbffeb
	ldr      r0, [r0, #0xc]           ; 0238F0A8 0c0090e5
	cmp      r0, #0                   ; 0238F0AC 000050e3
	bne      .loc_0238F0C0            ; 0238F0B0 0200001a
	ldr      r0, [r4]                 ; 0238F0B4 000094e5
	cmp      r0, #0                   ; 0238F0B8 000050e3
	bne      .loc_0238F110            ; 0238F0BC 1300001a
.loc_0238F0C0:
	ldr      r0, [pc, #0x50]          ; 0238F0C0 50009fe5
	ldr      r1, [pc, #0x50]          ; 0238F0C4 50109fe5
	ldr      r0, [r0, #4]             ; 0238F0C8 040090e5
	mov      r2, #0                   ; 0238F0CC 0020a0e3
	str      r2, [r1]                 ; 0238F0D0 002081e5
	cmp      r0, #0                   ; 0238F0D4 000050e3
	beq      .loc_0238F110            ; 0238F0D8 0c00000a
	mov      r7, #0x64                ; 0238F0DC 6470a0e3
	mov      r6, #0xe                 ; 0238F0E0 0e60a0e3
	mov      r5, #0x11                ; 0238F0E4 1150a0e3
	mov      r4, r2                   ; 0238F0E8 0240a0e1
	b        .loc_0238F0F8            ; 0238F0EC 010000ea
.loc_0238F0F0:
	mov      r0, r7                   ; 0238F0F0 0700a0e1
	bl       Thunk_023841F0           ; 0238F0F4 3dd4ffeb
.loc_0238F0F8:
	mov      r0, r6                   ; 0238F0F8 0600a0e1
	mov      r1, r5                   ; 0238F0FC 0510a0e1
	mov      r2, r4                   ; 0238F100 0420a0e1
	bl       Ipc_02386EC8             ; 0238F104 6fdfffeb
	cmp      r0, #0                   ; 0238F108 000050e3
	bne      .loc_0238F0F0            ; 0238F10C f7ffff1a
.loc_0238F110:
	pop      {r3, r4, r5, r6, r7, lr} ; 0238F110 f840bde8
	bx       lr                       ; 0238F114 1eff2fe1
	.word    0x0380A27C          ; 0238F118
	.word    0x03807BDC          ; 0238F11C
	.word    0x02FFFC3C          ; 0238F120


GfxMem_0238F124::
; Accesses hardware: Palette RAM
; arm at 0x0238F124, 0x3C bytes, class: gfx_mem
; calls: Thunk_0238F160, Memcpy_02384440
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238F124 08402de9
	ldr      r1, [pc, #0x24]          ; 0238F128 24109fe5
	mov      r3, #0                   ; 0238F12C 0030a0e3
	; HW: Palette RAM
	ldr      r2, [pc, #0x20]          ; 0238F130 20209fe5
	add      r0, sp, #0               ; 0238F134 00008de2
	str      r3, [sp]                 ; 0238F138 00308de5
	bl       Thunk_0238F160           ; 0238F13C 070000eb
	bl       Memcpy_02384440          ; 0238F140 bed4ffeb
	ldr      r1, [pc, #0x10]          ; 0238F144 10109fe5
	strh     r0, [r1, #6]             ; 0238F148 b600c1e1
	pop      {r3, lr}                 ; 0238F14C 0840bde8
	bx       lr                       ; 0238F150 1eff2fe1
	.word    0x0380A294          ; 0238F154
	; HW: Palette RAM
	.word    0x05000001          ; 0238F158
	.word    0x0380A290          ; 0238F15C


Thunk_0238F160::
; Thunk/veneer: forwards control to another routine
; arm at 0x0238F160, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc]                 ; 0238F160 00c09fe5
	bx       ip                       ; 0238F164 1cff2fe1
	.word    0x037FB301          ; 0238F168


Arm7Sub_0238F16C::
; General logic (not yet identified)
; arm at 0x0238F16C, 0x50 bytes
; calls: Arm7Sub_0238F1BC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238F16C 08402de9
	ldr      r2, [pc, #0x3c]          ; 0238F170 3c209fe5
	ldr      r0, [pc, #0x3c]          ; 0238F174 3c009fe5
	ldrh     r1, [r2]                 ; 0238F178 b010d2e1
	cmp      r1, r0                   ; 0238F17C 000051e1
	moveq    r0, #0                   ; 0238F180 0000a003
	beq      .loc_0238F1AC            ; 0238F184 0800000a
	ldrb     r0, [r2, #5]             ; 0238F188 0500d2e5
	lsl      r0, r0, #0x1e            ; 0238F18C 000fa0e1
	lsrs     r0, r0, #0x1f            ; 0238F190 a00fb0e1
	bne      .loc_0238F19C            ; 0238F194 0000001a
	bl       Arm7Sub_0238F1BC         ; 0238F198 070000eb
.loc_0238F19C:
	ldr      r0, [pc, #0x10]          ; 0238F19C 10009fe5
	ldrb     r0, [r0, #5]             ; 0238F1A0 0500d0e5
	lsl      r0, r0, #0x1e            ; 0238F1A4 000fa0e1
	lsr      r0, r0, #0x1f            ; 0238F1A8 a00fa0e1
.loc_0238F1AC:
	pop      {r3, lr}                 ; 0238F1AC 0840bde8
	bx       lr                       ; 0238F1B0 1eff2fe1
	.word    0x02FFFC30          ; 0238F1B4
	.word    0x0000FFFF          ; 0238F1B8


Arm7Sub_0238F1BC::
; General logic (not yet identified)
; arm at 0x0238F1BC, 0x114 bytes
; calls: Arm7Sub_0238F34C, OsRestoreIrq, Arm7Sub_0238F2D0, Memctrl_0238F314, Memctrl_0238F330, Arm7Sub_0238F39C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238F1BC 38402de9
	sub      sp, sp, #0x10            ; 0238F1C0 10d04de2
	ldr      r4, [pc, #0xf8]          ; 0238F1C4 f8409fe5
	mov      r5, #1                   ; 0238F1C8 0150a0e3
	ldrh     r1, [r4]                 ; 0238F1CC b010d4e1
	rsb      r0, r5, #0x10000         ; 0238F1D0 010865e2
	cmp      r1, r0                   ; 0238F1D4 000051e1
	moveq    r0, #0                   ; 0238F1D8 0000a003
	beq      .loc_0238F2B8            ; 0238F1DC 3500000a
	ldrb     r0, [r4, #5]             ; 0238F1E0 0500d4e5
	lsl      r0, r0, #0x1e            ; 0238F1E4 000fa0e1
	lsr      r0, r0, #0x1f            ; 0238F1E8 a00fa0e1
	cmp      r0, #1                   ; 0238F1EC 010050e3
	moveq    r0, #0                   ; 0238F1F0 0000a003
	beq      .loc_0238F2B8            ; 0238F1F4 2f00000a
	ldr      r0, [pc, #0xc8]          ; 0238F1F8 c8009fe5
	add      r1, sp, #8               ; 0238F1FC 08108de2
	ldrh     r0, [r0, #6]             ; 0238F200 b600d0e1
	bl       Arm7Sub_0238F34C         ; 0238F204 500000eb
	cmp      r0, #0                   ; 0238F208 000050e3
	bne      .loc_0238F21C            ; 0238F20C 0200001a
	ldr      r0, [sp, #0xc]           ; 0238F210 0c009de5
	bl       OsRestoreIrq             ; 0238F214 76ddffeb
	b        .loc_0238F2B4            ; 0238F218 250000ea
.loc_0238F21C:
	add      r0, sp, #0               ; 0238F21C 00008de2
	bl       Arm7Sub_0238F2D0         ; 0238F220 2a0000eb
	mov      r0, #0x8000000           ; 0238F224 0203a0e3
	ldrb     r2, [r0, #0xb2]          ; 0238F228 b220d0e5
	cmp      r2, #0x96                ; 0238F22C 960052e3
	bne      .loc_0238F244            ; 0238F230 0300001a
	ldrh     r1, [r4]                 ; 0238F234 b010d4e1
	ldrh     r0, [r0, #0xbe]          ; 0238F238 be0bd0e1
	cmp      r1, r0                   ; 0238F23C 000051e1
	bne      .loc_0238F284            ; 0238F240 0f00001a
.loc_0238F244:
	cmp      r2, #0x96                ; 0238F244 960052e3
	beq      .loc_0238F260            ; 0238F248 0400000a
	ldr      r0, [pc, #0x78]          ; 0238F24C 78009fe5
	ldrh     r1, [r4]                 ; 0238F250 b010d4e1
	ldrh     r0, [r0]                 ; 0238F254 b000d0e1
	cmp      r1, r0                   ; 0238F258 000051e1
	bne      .loc_0238F284            ; 0238F25C 0800001a
.loc_0238F260:
	mov      r0, #0x8000000           ; 0238F260 0203a0e3
	ldr      r1, [r4, #8]             ; 0238F264 081094e5
	ldr      r0, [r0, #0xac]          ; 0238F268 ac0090e5
	cmp      r1, r0                   ; 0238F26C 000051e1
	beq      .loc_0238F294            ; 0238F270 0700000a
	ldrb     r0, [r4, #5]             ; 0238F274 0500d4e5
	lsl      r0, r0, #0x1f            ; 0238F278 800fa0e1
	lsrs     r0, r0, #0x1f            ; 0238F27C a00fb0e1
	beq      .loc_0238F294            ; 0238F280 0300000a
.loc_0238F284:
	ldrb     r0, [r4, #5]             ; 0238F284 0500d4e5
	mov      r5, #0                   ; 0238F288 0050a0e3
	orr      r0, r0, #2               ; 0238F28C 020080e3
	strb     r0, [r4, #5]             ; 0238F290 0500c4e5
.loc_0238F294:
	ldr      r0, [sp]                 ; 0238F294 00009de5
	bl       Memctrl_0238F314         ; 0238F298 1d0000eb
	ldr      r0, [sp, #4]             ; 0238F29C 04009de5
	bl       Memctrl_0238F330         ; 0238F2A0 220000eb
	ldr      r0, [pc, #0x1c]          ; 0238F2A4 1c009fe5
	add      r1, sp, #8               ; 0238F2A8 08108de2
	ldrh     r0, [r0, #6]             ; 0238F2AC b600d0e1
	bl       Arm7Sub_0238F39C         ; 0238F2B0 390000eb
.loc_0238F2B4:
	mov      r0, r5                   ; 0238F2B4 0500a0e1
.loc_0238F2B8:
	add      sp, sp, #0x10            ; 0238F2B8 10d08de2
	pop      {r3, r4, r5, lr}         ; 0238F2BC 3840bde8
	bx       lr                       ; 0238F2C0 1eff2fe1
	.word    0x02FFFC30          ; 0238F2C4
	.word    0x0380A290          ; 0238F2C8
	.word    0x0801FFFE          ; 0238F2CC


Arm7Sub_0238F2D0::
; Accesses hardware: EXMEMCNT
; arm at 0x0238F2D0, 0x44 bytes, class: memctrl
; calls: Memctrl_0238F314, Memctrl_0238F330
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238F2D0 08402de9
	; HW: EXMEMCNT
	ldr      r2, [pc, #0x34]          ; 0238F2D4 34209fe5
	; HW: EXMEMCNT
	ldrh     r1, [r2]                 ; 0238F2D8 b010d2e1
	and      r1, r1, #0xc             ; 0238F2DC 0c1001e2
	asr      r1, r1, #2               ; 0238F2E0 4111a0e1
	str      r1, [r0]                 ; 0238F2E4 001080e5
	; HW: EXMEMCNT
	ldrh     r1, [r2]                 ; 0238F2E8 b010d2e1
	and      r1, r1, #0x10            ; 0238F2EC 101001e2
	asr      r1, r1, #4               ; 0238F2F0 4112a0e1
	str      r1, [r0, #4]             ; 0238F2F4 041080e5
	mov      r0, #3                   ; 0238F2F8 0300a0e3
	bl       Memctrl_0238F314         ; 0238F2FC 040000eb
	mov      r0, #0                   ; 0238F300 0000a0e3
	bl       Memctrl_0238F330         ; 0238F304 090000eb
	pop      {r3, lr}                 ; 0238F308 0840bde8
	bx       lr                       ; 0238F30C 1eff2fe1
	; HW: EXMEMCNT
	.word    0x04000204          ; 0238F310


Memctrl_0238F314::
; Accesses hardware: EXMEMCNT
; Leaf function (calls nothing)
; arm at 0x0238F314, 0x1C bytes, class: memctrl
; called from 2 known site(s)
	.arm
	; HW: EXMEMCNT
	ldr      r2, [pc, #0x10]          ; 0238F314 10209fe5
	; HW: EXMEMCNT
	ldrh     r1, [r2]                 ; 0238F318 b010d2e1
	bic      r1, r1, #0xc             ; 0238F31C 0c10c1e3
	orr      r0, r1, r0, lsl #2       ; 0238F320 000181e1
	; HW: EXMEMCNT
	strh     r0, [r2]                 ; 0238F324 b000c2e1
	bx       lr                       ; 0238F328 1eff2fe1
	; HW: EXMEMCNT
	.word    0x04000204          ; 0238F32C


Memctrl_0238F330::
; Accesses hardware: EXMEMCNT
; Leaf function (calls nothing)
; arm at 0x0238F330, 0x1C bytes, class: memctrl
; called from 2 known site(s)
	.arm
	; HW: EXMEMCNT
	ldr      r2, [pc, #0x10]          ; 0238F330 10209fe5
	; HW: EXMEMCNT
	ldrh     r1, [r2]                 ; 0238F334 b010d2e1
	bic      r1, r1, #0x10            ; 0238F338 1010c1e3
	orr      r0, r1, r0, lsl #4       ; 0238F33C 000281e1
	; HW: EXMEMCNT
	strh     r0, [r2]                 ; 0238F340 b000c2e1
	bx       lr                       ; 0238F344 1eff2fe1
	; HW: EXMEMCNT
	.word    0x04000204          ; 0238F348


Arm7Sub_0238F34C::
; General logic (not yet identified)
; arm at 0x0238F34C, 0x50 bytes
; calls: OsDisableIrq, Thunk_02384438, Sub_023843AC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238F34C 38402de9
	mov      r4, r1                   ; 0238F350 0140a0e1
	mov      r5, r0                   ; 0238F354 0050a0e1
	bl       OsDisableIrq             ; 0238F358 20ddffeb
	str      r0, [r4, #4]             ; 0238F35C 040084e5
	ldr      r0, [pc, #0x30]          ; 0238F360 30009fe5
	bl       Thunk_02384438           ; 0238F364 33d4ffeb
	ands     r0, r0, #0x80            ; 0238F368 800010e2
	str      r0, [r4]                 ; 0238F36C 000084e5
	bne      .loc_0238F384            ; 0238F370 0300001a
	mov      r0, r5                   ; 0238F374 0500a0e1
	bl       Sub_023843AC             ; 0238F378 0bd4ffeb
	cmp      r0, #0                   ; 0238F37C 000050e3
	bne      .loc_0238F38C            ; 0238F380 0100001a
.loc_0238F384:
	mov      r0, #1                   ; 0238F384 0100a0e3
	b        .loc_0238F390            ; 0238F388 000000ea
.loc_0238F38C:
	mov      r0, #0                   ; 0238F38C 0000a0e3
.loc_0238F390:
	pop      {r3, r4, r5, lr}         ; 0238F390 3840bde8
	bx       lr                       ; 0238F394 1eff2fe1
	.word    0x02FFFFE8          ; 0238F398


Arm7Sub_0238F39C::
; General logic (not yet identified)
; arm at 0x0238F39C, 0x28 bytes
; calls: Thunk_023843A0, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0238F39C 10402de9
	mov      r4, r1                   ; 0238F3A0 0140a0e1
	ldr      r1, [r4]                 ; 0238F3A4 001094e5
	cmp      r1, #0                   ; 0238F3A8 000051e3
	bne      .loc_0238F3B4            ; 0238F3AC 0000001a
	bl       Thunk_023843A0           ; 0238F3B0 fad3ffeb
.loc_0238F3B4:
	ldr      r0, [r4, #4]             ; 0238F3B4 040094e5
	bl       OsRestoreIrq             ; 0238F3B8 0dddffeb
	pop      {r4, lr}                 ; 0238F3BC 1040bde8
	bx       lr                       ; 0238F3C0 1eff2fe1


Ipc_0238F3C4::
; Contains a loop
; arm at 0x0238F3C4, 0x40 bytes, class: ipc
; calls: Thunk_023841F0, Ipc_02386EC8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238F3C4 f8402de9
	mov      r7, r0                   ; 0238F3C8 0070a0e1
	mov      r6, #1                   ; 0238F3CC 0160a0e3
	mov      r5, #0xd                 ; 0238F3D0 0d50a0e3
	mov      r4, #0                   ; 0238F3D4 0040a0e3
	b        .loc_0238F3E4            ; 0238F3D8 010000ea
.loc_0238F3DC:
	mov      r0, r6                   ; 0238F3DC 0600a0e1
	bl       Thunk_023841F0           ; 0238F3E0 82d3ffeb
.loc_0238F3E4:
	mov      r0, r5                   ; 0238F3E4 0500a0e1
	mov      r1, r7                   ; 0238F3E8 0710a0e1
	mov      r2, r4                   ; 0238F3EC 0420a0e1
	bl       Ipc_02386EC8             ; 0238F3F0 b4deffeb
	cmp      r0, #0                   ; 0238F3F4 000050e3
	bne      .loc_0238F3DC            ; 0238F3F8 f7ffff1a
	pop      {r3, r4, r5, r6, r7, lr} ; 0238F3FC f840bde8
	bx       lr                       ; 0238F400 1eff2fe1


Sub_0238F404::
; General logic (not yet identified)
; arm at 0x0238F404, 0xA0 bytes
; calls: Timer_02385C50, Irq_02385E78, Sub_02385EC8, GfxMem_0238F124, Memcpy_02384440, Thunk_02386D70, Sub_02386E58, Irq_0238F4A4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238F404 38402de9
	bl       Timer_02385C50           ; 0238F408 10daffeb
	bl       Irq_02385E78             ; 0238F40C 99daffeb
	ldr      r0, [pc, #0x74]          ; 0238F410 74009fe5
	bl       Sub_02385EC8             ; 0238F414 abdaffeb
	ldr      r4, [pc, #0x70]          ; 0238F418 70409fe5
	ldr      r0, [r4, #0x14]          ; 0238F41C 140094e5
	cmp      r0, #0                   ; 0238F420 000050e3
	bne      .loc_0238F484            ; 0238F424 1600001a
	mov      r5, #1                   ; 0238F428 0150a0e3
	str      r5, [r4, #0x14]          ; 0238F42C 145084e5
	bl       GfxMem_0238F124          ; 0238F430 3bffffeb
	bl       Memcpy_02384440          ; 0238F434 01d4ffeb
	sub      r1, r5, #4               ; 0238F438 041045e2
	cmp      r0, r1                   ; 0238F43C 010050e1
	beq      .loc_0238F484            ; 0238F440 0f00000a
	strh     r0, [r4]                 ; 0238F444 b000c4e1
	bl       Thunk_02386D70           ; 0238F448 48deffeb
	mov      r4, #0xd                 ; 0238F44C 0d40a0e3
	ldr      r1, [pc, #0x3c]          ; 0238F450 3c109fe5
	mov      r0, r4                   ; 0238F454 0400a0e1
	bl       Sub_02386E58             ; 0238F458 7edeffeb
	bl       Irq_0238F4A4             ; 0238F45C 100000eb
	ldr      r1, [pc, #0x30]          ; 0238F460 30109fe5
	mov      r0, r4                   ; 0238F464 0400a0e1
	bl       Sub_02386E58             ; 0238F468 7adeffeb
	ldr      r1, [pc, #0x28]          ; 0238F46C 28109fe5
	mov      r0, #0x10                ; 0238F470 1000a0e3
	bl       Sub_02386E58             ; 0238F474 77deffeb
	ldr      r1, [pc, #0x20]          ; 0238F478 20109fe5
	mov      r0, #0x11                ; 0238F47C 1100a0e3
	bl       Sub_02386E58             ; 0238F480 74deffeb
.loc_0238F484:
	pop      {r3, r4, r5, lr}         ; 0238F484 3840bde8
	bx       lr                       ; 0238F488 1eff2fe1
	.word    0x0380A2C8          ; 0238F48C
	.word    0x0380A298          ; 0238F490
	.word    0x03807318          ; 0238F494
	.word    0x03807348          ; 0238F498
	.word    0x03807378          ; 0238F49C
	.word    0x0380762C          ; 0238F4A0


Irq_0238F4A4::
; Accesses hardware: IME/IE/IF interrupt regs; POSTFLG/POWCNT
; Contains a loop
; arm at 0x0238F4A4, 0x158 bytes, class: irq
; calls: Irq_02384014, Thunk_023841F0, Memcpy_02384440, Sub_02384330, Thunk_023843A0, Sub_023844D8, Ipc_0238F3C4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0238F4A4 f0472de9
	ldr      r4, [pc, #0x138]         ; 0238F4A8 38419fe5
	mov      r6, #1                   ; 0238F4AC 0160a0e3
	ldr      r0, [r4, #8]             ; 0238F4B0 080094e5
	cmp      r0, #0                   ; 0238F4B4 000050e3
	bne      .loc_0238F5E0            ; 0238F4B8 4800001a
	; HW: POSTFLG/POWCNT
	ldr      r5, [pc, #0x128]         ; 0238F4BC 28519fe5
	str      r6, [r4, #8]             ; 0238F4C0 086084e5
	; HW: POSTFLG/POWCNT
	ldrh     r0, [r5]                 ; 0238F4C4 b000d5e1
	tst      r0, #1                   ; 0238F4C8 010010e3
	beq      .loc_0238F5E0            ; 0238F4CC 4300000a
	mov      r0, #0x40000             ; 0238F4D0 0107a0e3
	bl       Irq_02384014             ; 0238F4D4 ced2ffeb
	sub      r1, r5, #0xf8            ; 0238F4D8 f81045e2
	ldrh     r7, [r1]                 ; 0238F4DC b070d1e1
	mov      sb, r0                   ; 0238F4E0 0090a0e1
	strh     r6, [r1]                 ; 0238F4E4 b060c1e1
	mov      r5, #0x100               ; 0238F4E8 015ca0e3
	b        .loc_0238F4F8            ; 0238F4EC 010000ea
.loc_0238F4F0:
	mov      r0, r5                   ; 0238F4F0 0500a0e1
	bl       Thunk_023841F0           ; 0238F4F4 3dd3ffeb
.loc_0238F4F8:
	ldr      r0, [r4, #0x28]          ; 0238F4F8 280094e5
	cmp      r0, #1                   ; 0238F4FC 010050e3
	bne      .loc_0238F4F0            ; 0238F500 faffff1a
	ldr      r0, [pc, #0xdc]          ; 0238F504 dc009fe5
	mov      r1, #0x8000000           ; 0238F508 0213a0e3
	ldr      r0, [r0, #0x18]          ; 0238F50C 180090e5
	ldr      r8, [pc, #0xd8]          ; 0238F510 d8809fe5
	add      r6, r1, #4               ; 0238F514 046081e2
	and      r0, r0, r8               ; 0238F518 080000e0
	lsr      r0, r0, #6               ; 0238F51C 2003a0e1
	lsl      r0, r0, #5               ; 0238F520 8002a0e1
	add      sl, r0, #0x2000000       ; 0238F524 02a480e2
	mov      r4, #1                   ; 0238F528 0140a0e3
	bl       Memcpy_02384440          ; 0238F52C c3d3ffeb
	lsl      r0, r0, #0x10            ; 0238F530 0008a0e1
	lsr      r5, r0, #0x10            ; 0238F534 2058a0e1
	mov      r0, r5                   ; 0238F538 0500a0e1
	bl       Sub_02384330             ; 0238F53C 7bd3ffeb
	lsr      ip, r8, #9               ; 0238F540 a8c4a0e1
	mov      r0, #0                   ; 0238F544 0000a0e3
	eor      r3, ip, #3               ; 0238F548 03302ce2
	eor      r8, ip, #0x84            ; 0238F54C 84802ce2
	b        .loc_0238F590            ; 0238F550 0e0000ea
.loc_0238F554:
	mov      lr, ip                   ; 0238F554 0ce0a0e1
	cmp      r0, #0x4c                ; 0238F558 4c0050e3
	moveq    lr, r8                   ; 0238F55C 08e0a001
	beq      .loc_0238F56C            ; 0238F560 0100000a
	cmp      r0, #0x4d                ; 0238F564 4d0050e3
	moveq    lr, r3                   ; 0238F568 03e0a001
.loc_0238F56C:
	add      r1, sl, r0, lsl #1       ; 0238F56C 80108ae0
	lsl      r2, r0, #1               ; 0238F570 8020a0e1
	ldrh     r1, [r1, #4]             ; 0238F574 b410d1e1
	ldrh     r2, [r6, r2]             ; 0238F578 b22096e1
	and      r1, lr, r1               ; 0238F57C 01100ee0
	cmp      r1, r2                   ; 0238F580 020051e1
	movne    r4, #0                   ; 0238F584 0040a013
	bne      .loc_0238F598            ; 0238F588 0200001a
	add      r0, r0, #1               ; 0238F58C 010080e2
.loc_0238F590:
	cmp      r0, #0x4e                ; 0238F590 4e0050e3
	blt      .loc_0238F554            ; 0238F594 eeffffba
.loc_0238F598:
	mov      r0, r5                   ; 0238F598 0500a0e1
	bl       Thunk_023843A0           ; 0238F59C 7fd3ffeb
	mov      r0, r5                   ; 0238F5A0 0500a0e1
	bl       Sub_023844D8             ; 0238F5A4 cbd3ffeb
	ldr      r2, [pc, #0x44]          ; 0238F5A8 44209fe5
	and      r0, r4, #0xff            ; 0238F5AC ff0004e2
	ldrb     r1, [r2, #5]             ; 0238F5B0 0510d2e5
	and      r0, r0, #1               ; 0238F5B4 010000e2
	bic      r1, r1, #1               ; 0238F5B8 0110c1e3
	orr      r1, r1, r0               ; 0238F5BC 001081e1
	mov      r0, #1                   ; 0238F5C0 0100a0e3
	strb     r1, [r2, #5]             ; 0238F5C4 0510c2e5
	bl       Ipc_0238F3C4             ; 0238F5C8 7dffffeb
	; HW: IME/IE/IF interrupt regs
	ldr      r2, [pc, #0x24]          ; 0238F5CC 24209fe5
	mov      r0, sb                   ; 0238F5D0 0900a0e1
	; HW: IME/IE/IF interrupt regs
	ldrh     r1, [r2]                 ; 0238F5D4 b010d2e1
	; HW: IME/IE/IF interrupt regs
	strh     r7, [r2]                 ; 0238F5D8 b070c2e1
	bl       Irq_02384014             ; 0238F5DC 8cd2ffeb
.loc_0238F5E0:
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 0238F5E0 f047bde8
	bx       lr                       ; 0238F5E4 1eff2fe1
	.word    0x0380A298          ; 0238F5E8
	; HW: POSTFLG/POWCNT
	.word    0x04000300          ; 0238F5EC
	.word    0x01FFFFC0          ; 0238F5F0
	.word    0x02FFFC30          ; 0238F5F4
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 0238F5F8


Sub_0238F5FC::
; General logic (not yet identified)
; arm at 0x0238F5FC, 0x30 bytes
; calls: OsHaltForever
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0238F5FC 08402de9
	and      r0, r1, #0x3f            ; 0238F600 3f0001e2
	cmp      r0, #1                   ; 0238F604 010050e3
	ldreq    r0, [pc, #0x18]          ; 0238F608 18009f05
	moveq    r2, #1                   ; 0238F60C 0120a003
	streq    r1, [r0, #0x18]          ; 0238F610 18108005
	streq    r2, [r0, #0x28]          ; 0238F614 28208005
	beq      .loc_0238F620            ; 0238F618 0000000a
	bl       OsHaltForever            ; 0238F61C b1dcffeb
.loc_0238F620:
	pop      {r3, lr}                 ; 0238F620 0840bde8
	bx       lr                       ; 0238F624 1eff2fe1
	.word    0x0380A298          ; 0238F628


Gx3d_0238F62C::
; General logic (not yet identified)
; arm at 0x0238F62C, 0x30 bytes, class: gx3d
; calls: Sub_0238F66C, Gx3d_02387110, OsHaltForever
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0238F62C 08402de9
	and      r0, r1, #0x3f            ; 0238F630 3f0001e2
	cmp      r0, #2                   ; 0238F634 020050e3
	bne      .loc_0238F650            ; 0238F638 0400001a
	mov      r0, #0                   ; 0238F63C 0000a0e3
	bl       Sub_0238F66C             ; 0238F640 090000eb
	bl       Gx3d_02387110            ; 0238F644 b1deffeb
	bl       #0x13695e4               ; 0238F648 e567bfeb
	b        .loc_0238F650            ; 0238F64C ffffffea
.loc_0238F650:
	bl       OsHaltForever            ; 0238F650 a4dcffeb
	pop      {r3, lr}                 ; 0238F654 0840bde8
	bx       lr                       ; 0238F658 1eff2fe1


Thunk_0238F65C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0238F65C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #4]             ; 0238F65C 04c09fe5
	mov      r0, r1                   ; 0238F660 0100a0e1
	bx       ip                       ; 0238F664 1cff2fe1
	.word    0x03807388          ; 0238F668


Sub_0238F66C::
; Contains a loop
; arm at 0x0238F66C, 0x1F4 bytes
; calls: OsDisableIrq, Thunk_02384438, Sub_023843AC, Sub_02384380, Sub_02386844, Timer_023860DC, OsRestoreIrq, Timer_02385FF8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238F66C f84f2de9
	ldr      r5, [pc, #0x1cc]         ; 0238F670 cc519fe5
	ldr      r4, [pc, #0x1cc]         ; 0238F674 cc419fe5
	movs     r8, r0                   ; 0238F678 0080b0e1
	mov      r6, #0                   ; 0238F67C 0060a0e3
	beq      .loc_0238F6B0            ; 0238F680 0a00000a
	ldr      r0, [r8]                 ; 0238F684 000098e5
	cmp      r0, #0                   ; 0238F688 000050e3
	bne      .loc_0238F6B0            ; 0238F68C 0700001a
	ldr      r1, [r8, #0x44]          ; 0238F690 441098e5
	ldr      r0, [r8, #0x40]          ; 0238F694 400098e5
	add      r1, r1, #1               ; 0238F698 011081e2
	str      r1, [r8, #0x44]          ; 0238F69C 441088e5
	cmp      r0, #0                   ; 0238F6A0 000050e3
	beq      .loc_0238F6B0            ; 0238F6A4 0100000a
	cmp      r1, r0                   ; 0238F6A8 000051e1
	movhi    r8, r6                   ; 0238F6AC 0680a081
.loc_0238F6B0:
	cmp      r8, #0                   ; 0238F6B0 000058e3
	beq      .loc_0238F6C4            ; 0238F6B4 0200000a
	ldr      r0, [r8, #0x3c]          ; 0238F6B8 3c0098e5
	cmp      r0, #0                   ; 0238F6BC 000050e3
	bne      .loc_0238F74C            ; 0238F6C0 2100001a
.loc_0238F6C4:
	bl       OsDisableIrq             ; 0238F6C4 45dcffeb
	ldr      r1, [r4, #4]             ; 0238F6C8 041094e5
	mov      sb, r0                   ; 0238F6CC 0090a0e1
	cmp      r1, #2                   ; 0238F6D0 020051e3
	bne      .loc_0238F738            ; 0238F6D4 1700001a
	ldr      r7, [pc, #0x16c]         ; 0238F6D8 6c719fe5
	mov      sl, #0                   ; 0238F6DC 00a0a0e3
	mov      fp, #1                   ; 0238F6E0 01b0a0e3
	b        .loc_0238F730            ; 0238F6E4 110000ea
.loc_0238F6E8:
	mov      r0, r7                   ; 0238F6E8 0700a0e1
	bl       Thunk_02384438           ; 0238F6EC 51d3ffeb
	ands     r8, r0, #0x80            ; 0238F6F0 808010e2
	bne      .loc_0238F708            ; 0238F6F4 0300001a
	ldrh     r0, [r4]                 ; 0238F6F8 b000d4e1
	bl       Sub_023843AC             ; 0238F6FC 2ad3ffeb
	cmp      r0, #0                   ; 0238F700 000050e3
	bne      .loc_0238F728            ; 0238F704 0700001a
.loc_0238F708:
	str      r6, [r4, #4]             ; 0238F708 046084e5
	mov      sl, fp                   ; 0238F70C 0ba0a0e1
	strh     r6, [r5]                 ; 0238F710 b060c5e1
	cmp      r8, #0                   ; 0238F714 000058e3
	bne      .loc_0238F730            ; 0238F718 0400001a
	ldrh     r0, [r4]                 ; 0238F71C b000d4e1
	bl       Sub_02384380             ; 0238F720 16d3ffeb
	b        .loc_0238F730            ; 0238F724 010000ea
.loc_0238F728:
	ldr      r0, [pc, #0x120]         ; 0238F728 20019fe5
	bl       Sub_02386844             ; 0238F72C 44dcffeb
.loc_0238F730:
	cmp      sl, #0                   ; 0238F730 00005ae3
	beq      .loc_0238F6E8            ; 0238F734 ebffff0a
.loc_0238F738:
	ldr      r0, [pc, #0x114]         ; 0238F738 14019fe5
	bl       Timer_023860DC           ; 0238F73C 66daffeb
	mov      r0, sb                   ; 0238F740 0900a0e1
	bl       OsRestoreIrq             ; 0238F744 2adcffeb
	b        .loc_0238F83C            ; 0238F748 3b0000ea
.loc_0238F74C:
	cmp      r8, #0                   ; 0238F74C 000058e3
	beq      .loc_0238F83C            ; 0238F750 3900000a
	ldr      r0, [pc, #0xf0]          ; 0238F754 f0009fe5
	bl       Thunk_02384438           ; 0238F758 36d3ffeb
	ands     r7, r0, #0x80            ; 0238F75C 807010e2
	bne      .loc_0238F774            ; 0238F760 0300001a
	ldrh     r0, [r4]                 ; 0238F764 b000d4e1
	bl       Sub_023843AC             ; 0238F768 0fd3ffeb
	cmp      r0, #0                   ; 0238F76C 000050e3
	bne      .loc_0238F824            ; 0238F770 2b00001a
.loc_0238F774:
	ldr      r1, [r8]                 ; 0238F774 001098e5
	ldr      r0, [r8, #4]             ; 0238F778 040098e5
	mov      r2, #0                   ; 0238F77C 0020a0e3
	cmp      r1, r0                   ; 0238F780 000051e1
	bne      .loc_0238F7AC            ; 0238F784 0800001a
	str      r6, [r4, #4]             ; 0238F788 046084e5
	strh     r6, [r5]                 ; 0238F78C b060c5e1
	str      r8, [sp]                 ; 0238F790 00808de5
	ldr      r1, [r8, #8]             ; 0238F794 081098e5
	ldr      r0, [pc, #0xb4]          ; 0238F798 b4009fe5
	ldr      r3, [pc, #0xb4]          ; 0238F79C b4309fe5
	bl       Timer_02385FF8           ; 0238F7A0 14daffeb
	str      r6, [r8]                 ; 0238F7A4 006088e5
	b        .loc_0238F810            ; 0238F7A8 180000ea
.loc_0238F7AC:
	tst      r1, #1                   ; 0238F7AC 010011e3
	beq      .loc_0238F7D8            ; 0238F7B0 0800000a
	str      r6, [r4, #4]             ; 0238F7B4 046084e5
	strh     r6, [r5]                 ; 0238F7B8 b060c5e1
	str      r8, [sp]                 ; 0238F7BC 00808de5
	ldr      r1, [r8]                 ; 0238F7C0 001098e5
	ldr      r0, [pc, #0x88]          ; 0238F7C4 88009fe5
	lsr      r1, r1, #1               ; 0238F7C8 a110a0e1
	add      r1, r8, r1, lsl #2       ; 0238F7CC 011188e0
	ldr      r1, [r1, #0x24]          ; 0238F7D0 241091e5
	b        .loc_0238F7FC            ; 0238F7D4 080000ea
.loc_0238F7D8:
	mov      r0, #2                   ; 0238F7D8 0200a0e3
	str      r0, [r4, #4]             ; 0238F7DC 040084e5
	strh     r0, [r5]                 ; 0238F7E0 b000c5e1
	str      r8, [sp]                 ; 0238F7E4 00808de5
	ldr      r1, [r8]                 ; 0238F7E8 001098e5
	ldr      r0, [pc, #0x60]          ; 0238F7EC 60009fe5
	lsr      r1, r1, #1               ; 0238F7F0 a110a0e1
	add      r1, r8, r1, lsl #2       ; 0238F7F4 011188e0
	ldr      r1, [r1, #0xc]           ; 0238F7F8 0c1091e5
.loc_0238F7FC:
	ldr      r3, [pc, #0x54]          ; 0238F7FC 54309fe5
	bl       Timer_02385FF8           ; 0238F800 fcd9ffeb
	ldr      r0, [r8]                 ; 0238F804 000098e5
	add      r0, r0, #1               ; 0238F808 010080e2
	str      r0, [r8]                 ; 0238F80C 000088e5
.loc_0238F810:
	cmp      r7, #0                   ; 0238F810 000057e3
	bne      .loc_0238F83C            ; 0238F814 0800001a
	ldrh     r0, [r4]                 ; 0238F818 b000d4e1
	bl       Sub_02384380             ; 0238F81C d7d2ffeb
	b        .loc_0238F83C            ; 0238F820 050000ea
.loc_0238F824:
	ldr      r0, [pc, #0x28]          ; 0238F824 28009fe5
	ldr      r1, [pc, #0x2c]          ; 0238F828 2c109fe5
	ldr      r3, [pc, #0x24]          ; 0238F82C 24309fe5
	mov      r2, #0                   ; 0238F830 0020a0e3
	str      r8, [sp]                 ; 0238F834 00808de5
	bl       Timer_02385FF8           ; 0238F838 eed9ffeb
.loc_0238F83C:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238F83C f84fbde8
	bx       lr                       ; 0238F840 1eff2fe1
	.word    0x08001000          ; 0238F844
	.word    0x0380A298          ; 0238F848
	.word    0x02FFFFE8          ; 0238F84C
	.word    0x000080E8          ; 0238F850
	.word    0x0380A2C8          ; 0238F854
	.word    0x03807388          ; 0238F858
	.word    0x0000020B          ; 0238F85C


Arm7Sub_0238F860::
; Contains a loop
; arm at 0x0238F860, 0xB0 bytes, class: ipc
; calls: Arm7Sub_0238F16C, Sub_02384CBC, Ipc_02386EC8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238F860 f8402de9
	ldr      r0, [pc, #0x98]          ; 0238F864 98009fe5
	ldr      r3, [r0, #4]             ; 0238F868 043090e5
	cmn      r3, #1                   ; 0238F86C 010073e3
	ldreq    r1, [pc, #0x90]          ; 0238F870 90109f05
	ldreq    r1, [r1]                 ; 0238F874 00109105
	addeq    r1, r1, #0xa             ; 0238F878 0a108102
	streq    r1, [r0, #4]             ; 0238F87C 04108005
	beq      .loc_0238F8FC            ; 0238F880 1d00000a
	ldr      r4, [pc, #0x80]          ; 0238F884 80409fe5
	ldr      r1, [r4, #0x10]          ; 0238F888 101094e5
	cmp      r1, #0                   ; 0238F88C 000051e3
	ldreq    r1, [r4, #0xc]           ; 0238F890 0c109405
	cmpeq    r1, #0                   ; 0238F894 00005103
	bne      .loc_0238F8FC            ; 0238F898 1700001a
	ldr      r2, [pc, #0x64]          ; 0238F89C 64209fe5
	ldr      r1, [r2]                 ; 0238F8A0 001092e5
	cmp      r1, r3                   ; 0238F8A4 030051e1
	blo      .loc_0238F8FC            ; 0238F8A8 1300003a
	ldr      r1, [r2]                 ; 0238F8AC 001092e5
	add      r1, r1, #0xa             ; 0238F8B0 0a1081e2
	str      r1, [r0, #4]             ; 0238F8B4 041080e5
	bl       Arm7Sub_0238F16C         ; 0238F8B8 2bfeffeb
	str      r0, [r4, #0xc]           ; 0238F8BC 0c0084e5
	cmp      r0, #0                   ; 0238F8C0 000050e3
	beq      .loc_0238F8FC            ; 0238F8C4 0c00000a
	mov      r7, #0x64                ; 0238F8C8 6470a0e3
	mov      r6, #0xd                 ; 0238F8CC 0d60a0e3
	mov      r5, #0x11                ; 0238F8D0 1150a0e3
	mov      r4, #0                   ; 0238F8D4 0040a0e3
	b        .loc_0238F8E4            ; 0238F8D8 010000ea
.loc_0238F8DC:
	mov      r0, r7                   ; 0238F8DC 0700a0e1
	bl       Sub_02384CBC             ; 0238F8E0 f5d4ffeb
.loc_0238F8E4:
	mov      r0, r6                   ; 0238F8E4 0600a0e1
	mov      r1, r5                   ; 0238F8E8 0510a0e1
	mov      r2, r4                   ; 0238F8EC 0420a0e1
	bl       Ipc_02386EC8             ; 0238F8F0 74ddffeb
	cmp      r0, #0                   ; 0238F8F4 000050e3
	bne      .loc_0238F8DC            ; 0238F8F8 f7ffff1a
.loc_0238F8FC:
	pop      {r3, r4, r5, r6, r7, lr} ; 0238F8FC f840bde8
	bx       lr                       ; 0238F900 1eff2fe1
	.word    0x03807BE4          ; 0238F904
	.word    0x02FFFC3C          ; 0238F908
	.word    0x0380A298          ; 0238F90C


Memctrl_0238F910::
; Accesses hardware: EXMEMCNT
; Contains a loop
; arm at 0x0238F910, 0x7C bytes, class: memctrl
; calls: Thunk_023841F0, Ipc_02386EC8, OsHaltForever
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238F910 f8402de9
	and      r0, r1, #0x3f            ; 0238F914 3f0001e2
	cmp      r0, #3                   ; 0238F918 030050e3
	bne      .loc_0238F978            ; 0238F91C 1500001a
	; HW: EXMEMCNT
	ldr      r3, [pc, #0x5c]          ; 0238F920 5c309fe5
	ldr      r0, [pc, #0x5c]          ; 0238F924 5c009fe5
	; HW: EXMEMCNT
	ldrh     r2, [r3]                 ; 0238F928 b020d3e1
	and      r0, r1, r0               ; 0238F92C 000001e0
	lsr      r1, r0, #6               ; 0238F930 2013a0e1
	bic      r0, r2, #0x60            ; 0238F934 6000c2e3
	orr      r0, r0, r1, lsl #5       ; 0238F938 810280e1
	; HW: EXMEMCNT
	strh     r0, [r3]                 ; 0238F93C b000c3e1
	mov      r7, #1                   ; 0238F940 0170a0e3
	mov      r6, #0x11                ; 0238F944 1160a0e3
	mov      r5, #0x12                ; 0238F948 1250a0e3
	mov      r4, #0                   ; 0238F94C 0040a0e3
	b        .loc_0238F95C            ; 0238F950 010000ea
.loc_0238F954:
	mov      r0, r7                   ; 0238F954 0700a0e1
	bl       Thunk_023841F0           ; 0238F958 24d2ffeb
.loc_0238F95C:
	mov      r0, r6                   ; 0238F95C 0600a0e1
	mov      r1, r5                   ; 0238F960 0510a0e1
	mov      r2, r4                   ; 0238F964 0420a0e1
	bl       Ipc_02386EC8             ; 0238F968 56ddffeb
	cmp      r0, #0                   ; 0238F96C 000050e3
	bne      .loc_0238F954            ; 0238F970 f7ffff1a
	b        .loc_0238F97C            ; 0238F974 000000ea
.loc_0238F978:
	bl       OsHaltForever            ; 0238F978 dadbffeb
.loc_0238F97C:
	pop      {r3, r4, r5, r6, r7, lr} ; 0238F97C f840bde8
	bx       lr                       ; 0238F980 1eff2fe1
	; HW: EXMEMCNT
	.word    0x04000204          ; 0238F984
	.word    0x01FFFFC0          ; 0238F988

