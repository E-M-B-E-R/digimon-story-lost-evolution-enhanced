; display/display_022542A8.s  0x022542A8-0x022583FC  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Sub_022542A8::
; General logic (not yet identified)
; arm at 0x022542A8, 0xD8 bytes
; calls: Sub_0225BE48, Thunk_0225BA1C, Sub_0225ADC8, Sub_0225AB4C, Memcpy_0225AC24, Sub_0225D0B4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 022542A8 f8432de9
	mov      r8, r0                   ; 022542AC 0080a0e1
	mov      r4, r1                   ; 022542B0 0140a0e1
	mov      r0, #0x20                ; 022542B4 2000a0e3
	mov      r1, #4                   ; 022542B8 0410a0e3
	mov      r7, r2                   ; 022542BC 0270a0e1
	mov      r6, r3                   ; 022542C0 0360a0e1
	bl       Sub_0225BE48             ; 022542C4 df1e00eb
	ldr      sb, [pc, #0xa4]          ; 022542C8 a4909fe5
	ldr      r3, [sp, #0x20]          ; 022542CC 20309de5
	str      r0, [sb]                 ; 022542D0 000089e5
	strb     r8, [r0, #0x1b]          ; 022542D4 1b80c0e5
	ldr      r1, [sb]                 ; 022542D8 001099e5
	mov      r0, r7                   ; 022542DC 0700a0e1
	strb     r4, [r1, #0x19]          ; 022542E0 1940c1e5
	ldr      r2, [sb]                 ; 022542E4 002099e5
	mov      r1, r6                   ; 022542E8 0610a0e1
	strb     r3, [r2, #0x1a]          ; 022542EC 1a30c2e5
	ldr      r2, [sb]                 ; 022542F0 002099e5
	add      r2, r2, #0x10            ; 022542F4 102082e2
	bl       Thunk_0225BA1C           ; 022542F8 c71d00eb
	mov      r5, #0                   ; 022542FC 0050a0e3
	mov      r0, r5                   ; 02254300 0500a0e1
	; ptr 0x022602D4
	ldr      r1, [pc, #0x6c]          ; 02254304 6c109fe5
	mov      r4, #1                   ; 02254308 0140a0e3
	ldrb     r1, [r1, r8]             ; 0225430C 0810d1e7
	mov      r2, r4                   ; 02254310 0420a0e1
	bl       Sub_0225ADC8             ; 02254314 ab1a00eb
	mov      r2, r7                   ; 02254318 0720a0e1
	ldr      r1, [sb]                 ; 0225431C 001099e5
	sub      r7, r4, #2               ; 02254320 027044e2
	str      r0, [r1]                 ; 02254324 000081e5
	ldr      r0, [sb]                 ; 02254328 000099e5
	mov      r1, r7                   ; 0225432C 0710a0e1
	ldr      r0, [r0]                 ; 02254330 000090e5
	ldr      r3, [sp, #0x20]          ; 02254334 20309de5
	add      r3, r6, r3               ; 02254338 033086e0
	bl       Sub_0225AB4C             ; 0225433C 021a00eb
	mov      r1, r7                   ; 02254340 0710a0e1
	mov      r2, r4                   ; 02254344 0420a0e1
	ldr      r0, [sb]                 ; 02254348 000099e5
	ldr      r0, [r0]                 ; 0225434C 000090e5
	bl       Memcpy_0225AC24          ; 02254350 331a00eb
	mov      r0, r5                   ; 02254354 0500a0e1
	mov      r2, r5                   ; 02254358 0520a0e1
	; func pointer
	ldr      r1, [pc, #0x18]          ; 0225435C 18109fe5
	mov      r3, #0x80                ; 02254360 8030a0e3
	bl       Sub_0225D0B4             ; 02254364 522300eb
	ldr      r1, [sb]                 ; 02254368 001099e5
	str      r0, [r1, #0xc]           ; 0225436C 0c0081e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02254370 f883bde8
	.word    0x0226403C          ; 02254374
	.word    0x022602D4          ; 02254378
	; func pointer -> Sub_0225441C
	.word    0x0225441C          ; 0225437C


Sub_02254380::
; General logic (not yet identified)
; arm at 0x02254380, 0x38 bytes
; calls: Thunk_0225D178, Sub_0225A994, Sub_0225BE6C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02254380 10402de9
	ldr      r4, [pc, #0x24]          ; 02254384 24409fe5
	mov      r0, #0                   ; 02254388 0000a0e3
	ldr      r1, [r4]                 ; 0225438C 001094e5
	ldr      r1, [r1, #0xc]           ; 02254390 0c1091e5
	bl       Thunk_0225D178           ; 02254394 772300eb
	ldr      r0, [r4]                 ; 02254398 000094e5
	ldr      r0, [r0]                 ; 0225439C 000090e5
	bl       Sub_0225A994             ; 022543A0 7b1900eb
	ldr      r0, [pc, #8]             ; 022543A4 08009fe5
	bl       Sub_0225BE6C             ; 022543A8 af1e00eb
	pop      {r4, pc}                 ; 022543AC 1080bde8
	.word    0x0226403C          ; 022543B0
	.word    0x0226403C          ; 022543B4


Sub_022543B8::
; Leaf function (calls nothing)
; arm at 0x022543B8, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 022543B8 08009fe5
	ldr      r0, [r0]                 ; 022543BC 000090e5
	ldrb     r0, [r0, #0x1a]          ; 022543C0 1a00d0e5
	bx       lr                       ; 022543C4 1eff2fe1
	.word    0x0226403C          ; 022543C8


Sub_022543CC::
; Leaf function (calls nothing)
; arm at 0x022543CC, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 022543CC 08009fe5
	ldr      r0, [r0]                 ; 022543D0 000090e5
	ldrb     r0, [r0, #0x1d]          ; 022543D4 1d00d0e5
	bx       lr                       ; 022543D8 1eff2fe1
	.word    0x0226403C          ; 022543DC


Thunk_022543E0::
; Thunk/veneer: forwards control to another routine
; arm at 0x022543E0, 0xC bytes
; called from 6 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 022543E0 00c09fe5
	bx       ip                       ; 022543E4 1cff2fe1
	; func pointer -> Sub_0225491C
	.word    0x0225491C          ; 022543E8


Sub_022543EC::
; Leaf function (calls nothing)
; arm at 0x022543EC, 0x18 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 022543EC 0c009fe5
	mov      r1, #0                   ; 022543F0 0010a0e3
	ldr      r0, [r0]                 ; 022543F4 000090e5
	strb     r1, [r0, #0x1e]          ; 022543F8 1e10c0e5
	bx       lr                       ; 022543FC 1eff2fe1
	.word    0x0226403C          ; 02254400


Sub_02254404::
; Leaf function (calls nothing)
; arm at 0x02254404, 0x18 bytes
; called from 8 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02254404 0c009fe5
	mov      r1, #1                   ; 02254408 0110a0e3
	ldr      r0, [r0]                 ; 0225440C 000090e5
	strb     r1, [r0, #0x1e]          ; 02254410 1e10c0e5
	bx       lr                       ; 02254414 1eff2fe1
	.word    0x0226403C          ; 02254418


Sub_0225441C::
; General logic (not yet identified)
; arm at 0x0225441C, 0x16C bytes
; calls: Sub_02254764, Sub_022559E0, Sub_02255A04, Sub_0225C598, Sub_022546D0, Sub_022546FC, Sub_02254588, Sub_022547F8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225441C 70402de9
	ldr      r5, [pc, #0x15c]         ; 02254420 5c519fe5
	mov      r4, #0                   ; 02254424 0040a0e3
	ldr      r0, [r5]                 ; 02254428 000095e5
	strb     r4, [r0, #0x1d]          ; 0225442C 1d40c0e5
	ldr      r1, [r5]                 ; 02254430 001095e5
	ldrb     r0, [r1, #0x1c]          ; 02254434 1c00d1e5
	cmp      r0, #3                   ; 02254438 030050e3
	addls    pc, pc, r0, lsl #2       ; 0225443C 00f18f90
	pop      {r4, r5, r6, pc}         ; 02254440 7080bde8
.loc_02254444:
	b        .loc_02254454            ; 02254444 020000ea
.loc_02254448:
	b        .loc_022544F4            ; 02254448 290000ea
.loc_0225444C:
	b        .loc_022544FC            ; 0225444C 2a0000ea
.loc_02254450:
	b        .loc_02254540            ; 02254450 3a0000ea
.loc_02254454:
	ldrb     r0, [r1, #0x1e]          ; 02254454 1e00d1e5
	cmp      r0, #0                   ; 02254458 000050e3
	popne    {r4, r5, r6, pc}         ; 0225445C 7080bd18
	bl       Sub_02254764             ; 02254460 bf0000eb
	cmp      r0, #4                   ; 02254464 040050e3
	addls    pc, pc, r0, lsl #2       ; 02254468 00f18f90
	pop      {r4, r5, r6, pc}         ; 0225446C 7080bde8
.loc_02254470:
	pop      {r4, r5, r6, pc}         ; 02254470 7080bde8
.loc_02254474:
	b        .loc_02254484            ; 02254474 020000ea
.loc_02254478:
	b        .loc_022544D4            ; 02254478 150000ea
.loc_0225447C:
	b        .loc_022544E0            ; 0225447C 170000ea
.loc_02254480:
	b        .loc_022544EC            ; 02254480 190000ea
.loc_02254484:
	ldr      r0, [r5]                 ; 02254484 000095e5
	ldrb     r0, [r0, #0x1b]          ; 02254488 1b00d0e5
	cmp      r0, #0                   ; 0225448C 000050e3
	popeq    {r4, r5, r6, pc}         ; 02254490 7080bd08
	mov      r0, #0x16                ; 02254494 1600a0e3
	bl       Sub_022559E0             ; 02254498 500500eb
	mov      r0, r4                   ; 0225449C 0400a0e1
	bl       Sub_02255A04             ; 022544A0 570500eb
	ldr      r0, [r5]                 ; 022544A4 000095e5
	mov      r4, #1                   ; 022544A8 0140a0e3
	strb     r4, [r0, #0x1d]          ; 022544AC 1d40c0e5
	ldr      r0, [r5]                 ; 022544B0 000095e5
	add      r0, r0, #0x14            ; 022544B4 140080e2
	bl       Sub_0225C598             ; 022544B8 362000eb
	ldr      r1, [r5]                 ; 022544BC 001095e5
	ldrb     r0, [r1, #0x1a]          ; 022544C0 1a00d1e5
	strb     r0, [r1, #0x18]          ; 022544C4 1800c1e5
	ldr      r0, [r5]                 ; 022544C8 000095e5
	strb     r4, [r0, #0x1c]          ; 022544CC 1c40c0e5
	pop      {r4, r5, r6, pc}         ; 022544D0 7080bde8
.loc_022544D4:
	mov      r0, #2                   ; 022544D4 0200a0e3
	bl       Sub_022546D0             ; 022544D8 7c0000eb
	pop      {r4, r5, r6, pc}         ; 022544DC 7080bde8
.loc_022544E0:
	mov      r0, #3                   ; 022544E0 0300a0e3
	bl       Sub_022546D0             ; 022544E4 790000eb
	pop      {r4, r5, r6, pc}         ; 022544E8 7080bde8
.loc_022544EC:
	bl       Sub_022546FC             ; 022544EC 820000eb
	pop      {r4, r5, r6, pc}         ; 022544F0 7080bde8
.loc_022544F4:
	bl       Sub_02254588             ; 022544F4 230000eb
	pop      {r4, r5, r6, pc}         ; 022544F8 7080bde8
.loc_022544FC:
	mov      r6, #2                   ; 022544FC 0260a0e3
	mov      r0, r6                   ; 02254500 0600a0e1
	bl       Sub_022547F8             ; 02254504 bb0000eb
	cmp      r0, #2                   ; 02254508 020050e3
	beq      .loc_02254528            ; 0225450C 0500000a
	ldr      r0, [r5]                 ; 02254510 000095e5
	mov      r1, #5                   ; 02254514 0510a0e3
	strb     r1, [r0, #0x1d]          ; 02254518 1d10c0e5
	ldr      r0, [r5]                 ; 0225451C 000095e5
	strb     r4, [r0, #0x1c]          ; 02254520 1c40c0e5
	pop      {r4, r5, r6, pc}         ; 02254524 7080bde8
.loc_02254528:
	bl       Sub_02254764             ; 02254528 8d0000eb
	cmp      r0, #2                   ; 0225452C 020050e3
	popne    {r4, r5, r6, pc}         ; 02254530 7080bd18
	mov      r0, r6                   ; 02254534 0600a0e1
	bl       Sub_022546D0             ; 02254538 640000eb
	pop      {r4, r5, r6, pc}         ; 0225453C 7080bde8
.loc_02254540:
	mov      r6, #3                   ; 02254540 0360a0e3
	mov      r0, r6                   ; 02254544 0600a0e1
	bl       Sub_022547F8             ; 02254548 aa0000eb
	cmp      r0, #3                   ; 0225454C 030050e3
	beq      .loc_0225456C            ; 02254550 0500000a
	ldr      r0, [r5]                 ; 02254554 000095e5
	mov      r1, #7                   ; 02254558 0710a0e3
	strb     r1, [r0, #0x1d]          ; 0225455C 1d10c0e5
	ldr      r0, [r5]                 ; 02254560 000095e5
	strb     r4, [r0, #0x1c]          ; 02254564 1c40c0e5
	pop      {r4, r5, r6, pc}         ; 02254568 7080bde8
.loc_0225456C:
	bl       Sub_02254764             ; 0225456C 7c0000eb
	cmp      r0, #3                   ; 02254570 030050e3
	popne    {r4, r5, r6, pc}         ; 02254574 7080bd18
	mov      r0, r6                   ; 02254578 0600a0e1
	bl       Sub_022546D0             ; 0225457C 530000eb
	pop      {r4, r5, r6, pc}         ; 02254580 7080bde8
	.word    0x0226403C          ; 02254584


Sub_02254588::
; General logic (not yet identified)
; arm at 0x02254588, 0xD0 bytes
; calls: Sub_0225C318, Sub_0225C598, Sub_02254658, Sub_0225491C, Sub_02255A48
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02254588 18402de9
	sub      sp, sp, #4               ; 0225458C 04d04de2
	; ptr 0x02260498
	ldr      r0, [pc, #0xb4]          ; 02254590 b4009fe5
	bl       Sub_0225C318             ; 02254594 5f1f00eb
	cmp      r0, #0                   ; 02254598 000050e3
	beq      .loc_02254624            ; 0225459C 2000000a
	add      r0, sp, #0               ; 022545A0 00008de2
	bl       Sub_0225C598             ; 022545A4 fb1f00eb
	ldr      r0, [pc, #0xa0]          ; 022545A8 a0009fe5
	ldrh     r1, [sp]                 ; 022545AC b010dde1
	ldr      r3, [r0]                 ; 022545B0 003090e5
	ldrh     r0, [r3, #0x10]          ; 022545B4 b001d3e1
	sub      r0, r0, #0x1e            ; 022545B8 1e0040e2
	cmp      r1, r0                   ; 022545BC 000051e1
	blt      .loc_02254624            ; 022545C0 170000ba
	ldrh     r1, [sp, #2]             ; 022545C4 b210dde1
	ldrh     r0, [r3, #0x16]          ; 022545C8 b601d3e1
	ldrb     r2, [r3, #0x18]          ; 022545CC 1820d3e5
	sub      r0, r1, r0               ; 022545D0 000041e0
	adds     r4, r2, r0               ; 022545D4 004092e0
	movmi    r4, #0                   ; 022545D8 0040a043
	bmi      .loc_022545FC            ; 022545DC 0600004a
	ldrb     r1, [r3, #0x1b]          ; 022545E0 1b10d3e5
	; ptr 0x022602D7
	ldr      r0, [pc, #0x68]          ; 022545E4 68009fe5
	ldrb     r2, [r3, #0x19]          ; 022545E8 1920d3e5
	ldrb     r0, [r0, r1]             ; 022545EC 0100d0e7
	sub      r0, r2, r0               ; 022545F0 000042e0
	cmp      r4, r0                   ; 022545F4 000054e1
	movge    r4, r0                   ; 022545F8 0040a0a1
.loc_022545FC:
	mov      r0, r4                   ; 022545FC 0400a0e1
	bl       Sub_02254658             ; 02254600 140000eb
	mov      r0, r4                   ; 02254604 0400a0e1
	bl       Sub_0225491C             ; 02254608 c30000eb
	ldr      r0, [pc, #0x3c]          ; 0225460C 3c009fe5
	mov      r1, #2                   ; 02254610 0210a0e3
	ldr      r0, [r0]                 ; 02254614 000090e5
	add      sp, sp, #4               ; 02254618 04d08de2
	strb     r1, [r0, #0x1d]          ; 0225461C 1d10c0e5
	pop      {r3, r4, pc}             ; 02254620 1880bde8
.loc_02254624:
	bl       Sub_02255A48             ; 02254624 070500eb
	ldr      r0, [pc, #0x20]          ; 02254628 20009fe5
	mov      r3, #0                   ; 0225462C 0030a0e3
	ldr      r2, [r0]                 ; 02254630 002090e5
	mov      r1, #3                   ; 02254634 0310a0e3
	strb     r3, [r2, #0x1c]          ; 02254638 1c30c2e5
	ldr      r0, [r0]                 ; 0225463C 000090e5
	strb     r1, [r0, #0x1d]          ; 02254640 1d10c0e5
	add      sp, sp, #4               ; 02254644 04d08de2
	pop      {r3, r4, pc}             ; 02254648 1880bde8
	.word    0x02260498          ; 0225464C
	.word    0x0226403C          ; 02254650
	.word    0x022602D7          ; 02254654


Sub_02254658::
; General logic (not yet identified)
; arm at 0x02254658, 0x78 bytes
; calls: Sub_02255A04, Sub_02255A24
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02254658 10402de9
	ldr      r1, [pc, #0x64]          ; 0225465C 64109fe5
	ldr      r1, [r1]                 ; 02254660 001091e5
	ldrb     r1, [r1, #0x1a]          ; 02254664 1a10d1e5
	subs     r4, r1, r0               ; 02254668 004051e0
	rsbmi    r4, r4, #0               ; 0225466C 00406442
	cmp      r4, #2                   ; 02254670 020054e3
	movlt    r0, #0                   ; 02254674 0000a0b3
	blt      .loc_02254690            ; 02254678 040000ba
	cmp      r4, #6                   ; 0225467C 060054e3
	mov      r0, #0x7f                ; 02254680 7f00a0e3
	bge      .loc_02254690            ; 02254684 010000aa
	rsb      r1, r4, #6               ; 02254688 061064e2
	bl       Math_020012B8            ; 0225468C 09b3f6eb
.loc_02254690:
	bl       Sub_02255A04             ; 02254690 db0400eb
	cmp      r4, #2                   ; 02254694 020054e3
	mvnlt    r1, #0xff                ; 02254698 ff10e0b3
	blt      .loc_022546BC            ; 0225469C 060000ba
	cmp      r4, #6                   ; 022546A0 060054e3
	movge    r1, #0x100               ; 022546A4 011ca0a3
	bge      .loc_022546BC            ; 022546A8 030000aa
	rsb      r1, r4, #6               ; 022546AC 061064e2
	mov      r0, #0x200               ; 022546B0 020ca0e3
	bl       Math_020012B8            ; 022546B4 ffb2f6eb
	sub      r1, r0, #0x100           ; 022546B8 011c40e2
.loc_022546BC:
	ldr      r0, [pc, #8]             ; 022546BC 08009fe5
	bl       Sub_02255A24             ; 022546C0 d70400eb
	pop      {r4, pc}                 ; 022546C4 1080bde8
	.word    0x0226403C          ; 022546C8
	.word    0x0000FFFF          ; 022546CC


Sub_022546D0::
; Leaf function (calls nothing)
; arm at 0x022546D0, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x20]          ; 022546D0 20109fe5
	cmp      r0, #2                   ; 022546D4 020050e3
	ldr      r1, [r1]                 ; 022546D8 001091e5
	strb     r0, [r1, #0x1c]          ; 022546DC 1c00c1e5
	ldr      r0, [pc, #0x10]          ; 022546E0 10009fe5
	moveq    r1, #4                   ; 022546E4 0410a003
	ldr      r0, [r0]                 ; 022546E8 000090e5
	movne    r1, #6                   ; 022546EC 0610a013
	strb     r1, [r0, #0x1d]          ; 022546F0 1d10c0e5
	bx       lr                       ; 022546F4 1eff2fe1
	.word    0x0226403C          ; 022546F8


Sub_022546FC::
; General logic (not yet identified)
; arm at 0x022546FC, 0x68 bytes
; calls: Sub_0225C598, Sub_0225491C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022546FC 08402de9
	add      r0, sp, #0               ; 02254700 00008de2
	bl       Sub_0225C598             ; 02254704 a31f00eb
	ldr      r0, [pc, #0x4c]          ; 02254708 4c009fe5
	; ptr 0x022602D7
	ldr      r2, [pc, #0x4c]          ; 0225470C 4c209fe5
	ldr      ip, [r0]                 ; 02254710 00c090e5
	ldrh     r1, [sp, #2]             ; 02254714 b210dde1
	ldrb     r3, [ip, #0x1b]          ; 02254718 1b30dce5
	ldrh     r0, [ip, #0x12]          ; 0225471C b201dce1
	ldrb     r2, [r2, r3]             ; 02254720 0320d2e7
	sub      r0, r1, r0               ; 02254724 000041e0
	subs     r0, r0, r2, lsr #1       ; 02254728 a20050e0
	movmi    r0, #0                   ; 0225472C 0000a043
	bmi      .loc_02254744            ; 02254730 0300004a
	ldrb     r1, [ip, #0x19]          ; 02254734 1910dce5
	sub      r1, r1, r2               ; 02254738 021041e0
	cmp      r0, r1                   ; 0225473C 010050e1
	movge    r0, r1                   ; 02254740 0100a0a1
.loc_02254744:
	bl       Sub_0225491C             ; 02254744 740000eb
	ldr      r0, [pc, #0xc]           ; 02254748 0c009fe5
	mov      r1, #3                   ; 0225474C 0310a0e3
	ldr      r0, [r0]                 ; 02254750 000090e5
	strb     r1, [r0, #0x1d]          ; 02254754 1d10c0e5
	pop      {r3, pc}                 ; 02254758 0880bde8
	.word    0x0226403C          ; 0225475C
	.word    0x022602D7          ; 02254760


Sub_02254764::
; Contains a loop
; arm at 0x02254764, 0x94 bytes
; calls: Sub_02254844, Sub_0225C428, Sub_0225C3A0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02254764 38402de9
	sub      sp, sp, #8               ; 02254768 08d04de2
	add      r4, sp, #0               ; 0225476C 00408de2
	mov      r5, #1                   ; 02254770 0150a0e3
	mov      r0, r5                   ; 02254774 0500a0e1
	mov      r1, r4                   ; 02254778 0410a0e1
	bl       Sub_02254844             ; 0225477C 300000eb
	mov      r0, r4                   ; 02254780 0400a0e1
	bl       Sub_0225C428             ; 02254784 271f00eb
	cmp      r0, #0                   ; 02254788 000050e3
	addne    sp, sp, #8               ; 0225478C 08d08d12
	movne    r0, r5                   ; 02254790 0500a011
	popne    {r3, r4, r5, pc}         ; 02254794 3880bd18
	mov      r5, #2                   ; 02254798 0250a0e3
.loc_0225479C:
	mov      r0, r5                   ; 0225479C 0500a0e1
	mov      r1, r4                   ; 022547A0 0410a0e1
	bl       Sub_02254844             ; 022547A4 260000eb
	mov      r0, r4                   ; 022547A8 0400a0e1
	bl       Sub_0225C428             ; 022547AC 1d1f00eb
	cmp      r0, #0                   ; 022547B0 000050e3
	addne    sp, sp, #8               ; 022547B4 08d08d12
	movne    r0, r5                   ; 022547B8 0500a011
	popne    {r3, r4, r5, pc}         ; 022547BC 3880bd18
	add      r5, r5, #1               ; 022547C0 015085e2
	cmp      r5, #3                   ; 022547C4 030055e3
	ble      .loc_0225479C            ; 022547C8 f3ffffda
	mov      r5, #4                   ; 022547CC 0450a0e3
	mov      r0, r5                   ; 022547D0 0500a0e1
	mov      r1, r4                   ; 022547D4 0410a0e1
	bl       Sub_02254844             ; 022547D8 190000eb
	mov      r0, r4                   ; 022547DC 0400a0e1
	bl       Sub_0225C3A0             ; 022547E0 ee1e00eb
	cmp      r0, #0                   ; 022547E4 000050e3
	moveq    r5, #0                   ; 022547E8 0050a003
	mov      r0, r5                   ; 022547EC 0500a0e1
	add      sp, sp, #8               ; 022547F0 08d08de2
	pop      {r3, r4, r5, pc}         ; 022547F4 3880bde8


Sub_022547F8::
; Contains a loop
; arm at 0x022547F8, 0x4C bytes
; calls: Sub_02254844, Sub_0225C318
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022547F8 38402de9
	sub      sp, sp, #8               ; 022547FC 08d04de2
	mov      r5, #2                   ; 02254800 0250a0e3
	add      r4, sp, #0               ; 02254804 00408de2
.loc_02254808:
	mov      r0, r5                   ; 02254808 0500a0e1
	mov      r1, r4                   ; 0225480C 0410a0e1
	bl       Sub_02254844             ; 02254810 0b0000eb
	mov      r0, r4                   ; 02254814 0400a0e1
	bl       Sub_0225C318             ; 02254818 be1e00eb
	cmp      r0, #0                   ; 0225481C 000050e3
	addne    sp, sp, #8               ; 02254820 08d08d12
	movne    r0, r5                   ; 02254824 0500a011
	popne    {r3, r4, r5, pc}         ; 02254828 3880bd18
	add      r5, r5, #1               ; 0225482C 015085e2
	cmp      r5, #3                   ; 02254830 030055e3
	ble      .loc_02254808            ; 02254834 f3ffffda
	mov      r0, #0                   ; 02254838 0000a0e3
	add      sp, sp, #8               ; 0225483C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02254840 3880bde8


Sub_02254844::
; Leaf function (calls nothing)
; arm at 0x02254844, 0x24 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0xc8]          ; 02254844 c8209fe5
	cmp      r0, #4                   ; 02254848 040050e3
	ldr      r3, [r2]                 ; 0225484C 003092e5
	ldrh     ip, [r3, #0x10]          ; 02254850 b0c1d3e1
	add      r3, ip, #0xc             ; 02254854 0c308ce2
	strh     ip, [r1]                 ; 02254858 b0c0c1e1
	strh     r3, [r1, #4]             ; 0225485C b430c1e1
	addls    pc, pc, r0, lsl #2       ; 02254860 00f18f90
	bx       lr                       ; 02254864 1eff2fe1


Thunk_02254868::
; Thunk/veneer: forwards control to another routine
; arm at 0x02254868, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 02254868 1eff2fe1


Thunk_0225486C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225486C, 0x4 bytes
; called from 0 known site(s)
	.arm
	b        .loc_0225487C            ; 0225486C 020000ea


Thunk_02254870::
; Thunk/veneer: forwards control to another routine
; arm at 0x02254870, 0x4 bytes
; called from 0 known site(s)
	.arm
	b        Sub_022548B0             ; 02254870 0e0000ea


Thunk_02254874::
; Thunk/veneer: forwards control to another routine
; arm at 0x02254874, 0x4 bytes
; called from 0 known site(s)
	.arm
	b        Sub_022548D0             ; 02254874 150000ea


Sub_02254878::
; Leaf function (calls nothing)
; arm at 0x02254878, 0x38 bytes
; called from 0 known site(s)
	.arm
	b        Sub_022548F4             ; 02254878 1d0000ea
.loc_0225487C:
	ldr      r3, [r2]                 ; 0225487C 003092e5
	; ptr 0x022602D7
	ldr      r0, [pc, #0x90]          ; 02254880 90009fe5
	ldrh     ip, [r3, #0x12]          ; 02254884 b2c1d3e1
	ldrb     r3, [r3, #0x1a]          ; 02254888 1a30d3e5
	add      r3, ip, r3               ; 0225488C 03308ce0
	strh     r3, [r1, #2]             ; 02254890 b230c1e1
	ldr      r2, [r2]                 ; 02254894 002092e5
	ldrh     r3, [r1, #2]             ; 02254898 b230d1e1
	ldrb     r2, [r2, #0x1b]          ; 0225489C 1b20d2e5
	ldrb     r0, [r0, r2]             ; 022548A0 0200d0e7
	add      r0, r3, r0               ; 022548A4 000083e0
	strh     r0, [r1, #6]             ; 022548A8 b600c1e1
	bx       lr                       ; 022548AC 1eff2fe1


Sub_022548B0::
; Leaf function (calls nothing)
; arm at 0x022548B0, 0x20 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r2]                 ; 022548B0 000092e5
	ldrh     r0, [r0, #0x12]          ; 022548B4 b201d0e1
	sub      r0, r0, #0xd             ; 022548B8 0d0040e2
	strh     r0, [r1, #2]             ; 022548BC b200c1e1
	ldr      r0, [r2]                 ; 022548C0 000092e5
	ldrh     r0, [r0, #0x12]          ; 022548C4 b201d0e1
	strh     r0, [r1, #6]             ; 022548C8 b600c1e1
	bx       lr                       ; 022548CC 1eff2fe1


Sub_022548D0::
; Leaf function (calls nothing)
; arm at 0x022548D0, 0x24 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r2]                 ; 022548D0 000092e5
	ldrh     r2, [r0, #0x12]          ; 022548D4 b221d0e1
	ldrb     r0, [r0, #0x19]          ; 022548D8 1900d0e5
	add      r0, r2, r0               ; 022548DC 000082e0
	strh     r0, [r1, #2]             ; 022548E0 b200c1e1
	ldrh     r0, [r1, #2]             ; 022548E4 b200d1e1
	add      r0, r0, #0xd             ; 022548E8 0d0080e2
	strh     r0, [r1, #6]             ; 022548EC b600c1e1
	bx       lr                       ; 022548F0 1eff2fe1


Sub_022548F4::
; Leaf function (calls nothing)
; arm at 0x022548F4, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r2]                 ; 022548F4 000092e5
	ldrh     r3, [r0, #0x12]          ; 022548F8 b231d0e1
	strh     r3, [r1, #2]             ; 022548FC b230c1e1
	ldr      r0, [r2]                 ; 02254900 000092e5
	ldrb     r0, [r0, #0x19]          ; 02254904 1900d0e5
	add      r0, r3, r0               ; 02254908 000083e0
	strh     r0, [r1, #6]             ; 0225490C b600c1e1
	bx       lr                       ; 02254910 1eff2fe1
	.word    0x0226403C          ; 02254914
	.word    0x022602D7          ; 02254918


Sub_0225491C::
; General logic (not yet identified)
; arm at 0x0225491C, 0x38 bytes
; calls: Sub_0225AB4C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225491C 38402de9
	ldr      r4, [pc, #0x28]          ; 02254920 28409fe5
	mov      r5, r0                   ; 02254924 0050a0e1
	ldr      r0, [r4]                 ; 02254928 000094e5
	mvn      r1, #0                   ; 0225492C 0010e0e3
	ldrh     r3, [r0, #0x12]          ; 02254930 b231d0e1
	ldrh     r2, [r0, #0x10]          ; 02254934 b021d0e1
	ldr      r0, [r0]                 ; 02254938 000090e5
	add      r3, r5, r3               ; 0225493C 033085e0
	bl       Sub_0225AB4C             ; 02254940 811800eb
	ldr      r0, [r4]                 ; 02254944 000094e5
	strb     r5, [r0, #0x1a]          ; 02254948 1a50c0e5
	pop      {r3, r4, r5, pc}         ; 0225494C 3880bde8
	.word    0x0226403C          ; 02254950


Sub_02254954::
; General logic (not yet identified)
; arm at 0x02254954, 0x30 bytes
; calls: Sub_0225BE48
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02254954 10402de9
	ldr      r4, [pc, #0x1c]          ; 02254958 1c409fe5
	ldr      r0, [r4]                 ; 0225495C 000094e5
	cmp      r0, #0                   ; 02254960 000050e3
	popne    {r4, pc}                 ; 02254964 1080bd18
	ldr      r0, [pc, #0x10]          ; 02254968 10009fe5
	mov      r1, #0x20                ; 0225496C 2010a0e3
	bl       Sub_0225BE48             ; 02254970 341d00eb
	str      r0, [r4]                 ; 02254974 000084e5
	pop      {r4, pc}                 ; 02254978 1080bde8
	.word    0x02264040          ; 0225497C
	.word    0x00001E60          ; 02254980


Sub_02254984::
; Contains a loop
; arm at 0x02254984, 0x34 bytes
; calls: Sub_0225BE6C
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02254984 08402de9
	ldr      r0, [pc, #0x20]          ; 02254988 20009fe5
	ldr      r0, [r0]                 ; 0225498C 000090e5
	cmp      r0, #0                   ; 02254990 000050e3
	popeq    {r3, pc}                 ; 02254994 0880bd08
.loc_02254998:
	bl       CacheMpu_020120A0        ; 02254998 c0f5f6eb
	cmp      r0, #0x8000              ; 0225499C 020950e3
	bne      .loc_02254998            ; 022549A0 fcffff1a
	ldr      r0, [pc, #8]             ; 022549A4 08009fe5
	bl       Sub_0225BE6C             ; 022549A8 2f1d00eb
	pop      {r3, pc}                 ; 022549AC 0880bde8
	.word    0x02264040          ; 022549B0
	.word    0x02264040          ; 022549B4


Sub_022549B8::
; Contains a loop
; arm at 0x022549B8, 0xC8 bytes
; calls: Sub_02254A80
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022549B8 38402de9
	ldr      r4, [pc, #0xb0]          ; 022549BC b0409fe5
	mov      r5, #0                   ; 022549C0 0050a0e3
	ldr      r1, [r4]                 ; 022549C4 001094e5
	mov      r0, r5                   ; 022549C8 0500a0e1
	add      r1, r1, #0x1300          ; 022549CC 131c81e2
	mov      r2, #0x348               ; 022549D0 d22fa0e3
	bl       Memset_02007E90          ; 022549D4 2dcdf6eb
	ldr      r0, [r4]                 ; 022549D8 000094e5
	; func pointer
	ldr      r1, [pc, #0x94]          ; 022549DC 94109fe5
	mov      r2, #3                   ; 022549E0 0320a0e3
	bl       Thunk_02012594           ; 022549E4 eaf6f6eb
	cmp      r0, #2                   ; 022549E8 020050e3
	movne    r0, r5                   ; 022549EC 0500a011
	popne    {r3, r4, r5, pc}         ; 022549F0 3880bd18
.loc_022549F4:
	ldr      r0, [r4]                 ; 022549F4 000094e5
	add      r0, r0, #0x28c           ; 022549F8 a30f80e2
	add      r0, r0, #0x1400          ; 022549FC 050b80e2
	bl       CacheMpu_02011E24        ; 02254A00 07f5f6eb
	ldr      ip, [r4]                 ; 02254A04 00c094e5
	add      r0, ip, #0x1600          ; 02254A08 160c8ce2
	ldrh     r0, [r0, #0x8c]          ; 02254A0C bc08d0e1
	cmp      r0, #2                   ; 02254A10 020050e3
	bne      .loc_022549F4            ; 02254A14 f6ffff1a
	add      r0, ip, #0x248           ; 02254A18 920f8ce2
	; ptr 0x022602E8
	ldr      r5, [pc, #0x58]          ; 02254A1C 58509fe5
	add      lr, r0, #0x1400          ; 02254A20 05eb80e2
	mov      r4, #4                   ; 02254A24 0440a0e3
.loc_02254A28:
	ldm      r5!, {r0, r1, r2, r3}    ; 02254A28 0f00b5e8
	stm      lr!, {r0, r1, r2, r3}    ; 02254A2C 0f00aee8
	subs     r4, r4, #1               ; 02254A30 014054e2
	bne      .loc_02254A28            ; 02254A34 fbffff1a
	ldr      r0, [r5]                 ; 02254A38 000095e5
	add      r1, ip, #0xf00           ; 02254A3C 0f1c8ce2
	str      r0, [lr]                 ; 02254A40 00008ee5
	add      r0, ip, #0x1000          ; 02254A44 010a8ce2
	str      r1, [r0, #0x648]         ; 02254A48 481680e5
	bl       Sub_020121E8             ; 02254A4C e5f5f6eb
	ldr      r1, [pc, #0x1c]          ; 02254A50 1c109fe5
	ldr      r1, [r1]                 ; 02254A54 001091e5
	add      r1, r1, #0x1600          ; 02254A58 161c81e2
	strh     r0, [r1, #0x50]          ; 02254A5C b005c1e1
	bl       Sub_02254A80             ; 02254A60 060000eb
	cmp      r0, #0                   ; 02254A64 000050e3
	movne    r0, #1                   ; 02254A68 0100a013
	moveq    r0, #0                   ; 02254A6C 0000a003
	pop      {r3, r4, r5, pc}         ; 02254A70 3880bde8
	.word    0x02264040          ; 02254A74
	; func pointer -> Sub_02254BA8
	.word    0x02254BA8          ; 02254A78
	.word    0x022602E8          ; 02254A7C


Sub_02254A80::
; Leaf function (calls nothing)
; arm at 0x02254A80, 0x34 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02254A80 08402de9
	ldr      r1, [pc, #0x20]          ; 02254A84 20109fe5
	; func pointer
	ldr      r0, [pc, #0x20]          ; 02254A88 20009fe5
	ldr      r1, [r1]                 ; 02254A8C 001091e5
	add      r1, r1, #0x248           ; 02254A90 921f81e2
	add      r1, r1, #0x1400          ; 02254A94 051b81e2
	bl       Sub_02012874             ; 02254A98 75f7f6eb
	cmp      r0, #2                   ; 02254A9C 020050e3
	moveq    r0, #1                   ; 02254AA0 0100a003
	movne    r0, #0                   ; 02254AA4 0000a013
	pop      {r3, pc}                 ; 02254AA8 0880bde8
	.word    0x02264040          ; 02254AAC
	; func pointer -> Sub_02254BA8
	.word    0x02254BA8          ; 02254AB0


Memcpy_02254AB4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02254AB4, 0x94 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02254AB4 10402de9
	ldr      r4, [pc, #0x80]          ; 02254AB8 80409fe5
	mov      r1, #1                   ; 02254ABC 0110a0e3
	ldr      r0, [r4]                 ; 02254AC0 000094e5
	add      r0, r0, #0x1000          ; 02254AC4 010a80e2
	strb     r1, [r0, #0xe5c]         ; 02254AC8 5c1ec0e5
	ldr      r0, [r4]                 ; 02254ACC 000094e5
	add      r0, r0, #0x28c           ; 02254AD0 a30f80e2
	add      r0, r0, #0x1400          ; 02254AD4 050b80e2
	bl       CacheMpu_02011E24        ; 02254AD8 d1f4f6eb
	ldr      r0, [r4]                 ; 02254ADC 000094e5
	add      r0, r0, #0x1600          ; 02254AE0 160c80e2
	ldrh     r0, [r0, #0x8c]          ; 02254AE4 bc08d0e1
	cmp      r0, #2                   ; 02254AE8 020050e3
	beq      .loc_02254B28            ; 02254AEC 0d00000a
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 02254AF0 4c009fe5
	bl       CacheMpu_0201260C        ; 02254AF4 c4f6f6eb
	cmp      r0, #2                   ; 02254AF8 020050e3
	movne    r0, #0                   ; 02254AFC 0000a013
	popne    {r4, pc}                 ; 02254B00 1080bd18
.loc_02254B04:
	ldr      r0, [r4]                 ; 02254B04 000094e5
	add      r0, r0, #0x28c           ; 02254B08 a30f80e2
	add      r0, r0, #0x1400          ; 02254B0C 050b80e2
	bl       CacheMpu_02011E24        ; 02254B10 c3f4f6eb
	ldr      r0, [r4]                 ; 02254B14 000094e5
	add      r0, r0, #0x1600          ; 02254B18 160c80e2
	ldrh     r0, [r0, #0x8c]          ; 02254B1C bc08d0e1
	cmp      r0, #2                   ; 02254B20 020050e3
	bne      .loc_02254B04            ; 02254B24 f6ffff1a
.loc_02254B28:
	; func pointer
	ldr      r0, [pc, #0x14]          ; 02254B28 14009fe5
	bl       Sub_02012648             ; 02254B2C c5f6f6eb
	cmp      r0, #2                   ; 02254B30 020050e3
	movne    r0, #0                   ; 02254B34 0000a013
	moveq    r0, #1                   ; 02254B38 0100a003
	pop      {r4, pc}                 ; 02254B3C 1080bde8
	.word    0x02264040          ; 02254B40
	; func pointer -> Sub_02254BA8
	.word    0x02254BA8          ; 02254B44


Memcpy_02254B48::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02254B48, 0x60 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02254B48 f8432de9
	ldr      r1, [pc, #0x4c]          ; 02254B4C 4c109fe5
	mov      r7, #0                   ; 02254B50 0070a0e3
	ldr      r1, [r1]                 ; 02254B54 001091e5
	; ptr 0x022602E0
	ldr      r6, [pc, #0x44]          ; 02254B58 44609fe5
	add      sb, r1, #0x1300          ; 02254B5C 139c81e2
	mov      r8, r7                   ; 02254B60 0780a0e1
	str      sb, [r0]                 ; 02254B64 009080e5
	mov      r5, #6                   ; 02254B68 0650a0e3
	mov      r4, #0x2a                ; 02254B6C 2a40a0e3
.loc_02254B70:
	mla      r0, r8, r4, sb           ; 02254B70 989420e0
	mov      r1, r6                   ; 02254B74 0610a0e1
	mov      r2, r5                   ; 02254B78 0520a0e1
	add      r0, r0, #0x20            ; 02254B7C 200080e2
	bl       Strlen_0201C66C          ; 02254B80 b91ef7eb
	cmp      r0, #0                   ; 02254B84 000050e3
	add      r8, r8, #1               ; 02254B88 018088e2
	addne    r7, r7, #1               ; 02254B8C 01708712
	cmp      r8, #0x14                ; 02254B90 140058e3
	blt      .loc_02254B70            ; 02254B94 f5ffffba
	mov      r0, r7                   ; 02254B98 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02254B9C f883bde8
	.word    0x02264040          ; 02254BA0
	.word    0x022602E0          ; 02254BA4


Sub_02254BA8::
; General logic (not yet identified)
; arm at 0x02254BA8, 0x60 bytes
; calls: Sub_02254C08, Sub_02254A80
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02254BA8 08402de9
	ldrh     r1, [r0, #2]             ; 02254BAC b210d0e1
	cmp      r1, #0                   ; 02254BB0 000051e3
	ldreq    r1, [pc, #0x48]          ; 02254BB4 48109f05
	ldreq    r1, [r1]                 ; 02254BB8 00109105
	addeq    r1, r1, #0x1000          ; 02254BBC 011a8102
	ldrbeq   r1, [r1, #0xe5c]         ; 02254BC0 5c1ed105
	cmpeq    r1, #0                   ; 02254BC4 00005103
	ldrheq   r1, [r0]                 ; 02254BC8 b010d001
	cmpeq    r1, #0x26                ; 02254BCC 26005103
	popne    {r3, pc}                 ; 02254BD0 0880bd18
	ldrh     r1, [r0, #8]             ; 02254BD4 b810d0e1
	cmp      r1, #4                   ; 02254BD8 040051e3
	beq      .loc_02254BF4            ; 02254BDC 0400000a
	cmp      r1, #5                   ; 02254BE0 050051e3
	bne      .loc_02254BFC            ; 02254BE4 0400001a
	bl       Sub_02254C08             ; 02254BE8 060000eb
	bl       Sub_02254A80             ; 02254BEC a3ffffeb
	pop      {r3, pc}                 ; 02254BF0 0880bde8
.loc_02254BF4:
	bl       Sub_02254A80             ; 02254BF4 a1ffffeb
	pop      {r3, pc}                 ; 02254BF8 0880bde8
.loc_02254BFC:
	bl       CacheMpu_020076A4        ; 02254BFC a8caf6eb
	pop      {r3, pc}                 ; 02254C00 0880bde8
	.word    0x02264040          ; 02254C04


Sub_02254C08::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02254C08, 0x1DC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02254C08 f84f2de9
	sub      sp, sp, #0x88            ; 02254C0C 88d04de2
	ldr      r1, [pc, #0x1c0]         ; 02254C10 c0119fe5
	str      r0, [sp]                 ; 02254C14 00008de5
	ldr      r2, [r1]                 ; 02254C18 002091e5
	mov      r1, #0x400               ; 02254C1C 011ba0e3
	add      r0, r2, #0xf00           ; 02254C20 0f0c82e2
	add      r6, r2, #0x1300          ; 02254C24 136c82e2
	bl       DcacheInvalidateRange    ; 02254C28 3bc5f6eb
	ldr      r0, [sp]                 ; 02254C2C 00009de5
	mov      sl, #0                   ; 02254C30 00a0a0e3
	ldrh     r0, [r0, #0xe]           ; 02254C34 be00d0e1
	cmp      r0, #0                   ; 02254C38 000050e3
	addle    sp, sp, #0x88            ; 02254C3C 88d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254C40 f88fbdd8
.loc_02254C44:
	ldr      r0, [sp]                 ; 02254C44 00009de5
	add      r0, r0, sl, lsl #2       ; 02254C48 0a0180e0
	ldr      r4, [r0, #0x10]          ; 02254C4C 104090e5
	ldrb     r0, [r4, #0xc]           ; 02254C50 0c00d4e5
	cmp      r0, #0                   ; 02254C54 000050e3
	beq      .loc_02254DBC            ; 02254C58 5700000a
	ldrh     r0, [r4, #0x3c]          ; 02254C5C bc03d4e1
	cmp      r0, #0                   ; 02254C60 000050e3
	bne      .loc_02254DBC            ; 02254C64 5400001a
	mov      r5, #0                   ; 02254C68 0050a0e3
	mov      r8, #6                   ; 02254C6C 0680a0e3
	mov      r7, #0x2a                ; 02254C70 2a70a0e3
.loc_02254C74:
	mla      r1, r5, r7, r6           ; 02254C74 956721e0
	mov      r2, r8                   ; 02254C78 0820a0e1
	add      r0, r4, #4               ; 02254C7C 040084e2
	add      r1, r1, #0x20            ; 02254C80 201081e2
	bl       Strlen_0201C66C          ; 02254C84 781ef7eb
	cmp      r0, #0                   ; 02254C88 000050e3
	beq      .loc_02254C9C            ; 02254C8C 0200000a
	add      r5, r5, #1               ; 02254C90 015085e2
	cmp      r5, #0x14                ; 02254C94 140055e3
	blt      .loc_02254C74            ; 02254C98 f5ffffba
.loc_02254C9C:
	cmp      r5, #0x14                ; 02254C9C 140055e3
	mov      fp, #0                   ; 02254CA0 00b0a0e3
	bne      .loc_02254CEC            ; 02254CA4 1000001a
	; ptr 0x022602E0
	ldr      sb, [pc, #0x12c]         ; 02254CA8 2c919fe5
	mov      r5, fp                   ; 02254CAC 0b50a0e1
	mov      r8, #6                   ; 02254CB0 0680a0e3
	mov      r7, #0x2a                ; 02254CB4 2a70a0e3
.loc_02254CB8:
	mla      r0, r5, r7, r6           ; 02254CB8 956720e0
	mov      r1, sb                   ; 02254CBC 0910a0e1
	mov      r2, r8                   ; 02254CC0 0820a0e1
	add      r0, r0, #0x20            ; 02254CC4 200080e2
	bl       Strlen_0201C66C          ; 02254CC8 671ef7eb
	cmp      r0, #0                   ; 02254CCC 000050e3
	beq      .loc_02254CE0            ; 02254CD0 0200000a
	add      r5, r5, #1               ; 02254CD4 015085e2
	cmp      r5, #0x14                ; 02254CD8 140055e3
	blt      .loc_02254CB8            ; 02254CDC f5ffffba
.loc_02254CE0:
	cmp      r5, #0x14                ; 02254CE0 140055e3
	addeq    sp, sp, #0x88            ; 02254CE4 88d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254CE8 f88fbd08
.loc_02254CEC:
	mov      r0, #0x2a                ; 02254CEC 2a00a0e3
	mla      sb, r5, r0, r6           ; 02254CF0 956029e0
	add      r0, r4, #4               ; 02254CF4 040084e2
	add      r1, sb, #0x20            ; 02254CF8 201089e2
	mov      r2, #6                   ; 02254CFC 0620a0e3
	bl       MiCpuCopy8               ; 02254D00 feccf6eb
	mov      r1, sb                   ; 02254D04 0910a0e1
	add      r0, r4, #0xc             ; 02254D08 0c0084e2
	mov      r2, #0x20                ; 02254D0C 2020a0e3
	bl       MiCpuCopy8               ; 02254D10 faccf6eb
	ldr      r0, [sp]                 ; 02254D14 00009de5
	add      r0, r0, sl, lsl #1       ; 02254D18 8a0080e0
	ldrh     r0, [r0, #0x50]          ; 02254D1C b005d0e1
	strh     r0, [sb, #0x26]          ; 02254D20 b602c9e1
	ldrh     r0, [r4, #0x2c]          ; 02254D24 bc02d4e1
	tst      r0, #0x10                ; 02254D28 100010e3
	strbeq   fp, [sb, #0x28]          ; 02254D2C 28b0c905
	beq      .loc_02254DBC            ; 02254D30 2100000a
	add      r5, sp, #4               ; 02254D34 04508de2
	mov      r2, #1                   ; 02254D38 0120a0e3
	mov      r0, r5                   ; 02254D3C 0500a0e1
	mov      r1, r4                   ; 02254D40 0410a0e1
	strb     r2, [sb, #0x28]          ; 02254D44 2820c9e5
	bl       Sub_02012280             ; 02254D48 4cf5f6eb
	ldrb     r8, [sp, #4]             ; 02254D4C 0480dde5
	mov      r7, #0                   ; 02254D50 0070a0e3
	cmp      r8, #0                   ; 02254D54 000058e3
	ble      .loc_02254DBC            ; 02254D58 170000da
	; ptr 0x022602DC
	ldr      r4, [pc, #0x7c]          ; 02254D5C 7c409fe5
	mov      fp, #4                   ; 02254D60 04b0a0e3
.loc_02254D64:
	add      r1, r5, r7, lsl #3       ; 02254D64 871185e0
	ldrb     r0, [r1, #4]             ; 02254D68 0400d1e5
	cmp      r0, #0x30                ; 02254D6C 300050e3
	moveq    r0, #2                   ; 02254D70 0200a003
	strbeq   r0, [sb, #0x28]          ; 02254D74 2800c905
	beq      .loc_02254DBC            ; 02254D78 0f00000a
	cmp      r0, #0xdd                ; 02254D7C dd0050e3
	bne      .loc_02254DB0            ; 02254D80 0a00001a
	ldrb     r0, [r1, #5]             ; 02254D84 0500d1e5
	cmp      r0, #4                   ; 02254D88 040050e3
	blo      .loc_02254DB0            ; 02254D8C 0700003a
	ldr      r0, [r1, #8]             ; 02254D90 080091e5
	mov      r1, r4                   ; 02254D94 0410a0e1
	mov      r2, fp                   ; 02254D98 0b20a0e1
	bl       Strlen_0201C66C          ; 02254D9C 321ef7eb
	cmp      r0, #0                   ; 02254DA0 000050e3
	moveq    r0, #2                   ; 02254DA4 0200a003
	strbeq   r0, [sb, #0x28]          ; 02254DA8 2800c905
	beq      .loc_02254DBC            ; 02254DAC 0200000a
.loc_02254DB0:
	add      r7, r7, #1               ; 02254DB0 017087e2
	cmp      r7, r8                   ; 02254DB4 080057e1
	blt      .loc_02254D64            ; 02254DB8 e9ffffba
.loc_02254DBC:
	ldr      r0, [sp]                 ; 02254DBC 00009de5
	add      sl, sl, #1               ; 02254DC0 01a08ae2
	ldrh     r0, [r0, #0xe]           ; 02254DC4 be00d0e1
	cmp      sl, r0                   ; 02254DC8 00005ae1
	blt      .loc_02254C44            ; 02254DCC 9cffffba
	add      sp, sp, #0x88            ; 02254DD0 88d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254DD4 f88fbde8
	.word    0x02264040          ; 02254DD8
	.word    0x022602E0          ; 02254DDC
	.word    0x022602DC          ; 02254DE0


UiSub_02254DE4::
; General logic (not yet identified)
; arm at 0x02254DE4, 0x40 bytes
; calls: Sub_0225BE48
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02254DE4 10402de9
	ldr      r0, [pc, #0x28]          ; 02254DE8 28009fe5
	mov      r1, #0x20                ; 02254DEC 2010a0e3
	bl       Sub_0225BE48             ; 02254DF0 141c00eb
	ldr      r4, [pc, #0x20]          ; 02254DF4 20409fe5
	add      r2, r0, #0xf8            ; 02254DF8 f82080e2
	str      r0, [r4]                 ; 02254DFC 000084e5
	ldr      r1, [pc, #0x18]          ; 02254E00 18109fe5
	add      r0, r2, #0x400           ; 02254E04 010b82e2
	bl       Memcpy_0201A46C          ; 02254E08 9715f7eb
	ldr      r0, [r4]                 ; 02254E0C 000094e5
	bl       GamespySub_0205F928      ; 02254E10 c42af8eb
	pop      {r4, pc}                 ; 02254E14 1080bde8
	.word    0x000006F8          ; 02254E18
	.word    0x02264044          ; 02254E1C
	.word    0x0000A001          ; 02254E20


Thunk_02254E24::
; Thunk/veneer: forwards control to another routine
; arm at 0x02254E24, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02254E24 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 02254E28 04c09fe5
	bx       ip                       ; 02254E2C 1cff2fe1
	.word    0x02264044          ; 02254E30
	; func pointer -> Sub_0225BE6C
	.word    0x0225BE6C          ; 02254E34


Sub_02254E38::
; Leaf function (calls nothing)
; arm at 0x02254E38, 0x14 bytes
; called from 20 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02254E38 08009fe5
	ldr      r0, [r0]                 ; 02254E3C 000090e5
	add      r0, r0, #0x400           ; 02254E40 010b80e2
	bx       lr                       ; 02254E44 1eff2fe1
	.word    0x02264044          ; 02254E48


Sub_02254E4C::
; Leaf function (calls nothing)
; arm at 0x02254E4C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02254E4C 08109fe5
	ldr      r1, [r1]                 ; 02254E50 001091e5
	strb     r0, [r1, #0x4f5]         ; 02254E54 f504c1e5
	bx       lr                       ; 02254E58 1eff2fe1
	.word    0x02264044          ; 02254E5C


Sub_02254E60::
; Leaf function (calls nothing)
; arm at 0x02254E60, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02254E60 08109fe5
	ldr      r1, [r1]                 ; 02254E64 001091e5
	strb     r0, [r1, #0x4f6]         ; 02254E68 f604c1e5
	bx       lr                       ; 02254E6C 1eff2fe1
	.word    0x02264044          ; 02254E70


Sub_02254E74::
; Leaf function (calls nothing)
; arm at 0x02254E74, 0x2C bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02254E74 10402de9
	ldr      r4, [pc, #0x1c]          ; 02254E78 1c409fe5
	mov      r2, #0x20                ; 02254E7C 2020a0e3
	ldr      r1, [r4]                 ; 02254E80 001094e5
	add      r1, r1, #0x440           ; 02254E84 111d81e2
	bl       MiCpuCopy8               ; 02254E88 9cccf6eb
	ldr      r0, [r4]                 ; 02254E8C 000094e5
	mov      r1, #0                   ; 02254E90 0010a0e3
	strb     r1, [r0, #0x4e7]         ; 02254E94 e714c0e5
	pop      {r4, pc}                 ; 02254E98 1080bde8
	.word    0x02264044          ; 02254E9C


Sub_02254EA0::
; Contains a loop
; arm at 0x02254EA0, 0x180 bytes
; calls: Strlen_0225CC34, Sub_022558D4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02254EA0 f0472de9
	ldr      r7, [pc, #0x170]         ; 02254EA4 70719fe5
	mov      r6, r0                   ; 02254EA8 0060a0e1
	ldr      r0, [r7]                 ; 02254EAC 000097e5
	mov      r1, #0                   ; 02254EB0 0010a0e3
	add      r0, r0, #0x480           ; 02254EB4 120d80e2
	mov      r2, #0x10                ; 02254EB8 1020a0e3
	bl       MiCpuFill8               ; 02254EBC 31ccf6eb
	mov      r0, r6                   ; 02254EC0 0600a0e1
	mov      r1, #0x20                ; 02254EC4 2010a0e3
	bl       Strlen_0225CC34          ; 02254EC8 591f00eb
	mov      r5, r0                   ; 02254ECC 0050a0e1
	cmp      r5, #0xa                 ; 02254ED0 0a0055e3
	bgt      .loc_02254EE8            ; 02254ED4 030000ca
	bge      .loc_02254F00            ; 02254ED8 080000aa
	cmp      r5, #0                   ; 02254EDC 000055e3
	beq      .loc_02254F00            ; 02254EE0 0600000a
	b        .loc_02254F54            ; 02254EE4 1a0000ea
.loc_02254EE8:
	cmp      r5, #0x1a                ; 02254EE8 1a0055e3
	bgt      .loc_02254EF8            ; 02254EEC 010000ca
	beq      .loc_02254F00            ; 02254EF0 0200000a
	b        .loc_02254F54            ; 02254EF4 160000ea
.loc_02254EF8:
	cmp      r5, #0x20                ; 02254EF8 200055e3
	bne      .loc_02254F54            ; 02254EFC 1400001a
.loc_02254F00:
	ldr      r1, [r7]                 ; 02254F00 001097e5
	cmp      r5, #0                   ; 02254F04 000055e3
	ldrb     r0, [r1, #0x4e6]         ; 02254F08 e604d1e5
	mov      r4, #0                   ; 02254F0C 0040a0e3
	bic      r0, r0, #0xfc            ; 02254F10 fc00c0e3
	strb     r0, [r1, #0x4e6]         ; 02254F14 e604c1e5
	ldr      r0, [r7]                 ; 02254F18 000097e5
	add      sb, r0, #0x480           ; 02254F1C 129d80e2
	ble      .loc_02254F7C            ; 02254F20 150000da
.loc_02254F24:
	ldrb     r0, [r6, r4]             ; 02254F24 0400d6e7
	add      sl, r6, r4               ; 02254F28 04a086e0
	bl       Sub_022558D4             ; 02254F2C 680200eb
	mov      r8, r0                   ; 02254F30 0080a0e1
	ldrb     r0, [sl, #1]             ; 02254F34 0100dae5
	bl       Sub_022558D4             ; 02254F38 650200eb
	add      r0, r0, r8, lsl #4       ; 02254F3C 080280e0
	add      r4, r4, #2               ; 02254F40 024084e2
	cmp      r4, r5                   ; 02254F44 050054e1
	strb     r0, [sb], #1             ; 02254F48 0100c9e4
	blt      .loc_02254F24            ; 02254F4C f4ffffba
	b        .loc_02254F7C            ; 02254F50 090000ea
.loc_02254F54:
	ldr      r3, [r7]                 ; 02254F54 003097e5
	mov      r0, r6                   ; 02254F58 0600a0e1
	ldrb     r1, [r3, #0x4e6]         ; 02254F5C e614d3e5
	mov      r2, #0x10                ; 02254F60 1020a0e3
	bic      r1, r1, #0xfc            ; 02254F64 fc10c1e3
	orr      r1, r1, #4               ; 02254F68 041081e3
	strb     r1, [r3, #0x4e6]         ; 02254F6C e614c3e5
	ldr      r1, [r7]                 ; 02254F70 001097e5
	add      r1, r1, #0x480           ; 02254F74 121d81e2
	bl       MiCpuCopy8               ; 02254F78 60ccf6eb
.loc_02254F7C:
	cmp      r5, #5                   ; 02254F7C 050055e3
	bgt      .loc_02254F94            ; 02254F80 030000ca
	bge      .loc_02254FD4            ; 02254F84 120000aa
	cmp      r5, #0                   ; 02254F88 000055e3
	beq      .loc_02254FC0            ; 02254F8C 0b00000a
	b        .loc_02255004            ; 02254F90 1b0000ea
.loc_02254F94:
	cmp      r5, #0xd                 ; 02254F94 0d0055e3
	bgt      .loc_02254FB4            ; 02254F98 050000ca
	cmp      r5, #0xa                 ; 02254F9C 0a0055e3
	blt      .loc_02255004            ; 02254FA0 170000ba
	beq      .loc_02254FD4            ; 02254FA4 0a00000a
	cmp      r5, #0xd                 ; 02254FA8 0d0055e3
	beq      .loc_02254FEC            ; 02254FAC 0e00000a
	b        .loc_02255004            ; 02254FB0 130000ea
.loc_02254FB4:
	cmp      r5, #0x1a                ; 02254FB4 1a0055e3
	beq      .loc_02254FEC            ; 02254FB8 0b00000a
	b        .loc_02255004            ; 02254FBC 100000ea
.loc_02254FC0:
	ldr      r1, [r7]                 ; 02254FC0 001097e5
	ldrb     r0, [r1, #0x4e6]         ; 02254FC4 e604d1e5
	bic      r0, r0, #3               ; 02254FC8 0300c0e3
	strb     r0, [r1, #0x4e6]         ; 02254FCC e604c1e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02254FD0 f087bde8
.loc_02254FD4:
	ldr      r1, [r7]                 ; 02254FD4 001097e5
	ldrb     r0, [r1, #0x4e6]         ; 02254FD8 e604d1e5
	bic      r0, r0, #3               ; 02254FDC 0300c0e3
	orr      r0, r0, #1               ; 02254FE0 010080e3
	strb     r0, [r1, #0x4e6]         ; 02254FE4 e604c1e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02254FE8 f087bde8
.loc_02254FEC:
	ldr      r1, [r7]                 ; 02254FEC 001097e5
	ldrb     r0, [r1, #0x4e6]         ; 02254FF0 e604d1e5
	bic      r0, r0, #3               ; 02254FF4 0300c0e3
	orr      r0, r0, #2               ; 02254FF8 020080e3
	strb     r0, [r1, #0x4e6]         ; 02254FFC e604c1e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02255000 f087bde8
.loc_02255004:
	ldr      r1, [r7]                 ; 02255004 001097e5
	ldrb     r0, [r1, #0x4e6]         ; 02255008 e604d1e5
	bic      r0, r0, #3               ; 0225500C 0300c0e3
	orr      r0, r0, #3               ; 02255010 030080e3
	strb     r0, [r1, #0x4e6]         ; 02255014 e604c1e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02255018 f087bde8
	.word    0x02264044          ; 0225501C


Sub_02255020::
; Leaf function (calls nothing)
; arm at 0x02255020, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 02255020 0c109fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 02255024 0cc09fe5
	ldr      r1, [r1]                 ; 02255028 001091e5
	add      r1, r1, #0x4c0           ; 0225502C 131d81e2
	bx       ip                       ; 02255030 1cff2fe1
	.word    0x02264044          ; 02255034
	; func pointer -> Memcpy_0225584C
	.word    0x0225584C          ; 02255038


Sub_0225503C::
; Leaf function (calls nothing)
; arm at 0x0225503C, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0225503C 0c109fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 02255040 0cc09fe5
	ldr      r1, [r1]                 ; 02255044 001091e5
	add      r1, r1, #0x4f0           ; 02255048 4f1e81e2
	bx       ip                       ; 0225504C 1cff2fe1
	.word    0x02264044          ; 02255050
	; func pointer -> Memcpy_0225584C
	.word    0x0225584C          ; 02255054


Sub_02255058::
; Leaf function (calls nothing)
; arm at 0x02255058, 0x20 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 02255058 10109fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0225505C 10c09fe5
	ldr      r1, [r1]                 ; 02255060 001091e5
	add      r1, r1, #0xc4            ; 02255064 c41081e2
	add      r1, r1, #0x400           ; 02255068 011b81e2
	bx       ip                       ; 0225506C 1cff2fe1
	.word    0x02264044          ; 02255070
	; func pointer -> Memcpy_0225584C
	.word    0x0225584C          ; 02255074


Sub_02255078::
; Leaf function (calls nothing)
; arm at 0x02255078, 0x20 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 02255078 10109fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0225507C 10c09fe5
	ldr      r1, [r1]                 ; 02255080 001091e5
	add      r1, r1, #0xc8            ; 02255084 c81081e2
	add      r1, r1, #0x400           ; 02255088 011b81e2
	bx       ip                       ; 0225508C 1cff2fe1
	.word    0x02264044          ; 02255090
	; func pointer -> Memcpy_0225584C
	.word    0x0225584C          ; 02255094


Sub_02255098::
; Leaf function (calls nothing)
; arm at 0x02255098, 0x20 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 02255098 10109fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0225509C 10c09fe5
	ldr      r1, [r1]                 ; 022550A0 001091e5
	add      r1, r1, #0xcc            ; 022550A4 cc1081e2
	add      r1, r1, #0x400           ; 022550A8 011b81e2
	bx       ip                       ; 022550AC 1cff2fe1
	.word    0x02264044          ; 022550B0
	; func pointer -> Memcpy_0225584C
	.word    0x0225584C          ; 022550B4


Sub_022550B8::
; Leaf function (calls nothing)
; arm at 0x022550B8, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 022550B8 14209fe5
	mov      r1, r0                   ; 022550BC 0010a0e1
	ldr      r0, [r2]                 ; 022550C0 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 022550C4 0cc09fe5
	mov      r2, #0x20                ; 022550C8 2020a0e3
	add      r0, r0, #0x440           ; 022550CC 110d80e2
	bx       ip                       ; 022550D0 1cff2fe1
	.word    0x02264044          ; 022550D4
	.word    0x02008100          ; 022550D8


Sub_022550DC::
; References strings: "%3d%3d%3d%3d"
; Leaf function (calls nothing)
; arm at 0x022550DC, 0x40 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022550DC 08402de9
	sub      sp, sp, #8               ; 022550E0 08d04de2
	ldr      r2, [pc, #0x28]          ; 022550E4 28209fe5
	; string "%3d%3d%3d%3d"
	ldr      r1, [pc, #0x28]          ; 022550E8 28109fe5
	ldr      r3, [r2]                 ; 022550EC 003092e5
	ldrb     r2, [r3, #0x4c2]         ; 022550F0 c224d3e5
	str      r2, [sp]                 ; 022550F4 00208de5
	ldrb     r2, [r3, #0x4c3]         ; 022550F8 c324d3e5
	str      r2, [sp, #4]             ; 022550FC 04208de5
	ldrb     r2, [r3, #0x4c0]         ; 02255100 c024d3e5
	ldrb     r3, [r3, #0x4c1]         ; 02255104 c134d3e5
	bl       Sub_02004F4C             ; 02255108 8fbff6eb
	add      sp, sp, #8               ; 0225510C 08d08de2
	pop      {r3, pc}                 ; 02255110 0880bde8
	.word    0x02264044          ; 02255114
	; ptr to string "%3d%3d%3d%3d"
	.word    0x022612D4          ; 02255118


Sub_0225511C::
; References strings: "%3d%3d%3d%3d"
; Leaf function (calls nothing)
; arm at 0x0225511C, 0x40 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225511C 08402de9
	sub      sp, sp, #8               ; 02255120 08d04de2
	ldr      r2, [pc, #0x28]          ; 02255124 28209fe5
	; string "%3d%3d%3d%3d"
	ldr      r1, [pc, #0x28]          ; 02255128 28109fe5
	ldr      r3, [r2]                 ; 0225512C 003092e5
	ldrb     r2, [r3, #0x4f2]         ; 02255130 f224d3e5
	str      r2, [sp]                 ; 02255134 00208de5
	ldrb     r2, [r3, #0x4f3]         ; 02255138 f324d3e5
	str      r2, [sp, #4]             ; 0225513C 04208de5
	ldrb     r2, [r3, #0x4f0]         ; 02255140 f024d3e5
	ldrb     r3, [r3, #0x4f1]         ; 02255144 f134d3e5
	bl       Sub_02004F4C             ; 02255148 7fbff6eb
	add      sp, sp, #8               ; 0225514C 08d08de2
	pop      {r3, pc}                 ; 02255150 0880bde8
	.word    0x02264044          ; 02255154
	; ptr to string "%3d%3d%3d%3d"
	.word    0x022612D4          ; 02255158


Sub_0225515C::
; References strings: "%3d%3d%3d%3d"
; Leaf function (calls nothing)
; arm at 0x0225515C, 0x44 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225515C 08402de9
	sub      sp, sp, #8               ; 02255160 08d04de2
	ldr      r2, [pc, #0x2c]          ; 02255164 2c209fe5
	; string "%3d%3d%3d%3d"
	ldr      r1, [pc, #0x2c]          ; 02255168 2c109fe5
	ldr      ip, [r2]                 ; 0225516C 00c092e5
	add      r3, ip, #0xc4            ; 02255170 c4308ce2
	ldrb     r2, [r3, #0x402]         ; 02255174 0224d3e5
	str      r2, [sp]                 ; 02255178 00208de5
	ldrb     r2, [r3, #0x403]         ; 0225517C 0324d3e5
	str      r2, [sp, #4]             ; 02255180 04208de5
	ldrb     r2, [ip, #0x4c4]         ; 02255184 c424dce5
	ldrb     r3, [r3, #0x401]         ; 02255188 0134d3e5
	bl       Sub_02004F4C             ; 0225518C 6ebff6eb
	add      sp, sp, #8               ; 02255190 08d08de2
	pop      {r3, pc}                 ; 02255194 0880bde8
	.word    0x02264044          ; 02255198
	; ptr to string "%3d%3d%3d%3d"
	.word    0x022612D4          ; 0225519C


Sub_022551A0::
; References strings: "%3d%3d%3d%3d"
; Leaf function (calls nothing)
; arm at 0x022551A0, 0x44 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022551A0 08402de9
	sub      sp, sp, #8               ; 022551A4 08d04de2
	ldr      r2, [pc, #0x2c]          ; 022551A8 2c209fe5
	; string "%3d%3d%3d%3d"
	ldr      r1, [pc, #0x2c]          ; 022551AC 2c109fe5
	ldr      ip, [r2]                 ; 022551B0 00c092e5
	add      r3, ip, #0xc8            ; 022551B4 c8308ce2
	ldrb     r2, [r3, #0x402]         ; 022551B8 0224d3e5
	str      r2, [sp]                 ; 022551BC 00208de5
	ldrb     r2, [r3, #0x403]         ; 022551C0 0324d3e5
	str      r2, [sp, #4]             ; 022551C4 04208de5
	ldrb     r2, [ip, #0x4c8]         ; 022551C8 c824dce5
	ldrb     r3, [r3, #0x401]         ; 022551CC 0134d3e5
	bl       Sub_02004F4C             ; 022551D0 5dbff6eb
	add      sp, sp, #8               ; 022551D4 08d08de2
	pop      {r3, pc}                 ; 022551D8 0880bde8
	.word    0x02264044          ; 022551DC
	; ptr to string "%3d%3d%3d%3d"
	.word    0x022612D4          ; 022551E0


Sub_022551E4::
; References strings: "%3d%3d%3d%3d"
; Leaf function (calls nothing)
; arm at 0x022551E4, 0x44 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022551E4 08402de9
	sub      sp, sp, #8               ; 022551E8 08d04de2
	ldr      r2, [pc, #0x2c]          ; 022551EC 2c209fe5
	; string "%3d%3d%3d%3d"
	ldr      r1, [pc, #0x2c]          ; 022551F0 2c109fe5
	ldr      ip, [r2]                 ; 022551F4 00c092e5
	add      r3, ip, #0xcc            ; 022551F8 cc308ce2
	ldrb     r2, [r3, #0x402]         ; 022551FC 0224d3e5
	str      r2, [sp]                 ; 02255200 00208de5
	ldrb     r2, [r3, #0x403]         ; 02255204 0324d3e5
	str      r2, [sp, #4]             ; 02255208 04208de5
	ldrb     r2, [ip, #0x4cc]         ; 0225520C cc24dce5
	ldrb     r3, [r3, #0x401]         ; 02255210 0134d3e5
	bl       Sub_02004F4C             ; 02255214 4cbff6eb
	add      sp, sp, #8               ; 02255218 08d08de2
	pop      {r3, pc}                 ; 0225521C 0880bde8
	.word    0x02264044          ; 02255220
	; ptr to string "%3d%3d%3d%3d"
	.word    0x022612D4          ; 02255224


Sub_02255228::
; Leaf function (calls nothing)
; arm at 0x02255228, 0x18 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 02255228 0c109fe5
	ldr      r1, [r1]                 ; 0225522C 001091e5
	add      r0, r1, r0, lsl #8       ; 02255230 000481e0
	ldrb     r0, [r0, #0xe7]          ; 02255234 e700d0e5
	bx       lr                       ; 02255238 1eff2fe1
	.word    0x02264044          ; 0225523C


Sub_02255240::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02255240, 0xCC bytes
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02255240 f8402de9
	ldr      r5, [pc, #0xb8]          ; 02255244 b8509fe5
	mov      r3, #0x78                ; 02255248 7830a0e3
	ldr      ip, [r5]                 ; 0225524C 00c095e5
	add      r4, ip, r0, lsl #8       ; 02255250 00448ce0
	mov      r7, r4                   ; 02255254 0470a0e1
	add      r6, ip, #0x400           ; 02255258 016b8ce2
.loc_0225525C:
	ldrb     r2, [r7]                 ; 0225525C 0020d7e5
	ldrb     r1, [r7, #1]             ; 02255260 0110d7e5
	add      r7, r7, #2               ; 02255264 027087e2
	subs     r3, r3, #1               ; 02255268 013053e2
	strb     r1, [r6, #1]             ; 0225526C 0110c6e5
	strb     r2, [r6], #2             ; 02255270 0220c6e4
	bne      .loc_0225525C            ; 02255274 f8ffff1a
	; ptr 0x0226032C
	ldr      r1, [pc, #0x88]          ; 02255278 88109fe5
	strb     r0, [ip, #0x4f4]         ; 0225527C f404cce5
	add      r0, r4, #0xc0            ; 02255280 c00084e2
	mov      r2, #4                   ; 02255284 0420a0e3
	bl       Strlen_0201C66C          ; 02255288 f71cf7eb
	cmp      r0, #0                   ; 0225528C 000050e3
	mov      r1, #0                   ; 02255290 0010a0e3
	mov      r6, #4                   ; 02255294 0460a0e3
	ldr      r0, [r5]                 ; 02255298 000095e5
	moveq    r1, #1                   ; 0225529C 0110a003
	strb     r1, [r0, #0x4f5]         ; 022552A0 f514c0e5
	; ptr 0x0226032C
	ldr      r7, [pc, #0x5c]          ; 022552A4 5c709fe5
	mov      r2, r6                   ; 022552A8 0620a0e1
	mov      r1, r7                   ; 022552AC 0710a0e1
	add      r0, r4, #0xc8            ; 022552B0 c80084e2
	bl       Strlen_0201C66C          ; 022552B4 ec1cf7eb
	cmp      r0, #0                   ; 022552B8 000050e3
	bne      .loc_022552D8            ; 022552BC 0500001a
	mov      r1, r7                   ; 022552C0 0710a0e1
	mov      r2, r6                   ; 022552C4 0620a0e1
	add      r0, r4, #0xcc            ; 022552C8 cc0084e2
	bl       Strlen_0201C66C          ; 022552CC e61cf7eb
	cmp      r0, #0                   ; 022552D0 000050e3
	beq      .loc_022552E4            ; 022552D4 0200000a
.loc_022552D8:
	ldr      r0, [r5]                 ; 022552D8 000095e5
	mov      r1, #0                   ; 022552DC 0010a0e3
	b        .loc_022552EC            ; 022552E0 010000ea
.loc_022552E4:
	ldr      r0, [r5]                 ; 022552E4 000095e5
	mov      r1, #1                   ; 022552E8 0110a0e3
.loc_022552EC:
	strb     r1, [r0, #0x4f6]         ; 022552EC f614c0e5
	ldr      r1, [r5]                 ; 022552F0 001095e5
	ldrb     r0, [r4, #0xd0]          ; 022552F4 d000d4e5
	add      r1, r1, #0x4f0           ; 022552F8 4f1e81e2
	bl       GamespySub_0205FA58      ; 022552FC d529f8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02255300 f880bde8
	.word    0x02264044          ; 02255304
	.word    0x0226032C          ; 02255308


Sub_0225530C::
; Contains a loop
; arm at 0x0225530C, 0xE4 bytes
; calls: Sub_022556FC
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225530C f8402de9
	ldr      r0, [pc, #0xd4]          ; 02255310 d4009fe5
	mov      r2, #0x78                ; 02255314 7820a0e3
	ldr      r1, [r0]                 ; 02255318 001090e5
	add      r4, r1, #0x400           ; 0225531C 014b81e2
	ldrb     r0, [r4, #0xf4]          ; 02255320 f400d4e5
	mov      r6, r4                   ; 02255324 0460a0e1
	add      r5, r1, r0, lsl #8       ; 02255328 005481e0
	mov      r3, r5                   ; 0225532C 0530a0e1
.loc_02255330:
	ldrb     r1, [r6]                 ; 02255330 0010d6e5
	ldrb     r0, [r6, #1]             ; 02255334 0100d6e5
	add      r6, r6, #2               ; 02255338 026086e2
	subs     r2, r2, #1               ; 0225533C 012052e2
	strb     r0, [r3, #1]             ; 02255340 0100c3e5
	strb     r1, [r3], #2             ; 02255344 0210c3e4
	bne      .loc_02255330            ; 02255348 f8ffff1a
	ldrb     r0, [r4, #0xf5]          ; 0225534C f500d4e5
	mov      r6, #4                   ; 02255350 0460a0e3
	cmp      r0, #0                   ; 02255354 000050e3
	beq      .loc_02255388            ; 02255358 0a00000a
	mov      r7, #0                   ; 0225535C 0070a0e3
	mov      r1, r7                   ; 02255360 0710a0e1
	mov      r2, r6                   ; 02255364 0620a0e1
	add      r0, r5, #0xc0            ; 02255368 c00085e2
	bl       MiCpuFill8               ; 0225536C 05cbf6eb
	mov      r1, r7                   ; 02255370 0710a0e1
	mov      r2, r6                   ; 02255374 0620a0e1
	add      r0, r5, #0xc4            ; 02255378 c40085e2
	bl       MiCpuFill8               ; 0225537C 01cbf6eb
	strb     r7, [r5, #0xd0]          ; 02255380 d070c5e5
	b        .loc_022553B4            ; 02255384 0a0000ea
.loc_02255388:
	mov      r2, r6                   ; 02255388 0620a0e1
	add      r0, r4, #0xc0            ; 0225538C c00084e2
	add      r1, r5, #0xc0            ; 02255390 c01085e2
	bl       MiCpuCopy8               ; 02255394 59cbf6eb
	mov      r2, r6                   ; 02255398 0620a0e1
	add      r0, r4, #0xc4            ; 0225539C c40084e2
	add      r1, r5, #0xc4            ; 022553A0 c41085e2
	bl       MiCpuCopy8               ; 022553A4 55cbf6eb
	add      r0, r4, #0xf0            ; 022553A8 f00084e2
	bl       Memcpy_0205FA14          ; 022553AC 9829f8eb
	strb     r0, [r5, #0xd0]          ; 022553B0 d000c5e5
.loc_022553B4:
	ldrb     r0, [r4, #0xf6]          ; 022553B4 f600d4e5
	mov      r2, #8                   ; 022553B8 0820a0e3
	cmp      r0, #0                   ; 022553BC 000050e3
	beq      .loc_022553D4            ; 022553C0 0300000a
	add      r0, r5, #0xc8            ; 022553C4 c80085e2
	mov      r1, #0                   ; 022553C8 0010a0e3
	bl       MiCpuFill8               ; 022553CC edcaf6eb
	b        .loc_022553E0            ; 022553D0 020000ea
.loc_022553D4:
	add      r0, r4, #0xc8            ; 022553D4 c80084e2
	add      r1, r5, #0xc8            ; 022553D8 c81085e2
	bl       MiCpuCopy8               ; 022553DC 47cbf6eb
.loc_022553E0:
	ldrb     r0, [r4, #0xf4]          ; 022553E0 f400d4e5
	bl       Sub_022556FC             ; 022553E4 c40000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 022553E8 f880bde8
	.word    0x02264044          ; 022553EC


Sub_022553F0::
; Contains a loop
; arm at 0x022553F0, 0x100 bytes
; calls: Sub_0225530C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022553F0 f0412de9
	ldr      r1, [pc, #0xf0]          ; 022553F4 f0109fe5
	mov      r6, #0                   ; 022553F8 0060a0e3
	ldr      r4, [r1]                 ; 022553FC 004091e5
	mov      r7, r0                   ; 02255400 0070a0e1
	mov      r1, r6                   ; 02255404 0610a0e1
	add      r0, r4, #0x400           ; 02255408 010b84e2
	mov      r2, #0xef                ; 0225540C ef20a0e3
	bl       MiCpuFill8               ; 02255410 dccaf6eb
	mov      r0, r7                   ; 02255414 0700a0e1
	add      r1, r4, #0x440           ; 02255418 111d84e2
	mov      r2, #0x20                ; 0225541C 2020a0e3
	bl       MiCpuCopy8               ; 02255420 36cbf6eb
	ldr      r0, [r7, #0x20]          ; 02255424 200097e5
	cmp      r0, #1                   ; 02255428 010050e3
	beq      .loc_02255444            ; 0225542C 0400000a
	cmp      r0, #2                   ; 02255430 020050e3
	beq      .loc_02255458            ; 02255434 0700000a
	cmp      r0, #3                   ; 02255438 030050e3
	beq      .loc_0225546C            ; 0225543C 0a00000a
	b        .loc_02255480            ; 02255440 0e0000ea
.loc_02255444:
	ldrb     r0, [r4, #0x4e6]         ; 02255444 e604d4e5
	mov      r6, #5                   ; 02255448 0560a0e3
	bic      r0, r0, #3               ; 0225544C 0300c0e3
	orr      r0, r0, #1               ; 02255450 010080e3
	b        .loc_02255488            ; 02255454 0b0000ea
.loc_02255458:
	ldrb     r0, [r4, #0x4e6]         ; 02255458 e604d4e5
	mov      r6, #0xd                 ; 0225545C 0d60a0e3
	bic      r0, r0, #3               ; 02255460 0300c0e3
	orr      r0, r0, #2               ; 02255464 020080e3
	b        .loc_02255488            ; 02255468 060000ea
.loc_0225546C:
	ldrb     r0, [r4, #0x4e6]         ; 0225546C e604d4e5
	mov      r6, #0x10                ; 02255470 1060a0e3
	bic      r0, r0, #3               ; 02255474 0300c0e3
	orr      r0, r0, #3               ; 02255478 030080e3
	b        .loc_02255488            ; 0225547C 010000ea
.loc_02255480:
	ldrb     r0, [r4, #0x4e6]         ; 02255480 e604d4e5
	bic      r0, r0, #3               ; 02255484 0300c0e3
.loc_02255488:
	strb     r0, [r4, #0x4e6]         ; 02255488 e604c4e5
	ldrb     r0, [r4, #0x4e6]         ; 0225548C e604d4e5
	add      r8, r7, #0x28            ; 02255490 288087e2
	mov      r5, #0                   ; 02255494 0050a0e3
	bic      r0, r0, #0xfc            ; 02255498 fc00c0e3
	strb     r0, [r4, #0x4e6]         ; 0225549C e604c4e5
	add      r7, r4, #0x480           ; 022554A0 127d84e2
.loc_022554A4:
	mov      r2, r6                   ; 022554A4 0620a0e1
	add      r0, r8, r5, lsl #5       ; 022554A8 850288e0
	add      r1, r7, r5, lsl #4       ; 022554AC 051287e0
	bl       MiCpuCopy8               ; 022554B0 12cbf6eb
	add      r5, r5, #1               ; 022554B4 015085e2
	cmp      r5, #4                   ; 022554B8 040055e3
	blt      .loc_022554A4            ; 022554BC f8ffffba
	mov      r3, #2                   ; 022554C0 0230a0e3
	add      r0, r4, #0x4f0           ; 022554C4 4f0e84e2
	mov      r1, #0                   ; 022554C8 0010a0e3
	mov      r2, #4                   ; 022554CC 0420a0e3
	strb     r3, [r4, #0x4e7]         ; 022554D0 e734c4e5
	bl       MiCpuFill8               ; 022554D4 abcaf6eb
	mov      r0, #1                   ; 022554D8 0100a0e3
	strb     r0, [r4, #0x4f5]         ; 022554DC f504c4e5
	strb     r0, [r4, #0x4f6]         ; 022554E0 f604c4e5
	bl       Sub_0225530C             ; 022554E4 88ffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 022554E8 f081bde8
	.word    0x02264044          ; 022554EC


Sub_022554F0::
; General logic (not yet identified)
; arm at 0x022554F0, 0x118 bytes
; calls: Sub_0225530C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022554F0 f0412de9
	ldr      r1, [pc, #0x108]         ; 022554F4 08119fe5
	mov      r7, #0                   ; 022554F8 0070a0e3
	ldr      r1, [r1]                 ; 022554FC 001091e5
	mov      r8, r0                   ; 02255500 0080a0e1
	add      r4, r1, #0x400           ; 02255504 014b81e2
	mov      r0, r4                   ; 02255508 0400a0e1
	mov      r1, r7                   ; 0225550C 0710a0e1
	mov      r2, #0xef                ; 02255510 ef20a0e3
	bl       MiCpuFill8               ; 02255514 9bcaf6eb
	mov      r5, #5                   ; 02255518 0550a0e3
	mov      r0, r8                   ; 0225551C 0800a0e1
	mov      r2, r5                   ; 02255520 0520a0e1
	add      r1, r4, #0xd1            ; 02255524 d11084e2
	bl       MiCpuCopy8               ; 02255528 f4caf6eb
	mov      r2, r5                   ; 0225552C 0520a0e1
	add      r0, r8, #6               ; 02255530 060088e2
	add      r1, r4, #0xd6            ; 02255534 d61084e2
	bl       MiCpuCopy8               ; 02255538 f0caf6eb
	add      r0, r8, #0xc             ; 0225553C 0c0088e2
	add      r1, r4, #0xdb            ; 02255540 db1084e2
	mov      r2, r5                   ; 02255544 0520a0e1
	bl       MiCpuCopy8               ; 02255548 eccaf6eb
	mov      r2, r5                   ; 0225554C 0520a0e1
	add      r0, r8, #0x12            ; 02255550 120088e2
	add      r1, r4, #0xe0            ; 02255554 e01084e2
	bl       MiCpuCopy8               ; 02255558 e8caf6eb
	add      r0, r8, #0x18            ; 0225555C 180088e2
	add      r1, r4, #0x60            ; 02255560 601084e2
	mov      r6, #0x20                ; 02255564 2060a0e3
	mov      r2, r6                   ; 02255568 0620a0e1
	bl       MiCpuCopy8               ; 0225556C e3caf6eb
	add      r0, r8, #0x39            ; 02255570 390088e2
	add      r1, r4, #0x80            ; 02255574 801084e2
	mov      r5, #0xd                 ; 02255578 0d50a0e3
	mov      r2, r5                   ; 0225557C 0520a0e1
	bl       MiCpuCopy8               ; 02255580 decaf6eb
	add      r0, r8, #0x47            ; 02255584 470088e2
	add      r1, r4, #0x90            ; 02255588 901084e2
	mov      r2, r5                   ; 0225558C 0520a0e1
	bl       MiCpuCopy8               ; 02255590 dacaf6eb
	add      r0, r8, #0x55            ; 02255594 550088e2
	add      r1, r4, #0xa0            ; 02255598 a01084e2
	mov      r2, r5                   ; 0225559C 0520a0e1
	bl       MiCpuCopy8               ; 022555A0 d6caf6eb
	mov      r2, r5                   ; 022555A4 0520a0e1
	add      r0, r8, #0x63            ; 022555A8 630088e2
	add      r1, r4, #0xb0            ; 022555AC b01084e2
	bl       MiCpuCopy8               ; 022555B0 d2caf6eb
	add      r0, r8, #0x71            ; 022555B4 710088e2
	mov      r2, r6                   ; 022555B8 0620a0e1
	add      r1, r4, #0x40            ; 022555BC 401084e2
	bl       MiCpuCopy8               ; 022555C0 cecaf6eb
	mov      r1, r7                   ; 022555C4 0710a0e1
	ldrb     r2, [r4, #0xe6]          ; 022555C8 e620d4e5
	mov      r5, #1                   ; 022555CC 0150a0e3
	add      r0, r4, #0xf0            ; 022555D0 f00084e2
	bic      r2, r2, #3               ; 022555D4 0320c2e3
	orr      r2, r2, #2               ; 022555D8 022082e3
	and      r2, r2, #0xff            ; 022555DC ff2002e2
	bic      r2, r2, #0xfc            ; 022555E0 fc20c2e3
	strb     r2, [r4, #0xe6]          ; 022555E4 e620c4e5
	strb     r5, [r4, #0xe7]          ; 022555E8 e750c4e5
	mov      r2, #4                   ; 022555EC 0420a0e3
	bl       MiCpuFill8               ; 022555F0 64caf6eb
	strb     r5, [r4, #0xf5]          ; 022555F4 f550c4e5
	strb     r5, [r4, #0xf6]          ; 022555F8 f650c4e5
	bl       Sub_0225530C             ; 022555FC 42ffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02255600 f081bde8
	.word    0x02264044          ; 02255604


Thunk_02255608::
; Thunk/veneer: forwards control to another routine
; arm at 0x02255608, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02255608 04009fe5
	ldr      r0, [r0]                 ; 0225560C 000090e5
	bx       lr                       ; 02255610 1eff2fe1
	.word    0x02264044          ; 02255614


Sub_02255618::
; General logic (not yet identified)
; arm at 0x02255618, 0x3C bytes
; calls: Sub_022556FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02255618 38402de9
	ldr      r1, [pc, #0x2c]          ; 0225561C 2c109fe5
	mov      r5, r0                   ; 02255620 0050a0e1
	ldr      r0, [r1]                 ; 02255624 000091e5
	mov      r1, #0                   ; 02255628 0010a0e3
	add      r4, r0, r5, lsl #8       ; 0225562C 054480e0
	mov      r0, r4                   ; 02255630 0400a0e1
	mov      r2, #0xef                ; 02255634 ef20a0e3
	bl       MiCpuFill8               ; 02255638 52caf6eb
	mov      r1, #0xff                ; 0225563C ff10a0e3
	mov      r0, r5                   ; 02255640 0500a0e1
	strb     r1, [r4, #0xe7]          ; 02255644 e710c4e5
	bl       Sub_022556FC             ; 02255648 2b0000eb
	pop      {r3, r4, r5, pc}         ; 0225564C 3880bde8
	.word    0x02264044          ; 02255650


Sub_02255654::
; Contains a loop
; arm at 0x02255654, 0xA8 bytes
; calls: Sub_022556FC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02255654 f0402de9
	sub      sp, sp, #0x14            ; 02255658 14d04de2
	ldr      r4, [pc, #0x94]          ; 0225565C 94409fe5
	mov      r5, #0                   ; 02255660 0050a0e3
	ldr      r1, [r4]                 ; 02255664 001094e5
	mov      r0, r5                   ; 02255668 0500a0e1
	mov      r2, #0x400               ; 0225566C 012ba0e3
	bl       Memset_02007E90          ; 02255670 06caf6eb
	mov      r1, #0xff                ; 02255674 ff10a0e3
.loc_02255678:
	ldr      r0, [r4]                 ; 02255678 000094e5
	add      r0, r0, r5, lsl #8       ; 0225567C 050480e0
	add      r5, r5, #1               ; 02255680 015085e2
	strb     r1, [r0, #0xe7]          ; 02255684 e710c0e5
	cmp      r5, #3                   ; 02255688 030055e3
	blt      .loc_02255678            ; 0225568C f9ffffba
	add      r4, sp, #0               ; 02255690 00408de2
	mov      r0, r4                   ; 02255694 0400a0e1
	bl       Sub_02060834             ; 02255698 652cf8eb
	mov      r0, r4                   ; 0225569C 0400a0e1
	bl       Sub_02060150             ; 022556A0 aa2af8eb
	ldr      r4, [pc, #0x4c]          ; 022556A4 4c409fe5
	mov      r6, r0                   ; 022556A8 0060a0e1
	mov      r7, #0                   ; 022556AC 0070a0e3
	mov      r5, #0xe                 ; 022556B0 0e50a0e3
.loc_022556B4:
	ldr      r1, [r4]                 ; 022556B4 001094e5
	mov      r0, r6                   ; 022556B8 0600a0e1
	add      r1, r1, r7, lsl #8       ; 022556BC 071481e0
	mov      r2, r5                   ; 022556C0 0520a0e1
	add      r1, r1, #0xf0            ; 022556C4 f01081e2
	bl       MiCpuCopy8               ; 022556C8 8ccaf6eb
	add      r7, r7, #1               ; 022556CC 017087e2
	cmp      r7, #2                   ; 022556D0 020057e3
	blt      .loc_022556B4            ; 022556D4 f6ffffba
	mov      r4, #0                   ; 022556D8 0040a0e3
.loc_022556DC:
	mov      r0, r4                   ; 022556DC 0400a0e1
	bl       Sub_022556FC             ; 022556E0 050000eb
	add      r4, r4, #1               ; 022556E4 014084e2
	cmp      r4, #4                   ; 022556E8 040054e3
	blt      .loc_022556DC            ; 022556EC faffffba
	add      sp, sp, #0x14            ; 022556F0 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 022556F4 f080bde8
	.word    0x02264044          ; 022556F8


Sub_022556FC::
; Contains a loop
; arm at 0x022556FC, 0x150 bytes
; calls: Sub_0225BE48, Sub_0225BE6C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 022556FC f8472de9
	sub      sp, sp, #0x14            ; 02255700 14d04de2
	ldr      sb, [pc, #0x13c]         ; 02255704 3c919fe5
	mov      r8, r0                   ; 02255708 0080a0e1
	ldr      r1, [sb]                 ; 0225570C 001099e5
	mov      r4, #1                   ; 02255710 0140a0e3
	add      r0, r1, r8, lsl #8       ; 02255714 080481e0
	ldrb     r5, [r0, #0xe7]          ; 02255718 e750d0e5
	mov      r7, #0                   ; 0225571C 0070a0e3
	add      sl, sp, #4               ; 02255720 04a08de2
	mov      r0, sl                   ; 02255724 0a00a0e1
	mov      r1, r7                   ; 02255728 0710a0e1
	mov      r2, #0x10                ; 0225572C 1020a0e3
	lsl      r6, r4, r8               ; 02255730 1468a0e1
	bl       MiCpuFill8               ; 02255734 13caf6eb
	str      r4, [sl, r8, lsl #2]     ; 02255738 08418ae7
	cmp      r8, #2                   ; 0225573C 020058e3
	bgt      .loc_022557CC            ; 02255740 210000ca
	ldr      r0, [sb]                 ; 02255744 000099e5
	ldr      r1, [pc, #0xf8]          ; 02255748 f8109fe5
	ldrb     r2, [r0, #0xef]          ; 0225574C ef20d0e5
	tst      r2, r6                   ; 02255750 060012e1
	movne    r7, r4                   ; 02255754 0470a011
	cmp      r5, #0xff                ; 02255758 ff0055e3
	bne      .loc_02255790            ; 0225575C 0b00001a
	cmp      r7, #0                   ; 02255760 000057e3
	beq      .loc_02255790            ; 02255764 0900000a
	ldrb     r2, [r0, #0xef]          ; 02255768 ef20d0e5
	mvn      r3, r6                   ; 0225576C 0630e0e1
	and      r3, r3, #0xff            ; 02255770 ff3003e2
	and      r2, r2, r3               ; 02255774 032002e0
	strb     r2, [r0, #0xef]          ; 02255778 ef20c0e5
	ldr      r2, [r1]                 ; 0225577C 002091e5
	mov      r0, #1                   ; 02255780 0100a0e3
	ldrb     r1, [r2, #0x1ef]         ; 02255784 ef11d2e5
	and      r1, r1, r3               ; 02255788 031001e0
	b        .loc_022557C0            ; 0225578C 0b0000ea
.loc_02255790:
	cmp      r5, #0xff                ; 02255790 ff0055e3
	beq      .loc_022557CC            ; 02255794 0c00000a
	cmp      r7, #0                   ; 02255798 000057e3
	bne      .loc_022557CC            ; 0225579C 0a00001a
	ldrb     r2, [r0, #0xef]          ; 022557A0 ef20d0e5
	and      r3, r6, #0xff            ; 022557A4 ff3006e2
	orr      r2, r2, r3               ; 022557A8 032082e1
	strb     r2, [r0, #0xef]          ; 022557AC ef20c0e5
	ldr      r2, [r1]                 ; 022557B0 002091e5
	mov      r0, #1                   ; 022557B4 0100a0e3
	ldrb     r1, [r2, #0x1ef]         ; 022557B8 ef11d2e5
	orr      r1, r1, r3               ; 022557BC 031081e1
.loc_022557C0:
	strb     r1, [r2, #0x1ef]         ; 022557C0 ef11c2e5
	str      r0, [sp, #8]             ; 022557C4 08008de5
	str      r0, [sp, #4]             ; 022557C8 04008de5
.loc_022557CC:
	ldr      r6, [pc, #0x74]          ; 022557CC 74609fe5
	mov      r5, #0                   ; 022557D0 0050a0e3
	mov      r7, #0xfe                ; 022557D4 fe70a0e3
	add      r4, sp, #4               ; 022557D8 04408de2
.loc_022557DC:
	ldr      r0, [r4, r5, lsl #2]     ; 022557DC 050194e7
	cmp      r0, #0                   ; 022557E0 000050e3
	beq      .loc_0225580C            ; 022557E4 0800000a
	ldr      r1, [r6]                 ; 022557E8 001096e5
	mov      r2, r7                   ; 022557EC 0720a0e1
	add      r0, r1, #0xf8            ; 022557F0 f80081e2
	add      r0, r0, #0x400           ; 022557F4 010b80e2
	add      r1, r1, r5, lsl #8       ; 022557F8 051481e0
	bl       Sub_0201A594             ; 022557FC 6413f7eb
	ldr      r1, [r6]                 ; 02255800 001096e5
	add      r1, r1, r5, lsl #8       ; 02255804 051481e0
	strh     r0, [r1, #0xfe]          ; 02255808 be0fc1e1
.loc_0225580C:
	add      r5, r5, #1               ; 0225580C 015085e2
	cmp      r5, #4                   ; 02255810 040055e3
	blt      .loc_022557DC            ; 02255814 f0ffffba
	mov      r0, #0x100               ; 02255818 010ca0e3
	mov      r1, #0x20                ; 0225581C 2010a0e3
	bl       Sub_0225BE48             ; 02255820 881900eb
	mov      r2, r0                   ; 02255824 0020a0e1
	str      r2, [sp]                 ; 02255828 00208de5
	ldr      r0, [r6]                 ; 0225582C 000096e5
	add      r1, sp, #4               ; 02255830 04108de2
	bl       Timing_0205F93C          ; 02255834 4028f8eb
	add      r0, sp, #0               ; 02255838 00008de2
	bl       Sub_0225BE6C             ; 0225583C 8a1900eb
	add      sp, sp, #0x14            ; 02255840 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02255844 f887bde8
	.word    0x02264044          ; 02255848


Memcpy_0225584C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225584C, 0x88 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0225584C f8472de9
	sub      sp, sp, #4               ; 02255850 04d04de2
	add      r6, sp, #0               ; 02255854 00608de2
	mov      sb, r0                   ; 02255858 0090a0e1
	mov      r7, #0                   ; 0225585C 0070a0e3
	mov      r8, r1                   ; 02255860 0180a0e1
	mov      r0, r6                   ; 02255864 0600a0e1
	mov      r1, r7                   ; 02255868 0710a0e1
	mov      r2, #4                   ; 0225586C 0420a0e3
	bl       MiCpuFill8               ; 02255870 c4c9f6eb
	mov      sl, #0x20                ; 02255874 20a0a0e3
	mov      r5, #3                   ; 02255878 0350a0e3
	mov      r4, r7                   ; 0225587C 0740a0e1
.loc_02255880:
	add      r0, r7, r7, lsl #1       ; 02255880 870087e0
	mov      r1, r6                   ; 02255884 0610a0e1
	mov      r2, r5                   ; 02255888 0520a0e1
	add      r0, sb, r0               ; 0225588C 000089e0
	bl       MiCpuCopy8               ; 02255890 1acaf6eb
	mov      r1, r4                   ; 02255894 0410a0e1
.loc_02255898:
	ldrb     r0, [r6, r1]             ; 02255898 0100d6e7
	cmp      r0, #0                   ; 0225589C 000050e3
	bne      .loc_022558B4            ; 022558A0 0300001a
	strb     sl, [r6, r1]             ; 022558A4 01a0c6e7
	add      r1, r1, #1               ; 022558A8 011081e2
	cmp      r1, #3                   ; 022558AC 030051e3
	blt      .loc_02255898            ; 022558B0 f8ffffba
.loc_022558B4:
	mov      r0, r6                   ; 022558B4 0600a0e1
	bl       Sub_020201C0             ; 022558B8 402af7eb
	strb     r0, [r8, r7]             ; 022558BC 0700c8e7
	add      r7, r7, #1               ; 022558C0 017087e2
	cmp      r7, #4                   ; 022558C4 040057e3
	blt      .loc_02255880            ; 022558C8 ecffffba
	add      sp, sp, #4               ; 022558CC 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 022558D0 f887bde8


Sub_022558D4::
; Leaf function (calls nothing)
; arm at 0x022558D4, 0x1C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0x39                ; 022558D4 390050e3
	subls    r0, r0, #0x30            ; 022558D8 30004092
	bxls     lr                       ; 022558DC 1eff2f91
	cmp      r0, #0x46                ; 022558E0 460050e3
	subls    r0, r0, #0x37            ; 022558E4 37004092
	subhi    r0, r0, #0x57            ; 022558E8 57004082
	bx       lr                       ; 022558EC 1eff2fe1


DwcSub_022558F0::
; References strings: "sound/sound_data.sdat.l"
; Contains a loop
; arm at 0x022558F0, 0xC4 bytes
; calls: Sub_0225BE48, Sub_0225A59C, Sub_0225D0B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022558F0 f8402de9
	mov      r0, #0xac                ; 022558F4 ac00a0e3
	mov      r1, #4                   ; 022558F8 0410a0e3
	bl       Sub_0225BE48             ; 022558FC 511900eb
	ldr      r4, [pc, #0xa0]          ; 02255900 a0409fe5
	add      r1, sp, #0               ; 02255904 00108de2
	str      r0, [r4]                 ; 02255908 000084e5
	; string "sound/sound_data.sdat.l"
	ldr      r0, [pc, #0x98]          ; 0225590C 98009fe5
	mov      r2, #0x20                ; 02255910 2020a0e3
	bl       Sub_0225A59C             ; 02255914 201300eb
	ldr      r1, [r4]                 ; 02255918 001094e5
	str      r0, [r1, #0xa4]          ; 0225591C a40081e5
	bl       Sub_020256B4             ; 02255920 633ff7eb
	ldr      r0, [r4]                 ; 02255924 000094e5
	ldr      r1, [r0, #0xa4]          ; 02255928 a41090e5
	bl       Sub_020267B4             ; 0225592C a043f7eb
	mov      r7, #0                   ; 02255930 0070a0e3
	mov      r0, r7                   ; 02255934 0700a0e1
	bl       Sub_02027790             ; 02255938 9447f7eb
	ldr      r0, [r4]                 ; 0225593C 000094e5
	add      r0, r0, #0xa0            ; 02255940 a00080e2
	bl       Thunk_02025988           ; 02255944 0f40f7eb
	mov      r6, #0x7f                ; 02255948 7f60a0e3
	mov      r5, #1                   ; 0225594C 0150a0e3
	mov      r4, r7                   ; 02255950 0740a0e1
.loc_02255954:
	mov      r0, r7                   ; 02255954 0700a0e1
	mov      r1, r6                   ; 02255958 0610a0e1
	bl       SoundSub_02025844        ; 0225595C b83ff7eb
	mov      r0, r7                   ; 02255960 0700a0e1
	mov      r1, r5                   ; 02255964 0510a0e1
	bl       Sub_0202585C             ; 02255968 bb3ff7eb
	mov      r0, r7                   ; 0225596C 0700a0e1
	mov      r1, r4                   ; 02255970 0410a0e1
	bl       Sub_0202587C             ; 02255974 c03ff7eb
	add      r7, r7, #1               ; 02255978 017087e2
	cmp      r7, #0x20                ; 0225597C 200057e3
	blt      .loc_02255954            ; 02255980 f3ffffba
	; func pointer
	ldr      r1, [pc, #0x24]          ; 02255984 24109fe5
	mov      r0, r4                   ; 02255988 0400a0e1
	mov      r2, r4                   ; 0225598C 0420a0e1
	mov      r3, #0xc8                ; 02255990 c830a0e3
	bl       Sub_0225D0B4             ; 02255994 c61d00eb
	ldr      r1, [pc, #8]             ; 02255998 08109fe5
	ldr      r1, [r1]                 ; 0225599C 001091e5
	str      r0, [r1, #0xa8]          ; 022559A0 a80081e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022559A4 f880bde8
	.word    0x02264048          ; 022559A8
	; ptr to string "sound/sound_data.sdat.l"
	.word    0x022612E4          ; 022559AC
	; func pointer -> Thunk_02255A68
	.word    0x02255A68          ; 022559B0


DwcSub_022559B4::
; General logic (not yet identified)
; arm at 0x022559B4, 0x2C bytes
; calls: Sub_0225D158, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022559B4 08402de9
	ldr      r1, [pc, #0x18]          ; 022559B8 18109fe5
	mov      r0, #0                   ; 022559BC 0000a0e3
	ldr      r1, [r1]                 ; 022559C0 001091e5
	ldr      r1, [r1, #0xa8]          ; 022559C4 a81091e5
	bl       Sub_0225D158             ; 022559C8 e21d00eb
	ldr      r0, [pc, #8]             ; 022559CC 08009fe5
	bl       Sub_0225BE6C             ; 022559D0 251900eb
	pop      {r3, pc}                 ; 022559D4 0880bde8
	.word    0x02264048          ; 022559D8
	.word    0x02264048          ; 022559DC


Sub_022559E0::
; Leaf function (calls nothing)
; arm at 0x022559E0, 0x24 bytes
; called from 90 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 022559E0 14109fe5
	mov      r2, r0                   ; 022559E4 0020a0e1
	ldr      r0, [r1]                 ; 022559E8 000091e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 022559EC 0cc09fe5
	mov      r1, #0                   ; 022559F0 0010a0e3
	add      r0, r0, #0xa0            ; 022559F4 a00080e2
	bx       ip                       ; 022559F8 1cff2fe1
	.word    0x02264048          ; 022559FC
	.word    0x02027874          ; 02255A00


Sub_02255A04::
; Leaf function (calls nothing)
; arm at 0x02255A04, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 02255A04 10209fe5
	mov      r1, r0                   ; 02255A08 0010a0e1
	ldr      r0, [r2]                 ; 02255A0C 000092e5
	; func pointer
	ldr      ip, [pc, #8]             ; 02255A10 08c09fe5
	add      r0, r0, #0xa0            ; 02255A14 a00080e2
	bx       ip                       ; 02255A18 1cff2fe1
	.word    0x02264048          ; 02255A1C
	.word    0x020259B4          ; 02255A20


Sub_02255A24::
; Leaf function (calls nothing)
; arm at 0x02255A24, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 02255A24 14209fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 02255A28 14c09fe5
	ldr      r3, [r2]                 ; 02255A2C 003092e5
	mov      r2, r1                   ; 02255A30 0120a0e1
	mov      r1, r0                   ; 02255A34 0010a0e1
	add      r0, r3, #0xa0            ; 02255A38 a00083e2
	bx       ip                       ; 02255A3C 1cff2fe1
	.word    0x02264048          ; 02255A40
	.word    0x020259FC          ; 02255A44


Sub_02255A48::
; Leaf function (calls nothing)
; arm at 0x02255A48, 0x20 bytes
; called from 19 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02255A48 10009fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 02255A4C 10c09fe5
	ldr      r0, [r0]                 ; 02255A50 000090e5
	mov      r1, #0                   ; 02255A54 0010a0e3
	add      r0, r0, #0xa0            ; 02255A58 a00080e2
	bx       ip                       ; 02255A5C 1cff2fe1
	.word    0x02264048          ; 02255A60
	.word    0x02025928          ; 02255A64


Thunk_02255A68::
; Thunk/veneer: forwards control to another routine
; arm at 0x02255A68, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02255A68 00c09fe5
	bx       ip                       ; 02255A6C 1cff2fe1
	.word    0x0202573C          ; 02255A70


Sub_02255A74::
; Contains a loop
; arm at 0x02255A74, 0xFC bytes
; calls: Sub_0225BE48, Sub_0225ADC8, Memcpy_0225AC24, Sub_0225AB4C, Memcpy_0225AACC, Sub_0225D0B4, Sub_022564E4, Sub_022559E0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02255A74 f84f2de9
	str      r0, [sp]                 ; 02255A78 00008de5
	mov      r0, #0x1c                ; 02255A7C 1c00a0e3
	mov      r1, #4                   ; 02255A80 0410a0e3
	bl       Sub_0225BE48             ; 02255A84 ef1800eb
	ldr      r1, [sp]                 ; 02255A88 00109de5
	ldr      r4, [pc, #0xc8]          ; 02255A8C c8409fe5
	add      r3, r1, r1, lsl #2       ; 02255A90 013181e0
	; ptr 0x02260330
	ldr      r2, [pc, #0xc4]          ; 02255A94 c4209fe5
	; ptr 0x0226033F
	ldr      r1, [pc, #0xc4]          ; 02255A98 c4109fe5
	mov      r8, #0                   ; 02255A9C 0080a0e3
	mvn      r7, #0                   ; 02255AA0 0070e0e3
	; ptr 0x0226034E
	ldr      fp, [pc, #0xbc]          ; 02255AA4 bcb09fe5
	str      r0, [r4, #4]             ; 02255AA8 040084e5
	add      sb, r2, r3               ; 02255AAC 039082e0
	add      sl, r1, r3               ; 02255AB0 03a081e0
	sub      r5, r7, #0x29            ; 02255AB4 295047e2
	mov      r6, r8                   ; 02255AB8 0860a0e1
.loc_02255ABC:
	ldrb     r1, [sb, r8]             ; 02255ABC 0810d9e7
	mov      r0, #1                   ; 02255AC0 0100a0e3
	mov      r2, r0                   ; 02255AC4 0020a0e1
	bl       Sub_0225ADC8             ; 02255AC8 be1400eb
	ldr      r2, [r4, #4]             ; 02255ACC 042094e5
	mov      r1, r7                   ; 02255AD0 0710a0e1
	str      r0, [r2, r8, lsl #2]     ; 02255AD4 080182e7
	ldr      r0, [r4, #4]             ; 02255AD8 040094e5
	mov      r2, r6                   ; 02255ADC 0620a0e1
	ldr      r0, [r0, r8, lsl #2]     ; 02255AE0 080190e7
	bl       Memcpy_0225AC24          ; 02255AE4 4e1400eb
	ldr      r0, [r4, #4]             ; 02255AE8 040094e5
	add      r3, fp, r8, lsl #2       ; 02255AEC 08318be0
	ldrh     r3, [r3, #2]             ; 02255AF0 b230d3e1
	ldr      r0, [r0, r8, lsl #2]     ; 02255AF4 080190e7
	mov      r1, r7                   ; 02255AF8 0710a0e1
	mov      r2, r5                   ; 02255AFC 0520a0e1
	bl       Sub_0225AB4C             ; 02255B00 111400eb
	ldr      r0, [r4, #4]             ; 02255B04 040094e5
	ldrb     r3, [sl, r8]             ; 02255B08 0830dae7
	ldr      r0, [r0, r8, lsl #2]     ; 02255B0C 080190e7
	mov      r1, r7                   ; 02255B10 0710a0e1
	mov      r2, r6                   ; 02255B14 0620a0e1
	bl       Memcpy_0225AACC          ; 02255B18 eb1300eb
	add      r8, r8, #1               ; 02255B1C 018088e2
	cmp      r8, #5                   ; 02255B20 050058e3
	blt      .loc_02255ABC            ; 02255B24 e4ffffba
	; func pointer
	ldr      r1, [pc, #0x3c]          ; 02255B28 3c109fe5
	mov      r0, r6                   ; 02255B2C 0600a0e1
	mov      r2, r6                   ; 02255B30 0620a0e1
	mov      r3, #0x78                ; 02255B34 7830a0e3
	bl       Sub_0225D0B4             ; 02255B38 5d1d00eb
	ldr      r1, [pc, #0x18]          ; 02255B3C 18109fe5
	ldr      r1, [r1, #4]             ; 02255B40 041091e5
	str      r0, [r1, #0x14]          ; 02255B44 140081e5
	ldr      r0, [sp]                 ; 02255B48 00009de5
	bl       Sub_022564E4             ; 02255B4C 640200eb
	mov      r0, #0xd                 ; 02255B50 0d00a0e3
	bl       Sub_022559E0             ; 02255B54 a1ffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255B58 f88fbde8
	.word    0x0226404C          ; 02255B5C
	.word    0x02260330          ; 02255B60
	.word    0x0226033F          ; 02255B64
	.word    0x0226034E          ; 02255B68
	; func pointer -> Sub_02255B70
	.word    0x02255B70          ; 02255B6C


Sub_02255B70::
; Contains a loop
; arm at 0x02255B70, 0xE0 bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02255B70 f0412de9
	sub      sp, sp, #8               ; 02255B74 08d04de2
	ldr      r6, [pc, #0xc4]          ; 02255B78 c4609fe5
	mov      r4, #0                   ; 02255B7C 0040a0e3
	ldr      r1, [r6, #4]             ; 02255B80 041096e5
	mov      r5, r0                   ; 02255B84 0050a0e1
	ldr      r0, [r1]                 ; 02255B88 000091e5
	add      r2, sp, #4               ; 02255B8C 04208de2
	add      r3, sp, #0               ; 02255B90 00308de2
	mov      r1, r4                   ; 02255B94 0410a0e1
	bl       Sub_0225AC84             ; 02255B98 391400eb
	ldr      r0, [sp, #4]             ; 02255B9C 04009de5
	add      r0, r0, #8               ; 02255BA0 080080e2
	str      r0, [sp, #4]             ; 02255BA4 04008de5
	cmp      r0, #0x20                ; 02255BA8 200050e3
	blt      .loc_02255BB8            ; 02255BAC 010000ba
	cmp      r0, #0x100               ; 02255BB0 010c50e3
	ble      .loc_02255BF8            ; 02255BB4 0f0000da
.loc_02255BB8:
	; ptr 0x0226034E
	ldr      r5, [pc, #0x88]          ; 02255BB8 88509fe5
	ldr      r4, [pc, #0x80]          ; 02255BBC 80409fe5
	mov      r7, #0                   ; 02255BC0 0070a0e3
	mvn      r6, #0                   ; 02255BC4 0060e0e3
.loc_02255BC8:
	add      r0, r5, r7, lsl #2       ; 02255BC8 070185e0
	ldr      r1, [r4, #4]             ; 02255BCC 041094e5
	ldrh     r3, [r0, #2]             ; 02255BD0 b230d0e1
	ldr      r0, [r1, r7, lsl #2]     ; 02255BD4 070191e7
	ldr      r2, [sp, #4]             ; 02255BD8 04209de5
	mov      r1, r6                   ; 02255BDC 0610a0e1
	bl       Sub_0225AB4C             ; 02255BE0 d91300eb
	add      r7, r7, #1               ; 02255BE4 017087e2
	cmp      r7, #5                   ; 02255BE8 050057e3
	blt      .loc_02255BC8            ; 02255BEC f5ffffba
	add      sp, sp, #8               ; 02255BF0 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02255BF4 f081bde8
.loc_02255BF8:
	mov      r0, #0x20                ; 02255BF8 2000a0e3
	; ptr 0x0226034E
	ldr      r7, [pc, #0x44]          ; 02255BFC 44709fe5
	str      r0, [sp, #4]             ; 02255C00 04008de5
	mvn      r8, #0                   ; 02255C04 0080e0e3
.loc_02255C08:
	add      r0, r7, r4, lsl #2       ; 02255C08 040187e0
	ldr      r1, [r6, #4]             ; 02255C0C 041096e5
	ldrh     r3, [r0, #2]             ; 02255C10 b230d0e1
	ldr      r0, [r1, r4, lsl #2]     ; 02255C14 040191e7
	ldr      r2, [sp, #4]             ; 02255C18 04209de5
	mov      r1, r8                   ; 02255C1C 0810a0e1
	bl       Sub_0225AB4C             ; 02255C20 c91300eb
	add      r4, r4, #1               ; 02255C24 014084e2
	cmp      r4, #5                   ; 02255C28 050054e3
	blt      .loc_02255C08            ; 02255C2C f5ffffba
	; func pointer
	ldr      r1, [pc, #0x14]          ; 02255C30 14109fe5
	mov      r0, r5                   ; 02255C34 0500a0e1
	bl       Thunk_0225D150           ; 02255C38 441d00eb
	add      sp, sp, #8               ; 02255C3C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02255C40 f081bde8
	.word    0x0226404C          ; 02255C44
	.word    0x0226034E          ; 02255C48
	; func pointer -> Sub_02255C50
	.word    0x02255C50          ; 02255C4C


Sub_02255C50::
; Contains a loop
; arm at 0x02255C50, 0xE0 bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02255C50 f0412de9
	sub      sp, sp, #8               ; 02255C54 08d04de2
	ldr      r5, [pc, #0xc4]          ; 02255C58 c4509fe5
	mov      r4, r0                   ; 02255C5C 0040a0e1
	ldr      r0, [r5, #4]             ; 02255C60 040095e5
	add      r2, sp, #4               ; 02255C64 04208de2
	ldr      r0, [r0, #4]             ; 02255C68 040090e5
	add      r3, sp, #0               ; 02255C6C 00308de2
	mov      r1, #0                   ; 02255C70 0010a0e3
	bl       Sub_0225AC84             ; 02255C74 021400eb
	ldr      r0, [sp, #4]             ; 02255C78 04009de5
	add      r0, r0, #8               ; 02255C7C 080080e2
	str      r0, [sp, #4]             ; 02255C80 04008de5
	cmp      r0, #0x50                ; 02255C84 500050e3
	blt      .loc_02255C94            ; 02255C88 010000ba
	cmp      r0, #0x100               ; 02255C8C 010c50e3
	ble      .loc_02255CD4            ; 02255C90 0f0000da
.loc_02255C94:
	; ptr 0x0226034E
	ldr      r5, [pc, #0x8c]          ; 02255C94 8c509fe5
	ldr      r4, [pc, #0x84]          ; 02255C98 84409fe5
	mov      r7, #1                   ; 02255C9C 0170a0e3
	mvn      r6, #0                   ; 02255CA0 0060e0e3
.loc_02255CA4:
	add      r0, r5, r7, lsl #2       ; 02255CA4 070185e0
	ldr      r1, [r4, #4]             ; 02255CA8 041094e5
	ldrh     r3, [r0, #2]             ; 02255CAC b230d0e1
	ldr      r0, [r1, r7, lsl #2]     ; 02255CB0 070191e7
	ldr      r2, [sp, #4]             ; 02255CB4 04209de5
	mov      r1, r6                   ; 02255CB8 0610a0e1
	bl       Sub_0225AB4C             ; 02255CBC a21300eb
	add      r7, r7, #1               ; 02255CC0 017087e2
	cmp      r7, #5                   ; 02255CC4 050057e3
	blt      .loc_02255CA4            ; 02255CC8 f5ffffba
	add      sp, sp, #8               ; 02255CCC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02255CD0 f081bde8
.loc_02255CD4:
	mov      r0, #0x50                ; 02255CD4 5000a0e3
	; ptr 0x0226034E
	ldr      r6, [pc, #0x48]          ; 02255CD8 48609fe5
	str      r0, [sp, #4]             ; 02255CDC 04008de5
	mov      r8, #1                   ; 02255CE0 0180a0e3
	mvn      r7, #0                   ; 02255CE4 0070e0e3
.loc_02255CE8:
	add      r0, r6, r8, lsl #2       ; 02255CE8 080186e0
	ldr      r1, [r5, #4]             ; 02255CEC 041095e5
	ldrh     r3, [r0, #2]             ; 02255CF0 b230d0e1
	ldr      r0, [r1, r8, lsl #2]     ; 02255CF4 080191e7
	ldr      r2, [sp, #4]             ; 02255CF8 04209de5
	mov      r1, r7                   ; 02255CFC 0710a0e1
	bl       Sub_0225AB4C             ; 02255D00 911300eb
	add      r8, r8, #1               ; 02255D04 018088e2
	cmp      r8, #5                   ; 02255D08 050058e3
	blt      .loc_02255CE8            ; 02255D0C f5ffffba
	; func pointer
	ldr      r1, [pc, #0x14]          ; 02255D10 14109fe5
	mov      r0, r4                   ; 02255D14 0400a0e1
	bl       Thunk_0225D150           ; 02255D18 0c1d00eb
	add      sp, sp, #8               ; 02255D1C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02255D20 f081bde8
	.word    0x0226404C          ; 02255D24
	.word    0x0226034E          ; 02255D28
	; func pointer -> Sub_02255D30
	.word    0x02255D30          ; 02255D2C


Sub_02255D30::
; Contains a loop
; arm at 0x02255D30, 0xE0 bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02255D30 f0412de9
	sub      sp, sp, #8               ; 02255D34 08d04de2
	ldr      r5, [pc, #0xc4]          ; 02255D38 c4509fe5
	mov      r4, r0                   ; 02255D3C 0040a0e1
	ldr      r0, [r5, #4]             ; 02255D40 040095e5
	add      r2, sp, #4               ; 02255D44 04208de2
	ldr      r0, [r0, #8]             ; 02255D48 080090e5
	add      r3, sp, #0               ; 02255D4C 00308de2
	mov      r1, #0                   ; 02255D50 0010a0e3
	bl       Sub_0225AC84             ; 02255D54 ca1300eb
	ldr      r0, [sp, #4]             ; 02255D58 04009de5
	add      r0, r0, #8               ; 02255D5C 080080e2
	str      r0, [sp, #4]             ; 02255D60 04008de5
	cmp      r0, #0x68                ; 02255D64 680050e3
	blt      .loc_02255D74            ; 02255D68 010000ba
	cmp      r0, #0x100               ; 02255D6C 010c50e3
	ble      .loc_02255DB4            ; 02255D70 0f0000da
.loc_02255D74:
	; ptr 0x0226034E
	ldr      r5, [pc, #0x8c]          ; 02255D74 8c509fe5
	ldr      r4, [pc, #0x84]          ; 02255D78 84409fe5
	mov      r7, #2                   ; 02255D7C 0270a0e3
	mvn      r6, #0                   ; 02255D80 0060e0e3
.loc_02255D84:
	add      r0, r5, r7, lsl #2       ; 02255D84 070185e0
	ldr      r1, [r4, #4]             ; 02255D88 041094e5
	ldrh     r3, [r0, #2]             ; 02255D8C b230d0e1
	ldr      r0, [r1, r7, lsl #2]     ; 02255D90 070191e7
	ldr      r2, [sp, #4]             ; 02255D94 04209de5
	mov      r1, r6                   ; 02255D98 0610a0e1
	bl       Sub_0225AB4C             ; 02255D9C 6a1300eb
	add      r7, r7, #1               ; 02255DA0 017087e2
	cmp      r7, #5                   ; 02255DA4 050057e3
	blt      .loc_02255D84            ; 02255DA8 f5ffffba
	add      sp, sp, #8               ; 02255DAC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02255DB0 f081bde8
.loc_02255DB4:
	mov      r0, #0x68                ; 02255DB4 6800a0e3
	; ptr 0x0226034E
	ldr      r6, [pc, #0x48]          ; 02255DB8 48609fe5
	str      r0, [sp, #4]             ; 02255DBC 04008de5
	mov      r8, #2                   ; 02255DC0 0280a0e3
	mvn      r7, #0                   ; 02255DC4 0070e0e3
.loc_02255DC8:
	add      r0, r6, r8, lsl #2       ; 02255DC8 080186e0
	ldr      r1, [r5, #4]             ; 02255DCC 041095e5
	ldrh     r3, [r0, #2]             ; 02255DD0 b230d0e1
	ldr      r0, [r1, r8, lsl #2]     ; 02255DD4 080191e7
	ldr      r2, [sp, #4]             ; 02255DD8 04209de5
	mov      r1, r7                   ; 02255DDC 0710a0e1
	bl       Sub_0225AB4C             ; 02255DE0 591300eb
	add      r8, r8, #1               ; 02255DE4 018088e2
	cmp      r8, #5                   ; 02255DE8 050058e3
	blt      .loc_02255DC8            ; 02255DEC f5ffffba
	; func pointer
	ldr      r1, [pc, #0x14]          ; 02255DF0 14109fe5
	mov      r0, r4                   ; 02255DF4 0400a0e1
	bl       Thunk_0225D150           ; 02255DF8 d41c00eb
	add      sp, sp, #8               ; 02255DFC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02255E00 f081bde8
	.word    0x0226404C          ; 02255E04
	.word    0x0226034E          ; 02255E08
	; func pointer -> Sub_02255E10
	.word    0x02255E10          ; 02255E0C


Sub_02255E10::
; Contains a loop
; arm at 0x02255E10, 0xE0 bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02255E10 f0412de9
	sub      sp, sp, #8               ; 02255E14 08d04de2
	ldr      r5, [pc, #0xc4]          ; 02255E18 c4509fe5
	mov      r4, r0                   ; 02255E1C 0040a0e1
	ldr      r0, [r5, #4]             ; 02255E20 040095e5
	add      r2, sp, #4               ; 02255E24 04208de2
	ldr      r0, [r0, #0xc]           ; 02255E28 0c0090e5
	add      r3, sp, #0               ; 02255E2C 00308de2
	mov      r1, #0                   ; 02255E30 0010a0e3
	bl       Sub_0225AC84             ; 02255E34 921300eb
	ldr      r0, [sp, #4]             ; 02255E38 04009de5
	add      r0, r0, #8               ; 02255E3C 080080e2
	str      r0, [sp, #4]             ; 02255E40 04008de5
	cmp      r0, #0x98                ; 02255E44 980050e3
	blt      .loc_02255E54            ; 02255E48 010000ba
	cmp      r0, #0x100               ; 02255E4C 010c50e3
	ble      .loc_02255E94            ; 02255E50 0f0000da
.loc_02255E54:
	; ptr 0x0226034E
	ldr      r5, [pc, #0x8c]          ; 02255E54 8c509fe5
	ldr      r4, [pc, #0x84]          ; 02255E58 84409fe5
	mov      r7, #3                   ; 02255E5C 0370a0e3
	mvn      r6, #0                   ; 02255E60 0060e0e3
.loc_02255E64:
	add      r0, r5, r7, lsl #2       ; 02255E64 070185e0
	ldr      r1, [r4, #4]             ; 02255E68 041094e5
	ldrh     r3, [r0, #2]             ; 02255E6C b230d0e1
	ldr      r0, [r1, r7, lsl #2]     ; 02255E70 070191e7
	ldr      r2, [sp, #4]             ; 02255E74 04209de5
	mov      r1, r6                   ; 02255E78 0610a0e1
	bl       Sub_0225AB4C             ; 02255E7C 321300eb
	add      r7, r7, #1               ; 02255E80 017087e2
	cmp      r7, #5                   ; 02255E84 050057e3
	blt      .loc_02255E64            ; 02255E88 f5ffffba
	add      sp, sp, #8               ; 02255E8C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02255E90 f081bde8
.loc_02255E94:
	mov      r0, #0x98                ; 02255E94 9800a0e3
	; ptr 0x0226034E
	ldr      r6, [pc, #0x48]          ; 02255E98 48609fe5
	str      r0, [sp, #4]             ; 02255E9C 04008de5
	mov      r8, #3                   ; 02255EA0 0380a0e3
	mvn      r7, #0                   ; 02255EA4 0070e0e3
.loc_02255EA8:
	add      r0, r6, r8, lsl #2       ; 02255EA8 080186e0
	ldr      r1, [r5, #4]             ; 02255EAC 041095e5
	ldrh     r3, [r0, #2]             ; 02255EB0 b230d0e1
	ldr      r0, [r1, r8, lsl #2]     ; 02255EB4 080191e7
	ldr      r2, [sp, #4]             ; 02255EB8 04209de5
	mov      r1, r7                   ; 02255EBC 0710a0e1
	bl       Sub_0225AB4C             ; 02255EC0 211300eb
	add      r8, r8, #1               ; 02255EC4 018088e2
	cmp      r8, #5                   ; 02255EC8 050058e3
	blt      .loc_02255EA8            ; 02255ECC f5ffffba
	; func pointer
	ldr      r1, [pc, #0x14]          ; 02255ED0 14109fe5
	mov      r0, r4                   ; 02255ED4 0400a0e1
	bl       Thunk_0225D150           ; 02255ED8 9c1c00eb
	add      sp, sp, #8               ; 02255EDC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02255EE0 f081bde8
	.word    0x0226404C          ; 02255EE4
	.word    0x0226034E          ; 02255EE8
	; func pointer -> Sub_02255EF0
	.word    0x02255EF0          ; 02255EEC


Sub_02255EF0::
; General logic (not yet identified)
; arm at 0x02255EF0, 0x9C bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02255EF0 38402de9
	sub      sp, sp, #8               ; 02255EF4 08d04de2
	ldr      r4, [pc, #0x84]          ; 02255EF8 84409fe5
	mov      r5, r0                   ; 02255EFC 0050a0e1
	ldr      r0, [r4, #4]             ; 02255F00 040094e5
	add      r2, sp, #4               ; 02255F04 04208de2
	ldr      r0, [r0, #0x10]          ; 02255F08 100090e5
	add      r3, sp, #0               ; 02255F0C 00308de2
	mov      r1, #0                   ; 02255F10 0010a0e3
	bl       Sub_0225AC84             ; 02255F14 5a1300eb
	ldr      r0, [sp, #4]             ; 02255F18 04009de5
	add      r2, r0, #8               ; 02255F1C 082080e2
	str      r2, [sp, #4]             ; 02255F20 04208de5
	cmp      r2, #0xb0                ; 02255F24 b00052e3
	blt      .loc_02255F34            ; 02255F28 010000ba
	cmp      r2, #0x100               ; 02255F2C 010c52e3
	ble      .loc_02255F54            ; 02255F30 070000da
.loc_02255F34:
	ldr      r0, [pc, #0x48]          ; 02255F34 48009fe5
	mvn      r1, #0                   ; 02255F38 0010e0e3
	ldr      r0, [r0, #4]             ; 02255F3C 040090e5
	mov      r3, #0x21                ; 02255F40 2130a0e3
	ldr      r0, [r0, #0x10]          ; 02255F44 100090e5
	bl       Sub_0225AB4C             ; 02255F48 ff1200eb
	add      sp, sp, #8               ; 02255F4C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02255F50 3880bde8
.loc_02255F54:
	mov      r2, #0xb0                ; 02255F54 b020a0e3
	ldr      r0, [r4, #4]             ; 02255F58 040094e5
	str      r2, [sp, #4]             ; 02255F5C 04208de5
	ldr      r0, [r0, #0x10]          ; 02255F60 100090e5
	sub      r1, r2, #0xb1            ; 02255F64 b11042e2
	mov      r3, #0x21                ; 02255F68 2130a0e3
	bl       Sub_0225AB4C             ; 02255F6C f61200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02255F70 10109fe5
	mov      r0, r5                   ; 02255F74 0500a0e1
	bl       Thunk_0225D150           ; 02255F78 741c00eb
	add      sp, sp, #8               ; 02255F7C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02255F80 3880bde8
	.word    0x0226404C          ; 02255F84
	; func pointer -> Sub_02255F8C
	.word    0x02255F8C          ; 02255F88


Sub_02255F8C::
; General logic (not yet identified)
; arm at 0x02255F8C, 0x28 bytes
; calls: Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02255F8C 10402de9
	mov      r4, #0                   ; 02255F90 0040a0e3
	mov      r1, r0                   ; 02255F94 0010a0e1
	mov      r0, r4                   ; 02255F98 0400a0e1
	bl       Sub_0225D158             ; 02255F9C 6d1c00eb
	ldr      r0, [pc, #8]             ; 02255FA0 08009fe5
	ldr      r0, [r0, #4]             ; 02255FA4 040090e5
	str      r4, [r0, #0x14]          ; 02255FA8 144080e5
	pop      {r4, pc}                 ; 02255FAC 1080bde8
	.word    0x0226404C          ; 02255FB0


Sub_02255FB4::
; General logic (not yet identified)
; arm at 0x02255FB4, 0x3C bytes
; calls: Sub_0225D0B4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02255FB4 10402de9
	ldr      r4, [pc, #0x28]          ; 02255FB8 28409fe5
	mov      r0, #0                   ; 02255FBC 0000a0e3
	ldr      r3, [r4, #4]             ; 02255FC0 043094e5
	mov      ip, #1                   ; 02255FC4 01c0a0e3
	; func pointer
	ldr      r1, [pc, #0x1c]          ; 02255FC8 1c109fe5
	mov      r2, r0                   ; 02255FCC 0020a0e1
	strb     ip, [r3, #0x18]          ; 02255FD0 18c0c3e5
	mov      r3, #0x78                ; 02255FD4 7830a0e3
	bl       Sub_0225D0B4             ; 02255FD8 351c00eb
	ldr      r1, [r4, #4]             ; 02255FDC 041094e5
	str      r0, [r1, #0x14]          ; 02255FE0 140081e5
	pop      {r4, pc}                 ; 02255FE4 1080bde8
	.word    0x0226404C          ; 02255FE8
	; func pointer -> Sub_022560D8
	.word    0x022560D8          ; 02255FEC


Sub_02255FF0::
; Contains a loop
; arm at 0x02255FF0, 0xC8 bytes
; calls: Thunk_0225AA14, Memcpy_0225AD08, Memcpy_0225AC24, Sub_0225AB4C, Memcpy_0225AACC, Sub_022564E4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02255FF0 f84f2de9
	str      r0, [sp]                 ; 02255FF4 00008de5
	add      r2, r0, r0, lsl #2       ; 02255FF8 002180e0
	; ptr 0x02260330
	ldr      r1, [pc, #0xa4]          ; 02255FFC a4109fe5
	; ptr 0x0226033F
	ldr      r0, [pc, #0xa4]          ; 02256000 a4009fe5
	mov      r8, #0                   ; 02256004 0080a0e3
	; ptr 0x0226034E
	ldr      r5, [pc, #0xa0]          ; 02256008 a0509fe5
	ldr      r4, [pc, #0xa0]          ; 0225600C a0409fe5
	add      sb, r1, r2               ; 02256010 029081e0
	add      sl, r0, r2               ; 02256014 02a080e0
	mov      r7, r8                   ; 02256018 0870a0e1
	mov      fp, #1                   ; 0225601C 01b0a0e3
	mvn      r6, #0                   ; 02256020 0060e0e3
.loc_02256024:
	ldr      r0, [r4, #4]             ; 02256024 040094e5
	mov      r1, r7                   ; 02256028 0710a0e1
	ldr      r0, [r0, r8, lsl #2]     ; 0225602C 080190e7
	bl       Thunk_0225AA14           ; 02256030 771200eb
	mov      r2, r0                   ; 02256034 0020a0e1
	mov      r0, fp                   ; 02256038 0b00a0e1
	ldrb     r1, [sb, r8]             ; 0225603C 0810d9e7
	bl       Memcpy_0225AD08          ; 02256040 301300eb
	ldr      r0, [r4, #4]             ; 02256044 040094e5
	mov      r1, r6                   ; 02256048 0610a0e1
	ldr      r0, [r0, r8, lsl #2]     ; 0225604C 080190e7
	mov      r2, r7                   ; 02256050 0720a0e1
	bl       Memcpy_0225AC24          ; 02256054 f21200eb
	ldr      r0, [r4, #4]             ; 02256058 040094e5
	lsl      r1, r8, #2               ; 0225605C 0811a0e1
	ldr      r0, [r0, r8, lsl #2]     ; 02256060 080190e7
	ldrh     r2, [r5, r1]             ; 02256064 b12095e1
	mov      r1, r6                   ; 02256068 0610a0e1
	add      r3, r5, r8, lsl #2       ; 0225606C 083185e0
	ldrh     r3, [r3, #2]             ; 02256070 b230d3e1
	bl       Sub_0225AB4C             ; 02256074 b41200eb
	ldr      r0, [r4, #4]             ; 02256078 040094e5
	mov      r1, r6                   ; 0225607C 0610a0e1
	ldr      r0, [r0, r8, lsl #2]     ; 02256080 080190e7
	mov      r2, r7                   ; 02256084 0720a0e1
	ldrb     r3, [sl, r8]             ; 02256088 0830dae7
	bl       Memcpy_0225AACC          ; 0225608C 8e1200eb
	add      r8, r8, #2               ; 02256090 028088e2
	cmp      r8, #5                   ; 02256094 050058e3
	blt      .loc_02256024            ; 02256098 e1ffffba
	ldr      r0, [sp]                 ; 0225609C 00009de5
	bl       Sub_022564E4             ; 022560A0 0f0100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022560A4 f88fbde8
	.word    0x02260330          ; 022560A8
	.word    0x0226033F          ; 022560AC
	.word    0x0226034E          ; 022560B0
	.word    0x0226404C          ; 022560B4


Sub_022560B8::
; Leaf function (calls nothing)
; arm at 0x022560B8, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 022560B8 14009fe5
	ldr      r0, [r0, #4]             ; 022560BC 040090e5
	ldr      r0, [r0, #0x14]          ; 022560C0 140090e5
	cmp      r0, #0                   ; 022560C4 000050e3
	movne    r0, #1                   ; 022560C8 0100a013
	moveq    r0, #0                   ; 022560CC 0000a003
	bx       lr                       ; 022560D0 1eff2fe1
	.word    0x0226404C          ; 022560D4


Sub_022560D8::
; General logic (not yet identified)
; arm at 0x022560D8, 0x90 bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022560D8 70402de9
	sub      sp, sp, #8               ; 022560DC 08d04de2
	ldr      r4, [pc, #0x78]          ; 022560E0 78409fe5
	mov      r5, #0                   ; 022560E4 0050a0e3
	ldr      r1, [r4, #4]             ; 022560E8 041094e5
	mov      r6, r0                   ; 022560EC 0060a0e1
	ldr      r0, [r1, #0x10]          ; 022560F0 100091e5
	add      r2, sp, #4               ; 022560F4 04208de2
	add      r3, sp, #0               ; 022560F8 00308de2
	mov      r1, r5                   ; 022560FC 0510a0e1
	bl       Sub_0225AC84             ; 02256100 df1200eb
	ldr      r0, [sp, #4]             ; 02256104 04009de5
	mov      r3, #0x21                ; 02256108 2130a0e3
	sub      r2, r0, #8               ; 0225610C 082040e2
	str      r2, [sp, #4]             ; 02256110 04208de5
	cmp      r2, #0x98                ; 02256114 980052e3
	ble      .loc_02256134            ; 02256118 050000da
	ldr      r0, [r4, #4]             ; 0225611C 040094e5
	sub      r1, r5, #1               ; 02256120 011045e2
	ldr      r0, [r0, #0x10]          ; 02256124 100090e5
	bl       Sub_0225AB4C             ; 02256128 871200eb
	add      sp, sp, #8               ; 0225612C 08d08de2
	pop      {r4, r5, r6, pc}         ; 02256130 7080bde8
.loc_02256134:
	mov      r2, #0x98                ; 02256134 9820a0e3
	ldr      r0, [r4, #4]             ; 02256138 040094e5
	str      r2, [sp, #4]             ; 0225613C 04208de5
	ldr      r0, [r0, #0x10]          ; 02256140 100090e5
	sub      r1, r2, #0x99            ; 02256144 991042e2
	bl       Sub_0225AB4C             ; 02256148 7f1200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 0225614C 10109fe5
	mov      r0, r6                   ; 02256150 0600a0e1
	bl       Thunk_0225D150           ; 02256154 fd1b00eb
	add      sp, sp, #8               ; 02256158 08d08de2
	pop      {r4, r5, r6, pc}         ; 0225615C 7080bde8
	.word    0x0226404C          ; 02256160
	; func pointer -> Sub_02256168
	.word    0x02256168          ; 02256164


Sub_02256168::
; Contains a loop
; arm at 0x02256168, 0xD4 bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02256168 f0412de9
	sub      sp, sp, #8               ; 0225616C 08d04de2
	ldr      r5, [pc, #0xb8]          ; 02256170 b8509fe5
	mov      r4, r0                   ; 02256174 0040a0e1
	ldr      r0, [r5, #4]             ; 02256178 040095e5
	add      r2, sp, #4               ; 0225617C 04208de2
	ldr      r0, [r0, #0xc]           ; 02256180 0c0090e5
	add      r3, sp, #0               ; 02256184 00308de2
	mov      r1, #0                   ; 02256188 0010a0e3
	bl       Sub_0225AC84             ; 0225618C bc1200eb
	ldr      r0, [sp, #4]             ; 02256190 04009de5
	sub      r0, r0, #8               ; 02256194 080040e2
	str      r0, [sp, #4]             ; 02256198 04008de5
	cmp      r0, #0x68                ; 0225619C 680050e3
	ble      .loc_022561E0            ; 022561A0 0e0000da
	; ptr 0x0226034E
	ldr      r4, [pc, #0x88]          ; 022561A4 88409fe5
	mov      r7, #3                   ; 022561A8 0370a0e3
	mvn      r6, #0                   ; 022561AC 0060e0e3
.loc_022561B0:
	add      r0, r4, r7, lsl #2       ; 022561B0 070184e0
	ldr      r1, [r5, #4]             ; 022561B4 041095e5
	ldrh     r3, [r0, #2]             ; 022561B8 b230d0e1
	ldr      r0, [r1, r7, lsl #2]     ; 022561BC 070191e7
	ldr      r2, [sp, #4]             ; 022561C0 04209de5
	mov      r1, r6                   ; 022561C4 0610a0e1
	bl       Sub_0225AB4C             ; 022561C8 5f1200eb
	add      r7, r7, #1               ; 022561CC 017087e2
	cmp      r7, #5                   ; 022561D0 050057e3
	blt      .loc_022561B0            ; 022561D4 f5ffffba
	add      sp, sp, #8               ; 022561D8 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022561DC f081bde8
.loc_022561E0:
	mov      r0, #0x68                ; 022561E0 6800a0e3
	; ptr 0x0226034E
	ldr      r6, [pc, #0x48]          ; 022561E4 48609fe5
	str      r0, [sp, #4]             ; 022561E8 04008de5
	mov      r8, #3                   ; 022561EC 0380a0e3
	mvn      r7, #0                   ; 022561F0 0070e0e3
.loc_022561F4:
	add      r0, r6, r8, lsl #2       ; 022561F4 080186e0
	ldr      r1, [r5, #4]             ; 022561F8 041095e5
	ldrh     r3, [r0, #2]             ; 022561FC b230d0e1
	ldr      r0, [r1, r8, lsl #2]     ; 02256200 080191e7
	ldr      r2, [sp, #4]             ; 02256204 04209de5
	mov      r1, r7                   ; 02256208 0710a0e1
	bl       Sub_0225AB4C             ; 0225620C 4e1200eb
	add      r8, r8, #1               ; 02256210 018088e2
	cmp      r8, #5                   ; 02256214 050058e3
	blt      .loc_022561F4            ; 02256218 f5ffffba
	; func pointer
	ldr      r1, [pc, #0x14]          ; 0225621C 14109fe5
	mov      r0, r4                   ; 02256220 0400a0e1
	bl       Thunk_0225D150           ; 02256224 c91b00eb
	add      sp, sp, #8               ; 02256228 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0225622C f081bde8
	.word    0x0226404C          ; 02256230
	.word    0x0226034E          ; 02256234
	; func pointer -> Sub_0225623C
	.word    0x0225623C          ; 02256238


Sub_0225623C::
; Contains a loop
; arm at 0x0225623C, 0xD4 bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225623C f0412de9
	sub      sp, sp, #8               ; 02256240 08d04de2
	ldr      r5, [pc, #0xb8]          ; 02256244 b8509fe5
	mov      r4, r0                   ; 02256248 0040a0e1
	ldr      r0, [r5, #4]             ; 0225624C 040095e5
	add      r2, sp, #4               ; 02256250 04208de2
	ldr      r0, [r0, #8]             ; 02256254 080090e5
	add      r3, sp, #0               ; 02256258 00308de2
	mov      r1, #0                   ; 0225625C 0010a0e3
	bl       Sub_0225AC84             ; 02256260 871200eb
	ldr      r0, [sp, #4]             ; 02256264 04009de5
	sub      r0, r0, #8               ; 02256268 080040e2
	str      r0, [sp, #4]             ; 0225626C 04008de5
	cmp      r0, #0x50                ; 02256270 500050e3
	ble      .loc_022562B4            ; 02256274 0e0000da
	; ptr 0x0226034E
	ldr      r4, [pc, #0x88]          ; 02256278 88409fe5
	mov      r7, #2                   ; 0225627C 0270a0e3
	mvn      r6, #0                   ; 02256280 0060e0e3
.loc_02256284:
	add      r0, r4, r7, lsl #2       ; 02256284 070184e0
	ldr      r1, [r5, #4]             ; 02256288 041095e5
	ldrh     r3, [r0, #2]             ; 0225628C b230d0e1
	ldr      r0, [r1, r7, lsl #2]     ; 02256290 070191e7
	ldr      r2, [sp, #4]             ; 02256294 04209de5
	mov      r1, r6                   ; 02256298 0610a0e1
	bl       Sub_0225AB4C             ; 0225629C 2a1200eb
	add      r7, r7, #1               ; 022562A0 017087e2
	cmp      r7, #5                   ; 022562A4 050057e3
	blt      .loc_02256284            ; 022562A8 f5ffffba
	add      sp, sp, #8               ; 022562AC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022562B0 f081bde8
.loc_022562B4:
	mov      r0, #0x50                ; 022562B4 5000a0e3
	; ptr 0x0226034E
	ldr      r6, [pc, #0x48]          ; 022562B8 48609fe5
	str      r0, [sp, #4]             ; 022562BC 04008de5
	mov      r8, #2                   ; 022562C0 0280a0e3
	mvn      r7, #0                   ; 022562C4 0070e0e3
.loc_022562C8:
	add      r0, r6, r8, lsl #2       ; 022562C8 080186e0
	ldr      r1, [r5, #4]             ; 022562CC 041095e5
	ldrh     r3, [r0, #2]             ; 022562D0 b230d0e1
	ldr      r0, [r1, r8, lsl #2]     ; 022562D4 080191e7
	ldr      r2, [sp, #4]             ; 022562D8 04209de5
	mov      r1, r7                   ; 022562DC 0710a0e1
	bl       Sub_0225AB4C             ; 022562E0 191200eb
	add      r8, r8, #1               ; 022562E4 018088e2
	cmp      r8, #5                   ; 022562E8 050058e3
	blt      .loc_022562C8            ; 022562EC f5ffffba
	; func pointer
	ldr      r1, [pc, #0x14]          ; 022562F0 14109fe5
	mov      r0, r4                   ; 022562F4 0400a0e1
	bl       Thunk_0225D150           ; 022562F8 941b00eb
	add      sp, sp, #8               ; 022562FC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02256300 f081bde8
	.word    0x0226404C          ; 02256304
	.word    0x0226034E          ; 02256308
	; func pointer -> Sub_02256310
	.word    0x02256310          ; 0225630C


Sub_02256310::
; Contains a loop
; arm at 0x02256310, 0xD4 bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02256310 f0412de9
	sub      sp, sp, #8               ; 02256314 08d04de2
	ldr      r5, [pc, #0xb8]          ; 02256318 b8509fe5
	mov      r4, r0                   ; 0225631C 0040a0e1
	ldr      r0, [r5, #4]             ; 02256320 040095e5
	add      r2, sp, #4               ; 02256324 04208de2
	ldr      r0, [r0, #4]             ; 02256328 040090e5
	add      r3, sp, #0               ; 0225632C 00308de2
	mov      r1, #0                   ; 02256330 0010a0e3
	bl       Sub_0225AC84             ; 02256334 521200eb
	ldr      r0, [sp, #4]             ; 02256338 04009de5
	sub      r0, r0, #8               ; 0225633C 080040e2
	str      r0, [sp, #4]             ; 02256340 04008de5
	cmp      r0, #0x20                ; 02256344 200050e3
	ble      .loc_02256388            ; 02256348 0e0000da
	; ptr 0x0226034E
	ldr      r4, [pc, #0x88]          ; 0225634C 88409fe5
	mov      r7, #1                   ; 02256350 0170a0e3
	mvn      r6, #0                   ; 02256354 0060e0e3
.loc_02256358:
	add      r0, r4, r7, lsl #2       ; 02256358 070184e0
	ldr      r1, [r5, #4]             ; 0225635C 041095e5
	ldrh     r3, [r0, #2]             ; 02256360 b230d0e1
	ldr      r0, [r1, r7, lsl #2]     ; 02256364 070191e7
	ldr      r2, [sp, #4]             ; 02256368 04209de5
	mov      r1, r6                   ; 0225636C 0610a0e1
	bl       Sub_0225AB4C             ; 02256370 f51100eb
	add      r7, r7, #1               ; 02256374 017087e2
	cmp      r7, #5                   ; 02256378 050057e3
	blt      .loc_02256358            ; 0225637C f5ffffba
	add      sp, sp, #8               ; 02256380 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02256384 f081bde8
.loc_02256388:
	mov      r0, #0x20                ; 02256388 2000a0e3
	; ptr 0x0226034E
	ldr      r6, [pc, #0x48]          ; 0225638C 48609fe5
	str      r0, [sp, #4]             ; 02256390 04008de5
	mov      r8, #1                   ; 02256394 0180a0e3
	mvn      r7, #0                   ; 02256398 0070e0e3
.loc_0225639C:
	add      r0, r6, r8, lsl #2       ; 0225639C 080186e0
	ldr      r1, [r5, #4]             ; 022563A0 041095e5
	ldrh     r3, [r0, #2]             ; 022563A4 b230d0e1
	ldr      r0, [r1, r8, lsl #2]     ; 022563A8 080191e7
	ldr      r2, [sp, #4]             ; 022563AC 04209de5
	mov      r1, r7                   ; 022563B0 0710a0e1
	bl       Sub_0225AB4C             ; 022563B4 e41100eb
	add      r8, r8, #1               ; 022563B8 018088e2
	cmp      r8, #5                   ; 022563BC 050058e3
	blt      .loc_0225639C            ; 022563C0 f5ffffba
	; func pointer
	ldr      r1, [pc, #0x14]          ; 022563C4 14109fe5
	mov      r0, r4                   ; 022563C8 0400a0e1
	bl       Thunk_0225D150           ; 022563CC 5f1b00eb
	add      sp, sp, #8               ; 022563D0 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022563D4 f081bde8
	.word    0x0226404C          ; 022563D8
	.word    0x0226034E          ; 022563DC
	; func pointer -> Sub_022563E4
	.word    0x022563E4          ; 022563E0


Sub_022563E4::
; Contains a loop
; arm at 0x022563E4, 0xD4 bytes
; calls: Sub_0225AC84, Sub_0225AB4C, Sub_0225D158, Sub_0225A994, Sub_0225BE6C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022563E4 f0412de9
	sub      sp, sp, #8               ; 022563E8 08d04de2
	ldr      r6, [pc, #0xb4]          ; 022563EC b4609fe5
	mov      r4, #0                   ; 022563F0 0040a0e3
	ldr      r1, [r6, #4]             ; 022563F4 041096e5
	mov      r5, r0                   ; 022563F8 0050a0e1
	ldr      r0, [r1]                 ; 022563FC 000091e5
	add      r2, sp, #4               ; 02256400 04208de2
	add      r3, sp, #0               ; 02256404 00308de2
	mov      r1, r4                   ; 02256408 0410a0e1
	bl       Sub_0225AC84             ; 0225640C 1c1200eb
	ldr      r0, [sp, #4]             ; 02256410 04009de5
	; ptr 0x0226034E
	ldr      r7, [pc, #0x90]          ; 02256414 90709fe5
	sub      r0, r0, #8               ; 02256418 080040e2
	str      r0, [sp, #4]             ; 0225641C 04008de5
	mvn      r8, #0                   ; 02256420 0080e0e3
.loc_02256424:
	add      r0, r7, r4, lsl #2       ; 02256424 040187e0
	ldr      r1, [r6, #4]             ; 02256428 041096e5
	ldrh     r3, [r0, #2]             ; 0225642C b230d0e1
	ldr      r0, [r1, r4, lsl #2]     ; 02256430 040191e7
	ldr      r2, [sp, #4]             ; 02256434 04209de5
	mov      r1, r8                   ; 02256438 0810a0e1
	bl       Sub_0225AB4C             ; 0225643C c21100eb
	add      r4, r4, #1               ; 02256440 014084e2
	cmp      r4, #5                   ; 02256444 050054e3
	blt      .loc_02256424            ; 02256448 f5ffffba
	ldr      r1, [sp, #4]             ; 0225644C 04109de5
	ldr      r0, [pc, #0x58]          ; 02256450 58009fe5
	cmp      r1, r0                   ; 02256454 000051e1
	addgt    sp, sp, #8               ; 02256458 08d08dc2
	popgt    {r4, r5, r6, r7, r8, pc} ; 0225645C f081bdc8
	cmp      r1, #0x100               ; 02256460 010c51e3
	addlt    sp, sp, #8               ; 02256464 08d08db2
	poplt    {r4, r5, r6, r7, r8, pc} ; 02256468 f081bdb8
	mov      r6, #0                   ; 0225646C 0060a0e3
	mov      r0, r6                   ; 02256470 0600a0e1
	mov      r1, r5                   ; 02256474 0510a0e1
	bl       Sub_0225D158             ; 02256478 361b00eb
	ldr      r4, [pc, #0x24]          ; 0225647C 24409fe5
.loc_02256480:
	ldr      r0, [r4, #4]             ; 02256480 040094e5
	ldr      r0, [r0, r6, lsl #2]     ; 02256484 060190e7
	bl       Sub_0225A994             ; 02256488 411100eb
	add      r6, r6, #1               ; 0225648C 016086e2
	cmp      r6, #5                   ; 02256490 050056e3
	blt      .loc_02256480            ; 02256494 f9ffffba
	ldr      r0, [pc, #0x14]          ; 02256498 14009fe5
	bl       Sub_0225BE6C             ; 0225649C 721600eb
	add      sp, sp, #8               ; 022564A0 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022564A4 f081bde8
	.word    0x0226404C          ; 022564A8
	.word    0x0226034E          ; 022564AC
	.word    0x000001D6          ; 022564B0
	.word    0x02264050          ; 022564B4


Sub_022564B8::
; Leaf function (calls nothing)
; arm at 0x022564B8, 0x2C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 022564B8 20009fe5
	ldr      r0, [r0, #4]             ; 022564BC 040090e5
	cmp      r0, #0                   ; 022564C0 000050e3
	moveq    r0, #1                   ; 022564C4 0100a003
	bxeq     lr                       ; 022564C8 1eff2f01
	ldrb     r0, [r0, #0x18]          ; 022564CC 1800d0e5
	cmp      r0, #0                   ; 022564D0 000050e3
	moveq    r0, #1                   ; 022564D4 0100a003
	movne    r0, #0                   ; 022564D8 0000a013
	bx       lr                       ; 022564DC 1eff2fe1
	.word    0x0226404C          ; 022564E0


Sub_022564E4::
; General logic (not yet identified)
; arm at 0x022564E4, 0x4C bytes
; calls: Sub_02242BC0, Sub_0225A59C, Sub_0225D0B4
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 022564E4 10402de9
	; ptr 0x02261360
	ldr      r1, [pc, #0x34]          ; 022564E8 34109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 022564EC 000191e7
	bl       Sub_02242BC0             ; 022564F0 b2b1ffeb
	mov      r4, #0                   ; 022564F4 0040a0e3
	mov      r1, r4                   ; 022564F8 0410a0e1
	mov      r2, #4                   ; 022564FC 0420a0e3
	bl       Sub_0225A59C             ; 02256500 251000eb
	ldr      r2, [pc, #0x1c]          ; 02256504 1c209fe5
	; func pointer
	ldr      r1, [pc, #0x1c]          ; 02256508 1c109fe5
	str      r0, [r2]                 ; 0225650C 000082e5
	mov      r2, r4                   ; 02256510 0420a0e1
	mov      r0, #1                   ; 02256514 0100a0e3
	mov      r3, #0x78                ; 02256518 7830a0e3
	bl       Sub_0225D0B4             ; 0225651C e41a00eb
	pop      {r4, pc}                 ; 02256520 1080bde8
	.word    0x02261360          ; 02256524
	.word    0x0226404C          ; 02256528
	; func pointer -> Sub_02256530
	.word    0x02256530          ; 0225652C


Sub_02256530::
; General logic (not yet identified)
; arm at 0x02256530, 0x48 bytes
; calls: Sub_0225A69C, Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02256530 70402de9
	ldr      r4, [pc, #0x38]          ; 02256534 38409fe5
	mov      r6, r0                   ; 02256538 0060a0e1
	mov      r5, #0x600               ; 0225653C 065ca0e3
	ldr      r0, [r4]                 ; 02256540 000094e5
	mov      r1, r5                   ; 02256544 0510a0e1
	bl       CacheMpu_02006154        ; 02256548 01bff6eb
	ldr      r0, [r4]                 ; 0225654C 000094e5
	mov      r2, r5                   ; 02256550 0520a0e1
	mov      r1, #0                   ; 02256554 0010a0e3
	bl       Display_02002890         ; 02256558 ccb0f6eb
	ldr      r0, [r4]                 ; 0225655C 000094e5
	bl       Sub_0225A69C             ; 02256560 4d1000eb
	mov      r1, r6                   ; 02256564 0610a0e1
	mov      r0, #1                   ; 02256568 0100a0e3
	bl       Sub_0225D158             ; 0225656C f91a00eb
	pop      {r4, r5, r6, pc}         ; 02256570 7080bde8
	.word    0x0226404C          ; 02256574


Sub_02256578::
; References strings: "NWCUSBAP"
; Contains a loop
; arm at 0x02256578, 0x174 bytes
; calls: Sub_0225BE48, Sub_022566EC, Sub_0225D0B4, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02256578 30402de9
	sub      sp, sp, #0x54            ; 0225657C 54d04de2
	mov      r4, r0                   ; 02256580 0040a0e1
	ldr      r0, [pc, #0x144]         ; 02256584 44019fe5
	mov      r1, #0x20                ; 02256588 2010a0e3
	bl       Sub_0225BE48             ; 0225658C 2d1600eb
	ldr      r5, [pc, #0x13c]         ; 02256590 3c519fe5
	add      r1, r0, #0x1000          ; 02256594 011a80e2
	str      r0, [r5]                 ; 02256598 000085e5
	str      r4, [r1, #0x370]         ; 0225659C 704381e5
	bl       OsGetTick                ; 022565A0 25c1f6eb
	ldr      r3, [r5]                 ; 022565A4 003095e5
	mov      r2, #3                   ; 022565A8 0320a0e3
	add      r3, r3, #0x1000          ; 022565AC 013a83e2
	str      r0, [r3, #0xb88]         ; 022565B0 880b83e5
	str      r1, [r3, #0xb8c]         ; 022565B4 8c1b83e5
	ldr      r0, [r5]                 ; 022565B8 000095e5
	; func pointer
	ldr      r1, [pc, #0x114]         ; 022565BC 14119fe5
	bl       Thunk_02012594           ; 022565C0 f3eff6eb
	cmp      r0, #2                   ; 022565C4 020050e3
	bne      .loc_022566BC            ; 022565C8 3b00001a
.loc_022565CC:
	ldr      r0, [r5]                 ; 022565CC 000095e5
	add      r0, r0, #0x3b8           ; 022565D0 ee0f80e2
	add      r0, r0, #0x1000          ; 022565D4 010a80e2
	bl       CacheMpu_02011E24        ; 022565D8 11eef6eb
	ldr      r4, [r5]                 ; 022565DC 004095e5
	add      r0, r4, #0x1300          ; 022565E0 130c84e2
	ldrh     r0, [r0, #0xb8]          ; 022565E4 b80bd0e1
	cmp      r0, #2                   ; 022565E8 020050e3
	bne      .loc_022565CC            ; 022565EC f6ffff1a
	add      r0, r4, #0x374           ; 022565F0 dd0f84e2
	; ptr 0x02260374
	ldr      lr, [pc, #0xe0]          ; 022565F4 e0e09fe5
	add      ip, r0, #0x1000          ; 022565F8 01ca80e2
	mov      r5, #4                   ; 022565FC 0450a0e3
.loc_02256600:
	ldm      lr!, {r0, r1, r2, r3}    ; 02256600 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 02256604 0f00ace8
	subs     r5, r5, #1               ; 02256608 015055e2
	bne      .loc_02256600            ; 0225660C fbffff1a
	ldr      r0, [lr]                 ; 02256610 00009ee5
	add      r1, r4, #0xf00           ; 02256614 0f1c84e2
	str      r0, [ip]                 ; 02256618 00008ce5
	add      r0, r4, #0x1000          ; 0225661C 010a84e2
	str      r1, [r0, #0x374]         ; 02256620 741380e5
	bl       Sub_020121E8             ; 02256624 efeef6eb
	ldr      r5, [pc, #0xa4]          ; 02256628 a4509fe5
	ldr      r1, [r5]                 ; 0225662C 001095e5
	add      r1, r1, #0x1300          ; 02256630 131c81e2
	strh     r0, [r1, #0x7c]          ; 02256634 bc07c1e1
	add      r0, sp, #0               ; 02256638 00008de2
	bl       Sub_02007498             ; 0225663C 95c3f6eb
	ldr      r1, [r5]                 ; 02256640 001095e5
	; string "NWCUSBAP"
	ldr      r0, [pc, #0x94]          ; 02256644 94009fe5
	add      r1, r1, #0x388           ; 02256648 e21f81e2
	add      r1, r1, #0x1000          ; 0225664C 011a81e2
	mov      r2, #8                   ; 02256650 0820a0e3
	bl       MiCpuCopy8               ; 02256654 a9c6f6eb
	ldr      r0, [r5]                 ; 02256658 000095e5
	mov      r4, #1                   ; 0225665C 0140a0e3
	add      r0, r0, #0x1000          ; 02256660 010a80e2
	strb     r4, [r0, #0x391]         ; 02256664 9143c0e5
	ldr      r0, [r5]                 ; 02256668 000095e5
	ldrh     r2, [sp, #0x1a]          ; 0225666C ba21dde1
	add      r1, r0, #0x394           ; 02256670 e51f80e2
	add      r0, sp, #4               ; 02256674 04008de2
	add      r1, r1, #0x1000          ; 02256678 011a81e2
	lsl      r2, r2, #1               ; 0225667C 8220a0e1
	bl       MiCpuCopy8               ; 02256680 9ec6f6eb
	bl       Sub_022566EC             ; 02256684 180000eb
	cmp      r0, #0                   ; 02256688 000050e3
	beq      .loc_022566BC            ; 0225668C 0a00000a
	mov      r0, #0                   ; 02256690 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x48]          ; 02256694 48109fe5
	mov      r2, r0                   ; 02256698 0020a0e1
	mov      r3, #0x78                ; 0225669C 7830a0e3
	bl       Sub_0225D0B4             ; 022566A0 831a00eb
	ldr      r1, [r5]                 ; 022566A4 001095e5
	add      sp, sp, #0x54            ; 022566A8 54d08de2
	add      r1, r1, #0x1000          ; 022566AC 011a81e2
	str      r0, [r1, #0xb90]         ; 022566B0 900b81e5
	mov      r0, r4                   ; 022566B4 0400a0e1
	pop      {r4, r5, pc}             ; 022566B8 3080bde8
.loc_022566BC:
	ldr      r0, [pc, #0x24]          ; 022566BC 24009fe5
	bl       Sub_0225BE6C             ; 022566C0 e91500eb
	mov      r0, #0                   ; 022566C4 0000a0e3
	add      sp, sp, #0x54            ; 022566C8 54d08de2
	pop      {r4, r5, pc}             ; 022566CC 3080bde8
	.word    0x00001BA0          ; 022566D0
	.word    0x02264054          ; 022566D4
	; func pointer -> Sub_02256814
	.word    0x02256814          ; 022566D8
	.word    0x02260374          ; 022566DC
	; ptr to string "NWCUSBAP"
	.word    0x0226036A          ; 022566E0
	; func pointer -> Sub_02256B0C
	.word    0x02256B0C          ; 022566E4
	.word    0x02264054          ; 022566E8


Sub_022566EC::
; Leaf function (calls nothing)
; arm at 0x022566EC, 0x34 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 022566EC 08402de9
	ldr      r1, [pc, #0x20]          ; 022566F0 20109fe5
	; func pointer
	ldr      r0, [pc, #0x20]          ; 022566F4 20009fe5
	ldr      r1, [r1]                 ; 022566F8 001091e5
	add      r1, r1, #0x374           ; 022566FC dd1f81e2
	add      r1, r1, #0x1000          ; 02256700 011a81e2
	bl       Sub_02012874             ; 02256704 5af0f6eb
	cmp      r0, #2                   ; 02256708 020050e3
	moveq    r0, #1                   ; 0225670C 0100a003
	movne    r0, #0                   ; 02256710 0000a013
	pop      {r3, pc}                 ; 02256714 0880bde8
	.word    0x02264054          ; 02256718
	; func pointer -> Sub_02256814
	.word    0x02256814          ; 0225671C


Sub_02256720::
; Contains a loop
; arm at 0x02256720, 0xDC bytes
; calls: Thunk_0225D178, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02256720 10402de9
	ldr      r4, [pc, #0xc4]          ; 02256724 c4409fe5
	mov      r1, #1                   ; 02256728 0110a0e3
	ldr      r0, [r4]                 ; 0225672C 000094e5
	add      r0, r0, #0x1000          ; 02256730 010a80e2
	strb     r1, [r0, #0xb94]         ; 02256734 941bc0e5
	ldr      r0, [r4]                 ; 02256738 000094e5
	add      r0, r0, #0x3b8           ; 0225673C ee0f80e2
	add      r0, r0, #0x1000          ; 02256740 010a80e2
	bl       CacheMpu_02011E24        ; 02256744 b6edf6eb
	ldr      r0, [r4]                 ; 02256748 000094e5
	add      r0, r0, #0x1300          ; 0225674C 130c80e2
	ldrh     r0, [r0, #0xb8]          ; 02256750 b80bd0e1
	cmp      r0, #2                   ; 02256754 020050e3
	beq      .loc_02256794            ; 02256758 0d00000a
	; func pointer
	ldr      r0, [pc, #0x90]          ; 0225675C 90009fe5
	bl       CacheMpu_0201260C        ; 02256760 a9eff6eb
	cmp      r0, #2                   ; 02256764 020050e3
	movne    r0, #0                   ; 02256768 0000a013
	popne    {r4, pc}                 ; 0225676C 1080bd18
.loc_02256770:
	ldr      r0, [r4]                 ; 02256770 000094e5
	add      r0, r0, #0x3b8           ; 02256774 ee0f80e2
	add      r0, r0, #0x1000          ; 02256778 010a80e2
	bl       CacheMpu_02011E24        ; 0225677C a8edf6eb
	ldr      r0, [r4]                 ; 02256780 000094e5
	add      r0, r0, #0x1300          ; 02256784 130c80e2
	ldrh     r0, [r0, #0xb8]          ; 02256788 b80bd0e1
	cmp      r0, #2                   ; 0225678C 020050e3
	bne      .loc_02256770            ; 02256790 f6ffff1a
.loc_02256794:
	; func pointer
	ldr      r0, [pc, #0x58]          ; 02256794 58009fe5
	bl       Sub_02012648             ; 02256798 aaeff6eb
	cmp      r0, #2                   ; 0225679C 020050e3
	movne    r0, #0                   ; 022567A0 0000a013
	popne    {r4, pc}                 ; 022567A4 1080bd18
	ldr      r0, [pc, #0x40]          ; 022567A8 40009fe5
	ldr      r0, [r0]                 ; 022567AC 000090e5
	add      r0, r0, #0x1000          ; 022567B0 010a80e2
	ldr      r1, [r0, #0xb90]         ; 022567B4 901b90e5
	cmp      r1, #0                   ; 022567B8 000051e3
	beq      .loc_022567C8            ; 022567BC 0100000a
	mov      r0, #0                   ; 022567C0 0000a0e3
	bl       Thunk_0225D178           ; 022567C4 6b1a00eb
.loc_022567C8:
	ldr      r0, [pc, #0x20]          ; 022567C8 20009fe5
	ldr      r0, [r0]                 ; 022567CC 000090e5
	add      r0, r0, #0x1000          ; 022567D0 010a80e2
.loc_022567D4:
	ldrb     r1, [r0, #0xb94]         ; 022567D4 941bd0e5
	cmp      r1, #2                   ; 022567D8 020051e3
	bne      .loc_022567D4            ; 022567DC fcffff1a
	ldr      r0, [pc, #0x10]          ; 022567E0 10009fe5
	bl       Sub_0225BE6C             ; 022567E4 a01500eb
	mov      r0, #1                   ; 022567E8 0100a0e3
	pop      {r4, pc}                 ; 022567EC 1080bde8
	.word    0x02264054          ; 022567F0
	; func pointer -> Sub_02256814
	.word    0x02256814          ; 022567F4
	.word    0x02264054          ; 022567F8


Sub_022567FC::
; Leaf function (calls nothing)
; arm at 0x022567FC, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 022567FC 0c109fe5
	ldr      r1, [r1]                 ; 02256800 001091e5
	add      r1, r1, #0x1000          ; 02256804 011a81e2
	str      r0, [r1, #0x370]         ; 02256808 700381e5
	bx       lr                       ; 0225680C 1eff2fe1
	.word    0x02264054          ; 02256810


Sub_02256814::
; General logic (not yet identified)
; arm at 0x02256814, 0x94 bytes
; calls: Sub_02256A00, Sub_022568A8, Sub_022566EC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02256814 08402de9
	ldrh     r1, [r0, #2]             ; 02256818 b210d0e1
	cmp      r1, #0                   ; 0225681C 000051e3
	popne    {r3, pc}                 ; 02256820 0880bd18
	ldr      r1, [pc, #0x78]          ; 02256824 78109fe5
	ldr      r1, [r1]                 ; 02256828 001091e5
	add      r1, r1, #0x1000          ; 0225682C 011a81e2
	ldrb     r2, [r1, #0xb94]         ; 02256830 942bd1e5
	cmp      r2, #0                   ; 02256834 000052e3
	beq      .loc_02256854            ; 02256838 0500000a
	ldrh     r0, [r0]                 ; 0225683C b000d0e1
	cmp      r0, #2                   ; 02256840 020050e3
	popne    {r3, pc}                 ; 02256844 0880bd18
	mov      r0, #2                   ; 02256848 0200a0e3
	strb     r0, [r1, #0xb94]         ; 0225684C 940bc1e5
	pop      {r3, pc}                 ; 02256850 0880bde8
.loc_02256854:
	ldrh     r2, [r0]                 ; 02256854 b020d0e1
	cmp      r2, #0x26                ; 02256858 260052e3
	popne    {r3, pc}                 ; 0225685C 0880bd18
	ldrh     r2, [r0, #8]             ; 02256860 b820d0e1
	cmp      r2, #4                   ; 02256864 040052e3
	beq      .loc_02256894            ; 02256868 0900000a
	cmp      r2, #5                   ; 0225686C 050052e3
	bne      .loc_0225689C            ; 02256870 0900001a
	ldrb     r1, [r1, #0xb96]         ; 02256874 961bd1e5
	cmp      r1, #0                   ; 02256878 000051e3
	beq      .loc_02256888            ; 0225687C 0100000a
	bl       Sub_02256A00             ; 02256880 5e0000eb
	b        .loc_0225688C            ; 02256884 000000ea
.loc_02256888:
	bl       Sub_022568A8             ; 02256888 060000eb
.loc_0225688C:
	bl       Sub_022566EC             ; 0225688C 96ffffeb
	pop      {r3, pc}                 ; 02256890 0880bde8
.loc_02256894:
	bl       Sub_022566EC             ; 02256894 94ffffeb
	pop      {r3, pc}                 ; 02256898 0880bde8
.loc_0225689C:
	bl       CacheMpu_020076A4        ; 0225689C 80c3f6eb
	pop      {r3, pc}                 ; 022568A0 0880bde8
	.word    0x02264054          ; 022568A4


Sub_022568A8::
; References strings: "NWCUSBAP"
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022568A8, 0x158 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022568A8 f84f2de9
	str      r0, [sp]                 ; 022568AC 00008de5
	ldrh     r0, [r0, #0xe]           ; 022568B0 be00d0e1
	mov      fp, #0                   ; 022568B4 00b0a0e3
	cmp      r0, #0                   ; 022568B8 000050e3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022568BC f88fbdd8
.loc_022568C0:
	ldr      r0, [sp]                 ; 022568C0 00009de5
	mov      r1, #0xc0                ; 022568C4 c010a0e3
	add      r0, r0, fp, lsl #2       ; 022568C8 0b0180e0
	ldr      r7, [r0, #0x10]          ; 022568CC 107090e5
	mov      r0, r7                   ; 022568D0 0700a0e1
	bl       DcacheInvalidateRange    ; 022568D4 10bef6eb
	; string "NWCUSBAP"
	ldr      r1, [pc, #0x114]         ; 022568D8 14119fe5
	add      r0, r7, #0xc             ; 022568DC 0c0087e2
	mov      r2, #8                   ; 022568E0 0820a0e3
	bl       Strlen_0201C66C          ; 022568E4 6017f7eb
	cmp      r0, #0                   ; 022568E8 000050e3
	bne      .loc_022569DC            ; 022568EC 3a00001a
	ldr      r0, [pc, #0x100]         ; 022568F0 00019fe5
	mov      r6, #0                   ; 022568F4 0060a0e3
	ldr      r8, [r0]                 ; 022568F8 008090e5
	mov      r4, #6                   ; 022568FC 0640a0e3
	add      r5, r8, #0x1300          ; 02256900 135c88e2
.loc_02256904:
	rsb      sb, r6, r6, lsl #3       ; 02256904 869166e0
	mov      r2, r4                   ; 02256908 0420a0e1
	add      r0, r7, #4               ; 0225690C 040087e2
	add      r1, r5, sb               ; 02256910 091085e0
	bl       Strlen_0201C66C          ; 02256914 5417f7eb
	cmp      r0, #0                   ; 02256918 000050e3
	bne      .loc_0225695C            ; 0225691C 0e00001a
	add      r0, r8, sb               ; 02256920 090088e0
	add      r0, r0, #0x1000          ; 02256924 010a80e2
	ldrb     r0, [r0, #0x306]         ; 02256928 0603d0e5
	cmp      r0, #0                   ; 0225692C 000050e3
	bne      .loc_022569DC            ; 02256930 2900001a
	ldrb     r0, [r7, #0x15]          ; 02256934 1500d7e5
	tst      r0, #1                   ; 02256938 010010e3
	beq      .loc_022569DC            ; 0225693C 2600000a
	add      r0, r8, #0x1000          ; 02256940 010a88e2
	ldr      r1, [r0, #0x370]         ; 02256944 701390e5
	cmp      r1, #0                   ; 02256948 000051e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225694C f88fbd08
	mov      r0, #1                   ; 02256950 0100a0e3
	blx      r1                       ; 02256954 31ff2fe1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256958 f88fbde8
.loc_0225695C:
	add      r6, r6, #1               ; 0225695C 016086e2
	cmp      r6, #0x10                ; 02256960 100056e3
	blt      .loc_02256904            ; 02256964 e6ffffba
	; ptr 0x02260364
	ldr      r5, [pc, #0x8c]          ; 02256968 8c509fe5
	mov      sl, #0                   ; 0225696C 00a0a0e3
	add      r6, r8, #0x1300          ; 02256970 136c88e2
	mov      r4, #6                   ; 02256974 0640a0e3
.loc_02256978:
	rsb      sb, sl, sl, lsl #3       ; 02256978 8a916ae0
	mov      r1, r5                   ; 0225697C 0510a0e1
	mov      r2, r4                   ; 02256980 0420a0e1
	add      r0, r6, sb               ; 02256984 090086e0
	bl       Strlen_0201C66C          ; 02256988 3717f7eb
	cmp      r0, #0                   ; 0225698C 000050e3
	bne      .loc_022569D0            ; 02256990 0e00001a
	add      r1, r8, #0x1300          ; 02256994 131c88e2
	mov      r2, r4                   ; 02256998 0420a0e1
	add      r0, r7, #4               ; 0225699C 040087e2
	add      r1, r1, sb               ; 022569A0 091081e0
	bl       MiCpuCopy8               ; 022569A4 d5c5f6eb
	ldrb     r0, [r7, #0x15]          ; 022569A8 1500d7e5
	tst      r0, #1                   ; 022569AC 010010e3
	ldr      r0, [pc, #0x40]          ; 022569B0 40009fe5
	movne    r1, #1                   ; 022569B4 0110a013
	ldr      r0, [r0]                 ; 022569B8 000090e5
	moveq    r1, #0                   ; 022569BC 0010a003
	add      r0, r0, sb               ; 022569C0 090080e0
	add      r0, r0, #0x1000          ; 022569C4 010a80e2
	strb     r1, [r0, #0x306]         ; 022569C8 0613c0e5
	b        .loc_022569DC            ; 022569CC 020000ea
.loc_022569D0:
	add      sl, sl, #1               ; 022569D0 01a08ae2
	cmp      sl, #0x10                ; 022569D4 10005ae3
	blt      .loc_02256978            ; 022569D8 e6ffffba
.loc_022569DC:
	ldr      r0, [sp]                 ; 022569DC 00009de5
	add      fp, fp, #1               ; 022569E0 01b08be2
	ldrh     r0, [r0, #0xe]           ; 022569E4 be00d0e1
	cmp      fp, r0                   ; 022569E8 00005be1
	blt      .loc_022568C0            ; 022569EC b3ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022569F0 f88fbde8
	; ptr to string "NWCUSBAP"
	.word    0x0226036A          ; 022569F4
	.word    0x02264054          ; 022569F8
	.word    0x02260364          ; 022569FC


Sub_02256A00::
; References strings: "NWCUSBAP"
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02256A00, 0x10C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02256A00 f84f2de9
	ldr      r4, [pc, #0xf8]          ; 02256A04 f8409fe5
	mov      fp, r0                   ; 02256A08 00b0a0e1
	ldr      r2, [r4]                 ; 02256A0C 002094e5
	add      r1, r2, #0x1000          ; 02256A10 011a82e2
	ldrb     r0, [r1, #0xb95]         ; 02256A14 950bd1e5
	cmp      r0, #0                   ; 02256A18 000050e3
	beq      .loc_02256A34            ; 02256A1C 0400000a
	ldr      r1, [r1, #0x370]         ; 02256A20 701391e5
	cmp      r1, #0                   ; 02256A24 000051e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256A28 f88fbd08
	blx      r1                       ; 02256A2C 31ff2fe1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256A30 f88fbde8
.loc_02256A34:
	add      r0, r2, #0xf00           ; 02256A34 0f0c82e2
	mov      r1, #0x400               ; 02256A38 011ba0e3
	bl       DcacheInvalidateRange    ; 02256A3C b6bdf6eb
	ldrh     r0, [fp, #0xe]           ; 02256A40 be00dbe1
	mov      r7, #0                   ; 02256A44 0070a0e3
	str      r0, [sp]                 ; 02256A48 00008de5
	cmp      r0, #0                   ; 02256A4C 000050e3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256A50 f88fbdd8
	ldr      sl, [r4]                 ; 02256A54 00a094e5
	mov      r4, #6                   ; 02256A58 0640a0e3
	add      r5, sl, #0x1300          ; 02256A5C 135c8ae2
.loc_02256A60:
	add      r0, fp, r7, lsl #2       ; 02256A60 07018be0
	ldr      r6, [r0, #0x10]          ; 02256A64 106090e5
	; string "NWCUSBAP"
	ldr      r1, [pc, #0x98]          ; 02256A68 98109fe5
	mov      r2, #8                   ; 02256A6C 0820a0e3
	add      r0, r6, #0xc             ; 02256A70 0c0086e2
	bl       Strlen_0201C66C          ; 02256A74 fc16f7eb
	cmp      r0, #0                   ; 02256A78 000050e3
	bne      .loc_02256AF0            ; 02256A7C 1b00001a
	ldrb     r0, [r6, #0x15]          ; 02256A80 1500d6e5
	tst      r0, #1                   ; 02256A84 010010e3
	beq      .loc_02256AF0            ; 02256A88 1800000a
	mov      r8, #0                   ; 02256A8C 0080a0e3
.loc_02256A90:
	rsb      sb, r8, r8, lsl #3       ; 02256A90 889168e0
	mov      r2, r4                   ; 02256A94 0420a0e1
	add      r0, r6, #4               ; 02256A98 040086e2
	add      r1, r5, sb               ; 02256A9C 091085e0
	bl       Strlen_0201C66C          ; 02256AA0 f116f7eb
	cmp      r0, #0                   ; 02256AA4 000050e3
	bne      .loc_02256AE4            ; 02256AA8 0d00001a
	add      r0, sl, sb               ; 02256AAC 09008ae0
	add      r0, r0, #0x1000          ; 02256AB0 010a80e2
	ldrb     r0, [r0, #0x306]         ; 02256AB4 0603d0e5
	cmp      r0, #0                   ; 02256AB8 000050e3
	bne      .loc_02256AF0            ; 02256ABC 0b00001a
	add      r0, sl, #0x1000          ; 02256AC0 010a8ae2
	ldr      r1, [r0, #0x370]         ; 02256AC4 701390e5
	cmp      r1, #0                   ; 02256AC8 000051e3
	moveq    r1, #1                   ; 02256ACC 0110a003
	strbeq   r1, [r0, #0xb95]         ; 02256AD0 951bc005
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256AD4 f88fbd08
	mov      r0, #1                   ; 02256AD8 0100a0e3
	blx      r1                       ; 02256ADC 31ff2fe1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256AE0 f88fbde8
.loc_02256AE4:
	add      r8, r8, #1               ; 02256AE4 018088e2
	cmp      r8, #0x10                ; 02256AE8 100058e3
	blt      .loc_02256A90            ; 02256AEC e7ffffba
.loc_02256AF0:
	ldr      r0, [sp]                 ; 02256AF0 00009de5
	add      r7, r7, #1               ; 02256AF4 017087e2
	cmp      r7, r0                   ; 02256AF8 000057e1
	blt      .loc_02256A60            ; 02256AFC d7ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256B00 f88fbde8
	.word    0x02264054          ; 02256B04
	; ptr to string "NWCUSBAP"
	.word    0x0226036A          ; 02256B08


Sub_02256B0C::
; Contains a loop
; arm at 0x02256B0C, 0x130 bytes
; calls: Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02256B0C f84f2de9
	str      r0, [sp]                 ; 02256B10 00008de5
	bl       OsGetTick                ; 02256B14 c8bff6eb
	ldr      r2, [pc, #0x110]         ; 02256B18 10219fe5
	ldr      r3, [pc, #0x110]         ; 02256B1C 10319fe5
	ldr      sl, [r2]                 ; 02256B20 00a092e5
	mov      r8, #0                   ; 02256B24 0080a0e3
	add      r2, sl, #0x1000          ; 02256B28 012a8ae2
	ldr      r4, [r2, #0xb88]         ; 02256B2C 884b92e5
	ldr      r5, [r2, #0xb8c]         ; 02256B30 8c5b92e5
	adds     r3, r4, r3               ; 02256B34 033094e0
	adc      r2, r5, #0               ; 02256B38 0020a5e2
	cmp      r1, r2                   ; 02256B3C 020051e1
	cmpeq    r0, r3                   ; 02256B40 03005001
	poplo    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256B44 f88fbd38
	; ptr 0x02260364
	ldr      r4, [pc, #0xe8]          ; 02256B48 e8409fe5
	mov      r7, r8                   ; 02256B4C 0870a0e1
	mov      r6, r8                   ; 02256B50 0860a0e1
	add      r5, sl, #0x1300          ; 02256B54 135c8ae2
	mov      fp, #6                   ; 02256B58 06b0a0e3
.loc_02256B5C:
	rsb      sb, r6, r6, lsl #3       ; 02256B5C 869166e0
	mov      r1, r4                   ; 02256B60 0410a0e1
	mov      r2, fp                   ; 02256B64 0b20a0e1
	add      r0, r5, sb               ; 02256B68 090085e0
	bl       Strlen_0201C66C          ; 02256B6C be16f7eb
	cmp      r0, #0                   ; 02256B70 000050e3
	beq      .loc_02256B90            ; 02256B74 0500000a
	add      r0, sl, sb               ; 02256B78 09008ae0
	add      r0, r0, #0x1000          ; 02256B7C 010a80e2
	ldrb     r0, [r0, #0x306]         ; 02256B80 0603d0e5
	cmp      r0, #0                   ; 02256B84 000050e3
	movne    r7, #1                   ; 02256B88 0170a013
	moveq    r8, #1                   ; 02256B8C 0180a003
.loc_02256B90:
	add      r6, r6, #1               ; 02256B90 016086e2
	cmp      r6, #0x10                ; 02256B94 100056e3
	blt      .loc_02256B5C            ; 02256B98 efffffba
	cmp      r7, #0                   ; 02256B9C 000057e3
	cmpne    r8, #0                   ; 02256BA0 00005813
	beq      .loc_02256BC0            ; 02256BA4 0500000a
	add      r0, sl, #0x1000          ; 02256BA8 010a8ae2
	ldr      r1, [r0, #0x370]         ; 02256BAC 701390e5
	cmp      r1, #0                   ; 02256BB0 000051e3
	beq      .loc_02256C00            ; 02256BB4 1100000a
	mov      r0, #2                   ; 02256BB8 0200a0e3
	b        .loc_02256BFC            ; 02256BBC 0e0000ea
.loc_02256BC0:
	cmp      r7, #0                   ; 02256BC0 000057e3
	beq      .loc_02256BE0            ; 02256BC4 0500000a
	add      r0, sl, #0x1000          ; 02256BC8 010a8ae2
	ldr      r1, [r0, #0x370]         ; 02256BCC 701390e5
	cmp      r1, #0                   ; 02256BD0 000051e3
	beq      .loc_02256C00            ; 02256BD4 0900000a
	mov      r0, #1                   ; 02256BD8 0100a0e3
	b        .loc_02256BFC            ; 02256BDC 060000ea
.loc_02256BE0:
	cmp      r8, #0                   ; 02256BE0 000058e3
	bne      .loc_02256C00            ; 02256BE4 0500001a
	add      r0, sl, #0x1000          ; 02256BE8 010a8ae2
	ldr      r1, [r0, #0x370]         ; 02256BEC 701390e5
	cmp      r1, #0                   ; 02256BF0 000051e3
	beq      .loc_02256C00            ; 02256BF4 0100000a
	mov      r0, #0                   ; 02256BF8 0000a0e3
.loc_02256BFC:
	blx      r1                       ; 02256BFC 31ff2fe1
.loc_02256C00:
	ldr      r3, [pc, #0x28]          ; 02256C00 28309fe5
	mov      r0, #0                   ; 02256C04 0000a0e3
	ldr      r2, [r3]                 ; 02256C08 002093e5
	ldr      r1, [sp]                 ; 02256C0C 00109de5
	add      r2, r2, #0x1000          ; 02256C10 012a82e2
	str      r0, [r2, #0xb90]         ; 02256C14 900b82e5
	ldr      r2, [r3]                 ; 02256C18 002093e5
	mov      r3, #1                   ; 02256C1C 0130a0e3
	add      r2, r2, #0x1000          ; 02256C20 012a82e2
	strb     r3, [r2, #0xb96]         ; 02256C24 963bc2e5
	bl       Sub_0225D158             ; 02256C28 4a1900eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256C2C f88fbde8
	.word    0x02264054          ; 02256C30
	.word    0x0017F898          ; 02256C34
	.word    0x02260364          ; 02256C38


Display_02256C3C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Contains a loop
; arm at 0x02256C3C, 0x31C bytes, class: display
; calls: Sub_02246A7C, Sub_0225BE48, Sub_0225ADC8, Sub_0225AB4C, Memcpy_0225AC24, GfxMem_0225B384, Sub_0225A850, Sub_02242E1C ...
; called from 15 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02256C3C f04f2de9
	sub      sp, sp, #0x24            ; 02256C40 24d04de2
	; ptr 0x02260474
	ldr      r5, [pc, #0x2dc]         ; 02256C44 dc529fe5
	ldr      r4, [pc, #0x2dc]         ; 02256C48 dc429fe5
	ldrb     sl, [r5]                 ; 02256C4C 00a0d5e5
	ldrb     sb, [r5, #1]             ; 02256C50 0190d5e5
	ldrb     r8, [r5, #2]             ; 02256C54 0280d5e5
	ldrb     r7, [r5, #3]             ; 02256C58 0370d5e5
	ldrb     r6, [r5, #4]             ; 02256C5C 0460d5e5
	ldrb     r5, [r5, #5]             ; 02256C60 0550d5e5
	strb     sl, [sp, #0x1c]          ; 02256C64 1ca0cde5
	mov      fp, r0                   ; 02256C68 00b0a0e1
	str      r2, [sp, #0x10]          ; 02256C6C 10208de5
	mov      r2, r3                   ; 02256C70 0320a0e1
	mov      sl, r1                   ; 02256C74 01a0a0e1
	ldr      r0, [r4]                 ; 02256C78 000094e5
	ldr      r3, [sp, #0x48]          ; 02256C7C 48309de5
	mov      r1, fp                   ; 02256C80 0b10a0e1
	strb     sb, [sp, #0x1d]          ; 02256C84 1d90cde5
	strb     r8, [sp, #0x1e]          ; 02256C88 1e80cde5
	strb     r7, [sp, #0x1f]          ; 02256C8C 1f70cde5
	strb     r6, [sp, #0x20]          ; 02256C90 2060cde5
	strb     r5, [sp, #0x21]          ; 02256C94 2150cde5
	bl       Sub_02246A7C             ; 02256C98 77bfffeb
	mov      r4, #4                   ; 02256C9C 0440a0e3
	str      r0, [sp, #0x14]          ; 02256CA0 14008de5
	mov      r1, r4                   ; 02256CA4 0410a0e1
	mov      r0, #0x20                ; 02256CA8 2000a0e3
	bl       Sub_0225BE48             ; 02256CAC 651400eb
	sub      r3, r4, #6               ; 02256CB0 063044e2
	ldr      r4, [pc, #0x274]         ; 02256CB4 74429fe5
	mov      sb, #0                   ; 02256CB8 0090a0e3
	str      r0, [r4]                 ; 02256CBC 000084e5
	strb     sl, [r0, #0x1c]          ; 02256CC0 1ca0c0e5
	ldr      r2, [r4]                 ; 02256CC4 002094e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x264]         ; 02256CC8 64029fe5
	strb     r3, [r2, #0x1b]          ; 02256CCC 1b30c2e5
	ldr      r3, [r4]                 ; 02256CD0 003094e5
	ldr      r2, [sp, #0x10]          ; 02256CD4 10209de5
	mov      r1, #0x1f                ; 02256CD8 1f10a0e3
	strb     r2, [r3, #0x1e]          ; 02256CDC 1e20c3e5
	mov      r2, sb                   ; 02256CE0 0920a0e1
	bl       #0x2001b20               ; 02256CE4 8dabf6eb
	; ptr 0x022603BC
	ldr      r1, [pc, #0x248]         ; 02256CE8 48129fe5
	mov      r0, sb                   ; 02256CEC 0900a0e1
	ldrb     r1, [r1, sl]             ; 02256CF0 0a10d1e7
	mov      r2, sb                   ; 02256CF4 0920a0e1
	bl       Sub_0225ADC8             ; 02256CF8 321000eb
	ldr      r1, [r4]                 ; 02256CFC 001094e5
	sub      r8, sb, #1               ; 02256D00 018049e2
	str      r0, [r1]                 ; 02256D04 000081e5
	ldr      r0, [r4]                 ; 02256D08 000094e5
	mov      r1, r8                   ; 02256D0C 0810a0e1
	ldr      r0, [r0]                 ; 02256D10 000090e5
	mov      r2, #0x100               ; 02256D14 012ca0e3
	mov      r3, sb                   ; 02256D18 0930a0e1
	bl       Sub_0225AB4C             ; 02256D1C 8a0f00eb
	ldr      r0, [r4]                 ; 02256D20 000094e5
	mov      r1, r8                   ; 02256D24 0810a0e1
	ldr      r0, [r0]                 ; 02256D28 000090e5
	mov      r2, sb                   ; 02256D2C 0920a0e1
	bl       Memcpy_0225AC24          ; 02256D30 bb0f00eb
	; ptr 0x022603C2
	ldr      r1, [pc, #0x200]         ; 02256D34 00129fe5
	ldrb     r0, [r1, sl]             ; 02256D38 0a00d1e7
	cmp      r0, #0                   ; 02256D3C 000050e3
	ble      .loc_02256DB4            ; 02256D40 1b0000da
	; ptr 0x022603E4
	ldr      r0, [pc, #0x1f4]         ; 02256D44 f4019fe5
	ldrb     r5, [r1, sl]             ; 02256D48 0a50d1e7
	add      r6, r0, sl, lsl #1       ; 02256D4C 8a6080e0
	mov      r7, sb                   ; 02256D50 0970a0e1
	mov      fp, #0x100               ; 02256D54 01bca0e3
.loc_02256D58:
	ldrb     r1, [sb, r6]             ; 02256D58 0610d9e7
	mov      r0, r7                   ; 02256D5C 0700a0e1
	mov      r2, r7                   ; 02256D60 0720a0e1
	bl       Sub_0225ADC8             ; 02256D64 171000eb
	ldr      r2, [r4]                 ; 02256D68 002094e5
	mov      r1, r8                   ; 02256D6C 0810a0e1
	add      r2, r2, sb, lsl #2       ; 02256D70 092182e0
	str      r0, [r2, #8]             ; 02256D74 080082e5
	ldr      r0, [r4]                 ; 02256D78 000094e5
	mov      r2, fp                   ; 02256D7C 0b20a0e1
	add      r0, r0, sb, lsl #2       ; 02256D80 090180e0
	ldr      r0, [r0, #8]             ; 02256D84 080090e5
	mov      r3, r7                   ; 02256D88 0730a0e1
	bl       Sub_0225AB4C             ; 02256D8C 6e0f00eb
	ldr      r0, [r4]                 ; 02256D90 000094e5
	mov      r1, r8                   ; 02256D94 0810a0e1
	add      r0, r0, sb, lsl #2       ; 02256D98 090180e0
	ldr      r0, [r0, #8]             ; 02256D9C 080090e5
	mov      r2, r7                   ; 02256DA0 0720a0e1
	bl       Memcpy_0225AC24          ; 02256DA4 9e0f00eb
	add      sb, sb, #1               ; 02256DA8 019089e2
	cmp      sb, r5                   ; 02256DAC 050059e1
	blt      .loc_02256D58            ; 02256DB0 e8ffffba
.loc_02256DB4:
	add      r0, sp, #0x18            ; 02256DB4 18008de2
	mov      r4, #1                   ; 02256DB8 0140a0e3
	mov      r5, #0                   ; 02256DBC 0050a0e3
	str      r0, [sp]                 ; 02256DC0 00008de5
	mov      r0, r5                   ; 02256DC4 0500a0e1
	mov      r3, r4                   ; 02256DC8 0430a0e1
	mov      r1, #0x20                ; 02256DCC 2010a0e3
	mov      r2, #0xc                 ; 02256DD0 0c20a0e3
	str      r5, [sp, #4]             ; 02256DD4 04508de5
	bl       GfxMem_0225B384          ; 02256DD8 691100eb
	ldr      r6, [pc, #0x14c]         ; 02256DDC 4c619fe5
	mov      r2, r5                   ; 02256DE0 0520a0e1
	ldr      r1, [r6]                 ; 02256DE4 001096e5
	str      r0, [r1, #0x10]          ; 02256DE8 100081e5
	ldr      r1, [sp, #0x18]          ; 02256DEC 18109de5
	mov      r0, r5                   ; 02256DF0 0500a0e1
	bl       Sub_0225A850             ; 02256DF4 950e00eb
	ldr      r1, [r6]                 ; 02256DF8 001096e5
	str      r0, [r1, #4]             ; 02256DFC 040081e5
	bl       Sub_02242E1C             ; 02256E00 05b0ffeb
	; ptr 0x02260404
	ldr      r1, [pc, #0x138]         ; 02256E04 38119fe5
	lsl      r8, sl, #2               ; 02256E08 0a81a0e1
	ldrh     r7, [r1, r8]             ; 02256E0C b87091e1
	mov      r3, #2                   ; 02256E10 0230a0e3
	mov      r1, r5                   ; 02256E14 0510a0e1
	str      r7, [sp]                 ; 02256E18 00708de5
	str      r3, [sp, #4]             ; 02256E1C 04308de5
	str      r0, [sp, #8]             ; 02256E20 08008de5
	ldr      r0, [sp, #0x14]          ; 02256E24 14009de5
	; ptr 0x02260402
	ldr      r3, [pc, #0x118]         ; 02256E28 18319fe5
	str      r0, [sp, #0xc]           ; 02256E2C 0c008de5
	ldr      r0, [r6]                 ; 02256E30 000096e5
	ldrh     r3, [r3, r8]             ; 02256E34 b83093e1
	ldr      r0, [r0, #0x10]          ; 02256E38 100090e5
	mov      r2, r5                   ; 02256E3C 0520a0e1
	bl       Sub_0225B890             ; 02256E40 921200eb
	ldr      r2, [r6]                 ; 02256E44 002096e5
	mov      r1, #0x100               ; 02256E48 011ca0e3
	str      r5, [sp]                 ; 02256E4C 00508de5
	ldr      r0, [r2, #0x10]          ; 02256E50 100092e5
	ldr      r3, [r2, #4]             ; 02256E54 043092e5
	mov      r2, r5                   ; 02256E58 0520a0e1
	bl       Sub_0225B95C             ; 02256E5C be1200eb
	mov      r8, #0x1f                ; 02256E60 1f80a0e3
	mov      r0, r5                   ; 02256E64 0500a0e1
	mov      r1, r5                   ; 02256E68 0510a0e1
	mov      r2, r8                   ; 02256E6C 0820a0e1
	mov      r3, r5                   ; 02256E70 0530a0e1
	bl       Display_0225BC28         ; 02256E74 6b1300eb
	ldr      r7, [r6]                 ; 02256E78 007096e5
	add      r3, sp, #0x1c            ; 02256E7C 1c308de2
	ldrb     r7, [r7, #0x1c]          ; 02256E80 1c70d7e5
	mov      r0, r5                   ; 02256E84 0500a0e1
	mov      r1, r4                   ; 02256E88 0410a0e1
	ldrb     r3, [r3, r7]             ; 02256E8C 0730d3e7
	mov      r2, r8                   ; 02256E90 0820a0e1
	bl       Display_0225BC28         ; 02256E94 631300eb
	mov      r2, r8                   ; 02256E98 0820a0e1
	mov      r0, r5                   ; 02256E9C 0500a0e1
	mov      r1, #3                   ; 02256EA0 0310a0e3
	mov      r3, r4                   ; 02256EA4 0430a0e1
	bl       Display_0225BC28         ; 02256EA8 5e1300eb
	; ptr 0x022603C8
	ldr      r2, [pc, #0x98]          ; 02256EAC 98209fe5
	mov      r0, r5                   ; 02256EB0 0500a0e1
	mov      r1, r4                   ; 02256EB4 0410a0e1
	bl       Display_0225BB20         ; 02256EB8 181300eb
	mov      r0, #0xc0                ; 02256EBC c000a0e3
	bl       Display_0225729C         ; 02256EC0 f50000eb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r2, #0x4000000           ; 02256EC4 0123a0e3
	ldr      r0, [sp, #0x10]          ; 02256EC8 10009de5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r2]                 ; 02256ECC 001092e5
	cmp      r0, #0                   ; 02256ED0 000050e3
	bic      r0, r1, #0xe000          ; 02256ED4 0e0ac1e3
	orr      r0, r0, #0x6000          ; 02256ED8 060a80e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [r2]                 ; 02256EDC 000082e5
	mov      r3, #0x78                ; 02256EE0 7830a0e3
	beq      .loc_02256F08            ; 02256EE4 0700000a
	; func pointer
	ldr      r1, [pc, #0x60]          ; 02256EE8 60109fe5
	mov      r0, r4                   ; 02256EEC 0400a0e1
	mov      r2, r5                   ; 02256EF0 0520a0e1
	bl       Sub_0225D0B4             ; 02256EF4 6e1800eb
	ldr      r1, [r6]                 ; 02256EF8 001096e5
	add      sp, sp, #0x24            ; 02256EFC 24d08de2
	str      r0, [r1, #0x14]          ; 02256F00 140081e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256F04 f08fbde8
.loc_02256F08:
	; func pointer
	ldr      r1, [pc, #0x44]          ; 02256F08 44109fe5
	mov      r0, r4                   ; 02256F0C 0400a0e1
	mov      r2, r5                   ; 02256F10 0520a0e1
	bl       Sub_0225D0B4             ; 02256F14 661800eb
	ldr      r1, [r6]                 ; 02256F18 001096e5
	str      r0, [r1, #0x14]          ; 02256F1C 140081e5
	add      sp, sp, #0x24            ; 02256F20 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256F24 f08fbde8
	.word    0x02260474          ; 02256F28
	.word    0x02263F98          ; 02256F2C
	.word    0x02264058          ; 02256F30
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000050          ; 02256F34
	.word    0x022603BC          ; 02256F38
	.word    0x022603C2          ; 02256F3C
	.word    0x022603E4          ; 02256F40
	.word    0x02260404          ; 02256F44
	.word    0x02260402          ; 02256F48
	.word    0x022603C8          ; 02256F4C
	; func pointer -> Display_02256FCC
	.word    0x02256FCC          ; 02256F50
	; func pointer -> Display_02257024
	.word    0x02257024          ; 02256F54


Sub_02256F58::
; General logic (not yet identified)
; arm at 0x02256F58, 0x44 bytes
; calls: Sub_0225D158, Sub_0225D0B4
; called from 17 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02256F58 38402de9
	ldr      r4, [pc, #0x30]          ; 02256F5C 30409fe5
	mov      r5, #0                   ; 02256F60 0050a0e3
	ldr      r1, [r4]                 ; 02256F64 001094e5
	mov      r0, r5                   ; 02256F68 0500a0e1
	ldr      r1, [r1, #0x14]          ; 02256F6C 141091e5
	bl       Sub_0225D158             ; 02256F70 781800eb
	; func pointer
	ldr      r1, [pc, #0x1c]          ; 02256F74 1c109fe5
	mov      r2, r5                   ; 02256F78 0520a0e1
	mov      r0, #1                   ; 02256F7C 0100a0e3
	mov      r3, #0x78                ; 02256F80 7830a0e3
	bl       Sub_0225D0B4             ; 02256F84 4a1800eb
	ldr      r1, [r4]                 ; 02256F88 001094e5
	str      r0, [r1, #0x14]          ; 02256F8C 140081e5
	pop      {r3, r4, r5, pc}         ; 02256F90 3880bde8
	.word    0x02264058          ; 02256F94
	; func pointer -> Sub_02257570
	.word    0x02257570          ; 02256F98


Sub_02256F9C::
; Leaf function (calls nothing)
; arm at 0x02256F9C, 0x14 bytes
; called from 18 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02256F9C 08009fe5
	ldr      r0, [r0]                 ; 02256FA0 000090e5
	ldrsb    r0, [r0, #0x1b]          ; 02256FA4 db01d0e1
	bx       lr                       ; 02256FA8 1eff2fe1
	.word    0x02264058          ; 02256FAC


Sub_02256FB0::
; Leaf function (calls nothing)
; arm at 0x02256FB0, 0x1C bytes
; called from 18 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02256FB0 10009fe5
	ldr      r0, [r0]                 ; 02256FB4 000090e5
	cmp      r0, #0                   ; 02256FB8 000050e3
	movne    r0, #1                   ; 02256FBC 0100a013
	moveq    r0, #0                   ; 02256FC0 0000a003
	bx       lr                       ; 02256FC4 1eff2fe1
	.word    0x02264058          ; 02256FC8


Display_02256FCC::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x02256FCC, 0x58 bytes, class: display
; calls: Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02256FCC 38402de9
	ldr      r5, [pc, #0x40]          ; 02256FD0 40509fe5
	mov      r4, r0                   ; 02256FD4 0040a0e1
	ldr      r2, [r5]                 ; 02256FD8 002095e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x38]          ; 02256FDC 38009fe5
	ldrsb    r1, [r2, #0x1a]          ; 02256FE0 da11d2e1
	sub      r1, r1, #1               ; 02256FE4 011041e2
	strb     r1, [r2, #0x1a]          ; 02256FE8 1a10c2e5
	ldr      r1, [r5]                 ; 02256FEC 001095e5
	ldrsb    r1, [r1, #0x1a]          ; 02256FF0 da11d1e1
	bl       #0x2001b44               ; 02256FF4 d2aaf6eb
	ldr      r0, [r5]                 ; 02256FF8 000095e5
	ldrsb    r0, [r0, #0x1a]          ; 02256FFC da01d0e1
	cmn      r0, #0xc                 ; 02257000 0c0070e3
	popgt    {r3, r4, r5, pc}         ; 02257004 3880bdc8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02257008 10109fe5
	mov      r0, r4                   ; 0225700C 0400a0e1
	bl       Thunk_0225D150           ; 02257010 4e1800eb
	pop      {r3, r4, r5, pc}         ; 02257014 3880bde8
	.word    0x02264058          ; 02257018
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000050          ; 0225701C
	; func pointer -> Display_02257024
	.word    0x02257024          ; 02257020


Display_02257024::
; General logic (not yet identified)
; arm at 0x02257024, 0xC0 bytes, class: display
; calls: Sub_0225AC84, Display_0225729C, Sub_0225D0B4, Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02257024 70402de9
	sub      sp, sp, #8               ; 02257028 08d04de2
	ldr      r6, [pc, #0xa0]          ; 0225702C a0609fe5
	mov      r4, #0                   ; 02257030 0040a0e3
	ldr      r1, [r6]                 ; 02257034 001096e5
	mov      r5, r0                   ; 02257038 0050a0e1
	ldr      r0, [r1]                 ; 0225703C 000091e5
	add      r2, sp, #4               ; 02257040 04208de2
	add      r3, sp, #0               ; 02257044 00308de2
	mov      r1, r4                   ; 02257048 0410a0e1
	bl       Sub_0225AC84             ; 0225704C 0c0f00eb
	ldr      r0, [sp]                 ; 02257050 00009de5
	ldr      r1, [r6]                 ; 02257054 001096e5
	sub      r0, r0, #0xc             ; 02257058 0c0040e2
	str      r0, [sp]                 ; 0225705C 00008de5
	ldrb     r2, [r1, #0x1c]          ; 02257060 1c20d1e5
	; ptr 0x0226041C
	ldr      r1, [pc, #0x6c]          ; 02257064 6c109fe5
	lsl      r2, r2, #2               ; 02257068 0221a0e1
	ldrh     r1, [r1, r2]             ; 0225706C b21091e1
	cmp      r0, r1                   ; 02257070 010050e1
	ble      .loc_02257084            ; 02257074 020000da
	bl       Display_0225729C         ; 02257078 870000eb
	add      sp, sp, #8               ; 0225707C 08d08de2
	pop      {r4, r5, r6, pc}         ; 02257080 7080bde8
.loc_02257084:
	mov      r0, r1                   ; 02257084 0100a0e1
	bl       Display_0225729C         ; 02257088 830000eb
	ldr      r0, [r6]                 ; 0225708C 000096e5
	mov      r3, #0x78                ; 02257090 7830a0e3
	ldrb     r0, [r0, #0x1c]          ; 02257094 1c00d0e5
	cmp      r0, #5                   ; 02257098 050050e3
	bne      .loc_022570A8            ; 0225709C 0100001a
	; func pointer
	ldr      r1, [pc, #0x34]          ; 022570A0 34109fe5
	b        .loc_022570AC            ; 022570A4 000000ea
.loc_022570A8:
	; func pointer
	ldr      r1, [pc, #0x30]          ; 022570A8 30109fe5
.loc_022570AC:
	mov      r0, r4                   ; 022570AC 0400a0e1
	mov      r2, r4                   ; 022570B0 0420a0e1
	bl       Sub_0225D0B4             ; 022570B4 fe1700eb
	ldr      r1, [r6]                 ; 022570B8 001096e5
	str      r0, [r1, #0x14]          ; 022570BC 140081e5
	mov      r1, r5                   ; 022570C0 0510a0e1
	mov      r0, #1                   ; 022570C4 0100a0e3
	bl       Sub_0225D158             ; 022570C8 221800eb
	add      sp, sp, #8               ; 022570CC 08d08de2
	pop      {r4, r5, r6, pc}         ; 022570D0 7080bde8
	.word    0x02264058          ; 022570D4
	.word    0x0226041C          ; 022570D8
	; func pointer -> Sub_02257230
	.word    0x02257230          ; 022570DC
	; func pointer -> Sub_022570E4
	.word    0x022570E4          ; 022570E0


Sub_022570E4::
; Contains a loop
; arm at 0x022570E4, 0x14C bytes
; calls: Sub_0225BA40, Sub_0225C3A0, Sub_0225C258, Sub_022574B4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022570E4 f0472de9
	sub      sp, sp, #8               ; 022570E8 08d04de2
	ldr      r4, [pc, #0x120]         ; 022570EC 20419fe5
	; ptr 0x022603C2
	ldr      sb, [pc, #0x120]         ; 022570F0 20919fe5
	ldr      r0, [r4]                 ; 022570F4 000094e5
	mov      sl, #0                   ; 022570F8 00a0a0e3
	ldrb     r1, [r0, #0x1c]          ; 022570FC 1c10d0e5
	ldrb     r0, [sb, r1]             ; 02257100 0100d9e7
	cmp      r0, #0                   ; 02257104 000050e3
	ble      .loc_0225716C            ; 02257108 170000da
	; ptr 0x0226044A
	ldr      r8, [pc, #0x108]         ; 0225710C 08819fe5
	; ptr 0x022603D0
	ldr      r7, [pc, #0x108]         ; 02257110 08719fe5
	; ptr 0x022603EE
	ldr      r6, [pc, #0x108]         ; 02257114 08619fe5
	add      r5, sp, #0               ; 02257118 00508de2
.loc_0225711C:
	add      r0, r7, r1, lsl #1       ; 0225711C 810087e0
	ldrb     r0, [sl, r0]             ; 02257120 0000dae7
	add      r3, r8, r1, lsl #3       ; 02257124 813188e0
	mov      r2, r5                   ; 02257128 0520a0e1
	add      r0, r3, r0, lsl #2       ; 0225712C 000183e0
	add      r1, r6, r1, lsl #2       ; 02257130 011186e0
	bl       Sub_0225BA40             ; 02257134 411200eb
	mov      r0, r5                   ; 02257138 0500a0e1
	bl       Sub_0225C3A0             ; 0225713C 971400eb
	cmp      r0, #0                   ; 02257140 000050e3
	ldrne    r0, [pc, #0xc8]          ; 02257144 c8009f15
	ldrne    r0, [r0]                 ; 02257148 00009015
	strbne   sl, [r0, #0x1b]          ; 0225714C 1ba0c015
	bne      .loc_0225716C            ; 02257150 0500001a
	ldr      r0, [r4]                 ; 02257154 000094e5
	add      sl, sl, #1               ; 02257158 01a08ae2
	ldrb     r1, [r0, #0x1c]          ; 0225715C 1c10d0e5
	ldrb     r0, [sb, r1]             ; 02257160 0100d9e7
	cmp      sl, r0                   ; 02257164 00005ae1
	blt      .loc_0225711C            ; 02257168 ebffffba
.loc_0225716C:
	mov      r0, #1                   ; 0225716C 0100a0e3
	bl       Sub_0225C258             ; 02257170 381400eb
	cmp      r0, #0                   ; 02257174 000050e3
	beq      .loc_02257194            ; 02257178 0500000a
	ldr      r2, [r4]                 ; 0225717C 002094e5
	; ptr 0x022603DA
	ldr      r0, [pc, #0xa0]          ; 02257180 a0009fe5
	ldrb     r1, [r2, #0x1c]          ; 02257184 1c10d2e5
	lsl      r1, r1, #1               ; 02257188 8110a0e1
	ldrsb    r0, [r0, r1]             ; 0225718C d10090e1
	strb     r0, [r2, #0x1b]          ; 02257190 1b00c2e5
.loc_02257194:
	mov      r0, #2                   ; 02257194 0200a0e3
	bl       Sub_0225C258             ; 02257198 2e1400eb
	cmp      r0, #0                   ; 0225719C 000050e3
	beq      .loc_022571BC            ; 022571A0 0500000a
	ldr      r2, [r4]                 ; 022571A4 002094e5
	; ptr 0x022603DB
	ldr      r0, [pc, #0x7c]          ; 022571A8 7c009fe5
	ldrb     r1, [r2, #0x1c]          ; 022571AC 1c10d2e5
	lsl      r1, r1, #1               ; 022571B0 8110a0e1
	ldrsb    r0, [r0, r1]             ; 022571B4 d10090e1
	strb     r0, [r2, #0x1b]          ; 022571B8 1b00c2e5
.loc_022571BC:
	ldr      r4, [r4]                 ; 022571BC 004094e5
	; ptr 0x022603C2
	ldr      r2, [pc, #0x50]          ; 022571C0 50209fe5
	ldrb     r1, [r4, #0x1c]          ; 022571C4 1c10d4e5
	mov      r0, #0                   ; 022571C8 0000a0e3
	ldrb     r1, [r2, r1]             ; 022571CC 0110d2e7
	cmp      r1, #0                   ; 022571D0 000051e3
	ble      .loc_02257204            ; 022571D4 0a0000da
	ldrsb    r3, [r4, #0x1b]          ; 022571D8 db31d4e1
.loc_022571DC:
	cmp      r0, r3                   ; 022571DC 030050e1
	bne      .loc_022571F0            ; 022571E0 0200001a
	bl       Sub_022574B4             ; 022571E4 b20000eb
	add      sp, sp, #8               ; 022571E8 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022571EC f087bde8
.loc_022571F0:
	ldrb     r1, [r4, #0x1c]          ; 022571F0 1c10d4e5
	add      r0, r0, #1               ; 022571F4 010080e2
	ldrb     r1, [r2, r1]             ; 022571F8 0110d2e7
	cmp      r0, r1                   ; 022571FC 010050e1
	blt      .loc_022571DC            ; 02257200 f5ffffba
.loc_02257204:
	mvn      r0, #0                   ; 02257204 0000e0e3
	strb     r0, [r4, #0x1b]          ; 02257208 1b00c4e5
	add      sp, sp, #8               ; 0225720C 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02257210 f087bde8
	.word    0x02264058          ; 02257214
	.word    0x022603C2          ; 02257218
	.word    0x0226044A          ; 0225721C
	.word    0x022603D0          ; 02257220
	.word    0x022603EE          ; 02257224
	.word    0x022603DA          ; 02257228
	.word    0x022603DB          ; 0225722C


Sub_02257230::
; General logic (not yet identified)
; arm at 0x02257230, 0x6C bytes
; calls: Sub_0225D158, Sub_0225D0B4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02257230 38402de9
	ldr      r4, [pc, #0x58]          ; 02257234 58409fe5
	mvn      r3, #0                   ; 02257238 0030e0e3
	ldr      r2, [r4]                 ; 0225723C 002094e5
	mov      r1, r0                   ; 02257240 0010a0e1
	strb     r3, [r2, #0x1b]          ; 02257244 1b30c2e5
	ldr      r2, [r4]                 ; 02257248 002094e5
	ldrh     r0, [r2, #0x18]          ; 0225724C b801d2e1
	add      r0, r0, #1               ; 02257250 010080e2
	strh     r0, [r2, #0x18]          ; 02257254 b801c2e1
	ldr      r0, [r4]                 ; 02257258 000094e5
	ldrh     r0, [r0, #0x18]          ; 0225725C b801d0e1
	cmp      r0, #0x78                ; 02257260 780050e3
	poplo    {r3, r4, r5, pc}         ; 02257264 3880bd38
	mov      r5, #0                   ; 02257268 0050a0e3
	mov      r0, r5                   ; 0225726C 0500a0e1
	bl       Sub_0225D158             ; 02257270 b81700eb
	; func pointer
	ldr      r1, [pc, #0x1c]          ; 02257274 1c109fe5
	mov      r2, r5                   ; 02257278 0520a0e1
	mov      r0, #1                   ; 0225727C 0100a0e3
	mov      r3, #0x78                ; 02257280 7830a0e3
	bl       Sub_0225D0B4             ; 02257284 8a1700eb
	ldr      r1, [r4]                 ; 02257288 001094e5
	str      r0, [r1, #0x14]          ; 0225728C 140081e5
	pop      {r3, r4, r5, pc}         ; 02257290 3880bde8
	.word    0x02264058          ; 02257294
	; func pointer -> Sub_02257570
	.word    0x02257570          ; 02257298


Display_0225729C::
; Contains a loop
; arm at 0x0225729C, 0x18C bytes, class: display
; calls: Sub_0225AB4C, Sub_02257428, Sub_0225BA28, Display_0225BB20
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225729C f04f2de9
	sub      sp, sp, #0xc             ; 022572A0 0cd04de2
	ldr      r4, [pc, #0x160]         ; 022572A4 60419fe5
	mov      sl, r0                   ; 022572A8 00a0a0e1
	ldr      r0, [r4]                 ; 022572AC 000094e5
	mvn      r8, #0                   ; 022572B0 0080e0e3
	ldrb     r1, [r0, #0x1c]          ; 022572B4 1c10d0e5
	; ptr 0x0226041A
	ldr      r7, [pc, #0x150]         ; 022572B8 50719fe5
	ldr      r0, [r0]                 ; 022572BC 000090e5
	lsl      r1, r1, #2               ; 022572C0 0111a0e1
	ldrh     r2, [r7, r1]             ; 022572C4 b12097e1
	mov      r1, r8                   ; 022572C8 0810a0e1
	mov      r3, sl                   ; 022572CC 0a30a0e1
	bl       Sub_0225AB4C             ; 022572D0 1d0e00eb
	ldr      r0, [r4]                 ; 022572D4 000094e5
	mov      r1, r8                   ; 022572D8 0810a0e1
	ldrb     r2, [r0, #0x1c]          ; 022572DC 1c20d0e5
	ldr      r0, [r0, #4]             ; 022572E0 040090e5
	add      r3, sl, #8               ; 022572E4 08308ae2
	lsl      r2, r2, #2               ; 022572E8 0221a0e1
	ldrh     r2, [r7, r2]             ; 022572EC b22097e1
	add      r2, r2, #8               ; 022572F0 082082e2
	bl       Sub_0225AB4C             ; 022572F4 140e00eb
	ldr      r0, [r4]                 ; 022572F8 000094e5
	mov      r1, sl                   ; 022572FC 0a10a0e1
	ldr      r0, [r0]                 ; 02257300 000090e5
	bl       Sub_02257428             ; 02257304 470000eb
	ldr      r0, [r4]                 ; 02257308 000094e5
	mov      r1, sl                   ; 0225730C 0a10a0e1
	ldr      r0, [r0, #4]             ; 02257310 040090e5
	bl       Sub_02257428             ; 02257314 430000eb
	ldr      r0, [r4]                 ; 02257318 000094e5
	mov      sb, #0                   ; 0225731C 0090a0e3
	ldrb     r0, [r0, #0x1c]          ; 02257320 1c00d0e5
	; ptr 0x022603C2
	ldr      r6, [pc, #0xe8]          ; 02257324 e8609fe5
	ldrb     r1, [r6, r0]             ; 02257328 0010d6e7
	cmp      r1, #0                   ; 0225732C 000051e3
	ble      .loc_022573A8            ; 02257330 1c0000da
	; ptr 0x022603D0
	ldr      r5, [pc, #0xdc]          ; 02257334 dc509fe5
	; ptr 0x0226044A
	ldr      fp, [pc, #0xdc]          ; 02257338 dcb09fe5
.loc_0225733C:
	add      r1, r5, r0, lsl #1       ; 0225733C 801085e0
	ldrb     ip, [sb, r1]             ; 02257340 01c0d9e7
	add      r2, fp, r0, lsl #3       ; 02257344 80218be0
	add      r3, r7, r0, lsl #2       ; 02257348 003187e0
	add      r0, r2, ip, lsl #2       ; 0225734C 0c0182e0
	ldr      r1, [r4]                 ; 02257350 001094e5
	lsl      ip, ip, #2               ; 02257354 0cc1a0e1
	ldrh     r2, [ip, r2]             ; 02257358 b2209ce1
	ldrh     r0, [r0, #2]             ; 0225735C b200d0e1
	add      r1, r1, sb, lsl #2       ; 02257360 091181e0
	ldrh     r3, [r3, #2]             ; 02257364 b230d3e1
	add      ip, sl, r0               ; 02257368 00c08ae0
	ldr      r0, [r1, #8]             ; 0225736C 080091e5
	mov      r1, r8                   ; 02257370 0810a0e1
	sub      r3, ip, r3               ; 02257374 03304ce0
	bl       Sub_0225AB4C             ; 02257378 f30d00eb
	ldr      r0, [r4]                 ; 0225737C 000094e5
	mov      r1, sl                   ; 02257380 0a10a0e1
	add      r0, r0, sb, lsl #2       ; 02257384 090180e0
	ldr      r0, [r0, #8]             ; 02257388 080090e5
	bl       Sub_02257428             ; 0225738C 250000eb
	ldr      r0, [r4]                 ; 02257390 000094e5
	add      sb, sb, #1               ; 02257394 019089e2
	ldrb     r0, [r0, #0x1c]          ; 02257398 1c00d0e5
	ldrb     r1, [r6, r0]             ; 0225739C 0010d6e7
	cmp      sb, r1                   ; 022573A0 010059e1
	blt      .loc_0225733C            ; 022573A4 e4ffffba
.loc_022573A8:
	and      r1, sl, #0xff            ; 022573A8 ff100ae2
	cmp      r1, #0xc0                ; 022573AC c00051e3
	movge    r3, #0                   ; 022573B0 0030a0a3
	movge    r1, r3                   ; 022573B4 0310a0a1
	; ptr 0x02260434
	ldrlt    r2, [pc, #0x60]          ; 022573B8 60209fb5
	lsllt    r3, r0, #2               ; 022573BC 0031a0b1
	ldrhlt   r2, [r2, r3]             ; 022573C0 b32092b1
	; ptr 0x0226041A
	ldr      r4, [pc, #0x44]          ; 022573C4 44409fe5
	lsl      r5, r0, #2               ; 022573C8 0051a0e1
	addlt    r3, r1, r2               ; 022573CC 023081b0
	; ptr 0x02260432
	ldr      r2, [pc, #0x4c]          ; 022573D0 4c209fe5
	ldrh     r0, [r4, r5]             ; 022573D4 b50094e1
	ldrh     r2, [r2, r5]             ; 022573D8 b52092e1
	cmp      r3, #0xc0                ; 022573DC c00053e3
	add      r4, sp, #4               ; 022573E0 04408de2
	movgt    r3, #0xc0                ; 022573E4 c030a0c3
	add      r2, r0, r2               ; 022573E8 022080e0
	str      r4, [sp]                 ; 022573EC 00408de5
	bl       Sub_0225BA28             ; 022573F0 8c1100eb
	mov      r0, #0                   ; 022573F4 0000a0e3
	mov      r1, r0                   ; 022573F8 0010a0e1
	mov      r2, r4                   ; 022573FC 0420a0e1
	bl       Display_0225BB20         ; 02257400 c61100eb
	add      sp, sp, #0xc             ; 02257404 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257408 f08fbde8
	.word    0x02264058          ; 0225740C
	.word    0x0226041A          ; 02257410
	.word    0x022603C2          ; 02257414
	.word    0x022603D0          ; 02257418
	.word    0x0226044A          ; 0225741C
	.word    0x02260434          ; 02257420
	.word    0x02260432          ; 02257424


Sub_02257428::
; Contains a loop
; arm at 0x02257428, 0x8C bytes
; calls: Thunk_0225AA20, Sub_0225AC84, Memcpy_0225AA28
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02257428 f84f2de9
	sub      sp, sp, #8               ; 0225742C 08d04de2
	mov      sl, r0                   ; 02257430 00a0a0e1
	mov      sb, r1                   ; 02257434 0190a0e1
	bl       Thunk_0225AA20           ; 02257438 780d00eb
	mov      r7, r0                   ; 0225743C 0070a0e1
	cmp      r7, #0                   ; 02257440 000057e3
	mov      r8, #0                   ; 02257444 0080a0e3
	addle    sp, sp, #8               ; 02257448 08d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225744C f88fbdd8
	mov      fp, #0x200               ; 02257450 02bca0e3
	mov      r4, r8                   ; 02257454 0840a0e1
	add      r6, sp, #4               ; 02257458 04608de2
	add      r5, sp, #0               ; 0225745C 00508de2
.loc_02257460:
	mov      r0, sl                   ; 02257460 0a00a0e1
	mov      r1, r8                   ; 02257464 0810a0e1
	mov      r2, r6                   ; 02257468 0620a0e1
	mov      r3, r5                   ; 0225746C 0530a0e1
	bl       Sub_0225AC84             ; 02257470 030e00eb
	ldr      r0, [sp]                 ; 02257474 00009de5
	cmp      r0, sb                   ; 02257478 090050e1
	blt      .loc_0225748C            ; 0225747C 020000ba
	cmp      r0, #0xc0                ; 02257480 c00050e3
	movlt    r2, r4                   ; 02257484 0420a0b1
	blt      .loc_02257490            ; 02257488 000000ba
.loc_0225748C:
	mov      r2, fp                   ; 0225748C 0b20a0e1
.loc_02257490:
	mov      r0, sl                   ; 02257490 0a00a0e1
	mov      r1, r8                   ; 02257494 0810a0e1
	mov      r3, #0                   ; 02257498 0030a0e3
	bl       Memcpy_0225AA28          ; 0225749C 610d00eb
	add      r8, r8, #1               ; 022574A0 018088e2
	cmp      r8, r7                   ; 022574A4 070058e1
	blt      .loc_02257460            ; 022574A8 ecffffba
	add      sp, sp, #8               ; 022574AC 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022574B0 f88fbde8


Sub_022574B4::
; General logic (not yet identified)
; arm at 0x022574B4, 0xBC bytes
; calls: Thunk_0225AA14, Memcpy_0225AD08, Sub_0225AB4C, Memcpy_0225AC24
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022574B4 f8402de9
	ldr      r7, [pc, #0x9c]          ; 022574B8 9c709fe5
	mov      r5, #0                   ; 022574BC 0050a0e3
	ldr      r1, [r7]                 ; 022574C0 001097e5
	mov      r6, r0                   ; 022574C4 0060a0e1
	add      r0, r1, r6, lsl #2       ; 022574C8 060181e0
	ldr      r0, [r0, #8]             ; 022574CC 080090e5
	mov      r1, r5                   ; 022574D0 0510a0e1
	bl       Thunk_0225AA14           ; 022574D4 4e0d00eb
	ldr      r2, [r7]                 ; 022574D8 002097e5
	; ptr 0x022603E4
	ldr      r1, [pc, #0x7c]          ; 022574DC 7c109fe5
	ldrb     r3, [r2, #0x1c]          ; 022574E0 1c30d2e5
	mov      r2, r0                   ; 022574E4 0020a0e1
	mov      r0, r5                   ; 022574E8 0500a0e1
	add      r1, r1, r3, lsl #1       ; 022574EC 831081e0
	ldrb     r1, [r6, r1]             ; 022574F0 0110d6e7
	add      r1, r1, #1               ; 022574F4 011081e2
	bl       Memcpy_0225AD08          ; 022574F8 020e00eb
	ldr      r0, [r7]                 ; 022574FC 000097e5
	; ptr 0x022603D0
	ldr      r1, [pc, #0x5c]          ; 02257500 5c109fe5
	ldrb     r2, [r0, #0x1c]          ; 02257504 1c20d0e5
	add      r0, r0, r6, lsl #2       ; 02257508 060180e0
	ldr      r0, [r0, #8]             ; 0225750C 080090e5
	add      r1, r1, r2, lsl #1       ; 02257510 821081e0
	ldrb     r3, [r6, r1]             ; 02257514 0130d6e7
	sub      r4, r5, #1               ; 02257518 014045e2
	mov      r1, r4                   ; 0225751C 0410a0e1
	lsl      lr, r3, #2               ; 02257520 03e1a0e1
	; ptr 0x0226044A
	ldr      ip, [pc, #0x3c]          ; 02257524 3cc09fe5
	; ptr 0x0226044C
	ldr      r3, [pc, #0x3c]          ; 02257528 3c309fe5
	add      ip, ip, r2, lsl #3       ; 0225752C 82c18ce0
	add      r3, r3, r2, lsl #3       ; 02257530 823183e0
	ldrh     r2, [lr, ip]             ; 02257534 bc209ee1
	ldrh     r3, [lr, r3]             ; 02257538 b3309ee1
	bl       Sub_0225AB4C             ; 0225753C 820d00eb
	ldr      r0, [r7]                 ; 02257540 000097e5
	mov      r1, r4                   ; 02257544 0410a0e1
	add      r0, r0, r6, lsl #2       ; 02257548 060180e0
	ldr      r0, [r0, #8]             ; 0225754C 080090e5
	mov      r2, r5                   ; 02257550 0520a0e1
	bl       Memcpy_0225AC24          ; 02257554 b20d00eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02257558 f880bde8
	.word    0x02264058          ; 0225755C
	.word    0x022603E4          ; 02257560
	.word    0x022603D0          ; 02257564
	.word    0x0226044A          ; 02257568
	.word    0x0226044C          ; 0225756C


Sub_02257570::
; General logic (not yet identified)
; arm at 0x02257570, 0x3C bytes
; calls: Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02257570 08402de9
	ldr      r1, [pc, #0x28]          ; 02257574 28109fe5
	ldr      r3, [r1]                 ; 02257578 003091e5
	ldrb     r2, [r3, #0x1d]          ; 0225757C 1d20d3e5
	add      r2, r2, #1               ; 02257580 012082e2
	strb     r2, [r3, #0x1d]          ; 02257584 1d20c3e5
	ldr      r1, [r1]                 ; 02257588 001091e5
	ldrb     r1, [r1, #0x1d]          ; 0225758C 1d10d1e5
	cmp      r1, #8                   ; 02257590 080051e3
	poplo    {r3, pc}                 ; 02257594 0880bd38
	; func pointer
	ldr      r1, [pc, #8]             ; 02257598 08109fe5
	bl       Thunk_0225D150           ; 0225759C eb1600eb
	pop      {r3, pc}                 ; 022575A0 0880bde8
	.word    0x02264058          ; 022575A4
	; func pointer -> Display_022575AC
	.word    0x022575AC          ; 022575A8


Display_022575AC::
; General logic (not yet identified)
; arm at 0x022575AC, 0x8C bytes, class: display
; calls: Sub_0225AC84, Display_0225729C, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022575AC 38402de9
	sub      sp, sp, #8               ; 022575B0 08d04de2
	ldr      r4, [pc, #0x70]          ; 022575B4 70409fe5
	mov      r5, r0                   ; 022575B8 0050a0e1
	ldr      r0, [r4]                 ; 022575BC 000094e5
	add      r2, sp, #4               ; 022575C0 04208de2
	ldr      r0, [r0]                 ; 022575C4 000090e5
	add      r3, sp, #0               ; 022575C8 00308de2
	mov      r1, #0                   ; 022575CC 0010a0e3
	bl       Sub_0225AC84             ; 022575D0 ab0d00eb
	ldr      r0, [sp]                 ; 022575D4 00009de5
	add      r0, r0, #0xc             ; 022575D8 0c0080e2
	str      r0, [sp]                 ; 022575DC 00008de5
	bl       Display_0225729C         ; 022575E0 2dffffeb
	ldr      r0, [sp]                 ; 022575E4 00009de5
	cmp      r0, #0xc0                ; 022575E8 c00050e3
	addlt    sp, sp, #8               ; 022575EC 08d08db2
	poplt    {r3, r4, r5, pc}         ; 022575F0 3880bdb8
	ldr      r0, [r4]                 ; 022575F4 000094e5
	ldrb     r0, [r0, #0x1e]          ; 022575F8 1e00d0e5
	cmp      r0, #0                   ; 022575FC 000050e3
	beq      .loc_02257618            ; 02257600 0400000a
	; func pointer
	ldr      r1, [pc, #0x24]          ; 02257604 24109fe5
	mov      r0, r5                   ; 02257608 0500a0e1
	bl       Thunk_0225D150           ; 0225760C cf1600eb
	add      sp, sp, #8               ; 02257610 08d08de2
	pop      {r3, r4, r5, pc}         ; 02257614 3880bde8
.loc_02257618:
	; func pointer
	ldr      r1, [pc, #0x14]          ; 02257618 14109fe5
	mov      r0, r5                   ; 0225761C 0500a0e1
	bl       Thunk_0225D150           ; 02257620 ca1600eb
	add      sp, sp, #8               ; 02257624 08d08de2
	pop      {r3, r4, r5, pc}         ; 02257628 3880bde8
	.word    0x02264058          ; 0225762C
	; func pointer -> Display_02257638
	.word    0x02257638          ; 02257630
	; func pointer -> Display_02257690
	.word    0x02257690          ; 02257634


Display_02257638::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x02257638, 0x58 bytes, class: display
; calls: Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02257638 38402de9
	ldr      r5, [pc, #0x40]          ; 0225763C 40509fe5
	mov      r4, r0                   ; 02257640 0040a0e1
	ldr      r2, [r5]                 ; 02257644 002095e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x38]          ; 02257648 38009fe5
	ldrsb    r1, [r2, #0x1a]          ; 0225764C da11d2e1
	add      r1, r1, #1               ; 02257650 011081e2
	strb     r1, [r2, #0x1a]          ; 02257654 1a10c2e5
	ldr      r1, [r5]                 ; 02257658 001095e5
	ldrsb    r1, [r1, #0x1a]          ; 0225765C da11d1e1
	bl       #0x2001b44               ; 02257660 37a9f6eb
	ldr      r0, [r5]                 ; 02257664 000095e5
	ldrsb    r0, [r0, #0x1a]          ; 02257668 da01d0e1
	cmp      r0, #0                   ; 0225766C 000050e3
	poplt    {r3, r4, r5, pc}         ; 02257670 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02257674 10109fe5
	mov      r0, r4                   ; 02257678 0400a0e1
	bl       Thunk_0225D150           ; 0225767C b31600eb
	pop      {r3, r4, r5, pc}         ; 02257680 3880bde8
	.word    0x02264058          ; 02257684
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000050          ; 02257688
	; func pointer -> Display_02257690
	.word    0x02257690          ; 0225768C


Display_02257690::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Contains a loop
; arm at 0x02257690, 0xA8 bytes, class: display
; calls: Sub_0225A994, Sub_0225B460, Sub_0225D158, Sub_0225BE6C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02257690 f8402de9
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r2, #0x4000000           ; 02257694 0123a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r2]                 ; 02257698 001092e5
	ldr      r7, [pc, #0x88]          ; 0225769C 88709fe5
	bic      r1, r1, #0xe000          ; 022576A0 0e1ac1e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [r2]                 ; 022576A4 001082e5
	ldr      r1, [r7]                 ; 022576A8 001097e5
	mov      r6, r0                   ; 022576AC 0060a0e1
	ldr      r0, [r1]                 ; 022576B0 000091e5
	bl       Sub_0225A994             ; 022576B4 b60c00eb
	ldr      r0, [r7]                 ; 022576B8 000097e5
	ldr      r0, [r0, #4]             ; 022576BC 040090e5
	bl       Sub_0225A994             ; 022576C0 b30c00eb
	ldr      r1, [r7]                 ; 022576C4 001097e5
	; ptr 0x022603C2
	ldr      r4, [pc, #0x60]          ; 022576C8 60409fe5
	ldrb     r0, [r1, #0x1c]          ; 022576CC 1c00d1e5
	mov      r5, #0                   ; 022576D0 0050a0e3
	ldrb     r0, [r4, r0]             ; 022576D4 0000d4e7
	cmp      r0, #0                   ; 022576D8 000050e3
	ble      .loc_0225770C            ; 022576DC 0a0000da
.loc_022576E0:
	add      r0, r1, r5, lsl #2       ; 022576E0 050181e0
	ldr      r0, [r0, #8]             ; 022576E4 080090e5
	cmp      r0, #0                   ; 022576E8 000050e3
	beq      .loc_022576F4            ; 022576EC 0000000a
	bl       Sub_0225A994             ; 022576F0 a70c00eb
.loc_022576F4:
	ldr      r1, [r7]                 ; 022576F4 001097e5
	add      r5, r5, #1               ; 022576F8 015085e2
	ldrb     r0, [r1, #0x1c]          ; 022576FC 1c00d1e5
	ldrb     r0, [r4, r0]             ; 02257700 0000d4e7
	cmp      r5, r0                   ; 02257704 000055e1
	blt      .loc_022576E0            ; 02257708 f4ffffba
.loc_0225770C:
	ldr      r0, [r1, #0x10]          ; 0225770C 100091e5
	bl       Sub_0225B460             ; 02257710 520f00eb
	mov      r1, r6                   ; 02257714 0610a0e1
	mov      r0, #1                   ; 02257718 0100a0e3
	bl       Sub_0225D158             ; 0225771C 8d1600eb
	ldr      r0, [pc, #0xc]           ; 02257720 0c009fe5
	bl       Sub_0225BE6C             ; 02257724 d01100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02257728 f880bde8
	.word    0x02264058          ; 0225772C
	.word    0x022603C2          ; 02257730
	.word    0x02264058          ; 02257734


Sub_02257738::
; General logic (not yet identified)
; arm at 0x02257738, 0x3C bytes
; calls: Sub_022583C0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02257738 10402de9
	ldr      r4, [pc, #0x2c]          ; 0225773C 2c409fe5
	add      r1, r0, #0x160           ; 02257740 161e80e2
	str      r0, [r4]                 ; 02257744 000084e5
	add      r0, r1, #0x1b000         ; 02257748 1b0a81e2
	bl       Sub_022583C0             ; 0225774C 1b0300eb
	ldr      r0, [r4]                 ; 02257750 000094e5
	mov      r1, #0                   ; 02257754 0010a0e3
	add      r0, r0, #0x1b000         ; 02257758 1b0a80e2
	str      r1, [r0, #0x140]         ; 0225775C 401180e5
	ldr      r0, [r4]                 ; 02257760 000094e5
	add      r0, r0, #0x1b000         ; 02257764 1b0a80e2
	str      r1, [r0, #0x144]         ; 02257768 441180e5
	pop      {r4, pc}                 ; 0225776C 1080bde8
	.word    0x0226405C          ; 02257770


Sub_02257774::
; Contains a loop
; arm at 0x02257774, 0x114 bytes
; calls: Sub_022581A0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02257774 38402de9
	sub      sp, sp, #0x28            ; 02257778 28d04de2
	ldrb     r3, [sp, #0x12]          ; 0225777C 1230dde5
	mov      r4, r1                   ; 02257780 0140a0e1
	ldr      r2, [pc, #0xf0]          ; 02257784 f0209fe5
	bic      r1, r3, #0xf             ; 02257788 0f10c3e3
	orr      r1, r1, #1               ; 0225778C 011081e3
	strb     r1, [sp, #0x12]          ; 02257790 1210cde5
	ldrb     r3, [r2, #0x1a]          ; 02257794 1a30d2e5
	mov      r5, r0                   ; 02257798 0050a0e1
	add      r0, r2, #6               ; 0225779C 060082e2
	add      r1, sp, #0x14            ; 022577A0 14108de2
	mov      r2, #0x14                ; 022577A4 1420a0e3
	strb     r3, [sp, #0x13]          ; 022577A8 1330cde5
	bl       MiCpuCopy8               ; 022577AC 53c2f6eb
	ldrb     r2, [sp, #0x12]          ; 022577B0 1220dde5
	ldr      r0, [pc, #0xc4]          ; 022577B4 c4009fe5
	add      lr, sp, #4               ; 022577B8 04e08de2
	mov      r1, #0                   ; 022577BC 0010a0e3
	ldr      r0, [r0]                 ; 022577C0 000090e5
	bic      r2, r2, #0xf0            ; 022577C4 f020c2e3
	mov      ip, r0                   ; 022577C8 00c0a0e1
	strb     r2, [sp, #0x12]          ; 022577CC 1220cde5
	strh     r1, [lr]                 ; 022577D0 b010cee1
	strh     r1, [lr, #2]             ; 022577D4 b210cee1
	strh     r1, [lr, #4]             ; 022577D8 b410cee1
	strh     r1, [lr, #6]             ; 022577DC b610cee1
	strh     r1, [lr, #8]             ; 022577E0 b810cee1
	strh     r1, [lr, #0xa]           ; 022577E4 ba10cee1
	strh     r1, [lr, #0xc]           ; 022577E8 bc10cee1
	mov      r3, #3                   ; 022577EC 0330a0e3
.loc_022577F0:
	ldrh     r1, [lr, #2]             ; 022577F0 b210dee1
	ldrh     r2, [lr], #4             ; 022577F4 b420dee0
	subs     r3, r3, #1               ; 022577F8 013053e2
	strh     r1, [ip, #2]             ; 022577FC b210cce1
	strh     r2, [ip], #4             ; 02257800 b420cce0
	bne      .loc_022577F0            ; 02257804 f9ffff1a
	ldrh     r2, [lr]                 ; 02257808 b020dee1
	add      r1, r0, #0x40            ; 0225780C 401080e2
	add      r1, r1, #0x10000         ; 02257810 011881e2
	strh     r2, [ip]                 ; 02257814 b020cce1
	add      r0, r0, #0x1b000         ; 02257818 1b0a80e2
	str      r1, [r0, #0x140]         ; 0225781C 401180e5
	mov      r1, #2                   ; 02257820 0210a0e3
	str      r1, [sp]                 ; 02257824 00108de5
	ldr      r0, [pc, #0x50]          ; 02257828 50009fe5
	add      r1, sp, #0x12            ; 0225782C 12108de2
	ldr      r0, [r0]                 ; 02257830 000090e5
	mov      r2, r5                   ; 02257834 0520a0e1
	add      r0, r0, #0x1b000         ; 02257838 1b0a80e2
	ldr      r0, [r0, #0x140]         ; 0225783C 400190e5
	mov      r3, r4                   ; 02257840 0430a0e1
	bl       Sub_02017E1C             ; 02257844 7401f7eb
	cmp      r0, #0                   ; 02257848 000050e3
	beq      .loc_02257854            ; 0225784C 0000000a
	bl       CacheMpu_020076A4        ; 02257850 93bff6eb
.loc_02257854:
	mov      r4, #1                   ; 02257854 0140a0e3
	mov      r1, r4                   ; 02257858 0410a0e1
	mov      r0, #0x100               ; 0225785C 010ca0e3
	bl       Sub_02018064             ; 02257860 ff01f7eb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02257864 18009fe5
	bl       Sub_020140BC             ; 02257868 13f2f6eb
	mov      r0, r4                   ; 0225786C 0400a0e1
	bl       Sub_022581A0             ; 02257870 4a0200eb
	add      sp, sp, #0x28            ; 02257874 28d08de2
	pop      {r3, r4, r5, pc}         ; 02257878 3880bde8
	.word    0x02FFFC80          ; 0225787C
	.word    0x0226405C          ; 02257880
	; func pointer -> Sub_02257E84
	.word    0x02257E84          ; 02257884


Sub_02257888::
; General logic (not yet identified)
; arm at 0x02257888, 0x48 bytes
; calls: Sub_022581A0, Sub_022578D0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02257888 38402de9
	mov      r5, r0                   ; 0225788C 0050a0e1
	mov      r4, r1                   ; 02257890 0140a0e1
	mov      r0, #2                   ; 02257894 0200a0e3
	bl       Sub_022581A0             ; 02257898 400200eb
	mov      r0, r4                   ; 0225789C 0400a0e1
	bl       Sub_02018394             ; 022578A0 bb02f7eb
	cmp      r0, #0                   ; 022578A4 000050e3
	beq      .loc_022578B8            ; 022578A8 0200000a
	mov      r0, #7                   ; 022578AC 0700a0e3
	bl       Sub_022581A0             ; 022578B0 3a0200eb
	pop      {r3, r4, r5, pc}         ; 022578B4 3880bde8
.loc_022578B8:
	mov      r0, r5                   ; 022578B8 0500a0e1
	bl       Sub_022578D0             ; 022578BC 030000eb
	cmp      r0, #0                   ; 022578C0 000050e3
	popne    {r3, r4, r5, pc}         ; 022578C4 3880bd18
	bl       CacheMpu_020076A4        ; 022578C8 75bff6eb
	pop      {r3, r4, r5, pc}         ; 022578CC 3880bde8


Sub_022578D0::
; Leaf function (calls nothing)
; arm at 0x022578D0, 0xD0 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022578D0 f8402de9
	sub      sp, sp, #0x48            ; 022578D4 48d04de2
	mov      r6, r0                   ; 022578D8 0060a0e1
	ldr      r0, [r6]                 ; 022578DC 000096e5
	mov      r5, #0                   ; 022578E0 0050a0e3
	cmp      r0, #0                   ; 022578E4 000050e3
	moveq    r4, r5                   ; 022578E8 0540a001
	beq      .loc_02257918            ; 022578EC 0900000a
	add      r4, sp, #0               ; 022578F0 00408de2
	mov      r0, r4                   ; 022578F4 0400a0e1
	bl       Sub_0200B2EC             ; 022578F8 7bcef6eb
	ldr      r1, [r6]                 ; 022578FC 001096e5
	mov      r0, r4                   ; 02257900 0400a0e1
	bl       Thunk_0200B67C           ; 02257904 5ccff6eb
	cmp      r0, #0                   ; 02257908 000050e3
	addeq    sp, sp, #0x48            ; 0225790C 48d08d02
	moveq    r0, r5                   ; 02257910 0500a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 02257914 f880bd08
.loc_02257918:
	mov      r0, r4                   ; 02257918 0400a0e1
	bl       Sub_0201542C             ; 0225791C c2f6f6eb
	cmp      r0, #0                   ; 02257920 000050e3
	beq      .loc_02257980            ; 02257924 1500000a
	ldr      r7, [pc, #0x6c]          ; 02257928 6c709fe5
	ldr      r0, [r7]                 ; 0225792C 000097e5
	add      r1, r0, #0x2c            ; 02257930 2c1080e2
	add      r0, r0, #0x1b000         ; 02257934 1b0a80e2
	str      r1, [r0, #0x144]         ; 02257938 441180e5
	ldr      r0, [r7]                 ; 0225793C 000097e5
	add      r0, r0, #0x1b000         ; 02257940 1b0a80e2
	ldr      r1, [r0, #0x144]         ; 02257944 441190e5
	cmp      r1, #0                   ; 02257948 000051e3
	beq      .loc_02257980            ; 0225794C 0b00000a
	mov      r0, r4                   ; 02257950 0400a0e1
	mov      r2, #0x10000             ; 02257954 0128a0e3
	bl       Sub_020154B0             ; 02257958 d4f6f6eb
	cmp      r0, #0                   ; 0225795C 000050e3
	beq      .loc_02257980            ; 02257960 0600000a
	ldr      r1, [r7]                 ; 02257964 001097e5
	mov      r0, r6                   ; 02257968 0600a0e1
	add      r1, r1, #0x1b000         ; 0225796C 1b1a81e2
	ldr      r1, [r1, #0x144]         ; 02257970 441191e5
	bl       Sub_02015A54             ; 02257974 36f8f6eb
	cmp      r0, #0                   ; 02257978 000050e3
	movne    r5, #1                   ; 0225797C 0150a013
.loc_02257980:
	add      r0, sp, #0               ; 02257980 00008de2
	cmp      r4, r0                   ; 02257984 000054e1
	bne      .loc_02257990            ; 02257988 0000001a
	bl       Sub_0200B4C0             ; 0225798C cbcef6eb
.loc_02257990:
	mov      r0, r5                   ; 02257990 0500a0e1
	add      sp, sp, #0x48            ; 02257994 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02257998 f880bde8
	.word    0x0226405C          ; 0225799C


Sub_022579A0::
; Leaf function (calls nothing)
; arm at 0x022579A0, 0xA0 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022579A0 38402de9
	mov      r5, #1                   ; 022579A4 0150a0e3
	mov      r1, r5                   ; 022579A8 0510a0e1
	mov      r4, r0                   ; 022579AC 0040a0e1
	bl       Sub_020141B0             ; 022579B0 fef1f6eb
	cmp      r0, #0                   ; 022579B4 000050e3
	popne    {r3, r4, r5, pc}         ; 022579B8 3880bd18
	mvn      r0, r5, lsl r4           ; 022579BC 1504e0e1
	lsl      r5, r0, #0x10            ; 022579C0 0058a0e1
	bl       OsDisableIrq             ; 022579C4 4abef6eb
	ldr      r1, [pc, #0x6c]          ; 022579C8 6c109fe5
	ldr      r3, [r1]                 ; 022579CC 003091e5
	ldrh     r2, [r3, #2]             ; 022579D0 b220d3e1
	and      r2, r2, r5, lsr #16      ; 022579D4 252802e0
	strh     r2, [r3, #2]             ; 022579D8 b220c3e1
	ldr      r3, [r1]                 ; 022579DC 003091e5
	ldrh     r2, [r3, #4]             ; 022579E0 b420d3e1
	and      r2, r2, r5, lsr #16      ; 022579E4 252802e0
	strh     r2, [r3, #4]             ; 022579E8 b420c3e1
	ldr      r3, [r1]                 ; 022579EC 003091e5
	ldrh     r2, [r3, #6]             ; 022579F0 b620d3e1
	and      r2, r2, r5, lsr #16      ; 022579F4 252802e0
	strh     r2, [r3, #6]             ; 022579F8 b620c3e1
	ldr      r3, [r1]                 ; 022579FC 003091e5
	ldrh     r2, [r3, #8]             ; 02257A00 b820d3e1
	and      r2, r2, r5, lsr #16      ; 02257A04 252802e0
	strh     r2, [r3, #8]             ; 02257A08 b820c3e1
	ldr      r3, [r1]                 ; 02257A0C 003091e5
	ldrh     r2, [r3, #0xa]           ; 02257A10 ba20d3e1
	and      r2, r2, r5, lsr #16      ; 02257A14 252802e0
	strh     r2, [r3, #0xa]           ; 02257A18 ba20c3e1
	ldr      r2, [r1]                 ; 02257A1C 002091e5
	ldrh     r1, [r2, #0xc]           ; 02257A20 bc10d2e1
	and      r1, r1, r5, lsr #16      ; 02257A24 251801e0
	strh     r1, [r2, #0xc]           ; 02257A28 bc10c2e1
	bl       OsRestoreIrq             ; 02257A2C 35bef6eb
	mov      r0, r4                   ; 02257A30 0400a0e1
	bl       Sub_020184C8             ; 02257A34 a302f7eb
	pop      {r3, r4, r5, pc}         ; 02257A38 3880bde8
	.word    0x0226405C          ; 02257A3C


Sub_02257A40::
; Leaf function (calls nothing)
; arm at 0x02257A40, 0xDC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02257A40 38402de9
	mov      r1, #0                   ; 02257A44 0010a0e3
	mov      r4, r0                   ; 02257A48 0040a0e1
	bl       Sub_020141B0             ; 02257A4C d7f1f6eb
	cmp      r0, #0                   ; 02257A50 000050e3
	bne      .loc_02257ADC            ; 02257A54 2000001a
	mov      r0, #1                   ; 02257A58 0100a0e3
	mvn      r0, r0, lsl r4           ; 02257A5C 1004e0e1
	lsl      r5, r0, #0x10            ; 02257A60 0058a0e1
	bl       OsDisableIrq             ; 02257A64 22bef6eb
	ldr      r1, [pc, #0xa8]          ; 02257A68 a8109fe5
	ldr      r3, [r1]                 ; 02257A6C 003091e5
	ldrh     r2, [r3, #2]             ; 02257A70 b220d3e1
	and      r2, r2, r5, lsr #16      ; 02257A74 252802e0
	strh     r2, [r3, #2]             ; 02257A78 b220c3e1
	ldr      r3, [r1]                 ; 02257A7C 003091e5
	ldrh     r2, [r3, #4]             ; 02257A80 b420d3e1
	and      r2, r2, r5, lsr #16      ; 02257A84 252802e0
	strh     r2, [r3, #4]             ; 02257A88 b420c3e1
	ldr      r3, [r1]                 ; 02257A8C 003091e5
	ldrh     r2, [r3, #6]             ; 02257A90 b620d3e1
	and      r2, r2, r5, lsr #16      ; 02257A94 252802e0
	strh     r2, [r3, #6]             ; 02257A98 b620c3e1
	ldr      r3, [r1]                 ; 02257A9C 003091e5
	ldrh     r2, [r3, #8]             ; 02257AA0 b820d3e1
	and      r2, r2, r5, lsr #16      ; 02257AA4 252802e0
	strh     r2, [r3, #8]             ; 02257AA8 b820c3e1
	ldr      r3, [r1]                 ; 02257AAC 003091e5
	ldrh     r2, [r3, #0xa]           ; 02257AB0 ba20d3e1
	and      r2, r2, r5, lsr #16      ; 02257AB4 252802e0
	strh     r2, [r3, #0xa]           ; 02257AB8 ba20c3e1
	ldr      r2, [r1]                 ; 02257ABC 002091e5
	ldrh     r1, [r2, #0xc]           ; 02257AC0 bc10d2e1
	and      r1, r1, r5, lsr #16      ; 02257AC4 251801e0
	strh     r1, [r2, #0xc]           ; 02257AC8 bc10c2e1
	bl       OsRestoreIrq             ; 02257ACC 0dbef6eb
	mov      r0, r4                   ; 02257AD0 0400a0e1
	bl       Sub_020184C8             ; 02257AD4 7b02f7eb
	pop      {r3, r4, r5, pc}         ; 02257AD8 3880bde8
.loc_02257ADC:
	bl       OsDisableIrq             ; 02257ADC 04bef6eb
	ldr      r2, [pc, #0x30]          ; 02257AE0 30209fe5
	mov      r1, #1                   ; 02257AE4 0110a0e3
	ldr      r5, [r2]                 ; 02257AE8 005092e5
	mvn      r1, r1, lsl r4           ; 02257AEC 1114e0e1
	ldrh     r3, [r5, #4]             ; 02257AF0 b430d5e1
	lsl      r1, r1, #0x10            ; 02257AF4 0118a0e1
	and      r3, r3, r1, lsr #16      ; 02257AF8 213803e0
	strh     r3, [r5, #4]             ; 02257AFC b430c5e1
	ldr      r3, [r2]                 ; 02257B00 003092e5
	ldrh     r2, [r3, #2]             ; 02257B04 b220d3e1
	and      r1, r2, r1, lsr #16      ; 02257B08 211802e0
	strh     r1, [r3, #2]             ; 02257B0C b210c3e1
	bl       OsRestoreIrq             ; 02257B10 fcbdf6eb
	pop      {r3, r4, r5, pc}         ; 02257B14 3880bde8
	.word    0x0226405C          ; 02257B18


Sub_02257B1C::
; Leaf function (calls nothing)
; arm at 0x02257B1C, 0xE4 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02257B1C 38402de9
	mov      r1, #2                   ; 02257B20 0210a0e3
	mov      r4, r0                   ; 02257B24 0040a0e1
	bl       Sub_020141B0             ; 02257B28 a0f1f6eb
	cmp      r0, #0                   ; 02257B2C 000050e3
	bne      .loc_02257BB8            ; 02257B30 2000001a
	mov      r0, #1                   ; 02257B34 0100a0e3
	mvn      r0, r0, lsl r4           ; 02257B38 1004e0e1
	lsl      r5, r0, #0x10            ; 02257B3C 0058a0e1
	bl       OsDisableIrq             ; 02257B40 ebbdf6eb
	ldr      r1, [pc, #0xb0]          ; 02257B44 b0109fe5
	ldr      r3, [r1]                 ; 02257B48 003091e5
	ldrh     r2, [r3, #2]             ; 02257B4C b220d3e1
	and      r2, r2, r5, lsr #16      ; 02257B50 252802e0
	strh     r2, [r3, #2]             ; 02257B54 b220c3e1
	ldr      r3, [r1]                 ; 02257B58 003091e5
	ldrh     r2, [r3, #4]             ; 02257B5C b420d3e1
	and      r2, r2, r5, lsr #16      ; 02257B60 252802e0
	strh     r2, [r3, #4]             ; 02257B64 b420c3e1
	ldr      r3, [r1]                 ; 02257B68 003091e5
	ldrh     r2, [r3, #6]             ; 02257B6C b620d3e1
	and      r2, r2, r5, lsr #16      ; 02257B70 252802e0
	strh     r2, [r3, #6]             ; 02257B74 b620c3e1
	ldr      r3, [r1]                 ; 02257B78 003091e5
	ldrh     r2, [r3, #8]             ; 02257B7C b820d3e1
	and      r2, r2, r5, lsr #16      ; 02257B80 252802e0
	strh     r2, [r3, #8]             ; 02257B84 b820c3e1
	ldr      r3, [r1]                 ; 02257B88 003091e5
	ldrh     r2, [r3, #0xa]           ; 02257B8C ba20d3e1
	and      r2, r2, r5, lsr #16      ; 02257B90 252802e0
	strh     r2, [r3, #0xa]           ; 02257B94 ba20c3e1
	ldr      r2, [r1]                 ; 02257B98 002091e5
	ldrh     r1, [r2, #0xc]           ; 02257B9C bc10d2e1
	and      r1, r1, r5, lsr #16      ; 02257BA0 251801e0
	strh     r1, [r2, #0xc]           ; 02257BA4 bc10c2e1
	bl       OsRestoreIrq             ; 02257BA8 d6bdf6eb
	mov      r0, r4                   ; 02257BAC 0400a0e1
	bl       Sub_020184C8             ; 02257BB0 4402f7eb
	pop      {r3, r4, r5, pc}         ; 02257BB4 3880bde8
.loc_02257BB8:
	bl       OsDisableIrq             ; 02257BB8 cdbdf6eb
	mov      ip, #1                   ; 02257BBC 01c0a0e3
	ldr      r2, [pc, #0x34]          ; 02257BC0 34209fe5
	mvn      r1, ip, lsl r4           ; 02257BC4 1c14e0e1
	ldr      r5, [r2]                 ; 02257BC8 005092e5
	lsl      r1, r1, #0x10            ; 02257BCC 0118a0e1
	ldrh     r3, [r5, #6]             ; 02257BD0 b630d5e1
	lsl      r4, ip, r4               ; 02257BD4 1c44a0e1
	and      r1, r3, r1, lsr #16      ; 02257BD8 211803e0
	strh     r1, [r5, #6]             ; 02257BDC b610c5e1
	ldr      r3, [r2]                 ; 02257BE0 003092e5
	lsl      r1, r4, #0x10            ; 02257BE4 0418a0e1
	ldrh     r2, [r3, #8]             ; 02257BE8 b820d3e1
	orr      r1, r2, r1, lsr #16      ; 02257BEC 211882e1
	strh     r1, [r3, #8]             ; 02257BF0 b810c3e1
	bl       OsRestoreIrq             ; 02257BF4 c3bdf6eb
	pop      {r3, r4, r5, pc}         ; 02257BF8 3880bde8
	.word    0x0226405C          ; 02257BFC


Sub_02257C00::
; Contains a loop
; arm at 0x02257C00, 0xE0 bytes
; calls: Sub_022581A0, Sub_02257B1C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02257C00 f8402de9
	mov      r0, #3                   ; 02257C04 0300a0e3
	bl       Sub_022581A0             ; 02257C08 640100eb
	mov      r5, #1                   ; 02257C0C 0150a0e3
	ldr      r7, [pc, #0xc4]          ; 02257C10 c4709fe5
	mov      r4, r5                   ; 02257C14 0540a0e1
.loc_02257C18:
	ldr      r1, [r7]                 ; 02257C18 001097e5
	ldrh     r0, [r1, #2]             ; 02257C1C b200d1e1
	tst      r0, r4, lsl r5           ; 02257C20 140510e1
	beq      .loc_02257CC4            ; 02257C24 2600000a
	ldrh     r0, [r1, #4]             ; 02257C28 b400d1e1
	tst      r0, r4, lsl r5           ; 02257C2C 140510e1
	bne      .loc_02257CC4            ; 02257C30 2300001a
	ldrh     r0, [r1, #6]             ; 02257C34 b600d1e1
	tst      r0, r4, lsl r5           ; 02257C38 140510e1
	bne      .loc_02257CBC            ; 02257C3C 1e00001a
	mvn      r0, r4, lsl r5           ; 02257C40 1405e0e1
	lsl      r6, r0, #0x10            ; 02257C44 0068a0e1
	bl       OsDisableIrq             ; 02257C48 a9bdf6eb
	ldr      r2, [r7]                 ; 02257C4C 002097e5
	ldrh     r1, [r2, #2]             ; 02257C50 b210d2e1
	and      r1, r1, r6, lsr #16      ; 02257C54 261801e0
	strh     r1, [r2, #2]             ; 02257C58 b210c2e1
	ldr      r2, [r7]                 ; 02257C5C 002097e5
	ldrh     r1, [r2, #4]             ; 02257C60 b410d2e1
	and      r1, r1, r6, lsr #16      ; 02257C64 261801e0
	strh     r1, [r2, #4]             ; 02257C68 b410c2e1
	ldr      r2, [r7]                 ; 02257C6C 002097e5
	ldrh     r1, [r2, #6]             ; 02257C70 b610d2e1
	and      r1, r1, r6, lsr #16      ; 02257C74 261801e0
	strh     r1, [r2, #6]             ; 02257C78 b610c2e1
	ldr      r2, [r7]                 ; 02257C7C 002097e5
	ldrh     r1, [r2, #8]             ; 02257C80 b810d2e1
	and      r1, r1, r6, lsr #16      ; 02257C84 261801e0
	strh     r1, [r2, #8]             ; 02257C88 b810c2e1
	ldr      r2, [r7]                 ; 02257C8C 002097e5
	ldrh     r1, [r2, #0xa]           ; 02257C90 ba10d2e1
	and      r1, r1, r6, lsr #16      ; 02257C94 261801e0
	strh     r1, [r2, #0xa]           ; 02257C98 ba10c2e1
	ldr      r2, [r7]                 ; 02257C9C 002097e5
	ldrh     r1, [r2, #0xc]           ; 02257CA0 bc10d2e1
	and      r1, r1, r6, lsr #16      ; 02257CA4 261801e0
	strh     r1, [r2, #0xc]           ; 02257CA8 bc10c2e1
	bl       OsRestoreIrq             ; 02257CAC 95bdf6eb
	mov      r0, r5                   ; 02257CB0 0500a0e1
	bl       Sub_020184C8             ; 02257CB4 0302f7eb
	b        .loc_02257CC4            ; 02257CB8 010000ea
.loc_02257CBC:
	mov      r0, r5                   ; 02257CBC 0500a0e1
	bl       Sub_02257B1C             ; 02257CC0 95ffffeb
.loc_02257CC4:
	add      r0, r5, #1               ; 02257CC4 010085e2
	lsl      r0, r0, #0x10            ; 02257CC8 0008a0e1
	lsr      r5, r0, #0x10            ; 02257CCC 2058a0e1
	cmp      r5, #0x10                ; 02257CD0 100055e3
	blo      .loc_02257C18            ; 02257CD4 cfffff3a
	pop      {r3, r4, r5, r6, r7, pc} ; 02257CD8 f880bde8
	.word    0x0226405C          ; 02257CDC


Memcpy_02257CE0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02257CE0, 0x68 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02257CE0 70402de9
	ldr      r4, [pc, #0x58]          ; 02257CE4 58409fe5
	ldr      r0, [r4]                 ; 02257CE8 000094e5
	ldrh     r0, [r0, #2]             ; 02257CEC b200d0e1
	cmp      r0, #0                   ; 02257CF0 000050e3
	moveq    r0, #0                   ; 02257CF4 0000a003
	popeq    {r4, r5, r6, pc}         ; 02257CF8 7080bd08
	mov      r6, #1                   ; 02257CFC 0160a0e3
	mov      r5, r6                   ; 02257D00 0650a0e1
.loc_02257D04:
	ldr      r0, [r4]                 ; 02257D04 000094e5
	ldrh     r0, [r0, #2]             ; 02257D08 b200d0e1
	tst      r0, r5, lsl r6           ; 02257D0C 150610e1
	beq      .loc_02257D28            ; 02257D10 0400000a
	mov      r0, r6                   ; 02257D14 0600a0e1
	bl       Sub_02014160             ; 02257D18 10f1f6eb
	cmp      r0, #0                   ; 02257D1C 000050e3
	moveq    r0, #0                   ; 02257D20 0000a003
	popeq    {r4, r5, r6, pc}         ; 02257D24 7080bd08
.loc_02257D28:
	add      r0, r6, #1               ; 02257D28 010086e2
	lsl      r0, r0, #0x10            ; 02257D2C 0008a0e1
	lsr      r6, r0, #0x10            ; 02257D30 2068a0e1
	cmp      r6, #0x10                ; 02257D34 100056e3
	blo      .loc_02257D04            ; 02257D38 f1ffff3a
	mov      r0, #1                   ; 02257D3C 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02257D40 7080bde8
	.word    0x0226405C          ; 02257D44


Sub_02257D48::
; Contains a loop
; arm at 0x02257D48, 0xF8 bytes
; calls: Sub_022581A0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02257D48 f8432de9
	mov      r7, #1                   ; 02257D4C 0170a0e3
	ldr      r4, [pc, #0xe4]          ; 02257D50 e4409fe5
	mov      r8, #0                   ; 02257D54 0080a0e3
	mov      r5, #3                   ; 02257D58 0350a0e3
	mov      r6, r7                   ; 02257D5C 0760a0e1
.loc_02257D60:
	ldr      r0, [r4]                 ; 02257D60 000094e5
	lsl      sb, r6, r7               ; 02257D64 1697a0e1
	ldrh     r0, [r0, #0xa]           ; 02257D68 ba00d0e1
	tst      r0, r6, lsl r7           ; 02257D6C 160710e1
	beq      .loc_02257E08            ; 02257D70 2400000a
	mov      r0, r7                   ; 02257D74 0700a0e1
	mov      r1, r5                   ; 02257D78 0510a0e1
	bl       Sub_020141B0             ; 02257D7C 0bf1f6eb
	cmp      r0, #0                   ; 02257D80 000050e3
	lslne    r0, sb, #0x10            ; 02257D84 0908a011
	orrne    r8, r8, r0, lsr #16      ; 02257D88 20888811
	bne      .loc_02257E08            ; 02257D8C 1d00001a
	mvn      r0, sb                   ; 02257D90 0900e0e1
	lsl      sb, r0, #0x10            ; 02257D94 0098a0e1
	bl       OsDisableIrq             ; 02257D98 55bdf6eb
	ldr      r2, [r4]                 ; 02257D9C 002094e5
	ldrh     r1, [r2, #2]             ; 02257DA0 b210d2e1
	and      r1, r1, sb, lsr #16      ; 02257DA4 291801e0
	strh     r1, [r2, #2]             ; 02257DA8 b210c2e1
	ldr      r2, [r4]                 ; 02257DAC 002094e5
	ldrh     r1, [r2, #4]             ; 02257DB0 b410d2e1
	and      r1, r1, sb, lsr #16      ; 02257DB4 291801e0
	strh     r1, [r2, #4]             ; 02257DB8 b410c2e1
	ldr      r2, [r4]                 ; 02257DBC 002094e5
	ldrh     r1, [r2, #6]             ; 02257DC0 b610d2e1
	and      r1, r1, sb, lsr #16      ; 02257DC4 291801e0
	strh     r1, [r2, #6]             ; 02257DC8 b610c2e1
	ldr      r2, [r4]                 ; 02257DCC 002094e5
	ldrh     r1, [r2, #8]             ; 02257DD0 b810d2e1
	and      r1, r1, sb, lsr #16      ; 02257DD4 291801e0
	strh     r1, [r2, #8]             ; 02257DD8 b810c2e1
	ldr      r2, [r4]                 ; 02257DDC 002094e5
	ldrh     r1, [r2, #0xa]           ; 02257DE0 ba10d2e1
	and      r1, r1, sb, lsr #16      ; 02257DE4 291801e0
	strh     r1, [r2, #0xa]           ; 02257DE8 ba10c2e1
	ldr      r2, [r4]                 ; 02257DEC 002094e5
	ldrh     r1, [r2, #0xc]           ; 02257DF0 bc10d2e1
	and      r1, r1, sb, lsr #16      ; 02257DF4 291801e0
	strh     r1, [r2, #0xc]           ; 02257DF8 bc10c2e1
	bl       OsRestoreIrq             ; 02257DFC 41bdf6eb
	mov      r0, r7                   ; 02257E00 0700a0e1
	bl       Sub_020184C8             ; 02257E04 af01f7eb
.loc_02257E08:
	add      r0, r7, #1               ; 02257E08 010087e2
	lsl      r0, r0, #0x10            ; 02257E0C 0008a0e1
	lsr      r7, r0, #0x10            ; 02257E10 2078a0e1
	cmp      r7, #0x10                ; 02257E14 100057e3
	blo      .loc_02257D60            ; 02257E18 d0ffff3a
	cmp      r8, #0                   ; 02257E1C 000058e3
	bne      .loc_02257E30            ; 02257E20 0200001a
	mov      r0, #7                   ; 02257E24 0700a0e3
	bl       Sub_022581A0             ; 02257E28 dc0000eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02257E2C f883bde8
.loc_02257E30:
	mov      r0, #4                   ; 02257E30 0400a0e3
	bl       Sub_022581A0             ; 02257E34 d90000eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02257E38 f883bde8
	.word    0x0226405C          ; 02257E3C


Sub_02257E40::
; General logic (not yet identified)
; arm at 0x02257E40, 0x14 bytes
; calls: Sub_022581A0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02257E40 08402de9
	mov      r0, #6                   ; 02257E44 0600a0e3
	bl       Sub_022581A0             ; 02257E48 d40000eb
	bl       CacheMpu_0201848C        ; 02257E4C 8e01f7eb
	pop      {r3, pc}                 ; 02257E50 0880bde8


Sub_02257E54::
; Leaf function (calls nothing)
; arm at 0x02257E54, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02257E54 08402de9
	ldr      r0, [pc, #0x20]          ; 02257E58 20009fe5
	ldr      r2, [r0]                 ; 02257E5C 002090e5
	ldrh     r0, [r2]                 ; 02257E60 b000d2e1
	cmp      r0, #4                   ; 02257E64 040050e3
	ldrheq   r1, [r2, #2]             ; 02257E68 b210d201
	ldrheq   r0, [r2, #0xc]           ; 02257E6C bc00d201
	cmpeq    r1, r0                   ; 02257E70 00005101
	popne    {r3, pc}                 ; 02257E74 0880bd18
	bl       CacheMpu_0201848C        ; 02257E78 8301f7eb
	pop      {r3, pc}                 ; 02257E7C 0880bde8
	.word    0x0226405C          ; 02257E80


Sub_02257E84::
; Uses multiply instructions
; arm at 0x02257E84, 0x31C bytes
; calls: Sub_022581B4, Sub_02258220, Sub_02257E54, Sub_02257A40, Sub_022579A0, Sub_02257B1C, Sub_022581A0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02257E84 f0412de9
	ldr      r4, [pc, #0x30c]         ; 02257E88 0c439fe5
	mov      r8, r0                   ; 02257E8C 0080a0e1
	mov      r7, r2                   ; 02257E90 0270a0e1
	cmp      r1, #0xe                 ; 02257E94 0e0051e3
	mov      r5, #1                   ; 02257E98 0150a0e3
	addls    pc, pc, r1, lsl #2       ; 02257E9C 01f18f90
	b        .loc_02258194            ; 02257EA0 bb0000ea
.loc_02257EA4:
	b        .loc_02258194            ; 02257EA4 ba0000ea
.loc_02257EA8:
	pop      {r4, r5, r6, r7, r8, pc} ; 02257EA8 f081bde8
.loc_02257EAC:
	b        .loc_02257EE0            ; 02257EAC 0b0000ea
.loc_02257EB0:
	b        .loc_02257F64            ; 02257EB0 2b0000ea
.loc_02257EB4:
	pop      {r4, r5, r6, r7, r8, pc} ; 02257EB4 f081bde8
.loc_02257EB8:
	pop      {r4, r5, r6, r7, r8, pc} ; 02257EB8 f081bde8
.loc_02257EBC:
	pop      {r4, r5, r6, r7, r8, pc} ; 02257EBC f081bde8
.loc_02257EC0:
	b        .loc_02258098            ; 02257EC0 740000ea
.loc_02257EC4:
	pop      {r4, r5, r6, r7, r8, pc} ; 02257EC4 f081bde8
.loc_02257EC8:
	b        .loc_022580CC            ; 02257EC8 7f0000ea
.loc_02257ECC:
	b        .loc_02257FE8            ; 02257ECC 450000ea
.loc_02257ED0:
	pop      {r4, r5, r6, r7, r8, pc} ; 02257ED0 f081bde8
.loc_02257ED4:
	b        .loc_02258104            ; 02257ED4 8a0000ea
.loc_02257ED8:
	b        .loc_02258154            ; 02257ED8 9d0000ea
.loc_02257EDC:
	b        .loc_02258050            ; 02257EDC 5b0000ea
.loc_02257EE0:
	bl       Sub_022581B4             ; 02257EE0 b30000eb
	cmp      r0, #2                   ; 02257EE4 020050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 02257EE8 f081bd18
	ldr      r6, [r4]                 ; 02257EEC 006094e5
	bl       OsDisableIrq             ; 02257EF0 ffbcf6eb
	lsl      r1, r5, r8               ; 02257EF4 1518a0e1
	ldrh     r2, [r6, #2]             ; 02257EF8 b220d6e1
	lsl      r1, r1, #0x10            ; 02257EFC 0118a0e1
	orr      r1, r2, r1, lsr #16      ; 02257F00 211882e1
	strh     r1, [r6, #2]             ; 02257F04 b210c6e1
	bl       OsRestoreIrq             ; 02257F08 febcf6eb
	sub      r2, r8, #1               ; 02257F0C 012048e2
	mov      r0, #0x1e                ; 02257F10 1e00a0e3
	mul      r0, r2, r0               ; 02257F14 920000e0
	ldr      r1, [r4]                 ; 02257F18 001094e5
	add      r2, r1, #0x24            ; 02257F1C 242081e2
	ldrb     r1, [r7, #0xa]           ; 02257F20 0a10d7e5
	add      r3, r2, r0               ; 02257F24 003082e0
	strb     r1, [r2, r0]             ; 02257F28 0010c2e7
	ldrb     r1, [r7, #0xb]           ; 02257F2C 0b10d7e5
	strb     r1, [r3, #1]             ; 02257F30 0110c3e5
	ldrb     r1, [r7, #0xc]           ; 02257F34 0c10d7e5
	strb     r1, [r3, #2]             ; 02257F38 0210c3e5
	ldrb     r1, [r7, #0xd]           ; 02257F3C 0d10d7e5
	strb     r1, [r3, #3]             ; 02257F40 0310c3e5
	ldrb     r1, [r7, #0xe]           ; 02257F44 0e10d7e5
	strb     r1, [r3, #4]             ; 02257F48 0410c3e5
	ldrb     r1, [r7, #0xf]           ; 02257F4C 0f10d7e5
	strb     r1, [r3, #5]             ; 02257F50 0510c3e5
	ldr      r1, [r4]                 ; 02257F54 001094e5
	add      r0, r1, r0               ; 02257F58 000081e0
	strh     r8, [r0, #0x2a]          ; 02257F5C ba82c0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02257F60 f081bde8
.loc_02257F64:
	bl       Sub_02258220             ; 02257F64 ad0000eb
	cmp      r0, #6                   ; 02257F68 060050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02257F6C f081bd08
	mvn      r0, r5, lsl r8           ; 02257F70 1508e0e1
	lsl      r5, r0, #0x10            ; 02257F74 0058a0e1
	bl       OsDisableIrq             ; 02257F78 ddbcf6eb
	ldr      r2, [r4]                 ; 02257F7C 002094e5
	ldrh     r1, [r2, #2]             ; 02257F80 b210d2e1
	and      r1, r1, r5, lsr #16      ; 02257F84 251801e0
	strh     r1, [r2, #2]             ; 02257F88 b210c2e1
	ldr      r2, [r4]                 ; 02257F8C 002094e5
	ldrh     r1, [r2, #4]             ; 02257F90 b410d2e1
	and      r1, r1, r5, lsr #16      ; 02257F94 251801e0
	strh     r1, [r2, #4]             ; 02257F98 b410c2e1
	ldr      r2, [r4]                 ; 02257F9C 002094e5
	ldrh     r1, [r2, #6]             ; 02257FA0 b610d2e1
	and      r1, r1, r5, lsr #16      ; 02257FA4 251801e0
	strh     r1, [r2, #6]             ; 02257FA8 b610c2e1
	ldr      r2, [r4]                 ; 02257FAC 002094e5
	ldrh     r1, [r2, #8]             ; 02257FB0 b810d2e1
	and      r1, r1, r5, lsr #16      ; 02257FB4 251801e0
	strh     r1, [r2, #8]             ; 02257FB8 b810c2e1
	ldr      r2, [r4]                 ; 02257FBC 002094e5
	ldrh     r1, [r2, #0xa]           ; 02257FC0 ba10d2e1
	and      r1, r1, r5, lsr #16      ; 02257FC4 251801e0
	strh     r1, [r2, #0xa]           ; 02257FC8 ba10c2e1
	ldr      r2, [r4]                 ; 02257FCC 002094e5
	ldrh     r1, [r2, #0xc]           ; 02257FD0 bc10d2e1
	and      r1, r1, r5, lsr #16      ; 02257FD4 251801e0
	strh     r1, [r2, #0xc]           ; 02257FD8 bc10c2e1
	bl       OsRestoreIrq             ; 02257FDC c9bcf6eb
	bl       Sub_02257E54             ; 02257FE0 9bffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02257FE4 f081bde8
.loc_02257FE8:
	bl       Sub_022581B4             ; 02257FE8 710000eb
	cmp      r0, #2                   ; 02257FEC 020050e3
	beq      .loc_02258000            ; 02257FF0 0200000a
	mov      r0, r8                   ; 02257FF4 0800a0e1
	bl       Sub_02257A40             ; 02257FF8 90feffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02257FFC f081bde8
.loc_02258000:
	ldr      r3, [r4]                 ; 02258000 003094e5
	lsl      r0, r5, r8               ; 02258004 1508a0e1
	ldrh     r2, [r3, #4]             ; 02258008 b420d3e1
	lsl      r1, r0, #0x10            ; 0225800C 0018a0e1
	mov      r0, r8                   ; 02258010 0800a0e1
	orr      r1, r2, r1, lsr #16      ; 02258014 211882e1
	strh     r1, [r3, #4]             ; 02258018 b410c3e1
	bl       Sub_022579A0             ; 0225801C 5ffeffeb
	mov      r0, r8                   ; 02258020 0800a0e1
	bl       Sub_020140E4             ; 02258024 2ef0f6eb
	cmp      r0, #0                   ; 02258028 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 0225802C f081bd08
	ldr      r1, [r4]                 ; 02258030 001094e5
	sub      r2, r8, #1               ; 02258034 012048e2
	add      r3, r1, #0xe             ; 02258038 0e3081e2
	mov      r1, #0x1e                ; 0225803C 1e10a0e3
	mla      r1, r2, r1, r3           ; 02258040 923121e0
	mov      r2, #0x16                ; 02258044 1620a0e3
	bl       MiCpuCopy8               ; 02258048 2cc0f6eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0225804C f081bde8
.loc_02258050:
	ldr      r2, [r4]                 ; 02258050 002094e5
	mvn      r0, r5, lsl r8           ; 02258054 1508e0e1
	ldrh     r1, [r2, #4]             ; 02258058 b410d2e1
	lsl      r0, r0, #0x10            ; 0225805C 0008a0e1
	lsl      r3, r5, r8               ; 02258060 1538a0e1
	and      r0, r1, r0, lsr #16      ; 02258064 200801e0
	strh     r0, [r2, #4]             ; 02258068 b400c2e1
	ldr      r2, [r4]                 ; 0225806C 002094e5
	lsl      r0, r3, #0x10            ; 02258070 0308a0e1
	ldrh     r1, [r2, #6]             ; 02258074 b610d2e1
	orr      r0, r1, r0, lsr #16      ; 02258078 200881e1
	strh     r0, [r2, #6]             ; 0225807C b600c2e1
	bl       Sub_022581B4             ; 02258080 4b0000eb
	cmp      r0, #3                   ; 02258084 030050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 02258088 f081bd18
	mov      r0, r8                   ; 0225808C 0800a0e1
	bl       Sub_02257B1C             ; 02258090 a1feffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02258094 f081bde8
.loc_02258098:
	ldr      r2, [r4]                 ; 02258098 002094e5
	mvn      r0, r5, lsl r8           ; 0225809C 1508e0e1
	ldrh     r1, [r2, #8]             ; 022580A0 b810d2e1
	lsl      r0, r0, #0x10            ; 022580A4 0008a0e1
	lsl      r3, r5, r8               ; 022580A8 1538a0e1
	and      r0, r1, r0, lsr #16      ; 022580AC 200801e0
	strh     r0, [r2, #8]             ; 022580B0 b800c2e1
	ldr      r2, [r4]                 ; 022580B4 002094e5
	lsl      r0, r3, #0x10            ; 022580B8 0308a0e1
	ldrh     r1, [r2, #0xa]           ; 022580BC ba10d2e1
	orr      r0, r1, r0, lsr #16      ; 022580C0 200881e1
	strh     r0, [r2, #0xa]           ; 022580C4 ba00c2e1
	pop      {r4, r5, r6, r7, r8, pc} ; 022580C8 f081bde8
.loc_022580CC:
	ldr      r2, [r4]                 ; 022580CC 002094e5
	mvn      r0, r5, lsl r8           ; 022580D0 1508e0e1
	ldrh     r1, [r2, #0xa]           ; 022580D4 ba10d2e1
	lsl      r0, r0, #0x10            ; 022580D8 0008a0e1
	lsl      r3, r5, r8               ; 022580DC 1538a0e1
	and      r0, r1, r0, lsr #16      ; 022580E0 200801e0
	strh     r0, [r2, #0xa]           ; 022580E4 ba00c2e1
	ldr      r2, [r4]                 ; 022580E8 002094e5
	lsl      r0, r3, #0x10            ; 022580EC 0308a0e1
	ldrh     r1, [r2, #0xc]           ; 022580F0 bc10d2e1
	orr      r0, r1, r0, lsr #16      ; 022580F4 200881e1
	strh     r0, [r2, #0xc]           ; 022580F8 bc00c2e1
	bl       Sub_02257E54             ; 022580FC 54ffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02258100 f081bde8
.loc_02258104:
	bl       Sub_022581B4             ; 02258104 2a0000eb
	cmp      r0, #4                   ; 02258108 040050e3
	bne      .loc_02258118            ; 0225810C 0100001a
	mov      r0, #5                   ; 02258110 0500a0e3
	b        .loc_0225811C            ; 02258114 000000ea
.loc_02258118:
	mov      r0, #0                   ; 02258118 0000a0e3
.loc_0225811C:
	bl       Sub_022581A0             ; 0225811C 1f0000eb
	ldr      r0, [r4]                 ; 02258120 000094e5
	add      r0, r0, #0x1b000         ; 02258124 1b0a80e2
	ldr      r1, [r0, #0x144]         ; 02258128 441190e5
	cmp      r1, #0                   ; 0225812C 000051e3
	movne    r1, #0                   ; 02258130 0010a013
	strne    r1, [r0, #0x144]         ; 02258134 44118015
	ldr      r0, [r4]                 ; 02258138 000094e5
	add      r0, r0, #0x1b000         ; 0225813C 1b0a80e2
	ldr      r1, [r0, #0x140]         ; 02258140 401190e5
	cmp      r1, #0                   ; 02258144 000051e3
	movne    r1, #0                   ; 02258148 0010a013
	strne    r1, [r0, #0x140]         ; 0225814C 40118015
	pop      {r4, r5, r6, r7, r8, pc} ; 02258150 f081bde8
.loc_02258154:
	ldrh     r0, [r7]                 ; 02258154 b000d7e1
	cmp      r0, #8                   ; 02258158 080050e3
	bgt      .loc_02258180            ; 0225815C 070000ca
	popge    {r4, r5, r6, r7, r8, pc} ; 02258160 f081bda8
	cmp      r0, #2                   ; 02258164 020050e3
	popgt    {r4, r5, r6, r7, r8, pc} ; 02258168 f081bdc8
	cmp      r0, #1                   ; 0225816C 010050e3
	poplt    {r4, r5, r6, r7, r8, pc} ; 02258170 f081bdb8
	cmpne    r0, #2                   ; 02258174 02005013
	beq      .loc_02258188            ; 02258178 0200000a
	pop      {r4, r5, r6, r7, r8, pc} ; 0225817C f081bde8
.loc_02258180:
	cmp      r0, #9                   ; 02258180 090050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 02258184 f081bd18
.loc_02258188:
	mov      r0, #7                   ; 02258188 0700a0e3
	bl       Sub_022581A0             ; 0225818C 030000eb
	pop      {r4, r5, r6, r7, r8, pc} ; 02258190 f081bde8
.loc_02258194:
	bl       CacheMpu_020076A4        ; 02258194 42bdf6eb
	pop      {r4, r5, r6, r7, r8, pc} ; 02258198 f081bde8
	.word    0x0226405C          ; 0225819C


Sub_022581A0::
; Leaf function (calls nothing)
; arm at 0x022581A0, 0x14 bytes
; called from 6 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 022581A0 08109fe5
	ldr      r1, [r1]                 ; 022581A4 001091e5
	strh     r0, [r1]                 ; 022581A8 b000c1e1
	bx       lr                       ; 022581AC 1eff2fe1
	.word    0x0226405C          ; 022581B0


Sub_022581B4::
; Leaf function (calls nothing)
; arm at 0x022581B4, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 022581B4 08009fe5
	ldr      r0, [r0]                 ; 022581B8 000090e5
	ldrh     r0, [r0]                 ; 022581BC b000d0e1
	bx       lr                       ; 022581C0 1eff2fe1
	.word    0x0226405C          ; 022581C4


Sub_022581C8::
; Leaf function (calls nothing)
; arm at 0x022581C8, 0x58 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x44]          ; 022581C8 44209fe5
	; ptr 0x022613E4
	ldr      r1, [pc, #0x44]          ; 022581CC 44109fe5
	ldr      ip, [r2]                 ; 022581D0 00c092e5
	; ptr 0x022613E4
	ldr      r2, [pc, #0x40]          ; 022581D4 40209fe5
	add      r3, ip, #2               ; 022581D8 02308ce2
	str      r3, [r1]                 ; 022581DC 003081e5
	add      r3, ip, #4               ; 022581E0 04308ce2
	str      r3, [r1, #4]             ; 022581E4 043081e5
	add      r3, ip, #6               ; 022581E8 06308ce2
	str      r3, [r1, #8]             ; 022581EC 083081e5
	add      r3, ip, #8               ; 022581F0 08308ce2
	str      r3, [r1, #0xc]           ; 022581F4 0c3081e5
	add      r3, ip, #0xa             ; 022581F8 0a308ce2
	str      r3, [r1, #0x10]          ; 022581FC 103081e5
	add      r3, ip, #0xc             ; 02258200 0c308ce2
	str      r3, [r1, #0x14]          ; 02258204 143081e5
	ldr      r0, [r2, r0, lsl #2]     ; 02258208 000192e7
	ldrh     r0, [r0]                 ; 0225820C b000d0e1
	bx       lr                       ; 02258210 1eff2fe1
	.word    0x0226405C          ; 02258214
	.word    0x022613E4          ; 02258218
	.word    0x022613E4          ; 0225821C


Sub_02258220::
; Leaf function (calls nothing)
; arm at 0x02258220, 0xC8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02258220 70402de9
	sub      sp, sp, #0x10            ; 02258224 10d04de2
	mov      r5, r0                   ; 02258228 0050a0e1
	bl       OsDisableIrq             ; 0225822C 30bcf6eb
	ldr      r1, [pc, #0xac]          ; 02258230 ac109fe5
	mov      r4, #1                   ; 02258234 0140a0e3
	ldr      r2, [r1]                 ; 02258238 002091e5
	lsl      r3, r4, r5               ; 0225823C 1435a0e1
	ldrh     r1, [r2, #2]             ; 02258240 b210d2e1
	lsl      r5, r3, #0x10            ; 02258244 0358a0e1
	mov      r6, r0                   ; 02258248 0060a0e1
	tst      r1, r5, lsr #16          ; 0225824C 250811e1
	bne      .loc_02258264            ; 02258250 0300001a
	bl       OsRestoreIrq             ; 02258254 2bbcf6eb
	add      sp, sp, #0x10            ; 02258258 10d08de2
	mov      r0, #0                   ; 0225825C 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02258260 7080bde8
.loc_02258264:
	mov      r0, r2                   ; 02258264 0200a0e1
	add      r1, sp, #0               ; 02258268 00108de2
	mov      r2, #0xe                 ; 0225826C 0e20a0e3
	bl       MiCpuCopy8               ; 02258270 a2bff6eb
	mov      r0, r6                   ; 02258274 0600a0e1
	bl       OsRestoreIrq             ; 02258278 22bcf6eb
	ldrh     r0, [sp, #4]             ; 0225827C b400dde1
	tst      r0, r5, lsr #16          ; 02258280 250810e1
	addne    sp, sp, #0x10            ; 02258284 10d08d12
	movne    r0, #2                   ; 02258288 0200a013
	popne    {r4, r5, r6, pc}         ; 0225828C 7080bd18
	ldrh     r0, [sp, #6]             ; 02258290 b600dde1
	tst      r0, r5, lsr #16          ; 02258294 250810e1
	addne    sp, sp, #0x10            ; 02258298 10d08d12
	movne    r0, #3                   ; 0225829C 0300a013
	popne    {r4, r5, r6, pc}         ; 022582A0 7080bd18
	ldrh     r0, [sp, #8]             ; 022582A4 b800dde1
	tst      r0, r5, lsr #16          ; 022582A8 250810e1
	addne    sp, sp, #0x10            ; 022582AC 10d08d12
	movne    r0, #4                   ; 022582B0 0400a013
	popne    {r4, r5, r6, pc}         ; 022582B4 7080bd18
	ldrh     r0, [sp, #0xa]           ; 022582B8 ba00dde1
	tst      r0, r5, lsr #16          ; 022582BC 250810e1
	addne    sp, sp, #0x10            ; 022582C0 10d08d12
	movne    r0, #5                   ; 022582C4 0500a013
	popne    {r4, r5, r6, pc}         ; 022582C8 7080bd18
	ldrh     r0, [sp, #0xc]           ; 022582CC bc00dde1
	tst      r0, r5, lsr #16          ; 022582D0 250810e1
	movne    r4, #6                   ; 022582D4 0640a013
	mov      r0, r4                   ; 022582D8 0400a0e1
	add      sp, sp, #0x10            ; 022582DC 10d08de2
	pop      {r4, r5, r6, pc}         ; 022582E0 7080bde8
	.word    0x0226405C          ; 022582E4


Sub_022582E8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022582E8, 0x30 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x24]          ; 022582E8 24109fe5
	mov      r2, #1                   ; 022582EC 0120a0e3
	ldr      r3, [r1]                 ; 022582F0 003091e5
	ldrh     r1, [r3, #2]             ; 022582F4 b210d3e1
	tst      r1, r2, lsl r0           ; 022582F8 120011e1
	subne    r1, r0, #1               ; 022582FC 01104012
	addne    r2, r3, #0xe             ; 02258300 0e208312
	movne    r0, #0x1e                ; 02258304 1e00a013
	mlane    r0, r1, r0, r2           ; 02258308 91202010
	moveq    r0, #0                   ; 0225830C 0000a003
	bx       lr                       ; 02258310 1eff2fe1
	.word    0x0226405C          ; 02258314


Sub_02258318::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02258318, 0xA8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02258318 f0412de9
	ldr      r1, [pc, #0x98]          ; 0225831C 98109fe5
	mov      lr, #1                   ; 02258320 01e0a0e3
	ldr      r5, [r1]                 ; 02258324 005091e5
	mov      ip, lr                   ; 02258328 0ec0a0e1
	ldrh     r4, [r5, #2]             ; 0225832C b240d5e1
	add      r1, r5, #0x24            ; 02258330 241085e2
	mov      r6, #0x1e                ; 02258334 1e60a0e3
.loc_02258338:
	tst      r4, ip, lsl lr           ; 02258338 1c0e14e1
	beq      .loc_022583A0            ; 0225833C 1700000a
	sub      r2, lr, #1               ; 02258340 01204ee2
	mul      r3, r2, r6               ; 02258344 920603e0
	ldrb     r8, [r0]                 ; 02258348 0080d0e5
	ldrb     r7, [r1, r3]             ; 0225834C 0370d1e7
	add      r2, r1, r3               ; 02258350 032081e0
	cmp      r8, r7                   ; 02258354 070058e1
	ldrbeq   r8, [r0, #1]             ; 02258358 0180d005
	ldrbeq   r7, [r2, #1]             ; 0225835C 0170d205
	cmpeq    r8, r7                   ; 02258360 07005801
	ldrbeq   r8, [r0, #2]             ; 02258364 0280d005
	ldrbeq   r7, [r2, #2]             ; 02258368 0270d205
	cmpeq    r8, r7                   ; 0225836C 07005801
	ldrbeq   r8, [r0, #3]             ; 02258370 0380d005
	ldrbeq   r7, [r2, #3]             ; 02258374 0370d205
	cmpeq    r8, r7                   ; 02258378 07005801
	ldrbeq   r8, [r0, #4]             ; 0225837C 0480d005
	ldrbeq   r7, [r2, #4]             ; 02258380 0470d205
	cmpeq    r8, r7                   ; 02258384 07005801
	ldrbeq   r7, [r0, #5]             ; 02258388 0570d005
	ldrbeq   r2, [r2, #5]             ; 0225838C 0520d205
	cmpeq    r7, r2                   ; 02258390 02005701
	addeq    r0, r5, r3               ; 02258394 03008500
	ldrheq   r0, [r0, #0x2a]          ; 02258398 ba02d001
	popeq    {r4, r5, r6, r7, r8, pc} ; 0225839C f081bd08
.loc_022583A0:
	add      r2, lr, #1               ; 022583A0 01208ee2
	lsl      r2, r2, #0x10            ; 022583A4 0228a0e1
	lsr      lr, r2, #0x10            ; 022583A8 22e8a0e1
	cmp      lr, #2                   ; 022583AC 02005ee3
	blo      .loc_02258338            ; 022583B0 e0ffff3a
	mov      r0, #0                   ; 022583B4 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 022583B8 f081bde8
	.word    0x0226405C          ; 022583BC


Sub_022583C0::
; Leaf function (calls nothing)
; arm at 0x022583C0, 0x3C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x30]          ; 022583C0 30109fe5
	mov      r2, #0                   ; 022583C4 0020a0e3
	str      r0, [r1, #4]             ; 022583C8 040081e5
	str      r2, [r0, #0x40]          ; 022583CC 402080e5
	ldr      r0, [r1, #4]             ; 022583D0 040091e5
	add      r0, r0, #0x1000          ; 022583D4 010a80e2
	str      r2, [r0, #0x3a8]         ; 022583D8 a82380e5
	ldr      r0, [r1, #4]             ; 022583DC 040091e5
	add      r0, r0, #0x1000          ; 022583E0 010a80e2
	str      r2, [r0, #0x3ac]         ; 022583E4 ac2380e5
	ldr      r0, [r1, #4]             ; 022583E8 040091e5
	add      r0, r0, #0x1000          ; 022583EC 010a80e2
	str      r2, [r0, #0x3b0]         ; 022583F0 b02380e5
	bx       lr                       ; 022583F4 1eff2fe1
	.word    0x02264060          ; 022583F8

