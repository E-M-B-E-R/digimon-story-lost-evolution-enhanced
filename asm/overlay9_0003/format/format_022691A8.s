; format/format_022691A8.s  0x022691A8-0x0226C914  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_022691A8::
; References strings: "game_region" | "game_debug" | "game_mode"
; Contains a loop
; arm at 0x022691A8, 0x34C bytes, class: format
; calls: Sub_02269B10, Sub_02268B9C, Sub_022661AC, Thunk_022661D8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 022691A8 f8412de9
	sub      sp, sp, #0x24            ; 022691AC 24d04de2
	ldr      r2, [pc, #0x300]         ; 022691B0 00239fe5
	mov      r6, r0                   ; 022691B4 0060a0e1
	ldr      r5, [r2]                 ; 022691B8 005092e5
	cmp      r1, #0xb                 ; 022691BC 0b0051e3
	mov      r4, #0                   ; 022691C0 0040a0e3
	addls    pc, pc, r1, lsl #2       ; 022691C4 01f18f90
	b        .loc_022694AC            ; 022691C8 b70000ea
.loc_022691CC:
	b        .loc_022694AC            ; 022691CC b60000ea
.loc_022691D0:
	b        .loc_022691FC            ; 022691D0 090000ea
.loc_022691D4:
	b        .loc_022692A0            ; 022691D4 310000ea
.loc_022691D8:
	b        .loc_022694AC            ; 022691D8 b30000ea
.loc_022691DC:
	b        .loc_022694AC            ; 022691DC b20000ea
.loc_022691E0:
	b        .loc_022694AC            ; 022691E0 b10000ea
.loc_022691E4:
	b        .loc_022694AC            ; 022691E4 b00000ea
.loc_022691E8:
	b        .loc_022694A0            ; 022691E8 ac0000ea
.loc_022691EC:
	b        .loc_022692E0            ; 022691EC 3b0000ea
.loc_022691F0:
	b        .loc_022692F4            ; 022691F0 3f0000ea
.loc_022691F4:
	b        .loc_022693C8            ; 022691F4 730000ea
.loc_022691F8:
	b        .loc_02269474            ; 022691F8 9d0000ea
.loc_022691FC:
	bl       Sub_0205862C             ; 022691FC 0abdf7eb
	bl       Sub_020610A0             ; 02269200 a6dff7eb
	bl       Sub_02269B10             ; 02269204 410200eb
	bl       Sub_02268B9C             ; 02269208 63feffeb
	mov      r5, r0                   ; 0226920C 0050a0e1
	mvn      r0, #0                   ; 02269210 0000e0e3
	str      r0, [r5, #0x6c]          ; 02269214 6c0085e5
	strb     r0, [r5, #0x80]          ; 02269218 8000c5e5
	strb     r0, [r5, #0x81]          ; 0226921C 8100c5e5
	ldr      r1, [r6, #4]             ; 02269220 041096e5
	mov      r7, #0x80                ; 02269224 8070a0e3
	str      r1, [r5, #0x74]          ; 02269228 741085e5
	ldr      r2, [r6, #8]             ; 0226922C 082096e5
	add      r0, r5, #0xa0            ; 02269230 a00085e2
	str      r2, [r5, #0x78]          ; 02269234 782085e5
	str      r4, [r5, #0x7c]          ; 02269238 7c4085e5
	str      r4, [r5, #0x5d8]         ; 0226923C d84585e5
	mov      r1, r4                   ; 02269240 0410a0e1
	mov      r2, r7                   ; 02269244 0720a0e1
	str      r4, [r5, #0x5dc]         ; 02269248 dc4585e5
	bl       MiCpuFill8               ; 0226924C 4d7bf6eb
	add      r0, r5, #0x120           ; 02269250 120e85e2
	mov      r1, r4                   ; 02269254 0410a0e1
	mov      r2, #0x400               ; 02269258 012ba0e3
	bl       MiCpuFill8               ; 0226925C 497bf6eb
	add      r0, r5, #0xc1            ; 02269260 c10085e2
	mov      r2, r7                   ; 02269264 0720a0e1
	strb     r4, [r5, #0x4c0]         ; 02269268 c044c5e5
	add      r0, r0, #0x400           ; 0226926C 010b80e2
	mov      r1, r4                   ; 02269270 0410a0e1
	bl       MiCpuFill8               ; 02269274 437bf6eb
	ldr      r0, [r6, #0x30]          ; 02269278 300096e5
	bl       Sub_022661AC             ; 0226927C caf3ffeb
	cmp      r0, #0                   ; 02269280 000050e3
	bne      .loc_02269290            ; 02269284 0100001a
	ldr      r0, [r6, #0x30]          ; 02269288 300096e5
	bl       Thunk_022661D8           ; 0226928C d1f3ffeb
.loc_02269290:
	str      r4, [r5, #0x68]          ; 02269290 684085e5
	mov      r0, #1                   ; 02269294 0100a0e3
.loc_02269298:
	str      r0, [r6, #0x20]          ; 02269298 200086e5
	b        .loc_022694AC            ; 0226929C 820000ea
.loc_022692A0:
	bl       Sub_020610A0             ; 022692A0 7edff7eb
	mov      r0, #0xd                 ; 022692A4 0d00a0e3
	str      r0, [r6, #0x20]          ; 022692A8 200086e5
	ldr      r0, [r5, #0x68]          ; 022692AC 680095e5
	tst      r0, #1                   ; 022692B0 010010e3
	movne    r0, #0xc                 ; 022692B4 0c00a013
	strne    r0, [r6, #0x20]          ; 022692B8 20008615
	ldr      r0, [r5, #0x68]          ; 022692BC 680095e5
	tst      r0, #2                   ; 022692C0 020010e3
	movne    r0, #0xb                 ; 022692C4 0b00a013
	strne    r0, [r6, #0x20]          ; 022692C8 20008615
	ldr      r0, [r5, #0x68]          ; 022692CC 680095e5
	tst      r0, #8                   ; 022692D0 080010e3
	movne    r0, #0xa                 ; 022692D4 0a00a013
	strne    r0, [r6, #0x20]          ; 022692D8 20008615
	b        .loc_022694AC            ; 022692DC 720000ea
.loc_022692E0:
	mov      r0, r5                   ; 022692E0 0500a0e1
	bl       Sub_02058138             ; 022692E4 93bbf7eb
	bl       Sub_02058168             ; 022692E8 9ebbf7eb
	mov      r0, #2                   ; 022692EC 0200a0e3
	b        .loc_02269298            ; 022692F0 e8ffffea
.loc_022692F4:
	ldr      r0, [r5, #0x68]          ; 022692F4 680095e5
	tst      r0, #1                   ; 022692F8 010010e3
	addeq    sp, sp, #0x24            ; 022692FC 24d08d02
	moveq    r0, r4                   ; 02269300 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02269304 f881bd08
	; string "game_region"
	ldr      r1, [pc, #0x1ac]         ; 02269308 ac119fe5
	; ptr 0x02275864
	ldr      r2, [pc, #0x1ac]         ; 0226930C ac219fe5
	mov      r0, r4                   ; 02269310 0400a0e1
	str      r4, [r5, #0x6c]          ; 02269314 6c4085e5
	bl       Sub_0206582C             ; 02269318 43f1f7eb
	; string "game_debug"
	ldr      r1, [pc, #0x1a0]         ; 0226931C a0119fe5
	mov      r0, r4                   ; 02269320 0400a0e1
	add      r2, r5, #0x7c            ; 02269324 7c2085e2
	bl       Sub_02065704             ; 02269328 f5f0f7eb
	; string "game_mode"
	ldr      r1, [pc, #0x194]         ; 0226932C 94119fe5
	mov      r0, r4                   ; 02269330 0400a0e1
	add      r2, r5, #0x74            ; 02269334 742085e2
	bl       Sub_02065704             ; 02269338 f1f0f7eb
	; string "game_grade"
	ldr      r1, [pc, #0x188]         ; 0226933C 88119fe5
	mov      r0, r4                   ; 02269340 0400a0e1
	add      r2, r5, #0x78            ; 02269344 782085e2
	bl       Sub_02065704             ; 02269348 edf0f7eb
	ldr      r8, [pc, #0x17c]         ; 0226934C 7c819fe5
	mov      r7, #0x7f                ; 02269350 7f70a0e3
	mov      r1, r4                   ; 02269354 0410a0e1
	mov      r0, r8                   ; 02269358 0800a0e1
	mov      r2, r7                   ; 0226935C 0720a0e1
	bl       MiCpuFill8               ; 02269360 087bf6eb
	; string "game_region='jp' and game_debug=%d"
	ldr      r2, [pc, #0x168]         ; 02269364 68219fe5
	ldr      r3, [r5, #0x7c]          ; 02269368 7c3095e5
	mov      r1, r7                   ; 0226936C 0710a0e1
	mov      r0, r8                   ; 02269370 0800a0e1
	bl       Sub_0201B7F0             ; 02269374 1dc9f6eb
	str      r5, [sp]                 ; 02269378 00508de5
	str      r4, [sp, #4]             ; 0226937C 04408de5
	; func pointer
	ldr      r1, [pc, #0x150]         ; 02269380 50119fe5
	str      r4, [sp, #8]             ; 02269384 08408de5
	str      r1, [sp, #0xc]           ; 02269388 0c108de5
	str      r6, [sp, #0x10]          ; 0226938C 10608de5
	str      r4, [sp, #0x14]          ; 02269390 14408de5
	mov      r0, #2                   ; 02269394 0200a0e3
	str      r4, [sp, #0x18]          ; 02269398 18408de5
	; func pointer
	ldr      r3, [pc, #0x138]         ; 0226939C 38319fe5
	mov      r2, r8                   ; 022693A0 0820a0e1
	str      r4, [sp, #0x1c]          ; 022693A4 1c408de5
	mov      r1, r0                   ; 022693A8 0010a0e1
	bl       Sub_020641A8             ; 022693AC 7debf7eb
	mov      r0, #6                   ; 022693B0 0600a0e3
	ldr      r1, [r6]                 ; 022693B4 001096e5
	str      r0, [r6, #0x20]          ; 022693B8 200086e5
	bic      r0, r1, #0x60            ; 022693BC 6000c1e3
	orr      r0, r0, #0x20            ; 022693C0 200080e3
	b        .loc_022694A8            ; 022693C4 370000ea
.loc_022693C8:
	ldr      r0, [r5, #0x68]          ; 022693C8 680095e5
	tst      r0, #1                   ; 022693CC 010010e3
	addeq    sp, sp, #0x24            ; 022693D0 24d08d02
	moveq    r0, r4                   ; 022693D4 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 022693D8 f881bd08
	; string "game_region"
	ldr      r1, [pc, #0xfc]          ; 022693DC fc109fe5
	; ptr 0x022758BC
	ldr      r2, [pc, #0xfc]          ; 022693E0 fc209fe5
	mov      r0, r4                   ; 022693E4 0400a0e1
	str      r4, [r5, #0x6c]          ; 022693E8 6c4085e5
	bl       Sub_0206582C             ; 022693EC 0ef1f7eb
	; string "game_debug"
	ldr      r1, [pc, #0xf0]          ; 022693F0 f0109fe5
	mov      r0, r4                   ; 022693F4 0400a0e1
	add      r2, r5, #0x7c            ; 022693F8 7c2085e2
	bl       Sub_02065704             ; 022693FC c0f0f7eb
	; string "game_mode"
	ldr      r1, [pc, #0xe4]          ; 02269400 e4109fe5
	mov      r0, r4                   ; 02269404 0400a0e1
	add      r2, r5, #0x74            ; 02269408 742085e2
	bl       Sub_02065704             ; 0226940C bcf0f7eb
	; string "game_grade"
	ldr      r1, [pc, #0xd8]          ; 02269410 d8109fe5
	mov      r0, r4                   ; 02269414 0400a0e1
	add      r2, r5, #0x78            ; 02269418 782085e2
	bl       Sub_02065704             ; 0226941C b8f0f7eb
	; func pointer
	ldr      r1, [pc, #0xb4]          ; 02269420 b4109fe5
	; func pointer
	ldr      r0, [pc, #0xac]          ; 02269424 ac009fe5
	stm      sp, {r1, r5}             ; 02269428 22008de8
	str      r4, [sp, #8]             ; 0226942C 08408de5
	str      r4, [sp, #0xc]           ; 02269430 0c408de5
	str      r0, [sp, #0x10]          ; 02269434 10008de5
	str      r6, [sp, #0x14]          ; 02269438 14608de5
	str      r4, [sp, #0x18]          ; 0226943C 18408de5
	str      r4, [sp, #0x1c]          ; 02269440 1c408de5
	mov      r0, #2                   ; 02269444 0200a0e3
	str      r4, [sp, #0x20]          ; 02269448 20408de5
	mov      r1, r4                   ; 0226944C 0410a0e1
	mov      r2, r4                   ; 02269450 0420a0e1
	mov      r3, r0                   ; 02269454 0030a0e1
	bl       Sub_02064278             ; 02269458 86ebf7eb
	mov      r0, #6                   ; 0226945C 0600a0e3
	ldr      r1, [r6]                 ; 02269460 001096e5
	str      r0, [r6, #0x20]          ; 02269464 200086e5
	bic      r0, r1, #0x60            ; 02269468 6000c1e3
	orr      r0, r0, #0x40            ; 0226946C 400080e3
	b        .loc_022694A8            ; 02269470 0c0000ea
.loc_02269474:
	ldr      r0, [r5, #0x6c]          ; 02269474 6c0095e5
	cmp      r0, #0                   ; 02269478 000050e3
	addne    sp, sp, #0x24            ; 0226947C 24d08d12
	movne    r0, r4                   ; 02269480 0400a011
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02269484 f881bd18
	bl       Sub_02064480             ; 02269488 fcebf7eb
	ldr      r1, [r6]                 ; 0226948C 001096e5
	mov      r0, #5                   ; 02269490 0500a0e3
	bic      r1, r1, #0x60            ; 02269494 6010c1e3
	str      r1, [r6]                 ; 02269498 001086e5
	b        .loc_02269298            ; 0226949C 7dffffea
.loc_022694A0:
	ldr      r0, [r6]                 ; 022694A0 000096e5
	orr      r0, r0, #0x100           ; 022694A4 010c80e3
.loc_022694A8:
	str      r0, [r6]                 ; 022694A8 000086e5
.loc_022694AC:
	mov      r0, #1                   ; 022694AC 0100a0e3
	add      sp, sp, #0x24            ; 022694B0 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 022694B4 f881bde8
	.word    0x022782C8          ; 022694B8
	; ptr to string "game_region"
	.word    0x02275858          ; 022694BC
	.word    0x02275864          ; 022694C0
	; ptr to string "game_debug"
	.word    0x02275868          ; 022694C4
	; ptr to string "game_mode"
	.word    0x02275874          ; 022694C8
	; ptr to string "game_grade"
	.word    0x02275880          ; 022694CC
	.word    0x022782CC          ; 022694D0
	; ptr to string "game_region='jp' and game_debug=%d"
	.word    0x0227588C          ; 022694D4
	; func pointer -> NetSetGamespyGameKeys
	.word    0x022689F8          ; 022694D8
	; func pointer -> Sub_0226894C
	.word    0x0226894C          ; 022694DC
	; ptr to string "game_region"
	.word    0x022758B0          ; 022694E0
	.word    0x022758BC          ; 022694E4
	; ptr to string "game_debug"
	.word    0x022758C0          ; 022694E8
	; ptr to string "game_mode"
	.word    0x022758CC          ; 022694EC
	; ptr to string "game_grade"
	.word    0x022758D8          ; 022694F0


Sub_022694F4::
; Leaf function (calls nothing)
; arm at 0x022694F4, 0x6C bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022694F4 10402de9
	bl       Thunk_02058798           ; 022694F8 a6bcf7eb
	mov      r4, #0                   ; 022694FC 0040a0e3
	mov      r3, r0                   ; 02269500 0030a0e1
	; ptr 0x022758E4
	ldr      r2, [pc, #0x50]          ; 02269504 50209fe5
	mov      r0, r4                   ; 02269508 0400a0e1
	mov      r1, #0xf                 ; 0226950C 0f10a0e3
	bl       Thunk_0207B40C           ; 02269510 bd47f8eb
	bl       Thunk_02058798           ; 02269514 9fbcf7eb
	cmp      r0, #3                   ; 02269518 030050e3
	addls    pc, pc, r0, lsl #2       ; 0226951C 00f18f90
	b        .loc_02269554            ; 02269520 0b0000ea
.loc_02269524:
	b        .loc_02269534            ; 02269524 020000ea
.loc_02269528:
	b        .loc_0226953C            ; 02269528 030000ea
.loc_0226952C:
	b        .loc_02269544            ; 0226952C 040000ea
.loc_02269530:
	b        .loc_0226954C            ; 02269530 050000ea
.loc_02269534:
	mov      r0, r4                   ; 02269534 0400a0e1
	pop      {r4, pc}                 ; 02269538 1080bde8
.loc_0226953C:
	mov      r0, #1                   ; 0226953C 0100a0e3
	pop      {r4, pc}                 ; 02269540 1080bde8
.loc_02269544:
	mov      r0, #2                   ; 02269544 0200a0e3
	pop      {r4, pc}                 ; 02269548 1080bde8
.loc_0226954C:
	mov      r0, #3                   ; 0226954C 0300a0e3
	pop      {r4, pc}                 ; 02269550 1080bde8
.loc_02269554:
	mvn      r0, #0                   ; 02269554 0000e0e3
	pop      {r4, pc}                 ; 02269558 1080bde8
	.word    0x022758E4          ; 0226955C


Sub_02269560::
; Leaf function (calls nothing)
; arm at 0x02269560, 0x2C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02269560 08402de9
	ldr      r0, [pc, #0x1c]          ; 02269564 1c009fe5
	ldr      r2, [r0]                 ; 02269568 002090e5
	cmp      r2, #0                   ; 0226956C 000052e3
	popeq    {r3, pc}                 ; 02269570 0880bd08
	mov      r0, r1                   ; 02269574 0100a0e1
	add      r1, r2, #0x5e0           ; 02269578 5e1e82e2
	mov      r2, #0x58                ; 0226957C 5820a0e3
	bl       MiCpuCopy8               ; 02269580 de7af6eb
	pop      {r3, pc}                 ; 02269584 0880bde8
	.word    0x022782C8          ; 02269588


Sub_0226958C::
; Leaf function (calls nothing)
; arm at 0x0226958C, 0x38 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0226958C 08402de9
	ldr      r0, [pc, #0x28]          ; 02269590 28009fe5
	ldr      r0, [r0]                 ; 02269594 000090e5
	cmp      r0, #0                   ; 02269598 000050e3
	moveq    r0, #0                   ; 0226959C 0000a003
	popeq    {r3, pc}                 ; 022695A0 0880bd08
	add      r0, r0, #0x238           ; 022695A4 8e0f80e2
	mov      r1, r2                   ; 022695A8 0210a0e1
	add      r0, r0, #0x400           ; 022695AC 010b80e2
	mov      r2, #0x58                ; 022695B0 5820a0e3
	bl       MiCpuCopy8               ; 022695B4 d17af6eb
	mov      r0, #1                   ; 022695B8 0100a0e3
	pop      {r3, pc}                 ; 022695BC 0880bde8
	.word    0x022782C8          ; 022695C0


Sub_022695C4::
; Leaf function (calls nothing)
; arm at 0x022695C4, 0x30 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022695C4 08402de9
	ldr      r0, [pc, #0x20]          ; 022695C8 20009fe5
	ldr      r0, [r0]                 ; 022695CC 000090e5
	cmp      r0, #0                   ; 022695D0 000050e3
	moveq    r0, #0                   ; 022695D4 0000a003
	popeq    {r3, pc}                 ; 022695D8 0880bd08
	add      r0, r0, #0x5e0           ; 022695DC 5e0e80e2
	mov      r2, #0x58                ; 022695E0 5820a0e3
	bl       MiCpuCopy8               ; 022695E4 c57af6eb
	mov      r0, #1                   ; 022695E8 0100a0e3
	pop      {r3, pc}                 ; 022695EC 0880bde8
	.word    0x022782C8          ; 022695F0


Sub_022695F4::
; Leaf function (calls nothing)
; arm at 0x022695F4, 0x74 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022695F4 08402de9
	ldr      r2, [pc, #0x64]          ; 022695F8 64209fe5
	cmp      r0, #0                   ; 022695FC 000050e3
	ldr      r0, [r2]                 ; 02269600 000092e5
	cmpne    r0, #0                   ; 02269604 00005013
	moveq    r0, #0                   ; 02269608 0000a003
	popeq    {r3, pc}                 ; 0226960C 0880bd08
	cmp      r1, #2                   ; 02269610 020051e3
	beq      .loc_02269624            ; 02269614 0200000a
	cmp      r1, #3                   ; 02269618 030051e3
	beq      .loc_02269648            ; 0226961C 0900000a
	b        .loc_0226965C            ; 02269620 0d0000ea
.loc_02269624:
	ldr      r0, [r0, #0x68]          ; 02269624 680090e5
	tst      r0, #2                   ; 02269628 020010e3
	moveq    r0, #1                   ; 0226962C 0100a003
	popeq    {r3, pc}                 ; 02269630 0880bd08
	bl       Thunk_02070B64           ; 02269634 4a1df8eb
	cmp      r0, #1                   ; 02269638 010050e3
	movne    r0, #1                   ; 0226963C 0100a013
	moveq    r0, #0                   ; 02269640 0000a003
	pop      {r3, pc}                 ; 02269644 0880bde8
.loc_02269648:
	ldr      r0, [r0, #0x68]          ; 02269648 680090e5
	tst      r0, #1                   ; 0226964C 010010e3
	movne    r0, #1                   ; 02269650 0100a013
	moveq    r0, #0                   ; 02269654 0000a003
	pop      {r3, pc}                 ; 02269658 0880bde8
.loc_0226965C:
	mov      r0, #0                   ; 0226965C 0000a0e3
	pop      {r3, pc}                 ; 02269660 0880bde8
	.word    0x022782C8          ; 02269664


Sub_02269668::
; General logic (not yet identified)
; arm at 0x02269668, 0xF8 bytes
; calls: Sub_022671EC, Sub_02269D30
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02269668 f8432de9
	sub      sp, sp, #8               ; 0226966C 08d04de2
	ldr      r5, [pc, #0xe4]          ; 02269670 e4509fe5
	mov      r4, r0                   ; 02269674 0040a0e1
	ldr      r5, [r5]                 ; 02269678 005095e5
	mov      r8, r1                   ; 0226967C 0180a0e1
	cmp      r5, #0                   ; 02269680 000055e3
	mov      r7, r2                   ; 02269684 0270a0e1
	mov      r6, r3                   ; 02269688 0360a0e1
	addeq    sp, sp, #8               ; 0226968C 08d08d02
	mvneq    r0, #0                   ; 02269690 0000e003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02269694 f883bd08
	ldrsb    r0, [r5, #0x81]          ; 02269698 d108d5e1
	mvn      sb, #0                   ; 0226969C 0090e0e3
	cmp      r0, sb                   ; 022696A0 090050e1
	addeq    sp, sp, #8               ; 022696A4 08d08d02
	moveq    r0, sb                   ; 022696A8 0900a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022696AC f883bd08
	and      r0, r0, #0xff            ; 022696B0 ff0000e2
	bl       Sub_0206474C             ; 022696B4 24ecf7eb
	cmp      r0, #0                   ; 022696B8 000050e3
	addeq    sp, sp, #8               ; 022696BC 08d08d02
	moveq    r0, sb                   ; 022696C0 0900a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022696C4 f883bd08
	ldrb     r0, [r5, #0x81]          ; 022696C8 8100d5e5
	bl       Thunk_0206FC10           ; 022696CC 4f19f8eb
	cmp      r0, #0                   ; 022696D0 000050e3
	addeq    sp, sp, #8               ; 022696D4 08d08d02
	moveq    r0, sb                   ; 022696D8 0900a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022696DC f883bd08
	ldr      r0, [r5, #0x68]          ; 022696E0 680095e5
	tst      r0, #0x100               ; 022696E4 010c10e3
	addne    sp, sp, #8               ; 022696E8 08d08d12
	movne    r0, sb                   ; 022696EC 0900a011
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022696F0 f883bd18
	orr      r1, r0, #0x100           ; 022696F4 011c80e3
	mov      r0, r4                   ; 022696F8 0400a0e1
	str      r1, [r5, #0x68]          ; 022696FC 681085e5
	bl       Sub_022671EC             ; 02269700 b9f6ffeb
	mov      r4, r0                   ; 02269704 0040a0e1
	str      r7, [sp]                 ; 02269708 00708de5
	mov      r1, r4                   ; 0226970C 0410a0e1
	mov      r3, r8                   ; 02269710 0830a0e1
	add      r0, r5, #0xa0            ; 02269714 a00085e2
	add      r2, r5, #0x5e0           ; 02269718 5e2e85e2
	str      r6, [sp, #4]             ; 0226971C 04608de5
	bl       Sub_02269D30             ; 02269720 820100eb
	cmp      r0, #0                   ; 02269724 000050e3
	ldrne    r0, [r5, #0x68]          ; 02269728 68009515
	add      r1, r5, #0xa0            ; 0226972C a01085e2
	orrne    r0, r0, #0x200           ; 02269730 020c8013
	strne    r0, [r5, #0x68]          ; 02269734 68008515
	ldr      r0, [r5, #0x68]          ; 02269738 680095e5
	mov      r2, #0x74                ; 0226973C 7420a0e3
	orr      r0, r0, #0x400           ; 02269740 010b80e3
	str      r0, [r5, #0x68]          ; 02269744 680085e5
	ldrb     r0, [r5, #0x81]          ; 02269748 8100d5e5
	bl       Sub_0206FCB4             ; 0226974C 5819f8eb
	mov      r0, r4                   ; 02269750 0400a0e1
	add      sp, sp, #8               ; 02269754 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02269758 f883bde8
	.word    0x022782C8          ; 0226975C


Sub_02269760::
; Leaf function (calls nothing)
; arm at 0x02269760, 0x2C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02269760 20009fe5
	ldr      r0, [r0]                 ; 02269764 000090e5
	cmp      r0, #0                   ; 02269768 000050e3
	moveq    r0, #1                   ; 0226976C 0100a003
	bxeq     lr                       ; 02269770 1eff2f01
	ldr      r0, [r0, #0x68]          ; 02269774 680090e5
	tst      r0, #0x100               ; 02269778 010c10e3
	movne    r0, #1                   ; 0226977C 0100a013
	moveq    r0, #0                   ; 02269780 0000a003
	bx       lr                       ; 02269784 1eff2fe1
	.word    0x022782C8          ; 02269788


Sub_0226978C::
; General logic (not yet identified)
; arm at 0x0226978C, 0x88 bytes
; calls: Sub_02269C48
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226978C 38402de9
	ldr      r0, [pc, #0x78]          ; 02269790 78009fe5
	mov      r5, r1                   ; 02269794 0150a0e1
	ldr      r4, [r0]                 ; 02269798 004090e5
	cmp      r4, #0                   ; 0226979C 000054e3
	moveq    r0, #0                   ; 022697A0 0000a003
	popeq    {r3, r4, r5, pc}         ; 022697A4 3880bd08
	ldrb     r0, [r4, #0x81]          ; 022697A8 8100d4e5
	bl       Sub_0206474C             ; 022697AC e6ebf7eb
	cmp      r0, #0                   ; 022697B0 000050e3
	mvneq    r0, #0                   ; 022697B4 0000e003
	popeq    {r3, r4, r5, pc}         ; 022697B8 3880bd08
	ldrb     r0, [r4, #0x81]          ; 022697BC 8100d4e5
	bl       Thunk_0206FC10           ; 022697C0 1219f8eb
	cmp      r0, #0                   ; 022697C4 000050e3
	mvneq    r0, #0                   ; 022697C8 0000e003
	popeq    {r3, r4, r5, pc}         ; 022697CC 3880bd08
	ldr      r0, [r4, #0x68]          ; 022697D0 680094e5
	tst      r0, #0x100               ; 022697D4 010c10e3
	mvnne    r0, #0                   ; 022697D8 0000e013
	popne    {r3, r4, r5, pc}         ; 022697DC 3880bd18
	mov      r1, r5                   ; 022697E0 0510a0e1
	add      r0, r4, #0xa0            ; 022697E4 a00084e2
	bl       Sub_02269C48             ; 022697E8 160100eb
	ldr      r0, [r4, #0x68]          ; 022697EC 680094e5
	add      r1, r4, #0xa0            ; 022697F0 a01084e2
	orr      r0, r0, #0x700           ; 022697F4 070c80e3
	str      r0, [r4, #0x68]          ; 022697F8 680084e5
	ldrb     r0, [r4, #0x81]          ; 022697FC 8100d4e5
	mov      r2, #0x74                ; 02269800 7420a0e3
	bl       Sub_0206FCB4             ; 02269804 2a19f8eb
	mov      r0, #1                   ; 02269808 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0226980C 3880bde8
	.word    0x022782C8          ; 02269810


Sub_02269814::
; General logic (not yet identified)
; arm at 0x02269814, 0x88 bytes
; calls: Sub_02269CA0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02269814 38402de9
	ldr      r0, [pc, #0x78]          ; 02269818 78009fe5
	mov      r5, r1                   ; 0226981C 0150a0e1
	ldr      r4, [r0]                 ; 02269820 004090e5
	cmp      r4, #0                   ; 02269824 000054e3
	moveq    r0, #0                   ; 02269828 0000a003
	popeq    {r3, r4, r5, pc}         ; 0226982C 3880bd08
	ldrb     r0, [r4, #0x81]          ; 02269830 8100d4e5
	bl       Sub_0206474C             ; 02269834 c4ebf7eb
	cmp      r0, #0                   ; 02269838 000050e3
	mvneq    r0, #0                   ; 0226983C 0000e003
	popeq    {r3, r4, r5, pc}         ; 02269840 3880bd08
	ldrb     r0, [r4, #0x81]          ; 02269844 8100d4e5
	bl       Thunk_0206FC10           ; 02269848 f018f8eb
	cmp      r0, #0                   ; 0226984C 000050e3
	mvneq    r0, #0                   ; 02269850 0000e003
	popeq    {r3, r4, r5, pc}         ; 02269854 3880bd08
	ldr      r0, [r4, #0x68]          ; 02269858 680094e5
	tst      r0, #0x100               ; 0226985C 010c10e3
	mvnne    r0, #0                   ; 02269860 0000e013
	popne    {r3, r4, r5, pc}         ; 02269864 3880bd18
	mov      r1, r5                   ; 02269868 0510a0e1
	add      r0, r4, #0xa0            ; 0226986C a00084e2
	bl       Sub_02269CA0             ; 02269870 0a0100eb
	ldr      r0, [r4, #0x68]          ; 02269874 680094e5
	add      r1, r4, #0xa0            ; 02269878 a01084e2
	orr      r0, r0, #0x700           ; 0226987C 070c80e3
	str      r0, [r4, #0x68]          ; 02269880 680084e5
	ldrb     r0, [r4, #0x81]          ; 02269884 8100d4e5
	mov      r2, #0x74                ; 02269888 7420a0e3
	bl       Sub_0206FCB4             ; 0226988C 0819f8eb
	mov      r0, #1                   ; 02269890 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02269894 3880bde8
	.word    0x022782C8          ; 02269898


Sub_0226989C::
; General logic (not yet identified)
; arm at 0x0226989C, 0xA0 bytes
; calls: Sub_02269E10
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0226989C 10402de9
	movs     r4, r1                   ; 022698A0 0140b0e1
	ldrsbne  r1, [r4, #0x81]          ; 022698A4 d118d411
	cmnne    r1, #1                   ; 022698A8 01007113
	popeq    {r4, pc}                 ; 022698AC 1080bd08
	ldr      r0, [r4, #0x68]          ; 022698B0 680094e5
	tst      r0, #8                   ; 022698B4 080010e3
	popeq    {r4, pc}                 ; 022698B8 1080bd08
	tst      r0, #0x100               ; 022698BC 010c10e3
	popeq    {r4, pc}                 ; 022698C0 1080bd08
	tst      r0, #0x400               ; 022698C4 010b10e3
	popne    {r4, pc}                 ; 022698C8 1080bd18
	tst      r0, #0x200               ; 022698CC 020c10e3
	bicne    r0, r0, #0x300           ; 022698D0 030cc013
	strne    r0, [r4, #0x68]          ; 022698D4 68008415
	popne    {r4, pc}                 ; 022698D8 1080bd18
	and      r0, r1, #0xff            ; 022698DC ff0001e2
	bl       Sub_0206474C             ; 022698E0 99ebf7eb
	cmp      r0, #0                   ; 022698E4 000050e3
	popeq    {r4, pc}                 ; 022698E8 1080bd08
	ldrb     r0, [r4, #0x81]          ; 022698EC 8100d4e5
	bl       Thunk_0206FC10           ; 022698F0 c618f8eb
	cmp      r0, #0                   ; 022698F4 000050e3
	popeq    {r4, pc}                 ; 022698F8 1080bd08
	add      r0, r4, #0xa0            ; 022698FC a00084e2
	bl       Sub_02269E10             ; 02269900 420100eb
	cmp      r0, #0                   ; 02269904 000050e3
	ldrne    r0, [r4, #0x68]          ; 02269908 68009415
	mov      r2, #0x74                ; 0226990C 7420a0e3
	orrne    r0, r0, #0x200           ; 02269910 020c8013
	strne    r0, [r4, #0x68]          ; 02269914 68008415
	ldr      r1, [r4, #0x68]          ; 02269918 681094e5
	ldrb     r0, [r4, #0x81]          ; 0226991C 8100d4e5
	orr      r3, r1, #0x400           ; 02269920 013b81e3
	add      r1, r4, #0xa0            ; 02269924 a01084e2
	str      r3, [r4, #0x68]          ; 02269928 683084e5
	bl       Sub_0206FCB4             ; 0226992C e018f8eb
	mov      r0, #0                   ; 02269930 0000a0e3
	str      r0, [r4, #0x5d8]         ; 02269934 d80584e5
	pop      {r4, pc}                 ; 02269938 1080bde8


Sub_0226993C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0226993C, 0x15C bytes
; calls: Sub_02269EA8, Sub_02269F4C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0226993C f84f2de9
	sub      sp, sp, #0x10            ; 02269940 10d04de2
	movs     sb, r1                   ; 02269944 0190b0e1
	mov      sl, r0                   ; 02269948 00a0a0e1
	addeq    sp, sp, #0x10            ; 0226994C 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02269950 f88fbd08
	add      r0, sb, #0x400           ; 02269954 010b89e2
	str      r0, [sp, #8]             ; 02269958 08008de5
	ldrsb    r0, [r0, #0xc0]          ; 0226995C d00cd0e1
	mov      r5, #0                   ; 02269960 0050a0e3
	cmp      r0, #0                   ; 02269964 000050e3
	ble      .loc_02269A88            ; 02269968 460000da
	add      r0, sb, #0x238           ; 0226996C 8e0f89e2
	str      r0, [sp, #0xc]           ; 02269970 0c008de5
	add      r0, sb, #0x120           ; 02269974 120e89e2
	add      r4, sb, #0x1dc           ; 02269978 774f89e2
	str      r0, [sp, #4]             ; 0226997C 04008de5
	mvn      fp, #0                   ; 02269980 00b0e0e3
.loc_02269984:
	ldr      r0, [sp, #4]             ; 02269984 04009de5
	mov      r1, #0x74                ; 02269988 7410a0e3
	mla      r8, r5, r1, r0           ; 0226998C 950128e0
	ldrsb    r0, [r8, #0x1c]          ; 02269990 dc01d8e1
	cmp      r0, #6                   ; 02269994 060050e3
	ldreq    r0, [r4, #0x400]         ; 02269998 00049405
	subeq    r0, r0, #1               ; 0226999C 01004002
	streq    r0, [r4, #0x400]         ; 022699A0 00048405
	beq      .loc_02269A74            ; 022699A4 3200000a
	cmp      r0, #3                   ; 022699A8 030050e3
	ldreq    r0, [r8]                 ; 022699AC 00009805
	streq    r0, [sl, #0x28]          ; 022699B0 28008a05
	beq      .loc_02269A74            ; 022699B4 2e00000a
	cmp      r0, #4                   ; 022699B8 040050e3
	ldreq    r0, [r8]                 ; 022699BC 00009805
	streq    r0, [sl, #0x2c]          ; 022699C0 2c008a05
	beq      .loc_02269A74            ; 022699C4 2a00000a
	ldr      r0, [r8, #0x20]          ; 022699C8 200098e5
	ldr      r6, [sl, #0xc]           ; 022699CC 0c609ae5
	cmp      r0, fp                   ; 022699D0 0b0050e1
	ldreq    r0, [sp, #0xc]           ; 022699D4 0c009d05
	ldr      r7, [sl, #0x10]          ; 022699D8 10709ae5
	addeq    r6, r0, #0x400           ; 022699DC 016b8002
	ldr      r0, [sb, #0x68]          ; 022699E0 680099e5
	moveq    r7, #0x58                ; 022699E4 5870a003
	tst      r0, #0x800               ; 022699E8 020b10e3
	mov      r0, r8                   ; 022699EC 0800a0e1
	bne      .loc_02269A10            ; 022699F0 0600001a
	mov      r1, r6                   ; 022699F4 0610a0e1
	mov      r2, r7                   ; 022699F8 0720a0e1
	bl       Sub_02269EA8             ; 022699FC 290100eb
	cmp      r0, #0                   ; 02269A00 000050e3
	ldreq    r0, [sb, #0x68]          ; 02269A04 68009905
	orreq    r0, r0, #0x800           ; 02269A08 020b8003
	b        .loc_02269A20            ; 02269A0C 030000ea
.loc_02269A10:
	bl       Sub_02269F4C             ; 02269A10 4d0100eb
	cmp      r0, #1                   ; 02269A14 010050e3
	ldreq    r0, [sb, #0x68]          ; 02269A18 68009905
	biceq    r0, r0, #0x800           ; 02269A1C 020bc003
.loc_02269A20:
	streq    r0, [sb, #0x68]          ; 02269A20 68008905
	ldr      r0, [sb, #0x68]          ; 02269A24 680099e5
	tst      r0, #0x800               ; 02269A28 020b10e3
	bne      .loc_02269A74            ; 02269A2C 1000001a
	ldr      r0, [r8, #0x20]          ; 02269A30 200098e5
	cmp      r0, fp                   ; 02269A34 0b0050e1
	ldreq    r0, [sb, #0x68]          ; 02269A38 68009905
	orreq    r0, r0, #0x10            ; 02269A3C 10008003
	streq    r0, [sb, #0x68]          ; 02269A40 68008905
	ldr      r1, [r8, #0x20]          ; 02269A44 201098e5
	cmp      r1, #0                   ; 02269A48 000051e3
	blt      .loc_02269A74            ; 02269A4C 080000ba
	ldr      ip, [sl, #0x14]          ; 02269A50 14c09ae5
	cmp      ip, #0                   ; 02269A54 00005ce3
	beq      .loc_02269A74            ; 02269A58 0500000a
	mov      r2, r6                   ; 02269A5C 0620a0e1
	mov      r3, r7                   ; 02269A60 0730a0e1
	ldr      r0, [sl, #0x18]          ; 02269A64 18009ae5
	str      r0, [sp]                 ; 02269A68 00008de5
	ldr      r0, [r8]                 ; 02269A6C 000098e5
	blx      ip                       ; 02269A70 3cff2fe1
.loc_02269A74:
	ldr      r0, [sp, #8]             ; 02269A74 08009de5
	add      r5, r5, #1               ; 02269A78 015085e2
	ldrsb    r0, [r0, #0xc0]          ; 02269A7C d00cd0e1
	cmp      r5, r0                   ; 02269A80 000055e1
	blt      .loc_02269984            ; 02269A84 beffffba
.loc_02269A88:
	mov      r0, #0                   ; 02269A88 0000a0e3
	strb     r0, [sb, #0x4c0]         ; 02269A8C c004c9e5
	add      sp, sp, #0x10            ; 02269A90 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02269A94 f88fbde8


Sub_02269A98::
; General logic (not yet identified)
; arm at 0x02269A98, 0x78 bytes
; calls: Sub_02269CF8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02269A98 10402de9
	movs     r4, r0                   ; 02269A9C 0040b0e1
	moveq    r0, #0                   ; 02269AA0 0000a003
	popeq    {r4, pc}                 ; 02269AA4 1080bd08
	ldr      r0, [r4, #0x68]          ; 02269AA8 680094e5
	tst      r0, #8                   ; 02269AAC 080010e3
	moveq    r0, #0                   ; 02269AB0 0000a003
	popeq    {r4, pc}                 ; 02269AB4 1080bd08
	tst      r0, #0x100               ; 02269AB8 010c10e3
	movne    r0, #0                   ; 02269ABC 0000a013
	popne    {r4, pc}                 ; 02269AC0 1080bd18
	ldrb     r0, [r4, #0x81]          ; 02269AC4 8100d4e5
	bl       Thunk_0206FC10           ; 02269AC8 5018f8eb
	cmp      r0, #0                   ; 02269ACC 000050e3
	moveq    r0, #0                   ; 02269AD0 0000a003
	popeq    {r4, pc}                 ; 02269AD4 1080bd08
	add      r0, r4, #0x560           ; 02269AD8 560e84e2
	bl       Sub_02269CF8             ; 02269ADC 850000eb
	ldr      r1, [r4, #0x68]          ; 02269AE0 681094e5
	ldrb     r0, [r4, #0x81]          ; 02269AE4 8100d4e5
	orr      r3, r1, #0x700           ; 02269AE8 073c81e3
	add      r1, r4, #0x560           ; 02269AEC 561e84e2
	mov      r2, #0x74                ; 02269AF0 7420a0e3
	str      r3, [r4, #0x68]          ; 02269AF4 683084e5
	bl       Sub_0206FCB4             ; 02269AF8 6d18f8eb
	ldr      r1, [r4, #0x5dc]         ; 02269AFC dc1594e5
	mov      r0, #1                   ; 02269B00 0100a0e3
	add      r1, r1, #1               ; 02269B04 011081e2
	str      r1, [r4, #0x5dc]         ; 02269B08 dc1584e5
	pop      {r4, pc}                 ; 02269B0C 1080bde8


Sub_02269B10::
; General logic (not yet identified)
; arm at 0x02269B10, 0x28 bytes
; calls: Sub_02267070, Sub_02269B58, Sub_02269B74
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02269B10 08402de9
	mov      r0, #0x28                ; 02269B14 2800a0e3
	mov      r1, #4                   ; 02269B18 0410a0e3
	bl       Sub_02267070             ; 02269B1C 53f5ffeb
	ldr      r1, [pc, #0xc]           ; 02269B20 0c109fe5
	str      r0, [r1]                 ; 02269B24 000081e5
	bl       Sub_02269B58             ; 02269B28 0a0000eb
	bl       Sub_02269B74             ; 02269B2C 100000eb
	pop      {r3, pc}                 ; 02269B30 0880bde8
	.word    0x0227834C          ; 02269B34


Sub_02269B38::
; General logic (not yet identified)
; arm at 0x02269B38, 0x20 bytes
; calls: Sub_022670C8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02269B38 10402de9
	ldr      r4, [pc, #0x10]          ; 02269B3C 10409fe5
	ldr      r0, [r4]                 ; 02269B40 000094e5
	bl       Sub_022670C8             ; 02269B44 5ff5ffeb
	mov      r0, #0                   ; 02269B48 0000a0e3
	str      r0, [r4]                 ; 02269B4C 000084e5
	pop      {r4, pc}                 ; 02269B50 1080bde8
	.word    0x0227834C          ; 02269B54


Sub_02269B58::
; Leaf function (calls nothing)
; arm at 0x02269B58, 0x1C bytes
; called from 6 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02269B58 10009fe5
	mov      r1, #0                   ; 02269B5C 0010a0e3
	ldr      r0, [r0]                 ; 02269B60 000090e5
	str      r1, [r0]                 ; 02269B64 001080e5
	str      r1, [r0, #4]             ; 02269B68 041080e5
	bx       lr                       ; 02269B6C 1eff2fe1
	.word    0x0227834C          ; 02269B70


Sub_02269B74::
; Leaf function (calls nothing)
; arm at 0x02269B74, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 02269B74 1c009fe5
	mov      r1, #0                   ; 02269B78 0010a0e3
	ldr      r0, [r0]                 ; 02269B7C 000090e5
	str      r1, [r0, #8]             ; 02269B80 081080e5
	str      r1, [r0, #0xc]           ; 02269B84 0c1080e5
	str      r1, [r0, #0x10]          ; 02269B88 101080e5
	str      r1, [r0, #0x14]          ; 02269B8C 141080e5
	strh     r1, [r0, #0x18]          ; 02269B90 b811c0e1
	bx       lr                       ; 02269B94 1eff2fe1
	.word    0x0227834C          ; 02269B98


Sub_02269B9C::
; General logic (not yet identified)
; arm at 0x02269B9C, 0x54 bytes
; calls: Sub_02269B58
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02269B9C 70402de9
	mov      r6, r0                   ; 02269BA0 0060a0e1
	mov      r5, r1                   ; 02269BA4 0150a0e1
	bl       Sub_02269B58             ; 02269BA8 eaffffeb
	ldr      r0, [pc, #0x38]          ; 02269BAC 38009fe5
	mov      r4, #0                   ; 02269BB0 0040a0e3
	ldr      r3, [r0]                 ; 02269BB4 003090e5
	mov      r0, r6                   ; 02269BB8 0600a0e1
	str      r4, [r3]                 ; 02269BBC 004083e5
	mov      r1, r4                   ; 02269BC0 0410a0e1
	mov      r2, #0x74                ; 02269BC4 7420a0e3
	str      r4, [r3, #4]             ; 02269BC8 044083e5
	bl       MiCpuFill8               ; 02269BCC ed78f6eb
	mov      r0, #1                   ; 02269BD0 0100a0e3
	str      r4, [r6]                 ; 02269BD4 004086e5
	strb     r4, [r6, #0x1c]          ; 02269BD8 1c40c6e5
	str      r5, [r6, #0x20]          ; 02269BDC 205086e5
	strh     r4, [r6, #0x30]          ; 02269BE0 b043c6e1
	strh     r0, [r6, #0x32]          ; 02269BE4 b203c6e1
	pop      {r4, r5, r6, pc}         ; 02269BE8 7080bde8
	.word    0x0227834C          ; 02269BEC


Sub_02269BF0::
; General logic (not yet identified)
; arm at 0x02269BF0, 0x58 bytes
; calls: Sub_02269B58
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02269BF0 70402de9
	mov      r6, r0                   ; 02269BF4 0060a0e1
	mov      r5, r1                   ; 02269BF8 0150a0e1
	bl       Sub_02269B58             ; 02269BFC d5ffffeb
	ldr      r0, [pc, #0x3c]          ; 02269C00 3c009fe5
	mov      r4, #0                   ; 02269C04 0040a0e3
	ldr      r3, [r0]                 ; 02269C08 003090e5
	mov      r0, r6                   ; 02269C0C 0600a0e1
	str      r4, [r3]                 ; 02269C10 004083e5
	mov      r1, r4                   ; 02269C14 0410a0e1
	mov      r2, #0x74                ; 02269C18 7420a0e3
	str      r4, [r3, #4]             ; 02269C1C 044083e5
	bl       MiCpuFill8               ; 02269C20 d878f6eb
	mov      r1, #5                   ; 02269C24 0510a0e3
	mov      r0, #1                   ; 02269C28 0100a0e3
	str      r4, [r6]                 ; 02269C2C 004086e5
	strb     r1, [r6, #0x1c]          ; 02269C30 1c10c6e5
	str      r5, [r6, #0x20]          ; 02269C34 205086e5
	strh     r4, [r6, #0x30]          ; 02269C38 b043c6e1
	strh     r0, [r6, #0x32]          ; 02269C3C b203c6e1
	pop      {r4, r5, r6, pc}         ; 02269C40 7080bde8
	.word    0x0227834C          ; 02269C44


Sub_02269C48::
; General logic (not yet identified)
; arm at 0x02269C48, 0x58 bytes
; calls: Sub_02269B58
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02269C48 70402de9
	mov      r6, r0                   ; 02269C4C 0060a0e1
	mov      r5, r1                   ; 02269C50 0150a0e1
	bl       Sub_02269B58             ; 02269C54 bfffffeb
	ldr      r0, [pc, #0x3c]          ; 02269C58 3c009fe5
	mov      r4, #0                   ; 02269C5C 0040a0e3
	ldr      r3, [r0]                 ; 02269C60 003090e5
	mov      r0, r6                   ; 02269C64 0600a0e1
	str      r4, [r3]                 ; 02269C68 004083e5
	mov      r1, r4                   ; 02269C6C 0410a0e1
	mov      r2, #0x74                ; 02269C70 7420a0e3
	str      r4, [r3, #4]             ; 02269C74 044083e5
	bl       MiCpuFill8               ; 02269C78 c278f6eb
	mov      r1, #3                   ; 02269C7C 0310a0e3
	mov      r0, #1                   ; 02269C80 0100a0e3
	str      r5, [r6]                 ; 02269C84 005086e5
	strb     r1, [r6, #0x1c]          ; 02269C88 1c10c6e5
	str      r4, [r6, #0x20]          ; 02269C8C 204086e5
	strh     r4, [r6, #0x30]          ; 02269C90 b043c6e1
	strh     r0, [r6, #0x32]          ; 02269C94 b203c6e1
	pop      {r4, r5, r6, pc}         ; 02269C98 7080bde8
	.word    0x0227834C          ; 02269C9C


Sub_02269CA0::
; General logic (not yet identified)
; arm at 0x02269CA0, 0x58 bytes
; calls: Sub_02269B58
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02269CA0 70402de9
	mov      r6, r0                   ; 02269CA4 0060a0e1
	mov      r5, r1                   ; 02269CA8 0150a0e1
	bl       Sub_02269B58             ; 02269CAC a9ffffeb
	ldr      r0, [pc, #0x3c]          ; 02269CB0 3c009fe5
	mov      r4, #0                   ; 02269CB4 0040a0e3
	ldr      r3, [r0]                 ; 02269CB8 003090e5
	mov      r0, r6                   ; 02269CBC 0600a0e1
	str      r4, [r3]                 ; 02269CC0 004083e5
	mov      r1, r4                   ; 02269CC4 0410a0e1
	mov      r2, #0x74                ; 02269CC8 7420a0e3
	str      r4, [r3, #4]             ; 02269CCC 044083e5
	bl       MiCpuFill8               ; 02269CD0 ac78f6eb
	mov      r1, #4                   ; 02269CD4 0410a0e3
	mov      r0, #1                   ; 02269CD8 0100a0e3
	str      r5, [r6]                 ; 02269CDC 005086e5
	strb     r1, [r6, #0x1c]          ; 02269CE0 1c10c6e5
	str      r4, [r6, #0x20]          ; 02269CE4 204086e5
	strh     r4, [r6, #0x30]          ; 02269CE8 b043c6e1
	strh     r0, [r6, #0x32]          ; 02269CEC b203c6e1
	pop      {r4, r5, r6, pc}         ; 02269CF0 7080bde8
	.word    0x0227834C          ; 02269CF4


Sub_02269CF8::
; Leaf function (calls nothing)
; arm at 0x02269CF8, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02269CF8 38402de9
	mov      r4, #0                   ; 02269CFC 0040a0e3
	mov      r1, r4                   ; 02269D00 0410a0e1
	mov      r2, #0x74                ; 02269D04 7420a0e3
	mov      r5, r0                   ; 02269D08 0050a0e1
	bl       MiCpuFill8               ; 02269D0C 9d78f6eb
	mov      r1, #6                   ; 02269D10 0610a0e3
	mov      r0, #1                   ; 02269D14 0100a0e3
	str      r4, [r5]                 ; 02269D18 004085e5
	strb     r1, [r5, #0x1c]          ; 02269D1C 1c10c5e5
	str      r4, [r5, #0x20]          ; 02269D20 204085e5
	strh     r4, [r5, #0x30]          ; 02269D24 b043c5e1
	strh     r0, [r5, #0x32]          ; 02269D28 b203c5e1
	pop      {r3, r4, r5, pc}         ; 02269D2C 3880bde8


Sub_02269D30::
; General logic (not yet identified)
; arm at 0x02269D30, 0xE0 bytes
; calls: Sub_02269B58
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02269D30 f0472de9
	mov      sl, r0                   ; 02269D34 00a0a0e1
	mov      sb, r1                   ; 02269D38 0190a0e1
	mov      r8, r2                   ; 02269D3C 0280a0e1
	mov      r7, r3                   ; 02269D40 0370a0e1
	ldr      r6, [sp, #0x24]          ; 02269D44 24609de5
	bl       Sub_02269B58             ; 02269D48 82ffffeb
	ldr      r0, [pc, #0xb8]          ; 02269D4C b8009fe5
	ldr      r1, [sp, #0x20]          ; 02269D50 20109de5
	ldr      r5, [r0]                 ; 02269D54 005090e5
	mov      r4, #0                   ; 02269D58 0040a0e3
	stm      r5, {r1, r4}             ; 02269D5C 120085e8
	mov      r0, sl                   ; 02269D60 0a00a0e1
	mov      r1, r4                   ; 02269D64 0410a0e1
	mov      r2, #0x74                ; 02269D68 7420a0e3
	bl       MiCpuFill8               ; 02269D6C 8578f6eb
	mov      r0, r8                   ; 02269D70 0800a0e1
	add      r1, sl, #4               ; 02269D74 04108ae2
	mov      r2, #0x18                ; 02269D78 1820a0e3
	str      sb, [sl]                 ; 02269D7C 00908ae5
	bl       MiCpuCopy8               ; 02269D80 de78f6eb
	mov      r0, #1                   ; 02269D84 0100a0e3
	strb     r0, [sl, #0x1c]          ; 02269D88 1c00cae5
	add      r0, r6, #0x3f            ; 02269D8C 3f0086e2
	bic      r0, r0, #0x3f            ; 02269D90 3f00c0e3
	lsr      r0, r0, #6               ; 02269D94 2003a0e1
	strh     r0, [sl, #0x32]          ; 02269D98 b203cae1
	mov      r1, #0                   ; 02269D9C 0010a0e3
	ldrh     r0, [sl, #0x32]          ; 02269DA0 b203dae1
	mov      r2, r6                   ; 02269DA4 0620a0e1
	cmp      r6, #0x40                ; 02269DA8 400056e3
	movhs    r2, #0x40                ; 02269DAC 4020a023
	cmp      r0, #0                   ; 02269DB0 000050e3
	moveq    r0, #1                   ; 02269DB4 0100a003
	strheq   r0, [sl, #0x32]          ; 02269DB8 b203ca01
	str      r7, [sl, #0x20]          ; 02269DBC 20708ae5
	str      r4, [sl, #0x24]          ; 02269DC0 24408ae5
	str      r2, [sl, #0x28]          ; 02269DC4 28208ae5
	str      r6, [sl, #0x2c]          ; 02269DC8 2c608ae5
	strh     r1, [sl, #0x30]          ; 02269DCC b013cae1
	cmp      r6, #0                   ; 02269DD0 000056e3
	beq      .loc_02269DF0            ; 02269DD4 0500000a
	ldr      r1, [r5]                 ; 02269DD8 001095e5
	ldr      r0, [sl, #0x24]          ; 02269DDC 24009ae5
	ldr      r2, [sl, #0x28]          ; 02269DE0 28209ae5
	add      r0, r1, r0               ; 02269DE4 000081e0
	add      r1, sl, #0x34            ; 02269DE8 34108ae2
	bl       MiCpuCopy8               ; 02269DEC c378f6eb
.loc_02269DF0:
	ldrh     r1, [sl, #0x30]          ; 02269DF0 b013dae1
	ldrh     r0, [sl, #0x32]          ; 02269DF4 b203dae1
	add      r1, r1, #1               ; 02269DF8 011081e2
	cmp      r1, r0                   ; 02269DFC 000051e1
	movge    r0, #1                   ; 02269E00 0100a0a3
	movlt    r0, #0                   ; 02269E04 0000a0b3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02269E08 f087bde8
	.word    0x0227834C          ; 02269E0C


Sub_02269E10::
; Leaf function (calls nothing)
; arm at 0x02269E10, 0x84 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02269E10 10402de9
	mov      r4, r0                   ; 02269E14 0040a0e1
	ldrh     r1, [r4, #0x30]          ; 02269E18 b013d4e1
	ldr      r0, [pc, #0x6c]          ; 02269E1C 6c009fe5
	ldr      r2, [r4, #0x2c]          ; 02269E20 2c2094e5
	add      r1, r1, #1               ; 02269E24 011081e2
	lsl      ip, r1, #6               ; 02269E28 01c3a0e1
	ldr      r3, [r0]                 ; 02269E2C 003090e5
	ldrh     r0, [r4, #0x30]          ; 02269E30 b003d4e1
	add      r1, ip, #0x40            ; 02269E34 40108ce2
	cmp      r2, r1                   ; 02269E38 010052e1
	sublo    r2, r2, ip               ; 02269E3C 0c204230
	movhs    r2, #0x40                ; 02269E40 4020a023
	mov      r1, #2                   ; 02269E44 0210a0e3
	add      r0, r0, #1               ; 02269E48 010080e2
	strb     r1, [r4, #0x1c]          ; 02269E4C 1c10c4e5
	str      ip, [r4, #0x24]          ; 02269E50 24c084e5
	str      r2, [r4, #0x28]          ; 02269E54 282084e5
	strh     r0, [r4, #0x30]          ; 02269E58 b003c4e1
	cmp      r2, #0                   ; 02269E5C 000052e3
	beq      .loc_02269E74            ; 02269E60 0300000a
	ldr      r0, [r3]                 ; 02269E64 000093e5
	add      r1, r4, #0x34            ; 02269E68 341084e2
	add      r0, r0, ip               ; 02269E6C 0c0080e0
	bl       MiCpuCopy8               ; 02269E70 a278f6eb
.loc_02269E74:
	ldrh     r1, [r4, #0x30]          ; 02269E74 b013d4e1
	ldrh     r0, [r4, #0x32]          ; 02269E78 b203d4e1
	add      r1, r1, #1               ; 02269E7C 011081e2
	cmp      r1, r0                   ; 02269E80 000051e1
	movge    r0, #1                   ; 02269E84 0100a0a3
	movlt    r0, #0                   ; 02269E88 0000a0b3
	pop      {r4, pc}                 ; 02269E8C 1080bde8
	.word    0x0227834C          ; 02269E90


Sub_02269E94::
; Leaf function (calls nothing)
; arm at 0x02269E94, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02269E94 08009fe5
	ldr      r0, [r0]                 ; 02269E98 000090e5
	ldr      r0, [r0, #4]             ; 02269E9C 040090e5
	bx       lr                       ; 02269EA0 1eff2fe1
	.word    0x0227834C          ; 02269EA4


Sub_02269EA8::
; Leaf function (calls nothing)
; arm at 0x02269EA8, 0xA4 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02269EA8 10402de9
	ldr      r3, [pc, #0x94]          ; 02269EAC 94309fe5
	mov      r4, r0                   ; 02269EB0 0040a0e1
	ldr      r3, [r3]                 ; 02269EB4 003093e5
	mov      r0, #0                   ; 02269EB8 0000a0e3
	str      r1, [r3, #8]             ; 02269EBC 081083e5
	str      r2, [r3, #0xc]           ; 02269EC0 0c2083e5
	str      r0, [r3, #0x10]          ; 02269EC4 100083e5
	ldr      r1, [r4, #0x2c]          ; 02269EC8 2c1094e5
	cmp      r1, r2                   ; 02269ECC 020051e1
	movhi    r1, #1                   ; 02269ED0 0110a083
	strhi    r1, [r3, #0x10]          ; 02269ED4 10108385
	pophi    {r4, pc}                 ; 02269ED8 1080bd88
	ldrh     r0, [r4, #0x30]          ; 02269EDC b003d4e1
	cmp      r0, #0                   ; 02269EE0 000050e3
	ldreq    r0, [r4, #0x24]          ; 02269EE4 24009405
	cmpeq    r0, #0                   ; 02269EE8 00005003
	movne    r0, #2                   ; 02269EEC 0200a013
	strne    r0, [r3, #0x10]          ; 02269EF0 10008315
	movne    r0, #0                   ; 02269EF4 0000a013
	popne    {r4, pc}                 ; 02269EF8 1080bd18
	ldr      r0, [r4]                 ; 02269EFC 000094e5
	str      r0, [r3, #0x14]          ; 02269F00 140083e5
	ldrh     r0, [r4, #0x30]          ; 02269F04 b003d4e1
	strh     r0, [r3, #0x18]          ; 02269F08 b801c3e1
	ldr      r2, [r4, #0x28]          ; 02269F0C 282094e5
	cmp      r2, #0                   ; 02269F10 000052e3
	beq      .loc_02269F2C            ; 02269F14 0400000a
	ldr      r3, [r3, #8]             ; 02269F18 083093e5
	ldr      r1, [r4, #0x24]          ; 02269F1C 241094e5
	add      r0, r4, #0x34            ; 02269F20 340084e2
	add      r1, r3, r1               ; 02269F24 011083e0
	bl       MiCpuCopy8               ; 02269F28 7478f6eb
.loc_02269F2C:
	ldrh     r1, [r4, #0x30]          ; 02269F2C b013d4e1
	ldrh     r0, [r4, #0x32]          ; 02269F30 b203d4e1
	add      r1, r1, #1               ; 02269F34 011081e2
	cmp      r1, r0                   ; 02269F38 000051e1
	movge    r0, #1                   ; 02269F3C 0100a0a3
	movlt    r0, #0                   ; 02269F40 0000a0b3
	pop      {r4, pc}                 ; 02269F44 1080bde8
	.word    0x0227834C          ; 02269F48


Sub_02269F4C::
; Leaf function (calls nothing)
; arm at 0x02269F4C, 0x90 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02269F4C 10402de9
	ldr      r1, [pc, #0x80]          ; 02269F50 80109fe5
	mov      r4, r0                   ; 02269F54 0040a0e1
	ldr      r3, [r1]                 ; 02269F58 003091e5
	ldr      r1, [r4]                 ; 02269F5C 001094e5
	ldr      r0, [r3, #0x14]          ; 02269F60 140093e5
	cmp      r1, r0                   ; 02269F64 000051e1
	movne    r0, #3                   ; 02269F68 0300a013
	strne    r0, [r3, #0x10]          ; 02269F6C 10008315
	movne    r0, #0                   ; 02269F70 0000a013
	popne    {r4, pc}                 ; 02269F74 1080bd18
	ldrh     r0, [r3, #0x18]          ; 02269F78 b801d3e1
	ldrh     r1, [r4, #0x30]          ; 02269F7C b013d4e1
	add      r0, r0, #1               ; 02269F80 010080e2
	cmp      r1, r0                   ; 02269F84 000051e1
	movne    r0, #4                   ; 02269F88 0400a013
	strne    r0, [r3, #0x10]          ; 02269F8C 10008315
	movne    r0, #0                   ; 02269F90 0000a013
	popne    {r4, pc}                 ; 02269F94 1080bd18
	strh     r1, [r3, #0x18]          ; 02269F98 b811c3e1
	ldr      r2, [r4, #0x28]          ; 02269F9C 282094e5
	cmp      r2, #0                   ; 02269FA0 000052e3
	beq      .loc_02269FBC            ; 02269FA4 0400000a
	ldr      r3, [r3, #8]             ; 02269FA8 083093e5
	ldr      r1, [r4, #0x24]          ; 02269FAC 241094e5
	add      r0, r4, #0x34            ; 02269FB0 340084e2
	add      r1, r3, r1               ; 02269FB4 011083e0
	bl       MiCpuCopy8               ; 02269FB8 5078f6eb
.loc_02269FBC:
	ldrh     r1, [r4, #0x30]          ; 02269FBC b013d4e1
	ldrh     r0, [r4, #0x32]          ; 02269FC0 b203d4e1
	add      r1, r1, #1               ; 02269FC4 011081e2
	cmp      r1, r0                   ; 02269FC8 000051e1
	movge    r0, #1                   ; 02269FCC 0100a0a3
	movlt    r0, #0                   ; 02269FD0 0000a0b3
	pop      {r4, pc}                 ; 02269FD4 1080bde8
	.word    0x0227834C          ; 02269FD8


Sub_02269FDC::
; Leaf function (calls nothing)
; arm at 0x02269FDC, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02269FDC 08009fe5
	ldr      r0, [r0]                 ; 02269FE0 000090e5
	ldr      r0, [r0, #0x10]          ; 02269FE4 100090e5
	bx       lr                       ; 02269FE8 1eff2fe1
	.word    0x0227834C          ; 02269FEC


Sub_02269FF0::
; General logic (not yet identified)
; arm at 0x02269FF0, 0xD4 bytes
; calls: Sub_02266DE8, Sub_02266E14
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02269FF0 f8432de9
	sub      sp, sp, #0x28            ; 02269FF4 28d04de2
	mov      sb, r0                   ; 02269FF8 0090a0e1
	mov      r8, r1                   ; 02269FFC 0180a0e1
	; func pointer
	ldr      r0, [pc, #0xb0]          ; 0226A000 b0009fe5
	mov      r1, #0x200               ; 0226A004 021ca0e3
	mov      r7, r2                   ; 0226A008 0270a0e1
	mov      r6, r3                   ; 0226A00C 0360a0e1
	bl       TaskCreate               ; 0226A010 053cf8eb
	mov      r4, r0                   ; 0226A014 0040a0e1
	ldr      r1, [r4, #0x14]          ; 0226A018 141094e5
	ldr      r0, [pc, #0x98]          ; 0226A01C 98009fe5
	mvn      r5, #0                   ; 0226A020 0050e0e3
	str      r1, [r0]                 ; 0226A024 001080e5
	str      r5, [r4, #0x1c]          ; 0226A028 1c5084e5
	bl       Sub_02266DE8             ; 0226A02C 6df3ffeb
	cmp      r0, #0                   ; 0226A030 000050e3
	movne    r5, #0x14                ; 0226A034 1450a013
	bl       Sub_02266E14             ; 0226A038 75f3ffeb
	cmp      r0, #0                   ; 0226A03C 000050e3
	movne    r5, #0x12                ; 0226A040 1250a013
	ldr      r1, [sp, #0x4c]          ; 0226A044 4c109de5
	cmn      r5, #1                   ; 0226A048 010075e3
	moveq    r5, #0x12                ; 0226A04C 1250a003
	cmp      r8, #0                   ; 0226A050 000058e3
	cmplt    r7, #0                   ; 0226A054 000057b3
	movlt    r7, #0xb0                ; 0226A058 b070a0b3
	movlt    r8, #0xf0                ; 0226A05C f080a0b3
	ldr      r0, [sp, #0x48]          ; 0226A060 48009de5
	ldr      r2, [pc, #0x54]          ; 0226A064 54209fe5
	strb     r1, [sp, #0x1c]          ; 0226A068 1c10cde5
	str      r7, [sp, #0xc]           ; 0226A06C 0c708de5
	mov      r7, #0                   ; 0226A070 0070a0e3
	str      r2, [sp, #4]             ; 0226A074 04208de5
	strb     r0, [sp, #0x1d]          ; 0226A078 1d00cde5
	str      r8, [sp, #8]             ; 0226A07C 08808de5
	add      r8, sp, #4               ; 0226A080 04808de2
	mov      r1, #0                   ; 0226A084 0010a0e3
	cmp      sb, #0                   ; 0226A088 000059e3
	movne    r1, #1                   ; 0226A08C 0110a013
	mov      r0, r5                   ; 0226A090 0500a0e1
	mov      r3, r7                   ; 0226A094 0730a0e1
	and      r2, r6, #0xff            ; 0226A098 ff2006e2
	str      r8, [sp]                 ; 0226A09C 00808de5
	bl       ObjCreate                ; 0226A0A0 416af8eb
	str      r0, [r4, #0x1c]          ; 0226A0A4 1c0084e5
	sub      r0, r7, #1               ; 0226A0A8 010047e2
	str      r0, [r4, #0x20]          ; 0226A0AC 200084e5
	add      sp, sp, #0x28            ; 0226A0B0 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226A0B4 f883bde8
	; func pointer -> Sub_0226A164
	.word    0x0226A164          ; 0226A0B8
	.word    0x02278350          ; 0226A0BC
	.word    0x00020061          ; 0226A0C0


Sub_0226A0C4::
; Leaf function (calls nothing)
; arm at 0x0226A0C4, 0x58 bytes
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226A0C4 38402de9
	ldr      r0, [pc, #0x48]          ; 0226A0C8 48009fe5
	ldr      r0, [r0]                 ; 0226A0CC 000090e5
	cmp      r0, #0                   ; 0226A0D0 000050e3
	moveq    r0, #0                   ; 0226A0D4 0000a003
	popeq    {r3, r4, r5, pc}         ; 0226A0D8 3880bd08
	bl       TaskFindById             ; 0226A0DC 1e3cf8eb
	mov      r5, r0                   ; 0226A0E0 0050a0e1
	ldr      r0, [r5, #0x1c]          ; 0226A0E4 1c0095e5
	mvn      r4, #0                   ; 0226A0E8 0040e0e3
	cmp      r0, r4                   ; 0226A0EC 040050e1
	beq      .loc_0226A0FC            ; 0226A0F0 0100000a
	bl       ObjDestroy               ; 0226A0F4 2a6bf8eb
	str      r4, [r5, #0x1c]          ; 0226A0F8 1c4085e5
.loc_0226A0FC:
	ldr      r4, [pc, #0x14]          ; 0226A0FC 14409fe5
	ldr      r0, [r4]                 ; 0226A100 000094e5
	bl       TaskDeleteById           ; 0226A104 073cf8eb
	mov      r0, #0                   ; 0226A108 0000a0e3
	str      r0, [r4]                 ; 0226A10C 000084e5
	mov      r0, #1                   ; 0226A110 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0226A114 3880bde8
	.word    0x02278350          ; 0226A118


Sub_0226A11C::
; Leaf function (calls nothing)
; arm at 0x0226A11C, 0x48 bytes
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 0226A11C 10402de9
	ldr      r1, [pc, #0x38]          ; 0226A120 38109fe5
	mov      r4, r0                   ; 0226A124 0040a0e1
	ldr      r0, [r1]                 ; 0226A128 000091e5
	cmp      r0, #0                   ; 0226A12C 000050e3
	popeq    {r4, pc}                 ; 0226A130 1080bd08
	bl       TaskFindById             ; 0226A134 083cf8eb
	ldr      r0, [r0, #0x1c]          ; 0226A138 1c0090e5
	cmn      r0, #1                   ; 0226A13C 010070e3
	popeq    {r4, pc}                 ; 0226A140 1080bd08
	cmp      r4, #0                   ; 0226A144 000054e3
	mov      r1, #2                   ; 0226A148 0210a0e3
	beq      .loc_0226A158            ; 0226A14C 0100000a
	bl       ObjFlagsClear            ; 0226A150 d56bf8eb
	pop      {r4, pc}                 ; 0226A154 1080bde8
.loc_0226A158:
	bl       ObjFlagsSet              ; 0226A158 c96bf8eb
	pop      {r4, pc}                 ; 0226A15C 1080bde8
	.word    0x02278350          ; 0226A160


Sub_0226A164::
; General logic (not yet identified)
; arm at 0x0226A164, 0x54 bytes
; calls: Sub_02266C70
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226A164 38402de9
	bl       TaskGetCurrent           ; 0226A168 f43bf8eb
	mov      r5, r0                   ; 0226A16C 0050a0e1
	ldr      r0, [r5, #0x1c]          ; 0226A170 1c0095e5
	cmn      r0, #1                   ; 0226A174 010070e3
	popeq    {r3, r4, r5, pc}         ; 0226A178 3880bd08
	bl       Sub_02266C70             ; 0226A17C bbf2ffeb
	ldr      r1, [r5, #0x20]          ; 0226A180 201095e5
	mov      r4, r0                   ; 0226A184 0040a0e1
	cmp      r1, r4                   ; 0226A188 040051e1
	popeq    {r3, r4, r5, pc}         ; 0226A18C 3880bd08
	cmp      r4, #0                   ; 0226A190 000054e3
	bge      .loc_0226A1A4            ; 0226A194 020000aa
	ldr      r0, [r5, #0x1c]          ; 0226A198 1c0095e5
	mov      r1, #2                   ; 0226A19C 0210a0e3
	bl       ObjFlagsSet              ; 0226A1A0 b76bf8eb
.loc_0226A1A4:
	ldr      r0, [r5, #0x1c]          ; 0226A1A4 1c0095e5
	mov      r1, r4                   ; 0226A1A8 0410a0e1
	bl       ObjSetAnim               ; 0226A1AC 536bf8eb
	str      r4, [r5, #0x20]          ; 0226A1B0 204085e5
	pop      {r3, r4, r5, pc}         ; 0226A1B4 3880bde8


NetSub_0226A1B8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0226A1B8, 0xD8 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0226A1B8 f84f2de9
	sub      sp, sp, #0x28            ; 0226A1BC 28d04de2
	mov      sl, r0                   ; 0226A1C0 00a0a0e1
	mov      sb, r1                   ; 0226A1C4 0190a0e1
	; func pointer
	ldr      r0, [pc, #0xb0]          ; 0226A1C8 b0009fe5
	mov      r1, #0x200               ; 0226A1CC 021ca0e3
	mov      r8, r2                   ; 0226A1D0 0280a0e1
	mov      r4, r3                   ; 0226A1D4 0340a0e1
	bl       TaskCreate               ; 0226A1D8 933bf8eb
	mov      r6, r0                   ; 0226A1DC 0060a0e1
	cmp      sb, #0                   ; 0226A1E0 000059e3
	cmplt    r8, #0                   ; 0226A1E4 000058b3
	movlt    sb, #0                   ; 0226A1E8 0090a0b3
	ldr      r2, [r6, #0x14]          ; 0226A1EC 142096e5
	ldr      r0, [pc, #0x8c]          ; 0226A1F0 8c009fe5
	mvn      r1, #0                   ; 0226A1F4 0010e0e3
	str      r2, [r0]                 ; 0226A1F8 002080e5
	str      r1, [r6, #0x20]          ; 0226A1FC 201086e5
	str      r1, [r6, #0x1c]          ; 0226A200 1c1086e5
	ldr      r1, [sp, #0x54]          ; 0226A204 54109de5
	ldr      r0, [sp, #0x50]          ; 0226A208 50009de5
	ldr      r2, [pc, #0x74]          ; 0226A20C 74209fe5
	movlt    r8, sb                   ; 0226A210 0980a0b1
	strb     r1, [sp, #0x1c]          ; 0226A214 1c10cde5
	str      r2, [sp, #4]             ; 0226A218 04208de5
	strb     r0, [sp, #0x1d]          ; 0226A21C 1d00cde5
	mov      r7, #0                   ; 0226A220 0070a0e3
	and      r4, r4, #0xff            ; 0226A224 ff4004e2
	add      r5, sp, #4               ; 0226A228 04508de2
	mov      fp, #0x18                ; 0226A22C 18b0a0e3
.loc_0226A230:
	mla      r0, r7, fp, sb           ; 0226A230 979b20e0
	str      r0, [sp, #8]             ; 0226A234 08008de5
	str      r8, [sp, #0xc]           ; 0226A238 0c808de5
	mov      r1, #0                   ; 0226A23C 0010a0e3
	cmp      sl, #0                   ; 0226A240 00005ae3
	ldr      r0, [pc, #0x40]          ; 0226A244 40009fe5
	movne    r1, #1                   ; 0226A248 0110a013
	mov      r2, r4                   ; 0226A24C 0420a0e1
	mov      r3, #0                   ; 0226A250 0030a0e3
	str      r5, [sp]                 ; 0226A254 00508de5
	bl       ObjCreate                ; 0226A258 d369f8eb
	add      r1, r6, r7, lsl #2       ; 0226A25C 071186e0
	str      r0, [r1, #0x1c]          ; 0226A260 1c0081e5
	mov      r1, #2                   ; 0226A264 0210a0e3
	bl       ObjFlagsSet              ; 0226A268 856bf8eb
	add      r7, r7, #1               ; 0226A26C 017087e2
	cmp      r7, #2                   ; 0226A270 020057e3
	blt      .loc_0226A230            ; 0226A274 edffffba
	add      sp, sp, #0x28            ; 0226A278 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226A27C f88fbde8
	; func pointer -> Sub_0226A430
	.word    0x0226A430          ; 0226A280
	.word    0x02278354          ; 0226A284
	.word    0x00020061          ; 0226A288
	.word    0x000009BE          ; 0226A28C


NetSub_0226A290::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0226A290, 0x54 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226A290 38402de9
	ldr      r0, [pc, #0x44]          ; 0226A294 44009fe5
	ldr      r0, [r0]                 ; 0226A298 000090e5
	cmp      r0, #0                   ; 0226A29C 000050e3
	popeq    {r3, r4, r5, pc}         ; 0226A2A0 3880bd08
	bl       TaskFindById             ; 0226A2A4 ac3bf8eb
	mov      r5, r0                   ; 0226A2A8 0050a0e1
	mov      r4, #0                   ; 0226A2AC 0040a0e3
.loc_0226A2B0:
	add      r0, r5, r4, lsl #2       ; 0226A2B0 040185e0
	ldr      r0, [r0, #0x1c]          ; 0226A2B4 1c0090e5
	bl       ObjDestroy               ; 0226A2B8 b96af8eb
	add      r4, r4, #1               ; 0226A2BC 014084e2
	cmp      r4, #2                   ; 0226A2C0 020054e3
	blt      .loc_0226A2B0            ; 0226A2C4 f9ffffba
	mov      r0, r5                   ; 0226A2C8 0500a0e1
	bl       TaskDelete               ; 0226A2CC 913bf8eb
	ldr      r0, [pc, #8]             ; 0226A2D0 08009fe5
	mov      r1, #0                   ; 0226A2D4 0010a0e3
	str      r1, [r0]                 ; 0226A2D8 001080e5
	pop      {r3, r4, r5, pc}         ; 0226A2DC 3880bde8
	.word    0x02278354          ; 0226A2E0


NetSub_0226A2E4::
; Leaf function (calls nothing)
; arm at 0x0226A2E4, 0x44 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226A2E4 70402de9
	ldr      r3, [pc, #0x34]          ; 0226A2E8 34309fe5
	mov      r6, r0                   ; 0226A2EC 0060a0e1
	ldr      r0, [r3]                 ; 0226A2F0 000093e5
	mov      r5, r1                   ; 0226A2F4 0150a0e1
	mov      r4, r2                   ; 0226A2F8 0240a0e1
	cmp      r0, #0                   ; 0226A2FC 000050e3
	popeq    {r4, r5, r6, pc}         ; 0226A300 7080bd08
	bl       TaskFindById             ; 0226A304 943bf8eb
	str      r6, [r0, #0x34]          ; 0226A308 346080e5
	str      r5, [r0, #0x38]          ; 0226A30C 385080e5
	str      r4, [r0, #0x3c]          ; 0226A310 3c4080e5
	str      r6, [r0, #0x28]          ; 0226A314 286080e5
	str      r5, [r0, #0x2c]          ; 0226A318 2c5080e5
	str      r4, [r0, #0x30]          ; 0226A31C 304080e5
	pop      {r4, r5, r6, pc}         ; 0226A320 7080bde8
	.word    0x02278354          ; 0226A324


NetSub_0226A328::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0226A328, 0x50 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226A328 70402de9
	ldr      r0, [pc, #0x40]          ; 0226A32C 40009fe5
	ldr      r0, [r0]                 ; 0226A330 000090e5
	cmp      r0, #0                   ; 0226A334 000050e3
	popeq    {r4, r5, r6, pc}         ; 0226A338 7080bd08
	bl       TaskFindById             ; 0226A33C 863bf8eb
	mov      r5, r0                   ; 0226A340 0050a0e1
	mov      r6, #0                   ; 0226A344 0060a0e3
	mov      r4, #2                   ; 0226A348 0240a0e3
.loc_0226A34C:
	add      r0, r5, r6, lsl #2       ; 0226A34C 060185e0
	ldr      r0, [r0, #0x1c]          ; 0226A350 1c0090e5
	mov      r1, r4                   ; 0226A354 0410a0e1
	bl       ObjFlagsClear            ; 0226A358 536bf8eb
	add      r6, r6, #1               ; 0226A35C 016086e2
	cmp      r6, #2                   ; 0226A360 020056e3
	blt      .loc_0226A34C            ; 0226A364 f8ffffba
	mov      r0, #1                   ; 0226A368 0100a0e3
	str      r0, [r5, #0x24]          ; 0226A36C 240085e5
	pop      {r4, r5, r6, pc}         ; 0226A370 7080bde8
	.word    0x02278354          ; 0226A374


NetSub_0226A378::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0226A378, 0x74 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226A378 70402de9
	ldr      r0, [pc, #0x64]          ; 0226A37C 64009fe5
	ldr      r0, [r0]                 ; 0226A380 000090e5
	cmp      r0, #0                   ; 0226A384 000050e3
	popeq    {r4, r5, r6, pc}         ; 0226A388 7080bd08
	bl       TaskFindById             ; 0226A38C 723bf8eb
	mov      r5, r0                   ; 0226A390 0050a0e1
	mov      r6, #0                   ; 0226A394 0060a0e3
	mov      r4, #2                   ; 0226A398 0240a0e3
.loc_0226A39C:
	add      r0, r5, r6, lsl #2       ; 0226A39C 060185e0
	ldr      r0, [r0, #0x1c]          ; 0226A3A0 1c0090e5
	mov      r1, r4                   ; 0226A3A4 0410a0e1
	bl       ObjFlagsSet              ; 0226A3A8 356bf8eb
	add      r6, r6, #1               ; 0226A3AC 016086e2
	cmp      r6, #2                   ; 0226A3B0 020056e3
	blt      .loc_0226A39C            ; 0226A3B4 f8ffffba
	ldr      r0, [r5, #0x34]          ; 0226A3B8 340095e5
	mov      r4, #0                   ; 0226A3BC 0040a0e3
	str      r0, [r5, #0x28]          ; 0226A3C0 280085e5
	ldr      r0, [r5, #0x38]          ; 0226A3C4 380095e5
	str      r0, [r5, #0x2c]          ; 0226A3C8 2c0085e5
	ldr      r0, [r5, #0x3c]          ; 0226A3CC 3c0095e5
	str      r0, [r5, #0x30]          ; 0226A3D0 300085e5
	str      r4, [r5, #0x24]          ; 0226A3D4 244085e5
	bl       Thunk_0207AD98           ; 0226A3D8 6e42f8eb
	str      r0, [r5, #0x40]          ; 0226A3DC 400085e5
	str      r4, [r5, #0x44]          ; 0226A3E0 444085e5
	pop      {r4, r5, r6, pc}         ; 0226A3E4 7080bde8
	.word    0x02278354          ; 0226A3E8


NetSub_0226A3EC::
; Leaf function (calls nothing)
; arm at 0x0226A3EC, 0x44 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0226A3EC 08402de9
	ldr      r0, [pc, #0x34]          ; 0226A3F0 34009fe5
	ldr      r0, [r0]                 ; 0226A3F4 000090e5
	cmp      r0, #0                   ; 0226A3F8 000050e3
	moveq    r0, #0                   ; 0226A3FC 0000a003
	popeq    {r3, pc}                 ; 0226A400 0880bd08
	bl       TaskFindById             ; 0226A404 543bf8eb
	ldr      r1, [r0, #0x24]          ; 0226A408 241090e5
	cmp      r1, #0                   ; 0226A40C 000051e3
	moveq    r0, #0                   ; 0226A410 0000a003
	popeq    {r3, pc}                 ; 0226A414 0880bd08
	ldr      r0, [r0, #0x28]          ; 0226A418 280090e5
	cmp      r0, #0                   ; 0226A41C 000050e3
	movle    r0, #1                   ; 0226A420 0100a0d3
	movgt    r0, #0                   ; 0226A424 0000a0c3
	pop      {r3, pc}                 ; 0226A428 0880bde8
	.word    0x02278354          ; 0226A42C


Sub_0226A430::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0226A430, 0xCC bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0226A430 f8402de9
	bl       TaskGetCurrent           ; 0226A434 413bf8eb
	mov      r7, r0                   ; 0226A438 0070a0e1
	bl       Thunk_0207AD98           ; 0226A43C 5542f8eb
	ldr      r1, [r7, #0x40]          ; 0226A440 401097e5
	sub      r0, r0, r1               ; 0226A444 010040e0
	str      r0, [r7, #0x44]          ; 0226A448 440087e5
	bl       Thunk_0207AD98           ; 0226A44C 5142f8eb
	str      r0, [r7, #0x40]          ; 0226A450 400087e5
	ldr      r0, [r7, #0x24]          ; 0226A454 240097e5
	cmp      r0, #0                   ; 0226A458 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0226A45C f880bd08
	ldr      r2, [r7, #0x28]          ; 0226A460 282097e5
	cmp      r2, #0                   ; 0226A464 000052e3
	ble      .loc_0226A488            ; 0226A468 060000da
	ldr      r1, [r7, #0x2c]          ; 0226A46C 2c1097e5
	ldr      r0, [r7, #0x44]          ; 0226A470 440097e5
	mul      r0, r1, r0               ; 0226A474 910000e0
	subs     r0, r2, r0               ; 0226A478 000052e0
	str      r0, [r7, #0x28]          ; 0226A47C 280087e5
	movmi    r0, #0                   ; 0226A480 0000a043
	strmi    r0, [r7, #0x28]          ; 0226A484 28008745
.loc_0226A488:
	ldr      r1, [r7, #0x30]          ; 0226A488 301097e5
	ldr      r0, [r7, #0x28]          ; 0226A48C 280097e5
	add      r0, r0, r1               ; 0226A490 010080e0
	sub      r0, r0, #1               ; 0226A494 010040e2
	bl       MathSdivSoft             ; 0226A498 b2e6f6eb
	mov      r5, r0                   ; 0226A49C 0050a0e1
	cmp      r5, #0x63                ; 0226A4A0 630055e3
	movgt    r5, #0x63                ; 0226A4A4 6350a0c3
	ldr      r4, [pc, #0x48]          ; 0226A4A8 48409fe5
	mov      r6, #0                   ; 0226A4AC 0060a0e3
	cmp      r5, #0xa                 ; 0226A4B0 0a0055e3
	smull    r1, r2, r4, r5           ; 0226A4B4 9415c2e0
	lsr      r0, r5, #0x1f            ; 0226A4B8 a50fa0e1
	add      r2, r0, r2, asr #2       ; 0226A4BC 422180e0
	movlt    r6, #0x14                ; 0226A4C0 1460a0b3
	ldr      r0, [r7, #0x1c]          ; 0226A4C4 1c0097e5
	add      r1, r6, r2               ; 0226A4C8 021086e0
	bl       ObjSetAnim               ; 0226A4CC 8b6af8eb
	smull    r1, r3, r4, r5           ; 0226A4D0 9415c3e0
	lsr      r0, r5, #0x1f            ; 0226A4D4 a50fa0e1
	add      r3, r0, r3, asr #2       ; 0226A4D8 433180e0
	mov      r2, #0xa                 ; 0226A4DC 0a20a0e3
	smull    r0, r1, r2, r3           ; 0226A4E0 9203c1e0
	sub      r3, r5, r0               ; 0226A4E4 003045e0
	ldr      r0, [r7, #0x20]          ; 0226A4E8 200097e5
	add      r1, r6, r3               ; 0226A4EC 031086e0
	bl       ObjSetAnim               ; 0226A4F0 826af8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0226A4F4 f880bde8
	.word    0x66666667          ; 0226A4F8


Sub_0226A4FC::
; Leaf function (calls nothing)
; arm at 0x0226A4FC, 0x50 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 0226A4FC 000051e3
	moveq    r0, #5                   ; 0226A500 0500a003
	bxeq     lr                       ; 0226A504 1eff2f01
	cmp      r1, #1                   ; 0226A508 010051e3
	moveq    r0, #6                   ; 0226A50C 0600a003
	bxeq     lr                       ; 0226A510 1eff2f01
	cmp      r1, #2                   ; 0226A514 020051e3
	moveq    r0, #8                   ; 0226A518 0800a003
	bxeq     lr                       ; 0226A51C 1eff2f01
	sub      r0, r1, #3               ; 0226A520 030041e2
	cmp      r0, #1                   ; 0226A524 010050e3
	movls    r0, #9                   ; 0226A528 0900a093
	bxls     lr                       ; 0226A52C 1eff2f91
	cmp      r1, #5                   ; 0226A530 050051e3
	moveq    r0, #4                   ; 0226A534 0400a003
	bxeq     lr                       ; 0226A538 1eff2f01
	mov      r0, #0xb                 ; 0226A53C 0b00a0e3
	cmp      r1, #6                   ; 0226A540 060051e3
	movne    r0, #4                   ; 0226A544 0400a013
	bx       lr                       ; 0226A548 1eff2fe1


Sub_0226A54C::
; General logic (not yet identified)
; arm at 0x0226A54C, 0x64 bytes
; calls: Sub_0226A658
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226A54C 70402de9
	ldr      r4, [pc, #0x4c]          ; 0226A550 4c409fe5
	mov      r6, r0                   ; 0226A554 0060a0e1
	ldr      r0, [r4]                 ; 0226A558 000094e5
	cmp      r0, #0                   ; 0226A55C 000050e3
	movne    r0, #0                   ; 0226A560 0000a013
	popne    {r4, r5, r6, pc}         ; 0226A564 7080bd18
	; func pointer
	ldr      r0, [pc, #0x38]          ; 0226A568 38009fe5
	; func pointer
	ldr      r1, [pc, #0x38]          ; 0226A56C 38109fe5
	mov      r2, #0x200               ; 0226A570 022ca0e3
	bl       CacheMpu_02079040        ; 0226A574 b13af8eb
	mov      r5, r0                   ; 0226A578 0050a0e1
	ldr      r0, [r5, #0x14]          ; 0226A57C 140095e5
	cmp      r6, #0                   ; 0226A580 000056e3
	str      r0, [r4]                 ; 0226A584 000084e5
	bne      .loc_0226A594            ; 0226A588 0100001a
	mov      r0, #0                   ; 0226A58C 0000a0e3
	bl       MusicPlay                ; 0226A590 9286f8eb
.loc_0226A594:
	mov      r0, r5                   ; 0226A594 0500a0e1
	mov      r1, r6                   ; 0226A598 0610a0e1
	bl       Sub_0226A658             ; 0226A59C 2d0000eb
	pop      {r4, r5, r6, pc}         ; 0226A5A0 7080bde8
	.word    0x02278358          ; 0226A5A4
	; func pointer -> Sub_0226A61C
	.word    0x0226A61C          ; 0226A5A8
	; func pointer -> Sub_0226A62C
	.word    0x0226A62C          ; 0226A5AC


Sub_0226A5B0::
; Leaf function (calls nothing)
; arm at 0x0226A5B0, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0226A5B0 10009fe5
	ldr      r0, [r0]                 ; 0226A5B4 000090e5
	cmp      r0, #0                   ; 0226A5B8 000050e3
	moveq    r0, #1                   ; 0226A5BC 0100a003
	movne    r0, #0                   ; 0226A5C0 0000a013
	bx       lr                       ; 0226A5C4 1eff2fe1
	.word    0x02278358          ; 0226A5C8


NetSub_0226A5CC::
; Leaf function (calls nothing)
; arm at 0x0226A5CC, 0x28 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0226A5CC 08402de9
	ldr      r0, [pc, #0x18]          ; 0226A5D0 18009fe5
	ldr      r0, [r0]                 ; 0226A5D4 000090e5
	cmp      r0, #0                   ; 0226A5D8 000050e3
	moveq    r0, #0                   ; 0226A5DC 0000a003
	popeq    {r3, pc}                 ; 0226A5E0 0880bd08
	bl       TaskFindById             ; 0226A5E4 dc3af8eb
	add      r0, r0, #0x34            ; 0226A5E8 340080e2
	pop      {r3, pc}                 ; 0226A5EC 0880bde8
	.word    0x02278358          ; 0226A5F0


Sub_0226A5F4::
; Leaf function (calls nothing)
; arm at 0x0226A5F4, 0x28 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0226A5F4 08402de9
	ldr      r0, [pc, #0x18]          ; 0226A5F8 18009fe5
	ldr      r0, [r0]                 ; 0226A5FC 000090e5
	cmp      r0, #0                   ; 0226A600 000050e3
	moveq    r0, #0                   ; 0226A604 0000a003
	popeq    {r3, pc}                 ; 0226A608 0880bd08
	bl       TaskFindById             ; 0226A60C d23af8eb
	add      r0, r0, #0x8c            ; 0226A610 8c0080e2
	pop      {r3, pc}                 ; 0226A614 0880bde8
	.word    0x02278358          ; 0226A618


Sub_0226A61C::
; General logic (not yet identified)
; arm at 0x0226A61C, 0x10 bytes
; calls: Sub_0226A758
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0226A61C 08402de9
	bl       TaskGetCurrent           ; 0226A620 c63af8eb
	bl       Sub_0226A758             ; 0226A624 4b0000eb
	pop      {r3, pc}                 ; 0226A628 0880bde8


Sub_0226A62C::
; General logic (not yet identified)
; arm at 0x0226A62C, 0x2C bytes
; calls: Sub_0226A690
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0226A62C 08402de9
	bl       TaskGetCurrent           ; 0226A630 c23af8eb
	bl       Sub_0226A690             ; 0226A634 150000eb
	bl       Thunk_020DFEA0           ; 0226A638 18d6f9eb
	bl       SoftResetAllow           ; 0226A63C 0188f8eb
	bl       Sub_0208C678             ; 0226A640 0c88f8eb
	ldr      r0, [pc, #8]             ; 0226A644 08009fe5
	mov      r1, #0                   ; 0226A648 0010a0e3
	str      r1, [r0]                 ; 0226A64C 001080e5
	pop      {r3, pc}                 ; 0226A650 0880bde8
	.word    0x02278358          ; 0226A654


Sub_0226A658::
; General logic (not yet identified)
; arm at 0x0226A658, 0x38 bytes
; calls: Sub_0226ADF8, Sub_0226AEC4, Sub_022669BC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0226A658 08402de9
	mov      r2, #0                   ; 0226A65C 0020a0e3
	str      r1, [r0, #0x20]          ; 0226A660 201080e5
	str      r2, [r0, #0x1c]          ; 0226A664 1c2080e5
	str      r2, [r0, #0xe4]          ; 0226A668 e42080e5
	str      r2, [r0, #0xe8]          ; 0226A66C e82080e5
	str      r2, [r0, #0xec]          ; 0226A670 ec2080e5
	str      r2, [r0, #0xf0]          ; 0226A674 f02080e5
	bl       Sub_0226ADF8             ; 0226A678 de0100eb
	bl       Sub_0226AEC4             ; 0226A67C 100200eb
	bl       Sub_020AD398             ; 0226A680 440bf9eb
	bl       Sub_022669BC             ; 0226A684 ccf0ffeb
	mov      r0, #1                   ; 0226A688 0100a0e3
	pop      {r3, pc}                 ; 0226A68C 0880bde8


Sub_0226A690::
; General logic (not yet identified)
; arm at 0x0226A690, 0xC8 bytes
; calls: Sub_0226AE44, Thunk_0226AEDC, Sub_02266A08
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226A690 38402de9
	mov      r4, r0                   ; 0226A694 0040a0e1
	ldr      r0, [r4, #0xe4]          ; 0226A698 e40094e5
	cmp      r0, #0                   ; 0226A69C 000050e3
	beq      .loc_0226A6E8            ; 0226A6A0 1000000a
	ldr      r0, [r0]                 ; 0226A6A4 000090e5
	cmp      r0, #0                   ; 0226A6A8 000050e3
	beq      .loc_0226A6C0            ; 0226A6AC 0300000a
	bl       #0x223d1b4               ; 0226A6B0 bf4affeb
	ldr      r0, [r4, #0xe4]          ; 0226A6B4 e40094e5
	mov      r1, #0                   ; 0226A6B8 0010a0e3
	str      r1, [r0]                 ; 0226A6BC 001080e5
.loc_0226A6C0:
	ldr      r5, [r4, #0xe4]          ; 0226A6C0 e45094e5
	cmp      r5, #0                   ; 0226A6C4 000055e3
	beq      .loc_0226A6D0            ; 0226A6C8 0000000a
	bl       AllocCountDec            ; 0226A6CC 973ef8eb
.loc_0226A6D0:
	ldr      r0, [pc, #0x7c]          ; 0226A6D0 7c009fe5
	mov      r1, r5                   ; 0226A6D4 0510a0e1
	ldr      r0, [r0]                 ; 0226A6D8 000090e5
	bl       HeapFree                 ; 0226A6DC 06f8f6eb
	mov      r0, #0                   ; 0226A6E0 0000a0e3
	str      r0, [r4, #0xe4]          ; 0226A6E4 e40084e5
.loc_0226A6E8:
	ldr      r5, [r4, #0xe8]          ; 0226A6E8 e85094e5
	cmp      r5, #0                   ; 0226A6EC 000055e3
	beq      .loc_0226A714            ; 0226A6F0 0700000a
	beq      .loc_0226A6FC            ; 0226A6F4 0000000a
	bl       AllocCountDec            ; 0226A6F8 8c3ef8eb
.loc_0226A6FC:
	ldr      r0, [pc, #0x50]          ; 0226A6FC 50009fe5
	mov      r1, r5                   ; 0226A700 0510a0e1
	ldr      r0, [r0]                 ; 0226A704 000090e5
	bl       HeapFree                 ; 0226A708 fbf7f6eb
	mov      r0, #0                   ; 0226A70C 0000a0e3
	str      r0, [r4, #0xe8]          ; 0226A710 e80084e5
.loc_0226A714:
	ldr      r5, [r4, #0xec]          ; 0226A714 ec5094e5
	cmp      r5, #0                   ; 0226A718 000055e3
	beq      .loc_0226A740            ; 0226A71C 0700000a
	beq      .loc_0226A728            ; 0226A720 0000000a
	bl       AllocCountDec            ; 0226A724 813ef8eb
.loc_0226A728:
	ldr      r0, [pc, #0x24]          ; 0226A728 24009fe5
	mov      r1, r5                   ; 0226A72C 0510a0e1
	ldr      r0, [r0]                 ; 0226A730 000090e5
	bl       HeapFree                 ; 0226A734 f0f7f6eb
	mov      r0, #0                   ; 0226A738 0000a0e3
	str      r0, [r4, #0xec]          ; 0226A73C ec0084e5
.loc_0226A740:
	bl       Sub_0226AE44             ; 0226A740 bf0100eb
	bl       Thunk_0226AEDC           ; 0226A744 e40100eb
	bl       Sub_02266A08             ; 0226A748 aef0ffeb
	mov      r0, #1                   ; 0226A74C 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0226A750 3880bde8
	.word    0x02173614          ; 0226A754


Sub_0226A758::
; Leaf function (calls nothing)
; arm at 0x0226A758, 0x68 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0226A758 10402de9
	mov      r4, r0                   ; 0226A75C 0040a0e1
	ldr      r2, [r4, #0x1c]          ; 0226A760 1c2094e5
	cmn      r2, #1                   ; 0226A764 010072e3
	moveq    r0, #1                   ; 0226A768 0100a003
	popeq    {r4, pc}                 ; 0226A76C 1080bd08
	; ptr 0x022758E8
	ldr      r1, [pc, #0x44]          ; 0226A770 44109fe5
	add      r0, r4, #0x20            ; 0226A774 200084e2
	ldr      r1, [r1, r2, lsl #2]     ; 0226A778 021191e7
	blx      r1                       ; 0226A77C 31ff2fe1
	ldr      r1, [r4, #0x1c]          ; 0226A780 1c1094e5
	cmp      r1, r0                   ; 0226A784 000051e1
	movne    r1, #0                   ; 0226A788 0010a013
	strne    r0, [r4, #0x1c]          ; 0226A78C 1c008415
	strne    r1, [r4, #0x24]          ; 0226A790 24108415
	cmn      r0, #1                   ; 0226A794 010070e3
	bne      .loc_0226A7B4            ; 0226A798 0500001a
	ldr      r0, [r4, #0x20]          ; 0226A79C 200094e5
	cmp      r0, #0                   ; 0226A7A0 000050e3
	bne      .loc_0226A7AC            ; 0226A7A4 0000001a
	bl       Sub_0208C0BC             ; 0226A7A8 4386f8eb
.loc_0226A7AC:
	mov      r0, r4                   ; 0226A7AC 0400a0e1
	bl       TaskDelete               ; 0226A7B0 583af8eb
.loc_0226A7B4:
	mov      r0, #1                   ; 0226A7B4 0100a0e3
	pop      {r4, pc}                 ; 0226A7B8 1080bde8
	.word    0x022758E8          ; 0226A7BC


Sub_0226A7C0::
; Leaf function (calls nothing)
; arm at 0x0226A7C0, 0x48 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [r0]                 ; 0226A7C0 001090e5
	cmp      r1, #1                   ; 0226A7C4 010051e3
	bne      .loc_0226A7E4            ; 0226A7C8 0500001a
	mov      r2, #1                   ; 0226A7CC 0120a0e3
	mov      r1, #5                   ; 0226A7D0 0510a0e3
	str      r2, [r0, #0xc]           ; 0226A7D4 0c2080e5
	str      r1, [r0, #0x10]          ; 0226A7D8 101080e5
	mov      r0, #2                   ; 0226A7DC 0200a0e3
	bx       lr                       ; 0226A7E0 1eff2fe1
.loc_0226A7E4:
	cmp      r1, #2                   ; 0226A7E4 020051e3
	movne    r0, #1                   ; 0226A7E8 0100a013
	bxne     lr                       ; 0226A7EC 1eff2f11
	mov      r2, #0                   ; 0226A7F0 0020a0e3
	mov      r1, #6                   ; 0226A7F4 0610a0e3
	str      r2, [r0, #0xc]           ; 0226A7F8 0c2080e5
	str      r1, [r0, #0x10]          ; 0226A7FC 101080e5
	mov      r0, #2                   ; 0226A800 0200a0e3
	bx       lr                       ; 0226A804 1eff2fe1


Sub_0226A808::
; General logic (not yet identified)
; arm at 0x0226A808, 0x6C bytes
; calls: Sub_0226B3C0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226A808 10402de9
	mov      r4, r0                   ; 0226A80C 0040a0e1
	ldr      r0, [r4, #4]             ; 0226A810 040094e5
	cmp      r0, #0                   ; 0226A814 000050e3
	beq      .loc_0226A828            ; 0226A818 0200000a
	cmp      r0, #0x64                ; 0226A81C 640050e3
	beq      .loc_0226A844            ; 0226A820 0700000a
	b        .loc_0226A86C            ; 0226A824 100000ea
.loc_0226A828:
	add      r0, r4, #8               ; 0226A828 080084e2
	add      r1, r4, #0xc             ; 0226A82C 0c1084e2
	add      r2, r4, #0x10            ; 0226A830 102084e2
	bl       Sub_0226B3C0             ; 0226A834 e10200eb
	mov      r0, #0x64                ; 0226A838 6400a0e3
	str      r0, [r4, #4]             ; 0226A83C 040084e5
	b        .loc_0226A86C            ; 0226A840 090000ea
.loc_0226A844:
	ldr      r0, [r4, #8]             ; 0226A844 080094e5
	cmp      r0, #0                   ; 0226A848 000050e3
	beq      .loc_0226A86C            ; 0226A84C 0600000a
	cmp      r0, #1                   ; 0226A850 010050e3
	moveq    r0, #4                   ; 0226A854 0400a003
	popeq    {r4, pc}                 ; 0226A858 1080bd08
	cmp      r0, #2                   ; 0226A85C 020050e3
	mvnne    r0, #0                   ; 0226A860 0000e013
	moveq    r0, #2                   ; 0226A864 0200a003
	pop      {r4, pc}                 ; 0226A868 1080bde8
.loc_0226A86C:
	mov      r0, #1                   ; 0226A86C 0100a0e3
	pop      {r4, pc}                 ; 0226A870 1080bde8


Sub_0226A874::
; Contains a loop
; arm at 0x0226A874, 0xF0 bytes
; calls: Sub_0226C750, Sub_0226E320, Sub_0226A4FC
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0226A874 18402de9
	sub      sp, sp, #4               ; 0226A878 04d04de2
	mov      r4, r0                   ; 0226A87C 0040a0e1
	ldr      r0, [r4, #4]             ; 0226A880 040094e5
	cmp      r0, #0                   ; 0226A884 000050e3
	beq      .loc_0226A8A0            ; 0226A888 0400000a
	cmp      r0, #0x64                ; 0226A88C 640050e3
	beq      .loc_0226A90C            ; 0226A890 1d00000a
	cmp      r0, #0xc8                ; 0226A894 c80050e3
	beq      .loc_0226A944            ; 0226A898 2900000a
	b        .loc_0226A958            ; 0226A89C 2d0000ea
.loc_0226A8A0:
	bl       SoftResetForbid          ; 0226A8A0 6e87f8eb
	bl       Sub_0208C690             ; 0226A8A4 7987f8eb
	ldr      r1, [r4, #0xc]           ; 0226A8A8 0c1094e5
	cmp      r1, #0                   ; 0226A8AC 000051e3
	bne      .loc_0226A8D8            ; 0226A8B0 0800001a
	add      r0, r4, #0x6c            ; 0226A8B4 6c0084e2
	str      r0, [sp]                 ; 0226A8B8 00008de5
	ldr      r2, [r4, #0x10]          ; 0226A8BC 102094e5
	add      r0, r4, #8               ; 0226A8C0 080084e2
	add      r3, r4, #0x14            ; 0226A8C4 143084e2
	bl       Sub_0226C750             ; 0226A8C8 a00700eb
.loc_0226A8CC:
	mov      r0, #0x64                ; 0226A8CC 6400a0e3
	str      r0, [r4, #4]             ; 0226A8D0 040084e5
	b        .loc_0226A958            ; 0226A8D4 1f0000ea
.loc_0226A8D8:
	sub      r0, r1, #1               ; 0226A8D8 010041e2
	cmp      r0, #1                   ; 0226A8DC 010050e3
	bhi      .loc_0226A900            ; 0226A8E0 0600008a
	add      r0, r4, #0x6c            ; 0226A8E4 6c0084e2
	str      r0, [sp]                 ; 0226A8E8 00008de5
	ldr      r2, [r4, #0x10]          ; 0226A8EC 102094e5
	add      r0, r4, #8               ; 0226A8F0 080084e2
	add      r3, r4, #0x14            ; 0226A8F4 143084e2
	bl       Sub_0226E320             ; 0226A8F8 880e00eb
	b        .loc_0226A8CC            ; 0226A8FC f2ffffea
.loc_0226A900:
	add      sp, sp, #4               ; 0226A900 04d08de2
	mov      r0, #4                   ; 0226A904 0400a0e3
	pop      {r3, r4, pc}             ; 0226A908 1880bde8
.loc_0226A90C:
	ldr      r0, [r4, #8]             ; 0226A90C 080094e5
	cmp      r0, #0                   ; 0226A910 000050e3
	beq      .loc_0226A958            ; 0226A914 0f00000a
	cmp      r0, #2                   ; 0226A918 020050e3
	addeq    sp, sp, #4               ; 0226A91C 04d08d02
	moveq    r0, #4                   ; 0226A920 0400a003
	popeq    {r3, r4, pc}             ; 0226A924 1880bd08
	cmp      r0, #1                   ; 0226A928 010050e3
	moveq    r0, #0xc8                ; 0226A92C c800a003
	streq    r0, [r4, #4]             ; 0226A930 04008405
	beq      .loc_0226A958            ; 0226A934 0700000a
	add      sp, sp, #4               ; 0226A938 04d08de2
	mvn      r0, #0                   ; 0226A93C 0000e0e3
	pop      {r3, r4, pc}             ; 0226A940 1880bde8
.loc_0226A944:
	ldr      r0, [r4, #0xc]           ; 0226A944 0c0094e5
	ldr      r1, [r4, #0x10]          ; 0226A948 101094e5
	bl       Sub_0226A4FC             ; 0226A94C eafeffeb
	add      sp, sp, #4               ; 0226A950 04d08de2
	pop      {r3, r4, pc}             ; 0226A954 1880bde8
.loc_0226A958:
	mov      r0, #2                   ; 0226A958 0200a0e3
	add      sp, sp, #4               ; 0226A95C 04d08de2
	pop      {r3, r4, pc}             ; 0226A960 1880bde8


Sub_0226A964::
; Contains a loop
; arm at 0x0226A964, 0xE4 bytes
; calls: Sub_02266FA8, Sub_0226C880, Sub_0226E3D0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226A964 10402de9
	mov      r4, r0                   ; 0226A968 0040a0e1
	ldr      r0, [r4, #4]             ; 0226A96C 040094e5
	cmp      r0, #0                   ; 0226A970 000050e3
	beq      .loc_0226A984            ; 0226A974 0200000a
	cmp      r0, #0x64                ; 0226A978 640050e3
	beq      .loc_0226A9DC            ; 0226A97C 1600000a
	b        .loc_0226AA40            ; 0226A980 2e0000ea
.loc_0226A984:
	bl       Sub_02266FA8             ; 0226A984 87f1ffeb
	ldr      r1, [r4, #0xc]           ; 0226A988 0c1094e5
	mov      r2, #1                   ; 0226A98C 0120a0e3
	str      r0, [r4, #0xd0]          ; 0226A990 d00084e5
	str      r2, [r4, #8]             ; 0226A994 082084e5
	cmp      r1, #0                   ; 0226A998 000051e3
	bne      .loc_0226A9B8            ; 0226A99C 0500001a
	ldr      r2, [r4, #0x10]          ; 0226A9A0 102094e5
	add      r0, r4, #8               ; 0226A9A4 080084e2
	bl       Sub_0226C880             ; 0226A9A8 b40700eb
.loc_0226A9AC:
	mov      r0, #0x64                ; 0226A9AC 6400a0e3
	str      r0, [r4, #4]             ; 0226A9B0 040084e5
	b        .loc_0226AA40            ; 0226A9B4 210000ea
.loc_0226A9B8:
	sub      r0, r1, #1               ; 0226A9B8 010041e2
	cmp      r0, #1                   ; 0226A9BC 010050e3
	bhi      .loc_0226A9D4            ; 0226A9C0 0300008a
	ldr      r2, [r4, #0x10]          ; 0226A9C4 102094e5
	add      r0, r4, #8               ; 0226A9C8 080084e2
	bl       Sub_0226E3D0             ; 0226A9CC 7f0e00eb
	b        .loc_0226A9AC            ; 0226A9D0 f5ffffea
.loc_0226A9D4:
	mov      r0, #4                   ; 0226A9D4 0400a0e3
	pop      {r4, pc}                 ; 0226A9D8 1080bde8
.loc_0226A9DC:
	ldr      r0, [r4, #8]             ; 0226A9DC 080094e5
	cmp      r0, #0                   ; 0226A9E0 000050e3
	beq      .loc_0226AA40            ; 0226A9E4 1500000a
	bl       SoftResetAllow           ; 0226A9E8 1687f8eb
	bl       Sub_0208C678             ; 0226A9EC 2187f8eb
	ldr      r0, [r4, #8]             ; 0226A9F0 080094e5
	cmp      r0, #1                   ; 0226A9F4 010050e3
	bne      .loc_0226AA38            ; 0226A9F8 0e00001a
	ldr      r0, [r4, #0xd0]          ; 0226A9FC d00094e5
	cmp      r0, #0                   ; 0226AA00 000050e3
	bne      .loc_0226AA30            ; 0226AA04 0900001a
	ldr      r0, [r4, #0x10]          ; 0226AA08 100094e5
	cmp      r0, #1                   ; 0226AA0C 010050e3
	moveq    r0, #7                   ; 0226AA10 0700a003
	popeq    {r4, pc}                 ; 0226AA14 1080bd08
	cmp      r0, #4                   ; 0226AA18 040050e3
	moveq    r0, #0xa                 ; 0226AA1C 0a00a003
	popeq    {r4, pc}                 ; 0226AA20 1080bd08
	cmp      r0, #6                   ; 0226AA24 060050e3
	moveq    r0, #0xc                 ; 0226AA28 0c00a003
	popeq    {r4, pc}                 ; 0226AA2C 1080bd08
.loc_0226AA30:
	mov      r0, #4                   ; 0226AA30 0400a0e3
	pop      {r4, pc}                 ; 0226AA34 1080bde8
.loc_0226AA38:
	mov      r0, #4                   ; 0226AA38 0400a0e3
	pop      {r4, pc}                 ; 0226AA3C 1080bde8
.loc_0226AA40:
	mov      r0, #3                   ; 0226AA40 0300a0e3
	pop      {r4, pc}                 ; 0226AA44 1080bde8


Thunk_0226AA48::
; Thunk/veneer: forwards control to another routine
; arm at 0x0226AA48, 0x8 bytes
; called from 0 known site(s)
	.arm
	mvn      r0, #0                   ; 0226AA48 0000e0e3
	bx       lr                       ; 0226AA4C 1eff2fe1


Sub_0226AA50::
; General logic (not yet identified)
; arm at 0x0226AA50, 0x50 bytes
; calls: Sub_02266FA8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0226AA50 08402de9
	ldr      r1, [r0, #4]             ; 0226AA54 041090e5
	cmp      r1, #0                   ; 0226AA58 000051e3
	beq      .loc_0226AA6C            ; 0226AA5C 0200000a
	cmp      r1, #0x64                ; 0226AA60 640051e3
	beq      .loc_0226AA78            ; 0226AA64 0300000a
	b        .loc_0226AA98            ; 0226AA68 0a0000ea
.loc_0226AA6C:
	mov      r1, #0x64                ; 0226AA6C 6410a0e3
	str      r1, [r0, #4]             ; 0226AA70 041080e5
	b        .loc_0226AA98            ; 0226AA74 070000ea
.loc_0226AA78:
	bl       PadGetPressed            ; 0226AA78 503ef8eb
	tst      r0, #1                   ; 0226AA7C 010010e3
	movne    r0, #3                   ; 0226AA80 0300a013
	popne    {r3, pc}                 ; 0226AA84 0880bd18
	bl       Sub_02266FA8             ; 0226AA88 46f1ffeb
	cmp      r0, #0                   ; 0226AA8C 000050e3
	movne    r0, #3                   ; 0226AA90 0300a013
	popne    {r3, pc}                 ; 0226AA94 0880bd18
.loc_0226AA98:
	mov      r0, #0xd                 ; 0226AA98 0d00a0e3
	pop      {r3, pc}                 ; 0226AA9C 0880bde8


Sub_0226AAA0::
; General logic (not yet identified)
; arm at 0x0226AAA0, 0x4C bytes
; calls: Sub_0226FCB8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226AAA0 10402de9
	mov      r4, r0                   ; 0226AAA4 0040a0e1
	ldr      r0, [r4, #4]             ; 0226AAA8 040094e5
	cmp      r0, #0                   ; 0226AAAC 000050e3
	beq      .loc_0226AAC0            ; 0226AAB0 0200000a
	cmp      r0, #0x64                ; 0226AAB4 640050e3
	beq      .loc_0226AAD4            ; 0226AAB8 0500000a
	b        .loc_0226AAE4            ; 0226AABC 080000ea
.loc_0226AAC0:
	add      r0, r4, #8               ; 0226AAC0 080084e2
	bl       Sub_0226FCB8             ; 0226AAC4 7b1400eb
	mov      r0, #0x64                ; 0226AAC8 6400a0e3
	str      r0, [r4, #4]             ; 0226AACC 040084e5
	b        .loc_0226AAE4            ; 0226AAD0 030000ea
.loc_0226AAD4:
	ldr      r0, [r4, #8]             ; 0226AAD4 080094e5
	cmp      r0, #0                   ; 0226AAD8 000050e3
	movne    r0, #3                   ; 0226AADC 0300a013
	popne    {r4, pc}                 ; 0226AAE0 1080bd18
.loc_0226AAE4:
	mov      r0, #5                   ; 0226AAE4 0500a0e3
	pop      {r4, pc}                 ; 0226AAE8 1080bde8


Sub_0226AAEC::
; General logic (not yet identified)
; arm at 0x0226AAEC, 0xA4 bytes
; calls: Sub_02270144
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226AAEC 70402de9
	mov      r4, r0                   ; 0226AAF0 0040a0e1
	ldr      r0, [r4, #4]             ; 0226AAF4 040094e5
	cmp      r0, #0                   ; 0226AAF8 000050e3
	beq      .loc_0226AB0C            ; 0226AAFC 0200000a
	cmp      r0, #0x64                ; 0226AB00 640050e3
	beq      .loc_0226AB70            ; 0226AB04 1900000a
	b        .loc_0226AB80            ; 0226AB08 1c0000ea
.loc_0226AB0C:
	ldr      r0, [pc, #0x74]          ; 0226AB0C 74009fe5
	ldr      r1, [pc, #0x74]          ; 0226AB10 74109fe5
	ldr      r0, [r0]                 ; 0226AB14 000090e5
	mov      r2, #4                   ; 0226AB18 0420a0e3
	bl       HeapAlloc                ; 0226AB1C eaf6f6eb
	movs     r6, r0                   ; 0226AB20 0060b0e1
	beq      .loc_0226AB2C            ; 0226AB24 0000000a
	bl       AllocCountInc            ; 0226AB28 7a3df8eb
.loc_0226AB2C:
	mov      r5, #0                   ; 0226AB2C 0050a0e3
	ldr      r2, [pc, #0x54]          ; 0226AB30 54209fe5
	mov      r0, r6                   ; 0226AB34 0600a0e1
	mov      r1, r5                   ; 0226AB38 0510a0e1
	str      r6, [r4, #0xc4]          ; 0226AB3C c46084e5
	bl       MiCpuFill8               ; 0226AB40 1075f6eb
	ldr      r0, [r4, #0xc4]          ; 0226AB44 c40094e5
	str      r5, [r0]                 ; 0226AB48 005080e5
	bl       #0x223d0dc               ; 0226AB4C 6249ffeb
	ldr      r1, [r4, #0xc4]          ; 0226AB50 c41094e5
	str      r0, [r1]                 ; 0226AB54 000081e5
	ldr      r1, [r4, #0xc4]          ; 0226AB58 c41094e5
	add      r0, r4, #8               ; 0226AB5C 080084e2
	bl       Sub_02270144             ; 0226AB60 771500eb
	mov      r0, #0x64                ; 0226AB64 6400a0e3
	str      r0, [r4, #4]             ; 0226AB68 040084e5
	b        .loc_0226AB80            ; 0226AB6C 030000ea
.loc_0226AB70:
	ldr      r0, [r4, #8]             ; 0226AB70 080094e5
	cmp      r0, #0                   ; 0226AB74 000050e3
	movne    r0, #3                   ; 0226AB78 0300a013
	popne    {r4, r5, r6, pc}         ; 0226AB7C 7080bd18
.loc_0226AB80:
	mov      r0, #6                   ; 0226AB80 0600a0e3
	pop      {r4, r5, r6, pc}         ; 0226AB84 7080bde8
	.word    0x02173614          ; 0226AB88
	.word    0x00001620          ; 0226AB8C


Sub_0226AB90::
; Leaf function (calls nothing)
; arm at 0x0226AB90, 0x50 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226AB90 10402de9
	mov      r4, r0                   ; 0226AB94 0040a0e1
	ldr      r0, [r4, #4]             ; 0226AB98 040094e5
	cmp      r0, #0                   ; 0226AB9C 000050e3
	beq      .loc_0226ABB0            ; 0226ABA0 0200000a
	cmp      r0, #0x64                ; 0226ABA4 640050e3
	beq      .loc_0226ABC8            ; 0226ABA8 0600000a
	b        .loc_0226ABD8            ; 0226ABAC 090000ea
.loc_0226ABB0:
	ldr      r0, [r4, #0xc4]          ; 0226ABB0 c40094e5
	add      r0, r0, #4               ; 0226ABB4 040080e2
	bl       #0x223bc00               ; 0226ABB8 1044ffeb
	mov      r0, #0x64                ; 0226ABBC 6400a0e3
	str      r0, [r4, #4]             ; 0226ABC0 040084e5
	b        .loc_0226ABD8            ; 0226ABC4 030000ea
.loc_0226ABC8:
	bl       #0x223d0c0               ; 0226ABC8 3c49ffeb
	cmp      r0, #0                   ; 0226ABCC 000050e3
	movne    r0, #4                   ; 0226ABD0 0400a013
	popne    {r4, pc}                 ; 0226ABD4 1080bd18
.loc_0226ABD8:
	mov      r0, #7                   ; 0226ABD8 0700a0e3
	pop      {r4, pc}                 ; 0226ABDC 1080bde8


Sub_0226ABE0::
; General logic (not yet identified)
; arm at 0x0226ABE0, 0x4C bytes
; calls: Format_022702AC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226ABE0 10402de9
	mov      r4, r0                   ; 0226ABE4 0040a0e1
	ldr      r0, [r4, #4]             ; 0226ABE8 040094e5
	cmp      r0, #0                   ; 0226ABEC 000050e3
	beq      .loc_0226AC00            ; 0226ABF0 0200000a
	cmp      r0, #0x64                ; 0226ABF4 640050e3
	beq      .loc_0226AC14            ; 0226ABF8 0500000a
	b        .loc_0226AC24            ; 0226ABFC 080000ea
.loc_0226AC00:
	add      r0, r4, #8               ; 0226AC00 080084e2
	bl       Format_022702AC          ; 0226AC04 a81500eb
	mov      r0, #0x64                ; 0226AC08 6400a0e3
	str      r0, [r4, #4]             ; 0226AC0C 040084e5
	b        .loc_0226AC24            ; 0226AC10 030000ea
.loc_0226AC14:
	ldr      r0, [r4, #8]             ; 0226AC14 080094e5
	cmp      r0, #0                   ; 0226AC18 000050e3
	movne    r0, #3                   ; 0226AC1C 0300a013
	popne    {r4, pc}                 ; 0226AC20 1080bd18
.loc_0226AC24:
	mov      r0, #8                   ; 0226AC24 0800a0e3
	pop      {r4, pc}                 ; 0226AC28 1080bde8


Sub_0226AC2C::
; General logic (not yet identified)
; arm at 0x0226AC2C, 0x94 bytes
; calls: Format_022703E4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226AC2C 38402de9
	mov      r5, r0                   ; 0226AC30 0050a0e1
	ldr      r0, [r5, #4]             ; 0226AC34 040095e5
	cmp      r0, #0                   ; 0226AC38 000050e3
	beq      .loc_0226AC4C            ; 0226AC3C 0200000a
	cmp      r0, #0x64                ; 0226AC40 640050e3
	beq      .loc_0226ACA4            ; 0226AC44 1600000a
	b        .loc_0226ACB4            ; 0226AC48 190000ea
.loc_0226AC4C:
	ldr      r0, [r5, #0x10]          ; 0226AC4C 100095e5
	cmp      r0, #4                   ; 0226AC50 040050e3
	bne      .loc_0226AC8C            ; 0226AC54 0c00001a
	ldr      r0, [pc, #0x5c]          ; 0226AC58 5c009fe5
	mov      r1, #0xf4                ; 0226AC5C f410a0e3
	ldr      r0, [r0]                 ; 0226AC60 000090e5
	mov      r2, #4                   ; 0226AC64 0420a0e3
	bl       HeapAlloc                ; 0226AC68 97f6f6eb
	movs     r4, r0                   ; 0226AC6C 0040b0e1
	beq      .loc_0226AC78            ; 0226AC70 0000000a
	bl       AllocCountInc            ; 0226AC74 273df8eb
.loc_0226AC78:
	mov      r0, r4                   ; 0226AC78 0400a0e1
	mov      r1, #0                   ; 0226AC7C 0010a0e3
	mov      r2, #0xf4                ; 0226AC80 f420a0e3
	str      r4, [r5, #0xc8]          ; 0226AC84 c84085e5
	bl       MiCpuFill8               ; 0226AC88 be74f6eb
.loc_0226AC8C:
	ldr      r1, [r5, #0xc8]          ; 0226AC8C c81095e5
	add      r0, r5, #8               ; 0226AC90 080085e2
	bl       Format_022703E4          ; 0226AC94 d21500eb
	mov      r0, #0x64                ; 0226AC98 6400a0e3
	str      r0, [r5, #4]             ; 0226AC9C 040085e5
	b        .loc_0226ACB4            ; 0226ACA0 030000ea
.loc_0226ACA4:
	ldr      r0, [r5, #8]             ; 0226ACA4 080095e5
	cmp      r0, #0                   ; 0226ACA8 000050e3
	movne    r0, #3                   ; 0226ACAC 0300a013
	popne    {r3, r4, r5, pc}         ; 0226ACB0 3880bd18
.loc_0226ACB4:
	mov      r0, #9                   ; 0226ACB4 0900a0e3
	pop      {r3, r4, r5, pc}         ; 0226ACB8 3880bde8
	.word    0x02173614          ; 0226ACBC


Sub_0226ACC0::
; Leaf function (calls nothing)
; arm at 0x0226ACC0, 0x60 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226ACC0 10402de9
	mov      r4, r0                   ; 0226ACC4 0040a0e1
	ldr      r0, [r4, #4]             ; 0226ACC8 040094e5
	cmp      r0, #0                   ; 0226ACCC 000050e3
	beq      .loc_0226ACE0            ; 0226ACD0 0200000a
	cmp      r0, #0x64                ; 0226ACD4 640050e3
	beq      .loc_0226AD08            ; 0226ACD8 0a00000a
	b        .loc_0226AD18            ; 0226ACDC 0d0000ea
.loc_0226ACE0:
	ldr      r0, [r4, #0xc8]          ; 0226ACE0 c80094e5
	ldr      r1, [r0, #0xf0]          ; 0226ACE4 f01090e5
	cmp      r1, #0                   ; 0226ACE8 000051e3
	moveq    r0, #4                   ; 0226ACEC 0400a003
	popeq    {r4, pc}                 ; 0226ACF0 1080bd08
	add      r1, r0, #0x78            ; 0226ACF4 781080e2
	bl       Sub_021035AC             ; 0226ACF8 2b62faeb
	mov      r0, #0x64                ; 0226ACFC 6400a0e3
	str      r0, [r4, #4]             ; 0226AD00 040084e5
	b        .loc_0226AD18            ; 0226AD04 030000ea
.loc_0226AD08:
	bl       Sub_02103600             ; 0226AD08 3c62faeb
	cmp      r0, #0                   ; 0226AD0C 000050e3
	movne    r0, #4                   ; 0226AD10 0400a013
	popne    {r4, pc}                 ; 0226AD14 1080bd18
.loc_0226AD18:
	mov      r0, #0xa                 ; 0226AD18 0a00a0e3
	pop      {r4, pc}                 ; 0226AD1C 1080bde8


Sub_0226AD20::
; General logic (not yet identified)
; arm at 0x0226AD20, 0x88 bytes
; calls: Sub_02273688
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226AD20 38402de9
	mov      r5, r0                   ; 0226AD24 0050a0e1
	ldr      r0, [r5, #4]             ; 0226AD28 040095e5
	cmp      r0, #0                   ; 0226AD2C 000050e3
	beq      .loc_0226AD40            ; 0226AD30 0200000a
	cmp      r0, #0x64                ; 0226AD34 640050e3
	beq      .loc_0226AD8C            ; 0226AD38 1300000a
	b        .loc_0226AD9C            ; 0226AD3C 160000ea
.loc_0226AD40:
	ldr      r0, [pc, #0x5c]          ; 0226AD40 5c009fe5
	mov      r1, #0x1c                ; 0226AD44 1c10a0e3
	ldr      r0, [r0]                 ; 0226AD48 000090e5
	mov      r2, #4                   ; 0226AD4C 0420a0e3
	bl       HeapAlloc                ; 0226AD50 5df6f6eb
	movs     r4, r0                   ; 0226AD54 0040b0e1
	beq      .loc_0226AD60            ; 0226AD58 0000000a
	bl       AllocCountInc            ; 0226AD5C ed3cf8eb
.loc_0226AD60:
	mov      r0, r4                   ; 0226AD60 0400a0e1
	str      r4, [r5, #0xcc]          ; 0226AD64 cc4085e5
	mov      r1, #0                   ; 0226AD68 0010a0e3
	mov      r2, #0x1c                ; 0226AD6C 1c20a0e3
	bl       MiCpuFill8               ; 0226AD70 8474f6eb
	ldr      r1, [r5, #0xcc]          ; 0226AD74 cc1095e5
	add      r0, r5, #8               ; 0226AD78 080085e2
	bl       Sub_02273688             ; 0226AD7C 412200eb
	mov      r0, #0x64                ; 0226AD80 6400a0e3
	str      r0, [r5, #4]             ; 0226AD84 040085e5
	b        .loc_0226AD9C            ; 0226AD88 030000ea
.loc_0226AD8C:
	ldr      r0, [r5, #8]             ; 0226AD8C 080095e5
	cmp      r0, #0                   ; 0226AD90 000050e3
	movne    r0, #3                   ; 0226AD94 0300a013
	popne    {r3, r4, r5, pc}         ; 0226AD98 3880bd18
.loc_0226AD9C:
	mov      r0, #0xb                 ; 0226AD9C 0b00a0e3
	pop      {r3, r4, r5, pc}         ; 0226ADA0 3880bde8
	.word    0x02173614          ; 0226ADA4


Sub_0226ADA8::
; General logic (not yet identified)
; arm at 0x0226ADA8, 0x50 bytes
; calls: Sub_02273B8C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226ADA8 10402de9
	mov      r4, r0                   ; 0226ADAC 0040a0e1
	ldr      r0, [r4, #4]             ; 0226ADB0 040094e5
	cmp      r0, #0                   ; 0226ADB4 000050e3
	beq      .loc_0226ADC8            ; 0226ADB8 0200000a
	cmp      r0, #0x64                ; 0226ADBC 640050e3
	beq      .loc_0226ADE0            ; 0226ADC0 0600000a
	b        .loc_0226ADF0            ; 0226ADC4 090000ea
.loc_0226ADC8:
	ldr      r1, [r4, #0xcc]          ; 0226ADC8 cc1094e5
	add      r0, r4, #8               ; 0226ADCC 080084e2
	bl       Sub_02273B8C             ; 0226ADD0 6d2300eb
	mov      r0, #0x64                ; 0226ADD4 6400a0e3
	str      r0, [r4, #4]             ; 0226ADD8 040084e5
	b        .loc_0226ADF0            ; 0226ADDC 030000ea
.loc_0226ADE0:
	ldr      r0, [r4, #8]             ; 0226ADE0 080094e5
	cmp      r0, #0                   ; 0226ADE4 000050e3
	movne    r0, #4                   ; 0226ADE8 0400a013
	popne    {r4, pc}                 ; 0226ADEC 1080bd18
.loc_0226ADF0:
	mov      r0, #0xc                 ; 0226ADF0 0c00a0e3
	pop      {r4, pc}                 ; 0226ADF4 1080bde8


Sub_0226ADF8::
; Leaf function (calls nothing)
; arm at 0x0226ADF8, 0x4C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0226ADF8 08402de9
	ldr      r0, [pc, #0x38]          ; 0226ADFC 38009fe5
	ldr      r0, [r0]                 ; 0226AE00 000090e5
	cmp      r0, #0                   ; 0226AE04 000050e3
	bne      .loc_0226AE28            ; 0226AE08 0600001a
	bl       MsgAllocSlot             ; 0226AE0C edeaf8eb
	; ptr 0x02275920
	ldr      ip, [pc, #0x28]          ; 0226AE10 28c09fe5
	mov      r1, #1                   ; 0226AE14 0110a0e3
	mov      r2, #0xa                 ; 0226AE18 0a20a0e3
	mov      r3, #0                   ; 0226AE1C 0030a0e3
	str      r0, [ip]                 ; 0226AE20 00008ce5
	bl       MsgLoadPack              ; 0226AE24 0beaf8eb
.loc_0226AE28:
	ldr      r0, [pc, #0xc]           ; 0226AE28 0c009fe5
	ldr      r1, [r0]                 ; 0226AE2C 001090e5
	add      r1, r1, #1               ; 0226AE30 011081e2
	str      r1, [r0]                 ; 0226AE34 001080e5
	pop      {r3, pc}                 ; 0226AE38 0880bde8
	.word    0x0227835C          ; 0226AE3C
	.word    0x02275920          ; 0226AE40


Sub_0226AE44::
; Leaf function (calls nothing)
; arm at 0x0226AE44, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0226AE44 10402de9
	ldr      r0, [pc, #0x24]          ; 0226AE48 24009fe5
	ldr      r1, [r0]                 ; 0226AE4C 001090e5
	subs     r1, r1, #1               ; 0226AE50 011051e2
	str      r1, [r0]                 ; 0226AE54 001080e5
	popne    {r4, pc}                 ; 0226AE58 1080bd18
	; ptr 0x02275920
	ldr      r4, [pc, #0x14]          ; 0226AE5C 14409fe5
	ldr      r0, [r4]                 ; 0226AE60 000094e5
	bl       MsgFreeSlot              ; 0226AE64 6beaf8eb
	mvn      r0, #0                   ; 0226AE68 0000e0e3
	str      r0, [r4]                 ; 0226AE6C 000084e5
	pop      {r4, pc}                 ; 0226AE70 1080bde8
	.word    0x0227835C          ; 0226AE74
	.word    0x02275920          ; 0226AE78


Sub_0226AE7C::
; Leaf function (calls nothing)
; arm at 0x0226AE7C, 0x48 bytes
; called from 20 known site(s)
	.arm
	push     {r3, lr}                 ; 0226AE7C 08402de9
	ldr      r2, [pc, #0x34]          ; 0226AE80 34209fe5
	mov      r1, r0                   ; 0226AE84 0010a0e1
	ldr      r0, [r2]                 ; 0226AE88 000092e5
	cmp      r0, #0                   ; 0226AE8C 000050e3
	beq      .loc_0226AEA8            ; 0226AE90 0400000a
	; ptr 0x02275920
	ldr      r0, [pc, #0x24]          ; 0226AE94 24009fe5
	ldr      r0, [r0]                 ; 0226AE98 000090e5
	cmp      r0, #0                   ; 0226AE9C 000050e3
	cmpge    r1, #0                   ; 0226AEA0 000051a3
	bge      .loc_0226AEB4            ; 0226AEA4 020000aa
.loc_0226AEA8:
	mov      r0, #0                   ; 0226AEA8 0000a0e3
	bl       MsgGetStringBank7        ; 0226AEAC 706dfaeb
	pop      {r3, pc}                 ; 0226AEB0 0880bde8
.loc_0226AEB4:
	bl       MsgGetString             ; 0226AEB4 6ceaf8eb
	pop      {r3, pc}                 ; 0226AEB8 0880bde8
	.word    0x0227835C          ; 0226AEBC
	.word    0x02275920          ; 0226AEC0


Sub_0226AEC4::
; Leaf function (calls nothing)
; arm at 0x0226AEC4, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0226AEC4 08402de9
	bl       SoundFreeLoaded          ; 0226AEC8 1084f8eb
	mov      r0, #0x1b                ; 0226AECC 1b00a0e3
	bl       SoundMark                ; 0226AED0 ec83f8eb
	bl       SoundLoadMarked          ; 0226AED4 f683f8eb
	pop      {r3, pc}                 ; 0226AED8 0880bde8


Thunk_0226AEDC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0226AEDC, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0226AEDC 00c09fe5
	bx       ip                       ; 0226AEE0 1cff2fe1
	.word    0x0208BF10          ; 0226AEE4


Sub_0226AEE8::
; Leaf function (calls nothing)
; arm at 0x0226AEE8, 0x20 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0                   ; 0226AEE8 000050e3
	moveq    r0, #0x380               ; 0226AEEC 0e0da003
	bxeq     lr                       ; 0226AEF0 1eff2f01
	cmp      r0, #1                   ; 0226AEF4 010050e3
	ldreq    r0, [pc, #4]             ; 0226AEF8 04009f05
	movne    r0, #0x200               ; 0226AEFC 020ca013
	bx       lr                       ; 0226AF00 1eff2fe1
	.word    0x00003160          ; 0226AF04


NetSub_0226AF08::
; General logic (not yet identified)
; arm at 0x0226AF08, 0xB0 bytes
; calls: Sub_02266B00
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226AF08 70402de9
	sub      sp, sp, #0x20            ; 0226AF0C 20d04de2
	mov      r6, r0                   ; 0226AF10 0060a0e1
	bl       GetPlayerNamePtr         ; 0226AF14 df0af9eb
	mov      r5, #0                   ; 0226AF18 0050a0e3
	mov      r4, r0                   ; 0226AF1C 0040a0e1
	mov      r0, r6                   ; 0226AF20 0600a0e1
	mov      r1, r5                   ; 0226AF24 0510a0e1
	mov      r2, #0x58                ; 0226AF28 5820a0e3
	bl       MiCpuFill8               ; 0226AF2C 1574f6eb
	bl       Sub_020ADAAC             ; 0226AF30 dd0af9eb
	str      r0, [r6]                 ; 0226AF34 000086e5
	add      r0, r6, #6               ; 0226AF38 060086e2
	mov      r1, #8                   ; 0226AF3C 0810a0e3
	mov      r2, r4                   ; 0226AF40 0420a0e1
	bl       Sub_02266B00             ; 0226AF44 edeeffeb
	mov      r1, r4                   ; 0226AF48 0410a0e1
	add      r4, sp, #0               ; 0226AF4C 00408de2
	strh     r0, [r6, #4]             ; 0226AF50 b400c6e1
	mov      r0, r5                   ; 0226AF54 0500a0e1
	mov      r3, #0x10                ; 0226AF58 1030a0e3
	mov      r2, r4                   ; 0226AF5C 0420a0e1
	bl       Sub_020E9B74             ; 0226AF60 03fbf9eb
	mov      r0, r5                   ; 0226AF64 0500a0e1
	mov      r1, r5                   ; 0226AF68 0510a0e1
	mov      r2, r5                   ; 0226AF6C 0520a0e1
	bl       PlayTimeGet              ; 0226AF70 d708f9eb
	str      r0, [sp, #0x10]          ; 0226AF74 10008de5
	bl       TamerPointsGet           ; 0226AF78 410af9eb
	str      r0, [sp, #0x14]          ; 0226AF7C 14008de5
	bl       TamerRankGet             ; 0226AF80 6a0af9eb
	strh     r0, [sp, #0x18]          ; 0226AF84 b801cde1
	bl       Sub_020AF10C             ; 0226AF88 5f10f9eb
	strh     r0, [sp, #0x1a]          ; 0226AF8C ba01cde1
	bl       Sub_020AF0CC             ; 0226AF90 4d10f9eb
	strh     r0, [sp, #0x1c]          ; 0226AF94 bc01cde1
	bl       Sub_020AF0EC             ; 0226AF98 5310f9eb
	strh     r0, [sp, #0x1e]          ; 0226AF9C be01cde1
	add      r1, r6, #0x18            ; 0226AFA0 181086e2
	mov      r0, r4                   ; 0226AFA4 0400a0e1
	mov      r2, #0x20                ; 0226AFA8 2020a0e3
	bl       MiCpuCopy8               ; 0226AFAC 5374f6eb
	add      sp, sp, #0x20            ; 0226AFB0 20d08de2
	pop      {r4, r5, r6, pc}         ; 0226AFB4 7080bde8


NetSub_0226AFB8::
; General logic (not yet identified)
; arm at 0x0226AFB8, 0x18 bytes
; calls: NetSub_0226A5CC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0226AFB8 08402de9
	bl       NetSub_0226A5CC          ; 0226AFBC 82fdffeb
	cmp      r0, #0                   ; 0226AFC0 000050e3
	addne    r0, r0, #0x18            ; 0226AFC4 18008012
	moveq    r0, #0                   ; 0226AFC8 0000a003
	pop      {r3, pc}                 ; 0226AFCC 0880bde8


Sub_0226AFD0::
; General logic (not yet identified)
; arm at 0x0226AFD0, 0x18 bytes
; calls: Sub_0226A5F4
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0226AFD0 08402de9
	bl       Sub_0226A5F4             ; 0226AFD4 86fdffeb
	cmp      r0, #0                   ; 0226AFD8 000050e3
	addne    r0, r0, #0x18            ; 0226AFDC 18008012
	moveq    r0, #0                   ; 0226AFE0 0000a003
	pop      {r3, pc}                 ; 0226AFE4 0880bde8


Sub_0226AFE8::
; Leaf function (calls nothing)
; arm at 0x0226AFE8, 0xB0 bytes
; called from 4 known site(s)
	.arm
	cmp      r0, #0                   ; 0226AFE8 000050e3
	mvn      r2, #0                   ; 0226AFEC 0020e0e3
	bne      .loc_0226B050            ; 0226AFF0 1600001a
	add      r2, r1, #1               ; 0226AFF4 012081e2
	cmp      r2, #5                   ; 0226AFF8 050052e3
	addls    pc, pc, r2, lsl #2       ; 0226AFFC 02f18f90
	b        .loc_0226B01C            ; 0226B000 050000ea
.loc_0226B004:
	b        .loc_0226B024            ; 0226B004 060000ea
.loc_0226B008:
	b        .loc_0226B02C            ; 0226B008 070000ea
.loc_0226B00C:
	b        .loc_0226B034            ; 0226B00C 080000ea
.loc_0226B010:
	b        .loc_0226B03C            ; 0226B010 090000ea
.loc_0226B014:
	b        .loc_0226B044            ; 0226B014 0a0000ea
.loc_0226B018:
	b        .loc_0226B04C            ; 0226B018 0b0000ea
.loc_0226B01C:
	mvn      r2, #0                   ; 0226B01C 0020e0e3
	b        .loc_0226B050            ; 0226B020 0a0000ea
.loc_0226B024:
	mov      r2, #0                   ; 0226B024 0020a0e3
	b        .loc_0226B050            ; 0226B028 080000ea
.loc_0226B02C:
	mov      r2, #4                   ; 0226B02C 0420a0e3
	b        .loc_0226B050            ; 0226B030 060000ea
.loc_0226B034:
	mov      r2, #6                   ; 0226B034 0620a0e3
	b        .loc_0226B050            ; 0226B038 040000ea
.loc_0226B03C:
	mov      r2, #8                   ; 0226B03C 0820a0e3
	b        .loc_0226B050            ; 0226B040 020000ea
.loc_0226B044:
	mov      r2, #0xa                 ; 0226B044 0a20a0e3
	b        .loc_0226B050            ; 0226B048 000000ea
.loc_0226B04C:
	mov      r2, #0xc                 ; 0226B04C 0c20a0e3
.loc_0226B050:
	cmp      r0, #1                   ; 0226B050 010050e3
	bne      .loc_0226B070            ; 0226B054 0500001a
	cmn      r1, #1                   ; 0226B058 010071e3
	moveq    r2, #2                   ; 0226B05C 0220a003
	cmp      r1, #0                   ; 0226B060 000051e3
	moveq    r2, #0xe                 ; 0226B064 0e20a003
	cmp      r1, #1                   ; 0226B068 010051e3
	moveq    r2, #0x10                ; 0226B06C 1020a003
.loc_0226B070:
	cmp      r0, #2                   ; 0226B070 020050e3
	bne      .loc_0226B090            ; 0226B074 0500001a
	cmn      r1, #1                   ; 0226B078 010071e3
	moveq    r2, #2                   ; 0226B07C 0220a003
	cmp      r1, #0                   ; 0226B080 000051e3
	moveq    r2, #0x18                ; 0226B084 1820a003
	cmp      r1, #1                   ; 0226B088 010051e3
	moveq    r2, #0x12                ; 0226B08C 1220a003
.loc_0226B090:
	mov      r0, r2                   ; 0226B090 0200a0e1
	bx       lr                       ; 0226B094 1eff2fe1


Sub_0226B098::
; Leaf function (calls nothing)
; arm at 0x0226B098, 0x80 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0226B098 10402de9
	mov      r4, r0                   ; 0226B09C 0040a0e1
	bl       DigimonUidValid          ; 0226B0A0 780bf9eb
	cmp      r0, #0                   ; 0226B0A4 000050e3
	moveq    r0, #0                   ; 0226B0A8 0000a003
	popeq    {r4, pc}                 ; 0226B0AC 1080bd08
	ldr      r0, [r4, #0x24]          ; 0226B0B0 240094e5
	tst      r0, #0x200               ; 0226B0B4 020c10e3
	moveq    r0, #0                   ; 0226B0B8 0000a003
	popeq    {r4, pc}                 ; 0226B0BC 1080bd08
	ldrsh    r0, [r4, #0xc]           ; 0226B0C0 fc00d4e1
	bl       SpeciesGetInfo           ; 0226B0C4 c305f9eb
	cmp      r0, #0                   ; 0226B0C8 000050e3
	moveq    r0, #0                   ; 0226B0CC 0000a003
	popeq    {r4, pc}                 ; 0226B0D0 1080bd08
	ldr      r0, [r0, #4]             ; 0226B0D4 040090e5
	cmp      r0, #0                   ; 0226B0D8 000050e3
	moveq    r0, #0                   ; 0226B0DC 0000a003
	popeq    {r4, pc}                 ; 0226B0E0 1080bd08
	ldrsh    r0, [r0, #0xe]           ; 0226B0E4 fe00d0e1
	cmp      r0, #0                   ; 0226B0E8 000050e3
	movlt    r0, #0                   ; 0226B0EC 0000a0b3
	poplt    {r4, pc}                 ; 0226B0F0 1080bdb8
	bl       MsgGetStringBank7        ; 0226B0F4 de6cfaeb
	movs     r1, r0                   ; 0226B0F8 0010b0e1
	mov      r0, #0                   ; 0226B0FC 0000a0e3
	popeq    {r4, pc}                 ; 0226B100 1080bd08
	add      r2, r4, #0xe             ; 0226B104 0e2084e2
	mov      r3, #0x10                ; 0226B108 1030a0e3
	bl       Sub_020E9B74             ; 0226B10C 98faf9eb
	mov      r0, #1                   ; 0226B110 0100a0e3
	pop      {r4, pc}                 ; 0226B114 1080bde8


Sub_0226B118::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0226B118, 0xE0 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0226B118 08402de9
	mvn      lr, #0                   ; 0226B11C 00e0e0e3
	mov      ip, lr                   ; 0226B120 0ec0a0e1
	cmp      r0, #0                   ; 0226B124 000050e3
	bne      .loc_0226B180            ; 0226B128 1400001a
	add      ip, r1, #1               ; 0226B12C 01c081e2
	cmp      ip, #4                   ; 0226B130 04005ce3
	mov      lr, #0                   ; 0226B134 00e0a0e3
	addls    pc, pc, ip, lsl #2       ; 0226B138 0cf18f90
	b        .loc_0226B154            ; 0226B13C 040000ea
.loc_0226B140:
	b        .loc_0226B154            ; 0226B140 030000ea
.loc_0226B144:
	b        .loc_0226B15C            ; 0226B144 040000ea
.loc_0226B148:
	b        .loc_0226B164            ; 0226B148 050000ea
.loc_0226B14C:
	b        .loc_0226B16C            ; 0226B14C 060000ea
.loc_0226B150:
	b        .loc_0226B174            ; 0226B150 070000ea
.loc_0226B154:
	mvn      ip, #0                   ; 0226B154 00c0e0e3
	b        .loc_0226B180            ; 0226B158 080000ea
.loc_0226B15C:
	mov      ip, lr                   ; 0226B15C 0ec0a0e1
	b        .loc_0226B180            ; 0226B160 060000ea
.loc_0226B164:
	mov      ip, #1                   ; 0226B164 01c0a0e3
	b        .loc_0226B180            ; 0226B168 040000ea
.loc_0226B16C:
	mov      ip, #2                   ; 0226B16C 02c0a0e3
	b        .loc_0226B180            ; 0226B170 020000ea
.loc_0226B174:
	mov      ip, #4                   ; 0226B174 04c0a0e3
	cmp      r2, #0                   ; 0226B178 000052e3
	moveq    ip, #3                   ; 0226B17C 03c0a003
.loc_0226B180:
	cmp      r0, #1                   ; 0226B180 010050e3
	bne      .loc_0226B1E0            ; 0226B184 1500001a
	add      r0, r1, #1               ; 0226B188 010081e2
	cmp      r0, #4                   ; 0226B18C 040050e3
	addls    pc, pc, r0, lsl #2       ; 0226B190 00f18f90
	b        .loc_0226B1AC            ; 0226B194 040000ea
.loc_0226B198:
	b        .loc_0226B1AC            ; 0226B198 030000ea
.loc_0226B19C:
	b        .loc_0226B1B8            ; 0226B19C 050000ea
.loc_0226B1A0:
	b        .loc_0226B1C4            ; 0226B1A0 070000ea
.loc_0226B1A4:
	b        .loc_0226B1CC            ; 0226B1A4 080000ea
.loc_0226B1A8:
	b        .loc_0226B1D8            ; 0226B1A8 0a0000ea
.loc_0226B1AC:
	mov      lr, #1                   ; 0226B1AC 01e0a0e3
	sub      ip, lr, #2               ; 0226B1B0 02c04ee2
	b        .loc_0226B1E0            ; 0226B1B4 090000ea
.loc_0226B1B8:
	mov      lr, #1                   ; 0226B1B8 01e0a0e3
.loc_0226B1BC:
	mov      ip, #0                   ; 0226B1BC 00c0a0e3
	b        .loc_0226B1E0            ; 0226B1C0 060000ea
.loc_0226B1C4:
	mov      lr, #2                   ; 0226B1C4 02e0a0e3
	b        .loc_0226B1BC            ; 0226B1C8 fbffffea
.loc_0226B1CC:
	mov      lr, #1                   ; 0226B1CC 01e0a0e3
	mov      ip, lr                   ; 0226B1D0 0ec0a0e1
	b        .loc_0226B1E0            ; 0226B1D4 010000ea
.loc_0226B1D8:
	mov      lr, #2                   ; 0226B1D8 02e0a0e3
	mov      ip, #1                   ; 0226B1DC 01c0a0e3
.loc_0226B1E0:
	ldr      r0, [sp, #8]             ; 0226B1E0 08009de5
	cmp      r3, #0                   ; 0226B1E4 000053e3
	strne    lr, [r3]                 ; 0226B1E8 00e08315
	cmp      r0, #0                   ; 0226B1EC 000050e3
	strne    ip, [r0]                 ; 0226B1F0 00c08015
	pop      {r3, pc}                 ; 0226B1F4 0880bde8


Sub_0226B1F8::
; General logic (not yet identified)
; arm at 0x0226B1F8, 0x2C bytes
; calls: Sub_0226B118, Sub_0226AFE8
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0226B1F8 00402de9
	sub      sp, sp, #0xc             ; 0226B1FC 0cd04de2
	add      ip, sp, #4               ; 0226B200 04c08de2
	add      r3, sp, #8               ; 0226B204 08308de2
	str      ip, [sp]                 ; 0226B208 00c08de5
	bl       Sub_0226B118             ; 0226B20C c1ffffeb
	ldr      r0, [sp, #8]             ; 0226B210 08009de5
	ldr      r1, [sp, #4]             ; 0226B214 04109de5
	bl       Sub_0226AFE8             ; 0226B218 72ffffeb
	add      sp, sp, #0xc             ; 0226B21C 0cd08de2
	ldm      sp!, {pc}                ; 0226B220 0080bde8


Sub_0226B224::
; General logic (not yet identified)
; arm at 0x0226B224, 0x3C bytes
; calls: Sub_0226AE7C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0226B224 10402de9
	mov      r4, r0                   ; 0226B228 0040a0e1
	mov      r0, r1                   ; 0226B22C 0100a0e1
	mov      r1, #1                   ; 0226B230 0110a0e3
	bl       Sub_020E0180             ; 0226B234 d1d3f9eb
	cmp      r0, #0                   ; 0226B238 000050e3
	bge      .loc_0226B24C            ; 0226B23C 020000aa
	mov      r0, r4                   ; 0226B240 0400a0e1
	bl       Sub_02110BA0             ; 0226B244 5596faeb
	pop      {r4, pc}                 ; 0226B248 1080bde8
.loc_0226B24C:
	bl       Sub_0226AE7C             ; 0226B24C 0affffeb
	mov      r1, r0                   ; 0226B250 0010a0e1
	mov      r0, r4                   ; 0226B254 0400a0e1
	bl       Sub_02110BBC             ; 0226B258 5796faeb
	pop      {r4, pc}                 ; 0226B25C 1080bde8


Sub_0226B260::
; General logic (not yet identified)
; arm at 0x0226B260, 0x160 bytes
; calls: Sub_0226AE7C, Memcpy_022665EC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226B260 70402de9
	movs     r6, r0                   ; 0226B264 0060b0e1
	mov      r5, r1                   ; 0226B268 0150a0e1
	mov      r4, r2                   ; 0226B26C 0240a0e1
	bne      .loc_0226B32C            ; 0226B270 2d00001a
	cmn      r5, #1                   ; 0226B274 010075e3
	moveq    r0, #0                   ; 0226B278 0000a003
	popeq    {r4, r5, r6, pc}         ; 0226B27C 7080bd08
	cmp      r5, #1                   ; 0226B280 010055e3
	bne      .loc_0226B2C8            ; 0226B284 0f00001a
	bl       #0x223d90c               ; 0226B288 9f49ffeb
	cmp      r0, #1                   ; 0226B28C 010050e3
	bne      .loc_0226B2A0            ; 0226B290 0200001a
	mov      r0, #0x63                ; 0226B294 6300a0e3
	bl       Sub_0226AE7C             ; 0226B298 f7feffeb
	pop      {r4, r5, r6, pc}         ; 0226B29C 7080bde8
.loc_0226B2A0:
	cmp      r0, #3                   ; 0226B2A0 030050e3
	bne      .loc_0226B2B4            ; 0226B2A4 0200001a
	mov      r0, #0x65                ; 0226B2A8 6500a0e3
	bl       Sub_0226AE7C             ; 0226B2AC f2feffeb
	pop      {r4, r5, r6, pc}         ; 0226B2B0 7080bde8
.loc_0226B2B4:
	cmp      r0, #2                   ; 0226B2B4 020050e3
	bne      .loc_0226B2C8            ; 0226B2B8 0200001a
	mov      r0, #0x64                ; 0226B2BC 6400a0e3
	bl       Sub_0226AE7C             ; 0226B2C0 edfeffeb
	pop      {r4, r5, r6, pc}         ; 0226B2C4 7080bde8
.loc_0226B2C8:
	cmp      r5, #2                   ; 0226B2C8 020055e3
	bne      .loc_0226B2E8            ; 0226B2CC 0500001a
	bl       Sub_020AE544             ; 0226B2D0 9b0cf9eb
	cmp      r0, #1                   ; 0226B2D4 010050e3
	bne      .loc_0226B2E8            ; 0226B2D8 0200001a
	mov      r0, #0x66                ; 0226B2DC 6600a0e3
	bl       Sub_0226AE7C             ; 0226B2E0 e5feffeb
	pop      {r4, r5, r6, pc}         ; 0226B2E4 7080bde8
.loc_0226B2E8:
	cmp      r5, #3                   ; 0226B2E8 030055e3
	bne      .loc_0226B32C            ; 0226B2EC 0e00001a
	cmp      r4, #0                   ; 0226B2F0 000054e3
	beq      .loc_0226B300            ; 0226B2F4 0100000a
	bl       Sub_020AE62C             ; 0226B2F8 cb0cf9eb
	b        .loc_0226B32C            ; 0226B2FC 0a0000ea
.loc_0226B300:
	bl       Sub_020AE5AC             ; 0226B300 a90cf9eb
	cmp      r0, #2                   ; 0226B304 020050e3
	bne      .loc_0226B318            ; 0226B308 0200001a
	mov      r0, #0x68                ; 0226B30C 6800a0e3
	bl       Sub_0226AE7C             ; 0226B310 d9feffeb
	pop      {r4, r5, r6, pc}         ; 0226B314 7080bde8
.loc_0226B318:
	cmp      r0, #3                   ; 0226B318 030050e3
	bne      .loc_0226B32C            ; 0226B31C 0200001a
	mov      r0, #0x67                ; 0226B320 6700a0e3
	bl       Sub_0226AE7C             ; 0226B324 d4feffeb
	pop      {r4, r5, r6, pc}         ; 0226B328 7080bde8
.loc_0226B32C:
	cmp      r6, #1                   ; 0226B32C 010056e3
	bne      .loc_0226B3B8            ; 0226B330 2000001a
	cmn      r5, #1                   ; 0226B334 010075e3
	moveq    r0, #0                   ; 0226B338 0000a003
	popeq    {r4, r5, r6, pc}         ; 0226B33C 7080bd08
	cmp      r5, #0                   ; 0226B340 000055e3
	beq      .loc_0226B350            ; 0226B344 0100000a
	cmp      r5, #2                   ; 0226B348 020055e3
	bne      .loc_0226B36C            ; 0226B34C 0600001a
.loc_0226B350:
	bl       Sub_020AD398             ; 0226B350 1008f9eb
	bl       Memcpy_022665EC          ; 0226B354 a4ecffeb
	cmp      r0, #0                   ; 0226B358 000050e3
	bne      .loc_0226B36C            ; 0226B35C 0200001a
	mov      r0, #0x62                ; 0226B360 6200a0e3
	bl       Sub_0226AE7C             ; 0226B364 c4feffeb
	pop      {r4, r5, r6, pc}         ; 0226B368 7080bde8
.loc_0226B36C:
	sub      r0, r5, #2               ; 0226B36C 020045e2
	cmp      r0, #1                   ; 0226B370 010050e3
	bhi      .loc_0226B3B8            ; 0226B374 0f00008a
	bl       #0x223d90c               ; 0226B378 6349ffeb
	cmp      r0, #1                   ; 0226B37C 010050e3
	bne      .loc_0226B390            ; 0226B380 0200001a
	mov      r0, #0x63                ; 0226B384 6300a0e3
	bl       Sub_0226AE7C             ; 0226B388 bbfeffeb
	pop      {r4, r5, r6, pc}         ; 0226B38C 7080bde8
.loc_0226B390:
	cmp      r0, #3                   ; 0226B390 030050e3
	bne      .loc_0226B3A4            ; 0226B394 0200001a
	mov      r0, #0x65                ; 0226B398 6500a0e3
	bl       Sub_0226AE7C             ; 0226B39C b6feffeb
	pop      {r4, r5, r6, pc}         ; 0226B3A0 7080bde8
.loc_0226B3A4:
	cmp      r0, #2                   ; 0226B3A4 020050e3
	bne      .loc_0226B3B8            ; 0226B3A8 0200001a
	mov      r0, #0x64                ; 0226B3AC 6400a0e3
	bl       Sub_0226AE7C             ; 0226B3B0 b1feffeb
	pop      {r4, r5, r6, pc}         ; 0226B3B4 7080bde8
.loc_0226B3B8:
	mov      r0, #0                   ; 0226B3B8 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0226B3BC 7080bde8


Sub_0226B3C0::
; Leaf function (calls nothing)
; arm at 0x0226B3C0, 0xA4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0226B3C0 f0412de9
	ldr      r6, [pc, #0x8c]          ; 0226B3C4 8c609fe5
	mov      r5, r0                   ; 0226B3C8 0050a0e1
	ldr      r0, [r6]                 ; 0226B3CC 000096e5
	mov      r8, r1                   ; 0226B3D0 0180a0e1
	cmp      r0, #0                   ; 0226B3D4 000050e3
	mov      r7, r2                   ; 0226B3D8 0270a0e1
	movne    r0, #0                   ; 0226B3DC 0000a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0226B3E0 f081bd18
	; func pointer
	ldr      r0, [pc, #0x70]          ; 0226B3E4 70009fe5
	; func pointer
	ldr      r1, [pc, #0x70]          ; 0226B3E8 70109fe5
	mov      r2, #0x200               ; 0226B3EC 022ca0e3
	bl       CacheMpu_02079040        ; 0226B3F0 1237f8eb
	mov      r4, r0                   ; 0226B3F4 0040a0e1
	ldr      r1, [r4, #0x14]          ; 0226B3F8 141094e5
	mov      r0, #0xe                 ; 0226B3FC 0e00a0e3
	str      r1, [r6]                 ; 0226B400 001086e5
	bl       ModeChange               ; 0226B404 c061f8eb
	str      r5, [r4, #0x4c]          ; 0226B408 4c5084e5
	str      r8, [r4, #0x50]          ; 0226B40C 508084e5
	str      r7, [r4, #0x54]          ; 0226B410 547084e5
	mov      r1, #0                   ; 0226B414 0010a0e3
	str      r1, [r4, #0x48]          ; 0226B418 481084e5
	str      r1, [r5]                 ; 0226B41C 001085e5
	str      r1, [r4, #0x1c]          ; 0226B420 1c1084e5
	mov      r0, #8                   ; 0226B424 0800a0e3
	str      r1, [r4, #0x20]          ; 0226B428 201084e5
	bl       Sub_020AE200             ; 0226B42C 730bf9eb
	mov      r5, r0                   ; 0226B430 0050a0e1
	mov      r0, #4                   ; 0226B434 0400a0e3
	bl       Sub_020AE200             ; 0226B438 700bf9eb
	cmp      r5, #0                   ; 0226B43C 000055e3
	cmpgt    r0, #0                   ; 0226B440 000050c3
	ldrgt    r0, [r4, #0x1c]          ; 0226B444 1c0094c5
	orrgt    r0, r0, #1               ; 0226B448 010080c3
	strgt    r0, [r4, #0x1c]          ; 0226B44C 1c0084c5
	mov      r0, #1                   ; 0226B450 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0226B454 f081bde8
	.word    0x02278360          ; 0226B458
	; func pointer -> Sub_0226B464
	.word    0x0226B464          ; 0226B45C
	; func pointer -> Sub_0226B474
	.word    0x0226B474          ; 0226B460


Sub_0226B464::
; General logic (not yet identified)
; arm at 0x0226B464, 0x10 bytes
; calls: Sub_0226B4A4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0226B464 08402de9
	bl       TaskGetCurrent           ; 0226B468 3437f8eb
	bl       Sub_0226B4A4             ; 0226B46C 0c0000eb
	pop      {r3, pc}                 ; 0226B470 0880bde8


Sub_0226B474::
; Leaf function (calls nothing)
; arm at 0x0226B474, 0x30 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226B474 10402de9
	bl       TaskGetCurrent           ; 0226B478 3037f8eb
	mov      r4, r0                   ; 0226B47C 0040a0e1
	bl       Display_02083B54         ; 0226B480 b361f8eb
	ldr      r2, [r4, #0x48]          ; 0226B484 482094e5
	ldr      r1, [r4, #0x4c]          ; 0226B488 4c1094e5
	ldr      r0, [pc, #0xc]           ; 0226B48C 0c009fe5
	str      r2, [r1]                 ; 0226B490 002081e5
	mov      r1, #0                   ; 0226B494 0010a0e3
	str      r1, [r0]                 ; 0226B498 001080e5
	pop      {r4, pc}                 ; 0226B49C 1080bde8
	.word    0x02278360          ; 0226B4A0


Sub_0226B4A4::
; Contains a loop
; arm at 0x0226B4A4, 0x1254 bytes
; calls: Sub_0226AE7C, Sub_0226B224, Sub_0226B260, Sub_0226B1F8, Sub_0226B118
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0226B4A4 f84f2de9
	sub      sp, sp, #0x78            ; 0226B4A8 78d04de2
	; ptr 0x02273FAC
	ldr      r1, [pc, #0xf50]         ; 0226B4AC 501f9fe5
	mov      sl, r0                   ; 0226B4B0 00a0a0e1
	add      r3, sp, #0x20            ; 0226B4B4 20308de2
	ldm      r1, {r0, r1, r2}         ; 0226B4B8 070091e8
	stm      r3, {r0, r1, r2}         ; 0226B4BC 070083e8
	ldr      r0, [sl, #0x20]          ; 0226B4C0 20009ae5
	ldr      r5, [pc, #0xf3c]         ; 0226B4C4 3c5f9fe5
	mov      fp, #4                   ; 0226B4C8 04b0a0e3
	cmp      r0, r5                   ; 0226B4CC 050050e1
	mov      sb, #3                   ; 0226B4D0 0390a0e3
	mov      r8, #2                   ; 0226B4D4 0280a0e3
	mov      r7, #1                   ; 0226B4D8 0170a0e3
	bgt      .loc_0226B5EC            ; 0226B4DC 420000ca
	cmp      r0, r5                   ; 0226B4E0 050050e1
	mov      r4, #0xc                 ; 0226B4E4 0c40a0e3
	mov      r6, fp                   ; 0226B4E8 0b60a0e1
	bge      .loc_0226C0C8            ; 0226B4EC f50200aa
	cmp      r0, r5, lsr #1           ; 0226B4F0 a50050e1
	bgt      .loc_0226B56C            ; 0226B4F4 1c0000ca
	bge      .loc_0226BCB8            ; 0226B4F8 ee0100aa
	ldr      r4, [pc, #0xf08]         ; 0226B4FC 084f9fe5
	cmp      r0, r4                   ; 0226B500 040050e1
	bgt      .loc_0226B530            ; 0226B504 090000ca
	bge      .loc_0226B970            ; 0226B508 180100aa
	cmp      r0, #0xa                 ; 0226B50C 0a0050e3
	bgt      .loc_0226B524            ; 0226B510 030000ca
	bge      .loc_0226B82C            ; 0226B514 c40000aa
	cmp      r0, #0                   ; 0226B518 000050e3
	beq      .loc_0226B718            ; 0226B51C 7d00000a
	b        .loc_0226C6E8            ; 0226B520 700400ea
.loc_0226B524:
	cmp      r0, #0x3e8               ; 0226B524 fa0f50e3
	beq      .loc_0226B93C            ; 0226B528 0301000a
	b        .loc_0226C6E8            ; 0226B52C 6d0400ea
.loc_0226B530:
	add      r1, r4, #0x14            ; 0226B530 141084e2
	cmp      r0, r1                   ; 0226B534 010050e1
	bgt      .loc_0226B54C            ; 0226B538 030000ca
	bge      .loc_0226BBA4            ; 0226B53C 980100aa
	cmp      r0, #0x3fc               ; 0226B540 ff0f50e3
	beq      .loc_0226B9CC            ; 0226B544 2001000a
	b        .loc_0226C6E8            ; 0226B548 660400ea
.loc_0226B54C:
	cmp      r0, #0x7d0               ; 0226B54C 7d0e50e3
	bgt      .loc_0226B55C            ; 0226B550 010000ca
	beq      .loc_0226BC54            ; 0226B554 be01000a
	b        .loc_0226C6E8            ; 0226B558 620400ea
.loc_0226B55C:
	ldr      r1, [pc, #0xeac]         ; 0226B55C ac1e9fe5
	cmp      r0, r1                   ; 0226B560 010050e1
	beq      .loc_0226BC94            ; 0226B564 ca01000a
	b        .loc_0226C6E8            ; 0226B568 5e0400ea
.loc_0226B56C:
	ldr      r6, [pc, #0xea0]         ; 0226B56C a06e9fe5
	cmp      r0, r6                   ; 0226B570 060050e1
	bgt      .loc_0226B5A8            ; 0226B574 0b0000ca
	bge      .loc_0226BDD4            ; 0226B578 150200aa
	cmp      r0, #0xfa0               ; 0226B57C fa0e50e3
	bgt      .loc_0226B598            ; 0226B580 040000ca
	bge      .loc_0226BD7C            ; 0226B584 fc0100aa
	ldr      r4, [pc, #0xe88]         ; 0226B588 884e9fe5
	cmp      r0, r4                   ; 0226B58C 040050e1
	beq      .loc_0226BD40            ; 0226B590 ea01000a
	b        .loc_0226C6E8            ; 0226B594 530400ea
.loc_0226B598:
	sub      r1, r6, #0xa             ; 0226B598 0a1046e2
	cmp      r0, r1                   ; 0226B59C 010050e1
	beq      .loc_0226BD9C            ; 0226B5A0 fd01000a
	b        .loc_0226C6E8            ; 0226B5A4 4f0400ea
.loc_0226B5A8:
	add      r1, r6, #0x14            ; 0226B5A8 141086e2
	cmp      r0, r1                   ; 0226B5AC 010050e1
	bgt      .loc_0226B5C8            ; 0226B5B0 040000ca
	bge      .loc_0226BFC8            ; 0226B5B4 830200aa
	add      r1, r6, #0xa             ; 0226B5B8 0a1086e2
	cmp      r0, r1                   ; 0226B5BC 010050e1
	beq      .loc_0226BFAC            ; 0226B5C0 7902000a
	b        .loc_0226C6E8            ; 0226B5C4 470400ea
.loc_0226B5C8:
	add      r1, r6, #0x3d4           ; 0226B5C8 f51f86e2
	cmp      r0, r1                   ; 0226B5CC 010050e1
	bgt      .loc_0226B5DC            ; 0226B5D0 010000ca
	beq      .loc_0226C064            ; 0226B5D4 a202000a
	b        .loc_0226C6E8            ; 0226B5D8 420400ea
.loc_0226B5DC:
	sub      r1, r5, #0x384           ; 0226B5DC e11f45e2
	cmp      r0, r1                   ; 0226B5E0 010050e1
	beq      .loc_0226C0A4            ; 0226B5E4 ae02000a
	b        .loc_0226C6E8            ; 0226B5E8 3e0400ea
.loc_0226B5EC:
	ldr      r4, [pc, #0xe28]         ; 0226B5EC 284e9fe5
	mov      r6, #0xc                 ; 0226B5F0 0c60a0e3
	cmp      r0, r4                   ; 0226B5F4 040050e1
	bgt      .loc_0226B680            ; 0226B5F8 200000ca
	cmp      r0, r4                   ; 0226B5FC 040050e1
	bge      .loc_0226C52C            ; 0226B600 c90300aa
	ldr      r5, [pc, #0xe14]         ; 0226B604 145e9fe5
	cmp      r0, r5                   ; 0226B608 050050e1
	bgt      .loc_0226B644            ; 0226B60C 0c0000ca
	bge      .loc_0226C1B8            ; 0226B610 e80200aa
	sub      r1, r4, #0x820           ; 0226B614 821e44e2
	cmp      r0, r1                   ; 0226B618 010050e1
	bgt      .loc_0226B634            ; 0226B61C 040000ca
	bge      .loc_0226C17C            ; 0226B620 d50200aa
	sub      r1, r5, #0x3e8           ; 0226B624 fa1f45e2
	cmp      r0, r1                   ; 0226B628 010050e1
	beq      .loc_0226C154            ; 0226B62C c802000a
	b        .loc_0226C6E8            ; 0226B630 2c0400ea
.loc_0226B634:
	sub      r1, r5, #0xa             ; 0226B634 0a1045e2
	cmp      r0, r1                   ; 0226B638 010050e1
	beq      .loc_0226C1AC            ; 0226B63C da02000a
	b        .loc_0226C6E8            ; 0226B640 280400ea
.loc_0226B644:
	add      r1, r5, #0x14            ; 0226B644 141085e2
	cmp      r0, r1                   ; 0226B648 010050e1
	bgt      .loc_0226B664            ; 0226B64C 040000ca
	bge      .loc_0226C3CC            ; 0226B650 5d0300aa
	add      r1, r5, #0xa             ; 0226B654 0a1085e2
	cmp      r0, r1                   ; 0226B658 010050e1
	beq      .loc_0226C1F4            ; 0226B65C e402000a
	b        .loc_0226C6E8            ; 0226B660 200400ea
.loc_0226B664:
	cmp      r0, #0x1b80              ; 0226B664 6e0d50e3
	bgt      .loc_0226B674            ; 0226B668 010000ca
	beq      .loc_0226C458            ; 0226B66C 7903000a
	b        .loc_0226C6E8            ; 0226B670 1c0400ea
.loc_0226B674:
	cmp      r0, #0x1f40              ; 0226B674 7d0d50e3
	beq      .loc_0226C4F4            ; 0226B678 9d03000a
	b        .loc_0226C6E8            ; 0226B67C 190400ea
.loc_0226B680:
	ldr      r6, [pc, #0xd9c]         ; 0226B680 9c6d9fe5
	cmp      r0, r6                   ; 0226B684 060050e1
	bgt      .loc_0226B6D4            ; 0226B688 110000ca
	bge      .loc_0226B8D8            ; 0226B68C 910000aa
	sub      r1, r6, #0x3e8           ; 0226B690 fa1f46e2
	cmp      r0, r1                   ; 0226B694 010050e1
	bgt      .loc_0226B6B0            ; 0226B698 040000ca
	bge      .loc_0226C5F0            ; 0226B69C d30300aa
	add      r1, r4, #0x384           ; 0226B6A0 e11f84e2
	cmp      r0, r1                   ; 0226B6A4 010050e1
	beq      .loc_0226C550            ; 0226B6A8 a803000a
	b        .loc_0226C6E8            ; 0226B6AC 0d0400ea
.loc_0226B6B0:
	add      r1, r4, #0x398           ; 0226B6B0 e61f84e2
	cmp      r0, r1                   ; 0226B6B4 010050e1
	bgt      .loc_0226B6C4            ; 0226B6B8 010000ca
	beq      .loc_0226C62C            ; 0226B6BC da03000a
	b        .loc_0226C6E8            ; 0226B6C0 080400ea
.loc_0226B6C4:
	sub      r1, r6, #0xa             ; 0226B6C4 0a1046e2
	cmp      r0, r1                   ; 0226B6C8 010050e1
	beq      .loc_0226B840            ; 0226B6CC 5b00000a
	b        .loc_0226C6E8            ; 0226B6D0 040400ea
.loc_0226B6D4:
	ldr      r2, [pc, #0xd4c]         ; 0226B6D4 4c2d9fe5
	cmp      r0, r2                   ; 0226B6D8 020050e1
	bgt      .loc_0226B6F4            ; 0226B6DC 040000ca
	bge      .loc_0226C65C            ; 0226B6E0 dd0300aa
	sub      r1, r2, #0x3d4           ; 0226B6E4 f51f42e2
	cmp      r0, r1                   ; 0226B6E8 010050e1
	beq      .loc_0226B92C            ; 0226B6EC 8e00000a
	b        .loc_0226C6E8            ; 0226B6F0 fc0300ea
.loc_0226B6F4:
	add      r1, r2, #0x3e8           ; 0226B6F4 fa1f82e2
	cmp      r0, r1                   ; 0226B6F8 010050e1
	bgt      .loc_0226B708            ; 0226B6FC 010000ca
	beq      .loc_0226C694            ; 0226B700 e303000a
	b        .loc_0226C6E8            ; 0226B704 f70300ea
.loc_0226B708:
	add      r1, r6, #0x7d0           ; 0226B708 7d1e86e2
	cmp      r0, r1                   ; 0226B70C 010050e1
	beq      .loc_0226C6B0            ; 0226B710 e603000a
	b        .loc_0226C6E8            ; 0226B714 f30300ea
.loc_0226B718:
	mov      r0, r3                   ; 0226B718 0300a0e1
	mov      r1, r3                   ; 0226B71C 0310a0e1
	bl       Sub_021061D0             ; 0226B720 aa6afaeb
	mov      r3, #0                   ; 0226B724 0030a0e3
	mov      r4, r7                   ; 0226B728 0740a0e1
	str      r0, [sl, #0x24]          ; 0226B72C 24008ae5
	mov      r5, r3                   ; 0226B730 0350a0e1
	; ptr 0x02273F7C
	ldr      r1, [pc, #0xcf0]         ; 0226B734 f01c9fe5
	mov      r0, r4                   ; 0226B738 0400a0e1
	mov      r2, sb                   ; 0226B73C 0920a0e1
	str      r5, [sp]                 ; 0226B740 00508de5
	bl       Sub_020DFEAC             ; 0226B744 d8d1f9eb
	; ptr 0x02273FB8
	ldr      r1, [pc, #0xce0]         ; 0226B748 e01c9fe5
	str      r0, [sl, #0x30]          ; 0226B74C 30008ae5
	bl       Sub_020DFF38             ; 0226B750 f8d1f9eb
	sub      r0, sb, #4               ; 0226B754 040049e2
	stm      sp, {r0, sb}             ; 0226B758 01028de8
	mov      r0, r5                   ; 0226B75C 0500a0e1
	mov      r1, r8                   ; 0226B760 0810a0e1
	mov      r2, r4                   ; 0226B764 0420a0e1
	mov      r3, r0                   ; 0226B768 0030a0e1
	str      r0, [sp, #8]             ; 0226B76C 08008de5
	bl       Sub_021108E8             ; 0226B770 5c94faeb
	mov      r1, sb                   ; 0226B774 0910a0e1
	str      r0, [sl, #0x28]          ; 0226B778 28008ae5
	bl       Thunk_02110CC8           ; 0226B77C 5195faeb
	mov      r0, r5                   ; 0226B780 0500a0e1
	mov      r1, r8                   ; 0226B784 0810a0e1
	mov      r2, r0                   ; 0226B788 0020a0e1
	mov      r3, #0x28                ; 0226B78C 2830a0e3
	bl       BgSetScroll              ; 0226B790 ee50f8eb
	mov      r0, r5                   ; 0226B794 0500a0e1
	; ptr 0x02274028
	ldr      r1, [pc, #0xc94]         ; 0226B798 941c9fe5
	mov      r2, #0xc                 ; 0226B79C 0c20a0e3
	mov      r3, r0                   ; 0226B7A0 0030a0e1
	str      r0, [sp]                 ; 0226B7A4 00008de5
	bl       Sub_020DFEAC             ; 0226B7A8 bfd1f9eb
	; ptr 0x022740E8
	ldr      r1, [pc, #0xc84]         ; 0226B7AC 841c9fe5
	str      r0, [sl, #0x2c]          ; 0226B7B0 2c008ae5
	bl       Sub_020DFF38             ; 0226B7B4 dfd1f9eb
	ldr      r0, [sl, #0x1c]          ; 0226B7B8 1c009ae5
	mov      r1, #0                   ; 0226B7BC 0010a0e3
	tst      r0, #1                   ; 0226B7C0 010010e3
	moveq    r4, r5                   ; 0226B7C4 0540a001
	ldr      r0, [sl, #0x2c]          ; 0226B7C8 2c009ae5
	mov      r2, r4                   ; 0226B7CC 0420a0e1
	bl       Sub_020E01AC             ; 0226B7D0 75d2f9eb
	mov      r4, #0xa                 ; 0226B7D4 0a40a0e3
	ldr      r0, [sl, #0x2c]          ; 0226B7D8 2c009ae5
	mov      r1, r4                   ; 0226B7DC 0410a0e1
	bl       Sub_020DFF58             ; 0226B7E0 dcd1f9eb
	ldr      r0, [sl, #0x2c]          ; 0226B7E4 2c009ae5
	mov      r1, #0x6e                ; 0226B7E8 6e10a0e3
	bl       Sub_020DFF58             ; 0226B7EC d9d1f9eb
	ldr      r0, [sl, #0x2c]          ; 0226B7F0 2c009ae5
	mov      r1, #0xd2                ; 0226B7F4 d210a0e3
	bl       Sub_020DFF58             ; 0226B7F8 d6d1f9eb
	ldr      r0, [sl, #0x30]          ; 0226B7FC 30009ae5
	mov      r1, #0                   ; 0226B800 0010a0e3
	bl       Sub_020DFF58             ; 0226B804 d3d1f9eb
	mov      r0, #0                   ; 0226B808 0000a0e3
	mov      r1, #0                   ; 0226B80C 0010a0e3
	str      r0, [sl, #0x34]          ; 0226B810 34008ae5
	str      r0, [sl, #0x38]          ; 0226B814 38008ae5
	mov      r0, #3                   ; 0226B818 0300a0e3
	mov      r2, r1                   ; 0226B81C 0120a0e1
	sub      r3, r0, #4               ; 0226B820 043040e2
	bl       ScreenEffectStart        ; 0226B824 f037f8eb
.loc_0226B828:
	b        .loc_0226BCB0            ; 0226B828 200100ea
.loc_0226B82C:
	mov      r0, sb                   ; 0226B82C 0900a0e1
	bl       ScreenEffectIsIdle       ; 0226B830 3a38f8eb
	cmp      r0, #0                   ; 0226B834 000050e3
	addne    r0, r5, #0xfa0           ; 0226B838 fa0e8512
	b        .loc_0226C624            ; 0226B83C 780300ea
.loc_0226B840:
	mov      r0, #0x11                ; 0226B840 1100a0e3
	bl       Sub_0226AE7C             ; 0226B844 8cfdffeb
	mov      r4, r0                   ; 0226B848 0040a0e1
	mov      r0, #0x12                ; 0226B84C 1200a0e3
	bl       Sub_0226AE7C             ; 0226B850 89fdffeb
	str      r0, [sp, #0xc]           ; 0226B854 0c008de5
	mov      r0, #0x13                ; 0226B858 1300a0e3
	bl       Sub_0226AE7C             ; 0226B85C 86fdffeb
	str      r0, [sp, #0x10]          ; 0226B860 10008de5
	mov      r0, #0                   ; 0226B864 0000a0e3
	str      r0, [sp, #0x2c]          ; 0226B868 2c008de5
	str      r0, [sp, #0x30]          ; 0226B86C 30008de5
	strb     r0, [sp, #0x38]          ; 0226B870 3800cde5
	str      r0, [sp, #0x3c]          ; 0226B874 3c008de5
	str      r0, [sp, #0x58]          ; 0226B878 58008de5
	orr      r0, r7, #0x10000         ; 0226B87C 010887e3
	orr      r0, r0, #0x8000000       ; 0226B880 020380e3
	str      r0, [sp, #0x54]          ; 0226B884 54008de5
	mov      r0, #0                   ; 0226B888 0000a0e3
	sub      r0, r0, #1               ; 0226B88C 010040e2
	str      r0, [sp, #0x34]          ; 0226B890 34008de5
	add      r0, sl, #0x44            ; 0226B894 44008ae2
	str      r0, [sp, #0x50]          ; 0226B898 50008de5
	strb     r8, [sp, #0x3a]          ; 0226B89C 3a80cde5
	strh     sb, [sp, #0x70]          ; 0226B8A0 b097cde1
	mov      r1, r4                   ; 0226B8A4 0410a0e1
	strb     r7, [sp, #0x39]          ; 0226B8A8 3970cde5
	str      r7, [sp, #0x40]          ; 0226B8AC 40708de5
	str      r7, [sp, #0x44]          ; 0226B8B0 44708de5
	add      r0, sp, #0x2c            ; 0226B8B4 2c008de2
	add      r2, sp, #0xc             ; 0226B8B8 0c208de2
	bl       MsgWindowOpen            ; 0226B8BC 7fb5f8eb
	mov      r1, #0                   ; 0226B8C0 0010a0e3
	ldr      r0, [sl, #0x2c]          ; 0226B8C4 2c009ae5
	mov      r2, r1                   ; 0226B8C8 0120a0e1
	bl       Sub_020E01E0             ; 0226B8CC 43d2f9eb
.loc_0226B8D0:
	str      r6, [sl, #0x20]          ; 0226B8D0 20608ae5
	b        .loc_0226C6E8            ; 0226B8D4 830300ea
.loc_0226B8D8:
	bl       MsgWindowIsClosed        ; 0226B8D8 a2bcf8eb
	cmp      r0, #0                   ; 0226B8DC 000050e3
	beq      .loc_0226C6E8            ; 0226B8E0 8003000a
	ldr      r0, [sl, #0x44]          ; 0226B8E4 44009ae5
	cmp      r0, #0                   ; 0226B8E8 000050e3
	lslne    r0, r5, #1               ; 0226B8EC 8500a011
	strne    r7, [sl, #0x48]          ; 0226B8F0 48708a15
	strne    r0, [sl, #0x20]          ; 0226B8F4 20008a15
	bne      .loc_0226C6E8            ; 0226B8F8 7a03001a
	mov      r2, #0                   ; 0226B8FC 0020a0e3
	add      r1, sp, #0x14            ; 0226B900 14108de2
	add      r0, sl, #0x44            ; 0226B904 44008ae2
	str      r2, [sp, #0x14]          ; 0226B908 14208de5
	str      r2, [sp, #0x18]          ; 0226B90C 18208de5
	strb     r2, [sp, #0x1c]          ; 0226B910 1c20cde5
	strb     fp, [sp, #0x1d]          ; 0226B914 1db0cde5
	strb     r2, [sp, #0x1e]          ; 0226B918 1e20cde5
	strb     r2, [sp, #0x1f]          ; 0226B91C 1f20cde5
	bl       SaveScreenStart          ; 0226B920 ea94faeb
	add      r0, r6, #0xa             ; 0226B924 0a0086e2
	b        .loc_0226C68C            ; 0226B928 570300ea
.loc_0226B92C:
	ldr      r0, [sl, #0x44]          ; 0226B92C 44009ae5
	cmp      r0, #0                   ; 0226B930 000050e3
	movne    r0, #0x3e8               ; 0226B934 fa0fa013
	b        .loc_0226C624            ; 0226B938 390300ea
.loc_0226B93C:
	mov      r0, sb                   ; 0226B93C 0900a0e1
	bl       ScreenEffectIsIdle       ; 0226B940 f637f8eb
	cmp      r0, #0                   ; 0226B944 000050e3
	beq      .loc_0226C6E8            ; 0226B948 6603000a
	mov      r0, #0                   ; 0226B94C 0000a0e3
	mov      r2, r0                   ; 0226B950 0020a0e1
	mov      r3, r0                   ; 0226B954 0030a0e1
	mov      r1, r8                   ; 0226B958 0810a0e1
	bl       BgSetScroll              ; 0226B95C 7b50f8eb
	ldr      r0, [sl, #0x2c]          ; 0226B960 2c009ae5
	mov      r1, #0xb                 ; 0226B964 0b10a0e3
	bl       Sub_020DFF58             ; 0226B968 7ad1f9eb
	b        .loc_0226B828            ; 0226B96C adffffea
.loc_0226B970:
	ldr      r0, [sl, #0x2c]          ; 0226B970 2c009ae5
	mov      r1, r7                   ; 0226B974 0710a0e1
	mov      r2, r6                   ; 0226B978 0620a0e1
	bl       Sub_020E0014             ; 0226B97C a4d1f9eb
	cmp      r0, #0                   ; 0226B980 000050e3
	bne      .loc_0226C6E8            ; 0226B984 5703001a
	ldr      r0, [sl, #0x2c]          ; 0226B988 2c009ae5
	mov      r2, r6                   ; 0226B98C 0620a0e1
	mov      r1, r8                   ; 0226B990 0810a0e1
	bl       Sub_020E0014             ; 0226B994 9ed1f9eb
	cmp      r0, #0                   ; 0226B998 000050e3
	bne      .loc_0226C6E8            ; 0226B99C 5103001a
	ldr      r1, [sl, #0x34]          ; 0226B9A0 34109ae5
	ldr      r0, [sl, #0x2c]          ; 0226B9A4 2c009ae5
	mov      r2, #0x3fc               ; 0226B9A8 ff2fa0e3
	add      r1, r1, #0x14            ; 0226B9AC 141081e2
	str      r2, [sl, #0x20]          ; 0226B9B0 20208ae5
	bl       Sub_020DFF58             ; 0226B9B4 67d1f9eb
	ldr      r0, [sl, #0x2c]          ; 0226B9B8 2c009ae5
	mov      r2, r7                   ; 0226B9BC 0720a0e1
	mov      r1, #0                   ; 0226B9C0 0010a0e3
	bl       Sub_020E01E0             ; 0226B9C4 05d2f9eb
	b        .loc_0226BB94            ; 0226B9C8 710000ea
.loc_0226B9CC:
	mov      r5, #0                   ; 0226B9CC 0050a0e3
	mov      r6, r5                   ; 0226B9D0 0560a0e1
	ldr      r4, [sl, #0x34]          ; 0226B9D4 34409ae5
	bl       Thunk_0207B370           ; 0226B9D8 643ef8eb
	cmp      r0, #0                   ; 0226B9DC 000050e3
	beq      .loc_0226BA30            ; 0226B9E0 1200000a
	bl       TouchGetX                ; 0226B9E4 713ef8eb
	mov      r8, r0                   ; 0226B9E8 0080a0e1
	bl       TouchGetY                ; 0226B9EC 733ef8eb
	mov      r2, r8                   ; 0226B9F0 0820a0e1
	mov      r3, r0                   ; 0226B9F4 0030a0e1
	ldr      r0, [sl, #0x2c]          ; 0226B9F8 2c009ae5
	sub      r1, r5, #1               ; 0226B9FC 011045e2
	bl       CacheMpu_020E00F0        ; 0226BA00 bad1f9eb
	cmp      r0, #0                   ; 0226BA04 000050e3
	blt      .loc_0226BAD8            ; 0226BA08 320000ba
	moveq    r6, r7                   ; 0226BA0C 0760a001
	cmp      r0, #1                   ; 0226BA10 010050e3
	moveq    r4, #0                   ; 0226BA14 0040a003
	cmp      r0, #2                   ; 0226BA18 020050e3
	ldr      r0, [sl, #0x34]          ; 0226BA1C 34009ae5
	moveq    r4, #1                   ; 0226BA20 0140a003
	cmp      r4, r0                   ; 0226BA24 000054e1
	moveq    r5, #1                   ; 0226BA28 0150a003
	b        .loc_0226BAD8            ; 0226BA2C 290000ea
.loc_0226BA30:
	bl       Thunk_0207A3E0           ; 0226BA30 6a3af8eb
	and      r0, r0, #0x40            ; 0226BA34 400000e2
	cmp      r0, #0x40                ; 0226BA38 400050e3
	bne      .loc_0226BA60            ; 0226BA3C 0700001a
	cmp      r4, #0                   ; 0226BA40 000054e3
	movne    r0, r7                   ; 0226BA44 0700a011
	bne      .loc_0226BA64            ; 0226BA48 0500001a
	bl       PadGetPressed            ; 0226BA4C 5b3af8eb
	and      r0, r0, #0x40            ; 0226BA50 400000e2
	cmp      r0, #0x40                ; 0226BA54 400050e3
	moveq    r0, r7                   ; 0226BA58 0700a001
	beq      .loc_0226BA64            ; 0226BA5C 0000000a
.loc_0226BA60:
	mov      r0, #0                   ; 0226BA60 0000a0e3
.loc_0226BA64:
	cmp      r0, #0                   ; 0226BA64 000050e3
	addne    r0, r4, #1               ; 0226BA68 01008412
	lsrne    r1, r0, #0x1f            ; 0226BA6C a01fa011
	rsbne    r0, r1, r0, lsl #31      ; 0226BA70 800f6110
	addne    r4, r1, r0, ror #31      ; 0226BA74 e04f8110
	bl       Thunk_0207A3E0           ; 0226BA78 583af8eb
	and      r0, r0, #0x80            ; 0226BA7C 800000e2
	cmp      r0, #0x80                ; 0226BA80 800050e3
	bne      .loc_0226BAA8            ; 0226BA84 0700001a
	cmp      r4, #1                   ; 0226BA88 010054e3
	movne    r0, #1                   ; 0226BA8C 0100a013
	bne      .loc_0226BAAC            ; 0226BA90 0500001a
	bl       PadGetPressed            ; 0226BA94 493af8eb
	and      r0, r0, #0x80            ; 0226BA98 800000e2
	cmp      r0, #0x80                ; 0226BA9C 800050e3
	moveq    r0, #1                   ; 0226BAA0 0100a003
	beq      .loc_0226BAAC            ; 0226BAA4 0000000a
.loc_0226BAA8:
	mov      r0, #0                   ; 0226BAA8 0000a0e3
.loc_0226BAAC:
	cmp      r0, #0                   ; 0226BAAC 000050e3
	addne    r0, r4, #3               ; 0226BAB0 03008412
	lsrne    r1, r0, #0x1f            ; 0226BAB4 a01fa011
	rsbne    r0, r1, r0, lsl #31      ; 0226BAB8 800f6110
	addne    r4, r1, r0, ror #31      ; 0226BABC e04f8110
	bl       PadGetPressed            ; 0226BAC0 3e3af8eb
	tst      r0, #1                   ; 0226BAC4 010010e3
	movne    r5, #1                   ; 0226BAC8 0150a013
	bl       PadGetPressed            ; 0226BACC 3b3af8eb
	tst      r0, #2                   ; 0226BAD0 020010e3
	movne    r6, #1                   ; 0226BAD4 0160a013
.loc_0226BAD8:
	cmp      r6, #0                   ; 0226BAD8 000056e3
	beq      .loc_0226BB08            ; 0226BADC 0900000a
	mov      r0, #2                   ; 0226BAE0 0200a0e3
	bl       SoundEffectPlay          ; 0226BAE4 ba81f8eb
	ldr      r0, [sl, #0x2c]          ; 0226BAE8 2c009ae5
	mov      r1, #0xc                 ; 0226BAEC 0c10a0e3
	bl       Sub_020DFF58             ; 0226BAF0 18d1f9eb
	ldr      r0, [sl, #0x28]          ; 0226BAF4 28009ae5
	ldr      r1, [sl, #0x2c]          ; 0226BAF8 2c109ae5
	bl       Sub_0226B224             ; 0226BAFC c8fdffeb
	ldr      r0, [pc, #0x934]         ; 0226BB00 34099fe5
	b        .loc_0226C68C            ; 0226BB04 e00200ea
.loc_0226BB08:
	cmp      r5, #0                   ; 0226BB08 000055e3
	beq      .loc_0226BB64            ; 0226BB0C 1400000a
	mov      r0, r7                   ; 0226BB10 0700a0e1
	bl       SoundEffectPlay          ; 0226BB14 ae81f8eb
	ldr      r2, [sl, #0x1c]          ; 0226BB18 1c209ae5
	ldr      r0, [sl, #0x34]          ; 0226BB1C 34009ae5
	sub      r1, r7, #2               ; 0226BB20 021047e2
	and      r2, r2, #1               ; 0226BB24 012002e2
	bl       Sub_0226B260             ; 0226BB28 ccfdffeb
	str      r0, [sl, #0x3c]          ; 0226BB2C 3c008ae5
	cmp      r0, #0                   ; 0226BB30 000050e3
	movne    r0, #0x7d0               ; 0226BB34 7d0ea013
	strne    r0, [sl, #0x20]          ; 0226BB38 20008a15
	bne      .loc_0226C6E8            ; 0226BB3C e902001a
	ldr      r1, [sl, #0x34]          ; 0226BB40 34109ae5
	ldr      r0, [sl, #0x2c]          ; 0226BB44 2c009ae5
	add      r1, r1, #0x1e            ; 0226BB48 1e1081e2
	bl       Sub_020DFF58             ; 0226BB4C 01d1f9eb
	ldr      r0, [sl, #0x28]          ; 0226BB50 28009ae5
	ldr      r1, [sl, #0x2c]          ; 0226BB54 2c109ae5
	bl       Sub_0226B224             ; 0226BB58 b1fdffeb
	ldr      r0, [pc, #0x8dc]         ; 0226BB5C dc089fe5
	b        .loc_0226C68C            ; 0226BB60 c90200ea
.loc_0226BB64:
	ldr      r0, [sl, #0x34]          ; 0226BB64 34009ae5
	cmp      r4, r0                   ; 0226BB68 000054e1
	beq      .loc_0226C6E8            ; 0226BB6C dd02000a
	mov      r0, #0                   ; 0226BB70 0000a0e3
	str      r4, [sl, #0x34]          ; 0226BB74 34408ae5
	bl       SoundEffectStop          ; 0226BB78 d781f8eb
	mov      r0, #0                   ; 0226BB7C 0000a0e3
	bl       SoundEffectPlay          ; 0226BB80 9381f8eb
	ldr      r1, [sl, #0x34]          ; 0226BB84 34109ae5
	ldr      r0, [sl, #0x2c]          ; 0226BB88 2c009ae5
	add      r1, r1, #0x14            ; 0226BB8C 141081e2
.loc_0226BB90:
	bl       Sub_020DFF58             ; 0226BB90 f0d0f9eb
.loc_0226BB94:
	ldr      r0, [sl, #0x28]          ; 0226BB94 28009ae5
	ldr      r1, [sl, #0x2c]          ; 0226BB98 2c109ae5
	bl       Sub_0226B224             ; 0226BB9C a0fdffeb
	b        .loc_0226C6E8            ; 0226BBA0 d00200ea
.loc_0226BBA4:
	ldr      r0, [sl, #0x2c]          ; 0226BBA4 2c009ae5
	mov      r1, r7                   ; 0226BBA8 0710a0e1
	mov      r2, r6                   ; 0226BBAC 0620a0e1
	bl       Sub_020E0014             ; 0226BBB0 17d1f9eb
	cmp      r0, #0                   ; 0226BBB4 000050e3
	bne      .loc_0226C6E8            ; 0226BBB8 ca02001a
	ldr      r0, [sl, #0x2c]          ; 0226BBBC 2c009ae5
	mov      r1, r8                   ; 0226BBC0 0810a0e1
	mov      r2, r6                   ; 0226BBC4 0620a0e1
	bl       Sub_020E0014             ; 0226BBC8 11d1f9eb
	cmp      r0, #0                   ; 0226BBCC 000050e3
	bne      .loc_0226C6E8            ; 0226BBD0 c402001a
	ldr      r2, [sl, #0x1c]          ; 0226BBD4 1c209ae5
	sub      r4, r8, #3               ; 0226BBD8 034048e2
	ldr      r0, [sl, #0x34]          ; 0226BBDC 34009ae5
	mov      r1, r4                   ; 0226BBE0 0410a0e1
	and      r2, r2, #1               ; 0226BBE4 012002e2
	bl       Sub_0226B1F8             ; 0226BBE8 82fdffeb
	mov      r2, r0                   ; 0226BBEC 0020a0e1
	ldr      r0, [sl, #0x30]          ; 0226BBF0 30009ae5
	mov      r1, r7                   ; 0226BBF4 0710a0e1
	mov      r3, r4                   ; 0226BBF8 0430a0e1
	bl       Sub_020E0288             ; 0226BBFC a1d1f9eb
	ldr      r0, [sl, #0x30]          ; 0226BC00 30009ae5
	mov      r1, r7                   ; 0226BC04 0710a0e1
	bl       Sub_020DFF58             ; 0226BC08 d2d0f9eb
	ldr      r0, [sl, #0x34]          ; 0226BC0C 34009ae5
	cmp      r0, #0                   ; 0226BC10 000050e3
	bne      .loc_0226BC38            ; 0226BC14 0700001a
	ldr      r0, [sl, #0x2c]          ; 0226BC18 2c009ae5
	mov      r1, #0x6e                ; 0226BC1C 6e10a0e3
	bl       Sub_020DFF58             ; 0226BC20 ccd0f9eb
	mov      r1, #0xfa0               ; 0226BC24 fa1ea0e3
.loc_0226BC28:
	mov      r0, #0                   ; 0226BC28 0000a0e3
	str      r0, [sl, #0x38]          ; 0226BC2C 38008ae5
	str      r1, [sl, #0x20]          ; 0226BC30 20108ae5
	b        .loc_0226C6E8            ; 0226BC34 ab0200ea
.loc_0226BC38:
	cmp      r0, #1                   ; 0226BC38 010050e3
	bne      .loc_0226C6E8            ; 0226BC3C a902001a
	ldr      r0, [sl, #0x2c]          ; 0226BC40 2c009ae5
	mov      r1, #0xd2                ; 0226BC44 d210a0e3
	bl       Sub_020DFF58             ; 0226BC48 c2d0f9eb
	add      r1, r5, #0x3e8           ; 0226BC4C fa1f85e2
	b        .loc_0226BC28            ; 0226BC50 f4ffffea
.loc_0226BC54:
	bl       Sub_02111110             ; 0226BC54 2d95faeb
	; ptr 0x02273F78
	ldr      r0, [pc, #0x7e4]         ; 0226BC58 e4079fe5
	bl       Sub_02111140             ; 0226BC5C 3795faeb
	ldr      r2, [sl, #0x3c]          ; 0226BC60 3c209ae5
	mov      r0, #0                   ; 0226BC64 0000a0e3
	str      r2, [sp]                 ; 0226BC68 00208de5
	ldr      r3, [pc, #0x7d4]         ; 0226BC6C d4379fe5
	mov      r1, r0                   ; 0226BC70 0010a0e1
	mov      r2, r0                   ; 0226BC74 0020a0e1
	bl       Sub_021111B0             ; 0226BC78 4c95faeb
	mov      r1, #0                   ; 0226BC7C 0010a0e3
	ldr      r0, [sl, #0x2c]          ; 0226BC80 2c009ae5
	mov      r2, r1                   ; 0226BC84 0120a0e1
	bl       Sub_020E01E0             ; 0226BC88 54d1f9eb
	ldr      r0, [pc, #0x77c]         ; 0226BC8C 7c079fe5
	b        .loc_0226C68C            ; 0226BC90 7d0200ea
.loc_0226BC94:
	bl       Sub_02111304             ; 0226BC94 9a95faeb
	cmp      r0, #0                   ; 0226BC98 000050e3
	beq      .loc_0226C6E8            ; 0226BC9C 9102000a
	ldr      r0, [sl, #0x2c]          ; 0226BCA0 2c009ae5
	mov      r1, #0                   ; 0226BCA4 0010a0e3
	mov      r2, r7                   ; 0226BCA8 0720a0e1
.loc_0226BCAC:
	bl       Sub_020E01E0             ; 0226BCAC 4bd1f9eb
.loc_0226BCB0:
	str      r4, [sl, #0x20]          ; 0226BCB0 20408ae5
	b        .loc_0226C6E8            ; 0226BCB4 8b0200ea
.loc_0226BCB8:
	mov      r0, #0xb                 ; 0226BCB8 0b00a0e3
	bl       Sub_0226AE7C             ; 0226BCBC 6efcffeb
	mov      r4, r0                   ; 0226BCC0 0040a0e1
	mov      r0, #0xc                 ; 0226BCC4 0c00a0e3
	bl       Sub_0226AE7C             ; 0226BCC8 6bfcffeb
	str      r0, [sp, #0xc]           ; 0226BCCC 0c008de5
	mov      r0, #0xd                 ; 0226BCD0 0d00a0e3
	bl       Sub_0226AE7C             ; 0226BCD4 68fcffeb
	str      r0, [sp, #0x10]          ; 0226BCD8 10008de5
	mov      r0, #0                   ; 0226BCDC 0000a0e3
	mov      r2, #0                   ; 0226BCE0 0020a0e3
	str      r2, [sp, #0x58]          ; 0226BCE4 58208de5
	str      r0, [sp, #0x2c]          ; 0226BCE8 2c008de5
	str      r0, [sp, #0x30]          ; 0226BCEC 30008de5
	strb     r0, [sp, #0x38]          ; 0226BCF0 3800cde5
	str      r0, [sp, #0x3c]          ; 0226BCF4 3c008de5
	sub      r0, r0, #1               ; 0226BCF8 010040e2
	str      r0, [sp, #0x34]          ; 0226BCFC 34008de5
	add      r0, sl, #0x44            ; 0226BD00 44008ae2
	str      r0, [sp, #0x50]          ; 0226BD04 50008de5
	mov      r1, r4                   ; 0226BD08 0410a0e1
	strb     r7, [sp, #0x39]          ; 0226BD0C 3970cde5
	strb     r8, [sp, #0x3a]          ; 0226BD10 3a80cde5
	str      r7, [sp, #0x40]          ; 0226BD14 40708de5
	str      r7, [sp, #0x54]          ; 0226BD18 54708de5
	add      r0, sp, #0x2c            ; 0226BD1C 2c008de2
	add      r2, sp, #0xc             ; 0226BD20 0c208de2
	bl       MsgWindowOpen            ; 0226BD24 65b4f8eb
	mov      r1, #0                   ; 0226BD28 0010a0e3
	ldr      r0, [sl, #0x2c]          ; 0226BD2C 2c009ae5
	mov      r2, r1                   ; 0226BD30 0120a0e1
	bl       Sub_020E01E0             ; 0226BD34 29d1f9eb
	add      r0, r8, #0xbc0           ; 0226BD38 2f0d88e2
	b        .loc_0226C68C            ; 0226BD3C 520200ea
.loc_0226BD40:
	bl       MsgWindowIsClosed        ; 0226BD40 88bbf8eb
	cmp      r0, #0                   ; 0226BD44 000050e3
	beq      .loc_0226C6E8            ; 0226BD48 6602000a
	ldr      r0, [sl, #0x44]          ; 0226BD4C 44009ae5
	cmp      r0, #1                   ; 0226BD50 010050e3
	lslne    r0, r5, #1               ; 0226BD54 8500a011
	strne    r7, [sl, #0x48]          ; 0226BD58 48708a15
	strne    r0, [sl, #0x20]          ; 0226BD5C 20008a15
	bne      .loc_0226C6E8            ; 0226BD60 6002001a
	ldr      r0, [sl, #0x2c]          ; 0226BD64 2c009ae5
	mov      r1, #0                   ; 0226BD68 0010a0e3
	mov      r2, r7                   ; 0226BD6C 0720a0e1
	bl       Sub_020E01E0             ; 0226BD70 1ad1f9eb
	sub      r0, r4, #0x7d0           ; 0226BD74 7d0e44e2
	b        .loc_0226C68C            ; 0226BD78 430200ea
.loc_0226BD7C:
	mov      r0, sb                   ; 0226BD7C 0900a0e1
	bl       ScreenEffectIsIdle       ; 0226BD80 e636f8eb
	cmp      r0, #0                   ; 0226BD84 000050e3
	beq      .loc_0226C6E8            ; 0226BD88 5602000a
	ldr      r0, [sl, #0x2c]          ; 0226BD8C 2c009ae5
	mov      r1, #0x6f                ; 0226BD90 6f10a0e3
	bl       Sub_020DFF58             ; 0226BD94 6fd0f9eb
	b        .loc_0226C0C0            ; 0226BD98 c80000ea
.loc_0226BD9C:
	ldr      r0, [sl, #0x2c]          ; 0226BD9C 2c009ae5
	mov      r1, #6                   ; 0226BDA0 0610a0e3
	mov      r2, fp                   ; 0226BDA4 0b20a0e1
	bl       Sub_020E0014             ; 0226BDA8 99d0f9eb
	cmp      r0, #0                   ; 0226BDAC 000050e3
	bne      .loc_0226C6E8            ; 0226BDB0 4c02001a
	ldr      r1, [sl, #0x38]          ; 0226BDB4 38109ae5
	ldr      r0, [sl, #0x2c]          ; 0226BDB8 2c009ae5
	add      r1, r1, #0x78            ; 0226BDBC 781081e2
	bl       Sub_020DFF58             ; 0226BDC0 64d0f9eb
	ldr      r0, [sl, #0x28]          ; 0226BDC4 28009ae5
	ldr      r1, [sl, #0x2c]          ; 0226BDC8 2c109ae5
	bl       Sub_0226B224             ; 0226BDCC 14fdffeb
	b        .loc_0226B8D0            ; 0226BDD0 befeffea
.loc_0226BDD4:
	mov      r4, #0                   ; 0226BDD4 0040a0e3
	mov      r5, r4                   ; 0226BDD8 0450a0e1
	ldr      r6, [sl, #0x38]          ; 0226BDDC 38609ae5
	bl       Thunk_0207B370           ; 0226BDE0 623df8eb
	cmp      r0, #0                   ; 0226BDE4 000050e3
	beq      .loc_0226BE48            ; 0226BDE8 1600000a
	bl       TouchGetX                ; 0226BDEC 6f3df8eb
	mov      r7, r0                   ; 0226BDF0 0070a0e1
	bl       TouchGetY                ; 0226BDF4 713df8eb
	mov      r2, r7                   ; 0226BDF8 0720a0e1
	mov      r3, r0                   ; 0226BDFC 0030a0e1
	ldr      r0, [sl, #0x2c]          ; 0226BE00 2c009ae5
	sub      r1, r4, #1               ; 0226BE04 011044e2
	bl       CacheMpu_020E00F0        ; 0226BE08 b8d0f9eb
	cmp      r0, #0                   ; 0226BE0C 000050e3
	blt      .loc_0226BEF0            ; 0226BE10 360000ba
	moveq    r5, #1                   ; 0226BE14 0150a003
	cmp      r0, #3                   ; 0226BE18 030050e3
	moveq    r6, #0                   ; 0226BE1C 0060a003
	cmp      r0, #4                   ; 0226BE20 040050e3
	moveq    r6, #1                   ; 0226BE24 0160a003
	cmp      r0, #5                   ; 0226BE28 050050e3
	moveq    r6, #2                   ; 0226BE2C 0260a003
	cmp      r0, #6                   ; 0226BE30 060050e3
	ldr      r0, [sl, #0x38]          ; 0226BE34 38009ae5
	moveq    r6, #3                   ; 0226BE38 0360a003
	cmp      r6, r0                   ; 0226BE3C 000056e1
	moveq    r4, #1                   ; 0226BE40 0140a003
	b        .loc_0226BEF0            ; 0226BE44 290000ea
.loc_0226BE48:
	bl       Thunk_0207A3E0           ; 0226BE48 6439f8eb
	and      r0, r0, #0x40            ; 0226BE4C 400000e2
	cmp      r0, #0x40                ; 0226BE50 400050e3
	bne      .loc_0226BE78            ; 0226BE54 0700001a
	cmp      r6, #0                   ; 0226BE58 000056e3
	movne    r0, r7                   ; 0226BE5C 0700a011
	bne      .loc_0226BE7C            ; 0226BE60 0500001a
	bl       PadGetPressed            ; 0226BE64 5539f8eb
	and      r0, r0, #0x40            ; 0226BE68 400000e2
	cmp      r0, #0x40                ; 0226BE6C 400050e3
	moveq    r0, r7                   ; 0226BE70 0700a001
	beq      .loc_0226BE7C            ; 0226BE74 0000000a
.loc_0226BE78:
	mov      r0, #0                   ; 0226BE78 0000a0e3
.loc_0226BE7C:
	cmp      r0, #0                   ; 0226BE7C 000050e3
	addne    r0, r6, #3               ; 0226BE80 03008612
	lsrne    r1, r0, #0x1f            ; 0226BE84 a01fa011
	rsbne    r0, r1, r0, lsl #30      ; 0226BE88 000f6110
	addne    r6, r1, r0, ror #30      ; 0226BE8C 606f8110
	bl       Thunk_0207A3E0           ; 0226BE90 5239f8eb
	and      r0, r0, #0x80            ; 0226BE94 800000e2
	cmp      r0, #0x80                ; 0226BE98 800050e3
	bne      .loc_0226BEC0            ; 0226BE9C 0700001a
	cmp      r6, #3                   ; 0226BEA0 030056e3
	movne    r0, #1                   ; 0226BEA4 0100a013
	bne      .loc_0226BEC4            ; 0226BEA8 0500001a
	bl       PadGetPressed            ; 0226BEAC 4339f8eb
	and      r0, r0, #0x80            ; 0226BEB0 800000e2
	cmp      r0, #0x80                ; 0226BEB4 800050e3
	moveq    r0, #1                   ; 0226BEB8 0100a003
	beq      .loc_0226BEC4            ; 0226BEBC 0000000a
.loc_0226BEC0:
	mov      r0, #0                   ; 0226BEC0 0000a0e3
.loc_0226BEC4:
	cmp      r0, #0                   ; 0226BEC4 000050e3
	addne    r0, r6, #5               ; 0226BEC8 05008612
	lsrne    r1, r0, #0x1f            ; 0226BECC a01fa011
	rsbne    r0, r1, r0, lsl #30      ; 0226BED0 000f6110
	addne    r6, r1, r0, ror #30      ; 0226BED4 606f8110
	bl       PadGetPressed            ; 0226BED8 3839f8eb
	tst      r0, #1                   ; 0226BEDC 010010e3
	movne    r4, #1                   ; 0226BEE0 0140a013
	bl       PadGetPressed            ; 0226BEE4 3539f8eb
	tst      r0, #2                   ; 0226BEE8 020010e3
	movne    r5, #1                   ; 0226BEEC 0150a013
.loc_0226BEF0:
	cmp      r5, #0                   ; 0226BEF0 000055e3
	beq      .loc_0226BF20            ; 0226BEF4 0900000a
	mov      r0, r8                   ; 0226BEF8 0800a0e1
	bl       SoundEffectPlay          ; 0226BEFC b480f8eb
	ldr      r0, [sl, #0x2c]          ; 0226BF00 2c009ae5
	mov      r1, #0x70                ; 0226BF04 7010a0e3
	bl       Sub_020DFF58             ; 0226BF08 12d0f9eb
	ldr      r0, [sl, #0x28]          ; 0226BF0C 28009ae5
	ldr      r1, [sl, #0x2c]          ; 0226BF10 2c109ae5
	bl       Sub_0226B224             ; 0226BF14 c2fcffeb
	rsb      r0, r8, #0xfc0           ; 0226BF18 3f0d68e2
	b        .loc_0226C68C            ; 0226BF1C da0100ea
.loc_0226BF20:
	cmp      r4, #0                   ; 0226BF20 000054e3
	beq      .loc_0226BF7C            ; 0226BF24 1400000a
	mov      r0, #1                   ; 0226BF28 0100a0e3
	bl       SoundEffectPlay          ; 0226BF2C a880f8eb
	ldr      r2, [sl, #0x1c]          ; 0226BF30 1c209ae5
	ldr      r0, [sl, #0x34]          ; 0226BF34 34009ae5
	ldr      r1, [sl, #0x38]          ; 0226BF38 38109ae5
	and      r2, r2, #1               ; 0226BF3C 012002e2
	bl       Sub_0226B260             ; 0226BF40 c6fcffeb
	str      r0, [sl, #0x3c]          ; 0226BF44 3c008ae5
	cmp      r0, #0                   ; 0226BF48 000050e3
	ldrne    r0, [pc, #0x4f8]         ; 0226BF4C f8049f15
	strne    r0, [sl, #0x20]          ; 0226BF50 20008a15
	bne      .loc_0226C6E8            ; 0226BF54 e301001a
	ldr      r1, [sl, #0x38]          ; 0226BF58 38109ae5
	ldr      r0, [sl, #0x2c]          ; 0226BF5C 2c009ae5
	add      r1, r1, #0x82            ; 0226BF60 821081e2
	bl       Sub_020DFF58             ; 0226BF64 fbcff9eb
	ldr      r0, [sl, #0x28]          ; 0226BF68 28009ae5
	ldr      r1, [sl, #0x2c]          ; 0226BF6C 2c109ae5
	bl       Sub_0226B224             ; 0226BF70 abfcffeb
	ldr      r0, [pc, #0x4d4]         ; 0226BF74 d4049fe5
	b        .loc_0226C68C            ; 0226BF78 c30100ea
.loc_0226BF7C:
	ldr      r0, [sl, #0x38]          ; 0226BF7C 38009ae5
	cmp      r6, r0                   ; 0226BF80 000056e1
	beq      .loc_0226C6E8            ; 0226BF84 d701000a
	mov      r0, #0                   ; 0226BF88 0000a0e3
	str      r6, [sl, #0x38]          ; 0226BF8C 38608ae5
	bl       SoundEffectStop          ; 0226BF90 d180f8eb
	mov      r0, #0                   ; 0226BF94 0000a0e3
	bl       SoundEffectPlay          ; 0226BF98 8d80f8eb
	ldr      r1, [sl, #0x38]          ; 0226BF9C 38109ae5
	ldr      r0, [sl, #0x2c]          ; 0226BFA0 2c009ae5
	add      r1, r1, #0x78            ; 0226BFA4 781081e2
	b        .loc_0226BB90            ; 0226BFA8 f8feffea
.loc_0226BFAC:
	ldr      r0, [sl, #0x2c]          ; 0226BFAC 2c009ae5
	mov      r1, #6                   ; 0226BFB0 0610a0e3
	mov      r2, fp                   ; 0226BFB4 0b20a0e1
	bl       Sub_020E0014             ; 0226BFB8 15d0f9eb
	cmp      r0, #0                   ; 0226BFBC 000050e3
	bne      .loc_0226C6E8            ; 0226BFC0 c801001a
	b        .loc_0226C3E4            ; 0226BFC4 060100ea
.loc_0226BFC8:
	ldr      r0, [sl, #0x2c]          ; 0226BFC8 2c009ae5
	mov      r1, sb                   ; 0226BFCC 0910a0e1
	mov      r2, r4                   ; 0226BFD0 0420a0e1
	bl       Sub_020E0014             ; 0226BFD4 0ed0f9eb
	cmp      r0, #0                   ; 0226BFD8 000050e3
	bne      .loc_0226C6E8            ; 0226BFDC c101001a
	ldr      r0, [sl, #0x2c]          ; 0226BFE0 2c009ae5
	mov      r2, r4                   ; 0226BFE4 0420a0e1
	mov      r1, fp                   ; 0226BFE8 0b10a0e1
	bl       Sub_020E0014             ; 0226BFEC 08d0f9eb
	cmp      r0, #0                   ; 0226BFF0 000050e3
	bne      .loc_0226C6E8            ; 0226BFF4 bb01001a
	ldr      r0, [sl, #0x2c]          ; 0226BFF8 2c009ae5
	mov      r2, r4                   ; 0226BFFC 0420a0e1
	mov      r1, #5                   ; 0226C000 0510a0e3
	bl       Sub_020E0014             ; 0226C004 02d0f9eb
	cmp      r0, #0                   ; 0226C008 000050e3
	bne      .loc_0226C6E8            ; 0226C00C b501001a
	ldr      r0, [sl, #0x2c]          ; 0226C010 2c009ae5
	mov      r2, r4                   ; 0226C014 0420a0e1
	mov      r1, #6                   ; 0226C018 0610a0e3
	bl       Sub_020E0014             ; 0226C01C fccff9eb
	cmp      r0, #0                   ; 0226C020 000050e3
	bne      .loc_0226C6E8            ; 0226C024 af01001a
	ldr      r2, [sl, #0x1c]          ; 0226C028 1c209ae5
	ldr      r0, [sl, #0x34]          ; 0226C02C 34009ae5
	ldr      r1, [sl, #0x38]          ; 0226C030 38109ae5
	and      r2, r2, #1               ; 0226C034 012002e2
	bl       Sub_0226B1F8             ; 0226C038 6efcffeb
	mov      r2, r0                   ; 0226C03C 0020a0e1
	mov      r1, r8                   ; 0226C040 0810a0e1
	ldr      r0, [sl, #0x30]          ; 0226C044 30009ae5
	sub      r3, r1, #3               ; 0226C048 033041e2
	bl       Sub_020E0288             ; 0226C04C 8dd0f9eb
	ldr      r0, [sl, #0x30]          ; 0226C050 30009ae5
	mov      r1, sb                   ; 0226C054 0910a0e1
.loc_0226C058:
	bl       Sub_020DFF58             ; 0226C058 becff9eb
	str      r5, [sl, #0x20]          ; 0226C05C 20508ae5
	b        .loc_0226C6E8            ; 0226C060 a00100ea
.loc_0226C064:
	bl       Sub_02111110             ; 0226C064 2994faeb
	; ptr 0x02273F78
	ldr      r0, [pc, #0x3d4]         ; 0226C068 d4039fe5
	bl       Sub_02111140             ; 0226C06C 3394faeb
	ldr      r1, [sl, #0x3c]          ; 0226C070 3c109ae5
	mov      r0, #0                   ; 0226C074 0000a0e3
	str      r1, [sp]                 ; 0226C078 00108de5
	ldr      r3, [pc, #0x3c4]         ; 0226C07C c4339fe5
	mov      r1, r0                   ; 0226C080 0010a0e1
	mov      r2, r0                   ; 0226C084 0020a0e1
	bl       Sub_021111B0             ; 0226C088 4894faeb
	mov      r1, #0                   ; 0226C08C 0010a0e3
	ldr      r0, [sl, #0x2c]          ; 0226C090 2c009ae5
	mov      r2, r1                   ; 0226C094 0120a0e1
	bl       Sub_020E01E0             ; 0226C098 50d0f9eb
	sub      r0, r5, #0x384           ; 0226C09C e10f45e2
	b        .loc_0226C68C            ; 0226C0A0 790100ea
.loc_0226C0A4:
	bl       Sub_02111304             ; 0226C0A4 9694faeb
	cmp      r0, #0                   ; 0226C0A8 000050e3
	beq      .loc_0226C6E8            ; 0226C0AC 8d01000a
	ldr      r0, [sl, #0x2c]          ; 0226C0B0 2c009ae5
	mov      r1, #0                   ; 0226C0B4 0010a0e3
	mov      r2, r7                   ; 0226C0B8 0720a0e1
	bl       Sub_020E01E0             ; 0226C0BC 47d0f9eb
.loc_0226C0C0:
	sub      r0, r6, #0xa             ; 0226C0C0 0a0046e2
	b        .loc_0226C68C            ; 0226C0C4 700100ea
.loc_0226C0C8:
	mov      r0, #0xe                 ; 0226C0C8 0e00a0e3
	bl       Sub_0226AE7C             ; 0226C0CC 6afbffeb
	mov      r4, r0                   ; 0226C0D0 0040a0e1
	mov      r0, #0xf                 ; 0226C0D4 0f00a0e3
	bl       Sub_0226AE7C             ; 0226C0D8 67fbffeb
	str      r0, [sp, #0xc]           ; 0226C0DC 0c008de5
	mov      r0, #0x10                ; 0226C0E0 1000a0e3
	bl       Sub_0226AE7C             ; 0226C0E4 64fbffeb
	str      r0, [sp, #0x10]          ; 0226C0E8 10008de5
	mov      r0, #0                   ; 0226C0EC 0000a0e3
	str      r0, [sp, #0x2c]          ; 0226C0F0 2c008de5
	str      r0, [sp, #0x30]          ; 0226C0F4 30008de5
	strb     r0, [sp, #0x38]          ; 0226C0F8 3800cde5
	str      r0, [sp, #0x3c]          ; 0226C0FC 3c008de5
	str      r0, [sp, #0x58]          ; 0226C100 58008de5
	orr      r0, r7, #0x10000         ; 0226C104 010887e3
	str      r0, [sp, #0x54]          ; 0226C108 54008de5
	mov      r0, #0                   ; 0226C10C 0000a0e3
	sub      r0, r0, #1               ; 0226C110 010040e2
	str      r0, [sp, #0x34]          ; 0226C114 34008de5
	add      r0, sl, #0x44            ; 0226C118 44008ae2
	str      r0, [sp, #0x50]          ; 0226C11C 50008de5
	strb     r8, [sp, #0x3a]          ; 0226C120 3a80cde5
	mov      r1, r4                   ; 0226C124 0410a0e1
	strb     r7, [sp, #0x39]          ; 0226C128 3970cde5
	str      r7, [sp, #0x40]          ; 0226C12C 40708de5
	str      r7, [sp, #0x44]          ; 0226C130 44708de5
	add      r0, sp, #0x2c            ; 0226C134 2c008de2
	add      r2, sp, #0xc             ; 0226C138 0c208de2
	bl       MsgWindowOpen            ; 0226C13C 5fb3f8eb
	mov      r1, #0                   ; 0226C140 0010a0e3
	ldr      r0, [sl, #0x2c]          ; 0226C144 2c009ae5
	mov      r2, r1                   ; 0226C148 0120a0e1
	bl       Sub_020E01E0             ; 0226C14C 23d0f9eb
	b        .loc_0226C1EC            ; 0226C150 250000ea
.loc_0226C154:
	bl       MsgWindowIsClosed        ; 0226C154 83baf8eb
	cmp      r0, #0                   ; 0226C158 000050e3
	beq      .loc_0226C6E8            ; 0226C15C 6101000a
	ldr      r0, [sl, #0x44]          ; 0226C160 44009ae5
	cmp      r0, #0                   ; 0226C164 000050e3
	ldreq    r0, [pc, #0x2b8]         ; 0226C168 b8029f05
	streq    r8, [sl, #0x48]          ; 0226C16C 48808a05
	streq    r0, [sl, #0x20]          ; 0226C170 20008a05
	subne    r0, r4, #0x820           ; 0226C174 820e4412
	b        .loc_0226C624            ; 0226C178 290100ea
.loc_0226C17C:
	ldr      r0, [sl, #0x2c]          ; 0226C17C 2c009ae5
	mov      r1, #0x6e                ; 0226C180 6e10a0e3
	bl       Sub_020DFF58             ; 0226C184 73cff9eb
	ldr      r0, [sl, #0x2c]          ; 0226C188 2c009ae5
	mov      r1, #0                   ; 0226C18C 0010a0e3
	mov      r2, r7                   ; 0226C190 0720a0e1
	bl       Sub_020E01E0             ; 0226C194 11d0f9eb
	ldr      r0, [sl, #0x30]          ; 0226C198 30009ae5
	mov      r1, fp                   ; 0226C19C 0b10a0e1
	bl       Sub_020DFF58             ; 0226C1A0 6ccff9eb
	mov      r0, #0xfa0               ; 0226C1A4 fa0ea0e3
	b        .loc_0226C68C            ; 0226C1A8 370100ea
.loc_0226C1AC:
	ldr      r0, [sl, #0x2c]          ; 0226C1AC 2c009ae5
	mov      r1, #0xd3                ; 0226C1B0 d310a0e3
	b        .loc_0226C058            ; 0226C1B4 a7ffffea
.loc_0226C1B8:
	ldr      r0, [sl, #0x2c]          ; 0226C1B8 2c009ae5
	mov      r1, #9                   ; 0226C1BC 0910a0e3
	mov      r2, fp                   ; 0226C1C0 0b20a0e1
	bl       Sub_020E0014             ; 0226C1C4 92cff9eb
	cmp      r0, #0                   ; 0226C1C8 000050e3
	bne      .loc_0226C6E8            ; 0226C1CC 4501001a
	ldr      r1, [sl, #0x38]          ; 0226C1D0 38109ae5
	ldr      r0, [sl, #0x2c]          ; 0226C1D4 2c009ae5
	add      r1, r1, #0xdc            ; 0226C1D8 dc1081e2
	bl       Sub_020DFF58             ; 0226C1DC 5dcff9eb
	ldr      r0, [sl, #0x28]          ; 0226C1E0 28009ae5
	ldr      r1, [sl, #0x2c]          ; 0226C1E4 2c109ae5
	bl       Sub_0226B224             ; 0226C1E8 0dfcffeb
.loc_0226C1EC:
	add      r0, r5, #0xa             ; 0226C1EC 0a0085e2
	b        .loc_0226C68C            ; 0226C1F0 250100ea
.loc_0226C1F4:
	mov      r4, #0                   ; 0226C1F4 0040a0e3
	mov      r5, r4                   ; 0226C1F8 0450a0e1
	ldr      r6, [sl, #0x38]          ; 0226C1FC 38609ae5
	bl       Thunk_0207B370           ; 0226C200 5a3cf8eb
	cmp      r0, #0                   ; 0226C204 000050e3
	beq      .loc_0226C268            ; 0226C208 1600000a
	bl       TouchGetX                ; 0226C20C 673cf8eb
	mov      r7, r0                   ; 0226C210 0070a0e1
	bl       TouchGetY                ; 0226C214 693cf8eb
	mov      r2, r7                   ; 0226C218 0720a0e1
	mov      r3, r0                   ; 0226C21C 0030a0e1
	ldr      r0, [sl, #0x2c]          ; 0226C220 2c009ae5
	sub      r1, r4, #1               ; 0226C224 011044e2
	bl       CacheMpu_020E00F0        ; 0226C228 b0cff9eb
	cmp      r0, #0                   ; 0226C22C 000050e3
	blt      .loc_0226C310            ; 0226C230 360000ba
	moveq    r5, #1                   ; 0226C234 0150a003
	cmp      r0, #7                   ; 0226C238 070050e3
	moveq    r6, #0                   ; 0226C23C 0060a003
	cmp      r0, #8                   ; 0226C240 080050e3
	moveq    r6, #1                   ; 0226C244 0160a003
	cmp      r0, #9                   ; 0226C248 090050e3
	moveq    r6, #2                   ; 0226C24C 0260a003
	cmp      r0, #0xa                 ; 0226C250 0a0050e3
	ldr      r0, [sl, #0x38]          ; 0226C254 38009ae5
	moveq    r6, #3                   ; 0226C258 0360a003
	cmp      r6, r0                   ; 0226C25C 000056e1
	moveq    r4, #1                   ; 0226C260 0140a003
	b        .loc_0226C310            ; 0226C264 290000ea
.loc_0226C268:
	bl       Thunk_0207A3E0           ; 0226C268 5c38f8eb
	and      r0, r0, #0x40            ; 0226C26C 400000e2
	cmp      r0, #0x40                ; 0226C270 400050e3
	bne      .loc_0226C298            ; 0226C274 0700001a
	cmp      r6, #0                   ; 0226C278 000056e3
	movne    r0, r7                   ; 0226C27C 0700a011
	bne      .loc_0226C29C            ; 0226C280 0500001a
	bl       PadGetPressed            ; 0226C284 4d38f8eb
	and      r0, r0, #0x40            ; 0226C288 400000e2
	cmp      r0, #0x40                ; 0226C28C 400050e3
	moveq    r0, r7                   ; 0226C290 0700a001
	beq      .loc_0226C29C            ; 0226C294 0000000a
.loc_0226C298:
	mov      r0, #0                   ; 0226C298 0000a0e3
.loc_0226C29C:
	cmp      r0, #0                   ; 0226C29C 000050e3
	addne    r0, r6, #3               ; 0226C2A0 03008612
	lsrne    r1, r0, #0x1f            ; 0226C2A4 a01fa011
	rsbne    r0, r1, r0, lsl #30      ; 0226C2A8 000f6110
	addne    r6, r1, r0, ror #30      ; 0226C2AC 606f8110
	bl       Thunk_0207A3E0           ; 0226C2B0 4a38f8eb
	and      r0, r0, #0x80            ; 0226C2B4 800000e2
	cmp      r0, #0x80                ; 0226C2B8 800050e3
	bne      .loc_0226C2E0            ; 0226C2BC 0700001a
	cmp      r6, #3                   ; 0226C2C0 030056e3
	movne    r0, #1                   ; 0226C2C4 0100a013
	bne      .loc_0226C2E4            ; 0226C2C8 0500001a
	bl       PadGetPressed            ; 0226C2CC 3b38f8eb
	and      r0, r0, #0x80            ; 0226C2D0 800000e2
	cmp      r0, #0x80                ; 0226C2D4 800050e3
	moveq    r0, #1                   ; 0226C2D8 0100a003
	beq      .loc_0226C2E4            ; 0226C2DC 0000000a
.loc_0226C2E0:
	mov      r0, #0                   ; 0226C2E0 0000a0e3
.loc_0226C2E4:
	cmp      r0, #0                   ; 0226C2E4 000050e3
	addne    r0, r6, #5               ; 0226C2E8 05008612
	lsrne    r1, r0, #0x1f            ; 0226C2EC a01fa011
	rsbne    r0, r1, r0, lsl #30      ; 0226C2F0 000f6110
	addne    r6, r1, r0, ror #30      ; 0226C2F4 606f8110
	bl       PadGetPressed            ; 0226C2F8 3038f8eb
	tst      r0, #1                   ; 0226C2FC 010010e3
	movne    r4, #1                   ; 0226C300 0140a013
	bl       PadGetPressed            ; 0226C304 2d38f8eb
	tst      r0, #2                   ; 0226C308 020010e3
	movne    r5, #1                   ; 0226C30C 0150a013
.loc_0226C310:
	cmp      r5, #0                   ; 0226C310 000055e3
	beq      .loc_0226C340            ; 0226C314 0900000a
	mov      r0, #2                   ; 0226C318 0200a0e3
	bl       SoundEffectPlay          ; 0226C31C ac7ff8eb
	ldr      r0, [sl, #0x2c]          ; 0226C320 2c009ae5
	mov      r1, #0xd4                ; 0226C324 d410a0e3
	bl       Sub_020DFF58             ; 0226C328 0acff9eb
	ldr      r0, [sl, #0x28]          ; 0226C32C 28009ae5
	ldr      r1, [sl, #0x2c]          ; 0226C330 2c109ae5
	bl       Sub_0226B224             ; 0226C334 bafbffeb
	ldr      r0, [pc, #0x114]         ; 0226C338 14019fe5
	b        .loc_0226C68C            ; 0226C33C d20000ea
.loc_0226C340:
	cmp      r4, #0                   ; 0226C340 000054e3
	beq      .loc_0226C39C            ; 0226C344 1400000a
	mov      r0, #1                   ; 0226C348 0100a0e3
	bl       SoundEffectPlay          ; 0226C34C a07ff8eb
	ldr      r2, [sl, #0x1c]          ; 0226C350 1c209ae5
	ldr      r0, [sl, #0x34]          ; 0226C354 34009ae5
	ldr      r1, [sl, #0x38]          ; 0226C358 38109ae5
	and      r2, r2, #1               ; 0226C35C 012002e2
	bl       Sub_0226B260             ; 0226C360 befbffeb
	str      r0, [sl, #0x3c]          ; 0226C364 3c008ae5
	cmp      r0, #0                   ; 0226C368 000050e3
	movne    r0, #0x1f40              ; 0226C36C 7d0da013
	strne    r0, [sl, #0x20]          ; 0226C370 20008a15
	bne      .loc_0226C6E8            ; 0226C374 db00001a
	ldr      r1, [sl, #0x38]          ; 0226C378 38109ae5
	ldr      r0, [sl, #0x2c]          ; 0226C37C 2c009ae5
	add      r1, r1, #0xe6            ; 0226C380 e61081e2
	bl       Sub_020DFF58             ; 0226C384 f3cef9eb
	ldr      r0, [sl, #0x28]          ; 0226C388 28009ae5
	ldr      r1, [sl, #0x2c]          ; 0226C38C 2c109ae5
	bl       Sub_0226B224             ; 0226C390 a3fbffeb
	mov      r0, #0x1b80              ; 0226C394 6e0da0e3
	b        .loc_0226C68C            ; 0226C398 bb0000ea
.loc_0226C39C:
	ldr      r0, [sl, #0x38]          ; 0226C39C 38009ae5
	cmp      r6, r0                   ; 0226C3A0 000056e1
	beq      .loc_0226C6E8            ; 0226C3A4 cf00000a
	mov      r0, #0                   ; 0226C3A8 0000a0e3
	str      r6, [sl, #0x38]          ; 0226C3AC 38608ae5
	bl       SoundEffectStop          ; 0226C3B0 c97ff8eb
	mov      r0, #0                   ; 0226C3B4 0000a0e3
	bl       SoundEffectPlay          ; 0226C3B8 857ff8eb
	ldr      r1, [sl, #0x38]          ; 0226C3BC 38109ae5
	ldr      r0, [sl, #0x2c]          ; 0226C3C0 2c009ae5
	add      r1, r1, #0xdc            ; 0226C3C4 dc1081e2
	b        .loc_0226BB90            ; 0226C3C8 f0fdffea
.loc_0226C3CC:
	ldr      r0, [sl, #0x2c]          ; 0226C3CC 2c009ae5
	mov      r1, #9                   ; 0226C3D0 0910a0e3
	mov      r2, fp                   ; 0226C3D4 0b20a0e1
	bl       Sub_020E0014             ; 0226C3D8 0dcff9eb
	cmp      r0, #0                   ; 0226C3DC 000050e3
	bne      .loc_0226C6E8            ; 0226C3E0 c000001a
.loc_0226C3E4:
	ldr      r0, [sl, #0x2c]          ; 0226C3E4 2c009ae5
	mov      r1, #0xa                 ; 0226C3E8 0a10a0e3
	bl       Sub_020DFF58             ; 0226C3EC d9cef9eb
	ldr      r0, [sl, #0x30]          ; 0226C3F0 30009ae5
	mov      r1, r8                   ; 0226C3F4 0810a0e1
	bl       Sub_020DFF58             ; 0226C3F8 d6cef9eb
	mov      r0, #0x3e8               ; 0226C3FC fa0fa0e3
	b        .loc_0226C68C            ; 0226C400 a10000ea
	.word    0x02273FAC          ; 0226C404
	.word    0x00001770          ; 0226C408
	.word    0x000003F2          ; 0226C40C
	.word    0x00000834          ; 0226C410
	.word    0x00000FB4          ; 0226C414
	.word    0x00000BC2          ; 0226C418
	.word    0x00001FA4          ; 0226C41C
	.word    0x00001B62          ; 0226C420
	.word    0x0000271A          ; 0226C424
	.word    0x00002AF8          ; 0226C428
	.word    0x02273F7C          ; 0226C42C
	.word    0x02273FB8          ; 0226C430
	.word    0x02274028          ; 0226C434
	.word    0x022740E8          ; 0226C438
	.word    0x00000BB8          ; 0226C43C
	.word    0x00000406          ; 0226C440
	.word    0x02273F78          ; 0226C444
	.word    0x00000501          ; 0226C448
	.word    0x00001388          ; 0226C44C
	.word    0x00000FC8          ; 0226C450
	.word    0x00001B76          ; 0226C454
.loc_0226C458:
	ldr      r0, [sl, #0x2c]          ; 0226C458 2c009ae5
	mov      r2, r6                   ; 0226C45C 0620a0e1
	mov      r1, #7                   ; 0226C460 0710a0e3
	bl       Sub_020E0014             ; 0226C464 eacef9eb
	cmp      r0, #0                   ; 0226C468 000050e3
	bne      .loc_0226C6E8            ; 0226C46C 9d00001a
	ldr      r0, [sl, #0x2c]          ; 0226C470 2c009ae5
	mov      r2, r6                   ; 0226C474 0620a0e1
	mov      r1, #8                   ; 0226C478 0810a0e3
	bl       Sub_020E0014             ; 0226C47C e4cef9eb
	cmp      r0, #0                   ; 0226C480 000050e3
	bne      .loc_0226C6E8            ; 0226C484 9700001a
	ldr      r0, [sl, #0x2c]          ; 0226C488 2c009ae5
	mov      r2, r6                   ; 0226C48C 0620a0e1
	mov      r1, #0xa                 ; 0226C490 0a10a0e3
	bl       Sub_020E0014             ; 0226C494 decef9eb
	cmp      r0, #0                   ; 0226C498 000050e3
	bne      .loc_0226C6E8            ; 0226C49C 9100001a
	ldr      r0, [sl, #0x2c]          ; 0226C4A0 2c009ae5
	mov      r2, r6                   ; 0226C4A4 0620a0e1
	mov      r1, #9                   ; 0226C4A8 0910a0e3
	bl       Sub_020E0014             ; 0226C4AC d8cef9eb
	cmp      r0, #0                   ; 0226C4B0 000050e3
	bne      .loc_0226C6E8            ; 0226C4B4 8b00001a
	ldr      r2, [sl, #0x1c]          ; 0226C4B8 1c209ae5
	ldr      r0, [sl, #0x34]          ; 0226C4BC 34009ae5
	ldr      r1, [sl, #0x38]          ; 0226C4C0 38109ae5
	and      r2, r2, #1               ; 0226C4C4 012002e2
	bl       Sub_0226B1F8             ; 0226C4C8 4afbffeb
	mov      r2, r0                   ; 0226C4CC 0020a0e1
	mov      r1, r8                   ; 0226C4D0 0810a0e1
	ldr      r0, [sl, #0x30]          ; 0226C4D4 30009ae5
	sub      r3, r1, #3               ; 0226C4D8 033041e2
	bl       Sub_020E0288             ; 0226C4DC 69cff9eb
	ldr      r0, [sl, #0x30]          ; 0226C4E0 30009ae5
	mov      r1, sb                   ; 0226C4E4 0910a0e1
	bl       Sub_020DFF58             ; 0226C4E8 9acef9eb
	add      r0, r4, #0x384           ; 0226C4EC e10f84e2
	b        .loc_0226C68C            ; 0226C4F0 650000ea
.loc_0226C4F4:
	bl       Sub_02111110             ; 0226C4F4 0593faeb
	; ptr 0x02273F78
	ldr      r0, [pc, #-0xbc]         ; 0226C4F8 bc001fe5
	bl       Sub_02111140             ; 0226C4FC 0f93faeb
	ldr      r1, [sl, #0x3c]          ; 0226C500 3c109ae5
	mov      r0, #0                   ; 0226C504 0000a0e3
	str      r1, [sp]                 ; 0226C508 00108de5
	ldr      r3, [pc, #-0xcc]         ; 0226C50C cc301fe5
	mov      r1, r0                   ; 0226C510 0010a0e1
	mov      r2, r0                   ; 0226C514 0020a0e1
	bl       Sub_021111B0             ; 0226C518 2493faeb
	mov      r1, #0                   ; 0226C51C 0010a0e3
	ldr      r0, [sl, #0x2c]          ; 0226C520 2c009ae5
	mov      r2, r1                   ; 0226C524 0120a0e1
	b        .loc_0226BCAC            ; 0226C528 dffdffea
.loc_0226C52C:
	bl       Sub_02111304             ; 0226C52C 7493faeb
	cmp      r0, #0                   ; 0226C530 000050e3
	beq      .loc_0226C6E8            ; 0226C534 6b00000a
	ldr      r0, [sl, #0x2c]          ; 0226C538 2c009ae5
	mov      r1, #0                   ; 0226C53C 0010a0e3
	mov      r2, r7                   ; 0226C540 0720a0e1
	bl       Sub_020E01E0             ; 0226C544 25cff9eb
	ldr      r0, [pc, #-0x130]        ; 0226C548 30011fe5
	b        .loc_0226C68C            ; 0226C54C 4e0000ea
.loc_0226C550:
	mov      r4, #0xe                 ; 0226C550 0e40a0e3
	mov      r0, r4                   ; 0226C554 0400a0e1
	bl       Sub_0226AE7C             ; 0226C558 47faffeb
	mov      r5, r0                   ; 0226C55C 0050a0e1
	mov      r0, #0xf                 ; 0226C560 0f00a0e3
	bl       Sub_0226AE7C             ; 0226C564 44faffeb
	str      r0, [sp, #0xc]           ; 0226C568 0c008de5
	mov      r0, #0x10                ; 0226C56C 1000a0e3
	bl       Sub_0226AE7C             ; 0226C570 41faffeb
	str      r0, [sp, #0x10]          ; 0226C574 10008de5
	mov      r0, #0                   ; 0226C578 0000a0e3
	str      r0, [sp, #0x2c]          ; 0226C57C 2c008de5
	str      r0, [sp, #0x30]          ; 0226C580 30008de5
	strb     r0, [sp, #0x38]          ; 0226C584 3800cde5
	str      r0, [sp, #0x3c]          ; 0226C588 3c008de5
	str      r0, [sp, #0x58]          ; 0226C58C 58008de5
	sub      r0, r0, #1               ; 0226C590 010040e2
	str      r0, [sp, #0x34]          ; 0226C594 34008de5
	add      r0, sl, #0x44            ; 0226C598 44008ae2
	str      r0, [sp, #0x50]          ; 0226C59C 50008de5
	orr      r0, r7, #0x10000         ; 0226C5A0 010887e3
	str      r0, [sp, #0x54]          ; 0226C5A4 54008de5
	strb     r8, [sp, #0x3a]          ; 0226C5A8 3a80cde5
	mov      r1, r5                   ; 0226C5AC 0510a0e1
	strb     r7, [sp, #0x39]          ; 0226C5B0 3970cde5
	str      r7, [sp, #0x40]          ; 0226C5B4 40708de5
	str      r7, [sp, #0x44]          ; 0226C5B8 44708de5
	add      r0, sp, #0x2c            ; 0226C5BC 2c008de2
	add      r2, sp, #0xc             ; 0226C5C0 0c208de2
	bl       MsgWindowOpen            ; 0226C5C4 3db2f8eb
	mov      r1, #0                   ; 0226C5C8 0010a0e3
	ldr      r0, [sl, #0x2c]          ; 0226C5CC 2c009ae5
	mov      r2, r1                   ; 0226C5D0 0120a0e1
	bl       Sub_020E01E0             ; 0226C5D4 01cff9eb
	ldr      r0, [sl, #0x2c]          ; 0226C5D8 2c009ae5
	mov      r2, r7                   ; 0226C5DC 0720a0e1
	mov      r1, #0xb                 ; 0226C5E0 0b10a0e3
	bl       Sub_020E01E0             ; 0226C5E4 fdcef9eb
	rsb      r0, r4, #0x2340          ; 0226C5E8 8d0d64e2
	b        .loc_0226C68C            ; 0226C5EC 260000ea
.loc_0226C5F0:
	bl       MsgWindowIsClosed        ; 0226C5F0 5cb9f8eb
	cmp      r0, #0                   ; 0226C5F4 000050e3
	beq      .loc_0226C6E8            ; 0226C5F8 3a00000a
	ldr      r0, [sl, #0x2c]          ; 0226C5FC 2c009ae5
	mov      r1, #0xb                 ; 0226C600 0b10a0e3
	mov      r2, #0                   ; 0226C604 0020a0e3
	bl       Sub_020E01E0             ; 0226C608 f4cef9eb
	ldr      r0, [sl, #0x44]          ; 0226C60C 44009ae5
	cmp      r0, #0                   ; 0226C610 000050e3
	ldreq    r0, [pc, #-0x1f4]        ; 0226C614 f4011f05
	streq    r8, [sl, #0x48]          ; 0226C618 48808a05
	streq    r0, [sl, #0x20]          ; 0226C61C 20008a05
	addne    r0, r4, #0x398           ; 0226C620 e60f8412
.loc_0226C624:
	strne    r0, [sl, #0x20]          ; 0226C624 20008a15
	b        .loc_0226C6E8            ; 0226C628 2e0000ea
.loc_0226C62C:
	ldr      r0, [sl, #0x2c]          ; 0226C62C 2c009ae5
	mov      r1, #0xd2                ; 0226C630 d210a0e3
	bl       Sub_020DFF58             ; 0226C634 47cef9eb
	ldr      r0, [sl, #0x2c]          ; 0226C638 2c009ae5
	mov      r1, #0                   ; 0226C63C 0010a0e3
	mov      r2, r7                   ; 0226C640 0720a0e1
	bl       Sub_020E01E0             ; 0226C644 e5cef9eb
	ldr      r0, [sl, #0x30]          ; 0226C648 30009ae5
	mov      r1, fp                   ; 0226C64C 0b10a0e1
	bl       Sub_020DFF58             ; 0226C650 40cef9eb
	add      r0, r5, #0x3e8           ; 0226C654 fa0f85e2
	b        .loc_0226C68C            ; 0226C658 0b0000ea
.loc_0226C65C:
	ldr      r0, [sl, #0x1c]          ; 0226C65C 1c009ae5
	tst      r0, #1                   ; 0226C660 010010e3
	ldr      r0, [sl, #0x54]          ; 0226C664 54009ae5
	movne    r2, r7                   ; 0226C668 0720a011
	str      r0, [sp]                 ; 0226C66C 00008de5
	ldr      r0, [sl, #0x34]          ; 0226C670 34009ae5
	ldr      r1, [sl, #0x38]          ; 0226C674 38109ae5
	ldr      r3, [sl, #0x50]          ; 0226C678 50309ae5
	moveq    r2, #0                   ; 0226C67C 0020a003
	bl       Sub_0226B118             ; 0226C680 a4faffeb
	ldr      r0, [pc, #0x68]          ; 0226C684 68009fe5
	str      r8, [sl, #0x48]          ; 0226C688 48808ae5
.loc_0226C68C:
	str      r0, [sl, #0x20]          ; 0226C68C 20008ae5
	b        .loc_0226C6E8            ; 0226C690 140000ea
.loc_0226C694:
	mov      r2, #0                   ; 0226C694 0020a0e3
	sub      r3, r2, #1               ; 0226C698 013042e2
	mov      r0, sb                   ; 0226C69C 0900a0e1
	mov      r1, r7                   ; 0226C6A0 0710a0e1
	bl       ScreenEffectStart        ; 0226C6A4 5034f8eb
	add      r0, r6, #0x7d0           ; 0226C6A8 7d0e86e2
	b        .loc_0226C68C            ; 0226C6AC f6ffffea
.loc_0226C6B0:
	mov      r0, sb                   ; 0226C6B0 0900a0e1
	bl       ScreenEffectIsIdle       ; 0226C6B4 9934f8eb
	cmp      r0, #0                   ; 0226C6B8 000050e3
	beq      .loc_0226C6E8            ; 0226C6BC 0900000a
	ldr      r0, [sl, #0x2c]          ; 0226C6C0 2c009ae5
	bl       Sub_020DFFD8             ; 0226C6C4 43cef9eb
	ldr      r0, [sl, #0x30]          ; 0226C6C8 30009ae5
	bl       Sub_020DFFD8             ; 0226C6CC 41cef9eb
	ldr      r0, [sl, #0x28]          ; 0226C6D0 28009ae5
	bl       Sub_02110AF4             ; 0226C6D4 0691faeb
	ldr      r0, [sl, #0x24]          ; 0226C6D8 24009ae5
	bl       Sub_02106358             ; 0226C6DC 1d67faeb
	mov      r0, sl                   ; 0226C6E0 0a00a0e1
	bl       TaskDelete               ; 0226C6E4 8b32f8eb
.loc_0226C6E8:
	mov      r0, #1                   ; 0226C6E8 0100a0e3
	add      sp, sp, #0x78            ; 0226C6EC 78d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226C6F0 f88fbde8
	.word    0x00002EE0          ; 0226C6F4


NetSub_0226C6F8::
; Leaf function (calls nothing)
; arm at 0x0226C6F8, 0x58 bytes
; called from 1 known site(s)
	.arm
	asr      r2, r0, #2               ; 0226C6F8 4021a0e1
	add      r0, r0, r2, lsr #29      ; 0226C6FC a20e80e0
	asr      r2, r1, #2               ; 0226C700 4121a0e1
	asr      r3, r0, #3               ; 0226C704 c031a0e1
	add      r0, r1, r2, lsr #29      ; 0226C708 a20e81e0
	cmp      r3, #3                   ; 0226C70C 030053e3
	asr      r0, r0, #3               ; 0226C710 c001a0e1
	blt      .loc_0226C720            ; 0226C714 010000ba
	cmp      r3, #0x1e                ; 0226C718 1e0053e3
	ble      .loc_0226C728            ; 0226C71C 010000da
.loc_0226C720:
	mvn      r0, #0                   ; 0226C720 0000e0e3
	bx       lr                       ; 0226C724 1eff2fe1
.loc_0226C728:
	cmp      r0, #0xa                 ; 0226C728 0a0050e3
	blt      .loc_0226C738            ; 0226C72C 010000ba
	cmp      r0, #0x12                ; 0226C730 120050e3
	ble      .loc_0226C740            ; 0226C734 010000da
.loc_0226C738:
	mvn      r0, #0                   ; 0226C738 0000e0e3
	bx       lr                       ; 0226C73C 1eff2fe1
.loc_0226C740:
	sub      r0, r0, #0xa             ; 0226C740 0a0040e2
	add      r0, r0, r0, lsr #31      ; 0226C744 a00f80e0
	asr      r0, r0, #1               ; 0226C748 c000a0e1
	bx       lr                       ; 0226C74C 1eff2fe1


Sub_0226C750::
; General logic (not yet identified)
; arm at 0x0226C750, 0x130 bytes
; calls: Sub_0226AEE8, Sub_02266B3C, Sub_02269FF0, Sub_0226A11C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0226C750 f8432de9
	sub      sp, sp, #8               ; 0226C754 08d04de2
	ldr      sb, [pc, #0x110]         ; 0226C758 10919fe5
	mov      r8, r0                   ; 0226C75C 0080a0e1
	ldr      r0, [sb]                 ; 0226C760 000099e5
	mov      r7, r1                   ; 0226C764 0170a0e1
	cmp      r0, #0                   ; 0226C768 000050e3
	mov      r6, r2                   ; 0226C76C 0260a0e1
	mov      r5, r3                   ; 0226C770 0350a0e1
	addne    sp, sp, #8               ; 0226C774 08d08d12
	movne    r0, #0                   ; 0226C778 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226C77C f883bd18
	; func pointer
	ldr      r0, [pc, #0xec]          ; 0226C780 ec009fe5
	; func pointer
	ldr      r1, [pc, #0xec]          ; 0226C784 ec109fe5
	mov      r2, #0x200               ; 0226C788 022ca0e3
	bl       CacheMpu_02079040        ; 0226C78C 2b32f8eb
	mov      r4, r0                   ; 0226C790 0040a0e1
	ldr      r1, [r4, #0x14]          ; 0226C794 141094e5
	mov      r0, #0xe                 ; 0226C798 0e00a0e3
	str      r1, [sb]                 ; 0226C79C 001089e5
	bl       ModeChange               ; 0226C7A0 d95cf8eb
	str      r7, [r4, #0x2c]          ; 0226C7A4 2c7084e5
	str      r6, [r4, #0x30]          ; 0226C7A8 306084e5
	mov      r7, #0                   ; 0226C7AC 0070a0e3
	ldr      r0, [sp, #0x28]          ; 0226C7B0 28009de5
	str      r5, [r4, #0x24]          ; 0226C7B4 245084e5
	str      r0, [r4, #0x28]          ; 0226C7B8 280084e5
	str      r8, [r4, #0x38]          ; 0226C7BC 388084e5
	str      r7, [r8]                 ; 0226C7C0 007088e5
	str      r7, [r4, #0x34]          ; 0226C7C4 347084e5
	str      r7, [r4, #0x1c]          ; 0226C7C8 1c7084e5
	str      r7, [r4, #0x48]          ; 0226C7CC 487084e5
	str      r7, [r4, #0x4c]          ; 0226C7D0 4c7084e5
	sub      r6, r7, #1               ; 0226C7D4 016047e2
	str      r6, [r4, #0x40]          ; 0226C7D8 406084e5
	str      r6, [r4, #0x44]          ; 0226C7DC 446084e5
	str      r7, [r4, #0x54]          ; 0226C7E0 547084e5
	ldr      r5, [r4, #0x30]          ; 0226C7E4 305094e5
	mov      r0, r5                   ; 0226C7E8 0500a0e1
	bl       Sub_0226AEE8             ; 0226C7EC bdf9ffeb
	mov      r2, r5                   ; 0226C7F0 0520a0e1
	mov      r5, #1                   ; 0226C7F4 0150a0e3
	mov      r1, r0                   ; 0226C7F8 0010a0e1
	mov      r0, r5                   ; 0226C7FC 0500a0e1
	bl       Sub_02266B3C             ; 0226C800 cde8ffeb
	str      r7, [sp]                 ; 0226C804 00708de5
	mov      r0, r5                   ; 0226C808 0500a0e1
	mov      r1, r6                   ; 0226C80C 0610a0e1
	mov      r2, r6                   ; 0226C810 0620a0e1
	mov      r3, #0xf                 ; 0226C814 0f30a0e3
	str      r7, [sp, #4]             ; 0226C818 04708de5
	bl       Sub_02269FF0             ; 0226C81C f3f5ffeb
	mov      r0, r7                   ; 0226C820 0700a0e1
	bl       Sub_0226A11C             ; 0226C824 3cf6ffeb
	ldr      r0, [pc, #0x4c]          ; 0226C828 4c009fe5
	mov      r1, #0x7a                ; 0226C82C 7a10a0e3
	ldr      r0, [r0]                 ; 0226C830 000090e5
	mov      r2, #4                   ; 0226C834 0420a0e3
	bl       HeapAlloc                ; 0226C838 a3eff6eb
	movs     r6, r0                   ; 0226C83C 0060b0e1
	beq      .loc_0226C848            ; 0226C840 0000000a
	bl       AllocCountInc            ; 0226C844 3336f8eb
.loc_0226C848:
	mov      r5, #0                   ; 0226C848 0050a0e3
	mov      r0, r6                   ; 0226C84C 0600a0e1
	mov      r1, r5                   ; 0226C850 0510a0e1
	mov      r2, #0x7a                ; 0226C854 7a20a0e3
	str      r6, [r4, #0x60]          ; 0226C858 606084e5
	bl       MiCpuFill8               ; 0226C85C c96df6eb
	str      r5, [r4, #0x64]          ; 0226C860 645084e5
	mov      r0, #1                   ; 0226C864 0100a0e3
	add      sp, sp, #8               ; 0226C868 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226C86C f883bde8
	.word    0x02278364          ; 0226C870
	; func pointer -> Format_0226C914
	.word    0x0226C914          ; 0226C874
	; func pointer -> Format_0226C924
	.word    0x0226C924          ; 0226C878
	.word    0x02173614          ; 0226C87C


Sub_0226C880::
; Leaf function (calls nothing)
; arm at 0x0226C880, 0x94 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0226C880 f0412de9
	ldr      r5, [pc, #0x7c]          ; 0226C884 7c509fe5
	mov      r4, r0                   ; 0226C888 0040a0e1
	ldr      r0, [r5]                 ; 0226C88C 000095e5
	mov      r8, r1                   ; 0226C890 0180a0e1
	cmp      r0, #0                   ; 0226C894 000050e3
	mov      r7, r2                   ; 0226C898 0270a0e1
	movne    r0, #0                   ; 0226C89C 0000a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0226C8A0 f081bd18
	; func pointer
	ldr      r0, [pc, #0x60]          ; 0226C8A4 60009fe5
	; func pointer
	ldr      r1, [pc, #0x60]          ; 0226C8A8 60109fe5
	mov      r2, #0x200               ; 0226C8AC 022ca0e3
	bl       CacheMpu_02079040        ; 0226C8B0 e231f8eb
	mov      r6, r0                   ; 0226C8B4 0060a0e1
	ldr      r1, [r6, #0x14]          ; 0226C8B8 141096e5
	mov      r0, #0xe                 ; 0226C8BC 0e00a0e3
	str      r1, [r5]                 ; 0226C8C0 001085e5
	bl       ModeChange               ; 0226C8C4 905cf8eb
	str      r8, [r6, #0x2c]          ; 0226C8C8 2c8086e5
	str      r7, [r6, #0x30]          ; 0226C8CC 307086e5
	mov      r1, #0                   ; 0226C8D0 0010a0e3
	str      r4, [r6, #0x38]          ; 0226C8D4 384086e5
	str      r1, [r4]                 ; 0226C8D8 001084e5
	str      r1, [r6, #0x34]          ; 0226C8DC 341086e5
	str      r1, [r6, #0x1c]          ; 0226C8E0 1c1086e5
	str      r1, [r6, #0x48]          ; 0226C8E4 481086e5
	str      r1, [r6, #0x4c]          ; 0226C8E8 4c1086e5
	sub      r0, r1, #1               ; 0226C8EC 010041e2
	str      r0, [r6, #0x40]          ; 0226C8F0 400086e5
	str      r0, [r6, #0x44]          ; 0226C8F4 440086e5
	str      r1, [r6, #0x60]          ; 0226C8F8 601086e5
	str      r1, [r6, #0x64]          ; 0226C8FC 641086e5
	mov      r0, #1                   ; 0226C900 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0226C904 f081bde8
	.word    0x02278364          ; 0226C908
	; func pointer -> Format_0226DD38
	.word    0x0226DD38          ; 0226C90C
	; func pointer -> Format_0226DD48
	.word    0x0226DD48          ; 0226C910

