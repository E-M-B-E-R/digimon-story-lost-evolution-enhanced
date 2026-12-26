; format/format_0209F224.s  0x0209F224-0x020A5200  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


ScriptOp078WaitActorIdle::
; General logic (not yet identified)
; arm at 0x0209F224, 0x54 bytes
; calls: ScriptGetContext, ScriptReadArg, ActorExists, ActorIsIdle, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209F224 70402de9
	bl       ScriptGetContext         ; 0209F228 34f6ffeb
	mov      r6, r0                   ; 0209F22C 0060a0e1
	bl       ScriptReadArg            ; 0209F230 23f6ffeb
	mov      r5, r0                   ; 0209F234 0050a0e1
	bl       ScriptReadArg            ; 0209F238 21f6ffeb
	mov      r1, r5                   ; 0209F23C 0510a0e1
	mov      r4, r0                   ; 0209F240 0040a0e1
	bl       ActorExists              ; 0209F244 3d3000eb
	cmp      r0, #0                   ; 0209F248 000050e3
	popeq    {r4, r5, r6, pc}         ; 0209F24C 7080bd08
	mov      r0, r4                   ; 0209F250 0400a0e1
	mov      r1, r5                   ; 0209F254 0510a0e1
	bl       ActorIsIdle              ; 0209F258 eb3000eb
	cmp      r0, #0                   ; 0209F25C 000050e3
	popne    {r4, r5, r6, pc}         ; 0209F260 7080bd18
	ldr      r0, [r6, #0x54]          ; 0209F264 540096e5
	sub      r0, r0, #0xc             ; 0209F268 0c0040e2
	str      r0, [r6, #0x54]          ; 0209F26C 540086e5
	bl       ScriptClearRunFlag       ; 0209F270 26f6ffeb
	pop      {r4, r5, r6, pc}         ; 0209F274 7080bde8


ScriptOp079ActorSetFrame::
; General logic (not yet identified)
; arm at 0x0209F278, 0x44 bytes
; calls: ScriptReadArg, ScriptSub_020AB480, ActorSetFrame
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209F278 70402de9
	bl       ScriptReadArg            ; 0209F27C 10f6ffeb
	mov      r6, r0                   ; 0209F280 0060a0e1
	bl       ScriptReadArg            ; 0209F284 0ef6ffeb
	mov      r5, r0                   ; 0209F288 0050a0e1
	bl       ScriptReadArg            ; 0209F28C 0cf6ffeb
	mov      r4, r0                   ; 0209F290 0040a0e1
	bl       ScriptReadArg            ; 0209F294 0af6ffeb
	cmn      r5, #1                   ; 0209F298 010075e3
	mov      r1, r6                   ; 0209F29C 0610a0e1
	bne      .loc_0209F2AC            ; 0209F2A0 0100001a
	bl       ScriptSub_020AB480       ; 0209F2A4 753000eb
	pop      {r4, r5, r6, pc}         ; 0209F2A8 7080bde8
.loc_0209F2AC:
	mov      r2, r5                   ; 0209F2AC 0520a0e1
	mov      r3, r4                   ; 0209F2B0 0430a0e1
	bl       ActorSetFrame            ; 0209F2B4 8b3000eb
	pop      {r4, r5, r6, pc}         ; 0209F2B8 7080bde8


ScriptOp080::
; General logic (not yet identified)
; arm at 0x0209F2BC, 0x3C bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptSub_020AB548, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209F2BC 38402de9
	bl       ScriptGetContext         ; 0209F2C0 0ef6ffeb
	mov      r5, r0                   ; 0209F2C4 0050a0e1
	bl       ScriptReadArg            ; 0209F2C8 fdf5ffeb
	mov      r4, r0                   ; 0209F2CC 0040a0e1
	bl       ScriptReadArg            ; 0209F2D0 fbf5ffeb
	mov      r1, r4                   ; 0209F2D4 0410a0e1
	bl       ScriptSub_020AB548       ; 0209F2D8 9a3000eb
	cmp      r0, #0                   ; 0209F2DC 000050e3
	popne    {r3, r4, r5, pc}         ; 0209F2E0 3880bd18
	ldr      r0, [r5, #0x54]          ; 0209F2E4 540095e5
	sub      r0, r0, #0xc             ; 0209F2E8 0c0040e2
	str      r0, [r5, #0x54]          ; 0209F2EC 540085e5
	bl       ScriptClearRunFlag       ; 0209F2F0 06f6ffeb
	pop      {r3, r4, r5, pc}         ; 0209F2F4 3880bde8


ScriptOp081::
; General logic (not yet identified)
; arm at 0x0209F2F8, 0x28 bytes
; calls: ScriptReadArg, ScriptSub_020AB6F0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209F2F8 38402de9
	bl       ScriptReadArg            ; 0209F2FC f0f5ffeb
	mov      r5, r0                   ; 0209F300 0050a0e1
	bl       ScriptReadArg            ; 0209F304 eef5ffeb
	mov      r4, r0                   ; 0209F308 0040a0e1
	bl       ScriptReadArg            ; 0209F30C ecf5ffeb
	mov      r1, r5                   ; 0209F310 0510a0e1
	mov      r2, r4                   ; 0209F314 0420a0e1
	bl       ScriptSub_020AB6F0       ; 0209F318 f43000eb
	pop      {r3, r4, r5, pc}         ; 0209F31C 3880bde8


ScriptOp082::
; General logic (not yet identified)
; arm at 0x0209F320, 0x38 bytes
; calls: ScriptReadArg, ScriptSub_020AB750, ScriptGetContext, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209F320 10402de9
	bl       ScriptReadArg            ; 0209F324 e6f5ffeb
	mov      r4, r0                   ; 0209F328 0040a0e1
	bl       ScriptReadArg            ; 0209F32C e4f5ffeb
	mov      r1, r4                   ; 0209F330 0410a0e1
	bl       ScriptSub_020AB750       ; 0209F334 053100eb
	cmp      r0, #0                   ; 0209F338 000050e3
	popne    {r4, pc}                 ; 0209F33C 1080bd18
	bl       ScriptGetContext         ; 0209F340 eef5ffeb
	ldr      r1, [r0, #0x54]          ; 0209F344 541090e5
	sub      r1, r1, #0xc             ; 0209F348 0c1041e2
	str      r1, [r0, #0x54]          ; 0209F34C 541080e5
	bl       ScriptClearRunFlag       ; 0209F350 eef5ffeb
	pop      {r4, pc}                 ; 0209F354 1080bde8


ScriptOp177::
; General logic (not yet identified)
; arm at 0x0209F358, 0x2C bytes
; calls: ScriptReadArg, ScriptSub_020AB7F8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209F358 38402de9
	bl       ScriptReadArg            ; 0209F35C d8f5ffeb
	mov      r5, r0                   ; 0209F360 0050a0e1
	bl       ScriptReadArg            ; 0209F364 d6f5ffeb
	mov      r4, r0                   ; 0209F368 0040a0e1
	bl       ScriptReadArg            ; 0209F36C d4f5ffeb
	mov      r2, r0                   ; 0209F370 0020a0e1
	mov      r0, r5                   ; 0209F374 0500a0e1
	mov      r1, r4                   ; 0209F378 0410a0e1
	bl       ScriptSub_020AB7F8       ; 0209F37C 1d3100eb
	pop      {r3, r4, r5, pc}         ; 0209F380 3880bde8


ScriptOp178::
; General logic (not yet identified)
; arm at 0x0209F384, 0x48 bytes
; calls: ScriptReadArg, ScriptSub_020AB850
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209F384 f8402de9
	bl       ScriptReadArg            ; 0209F388 cdf5ffeb
	mov      r6, r0                   ; 0209F38C 0060a0e1
	bl       ScriptReadArg            ; 0209F390 cbf5ffeb
	mov      r5, r0                   ; 0209F394 0050a0e1
	bl       ScriptReadArg            ; 0209F398 c9f5ffeb
	lsl      r0, r0, #0x10            ; 0209F39C 0008a0e1
	lsr      r7, r0, #0x10            ; 0209F3A0 2078a0e1
	bl       ScriptReadArg            ; 0209F3A4 c6f5ffeb
	mov      r4, r0                   ; 0209F3A8 0040a0e1
	bl       ScriptReadArg            ; 0209F3AC c4f5ffeb
	mov      r1, r5                   ; 0209F3B0 0510a0e1
	mov      r2, r7                   ; 0209F3B4 0720a0e1
	mov      r3, r4                   ; 0209F3B8 0430a0e1
	str      r0, [sp]                 ; 0209F3BC 00008de5
	mov      r0, r6                   ; 0209F3C0 0600a0e1
	bl       ScriptSub_020AB850       ; 0209F3C4 213100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0209F3C8 f880bde8


ScriptOp179::
; General logic (not yet identified)
; arm at 0x0209F3CC, 0x3C bytes
; calls: ScriptReadArg, ScriptSub_020AB8C8, ScriptGetContext, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209F3CC 10402de9
	bl       ScriptReadArg            ; 0209F3D0 bbf5ffeb
	mov      r4, r0                   ; 0209F3D4 0040a0e1
	bl       ScriptReadArg            ; 0209F3D8 b9f5ffeb
	mov      r1, r0                   ; 0209F3DC 0010a0e1
	mov      r0, r4                   ; 0209F3E0 0400a0e1
	bl       ScriptSub_020AB8C8       ; 0209F3E4 373100eb
	cmp      r0, #0                   ; 0209F3E8 000050e3
	popne    {r4, pc}                 ; 0209F3EC 1080bd18
	bl       ScriptGetContext         ; 0209F3F0 c2f5ffeb
	ldr      r1, [r0, #0x54]          ; 0209F3F4 541090e5
	sub      r1, r1, #0xc             ; 0209F3F8 0c1041e2
	str      r1, [r0, #0x54]          ; 0209F3FC 541080e5
	bl       ScriptClearRunFlag       ; 0209F400 c2f5ffeb
	pop      {r4, pc}                 ; 0209F404 1080bde8


ScriptOp084::
; General logic (not yet identified)
; arm at 0x0209F408, 0x1C bytes
; calls: Sub_020AB088, Sub_020A1EE0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209F408 10402de9
	mov      r4, #0                   ; 0209F40C 0040a0e3
	mov      r0, r4                   ; 0209F410 0400a0e1
	bl       Sub_020AB088             ; 0209F414 1b2f00eb
	mov      r0, r4                   ; 0209F418 0400a0e1
	bl       Sub_020A1EE0             ; 0209F41C af0a00eb
	pop      {r4, pc}                 ; 0209F420 1080bde8


ScriptOp085::
; General logic (not yet identified)
; arm at 0x0209F424, 0x60 bytes
; calls: ScriptReadArg, Sub_0207F640, ScriptSub_02097AB0, Sub_0207F66C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0209F424 f0412de9
	bl       ScriptReadArg            ; 0209F428 a5f5ffeb
	mov      r7, r0                   ; 0209F42C 0070a0e1
	bl       ScriptReadArg            ; 0209F430 a3f5ffeb
	mov      r4, r0                   ; 0209F434 0040a0e1
	bl       ScriptReadArg            ; 0209F438 a1f5ffeb
	mov      r6, r0                   ; 0209F43C 0060a0e1
	bl       ScriptReadArg            ; 0209F440 9ff5ffeb
	mov      r5, r0                   ; 0209F444 0050a0e1
	bl       ScriptReadArg            ; 0209F448 9df5ffeb
	lsl      r8, r4, #4               ; 0209F44C 0482a0e1
	mov      r4, r0                   ; 0209F450 0040a0e1
	mov      r0, r7                   ; 0209F454 0700a0e1
	mov      r1, r8                   ; 0209F458 0810a0e1
	bl       Sub_0207F640             ; 0209F45C 7780ffeb
	add      r0, r0, r6, lsl #1       ; 0209F460 860080e0
	mov      r1, r5                   ; 0209F464 0510a0e1
	mov      r2, r4                   ; 0209F468 0420a0e1
	bl       ScriptSub_02097AB0       ; 0209F46C 8fe1ffeb
	mov      r0, r7                   ; 0209F470 0700a0e1
	mov      r1, r8                   ; 0209F474 0810a0e1
	mov      r2, #0x10                ; 0209F478 1020a0e3
	bl       Sub_0207F66C             ; 0209F47C 7a80ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0209F480 f081bde8


ScriptOp086ScreenFade::
; General logic (not yet identified)
; arm at 0x0209F484, 0x88 bytes
; calls: ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209F484 38402de9
	bl       ScriptReadArg            ; 0209F488 8df5ffeb
	mov      r5, r0                   ; 0209F48C 0050a0e1
	bl       ScriptReadArg            ; 0209F490 8bf5ffeb
	mov      r4, r0                   ; 0209F494 0040a0e1
	bl       ScriptReadArg            ; 0209F498 89f5ffeb
	mov      r3, r0                   ; 0209F49C 0030a0e1
	cmp      r5, #3                   ; 0209F4A0 030055e3
	addls    pc, pc, r5, lsl #2       ; 0209F4A4 05f18f90
	pop      {r3, r4, r5, pc}         ; 0209F4A8 3880bde8
	.word    0xEA000002          ; 0209F4AC
	.word    0xEA000006          ; 0209F4B0
	.word    0xEA00000A          ; 0209F4B4
	.word    0xEA00000E          ; 0209F4B8
	.word    0xE3A01000          ; 0209F4BC
	.word    0xE1A00004          ; 0209F4C0
	.word    0xE1A02001          ; 0209F4C4
	.word    0xEBFF68C7          ; 0209F4C8
	.word    0xE8BD8038          ; 0209F4CC
	.word    0xE1A00004          ; 0209F4D0
	.word    0xE3A01001          ; 0209F4D4
	.word    0xE3A02000          ; 0209F4D8
	.word    0xEBFF68C2          ; 0209F4DC
	.word    0xE8BD8038          ; 0209F4E0
	.word    0xE1A00004          ; 0209F4E4
	.word    0xE3A01000          ; 0209F4E8
	.word    0xE3A02001          ; 0209F4EC
	.word    0xEBFF68BD          ; 0209F4F0
	.word    0xE8BD8038          ; 0209F4F4
	.word    0xE3A01001          ; 0209F4F8
	.word    0xE1A00004          ; 0209F4FC
	.word    0xE1A02001          ; 0209F500
	.word    0xEBFF68B8          ; 0209F504
	.word    0xE8BD8038          ; 0209F508


ScriptOp087WaitFade::
; General logic (not yet identified)
; arm at 0x0209F50C, 0x2C bytes
; calls: ScriptReadArg, ScreenEffectIsIdle, ScriptGetContext, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209F50C 08402de9
	bl       ScriptReadArg            ; 0209F510 6bf5ffeb
	bl       ScreenEffectIsIdle       ; 0209F514 0169ffeb
	cmp      r0, #0                   ; 0209F518 000050e3
	popne    {r3, pc}                 ; 0209F51C 0880bd18
	bl       ScriptGetContext         ; 0209F520 76f5ffeb
	ldr      r1, [r0, #0x54]          ; 0209F524 541090e5
	sub      r1, r1, #8               ; 0209F528 081041e2
	str      r1, [r0, #0x54]          ; 0209F52C 541080e5
	bl       ScriptClearRunFlag       ; 0209F530 76f5ffeb
	pop      {r3, pc}                 ; 0209F534 0880bde8


ScriptOp088::
; General logic (not yet identified)
; arm at 0x0209F538, 0x88 bytes
; calls: ScriptReadArg, ScreenEffectStart, Sub_0207FE3C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209F538 38402de9
	bl       ScriptReadArg            ; 0209F53C 60f5ffeb
	mov      r4, r0                   ; 0209F540 0040a0e1
	bl       ScriptReadArg            ; 0209F544 5ef5ffeb
	mov      r5, r0                   ; 0209F548 0050a0e1
	cmp      r4, #0                   ; 0209F54C 000054e3
	beq      .loc_0209F55C            ; 0209F550 0100000a
	cmp      r4, #3                   ; 0209F554 030054e3
	bne      .loc_0209F584            ; 0209F558 0900001a
.loc_0209F55C:
	cmp      r5, #0                   ; 0209F55C 000055e3
	bne      .loc_0209F578            ; 0209F560 0400001a
	mov      r0, #0                   ; 0209F564 0000a0e3
	mov      r2, r0                   ; 0209F568 0020a0e1
	mov      r3, r0                   ; 0209F56C 0030a0e1
	mov      r1, #1                   ; 0209F570 0110a0e3
	bl       ScreenEffectStart        ; 0209F574 9c68ffeb
.loc_0209F578:
	mov      r1, r5                   ; 0209F578 0510a0e1
	mov      r0, #0                   ; 0209F57C 0000a0e3
	bl       Sub_0207FE3C             ; 0209F580 2d82ffeb
.loc_0209F584:
	cmp      r4, #1                   ; 0209F584 010054e3
	beq      .loc_0209F594            ; 0209F588 0100000a
	cmp      r4, #3                   ; 0209F58C 030054e3
	popne    {r3, r4, r5, pc}         ; 0209F590 3880bd18
.loc_0209F594:
	cmp      r5, #0                   ; 0209F594 000055e3
	bne      .loc_0209F5B0            ; 0209F598 0400001a
	mov      r0, #1                   ; 0209F59C 0100a0e3
	mov      r2, #0                   ; 0209F5A0 0020a0e3
	mov      r1, r0                   ; 0209F5A4 0010a0e1
	mov      r3, r2                   ; 0209F5A8 0230a0e1
	bl       ScreenEffectStart        ; 0209F5AC 8e68ffeb
.loc_0209F5B0:
	mov      r1, r5                   ; 0209F5B0 0510a0e1
	mov      r0, #1                   ; 0209F5B4 0100a0e3
	bl       Sub_0207FE3C             ; 0209F5B8 1f82ffeb
	pop      {r3, r4, r5, pc}         ; 0209F5BC 3880bde8


ScriptOp196::
; General logic (not yet identified)
; arm at 0x0209F5C0, 0x44 bytes
; calls: ScriptReadArg, Sub_0207FC98
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209F5C0 f8402de9
	bl       ScriptReadArg            ; 0209F5C4 3ef5ffeb
	mov      r7, r0                   ; 0209F5C8 0070a0e1
	bl       ScriptReadArg            ; 0209F5CC 3cf5ffeb
	mov      r6, r0                   ; 0209F5D0 0060a0e1
	bl       ScriptReadArg            ; 0209F5D4 3af5ffeb
	mov      r5, r0                   ; 0209F5D8 0050a0e1
	bl       ScriptReadArg            ; 0209F5DC 38f5ffeb
	mov      r4, r0                   ; 0209F5E0 0040a0e1
	bl       ScriptReadArg            ; 0209F5E4 36f5ffeb
	mov      r1, r6                   ; 0209F5E8 0610a0e1
	mov      r2, r5                   ; 0209F5EC 0520a0e1
	mov      r3, r4                   ; 0209F5F0 0430a0e1
	str      r0, [sp]                 ; 0209F5F4 00008de5
	mov      r0, r7                   ; 0209F5F8 0700a0e1
	bl       Sub_0207FC98             ; 0209F5FC a581ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0209F600 f880bde8


ScriptOp090TextboxOpen::
; General logic (not yet identified)
; arm at 0x0209F604, 0x380 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_020A4898, HeapAlloc, AllocCountInc, GfxDrawClipped, ActorGetPos, Sub_020ABA78 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0209F604 f8472de9
	sub      sp, sp, #0x44            ; 0209F608 44d04de2
	bl       ScriptGetContext         ; 0209F60C 3bf5ffeb
	mov      r5, r0                   ; 0209F610 0050a0e1
	bl       ScriptReadArg            ; 0209F614 2af5ffeb
	mov      r6, r0                   ; 0209F618 0060a0e1
	bl       ScriptReadArg            ; 0209F61C 28f5ffeb
	mov      r7, r0                   ; 0209F620 0070a0e1
	bl       ScriptReadArg            ; 0209F624 26f5ffeb
	mov      r8, r0                   ; 0209F628 0080a0e1
	tst      r8, #4                   ; 0209F62C 040018e3
	movne    r4, #1                   ; 0209F630 0140a013
	mov      r0, r7                   ; 0209F634 0700a0e1
	moveq    r4, #0                   ; 0209F638 0040a003
	bl       Sub_020A4898             ; 0209F63C 951400eb
	ldr      r1, [r5, #0xb8]          ; 0209F640 b81095e5
	mov      sb, r0                   ; 0209F644 0090a0e1
	cmp      r1, #0                   ; 0209F648 000051e3
	bne      .loc_0209F6A8            ; 0209F64C 1500001a
	ldr      r0, [pc, #0x324]         ; 0209F650 24039fe5
	mov      r1, #0x48                ; 0209F654 4810a0e3
	ldr      r0, [r0]                 ; 0209F658 000090e5
	mov      r2, #4                   ; 0209F65C 0420a0e3
	bl       HeapAlloc                ; 0209F660 1924feeb
	movs     sl, r0                   ; 0209F664 00a0b0e1
	beq      .loc_0209F670            ; 0209F668 0000000a
	bl       AllocCountInc            ; 0209F66C a96affeb
.loc_0209F670:
	mov      r2, #0                   ; 0209F670 0020a0e3
	str      sl, [r5, #0xb8]          ; 0209F674 b8a085e5
	str      r2, [sl]                 ; 0209F678 00208ae5
	ldr      r0, [r5, #0xb8]          ; 0209F67C b80095e5
	sub      r1, r2, #1               ; 0209F680 011042e2
	str      r1, [r0, #0x20]          ; 0209F684 201080e5
	mov      r0, #0x40                ; 0209F688 4000a0e3
	str      r0, [sp]                 ; 0209F68C 00008de5
	str      r0, [sp, #4]             ; 0209F690 04008de5
	mov      r0, r6                   ; 0209F694 0600a0e1
	mov      r1, r4                   ; 0209F698 0410a0e1
	mov      r3, r2                   ; 0209F69C 0230a0e1
	str      r2, [sp, #8]             ; 0209F6A0 08208de5
	bl       GfxDrawClipped           ; 0209F6A4 9277ffeb
.loc_0209F6A8:
	tst      r8, #1                   ; 0209F6A8 010018e3
	ldrsheq  r0, [sb, #4]             ; 0209F6AC f400d901
	strheq   r0, [sp, #0x1c]          ; 0209F6B0 bc01cd01
	ldrsheq  r0, [sb, #6]             ; 0209F6B4 f600d901
	strheq   r0, [sp, #0x1e]          ; 0209F6B8 be01cd01
	beq      .loc_0209F6D0            ; 0209F6BC 0300000a
	bl       ScriptReadArg            ; 0209F6C0 fff4ffeb
	strh     r0, [sp, #0x1c]          ; 0209F6C4 bc01cde1
	bl       ScriptReadArg            ; 0209F6C8 fdf4ffeb
	strh     r0, [sp, #0x1e]          ; 0209F6CC be01cde1
.loc_0209F6D0:
	tst      r8, #8                   ; 0209F6D0 080018e3
	beq      .loc_0209F72C            ; 0209F6D4 1400000a
	bl       #0x223ed64               ; 0209F6D8 a17d06eb
	mov      r1, r0                   ; 0209F6DC 0010a0e1
	add      r2, sp, #0x18            ; 0209F6E0 18208de2
	add      r3, sp, #0x14            ; 0209F6E4 14308de2
	mov      r0, r6                   ; 0209F6E8 0600a0e1
	bl       ActorGetPos              ; 0209F6EC e72f00eb
	cmp      r0, #0                   ; 0209F6F0 000050e3
	beq      .loc_0209F72C            ; 0209F6F4 0c00000a
	add      r1, sp, #0x10            ; 0209F6F8 10108de2
	add      r2, sp, #0xc             ; 0209F6FC 0c208de2
	mov      r0, r6                   ; 0209F700 0600a0e1
	mov      sl, #0                   ; 0209F704 00a0a0e3
	bl       Sub_020ABA78             ; 0209F708 da3000eb
	ldr      r1, [sp, #0x14]          ; 0209F70C 14109de5
	ldr      r0, [sp, #0x10]          ; 0209F710 10009de5
	sub      r0, r1, r0               ; 0209F714 000041e0
	cmp      r0, #0x40                ; 0209F718 400050e3
	strhgt   sl, [sp, #0x1e]          ; 0209F71C bea1cdc1
	ldrshle  r0, [sb, #0xe]           ; 0209F720 fe00d9d1
	rsble    r0, r0, #0x18            ; 0209F724 180060d2
	strhle   r0, [sp, #0x1e]          ; 0209F728 be01cdd1
.loc_0209F72C:
	tst      r8, #2                   ; 0209F72C 020018e3
	ldrne    r1, [r5, #0xb8]          ; 0209F730 b8109515
	ldrne    r0, [r1]                 ; 0209F734 00009115
	orrne    r0, r0, #0x4000          ; 0209F738 01098013
	strne    r0, [r1]                 ; 0209F73C 00008115
	ldr      r0, [r5, #0xb8]          ; 0209F740 b80095e5
	ldr      r0, [r0]                 ; 0209F744 000090e5
	tst      r0, #1                   ; 0209F748 010010e3
	bne      .loc_0209F8E0            ; 0209F74C 6300001a
	mov      sl, #4                   ; 0209F750 04a0a0e3
	mov      r0, sl                   ; 0209F754 0a00a0e1
	bl       ResourceRefAcquire       ; 0209F758 73a5ffeb
	mov      r0, #3                   ; 0209F75C 0300a0e3
	bl       ResourceRefAcquire       ; 0209F760 71a5ffeb
	mov      r0, #0                   ; 0209F764 0000a0e3
	bl       ResourceRefAcquire       ; 0209F768 6fa5ffeb
	ldr      r0, [sb]                 ; 0209F76C 000099e5
	bl       Thunk_02088128           ; 0209F770 6ca2ffeb
	ldr      r0, [pc, #0x200]         ; 0209F774 00029fe5
	mov      r2, sl                   ; 0209F778 0a20a0e1
	ldr      r0, [r0]                 ; 0209F77C 000090e5
	mov      r1, #0x50                ; 0209F780 5010a0e3
	bl       HeapAlloc                ; 0209F784 d023feeb
	movs     sl, r0                   ; 0209F788 00a0b0e1
	beq      .loc_0209F794            ; 0209F78C 0000000a
	bl       AllocCountInc            ; 0209F790 606affeb
.loc_0209F794:
	ldr      r1, [r5, #0xb8]          ; 0209F794 b81095e5
	ldr      r0, [pc, #0x1dc]         ; 0209F798 dc019fe5
	str      sl, [r1, #0x24]          ; 0209F79C 24a081e5
	ldr      r0, [r0]                 ; 0209F7A0 000090e5
	mov      r1, #0x50                ; 0209F7A4 5010a0e3
	mov      r2, #4                   ; 0209F7A8 0420a0e3
	bl       HeapAlloc                ; 0209F7AC c623feeb
	movs     sl, r0                   ; 0209F7B0 00a0b0e1
	beq      .loc_0209F7BC            ; 0209F7B4 0000000a
	bl       AllocCountInc            ; 0209F7B8 566affeb
.loc_0209F7BC:
	ldr      r0, [r5, #0xb8]          ; 0209F7BC b80095e5
	mvn      r1, #0                   ; 0209F7C0 0010e0e3
	str      sl, [r0, #0x28]          ; 0209F7C4 28a080e5
	ldr      r0, [r5, #0xb8]          ; 0209F7C8 b80095e5
	cmp      r6, #0                   ; 0209F7CC 000056e3
	str      r6, [r0, #8]             ; 0209F7D0 086080e5
	ldr      r0, [r5, #0xb8]          ; 0209F7D4 b80095e5
	str      r4, [r0, #4]             ; 0209F7D8 044080e5
	ldr      r0, [r5, #0xb8]          ; 0209F7DC b80095e5
	str      r1, [r0, #0xc]           ; 0209F7E0 0c1080e5
	ldr      r0, [r5, #0xb8]          ; 0209F7E4 b80095e5
	str      r1, [r0, #0x18]          ; 0209F7E8 181080e5
	ldr      r0, [r5, #0xb8]          ; 0209F7EC b80095e5
	str      r1, [r0, #0x1c]          ; 0209F7F0 1c1080e5
	ldr      r0, [r5, #0xb8]          ; 0209F7F4 b80095e5
	ldr      r0, [r0, #4]             ; 0209F7F8 040090e5
	bne      .loc_0209F808            ; 0209F7FC 0100001a
	bl       Sub_02080E98             ; 0209F800 a485ffeb
	b        .loc_0209F818            ; 0209F804 030000ea
.loc_0209F808:
	cmp      r6, #1                   ; 0209F808 010056e3
	movne    r0, #0                   ; 0209F80C 0000a013
	bne      .loc_0209F818            ; 0209F810 0000001a
	bl       Sub_02080EAC             ; 0209F814 a485ffeb
.loc_0209F818:
	ldr      r1, [r5, #0xb8]          ; 0209F818 b81095e5
	str      r0, [r1, #0x30]          ; 0209F81C 300081e5
	ldr      r0, [sb]                 ; 0209F820 000099e5
	bl       Sub_02088154             ; 0209F824 4aa2ffeb
	ldr      r2, [r5, #0xb8]          ; 0209F828 b82095e5
	mov      r1, r0                   ; 0209F82C 0010a0e1
	cmp      r6, #0                   ; 0209F830 000056e3
	ldr      r0, [r2, #4]             ; 0209F834 040092e5
	bne      .loc_0209F844            ; 0209F838 0100001a
	bl       Sub_02080DF8             ; 0209F83C 6d85ffeb
	b        .loc_0209F854            ; 0209F840 030000ea
.loc_0209F844:
	cmp      r6, #1                   ; 0209F844 010056e3
	ldrne    r0, [pc, #0x130]         ; 0209F848 30019f15
	bne      .loc_0209F854            ; 0209F84C 0000001a
	bl       Sub_02080E48             ; 0209F850 7c85ffeb
.loc_0209F854:
	ldr      r1, [r5, #0xb8]          ; 0209F854 b81095e5
	str      r0, [r1, #0x34]          ; 0209F858 340081e5
	ldr      r2, [r5, #0xb8]          ; 0209F85C b82095e5
	mov      r0, r6                   ; 0209F860 0600a0e1
	ldr      r1, [r2]                 ; 0209F864 001092e5
	orr      r1, r1, #0x21            ; 0209F868 211081e3
	str      r1, [r2]                 ; 0209F86C 001082e5
	ldr      r3, [r5, #0xb8]          ; 0209F870 b83095e5
	ldr      r1, [r3, #4]             ; 0209F874 041093e5
	add      r2, r3, #0x40            ; 0209F878 402083e2
	add      r3, r3, #0x44            ; 0209F87C 443083e2
	bl       Sub_0207FB88             ; 0209F880 c080ffeb
	ldr      r0, [r5, #0xb8]          ; 0209F884 b80095e5
	ldr      r0, [r0, #0x20]          ; 0209F888 200090e5
	cmn      r0, #1                   ; 0209F88C 010070e3
	beq      .loc_0209F898            ; 0209F890 0000000a
	bl       ObjDestroy               ; 0209F894 4295ffeb
.loc_0209F898:
	mov      r0, #0x20000             ; 0209F898 0208a0e3
	str      r0, [sp, #0x20]          ; 0209F89C 20008de5
	ldr      r0, [sb, #0x24]          ; 0209F8A0 240099e5
	add      r2, sp, #0x20            ; 0209F8A4 20208de2
	tst      r0, #0x40                ; 0209F8A8 400010e3
	movne    r0, #0x10                ; 0209F8AC 1000a013
	str      r2, [sp]                 ; 0209F8B0 00208de5
	moveq    r0, #0xe                 ; 0209F8B4 0e00a003
	mov      r1, r6                   ; 0209F8B8 0610a0e1
	mov      r2, #0xe                 ; 0209F8BC 0e20a0e3
	mov      r3, #0                   ; 0209F8C0 0030a0e3
	bl       ObjCreate                ; 0209F8C4 3894ffeb
	ldr      r2, [r5, #0xb8]          ; 0209F8C8 b82095e5
	mov      r1, #2                   ; 0209F8CC 0210a0e3
	str      r0, [r2, #0x20]          ; 0209F8D0 200082e5
	ldr      r0, [r5, #0xb8]          ; 0209F8D4 b80095e5
	ldr      r0, [r0, #0x20]          ; 0209F8D8 200090e5
	bl       ObjFlagsSet              ; 0209F8DC e895ffeb
.loc_0209F8E0:
	ldr      r0, [r5, #0xb8]          ; 0209F8E0 b80095e5
	ldr      r1, [r0, #0xc]           ; 0209F8E4 0c1090e5
	cmp      r1, r7                   ; 0209F8E8 070051e1
	ldrsheq  r2, [sp, #0x1c]          ; 0209F8EC fc21dd01
	ldrsheq  r1, [r0, #0x38]          ; 0209F8F0 f813d001
	cmpeq    r2, r1                   ; 0209F8F4 01005201
	bne      .loc_0209F910            ; 0209F8F8 0400001a
	ldrsh    r2, [sp, #0x1e]          ; 0209F8FC fe21dde1
	ldrsh    r1, [r0, #0x3a]          ; 0209F900 fa13d0e1
	cmp      r2, r1                   ; 0209F904 010052e1
	addeq    sp, sp, #0x44            ; 0209F908 44d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0209F90C f887bd08
.loc_0209F910:
	bl       Sub_0209FB48             ; 0209F910 8c0000eb
	tst      r8, #0x10                ; 0209F914 100018e3
	bne      .loc_0209F924            ; 0209F918 0100001a
	mov      r0, #4                   ; 0209F91C 0400a0e3
	bl       Sub_0208C1D4             ; 0209F920 2bb2ffeb
.loc_0209F924:
	ldr      r3, [r5, #0xb8]          ; 0209F924 b83095e5
	mov      r0, #0xf                 ; 0209F928 0f00a0e3
	str      r0, [sp]                 ; 0209F92C 00008de5
	add      r1, sb, #8               ; 0209F930 081089e2
	add      r0, sp, #0x1c            ; 0209F934 1c008de2
	str      r1, [sp, #4]             ; 0209F938 04108de5
	str      r0, [sp, #8]             ; 0209F93C 08008de5
	ldr      r1, [r3, #4]             ; 0209F940 041093e5
	ldr      r2, [sb]                 ; 0209F944 002099e5
	ldr      r3, [r3, #0x34]          ; 0209F948 343093e5
	mov      r0, r6                   ; 0209F94C 0600a0e1
	bl       Sub_02087A48             ; 0209F950 3ca0ffeb
	ldr      r0, [r5, #0xb8]          ; 0209F954 b80095e5
	str      r7, [r0, #0xc]           ; 0209F958 0c7080e5
	ldrsh    r1, [sp, #0x1c]          ; 0209F95C fc11dde1
	ldr      r0, [r5, #0xb8]          ; 0209F960 b80095e5
	strh     r1, [r0, #0x38]          ; 0209F964 b813c0e1
	ldrsh    r1, [sp, #0x1e]          ; 0209F968 fe11dde1
	ldr      r0, [r5, #0xb8]          ; 0209F96C b80095e5
	strh     r1, [r0, #0x3a]          ; 0209F970 ba13c0e1
	add      sp, sp, #0x44            ; 0209F974 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0209F978 f887bde8
	.word    0x02173614          ; 0209F97C
	.word    0x0000FFFF          ; 0209F980


Sub_0209F984::
; General logic (not yet identified)
; arm at 0x0209F984, 0x20 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0209FB48, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209F984 10402de9
	bl       ScriptGetContext         ; 0209F988 5cf4ffeb
	mov      r4, r0                   ; 0209F98C 0040a0e1
	bl       ScriptReadArg            ; 0209F990 4bf4ffeb
	ldr      r0, [r4, #0xb8]          ; 0209F994 b80094e5
	bl       Sub_0209FB48             ; 0209F998 6a0000eb
	bl       ScriptClearRunFlag       ; 0209F99C 5bf4ffeb
	pop      {r4, pc}                 ; 0209F9A0 1080bde8


ScriptOp092TextboxClose::
; General logic (not yet identified)
; arm at 0x0209F9A4, 0x50 bytes
; calls: ScriptGetContext, Sub_0209F9F4, AllocCountDec, HeapFree, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209F9A4 38402de9
	bl       ScriptGetContext         ; 0209F9A8 54f4ffeb
	mov      r4, r0                   ; 0209F9AC 0040a0e1
	ldr      r0, [r4, #0xb8]          ; 0209F9B0 b80094e5
	cmp      r0, #0                   ; 0209F9B4 000050e3
	popeq    {r3, r4, r5, pc}         ; 0209F9B8 3880bd08
	bl       Sub_0209F9F4             ; 0209F9BC 0c0000eb
	ldr      r5, [r4, #0xb8]          ; 0209F9C0 b85094e5
	cmp      r5, #0                   ; 0209F9C4 000055e3
	beq      .loc_0209F9D0            ; 0209F9C8 0000000a
	bl       AllocCountDec            ; 0209F9CC d769ffeb
.loc_0209F9D0:
	ldr      r0, [pc, #0x18]          ; 0209F9D0 18009fe5
	mov      r1, r5                   ; 0209F9D4 0510a0e1
	ldr      r0, [r0]                 ; 0209F9D8 000090e5
	bl       HeapFree                 ; 0209F9DC 4623feeb
	mov      r0, #0                   ; 0209F9E0 0000a0e3
	str      r0, [r4, #0xb8]          ; 0209F9E4 b80084e5
	bl       ScriptClearRunFlag       ; 0209F9E8 48f4ffeb
	pop      {r3, r4, r5, pc}         ; 0209F9EC 3880bde8
	.word    0x02173614          ; 0209F9F0


Sub_0209F9F4::
; General logic (not yet identified)
; arm at 0x0209F9F4, 0x154 bytes
; calls: Sub_020A508C, Sub_0209FB48, Sub_020A4898, GfxResourceFree, Sub_02080EC0, Sub_02080ED8, AllocCountDec, HeapFree ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209F9F4 70402de9
	mov      r4, r0                   ; 0209F9F8 0040a0e1
	ldr      r0, [r4, #8]             ; 0209F9FC 080094e5
	bl       Sub_020A508C             ; 0209FA00 a11500eb
	mov      r0, r4                   ; 0209FA04 0400a0e1
	bl       Sub_0209FB48             ; 0209FA08 4e0000eb
	ldr      r0, [r4]                 ; 0209FA0C 000094e5
	tst      r0, #1                   ; 0209FA10 010010e3
	popeq    {r4, r5, r6, pc}         ; 0209FA14 7080bd08
	ldr      r0, [r4, #0xc]           ; 0209FA18 0c0094e5
	bl       Sub_020A4898             ; 0209FA1C 9d1300eb
	ldr      r1, [r4]                 ; 0209FA20 001094e5
	mov      r5, r0                   ; 0209FA24 0050a0e1
	tst      r1, #2                   ; 0209FA28 020011e3
	beq      .loc_0209FA74            ; 0209FA2C 1000000a
	ldr      r0, [r4, #0x24]          ; 0209FA30 240094e5
	bl       GfxResourceFree          ; 0209FA34 f7a5ffeb
	ldr      r0, [r4]                 ; 0209FA38 000094e5
	tst      r0, #4                   ; 0209FA3C 040010e3
	beq      .loc_0209FA4C            ; 0209FA40 0100000a
	ldr      r0, [r4, #0x28]          ; 0209FA44 280094e5
	bl       GfxResourceFree          ; 0209FA48 f2a5ffeb
.loc_0209FA4C:
	ldr      r2, [r4, #8]             ; 0209FA4C 082094e5
	ldr      r1, [r4, #0x2c]          ; 0209FA50 2c1094e5
	cmp      r2, #0                   ; 0209FA54 000052e3
	ldr      r0, [r4, #4]             ; 0209FA58 040094e5
	bne      .loc_0209FA68            ; 0209FA5C 0100001a
	bl       Sub_02080EC0             ; 0209FA60 1685ffeb
	b        .loc_0209FA74            ; 0209FA64 020000ea
.loc_0209FA68:
	cmp      r2, #1                   ; 0209FA68 010052e3
	bne      .loc_0209FA74            ; 0209FA6C 0000001a
	bl       Sub_02080ED8             ; 0209FA70 1885ffeb
.loc_0209FA74:
	ldr      r6, [r4, #0x24]          ; 0209FA74 246094e5
	cmp      r6, #0                   ; 0209FA78 000056e3
	beq      .loc_0209FA84            ; 0209FA7C 0000000a
	bl       AllocCountDec            ; 0209FA80 aa69ffeb
.loc_0209FA84:
	ldr      r0, [pc, #0xb8]          ; 0209FA84 b8009fe5
	mov      r1, r6                   ; 0209FA88 0610a0e1
	ldr      r0, [r0]                 ; 0209FA8C 000090e5
	bl       HeapFree                 ; 0209FA90 1923feeb
	ldr      r6, [r4, #0x28]          ; 0209FA94 286094e5
	cmp      r6, #0                   ; 0209FA98 000056e3
	beq      .loc_0209FAA4            ; 0209FA9C 0000000a
	bl       AllocCountDec            ; 0209FAA0 a269ffeb
.loc_0209FAA4:
	ldr      r0, [pc, #0x98]          ; 0209FAA4 98009fe5
	mov      r1, r6                   ; 0209FAA8 0610a0e1
	ldr      r0, [r0]                 ; 0209FAAC 000090e5
	bl       HeapFree                 ; 0209FAB0 1123feeb
	ldr      r0, [r4, #0x20]          ; 0209FAB4 200094e5
	bl       ObjDestroy               ; 0209FAB8 b994ffeb
	mov      r0, #4                   ; 0209FABC 0400a0e3
	bl       ResourceRefRelease       ; 0209FAC0 b7a4ffeb
	mov      r0, #3                   ; 0209FAC4 0300a0e3
	bl       ResourceRefRelease       ; 0209FAC8 b5a4ffeb
	mov      r0, #0                   ; 0209FACC 0000a0e3
	bl       ResourceRefRelease       ; 0209FAD0 b3a4ffeb
	ldr      r0, [r5]                 ; 0209FAD4 000095e5
	bl       Thunk_02088148           ; 0209FAD8 9aa1ffeb
	ldr      r0, [r4]                 ; 0209FADC 000094e5
	tst      r0, #0x1000              ; 0209FAE0 010a10e3
	beq      .loc_0209FAF8            ; 0209FAE4 0300000a
	bl       Thunk_02106530           ; 0209FAE8 909a01eb
	ldr      r0, [r4]                 ; 0209FAEC 000094e5
	bic      r0, r0, #0x1000          ; 0209FAF0 010ac0e3
	str      r0, [r4]                 ; 0209FAF4 000084e5
.loc_0209FAF8:
	ldr      r0, [r4]                 ; 0209FAF8 000094e5
	tst      r0, #0x2000              ; 0209FAFC 020a10e3
	beq      .loc_0209FB18            ; 0209FB00 0400000a
	bl       Sub_02106694             ; 0209FB04 e29a01eb
	bl       MsgFreeSlot_02106744     ; 0209FB08 0d9b01eb
	ldr      r0, [r4]                 ; 0209FB0C 000094e5
	bic      r0, r0, #0x2000          ; 0209FB10 020ac0e3
	str      r0, [r4]                 ; 0209FB14 000084e5
.loc_0209FB18:
	ldr      r2, [r4, #8]             ; 0209FB18 082094e5
	ldr      r1, [r4, #0x30]          ; 0209FB1C 301094e5
	cmp      r2, #0                   ; 0209FB20 000052e3
	ldr      r0, [r4, #4]             ; 0209FB24 040094e5
	bne      .loc_0209FB34            ; 0209FB28 0100001a
	bl       Sub_02080EC0             ; 0209FB2C e384ffeb
	pop      {r4, r5, r6, pc}         ; 0209FB30 7080bde8
.loc_0209FB34:
	cmp      r2, #1                   ; 0209FB34 010052e3
	popne    {r4, r5, r6, pc}         ; 0209FB38 7080bd18
	bl       Sub_02080ED8             ; 0209FB3C e584ffeb
	pop      {r4, r5, r6, pc}         ; 0209FB40 7080bde8
	.word    0x02173614          ; 0209FB44


Sub_0209FB48::
; General logic (not yet identified)
; arm at 0x0209FB48, 0x5C bytes
; calls: Sub_0209FC40, Sub_020A4898, GfxDrawClipped
; called from 3 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0209FB48 30402de9
	sub      sp, sp, #0xc             ; 0209FB4C 0cd04de2
	mov      r5, r0                   ; 0209FB50 0050a0e1
	bl       Sub_0209FC40             ; 0209FB54 390000eb
	ldr      r0, [r5, #0xc]           ; 0209FB58 0c0095e5
	mvn      r4, #0                   ; 0209FB5C 0040e0e3
	cmp      r0, r4                   ; 0209FB60 040050e1
	addeq    sp, sp, #0xc             ; 0209FB64 0cd08d02
	popeq    {r4, r5, pc}             ; 0209FB68 3080bd08
	bl       Sub_020A4898             ; 0209FB6C 491300eb
	ldrsh    r2, [r0, #0xc]           ; 0209FB70 fc20d0e1
	mov      r1, #0                   ; 0209FB74 0010a0e3
	str      r2, [sp]                 ; 0209FB78 00208de5
	ldrsh    r0, [r0, #0xe]           ; 0209FB7C fe00d0e1
	stmib    sp, {r0, r1}             ; 0209FB80 03008de9
	ldrsh    r2, [r5, #0x38]          ; 0209FB84 f823d5e1
	ldrsh    r3, [r5, #0x3a]          ; 0209FB88 fa33d5e1
	ldr      r0, [r5, #8]             ; 0209FB8C 080095e5
	ldr      r1, [r5, #4]             ; 0209FB90 041095e5
	bl       GfxDrawClipped           ; 0209FB94 5676ffeb
	str      r4, [r5, #0xc]           ; 0209FB98 0c4085e5
	add      sp, sp, #0xc             ; 0209FB9C 0cd08de2
	pop      {r4, r5, pc}             ; 0209FBA0 3080bde8


Sub_0209FBA4::
; General logic (not yet identified)
; arm at 0x0209FBA4, 0x9C bytes
; calls: Sub_020A4898, ObjDestroy, Sub_020892D0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209FBA4 38402de9
	mov      r4, r0                   ; 0209FBA8 0040a0e1
	ldr      r0, [r4]                 ; 0209FBAC 000094e5
	tst      r0, #2                   ; 0209FBB0 020010e3
	popeq    {r3, r4, r5, pc}         ; 0209FBB4 3880bd08
	ldr      r0, [r4, #0xc]           ; 0209FBB8 0c0094e5
	bl       Sub_020A4898             ; 0209FBBC 351300eb
	ldr      r0, [r4, #0x18]          ; 0209FBC0 180094e5
	mvn      r5, #0                   ; 0209FBC4 0050e0e3
	cmp      r0, r5                   ; 0209FBC8 050050e1
	beq      .loc_0209FBD8            ; 0209FBCC 0100000a
	bl       ObjDestroy               ; 0209FBD0 7394ffeb
	str      r5, [r4, #0x18]          ; 0209FBD4 185084e5
.loc_0209FBD8:
	ldr      r0, [r4, #0x1c]          ; 0209FBD8 1c0094e5
	mvn      r5, #0                   ; 0209FBDC 0050e0e3
	cmp      r0, r5                   ; 0209FBE0 050050e1
	beq      .loc_0209FBF0            ; 0209FBE4 0100000a
	bl       ObjDestroy               ; 0209FBE8 6d94ffeb
	str      r5, [r4, #0x1c]          ; 0209FBEC 1c5084e5
.loc_0209FBF0:
	ldr      r0, [r4]                 ; 0209FBF0 000094e5
	tst      r0, #0x800               ; 0209FBF4 020b10e3
	beq      .loc_0209FC10            ; 0209FBF8 0400000a
	ldr      r0, [r4, #0x24]          ; 0209FBFC 240094e5
	bl       Sub_020892D0             ; 0209FC00 b2a5ffeb
	ldr      r0, [r4]                 ; 0209FC04 000094e5
	bic      r0, r0, #0x800           ; 0209FC08 020bc0e3
	str      r0, [r4]                 ; 0209FC0C 000084e5
.loc_0209FC10:
	ldr      r0, [r4]                 ; 0209FC10 000094e5
	tst      r0, #0x400               ; 0209FC14 010b10e3
	beq      .loc_0209FC30            ; 0209FC18 0400000a
	ldr      r0, [r4, #0x28]          ; 0209FC1C 280094e5
	bl       Sub_020892D0             ; 0209FC20 aaa5ffeb
	ldr      r0, [r4]                 ; 0209FC24 000094e5
	bic      r0, r0, #0x400           ; 0209FC28 010bc0e3
	str      r0, [r4]                 ; 0209FC2C 000084e5
.loc_0209FC30:
	ldr      r0, [r4]                 ; 0209FC30 000094e5
	bic      r0, r0, #0x18            ; 0209FC34 1800c0e3
	str      r0, [r4]                 ; 0209FC38 000084e5
	pop      {r3, r4, r5, pc}         ; 0209FC3C 3880bde8


Sub_0209FC40::
; General logic (not yet identified)
; arm at 0x0209FC40, 0x6C bytes
; calls: Sub_0209FBA4, GfxResourceFree, Sub_02080EC0, Sub_02080ED8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0209FC40 10402de9
	mov      r4, r0                   ; 0209FC44 0040a0e1
	ldr      r1, [r4]                 ; 0209FC48 001094e5
	tst      r1, #2                   ; 0209FC4C 020011e3
	popeq    {r4, pc}                 ; 0209FC50 1080bd08
	bl       Sub_0209FBA4             ; 0209FC54 d2ffffeb
	ldr      r0, [r4, #0x24]          ; 0209FC58 240094e5
	bl       GfxResourceFree          ; 0209FC5C 6da5ffeb
	ldr      r0, [r4]                 ; 0209FC60 000094e5
	tst      r0, #4                   ; 0209FC64 040010e3
	beq      .loc_0209FC74            ; 0209FC68 0100000a
	ldr      r0, [r4, #0x28]          ; 0209FC6C 280094e5
	bl       GfxResourceFree          ; 0209FC70 68a5ffeb
.loc_0209FC74:
	ldr      r2, [r4, #8]             ; 0209FC74 082094e5
	ldr      r1, [r4, #0x2c]          ; 0209FC78 2c1094e5
	cmp      r2, #0                   ; 0209FC7C 000052e3
	ldr      r0, [r4, #4]             ; 0209FC80 040094e5
	bne      .loc_0209FC90            ; 0209FC84 0100001a
	bl       Sub_02080EC0             ; 0209FC88 8c84ffeb
	b        .loc_0209FC9C            ; 0209FC8C 020000ea
.loc_0209FC90:
	cmp      r2, #1                   ; 0209FC90 010052e3
	bne      .loc_0209FC9C            ; 0209FC94 0000001a
	bl       Sub_02080ED8             ; 0209FC98 8e84ffeb
.loc_0209FC9C:
	ldr      r0, [r4]                 ; 0209FC9C 000094e5
	bic      r0, r0, #6               ; 0209FCA0 0600c0e3
	str      r0, [r4]                 ; 0209FCA4 000084e5
	pop      {r4, pc}                 ; 0209FCA8 1080bde8


ScriptOp093Say::
; General logic (not yet identified)
; arm at 0x0209FCAC, 0x50 bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptSaySetup, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209FCAC 70402de9
	sub      sp, sp, #8               ; 0209FCB0 08d04de2
	bl       ScriptGetContext         ; 0209FCB4 91f3ffeb
	mov      r6, r0                   ; 0209FCB8 0060a0e1
	bl       ScriptReadArg            ; 0209FCBC 80f3ffeb
	mov      r5, r0                   ; 0209FCC0 0050a0e1
	bl       ScriptReadArg            ; 0209FCC4 7ef3ffeb
	mov      r4, r0                   ; 0209FCC8 0040a0e1
	bl       ScriptReadArg            ; 0209FCCC 7cf3ffeb
	mov      r1, r4                   ; 0209FCD0 0410a0e1
	mov      r2, r5                   ; 0209FCD4 0520a0e1
	mov      r3, r0                   ; 0209FCD8 0030a0e1
	mov      r0, r6                   ; 0209FCDC 0600a0e1
	mov      ip, #0                   ; 0209FCE0 00c0a0e3
	str      ip, [sp]                 ; 0209FCE4 00c08de5
	str      ip, [sp, #4]             ; 0209FCE8 04c08de5
	bl       ScriptSaySetup           ; 0209FCEC 020000eb
	bl       ScriptClearRunFlag       ; 0209FCF0 86f3ffeb
	add      sp, sp, #8               ; 0209FCF4 08d08de2
	pop      {r4, r5, r6, pc}         ; 0209FCF8 7080bde8


ScriptSaySetup::
; script_say_setup(ctx, speaker, ?, message_id): sets up the dialogue window
; for op 93 `say` (name plate, portrait object, message pack 3 / 5) and starts
; the message-box task (Sub_020A4BB8 / msg_box_task).
; arm at 0x0209FCFC, 0x4A0 bytes
; calls: Sub_020A4898, Sub_02080E98, Sub_02080EAC, Thunk_02088E5C, Sub_020892E4, Sub_020892D0, SpeciesGetInfo, MsgGetStringBank7 ...
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0209FCFC f8472de9
	sub      sp, sp, #0x5c            ; 0209FD00 5cd04de2
	mov      r5, r0                   ; 0209FD04 0050a0e1
	ldr      r0, [r5, #0xb8]          ; 0209FD08 b80095e5
	mvn      r7, #0                   ; 0209FD0C 0070e0e3
	ldr      r0, [r0, #0xc]           ; 0209FD10 0c0090e5
	mov      sl, r1                   ; 0209FD14 01a0a0e1
	cmp      r0, r7                   ; 0209FD18 070050e1
	mov      sb, r2                   ; 0209FD1C 0290a0e1
	mov      r4, r3                   ; 0209FD20 0340a0e1
	mov      r6, #0                   ; 0209FD24 0060a0e3
	addeq    sp, sp, #0x5c            ; 0209FD28 5cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0209FD2C f887bd08
	bl       Sub_020A4898             ; 0209FD30 d81200eb
	ldr      r1, [r5, #0xb8]          ; 0209FD34 b81095e5
	mov      r8, r0                   ; 0209FD38 0080a0e1
	str      sl, [r1, #0x10]          ; 0209FD3C 10a081e5
	ldr      r0, [r5, #0xb8]          ; 0209FD40 b80095e5
	str      sb, [r0, #0x14]          ; 0209FD44 149080e5
	ldr      r2, [r5, #0xb8]          ; 0209FD48 b82095e5
	ldr      r0, [r2]                 ; 0209FD4C 000092e5
	tst      r0, #2                   ; 0209FD50 020010e3
	bne      .loc_0209FF00            ; 0209FD54 6900001a
	ldr      r1, [r2, #8]             ; 0209FD58 081092e5
	ldr      r0, [r2, #4]             ; 0209FD5C 040092e5
	cmp      r1, #0                   ; 0209FD60 000051e3
	bne      .loc_0209FD70            ; 0209FD64 0100001a
	bl       Sub_02080E98             ; 0209FD68 4a84ffeb
	b        .loc_0209FD80            ; 0209FD6C 030000ea
.loc_0209FD70:
	cmp      r1, #1                   ; 0209FD70 010051e3
	movne    r0, r6                   ; 0209FD74 0600a011
	bne      .loc_0209FD80            ; 0209FD78 0000001a
	bl       Sub_02080EAC             ; 0209FD7C 4a84ffeb
.loc_0209FD80:
	ldr      r2, [r5, #0xb8]          ; 0209FD80 b82095e5
	mov      r1, #0xe                 ; 0209FD84 0e10a0e3
	str      r0, [r2, #0x2c]          ; 0209FD88 2c0082e5
	ldr      r3, [r5, #0xb8]          ; 0209FD8C b83095e5
	sub      r0, r1, #0xf             ; 0209FD90 0f0041e2
	ldr      r2, [r3, #8]             ; 0209FD94 082093e5
	str      r2, [sp, #0x2c]          ; 0209FD98 2c208de5
	ldr      r2, [r3, #4]             ; 0209FD9C 042093e5
	str      r2, [sp, #0x30]          ; 0209FDA0 30208de5
	str      r1, [sp, #0x3c]          ; 0209FDA4 3c108de5
	str      r0, [sp, #0x48]          ; 0209FDA8 48008de5
	ldr      r0, [r8, #0x24]          ; 0209FDAC 240098e5
	tst      r0, #0x80                ; 0209FDB0 800010e3
	beq      .loc_0209FDCC            ; 0209FDB4 0400000a
	mov      r1, #1                   ; 0209FDB8 0110a0e3
	mov      r0, #3                   ; 0209FDBC 0300a0e3
	str      r6, [sp, #0x34]          ; 0209FDC0 34608de5
	str      r1, [sp, #0x38]          ; 0209FDC4 38108de5
	b        .loc_0209FDE4            ; 0209FDC8 050000ea
.loc_0209FDCC:
	mov      r3, #4                   ; 0209FDCC 0430a0e3
	mov      r2, #3                   ; 0209FDD0 0320a0e3
	mov      r1, #5                   ; 0209FDD4 0510a0e3
	mov      r0, #0xf                 ; 0209FDD8 0f00a0e3
	str      r3, [sp, #0x34]          ; 0209FDDC 34308de5
	str      r2, [sp, #0x38]          ; 0209FDE0 38208de5
.loc_0209FDE4:
	str      r1, [sp, #0x40]          ; 0209FDE4 40108de5
	str      r0, [sp, #0x44]          ; 0209FDE8 44008de5
	ldr      r3, [r5, #0xb8]          ; 0209FDEC b83095e5
	ldrsh    r1, [r8, #0x18]          ; 0209FDF0 f811d8e1
	ldrsh    r2, [r3, #0x38]          ; 0209FDF4 f823d3e1
	mov      r0, #0x8000              ; 0209FDF8 0209a0e3
	add      r6, sp, #0x2c            ; 0209FDFC 2c608de2
	add      r1, r2, r1               ; 0209FE00 011082e0
	strh     r1, [sp, #0x50]          ; 0209FE04 b015cde1
	ldrsh    r2, [r3, #0x3a]          ; 0209FE08 fa23d3e1
	ldrsh    r1, [r8, #0x1a]          ; 0209FE0C fa11d8e1
	add      r1, r2, r1               ; 0209FE10 011082e0
	strh     r1, [sp, #0x52]          ; 0209FE14 b215cde1
	ldrsh    r1, [r8, #0x1c]          ; 0209FE18 fc11d8e1
	strh     r1, [sp, #0x4c]          ; 0209FE1C bc14cde1
	ldrsh    r1, [r8, #0x1e]          ; 0209FE20 fe11d8e1
	strh     r1, [sp, #0x4e]          ; 0209FE24 be14cde1
	strh     r0, [sp, #0x54]          ; 0209FE28 b405cde1
	ldr      r0, [r8, #0x24]          ; 0209FE2C 240098e5
	mov      r1, r6                   ; 0209FE30 0610a0e1
	tst      r0, #0x20                ; 0209FE34 200010e3
	ldrhne   r0, [sp, #0x54]          ; 0209FE38 b405dd11
	strh     r7, [sp, #0x5a]          ; 0209FE3C ba75cde1
	orrne    r0, r0, #2               ; 0209FE40 02008013
	strhne   r0, [sp, #0x54]          ; 0209FE44 b405cd11
	ldr      r0, [r5, #0xb8]          ; 0209FE48 b80095e5
	ldr      r0, [r0, #0x24]          ; 0209FE4C 240090e5
	bl       Thunk_02088E5C           ; 0209FE50 01a4ffeb
	ldr      r0, [r8, #0x24]          ; 0209FE54 240098e5
	tst      r0, #2                   ; 0209FE58 020010e3
	beq      .loc_0209FEF0            ; 0209FE5C 2300000a
	ldr      r0, [r5, #0xb8]          ; 0209FE60 b80095e5
	mov      r3, #3                   ; 0209FE64 0330a0e3
	ldr      r1, [r0, #8]             ; 0209FE68 081090e5
	mov      r2, #0xe                 ; 0209FE6C 0e20a0e3
	str      r1, [sp, #0x2c]          ; 0209FE70 2c108de5
	ldr      sb, [r0, #4]             ; 0209FE74 049090e5
	mov      r1, #1                   ; 0209FE78 0110a0e3
	str      sb, [sp, #0x30]          ; 0209FE7C 30908de5
	str      r3, [sp, #0x34]          ; 0209FE80 34308de5
	str      r3, [sp, #0x38]          ; 0209FE84 38308de5
	str      r2, [sp, #0x3c]          ; 0209FE88 3c208de5
	str      r1, [sp, #0x40]          ; 0209FE8C 40108de5
	str      r2, [sp, #0x44]          ; 0209FE90 44208de5
	str      r7, [sp, #0x48]          ; 0209FE94 48708de5
	ldrsh    sb, [r0, #0x38]          ; 0209FE98 f893d0e1
	ldrsh    r3, [r8, #0x10]          ; 0209FE9C f031d8e1
	ldr      r2, [pc, #0x2e8]         ; 0209FEA0 e8229fe5
	mov      r1, r6                   ; 0209FEA4 0610a0e1
	add      r3, sb, r3               ; 0209FEA8 033089e0
	strh     r3, [sp, #0x50]          ; 0209FEAC b035cde1
	ldrsh    r6, [r0, #0x3a]          ; 0209FEB0 fa63d0e1
	ldrsh    r3, [r8, #0x12]          ; 0209FEB4 f231d8e1
	add      r3, r6, r3               ; 0209FEB8 033086e0
	strh     r3, [sp, #0x52]          ; 0209FEBC b235cde1
	ldrsh    r3, [r8, #0x14]          ; 0209FEC0 f431d8e1
	strh     r3, [sp, #0x4c]          ; 0209FEC4 bc34cde1
	ldrsh    r3, [r8, #0x16]          ; 0209FEC8 f631d8e1
	strh     r3, [sp, #0x4e]          ; 0209FECC be34cde1
	strh     r2, [sp, #0x54]          ; 0209FED0 b425cde1
	strh     r7, [sp, #0x5a]          ; 0209FED4 ba75cde1
	ldr      r0, [r0, #0x28]          ; 0209FED8 280090e5
	bl       Thunk_02088E5C           ; 0209FEDC dea3ffeb
	ldr      r1, [r5, #0xb8]          ; 0209FEE0 b81095e5
	ldr      r0, [r1]                 ; 0209FEE4 000091e5
	orr      r0, r0, #4               ; 0209FEE8 040080e3
	str      r0, [r1]                 ; 0209FEEC 000081e5
.loc_0209FEF0:
	ldr      r1, [r5, #0xb8]          ; 0209FEF0 b81095e5
	ldr      r0, [r1]                 ; 0209FEF4 000091e5
	orr      r0, r0, #2               ; 0209FEF8 020080e3
	b        .loc_0209FF5C            ; 0209FEFC 160000ea
.loc_0209FF00:
	tst      r0, #0x800               ; 0209FF00 020b10e3
	beq      .loc_0209FF2C            ; 0209FF04 0800000a
	ldr      r0, [r2, #0x24]          ; 0209FF08 240092e5
	bl       Sub_020892E4             ; 0209FF0C f4a4ffeb
	ldr      r0, [r5, #0xb8]          ; 0209FF10 b80095e5
	ldr      r0, [r0, #0x24]          ; 0209FF14 240090e5
	bl       Sub_020892D0             ; 0209FF18 eca4ffeb
	ldr      r1, [r5, #0xb8]          ; 0209FF1C b81095e5
	ldr      r0, [r1]                 ; 0209FF20 000091e5
	bic      r0, r0, #0x800           ; 0209FF24 020bc0e3
	str      r0, [r1]                 ; 0209FF28 000081e5
.loc_0209FF2C:
	ldr      r1, [r5, #0xb8]          ; 0209FF2C b81095e5
	ldr      r0, [r1]                 ; 0209FF30 000091e5
	tst      r0, #0x400               ; 0209FF34 010b10e3
	beq      .loc_0209FF60            ; 0209FF38 0800000a
	ldr      r0, [r1, #0x28]          ; 0209FF3C 280091e5
	bl       Sub_020892E4             ; 0209FF40 e7a4ffeb
	ldr      r0, [r5, #0xb8]          ; 0209FF44 b80095e5
	ldr      r0, [r0, #0x28]          ; 0209FF48 280090e5
	bl       Sub_020892D0             ; 0209FF4C dfa4ffeb
	ldr      r1, [r5, #0xb8]          ; 0209FF50 b81095e5
	ldr      r0, [r1]                 ; 0209FF54 000091e5
	bic      r0, r0, #0x400           ; 0209FF58 010bc0e3
.loc_0209FF5C:
	str      r0, [r1]                 ; 0209FF5C 000081e5
.loc_0209FF60:
	ldr      r0, [r5, #0xb8]          ; 0209FF60 b80095e5
	ldr      r0, [r0, #0x10]          ; 0209FF64 100090e5
	bl       SpeciesGetInfo           ; 0209FF68 1a3200eb
	ldr      r1, [r8, #0x24]          ; 0209FF6C 241098e5
	mov      r6, r0                   ; 0209FF70 0060a0e1
	tst      r1, #2                   ; 0209FF74 020011e3
	beq      .loc_0209FFF8            ; 0209FF78 1e00000a
	ldr      sb, [sp, #0x80]          ; 0209FF7C 80909de5
	cmp      sb, #0                   ; 0209FF80 000059e3
	bne      .loc_0209FFC0            ; 0209FF84 0d00001a
	ldr      r0, [r6, #4]             ; 0209FF88 040096e5
	ldrsh    r0, [r0, #0xe]           ; 0209FF8C fe00d0e1
	bl       MsgGetStringBank7        ; 0209FF90 379901eb
	ldr      r2, [r5, #0xb8]          ; 0209FF94 b82095e5
	mov      r1, #0                   ; 0209FF98 0010a0e3
	ldr      sb, [r2, #0x28]          ; 0209FF9C 289092e5
	mov      r2, r1                   ; 0209FFA0 0120a0e1
	str      r7, [sp]                 ; 0209FFA4 00708de5
	str      r0, [sp, #4]             ; 0209FFA8 04008de5
	mov      r0, sb                   ; 0209FFAC 0900a0e1
	mov      r3, r1                   ; 0209FFB0 0130a0e1
	bl       Sub_0208927C             ; 0209FFB4 b0a4ffeb
	mov      r0, sb                   ; 0209FFB8 0900a0e1
	b        .loc_0209FFE4            ; 0209FFBC 080000ea
.loc_0209FFC0:
	ldr      r0, [r5, #0xb8]          ; 0209FFC0 b80095e5
	mov      r1, #0                   ; 0209FFC4 0010a0e3
	ldr      sl, [r0, #0x28]          ; 0209FFC8 28a090e5
	mov      r2, r1                   ; 0209FFCC 0120a0e1
	mov      r0, sl                   ; 0209FFD0 0a00a0e1
	mov      r3, r1                   ; 0209FFD4 0130a0e1
	stm      sp, {r7, sb}             ; 0209FFD8 80028de8
	bl       Sub_0208927C             ; 0209FFDC a6a4ffeb
	mov      r0, sl                   ; 0209FFE0 0a00a0e1
.loc_0209FFE4:
	bl       Sub_020892A4             ; 0209FFE4 aea4ffeb
	ldr      r1, [r5, #0xb8]          ; 0209FFE8 b81095e5
	ldr      r0, [r1]                 ; 0209FFEC 000091e5
	orr      r0, r0, #0x400           ; 0209FFF0 010b80e3
	str      r0, [r1]                 ; 0209FFF4 000081e5
.loc_0209FFF8:
	ldr      r0, [r8, #0x24]          ; 0209FFF8 240098e5
	tst      r0, #1                   ; 0209FFFC 010010e3
	ldrne    r0, [r6, #4]             ; 020A0000 04009615
	ldrne    r2, [r5, #0xb8]          ; 020A0004 b8209515
	ldrshne  r1, [r0, #2]             ; 020A0008 f210d011
	ldrne    r0, [r2, #0x1c]          ; 020A000C 1c009215
	cmpne    r1, r0                   ; 020A0010 00005111
	beq      .loc_020A00A0            ; 020A0014 2100000a
	cmp      r0, r7                   ; 020A0018 070050e1
	beq      .loc_020A002C            ; 020A001C 0200000a
	bl       ObjDestroy               ; 020A0020 5f93ffeb
	ldr      r0, [r5, #0xb8]          ; 020A0024 b80095e5
	str      r7, [r0, #0x1c]          ; 020A0028 1c7080e5
.loc_020A002C:
	ldr      r0, [r6, #4]             ; 020A002C 040096e5
	ldrsh    r0, [r0, #2]             ; 020A0030 f200d0e1
	cmp      r0, r7                   ; 020A0034 070050e1
	beq      .loc_020A00A0            ; 020A0038 1800000a
	ldr      r0, [pc, #0x150]         ; 020A003C 50019fe5
	mov      r3, #0                   ; 020A0040 0030a0e3
	str      r0, [sp, #8]             ; 020A0044 08008de5
	ldr      r7, [r5, #0xb8]          ; 020A0048 b87095e5
	ldrsh    sb, [r8, #0x20]          ; 020A004C f092d8e1
	ldrsh    r1, [r7, #0x38]          ; 020A0050 f813d7e1
	add      r0, sp, #8               ; 020A0054 08008de2
	mov      r2, #7                   ; 020A0058 0720a0e3
	add      r1, sb, r1, lsl #3       ; 020A005C 811189e0
	str      r1, [sp, #0xc]           ; 020A0060 0c108de5
	ldrsh    r1, [r7, #0x3a]          ; 020A0064 fa13d7e1
	ldrsh    r7, [r8, #0x22]          ; 020A0068 f272d8e1
	add      r1, r1, #4               ; 020A006C 041081e2
	add      r1, r7, r1, lsl #3       ; 020A0070 811187e0
	str      r1, [sp, #0x10]          ; 020A0074 10108de5
	strb     r3, [sp, #0x20]          ; 020A0078 2030cde5
	strb     r3, [sp, #0x21]          ; 020A007C 2130cde5
	str      r0, [sp]                 ; 020A0080 00008de5
	ldr      r0, [r6, #4]             ; 020A0084 040096e5
	ldr      r1, [r5, #0xb8]          ; 020A0088 b81095e5
	ldrsh    r0, [r0, #2]             ; 020A008C f200d0e1
	ldr      r1, [r1, #8]             ; 020A0090 081091e5
	bl       ObjCreate                ; 020A0094 4492ffeb
	ldr      r1, [r5, #0xb8]          ; 020A0098 b81095e5
	str      r0, [r1, #0x1c]          ; 020A009C 1c0081e5
.loc_020A00A0:
	ldr      r0, [r8, #0x24]          ; 020A00A0 240098e5
	tst      r0, #4                   ; 020A00A4 040010e3
	addeq    sp, sp, #0x5c            ; 020A00A8 5cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020A00AC f887bd08
	ldr      r0, [sp, #0x84]          ; 020A00B0 84009de5
	tst      r0, #0x4000              ; 020A00B4 010910e3
	ldrne    r1, [r5, #0xb8]          ; 020A00B8 b8109515
	ldrne    r0, [r1]                 ; 020A00BC 00009115
	orrne    r0, r0, #0x4000          ; 020A00C0 01098013
	strne    r0, [r1]                 ; 020A00C4 00008115
	ldr      r0, [sp, #0x84]          ; 020A00C8 84009de5
	tst      r0, #0x200               ; 020A00CC 020c10e3
	ldr      r0, [r5, #0xb8]          ; 020A00D0 b80095e5
	ldr      r0, [r0]                 ; 020A00D4 000090e5
	beq      .loc_020A0110            ; 020A00D8 0c00000a
	tst      r0, #0x2000              ; 020A00DC 020a10e3
	bne      .loc_020A0100            ; 020A00E0 0600001a
	bl       MsgAllocSlot             ; 020A00E4 371600eb
	mov      r1, r4                   ; 020A00E8 0410a0e1
	bl       MsgSetupPack5            ; 020A00EC 6d9901eb
	ldr      r1, [r5, #0xb8]          ; 020A00F0 b81095e5
	ldr      r0, [r1]                 ; 020A00F4 000091e5
	orr      r0, r0, #0x2000          ; 020A00F8 020a80e3
	str      r0, [r1]                 ; 020A00FC 000081e5
.loc_020A0100:
	bl       Sub_02106694             ; 020A0100 639901eb
	mov      r1, r4                   ; 020A0104 0410a0e1
	bl       ScriptSub_021066F0       ; 020A0108 789901eb
	b        .loc_020A0138            ; 020A010C 090000ea
.loc_020A0110:
	tst      r0, #0x1000              ; 020A0110 010a10e3
	bne      .loc_020A0130            ; 020A0114 0500001a
	mov      r0, r4                   ; 020A0118 0400a0e1
	bl       MsgSetupPack3Slot6       ; 020A011C db9801eb
	ldr      r1, [r5, #0xb8]          ; 020A0120 b81095e5
	ldr      r0, [r1]                 ; 020A0124 000091e5
	orr      r0, r0, #0x1000          ; 020A0128 010a80e3
	str      r0, [r1]                 ; 020A012C 000081e5
.loc_020A0130:
	mov      r0, r4                   ; 020A0130 0400a0e1
	bl       Format_021064D8          ; 020A0134 e79801eb
.loc_020A0138:
	mov      r1, r0                   ; 020A0138 0010a0e1
	ldr      r0, [r5, #0xb8]          ; 020A013C b80095e5
	sub      r4, sp, #4               ; 020A0140 04404de2
	ldrh     r3, [r0, #0x38]          ; 020A0144 b833d0e1
	ldrh     r2, [r0, #0x3a]          ; 020A0148 ba23d0e1
	strh     r3, [r4]                 ; 020A014C b030c4e1
	strh     r2, [r4, #2]             ; 020A0150 b220c4e1
	ldrh     r3, [r5, #0x18]          ; 020A0154 b831d5e1
	ldr      r2, [r4]                 ; 020A0158 002094e5
	add      r3, r3, #1               ; 020A015C 013083e2
	lsl      r3, r3, #0x10            ; 020A0160 0338a0e1
	lsr      r3, r3, #0x10            ; 020A0164 2338a0e1
	bl       ScriptSub_020A4BB4       ; 020A0168 911200eb
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020A016C 24009fe5
	mov      r1, #1                   ; 020A0170 0110a0e3
	bl       Sub_0209CB28             ; 020A0174 6bf2ffeb
	ldr      r1, [r5, #0xb8]          ; 020A0178 b81095e5
	ldr      r0, [r1]                 ; 020A017C 000091e5
	orr      r0, r0, #0x800           ; 020A0180 020b80e3
	str      r0, [r1]                 ; 020A0184 000081e5
	add      sp, sp, #0x5c            ; 020A0188 5cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020A018C f887bde8
	.word    0x00008002          ; 020A0190
	.word    0x00020061          ; 020A0194
	; func pointer -> Sub_020A019C
	.word    0x020A019C          ; 020A0198


Sub_020A019C::
; General logic (not yet identified)
; arm at 0x020A019C, 0x100 bytes
; calls: ScriptGetContext, Sub_020A50E0, Thunk_020A50AC, RandRange, Sub_0207FB50, Sub_020A4898, ObjSetPosition
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A019C f8402de9
	bl       ScriptGetContext         ; 020A01A0 56f2ffeb
	mov      r4, r0                   ; 020A01A4 0040a0e1
	ldr      r0, [r4, #0xb8]          ; 020A01A8 b80094e5
	mov      r6, #0                   ; 020A01AC 0060a0e3
	ldr      r0, [r0, #8]             ; 020A01B0 080090e5
	mov      r7, r6                   ; 020A01B4 0670a0e1
	bl       Sub_020A50E0             ; 020A01B8 c81300eb
	movs     r5, r0                   ; 020A01BC 0050b0e1
	beq      .loc_020A01E0            ; 020A01C0 0600000a
	ldr      r1, [r4, #0xb8]          ; 020A01C4 b81094e5
	ldr      r0, [r1]                 ; 020A01C8 000091e5
	bic      r0, r0, #0x60000000      ; 020A01CC 0602c0e3
	str      r0, [r1]                 ; 020A01D0 000081e5
	ldr      r0, [r4, #0xb8]          ; 020A01D4 b80094e5
	strh     r6, [r0, #0x3c]          ; 020A01D8 bc63c0e1
	b        .loc_020A020C            ; 020A01DC 0a0000ea
.loc_020A01E0:
	ldr      r0, [r4, #0xb8]          ; 020A01E0 b80094e5
	ldr      r0, [r0, #8]             ; 020A01E4 080090e5
	bl       Thunk_020A50AC           ; 020A01E8 af1300eb
	cmp      r0, #0                   ; 020A01EC 000050e3
	ldr      r0, [r4, #0xb8]          ; 020A01F0 b80094e5
	ldr      r0, [r0]                 ; 020A01F4 000090e5
	beq      .loc_020A0204            ; 020A01F8 0100000a
	tst      r0, #0x40000000          ; 020A01FC 010110e3
	b        .loc_020A0208            ; 020A0200 000000ea
.loc_020A0204:
	tst      r0, #0x20000000          ; 020A0204 020210e3
.loc_020A0208:
	movne    r6, #1                   ; 020A0208 0160a013
.loc_020A020C:
	cmp      r6, #0                   ; 020A020C 000056e3
	beq      .loc_020A0234            ; 020A0210 0700000a
	ldr      r0, [r4, #0xb8]          ; 020A0214 b80094e5
	ldrsh    r0, [r0, #0x3c]          ; 020A0218 fc03d0e1
	lsl      r0, r0, #0x11            ; 020A021C 8008a0e1
	lsr      r0, r0, #0x10            ; 020A0220 2008a0e1
	bl       RandRange                ; 020A0224 f263ffeb
	ldr      r1, [r4, #0xb8]          ; 020A0228 b81094e5
	ldrsh    r1, [r1, #0x3c]          ; 020A022C fc13d1e1
	sub      r7, r0, r1               ; 020A0230 017040e0
.loc_020A0234:
	ldr      r3, [r4, #0xb8]          ; 020A0234 b83094e5
	ldr      r2, [r3, #0x40]          ; 020A0238 402093e5
	ldr      r0, [r3, #8]             ; 020A023C 080093e5
	ldr      r1, [r3, #4]             ; 020A0240 041093e5
	ldr      r3, [r3, #0x44]          ; 020A0244 443093e5
	add      r2, r2, r7               ; 020A0248 072082e0
	bl       Sub_0207FB50             ; 020A024C 3f7effeb
	ldr      r1, [r4, #0xb8]          ; 020A0250 b81094e5
	ldr      r0, [r1, #0x1c]          ; 020A0254 1c0091e5
	cmn      r0, #1                   ; 020A0258 010070e3
	beq      .loc_020A0294            ; 020A025C 0c00000a
	ldr      r0, [r1, #0xc]           ; 020A0260 0c0091e5
	bl       Sub_020A4898             ; 020A0264 8b1100eb
	ldr      ip, [r4, #0xb8]          ; 020A0268 b8c094e5
	ldrsh    r6, [r0, #0x20]          ; 020A026C f062d0e1
	ldrsh    r1, [ip, #0x3a]          ; 020A0270 fa13dce1
	ldrsh    r3, [r0, #0x22]          ; 020A0274 f232d0e1
	ldrsh    r4, [ip, #0x38]          ; 020A0278 f843dce1
	add      r2, r1, #4               ; 020A027C 042081e2
	ldr      r0, [ip, #0x1c]          ; 020A0280 1c009ce5
	add      r1, r6, r4, lsl #3       ; 020A0284 841186e0
	sub      r1, r1, r7               ; 020A0288 071041e0
	add      r2, r3, r2, lsl #3       ; 020A028C 822183e0
	bl       ObjSetPosition           ; 020A0290 f392ffeb
.loc_020A0294:
	mov      r0, r5                   ; 020A0294 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020A0298 f880bde8


ScriptOp094::
; General logic (not yet identified)
; arm at 0x020A029C, 0x94 bytes
; calls: ScriptGetContext, Sub_0209FBA4, GfxResourceFree, Sub_02080EC0, Sub_02080ED8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A029C 10402de9
	bl       ScriptGetContext         ; 020A02A0 16f2ffeb
	mov      r4, r0                   ; 020A02A4 0040a0e1
	ldr      r0, [r4, #0xb8]          ; 020A02A8 b80094e5
	bl       Sub_0209FBA4             ; 020A02AC 3cfeffeb
	ldr      r1, [r4, #0xb8]          ; 020A02B0 b81094e5
	ldr      r0, [r1]                 ; 020A02B4 000091e5
	tst      r0, #2                   ; 020A02B8 020010e3
	popeq    {r4, pc}                 ; 020A02BC 1080bd08
	ldr      r0, [r1, #0x24]          ; 020A02C0 240091e5
	bl       GfxResourceFree          ; 020A02C4 d3a3ffeb
	ldr      r1, [r4, #0xb8]          ; 020A02C8 b81094e5
	ldr      r0, [r1]                 ; 020A02CC 000091e5
	tst      r0, #4                   ; 020A02D0 040010e3
	beq      .loc_020A02F0            ; 020A02D4 0500000a
	ldr      r0, [r1, #0x28]          ; 020A02D8 280091e5
	bl       GfxResourceFree          ; 020A02DC cda3ffeb
	ldr      r1, [r4, #0xb8]          ; 020A02E0 b81094e5
	ldr      r0, [r1]                 ; 020A02E4 000091e5
	bic      r0, r0, #4               ; 020A02E8 0400c0e3
	str      r0, [r1]                 ; 020A02EC 000081e5
.loc_020A02F0:
	ldr      r0, [r4, #0xb8]          ; 020A02F0 b80094e5
	ldr      r2, [r0, #8]             ; 020A02F4 082090e5
	ldr      r1, [r0, #0x2c]          ; 020A02F8 2c1090e5
	cmp      r2, #0                   ; 020A02FC 000052e3
	ldr      r0, [r0, #4]             ; 020A0300 040090e5
	bne      .loc_020A0310            ; 020A0304 0100001a
	bl       Sub_02080EC0             ; 020A0308 ec82ffeb
	b        .loc_020A031C            ; 020A030C 020000ea
.loc_020A0310:
	cmp      r2, #1                   ; 020A0310 010052e3
	bne      .loc_020A031C            ; 020A0314 0000001a
	bl       Sub_02080ED8             ; 020A0318 ee82ffeb
.loc_020A031C:
	ldr      r1, [r4, #0xb8]          ; 020A031C b81094e5
	ldr      r0, [r1]                 ; 020A0320 000091e5
	bic      r0, r0, #2               ; 020A0324 0200c0e3
	str      r0, [r1]                 ; 020A0328 000081e5
	pop      {r4, pc}                 ; 020A032C 1080bde8


ScriptOp095::
; General logic (not yet identified)
; arm at 0x020A0330, 0x18 bytes
; calls: ScriptReadArg, Sub_0208C438
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0330 08402de9
	bl       ScriptReadArg            ; 020A0334 e2f1ffeb
	cmn      r0, #1                   ; 020A0338 010070e3
	moveq    r0, #0x7f                ; 020A033C 7f00a003
	bl       Sub_0208C438             ; 020A0340 3cb0ffeb
	pop      {r3, pc}                 ; 020A0344 0880bde8


ScriptOp150::
; General logic (not yet identified)
; arm at 0x020A0348, 0x18 bytes
; calls: ScriptReadArg, Sub_0208C458
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0348 08402de9
	bl       ScriptReadArg            ; 020A034C dcf1ffeb
	cmn      r0, #1                   ; 020A0350 010070e3
	moveq    r0, #0x7f                ; 020A0354 7f00a003
	bl       Sub_0208C458             ; 020A0358 3eb0ffeb
	pop      {r3, pc}                 ; 020A035C 0880bde8


ScriptOp096EncounterStart::
; Script op 96: builds the wild party for the current map with
; encounter_build_wild_party when none exists, then starts the encounter task
; (task function 0x020A052C: transition effect, then the battle).
; arm at 0x020A0360, 0xB0 bytes
; calls: ScriptGetContext, ObjDestroy, EncounterBuildWildParty, TaskCreate, Sub_0209CB28, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A0360 38402de9
	bl       ScriptGetContext         ; 020A0364 e5f1ffeb
	mov      r4, r0                   ; 020A0368 0040a0e1
	ldr      r0, [r4, #0xa4]          ; 020A036C a40094e5
	mvn      r5, #0                   ; 020A0370 0050e0e3
	cmp      r0, r5                   ; 020A0374 050050e1
	beq      .loc_020A0384            ; 020A0378 0100000a
	bl       ObjDestroy               ; 020A037C 8892ffeb
	str      r5, [r4, #0xa4]          ; 020A0380 a45084e5
.loc_020A0384:
	ldr      r0, [pc, #0x70]          ; 020A0384 70009fe5
	ldr      r0, [r0, #0xc]           ; 020A0388 0c0090e5
	ldrsh    r1, [r0, #0xc]           ; 020A038C fc10d0e1
	cmn      r1, #1                   ; 020A0390 010071e3
	bne      .loc_020A03A0            ; 020A0394 0100001a
	ldrsh    r1, [r4, #0xb0]          ; 020A0398 f01bd4e1
	bl       EncounterBuildWildParty  ; 020A039C 1b0000eb
.loc_020A03A0:
	ldrh     r1, [r4, #0x18]          ; 020A03A0 b811d4e1
	; func pointer
	ldr      r0, [pc, #0x54]          ; 020A03A4 54009fe5
	add      r1, r1, #1               ; 020A03A8 011081e2
	lsl      r1, r1, #0x10            ; 020A03AC 0118a0e1
	lsr      r1, r1, #0x10            ; 020A03B0 2118a0e1
	bl       TaskCreate               ; 020A03B4 1c63ffeb
	; func pointer
	ldr      r3, [pc, #0x44]          ; 020A03B8 44309fe5
	mov      r1, #0                   ; 020A03BC 0010a0e3
	ldr      r2, [pc, #0x40]          ; 020A03C0 40209fe5
	str      r3, [r0, #0x10]          ; 020A03C4 103080e5
	str      r2, [r0, #0x1c]          ; 020A03C8 1c2080e5
	str      r1, [r0, #0x20]          ; 020A03CC 201080e5
	sub      r1, r1, #1               ; 020A03D0 011041e2
	str      r1, [r0, #0x24]          ; 020A03D4 241080e5
	str      r4, [r0, #0x50]          ; 020A03D8 504080e5
	ldr      r3, [r0, #0x14]          ; 020A03DC 143090e5
	ldr      r2, [pc, #0x14]          ; 020A03E0 14209fe5
	; ptr 0x020A09E8
	ldr      r0, [pc, #0x20]          ; 020A03E4 20009fe5
	mov      r1, #1                   ; 020A03E8 0110a0e3
	str      r3, [r2, #0x18]          ; 020A03EC 183082e5
	bl       Sub_0209CB28             ; 020A03F0 ccf1ffeb
	bl       ScriptClearRunFlag       ; 020A03F4 c5f1ffeb
	pop      {r3, r4, r5, pc}         ; 020A03F8 3880bde8
	.word    0x022328F0          ; 020A03FC
	; func pointer -> Sub_020A052C
	.word    0x020A052C          ; 020A0400
	; func pointer -> Sub_020A09A4
	.word    0x020A09A4          ; 020A0404
	.word    0x4241544C          ; 020A0408
	.word    0x020A09E8          ; 020A040C


EncounterBuildWildParty::
; encounter_build_wild_party(battle_struct, map_id): builds a random wild
; battle.  Group size is 1, or the map record's word 14 when rand_range(100)
; >= word 15.  For each enemy it picks an encounter record
; (stage_encounter_pick), stores its enemy id at battle_struct+0xC+2i, rolls
; its drop with drop_row_roll into +0x2A+2i, and shuffles the formation slots
; into the bytes at +0x1C.  The battle_struct is the global at 0x022328F0+0xC.
; arm at 0x020A0410, 0x50 bytes
; calls: StageDataOpen, DropTableOpen, StageEncountersLoad, StageMapRecordGet, RandRange
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020A0410 f0432de9
	sub      sp, sp, #0x14            ; 020A0414 14d04de2
	mov      sb, r0                   ; 020A0418 0090a0e1
	mov      r4, r1                   ; 020A041C 0140a0e1
	bl       StageDataOpen            ; 020A0420 b44b00eb
	bl       DropTableOpen            ; 020A0424 dd4c00eb
	ldrsh    r0, [sb, #0x28]          ; 020A0428 f802d9e1
	bl       StageEncountersLoad      ; 020A042C e04b00eb
	mov      r6, r0                   ; 020A0430 0060a0e1
	mov      r0, r4                   ; 020A0434 0400a0e1
	bl       StageMapRecordGet        ; 020A0438 d44b00eb
	mov      r4, r0                   ; 020A043C 0040a0e1
	mov      r0, #0x64                ; 020A0440 6400a0e3
	bl       RandRange                ; 020A0444 6a63ffeb
	ldr      r1, [r4, #0x3c]          ; 020A0448 3c1094e5
	mov      r8, #1                   ; 020A044C 0180a0e3
	cmp      r0, r1                   ; 020A0450 010050e1
	ldrge    r8, [r4, #0x38]          ; 020A0454 388094a5
	mov      r1, #0                   ; 020A0458 0010a0e3
	add      r0, sp, #0               ; 020A045C 00008de2


Sub_020A0460::
; General logic (not yet identified)
; arm at 0x020A0460, 0x1C bytes
; calls: Sub_020A0460
; called from 1 known site(s)
	.arm
	str      r1, [r0, r1, lsl #2]     ; 020A0460 011180e7
	add      r1, r1, #1               ; 020A0464 011081e2
	cmp      r1, #5                   ; 020A0468 050051e3
	blt      Sub_020A0460             ; 020A046C fbffffba
	mov      r7, #0                   ; 020A0470 0070a0e3
	add      r4, sp, #0               ; 020A0474 00408de2
	mov      r5, #5                   ; 020A0478 0550a0e3


Sub_020A047C::
; General logic (not yet identified)
; arm at 0x020A047C, 0x54 bytes
; calls: RandRange, Sub_020A047C, Sub_020A0518
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 020A047C 0500a0e1
	bl       RandRange                ; 020A0480 5b63ffeb
	cmp      r0, r7                   ; 020A0484 070050e1
	beq      .loc_020A04B4            ; 020A0488 0900000a
	ldr      r2, [r4, r0, lsl #2]     ; 020A048C 002194e7
	ldr      r1, [r4, r7, lsl #2]     ; 020A0490 071194e7
	sub      r2, r2, r1               ; 020A0494 012042e0
	str      r2, [r4, r7, lsl #2]     ; 020A0498 072184e7
	ldr      r1, [r4, r0, lsl #2]     ; 020A049C 001194e7
	sub      r1, r1, r2               ; 020A04A0 021041e0
	str      r1, [r4, r0, lsl #2]     ; 020A04A4 001184e7
	ldr      r0, [r4, r7, lsl #2]     ; 020A04A8 070194e7
	add      r0, r0, r1               ; 020A04AC 010080e0
	str      r0, [r4, r7, lsl #2]     ; 020A04B0 070184e7
.loc_020A04B4:
	add      r7, r7, #1               ; 020A04B4 017087e2
	cmp      r7, #5                   ; 020A04B8 050057e3
	blt      Sub_020A047C             ; 020A04BC eeffffba
	cmp      r8, #0                   ; 020A04C0 000058e3
	mov      r4, #0                   ; 020A04C4 0040a0e3
	ble      Sub_020A0518             ; 020A04C8 120000da
	add      r5, sp, #0               ; 020A04CC 00508de2


Sub_020A04D0::
; General logic (not yet identified)
; arm at 0x020A04D0, 0x48 bytes
; calls: StageEncounterPick, StageEncounterGet, DropRowRoll, Sub_020A04D0
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 020A04D0 0600a0e1
	bl       StageEncounterPick       ; 020A04D4 dd4b00eb
	mov      r1, r0                   ; 020A04D8 0010a0e1
	mov      r0, r6                   ; 020A04DC 0600a0e1
	bl       StageEncounterGet        ; 020A04E0 744c00eb
	ldr      r2, [r0]                 ; 020A04E4 002090e5
	add      r1, sb, r4, lsl #1       ; 020A04E8 841089e0
	strh     r2, [r1, #0xc]           ; 020A04EC bc20c1e1
	ldr      r0, [r0, #0x18]          ; 020A04F0 180090e5
	bl       DropRowRoll              ; 020A04F4 da4c00eb
	add      r3, sb, r4, lsl #1       ; 020A04F8 843089e0
	ldr      r2, [r5, r4, lsl #2]     ; 020A04FC 042195e7
	add      r1, sb, r4               ; 020A0500 041089e0
	strh     r0, [r3, #0x2a]          ; 020A0504 ba02c3e1
	add      r4, r4, #1               ; 020A0508 014084e2
	strb     r2, [r1, #0x1c]          ; 020A050C 1c20c1e5
	cmp      r4, r8                   ; 020A0510 080054e1
	blt      Sub_020A04D0             ; 020A0514 edffffba


Sub_020A0518::
; General logic (not yet identified)
; arm at 0x020A0518, 0x14 bytes
; calls: StageEncountersFree, DropTableClose, StageDataClose
; called from 1 known site(s)
	.arm
	bl       StageEncountersFree      ; 020A0518 164c00eb
	bl       DropTableClose           ; 020A051C af4c00eb
	bl       StageDataClose           ; 020A0520 844b00eb
	add      sp, sp, #0x14            ; 020A0524 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020A0528 f083bde8


Sub_020A052C::
; General logic (not yet identified)
; arm at 0x020A052C, 0x68 bytes
; calls: TaskGetCurrent, Sub_020A0594
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020A052C f0402de9
	sub      sp, sp, #0x24            ; 020A0530 24d04de2
	mov      r4, #0                   ; 020A0534 0040a0e3
	bl       TaskGetCurrent           ; 020A0538 0063ffeb
	mov      r5, r0                   ; 020A053C 0050a0e1
	ldr      r1, [r5, #0x24]          ; 020A0540 241095e5
	mvn      r0, #0                   ; 020A0544 0000e0e3
	cmp      r1, r0                   ; 020A0548 000051e1
	strne    r1, [r5, #0x20]          ; 020A054C 20108515
	strne    r0, [r5, #0x24]          ; 020A0550 24008515
	ldr      r2, [r5, #0x20]          ; 020A0554 202095e5
	ldr      r1, [pc, #0x430]         ; 020A0558 30149fe5
	cmp      r2, r1                   ; 020A055C 010052e1
	bgt      .loc_020A05B4            ; 020A0560 130000ca
	bge      .loc_020A08A4            ; 020A0564 ce0000aa
	cmp      r2, #0xca                ; 020A0568 ca0052e3
	bgt      .loc_020A05A4            ; 020A056C 0c0000ca
	cmp      r2, #0xc8                ; 020A0570 c80052e3
	blt      Sub_020A0594             ; 020A0574 060000ba
	beq      .loc_020A0648            ; 020A0578 3200000a
	cmp      r2, #0xc9                ; 020A057C c90052e3
	beq      .loc_020A074C            ; 020A0580 7100000a
	cmp      r2, #0xca                ; 020A0584 ca0052e3
	beq      .loc_020A07F8            ; 020A0588 9a00000a
	add      sp, sp, #0x24            ; 020A058C 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A0590 f080bde8


Sub_020A0594::
; General logic (not yet identified)
; arm at 0x020A0594, 0x284 bytes
; calls: HeapAlloc, AllocCountInc, Sub_020AAE84, Sub_020A3A48, ActorGetPos, Sub_020ABA78, Sub_0208CB9C, Sub_0208D020 ...
; called from 1 known site(s)
	.arm
	cmp      r2, #0                   ; 020A0594 000052e3
	beq      .loc_020A0600            ; 020A0598 1800000a
	add      sp, sp, #0x24            ; 020A059C 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A05A0 f080bde8
.loc_020A05A4:
	cmp      r2, #0x190               ; 020A05A4 190e52e3
	beq      .loc_020A0814            ; 020A05A8 9900000a
	add      sp, sp, #0x24            ; 020A05AC 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A05B0 f080bde8
.loc_020A05B4:
	add      r0, r1, #0xc8            ; 020A05B4 c80081e2
	cmp      r2, r0                   ; 020A05B8 000052e1
	bgt      .loc_020A05D4            ; 020A05BC 040000ca
	bge      .loc_020A08FC            ; 020A05C0 cd0000aa
	cmp      r2, #0x258               ; 020A05C4 960f52e3
	beq      .loc_020A08E0            ; 020A05C8 c400000a
	add      sp, sp, #0x24            ; 020A05CC 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A05D0 f080bde8
.loc_020A05D4:
	add      r0, r1, #0xc9            ; 020A05D4 c90081e2
	cmp      r2, r0                   ; 020A05D8 000052e1
	bgt      .loc_020A05EC            ; 020A05DC 020000ca
	beq      .loc_020A0954            ; 020A05E0 db00000a
	add      sp, sp, #0x24            ; 020A05E4 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A05E8 f080bde8
.loc_020A05EC:
	ldr      r0, [pc, #0x3a0]         ; 020A05EC a0039fe5
	cmp      r2, r0                   ; 020A05F0 000052e1
	beq      .loc_020A0978            ; 020A05F4 df00000a
	add      sp, sp, #0x24            ; 020A05F8 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A05FC f080bde8
.loc_020A0600:
	ldr      r0, [pc, #0x390]         ; 020A0600 90039fe5
	ldr      r1, [pc, #0x390]         ; 020A0604 90139fe5
	ldr      r0, [r0]                 ; 020A0608 000090e5
	mov      r2, #4                   ; 020A060C 0420a0e3
	bl       HeapAlloc                ; 020A0610 2d20feeb
	movs     r4, r0                   ; 020A0614 0040b0e1
	beq      .loc_020A0620            ; 020A0618 0000000a
	bl       AllocCountInc            ; 020A061C bd66ffeb
.loc_020A0620:
	mov      r1, r4                   ; 020A0620 0410a0e1
	mov      r0, #0                   ; 020A0624 0000a0e3
	str      r4, [r5, #0x28]          ; 020A0628 284085e5
	bl       Sub_020AAE84             ; 020A062C 142a00eb
	add      r0, r5, #0x44            ; 020A0630 440085e2
	bl       Sub_020A3A48             ; 020A0634 030d00eb
	mov      r0, #0xc8                ; 020A0638 c800a0e3
	add      sp, sp, #0x24            ; 020A063C 24d08de2
	str      r0, [r5, #0x24]          ; 020A0640 240085e5
	pop      {r4, r5, r6, r7, pc}     ; 020A0644 f080bde8
.loc_020A0648:
	add      r2, sp, #0x20            ; 020A0648 20208de2
	add      r3, sp, #0x1c            ; 020A064C 1c308de2
	mov      r0, r4                   ; 020A0650 0400a0e1
	mov      r1, r4                   ; 020A0654 0410a0e1
	bl       ActorGetPos              ; 020A0658 0c2c00eb
	cmp      r0, #0                   ; 020A065C 000050e3
	moveq    r0, #0x80                ; 020A0660 8000a003
	streq    r0, [r5, #0x38]          ; 020A0664 38008505
	moveq    r0, #0x60                ; 020A0668 6000a003
	beq      .loc_020A06A0            ; 020A066C 0b00000a
	add      r1, sp, #0x18            ; 020A0670 18108de2
	add      r2, sp, #0x14            ; 020A0674 14208de2
	mov      r0, r4                   ; 020A0678 0400a0e1
	bl       Sub_020ABA78             ; 020A067C fd2c00eb
	ldr      r1, [sp, #0x20]          ; 020A0680 20109de5
	ldr      r0, [sp, #0x18]          ; 020A0684 18009de5
	sub      r0, r1, r0               ; 020A0688 000041e0
	str      r0, [r5, #0x38]          ; 020A068C 380085e5
	ldr      r1, [sp, #0x1c]          ; 020A0690 1c109de5
	ldr      r0, [sp, #0x14]          ; 020A0694 14009de5
	sub      r0, r1, r0               ; 020A0698 000041e0
	sub      r0, r0, #0x10            ; 020A069C 100040e2
.loc_020A06A0:
	str      r0, [r5, #0x3c]          ; 020A06A0 3c0085e5
	mov      r0, #4                   ; 020A06A4 0400a0e3
	str      r0, [r5, #0x30]          ; 020A06A8 300085e5
	mov      r0, #0x20                ; 020A06AC 2000a0e3
	strh     r0, [r5, #0x34]          ; 020A06B0 b403c5e1
	mov      r0, #2                   ; 020A06B4 0200a0e3
	str      r0, [sp]                 ; 020A06B8 00008de5
	ldr      r1, [r5, #0x30]          ; 020A06BC 301095e5
	ldr      r2, [r5, #0x38]          ; 020A06C0 382095e5
	ldr      r3, [r5, #0x3c]          ; 020A06C4 3c3095e5
	mov      r0, r4                   ; 020A06C8 0400a0e1
	bl       Sub_0208CB9C             ; 020A06CC 32b1ffeb
	str      r0, [r5, #0x2c]          ; 020A06D0 2c0085e5
	ldrh     r1, [r5, #0x34]          ; 020A06D4 b413d5e1
	bl       Sub_0208D020             ; 020A06D8 50b2ffeb
	mov      r7, #1                   ; 020A06DC 0170a0e3
	ldr      r0, [r5, #0x2c]          ; 020A06E0 2c0095e5
	mov      r1, r7                   ; 020A06E4 0710a0e1
	mov      r2, #0x1e                ; 020A06E8 1e20a0e3
	bl       Sub_0208D04C             ; 020A06EC 56b2ffeb
	mov      r6, #0xf0                ; 020A06F0 f060a0e3
	mov      r0, r6                   ; 020A06F4 0600a0e1
	bl       Thunk_02088128           ; 020A06F8 8a9effeb
	mov      r0, #0xd                 ; 020A06FC 0d00a0e3
	stm      sp, {r0, r4}             ; 020A0700 11008de8
	mov      r0, r4                   ; 020A0704 0400a0e1
	mov      r1, r4                   ; 020A0708 0410a0e1
	mov      r2, r6                   ; 020A070C 0620a0e1
	mov      r3, r7                   ; 020A0710 0730a0e1
	str      r4, [sp, #8]             ; 020A0714 08408de5
	bl       Sub_02087A48             ; 020A0718 ca9cffeb
	mov      r0, r6                   ; 020A071C 0600a0e1
	bl       Sub_020881FC             ; 020A0720 b59effeb
	mov      r0, #3                   ; 020A0724 0300a0e3
	mov      r1, r7                   ; 020A0728 0710a0e1
	mov      r2, r7                   ; 020A072C 0720a0e1
	mov      r3, #0x3c                ; 020A0730 3c30a0e3
	bl       ScreenEffectStart        ; 020A0734 2c64ffeb
	ldr      r0, [r5, #0x20]          ; 020A0738 200095e5
	add      sp, sp, #0x24            ; 020A073C 24d08de2
	add      r0, r0, #1               ; 020A0740 010080e2
	str      r0, [r5, #0x24]          ; 020A0744 240085e5
	pop      {r4, r5, r6, r7, pc}     ; 020A0748 f080bde8
.loc_020A074C:
	ldr      r0, [r5, #0x30]          ; 020A074C 300095e5
	add      r0, r0, #3               ; 020A0750 030080e2
	str      r0, [r5, #0x30]          ; 020A0754 300085e5
	cmp      r0, #0x100               ; 020A0758 010c50e3
	movgt    r0, #0x100               ; 020A075C 010ca0c3
	strgt    r0, [r5, #0x30]          ; 020A0760 300085c5
	bgt      .loc_020A0774            ; 020A0764 020000ca
	cmp      r0, #1                   ; 020A0768 010050e3
	movlt    r0, #1                   ; 020A076C 0100a0b3
	strlt    r0, [r5, #0x30]          ; 020A0770 300085b5
	.thumb
.loc_020A0774:
	movs     r3, r0                   ; 020A0774 0300
	b        .loc_020A0EBA            ; 020A0776 a0e3
	.word    0xEBFF6468          ; 020A0778
	.word    0xE3500000          ; 020A077C
	.word    0x0A000006          ; 020A0780
	.word    0xE595002C          ; 020A0784
	.word    0xEBFFB1C3          ; 020A0788
	.word    0xE5950020          ; 020A078C
	.word    0xE28DD024          ; 020A0790
	.word    0xE2800001          ; 020A0794
	.word    0xE5850024          ; 020A0798
	.word    0xE8BD80F0          ; 020A079C
	.word    0xE28D2010          ; 020A07A0
	.word    0xE28D300C          ; 020A07A4
	.word    0xE1A00004          ; 020A07A8
	.word    0xE1A01004          ; 020A07AC
	.word    0xEBFF7CF4          ; 020A07B0
	.word    0xE59D000C          ; 020A07B4
	.word    0xE59D2010          ; 020A07B8
	.word    0xE2803008          ; 020A07BC
	.word    0xE1A00004          ; 020A07C0
	.word    0xE1A01004          ; 020A07C4
	.word    0xE58D300C          ; 020A07C8
	.word    0xEBFF7CDF          ; 020A07CC
	.word    0xE1D513B4          ; 020A07D0
	.word    0xE595002C          ; 020A07D4
	.word    0xEBFFB210          ; 020A07D8
	.word    0xE595002C          ; 020A07DC
	.word    0xE5951030          ; 020A07E0
	.word    0xE5952038          ; 020A07E4
	.word    0xE595303C          ; 020A07E8
	.word    0xEBFFB1B9          ; 020A07EC
	.word    0xE28DD024          ; 020A07F0
	.word    0xE8BD80F0          ; 020A07F4
	.arm
.loc_020A07F8:
	ldr      r0, [r5, #0x2c]          ; 020A07F8 2c0095e5
	bl       Sub_0208D080             ; 020A07FC 1fb2ffeb
	cmp      r0, #0                   ; 020A0800 000050e3
	movne    r0, #0x190               ; 020A0804 190ea013
	add      sp, sp, #0x24            ; 020A0808 24d08de2
	strne    r0, [r5, #0x24]          ; 020A080C 24008515
	pop      {r4, r5, r6, r7, pc}     ; 020A0810 f080bde8
.loc_020A0814:
	mov      r6, #0                   ; 020A0814 0060a0e3


Sub_020A0818::
; General logic (not yet identified)
; arm at 0x020A0818, 0x44 bytes
; calls: Sub_0209D0D4, Sub_020A0818, Sub_020AB088, Sub_020A1EE0
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x50]          ; 020A0818 500095e5
	add      r0, r0, r6, lsl #2       ; 020A081C 060180e0
	ldr      r0, [r0, #0x30]          ; 020A0820 300090e5
	cmp      r0, #0                   ; 020A0824 000050e3
	beq      .loc_020A083C            ; 020A0828 0300000a
	bl       Sub_0209D0D4             ; 020A082C 28f2ffeb
	ldr      r0, [r5, #0x50]          ; 020A0830 500095e5
	add      r0, r0, r6, lsl #2       ; 020A0834 060180e0
	str      r4, [r0, #0x30]          ; 020A0838 304080e5
.loc_020A083C:
	add      r6, r6, #1               ; 020A083C 016086e2
	cmp      r6, #8                   ; 020A0840 080056e3
	blt      Sub_020A0818             ; 020A0844 f3ffffba
	mov      r0, r4                   ; 020A0848 0400a0e1
	bl       Sub_020AB088             ; 020A084C 0d2a00eb
	mov      r0, r4                   ; 020A0850 0400a0e1
	bl       Sub_020A1EE0             ; 020A0854 a10500eb
	mov      r6, #8                   ; 020A0858 0860a0e3


Sub_020A085C::
; General logic (not yet identified)
; arm at 0x020A085C, 0x148 bytes
; calls: ActorExists, Sub_020AB2C0, Sub_020A085C, Sub_020AAD7C, Sub_020AAE68, Display_02083B54, Sub_0208AA18, Sub_020E1290 ...
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020A085C 0400a0e1
	mov      r1, r6                   ; 020A0860 0610a0e1
	bl       ActorExists              ; 020A0864 b52a00eb
	cmp      r0, #0                   ; 020A0868 000050e3
	beq      .loc_020A087C            ; 020A086C 0200000a
	mov      r0, r4                   ; 020A0870 0400a0e1
	mov      r1, r6                   ; 020A0874 0610a0e1
	bl       Sub_020AB2C0             ; 020A0878 902a00eb
.loc_020A087C:
	add      r6, r6, #1               ; 020A087C 016086e2
	cmp      r6, #0x1b                ; 020A0880 1b0056e3
	ble      Sub_020A085C             ; 020A0884 f4ffffda
	mov      r0, #0                   ; 020A0888 0000a0e3
	bl       Sub_020AAD7C             ; 020A088C 3a2900eb
	ldr      r0, [r5, #0x20]          ; 020A0890 200095e5
	add      sp, sp, #0x24            ; 020A0894 24d08de2
	add      r0, r0, #1               ; 020A0898 010080e2
	str      r0, [r5, #0x24]          ; 020A089C 240085e5
	pop      {r4, r5, r6, r7, pc}     ; 020A08A0 f080bde8
.loc_020A08A4:
	mov      r0, #0                   ; 020A08A4 0000a0e3
	bl       Sub_020AAE68             ; 020A08A8 6e2900eb
	cmp      r0, #0                   ; 020A08AC 000050e3
	addeq    sp, sp, #0x24            ; 020A08B0 24d08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020A08B4 f080bd08
	bl       Display_02083B54         ; 020A08B8 a58cffeb
	mov      r0, #2                   ; 020A08BC 0200a0e3
	bl       Sub_0208AA18             ; 020A08C0 54a8ffeb
	ldr      r0, [pc, #0xd4]          ; 020A08C4 d4009fe5
	ldr      r0, [r0, #0xc]           ; 020A08C8 0c0090e5
	bl       #0x2254e6c               ; 020A08CC 66d106eb
	mov      r0, #0x258               ; 020A08D0 960fa0e3
	add      sp, sp, #0x24            ; 020A08D4 24d08de2
	str      r0, [r5, #0x24]          ; 020A08D8 240085e5
	pop      {r4, r5, r6, r7, pc}     ; 020A08DC f080bde8
.loc_020A08E0:
	bl       #0x2254e50               ; 020A08E0 5ad106eb
	cmp      r0, #0                   ; 020A08E4 000050e3
	ldreq    r0, [r5, #0x20]          ; 020A08E8 20009505
	add      sp, sp, #0x24            ; 020A08EC 24d08de2
	addeq    r0, r0, #1               ; 020A08F0 01008002
	streq    r0, [r5, #0x24]          ; 020A08F4 24008505
	pop      {r4, r5, r6, r7, pc}     ; 020A08F8 f080bde8
.loc_020A08FC:
	bl       Sub_020E1290             ; 020A08FC 630201eb
	cmp      r0, #0                   ; 020A0900 000050e3
	addeq    sp, sp, #0x24            ; 020A0904 24d08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020A0908 f080bd08
	ldr      r0, [pc, #0x8c]          ; 020A090C 8c009fe5
	ldr      r6, [r0, #0xc]           ; 020A0910 0c6090e5
	cmp      r6, #0                   ; 020A0914 000056e3
	beq      .loc_020A0920            ; 020A0918 0000000a
	bl       AllocCountDec            ; 020A091C 0366ffeb
.loc_020A0920:
	ldr      r0, [pc, #0x70]          ; 020A0920 70009fe5
	mov      r1, r6                   ; 020A0924 0610a0e1
	ldr      r0, [r0]                 ; 020A0928 000090e5
	bl       HeapFree                 ; 020A092C 721ffeeb
	ldr      r0, [pc, #0x68]          ; 020A0930 68009fe5
	str      r4, [r0, #0xc]           ; 020A0934 0c4080e5
	mov      r0, #2                   ; 020A0938 0200a0e3
	bl       ModeChange               ; 020A093C 728cffeb
	ldr      r0, [r5, #0x20]          ; 020A0940 200095e5
	add      sp, sp, #0x24            ; 020A0944 24d08de2
	add      r0, r0, #1               ; 020A0948 010080e2
	str      r0, [r5, #0x24]          ; 020A094C 240085e5
	pop      {r4, r5, r6, r7, pc}     ; 020A0950 f080bde8
.loc_020A0954:
	ldr      r1, [r5, #0x28]          ; 020A0954 281095e5
	mov      r0, #0                   ; 020A0958 0000a0e3
	bl       CacheMpu_020AAF10        ; 020A095C 6b2900eb
	add      r0, r5, #0x44            ; 020A0960 440085e2
	bl       Sub_020A3ADC             ; 020A0964 5c0c00eb
	ldr      r0, [pc, #0x24]          ; 020A0968 24009fe5
	add      sp, sp, #0x24            ; 020A096C 24d08de2
	str      r0, [r5, #0x24]          ; 020A0970 240085e5
	pop      {r4, r5, r6, r7, pc}     ; 020A0974 f080bde8
.loc_020A0978:
	mov      r0, #0                   ; 020A0978 0000a0e3
	bl       Sub_0208AA18             ; 020A097C 25a8ffeb
	mov      r0, r5                   ; 020A0980 0500a0e1
	bl       Sub_02079118             ; 020A0984 e361ffeb
	add      sp, sp, #0x24            ; 020A0988 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A098C f080bde8
	.word    0x00000191          ; 020A0990
	.word    0x00002710          ; 020A0994
	.word    0x02173614          ; 020A0998
	.word    0x00001164          ; 020A099C
	.word    0x022328F0          ; 020A09A0


Sub_020A09A4::
; General logic (not yet identified)
; arm at 0x020A09A4, 0x60 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree, Sub_0208BF10
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A09A4 10402de9
	bl       TaskGetCurrent           ; 020A09A8 e461ffeb
	ldr      r4, [r0, #0x28]          ; 020A09AC 284090e5
	cmp      r4, #0                   ; 020A09B0 000054e3
	beq      .loc_020A09BC            ; 020A09B4 0000000a
	bl       AllocCountDec            ; 020A09B8 dc65ffeb
.loc_020A09BC:
	ldr      r0, [pc, #0x1c]          ; 020A09BC 1c009fe5
	mov      r1, r4                   ; 020A09C0 0410a0e1
	ldr      r0, [r0]                 ; 020A09C4 000090e5
	bl       HeapFree                 ; 020A09C8 4b1ffeeb
	bl       Sub_0208BF10             ; 020A09CC 4fadffeb
	ldr      r0, [pc, #0xc]           ; 020A09D0 0c009fe5
	mov      r1, #0                   ; 020A09D4 0010a0e3
	str      r1, [r0, #0x18]          ; 020A09D8 181080e5
	pop      {r4, pc}                 ; 020A09DC 1080bde8
	.word    0x02173614          ; 020A09E0
	.word    0x022328F0          ; 020A09E4
	.word    0xE59F0010          ; 020A09E8
	.word    0xE5900018          ; 020A09EC
	.word    0xE3500000          ; 020A09F0
	.word    0x03A00001          ; 020A09F4
	.word    0x13A00000          ; 020A09F8
	.thumb
.loc_020A09FC:
	vrhadd.u16 d14, d14, d31            ; 020A09FC 1eff2fe1
	cmp      r0, #0xf0                ; 020A0A00 f028
	lsls     r3, r4, #8               ; 020A0A02 2302


EncounterStructInit::
; Clears the 0x34-byte encounter/battle struct (enemy ids and drops = 0xFFFF)
; and fills the stage id (+0x28), the map record's words 4 and 7 (+0x24,
; +0x26) and a default value for +0x26 chosen at random when it is -1.
; thumb at 0x020A0A04, 0x158 bytes
; called from 2 known site(s)
	.thumb
	lsrs     r0, r7                   ; 020A0A04 f840
	.hword   0xE92D              ; 020A0A06
	.word    0xE24DD008          ; 020A0A08
	.word    0xE59F213C          ; 020A0A0C
	.word    0xE59F713C          ; 020A0A10
	.word    0xE1D2C0B0          ; 020A0A14
	.word    0xE1D260B2          ; 020A0A18
	.word    0xE1D230B4          ; 020A0A1C
	.word    0xE597200C          ; 020A0A20
	.word    0xE1A05000          ; 020A0A24
	.word    0xE1A04001          ; 020A0A28
	.word    0xE1CDC0B0          ; 020A0A2C
	.word    0xE1CD60B2          ; 020A0A30
	.word    0xE1CD30B4          ; 020A0A34
	.word    0xE3520000          ; 020A0A38
	.word    0x1A000008          ; 020A0A3C
	.word    0xE59F0110          ; 020A0A40
	.word    0xE3A01034          ; 020A0A44
	.word    0xE5900000          ; 020A0A48
	.word    0xE3A02004          ; 020A0A4C
	.word    0xEBFE1F1D          ; 020A0A50
	.word    0xE1B06000          ; 020A0A54
	.word    0x0A000000          ; 020A0A58
	.word    0xEBFF65AD          ; 020A0A5C
	.word    0xE587600C          ; 020A0A60
	.word    0xE3A06000          ; 020A0A64
	.word    0xE597000C          ; 020A0A68
	.word    0xE1A01006          ; 020A0A6C
	.word    0xE3A02034          ; 020A0A70
	.word    0xEBFD9D43          ; 020A0A74
	.word    0xE3E02000          ; 020A0A78
	.word    0xE597100C          ; 020A0A7C
	.word    0xE1A00086          ; 020A0A80
	.word    0xE2866001          ; 020A0A84
	.word    0xE18120B0          ; 020A0A88
	.word    0xE3560006          ; 020A0A8C
	.word    0xBAFFFFF9          ; 020A0A90
	.word    0xE3A02000          ; 020A0A94
	.word    0xE3E01000          ; 020A0A98
	.word    0xE597000C          ; 020A0A9C
	.word    0xE0800082          ; 020A0AA0
	.word    0xE1C010BC          ; 020A0AA4
	.word    0xE597000C          ; 020A0AA8
	.word    0xE0800082          ; 020A0AAC
	.word    0xE2822001          ; 020A0AB0
	.word    0xE1C012BA          ; 020A0AB4
	.word    0xE3520005          ; 020A0AB8
	.word    0xBAFFFFF6          ; 020A0ABC
	.word    0xE597000C          ; 020A0AC0
	.word    0xE3E06000          ; 020A0AC4
	.word    0xE1540006          ; 020A0AC8
	.word    0x028DD008          ; 020A0ACC
	.word    0xE1C042B8          ; 020A0AD0
	.word    0x08BD80F8          ; 020A0AD4
	.word    0xEB004A06          ; 020A0AD8
	.word    0xE1A00005          ; 020A0ADC
	.word    0xEB004A2A          ; 020A0AE0
	.word    0xE5902010          ; 020A0AE4
	.word    0xE597100C          ; 020A0AE8
	.word    0xE1C122B4          ; 020A0AEC
	.word    0xE590101C          ; 020A0AF0
	.word    0xE597000C          ; 020A0AF4
	.word    0xE1C012B6          ; 020A0AF8
	.word    0xE597000C          ; 020A0AFC
	.word    0xE1D002F6          ; 020A0B00
	.word    0xE1500006          ; 020A0B04
	.word    0x1A00000D          ; 020A0B08
	.word    0xE3A000C0          ; 020A0B0C
	.word    0xEB003171          ; 020A0B10
	.word    0xE3500000          ; 020A0B14
	.word    0x1597000C          ; 020A0B18
	.word    0x13A01023          ; 020A0B1C
	.word    0x11C012B6          ; 020A0B20
	.word    0x1A000006          ; 020A0B24
	.word    0xE3A00003          ; 020A0B28
	.word    0xEBFF61B0          ; 020A0B2C
	.word    0xE28D1000          ; 020A0B30
	.word    0xE1A00080          ; 020A0B34
	.word    0xE19110F0          ; 020A0B38
	.word    0xE597000C          ; 020A0B3C
	.word    0xE1C012B6          ; 020A0B40
	.word    0xEB0049FB          ; 020A0B44
	.word    0xE28DD008          ; 020A0B48
	.word    0xE8BD80F8          ; 020A0B4C
	.word    0x02121F0C          ; 020A0B50
	.word    0x022328F0          ; 020A0B54
	.word    0x02173614          ; 020A0B58


ScriptSub_020A0B5C::
; General logic (not yet identified)
; arm at 0x020A0B5C, 0x44 bytes
; calls: AllocCountDec, HeapFree
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 020A0B5C 10402de9
	ldr      r0, [pc, #0x30]          ; 020A0B60 30009fe5
	ldr      r4, [r0, #0xc]           ; 020A0B64 0c4090e5
	cmp      r4, #0                   ; 020A0B68 000054e3
	popeq    {r4, pc}                 ; 020A0B6C 1080bd08
	beq      .loc_020A0B78            ; 020A0B70 0000000a
	bl       AllocCountDec            ; 020A0B74 6d65ffeb
.loc_020A0B78:
	ldr      r0, [pc, #0x1c]          ; 020A0B78 1c009fe5
	mov      r1, r4                   ; 020A0B7C 0410a0e1
	ldr      r0, [r0]                 ; 020A0B80 000090e5
	bl       HeapFree                 ; 020A0B84 dc1efeeb
	ldr      r0, [pc, #8]             ; 020A0B88 08009fe5
	mov      r1, #0                   ; 020A0B8C 0010a0e3
	str      r1, [r0, #0xc]           ; 020A0B90 0c1080e5
	pop      {r4, pc}                 ; 020A0B94 1080bde8
	.word    0x022328F0          ; 020A0B98
	.word    0x02173614          ; 020A0B9C


ScriptOp101::
; Leaf function (calls nothing)
; arm at 0x020A0BA0, 0x10 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020A0BA0 30402de9
	sub      sp, sp, #0xc             ; 020A0BA4 0cd04de2
	mov      r5, #0                   ; 020A0BA8 0050a0e3
	add      r4, sp, #0               ; 020A0BAC 00408de2


Sub_020A0BB0::
; General logic (not yet identified)
; arm at 0x020A0BB0, 0x2C bytes
; calls: ScriptReadArg, Sub_020A0BB0
; called from 1 known site(s)
	.arm
	bl       ScriptReadArg            ; 020A0BB0 c3efffeb
	lsl      r1, r5, #1               ; 020A0BB4 8510a0e1
	add      r5, r5, #1               ; 020A0BB8 015085e2
	strh     r0, [r4, r1]             ; 020A0BBC b10084e1
	cmp      r5, #5                   ; 020A0BC0 050055e3
	blt      Sub_020A0BB0             ; 020A0BC4 f9ffffba
	mov      r5, #0                   ; 020A0BC8 0050a0e3
	ldr      r1, [pc, #0x48]          ; 020A0BCC 48109fe5
	mov      r4, r5                   ; 020A0BD0 0540a0e1
	add      ip, sp, #0               ; 020A0BD4 00c08de2
	mvn      r0, #0                   ; 020A0BD8 0000e0e3


Sub_020A0BDC::
; General logic (not yet identified)
; arm at 0x020A0BDC, 0x44 bytes
; calls: Sub_020A0BDC
; called from 1 known site(s)
	.arm
	lsl      r2, r5, #1               ; 020A0BDC 8520a0e1
	ldrsh    r3, [ip, r2]             ; 020A0BE0 f2309ce1
	cmp      r3, r0                   ; 020A0BE4 000053e1
	beq      .loc_020A0C08            ; 020A0BE8 0600000a
	ldr      r2, [r1, #0xc]           ; 020A0BEC 0c2091e5
	add      r2, r2, r4, lsl #1       ; 020A0BF0 842082e0
	strh     r3, [r2, #0xc]           ; 020A0BF4 bc30c2e1
	ldr      r2, [r1, #0xc]           ; 020A0BF8 0c2091e5
	add      r2, r2, r4               ; 020A0BFC 042082e0
	strb     r5, [r2, #0x1c]          ; 020A0C00 1c50c2e5
	add      r4, r4, #1               ; 020A0C04 014084e2
.loc_020A0C08:
	add      r5, r5, #1               ; 020A0C08 015085e2
	cmp      r5, #5                   ; 020A0C0C 050055e3
	blt      Sub_020A0BDC             ; 020A0C10 f1ffffba
	add      sp, sp, #0xc             ; 020A0C14 0cd08de2
	pop      {r4, r5, pc}             ; 020A0C18 3080bde8
	.word    0x022328F0          ; 020A0C1C


ScriptOp102::
; General logic (not yet identified)
; arm at 0x020A0C20, 0x8C bytes
; calls: ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A0C20 10402de9
	ldr      r4, [pc, #0x7c]          ; 020A0C24 7c409fe5
	bl       ScriptReadArg            ; 020A0C28 a5efffeb
	tst      r0, #8                   ; 020A0C2C 080010e3
	ldrne    r2, [r4, #0xc]           ; 020A0C30 0c209415
	ldrbne   r1, [r2, #0x21]          ; 020A0C34 2110d215
	orrne    r1, r1, #1               ; 020A0C38 01108113
	strbne   r1, [r2, #0x21]          ; 020A0C3C 2110c215
	tst      r0, #0x10                ; 020A0C40 100010e3
	ldrne    r2, [r4, #0xc]           ; 020A0C44 0c209415
	ldrbne   r1, [r2, #0x21]          ; 020A0C48 2110d215
	orrne    r1, r1, #2               ; 020A0C4C 02108113
	strbne   r1, [r2, #0x21]          ; 020A0C50 2110c215
	tst      r0, #2                   ; 020A0C54 020010e3
	ldrne    r2, [r4, #0xc]           ; 020A0C58 0c209415
	ldrbne   r1, [r2, #0x21]          ; 020A0C5C 2110d215
	orrne    r1, r1, #4               ; 020A0C60 04108113
	strbne   r1, [r2, #0x21]          ; 020A0C64 2110c215
	tst      r0, #4                   ; 020A0C68 040010e3
	ldrne    r2, [r4, #0xc]           ; 020A0C6C 0c209415
	ldrbne   r1, [r2, #0x21]          ; 020A0C70 2110d215
	orrne    r1, r1, #8               ; 020A0C74 08108113
	strbne   r1, [r2, #0x21]          ; 020A0C78 2110c215
	tst      r0, #0x20                ; 020A0C7C 200010e3
	ldrne    r2, [r4, #0xc]           ; 020A0C80 0c209415
	ldrbne   r1, [r2, #0x21]          ; 020A0C84 2110d215
	orrne    r1, r1, #0x10            ; 020A0C88 10108113
	strbne   r1, [r2, #0x21]          ; 020A0C8C 2110c215
	tst      r0, #0x40                ; 020A0C90 400010e3
	ldrne    r1, [r4, #0xc]           ; 020A0C94 0c109415
	ldrbne   r0, [r1, #0x21]          ; 020A0C98 2100d115
	orrne    r0, r0, #0x20            ; 020A0C9C 20008013
	strbne   r0, [r1, #0x21]          ; 020A0CA0 2100c115
	pop      {r4, pc}                 ; 020A0CA4 1080bde8
	.word    0x022328F0          ; 020A0CA8


Sub_020A0CAC::
; General logic (not yet identified)
; arm at 0x020A0CAC, 0x1C bytes
; calls: ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0CAC 08402de9
	bl       ScriptReadArg            ; 020A0CB0 83efffeb
	ldr      r1, [pc, #8]             ; 020A0CB4 08109fe5
	ldr      r1, [r1, #0xc]           ; 020A0CB8 0c1091e5
	strh     r0, [r1, #0x26]          ; 020A0CBC b602c1e1
	pop      {r3, pc}                 ; 020A0CC0 0880bde8
	.word    0x022328F0          ; 020A0CC4


Sub_020A0CC8::
; General logic (not yet identified)
; arm at 0x020A0CC8, 0x1C bytes
; calls: ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0CC8 08402de9
	bl       ScriptReadArg            ; 020A0CCC 7cefffeb
	ldr      r1, [pc, #8]             ; 020A0CD0 08109fe5
	ldr      r1, [r1, #0xc]           ; 020A0CD4 0c1091e5
	strh     r0, [r1, #0x24]          ; 020A0CD8 b402c1e1
	pop      {r3, pc}                 ; 020A0CDC 0880bde8
	.word    0x022328F0          ; 020A0CE0


Sub_020A0CE4::
; General logic (not yet identified)
; arm at 0x020A0CE4, 0x1C bytes
; calls: ScriptGetContext, EncounterStructInit
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0CE4 08402de9
	bl       ScriptGetContext         ; 020A0CE8 84efffeb
	mov      r1, r0                   ; 020A0CEC 0010a0e1
	ldrsh    r0, [r1, #0xb0]          ; 020A0CF0 f00bd1e1
	ldrsh    r1, [r1, #0xc4]          ; 020A0CF4 f41cd1e1
	bl       EncounterStructInit      ; 020A0CF8 41ffffeb
	pop      {r3, pc}                 ; 020A0CFC 0880bde8


ScriptOp097::
; General logic (not yet identified)
; arm at 0x020A0D00, 0x18 bytes
; calls: ScriptGetContext, Sub_0208C118
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A0D00 10402de9
	bl       ScriptGetContext         ; 020A0D04 7defffeb
	mov      r4, r0                   ; 020A0D08 0040a0e1
	bl       Sub_0208C118             ; 020A0D0C 01adffeb
	str      r0, [r4, #0xc0]          ; 020A0D10 c00084e5
	pop      {r4, pc}                 ; 020A0D14 1080bde8


ScriptOp098::
; General logic (not yet identified)
; arm at 0x020A0D18, 0x14 bytes
; calls: ScriptGetContext, Sub_0208BFE0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0D18 08402de9
	bl       ScriptGetContext         ; 020A0D1C 77efffeb
	ldr      r0, [r0, #0xc0]          ; 020A0D20 c00090e5
	bl       Sub_0208BFE0             ; 020A0D24 adacffeb
	pop      {r3, pc}                 ; 020A0D28 0880bde8


ScriptOp099StageTrigger::
; Script op 99 (stage id or -1, arg): picks the stage (from the map's default
; stage when -1), checks the map record's flag conditions and, when they pass,
; starts the event given by the stage table header words.  Previously mis-
; named flag_branch.
; arm at 0x020A0D2C, 0xF4 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0208AA18, StageMapDefaultStage, StageDataOpen, StageMapRecordGet, StageEncountersLoad, EventFlagTest ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A0D2C f0412de9
	bl       ScriptGetContext         ; 020A0D30 72efffeb
	mov      r6, r0                   ; 020A0D34 0060a0e1
	bl       ScriptReadArg            ; 020A0D38 61efffeb
	lsl      r0, r0, #0x10            ; 020A0D3C 0008a0e1
	asr      r5, r0, #0x10            ; 020A0D40 4058a0e1
	bl       ScriptReadArg            ; 020A0D44 5eefffeb
	mov      r4, r0                   ; 020A0D48 0040a0e1
	mov      r0, #5                   ; 020A0D4C 0500a0e3
	bl       Sub_0208AA18             ; 020A0D50 30a7ffeb
	bl       #0x2264100               ; 020A0D54 e90c07eb
	cmp      r0, #0                   ; 020A0D58 000050e3
	moveq    r4, #0                   ; 020A0D5C 0040a003
	cmn      r5, #1                   ; 020A0D60 010075e3
	strhne   r5, [r6, #0xc4]          ; 020A0D64 b45cc611
	bne      .loc_020A0D78            ; 020A0D68 0200001a
	ldrsh    r0, [r6, #0xb0]          ; 020A0D6C f00bd6e1
	bl       StageMapDefaultStage     ; 020A0D70 aa4900eb
	strh     r0, [r6, #0xc4]          ; 020A0D74 b40cc6e1
.loc_020A0D78:
	ldrsh    r0, [r6, #0xc4]          ; 020A0D78 f40cd6e1
	cmn      r0, #1                   ; 020A0D7C 010070e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020A0D80 f081bd08
	mov      r7, #0                   ; 020A0D84 0070a0e3
	bl       StageDataOpen            ; 020A0D88 5a4900eb
	ldrsh    r0, [r6, #0xb0]          ; 020A0D8C f00bd6e1
	bl       StageMapRecordGet        ; 020A0D90 7e4900eb
	mov      r5, r0                   ; 020A0D94 0050a0e1
	ldrsh    r0, [r6, #0xc4]          ; 020A0D98 f40cd6e1
	bl       StageEncountersLoad      ; 020A0D9C 844900eb
	ldr      r1, [r5, #0x20]          ; 020A0DA0 201095e5
	mov      r6, r0                   ; 020A0DA4 0060a0e1
	tst      r1, #1                   ; 020A0DA8 010011e3
	movne    r8, #2                   ; 020A0DAC 0280a013
	ldr      r0, [r5, #0x30]          ; 020A0DB0 300095e5
	moveq    r8, #1                   ; 020A0DB4 0180a003
	cmn      r0, #1                   ; 020A0DB8 010070e3
	addeq    r7, r7, #1               ; 020A0DBC 01708702
	beq      .loc_020A0DD8            ; 020A0DC0 0400000a
	bl       EventFlagTest            ; 020A0DC4 c43000eb
	ldr      r1, [r5, #0x20]          ; 020A0DC8 201095e5
	and      r1, r1, #2               ; 020A0DCC 021001e2
	teq      r1, r0                   ; 020A0DD0 000031e1
	addeq    r7, r7, #1               ; 020A0DD4 01708702
.loc_020A0DD8:
	ldr      r0, [r5, #0x34]          ; 020A0DD8 340095e5
	cmn      r0, #1                   ; 020A0DDC 010070e3
	addeq    r7, r7, #1               ; 020A0DE0 01708702
	beq      .loc_020A0DFC            ; 020A0DE4 0400000a
	bl       EventFlagTest            ; 020A0DE8 bb3000eb
	ldr      r1, [r5, #0x20]          ; 020A0DEC 201095e5
	and      r1, r1, #4               ; 020A0DF0 041001e2
	teq      r1, r0                   ; 020A0DF4 000031e1
	addeq    r7, r7, #1               ; 020A0DF8 01708702
.loc_020A0DFC:
	cmp      r7, r8                   ; 020A0DFC 080057e1
	blt      ScriptSub_020A0E20       ; 020A0E00 060000ba
	mov      r5, #0                   ; 020A0E04 0050a0e3
	mov      r0, r5                   ; 020A0E08 0500a0e1
	bl       ScriptSub_020ABD14       ; 020A0E0C c02b00eb
	mov      r0, r5                   ; 020A0E10 0500a0e1
	mov      r1, r4                   ; 020A0E14 0410a0e1
	ldm      r6, {r2, r3}             ; 020A0E18 0c0096e8
	bl       ScriptEncounterZoneSet   ; 020A0E1C a82b00eb


ScriptSub_020A0E20::
; General logic (not yet identified)
; arm at 0x020A0E20, 0xC bytes
; calls: StageEncountersFree, StageDataClose
; called from 1 known site(s)
	.arm
	bl       StageEncountersFree      ; 020A0E20 d44900eb
	bl       StageDataClose           ; 020A0E24 434900eb
	pop      {r4, r5, r6, r7, r8, pc} ; 020A0E28 f081bde8


ScriptOp106::
; General logic (not yet identified)
; arm at 0x020A0E2C, 0x48 bytes
; calls: ScriptReadArg, ActorSetPose, ScriptSub_020AB3F0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A0E2C 70402de9
	bl       ScriptReadArg            ; 020A0E30 23efffeb
	mov      r6, r0                   ; 020A0E34 0060a0e1
	bl       ScriptReadArg            ; 020A0E38 21efffeb
	mov      r5, r0                   ; 020A0E3C 0050a0e1
	bl       ScriptReadArg            ; 020A0E40 1fefffeb
	mov      r4, r0                   ; 020A0E44 0040a0e1
	bl       ScriptReadArg            ; 020A0E48 1defffeb
	mov      r3, r4                   ; 020A0E4C 0430a0e1
	mov      r4, r0                   ; 020A0E50 0040a0e1
	mov      r1, r6                   ; 020A0E54 0610a0e1
	mvn      r2, #0                   ; 020A0E58 0020e0e3
	bl       ActorSetPose             ; 020A0E5C 4b2900eb
	mov      r0, r4                   ; 020A0E60 0400a0e1
	mov      r1, r6                   ; 020A0E64 0610a0e1
	mov      r2, r5                   ; 020A0E68 0520a0e1
	bl       ScriptSub_020AB3F0       ; 020A0E6C 5f2900eb
	pop      {r4, r5, r6, pc}         ; 020A0E70 7080bde8


ScriptOp109SpawnTask::
; General logic (not yet identified)
; arm at 0x020A0E74, 0x74 bytes
; calls: ScriptGetContext, TaskCreate, Sub_0209CB28, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0E74 08402de9
	bl       ScriptGetContext         ; 020A0E78 20efffeb
	ldrh     r1, [r0, #0x18]          ; 020A0E7C b811d0e1
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 020A0E80 4c009fe5
	add      r1, r1, #1               ; 020A0E84 011081e2
	lsl      r1, r1, #0x10            ; 020A0E88 0118a0e1
	lsr      r1, r1, #0x10            ; 020A0E8C 2118a0e1
	bl       TaskCreate               ; 020A0E90 6560ffeb
	; ptr 0x020A10F4
	ldr      r3, [pc, #0x3c]          ; 020A0E94 3c309fe5
	ldr      r2, [pc, #0x3c]          ; 020A0E98 3c209fe5
	str      r3, [r0, #0x10]          ; 020A0E9C 103080e5
	str      r2, [r0, #0x1c]          ; 020A0EA0 1c2080e5
	mov      r1, #0                   ; 020A0EA4 0010a0e3
	str      r1, [r0, #0x20]          ; 020A0EA8 201080e5
	sub      r1, r1, #1               ; 020A0EAC 011041e2
	str      r1, [r0, #0x24]          ; 020A0EB0 241080e5
	ldr      r3, [r0, #0x14]          ; 020A0EB4 143090e5
	ldr      r2, [pc, #0x20]          ; 020A0EB8 20209fe5
	; ptr 0x020A10D8
	ldr      r0, [pc, #0x20]          ; 020A0EBC 20009fe5
	mov      r1, #1                   ; 020A0EC0 0110a0e3
	str      r3, [r2, #0x18]          ; 020A0EC4 183082e5
	bl       Sub_0209CB28             ; 020A0EC8 16efffeb
	bl       ScriptClearRunFlag       ; 020A0ECC 0fefffeb
	pop      {r3, pc}                 ; 020A0ED0 0880bde8
	; func pointer -> Sub_020A0EE8
	.word    0x020A0EE8          ; 020A0ED4
	.word    0x020A10F4          ; 020A0ED8
	.word    0x4D464144          ; 020A0EDC
	.word    0x022328F0          ; 020A0EE0
	.word    0x020A10D8          ; 020A0EE4


Sub_020A0EE8::
; General logic (not yet identified)
; arm at 0x020A0EE8, 0x4C bytes
; calls: TaskGetCurrent, Sub_020A0F34
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020A0EE8 78402de9
	sub      sp, sp, #0x14            ; 020A0EEC 14d04de2
	bl       TaskGetCurrent           ; 020A0EF0 9260ffeb
	mov      r4, r0                   ; 020A0EF4 0040a0e1
	ldr      r1, [r4, #0x24]          ; 020A0EF8 241094e5
	mvn      r0, #0                   ; 020A0EFC 0000e0e3
	cmp      r1, r0                   ; 020A0F00 000051e1
	strne    r1, [r4, #0x20]          ; 020A0F04 20108415
	strne    r0, [r4, #0x24]          ; 020A0F08 24008415
	ldr      r1, [r4, #0x20]          ; 020A0F0C 201094e5
	cmp      r1, #0xc9                ; 020A0F10 c90051e3
	bgt      .loc_020A0F44            ; 020A0F14 0a0000ca
	cmp      r1, #0xc8                ; 020A0F18 c80051e3
	blt      Sub_020A0F34             ; 020A0F1C 040000ba
	beq      .loc_020A102C            ; 020A0F20 4100000a
	cmp      r1, #0xc9                ; 020A0F24 c90051e3
	beq      .loc_020A10A8            ; 020A0F28 5e00000a
	add      sp, sp, #0x14            ; 020A0F2C 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A0F30 7880bde8


Sub_020A0F34::
; General logic (not yet identified)
; arm at 0x020A0F34, 0x1D4 bytes
; calls: ActorGetPos, Sub_020ABA78, Sub_0208CB9C, Sub_0208D020, Sub_0208D04C, ScreenEffectStart, Sub_0208D080, Sub_02079118
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 020A0F34 000051e3
	beq      .loc_020A0F58            ; 020A0F38 0600000a
	add      sp, sp, #0x14            ; 020A0F3C 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A0F40 7880bde8
.loc_020A0F44:
	ldr      r0, [pc, #0x188]         ; 020A0F44 88019fe5
	cmp      r1, r0                   ; 020A0F48 000051e1
	beq      .loc_020A10C4            ; 020A0F4C 5c00000a
	add      sp, sp, #0x14            ; 020A0F50 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A0F54 7880bde8
.loc_020A0F58:
	mov      r5, #0                   ; 020A0F58 0050a0e3
	add      r2, sp, #0x10            ; 020A0F5C 10208de2
	add      r3, sp, #0xc             ; 020A0F60 0c308de2
	mov      r0, r5                   ; 020A0F64 0500a0e1
	mov      r1, r5                   ; 020A0F68 0510a0e1
	bl       ActorGetPos              ; 020A0F6C c72900eb
	cmp      r0, #0                   ; 020A0F70 000050e3
	moveq    r0, #0x80                ; 020A0F74 8000a003
	streq    r0, [r4, #0x38]          ; 020A0F78 38008405
	moveq    r0, #0x60                ; 020A0F7C 6000a003
	beq      .loc_020A0FB4            ; 020A0F80 0b00000a
	add      r1, sp, #8               ; 020A0F84 08108de2
	add      r2, sp, #4               ; 020A0F88 04208de2
	mov      r0, r5                   ; 020A0F8C 0500a0e1
	bl       Sub_020ABA78             ; 020A0F90 b82a00eb
	ldr      r1, [sp, #0x10]          ; 020A0F94 10109de5
	ldr      r0, [sp, #8]             ; 020A0F98 08009de5
	sub      r0, r1, r0               ; 020A0F9C 000041e0
	str      r0, [r4, #0x38]          ; 020A0FA0 380084e5
	ldr      r1, [sp, #0xc]           ; 020A0FA4 0c109de5
	ldr      r0, [sp, #4]             ; 020A0FA8 04009de5
	sub      r0, r1, r0               ; 020A0FAC 000041e0
	sub      r0, r0, #0x10            ; 020A0FB0 100040e2
.loc_020A0FB4:
	str      r0, [r4, #0x3c]          ; 020A0FB4 3c0084e5
	mov      r0, #0x100               ; 020A0FB8 010ca0e3
	str      r0, [r4, #0x30]          ; 020A0FBC 300084e5
	mov      r0, #0x20                ; 020A0FC0 2000a0e3
	strh     r0, [r4, #0x34]          ; 020A0FC4 b403c4e1
	mov      r0, #2                   ; 020A0FC8 0200a0e3
	str      r0, [sp]                 ; 020A0FCC 00008de5
	mov      r6, #0                   ; 020A0FD0 0060a0e3
	ldr      r1, [r4, #0x30]          ; 020A0FD4 301094e5
	ldr      r2, [r4, #0x38]          ; 020A0FD8 382094e5
	ldr      r3, [r4, #0x3c]          ; 020A0FDC 3c3094e5
	mov      r0, r6                   ; 020A0FE0 0600a0e1
	bl       Sub_0208CB9C             ; 020A0FE4 ecaeffeb
	str      r0, [r4, #0x2c]          ; 020A0FE8 2c0084e5
	ldrh     r1, [r4, #0x34]          ; 020A0FEC b413d4e1
	bl       Sub_0208D020             ; 020A0FF0 0ab0ffeb
	mov      r5, #0x1e                ; 020A0FF4 1e50a0e3
	ldr      r0, [r4, #0x2c]          ; 020A0FF8 2c0094e5
	mov      r1, r6                   ; 020A0FFC 0610a0e1
	mov      r2, r5                   ; 020A1000 0520a0e1
	bl       Sub_0208D04C             ; 020A1004 10b0ffeb
	mov      r3, r5                   ; 020A1008 0530a0e1
	mov      r0, r6                   ; 020A100C 0600a0e1
	mov      r1, r6                   ; 020A1010 0610a0e1
	mov      r2, r6                   ; 020A1014 0620a0e1
	bl       ScreenEffectStart        ; 020A1018 f361ffeb
	mov      r0, #0xc8                ; 020A101C c800a0e3
	add      sp, sp, #0x14            ; 020A1020 14d08de2
	str      r0, [r4, #0x24]          ; 020A1024 240084e5
	pop      {r3, r4, r5, r6, pc}     ; 020A1028 7880bde8
.loc_020A102C:
	ldr      r0, [r4, #0x30]          ; 020A102C 300094e5
	sub      r0, r0, #9               ; 020A1030 090040e2
	str      r0, [r4, #0x30]          ; 020A1034 300084e5
	cmp      r0, #0x100               ; 020A1038 010c50e3
	movgt    r0, #0x100               ; 020A103C 010ca0c3
	strgt    r0, [r4, #0x30]          ; 020A1040 300084c5
	bgt      .loc_020A1054            ; 020A1044 020000ca
	cmp      r0, #1                   ; 020A1048 010050e3
	movlt    r0, #1                   ; 020A104C 0100a0b3
	strlt    r0, [r4, #0x30]          ; 020A1050 300084b5
	.thumb
.loc_020A1054:
	movs     r0, r0                   ; 020A1054 0000
	b        .loc_020A179A            ; 020A1056 a0e3
	.word    0xEBFF6230          ; 020A1058
	.word    0xE3500000          ; 020A105C
	.word    0x0A000006          ; 020A1060
	.word    0xE594002C          ; 020A1064
	.word    0xEBFFAF8B          ; 020A1068
	.word    0xE5940020          ; 020A106C
	.word    0xE28DD014          ; 020A1070
	.word    0xE2800001          ; 020A1074
	.word    0xE5840024          ; 020A1078
	.word    0xE8BD8078          ; 020A107C
	.word    0xE1D413B4          ; 020A1080
	.word    0xE594002C          ; 020A1084
	.word    0xEBFFAFE4          ; 020A1088
	.word    0xE594002C          ; 020A108C
	.word    0xE5941030          ; 020A1090
	.word    0xE5942038          ; 020A1094
	.word    0xE594303C          ; 020A1098
	.word    0xEBFFAF8D          ; 020A109C
	.word    0xE28DD014          ; 020A10A0
	.word    0xE8BD8078          ; 020A10A4
	.arm
.loc_020A10A8:
	ldr      r0, [r4, #0x2c]          ; 020A10A8 2c0094e5
	bl       Sub_0208D080             ; 020A10AC f3afffeb
	cmp      r0, #0                   ; 020A10B0 000050e3
	ldrne    r0, [pc, #0x18]          ; 020A10B4 18009f15
	add      sp, sp, #0x14            ; 020A10B8 14d08de2
	strne    r0, [r4, #0x24]          ; 020A10BC 24008415
	pop      {r3, r4, r5, r6, pc}     ; 020A10C0 7880bde8
.loc_020A10C4:
	mov      r0, r4                   ; 020A10C4 0400a0e1
	bl       Sub_02079118             ; 020A10C8 1260ffeb
	add      sp, sp, #0x14            ; 020A10CC 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A10D0 7880bde8
	.word    0x00002710          ; 020A10D4
	.word    0xE59F0010          ; 020A10D8
	.word    0xE5900018          ; 020A10DC
	.word    0xE3500000          ; 020A10E0
	.word    0x03A00001          ; 020A10E4
	.word    0x13A00000          ; 020A10E8
	.word    0xE12FFF1E          ; 020A10EC
	.word    0x022328F0          ; 020A10F0
	.word    0xE59F0008          ; 020A10F4
	.word    0xE3A01000          ; 020A10F8
	.word    0xE5801018          ; 020A10FC
	.word    0xE12FFF1E          ; 020A1100
	.word    0x022328F0          ; 020A1104


ScriptOp110MsgSetup::
; General logic (not yet identified)
; arm at 0x020A1108, 0x1C4 bytes
; calls: ScriptGetContext, ScriptReadArg, MsgSetupPack3Slot6, ScriptSub_020A5494, Format_021064D8, ScriptSub_020A5558, ScriptSub_020A55F8, ScriptSub_020A55EC ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020A1108 f84f2de9
	sub      sp, sp, #0x50            ; 020A110C 50d04de2
	bl       ScriptGetContext         ; 020A1110 7aeeffeb
	mov      sl, r0                   ; 020A1114 00a0a0e1
	bl       ScriptReadArg            ; 020A1118 69eeffeb
	mov      sb, r0                   ; 020A111C 0090a0e1
	bl       ScriptReadArg            ; 020A1120 67eeffeb
	mov      r8, r0                   ; 020A1124 0080a0e1
	bl       ScriptReadArg            ; 020A1128 65eeffeb
	mov      r7, r0                   ; 020A112C 0070a0e1
	bl       ScriptReadArg            ; 020A1130 63eeffeb
	mov      r6, r0                   ; 020A1134 0060a0e1
	bl       ScriptReadArg            ; 020A1138 61eeffeb
	mov      r5, r0                   ; 020A113C 0050a0e1
	bl       ScriptReadArg            ; 020A1140 5feeffeb
	mov      fp, r0                   ; 020A1144 00b0a0e1
	bl       ScriptReadArg            ; 020A1148 5deeffeb
	str      r0, [sp]                 ; 020A114C 00008de5
	mov      r0, r6                   ; 020A1150 0600a0e1
	bl       MsgSetupPack3Slot6       ; 020A1154 cd9401eb
	mov      r0, #8                   ; 020A1158 0800a0e3
	mov      r1, #0x40                ; 020A115C 4010a0e3
	bl       ScriptSub_020A5494       ; 020A1160 cb1000eb
	mov      r4, r0                   ; 020A1164 0040a0e1
	mov      r0, r6                   ; 020A1168 0600a0e1
	bl       Format_021064D8          ; 020A116C d99401eb
	mov      r1, r0                   ; 020A1170 0010a0e1
	mov      r0, r4                   ; 020A1174 0400a0e1
	bl       ScriptSub_020A5558       ; 020A1178 f61000eb
	mov      r0, r5                   ; 020A117C 0500a0e1
	bl       Format_021064D8          ; 020A1180 d49401eb
	mov      r1, r0                   ; 020A1184 0010a0e1
	mov      r0, r4                   ; 020A1188 0400a0e1
	bl       ScriptSub_020A5558       ; 020A118C f11000eb
	mov      r0, fp                   ; 020A1190 0b00a0e1
	bl       Format_021064D8          ; 020A1194 cf9401eb
	mov      r1, r0                   ; 020A1198 0010a0e1
	mov      r0, r4                   ; 020A119C 0400a0e1
	bl       ScriptSub_020A5558       ; 020A11A0 ec1000eb
	ldr      r0, [sp]                 ; 020A11A4 00009de5
	bl       Format_021064D8          ; 020A11A8 ca9401eb
	mov      r1, r0                   ; 020A11AC 0010a0e1
	mov      r0, r4                   ; 020A11B0 0400a0e1
	bl       ScriptSub_020A5558       ; 020A11B4 e71000eb
	mov      r5, #0                   ; 020A11B8 0050a0e3
	add      r0, sl, #0x78            ; 020A11BC 78008ae2
	add      r0, r0, r8, lsl #2       ; 020A11C0 080180e0
	str      r0, [sp, #0x28]          ; 020A11C4 28008de5
	orr      r0, r7, #0x40000000      ; 020A11C8 010187e3
	str      r0, [sp, #0x2c]          ; 020A11CC 2c008de5
	sub      r0, r5, #1               ; 020A11D0 010045e2
	str      sb, [sp, #0x18]          ; 020A11D4 18908de5
	str      r4, [sp, #0x30]          ; 020A11D8 30408de5
	tst      r7, #0x7c0               ; 020A11DC 1f0d17e3
	str      r5, [sp, #4]             ; 020A11E0 04508de5
	str      r5, [sp, #8]             ; 020A11E4 08508de5
	str      r5, [sp, #0x14]          ; 020A11E8 14508de5
	str      r0, [sp, #0xc]           ; 020A11EC 0c008de5
	beq      .loc_020A1268            ; 020A11F0 1c00000a
	bl       ScriptReadArg            ; 020A11F4 32eeffeb
	mov      r7, r0                   ; 020A11F8 0070a0e1
	bl       ScriptReadArg            ; 020A11FC 30eeffeb
	mov      r6, r0                   ; 020A1200 0060a0e1
	mov      r0, r7                   ; 020A1204 0700a0e1
	bl       Format_021064D8          ; 020A1208 b29401eb
	mov      r1, r0                   ; 020A120C 0010a0e1
	mov      r0, r4                   ; 020A1210 0400a0e1
	bl       ScriptSub_020A5558       ; 020A1214 cf1000eb
	mov      r0, r6                   ; 020A1218 0600a0e1
	bl       Format_021064D8          ; 020A121C ad9401eb
	mov      r1, r0                   ; 020A1220 0010a0e1
	mov      r0, r4                   ; 020A1224 0400a0e1
	bl       ScriptSub_020A5558       ; 020A1228 ca1000eb
	mov      r0, #0xf                 ; 020A122C 0f00a0e3
	mov      r1, r5                   ; 020A1230 0510a0e1
	strb     r0, [sp, #0x10]          ; 020A1234 1000cde5
	strb     r0, [sp, #0x11]          ; 020A1238 1100cde5
	strb     r0, [sp, #0x12]          ; 020A123C 1200cde5
	mov      r0, r4                   ; 020A1240 0400a0e1
	bl       ScriptSub_020A55F8       ; 020A1244 eb1000eb
	mov      r5, r0                   ; 020A1248 0050a0e1
	mov      r0, r4                   ; 020A124C 0400a0e1
	mov      r1, #1                   ; 020A1250 0110a0e3
	bl       ScriptSub_020A55EC       ; 020A1254 e41000eb
	mov      r2, r0                   ; 020A1258 0020a0e1
	mov      r1, r5                   ; 020A125C 0510a0e1
	add      r0, sp, #4               ; 020A1260 04008de2
	b        .loc_020A12A8            ; 020A1264 0f0000ea
.loc_020A1268:
	mov      r6, #0xf                 ; 020A1268 0f60a0e3
	mov      r3, #0xe                 ; 020A126C 0e30a0e3
	mov      r2, #0xd                 ; 020A1270 0d20a0e3
	mov      r0, r4                   ; 020A1274 0400a0e1
	mov      r1, #3                   ; 020A1278 0310a0e3
	strb     r6, [sp, #0x10]          ; 020A127C 1060cde5
	strb     r3, [sp, #0x11]          ; 020A1280 1130cde5
	strb     r2, [sp, #0x12]          ; 020A1284 1220cde5
	bl       ScriptSub_020A55F8       ; 020A1288 da1000eb
	mov      r6, r0                   ; 020A128C 0060a0e1
	mov      r0, r4                   ; 020A1290 0400a0e1
	mov      r1, r5                   ; 020A1294 0510a0e1
	bl       ScriptSub_020A55EC       ; 020A1298 d31000eb
	mov      r2, r0                   ; 020A129C 0020a0e1
	add      r0, sp, #4               ; 020A12A0 04008de2
	mov      r1, r6                   ; 020A12A4 0610a0e1
.loc_020A12A8:
	bl       Sub_02098EC0             ; 020A12A8 04dfffeb
	bl       Thunk_02106530           ; 020A12AC 9f9401eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 020A12B0 10009fe5
	mov      r1, #1                   ; 020A12B4 0110a0e3
	bl       Sub_0209CB28             ; 020A12B8 1aeeffeb
	bl       ScriptClearRunFlag       ; 020A12BC 13eeffeb
	add      sp, sp, #0x50            ; 020A12C0 50d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A12C4 f88fbde8
	; func pointer -> Sub_0209AB68
	.word    0x0209AB68          ; 020A12C8


ScriptOp111Touch::
; General logic (not yet identified)
; arm at 0x020A12CC, 0xF0 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_020ABA78, TouchGetX, TouchGetY, ScriptSub_0209E560, Thunk_0207B3A0, Sub_02079EE4 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020A12CC f0472de9
	sub      sp, sp, #0x18            ; 020A12D0 18d04de2
	bl       ScriptGetContext         ; 020A12D4 09eeffeb
	mov      r8, r0                   ; 020A12D8 0080a0e1
	bl       ScriptReadArg            ; 020A12DC f8edffeb
	mov      sb, r0                   ; 020A12E0 0090a0e1
	bl       ScriptReadArg            ; 020A12E4 f6edffeb
	ldr      r6, [r8, #0x50]          ; 020A12E8 506098e5
	mov      r4, #0                   ; 020A12EC 0040a0e3
	mov      r7, r0                   ; 020A12F0 0070a0e1
	mov      r0, r4                   ; 020A12F4 0400a0e1
	add      r1, sp, #4               ; 020A12F8 04108de2
	add      r2, sp, #0               ; 020A12FC 00208de2
	ldr      r5, [r6, #0xc]           ; 020A1300 0c5096e5
	bl       Sub_020ABA78             ; 020A1304 db2900eb
	bl       TouchGetX                ; 020A1308 2868ffeb
	ldr      r1, [sp, #4]             ; 020A130C 04109de5
	add      r0, r1, r0               ; 020A1310 000081e0
	lsl      r0, r0, #0x10            ; 020A1314 0008a0e1
	lsr      sl, r0, #0x10            ; 020A1318 20a8a0e1
	bl       TouchGetY                ; 020A131C 2768ffeb
	ldr      r2, [sp]                 ; 020A1320 00209de5
	add      r1, r5, r6               ; 020A1324 061085e0
	add      r0, r2, r0               ; 020A1328 000082e0
	lsl      r0, r0, #0x10            ; 020A132C 0008a0e1
	lsr      r5, r0, #0x10            ; 020A1330 2058a0e1
	mov      r0, r7                   ; 020A1334 0700a0e1
	bl       ScriptSub_0209E560       ; 020A1338 88f4ffeb
	ldrsh    r2, [r0, #2]             ; 020A133C f220d0e1
	ldrsh    r1, [r0]                 ; 020A1340 f010d0e1
	strh     r1, [sp, #8]             ; 020A1344 b810cde1
	strh     r2, [sp, #0x10]          ; 020A1348 b021cde1
	ldrsh    r2, [r0, #6]             ; 020A134C f620d0e1
	ldrsh    r1, [r0, #4]             ; 020A1350 f410d0e1
	strh     r1, [sp, #0xa]           ; 020A1354 ba10cde1
	strh     r2, [sp, #0x12]          ; 020A1358 b221cde1
	ldrsh    r2, [r0, #0xa]           ; 020A135C fa20d0e1
	ldrsh    r1, [r0, #8]             ; 020A1360 f810d0e1
	strh     r1, [sp, #0xc]           ; 020A1364 bc10cde1
	strh     r2, [sp, #0x14]          ; 020A1368 b421cde1
	ldrsh    r1, [r0, #0xe]           ; 020A136C fe10d0e1
	ldrsh    r0, [r0, #0xc]           ; 020A1370 fc00d0e1
	strh     r0, [sp, #0xe]           ; 020A1374 be00cde1
	strh     r1, [sp, #0x16]          ; 020A1378 b611cde1
	bl       Thunk_0207B3A0           ; 020A137C 0768ffeb
	cmp      r0, #0                   ; 020A1380 000050e3
	beq      .loc_020A13B0            ; 020A1384 0900000a
	add      r0, sp, #8               ; 020A1388 08008de2
	mov      r1, r4                   ; 020A138C 0410a0e1
	mov      r2, sl                   ; 020A1390 0a20a0e1
	mov      r3, r5                   ; 020A1394 0530a0e1
	bl       Sub_02079EE4             ; 020A1398 d162ffeb
	cmp      r0, #0                   ; 020A139C 000050e3
	beq      .loc_020A13B0            ; 020A13A0 0200000a
	bl       Sub_0207B3F0             ; 020A13A4 1168ffeb
	add      sp, sp, #0x18            ; 020A13A8 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A13AC f087bde8
.loc_020A13B0:
	str      sb, [r8, #0x54]          ; 020A13B0 549088e5
	add      sp, sp, #0x18            ; 020A13B4 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A13B8 f087bde8


ScriptOp112Touch::
; General logic (not yet identified)
; arm at 0x020A13BC, 0xC4 bytes
; calls: ScriptGetContext, ScriptReadArg, TouchGetX, TouchGetY, Sub_02098D04, Thunk_0207B3A0, Sub_02079EE4, Sub_0207B3F0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020A13BC f8432de9
	sub      sp, sp, #0x18            ; 020A13C0 18d04de2
	bl       ScriptGetContext         ; 020A13C4 cdedffeb
	mov      r8, r0                   ; 020A13C8 0080a0e1
	bl       ScriptReadArg            ; 020A13CC bcedffeb
	mov      r7, r0                   ; 020A13D0 0070a0e1
	bl       ScriptReadArg            ; 020A13D4 baedffeb
	strh     r0, [sp]                 ; 020A13D8 b000cde1
	bl       ScriptReadArg            ; 020A13DC b8edffeb
	strh     r0, [sp, #2]             ; 020A13E0 b200cde1
	bl       ScriptReadArg            ; 020A13E4 b6edffeb
	strh     r0, [sp, #4]             ; 020A13E8 b400cde1
	bl       ScriptReadArg            ; 020A13EC b4edffeb
	strh     r0, [sp, #6]             ; 020A13F0 b600cde1
	bl       TouchGetX                ; 020A13F4 ed67ffeb
	mov      r6, r0                   ; 020A13F8 0060a0e1
	bl       TouchGetY                ; 020A13FC ef67ffeb
	ldrh     r3, [sp]                 ; 020A1400 b030dde1
	sub      ip, sp, #8               ; 020A1404 08c04de2
	ldrh     r2, [sp, #2]             ; 020A1408 b220dde1
	strh     r3, [ip]                 ; 020A140C b030cce1
	mov      sb, #0                   ; 020A1410 0090a0e3
	ldrh     r1, [sp, #4]             ; 020A1414 b410dde1
	strh     r2, [ip, #2]             ; 020A1418 b220cce1
	add      r4, sp, #8               ; 020A141C 08408de2
	strh     r1, [ip, #4]             ; 020A1420 b410cce1
	ldrh     r1, [sp, #6]             ; 020A1424 b610dde1
	mov      r5, r0                   ; 020A1428 0050a0e1
	mov      r0, r4                   ; 020A142C 0400a0e1
	strh     r1, [ip, #6]             ; 020A1430 b610cce1
	mov      r3, sb                   ; 020A1434 0930a0e1
	ldm      ip, {r1, r2}             ; 020A1438 06009ce8
	bl       Sub_02098D04             ; 020A143C 30deffeb
	bl       Thunk_0207B3A0           ; 020A1440 d667ffeb
	cmp      r0, #0                   ; 020A1444 000050e3
	beq      .loc_020A1474            ; 020A1448 0900000a
	mov      r0, r4                   ; 020A144C 0400a0e1
	mov      r1, sb                   ; 020A1450 0910a0e1
	mov      r2, r6                   ; 020A1454 0620a0e1
	mov      r3, r5                   ; 020A1458 0530a0e1
	bl       Sub_02079EE4             ; 020A145C a062ffeb
	cmp      r0, #0                   ; 020A1460 000050e3
	beq      .loc_020A1474            ; 020A1464 0200000a
	bl       Sub_0207B3F0             ; 020A1468 e067ffeb
	add      sp, sp, #0x18            ; 020A146C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A1470 f883bde8
.loc_020A1474:
	str      r7, [r8, #0x54]          ; 020A1474 547088e5
	add      sp, sp, #0x18            ; 020A1478 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A147C f883bde8


ScriptOp113::
; General logic (not yet identified)
; arm at 0x020A1480, 0x60 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_020ABA78, ScriptSub_02098DF0, Sub_0207B3F0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A1480 70402de9
	sub      sp, sp, #8               ; 020A1484 08d04de2
	bl       ScriptGetContext         ; 020A1488 9cedffeb
	mov      r6, r0                   ; 020A148C 0060a0e1
	bl       ScriptReadArg            ; 020A1490 8bedffeb
	mov      r4, #0                   ; 020A1494 0040a0e3
	mov      r5, r0                   ; 020A1498 0050a0e1
	add      r1, sp, #4               ; 020A149C 04108de2
	add      r2, sp, #0               ; 020A14A0 00208de2
	mov      r0, r4                   ; 020A14A4 0400a0e1
	bl       Sub_020ABA78             ; 020A14A8 722900eb
	ldr      r0, [r6, #0xa4]          ; 020A14AC a40096e5
	sub      r1, r4, #1               ; 020A14B0 011044e2
	cmp      r0, r1                   ; 020A14B4 010050e1
	beq      .loc_020A14D4            ; 020A14B8 0500000a
	bl       ScriptSub_02098DF0       ; 020A14BC 4bdeffeb
	cmp      r0, #0                   ; 020A14C0 000050e3
	beq      .loc_020A14D4            ; 020A14C4 0200000a
	bl       Sub_0207B3F0             ; 020A14C8 c867ffeb
	add      sp, sp, #8               ; 020A14CC 08d08de2
	pop      {r4, r5, r6, pc}         ; 020A14D0 7080bde8
.loc_020A14D4:
	str      r5, [r6, #0x54]          ; 020A14D4 545086e5
	add      sp, sp, #8               ; 020A14D8 08d08de2
	pop      {r4, r5, r6, pc}         ; 020A14DC 7080bde8


ScriptOp114ActorSetPose::
; General logic (not yet identified)
; arm at 0x020A14E0, 0x34 bytes
; calls: ScriptReadArg, ActorSetPose
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A14E0 70402de9
	bl       ScriptReadArg            ; 020A14E4 76edffeb
	mov      r6, r0                   ; 020A14E8 0060a0e1
	bl       ScriptReadArg            ; 020A14EC 74edffeb
	mov      r5, r0                   ; 020A14F0 0050a0e1
	bl       ScriptReadArg            ; 020A14F4 72edffeb
	mov      r4, r0                   ; 020A14F8 0040a0e1
	bl       ScriptReadArg            ; 020A14FC 70edffeb
	mov      r1, r6                   ; 020A1500 0610a0e1
	mov      r2, r4                   ; 020A1504 0420a0e1
	mov      r3, r5                   ; 020A1508 0530a0e1
	bl       ActorSetPose             ; 020A150C 9f2700eb
	pop      {r4, r5, r6, pc}         ; 020A1510 7080bde8


ScriptOp115::
; General logic (not yet identified)
; arm at 0x020A1514, 0xC0 bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptSub_020AB490
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A1514 f8402de9
	bl       ScriptGetContext         ; 020A1518 78edffeb
	mov      r5, r0                   ; 020A151C 0050a0e1
	bl       ScriptReadArg            ; 020A1520 67edffeb
	mov      r6, r0                   ; 020A1524 0060a0e1
	bl       ScriptReadArg            ; 020A1528 65edffeb
	mov      r4, r0                   ; 020A152C 0040a0e1
	bl       ScriptReadArg            ; 020A1530 63edffeb
	mov      r7, r0                   ; 020A1534 0070a0e1
	bl       ScriptReadArg            ; 020A1538 61edffeb
	mov      r1, r4                   ; 020A153C 0410a0e1
	bl       ScriptSub_020AB490       ; 020A1540 d22700eb
	cmp      r0, #0                   ; 020A1544 000050e3
	poplt    {r3, r4, r5, r6, r7, pc} ; 020A1548 f880bdb8
	tst      r7, #1                   ; 020A154C 010017e3
	beq      .loc_020A155C            ; 020A1550 0100000a
	cmp      r0, #0                   ; 020A1554 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A1558 f880bd08
.loc_020A155C:
	tst      r7, #2                   ; 020A155C 020017e3
	beq      .loc_020A156C            ; 020A1560 0100000a
	cmp      r0, #1                   ; 020A1564 010050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A1568 f880bd08
.loc_020A156C:
	tst      r7, #4                   ; 020A156C 040017e3
	beq      .loc_020A157C            ; 020A1570 0100000a
	cmp      r0, #2                   ; 020A1574 020050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A1578 f880bd08
.loc_020A157C:
	tst      r7, #8                   ; 020A157C 080017e3
	beq      .loc_020A158C            ; 020A1580 0100000a
	cmp      r0, #3                   ; 020A1584 030050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A1588 f880bd08
.loc_020A158C:
	tst      r7, #0x10                ; 020A158C 100017e3
	beq      .loc_020A159C            ; 020A1590 0100000a
	cmp      r0, #4                   ; 020A1594 040050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A1598 f880bd08
.loc_020A159C:
	tst      r7, #0x20                ; 020A159C 200017e3
	beq      .loc_020A15AC            ; 020A15A0 0100000a
	cmp      r0, #5                   ; 020A15A4 050050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A15A8 f880bd08
.loc_020A15AC:
	tst      r7, #0x40                ; 020A15AC 400017e3
	beq      .loc_020A15BC            ; 020A15B0 0100000a
	cmp      r0, #6                   ; 020A15B4 060050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A15B8 f880bd08
.loc_020A15BC:
	tst      r7, #0x80                ; 020A15BC 800017e3
	beq      .loc_020A15CC            ; 020A15C0 0100000a
	cmp      r0, #7                   ; 020A15C4 070050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A15C8 f880bd08
.loc_020A15CC:
	str      r6, [r5, #0x54]          ; 020A15CC 546085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020A15D0 f880bde8


ScriptOp119SpawnTask::
; General logic (not yet identified)
; arm at 0x020A15D4, 0x90 bytes
; calls: ScriptReadArg, ScriptGetContext, TaskCreate, Sub_0209CB28, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A15D4 38402de9
	bl       ScriptReadArg            ; 020A15D8 39edffeb
	mov      r4, r0                   ; 020A15DC 0040a0e1
	bl       ScriptGetContext         ; 020A15E0 46edffeb
	mov      r5, r0                   ; 020A15E4 0050a0e1
	ldrh     r1, [r5, #0x18]          ; 020A15E8 b811d5e1
	; func pointer
	ldr      r0, [pc, #0x5c]          ; 020A15EC 5c009fe5
	add      r1, r1, #1               ; 020A15F0 011081e2
	lsl      r1, r1, #0x10            ; 020A15F4 0118a0e1
	lsr      r1, r1, #0x10            ; 020A15F8 2118a0e1
	bl       TaskCreate               ; 020A15FC 8a5effeb
	; func pointer
	ldr      ip, [pc, #0x4c]          ; 020A1600 4cc09fe5
	mov      r2, #0                   ; 020A1604 0020a0e3
	add      r1, r5, #0x78            ; 020A1608 781085e2
	ldr      r3, [pc, #0x44]          ; 020A160C 44309fe5
	str      ip, [r0, #0x10]          ; 020A1610 10c080e5
	str      r3, [r0, #0x1c]          ; 020A1614 1c3080e5
	str      r2, [r0, #0x20]          ; 020A1618 202080e5
	sub      r2, r2, #1               ; 020A161C 012042e2
	str      r2, [r0, #0x24]          ; 020A1620 242080e5
	str      r2, [r0, #0x2c]          ; 020A1624 2c2080e5
	add      r1, r1, r4, lsl #2       ; 020A1628 041181e0
	str      r1, [r0, #0x30]          ; 020A162C 301080e5
	ldr      r3, [r0, #0x14]          ; 020A1630 143090e5
	ldr      r2, [pc, #0x20]          ; 020A1634 20209fe5
	; ptr 0x020A17C0
	ldr      r0, [pc, #0x20]          ; 020A1638 20009fe5
	mov      r1, #1                   ; 020A163C 0110a0e3
	str      r3, [r2, #0x18]          ; 020A1640 183082e5
	bl       Sub_0209CB28             ; 020A1644 37edffeb
	bl       ScriptClearRunFlag       ; 020A1648 30edffeb
	pop      {r3, r4, r5, pc}         ; 020A164C 3880bde8
	; func pointer -> Sub_020A1664
	.word    0x020A1664          ; 020A1650
	; func pointer -> Sub_020A17A4
	.word    0x020A17A4          ; 020A1654
	.word    0x47524E44          ; 020A1658
	.word    0x022328F0          ; 020A165C
	.word    0x020A17C0          ; 020A1660


Sub_020A1664::
; General logic (not yet identified)
; arm at 0x020A1664, 0x4C bytes
; calls: TaskGetCurrent, Sub_020A16B0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A1664 70402de9
	sub      sp, sp, #0x28            ; 020A1668 28d04de2
	bl       TaskGetCurrent           ; 020A166C b35effeb
	mov      r4, r0                   ; 020A1670 0040a0e1
	ldr      r1, [r4, #0x24]          ; 020A1674 241094e5
	mvn      r0, #0                   ; 020A1678 0000e0e3
	cmp      r1, r0                   ; 020A167C 000051e1
	strne    r1, [r4, #0x20]          ; 020A1680 20108415
	strne    r0, [r4, #0x24]          ; 020A1684 24008415
	ldr      r1, [r4, #0x20]          ; 020A1688 201094e5
	cmp      r1, #0xc9                ; 020A168C c90051e3
	bgt      .loc_020A16C4            ; 020A1690 0b0000ca
	cmp      r1, #0xc8                ; 020A1694 c80051e3
	blt      Sub_020A16B0             ; 020A1698 040000ba
	beq      .loc_020A16D8            ; 020A169C 0d00000a
	cmp      r1, #0xc9                ; 020A16A0 c90051e3
	beq      .loc_020A1744            ; 020A16A4 2600000a
	add      sp, sp, #0x28            ; 020A16A8 28d08de2
	pop      {r4, r5, r6, pc}         ; 020A16AC 7080bde8


Sub_020A16B0::
; General logic (not yet identified)
; arm at 0x020A16B0, 0xF4 bytes
; calls: Sub_020ADD18, Sub_020B76DC, Sub_020B76A4, Sub_020B7728, Sub_020ADD78, Sub_02079118
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 020A16B0 000051e3
	moveq    r0, #0xc8                ; 020A16B4 c800a003
	add      sp, sp, #0x28            ; 020A16B8 28d08de2
	streq    r0, [r4, #0x24]          ; 020A16BC 24008405
	pop      {r4, r5, r6, pc}         ; 020A16C0 7080bde8
.loc_020A16C4:
	ldr      r0, [pc, #0xd4]          ; 020A16C4 d4009fe5
	cmp      r1, r0                   ; 020A16C8 000051e1
	beq      .loc_020A1790            ; 020A16CC 2f00000a
	add      sp, sp, #0x28            ; 020A16D0 28d08de2
	pop      {r4, r5, r6, pc}         ; 020A16D4 7080bde8
.loc_020A16D8:
	mov      r2, #0                   ; 020A16D8 0020a0e3
	mov      r1, #8                   ; 020A16DC 0810a0e3
	mov      r0, #7                   ; 020A16E0 0700a0e3
	str      r2, [sp, #0xc]           ; 020A16E4 0c208de5
	str      r2, [sp, #0x10]          ; 020A16E8 10208de5
	str      r1, [sp, #0x14]          ; 020A16EC 14108de5
	str      r1, [sp, #0x18]          ; 020A16F0 18108de5
	str      r0, [sp, #0x1c]          ; 020A16F4 1c008de5
	bl       Sub_020ADD18             ; 020A16F8 863100eb
	sub      lr, sp, #0x10            ; 020A16FC 10e04de2
	add      r1, r4, #0x2c            ; 020A1700 2c1084e2
	add      ip, sp, #0xc             ; 020A1704 0cc08de2
	mov      r5, lr                   ; 020A1708 0e50a0e1
	str      r1, [sp, #0x24]          ; 020A170C 24108de5
	str      r0, [sp, #0x20]          ; 020A1710 20008de5
	ldm      ip!, {r0, r1, r2, r3}    ; 020A1714 0f00bce8
	stm      r5!, {r0, r1, r2, r3}    ; 020A1718 0f00a5e8
	ldm      ip, {r0, r1, r2}         ; 020A171C 07009ce8
	stm      r5, {r0, r1, r2}         ; 020A1720 070085e8
	ldm      lr, {r0, r1, r2, r3}     ; 020A1724 0f009ee8
	bl       Sub_020B76DC             ; 020A1728 eb5700eb
	bl       Sub_020B76A4             ; 020A172C dc5700eb
	ldr      r0, [r4, #0x20]          ; 020A1730 200094e5
	add      sp, sp, #0x28            ; 020A1734 28d08de2
	add      r0, r0, #1               ; 020A1738 010080e2
	str      r0, [r4, #0x24]          ; 020A173C 240084e5
	pop      {r4, r5, r6, pc}         ; 020A1740 7080bde8
.loc_020A1744:
	bl       Sub_020B7728             ; 020A1744 f75700eb
	cmp      r0, #0                   ; 020A1748 000050e3
	addeq    sp, sp, #0x28            ; 020A174C 28d08d02
	popeq    {r4, r5, r6, pc}         ; 020A1750 7080bd08
	ldr      r6, [r4, #0x2c]          ; 020A1754 2c6094e5
	mvn      r5, #0                   ; 020A1758 0050e0e3
	cmp      r6, r5                   ; 020A175C 050056e1
	bne      .loc_020A1778            ; 020A1760 0400001a
	bl       Sub_020ADD78             ; 020A1764 833100eb
	cmp      r6, r0                   ; 020A1768 000056e1
	ldreq    r0, [r4, #0x30]          ; 020A176C 30009405
	streq    r5, [r0]                 ; 020A1770 00508005
	beq      .loc_020A1780            ; 020A1774 0100000a
.loc_020A1778:
	ldr      r0, [r4, #0x30]          ; 020A1778 300094e5
	str      r6, [r0]                 ; 020A177C 006080e5
.loc_020A1780:
	ldr      r0, [pc, #0x18]          ; 020A1780 18009fe5
	add      sp, sp, #0x28            ; 020A1784 28d08de2
	str      r0, [r4, #0x24]          ; 020A1788 240084e5
	pop      {r4, r5, r6, pc}         ; 020A178C 7080bde8
.loc_020A1790:
	mov      r0, r4                   ; 020A1790 0400a0e1
	bl       Sub_02079118             ; 020A1794 5f5effeb
	add      sp, sp, #0x28            ; 020A1798 28d08de2
	pop      {r4, r5, r6, pc}         ; 020A179C 7080bde8
	.word    0x00002710          ; 020A17A0


Sub_020A17A4::
; General logic (not yet identified)
; arm at 0x020A17A4, 0x38 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A17A4 08402de9
	bl       TaskGetCurrent           ; 020A17A8 645effeb
	ldr      r0, [pc, #8]             ; 020A17AC 08009fe5
	mov      r1, #0                   ; 020A17B0 0010a0e3
	str      r1, [r0, #0x18]          ; 020A17B4 181080e5
	pop      {r3, pc}                 ; 020A17B8 0880bde8
	.word    0x022328F0          ; 020A17BC
	.word    0xE59F0010          ; 020A17C0
	.word    0xE5900018          ; 020A17C4
	.word    0xE3500000          ; 020A17C8
	.word    0x03A00001          ; 020A17CC
	.word    0x13A00000          ; 020A17D0
	.word    0xE12FFF1E          ; 020A17D4
	.word    0x022328F0          ; 020A17D8


ScriptOp116SpawnTask::
; General logic (not yet identified)
; arm at 0x020A17DC, 0xB8 bytes
; calls: ScriptReadArg, ScriptGetContext, ObjDestroy, TaskCreate, Sub_0209CB28, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A17DC f8402de9
	bl       ScriptReadArg            ; 020A17E0 b7ecffeb
	mov      r4, r0                   ; 020A17E4 0040a0e1
	bl       ScriptReadArg            ; 020A17E8 b5ecffeb
	mov      r5, r0                   ; 020A17EC 0050a0e1
	bl       ScriptGetContext         ; 020A17F0 c2ecffeb
	mov      r6, r0                   ; 020A17F4 0060a0e1
	ldr      r0, [r6, #0xa4]          ; 020A17F8 a40096e5
	mvn      r7, #0                   ; 020A17FC 0070e0e3
	cmp      r0, r7                   ; 020A1800 070050e1
	beq      .loc_020A1810            ; 020A1804 0100000a
	bl       ObjDestroy               ; 020A1808 658dffeb
	str      r7, [r6, #0xa4]          ; 020A180C a47086e5
.loc_020A1810:
	ldrh     r1, [r6, #0x18]          ; 020A1810 b811d6e1
	; func pointer
	ldr      r0, [pc, #0x64]          ; 020A1814 64009fe5
	add      r1, r1, #1               ; 020A1818 011081e2
	lsl      r1, r1, #0x10            ; 020A181C 0118a0e1
	lsr      r1, r1, #0x10            ; 020A1820 2118a0e1
	bl       TaskCreate               ; 020A1824 005effeb
	; func pointer
	ldr      ip, [pc, #0x54]          ; 020A1828 54c09fe5
	mov      r3, #0                   ; 020A182C 0030a0e3
	add      r1, r6, #0x78            ; 020A1830 781086e2
	ldr      r2, [pc, #0x4c]          ; 020A1834 4c209fe5
	str      ip, [r0, #0x10]          ; 020A1838 10c080e5
	str      r2, [r0, #0x1c]          ; 020A183C 1c2080e5
	str      r3, [r0, #0x20]          ; 020A1840 203080e5
	sub      r2, r3, #1               ; 020A1844 012043e2
	str      r2, [r0, #0x24]          ; 020A1848 242080e5
	str      r2, [r0, #0x2c]          ; 020A184C 2c2080e5
	add      r1, r1, r4, lsl #2       ; 020A1850 041181e0
	str      r1, [r0, #0x30]          ; 020A1854 301080e5
	str      r5, [r0, #0x34]          ; 020A1858 345080e5
	str      r3, [r0, #0x28]          ; 020A185C 283080e5
	ldr      r3, [r0, #0x14]          ; 020A1860 143090e5
	ldr      r2, [pc, #0x20]          ; 020A1864 20209fe5
	; ptr 0x020A1AF4
	ldr      r0, [pc, #0x20]          ; 020A1868 20009fe5
	mov      r1, #1                   ; 020A186C 0110a0e3
	str      r3, [r2, #0x18]          ; 020A1870 183082e5
	bl       Sub_0209CB28             ; 020A1874 abecffeb
	bl       ScriptClearRunFlag       ; 020A1878 a4ecffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020A187C f880bde8
	; func pointer -> Sub_020A1894
	.word    0x020A1894          ; 020A1880
	; func pointer -> Sub_020A1AB0
	.word    0x020A1AB0          ; 020A1884
	.word    0x57524C44          ; 020A1888
	.word    0x022328F0          ; 020A188C
	.word    0x020A1AF4          ; 020A1890


Sub_020A1894::
; General logic (not yet identified)
; arm at 0x020A1894, 0x21C bytes
; calls: TaskGetCurrent, Sub_02079118
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A1894 70402de9
	sub      sp, sp, #0x20            ; 020A1898 20d04de2
	mov      r5, #0                   ; 020A189C 0050a0e3
	bl       TaskGetCurrent           ; 020A18A0 265effeb
	mov      r4, r0                   ; 020A18A4 0040a0e1
	ldr      r1, [r4, #0x24]          ; 020A18A8 241094e5
	mvn      r0, #0                   ; 020A18AC 0000e0e3
	cmp      r1, r0                   ; 020A18B0 000051e1
	strne    r1, [r4, #0x20]          ; 020A18B4 20108415
	strne    r0, [r4, #0x24]          ; 020A18B8 24008415
	ldr      r1, [r4, #0x20]          ; 020A18BC 201094e5
	cmp      r1, #0xcc                ; 020A18C0 cc0051e3
	bgt      .loc_020A18FC            ; 020A18C4 0c0000ca
	subs     r0, r1, #0xc8            ; 020A18C8 c80051e2
	addpl    pc, pc, r0, lsl #2       ; 020A18CC 00f18f50
	b        .loc_020A18E8            ; 020A18D0 040000ea
	.word    0xEA00000D          ; 020A18D4
	.word    0xEA00006F          ; 020A18D8
	.word    0xEA00001B          ; 020A18DC
	.word    0xEA000031          ; 020A18E0
	.word    0xEA000051          ; 020A18E4
.loc_020A18E8:
	cmp      r1, #0                   ; 020A18E8 000051e3
	moveq    r0, #0xc8                ; 020A18EC c800a003
	add      sp, sp, #0x20            ; 020A18F0 20d08de2
	streq    r0, [r4, #0x24]          ; 020A18F4 24008405
	pop      {r4, r5, r6, pc}         ; 020A18F8 7080bde8
.loc_020A18FC:
	ldr      r0, [pc, #0x1a0]         ; 020A18FC a0019fe5
	cmp      r1, r0                   ; 020A1900 000051e1
	beq      .loc_020A1A94            ; 020A1904 6200000a
	add      sp, sp, #0x20            ; 020A1908 20d08de2
	pop      {r4, r5, r6, pc}         ; 020A190C 7080bde8
	.word    0xE59F0190          ; 020A1910
	.word    0xE59F1190          ; 020A1914
	.word    0xE5900000          ; 020A1918
	.word    0xE3A02004          ; 020A191C
	.word    0xEBFE1B69          ; 020A1920
	.word    0xE1B05000          ; 020A1924
	.word    0x0A000000          ; 020A1928
	.word    0xEBFF61F9          ; 020A192C
	.word    0xE1A01005          ; 020A1930
	.word    0xE3A00000          ; 020A1934
	.word    0xE5845028          ; 020A1938
	.word    0xEB002550          ; 020A193C
	.word    0xE3A000CA          ; 020A1940
	.word    0xE28DD020          ; 020A1944
	.word    0xE5840024          ; 020A1948
	.word    0xE8BD8070          ; 020A194C
	.word    0xE1A00005          ; 020A1950
	.word    0xEB0025CB          ; 020A1954
	.word    0xE1A00005          ; 020A1958
	.word    0xEB00015F          ; 020A195C
	.word    0xE3A06008          ; 020A1960
	.word    0xE1A00005          ; 020A1964
	.word    0xE1A01006          ; 020A1968
	.word    0xEB002673          ; 020A196C
	.word    0xE3500000          ; 020A1970
	.word    0x0A000002          ; 020A1974
	.word    0xE1A00005          ; 020A1978
	.word    0xE1A01006          ; 020A197C
	.word    0xEB00264E          ; 020A1980
	.word    0xE2866001          ; 020A1984
	.word    0xE356001B          ; 020A1988
	.word    0xDAFFFFF4          ; 020A198C
	.word    0xE3A00000          ; 020A1990
	.word    0xEB0024F8          ; 020A1994
	.word    0xE5940020          ; 020A1998
	.word    0xE28DD020          ; 020A199C
	.word    0xE2800001          ; 020A19A0
	.word    0xE5840024          ; 020A19A4
	.word    0xE8BD8070          ; 020A19A8
	.word    0xE3A00000          ; 020A19AC
	.word    0xEB00252C          ; 020A19B0
	.word    0xE3500000          ; 020A19B4
	.word    0x028DD020          ; 020A19B8
	.word    0x08BD8070          ; 020A19BC
	.word    0xEBFF8863          ; 020A19C0
	.word    0xE5940034          ; 020A19C4
	.word    0xE58D0008          ; 020A19C8
	.word    0xEB003047          ; 020A19CC
	.word    0xE58D000C          ; 020A19D0
	.word    0xEB00305D          ; 020A19D4
	.word    0xE284102C          ; 020A19D8
	.word    0xE58D1014          ; 020A19DC
	.word    0xE58D0010          ; 020A19E0
	.word    0xEB00306B          ; 020A19E4
	.word    0xE58D0018          ; 020A19E8
	.word    0xEB003082          ; 020A19EC
	.word    0xE24D5010          ; 020A19F0
	.word    0xE28DE008          ; 020A19F4
	.word    0xE58D001C          ; 020A19F8
	.word    0xE1A0C005          ; 020A19FC
	.word    0xE8BE000F          ; 020A1A00
	.word    0xE8AC000F          ; 020A1A04
	.word    0xE89E0003          ; 020A1A08
	.word    0xE88C0003          ; 020A1A0C
	.word    0xE895000F          ; 020A1A10
	.word    0xEB005D75          ; 020A1A14
	.word    0xEB005D65          ; 020A1A18
	.word    0xE5940020          ; 020A1A1C
	.word    0xE28DD020          ; 020A1A20
	.word    0xE2800001          ; 020A1A24
	.word    0xE5840024          ; 020A1A28
	.word    0xE8BD8070          ; 020A1A2C
	.word    0xEB005D7F          ; 020A1A30
	.word    0xE3500000          ; 020A1A34
	.word    0x028DD020          ; 020A1A38
	.word    0x08BD8070          ; 020A1A3C
	.word    0xE3A00002          ; 020A1A40
	.word    0xEBFF8830          ; 020A1A44
	.word    0xE5941028          ; 020A1A48
	.word    0xE1A00005          ; 020A1A4C
	.word    0xEB00252E          ; 020A1A50
	.word    0xE594002C          ; 020A1A54
	.word    0xE2451001          ; 020A1A58
	.word    0xE1500001          ; 020A1A5C
	.word    0x0A000004          ; 020A1A60
	.word    0xEB00307A          ; 020A1A64
	.word    0xE5940034          ; 020A1A68
	.word    0xEB0030BB          ; 020A1A6C
	.word    0xE594002C          ; 020A1A70
	.word    0xEB0030C5          ; 020A1A74
	.word    0xE594202C          ; 020A1A78
	.word    0xE5941030          ; 020A1A7C
	.word    0xE59F001C          ; 020A1A80
	.word    0xE5812000          ; 020A1A84
	.word    0xE28DD020          ; 020A1A88
	.word    0xE5840024          ; 020A1A8C
	.word    0xE8BD8070          ; 020A1A90
.loc_020A1A94:
	mov      r0, r4                   ; 020A1A94 0400a0e1
	bl       Sub_02079118             ; 020A1A98 9e5dffeb
	add      sp, sp, #0x20            ; 020A1A9C 20d08de2
	pop      {r4, r5, r6, pc}         ; 020A1AA0 7080bde8
	.word    0x00002710          ; 020A1AA4
	.word    0x02173614          ; 020A1AA8
	.word    0x00001164          ; 020A1AAC


Sub_020A1AB0::
; General logic (not yet identified)
; arm at 0x020A1AB0, 0x60 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A1AB0 10402de9
	bl       TaskGetCurrent           ; 020A1AB4 a15dffeb
	ldr      r4, [r0, #0x28]          ; 020A1AB8 284090e5
	cmp      r4, #0                   ; 020A1ABC 000054e3
	beq      .loc_020A1ADC            ; 020A1AC0 0500000a
	beq      .loc_020A1ACC            ; 020A1AC4 0000000a
	bl       AllocCountDec            ; 020A1AC8 9861ffeb
.loc_020A1ACC:
	ldr      r0, [pc, #0x18]          ; 020A1ACC 18009fe5
	mov      r1, r4                   ; 020A1AD0 0410a0e1
	ldr      r0, [r0]                 ; 020A1AD4 000090e5
	bl       HeapFree                 ; 020A1AD8 071bfeeb
.loc_020A1ADC:
	ldr      r0, [pc, #0xc]           ; 020A1ADC 0c009fe5
	mov      r1, #0                   ; 020A1AE0 0010a0e3
	str      r1, [r0, #0x18]          ; 020A1AE4 181080e5
	pop      {r4, pc}                 ; 020A1AE8 1080bde8
	.word    0x02173614          ; 020A1AEC
	.word    0x022328F0          ; 020A1AF0
	.word    0xE59F0010          ; 020A1AF4
	.word    0xE5900018          ; 020A1AF8
	.word    0xE3500000          ; 020A1AFC
	.word    0x03A00001          ; 020A1B00
	.word    0x13A00000          ; 020A1B04
	.word    0xE12FFF1E          ; 020A1B08
	.word    0x022328F0          ; 020A1B0C


Sub_020A1B10::
; General logic (not yet identified)
; arm at 0x020A1B10, 0x10 bytes
; calls: ScriptReadArg, Sub_020ADC8C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A1B10 08402de9
	bl       ScriptReadArg            ; 020A1B14 eaebffeb
	bl       Sub_020ADC8C             ; 020A1B18 5b3000eb
	pop      {r3, pc}                 ; 020A1B1C 0880bde8


ScriptOp117::
; General logic (not yet identified)
; arm at 0x020A1B20, 0x10 bytes
; calls: ScriptReadArg, Sub_020ADCD0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A1B20 08402de9
	bl       ScriptReadArg            ; 020A1B24 e6ebffeb
	bl       Sub_020ADCD0             ; 020A1B28 683000eb
	pop      {r3, pc}                 ; 020A1B2C 0880bde8


ScriptOp120SpawnTask::
; General logic (not yet identified)
; arm at 0x020A1B30, 0xA0 bytes
; calls: ScriptGetContext, ScriptReadArg, ObjDestroy, TaskCreate, Sub_0209CB28, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A1B30 70402de9
	bl       ScriptGetContext         ; 020A1B34 f1ebffeb
	mov      r6, r0                   ; 020A1B38 0060a0e1
	bl       ScriptReadArg            ; 020A1B3C e0ebffeb
	lsl      r1, r0, #0x10            ; 020A1B40 0018a0e1
	ldr      r0, [r6, #0xa4]          ; 020A1B44 a40096e5
	mvn      r5, #0                   ; 020A1B48 0050e0e3
	cmp      r0, r5                   ; 020A1B4C 050050e1
	asr      r4, r1, #0x10            ; 020A1B50 4148a0e1
	beq      .loc_020A1B60            ; 020A1B54 0100000a
	bl       ObjDestroy               ; 020A1B58 918cffeb
	str      r5, [r6, #0xa4]          ; 020A1B5C a45086e5
.loc_020A1B60:
	ldrh     r1, [r6, #0x18]          ; 020A1B60 b811d6e1
	; func pointer
	ldr      r0, [pc, #0x50]          ; 020A1B64 50009fe5
	add      r1, r1, #1               ; 020A1B68 011081e2
	lsl      r1, r1, #0x10            ; 020A1B6C 0118a0e1
	lsr      r1, r1, #0x10            ; 020A1B70 2118a0e1
	bl       TaskCreate               ; 020A1B74 2c5dffeb
	; func pointer
	ldr      r3, [pc, #0x40]          ; 020A1B78 40309fe5
	mov      r1, #0                   ; 020A1B7C 0010a0e3
	ldr      r2, [pc, #0x3c]          ; 020A1B80 3c209fe5
	str      r3, [r0, #0x10]          ; 020A1B84 103080e5
	str      r2, [r0, #0x1c]          ; 020A1B88 1c2080e5
	str      r1, [r0, #0x20]          ; 020A1B8C 201080e5
	sub      r1, r1, #1               ; 020A1B90 011041e2
	str      r1, [r0, #0x24]          ; 020A1B94 241080e5
	strh     r4, [r0, #0x34]          ; 020A1B98 b443c0e1
	ldr      r3, [r0, #0x14]          ; 020A1B9C 143090e5
	ldr      r2, [pc, #0x20]          ; 020A1BA0 20209fe5
	; ptr 0x020A1DF0
	ldr      r0, [pc, #0x20]          ; 020A1BA4 20009fe5
	mov      r1, #1                   ; 020A1BA8 0110a0e3
	str      r3, [r2, #0x18]          ; 020A1BAC 183082e5
	bl       Sub_0209CB28             ; 020A1BB0 dcebffeb
	bl       ScriptClearRunFlag       ; 020A1BB4 d5ebffeb
	pop      {r4, r5, r6, pc}         ; 020A1BB8 7080bde8
	; func pointer -> Sub_020A1BD0
	.word    0x020A1BD0          ; 020A1BBC
	; func pointer -> Sub_020A1DAC
	.word    0x020A1DAC          ; 020A1BC0
	.word    0x53484F50          ; 020A1BC4
	.word    0x022328F0          ; 020A1BC8
	.word    0x020A1DF0          ; 020A1BCC


Sub_020A1BD0::
; General logic (not yet identified)
; arm at 0x020A1BD0, 0x1DC bytes
; calls: TaskGetCurrent, HeapAlloc, AllocCountInc, Sub_020AAE84, ScreenEffectStart, ScreenEffectIsIdle, Sub_020AB088, Sub_020AAE68 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A1BD0 70402de9
	mov      r5, #0                   ; 020A1BD4 0050a0e3
	bl       TaskGetCurrent           ; 020A1BD8 585dffeb
	mov      r4, r0                   ; 020A1BDC 0040a0e1
	ldr      r1, [r4, #0x24]          ; 020A1BE0 241094e5
	mvn      r0, #0                   ; 020A1BE4 0000e0e3
	cmp      r1, r0                   ; 020A1BE8 000051e1
	strne    r1, [r4, #0x20]          ; 020A1BEC 20108415
	strne    r0, [r4, #0x24]          ; 020A1BF0 24008415
	ldr      r1, [r4, #0x20]          ; 020A1BF4 201094e5
	cmp      r1, #0xc8                ; 020A1BF8 c80051e3
	bgt      .loc_020A1C2C            ; 020A1BFC 0a0000ca
	bge      .loc_020A1D38            ; 020A1C00 4c0000aa
	cmp      r1, #2                   ; 020A1C04 020051e3
	popgt    {r4, r5, r6, pc}         ; 020A1C08 7080bdc8
	cmp      r1, #0                   ; 020A1C0C 000051e3
	poplt    {r4, r5, r6, pc}         ; 020A1C10 7080bdb8
	beq      .loc_020A1C4C            ; 020A1C14 0c00000a
	cmp      r1, #1                   ; 020A1C18 010051e3
	beq      .loc_020A1CA0            ; 020A1C1C 1f00000a
	cmp      r1, #2                   ; 020A1C20 020051e3
	beq      .loc_020A1D08            ; 020A1C24 3700000a
	pop      {r4, r5, r6, pc}         ; 020A1C28 7080bde8
.loc_020A1C2C:
	cmp      r1, #0xc9                ; 020A1C2C c90051e3
	bgt      .loc_020A1C3C            ; 020A1C30 010000ca
	beq      .loc_020A1D7C            ; 020A1C34 5000000a
	pop      {r4, r5, r6, pc}         ; 020A1C38 7080bde8
.loc_020A1C3C:
	ldr      r0, [pc, #0x15c]         ; 020A1C3C 5c019fe5
	cmp      r1, r0                   ; 020A1C40 000051e1
	beq      .loc_020A1D94            ; 020A1C44 5200000a
	pop      {r4, r5, r6, pc}         ; 020A1C48 7080bde8
.loc_020A1C4C:
	ldr      r0, [pc, #0x150]         ; 020A1C4C 50019fe5
	ldr      r1, [pc, #0x150]         ; 020A1C50 50119fe5
	ldr      r0, [r0]                 ; 020A1C54 000090e5
	mov      r2, #4                   ; 020A1C58 0420a0e3
	bl       HeapAlloc                ; 020A1C5C 9a1afeeb
	movs     r6, r0                   ; 020A1C60 0060b0e1
	beq      .loc_020A1C6C            ; 020A1C64 0000000a
	bl       AllocCountInc            ; 020A1C68 2a61ffeb
.loc_020A1C6C:
	mov      r0, r5                   ; 020A1C6C 0500a0e1
	mov      r1, r6                   ; 020A1C70 0610a0e1
	str      r6, [r4, #0x28]          ; 020A1C74 286084e5
	bl       Sub_020AAE84             ; 020A1C78 812400eb
	mov      r0, r5                   ; 020A1C7C 0500a0e1
	mov      r2, r5                   ; 020A1C80 0520a0e1
	mov      r1, #1                   ; 020A1C84 0110a0e3
	mov      r3, #0x3c                ; 020A1C88 3c30a0e3
	bl       ScreenEffectStart        ; 020A1C8C d65effeb
	ldr      r0, [r4, #0x20]          ; 020A1C90 200094e5
	add      r0, r0, #1               ; 020A1C94 010080e2
	str      r0, [r4, #0x24]          ; 020A1C98 240084e5
	pop      {r4, r5, r6, pc}         ; 020A1C9C 7080bde8
.loc_020A1CA0:
	mov      r0, r5                   ; 020A1CA0 0500a0e1
	bl       ScreenEffectIsIdle       ; 020A1CA4 1d5fffeb
	cmp      r0, #0                   ; 020A1CA8 000050e3
	popeq    {r4, r5, r6, pc}         ; 020A1CAC 7080bd08
	mov      r0, r5                   ; 020A1CB0 0500a0e1
	bl       Sub_020AB088             ; 020A1CB4 f32400eb
	.thumb
.loc_020A1CB8:
	movs     r5, r0                   ; 020A1CB8 0500
	b        .loc_020A1FFE            ; 020A1CBA a0e1
	.word    0xEB000087          ; 020A1CBC
	.word    0xE3A06008          ; 020A1CC0
	.word    0xE1A00005          ; 020A1CC4
	.word    0xE1A01006          ; 020A1CC8
	.word    0xEB00259B          ; 020A1CCC
	.word    0xE3500000          ; 020A1CD0
	.word    0x0A000002          ; 020A1CD4
	.word    0xE1A00005          ; 020A1CD8
	.word    0xE1A01006          ; 020A1CDC
	.word    0xEB002576          ; 020A1CE0
	.word    0xE2866001          ; 020A1CE4
	.word    0xE356001B          ; 020A1CE8
	.word    0xDAFFFFF4          ; 020A1CEC
	.word    0xE3A00000          ; 020A1CF0
	.word    0xEB002420          ; 020A1CF4
	.word    0xE5940020          ; 020A1CF8
	.word    0xE2800001          ; 020A1CFC
	.word    0xE5840024          ; 020A1D00
	.word    0xE8BD8070          ; 020A1D04
	.arm
.loc_020A1D08:
	mov      r0, r5                   ; 020A1D08 0500a0e1
	bl       Sub_020AAE68             ; 020A1D0C 552400eb
	cmp      r0, #0                   ; 020A1D10 000050e3
	popeq    {r4, r5, r6, pc}         ; 020A1D14 7080bd08
	bl       Display_02083B54         ; 020A1D18 8d87ffeb
	mov      r0, r5                   ; 020A1D1C 0500a0e1
	bl       Sub_0208AA18             ; 020A1D20 3ca3ffeb
	ldrsh    r0, [r4, #0x34]          ; 020A1D24 f403d4e1
	bl       #0x224eb78               ; 020A1D28 92b306eb
	mov      r0, #0xc8                ; 020A1D2C c800a0e3
	str      r0, [r4, #0x24]          ; 020A1D30 240084e5
	pop      {r4, r5, r6, pc}         ; 020A1D34 7080bde8
.loc_020A1D38:
	bl       #0x224ebcc               ; 020A1D38 a3b306eb
	cmp      r0, #0                   ; 020A1D3C 000050e3
	popne    {r4, r5, r6, pc}         ; 020A1D40 7080bd18
	mov      r0, #2                   ; 020A1D44 0200a0e3
	bl       ModeChange               ; 020A1D48 6f87ffeb
	ldr      r1, [r4, #0x28]          ; 020A1D4C 281094e5
	mov      r0, r5                   ; 020A1D50 0500a0e1
	bl       CacheMpu_020AAF10        ; 020A1D54 6d2400eb
	mov      r0, r5                   ; 020A1D58 0500a0e1
	mov      r1, r5                   ; 020A1D5C 0510a0e1
	mov      r2, r5                   ; 020A1D60 0520a0e1
	mov      r3, #0x3c                ; 020A1D64 3c30a0e3
	bl       ScreenEffectStart        ; 020A1D68 9f5effeb
	ldr      r0, [r4, #0x20]          ; 020A1D6C 200094e5
	add      r0, r0, #1               ; 020A1D70 010080e2
	str      r0, [r4, #0x24]          ; 020A1D74 240084e5
	pop      {r4, r5, r6, pc}         ; 020A1D78 7080bde8
.loc_020A1D7C:
	mov      r0, #0                   ; 020A1D7C 0000a0e3
	bl       ScreenEffectIsIdle       ; 020A1D80 e65effeb
	cmp      r0, #0                   ; 020A1D84 000050e3
	ldrne    r0, [pc, #0x10]          ; 020A1D88 10009f15
	strne    r0, [r4, #0x24]          ; 020A1D8C 24008415
	pop      {r4, r5, r6, pc}         ; 020A1D90 7080bde8
.loc_020A1D94:
	mov      r0, r4                   ; 020A1D94 0400a0e1
	bl       Sub_02079118             ; 020A1D98 de5cffeb
	pop      {r4, r5, r6, pc}         ; 020A1D9C 7080bde8
	.word    0x00002710          ; 020A1DA0
	.word    0x02173614          ; 020A1DA4
	.word    0x00001164          ; 020A1DA8


Sub_020A1DAC::
; General logic (not yet identified)
; arm at 0x020A1DAC, 0x60 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A1DAC 10402de9
	bl       TaskGetCurrent           ; 020A1DB0 e25cffeb
	ldr      r4, [r0, #0x28]          ; 020A1DB4 284090e5
	cmp      r4, #0                   ; 020A1DB8 000054e3
	beq      .loc_020A1DD8            ; 020A1DBC 0500000a
	beq      .loc_020A1DC8            ; 020A1DC0 0000000a
	bl       AllocCountDec            ; 020A1DC4 d960ffeb
.loc_020A1DC8:
	ldr      r0, [pc, #0x18]          ; 020A1DC8 18009fe5
	mov      r1, r4                   ; 020A1DCC 0410a0e1
	ldr      r0, [r0]                 ; 020A1DD0 000090e5
	bl       HeapFree                 ; 020A1DD4 481afeeb
.loc_020A1DD8:
	ldr      r0, [pc, #0xc]           ; 020A1DD8 0c009fe5
	mov      r1, #0                   ; 020A1DDC 0010a0e3
	str      r1, [r0, #0x18]          ; 020A1DE0 181080e5
	pop      {r4, pc}                 ; 020A1DE4 1080bde8
	.word    0x02173614          ; 020A1DE8
	.word    0x022328F0          ; 020A1DEC
	.word    0xE59F0010          ; 020A1DF0
	.word    0xE5900018          ; 020A1DF4
	.word    0xE3500000          ; 020A1DF8
	.word    0x03A00001          ; 020A1DFC
	.word    0x13A00000          ; 020A1E00
	.word    0xE12FFF1E          ; 020A1E04
	.word    0x022328F0          ; 020A1E08


ScriptOp121GiveItem::
; General logic (not yet identified)
; arm at 0x020A1E0C, 0x48 bytes
; calls: ScriptReadArg, Sub_020AD3AC, Sub_020AD52C, InventoryAddItem, ScriptSub_020A5444
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A1E0C 38402de9
	bl       ScriptReadArg            ; 020A1E10 2bebffeb
	mov      r4, r0                   ; 020A1E14 0040a0e1
	bl       ScriptReadArg            ; 020A1E18 29ebffeb
	mov      r5, r0                   ; 020A1E1C 0050a0e1
	mov      r0, r4                   ; 020A1E20 0400a0e1
	bl       Sub_020AD3AC             ; 020A1E24 602d00eb
	cmp      r0, #4                   ; 020A1E28 040050e3
	mov      r0, r4                   ; 020A1E2C 0400a0e1
	mov      r1, r5                   ; 020A1E30 0510a0e1
	bne      .loc_020A1E40            ; 020A1E34 0100001a
	bl       Sub_020AD52C             ; 020A1E38 bb2d00eb
	b        .loc_020A1E44            ; 020A1E3C 000000ea
.loc_020A1E40:
	bl       InventoryAddItem         ; 020A1E40 782d00eb
.loc_020A1E44:
	mov      r0, r4                   ; 020A1E44 0400a0e1
	mov      r1, r5                   ; 020A1E48 0510a0e1
	bl       ScriptSub_020A5444       ; 020A1E4C 7c0d00eb
	pop      {r3, r4, r5, pc}         ; 020A1E50 3880bde8


ScriptOp122::
; General logic (not yet identified)
; arm at 0x020A1E54, 0x20 bytes
; calls: ScriptReadArg, BitsAdd, ScriptSub_020A5424
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A1E54 10402de9
	bl       ScriptReadArg            ; 020A1E58 19ebffeb
	mov      r4, r0                   ; 020A1E5C 0040a0e1
	bl       BitsAdd                  ; 020A1E60 752e00eb
	mov      r0, r4                   ; 020A1E64 0400a0e1
	asr      r1, r4, #0x1f            ; 020A1E68 c41fa0e1
	bl       ScriptSub_020A5424       ; 020A1E6C 6c0d00eb
	pop      {r4, pc}                 ; 020A1E70 1080bde8


ScriptOp123::
; General logic (not yet identified)
; thumb at 0x020A1E74, 0x20 bytes
; called from 0 known site(s)
	.thumb
	ands     r0, r2                   ; 020A1E74 1040
	.hword   0xE92D              ; 020A1E76
	.word    0xEBFFEB11          ; 020A1E78
	.word    0xE1A04000          ; 020A1E7C
	.word    0xE1A01FC4          ; 020A1E80
	.word    0xEB000D66          ; 020A1E84
	.word    0xE1A00004          ; 020A1E88
	.word    0xEB002E95          ; 020A1E8C
	.word    0xE8BD8010          ; 020A1E90


ScriptOp124::
; General logic (not yet identified)
; arm at 0x020A1E94, 0x4C bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A1E94 38402de9
	bl       ScriptGetContext         ; 020A1E98 18ebffeb
	mov      r4, r0                   ; 020A1E9C 0040a0e1
	bl       ScriptReadArg            ; 020A1EA0 07ebffeb
	mov      r5, r0                   ; 020A1EA4 0050a0e1
	bl       ScriptReadArg            ; 020A1EA8 05ebffeb
	cmp      r5, #0x40                ; 020A1EAC 400055e3
	movgt    r5, #0x40                ; 020A1EB0 4050a0c3
	bgt      .loc_020A1EC0            ; 020A1EB4 010000ca
	cmp      r5, #1                   ; 020A1EB8 010055e3
	movlt    r5, #1                   ; 020A1EBC 0150a0b3
.loc_020A1EC0:
	ldr      r1, [r4, #0xb8]          ; 020A1EC0 b81094e5
	and      r0, r0, #0x60000000      ; 020A1EC4 060200e2
	strh     r5, [r1, #0x3c]          ; 020A1EC8 bc53c1e1
	ldr      r2, [r4, #0xb8]          ; 020A1ECC b82094e5
	ldr      r1, [r2]                 ; 020A1ED0 001092e5
	orr      r0, r1, r0               ; 020A1ED4 000081e1
	str      r0, [r2]                 ; 020A1ED8 000082e5
	pop      {r3, r4, r5, pc}         ; 020A1EDC 3880bde8


Sub_020A1EE0::
; General logic (not yet identified)
; arm at 0x020A1EE0, 0x2C bytes
; calls: Sub_020AB1F8
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 020A1EE0 10402de9
	mov      r4, r0                   ; 020A1EE4 0040a0e1
	mov      r1, #0                   ; 020A1EE8 0010a0e3
	bl       Sub_020AB1F8             ; 020A1EEC c12400eb
	mov      r0, r4                   ; 020A1EF0 0400a0e1
	mov      r1, #1                   ; 020A1EF4 0110a0e3
	bl       Sub_020AB1F8             ; 020A1EF8 be2400eb
	mov      r0, r4                   ; 020A1EFC 0400a0e1
	mov      r1, #2                   ; 020A1F00 0210a0e3
	bl       Sub_020AB1F8             ; 020A1F04 bb2400eb
	pop      {r4, pc}                 ; 020A1F08 1080bde8


Sub_020A1F0C::
; Leaf function (calls nothing)
; arm at 0x020A1F0C, 0x20 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020A1F0C f8432de9
	sub      sp, sp, #8               ; 020A1F10 08d04de2
	mov      r6, #0                   ; 020A1F14 0060a0e3
	mov      sb, r0                   ; 020A1F18 0090a0e1
	mov      r8, r1                   ; 020A1F1C 0180a0e1
	mov      r7, r2                   ; 020A1F20 0270a0e1
	mov      r5, r6                   ; 020A1F24 0650a0e1
	mov      r4, #3                   ; 020A1F28 0340a0e3


Sub_020A1F2C::
; General logic (not yet identified)
; arm at 0x020A1F2C, 0x5C bytes
; calls: Sub_020AE36C, DigimonFindByUid, Sub_020AB118, Sub_020A1F2C
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 020A1F2C 0500a0e1
	bl       Sub_020AE36C             ; 020A1F30 0d3100eb
	cmp      r1, #0                   ; 020A1F34 000051e3
	cmpeq    r0, #0                   ; 020A1F38 00005003
	beq      .loc_020A1F64            ; 020A1F3C 0800000a
	bl       DigimonFindByUid         ; 020A1F40 d92f00eb
	str      r7, [sp]                 ; 020A1F44 00708de5
	str      r4, [sp, #4]             ; 020A1F48 04408de5
	ldrsh    r2, [r0, #0xc]           ; 020A1F4C fc20d0e1
	mov      r0, sb                   ; 020A1F50 0900a0e1
	mov      r1, r6                   ; 020A1F54 0610a0e1
	mov      r3, r8                   ; 020A1F58 0830a0e1
	bl       Sub_020AB118             ; 020A1F5C 6d2400eb
	add      r6, r6, #1               ; 020A1F60 016086e2
.loc_020A1F64:
	add      r5, r5, #1               ; 020A1F64 015085e2
	cmp      r5, #5                   ; 020A1F68 050055e3
	blt      Sub_020A1F2C             ; 020A1F6C eeffffba
	add      sp, sp, #8               ; 020A1F70 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A1F74 f883bde8
	.word    0xE59FC004          ; 020A1F78
	.word    0xE3A00000          ; 020A1F7C
	.word    0xE12FFF1C          ; 020A1F80
	; func pointer -> Sub_020A1EE0
	.word    0x020A1EE0          ; 020A1F84


ScriptOp125PartyActorsPlace::
; General logic (not yet identified)
; arm at 0x020A1F88, 0x5C bytes
; calls: ActorGetPos, Sub_020AB0CC, Sub_020A1F0C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A1F88 10402de9
	sub      sp, sp, #8               ; 020A1F8C 08d04de2
	mov      r4, #0                   ; 020A1F90 0040a0e3
	add      r2, sp, #4               ; 020A1F94 04208de2
	add      r3, sp, #0               ; 020A1F98 00308de2
	mov      r0, r4                   ; 020A1F9C 0400a0e1
	mov      r1, r4                   ; 020A1FA0 0410a0e1
	bl       ActorGetPos              ; 020A1FA4 b92500eb
	cmp      r0, #0                   ; 020A1FA8 000050e3
	addeq    sp, sp, #8               ; 020A1FAC 08d08d02
	popeq    {r4, pc}                 ; 020A1FB0 1080bd08
	mov      r0, r4                   ; 020A1FB4 0400a0e1
	bl       Sub_020AB0CC             ; 020A1FB8 432400eb
	ldr      r1, [sp, #4]             ; 020A1FBC 04109de5
	ldr      r2, [sp]                 ; 020A1FC0 00209de5
	mov      r0, r4                   ; 020A1FC4 0400a0e1
	bl       Sub_020A1F0C             ; 020A1FC8 cfffffeb
	add      sp, sp, #8               ; 020A1FCC 08d08de2
	pop      {r4, pc}                 ; 020A1FD0 1080bde8
	.word    0xE59FC004          ; 020A1FD4
	.word    0xE3A00000          ; 020A1FD8
	.word    0xE12FFF1C          ; 020A1FDC
	; func pointer -> Sub_020AB0CC
	.word    0x020AB0CC          ; 020A1FE0


ScriptOp151::
; General logic (not yet identified)
; arm at 0x020A1FE4, 0x58 bytes
; calls: ScriptReadArg, ScriptSub_020AF198, ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020A1FE4 00402de9
	sub      sp, sp, #0xc             ; 020A1FE8 0cd04de2
	bl       ScriptReadArg            ; 020A1FEC b4eaffeb
	bl       ScriptSub_020AF198       ; 020A1FF0 683400eb
	bl       ScriptGetContext         ; 020A1FF4 c1eaffeb
	; func pointer
	ldr      r2, [pc, #0x30]          ; 020A1FF8 30209fe5
	mov      r1, r0                   ; 020A1FFC 0010a0e1
	str      r2, [sp]                 ; 020A2000 00208de5
	; ptr 0x020A2050
	ldr      r2, [pc, #0x28]          ; 020A2004 28209fe5
	mov      r0, #1                   ; 020A2008 0100a0e3
	str      r2, [sp, #4]             ; 020A200C 04208de5
	str      r0, [sp, #8]             ; 020A2010 08008de5
	ldr      r2, [pc, #0x1c]          ; 020A2014 1c209fe5
	mov      r0, #0                   ; 020A2018 0000a0e3
	mov      r3, #6                   ; 020A201C 0630a0e3
	bl       ScriptSub_020A3658       ; 020A2020 8c0500eb
	bl       ScriptClearRunFlag       ; 020A2024 b9eaffeb
	add      sp, sp, #0xc             ; 020A2028 0cd08de2
	ldm      sp!, {pc}                ; 020A202C 0080bde8
	; func pointer -> Sub_020A203C
	.word    0x020A203C          ; 020A2030
	.word    0x020A2050          ; 020A2034
	.word    0x4C41424F          ; 020A2038


Sub_020A203C::
; General logic (not yet identified)
; arm at 0x020A203C, 0x20 bytes
; calls: Sub_0208AA18, Sub_020EC700
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A203C 08402de9
	mov      r0, #0                   ; 020A2040 0000a0e3
	bl       Sub_0208AA18             ; 020A2044 73a2ffeb
	bl       Sub_020EC700             ; 020A2048 ac2901eb
	pop      {r3, pc}                 ; 020A204C 0880bde8
	.word    0xE59FC000          ; 020A2050
	.word    0xE12FFF1C          ; 020A2054
	.word    0x020EC744          ; 020A2058


ScriptOp152::
; General logic (not yet identified)
; arm at 0x020A205C, 0x60 bytes
; calls: ScriptReadArg, ScriptSub_02112598, ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020A205C 18402de9
	sub      sp, sp, #0xc             ; 020A2060 0cd04de2
	bl       ScriptReadArg            ; 020A2064 96eaffeb
	mov      r4, r0                   ; 020A2068 0040a0e1
	bl       ScriptSub_02112598       ; 020A206C 49c101eb
	bl       ScriptGetContext         ; 020A2070 a2eaffeb
	; func pointer
	ldr      r2, [pc, #0x34]          ; 020A2074 34209fe5
	mov      r1, r0                   ; 020A2078 0010a0e1
	str      r2, [sp]                 ; 020A207C 00208de5
	; ptr 0x020A20D8
	ldr      r2, [pc, #0x2c]          ; 020A2080 2c209fe5
	mov      r0, #1                   ; 020A2084 0100a0e3
	str      r2, [sp, #4]             ; 020A2088 04208de5
	str      r0, [sp, #8]             ; 020A208C 08008de5
	mov      r0, #0                   ; 020A2090 0000a0e3
	ldr      r2, [pc, #0x1c]          ; 020A2094 1c209fe5
	mov      r3, #0xe                 ; 020A2098 0e30a0e3
	bl       ScriptSub_020A3658       ; 020A209C 6d0500eb
	str      r4, [r0, #0x50]          ; 020A20A0 504080e5
	bl       ScriptClearRunFlag       ; 020A20A4 99eaffeb
	add      sp, sp, #0xc             ; 020A20A8 0cd08de2
	pop      {r3, r4, pc}             ; 020A20AC 1880bde8
	; func pointer -> Sub_020A20BC
	.word    0x020A20BC          ; 020A20B0
	.word    0x020A20D8          ; 020A20B4
	.word    0x4641524D          ; 020A20B8


Sub_020A20BC::
; General logic (not yet identified)
; arm at 0x020A20BC, 0x28 bytes
; calls: Sub_0208AA18
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A20BC 10402de9
	mov      r4, #0                   ; 020A20C0 0040a0e3
	mov      r0, r4                   ; 020A20C4 0400a0e1
	bl       Sub_0208AA18             ; 020A20C8 52a2ffeb
	mov      r0, r4                   ; 020A20CC 0400a0e1
	bl       #0x223e0dc               ; 020A20D0 017006eb
	pop      {r4, pc}                 ; 020A20D4 1080bde8
	.word    0xE59FC000          ; 020A20D8
	.word    0xE12FFF1C          ; 020A20DC
	.word    0x0223ECCC          ; 020A20E0


ScriptOp185::
; General logic (not yet identified)
; arm at 0x020A20E4, 0x54 bytes
; calls: ScriptSub_02112598, ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020A20E4 00402de9
	sub      sp, sp, #0xc             ; 020A20E8 0cd04de2
	bl       ScriptSub_02112598       ; 020A20EC 29c101eb
	bl       ScriptGetContext         ; 020A20F0 82eaffeb
	; func pointer
	ldr      r2, [pc, #0x30]          ; 020A20F4 30209fe5
	mov      r1, r0                   ; 020A20F8 0010a0e1
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 020A20FC 2c009fe5
	str      r2, [sp]                 ; 020A2100 00208de5
	ldr      r2, [pc, #0x28]          ; 020A2104 28209fe5
	str      r0, [sp, #4]             ; 020A2108 04008de5
	mov      ip, #1                   ; 020A210C 01c0a0e3
	mov      r0, #0                   ; 020A2110 0000a0e3
	mov      r3, #0xc                 ; 020A2114 0c30a0e3
	str      ip, [sp, #8]             ; 020A2118 08c08de5
	bl       ScriptSub_020A3658       ; 020A211C 4d0500eb
	bl       ScriptClearRunFlag       ; 020A2120 7aeaffeb
	add      sp, sp, #0xc             ; 020A2124 0cd08de2
	ldm      sp!, {pc}                ; 020A2128 0080bde8
	; func pointer -> Sub_020A2138
	.word    0x020A2138          ; 020A212C
	; func pointer -> Sub_020A2150
	.word    0x020A2150          ; 020A2130
	.word    0x41434345          ; 020A2134


Sub_020A2138::
; General logic (not yet identified)
; arm at 0x020A2138, 0x18 bytes
; calls: Sub_0208AA18
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2138 08402de9
	mov      r0, #3                   ; 020A213C 0300a0e3
	bl       Sub_0208AA18             ; 020A2140 34a2ffeb
	mov      r0, #0                   ; 020A2144 0000a0e3
	bl       #0x226a54c               ; 020A2148 ff2007eb
	pop      {r3, pc}                 ; 020A214C 0880bde8


Sub_020A2150::
; General logic (not yet identified)
; arm at 0x020A2150, 0x20 bytes
; calls: Sub_0208AA18
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2150 08402de9
	bl       #0x226a5b0               ; 020A2154 152107eb
	cmp      r0, #0                   ; 020A2158 000050e3
	mov      r0, #0                   ; 020A215C 0000a0e3
	popeq    {r3, pc}                 ; 020A2160 0880bd08
	bl       Sub_0208AA18             ; 020A2164 2ba2ffeb
	mov      r0, #1                   ; 020A2168 0100a0e3
	pop      {r3, pc}                 ; 020A216C 0880bde8


ScriptOp153::
; General logic (not yet identified)
; arm at 0x020A2170, 0x5C bytes
; calls: ScriptReadArg, ScriptSub_020A21CC, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A2170 10402de9
	bl       ScriptReadArg            ; 020A2174 52eaffeb
	mov      r4, r0                   ; 020A2178 0040a0e1
	bl       ScriptReadArg            ; 020A217C 50eaffeb
	mov      r1, r0                   ; 020A2180 0010a0e1
	mov      r0, r4                   ; 020A2184 0400a0e1
	bl       ScriptSub_020A21CC       ; 020A2188 0f0000eb
	cmp      r4, #3                   ; 020A218C 030054e3
	addls    pc, pc, r4, lsl #2       ; 020A2190 04f18f90
	b        .loc_020A21BC            ; 020A2194 080000ea
	.word    0xEA000002          ; 020A2198
	.word    0xEA000001          ; 020A219C
	.word    0xEA000000          ; 020A21A0
	.word    0xEA000001          ; 020A21A4
	.word    0xE59F0014          ; 020A21A8
	.word    0xEA000000          ; 020A21AC
	.word    0xE59F0010          ; 020A21B0
	.word    0xE3A01001          ; 020A21B4
	.word    0xEBFFEA5A          ; 020A21B8
.loc_020A21BC:
	bl       ScriptClearRunFlag       ; 020A21BC 53eaffeb
	pop      {r4, pc}                 ; 020A21C0 1080bde8
	.word    0x020A2214          ; 020A21C4
	.word    0x020A2224          ; 020A21C8


ScriptSub_020A21CC::
; Leaf function (calls nothing)
; arm at 0x020A21CC, 0x68 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020A21CC 08402de9
	cmp      r0, #3                   ; 020A21D0 030050e3
	addls    pc, pc, r0, lsl #2       ; 020A21D4 00f18f90
	pop      {r3, pc}                 ; 020A21D8 0880bde8
	.word    0xEA000002          ; 020A21DC
	.word    0xEA000005          ; 020A21E0
	.word    0xEA000004          ; 020A21E4
	.word    0xEA000006          ; 020A21E8
	.word    0xE3E00000          ; 020A21EC
	.word    0xE3A01000          ; 020A21F0
	.word    0xEB01C26A          ; 020A21F4
	.word    0xE8BD8008          ; 020A21F8
	.word    0xE3A00001          ; 020A21FC
	.word    0xEB01C6E9          ; 020A2200
	.word    0xE8BD8008          ; 020A2204
	.word    0xE1A00001          ; 020A2208
	.word    0xEB01C6E7          ; 020A220C
	.word    0xE8BD8008          ; 020A2210
	.word    0xE59FC004          ; 020A2214
	.word    0xE3A00001          ; 020A2218
	.word    0xE12FFF1C          ; 020A221C
	.word    0x02113DF4          ; 020A2220
	.word    0xE59FC004          ; 020A2224
	.word    0xE3A00001          ; 020A2228
	.word    0xE12FFF1C          ; 020A222C
	.word    0x02113DD8          ; 020A2230


ScriptOp130::
; Uses multiply instructions
; arm at 0x020A2234, 0x90 bytes
; calls: ScriptGetContext, HeapAlloc, AllocCountInc, ScriptReadArg, ScriptSub_020A22C4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A2234 f0412de9
	sub      sp, sp, #8               ; 020A2238 08d04de2
	bl       ScriptGetContext         ; 020A223C 2feaffeb
	mov      r7, r0                   ; 020A2240 0070a0e1
	ldr      r0, [r7, #0xbc]          ; 020A2244 bc0097e5
	cmp      r0, #0                   ; 020A2248 000050e3
	bne      .loc_020A2274            ; 020A224C 0800001a
	ldr      r0, [pc, #0x68]          ; 020A2250 68009fe5
	mov      r1, #0x24                ; 020A2254 2410a0e3
	ldr      r0, [r0]                 ; 020A2258 000090e5
	mov      r2, #4                   ; 020A225C 0420a0e3
	bl       HeapAlloc                ; 020A2260 1919feeb
	movs     r4, r0                   ; 020A2264 0040b0e1
	beq      .loc_020A2270            ; 020A2268 0000000a
	bl       AllocCountInc            ; 020A226C a95fffeb
.loc_020A2270:
	str      r4, [r7, #0xbc]          ; 020A2270 bc4087e5
.loc_020A2274:
	bl       ScriptReadArg            ; 020A2274 12eaffeb
	mov      r6, r0                   ; 020A2278 0060a0e1
	bl       ScriptReadArg            ; 020A227C 10eaffeb
	mov      r5, r0                   ; 020A2280 0050a0e1
	bl       ScriptReadArg            ; 020A2284 0eeaffeb
	mvn      r4, #0                   ; 020A2288 0040e0e3
	mul      r8, r0, r4               ; 020A228C 900408e0
	bl       ScriptReadArg            ; 020A2290 0beaffeb
	mul      r4, r0, r4               ; 020A2294 900404e0
	bl       ScriptReadArg            ; 020A2298 09eaffeb
	str      r4, [sp]                 ; 020A229C 00408de5
	mov      r1, r6                   ; 020A22A0 0610a0e1
	mov      r2, r5                   ; 020A22A4 0520a0e1
	mov      r3, r8                   ; 020A22A8 0830a0e1
	str      r0, [sp, #4]             ; 020A22AC 04008de5
	ldr      r0, [r7, #0xbc]          ; 020A22B0 bc0097e5
	bl       ScriptSub_020A22C4       ; 020A22B4 020000eb
	add      sp, sp, #8               ; 020A22B8 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020A22BC f081bde8
	.word    0x02173614          ; 020A22C0


ScriptSub_020A22C4::
; Uses multiply instructions
; arm at 0x020A22C4, 0x158 bytes
; calls: Sub_0207FB88, Math_0200144C, TaskCreate, Sub_0209CB28, ScriptClearRunFlag
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020A22C4 f8412de9
	sub      sp, sp, #0x14            ; 020A22C8 14d04de2
	mov      r5, r2                   ; 020A22CC 0250a0e1
	mov      r7, r0                   ; 020A22D0 0070a0e1
	mov      r6, r1                   ; 020A22D4 0160a0e1
	mov      r8, #0                   ; 020A22D8 0080a0e3
	mov      r4, r3                   ; 020A22DC 0340a0e1
	add      r2, sp, #0               ; 020A22E0 00208de2
	add      r3, sp, #4               ; 020A22E4 04308de2
	mov      r0, r6                   ; 020A22E8 0600a0e1
	mov      r1, r5                   ; 020A22EC 0510a0e1
	str      r8, [r7]                 ; 020A22F0 008087e5
	str      r6, [r7, #4]             ; 020A22F4 046087e5
	str      r5, [r7, #8]             ; 020A22F8 085087e5
	bl       Sub_0207FB88             ; 020A22FC 2176ffeb
	ldr      r1, [sp]                 ; 020A2300 00109de5
	ldr      r0, [sp, #0x30]          ; 020A2304 30009de5
	lsl      r3, r1, #0xc             ; 020A2308 0136a0e1
	str      r3, [r7, #0xc]           ; 020A230C 0c3087e5
	ldr      r2, [sp, #4]             ; 020A2310 04209de5
	lsl      r1, r4, #0xc             ; 020A2314 0416a0e1
	lsl      r2, r2, #0xc             ; 020A2318 0226a0e1
	lsl      r0, r0, #0xc             ; 020A231C 0006a0e1
	str      r0, [r7, #0x18]          ; 020A2320 180087e5
	str      r2, [r7, #0x10]          ; 020A2324 102087e5
	str      r1, [r7, #0x14]          ; 020A2328 141087e5
	subs     r0, r3, r4, lsl #12      ; 020A232C 040653e0
	str      r0, [sp, #8]             ; 020A2330 08008de5
	rsbmi    r0, r0, #0               ; 020A2334 00006042
	strmi    r0, [sp, #8]             ; 020A2338 08008d45
	ldr      r1, [r7, #0x10]          ; 020A233C 101097e5
	ldr      r0, [r7, #0x18]          ; 020A2340 180097e5
	mov      r8, #0                   ; 020A2344 0080a0e3
	subs     r0, r1, r0               ; 020A2348 000051e0
	str      r0, [sp, #0xc]           ; 020A234C 0c008de5
	rsbmi    r0, r0, #0               ; 020A2350 00006042
	strmi    r0, [sp, #0xc]           ; 020A2354 0c008d45
	add      r0, sp, #8               ; 020A2358 08008de2
	mov      r1, r0                   ; 020A235C 0010a0e1
	str      r8, [sp, #0x10]          ; 020A2360 10808de5
	bl       Math_0200144C            ; 020A2364 387cfdeb
	ldr      r4, [sp, #0x34]          ; 020A2368 34409de5
	ldr      r1, [sp, #8]             ; 020A236C 08109de5
	cmp      r4, #0                   ; 020A2370 000054e3
	movlt    r4, r8                   ; 020A2374 0840a0b1
	smull    r3, r2, r1, r4           ; 020A2378 9134c2e0
	adds     r3, r3, #0x800           ; 020A237C 023b93e2
	adc      r1, r2, #0               ; 020A2380 0010a2e2
	lsr      r2, r3, #0xc             ; 020A2384 2326a0e1
	orr      r2, r2, r1, lsl #20      ; 020A2388 012a82e1
	str      r2, [r7, #0x1c]          ; 020A238C 1c2087e5
	ldr      r2, [sp, #0xc]           ; 020A2390 0c209de5
	; func pointer
	ldr      r0, [pc, #0x6c]          ; 020A2394 6c009fe5
	smull    r4, r3, r2, r4           ; 020A2398 9244c3e0
	adds     r4, r4, #0x800           ; 020A239C 024b94e2
	adc      r2, r3, #0               ; 020A23A0 0020a3e2
	lsr      r3, r4, #0xc             ; 020A23A4 2436a0e1
	orr      r3, r3, r2, lsl #20      ; 020A23A8 023a83e1
	mov      r1, #0x21c               ; 020A23AC 871fa0e3
	str      r3, [r7, #0x20]          ; 020A23B0 203087e5
	bl       TaskCreate               ; 020A23B4 1c5bffeb
	; func pointer
	ldr      r3, [pc, #0x4c]          ; 020A23B8 4c309fe5
	ldr      r2, [pc, #0x4c]          ; 020A23BC 4c209fe5
	str      r3, [r0, #0x10]          ; 020A23C0 103080e5
	str      r2, [r0, #0x1c]          ; 020A23C4 1c2080e5
	mov      r1, #0xc8                ; 020A23C8 c810a0e3
	str      r1, [r0, #0x20]          ; 020A23CC 201080e5
	sub      r1, r1, #0xc9            ; 020A23D0 c91041e2
	str      r1, [r0, #0x24]          ; 020A23D4 241080e5
	str      r6, [r0, #0x50]          ; 020A23D8 506080e5
	str      r5, [r0, #0x54]          ; 020A23DC 545080e5
	str      r7, [r0, #0x58]          ; 020A23E0 587080e5
	ldr      r3, [r0, #0x14]          ; 020A23E4 143090e5
	ldr      r2, [pc, #0x24]          ; 020A23E8 24209fe5
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020A23EC 24009fe5
	mov      r1, #1                   ; 020A23F0 0110a0e3
	str      r3, [r2, #0x18]          ; 020A23F4 183082e5
	bl       Sub_0209CB28             ; 020A23F8 cae9ffeb
	bl       ScriptClearRunFlag       ; 020A23FC c3e9ffeb
	add      sp, sp, #0x14            ; 020A2400 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020A2404 f881bde8
	; func pointer -> Sub_020A241C
	.word    0x020A241C          ; 020A2408
	; func pointer -> Sub_020A24CC
	.word    0x020A24CC          ; 020A240C
	.word    0x4247534D          ; 020A2410
	.word    0x022328F0          ; 020A2414
	; func pointer -> Sub_020A24E8
	.word    0x020A24E8          ; 020A2418


Sub_020A241C::
; General logic (not yet identified)
; arm at 0x020A241C, 0xB0 bytes
; calls: TaskGetCurrent, Sub_02079BE8, Sub_0207FB50, Sub_02079118
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A241C 38402de9
	bl       TaskGetCurrent           ; 020A2420 465bffeb
	mov      r4, r0                   ; 020A2424 0040a0e1
	ldr      r1, [r4, #0x24]          ; 020A2428 241094e5
	mvn      r0, #0                   ; 020A242C 0000e0e3
	cmp      r1, r0                   ; 020A2430 000051e1
	strne    r1, [r4, #0x20]          ; 020A2434 20108415
	strne    r0, [r4, #0x24]          ; 020A2438 24008415
	ldr      r1, [r4, #0x20]          ; 020A243C 201094e5
	cmp      r1, #0xc8                ; 020A2440 c80051e3
	beq      .loc_020A2458            ; 020A2444 0300000a
	ldr      r0, [pc, #0x78]          ; 020A2448 78009fe5
	cmp      r1, r0                   ; 020A244C 000051e1
	beq      .loc_020A24BC            ; 020A2450 1900000a
	pop      {r3, r4, r5, pc}         ; 020A2454 3880bde8
.loc_020A2458:
	ldr      r5, [r4, #0x58]          ; 020A2458 585094e5
	ldr      r0, [r5, #0xc]           ; 020A245C 0c0095e5
	ldr      r1, [r5, #0x14]          ; 020A2460 141095e5
	ldr      r2, [r5, #0x1c]          ; 020A2464 1c2095e5
	bl       Sub_02079BE8             ; 020A2468 de5dffeb
	str      r0, [r5, #0xc]           ; 020A246C 0c0085e5
	ldr      r0, [r5, #0x10]          ; 020A2470 100095e5
	ldr      r1, [r5, #0x18]          ; 020A2474 181095e5
	ldr      r2, [r5, #0x20]          ; 020A2478 202095e5
	bl       Sub_02079BE8             ; 020A247C d95dffeb
	mov      r3, r0                   ; 020A2480 0030a0e1
	str      r3, [r5, #0x10]          ; 020A2484 103085e5
	ldmib    r5, {r0, r1, r2}         ; 020A2488 070095e9
	asr      r2, r2, #0xc             ; 020A248C 4226a0e1
	asr      r3, r3, #0xc             ; 020A2490 4336a0e1
	bl       Sub_0207FB50             ; 020A2494 ad75ffeb
	ldr      r1, [r5, #0x14]          ; 020A2498 141095e5
	ldr      r0, [r5, #0xc]           ; 020A249C 0c0095e5
	cmp      r1, r0                   ; 020A24A0 000051e1
	ldreq    r1, [r5, #0x18]          ; 020A24A4 18109505
	ldreq    r0, [r5, #0x10]          ; 020A24A8 10009505
	cmpeq    r1, r0                   ; 020A24AC 00005101
	ldreq    r0, [pc, #0x10]          ; 020A24B0 10009f05
	streq    r0, [r4, #0x24]          ; 020A24B4 24008405
	pop      {r3, r4, r5, pc}         ; 020A24B8 3880bde8
.loc_020A24BC:
	mov      r0, r4                   ; 020A24BC 0400a0e1
	bl       Sub_02079118             ; 020A24C0 145bffeb
	pop      {r3, r4, r5, pc}         ; 020A24C4 3880bde8
	.word    0x00002710          ; 020A24C8


Sub_020A24CC::
; General logic (not yet identified)
; arm at 0x020A24CC, 0x1C bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A24CC 08402de9
	bl       TaskGetCurrent           ; 020A24D0 1a5bffeb
	ldr      r0, [pc, #8]             ; 020A24D4 08009fe5
	mov      r1, #0                   ; 020A24D8 0010a0e3
	str      r1, [r0, #0x18]          ; 020A24DC 181080e5
	pop      {r3, pc}                 ; 020A24E0 0880bde8
	.word    0x022328F0          ; 020A24E4


Sub_020A24E8::
; General logic (not yet identified)
; arm at 0x020A24E8, 0x60 bytes
; calls: ScriptGetContext, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A24E8 38402de9
	ldr      r0, [pc, #0x4c]          ; 020A24EC 4c009fe5
	ldr      r0, [r0, #0x18]          ; 020A24F0 180090e5
	cmp      r0, #0                   ; 020A24F4 000050e3
	bne      .loc_020A2538            ; 020A24F8 0e00001a
	bl       ScriptGetContext         ; 020A24FC 7fe9ffeb
	mov      r4, r0                   ; 020A2500 0040a0e1
	ldr      r5, [r4, #0xbc]          ; 020A2504 bc5094e5
	cmp      r5, #0                   ; 020A2508 000055e3
	beq      .loc_020A2530            ; 020A250C 0700000a
	beq      .loc_020A2518            ; 020A2510 0000000a
	bl       AllocCountDec            ; 020A2514 055fffeb
.loc_020A2518:
	ldr      r0, [pc, #0x24]          ; 020A2518 24009fe5
	mov      r1, r5                   ; 020A251C 0510a0e1
	ldr      r0, [r0]                 ; 020A2520 000090e5
	bl       HeapFree                 ; 020A2524 7418feeb
	mov      r0, #0                   ; 020A2528 0000a0e3
	str      r0, [r4, #0xbc]          ; 020A252C bc0084e5
.loc_020A2530:
	mov      r0, #1                   ; 020A2530 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020A2534 3880bde8
.loc_020A2538:
	mov      r0, #0                   ; 020A2538 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020A253C 3880bde8
	.word    0x022328F0          ; 020A2540
	.word    0x02173614          ; 020A2544


ScriptOp131::
; Uses multiply instructions
; arm at 0x020A2548, 0x40 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0207FB50
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A2548 f8402de9
	bl       ScriptGetContext         ; 020A254C 6be9ffeb
	bl       ScriptReadArg            ; 020A2550 5be9ffeb
	mov      r6, r0                   ; 020A2554 0060a0e1
	bl       ScriptReadArg            ; 020A2558 59e9ffeb
	mov      r5, r0                   ; 020A255C 0050a0e1
	bl       ScriptReadArg            ; 020A2560 57e9ffeb
	mvn      r4, #0                   ; 020A2564 0040e0e3
	mul      r7, r0, r4               ; 020A2568 900407e0
	bl       ScriptReadArg            ; 020A256C 54e9ffeb
	mul      r3, r0, r4               ; 020A2570 900403e0
	mov      r0, r6                   ; 020A2574 0600a0e1
	mov      r1, r5                   ; 020A2578 0510a0e1
	mov      r2, r7                   ; 020A257C 0720a0e1
	bl       Sub_0207FB50             ; 020A2580 7275ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020A2584 f880bde8


ScriptOp132::
; General logic (not yet identified)
; arm at 0x020A2588, 0xF8 bytes
; calls: ScriptReadArg, ActorExists, ActorGetPos, Sub_020AB2C0, Sub_020AAFDC, Sub_020AB25C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020A2588 f0472de9
	sub      sp, sp, #0x30            ; 020A258C 30d04de2
	bl       ScriptReadArg            ; 020A2590 4be9ffeb
	mov      r8, r0                   ; 020A2594 0080a0e1
	bl       ScriptReadArg            ; 020A2598 49e9ffeb
	mov      sb, r0                   ; 020A259C 0090a0e1
	bl       ScriptReadArg            ; 020A25A0 47e9ffeb
	mov      r7, r0                   ; 020A25A4 0070a0e1
	bl       ScriptReadArg            ; 020A25A8 45e9ffeb
	mov      r6, r0                   ; 020A25AC 0060a0e1
	bl       ScriptReadArg            ; 020A25B0 43e9ffeb
	mov      sl, r0                   ; 020A25B4 00a0a0e1
	bl       ScriptReadArg            ; 020A25B8 41e9ffeb
	mov      r5, r0                   ; 020A25BC 0050a0e1
	bl       ScriptReadArg            ; 020A25C0 3fe9ffeb
	mov      r4, r0                   ; 020A25C4 0040a0e1
	mov      r0, r8                   ; 020A25C8 0800a0e1
	mov      r1, sb                   ; 020A25CC 0910a0e1
	bl       ActorExists              ; 020A25D0 5a2300eb
	cmp      r0, #0                   ; 020A25D4 000050e3
	addeq    sp, sp, #0x30            ; 020A25D8 30d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A25DC f087bd08
	add      r2, sp, #0               ; 020A25E0 00208de2
	add      r3, sp, #4               ; 020A25E4 04308de2
	mov      r0, r8                   ; 020A25E8 0800a0e1
	mov      r1, sb                   ; 020A25EC 0910a0e1
	bl       ActorGetPos              ; 020A25F0 262400eb
	mov      r0, r8                   ; 020A25F4 0800a0e1
	mov      r1, sb                   ; 020A25F8 0910a0e1
	bl       Sub_020AB2C0             ; 020A25FC 2f2300eb
	cmn      r7, #1                   ; 020A2600 010077e3
	bne      .loc_020A2624            ; 020A2604 0600001a
	ldr      r1, [sp]                 ; 020A2608 00109de5
	ldr      r2, [sp, #4]             ; 020A260C 04209de5
	mov      r0, r8                   ; 020A2610 0800a0e1
	mov      r3, r6                   ; 020A2614 0630a0e1
	bl       Sub_020AAFDC             ; 020A2618 6f2200eb
	add      sp, sp, #0x30            ; 020A261C 30d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A2620 f087bde8
.loc_020A2624:
	ldr      r0, [sp, #4]             ; 020A2624 04009de5
	mov      r2, #0                   ; 020A2628 0020a0e3
	str      r2, [sp, #0xc]           ; 020A262C 0c208de5
	str      r0, [sp, #0x14]          ; 020A2630 14008de5
	tst      sl, #1                   ; 020A2634 01001ae3
	orrne    r0, r2, #8               ; 020A2638 08008213
	strne    r0, [sp, #0xc]           ; 020A263C 0c008d15
	tst      sl, #2                   ; 020A2640 02001ae3
	ldrne    r0, [sp, #0xc]           ; 020A2644 0c009d15
	ldr      r1, [sp]                 ; 020A2648 00109de5
	orrne    r0, r0, #0x20            ; 020A264C 20008013
	str      r1, [sp, #0x10]          ; 020A2650 10108de5
	strne    r0, [sp, #0xc]           ; 020A2654 0c008d15
	add      r2, sp, #8               ; 020A2658 08208de2
	mov      r0, r8                   ; 020A265C 0800a0e1
	mov      r1, sb                   ; 020A2660 0910a0e1
	str      r7, [sp, #8]             ; 020A2664 08708de5
	str      r6, [sp, #0x18]          ; 020A2668 18608de5
	str      r5, [sp, #0x1c]          ; 020A266C 1c508de5
	str      r4, [sp, #0x20]          ; 020A2670 20408de5
	bl       Sub_020AB25C             ; 020A2674 f82200eb
	add      sp, sp, #0x30            ; 020A2678 30d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A267C f087bde8


ScriptOp133::
; General logic (not yet identified)
; arm at 0x020A2680, 0x25C bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020A2680 f8412de9
	sub      sp, sp, #0xc             ; 020A2684 0cd04de2
	bl       ScriptGetContext         ; 020A2688 1ce9ffeb
	mov      r4, r0                   ; 020A268C 0040a0e1
	bl       ScriptReadArg            ; 020A2690 0be9ffeb
	mov      r8, r0                   ; 020A2694 0080a0e1
	bl       ScriptReadArg            ; 020A2698 09e9ffeb
	mov      r5, r0                   ; 020A269C 0050a0e1
	bl       ScriptReadArg            ; 020A26A0 07e9ffeb
	mov      r7, r0                   ; 020A26A4 0070a0e1
	cmp      r8, #0xc                 ; 020A26A8 0c0058e3
	mov      r6, #0                   ; 020A26AC 0060a0e3
	addls    pc, pc, r8, lsl #2       ; 020A26B0 08f18f90
	b        .loc_020A28C8            ; 020A26B4 830000ea
	.word    0xEA00000B          ; 020A26B8
	.word    0xEA00000D          ; 020A26BC
	.word    0xEA000014          ; 020A26C0
	.word    0xEA000015          ; 020A26C4
	.word    0xEA000016          ; 020A26C8
	.word    0xEA000017          ; 020A26CC
	.word    0xEA000018          ; 020A26D0
	.word    0xEA00001F          ; 020A26D4
	.word    0xEA00002C          ; 020A26D8
	.word    0xEA000024          ; 020A26DC
	.word    0xEA000031          ; 020A26E0
	.word    0xEA00003A          ; 020A26E4
	.word    0xEA000045          ; 020A26E8
	.word    0xEB002B32          ; 020A26EC
	.word    0xE1A06000          ; 020A26F0
	.word    0xEA000073          ; 020A26F4
	.word    0xEB002BA9          ; 020A26F8
	.word    0xE3500000          ; 020A26FC
	.word    0x1A000070          ; 020A2700
	.word    0xE1A00007          ; 020A2704
	.word    0xEB002B7E          ; 020A2708
	.word    0xE3500000          ; 020A270C
	.word    0xC3A06001          ; 020A2710
	.word    0xEA00006B          ; 020A2714
	.word    0xEB002BA1          ; 020A2718
	.word    0xEAFFFFF3          ; 020A271C
	.word    0xEB002C57          ; 020A2720
	.word    0xEAFFFFF1          ; 020A2724
	.word    0xEB002C3E          ; 020A2728
	.word    0xEAFFFFEF          ; 020A272C
	.word    0xEB00CEB1          ; 020A2730
	.word    0xEAFFFFED          ; 020A2734
	.word    0xE59F1198          ; 020A2738
	.word    0xE1570001          ; 020A273C
	.word    0xBA000060          ; 020A2740
	.word    0xE28110FC          ; 020A2744
	.word    0xE1570001          ; 020A2748
	.word    0xCA00005D          ; 020A274C
	.word    0xEB002B63          ; 020A2750
	.word    0xEAFFFFE5          ; 020A2754
	.word    0xEB067178          ; 020A2758
	.word    0xE1510006          ; 020A275C
	.word    0x01500006          ; 020A2760
	.word    0x0A000057          ; 020A2764
	.word    0xEB002DCF          ; 020A2768
	.word    0xE1D060FC          ; 020A276C
	.word    0xEA000054          ; 020A2770
	.word    0xEB067171          ; 020A2774
	.word    0xE1510006          ; 020A2778
	.word    0x01500006          ; 020A277C
	.word    0x0A000050          ; 020A2780
	.word    0xE28D2000          ; 020A2784
	.word    0xEB01A826          ; 020A2788
	.word    0xEAFFFFD7          ; 020A278C
	.word    0xEB06716A          ; 020A2790
	.word    0xE1510006          ; 020A2794
	.word    0x01500006          ; 020A2798
	.word    0x0A000049          ; 020A279C
	.word    0xEB002DC1          ; 020A27A0
	.word    0xE1D063DA          ; 020A27A4
	.word    0xEA000046          ; 020A27A8
	.word    0xEB067163          ; 020A27AC
	.word    0xE1510006          ; 020A27B0
	.word    0x01500006          ; 020A27B4
	.word    0x0A000042          ; 020A27B8
	.word    0xEB002DBA          ; 020A27BC
	.word    0xE1D000FC          ; 020A27C0
	.word    0xEB002803          ; 020A27C4
	.word    0xE5900000          ; 020A27C8
	.word    0xE1D060D2          ; 020A27CC
	.word    0xEA00003C          ; 020A27D0
	.word    0xEB067159          ; 020A27D4
	.word    0xE1510006          ; 020A27D8
	.word    0x01500006          ; 020A27DC
	.word    0x0A000038          ; 020A27E0
	.word    0xEB002DB0          ; 020A27E4
	.word    0xE1D000FC          ; 020A27E8
	.word    0xEB0027F9          ; 020A27EC
	.word    0xE5900000          ; 020A27F0
	.word    0xE1D001B2          ; 020A27F4
	.word    0xE1A00C00          ; 020A27F8
	.word    0xE1A06DA0          ; 020A27FC
	.word    0xEA000030          ; 020A2800
	.word    0xEB06714D          ; 020A2804
	.word    0xE1510006          ; 020A2808
	.word    0x01500006          ; 020A280C
	.word    0x0A00002C          ; 020A2810
	.word    0xEB003067          ; 020A2814
	.word    0xEB003026          ; 020A2818
	.word    0xE1D00BF4          ; 020A281C
	.word    0xE2461001          ; 020A2820
	.word    0xE1500001          ; 020A2824
	.word    0x0A000026          ; 020A2828
	.word    0xEB00282C          ; 020A282C
	.word    0xE590100C          ; 020A2830
	.word    0xE1D100F0          ; 020A2834
	.word    0xE3500001          ; 020A2838
	.word    0xE1D100D8          ; 020A283C
	.word    0x1A000003          ; 020A2840
	.word    0xE3500011          ; 020A2844
	.word    0x03A06006          ; 020A2848
	.word    0x13A06007          ; 020A284C
	.word    0xEA00001C          ; 020A2850
	.word    0xE350000F          ; 020A2854
	.word    0x908FF100          ; 020A2858
	.word    0xEA000019          ; 020A285C
	.word    0xEA000018          ; 020A2860
	.word    0xEA00000D          ; 020A2864
	.word    0xEA00000C          ; 020A2868
	.word    0xEA00000C          ; 020A286C
	.word    0xEA00000D          ; 020A2870
	.word    0xEA00000E          ; 020A2874
	.word    0xEA000011          ; 020A2878
	.word    0xEA000010          ; 020A287C
	.word    0xEA00000F          ; 020A2880
	.word    0xEA00000E          ; 020A2884
	.word    0xEA00000D          ; 020A2888
	.word    0xEA00000C          ; 020A288C
	.word    0xEA00000B          ; 020A2890
	.word    0xEA00000A          ; 020A2894
	.word    0xEA000009          ; 020A2898
	.word    0xEA000006          ; 020A289C
	.word    0xEA000008          ; 020A28A0
	.word    0xE3A06002          ; 020A28A4
	.word    0xEA000006          ; 020A28A8
	.word    0xE3A06003          ; 020A28AC
	.word    0xEA000004          ; 020A28B0
	.word    0xE3A06004          ; 020A28B4
	.word    0xEA000002          ; 020A28B8
	.word    0xE3A06005          ; 020A28BC
	.word    0xEA000000          ; 020A28C0
	.word    0xE3A06001          ; 020A28C4
.loc_020A28C8:
	add      r0, r4, r5, lsl #2       ; 020A28C8 050184e0
	str      r6, [r0, #0x78]          ; 020A28CC 786080e5
	add      sp, sp, #0xc             ; 020A28D0 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020A28D4 f881bde8
	.word    0x0000021B          ; 020A28D8


ScriptOp169::
; General logic (not yet identified)
; arm at 0x020A28DC, 0x38 bytes
; calls: ScriptReadArg, ScriptSub_020AEB30, ScriptGetContext
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A28DC 10402de9
	bl       ScriptReadArg            ; 020A28E0 77e8ffeb
	mov      r4, r0                   ; 020A28E4 0040a0e1
	bl       #0x223ed40               ; 020A28E8 147106eb
	cmp      r1, #0                   ; 020A28EC 000051e3
	cmpeq    r0, #0                   ; 020A28F0 00005003
	popeq    {r4, pc}                 ; 020A28F4 1080bd08
	mov      r2, #2                   ; 020A28F8 0220a0e3
	bl       ScriptSub_020AEB30       ; 020A28FC 8b3000eb
	cmp      r0, #0                   ; 020A2900 000050e3
	popeq    {r4, pc}                 ; 020A2904 1080bd08
	bl       ScriptGetContext         ; 020A2908 7ce8ffeb
	str      r4, [r0, #0x54]          ; 020A290C 544080e5
	pop      {r4, pc}                 ; 020A2910 1080bde8


ScriptOp170::
; General logic (not yet identified)
; arm at 0x020A2914, 0x20 bytes
; calls: ScriptSub_020AEAF0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2914 08402de9
	bl       #0x223ed40               ; 020A2918 087106eb
	cmp      r1, #0                   ; 020A291C 000051e3
	cmpeq    r0, #0                   ; 020A2920 00005003
	popeq    {r3, pc}                 ; 020A2924 0880bd08
	mov      r2, #2                   ; 020A2928 0220a0e3
	bl       ScriptSub_020AEAF0       ; 020A292C 6f3000eb
	pop      {r3, pc}                 ; 020A2930 0880bde8


ScriptOp171FlagTest::
; General logic (not yet identified)
; arm at 0x020A2934, 0xE4 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_020D5F70, Sub_020D5EC8, Sub_020D5F58, Sub_020D63D4, EventFlagTest, Sub_020D5F04
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020A2934 f8432de9
	bl       ScriptGetContext         ; 020A2938 70e8ffeb
	mov      r6, r0                   ; 020A293C 0060a0e1
	bl       ScriptReadArg            ; 020A2940 5fe8ffeb
	mov      r7, r0                   ; 020A2944 0070a0e1
	bl       ScriptReadArg            ; 020A2948 5de8ffeb
	mov      r8, r0                   ; 020A294C 0080a0e1
	bl       Sub_020D5F70             ; 020A2950 86cd00eb
	mov      r5, r0                   ; 020A2954 0050a0e1
	cmn      r5, #1                   ; 020A2958 010075e3
	streq    r7, [r6, #0x54]          ; 020A295C 54708605
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A2960 f883bd08
	bl       Sub_020D5EC8             ; 020A2964 57cd00eb
	mov      r0, r5                   ; 020A2968 0500a0e1
	bl       Sub_020D5F58             ; 020A296C 79cd00eb
	mov      r4, r0                   ; 020A2970 0040a0e1
	add      r1, sp, #0               ; 020A2974 00108de2
	mov      r0, r5                   ; 020A2978 0500a0e1
	bl       Sub_020D63D4             ; 020A297C 94ce00eb
	mov      r5, r0                   ; 020A2980 0050a0e1
	ldr      r0, [r4, #0x30]          ; 020A2984 300094e5
	mov      sb, #0                   ; 020A2988 0090a0e3
	bl       EventFlagTest            ; 020A298C d22900eb
	cmp      r0, #0                   ; 020A2990 000050e3
	beq      .loc_020A29A8            ; 020A2994 0300000a
	ldr      r0, [r4, #0x34]          ; 020A2998 340094e5
	bl       EventFlagTest            ; 020A299C ce2900eb
	cmp      r0, #0                   ; 020A29A0 000050e3
	moveq    sb, #1                   ; 020A29A4 0190a003
.loc_020A29A8:
	ldrsh    r0, [sp]                 ; 020A29A8 f000dde1
	cmp      r5, r0                   ; 020A29AC 000055e1
	moveq    r0, #1                   ; 020A29B0 0100a003
	movne    r0, #0                   ; 020A29B4 0000a013
	cmp      r8, #0                   ; 020A29B8 000058e3
	beq      .loc_020A29D4            ; 020A29BC 0400000a
	cmp      r8, #1                   ; 020A29C0 010058e3
	beq      .loc_020A29E8            ; 020A29C4 0700000a
	cmp      r8, #2                   ; 020A29C8 020058e3
	beq      .loc_020A29FC            ; 020A29CC 0a00000a
	b        .loc_020A2A10            ; 020A29D0 0e0000ea
.loc_020A29D4:
	cmp      sb, #0                   ; 020A29D4 000059e3
	beq      .loc_020A29E4            ; 020A29D8 0100000a
	cmp      r0, #0                   ; 020A29DC 000050e3
	beq      .loc_020A2A10            ; 020A29E0 0a00000a
.loc_020A29E4:
	b        .loc_020A2A0C            ; 020A29E4 080000ea
.loc_020A29E8:
	cmp      sb, #0                   ; 020A29E8 000059e3
	bne      .loc_020A29F8            ; 020A29EC 0100001a
	cmp      r0, #0                   ; 020A29F0 000050e3
	beq      .loc_020A2A10            ; 020A29F4 0500000a
.loc_020A29F8:
	b        .loc_020A2A0C            ; 020A29F8 030000ea
.loc_020A29FC:
	cmp      sb, #0                   ; 020A29FC 000059e3
	bne      .loc_020A2A0C            ; 020A2A00 0100001a
	cmp      r0, #0                   ; 020A2A04 000050e3
	bne      .loc_020A2A10            ; 020A2A08 0000001a
.loc_020A2A0C:
	str      r7, [r6, #0x54]          ; 020A2A0C 547086e5
.loc_020A2A10:
	bl       Sub_020D5F04             ; 020A2A10 3bcd00eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A2A14 f883bde8


ScriptOp172::
; General logic (not yet identified)
; arm at 0x020A2A18, 0x108 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_020D5F70, Sub_020D5EC8, Sub_020D5F58, ScriptSub_020A2B20, ScriptSaySetup, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A2A18 f8402de9
	sub      sp, sp, #8               ; 020A2A1C 08d04de2
	bl       ScriptGetContext         ; 020A2A20 36e8ffeb
	mov      r6, r0                   ; 020A2A24 0060a0e1
	bl       ScriptReadArg            ; 020A2A28 25e8ffeb
	mov      r5, r0                   ; 020A2A2C 0050a0e1
	bl       Sub_020D5F70             ; 020A2A30 4ecd00eb
	mov      r4, r0                   ; 020A2A34 0040a0e1
	mvn      r7, #0                   ; 020A2A38 0070e0e3
	cmp      r4, r7                   ; 020A2A3C 070054e1
	addeq    sp, sp, #8               ; 020A2A40 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A2A44 f880bd08
	bl       Sub_020D5EC8             ; 020A2A48 1ecd00eb
	mov      r0, r4                   ; 020A2A4C 0400a0e1
	bl       Sub_020D5F58             ; 020A2A50 40cd00eb
	mov      r1, r0                   ; 020A2A54 0010a0e1
	cmp      r5, #4                   ; 020A2A58 040055e3
	addls    pc, pc, r5, lsl #2       ; 020A2A5C 05f18f90
	b        .loc_020A2AF8            ; 020A2A60 240000ea
	.word    0xEA000003          ; 020A2A64
	.word    0xEA000007          ; 020A2A68
	.word    0xEA000009          ; 020A2A6C
	.word    0xEA00000B          ; 020A2A70
	.word    0xEA000015          ; 020A2A74
	.word    0xE1D101FC          ; 020A2A78
	.word    0xE1D112F2          ; 020A2A7C
	.word    0xEB00002B          ; 020A2A80
	.word    0xE1A07000          ; 020A2A84
	.word    0xEA00001A          ; 020A2A88
	.word    0xE1D101FE          ; 020A2A8C
	.word    0xE1D112F4          ; 020A2A90
	.word    0xEAFFFFF9          ; 020A2A94
	.word    0xE1D102F0          ; 020A2A98
	.word    0xE1D112F6          ; 020A2A9C
	.word    0xEAFFFFF6          ; 020A2AA0
	.word    0xE5911028          ; 020A2AA4
	.word    0xE3510000          ; 020A2AA8
	.word    0xDA000011          ; 020A2AAC
	.word    0xE3A0C020          ; 020A2AB0
	.word    0xE1A02FC1          ; 020A2AB4
	.word    0xE3A00001          ; 020A2AB8
	.word    0xE3A03006          ; 020A2ABC
	.word    0xE58DC000          ; 020A2AC0
	.word    0xEB0009A7          ; 020A2AC4
	.word    0xE59F705C          ; 020A2AC8
	.word    0xEA000009          ; 020A2ACC
	.word    0xE591102C          ; 020A2AD0
	.word    0xE3510000          ; 020A2AD4
	.word    0xDA000006          ; 020A2AD8
	.word    0xE3A0C020          ; 020A2ADC
	.word    0xE1A02FC1          ; 020A2AE0
	.word    0xE3A00001          ; 020A2AE4
	.word    0xE3A03006          ; 020A2AE8
	.word    0xE58DC000          ; 020A2AEC
	.word    0xEB00099C          ; 020A2AF0
	.word    0xE59F7034          ; 020A2AF4
.loc_020A2AF8:
	cmn      r7, #1                   ; 020A2AF8 010077e3
	ble      ScriptSub_020A2B20       ; 020A2AFC 070000da
	mov      r1, #0                   ; 020A2B00 0010a0e3
	str      r1, [sp]                 ; 020A2B04 00108de5
	mov      r0, r6                   ; 020A2B08 0600a0e1
	mov      r2, r1                   ; 020A2B0C 0120a0e1
	mov      r3, r7                   ; 020A2B10 0730a0e1
	str      r1, [sp, #4]             ; 020A2B14 04108de5
	bl       ScriptSaySetup           ; 020A2B18 77f4ffeb
	bl       ScriptClearRunFlag       ; 020A2B1C fbe7ffeb


ScriptSub_020A2B20::
; General logic (not yet identified)
; arm at 0x020A2B20, 0x14 bytes
; calls: Sub_020D5F04
; called from 1 known site(s)
	.arm
	bl       Sub_020D5F04             ; 020A2B20 f7cc00eb
	add      sp, sp, #8               ; 020A2B24 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020A2B28 f880bde8
	.word    0x00000902          ; 020A2B2C
	.word    0x00000903          ; 020A2B30


Sub_020A2B34::
; Contains a loop
; arm at 0x020A2B34, 0xC0 bytes
; calls: Sub_020AD3AC, Sub_020AC8E4, MsgGetStringBank7, MsgNameSlotPtr, MsgExpandEscapes, Sub_020A5168
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A2B34 f8402de9
	sub      sp, sp, #0x20            ; 020A2B38 20d04de2
	; ptr 0x02121F14
	ldr      r6, [pc, #0xac]          ; 020A2B3C ac609fe5
	add      r3, sp, #4               ; 020A2B40 04308de2
	mov      r5, r0                   ; 020A2B44 0050a0e1
	mov      r4, r1                   ; 020A2B48 0140a0e1
	mov      r2, #7                   ; 020A2B4C 0720a0e3
.loc_020A2B50:
	ldrh     r0, [r6, #2]             ; 020A2B50 b200d6e1
	ldrh     r1, [r6], #4             ; 020A2B54 b410d6e0
	subs     r2, r2, #1               ; 020A2B58 012052e2
	strh     r0, [r3, #2]             ; 020A2B5C b200c3e1
	strh     r1, [r3], #4             ; 020A2B60 b410c3e0
	bne      .loc_020A2B50            ; 020A2B64 f9ffff1a
	mvn      r0, #0                   ; 020A2B68 0000e0e3
	cmp      r5, r0                   ; 020A2B6C 000055e1
	addeq    sp, sp, #0x20            ; 020A2B70 20d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A2B74 f880bd08
	mov      r0, r5                   ; 020A2B78 0500a0e1
	bl       Sub_020AD3AC             ; 020A2B7C 0a2a00eb
	mov      r7, r0                   ; 020A2B80 0070a0e1
	mov      r0, r5                   ; 020A2B84 0500a0e1
	bl       Sub_020AC8E4             ; 020A2B88 552700eb
	ldrsh    r0, [r0, #4]             ; 020A2B8C f400d0e1
	bl       MsgGetStringBank7        ; 020A2B90 378e01eb
	mov      r5, #0                   ; 020A2B94 0050a0e3
	mov      r6, r0                   ; 020A2B98 0060a0e1
	mov      r0, r5                   ; 020A2B9C 0500a0e1
	bl       MsgNameSlotPtr           ; 020A2BA0 7f0900eb
	mov      r1, r0                   ; 020A2BA4 0010a0e1
	mov      r0, r6                   ; 020A2BA8 0600a0e1
	mov      r2, #0x14                ; 020A2BAC 1420a0e3
	bl       MsgExpandEscapes         ; 020A2BB0 620700eb
	mov      r6, #1                   ; 020A2BB4 0160a0e3
	mov      r0, r6                   ; 020A2BB8 0600a0e1
	asr      r2, r4, #0x1f            ; 020A2BBC c42fa0e1
	mov      r1, r4                   ; 020A2BC0 0410a0e1
	mov      r3, #2                   ; 020A2BC4 0230a0e3
	str      r5, [sp]                 ; 020A2BC8 00508de5
	bl       Sub_020A5168             ; 020A2BCC 650900eb
	cmp      r4, #1                   ; 020A2BD0 010054e3
	movle    r6, r5                   ; 020A2BD4 0560a0d1
	add      r0, sp, #4               ; 020A2BD8 04008de2
	lsl      r1, r6, #1               ; 020A2BDC 8610a0e1
	add      r0, r0, r7, lsl #2       ; 020A2BE0 070180e0
	ldrsh    r0, [r1, r0]             ; 020A2BE4 f00091e1
	add      sp, sp, #0x20            ; 020A2BE8 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020A2BEC f880bde8
	.word    0x02121F14          ; 020A2BF0


ScriptOp174::
; General logic (not yet identified)
; arm at 0x020A2BF4, 0x30 bytes
; calls: Sub_020D5F70, Sub_020D5EC8, Sub_020D5F58, EventFlagSet, Sub_020D5F04
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A2BF4 10402de9
	bl       Sub_020D5F70             ; 020A2BF8 dccc00eb
	mov      r4, r0                   ; 020A2BFC 0040a0e1
	cmn      r4, #1                   ; 020A2C00 010074e3
	popeq    {r4, pc}                 ; 020A2C04 1080bd08
	bl       Sub_020D5EC8             ; 020A2C08 aecc00eb
	mov      r0, r4                   ; 020A2C0C 0400a0e1
	bl       Sub_020D5F58             ; 020A2C10 d0cc00eb
	ldr      r0, [r0, #0x34]          ; 020A2C14 340090e5
	bl       EventFlagSet             ; 020A2C18 0f2900eb
	bl       Sub_020D5F04             ; 020A2C1C b8cc00eb
	pop      {r4, pc}                 ; 020A2C20 1080bde8


ScriptOp173::
; General logic (not yet identified)
; arm at 0x020A2C24, 0x24 bytes
; calls: Sub_020D5F70, QuestGiveRewards, ScriptSub_020D614C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A2C24 10402de9
	bl       Sub_020D5F70             ; 020A2C28 d0cc00eb
	mov      r4, r0                   ; 020A2C2C 0040a0e1
	cmn      r4, #1                   ; 020A2C30 010074e3
	popeq    {r4, pc}                 ; 020A2C34 1080bd08
	bl       QuestGiveRewards         ; 020A2C38 8fcd00eb
	mov      r0, r4                   ; 020A2C3C 0400a0e1
	bl       ScriptSub_020D614C       ; 020A2C40 41cd00eb
	pop      {r4, pc}                 ; 020A2C44 1080bde8


ScriptOp175::
; General logic (not yet identified)
; arm at 0x020A2C48, 0x6C bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020A2C48 00402de9
	sub      sp, sp, #0xc             ; 020A2C4C 0cd04de2
	bl       ScriptReadArg            ; 020A2C50 9be7ffeb
	cmp      r0, #0                   ; 020A2C54 000050e3
	beq      .loc_020A2C68            ; 020A2C58 0200000a
	bl       ScriptGetContext         ; 020A2C5C a7e7ffeb
	; func pointer
	ldr      r2, [pc, #0x3c]          ; 020A2C60 3c209fe5
	b        .loc_020A2C70            ; 020A2C64 010000ea
.loc_020A2C68:
	bl       ScriptGetContext         ; 020A2C68 a4e7ffeb
	; func pointer
	ldr      r2, [pc, #0x34]          ; 020A2C6C 34209fe5
.loc_020A2C70:
	; func pointer
	ldr      ip, [pc, #0x34]          ; 020A2C70 34c09fe5
	str      r2, [sp]                 ; 020A2C74 00208de5
	mov      r1, r0                   ; 020A2C78 0010a0e1
	mov      r0, #0                   ; 020A2C7C 0000a0e3
	str      ip, [sp, #4]             ; 020A2C80 04c08de5
	mov      ip, #1                   ; 020A2C84 01c0a0e3
	ldr      r2, [pc, #0x20]          ; 020A2C88 20209fe5
	mov      r3, r0                   ; 020A2C8C 0030a0e1
	str      ip, [sp, #8]             ; 020A2C90 08c08de5
	bl       ScriptSub_020A3658       ; 020A2C94 6f0200eb
	bl       ScriptClearRunFlag       ; 020A2C98 9ce7ffeb
	add      sp, sp, #0xc             ; 020A2C9C 0cd08de2
	ldm      sp!, {pc}                ; 020A2CA0 0080bde8
	; func pointer -> Display_020DC758
	.word    0x020DC758          ; 020A2CA4
	; func pointer -> Sub_020DC72C
	.word    0x020DC72C          ; 020A2CA8
	; func pointer -> Sub_020A2CB4
	.word    0x020A2CB4          ; 020A2CAC
	.word    0x5245504F          ; 020A2CB0


Sub_020A2CB4::
; General logic (not yet identified)
; arm at 0x020A2CB4, 0x30 bytes
; calls: Thunk_020DC7A0, Sub_020E1290, Thunk_020AECA4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2CB4 08402de9
	bl       Thunk_020DC7A0           ; 020A2CB8 b8e600eb
	cmp      r0, #0                   ; 020A2CBC 000050e3
	bne      .loc_020A2CDC            ; 020A2CC0 0500001a
	bl       Sub_020E1290             ; 020A2CC4 71f900eb
	cmp      r0, #0                   ; 020A2CC8 000050e3
	beq      .loc_020A2CDC            ; 020A2CCC 0200000a
	bl       Thunk_020AECA4           ; 020A2CD0 f32f00eb
	mov      r0, #1                   ; 020A2CD4 0100a0e3
	pop      {r3, pc}                 ; 020A2CD8 0880bde8
.loc_020A2CDC:
	mov      r0, #0                   ; 020A2CDC 0000a0e3
	pop      {r3, pc}                 ; 020A2CE0 0880bde8


ScriptOp176::
; General logic (not yet identified)
; arm at 0x020A2CE4, 0x6C bytes
; calls: EventFlagSet, ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag, EventFlagClear
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020A2CE4 18402de9
	sub      sp, sp, #0xc             ; 020A2CE8 0cd04de2
	mov      r4, #0x76                ; 020A2CEC 7640a0e3
	mov      r0, r4                   ; 020A2CF0 0400a0e1
	bl       EventFlagSet             ; 020A2CF4 d82800eb
	cmp      r0, #0                   ; 020A2CF8 000050e3
	addeq    sp, sp, #0xc             ; 020A2CFC 0cd08d02
	popeq    {r3, r4, pc}             ; 020A2D00 1880bd08
	bl       ScriptGetContext         ; 020A2D04 7de7ffeb
	; func pointer
	ldr      r2, [pc, #0x34]          ; 020A2D08 34209fe5
	mov      r1, r0                   ; 020A2D0C 0010a0e1
	; func pointer
	ldr      r0, [pc, #0x30]          ; 020A2D10 30009fe5
	str      r2, [sp]                 ; 020A2D14 00208de5
	ldr      r2, [pc, #0x2c]          ; 020A2D18 2c209fe5
	str      r0, [sp, #4]             ; 020A2D1C 04008de5
	mov      r3, #1                   ; 020A2D20 0130a0e3
	mov      r0, #0                   ; 020A2D24 0000a0e3
	str      r3, [sp, #8]             ; 020A2D28 08308de5
	bl       ScriptSub_020A3658       ; 020A2D2C 490200eb
	bl       ScriptClearRunFlag       ; 020A2D30 76e7ffeb
	mov      r0, r4                   ; 020A2D34 0400a0e1
	bl       EventFlagClear           ; 020A2D38 d72800eb
	add      sp, sp, #0xc             ; 020A2D3C 0cd08de2
	pop      {r3, r4, pc}             ; 020A2D40 1880bde8
	; func pointer -> Format_020A2D50
	.word    0x020A2D50          ; 020A2D44
	.word    0x020A2D6C          ; 020A2D48
	.word    0x5354544C          ; 020A2D4C


Format_020A2D50::
; General logic (not yet identified)
; arm at 0x020A2D50, 0x10 bytes, class: format
; calls: Format_020B38FC, Sub_020B38B4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2D50 08402de9
	bl       Format_020B38FC          ; 020A2D54 e84200eb
	bl       Sub_020B38B4             ; 020A2D58 d54200eb
	mov      r1, #0xf                 ; 020A2D5C 0f10a0e3


Sub_020A2D60::
; Leaf function (calls nothing)
; thumb at 0x020A2D60, 0x10 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r3, r7, lr}     ; 020A2D60 8bb5
	add.w    r2, r1, r5, ror #19      ; 020A2D62 01ebf542
	add.w    r0, r0, r8               ; 020A2D66 00eb0880
	pop.w    {r3, lr}                 ; 020A2D6A bde80840
	.byte    0x2D                ; 020A2D6E
	.byte    0xE9                ; 020A2D6F


Thunk_020A2D70::
; Thunk/veneer: forwards control to another routine
; thumb at 0x020A2D70, 0x14 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r4, r5, r7, lr} ; 020A2D70 b3b5
	add.w    r0, r1, r0               ; 020A2D72 01eb0000
	b        .loc_020A341A            ; 020A2D76 50e3
	.word    0x03A00001          ; 020A2D78
	.word    0x13A00000          ; 020A2D7C
	.word    0xE8BD8008          ; 020A2D80


ScriptOp134ActorShow::
; General logic (not yet identified)
; arm at 0x020A2D84, 0x2C bytes
; calls: ScriptReadArg, ActorShow
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A2D84 38402de9
	bl       ScriptReadArg            ; 020A2D88 4de7ffeb
	mov      r5, r0                   ; 020A2D8C 0050a0e1
	bl       ScriptReadArg            ; 020A2D90 4be7ffeb
	mov      r4, r0                   ; 020A2D94 0040a0e1
	bl       ScriptReadArg            ; 020A2D98 49e7ffeb
	mov      r2, r0                   ; 020A2D9C 0020a0e1
	mov      r0, r5                   ; 020A2DA0 0500a0e1
	mov      r1, r4                   ; 020A2DA4 0410a0e1
	bl       ActorShow                ; 020A2DA8 7c2200eb
	pop      {r3, r4, r5, pc}         ; 020A2DAC 3880bde8


ScriptOp136::
; General logic (not yet identified)
; arm at 0x020A2DB0, 0x2C bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A2DB0 f0412de9
	bl       ScriptGetContext         ; 020A2DB4 51e7ffeb
	mov      r5, r0                   ; 020A2DB8 0050a0e1
	bl       ScriptReadArg            ; 020A2DBC 40e7ffeb
	mov      r6, r0                   ; 020A2DC0 0060a0e1
	bl       ScriptReadArg            ; 020A2DC4 3ee7ffeb
	mov      r7, r0                   ; 020A2DC8 0070a0e1
	add      r0, r5, r7, lsl #2       ; 020A2DCC 070185e0
	mvn      r1, #0                   ; 020A2DD0 0010e0e3
	str      r1, [r0, #0x78]          ; 020A2DD4 781080e5
	mov      r8, #0                   ; 020A2DD8 0080a0e3


Sub_020A2DDC::
; General logic (not yet identified)
; arm at 0x020A2DDC, 0x54 bytes
; calls: Sub_020AE36C, DigimonFindByUid, SpeciesGetInfo, Sub_020A2DDC
; called from 1 known site(s)
	.arm
	mov      r0, r8                   ; 020A2DDC 0800a0e1
	bl       Sub_020AE36C             ; 020A2DE0 612d00eb
	cmp      r1, #0                   ; 020A2DE4 000051e3
	cmpeq    r0, #0                   ; 020A2DE8 00005003
	beq      .loc_020A2E20            ; 020A2DEC 0b00000a
	bl       DigimonFindByUid         ; 020A2DF0 2d2c00eb
	mov      r4, r0                   ; 020A2DF4 0040a0e1
	ldrsh    r0, [r4, #0xc]           ; 020A2DF8 fc00d4e1
	bl       SpeciesGetInfo           ; 020A2DFC 752600eb
	ldr      r0, [r0]                 ; 020A2E00 000090e5
	ldrh     r0, [r0, #0x12]          ; 020A2E04 b201d0e1
	lsl      r0, r0, #0x18            ; 020A2E08 000ca0e1
	cmp      r6, r0, lsr #27          ; 020A2E0C a00d56e1
	ldrsheq  r1, [r4, #0xc]           ; 020A2E10 fc10d401
	addeq    r0, r5, r7, lsl #2       ; 020A2E14 07018500
	streq    r1, [r0, #0x78]          ; 020A2E18 78108005
	popeq    {r4, r5, r6, r7, r8, pc} ; 020A2E1C f081bd08
.loc_020A2E20:
	add      r8, r8, #1               ; 020A2E20 018088e2
	cmp      r8, #8                   ; 020A2E24 080058e3
	blt      Sub_020A2DDC             ; 020A2E28 ebffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 020A2E2C f081bde8


ScriptOp137NameSlot::
; General logic (not yet identified)
; arm at 0x020A2E30, 0x8C bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptSub_020AD9A4, MsgNameSlotPtr, Sub_020A51B8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020A2E30 f8432de9
	bl       ScriptGetContext         ; 020A2E34 31e7ffeb
	mov      sb, r0                   ; 020A2E38 0090a0e1
	bl       ScriptReadArg            ; 020A2E3C 20e7ffeb
	mov      r5, r0                   ; 020A2E40 0050a0e1
	bl       ScriptReadArg            ; 020A2E44 1ee7ffeb
	mov      r8, r0                   ; 020A2E48 0080a0e1
	bl       ScriptReadArg            ; 020A2E4C 1ce7ffeb
	mov      r4, r0                   ; 020A2E50 0040a0e1
	bl       ScriptReadArg            ; 020A2E54 1ae7ffeb
	mov      r7, r0                   ; 020A2E58 0070a0e1
	bl       ScriptSub_020AD9A4       ; 020A2E5C d02a00eb
	mov      r6, r0                   ; 020A2E60 0060a0e1
	cmp      r8, r6                   ; 020A2E64 060058e1
	strle    r5, [sb, #0x54]          ; 020A2E68 545089d5
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A2E6C f883bdd8
	mov      r0, r4                   ; 020A2E70 0400a0e1
	bl       MsgNameSlotPtr           ; 020A2E74 ca0800eb
	mov      r4, #3                   ; 020A2E78 0340a0e3
	mov      r3, r0                   ; 020A2E7C 0030a0e1
	mov      r5, #0                   ; 020A2E80 0050a0e3
	mov      r0, r6                   ; 020A2E84 0600a0e1
	mov      r2, r4                   ; 020A2E88 0420a0e1
	asr      r1, r6, #0x1f            ; 020A2E8C c61fa0e1
	str      r5, [sp]                 ; 020A2E90 00508de5
	bl       Sub_020A51B8             ; 020A2E94 c70800eb
	mov      r0, r7                   ; 020A2E98 0700a0e1
	bl       MsgNameSlotPtr           ; 020A2E9C c00800eb
	mov      r3, r0                   ; 020A2EA0 0030a0e1
	sub      r0, r8, r6               ; 020A2EA4 060048e0
	mov      r2, r4                   ; 020A2EA8 0420a0e1
	asr      r1, r0, #0x1f            ; 020A2EAC c01fa0e1
	str      r5, [sp]                 ; 020A2EB0 00508de5
	bl       Sub_020A51B8             ; 020A2EB4 bf0800eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A2EB8 f883bde8


ScriptOp138::
; General logic (not yet identified)
; arm at 0x020A2EBC, 0x8 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A2EBC 10402de9
	mov      r4, #0                   ; 020A2EC0 0040a0e3


Sub_020A2EC4::
; General logic (not yet identified)
; arm at 0x020A2EC4, 0x2C bytes
; calls: Sub_020AE36C, DigimonFindByUid, Thunk_020AE1F4, Sub_020A2EC4
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020A2EC4 0400a0e1
	bl       Sub_020AE36C             ; 020A2EC8 272d00eb
	cmp      r1, #0                   ; 020A2ECC 000051e3
	cmpeq    r0, #0                   ; 020A2ED0 00005003
	beq      .loc_020A2EE0            ; 020A2ED4 0100000a
	bl       DigimonFindByUid         ; 020A2ED8 f32b00eb
	bl       Thunk_020AE1F4           ; 020A2EDC c42c00eb
.loc_020A2EE0:
	add      r4, r4, #1               ; 020A2EE0 014084e2
	cmp      r4, #8                   ; 020A2EE4 080054e3
	blt      Sub_020A2EC4             ; 020A2EE8 f5ffffba
	pop      {r4, pc}                 ; 020A2EEC 1080bde8


ScriptOp139::
; General logic (not yet identified)
; arm at 0x020A2EF0, 0x24 bytes
; calls: Sub_020AD3BC, ScriptSub_020AD9BC, ScriptSub_020AD3E0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A2EF0 10402de9
	mov      r4, #0x14                ; 020A2EF4 1440a0e3
	mov      r0, r4                   ; 020A2EF8 0400a0e1
	bl       Sub_020AD3BC             ; 020A2EFC 2e2900eb
	bl       ScriptSub_020AD9BC       ; 020A2F00 ad2a00eb
	mov      r0, r4                   ; 020A2F04 0400a0e1
	mov      r1, #0                   ; 020A2F08 0010a0e3
	bl       ScriptSub_020AD3E0       ; 020A2F0C 332900eb
	pop      {r4, pc}                 ; 020A2F10 1080bde8


ScriptOp140SpawnTask::
; General logic (not yet identified)
; arm at 0x020A2F14, 0x90 bytes
; calls: ScriptGetContext, ObjDestroy, TaskCreate, Sub_0209CB28, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A2F14 38402de9
	bl       ScriptGetContext         ; 020A2F18 f8e6ffeb
	mov      r5, r0                   ; 020A2F1C 0050a0e1
	ldr      r0, [r5, #0xa4]          ; 020A2F20 a40095e5
	mvn      r4, #0                   ; 020A2F24 0040e0e3
	cmp      r0, r4                   ; 020A2F28 040050e1
	beq      .loc_020A2F38            ; 020A2F2C 0100000a
	bl       ObjDestroy               ; 020A2F30 9b87ffeb
	str      r4, [r5, #0xa4]          ; 020A2F34 a44085e5
.loc_020A2F38:
	ldrh     r1, [r5, #0x18]          ; 020A2F38 b811d5e1
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 020A2F3C 4c009fe5
	add      r1, r1, #1               ; 020A2F40 011081e2
	lsl      r1, r1, #0x10            ; 020A2F44 0118a0e1
	lsr      r1, r1, #0x10            ; 020A2F48 2118a0e1
	bl       TaskCreate               ; 020A2F4C 3658ffeb
	; func pointer
	ldr      r3, [pc, #0x3c]          ; 020A2F50 3c309fe5
	mov      r1, #0                   ; 020A2F54 0010a0e3
	ldr      r2, [pc, #0x38]          ; 020A2F58 38209fe5
	str      r3, [r0, #0x10]          ; 020A2F5C 103080e5
	str      r2, [r0, #0x1c]          ; 020A2F60 1c2080e5
	str      r1, [r0, #0x20]          ; 020A2F64 201080e5
	sub      r1, r1, #1               ; 020A2F68 011041e2
	str      r1, [r0, #0x24]          ; 020A2F6C 241080e5
	ldr      r3, [r0, #0x14]          ; 020A2F70 143090e5
	ldr      r2, [pc, #0x20]          ; 020A2F74 20209fe5
	; ptr 0x020A31C0
	ldr      r0, [pc, #0x20]          ; 020A2F78 20009fe5
	mov      r1, #1                   ; 020A2F7C 0110a0e3
	str      r3, [r2, #0x18]          ; 020A2F80 183082e5
	bl       Sub_0209CB28             ; 020A2F84 e7e6ffeb
	bl       ScriptClearRunFlag       ; 020A2F88 e0e6ffeb
	pop      {r3, r4, r5, pc}         ; 020A2F8C 3880bde8
	; func pointer -> Sub_020A2FA4
	.word    0x020A2FA4          ; 020A2F90
	; func pointer -> Sub_020A317C
	.word    0x020A317C          ; 020A2F94
	.word    0x51555043          ; 020A2F98
	.word    0x022328F0          ; 020A2F9C
	.word    0x020A31C0          ; 020A2FA0


Sub_020A2FA4::
; General logic (not yet identified)
; arm at 0x020A2FA4, 0xF4 bytes
; calls: TaskGetCurrent, HeapAlloc, AllocCountInc, Sub_020AAE84, ScreenEffectStart, ScreenEffectIsIdle, Sub_020AB088, Sub_020A1EE0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A2FA4 70402de9
	mov      r5, #0                   ; 020A2FA8 0050a0e3
	bl       TaskGetCurrent           ; 020A2FAC 6358ffeb
	mov      r4, r0                   ; 020A2FB0 0040a0e1
	ldr      r1, [r4, #0x24]          ; 020A2FB4 241094e5
	mvn      r0, #0                   ; 020A2FB8 0000e0e3
	cmp      r1, r0                   ; 020A2FBC 000051e1
	strne    r1, [r4, #0x20]          ; 020A2FC0 20108415
	strne    r0, [r4, #0x24]          ; 020A2FC4 24008415
	ldr      r1, [r4, #0x20]          ; 020A2FC8 201094e5
	cmp      r1, #0xc8                ; 020A2FCC c80051e3
	bgt      .loc_020A3000            ; 020A2FD0 0a0000ca
	bge      .loc_020A3108            ; 020A2FD4 4b0000aa
	cmp      r1, #2                   ; 020A2FD8 020051e3
	popgt    {r4, r5, r6, pc}         ; 020A2FDC 7080bdc8
	cmp      r1, #0                   ; 020A2FE0 000051e3
	poplt    {r4, r5, r6, pc}         ; 020A2FE4 7080bdb8
	beq      .loc_020A3020            ; 020A2FE8 0c00000a
	cmp      r1, #1                   ; 020A2FEC 010051e3
	beq      .loc_020A3074            ; 020A2FF0 1f00000a
	cmp      r1, #2                   ; 020A2FF4 020051e3
	beq      .loc_020A30DC            ; 020A2FF8 3700000a
	pop      {r4, r5, r6, pc}         ; 020A2FFC 7080bde8
.loc_020A3000:
	cmp      r1, #0xc9                ; 020A3000 c90051e3
	bgt      .loc_020A3010            ; 020A3004 010000ca
	beq      .loc_020A314C            ; 020A3008 4f00000a
	pop      {r4, r5, r6, pc}         ; 020A300C 7080bde8
.loc_020A3010:
	ldr      r0, [pc, #0x158]         ; 020A3010 58019fe5
	cmp      r1, r0                   ; 020A3014 000051e1
	beq      .loc_020A3164            ; 020A3018 5100000a
	pop      {r4, r5, r6, pc}         ; 020A301C 7080bde8
.loc_020A3020:
	ldr      r0, [pc, #0x14c]         ; 020A3020 4c019fe5
	ldr      r1, [pc, #0x14c]         ; 020A3024 4c119fe5
	ldr      r0, [r0]                 ; 020A3028 000090e5
	mov      r2, #4                   ; 020A302C 0420a0e3
	bl       HeapAlloc                ; 020A3030 a515feeb
	movs     r6, r0                   ; 020A3034 0060b0e1
	beq      .loc_020A3040            ; 020A3038 0000000a
	bl       AllocCountInc            ; 020A303C 355cffeb
.loc_020A3040:
	mov      r0, r5                   ; 020A3040 0500a0e1
	mov      r1, r6                   ; 020A3044 0610a0e1
	str      r6, [r4, #0x28]          ; 020A3048 286084e5
	bl       Sub_020AAE84             ; 020A304C 8c1f00eb
	mov      r0, r5                   ; 020A3050 0500a0e1
	mov      r2, r5                   ; 020A3054 0520a0e1
	mov      r1, #1                   ; 020A3058 0110a0e3
	mov      r3, #0x3c                ; 020A305C 3c30a0e3
	bl       ScreenEffectStart        ; 020A3060 e159ffeb
	ldr      r0, [r4, #0x20]          ; 020A3064 200094e5
	add      r0, r0, #1               ; 020A3068 010080e2
	str      r0, [r4, #0x24]          ; 020A306C 240084e5
	pop      {r4, r5, r6, pc}         ; 020A3070 7080bde8
.loc_020A3074:
	mov      r0, r5                   ; 020A3074 0500a0e1
	bl       ScreenEffectIsIdle       ; 020A3078 285affeb
	cmp      r0, #0                   ; 020A307C 000050e3
	popeq    {r4, r5, r6, pc}         ; 020A3080 7080bd08
	mov      r0, r5                   ; 020A3084 0500a0e1
	bl       Sub_020AB088             ; 020A3088 fe1f00eb
	mov      r0, r5                   ; 020A308C 0500a0e1
	bl       Sub_020A1EE0             ; 020A3090 92fbffeb
	mov      r6, #8                   ; 020A3094 0860a0e3


Sub_020A3098::
; General logic (not yet identified)
; arm at 0x020A3098, 0xE4 bytes
; calls: ActorExists, Sub_020AB2C0, Sub_020A3098, Sub_020AAD7C, Sub_020AAE68, Display_02083B54, Sub_0208AA18, Display_020CDF18 ...
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 020A3098 0500a0e1
	mov      r1, r6                   ; 020A309C 0610a0e1
	bl       ActorExists              ; 020A30A0 a62000eb
	cmp      r0, #0                   ; 020A30A4 000050e3
	beq      .loc_020A30B8            ; 020A30A8 0200000a
	mov      r0, r5                   ; 020A30AC 0500a0e1
	mov      r1, r6                   ; 020A30B0 0610a0e1
	bl       Sub_020AB2C0             ; 020A30B4 812000eb
.loc_020A30B8:
	add      r6, r6, #1               ; 020A30B8 016086e2
	cmp      r6, #0x1b                ; 020A30BC 1b0056e3
	ble      Sub_020A3098             ; 020A30C0 f4ffffda
	mov      r0, #0                   ; 020A30C4 0000a0e3
	bl       Sub_020AAD7C             ; 020A30C8 2b1f00eb
	ldr      r0, [r4, #0x20]          ; 020A30CC 200094e5
	add      r0, r0, #1               ; 020A30D0 010080e2
	str      r0, [r4, #0x24]          ; 020A30D4 240084e5
	pop      {r4, r5, r6, pc}         ; 020A30D8 7080bde8
.loc_020A30DC:
	mov      r0, r5                   ; 020A30DC 0500a0e1
	bl       Sub_020AAE68             ; 020A30E0 601f00eb
	cmp      r0, #0                   ; 020A30E4 000050e3
	popeq    {r4, r5, r6, pc}         ; 020A30E8 7080bd08
	bl       Display_02083B54         ; 020A30EC 9882ffeb
	mov      r0, r5                   ; 020A30F0 0500a0e1
	bl       Sub_0208AA18             ; 020A30F4 479effeb
	bl       Display_020CDF18         ; 020A30F8 86ab00eb
	mov      r0, #0xc8                ; 020A30FC c800a0e3
	str      r0, [r4, #0x24]          ; 020A3100 240084e5
	pop      {r4, r5, r6, pc}         ; 020A3104 7080bde8
.loc_020A3108:
	bl       Thunk_020CDF58           ; 020A3108 92ab00eb
	cmp      r0, #0                   ; 020A310C 000050e3
	popne    {r4, r5, r6, pc}         ; 020A3110 7080bd18
	mov      r0, #2                   ; 020A3114 0200a0e3
	bl       ModeChange               ; 020A3118 7b82ffeb
	ldr      r1, [r4, #0x28]          ; 020A311C 281094e5
	mov      r0, r5                   ; 020A3120 0500a0e1
	bl       CacheMpu_020AAF10        ; 020A3124 791f00eb
	mov      r0, r5                   ; 020A3128 0500a0e1
	mov      r1, r5                   ; 020A312C 0510a0e1
	mov      r2, r5                   ; 020A3130 0520a0e1
	mov      r3, #0x3c                ; 020A3134 3c30a0e3
	bl       ScreenEffectStart        ; 020A3138 ab59ffeb
	ldr      r0, [r4, #0x20]          ; 020A313C 200094e5
	add      r0, r0, #1               ; 020A3140 010080e2
	str      r0, [r4, #0x24]          ; 020A3144 240084e5
	pop      {r4, r5, r6, pc}         ; 020A3148 7080bde8
.loc_020A314C:
	mov      r0, #0                   ; 020A314C 0000a0e3
	bl       ScreenEffectIsIdle       ; 020A3150 f259ffeb
	cmp      r0, #0                   ; 020A3154 000050e3
	ldrne    r0, [pc, #0x10]          ; 020A3158 10009f15
	strne    r0, [r4, #0x24]          ; 020A315C 24008415
	pop      {r4, r5, r6, pc}         ; 020A3160 7080bde8
.loc_020A3164:
	mov      r0, r4                   ; 020A3164 0400a0e1
	bl       Sub_02079118             ; 020A3168 ea57ffeb
	pop      {r4, r5, r6, pc}         ; 020A316C 7080bde8
	.word    0x00002710          ; 020A3170
	.word    0x02173614          ; 020A3174
	.word    0x00001164          ; 020A3178


Sub_020A317C::
; General logic (not yet identified)
; arm at 0x020A317C, 0x60 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A317C 10402de9
	bl       TaskGetCurrent           ; 020A3180 ee57ffeb
	ldr      r4, [r0, #0x28]          ; 020A3184 284090e5
	cmp      r4, #0                   ; 020A3188 000054e3
	beq      .loc_020A31A8            ; 020A318C 0500000a
	beq      .loc_020A3198            ; 020A3190 0000000a
	bl       AllocCountDec            ; 020A3194 e55bffeb
.loc_020A3198:
	ldr      r0, [pc, #0x18]          ; 020A3198 18009fe5
	mov      r1, r4                   ; 020A319C 0410a0e1
	ldr      r0, [r0]                 ; 020A31A0 000090e5
	bl       HeapFree                 ; 020A31A4 5415feeb
.loc_020A31A8:
	ldr      r0, [pc, #0xc]           ; 020A31A8 0c009fe5
	mov      r1, #0                   ; 020A31AC 0010a0e3
	str      r1, [r0, #0x18]          ; 020A31B0 181080e5
	pop      {r4, pc}                 ; 020A31B4 1080bde8
	.word    0x02173614          ; 020A31B8
	.word    0x022328F0          ; 020A31BC
	.word    0xE59F0010          ; 020A31C0
	.word    0xE5900018          ; 020A31C4
	.word    0xE3500000          ; 020A31C8
	.word    0x03A00001          ; 020A31CC
	.word    0x13A00000          ; 020A31D0
	.word    0xE12FFF1E          ; 020A31D4
	.word    0x022328F0          ; 020A31D8


ScriptOp141::
; General logic (not yet identified)
; arm at 0x020A31DC, 0x58 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_020AD3BC, DexSetScanRate
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A31DC f8402de9
	bl       ScriptGetContext         ; 020A31E0 46e6ffeb
	mov      r7, r0                   ; 020A31E4 0070a0e1
	bl       ScriptReadArg            ; 020A31E8 35e6ffeb
	mov      r6, r0                   ; 020A31EC 0060a0e1
	bl       ScriptReadArg            ; 020A31F0 33e6ffeb
	mov      r5, r0                   ; 020A31F4 0050a0e1
	bl       ScriptReadArg            ; 020A31F8 31e6ffeb
	mov      r4, r0                   ; 020A31FC 0040a0e1
	mov      r0, r5                   ; 020A3200 0500a0e1
	bl       Sub_020AD3BC             ; 020A3204 6c2800eb
	cmp      r0, r4                   ; 020A3208 040050e1
	strlt    r6, [r7, #0x54]          ; 020A320C 546087b5
	.thumb
	strh     r0, [r7, #6]             ; 020A3210 f880
	pop.w    {r4, lr}                 ; 020A3212 bde81040
	.byte    0x2D                ; 020A3216
	.byte    0xE9                ; 020A3217
	.arm
	bl       ScriptReadArg            ; 020A3218 29e6ffeb
	mov      r4, r0                   ; 020A321C 0040a0e1
	bl       ScriptReadArg            ; 020A3220 27e6ffeb
	mov      r1, r0                   ; 020A3224 0010a0e1
	mov      r0, r4                   ; 020A3228 0400a0e1
	bl       DexSetScanRate           ; 020A322C 482d00eb
	pop      {r4, pc}                 ; 020A3230 1080bde8


ScriptOp143GiveDigimon::
; script op 143 give_digimon(species_id, level): creates the Digimon with
; party_create_digimon using the species' stored scan rate and stores the new
; uid in the script result registers (0x022328F0+0x20 / +0x24).  Used by the
; Farm Island friends (ToyAgumon/Kudamon/Palmon or Dorumon/Falcomon...), the
; partner scripts and the debug scripts.
; arm at 0x020A3234, 0x40 bytes
; calls: ScriptReadArg, DexGetScanRate, PartyCreateDigimon
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A3234 38402de9
	bl       ScriptReadArg            ; 020A3238 21e6ffeb
	mov      r5, r0                   ; 020A323C 0050a0e1
	bl       ScriptReadArg            ; 020A3240 1fe6ffeb
	mov      r4, r0                   ; 020A3244 0040a0e1
	mov      r0, r5                   ; 020A3248 0500a0e1
	bl       DexGetScanRate           ; 020A324C 2d2d00eb
	mov      r1, r0                   ; 020A3250 0010a0e1
	mov      r0, r5                   ; 020A3254 0500a0e1
	mov      r2, r4                   ; 020A3258 0420a0e1
	bl       PartyCreateDigimon       ; 020A325C 292b00eb
	ldr      r2, [pc, #8]             ; 020A3260 08209fe5
	str      r0, [r2, #0x20]          ; 020A3264 200082e5
	str      r1, [r2, #0x24]          ; 020A3268 241082e5
	pop      {r3, r4, r5, pc}         ; 020A326C 3880bde8
	.word    0x022328F0          ; 020A3270


Sub_020A3274::
; Leaf function (calls nothing)
; arm at 0x020A3274, 0x10 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A3274 38402de9
	mov      r5, #0                   ; 020A3278 0050a0e3
	mov      r4, r5                   ; 020A327C 0540a0e1
	b        .loc_020A32B8            ; 020A3280 0c0000ea


Sub_020A3284::
; General logic (not yet identified)
; arm at 0x020A3284, 0x88 bytes
; calls: Sub_020AE36C, Sub_020AE270, Sub_020A3284
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020A3284 0400a0e1
	bl       Sub_020AE36C             ; 020A3288 372c00eb
	cmp      r1, #0                   ; 020A328C 000051e3
	cmpeq    r0, #0                   ; 020A3290 00005003
	bne      .loc_020A32B0            ; 020A3294 0500001a
	ldr      r2, [pc, #0x68]          ; 020A3298 68209fe5
	mov      r0, r4                   ; 020A329C 0400a0e1
	ldr      r1, [r2, #0x20]          ; 020A32A0 201092e5
	ldr      r2, [r2, #0x24]          ; 020A32A4 242092e5
	bl       Sub_020AE270             ; 020A32A8 f02b00eb
	pop      {r3, r4, r5, pc}         ; 020A32AC 3880bde8
.loc_020A32B0:
	add      r5, r5, #1               ; 020A32B0 015085e2
	add      r4, r4, #1               ; 020A32B4 014084e2
.loc_020A32B8:
	cmp      r4, #5                   ; 020A32B8 050054e3
	bge      .loc_020A32C8            ; 020A32BC 010000aa
	cmp      r5, #3                   ; 020A32C0 030055e3
	blt      Sub_020A3284             ; 020A32C4 eeffffba
.loc_020A32C8:
	mov      r4, #5                   ; 020A32C8 0540a0e3
	mov      r0, r4                   ; 020A32CC 0400a0e1
	bl       Sub_020AE36C             ; 020A32D0 252c00eb
	cmp      r1, #0                   ; 020A32D4 000051e3
	cmpeq    r0, #0                   ; 020A32D8 00005003
	bne      .loc_020A32F8            ; 020A32DC 0500001a
	ldr      r2, [pc, #0x20]          ; 020A32E0 20209fe5
	mov      r0, r4                   ; 020A32E4 0400a0e1
	ldr      r1, [r2, #0x20]          ; 020A32E8 201092e5
	ldr      r2, [r2, #0x24]          ; 020A32EC 242092e5
	bl       Sub_020AE270             ; 020A32F0 de2b00eb
	pop      {r3, r4, r5, pc}         ; 020A32F4 3880bde8
.loc_020A32F8:
	add      r4, r4, #1               ; 020A32F8 014084e2
	.thumb
.loc_020A32FC:
	movs     r0, r1                   ; 020A32FC 0800
	b        .loc_020A39AA            ; 020A32FE 54e3
	.word    0xBAFFFFF1          ; 020A3300
	.word    0xE8BD8038          ; 020A3304
	.word    0x022328F0          ; 020A3308


ScriptOp144::
; General logic (not yet identified)
; arm at 0x020A330C, 0x58 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020A330C 18402de9
	sub      sp, sp, #0xc             ; 020A3310 0cd04de2
	bl       ScriptReadArg            ; 020A3314 eae5ffeb
	mov      r4, r0                   ; 020A3318 0040a0e1
	bl       ScriptGetContext         ; 020A331C f7e5ffeb
	; func pointer
	ldr      r3, [pc, #0x30]          ; 020A3320 30309fe5
	mov      r1, r0                   ; 020A3324 0010a0e1
	mov      r0, #1                   ; 020A3328 0100a0e3
	; func pointer
	ldr      r2, [pc, #0x28]          ; 020A332C 28209fe5
	str      r3, [sp]                 ; 020A3330 00308de5
	str      r2, [sp, #4]             ; 020A3334 04208de5
	ldr      r2, [pc, #0x20]          ; 020A3338 20209fe5
	mov      r3, r0                   ; 020A333C 0030a0e1
	str      r0, [sp, #8]             ; 020A3340 08008de5
	bl       ScriptSub_020A3658       ; 020A3344 c30000eb
	str      r4, [r0, #0x50]          ; 020A3348 504080e5
	bl       ScriptClearRunFlag       ; 020A334C efe5ffeb
	add      sp, sp, #0xc             ; 020A3350 0cd08de2
	pop      {r3, r4, pc}             ; 020A3354 1880bde8
	; func pointer -> Sub_020A3364
	.word    0x020A3364          ; 020A3358
	; func pointer -> Sub_020A349C
	.word    0x020A349C          ; 020A335C
	.word    0x444D4E4D          ; 020A3360


Sub_020A3364::
; Contains a loop
; arm at 0x020A3364, 0x138 bytes
; calls: Sub_020A3640, HeapAlloc, AllocCountInc, Sub_0207F640, MiCpuCopy8, DigimonFindByUid, SpeciesGetInfo, MiCpuFill8 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A3364 70402de9
	sub      sp, sp, #0xd0            ; 020A3368 d0d04de2
	mov      r0, #1                   ; 020A336C 0100a0e3
	bl       Sub_020A3640             ; 020A3370 b20000eb
	ldr      r1, [pc, #0x118]         ; 020A3374 18119fe5
	mov      r4, r0                   ; 020A3378 0040a0e1
	ldr      r0, [r1]                 ; 020A337C 000091e5
	mov      r1, #0x60                ; 020A3380 6010a0e3
	mov      r2, #4                   ; 020A3384 0420a0e3
	bl       HeapAlloc                ; 020A3388 cf14feeb
	movs     r5, r0                   ; 020A338C 0050b0e1
	beq      .loc_020A3398            ; 020A3390 0000000a
	bl       AllocCountInc            ; 020A3394 5f5bffeb
.loc_020A3398:
	str      r5, [r4, #0x54]          ; 020A3398 545084e5
	mov      r0, #0                   ; 020A339C 0000a0e3
	mov      r1, #0xd0                ; 020A33A0 d010a0e3
	bl       Sub_0207F640             ; 020A33A4 a570ffeb
	ldr      r1, [r4, #0x54]          ; 020A33A8 541094e5
	mov      r2, #0x60                ; 020A33AC 6020a0e3
	bl       MiCpuCopy8               ; 020A33B0 5293fdeb
	ldr      r1, [pc, #0xdc]          ; 020A33B4 dc109fe5
	ldr      r0, [r1, #0x20]          ; 020A33B8 200091e5
	ldr      r1, [r1, #0x24]          ; 020A33BC 241091e5
	bl       DigimonFindByUid         ; 020A33C0 b92a00eb
	mov      r4, r0                   ; 020A33C4 0040a0e1
	ldr      r0, [r4, #0x24]          ; 020A33C8 240094e5
	tst      r0, #1                   ; 020A33CC 010010e3
	beq      .loc_020A33DC            ; 020A33D0 0100000a
	bl       #0x223f548               ; 020A33D4 5b7006eb
	b        .loc_020A33E0            ; 020A33D8 000000ea
.loc_020A33DC:
	ldrsh    r0, [r4, #0xc]           ; 020A33DC fc00d4e1
.loc_020A33E0:
	bl       SpeciesGetInfo           ; 020A33E0 fc2400eb
	mov      r6, #0                   ; 020A33E4 0060a0e3
	mov      r5, r0                   ; 020A33E8 0050a0e1
	mov      r1, r6                   ; 020A33EC 0610a0e1
	add      r0, r4, #0xe             ; 020A33F0 0e0084e2
	mov      r2, #0x12                ; 020A33F4 1220a0e3
	bl       MiCpuFill8               ; 020A33F8 e292fdeb
	mov      r0, #0xd                 ; 020A33FC 0d00a0e3
	mov      r2, #1                   ; 020A3400 0120a0e3
	mov      r1, #8                   ; 020A3404 0810a0e3
	str      r6, [sp, #0x60]          ; 020A3408 60608de5
	str      r6, [sp, #0x64]          ; 020A340C 64608de5
	str      r2, [sp, #0x68]          ; 020A3410 68208de5
	str      r1, [sp, #0x6c]          ; 020A3414 6c108de5
	strh     r6, [sp, #0x94]          ; 020A3418 b469cde1
	str      r0, [sp, #0x70]          ; 020A341C 70008de5
	str      r0, [sp, #0x74]          ; 020A3420 74008de5
	ldr      r0, [r5, #4]             ; 020A3424 040095e5
	ldrsh    r0, [r0, #0xe]           ; 020A3428 fe00d0e1
	bl       MsgGetStringBank7        ; 020A342C 108c01eb
	mov      r6, #9                   ; 020A3430 0960a0e3
	add      r1, sp, #0x78            ; 020A3434 78108de2
	mov      r2, r6                   ; 020A3438 0620a0e1
	bl       MsgExpandEscapes         ; 020A343C 3f0500eb
	ldr      r0, [r5, #4]             ; 020A3440 040095e5
	ldrsh    r0, [r0, #0xe]           ; 020A3444 fe00d0e1
	bl       MsgGetStringBank7        ; 020A3448 098c01eb
	add      r1, sp, #0xb0            ; 020A344C b0108de2
	mov      r2, r6                   ; 020A3450 0620a0e1
	bl       MsgExpandEscapes         ; 020A3454 390500eb
	add      r0, r4, #0xe             ; 020A3458 0e0084e2
	sub      lr, sp, #0x10            ; 020A345C 10e04de2
	add      ip, sp, #0x60            ; 020A3460 60c08de2
	mov      r5, lr                   ; 020A3464 0e50a0e1
	str      r0, [sp, #0xcc]          ; 020A3468 cc008de5
	mov      r4, #7                   ; 020A346C 0740a0e3
.loc_020A3470:
	ldm      ip!, {r0, r1, r2, r3}    ; 020A3470 0f00bce8
	stm      r5!, {r0, r1, r2, r3}    ; 020A3474 0f00a5e8
	subs     r4, r4, #1               ; 020A3478 014054e2
	bne      .loc_020A3470            ; 020A347C fbffff1a
	ldm      lr, {r0, r1, r2, r3}     ; 020A3480 0f009ee8
	bl       Sub_020B6F9C             ; 020A3484 c44e00eb
	bl       Sub_020B6F64             ; 020A3488 b54e00eb
	add      sp, sp, #0xd0            ; 020A348C d0d08de2
	pop      {r4, r5, r6, pc}         ; 020A3490 7080bde8
	.word    0x02173614          ; 020A3494
	.word    0x022328F0          ; 020A3498


Sub_020A349C::
; General logic (not yet identified)
; arm at 0x020A349C, 0x94 bytes
; calls: Sub_020B7084, Sub_020A3640, DigimonFindByUid, MsgNameSlotPtr, MsgExpandEscapes, Sub_0207F60C, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A349C 38402de9
	bl       Sub_020B7084             ; 020A34A0 f74e00eb
	cmp      r0, #0                   ; 020A34A4 000050e3
	beq      .loc_020A3520            ; 020A34A8 1c00000a
	mov      r0, #1                   ; 020A34AC 0100a0e3
	bl       Sub_020A3640             ; 020A34B0 620000eb
	ldr      r1, [pc, #0x6c]          ; 020A34B4 6c109fe5
	mov      r5, r0                   ; 020A34B8 0050a0e1
	ldr      r0, [r1, #0x20]          ; 020A34BC 200091e5
	ldr      r1, [r1, #0x24]          ; 020A34C0 241091e5
	bl       DigimonFindByUid         ; 020A34C4 782a00eb
	mov      r4, r0                   ; 020A34C8 0040a0e1
	ldr      r0, [r5, #0x50]          ; 020A34CC 500095e5
	bl       MsgNameSlotPtr           ; 020A34D0 330700eb
	mov      r1, r0                   ; 020A34D4 0010a0e1
	add      r0, r4, #0xe             ; 020A34D8 0e0084e2
	mov      r2, #0xd                 ; 020A34DC 0d20a0e3
	bl       MsgExpandEscapes         ; 020A34E0 160500eb
	mov      r0, #0                   ; 020A34E4 0000a0e3
	mov      r1, #0xd0                ; 020A34E8 d010a0e3
	mov      r2, #0x30                ; 020A34EC 3020a0e3
	ldr      r3, [r5, #0x54]          ; 020A34F0 543095e5
	bl       Sub_0207F60C             ; 020A34F4 4470ffeb
	ldr      r4, [r5, #0x54]          ; 020A34F8 544095e5
	cmp      r4, #0                   ; 020A34FC 000054e3
	beq      .loc_020A3508            ; 020A3500 0000000a
	bl       AllocCountDec            ; 020A3504 095bffeb
.loc_020A3508:
	ldr      r0, [pc, #0x1c]          ; 020A3508 1c009fe5
	mov      r1, r4                   ; 020A350C 0410a0e1
	ldr      r0, [r0]                 ; 020A3510 000090e5
	bl       HeapFree                 ; 020A3514 7814feeb
	mov      r0, #1                   ; 020A3518 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020A351C 3880bde8
.loc_020A3520:
	mov      r0, #0                   ; 020A3520 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020A3524 3880bde8
	.word    0x022328F0          ; 020A3528
	.word    0x02173614          ; 020A352C


ScriptOp181::
; General logic (not yet identified)
; arm at 0x020A3530, 0x58 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020A3530 18402de9
	sub      sp, sp, #0xc             ; 020A3534 0cd04de2
	bl       ScriptReadArg            ; 020A3538 61e5ffeb
	mov      r4, r0                   ; 020A353C 0040a0e1
	bl       ScriptGetContext         ; 020A3540 6ee5ffeb
	; func pointer
	ldr      r3, [pc, #0x30]          ; 020A3544 30309fe5
	mov      r1, r0                   ; 020A3548 0010a0e1
	mov      r0, #1                   ; 020A354C 0100a0e3
	; func pointer
	ldr      r2, [pc, #0x28]          ; 020A3550 28209fe5
	str      r3, [sp]                 ; 020A3554 00308de5
	str      r2, [sp, #4]             ; 020A3558 04208de5
	ldr      r2, [pc, #0x20]          ; 020A355C 20209fe5
	mov      r3, r0                   ; 020A3560 0030a0e1
	str      r0, [sp, #8]             ; 020A3564 08008de5
	bl       ScriptSub_020A3658       ; 020A3568 3a0000eb
	str      r4, [r0, #0x50]          ; 020A356C 504080e5
	bl       ScriptClearRunFlag       ; 020A3570 66e5ffeb
	add      sp, sp, #0xc             ; 020A3574 0cd08de2
	pop      {r3, r4, pc}             ; 020A3578 1880bde8
	; func pointer -> Sub_020A3588
	.word    0x020A3588          ; 020A357C
	; func pointer -> Sub_020A35FC
	.word    0x020A35FC          ; 020A3580
	.word    0x444D4E4D          ; 020A3584


Sub_020A3588::
; General logic (not yet identified)
; arm at 0x020A3588, 0x74 bytes
; calls: Sub_020A3640, Sub_020AF3FC, Sub_020AF3C4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A3588 10402de9
	sub      sp, sp, #0x58            ; 020A358C 58d04de2
	mov      r0, #1                   ; 020A3590 0100a0e3
	bl       Sub_020A3640             ; 020A3594 290000eb
	mov      r2, #0                   ; 020A3598 0020a0e3
	mov      r1, #0xd                 ; 020A359C 0d10a0e3
	add      r0, r0, #0x54            ; 020A35A0 540080e2
	sub      r4, sp, #0x10            ; 020A35A4 10404de2
	add      ip, sp, #0x24            ; 020A35A8 24c08de2
	str      r2, [sp, #0x24]          ; 020A35AC 24208de5
	str      r2, [sp, #0x28]          ; 020A35B0 28208de5
	str      r2, [sp, #0x2c]          ; 020A35B4 2c208de5
	str      r1, [sp, #0x30]          ; 020A35B8 30108de5
	str      r1, [sp, #0x34]          ; 020A35BC 34108de5
	str      r0, [sp, #0x54]          ; 020A35C0 54008de5
	ldm      ip!, {r0, r1, r2, r3}    ; 020A35C4 0f00bce8
	mov      lr, r4                   ; 020A35C8 04e0a0e1
	stm      lr!, {r0, r1, r2, r3}    ; 020A35CC 0f00aee8
	ldm      ip!, {r0, r1, r2, r3}    ; 020A35D0 0f00bce8
	stm      lr!, {r0, r1, r2, r3}    ; 020A35D4 0f00aee8
	ldm      ip!, {r0, r1, r2, r3}    ; 020A35D8 0f00bce8
	stm      lr!, {r0, r1, r2, r3}    ; 020A35DC 0f00aee8
	ldr      ip, [ip]                 ; 020A35E0 00c09ce5
	str      ip, [lr]                 ; 020A35E4 00c08ee5
	ldm      r4, {r0, r1, r2, r3}     ; 020A35E8 0f0094e8
	bl       Sub_020AF3FC             ; 020A35EC 822f00eb
	bl       Sub_020AF3C4             ; 020A35F0 732f00eb
	add      sp, sp, #0x58            ; 020A35F4 58d08de2
	pop      {r4, pc}                 ; 020A35F8 1080bde8


Sub_020A35FC::
; General logic (not yet identified)
; arm at 0x020A35FC, 0x44 bytes
; calls: Sub_020AF478, ScriptGetContext, Sub_020A3640
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A35FC 38402de9
	bl       Sub_020AF478             ; 020A3600 9c2f00eb
	cmp      r0, #0                   ; 020A3604 000050e3
	moveq    r0, #0                   ; 020A3608 0000a003
	popeq    {r3, r4, r5, pc}         ; 020A360C 3880bd08
	bl       ScriptGetContext         ; 020A3610 3ae5ffeb
	mov      r4, #1                   ; 020A3614 0140a0e3
	mov      r5, r0                   ; 020A3618 0050a0e1
	mov      r0, r4                   ; 020A361C 0400a0e1
	bl       Sub_020A3640             ; 020A3620 060000eb
	ldr      r1, [r0, #0x54]          ; 020A3624 541090e5
	ldr      r0, [r0, #0x50]          ; 020A3628 500090e5
	add      r2, r1, #1               ; 020A362C 012081e2
	add      r1, r5, r0, lsl #2       ; 020A3630 001185e0
	mov      r0, r4                   ; 020A3634 0400a0e1
	str      r2, [r1, #0x78]          ; 020A3638 782081e5
	pop      {r3, r4, r5, pc}         ; 020A363C 3880bde8


Sub_020A3640::
; Leaf function (calls nothing)
; arm at 0x020A3640, 0x18 bytes
; called from 12 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 020A3640 08109fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 020A3644 08c09fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020A3648 000191e7
	bx       ip                       ; 020A364C 1cff2fe1
	.word    0x02232908          ; 020A3650
	; func pointer -> TaskFindById
	.word    0x0207915C          ; 020A3654


ScriptSub_020A3658::
; General logic (not yet identified)
; arm at 0x020A3658, 0xC8 bytes
; calls: ObjDestroy, TaskCreate, Sub_0209CB28
; called from 13 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A3658 f0412de9
	mov      r8, r1                   ; 020A365C 0180a0e1
	mov      r7, r0                   ; 020A3660 0070a0e1
	ldr      r0, [r8, #0xa4]          ; 020A3664 a40098e5
	mvn      r4, #0                   ; 020A3668 0040e0e3
	mov      r6, r2                   ; 020A366C 0260a0e1
	mov      r5, r3                   ; 020A3670 0350a0e1
	cmp      r0, r4                   ; 020A3674 040050e1
	beq      .loc_020A3684            ; 020A3678 0100000a
	bl       ObjDestroy               ; 020A367C c885ffeb
	str      r4, [r8, #0xa4]          ; 020A3680 a44088e5
.loc_020A3684:
	ldrh     r1, [r8, #0x18]          ; 020A3684 b811d8e1
	; func pointer
	ldr      r0, [pc, #0x7c]          ; 020A3688 7c009fe5
	add      r1, r1, #1               ; 020A368C 011081e2
	lsl      r1, r1, #0x10            ; 020A3690 0118a0e1
	lsr      r1, r1, #0x10            ; 020A3694 2118a0e1
	bl       TaskCreate               ; 020A3698 6356ffeb
	mov      r4, r0                   ; 020A369C 0040a0e1
	; func pointer
	ldr      r1, [pc, #0x68]          ; 020A36A0 68109fe5
	mov      r0, #0                   ; 020A36A4 0000a0e3
	str      r1, [r4, #0x10]          ; 020A36A8 101084e5
	strh     r7, [r4, #0x2c]          ; 020A36AC bc72c4e1
	str      r5, [r4, #0x28]          ; 020A36B0 285084e5
	str      r6, [r4, #0x1c]          ; 020A36B4 1c6084e5
	str      r0, [r4, #0x20]          ; 020A36B8 200084e5
	sub      r1, r0, #1               ; 020A36BC 011040e2
	str      r1, [r4, #0x24]          ; 020A36C0 241084e5
	ldr      r0, [sp, #0x18]          ; 020A36C4 18009de5
	ldr      r1, [sp, #0x1c]          ; 020A36C8 1c109de5
	str      r0, [r4, #0x30]          ; 020A36CC 300084e5
	ldr      r0, [sp, #0x20]          ; 020A36D0 20009de5
	str      r1, [r4, #0x34]          ; 020A36D4 341084e5
	str      r0, [r4, #0x38]          ; 020A36D8 380084e5
	ldr      r1, [r4, #0x14]          ; 020A36DC 141094e5
	ldr      r0, [pc, #0x2c]          ; 020A36E0 2c009fe5
	cmp      r7, #0                   ; 020A36E4 000057e3
	str      r1, [r0, r7, lsl #2]     ; 020A36E8 071180e7
	mov      r1, #1                   ; 020A36EC 0110a0e3
	bne      .loc_020A36FC            ; 020A36F0 0100001a
	; ptr 0x020A3A10
	ldr      r0, [pc, #0x1c]          ; 020A36F4 1c009fe5
	b        .loc_020A3700            ; 020A36F8 000000ea
.loc_020A36FC:
	; ptr 0x020A3A2C
	ldr      r0, [pc, #0x18]          ; 020A36FC 18009fe5
.loc_020A3700:
	bl       Sub_0209CB28             ; 020A3700 08e5ffeb
	mov      r0, r4                   ; 020A3704 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020A3708 f081bde8
	; func pointer -> Sub_020A3720
	.word    0x020A3720          ; 020A370C
	; func pointer -> Sub_020A39F0
	.word    0x020A39F0          ; 020A3710
	.word    0x02232908          ; 020A3714
	.word    0x020A3A10          ; 020A3718
	.word    0x020A3A2C          ; 020A371C


Sub_020A3720::
; General logic (not yet identified)
; arm at 0x020A3720, 0x174 bytes
; calls: TaskGetCurrent, Sub_0208C118, Sub_0208C0D0, ScreenEffectIsIdle, Sub_0208C15C, Sub_020AB088, Sub_020A1EE0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A3720 70402de9
	ldr      r6, [pc, #0x2bc]         ; 020A3724 bc629fe5
	mov      r4, #0                   ; 020A3728 0040a0e3
	bl       TaskGetCurrent           ; 020A372C 8356ffeb
	mov      r5, r0                   ; 020A3730 0050a0e1
	ldr      r1, [r5, #0x24]          ; 020A3734 241095e5
	mvn      r0, #0                   ; 020A3738 0000e0e3
	cmp      r1, r0                   ; 020A373C 000051e1
	strne    r1, [r5, #0x20]          ; 020A3740 20108515
	strne    r0, [r5, #0x24]          ; 020A3744 24008515
	ldr      r0, [r5, #0x20]          ; 020A3748 200095e5
	cmp      r0, #0xc8                ; 020A374C c80050e3
	bgt      .loc_020A3780            ; 020A3750 0a0000ca
	bge      .loc_020A3908            ; 020A3754 6b0000aa
	cmp      r0, #2                   ; 020A3758 020050e3
	popgt    {r4, r5, r6, pc}         ; 020A375C 7080bdc8
	cmp      r0, #0                   ; 020A3760 000050e3
	poplt    {r4, r5, r6, pc}         ; 020A3764 7080bdb8
	beq      .loc_020A379C            ; 020A3768 0b00000a
	cmp      r0, #1                   ; 020A376C 010050e3
	beq      .loc_020A384C            ; 020A3770 3500000a
	cmp      r0, #2                   ; 020A3774 020050e3
	beq      .loc_020A38D8            ; 020A3778 5600000a
	pop      {r4, r5, r6, pc}         ; 020A377C 7080bde8
.loc_020A3780:
	cmp      r0, #0xc9                ; 020A3780 c90050e3
	bgt      .loc_020A3790            ; 020A3784 010000ca
	beq      .loc_020A39C8            ; 020A3788 8e00000a
	pop      {r4, r5, r6, pc}         ; 020A378C 7080bde8
.loc_020A3790:
	cmp      r0, r6                   ; 020A3790 060050e1
	beq      .loc_020A39DC            ; 020A3794 9000000a
	pop      {r4, r5, r6, pc}         ; 020A3798 7080bde8
.loc_020A379C:
	ldr      r0, [r5, #0x28]          ; 020A379C 280095e5
	tst      r0, #8                   ; 020A37A0 080010e3
	beq      .loc_020A37B8            ; 020A37A4 0300000a
	bl       Sub_0208C118             ; 020A37A8 5aa2ffeb
	str      r0, [r5, #0x48]          ; 020A37AC 480085e5
	mvn      r0, #0                   ; 020A37B0 0000e0e3
	bl       Sub_0208C0D0             ; 020A37B4 45a2ffeb
	.thumb
.loc_020A37B8:
	lsls     r4, r5, #8               ; 020A37B8 2c02
	b        .loc_020A32FC            ; 020A37BA 9fe5
	.word    0xE5900000          ; 020A37BC
	.word    0xE3500000          ; 020A37C0
	.word    0x11D00BF0          ; 020A37C4
	.word    0x11C504BC          ; 020A37C8
	.word    0xE5950028          ; 020A37CC
	.word    0xE3100004          ; 020A37D0
	.word    0x0A000001          ; 020A37D4
	.word    0xE285003C          ; 020A37D8
	.word    0xEB000099          ; 020A37DC
	.word    0xE5950028          ; 020A37E0
	.word    0xE3100001          ; 020A37E4
	.word    0x1A000010          ; 020A37E8
	.word    0xEB002604          ; 020A37EC
	.word    0xE1A01000          ; 020A37F0
	.word    0xE3A00000          ; 020A37F4
	.word    0xEB001DA1          ; 020A37F8
	.word    0xE3500000          ; 020A37FC
	.word    0x15950028          ; 020A3800
	.word    0xE3A01001          ; 020A3804
	.word    0x13800101          ; 020A3808
	.word    0x15850028          ; 020A380C
	.word    0xE3A00000          ; 020A3810
	.word    0xE1A02000          ; 020A3814
	.word    0xE3A0301E          ; 020A3818
	.word    0xEBFF57F2          ; 020A381C
	.word    0xE5950020          ; 020A3820
	.word    0xE2800001          ; 020A3824
	.word    0xE5850024          ; 020A3828
	.word    0xE8BD8070          ; 020A382C
	.word    0xE5950030          ; 020A3830
	.word    0xE3500000          ; 020A3834
	.word    0x0A000000          ; 020A3838
	.word    0xE12FFF30          ; 020A383C
	.word    0xE3A000C8          ; 020A3840
	.word    0xE5850024          ; 020A3844
	.word    0xE8BD8070          ; 020A3848
	.arm
.loc_020A384C:
	mov      r0, #0                   ; 020A384C 0000a0e3
	bl       ScreenEffectIsIdle       ; 020A3850 3258ffeb
	cmp      r0, #0                   ; 020A3854 000050e3
	popeq    {r4, r5, r6, pc}         ; 020A3858 7080bd08
	ldr      r0, [r5, #0x28]          ; 020A385C 280095e5
	tst      r0, #8                   ; 020A3860 080010e3
	beq      .loc_020A3874            ; 020A3864 0200000a
	bl       Sub_0208C15C             ; 020A3868 3ba2ffeb
	cmp      r0, #0                   ; 020A386C 000050e3
	popne    {r4, r5, r6, pc}         ; 020A3870 7080bd18
.loc_020A3874:
	ldr      r0, [r5, #0x28]          ; 020A3874 280095e5
	tst      r0, #0x40000000          ; 020A3878 010110e3
	beq      .loc_020A38C8            ; 020A387C 1100000a
	mov      r0, r4                   ; 020A3880 0400a0e1
	bl       Sub_020AB088             ; 020A3884 ff1d00eb
	mov      r0, r4                   ; 020A3888 0400a0e1
	bl       Sub_020A1EE0             ; 020A388C 93f9ffeb
	mov      r6, #8                   ; 020A3890 0860a0e3


Sub_020A3894::
; General logic (not yet identified)
; arm at 0x020A3894, 0x15C bytes
; calls: ActorExists, Sub_020AB2C0, Sub_020A3894, Sub_020AAD7C, Sub_020AAE68, Display_02083B54, Sub_0208BFE0, ModeChange ...
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020A3894 0400a0e1
	mov      r1, r6                   ; 020A3898 0610a0e1
	bl       ActorExists              ; 020A389C a71e00eb
	cmp      r0, #0                   ; 020A38A0 000050e3
	beq      .loc_020A38B4            ; 020A38A4 0200000a
	mov      r0, r4                   ; 020A38A8 0400a0e1
	mov      r1, r6                   ; 020A38AC 0610a0e1
	bl       Sub_020AB2C0             ; 020A38B0 821e00eb
.loc_020A38B4:
	add      r6, r6, #1               ; 020A38B4 016086e2
	cmp      r6, #0x1b                ; 020A38B8 1b0056e3
	ble      Sub_020A3894             ; 020A38BC f4ffffda
	mov      r0, #0                   ; 020A38C0 0000a0e3
	bl       Sub_020AAD7C             ; 020A38C4 2c1d00eb
.loc_020A38C8:
	ldr      r0, [r5, #0x20]          ; 020A38C8 200095e5
	add      r0, r0, #1               ; 020A38CC 010080e2
	str      r0, [r5, #0x24]          ; 020A38D0 240085e5
	pop      {r4, r5, r6, pc}         ; 020A38D4 7080bde8
.loc_020A38D8:
	mov      r0, #0                   ; 020A38D8 0000a0e3
	bl       Sub_020AAE68             ; 020A38DC 611d00eb
	cmp      r0, #0                   ; 020A38E0 000050e3
	popeq    {r4, r5, r6, pc}         ; 020A38E4 7080bd08
	bl       Display_02083B54         ; 020A38E8 9980ffeb
	ldr      r0, [r5, #0x30]          ; 020A38EC 300095e5
	cmp      r0, #0                   ; 020A38F0 000050e3
	beq      .loc_020A38FC            ; 020A38F4 0000000a
	blx      r0                       ; 020A38F8 30ff2fe1
.loc_020A38FC:
	mov      r0, #0xc8                ; 020A38FC c800a0e3
	str      r0, [r5, #0x24]          ; 020A3900 240085e5
	pop      {r4, r5, r6, pc}         ; 020A3904 7080bde8
.loc_020A3908:
	ldr      r0, [r5, #0x34]          ; 020A3908 340095e5
	blx      r0                       ; 020A390C 30ff2fe1
	ldr      r1, [r5, #0x38]          ; 020A3910 381095e5
	cmp      r1, r0                   ; 020A3914 000051e1
	popne    {r4, r5, r6, pc}         ; 020A3918 7080bd18
	ldr      r0, [r5, #0x28]          ; 020A391C 280095e5
	tst      r0, #8                   ; 020A3920 080010e3
	beq      .loc_020A3930            ; 020A3924 0100000a
	ldr      r0, [r5, #0x48]          ; 020A3928 480095e5
	bl       Sub_0208BFE0             ; 020A392C aba1ffeb
.loc_020A3930:
	ldr      r0, [pc, #0xb4]          ; 020A3930 b4009fe5
	ldr      r1, [r0]                 ; 020A3934 001090e5
	cmp      r1, #0                   ; 020A3938 000051e3
	ldrshne  r0, [r5, #0x4c]          ; 020A393C fc04d511
	strhne   r0, [r1, #0xb0]          ; 020A3940 b00bc111
	ldr      r0, [r5, #0x28]          ; 020A3944 280095e5
	tst      r0, #1                   ; 020A3948 010010e3
	bne      .loc_020A39AC            ; 020A394C 1600001a
	mov      r0, #2                   ; 020A3950 0200a0e3
	bl       ModeChange               ; 020A3954 6c80ffeb
	ldr      r0, [r5, #0x28]          ; 020A3958 280095e5
	tst      r0, #0x40000000          ; 020A395C 010110e3
	beq      .loc_020A39A8            ; 020A3960 1000000a
	bl       Sub_020AD004             ; 020A3964 a62500eb
	mov      r1, r0                   ; 020A3968 0010a0e1
	mov      r0, r4                   ; 020A396C 0400a0e1
	bl       CacheMpu_020AAF10        ; 020A3970 661d00eb
	ldr      r0, [r5, #0x28]          ; 020A3974 280095e5
	tst      r0, #2                   ; 020A3978 020010e3
	strne    r6, [r5, #0x24]          ; 020A397C 24608515
	bne      .loc_020A39B0            ; 020A3980 0a00001a
	mov      r0, r4                   ; 020A3984 0400a0e1
	mov      r1, r4                   ; 020A3988 0410a0e1
	mov      r2, r4                   ; 020A398C 0420a0e1
	mov      r3, #0x1e                ; 020A3990 1e30a0e3
	bl       ScreenEffectStart        ; 020A3994 9457ffeb
	ldr      r0, [r5, #0x20]          ; 020A3998 200095e5
	add      r0, r0, #1               ; 020A399C 010080e2
	str      r0, [r5, #0x24]          ; 020A39A0 240085e5
	b        .loc_020A39B0            ; 020A39A4 010000ea
.loc_020A39A8:
	b        .loc_020A39AC            ; 020A39A8 ffffffea
.loc_020A39AC:
	str      r6, [r5, #0x24]          ; 020A39AC 246085e5
.loc_020A39B0:
	ldr      r0, [r5, #0x28]          ; 020A39B0 280095e5
	tst      r0, #4                   ; 020A39B4 040010e3
	popeq    {r4, r5, r6, pc}         ; 020A39B8 7080bd08
	add      r0, r5, #0x3c            ; 020A39BC 3c0085e2
	bl       Sub_020A3ADC             ; 020A39C0 450000eb
	pop      {r4, r5, r6, pc}         ; 020A39C4 7080bde8
.loc_020A39C8:
	mov      r0, #0                   ; 020A39C8 0000a0e3
	bl       ScreenEffectIsIdle       ; 020A39CC d357ffeb
	cmp      r0, #0                   ; 020A39D0 000050e3
	strne    r6, [r5, #0x24]          ; 020A39D4 24608515
	pop      {r4, r5, r6, pc}         ; 020A39D8 7080bde8
.loc_020A39DC:
	mov      r0, r5                   ; 020A39DC 0500a0e1
	bl       Sub_02079118             ; 020A39E0 cc55ffeb
	pop      {r4, r5, r6, pc}         ; 020A39E4 7080bde8
	.word    0x00002710          ; 020A39E8
	.word    0x022328F0          ; 020A39EC


Sub_020A39F0::
; General logic (not yet identified)
; arm at 0x020A39F0, 0x58 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A39F0 08402de9
	bl       TaskGetCurrent           ; 020A39F4 d155ffeb
	ldrsh    r1, [r0, #0x2c]          ; 020A39F8 fc12d0e1
	ldr      r0, [pc, #8]             ; 020A39FC 08009fe5
	mov      r2, #0                   ; 020A3A00 0020a0e3
	str      r2, [r0, r1, lsl #2]     ; 020A3A04 012180e7
	pop      {r3, pc}                 ; 020A3A08 0880bde8
	.word    0x02232908          ; 020A3A0C
	.word    0xE59F0010          ; 020A3A10
	.word    0xE5900018          ; 020A3A14
	.word    0xE3500000          ; 020A3A18
	.word    0x03A00001          ; 020A3A1C
	.word    0x13A00000          ; 020A3A20
	.word    0xE12FFF1E          ; 020A3A24
	.word    0x022328F0          ; 020A3A28
	.word    0xE59F0010          ; 020A3A2C
	.word    0xE590001C          ; 020A3A30
	.word    0xE3500000          ; 020A3A34
	.word    0x03A00001          ; 020A3A38
	.word    0x13A00000          ; 020A3A3C
	.word    0xE12FFF1E          ; 020A3A40
	.word    0x022328F0          ; 020A3A44


Sub_020A3A48::
; Leaf function (calls nothing)
; arm at 0x020A3A48, 0x10 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020A3A48 f8432de9
	mov      r4, r0                   ; 020A3A4C 0040a0e1
	mov      r1, #0                   ; 020A3A50 0010a0e3
	mvn      r0, #0                   ; 020A3A54 0000e0e3


Sub_020A3A58::
; General logic (not yet identified)
; arm at 0x020A3A58, 0x20 bytes
; calls: Sub_020A3A58
; called from 1 known site(s)
	.arm
	str      r0, [r4, r1, lsl #2]     ; 020A3A58 010184e7
	add      r1, r1, #1               ; 020A3A5C 011081e2
	cmp      r1, #3                   ; 020A3A60 030051e3
	blt      Sub_020A3A58             ; 020A3A64 fbffffba
	mov      r8, #0                   ; 020A3A68 0080a0e3
	mov      r7, r8                   ; 020A3A6C 0870a0e1
	mov      r5, r8                   ; 020A3A70 0850a0e1
	b        .loc_020A3AC8            ; 020A3A74 130000ea


Sub_020A3A78::
; General logic (not yet identified)
; arm at 0x020A3A78, 0x64 bytes
; calls: Sub_020AE36C, ActorExists, DigimonFindByUid, Sub_020A3A78
; called from 1 known site(s)
	.arm
	mov      r0, r8                   ; 020A3A78 0800a0e1
	bl       Sub_020AE36C             ; 020A3A7C 3a2a00eb
	mov      sb, r1                   ; 020A3A80 0190a0e1
	mov      r6, r0                   ; 020A3A84 0060a0e1
	cmp      sb, #0                   ; 020A3A88 000059e3
	cmpeq    r6, #0                   ; 020A3A8C 00005603
	beq      .loc_020A3AC4            ; 020A3A90 0b00000a
	mov      r0, r5                   ; 020A3A94 0500a0e1
	add      r1, r7, #1               ; 020A3A98 011087e2
	bl       ActorExists              ; 020A3A9C 271e00eb
	cmp      r0, #0                   ; 020A3AA0 000050e3
	beq      .loc_020A3AC4            ; 020A3AA4 0600000a
	mov      r0, r6                   ; 020A3AA8 0600a0e1
	mov      r1, sb                   ; 020A3AAC 0910a0e1
	bl       DigimonFindByUid         ; 020A3AB0 fd2800eb
	mov      r1, r7                   ; 020A3AB4 0710a0e1
	ldrsh    r0, [r0, #0xc]           ; 020A3AB8 fc00d0e1
	add      r7, r7, #1               ; 020A3ABC 017087e2
	str      r0, [r4, r1, lsl #2]     ; 020A3AC0 010184e7
.loc_020A3AC4:
	add      r8, r8, #1               ; 020A3AC4 018088e2
.loc_020A3AC8:
	cmp      r8, #5                   ; 020A3AC8 050058e3
	popge    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A3ACC f883bda8
	cmp      r7, #3                   ; 020A3AD0 030057e3
	blt      Sub_020A3A78             ; 020A3AD4 e7ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A3AD8 f883bde8


Sub_020A3ADC::
; Leaf function (calls nothing)
; arm at 0x020A3ADC, 0x18 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A3ADC f0412de9
	sub      sp, sp, #0x20            ; 020A3AE0 20d04de2
	mov      r7, #0                   ; 020A3AE4 0070a0e3
	mov      r6, r0                   ; 020A3AE8 0060a0e1
	mov      r2, r7                   ; 020A3AEC 0720a0e1
	mvn      r0, #0                   ; 020A3AF0 0000e0e3


Sub_020A3AF4::
; General logic (not yet identified)
; arm at 0x020A3AF4, 0x30 bytes
; calls: Sub_020A3AF4
; called from 1 known site(s)
	.arm
	ldr      r1, [r6, r2, lsl #2]     ; 020A3AF4 021196e7
	cmp      r1, r0                   ; 020A3AF8 000051e1
	bne      .loc_020A3B0C            ; 020A3AFC 0200001a
	add      r2, r2, #1               ; 020A3B00 012082e2
	cmp      r2, #3                   ; 020A3B04 030052e3
	blt      Sub_020A3AF4             ; 020A3B08 f9ffffba
.loc_020A3B0C:
	cmp      r2, #3                   ; 020A3B0C 030052e3
	addeq    sp, sp, #0x20            ; 020A3B10 20d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020A3B14 f081bd08
	mov      r3, #0                   ; 020A3B18 0030a0e3
	mvn      r2, #0                   ; 020A3B1C 0020e0e3
	add      r1, sp, #8               ; 020A3B20 08108de2


Sub_020A3B24::
; General logic (not yet identified)
; arm at 0x020A3B24, 0x28 bytes
; calls: Sub_020A3B24
; called from 1 known site(s)
	.arm
	add      r0, r1, r3, lsl #3       ; 020A3B24 830181e0
	str      r2, [r0]                 ; 020A3B28 002080e5
	add      r3, r3, #1               ; 020A3B2C 013083e2
	str      r2, [r0, #4]             ; 020A3B30 042080e5
	cmp      r3, #3                   ; 020A3B34 030053e3
	blt      Sub_020A3B24             ; 020A3B38 f9ffffba
	mov      r5, #0                   ; 020A3B3C 0050a0e3
	mov      r4, r5                   ; 020A3B40 0540a0e1
	add      r8, sp, #8               ; 020A3B44 08808de2
	b        .loc_020A3B84            ; 020A3B48 0d0000ea


Sub_020A3B4C::
; General logic (not yet identified)
; arm at 0x020A3B4C, 0x50 bytes
; calls: Sub_020AE36C, DigimonFindByUid, Sub_020A3B4C
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 020A3B4C 0500a0e1
	bl       Sub_020AE36C             ; 020A3B50 052a00eb
	cmp      r1, #0                   ; 020A3B54 000051e3
	cmpeq    r0, #0                   ; 020A3B58 00005003
	beq      .loc_020A3B80            ; 020A3B5C 0700000a
	bl       DigimonFindByUid         ; 020A3B60 d12800eb
	ldrsh    r2, [r0, #0xc]           ; 020A3B64 fc20d0e1
	lsl      r1, r4, #3               ; 020A3B68 8411a0e1
	add      r0, r8, r4, lsl #3       ; 020A3B6C 840188e0
	str      r2, [r8, r1]             ; 020A3B70 012088e7
	asr      r1, r2, #0x1f            ; 020A3B74 c21fa0e1
	add      r4, r4, #1               ; 020A3B78 014084e2
	str      r1, [r0, #4]             ; 020A3B7C 041080e5
.loc_020A3B80:
	add      r5, r5, #1               ; 020A3B80 015085e2
.loc_020A3B84:
	cmp      r5, #5                   ; 020A3B84 050055e3
	bge      .loc_020A3B94            ; 020A3B88 010000aa
	cmp      r4, #3                   ; 020A3B8C 030054e3
	blt      Sub_020A3B4C             ; 020A3B90 edffffba
.loc_020A3B94:
	mov      r4, #0                   ; 020A3B94 0040a0e3
	add      r1, sp, #8               ; 020A3B98 08108de2


Sub_020A3B9C::
; General logic (not yet identified)
; arm at 0x020A3B9C, 0x68 bytes
; calls: Sub_020A1EE0, ActorGetPos, Sub_020AB0CC, Sub_020A1F0C, Sub_020A3B9C
; called from 1 known site(s)
	.arm
	add      r0, r1, r4, lsl #3       ; 020A3B9C 840181e0
	ldm      r0, {r2, r3}             ; 020A3BA0 0c0090e8
	ldr      r0, [r6, r4, lsl #2]     ; 020A3BA4 040196e7
	cmp      r3, r0, asr #31          ; 020A3BA8 c00f53e1
	cmpeq    r2, r0                   ; 020A3BAC 00005201
	beq      .loc_020A3BF0            ; 020A3BB0 0e00000a
	mov      r0, r7                   ; 020A3BB4 0700a0e1
	bl       Sub_020A1EE0             ; 020A3BB8 c8f8ffeb
	add      r2, sp, #4               ; 020A3BBC 04208de2
	add      r3, sp, #0               ; 020A3BC0 00308de2
	mov      r0, r7                   ; 020A3BC4 0700a0e1
	mov      r1, r7                   ; 020A3BC8 0710a0e1
	bl       ActorGetPos              ; 020A3BCC af1e00eb
	mov      r0, r7                   ; 020A3BD0 0700a0e1
	bl       Sub_020AB0CC             ; 020A3BD4 3c1d00eb
	ldr      r1, [sp, #4]             ; 020A3BD8 04109de5
	ldr      r2, [sp]                 ; 020A3BDC 00209de5
	mov      r0, r7                   ; 020A3BE0 0700a0e1
	bl       Sub_020A1F0C             ; 020A3BE4 c8f8ffeb
	add      sp, sp, #0x20            ; 020A3BE8 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020A3BEC f081bde8
.loc_020A3BF0:
	add      r4, r4, #1               ; 020A3BF0 014084e2
	cmp      r4, #3                   ; 020A3BF4 030054e3
	blt      Sub_020A3B9C             ; 020A3BF8 e7ffffba
	add      sp, sp, #0x20            ; 020A3BFC 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020A3C00 f081bde8


ScriptOp146::
; General logic (not yet identified)
; arm at 0x020A3C04, 0x50 bytes
; calls: ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020A3C04 00402de9
	sub      sp, sp, #0xc             ; 020A3C08 0cd04de2
	bl       ScriptGetContext         ; 020A3C0C bbe3ffeb
	; func pointer
	ldr      r2, [pc, #0x30]          ; 020A3C10 30209fe5
	mov      r1, r0                   ; 020A3C14 0010a0e1
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 020A3C18 2c009fe5
	str      r2, [sp]                 ; 020A3C1C 00208de5
	ldr      r2, [pc, #0x28]          ; 020A3C20 28209fe5
	str      r0, [sp, #4]             ; 020A3C24 04008de5
	mov      ip, #1                   ; 020A3C28 01c0a0e3
	mov      r0, #0                   ; 020A3C2C 0000a0e3
	mov      r3, #0xc                 ; 020A3C30 0c30a0e3
	str      ip, [sp, #8]             ; 020A3C34 08c08de5
	bl       ScriptSub_020A3658       ; 020A3C38 86feffeb
	bl       ScriptClearRunFlag       ; 020A3C3C b3e3ffeb
	add      sp, sp, #0xc             ; 020A3C40 0cd08de2
	ldm      sp!, {pc}                ; 020A3C44 0080bde8
	; func pointer -> Sub_020A3C54
	.word    0x020A3C54          ; 020A3C48
	; func pointer -> Sub_020A3DB0
	.word    0x020A3DB0          ; 020A3C4C
	.word    0x4D454E55          ; 020A3C50


Sub_020A3C54::
; Contains a loop
; arm at 0x020A3C54, 0x15C bytes
; calls: Sub_020A3640, Sub_0208AA18, Sub_020BAAD0, Sub_020BAA78
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020A3C54 f8472de9
	sub      sp, sp, #0xcc            ; 020A3C58 ccd04de2
	mov      r4, #0                   ; 020A3C5C 0040a0e3
	mov      r0, r4                   ; 020A3C60 0400a0e1
	bl       Sub_020A3640             ; 020A3C64 75feffeb
	mov      r5, r0                   ; 020A3C68 0050a0e1
	mov      r0, r4                   ; 020A3C6C 0400a0e1
	bl       Sub_0208AA18             ; 020A3C70 689bffeb
	strh     r4, [r5, #0x50]          ; 020A3C74 b045c5e1
	mov      sl, #1                   ; 020A3C78 01a0a0e3
	add      ip, r5, #0x54            ; 020A3C7C 54c085e2
	add      r3, r5, #0x60            ; 020A3C80 603085e2
	add      r2, r5, #0x50            ; 020A3C84 502085e2
	add      r1, r5, #0x5c            ; 020A3C88 5c1085e2
	add      r0, r5, #0x64            ; 020A3C8C 640085e2
	mov      sb, #2                   ; 020A3C90 0290a0e3
	mov      lr, #0x14                ; 020A3C94 14e0a0e3
	strh     r4, [r5, #0x52]          ; 020A3C98 b245c5e1
	sub      r6, r4, #2               ; 020A3C9C 026044e2
	str      r6, [r5, #0x54]          ; 020A3CA0 546085e5
	str      r6, [r5, #0x58]          ; 020A3CA4 586085e5
	sub      r6, r4, #1               ; 020A3CA8 016044e2
	strh     r6, [r5, #0x5c]          ; 020A3CAC bc65c5e1
	strh     r6, [r5, #0x5e]          ; 020A3CB0 be65c5e1
	strh     sl, [r5, #0x60]          ; 020A3CB4 b0a6c5e1
	strh     sl, [r5, #0x62]          ; 020A3CB8 b2a6c5e1
	sub      r8, sp, #0xc             ; 020A3CBC 0c804de2
	strh     r4, [r5, #0x64]          ; 020A3CC0 b446c5e1
	add      r7, sp, #0x60            ; 020A3CC4 60708de2
	mov      r6, r8                   ; 020A3CC8 0860a0e1
	str      sl, [sp, #0x60]          ; 020A3CCC 60a08de5
	strh     r4, [r5, #0x66]          ; 020A3CD0 b646c5e1
	str      sb, [sp, #0x64]          ; 020A3CD4 64908de5
	str      r4, [sp, #0x68]          ; 020A3CD8 68408de5
	str      r4, [sp, #0x6c]          ; 020A3CDC 6c408de5
	str      r4, [sp, #0x70]          ; 020A3CE0 70408de5
	str      lr, [sp, #0x74]          ; 020A3CE4 74e08de5
	str      ip, [sp, #0x7c]          ; 020A3CE8 7cc08de5
	str      r3, [sp, #0x80]          ; 020A3CEC 80308de5
	str      r2, [sp, #0x84]          ; 020A3CF0 84208de5
	str      r1, [sp, #0x88]          ; 020A3CF4 88108de5
	str      r0, [sp, #0x8c]          ; 020A3CF8 8c008de5
	mov      r4, #6                   ; 020A3CFC 0640a0e3
.loc_020A3D00:
	ldm      r7!, {r0, r1, r2, r3}    ; 020A3D00 0f00b7e8
	stm      r6!, {r0, r1, r2, r3}    ; 020A3D04 0f00a6e8
	subs     r4, r4, #1               ; 020A3D08 014054e2
	bne      .loc_020A3D00            ; 020A3D0C fbffff1a
	mov      r4, #0                   ; 020A3D10 0040a0e3
	ldm      r7, {r0, r1, r2}         ; 020A3D14 070097e8
	stm      r6, {r0, r1, r2}         ; 020A3D18 070086e8
	mov      r0, r4                   ; 020A3D1C 0400a0e1
	ldm      r8, {r1, r2, r3}         ; 020A3D20 0e0098e8
	bl       Sub_020BAAD0             ; 020A3D24 695b00eb
	add      r6, r5, #0x58            ; 020A3D28 586085e2
	add      r3, r5, #0x62            ; 020A3D2C 623085e2
	add      r2, r5, #0x52            ; 020A3D30 522085e2
	add      r1, r5, #0x5e            ; 020A3D34 5e1085e2
	add      r0, r5, #0x66            ; 020A3D38 660085e2
	sub      lr, sp, #0xc             ; 020A3D3C 0ce04de2
	mov      r8, #2                   ; 020A3D40 0280a0e3
	mov      r7, #0x15                ; 020A3D44 1570a0e3
	add      ip, sp, #0x60            ; 020A3D48 60c08de2
	mov      r5, lr                   ; 020A3D4C 0e50a0e1
	str      r8, [sp, #0x64]          ; 020A3D50 64808de5
	str      r4, [sp, #0x60]          ; 020A3D54 60408de5
	str      r4, [sp, #0x68]          ; 020A3D58 68408de5
	str      r4, [sp, #0x6c]          ; 020A3D5C 6c408de5
	str      r4, [sp, #0x70]          ; 020A3D60 70408de5
	str      r7, [sp, #0x74]          ; 020A3D64 74708de5
	str      r6, [sp, #0x7c]          ; 020A3D68 7c608de5
	str      r3, [sp, #0x80]          ; 020A3D6C 80308de5
	str      r2, [sp, #0x84]          ; 020A3D70 84208de5
	str      r1, [sp, #0x88]          ; 020A3D74 88108de5
	str      r0, [sp, #0x8c]          ; 020A3D78 8c008de5
	mov      r4, #6                   ; 020A3D7C 0640a0e3
.loc_020A3D80:
	ldm      ip!, {r0, r1, r2, r3}    ; 020A3D80 0f00bce8
	stm      r5!, {r0, r1, r2, r3}    ; 020A3D84 0f00a5e8
	subs     r4, r4, #1               ; 020A3D88 014054e2
	bne      .loc_020A3D80            ; 020A3D8C fbffff1a
	ldm      ip, {r0, r1, r2}         ; 020A3D90 07009ce8
	stm      r5, {r0, r1, r2}         ; 020A3D94 070085e8
	mov      r0, #1                   ; 020A3D98 0100a0e3
	ldm      lr, {r1, r2, r3}         ; 020A3D9C 0e009ee8
	bl       Sub_020BAAD0             ; 020A3DA0 4a5b00eb
	bl       Sub_020BAA78             ; 020A3DA4 335b00eb
	add      sp, sp, #0xcc            ; 020A3DA8 ccd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020A3DAC f887bde8


Sub_020A3DB0::
; General logic (not yet identified)
; arm at 0x020A3DB0, 0x38 bytes
; calls: Sub_020BAAB4, Sub_020BAD38, Sub_020A3640, Sub_0208BF10
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A3DB0 10402de9
	mov      r4, #0                   ; 020A3DB4 0040a0e3
	bl       Sub_020BAAB4             ; 020A3DB8 3d5b00eb
	cmp      r0, #0                   ; 020A3DBC 000050e3
	beq      .loc_020A3DE0            ; 020A3DC0 0600000a
	bl       Sub_020BAD38             ; 020A3DC4 db5b00eb
	cmp      r0, #0                   ; 020A3DC8 000050e3
	bne      .loc_020A3DE0            ; 020A3DCC 0300001a
	mov      r0, r4                   ; 020A3DD0 0400a0e1
	bl       Sub_020A3640             ; 020A3DD4 19feffeb
	bl       Sub_0208BF10             ; 020A3DD8 4ca0ffeb
	mov      r4, #1                   ; 020A3DDC 0140a0e3
.loc_020A3DE0:
	mov      r0, r4                   ; 020A3DE0 0400a0e1
	pop      {r4, pc}                 ; 020A3DE4 1080bde8


ScriptOp147::
; General logic (not yet identified)
; arm at 0x020A3DE8, 0x8 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A3DE8 10402de9
	mov      r4, #0                   ; 020A3DEC 0040a0e3


Sub_020A3DF0::
; General logic (not yet identified)
; arm at 0x020A3DF0, 0x18 bytes
; calls: Sub_020AE29C, Sub_020A3DF0
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020A3DF0 0400a0e1
	bl       Sub_020AE29C             ; 020A3DF4 282900eb
	add      r4, r4, #1               ; 020A3DF8 014084e2
	cmp      r4, #8                   ; 020A3DFC 080054e3
	blt      Sub_020A3DF0             ; 020A3E00 faffffba
	pop      {r4, pc}                 ; 020A3E04 1080bde8


ScriptOp148::
; General logic (not yet identified)
; arm at 0x020A3E08, 0x20 bytes
; calls: ScriptReadArg, Sub_020AE270
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A3E08 08402de9
	bl       ScriptReadArg            ; 020A3E0C 2ce3ffeb
	ldr      r2, [pc, #0xc]           ; 020A3E10 0c209fe5
	ldr      r1, [r2, #0x20]          ; 020A3E14 201092e5
	ldr      r2, [r2, #0x24]          ; 020A3E18 242092e5
	bl       Sub_020AE270             ; 020A3E1C 132900eb
	pop      {r3, pc}                 ; 020A3E20 0880bde8
	.word    0x022328F0          ; 020A3E24


ScriptOp183::
; General logic (not yet identified)
; arm at 0x020A3E28, 0x50 bytes
; calls: ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020A3E28 00402de9
	sub      sp, sp, #0xc             ; 020A3E2C 0cd04de2
	bl       ScriptGetContext         ; 020A3E30 32e3ffeb
	; func pointer
	ldr      r2, [pc, #0x30]          ; 020A3E34 30209fe5
	mov      r1, r0                   ; 020A3E38 0010a0e1
	mov      r0, #0                   ; 020A3E3C 0000a0e3
	; ptr 0x020F9AD0
	ldr      ip, [pc, #0x28]          ; 020A3E40 28c09fe5
	str      r2, [sp]                 ; 020A3E44 00208de5
	ldr      r2, [pc, #0x24]          ; 020A3E48 24209fe5
	mov      r3, r0                   ; 020A3E4C 0030a0e1
	str      ip, [sp, #4]             ; 020A3E50 04c08de5
	mov      ip, #1                   ; 020A3E54 01c0a0e3
	str      ip, [sp, #8]             ; 020A3E58 08c08de5
	bl       ScriptSub_020A3658       ; 020A3E5C fdfdffeb
	bl       ScriptClearRunFlag       ; 020A3E60 2ae3ffeb
	add      sp, sp, #0xc             ; 020A3E64 0cd08de2
	ldm      sp!, {pc}                ; 020A3E68 0080bde8
	; func pointer -> Sub_020F9A98
	.word    0x020F9A98          ; 020A3E6C
	.word    0x020F9AD0          ; 020A3E70
	.word    0x4C4F474F          ; 020A3E74


ScriptOp149::
; General logic (not yet identified)
; arm at 0x020A3E78, 0x70 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptSub_020A3658, Display_02083B54, ScriptSub_020FBCE4, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A3E78 38402de9
	sub      sp, sp, #0x10            ; 020A3E7C 10d04de2
	bl       ScriptReadArg            ; 020A3E80 0fe3ffeb
	mov      r5, r0                   ; 020A3E84 0050a0e1
	bl       ScriptGetContext         ; 020A3E88 1ce3ffeb
	; func pointer
	ldr      r2, [pc, #0x48]          ; 020A3E8C 48209fe5
	mov      r1, r0                   ; 020A3E90 0010a0e1
	; func pointer
	ldr      r0, [pc, #0x44]          ; 020A3E94 44009fe5
	str      r2, [sp]                 ; 020A3E98 00208de5
	ldr      r2, [pc, #0x40]          ; 020A3E9C 40209fe5
	str      r0, [sp, #4]             ; 020A3EA0 04008de5
	mov      r3, #1                   ; 020A3EA4 0130a0e3
	mov      r0, #0                   ; 020A3EA8 0000a0e3
	str      r3, [sp, #8]             ; 020A3EAC 08308de5
	bl       ScriptSub_020A3658       ; 020A3EB0 e8fdffeb
	mov      r4, r0                   ; 020A3EB4 0040a0e1
	mvn      r0, #0                   ; 020A3EB8 0000e0e3
	str      r0, [r4, #0x50]          ; 020A3EBC 500084e5
	str      r5, [r4, #0x54]          ; 020A3EC0 545084e5
	bl       Display_02083B54         ; 020A3EC4 227fffeb
	add      r0, r4, #0x50            ; 020A3EC8 500084e2
	bl       ScriptSub_020FBCE4       ; 020A3ECC 845f01eb
	bl       ScriptClearRunFlag       ; 020A3ED0 0ee3ffeb
	add      sp, sp, #0x10            ; 020A3ED4 10d08de2
	pop      {r3, r4, r5, pc}         ; 020A3ED8 3880bde8
	; func pointer -> Display_020FBCA8
	.word    0x020FBCA8          ; 020A3EDC
	; func pointer -> Sub_020A3EE8
	.word    0x020A3EE8          ; 020A3EE0
	.word    0x5449544C          ; 020A3EE4


Sub_020A3EE8::
; General logic (not yet identified)
; arm at 0x020A3EE8, 0x54 bytes
; calls: Sub_020FBD00, Sub_020A3640, ScriptGetContext, EventFlagSet, ModeChange
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A3EE8 10402de9
	bl       Sub_020FBD00             ; 020A3EEC 835f01eb
	cmp      r0, #0                   ; 020A3EF0 000050e3
	mov      r0, #0                   ; 020A3EF4 0000a0e3
	popeq    {r4, pc}                 ; 020A3EF8 1080bd08
	bl       Sub_020A3640             ; 020A3EFC cffdffeb
	mov      r4, r0                   ; 020A3F00 0040a0e1
	bl       ScriptGetContext         ; 020A3F04 fde2ffeb
	ldr      r1, [r4, #0x54]          ; 020A3F08 541094e5
	ldr      r2, [r4, #0x50]          ; 020A3F0C 502094e5
	add      r0, r0, r1, lsl #2       ; 020A3F10 010180e0
	str      r2, [r0, #0x78]          ; 020A3F14 782080e5
	ldr      r0, [r4, #0x50]          ; 020A3F18 500094e5
	cmp      r0, #1                   ; 020A3F1C 010050e3
	bne      .loc_020A3F2C            ; 020A3F20 0100001a
	mov      r0, #0x75                ; 020A3F24 7500a0e3
	bl       EventFlagSet             ; 020A3F28 4b2400eb
.loc_020A3F2C:
	mov      r0, #2                   ; 020A3F2C 0200a0e3
	bl       ModeChange               ; 020A3F30 f57effeb
	mov      r0, #1                   ; 020A3F34 0100a0e3
	pop      {r4, pc}                 ; 020A3F38 1080bde8


ScriptOp154::
; General logic (not yet identified)
; arm at 0x020A3F3C, 0x44 bytes
; calls: ScriptReadArg, ScriptSub_020AE83C, ScriptSub_020AEB48, ScriptSub_020AEBBC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A3F3C 70402de9
	bl       ScriptReadArg            ; 020A3F40 dfe2ffeb
	mov      r6, r0                   ; 020A3F44 0060a0e1
	bl       #0x223ece8               ; 020A3F48 666b06eb
	mov      r5, r0                   ; 020A3F4C 0050a0e1
	bl       ScriptSub_020AE83C       ; 020A3F50 392a00eb
	; ptr 0x02153058
	ldr      r4, [pc, #0x20]          ; 020A3F54 20409fe5
	lsl      r1, r6, #0x18            ; 020A3F58 061ca0e1
	strh     r0, [r4]                 ; 020A3F5C b000c4e1
	ldrsh    r0, [r4]                 ; 020A3F60 f000d4e1
	asr      r1, r1, #0x18            ; 020A3F64 411ca0e1
	bl       ScriptSub_020AEB48       ; 020A3F68 f62a00eb
	ldrsh    r0, [r4]                 ; 020A3F6C f000d4e1
	ldrsb    r1, [r5, #2]             ; 020A3F70 d210d5e1
	bl       ScriptSub_020AEBBC       ; 020A3F74 102b00eb
	pop      {r4, r5, r6, pc}         ; 020A3F78 7080bde8
	.word    0x02153058          ; 020A3F7C


ScriptOp155::
; General logic (not yet identified)
; arm at 0x020A3F80, 0x58 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020A3F80 18402de9
	sub      sp, sp, #0xc             ; 020A3F84 0cd04de2
	bl       ScriptReadArg            ; 020A3F88 cde2ffeb
	mov      r4, r0                   ; 020A3F8C 0040a0e1
	bl       ScriptGetContext         ; 020A3F90 dae2ffeb
	; func pointer
	ldr      r3, [pc, #0x30]          ; 020A3F94 30309fe5
	mov      r1, r0                   ; 020A3F98 0010a0e1
	mov      r0, #1                   ; 020A3F9C 0100a0e3
	; func pointer
	ldr      r2, [pc, #0x28]          ; 020A3FA0 28209fe5
	str      r3, [sp]                 ; 020A3FA4 00308de5
	str      r2, [sp, #4]             ; 020A3FA8 04208de5
	ldr      r2, [pc, #0x20]          ; 020A3FAC 20209fe5
	mov      r3, r0                   ; 020A3FB0 0030a0e1
	str      r0, [sp, #8]             ; 020A3FB4 08008de5
	bl       ScriptSub_020A3658       ; 020A3FB8 a6fdffeb
	str      r4, [r0, #0x50]          ; 020A3FBC 504080e5
	bl       ScriptClearRunFlag       ; 020A3FC0 d2e2ffeb
	add      sp, sp, #0xc             ; 020A3FC4 0cd08de2
	pop      {r3, r4, pc}             ; 020A3FC8 1880bde8
	; func pointer -> Sub_020A3FD8
	.word    0x020A3FD8          ; 020A3FCC
	; func pointer -> Sub_020A40B4
	.word    0x020A40B4          ; 020A3FD0
	.word    0x464D4E4D          ; 020A3FD4


Sub_020A3FD8::
; Contains a loop
; arm at 0x020A3FD8, 0xDC bytes
; calls: MsgSetupPack3Slot6, MiCpuFill8, Format_021064D8, MsgExpandEscapes, Sub_020AE894, Sub_020B6F9C, Sub_020B6F64, Thunk_02106530
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A3FD8 f8402de9
	sub      sp, sp, #0xd0            ; 020A3FDC d0d04de2
	ldr      r0, [pc, #0xc0]          ; 020A3FE0 c0009fe5
	bl       MsgSetupPack3Slot6       ; 020A3FE4 298901eb
	add      r5, sp, #0x60            ; 020A3FE8 60508de2
	mov      r4, #0                   ; 020A3FEC 0040a0e3
	mov      r0, r5                   ; 020A3FF0 0500a0e1
	mov      r1, r4                   ; 020A3FF4 0410a0e1
	mov      r2, #0x70                ; 020A3FF8 7020a0e3
	bl       MiCpuFill8               ; 020A3FFC e18ffdeb
	mov      r1, #0xd                 ; 020A4000 0d10a0e3
	; ptr 0x02153058
	ldr      r6, [pc, #0xa0]          ; 020A4004 a0609fe5
	mov      r3, #2                   ; 020A4008 0230a0e3
	ldrsh    r0, [r6]                 ; 020A400C f000d6e1
	mov      r2, #8                   ; 020A4010 0820a0e3
	; ptr 0x02153060
	ldr      r7, [pc, #0x94]          ; 020A4014 94709fe5
	lsl      r0, r0, #1               ; 020A4018 8000a0e1
	ldrsh    r0, [r7, r0]             ; 020A401C f00097e1
	str      r3, [sp, #0x68]          ; 020A4020 68308de5
	str      r4, [sp, #0x60]          ; 020A4024 60408de5
	str      r4, [sp, #0x64]          ; 020A4028 64408de5
	str      r2, [sp, #0x6c]          ; 020A402C 6c208de5
	str      r1, [sp, #0x70]          ; 020A4030 70108de5
	str      r1, [sp, #0x74]          ; 020A4034 74108de5
	bl       Format_021064D8          ; 020A4038 268901eb
	mov      r4, #9                   ; 020A403C 0940a0e3
	add      r1, sp, #0xb0            ; 020A4040 b0108de2
	mov      r2, r4                   ; 020A4044 0420a0e1
	bl       MsgExpandEscapes         ; 020A4048 3c0200eb
	ldrsh    r0, [r6]                 ; 020A404C f000d6e1
	lsl      r0, r0, #1               ; 020A4050 8000a0e1
	ldrsh    r0, [r7, r0]             ; 020A4054 f00097e1
	bl       Format_021064D8          ; 020A4058 1e8901eb
	mov      r2, r4                   ; 020A405C 0420a0e1
	add      r1, sp, #0x78            ; 020A4060 78108de2
	bl       MsgExpandEscapes         ; 020A4064 350200eb
	ldrsh    r0, [r6]                 ; 020A4068 f000d6e1
	bl       Sub_020AE894             ; 020A406C 082a00eb
	sub      ip, sp, #0x10            ; 020A4070 10c04de2
	str      r0, [sp, #0xcc]          ; 020A4074 cc008de5
	mov      r6, ip                   ; 020A4078 0c60a0e1
	mov      r4, #7                   ; 020A407C 0740a0e3
.loc_020A4080:
	ldm      r5!, {r0, r1, r2, r3}    ; 020A4080 0f00b5e8
	stm      r6!, {r0, r1, r2, r3}    ; 020A4084 0f00a6e8
	subs     r4, r4, #1               ; 020A4088 014054e2
	bne      .loc_020A4080            ; 020A408C fbffff1a
	ldm      ip, {r0, r1, r2, r3}     ; 020A4090 0f009ce8
	bl       Sub_020B6F9C             ; 020A4094 c04b00eb
	bl       Sub_020B6F64             ; 020A4098 b14b00eb
	bl       Thunk_02106530           ; 020A409C 238901eb
	add      sp, sp, #0xd0            ; 020A40A0 d0d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020A40A4 f880bde8
	.word    0x0000106E          ; 020A40A8
	.word    0x02153058          ; 020A40AC
	.word    0x02153060          ; 020A40B0


Sub_020A40B4::
; General logic (not yet identified)
; arm at 0x020A40B4, 0x80 bytes
; calls: Sub_020B7084, Sub_020A3640, Sub_020AE894, MsgNameSlotPtr, MsgExpandEscapes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A40B4 70402de9
	bl       Sub_020B7084             ; 020A40B8 f14b00eb
	cmp      r0, #0                   ; 020A40BC 000050e3
	moveq    r0, #0                   ; 020A40C0 0000a003
	popeq    {r4, r5, r6, pc}         ; 020A40C4 7080bd08
	mov      r6, #1                   ; 020A40C8 0160a0e3
	mov      r0, r6                   ; 020A40CC 0600a0e1
	bl       Sub_020A3640             ; 020A40D0 5afdffeb
	; ptr 0x02153058
	ldr      r1, [pc, #0x2c]          ; 020A40D4 2c109fe5
	mov      r5, r0                   ; 020A40D8 0050a0e1
	ldrsh    r0, [r1]                 ; 020A40DC f000d1e1
	bl       Sub_020AE894             ; 020A40E0 eb2900eb
	mov      r4, r0                   ; 020A40E4 0040a0e1
	ldr      r0, [r5, #0x50]          ; 020A40E8 500095e5
	bl       MsgNameSlotPtr           ; 020A40EC 2c0400eb
	mov      r1, r0                   ; 020A40F0 0010a0e1
	mov      r0, r4                   ; 020A40F4 0400a0e1
	mov      r2, #9                   ; 020A40F8 0920a0e3
	bl       MsgExpandEscapes         ; 020A40FC 0f0200eb
	mov      r0, r6                   ; 020A4100 0600a0e1
	pop      {r4, r5, r6, pc}         ; 020A4104 7080bde8
	.word    0x02153058          ; 020A4108
	.word    0xE59F0014          ; 020A410C
	.word    0xE59F2014          ; 020A4110
	.word    0xE1D000F0          ; 020A4114
	.word    0xE5921020          ; 020A4118
	.word    0xE5922024          ; 020A411C
	.word    0xE59FC008          ; 020A4120
	.word    0xE12FFF1C          ; 020A4124
	.word    0x02153058          ; 020A4128
	.word    0x022328F0          ; 020A412C
	; func pointer -> Sub_020AE8DC
	.word    0x020AE8DC          ; 020A4130


ScriptOp157::
; General logic (not yet identified)
; arm at 0x020A4134, 0x4C bytes
; calls: ScriptReadArg, DigimonFindByUid
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A4134 10402de9
	bl       ScriptReadArg            ; 020A4138 61e2ffeb
	mov      r4, r0                   ; 020A413C 0040a0e1
	cmp      r4, #0x64                ; 020A4140 640054e3
	movgt    r4, #0x64                ; 020A4144 6440a0c3
	bgt      .loc_020A4154            ; 020A4148 010000ca
	cmp      r4, #1                   ; 020A414C 010054e3
	movlt    r4, #1                   ; 020A4150 0140a0b3
.loc_020A4154:
	ldr      r1, [pc, #0x10]          ; 020A4154 10109fe5
	ldr      r0, [r1, #0x20]          ; 020A4158 200091e5
	ldr      r1, [r1, #0x24]          ; 020A415C 241091e5
	bl       DigimonFindByUid         ; 020A4160 512700eb
	strb     r4, [r0, #0x3a]          ; 020A4164 3a40c0e5
	pop      {r4, pc}                 ; 020A4168 1080bde8
	.word    0x022328F0          ; 020A416C
	.word    0xE59FC004          ; 020A4170
	.word    0xE3A00075          ; 020A4174
	.word    0xE12FFF1C          ; 020A4178
	; func pointer -> EventFlagClear
	.word    0x020AD09C          ; 020A417C


ScriptOp159::
; General logic (not yet identified)
; arm at 0x020A4180, 0x90 bytes
; calls: ScriptGetContext, Sub_020A4898, ScriptReadArg, DigimonFindByUid, ScriptSaySetup, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A4180 f0412de9
	sub      sp, sp, #8               ; 020A4184 08d04de2
	bl       ScriptGetContext         ; 020A4188 5ce2ffeb
	mov      r4, r0                   ; 020A418C 0040a0e1
	ldr      r0, [r4, #0xb8]          ; 020A4190 b80094e5
	ldr      r0, [r0, #0xc]           ; 020A4194 0c0090e5
	bl       Sub_020A4898             ; 020A4198 be0100eb
	bl       ScriptReadArg            ; 020A419C 48e2ffeb
	mov      r8, r0                   ; 020A41A0 0080a0e1
	bl       ScriptReadArg            ; 020A41A4 46e2ffeb
	mov      r5, r0                   ; 020A41A8 0050a0e1
	bl       ScriptReadArg            ; 020A41AC 44e2ffeb
	mov      r6, r0                   ; 020A41B0 0060a0e1
	bl       ScriptReadArg            ; 020A41B4 42e2ffeb
	mov      r7, r0                   ; 020A41B8 0070a0e1
	bl       #0x223ed40               ; 020A41BC df6a06eb
	bl       DigimonFindByUid         ; 020A41C0 392700eb
	cmp      r8, #1                   ; 020A41C4 010058e3
	bne      .loc_020A41E4            ; 020A41C8 0500001a
	ldrsb    r2, [r0, #0x20]          ; 020A41CC d022d0e1
	; ptr 0x02153068
	ldr      r1, [pc, #0x34]          ; 020A41D0 34109fe5
	orr      r7, r7, #0x200           ; 020A41D4 027c87e3
	lsl      r2, r2, #1               ; 020A41D8 8220a0e1
	ldrsh    r1, [r1, r2]             ; 020A41DC f21091e1
	add      r6, r6, r1               ; 020A41E0 016086e0
.loc_020A41E4:
	add      r1, r0, #0xe             ; 020A41E4 0e1080e2
	stm      sp, {r1, r7}             ; 020A41E8 82008de8
	ldrsh    r1, [r0, #0xc]           ; 020A41EC fc10d0e1
	mov      r0, r4                   ; 020A41F0 0400a0e1
	mov      r2, r5                   ; 020A41F4 0520a0e1
	mov      r3, r6                   ; 020A41F8 0630a0e1
	bl       ScriptSaySetup           ; 020A41FC beeeffeb
	bl       ScriptClearRunFlag       ; 020A4200 42e2ffeb
	add      sp, sp, #8               ; 020A4204 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020A4208 f081bde8
	.word    0x02153068          ; 020A420C


ScriptOp160::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x020A4210, 0x38 bytes, class: display
; calls: ScriptReadArg, ScriptSub_02113F4C, Sub_0209CB28, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A4210 08402de9
	bl       ScriptReadArg            ; 020A4214 2ae2ffeb
	cmp      r0, #0                   ; 020A4218 000050e3
	beq      .loc_020A4228            ; 020A421C 0100000a
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 020A4220 0103a0e3
	b        .loc_020A422C            ; 020A4224 000000ea
.loc_020A4228:
	mov      r0, #0x8000000           ; 020A4228 0203a0e3
.loc_020A422C:
	bl       ScriptSub_02113F4C       ; 020A422C 46bf01eb
	; ptr 0x02113F6C
	ldr      r0, [pc, #0xc]           ; 020A4230 0c009fe5
	mov      r1, #1                   ; 020A4234 0110a0e3
	bl       Sub_0209CB28             ; 020A4238 3ae2ffeb
	bl       ScriptClearRunFlag       ; 020A423C 33e2ffeb
	pop      {r3, pc}                 ; 020A4240 0880bde8
	.word    0x02113F6C          ; 020A4244


ScriptOp161::
; General logic (not yet identified)
; arm at 0x020A4248, 0x34 bytes
; calls: ScriptReadArg, ScriptSub_02113F4C, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A4248 08402de9
	bl       ScriptReadArg            ; 020A424C 1ce2ffeb
	cmp      r0, #0                   ; 020A4250 000050e3
	beq      .loc_020A4260            ; 020A4254 0100000a
	mov      r0, #0x800000            ; 020A4258 0205a0e3
	b        .loc_020A4264            ; 020A425C 000000ea
.loc_020A4260:
	mov      r0, #0x1000000           ; 020A4260 0104a0e3
.loc_020A4264:
	bl       ScriptSub_02113F4C       ; 020A4264 38bf01eb
	bl       ScriptClearRunFlag       ; 020A4268 28e2ffeb
	pop      {r3, pc}                 ; 020A426C 0880bde8
	.word    0xE59FC000          ; 020A4270
	.word    0xE12FFF1C          ; 020A4274
	; func pointer -> ScriptReadArg
	.word    0x0209CAC4          ; 020A4278


ScriptOp182::
; General logic (not yet identified)
; arm at 0x020A427C, 0x5C bytes
; calls: ScriptGetContext, ScriptReadArg, ActorGetPos
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A427C 70402de9
	sub      sp, sp, #8               ; 020A4280 08d04de2
	bl       ScriptGetContext         ; 020A4284 1de2ffeb
	mov      r6, r0                   ; 020A4288 0060a0e1
	bl       ScriptReadArg            ; 020A428C 0ce2ffeb
	mov      r5, r0                   ; 020A4290 0050a0e1
	bl       ScriptReadArg            ; 020A4294 0ae2ffeb
	mov      r4, r0                   ; 020A4298 0040a0e1
	mov      r0, #0                   ; 020A429C 0000a0e3
	str      r0, [sp, #4]             ; 020A42A0 04008de5
	mov      r1, r0                   ; 020A42A4 0010a0e1
	add      r2, sp, #4               ; 020A42A8 04208de2
	add      r3, sp, #0               ; 020A42AC 00308de2
	str      r0, [sp]                 ; 020A42B0 00008de5
	bl       ActorGetPos              ; 020A42B4 f51c00eb
	ldr      r2, [sp, #4]             ; 020A42B8 04209de5
	add      r1, r6, r5, lsl #2       ; 020A42BC 051186e0
	str      r2, [r1, #0x78]          ; 020A42C0 782081e5
	ldr      r1, [sp]                 ; 020A42C4 00109de5
	add      r0, r6, r4, lsl #2       ; 020A42C8 040186e0
	str      r1, [r0, #0x78]          ; 020A42CC 781080e5
	add      sp, sp, #8               ; 020A42D0 08d08de2
	pop      {r4, r5, r6, pc}         ; 020A42D4 7080bde8


ScriptOp197::
; General logic (not yet identified)
; arm at 0x020A42D8, 0x64 bytes
; calls: ScriptGetContext, ScriptReadArg, ActorGetPos
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A42D8 f8402de9
	sub      sp, sp, #8               ; 020A42DC 08d04de2
	bl       ScriptGetContext         ; 020A42E0 06e2ffeb
	mov      r7, r0                   ; 020A42E4 0070a0e1
	bl       ScriptReadArg            ; 020A42E8 f5e1ffeb
	mov      r6, r0                   ; 020A42EC 0060a0e1
	bl       ScriptReadArg            ; 020A42F0 f3e1ffeb
	mov      r4, r0                   ; 020A42F4 0040a0e1
	bl       ScriptReadArg            ; 020A42F8 f1e1ffeb
	mov      r5, r0                   ; 020A42FC 0050a0e1
	bl       ScriptReadArg            ; 020A4300 efe1ffeb
	mov      r1, r4                   ; 020A4304 0410a0e1
	mov      r4, r0                   ; 020A4308 0040a0e1
	mov      r0, r6                   ; 020A430C 0600a0e1
	add      r2, sp, #4               ; 020A4310 04208de2
	add      r3, sp, #0               ; 020A4314 00308de2
	bl       ActorGetPos              ; 020A4318 dc1c00eb
	ldr      r2, [sp, #4]             ; 020A431C 04209de5
	add      r1, r7, r5, lsl #2       ; 020A4320 051187e0
	str      r2, [r1, #0x78]          ; 020A4324 782081e5
	ldr      r1, [sp]                 ; 020A4328 00109de5
	add      r0, r7, r4, lsl #2       ; 020A432C 040187e0
	str      r1, [r0, #0x78]          ; 020A4330 781080e5
	add      sp, sp, #8               ; 020A4334 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020A4338 f880bde8


ScriptOp186ObjCreate::
; General logic (not yet identified)
; arm at 0x020A433C, 0xD8 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_020AC8E4, Sub_0210FE40, ActorGetPos, ObjDestroy, ObjCreate, ScriptSub_0208BE60 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A433C 70402de9
	sub      sp, sp, #0x30            ; 020A4340 30d04de2
	bl       ScriptGetContext         ; 020A4344 ede1ffeb
	mov      r4, r0                   ; 020A4348 0040a0e1
	bl       ScriptReadArg            ; 020A434C dce1ffeb
	mov      r5, r0                   ; 020A4350 0050a0e1
	bl       ScriptReadArg            ; 020A4354 dae1ffeb
	bl       Sub_020AC8E4             ; 020A4358 612100eb
	ldr      r0, [r0, #0xc]           ; 020A435C 0c0090e5
	ldrsh    r0, [r0, #2]             ; 020A4360 f200d0e1
	bl       Sub_0210FE40             ; 020A4364 b5ae01eb
	mov      r1, r5                   ; 020A4368 0510a0e1
	mov      r6, #0                   ; 020A436C 0060a0e3
	mov      r5, r0                   ; 020A4370 0050a0e1
	mov      r0, r6                   ; 020A4374 0600a0e1
	add      r2, sp, #8               ; 020A4378 08208de2
	add      r3, sp, #4               ; 020A437C 04308de2
	bl       ActorGetPos              ; 020A4380 c21c00eb
	mov      r0, #0x65                ; 020A4384 6500a0e3
	str      r0, [sp, #0xc]           ; 020A4388 0c008de5
	ldr      r0, [sp, #4]             ; 020A438C 04009de5
	ldr      r1, [sp, #8]             ; 020A4390 08109de5
	sub      r0, r0, #8               ; 020A4394 080040e2
	str      r0, [sp, #0x14]          ; 020A4398 14008de5
	mov      r0, #0x11                ; 020A439C 1100a0e3
	strb     r0, [sp, #0x24]          ; 020A43A0 2400cde5
	mov      r0, #2                   ; 020A43A4 0200a0e3
	str      r1, [sp, #0x10]          ; 020A43A8 10108de5
	str      r6, [sp, #0x1c]          ; 020A43AC 1c608de5
	strb     r0, [sp, #0x25]          ; 020A43B0 2500cde5
	sub      r1, r0, #3               ; 020A43B4 031040e2
	ldr      r0, [r4, #0xa4]          ; 020A43B8 a40094e5
	cmp      r0, r1                   ; 020A43BC 010050e1
	beq      .loc_020A43C8            ; 020A43C0 0000000a
	bl       ObjDestroy               ; 020A43C4 7682ffeb
.loc_020A43C8:
	add      r0, sp, #0xc             ; 020A43C8 0c008de2
	mov      r1, #0                   ; 020A43CC 0010a0e3
	str      r0, [sp]                 ; 020A43D0 00008de5
	mov      r6, #0xb                 ; 020A43D4 0b60a0e3
	ldr      r0, [r5, #0x1c]          ; 020A43D8 1c0095e5
	mov      r2, r6                   ; 020A43DC 0620a0e1
	mov      r3, r1                   ; 020A43E0 0130a0e1
	bl       ObjCreate                ; 020A43E4 7081ffeb
	str      r0, [r4, #0xa4]          ; 020A43E8 a40084e5
	ldrsh    r0, [r5, #0x20]          ; 020A43EC f002d5e1
	sub      r1, r6, #0xc             ; 020A43F0 0c1046e2
	cmp      r0, r1                   ; 020A43F4 010050e1
	addeq    sp, sp, #0x30            ; 020A43F8 30d08d02
	popeq    {r4, r5, r6, pc}         ; 020A43FC 7080bd08
	bl       ScriptSub_0208BE60       ; 020A4400 969effeb
	ldrsh    r0, [r5, #0x20]          ; 020A4404 f002d5e1
	bl       Sub_0208C1D4             ; 020A4408 719fffeb
	add      sp, sp, #0x30            ; 020A440C 30d08de2
	pop      {r4, r5, r6, pc}         ; 020A4410 7080bde8


ScriptOp187::
; Uses multiply instructions
; Contains a loop
; arm at 0x020A4414, 0xA4 bytes
; calls: ScriptGetContext, ScriptReadArg, ActorGetPos
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020A4414 f04f2de9
	sub      sp, sp, #0x14            ; 020A4418 14d04de2
	bl       ScriptGetContext         ; 020A441C b7e1ffeb
	mov      r5, r0                   ; 020A4420 0050a0e1
	bl       ScriptReadArg            ; 020A4424 a6e1ffeb
	mov      r4, r0                   ; 020A4428 0040a0e1
	bl       ScriptReadArg            ; 020A442C a4e1ffeb
	mov      r7, r0                   ; 020A4430 0070a0e1
	bl       ScriptReadArg            ; 020A4434 a2e1ffeb
	mov      r6, r0                   ; 020A4438 0060a0e1
	ldr      r0, [pc, #0x120]         ; 020A443C 20019fe5
	mov      r8, #0                   ; 020A4440 0080a0e3
	add      sl, sp, #8               ; 020A4444 08a08de2
	mov      r3, #0xa                 ; 020A4448 0a30a0e3
.loc_020A444C:
	lsr      r1, r7, #0x1f            ; 020A444C a71fa0e1
	smull    r2, sb, r0, r7           ; 020A4450 9027c9e0
	add      sb, r1, sb, asr #2       ; 020A4454 499181e0
	smull    r1, r2, r3, sb           ; 020A4458 9319c2e0
	mov      r2, r7                   ; 020A445C 0720a0e1
	sub      sb, r7, r1               ; 020A4460 019047e0
	strb     sb, [sl, r8]             ; 020A4464 0890cae7
	smull    r1, r7, r0, r2           ; 020A4468 9012c7e0
	lsr      r1, r2, #0x1f            ; 020A446C a21fa0e1
	add      r8, r8, #1               ; 020A4470 018088e2
	adds     r7, r1, r7, asr #2       ; 020A4474 477191e0
	bne      .loc_020A444C            ; 020A4478 f3ffff1a
	mov      r7, #0                   ; 020A447C 0070a0e3
	mov      sb, #0xa                 ; 020A4480 0a90a0e3
	add      r2, sp, #4               ; 020A4484 04208de2
	add      r3, sp, #0               ; 020A4488 00308de2
	mov      r0, r7                   ; 020A448C 0700a0e1
	mov      r1, r4                   ; 020A4490 0410a0e1
	strb     sb, [sl, r8]             ; 020A4494 0890cae7
	bl       ActorGetPos              ; 020A4498 7c1c00eb
	add      r4, r8, #1               ; 020A449C 014088e2
	cmp      r4, #0                   ; 020A44A0 000054e3
	addle    sp, sp, #0x14            ; 020A44A4 14d08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A44A8 f08fbdd8
	mul      r0, r4, sb               ; 020A44AC 940900e0
	add      sb, r0, r0, lsr #31      ; 020A44B0 a09f80e0
	add      fp, sp, #8               ; 020A44B4 08b08de2


Sub_020A44B8::
; Uses multiply instructions
; arm at 0x020A44B8, 0xB0 bytes
; calls: Sub_0209D0A8, Sub_0209CDAC, Sub_0209D388, Sub_020A44B8
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 020A44B8 0500a0e1
	bl       Sub_0209D0A8             ; 020A44BC f9e2ffeb
	mov      sl, r0                   ; 020A44C0 00a0a0e1
	ldr      r0, [r5, #0x50]          ; 020A44C4 500095e5
	mov      r1, r6                   ; 020A44C8 0610a0e1
	mov      r2, #0x210               ; 020A44CC 212ea0e3
	bl       Sub_0209CDAC             ; 020A44D0 35e2ffeb
	add      r1, r5, sl, lsl #2       ; 020A44D4 0a1185e0
	mov      sl, r0                   ; 020A44D8 00a0a0e1
	str      sl, [r1, #0x30]          ; 020A44DC 30a081e5
	mov      r1, #0                   ; 020A44E0 0010a0e3
	add      r2, r7, r7, lsl #2       ; 020A44E4 072187e0
	bl       Sub_0209D388             ; 020A44E8 a6e3ffeb
	ldrsb    r2, [fp, r7]             ; 020A44EC d7209be1
	mov      r0, sl                   ; 020A44F0 0a00a0e1
	mov      r1, #3                   ; 020A44F4 0310a0e3
	bl       Sub_0209D388             ; 020A44F8 a2e3ffeb
	mov      r0, sl                   ; 020A44FC 0a00a0e1
	mov      r1, #4                   ; 020A4500 0410a0e3
	mov      r2, #0xa                 ; 020A4504 0a20a0e3
	bl       Sub_0209D388             ; 020A4508 9ee3ffeb
	ldr      ip, [sp, #4]             ; 020A450C 04c09de5
	sub      r3, r8, r7               ; 020A4510 073048e0
	mov      r2, #0xa                 ; 020A4514 0a20a0e3
	mla      r2, r3, r2, ip           ; 020A4518 93c222e0
	mov      r0, sl                   ; 020A451C 0a00a0e1
	mov      r1, #5                   ; 020A4520 0510a0e3
	sub      r2, r2, sb, asr #1       ; 020A4524 c92042e0
	bl       Sub_0209D388             ; 020A4528 96e3ffeb
	ldr      r2, [sp]                 ; 020A452C 00209de5
	mov      r0, sl                   ; 020A4530 0a00a0e1
	mov      r1, #6                   ; 020A4534 0610a0e3
	sub      r2, r2, #0x10            ; 020A4538 102042e2
	bl       Sub_0209D388             ; 020A453C 91e3ffeb
	mov      r0, sl                   ; 020A4540 0a00a0e1
	mov      r1, #7                   ; 020A4544 0710a0e3
	mov      r2, #0x10                ; 020A4548 1020a0e3
	bl       Sub_0209D388             ; 020A454C 8de3ffeb
	add      r7, r7, #1               ; 020A4550 017087e2
	cmp      r7, r4                   ; 020A4554 040057e1
	blt      Sub_020A44B8             ; 020A4558 d6ffffba
	add      sp, sp, #0x14            ; 020A455C 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A4560 f08fbde8
	.word    0x66666667          ; 020A4564


ScriptOp188::
; General logic (not yet identified)
; arm at 0x020A4568, 0x50 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_020AC8E4, Sub_0210FE40, ScriptSub_020A45B8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A4568 f8402de9
	bl       ScriptGetContext         ; 020A456C 63e1ffeb
	mov      r5, r0                   ; 020A4570 0050a0e1
	bl       ScriptReadArg            ; 020A4574 52e1ffeb
	mov      r6, r0                   ; 020A4578 0060a0e1
	bl       ScriptReadArg            ; 020A457C 50e1ffeb
	mov      r4, r0                   ; 020A4580 0040a0e1
	bl       ScriptReadArg            ; 020A4584 4ee1ffeb
	mov      r7, #0                   ; 020A4588 0070a0e3
	bl       Sub_020AC8E4             ; 020A458C d42000eb
	ldr      r0, [r0, #0xc]           ; 020A4590 0c0090e5
	ldrsh    r0, [r0, #2]             ; 020A4594 f200d0e1
	bl       Sub_0210FE40             ; 020A4598 28ae01eb
	cmp      r4, #0                   ; 020A459C 000054e3
	bne      ScriptSub_020A45B8       ; 020A45A0 0400001a
	ldrsh    r0, [r0, #0xc]           ; 020A45A4 fc00d0e1
	cmp      r0, #7                   ; 020A45A8 070050e3
	blt      ScriptSub_020A45B8       ; 020A45AC 010000ba
	cmp      r0, #0xf                 ; 020A45B0 0f0050e3
	movle    r7, #1                   ; 020A45B4 0170a0d3


ScriptSub_020A45B8::
; General logic (not yet identified)
; arm at 0x020A45B8, 0xC bytes
; called from 1 known site(s)
	.arm
	cmp      r7, #0                   ; 020A45B8 000057e3
	streq    r6, [r5, #0x54]          ; 020A45BC 54608505
	pop      {r3, r4, r5, r6, r7, pc} ; 020A45C0 f880bde8


ScriptOp189::
; General logic (not yet identified)
; arm at 0x020A45C4, 0x58 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020A45C4 18402de9
	sub      sp, sp, #0xc             ; 020A45C8 0cd04de2
	bl       ScriptReadArg            ; 020A45CC 3ce1ffeb
	mov      r4, r0                   ; 020A45D0 0040a0e1
	bl       ScriptGetContext         ; 020A45D4 49e1ffeb
	; func pointer
	ldr      r2, [pc, #0x30]          ; 020A45D8 30209fe5
	mov      r1, r0                   ; 020A45DC 0010a0e1
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 020A45E0 2c009fe5
	str      r2, [sp]                 ; 020A45E4 00208de5
	str      r0, [sp, #4]             ; 020A45E8 04008de5
	mov      r0, #1                   ; 020A45EC 0100a0e3
	ldr      r2, [pc, #0x20]          ; 020A45F0 20209fe5
	str      r0, [sp, #8]             ; 020A45F4 08008de5
	mov      r3, #3                   ; 020A45F8 0330a0e3
	bl       ScriptSub_020A3658       ; 020A45FC 15fcffeb
	str      r4, [r0, #0x50]          ; 020A4600 504080e5
	bl       ScriptClearRunFlag       ; 020A4604 41e1ffeb
	add      sp, sp, #0xc             ; 020A4608 0cd08de2
	pop      {r3, r4, pc}             ; 020A460C 1880bde8
	; func pointer -> Sub_020A461C
	.word    0x020A461C          ; 020A4610
	; func pointer -> Sub_020A4664
	.word    0x020A4664          ; 020A4614
	.word    0x41534156          ; 020A4618


Sub_020A461C::
; General logic (not yet identified)
; arm at 0x020A461C, 0x48 bytes
; calls: Sub_020A3640, Sub_02110CD0
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020A461C 00402de9
	sub      sp, sp, #0xc             ; 020A4620 0cd04de2
	mov      r0, #1                   ; 020A4624 0100a0e3
	bl       Sub_020A3640             ; 020A4628 04fcffeb
	mov      r2, #0                   ; 020A462C 0020a0e3
	mov      ip, #0xc                 ; 020A4630 0cc0a0e3
	mov      r3, #0xf                 ; 020A4634 0f30a0e3
	add      r1, sp, #0               ; 020A4638 00108de2
	add      r0, r0, #0x54            ; 020A463C 540080e2
	str      r2, [sp]                 ; 020A4640 00208de5
	str      r2, [sp, #4]             ; 020A4644 04208de5
	strb     ip, [sp, #8]             ; 020A4648 08c0cde5
	strb     r3, [sp, #9]             ; 020A464C 0930cde5
	strb     r2, [sp, #0xa]           ; 020A4650 0a20cde5
	strb     r2, [sp, #0xb]           ; 020A4654 0b20cde5
	bl       Sub_02110CD0             ; 020A4658 9cb101eb
	add      sp, sp, #0xc             ; 020A465C 0cd08de2
	ldm      sp!, {pc}                ; 020A4660 0080bde8


Sub_020A4664::
; General logic (not yet identified)
; arm at 0x020A4664, 0x24 bytes
; calls: Sub_020A3640
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A4664 10402de9
	mov      r4, #1                   ; 020A4668 0140a0e3
	mov      r0, r4                   ; 020A466C 0400a0e1
	bl       Sub_020A3640             ; 020A4670 f2fbffeb
	ldr      r0, [r0, #0x54]          ; 020A4674 540090e5
	cmp      r0, #0                   ; 020A4678 000050e3
	moveq    r4, #0                   ; 020A467C 0040a003
	mov      r0, r4                   ; 020A4680 0400a0e1
	pop      {r4, pc}                 ; 020A4684 1080bde8


ScriptOp198::
; General logic (not yet identified)
; arm at 0x020A4688, 0x4C bytes
; calls: ScriptGetContext, ScriptSub_020A3658, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020A4688 00402de9
	sub      sp, sp, #0xc             ; 020A468C 0cd04de2
	bl       ScriptGetContext         ; 020A4690 1ae1ffeb
	; func pointer
	ldr      r3, [pc, #0x2c]          ; 020A4694 2c309fe5
	mov      r1, r0                   ; 020A4698 0010a0e1
	mov      r0, #1                   ; 020A469C 0100a0e3
	; func pointer
	ldr      r2, [pc, #0x24]          ; 020A46A0 24209fe5
	str      r3, [sp]                 ; 020A46A4 00308de5
	str      r2, [sp, #4]             ; 020A46A8 04208de5
	ldr      r2, [pc, #0x1c]          ; 020A46AC 1c209fe5
	mov      r3, r0                   ; 020A46B0 0030a0e1
	str      r0, [sp, #8]             ; 020A46B4 08008de5
	bl       ScriptSub_020A3658       ; 020A46B8 e6fbffeb
	bl       ScriptClearRunFlag       ; 020A46BC 13e1ffeb
	add      sp, sp, #0xc             ; 020A46C0 0cd08de2
	ldm      sp!, {pc}                ; 020A46C4 0080bde8
	; func pointer -> CacheMpu_020A46D4
	.word    0x020A46D4          ; 020A46C8
	; func pointer -> Sub_020A46EC
	.word    0x020A46EC          ; 020A46CC
	.word    0x5F445357          ; 020A46D0


CacheMpu_020A46D4::
; General logic (not yet identified)
; arm at 0x020A46D4, 0x18 bytes, class: cache_mpu
; calls: Sub_020A3640, CacheMpu_02117104
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A46D4 08402de9
	mov      r0, #1                   ; 020A46D8 0100a0e3
	bl       Sub_020A3640             ; 020A46DC d7fbffeb
	add      r0, r0, #0x50            ; 020A46E0 500080e2
	bl       CacheMpu_02117104        ; 020A46E4 86ca01eb
	pop      {r3, pc}                 ; 020A46E8 0880bde8


Sub_020A46EC::
; General logic (not yet identified)
; arm at 0x020A46EC, 0x24 bytes
; calls: Sub_020A3640
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A46EC 10402de9
	mov      r4, #1                   ; 020A46F0 0140a0e3
	mov      r0, r4                   ; 020A46F4 0400a0e1
	bl       Sub_020A3640             ; 020A46F8 d0fbffeb
	ldr      r0, [r0, #0x50]          ; 020A46FC 500090e5
	cmp      r0, #1                   ; 020A4700 010050e3
	movne    r4, #0                   ; 020A4704 0040a013
	mov      r0, r4                   ; 020A4708 0400a0e1
	pop      {r4, pc}                 ; 020A470C 1080bde8


ScriptOp193::
; General logic (not yet identified)
; arm at 0x020A4710, 0x98 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0208AFC0, Sub_0208ACB4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020A4710 f84f2de9
	sub      sp, sp, #8               ; 020A4714 08d04de2
	bl       ScriptGetContext         ; 020A4718 f8e0ffeb
	mov      r5, r0                   ; 020A471C 0050a0e1
	bl       ScriptReadArg            ; 020A4720 e7e0ffeb
	mov      r6, r0                   ; 020A4724 0060a0e1
	bl       ScriptReadArg            ; 020A4728 e5e0ffeb
	mov      r4, r0                   ; 020A472C 0040a0e1
	bl       ScriptReadArg            ; 020A4730 e3e0ffeb
	mov      r7, r0                   ; 020A4734 0070a0e1
	bl       ScriptReadArg            ; 020A4738 e1e0ffeb
	mov      fp, r0                   ; 020A473C 00b0a0e1
	bl       ScriptReadArg            ; 020A4740 dfe0ffeb
	mov      r8, r0                   ; 020A4744 0080a0e1
	bl       ScriptReadArg            ; 020A4748 dde0ffeb
	mov      sb, r0                   ; 020A474C 0090a0e1
	bl       ScriptReadArg            ; 020A4750 dbe0ffeb
	mov      sl, r0                   ; 020A4754 00a0a0e1
	bl       ScriptReadArg            ; 020A4758 d9e0ffeb
	cmp      r4, #1                   ; 020A475C 010054e3
	mov      r4, r0                   ; 020A4760 0040a0e1
	add      r0, r5, r6, lsl #2       ; 020A4764 060185e0
	ldr      r0, [r0, #0xcc]          ; 020A4768 cc0090e5
	orreq    r7, r7, #2               ; 020A476C 02708703
	cmp      r0, #0                   ; 020A4770 000050e3
	beq      .loc_020A477C            ; 020A4774 0000000a
	bl       Sub_0208AFC0             ; 020A4778 109affeb
.loc_020A477C:
	str      sl, [sp]                 ; 020A477C 00a08de5
	mov      r0, r7                   ; 020A4780 0700a0e1
	mov      r1, fp                   ; 020A4784 0b10a0e1
	mov      r2, r8                   ; 020A4788 0820a0e1
	mov      r3, sb                   ; 020A478C 0930a0e1
	str      r4, [sp, #4]             ; 020A4790 04408de5
	bl       Sub_0208ACB4             ; 020A4794 4699ffeb
	add      r1, r5, r6, lsl #2       ; 020A4798 061185e0
	str      r0, [r1, #0xcc]          ; 020A479C cc0081e5
	add      sp, sp, #8               ; 020A47A0 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A47A4 f88fbde8


ScriptOp194::
; General logic (not yet identified)
; arm at 0x020A47A8, 0x3C bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0208AFC0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A47A8 38402de9
	bl       ScriptGetContext         ; 020A47AC d3e0ffeb
	mov      r5, r0                   ; 020A47B0 0050a0e1
	bl       ScriptReadArg            ; 020A47B4 c2e0ffeb
	mov      r4, r0                   ; 020A47B8 0040a0e1
	add      r0, r5, r4, lsl #2       ; 020A47BC 040185e0
	ldr      r0, [r0, #0xcc]          ; 020A47C0 cc0090e5
	cmp      r0, #0                   ; 020A47C4 000050e3
	popeq    {r3, r4, r5, pc}         ; 020A47C8 3880bd08
	bl       Sub_0208AFC0             ; 020A47CC fb99ffeb
	cmp      r0, #0                   ; 020A47D0 000050e3
	addne    r0, r5, r4, lsl #2       ; 020A47D4 04018510
	movne    r1, #0                   ; 020A47D8 0010a013
	strne    r1, [r0, #0xcc]          ; 020A47DC cc108015
	pop      {r3, r4, r5, pc}         ; 020A47E0 3880bde8


ScriptOp195::
; General logic (not yet identified)
; arm at 0x020A47E4, 0x50 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0208AF4C, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A47E4 38402de9
	bl       ScriptGetContext         ; 020A47E8 c4e0ffeb
	mov      r5, r0                   ; 020A47EC 0050a0e1
	bl       ScriptReadArg            ; 020A47F0 b3e0ffeb
	mov      r4, r0                   ; 020A47F4 0040a0e1
	add      r0, r5, r4, lsl #2       ; 020A47F8 040185e0
	ldr      r0, [r0, #0xcc]          ; 020A47FC cc0090e5
	cmp      r0, #0                   ; 020A4800 000050e3
	popeq    {r3, r4, r5, pc}         ; 020A4804 3880bd08
	bl       Sub_0208AF4C             ; 020A4808 cf99ffeb
	cmp      r0, #0                   ; 020A480C 000050e3
	addeq    r0, r5, r4, lsl #2       ; 020A4810 04018500
	moveq    r1, #0                   ; 020A4814 0010a003
	streq    r1, [r0, #0xcc]          ; 020A4818 cc108005
	popeq    {r3, r4, r5, pc}         ; 020A481C 3880bd08
	ldr      r0, [r5, #0x54]          ; 020A4820 540095e5
	sub      r0, r0, #8               ; 020A4824 080040e2
	str      r0, [r5, #0x54]          ; 020A4828 540085e5
	bl       ScriptClearRunFlag       ; 020A482C b7e0ffeb
	pop      {r3, r4, r5, pc}         ; 020A4830 3880bde8


Sub_020A4834::
; General logic (not yet identified)
; arm at 0x020A4834, 0x64 bytes
; calls: Sub_0209F9F4, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A4834 10402de9
	mov      r4, r0                   ; 020A4838 0040a0e1
	bl       Sub_0209F9F4             ; 020A483C 6cecffeb
	cmp      r4, #0                   ; 020A4840 000054e3
	beq      .loc_020A484C            ; 020A4844 0000000a
	bl       AllocCountDec            ; 020A4848 3856ffeb
.loc_020A484C:
	ldr      r0, [pc, #0xc]           ; 020A484C 0c009fe5
	mov      r1, r4                   ; 020A4850 0410a0e1
	ldr      r0, [r0]                 ; 020A4854 000090e5
	bl       HeapFree                 ; 020A4858 a70ffeeb
	pop      {r4, pc}                 ; 020A485C 1080bde8
	.word    0x02173614          ; 020A4860
	.word    0xE59F2008          ; 020A4864
	.word    0xE5820020          ; 020A4868
	.word    0xE5821024          ; 020A486C
	.word    0xE12FFF1E          ; 020A4870
	.word    0x022328F0          ; 020A4874
	.word    0xE12FFF1E          ; 020A4878
	.word    0xE12FFF1E          ; 020A487C
	.word    0xE12FFF1E          ; 020A4880
	.word    0xE12FFF1E          ; 020A4884
	.word    0xE12FFF1E          ; 020A4888
	.word    0xE12FFF1E          ; 020A488C
	.word    0xE12FFF1E          ; 020A4890
	.word    0xE12FFF1E          ; 020A4894


Sub_020A4898::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020A4898, 0x28 bytes
; called from 7 known site(s)
	.arm
	cmp      r0, #0xf                 ; 020A4898 0f0050e3
	movgt    r0, #0xf                 ; 020A489C 0f00a0c3
	bgt      .loc_020A48AC            ; 020A48A0 010000ca
	cmp      r0, #0                   ; 020A48A4 000050e3
	movlt    r0, #0                   ; 020A48A8 0000a0b3
.loc_020A48AC:
	; ptr 0x021533DC
	ldr      r2, [pc, #8]             ; 020A48AC 08209fe5
	mov      r1, #0x28                ; 020A48B0 2810a0e3
	mla      r0, r1, r0, r2           ; 020A48B4 912020e0
	bx       lr                       ; 020A48B8 1eff2fe1
	.word    0x021533DC          ; 020A48BC


Sub_020A48C0::
; General logic (not yet identified)
; arm at 0x020A48C0, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020A48C0 0f002de9


MsgCountPageChars::
; msg_count_page_chars(text, max_lines, out_count): counts the characters of
; the next page (up to max_lines lines), skipping ^X escapes and ~xx pairs;
; used by msg_box_task state 0xC8.
; arm at 0x020A48C4, 0x7C bytes
; calls: TextNextChar
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A48C4 f0412de9
	mov      r5, #0                   ; 020A48C8 0050a0e3
	mov      r8, r1                   ; 020A48CC 0180a0e1
	mov      r7, r2                   ; 020A48D0 0270a0e1
	mov      r6, r5                   ; 020A48D4 0560a0e1
	add      r4, sp, #0x18            ; 020A48D8 18408de2
.loc_020A48DC:
	mov      r0, r4                   ; 020A48DC 0400a0e1
	bl       TextNextChar             ; 020A48E0 5228feeb
	cmp      r0, #0x5e                ; 020A48E4 5e0050e3
	beq      .loc_020A48DC            ; 020A48E8 fbffff0a
	cmp      r0, #0x7e                ; 020A48EC 7e0050e3
	bne      .loc_020A4908            ; 020A48F0 0400001a
	mov      r0, r4                   ; 020A48F4 0400a0e1
	bl       TextNextChar             ; 020A48F8 4c28feeb
	mov      r0, r4                   ; 020A48FC 0400a0e1
	bl       TextNextChar             ; 020A4900 4a28feeb
	b        .loc_020A48DC            ; 020A4904 f4ffffea
.loc_020A4908:
	cmp      r0, #0                   ; 020A4908 000050e3
	beq      .loc_020A492C            ; 020A490C 0600000a
	cmp      r0, #0xa                 ; 020A4910 0a0050e3
	bne      .loc_020A4924            ; 020A4914 0200001a
	add      r6, r6, #1               ; 020A4918 016086e2
	cmp      r6, r8                   ; 020A491C 080056e1
	bge      .loc_020A492C            ; 020A4920 010000aa
.loc_020A4924:
	add      r5, r5, #1               ; 020A4924 015085e2
	b        .loc_020A48DC            ; 020A4928 ebffffea
.loc_020A492C:
	str      r5, [r7]                 ; 020A492C 005087e5
	ldr      r0, [sp, #0x18]          ; 020A4930 18009de5
	pop      {r4, r5, r6, r7, r8, lr} ; 020A4934 f041bde8
	add      sp, sp, #0x10            ; 020A4938 10d08de2
	bx       lr                       ; 020A493C 1eff2fe1


MsgExpandEscapes::
; Contains a loop
; arm at 0x020A4940, 0x224 bytes
; calls: TextNextChar, GetPlayerNamePtr, MsgSub_020ADA0C, Sub_020A51B8, MsgAppendString
; called from 28 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020A4940 f84f2de9
	sub      sp, sp, #8               ; 020A4944 08d04de2
	ldr      fp, [pc, #0x208]         ; 020A4948 08b29fe5
	mov      sb, r1                   ; 020A494C 0190a0e1
	mov      r8, r2                   ; 020A4950 0280a0e1
	str      r0, [sp, #4]             ; 020A4954 04008de5
	mov      r7, #0                   ; 020A4958 0070a0e3
	add      r6, sp, #4               ; 020A495C 04608de2
	mov      r5, #1                   ; 020A4960 0150a0e3
	mov      sl, #0xc                 ; 020A4964 0ca0a0e3
	mvn      r4, #0                   ; 020A4968 0040e0e3
.loc_020A496C:
	cmp      r7, r8, lsl #1           ; 020A496C 880057e1
	addge    r0, sb, r8               ; 020A4970 080089a0
	movge    r1, #0                   ; 020A4974 0010a0a3
	strbge   r1, [r0, #-1]            ; 020A4978 011040a5
	bge      .loc_020A4B4C            ; 020A497C 720000aa
	mov      r0, r6                   ; 020A4980 0600a0e1
	bl       TextNextChar             ; 020A4984 2928feeb
	cmp      r0, #0x5e                ; 020A4988 5e0050e3
	bne      .loc_020A4AFC            ; 020A498C 5a00001a
	mov      r0, r6                   ; 020A4990 0600a0e1
	bl       TextNextChar             ; 020A4994 2528feeb
	cmp      r0, #0x6e                ; 020A4998 6e0050e3
	bgt      .loc_020A4A60            ; 020A499C 2f0000ca
	bge      .loc_020A4ACC            ; 020A49A0 490000aa
	cmp      r0, #0x62                ; 020A49A4 620050e3
	bgt      .loc_020A4A54            ; 020A49A8 290000ca
	bge      .loc_020A4AAC            ; 020A49AC 3e0000aa
	sub      r1, r0, #0x30            ; 020A49B0 301040e2
	cmp      r1, #0x24                ; 020A49B4 240051e3
	addls    pc, pc, r1, lsl #2       ; 020A49B8 01f18f90
	b        .loc_020A496C            ; 020A49BC eaffffea
	.word    0xEA000045          ; 020A49C0
	.word    0xEA000044          ; 020A49C4
	.word    0xEA000043          ; 020A49C8
	.word    0xEA000042          ; 020A49CC
	.word    0xEA000041          ; 020A49D0
	.word    0xEA000040          ; 020A49D4
	.word    0xEA00003F          ; 020A49D8
	.word    0xEA00003E          ; 020A49DC
	.word    0xEA00003D          ; 020A49E0
	.word    0xEA00003C          ; 020A49E4
	.word    0xEAFFFFDF          ; 020A49E8
	.word    0xEAFFFFDE          ; 020A49EC
	.word    0xEAFFFFDD          ; 020A49F0
	.word    0xEAFFFFDC          ; 020A49F4
	.word    0xEAFFFFDB          ; 020A49F8
	.word    0xEAFFFFDA          ; 020A49FC
	.word    0xEAFFFFD9          ; 020A4A00
	.word    0xEAFFFFD8          ; 020A4A04
	.word    0xEA000027          ; 020A4A08
	.word    0xEAFFFFD6          ; 020A4A0C
	.word    0xEAFFFFD5          ; 020A4A10
	.word    0xEAFFFFD4          ; 020A4A14
	.word    0xEAFFFFD3          ; 020A4A18
	.word    0xEAFFFFD2          ; 020A4A1C
	.word    0xEAFFFFD1          ; 020A4A20
	.word    0xEA000024          ; 020A4A24
	.word    0xEAFFFFCF          ; 020A4A28
	.word    0xEAFFFFCE          ; 020A4A2C
	.word    0xEAFFFFCD          ; 020A4A30
	.word    0xEAFFFFCC          ; 020A4A34
	.word    0xEA000023          ; 020A4A38
	.word    0xEAFFFFCA          ; 020A4A3C
	.word    0xEA00000D          ; 020A4A40
	.word    0xEAFFFFC8          ; 020A4A44
	.word    0xEAFFFFC7          ; 020A4A48
	.word    0xEAFFFFC6          ; 020A4A4C
	.word    0xEA00000B          ; 020A4A50
.loc_020A4A54:
	cmp      r0, #0x69                ; 020A4A54 690050e3
	beq      .loc_020A4ABC            ; 020A4A58 1700000a
	b        .loc_020A496C            ; 020A4A5C c2ffffea
.loc_020A4A60:
	cmp      r0, #0x70                ; 020A4A60 700050e3
	bgt      .loc_020A4A70            ; 020A4A64 010000ca
	bge      .loc_020A4A7C            ; 020A4A68 030000aa
	b        .loc_020A496C            ; 020A4A6C beffffea
.loc_020A4A70:
	cmp      r0, #0x74                ; 020A4A70 740050e3
	beq      .loc_020A4A84            ; 020A4A74 0200000a
	b        .loc_020A496C            ; 020A4A78 bbffffea
.loc_020A4A7C:
	bl       GetPlayerNamePtr         ; 020A4A7C 052400eb
	b        .loc_020A4AE4            ; 020A4A80 170000ea
.loc_020A4A84:
	bl       MsgSub_020ADA0C          ; 020A4A84 e02300eb
	cmp      r1, r4                   ; 020A4A88 040051e1
	cmpeq    r0, r4                   ; 020A4A8C 04005001
	beq      .loc_020A496C            ; 020A4A90 b5ffff0a
	mov      r2, sl                   ; 020A4A94 0a20a0e1
	add      r3, sb, r7               ; 020A4A98 073089e0
	str      r5, [sp]                 ; 020A4A9C 00508de5
	bl       Sub_020A51B8             ; 020A4AA0 c40100eb
	add      r7, r7, #0x18            ; 020A4AA4 187087e2
	b        .loc_020A496C            ; 020A4AA8 afffffea
.loc_020A4AAC:
	mov      r0, sb                   ; 020A4AAC 0900a0e1
	mov      r1, r7                   ; 020A4AB0 0710a0e1
	mov      r2, fp                   ; 020A4AB4 0b20a0e1
	b        .loc_020A4AD8            ; 020A4AB8 060000ea
.loc_020A4ABC:
	mov      r0, sb                   ; 020A4ABC 0900a0e1
	mov      r1, r7                   ; 020A4AC0 0710a0e1
	ldr      r2, [pc, #0x90]          ; 020A4AC4 90209fe5
	b        .loc_020A4AD8            ; 020A4AC8 020000ea
.loc_020A4ACC:
	ldr      r2, [pc, #0x8c]          ; 020A4ACC 8c209fe5
	mov      r0, sb                   ; 020A4AD0 0900a0e1
	mov      r1, r7                   ; 020A4AD4 0710a0e1
.loc_020A4AD8:
	b        .loc_020A4AF0            ; 020A4AD8 040000ea
	.word    0xE1A00001          ; 020A4ADC
	.word    0xEB0001AF          ; 020A4AE0
.loc_020A4AE4:
	mov      r2, r0                   ; 020A4AE4 0020a0e1
	mov      r0, sb                   ; 020A4AE8 0900a0e1
	mov      r1, r7                   ; 020A4AEC 0710a0e1
.loc_020A4AF0:
	bl       MsgAppendString          ; 020A4AF0 1b0000eb
	mov      r7, r0                   ; 020A4AF4 0070a0e1
	b        .loc_020A496C            ; 020A4AF8 9bffffea
.loc_020A4AFC:
	cmp      r0, #0x7e                ; 020A4AFC 7e0050e3
	bne      .loc_020A4B18            ; 020A4B00 0400001a
	mov      r0, r6                   ; 020A4B04 0600a0e1
	bl       TextNextChar             ; 020A4B08 c827feeb
	mov      r0, r6                   ; 020A4B0C 0600a0e1
	bl       TextNextChar             ; 020A4B10 c627feeb
	b        .loc_020A496C            ; 020A4B14 94ffffea
.loc_020A4B18:
	cmp      r0, #0                   ; 020A4B18 000050e3
	asreq    r1, r0, #8               ; 020A4B1C 4014a001
	strbeq   r1, [sb, r7]             ; 020A4B20 0710c907
	addeq    r1, sb, r7               ; 020A4B24 07108900
	strbeq   r0, [r1, #1]             ; 020A4B28 0100c105
	beq      .loc_020A4B4C            ; 020A4B2C 0600000a
	tst      r0, #0xff00              ; 020A4B30 ff0c10e3
	asrne    r1, r0, #8               ; 020A4B34 4014a011
	strbne   r1, [sb, r7]             ; 020A4B38 0710c917
	addne    r7, r7, #1               ; 020A4B3C 01708712
	strb     r0, [sb, r7]             ; 020A4B40 0700c9e7
	add      r7, r7, #1               ; 020A4B44 017087e2
	b        .loc_020A496C            ; 020A4B48 87ffffea
.loc_020A4B4C:
	mov      r0, #0                   ; 020A4B4C 0000a0e3
	add      sp, sp, #8               ; 020A4B50 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A4B54 f88fbde8
	.word    0x02232974          ; 020A4B58
	.word    0x0223294A          ; 020A4B5C
	.word    0x02232920          ; 020A4B60


MsgAppendString::
; Contains a loop
; arm at 0x020A4B64, 0x50 bytes
; calls: TextNextChar
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020A4B64 78402de9
	sub      sp, sp, #4               ; 020A4B68 04d04de2
	mov      r6, r0                   ; 020A4B6C 0060a0e1
	mov      r5, r1                   ; 020A4B70 0150a0e1
	str      r2, [sp]                 ; 020A4B74 00208de5
	add      r4, sp, #0               ; 020A4B78 00408de2
.loc_020A4B7C:
	mov      r0, r4                   ; 020A4B7C 0400a0e1
	bl       TextNextChar             ; 020A4B80 aa27feeb
	cmp      r0, #0                   ; 020A4B84 000050e3
	beq      .loc_020A4BA8            ; 020A4B88 0600000a
	tst      r0, #0xff00              ; 020A4B8C ff0c10e3
	asrne    r1, r0, #8               ; 020A4B90 4014a011
	strbne   r1, [r6, r5]             ; 020A4B94 0510c617
	addne    r5, r5, #1               ; 020A4B98 01508512
	strb     r0, [r6, r5]             ; 020A4B9C 0500c6e7
	add      r5, r5, #1               ; 020A4BA0 015085e2
	b        .loc_020A4B7C            ; 020A4BA4 f4ffffea
.loc_020A4BA8:
	mov      r0, r5                   ; 020A4BA8 0500a0e1
	add      sp, sp, #4               ; 020A4BAC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A4BB0 7880bde8


ScriptSub_020A4BB4::
; General logic (not yet identified)
; arm at 0x020A4BB4, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020A4BB4 0f002de9


MsgBoxTaskCreate::
; General logic (not yet identified)
; arm at 0x020A4BB8, 0x9C bytes
; calls: TaskCreate
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A4BB8 38402de9
	mov      r4, r0                   ; 020A4BBC 0040a0e1
	mov      r5, r1                   ; 020A4BC0 0150a0e1
	; func pointer
	ldr      r0, [pc, #0x74]          ; 020A4BC4 74009fe5
	mov      r1, r3                   ; 020A4BC8 0310a0e1
	bl       TaskCreate               ; 020A4BCC 1651ffeb
	; func pointer
	ldr      r3, [pc, #0x6c]          ; 020A4BD0 6c309fe5
	mov      r2, #0                   ; 020A4BD4 0020a0e3
	ldr      r1, [pc, #0x68]          ; 020A4BD8 68109fe5
	str      r3, [r0, #0x10]          ; 020A4BDC 103080e5
	str      r1, [r0, #0x1c]          ; 020A4BE0 1c1080e5
	str      r2, [r0, #0x20]          ; 020A4BE4 202080e5
	sub      r1, r2, #1               ; 020A4BE8 011042e2
	str      r1, [r0, #0x24]          ; 020A4BEC 241080e5
	str      r2, [r0, #0x30]          ; 020A4BF0 302080e5
	.thumb
.loc_020A4BF4:
	str      r4, [r7, r0]             ; 020A4BF4 3c50
	b        .loc_020A46FA            ; 020A4BF6 80e5
	.word    0xE1DD21B8          ; 020A4BF8
	.word    0xE5804034          ; 020A4BFC
	.word    0xE1DD11BA          ; 020A4C00
	.word    0xE1C026B0          ; 020A4C04
	.word    0xE59FC03C          ; 020A4C08
	.word    0xE1C016B2          ; 020A4C0C
	.word    0xE594E008          ; 020A4C10
	.word    0xE3A01028          ; 020A4C14
	.word    0xE580E02C          ; 020A4C18
	.word    0xE594300C          ; 020A4C1C
	.word    0xE59F2028          ; 020A4C20
	.word    0xE021C193          ; 020A4C24
	.word    0xE5801064          ; 020A4C28
	.word    0xE5900014          ; 020A4C2C
	.word    0xE782010E          ; 020A4C30
	.word    0xE8BD4038          ; 020A4C34
	.word    0xE28DD010          ; 020A4C38
	.word    0xE12FFF1E          ; 020A4C3C
	; func pointer -> MsgBoxTask
	.word    0x020A4C54          ; 020A4C40
	; func pointer -> Sub_020A5044
	.word    0x020A5044          ; 020A4C44
	.word    0x4D534754          ; 020A4C48
	.word    0x021533DC          ; 020A4C4C
	.word    0x02232918          ; 020A4C50


MsgBoxTask::
; msg_box_task: per-frame state machine of a dialogue message box. State 0
; allocates a 0x800 buffer and expands the message with msg_expand_escapes;
; 0xC8 counts the characters of the current page (msg_count_page_chars) and
; stores the per-frame reveal count at task+0x5C; 0xC9 draws the page with
; Sub_0208927C(window, 0, 0, first_char, count, text) every 4 frames and
; advances task+0x38 by the count until the draw reports 0x40000000 (page
; done); 0xCA/0x190/0x1A4 handle the "next page" arrow and waiting for a
; button.
; arm at 0x020A4C54, 0x3F0 bytes
; calls: Thunk_0207A3C0, Thunk_0207A3B0, TaskGetCurrent, HeapAlloc, AllocCountInc, MsgExpandEscapes, Sub_020892D0, Sub_020A48C0 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A4C54 70402de9
	sub      sp, sp, #8               ; 020A4C58 08d04de2
	mov      r4, #0                   ; 020A4C5C 0040a0e3
	bl       Thunk_0207A3C0           ; 020A4C60 d655ffeb
	mov      r6, r0                   ; 020A4C64 0060a0e1
	bl       Thunk_0207A3B0           ; 020A4C68 d055ffeb
	bl       TaskGetCurrent           ; 020A4C6C 3351ffeb
	mov      r5, r0                   ; 020A4C70 0050a0e1
	ldr      r1, [r5, #0x24]          ; 020A4C74 241095e5
	mvn      r0, #0                   ; 020A4C78 0000e0e3
	cmp      r1, r0                   ; 020A4C7C 000051e1
	strne    r1, [r5, #0x20]          ; 020A4C80 20108515
	strne    r0, [r5, #0x24]          ; 020A4C84 24008515
	ldr      r1, [r5, #0x20]          ; 020A4C88 201095e5
	cmp      r1, #0x190               ; 020A4C8C 190e51e3
	bgt      .loc_020A4CE0            ; 020A4C90 120000ca
	bge      .loc_020A4ED4            ; 020A4C94 8e0000aa
	cmp      r1, #0                   ; 020A4C98 000051e3
	bgt      .loc_020A4CAC            ; 020A4C9C 020000ca
	beq      .loc_020A4D14            ; 020A4CA0 1b00000a
	add      sp, sp, #8               ; 020A4CA4 08d08de2
	pop      {r4, r5, r6, pc}         ; 020A4CA8 7080bde8
.loc_020A4CAC:
	cmp      r1, #0xca                ; 020A4CAC ca0051e3
	addgt    sp, sp, #8               ; 020A4CB0 08d08dc2
	popgt    {r4, r5, r6, pc}         ; 020A4CB4 7080bdc8
	cmp      r1, #0xc8                ; 020A4CB8 c80051e3
	addlt    sp, sp, #8               ; 020A4CBC 08d08db2
	poplt    {r4, r5, r6, pc}         ; 020A4CC0 7080bdb8
	beq      .loc_020A4D6C            ; 020A4CC4 2800000a
	cmp      r1, #0xc9                ; 020A4CC8 c90051e3
	beq      .loc_020A4DC4            ; 020A4CCC 3c00000a
	cmp      r1, #0xca                ; 020A4CD0 ca0051e3
	beq      .loc_020A4EAC            ; 020A4CD4 7400000a
	add      sp, sp, #8               ; 020A4CD8 08d08de2
	pop      {r4, r5, r6, pc}         ; 020A4CDC 7080bde8
.loc_020A4CE0:
	cmp      r1, #0x1a4               ; 020A4CE0 690f51e3
	bgt      .loc_020A4D00            ; 020A4CE4 050000ca
	bge      .loc_020A5008            ; 020A4CE8 c60000aa
	ldr      r0, [pc, #0x344]         ; 020A4CEC 44039fe5
	cmp      r1, r0                   ; 020A4CF0 000051e1
	beq      .loc_020A4FC8            ; 020A4CF4 b300000a
	add      sp, sp, #8               ; 020A4CF8 08d08de2
	pop      {r4, r5, r6, pc}         ; 020A4CFC 7080bde8
.loc_020A4D00:
	ldr      r0, [pc, #0x334]         ; 020A4D00 34039fe5
	cmp      r1, r0                   ; 020A4D04 000051e1
	beq      .loc_020A5028            ; 020A4D08 c600000a
	add      sp, sp, #8               ; 020A4D0C 08d08de2
	pop      {r4, r5, r6, pc}         ; 020A4D10 7080bde8
.loc_020A4D14:
	ldr      r0, [pc, #0x324]         ; 020A4D14 24039fe5
	mov      r1, #0x800               ; 020A4D18 021ba0e3
	ldr      r0, [r0]                 ; 020A4D1C 000090e5
	mov      r2, #4                   ; 020A4D20 0420a0e3
	bl       HeapAlloc                ; 020A4D24 680efeeb
	movs     r6, r0                   ; 020A4D28 0060b0e1
	beq      .loc_020A4D34            ; 020A4D2C 0000000a
	bl       AllocCountInc            ; 020A4D30 f854ffeb
.loc_020A4D34:
	str      r6, [r5, #0x40]          ; 020A4D34 406085e5
	ldr      r0, [r5, #0x3c]          ; 020A4D38 3c0095e5
	mov      r1, r6                   ; 020A4D3C 0610a0e1
	mov      r2, #0x400               ; 020A4D40 012ba0e3
	bl       MsgExpandEscapes         ; 020A4D44 fdfeffeb
	str      r4, [r5, #0x28]          ; 020A4D48 284085e5
	str      r4, [r5, #0x38]          ; 020A4D4C 384085e5
	str      r4, [r5, #0x30]          ; 020A4D50 304085e5
	ldr      r1, [r5, #0x40]          ; 020A4D54 401095e5
	mov      r0, #0xc8                ; 020A4D58 c800a0e3
	str      r1, [r5, #0x44]          ; 020A4D5C 441085e5
	add      sp, sp, #8               ; 020A4D60 08d08de2
	str      r0, [r5, #0x24]          ; 020A4D64 240085e5
	pop      {r4, r5, r6, pc}         ; 020A4D68 7080bde8
.loc_020A4D6C:
	ldr      r0, [r5, #0x34]          ; 020A4D6C 340095e5
	ldr      r6, [r0, #0x24]          ; 020A4D70 246090e5
	mov      r0, r6                   ; 020A4D74 0600a0e1
	bl       Sub_020892D0             ; 020A4D78 5491ffeb
	ldrh     r1, [r6, #0x1e]          ; 020A4D7C be11d6e1
	ldr      r0, [r5, #0x44]          ; 020A4D80 440095e5
	add      r2, r5, #0x58            ; 020A4D84 582085e2
	lsr      r1, r1, #1               ; 020A4D88 a110a0e1
	bl       Sub_020A48C0             ; 020A4D8C cbfeffeb
	str      r0, [r5, #0x48]          ; 020A4D90 480085e5
	str      r4, [r5, #0x38]          ; 020A4D94 384085e5
	ldr      r0, [r5, #0x64]          ; 020A4D98 640095e5
	add      sp, sp, #8               ; 020A4D9C 08d08de2
	ldr      r0, [r0, #0x24]          ; 020A4DA0 240090e5
	tst      r0, #8                   ; 020A4DA4 080010e3
	; Reveal count per frame for the page (stored at task+0x5C): -1 (draw the whole page at once) when the window flag 0x8 is set, otherwise 1 character. Patched to always -1 for instant text (patches/30_instant_text.py).
	subne    r0, r4, #1               ; 020A4DA8 01004412
	moveq    r0, #1                   ; 020A4DAC 0100a003
	str      r0, [r5, #0x5c]          ; 020A4DB0 5c0085e5
	ldr      r0, [r5, #0x20]          ; 020A4DB4 200095e5
	add      r0, r0, #1               ; 020A4DB8 010080e2
	str      r0, [r5, #0x24]          ; 020A4DBC 240085e5
	pop      {r4, r5, r6, pc}         ; 020A4DC0 7080bde8
.loc_020A4DC4:
	tst      r6, #3                   ; 020A4DC4 030016e3
	bne      .loc_020A4DD8            ; 020A4DC8 0200001a
	bl       Thunk_0207B370           ; 020A4DCC 6759ffeb
	cmp      r0, #0                   ; 020A4DD0 000050e3
	beq      .loc_020A4DF8            ; 020A4DD4 0700000a
.loc_020A4DD8:
	ldr      r0, [r5, #0x34]          ; 020A4DD8 340095e5
	ldr      r0, [r0]                 ; 020A4DDC 000090e5
	tst      r0, #0x4000              ; 020A4DE0 010910e3
	streq    r4, [r5, #0x30]          ; 020A4DE4 30408505
	ldreq    r1, [r5, #0x58]          ; 020A4DE8 58109505
	ldreq    r0, [r5, #0x38]          ; 020A4DEC 38009505
	subeq    r0, r1, r0               ; 020A4DF0 00004100
	streq    r0, [r5, #0x5c]          ; 020A4DF4 5c008505
.loc_020A4DF8:
	ldr      r0, [r5, #0x30]          ; 020A4DF8 300095e5
	cmp      r0, #0                   ; 020A4DFC 000050e3
	subgt    r0, r0, #1               ; 020A4E00 010040c2
	addgt    sp, sp, #8               ; 020A4E04 08d08dc2
	strgt    r0, [r5, #0x30]          ; 020A4E08 300085c5
	popgt    {r4, r5, r6, pc}         ; 020A4E0C 7080bdc8
	ldr      r0, [r5, #0x5c]          ; 020A4E10 5c0095e5
	mov      r1, r4                   ; 020A4E14 0410a0e1
	str      r0, [sp]                 ; 020A4E18 00008de5
	ldr      r0, [r5, #0x44]          ; 020A4E1C 440095e5
	mov      r2, r4                   ; 020A4E20 0420a0e1
	str      r0, [sp, #4]             ; 020A4E24 04008de5
	ldr      r0, [r5, #0x34]          ; 020A4E28 340095e5
	ldr      r3, [r5, #0x38]          ; 020A4E2C 383095e5
	ldr      r0, [r0, #0x24]          ; 020A4E30 240090e5
	bl       Sub_0208927C             ; 020A4E34 1091ffeb
	ldr      r1, [r5, #0x34]          ; 020A4E38 341095e5
	mov      r6, r0                   ; 020A4E3C 0060a0e1
	ldr      r0, [r1, #0x24]          ; 020A4E40 240091e5
	bl       Sub_020892A4             ; 020A4E44 1691ffeb
	tst      r6, #0x40000000          ; 020A4E48 010116e3
	ldrne    r0, [r5, #0x20]          ; 020A4E4C 20009515
	addne    sp, sp, #8               ; 020A4E50 08d08d12
	addne    r0, r0, #1               ; 020A4E54 01008012
	strne    r0, [r5, #0x24]          ; 020A4E58 24008515
	popne    {r4, r5, r6, pc}         ; 020A4E5C 7080bd18
	ldr      r1, [r5, #0x38]          ; 020A4E60 381095e5
	ldr      r0, [r5, #0x5c]          ; 020A4E64 5c0095e5
	add      r1, r1, r0               ; 020A4E68 001081e0
	str      r1, [r5, #0x38]          ; 020A4E6C 381085e5
	ldr      r0, [r5, #0x58]          ; 020A4E70 580095e5
	cmp      r1, r0                   ; 020A4E74 000051e1
	movlt    r0, #4                   ; 020A4E78 0400a0b3
	addlt    sp, sp, #8               ; 020A4E7C 08d08db2
	strlt    r0, [r5, #0x30]          ; 020A4E80 300085b5
	.thumb
	strh     r0, [r6, #2]             ; 020A4E84 7080
	.hword   0xB8BD              ; 020A4E86
	.word    0xE5854050          ; 020A4E88
	.word    0xE3A000C8          ; 020A4E8C
	.word    0xE5850054          ; 020A4E90
	.word    0xE5951048          ; 020A4E94
	.word    0xE3A00E19          ; 020A4E98
	.word    0xE5851044          ; 020A4E9C
	.word    0xE28DD008          ; 020A4EA0
	.word    0xE5850024          ; 020A4EA4
	.word    0xE8BD8070          ; 020A4EA8
	.arm
.loc_020A4EAC:
	ldr      r0, [r5, #0x28]          ; 020A4EAC 280095e5
	add      sp, sp, #8               ; 020A4EB0 08d08de2
	orr      r0, r0, #0x100           ; 020A4EB4 010c80e3
	str      r0, [r5, #0x28]          ; 020A4EB8 280085e5
	ldr      r0, [pc, #0x178]         ; 020A4EBC 78019fe5
	str      r4, [r5, #0x50]          ; 020A4EC0 504085e5
	str      r0, [r5, #0x54]          ; 020A4EC4 540085e5
	mov      r0, #0x190               ; 020A4EC8 190ea0e3
	str      r0, [r5, #0x24]          ; 020A4ECC 240085e5
	pop      {r4, r5, r6, pc}         ; 020A4ED0 7080bde8
.loc_020A4ED4:
	ldr      r3, [r5, #0x34]          ; 020A4ED4 343095e5
	ldr      r0, [r3]                 ; 020A4ED8 000093e5
	tst      r0, #0x4000              ; 020A4EDC 010910e3
	beq      .loc_020A4EFC            ; 020A4EE0 0500000a
	bl       Thunk_020A5604           ; 020A4EE4 c60100eb
	str      r0, [r5, #0x4c]          ; 020A4EE8 4c0085e5
	mov      r0, #0x1a4               ; 020A4EEC 690fa0e3
	add      sp, sp, #8               ; 020A4EF0 08d08de2
	str      r0, [r5, #0x24]          ; 020A4EF4 240085e5
	pop      {r4, r5, r6, pc}         ; 020A4EF8 7080bde8
.loc_020A4EFC:
	ldr      r0, [r5, #0x64]          ; 020A4EFC 640095e5
	ldr      r1, [r0, #0x24]          ; 020A4F00 241090e5
	tst      r1, #0x40                ; 020A4F04 400011e3
	beq      .loc_020A4F44            ; 020A4F08 0d00000a
	ldrsh    r6, [r5, #0x60]          ; 020A4F0C f066d5e1
	ldrsh    r4, [r0, #0x18]          ; 020A4F10 f841d0e1
	ldrsh    r2, [r5, #0x62]          ; 020A4F14 f226d5e1
	ldrsh    r1, [r0, #0x1a]          ; 020A4F18 fa11d0e1
	add      r6, r6, r4               ; 020A4F1C 046086e0
	ldrsh    ip, [r0, #0x1c]          ; 020A4F20 fcc1d0e1
	ldrsh    r4, [r0, #0x1e]          ; 020A4F24 fe41d0e1
	add      r0, r2, r1               ; 020A4F28 010082e0
	add      r1, ip, r6               ; 020A4F2C 06108ce0
	add      r0, r4, r0               ; 020A4F30 000084e0
	sub      r2, r1, #2               ; 020A4F34 022041e2
	sub      r1, r0, #2               ; 020A4F38 021040e2
	lsl      r0, r2, #0x13            ; 020A4F3C 8209a0e1
	b        .loc_020A4F80            ; 020A4F40 0e0000ea
.loc_020A4F44:
	ldrsh    r6, [r0, #0x1c]          ; 020A4F44 fc61d0e1
	ldrsh    lr, [r5, #0x60]          ; 020A4F48 f0e6d5e1
	ldrsh    ip, [r0, #0x18]          ; 020A4F4C f8c1d0e1
	ldrsh    r2, [r5, #0x62]          ; 020A4F50 f226d5e1
	ldrsh    r1, [r0, #0x1a]          ; 020A4F54 fa11d0e1
	ldrsh    r4, [r0, #0x1e]          ; 020A4F58 fe41d0e1
	add      r0, r6, r6, lsr #31      ; 020A4F5C a60f86e0
	add      ip, lr, ip               ; 020A4F60 0cc08ee0
	add      r6, ip, r0, asr #1       ; 020A4F64 c0608ce0
	add      r0, r2, r1               ; 020A4F68 010082e0
	lsl      r1, r6, #3               ; 020A4F6C 8611a0e1
	add      r0, r4, r0               ; 020A4F70 000084e0
	sub      r2, r1, #4               ; 020A4F74 042041e2
	sub      r1, r0, #1               ; 020A4F78 011040e2
	lsl      r0, r2, #0x10            ; 020A4F7C 0208a0e1
.loc_020A4F80:
	lsl      r2, r1, #0x13            ; 020A4F80 8129a0e1
	asr      r1, r0, #0x10            ; 020A4F84 4018a0e1
	ldr      r0, [r3, #0x20]          ; 020A4F88 200093e5
	asr      r2, r2, #0x10            ; 020A4F8C 4228a0e1
	bl       ObjSetPosition           ; 020A4F90 b37fffeb
	ldr      r0, [r5, #0x34]          ; 020A4F94 340095e5
	ldr      r1, [r5, #0x50]          ; 020A4F98 501095e5
	ldr      r0, [r0, #0x20]          ; 020A4F9C 200090e5
	bl       Sub_02084F00             ; 020A4FA0 d67fffeb
	ldr      r0, [r5, #0x34]          ; 020A4FA4 340095e5
	mov      r1, #2                   ; 020A4FA8 0210a0e3
	ldr      r0, [r0, #0x20]          ; 020A4FAC 200090e5
	bl       ObjFlagsClear            ; 020A4FB0 3d80ffeb
	ldr      r0, [r5, #0x20]          ; 020A4FB4 200095e5
	add      sp, sp, #8               ; 020A4FB8 08d08de2
	add      r0, r0, #1               ; 020A4FBC 010080e2
	str      r0, [r5, #0x24]          ; 020A4FC0 240085e5
	pop      {r4, r5, r6, pc}         ; 020A4FC4 7080bde8
.loc_020A4FC8:
	tst      r6, #3                   ; 020A4FC8 030016e3
	bne      .loc_020A4FE0            ; 020A4FCC 0300001a
	bl       Thunk_0207B370           ; 020A4FD0 e658ffeb
	cmp      r0, #0                   ; 020A4FD4 000050e3
	addeq    sp, sp, #8               ; 020A4FD8 08d08d02
	popeq    {r4, r5, r6, pc}         ; 020A4FDC 7080bd08
.loc_020A4FE0:
	mov      r0, #1                   ; 020A4FE0 0100a0e3
	bl       Sub_0208C1D4             ; 020A4FE4 7a9cffeb
	ldr      r0, [r5, #0x34]          ; 020A4FE8 340095e5
	mov      r1, #2                   ; 020A4FEC 0210a0e3
	ldr      r0, [r0, #0x20]          ; 020A4FF0 200090e5
	bl       ObjFlagsSet              ; 020A4FF4 2280ffeb
	ldr      r0, [r5, #0x54]          ; 020A4FF8 540095e5
	add      sp, sp, #8               ; 020A4FFC 08d08de2
	str      r0, [r5, #0x24]          ; 020A5000 240085e5
	pop      {r4, r5, r6, pc}         ; 020A5004 7080bde8
.loc_020A5008:
	ldr      r0, [r5, #0x4c]          ; 020A5008 4c0095e5
	add      sp, sp, #8               ; 020A500C 08d08de2
	cmp      r0, #0                   ; 020A5010 000050e3
	subne    r0, r0, #1               ; 020A5014 01004012
	strne    r0, [r5, #0x4c]          ; 020A5018 4c008515
	ldreq    r0, [r5, #0x54]          ; 020A501C 54009505
	streq    r0, [r5, #0x24]          ; 020A5020 24008505
	pop      {r4, r5, r6, pc}         ; 020A5024 7080bde8
.loc_020A5028:
	mov      r0, r5                   ; 020A5028 0500a0e1
	bl       Sub_02079118             ; 020A502C 3950ffeb
	add      sp, sp, #8               ; 020A5030 08d08de2
	pop      {r4, r5, r6, pc}         ; 020A5034 7080bde8
	.word    0x00000191          ; 020A5038
	.word    0x00002710          ; 020A503C
	.word    0x02173614          ; 020A5040


Sub_020A5044::
; General logic (not yet identified)
; arm at 0x020A5044, 0x48 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A5044 38402de9
	bl       TaskGetCurrent           ; 020A5048 3c50ffeb
	mov      r4, r0                   ; 020A504C 0040a0e1
	ldr      r5, [r4, #0x40]          ; 020A5050 405094e5
	cmp      r5, #0                   ; 020A5054 000055e3
	beq      .loc_020A5060            ; 020A5058 0000000a
	bl       AllocCountDec            ; 020A505C 3354ffeb
.loc_020A5060:
	ldr      r0, [pc, #0x1c]          ; 020A5060 1c009fe5
	mov      r1, r5                   ; 020A5064 0510a0e1
	ldr      r0, [r0]                 ; 020A5068 000090e5
	bl       HeapFree                 ; 020A506C a20dfeeb
	ldr      r1, [r4, #0x2c]          ; 020A5070 2c1094e5
	ldr      r0, [pc, #0xc]           ; 020A5074 0c009fe5
	mov      r2, #0                   ; 020A5078 0020a0e3
	str      r2, [r0, r1, lsl #2]     ; 020A507C 012180e7
	pop      {r3, r4, r5, pc}         ; 020A5080 3880bde8
	.word    0x02173614          ; 020A5084
	.word    0x02232918          ; 020A5088


Sub_020A508C::
; General logic (not yet identified)
; arm at 0x020A508C, 0x20 bytes
; calls: Sub_02079128
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020A508C 08402de9
	ldr      r1, [pc, #0x10]          ; 020A5090 10109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020A5094 000191e7
	cmp      r0, #0                   ; 020A5098 000050e3
	popeq    {r3, pc}                 ; 020A509C 0880bd08
	bl       Sub_02079128             ; 020A50A0 2050ffeb
	pop      {r3, pc}                 ; 020A50A4 0880bde8
	.hword   0x2918              ; 020A50A8
	.thumb
.loc_020A50AA:
	lsls     r3, r4, #8               ; 020A50AA 2302


Thunk_020A50AC::
; Thunk/veneer: forwards control to another routine
; thumb at 0x020A50AC, 0x34 bytes
; called from 1 known site(s)
	.thumb
	ands     r0, r1                   ; 020A50AC 0840
	push.w   {r2, r5, ip}             ; 020A50AE 2de92410
	b        .loc_020A4BF4            ; 020A50B2 9fe5
	.word    0xE7910100          ; 020A50B4
	.word    0xE3500000          ; 020A50B8
	.word    0x03A00001          ; 020A50BC
	.word    0x08BD8008          ; 020A50C0
	.word    0xEBFF5024          ; 020A50C4
	.word    0xE5900028          ; 020A50C8
	.word    0xE3100C01          ; 020A50CC
	.word    0x13A00001          ; 020A50D0
	.word    0x03A00000          ; 020A50D4
	.word    0xE8BD8008          ; 020A50D8
	.word    0x02232918          ; 020A50DC


Sub_020A50E0::
; Leaf function (calls nothing)
; arm at 0x020A50E0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 020A50E0 10109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020A50E4 000191e7
	cmp      r0, #0                   ; 020A50E8 000050e3
	moveq    r0, #1                   ; 020A50EC 0100a003
	movne    r0, #0                   ; 020A50F0 0000a013
	bx       lr                       ; 020A50F4 1eff2fe1
	.word    0x02232918          ; 020A50F8


Sub_020A50FC::
; Leaf function (calls nothing)
; arm at 0x020A50FC, 0x10 bytes
; called from 3 known site(s)
	.arm
	mov      ip, #0                   ; 020A50FC 00c0a0e3
	ldr      r1, [pc, #0x2c]          ; 020A5100 2c109fe5
	mov      r3, ip                   ; 020A5104 0c30a0e1
	mov      r0, #0x2a                ; 020A5108 2a00a0e3


Sub_020A510C::
; Uses multiply instructions
; arm at 0x020A510C, 0x30 bytes
; calls: Sub_020A510C
; called from 1 known site(s)
	.arm
	mul      r2, ip, r0               ; 020A510C 9c0002e0
	add      ip, ip, #1               ; 020A5110 01c08ce2
	strb     r3, [r1, r2]             ; 020A5114 0230c1e7
	cmp      ip, #0xa                 ; 020A5118 0a005ce3
	blt      Sub_020A510C             ; 020A511C faffffba
	ldr      r0, [pc, #0x10]          ; 020A5120 10009fe5
	strb     r3, [r0, #0x32]          ; 020A5124 3230c0e5
	strb     r3, [r0, #8]             ; 020A5128 0830c0e5
	strb     r3, [r0, #0x5c]          ; 020A512C 5c30c0e5
	bx       lr                       ; 020A5130 1eff2fe1
	.word    0x022329A0          ; 020A5134
	.word    0x02232918          ; 020A5138


Sub_020A513C::
; General logic (not yet identified)
; arm at 0x020A513C, 0x2C bytes
; calls: MsgNameSlotPtr, MsgAppendString
; called from 21 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A513C 38402de9
	mov      r5, r1                   ; 020A5140 0150a0e1
	bl       MsgNameSlotPtr           ; 020A5144 160000eb
	mov      r4, #0                   ; 020A5148 0040a0e3
	mov      r1, r4                   ; 020A514C 0410a0e1
	mov      r2, r5                   ; 020A5150 0520a0e1
	mov      r5, r0                   ; 020A5154 0050a0e1
	bl       MsgAppendString          ; 020A5158 81feffeb
	strb     r4, [r5, r0]             ; 020A515C 0040c5e7
	add      r0, r5, r0               ; 020A5160 000085e0
	pop      {r3, r4, r5, pc}         ; 020A5164 3880bde8


Sub_020A5168::
; General logic (not yet identified)
; arm at 0x020A5168, 0x3C bytes
; calls: MsgNameSlotPtr, Sub_020A51B8
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020A5168 78402de9
	sub      sp, sp, #4               ; 020A516C 04d04de2
	mov      r6, r1                   ; 020A5170 0160a0e1
	mov      r5, r2                   ; 020A5174 0250a0e1
	mov      r4, r3                   ; 020A5178 0340a0e1
	bl       MsgNameSlotPtr           ; 020A517C 080000eb
	ldr      ip, [sp, #0x18]          ; 020A5180 18c09de5
	mov      r3, r0                   ; 020A5184 0030a0e1
	mov      r0, r6                   ; 020A5188 0600a0e1
	mov      r1, r5                   ; 020A518C 0510a0e1
	mov      r2, r4                   ; 020A5190 0420a0e1
	str      ip, [sp]                 ; 020A5194 00c08de5
	bl       Sub_020A51B8             ; 020A5198 060000eb
	add      sp, sp, #4               ; 020A519C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A51A0 7880bde8


MsgNameSlotPtr::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020A51A4, 0x14 bytes
; called from 7 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 020A51A4 08209fe5
	mov      r1, #0x2a                ; 020A51A8 2a10a0e3
	mla      r0, r1, r0, r2           ; 020A51AC 912020e0
	bx       lr                       ; 020A51B0 1eff2fe1
	.word    0x022329A0          ; 020A51B4


Sub_020A51B8::
; Leaf function (calls nothing)
; arm at 0x020A51B8, 0x48 bytes
; called from 17 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020A51B8 f04f2de9
	sub      sp, sp, #0x4c            ; 020A51BC 4cd04de2
	mov      sl, r0                   ; 020A51C0 00a0a0e1
	mov      r0, r2                   ; 020A51C4 0200a0e1
	cmp      r0, #0xd                 ; 020A51C8 0d0050e3
	ldr      r0, [sp, #0x70]          ; 020A51CC 70009de5
	str      r2, [sp]                 ; 020A51D0 00208de5
	str      r0, [sp, #0x70]          ; 020A51D4 70008de5
	movgt    r0, #0xd                 ; 020A51D8 0d00a0c3
	mov      sb, r1                   ; 020A51DC 0190a0e1
	mov      r8, r3                   ; 020A51E0 0380a0e1
	strgt    r0, [sp]                 ; 020A51E4 00008dc5
	bgt      .loc_020A51FC            ; 020A51E8 030000ca
	mov      r0, r2                   ; 020A51EC 0200a0e1
	cmp      r0, #1                   ; 020A51F0 010050e3
	movlt    r0, #1                   ; 020A51F4 0100a0b3
	strlt    r0, [sp]                 ; 020A51F8 00008db5
	.thumb
.loc_020A51FC:
	movs     r0, r0                   ; 020A51FC 0000
	b        .loc_020A56B6            ; 020A51FE 5ae2

