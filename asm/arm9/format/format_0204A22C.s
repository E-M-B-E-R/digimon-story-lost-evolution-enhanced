; format/format_0204A22C.s  0x0204A22C-0x0204AFD4  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Thunk_0204A22C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204A22C, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0204A22C 00c09fe5
	bx       ip                       ; 0204A230 1cff2fe1
	; func pointer -> Format_02049E0C
	.word    0x02049E0C          ; 0204A234


Sub_0204A238::
; General logic (not yet identified)
; arm at 0x0204A238, 0x220 bytes
; calls: Thunk_0201C338
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0204A238 f0412de9
	mov      r8, r0                   ; 0204A23C 0080a0e1
	ldr      r2, [r8, #0x9c]          ; 0204A240 9c2098e5
	mov      r0, #4                   ; 0204A244 0400a0e3
	str      r0, [r8, #0x88]          ; 0204A248 880088e5
	cmp      r2, #0                   ; 0204A24C 000052e3
	ldrne    r0, [r8, #0xac]          ; 0204A250 ac009815
	mov      r1, #6                   ; 0204A254 0610a0e3
	cmpne    r0, #0                   ; 0204A258 00005013
	ldrne    r0, [r8, #0xbc]          ; 0204A25C bc009815
	mov      r5, #1                   ; 0204A260 0150a0e3
	cmpne    r0, #0                   ; 0204A264 00005013
	mov      r4, #0                   ; 0204A268 0040a0e3
	str      r1, [r8, #0x8c]          ; 0204A26C 8c1088e5
	str      r5, [r8, #0xd4]          ; 0204A270 d45088e5
	moveq    r0, #0                   ; 0204A274 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0204A278 f081bd08
	ldr      r6, [r8, #0x84]          ; 0204A27C 846098e5
	cmp      r6, #0                   ; 0204A280 000056e3
	ldreq    r0, [r8, #0x80]          ; 0204A284 80009805
	cmpeq    r0, #0                   ; 0204A288 00005003
	ldreq    r0, [r8, #0x94]          ; 0204A28C 94009805
	cmpeq    r2, r0                   ; 0204A290 00005201
	streq    r4, [r8, #0x8c]          ; 0204A294 8c408805
	beq      .loc_0204A3C0            ; 0204A298 4800000a
	ldr      r0, [r8, #0x94]          ; 0204A29C 940098e5
	cmp      r2, r0                   ; 0204A2A0 000052e1
	streq    r5, [r8, #0x8c]          ; 0204A2A4 8c508805
	beq      .loc_0204A3C0            ; 0204A2A8 4400000a
	ldr      r7, [r8, #0x80]          ; 0204A2AC 807098e5
	cmp      r7, #0                   ; 0204A2B0 000057e3
	cmpeq    r6, #0                   ; 0204A2B4 00005603
	bne      .loc_0204A2E0            ; 0204A2B8 0800001a
	ldrh     r1, [r8, #0xc0]          ; 0204A2BC b01cd8e1
	ldrh     r0, [r8, #0xb0]          ; 0204A2C0 b00bd8e1
	sub      r0, r1, r0               ; 0204A2C4 000041e0
	bl       Thunk_0201C338           ; 0204A2C8 1a48ffeb
	cmp      r0, #1                   ; 0204A2CC 010050e3
	movge    r0, #5                   ; 0204A2D0 0500a0a3
	strge    r0, [r8, #0x8c]          ; 0204A2D4 8c0088a5
	strge    r4, [r8, #0x88]          ; 0204A2D8 884088a5
	bge      .loc_0204A3C0            ; 0204A2DC 370000aa
.loc_0204A2E0:
	cmp      r7, #0                   ; 0204A2E0 000057e3
	beq      .loc_0204A318            ; 0204A2E4 0b00000a
	cmp      r6, #0                   ; 0204A2E8 000056e3
	bne      .loc_0204A318            ; 0204A2EC 0900001a
	ldrh     r1, [r8, #0xc0]          ; 0204A2F0 b01cd8e1
	ldrh     r0, [r8, #0xb0]          ; 0204A2F4 b00bd8e1
	sub      r0, r1, r0               ; 0204A2F8 000041e0
	bl       Thunk_0201C338           ; 0204A2FC 0d48ffeb
	cmp      r0, #1                   ; 0204A300 010050e3
	movge    r1, #5                   ; 0204A304 0510a0a3
	movge    r0, #2                   ; 0204A308 0200a0a3
	strge    r1, [r8, #0x8c]          ; 0204A30C 8c1088a5
	strge    r0, [r8, #0x88]          ; 0204A310 880088a5
	bge      .loc_0204A3C0            ; 0204A314 290000aa
.loc_0204A318:
	cmp      r7, #0                   ; 0204A318 000057e3
	bne      .loc_0204A350            ; 0204A31C 0b00001a
	cmp      r6, #0                   ; 0204A320 000056e3
	beq      .loc_0204A350            ; 0204A324 0900000a
	ldrh     r1, [r8, #0xc0]          ; 0204A328 b01cd8e1
	ldrh     r0, [r8, #0xb0]          ; 0204A32C b00bd8e1
	sub      r0, r1, r0               ; 0204A330 000041e0
	bl       Thunk_0201C338           ; 0204A334 ff47ffeb
	cmp      r0, #1                   ; 0204A338 010050e3
	movge    r1, #5                   ; 0204A33C 0510a0a3
	movge    r0, #3                   ; 0204A340 0300a0a3
	strge    r1, [r8, #0x8c]          ; 0204A344 8c1088a5
	strge    r0, [r8, #0x88]          ; 0204A348 880088a5
	bge      .loc_0204A3C0            ; 0204A34C 1b0000aa
.loc_0204A350:
	cmp      r7, #0                   ; 0204A350 000057e3
	cmpne    r6, #0                   ; 0204A354 00005613
	beq      .loc_0204A380            ; 0204A358 0800000a
	ldrh     r1, [r8, #0xc0]          ; 0204A35C b01cd8e1
	ldrh     r0, [r8, #0xb0]          ; 0204A360 b00bd8e1
	sub      r0, r1, r0               ; 0204A364 000041e0
	bl       Thunk_0201C338           ; 0204A368 f247ffeb
	cmp      r0, #1                   ; 0204A36C 010050e3
	movge    r0, #5                   ; 0204A370 0500a0a3
	strge    r0, [r8, #0x8c]          ; 0204A374 8c0088a5
	strge    r5, [r8, #0x88]          ; 0204A378 885088a5
	bge      .loc_0204A3C0            ; 0204A37C 0f0000aa
.loc_0204A380:
	cmp      r6, #0                   ; 0204A380 000056e3
	movne    r0, #4                   ; 0204A384 0400a013
	strne    r0, [r8, #0x8c]          ; 0204A388 8c008815
	bne      .loc_0204A3C0            ; 0204A38C 0b00001a
	cmp      r7, #0                   ; 0204A390 000057e3
	beq      .loc_0204A3A8            ; 0204A394 0300000a
	cmp      r6, #0                   ; 0204A398 000056e3
	moveq    r0, #3                   ; 0204A39C 0300a003
	streq    r0, [r8, #0x8c]          ; 0204A3A0 8c008805
	beq      .loc_0204A3C0            ; 0204A3A4 0500000a
.loc_0204A3A8:
	cmp      r7, #0                   ; 0204A3A8 000057e3
	cmpeq    r6, #0                   ; 0204A3AC 00005603
	moveq    r0, #2                   ; 0204A3B0 0200a003
	streq    r0, [r8, #0x8c]          ; 0204A3B4 8c008805
	movne    r0, #6                   ; 0204A3B8 0600a013
	strne    r0, [r8, #0x8c]          ; 0204A3BC 8c008815
.loc_0204A3C0:
	ldrh     r3, [r8, #0x98]          ; 0204A3C0 b839d8e1
	ldrh     r2, [r8, #0xa0]          ; 0204A3C4 b02ad8e1
	cmp      r2, r3                   ; 0204A3C8 030052e1
	ldrheq   r1, [r8, #0xb0]          ; 0204A3CC b01bd801
	ldrheq   r0, [r8, #0xa8]          ; 0204A3D0 b80ad801
	cmpeq    r1, r0                   ; 0204A3D4 00005101
	ldrheq   r1, [r8, #0xc0]          ; 0204A3D8 b01cd801
	ldrheq   r0, [r8, #0xb8]          ; 0204A3DC b80bd801
	cmpeq    r1, r0                   ; 0204A3E0 00005101
	streq    r5, [r8, #0x90]          ; 0204A3E4 90508805
	beq      .loc_0204A43C            ; 0204A3E8 1300000a
	ldrh     r1, [r8, #0xb0]          ; 0204A3EC b01bd8e1
	cmp      r2, r1                   ; 0204A3F0 010052e1
	ldrheq   r0, [r8, #0xc0]          ; 0204A3F4 b00cd801
	cmpeq    r1, r0                   ; 0204A3F8 00005101
	moveq    r0, #2                   ; 0204A3FC 0200a003
	streq    r0, [r8, #0x90]          ; 0204A400 90008805
	beq      .loc_0204A43C            ; 0204A404 0c00000a
	cmp      r2, r3                   ; 0204A408 030052e1
	ldrheq   r0, [r8, #0xc0]          ; 0204A40C b00cd801
	subeq    r0, r0, r1               ; 0204A410 01004000
	cmpeq    r0, #1                   ; 0204A414 01005003
	moveq    r0, #4                   ; 0204A418 0400a003
	streq    r0, [r8, #0x90]          ; 0204A41C 90008805
	beq      .loc_0204A43C            ; 0204A420 0500000a
	ldrh     r0, [r8, #0xc0]          ; 0204A424 b00cd8e1
	sub      r0, r0, r1               ; 0204A428 010040e0
	cmp      r0, #1                   ; 0204A42C 010050e3
	moveq    r0, #3                   ; 0204A430 0300a003
	streq    r0, [r8, #0x90]          ; 0204A434 90008805
	strne    r4, [r8, #0x90]          ; 0204A438 90408815
.loc_0204A43C:
	ldrh     r1, [r8, #0xd0]          ; 0204A43C b01dd8e1
	cmp      r1, #0                   ; 0204A440 000051e3
	ldrhne   r0, [r8, #0xa0]          ; 0204A444 b00ad811
	cmpne    r0, r1                   ; 0204A448 01005011
	strne    r4, [r8, #0xd4]          ; 0204A44C d4408815
	mov      r0, #1                   ; 0204A450 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204A454 f081bde8


Sub_0204A458::
; Contains a loop
; arm at 0x0204A458, 0x64 bytes
; calls: ArrayGetCount, ArrayGetElement
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0204A458 70402de9
	ldr      r4, [pc, #0x54]          ; 0204A45C 54409fe5
	mov      r6, r0                   ; 0204A460 0060a0e1
	ldr      r0, [r4]                 ; 0204A464 000094e5
	cmp      r0, #0                   ; 0204A468 000050e3
	moveq    r0, #0                   ; 0204A46C 0000a003
	popeq    {r4, r5, r6, pc}         ; 0204A470 7080bd08
	mov      r5, #0                   ; 0204A474 0050a0e3
	bl       ArrayGetCount            ; 0204A478 dca5ffeb
	cmp      r0, #0                   ; 0204A47C 000050e3
	ble      .loc_0204A4B0            ; 0204A480 0a0000da
.loc_0204A484:
	ldr      r0, [r4]                 ; 0204A484 000094e5
	mov      r1, r5                   ; 0204A488 0510a0e1
	bl       ArrayGetElement          ; 0204A48C d9a5ffeb
	ldr      r1, [r0, #8]             ; 0204A490 081090e5
	cmp      r1, r6                   ; 0204A494 060051e1
	popeq    {r4, r5, r6, pc}         ; 0204A498 7080bd08
	ldr      r0, [r4]                 ; 0204A49C 000094e5
	add      r5, r5, #1               ; 0204A4A0 015085e2
	bl       ArrayGetCount            ; 0204A4A4 d1a5ffeb
	cmp      r5, r0                   ; 0204A4A8 000055e1
	blt      .loc_0204A484            ; 0204A4AC f4ffffba
.loc_0204A4B0:
	mov      r0, #0                   ; 0204A4B0 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0204A4B4 7080bde8
	.word    0x02164AD8          ; 0204A4B8


Sub_0204A4BC::
; General logic (not yet identified)
; arm at 0x0204A4BC, 0x90 bytes
; calls: Sub_02033B54, Sub_02033C24, ArrayGetCount, ArrayGetElement
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0204A4BC 78402de9
	sub      sp, sp, #0x54            ; 0204A4C0 54d04de2
	mov      r0, #0                   ; 0204A4C4 0000a0e3
	add      r5, sp, #0               ; 0204A4C8 00508de2
	mov      r1, r0                   ; 0204A4CC 0010a0e1
	mov      r2, r0                   ; 0204A4D0 0020a0e1
	mov      r3, r0                   ; 0204A4D4 0030a0e1
	stm      r5!, {r0, r1, r2, r3}    ; 0204A4D8 0f00a5e8
	stm      r5!, {r0, r1, r2, r3}    ; 0204A4DC 0f00a5e8
	stm      r5!, {r0, r1, r2, r3}    ; 0204A4E0 0f00a5e8
	stm      r5!, {r0, r1, r2, r3}    ; 0204A4E4 0f00a5e8
	stm      r5!, {r0, r1, r2, r3}    ; 0204A4E8 0f00a5e8
	ldr      r4, [pc, #0x54]          ; 0204A4EC 54409fe5
	str      r0, [r5]                 ; 0204A4F0 000085e5
	ldr      r0, [r4]                 ; 0204A4F4 000094e5
	mov      r6, r0                   ; 0204A4F8 0060a0e1
	mov      r5, r0                   ; 0204A4FC 0050a0e1
	cmp      r0, #0                   ; 0204A500 000050e3
	bne      .loc_0204A520            ; 0204A504 0500001a
	mov      r0, #0x54                ; 0204A508 5400a0e3
	mov      r1, #4                   ; 0204A50C 0410a0e3
	bl       Sub_02033B54             ; 0204A510 8fa5ffeb
	mov      r5, r0                   ; 0204A514 0050a0e1
	mov      r6, r5                   ; 0204A518 0560a0e1
	str      r5, [r4]                 ; 0204A51C 005084e5
.loc_0204A520:
	add      r1, sp, #0               ; 0204A520 00108de2
	bl       Sub_02033C24             ; 0204A524 bea5ffeb
	mov      r0, r6                   ; 0204A528 0600a0e1
	bl       ArrayGetCount            ; 0204A52C afa5ffeb
	mov      r1, r0                   ; 0204A530 0010a0e1
	mov      r0, r5                   ; 0204A534 0500a0e1
	sub      r1, r1, #1               ; 0204A538 011041e2
	bl       ArrayGetElement          ; 0204A53C ada5ffeb
	add      sp, sp, #0x54            ; 0204A540 54d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204A544 7880bde8
	.word    0x02164AD8          ; 0204A548


Sub_0204A54C::
; Contains a loop
; arm at 0x0204A54C, 0x64 bytes
; calls: ArrayGetCount, ArrayGetElement, Sub_02033D14
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0204A54C 70402de9
	ldr      r4, [pc, #0x54]          ; 0204A550 54409fe5
	mov      r6, r0                   ; 0204A554 0060a0e1
	ldr      r0, [r4]                 ; 0204A558 000094e5
	mov      r5, #0                   ; 0204A55C 0050a0e3
	bl       ArrayGetCount            ; 0204A560 a2a5ffeb
	cmp      r0, #0                   ; 0204A564 000050e3
	pople    {r4, r5, r6, pc}         ; 0204A568 7080bdd8
.loc_0204A56C:
	ldr      r0, [r4]                 ; 0204A56C 000094e5
	mov      r1, r5                   ; 0204A570 0510a0e1
	bl       ArrayGetElement          ; 0204A574 9fa5ffeb
	cmp      r6, r0                   ; 0204A578 000056e1
	bne      .loc_0204A594            ; 0204A57C 0400001a
	ldr      r0, [pc, #0x24]          ; 0204A580 24009fe5
	mov      r1, r5                   ; 0204A584 0510a0e1
	ldr      r0, [r0]                 ; 0204A588 000090e5
	bl       Sub_02033D14             ; 0204A58C e0a5ffeb
	pop      {r4, r5, r6, pc}         ; 0204A590 7080bde8
.loc_0204A594:
	ldr      r0, [r4]                 ; 0204A594 000094e5
	add      r5, r5, #1               ; 0204A598 015085e2
	bl       ArrayGetCount            ; 0204A59C 93a5ffeb
	cmp      r5, r0                   ; 0204A5A0 000055e1
	blt      .loc_0204A56C            ; 0204A5A4 f0ffffba
	pop      {r4, r5, r6, pc}         ; 0204A5A8 7080bde8
	.word    0x02164AD8          ; 0204A5AC


Sub_0204A5B0::
; General logic (not yet identified)
; arm at 0x0204A5B0, 0x28 bytes
; calls: Sub_02033BA8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0204A5B0 10402de9
	ldr      r4, [pc, #0x18]          ; 0204A5B4 18409fe5
	ldr      r0, [r4]                 ; 0204A5B8 000094e5
	cmp      r0, #0                   ; 0204A5BC 000050e3
	popeq    {r4, pc}                 ; 0204A5C0 1080bd08
	bl       Sub_02033BA8             ; 0204A5C4 77a5ffeb
	mov      r0, #0                   ; 0204A5C8 0000a0e3
	str      r0, [r4]                 ; 0204A5CC 000084e5
	pop      {r4, pc}                 ; 0204A5D0 1080bde8
	.word    0x02164AD8          ; 0204A5D4


Sub_0204A5D8::
; General logic (not yet identified)
; arm at 0x0204A5D8, 0x24 bytes
; calls: Strlen_0201C66C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0204A5D8 08402de9
	; ptr 0x0214E324
	ldr      r1, [pc, #0x14]          ; 0204A5DC 14109fe5
	mov      r2, #6                   ; 0204A5E0 0620a0e3
	bl       Strlen_0201C66C          ; 0204A5E4 2048ffeb
	cmp      r0, #0                   ; 0204A5E8 000050e3
	moveq    r0, #1                   ; 0204A5EC 0100a003
	movne    r0, #0                   ; 0204A5F0 0000a013
	pop      {r3, pc}                 ; 0204A5F4 0880bde8
	.word    0x0214E324          ; 0204A5F8


Sub_0204A5FC::
; General logic (not yet identified)
; arm at 0x0204A5FC, 0x54 bytes
; calls: Sub_02035434
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0204A5FC 08402de9
	sub      sp, sp, #0x10            ; 0204A600 10d04de2
	asr      ip, r2, #8               ; 0204A604 42c4a0e1
	lsl      r2, r2, #8               ; 0204A608 0224a0e1
	str      r1, [sp, #0xc]           ; 0204A60C 0c108de5
	mov      r1, r3                   ; 0204A610 0310a0e1
	and      r3, ip, #0xff            ; 0204A614 ff300ce2
	and      r2, r2, #0xff00          ; 0204A618 ff2c02e2
	orr      r2, r3, r2               ; 0204A61C 022083e1
	mov      lr, #2                   ; 0204A620 02e0a0e3
	strh     r2, [sp, #0xa]           ; 0204A624 ba20cde1
	add      r3, sp, #8               ; 0204A628 08308de2
	strb     lr, [sp, #9]             ; 0204A62C 09e0cde5
	str      r3, [sp]                 ; 0204A630 00308de5
	mov      ip, #8                   ; 0204A634 08c0a0e3
	ldr      r2, [sp, #0x18]          ; 0204A638 18209de5
	mov      r3, #0                   ; 0204A63C 0030a0e3
	str      ip, [sp, #4]             ; 0204A640 04c08de5
	bl       Sub_02035434             ; 0204A644 7aabffeb
	add      sp, sp, #0x10            ; 0204A648 10d08de2
	pop      {r3, pc}                 ; 0204A64C 0880bde8


Sub_0204A650::
; Contains a loop
; arm at 0x0204A650, 0x64 bytes
; calls: Socket_020356E4, Sub_02035764
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204A650 f8402de9
	mov      r7, #0                   ; 0204A654 0070a0e3
	bl       Socket_020356E4          ; 0204A658 21acffeb
	movs     r6, r0                   ; 0204A65C 0060b0e1
	moveq    r0, r7                   ; 0204A660 0700a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0204A664 f880bd08
	ldr      r4, [pc, #0x40]          ; 0204A668 40409fe5
	mov      r5, r7                   ; 0204A66C 0750a0e1
.loc_0204A670:
	ldr      r0, [r6, #0xc]           ; 0204A670 0c0096e5
	ldr      r0, [r0, r5, lsl #2]     ; 0204A674 050190e7
	cmp      r0, #0                   ; 0204A678 000050e3
	beq      .loc_0204A6A8            ; 0204A67C 0900000a
	ldr      r1, [r0]                 ; 0204A680 001090e5
	cmp      r1, r4                   ; 0204A684 040051e1
	beq      .loc_0204A6A0            ; 0204A688 0400000a
	mov      r7, r1                   ; 0204A68C 0170a0e1
	bl       Sub_02035764             ; 0204A690 33acffeb
	cmp      r0, #0                   ; 0204A694 000050e3
	movne    r0, r7                   ; 0204A698 0700a011
	popne    {r3, r4, r5, r6, r7, pc} ; 0204A69C f880bd18
.loc_0204A6A0:
	add      r5, r5, #1               ; 0204A6A0 015085e2
	b        .loc_0204A670            ; 0204A6A4 f1ffffea
.loc_0204A6A8:
	mov      r0, r7                   ; 0204A6A8 0700a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0204A6AC f880bde8
	.word    0x0100007F          ; 0204A6B0


Sub_0204A6B4::
; General logic (not yet identified)
; arm at 0x0204A6B4, 0x34 bytes
; calls: Sub_02035488
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0204A6B4 18402de9
	sub      sp, sp, #0xc             ; 0204A6B8 0cd04de2
	mov      r4, #8                   ; 0204A6BC 0840a0e3
	add      r1, sp, #4               ; 0204A6C0 04108de2
	add      r2, sp, #0               ; 0204A6C4 00208de2
	str      r4, [sp]                 ; 0204A6C8 00408de5
	bl       Sub_02035488             ; 0204A6CC 6dabffeb
	sub      r1, r4, #9               ; 0204A6D0 091044e2
	cmp      r0, r1                   ; 0204A6D4 010050e1
	moveq    r0, #0                   ; 0204A6D8 0000a003
	ldrhne   r0, [sp, #6]             ; 0204A6DC b600dd11
	add      sp, sp, #0xc             ; 0204A6E0 0cd08de2
	pop      {r3, r4, pc}             ; 0204A6E4 1880bde8


Format_0204A6E8::
; References strings: "Sending REPORT to %s:%d (result: %d)\n"
; arm at 0x0204A6E8, 0x194 bytes, class: format
; calls: Strlen, Memcpy_0201C5C0, Sub_02073C60, Sub_02035E3C, Sub_0204A5FC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204A6E8 f84f2de9
	sub      sp, sp, #0x58            ; 0204A6EC 58d04de2
	; ptr 0x0214E324
	ldr      r1, [pc, #0x164]         ; 0204A6F0 64119fe5
	mov      r2, #3                   ; 0204A6F4 0320a0e3
	ldrb     sb, [r1]                 ; 0204A6F8 0090d1e5
	ldrb     r8, [r1, #1]             ; 0204A6FC 0180d1e5
	add      sl, sp, #0xc             ; 0204A700 0ca08de2
	ldrb     r7, [r1, #2]             ; 0204A704 0270d1e5
	ldrb     r6, [r1, #3]             ; 0204A708 0360d1e5
	ldrb     r5, [r1, #4]             ; 0204A70C 0450d1e5
	ldrb     r3, [r1, #5]             ; 0204A710 0530d1e5
	mov      r1, #0xd                 ; 0204A714 0d10a0e3
	strb     sb, [sl]                 ; 0204A718 0090cae5
	mov      r4, r0                   ; 0204A71C 0040a0e1
	strb     r8, [sl, #1]             ; 0204A720 0180cae5
	strb     r7, [sl, #2]             ; 0204A724 0270cae5
	strb     r6, [sl, #3]             ; 0204A728 0360cae5
	strb     r5, [sl, #4]             ; 0204A72C 0450cae5
	strb     r3, [sl, #5]             ; 0204A730 0530cae5
	strb     r2, [sp, #0x12]          ; 0204A734 1220cde5
	strb     r1, [sp, #0x13]          ; 0204A738 1310cde5
	ldr      r3, [r4, #8]             ; 0204A73C 083094e5
	ldr      fp, [pc, #0x118]         ; 0204A740 18b19fe5
	lsr      r1, r3, #0x18            ; 0204A744 231ca0e1
	lsr      r0, r3, #8               ; 0204A748 2304a0e1
	lsl      r2, r3, #8               ; 0204A74C 0324a0e1
	and      r1, r1, #0xff            ; 0204A750 ff1001e2
	and      r0, r0, #0xff00          ; 0204A754 ff0c00e2
	lsl      r3, r3, #0x18            ; 0204A758 033ca0e1
	orr      r0, r1, r0               ; 0204A75C 000081e1
	and      r2, r2, #0xff0000        ; 0204A760 ff2802e2
	and      r1, r3, #0xff000000      ; 0204A764 ff1403e2
	orr      r0, r2, r0               ; 0204A768 000082e1
	orr      r0, r1, r0               ; 0204A76C 000081e1
	; ptr 0x0214E318
	ldr      r1, [pc, #0xec]          ; 0204A770 ec109fe5
	str      r0, [sp, #0x14]          ; 0204A774 14008de5
	ldr      r0, [r4, #0xc]           ; 0204A778 0c0094e5
	ldrb     r8, [r1]                 ; 0204A77C 0080d1e5
	strb     r0, [sp, #0x19]          ; 0204A780 1900cde5
	ldr      r0, [r4, #0x44]          ; 0204A784 440094e5
	add      sb, sp, #0x1b            ; 0204A788 1b908de2
	cmp      r0, #0                   ; 0204A78C 000050e3
	ldr      r0, [pc, #0xd0]          ; 0204A790 d0009fe5
	ldrb     r7, [r1, #1]             ; 0204A794 0170d1e5
	ldrb     r6, [r1, #2]             ; 0204A798 0260d1e5
	ldrb     r5, [r1, #3]             ; 0204A79C 0350d1e5
	mov      sl, #1                   ; 0204A7A0 01a0a0e3
	movne    sl, #0                   ; 0204A7A4 00a0a013
	ldrb     ip, [r0]                 ; 0204A7A8 00c0d0e5
	add      lr, sp, #0x1f            ; 0204A7AC 1fe08de2
	ldrb     r3, [r0, #1]             ; 0204A7B0 0130d0e5
	ldrb     r2, [r0, #2]             ; 0204A7B4 0220d0e5
	ldrb     r1, [r0, #3]             ; 0204A7B8 0310d0e5
	mov      r0, fp                   ; 0204A7BC 0b00a0e1
	strb     sl, [sp, #0x1a]          ; 0204A7C0 1aa0cde5
	strb     r8, [sb]                 ; 0204A7C4 0080c9e5
	strb     r7, [sb, #1]             ; 0204A7C8 0170c9e5
	strb     r6, [sb, #2]             ; 0204A7CC 0260c9e5
	strb     r5, [sb, #3]             ; 0204A7D0 0350c9e5
	strb     ip, [lr]                 ; 0204A7D4 00c0cee5
	strb     r3, [lr, #1]             ; 0204A7D8 0130cee5
	strb     r2, [lr, #2]             ; 0204A7DC 0220cee5
	strb     r1, [lr, #3]             ; 0204A7E0 0310cee5
	bl       Strlen                   ; 0204A7E4 8350ffeb
	cmp      r0, #0                   ; 0204A7E8 000050e3
	beq      .loc_0204A800            ; 0204A7EC 0300000a
	add      r0, sp, #0x23            ; 0204A7F0 23008de2
	mov      r1, fp                   ; 0204A7F4 0b10a0e1
	mov      r2, #0x32                ; 0204A7F8 3220a0e3
	bl       Memcpy_0201C5C0          ; 0204A7FC 6f47ffeb
.loc_0204A800:
	ldr      r0, [pc, #0x64]          ; 0204A800 64009fe5
	ldr      r0, [r0]                 ; 0204A804 000090e5
	bl       Sub_02073C60             ; 0204A808 14a500eb
	str      r0, [sp]                 ; 0204A80C 00008de5
	ldr      r6, [pc, #0x58]          ; 0204A810 58609fe5
	; string "Sending REPORT to %s:%d (result: %d)\n"
	ldr      r3, [pc, #0x58]          ; 0204A814 58309fe5
	str      r6, [sp, #4]             ; 0204A818 04608de5
	ldrb     r5, [sp, #0x1a]          ; 0204A81C 1a50dde5
	mov      r0, #7                   ; 0204A820 0700a0e3
	mov      r1, #0                   ; 0204A824 0010a0e3
	mov      r2, #8                   ; 0204A828 0820a0e3
	str      r5, [sp, #8]             ; 0204A82C 08508de5
	bl       Sub_02035E3C             ; 0204A830 81adffeb
	mov      r0, #0x49                ; 0204A834 4900a0e3
	str      r0, [sp]                 ; 0204A838 00008de5
	ldr      r1, [pc, #0x34]          ; 0204A83C 34109fe5
	ldr      r0, [r4]                 ; 0204A840 000094e5
	ldr      r1, [r1, #0x28]          ; 0204A844 281091e5
	add      r3, sp, #0xc             ; 0204A848 0c308de2
	mov      r2, r6                   ; 0204A84C 0620a0e1
	bl       Sub_0204A5FC             ; 0204A850 69ffffeb
	add      sp, sp, #0x58            ; 0204A854 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204A858 f88fbde8
	.word    0x0214E324          ; 0204A85C
	.word    0x021642F0          ; 0204A860
	.word    0x0214E318          ; 0204A864
	.word    0x02164AE0          ; 0204A868
	.word    0x02164B00          ; 0204A86C
	.word    0x00006CFD          ; 0204A870
	; ptr to string "Sending REPORT to %s:%d (result: %d)\n"
	.word    0x0214E32C          ; 0204A874
	.word    0x02164AD8          ; 0204A878


Format_0204A87C::
; Contains a loop
; arm at 0x0204A87C, 0xA0 bytes, class: format
; calls: Format_0204B110, Format_0204A6E8, Timer_020358B4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204A87C 38402de9
	mov      r4, r0                   ; 0204A880 0040a0e1
	str      r1, [r4, #0x44]          ; 0204A884 441084e5
	str      r2, [r4, #0x48]          ; 0204A888 482084e5
	cmp      r3, #0                   ; 0204A88C 000053e3
	beq      .loc_0204A8B8            ; 0204A890 0800000a
	add      ip, r4, #0x4c            ; 0204A894 4cc084e2
	mov      r5, #4                   ; 0204A898 0450a0e3
.loc_0204A89C:
	ldrb     r2, [r3]                 ; 0204A89C 0020d3e5
	ldrb     r0, [r3, #1]             ; 0204A8A0 0100d3e5
	add      r3, r3, #2               ; 0204A8A4 023083e2
	subs     r5, r5, #1               ; 0204A8A8 015055e2
	strb     r0, [ip, #1]             ; 0204A8AC 0100cce5
	strb     r2, [ip], #2             ; 0204A8B0 0220cce4
	bne      .loc_0204A89C            ; 0204A8B4 f8ffff1a
.loc_0204A8B8:
	sub      r0, r1, #1               ; 0204A8B8 010041e2
	cmp      r0, #1                   ; 0204A8BC 010050e3
	bhi      .loc_0204A8F0            ; 0204A8C0 0a00008a
	ldr      r0, [r4, #0x44]          ; 0204A8C4 440094e5
	mov      ip, #3                   ; 0204A8C8 03c0a0e3
	ldr      r1, [r4, #0x48]          ; 0204A8CC 481094e5
	ldr      r3, [r4, #0x40]          ; 0204A8D0 403094e5
	ldr      r5, [r4, #0x3c]          ; 0204A8D4 3c5094e5
	add      r2, r4, #0x4c            ; 0204A8D8 4c2084e2
	str      ip, [r4, #0x10]          ; 0204A8DC 10c084e5
	blx      r5                       ; 0204A8E0 35ff2fe1
	ldr      r0, [r4, #8]             ; 0204A8E4 080094e5
	bl       Format_0204B110          ; 0204A8E8 080200eb
	pop      {r3, r4, r5, pc}         ; 0204A8EC 3880bde8
.loc_0204A8F0:
	mov      r0, r4                   ; 0204A8F0 0400a0e1
	bl       Format_0204A6E8          ; 0204A8F4 7bffffeb
	mov      r5, #5                   ; 0204A8F8 0550a0e3
	str      r5, [r4, #0x10]          ; 0204A8FC 105084e5
	bl       Timer_020358B4           ; 0204A900 ebabffeb
	add      r1, r0, #0x3e8           ; 0204A904 fa1f80e2
	mov      r0, #0                   ; 0204A908 0000a0e3
	str      r1, [r4, #0x2c]          ; 0204A90C 2c1084e5
	str      r0, [r4, #0x24]          ; 0204A910 240084e5
	str      r5, [r4, #0x28]          ; 0204A914 285084e5
	pop      {r3, r4, r5, pc}         ; 0204A918 3880bde8


Format_0204A91C::
; References strings: "Sending INIT (GP) to %s:%d...\n" | "Sending INIT (NN1) to %s:%d...\n" | "Sending INIT (NN2) to %s:%d...\n"
; arm at 0x0204A91C, 0x344 bytes, class: format
; calls: Sub_0204A650, Sub_0201EA14, Strlen, Sub_02073C60, Sub_02035E3C, Sub_0204A5FC, Sub_0204A6B4, Timer_020358B4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0204A91C f8432de9
	sub      sp, sp, #0x60            ; 0204A920 60d04de2
	; ptr 0x0214E324
	ldr      r2, [pc, #0x308]         ; 0204A924 08239fe5
	mov      r1, #0                   ; 0204A928 0010a0e3
	ldrb     ip, [r2]                 ; 0204A92C 00c0d2e5
	ldrb     sb, [r2, #1]             ; 0204A930 0190d2e5
	add      r6, sp, #8               ; 0204A934 08608de2
	ldrb     r8, [r2, #2]             ; 0204A938 0280d2e5
	ldrb     r4, [r2, #4]             ; 0204A93C 0440d2e5
	ldrb     r3, [r2, #5]             ; 0204A940 0530d2e5
	ldrb     r5, [r2, #3]             ; 0204A944 0350d2e5
	mov      r2, #3                   ; 0204A948 0320a0e3
	mov      r7, r0                   ; 0204A94C 0070a0e1
	strb     ip, [r6]                 ; 0204A950 00c0c6e5
	strb     sb, [r6, #1]             ; 0204A954 0190c6e5
	strb     r8, [r6, #2]             ; 0204A958 0280c6e5
	strb     r4, [r6, #4]             ; 0204A95C 0440c6e5
	strb     r3, [r6, #5]             ; 0204A960 0530c6e5
	strb     r2, [r6, #6]             ; 0204A964 0620c6e5
	strb     r1, [r6, #7]             ; 0204A968 0710c6e5
	strb     r5, [r6, #3]             ; 0204A96C 0350c6e5
	ldr      r5, [r7, #8]             ; 0204A970 085097e5
	sub      r0, r1, #1               ; 0204A974 010041e2
	lsr      r3, r5, #0x18            ; 0204A978 253ca0e1
	lsr      r2, r5, #8               ; 0204A97C 2524a0e1
	lsl      r4, r5, #8               ; 0204A980 0544a0e1
	and      r3, r3, #0xff            ; 0204A984 ff3003e2
	and      r2, r2, #0xff00          ; 0204A988 ff2c02e2
	lsl      r5, r5, #0x18            ; 0204A98C 055ca0e1
	orr      r2, r3, r2               ; 0204A990 022083e1
	and      r4, r4, #0xff0000        ; 0204A994 ff4804e2
	orr      r2, r4, r2               ; 0204A998 022084e1
	and      r3, r5, #0xff000000      ; 0204A99C ff3405e2
	orr      r2, r3, r2               ; 0204A9A0 022083e1
	str      r2, [r6, #8]             ; 0204A9A4 082086e5
	ldr      r2, [r7, #0xc]           ; 0204A9A8 0c2097e5
	mov      r4, r1                   ; 0204A9AC 0140a0e1
	strb     r2, [r6, #0xd]           ; 0204A9B0 0d20c6e5
	ldr      r2, [r7, #4]             ; 0204A9B4 042097e5
	cmp      r2, r0                   ; 0204A9B8 000052e1
	movne    r1, #1                   ; 0204A9BC 0110a013
	strb     r1, [r6, #0xe]           ; 0204A9C0 0e10c6e5
	bl       Sub_0204A650             ; 0204A9C4 21ffffeb
	mov      sb, r0                   ; 0204A9C8 0090a0e1
	bl       Sub_0204A650             ; 0204A9CC 1fffffeb
	mov      r8, r0                   ; 0204A9D0 0080a0e1
	bl       Sub_0204A650             ; 0204A9D4 1dffffeb
	mov      r5, r0                   ; 0204A9D8 0050a0e1
	bl       Sub_0204A650             ; 0204A9DC 1bffffeb
	lsl      r2, r8, #8               ; 0204A9E0 0824a0e1
	and      r3, r2, #0xff0000        ; 0204A9E4 ff3802e2
	lsr      r2, r5, #0x18            ; 0204A9E8 252ca0e1
	lsr      r0, r0, #8               ; 0204A9EC 2004a0e1
	lsl      r1, sb, #0x18            ; 0204A9F0 091ca0e1
	and      r2, r2, #0xff            ; 0204A9F4 ff2002e2
	and      r0, r0, #0xff00          ; 0204A9F8 ff0c00e2
	orr      r0, r2, r0               ; 0204A9FC 000082e1
	and      r1, r1, #0xff000000      ; 0204AA00 ff1401e2
	orr      r0, r3, r0               ; 0204AA04 000083e1
	orr      r1, r1, r0               ; 0204AA08 001081e1
	lsr      r0, r1, #0x18            ; 0204AA0C 210ca0e1
	strb     r0, [sp, #0x17]          ; 0204AA10 1700cde5
	lsr      r0, r1, #0x10            ; 0204AA14 2108a0e1
	strb     r0, [sp, #0x18]          ; 0204AA18 1800cde5
	lsr      r0, r1, #8               ; 0204AA1C 2104a0e1
	strb     r0, [sp, #0x19]          ; 0204AA20 1900cde5
	ldr      r5, [pc, #0x20c]         ; 0204AA24 0c529fe5
	strb     r1, [sp, #0x1a]          ; 0204AA28 1a10cde5
	add      r0, sp, #0x1d            ; 0204AA2C 1d008de2
	mov      r1, r5                   ; 0204AA30 0510a0e1
	strb     r4, [sp, #0x1b]          ; 0204AA34 1b40cde5
	strb     r4, [sp, #0x1c]          ; 0204AA38 1c40cde5
	bl       Sub_0201EA14             ; 0204AA3C f44fffeb
	mov      r0, r5                   ; 0204AA40 0500a0e1
	bl       Strlen                   ; 0204AA44 eb4fffeb
	ldrb     r1, [r6, #0xe]           ; 0204AA48 0e10d6e5
	add      r5, r0, #0x16            ; 0204AA4C 165080e2
	cmp      r1, #0                   ; 0204AA50 000051e3
	beq      .loc_0204AAB0            ; 0204AA54 1500000a
	ldr      r0, [r7, #0x14]          ; 0204AA58 140097e5
	cmp      r0, #0                   ; 0204AA5C 000050e3
	bne      .loc_0204AAB0            ; 0204AA60 1200001a
	ldr      r0, [pc, #0x1d0]         ; 0204AA64 d0019fe5
	strb     r4, [r6, #0xc]           ; 0204AA68 0c40c6e5
	ldr      r0, [r0]                 ; 0204AA6C 000090e5
	bl       Sub_02073C60             ; 0204AA70 7aa400eb
	str      r0, [sp]                 ; 0204AA74 00008de5
	ldr      r8, [pc, #0x1c0]         ; 0204AA78 c0819fe5
	; string "Sending INIT (GP) to %s:%d...\n"
	ldr      r3, [pc, #0x1c0]         ; 0204AA7C c0319fe5
	mov      r1, r4                   ; 0204AA80 0410a0e1
	mov      r0, #7                   ; 0204AA84 0700a0e3
	mov      r2, #8                   ; 0204AA88 0820a0e3
	str      r8, [sp, #4]             ; 0204AA8C 04808de5
	bl       Sub_02035E3C             ; 0204AA90 e9acffeb
	str      r5, [sp]                 ; 0204AA94 00508de5
	ldr      r1, [pc, #0x1a8]         ; 0204AA98 a8119fe5
	ldr      r0, [r7, #4]             ; 0204AA9C 040097e5
	ldr      r1, [r1, #0x28]          ; 0204AAA0 281091e5
	mov      r2, r8                   ; 0204AAA4 0820a0e1
	mov      r3, r6                   ; 0204AAA8 0630a0e1
	bl       Sub_0204A5FC             ; 0204AAAC d2feffeb
.loc_0204AAB0:
	ldr      r0, [r7, #0x18]          ; 0204AAB0 180097e5
	cmp      r0, #0                   ; 0204AAB4 000050e3
	bne      .loc_0204AB0C            ; 0204AAB8 1300001a
	ldr      r0, [pc, #0x178]         ; 0204AABC 78019fe5
	mov      r1, #1                   ; 0204AAC0 0110a0e3
	ldr      r0, [r0]                 ; 0204AAC4 000090e5
	strb     r1, [r6, #0xc]           ; 0204AAC8 0c10c6e5
	bl       Sub_02073C60             ; 0204AACC 63a400eb
	str      r0, [sp]                 ; 0204AAD0 00008de5
	ldr      r4, [pc, #0x164]         ; 0204AAD4 64419fe5
	; string "Sending INIT (NN1) to %s:%d...\n"
	ldr      r3, [pc, #0x16c]         ; 0204AAD8 6c319fe5
	mov      r0, #7                   ; 0204AADC 0700a0e3
	mov      r1, #0                   ; 0204AAE0 0010a0e3
	mov      r2, #8                   ; 0204AAE4 0820a0e3
	str      r4, [sp, #4]             ; 0204AAE8 04408de5
	bl       Sub_02035E3C             ; 0204AAEC d2acffeb
	str      r5, [sp]                 ; 0204AAF0 00508de5
	ldr      r1, [pc, #0x14c]         ; 0204AAF4 4c119fe5
	ldr      r0, [r7]                 ; 0204AAF8 000097e5
	ldr      r1, [r1, #0x28]          ; 0204AAFC 281091e5
	mov      r2, r4                   ; 0204AB00 0420a0e1
	mov      r3, r6                   ; 0204AB04 0630a0e1
	bl       Sub_0204A5FC             ; 0204AB08 bbfeffeb
.loc_0204AB0C:
	ldrb     r0, [r6, #0xe]           ; 0204AB0C 0e00d6e5
	cmp      r0, #0                   ; 0204AB10 000050e3
	ldrne    r8, [r7, #4]             ; 0204AB14 04809715
	ldreq    r8, [r7]                 ; 0204AB18 00809705
	cmp      r0, #0                   ; 0204AB1C 000050e3
	ldrne    r0, [r7, #4]             ; 0204AB20 04009715
	ldreq    r0, [r7]                 ; 0204AB24 00009705
	bl       Sub_0204A6B4             ; 0204AB28 e1feffeb
	mov      r4, r0                   ; 0204AB2C 0040a0e1
	mov      r0, r8                   ; 0204AB30 0800a0e1
	bl       Sub_0204A6B4             ; 0204AB34 defeffeb
	asr      r1, r4, #8               ; 0204AB38 4414a0e1
	lsl      r0, r0, #8               ; 0204AB3C 0004a0e1
	and      r1, r1, #0xff            ; 0204AB40 ff1001e2
	and      r0, r0, #0xff00          ; 0204AB44 ff0c00e2
	orr      r0, r1, r0               ; 0204AB48 000081e1
	lsl      r0, r0, #0x10            ; 0204AB4C 0008a0e1
	lsr      r1, r0, #0x10            ; 0204AB50 2018a0e1
	asr      r0, r1, #8               ; 0204AB54 4104a0e1
	strb     r1, [sp, #0x1c]          ; 0204AB58 1c10cde5
	strb     r0, [sp, #0x1b]          ; 0204AB5C 1b00cde5
	ldr      r0, [r7, #0x1c]          ; 0204AB60 1c0097e5
	cmp      r0, #0                   ; 0204AB64 000050e3
	bne      .loc_0204ABBC            ; 0204AB68 1300001a
	ldr      r0, [pc, #0xdc]          ; 0204AB6C dc009fe5
	mov      r1, #2                   ; 0204AB70 0210a0e3
	ldr      r0, [r0]                 ; 0204AB74 000090e5
	strb     r1, [r6, #0xc]           ; 0204AB78 0c10c6e5
	bl       Sub_02073C60             ; 0204AB7C 37a400eb
	str      r0, [sp]                 ; 0204AB80 00008de5
	ldr      r4, [pc, #0xb4]          ; 0204AB84 b4409fe5
	; string "Sending INIT (NN2) to %s:%d...\n"
	ldr      r3, [pc, #0xc4]          ; 0204AB88 c4309fe5
	mov      r0, #7                   ; 0204AB8C 0700a0e3
	mov      r1, #0                   ; 0204AB90 0010a0e3
	mov      r2, #8                   ; 0204AB94 0820a0e3
	str      r4, [sp, #4]             ; 0204AB98 04408de5
	bl       Sub_02035E3C             ; 0204AB9C a6acffeb
	str      r5, [sp]                 ; 0204ABA0 00508de5
	ldr      r1, [pc, #0x9c]          ; 0204ABA4 9c109fe5
	ldr      r0, [r7]                 ; 0204ABA8 000097e5
	ldr      r1, [r1, #0x24]          ; 0204ABAC 241091e5
	mov      r2, r4                   ; 0204ABB0 0420a0e1
	mov      r3, r6                   ; 0204ABB4 0630a0e1
	bl       Sub_0204A5FC             ; 0204ABB8 8ffeffeb
.loc_0204ABBC:
	ldr      r0, [r7, #0x20]          ; 0204ABBC 200097e5
	cmp      r0, #0                   ; 0204ABC0 000050e3
	bne      .loc_0204AC18            ; 0204ABC4 1300001a
	ldr      r0, [pc, #0x88]          ; 0204ABC8 88009fe5
	mov      r4, #3                   ; 0204ABCC 0340a0e3
	ldr      r0, [r0]                 ; 0204ABD0 000090e5
	strb     r4, [r6, #0xc]           ; 0204ABD4 0c40c6e5
	bl       Sub_02073C60             ; 0204ABD8 20a400eb
	str      r0, [sp]                 ; 0204ABDC 00008de5
	rsb      r4, r4, #0x6d00          ; 0204ABE0 6d4c64e2
	; string "Sending INIT (NN3) to %s:%d...\n"
	ldr      r3, [pc, #0x70]          ; 0204ABE4 70309fe5
	mov      r0, #7                   ; 0204ABE8 0700a0e3
	mov      r1, #0                   ; 0204ABEC 0010a0e3
	mov      r2, #8                   ; 0204ABF0 0820a0e3
	str      r4, [sp, #4]             ; 0204ABF4 04408de5
	bl       Sub_02035E3C             ; 0204ABF8 8facffeb
	str      r5, [sp]                 ; 0204ABFC 00508de5
	ldr      r1, [pc, #0x40]          ; 0204AC00 40109fe5
	ldr      r0, [r7]                 ; 0204AC04 000097e5
	ldr      r1, [r1, #0x20]          ; 0204AC08 201091e5
	mov      r2, r4                   ; 0204AC0C 0420a0e1
	mov      r3, r6                   ; 0204AC10 0630a0e1
	bl       Sub_0204A5FC             ; 0204AC14 78feffeb
.loc_0204AC18:
	bl       Timer_020358B4           ; 0204AC18 25abffeb
	add      r1, r0, #0x1f4           ; 0204AC1C 7d1f80e2
	mov      r0, #0xa                 ; 0204AC20 0a00a0e3
	str      r1, [r7, #0x2c]          ; 0204AC24 2c1087e5
	str      r0, [r7, #0x28]          ; 0204AC28 280087e5
	add      sp, sp, #0x60            ; 0204AC2C 60d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204AC30 f883bde8
	.word    0x0214E324          ; 0204AC34
	.word    0x021642F0          ; 0204AC38
	.word    0x02164B00          ; 0204AC3C
	.word    0x00006CFD          ; 0204AC40
	; ptr to string "Sending INIT (GP) to %s:%d...\n"
	.word    0x0214E354          ; 0204AC44
	.word    0x02164AD8          ; 0204AC48
	; ptr to string "Sending INIT (NN1) to %s:%d...\n"
	.word    0x0214E374          ; 0204AC4C
	.word    0x02164AFC          ; 0204AC50
	; ptr to string "Sending INIT (NN2) to %s:%d...\n"
	.word    0x0214E394          ; 0204AC54
	.word    0x02164AF8          ; 0204AC58
	; ptr to string "Sending INIT (NN3) to %s:%d...\n"
	.word    0x0214E3B4          ; 0204AC5C


Format_0204AC60::
; References strings: "Sending PING to %s:%d (got remote data: "
; arm at 0x0204AC60, 0x158 bytes, class: format
; calls: Sub_02073C60, Sub_02035E3C, Sub_0204A5FC, Timer_020358B4
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0204AC60 f0412de9
	sub      sp, sp, #0x58            ; 0204AC64 58d04de2
	; ptr 0x0214E324
	ldr      r1, [pc, #0x140]         ; 0204AC68 40119fe5
	mov      r2, #3                   ; 0204AC6C 0320a0e3
	ldrb     r7, [r1]                 ; 0204AC70 0070d1e5
	ldrb     r6, [r1, #1]             ; 0204AC74 0160d1e5
	add      r8, sp, #0xc             ; 0204AC78 0c808de2
	ldrb     lr, [r1, #2]             ; 0204AC7C 02e0d1e5
	ldrb     ip, [r1, #3]             ; 0204AC80 03c0d1e5
	ldrb     r5, [r1, #4]             ; 0204AC84 0450d1e5
	ldrb     r3, [r1, #5]             ; 0204AC88 0530d1e5
	mov      r1, #7                   ; 0204AC8C 0710a0e3
	mov      r4, r0                   ; 0204AC90 0040a0e1
	strb     r7, [r8]                 ; 0204AC94 0070c8e5
	strb     r6, [r8, #1]             ; 0204AC98 0160c8e5
	strb     lr, [r8, #2]             ; 0204AC9C 02e0c8e5
	strb     ip, [r8, #3]             ; 0204ACA0 03c0c8e5
	strb     r5, [r8, #4]             ; 0204ACA4 0450c8e5
	strb     r2, [sp, #0x12]          ; 0204ACA8 1220cde5
	strb     r1, [sp, #0x13]          ; 0204ACAC 1310cde5
	strb     r3, [r8, #5]             ; 0204ACB0 0530c8e5
	ldr      r3, [r4, #8]             ; 0204ACB4 083094e5
	lsr      r1, r3, #0x18            ; 0204ACB8 231ca0e1
	lsr      r0, r3, #8               ; 0204ACBC 2304a0e1
	lsl      r2, r3, #8               ; 0204ACC0 0324a0e1
	and      r1, r1, #0xff            ; 0204ACC4 ff1001e2
	and      r0, r0, #0xff00          ; 0204ACC8 ff0c00e2
	lsl      r3, r3, #0x18            ; 0204ACCC 033ca0e1
	orr      r0, r1, r0               ; 0204ACD0 000081e1
	and      r2, r2, #0xff0000        ; 0204ACD4 ff2802e2
	and      r1, r3, #0xff000000      ; 0204ACD8 ff1403e2
	orr      r0, r2, r0               ; 0204ACDC 000082e1
	orr      r0, r1, r0               ; 0204ACE0 000081e1
	str      r0, [sp, #0x14]          ; 0204ACE4 14008de5
	ldr      r0, [r4, #0x30]          ; 0204ACE8 300094e5
	str      r0, [sp, #0x18]          ; 0204ACEC 18008de5
	ldrh     r0, [r4, #0x34]          ; 0204ACF0 b403d4e1
	asr      r1, r0, #8               ; 0204ACF4 4014a0e1
	lsl      r0, r0, #8               ; 0204ACF8 0004a0e1
	and      r1, r1, #0xff            ; 0204ACFC ff1001e2
	and      r0, r0, #0xff00          ; 0204AD00 ff0c00e2
	orr      r0, r1, r0               ; 0204AD04 000081e1
	strh     r0, [sp, #0x1c]          ; 0204AD08 bc01cde1
	ldrb     r0, [r4, #0x36]          ; 0204AD0C 3600d4e5
	strb     r0, [sp, #0x1e]          ; 0204AD10 1e00cde5
	ldr      r0, [r4, #0x10]          ; 0204AD14 100094e5
	cmp      r0, #2                   ; 0204AD18 020050e3
	movne    r0, #1                   ; 0204AD1C 0100a013
	moveq    r0, #0                   ; 0204AD20 0000a003
	strb     r0, [sp, #0x1f]          ; 0204AD24 1f00cde5
	ldr      r0, [r4, #0x30]          ; 0204AD28 300094e5
	bl       Sub_02073C60             ; 0204AD2C cba300eb
	str      r0, [sp]                 ; 0204AD30 00008de5
	ldrh     r0, [r4, #0x34]          ; 0204AD34 b403d4e1
	mov      r5, #8                   ; 0204AD38 0850a0e3
	; string "Sending PING to %s:%d (got remote data: %d)\n"
	ldr      r3, [pc, #0x70]          ; 0204AD3C 70309fe5
	str      r0, [sp, #4]             ; 0204AD40 04008de5
	ldrb     r1, [r4, #0x36]          ; 0204AD44 3610d4e5
	mov      r2, r5                   ; 0204AD48 0520a0e1
	mov      r0, #7                   ; 0204AD4C 0700a0e3
	str      r1, [sp, #8]             ; 0204AD50 08108de5
	mov      r1, #0                   ; 0204AD54 0010a0e3
	bl       Sub_02035E3C             ; 0204AD58 37acffeb
	ldr      r0, [r4, #4]             ; 0204AD5C 040094e5
	sub      r1, r5, #9               ; 0204AD60 091045e2
	cmp      r0, r1                   ; 0204AD64 010050e1
	ldreq    r0, [r4]                 ; 0204AD68 00009405
	mov      r1, #0x14                ; 0204AD6C 1410a0e3
	str      r1, [sp]                 ; 0204AD70 00108de5
	ldrh     r2, [r4, #0x34]          ; 0204AD74 b423d4e1
	ldr      r1, [r4, #0x30]          ; 0204AD78 301094e5
	add      r3, sp, #0xc             ; 0204AD7C 0c308de2
	bl       Sub_0204A5FC             ; 0204AD80 1dfeffeb
	bl       Timer_020358B4           ; 0204AD84 caaaffeb
	add      r2, r0, #0x2bc           ; 0204AD88 af2f80e2
	ldrb     r1, [r4, #0x36]          ; 0204AD8C 3610d4e5
	mov      r0, #0xc                 ; 0204AD90 0c00a0e3
	str      r0, [r4, #0x28]          ; 0204AD94 280084e5
	cmp      r1, #0                   ; 0204AD98 000051e3
	movne    r0, #1                   ; 0204AD9C 0100a013
	str      r2, [r4, #0x2c]          ; 0204ADA0 2c2084e5
	strbne   r0, [r4, #0x37]          ; 0204ADA4 3700c415
	add      sp, sp, #0x58            ; 0204ADA8 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0204ADAC f081bde8
	.word    0x0214E324          ; 0204ADB0
	; ptr to string "Sending PING to %s:%d (got remote data: %d)\n"
	.word    0x0214E3D4          ; 0204ADB4


Timer_0204ADB8::
; Contains a loop
; arm at 0x0204ADB8, 0x108 bytes, class: timer
; calls: Timer_020358B4, Thunk_0204A22C, Sub_0204A238, Sub_02035318
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0204ADB8 f0402de9
	sub      sp, sp, #0xcc            ; 0204ADBC ccd04de2
	mov      r4, #1                   ; 0204ADC0 0140a0e3
	mov      r5, r0                   ; 0204ADC4 0050a0e1
	sub      r0, r4, #2               ; 0204ADC8 020044e2
	cmp      r5, r0                   ; 0204ADCC 000055e1
	beq      .loc_0204AEA4            ; 0204ADD0 3300000a
	bl       Timer_020358B4           ; 0204ADD4 b6aaffeb
	ldr      r2, [pc, #0xd0]          ; 0204ADD8 d0209fe5
	ldr      r1, [pc, #0xd0]          ; 0204ADDC d0109fe5
	ldr      r2, [r2, #0x10]          ; 0204ADE0 102092e5
	sub      r0, r0, r2               ; 0204ADE4 020040e0
	cmp      r0, r1                   ; 0204ADE8 010050e1
	movhs    r4, #0                   ; 0204ADEC 0040a023
	bhs      .loc_0204AE04            ; 0204ADF0 0300002a
	ldr      r1, [pc, #0xbc]          ; 0204ADF4 bc109fe5
	mov      r0, r5                   ; 0204ADF8 0500a0e1
	bl       Thunk_0204A22C           ; 0204ADFC 0afdffeb
	mov      r4, r0                   ; 0204AE00 0040a0e1
.loc_0204AE04:
	cmp      r4, #0                   ; 0204AE04 000054e3
	bne      .loc_0204AEA4            ; 0204AE08 2500001a
	ldr      r6, [pc, #0xa4]          ; 0204AE0C a4609fe5
	mov      r0, r6                   ; 0204AE10 0600a0e1
	bl       Sub_0204A238             ; 0204AE14 07fdffeb
	sub      lr, sp, #0xc             ; 0204AE18 0ce04de2
	mov      r7, r0                   ; 0204AE1C 0070a0e1
	mov      ip, lr                   ; 0204AE20 0ec0a0e1
	mov      r5, #0xd                 ; 0204AE24 0d50a0e3
.loc_0204AE28:
	ldm      r6!, {r0, r1, r2, r3}    ; 0204AE28 0f00b6e8
	stm      ip!, {r0, r1, r2, r3}    ; 0204AE2C 0f00ace8
	subs     r5, r5, #1               ; 0204AE30 015055e2
	bne      .loc_0204AE28            ; 0204AE34 fbffff1a
	ldm      r6, {r0, r1}             ; 0204AE38 030096e8
	stm      ip, {r0, r1}             ; 0204AE3C 03008ce8
	ldr      r5, [pc, #0x68]          ; 0204AE40 68509fe5
	mov      r0, r7                   ; 0204AE44 0700a0e1
	ldr      ip, [r5, #0xc]           ; 0204AE48 0cc095e5
	ldm      lr, {r1, r2, r3}         ; 0204AE4C 0e009ee8
	blx      ip                       ; 0204AE50 3cff2fe1
	ldr      r1, [pc, #0x5c]          ; 0204AE54 5c109fe5
	; ptr 0x0214E318
	ldr      r0, [pc, #0x5c]          ; 0204AE58 5c009fe5
	ldr      r2, [r1, #0x8c]          ; 0204AE5C 8c2091e5
	str      r2, [r0]                 ; 0204AE60 002080e5
	ldr      r1, [r1, #0x90]          ; 0204AE64 901091e5
	str      r1, [r5, #8]             ; 0204AE68 081085e5
	ldr      r0, [r0, #8]             ; 0204AE6C 080090e5
	cmn      r0, #1                   ; 0204AE70 010070e3
	beq      .loc_0204AE7C            ; 0204AE74 0000000a
	bl       Sub_02035318             ; 0204AE78 26a9ffeb
.loc_0204AE7C:
	; ptr 0x0214E318
	ldr      r0, [pc, #0x38]          ; 0204AE7C 38009fe5
	mvn      r1, #0                   ; 0204AE80 0010e0e3
	str      r1, [r0, #8]             ; 0204AE84 081080e5
	ldr      r0, [r0, #4]             ; 0204AE88 040090e5
	cmp      r0, r1                   ; 0204AE8C 010050e1
	beq      .loc_0204AE98            ; 0204AE90 0000000a
	bl       Sub_02035318             ; 0204AE94 1fa9ffeb
.loc_0204AE98:
	; ptr 0x0214E318
	ldr      r0, [pc, #0x1c]          ; 0204AE98 1c009fe5
	mvn      r1, #0                   ; 0204AE9C 0010e0e3
	str      r1, [r0, #4]             ; 0204AEA0 041080e5
.loc_0204AEA4:
	mov      r0, r4                   ; 0204AEA4 0400a0e1
	add      sp, sp, #0xcc            ; 0204AEA8 ccd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0204AEAC f080bde8
	.word    0x02164AD8          ; 0204AEB0
	.word    0x00002710          ; 0204AEB4
	.word    0x02164B04          ; 0204AEB8
	.word    0x0214E318          ; 0204AEBC


GamespySub_0204AEC0::
; General logic (not yet identified)
; arm at 0x0204AEC0, 0x34 bytes
; calls: Sub_020354B4, Sub_02073814
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204AEC0 10402de9
	mov      r4, r0                   ; 0204AEC4 0040a0e1
	bl       Sub_020354B4             ; 0204AEC8 79a9ffeb
	cmn      r0, #1                   ; 0204AECC 010070e3
	popne    {r4, pc}                 ; 0204AED0 1080bd18
	mov      r0, r4                   ; 0204AED4 0400a0e1
	bl       Sub_02073814             ; 0204AED8 4da200eb
	cmp      r0, #0                   ; 0204AEDC 000050e3
	moveq    r0, #0                   ; 0204AEE0 0000a003
	ldrne    r0, [r0, #0xc]           ; 0204AEE4 0c009015
	ldrne    r0, [r0]                 ; 0204AEE8 00009015
	ldrne    r0, [r0]                 ; 0204AEEC 00009015
	pop      {r4, pc}                 ; 0204AEF0 1080bde8


GamespySub_0204AEF4::
; References strings: "%s.%s"
; arm at 0x0204AEF4, 0x44 bytes, class: format
; calls: Sub_02004F8C, GamespySub_0204AEC0
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0204AEF4 18402de9
	sub      sp, sp, #0x44            ; 0204AEF8 44d04de2
	movs     r4, r0                   ; 0204AEFC 0040b0e1
	bne      .loc_0204AF20            ; 0204AF00 0600001a
	add      r4, sp, #4               ; 0204AF04 04408de2
	str      r1, [sp]                 ; 0204AF08 00108de5
	; string "%s.%s"
	ldr      r2, [pc, #0x1c]          ; 0204AF0C 1c209fe5
	ldr      r3, [pc, #0x1c]          ; 0204AF10 1c309fe5
	mov      r0, r4                   ; 0204AF14 0400a0e1
	mov      r1, #0x40                ; 0204AF18 4010a0e3
	bl       Sub_02004F8C             ; 0204AF1C 1ae8feeb
.loc_0204AF20:
	mov      r0, r4                   ; 0204AF20 0400a0e1
	bl       GamespySub_0204AEC0      ; 0204AF24 e5ffffeb
	add      sp, sp, #0x44            ; 0204AF28 44d08de2
	pop      {r3, r4, pc}             ; 0204AF2C 1880bde8
	; ptr to string "%s.%s"
	.word    0x0214E404          ; 0204AF30
	.word    0x021642F0          ; 0204AF34


Gamespy_0204AF38::
; References strings: "natneg1.gs.nintendowifi.net" | "natneg2.gs.nintendowifi.net" | "natneg3.gs.nintendowifi.net"
; arm at 0x0204AF38, 0x9C bytes, class: wifi_net
; calls: GamespySub_0204AEF4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204AF38 10402de9
	ldr      r4, [pc, #0x80]          ; 0204AF3C 80409fe5
	ldr      r0, [r4, #0x28]          ; 0204AF40 280094e5
	cmp      r0, #0                   ; 0204AF44 000050e3
	bne      .loc_0204AF5C            ; 0204AF48 0300001a
	ldr      r0, [r4, #4]             ; 0204AF4C 040094e5
	; string "natneg1.gs.nintendowifi.net"
	ldr      r1, [pc, #0x70]          ; 0204AF50 70109fe5
	bl       GamespySub_0204AEF4      ; 0204AF54 e6ffffeb
	str      r0, [r4, #0x28]          ; 0204AF58 280084e5
.loc_0204AF5C:
	ldr      r4, [pc, #0x60]          ; 0204AF5C 60409fe5
	ldr      r0, [r4, #0x24]          ; 0204AF60 240094e5
	cmp      r0, #0                   ; 0204AF64 000050e3
	bne      .loc_0204AF7C            ; 0204AF68 0300001a
	ldr      r0, [r4, #0x18]          ; 0204AF6C 180094e5
	; string "natneg2.gs.nintendowifi.net"
	ldr      r1, [pc, #0x54]          ; 0204AF70 54109fe5
	bl       GamespySub_0204AEF4      ; 0204AF74 deffffeb
	str      r0, [r4, #0x24]          ; 0204AF78 240084e5
.loc_0204AF7C:
	ldr      r4, [pc, #0x40]          ; 0204AF7C 40409fe5
	ldr      r0, [r4, #0x20]          ; 0204AF80 200094e5
	cmp      r0, #0                   ; 0204AF84 000050e3
	bne      .loc_0204AF9C            ; 0204AF88 0300001a
	ldr      r0, [r4, #0x14]          ; 0204AF8C 140094e5
	; string "natneg3.gs.nintendowifi.net"
	ldr      r1, [pc, #0x38]          ; 0204AF90 38109fe5
	bl       GamespySub_0204AEF4      ; 0204AF94 d6ffffeb
	str      r0, [r4, #0x20]          ; 0204AF98 200084e5
.loc_0204AF9C:
	ldr      r0, [pc, #0x20]          ; 0204AF9C 20009fe5
	ldr      r1, [r0, #0x28]          ; 0204AFA0 281090e5
	cmp      r1, #0                   ; 0204AFA4 000051e3
	ldrne    r1, [r0, #0x24]          ; 0204AFA8 24109015
	cmpne    r1, #0                   ; 0204AFAC 00005113
	ldrne    r0, [r0, #0x20]          ; 0204AFB0 20009015
	cmpne    r0, #0                   ; 0204AFB4 00005013
	moveq    r0, #0                   ; 0204AFB8 0000a003
	movne    r0, #1                   ; 0204AFBC 0100a013
	pop      {r4, pc}                 ; 0204AFC0 1080bde8
	.word    0x02164AD8          ; 0204AFC4
	; ptr to string "natneg1.gs.nintendowifi.net"
	.word    0x0214E40C          ; 0204AFC8
	; ptr to string "natneg2.gs.nintendowifi.net"
	.word    0x0214E428          ; 0204AFCC
	; ptr to string "natneg3.gs.nintendowifi.net"
	.word    0x0214E444          ; 0204AFD0

