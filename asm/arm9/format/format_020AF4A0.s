; format/format_020AF4A0.s  0x020AF4A0-0x020B38FC  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


PasswordSub_020AF4A0::
; Contains a loop
; arm at 0x020AF4A0, 0x64 bytes, class: format
; calls: MsgAllocSlot, MsgLoadPack, PasswordSub_020AF5E4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AF4A0 08402de9
	ldr      r2, [pc, #0x54]          ; 020AF4A4 54209fe5
	mov      ip, #0                   ; 020AF4A8 00c0a0e3
	str      ip, [r2]                 ; 020AF4AC 00c082e5
	str      ip, [r2, #4]             ; 020AF4B0 04c082e5
	strh     ip, [r2, #0xa]           ; 020AF4B4 bac0c2e1
	mov      r3, ip                   ; 020AF4B8 0c30a0e1
.loc_020AF4BC:
	add      r0, ip, #1               ; 020AF4BC 01008ce2
	lsl      r0, r0, #0x10            ; 020AF4C0 0008a0e1
	add      r1, r2, ip, lsl #1       ; 020AF4C4 8c1082e0
	asr      ip, r0, #0x10            ; 020AF4C8 40c8a0e1
	strh     r3, [r1, #0xc]           ; 020AF4CC bc30c1e1
	cmp      ip, #2                   ; 020AF4D0 02005ce3
	blt      .loc_020AF4BC            ; 020AF4D4 f8ffffba
	bl       MsgAllocSlot             ; 020AF4D8 3ad9ffeb
	mov      r1, #1                   ; 020AF4DC 0110a0e3
	ldr      r3, [pc, #0x18]          ; 020AF4E0 18309fe5
	mov      r2, r1                   ; 020AF4E4 0120a0e1
	strh     r0, [r3, #8]             ; 020AF4E8 b800c3e1
	ldrsh    r0, [r3, #8]             ; 020AF4EC f800d3e1
	mov      r3, r1                   ; 020AF4F0 0130a0e1
	bl       MsgLoadPack              ; 020AF4F4 57d8ffeb
	bl       PasswordSub_020AF5E4     ; 020AF4F8 390000eb
	pop      {r3, pc}                 ; 020AF4FC 0880bde8
	.word    0x0223A76C          ; 020AF500


PasswordScreenUpdate::
; General logic (not yet identified)
; arm at 0x020AF504, 0xB8 bytes
; calls: Sub_020B7084, PasswordFind, PasswordSub_020AF744, PasswordSub_020AF848, PasswordSub_020AF6EC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AF504 38402de9
	ldr      r5, [pc, #0xa8]          ; 020AF508 a8509fe5
	mov      r4, #0                   ; 020AF50C 0040a0e3
	ldr      r0, [r5]                 ; 020AF510 000095e5
	tst      r0, #2                   ; 020AF514 020010e3
	bne      .loc_020AF5AC            ; 020AF518 2300001a
	tst      r0, #1                   ; 020AF51C 010010e3
	bne      .loc_020AF5AC            ; 020AF520 2100001a
	bl       Sub_020B7084             ; 020AF524 d61e00eb
	cmp      r0, #1                   ; 020AF528 010050e3
	bne      .loc_020AF5AC            ; 020AF52C 1e00001a
	ldr      r0, [r5, #0x34]          ; 020AF530 340095e5
	cmp      r0, #0                   ; 020AF534 000050e3
	bne      .loc_020AF584            ; 020AF538 1100001a
	ldrsh    r0, [r5, #8]             ; 020AF53C f800d5e1
	add      r1, sp, #0               ; 020AF540 00108de2
	bl       PasswordFind             ; 020AF544 e20000eb
	cmp      r0, #1                   ; 020AF548 010050e3
	bne      .loc_020AF58C            ; 020AF54C 0e00001a
	ldr      r1, [sp]                 ; 020AF550 00109de5
	sub      r0, r4, #1               ; 020AF554 010044e2
	cmp      r1, r0                   ; 020AF558 000051e1
	movne    r4, #2                   ; 020AF55C 0240a013
	bne      .loc_020AF570            ; 020AF560 0200001a
	mov      r0, r4                   ; 020AF564 0400a0e1
	bl       PasswordSub_020AF744     ; 020AF568 750000eb
	mov      r4, #1                   ; 020AF56C 0140a0e3
.loc_020AF570:
	ldr      r0, [pc, #0x40]          ; 020AF570 40009fe5
	ldr      r1, [sp]                 ; 020AF574 00109de5
	ldr      r0, [r0, #0x5c]          ; 020AF578 5c0090e5
	str      r1, [r0]                 ; 020AF57C 001080e5
	b        .loc_020AF58C            ; 020AF580 010000ea
.loc_020AF584:
	cmp      r0, #1                   ; 020AF584 010050e3
	moveq    r4, #2                   ; 020AF588 0240a003
.loc_020AF58C:
	cmp      r4, #2                   ; 020AF58C 020054e3
	bne      .loc_020AF5AC            ; 020AF590 0500001a
	ldr      r0, [pc, #0x1c]          ; 020AF594 1c009fe5
	mov      r1, #1                   ; 020AF598 0110a0e3
	ldr      r2, [r0]                 ; 020AF59C 002090e5
	orr      r2, r2, #1               ; 020AF5A0 012082e3
	str      r2, [r0]                 ; 020AF5A4 002080e5
	strh     r1, [r0, #0xc]           ; 020AF5A8 bc10c0e1
.loc_020AF5AC:
	bl       PasswordSub_020AF848     ; 020AF5AC a50000eb
	bl       PasswordSub_020AF6EC     ; 020AF5B0 4d0000eb
	pop      {r3, r4, r5, pc}         ; 020AF5B4 3880bde8
	.word    0x0223A76C          ; 020AF5B8


PasswordScreenEnd::
; General logic (not yet identified)
; arm at 0x020AF5BC, 0x28 bytes
; calls: MsgFreeSlot
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020AF5BC 08402de9
	ldr      r0, [pc, #0x14]          ; 020AF5C0 14009fe5
	ldrsh    r0, [r0, #8]             ; 020AF5C4 f800d0e1
	bl       MsgFreeSlot              ; 020AF5C8 92d8ffeb
	ldr      r0, [pc, #0xc]           ; 020AF5CC 0c009fe5
	mov      r1, #0                   ; 020AF5D0 0010a0e3
	str      r1, [r0]                 ; 020AF5D4 001080e5
	pop      {r3, pc}                 ; 020AF5D8 0880bde8
	.word    0x0223A76C          ; 020AF5DC
	.word    0x0223A768          ; 020AF5E0


PasswordSub_020AF5E4::
; Contains a loop
; arm at 0x020AF5E4, 0x108 bytes
; calls: Sub_020B6F9C, Sub_020B6F64
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AF5E4 38402de9
	sub      sp, sp, #0xd0            ; 020AF5E8 d0d04de2
	ldr      r0, [pc, #0xf0]          ; 020AF5EC f0009fe5
	mov      r1, #0xc                 ; 020AF5F0 0c10a0e3
	ldr      r4, [r0, #0x34]          ; 020AF5F4 344090e5
	ldr      r2, [r0, #0x2c]          ; 020AF5F8 2c2090e5
	ldr      r0, [r0, #0x30]          ; 020AF5FC 300090e5
	str      r1, [sp, #0x6c]          ; 020AF600 6c108de5
	str      r0, [sp, #0x64]          ; 020AF604 64008de5
	cmp      r4, #0                   ; 020AF608 000054e3
	moveq    r0, #8                   ; 020AF60C 0800a003
	streq    r0, [sp, #0x6c]          ; 020AF610 6c008d05
	ldr      r0, [pc, #0xc8]          ; 020AF614 c8009fe5
	add      r3, r4, #3               ; 020AF618 033084e2
	ldr      r1, [r0, #0x38]          ; 020AF61C 381090e5
	ldr      r0, [r0, #0x3c]          ; 020AF620 3c0090e5
	str      r3, [sp, #0x68]          ; 020AF624 68308de5
	mov      r3, #0                   ; 020AF628 0030a0e3
	str      r2, [sp, #0x60]          ; 020AF62C 60208de5
	str      r1, [sp, #0x70]          ; 020AF630 70108de5
	str      r0, [sp, #0x74]          ; 020AF634 74008de5
	mov      r5, r3                   ; 020AF638 0350a0e1
	add      r2, sp, #0x60            ; 020AF63C 60208de2
.loc_020AF640:
	add      r0, r3, #1               ; 020AF640 010083e2
	lsl      r0, r0, #0x10            ; 020AF644 0008a0e1
	add      r1, r2, r3, lsl #1       ; 020AF648 831082e0
	asr      r3, r0, #0x10            ; 020AF64C 4038a0e1
	strh     r5, [r1, #0x18]          ; 020AF650 b851c1e1
	cmp      r3, #0xe                 ; 020AF654 0e0053e3
	blt      .loc_020AF640            ; 020AF658 f8ffffba
	mov      r4, #0                   ; 020AF65C 0040a0e3
	add      r2, sp, #0x60            ; 020AF660 60208de2
.loc_020AF664:
	add      r0, r5, #1               ; 020AF664 010085e2
	lsl      r0, r0, #0x10            ; 020AF668 0008a0e1
	add      r1, r2, r5, lsl #1       ; 020AF66C 851082e0
	asr      r5, r0, #0x10            ; 020AF670 4058a0e1
	strh     r4, [r1, #0x34]          ; 020AF674 b443c1e1
	cmp      r5, #0xe                 ; 020AF678 0e0055e3
	blt      .loc_020AF664            ; 020AF67C f8ffffba
	ldr      r3, [pc, #0x5c]          ; 020AF680 5c309fe5
	add      r5, sp, #0x60            ; 020AF684 60508de2
.loc_020AF688:
	add      r1, r3, r4, lsl #1       ; 020AF688 841083e0
	add      r0, r4, #1               ; 020AF68C 010084e2
	ldrh     r2, [r1, #0x40]          ; 020AF690 b024d1e1
	add      r1, r5, r4, lsl #1       ; 020AF694 841085e0
	lsl      r0, r0, #0x10            ; 020AF698 0008a0e1
	asr      r4, r0, #0x10            ; 020AF69C 4048a0e1
	strh     r2, [r1, #0x50]          ; 020AF6A0 b025c1e1
	cmp      r4, #0xe                 ; 020AF6A4 0e0054e3
	blt      .loc_020AF688            ; 020AF6A8 f6ffffba
	ldr      r0, [pc, #0x34]          ; 020AF6AC 34009fe5
	sub      r4, sp, #0x10            ; 020AF6B0 10404de2
	mov      lr, r4                   ; 020AF6B4 04e0a0e1
	str      r0, [sp, #0xcc]          ; 020AF6B8 cc008de5
	mov      ip, #7                   ; 020AF6BC 07c0a0e3
.loc_020AF6C0:
	ldm      r5!, {r0, r1, r2, r3}    ; 020AF6C0 0f00b5e8
	stm      lr!, {r0, r1, r2, r3}    ; 020AF6C4 0f00aee8
	subs     ip, ip, #1               ; 020AF6C8 01c05ce2
	bne      .loc_020AF6C0            ; 020AF6CC fbffff1a
	ldm      r4, {r0, r1, r2, r3}     ; 020AF6D0 0f0094e8
	bl       Sub_020B6F9C             ; 020AF6D4 301e00eb
	bl       Sub_020B6F64             ; 020AF6D8 211e00eb
	add      sp, sp, #0xd0            ; 020AF6DC d0d08de2
	pop      {r3, r4, r5, pc}         ; 020AF6E0 3880bde8
	.word    0x0223A76C          ; 020AF6E4
	.word    0x0223A77C          ; 020AF6E8


PasswordSub_020AF6EC::
; General logic (not yet identified)
; arm at 0x020AF6EC, 0x58 bytes
; calls: TaskFindById, TaskDelete
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AF6EC 08402de9
	ldr      r0, [pc, #0x44]          ; 020AF6F0 44009fe5
	mov      r2, #0                   ; 020AF6F4 0020a0e3
	ldr      r1, [r0]                 ; 020AF6F8 001090e5
	tst      r1, #1                   ; 020AF6FC 010011e3
	beq      .loc_020AF720            ; 020AF700 0600000a
	ldrsh    r1, [r0, #0xc]           ; 020AF704 fc10d0e1
	sub      r1, r1, #1               ; 020AF708 011041e2
	strh     r1, [r0, #0xc]           ; 020AF70C bc10c0e1
	ldrsh    r1, [r0, #0xc]           ; 020AF710 fc10d0e1
	cmp      r1, #0                   ; 020AF714 000051e3
	strhle   r2, [r0, #0xc]           ; 020AF718 bc20c0d1
	movle    r2, #1                   ; 020AF71C 0120a0d3
.loc_020AF720:
	cmp      r2, #1                   ; 020AF720 010052e3
	popne    {r3, pc}                 ; 020AF724 0880bd18
	ldr      r0, [pc, #0x10]          ; 020AF728 10009fe5
	ldr      r0, [r0]                 ; 020AF72C 000090e5
	bl       TaskFindById             ; 020AF730 8926ffeb
	bl       TaskDelete               ; 020AF734 7726ffeb
	pop      {r3, pc}                 ; 020AF738 0880bde8
	.word    0x0223A76C          ; 020AF73C
	.word    0x0223A768          ; 020AF740


PasswordSub_020AF744::
; General logic (not yet identified)
; arm at 0x020AF744, 0x104 bytes
; calls: MsgGetString, MsgWindowOpen
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020AF744 30402de9
	sub      sp, sp, #0x5c            ; 020AF748 5cd04de2
	ldr      r5, [pc, #0xec]          ; 020AF74C ec509fe5
	movs     r4, r0                   ; 020AF750 0040b0e1
	ldr      r0, [r5, #0x2c]          ; 020AF754 2c0095e5
	mvn      r1, #0                   ; 020AF758 0010e0e3
	str      r0, [sp, #0x10]          ; 020AF75C 10008de5
	ldr      r2, [r5, #0x30]          ; 020AF760 302095e5
	ldr      r0, [pc, #0xd8]          ; 020AF764 d8009fe5
	str      r2, [sp, #0x14]          ; 020AF768 14208de5
	str      r1, [sp, #0x18]          ; 020AF76C 18108de5
	ldr      ip, [r5, #0x38]          ; 020AF770 38c095e5
	mov      r2, #1                   ; 020AF774 0120a0e3
	add      r3, ip, #1               ; 020AF778 01308ce2
	add      r1, ip, #2               ; 020AF77C 02108ce2
	strb     ip, [sp, #0x1c]          ; 020AF780 1cc0cde5
	strb     r3, [sp, #0x1d]          ; 020AF784 1d30cde5
	strb     r1, [sp, #0x1e]          ; 020AF788 1e10cde5
	str      r2, [sp, #0x24]          ; 020AF78C 24208de5
	str      r0, [sp, #0x34]          ; 020AF790 34008de5
	bne      .loc_020AF7A8            ; 020AF794 0300001a
	ldrsh    r0, [r5, #8]             ; 020AF798 f800d5e1
	mov      r2, #0x10                ; 020AF79C 1020a0e3
	mov      r1, #5                   ; 020AF7A0 0510a0e3
	b        .loc_020AF7BC            ; 020AF7A4 040000ea
.loc_020AF7A8:
	cmp      r4, #1                   ; 020AF7A8 010054e3
	bne      .loc_020AF7D8            ; 020AF7AC 0900001a
	ldrsh    r0, [r5, #8]             ; 020AF7B0 f800d5e1
	mov      r2, #0x10                ; 020AF7B4 1020a0e3
	mov      r1, #6                   ; 020AF7B8 0610a0e3
.loc_020AF7BC:
	str      r2, [sp, #0x38]          ; 020AF7BC 38208de5
	bl       MsgGetString             ; 020AF7C0 29d8ffeb
	str      r0, [sp]                 ; 020AF7C4 00008de5
	add      r0, sp, #0x10            ; 020AF7C8 10008de2
	add      r2, sp, #0               ; 020AF7CC 00208de2
	mov      r1, #0                   ; 020AF7D0 0010a0e3
	b        .loc_020AF820            ; 020AF7D4 110000ea
.loc_020AF7D8:
	cmp      r4, #2                   ; 020AF7D8 020054e3
	bne      .loc_020AF824            ; 020AF7DC 1000001a
	ldrsh    r0, [r5, #8]             ; 020AF7E0 f800d5e1
	mov      r1, #7                   ; 020AF7E4 0710a0e3
	str      r2, [sp, #0x38]          ; 020AF7E8 38208de5
	bl       MsgGetString             ; 020AF7EC 1ed8ffeb
	str      r0, [sp]                 ; 020AF7F0 00008de5
	ldrsh    r0, [r5, #8]             ; 020AF7F4 f800d5e1
	mov      r1, #8                   ; 020AF7F8 0810a0e3
	bl       MsgGetString             ; 020AF7FC 1ad8ffeb
	str      r0, [sp, #4]             ; 020AF800 04008de5
	ldrsh    r0, [r5, #8]             ; 020AF804 f800d5e1
	mov      r1, #9                   ; 020AF808 0910a0e3
	bl       MsgGetString             ; 020AF80C 16d8ffeb
	str      r0, [sp, #8]             ; 020AF810 08008de5
	ldr      r1, [sp]                 ; 020AF814 00109de5
	add      r0, sp, #0x10            ; 020AF818 10008de2
	add      r2, sp, #4               ; 020AF81C 04208de2
.loc_020AF820:
	bl       MsgWindowOpen            ; 020AF820 a6a5ffeb
.loc_020AF824:
	ldr      r0, [pc, #0x14]          ; 020AF824 14009fe5
	ldr      r1, [r0]                 ; 020AF828 001090e5
	orr      r1, r1, #2               ; 020AF82C 021081e3
	str      r1, [r0]                 ; 020AF830 001080e5
	strh     r4, [r0, #0xa]           ; 020AF834 ba40c0e1
	add      sp, sp, #0x5c            ; 020AF838 5cd08de2
	pop      {r4, r5, pc}             ; 020AF83C 3080bde8
	.word    0x0223A76C          ; 020AF840
	.word    0x0223A770          ; 020AF844


PasswordSub_020AF848::
; General logic (not yet identified)
; arm at 0x020AF848, 0x8C bytes
; calls: MsgWindowIsClosed, PasswordSub_020AF744, PasswordSub_020AF5E4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020AF848 10402de9
	ldr      r4, [pc, #0x7c]          ; 020AF84C 7c409fe5
	ldr      r0, [r4]                 ; 020AF850 000094e5
	tst      r0, #2                   ; 020AF854 020010e3
	popeq    {r4, pc}                 ; 020AF858 1080bd08
	bl       MsgWindowIsClosed        ; 020AF85C c1acffeb
	cmp      r0, #1                   ; 020AF860 010050e3
	popne    {r4, pc}                 ; 020AF864 1080bd18
	ldr      r0, [r4]                 ; 020AF868 000094e5
	bic      r1, r0, #2               ; 020AF86C 0210c0e3
	str      r1, [r4]                 ; 020AF870 001084e5
	ldrsh    r0, [r4, #0xa]           ; 020AF874 fa00d4e1
	cmp      r0, #0                   ; 020AF878 000050e3
	orreq    r0, r1, #1               ; 020AF87C 01008103
	streq    r0, [r4]                 ; 020AF880 00008405
	moveq    r0, #1                   ; 020AF884 0100a003
	strheq   r0, [r4, #0xc]           ; 020AF888 bc00c401
	popeq    {r4, pc}                 ; 020AF88C 1080bd08
	cmp      r0, #1                   ; 020AF890 010050e3
	bne      .loc_020AF8A4            ; 020AF894 0200001a
	mov      r0, #2                   ; 020AF898 0200a0e3
	bl       PasswordSub_020AF744     ; 020AF89C a8ffffeb
	pop      {r4, pc}                 ; 020AF8A0 1080bde8
.loc_020AF8A4:
	cmp      r0, #2                   ; 020AF8A4 020050e3
	popne    {r4, pc}                 ; 020AF8A8 1080bd18
	ldr      r0, [r4, #4]             ; 020AF8AC 040094e5
	cmp      r0, #0                   ; 020AF8B0 000050e3
	orreq    r0, r1, #1               ; 020AF8B4 01008103
	streq    r0, [r4]                 ; 020AF8B8 00008405
	moveq    r0, #1                   ; 020AF8BC 0100a003
	strheq   r0, [r4, #0xc]           ; 020AF8C0 bc00c401
	popeq    {r4, pc}                 ; 020AF8C4 1080bd08
	bl       PasswordSub_020AF5E4     ; 020AF8C8 45ffffeb
	pop      {r4, pc}                 ; 020AF8CC 1080bde8
	.word    0x0223A76C          ; 020AF8D0


PasswordFind::
; Contains a loop
; arm at 0x020AF8D4, 0xE4 bytes
; calls: Thunk_020AF494
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020AF8D4 f0472de9
	mov      r5, r1                   ; 020AF8D8 0150a0e1
	bl       Thunk_020AF494           ; 020AF8DC ecfeffeb
	mov      ip, #0                   ; 020AF8E0 00c0a0e3
.loc_020AF8E4:
	ldrb     r1, [r0, ip]             ; 020AF8E4 0c10d0e7
	cmp      r1, #0                   ; 020AF8E8 000051e3
	beq      .loc_020AF904            ; 020AF8EC 0400000a
	add      r1, ip, #1               ; 020AF8F0 01108ce2
	lsl      r1, r1, #0x10            ; 020AF8F4 0118a0e1
	asr      ip, r1, #0x10            ; 020AF8F8 41c8a0e1
	cmp      ip, #0x10                ; 020AF8FC 10005ce3
	blt      .loc_020AF8E4            ; 020AF900 f7ffffba
.loc_020AF904:
	mov      r4, #0                   ; 020AF904 0040a0e3
	; ptr 0x02159544
	ldr      r3, [pc, #0xa4]          ; 020AF908 a4309fe5
	mov      r7, #1                   ; 020AF90C 0170a0e3
	mov      r1, r4                   ; 020AF910 0410a0e1
	mov      r2, r4                   ; 020AF914 0420a0e1
.loc_020AF918:
	ldr      lr, [r3, r4, lsl #2]     ; 020AF918 04e193e7
	mov      r8, r2                   ; 020AF91C 0280a0e1
.loc_020AF920:
	ldrb     r6, [lr, r8]             ; 020AF920 0860dee7
	cmp      r6, #0                   ; 020AF924 000056e3
	beq      .loc_020AF940            ; 020AF928 0400000a
	add      r6, r8, #1               ; 020AF92C 016088e2
	lsl      r6, r6, #0x10            ; 020AF930 0668a0e1
	asr      r8, r6, #0x10            ; 020AF934 4688a0e1
	cmp      r8, #0x10                ; 020AF938 100058e3
	blt      .loc_020AF920            ; 020AF93C f7ffffba
.loc_020AF940:
	cmp      ip, r8                   ; 020AF940 08005ce1
	bne      .loc_020AF990            ; 020AF944 1100001a
	mov      sb, r1                   ; 020AF948 0190a0e1
	mov      sl, r1                   ; 020AF94C 01a0a0e1
	cmp      ip, #0                   ; 020AF950 00005ce3
	ble      .loc_020AF980            ; 020AF954 090000da
.loc_020AF958:
	ldrb     r8, [r0, sl]             ; 020AF958 0a80d0e7
	ldrb     r6, [lr, sl]             ; 020AF95C 0a60dee7
	cmp      r8, r6                   ; 020AF960 060058e1
	movne    sb, r7                   ; 020AF964 0790a011
	bne      .loc_020AF980            ; 020AF968 0400001a
	add      r6, sl, #1               ; 020AF96C 01608ae2
	lsl      r6, r6, #0x10            ; 020AF970 0668a0e1
	cmp      ip, r6, asr #16          ; 020AF974 46085ce1
	asr      sl, r6, #0x10            ; 020AF978 46a8a0e1
	bgt      .loc_020AF958            ; 020AF97C f5ffffca
.loc_020AF980:
	cmp      sb, #0                   ; 020AF980 000059e3
	streq    r4, [r5]                 ; 020AF984 00408505
	moveq    r0, #1                   ; 020AF988 0100a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020AF98C f087bd08
.loc_020AF990:
	add      r4, r4, #1               ; 020AF990 014084e2
	lsl      r4, r4, #0x10            ; 020AF994 0448a0e1
	asr      r4, r4, #0x10            ; 020AF998 4448a0e1
	cmp      r4, #4                   ; 020AF99C 040054e3
	blt      .loc_020AF918            ; 020AF9A0 dcffffba
	mvn      r0, #0                   ; 020AF9A4 0000e0e3
	str      r0, [r5]                 ; 020AF9A8 000085e5
	mov      r0, #1                   ; 020AF9AC 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020AF9B0 f087bde8
	.word    0x02159544          ; 020AF9B4


PartyInit::
; Uses multiply instructions
; Contains a loop
; arm at 0x020AF9B8, 0xF4 bytes
; calls: MiCpuFill8, Sub_0200747C, Sub_0200F054
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AF9B8 70402de9
	sub      sp, sp, #0x18            ; 020AF9BC 18d04de2
	mov      r4, #0                   ; 020AF9C0 0040a0e3
	mov      r1, r4                   ; 020AF9C4 0410a0e1
	mov      r2, #0xb4                ; 020AF9C8 b420a0e3
	mov      r5, r0                   ; 020AF9CC 0050a0e1
	bl       MiCpuFill8               ; 020AF9D0 6c61fdeb
	add      r0, sp, #4               ; 020AF9D4 04008de2
	bl       Sub_0200747C             ; 020AF9D8 a75efdeb
	add      r0, sp, #0xc             ; 020AF9DC 0c008de2
	bl       Sub_0200F054             ; 020AF9E0 9b7dfdeb
	ldr      r1, [sp, #0x10]          ; 020AF9E4 10109de5
	ldr      r0, [sp, #0x14]          ; 020AF9E8 14009de5
	ldrb     ip, [sp, #7]             ; 020AF9EC 07c0dde5
	ldrb     r3, [sp, #8]             ; 020AF9F0 0830dde5
	ldrb     r2, [sp, #9]             ; 020AF9F4 0920dde5
	add      r1, r1, #1               ; 020AF9F8 011081e2
	add      r0, r0, #1               ; 020AF9FC 010080e2
	mul      r0, r1, r0               ; 020AFA00 910000e0
	mov      lr, r4                   ; 020AFA04 04e0a0e1
	strb     ip, [sp]                 ; 020AFA08 00c0cde5
	strb     r3, [sp, #1]             ; 020AFA0C 0130cde5
	strb     r2, [sp, #2]             ; 020AFA10 0220cde5
	strb     r0, [sp, #3]             ; 020AFA14 0300cde5
	add      r1, sp, #0               ; 020AFA18 00108de2
.loc_020AFA1C:
	ldrb     r0, [r1, lr]             ; 020AFA1C 0e00d1e7
	add      lr, lr, #1               ; 020AFA20 01e08ee2
	cmp      lr, #4                   ; 020AFA24 04005ee3
	add      r4, r0, r4, lsl #8       ; 020AFA28 044480e0
	blt      .loc_020AFA1C            ; 020AFA2C faffffba
	mov      r6, #0                   ; 020AFA30 0060a0e3
	mov      r1, r6                   ; 020AFA34 0610a0e1
	add      r0, r5, #8               ; 020AFA38 080085e2
	mov      r2, #0x12                ; 020AFA3C 1220a0e3
	stm      r5, {r4, r6}             ; 020AFA40 500085e8
	bl       MiCpuFill8               ; 020AFA44 4f61fdeb
	mov      r2, r6                   ; 020AFA48 0620a0e1
.loc_020AFA4C:
	add      r0, r5, r6, lsl #3       ; 020AFA4C 860185e0
	str      r2, [r0, #0x1c]          ; 020AFA50 1c2080e5
	add      r6, r6, #1               ; 020AFA54 016086e2
	str      r2, [r0, #0x20]          ; 020AFA58 202080e5
	cmp      r6, #8                   ; 020AFA5C 080056e3
	blt      .loc_020AFA4C            ; 020AFA60 f9ffffba
	strh     r2, [r5, #0x5c]          ; 020AFA64 bc25c5e1
	strh     r2, [r5, #0x5e]          ; 020AFA68 be25c5e1
	str      r2, [r5, #0x60]          ; 020AFA6C 602085e5
	str      r2, [r5, #0x68]          ; 020AFA70 682085e5
	str      r2, [r5, #0x6c]          ; 020AFA74 6c2085e5
	strb     r2, [r5, #0x70]          ; 020AFA78 7020c5e5
	strh     r2, [r5, #0x72]          ; 020AFA7C b227c5e1
	strh     r2, [r5, #0x74]          ; 020AFA80 b427c5e1
	strh     r2, [r5, #0x76]          ; 020AFA84 b627c5e1
	strh     r2, [r5, #0x78]          ; 020AFA88 b827c5e1
	strh     r2, [r5, #0x7a]          ; 020AFA8C ba27c5e1
	strh     r2, [r5, #0x7c]          ; 020AFA90 bc27c5e1
	strh     r2, [r5, #0x84]          ; 020AFA94 b428c5e1
	strh     r2, [r5, #0x86]          ; 020AFA98 b628c5e1
	strh     r2, [r5, #0x88]          ; 020AFA9C b828c5e1
	mov      r0, #1                   ; 020AFAA0 0100a0e3
	add      sp, sp, #0x18            ; 020AFAA4 18d08de2
	pop      {r4, r5, r6, pc}         ; 020AFAA8 7080bde8


PartySub_020AFAAC::
; Leaf function (calls nothing)
; arm at 0x020AFAAC, 0x1C bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #8                   ; 020AFAAC 080051e3
	movhs    r0, #0                   ; 020AFAB0 0000a023
	addlo    r0, r0, r1, lsl #3       ; 020AFAB4 81018030
	strlo    r2, [r0, #0x1c]          ; 020AFAB8 1c208035
	strlo    r3, [r0, #0x20]          ; 020AFABC 20308035
	movlo    r0, #1                   ; 020AFAC0 0100a033
	bx       lr                       ; 020AFAC4 1eff2fe1


PartySub_020AFAC8::
; Leaf function (calls nothing)
; arm at 0x020AFAC8, 0x20 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #8                   ; 020AFAC8 080051e3
	movhs    r0, #0                   ; 020AFACC 0000a023
	addlo    r0, r0, r1, lsl #3       ; 020AFAD0 81018030
	movlo    r2, #0                   ; 020AFAD4 0020a033
	strlo    r2, [r0, #0x1c]          ; 020AFAD8 1c208035
	strlo    r2, [r0, #0x20]          ; 020AFADC 20208035
	movlo    r0, #1                   ; 020AFAE0 0100a033
	bx       lr                       ; 020AFAE4 1eff2fe1


DigimonSub_020AFAE8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020AFAE8, 0xE0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AFAE8 70402de9
	mov      ip, #0                   ; 020AFAEC 00c0a0e3
	add      r6, r0, #0x1c            ; 020AFAF0 1c6080e2
	mov      r5, ip                   ; 020AFAF4 0c50a0e1
.loc_020AFAF8:
	add      r0, r6, r5, lsl #3       ; 020AFAF8 850186e0
	ldm      r0, {r4, lr}             ; 020AFAFC 104090e8
	cmp      r2, lr                   ; 020AFB00 0e0052e1
	cmpeq    r1, r4                   ; 020AFB04 04005101
	streq    ip, [r0]                 ; 020AFB08 00c08005
	streq    ip, [r0, #4]             ; 020AFB0C 04c08005
	beq      .loc_020AFB20            ; 020AFB10 0200000a
	add      r5, r5, #1               ; 020AFB14 015085e2
	cmp      r5, #8                   ; 020AFB18 080055e3
	blt      .loc_020AFAF8            ; 020AFB1C f5ffffba
.loc_020AFB20:
	cmp      r5, #8                   ; 020AFB20 080055e3
	moveq    r0, #0                   ; 020AFB24 0000a003
	popeq    {r4, r5, r6, pc}         ; 020AFB28 7080bd08
	cmp      r3, #0                   ; 020AFB2C 000053e3
	moveq    r0, #1                   ; 020AFB30 0100a003
	popeq    {r4, r5, r6, pc}         ; 020AFB34 7080bd08
	cmp      r5, #5                   ; 020AFB38 050055e3
	bge      .loc_020AFBC0            ; 020AFB3C 1f0000aa
	mov      r2, #0                   ; 020AFB40 0020a0e3
	mvn      r4, #0                   ; 020AFB44 0040e0e3
	mov      r3, r2                   ; 020AFB48 0230a0e1
	mov      r0, r4                   ; 020AFB4C 0400a0e1
.loc_020AFB50:
	add      r1, r6, r2, lsl #3       ; 020AFB50 821186e0
	ldr      r5, [r1, #4]             ; 020AFB54 045091e5
	ldr      lr, [r1]                 ; 020AFB58 00e091e5
	cmp      r5, #0                   ; 020AFB5C 000055e3
	cmpeq    lr, #0                   ; 020AFB60 00005e03
	cmpeq    r4, r0                   ; 020AFB64 00005401
	moveq    r4, r2                   ; 020AFB68 0240a001
	cmp      r5, #0                   ; 020AFB6C 000055e3
	cmpeq    lr, #0                   ; 020AFB70 00005e03
	add      r2, r2, #1               ; 020AFB74 012082e2
	addne    r3, r3, #1               ; 020AFB78 01308312
	cmp      r2, #5                   ; 020AFB7C 050052e3
	blt      .loc_020AFB50            ; 020AFB80 f2ffffba
	cmp      r3, #3                   ; 020AFB84 030053e3
	bge      .loc_020AFBC0            ; 020AFB88 0c0000aa
	mov      r0, #5                   ; 020AFB8C 0500a0e3
.loc_020AFB90:
	add      r1, r6, r0, lsl #3       ; 020AFB90 801186e0
	ldm      r1, {r2, r3}             ; 020AFB94 0c0091e8
	cmp      r3, #0                   ; 020AFB98 000053e3
	cmpeq    r2, #0                   ; 020AFB9C 00005203
	addne    r0, r6, r4, lsl #3       ; 020AFBA0 84018610
	stmne    r0, {r2, r3}             ; 020AFBA4 0c008018
	strne    ip, [r1]                 ; 020AFBA8 00c08115
	strne    ip, [r1, #4]             ; 020AFBAC 04c08115
	bne      .loc_020AFBC0            ; 020AFBB0 0200001a
	add      r0, r0, #1               ; 020AFBB4 010080e2
	cmp      r0, #8                   ; 020AFBB8 080050e3
	blt      .loc_020AFB90            ; 020AFBBC f3ffffba
.loc_020AFBC0:
	mov      r0, #1                   ; 020AFBC0 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020AFBC4 7080bde8


PartySub_020AFBC8::
; Leaf function (calls nothing)
; arm at 0x020AFBC8, 0x1C bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #8                   ; 020AFBC8 080051e3
	movhs    r0, #0                   ; 020AFBCC 0000a023
	movhs    r1, r0                   ; 020AFBD0 0010a021
	addlo    r1, r0, r1, lsl #3       ; 020AFBD4 81118030
	ldrlo    r0, [r1, #0x1c]          ; 020AFBD8 1c009135
	ldrlo    r1, [r1, #0x20]          ; 020AFBDC 20109135
	bx       lr                       ; 020AFBE0 1eff2fe1


Strlen_020AFBE4::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020AFBE4, 0x70 bytes, class: strlen
; called from 0 known site(s)
	.arm
	cmp      r1, #0                   ; 020AFBE4 000051e3
	bge      .loc_020AFC20            ; 020AFBE8 0c0000aa
	mov      r3, #0                   ; 020AFBEC 0030a0e3
.loc_020AFBF0:
	add      r2, r0, r3, lsl #3       ; 020AFBF0 832180e0
	ldr      r1, [r2, #0x20]          ; 020AFBF4 201092e5
	ldr      r2, [r2, #0x1c]          ; 020AFBF8 1c2092e5
	cmp      r1, #0                   ; 020AFBFC 000051e3
	cmpeq    r2, #0                   ; 020AFC00 00005203
	movne    r0, r3                   ; 020AFC04 0300a011
	bxne     lr                       ; 020AFC08 1eff2f11
	add      r3, r3, #1               ; 020AFC0C 013083e2
	cmp      r3, #8                   ; 020AFC10 080053e3
	blt      .loc_020AFBF0            ; 020AFC14 f5ffffba
	mvn      r0, #0                   ; 020AFC18 0000e0e3
	bx       lr                       ; 020AFC1C 1eff2fe1
.loc_020AFC20:
	add      r3, r1, #1               ; 020AFC20 013081e2
.loc_020AFC24:
	cmp      r3, #8                   ; 020AFC24 080053e3
	mvnge    r0, #0                   ; 020AFC28 0000e0a3
	bxge     lr                       ; 020AFC2C 1eff2fa1
	add      r2, r0, r3, lsl #3       ; 020AFC30 832180e0
	ldr      r1, [r2, #0x20]          ; 020AFC34 201092e5
	ldr      r2, [r2, #0x1c]          ; 020AFC38 1c2092e5
	cmp      r1, #0                   ; 020AFC3C 000051e3
	cmpeq    r2, #0                   ; 020AFC40 00005203
	addeq    r3, r3, #1               ; 020AFC44 01308302
	beq      .loc_020AFC24            ; 020AFC48 f5ffff0a
	mov      r0, r3                   ; 020AFC4C 0300a0e1
	bx       lr                       ; 020AFC50 1eff2fe1


Memcpy_020AFC54::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020AFC54, 0x3C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020AFC54 08402de9
	mov      lr, #0                   ; 020AFC58 00e0a0e3
.loc_020AFC5C:
	add      ip, r0, lr, lsl #3       ; 020AFC5C 8ec180e0
	ldr      r3, [ip, #0x20]          ; 020AFC60 20309ce5
	ldr      ip, [ip, #0x1c]          ; 020AFC64 1cc09ce5
	cmp      r2, r3                   ; 020AFC68 030052e1
	cmpeq    r1, ip                   ; 020AFC6C 0c005101
	beq      .loc_020AFC80            ; 020AFC70 0200000a
	add      lr, lr, #1               ; 020AFC74 01e08ee2
	cmp      lr, #8                   ; 020AFC78 08005ee3
	blt      .loc_020AFC5C            ; 020AFC7C f6ffffba
.loc_020AFC80:
	mvn      r0, #0                   ; 020AFC80 0000e0e3
	cmp      lr, #8                   ; 020AFC84 08005ee3
	movne    r0, lr                   ; 020AFC88 0e00a011
	pop      {r3, pc}                 ; 020AFC8C 0880bde8


Sub_020AFC90::
; Leaf function (calls nothing)
; arm at 0x020AFC90, 0x58 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020AFC90 10402de9
	cmp      r1, #8                   ; 020AFC94 080051e3
	movhs    r0, #0                   ; 020AFC98 0000a023
	pophs    {r4, pc}                 ; 020AFC9C 1080bd28
	cmp      r2, #8                   ; 020AFCA0 080052e3
	movhs    r0, #0                   ; 020AFCA4 0000a023
	pophs    {r4, pc}                 ; 020AFCA8 1080bd28
	cmp      r1, r2                   ; 020AFCAC 020051e1
	moveq    r0, #1                   ; 020AFCB0 0100a003
	popeq    {r4, pc}                 ; 020AFCB4 1080bd08
	add      r3, r0, r1, lsl #3       ; 020AFCB8 813180e0
	add      ip, r0, r2, lsl #3       ; 020AFCBC 82c180e0
	add      r1, ip, #0x1c            ; 020AFCC0 1c108ce2
	ldr      lr, [r3, #0x1c]          ; 020AFCC4 1ce093e5
	ldr      r4, [r3, #0x20]          ; 020AFCC8 204093e5
	add      r0, r3, #0x1c            ; 020AFCCC 1c0083e2
	ldm      r1, {r2, r3}             ; 020AFCD0 0c0091e8
	stm      r0, {r2, r3}             ; 020AFCD4 0c0080e8
	str      lr, [ip, #0x1c]          ; 020AFCD8 1ce08ce5
	str      r4, [ip, #0x20]          ; 020AFCDC 20408ce5
	mov      r0, #1                   ; 020AFCE0 0100a0e3
	pop      {r4, pc}                 ; 020AFCE4 1080bde8


Sub_020AFCE8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020AFCE8, 0xD0 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AFCE8 38402de9
	mov      lr, #0                   ; 020AFCEC 00e0a0e3
	mov      r4, lr                   ; 020AFCF0 0e40a0e1
	mov      r5, lr                   ; 020AFCF4 0e50a0e1
.loc_020AFCF8:
	add      ip, r0, r5, lsl #3       ; 020AFCF8 85c180e0
	ldr      r3, [ip, #0x20]          ; 020AFCFC 20309ce5
	ldr      ip, [ip, #0x1c]          ; 020AFD00 1cc09ce5
	cmp      r3, #0                   ; 020AFD04 000053e3
	cmpeq    ip, #0                   ; 020AFD08 00005c03
	beq      .loc_020AFD1C            ; 020AFD0C 0200000a
	cmp      r5, #5                   ; 020AFD10 050055e3
	addlt    lr, lr, #1               ; 020AFD14 01e08eb2
	addge    r4, r4, #1               ; 020AFD18 014084a2
.loc_020AFD1C:
	add      r5, r5, #1               ; 020AFD1C 015085e2
	cmp      r5, #8                   ; 020AFD20 080055e3
	blt      .loc_020AFCF8            ; 020AFD24 f3ffffba
	add      r3, lr, r4               ; 020AFD28 04308ee0
	cmp      r3, #6                   ; 020AFD2C 060053e3
	movge    r0, #0                   ; 020AFD30 0000a0a3
	popge    {r3, r4, r5, pc}         ; 020AFD34 3880bda8
	cmp      lr, #3                   ; 020AFD38 03005ee3
	bge      .loc_020AFD74            ; 020AFD3C 0c0000aa
	mov      r5, #0                   ; 020AFD40 0050a0e3
.loc_020AFD44:
	add      lr, r0, r5, lsl #3       ; 020AFD44 85e180e0
	ldr      r3, [lr, #0x20]          ; 020AFD48 20309ee5
	ldr      ip, [lr, #0x1c]          ; 020AFD4C 1cc09ee5
	cmp      r3, #0                   ; 020AFD50 000053e3
	cmpeq    ip, #0                   ; 020AFD54 00005c03
	streq    r1, [lr, #0x1c]          ; 020AFD58 1c108e05
	streq    r2, [lr, #0x20]          ; 020AFD5C 20208e05
	moveq    r0, #1                   ; 020AFD60 0100a003
	popeq    {r3, r4, r5, pc}         ; 020AFD64 3880bd08
	add      r5, r5, #1               ; 020AFD68 015085e2
	cmp      r5, #5                   ; 020AFD6C 050055e3
	blt      .loc_020AFD44            ; 020AFD70 f3ffffba
.loc_020AFD74:
	cmp      r4, #3                   ; 020AFD74 030054e3
	bge      .loc_020AFDB0            ; 020AFD78 0c0000aa
	mov      r4, #5                   ; 020AFD7C 0540a0e3
.loc_020AFD80:
	add      lr, r0, r4, lsl #3       ; 020AFD80 84e180e0
	ldr      r3, [lr, #0x20]          ; 020AFD84 20309ee5
	ldr      ip, [lr, #0x1c]          ; 020AFD88 1cc09ee5
	cmp      r3, #0                   ; 020AFD8C 000053e3
	cmpeq    ip, #0                   ; 020AFD90 00005c03
	streq    r1, [lr, #0x1c]          ; 020AFD94 1c108e05
	streq    r2, [lr, #0x20]          ; 020AFD98 20208e05
	moveq    r0, #1                   ; 020AFD9C 0100a003
	popeq    {r3, r4, r5, pc}         ; 020AFDA0 3880bd08
	add      r4, r4, #1               ; 020AFDA4 014084e2
	cmp      r4, #8                   ; 020AFDA8 080054e3
	blt      .loc_020AFD80            ; 020AFDAC f3ffffba
.loc_020AFDB0:
	mov      r0, #0                   ; 020AFDB0 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020AFDB4 3880bde8


Thunk_020AFDB8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AFDB8, 0x50 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020AFDB8 04c09fe5
	mov      r3, #1                   ; 020AFDBC 0130a0e3
	bx       ip                       ; 020AFDC0 1cff2fe1
	; func pointer -> DigimonSub_020AFAE8
	.word    0x020AFAE8          ; 020AFDC4
	.word    0xE3510000          ; 020AFDC8
	.word    0x01D007B4          ; 020AFDCC
	.word    0x012FFF1E          ; 020AFDD0
	.word    0xE3510001          ; 020AFDD4
	.word    0x01D007B6          ; 020AFDD8
	.word    0x012FFF1E          ; 020AFDDC
	.word    0xE3510002          ; 020AFDE0
	.word    0x01D007B8          ; 020AFDE4
	.word    0x012FFF1E          ; 020AFDE8
	.word    0xE3510003          ; 020AFDEC
	.word    0x01D007BA          ; 020AFDF0
	.word    0x012FFF1E          ; 020AFDF4
	.word    0xE3510004          ; 020AFDF8
	.word    0x01D007BC          ; 020AFDFC
	.word    0x13A00000          ; 020AFE00
	.word    0xE12FFF1E          ; 020AFE04


Sub_020AFE08::
; Leaf function (calls nothing)
; arm at 0x020AFE08, 0xC0 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020AFE08 08402de9
	cmp      r1, #0                   ; 020AFE0C 000051e3
	mov      r3, #0                   ; 020AFE10 0030a0e3
	moveq    ip, r3                   ; 020AFE14 03c0a001
	ldreq    lr, [pc, #0x7c]          ; 020AFE18 7ce09f05
	addeq    r3, r0, #0x74            ; 020AFE1C 74308002
	cmp      r1, #1                   ; 020AFE20 010051e3
	ldreq    lr, [pc, #0x70]          ; 020AFE24 70e09f05
	addeq    r3, r0, #0x76            ; 020AFE28 76308002
	moveq    ip, #0                   ; 020AFE2C 00c0a003
	cmp      r1, #2                   ; 020AFE30 020051e3
	ldreq    lr, [pc, #0x60]          ; 020AFE34 60e09f05
	addeq    r3, r0, #0x78            ; 020AFE38 78308002
	moveq    ip, #0                   ; 020AFE3C 00c0a003
	cmp      r1, #3                   ; 020AFE40 030051e3
	ldreq    lr, [pc, #0x50]          ; 020AFE44 50e09f05
	addeq    r3, r0, #0x7a            ; 020AFE48 7a308002
	moveq    ip, #0                   ; 020AFE4C 00c0a003
	cmp      r1, #4                   ; 020AFE50 040051e3
	addeq    r3, r0, #0x7c            ; 020AFE54 7c308002
	ldreq    lr, [pc, #0x3c]          ; 020AFE58 3ce09f05
	moveq    ip, #0                   ; 020AFE5C 00c0a003
	cmp      r3, #0                   ; 020AFE60 000053e3
	moveq    r0, #0                   ; 020AFE64 0000a003
	popeq    {r3, pc}                 ; 020AFE68 0880bd08
	ldrh     r1, [r3]                 ; 020AFE6C b010d3e1
	add      r0, r1, r2               ; 020AFE70 020081e0
	cmp      r0, ip                   ; 020AFE74 0c0050e1
	strhlt   ip, [r3]                 ; 020AFE78 b0c0c3b1
	blt      .loc_020AFE94            ; 020AFE7C 040000ba
	cmp      r0, lr                   ; 020AFE80 0e0050e1
	lslle    r0, r2, #0x10            ; 020AFE84 0208a0d1
	strhgt   lr, [r3]                 ; 020AFE88 b0e0c3c1
	addle    r0, r1, r0, lsr #16      ; 020AFE8C 200881d0
	strhle   r0, [r3]                 ; 020AFE90 b000c3d1
.loc_020AFE94:
	ldrh     r0, [r3]                 ; 020AFE94 b000d3e1
	pop      {r3, pc}                 ; 020AFE98 0880bde8
	.word    0x000003E7          ; 020AFE9C
	.word    0xE3510000          ; 020AFEA0
	.word    0x01D008B4          ; 020AFEA4
	.word    0x012FFF1E          ; 020AFEA8
	.word    0xE3510001          ; 020AFEAC
	.word    0x01D008B6          ; 020AFEB0
	.word    0x012FFF1E          ; 020AFEB4
	.word    0xE3510002          ; 020AFEB8
	.word    0x01D008B8          ; 020AFEBC
	.word    0x13A00000          ; 020AFEC0
	.word    0xE12FFF1E          ; 020AFEC4


Sub_020AFEC8::
; Leaf function (calls nothing)
; arm at 0x020AFEC8, 0x78 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020AFEC8 08402de9
	cmp      r1, #0                   ; 020AFECC 000051e3
	mov      r3, #0                   ; 020AFED0 0030a0e3
	moveq    ip, r3                   ; 020AFED4 03c0a001
	ldreq    lr, [pc, #0x5c]          ; 020AFED8 5ce09f05
	addeq    r3, r0, #0x84            ; 020AFEDC 84308002
	cmp      r1, #1                   ; 020AFEE0 010051e3
	ldreq    lr, [pc, #0x50]          ; 020AFEE4 50e09f05
	addeq    r3, r0, #0x86            ; 020AFEE8 86308002
	moveq    ip, #0                   ; 020AFEEC 00c0a003
	cmp      r1, #2                   ; 020AFEF0 020051e3
	addeq    r3, r0, #0x88            ; 020AFEF4 88308002
	ldreq    lr, [pc, #0x3c]          ; 020AFEF8 3ce09f05
	moveq    ip, #0                   ; 020AFEFC 00c0a003
	cmp      r3, #0                   ; 020AFF00 000053e3
	moveq    r0, #0                   ; 020AFF04 0000a003
	popeq    {r3, pc}                 ; 020AFF08 0880bd08
	ldrh     r1, [r3]                 ; 020AFF0C b010d3e1
	add      r0, r1, r2               ; 020AFF10 020081e0
	cmp      r0, ip                   ; 020AFF14 0c0050e1
	strhlt   ip, [r3]                 ; 020AFF18 b0c0c3b1
	blt      .loc_020AFF34            ; 020AFF1C 040000ba
	cmp      r0, lr                   ; 020AFF20 0e0050e1
	lslle    r0, r2, #0x10            ; 020AFF24 0208a0d1
	strhgt   lr, [r3]                 ; 020AFF28 b0e0c3c1
	addle    r0, r1, r0, lsr #16      ; 020AFF2C 200881d0
	strhle   r0, [r3]                 ; 020AFF30 b000c3d1
.loc_020AFF34:
	ldrh     r0, [r3]                 ; 020AFF34 b000d3e1
	pop      {r3, pc}                 ; 020AFF38 0880bde8
	.word    0x000003E7          ; 020AFF3C


DigimonPoolInit::
; Uses multiply instructions
; Contains a loop
; arm at 0x020AFF40, 0x4C bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020AFF40 f0472de9
	mov      r8, #0                   ; 020AFF44 0080a0e3
	mov      r5, #0x78                ; 020AFF48 7850a0e3
	mov      sl, r0                   ; 020AFF4C 00a0a0e1
	mov      r6, r8                   ; 020AFF50 0860a0e1
	mov      r4, r5                   ; 020AFF54 0540a0e1
.loc_020AFF58:
	mul      r7, r8, r4               ; 020AFF58 980407e0
	add      sb, sl, r7               ; 020AFF5C 07908ae0
	mov      r0, sb                   ; 020AFF60 0900a0e1
	mov      r1, r6                   ; 020AFF64 0610a0e1
	mov      r2, r5                   ; 020AFF68 0520a0e1
	bl       MiCpuFill8               ; 020AFF6C 0560fdeb
	str      r6, [sl, r7]             ; 020AFF70 07608ae7
	add      r8, r8, #1               ; 020AFF74 018088e2
	str      r6, [sb, #4]             ; 020AFF78 046089e5
	cmp      r8, #0x28                ; 020AFF7C 280058e3
	blt      .loc_020AFF58            ; 020AFF80 f4ffffba
	mov      r0, #1                   ; 020AFF84 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020AFF88 f087bde8


DigimonPoolFindFree::
; digimon_pool_find_free: returns the index of the first empty slot (uid == 0)
; of the 40-slot, 0x78-byte-per-record Digimon pool, or -1 when it is full.
; arm at 0x020AFF8C, 0x40 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AFF8C 08402de9
	mov      lr, #0                   ; 020AFF90 00e0a0e3
	mov      r1, #0x78                ; 020AFF94 7810a0e3
.loc_020AFF98:
	mul      r3, lr, r1               ; 020AFF98 9e0103e0
	add      r2, r0, r3               ; 020AFF9C 032080e0
	ldr      r2, [r2, #4]             ; 020AFFA0 042092e5
	ldr      ip, [r0, r3]             ; 020AFFA4 03c090e7
	cmp      r2, #0                   ; 020AFFA8 000052e3
	cmpeq    ip, #0                   ; 020AFFAC 00005c03
	moveq    r0, lr                   ; 020AFFB0 0e00a001
	popeq    {r3, pc}                 ; 020AFFB4 0880bd08
	add      lr, lr, #1               ; 020AFFB8 01e08ee2
	cmp      lr, #0x28                ; 020AFFBC 28005ee3
	blt      .loc_020AFF98            ; 020AFFC0 f4ffffba
	mvn      r0, #0                   ; 020AFFC4 0000e0e3
	pop      {r3, pc}                 ; 020AFFC8 0880bde8


StorageCountUsed::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020AFFCC, 0x40 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020AFFCC 10402de9
	mov      r4, #0                   ; 020AFFD0 0040a0e3
	mov      lr, r4                   ; 020AFFD4 04e0a0e1
	mov      r1, #0x78                ; 020AFFD8 7810a0e3
.loc_020AFFDC:
	mul      r3, lr, r1               ; 020AFFDC 9e0103e0
	add      r2, r0, r3               ; 020AFFE0 032080e0
	ldr      r2, [r2, #4]             ; 020AFFE4 042092e5
	ldr      ip, [r0, r3]             ; 020AFFE8 03c090e7
	cmp      r2, #0                   ; 020AFFEC 000052e3
	cmpeq    ip, #0                   ; 020AFFF0 00005c03
	add      lr, lr, #1               ; 020AFFF4 01e08ee2
	addne    r4, r4, #1               ; 020AFFF8 01408412
	cmp      lr, #0x28                ; 020AFFFC 28005ee3
	blt      .loc_020AFFDC            ; 020B0000 f5ffffba
	mov      r0, r4                   ; 020B0004 0400a0e1
	pop      {r4, pc}                 ; 020B0008 1080bde8


DigimonPoolFindByUid::
; digimon_pool_find_by_uid(pool, uid_lo, uid_hi): linear search of the pool
; for a matching uid.  Returns the slot or -1.
; arm at 0x020B000C, 0x40 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020B000C 10402de9
	mov      r4, #0                   ; 020B0010 0040a0e3
	mov      r3, #0x78                ; 020B0014 7830a0e3
.loc_020B0018:
	mul      lr, r4, r3               ; 020B0018 94030ee0
	add      ip, r0, lr               ; 020B001C 0ec080e0
	ldr      ip, [ip, #4]             ; 020B0020 04c09ce5
	ldr      lr, [r0, lr]             ; 020B0024 0ee090e7
	cmp      r2, ip                   ; 020B0028 0c0052e1
	cmpeq    r1, lr                   ; 020B002C 0e005101
	moveq    r0, r4                   ; 020B0030 0400a001
	popeq    {r4, pc}                 ; 020B0034 1080bd08
	add      r4, r4, #1               ; 020B0038 014084e2
	cmp      r4, #0x28                ; 020B003C 280054e3
	blt      .loc_020B0018            ; 020B0040 f4ffffba
	mvn      r0, #0                   ; 020B0044 0000e0e3
	pop      {r4, pc}                 ; 020B0048 1080bde8


DigimonPoolGet::
; digimon_pool_get(pool, slot): returns &pool[slot] (record size 0x78) for
; slot < 0x28, else 0.
; arm at 0x020B004C, 0x14 bytes
; called from 4 known site(s)
	.arm
	cmp      r1, #0x28                ; 020B004C 280051e3
	movhs    r0, #0                   ; 020B0050 0000a023
	movlo    r2, #0x78                ; 020B0054 7820a033
	mlalo    r0, r1, r2, r0           ; 020B0058 91022030
	bx       lr                       ; 020B005C 1eff2fe1


Memcpy_020B0060::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B0060, 0x54 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B0060 38402de9
	mov      r5, #0                   ; 020B0064 0050a0e3
	mov      r4, r5                   ; 020B0068 0540a0e1
	mov      r2, #0x78                ; 020B006C 7820a0e3
.loc_020B0070:
	mul      ip, r4, r2               ; 020B0070 94020ce0
	add      lr, r0, ip               ; 020B0074 0ce080e0
	ldr      r3, [lr, #4]             ; 020B0078 04309ee5
	ldr      ip, [r0, ip]             ; 020B007C 0cc090e7
	cmp      r3, #0                   ; 020B0080 000053e3
	cmpeq    ip, #0                   ; 020B0084 00005c03
	beq      .loc_020B00A0            ; 020B0088 0400000a
	ldrsh    r3, [lr, #0x4e]          ; 020B008C fe34dee1
	cmp      r3, r1                   ; 020B0090 010053e1
	ldrshne  r3, [lr, #0x50]          ; 020B0094 f035de11
	cmpne    r3, r1                   ; 020B0098 01005311
	addeq    r5, r5, #1               ; 020B009C 01508502
.loc_020B00A0:
	add      r4, r4, #1               ; 020B00A0 014084e2
	cmp      r4, #0x28                ; 020B00A4 280054e3
	blt      .loc_020B0070            ; 020B00A8 f0ffffba
	mov      r0, r5                   ; 020B00AC 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020B00B0 3880bde8


Memcpy_020B00B4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B00B4, 0x4C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B00B4 38402de9
	mov      r5, #0                   ; 020B00B8 0050a0e3
	mov      r4, r5                   ; 020B00BC 0540a0e1
	mov      r2, #0x78                ; 020B00C0 7820a0e3
.loc_020B00C4:
	mul      ip, r4, r2               ; 020B00C4 94020ce0
	add      lr, r0, ip               ; 020B00C8 0ce080e0
	ldr      r3, [lr, #4]             ; 020B00CC 04309ee5
	ldr      ip, [r0, ip]             ; 020B00D0 0cc090e7
	cmp      r3, #0                   ; 020B00D4 000053e3
	cmpeq    ip, #0                   ; 020B00D8 00005c03
	beq      .loc_020B00EC            ; 020B00DC 0200000a
	ldr      r3, [lr, #0x24]          ; 020B00E0 24309ee5
	tst      r3, r1                   ; 020B00E4 010013e1
	addne    r5, r5, #1               ; 020B00E8 01508512
.loc_020B00EC:
	add      r4, r4, #1               ; 020B00EC 014084e2
	cmp      r4, #0x28                ; 020B00F0 280054e3
	blt      .loc_020B00C4            ; 020B00F4 f2ffffba
	mov      r0, r5                   ; 020B00F8 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020B00FC 3880bde8


DigimonInitRecord::
; digimon_init_record(record, species_id, scan_rate, owner): builds a fresh
; Digimon record.  Layout in docs/digimon_data.md.  Copies base stats from the
; species stat record and then scales HP/MP/attack/defence/speed by
; (scan_rate-100)% using the species' growth class, clamping to the stat
; maximums.  The nickname is the species name.
; arm at 0x020B0100, 0x3D4 bytes
; calls: SpeciesGetInfo, DigimonUidGenerate, MsgGetStringBank7, Memcpy_0201AD98, Sub_020E9B74, SpeciesPickGrowthChoice, RandRange, MiCpuFill8 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020B0100 f0472de9
	mov      sl, r1                   ; 020B0104 01a0a0e1
	mov      r4, r0                   ; 020B0108 0040a0e1
	mov      sb, r2                   ; 020B010C 0290a0e1
	mov      r0, sl                   ; 020B0110 0a00a0e1
	mov      r6, r3                   ; 020B0114 0360a0e1
	ldr      r5, [pc, #0x3a4]         ; 020B0118 a4539fe5
	mov      r7, #1                   ; 020B011C 0170a0e3
	bl       SpeciesGetInfo           ; 020B0120 acf1ffeb
	cmp      sb, #0x64                ; 020B0124 640059e3
	movlt    sb, #0x64                ; 020B0128 6490a0b3
	cmp      sb, #0xff                ; 020B012C ff0059e3
	mov      r8, r0                   ; 020B0130 0080a0e1
	movgt    sb, #0xff                ; 020B0134 ff90a0c3
	bl       DigimonUidGenerate       ; 020B0138 87f4ffeb
	stm      r4, {r0, r1, r6}         ; 020B013C 430084e8
	strh     sl, [r4, #0xc]           ; 020B0140 bca0c4e1
	ldr      r0, [r8, #4]             ; 020B0144 040098e5
	ldrsh    r0, [r0, #0xe]           ; 020B0148 fe00d0e1
	bl       MsgGetStringBank7        ; 020B014C c85801eb
	movs     sl, r0                   ; 020B0150 00a0b0e1
	beq      .loc_020B0164            ; 020B0154 0200000a
	bl       Memcpy_0201AD98          ; 020B0158 0eabfdeb
	cmp      r0, #0                   ; 020B015C 000050e3
	bne      .loc_020B0170            ; 020B0160 0200001a
.loc_020B0164:
	mov      r0, #0                   ; 020B0164 0000a0e3
	bl       MsgGetStringBank7        ; 020B0168 c15801eb
	mov      sl, r0                   ; 020B016C 00a0a0e1
.loc_020B0170:
	mov      r6, #0                   ; 020B0170 0060a0e3
	mov      r0, r6                   ; 020B0174 0600a0e1
	mov      r1, sl                   ; 020B0178 0a10a0e1
	add      r2, r4, #0xe             ; 020B017C 0e2084e2
	mov      r3, #0x12                ; 020B0180 1230a0e3
	bl       Sub_020E9B74             ; 020B0184 7ae600eb
	ldr      r0, [r8]                 ; 020B0188 000098e5
	ldrh     r0, [r0, #0x12]          ; 020B018C b201d0e1
	lsl      r0, r0, #0x10            ; 020B0190 0008a0e1
	lsr      r0, r0, #0x1a            ; 020B0194 200da0e1
	bl       SpeciesPickGrowthChoice  ; 020B0198 1a0200eb
	strb     r0, [r4, #0x20]          ; 020B019C 2000c4e5
	str      r6, [r4, #0x24]          ; 020B01A0 246084e5
	strb     r6, [r4, #0x21]          ; 020B01A4 2160c4e5
	ldr      r1, [r8]                 ; 020B01A8 001098e5
	mov      r0, #0x10                ; 020B01AC 1000a0e3
	ldrsh    r1, [r1, #6]             ; 020B01B0 f610d1e1
	strh     r1, [r4, #0x28]          ; 020B01B4 b812c4e1
	strh     r1, [r4, #0x2a]          ; 020B01B8 ba12c4e1
	ldr      r1, [r8]                 ; 020B01BC 001098e5
	ldrsh    r1, [r1, #8]             ; 020B01C0 f810d1e1
	strh     r1, [r4, #0x2c]          ; 020B01C4 bc12c4e1
	strh     r1, [r4, #0x2e]          ; 020B01C8 be12c4e1
	ldr      r1, [r8]                 ; 020B01CC 001098e5
	ldrsh    r1, [r1, #0xa]           ; 020B01D0 fa10d1e1
	strh     r1, [r4, #0x30]          ; 020B01D4 b013c4e1
	ldr      r1, [r8]                 ; 020B01D8 001098e5
	ldrsh    r1, [r1, #0xc]           ; 020B01DC fc10d1e1
	strh     r1, [r4, #0x32]          ; 020B01E0 b213c4e1
	ldr      r1, [r8]                 ; 020B01E4 001098e5
	ldrsh    r1, [r1, #0xe]           ; 020B01E8 fe10d1e1
	strh     r1, [r4, #0x34]          ; 020B01EC b413c4e1
	strh     r6, [r4, #0x36]          ; 020B01F0 b663c4e1
	strh     sb, [r4, #0x38]          ; 020B01F4 b893c4e1
	bl       RandRange                ; 020B01F8 fd23ffeb
	add      r0, r0, #5               ; 020B01FC 050080e2
	strb     r0, [r4, #0x3a]          ; 020B0200 3a00c4e5
	mov      r0, #5                   ; 020B0204 0500a0e3
	strb     r7, [r4, #0x3c]          ; 020B0208 3c70c4e5
	strb     r0, [r4, #0x3b]          ; 020B020C 3b00c4e5
	ldr      r0, [r8]                 ; 020B0210 000098e5
	sub      r2, r7, #2               ; 020B0214 022047e2
	ldrsb    r1, [r0, #0x11]          ; 020B0218 d111d0e1
	add      ip, r4, #0x54            ; 020B021C 54c084e2
	add      r0, r4, #0x5c            ; 020B0220 5c0084e2
	strb     r1, [r4, #0x3d]          ; 020B0224 3d10c4e5
	str      r6, [r4, #0x40]          ; 020B0228 406084e5
	strh     r6, [r4, #0x44]          ; 020B022C b464c4e1
	ldr      r3, [r8]                 ; 020B0230 003098e5
	mov      r1, r6                   ; 020B0234 0610a0e1
	ldrsh    r3, [r3, #0x1e]          ; 020B0238 fe31d3e1
	strh     r3, [r4, #0x46]          ; 020B023C b634c4e1
	strh     r2, [r4, #0x48]          ; 020B0240 b824c4e1
	strh     r2, [r4, #0x4a]          ; 020B0244 ba24c4e1
	strh     r2, [r4, #0x4c]          ; 020B0248 bc24c4e1
	strh     r2, [r4, #0x4e]          ; 020B024C be24c4e1
	strh     r2, [r4, #0x50]          ; 020B0250 b025c4e1
	ldm      r4, {r2, r3}             ; 020B0254 0c0094e8
	stm      ip, {r2, r3}             ; 020B0258 0c008ce8
	mov      r2, #0xc                 ; 020B025C 0c20a0e3
	bl       MiCpuFill8               ; 020B0260 485ffdeb
	add      r0, r4, #0x5c            ; 020B0264 5c0084e2
	bl       DigimonSub_020B15E8      ; 020B0268 de0400eb
	sub      r2, sb, #0x64            ; 020B026C 642049e2
	mov      r0, #0x64                ; 020B0270 6400a0e3
	strb     r6, [r4, #0x68]          ; 020B0274 6860c4e5
	strh     r6, [r4, #0x6a]          ; 020B0278 ba66c4e1
	strh     r6, [r4, #0x6c]          ; 020B027C bc66c4e1
	mov      r1, r6                   ; 020B0280 0610a0e1
	mul      r6, r2, r0               ; 020B0284 920006e0
	ldr      r3, [pc, #0x238]         ; 020B0288 38329fe5
	lsr      r0, r6, #0x1f            ; 020B028C a60fa0e1
	smull    r2, sb, r3, r6           ; 020B0290 9326c9e0
	add      sb, r0, sb, asr #4       ; 020B0294 499280e0
	ldr      r0, [r8]                 ; 020B0298 000098e5
	ldrh     r0, [r0, #0x12]          ; 020B029C b201d0e1
	lsl      r0, r0, #0x1d            ; 020B02A0 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B02A4 a00ea0e1
	bl       DigimonSub_020CF81C      ; 020B02A8 5b7d00eb
	ldrsh    r2, [r4, #0x2a]          ; 020B02AC fa22d4e1
	ldr      r1, [pc, #0x214]         ; 020B02B0 14129fe5
	mul      r0, r2, r0               ; 020B02B4 920000e0
	mul      r3, sb, r0               ; 020B02B8 990003e0
	smull    r0, r6, r5, r3           ; 020B02BC 9503c6e0
	lsr      r0, r3, #0x1f            ; 020B02C0 a30fa0e1
	add      r6, r0, r6, asr #12      ; 020B02C4 466680e0
	lsl      r0, r6, #0x10            ; 020B02C8 0608a0e1
	add      r0, r2, r0, asr #16      ; 020B02CC 400882e0
	strh     r0, [r4, #0x2a]          ; 020B02D0 ba02c4e1
	ldrsh    r0, [r4, #0x2a]          ; 020B02D4 fa02d4e1
	cmp      r0, r1                   ; 020B02D8 010050e1
	strhgt   r1, [r4, #0x2a]          ; 020B02DC ba12c4c1
	bgt      .loc_020B02EC            ; 020B02E0 010000ca
	cmp      r0, #1                   ; 020B02E4 010050e3
	strhlt   r7, [r4, #0x2a]          ; 020B02E8 ba72c4b1
.loc_020B02EC:
	ldrsh    r0, [r4, #0x2a]          ; 020B02EC fa02d4e1
	mov      r1, r7                   ; 020B02F0 0710a0e1
	strh     r0, [r4, #0x28]          ; 020B02F4 b802c4e1
	ldr      r0, [r8]                 ; 020B02F8 000098e5
	ldrh     r0, [r0, #0x12]          ; 020B02FC b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0300 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0304 a00ea0e1
	bl       DigimonSub_020CF81C      ; 020B0308 437d00eb
	ldrsh    r3, [r4, #0x2e]          ; 020B030C fe32d4e1
	ldr      r2, [pc, #0x1b4]         ; 020B0310 b4219fe5
	mul      r0, r3, r0               ; 020B0314 930000e0
	mul      r1, sb, r0               ; 020B0318 990001e0
	lsr      r0, r1, #0x1f            ; 020B031C a10fa0e1
	smull    r1, r6, r5, r1           ; 020B0320 9511c6e0
	add      r6, r0, r6, asr #12      ; 020B0324 466680e0
	lsl      r0, r6, #0x10            ; 020B0328 0608a0e1
	add      r0, r3, r0, asr #16      ; 020B032C 400883e0
	strh     r0, [r4, #0x2e]          ; 020B0330 be02c4e1
	ldrsh    r0, [r4, #0x2e]          ; 020B0334 fe02d4e1
	cmp      r0, r2                   ; 020B0338 020050e1
	strhgt   r2, [r4, #0x2e]          ; 020B033C be22c4c1
	bgt      .loc_020B034C            ; 020B0340 010000ca
	cmp      r0, #1                   ; 020B0344 010050e3
	strhlt   r7, [r4, #0x2e]          ; 020B0348 be72c4b1
.loc_020B034C:
	ldrsh    r0, [r4, #0x2e]          ; 020B034C fe02d4e1
	mov      r1, #2                   ; 020B0350 0210a0e3
	strh     r0, [r4, #0x2c]          ; 020B0354 bc02c4e1
	ldr      r0, [r8]                 ; 020B0358 000098e5
	ldrh     r0, [r0, #0x12]          ; 020B035C b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0360 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0364 a00ea0e1
	bl       DigimonSub_020CF81C      ; 020B0368 2b7d00eb
	ldrsh    r3, [r4, #0x30]          ; 020B036C f033d4e1
	ldr      r2, [pc, #0x158]         ; 020B0370 58219fe5
	mul      r0, r3, r0               ; 020B0374 930000e0
	mul      r1, sb, r0               ; 020B0378 990001e0
	lsr      r0, r1, #0x1f            ; 020B037C a10fa0e1
	smull    r1, r6, r5, r1           ; 020B0380 9511c6e0
	add      r6, r0, r6, asr #12      ; 020B0384 466680e0
	lsl      r0, r6, #0x10            ; 020B0388 0608a0e1
	add      r0, r3, r0, asr #16      ; 020B038C 400883e0
	strh     r0, [r4, #0x30]          ; 020B0390 b003c4e1
	ldrsh    r0, [r4, #0x30]          ; 020B0394 f003d4e1
	cmp      r0, r2                   ; 020B0398 020050e1
	strhgt   r2, [r4, #0x30]          ; 020B039C b023c4c1
	bgt      .loc_020B03AC            ; 020B03A0 010000ca
	cmp      r0, #1                   ; 020B03A4 010050e3
	strhlt   r7, [r4, #0x30]          ; 020B03A8 b073c4b1
.loc_020B03AC:
	ldr      r0, [r8]                 ; 020B03AC 000098e5
	mov      r6, #3                   ; 020B03B0 0360a0e3
	ldrh     r0, [r0, #0x12]          ; 020B03B4 b201d0e1
	mov      r1, r6                   ; 020B03B8 0610a0e1
	lsl      r0, r0, #0x1d            ; 020B03BC 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B03C0 a00ea0e1
	bl       DigimonSub_020CF81C      ; 020B03C4 147d00eb
	ldrsh    r3, [r4, #0x32]          ; 020B03C8 f233d4e1
	add      r2, r6, #0x3e4           ; 020B03CC f92f86e2
	mul      r0, r3, r0               ; 020B03D0 930000e0
	mul      r1, sb, r0               ; 020B03D4 990001e0
	lsr      r0, r1, #0x1f            ; 020B03D8 a10fa0e1
	smull    r1, ip, r5, r1           ; 020B03DC 9511cce0
	add      ip, r0, ip, asr #12      ; 020B03E0 4cc680e0
	lsl      r0, ip, #0x10            ; 020B03E4 0c08a0e1
	add      r0, r3, r0, asr #16      ; 020B03E8 400883e0
	strh     r0, [r4, #0x32]          ; 020B03EC b203c4e1
	ldrsh    r0, [r4, #0x32]          ; 020B03F0 f203d4e1
	cmp      r0, r2                   ; 020B03F4 020050e1
	movgt    r0, r2                   ; 020B03F8 0200a0c1
	strhgt   r0, [r4, #0x32]          ; 020B03FC b203c4c1
	bgt      .loc_020B040C            ; 020B0400 010000ca
	cmp      r0, #1                   ; 020B0404 010050e3
	strhlt   r7, [r4, #0x32]          ; 020B0408 b273c4b1
.loc_020B040C:
	ldr      r0, [r8]                 ; 020B040C 000098e5
	mov      r1, #4                   ; 020B0410 0410a0e3
	ldrh     r0, [r0, #0x12]          ; 020B0414 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0418 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B041C a00ea0e1
	bl       DigimonSub_020CF81C      ; 020B0420 fd7c00eb
	ldrsh    r3, [r4, #0x34]          ; 020B0424 f433d4e1
	ldr      r2, [pc, #0xa0]          ; 020B0428 a0209fe5
	mul      r0, r3, r0               ; 020B042C 930000e0
	mul      r1, sb, r0               ; 020B0430 990001e0
	lsr      r0, r1, #0x1f            ; 020B0434 a10fa0e1
	smull    r1, r6, r5, r1           ; 020B0438 9511c6e0
	add      r6, r0, r6, asr #12      ; 020B043C 466680e0
	lsl      r0, r6, #0x10            ; 020B0440 0608a0e1
	add      r0, r3, r0, asr #16      ; 020B0444 400883e0
	strh     r0, [r4, #0x34]          ; 020B0448 b403c4e1
	ldrsh    r0, [r4, #0x34]          ; 020B044C f403d4e1
	cmp      r0, r2                   ; 020B0450 020050e1
	strhgt   r2, [r4, #0x34]          ; 020B0454 b423c4c1
	bgt      .loc_020B0464            ; 020B0458 010000ca
	cmp      r0, #1                   ; 020B045C 010050e3
	strhlt   r7, [r4, #0x34]          ; 020B0460 b473c4b1
.loc_020B0464:
	ldr      r0, [r8]                 ; 020B0464 000098e5
	mov      r1, #5                   ; 020B0468 0510a0e3
	ldrh     r0, [r0, #0x12]          ; 020B046C b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0470 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0474 a00ea0e1
	bl       DigimonSub_020CF81C      ; 020B0478 e77c00eb
	ldrsb    r2, [r4, #0x3d]          ; 020B047C dd23d4e1
	mul      r0, r2, r0               ; 020B0480 920000e0
	mul      r1, sb, r0               ; 020B0484 990001e0
	lsr      r0, r1, #0x1f            ; 020B0488 a10fa0e1
	smull    r1, r3, r5, r1           ; 020B048C 9511c3e0
	add      r3, r0, r3, asr #12      ; 020B0490 433680e0
	lsl      r0, r3, #0x18            ; 020B0494 030ca0e1
	add      r0, r2, r0, asr #24      ; 020B0498 400c82e0
	strb     r0, [r4, #0x3d]          ; 020B049C 3d00c4e5
	ldrsb    r0, [r4, #0x3d]          ; 020B04A0 dd03d4e1
	cmp      r0, #0x63                ; 020B04A4 630050e3
	movgt    r0, #0x63                ; 020B04A8 6300a0c3
	strbgt   r0, [r4, #0x3d]          ; 020B04AC 3d00c4c5
	bgt      .loc_020B04BC            ; 020B04B0 010000ca
	cmp      r0, #1                   ; 020B04B4 010050e3
	strblt   r7, [r4, #0x3d]          ; 020B04B8 3d70c4b5
.loc_020B04BC:
	ldm      r4, {r0, r1}             ; 020B04BC 030094e8
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020B04C0 f087bde8
	.word    0x68DB8BAD          ; 020B04C4
	.word    0x1A6D01A7          ; 020B04C8
	.word    0x0000270F          ; 020B04CC
	.word    0x000003E7          ; 020B04D0


DigimonSub_020B04D4::
; General logic (not yet identified)
; arm at 0x020B04D4, 0x28 bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B04D4 38402de9
	mov      r4, #0                   ; 020B04D8 0040a0e3
	mov      r1, r4                   ; 020B04DC 0410a0e1
	mov      r2, #0x78                ; 020B04E0 7820a0e3
	mov      r5, r0                   ; 020B04E4 0050a0e1
	bl       MiCpuFill8               ; 020B04E8 a65efdeb
	str      r4, [r5]                 ; 020B04EC 004085e5
	str      r4, [r5, #4]             ; 020B04F0 044085e5
	mov      r0, #1                   ; 020B04F4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020B04F8 3880bde8


DigimonRestoreHpMp::
; Leaf function (calls nothing)
; arm at 0x020B04FC, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldrsh    r2, [r0, #0x2a]          ; 020B04FC fa22d0e1
	ldrsh    r1, [r0, #0x2e]          ; 020B0500 fe12d0e1
	strh     r2, [r0, #0x28]          ; 020B0504 b822c0e1
	strh     r1, [r0, #0x2c]          ; 020B0508 bc12c0e1
	bx       lr                       ; 020B050C 1eff2fe1


DigimonAddExpImpl::
; digimon_add_exp_impl(record, exp): level ups included; returns the number of
; levels gained.
; arm at 0x020B0510, 0x140 bytes
; calls: Sub_020CF768, DigimonSub_020B0B20, DigimonSub_020B14FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B0510 f84f2de9
	mov      sl, r0                   ; 020B0514 00a0a0e1
	ldrsb    r2, [sl, #0x3c]          ; 020B0518 dc23dae1
	ldrsb    r0, [sl, #0x3d]          ; 020B051C dd03dae1
	mov      sb, r1                   ; 020B0520 0190a0e1
	cmp      r2, r0                   ; 020B0524 000052e1
	blt      .loc_020B054C            ; 020B0528 070000ba
	ldr      r1, [sl, #0x40]          ; 020B052C 40109ae5
	ldr      r0, [pc, #0x114]         ; 020B0530 14019fe5
	add      r1, r1, sb               ; 020B0534 091081e0
	str      r1, [sl, #0x40]          ; 020B0538 40108ae5
	cmp      r1, r0                   ; 020B053C 000051e1
	strhi    r0, [sl, #0x40]          ; 020B0540 40008a85
	mov      r0, #0                   ; 020B0544 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B0548 f88fbde8
.loc_020B054C:
	add      r0, r2, #1               ; 020B054C 010082e2
	bl       Sub_020CF768             ; 020B0550 847c00eb
	ldr      r1, [sl, #0x40]          ; 020B0554 40109ae5
	mov      r7, #0                   ; 020B0558 0070a0e3
	cmp      r1, r0                   ; 020B055C 000051e1
	subhi    r1, r1, r0               ; 020B0560 00104180
	addhi    sb, sb, r1               ; 020B0564 01908980
	strhi    r0, [sl, #0x40]          ; 020B0568 40008a85
	strb     r7, [sl, #0x21]          ; 020B056C 2170cae5
	cmp      sb, #0                   ; 020B0570 000059e3
	ble      .loc_020B0634            ; 020B0574 2e0000da
	mov      r5, #1                   ; 020B0578 0150a0e3
	mov      r6, #0x63                ; 020B057C 6360a0e3
	mov      fp, r7                   ; 020B0580 07b0a0e1
	mov      r4, r7                   ; 020B0584 0740a0e1
.loc_020B0588:
	ldrsb    r0, [sl, #0x3c]          ; 020B0588 dc03dae1
	add      r0, r0, #1               ; 020B058C 010080e2
	bl       Sub_020CF768             ; 020B0590 747c00eb
	mov      r8, r0                   ; 020B0594 0080a0e1
	cmp      r8, #0                   ; 020B0598 000058e3
	ble      .loc_020B061C            ; 020B059C 1e0000da
	ldr      r0, [sl, #0x40]          ; 020B05A0 40009ae5
	add      r0, r0, sb               ; 020B05A4 090080e0
	cmp      r0, r8                   ; 020B05A8 080050e1
	blo      .loc_020B061C            ; 020B05AC 1a00003a
	ldrsb    r1, [sl, #0x3c]          ; 020B05B0 dc13dae1
	ldrsb    r0, [sl, #0x3d]          ; 020B05B4 dd03dae1
	cmp      r1, r0                   ; 020B05B8 000051e1
	bge      .loc_020B060C            ; 020B05BC 120000aa
	mov      r0, r1                   ; 020B05C0 0100a0e1
	add      r0, r0, #1               ; 020B05C4 010080e2
	strb     r0, [sl, #0x3c]          ; 020B05C8 3c00cae5
	ldrsb    r0, [sl, #0x3c]          ; 020B05CC dc03dae1
	cmp      r0, #0x63                ; 020B05D0 630050e3
	strbgt   r6, [sl, #0x3c]          ; 020B05D4 3c60cac5
	bgt      .loc_020B05E4            ; 020B05D8 010000ca
	cmp      r0, #1                   ; 020B05DC 010050e3
	strblt   r5, [sl, #0x3c]          ; 020B05E0 3c50cab5
.loc_020B05E4:
	mov      r0, sl                   ; 020B05E4 0a00a0e1
	add      r7, r7, #1               ; 020B05E8 017087e2
	bl       DigimonSub_020B0B20      ; 020B05EC 4b0100eb
	mov      r0, sl                   ; 020B05F0 0a00a0e1
	bl       DigimonSub_020B14FC      ; 020B05F4 c00300eb
	ldr      r0, [sl, #0x40]          ; 020B05F8 40009ae5
	add      r0, r0, sb               ; 020B05FC 090080e0
	str      r8, [sl, #0x40]          ; 020B0600 40808ae5
	sub      sb, r0, r8               ; 020B0604 089040e0
	b        .loc_020B062C            ; 020B0608 070000ea
.loc_020B060C:
	ldr      r0, [sl, #0x40]          ; 020B060C 40009ae5
	add      r0, r0, sb               ; 020B0610 090080e0
	mov      sb, r4                   ; 020B0614 0490a0e1
	b        .loc_020B0628            ; 020B0618 020000ea
.loc_020B061C:
	ldr      r0, [sl, #0x40]          ; 020B061C 40009ae5
	add      r0, r0, sb               ; 020B0620 090080e0
	mov      sb, fp                   ; 020B0624 0b90a0e1
.loc_020B0628:
	str      r0, [sl, #0x40]          ; 020B0628 40008ae5
.loc_020B062C:
	cmp      sb, #0                   ; 020B062C 000059e3
	bgt      .loc_020B0588            ; 020B0630 d4ffffca
.loc_020B0634:
	ldr      r1, [sl, #0x40]          ; 020B0634 40109ae5
	ldr      r0, [pc, #0xc]           ; 020B0638 0c009fe5
	cmp      r1, r0                   ; 020B063C 000051e1
	strhi    r0, [sl, #0x40]          ; 020B0640 40008a85
	mov      r0, r7                   ; 020B0644 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B0648 f88fbde8
	.word    0x000F423F          ; 020B064C


PartySub_020B0650::
; General logic (not yet identified)
; arm at 0x020B0650, 0x30 bytes
; calls: Sub_020CF768, DigimonAddExpImpl
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B0650 38402de9
	mov      r5, r0                   ; 020B0654 0050a0e1
	ldr      r4, [r5, #0x40]          ; 020B0658 404095e5
	mov      r0, r1                   ; 020B065C 0100a0e1
	bl       Sub_020CF768             ; 020B0660 407c00eb
	sub      r1, r0, r4               ; 020B0664 041040e0
	cmp      r1, #0                   ; 020B0668 000051e3
	movle    r0, #0                   ; 020B066C 0000a0d3
	pople    {r3, r4, r5, pc}         ; 020B0670 3880bdd8
	mov      r0, r5                   ; 020B0674 0500a0e1
	bl       DigimonAddExpImpl        ; 020B0678 a4ffffeb
	pop      {r3, r4, r5, pc}         ; 020B067C 3880bde8


DigimonChangeSpecies::
; General logic (not yet identified)
; arm at 0x020B0680, 0xD0 bytes
; calls: SpeciesGetInfo, DigimonSub_020B0D54, DigimonSub_020B0F98, SpeciesPickGrowthChoice
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B0680 f0412de9
	mov      r8, r0                   ; 020B0684 0080a0e1
	ldrsh    r0, [r8, #0xc]           ; 020B0688 fc00d8e1
	mov      r7, r1                   ; 020B068C 0170a0e1
	bl       SpeciesGetInfo           ; 020B0690 50f0ffeb
	mov      r4, r0                   ; 020B0694 0040a0e1
	mov      r0, r7                   ; 020B0698 0700a0e1
	bl       SpeciesGetInfo           ; 020B069C 4df0ffeb
	mov      r5, r0                   ; 020B06A0 0050a0e1
	ldr      r1, [r5]                 ; 020B06A4 001095e5
	ldr      r0, [r4]                 ; 020B06A8 000094e5
	ldrsb    r1, [r1, #2]             ; 020B06AC d210d1e1
	ldrsb    r0, [r0, #2]             ; 020B06B0 d200d0e1
	sub      r6, r1, r0               ; 020B06B4 006041e0
	cmp      r6, #0                   ; 020B06B8 000056e3
	ble      .loc_020B06D4            ; 020B06BC 040000da
	mov      r0, r8                   ; 020B06C0 0800a0e1
	mov      r1, r4                   ; 020B06C4 0410a0e1
	mov      r2, r5                   ; 020B06C8 0520a0e1
	bl       DigimonSub_020B0D54      ; 020B06CC a00100eb
	b        .loc_020B06E8            ; 020B06D0 040000ea
.loc_020B06D4:
	bge      .loc_020B06E8            ; 020B06D4 030000aa
	mov      r0, r8                   ; 020B06D8 0800a0e1
	mov      r1, r4                   ; 020B06DC 0410a0e1
	mov      r2, r5                   ; 020B06E0 0520a0e1
	bl       DigimonSub_020B0F98      ; 020B06E4 2b0200eb
.loc_020B06E8:
	strh     r7, [r8, #0xc]           ; 020B06E8 bc70c8e1
	ldr      r0, [r5]                 ; 020B06EC 000095e5
	ldrh     r0, [r0, #0x12]          ; 020B06F0 b201d0e1
	lsl      r0, r0, #0x10            ; 020B06F4 0008a0e1
	lsr      r0, r0, #0x1a            ; 020B06F8 200da0e1
	bl       SpeciesPickGrowthChoice  ; 020B06FC c10000eb
	cmp      r6, #0                   ; 020B0700 000056e3
	ldrsh    r2, [r8, #0x36]          ; 020B0704 f623d8e1
	rsblt    r6, r6, #0               ; 020B0708 006066b2
	strb     r0, [r8, #0x20]          ; 020B070C 2000c8e5
	lsl      r0, r6, #0x10            ; 020B0710 0608a0e1
	add      r0, r2, r0, asr #16      ; 020B0714 400882e0
	strh     r0, [r8, #0x36]          ; 020B0718 b603c8e1
	ldrsh    r1, [r8, #0x38]          ; 020B071C f813d8e1
	ldrsh    r0, [r8, #0x36]          ; 020B0720 f603d8e1
	cmp      r0, r1                   ; 020B0724 010050e1
	strhgt   r1, [r8, #0x36]          ; 020B0728 b613c8c1
	bgt      .loc_020B073C            ; 020B072C 020000ca
	cmp      r0, #0                   ; 020B0730 000050e3
	movlt    r0, #0                   ; 020B0734 0000a0b3
	strhlt   r0, [r8, #0x36]          ; 020B0738 b603c8b1
.loc_020B073C:
	mov      r0, #1                   ; 020B073C 0100a0e3
	mov      r1, #0                   ; 020B0740 0010a0e3
	strb     r0, [r8, #0x3c]          ; 020B0744 3c00c8e5
	str      r1, [r8, #0x40]          ; 020B0748 401088e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020B074C f081bde8


DigimonAddFriendshipImpl::
; digimon_add_friendship_impl(record, amount): result limited to 1..100.
; arm at 0x020B0750, 0x38 bytes
; called from 1 known site(s)
	.arm
	ldrsb    r2, [r0, #0x3a]          ; 020B0750 da23d0e1
	lsl      r1, r1, #0x18            ; 020B0754 011ca0e1
	add      r1, r2, r1, asr #24      ; 020B0758 411c82e0
	strb     r1, [r0, #0x3a]          ; 020B075C 3a10c0e5
	ldrsb    r1, [r0, #0x3a]          ; 020B0760 da13d0e1
	cmp      r1, #0x64                ; 020B0764 640051e3
	movge    r1, #0x64                ; 020B0768 6410a0a3
	strbge   r1, [r0, #0x3a]          ; 020B076C 3a10c0a5
	bge      .loc_020B0780            ; 020B0770 020000aa
	cmp      r1, #1                   ; 020B0774 010051e3
	movle    r1, #1                   ; 020B0778 0110a0d3
	strble   r1, [r0, #0x3a]          ; 020B077C 3a10c0d5
.loc_020B0780:
	ldrsb    r0, [r0, #0x3a]          ; 020B0780 da03d0e1
	bx       lr                       ; 020B0784 1eff2fe1


Sub_020B0788::
; General logic (not yet identified)
; arm at 0x020B0788, 0x1F0 bytes
; calls: Sub_020B0AE0, SpeciesGetInfo
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B0788 70402de9
	mov      r6, r0                   ; 020B078C 0060a0e1
	mov      r5, r1                   ; 020B0790 0150a0e1
	ldrsb    r0, [r6, #0x3c]          ; 020B0794 dc03d6e1
	ldrsb    r1, [r5, #0x3c]          ; 020B0798 dc13d5e1
	ldrsh    r2, [r6, #0x2a]          ; 020B079C fa22d6e1
	ldrsh    r3, [r5, #0x2a]          ; 020B07A0 fa32d5e1
	mov      r4, #1                   ; 020B07A4 0140a0e3
	bl       Sub_020B0AE0             ; 020B07A8 cc0000eb
	ldrsh    r2, [r6, #0x2a]          ; 020B07AC fa22d6e1
	lsl      r0, r0, #0x10            ; 020B07B0 0008a0e1
	ldr      r1, [pc, #0x1b4]         ; 020B07B4 b4119fe5
	add      r0, r2, r0, asr #16      ; 020B07B8 400882e0
	strh     r0, [r6, #0x2a]          ; 020B07BC ba02c6e1
	ldrsh    r0, [r6, #0x2a]          ; 020B07C0 fa02d6e1
	cmp      r0, r1                   ; 020B07C4 010050e1
	strhgt   r1, [r6, #0x2a]          ; 020B07C8 ba12c6c1
	bgt      .loc_020B07D8            ; 020B07CC 010000ca
	cmp      r0, #1                   ; 020B07D0 010050e3
	strhlt   r4, [r6, #0x2a]          ; 020B07D4 ba42c6b1
.loc_020B07D8:
	ldrsh    ip, [r6, #0x2a]          ; 020B07D8 fac2d6e1
	ldrsb    r0, [r6, #0x3c]          ; 020B07DC dc03d6e1
	ldrsb    r1, [r5, #0x3c]          ; 020B07E0 dc13d5e1
	ldrsh    r2, [r6, #0x2e]          ; 020B07E4 fe22d6e1
	ldrsh    r3, [r5, #0x2e]          ; 020B07E8 fe32d5e1
	strh     ip, [r6, #0x28]          ; 020B07EC b8c2c6e1
	bl       Sub_020B0AE0             ; 020B07F0 ba0000eb
	ldrsh    r2, [r6, #0x2e]          ; 020B07F4 fe22d6e1
	lsl      r0, r0, #0x10            ; 020B07F8 0008a0e1
	ldr      r1, [pc, #0x16c]         ; 020B07FC 6c119fe5
	add      r0, r2, r0, asr #16      ; 020B0800 400882e0
	strh     r0, [r6, #0x2e]          ; 020B0804 be02c6e1
	ldrsh    r0, [r6, #0x2e]          ; 020B0808 fe02d6e1
	cmp      r0, r1                   ; 020B080C 010050e1
	strhgt   r1, [r6, #0x2e]          ; 020B0810 be12c6c1
	bgt      .loc_020B0820            ; 020B0814 010000ca
	cmp      r0, #1                   ; 020B0818 010050e3
	strhlt   r4, [r6, #0x2e]          ; 020B081C be42c6b1
.loc_020B0820:
	ldrsh    ip, [r6, #0x2e]          ; 020B0820 fec2d6e1
	ldrsb    r0, [r6, #0x3c]          ; 020B0824 dc03d6e1
	ldrsb    r1, [r5, #0x3c]          ; 020B0828 dc13d5e1
	ldrsh    r2, [r6, #0x30]          ; 020B082C f023d6e1
	ldrsh    r3, [r5, #0x30]          ; 020B0830 f033d5e1
	strh     ip, [r6, #0x2c]          ; 020B0834 bcc2c6e1
	bl       Sub_020B0AE0             ; 020B0838 a80000eb
	ldrsh    r2, [r6, #0x30]          ; 020B083C f023d6e1
	lsl      r0, r0, #0x10            ; 020B0840 0008a0e1
	ldr      r1, [pc, #0x128]         ; 020B0844 28119fe5
	add      r0, r2, r0, asr #16      ; 020B0848 400882e0
	strh     r0, [r6, #0x30]          ; 020B084C b003c6e1
	ldrsh    r0, [r6, #0x30]          ; 020B0850 f003d6e1
	cmp      r0, r1                   ; 020B0854 010050e1
	strhgt   r1, [r6, #0x30]          ; 020B0858 b013c6c1
	bgt      .loc_020B0868            ; 020B085C 010000ca
	cmp      r0, #1                   ; 020B0860 010050e3
	strhlt   r4, [r6, #0x30]          ; 020B0864 b043c6b1
.loc_020B0868:
	ldrsb    r0, [r6, #0x3c]          ; 020B0868 dc03d6e1
	ldrsb    r1, [r5, #0x3c]          ; 020B086C dc13d5e1
	ldrsh    r2, [r6, #0x32]          ; 020B0870 f223d6e1
	ldrsh    r3, [r5, #0x32]          ; 020B0874 f233d5e1
	bl       Sub_020B0AE0             ; 020B0878 980000eb
	ldrsh    r2, [r6, #0x32]          ; 020B087C f223d6e1
	lsl      r0, r0, #0x10            ; 020B0880 0008a0e1
	ldr      r1, [pc, #0xe8]          ; 020B0884 e8109fe5
	add      r0, r2, r0, asr #16      ; 020B0888 400882e0
	strh     r0, [r6, #0x32]          ; 020B088C b203c6e1
	ldrsh    r0, [r6, #0x32]          ; 020B0890 f203d6e1
	cmp      r0, r1                   ; 020B0894 010050e1
	strhgt   r1, [r6, #0x32]          ; 020B0898 b213c6c1
	bgt      .loc_020B08A8            ; 020B089C 010000ca
	cmp      r0, #1                   ; 020B08A0 010050e3
	strhlt   r4, [r6, #0x32]          ; 020B08A4 b243c6b1
.loc_020B08A8:
	ldrsb    r0, [r6, #0x3c]          ; 020B08A8 dc03d6e1
	ldrsb    r1, [r5, #0x3c]          ; 020B08AC dc13d5e1
	ldrsh    r2, [r6, #0x34]          ; 020B08B0 f423d6e1
	ldrsh    r3, [r5, #0x34]          ; 020B08B4 f433d5e1
	bl       Sub_020B0AE0             ; 020B08B8 880000eb
	ldrsh    r2, [r6, #0x34]          ; 020B08BC f423d6e1
	lsl      r0, r0, #0x10            ; 020B08C0 0008a0e1
	ldr      r1, [pc, #0xa8]          ; 020B08C4 a8109fe5
	add      r0, r2, r0, asr #16      ; 020B08C8 400882e0
	strh     r0, [r6, #0x34]          ; 020B08CC b403c6e1
	ldrsh    r0, [r6, #0x34]          ; 020B08D0 f403d6e1
	cmp      r0, r1                   ; 020B08D4 010050e1
	strhgt   r1, [r6, #0x34]          ; 020B08D8 b413c6c1
	bgt      .loc_020B08E8            ; 020B08DC 010000ca
	cmp      r0, #1                   ; 020B08E0 010050e3
	strhlt   r4, [r6, #0x34]          ; 020B08E4 b443c6b1
.loc_020B08E8:
	ldrsh    r0, [r6, #0xc]           ; 020B08E8 fc00d6e1
	bl       SpeciesGetInfo           ; 020B08EC b9efffeb
	mov      r4, r0                   ; 020B08F0 0040a0e1
	ldrsh    r0, [r5, #0xc]           ; 020B08F4 fc00d5e1
	bl       SpeciesGetInfo           ; 020B08F8 b6efffeb
	ldr      r3, [r4]                 ; 020B08FC 003094e5
	ldr      r2, [r0]                 ; 020B0900 002090e5
	ldrsb    r1, [r3, #2]             ; 020B0904 d210d3e1
	ldrsb    r0, [r2, #2]             ; 020B0908 d200d2e1
	mov      r4, #0                   ; 020B090C 0040a0e3
	cmp      r1, r0                   ; 020B0910 000051e1
	ldrsb    r1, [r3, #3]             ; 020B0914 d310d3e1
	ldrsb    r0, [r2, #3]             ; 020B0918 d300d2e1
	addeq    r4, r4, #5               ; 020B091C 05408402
	cmp      r1, r0                   ; 020B0920 000051e1
	ldrsb    r1, [r3, #4]             ; 020B0924 d410d3e1
	ldrsb    r0, [r2, #4]             ; 020B0928 d400d2e1
	addeq    r4, r4, #5               ; 020B092C 05408402
	cmp      r1, r0                   ; 020B0930 000051e1
	addeq    r4, r4, #5               ; 020B0934 05408402
	ldrsh    r1, [r6, #0x38]          ; 020B0938 f813d6e1
	lsl      r0, r4, #0x10            ; 020B093C 0408a0e1
	add      r0, r1, r0, asr #16      ; 020B0940 400881e0
	strh     r0, [r6, #0x38]          ; 020B0944 b803c6e1
	ldrsh    r0, [r6, #0x38]          ; 020B0948 f803d6e1
	cmp      r0, #0xff                ; 020B094C ff0050e3
	movgt    r0, #0xff                ; 020B0950 ff00a0c3
	strhgt   r0, [r6, #0x38]          ; 020B0954 b803c6c1
	bgt      .loc_020B0968            ; 020B0958 020000ca
	cmp      r0, #0                   ; 020B095C 000050e3
	movlt    r0, #0                   ; 020B0960 0000a0b3
	strhlt   r0, [r6, #0x38]          ; 020B0964 b803c6b1
.loc_020B0968:
	mov      r0, #1                   ; 020B0968 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020B096C 7080bde8
	.word    0x0000270F          ; 020B0970
	.word    0x000003E7          ; 020B0974


Sub_020B0978::
; General logic (not yet identified)
; arm at 0x020B0978, 0x90 bytes
; calls: SpeciesGetInfo, Sub_020B1214, SpeciesPickGrowthChoice
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B0978 f8402de9
	mov      r5, r0                   ; 020B097C 0050a0e1
	ldrsh    r0, [r5, #0xc]           ; 020B0980 fc00d5e1
	mov      r7, r1                   ; 020B0984 0170a0e1
	bl       SpeciesGetInfo           ; 020B0988 92efffeb
	mov      r6, r0                   ; 020B098C 0060a0e1
	mov      r0, r7                   ; 020B0990 0700a0e1
	bl       SpeciesGetInfo           ; 020B0994 8fefffeb
	mov      r4, r0                   ; 020B0998 0040a0e1
	mov      r0, r5                   ; 020B099C 0500a0e1
	mov      r1, r6                   ; 020B09A0 0610a0e1
	mov      r2, r4                   ; 020B09A4 0420a0e1
	bl       Sub_020B1214             ; 020B09A8 190200eb
	strh     r7, [r5, #0xc]           ; 020B09AC bc70c5e1
	ldr      r0, [r4]                 ; 020B09B0 000094e5
	ldrh     r0, [r0, #0x12]          ; 020B09B4 b201d0e1
	lsl      r0, r0, #0x10            ; 020B09B8 0008a0e1
	lsr      r0, r0, #0x1a            ; 020B09BC 200da0e1
	bl       SpeciesPickGrowthChoice  ; 020B09C0 100000eb
	mov      r3, #0                   ; 020B09C4 0030a0e3
	ldr      r1, [r5, #0x24]          ; 020B09C8 241095e5
	strb     r0, [r5, #0x20]          ; 020B09CC 2000c5e5
	bic      r0, r1, #1               ; 020B09D0 0100c1e3
	str      r0, [r5, #0x24]          ; 020B09D4 240085e5
	mov      r0, #1                   ; 020B09D8 0100a0e3
	strb     r0, [r5, #0x3c]          ; 020B09DC 3c00c5e5
	str      r3, [r5, #0x40]          ; 020B09E0 403085e5
	ldr      r2, [r4]                 ; 020B09E4 002094e5
	sub      r1, r3, #1               ; 020B09E8 011043e2
	ldrsh    r2, [r2, #0x1e]          ; 020B09EC fe21d2e1
	strh     r2, [r5, #0x46]          ; 020B09F0 b624c5e1
	strb     r3, [r5, #0x21]          ; 020B09F4 2130c5e5
	strh     r1, [r5, #0x48]          ; 020B09F8 b814c5e1
	strh     r1, [r5, #0x4a]          ; 020B09FC ba14c5e1
	strh     r1, [r5, #0x4c]          ; 020B0A00 bc14c5e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020B0A04 f880bde8


SpeciesPickGrowthChoice::
; Contains a loop
; arm at 0x020B0A08, 0xD8 bytes
; calls: RandRange, EventFlagTest, EventFlagClear
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B0A08 f84f2de9
	mvn      sb, #0                   ; 020B0A0C 0090e0e3
	mov      sl, r0                   ; 020B0A10 00a0a0e1
	mov      r4, sb                   ; 020B0A14 0940a0e1
	mov      r5, #0                   ; 020B0A18 0050a0e3
	mov      r6, #0xc8                ; 020B0A1C c860a0e3
	mov      fp, #0xc9                ; 020B0A20 c9b0a0e3
	mov      r8, #6                   ; 020B0A24 0680a0e3
	mov      r7, #1                   ; 020B0A28 0170a0e3
.loc_020B0A2C:
	mov      r0, r8                   ; 020B0A2C 0800a0e1
	bl       RandRange                ; 020B0A30 ef21ffeb
	tst      sl, r7, lsl r0           ; 020B0A34 17001ae1
	lslne    r0, r0, #0x18            ; 020B0A38 000ca011
	asrne    sb, r0, #0x18            ; 020B0A3C 409ca011
	mov      r0, r6                   ; 020B0A40 0600a0e1
	bl       EventFlagTest            ; 020B0A44 a4f1ffeb
	cmp      r0, #0                   ; 020B0A48 000050e3
	movne    sb, r5                   ; 020B0A4C 0590a011
	mov      r0, fp                   ; 020B0A50 0b00a0e1
	bl       EventFlagTest            ; 020B0A54 a0f1ffeb
	cmp      r0, #0                   ; 020B0A58 000050e3
	movne    sb, #1                   ; 020B0A5C 0190a013
	mov      r0, #0xca                ; 020B0A60 ca00a0e3
	bl       EventFlagTest            ; 020B0A64 9cf1ffeb
	cmp      r0, #0                   ; 020B0A68 000050e3
	movne    sb, #2                   ; 020B0A6C 0290a013
	mov      r0, #0xcb                ; 020B0A70 cb00a0e3
	bl       EventFlagTest            ; 020B0A74 98f1ffeb
	cmp      r0, #0                   ; 020B0A78 000050e3
	movne    sb, #3                   ; 020B0A7C 0390a013
	mov      r0, #0xcc                ; 020B0A80 cc00a0e3
	bl       EventFlagTest            ; 020B0A84 94f1ffeb
	cmp      r0, #0                   ; 020B0A88 000050e3
	movne    sb, #4                   ; 020B0A8C 0490a013
	mov      r0, #0xcd                ; 020B0A90 cd00a0e3
	bl       EventFlagTest            ; 020B0A94 90f1ffeb
	cmp      r0, #0                   ; 020B0A98 000050e3
	movne    sb, #5                   ; 020B0A9C 0590a013
	cmp      sb, r4                   ; 020B0AA0 040059e1
	beq      .loc_020B0A2C            ; 020B0AA4 e0ffff0a
	mov      r0, #0xc8                ; 020B0AA8 c800a0e3
	bl       EventFlagClear           ; 020B0AAC 7af1ffeb
	mov      r0, #0xc9                ; 020B0AB0 c900a0e3
	bl       EventFlagClear           ; 020B0AB4 78f1ffeb
	mov      r0, #0xca                ; 020B0AB8 ca00a0e3
	bl       EventFlagClear           ; 020B0ABC 76f1ffeb
	mov      r0, #0xcb                ; 020B0AC0 cb00a0e3
	bl       EventFlagClear           ; 020B0AC4 74f1ffeb
	mov      r0, #0xcc                ; 020B0AC8 cc00a0e3
	bl       EventFlagClear           ; 020B0ACC 72f1ffeb
	mov      r0, #0xcd                ; 020B0AD0 cd00a0e3
	bl       EventFlagClear           ; 020B0AD4 70f1ffeb
	mov      r0, sb                   ; 020B0AD8 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B0ADC f88fbde8


Sub_020B0AE0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020B0AE0, 0x40 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B0AE0 08402de9
	add      r2, r2, r3               ; 020B0AE4 032082e0
	add      r2, r2, #0x20            ; 020B0AE8 202082e2
	bic      r3, r2, #0x20            ; 020B0AEC 2030c2e3
	ldr      r2, [pc, #0x24]          ; 020B0AF0 24209fe5
	add      r0, r0, r1               ; 020B0AF4 010080e0
	add      r0, r0, #0xf             ; 020B0AF8 0f0080e2
	bic      lr, r0, #0xf             ; 020B0AFC 0fe0c0e3
	asr      r0, lr, #3               ; 020B0B00 ce01a0e1
	smull    r1, ip, r2, r3           ; 020B0B04 9213cce0
	lsr      r1, r3, #0x1f            ; 020B0B08 a31fa0e1
	add      r0, lr, r0, lsr #28      ; 020B0B0C 200e8ee0
	add      ip, r1, ip, asr #3       ; 020B0B10 ccc181e0
	add      r0, ip, r0, asr #4       ; 020B0B14 40028ce0
	pop      {r3, pc}                 ; 020B0B18 0880bde8
	.word    0x3E0F83E1          ; 020B0B1C


DigimonSub_020B0B20::
; Uses multiply instructions
; arm at 0x020B0B20, 0x234 bytes
; calls: SpeciesGetInfo, DigimonSub_020CF848, RandRange
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B0B20 f8432de9
	mov      r8, r0                   ; 020B0B24 0080a0e1
	ldrsh    r0, [r8, #0xc]           ; 020B0B28 fc00d8e1
	mov      r6, #1                   ; 020B0B2C 0160a0e3
	bl       SpeciesGetInfo           ; 020B0B30 28efffeb
	mov      r7, r0                   ; 020B0B34 0070a0e1
	ldr      r0, [r7]                 ; 020B0B38 000097e5
	mov      r1, #0                   ; 020B0B3C 0010a0e3
	ldrh     r0, [r0, #0x12]          ; 020B0B40 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0B44 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0B48 a00ea0e1
	bl       DigimonSub_020CF848      ; 020B0B4C 3d7b00eb
	mov      r4, r0                   ; 020B0B50 0040a0e1
	ldrb     r0, [r4, #1]             ; 020B0B54 0100d4e5
	bl       RandRange                ; 020B0B58 a521ffeb
	ldrb     r1, [r4]                 ; 020B0B5C 0010d4e5
	ldr      r4, [pc, #0x1e0]         ; 020B0B60 e0419fe5
	ldrsh    r2, [r8, #0x2a]          ; 020B0B64 fa22d8e1
	add      r1, r1, r0               ; 020B0B68 001081e0
	lsr      r0, r1, #0x1f            ; 020B0B6C a10fa0e1
	smull    r1, r3, r4, r1           ; 020B0B70 9411c3e0
	add      r3, r0, r3, asr #2       ; 020B0B74 433180e0
	lsl      r0, r3, #0x10            ; 020B0B78 0308a0e1
	add      r0, r2, r0, asr #16      ; 020B0B7C 400882e0
	strh     r0, [r8, #0x2a]          ; 020B0B80 ba02c8e1
	ldrsh    r1, [r8, #0x2a]          ; 020B0B84 fa12d8e1
	ldr      r0, [pc, #0x1bc]         ; 020B0B88 bc019fe5
	cmp      r1, r0                   ; 020B0B8C 000051e1
	strhgt   r0, [r8, #0x2a]          ; 020B0B90 ba02c8c1
	bgt      .loc_020B0BA0            ; 020B0B94 010000ca
	cmp      r1, #1                   ; 020B0B98 010051e3
	strhlt   r6, [r8, #0x2a]          ; 020B0B9C ba62c8b1
.loc_020B0BA0:
	ldrsh    r0, [r8, #0x2a]          ; 020B0BA0 fa02d8e1
	mov      r1, r6                   ; 020B0BA4 0610a0e1
	strh     r0, [r8, #0x28]          ; 020B0BA8 b802c8e1
	ldr      r0, [r7]                 ; 020B0BAC 000097e5
	ldrh     r0, [r0, #0x12]          ; 020B0BB0 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0BB4 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0BB8 a00ea0e1
	bl       DigimonSub_020CF848      ; 020B0BBC 217b00eb
	mov      r5, r0                   ; 020B0BC0 0050a0e1
	ldrb     r0, [r5, #1]             ; 020B0BC4 0100d5e5
	bl       RandRange                ; 020B0BC8 8921ffeb
	ldrb     r1, [r5]                 ; 020B0BCC 0010d5e5
	ldrsh    r2, [r8, #0x2e]          ; 020B0BD0 fe22d8e1
	add      r1, r1, r0               ; 020B0BD4 001081e0
	lsr      r0, r1, #0x1f            ; 020B0BD8 a10fa0e1
	smull    r1, r3, r4, r1           ; 020B0BDC 9411c3e0
	add      r3, r0, r3, asr #2       ; 020B0BE0 433180e0
	lsl      r0, r3, #0x10            ; 020B0BE4 0308a0e1
	add      r0, r2, r0, asr #16      ; 020B0BE8 400882e0
	strh     r0, [r8, #0x2e]          ; 020B0BEC be02c8e1
	ldrsh    r1, [r8, #0x2e]          ; 020B0BF0 fe12d8e1
	ldr      r0, [pc, #0x150]         ; 020B0BF4 50019fe5
	cmp      r1, r0                   ; 020B0BF8 000051e1
	strhgt   r0, [r8, #0x2e]          ; 020B0BFC be02c8c1
	bgt      .loc_020B0C0C            ; 020B0C00 010000ca
	cmp      r1, #1                   ; 020B0C04 010051e3
	strhlt   r6, [r8, #0x2e]          ; 020B0C08 be62c8b1
.loc_020B0C0C:
	ldrsh    r0, [r8, #0x2e]          ; 020B0C0C fe02d8e1
	mov      r1, #2                   ; 020B0C10 0210a0e3
	strh     r0, [r8, #0x2c]          ; 020B0C14 bc02c8e1
	ldr      r0, [r7]                 ; 020B0C18 000097e5
	ldrh     r0, [r0, #0x12]          ; 020B0C1C b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0C20 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0C24 a00ea0e1
	bl       DigimonSub_020CF848      ; 020B0C28 067b00eb
	mov      r5, r0                   ; 020B0C2C 0050a0e1
	ldrb     r0, [r5, #1]             ; 020B0C30 0100d5e5
	bl       RandRange                ; 020B0C34 6e21ffeb
	ldrb     r1, [r5]                 ; 020B0C38 0010d5e5
	ldrsh    r2, [r8, #0x30]          ; 020B0C3C f023d8e1
	add      r1, r1, r0               ; 020B0C40 001081e0
	lsr      r0, r1, #0x1f            ; 020B0C44 a10fa0e1
	smull    r1, r3, r4, r1           ; 020B0C48 9411c3e0
	add      r3, r0, r3, asr #2       ; 020B0C4C 433180e0
	lsl      r0, r3, #0x10            ; 020B0C50 0308a0e1
	add      r0, r2, r0, asr #16      ; 020B0C54 400882e0
	strh     r0, [r8, #0x30]          ; 020B0C58 b003c8e1
	ldrsh    r1, [r8, #0x30]          ; 020B0C5C f013d8e1
	ldr      r0, [pc, #0xe8]          ; 020B0C60 e8009fe5
	cmp      r1, r0                   ; 020B0C64 000051e1
	strhgt   r0, [r8, #0x30]          ; 020B0C68 b003c8c1
	bgt      .loc_020B0C78            ; 020B0C6C 010000ca
	cmp      r1, #1                   ; 020B0C70 010051e3
	strhlt   r6, [r8, #0x30]          ; 020B0C74 b063c8b1
.loc_020B0C78:
	ldr      r0, [r7]                 ; 020B0C78 000097e5
	mov      r5, #3                   ; 020B0C7C 0350a0e3
	ldrh     r0, [r0, #0x12]          ; 020B0C80 b201d0e1
	mov      r1, r5                   ; 020B0C84 0510a0e1
	lsl      r0, r0, #0x1d            ; 020B0C88 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0C8C a00ea0e1
	bl       DigimonSub_020CF848      ; 020B0C90 ec7a00eb
	mov      sb, r0                   ; 020B0C94 0090a0e1
	ldrb     r0, [sb, #1]             ; 020B0C98 0100d9e5
	bl       RandRange                ; 020B0C9C 5421ffeb
	ldrb     r1, [sb]                 ; 020B0CA0 0010d9e5
	ldrsh    r2, [r8, #0x32]          ; 020B0CA4 f223d8e1
	add      r1, r1, r0               ; 020B0CA8 001081e0
	lsr      r0, r1, #0x1f            ; 020B0CAC a10fa0e1
	smull    r1, r3, r4, r1           ; 020B0CB0 9411c3e0
	add      r3, r0, r3, asr #2       ; 020B0CB4 433180e0
	lsl      r0, r3, #0x10            ; 020B0CB8 0308a0e1
	add      r0, r2, r0, asr #16      ; 020B0CBC 400882e0
	strh     r0, [r8, #0x32]          ; 020B0CC0 b203c8e1
	ldrsh    r1, [r8, #0x32]          ; 020B0CC4 f213d8e1
	add      r0, r5, #0x3e4           ; 020B0CC8 f90f85e2
	cmp      r1, r0                   ; 020B0CCC 000051e1
	strhgt   r0, [r8, #0x32]          ; 020B0CD0 b203c8c1
	bgt      .loc_020B0CE0            ; 020B0CD4 010000ca
	cmp      r1, #1                   ; 020B0CD8 010051e3
	strhlt   r6, [r8, #0x32]          ; 020B0CDC b263c8b1
.loc_020B0CE0:
	ldr      r0, [r7]                 ; 020B0CE0 000097e5
	mov      r1, #4                   ; 020B0CE4 0410a0e3
	ldrh     r0, [r0, #0x12]          ; 020B0CE8 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0CEC 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0CF0 a00ea0e1
	bl       DigimonSub_020CF848      ; 020B0CF4 d37a00eb
	mov      r5, r0                   ; 020B0CF8 0050a0e1
	ldrb     r0, [r5, #1]             ; 020B0CFC 0100d5e5
	bl       RandRange                ; 020B0D00 3b21ffeb
	ldrb     r1, [r5]                 ; 020B0D04 0010d5e5
	ldrsh    r2, [r8, #0x34]          ; 020B0D08 f423d8e1
	add      r1, r1, r0               ; 020B0D0C 001081e0
	lsr      r0, r1, #0x1f            ; 020B0D10 a10fa0e1
	smull    r1, r3, r4, r1           ; 020B0D14 9411c3e0
	add      r3, r0, r3, asr #2       ; 020B0D18 433180e0
	lsl      r0, r3, #0x10            ; 020B0D1C 0308a0e1
	add      r0, r2, r0, asr #16      ; 020B0D20 400882e0
	strh     r0, [r8, #0x34]          ; 020B0D24 b403c8e1
	ldrsh    r1, [r8, #0x34]          ; 020B0D28 f413d8e1
	ldr      r0, [pc, #0x1c]          ; 020B0D2C 1c009fe5
	cmp      r1, r0                   ; 020B0D30 000051e1
	strhgt   r0, [r8, #0x34]          ; 020B0D34 b403c8c1
	popgt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B0D38 f883bdc8
	cmp      r1, #1                   ; 020B0D3C 010051e3
	strhlt   r6, [r8, #0x34]          ; 020B0D40 b463c8b1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B0D44 f883bde8
	.word    0x66666667          ; 020B0D48
	.word    0x0000270F          ; 020B0D4C
	.word    0x000003E7          ; 020B0D50


DigimonSub_020B0D54::
; Uses multiply instructions
; arm at 0x020B0D54, 0x244 bytes
; calls: DigimonSub_020CF7AC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B0D54 f8402de9
	mov      r6, r2                   ; 020B0D58 0260a0e1
	ldr      r1, [r6]                 ; 020B0D5C 001096e5
	mov      r7, r0                   ; 020B0D60 0070a0e1
	ldrh     r0, [r1, #0x12]          ; 020B0D64 b201d1e1
	mov      r1, #0                   ; 020B0D68 0010a0e3
	mov      r5, #1                   ; 020B0D6C 0150a0e3
	lsl      r0, r0, #0x1d            ; 020B0D70 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0D74 a00ea0e1
	bl       DigimonSub_020CF7AC      ; 020B0D78 8b7a00eb
	ldrsh    r1, [r7, #0x2a]          ; 020B0D7C fa12d7e1
	ldr      r4, [pc, #0x204]         ; 020B0D80 04429fe5
	ldr      r2, [r6]                 ; 020B0D84 002096e5
	mul      r3, r1, r0               ; 020B0D88 910003e0
	lsr      r0, r3, #0x1f            ; 020B0D8C a30fa0e1
	smull    r1, r3, r4, r3           ; 020B0D90 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B0D94 c33280e0
	strh     r3, [r7, #0x2a]          ; 020B0D98 ba32c7e1
	ldrsh    r1, [r2, #6]             ; 020B0D9C f610d2e1
	ldrsh    r0, [r7, #0x2a]          ; 020B0DA0 fa02d7e1
	cmp      r0, r1                   ; 020B0DA4 010050e1
	strhlt   r1, [r7, #0x2a]          ; 020B0DA8 ba12c7b1
	ldrsh    r1, [r7, #0x2a]          ; 020B0DAC fa12d7e1
	ldr      r0, [pc, #0x1d8]         ; 020B0DB0 d8019fe5
	cmp      r1, r0                   ; 020B0DB4 000051e1
	strhgt   r0, [r7, #0x2a]          ; 020B0DB8 ba02c7c1
	bgt      .loc_020B0DC8            ; 020B0DBC 010000ca
	cmp      r1, #1                   ; 020B0DC0 010051e3
	strhlt   r5, [r7, #0x2a]          ; 020B0DC4 ba52c7b1
.loc_020B0DC8:
	ldrsh    r2, [r7, #0x2a]          ; 020B0DC8 fa22d7e1
	ldr      r0, [r6]                 ; 020B0DCC 000096e5
	mov      r1, #1                   ; 020B0DD0 0110a0e3
	strh     r2, [r7, #0x28]          ; 020B0DD4 b822c7e1
	ldrh     r0, [r0, #0x12]          ; 020B0DD8 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0DDC 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0DE0 a00ea0e1
	bl       DigimonSub_020CF7AC      ; 020B0DE4 707a00eb
	ldrsh    r1, [r7, #0x2e]          ; 020B0DE8 fe12d7e1
	ldr      r2, [r6]                 ; 020B0DEC 002096e5
	mul      r3, r1, r0               ; 020B0DF0 910003e0
	lsr      r0, r3, #0x1f            ; 020B0DF4 a30fa0e1
	smull    r1, r3, r4, r3           ; 020B0DF8 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B0DFC c33280e0
	strh     r3, [r7, #0x2e]          ; 020B0E00 be32c7e1
	ldrsh    r1, [r2, #8]             ; 020B0E04 f810d2e1
	ldrsh    r0, [r7, #0x2e]          ; 020B0E08 fe02d7e1
	cmp      r0, r1                   ; 020B0E0C 010050e1
	strhlt   r1, [r7, #0x2e]          ; 020B0E10 be12c7b1
	ldrsh    r1, [r7, #0x2e]          ; 020B0E14 fe12d7e1
	ldr      r0, [pc, #0x170]         ; 020B0E18 70019fe5
	cmp      r1, r0                   ; 020B0E1C 000051e1
	strhgt   r0, [r7, #0x2e]          ; 020B0E20 be02c7c1
	bgt      .loc_020B0E30            ; 020B0E24 010000ca
	cmp      r1, #1                   ; 020B0E28 010051e3
	strhlt   r5, [r7, #0x2e]          ; 020B0E2C be52c7b1
.loc_020B0E30:
	ldrsh    r2, [r7, #0x2e]          ; 020B0E30 fe22d7e1
	ldr      r0, [r6]                 ; 020B0E34 000096e5
	mov      r1, #2                   ; 020B0E38 0210a0e3
	strh     r2, [r7, #0x2c]          ; 020B0E3C bc22c7e1
	ldrh     r0, [r0, #0x12]          ; 020B0E40 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0E44 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0E48 a00ea0e1
	bl       DigimonSub_020CF7AC      ; 020B0E4C 567a00eb
	ldrsh    r1, [r7, #0x30]          ; 020B0E50 f013d7e1
	ldr      r2, [r6]                 ; 020B0E54 002096e5
	mul      r3, r1, r0               ; 020B0E58 910003e0
	lsr      r0, r3, #0x1f            ; 020B0E5C a30fa0e1
	smull    r1, r3, r4, r3           ; 020B0E60 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B0E64 c33280e0
	strh     r3, [r7, #0x30]          ; 020B0E68 b033c7e1
	ldrsh    r1, [r2, #0xa]           ; 020B0E6C fa10d2e1
	ldrsh    r0, [r7, #0x30]          ; 020B0E70 f003d7e1
	cmp      r0, r1                   ; 020B0E74 010050e1
	strhlt   r1, [r7, #0x30]          ; 020B0E78 b013c7b1
	ldrsh    r1, [r7, #0x30]          ; 020B0E7C f013d7e1
	ldr      r0, [pc, #0x10c]         ; 020B0E80 0c019fe5
	cmp      r1, r0                   ; 020B0E84 000051e1
	strhgt   r0, [r7, #0x30]          ; 020B0E88 b003c7c1
	bgt      .loc_020B0E98            ; 020B0E8C 010000ca
	cmp      r1, #1                   ; 020B0E90 010051e3
	strhlt   r5, [r7, #0x30]          ; 020B0E94 b053c7b1
.loc_020B0E98:
	ldr      r0, [r6]                 ; 020B0E98 000096e5
	mov      r1, #3                   ; 020B0E9C 0310a0e3
	ldrh     r0, [r0, #0x12]          ; 020B0EA0 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0EA4 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0EA8 a00ea0e1
	bl       DigimonSub_020CF7AC      ; 020B0EAC 3e7a00eb
	ldrsh    r1, [r7, #0x32]          ; 020B0EB0 f213d7e1
	ldr      r2, [r6]                 ; 020B0EB4 002096e5
	mul      r3, r1, r0               ; 020B0EB8 910003e0
	lsr      r0, r3, #0x1f            ; 020B0EBC a30fa0e1
	smull    r1, r3, r4, r3           ; 020B0EC0 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B0EC4 c33280e0
	strh     r3, [r7, #0x32]          ; 020B0EC8 b233c7e1
	ldrsh    r1, [r2, #0xc]           ; 020B0ECC fc10d2e1
	ldrsh    r0, [r7, #0x32]          ; 020B0ED0 f203d7e1
	cmp      r0, r1                   ; 020B0ED4 010050e1
	strhlt   r1, [r7, #0x32]          ; 020B0ED8 b213c7b1
	ldrsh    r1, [r7, #0x32]          ; 020B0EDC f213d7e1
	ldr      r0, [pc, #0xac]          ; 020B0EE0 ac009fe5
	cmp      r1, r0                   ; 020B0EE4 000051e1
	strhgt   r0, [r7, #0x32]          ; 020B0EE8 b203c7c1
	bgt      .loc_020B0EF8            ; 020B0EEC 010000ca
	cmp      r1, #1                   ; 020B0EF0 010051e3
	strhlt   r5, [r7, #0x32]          ; 020B0EF4 b253c7b1
.loc_020B0EF8:
	ldr      r0, [r6]                 ; 020B0EF8 000096e5
	mov      r1, #4                   ; 020B0EFC 0410a0e3
	ldrh     r0, [r0, #0x12]          ; 020B0F00 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B0F04 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0F08 a00ea0e1
	bl       DigimonSub_020CF7AC      ; 020B0F0C 267a00eb
	ldrsh    r1, [r7, #0x34]          ; 020B0F10 f413d7e1
	ldr      r2, [r6]                 ; 020B0F14 002096e5
	mul      r3, r1, r0               ; 020B0F18 910003e0
	lsr      r0, r3, #0x1f            ; 020B0F1C a30fa0e1
	smull    r1, r3, r4, r3           ; 020B0F20 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B0F24 c33280e0
	strh     r3, [r7, #0x34]          ; 020B0F28 b433c7e1
	ldrsh    r1, [r2, #0xe]           ; 020B0F2C fe10d2e1
	ldrsh    r0, [r7, #0x34]          ; 020B0F30 f403d7e1
	cmp      r0, r1                   ; 020B0F34 010050e1
	strhlt   r1, [r7, #0x34]          ; 020B0F38 b413c7b1
	ldrsh    r1, [r7, #0x34]          ; 020B0F3C f413d7e1
	ldr      r0, [pc, #0x4c]          ; 020B0F40 4c009fe5
	cmp      r1, r0                   ; 020B0F44 000051e1
	strhgt   r0, [r7, #0x34]          ; 020B0F48 b403c7c1
	bgt      .loc_020B0F58            ; 020B0F4C 010000ca
	cmp      r1, #1                   ; 020B0F50 010051e3
	strhlt   r5, [r7, #0x34]          ; 020B0F54 b453c7b1
.loc_020B0F58:
	ldr      r1, [r6]                 ; 020B0F58 001096e5
	ldrsb    r0, [r7, #0x3d]          ; 020B0F5C dd03d7e1
	ldrsb    r1, [r1, #0x11]          ; 020B0F60 d111d1e1
	cmp      r0, r1                   ; 020B0F64 010050e1
	strblt   r1, [r7, #0x3d]          ; 020B0F68 3d10c7b5
	ldrsb    r0, [r7, #0x3d]          ; 020B0F6C dd03d7e1
	cmp      r0, #0x63                ; 020B0F70 630050e3
	movgt    r0, #0x63                ; 020B0F74 6300a0c3
	strbgt   r0, [r7, #0x3d]          ; 020B0F78 3d00c7c5
	popgt    {r3, r4, r5, r6, r7, pc} ; 020B0F7C f880bdc8
	cmp      r0, #1                   ; 020B0F80 010050e3
	strblt   r5, [r7, #0x3d]          ; 020B0F84 3d50c7b5
	pop      {r3, r4, r5, r6, r7, pc} ; 020B0F88 f880bde8
	.word    0x51EB851F          ; 020B0F8C
	.word    0x0000270F          ; 020B0F90
	.word    0x000003E7          ; 020B0F94


DigimonSub_020B0F98::
; Uses multiply instructions
; arm at 0x020B0F98, 0x27C bytes
; calls: DigimonSub_020CF7D8, DigimonSub_020CF804
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B0F98 f8402de9
	mov      r6, r2                   ; 020B0F9C 0260a0e1
	ldr      r1, [r6]                 ; 020B0FA0 001096e5
	mov      r7, r0                   ; 020B0FA4 0070a0e1
	ldrh     r0, [r1, #0x12]          ; 020B0FA8 b201d1e1
	mov      r1, #0                   ; 020B0FAC 0010a0e3
	mov      r5, #1                   ; 020B0FB0 0150a0e3
	lsl      r0, r0, #0x1d            ; 020B0FB4 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B0FB8 a00ea0e1
	bl       DigimonSub_020CF7D8      ; 020B0FBC 057a00eb
	ldrsh    r1, [r7, #0x2a]          ; 020B0FC0 fa12d7e1
	ldr      r4, [pc, #0x23c]         ; 020B0FC4 3c429fe5
	ldr      r2, [r6]                 ; 020B0FC8 002096e5
	mul      r3, r1, r0               ; 020B0FCC 910003e0
	lsr      r0, r3, #0x1f            ; 020B0FD0 a30fa0e1
	smull    r1, r3, r4, r3           ; 020B0FD4 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B0FD8 c33280e0
	strh     r3, [r7, #0x2a]          ; 020B0FDC ba32c7e1
	ldrsh    r1, [r2, #6]             ; 020B0FE0 f610d2e1
	ldrsh    r0, [r7, #0x2a]          ; 020B0FE4 fa02d7e1
	cmp      r0, r1                   ; 020B0FE8 010050e1
	strhlt   r1, [r7, #0x2a]          ; 020B0FEC ba12c7b1
	ldrsh    r1, [r7, #0x2a]          ; 020B0FF0 fa12d7e1
	ldr      r0, [pc, #0x210]         ; 020B0FF4 10029fe5
	cmp      r1, r0                   ; 020B0FF8 000051e1
	strhgt   r0, [r7, #0x2a]          ; 020B0FFC ba02c7c1
	bgt      .loc_020B100C            ; 020B1000 010000ca
	cmp      r1, #1                   ; 020B1004 010051e3
	strhlt   r5, [r7, #0x2a]          ; 020B1008 ba52c7b1
.loc_020B100C:
	ldrsh    r2, [r7, #0x2a]          ; 020B100C fa22d7e1
	ldr      r0, [r6]                 ; 020B1010 000096e5
	mov      r1, #1                   ; 020B1014 0110a0e3
	strh     r2, [r7, #0x28]          ; 020B1018 b822c7e1
	ldrh     r0, [r0, #0x12]          ; 020B101C b201d0e1
	lsl      r0, r0, #0x1d            ; 020B1020 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B1024 a00ea0e1
	bl       DigimonSub_020CF7D8      ; 020B1028 ea7900eb
	ldrsh    r1, [r7, #0x2e]          ; 020B102C fe12d7e1
	ldr      r2, [r6]                 ; 020B1030 002096e5
	mul      r3, r1, r0               ; 020B1034 910003e0
	lsr      r0, r3, #0x1f            ; 020B1038 a30fa0e1
	smull    r1, r3, r4, r3           ; 020B103C 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B1040 c33280e0
	strh     r3, [r7, #0x2e]          ; 020B1044 be32c7e1
	ldrsh    r1, [r2, #8]             ; 020B1048 f810d2e1
	ldrsh    r0, [r7, #0x2e]          ; 020B104C fe02d7e1
	cmp      r0, r1                   ; 020B1050 010050e1
	strhlt   r1, [r7, #0x2e]          ; 020B1054 be12c7b1
	ldrsh    r1, [r7, #0x2e]          ; 020B1058 fe12d7e1
	ldr      r0, [pc, #0x1a8]         ; 020B105C a8019fe5
	cmp      r1, r0                   ; 020B1060 000051e1
	strhgt   r0, [r7, #0x2e]          ; 020B1064 be02c7c1
	bgt      .loc_020B1074            ; 020B1068 010000ca
	cmp      r1, #1                   ; 020B106C 010051e3
	strhlt   r5, [r7, #0x2e]          ; 020B1070 be52c7b1
.loc_020B1074:
	ldrsh    r2, [r7, #0x2e]          ; 020B1074 fe22d7e1
	ldr      r0, [r6]                 ; 020B1078 000096e5
	mov      r1, #2                   ; 020B107C 0210a0e3
	strh     r2, [r7, #0x2c]          ; 020B1080 bc22c7e1
	ldrh     r0, [r0, #0x12]          ; 020B1084 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B1088 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B108C a00ea0e1
	bl       DigimonSub_020CF7D8      ; 020B1090 d07900eb
	ldrsh    r1, [r7, #0x30]          ; 020B1094 f013d7e1
	ldr      r2, [r6]                 ; 020B1098 002096e5
	mul      r3, r1, r0               ; 020B109C 910003e0
	lsr      r0, r3, #0x1f            ; 020B10A0 a30fa0e1
	smull    r1, r3, r4, r3           ; 020B10A4 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B10A8 c33280e0
	strh     r3, [r7, #0x30]          ; 020B10AC b033c7e1
	ldrsh    r1, [r2, #0xa]           ; 020B10B0 fa10d2e1
	ldrsh    r0, [r7, #0x30]          ; 020B10B4 f003d7e1
	cmp      r0, r1                   ; 020B10B8 010050e1
	strhlt   r1, [r7, #0x30]          ; 020B10BC b013c7b1
	ldrsh    r1, [r7, #0x30]          ; 020B10C0 f013d7e1
	ldr      r0, [pc, #0x144]         ; 020B10C4 44019fe5
	cmp      r1, r0                   ; 020B10C8 000051e1
	strhgt   r0, [r7, #0x30]          ; 020B10CC b003c7c1
	bgt      .loc_020B10DC            ; 020B10D0 010000ca
	cmp      r1, #1                   ; 020B10D4 010051e3
	strhlt   r5, [r7, #0x30]          ; 020B10D8 b053c7b1
.loc_020B10DC:
	ldr      r0, [r6]                 ; 020B10DC 000096e5
	mov      r1, #3                   ; 020B10E0 0310a0e3
	ldrh     r0, [r0, #0x12]          ; 020B10E4 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B10E8 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B10EC a00ea0e1
	bl       DigimonSub_020CF7D8      ; 020B10F0 b87900eb
	ldrsh    r1, [r7, #0x32]          ; 020B10F4 f213d7e1
	ldr      r2, [r6]                 ; 020B10F8 002096e5
	mul      r3, r1, r0               ; 020B10FC 910003e0
	lsr      r0, r3, #0x1f            ; 020B1100 a30fa0e1
	smull    r1, r3, r4, r3           ; 020B1104 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B1108 c33280e0
	strh     r3, [r7, #0x32]          ; 020B110C b233c7e1
	ldrsh    r1, [r2, #0xc]           ; 020B1110 fc10d2e1
	ldrsh    r0, [r7, #0x32]          ; 020B1114 f203d7e1
	cmp      r0, r1                   ; 020B1118 010050e1
	strhlt   r1, [r7, #0x32]          ; 020B111C b213c7b1
	ldrsh    r1, [r7, #0x32]          ; 020B1120 f213d7e1
	ldr      r0, [pc, #0xe4]          ; 020B1124 e4009fe5
	cmp      r1, r0                   ; 020B1128 000051e1
	strhgt   r0, [r7, #0x32]          ; 020B112C b203c7c1
	bgt      .loc_020B113C            ; 020B1130 010000ca
	cmp      r1, #1                   ; 020B1134 010051e3
	strhlt   r5, [r7, #0x32]          ; 020B1138 b253c7b1
.loc_020B113C:
	ldr      r0, [r6]                 ; 020B113C 000096e5
	mov      r1, #4                   ; 020B1140 0410a0e3
	ldrh     r0, [r0, #0x12]          ; 020B1144 b201d0e1
	lsl      r0, r0, #0x1d            ; 020B1148 800ea0e1
	lsr      r0, r0, #0x1d            ; 020B114C a00ea0e1
	bl       DigimonSub_020CF7D8      ; 020B1150 a07900eb
	ldrsh    r1, [r7, #0x34]          ; 020B1154 f413d7e1
	ldr      r2, [r6]                 ; 020B1158 002096e5
	mul      r3, r1, r0               ; 020B115C 910003e0
	lsr      r0, r3, #0x1f            ; 020B1160 a30fa0e1
	smull    r1, r3, r4, r3           ; 020B1164 9413c3e0
	add      r3, r0, r3, asr #5       ; 020B1168 c33280e0
	strh     r3, [r7, #0x34]          ; 020B116C b433c7e1
	ldrsh    r1, [r2, #0xe]           ; 020B1170 fe10d2e1
	ldrsh    r0, [r7, #0x34]          ; 020B1174 f403d7e1
	cmp      r0, r1                   ; 020B1178 010050e1
	strhlt   r1, [r7, #0x34]          ; 020B117C b413c7b1
	ldrsh    r1, [r7, #0x34]          ; 020B1180 f413d7e1
	ldr      r0, [pc, #0x84]          ; 020B1184 84009fe5
	cmp      r1, r0                   ; 020B1188 000051e1
	strhgt   r0, [r7, #0x34]          ; 020B118C b403c7c1
	bgt      .loc_020B119C            ; 020B1190 010000ca
	cmp      r1, #1                   ; 020B1194 010051e3
	strhlt   r5, [r7, #0x34]          ; 020B1198 b453c7b1
.loc_020B119C:
	ldr      r1, [r6]                 ; 020B119C 001096e5
	ldrsb    r0, [r7, #0x3d]          ; 020B11A0 dd03d7e1
	ldrsb    r1, [r1, #0x11]          ; 020B11A4 d111d1e1
	cmp      r0, r1                   ; 020B11A8 010050e1
	strblt   r1, [r7, #0x3d]          ; 020B11AC 3d10c7b5
	ldrsb    r0, [r7, #0x3d]          ; 020B11B0 dd03d7e1
	cmp      r0, #0x63                ; 020B11B4 630050e3
	movgt    r0, #0x63                ; 020B11B8 6300a0c3
	strbgt   r0, [r7, #0x3d]          ; 020B11BC 3d00c7c5
	bgt      .loc_020B11CC            ; 020B11C0 010000ca
	cmp      r0, #1                   ; 020B11C4 010050e3
	strblt   r5, [r7, #0x3d]          ; 020B11C8 3d50c7b5
.loc_020B11CC:
	ldr      r0, [r6]                 ; 020B11CC 000096e5
	ldrsb    r0, [r0, #2]             ; 020B11D0 d200d0e1
	bl       DigimonSub_020CF804      ; 020B11D4 8a7900eb
	ldrsb    r1, [r7, #0x3d]          ; 020B11D8 dd13d7e1
	lsl      r0, r0, #0x18            ; 020B11DC 000ca0e1
	add      r0, r1, r0, asr #24      ; 020B11E0 400c81e0
	strb     r0, [r7, #0x3d]          ; 020B11E4 3d00c7e5
	ldrsb    r0, [r7, #0x3d]          ; 020B11E8 dd03d7e1
	cmp      r0, #0x63                ; 020B11EC 630050e3
	movgt    r0, #0x63                ; 020B11F0 6300a0c3
	strbgt   r0, [r7, #0x3d]          ; 020B11F4 3d00c7c5
	popgt    {r3, r4, r5, r6, r7, pc} ; 020B11F8 f880bdc8
	cmp      r0, #1                   ; 020B11FC 010050e3
	strblt   r5, [r7, #0x3d]          ; 020B1200 3d50c7b5
	pop      {r3, r4, r5, r6, r7, pc} ; 020B1204 f880bde8
	.word    0x51EB851F          ; 020B1208
	.word    0x0000270F          ; 020B120C
	.word    0x000003E7          ; 020B1210


Sub_020B1214::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020B1214, 0x2BC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B1214 f8432de9
	ldrsh    r3, [r0, #0x6a]          ; 020B1218 fa36d0e1
	ldrsh    r6, [r0, #0x2a]          ; 020B121C fa62d0e1
	ldr      r1, [pc, #0x298]         ; 020B1220 98129fe5
	add      r3, r3, r3, lsr #31      ; 020B1224 a33f83e0
	asr      r3, r3, #1               ; 020B1228 c330a0e1
	add      r3, r3, #0x1c4           ; 020B122C 713f83e2
	add      r4, r3, #0x800           ; 020B1230 024b83e2
	mul      r3, r4, r6               ; 020B1234 940603e0
	lsr      r5, r6, #0x1f            ; 020B1238 a65fa0e1
	smull    r6, sb, r1, r6           ; 020B123C 9166c9e0
	lsl      r7, r3, #2               ; 020B1240 0371a0e1
	ldr      r3, [pc, #0x278]         ; 020B1244 78329fe5
	lsr      r6, r7, #0x1f            ; 020B1248 a76fa0e1
	smull    r7, r8, r3, r7           ; 020B124C 9377c8e0
	add      r8, r6, r8, asr #12      ; 020B1250 488686e0
	add      sb, r5, sb, asr #1       ; 020B1254 c99085e0
	add      r5, sb, r8               ; 020B1258 085089e0
	strh     r5, [r0, #0x2a]          ; 020B125C ba52c0e1
	ldr      r6, [r2]                 ; 020B1260 006092e5
	ldrsh    r5, [r0, #0x2a]          ; 020B1264 fa52d0e1
	ldrsh    r6, [r6, #6]             ; 020B1268 f660d6e1
	mov      lr, #1                   ; 020B126C 01e0a0e3
	cmp      r5, r6                   ; 020B1270 060055e1
	strhlt   r6, [r0, #0x2a]          ; 020B1274 ba62c0b1
	ldrsh    r6, [r0, #0x2a]          ; 020B1278 fa62d0e1
	ldr      r5, [pc, #0x244]         ; 020B127C 44529fe5
	cmp      r6, r5                   ; 020B1280 050056e1
	strhgt   r5, [r0, #0x2a]          ; 020B1284 ba52c0c1
	bgt      .loc_020B1294            ; 020B1288 010000ca
	cmp      r6, #1                   ; 020B128C 010056e3
	strhlt   lr, [r0, #0x2a]          ; 020B1290 bae2c0b1
.loc_020B1294:
	ldrsh    r6, [r0, #0x2e]          ; 020B1294 fe62d0e1
	ldrsh    ip, [r0, #0x2a]          ; 020B1298 fac2d0e1
	mul      r5, r4, r6               ; 020B129C 940605e0
	lsl      r7, r5, #2               ; 020B12A0 0571a0e1
	lsr      r5, r6, #0x1f            ; 020B12A4 a65fa0e1
	smull    r6, sb, r1, r6           ; 020B12A8 9166c9e0
	lsr      r6, r7, #0x1f            ; 020B12AC a76fa0e1
	smull    r7, r8, r3, r7           ; 020B12B0 9377c8e0
	add      sb, r5, sb, asr #1       ; 020B12B4 c99085e0
	add      r8, r6, r8, asr #12      ; 020B12B8 488686e0
	add      r5, sb, r8               ; 020B12BC 085089e0
	strh     r5, [r0, #0x2e]          ; 020B12C0 be52c0e1
	ldr      r5, [r2]                 ; 020B12C4 005092e5
	strh     ip, [r0, #0x28]          ; 020B12C8 b8c2c0e1
	ldrsh    r6, [r5, #8]             ; 020B12CC f860d5e1
	ldrsh    r5, [r0, #0x2e]          ; 020B12D0 fe52d0e1
	cmp      r5, r6                   ; 020B12D4 060055e1
	strhlt   r6, [r0, #0x2e]          ; 020B12D8 be62c0b1
	ldrsh    r6, [r0, #0x2e]          ; 020B12DC fe62d0e1
	ldr      r5, [pc, #0x1e0]         ; 020B12E0 e0519fe5
	cmp      r6, r5                   ; 020B12E4 050056e1
	strhgt   r5, [r0, #0x2e]          ; 020B12E8 be52c0c1
	bgt      .loc_020B12F8            ; 020B12EC 010000ca
	cmp      r6, #1                   ; 020B12F0 010056e3
	strhlt   lr, [r0, #0x2e]          ; 020B12F4 bee2c0b1
.loc_020B12F8:
	ldrsh    r6, [r0, #0x30]          ; 020B12F8 f063d0e1
	ldrsh    ip, [r0, #0x2e]          ; 020B12FC fec2d0e1
	mul      r5, r4, r6               ; 020B1300 940605e0
	lsl      r7, r5, #2               ; 020B1304 0571a0e1
	lsr      r5, r6, #0x1f            ; 020B1308 a65fa0e1
	smull    r6, sb, r1, r6           ; 020B130C 9166c9e0
	lsr      r6, r7, #0x1f            ; 020B1310 a76fa0e1
	smull    r7, r8, r3, r7           ; 020B1314 9377c8e0
	add      sb, r5, sb, asr #1       ; 020B1318 c99085e0
	add      r8, r6, r8, asr #12      ; 020B131C 488686e0
	add      r5, sb, r8               ; 020B1320 085089e0
	strh     r5, [r0, #0x30]          ; 020B1324 b053c0e1
	ldr      r5, [r2]                 ; 020B1328 005092e5
	strh     ip, [r0, #0x2c]          ; 020B132C bcc2c0e1
	ldrsh    r6, [r5, #0xa]           ; 020B1330 fa60d5e1
	ldrsh    r5, [r0, #0x30]          ; 020B1334 f053d0e1
	cmp      r5, r6                   ; 020B1338 060055e1
	strhlt   r6, [r0, #0x30]          ; 020B133C b063c0b1
	ldrsh    r6, [r0, #0x30]          ; 020B1340 f063d0e1
	ldr      r5, [pc, #0x180]         ; 020B1344 80519fe5
	cmp      r6, r5                   ; 020B1348 050056e1
	strhgt   r5, [r0, #0x30]          ; 020B134C b053c0c1
	bgt      .loc_020B135C            ; 020B1350 010000ca
	cmp      r6, #1                   ; 020B1354 010056e3
	strhlt   lr, [r0, #0x30]          ; 020B1358 b0e3c0b1
.loc_020B135C:
	ldrsh    r6, [r0, #0x32]          ; 020B135C f263d0e1
	mul      r5, r4, r6               ; 020B1360 940605e0
	lsl      r7, r5, #2               ; 020B1364 0571a0e1
	lsr      r5, r6, #0x1f            ; 020B1368 a65fa0e1
	smull    r6, r8, r1, r6           ; 020B136C 9166c8e0
	lsr      r6, r7, #0x1f            ; 020B1370 a76fa0e1
	smull    ip, r7, r3, r7           ; 020B1374 93c7c7e0
	add      r7, r6, r7, asr #12      ; 020B1378 477686e0
	add      r8, r5, r8, asr #1       ; 020B137C c88085e0
	add      r5, r8, r7               ; 020B1380 075088e0
	strh     r5, [r0, #0x32]          ; 020B1384 b253c0e1
	ldr      r6, [r2]                 ; 020B1388 006092e5
	ldrsh    r5, [r0, #0x32]          ; 020B138C f253d0e1
	ldrsh    r6, [r6, #0xc]           ; 020B1390 fc60d6e1
	cmp      r5, r6                   ; 020B1394 060055e1
	strhlt   r6, [r0, #0x32]          ; 020B1398 b263c0b1
	ldrsh    r6, [r0, #0x32]          ; 020B139C f263d0e1
	ldr      r5, [pc, #0x124]         ; 020B13A0 24519fe5
	cmp      r6, r5                   ; 020B13A4 050056e1
	strhgt   r5, [r0, #0x32]          ; 020B13A8 b253c0c1
	bgt      .loc_020B13B8            ; 020B13AC 010000ca
	cmp      r6, #1                   ; 020B13B0 010056e3
	strhlt   lr, [r0, #0x32]          ; 020B13B4 b2e3c0b1
.loc_020B13B8:
	ldrsh    r6, [r0, #0x34]          ; 020B13B8 f463d0e1
	mul      r5, r4, r6               ; 020B13BC 940605e0
	lsl      r7, r5, #2               ; 020B13C0 0571a0e1
	lsr      r5, r6, #0x1f            ; 020B13C4 a65fa0e1
	smull    r6, r8, r1, r6           ; 020B13C8 9166c8e0
	lsr      r6, r7, #0x1f            ; 020B13CC a76fa0e1
	smull    ip, r7, r3, r7           ; 020B13D0 93c7c7e0
	add      r7, r6, r7, asr #12      ; 020B13D4 477686e0
	add      r8, r5, r8, asr #1       ; 020B13D8 c88085e0
	add      r5, r8, r7               ; 020B13DC 075088e0
	strh     r5, [r0, #0x34]          ; 020B13E0 b453c0e1
	ldr      r6, [r2]                 ; 020B13E4 006092e5
	ldrsh    r5, [r0, #0x34]          ; 020B13E8 f453d0e1
	ldrsh    r6, [r6, #0xe]           ; 020B13EC fe60d6e1
	cmp      r5, r6                   ; 020B13F0 060055e1
	strhlt   r6, [r0, #0x34]          ; 020B13F4 b463c0b1
	ldrsh    r6, [r0, #0x34]          ; 020B13F8 f463d0e1
	ldr      r5, [pc, #0xc8]          ; 020B13FC c8509fe5
	cmp      r6, r5                   ; 020B1400 050056e1
	strhgt   r5, [r0, #0x34]          ; 020B1404 b453c0c1
	bgt      .loc_020B1414            ; 020B1408 010000ca
	cmp      r6, #1                   ; 020B140C 010056e3
	strhlt   lr, [r0, #0x34]          ; 020B1410 b4e3c0b1
.loc_020B1414:
	ldrsb    r7, [r0, #0x3d]          ; 020B1414 dd73d0e1
	mul      r5, r4, r7               ; 020B1418 940705e0
	lsl      r6, r5, #2               ; 020B141C 0561a0e1
	smull    r5, r8, r1, r7           ; 020B1420 9157c8e0
	lsr      ip, r7, #0x1f            ; 020B1424 a7cfa0e1
	lsr      r5, r6, #0x1f            ; 020B1428 a65fa0e1
	smull    r6, r7, r3, r6           ; 020B142C 9366c7e0
	add      r8, ip, r8, asr #1       ; 020B1430 c8808ce0
	add      r7, r5, r7, asr #12      ; 020B1434 477685e0
	add      r5, r8, r7               ; 020B1438 075088e0
	strb     r5, [r0, #0x3d]          ; 020B143C 3d50c0e5
	ldr      r5, [r2]                 ; 020B1440 005092e5
	ldrsb    r2, [r0, #0x3d]          ; 020B1444 dd23d0e1
	ldrsb    r5, [r5, #0x11]          ; 020B1448 d151d5e1
	cmp      r2, r5                   ; 020B144C 050052e1
	strblt   r5, [r0, #0x3d]          ; 020B1450 3d50c0b5
	ldrsb    r2, [r0, #0x3d]          ; 020B1454 dd23d0e1
	cmp      r2, #0x63                ; 020B1458 630052e3
	movgt    r2, #0x63                ; 020B145C 6320a0c3
	strbgt   r2, [r0, #0x3d]          ; 020B1460 3d20c0c5
	bgt      .loc_020B1470            ; 020B1464 010000ca
	cmp      r2, #1                   ; 020B1468 010052e3
	strblt   lr, [r0, #0x3d]          ; 020B146C 3de0c0b5
.loc_020B1470:
	ldrsh    r6, [r0, #0x38]          ; 020B1470 f863d0e1
	mul      r2, r4, r6               ; 020B1474 940602e0
	lsl      r5, r2, #2               ; 020B1478 0251a0e1
	lsr      r2, r6, #0x1f            ; 020B147C a62fa0e1
	smull    r4, r6, r1, r6           ; 020B1480 9146c6e0
	lsr      r1, r5, #0x1f            ; 020B1484 a51fa0e1
	smull    r4, r5, r3, r5           ; 020B1488 9345c5e0
	add      r6, r2, r6, asr #1       ; 020B148C c66082e0
	add      r5, r1, r5, asr #12      ; 020B1490 455681e0
	add      r1, r6, r5               ; 020B1494 051086e0
	strh     r1, [r0, #0x38]          ; 020B1498 b813c0e1
	ldrsh    r1, [r0, #0x38]          ; 020B149C f813d0e1
	cmp      r1, #0xff                ; 020B14A0 ff0051e3
	movgt    r1, #0xff                ; 020B14A4 ff10a0c3
	strhgt   r1, [r0, #0x38]          ; 020B14A8 b813c0c1
	popgt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B14AC f883bdc8
	cmp      r1, #0                   ; 020B14B0 000051e3
	movlt    r1, #0                   ; 020B14B4 0010a0b3
	strhlt   r1, [r0, #0x38]          ; 020B14B8 b813c0b1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B14BC f883bde8
	.word    0x66666667          ; 020B14C0
	.word    0x68DB8BAD          ; 020B14C4
	.word    0x0000270F          ; 020B14C8
	.word    0x000003E7          ; 020B14CC


DigimonSub_020B14D0::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B14D0, 0x2C bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      r3, #0                   ; 020B14D0 0030a0e3
.loc_020B14D4:
	add      r2, r0, r3, lsl #1       ; 020B14D4 832080e0
	ldrsh    r2, [r2, #0x46]          ; 020B14D8 f624d2e1
	cmp      r1, r2                   ; 020B14DC 020051e1
	moveq    r0, #1                   ; 020B14E0 0100a003
	bxeq     lr                       ; 020B14E4 1eff2f01
	add      r3, r3, #1               ; 020B14E8 013083e2
	cmp      r3, #4                   ; 020B14EC 040053e3
	blt      .loc_020B14D4            ; 020B14F0 f7ffffba
	mov      r0, #0                   ; 020B14F4 0000a0e3
	bx       lr                       ; 020B14F8 1eff2fe1


DigimonSub_020B14FC::
; Contains a loop
; arm at 0x020B14FC, 0xEC bytes
; calls: SpeciesGetInfo, SkillGetRecord, DigimonSub_020B14D0, Sub_020AD768
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B14FC f84f2de9
	mov      r4, r0                   ; 020B1500 0040a0e1
	ldrsh    r0, [r4, #0xc]           ; 020B1504 fc00d4e1
	mov      r6, #0                   ; 020B1508 0060a0e3
	mov      r5, r6                   ; 020B150C 0650a0e1
	mov      fp, r6                   ; 020B1510 06b0a0e1
	bl       SpeciesGetInfo           ; 020B1514 afecffeb
	mov      r8, r0                   ; 020B1518 0080a0e1
	mov      sb, r6                   ; 020B151C 0690a0e1
	mov      r7, #1                   ; 020B1520 0170a0e3
.loc_020B1524:
	ldr      r0, [r8]                 ; 020B1524 000098e5
	add      r0, r0, sb, lsl #1       ; 020B1528 890080e0
	ldrsh    sl, [r0, #0x1e]          ; 020B152C fea1d0e1
	cmp      sl, #0                   ; 020B1530 00005ae3
	blt      .loc_020B15D8            ; 020B1534 270000ba
	mov      r0, sl                   ; 020B1538 0a00a0e1
	bl       SkillGetRecord           ; 020B153C b9ecffeb
	ldr      r0, [r0]                 ; 020B1540 000090e5
	ldrsb    r1, [r4, #0x3c]          ; 020B1544 dc13d4e1
	ldrsb    r0, [r0]                 ; 020B1548 d000d0e1
	cmp      r1, r0                   ; 020B154C 000051e1
	bne      .loc_020B15D8            ; 020B1550 2000001a
	mov      r0, r4                   ; 020B1554 0400a0e1
	mov      r1, sl                   ; 020B1558 0a10a0e1
	bl       DigimonSub_020B14D0      ; 020B155C dbffffeb
	cmp      r0, #0                   ; 020B1560 000050e3
	bne      .loc_020B15D8            ; 020B1564 1b00001a
	ldrb     r0, [r4, #0x21]          ; 020B1568 2100d4e5
	lsl      sl, r7, sb               ; 020B156C 17a9a0e1
	tst      r0, r7, lsl sb           ; 020B1570 170910e1
	bne      .loc_020B15D8            ; 020B1574 1700001a
	ldrsh    r0, [r4, #0xc]           ; 020B1578 fc00d4e1
	bl       Sub_020AD768             ; 020B157C 79f0ffeb
	mov      r1, r7                   ; 020B1580 0710a0e1
	cmp      sb, #0                   ; 020B1584 000059e3
	bne      .loc_020B1594            ; 020B1588 0100001a
	cmp      r0, #0                   ; 020B158C 000050e3
	movlt    r1, r6                   ; 020B1590 0610a0b1
.loc_020B1594:
	cmp      sb, #1                   ; 020B1594 010059e3
	bne      .loc_020B15A4            ; 020B1598 0100001a
	cmp      r0, #1                   ; 020B159C 010050e3
	movlt    r1, r5                   ; 020B15A0 0510a0b1
.loc_020B15A4:
	cmp      sb, #2                   ; 020B15A4 020059e3
	bne      .loc_020B15B4            ; 020B15A8 0100001a
	cmp      r0, #3                   ; 020B15AC 030050e3
	movlt    r1, fp                   ; 020B15B0 0b10a0b1
.loc_020B15B4:
	cmp      sb, #3                   ; 020B15B4 030059e3
	bne      .loc_020B15C4            ; 020B15B8 0100001a
	cmp      r0, #5                   ; 020B15BC 050050e3
	movlt    r1, #0                   ; 020B15C0 0010a0b3
.loc_020B15C4:
	cmp      r1, #0                   ; 020B15C4 000051e3
	ldrbne   r1, [r4, #0x21]          ; 020B15C8 2110d415
	andne    r0, sl, #0xff            ; 020B15CC ff000a12
	orrne    r0, r1, r0               ; 020B15D0 00008111
	strbne   r0, [r4, #0x21]          ; 020B15D4 2100c415
.loc_020B15D8:
	add      sb, sb, #1               ; 020B15D8 019089e2
	cmp      sb, #4                   ; 020B15DC 040059e3
	blt      .loc_020B1524            ; 020B15E0 cfffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B15E4 f88fbde8


DigimonSub_020B15E8::
; Leaf function (calls nothing)
; arm at 0x020B15E8, 0x20 bytes
; called from 1 known site(s)
	.arm
	mvn      r1, #0                   ; 020B15E8 0010e0e3
	strh     r1, [r0]                 ; 020B15EC b010c0e1
	strh     r1, [r0, #2]             ; 020B15F0 b210c0e1
	strh     r1, [r0, #4]             ; 020B15F4 b410c0e1
	strh     r1, [r0, #6]             ; 020B15F8 b610c0e1
	strh     r1, [r0, #8]             ; 020B15FC b810c0e1
	strh     r1, [r0, #0xa]           ; 020B1600 ba10c0e1
	bx       lr                       ; 020B1604 1eff2fe1


BagGetSlot::
; Leaf function (calls nothing)
; arm at 0x020B1608, 0xAC bytes
; called from 5 known site(s)
	.arm
	ldrsb    r2, [r2]                 ; 020B1608 d020d2e1
	cmp      r2, #6                   ; 020B160C 060052e3
	addls    pc, pc, r2, lsl #2       ; 020B1610 02f18f90
	b        .loc_020B16A4            ; 020B1614 220000ea
.loc_020B1618:
	b        .loc_020B1634            ; 020B1618 050000ea
.loc_020B161C:
	b        .loc_020B163C            ; 020B161C 060000ea
.loc_020B1620:
	b        .loc_020B164C            ; 020B1620 090000ea
.loc_020B1624:
	b        .loc_020B165C            ; 020B1624 0c0000ea
.loc_020B1628:
	b        .loc_020B166C            ; 020B1628 0f0000ea
.loc_020B162C:
	b        .loc_020B1684            ; 020B162C 140000ea
.loc_020B1630:
	b        .loc_020B169C            ; 020B1630 190000ea
.loc_020B1634:
	add      r0, r0, r1               ; 020B1634 010080e0
	bx       lr                       ; 020B1638 1eff2fe1
.loc_020B163C:
	add      r2, r0, #0x18            ; 020B163C 182080e2
	sub      r0, r1, #0x18            ; 020B1640 180041e2
	add      r0, r2, r0               ; 020B1644 000082e0
	bx       lr                       ; 020B1648 1eff2fe1
.loc_020B164C:
	add      r2, r0, #0x9c            ; 020B164C 9c2080e2
	sub      r0, r1, #0x9c            ; 020B1650 9c0041e2
	add      r0, r2, r0               ; 020B1654 000082e0
	bx       lr                       ; 020B1658 1eff2fe1
.loc_020B165C:
	add      r2, r0, #0xe2            ; 020B165C e22080e2
	sub      r0, r1, #0xe2            ; 020B1660 e20041e2
	add      r0, r2, r0               ; 020B1664 000082e0
	bx       lr                       ; 020B1668 1eff2fe1
.loc_020B166C:
	ldr      r2, [pc, #0x38]          ; 020B166C 38209fe5
	add      r0, r0, #0x1e            ; 020B1670 1e0080e2
	add      r3, r0, #0x100           ; 020B1674 013c80e2
	add      r0, r1, r2               ; 020B1678 020081e0
	add      r0, r3, r0               ; 020B167C 000083e0
	bx       lr                       ; 020B1680 1eff2fe1
.loc_020B1684:
	ldr      r2, [pc, #0x24]          ; 020B1684 24209fe5
	add      r0, r0, #0x1b            ; 020B1688 1b0080e2
	add      r3, r0, #0x200           ; 020B168C 023c80e2
	add      r0, r1, r2               ; 020B1690 020081e0
	add      r0, r3, r0               ; 020B1694 000083e0
	bx       lr                       ; 020B1698 1eff2fe1
.loc_020B169C:
	mov      r0, #0                   ; 020B169C 0000a0e3
	bx       lr                       ; 020B16A0 1eff2fe1
.loc_020B16A4:
	mov      r0, #0                   ; 020B16A4 0000a0e3
	bx       lr                       ; 020B16A8 1eff2fe1
	.word    0xFFFFFEE2          ; 020B16AC
	.word    0xFFFFFDE5          ; 020B16B0


BagGetMaxCount::
; Leaf function (calls nothing)
; arm at 0x020B16B4, 0x6C bytes
; called from 2 known site(s)
	.arm
	ldrsb    r0, [r0]                 ; 020B16B4 d000d0e1
	cmp      r0, #6                   ; 020B16B8 060050e3
	addls    pc, pc, r0, lsl #2       ; 020B16BC 00f18f90
	b        .loc_020B1718            ; 020B16C0 140000ea
.loc_020B16C4:
	b        .loc_020B16E0            ; 020B16C4 050000ea
.loc_020B16C8:
	b        .loc_020B16E8            ; 020B16C8 060000ea
.loc_020B16CC:
	b        .loc_020B16F0            ; 020B16CC 070000ea
.loc_020B16D0:
	b        .loc_020B16F8            ; 020B16D0 080000ea
.loc_020B16D4:
	b        .loc_020B1700            ; 020B16D4 090000ea
.loc_020B16D8:
	b        .loc_020B1708            ; 020B16D8 0a0000ea
.loc_020B16DC:
	b        .loc_020B1710            ; 020B16DC 0b0000ea
.loc_020B16E0:
	mov      r0, #0x63                ; 020B16E0 6300a0e3
	bx       lr                       ; 020B16E4 1eff2fe1
.loc_020B16E8:
	mov      r0, #0x63                ; 020B16E8 6300a0e3
	bx       lr                       ; 020B16EC 1eff2fe1
.loc_020B16F0:
	mov      r0, #0x63                ; 020B16F0 6300a0e3
	bx       lr                       ; 020B16F4 1eff2fe1
.loc_020B16F8:
	mov      r0, #9                   ; 020B16F8 0900a0e3
	bx       lr                       ; 020B16FC 1eff2fe1
.loc_020B1700:
	mov      r0, #0x64                ; 020B1700 6400a0e3
	bx       lr                       ; 020B1704 1eff2fe1
.loc_020B1708:
	mov      r0, #0x63                ; 020B1708 6300a0e3
	bx       lr                       ; 020B170C 1eff2fe1
.loc_020B1710:
	mov      r0, #1                   ; 020B1710 0100a0e3
	bx       lr                       ; 020B1714 1eff2fe1
.loc_020B1718:
	mov      r0, #0                   ; 020B1718 0000a0e3
	bx       lr                       ; 020B171C 1eff2fe1


BagInit::
; Leaf function (calls nothing)
; arm at 0x020B1720, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 020B1720 08209fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 020B1724 08c09fe5
	mov      r1, #0                   ; 020B1728 0010a0e3
	bx       ip                       ; 020B172C 1cff2fe1
	.word    0x0000041C          ; 020B1730
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 020B1734


BagGetCount::
; General logic (not yet identified)
; arm at 0x020B1738, 0x6C bytes
; calls: ItemGetRecord, EventFlagTest, BagGetSlot
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B1738 38402de9
	mov      r4, r1                   ; 020B173C 0140a0e1
	mov      r5, r0                   ; 020B1740 0050a0e1
	mov      r0, r4                   ; 020B1744 0400a0e1
	bl       ItemGetRecord            ; 020B1748 65ecffeb
	mov      r2, r0                   ; 020B174C 0020a0e1
	ldrsb    r0, [r2]                 ; 020B1750 d000d2e1
	cmp      r0, #6                   ; 020B1754 060050e3
	bne      .loc_020B1788            ; 020B1758 0a00001a
	ldr      r0, [r2, #0xc]           ; 020B175C 0c0092e5
	ldr      r0, [r0]                 ; 020B1760 000090e5
	cmp      r0, #0                   ; 020B1764 000050e3
	blt      .loc_020B1780            ; 020B1768 040000ba
	bl       EventFlagTest            ; 020B176C 5aeeffeb
	cmp      r0, #0                   ; 020B1770 000050e3
	movne    r0, #1                   ; 020B1774 0100a013
	moveq    r0, #0                   ; 020B1778 0000a003
	pop      {r3, r4, r5, pc}         ; 020B177C 3880bde8
.loc_020B1780:
	mov      r0, #0                   ; 020B1780 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020B1784 3880bde8
.loc_020B1788:
	mov      r0, r5                   ; 020B1788 0500a0e1
	mov      r1, r4                   ; 020B178C 0410a0e1
	bl       BagGetSlot               ; 020B1790 9cffffeb
	ldrb     r0, [r0]                 ; 020B1794 0000d0e5
	lsl      r0, r0, #0x18            ; 020B1798 000ca0e1
	lsr      r0, r0, #0x19            ; 020B179C a00ca0e1
	pop      {r3, r4, r5, pc}         ; 020B17A0 3880bde8


BagSetCount::
; General logic (not yet identified)
; arm at 0x020B17A4, 0xC0 bytes
; calls: ItemGetRecord, EventFlagTest, EventFlagClear, EventFlagSet, BagGetMaxCount, BagGetSlot
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B17A4 f8402de9
	mov      r6, r1                   ; 020B17A8 0160a0e1
	mov      r7, r0                   ; 020B17AC 0070a0e1
	mov      r0, r6                   ; 020B17B0 0600a0e1
	mov      r4, r2                   ; 020B17B4 0240a0e1
	bl       ItemGetRecord            ; 020B17B8 49ecffeb
	mov      r5, r0                   ; 020B17BC 0050a0e1
	ldrsb    r1, [r5]                 ; 020B17C0 d010d5e1
	cmp      r1, #6                   ; 020B17C4 060051e3
	bne      .loc_020B180C            ; 020B17C8 0f00001a
	ldr      r0, [r5, #0xc]           ; 020B17CC 0c0095e5
	ldr      r0, [r0]                 ; 020B17D0 000090e5
	cmp      r0, #0                   ; 020B17D4 000050e3
	movlt    r0, #0                   ; 020B17D8 0000a0b3
	poplt    {r3, r4, r5, r6, r7, pc} ; 020B17DC f880bdb8
	cmp      r4, #0                   ; 020B17E0 000054e3
	bgt      .loc_020B1800            ; 020B17E4 050000ca
	bl       EventFlagTest            ; 020B17E8 3beeffeb
	ldr      r0, [r5, #0xc]           ; 020B17EC 0c0095e5
	ldr      r0, [r0]                 ; 020B17F0 000090e5
	bl       EventFlagClear           ; 020B17F4 28eeffeb
	mov      r4, #0                   ; 020B17F8 0040a0e3
	b        .loc_020B185C            ; 020B17FC 160000ea
.loc_020B1800:
	bl       EventFlagSet             ; 020B1800 15eeffeb
	mov      r4, #1                   ; 020B1804 0140a0e3
	b        .loc_020B185C            ; 020B1808 130000ea
.loc_020B180C:
	bl       BagGetMaxCount           ; 020B180C a8ffffeb
	cmp      r4, r0                   ; 020B1810 000054e1
	movgt    r4, r0                   ; 020B1814 0040a0c1
	cmp      r4, #0                   ; 020B1818 000054e3
	movlt    r4, #0                   ; 020B181C 0040a0b3
	mov      r0, r7                   ; 020B1820 0700a0e1
	mov      r1, r6                   ; 020B1824 0610a0e1
	mov      r2, r5                   ; 020B1828 0520a0e1
	bl       BagGetSlot               ; 020B182C 75ffffeb
	cmp      r4, #0x7f                ; 020B1830 7f0054e3
	movgt    r4, #0x7f                ; 020B1834 7f40a0c3
	bgt      .loc_020B1844            ; 020B1838 010000ca
	cmp      r4, #0                   ; 020B183C 000054e3
	movlt    r4, #0                   ; 020B1840 0040a0b3
.loc_020B1844:
	ldrb     r2, [r0]                 ; 020B1844 0020d0e5
	and      r1, r4, #0xff            ; 020B1848 ff1004e2
	lsl      r1, r1, #0x19            ; 020B184C 811ca0e1
	bic      r2, r2, #0xfe            ; 020B1850 fe20c2e3
	orr      r1, r2, r1, lsr #24      ; 020B1854 211c82e1
	strb     r1, [r0]                 ; 020B1858 0010c0e5
.loc_020B185C:
	mov      r0, r4                   ; 020B185C 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020B1860 f880bde8


InventorySub_020B1864::
; General logic (not yet identified)
; arm at 0x020B1864, 0xCC bytes
; calls: ItemGetRecord, EventFlagClear, EventFlagSet, BagGetSlot, BagGetMaxCount
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B1864 f8402de9
	mov      r4, r1                   ; 020B1868 0140a0e1
	mov      r7, r0                   ; 020B186C 0070a0e1
	mov      r0, r4                   ; 020B1870 0400a0e1
	mov      r5, r2                   ; 020B1874 0250a0e1
	bl       ItemGetRecord            ; 020B1878 19ecffeb
	mov      r6, r0                   ; 020B187C 0060a0e1
	ldrsb    r0, [r6]                 ; 020B1880 d000d6e1
	cmp      r0, #6                   ; 020B1884 060050e3
	bne      .loc_020B18C0            ; 020B1888 0c00001a
	ldr      r0, [r6, #0xc]           ; 020B188C 0c0096e5
	ldr      r0, [r0]                 ; 020B1890 000090e5
	cmp      r0, #0                   ; 020B1894 000050e3
	movlt    r0, #0                   ; 020B1898 0000a0b3
	poplt    {r3, r4, r5, r6, r7, pc} ; 020B189C f880bdb8
	cmp      r5, #0                   ; 020B18A0 000055e3
	bgt      .loc_020B18B4            ; 020B18A4 020000ca
	bl       EventFlagClear           ; 020B18A8 fbedffeb
	mov      r5, #0                   ; 020B18AC 0050a0e3
	b        .loc_020B1928            ; 020B18B0 1c0000ea
.loc_020B18B4:
	bl       EventFlagSet             ; 020B18B4 e8edffeb
	mov      r5, #1                   ; 020B18B8 0150a0e3
	b        .loc_020B1928            ; 020B18BC 190000ea
.loc_020B18C0:
	mov      r0, r7                   ; 020B18C0 0700a0e1
	mov      r1, r4                   ; 020B18C4 0410a0e1
	mov      r2, r6                   ; 020B18C8 0620a0e1
	bl       BagGetSlot               ; 020B18CC 4dffffeb
	mov      r4, r0                   ; 020B18D0 0040a0e1
	mov      r0, r6                   ; 020B18D4 0600a0e1
	bl       BagGetMaxCount           ; 020B18D8 75ffffeb
	ldrb     r1, [r4]                 ; 020B18DC 0010d4e5
	lsl      r1, r1, #0x18            ; 020B18E0 011ca0e1
	add      r5, r5, r1, lsr #25      ; 020B18E4 a15c85e0
	cmp      r5, r0                   ; 020B18E8 000055e1
	movgt    r5, r0                   ; 020B18EC 0050a0c1
	bgt      .loc_020B18FC            ; 020B18F0 010000ca
	cmp      r5, #0                   ; 020B18F4 000055e3
	movlt    r5, #0                   ; 020B18F8 0050a0b3
.loc_020B18FC:
	cmp      r5, #0x7f                ; 020B18FC 7f0055e3
	movgt    r5, #0x7f                ; 020B1900 7f50a0c3
	bgt      .loc_020B1910            ; 020B1904 010000ca
	cmp      r5, #0                   ; 020B1908 000055e3
	movlt    r5, #0                   ; 020B190C 0050a0b3
.loc_020B1910:
	ldrb     r1, [r4]                 ; 020B1910 0010d4e5
	and      r0, r5, #0xff            ; 020B1914 ff0005e2
	lsl      r0, r0, #0x19            ; 020B1918 800ca0e1
	bic      r1, r1, #0xfe            ; 020B191C fe10c1e3
	orr      r0, r1, r0, lsr #24      ; 020B1920 200c81e1
	strb     r0, [r4]                 ; 020B1924 0000c4e5
.loc_020B1928:
	mov      r0, r5                   ; 020B1928 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020B192C f880bde8


BagItemMarkNew::
; General logic (not yet identified)
; arm at 0x020B1930, 0x5C bytes
; calls: ItemGetRecord, BagGetSlot
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B1930 38402de9
	mov      r4, r1                   ; 020B1934 0140a0e1
	mov      r5, r0                   ; 020B1938 0050a0e1
	mov      r0, r4                   ; 020B193C 0400a0e1
	bl       ItemGetRecord            ; 020B1940 e7ebffeb
	mov      r2, r0                   ; 020B1944 0020a0e1
	ldrsb    r0, [r2]                 ; 020B1948 d000d2e1
	cmp      r0, #6                   ; 020B194C 060050e3
	moveq    r0, #0                   ; 020B1950 0000a003
	popeq    {r3, r4, r5, pc}         ; 020B1954 3880bd08
	mov      r0, r5                   ; 020B1958 0500a0e1
	mov      r1, r4                   ; 020B195C 0410a0e1
	bl       BagGetSlot               ; 020B1960 28ffffeb
	ldrb     r1, [r0]                 ; 020B1964 0010d0e5
	lsl      r2, r1, #0x1f            ; 020B1968 812fa0e1
	lsr      r2, r2, #0x1f            ; 020B196C a22fa0e1
	cmp      r2, #1                   ; 020B1970 010052e3
	bicne    r1, r1, #1               ; 020B1974 0110c113
	moveq    r0, #0                   ; 020B1978 0000a003
	orrne    r1, r1, #1               ; 020B197C 01108113
	strbne   r1, [r0]                 ; 020B1980 0010c015
	movne    r0, #1                   ; 020B1984 0100a013
	pop      {r3, r4, r5, pc}         ; 020B1988 3880bde8


BagItemIsNew::
; General logic (not yet identified)
; arm at 0x020B198C, 0x50 bytes
; calls: ItemGetRecord, BagGetSlot
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B198C 38402de9
	mov      r4, r1                   ; 020B1990 0140a0e1
	mov      r5, r0                   ; 020B1994 0050a0e1
	mov      r0, r4                   ; 020B1998 0400a0e1
	bl       ItemGetRecord            ; 020B199C d0ebffeb
	mov      r2, r0                   ; 020B19A0 0020a0e1
	ldrsb    r0, [r2]                 ; 020B19A4 d000d2e1
	cmp      r0, #6                   ; 020B19A8 060050e3
	moveq    r0, #0                   ; 020B19AC 0000a003
	popeq    {r3, r4, r5, pc}         ; 020B19B0 3880bd08
	mov      r0, r5                   ; 020B19B4 0500a0e1
	mov      r1, r4                   ; 020B19B8 0410a0e1
	bl       BagGetSlot               ; 020B19BC 11ffffeb
	ldrb     r0, [r0]                 ; 020B19C0 0000d0e5
	lsl      r0, r0, #0x1f            ; 020B19C4 800fa0e1
	lsr      r0, r0, #0x1f            ; 020B19C8 a00fa0e1
	cmp      r0, #1                   ; 020B19CC 010050e3
	moveq    r0, #1                   ; 020B19D0 0100a003
	movne    r0, #0                   ; 020B19D4 0000a013
	pop      {r3, r4, r5, pc}         ; 020B19D8 3880bde8


MenuSub_020B19DC::
; Leaf function (calls nothing)
; arm at 0x020B19DC, 0x14 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 020B19DC 000051e3
	ldrlt    r0, [r0, #0x418]         ; 020B19E0 180490b5
	addge    r0, r0, r1               ; 020B19E4 010080a0
	ldrsbge  r0, [r0, #0xfd]          ; 020B19E8 dd0fd0a1
	bx       lr                       ; 020B19EC 1eff2fe1


Sub_020B19F0::
; Leaf function (calls nothing)
; arm at 0x020B19F0, 0x70 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [pc, #0x60]          ; 020B19F0 60209fe5
	add      ip, r0, #0x318           ; 020B19F4 c6cf80e2
	add      r3, r1, r2               ; 020B19F8 023081e0
	ldrsb    r1, [ip, r3]             ; 020B19FC d3109ce1
	add      r1, r1, #1               ; 020B1A00 011081e2
	strb     r1, [ip, r3]             ; 020B1A04 0310cce7
	ldrsb    r1, [ip, r3]             ; 020B1A08 d3109ce1
	cmp      r1, #0x63                ; 020B1A0C 630051e3
	movgt    r1, #0x63                ; 020B1A10 6310a0c3
	strbgt   r1, [ip, r3]             ; 020B1A14 0310ccc7
	bgt      .loc_020B1A28            ; 020B1A18 020000ca
	cmp      r1, #0                   ; 020B1A1C 000051e3
	movlt    r1, #0                   ; 020B1A20 0010a0b3
	strblt   r1, [ip, r3]             ; 020B1A24 0310ccb7
.loc_020B1A28:
	ldr      r2, [r0, #0x418]         ; 020B1A28 182490e5
	ldr      r1, [pc, #0x28]          ; 020B1A2C 28109fe5
	add      r2, r2, #1               ; 020B1A30 012082e2
	str      r2, [r0, #0x418]         ; 020B1A34 182480e5
	cmp      r2, r1                   ; 020B1A38 010052e1
	strgt    r1, [r0, #0x418]         ; 020B1A3C 181480c5
	bgt      .loc_020B1A50            ; 020B1A40 020000ca
	cmp      r2, #0                   ; 020B1A44 000052e3
	movlt    r1, #0                   ; 020B1A48 0010a0b3
	strlt    r1, [r0, #0x418]         ; 020B1A4C 181480b5
.loc_020B1A50:
	ldrsb    r0, [ip, r3]             ; 020B1A50 d3009ce1
	bx       lr                       ; 020B1A54 1eff2fe1
	.word    0xFFFFFDE5          ; 020B1A58
	.word    0x0000270F          ; 020B1A5C


Sub_020B1A60::
; General logic (not yet identified)
; arm at 0x020B1A60, 0x94 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, Sub_020B1C34, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B1A60 70402de9
	mov      r2, r0                   ; 020B1A64 0020a0e1
	mov      r4, r1                   ; 020B1A68 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x70]          ; 020B1A6C 70009fe5
	mov      r1, r2                   ; 020B1A70 0210a0e1
	bl       TaskCreate               ; 020B1A74 6c1dffeb
	ldr      r1, [pc, #0x68]          ; 020B1A78 68109fe5
	; func pointer
	ldr      r2, [pc, #0x68]          ; 020B1A7C 68209fe5
	str      r0, [r1]                 ; 020B1A80 000081e5
	str      r2, [r0, #0x10]          ; 020B1A84 102080e5
	ldr      r1, [pc, #0x60]          ; 020B1A88 60109fe5
	mov      r2, #4                   ; 020B1A8C 0420a0e3
	ldr      r0, [r1]                 ; 020B1A90 000091e5
	mov      r1, #0x12c               ; 020B1A94 4b1fa0e3
	bl       HeapAlloc                ; 020B1A98 0bdbfdeb
	movs     r6, r0                   ; 020B1A9C 0060b0e1
	beq      .loc_020B1AA8            ; 020B1AA0 0000000a
	bl       AllocCountInc            ; 020B1AA4 9b21ffeb
.loc_020B1AA8:
	ldr      r5, [pc, #0x38]          ; 020B1AA8 38509fe5
	mov      r1, #0                   ; 020B1AAC 0010a0e3
	ldr      r0, [r5]                 ; 020B1AB0 000095e5
	mov      r2, #0x12c               ; 020B1AB4 4b2fa0e3
	str      r6, [r0, #0x1c]          ; 020B1AB8 1c6080e5
	ldr      r0, [r5]                 ; 020B1ABC 000095e5
	ldr      r0, [r0, #0x1c]          ; 020B1AC0 1c0090e5
	bl       MiCpuFill8               ; 020B1AC4 2f59fdeb
	bl       Sub_020B1C34             ; 020B1AC8 590000eb
	ldr      r1, [r5]                 ; 020B1ACC 001095e5
	mov      r0, r4                   ; 020B1AD0 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020B1AD4 1c1091e5
	mov      r2, #0x14                ; 020B1AD8 1420a0e3
	bl       MiCpuCopy8               ; 020B1ADC 8759fdeb
	pop      {r4, r5, r6, pc}         ; 020B1AE0 7080bde8
	; func pointer -> Sub_020B1DA0
	.word    0x020B1DA0          ; 020B1AE4
	.word    0x0223A7CC          ; 020B1AE8
	; func pointer -> Sub_020B1C88
	.word    0x020B1C88          ; 020B1AEC
	.word    0x02173614          ; 020B1AF0


Sub_020B1AF4::
; Contains a loop
; arm at 0x020B1AF4, 0x120 bytes
; calls: MiCpuCopy8, Sub_020CA888, Sub_0208D7D4, CanvasClear, GfxResourceFree
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B1AF4 70402de9
	ldr      r6, [pc, #0x110]         ; 020B1AF8 10619fe5
	ldr      r1, [r6]                 ; 020B1AFC 001096e5
	cmp      r1, #0                   ; 020B1B00 000051e3
	popeq    {r4, r5, r6, pc}         ; 020B1B04 7080bd08
	cmp      r0, #0                   ; 020B1B08 000050e3
	bne      .loc_020B1B28            ; 020B1B0C 0500001a
	ldr      r1, [r1, #0x1c]          ; 020B1B10 1c1091e5
	ldrsh    r0, [r1, #0xe4]          ; 020B1B14 f40ed1e1
	cmp      r0, #2                   ; 020B1B18 020050e3
	moveq    r0, #3                   ; 020B1B1C 0300a003
	strheq   r0, [r1, #0xe4]          ; 020B1B20 b40ec101
	pop      {r4, r5, r6, pc}         ; 020B1B24 7080bde8
.loc_020B1B28:
	ldr      r2, [r1, #0x1c]          ; 020B1B28 1c2091e5
	ldrsh    r1, [r2, #0xe4]          ; 020B1B2C f41ed2e1
	cmp      r1, #2                   ; 020B1B30 020051e3
	add      r1, r2, #0x14            ; 020B1B34 141082e2
	mov      r2, #0x34                ; 020B1B38 3420a0e3
	bne      .loc_020B1BF8            ; 020B1B3C 2d00001a
	bl       MiCpuCopy8               ; 020B1B40 6e59fdeb
	ldr      r0, [r6]                 ; 020B1B44 000096e5
	mov      r1, #1                   ; 020B1B48 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020B1B4C 1c0090e5
	mov      r5, #0                   ; 020B1B50 0050a0e3
	strh     r1, [r0, #0xe4]          ; 020B1B54 b41ec0e1
	ldr      r1, [r6]                 ; 020B1B58 001096e5
	mov      r0, r5                   ; 020B1B5C 0500a0e1
	ldr      r2, [r1, #0x1c]          ; 020B1B60 1c2091e5
	mov      r1, #0x10                ; 020B1B64 1010a0e3
	add      r2, r2, #0x48            ; 020B1B68 482082e2
	bl       Sub_020CA888             ; 020B1B6C 456300eb
	mvn      r4, #0                   ; 020B1B70 0040e0e3
.loc_020B1B74:
	ldr      r0, [r6]                 ; 020B1B74 000096e5
	ldr      r0, [r0, #0x1c]          ; 020B1B78 1c0090e5
	add      r0, r0, r5, lsl #2       ; 020B1B7C 050180e0
	ldr      r0, [r0, #0xdc]          ; 020B1B80 dc0090e5
	cmp      r0, r4                   ; 020B1B84 040050e1
	beq      .loc_020B1BA0            ; 020B1B88 0400000a
	bl       Sub_0208D7D4             ; 020B1B8C 106fffeb
	ldr      r0, [r6]                 ; 020B1B90 000096e5
	ldr      r0, [r0, #0x1c]          ; 020B1B94 1c0090e5
	add      r0, r0, r5, lsl #2       ; 020B1B98 050180e0
	str      r4, [r0, #0xdc]          ; 020B1B9C dc4080e5
.loc_020B1BA0:
	add      r0, r5, #1               ; 020B1BA0 010085e2
	lsl      r0, r0, #0x10            ; 020B1BA4 0008a0e1
	asr      r5, r0, #0x10            ; 020B1BA8 4058a0e1
	cmp      r5, #2                   ; 020B1BAC 020055e3
	blt      .loc_020B1B74            ; 020B1BB0 efffffba
	ldr      r4, [pc, #0x54]          ; 020B1BB4 54409fe5
	ldr      r0, [r4]                 ; 020B1BB8 000094e5
	ldr      r1, [r0, #0x1c]          ; 020B1BBC 1c1090e5
	ldrsh    r0, [r1, #0xe6]          ; 020B1BC0 f60ed1e1
	cmp      r0, #0                   ; 020B1BC4 000050e3
	popeq    {r4, r5, r6, pc}         ; 020B1BC8 7080bd08
	add      r0, r1, #0x8c            ; 020B1BCC 8c0081e2
	bl       CanvasClear              ; 020B1BD0 be5dffeb
	ldr      r0, [r4]                 ; 020B1BD4 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B1BD8 1c0090e5
	add      r0, r0, #0x8c            ; 020B1BDC 8c0080e2
	bl       GfxResourceFree          ; 020B1BE0 8c5dffeb
	ldr      r0, [r4]                 ; 020B1BE4 000094e5
	mov      r1, #0                   ; 020B1BE8 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 020B1BEC 1c0090e5
	strh     r1, [r0, #0xe6]          ; 020B1BF0 b61ec0e1
	pop      {r4, r5, r6, pc}         ; 020B1BF4 7080bde8
.loc_020B1BF8:
	bl       MiCpuCopy8               ; 020B1BF8 4059fdeb
	ldr      r0, [r6]                 ; 020B1BFC 000096e5
	mov      r1, #1                   ; 020B1C00 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020B1C04 1c0090e5
	strh     r1, [r0, #0xe4]          ; 020B1C08 b41ec0e1
	pop      {r4, r5, r6, pc}         ; 020B1C0C 7080bde8
	.word    0x0223A7CC          ; 020B1C10


Sub_020B1C14::
; General logic (not yet identified)
; arm at 0x020B1C14, 0x20 bytes
; calls: TaskDelete
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B1C14 08402de9
	ldr      r0, [pc, #0x10]          ; 020B1C18 10009fe5
	ldr      r0, [r0]                 ; 020B1C1C 000090e5
	cmp      r0, #0                   ; 020B1C20 000050e3
	popeq    {r3, pc}                 ; 020B1C24 0880bd08
	bl       TaskDelete               ; 020B1C28 3a1dffeb
	pop      {r3, pc}                 ; 020B1C2C 0880bde8
	.word    0x0223A7CC          ; 020B1C30


Sub_020B1C34::
; Contains a loop
; arm at 0x020B1C34, 0x54 bytes
; calls: Memset_020CA784
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B1C34 38402de9
	ldr      r5, [pc, #0x44]          ; 020B1C38 44509fe5
	mov      r4, #0                   ; 020B1C3C 0040a0e3
	ldr      r1, [r5]                 ; 020B1C40 001095e5
	mov      r0, r4                   ; 020B1C44 0400a0e1
	ldr      r2, [r1, #0x1c]          ; 020B1C48 1c2091e5
	mov      r1, #0x10                ; 020B1C4C 1010a0e3
	add      r2, r2, #0x48            ; 020B1C50 482082e2
	bl       Memset_020CA784          ; 020B1C54 ca6200eb
	mvn      r2, #0                   ; 020B1C58 0020e0e3
.loc_020B1C5C:
	ldr      r1, [r5]                 ; 020B1C5C 001095e5
	add      r0, r4, #1               ; 020B1C60 010084e2
	ldr      r1, [r1, #0x1c]          ; 020B1C64 1c1091e5
	lsl      r0, r0, #0x10            ; 020B1C68 0008a0e1
	add      r1, r1, r4, lsl #2       ; 020B1C6C 041181e0
	asr      r4, r0, #0x10            ; 020B1C70 4048a0e1
	str      r2, [r1, #0xdc]          ; 020B1C74 dc2081e5
	cmp      r4, #2                   ; 020B1C78 020054e3
	blt      .loc_020B1C5C            ; 020B1C7C f6ffffba
	pop      {r3, r4, r5, pc}         ; 020B1C80 3880bde8
	.word    0x0223A7CC          ; 020B1C84


Sub_020B1C88::
; Contains a loop
; arm at 0x020B1C88, 0x118 bytes
; calls: Sub_020CA888, Sub_0208D7D4, CanvasClear, GfxResourceFree, GfxDrawClipped, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020B1C88 78402de9
	sub      sp, sp, #0xc             ; 020B1C8C 0cd04de2
	ldr      r6, [pc, #0x100]         ; 020B1C90 00619fe5
	mov      r5, #0                   ; 020B1C94 0050a0e3
	ldr      r1, [r6]                 ; 020B1C98 001096e5
	mov      r0, r5                   ; 020B1C9C 0500a0e1
	ldr      r2, [r1, #0x1c]          ; 020B1CA0 1c2091e5
	mov      r1, #0x10                ; 020B1CA4 1010a0e3
	add      r2, r2, #0x48            ; 020B1CA8 482082e2
	bl       Sub_020CA888             ; 020B1CAC f56200eb
	mvn      r4, #0                   ; 020B1CB0 0040e0e3
.loc_020B1CB4:
	ldr      r0, [r6]                 ; 020B1CB4 000096e5
	ldr      r0, [r0, #0x1c]          ; 020B1CB8 1c0090e5
	add      r0, r0, r5, lsl #2       ; 020B1CBC 050180e0
	ldr      r0, [r0, #0xdc]          ; 020B1CC0 dc0090e5
	cmp      r0, r4                   ; 020B1CC4 040050e1
	beq      .loc_020B1CE0            ; 020B1CC8 0400000a
	bl       Sub_0208D7D4             ; 020B1CCC c06effeb
	ldr      r0, [r6]                 ; 020B1CD0 000096e5
	ldr      r0, [r0, #0x1c]          ; 020B1CD4 1c0090e5
	add      r0, r0, r5, lsl #2       ; 020B1CD8 050180e0
	str      r4, [r0, #0xdc]          ; 020B1CDC dc4080e5
.loc_020B1CE0:
	add      r0, r5, #1               ; 020B1CE0 010085e2
	lsl      r0, r0, #0x10            ; 020B1CE4 0008a0e1
	asr      r5, r0, #0x10            ; 020B1CE8 4058a0e1
	cmp      r5, #2                   ; 020B1CEC 020055e3
	blt      .loc_020B1CB4            ; 020B1CF0 efffffba
	ldr      r4, [pc, #0x9c]          ; 020B1CF4 9c409fe5
	ldr      r0, [r4]                 ; 020B1CF8 000094e5
	ldr      r1, [r0, #0x1c]          ; 020B1CFC 1c1090e5
	ldrsh    r0, [r1, #0xe6]          ; 020B1D00 f60ed1e1
	cmp      r0, #0                   ; 020B1D04 000050e3
	beq      .loc_020B1D34            ; 020B1D08 0900000a
	add      r0, r1, #0x8c            ; 020B1D0C 8c0081e2
	bl       CanvasClear              ; 020B1D10 6e5dffeb
	ldr      r0, [r4]                 ; 020B1D14 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B1D18 1c0090e5
	add      r0, r0, #0x8c            ; 020B1D1C 8c0080e2
	bl       GfxResourceFree          ; 020B1D20 3c5dffeb
	ldr      r0, [r4]                 ; 020B1D24 000094e5
	mov      r1, #0                   ; 020B1D28 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 020B1D2C 1c0090e5
	strh     r1, [r0, #0xe6]          ; 020B1D30 b61ec0e1
.loc_020B1D34:
	ldr      r4, [pc, #0x5c]          ; 020B1D34 5c409fe5
	mov      r1, #0x20                ; 020B1D38 2010a0e3
	ldr      r2, [r4]                 ; 020B1D3C 002094e5
	mov      r0, #0x14                ; 020B1D40 1400a0e3
	ldr      r5, [r2, #0x1c]          ; 020B1D44 1c5092e5
	mov      r2, #0                   ; 020B1D48 0020a0e3
	str      r1, [sp]                 ; 020B1D4C 00108de5
	stmib    sp, {r0, r2}             ; 020B1D50 05008de9
	ldrsh    r3, [r5, #0xe]           ; 020B1D54 fe30d5e1
	ldm      r5, {r0, r1}             ; 020B1D58 030095e8
	bl       GfxDrawClipped           ; 020B1D5C e42dffeb
	ldr      r0, [r4]                 ; 020B1D60 000094e5
	ldr      r4, [r0, #0x1c]          ; 020B1D64 1c4090e5
	cmp      r4, #0                   ; 020B1D68 000054e3
	beq      .loc_020B1D74            ; 020B1D6C 0000000a
	bl       AllocCountDec            ; 020B1D70 ee20ffeb
.loc_020B1D74:
	ldr      r0, [pc, #0x20]          ; 020B1D74 20009fe5
	mov      r1, r4                   ; 020B1D78 0410a0e1
	ldr      r0, [r0]                 ; 020B1D7C 000090e5
	bl       HeapFree                 ; 020B1D80 5ddafdeb
	ldr      r0, [pc, #0xc]           ; 020B1D84 0c009fe5
	mov      r1, #0                   ; 020B1D88 0010a0e3
	str      r1, [r0]                 ; 020B1D8C 001080e5
	add      sp, sp, #0xc             ; 020B1D90 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020B1D94 7880bde8
	.word    0x0223A7CC          ; 020B1D98
	.word    0x02173614          ; 020B1D9C


Sub_020B1DA0::
; Contains a loop
; arm at 0x020B1DA0, 0x260 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Sub_020B278C, Thunk_02088E5C, Sub_020B2000, Sub_020CA888, Sub_0208D7D4 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B1DA0 f8402de9
	sub      sp, sp, #0x48            ; 020B1DA4 48d04de2
	ldr      r4, [pc, #0x24c]         ; 020B1DA8 4c429fe5
	ldr      r3, [r4]                 ; 020B1DAC 003094e5
	ldr      r1, [r3, #0x1c]          ; 020B1DB0 1c1093e5
	ldrsh    r0, [r1, #0xe4]          ; 020B1DB4 f40ed1e1
	cmp      r0, #1                   ; 020B1DB8 010050e3
	bne      .loc_020B1F08            ; 020B1DBC 5100001a
	mov      r6, #0                   ; 020B1DC0 0060a0e3
	mov      r2, #0x11                ; 020B1DC4 1120a0e3
	mov      r0, #0x14                ; 020B1DC8 1400a0e3
	mov      r1, #0x20                ; 020B1DCC 2010a0e3
	strh     r6, [sp, #0x10]          ; 020B1DD0 b061cde1
	strh     r2, [sp, #0x12]          ; 020B1DD4 b221cde1
	strh     r0, [sp, #0x16]          ; 020B1DD8 b601cde1
	mov      r5, #0x37                ; 020B1DDC 3750a0e3
	strh     r6, [sp, #0xc]           ; 020B1DE0 bc60cde1
	strh     r1, [sp, #0x14]          ; 020B1DE4 b411cde1
	ldr      r1, [r3, #0x1c]          ; 020B1DE8 1c1093e5
	mov      r0, r5                   ; 020B1DEC 0500a0e1
	ldrsh    r1, [r1, #0xe]           ; 020B1DF0 fe10d1e1
	strh     r1, [sp, #0xe]           ; 020B1DF4 be10cde1
	bl       ImageLoad                ; 020B1DF8 ca58ffeb
	ldr      r0, [r4]                 ; 020B1DFC 000094e5
	add      r1, sp, #0x10            ; 020B1E00 10108de2
	ldr      ip, [r0, #0x1c]          ; 020B1E04 1cc090e5
	add      r0, sp, #0xc             ; 020B1E08 0c008de2
	ldrsh    r7, [ip, #8]             ; 020B1E0C f870dce1
	mov      r2, r5                   ; 020B1E10 0520a0e1
	mov      r3, r6                   ; 020B1E14 0630a0e1
	and      r7, r7, #0xff            ; 020B1E18 ff7007e2
	str      r7, [sp]                 ; 020B1E1C 00708de5
	str      r1, [sp, #4]             ; 020B1E20 04108de5
	str      r0, [sp, #8]             ; 020B1E24 08008de5
	ldm      ip, {r0, r1}             ; 020B1E28 03009ce8
	bl       Sub_02087A48             ; 020B1E2C 0557ffeb
	mov      r0, r5                   ; 020B1E30 0500a0e1
	bl       Sub_020881FC             ; 020B1E34 f058ffeb
	bl       Sub_020B278C             ; 020B1E38 530200eb
	ldr      r0, [r4]                 ; 020B1E3C 000094e5
	ldr      r2, [r0, #0x1c]          ; 020B1E40 1c2090e5
	ldrsh    r1, [r2, #0xe6]          ; 020B1E44 f61ed2e1
	cmp      r1, #0                   ; 020B1E48 000051e3
	bne      .loc_020B1EE4            ; 020B1E4C 2400001a
	ldr      r2, [r2]                 ; 020B1E50 002092e5
	sub      r1, r5, #0x38            ; 020B1E54 381045e2
	str      r2, [sp, #0x18]          ; 020B1E58 18208de5
	ldr      r2, [r0, #0x1c]          ; 020B1E5C 1c2090e5
	mov      lr, #7                   ; 020B1E60 07e0a0e3
	ldr      r2, [r2, #4]             ; 020B1E64 042092e5
	mov      ip, #0x78                ; 020B1E68 78c0a0e3
	str      r2, [sp, #0x1c]          ; 020B1E6C 1c208de5
	str      r6, [sp, #0x20]          ; 020B1E70 20608de5
	str      r1, [sp, #0x24]          ; 020B1E74 24108de5
	ldr      r1, [r0, #0x1c]          ; 020B1E78 1c1090e5
	mov      r5, #1                   ; 020B1E7C 0150a0e3
	ldrsh    r1, [r1, #8]             ; 020B1E80 f810d1e1
	mov      r3, #0x1c                ; 020B1E84 1c30a0e3
	mov      r2, #0xe                 ; 020B1E88 0e20a0e3
	add      r1, r1, #1               ; 020B1E8C 011081e2
	and      r7, r1, #0xff            ; 020B1E90 ff7001e2
	mov      r1, #2                   ; 020B1E94 0210a0e3
	strh     r1, [sp, #0x3c]          ; 020B1E98 bc13cde1
	str      r7, [sp, #0x28]          ; 020B1E9C 28708de5
	str      lr, [sp, #0x2c]          ; 020B1EA0 2ce08de5
	str      ip, [sp, #0x34]          ; 020B1EA4 34c08de5
	str      r5, [sp, #0x30]          ; 020B1EA8 30508de5
	strh     r3, [sp, #0x38]          ; 020B1EAC b833cde1
	strh     r2, [sp, #0x3a]          ; 020B1EB0 ba23cde1
	ldr      r2, [r0, #0x1c]          ; 020B1EB4 1c2090e5
	add      r1, sp, #0x18            ; 020B1EB8 18108de2
	ldrsh    r2, [r2, #0xe]           ; 020B1EBC fe20d2e1
	add      r2, r2, #4               ; 020B1EC0 042082e2
	strh     r2, [sp, #0x3e]          ; 020B1EC4 be23cde1
	strh     r6, [sp, #0x40]          ; 020B1EC8 b064cde1
	ldr      r0, [r0, #0x1c]          ; 020B1ECC 1c0090e5
	add      r0, r0, #0x8c            ; 020B1ED0 8c0080e2
	bl       Thunk_02088E5C           ; 020B1ED4 e05bffeb
	ldr      r0, [r4]                 ; 020B1ED8 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B1EDC 1c0090e5
	strh     r5, [r0, #0xe6]          ; 020B1EE0 b65ec0e1
.loc_020B1EE4:
	bl       Sub_020B2000             ; 020B1EE4 450000eb
	ldr      r0, [pc, #0x10c]         ; 020B1EE8 0c019fe5
	add      sp, sp, #0x48            ; 020B1EEC 48d08de2
	ldr      r0, [r0]                 ; 020B1EF0 000090e5
	ldr      r1, [r0, #0x1c]          ; 020B1EF4 1c1090e5
	ldrsh    r0, [r1, #0xe4]          ; 020B1EF8 f40ed1e1
	add      r0, r0, #1               ; 020B1EFC 010080e2
	strh     r0, [r1, #0xe4]          ; 020B1F00 b40ec1e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020B1F04 f880bde8
.loc_020B1F08:
	cmp      r0, #2                   ; 020B1F08 020050e3
	addeq    sp, sp, #0x48            ; 020B1F0C 48d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020B1F10 f880bd08
	cmp      r0, #3                   ; 020B1F14 030050e3
	addne    sp, sp, #0x48            ; 020B1F18 48d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 020B1F1C f880bd18
	mov      r6, #0                   ; 020B1F20 0060a0e3
	mov      r0, r6                   ; 020B1F24 0600a0e1
	add      r2, r1, #0x48            ; 020B1F28 482081e2
	mov      r1, #0x10                ; 020B1F2C 1010a0e3
	bl       Sub_020CA888             ; 020B1F30 546200eb
	mvn      r5, #0                   ; 020B1F34 0050e0e3
.loc_020B1F38:
	ldr      r0, [r4]                 ; 020B1F38 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B1F3C 1c0090e5
	add      r0, r0, r6, lsl #2       ; 020B1F40 060180e0
	ldr      r0, [r0, #0xdc]          ; 020B1F44 dc0090e5
	cmp      r0, r5                   ; 020B1F48 050050e1
	beq      .loc_020B1F64            ; 020B1F4C 0400000a
	bl       Sub_0208D7D4             ; 020B1F50 1f6effeb
	ldr      r0, [r4]                 ; 020B1F54 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B1F58 1c0090e5
	add      r0, r0, r6, lsl #2       ; 020B1F5C 060180e0
	str      r5, [r0, #0xdc]          ; 020B1F60 dc5080e5
.loc_020B1F64:
	add      r0, r6, #1               ; 020B1F64 010086e2
	lsl      r0, r0, #0x10            ; 020B1F68 0008a0e1
	asr      r6, r0, #0x10            ; 020B1F6C 4068a0e1
	cmp      r6, #2                   ; 020B1F70 020056e3
	blt      .loc_020B1F38            ; 020B1F74 efffffba
	ldr      r4, [pc, #0x7c]          ; 020B1F78 7c409fe5
	ldr      r0, [r4]                 ; 020B1F7C 000094e5
	ldr      r1, [r0, #0x1c]          ; 020B1F80 1c1090e5
	ldrsh    r0, [r1, #0xe6]          ; 020B1F84 f60ed1e1
	cmp      r0, #0                   ; 020B1F88 000050e3
	beq      .loc_020B1FB8            ; 020B1F8C 0900000a
	add      r0, r1, #0x8c            ; 020B1F90 8c0081e2
	bl       CanvasClear              ; 020B1F94 cd5cffeb
	ldr      r0, [r4]                 ; 020B1F98 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B1F9C 1c0090e5
	add      r0, r0, #0x8c            ; 020B1FA0 8c0080e2
	bl       GfxResourceFree          ; 020B1FA4 9b5cffeb
	ldr      r0, [r4]                 ; 020B1FA8 000094e5
	mov      r1, #0                   ; 020B1FAC 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 020B1FB0 1c0090e5
	strh     r1, [r0, #0xe6]          ; 020B1FB4 b61ec0e1
.loc_020B1FB8:
	ldr      r4, [pc, #0x3c]          ; 020B1FB8 3c409fe5
	mov      r1, #0x20                ; 020B1FBC 2010a0e3
	ldr      r2, [r4]                 ; 020B1FC0 002094e5
	mov      r0, #0x14                ; 020B1FC4 1400a0e3
	ldr      r5, [r2, #0x1c]          ; 020B1FC8 1c5092e5
	mov      r2, #0                   ; 020B1FCC 0020a0e3
	str      r1, [sp]                 ; 020B1FD0 00108de5
	stmib    sp, {r0, r2}             ; 020B1FD4 05008de9
	ldrsh    r3, [r5, #0xe]           ; 020B1FD8 fe30d5e1
	ldm      r5, {r0, r1}             ; 020B1FDC 030095e8
	bl       GfxDrawClipped           ; 020B1FE0 432dffeb
	ldr      r0, [r4]                 ; 020B1FE4 000094e5
	mov      r1, #2                   ; 020B1FE8 0210a0e3
	ldr      r0, [r0, #0x1c]          ; 020B1FEC 1c0090e5
	strh     r1, [r0, #0xe4]          ; 020B1FF0 b41ec0e1
	add      sp, sp, #0x48            ; 020B1FF4 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020B1FF8 f880bde8
	.word    0x0223A7CC          ; 020B1FFC


Sub_020B2000::
; References strings: "Attack" | "Defense" | "Speed"
; arm at 0x020B2000, 0x78C bytes
; calls: Sub_0207EF80, CanvasClear, CanvasDrawText, CanvasUpload, NumberToText
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B2000 f84f2de9
	sub      sp, sp, #8               ; 020B2004 08d04de2
	ldr      r7, [pc, #0x754]         ; 020B2008 54779fe5
	mov      fp, #4                   ; 020B200C 04b0a0e3
	ldr      r0, [r7]                 ; 020B2010 000097e5
	mov      r4, #0                   ; 020B2014 0040a0e3
	ldr      r2, [r0, #0x1c]          ; 020B2018 1c2090e5
	mov      sb, #0x50                ; 020B201C 5090a0e3
	ldrsh    r0, [r2, #0xe6]          ; 020B2020 f60ed2e1
	mov      r8, #7                   ; 020B2024 0780a0e3
	cmp      r0, #0                   ; 020B2028 000050e3
	addeq    sp, sp, #8               ; 020B202C 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B2030 f88fbd08
	ldrsh    r1, [r2, #8]             ; 020B2034 f810d2e1
	mov      r5, #1                   ; 020B2038 0150a0e3
	ldr      r0, [r2]                 ; 020B203C 000092e5
	add      r1, r1, #1               ; 020B2040 011081e2
	lsl      r1, r1, #0x14            ; 020B2044 011aa0e1
	lsr      r1, r1, #0x10            ; 020B2048 2118a0e1
	ldr      r3, [pc, #0x714]         ; 020B204C 14379fe5
	mov      r2, r5                   ; 020B2050 0520a0e1
	add      r1, r1, #0xd             ; 020B2054 0d1081e2
	bl       Sub_0207EF80             ; 020B2058 c833ffeb
	ldr      r0, [r7]                 ; 020B205C 000097e5
	ldr      r3, [pc, #0x704]         ; 020B2060 04379fe5
	ldr      r0, [r0, #0x1c]          ; 020B2064 1c0090e5
	mov      r2, r5                   ; 020B2068 0520a0e1
	ldrsh    r1, [r0, #8]             ; 020B206C f810d0e1
	ldr      r0, [r0]                 ; 020B2070 000090e5
	add      r1, r1, #1               ; 020B2074 011081e2
	lsl      r1, r1, #0x14            ; 020B2078 011aa0e1
	lsr      r1, r1, #0x10            ; 020B207C 2118a0e1
	add      r1, r1, #0xe             ; 020B2080 0e1081e2
	bl       Sub_0207EF80             ; 020B2084 bd33ffeb
	ldr      r0, [r7]                 ; 020B2088 000097e5
	ldr      r0, [r0, #0x1c]          ; 020B208C 1c0090e5
	add      r0, r0, #0x8c            ; 020B2090 8c0080e2
	bl       CanvasClear              ; 020B2094 8d5cffeb
	ldr      r0, [r7]                 ; 020B2098 000097e5
	sub      r6, r5, #2               ; 020B209C 026045e2
	ldr      sl, [r0, #0x1c]          ; 020B20A0 1ca090e5
	mov      r5, #8                   ; 020B20A4 0850a0e3
	; ptr 0x021595A4
	ldr      r2, [pc, #0x6c0]         ; 020B20A8 c0269fe5
	str      r6, [sp]                 ; 020B20AC 00608de5
	str      r2, [sp, #4]             ; 020B20B0 04208de5
	mov      r1, r5                   ; 020B20B4 0510a0e1
	add      r0, sl, #0x8c            ; 020B20B8 8c008ae2
	mov      r2, r4                   ; 020B20BC 0420a0e1
	mov      r3, r4                   ; 020B20C0 0430a0e1
	bl       CanvasDrawText           ; 020B20C4 6c5cffeb
	add      r0, sl, #0x8c            ; 020B20C8 8c008ae2
	bl       CanvasUpload             ; 020B20CC 745cffeb
	ldr      r0, [r7]                 ; 020B20D0 000097e5
	; ptr 0x021595AC
	ldr      r3, [pc, #0x698]         ; 020B20D4 98369fe5
	ldr      sl, [r0, #0x1c]          ; 020B20D8 1ca090e5
	mov      r1, r5                   ; 020B20DC 0510a0e1
	str      r6, [sp]                 ; 020B20E0 00608de5
	str      r3, [sp, #4]             ; 020B20E4 04308de5
	mov      r2, #0x10                ; 020B20E8 1020a0e3
	add      r0, sl, #0x8c            ; 020B20EC 8c008ae2
	mov      r3, r4                   ; 020B20F0 0430a0e1
	bl       CanvasDrawText           ; 020B20F4 605cffeb
	add      r0, sl, #0x8c            ; 020B20F8 8c008ae2
	bl       CanvasUpload             ; 020B20FC 685cffeb
	ldr      r0, [r7]                 ; 020B2100 000097e5
	; string "Attack"
	ldr      r3, [pc, #0x66c]         ; 020B2104 6c369fe5
	ldr      sl, [r0, #0x1c]          ; 020B2108 1ca090e5
	mov      r1, r5                   ; 020B210C 0510a0e1
	str      r6, [sp]                 ; 020B2110 00608de5
	str      r3, [sp, #4]             ; 020B2114 04308de5
	mov      r2, #0x20                ; 020B2118 2020a0e3
	add      r0, sl, #0x8c            ; 020B211C 8c008ae2
	mov      r3, r4                   ; 020B2120 0430a0e1
	bl       CanvasDrawText           ; 020B2124 545cffeb
	add      r0, sl, #0x8c            ; 020B2128 8c008ae2
	bl       CanvasUpload             ; 020B212C 5c5cffeb
	ldr      r0, [r7]                 ; 020B2130 000097e5
	; string "Defense"
	ldr      r3, [pc, #0x640]         ; 020B2134 40369fe5
	ldr      sl, [r0, #0x1c]          ; 020B2138 1ca090e5
	mov      r1, r5                   ; 020B213C 0510a0e1
	str      r6, [sp]                 ; 020B2140 00608de5
	str      r3, [sp, #4]             ; 020B2144 04308de5
	mov      r2, #0x30                ; 020B2148 3020a0e3
	add      r0, sl, #0x8c            ; 020B214C 8c008ae2
	mov      r3, r4                   ; 020B2150 0430a0e1
	bl       CanvasDrawText           ; 020B2154 485cffeb
	add      r0, sl, #0x8c            ; 020B2158 8c008ae2
	bl       CanvasUpload             ; 020B215C 505cffeb
	ldr      r0, [r7]                 ; 020B2160 000097e5
	; string "Speed"
	ldr      r3, [pc, #0x614]         ; 020B2164 14369fe5
	ldr      sl, [r0, #0x1c]          ; 020B2168 1ca090e5
	mov      r1, r5                   ; 020B216C 0510a0e1
	str      r6, [sp]                 ; 020B2170 00608de5
	str      r3, [sp, #4]             ; 020B2174 04308de5
	mov      r2, #0x40                ; 020B2178 4020a0e3
	add      r0, sl, #0x8c            ; 020B217C 8c008ae2
	mov      r3, r4                   ; 020B2180 0430a0e1
	bl       CanvasDrawText           ; 020B2184 3c5cffeb
	add      r0, sl, #0x8c            ; 020B2188 8c008ae2
	bl       CanvasUpload             ; 020B218C 445cffeb
	ldr      r0, [r7]                 ; 020B2190 000097e5
	mov      r1, r5                   ; 020B2194 0510a0e1
	ldr      r5, [r0, #0x1c]          ; 020B2198 1c5090e5
	; string "Friendship"
	ldr      sl, [pc, #0x5e0]         ; 020B219C e0a59fe5
	mov      r2, sb                   ; 020B21A0 0920a0e1
	mov      r3, r4                   ; 020B21A4 0430a0e1
	stm      sp, {r6, sl}             ; 020B21A8 40048de8
	add      r0, r5, #0x8c            ; 020B21AC 8c0085e2
	bl       CanvasDrawText           ; 020B21B0 315cffeb
	add      r0, r5, #0x8c            ; 020B21B4 8c0085e2
	bl       CanvasUpload             ; 020B21B8 395cffeb
	ldr      r0, [r7]                 ; 020B21BC 000097e5
	mov      r2, fp                   ; 020B21C0 0b20a0e1
	ldr      r1, [r0, #0x1c]          ; 020B21C4 1c1090e5
	str      r4, [sp]                 ; 020B21C8 00408de5
	ldr      r0, [r1, #0x28]          ; 020B21CC 280091e5
	add      r3, r1, #0xe8            ; 020B21D0 e83081e2
	asr      r1, r0, #0x1f            ; 020B21D4 c01fa0e1
	bl       NumberToText             ; 020B21D8 f6cbffeb
	ldr      r0, [r7]                 ; 020B21DC 000097e5
	mov      r1, sb                   ; 020B21E0 0910a0e1
	ldr      r0, [r0, #0x1c]          ; 020B21E4 1c0090e5
	mov      r2, r4                   ; 020B21E8 0420a0e1
	strb     r8, [r0, #0xac]          ; 020B21EC ac80c0e5
	ldr      r0, [r7]                 ; 020B21F0 000097e5
	mov      r3, r4                   ; 020B21F4 0430a0e1
	ldr      r5, [r0, #0x1c]          ; 020B21F8 1c5090e5
	str      r6, [sp]                 ; 020B21FC 00608de5
	add      r0, r5, #0xe8            ; 020B2200 e80085e2
	str      r0, [sp, #4]             ; 020B2204 04008de5
	add      r0, r5, #0x8c            ; 020B2208 8c0085e2
	bl       CanvasDrawText           ; 020B220C 1a5cffeb
	add      r0, r5, #0x8c            ; 020B2210 8c0085e2
	bl       CanvasUpload             ; 020B2214 225cffeb
	ldr      r0, [r7]                 ; 020B2218 000097e5
	mov      r2, fp                   ; 020B221C 0b20a0e1
	ldr      r1, [r0, #0x1c]          ; 020B2220 1c1090e5
	str      r4, [sp]                 ; 020B2224 00408de5
	ldr      r0, [r1, #0x38]          ; 020B2228 380091e5
	add      r3, r1, #0xe8            ; 020B222C e83081e2
	asr      r1, r0, #0x1f            ; 020B2230 c01fa0e1
	bl       NumberToText             ; 020B2234 dfcbffeb
	ldr      r0, [r7]                 ; 020B2238 000097e5
	mov      r5, #0                   ; 020B223C 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 020B2240 1c0090e5
	mvn      r6, #0                   ; 020B2244 0060e0e3
	strb     r8, [r0, #0xac]          ; 020B2248 ac80c0e5
	ldr      r0, [r7]                 ; 020B224C 000097e5
	ldr      r7, [pc, #0x50c]         ; 020B2250 0c759fe5
	ldr      r2, [r0, #0x1c]          ; 020B2254 1c2090e5
	mov      r3, r5                   ; 020B2258 0530a0e1
	ldr      r1, [r2, #0x28]          ; 020B225C 281092e5
	ldr      r0, [r2, #0x38]          ; 020B2260 380092e5
	cmp      r1, r0                   ; 020B2264 000051e1
	movlt    r0, #0xd                 ; 020B2268 0d00a0b3
	strblt   r0, [r2, #0xac]          ; 020B226C ac00c2b5
	ldr      r0, [r7]                 ; 020B2270 000097e5
	mov      r2, r5                   ; 020B2274 0520a0e1
	ldr      sb, [r0, #0x1c]          ; 020B2278 1c9090e5
	mov      r1, #0xa0                ; 020B227C a010a0e3
	str      r6, [sp]                 ; 020B2280 00608de5
	add      r4, sb, #0xe8            ; 020B2284 e84089e2
	add      r0, sb, #0x8c            ; 020B2288 8c0089e2
	str      r4, [sp, #4]             ; 020B228C 04408de5
	bl       CanvasDrawText           ; 020B2290 f95bffeb
	add      r0, sb, #0x8c            ; 020B2294 8c0089e2
	bl       CanvasUpload             ; 020B2298 015cffeb
	ldr      r0, [r7]                 ; 020B229C 000097e5
	mov      r4, #4                   ; 020B22A0 0440a0e3
	ldr      r1, [r0, #0x1c]          ; 020B22A4 1c1090e5
	mov      r2, r4                   ; 020B22A8 0420a0e1
	str      r5, [sp]                 ; 020B22AC 00508de5
	ldrsh    r0, [r1, #0x2c]          ; 020B22B0 fc02d1e1
	add      r3, r1, #0xe8            ; 020B22B4 e83081e2
	asr      r1, r0, #0x1f            ; 020B22B8 c01fa0e1
	bl       NumberToText             ; 020B22BC bdcbffeb
	ldr      r0, [r7]                 ; 020B22C0 000097e5
	mov      r1, #0x50                ; 020B22C4 5010a0e3
	ldr      r0, [r0, #0x1c]          ; 020B22C8 1c0090e5
	mov      r2, #0x10                ; 020B22CC 1020a0e3
	strb     r8, [r0, #0xac]          ; 020B22D0 ac80c0e5
	ldr      r0, [r7]                 ; 020B22D4 000097e5
	mov      r3, r5                   ; 020B22D8 0530a0e1
	ldr      sb, [r0, #0x1c]          ; 020B22DC 1c9090e5
	str      r6, [sp]                 ; 020B22E0 00608de5
	add      r0, sb, #0xe8            ; 020B22E4 e80089e2
	str      r0, [sp, #4]             ; 020B22E8 04008de5
	add      r0, sb, #0x8c            ; 020B22EC 8c0089e2
	bl       CanvasDrawText           ; 020B22F0 e15bffeb
	add      r0, sb, #0x8c            ; 020B22F4 8c0089e2
	bl       CanvasUpload             ; 020B22F8 e95bffeb
	ldr      r0, [r7]                 ; 020B22FC 000097e5
	mov      r2, r4                   ; 020B2300 0420a0e1
	ldr      r1, [r0, #0x1c]          ; 020B2304 1c1090e5
	str      r5, [sp]                 ; 020B2308 00508de5
	ldrsh    r0, [r1, #0x3c]          ; 020B230C fc03d1e1
	add      r3, r1, #0xe8            ; 020B2310 e83081e2
	asr      r1, r0, #0x1f            ; 020B2314 c01fa0e1
	bl       NumberToText             ; 020B2318 a6cbffeb
	ldr      r0, [r7]                 ; 020B231C 000097e5
	mov      r5, #0                   ; 020B2320 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 020B2324 1c0090e5
	mvn      r6, #0                   ; 020B2328 0060e0e3
	strb     r8, [r0, #0xac]          ; 020B232C ac80c0e5
	ldr      r0, [r7]                 ; 020B2330 000097e5
	ldr      r7, [pc, #0x428]         ; 020B2334 28749fe5
	ldr      r2, [r0, #0x1c]          ; 020B2338 1c2090e5
	mov      r3, r5                   ; 020B233C 0530a0e1
	ldrsh    r1, [r2, #0x2c]          ; 020B2340 fc12d2e1
	ldrsh    r0, [r2, #0x3c]          ; 020B2344 fc03d2e1
	cmp      r1, r0                   ; 020B2348 000051e1
	movlt    r0, #0xd                 ; 020B234C 0d00a0b3
	strblt   r0, [r2, #0xac]          ; 020B2350 ac00c2b5
	ldr      r0, [r7]                 ; 020B2354 000097e5
	mov      r1, #0xa0                ; 020B2358 a010a0e3
	ldr      sb, [r0, #0x1c]          ; 020B235C 1c9090e5
	mov      r2, #0x10                ; 020B2360 1020a0e3
	str      r6, [sp]                 ; 020B2364 00608de5
	add      r4, sb, #0xe8            ; 020B2368 e84089e2
	add      r0, sb, #0x8c            ; 020B236C 8c0089e2
	str      r4, [sp, #4]             ; 020B2370 04408de5
	bl       CanvasDrawText           ; 020B2374 c05bffeb
	add      r0, sb, #0x8c            ; 020B2378 8c0089e2
	bl       CanvasUpload             ; 020B237C c85bffeb
	ldr      r0, [r7]                 ; 020B2380 000097e5
	mov      r4, #4                   ; 020B2384 0440a0e3
	ldr      r1, [r0, #0x1c]          ; 020B2388 1c1090e5
	mov      r2, r4                   ; 020B238C 0420a0e1
	str      r5, [sp]                 ; 020B2390 00508de5
	ldrsh    r0, [r1, #0x2e]          ; 020B2394 fe02d1e1
	add      r3, r1, #0xe8            ; 020B2398 e83081e2
	asr      r1, r0, #0x1f            ; 020B239C c01fa0e1
	bl       NumberToText             ; 020B23A0 84cbffeb
	ldr      r0, [r7]                 ; 020B23A4 000097e5
	mov      r1, #0x50                ; 020B23A8 5010a0e3
	ldr      r0, [r0, #0x1c]          ; 020B23AC 1c0090e5
	mov      r2, #0x20                ; 020B23B0 2020a0e3
	strb     r8, [r0, #0xac]          ; 020B23B4 ac80c0e5
	ldr      r0, [r7]                 ; 020B23B8 000097e5
	mov      r3, r5                   ; 020B23BC 0530a0e1
	ldr      sb, [r0, #0x1c]          ; 020B23C0 1c9090e5
	str      r6, [sp]                 ; 020B23C4 00608de5
	add      r0, sb, #0xe8            ; 020B23C8 e80089e2
	str      r0, [sp, #4]             ; 020B23CC 04008de5
	add      r0, sb, #0x8c            ; 020B23D0 8c0089e2
	bl       CanvasDrawText           ; 020B23D4 a85bffeb
	add      r0, sb, #0x8c            ; 020B23D8 8c0089e2
	bl       CanvasUpload             ; 020B23DC b05bffeb
	ldr      r0, [r7]                 ; 020B23E0 000097e5
	mov      r2, r4                   ; 020B23E4 0420a0e1
	ldr      r1, [r0, #0x1c]          ; 020B23E8 1c1090e5
	str      r5, [sp]                 ; 020B23EC 00508de5
	ldrsh    r0, [r1, #0x3e]          ; 020B23F0 fe03d1e1
	add      r3, r1, #0xe8            ; 020B23F4 e83081e2
	asr      r1, r0, #0x1f            ; 020B23F8 c01fa0e1
	bl       NumberToText             ; 020B23FC 6dcbffeb
	ldr      r0, [r7]                 ; 020B2400 000097e5
	mov      r5, #0                   ; 020B2404 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 020B2408 1c0090e5
	mvn      r6, #0                   ; 020B240C 0060e0e3
	strb     r8, [r0, #0xac]          ; 020B2410 ac80c0e5
	ldr      r0, [r7]                 ; 020B2414 000097e5
	ldr      r7, [pc, #0x344]         ; 020B2418 44739fe5
	ldr      r2, [r0, #0x1c]          ; 020B241C 1c2090e5
	mov      r3, r5                   ; 020B2420 0530a0e1
	ldrsh    r1, [r2, #0x2e]          ; 020B2424 fe12d2e1
	ldrsh    r0, [r2, #0x3e]          ; 020B2428 fe03d2e1
	cmp      r1, r0                   ; 020B242C 000051e1
	movlt    r0, #0xd                 ; 020B2430 0d00a0b3
	strblt   r0, [r2, #0xac]          ; 020B2434 ac00c2b5
	ldr      r0, [r7]                 ; 020B2438 000097e5
	mov      r1, #0xa0                ; 020B243C a010a0e3
	ldr      sb, [r0, #0x1c]          ; 020B2440 1c9090e5
	mov      r2, #0x20                ; 020B2444 2020a0e3
	str      r6, [sp]                 ; 020B2448 00608de5
	add      r4, sb, #0xe8            ; 020B244C e84089e2
	add      r0, sb, #0x8c            ; 020B2450 8c0089e2
	str      r4, [sp, #4]             ; 020B2454 04408de5
	bl       CanvasDrawText           ; 020B2458 875bffeb
	add      r0, sb, #0x8c            ; 020B245C 8c0089e2
	bl       CanvasUpload             ; 020B2460 8f5bffeb
	ldr      r0, [r7]                 ; 020B2464 000097e5
	mov      r4, #4                   ; 020B2468 0440a0e3
	ldr      r1, [r0, #0x1c]          ; 020B246C 1c1090e5
	mov      r2, r4                   ; 020B2470 0420a0e1
	str      r5, [sp]                 ; 020B2474 00508de5
	ldrsh    r0, [r1, #0x30]          ; 020B2478 f003d1e1
	add      r3, r1, #0xe8            ; 020B247C e83081e2
	asr      r1, r0, #0x1f            ; 020B2480 c01fa0e1
	bl       NumberToText             ; 020B2484 4bcbffeb
	ldr      r0, [r7]                 ; 020B2488 000097e5
	mov      r1, #0x50                ; 020B248C 5010a0e3
	ldr      r0, [r0, #0x1c]          ; 020B2490 1c0090e5
	mov      r2, #0x30                ; 020B2494 3020a0e3
	strb     r8, [r0, #0xac]          ; 020B2498 ac80c0e5
	ldr      r0, [r7]                 ; 020B249C 000097e5
	mov      r3, r5                   ; 020B24A0 0530a0e1
	ldr      sb, [r0, #0x1c]          ; 020B24A4 1c9090e5
	str      r6, [sp]                 ; 020B24A8 00608de5
	add      r0, sb, #0xe8            ; 020B24AC e80089e2
	str      r0, [sp, #4]             ; 020B24B0 04008de5
	add      r0, sb, #0x8c            ; 020B24B4 8c0089e2
	bl       CanvasDrawText           ; 020B24B8 6f5bffeb
	add      r0, sb, #0x8c            ; 020B24BC 8c0089e2
	bl       CanvasUpload             ; 020B24C0 775bffeb
	ldr      r0, [r7]                 ; 020B24C4 000097e5
	mov      r2, r4                   ; 020B24C8 0420a0e1
	ldr      r1, [r0, #0x1c]          ; 020B24CC 1c1090e5
	str      r5, [sp]                 ; 020B24D0 00508de5
	ldrsh    r0, [r1, #0x40]          ; 020B24D4 f004d1e1
	add      r3, r1, #0xe8            ; 020B24D8 e83081e2
	asr      r1, r0, #0x1f            ; 020B24DC c01fa0e1
	bl       NumberToText             ; 020B24E0 34cbffeb
	ldr      r0, [r7]                 ; 020B24E4 000097e5
	mov      r5, #0                   ; 020B24E8 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 020B24EC 1c0090e5
	mvn      r6, #0                   ; 020B24F0 0060e0e3
	strb     r8, [r0, #0xac]          ; 020B24F4 ac80c0e5
	ldr      r0, [r7]                 ; 020B24F8 000097e5
	ldr      r7, [pc, #0x260]         ; 020B24FC 60729fe5
	ldr      r2, [r0, #0x1c]          ; 020B2500 1c2090e5
	mov      r3, r5                   ; 020B2504 0530a0e1
	ldrsh    r1, [r2, #0x30]          ; 020B2508 f013d2e1
	ldrsh    r0, [r2, #0x40]          ; 020B250C f004d2e1
	cmp      r1, r0                   ; 020B2510 000051e1
	movlt    r0, #0xd                 ; 020B2514 0d00a0b3
	strblt   r0, [r2, #0xac]          ; 020B2518 ac00c2b5
	ldr      r0, [r7]                 ; 020B251C 000097e5
	mov      r1, #0xa0                ; 020B2520 a010a0e3
	ldr      sb, [r0, #0x1c]          ; 020B2524 1c9090e5
	mov      r2, #0x30                ; 020B2528 3020a0e3
	str      r6, [sp]                 ; 020B252C 00608de5
	add      r4, sb, #0xe8            ; 020B2530 e84089e2
	add      r0, sb, #0x8c            ; 020B2534 8c0089e2
	str      r4, [sp, #4]             ; 020B2538 04408de5
	bl       CanvasDrawText           ; 020B253C 4e5bffeb
	add      r0, sb, #0x8c            ; 020B2540 8c0089e2
	bl       CanvasUpload             ; 020B2544 565bffeb
	ldr      r0, [r7]                 ; 020B2548 000097e5
	mov      r4, #4                   ; 020B254C 0440a0e3
	ldr      r1, [r0, #0x1c]          ; 020B2550 1c1090e5
	mov      r2, r4                   ; 020B2554 0420a0e1
	str      r5, [sp]                 ; 020B2558 00508de5
	ldrsh    r0, [r1, #0x32]          ; 020B255C f203d1e1
	add      r3, r1, #0xe8            ; 020B2560 e83081e2
	asr      r1, r0, #0x1f            ; 020B2564 c01fa0e1
	bl       NumberToText             ; 020B2568 12cbffeb
	ldr      r0, [r7]                 ; 020B256C 000097e5
	mov      r1, #0x50                ; 020B2570 5010a0e3
	ldr      r0, [r0, #0x1c]          ; 020B2574 1c0090e5
	mov      r2, #0x40                ; 020B2578 4020a0e3
	strb     r8, [r0, #0xac]          ; 020B257C ac80c0e5
	ldr      r0, [r7]                 ; 020B2580 000097e5
	mov      r3, r5                   ; 020B2584 0530a0e1
	ldr      sb, [r0, #0x1c]          ; 020B2588 1c9090e5
	str      r6, [sp]                 ; 020B258C 00608de5
	add      r0, sb, #0xe8            ; 020B2590 e80089e2
	str      r0, [sp, #4]             ; 020B2594 04008de5
	add      r0, sb, #0x8c            ; 020B2598 8c0089e2
	bl       CanvasDrawText           ; 020B259C 365bffeb
	add      r0, sb, #0x8c            ; 020B25A0 8c0089e2
	bl       CanvasUpload             ; 020B25A4 3e5bffeb
	ldr      r0, [r7]                 ; 020B25A8 000097e5
	mov      r2, r4                   ; 020B25AC 0420a0e1
	ldr      r1, [r0, #0x1c]          ; 020B25B0 1c1090e5
	str      r5, [sp]                 ; 020B25B4 00508de5
	ldrsh    r0, [r1, #0x42]          ; 020B25B8 f204d1e1
	add      r3, r1, #0xe8            ; 020B25BC e83081e2
	asr      r1, r0, #0x1f            ; 020B25C0 c01fa0e1
	bl       NumberToText             ; 020B25C4 fbcaffeb
	ldr      r0, [r7]                 ; 020B25C8 000097e5
	mov      r6, #0                   ; 020B25CC 0060a0e3
	ldr      r0, [r0, #0x1c]          ; 020B25D0 1c0090e5
	ldr      sb, [pc, #0x188]         ; 020B25D4 88919fe5
	strb     r8, [r0, #0xac]          ; 020B25D8 ac80c0e5
	ldr      r0, [r7]                 ; 020B25DC 000097e5
	mvn      r7, #0                   ; 020B25E0 0070e0e3
	ldr      r2, [r0, #0x1c]          ; 020B25E4 1c2090e5
	mov      r3, r6                   ; 020B25E8 0630a0e1
	ldrsh    r1, [r2, #0x32]          ; 020B25EC f213d2e1
	ldrsh    r0, [r2, #0x42]          ; 020B25F0 f204d2e1
	cmp      r1, r0                   ; 020B25F4 000051e1
	movlt    r0, #0xd                 ; 020B25F8 0d00a0b3
	strblt   r0, [r2, #0xac]          ; 020B25FC ac00c2b5
	ldr      r0, [sb]                 ; 020B2600 000099e5
	mov      r1, #0xa0                ; 020B2604 a010a0e3
	ldr      r5, [r0, #0x1c]          ; 020B2608 1c5090e5
	mov      r2, #0x40                ; 020B260C 4020a0e3
	str      r7, [sp]                 ; 020B2610 00708de5
	add      r4, r5, #0xe8            ; 020B2614 e84085e2
	add      r0, r5, #0x8c            ; 020B2618 8c0085e2
	str      r4, [sp, #4]             ; 020B261C 04408de5
	bl       CanvasDrawText           ; 020B2620 155bffeb
	add      r0, r5, #0x8c            ; 020B2624 8c0085e2
	bl       CanvasUpload             ; 020B2628 1d5bffeb
	ldr      r0, [sb]                 ; 020B262C 000099e5
	mov      r4, #3                   ; 020B2630 0340a0e3
	ldr      r1, [r0, #0x1c]          ; 020B2634 1c1090e5
	mov      r5, #2                   ; 020B2638 0250a0e3
	str      r5, [sp]                 ; 020B263C 00508de5
	ldrsh    r0, [r1, #0x34]          ; 020B2640 f403d1e1
	add      r3, r1, #0xe8            ; 020B2644 e83081e2
	mov      r2, r4                   ; 020B2648 0420a0e1
	asr      r1, r0, #0x1f            ; 020B264C c01fa0e1
	bl       NumberToText             ; 020B2650 d8caffeb
	ldr      r0, [sb]                 ; 020B2654 000099e5
	mov      r1, #0x50                ; 020B2658 5010a0e3
	ldr      r0, [r0, #0x1c]          ; 020B265C 1c0090e5
	mov      r3, r6                   ; 020B2660 0630a0e1
	strb     r8, [r0, #0xac]          ; 020B2664 ac80c0e5
	ldr      r0, [sb]                 ; 020B2668 000099e5
	mov      r2, r1                   ; 020B266C 0120a0e1
	ldr      r6, [r0, #0x1c]          ; 020B2670 1c6090e5
	str      r7, [sp]                 ; 020B2674 00708de5
	add      r0, r6, #0xe8            ; 020B2678 e80086e2
	str      r0, [sp, #4]             ; 020B267C 04008de5
	add      r0, r6, #0x8c            ; 020B2680 8c0086e2
	bl       CanvasDrawText           ; 020B2684 fc5affeb
	add      r0, r6, #0x8c            ; 020B2688 8c0086e2
	bl       CanvasUpload             ; 020B268C 045bffeb
	ldr      r0, [sb]                 ; 020B2690 000099e5
	mov      r2, r4                   ; 020B2694 0420a0e1
	ldr      r1, [r0, #0x1c]          ; 020B2698 1c1090e5
	str      r5, [sp]                 ; 020B269C 00508de5
	ldrsh    r0, [r1, #0x44]          ; 020B26A0 f404d1e1
	add      r3, r1, #0xe8            ; 020B26A4 e83081e2
	asr      r1, r0, #0x1f            ; 020B26A8 c01fa0e1
	bl       NumberToText             ; 020B26AC c1caffeb
	ldr      r0, [sb]                 ; 020B26B0 000099e5
	mov      r4, #0                   ; 020B26B4 0040a0e3
	ldr      r0, [r0, #0x1c]          ; 020B26B8 1c0090e5
	ldr      r6, [pc, #0xa0]          ; 020B26BC a0609fe5
	strb     r8, [r0, #0xac]          ; 020B26C0 ac80c0e5
	ldr      r0, [sb]                 ; 020B26C4 000099e5
	mvn      r5, #0                   ; 020B26C8 0050e0e3
	ldr      r2, [r0, #0x1c]          ; 020B26CC 1c2090e5
	mov      r3, r4                   ; 020B26D0 0430a0e1
	ldrsh    r1, [r2, #0x34]          ; 020B26D4 f413d2e1
	ldrsh    r0, [r2, #0x44]          ; 020B26D8 f404d2e1
	cmp      r1, r0                   ; 020B26DC 000051e1
	movlt    r0, #0xd                 ; 020B26E0 0d00a0b3
	strblt   r0, [r2, #0xac]          ; 020B26E4 ac00c2b5
	ldr      r0, [r6]                 ; 020B26E8 000096e5
	mov      r1, #0xa0                ; 020B26EC a010a0e3
	ldr      sb, [r0, #0x1c]          ; 020B26F0 1c9090e5
	mov      r2, #0x50                ; 020B26F4 5020a0e3
	str      r5, [sp]                 ; 020B26F8 00508de5
	add      r7, sb, #0xe8            ; 020B26FC e87089e2
	add      r0, sb, #0x8c            ; 020B2700 8c0089e2
	str      r7, [sp, #4]             ; 020B2704 04708de5
	bl       CanvasDrawText           ; 020B2708 db5affeb
	add      r0, sb, #0x8c            ; 020B270C 8c0089e2
	bl       CanvasUpload             ; 020B2710 e35affeb
	ldr      r0, [r6]                 ; 020B2714 000096e5
	ldr      r1, [r0, #0x1c]          ; 020B2718 1c1090e5
	ldrsh    r0, [r1, #0x46]          ; 020B271C f604d1e1
	cmp      r0, #0                   ; 020B2720 000050e3
	addeq    sp, sp, #8               ; 020B2724 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B2728 f88fbd08
	strb     r8, [r1, #0xac]          ; 020B272C ac80c1e5
	ldr      r0, [r6]                 ; 020B2730 000096e5
	; string "New Skill learned!"
	ldr      r7, [pc, #0x4c]          ; 020B2734 4c709fe5
	ldr      r6, [r0, #0x1c]          ; 020B2738 1c6090e5
	mov      r3, r4                   ; 020B273C 0430a0e1
	add      r0, r6, #0x8c            ; 020B2740 8c0086e2
	mov      r1, #0x70                ; 020B2744 7010a0e3
	mov      r2, #0x60                ; 020B2748 6020a0e3
	stm      sp, {r5, r7}             ; 020B274C a0008de8
	bl       CanvasDrawText           ; 020B2750 c95affeb
	add      r0, r6, #0x8c            ; 020B2754 8c0086e2
	bl       CanvasUpload             ; 020B2758 d15affeb
	add      sp, sp, #8               ; 020B275C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B2760 f88fbde8
	.word    0x0223A7CC          ; 020B2764
	.word    0x00007FE4          ; 020B2768
	.word    0x00005281          ; 020B276C
	.word    0x021595A4          ; 020B2770
	.word    0x021595AC          ; 020B2774
	; ptr to string "Attack"
	.word    0x021595B4          ; 020B2778
	; ptr to string "Defense"
	.word    0x021595C4          ; 020B277C
	; ptr to string "Speed"
	.word    0x021595D4          ; 020B2780
	; ptr to string "Friendship"
	.word    0x021595E0          ; 020B2784
	; ptr to string "New Skill learned!"
	.word    0x021595EC          ; 020B2788


Sub_020B278C::
; Contains a loop
; arm at 0x020B278C, 0x6EC bytes
; calls: Sub_020CA888, Sub_0208D7D4, Sub_020CA7D4, Sub_020CA930, UiObjSetFlag2, Sub_0208D780, SaveDigimonFindSlot, SaveDigimonGet ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B278C f84f2de9
	sub      sp, sp, #0x50            ; 020B2790 50d04de2
	ldr      r4, [pc, #0x6d4]         ; 020B2794 d4469fe5
	mov      r6, #0                   ; 020B2798 0060a0e3
	ldr      r1, [r4]                 ; 020B279C 001094e5
	mov      r0, r6                   ; 020B27A0 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 020B27A4 1c2091e5
	mov      r1, #0x10                ; 020B27A8 1010a0e3
	add      r2, r2, #0x48            ; 020B27AC 482082e2
	mov      r8, r6                   ; 020B27B0 0680a0e1
	bl       Sub_020CA888             ; 020B27B4 336000eb
	mvn      r5, #0                   ; 020B27B8 0050e0e3
.loc_020B27BC:
	ldr      r0, [r4]                 ; 020B27BC 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B27C0 1c0090e5
	add      r0, r0, r6, lsl #2       ; 020B27C4 060180e0
	ldr      r0, [r0, #0xdc]          ; 020B27C8 dc0090e5
	cmp      r0, r5                   ; 020B27CC 050050e1
	beq      .loc_020B27E8            ; 020B27D0 0400000a
	bl       Sub_0208D7D4             ; 020B27D4 fe6bffeb
	ldr      r0, [r4]                 ; 020B27D8 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B27DC 1c0090e5
	add      r0, r0, r6, lsl #2       ; 020B27E0 060180e0
	str      r5, [r0, #0xdc]          ; 020B27E4 dc5080e5
.loc_020B27E8:
	add      r0, r6, #1               ; 020B27E8 010086e2
	lsl      r0, r0, #0x10            ; 020B27EC 0008a0e1
	asr      r6, r0, #0x10            ; 020B27F0 4068a0e1
	cmp      r6, #2                   ; 020B27F4 020056e3
	blt      .loc_020B27BC            ; 020B27F8 efffffba
	ldr      r0, [r4]                 ; 020B27FC 000094e5
	mov      r1, #0x61                ; 020B2800 6110a0e3
	ldr      r0, [r0, #0x1c]          ; 020B2804 1c0090e5
	mov      r2, #0x70                ; 020B2808 7020a0e3
	ldr      r0, [r0]                 ; 020B280C 000090e5
	add      r7, sp, #8               ; 020B2810 08708de2
	cmp      r0, #1                   ; 020B2814 010050e3
	ldr      r0, [r4]                 ; 020B2818 000094e5
	str      r1, [sp, #8]             ; 020B281C 08108de5
	ldr      r1, [r0, #0x1c]          ; 020B2820 1c1090e5
	mov      sb, #0                   ; 020B2824 0090a0e3
	ldrsh    r1, [r1, #0x10]          ; 020B2828 f011d1e1
	moveq    sb, #1                   ; 020B282C 0190a003
	mov      r6, #0x37                ; 020B2830 3760a0e3
	strb     r1, [sp, #0x20]          ; 020B2834 2010cde5
	ldr      r1, [r0, #0x1c]          ; 020B2838 1c1090e5
	ldr      r3, [r1, #4]             ; 020B283C 043091e5
	mov      r1, r6                   ; 020B2840 0610a0e1
	str      r2, [sp, #0xc]           ; 020B2844 0c208de5
	strb     r3, [sp, #0x21]          ; 020B2848 2130cde5
	ldr      r3, [r0, #0x1c]          ; 020B284C 1c3090e5
	mov      r2, sb                   ; 020B2850 0920a0e1
	ldrsh    r3, [r3, #0xe]           ; 020B2854 fe30d3e1
	lsl      r3, r3, #3               ; 020B2858 8331a0e1
	add      r3, r3, #0x18            ; 020B285C 183083e2
	str      r3, [sp, #0x10]          ; 020B2860 10308de5
	ldr      r0, [r0, #0x1c]          ; 020B2864 1c0090e5
	str      r8, [sp]                 ; 020B2868 00808de5
	str      r7, [sp, #4]             ; 020B286C 04708de5
	ldrsh    r3, [r0, #0xa]           ; 020B2870 fa30d0e1
	add      r0, r0, #0x48            ; 020B2874 480080e2
	and      r3, r3, #0xff            ; 020B2878 ff3003e2
	bl       Sub_020CA7D4             ; 020B287C d45f00eb
	ldr      r0, [r4]                 ; 020B2880 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B2884 1c0090e5
	ldrsb    r1, [r0, #0x24]          ; 020B2888 d412d0e1
	add      r0, r0, #0x48            ; 020B288C 480080e2
	add      r1, r1, #0x18            ; 020B2890 181081e2
	bl       Sub_020CA930             ; 020B2894 256000eb
	mov      r5, #0x80                ; 020B2898 8050a0e3
	ldr      r3, [r4]                 ; 020B289C 003094e5
	str      r5, [sp, #0xc]           ; 020B28A0 0c508de5
	ldr      r0, [r3, #0x1c]          ; 020B28A4 1c0093e5
	mov      r1, r6                   ; 020B28A8 0610a0e1
	ldrsh    r0, [r0, #0xe]           ; 020B28AC fe00d0e1
	mov      r2, sb                   ; 020B28B0 0920a0e1
	lsl      r0, r0, #3               ; 020B28B4 8001a0e1
	add      r0, r0, #0x18            ; 020B28B8 180080e2
	str      r0, [sp, #0x10]          ; 020B28BC 10008de5
	ldr      r3, [r3, #0x1c]          ; 020B28C0 1c3093e5
	str      r8, [sp]                 ; 020B28C4 00808de5
	str      r7, [sp, #4]             ; 020B28C8 04708de5
	add      r0, r3, #0x4c            ; 020B28CC 4c0083e2
	ldrsh    r3, [r3, #0xa]           ; 020B28D0 fa30d3e1
	and      r3, r3, #0xff            ; 020B28D4 ff3003e2
	bl       Sub_020CA7D4             ; 020B28D8 bd5f00eb
	ldr      r0, [r4]                 ; 020B28DC 000094e5
	ldr      r1, [r0, #0x1c]          ; 020B28E0 1c1090e5
	add      r0, r1, #0x4c            ; 020B28E4 4c0081e2
	ldrsb    r1, [r1, #0x25]          ; 020B28E8 d512d1e1
	bl       Sub_020CA930             ; 020B28EC 0f6000eb
	ldr      r3, [r4]                 ; 020B28F0 003094e5
	str      r5, [sp, #0xc]           ; 020B28F4 0c508de5
	ldr      r0, [r3, #0x1c]          ; 020B28F8 1c0093e5
	mov      r1, #0x2d                ; 020B28FC 2d10a0e3
	ldrsh    r0, [r0, #0xe]           ; 020B2900 fe00d0e1
	mov      r2, sb                   ; 020B2904 0920a0e1
	lsl      r0, r0, #3               ; 020B2908 8001a0e1
	add      r0, r0, #0x18            ; 020B290C 180080e2
	str      r0, [sp, #0x10]          ; 020B2910 10008de5
	ldr      r3, [r3, #0x1c]          ; 020B2914 1c3093e5
	str      r8, [sp]                 ; 020B2918 00808de5
	str      r7, [sp, #4]             ; 020B291C 04708de5
	add      r0, r3, #0x54            ; 020B2920 540083e2
	ldrsh    r3, [r3, #0xa]           ; 020B2924 fa30d3e1
	add      r3, r3, #1               ; 020B2928 013083e2
	and      r3, r3, #0xff            ; 020B292C ff3003e2
	bl       Sub_020CA7D4             ; 020B2930 a75f00eb
	mov      r0, #0xe0                ; 020B2934 e000a0e3
	ldr      r1, [r4]                 ; 020B2938 001094e5
	str      r0, [sp, #0xc]           ; 020B293C 0c008de5
	ldr      r0, [r1, #0x1c]          ; 020B2940 1c0091e5
	ldrsh    r0, [r0, #0xe]           ; 020B2944 fe00d0e1
	lsl      r0, r0, #3               ; 020B2948 8001a0e1
	add      r0, r0, #0x18            ; 020B294C 180080e2
	str      r0, [sp, #0x10]          ; 020B2950 10008de5
	ldr      r0, [r1, #0x1c]          ; 020B2954 1c0091e5
	ldr      r1, [r0, #0x1c]          ; 020B2958 1c1090e5
	cmp      r1, #0                   ; 020B295C 000051e3
	blt      .loc_020B2980            ; 020B2960 060000ba
	str      r8, [sp]                 ; 020B2964 00808de5
	str      r7, [sp, #4]             ; 020B2968 04708de5
	ldrsh    r3, [r0, #0xc]           ; 020B296C fc30d0e1
	mov      r2, sb                   ; 020B2970 0920a0e1
	add      r0, r0, #0x50            ; 020B2974 500080e2
	and      r3, r3, #0xff            ; 020B2978 ff3003e2
	bl       Sub_020CA7D4             ; 020B297C 945f00eb
.loc_020B2980:
	ldr      r4, [pc, #0x4e8]         ; 020B2980 e8449fe5
	mov      r0, #0xa8                ; 020B2984 a800a0e3
	ldr      r1, [r4]                 ; 020B2988 001094e5
	str      r0, [sp, #0xc]           ; 020B298C 0c008de5
	ldr      r0, [r1, #0x1c]          ; 020B2990 1c0091e5
	mov      sl, #0                   ; 020B2994 00a0a0e3
	ldrsh    r0, [r0, #0xe]           ; 020B2998 fe00d0e1
	add      r7, sp, #8               ; 020B299C 08708de2
	mov      r2, sb                   ; 020B29A0 0920a0e1
	lsl      r0, r0, #3               ; 020B29A4 8001a0e1
	add      r0, r0, #8               ; 020B29A8 080080e2
	str      r0, [sp, #0x10]          ; 020B29AC 10008de5
	ldr      r0, [r1, #0x1c]          ; 020B29B0 1c0091e5
	mov      r1, #0xbb                ; 020B29B4 bb10a0e3
	str      sl, [sp]                 ; 020B29B8 00a08de5
	str      r7, [sp, #4]             ; 020B29BC 04708de5
	ldrsh    r3, [r0, #0xa]           ; 020B29C0 fa30d0e1
	add      r0, r0, #0x88            ; 020B29C4 880080e2
	add      r3, r3, #1               ; 020B29C8 013083e2
	and      r3, r3, #0xff            ; 020B29CC ff3003e2
	bl       Sub_020CA7D4             ; 020B29D0 7f5f00eb
	mov      r6, #0xd4                ; 020B29D4 d460a0e3
	mov      fp, #0xbb                ; 020B29D8 bbb0a0e3
	mov      r5, #0x88                ; 020B29DC 8850a0e3
.loc_020B29E0:
	ldr      r0, [r4]                 ; 020B29E0 000094e5
	str      r6, [sp, #0xc]           ; 020B29E4 0c608de5
	ldr      r1, [r0, #0x1c]          ; 020B29E8 1c1090e5
	add      ip, sl, #4               ; 020B29EC 04c08ae2
	ldrsh    r3, [r1, #0xe]           ; 020B29F0 fe30d1e1
	mov      r1, fp                   ; 020B29F4 0b10a0e1
	mov      r2, sb                   ; 020B29F8 0920a0e1
	lsl      r3, r3, #3               ; 020B29FC 8331a0e1
	add      r3, r3, #0x20            ; 020B2A00 203083e2
	add      r3, r3, sl, lsl #4       ; 020B2A04 0a3283e0
	str      r3, [sp, #0x10]          ; 020B2A08 10308de5
	ldr      r0, [r0, #0x1c]          ; 020B2A0C 1c0090e5
	str      r8, [sp]                 ; 020B2A10 00808de5
	str      r7, [sp, #4]             ; 020B2A14 04708de5
	ldrsh    r3, [r0, #0xa]           ; 020B2A18 fa30d0e1
	add      r0, r0, #0x48            ; 020B2A1C 480080e2
	add      r0, r0, ip, lsl #2       ; 020B2A20 0c0180e0
	add      r3, r3, #1               ; 020B2A24 013083e2
	and      r3, r3, #0xff            ; 020B2A28 ff3003e2
	bl       Sub_020CA7D4             ; 020B2A2C 685f00eb
	ldr      r0, [r4]                 ; 020B2A30 000094e5
	str      r5, [sp, #0xc]           ; 020B2A34 0c508de5
	ldr      r1, [r0, #0x1c]          ; 020B2A38 1c1090e5
	add      ip, sl, #0xa             ; 020B2A3C 0ac08ae2
	ldrsh    r3, [r1, #0xe]           ; 020B2A40 fe30d1e1
	mov      r1, #0x35                ; 020B2A44 3510a0e3
	mov      r2, sb                   ; 020B2A48 0920a0e1
	lsl      r3, r3, #3               ; 020B2A4C 8331a0e1
	add      r3, r3, #0x20            ; 020B2A50 203083e2
	add      r3, r3, sl, lsl #4       ; 020B2A54 0a3283e0
	str      r3, [sp, #0x10]          ; 020B2A58 10308de5
	ldr      r3, [r0, #0x1c]          ; 020B2A5C 1c3090e5
	str      r8, [sp]                 ; 020B2A60 00808de5
	add      r0, r3, #0x48            ; 020B2A64 480083e2
	str      r7, [sp, #4]             ; 020B2A68 04708de5
	ldrsh    r3, [r3, #0xa]           ; 020B2A6C fa30d3e1
	add      r0, r0, ip, lsl #2       ; 020B2A70 0c0180e0
	add      r3, r3, #1               ; 020B2A74 013083e2
	and      r3, r3, #0xff            ; 020B2A78 ff3003e2
	bl       Sub_020CA7D4             ; 020B2A7C 545f00eb
	add      r0, sl, #1               ; 020B2A80 01008ae2
	lsl      r0, r0, #0x10            ; 020B2A84 0008a0e1
	asr      sl, r0, #0x10            ; 020B2A88 40a8a0e1
	cmp      sl, #6                   ; 020B2A8C 06005ae3
	blt      .loc_020B29E0            ; 020B2A90 d2ffffba
	ldr      r6, [pc, #0x3d4]         ; 020B2A94 d4639fe5
	mov      r5, #1                   ; 020B2A98 0150a0e3
	ldr      r0, [r6]                 ; 020B2A9C 000096e5
	mov      r4, #0                   ; 020B2AA0 0040a0e3
	ldr      r2, [r0, #0x1c]          ; 020B2AA4 1c2090e5
	ldrsb    r1, [r2, #0x27]          ; 020B2AA8 d712d2e1
	ldrsb    r0, [r2, #0x26]          ; 020B2AAC d602d2e1
	cmp      r1, r0                   ; 020B2AB0 000051e1
	bge      .loc_020B2ADC            ; 020B2AB4 080000aa
	add      r0, r2, #0x88            ; 020B2AB8 880082e2
	mov      r1, r5                   ; 020B2ABC 0510a0e1
	bl       UiObjSetFlag2            ; 020B2AC0 a75f00eb
	ldr      r0, [r6]                 ; 020B2AC4 000096e5
	mov      r1, r8                   ; 020B2AC8 0810a0e1
	ldr      r0, [r0, #0x1c]          ; 020B2ACC 1c0090e5
	add      r0, r0, #0x88            ; 020B2AD0 880080e2
	bl       Sub_020CA930             ; 020B2AD4 955f00eb
	b        .loc_020B2AE8            ; 020B2AD8 020000ea
.loc_020B2ADC:
	mov      r1, r8                   ; 020B2ADC 0810a0e1
	add      r0, r2, #0x88            ; 020B2AE0 880082e2
	bl       UiObjSetFlag2            ; 020B2AE4 9e5f00eb
.loc_020B2AE8:
	ldr      r0, [r6]                 ; 020B2AE8 000096e5
	ldr      r2, [r0, #0x1c]          ; 020B2AEC 1c2090e5
	ldr      r1, [r2, #0x38]          ; 020B2AF0 381092e5
	ldr      r0, [r2, #0x28]          ; 020B2AF4 280092e5
	cmp      r0, r1                   ; 020B2AF8 010050e1
	bge      .loc_020B2B24            ; 020B2AFC 080000aa
	add      r0, r2, #0x58            ; 020B2B00 580082e2
	mov      r1, #1                   ; 020B2B04 0110a0e3
	bl       UiObjSetFlag2            ; 020B2B08 955f00eb
	ldr      r0, [r6]                 ; 020B2B0C 000096e5
	mov      r1, #0                   ; 020B2B10 0010a0e3
.loc_020B2B14:
	ldr      r0, [r0, #0x1c]          ; 020B2B14 1c0090e5
	add      r0, r0, #0x58            ; 020B2B18 580080e2
	bl       Sub_020CA930             ; 020B2B1C 835f00eb
	b        .loc_020B2B4C            ; 020B2B20 090000ea
.loc_020B2B24:
	ble      .loc_020B2B40            ; 020B2B24 050000da
	mov      r1, r5                   ; 020B2B28 0510a0e1
	add      r0, r2, #0x58            ; 020B2B2C 580082e2
	bl       UiObjSetFlag2            ; 020B2B30 8b5f00eb
	ldr      r0, [r6]                 ; 020B2B34 000096e5
	mov      r1, r5                   ; 020B2B38 0510a0e1
	b        .loc_020B2B14            ; 020B2B3C f4ffffea
.loc_020B2B40:
	add      r0, r2, #0x58            ; 020B2B40 580082e2
	mov      r1, #0                   ; 020B2B44 0010a0e3
	bl       UiObjSetFlag2            ; 020B2B48 855f00eb
.loc_020B2B4C:
	ldr      r0, [r6]                 ; 020B2B4C 000096e5
	ldr      r2, [r0, #0x1c]          ; 020B2B50 1c2090e5
	ldrsh    r1, [r2, #0x3c]          ; 020B2B54 fc13d2e1
	ldrsh    r0, [r2, #0x2c]          ; 020B2B58 fc02d2e1
	cmp      r0, r1                   ; 020B2B5C 010050e1
	bge      .loc_020B2B88            ; 020B2B60 080000aa
	add      r0, r2, #0x5c            ; 020B2B64 5c0082e2
	mov      r1, #1                   ; 020B2B68 0110a0e3
	bl       UiObjSetFlag2            ; 020B2B6C 7c5f00eb
	ldr      r0, [r6]                 ; 020B2B70 000096e5
	mov      r1, #0                   ; 020B2B74 0010a0e3
.loc_020B2B78:
	ldr      r0, [r0, #0x1c]          ; 020B2B78 1c0090e5
	add      r0, r0, #0x5c            ; 020B2B7C 5c0080e2
	bl       Sub_020CA930             ; 020B2B80 6a5f00eb
	b        .loc_020B2BB0            ; 020B2B84 090000ea
.loc_020B2B88:
	ble      .loc_020B2BA4            ; 020B2B88 050000da
	mov      r1, r5                   ; 020B2B8C 0510a0e1
	add      r0, r2, #0x5c            ; 020B2B90 5c0082e2
	bl       UiObjSetFlag2            ; 020B2B94 725f00eb
	ldr      r0, [r6]                 ; 020B2B98 000096e5
	mov      r1, r5                   ; 020B2B9C 0510a0e1
	b        .loc_020B2B78            ; 020B2BA0 f4ffffea
.loc_020B2BA4:
	add      r0, r2, #0x5c            ; 020B2BA4 5c0082e2
	mov      r1, #0                   ; 020B2BA8 0010a0e3
	bl       UiObjSetFlag2            ; 020B2BAC 6c5f00eb
.loc_020B2BB0:
	ldr      r0, [r6]                 ; 020B2BB0 000096e5
	ldr      r2, [r0, #0x1c]          ; 020B2BB4 1c2090e5
	ldrsh    r1, [r2, #0x3e]          ; 020B2BB8 fe13d2e1
	ldrsh    r0, [r2, #0x2e]          ; 020B2BBC fe02d2e1
	cmp      r0, r1                   ; 020B2BC0 010050e1
	bge      .loc_020B2BEC            ; 020B2BC4 080000aa
	add      r0, r2, #0x60            ; 020B2BC8 600082e2
	mov      r1, #1                   ; 020B2BCC 0110a0e3
	bl       UiObjSetFlag2            ; 020B2BD0 635f00eb
	ldr      r0, [r6]                 ; 020B2BD4 000096e5
	mov      r1, #0                   ; 020B2BD8 0010a0e3
.loc_020B2BDC:
	ldr      r0, [r0, #0x1c]          ; 020B2BDC 1c0090e5
	add      r0, r0, #0x60            ; 020B2BE0 600080e2
	bl       Sub_020CA930             ; 020B2BE4 515f00eb
	b        .loc_020B2C14            ; 020B2BE8 090000ea
.loc_020B2BEC:
	ble      .loc_020B2C08            ; 020B2BEC 050000da
	mov      r1, r5                   ; 020B2BF0 0510a0e1
	add      r0, r2, #0x60            ; 020B2BF4 600082e2
	bl       UiObjSetFlag2            ; 020B2BF8 595f00eb
	ldr      r0, [r6]                 ; 020B2BFC 000096e5
	mov      r1, r5                   ; 020B2C00 0510a0e1
	b        .loc_020B2BDC            ; 020B2C04 f4ffffea
.loc_020B2C08:
	add      r0, r2, #0x60            ; 020B2C08 600082e2
	mov      r1, #0                   ; 020B2C0C 0010a0e3
	bl       UiObjSetFlag2            ; 020B2C10 535f00eb
.loc_020B2C14:
	ldr      r0, [r6]                 ; 020B2C14 000096e5
	ldr      r2, [r0, #0x1c]          ; 020B2C18 1c2090e5
	ldrsh    r1, [r2, #0x40]          ; 020B2C1C f014d2e1
	ldrsh    r0, [r2, #0x30]          ; 020B2C20 f003d2e1
	cmp      r0, r1                   ; 020B2C24 010050e1
	bge      .loc_020B2C50            ; 020B2C28 080000aa
	add      r0, r2, #0x64            ; 020B2C2C 640082e2
	mov      r1, #1                   ; 020B2C30 0110a0e3
	bl       UiObjSetFlag2            ; 020B2C34 4a5f00eb
	ldr      r0, [r6]                 ; 020B2C38 000096e5
	mov      r1, #0                   ; 020B2C3C 0010a0e3
.loc_020B2C40:
	ldr      r0, [r0, #0x1c]          ; 020B2C40 1c0090e5
	add      r0, r0, #0x64            ; 020B2C44 640080e2
	bl       Sub_020CA930             ; 020B2C48 385f00eb
	b        .loc_020B2C78            ; 020B2C4C 090000ea
.loc_020B2C50:
	ble      .loc_020B2C6C            ; 020B2C50 050000da
	mov      r1, r5                   ; 020B2C54 0510a0e1
	add      r0, r2, #0x64            ; 020B2C58 640082e2
	bl       UiObjSetFlag2            ; 020B2C5C 405f00eb
	ldr      r0, [r6]                 ; 020B2C60 000096e5
	mov      r1, r5                   ; 020B2C64 0510a0e1
	b        .loc_020B2C40            ; 020B2C68 f4ffffea
.loc_020B2C6C:
	add      r0, r2, #0x64            ; 020B2C6C 640082e2
	mov      r1, #0                   ; 020B2C70 0010a0e3
	bl       UiObjSetFlag2            ; 020B2C74 3a5f00eb
.loc_020B2C78:
	ldr      r0, [r6]                 ; 020B2C78 000096e5
	ldr      r2, [r0, #0x1c]          ; 020B2C7C 1c2090e5
	ldrsh    r1, [r2, #0x42]          ; 020B2C80 f214d2e1
	ldrsh    r0, [r2, #0x32]          ; 020B2C84 f203d2e1
	cmp      r0, r1                   ; 020B2C88 010050e1
	bge      .loc_020B2CB4            ; 020B2C8C 080000aa
	add      r0, r2, #0x68            ; 020B2C90 680082e2
	mov      r1, #1                   ; 020B2C94 0110a0e3
	bl       UiObjSetFlag2            ; 020B2C98 315f00eb
	ldr      r0, [r6]                 ; 020B2C9C 000096e5
	mov      r1, #0                   ; 020B2CA0 0010a0e3
.loc_020B2CA4:
	ldr      r0, [r0, #0x1c]          ; 020B2CA4 1c0090e5
	add      r0, r0, #0x68            ; 020B2CA8 680080e2
	bl       Sub_020CA930             ; 020B2CAC 1f5f00eb
	b        .loc_020B2CDC            ; 020B2CB0 090000ea
.loc_020B2CB4:
	ble      .loc_020B2CD0            ; 020B2CB4 050000da
	mov      r1, r5                   ; 020B2CB8 0510a0e1
	add      r0, r2, #0x68            ; 020B2CBC 680082e2
	bl       UiObjSetFlag2            ; 020B2CC0 275f00eb
	ldr      r0, [r6]                 ; 020B2CC4 000096e5
	mov      r1, r5                   ; 020B2CC8 0510a0e1
	b        .loc_020B2CA4            ; 020B2CCC f4ffffea
.loc_020B2CD0:
	add      r0, r2, #0x68            ; 020B2CD0 680082e2
	mov      r1, #0                   ; 020B2CD4 0010a0e3
	bl       UiObjSetFlag2            ; 020B2CD8 215f00eb
.loc_020B2CDC:
	ldr      r0, [r6]                 ; 020B2CDC 000096e5
	ldr      r2, [r0, #0x1c]          ; 020B2CE0 1c2090e5
	ldrsh    r1, [r2, #0x44]          ; 020B2CE4 f414d2e1
	ldrsh    r0, [r2, #0x34]          ; 020B2CE8 f403d2e1
	cmp      r0, r1                   ; 020B2CEC 010050e1
	bge      .loc_020B2D18            ; 020B2CF0 080000aa
	add      r0, r2, #0x6c            ; 020B2CF4 6c0082e2
	mov      r1, #1                   ; 020B2CF8 0110a0e3
	bl       UiObjSetFlag2            ; 020B2CFC 185f00eb
	ldr      r0, [r6]                 ; 020B2D00 000096e5
	mov      r1, #0                   ; 020B2D04 0010a0e3
.loc_020B2D08:
	ldr      r0, [r0, #0x1c]          ; 020B2D08 1c0090e5
	add      r0, r0, #0x6c            ; 020B2D0C 6c0080e2
	bl       Sub_020CA930             ; 020B2D10 065f00eb
	b        .loc_020B2D40            ; 020B2D14 090000ea
.loc_020B2D18:
	ble      .loc_020B2D34            ; 020B2D18 050000da
	mov      r1, r5                   ; 020B2D1C 0510a0e1
	add      r0, r2, #0x6c            ; 020B2D20 6c0082e2
	bl       UiObjSetFlag2            ; 020B2D24 0e5f00eb
	ldr      r0, [r6]                 ; 020B2D28 000096e5
	mov      r1, r5                   ; 020B2D2C 0510a0e1
	b        .loc_020B2D08            ; 020B2D30 f4ffffea
.loc_020B2D34:
	add      r0, r2, #0x6c            ; 020B2D34 6c0082e2
	mov      r1, #0                   ; 020B2D38 0010a0e3
	bl       UiObjSetFlag2            ; 020B2D3C 085f00eb
.loc_020B2D40:
	ldr      r1, [r6]                 ; 020B2D40 001096e5
	mov      r3, #2                   ; 020B2D44 0230a0e3
	ldr      r0, [r1, #0x1c]          ; 020B2D48 1c0091e5
	mov      r2, #4                   ; 020B2D4C 0420a0e3
	ldr      r7, [r0]                 ; 020B2D50 007090e5
	mov      r0, #0x10                ; 020B2D54 1000a0e3
	str      r0, [sp, #0x3c]          ; 020B2D58 3c008de5
	str      r7, [sp, #0x2c]          ; 020B2D5C 2c708de5
	str      r4, [sp, #0x30]          ; 020B2D60 30408de5
	str      r3, [sp, #0x34]          ; 020B2D64 34308de5
	str      r2, [sp, #0x38]          ; 020B2D68 38208de5
	ldr      r2, [r1, #0x1c]          ; 020B2D6C 1c2091e5
	add      r0, sp, #0x2c            ; 020B2D70 2c008de2
	ldrsh    r2, [r2, #0xe]           ; 020B2D74 fe20d2e1
	lsl      r2, r2, #3               ; 020B2D78 8221a0e1
	add      r2, r2, #8               ; 020B2D7C 082082e2
	str      r2, [sp, #0x40]          ; 020B2D80 40208de5
	ldr      r2, [r1, #0x1c]          ; 020B2D84 1c2091e5
	ldrsh    r2, [r2, #0x10]          ; 020B2D88 f021d2e1
	str      r2, [sp, #0x44]          ; 020B2D8C 44208de5
	ldr      r2, [r1, #0x1c]          ; 020B2D90 1c2091e5
	ldr      r2, [r2, #4]             ; 020B2D94 042092e5
	str      r2, [sp, #0x48]          ; 020B2D98 48208de5
	ldr      r1, [r1, #0x1c]          ; 020B2D9C 1c1091e5
	ldrsh    r1, [r1, #0xa]           ; 020B2DA0 fa10d1e1
	add      r1, r1, #2               ; 020B2DA4 021081e2
	and      r1, r1, #0xff            ; 020B2DA8 ff1001e2
	str      r1, [sp, #0x4c]          ; 020B2DAC 4c108de5
	bl       Sub_0208D780             ; 020B2DB0 726affeb
	ldr      r1, [r6]                 ; 020B2DB4 001096e5
	ldr      r1, [r1, #0x1c]          ; 020B2DB8 1c1091e5
	str      r0, [r1, #0xdc]          ; 020B2DBC dc0081e5
	ldr      r0, [r6]                 ; 020B2DC0 000096e5
	ldr      r1, [r0, #0x1c]          ; 020B2DC4 1c1090e5
	ldr      r0, [r1, #0x14]          ; 020B2DC8 140091e5
	ldr      r1, [r1, #0x18]          ; 020B2DCC 181091e5
	bl       SaveDigimonFindSlot      ; 020B2DD0 0aecffeb
	bl       SaveDigimonGet           ; 020B2DD4 22ecffeb
	cmp      r0, #0                   ; 020B2DD8 000050e3
	beq      .loc_020B2DF8            ; 020B2DDC 0500000a
	ldr      r2, [r6]                 ; 020B2DE0 002096e5
	add      r1, r0, #0xe             ; 020B2DE4 0e1080e2
	ldr      r0, [r2, #0x1c]          ; 020B2DE8 1c0092e5
	ldr      r0, [r0, #0xdc]          ; 020B2DEC dc0090e5
	bl       Sub_0208D950             ; 020B2DF0 d66affeb
	b        .loc_020B2E0C            ; 020B2DF4 040000ea
.loc_020B2DF8:
	ldr      r0, [r6]                 ; 020B2DF8 000096e5
	ldr      r1, [r0, #0x1c]          ; 020B2DFC 1c1090e5
	ldr      r0, [r1, #0xdc]          ; 020B2E00 dc0091e5
	ldr      r1, [r1, #0x20]          ; 020B2E04 201091e5
	bl       Sub_0208D870             ; 020B2E08 986affeb
.loc_020B2E0C:
	mov      r2, #3                   ; 020B2E0C 0320a0e3
	mov      r1, #0x84                ; 020B2E10 8410a0e3
	ldr      r0, [r6]                 ; 020B2E14 000096e5
	str      r5, [sp, #0x34]          ; 020B2E18 34508de5
	str      r2, [sp, #0x38]          ; 020B2E1C 38208de5
	str      r5, [sp, #0x30]          ; 020B2E20 30508de5
	str      r1, [sp, #0x3c]          ; 020B2E24 3c108de5
	ldr      r1, [r0, #0x1c]          ; 020B2E28 1c1090e5
	add      r0, sp, #0x2c            ; 020B2E2C 2c008de2
	ldrsh    r1, [r1, #0xe]           ; 020B2E30 fe10d1e1
	lsl      r1, r1, #3               ; 020B2E34 8111a0e1
	add      r1, r1, #0x10            ; 020B2E38 101081e2
	str      r1, [sp, #0x40]          ; 020B2E3C 40108de5
	bl       Sub_0208D780             ; 020B2E40 4e6affeb
	ldr      r2, [r6]                 ; 020B2E44 002096e5
	; ptr 0x02159608
	ldr      r1, [pc, #0x24]          ; 020B2E48 24109fe5
	ldr      r2, [r2, #0x1c]          ; 020B2E4C 1c2092e5
	str      r0, [r2, #0xe0]          ; 020B2E50 e00082e5
	ldr      r0, [r6]                 ; 020B2E54 000096e5
	ldr      r0, [r0, #0x1c]          ; 020B2E58 1c0090e5
	ldrsb    r2, [r0, #0x26]          ; 020B2E5C d622d0e1
	ldr      r0, [r0, #0xe0]          ; 020B2E60 e00090e5
	bl       Sub_0208D8E0             ; 020B2E64 9d6affeb
	add      sp, sp, #0x50            ; 020B2E68 50d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B2E6C f88fbde8
	.word    0x0223A7CC          ; 020B2E70
	.word    0x02159608          ; 020B2E74


SpeciesIsInGallery::
; General logic (not yet identified)
; arm at 0x020B2E78, 0x50 bytes
; calls: SpeciesGetInfo
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 020B2E78 10402de9
	mov      r4, r1                   ; 020B2E7C 0140a0e1
	cmp      r0, #0x178               ; 020B2E80 5e0f50e3
	movhs    r0, #0                   ; 020B2E84 0000a023
	pophs    {r4, pc}                 ; 020B2E88 1080bd28
	bl       SpeciesGetInfo           ; 020B2E8C 51e6ffeb
	cmp      r0, #0                   ; 020B2E90 000050e3
	ldrne    r0, [r0]                 ; 020B2E94 00009015
	cmpne    r0, #0                   ; 020B2E98 00005013
	moveq    r0, #0                   ; 020B2E9C 0000a003
	popeq    {r4, pc}                 ; 020B2EA0 1080bd08
	ldrsh    r0, [r0]                 ; 020B2EA4 f000d0e1
	cmp      r0, #0                   ; 020B2EA8 000050e3
	moveq    r0, #0                   ; 020B2EAC 0000a003
	popeq    {r4, pc}                 ; 020B2EB0 1080bd08
	cmp      r4, #0                   ; 020B2EB4 000054e3
	cmpne    r0, #0                   ; 020B2EB8 00005013
	movlt    r0, #0                   ; 020B2EBC 0000a0b3
	movge    r0, #1                   ; 020B2EC0 0100a0a3
	pop      {r4, pc}                 ; 020B2EC4 1080bde8


DexInit::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B2EC8, 0x20 bytes, class: memset
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 020B2EC8 0020a0e3
	mov      r1, r2                   ; 020B2ECC 0210a0e1
.loc_020B2ED0:
	str      r1, [r0, r2, lsl #3]     ; 020B2ED0 821180e7
	add      r2, r2, #1               ; 020B2ED4 012082e2
	cmp      r2, #0x178               ; 020B2ED8 5e0f52e3
	blt      .loc_020B2ED0            ; 020B2EDC fbffffba
	mov      r0, #1                   ; 020B2EE0 0100a0e3
	bx       lr                       ; 020B2EE4 1eff2fe1


DexGetField::
; General logic (not yet identified)
; arm at 0x020B2EE8, 0x90 bytes
; calls: SpeciesIsInGallery
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B2EE8 f8402de9
	mov      r6, r1                   ; 020B2EEC 0160a0e1
	mov      r4, #0                   ; 020B2EF0 0040a0e3
	mov      r7, r0                   ; 020B2EF4 0070a0e1
	mov      r0, r6                   ; 020B2EF8 0600a0e1
	mov      r1, r4                   ; 020B2EFC 0410a0e1
	mov      r5, r2                   ; 020B2F00 0250a0e1
	bl       SpeciesIsInGallery       ; 020B2F04 dbffffeb
	cmp      r0, #0                   ; 020B2F08 000050e3
	moveq    r0, r4                   ; 020B2F0C 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020B2F10 f880bd08
	cmp      r5, #0                   ; 020B2F14 000055e3
	addeq    r0, r7, r6, lsl #3       ; 020B2F18 86018700
	ldreq    r0, [r0, #4]             ; 020B2F1C 04009005
	lsleq    r0, r0, #0x16            ; 020B2F20 000ba001
	lsreq    r0, r0, #0x16            ; 020B2F24 200ba001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020B2F28 f880bd08
	cmp      r5, #1                   ; 020B2F2C 010055e3
	addeq    r0, r7, r6, lsl #3       ; 020B2F30 86018700
	ldreq    r0, [r0, #4]             ; 020B2F34 04009005
	lsleq    r0, r0, #0xc             ; 020B2F38 0006a001
	lsreq    r0, r0, #0x16            ; 020B2F3C 200ba001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020B2F40 f880bd08
	cmp      r5, #2                   ; 020B2F44 020055e3
	addeq    r0, r7, r6, lsl #3       ; 020B2F48 86018700
	ldreq    r0, [r0, #4]             ; 020B2F4C 04009005
	lsleq    r0, r0, #2               ; 020B2F50 0001a001
	lsreq    r0, r0, #0x16            ; 020B2F54 200ba001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020B2F58 f880bd08
	cmp      r5, #3                   ; 020B2F5C 030055e3
	addeq    r0, r7, r6, lsl #3       ; 020B2F60 86018700
	ldreq    r0, [r0, #4]             ; 020B2F64 04009005
	lsleq    r0, r0, #1               ; 020B2F68 8000a001
	lsreq    r4, r0, #0x1f            ; 020B2F6C a04fa001
	mov      r0, r4                   ; 020B2F70 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020B2F74 f880bde8


DexSetField::
; General logic (not yet identified)
; arm at 0x020B2F78, 0x15C bytes
; calls: SpeciesIsInGallery
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B2F78 f0412de9
	mov      r7, r1                   ; 020B2F7C 0170a0e1
	mov      r5, #0                   ; 020B2F80 0050a0e3
	mov      r8, r0                   ; 020B2F84 0080a0e1
	mov      r0, r7                   ; 020B2F88 0700a0e1
	mov      r1, r5                   ; 020B2F8C 0510a0e1
	mov      r6, r2                   ; 020B2F90 0260a0e1
	mov      r4, r3                   ; 020B2F94 0340a0e1
	bl       SpeciesIsInGallery       ; 020B2F98 b6ffffeb
	cmp      r0, #0                   ; 020B2F9C 000050e3
	moveq    r0, r5                   ; 020B2FA0 0500a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 020B2FA4 f081bd08
	cmp      r6, #0                   ; 020B2FA8 000056e3
	bne      .loc_020B2FF4            ; 020B2FAC 1000001a
	ldr      r0, [pc, #0x110]         ; 020B2FB0 10019fe5
	cmp      r4, r0                   ; 020B2FB4 000054e1
	movgt    r4, r0                   ; 020B2FB8 0040a0c1
	bgt      .loc_020B2FC8            ; 020B2FBC 010000ca
	cmp      r4, #0                   ; 020B2FC0 000054e3
	movlt    r4, r5                   ; 020B2FC4 0540a0b1
.loc_020B2FC8:
	add      r3, r8, r7, lsl #3       ; 020B2FC8 873188e0
	mov      r0, #0x400               ; 020B2FCC 010ba0e3
	rsb      r0, r0, #0               ; 020B2FD0 000060e2
	ldr      r2, [r3, #4]             ; 020B2FD4 042093e5
	and      r1, r4, r0, lsr #22      ; 020B2FD8 201b04e0
	and      r0, r2, r0               ; 020B2FDC 000002e0
	orr      r1, r0, r1               ; 020B2FE0 011080e1
	lsl      r0, r1, #0x16            ; 020B2FE4 010ba0e1
	str      r1, [r3, #4]             ; 020B2FE8 041083e5
	lsr      r0, r0, #0x16            ; 020B2FEC 200ba0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B2FF0 f081bde8
.loc_020B2FF4:
	cmp      r6, #1                   ; 020B2FF4 010056e3
	bne      .loc_020B303C            ; 020B2FF8 0f00001a
	ldr      r0, [pc, #0xc4]          ; 020B2FFC c4009fe5
	cmp      r4, r0                   ; 020B3000 000054e1
	movgt    r4, r0                   ; 020B3004 0040a0c1
	bgt      .loc_020B3014            ; 020B3008 010000ca
	cmp      r4, #0                   ; 020B300C 000054e3
	movlt    r4, r5                   ; 020B3010 0540a0b1
.loc_020B3014:
	add      r3, r8, r7, lsl #3       ; 020B3014 873188e0
	ldr      r2, [r3, #4]             ; 020B3018 042093e5
	ldr      r0, [pc, #0xa8]          ; 020B301C a8009fe5
	lsl      r1, r4, #0x16            ; 020B3020 041ba0e1
	and      r0, r2, r0               ; 020B3024 000002e0
	orr      r1, r0, r1, lsr #12      ; 020B3028 211680e1
	lsl      r0, r1, #0xc             ; 020B302C 0106a0e1
	str      r1, [r3, #4]             ; 020B3030 041083e5
	lsr      r0, r0, #0x16            ; 020B3034 200ba0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B3038 f081bde8
.loc_020B303C:
	cmp      r6, #2                   ; 020B303C 020056e3
	bne      .loc_020B3080            ; 020B3040 0e00001a
	cmp      r4, #0xff                ; 020B3044 ff0054e3
	movgt    r4, #0xff                ; 020B3048 ff40a0c3
	bgt      .loc_020B3058            ; 020B304C 010000ca
	cmp      r4, #0                   ; 020B3050 000054e3
	movlt    r4, r5                   ; 020B3054 0540a0b1
.loc_020B3058:
	add      r3, r8, r7, lsl #3       ; 020B3058 873188e0
	ldr      r2, [r3, #4]             ; 020B305C 042093e5
	ldr      r0, [pc, #0x68]          ; 020B3060 68009fe5
	lsl      r1, r4, #0x16            ; 020B3064 041ba0e1
	and      r0, r2, r0               ; 020B3068 000002e0
	orr      r1, r0, r1, lsr #2       ; 020B306C 211180e1
	lsl      r0, r1, #2               ; 020B3070 0101a0e1
	str      r1, [r3, #4]             ; 020B3074 041083e5
	lsr      r0, r0, #0x16            ; 020B3078 200ba0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B307C f081bde8
.loc_020B3080:
	cmp      r6, #3                   ; 020B3080 030056e3
	bne      .loc_020B30C0            ; 020B3084 0d00001a
	cmp      r4, #1                   ; 020B3088 010054e3
	movgt    r4, #1                   ; 020B308C 0140a0c3
	bgt      .loc_020B309C            ; 020B3090 010000ca
	cmp      r4, #0                   ; 020B3094 000054e3
	movlt    r4, r5                   ; 020B3098 0540a0b1
.loc_020B309C:
	add      r2, r8, r7, lsl #3       ; 020B309C 872188e0
	ldr      r1, [r2, #4]             ; 020B30A0 041092e5
	lsl      r0, r4, #0x1f            ; 020B30A4 840fa0e1
	bic      r1, r1, #0x40000000      ; 020B30A8 0111c1e3
	orr      r1, r1, r0, lsr #1       ; 020B30AC a01081e1
	lsl      r0, r1, #1               ; 020B30B0 8100a0e1
	str      r1, [r2, #4]             ; 020B30B4 041082e5
	lsr      r0, r0, #0x1f            ; 020B30B8 a00fa0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B30BC f081bde8
.loc_020B30C0:
	mov      r0, r5                   ; 020B30C0 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B30C4 f081bde8
	.word    0x000003E7          ; 020B30C8
	.word    0xFFF003FF          ; 020B30CC
	.word    0xC00FFFFF          ; 020B30D0


Sub_020B30D4::
; General logic (not yet identified)
; arm at 0x020B30D4, 0x18C bytes
; calls: SpeciesIsInGallery
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B30D4 f0412de9
	mov      r7, r1                   ; 020B30D8 0170a0e1
	mov      r4, #0                   ; 020B30DC 0040a0e3
	mov      r8, r0                   ; 020B30E0 0080a0e1
	mov      r0, r7                   ; 020B30E4 0700a0e1
	mov      r1, r4                   ; 020B30E8 0410a0e1
	mov      r6, r2                   ; 020B30EC 0260a0e1
	mov      r5, r3                   ; 020B30F0 0350a0e1
	bl       SpeciesIsInGallery       ; 020B30F4 5fffffeb
	cmp      r0, #0                   ; 020B30F8 000050e3
	moveq    r0, r4                   ; 020B30FC 0400a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 020B3100 f081bd08
	cmp      r6, #0                   ; 020B3104 000056e3
	bne      .loc_020B315C            ; 020B3108 1300001a
	add      ip, r8, r7, lsl #3       ; 020B310C 87c188e0
	ldr      r1, [ip, #4]             ; 020B3110 04109ce5
	ldr      r0, [pc, #0x138]         ; 020B3114 38019fe5
	lsl      r1, r1, #0x16            ; 020B3118 011ba0e1
	add      r3, r5, r1, lsr #22      ; 020B311C 213b85e0
	cmp      r3, r0                   ; 020B3120 000053e1
	movgt    r3, r0                   ; 020B3124 0030a0c1
	bgt      .loc_020B3134            ; 020B3128 010000ca
	cmp      r3, #0                   ; 020B312C 000053e3
	movlt    r3, r4                   ; 020B3130 0430a0b1
.loc_020B3134:
	mov      r0, #0x400               ; 020B3134 010ba0e3
	rsb      r0, r0, #0               ; 020B3138 000060e2
	ldr      r2, [ip, #4]             ; 020B313C 04209ce5
	and      r1, r3, r0, lsr #22      ; 020B3140 201b03e0
	and      r0, r2, r0               ; 020B3144 000002e0
	orr      r1, r0, r1               ; 020B3148 011080e1
	lsl      r0, r1, #0x16            ; 020B314C 010ba0e1
	str      r1, [ip, #4]             ; 020B3150 04108ce5
	lsr      r0, r0, #0x16            ; 020B3154 200ba0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B3158 f081bde8
.loc_020B315C:
	cmp      r6, #1                   ; 020B315C 010056e3
	bne      .loc_020B31B0            ; 020B3160 1200001a
	add      ip, r8, r7, lsl #3       ; 020B3164 87c188e0
	ldr      r1, [ip, #4]             ; 020B3168 04109ce5
	ldr      r0, [pc, #0xe0]          ; 020B316C e0009fe5
	lsl      r1, r1, #0xc             ; 020B3170 0116a0e1
	add      r3, r5, r1, lsr #22      ; 020B3174 213b85e0
	cmp      r3, r0                   ; 020B3178 000053e1
	movgt    r3, r0                   ; 020B317C 0030a0c1
	bgt      .loc_020B318C            ; 020B3180 010000ca
	cmp      r3, #0                   ; 020B3184 000053e3
	movlt    r3, r4                   ; 020B3188 0430a0b1
.loc_020B318C:
	ldr      r2, [ip, #4]             ; 020B318C 04209ce5
	ldr      r0, [pc, #0xc0]          ; 020B3190 c0009fe5
	lsl      r1, r3, #0x16            ; 020B3194 031ba0e1
	and      r0, r2, r0               ; 020B3198 000002e0
	orr      r1, r0, r1, lsr #12      ; 020B319C 211680e1
	lsl      r0, r1, #0xc             ; 020B31A0 0106a0e1
	str      r1, [ip, #4]             ; 020B31A4 04108ce5
	lsr      r0, r0, #0x16            ; 020B31A8 200ba0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B31AC f081bde8
.loc_020B31B0:
	cmp      r6, #2                   ; 020B31B0 020056e3
	bne      .loc_020B3200            ; 020B31B4 1100001a
	add      ip, r8, r7, lsl #3       ; 020B31B8 87c188e0
	ldr      r0, [ip, #4]             ; 020B31BC 04009ce5
	lsl      r0, r0, #2               ; 020B31C0 0001a0e1
	add      r3, r5, r0, lsr #22      ; 020B31C4 203b85e0
	cmp      r3, #0xff                ; 020B31C8 ff0053e3
	movgt    r3, #0xff                ; 020B31CC ff30a0c3
	bgt      .loc_020B31DC            ; 020B31D0 010000ca
	cmp      r3, #0                   ; 020B31D4 000053e3
	movlt    r3, r4                   ; 020B31D8 0430a0b1
.loc_020B31DC:
	ldr      r2, [ip, #4]             ; 020B31DC 04209ce5
	ldr      r0, [pc, #0x74]          ; 020B31E0 74009fe5
	lsl      r1, r3, #0x16            ; 020B31E4 031ba0e1
	and      r0, r2, r0               ; 020B31E8 000002e0
	orr      r1, r0, r1, lsr #2       ; 020B31EC 211180e1
	lsl      r0, r1, #2               ; 020B31F0 0101a0e1
	str      r1, [ip, #4]             ; 020B31F4 04108ce5
	lsr      r0, r0, #0x16            ; 020B31F8 200ba0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B31FC f081bde8
.loc_020B3200:
	cmp      r6, #3                   ; 020B3200 030056e3
	bne      .loc_020B324C            ; 020B3204 1000001a
	add      r2, r8, r7, lsl #3       ; 020B3208 872188e0
	ldr      r0, [r2, #4]             ; 020B320C 040092e5
	lsl      r0, r0, #1               ; 020B3210 8000a0e1
	add      r3, r5, r0, lsr #31      ; 020B3214 a03f85e0
	cmp      r3, #1                   ; 020B3218 010053e3
	movgt    r3, #1                   ; 020B321C 0130a0c3
	bgt      .loc_020B322C            ; 020B3220 010000ca
	cmp      r3, #0                   ; 020B3224 000053e3
	movlt    r3, r4                   ; 020B3228 0430a0b1
.loc_020B322C:
	ldr      r1, [r2, #4]             ; 020B322C 041092e5
	lsl      r0, r3, #0x1f            ; 020B3230 830fa0e1
	bic      r1, r1, #0x40000000      ; 020B3234 0111c1e3
	orr      r1, r1, r0, lsr #1       ; 020B3238 a01081e1
	lsl      r0, r1, #1               ; 020B323C 8100a0e1
	str      r1, [r2, #4]             ; 020B3240 041082e5
	lsr      r0, r0, #0x1f            ; 020B3244 a00fa0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B3248 f081bde8
.loc_020B324C:
	mov      r0, r4                   ; 020B324C 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020B3250 f081bde8
	.word    0x000003E7          ; 020B3254
	.word    0xFFF003FF          ; 020B3258
	.word    0xC00FFFFF          ; 020B325C


DexCount::
; Contains a loop
; arm at 0x020B3260, 0x74 bytes
; calls: SpeciesIsInGallery, DexGetField
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B3260 f84f2de9
	mov      r7, #0                   ; 020B3264 0070a0e3
	mov      sl, r0                   ; 020B3268 00a0a0e1
	mov      sb, r1                   ; 020B326C 0190a0e1
	mov      fp, r2                   ; 020B3270 02b0a0e1
	mov      r8, r7                   ; 020B3274 0780a0e1
	mov      r6, r7                   ; 020B3278 0760a0e1
	mov      r4, #3                   ; 020B327C 0340a0e3
	mov      r5, #1                   ; 020B3280 0150a0e3
.loc_020B3284:
	mov      r0, r6                   ; 020B3284 0600a0e1
	mov      r1, r5                   ; 020B3288 0510a0e1
	bl       SpeciesIsInGallery       ; 020B328C f9feffeb
	cmp      r0, #0                   ; 020B3290 000050e3
	beq      .loc_020B32B4            ; 020B3294 0600000a
	mov      r0, sl                   ; 020B3298 0a00a0e1
	mov      r1, r6                   ; 020B329C 0610a0e1
	mov      r2, r4                   ; 020B32A0 0420a0e1
	add      r8, r8, #1               ; 020B32A4 018088e2
	bl       DexGetField              ; 020B32A8 0effffeb
	cmp      r0, #0                   ; 020B32AC 000050e3
	addgt    r7, r7, #1               ; 020B32B0 017087c2
.loc_020B32B4:
	add      r6, r6, #1               ; 020B32B4 016086e2
	cmp      r6, #0x178               ; 020B32B8 5e0f56e3
	blt      .loc_020B3284            ; 020B32BC f0ffffba
	cmp      sb, #0                   ; 020B32C0 000059e3
	strne    r7, [sb]                 ; 020B32C4 00708915
	cmp      fp, #0                   ; 020B32C8 00005be3
	strne    r8, [fp]                 ; 020B32CC 00808b15
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B32D0 f88fbde8


ScriptSub_020B32D4::
; Leaf function (calls nothing)
; arm at 0x020B32D4, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 020B32D4 18009fe5
	mov      r1, #0                   ; 020B32D8 0010a0e3
	str      r1, [r0, #0x14]          ; 020B32DC 141080e5
	str      r1, [r0, #0x10]          ; 020B32E0 101080e5
	str      r1, [r0, #0xc]           ; 020B32E4 0c1080e5
	str      r1, [r0, #0x18]          ; 020B32E8 181080e5
	str      r1, [r0, #4]             ; 020B32EC 041080e5
	bx       lr                       ; 020B32F0 1eff2fe1
	.word    0x0223A7D0          ; 020B32F4


StageDataOpen::
; Reference-counted load of STAGE_DATA.PAK entry 0 (265 map records of 0x40
; bytes) into the global at 0x0223A7D0+0x10.  Pair with stage_data_close.
; arm at 0x020B32F8, 0x40 bytes
; calls: FsLoadFile
; called from 9 known site(s)
	.arm
	push     {r4, lr}                 ; 020B32F8 10402de9
	ldr      r4, [pc, #0x2c]          ; 020B32FC 2c409fe5
	ldr      r0, [r4, #0x10]          ; 020B3300 100094e5
	cmp      r0, #0                   ; 020B3304 000050e3
	bne      .loc_020B331C            ; 020B3308 0300001a
	; string "/STAGE_DATA.PAK"
	ldr      r0, [pc, #0x20]          ; 020B330C 20009fe5
	mov      r1, #0                   ; 020B3310 0010a0e3
	bl       FsLoadFile               ; 020B3314 a55bffeb
	str      r0, [r4, #0x10]          ; 020B3318 100084e5
.loc_020B331C:
	ldr      r0, [pc, #0xc]           ; 020B331C 0c009fe5
	ldr      r1, [r0, #0x14]          ; 020B3320 141090e5
	add      r1, r1, #1               ; 020B3324 011081e2
	str      r1, [r0, #0x14]          ; 020B3328 141080e5
	pop      {r4, pc}                 ; 020B332C 1080bde8
	.word    0x0223A7D0          ; 020B3330
	; ptr to string "/STAGE_DATA.PAK"
	.word    0x02159B8C          ; 020B3334


StageDataClose::
; Drops one reference to the map-record table and frees it when the count
; reaches zero.
; arm at 0x020B3338, 0x58 bytes
; calls: AllocCountDec, HeapFree
; called from 9 known site(s)
	.arm
	push     {r4, lr}                 ; 020B3338 10402de9
	ldr      r0, [pc, #0x44]          ; 020B333C 44009fe5
	ldr      r4, [r0, #0x10]          ; 020B3340 104090e5
	cmp      r4, #0                   ; 020B3344 000054e3
	ldrne    r1, [r0, #0x14]          ; 020B3348 14109015
	subne    r1, r1, #1               ; 020B334C 01104112
	strne    r1, [r0, #0x14]          ; 020B3350 14108015
	cmpne    r1, #1                   ; 020B3354 01005113
	popge    {r4, pc}                 ; 020B3358 1080bda8
	cmp      r4, #0                   ; 020B335C 000054e3
	beq      .loc_020B3368            ; 020B3360 0000000a
	bl       AllocCountDec            ; 020B3364 711bffeb
.loc_020B3368:
	ldr      r0, [pc, #0x1c]          ; 020B3368 1c009fe5
	mov      r1, r4                   ; 020B336C 0410a0e1
	ldr      r0, [r0]                 ; 020B3370 000090e5
	bl       HeapFree                 ; 020B3374 e0d4fdeb
	ldr      r0, [pc, #8]             ; 020B3378 08009fe5
	mov      r1, #0                   ; 020B337C 0010a0e3
	str      r1, [r0, #0x10]          ; 020B3380 101080e5
	pop      {r4, pc}                 ; 020B3384 1080bde8
	.word    0x0223A7D0          ; 020B3388
	.word    0x02173614          ; 020B338C


StageMapRecordGet::
; stage_map_record_get(map_id): returns the 0x40-byte record for a map from
; the STAGE_DATA entry-0 table, or 0 when the map has none.
; arm at 0x020B3390, 0x24 bytes
; calls: StageMapFindIndex
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 020B3390 08402de9
	bl       StageMapFindIndex        ; 020B3394 880000eb
	cmn      r0, #1                   ; 020B3398 010070e3
	ldrne    r1, [pc, #0xc]           ; 020B339C 0c109f15
	moveq    r0, #0                   ; 020B33A0 0000a003
	ldrne    r1, [r1, #0x10]          ; 020B33A4 10109115
	addne    r0, r1, r0, lsl #6       ; 020B33A8 00038110
	pop      {r3, pc}                 ; 020B33AC 0880bde8
	.word    0x0223A7D0          ; 020B33B0


StageEncountersLoad::
; stage_encounters_load(stage_id): reads STAGE_DATA.PAK entry stage_id+2
; (header h0,h1,count,16 then count x 0x1C-byte encounter records) into a
; fresh heap block, which is also stored at 0x0223A7D0+0xC, and returns it.
; arm at 0x020B33B4, 0x6C bytes
; calls: HeapAlloc, AllocCountInc, FsReadFileRange
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B33B4 70402de9
	ldr      r1, [pc, #0x50]          ; 020B33B8 50109fe5
	mov      r6, r0                   ; 020B33BC 0060a0e1
	ldr      r0, [r1]                 ; 020B33C0 000091e5
	ldr      r1, [pc, #0x48]          ; 020B33C4 48109fe5
	mov      r2, #4                   ; 020B33C8 0420a0e3
	bl       HeapAlloc                ; 020B33CC bed4fdeb
	movs     r5, r0                   ; 020B33D0 0050b0e1
	beq      .loc_020B33DC            ; 020B33D4 0000000a
	bl       AllocCountInc            ; 020B33D8 4e1bffeb
.loc_020B33DC:
	ldr      r4, [pc, #0x34]          ; 020B33DC 34409fe5
	; string "/STAGE_DATA.PAK"
	ldr      r0, [pc, #0x34]          ; 020B33E0 34009fe5
	ldr      r3, [pc, #0x28]          ; 020B33E4 28309fe5
	mov      r2, r5                   ; 020B33E8 0520a0e1
	str      r5, [r4, #0xc]           ; 020B33EC 0c5084e5
	add      r1, r6, #2               ; 020B33F0 021086e2
	bl       FsReadFileRange          ; 020B33F4 aa5bffeb
	ldr      r1, [r4, #0xc]           ; 020B33F8 0c1094e5
	ldr      r0, [r1, #0xc]           ; 020B33FC 0c0091e5
	add      r0, r0, r1               ; 020B3400 010080e0
	str      r0, [r1, #0xc]           ; 020B3404 0c0081e5
	ldr      r0, [r4, #0xc]           ; 020B3408 0c0094e5
	pop      {r4, r5, r6, pc}         ; 020B340C 7080bde8
	.word    0x02173614          ; 020B3410
	.word    0x00004240          ; 020B3414
	.word    0x0223A7D0          ; 020B3418
	; ptr to string "/STAGE_DATA.PAK"
	.word    0x02159B9C          ; 020B341C


StageMapDefaultStage::
; Returns the default encounter stage id (map record word 3) when map record
; flag 0x10 is set, otherwise -1.
; arm at 0x020B3420, 0x30 bytes
; calls: StageDataOpen, StageMapRecordGet, StageDataClose
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B3420 10402de9
	mov      r4, r0                   ; 020B3424 0040a0e1
	bl       StageDataOpen            ; 020B3428 b2ffffeb
	mov      r0, r4                   ; 020B342C 0400a0e1
	bl       StageMapRecordGet        ; 020B3430 d6ffffeb
	ldr      r1, [r0, #0x20]          ; 020B3434 201090e5
	tst      r1, #0x10                ; 020B3438 100011e3
	ldrne    r4, [r0, #0xc]           ; 020B343C 0c409015
	mvneq    r4, #0                   ; 020B3440 0040e003
	bl       StageDataClose           ; 020B3444 bbffffeb
	mov      r0, r4                   ; 020B3448 0400a0e1
	pop      {r4, pc}                 ; 020B344C 1080bde8


StageEncounterPick::
; Weighted random pick of one encounter record from a loaded stage table.
; Only records accepted by stage_encounter_is_eligible take part; the weight
; is record word 5.  Returns the record index or -1.
; arm at 0x020B3450, 0x128 bytes
; calls: HeapAlloc, AllocCountInc, StageEncounterGet, StageEncounterIsEligible, RandRange, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B3450 f84f2de9
	mov      sl, r0                   ; 020B3454 00a0a0e1
	ldr      r0, [pc, #0x114]         ; 020B3458 14019fe5
	ldr      r1, [sl, #8]             ; 020B345C 08109ae5
	ldr      r0, [r0]                 ; 020B3460 000090e5
	lsl      r1, r1, #2               ; 020B3464 0111a0e1
	mov      r2, #4                   ; 020B3468 0420a0e3
	mvn      fp, #0                   ; 020B346C 00b0e0e3
	bl       HeapAlloc                ; 020B3470 95d4fdeb
	movs     r8, r0                   ; 020B3474 0080b0e1
	beq      .loc_020B3480            ; 020B3478 0000000a
	bl       AllocCountInc            ; 020B347C 251bffeb
.loc_020B3480:
	ldr      r0, [pc, #0xec]          ; 020B3480 ec009fe5
	ldr      r1, [sl, #8]             ; 020B3484 08109ae5
	ldr      r0, [r0]                 ; 020B3488 000090e5
	lsl      r1, r1, #2               ; 020B348C 0111a0e1
	mov      r2, #4                   ; 020B3490 0420a0e3
	bl       HeapAlloc                ; 020B3494 8cd4fdeb
	movs     sb, r0                   ; 020B3498 0090b0e1
	beq      .loc_020B34A4            ; 020B349C 0000000a
	bl       AllocCountInc            ; 020B34A0 1c1bffeb
.loc_020B34A4:
	ldr      r0, [sl, #8]             ; 020B34A4 08009ae5
	mov      r6, #0                   ; 020B34A8 0060a0e3
	mov      r7, r6                   ; 020B34AC 0670a0e1
	mov      r5, r6                   ; 020B34B0 0650a0e1
	cmp      r0, #0                   ; 020B34B4 000050e3
	ble      .loc_020B34F8            ; 020B34B8 0e0000da
.loc_020B34BC:
	mov      r0, sl                   ; 020B34BC 0a00a0e1
	mov      r1, r5                   ; 020B34C0 0510a0e1
	bl       StageEncounterGet        ; 020B34C4 7b0000eb
	mov      r4, r0                   ; 020B34C8 0040a0e1
	bl       StageEncounterIsEligible ; 020B34CC 840000eb
	cmp      r0, #0                   ; 020B34D0 000050e3
	ldrne    r0, [r4, #0x14]          ; 020B34D4 14009415
	strne    r5, [r8, r7, lsl #2]     ; 020B34D8 07518817
	addne    r6, r6, r0               ; 020B34DC 00608610
	strne    r6, [sb, r7, lsl #2]     ; 020B34E0 07618917
	ldr      r0, [sl, #8]             ; 020B34E4 08009ae5
	add      r5, r5, #1               ; 020B34E8 015085e2
	addne    r7, r7, #1               ; 020B34EC 01708712
	cmp      r5, r0                   ; 020B34F0 000055e1
	blt      .loc_020B34BC            ; 020B34F4 f0ffffba
.loc_020B34F8:
	cmp      r7, #0                   ; 020B34F8 000057e3
	beq      .loc_020B3534            ; 020B34FC 0c00000a
	lsl      r0, r6, #0x10            ; 020B3500 0608a0e1
	lsr      r0, r0, #0x10            ; 020B3504 2008a0e1
	bl       RandRange                ; 020B3508 3917ffeb
	cmp      r7, #0                   ; 020B350C 000057e3
	mov      r2, #0                   ; 020B3510 0020a0e3
	ble      .loc_020B3534            ; 020B3514 060000da
.loc_020B3518:
	ldr      r1, [sb, r2, lsl #2]     ; 020B3518 021199e7
	cmp      r0, r1                   ; 020B351C 010050e1
	ldrlt    fp, [r8, r2, lsl #2]     ; 020B3520 02b198b7
	blt      .loc_020B3534            ; 020B3524 020000ba
	add      r2, r2, #1               ; 020B3528 012082e2
	cmp      r2, r7                   ; 020B352C 070052e1
	blt      .loc_020B3518            ; 020B3530 f8ffffba
.loc_020B3534:
	cmp      r8, #0                   ; 020B3534 000058e3
	beq      .loc_020B3540            ; 020B3538 0000000a
	bl       AllocCountDec            ; 020B353C fb1affeb
.loc_020B3540:
	ldr      r0, [pc, #0x2c]          ; 020B3540 2c009fe5
	mov      r1, r8                   ; 020B3544 0810a0e1
	ldr      r0, [r0]                 ; 020B3548 000090e5
	bl       HeapFree                 ; 020B354C 6ad4fdeb
	cmp      sb, #0                   ; 020B3550 000059e3
	beq      .loc_020B355C            ; 020B3554 0000000a
	bl       AllocCountDec            ; 020B3558 f41affeb
.loc_020B355C:
	ldr      r0, [pc, #0x10]          ; 020B355C 10009fe5
	mov      r1, sb                   ; 020B3560 0910a0e1
	ldr      r0, [r0]                 ; 020B3564 000090e5
	bl       HeapFree                 ; 020B3568 63d4fdeb
	mov      r0, fp                   ; 020B356C 0b00a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B3570 f88fbde8
	.word    0x02173614          ; 020B3574


StageEncountersFree::
; Frees the encounter table loaded by stage_encounters_load.
; arm at 0x020B3578, 0x44 bytes
; calls: AllocCountDec, HeapFree
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020B3578 10402de9
	ldr      r0, [pc, #0x30]          ; 020B357C 30009fe5
	ldr      r4, [r0, #0xc]           ; 020B3580 0c4090e5
	cmp      r4, #0                   ; 020B3584 000054e3
	popeq    {r4, pc}                 ; 020B3588 1080bd08
	beq      .loc_020B3594            ; 020B358C 0000000a
	bl       AllocCountDec            ; 020B3590 e61affeb
.loc_020B3594:
	ldr      r0, [pc, #0x1c]          ; 020B3594 1c009fe5
	mov      r1, r4                   ; 020B3598 0410a0e1
	ldr      r0, [r0]                 ; 020B359C 000090e5
	bl       HeapFree                 ; 020B35A0 55d4fdeb
	ldr      r0, [pc, #8]             ; 020B35A4 08009fe5
	mov      r1, #0                   ; 020B35A8 0010a0e3
	str      r1, [r0, #0xc]           ; 020B35AC 0c1080e5
	pop      {r4, pc}                 ; 020B35B0 1080bde8
	.word    0x0223A7D0          ; 020B35B4
	.word    0x02173614          ; 020B35B8


StageMapFindIndex::
; Linear search of the 0x109 (265) map records for one whose first word equals
; map_id.  Returns the index or -1.
; arm at 0x020B35BC, 0x40 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B35BC 08402de9
	ldr      r1, [pc, #0x30]          ; 020B35C0 30109fe5
	mvn      ip, #0                   ; 020B35C4 00c0e0e3
	ldr      lr, [r1, #0x10]          ; 020B35C8 10e091e5
	mov      r3, #0                   ; 020B35CC 0030a0e3
	rsb      r1, ip, #0x108           ; 020B35D0 421f6ce2
.loc_020B35D4:
	ldr      r2, [lr, r3, lsl #6]     ; 020B35D4 03239ee7
	cmp      r0, r2                   ; 020B35D8 020050e1
	moveq    ip, r3                   ; 020B35DC 03c0a001
	beq      .loc_020B35F0            ; 020B35E0 0200000a
	add      r3, r3, #1               ; 020B35E4 013083e2
	cmp      r3, r1                   ; 020B35E8 010053e1
	blt      .loc_020B35D4            ; 020B35EC f8ffffba
.loc_020B35F0:
	mov      r0, ip                   ; 020B35F0 0c00a0e1
	pop      {r3, pc}                 ; 020B35F4 0880bde8
	.word    0x0223A7D0          ; 020B35F8


ScriptSub_020B35FC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B35FC, 0x60 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020B35FC 08402de9
	; ptr 0x0215960C
	ldr      r1, [pc, #0x4c]          ; 020B3600 4c109fe5
	mvn      lr, #0                   ; 020B3604 00e0e0e3
	ldrsh    r2, [r1]                 ; 020B3608 f020d1e1
	mov      ip, #0                   ; 020B360C 00c0a0e3
	cmp      r2, lr                   ; 020B3610 0e0052e1
	beq      .loc_020B364C            ; 020B3614 0c00000a
	lsl      r0, r0, #0x10            ; 020B3618 0008a0e1
	asr      r3, r0, #0x10            ; 020B361C 4038a0e1
.loc_020B3620:
	lsl      r2, ip, #2               ; 020B3620 0c21a0e1
	ldrsh    r0, [r1, r2]             ; 020B3624 f20091e1
	cmp      r3, r0                   ; 020B3628 000053e1
	; ptr 0x0215960E
	ldreq    r0, [pc, #0x24]          ; 020B362C 24009f05
	ldrsheq  lr, [r0, r2]             ; 020B3630 f2e09001
	beq      .loc_020B364C            ; 020B3634 0400000a
	add      ip, ip, #1               ; 020B3638 01c08ce2
	lsl      r0, ip, #2               ; 020B363C 0c01a0e1
	ldrsh    r0, [r1, r0]             ; 020B3640 f00091e1
	cmp      r0, lr                   ; 020B3644 0e0050e1
	bne      .loc_020B3620            ; 020B3648 f4ffff1a
.loc_020B364C:
	mov      r0, lr                   ; 020B364C 0e00a0e1
	pop      {r3, pc}                 ; 020B3650 0880bde8
	.word    0x0215960C          ; 020B3654
	.word    0x0215960E          ; 020B3658


ScriptSub_020B365C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B365C, 0x5C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020B365C 08402de9
	; ptr 0x0215960C
	ldr      r1, [pc, #0x4c]          ; 020B3660 4c109fe5
	mvn      lr, #0                   ; 020B3664 00e0e0e3
	ldrsh    r2, [r1]                 ; 020B3668 f020d1e1
	mov      ip, #0                   ; 020B366C 00c0a0e3
	cmp      r2, lr                   ; 020B3670 0e0052e1
	beq      .loc_020B36AC            ; 020B3674 0c00000a
	lsl      r0, r0, #0x10            ; 020B3678 0008a0e1
	asr      r3, r0, #0x10            ; 020B367C 4038a0e1
.loc_020B3680:
	add      r0, r1, ip, lsl #2       ; 020B3680 0c0181e0
	ldrsh    r0, [r0, #2]             ; 020B3684 f200d0e1
	lsl      r2, ip, #2               ; 020B3688 0c21a0e1
	cmp      r3, r0                   ; 020B368C 000053e1
	ldrsheq  lr, [r1, r2]             ; 020B3690 f2e09101
	beq      .loc_020B36AC            ; 020B3694 0400000a
	add      ip, ip, #1               ; 020B3698 01c08ce2
	lsl      r0, ip, #2               ; 020B369C 0c01a0e1
	ldrsh    r0, [r1, r0]             ; 020B36A0 f00091e1
	cmp      r0, lr                   ; 020B36A4 0e0050e1
	bne      .loc_020B3680            ; 020B36A8 f4ffff1a
.loc_020B36AC:
	mov      r0, lr                   ; 020B36AC 0e00a0e1
	pop      {r3, pc}                 ; 020B36B0 0880bde8
	.word    0x0215960C          ; 020B36B4


StageEncounterGet::
; stage_encounter_get(table, index): returns the address of the 0x1C-byte
; encounter record, or 0 when out of range.
; arm at 0x020B36B8, 0x2C bytes
; called from 2 known site(s)
	.arm
	cmp      r1, #0                   ; 020B36B8 000051e3
	blt      .loc_020B36CC            ; 020B36BC 020000ba
	ldr      r2, [r0, #8]             ; 020B36C0 082090e5
	cmp      r1, r2                   ; 020B36C4 020051e1
	blt      .loc_020B36D4            ; 020B36C8 010000ba
.loc_020B36CC:
	mov      r0, #0                   ; 020B36CC 0000a0e3
	bx       lr                       ; 020B36D0 1eff2fe1
.loc_020B36D4:
	ldr      r2, [r0, #0xc]           ; 020B36D4 0c2090e5
	mov      r0, #0x1c                ; 020B36D8 1c00a0e3
	mla      r0, r1, r0, r2           ; 020B36DC 912020e0
	bx       lr                       ; 020B36E0 1eff2fe1


StageEncounterIsEligible::
; True when the four event-flag conditions of an encounter record (words 1-4)
; all hold: -1 = no condition, n > 0 = flag n must be set, n < 0 = flag -n
; must be clear.
; arm at 0x020B36E4, 0xBC bytes
; calls: EventFlagTest
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B36E4 f8402de9
	mov      r6, #0                   ; 020B36E8 0060a0e3
	mov      r4, r0                   ; 020B36EC 0040a0e1
	mov      r7, r6                   ; 020B36F0 0670a0e1
	mvn      r5, #0                   ; 020B36F4 0050e0e3
.loc_020B36F8:
	add      r0, r4, r7, lsl #2       ; 020B36F8 070184e0
	ldr      r0, [r0, #4]             ; 020B36FC 040090e5
	cmp      r0, r5                   ; 020B3700 050050e1
	addeq    r6, r6, #1               ; 020B3704 01608602
	beq      .loc_020B3734            ; 020B3708 0900000a
	cmp      r0, #0                   ; 020B370C 000050e3
	ble      .loc_020B3724            ; 020B3710 030000da
	bl       EventFlagTest            ; 020B3714 70e6ffeb
	cmp      r0, #0                   ; 020B3718 000050e3
	addne    r6, r6, #1               ; 020B371C 01608612
	b        .loc_020B3734            ; 020B3720 030000ea
.loc_020B3724:
	rsb      r0, r0, #0               ; 020B3724 000060e2
	bl       EventFlagTest            ; 020B3728 6be6ffeb
	cmp      r0, #0                   ; 020B372C 000050e3
	addeq    r6, r6, #1               ; 020B3730 01608602
.loc_020B3734:
	add      r7, r7, #1               ; 020B3734 017087e2
	cmp      r7, #2                   ; 020B3738 020057e3
	blt      .loc_020B36F8            ; 020B373C edffffba
	mov      r7, #0                   ; 020B3740 0070a0e3
	mvn      r5, #0                   ; 020B3744 0050e0e3
.loc_020B3748:
	add      r0, r4, r7, lsl #2       ; 020B3748 070184e0
	ldr      r0, [r0, #0xc]           ; 020B374C 0c0090e5
	cmp      r0, r5                   ; 020B3750 050050e1
	addeq    r6, r6, #1               ; 020B3754 01608602
	beq      .loc_020B3784            ; 020B3758 0900000a
	cmp      r0, #0                   ; 020B375C 000050e3
	ble      .loc_020B3774            ; 020B3760 030000da
	bl       EventFlagTest            ; 020B3764 5ce6ffeb
	cmp      r0, #0                   ; 020B3768 000050e3
	addne    r6, r6, #1               ; 020B376C 01608612
	b        .loc_020B3784            ; 020B3770 030000ea
.loc_020B3774:
	rsb      r0, r0, #0               ; 020B3774 000060e2
	bl       EventFlagTest            ; 020B3778 57e6ffeb
	cmp      r0, #0                   ; 020B377C 000050e3
	addeq    r6, r6, #1               ; 020B3780 01608602
.loc_020B3784:
	add      r7, r7, #1               ; 020B3784 017087e2
	cmp      r7, #2                   ; 020B3788 020057e3
	blt      .loc_020B3748            ; 020B378C edffffba
	mov      r0, #1                   ; 020B3790 0100a0e3
	cmp      r6, #4                   ; 020B3794 040056e3
	movne    r0, #0                   ; 020B3798 0000a013
	pop      {r3, r4, r5, r6, r7, pc} ; 020B379C f880bde8


DropTableOpen::
; Reference-counted load of STAGE_DATA.PAK entry 1 (247 drop rows x 0x30
; bytes) into 0x0223A7D0+4.  Pair with drop_table_close.
; arm at 0x020B37A0, 0x40 bytes
; calls: FsLoadFile
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B37A0 10402de9
	ldr      r4, [pc, #0x2c]          ; 020B37A4 2c409fe5
	ldr      r0, [r4, #4]             ; 020B37A8 040094e5
	cmp      r0, #0                   ; 020B37AC 000050e3
	bne      .loc_020B37C4            ; 020B37B0 0300001a
	; string "/STAGE_DATA.PAK"
	ldr      r0, [pc, #0x20]          ; 020B37B4 20009fe5
	mov      r1, #1                   ; 020B37B8 0110a0e3
	bl       FsLoadFile               ; 020B37BC 7b5affeb
	str      r0, [r4, #4]             ; 020B37C0 040084e5
.loc_020B37C4:
	ldr      r0, [pc, #0xc]           ; 020B37C4 0c009fe5
	ldr      r1, [r0, #0x18]          ; 020B37C8 181090e5
	add      r1, r1, #1               ; 020B37CC 011081e2
	str      r1, [r0, #0x18]          ; 020B37D0 181080e5
	pop      {r4, pc}                 ; 020B37D4 1080bde8
	.word    0x0223A7D0          ; 020B37D8
	; ptr to string "/STAGE_DATA.PAK"
	.word    0x02159BAC          ; 020B37DC


DropTableClose::
; Drops one reference to the drop table and frees it at zero.
; arm at 0x020B37E0, 0x58 bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B37E0 10402de9
	ldr      r0, [pc, #0x44]          ; 020B37E4 44009fe5
	ldr      r4, [r0, #4]             ; 020B37E8 044090e5
	cmp      r4, #0                   ; 020B37EC 000054e3
	ldrne    r1, [r0, #0x18]          ; 020B37F0 18109015
	subne    r1, r1, #1               ; 020B37F4 01104112
	strne    r1, [r0, #0x18]          ; 020B37F8 18108015
	cmpne    r1, #1                   ; 020B37FC 01005113
	popge    {r4, pc}                 ; 020B3800 1080bda8
	cmp      r4, #0                   ; 020B3804 000054e3
	beq      .loc_020B3810            ; 020B3808 0000000a
	bl       AllocCountDec            ; 020B380C 471affeb
.loc_020B3810:
	ldr      r0, [pc, #0x1c]          ; 020B3810 1c009fe5
	mov      r1, r4                   ; 020B3814 0410a0e1
	ldr      r0, [r0]                 ; 020B3818 000090e5
	bl       HeapFree                 ; 020B381C b6d3fdeb
	ldr      r0, [pc, #8]             ; 020B3820 08009fe5
	mov      r1, #0                   ; 020B3824 0010a0e3
	str      r1, [r0, #4]             ; 020B3828 041080e5
	pop      {r4, pc}                 ; 020B382C 1080bde8
	.word    0x0223A7D0          ; 020B3830
	.word    0x02173614          ; 020B3834


DropRowGet::
; drop_row_get(row): returns the 0x30-byte drop row (6 pairs of chance-per-
; mille and item id) or 0 when row >= 0xF7.
; arm at 0x020B3838, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x20]          ; 020B3838 20109fe5
	ldr      r2, [r1, #4]             ; 020B383C 042091e5
	cmp      r2, #0                   ; 020B3840 000052e3
	moveq    r0, #0                   ; 020B3844 0000a003
	bxeq     lr                       ; 020B3848 1eff2f01
	cmp      r0, #0xf7                ; 020B384C f70050e3
	movhs    r0, #0                   ; 020B3850 0000a023
	movlo    r1, #0x30                ; 020B3854 3010a033
	mlalo    r0, r1, r0, r2           ; 020B3858 91202030
	bx       lr                       ; 020B385C 1eff2fe1
	.word    0x0223A7D0          ; 020B3860


DropRowRoll::
; drop_row_roll(row): rolls rand_range(1000) against the cumulative chances of
; the row's 6 entries and returns the item id of the entry that hits, or -1.
; arm at 0x020B3864, 0x50 bytes
; calls: DropRowGet, RandRange
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B3864 38402de9
	mvn      r5, #0                   ; 020B3868 0050e0e3
	bl       DropRowGet               ; 020B386C f1ffffeb
	movs     r4, r0                   ; 020B3870 0040b0e1
	beq      .loc_020B38AC            ; 020B3874 0c00000a
	mov      r0, #0x3e8               ; 020B3878 fa0fa0e3
	bl       RandRange                ; 020B387C 5c16ffeb
	mov      r3, #0                   ; 020B3880 0030a0e3
	mov      r2, r3                   ; 020B3884 0320a0e1
.loc_020B3888:
	ldr      r1, [r4, r2, lsl #3]     ; 020B3888 821194e7
	add      r3, r3, r1               ; 020B388C 013083e0
	cmp      r0, r3                   ; 020B3890 030050e1
	addlt    r0, r4, r2, lsl #3       ; 020B3894 820184b0
	ldrlt    r5, [r0, #4]             ; 020B3898 045090b5
	blt      .loc_020B38AC            ; 020B389C 020000ba
	add      r2, r2, #1               ; 020B38A0 012082e2
	cmp      r2, #6                   ; 020B38A4 060052e3
	blt      .loc_020B3888            ; 020B38A8 f6ffffba
.loc_020B38AC:
	mov      r0, r5                   ; 020B38AC 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020B38B0 3880bde8


Sub_020B38B4::
; General logic (not yet identified)
; arm at 0x020B38B4, 0x20 bytes
; calls: Sub_020B38D4, MsgGetString
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020B38B4 08402de9
	bl       Sub_020B38D4             ; 020B38B8 050000eb
	ldr      r2, [pc, #0xc]           ; 020B38BC 0c209fe5
	mov      r1, r0                   ; 020B38C0 0010a0e1
	ldr      r0, [r2]                 ; 020B38C4 000092e5
	bl       MsgGetString             ; 020B38C8 e7c7ffeb
	pop      {r3, pc}                 ; 020B38CC 0880bde8
	.word    0x0223A7D0          ; 020B38D0


Sub_020B38D4::
; General logic (not yet identified)
; arm at 0x020B38D4, 0x28 bytes
; calls: StageDataOpen, SaveGetMap, StageMapRecordGet, StageDataClose
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020B38D4 10402de9
	bl       StageDataOpen            ; 020B38D8 86feffeb
	bl       SaveGetMap               ; 020B38DC 36e9ffeb
	bl       StageMapRecordGet        ; 020B38E0 aafeffeb
	mvn      r4, #0                   ; 020B38E4 0040e0e3
	cmp      r0, #0                   ; 020B38E8 000050e3
	ldrne    r4, [r0, #0x14]          ; 020B38EC 14409015
	bl       StageDataClose           ; 020B38F0 90feffeb
	mov      r0, r4                   ; 020B38F4 0400a0e1
	pop      {r4, pc}                 ; 020B38F8 1080bde8

