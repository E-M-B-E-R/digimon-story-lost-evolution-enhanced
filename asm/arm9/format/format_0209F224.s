; format/format_0209F224.s  0x0209F224-0x020A77F4  (format)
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


ScriptOp080ActorWaitAnim::
; General logic (not yet identified)
; arm at 0x0209F2BC, 0x3C bytes
; calls: ScriptGetContext, ScriptReadArg, ActorAnimIsOver, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209F2BC 38402de9
	bl       ScriptGetContext         ; 0209F2C0 0ef6ffeb
	mov      r5, r0                   ; 0209F2C4 0050a0e1
	bl       ScriptReadArg            ; 0209F2C8 fdf5ffeb
	mov      r4, r0                   ; 0209F2CC 0040a0e1
	bl       ScriptReadArg            ; 0209F2D0 fbf5ffeb
	mov      r1, r4                   ; 0209F2D4 0410a0e1
	bl       ActorAnimIsOver          ; 0209F2D8 9a3000eb
	cmp      r0, #0                   ; 0209F2DC 000050e3
	popne    {r3, r4, r5, pc}         ; 0209F2E0 3880bd18
	ldr      r0, [r5, #0x54]          ; 0209F2E4 540095e5
	sub      r0, r0, #0xc             ; 0209F2E8 0c0040e2
	str      r0, [r5, #0x54]          ; 0209F2EC 540085e5
	bl       ScriptClearRunFlag       ; 0209F2F0 06f6ffeb
	pop      {r3, r4, r5, pc}         ; 0209F2F4 3880bde8


ScriptOp081ActorEmote::
; General logic (not yet identified)
; arm at 0x0209F2F8, 0x28 bytes
; calls: ScriptReadArg, ActorEmoteShow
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
	bl       ActorEmoteShow           ; 0209F318 f43000eb
	pop      {r3, r4, r5, pc}         ; 0209F31C 3880bde8


ScriptOp082ActorWaitEmote::
; General logic (not yet identified)
; arm at 0x0209F320, 0x38 bytes
; calls: ScriptReadArg, ActorEmoteIsOver, ScriptGetContext, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209F320 10402de9
	bl       ScriptReadArg            ; 0209F324 e6f5ffeb
	mov      r4, r0                   ; 0209F328 0040a0e1
	bl       ScriptReadArg            ; 0209F32C e4f5ffeb
	mov      r1, r4                   ; 0209F330 0410a0e1
	bl       ActorEmoteIsOver         ; 0209F334 053100eb
	cmp      r0, #0                   ; 0209F338 000050e3
	popne    {r4, pc}                 ; 0209F33C 1080bd18
	bl       ScriptGetContext         ; 0209F340 eef5ffeb
	ldr      r1, [r0, #0x54]          ; 0209F344 541090e5
	sub      r1, r1, #0xc             ; 0209F348 0c1041e2
	str      r1, [r0, #0x54]          ; 0209F34C 541080e5
	bl       ScriptClearRunFlag       ; 0209F350 eef5ffeb
	pop      {r4, pc}                 ; 0209F354 1080bde8


ScriptOp177ActorShow::
; General logic (not yet identified)
; arm at 0x0209F358, 0x2C bytes
; calls: ScriptReadArg, ActorShow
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
	bl       ActorShow                ; 0209F37C 1d3100eb
	pop      {r3, r4, r5, pc}         ; 0209F380 3880bde8


ScriptOp178ActorFlash::
; General logic (not yet identified)
; arm at 0x0209F384, 0x48 bytes
; calls: ScriptReadArg, ActorFlashStart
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
	bl       ActorFlashStart          ; 0209F3C4 213100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0209F3C8 f880bde8


ScriptOp179ActorWaitFlash::
; General logic (not yet identified)
; arm at 0x0209F3CC, 0x3C bytes
; calls: ScriptReadArg, ActorFlashIsOver, ScriptGetContext, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209F3CC 10402de9
	bl       ScriptReadArg            ; 0209F3D0 bbf5ffeb
	mov      r4, r0                   ; 0209F3D4 0040a0e1
	bl       ScriptReadArg            ; 0209F3D8 b9f5ffeb
	mov      r1, r0                   ; 0209F3DC 0010a0e1
	mov      r0, r4                   ; 0209F3E0 0400a0e1
	bl       ActorFlashIsOver         ; 0209F3E4 373100eb
	cmp      r0, #0                   ; 0209F3E8 000050e3
	popne    {r4, pc}                 ; 0209F3EC 1080bd18
	bl       ScriptGetContext         ; 0209F3F0 c2f5ffeb
	ldr      r1, [r0, #0x54]          ; 0209F3F4 541090e5
	sub      r1, r1, #0xc             ; 0209F3F8 0c1041e2
	str      r1, [r0, #0x54]          ; 0209F3FC 541080e5
	bl       ScriptClearRunFlag       ; 0209F400 c2f5ffeb
	pop      {r4, pc}                 ; 0209F404 1080bde8


ScriptOp084PlayerRemove::
; General logic (not yet identified)
; arm at 0x0209F408, 0x1C bytes
; calls: PlayerActorRemove, PartyActorsRemove
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209F408 10402de9
	mov      r4, #0                   ; 0209F40C 0040a0e3
	mov      r0, r4                   ; 0209F410 0400a0e1
	bl       PlayerActorRemove        ; 0209F414 1b2f00eb
	mov      r0, r4                   ; 0209F418 0400a0e1
	bl       PartyActorsRemove        ; 0209F41C af0a00eb
	pop      {r4, pc}                 ; 0209F420 1080bde8


ScriptOp085PaletteRotate::
; General logic (not yet identified)
; arm at 0x0209F424, 0x60 bytes
; calls: ScriptReadArg, PaletteGetPtr, PaletteRotate, PaletteMarkChanged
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
	bl       PaletteGetPtr            ; 0209F45C 7780ffeb
	add      r0, r0, r6, lsl #1       ; 0209F460 860080e0
	mov      r1, r5                   ; 0209F464 0510a0e1
	mov      r2, r4                   ; 0209F468 0420a0e1
	bl       PaletteRotate            ; 0209F46C 8fe1ffeb
	mov      r0, r7                   ; 0209F470 0700a0e1
	mov      r1, r8                   ; 0209F474 0810a0e1
	mov      r2, #0x10                ; 0209F478 1020a0e3
	bl       PaletteMarkChanged       ; 0209F47C 7a80ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0209F480 f081bde8


ScriptOp086ScreenFade::
; General logic (not yet identified)
; arm at 0x0209F484, 0x88 bytes
; calls: ScriptReadArg, ScreenEffectStart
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
.loc_0209F4AC:
	b        .loc_0209F4BC            ; 0209F4AC 020000ea
.loc_0209F4B0:
	b        .loc_0209F4D0            ; 0209F4B0 060000ea
.loc_0209F4B4:
	b        .loc_0209F4E4            ; 0209F4B4 0a0000ea
.loc_0209F4B8:
	b        .loc_0209F4F8            ; 0209F4B8 0e0000ea
.loc_0209F4BC:
	mov      r1, #0                   ; 0209F4BC 0010a0e3
	mov      r0, r4                   ; 0209F4C0 0400a0e1
	mov      r2, r1                   ; 0209F4C4 0120a0e1
	bl       ScreenEffectStart        ; 0209F4C8 c768ffeb
	pop      {r3, r4, r5, pc}         ; 0209F4CC 3880bde8
.loc_0209F4D0:
	mov      r0, r4                   ; 0209F4D0 0400a0e1
	mov      r1, #1                   ; 0209F4D4 0110a0e3
	mov      r2, #0                   ; 0209F4D8 0020a0e3
	bl       ScreenEffectStart        ; 0209F4DC c268ffeb
	pop      {r3, r4, r5, pc}         ; 0209F4E0 3880bde8
.loc_0209F4E4:
	mov      r0, r4                   ; 0209F4E4 0400a0e1
	mov      r1, #0                   ; 0209F4E8 0010a0e3
	mov      r2, #1                   ; 0209F4EC 0120a0e3
	bl       ScreenEffectStart        ; 0209F4F0 bd68ffeb
	pop      {r3, r4, r5, pc}         ; 0209F4F4 3880bde8
.loc_0209F4F8:
	mov      r1, #1                   ; 0209F4F8 0110a0e3
	mov      r0, r4                   ; 0209F4FC 0400a0e1
	mov      r2, r1                   ; 0209F500 0120a0e1
	bl       ScreenEffectStart        ; 0209F504 b868ffeb
	pop      {r3, r4, r5, pc}         ; 0209F508 3880bde8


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


ScriptOp088LayersShow::
; General logic (not yet identified)
; arm at 0x0209F538, 0x88 bytes
; calls: ScriptReadArg, ScreenEffectStart, BgShowLayers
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
	bl       BgShowLayers             ; 0209F580 2d82ffeb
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
	bl       BgShowLayers             ; 0209F5B8 1f82ffeb
	pop      {r3, r4, r5, pc}         ; 0209F5BC 3880bde8


ScriptOp196LayersOrder::
; General logic (not yet identified)
; arm at 0x0209F5C0, 0x44 bytes
; calls: ScriptReadArg, BgSetPriorities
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
	bl       BgSetPriorities          ; 0209F5FC a581ffeb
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
	bl       ImageLoad                ; 0209F770 6ca2ffeb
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
	bl       TextboxClear             ; 0209F910 8c0000eb
	tst      r8, #0x10                ; 0209F914 100018e3
	bne      .loc_0209F924            ; 0209F918 0100001a
	mov      r0, #4                   ; 0209F91C 0400a0e3
	bl       SoundEffectPlay          ; 0209F920 2bb2ffeb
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


ScriptOp091TextboxClear::
; General logic (not yet identified)
; arm at 0x0209F984, 0x20 bytes
; calls: ScriptGetContext, ScriptReadArg, TextboxClear, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209F984 10402de9
	bl       ScriptGetContext         ; 0209F988 5cf4ffeb
	mov      r4, r0                   ; 0209F98C 0040a0e1
	bl       ScriptReadArg            ; 0209F990 4bf4ffeb
	ldr      r0, [r4, #0xb8]          ; 0209F994 b80094e5
	bl       TextboxClear             ; 0209F998 6a0000eb
	bl       ScriptClearRunFlag       ; 0209F99C 5bf4ffeb
	pop      {r4, pc}                 ; 0209F9A0 1080bde8


ScriptOp092TextboxClose::
; General logic (not yet identified)
; arm at 0x0209F9A4, 0x50 bytes
; calls: ScriptGetContext, TextboxClose, AllocCountDec, HeapFree, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209F9A4 38402de9
	bl       ScriptGetContext         ; 0209F9A8 54f4ffeb
	mov      r4, r0                   ; 0209F9AC 0040a0e1
	ldr      r0, [r4, #0xb8]          ; 0209F9B0 b80094e5
	cmp      r0, #0                   ; 0209F9B4 000050e3
	popeq    {r3, r4, r5, pc}         ; 0209F9B8 3880bd08
	bl       TextboxClose             ; 0209F9BC 0c0000eb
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


TextboxClose::
; General logic (not yet identified)
; arm at 0x0209F9F4, 0x154 bytes
; calls: TextboxSub_020A508C, TextboxClear, Sub_020A4898, GfxResourceFree, Sub_02080EC0, Sub_02080ED8, AllocCountDec, HeapFree ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209F9F4 70402de9
	mov      r4, r0                   ; 0209F9F8 0040a0e1
	ldr      r0, [r4, #8]             ; 0209F9FC 080094e5
	bl       TextboxSub_020A508C      ; 0209FA00 a11500eb
	mov      r0, r4                   ; 0209FA04 0400a0e1
	bl       TextboxClear             ; 0209FA08 4e0000eb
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
	bl       ImageFree                ; 0209FAD8 9aa1ffeb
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


TextboxClear::
; General logic (not yet identified)
; arm at 0x0209FB48, 0x5C bytes
; calls: TextboxSub_0209FC40, Sub_020A4898, GfxDrawClipped
; called from 3 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0209FB48 30402de9
	sub      sp, sp, #0xc             ; 0209FB4C 0cd04de2
	mov      r5, r0                   ; 0209FB50 0050a0e1
	bl       TextboxSub_0209FC40      ; 0209FB54 390000eb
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


TextboxClearName::
; General logic (not yet identified)
; arm at 0x0209FBA4, 0x9C bytes
; calls: Sub_020A4898, ObjDestroy, CanvasClear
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
	bl       CanvasClear              ; 0209FC00 b2a5ffeb
	ldr      r0, [r4]                 ; 0209FC04 000094e5
	bic      r0, r0, #0x800           ; 0209FC08 020bc0e3
	str      r0, [r4]                 ; 0209FC0C 000084e5
.loc_0209FC10:
	ldr      r0, [r4]                 ; 0209FC10 000094e5
	tst      r0, #0x400               ; 0209FC14 010b10e3
	beq      .loc_0209FC30            ; 0209FC18 0400000a
	ldr      r0, [r4, #0x28]          ; 0209FC1C 280094e5
	bl       CanvasClear              ; 0209FC20 aaa5ffeb
	ldr      r0, [r4]                 ; 0209FC24 000094e5
	bic      r0, r0, #0x400           ; 0209FC28 010bc0e3
	str      r0, [r4]                 ; 0209FC2C 000084e5
.loc_0209FC30:
	ldr      r0, [r4]                 ; 0209FC30 000094e5
	bic      r0, r0, #0x18            ; 0209FC34 1800c0e3
	str      r0, [r4]                 ; 0209FC38 000084e5
	pop      {r3, r4, r5, pc}         ; 0209FC3C 3880bde8


TextboxSub_0209FC40::
; General logic (not yet identified)
; arm at 0x0209FC40, 0x6C bytes
; calls: TextboxClearName, GfxResourceFree, Sub_02080EC0, Sub_02080ED8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0209FC40 10402de9
	mov      r4, r0                   ; 0209FC44 0040a0e1
	ldr      r1, [r4]                 ; 0209FC48 001094e5
	tst      r1, #2                   ; 0209FC4C 020011e3
	popeq    {r4, pc}                 ; 0209FC50 1080bd08
	bl       TextboxClearName         ; 0209FC54 d2ffffeb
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
; calls: Sub_020A4898, Sub_02080E98, Sub_02080EAC, Thunk_02088E5C, Sub_020892E4, CanvasClear, SpeciesGetInfo, MsgGetStringBank7 ...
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
	bl       CanvasClear              ; 0209FF18 eca4ffeb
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
	bl       CanvasClear              ; 0209FF4C dfa4ffeb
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
	bl       CanvasDrawText           ; 0209FFB4 b0a4ffeb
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
	bl       CanvasDrawText           ; 0209FFDC a6a4ffeb
	mov      r0, sl                   ; 0209FFE0 0a00a0e1
.loc_0209FFE4:
	bl       CanvasUpload             ; 0209FFE4 aea4ffeb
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
	bl       ScriptWaitFor            ; 020A0174 6bf2ffeb
	ldr      r1, [r5, #0xb8]          ; 020A0178 b81095e5
	ldr      r0, [r1]                 ; 020A017C 000091e5
	orr      r0, r0, #0x800           ; 020A0180 020b80e3
	str      r0, [r1]                 ; 020A0184 000081e5
	add      sp, sp, #0x5c            ; 020A0188 5cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020A018C f887bde8
	.word    0x00008002          ; 020A0190
	.word    0x00020061          ; 020A0194
	; func pointer -> TextboxShakeUpdate
	.word    0x020A019C          ; 020A0198


TextboxShakeUpdate::
; General logic (not yet identified)
; arm at 0x020A019C, 0x100 bytes
; calls: ScriptGetContext, TextboxSub_020A50E0, TextboxSub_020A50AC, RandRange, BgSetScroll, Sub_020A4898, ObjSetPosition
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A019C f8402de9
	bl       ScriptGetContext         ; 020A01A0 56f2ffeb
	mov      r4, r0                   ; 020A01A4 0040a0e1
	ldr      r0, [r4, #0xb8]          ; 020A01A8 b80094e5
	mov      r6, #0                   ; 020A01AC 0060a0e3
	ldr      r0, [r0, #8]             ; 020A01B0 080090e5
	mov      r7, r6                   ; 020A01B4 0670a0e1
	bl       TextboxSub_020A50E0      ; 020A01B8 c81300eb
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
	bl       TextboxSub_020A50AC      ; 020A01E8 af1300eb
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
	bl       BgSetScroll              ; 020A024C 3f7effeb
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


ScriptOp094TextboxHide::
; General logic (not yet identified)
; arm at 0x020A029C, 0x94 bytes
; calls: ScriptGetContext, TextboxClearName, GfxResourceFree, Sub_02080EC0, Sub_02080ED8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A029C 10402de9
	bl       ScriptGetContext         ; 020A02A0 16f2ffeb
	mov      r4, r0                   ; 020A02A4 0040a0e1
	ldr      r0, [r4, #0xb8]          ; 020A02A8 b80094e5
	bl       TextboxClearName         ; 020A02AC 3cfeffeb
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


ScriptOp095MusicVolume::
; General logic (not yet identified)
; arm at 0x020A0330, 0x18 bytes
; calls: ScriptReadArg, MusicSetVolume
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0330 08402de9
	bl       ScriptReadArg            ; 020A0334 e2f1ffeb
	cmn      r0, #1                   ; 020A0338 010070e3
	moveq    r0, #0x7f                ; 020A033C 7f00a003
	bl       MusicSetVolume           ; 020A0340 3cb0ffeb
	pop      {r3, pc}                 ; 020A0344 0880bde8


ScriptOp150SoundVolume::
; General logic (not yet identified)
; arm at 0x020A0348, 0x18 bytes
; calls: ScriptReadArg, SoundSetVolume
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0348 08402de9
	bl       ScriptReadArg            ; 020A034C dcf1ffeb
	cmn      r0, #1                   ; 020A0350 010070e3
	moveq    r0, #0x7f                ; 020A0354 7f00a003
	bl       SoundSetVolume           ; 020A0358 3eb0ffeb
	pop      {r3, pc}                 ; 020A035C 0880bde8


ScriptOp096EncounterStart::
; Script op 96: builds the wild party for the current map with
; encounter_build_wild_party when none exists, then starts the encounter task
; (task function 0x020A052C: transition effect, then the battle).
; arm at 0x020A0360, 0xB0 bytes
; calls: ScriptGetContext, ObjDestroy, EncounterBuildWildParty, TaskCreate, ScriptWaitFor, ScriptClearRunFlag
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
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020A03E4 20009fe5
	mov      r1, #1                   ; 020A03E8 0110a0e3
	str      r3, [r2, #0x18]          ; 020A03EC 183082e5
	bl       ScriptWaitFor            ; 020A03F0 ccf1ffeb
	bl       ScriptClearRunFlag       ; 020A03F4 c5f1ffeb
	pop      {r3, r4, r5, pc}         ; 020A03F8 3880bde8
	.word    0x022328F0          ; 020A03FC
	; func pointer -> EncounterTransitionTask
	.word    0x020A052C          ; 020A0400
	; func pointer -> Sub_020A09A4
	.word    0x020A09A4          ; 020A0404
	.word    0x4241544C          ; 020A0408
	; func pointer -> Sub_020A09E8
	.word    0x020A09E8          ; 020A040C


EncounterBuildWildParty::
; encounter_build_wild_party(battle_struct, map_id): builds a random wild
; battle.  Group size is 1, or the map record's word 14 when rand_range(100)
; >= word 15.  For each enemy it picks an encounter record
; (stage_encounter_pick), stores its enemy id at battle_struct+0xC+2i, rolls
; its drop with drop_row_roll into +0x2A+2i, and shuffles the formation slots
; into the bytes at +0x1C.  The battle_struct is the global at 0x022328F0+0xC.
; arm at 0x020A0410, 0x11C bytes
; calls: StageDataOpen, DropTableOpen, StageEncountersLoad, StageMapRecordGet, RandRange, StageEncounterPick, StageEncounterGet, DropRowRoll ...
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
.loc_020A0460:
	str      r1, [r0, r1, lsl #2]     ; 020A0460 011180e7
	add      r1, r1, #1               ; 020A0464 011081e2
	cmp      r1, #5                   ; 020A0468 050051e3
	blt      .loc_020A0460            ; 020A046C fbffffba
	mov      r7, #0                   ; 020A0470 0070a0e3
	add      r4, sp, #0               ; 020A0474 00408de2
	mov      r5, #5                   ; 020A0478 0550a0e3
.loc_020A047C:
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
	blt      .loc_020A047C            ; 020A04BC eeffffba
	cmp      r8, #0                   ; 020A04C0 000058e3
	mov      r4, #0                   ; 020A04C4 0040a0e3
	ble      .loc_020A0518            ; 020A04C8 120000da
	add      r5, sp, #0               ; 020A04CC 00508de2
.loc_020A04D0:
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
	blt      .loc_020A04D0            ; 020A0514 edffffba
.loc_020A0518:
	bl       StageEncountersFree      ; 020A0518 164c00eb
	bl       DropTableClose           ; 020A051C af4c00eb
	bl       StageDataClose           ; 020A0520 844b00eb
	add      sp, sp, #0x14            ; 020A0524 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020A0528 f083bde8


EncounterTransitionTask::
; Contains a loop
; arm at 0x020A052C, 0x478 bytes
; calls: TaskGetCurrent, HeapAlloc, AllocCountInc, FieldStateStore, Sub_020A3A48, ActorGetPos, Sub_020ABA78, Sub_0208CB9C ...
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
	blt      .loc_020A0594            ; 020A0574 060000ba
	beq      .loc_020A0648            ; 020A0578 3200000a
	cmp      r2, #0xc9                ; 020A057C c90052e3
	beq      .loc_020A074C            ; 020A0580 7100000a
	cmp      r2, #0xca                ; 020A0584 ca0052e3
	beq      .loc_020A07F8            ; 020A0588 9a00000a
	add      sp, sp, #0x24            ; 020A058C 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A0590 f080bde8
.loc_020A0594:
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
	bl       FieldStateStore          ; 020A062C 142a00eb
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
	bl       ImageLoad                ; 020A06F8 8a9effeb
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
.loc_020A0774:
	mov      r0, #3                   ; 020A0774 0300a0e3
	bl       ScreenEffectIsIdle       ; 020A0778 6864ffeb
	cmp      r0, #0                   ; 020A077C 000050e3
	beq      .loc_020A07A0            ; 020A0780 0600000a
	ldr      r0, [r5, #0x2c]          ; 020A0784 2c0095e5
	bl       Sub_0208CE9C             ; 020A0788 c3b1ffeb
	ldr      r0, [r5, #0x20]          ; 020A078C 200095e5
	add      sp, sp, #0x24            ; 020A0790 24d08de2
	add      r0, r0, #1               ; 020A0794 010080e2
	str      r0, [r5, #0x24]          ; 020A0798 240085e5
	pop      {r4, r5, r6, r7, pc}     ; 020A079C f080bde8
.loc_020A07A0:
	add      r2, sp, #0x10            ; 020A07A0 10208de2
	add      r3, sp, #0xc             ; 020A07A4 0c308de2
	mov      r0, r4                   ; 020A07A8 0400a0e1
	mov      r1, r4                   ; 020A07AC 0410a0e1
	bl       Sub_0207FB88             ; 020A07B0 f47cffeb
	ldr      r0, [sp, #0xc]           ; 020A07B4 0c009de5
	ldr      r2, [sp, #0x10]          ; 020A07B8 10209de5
	add      r3, r0, #8               ; 020A07BC 083080e2
	mov      r0, r4                   ; 020A07C0 0400a0e1
	mov      r1, r4                   ; 020A07C4 0410a0e1
	str      r3, [sp, #0xc]           ; 020A07C8 0c308de5
	bl       BgSetScroll              ; 020A07CC df7cffeb
	ldrh     r1, [r5, #0x34]          ; 020A07D0 b413d5e1
	ldr      r0, [r5, #0x2c]          ; 020A07D4 2c0095e5
	bl       Sub_0208D020             ; 020A07D8 10b2ffeb
	ldr      r0, [r5, #0x2c]          ; 020A07DC 2c0095e5
	ldr      r1, [r5, #0x30]          ; 020A07E0 301095e5
	ldr      r2, [r5, #0x38]          ; 020A07E4 382095e5
	ldr      r3, [r5, #0x3c]          ; 020A07E8 3c3095e5
	bl       Sub_0208CED8             ; 020A07EC b9b1ffeb
	add      sp, sp, #0x24            ; 020A07F0 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A07F4 f080bde8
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
.loc_020A0818:
	ldr      r0, [r5, #0x50]          ; 020A0818 500095e5
	add      r0, r0, r6, lsl #2       ; 020A081C 060180e0
	ldr      r0, [r0, #0x30]          ; 020A0820 300090e5
	cmp      r0, #0                   ; 020A0824 000050e3
	beq      .loc_020A083C            ; 020A0828 0300000a
	bl       ScriptTaskStop           ; 020A082C 28f2ffeb
	ldr      r0, [r5, #0x50]          ; 020A0830 500095e5
	add      r0, r0, r6, lsl #2       ; 020A0834 060180e0
	str      r4, [r0, #0x30]          ; 020A0838 304080e5
.loc_020A083C:
	add      r6, r6, #1               ; 020A083C 016086e2
	cmp      r6, #8                   ; 020A0840 080056e3
	blt      .loc_020A0818            ; 020A0844 f3ffffba
	mov      r0, r4                   ; 020A0848 0400a0e1
	bl       PlayerActorRemove        ; 020A084C 0d2a00eb
	mov      r0, r4                   ; 020A0850 0400a0e1
	bl       PartyActorsRemove        ; 020A0854 a10500eb
	mov      r6, #8                   ; 020A0858 0860a0e3
.loc_020A085C:
	mov      r0, r4                   ; 020A085C 0400a0e1
	mov      r1, r6                   ; 020A0860 0610a0e1
	bl       ActorExists              ; 020A0864 b52a00eb
	cmp      r0, #0                   ; 020A0868 000050e3
	beq      .loc_020A087C            ; 020A086C 0200000a
	mov      r0, r4                   ; 020A0870 0400a0e1
	mov      r1, r6                   ; 020A0874 0610a0e1
	bl       ActorRemove              ; 020A0878 902a00eb
.loc_020A087C:
	add      r6, r6, #1               ; 020A087C 016086e2
	cmp      r6, #0x1b                ; 020A0880 1b0056e3
	ble      .loc_020A085C            ; 020A0884 f4ffffda
	mov      r0, #0                   ; 020A0888 0000a0e3
	bl       FieldMapRemove           ; 020A088C 3a2900eb
	ldr      r0, [r5, #0x20]          ; 020A0890 200095e5
	add      sp, sp, #0x24            ; 020A0894 24d08de2
	add      r0, r0, #1               ; 020A0898 010080e2
	str      r0, [r5, #0x24]          ; 020A089C 240085e5
	pop      {r4, r5, r6, r7, pc}     ; 020A08A0 f080bde8
.loc_020A08A4:
	mov      r0, #0                   ; 020A08A4 0000a0e3
	bl       FieldMapIsRemoved        ; 020A08A8 6e2900eb
	cmp      r0, #0                   ; 020A08AC 000050e3
	addeq    sp, sp, #0x24            ; 020A08B0 24d08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020A08B4 f080bd08
	bl       Display_02083B54         ; 020A08B8 a58cffeb
	mov      r0, #2                   ; 020A08BC 0200a0e3
	bl       OverlayLoad              ; 020A08C0 54a8ffeb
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
	bl       FieldStateRestore        ; 020A095C 6b2900eb
	add      r0, r5, #0x44            ; 020A0960 440085e2
	bl       Sub_020A3ADC             ; 020A0964 5c0c00eb
	ldr      r0, [pc, #0x24]          ; 020A0968 24009fe5
	add      sp, sp, #0x24            ; 020A096C 24d08de2
	str      r0, [r5, #0x24]          ; 020A0970 240085e5
	pop      {r4, r5, r6, r7, pc}     ; 020A0974 f080bde8
.loc_020A0978:
	mov      r0, #0                   ; 020A0978 0000a0e3
	bl       OverlayLoad              ; 020A097C 25a8ffeb
	mov      r0, r5                   ; 020A0980 0500a0e1
	bl       TaskDelete               ; 020A0984 e361ffeb
	add      sp, sp, #0x24            ; 020A0988 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A098C f080bde8
	.word    0x00000191          ; 020A0990
	.word    0x00002710          ; 020A0994
	.word    0x02173614          ; 020A0998
	.word    0x00001164          ; 020A099C
	.word    0x022328F0          ; 020A09A0


Sub_020A09A4::
; General logic (not yet identified)
; arm at 0x020A09A4, 0x44 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree, SoundFreeLoaded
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
	bl       SoundFreeLoaded          ; 020A09CC 4fadffeb
	ldr      r0, [pc, #0xc]           ; 020A09D0 0c009fe5
	mov      r1, #0                   ; 020A09D4 0010a0e3
	str      r1, [r0, #0x18]          ; 020A09D8 181080e5
	pop      {r4, pc}                 ; 020A09DC 1080bde8
	.word    0x02173614          ; 020A09E0
	.word    0x022328F0          ; 020A09E4


Sub_020A09E8::
; Leaf function (calls nothing)
; arm at 0x020A09E8, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020A09E8 10009fe5
	ldr      r0, [r0, #0x18]          ; 020A09EC 180090e5
	cmp      r0, #0                   ; 020A09F0 000050e3
	moveq    r0, #1                   ; 020A09F4 0100a003
	movne    r0, #0                   ; 020A09F8 0000a013
	bx       lr                       ; 020A09FC 1eff2fe1
	.word    0x022328F0          ; 020A0A00


EncounterStructInit::
; Clears the 0x34-byte encounter/battle struct (enemy ids and drops = 0xFFFF)
; and fills the stage id (+0x28), the map record's words 4 and 7 (+0x24,
; +0x26) and a default value for +0x26 chosen at random when it is -1.
; arm at 0x020A0A04, 0x158 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, StageDataOpen, StageMapRecordGet, EventFlagTest, RandRange, StageDataClose
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A0A04 f8402de9
	sub      sp, sp, #8               ; 020A0A08 08d04de2
	; ptr 0x02121F0C
	ldr      r2, [pc, #0x13c]         ; 020A0A0C 3c219fe5
	ldr      r7, [pc, #0x13c]         ; 020A0A10 3c719fe5
	ldrh     ip, [r2]                 ; 020A0A14 b0c0d2e1
	ldrh     r6, [r2, #2]             ; 020A0A18 b260d2e1
	ldrh     r3, [r2, #4]             ; 020A0A1C b430d2e1
	ldr      r2, [r7, #0xc]           ; 020A0A20 0c2097e5
	mov      r5, r0                   ; 020A0A24 0050a0e1
	mov      r4, r1                   ; 020A0A28 0140a0e1
	strh     ip, [sp]                 ; 020A0A2C b0c0cde1
	strh     r6, [sp, #2]             ; 020A0A30 b260cde1
	strh     r3, [sp, #4]             ; 020A0A34 b430cde1
	cmp      r2, #0                   ; 020A0A38 000052e3
	bne      .loc_020A0A64            ; 020A0A3C 0800001a
	ldr      r0, [pc, #0x110]         ; 020A0A40 10019fe5
	mov      r1, #0x34                ; 020A0A44 3410a0e3
	ldr      r0, [r0]                 ; 020A0A48 000090e5
	mov      r2, #4                   ; 020A0A4C 0420a0e3
	bl       HeapAlloc                ; 020A0A50 1d1ffeeb
	movs     r6, r0                   ; 020A0A54 0060b0e1
	beq      .loc_020A0A60            ; 020A0A58 0000000a
	bl       AllocCountInc            ; 020A0A5C ad65ffeb
.loc_020A0A60:
	str      r6, [r7, #0xc]           ; 020A0A60 0c6087e5
.loc_020A0A64:
	mov      r6, #0                   ; 020A0A64 0060a0e3
	ldr      r0, [r7, #0xc]           ; 020A0A68 0c0097e5
	mov      r1, r6                   ; 020A0A6C 0610a0e1
	mov      r2, #0x34                ; 020A0A70 3420a0e3
	bl       MiCpuFill8               ; 020A0A74 439dfdeb
	mvn      r2, #0                   ; 020A0A78 0020e0e3
.loc_020A0A7C:
	ldr      r1, [r7, #0xc]           ; 020A0A7C 0c1097e5
	lsl      r0, r6, #1               ; 020A0A80 8600a0e1
	add      r6, r6, #1               ; 020A0A84 016086e2
	strh     r2, [r1, r0]             ; 020A0A88 b02081e1
	cmp      r6, #6                   ; 020A0A8C 060056e3
	blt      .loc_020A0A7C            ; 020A0A90 f9ffffba
	mov      r2, #0                   ; 020A0A94 0020a0e3
	mvn      r1, #0                   ; 020A0A98 0010e0e3
.loc_020A0A9C:
	ldr      r0, [r7, #0xc]           ; 020A0A9C 0c0097e5
	add      r0, r0, r2, lsl #1       ; 020A0AA0 820080e0
	strh     r1, [r0, #0xc]           ; 020A0AA4 bc10c0e1
	ldr      r0, [r7, #0xc]           ; 020A0AA8 0c0097e5
	add      r0, r0, r2, lsl #1       ; 020A0AAC 820080e0
	add      r2, r2, #1               ; 020A0AB0 012082e2
	strh     r1, [r0, #0x2a]          ; 020A0AB4 ba12c0e1
	cmp      r2, #5                   ; 020A0AB8 050052e3
	blt      .loc_020A0A9C            ; 020A0ABC f6ffffba
	ldr      r0, [r7, #0xc]           ; 020A0AC0 0c0097e5
	mvn      r6, #0                   ; 020A0AC4 0060e0e3
	cmp      r4, r6                   ; 020A0AC8 060054e1
	addeq    sp, sp, #8               ; 020A0ACC 08d08d02
	strh     r4, [r0, #0x28]          ; 020A0AD0 b842c0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A0AD4 f880bd08
	bl       StageDataOpen            ; 020A0AD8 064a00eb
	mov      r0, r5                   ; 020A0ADC 0500a0e1
	bl       StageMapRecordGet        ; 020A0AE0 2a4a00eb
	ldr      r2, [r0, #0x10]          ; 020A0AE4 102090e5
	ldr      r1, [r7, #0xc]           ; 020A0AE8 0c1097e5
	strh     r2, [r1, #0x24]          ; 020A0AEC b422c1e1
	ldr      r1, [r0, #0x1c]          ; 020A0AF0 1c1090e5
	ldr      r0, [r7, #0xc]           ; 020A0AF4 0c0097e5
	strh     r1, [r0, #0x26]          ; 020A0AF8 b612c0e1
	ldr      r0, [r7, #0xc]           ; 020A0AFC 0c0097e5
	ldrsh    r0, [r0, #0x26]          ; 020A0B00 f602d0e1
	cmp      r0, r6                   ; 020A0B04 060050e1
	bne      .loc_020A0B44            ; 020A0B08 0d00001a
	mov      r0, #0xc0                ; 020A0B0C c000a0e3
	bl       EventFlagTest            ; 020A0B10 713100eb
	cmp      r0, #0                   ; 020A0B14 000050e3
	ldrne    r0, [r7, #0xc]           ; 020A0B18 0c009715
	movne    r1, #0x23                ; 020A0B1C 2310a013
	strhne   r1, [r0, #0x26]          ; 020A0B20 b612c011
	bne      .loc_020A0B44            ; 020A0B24 0600001a
	mov      r0, #3                   ; 020A0B28 0300a0e3
	bl       RandRange                ; 020A0B2C b061ffeb
	add      r1, sp, #0               ; 020A0B30 00108de2
	lsl      r0, r0, #1               ; 020A0B34 8000a0e1
	ldrsh    r1, [r1, r0]             ; 020A0B38 f01091e1
	ldr      r0, [r7, #0xc]           ; 020A0B3C 0c0097e5
	strh     r1, [r0, #0x26]          ; 020A0B40 b612c0e1
.loc_020A0B44:
	bl       StageDataClose           ; 020A0B44 fb4900eb
	add      sp, sp, #8               ; 020A0B48 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020A0B4C f880bde8
	.word    0x02121F0C          ; 020A0B50
	.word    0x022328F0          ; 020A0B54
	.word    0x02173614          ; 020A0B58


BattleStructFree::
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


ScriptOp101BattleEnemies::
; Contains a loop
; arm at 0x020A0BA0, 0x80 bytes
; calls: ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020A0BA0 30402de9
	sub      sp, sp, #0xc             ; 020A0BA4 0cd04de2
	mov      r5, #0                   ; 020A0BA8 0050a0e3
	add      r4, sp, #0               ; 020A0BAC 00408de2
.loc_020A0BB0:
	bl       ScriptReadArg            ; 020A0BB0 c3efffeb
	lsl      r1, r5, #1               ; 020A0BB4 8510a0e1
	add      r5, r5, #1               ; 020A0BB8 015085e2
	strh     r0, [r4, r1]             ; 020A0BBC b10084e1
	cmp      r5, #5                   ; 020A0BC0 050055e3
	blt      .loc_020A0BB0            ; 020A0BC4 f9ffffba
	mov      r5, #0                   ; 020A0BC8 0050a0e3
	ldr      r1, [pc, #0x48]          ; 020A0BCC 48109fe5
	mov      r4, r5                   ; 020A0BD0 0540a0e1
	add      ip, sp, #0               ; 020A0BD4 00c08de2
	mvn      r0, #0                   ; 020A0BD8 0000e0e3
.loc_020A0BDC:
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
	blt      .loc_020A0BDC            ; 020A0C10 f1ffffba
	add      sp, sp, #0xc             ; 020A0C14 0cd08de2
	pop      {r4, r5, pc}             ; 020A0C18 3080bde8
	.word    0x022328F0          ; 020A0C1C


ScriptOp102BattleOption::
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


ScriptOp103BattleMusic::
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


ScriptOp104BattleBackground::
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


ScriptOp105BattleInit::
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


ScriptOp097MusicSave::
; General logic (not yet identified)
; arm at 0x020A0D00, 0x18 bytes
; calls: ScriptGetContext, MusicGetCurrent
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A0D00 10402de9
	bl       ScriptGetContext         ; 020A0D04 7defffeb
	mov      r4, r0                   ; 020A0D08 0040a0e1
	bl       MusicGetCurrent          ; 020A0D0C 01adffeb
	str      r0, [r4, #0xc0]          ; 020A0D10 c00084e5
	pop      {r4, pc}                 ; 020A0D14 1080bde8


ScriptOp098MusicRestore::
; General logic (not yet identified)
; arm at 0x020A0D18, 0x14 bytes
; calls: ScriptGetContext, MusicPlay
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A0D18 08402de9
	bl       ScriptGetContext         ; 020A0D1C 77efffeb
	ldr      r0, [r0, #0xc0]          ; 020A0D20 c00090e5
	bl       MusicPlay                ; 020A0D24 adacffeb
	pop      {r3, pc}                 ; 020A0D28 0880bde8


ScriptOp099StageTrigger::
; Script op 99 (stage id or -1, arg): picks the stage (from the map's default
; stage when -1), checks the map record's flag conditions and, when they pass,
; starts the event given by the stage table header words.  Previously mis-
; named flag_branch.
; arm at 0x020A0D2C, 0x100 bytes
; calls: ScriptGetContext, ScriptReadArg, OverlayLoad, StageMapDefaultStage, StageDataOpen, StageMapRecordGet, StageEncountersLoad, EventFlagTest ...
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
	bl       OverlayLoad              ; 020A0D50 30a7ffeb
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
	blt      .loc_020A0E20            ; 020A0E00 060000ba
	mov      r5, #0                   ; 020A0E04 0050a0e3
	mov      r0, r5                   ; 020A0E08 0500a0e1
	bl       ScriptSub_020ABD14       ; 020A0E0C c02b00eb
	mov      r0, r5                   ; 020A0E10 0500a0e1
	mov      r1, r4                   ; 020A0E14 0410a0e1
	ldm      r6, {r2, r3}             ; 020A0E18 0c0096e8
	bl       ScriptEncounterZoneSet   ; 020A0E1C a82b00eb
.loc_020A0E20:
	bl       StageEncountersFree      ; 020A0E20 d44900eb
	bl       StageDataClose           ; 020A0E24 434900eb
	pop      {r4, r5, r6, r7, r8, pc} ; 020A0E28 f081bde8


ScriptOp106ActorFaceActor::
; General logic (not yet identified)
; arm at 0x020A0E2C, 0x48 bytes
; calls: ScriptReadArg, ActorSetPose, ActorFaceActor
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
	bl       ActorFaceActor           ; 020A0E6C 5f2900eb
	pop      {r4, r5, r6, pc}         ; 020A0E70 7080bde8


ScriptOp109FadeOnPlayer::
; General logic (not yet identified)
; arm at 0x020A0E74, 0x74 bytes
; calls: ScriptGetContext, TaskCreate, ScriptWaitFor, ScriptClearRunFlag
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
	; func pointer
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
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020A0EBC 20009fe5
	mov      r1, #1                   ; 020A0EC0 0110a0e3
	str      r3, [r2, #0x18]          ; 020A0EC4 183082e5
	bl       ScriptWaitFor            ; 020A0EC8 16efffeb
	bl       ScriptClearRunFlag       ; 020A0ECC 0fefffeb
	pop      {r3, pc}                 ; 020A0ED0 0880bde8
	; func pointer -> FadeOnPlayerTask
	.word    0x020A0EE8          ; 020A0ED4
	; func pointer -> Sub_020A10F4
	.word    0x020A10F4          ; 020A0ED8
	.word    0x4D464144          ; 020A0EDC
	.word    0x022328F0          ; 020A0EE0
	; func pointer -> Sub_020A10D8
	.word    0x020A10D8          ; 020A0EE4


FadeOnPlayerTask::
; General logic (not yet identified)
; arm at 0x020A0EE8, 0x1F0 bytes
; calls: TaskGetCurrent, ActorGetPos, Sub_020ABA78, Sub_0208CB9C, Sub_0208D020, Sub_0208D04C, ScreenEffectStart, ScreenEffectIsIdle ...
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
	blt      .loc_020A0F34            ; 020A0F1C 040000ba
	beq      .loc_020A102C            ; 020A0F20 4100000a
	cmp      r1, #0xc9                ; 020A0F24 c90051e3
	beq      .loc_020A10A8            ; 020A0F28 5e00000a
	add      sp, sp, #0x14            ; 020A0F2C 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A0F30 7880bde8
.loc_020A0F34:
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
.loc_020A1054:
	mov      r0, #0                   ; 020A1054 0000a0e3
	bl       ScreenEffectIsIdle       ; 020A1058 3062ffeb
	cmp      r0, #0                   ; 020A105C 000050e3
	beq      .loc_020A1080            ; 020A1060 0600000a
	ldr      r0, [r4, #0x2c]          ; 020A1064 2c0094e5
	bl       Sub_0208CE9C             ; 020A1068 8bafffeb
	ldr      r0, [r4, #0x20]          ; 020A106C 200094e5
	add      sp, sp, #0x14            ; 020A1070 14d08de2
	add      r0, r0, #1               ; 020A1074 010080e2
	str      r0, [r4, #0x24]          ; 020A1078 240084e5
	pop      {r3, r4, r5, r6, pc}     ; 020A107C 7880bde8
.loc_020A1080:
	ldrh     r1, [r4, #0x34]          ; 020A1080 b413d4e1
	ldr      r0, [r4, #0x2c]          ; 020A1084 2c0094e5
	bl       Sub_0208D020             ; 020A1088 e4afffeb
	ldr      r0, [r4, #0x2c]          ; 020A108C 2c0094e5
	ldr      r1, [r4, #0x30]          ; 020A1090 301094e5
	ldr      r2, [r4, #0x38]          ; 020A1094 382094e5
	ldr      r3, [r4, #0x3c]          ; 020A1098 3c3094e5
	bl       Sub_0208CED8             ; 020A109C 8dafffeb
	add      sp, sp, #0x14            ; 020A10A0 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A10A4 7880bde8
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
	bl       TaskDelete               ; 020A10C8 1260ffeb
	add      sp, sp, #0x14            ; 020A10CC 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A10D0 7880bde8
	.word    0x00002710          ; 020A10D4


Sub_020A10D8::
; Leaf function (calls nothing)
; arm at 0x020A10D8, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020A10D8 10009fe5
	ldr      r0, [r0, #0x18]          ; 020A10DC 180090e5
	cmp      r0, #0                   ; 020A10E0 000050e3
	moveq    r0, #1                   ; 020A10E4 0100a003
	movne    r0, #0                   ; 020A10E8 0000a013
	bx       lr                       ; 020A10EC 1eff2fe1
	.word    0x022328F0          ; 020A10F0


Sub_020A10F4::
; Leaf function (calls nothing)
; arm at 0x020A10F4, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020A10F4 08009fe5
	mov      r1, #0                   ; 020A10F8 0010a0e3
	str      r1, [r0, #0x18]          ; 020A10FC 181080e5
	bx       lr                       ; 020A1100 1eff2fe1
	.word    0x022328F0          ; 020A1104


ScriptOp110Choice::
; General logic (not yet identified)
; arm at 0x020A1108, 0x1C4 bytes
; calls: ScriptGetContext, ScriptReadArg, MsgSetupPack3Slot6, Sub_020A5494, Format_021064D8, ScriptSub_020A5558, Thunk_020A55F8, ScriptSub_020A55EC ...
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
	bl       Sub_020A5494             ; 020A1160 cb1000eb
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
	bl       Thunk_020A55F8           ; 020A1244 eb1000eb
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
	bl       Thunk_020A55F8           ; 020A1288 da1000eb
	mov      r6, r0                   ; 020A128C 0060a0e1
	mov      r0, r4                   ; 020A1290 0400a0e1
	mov      r1, r5                   ; 020A1294 0510a0e1
	bl       ScriptSub_020A55EC       ; 020A1298 d31000eb
	mov      r2, r0                   ; 020A129C 0020a0e1
	add      r0, sp, #4               ; 020A12A0 04008de2
	mov      r1, r6                   ; 020A12A4 0610a0e1
.loc_020A12A8:
	bl       MsgWindowOpen            ; 020A12A8 04dfffeb
	bl       Thunk_02106530           ; 020A12AC 9f9401eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 020A12B0 10009fe5
	mov      r1, #1                   ; 020A12B4 0110a0e3
	bl       ScriptWaitFor            ; 020A12B8 1aeeffeb
	bl       ScriptClearRunFlag       ; 020A12BC 13eeffeb
	add      sp, sp, #0x50            ; 020A12C0 50d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A12C4 f88fbde8
	; func pointer -> MsgWindowIsClosed
	.word    0x0209AB68          ; 020A12C8


ScriptOp111IfTouchArea::
; General logic (not yet identified)
; arm at 0x020A12CC, 0xF0 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_020ABA78, TouchGetX, TouchGetY, MapFindArea, Thunk_0207B3A0, PointInQuad ...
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
	bl       MapFindArea              ; 020A1338 88f4ffeb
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
	bl       PointInQuad              ; 020A1398 d162ffeb
	cmp      r0, #0                   ; 020A139C 000050e3
	beq      .loc_020A13B0            ; 020A13A0 0200000a
	bl       Sub_0207B3F0             ; 020A13A4 1168ffeb
	add      sp, sp, #0x18            ; 020A13A8 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A13AC f087bde8
.loc_020A13B0:
	str      sb, [r8, #0x54]          ; 020A13B0 549088e5
	add      sp, sp, #0x18            ; 020A13B4 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A13B8 f087bde8


ScriptOp112IfTouchBox::
; General logic (not yet identified)
; arm at 0x020A13BC, 0xC4 bytes
; calls: ScriptGetContext, ScriptReadArg, TouchGetX, TouchGetY, Sub_02098D04, Thunk_0207B3A0, PointInQuad, Sub_0207B3F0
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
	bl       PointInQuad              ; 020A145C a062ffeb
	cmp      r0, #0                   ; 020A1460 000050e3
	beq      .loc_020A1474            ; 020A1464 0200000a
	bl       Sub_0207B3F0             ; 020A1468 e067ffeb
	add      sp, sp, #0x18            ; 020A146C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A1470 f883bde8
.loc_020A1474:
	str      r7, [r8, #0x54]          ; 020A1474 547088e5
	add      sp, sp, #0x18            ; 020A1478 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A147C f883bde8


ScriptOp113IfTouchObj::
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


ScriptOp115IfFacing::
; General logic (not yet identified)
; arm at 0x020A1514, 0xC0 bytes
; calls: ScriptGetContext, ScriptReadArg, ActorGetDirection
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
	bl       ActorGetDirection        ; 020A1540 d22700eb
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


ScriptOp119WorldMenu::
; General logic (not yet identified)
; arm at 0x020A15D4, 0x90 bytes
; calls: ScriptReadArg, ScriptGetContext, TaskCreate, ScriptWaitFor, ScriptClearRunFlag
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
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020A1638 20009fe5
	mov      r1, #1                   ; 020A163C 0110a0e3
	str      r3, [r2, #0x18]          ; 020A1640 183082e5
	bl       ScriptWaitFor            ; 020A1644 37edffeb
	bl       ScriptClearRunFlag       ; 020A1648 30edffeb
	pop      {r3, r4, r5, pc}         ; 020A164C 3880bde8
	; func pointer -> WorldMenuTask
	.word    0x020A1664          ; 020A1650
	; func pointer -> Sub_020A17A4
	.word    0x020A17A4          ; 020A1654
	.word    0x47524E44          ; 020A1658
	.word    0x022328F0          ; 020A165C
	; func pointer -> Sub_020A17C0
	.word    0x020A17C0          ; 020A1660


WorldMenuTask::
; General logic (not yet identified)
; arm at 0x020A1664, 0x140 bytes
; calls: TaskGetCurrent, WorldGetUnlocked, WorldSub_020B76DC, WorldSub_020B76A4, WorldSub_020B7728, WorldGetCurrent, TaskDelete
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
	blt      .loc_020A16B0            ; 020A1698 040000ba
	beq      .loc_020A16D8            ; 020A169C 0d00000a
	cmp      r1, #0xc9                ; 020A16A0 c90051e3
	beq      .loc_020A1744            ; 020A16A4 2600000a
	add      sp, sp, #0x28            ; 020A16A8 28d08de2
	pop      {r4, r5, r6, pc}         ; 020A16AC 7080bde8
.loc_020A16B0:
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
	bl       WorldGetUnlocked         ; 020A16F8 863100eb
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
	bl       WorldSub_020B76DC        ; 020A1728 eb5700eb
	bl       WorldSub_020B76A4        ; 020A172C dc5700eb
	ldr      r0, [r4, #0x20]          ; 020A1730 200094e5
	add      sp, sp, #0x28            ; 020A1734 28d08de2
	add      r0, r0, #1               ; 020A1738 010080e2
	str      r0, [r4, #0x24]          ; 020A173C 240084e5
	pop      {r4, r5, r6, pc}         ; 020A1740 7080bde8
.loc_020A1744:
	bl       WorldSub_020B7728        ; 020A1744 f75700eb
	cmp      r0, #0                   ; 020A1748 000050e3
	addeq    sp, sp, #0x28            ; 020A174C 28d08d02
	popeq    {r4, r5, r6, pc}         ; 020A1750 7080bd08
	ldr      r6, [r4, #0x2c]          ; 020A1754 2c6094e5
	mvn      r5, #0                   ; 020A1758 0050e0e3
	cmp      r6, r5                   ; 020A175C 050056e1
	bne      .loc_020A1778            ; 020A1760 0400001a
	bl       WorldGetCurrent          ; 020A1764 833100eb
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
	bl       TaskDelete               ; 020A1794 5f5effeb
	add      sp, sp, #0x28            ; 020A1798 28d08de2
	pop      {r4, r5, r6, pc}         ; 020A179C 7080bde8
	.word    0x00002710          ; 020A17A0


Sub_020A17A4::
; General logic (not yet identified)
; arm at 0x020A17A4, 0x1C bytes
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


Sub_020A17C0::
; Leaf function (calls nothing)
; arm at 0x020A17C0, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020A17C0 10009fe5
	ldr      r0, [r0, #0x18]          ; 020A17C4 180090e5
	cmp      r0, #0                   ; 020A17C8 000050e3
	moveq    r0, #1                   ; 020A17CC 0100a003
	movne    r0, #0                   ; 020A17D0 0000a013
	bx       lr                       ; 020A17D4 1eff2fe1
	.word    0x022328F0          ; 020A17D8


ScriptOp116AreaMap::
; General logic (not yet identified)
; arm at 0x020A17DC, 0xB8 bytes
; calls: ScriptReadArg, ScriptGetContext, ObjDestroy, TaskCreate, ScriptWaitFor, ScriptClearRunFlag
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
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020A1868 20009fe5
	mov      r1, #1                   ; 020A186C 0110a0e3
	str      r3, [r2, #0x18]          ; 020A1870 183082e5
	bl       ScriptWaitFor            ; 020A1874 abecffeb
	bl       ScriptClearRunFlag       ; 020A1878 a4ecffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020A187C f880bde8
	; func pointer -> AreaMapTask
	.word    0x020A1894          ; 020A1880
	; func pointer -> Sub_020A1AB0
	.word    0x020A1AB0          ; 020A1884
	.word    0x57524C44          ; 020A1888
	.word    0x022328F0          ; 020A188C
	; func pointer -> Sub_020A1AF4
	.word    0x020A1AF4          ; 020A1890


AreaMapTask::
; Contains a loop
; arm at 0x020A1894, 0x21C bytes
; calls: TaskGetCurrent, HeapAlloc, AllocCountInc, FieldStateStore, PlayerActorRemove, PartyActorsRemove, ActorExists, ActorRemove ...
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
.loc_020A18D4:
	b        .loc_020A1910            ; 020A18D4 0d0000ea
.loc_020A18D8:
	b        .loc_020A1A9C            ; 020A18D8 6f0000ea
.loc_020A18DC:
	b        .loc_020A1950            ; 020A18DC 1b0000ea
.loc_020A18E0:
	b        .loc_020A19AC            ; 020A18E0 310000ea
.loc_020A18E4:
	b        .loc_020A1A30            ; 020A18E4 510000ea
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
.loc_020A1910:
	ldr      r0, [pc, #0x190]         ; 020A1910 90019fe5
	ldr      r1, [pc, #0x190]         ; 020A1914 90119fe5
	ldr      r0, [r0]                 ; 020A1918 000090e5
	mov      r2, #4                   ; 020A191C 0420a0e3
	bl       HeapAlloc                ; 020A1920 691bfeeb
	movs     r5, r0                   ; 020A1924 0050b0e1
	beq      .loc_020A1930            ; 020A1928 0000000a
	bl       AllocCountInc            ; 020A192C f961ffeb
.loc_020A1930:
	mov      r1, r5                   ; 020A1930 0510a0e1
	mov      r0, #0                   ; 020A1934 0000a0e3
	str      r5, [r4, #0x28]          ; 020A1938 285084e5
	bl       FieldStateStore          ; 020A193C 502500eb
	mov      r0, #0xca                ; 020A1940 ca00a0e3
	add      sp, sp, #0x20            ; 020A1944 20d08de2
	str      r0, [r4, #0x24]          ; 020A1948 240084e5
	pop      {r4, r5, r6, pc}         ; 020A194C 7080bde8
.loc_020A1950:
	mov      r0, r5                   ; 020A1950 0500a0e1
	bl       PlayerActorRemove        ; 020A1954 cb2500eb
	mov      r0, r5                   ; 020A1958 0500a0e1
	bl       PartyActorsRemove        ; 020A195C 5f0100eb
	mov      r6, #8                   ; 020A1960 0860a0e3
.loc_020A1964:
	mov      r0, r5                   ; 020A1964 0500a0e1
	mov      r1, r6                   ; 020A1968 0610a0e1
	bl       ActorExists              ; 020A196C 732600eb
	cmp      r0, #0                   ; 020A1970 000050e3
	beq      .loc_020A1984            ; 020A1974 0200000a
	mov      r0, r5                   ; 020A1978 0500a0e1
	mov      r1, r6                   ; 020A197C 0610a0e1
	bl       ActorRemove              ; 020A1980 4e2600eb
.loc_020A1984:
	add      r6, r6, #1               ; 020A1984 016086e2
	cmp      r6, #0x1b                ; 020A1988 1b0056e3
	ble      .loc_020A1964            ; 020A198C f4ffffda
	mov      r0, #0                   ; 020A1990 0000a0e3
	bl       FieldMapRemove           ; 020A1994 f82400eb
	ldr      r0, [r4, #0x20]          ; 020A1998 200094e5
	add      sp, sp, #0x20            ; 020A199C 20d08de2
	add      r0, r0, #1               ; 020A19A0 010080e2
	str      r0, [r4, #0x24]          ; 020A19A4 240084e5
	pop      {r4, r5, r6, pc}         ; 020A19A8 7080bde8
.loc_020A19AC:
	mov      r0, #0                   ; 020A19AC 0000a0e3
	bl       FieldMapIsRemoved        ; 020A19B0 2c2500eb
	cmp      r0, #0                   ; 020A19B4 000050e3
	addeq    sp, sp, #0x20            ; 020A19B8 20d08d02
	popeq    {r4, r5, r6, pc}         ; 020A19BC 7080bd08
	bl       Display_02083B54         ; 020A19C0 6388ffeb
	ldr      r0, [r4, #0x34]          ; 020A19C4 340094e5
	str      r0, [sp, #8]             ; 020A19C8 08008de5
	bl       StoryGetPart             ; 020A19CC 473000eb
	str      r0, [sp, #0xc]           ; 020A19D0 0c008de5
	bl       AreaSub_020ADB50         ; 020A19D4 5d3000eb
	add      r1, r4, #0x2c            ; 020A19D8 2c1084e2
	str      r1, [sp, #0x14]          ; 020A19DC 14108de5
	str      r0, [sp, #0x10]          ; 020A19E0 10008de5
	bl       AreaGetOpen              ; 020A19E4 6b3000eb
	str      r0, [sp, #0x18]          ; 020A19E8 18008de5
	bl       AreaGetNew               ; 020A19EC 823000eb
	sub      r5, sp, #0x10            ; 020A19F0 10504de2
	add      lr, sp, #8               ; 020A19F4 08e08de2
	str      r0, [sp, #0x1c]          ; 020A19F8 1c008de5
	mov      ip, r5                   ; 020A19FC 05c0a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 020A1A00 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 020A1A04 0f00ace8
	ldm      lr, {r0, r1}             ; 020A1A08 03009ee8
	stm      ip, {r0, r1}             ; 020A1A0C 03008ce8
	ldm      r5, {r0, r1, r2, r3}     ; 020A1A10 0f0095e8
	bl       AreaSub_020B8FF0         ; 020A1A14 755d00eb
	bl       AreaSub_020B8FB4         ; 020A1A18 655d00eb
	ldr      r0, [r4, #0x20]          ; 020A1A1C 200094e5
	add      sp, sp, #0x20            ; 020A1A20 20d08de2
	add      r0, r0, #1               ; 020A1A24 010080e2
	str      r0, [r4, #0x24]          ; 020A1A28 240084e5
	pop      {r4, r5, r6, pc}         ; 020A1A2C 7080bde8
.loc_020A1A30:
	bl       AreaSub_020B9034         ; 020A1A30 7f5d00eb
	cmp      r0, #0                   ; 020A1A34 000050e3
	addeq    sp, sp, #0x20            ; 020A1A38 20d08d02
	popeq    {r4, r5, r6, pc}         ; 020A1A3C 7080bd08
	mov      r0, #2                   ; 020A1A40 0200a0e3
	bl       ModeChange               ; 020A1A44 3088ffeb
	ldr      r1, [r4, #0x28]          ; 020A1A48 281094e5
	mov      r0, r5                   ; 020A1A4C 0500a0e1
	bl       FieldStateRestore        ; 020A1A50 2e2500eb
	ldr      r0, [r4, #0x2c]          ; 020A1A54 2c0094e5
	sub      r1, r5, #1               ; 020A1A58 011045e2
	cmp      r0, r1                   ; 020A1A5C 010050e1
	beq      .loc_020A1A78            ; 020A1A60 0400000a
	bl       AreaClearNew             ; 020A1A64 7a3000eb
	ldr      r0, [r4, #0x34]          ; 020A1A68 340094e5
	bl       WorldSetCurrent          ; 020A1A6C bb3000eb
	ldr      r0, [r4, #0x2c]          ; 020A1A70 2c0094e5
	bl       AreaSub_020ADD90         ; 020A1A74 c53000eb
.loc_020A1A78:
	ldr      r2, [r4, #0x2c]          ; 020A1A78 2c2094e5
	ldr      r1, [r4, #0x30]          ; 020A1A7C 301094e5
	ldr      r0, [pc, #0x1c]          ; 020A1A80 1c009fe5
	str      r2, [r1]                 ; 020A1A84 002081e5
	add      sp, sp, #0x20            ; 020A1A88 20d08de2
	str      r0, [r4, #0x24]          ; 020A1A8C 240084e5
	pop      {r4, r5, r6, pc}         ; 020A1A90 7080bde8
.loc_020A1A94:
	mov      r0, r4                   ; 020A1A94 0400a0e1
	bl       TaskDelete               ; 020A1A98 9e5dffeb
.loc_020A1A9C:
	add      sp, sp, #0x20            ; 020A1A9C 20d08de2
	pop      {r4, r5, r6, pc}         ; 020A1AA0 7080bde8
	.word    0x00002710          ; 020A1AA4
	.word    0x02173614          ; 020A1AA8
	.word    0x00001164          ; 020A1AAC


Sub_020A1AB0::
; General logic (not yet identified)
; arm at 0x020A1AB0, 0x44 bytes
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


Sub_020A1AF4::
; Leaf function (calls nothing)
; arm at 0x020A1AF4, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020A1AF4 10009fe5
	ldr      r0, [r0, #0x18]          ; 020A1AF8 180090e5
	cmp      r0, #0                   ; 020A1AFC 000050e3
	moveq    r0, #1                   ; 020A1B00 0100a003
	movne    r0, #0                   ; 020A1B04 0000a013
	bx       lr                       ; 020A1B08 1eff2fe1
	.word    0x022328F0          ; 020A1B0C


ScriptOp118AreaUnlock::
; General logic (not yet identified)
; arm at 0x020A1B10, 0x10 bytes
; calls: ScriptReadArg, AreaUnlock
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A1B10 08402de9
	bl       ScriptReadArg            ; 020A1B14 eaebffeb
	bl       AreaUnlock               ; 020A1B18 5b3000eb
	pop      {r3, pc}                 ; 020A1B1C 0880bde8


ScriptOp117WorldUnlock::
; General logic (not yet identified)
; arm at 0x020A1B20, 0x10 bytes
; calls: ScriptReadArg, WorldUnlock
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A1B20 08402de9
	bl       ScriptReadArg            ; 020A1B24 e6ebffeb
	bl       WorldUnlock              ; 020A1B28 683000eb
	pop      {r3, pc}                 ; 020A1B2C 0880bde8


ScriptOp120ShopOpen::
; General logic (not yet identified)
; arm at 0x020A1B30, 0xA0 bytes
; calls: ScriptGetContext, ScriptReadArg, ObjDestroy, TaskCreate, ScriptWaitFor, ScriptClearRunFlag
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
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020A1BA4 20009fe5
	mov      r1, #1                   ; 020A1BA8 0110a0e3
	str      r3, [r2, #0x18]          ; 020A1BAC 183082e5
	bl       ScriptWaitFor            ; 020A1BB0 dcebffeb
	bl       ScriptClearRunFlag       ; 020A1BB4 d5ebffeb
	pop      {r4, r5, r6, pc}         ; 020A1BB8 7080bde8
	; func pointer -> ShopTask
	.word    0x020A1BD0          ; 020A1BBC
	; func pointer -> Sub_020A1DAC
	.word    0x020A1DAC          ; 020A1BC0
	.word    0x53484F50          ; 020A1BC4
	.word    0x022328F0          ; 020A1BC8
	; func pointer -> Sub_020A1DF0
	.word    0x020A1DF0          ; 020A1BCC


ShopTask::
; Contains a loop
; arm at 0x020A1BD0, 0x1DC bytes
; calls: TaskGetCurrent, HeapAlloc, AllocCountInc, FieldStateStore, ScreenEffectStart, ScreenEffectIsIdle, PlayerActorRemove, PartyActorsRemove ...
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
	bl       FieldStateStore          ; 020A1C78 812400eb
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
	bl       PlayerActorRemove        ; 020A1CB4 f32400eb
	mov      r0, r5                   ; 020A1CB8 0500a0e1
	bl       PartyActorsRemove        ; 020A1CBC 870000eb
	mov      r6, #8                   ; 020A1CC0 0860a0e3
.loc_020A1CC4:
	mov      r0, r5                   ; 020A1CC4 0500a0e1
	mov      r1, r6                   ; 020A1CC8 0610a0e1
	bl       ActorExists              ; 020A1CCC 9b2500eb
	cmp      r0, #0                   ; 020A1CD0 000050e3
	beq      .loc_020A1CE4            ; 020A1CD4 0200000a
	mov      r0, r5                   ; 020A1CD8 0500a0e1
	mov      r1, r6                   ; 020A1CDC 0610a0e1
	bl       ActorRemove              ; 020A1CE0 762500eb
.loc_020A1CE4:
	add      r6, r6, #1               ; 020A1CE4 016086e2
	cmp      r6, #0x1b                ; 020A1CE8 1b0056e3
	ble      .loc_020A1CC4            ; 020A1CEC f4ffffda
	mov      r0, #0                   ; 020A1CF0 0000a0e3
	bl       FieldMapRemove           ; 020A1CF4 202400eb
	ldr      r0, [r4, #0x20]          ; 020A1CF8 200094e5
	add      r0, r0, #1               ; 020A1CFC 010080e2
	str      r0, [r4, #0x24]          ; 020A1D00 240084e5
	pop      {r4, r5, r6, pc}         ; 020A1D04 7080bde8
.loc_020A1D08:
	mov      r0, r5                   ; 020A1D08 0500a0e1
	bl       FieldMapIsRemoved        ; 020A1D0C 552400eb
	cmp      r0, #0                   ; 020A1D10 000050e3
	popeq    {r4, r5, r6, pc}         ; 020A1D14 7080bd08
	bl       Display_02083B54         ; 020A1D18 8d87ffeb
	mov      r0, r5                   ; 020A1D1C 0500a0e1
	bl       OverlayLoad              ; 020A1D20 3ca3ffeb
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
	bl       FieldStateRestore        ; 020A1D54 6d2400eb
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
	bl       TaskDelete               ; 020A1D98 de5cffeb
	pop      {r4, r5, r6, pc}         ; 020A1D9C 7080bde8
	.word    0x00002710          ; 020A1DA0
	.word    0x02173614          ; 020A1DA4
	.word    0x00001164          ; 020A1DA8


Sub_020A1DAC::
; General logic (not yet identified)
; arm at 0x020A1DAC, 0x44 bytes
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


Sub_020A1DF0::
; Leaf function (calls nothing)
; arm at 0x020A1DF0, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020A1DF0 10009fe5
	ldr      r0, [r0, #0x18]          ; 020A1DF4 180090e5
	cmp      r0, #0                   ; 020A1DF8 000050e3
	moveq    r0, #1                   ; 020A1DFC 0100a003
	movne    r0, #0                   ; 020A1E00 0000a013
	bx       lr                       ; 020A1E04 1eff2fe1
	.word    0x022328F0          ; 020A1E08


ScriptOp121GiveItem::
; General logic (not yet identified)
; arm at 0x020A1E0C, 0x48 bytes
; calls: ScriptReadArg, ItemGetClass, InventoryRaiseCount, InventoryAddItem, ScriptSub_020A5444
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A1E0C 38402de9
	bl       ScriptReadArg            ; 020A1E10 2bebffeb
	mov      r4, r0                   ; 020A1E14 0040a0e1
	bl       ScriptReadArg            ; 020A1E18 29ebffeb
	mov      r5, r0                   ; 020A1E1C 0050a0e1
	mov      r0, r4                   ; 020A1E20 0400a0e1
	bl       ItemGetClass             ; 020A1E24 602d00eb
	cmp      r0, #4                   ; 020A1E28 040050e3
	mov      r0, r4                   ; 020A1E2C 0400a0e1
	mov      r1, r5                   ; 020A1E30 0510a0e1
	bne      .loc_020A1E40            ; 020A1E34 0100001a
	bl       InventoryRaiseCount      ; 020A1E38 bb2d00eb
	b        .loc_020A1E44            ; 020A1E3C 000000ea
.loc_020A1E40:
	bl       InventoryAddItem         ; 020A1E40 782d00eb
.loc_020A1E44:
	mov      r0, r4                   ; 020A1E44 0400a0e1
	mov      r1, r5                   ; 020A1E48 0510a0e1
	bl       ScriptSub_020A5444       ; 020A1E4C 7c0d00eb
	pop      {r3, r4, r5, pc}         ; 020A1E50 3880bde8


ScriptOp122GiveBits::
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


ScriptOp123GiveTamerPoints::
; General logic (not yet identified)
; arm at 0x020A1E74, 0x20 bytes
; calls: ScriptReadArg, ScriptSub_020A5424, TamerPointsAdd
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A1E74 10402de9
	bl       ScriptReadArg            ; 020A1E78 11ebffeb
	mov      r4, r0                   ; 020A1E7C 0040a0e1
	asr      r1, r4, #0x1f            ; 020A1E80 c41fa0e1
	bl       ScriptSub_020A5424       ; 020A1E84 660d00eb
	mov      r0, r4                   ; 020A1E88 0400a0e1
	bl       TamerPointsAdd           ; 020A1E8C 952e00eb
	pop      {r4, pc}                 ; 020A1E90 1080bde8


ScriptOp124TextboxShake::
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


PartyActorsRemove::
; General logic (not yet identified)
; arm at 0x020A1EE0, 0x2C bytes
; calls: PartySub_020AB1F8
; called from 9 known site(s)
	.arm
	push     {r4, lr}                 ; 020A1EE0 10402de9
	mov      r4, r0                   ; 020A1EE4 0040a0e1
	mov      r1, #0                   ; 020A1EE8 0010a0e3
	bl       PartySub_020AB1F8        ; 020A1EEC c12400eb
	mov      r0, r4                   ; 020A1EF0 0400a0e1
	mov      r1, #1                   ; 020A1EF4 0110a0e3
	bl       PartySub_020AB1F8        ; 020A1EF8 be2400eb
	mov      r0, r4                   ; 020A1EFC 0400a0e1
	mov      r1, #2                   ; 020A1F00 0210a0e3
	bl       PartySub_020AB1F8        ; 020A1F04 bb2400eb
	pop      {r4, pc}                 ; 020A1F08 1080bde8


Sub_020A1F0C::
; Contains a loop
; arm at 0x020A1F0C, 0x6C bytes
; calls: PartyGetUid, DigimonFindByUid, Sub_020AB118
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
.loc_020A1F2C:
	mov      r0, r5                   ; 020A1F2C 0500a0e1
	bl       PartyGetUid              ; 020A1F30 0d3100eb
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
	blt      .loc_020A1F2C            ; 020A1F6C eeffffba
	add      sp, sp, #8               ; 020A1F70 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A1F74 f883bde8


ScriptOp126PartyActorsRemove::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A1F78, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020A1F78 04c09fe5
	mov      r0, #0                   ; 020A1F7C 0000a0e3
	bx       ip                       ; 020A1F80 1cff2fe1
	; func pointer -> PartyActorsRemove
	.word    0x020A1EE0          ; 020A1F84


ScriptOp125PartyActorsPlace::
; General logic (not yet identified)
; arm at 0x020A1F88, 0x4C bytes
; calls: ActorGetPos, PartyTrailReset, Sub_020A1F0C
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
	bl       PartyTrailReset          ; 020A1FB8 432400eb
	ldr      r1, [sp, #4]             ; 020A1FBC 04109de5
	ldr      r2, [sp]                 ; 020A1FC0 00209de5
	mov      r0, r4                   ; 020A1FC4 0400a0e1
	bl       Sub_020A1F0C             ; 020A1FC8 cfffffeb
	add      sp, sp, #8               ; 020A1FCC 08d08de2
	pop      {r4, pc}                 ; 020A1FD0 1080bde8


ScriptOp129PartyTrailReset::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A1FD4, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020A1FD4 04c09fe5
	mov      r0, #0                   ; 020A1FD8 0000a0e3
	bx       ip                       ; 020A1FDC 1cff2fe1
	; func pointer -> PartyTrailReset
	.word    0x020AB0CC          ; 020A1FE0


ScriptOp151LabOpen::
; General logic (not yet identified)
; arm at 0x020A1FE4, 0x58 bytes
; calls: ScriptReadArg, ScriptSub_020AF198, ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	; func pointer
	ldr      r2, [pc, #0x28]          ; 020A2004 28209fe5
	mov      r0, #1                   ; 020A2008 0100a0e3
	str      r2, [sp, #4]             ; 020A200C 04208de5
	str      r0, [sp, #8]             ; 020A2010 08008de5
	ldr      r2, [pc, #0x1c]          ; 020A2014 1c209fe5
	mov      r0, #0                   ; 020A2018 0000a0e3
	mov      r3, #6                   ; 020A201C 0630a0e3
	bl       ScriptOpenScreen         ; 020A2020 8c0500eb
	bl       ScriptClearRunFlag       ; 020A2024 b9eaffeb
	add      sp, sp, #0xc             ; 020A2028 0cd08de2
	ldm      sp!, {pc}                ; 020A202C 0080bde8
	; func pointer -> Sub_020A203C
	.word    0x020A203C          ; 020A2030
	; func pointer -> Thunk_020A2050
	.word    0x020A2050          ; 020A2034
	.word    0x4C41424F          ; 020A2038


Sub_020A203C::
; General logic (not yet identified)
; arm at 0x020A203C, 0x14 bytes
; calls: OverlayLoad, LabStart
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A203C 08402de9
	mov      r0, #0                   ; 020A2040 0000a0e3
	bl       OverlayLoad              ; 020A2044 73a2ffeb
	bl       LabStart                 ; 020A2048 ac2901eb
	pop      {r3, pc}                 ; 020A204C 0880bde8


Thunk_020A2050::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A2050, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020A2050 00c09fe5
	bx       ip                       ; 020A2054 1cff2fe1
	; func pointer -> LabIsClosed
	.word    0x020EC744          ; 020A2058


ScriptOp152FarmOpen::
; General logic (not yet identified)
; arm at 0x020A205C, 0x60 bytes
; calls: ScriptReadArg, ScriptSub_02112598, ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	; func pointer
	ldr      r2, [pc, #0x2c]          ; 020A2080 2c209fe5
	mov      r0, #1                   ; 020A2084 0100a0e3
	str      r2, [sp, #4]             ; 020A2088 04208de5
	str      r0, [sp, #8]             ; 020A208C 08008de5
	mov      r0, #0                   ; 020A2090 0000a0e3
	ldr      r2, [pc, #0x1c]          ; 020A2094 1c209fe5
	mov      r3, #0xe                 ; 020A2098 0e30a0e3
	bl       ScriptOpenScreen         ; 020A209C 6d0500eb
	str      r4, [r0, #0x50]          ; 020A20A0 504080e5
	bl       ScriptClearRunFlag       ; 020A20A4 99eaffeb
	add      sp, sp, #0xc             ; 020A20A8 0cd08de2
	pop      {r3, r4, pc}             ; 020A20AC 1880bde8
	; func pointer -> Sub_020A20BC
	.word    0x020A20BC          ; 020A20B0
	; func pointer -> Thunk_020A20D8
	.word    0x020A20D8          ; 020A20B4
	.word    0x4641524D          ; 020A20B8


Sub_020A20BC::
; General logic (not yet identified)
; arm at 0x020A20BC, 0x1C bytes
; calls: OverlayLoad
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A20BC 10402de9
	mov      r4, #0                   ; 020A20C0 0040a0e3
	mov      r0, r4                   ; 020A20C4 0400a0e1
	bl       OverlayLoad              ; 020A20C8 52a2ffeb
	mov      r0, r4                   ; 020A20CC 0400a0e1
	bl       #0x223e0dc               ; 020A20D0 017006eb
	pop      {r4, pc}                 ; 020A20D4 1080bde8


Thunk_020A20D8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A20D8, 0xC bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc]                 ; 020A20D8 00c09fe5
	bx       ip                       ; 020A20DC 1cff2fe1
	.word    0x0223ECCC          ; 020A20E0


ScriptOp185WirelessOpen::
; General logic (not yet identified)
; arm at 0x020A20E4, 0x54 bytes
; calls: ScriptSub_02112598, ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	bl       ScriptOpenScreen         ; 020A211C 4d0500eb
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
; calls: OverlayLoad
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2138 08402de9
	mov      r0, #3                   ; 020A213C 0300a0e3
	bl       OverlayLoad              ; 020A2140 34a2ffeb
	mov      r0, #0                   ; 020A2144 0000a0e3
	bl       #0x226a54c               ; 020A2148 ff2007eb
	pop      {r3, pc}                 ; 020A214C 0880bde8


Sub_020A2150::
; General logic (not yet identified)
; arm at 0x020A2150, 0x20 bytes
; calls: OverlayLoad
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2150 08402de9
	bl       #0x226a5b0               ; 020A2154 152107eb
	cmp      r0, #0                   ; 020A2158 000050e3
	mov      r0, #0                   ; 020A215C 0000a0e3
	popeq    {r3, pc}                 ; 020A2160 0880bd08
	bl       OverlayLoad              ; 020A2164 2ba2ffeb
	mov      r0, #1                   ; 020A2168 0100a0e3
	pop      {r3, pc}                 ; 020A216C 0880bde8


ScriptOp153FieldScreen::
; General logic (not yet identified)
; arm at 0x020A2170, 0x5C bytes
; calls: ScriptReadArg, ScriptSub_020A21CC, ScriptWaitFor, ScriptClearRunFlag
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
.loc_020A2198:
	b        .loc_020A21A8            ; 020A2198 020000ea
.loc_020A219C:
	b        .loc_020A21A8            ; 020A219C 010000ea
.loc_020A21A0:
	b        .loc_020A21A8            ; 020A21A0 000000ea
.loc_020A21A4:
	b        .loc_020A21B0            ; 020A21A4 010000ea
.loc_020A21A8:
	; func pointer
	ldr      r0, [pc, #0x14]          ; 020A21A8 14009fe5
	b        .loc_020A21B4            ; 020A21AC 000000ea
.loc_020A21B0:
	; func pointer
	ldr      r0, [pc, #0x10]          ; 020A21B0 10009fe5
.loc_020A21B4:
	mov      r1, #1                   ; 020A21B4 0110a0e3
	bl       ScriptWaitFor            ; 020A21B8 5aeaffeb
.loc_020A21BC:
	bl       ScriptClearRunFlag       ; 020A21BC 53eaffeb
	pop      {r4, pc}                 ; 020A21C0 1080bde8
	; func pointer -> Thunk_020A2214
	.word    0x020A2214          ; 020A21C4
	; func pointer -> Thunk_020A2224
	.word    0x020A2224          ; 020A21C8


ScriptSub_020A21CC::
; General logic (not yet identified)
; arm at 0x020A21CC, 0x48 bytes
; calls: FieldScreenOpen, ScriptSub_02113DAC, FieldScreenClose
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020A21CC 08402de9
	cmp      r0, #3                   ; 020A21D0 030050e3
	addls    pc, pc, r0, lsl #2       ; 020A21D4 00f18f90
	pop      {r3, pc}                 ; 020A21D8 0880bde8
.loc_020A21DC:
	b        .loc_020A21EC            ; 020A21DC 020000ea
.loc_020A21E0:
	b        .loc_020A21FC            ; 020A21E0 050000ea
.loc_020A21E4:
	b        .loc_020A21FC            ; 020A21E4 040000ea
.loc_020A21E8:
	b        .loc_020A2208            ; 020A21E8 060000ea
.loc_020A21EC:
	mvn      r0, #0                   ; 020A21EC 0000e0e3
	mov      r1, #0                   ; 020A21F0 0010a0e3
	bl       FieldScreenOpen          ; 020A21F4 6ac201eb
	pop      {r3, pc}                 ; 020A21F8 0880bde8
.loc_020A21FC:
	mov      r0, #1                   ; 020A21FC 0100a0e3
	bl       ScriptSub_02113DAC       ; 020A2200 e9c601eb
	pop      {r3, pc}                 ; 020A2204 0880bde8
.loc_020A2208:
	mov      r0, r1                   ; 020A2208 0100a0e1
	bl       FieldScreenClose         ; 020A220C e7c601eb
	pop      {r3, pc}                 ; 020A2210 0880bde8


Thunk_020A2214::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A2214, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020A2214 04c09fe5
	mov      r0, #1                   ; 020A2218 0100a0e3
	bx       ip                       ; 020A221C 1cff2fe1
	; func pointer -> FieldScreenIsReady
	.word    0x02113DF4          ; 020A2220


Thunk_020A2224::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A2224, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020A2224 04c09fe5
	mov      r0, #1                   ; 020A2228 0100a0e3
	bx       ip                       ; 020A222C 1cff2fe1
	; func pointer -> FieldScreenIsClosed
	.word    0x02113DD8          ; 020A2230


ScriptOp130ImageMove::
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
; calls: Sub_0207FB88, Math_0200144C, TaskCreate, ScriptWaitFor, ScriptClearRunFlag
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
	bl       ScriptWaitFor            ; 020A23F8 cae9ffeb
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
; calls: TaskGetCurrent, Sub_02079BE8, BgSetScroll, TaskDelete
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
	bl       BgSetScroll              ; 020A2494 ad75ffeb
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
	bl       TaskDelete               ; 020A24C0 145bffeb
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


ScriptOp131ImageSetPosition::
; Uses multiply instructions
; arm at 0x020A2548, 0x40 bytes
; calls: ScriptGetContext, ScriptReadArg, BgSetScroll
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
	bl       BgSetScroll              ; 020A2580 7275ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020A2584 f880bde8


ScriptOp132ActorChangeSprite::
; General logic (not yet identified)
; arm at 0x020A2588, 0xF8 bytes
; calls: ScriptReadArg, ActorExists, ActorGetPos, ActorRemove, PlayerActorCreate, ActorCreate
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
	bl       ActorRemove              ; 020A25FC 2f2300eb
	cmn      r7, #1                   ; 020A2600 010077e3
	bne      .loc_020A2624            ; 020A2604 0600001a
	ldr      r1, [sp]                 ; 020A2608 00109de5
	ldr      r2, [sp, #4]             ; 020A260C 04209de5
	mov      r0, r8                   ; 020A2610 0800a0e1
	mov      r3, r6                   ; 020A2614 0630a0e1
	bl       PlayerActorCreate        ; 020A2618 6f2200eb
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
	bl       ActorCreate              ; 020A2674 f82200eb
	add      sp, sp, #0x30            ; 020A2678 30d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A267C f087bde8


ScriptOp133VarGetInfo::
; Contains a loop
; arm at 0x020A2680, 0x25C bytes
; calls: ScriptGetContext, ScriptReadArg, InventoryGetCountB, InventoryItemIsNew, InventoryGetCount, TamerPointsGet, BitsGet, QuestCountFinished ...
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
.loc_020A26B8:
	b        .loc_020A26EC            ; 020A26B8 0b0000ea
.loc_020A26BC:
	b        .loc_020A26F8            ; 020A26BC 0d0000ea
.loc_020A26C0:
	b        .loc_020A2718            ; 020A26C0 140000ea
.loc_020A26C4:
	b        .loc_020A2720            ; 020A26C4 150000ea
.loc_020A26C8:
	b        .loc_020A2728            ; 020A26C8 160000ea
.loc_020A26CC:
	b        .loc_020A2730            ; 020A26CC 170000ea
.loc_020A26D0:
	b        .loc_020A2738            ; 020A26D0 180000ea
.loc_020A26D4:
	b        .loc_020A2758            ; 020A26D4 1f0000ea
.loc_020A26D8:
	b        .loc_020A2790            ; 020A26D8 2c0000ea
.loc_020A26DC:
	b        .loc_020A2774            ; 020A26DC 240000ea
.loc_020A26E0:
	b        .loc_020A27AC            ; 020A26E0 310000ea
.loc_020A26E4:
	b        .loc_020A27D4            ; 020A26E4 3a0000ea
.loc_020A26E8:
	b        .loc_020A2804            ; 020A26E8 450000ea
.loc_020A26EC:
	bl       InventoryGetCountB       ; 020A26EC 322b00eb
.loc_020A26F0:
	mov      r6, r0                   ; 020A26F0 0060a0e1
	b        .loc_020A28C8            ; 020A26F4 730000ea
.loc_020A26F8:
	bl       InventoryItemIsNew       ; 020A26F8 a92b00eb
	cmp      r0, #0                   ; 020A26FC 000050e3
	bne      .loc_020A28C8            ; 020A2700 7000001a
	mov      r0, r7                   ; 020A2704 0700a0e1
	bl       InventoryGetCount        ; 020A2708 7e2b00eb
	cmp      r0, #0                   ; 020A270C 000050e3
	movgt    r6, #1                   ; 020A2710 0160a0c3
	b        .loc_020A28C8            ; 020A2714 6b0000ea
.loc_020A2718:
	bl       InventoryItemIsNew       ; 020A2718 a12b00eb
	b        .loc_020A26F0            ; 020A271C f3ffffea
.loc_020A2720:
	bl       TamerPointsGet           ; 020A2720 572c00eb
	b        .loc_020A26F0            ; 020A2724 f1ffffea
.loc_020A2728:
	bl       BitsGet                  ; 020A2728 3e2c00eb
	b        .loc_020A26F0            ; 020A272C efffffea
.loc_020A2730:
	bl       QuestCountFinished       ; 020A2730 b1ce00eb
	b        .loc_020A26F0            ; 020A2734 edffffea
.loc_020A2738:
	ldr      r1, [pc, #0x198]         ; 020A2738 98119fe5
	cmp      r7, r1                   ; 020A273C 010057e1
	blt      .loc_020A28C8            ; 020A2740 600000ba
	add      r1, r1, #0xfc            ; 020A2744 fc1081e2
	cmp      r7, r1                   ; 020A2748 010057e1
	bgt      .loc_020A28C8            ; 020A274C 5d0000ca
	bl       ScriptSub_020AD4E4       ; 020A2750 632b00eb
	b        .loc_020A26F0            ; 020A2754 e5ffffea
.loc_020A2758:
	bl       #0x223ed40               ; 020A2758 787106eb
	cmp      r1, r6                   ; 020A275C 060051e1
	cmpeq    r0, r6                   ; 020A2760 06005001
	beq      .loc_020A28C8            ; 020A2764 5700000a
	bl       DigimonFindByUid         ; 020A2768 cf2d00eb
	ldrsh    r6, [r0, #0xc]           ; 020A276C fc60d0e1
	b        .loc_020A28C8            ; 020A2770 540000ea
.loc_020A2774:
	bl       #0x223ed40               ; 020A2774 717106eb
	cmp      r1, r6                   ; 020A2778 060051e1
	cmpeq    r0, r6                   ; 020A277C 06005001
	beq      .loc_020A28C8            ; 020A2780 5000000a
	add      r2, sp, #0               ; 020A2784 00208de2
	bl       ScriptSub_0210C828       ; 020A2788 26a801eb
	b        .loc_020A26F0            ; 020A278C d7ffffea
.loc_020A2790:
	bl       #0x223ed40               ; 020A2790 6a7106eb
	cmp      r1, r6                   ; 020A2794 060051e1
	cmpeq    r0, r6                   ; 020A2798 06005001
	beq      .loc_020A28C8            ; 020A279C 4900000a
	bl       DigimonFindByUid         ; 020A27A0 c12d00eb
	ldrsb    r6, [r0, #0x3a]          ; 020A27A4 da63d0e1
	b        .loc_020A28C8            ; 020A27A8 460000ea
.loc_020A27AC:
	bl       #0x223ed40               ; 020A27AC 637106eb
	cmp      r1, r6                   ; 020A27B0 060051e1
	cmpeq    r0, r6                   ; 020A27B4 06005001
	beq      .loc_020A28C8            ; 020A27B8 4200000a
	bl       DigimonFindByUid         ; 020A27BC ba2d00eb
	ldrsh    r0, [r0, #0xc]           ; 020A27C0 fc00d0e1
	bl       SpeciesGetInfo           ; 020A27C4 032800eb
	ldr      r0, [r0]                 ; 020A27C8 000090e5
	ldrsb    r6, [r0, #2]             ; 020A27CC d260d0e1
	b        .loc_020A28C8            ; 020A27D0 3c0000ea
.loc_020A27D4:
	bl       #0x223ed40               ; 020A27D4 597106eb
	cmp      r1, r6                   ; 020A27D8 060051e1
	cmpeq    r0, r6                   ; 020A27DC 06005001
	beq      .loc_020A28C8            ; 020A27E0 3800000a
	bl       DigimonFindByUid         ; 020A27E4 b02d00eb
	ldrsh    r0, [r0, #0xc]           ; 020A27E8 fc00d0e1
	bl       SpeciesGetInfo           ; 020A27EC f92700eb
	ldr      r0, [r0]                 ; 020A27F0 000090e5
	ldrh     r0, [r0, #0x12]          ; 020A27F4 b201d0e1
	lsl      r0, r0, #0x18            ; 020A27F8 000ca0e1
	lsr      r6, r0, #0x1b            ; 020A27FC a06da0e1
	b        .loc_020A28C8            ; 020A2800 300000ea
.loc_020A2804:
	bl       #0x223ed40               ; 020A2804 4d7106eb
	cmp      r1, r6                   ; 020A2808 060051e1
	cmpeq    r0, r6                   ; 020A280C 06005001
	beq      .loc_020A28C8            ; 020A2810 2c00000a
	bl       ScriptSub_020AE9B8       ; 020A2814 673000eb
	bl       Sub_020AE8B8             ; 020A2818 263000eb
	ldrsh    r0, [r0, #0xb4]          ; 020A281C f40bd0e1
	sub      r1, r6, #1               ; 020A2820 011046e2
	cmp      r0, r1                   ; 020A2824 010050e1
	beq      .loc_020A28C8            ; 020A2828 2600000a
	bl       ItemGetRecord            ; 020A282C 2c2800eb
	ldr      r1, [r0, #0xc]           ; 020A2830 0c1090e5
	ldrsh    r0, [r1]                 ; 020A2834 f000d1e1
	cmp      r0, #1                   ; 020A2838 010050e3
	ldrsb    r0, [r1, #8]             ; 020A283C d800d1e1
	bne      .loc_020A2854            ; 020A2840 0300001a
	cmp      r0, #0x11                ; 020A2844 110050e3
	moveq    r6, #6                   ; 020A2848 0660a003
	movne    r6, #7                   ; 020A284C 0760a013
	b        .loc_020A28C8            ; 020A2850 1c0000ea
.loc_020A2854:
	cmp      r0, #0xf                 ; 020A2854 0f0050e3
	addls    pc, pc, r0, lsl #2       ; 020A2858 00f18f90
	b        .loc_020A28C8            ; 020A285C 190000ea
.loc_020A2860:
	b        .loc_020A28C8            ; 020A2860 180000ea
.loc_020A2864:
	b        .loc_020A28A0            ; 020A2864 0d0000ea
.loc_020A2868:
	b        .loc_020A28A0            ; 020A2868 0c0000ea
.loc_020A286C:
	b        .loc_020A28A4            ; 020A286C 0c0000ea
.loc_020A2870:
	b        .loc_020A28AC            ; 020A2870 0d0000ea
.loc_020A2874:
	b        .loc_020A28B4            ; 020A2874 0e0000ea
.loc_020A2878:
	b        .loc_020A28C4            ; 020A2878 110000ea
.loc_020A287C:
	b        .loc_020A28C4            ; 020A287C 100000ea
.loc_020A2880:
	b        .loc_020A28C4            ; 020A2880 0f0000ea
.loc_020A2884:
	b        .loc_020A28C4            ; 020A2884 0e0000ea
.loc_020A2888:
	b        .loc_020A28C4            ; 020A2888 0d0000ea
.loc_020A288C:
	b        .loc_020A28C4            ; 020A288C 0c0000ea
.loc_020A2890:
	b        .loc_020A28C4            ; 020A2890 0b0000ea
.loc_020A2894:
	b        .loc_020A28C4            ; 020A2894 0a0000ea
.loc_020A2898:
	b        .loc_020A28C4            ; 020A2898 090000ea
.loc_020A289C:
	b        .loc_020A28BC            ; 020A289C 060000ea
.loc_020A28A0:
	b        .loc_020A28C8            ; 020A28A0 080000ea
.loc_020A28A4:
	mov      r6, #2                   ; 020A28A4 0260a0e3
	b        .loc_020A28C8            ; 020A28A8 060000ea
.loc_020A28AC:
	mov      r6, #3                   ; 020A28AC 0360a0e3
	b        .loc_020A28C8            ; 020A28B0 040000ea
.loc_020A28B4:
	mov      r6, #4                   ; 020A28B4 0460a0e3
	b        .loc_020A28C8            ; 020A28B8 020000ea
.loc_020A28BC:
	mov      r6, #5                   ; 020A28BC 0560a0e3
	b        .loc_020A28C8            ; 020A28C0 000000ea
.loc_020A28C4:
	mov      r6, #1                   ; 020A28C4 0160a0e3
.loc_020A28C8:
	add      r0, r4, r5, lsl #2       ; 020A28C8 050184e0
	str      r6, [r0, #0x78]          ; 020A28CC 786080e5
	add      sp, sp, #0xc             ; 020A28D0 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020A28D4 f881bde8
	.word    0x0000021B          ; 020A28D8


ScriptOp169IfNoDigimonMark::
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


ScriptOp170DigimonMark::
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


ScriptOp171IfQuest::
; General logic (not yet identified)
; arm at 0x020A2934, 0xE4 bytes
; calls: ScriptGetContext, ScriptReadArg, QuestFindActive, QuestDataOpen, QuestDataGet, QuestGetStep, EventFlagTest, QuestDataClose
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020A2934 f8432de9
	bl       ScriptGetContext         ; 020A2938 70e8ffeb
	mov      r6, r0                   ; 020A293C 0060a0e1
	bl       ScriptReadArg            ; 020A2940 5fe8ffeb
	mov      r7, r0                   ; 020A2944 0070a0e1
	bl       ScriptReadArg            ; 020A2948 5de8ffeb
	mov      r8, r0                   ; 020A294C 0080a0e1
	bl       QuestFindActive          ; 020A2950 86cd00eb
	mov      r5, r0                   ; 020A2954 0050a0e1
	cmn      r5, #1                   ; 020A2958 010075e3
	streq    r7, [r6, #0x54]          ; 020A295C 54708605
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A2960 f883bd08
	bl       QuestDataOpen            ; 020A2964 57cd00eb
	mov      r0, r5                   ; 020A2968 0500a0e1
	bl       QuestDataGet             ; 020A296C 79cd00eb
	mov      r4, r0                   ; 020A2970 0040a0e1
	add      r1, sp, #0               ; 020A2974 00108de2
	mov      r0, r5                   ; 020A2978 0500a0e1
	bl       QuestGetStep             ; 020A297C 94ce00eb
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
	bl       QuestDataClose           ; 020A2A10 3bcd00eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A2A14 f883bde8


ScriptOp172QuestSayReward::
; Contains a loop
; arm at 0x020A2A18, 0x11C bytes
; calls: ScriptGetContext, ScriptReadArg, QuestFindActive, QuestDataOpen, QuestDataGet, ScriptSub_020A2B34, Sub_020A5168, ScriptSaySetup ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A2A18 f8402de9
	sub      sp, sp, #8               ; 020A2A1C 08d04de2
	bl       ScriptGetContext         ; 020A2A20 36e8ffeb
	mov      r6, r0                   ; 020A2A24 0060a0e1
	bl       ScriptReadArg            ; 020A2A28 25e8ffeb
	mov      r5, r0                   ; 020A2A2C 0050a0e1
	bl       QuestFindActive          ; 020A2A30 4ecd00eb
	mov      r4, r0                   ; 020A2A34 0040a0e1
	mvn      r7, #0                   ; 020A2A38 0070e0e3
	cmp      r4, r7                   ; 020A2A3C 070054e1
	addeq    sp, sp, #8               ; 020A2A40 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020A2A44 f880bd08
	bl       QuestDataOpen            ; 020A2A48 1ecd00eb
	mov      r0, r4                   ; 020A2A4C 0400a0e1
	bl       QuestDataGet             ; 020A2A50 40cd00eb
	mov      r1, r0                   ; 020A2A54 0010a0e1
	cmp      r5, #4                   ; 020A2A58 040055e3
	addls    pc, pc, r5, lsl #2       ; 020A2A5C 05f18f90
	b        .loc_020A2AF8            ; 020A2A60 240000ea
.loc_020A2A64:
	b        .loc_020A2A78            ; 020A2A64 030000ea
.loc_020A2A68:
	b        .loc_020A2A8C            ; 020A2A68 070000ea
.loc_020A2A6C:
	b        .loc_020A2A98            ; 020A2A6C 090000ea
.loc_020A2A70:
	b        .loc_020A2AA4            ; 020A2A70 0b0000ea
.loc_020A2A74:
	b        .loc_020A2AD0            ; 020A2A74 150000ea
.loc_020A2A78:
	ldrsh    r0, [r1, #0x1c]          ; 020A2A78 fc01d1e1
	ldrsh    r1, [r1, #0x22]          ; 020A2A7C f212d1e1
.loc_020A2A80:
	bl       ScriptSub_020A2B34       ; 020A2A80 2b0000eb
	mov      r7, r0                   ; 020A2A84 0070a0e1
	b        .loc_020A2AF8            ; 020A2A88 1a0000ea
.loc_020A2A8C:
	ldrsh    r0, [r1, #0x1e]          ; 020A2A8C fe01d1e1
	ldrsh    r1, [r1, #0x24]          ; 020A2A90 f412d1e1
	b        .loc_020A2A80            ; 020A2A94 f9ffffea
.loc_020A2A98:
	ldrsh    r0, [r1, #0x20]          ; 020A2A98 f002d1e1
	ldrsh    r1, [r1, #0x26]          ; 020A2A9C f612d1e1
	b        .loc_020A2A80            ; 020A2AA0 f6ffffea
.loc_020A2AA4:
	ldr      r1, [r1, #0x28]          ; 020A2AA4 281091e5
	cmp      r1, #0                   ; 020A2AA8 000051e3
	ble      .loc_020A2AF8            ; 020A2AAC 110000da
	mov      ip, #0x20                ; 020A2AB0 20c0a0e3
	asr      r2, r1, #0x1f            ; 020A2AB4 c12fa0e1
	mov      r0, #1                   ; 020A2AB8 0100a0e3
	mov      r3, #6                   ; 020A2ABC 0630a0e3
	str      ip, [sp]                 ; 020A2AC0 00c08de5
	bl       Sub_020A5168             ; 020A2AC4 a70900eb
	ldr      r7, [pc, #0x5c]          ; 020A2AC8 5c709fe5
	b        .loc_020A2AF8            ; 020A2ACC 090000ea
.loc_020A2AD0:
	ldr      r1, [r1, #0x2c]          ; 020A2AD0 2c1091e5
	cmp      r1, #0                   ; 020A2AD4 000051e3
	ble      .loc_020A2AF8            ; 020A2AD8 060000da
	mov      ip, #0x20                ; 020A2ADC 20c0a0e3
	asr      r2, r1, #0x1f            ; 020A2AE0 c12fa0e1
	mov      r0, #1                   ; 020A2AE4 0100a0e3
	mov      r3, #6                   ; 020A2AE8 0630a0e3
	str      ip, [sp]                 ; 020A2AEC 00c08de5
	bl       Sub_020A5168             ; 020A2AF0 9c0900eb
	ldr      r7, [pc, #0x34]          ; 020A2AF4 34709fe5
.loc_020A2AF8:
	cmn      r7, #1                   ; 020A2AF8 010077e3
	ble      .loc_020A2B20            ; 020A2AFC 070000da
	mov      r1, #0                   ; 020A2B00 0010a0e3
	str      r1, [sp]                 ; 020A2B04 00108de5
	mov      r0, r6                   ; 020A2B08 0600a0e1
	mov      r2, r1                   ; 020A2B0C 0120a0e1
	mov      r3, r7                   ; 020A2B10 0730a0e1
	str      r1, [sp, #4]             ; 020A2B14 04108de5
	bl       ScriptSaySetup           ; 020A2B18 77f4ffeb
	bl       ScriptClearRunFlag       ; 020A2B1C fbe7ffeb
.loc_020A2B20:
	bl       QuestDataClose           ; 020A2B20 f7cc00eb
	add      sp, sp, #8               ; 020A2B24 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020A2B28 f880bde8
	.word    0x00000902          ; 020A2B2C
	.word    0x00000903          ; 020A2B30


ScriptSub_020A2B34::
; Contains a loop
; arm at 0x020A2B34, 0xC0 bytes
; calls: ItemGetClass, ItemGetRecord, MsgGetStringBank7, MsgNameSlotPtr, MsgExpandEscapes, Sub_020A5168
; called from 1 known site(s)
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
	bl       ItemGetClass             ; 020A2B7C 0a2a00eb
	mov      r7, r0                   ; 020A2B80 0070a0e1
	mov      r0, r5                   ; 020A2B84 0500a0e1
	bl       ItemGetRecord            ; 020A2B88 552700eb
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


ScriptOp174QuestAccept::
; General logic (not yet identified)
; arm at 0x020A2BF4, 0x30 bytes
; calls: QuestFindActive, QuestDataOpen, QuestDataGet, EventFlagSet, QuestDataClose
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A2BF4 10402de9
	bl       QuestFindActive          ; 020A2BF8 dccc00eb
	mov      r4, r0                   ; 020A2BFC 0040a0e1
	cmn      r4, #1                   ; 020A2C00 010074e3
	popeq    {r4, pc}                 ; 020A2C04 1080bd08
	bl       QuestDataOpen            ; 020A2C08 aecc00eb
	mov      r0, r4                   ; 020A2C0C 0400a0e1
	bl       QuestDataGet             ; 020A2C10 d0cc00eb
	ldr      r0, [r0, #0x34]          ; 020A2C14 340090e5
	bl       EventFlagSet             ; 020A2C18 0f2900eb
	bl       QuestDataClose           ; 020A2C1C b8cc00eb
	pop      {r4, pc}                 ; 020A2C20 1080bde8


ScriptOp173QuestFinish::
; General logic (not yet identified)
; arm at 0x020A2C24, 0x24 bytes
; calls: QuestFindActive, QuestGiveRewards, QuestFinish
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A2C24 10402de9
	bl       QuestFindActive          ; 020A2C28 d0cc00eb
	mov      r4, r0                   ; 020A2C2C 0040a0e1
	cmn      r4, #1                   ; 020A2C30 010074e3
	popeq    {r4, pc}                 ; 020A2C34 1080bd08
	bl       QuestGiveRewards         ; 020A2C38 8fcd00eb
	mov      r0, r4                   ; 020A2C3C 0400a0e1
	bl       QuestFinish              ; 020A2C40 41cd00eb
	pop      {r4, pc}                 ; 020A2C44 1080bde8


ScriptOp175Digireport::
; General logic (not yet identified)
; arm at 0x020A2C48, 0x6C bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	bl       ScriptOpenScreen         ; 020A2C94 6f0200eb
	bl       ScriptClearRunFlag       ; 020A2C98 9ce7ffeb
	add      sp, sp, #0xc             ; 020A2C9C 0cd08de2
	ldm      sp!, {pc}                ; 020A2CA0 0080bde8
	; func pointer -> DigireportOpen
	.word    0x020DC758          ; 020A2CA4
	; func pointer -> DigireportSkip
	.word    0x020DC72C          ; 020A2CA8
	; func pointer -> Sub_020A2CB4
	.word    0x020A2CB4          ; 020A2CAC
	.word    0x5245504F          ; 020A2CB0


Sub_020A2CB4::
; General logic (not yet identified)
; arm at 0x020A2CB4, 0x30 bytes
; calls: Thunk_020DC7A0, Sub_020E1290, Sub_020AECA4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2CB4 08402de9
	bl       Thunk_020DC7A0           ; 020A2CB8 b8e600eb
	cmp      r0, #0                   ; 020A2CBC 000050e3
	bne      .loc_020A2CDC            ; 020A2CC0 0500001a
	bl       Sub_020E1290             ; 020A2CC4 71f900eb
	cmp      r0, #0                   ; 020A2CC8 000050e3
	beq      .loc_020A2CDC            ; 020A2CCC 0200000a
	bl       Sub_020AECA4             ; 020A2CD0 f32f00eb
	mov      r0, #1                   ; 020A2CD4 0100a0e3
	pop      {r3, pc}                 ; 020A2CD8 0880bde8
.loc_020A2CDC:
	mov      r0, #0                   ; 020A2CDC 0000a0e3
	pop      {r3, pc}                 ; 020A2CE0 0880bde8


ScriptOp176PlaceNameShow::
; General logic (not yet identified)
; arm at 0x020A2CE4, 0x6C bytes
; calls: EventFlagSet, ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag, EventFlagClear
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
	bl       ScriptOpenScreen         ; 020A2D2C 490200eb
	bl       ScriptClearRunFlag       ; 020A2D30 76e7ffeb
	mov      r0, r4                   ; 020A2D34 0400a0e1
	bl       EventFlagClear           ; 020A2D38 d72800eb
	add      sp, sp, #0xc             ; 020A2D3C 0cd08de2
	pop      {r3, r4, pc}             ; 020A2D40 1880bde8
	; func pointer -> Format_020A2D50
	.word    0x020A2D50          ; 020A2D44
	; func pointer -> Sub_020A2D6C
	.word    0x020A2D6C          ; 020A2D48
	.word    0x5354544C          ; 020A2D4C


Format_020A2D50::
; General logic (not yet identified)
; arm at 0x020A2D50, 0x1C bytes, class: format
; calls: Format_020B38FC, Sub_020B38B4, Sub_02110394, Sub_020B3940
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2D50 08402de9
	bl       Format_020B38FC          ; 020A2D54 e84200eb
	bl       Sub_020B38B4             ; 020A2D58 d54200eb
	mov      r1, #0xf                 ; 020A2D5C 0f10a0e3
	bl       Sub_02110394             ; 020A2D60 8bb501eb
	bl       Sub_020B3940             ; 020A2D64 f54200eb
	pop      {r3, pc}                 ; 020A2D68 0880bde8


Sub_020A2D6C::
; General logic (not yet identified)
; arm at 0x020A2D6C, 0x18 bytes
; calls: Sub_02110444
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A2D6C 08402de9
	bl       Sub_02110444             ; 020A2D70 b3b501eb
	cmp      r0, #0                   ; 020A2D74 000050e3
	moveq    r0, #1                   ; 020A2D78 0100a003
	movne    r0, #0                   ; 020A2D7C 0000a013
	pop      {r3, pc}                 ; 020A2D80 0880bde8


ScriptOp134ActorShadow::
; General logic (not yet identified)
; arm at 0x020A2D84, 0x2C bytes
; calls: ScriptReadArg, ActorShowShadow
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
	bl       ActorShowShadow          ; 020A2DA8 7c2200eb
	pop      {r3, r4, r5, pc}         ; 020A2DAC 3880bde8


ScriptOp136PartyFindFieldSkill::
; Contains a loop
; arm at 0x020A2DB0, 0x80 bytes
; calls: ScriptGetContext, ScriptReadArg, PartyGetUid, DigimonFindByUid, SpeciesGetInfo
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
.loc_020A2DDC:
	mov      r0, r8                   ; 020A2DDC 0800a0e1
	bl       PartyGetUid              ; 020A2DE0 612d00eb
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
	blt      .loc_020A2DDC            ; 020A2E28 ebffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 020A2E2C f081bde8


ScriptOp137IfPlatesBelow::
; General logic (not yet identified)
; arm at 0x020A2E30, 0x8C bytes
; calls: ScriptGetContext, ScriptReadArg, PlatesGetHandedIn, MsgNameSlotPtr, NumberToText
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
	bl       PlatesGetHandedIn        ; 020A2E5C d02a00eb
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
	bl       NumberToText             ; 020A2E94 c70800eb
	mov      r0, r7                   ; 020A2E98 0700a0e1
	bl       MsgNameSlotPtr           ; 020A2E9C c00800eb
	mov      r3, r0                   ; 020A2EA0 0030a0e1
	sub      r0, r8, r6               ; 020A2EA4 060048e0
	mov      r2, r4                   ; 020A2EA8 0420a0e1
	asr      r1, r0, #0x1f            ; 020A2EAC c01fa0e1
	str      r5, [sp]                 ; 020A2EB0 00508de5
	bl       NumberToText             ; 020A2EB4 bf0800eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A2EB8 f883bde8


ScriptOp138PartyHeal::
; Contains a loop
; arm at 0x020A2EBC, 0x34 bytes
; calls: PartyGetUid, DigimonFindByUid, ScriptSub_020AE1F4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A2EBC 10402de9
	mov      r4, #0                   ; 020A2EC0 0040a0e3
.loc_020A2EC4:
	mov      r0, r4                   ; 020A2EC4 0400a0e1
	bl       PartyGetUid              ; 020A2EC8 272d00eb
	cmp      r1, #0                   ; 020A2ECC 000051e3
	cmpeq    r0, #0                   ; 020A2ED0 00005003
	beq      .loc_020A2EE0            ; 020A2ED4 0100000a
	bl       DigimonFindByUid         ; 020A2ED8 f32b00eb
	bl       ScriptSub_020AE1F4       ; 020A2EDC c42c00eb
.loc_020A2EE0:
	add      r4, r4, #1               ; 020A2EE0 014084e2
	cmp      r4, #8                   ; 020A2EE4 080054e3
	blt      .loc_020A2EC4            ; 020A2EE8 f5ffffba
	pop      {r4, pc}                 ; 020A2EEC 1080bde8


ScriptOp139PlatesHandIn::
; General logic (not yet identified)
; arm at 0x020A2EF0, 0x24 bytes
; calls: InventoryGetCountB, PlatesHandIn, InventorySetCount
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A2EF0 10402de9
	mov      r4, #0x14                ; 020A2EF4 1440a0e3
	mov      r0, r4                   ; 020A2EF8 0400a0e1
	bl       InventoryGetCountB       ; 020A2EFC 2e2900eb
	bl       PlatesHandIn             ; 020A2F00 ad2a00eb
	mov      r0, r4                   ; 020A2F04 0400a0e1
	mov      r1, #0                   ; 020A2F08 0010a0e3
	bl       InventorySetCount        ; 020A2F0C 332900eb
	pop      {r4, pc}                 ; 020A2F10 1080bde8


ScriptOp140QuestCounter::
; General logic (not yet identified)
; arm at 0x020A2F14, 0x90 bytes
; calls: ScriptGetContext, ObjDestroy, TaskCreate, ScriptWaitFor, ScriptClearRunFlag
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
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020A2F78 20009fe5
	mov      r1, #1                   ; 020A2F7C 0110a0e3
	str      r3, [r2, #0x18]          ; 020A2F80 183082e5
	bl       ScriptWaitFor            ; 020A2F84 e7e6ffeb
	bl       ScriptClearRunFlag       ; 020A2F88 e0e6ffeb
	pop      {r3, r4, r5, pc}         ; 020A2F8C 3880bde8
	; func pointer -> QuestCounterTask
	.word    0x020A2FA4          ; 020A2F90
	; func pointer -> Sub_020A317C
	.word    0x020A317C          ; 020A2F94
	.word    0x51555043          ; 020A2F98
	.word    0x022328F0          ; 020A2F9C
	; func pointer -> Sub_020A31C0
	.word    0x020A31C0          ; 020A2FA0


QuestCounterTask::
; Contains a loop
; arm at 0x020A2FA4, 0x1D8 bytes
; calls: TaskGetCurrent, HeapAlloc, AllocCountInc, FieldStateStore, ScreenEffectStart, ScreenEffectIsIdle, PlayerActorRemove, PartyActorsRemove ...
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
	bl       FieldStateStore          ; 020A304C 8c1f00eb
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
	bl       PlayerActorRemove        ; 020A3088 fe1f00eb
	mov      r0, r5                   ; 020A308C 0500a0e1
	bl       PartyActorsRemove        ; 020A3090 92fbffeb
	mov      r6, #8                   ; 020A3094 0860a0e3
.loc_020A3098:
	mov      r0, r5                   ; 020A3098 0500a0e1
	mov      r1, r6                   ; 020A309C 0610a0e1
	bl       ActorExists              ; 020A30A0 a62000eb
	cmp      r0, #0                   ; 020A30A4 000050e3
	beq      .loc_020A30B8            ; 020A30A8 0200000a
	mov      r0, r5                   ; 020A30AC 0500a0e1
	mov      r1, r6                   ; 020A30B0 0610a0e1
	bl       ActorRemove              ; 020A30B4 812000eb
.loc_020A30B8:
	add      r6, r6, #1               ; 020A30B8 016086e2
	cmp      r6, #0x1b                ; 020A30BC 1b0056e3
	ble      .loc_020A3098            ; 020A30C0 f4ffffda
	mov      r0, #0                   ; 020A30C4 0000a0e3
	bl       FieldMapRemove           ; 020A30C8 2b1f00eb
	ldr      r0, [r4, #0x20]          ; 020A30CC 200094e5
	add      r0, r0, #1               ; 020A30D0 010080e2
	str      r0, [r4, #0x24]          ; 020A30D4 240084e5
	pop      {r4, r5, r6, pc}         ; 020A30D8 7080bde8
.loc_020A30DC:
	mov      r0, r5                   ; 020A30DC 0500a0e1
	bl       FieldMapIsRemoved        ; 020A30E0 601f00eb
	cmp      r0, #0                   ; 020A30E4 000050e3
	popeq    {r4, r5, r6, pc}         ; 020A30E8 7080bd08
	bl       Display_02083B54         ; 020A30EC 9882ffeb
	mov      r0, r5                   ; 020A30F0 0500a0e1
	bl       OverlayLoad              ; 020A30F4 479effeb
	bl       QuestSub_020CDF18        ; 020A30F8 86ab00eb
	mov      r0, #0xc8                ; 020A30FC c800a0e3
	str      r0, [r4, #0x24]          ; 020A3100 240084e5
	pop      {r4, r5, r6, pc}         ; 020A3104 7080bde8
.loc_020A3108:
	bl       QuestSub_020CDF58        ; 020A3108 92ab00eb
	cmp      r0, #0                   ; 020A310C 000050e3
	popne    {r4, r5, r6, pc}         ; 020A3110 7080bd18
	mov      r0, #2                   ; 020A3114 0200a0e3
	bl       ModeChange               ; 020A3118 7b82ffeb
	ldr      r1, [r4, #0x28]          ; 020A311C 281094e5
	mov      r0, r5                   ; 020A3120 0500a0e1
	bl       FieldStateRestore        ; 020A3124 791f00eb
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
	bl       TaskDelete               ; 020A3168 ea57ffeb
	pop      {r4, r5, r6, pc}         ; 020A316C 7080bde8
	.word    0x00002710          ; 020A3170
	.word    0x02173614          ; 020A3174
	.word    0x00001164          ; 020A3178


Sub_020A317C::
; General logic (not yet identified)
; arm at 0x020A317C, 0x44 bytes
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


Sub_020A31C0::
; Leaf function (calls nothing)
; arm at 0x020A31C0, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020A31C0 10009fe5
	ldr      r0, [r0, #0x18]          ; 020A31C4 180090e5
	cmp      r0, #0                   ; 020A31C8 000050e3
	moveq    r0, #1                   ; 020A31CC 0100a003
	movne    r0, #0                   ; 020A31D0 0000a013
	bx       lr                       ; 020A31D4 1eff2fe1
	.word    0x022328F0          ; 020A31D8


ScriptOp141IfItem::
; General logic (not yet identified)
; arm at 0x020A31DC, 0x38 bytes
; calls: ScriptGetContext, ScriptReadArg, InventoryGetCountB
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
	bl       InventoryGetCountB       ; 020A3204 6c2800eb
	cmp      r0, r4                   ; 020A3208 040050e1
	strlt    r6, [r7, #0x54]          ; 020A320C 546087b5
	pop      {r3, r4, r5, r6, r7, pc} ; 020A3210 f880bde8


ScriptOp142ScanRateSet::
; script op 142 scan_rate_set(species_id, percent): dex_set_scan_rate.
; Scripts call it just before give_digimon so the new Digimon is created with
; that scan rate (100 = normal stats).
; arm at 0x020A3214, 0x20 bytes
; calls: ScriptReadArg, DexSetScanRate
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A3214 10402de9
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


ScriptOp145PartyAdd::
; Contains a loop
; arm at 0x020A3274, 0x98 bytes
; calls: PartyGetUid, PartySetUid
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A3274 38402de9
	mov      r5, #0                   ; 020A3278 0050a0e3
	mov      r4, r5                   ; 020A327C 0540a0e1
	b        .loc_020A32B8            ; 020A3280 0c0000ea
.loc_020A3284:
	mov      r0, r4                   ; 020A3284 0400a0e1
	bl       PartyGetUid              ; 020A3288 372c00eb
	cmp      r1, #0                   ; 020A328C 000051e3
	cmpeq    r0, #0                   ; 020A3290 00005003
	bne      .loc_020A32B0            ; 020A3294 0500001a
	ldr      r2, [pc, #0x68]          ; 020A3298 68209fe5
	mov      r0, r4                   ; 020A329C 0400a0e1
	ldr      r1, [r2, #0x20]          ; 020A32A0 201092e5
	ldr      r2, [r2, #0x24]          ; 020A32A4 242092e5
	bl       PartySetUid              ; 020A32A8 f02b00eb
	pop      {r3, r4, r5, pc}         ; 020A32AC 3880bde8
.loc_020A32B0:
	add      r5, r5, #1               ; 020A32B0 015085e2
	add      r4, r4, #1               ; 020A32B4 014084e2
.loc_020A32B8:
	cmp      r4, #5                   ; 020A32B8 050054e3
	bge      .loc_020A32C8            ; 020A32BC 010000aa
	cmp      r5, #3                   ; 020A32C0 030055e3
	blt      .loc_020A3284            ; 020A32C4 eeffffba
.loc_020A32C8:
	mov      r4, #5                   ; 020A32C8 0540a0e3
.loc_020A32CC:
	mov      r0, r4                   ; 020A32CC 0400a0e1
	bl       PartyGetUid              ; 020A32D0 252c00eb
	cmp      r1, #0                   ; 020A32D4 000051e3
	cmpeq    r0, #0                   ; 020A32D8 00005003
	bne      .loc_020A32F8            ; 020A32DC 0500001a
	ldr      r2, [pc, #0x20]          ; 020A32E0 20209fe5
	mov      r0, r4                   ; 020A32E4 0400a0e1
	ldr      r1, [r2, #0x20]          ; 020A32E8 201092e5
	ldr      r2, [r2, #0x24]          ; 020A32EC 242092e5
	bl       PartySetUid              ; 020A32F0 de2b00eb
	pop      {r3, r4, r5, pc}         ; 020A32F4 3880bde8
.loc_020A32F8:
	add      r4, r4, #1               ; 020A32F8 014084e2
	cmp      r4, #8                   ; 020A32FC 080054e3
	blt      .loc_020A32CC            ; 020A3300 f1ffffba
	pop      {r3, r4, r5, pc}         ; 020A3304 3880bde8
	.word    0x022328F0          ; 020A3308


ScriptOp144DigimonRename::
; General logic (not yet identified)
; arm at 0x020A330C, 0x58 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	bl       ScriptOpenScreen         ; 020A3344 c30000eb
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
; calls: ScriptScreenTask, HeapAlloc, AllocCountInc, PaletteGetPtr, MiCpuCopy8, DigimonFindByUid, SpeciesGetInfo, MiCpuFill8 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A3364 70402de9
	sub      sp, sp, #0xd0            ; 020A3368 d0d04de2
	mov      r0, #1                   ; 020A336C 0100a0e3
	bl       ScriptScreenTask         ; 020A3370 b20000eb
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
	bl       PaletteGetPtr            ; 020A33A4 a570ffeb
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
; calls: Sub_020B7084, ScriptScreenTask, DigimonFindByUid, MsgNameSlotPtr, MsgExpandEscapes, Sub_0207F60C, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A349C 38402de9
	bl       Sub_020B7084             ; 020A34A0 f74e00eb
	cmp      r0, #0                   ; 020A34A4 000050e3
	beq      .loc_020A3520            ; 020A34A8 1c00000a
	mov      r0, #1                   ; 020A34AC 0100a0e3
	bl       ScriptScreenTask         ; 020A34B0 620000eb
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


ScriptOp181PasswordScreen::
; General logic (not yet identified)
; arm at 0x020A3530, 0x58 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	bl       ScriptOpenScreen         ; 020A3568 3a0000eb
	str      r4, [r0, #0x50]          ; 020A356C 504080e5
	bl       ScriptClearRunFlag       ; 020A3570 66e5ffeb
	add      sp, sp, #0xc             ; 020A3574 0cd08de2
	pop      {r3, r4, pc}             ; 020A3578 1880bde8
	; func pointer -> Format_020A3588
	.word    0x020A3588          ; 020A357C
	; func pointer -> Sub_020A35FC
	.word    0x020A35FC          ; 020A3580
	.word    0x444D4E4D          ; 020A3584


Format_020A3588::
; General logic (not yet identified)
; arm at 0x020A3588, 0x74 bytes, class: format
; calls: ScriptScreenTask, Sub_020AF3FC, PasswordScreenStart
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A3588 10402de9
	sub      sp, sp, #0x58            ; 020A358C 58d04de2
	mov      r0, #1                   ; 020A3590 0100a0e3
	bl       ScriptScreenTask         ; 020A3594 290000eb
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
	bl       PasswordScreenStart      ; 020A35F0 732f00eb
	add      sp, sp, #0x58            ; 020A35F4 58d08de2
	pop      {r4, pc}                 ; 020A35F8 1080bde8


Sub_020A35FC::
; General logic (not yet identified)
; arm at 0x020A35FC, 0x44 bytes
; calls: PasswordScreenIsClosed, ScriptGetContext, ScriptScreenTask
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A35FC 38402de9
	bl       PasswordScreenIsClosed   ; 020A3600 9c2f00eb
	cmp      r0, #0                   ; 020A3604 000050e3
	moveq    r0, #0                   ; 020A3608 0000a003
	popeq    {r3, r4, r5, pc}         ; 020A360C 3880bd08
	bl       ScriptGetContext         ; 020A3610 3ae5ffeb
	mov      r4, #1                   ; 020A3614 0140a0e3
	mov      r5, r0                   ; 020A3618 0050a0e1
	mov      r0, r4                   ; 020A361C 0400a0e1
	bl       ScriptScreenTask         ; 020A3620 060000eb
	ldr      r1, [r0, #0x54]          ; 020A3624 541090e5
	ldr      r0, [r0, #0x50]          ; 020A3628 500090e5
	add      r2, r1, #1               ; 020A362C 012081e2
	add      r1, r5, r0, lsl #2       ; 020A3630 001185e0
	mov      r0, r4                   ; 020A3634 0400a0e1
	str      r2, [r1, #0x78]          ; 020A3638 782081e5
	pop      {r3, r4, r5, pc}         ; 020A363C 3880bde8


ScriptScreenTask::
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


ScriptOpenScreen::
; General logic (not yet identified)
; arm at 0x020A3658, 0xC8 bytes
; calls: ObjDestroy, TaskCreate, ScriptWaitFor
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
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 020A36F4 1c009fe5
	b        .loc_020A3700            ; 020A36F8 000000ea
.loc_020A36FC:
	; func pointer
	ldr      r0, [pc, #0x18]          ; 020A36FC 18009fe5
.loc_020A3700:
	bl       ScriptWaitFor            ; 020A3700 08e5ffeb
	mov      r0, r4                   ; 020A3704 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020A3708 f081bde8
	; func pointer -> Sub_020A3720
	.word    0x020A3720          ; 020A370C
	; func pointer -> Sub_020A39F0
	.word    0x020A39F0          ; 020A3710
	.word    0x02232908          ; 020A3714
	; func pointer -> Sub_020A3A10
	.word    0x020A3A10          ; 020A3718
	; func pointer -> Sub_020A3A2C
	.word    0x020A3A2C          ; 020A371C


Sub_020A3720::
; Contains a loop
; arm at 0x020A3720, 0x2D0 bytes
; calls: TaskGetCurrent, MusicGetCurrent, MusicStop, Sub_020A3A48, SaveGetFieldState, FieldStateStore, ScreenEffectStart, ScreenEffectIsIdle ...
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
	bl       MusicGetCurrent          ; 020A37A8 5aa2ffeb
	str      r0, [r5, #0x48]          ; 020A37AC 480085e5
	mvn      r0, #0                   ; 020A37B0 0000e0e3
	bl       MusicStop                ; 020A37B4 45a2ffeb
.loc_020A37B8:
	ldr      r0, [pc, #0x22c]         ; 020A37B8 2c029fe5
	ldr      r0, [r0]                 ; 020A37BC 000090e5
	cmp      r0, #0                   ; 020A37C0 000050e3
	ldrshne  r0, [r0, #0xb0]          ; 020A37C4 f00bd011
	strhne   r0, [r5, #0x4c]          ; 020A37C8 bc04c511
	ldr      r0, [r5, #0x28]          ; 020A37CC 280095e5
	tst      r0, #4                   ; 020A37D0 040010e3
	beq      .loc_020A37E0            ; 020A37D4 0100000a
	add      r0, r5, #0x3c            ; 020A37D8 3c0085e2
	bl       Sub_020A3A48             ; 020A37DC 990000eb
.loc_020A37E0:
	ldr      r0, [r5, #0x28]          ; 020A37E0 280095e5
	tst      r0, #1                   ; 020A37E4 010010e3
	bne      .loc_020A3830            ; 020A37E8 1000001a
	bl       SaveGetFieldState        ; 020A37EC 042600eb
	mov      r1, r0                   ; 020A37F0 0010a0e1
	mov      r0, #0                   ; 020A37F4 0000a0e3
	bl       FieldStateStore          ; 020A37F8 a11d00eb
	cmp      r0, #0                   ; 020A37FC 000050e3
	ldrne    r0, [r5, #0x28]          ; 020A3800 28009515
	mov      r1, #1                   ; 020A3804 0110a0e3
	orrne    r0, r0, #0x40000000      ; 020A3808 01018013
	strne    r0, [r5, #0x28]          ; 020A380C 28008515
	mov      r0, #0                   ; 020A3810 0000a0e3
	mov      r2, r0                   ; 020A3814 0020a0e1
	mov      r3, #0x1e                ; 020A3818 1e30a0e3
	bl       ScreenEffectStart        ; 020A381C f257ffeb
	ldr      r0, [r5, #0x20]          ; 020A3820 200095e5
	add      r0, r0, #1               ; 020A3824 010080e2
	str      r0, [r5, #0x24]          ; 020A3828 240085e5
	pop      {r4, r5, r6, pc}         ; 020A382C 7080bde8
.loc_020A3830:
	ldr      r0, [r5, #0x30]          ; 020A3830 300095e5
	cmp      r0, #0                   ; 020A3834 000050e3
	beq      .loc_020A3840            ; 020A3838 0000000a
	blx      r0                       ; 020A383C 30ff2fe1
.loc_020A3840:
	mov      r0, #0xc8                ; 020A3840 c800a0e3
	str      r0, [r5, #0x24]          ; 020A3844 240085e5
	pop      {r4, r5, r6, pc}         ; 020A3848 7080bde8
.loc_020A384C:
	mov      r0, #0                   ; 020A384C 0000a0e3
	bl       ScreenEffectIsIdle       ; 020A3850 3258ffeb
	cmp      r0, #0                   ; 020A3854 000050e3
	popeq    {r4, r5, r6, pc}         ; 020A3858 7080bd08
	ldr      r0, [r5, #0x28]          ; 020A385C 280095e5
	tst      r0, #8                   ; 020A3860 080010e3
	beq      .loc_020A3874            ; 020A3864 0200000a
	bl       MusicIsPlaying           ; 020A3868 3ba2ffeb
	cmp      r0, #0                   ; 020A386C 000050e3
	popne    {r4, r5, r6, pc}         ; 020A3870 7080bd18
.loc_020A3874:
	ldr      r0, [r5, #0x28]          ; 020A3874 280095e5
	tst      r0, #0x40000000          ; 020A3878 010110e3
	beq      .loc_020A38C8            ; 020A387C 1100000a
	mov      r0, r4                   ; 020A3880 0400a0e1
	bl       PlayerActorRemove        ; 020A3884 ff1d00eb
	mov      r0, r4                   ; 020A3888 0400a0e1
	bl       PartyActorsRemove        ; 020A388C 93f9ffeb
	mov      r6, #8                   ; 020A3890 0860a0e3
.loc_020A3894:
	mov      r0, r4                   ; 020A3894 0400a0e1
	mov      r1, r6                   ; 020A3898 0610a0e1
	bl       ActorExists              ; 020A389C a71e00eb
	cmp      r0, #0                   ; 020A38A0 000050e3
	beq      .loc_020A38B4            ; 020A38A4 0200000a
	mov      r0, r4                   ; 020A38A8 0400a0e1
	mov      r1, r6                   ; 020A38AC 0610a0e1
	bl       ActorRemove              ; 020A38B0 821e00eb
.loc_020A38B4:
	add      r6, r6, #1               ; 020A38B4 016086e2
	cmp      r6, #0x1b                ; 020A38B8 1b0056e3
	ble      .loc_020A3894            ; 020A38BC f4ffffda
	mov      r0, #0                   ; 020A38C0 0000a0e3
	bl       FieldMapRemove           ; 020A38C4 2c1d00eb
.loc_020A38C8:
	ldr      r0, [r5, #0x20]          ; 020A38C8 200095e5
	add      r0, r0, #1               ; 020A38CC 010080e2
	str      r0, [r5, #0x24]          ; 020A38D0 240085e5
	pop      {r4, r5, r6, pc}         ; 020A38D4 7080bde8
.loc_020A38D8:
	mov      r0, #0                   ; 020A38D8 0000a0e3
	bl       FieldMapIsRemoved        ; 020A38DC 611d00eb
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
	bl       MusicPlay                ; 020A392C aba1ffeb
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
	bl       SaveGetFieldState        ; 020A3964 a62500eb
	mov      r1, r0                   ; 020A3968 0010a0e1
	mov      r0, r4                   ; 020A396C 0400a0e1
	bl       FieldStateRestore        ; 020A3970 661d00eb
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
	bl       TaskDelete               ; 020A39E0 cc55ffeb
	pop      {r4, r5, r6, pc}         ; 020A39E4 7080bde8
	.word    0x00002710          ; 020A39E8
	.word    0x022328F0          ; 020A39EC


Sub_020A39F0::
; General logic (not yet identified)
; arm at 0x020A39F0, 0x20 bytes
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


Sub_020A3A10::
; Leaf function (calls nothing)
; arm at 0x020A3A10, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020A3A10 10009fe5
	ldr      r0, [r0, #0x18]          ; 020A3A14 180090e5
	cmp      r0, #0                   ; 020A3A18 000050e3
	moveq    r0, #1                   ; 020A3A1C 0100a003
	movne    r0, #0                   ; 020A3A20 0000a013
	bx       lr                       ; 020A3A24 1eff2fe1
	.word    0x022328F0          ; 020A3A28


Sub_020A3A2C::
; Leaf function (calls nothing)
; arm at 0x020A3A2C, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020A3A2C 10009fe5
	ldr      r0, [r0, #0x1c]          ; 020A3A30 1c0090e5
	cmp      r0, #0                   ; 020A3A34 000050e3
	moveq    r0, #1                   ; 020A3A38 0100a003
	movne    r0, #0                   ; 020A3A3C 0000a013
	bx       lr                       ; 020A3A40 1eff2fe1
	.word    0x022328F0          ; 020A3A44


Sub_020A3A48::
; Contains a loop
; arm at 0x020A3A48, 0x94 bytes
; calls: PartyGetUid, ActorExists, DigimonFindByUid
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020A3A48 f8432de9
	mov      r4, r0                   ; 020A3A4C 0040a0e1
	mov      r1, #0                   ; 020A3A50 0010a0e3
	mvn      r0, #0                   ; 020A3A54 0000e0e3
.loc_020A3A58:
	str      r0, [r4, r1, lsl #2]     ; 020A3A58 010184e7
	add      r1, r1, #1               ; 020A3A5C 011081e2
	cmp      r1, #3                   ; 020A3A60 030051e3
	blt      .loc_020A3A58            ; 020A3A64 fbffffba
	mov      r8, #0                   ; 020A3A68 0080a0e3
	mov      r7, r8                   ; 020A3A6C 0870a0e1
	mov      r5, r8                   ; 020A3A70 0850a0e1
	b        .loc_020A3AC8            ; 020A3A74 130000ea
.loc_020A3A78:
	mov      r0, r8                   ; 020A3A78 0800a0e1
	bl       PartyGetUid              ; 020A3A7C 3a2a00eb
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
	blt      .loc_020A3A78            ; 020A3AD4 e7ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A3AD8 f883bde8


Sub_020A3ADC::
; Contains a loop
; arm at 0x020A3ADC, 0x128 bytes
; calls: PartyGetUid, DigimonFindByUid, PartyActorsRemove, ActorGetPos, PartyTrailReset, Sub_020A1F0C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A3ADC f0412de9
	sub      sp, sp, #0x20            ; 020A3AE0 20d04de2
	mov      r7, #0                   ; 020A3AE4 0070a0e3
	mov      r6, r0                   ; 020A3AE8 0060a0e1
	mov      r2, r7                   ; 020A3AEC 0720a0e1
	mvn      r0, #0                   ; 020A3AF0 0000e0e3
.loc_020A3AF4:
	ldr      r1, [r6, r2, lsl #2]     ; 020A3AF4 021196e7
	cmp      r1, r0                   ; 020A3AF8 000051e1
	bne      .loc_020A3B0C            ; 020A3AFC 0200001a
	add      r2, r2, #1               ; 020A3B00 012082e2
	cmp      r2, #3                   ; 020A3B04 030052e3
	blt      .loc_020A3AF4            ; 020A3B08 f9ffffba
.loc_020A3B0C:
	cmp      r2, #3                   ; 020A3B0C 030052e3
	addeq    sp, sp, #0x20            ; 020A3B10 20d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020A3B14 f081bd08
	mov      r3, #0                   ; 020A3B18 0030a0e3
	mvn      r2, #0                   ; 020A3B1C 0020e0e3
	add      r1, sp, #8               ; 020A3B20 08108de2
.loc_020A3B24:
	add      r0, r1, r3, lsl #3       ; 020A3B24 830181e0
	str      r2, [r0]                 ; 020A3B28 002080e5
	add      r3, r3, #1               ; 020A3B2C 013083e2
	str      r2, [r0, #4]             ; 020A3B30 042080e5
	cmp      r3, #3                   ; 020A3B34 030053e3
	blt      .loc_020A3B24            ; 020A3B38 f9ffffba
	mov      r5, #0                   ; 020A3B3C 0050a0e3
	mov      r4, r5                   ; 020A3B40 0540a0e1
	add      r8, sp, #8               ; 020A3B44 08808de2
	b        .loc_020A3B84            ; 020A3B48 0d0000ea
.loc_020A3B4C:
	mov      r0, r5                   ; 020A3B4C 0500a0e1
	bl       PartyGetUid              ; 020A3B50 052a00eb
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
	blt      .loc_020A3B4C            ; 020A3B90 edffffba
.loc_020A3B94:
	mov      r4, #0                   ; 020A3B94 0040a0e3
	add      r1, sp, #8               ; 020A3B98 08108de2
.loc_020A3B9C:
	add      r0, r1, r4, lsl #3       ; 020A3B9C 840181e0
	ldm      r0, {r2, r3}             ; 020A3BA0 0c0090e8
	ldr      r0, [r6, r4, lsl #2]     ; 020A3BA4 040196e7
	cmp      r3, r0, asr #31          ; 020A3BA8 c00f53e1
	cmpeq    r2, r0                   ; 020A3BAC 00005201
	beq      .loc_020A3BF0            ; 020A3BB0 0e00000a
	mov      r0, r7                   ; 020A3BB4 0700a0e1
	bl       PartyActorsRemove        ; 020A3BB8 c8f8ffeb
	add      r2, sp, #4               ; 020A3BBC 04208de2
	add      r3, sp, #0               ; 020A3BC0 00308de2
	mov      r0, r7                   ; 020A3BC4 0700a0e1
	mov      r1, r7                   ; 020A3BC8 0710a0e1
	bl       ActorGetPos              ; 020A3BCC af1e00eb
	mov      r0, r7                   ; 020A3BD0 0700a0e1
	bl       PartyTrailReset          ; 020A3BD4 3c1d00eb
	ldr      r1, [sp, #4]             ; 020A3BD8 04109de5
	ldr      r2, [sp]                 ; 020A3BDC 00209de5
	mov      r0, r7                   ; 020A3BE0 0700a0e1
	bl       Sub_020A1F0C             ; 020A3BE4 c8f8ffeb
	add      sp, sp, #0x20            ; 020A3BE8 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020A3BEC f081bde8
.loc_020A3BF0:
	add      r4, r4, #1               ; 020A3BF0 014084e2
	cmp      r4, #3                   ; 020A3BF4 030054e3
	blt      .loc_020A3B9C            ; 020A3BF8 e7ffffba
	add      sp, sp, #0x20            ; 020A3BFC 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020A3C00 f081bde8


ScriptOp146MenuOpen::
; General logic (not yet identified)
; arm at 0x020A3C04, 0x50 bytes
; calls: ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	bl       ScriptOpenScreen         ; 020A3C38 86feffeb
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
; calls: ScriptScreenTask, OverlayLoad, Sub_020BAAD0, Sub_020BAA78
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020A3C54 f8472de9
	sub      sp, sp, #0xcc            ; 020A3C58 ccd04de2
	mov      r4, #0                   ; 020A3C5C 0040a0e3
	mov      r0, r4                   ; 020A3C60 0400a0e1
	bl       ScriptScreenTask         ; 020A3C64 75feffeb
	mov      r5, r0                   ; 020A3C68 0050a0e1
	mov      r0, r4                   ; 020A3C6C 0400a0e1
	bl       OverlayLoad              ; 020A3C70 689bffeb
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
; calls: Sub_020BAAB4, Sub_020BAD38, ScriptScreenTask, SoundFreeLoaded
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
	bl       ScriptScreenTask         ; 020A3DD4 19feffeb
	bl       SoundFreeLoaded          ; 020A3DD8 4ca0ffeb
	mov      r4, #1                   ; 020A3DDC 0140a0e3
.loc_020A3DE0:
	mov      r0, r4                   ; 020A3DE0 0400a0e1
	pop      {r4, pc}                 ; 020A3DE4 1080bde8


ScriptOp147PartyClear::
; Contains a loop
; arm at 0x020A3DE8, 0x20 bytes
; calls: PartyClearSlot
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A3DE8 10402de9
	mov      r4, #0                   ; 020A3DEC 0040a0e3
.loc_020A3DF0:
	mov      r0, r4                   ; 020A3DF0 0400a0e1
	bl       PartyClearSlot           ; 020A3DF4 282900eb
	add      r4, r4, #1               ; 020A3DF8 014084e2
	cmp      r4, #8                   ; 020A3DFC 080054e3
	blt      .loc_020A3DF0            ; 020A3E00 faffffba
	pop      {r4, pc}                 ; 020A3E04 1080bde8


ScriptOp148PartySet::
; General logic (not yet identified)
; arm at 0x020A3E08, 0x20 bytes
; calls: ScriptReadArg, PartySetUid
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A3E08 08402de9
	bl       ScriptReadArg            ; 020A3E0C 2ce3ffeb
	ldr      r2, [pc, #0xc]           ; 020A3E10 0c209fe5
	ldr      r1, [r2, #0x20]          ; 020A3E14 201092e5
	ldr      r2, [r2, #0x24]          ; 020A3E18 242092e5
	bl       PartySetUid              ; 020A3E1C 132900eb
	pop      {r3, pc}                 ; 020A3E20 0880bde8
	.word    0x022328F0          ; 020A3E24


ScriptOp183LogoScreens::
; General logic (not yet identified)
; arm at 0x020A3E28, 0x50 bytes
; calls: ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020A3E28 00402de9
	sub      sp, sp, #0xc             ; 020A3E2C 0cd04de2
	bl       ScriptGetContext         ; 020A3E30 32e3ffeb
	; func pointer
	ldr      r2, [pc, #0x30]          ; 020A3E34 30209fe5
	mov      r1, r0                   ; 020A3E38 0010a0e1
	mov      r0, #0                   ; 020A3E3C 0000a0e3
	; func pointer
	ldr      ip, [pc, #0x28]          ; 020A3E40 28c09fe5
	str      r2, [sp]                 ; 020A3E44 00208de5
	ldr      r2, [pc, #0x24]          ; 020A3E48 24209fe5
	mov      r3, r0                   ; 020A3E4C 0030a0e1
	str      ip, [sp, #4]             ; 020A3E50 04c08de5
	mov      ip, #1                   ; 020A3E54 01c0a0e3
	str      ip, [sp, #8]             ; 020A3E58 08c08de5
	bl       ScriptOpenScreen         ; 020A3E5C fdfdffeb
	bl       ScriptClearRunFlag       ; 020A3E60 2ae3ffeb
	add      sp, sp, #0xc             ; 020A3E64 0cd08de2
	ldm      sp!, {pc}                ; 020A3E68 0080bde8
	; func pointer -> LogoScreensStart
	.word    0x020F9A98          ; 020A3E6C
	; func pointer -> LogoScreensAreOver
	.word    0x020F9AD0          ; 020A3E70
	.word    0x4C4F474F          ; 020A3E74


ScriptOp149TitleScreen::
; General logic (not yet identified)
; arm at 0x020A3E78, 0x70 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptOpenScreen, Display_02083B54, ScriptSub_020FBCE4, ScriptClearRunFlag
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
	bl       ScriptOpenScreen         ; 020A3EB0 e8fdffeb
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
	; func pointer -> TitleScreenStart
	.word    0x020FBCA8          ; 020A3EDC
	; func pointer -> Sub_020A3EE8
	.word    0x020A3EE8          ; 020A3EE0
	.word    0x5449544C          ; 020A3EE4


Sub_020A3EE8::
; General logic (not yet identified)
; arm at 0x020A3EE8, 0x54 bytes
; calls: Sub_020FBD00, ScriptScreenTask, ScriptGetContext, EventFlagSet, ModeChange
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A3EE8 10402de9
	bl       Sub_020FBD00             ; 020A3EEC 835f01eb
	cmp      r0, #0                   ; 020A3EF0 000050e3
	mov      r0, #0                   ; 020A3EF4 0000a0e3
	popeq    {r4, pc}                 ; 020A3EF8 1080bd08
	bl       ScriptScreenTask         ; 020A3EFC cffdffeb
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


ScriptOp154FarmCreate::
; General logic (not yet identified)
; arm at 0x020A3F3C, 0x44 bytes
; calls: ScriptReadArg, FarmCreate, ScriptSub_020AEB48, ScriptSub_020AEBBC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A3F3C 70402de9
	bl       ScriptReadArg            ; 020A3F40 dfe2ffeb
	mov      r6, r0                   ; 020A3F44 0060a0e1
	bl       #0x223ece8               ; 020A3F48 666b06eb
	mov      r5, r0                   ; 020A3F4C 0050a0e1
	bl       FarmCreate               ; 020A3F50 392a00eb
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


ScriptOp155FarmRename::
; General logic (not yet identified)
; arm at 0x020A3F80, 0x58 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	bl       ScriptOpenScreen         ; 020A3FB8 a6fdffeb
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
; calls: MsgSetupPack3Slot6, MiCpuFill8, Format_021064D8, MsgExpandEscapes, FarmGetName, Sub_020B6F9C, Sub_020B6F64, Thunk_02106530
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
	bl       FarmGetName              ; 020A406C 082a00eb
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
; arm at 0x020A40B4, 0x58 bytes
; calls: Sub_020B7084, ScriptScreenTask, FarmGetName, MsgNameSlotPtr, MsgExpandEscapes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A40B4 70402de9
	bl       Sub_020B7084             ; 020A40B8 f14b00eb
	cmp      r0, #0                   ; 020A40BC 000050e3
	moveq    r0, #0                   ; 020A40C0 0000a003
	popeq    {r4, r5, r6, pc}         ; 020A40C4 7080bd08
	mov      r6, #1                   ; 020A40C8 0160a0e3
	mov      r0, r6                   ; 020A40CC 0600a0e1
	bl       ScriptScreenTask         ; 020A40D0 5afdffeb
	; ptr 0x02153058
	ldr      r1, [pc, #0x2c]          ; 020A40D4 2c109fe5
	mov      r5, r0                   ; 020A40D8 0050a0e1
	ldrsh    r0, [r1]                 ; 020A40DC f000d1e1
	bl       FarmGetName              ; 020A40E0 eb2900eb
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


ScriptOp156FarmAddDigimon::
; Leaf function (calls nothing)
; arm at 0x020A410C, 0x28 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02153058
	ldr      r0, [pc, #0x14]          ; 020A410C 14009fe5
	ldr      r2, [pc, #0x14]          ; 020A4110 14209fe5
	ldrsh    r0, [r0]                 ; 020A4114 f000d0e1
	ldr      r1, [r2, #0x20]          ; 020A4118 201092e5
	ldr      r2, [r2, #0x24]          ; 020A411C 242092e5
	; func pointer
	ldr      ip, [pc, #8]             ; 020A4120 08c09fe5
	bx       ip                       ; 020A4124 1cff2fe1
	.word    0x02153058          ; 020A4128
	.word    0x022328F0          ; 020A412C
	; func pointer -> FarmAddDigimon
	.word    0x020AE8DC          ; 020A4130


ScriptOp157DigimonSetLevel::
; General logic (not yet identified)
; arm at 0x020A4134, 0x3C bytes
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


ScriptOp158ResumeDone::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A4170, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020A4170 04c09fe5
	mov      r0, #0x75                ; 020A4174 7500a0e3
	bx       ip                       ; 020A4178 1cff2fe1
	; func pointer -> EventFlagClear
	.word    0x020AD09C          ; 020A417C


ScriptOp159DigimonSay::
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


ScriptOp160FieldScreenPanel::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x020A4210, 0x38 bytes, class: display
; calls: ScriptReadArg, FieldScreenSetFlags, ScriptWaitFor, ScriptClearRunFlag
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
	bl       FieldScreenSetFlags      ; 020A422C 46bf01eb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 020A4230 0c009fe5
	mov      r1, #1                   ; 020A4234 0110a0e3
	bl       ScriptWaitFor            ; 020A4238 3ae2ffeb
	bl       ScriptClearRunFlag       ; 020A423C 33e2ffeb
	pop      {r3, pc}                 ; 020A4240 0880bde8
	; func pointer -> Sub_02113F6C
	.word    0x02113F6C          ; 020A4244


ScriptOp161FieldScreenActors::
; General logic (not yet identified)
; arm at 0x020A4248, 0x28 bytes
; calls: ScriptReadArg, FieldScreenSetFlags, ScriptClearRunFlag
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
	bl       FieldScreenSetFlags      ; 020A4264 38bf01eb
	bl       ScriptClearRunFlag       ; 020A4268 28e2ffeb
	pop      {r3, pc}                 ; 020A426C 0880bde8


ScriptOp162Nop::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A4270, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020A4270 00c09fe5
	bx       ip                       ; 020A4274 1cff2fe1
	; func pointer -> ScriptReadArg
	.word    0x0209CAC4          ; 020A4278


ScriptOp182PlayerGetPosition::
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


ScriptOp197ActorGetPosition::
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


ScriptOp186ItemEffectShow::
; General logic (not yet identified)
; arm at 0x020A433C, 0xD8 bytes
; calls: ScriptGetContext, ScriptReadArg, ItemGetRecord, Memcpy_0210FE40, ActorGetPos, ObjDestroy, ObjCreate, ScriptSub_0208BE60 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A433C 70402de9
	sub      sp, sp, #0x30            ; 020A4340 30d04de2
	bl       ScriptGetContext         ; 020A4344 ede1ffeb
	mov      r4, r0                   ; 020A4348 0040a0e1
	bl       ScriptReadArg            ; 020A434C dce1ffeb
	mov      r5, r0                   ; 020A4350 0050a0e1
	bl       ScriptReadArg            ; 020A4354 dae1ffeb
	bl       ItemGetRecord            ; 020A4358 612100eb
	ldr      r0, [r0, #0xc]           ; 020A435C 0c0090e5
	ldrsh    r0, [r0, #2]             ; 020A4360 f200d0e1
	bl       Memcpy_0210FE40          ; 020A4364 b5ae01eb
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
	bl       SoundEffectPlay          ; 020A4408 719fffeb
	add      sp, sp, #0x30            ; 020A440C 30d08de2
	pop      {r4, r5, r6, pc}         ; 020A4410 7080bde8


ScriptOp187NumberShow::
; Uses multiply instructions
; Contains a loop
; arm at 0x020A4414, 0x154 bytes
; calls: ScriptGetContext, ScriptReadArg, ActorGetPos, ScriptSlotFindFree, ScriptTaskCreate, ScriptTaskSetVar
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
.loc_020A44B8:
	mov      r0, r5                   ; 020A44B8 0500a0e1
	bl       ScriptSlotFindFree       ; 020A44BC f9e2ffeb
	mov      sl, r0                   ; 020A44C0 00a0a0e1
	ldr      r0, [r5, #0x50]          ; 020A44C4 500095e5
	mov      r1, r6                   ; 020A44C8 0610a0e1
	mov      r2, #0x210               ; 020A44CC 212ea0e3
	bl       ScriptTaskCreate         ; 020A44D0 35e2ffeb
	add      r1, r5, sl, lsl #2       ; 020A44D4 0a1185e0
	mov      sl, r0                   ; 020A44D8 00a0a0e1
	str      sl, [r1, #0x30]          ; 020A44DC 30a081e5
	mov      r1, #0                   ; 020A44E0 0010a0e3
	add      r2, r7, r7, lsl #2       ; 020A44E4 072187e0
	bl       ScriptTaskSetVar         ; 020A44E8 a6e3ffeb
	ldrsb    r2, [fp, r7]             ; 020A44EC d7209be1
	mov      r0, sl                   ; 020A44F0 0a00a0e1
	mov      r1, #3                   ; 020A44F4 0310a0e3
	bl       ScriptTaskSetVar         ; 020A44F8 a2e3ffeb
	mov      r0, sl                   ; 020A44FC 0a00a0e1
	mov      r1, #4                   ; 020A4500 0410a0e3
	mov      r2, #0xa                 ; 020A4504 0a20a0e3
	bl       ScriptTaskSetVar         ; 020A4508 9ee3ffeb
	ldr      ip, [sp, #4]             ; 020A450C 04c09de5
	sub      r3, r8, r7               ; 020A4510 073048e0
	mov      r2, #0xa                 ; 020A4514 0a20a0e3
	mla      r2, r3, r2, ip           ; 020A4518 93c222e0
	mov      r0, sl                   ; 020A451C 0a00a0e1
	mov      r1, #5                   ; 020A4520 0510a0e3
	sub      r2, r2, sb, asr #1       ; 020A4524 c92042e0
	bl       ScriptTaskSetVar         ; 020A4528 96e3ffeb
	ldr      r2, [sp]                 ; 020A452C 00209de5
	mov      r0, sl                   ; 020A4530 0a00a0e1
	mov      r1, #6                   ; 020A4534 0610a0e3
	sub      r2, r2, #0x10            ; 020A4538 102042e2
	bl       ScriptTaskSetVar         ; 020A453C 91e3ffeb
	mov      r0, sl                   ; 020A4540 0a00a0e1
	mov      r1, #7                   ; 020A4544 0710a0e3
	mov      r2, #0x10                ; 020A4548 1020a0e3
	bl       ScriptTaskSetVar         ; 020A454C 8de3ffeb
	add      r7, r7, #1               ; 020A4550 017087e2
	cmp      r7, r4                   ; 020A4554 040057e1
	blt      .loc_020A44B8            ; 020A4558 d6ffffba
	add      sp, sp, #0x14            ; 020A455C 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A4560 f08fbde8
	.word    0x66666667          ; 020A4564


ScriptOp188IfItemKind::
; General logic (not yet identified)
; arm at 0x020A4568, 0x5C bytes
; calls: ScriptGetContext, ScriptReadArg, ItemGetRecord, Memcpy_0210FE40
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
	bl       ItemGetRecord            ; 020A458C d42000eb
	ldr      r0, [r0, #0xc]           ; 020A4590 0c0090e5
	ldrsh    r0, [r0, #2]             ; 020A4594 f200d0e1
	bl       Memcpy_0210FE40          ; 020A4598 28ae01eb
	cmp      r4, #0                   ; 020A459C 000054e3
	bne      .loc_020A45B8            ; 020A45A0 0400001a
	ldrsh    r0, [r0, #0xc]           ; 020A45A4 fc00d0e1
	cmp      r0, #7                   ; 020A45A8 070050e3
	blt      .loc_020A45B8            ; 020A45AC 010000ba
	cmp      r0, #0xf                 ; 020A45B0 0f0050e3
	movle    r7, #1                   ; 020A45B4 0170a0d3
.loc_020A45B8:
	cmp      r7, #0                   ; 020A45B8 000057e3
	streq    r6, [r5, #0x54]          ; 020A45BC 54608505
	pop      {r3, r4, r5, r6, r7, pc} ; 020A45C0 f880bde8


ScriptOp189SaveGame::
; General logic (not yet identified)
; arm at 0x020A45C4, 0x58 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	bl       ScriptOpenScreen         ; 020A45FC 15fcffeb
	str      r4, [r0, #0x50]          ; 020A4600 504080e5
	bl       ScriptClearRunFlag       ; 020A4604 41e1ffeb
	add      sp, sp, #0xc             ; 020A4608 0cd08de2
	pop      {r3, r4, pc}             ; 020A460C 1880bde8
	; func pointer -> CacheMpu_020A461C
	.word    0x020A461C          ; 020A4610
	; func pointer -> Sub_020A4664
	.word    0x020A4664          ; 020A4614
	.word    0x41534156          ; 020A4618


CacheMpu_020A461C::
; General logic (not yet identified)
; arm at 0x020A461C, 0x48 bytes, class: cache_mpu
; calls: ScriptScreenTask, SaveScreenStart
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020A461C 00402de9
	sub      sp, sp, #0xc             ; 020A4620 0cd04de2
	mov      r0, #1                   ; 020A4624 0100a0e3
	bl       ScriptScreenTask         ; 020A4628 04fcffeb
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
	bl       SaveScreenStart          ; 020A4658 9cb101eb
	add      sp, sp, #0xc             ; 020A465C 0cd08de2
	ldm      sp!, {pc}                ; 020A4660 0080bde8


Sub_020A4664::
; General logic (not yet identified)
; arm at 0x020A4664, 0x24 bytes
; calls: ScriptScreenTask
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A4664 10402de9
	mov      r4, #1                   ; 020A4668 0140a0e3
	mov      r0, r4                   ; 020A466C 0400a0e1
	bl       ScriptScreenTask         ; 020A4670 f2fbffeb
	ldr      r0, [r0, #0x54]          ; 020A4674 540090e5
	cmp      r0, #0                   ; 020A4678 000050e3
	moveq    r4, #0                   ; 020A467C 0040a003
	mov      r0, r4                   ; 020A4680 0400a0e1
	pop      {r4, pc}                 ; 020A4684 1080bde8


ScriptOp198WfcCheck::
; General logic (not yet identified)
; arm at 0x020A4688, 0x4C bytes
; calls: ScriptGetContext, ScriptOpenScreen, ScriptClearRunFlag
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
	bl       ScriptOpenScreen         ; 020A46B8 e6fbffeb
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
; calls: ScriptScreenTask, WfcCheckStart
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A46D4 08402de9
	mov      r0, #1                   ; 020A46D8 0100a0e3
	bl       ScriptScreenTask         ; 020A46DC d7fbffeb
	add      r0, r0, #0x50            ; 020A46E0 500080e2
	bl       WfcCheckStart            ; 020A46E4 86ca01eb
	pop      {r3, pc}                 ; 020A46E8 0880bde8


Sub_020A46EC::
; General logic (not yet identified)
; arm at 0x020A46EC, 0x24 bytes
; calls: ScriptScreenTask
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020A46EC 10402de9
	mov      r4, #1                   ; 020A46F0 0140a0e3
	mov      r0, r4                   ; 020A46F4 0400a0e1
	bl       ScriptScreenTask         ; 020A46F8 d0fbffeb
	ldr      r0, [r0, #0x50]          ; 020A46FC 500090e5
	cmp      r0, #1                   ; 020A4700 010050e3
	movne    r4, #0                   ; 020A4704 0040a013
	mov      r0, r4                   ; 020A4708 0400a0e1
	pop      {r4, pc}                 ; 020A470C 1080bde8


ScriptOp193PaletteAnim::
; General logic (not yet identified)
; arm at 0x020A4710, 0x98 bytes
; calls: ScriptGetContext, ScriptReadArg, PaletteAnimStop, PaletteAnimStart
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
	bl       PaletteAnimStop          ; 020A4778 109affeb
.loc_020A477C:
	str      sl, [sp]                 ; 020A477C 00a08de5
	mov      r0, r7                   ; 020A4780 0700a0e1
	mov      r1, fp                   ; 020A4784 0b10a0e1
	mov      r2, r8                   ; 020A4788 0820a0e1
	mov      r3, sb                   ; 020A478C 0930a0e1
	str      r4, [sp, #4]             ; 020A4790 04408de5
	bl       PaletteAnimStart         ; 020A4794 4699ffeb
	add      r1, r5, r6, lsl #2       ; 020A4798 061185e0
	str      r0, [r1, #0xcc]          ; 020A479C cc0081e5
	add      sp, sp, #8               ; 020A47A0 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A47A4 f88fbde8


ScriptOp194PaletteAnimStop::
; General logic (not yet identified)
; arm at 0x020A47A8, 0x3C bytes
; calls: ScriptGetContext, ScriptReadArg, PaletteAnimStop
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
	bl       PaletteAnimStop          ; 020A47CC fb99ffeb
	cmp      r0, #0                   ; 020A47D0 000050e3
	addne    r0, r5, r4, lsl #2       ; 020A47D4 04018510
	movne    r1, #0                   ; 020A47D8 0010a013
	strne    r1, [r0, #0xcc]          ; 020A47DC cc108015
	pop      {r3, r4, r5, pc}         ; 020A47E0 3880bde8


ScriptOp195PaletteAnimWait::
; General logic (not yet identified)
; arm at 0x020A47E4, 0x50 bytes
; calls: ScriptGetContext, ScriptReadArg, PaletteAnimIsRunning, ScriptClearRunFlag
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
	bl       PaletteAnimIsRunning     ; 020A4808 cf99ffeb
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
; arm at 0x020A4834, 0x30 bytes
; calls: TextboxClose, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A4834 10402de9
	mov      r4, r0                   ; 020A4838 0040a0e1
	bl       TextboxClose             ; 020A483C 6cecffeb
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


Sub_020A4864::
; Leaf function (calls nothing)
; arm at 0x020A4864, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 020A4864 08209fe5
	str      r0, [r2, #0x20]          ; 020A4868 200082e5
	str      r1, [r2, #0x24]          ; 020A486C 241082e5
	bx       lr                       ; 020A4870 1eff2fe1
	.word    0x022328F0          ; 020A4874


ScriptOp184Nop::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A4878, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020A4878 1eff2fe1


ScriptOp163Nop::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A487C, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020A487C 1eff2fe1


ScriptOp180Nop::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A4880, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020A4880 1eff2fe1


ScriptOp164Nop::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A4884, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020A4884 1eff2fe1


ScriptOp168Nop::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A4888, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020A4888 1eff2fe1


ScriptOp165Nop::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A488C, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020A488C 1eff2fe1


ScriptOp166Nop::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A4890, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020A4890 1eff2fe1


ScriptOp190Nop::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A4894, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020A4894 1eff2fe1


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


MsgSub_020A48C0::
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
; calls: TextNextChar, GetPlayerNamePtr, MsgSub_020ADA0C, NumberToText, MsgNameSlotPtr, MsgAppendString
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
.loc_020A49C0:
	b        .loc_020A4ADC            ; 020A49C0 450000ea
.loc_020A49C4:
	b        .loc_020A4ADC            ; 020A49C4 440000ea
.loc_020A49C8:
	b        .loc_020A4ADC            ; 020A49C8 430000ea
.loc_020A49CC:
	b        .loc_020A4ADC            ; 020A49CC 420000ea
.loc_020A49D0:
	b        .loc_020A4ADC            ; 020A49D0 410000ea
.loc_020A49D4:
	b        .loc_020A4ADC            ; 020A49D4 400000ea
.loc_020A49D8:
	b        .loc_020A4ADC            ; 020A49D8 3f0000ea
.loc_020A49DC:
	b        .loc_020A4ADC            ; 020A49DC 3e0000ea
.loc_020A49E0:
	b        .loc_020A4ADC            ; 020A49E0 3d0000ea
.loc_020A49E4:
	b        .loc_020A4ADC            ; 020A49E4 3c0000ea
.loc_020A49E8:
	b        .loc_020A496C            ; 020A49E8 dfffffea
.loc_020A49EC:
	b        .loc_020A496C            ; 020A49EC deffffea
.loc_020A49F0:
	b        .loc_020A496C            ; 020A49F0 ddffffea
.loc_020A49F4:
	b        .loc_020A496C            ; 020A49F4 dcffffea
.loc_020A49F8:
	b        .loc_020A496C            ; 020A49F8 dbffffea
.loc_020A49FC:
	b        .loc_020A496C            ; 020A49FC daffffea
.loc_020A4A00:
	b        .loc_020A496C            ; 020A4A00 d9ffffea
.loc_020A4A04:
	b        .loc_020A496C            ; 020A4A04 d8ffffea
.loc_020A4A08:
	b        .loc_020A4AAC            ; 020A4A08 270000ea
.loc_020A4A0C:
	b        .loc_020A496C            ; 020A4A0C d6ffffea
.loc_020A4A10:
	b        .loc_020A496C            ; 020A4A10 d5ffffea
.loc_020A4A14:
	b        .loc_020A496C            ; 020A4A14 d4ffffea
.loc_020A4A18:
	b        .loc_020A496C            ; 020A4A18 d3ffffea
.loc_020A4A1C:
	b        .loc_020A496C            ; 020A4A1C d2ffffea
.loc_020A4A20:
	b        .loc_020A496C            ; 020A4A20 d1ffffea
.loc_020A4A24:
	b        .loc_020A4ABC            ; 020A4A24 240000ea
.loc_020A4A28:
	b        .loc_020A496C            ; 020A4A28 cfffffea
.loc_020A4A2C:
	b        .loc_020A496C            ; 020A4A2C ceffffea
.loc_020A4A30:
	b        .loc_020A496C            ; 020A4A30 cdffffea
.loc_020A4A34:
	b        .loc_020A496C            ; 020A4A34 ccffffea
.loc_020A4A38:
	b        .loc_020A4ACC            ; 020A4A38 230000ea
.loc_020A4A3C:
	b        .loc_020A496C            ; 020A4A3C caffffea
.loc_020A4A40:
	b        .loc_020A4A7C            ; 020A4A40 0d0000ea
.loc_020A4A44:
	b        .loc_020A496C            ; 020A4A44 c8ffffea
.loc_020A4A48:
	b        .loc_020A496C            ; 020A4A48 c7ffffea
.loc_020A4A4C:
	b        .loc_020A496C            ; 020A4A4C c6ffffea
.loc_020A4A50:
	b        .loc_020A4A84            ; 020A4A50 0b0000ea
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
	bl       NumberToText             ; 020A4AA0 c40100eb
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
.loc_020A4ADC:
	mov      r0, r1                   ; 020A4ADC 0100a0e1
	bl       MsgNameSlotPtr           ; 020A4AE0 af0100eb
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
; Uses multiply instructions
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
	str      r5, [r0, #0x3c]          ; 020A4BF4 3c5080e5
	ldrh     r2, [sp, #0x18]          ; 020A4BF8 b821dde1
	str      r4, [r0, #0x34]          ; 020A4BFC 344080e5
	ldrh     r1, [sp, #0x1a]          ; 020A4C00 ba11dde1
	strh     r2, [r0, #0x60]          ; 020A4C04 b026c0e1
	; ptr 0x021533DC
	ldr      ip, [pc, #0x3c]          ; 020A4C08 3cc09fe5
	strh     r1, [r0, #0x62]          ; 020A4C0C b216c0e1
	ldr      lr, [r4, #8]             ; 020A4C10 08e094e5
	mov      r1, #0x28                ; 020A4C14 2810a0e3
	str      lr, [r0, #0x2c]          ; 020A4C18 2ce080e5
	ldr      r3, [r4, #0xc]           ; 020A4C1C 0c3094e5
	ldr      r2, [pc, #0x28]          ; 020A4C20 28209fe5
	mla      r1, r3, r1, ip           ; 020A4C24 93c121e0
	str      r1, [r0, #0x64]          ; 020A4C28 641080e5
	ldr      r0, [r0, #0x14]          ; 020A4C2C 140090e5
	str      r0, [r2, lr, lsl #2]     ; 020A4C30 0e0182e7
	pop      {r3, r4, r5, lr}         ; 020A4C34 3840bde8
	add      sp, sp, #0x10            ; 020A4C38 10d08de2
	bx       lr                       ; 020A4C3C 1eff2fe1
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
; calls: PadGetPressed, PadGetHeld, TaskGetCurrent, HeapAlloc, AllocCountInc, MsgExpandEscapes, CanvasClear, MsgSub_020A48C0 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A4C54 70402de9
	sub      sp, sp, #8               ; 020A4C58 08d04de2
	mov      r4, #0                   ; 020A4C5C 0040a0e3
	bl       PadGetPressed            ; 020A4C60 d655ffeb
	mov      r6, r0                   ; 020A4C64 0060a0e1
	bl       PadGetHeld               ; 020A4C68 d055ffeb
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
	bl       CanvasClear              ; 020A4D78 5491ffeb
	ldrh     r1, [r6, #0x1e]          ; 020A4D7C be11d6e1
	ldr      r0, [r5, #0x44]          ; 020A4D80 440095e5
	add      r2, r5, #0x58            ; 020A4D84 582085e2
	lsr      r1, r1, #1               ; 020A4D88 a110a0e1
	bl       MsgSub_020A48C0          ; 020A4D8C cbfeffeb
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
	bl       CanvasDrawText           ; 020A4E34 1091ffeb
	ldr      r1, [r5, #0x34]          ; 020A4E38 341095e5
	mov      r6, r0                   ; 020A4E3C 0060a0e1
	ldr      r0, [r1, #0x24]          ; 020A4E40 240091e5
	bl       CanvasUpload             ; 020A4E44 1691ffeb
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
	poplt    {r4, r5, r6, pc}         ; 020A4E84 7080bdb8
	str      r4, [r5, #0x50]          ; 020A4E88 504085e5
	mov      r0, #0xc8                ; 020A4E8C c800a0e3
	str      r0, [r5, #0x54]          ; 020A4E90 540085e5
	ldr      r1, [r5, #0x48]          ; 020A4E94 481095e5
	mov      r0, #0x190               ; 020A4E98 190ea0e3
	str      r1, [r5, #0x44]          ; 020A4E9C 441085e5
	add      sp, sp, #8               ; 020A4EA0 08d08de2
	str      r0, [r5, #0x24]          ; 020A4EA4 240085e5
	pop      {r4, r5, r6, pc}         ; 020A4EA8 7080bde8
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
	bl       MsgSub_020A5604          ; 020A4EE4 c60100eb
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
	bl       ObjSetAnim               ; 020A4FA0 d67fffeb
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
	bl       SoundEffectPlay          ; 020A4FE4 7a9cffeb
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
	bl       TaskDelete               ; 020A502C 3950ffeb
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


TextboxSub_020A508C::
; General logic (not yet identified)
; arm at 0x020A508C, 0x20 bytes
; calls: TaskDeleteById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020A508C 08402de9
	ldr      r1, [pc, #0x10]          ; 020A5090 10109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020A5094 000191e7
	cmp      r0, #0                   ; 020A5098 000050e3
	popeq    {r3, pc}                 ; 020A509C 0880bd08
	bl       TaskDeleteById           ; 020A50A0 2050ffeb
	pop      {r3, pc}                 ; 020A50A4 0880bde8
	.word    0x02232918          ; 020A50A8


TextboxSub_020A50AC::
; General logic (not yet identified)
; arm at 0x020A50AC, 0x34 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020A50AC 08402de9
	ldr      r1, [pc, #0x24]          ; 020A50B0 24109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020A50B4 000191e7
	cmp      r0, #0                   ; 020A50B8 000050e3
	moveq    r0, #1                   ; 020A50BC 0100a003
	popeq    {r3, pc}                 ; 020A50C0 0880bd08
	bl       TaskFindById             ; 020A50C4 2450ffeb
	ldr      r0, [r0, #0x28]          ; 020A50C8 280090e5
	tst      r0, #0x100               ; 020A50CC 010c10e3
	movne    r0, #1                   ; 020A50D0 0100a013
	moveq    r0, #0                   ; 020A50D4 0000a003
	pop      {r3, pc}                 ; 020A50D8 0880bde8
	.word    0x02232918          ; 020A50DC


TextboxSub_020A50E0::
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


Memcpy_020A50FC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020A50FC, 0x40 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	mov      ip, #0                   ; 020A50FC 00c0a0e3
	ldr      r1, [pc, #0x2c]          ; 020A5100 2c109fe5
	mov      r3, ip                   ; 020A5104 0c30a0e1
	mov      r0, #0x2a                ; 020A5108 2a00a0e3
.loc_020A510C:
	mul      r2, ip, r0               ; 020A510C 9c0002e0
	add      ip, ip, #1               ; 020A5110 01c08ce2
	strb     r3, [r1, r2]             ; 020A5114 0230c1e7
	cmp      ip, #0xa                 ; 020A5118 0a005ce3
	blt      .loc_020A510C            ; 020A511C faffffba
	ldr      r0, [pc, #0x10]          ; 020A5120 10009fe5
	strb     r3, [r0, #0x32]          ; 020A5124 3230c0e5
	strb     r3, [r0, #8]             ; 020A5128 0830c0e5
	strb     r3, [r0, #0x5c]          ; 020A512C 5c30c0e5
	bx       lr                       ; 020A5130 1eff2fe1
	.word    0x022329A0          ; 020A5134
	.word    0x02232918          ; 020A5138


MsgNameSlotSet::
; General logic (not yet identified)
; arm at 0x020A513C, 0x2C bytes
; calls: MsgNameSlotPtr, MsgAppendString
; called from 20 known site(s)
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
; calls: MsgNameSlotPtr, NumberToText
; called from 6 known site(s)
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
	bl       NumberToText             ; 020A5198 060000eb
	add      sp, sp, #4               ; 020A519C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A51A0 7880bde8


MsgNameSlotPtr::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020A51A4, 0x14 bytes
; called from 8 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 020A51A4 08209fe5
	mov      r1, #0x2a                ; 020A51A8 2a10a0e3
	mla      r0, r1, r0, r2           ; 020A51AC 912020e0
	bx       lr                       ; 020A51B0 1eff2fe1
	.word    0x022329A0          ; 020A51B4


NumberToText::
; Contains a loop
; arm at 0x020A51B8, 0x26C bytes
; calls: Sub_02023D40, Sub_02023D50
; called from 25 known site(s)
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
.loc_020A51FC:
	subs     r0, sl, #0               ; 020A51FC 00005ae2
	sbcs     r0, sb, #0               ; 020A5200 0000d9e2
	mov      r5, #0                   ; 020A5204 0050a0e3
	bge      .loc_020A521C            ; 020A5208 030000aa
	rsbs     sl, sl, #0               ; 020A520C 00a07ae2
	rsc      sb, sb, #0               ; 020A5210 0090e9e2
	sub      r5, r5, #1               ; 020A5214 015045e2
	b        .loc_020A5228            ; 020A5218 020000ea
.loc_020A521C:
	subs     r0, r5, sl               ; 020A521C 0a0055e0
	sbcs     r0, r5, sb               ; 020A5220 0900d5e0
	movlt    r5, #1                   ; 020A5224 0150a0b3
.loc_020A5228:
	cmp      r5, #0                   ; 020A5228 000055e3
	beq      .loc_020A5240            ; 020A522C 0300000a
	ldr      r0, [sp, #0x70]          ; 020A5230 70009de5
	tst      r0, #0x18                ; 020A5234 180010e3
	movne    fp, #0                   ; 020A5238 00b0a013
	bne      .loc_020A5244            ; 020A523C 0000001a
.loc_020A5240:
	mov      fp, #1                   ; 020A5240 01b0a0e3
.loc_020A5244:
	ldr      r0, [sp]                 ; 020A5244 00009de5
	mov      r6, #0                   ; 020A5248 0060a0e3
	cmp      r0, #0                   ; 020A524C 000050e3
	ble      .loc_020A53AC            ; 020A5250 550000da
	ldr      r0, [sp, #0x70]          ; 020A5254 70009de5
	add      r4, sp, #0x2c            ; 020A5258 2c408de2
	and      r0, r0, #0x10            ; 020A525C 100000e2
	str      r0, [sp, #0x18]          ; 020A5260 18008de5
	ldr      r0, [sp, #0x70]          ; 020A5264 70009de5
	and      r0, r0, #8               ; 020A5268 080000e2
	str      r0, [sp, #0x14]          ; 020A526C 14008de5
	ldr      r0, [sp, #0x70]          ; 020A5270 70009de5
	and      r0, r0, #0x20            ; 020A5274 200000e2
	str      r0, [sp, #0x10]          ; 020A5278 10008de5
	ldr      r0, [sp, #0x70]          ; 020A527C 70009de5
	and      r0, r0, #1               ; 020A5280 010000e2
	str      r0, [sp, #0xc]           ; 020A5284 0c008de5
	ldr      r0, [pc, #0x190]         ; 020A5288 90019fe5
	add      r0, r0, #1               ; 020A528C 010080e2
	str      r0, [sp, #0x1c]          ; 020A5290 1c008de5
	ldr      r0, [pc, #0x184]         ; 020A5294 84019fe5
	sub      r0, r0, #0x3c            ; 020A5298 3c0040e2
	str      r0, [sp, #0x24]          ; 020A529C 24008de5
	ldr      r0, [pc, #0x178]         ; 020A52A0 78019fe5
	add      r0, r0, #0xd4            ; 020A52A4 d40080e2
	str      r0, [sp, #0x20]          ; 020A52A8 20008de5
	ldr      r0, [pc, #0x16c]         ; 020A52AC 6c019fe5
	add      r0, r0, #0xd4            ; 020A52B0 d40080e2
	str      r0, [sp, #0x28]          ; 020A52B4 28008de5
.loc_020A52B8:
	mov      r0, sl                   ; 020A52B8 0a00a0e1
	mov      r1, sb                   ; 020A52BC 0910a0e1
	mov      r2, #0xa                 ; 020A52C0 0a20a0e3
	mov      r3, #0                   ; 020A52C4 0030a0e3
	bl       Sub_02023D40             ; 020A52C8 9cfafdeb
	mov      r7, r0                   ; 020A52CC 0070a0e1
	str      r1, [sp, #8]             ; 020A52D0 08108de5
	mov      r0, sl                   ; 020A52D4 0a00a0e1
	mov      r1, sb                   ; 020A52D8 0910a0e1
	mov      r2, #0xa                 ; 020A52DC 0a20a0e3
	mov      r3, #0                   ; 020A52E0 0030a0e3
	bl       Sub_02023D50             ; 020A52E4 99fafdeb
	mov      sb, r1                   ; 020A52E8 0190a0e1
	mov      sl, r0                   ; 020A52EC 00a0a0e1
	cmp      sb, #0                   ; 020A52F0 000059e3
	cmpeq    sl, #0                   ; 020A52F4 00005a03
	bne      .loc_020A5314            ; 020A52F8 0500001a
	ldr      r0, [sp, #8]             ; 020A52FC 08009de5
	cmp      r0, #0                   ; 020A5300 000050e3
	cmpeq    r7, #0                   ; 020A5304 00005703
	bne      .loc_020A5314            ; 020A5308 0100001a
	cmp      r6, #0                   ; 020A530C 000056e3
	bne      .loc_020A5328            ; 020A5310 0400001a
.loc_020A5314:
	ldr      r0, [sp, #0x28]          ; 020A5314 28009de5
	adds     r1, r7, r0               ; 020A5318 001097e0
	lsl      r0, r6, #1               ; 020A531C 8600a0e1
	strh     r1, [r4, r0]             ; 020A5320 b01084e1
	b        .loc_020A539C            ; 020A5324 1c0000ea
.loc_020A5328:
	cmp      fp, #0                   ; 020A5328 00005be3
	bne      .loc_020A5374            ; 020A532C 1000001a
	cmp      r5, #0                   ; 020A5330 000055e3
	bge      .loc_020A5350            ; 020A5334 050000aa
	ldr      r0, [sp, #0x18]          ; 020A5338 18009de5
	cmp      r0, #0                   ; 020A533C 000050e3
	ldrne    r0, [sp, #0x1c]          ; 020A5340 1c009d15
	lslne    r1, r6, #1               ; 020A5344 8610a011
	strhne   r0, [r4, r1]             ; 020A5348 b1008411
	bne      .loc_020A536C            ; 020A534C 0600001a
.loc_020A5350:
	cmp      r5, #0                   ; 020A5350 000055e3
	ble      .loc_020A536C            ; 020A5354 040000da
	ldr      r0, [sp, #0x14]          ; 020A5358 14009de5
	cmp      r0, #0                   ; 020A535C 000050e3
	ldrne    r0, [pc, #0xb8]          ; 020A5360 b8009f15
	lslne    r1, r6, #1               ; 020A5364 8610a011
	strhne   r0, [r4, r1]             ; 020A5368 b1008411
.loc_020A536C:
	mov      fp, #1                   ; 020A536C 01b0a0e3
	b        .loc_020A539C            ; 020A5370 090000ea
.loc_020A5374:
	ldr      r0, [sp, #0x10]          ; 020A5374 10009de5
	cmp      r0, #0                   ; 020A5378 000050e3
	bne      .loc_020A53AC            ; 020A537C 0a00001a
	ldr      r0, [sp, #0xc]           ; 020A5380 0c009de5
	lsl      r1, r6, #1               ; 020A5384 8610a0e1
	cmp      r0, #0                   ; 020A5388 000050e3
	ldrne    r0, [sp, #0x20]          ; 020A538C 20009d15
	strhne   r0, [r4, r1]             ; 020A5390 b1008411
	ldreq    r0, [sp, #0x24]          ; 020A5394 24009d05
	strheq   r0, [r4, r1]             ; 020A5398 b1008401
.loc_020A539C:
	ldr      r0, [sp]                 ; 020A539C 00009de5
	add      r6, r6, #1               ; 020A53A0 016086e2
	cmp      r6, r0                   ; 020A53A4 000056e1
	blt      .loc_020A52B8            ; 020A53A8 c2ffffba
.loc_020A53AC:
	subs     r4, r6, #1               ; 020A53AC 014056e2
	mov      r1, #0                   ; 020A53B0 0010a0e3
	bmi      .loc_020A53D8            ; 020A53B4 0700004a
	add      r3, sp, #0x2c            ; 020A53B8 2c308de2
.loc_020A53BC:
	lsl      r0, r4, #1               ; 020A53BC 8400a0e1
	ldrh     r2, [r3, r0]             ; 020A53C0 b02093e1
	subs     r4, r4, #1               ; 020A53C4 014054e2
	asr      r0, r2, #8               ; 020A53C8 4204a0e1
	strb     r2, [r8, #1]             ; 020A53CC 0120c8e5
	strb     r0, [r8], #2             ; 020A53D0 0200c8e4
	bpl      .loc_020A53BC            ; 020A53D4 f8ffff5a
.loc_020A53D8:
	ldr      r0, [sp, #0x70]          ; 020A53D8 70009de5
	tst      r0, #4                   ; 020A53DC 040010e3
	mvnne    r0, #0x7d                ; 020A53E0 7d00e013
	strbne   r0, [r8]                 ; 020A53E4 0000c815
	movne    r0, #0x61                ; 020A53E8 6100a013
	strbne   r0, [r8, #1]             ; 020A53EC 0100c815
	ldr      r0, [sp, #0x70]          ; 020A53F0 70009de5
	addne    r8, r8, #2               ; 020A53F4 02808812
	tst      r0, #2                   ; 020A53F8 020010e3
	mvnne    r0, #0x7e                ; 020A53FC 7e00e013
	strbne   r0, [r8]                 ; 020A5400 0000c815
	addne    r0, r0, #0x12            ; 020A5404 12008012
	strbne   r0, [r8, #1]             ; 020A5408 0100c815
	addne    r8, r8, #2               ; 020A540C 02808812
	mov      r0, r8                   ; 020A5410 0800a0e1
	strb     r1, [r8]                 ; 020A5414 0010c8e5
	add      sp, sp, #0x4c            ; 020A5418 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A541C f08fbde8
	.word    0x0000817B          ; 020A5420


ScriptSub_020A5424::
; General logic (not yet identified)
; arm at 0x020A5424, 0x20 bytes
; calls: NumberToText
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020A5424 08402de9
	ldr      r3, [pc, #0x10]          ; 020A5428 10309fe5
	mov      ip, #0x20                ; 020A542C 20c0a0e3
	mov      r2, #0xc                 ; 020A5430 0c20a0e3
	str      ip, [sp]                 ; 020A5434 00c08de5
	bl       NumberToText             ; 020A5438 5effffeb
	pop      {r3, pc}                 ; 020A543C 0880bde8
	.word    0x02232974          ; 020A5440


ScriptSub_020A5444::
; General logic (not yet identified)
; arm at 0x020A5444, 0x50 bytes
; calls: ItemGetRecord, MsgGetStringBank7, MsgExpandEscapes, NumberToText
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020A5444 18402de9
	sub      sp, sp, #4               ; 020A5448 04d04de2
	mov      r4, r1                   ; 020A544C 0140a0e1
	bl       ItemGetRecord            ; 020A5450 231d00eb
	ldrsh    r0, [r0, #4]             ; 020A5454 f400d0e1
	bl       MsgGetStringBank7        ; 020A5458 058401eb
	ldr      r1, [pc, #0x28]          ; 020A545C 28109fe5
	mov      r2, #0x14                ; 020A5460 1420a0e3
	bl       MsgExpandEscapes         ; 020A5464 35fdffeb
	mov      r0, #0                   ; 020A5468 0000a0e3
	str      r0, [sp]                 ; 020A546C 00008de5
	ldr      r3, [pc, #0x18]          ; 020A5470 18309fe5
	asr      r1, r4, #0x1f            ; 020A5474 c41fa0e1
	mov      r0, r4                   ; 020A5478 0400a0e1
	mov      r2, #2                   ; 020A547C 0220a0e3
	bl       NumberToText             ; 020A5480 4cffffeb
	add      sp, sp, #4               ; 020A5484 04d08de2
	pop      {r3, r4, pc}             ; 020A5488 1880bde8
	.word    0x0223294A          ; 020A548C
	.word    0x02232920          ; 020A5490


Sub_020A5494::
; Uses multiply instructions
; Contains a loop
; arm at 0x020A5494, 0x9C bytes
; calls: HeapAlloc, AllocCountInc
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A5494 70402de9
	mov      r5, r1                   ; 020A5498 0150a0e1
	add      r1, r5, #1               ; 020A549C 011085e2
	lsl      r1, r1, #1               ; 020A54A0 8110a0e1
	mov      r6, r0                   ; 020A54A4 0060a0e1
	add      r0, r1, #4               ; 020A54A8 040081e2
	mul      r1, r6, r0               ; 020A54AC 960001e0
	ldr      r0, [pc, #0x74]          ; 020A54B0 74009fe5
	add      r1, r1, #0x10            ; 020A54B4 101081e2
	ldr      r0, [r0]                 ; 020A54B8 000090e5
	mov      r2, #4                   ; 020A54BC 0420a0e3
	bl       HeapAlloc                ; 020A54C0 810cfeeb
	movs     r4, r0                   ; 020A54C4 0040b0e1
	beq      .loc_020A54D0            ; 020A54C8 0000000a
	bl       AllocCountInc            ; 020A54CC 1153ffeb
.loc_020A54D0:
	str      r6, [r4]                 ; 020A54D0 006084e5
	mov      ip, #0                   ; 020A54D4 00c0a0e3
	add      r0, r4, #0x10            ; 020A54D8 100084e2
	str      ip, [r4, #4]             ; 020A54DC 04c084e5
	add      r3, r5, #1               ; 020A54E0 013085e2
	str      r3, [r4, #8]             ; 020A54E4 083084e5
	str      r0, [r4, #0xc]           ; 020A54E8 0c0084e5
	cmp      r6, #0                   ; 020A54EC 000056e3
	add      r5, r0, r6, lsl #2       ; 020A54F0 065180e0
	ble      .loc_020A5524            ; 020A54F4 0a0000da
	mov      r1, ip                   ; 020A54F8 0c10a0e1
.loc_020A54FC:
	mul      r2, r3, ip               ; 020A54FC 930c02e0
	ldr      r0, [r4, #0xc]           ; 020A5500 0c0094e5
	add      r2, r5, r2, lsl #1       ; 020A5504 822085e0
	str      r2, [r0, ip, lsl #2]     ; 020A5508 0c2180e7
	ldr      r0, [r4, #0xc]           ; 020A550C 0c0094e5
	ldr      r0, [r0, ip, lsl #2]     ; 020A5510 0c0190e7
	add      ip, ip, #1               ; 020A5514 01c08ce2
	strb     r1, [r0]                 ; 020A5518 0010c0e5
	cmp      ip, r6                   ; 020A551C 06005ce1
	blt      .loc_020A54FC            ; 020A5520 f5ffffba
.loc_020A5524:
	mov      r0, r4                   ; 020A5524 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020A5528 7080bde8
	.word    0x02173614          ; 020A552C


Sub_020A5530::
; General logic (not yet identified)
; arm at 0x020A5530, 0x28 bytes
; calls: AllocCountDec, HeapFree
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020A5530 10402de9
	movs     r4, r0                   ; 020A5534 0040b0e1
	beq      .loc_020A5540            ; 020A5538 0000000a
	bl       AllocCountDec            ; 020A553C fb52ffeb
.loc_020A5540:
	ldr      r0, [pc, #0xc]           ; 020A5540 0c009fe5
	mov      r1, r4                   ; 020A5544 0410a0e1
	ldr      r0, [r0]                 ; 020A5548 000090e5
	bl       HeapFree                 ; 020A554C 6a0cfeeb
	pop      {r4, pc}                 ; 020A5550 1080bde8
	.word    0x02173614          ; 020A5554


ScriptSub_020A5558::
; General logic (not yet identified)
; arm at 0x020A5558, 0x28 bytes
; calls: Sub_020A55A4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A5558 10402de9
	mov      r4, r0                   ; 020A555C 0040a0e1
	mov      r2, r1                   ; 020A5560 0120a0e1
	ldr      r1, [r4, #4]             ; 020A5564 041094e5
	bl       Sub_020A55A4             ; 020A5568 0d0000eb
	cmp      r0, #0                   ; 020A556C 000050e3
	ldrne    r0, [r4, #4]             ; 020A5570 04009415
	addne    r0, r0, #1               ; 020A5574 01008012
	strne    r0, [r4, #4]             ; 020A5578 04008415
	pop      {r4, pc}                 ; 020A557C 1080bde8


Sub_020A5580::
; Leaf function (calls nothing)
; arm at 0x020A5580, 0x24 bytes
; called from 0 known site(s)
	.arm
	ldr      r3, [r0, #0xc]           ; 020A5580 0c3090e5
	ldr      r2, [r0, #8]             ; 020A5584 082090e5
	ldr      r0, [r3, r1, lsl #2]     ; 020A5588 010193e7
	add      r1, r2, #1               ; 020A558C 011082e2
	lsl      r2, r1, #1               ; 020A5590 8120a0e1
	; func pointer
	ldr      ip, [pc, #4]             ; 020A5594 04c09fe5
	mov      r1, #0                   ; 020A5598 0010a0e3
	bx       ip                       ; 020A559C 1cff2fe1
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 020A55A0


Sub_020A55A4::
; General logic (not yet identified)
; arm at 0x020A55A4, 0x48 bytes
; calls: MsgExpandEscapes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A55A4 38402de9
	mov      r5, r0                   ; 020A55A8 0050a0e1
	ldr      r0, [r5]                 ; 020A55AC 000095e5
	mov      r4, r1                   ; 020A55B0 0140a0e1
	cmp      r4, r0                   ; 020A55B4 000054e1
	movge    r0, #0                   ; 020A55B8 0000a0a3
	popge    {r3, r4, r5, pc}         ; 020A55BC 3880bda8
	ldr      r1, [r5, #0xc]           ; 020A55C0 0c1095e5
	mov      r0, r2                   ; 020A55C4 0200a0e1
	ldr      r1, [r1, r4, lsl #2]     ; 020A55C8 041191e7
	ldr      r2, [r5, #8]             ; 020A55CC 082095e5
	bl       MsgExpandEscapes         ; 020A55D0 dafcffeb
	ldr      r0, [r5, #4]             ; 020A55D4 040095e5
	cmp      r0, r4                   ; 020A55D8 040050e1
	addlt    r0, r4, #1               ; 020A55DC 010084b2
	strlt    r0, [r5, #4]             ; 020A55E0 040085b5
	mov      r0, #1                   ; 020A55E4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020A55E8 3880bde8


ScriptSub_020A55EC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A55EC, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0xc]           ; 020A55EC 0c0090e5
	add      r0, r0, r1, lsl #2       ; 020A55F0 010180e0
	bx       lr                       ; 020A55F4 1eff2fe1


Thunk_020A55F8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A55F8, 0xC bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [r0, #0xc]           ; 020A55F8 0c0090e5
	ldr      r0, [r0, r1, lsl #2]     ; 020A55FC 010190e7
	bx       lr                       ; 020A5600 1eff2fe1


MsgSub_020A5604::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A5604, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021533D8
	ldr      r0, [pc, #4]             ; 020A5604 04009fe5
	ldrsh    r0, [r0]                 ; 020A5608 f000d0e1
	bx       lr                       ; 020A560C 1eff2fe1
	.word    0x021533D8          ; 020A5610


Memcpy_020A5614::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020A5614, 0x44 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	mov      ip, #0                   ; 020A5614 00c0a0e3
	ldr      r3, [pc, #0x34]          ; 020A5618 34309fe5
	mov      r1, ip                   ; 020A561C 0c10a0e1
	mov      r0, #0x18                ; 020A5620 1800a0e3
.loc_020A5624:
	mul      r2, ip, r0               ; 020A5624 9c0002e0
	str      r1, [r3, r2]             ; 020A5628 021083e7
	add      r2, r3, r2               ; 020A562C 022083e0
	str      r1, [r2, #4]             ; 020A5630 041082e5
	str      r1, [r2, #8]             ; 020A5634 081082e5
	str      r1, [r2, #0xc]           ; 020A5638 0c1082e5
	str      r1, [r2, #0x10]          ; 020A563C 101082e5
	add      ip, ip, #1               ; 020A5640 01c08ce2
	str      r1, [r2, #0x14]          ; 020A5644 141082e5
	cmp      ip, #8                   ; 020A5648 08005ce3
	blt      .loc_020A5624            ; 020A564C f4ffffba
	bx       lr                       ; 020A5650 1eff2fe1
	.word    0x02232B44          ; 020A5654


MsgLoadPack::
; References strings: "%s%s" | "/MSG/"
; Uses multiply instructions
; arm at 0x020A5658, 0x1C0 bytes, class: format
; calls: AllocCountDec, HeapFree, HeapAlloc, AllocCountInc, Sprintf, FsReadFileRange, FsLoadFile
; called from 39 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020A5658 f0472de9
	sub      sp, sp, #0x40            ; 020A565C 40d04de2
	ldr      r5, [pc, #0x190]         ; 020A5660 90519fe5
	mov      r4, #0x18                ; 020A5664 1840a0e3
	mla      r6, r0, r4, r5           ; 020A5668 905426e0
	ldr      r4, [r6, #0x14]          ; 020A566C 144096e5
	mov      r0, #0                   ; 020A5670 0000a0e3
	mov      sb, r2                   ; 020A5674 0290a0e1
	cmp      r4, #1                   ; 020A5678 010054e3
	mov      sl, r1                   ; 020A567C 01a0a0e1
	mov      r8, r3                   ; 020A5680 0380a0e1
	mov      r2, r0                   ; 020A5684 0020a0e1
	mov      r5, r0                   ; 020A5688 0050a0e1
	mov      r4, r0                   ; 020A568C 0040a0e1
	bne      .loc_020A56E4            ; 020A5690 1300001a
	ldr      r1, [r6]                 ; 020A5694 001096e5
	mov      r2, #1                   ; 020A5698 0120a0e3
	cmp      sl, r1                   ; 020A569C 01005ae1
	beq      .loc_020A56D4            ; 020A56A0 0b00000a
	ldr      r7, [r6, #8]             ; 020A56A4 087096e5
	cmp      r7, #0                   ; 020A56A8 000057e3
	beq      .loc_020A56CC            ; 020A56AC 0600000a
	beq      .loc_020A56B8            ; 020A56B0 0000000a
	bl       AllocCountDec            ; 020A56B4 9d52ffeb
.loc_020A56B8:
	ldr      r0, [pc, #0x13c]         ; 020A56B8 3c019fe5
	mov      r1, r7                   ; 020A56BC 0710a0e1
	ldr      r0, [r0]                 ; 020A56C0 000090e5
	bl       HeapFree                 ; 020A56C4 0c0cfeeb
	str      r5, [r6, #8]             ; 020A56C8 085086e5
.loc_020A56CC:
	mov      r2, #0                   ; 020A56CC 0020a0e3
	b        .loc_020A56E4            ; 020A56D0 030000ea
.loc_020A56D4:
	ldr      r1, [r6, #4]             ; 020A56D4 041096e5
	cmp      sb, r1                   ; 020A56D8 010059e1
	addeq    sp, sp, #0x40            ; 020A56DC 40d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A56E0 f087bd08
.loc_020A56E4:
	cmp      r8, #0                   ; 020A56E4 000058e3
	bne      .loc_020A5778            ; 020A56E8 2200001a
	; ptr 0x02121F30
	ldr      r0, [pc, #0x10c]         ; 020A56EC 0c019fe5
	cmp      r2, #0                   ; 020A56F0 000052e3
	ldr      r1, [r0, sl, lsl #2]     ; 020A56F4 0a1190e7
	asr      r0, r1, #1               ; 020A56F8 c100a0e1
	add      r0, r1, r0, lsr #30      ; 020A56FC 200f81e0
	asr      r0, r0, #2               ; 020A5700 4001a0e1
	add      r0, r0, #1               ; 020A5704 010080e2
	lsl      r5, r0, #2               ; 020A5708 0051a0e1
	bne      .loc_020A5734            ; 020A570C 0800001a
	ldr      r0, [pc, #0xe4]          ; 020A5710 e4009fe5
	mov      r1, r5                   ; 020A5714 0510a0e1
	ldr      r0, [r0]                 ; 020A5718 000090e5
	mov      r2, #4                   ; 020A571C 0420a0e3
	bl       HeapAlloc                ; 020A5720 e90bfeeb
	movs     r4, r0                   ; 020A5724 0040b0e1
	beq      .loc_020A5730            ; 020A5728 0000000a
	bl       AllocCountInc            ; 020A572C 7952ffeb
.loc_020A5730:
	str      r4, [r6, #8]             ; 020A5730 084086e5
.loc_020A5734:
	; ptr 0x02153694
	ldr      r0, [pc, #0xc8]          ; 020A5734 c8009fe5
	add      r4, sp, #0               ; 020A5738 00408de2
	ldr      r3, [r0, sl, lsl #2]     ; 020A573C 0a3190e7
	; string "%s%s"
	ldr      r1, [pc, #0xc0]          ; 020A5740 c0109fe5
	; string "/MSG/"
	ldr      r2, [pc, #0xc0]          ; 020A5744 c0209fe5
	mov      r0, r4                   ; 020A5748 0400a0e1
	bl       Sprintf                  ; 020A574C 16e4fdeb
	ldr      r2, [r6, #8]             ; 020A5750 082096e5
	mov      r0, r4                   ; 020A5754 0400a0e1
	mov      r1, sb                   ; 020A5758 0910a0e1
	mov      r3, r5                   ; 020A575C 0530a0e1
	bl       FsReadFileRange          ; 020A5760 cf92ffeb
	cmp      r0, #0                   ; 020A5764 000050e3
	bne      .loc_020A57DC            ; 020A5768 1b00001a
	add      sp, sp, #0x40            ; 020A576C 40d08de2
	mvn      r0, #0                   ; 020A5770 0000e0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A5774 f087bde8
.loc_020A5778:
	ldr      r5, [r6, #8]             ; 020A5778 085096e5
	cmp      r5, #0                   ; 020A577C 000055e3
	beq      .loc_020A57A0            ; 020A5780 0600000a
	beq      .loc_020A578C            ; 020A5784 0000000a
	bl       AllocCountDec            ; 020A5788 6852ffeb
.loc_020A578C:
	ldr      r0, [pc, #0x68]          ; 020A578C 68009fe5
	mov      r1, r5                   ; 020A5790 0510a0e1
	ldr      r0, [r0]                 ; 020A5794 000090e5
	bl       HeapFree                 ; 020A5798 d70bfeeb
	str      r4, [r6, #8]             ; 020A579C 084086e5
.loc_020A57A0:
	; ptr 0x02153694
	ldr      r0, [pc, #0x5c]          ; 020A57A0 5c009fe5
	add      r4, sp, #0               ; 020A57A4 00408de2
	ldr      r3, [r0, sl, lsl #2]     ; 020A57A8 0a3190e7
	; string "%s%s"
	ldr      r1, [pc, #0x5c]          ; 020A57AC 5c109fe5
	; string "/MSG/"
	ldr      r2, [pc, #0x5c]          ; 020A57B0 5c209fe5
	mov      r0, r4                   ; 020A57B4 0400a0e1
	bl       Sprintf                  ; 020A57B8 fbe3fdeb
	mov      r0, r4                   ; 020A57BC 0400a0e1
	mov      r1, sb                   ; 020A57C0 0910a0e1
	bl       FsLoadFile               ; 020A57C4 7992ffeb
	cmp      r0, #0                   ; 020A57C8 000050e3
	addeq    sp, sp, #0x40            ; 020A57CC 40d08d02
	mvneq    r0, #0                   ; 020A57D0 0000e003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A57D4 f087bd08
	str      r0, [r6, #8]             ; 020A57D8 080086e5
.loc_020A57DC:
	str      sl, [r6]                 ; 020A57DC 00a086e5
	str      sb, [r6, #4]             ; 020A57E0 049086e5
	mov      r0, #1                   ; 020A57E4 0100a0e3
	str      r0, [r6, #0x14]          ; 020A57E8 140086e5
	mov      r0, #0                   ; 020A57EC 0000a0e3
	add      sp, sp, #0x40            ; 020A57F0 40d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020A57F4 f087bde8
	.word    0x02232B44          ; 020A57F8
	.word    0x02173614          ; 020A57FC
	.word    0x02121F30          ; 020A5800
	.word    0x02153694          ; 020A5804
	; ptr to string "%s%s"
	.word    0x021536AC          ; 020A5808
	; ptr to string "/MSG/"
	.word    0x021536B4          ; 020A580C
	; ptr to string "%s%s"
	.word    0x021536BC          ; 020A5810
	; ptr to string "/MSG/"
	.word    0x021536C4          ; 020A5814


MsgFreeSlot::
; Uses multiply instructions
; arm at 0x020A5818, 0x54 bytes
; calls: AllocCountDec, HeapFree
; called from 31 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A5818 38402de9
	ldr      r2, [pc, #0x40]          ; 020A581C 40209fe5
	mov      r1, #0x18                ; 020A5820 1810a0e3
	mla      r4, r0, r1, r2           ; 020A5824 902124e0
	ldr      r5, [r4, #8]             ; 020A5828 085094e5
	cmp      r5, #0                   ; 020A582C 000055e3
	beq      .loc_020A5854            ; 020A5830 0700000a
	beq      .loc_020A583C            ; 020A5834 0000000a
	bl       AllocCountDec            ; 020A5838 3c52ffeb
.loc_020A583C:
	ldr      r0, [pc, #0x24]          ; 020A583C 24009fe5
	mov      r1, r5                   ; 020A5840 0510a0e1
	ldr      r0, [r0]                 ; 020A5844 000090e5
	bl       HeapFree                 ; 020A5848 ab0bfeeb
	mov      r0, #0                   ; 020A584C 0000a0e3
	str      r0, [r4, #8]             ; 020A5850 080084e5
.loc_020A5854:
	mov      r0, #0                   ; 020A5854 0000a0e3
	str      r0, [r4, #0x14]          ; 020A5858 140084e5
	str      r0, [r4, #0xc]           ; 020A585C 0c0084e5
	pop      {r3, r4, r5, pc}         ; 020A5860 3880bde8
	.word    0x02232B44          ; 020A5864
	.word    0x02173614          ; 020A5868


MsgGetString::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020A586C, 0x34 bytes
; called from 47 known site(s)
	.arm
	ldr      r3, [pc, #0x28]          ; 020A586C 28309fe5
	mov      r2, #0x18                ; 020A5870 1820a0e3
	mla      r3, r0, r2, r3           ; 020A5874 903223e0
	ldr      r0, [r3, #0x14]          ; 020A5878 140093e5
	cmp      r0, #0                   ; 020A587C 000050e3
	ldrne    r2, [r3, #8]             ; 020A5880 08209315
	moveq    r0, #0                   ; 020A5884 0000a003
	addne    r0, r2, r1, lsl #2       ; 020A5888 01018210
	ldrne    r0, [r0, #8]             ; 020A588C 08009015
	strne    r1, [r3, #0x10]          ; 020A5890 10108315
	addne    r0, r2, r0               ; 020A5894 00008210
	bx       lr                       ; 020A5898 1eff2fe1
	.word    0x02232B44          ; 020A589C


MsgGetStringPaged::
; Uses multiply instructions
; arm at 0x020A58A0, 0x7C bytes, class: format
; calls: DivmodU32, MsgLoadPack
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A58A0 f0412de9
	ldr      r2, [pc, #0x6c]          ; 020A58A4 6c209fe5
	mov      r5, r0                   ; 020A58A8 0050a0e1
	mov      r0, #0x18                ; 020A58AC 1800a0e3
	mla      r6, r5, r0, r2           ; 020A58B0 952026e0
	ldr      r8, [r6, #0xc]           ; 020A58B4 0c8096e5
	mov      r4, r1                   ; 020A58B8 0140a0e1
	cmp      r8, #0                   ; 020A58BC 000058e3
	moveq    r8, r4                   ; 020A58C0 0480a001
	moveq    r7, #0                   ; 020A58C4 0070a003
	beq      .loc_020A58EC            ; 020A58C8 0700000a
	mov      r0, r4                   ; 020A58CC 0400a0e1
	mov      r1, r8                   ; 020A58D0 0810a0e1
	bl       DivmodU32                ; 020A58D4 26fafdeb
	mov      r7, r0                   ; 020A58D8 0070a0e1
	mov      r0, r4                   ; 020A58DC 0400a0e1
	mov      r1, r8                   ; 020A58E0 0810a0e1
	bl       DivmodU32                ; 020A58E4 22fafdeb
	mov      r8, r1                   ; 020A58E8 0180a0e1
.loc_020A58EC:
	ldr      r1, [r6]                 ; 020A58EC 001096e5
	mov      r0, r5                   ; 020A58F0 0500a0e1
	mov      r2, r7                   ; 020A58F4 0720a0e1
	mov      r3, #0                   ; 020A58F8 0030a0e3
	bl       MsgLoadPack              ; 020A58FC 55ffffeb
	ldr      r1, [r6, #8]             ; 020A5900 081096e5
	add      r0, r1, r8, lsl #2       ; 020A5904 080181e0
	ldr      r0, [r0, #8]             ; 020A5908 080090e5
	str      r4, [r6, #0x10]          ; 020A590C 104086e5
	add      r0, r1, r0               ; 020A5910 000081e0
	pop      {r4, r5, r6, r7, r8, pc} ; 020A5914 f081bde8
	.word    0x02232B44          ; 020A5918


MsgSetPageSize::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020A591C, 0x18 bytes
; called from 4 known site(s)
	.arm
	ldr      r3, [pc, #0xc]           ; 020A591C 0c309fe5
	mov      r2, #0x18                ; 020A5920 1820a0e3
	mla      r2, r0, r2, r3           ; 020A5924 903222e0
	str      r1, [r2, #0xc]           ; 020A5928 0c1082e5
	bx       lr                       ; 020A592C 1eff2fe1
	.word    0x02232B44          ; 020A5930


Sub_020A5934::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020A5934, 0x1C bytes
; called from 4 known site(s)
	.arm
	cmp      r0, #8                   ; 020A5934 080050e3
	ldrlo    r2, [pc, #0xc]           ; 020A5938 0c209f35
	movhs    r0, #0                   ; 020A593C 0000a023
	movlo    r1, #0x18                ; 020A5940 1810a033
	mlalo    r0, r1, r0, r2           ; 020A5944 91202030
	bx       lr                       ; 020A5948 1eff2fe1
	.word    0x02232B44          ; 020A594C


Memcpy_020A5950::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020A5950, 0x78 bytes, class: memcpy
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A5950 38402de9
	mov      r4, #0                   ; 020A5954 0040a0e3
	sub      r2, r4, #1               ; 020A5958 012044e2
	cmp      r1, r2                   ; 020A595C 020051e1
	ldr      ip, [pc, #0x5c]          ; 020A5960 5cc09fe5
	moveq    r4, #1                   ; 020A5964 0140a003
	mov      r5, #0                   ; 020A5968 0050a0e3
	mov      r2, #0x18                ; 020A596C 1820a0e3
.loc_020A5970:
	mla      lr, r5, r2, ip           ; 020A5970 95c22ee0
	ldr      r3, [lr, #0x14]          ; 020A5974 14309ee5
	cmp      r3, #0                   ; 020A5978 000053e3
	beq      .loc_020A59B0            ; 020A597C 0b00000a
	ldr      r3, [lr]                 ; 020A5980 00309ee5
	cmp      r0, r3                   ; 020A5984 030050e1
	bne      .loc_020A59B0            ; 020A5988 0800001a
	cmp      r4, #0                   ; 020A598C 000054e3
	bne      .loc_020A59A8            ; 020A5990 0400001a
	ldr      r3, [lr, #4]             ; 020A5994 04309ee5
	cmp      r1, r3                   ; 020A5998 030051e1
	bne      .loc_020A59B0            ; 020A599C 0300001a
	mov      r0, r5                   ; 020A59A0 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020A59A4 3880bde8
.loc_020A59A8:
	mov      r0, r5                   ; 020A59A8 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020A59AC 3880bde8
.loc_020A59B0:
	add      r5, r5, #1               ; 020A59B0 015085e2
	cmp      r5, #8                   ; 020A59B4 080055e3
	blt      .loc_020A5970            ; 020A59B8 ecffffba
	mvn      r0, #0                   ; 020A59BC 0000e0e3
	pop      {r3, r4, r5, pc}         ; 020A59C0 3880bde8
	.word    0x02232B44          ; 020A59C4


MsgAllocSlot::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020A59C8, 0x48 bytes, class: strlen
; called from 46 known site(s)
	.arm
	ldr      r3, [pc, #0x3c]          ; 020A59C8 3c309fe5
	mov      r0, #0                   ; 020A59CC 0000a0e3
	mov      r1, #0x18                ; 020A59D0 1810a0e3
.loc_020A59D4:
	smlabb   ip, r0, r1, r3           ; 020A59D4 80310ce1
	ldr      r2, [ip, #0x14]          ; 020A59D8 14209ce5
	cmp      r2, #0                   ; 020A59DC 000052e3
	bne      .loc_020A59F0            ; 020A59E0 0200001a
	ldr      r2, [ip, #8]             ; 020A59E4 08209ce5
	cmp      r2, #0                   ; 020A59E8 000052e3
	bxeq     lr                       ; 020A59EC 1eff2f01
.loc_020A59F0:
	add      r0, r0, #1               ; 020A59F0 010080e2
	lsl      r0, r0, #0x10            ; 020A59F4 0008a0e1
	asr      r0, r0, #0x10            ; 020A59F8 4008a0e1
	cmp      r0, #8                   ; 020A59FC 080050e3
	blt      .loc_020A59D4            ; 020A5A00 f3ffffba
	mvn      r0, #0                   ; 020A5A04 0000e0e3
	bx       lr                       ; 020A5A08 1eff2fe1
	.word    0x02232B44          ; 020A5A0C


CacheMpu_020A5A10::
; General logic (not yet identified)
; arm at 0x020A5A10, 0x74 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020A5B2C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020A5A10 f8412de9
	sub      sp, sp, #4               ; 020A5A14 04d04de2
	ldr      r4, [pc, #0x58]          ; 020A5A18 58409fe5
	mov      r8, r0                   ; 020A5A1C 0080a0e1
	ldr      r0, [r4]                 ; 020A5A20 000094e5
	mov      r7, r1                   ; 020A5A24 0170a0e1
	cmp      r0, #0                   ; 020A5A28 000050e3
	mov      r6, r2                   ; 020A5A2C 0260a0e1
	mov      r5, r3                   ; 020A5A30 0350a0e1
	addne    sp, sp, #4               ; 020A5A34 04d08d12
	movne    r0, #0                   ; 020A5A38 0000a013
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 020A5A3C f881bd18
	; func pointer
	ldr      r0, [pc, #0x34]          ; 020A5A40 34009fe5
	; func pointer
	ldr      r1, [pc, #0x34]          ; 020A5A44 34109fe5
	mov      r2, #0x200               ; 020A5A48 022ca0e3
	bl       CacheMpu_02079040        ; 020A5A4C 7b4dffeb
	ldr      r2, [r0, #0x14]          ; 020A5A50 142090e5
	mov      r1, r8                   ; 020A5A54 0810a0e1
	str      r2, [r4]                 ; 020A5A58 002084e5
	mov      r2, r7                   ; 020A5A5C 0720a0e1
	mov      r3, r6                   ; 020A5A60 0630a0e1
	str      r5, [sp]                 ; 020A5A64 00508de5
	bl       Sub_020A5B2C             ; 020A5A68 2f0000eb
	mov      r0, #1                   ; 020A5A6C 0100a0e3
	add      sp, sp, #4               ; 020A5A70 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020A5A74 f881bde8
	.word    0x02232C04          ; 020A5A78
	; func pointer -> Sub_020A5AFC
	.word    0x020A5AFC          ; 020A5A7C
	; func pointer -> Sub_020A5B0C
	.word    0x020A5B0C          ; 020A5A80


Sub_020A5A84::
; General logic (not yet identified)
; arm at 0x020A5A84, 0x5C bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A5A84 38402de9
	ldr      r2, [pc, #0x4c]          ; 020A5A88 4c209fe5
	mov      r5, r0                   ; 020A5A8C 0050a0e1
	ldr      r0, [r2]                 ; 020A5A90 000092e5
	mov      r4, r1                   ; 020A5A94 0140a0e1
	cmp      r0, #0                   ; 020A5A98 000050e3
	moveq    r0, #0                   ; 020A5A9C 0000a003
	popeq    {r3, r4, r5, pc}         ; 020A5AA0 3880bd08
	bl       TaskFindById             ; 020A5AA4 ac4dffeb
	cmp      r0, #0                   ; 020A5AA8 000050e3
	moveq    r0, #0                   ; 020A5AAC 0000a003
	popeq    {r3, r4, r5, pc}         ; 020A5AB0 3880bd08
	cmp      r5, #0                   ; 020A5AB4 000055e3
	ldrne    r1, [r0, #0x3c]          ; 020A5AB8 3c109015
	asrne    r1, r1, #0xc             ; 020A5ABC 4116a011
	strhne   r1, [r5]                 ; 020A5AC0 b010c511
	cmp      r4, #0                   ; 020A5AC4 000054e3
	ldrne    r0, [r0, #0x40]          ; 020A5AC8 40009015
	asrne    r0, r0, #0xc             ; 020A5ACC 4006a011
	strhne   r0, [r4]                 ; 020A5AD0 b000c411
	mov      r0, #1                   ; 020A5AD4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020A5AD8 3880bde8
	.word    0x02232C04          ; 020A5ADC


Sub_020A5AE0::
; Leaf function (calls nothing)
; arm at 0x020A5AE0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020A5AE0 10009fe5
	ldr      r0, [r0]                 ; 020A5AE4 000090e5
	cmp      r0, #0                   ; 020A5AE8 000050e3
	moveq    r0, #1                   ; 020A5AEC 0100a003
	movne    r0, #0                   ; 020A5AF0 0000a013
	bx       lr                       ; 020A5AF4 1eff2fe1
	.word    0x02232C04          ; 020A5AF8


Sub_020A5AFC::
; General logic (not yet identified)
; arm at 0x020A5AFC, 0x10 bytes
; calls: TaskGetCurrent, Sub_020A5C00
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A5AFC 08402de9
	bl       TaskGetCurrent           ; 020A5B00 8e4dffeb
	bl       Sub_020A5C00             ; 020A5B04 3d0000eb
	pop      {r3, pc}                 ; 020A5B08 0880bde8


Sub_020A5B0C::
; General logic (not yet identified)
; arm at 0x020A5B0C, 0x20 bytes
; calls: TaskGetCurrent, Sub_020A5ED0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020A5B0C 08402de9
	bl       TaskGetCurrent           ; 020A5B10 8a4dffeb
	bl       Sub_020A5ED0             ; 020A5B14 ed0000eb
	ldr      r0, [pc, #8]             ; 020A5B18 08009fe5
	mov      r1, #0                   ; 020A5B1C 0010a0e3
	str      r1, [r0]                 ; 020A5B20 001080e5
	pop      {r3, pc}                 ; 020A5B24 0880bde8
	.word    0x02232C04          ; 020A5B28


Sub_020A5B2C::
; General logic (not yet identified)
; arm at 0x020A5B2C, 0xD4 bytes
; calls: TouchGetX, TouchGetY, ObjCreate, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A5B2C f8402de9
	sub      sp, sp, #0x28            ; 020A5B30 28d04de2
	ldrsh    r5, [sp, #0x40]          ; 020A5B34 f054dde1
	lsl      ip, r3, #0xc             ; 020A5B38 03c6a0e1
	mov      r4, #0                   ; 020A5B3C 0040a0e3
	mov      r7, r0                   ; 020A5B40 0070a0e1
	lsl      r3, r5, #0xc             ; 020A5B44 0536a0e1
	sub      r0, r4, #1               ; 020A5B48 010044e2
	mov      r6, r1                   ; 020A5B4C 0160a0e1
	mov      r5, r2                   ; 020A5B50 0250a0e1
	str      r4, [r7, #0x1c]          ; 020A5B54 1c4087e5
	str      ip, [r7, #0x44]          ; 020A5B58 44c087e5
	str      r3, [r7, #0x48]          ; 020A5B5C 483087e5
	str      r0, [r7, #0x20]          ; 020A5B60 200087e5
	bl       TouchGetX                ; 020A5B64 1156ffeb
	lsl      r0, r0, #0xc             ; 020A5B68 0006a0e1
	str      r0, [r7, #0x2c]          ; 020A5B6C 2c0087e5
	bl       TouchGetY                ; 020A5B70 1256ffeb
	lsl      r2, r0, #0xc             ; 020A5B74 0026a0e1
	ldr      r1, [r7, #0x2c]          ; 020A5B78 2c1097e5
	cmp      r6, #0                   ; 020A5B7C 000056e3
	mov      r6, #0                   ; 020A5B80 0060a0e3
	ldr      r0, [pc, #0x70]          ; 020A5B84 70009fe5
	str      r2, [r7, #0x30]          ; 020A5B88 302087e5
	str      r1, [r7, #0x34]          ; 020A5B8C 341087e5
	str      r2, [r7, #0x38]          ; 020A5B90 382087e5
	str      r0, [sp, #4]             ; 020A5B94 04008de5
	str      r2, [sp, #0xc]           ; 020A5B98 0c208de5
	strb     r4, [sp, #0x1c]          ; 020A5B9C 1c40cde5
	strb     r4, [sp, #0x1d]          ; 020A5BA0 1d40cde5
	movne    r4, #1                   ; 020A5BA4 0140a013
	str      r1, [sp, #8]             ; 020A5BA8 08108de5
	add      ip, sp, #4               ; 020A5BAC 04c08de2
	mov      r1, r4                   ; 020A5BB0 0410a0e1
	mov      r2, r5                   ; 020A5BB4 0520a0e1
	mov      r3, r6                   ; 020A5BB8 0630a0e1
	mov      r0, #0xf                 ; 020A5BBC 0f00a0e3
	str      ip, [sp]                 ; 020A5BC0 00c08de5
	bl       ObjCreate                ; 020A5BC4 787bffeb
	mov      r4, #1                   ; 020A5BC8 0140a0e3
	str      r0, [r7, #0x20]          ; 020A5BCC 200087e5
	mov      r0, r4                   ; 020A5BD0 0400a0e1
	str      r6, [r7, #0x1c]          ; 020A5BD4 1c6087e5
	bl       SoundEffectPlay          ; 020A5BD8 7d99ffeb
	str      r6, [r7, #0x28]          ; 020A5BDC 286087e5
	bl       TouchGetX                ; 020A5BE0 f255ffeb
	str      r0, [r7, #0x4c]          ; 020A5BE4 4c0087e5
	bl       TouchGetY                ; 020A5BE8 f455ffeb
	str      r0, [r7, #0x50]          ; 020A5BEC 500087e5
	mov      r0, r4                   ; 020A5BF0 0400a0e1
	add      sp, sp, #0x28            ; 020A5BF4 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020A5BF8 f880bde8
	.word    0x00020061          ; 020A5BFC


Sub_020A5C00::
; Uses multiply instructions
; arm at 0x020A5C00, 0x2D0 bytes
; calls: TouchGetFlag, SoundEffectPlay, TouchGetX, Math_020011E8, TouchGetY, ObjSetPosition, SoundEffectStop, TaskDelete ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A5C00 38402de9
	mov      r4, r0                   ; 020A5C04 0040a0e1
	ldr      r1, [r4, #0x1c]          ; 020A5C08 1c1094e5
	cmp      r1, #0                   ; 020A5C0C 000051e3
	bne      .loc_020A5D30            ; 020A5C10 4600001a
	bl       TouchGetFlag             ; 020A5C14 d155ffeb
	cmp      r0, #0                   ; 020A5C18 000050e3
	bne      .loc_020A5C3C            ; 020A5C1C 0600001a
	mov      r2, #0x10                ; 020A5C20 1020a0e3
	mov      r1, #0x64                ; 020A5C24 6410a0e3
	mov      r0, #9                   ; 020A5C28 0900a0e3
	str      r2, [r4, #0x24]          ; 020A5C2C 242084e5
	str      r1, [r4, #0x1c]          ; 020A5C30 1c1084e5
	bl       SoundEffectPlay          ; 020A5C34 6699ffeb
	b        .loc_020A5E98            ; 020A5C38 960000ea
.loc_020A5C3C:
	bl       TouchGetX                ; 020A5C3C db55ffeb
	ldr      r2, [r4, #0x34]          ; 020A5C40 342094e5
	mov      r5, #0x2000              ; 020A5C44 025aa0e3
	mov      r1, r5                   ; 020A5C48 0510a0e1
	add      r0, r2, r0, lsl #12      ; 020A5C4C 000682e0
	bl       Math_020011E8            ; 020A5C50 646dfdeb
	sub      r1, r5, #0x3000          ; 020A5C54 031a45e2
	and      r0, r0, r1               ; 020A5C58 010000e0
	str      r0, [r4, #0x34]          ; 020A5C5C 340084e5
	bl       TouchGetY                ; 020A5C60 d655ffeb
	ldr      r2, [r4, #0x38]          ; 020A5C64 382094e5
	mov      r1, r5                   ; 020A5C68 0510a0e1
	add      r0, r2, r0, lsl #12      ; 020A5C6C 000682e0
	bl       Math_020011E8            ; 020A5C70 5c6dfdeb
	sub      r1, r5, #0x3000          ; 020A5C74 031a45e2
	and      r5, r0, r1               ; 020A5C78 015000e0
	str      r5, [r4, #0x38]          ; 020A5C7C 385084e5
	ldr      r2, [r4, #0x44]          ; 020A5C80 442094e5
	ldr      r1, [r4, #0x2c]          ; 020A5C84 2c1094e5
	ldr      r0, [r4, #0x34]          ; 020A5C88 340094e5
	add      r1, r2, r1               ; 020A5C8C 011082e0
	sub      r1, r1, r0               ; 020A5C90 001041e0
	str      r1, [r4, #0x3c]          ; 020A5C94 3c1084e5
	asr      r1, r0, #0xc             ; 020A5C98 4016a0e1
	ldr      r3, [r4, #0x48]          ; 020A5C9C 483094e5
	ldr      r2, [r4, #0x30]          ; 020A5CA0 302094e5
	ldr      r0, [r4, #0x20]          ; 020A5CA4 200094e5
	add      r2, r3, r2               ; 020A5CA8 022083e0
	sub      r2, r2, r5               ; 020A5CAC 052042e0
	str      r2, [r4, #0x40]          ; 020A5CB0 402084e5
	asr      r2, r5, #0xc             ; 020A5CB4 4526a0e1
	bl       ObjSetPosition           ; 020A5CB8 697cffeb
	bl       TouchGetX                ; 020A5CBC bb55ffeb
	ldr      r1, [r4, #0x4c]          ; 020A5CC0 4c1094e5
	sub      r5, r0, r1               ; 020A5CC4 015040e0
	bl       TouchGetY                ; 020A5CC8 bc55ffeb
	ldr      r1, [r4, #0x50]          ; 020A5CCC 501094e5
	sub      r1, r0, r1               ; 020A5CD0 011040e0
	mul      r0, r1, r1               ; 020A5CD4 910100e0
	mla      r1, r5, r5, r0           ; 020A5CD8 950521e0
	cmp      r1, #0                   ; 020A5CDC 000051e3
	ble      .loc_020A5CEC            ; 020A5CE0 010000da
	cmp      r1, #4                   ; 020A5CE4 040051e3
	movlt    r1, #4                   ; 020A5CE8 0410a0b3
.loc_020A5CEC:
	ldr      r0, [r4, #0x28]          ; 020A5CEC 280094e5
	add      r0, r0, r1               ; 020A5CF0 010080e0
	str      r0, [r4, #0x28]          ; 020A5CF4 280084e5
	cmp      r0, #0x80                ; 020A5CF8 800050e3
	ble      .loc_020A5D1C            ; 020A5CFC 060000da
	mov      r5, #2                   ; 020A5D00 0250a0e3
	mov      r0, r5                   ; 020A5D04 0500a0e1
	bl       SoundEffectStop          ; 020A5D08 7399ffeb
	mov      r0, r5                   ; 020A5D0C 0500a0e1
	bl       SoundEffectPlay          ; 020A5D10 2f99ffeb
	mov      r0, #0                   ; 020A5D14 0000a0e3
	str      r0, [r4, #0x28]          ; 020A5D18 280084e5
.loc_020A5D1C:
	bl       TouchGetX                ; 020A5D1C a355ffeb
	str      r0, [r4, #0x4c]          ; 020A5D20 4c0084e5
	bl       TouchGetY                ; 020A5D24 a555ffeb
	str      r0, [r4, #0x50]          ; 020A5D28 500084e5
	b        .loc_020A5E98            ; 020A5D2C 590000ea
.loc_020A5D30:
	cmp      r1, #0x64                ; 020A5D30 640051e3
	bne      .loc_020A5E74            ; 020A5D34 4e00001a
	mvn      r1, #0x7f                ; 020A5D38 7f10e0e3
	ldr      r0, [r4, #0x20]          ; 020A5D3C 200094e5
	add      r2, r1, #0x20            ; 020A5D40 202081e2
	bl       ObjSetPosition           ; 020A5D44 467cffeb
	ldr      ip, [r4, #0x44]          ; 020A5D48 44c094e5
	ldr      r5, [r4, #0x3c]          ; 020A5D4C 3c5094e5
	ldr      r0, [pc, #0x174]         ; 020A5D50 74019fe5
	sub      lr, r5, ip               ; 020A5D54 0ce045e0
	cmp      lr, #0                   ; 020A5D58 00005ee3
	rsble    lr, lr, #0               ; 020A5D5C 00e06ed2
	umull    r3, r2, lr, r0           ; 020A5D60 9e3082e0
	asr      r1, lr, #0x1f            ; 020A5D64 ce1fa0e1
	mla      r2, r1, r0, r2           ; 020A5D68 912022e0
	adds     r3, r3, #0x800           ; 020A5D6C 023b93e2
	adc      r0, r2, #0               ; 020A5D70 0000a2e2
	lsr      r1, r3, #0xc             ; 020A5D74 2316a0e1
	orr      r1, r1, r0, lsl #20      ; 020A5D78 001a81e1
	mov      r0, #0x800               ; 020A5D7C 020ba0e3
	cmp      r1, #0x800               ; 020A5D80 020b51e3
	movle    r1, r0                   ; 020A5D84 0010a0d1
	sub      r0, ip, r5               ; 020A5D88 05004ce0
	cmp      r0, #0                   ; 020A5D8C 000050e3
	ble      .loc_020A5DA4            ; 020A5D90 030000da
	add      r1, r1, r5               ; 020A5D94 051081e0
	cmp      r1, ip                   ; 020A5D98 0c0051e1
	movge    r1, ip                   ; 020A5D9C 0c10a0a1
	b        .loc_020A5DBC            ; 020A5DA0 050000ea
.loc_020A5DA4:
	bge      .loc_020A5DB8            ; 020A5DA4 030000aa
	sub      r1, r5, r1               ; 020A5DA8 011045e0
	cmp      r1, ip                   ; 020A5DAC 0c0051e1
	movle    r1, ip                   ; 020A5DB0 0c10a0d1
	b        .loc_020A5DBC            ; 020A5DB4 000000ea
.loc_020A5DB8:
	mov      r1, ip                   ; 020A5DB8 0c10a0e1
.loc_020A5DBC:
	ldr      ip, [r4, #0x48]          ; 020A5DBC 48c094e5
	ldr      r5, [r4, #0x40]          ; 020A5DC0 405094e5
	ldr      r0, [pc, #0x100]         ; 020A5DC4 00019fe5
	sub      lr, r5, ip               ; 020A5DC8 0ce045e0
	cmp      lr, #0                   ; 020A5DCC 00005ee3
	rsble    lr, lr, #0               ; 020A5DD0 00e06ed2
	umull    r3, r2, lr, r0           ; 020A5DD4 9e3082e0
	str      r1, [r4, #0x3c]          ; 020A5DD8 3c1084e5
	asr      r1, lr, #0x1f            ; 020A5DDC ce1fa0e1
	adds     r3, r3, #0x800           ; 020A5DE0 023b93e2
	mla      r2, r1, r0, r2           ; 020A5DE4 912022e0
	adc      r0, r2, #0               ; 020A5DE8 0000a2e2
	lsr      r3, r3, #0xc             ; 020A5DEC 2336a0e1
	orr      r3, r3, r0, lsl #20      ; 020A5DF0 003a83e1
	mov      r0, #0x800               ; 020A5DF4 020ba0e3
	cmp      r3, #0x800               ; 020A5DF8 020b53e3
	movle    r3, r0                   ; 020A5DFC 0030a0d1
	sub      r0, ip, r5               ; 020A5E00 05004ce0
	cmp      r0, #0                   ; 020A5E04 000050e3
	ble      .loc_020A5E1C            ; 020A5E08 030000da
	add      r3, r3, r5               ; 020A5E0C 053083e0
	cmp      r3, ip                   ; 020A5E10 0c0053e1
	movge    r3, ip                   ; 020A5E14 0c30a0a1
	b        .loc_020A5E34            ; 020A5E18 050000ea
.loc_020A5E1C:
	bge      .loc_020A5E30            ; 020A5E1C 030000aa
	sub      r3, r5, r3               ; 020A5E20 033045e0
	cmp      r3, ip                   ; 020A5E24 0c0053e1
	movle    r3, ip                   ; 020A5E28 0c30a0d1
	b        .loc_020A5E34            ; 020A5E2C 000000ea
.loc_020A5E30:
	mov      r3, ip                   ; 020A5E30 0c30a0e1
.loc_020A5E34:
	ldr      r1, [r4, #0x3c]          ; 020A5E34 3c1094e5
	ldr      r0, [r4, #0x44]          ; 020A5E38 440094e5
	ldr      r2, [r4, #0x24]          ; 020A5E3C 242094e5
	cmp      r1, r0                   ; 020A5E40 000051e1
	ldreq    r0, [r4, #0x48]          ; 020A5E44 48009405
	sub      r2, r2, #1               ; 020A5E48 012042e2
	str      r3, [r4, #0x40]          ; 020A5E4C 403084e5
	str      r2, [r4, #0x24]          ; 020A5E50 242084e5
	cmpeq    r3, r0                   ; 020A5E54 00005301
	bne      .loc_020A5E98            ; 020A5E58 0e00001a
	cmp      r2, #2                   ; 020A5E5C 020052e3
	movlt    r0, #2                   ; 020A5E60 0200a0b3
	strlt    r0, [r4, #0x24]          ; 020A5E64 240084b5
	mov      r0, #0xc8                ; 020A5E68 c800a0e3
	str      r0, [r4, #0x1c]          ; 020A5E6C 1c0084e5
	b        .loc_020A5E98            ; 020A5E70 080000ea
.loc_020A5E74:
	cmp      r1, #0xc8                ; 020A5E74 c80051e3
	bne      .loc_020A5E98            ; 020A5E78 0600001a
	ldr      r1, [r4, #0x24]          ; 020A5E7C 241094e5
	subs     r1, r1, #1               ; 020A5E80 011051e2
	str      r1, [r4, #0x24]          ; 020A5E84 241084e5
	bpl      .loc_020A5E98            ; 020A5E88 0200005a
	bl       TaskDelete               ; 020A5E8C a14cffeb
	mov      r0, #1                   ; 020A5E90 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020A5E94 3880bde8
.loc_020A5E98:
	ldr      r0, [r4, #0x20]          ; 020A5E98 200094e5
	bl       ObjGetAnim               ; 020A5E9C 297cffeb
	cmp      r0, #0                   ; 020A5EA0 000050e3
	bne      .loc_020A5EC4            ; 020A5EA4 0600001a
	ldr      r0, [r4, #0x20]          ; 020A5EA8 200094e5
	bl       ObjGetFlags              ; 020A5EAC 897cffeb
	tst      r0, #0x40                ; 020A5EB0 400010e3
	beq      .loc_020A5EC4            ; 020A5EB4 0200000a
	ldr      r0, [r4, #0x20]          ; 020A5EB8 200094e5
	mov      r1, #1                   ; 020A5EBC 0110a0e3
	bl       ObjSetAnim               ; 020A5EC0 0e7cffeb
.loc_020A5EC4:
	mov      r0, #1                   ; 020A5EC4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020A5EC8 3880bde8
	.word    0x00000333          ; 020A5ECC


Sub_020A5ED0::
; General logic (not yet identified)
; arm at 0x020A5ED0, 0x28 bytes
; calls: ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A5ED0 38402de9
	mov      r5, r0                   ; 020A5ED4 0050a0e1
	ldr      r0, [r5, #0x20]          ; 020A5ED8 200095e5
	mvn      r4, #0                   ; 020A5EDC 0040e0e3
	cmp      r0, r4                   ; 020A5EE0 040050e1
	beq      .loc_020A5EF0            ; 020A5EE4 0100000a
	bl       ObjDestroy               ; 020A5EE8 ad7bffeb
	str      r4, [r5, #0x20]          ; 020A5EEC 204085e5
.loc_020A5EF0:
	mov      r0, #1                   ; 020A5EF0 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020A5EF4 3880bde8


Sub_020A5EF8::
; Leaf function (calls nothing)
; arm at 0x020A5EF8, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 020A5EF8 0c009fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020A5EFC 0cc09fe5
	mov      r1, #0                   ; 020A5F00 0010a0e3
	mov      r2, #0x60                ; 020A5F04 6020a0e3
	bx       ip                       ; 020A5F08 1cff2fe1
	.word    0x02232C08          ; 020A5F0C
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 020A5F10


Sub_020A5F14::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020A5F14, 0x78 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020A5F14 08402de9
	ldr      lr, [pc, #0x68]          ; 020A5F18 68e09fe5
	mov      ip, #0x30                ; 020A5F1C 30c0a0e3
	mla      lr, r0, ip, lr           ; 020A5F20 90ec2ee0
	ldr      ip, [lr, #4]             ; 020A5F24 04c09ee5
	tst      ip, #1                   ; 020A5F28 01001ce3
	movne    r0, #0                   ; 020A5F2C 0000a013
	popne    {r3, pc}                 ; 020A5F30 0880bd18
	str      r0, [lr]                 ; 020A5F34 00008ee5
	lsl      r0, r2, #0xc             ; 020A5F38 0206a0e1
	str      r0, [lr, #0x10]          ; 020A5F3C 10008ee5
	lsl      r2, r3, #0xc             ; 020A5F40 0326a0e1
	str      r2, [lr, #0x14]          ; 020A5F44 14208ee5
	str      r0, [lr, #8]             ; 020A5F48 08008ee5
	mov      r0, #1                   ; 020A5F4C 0100a0e3
	str      r2, [lr, #0xc]           ; 020A5F50 0c208ee5
	str      r0, [lr, #4]             ; 020A5F54 04008ee5
	str      r1, [lr, #0x20]          ; 020A5F58 20108ee5
	sub      r0, r0, #2               ; 020A5F5C 020040e2
	str      r0, [lr, #0x24]          ; 020A5F60 24008ee5
	mov      r1, #0                   ; 020A5F64 0010a0e3
	strh     r1, [lr, #0x28]          ; 020A5F68 b812cee1
	ldrsh    r0, [sp, #8]             ; 020A5F6C f800dde1
	strh     r1, [lr, #0x2a]          ; 020A5F70 ba12cee1
	ldrsh    r1, [sp, #0xc]           ; 020A5F74 fc10dde1
	strh     r0, [lr, #0x2c]          ; 020A5F78 bc02cee1
	mov      r0, lr                   ; 020A5F7C 0e00a0e1
	strh     r1, [lr, #0x2e]          ; 020A5F80 be12cee1
	pop      {r3, pc}                 ; 020A5F84 0880bde8
	.word    0x02232C08          ; 020A5F88


Sub_020A5F8C::
; General logic (not yet identified)
; arm at 0x020A5F8C, 0x28 bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020A5F8C 08402de9
	ldr      r1, [r0, #4]             ; 020A5F90 041090e5
	tst      r1, #1                   ; 020A5F94 010011e3
	moveq    r0, #0                   ; 020A5F98 0000a003
	popeq    {r3, pc}                 ; 020A5F9C 0880bd08
	mov      r1, #0                   ; 020A5FA0 0010a0e3
	mov      r2, #0x30                ; 020A5FA4 3020a0e3
	bl       MiCpuFill8               ; 020A5FA8 f687fdeb
	mov      r0, #1                   ; 020A5FAC 0100a0e3
	pop      {r3, pc}                 ; 020A5FB0 0880bde8


Sub_020A5FB4::
; Leaf function (calls nothing)
; arm at 0x020A5FB4, 0x48 bytes
; called from 3 known site(s)
	.arm
	str      r1, [r0, #0x24]          ; 020A5FB4 241080e5
	cmp      r1, #0                   ; 020A5FB8 000051e3
	bxge     lr                       ; 020A5FBC 1eff2fa1
	ldrsh    r3, [r0, #0x28]          ; 020A5FC0 f832d0e1
	cmp      r3, #0                   ; 020A5FC4 000053e3
	ldrne    r2, [r0, #8]             ; 020A5FC8 08209015
	movne    r1, #0                   ; 020A5FCC 0010a013
	addne    r2, r2, r3, lsl #12      ; 020A5FD0 03268210
	ldrsh    r3, [r0, #0x2a]          ; 020A5FD4 fa32d0e1
	strne    r2, [r0, #8]             ; 020A5FD8 08208015
	strhne   r1, [r0, #0x28]          ; 020A5FDC b812c011
	cmp      r3, #0                   ; 020A5FE0 000053e3
	ldrne    r2, [r0, #0xc]           ; 020A5FE4 0c209015
	movne    r1, #0                   ; 020A5FE8 0010a013
	addne    r2, r2, r3, lsl #12      ; 020A5FEC 03268210
	strne    r2, [r0, #0xc]           ; 020A5FF0 0c208015
	strhne   r1, [r0, #0x2a]          ; 020A5FF4 ba12c011
	bx       lr                       ; 020A5FF8 1eff2fe1


Sub_020A5FFC::
; Leaf function (calls nothing)
; arm at 0x020A5FFC, 0x34 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 020A5FFC 000050e3
	moveq    r0, #0                   ; 020A6000 0000a003
	bxeq     lr                       ; 020A6004 1eff2f01
	cmp      r1, #0                   ; 020A6008 000051e3
	ldrne    r3, [r0, #8]             ; 020A600C 08309015
	asrne    r3, r3, #0xc             ; 020A6010 4336a011
	strne    r3, [r1]                 ; 020A6014 00308115
	cmp      r2, #0                   ; 020A6018 000052e3
	ldrne    r0, [r0, #0xc]           ; 020A601C 0c009015
	asrne    r0, r0, #0xc             ; 020A6020 4006a011
	strne    r0, [r2]                 ; 020A6024 00008215
	mov      r0, #1                   ; 020A6028 0100a0e3
	bx       lr                       ; 020A602C 1eff2fe1


CameraSub_020A6030::
; Leaf function (calls nothing)
; arm at 0x020A6030, 0x28 bytes
; called from 1 known site(s)
	.arm
	lsl      r3, r1, #0xc             ; 020A6030 0136a0e1
	lsl      r1, r2, #0xc             ; 020A6034 0216a0e1
	mvn      r2, #0                   ; 020A6038 0020e0e3
	str      r2, [r0, #0x24]          ; 020A603C 242080e5
	str      r3, [r0, #0x10]          ; 020A6040 103080e5
	str      r1, [r0, #0x14]          ; 020A6044 141080e5
	str      r3, [r0, #8]             ; 020A6048 083080e5
	str      r1, [r0, #0xc]           ; 020A604C 0c1080e5
	mov      r0, #1                   ; 020A6050 0100a0e3
	bx       lr                       ; 020A6054 1eff2fe1


CameraSub_020A6058::
; Uses multiply instructions
; arm at 0x020A6058, 0x14C bytes, class: math
; calls: Sub_020A5FB4, Math_0200144C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020A6058 f0402de9
	sub      sp, sp, #0xc             ; 020A605C 0cd04de2
	mov      r6, r1                   ; 020A6060 0160a0e1
	mov      r7, r0                   ; 020A6064 0070a0e1
	mvn      r1, #0                   ; 020A6068 0010e0e3
	mov      r5, r2                   ; 020A606C 0250a0e1
	mov      r4, r3                   ; 020A6070 0340a0e1
	bl       Sub_020A5FB4             ; 020A6074 ceffffeb
	ldrsh    r1, [r7, #0x2c]          ; 020A6078 fc12d7e1
	ldrsh    r2, [r7, #0x2e]          ; 020A607C fe22d7e1
	ldr      r0, [r7, #8]             ; 020A6080 080097e5
	sub      r1, r1, #0x100           ; 020A6084 011c41e2
	sub      r2, r2, #0xc0            ; 020A6088 c02042e2
	cmp      r0, r1, lsl #12          ; 020A608C 010650e1
	lsl      r1, r1, #0xc             ; 020A6090 0116a0e1
	lsl      r2, r2, #0xc             ; 020A6094 0226a0e1
	strgt    r1, [r7, #8]             ; 020A6098 081087c5
	bgt      .loc_020A60AC            ; 020A609C 020000ca
	cmp      r0, #0                   ; 020A60A0 000050e3
	movlt    r0, #0                   ; 020A60A4 0000a0b3
	strlt    r0, [r7, #8]             ; 020A60A8 080087b5
.loc_020A60AC:
	ldr      r0, [r7, #0xc]           ; 020A60AC 0c0097e5
	cmp      r0, r2                   ; 020A60B0 020050e1
	strgt    r2, [r7, #0xc]           ; 020A60B4 0c2087c5
	bgt      .loc_020A60C8            ; 020A60B8 020000ca
	cmp      r0, #0                   ; 020A60BC 000050e3
	movlt    r0, #0                   ; 020A60C0 0000a0b3
	strlt    r0, [r7, #0xc]           ; 020A60C4 0c0087b5
.loc_020A60C8:
	ldr      r0, [r7, #8]             ; 020A60C8 080097e5
	lsl      r3, r6, #0xc             ; 020A60CC 0636a0e1
	cmp      r0, r6, lsl #12          ; 020A60D0 060650e1
	ldreq    r0, [r7, #0xc]           ; 020A60D4 0c009705
	cmpeq    r0, r5, lsl #12          ; 020A60D8 05065001
	addeq    sp, sp, #0xc             ; 020A60DC 0cd08d02
	moveq    r0, #1                   ; 020A60E0 0100a003
	popeq    {r4, r5, r6, r7, pc}     ; 020A60E4 f080bd08
	lsl      r2, r5, #0xc             ; 020A60E8 0526a0e1
	cmp      r4, #0                   ; 020A60EC 000054e3
	str      r3, [r7, #0x10]          ; 020A60F0 103087e5
	str      r2, [r7, #0x14]          ; 020A60F4 142087e5
	strle    r4, [r7, #0x18]          ; 020A60F8 184087d5
	strle    r4, [r7, #0x1c]          ; 020A60FC 1c4087d5
	ble      .loc_020A6198            ; 020A6100 240000da
	ldr      r1, [r7, #8]             ; 020A6104 081097e5
	mov      r0, #0                   ; 020A6108 0000a0e3
	subs     r1, r3, r1               ; 020A610C 011053e0
	str      r1, [sp]                 ; 020A6110 00108de5
	ldr      r1, [r7, #0xc]           ; 020A6114 0c1097e5
	sub      r1, r2, r1               ; 020A6118 011042e0
	str      r1, [sp, #4]             ; 020A611C 04108de5
	str      r0, [sp, #8]             ; 020A6120 08008de5
	cmpeq    r1, #0                   ; 020A6124 00005103
	addeq    sp, sp, #0xc             ; 020A6128 0cd08d02
	moveq    r0, #1                   ; 020A612C 0100a003
	popeq    {r4, r5, r6, r7, pc}     ; 020A6130 f080bd08
	add      r0, sp, #0               ; 020A6134 00008de2
	mov      r1, r0                   ; 020A6138 0010a0e1
	bl       Math_0200144C            ; 020A613C c26cfdeb
	ldr      r0, [sp]                 ; 020A6140 00009de5
	ldr      r1, [sp, #4]             ; 020A6144 04109de5
	cmp      r0, #0                   ; 020A6148 000050e3
	rsble    r0, r0, #0               ; 020A614C 000060d2
	str      r0, [sp]                 ; 020A6150 00008de5
	cmp      r1, #0                   ; 020A6154 000051e3
	rsble    r1, r1, #0               ; 020A6158 001061d2
	ldr      r0, [sp]                 ; 020A615C 00009de5
	str      r1, [sp, #4]             ; 020A6160 04108de5
	smull    r2, r1, r0, r4           ; 020A6164 9024c1e0
	adds     r2, r2, #0x800           ; 020A6168 022b92e2
	adc      r0, r1, #0               ; 020A616C 0000a1e2
	lsr      r1, r2, #0xc             ; 020A6170 2216a0e1
	orr      r1, r1, r0, lsl #20      ; 020A6174 001a81e1
	str      r1, [r7, #0x18]          ; 020A6178 181087e5
	ldr      r0, [sp, #4]             ; 020A617C 04009de5
	smull    r2, r1, r0, r4           ; 020A6180 9024c1e0
	adds     r2, r2, #0x800           ; 020A6184 022b92e2
	adc      r0, r1, #0               ; 020A6188 0000a1e2
	lsr      r1, r2, #0xc             ; 020A618C 2216a0e1
	orr      r1, r1, r0, lsl #20      ; 020A6190 001a81e1
	str      r1, [r7, #0x1c]          ; 020A6194 1c1087e5
.loc_020A6198:
	mov      r0, #1                   ; 020A6198 0100a0e3
	add      sp, sp, #0xc             ; 020A619C 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A61A0 f080bde8


Sub_020A61A4::
; General logic (not yet identified)
; arm at 0x020A61A4, 0x24 bytes
; calls: Sub_020A62DC, Sub_020A6344, Sub_020A6410
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020A61A4 10402de9
	mov      r4, r0                   ; 020A61A8 0040a0e1
	bl       Sub_020A62DC             ; 020A61AC 4a0000eb
	mov      r0, r4                   ; 020A61B0 0400a0e1
	bl       Sub_020A6344             ; 020A61B4 620000eb
	mov      r0, r4                   ; 020A61B8 0400a0e1
	bl       Sub_020A6410             ; 020A61BC 930000eb
	mov      r0, #1                   ; 020A61C0 0100a0e3
	pop      {r4, pc}                 ; 020A61C4 1080bde8


Sub_020A61C8::
; Leaf function (calls nothing)
; arm at 0x020A61C8, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #8]             ; 020A61C8 082090e5
	ldr      r1, [r0, #0x10]          ; 020A61CC 101090e5
	cmp      r2, r1                   ; 020A61D0 010052e1
	ldreq    r1, [r0, #0xc]           ; 020A61D4 0c109005
	ldreq    r0, [r0, #0x14]          ; 020A61D8 14009005
	cmpeq    r1, r0                   ; 020A61DC 00005101
	moveq    r0, #0                   ; 020A61E0 0000a003
	movne    r0, #1                   ; 020A61E4 0100a013
	bx       lr                       ; 020A61E8 1eff2fe1


Sub_020A61EC::
; Leaf function (calls nothing)
; arm at 0x020A61EC, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #8]             ; 020A61EC 082090e5
	ldr      r1, [r0, #0xc]           ; 020A61F0 0c1090e5
	str      r2, [r0, #0x10]          ; 020A61F4 102080e5
	str      r1, [r0, #0x14]          ; 020A61F8 141080e5
	mov      r0, #1                   ; 020A61FC 0100a0e3
	bx       lr                       ; 020A6200 1eff2fe1


Sub_020A6204::
; Leaf function (calls nothing)
; arm at 0x020A6204, 0x18 bytes
; called from 3 known site(s)
	.arm
	ldrsh    r1, [r0, #0x28]          ; 020A6204 f812d0e1
	ldr      r0, [r0, #8]             ; 020A6208 080090e5
	add      r0, r1, r0, asr #12      ; 020A620C 400681e0
	lsl      r0, r0, #0x10            ; 020A6210 0008a0e1
	asr      r0, r0, #0x10            ; 020A6214 4008a0e1
	bx       lr                       ; 020A6218 1eff2fe1


Sub_020A621C::
; Leaf function (calls nothing)
; arm at 0x020A621C, 0x18 bytes
; called from 3 known site(s)
	.arm
	ldrsh    r1, [r0, #0x2a]          ; 020A621C fa12d0e1
	ldr      r0, [r0, #0xc]           ; 020A6220 0c0090e5
	add      r0, r1, r0, asr #12      ; 020A6224 400681e0
	lsl      r0, r0, #0x10            ; 020A6228 0008a0e1
	asr      r0, r0, #0x10            ; 020A622C 4008a0e1
	bx       lr                       ; 020A6230 1eff2fe1


FieldSub_020A6234::
; Leaf function (calls nothing)
; arm at 0x020A6234, 0x30 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #8]             ; 020A6234 082090e5
	str      r2, [r1]                 ; 020A6238 002081e5
	ldr      r2, [r0, #0xc]           ; 020A623C 0c2090e5
	str      r2, [r1, #4]             ; 020A6240 042081e5
	ldr      r2, [r0, #0x24]          ; 020A6244 242090e5
	str      r2, [r1, #8]             ; 020A6248 082081e5
	ldrsh    r2, [r0, #0x28]          ; 020A624C f822d0e1
	strh     r2, [r1, #0xc]           ; 020A6250 bc20c1e1
	ldrsh    r2, [r0, #0x2a]          ; 020A6254 fa22d0e1
	mov      r0, #1                   ; 020A6258 0100a0e3
	strh     r2, [r1, #0xe]           ; 020A625C be20c1e1
	bx       lr                       ; 020A6260 1eff2fe1


Sub_020A6264::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020A6264, 0x78 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A6264 38402de9
	ldr      r4, [pc, #0x68]          ; 020A6268 68409fe5
	mov      ip, #0x30                ; 020A626C 30c0a0e3
	mla      r5, r0, ip, r4           ; 020A6270 904c25e0
	ldr      r4, [r5, #4]             ; 020A6274 044095e5
	tst      r4, #1                   ; 020A6278 010014e3
	movne    r0, #0                   ; 020A627C 0000a013
	popne    {r3, r4, r5, pc}         ; 020A6280 3880bd18
	str      r0, [r5]                 ; 020A6284 000085e5
	ldr      r4, [r2]                 ; 020A6288 004092e5
	mov      r0, #1                   ; 020A628C 0100a0e3
	str      r4, [r5, #0x10]          ; 020A6290 104085e5
	ldr      lr, [r2, #4]             ; 020A6294 04e092e5
	ldrsh    ip, [sp, #0x10]          ; 020A6298 f0c1dde1
	str      lr, [r5, #0x14]          ; 020A629C 14e085e5
	str      r4, [r5, #8]             ; 020A62A0 084085e5
	str      lr, [r5, #0xc]           ; 020A62A4 0ce085e5
	str      r0, [r5, #4]             ; 020A62A8 040085e5
	str      r1, [r5, #0x20]          ; 020A62AC 201085e5
	ldr      r1, [r2, #8]             ; 020A62B0 081092e5
	mov      r0, r5                   ; 020A62B4 0500a0e1
	str      r1, [r5, #0x24]          ; 020A62B8 241085e5
	ldrsh    r1, [r2, #0xc]           ; 020A62BC fc10d2e1
	strh     r1, [r5, #0x28]          ; 020A62C0 b812c5e1
	ldrsh    r1, [r2, #0xe]           ; 020A62C4 fe10d2e1
	strh     r1, [r5, #0x2a]          ; 020A62C8 ba12c5e1
	strh     r3, [r5, #0x2c]          ; 020A62CC bc32c5e1
	strh     ip, [r5, #0x2e]          ; 020A62D0 bec2c5e1
	pop      {r3, r4, r5, pc}         ; 020A62D4 3880bde8
	.word    0x02232C08          ; 020A62D8


Sub_020A62DC::
; General logic (not yet identified)
; arm at 0x020A62DC, 0x68 bytes
; calls: ChrGet
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A62DC 10402de9
	mov      r4, r0                   ; 020A62E0 0040a0e1
	ldr      r0, [r4, #0x20]          ; 020A62E4 200094e5
	mov      r3, #0                   ; 020A62E8 0030a0e3
	cmp      r0, #0                   ; 020A62EC 000050e3
	ldrne    r1, [r4, #0x24]          ; 020A62F0 24109415
	subne    r2, r3, #1               ; 020A62F4 01204312
	cmpne    r1, r2                   ; 020A62F8 02005111
	beq      .loc_020A6308            ; 020A62FC 0100000a
	bl       ChrGet                   ; 020A6300 860100eb
	mov      r3, r0                   ; 020A6304 0030a0e1
.loc_020A6308:
	cmp      r3, #0                   ; 020A6308 000053e3
	ldreq    r0, [r4, #4]             ; 020A630C 04009405
	biceq    r0, r0, #2               ; 020A6310 0200c003
	beq      .loc_020A6338            ; 020A6314 0700000a
	ldr      r1, [r3, #0x28]          ; 020A6318 281093e5
	ldr      r0, [r4, #4]             ; 020A631C 040094e5
	sub      r1, r1, #0x80000         ; 020A6320 021741e2
	str      r1, [r4, #0x10]          ; 020A6324 101084e5
	ldr      r1, [r3, #0x2c]          ; 020A6328 2c1093e5
	orr      r0, r0, #2               ; 020A632C 020080e3
	sub      r1, r1, #0x60000         ; 020A6330 061841e2
	str      r1, [r4, #0x14]          ; 020A6334 141084e5
.loc_020A6338:
	str      r0, [r4, #4]             ; 020A6338 040084e5
	mov      r0, #1                   ; 020A633C 0100a0e3
	pop      {r4, pc}                 ; 020A6340 1080bde8


Sub_020A6344::
; Leaf function (calls nothing)
; arm at 0x020A6344, 0xCC bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #8]             ; 020A6344 083090e5
	ldr      ip, [r0, #0x10]          ; 020A6348 10c090e5
	cmp      ip, r3                   ; 020A634C 03005ce1
	ldreq    r2, [r0, #0x14]          ; 020A6350 14209005
	ldreq    r1, [r0, #0xc]           ; 020A6354 0c109005
	cmpeq    r2, r1                   ; 020A6358 01005201
	moveq    r0, #1                   ; 020A635C 0100a003
	bxeq     lr                       ; 020A6360 1eff2f01
	ldr      r1, [r0, #4]             ; 020A6364 041090e5
	tst      r1, #2                   ; 020A6368 020011e3
	beq      .loc_020A6408            ; 020A636C 2500000a
	subs     r2, ip, r3               ; 020A6370 03205ce0
	beq      .loc_020A63B8            ; 020A6374 0f00000a
	cmp      r2, #0                   ; 020A6378 000052e3
	ldrshgt  r1, [r0, #0x28]          ; 020A637C f812d0c1
	addgt    r1, r1, #1               ; 020A6380 011081c2
	strhgt   r1, [r0, #0x28]          ; 020A6384 b812c0c1
	cmp      r2, #0                   ; 020A6388 000052e3
	ldrshlt  r1, [r0, #0x28]          ; 020A638C f812d0b1
	sublt    r1, r1, #1               ; 020A6390 011041b2
	strhlt   r1, [r0, #0x28]          ; 020A6394 b812c0b1
	ldrsh    r2, [r0, #0x28]          ; 020A6398 f822d0e1
	cmp      r2, #0x1e                ; 020A639C 1e0052e3
	movgt    r1, #0x1e                ; 020A63A0 1e10a0c3
	strhgt   r1, [r0, #0x28]          ; 020A63A4 b812c0c1
	bgt      .loc_020A63B8            ; 020A63A8 020000ca
	mvn      r1, #0x1d                ; 020A63AC 1d10e0e3
	cmp      r2, r1                   ; 020A63B0 010052e1
	strhlt   r1, [r0, #0x28]          ; 020A63B4 b812c0b1
.loc_020A63B8:
	ldr      r2, [r0, #0x14]          ; 020A63B8 142090e5
	ldr      r1, [r0, #0xc]           ; 020A63BC 0c1090e5
	subs     r2, r2, r1               ; 020A63C0 012052e0
	beq      .loc_020A6408            ; 020A63C4 0f00000a
	cmp      r2, #0                   ; 020A63C8 000052e3
	ldrshgt  r1, [r0, #0x2a]          ; 020A63CC fa12d0c1
	addgt    r1, r1, #1               ; 020A63D0 011081c2
	strhgt   r1, [r0, #0x2a]          ; 020A63D4 ba12c0c1
	cmp      r2, #0                   ; 020A63D8 000052e3
	ldrshlt  r1, [r0, #0x2a]          ; 020A63DC fa12d0b1
	sublt    r1, r1, #1               ; 020A63E0 011041b2
	strhlt   r1, [r0, #0x2a]          ; 020A63E4 ba12c0b1
	ldrsh    r2, [r0, #0x2a]          ; 020A63E8 fa22d0e1
	cmp      r2, #0                   ; 020A63EC 000052e3
	movgt    r1, #0                   ; 020A63F0 0010a0c3
	strhgt   r1, [r0, #0x2a]          ; 020A63F4 ba12c0c1
	bgt      .loc_020A6408            ; 020A63F8 020000ca
	mvn      r1, #0xe                 ; 020A63FC 0e10e0e3
	cmp      r2, r1                   ; 020A6400 010052e1
	strhlt   r1, [r0, #0x2a]          ; 020A6404 ba12c0b1
.loc_020A6408:
	mov      r0, #1                   ; 020A6408 0100a0e3
	bx       lr                       ; 020A640C 1eff2fe1


Sub_020A6410::
; General logic (not yet identified)
; arm at 0x020A6410, 0x88 bytes
; calls: Sub_02079BE8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A6410 38402de9
	mov      r4, r0                   ; 020A6414 0040a0e1
	ldr      r1, [r4, #0x10]          ; 020A6418 101094e5
	ldr      r0, [r4, #8]             ; 020A641C 080094e5
	cmp      r0, r1                   ; 020A6420 010050e1
	ldreq    r3, [r4, #0xc]           ; 020A6424 0c309405
	ldreq    r2, [r4, #0x14]          ; 020A6428 14209405
	cmpeq    r3, r2                   ; 020A642C 02005301
	moveq    r0, #0                   ; 020A6430 0000a003
	streq    r0, [r4, #0x18]          ; 020A6434 18008405
	streq    r0, [r4, #0x1c]          ; 020A6438 1c008405
	moveq    r0, #1                   ; 020A643C 0100a003
	popeq    {r3, r4, r5, pc}         ; 020A6440 3880bd08
	ldr      r2, [r4, #0x18]          ; 020A6444 182094e5
	bl       Sub_02079BE8             ; 020A6448 e64dffeb
	mov      r5, r0                   ; 020A644C 0050a0e1
	ldr      r0, [r4, #0xc]           ; 020A6450 0c0094e5
	ldr      r1, [r4, #0x14]          ; 020A6454 141094e5
	ldr      r2, [r4, #0x1c]          ; 020A6458 1c2094e5
	bl       Sub_02079BE8             ; 020A645C e14dffeb
	ldr      r1, [r4, #0x10]          ; 020A6460 101094e5
	str      r0, [r4, #0xc]           ; 020A6464 0c0084e5
	cmp      r5, r1                   ; 020A6468 010055e1
	ldreq    r1, [r4, #0x14]          ; 020A646C 14109405
	str      r5, [r4, #8]             ; 020A6470 085084e5
	cmpeq    r0, r1                   ; 020A6474 01005001
	moveq    r1, #1                   ; 020A6478 0110a003
	movne    r1, #0                   ; 020A647C 0010a013
	cmp      r1, #0                   ; 020A6480 000051e3
	movne    r0, #0                   ; 020A6484 0000a013
	strne    r0, [r4, #0x18]          ; 020A6488 18008415
	strne    r0, [r4, #0x1c]          ; 020A648C 1c008415
	mov      r0, r1                   ; 020A6490 0100a0e1
	pop      {r3, r4, r5, pc}         ; 020A6494 3880bde8


Sub_020A6498::
; Leaf function (calls nothing)
; arm at 0x020A6498, 0x1C bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #8                   ; 020A6498 080050e3
	mvnhs    r0, #0                   ; 020A649C 0000e023
	bxhs     lr                       ; 020A64A0 1eff2f21
	tst      r1, #1                   ; 020A64A4 010011e3
	addne    r0, r0, #9               ; 020A64A8 09008012
	addeq    r0, r0, #1               ; 020A64AC 01008002
	bx       lr                       ; 020A64B0 1eff2fe1


Sub_020A64B4::
; Leaf function (calls nothing)
; arm at 0x020A64B4, 0x58 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #8                   ; 020A64B4 080051e3
	movhs    r0, #0                   ; 020A64B8 0000a023
	bxhs     lr                       ; 020A64BC 1eff2f21
	cmp      r0, #0                   ; 020A64C0 000050e3
	moveq    r0, #0                   ; 020A64C4 0000a003
	bxeq     lr                       ; 020A64C8 1eff2f01
	cmp      r0, #1                   ; 020A64CC 010050e3
	addeq    r0, r1, #1               ; 020A64D0 01008102
	bxeq     lr                       ; 020A64D4 1eff2f01
	cmp      r0, #2                   ; 020A64D8 020050e3
	addeq    r0, r1, #9               ; 020A64DC 09008102
	bxeq     lr                       ; 020A64E0 1eff2f01
	cmp      r0, #3                   ; 020A64E4 030050e3
	addeq    r0, r1, #0x11            ; 020A64E8 11008102
	bxeq     lr                       ; 020A64EC 1eff2f01
	cmp      r0, #4                   ; 020A64F0 040050e3
	addeq    r0, r1, #0x19            ; 020A64F4 19008102
	bxeq     lr                       ; 020A64F8 1eff2f01
	cmp      r0, #5                   ; 020A64FC 050050e3
	moveq    r0, #0x21                ; 020A6500 2100a003
	movne    r0, #0                   ; 020A6504 0000a013
	bx       lr                       ; 020A6508 1eff2fe1


Sub_020A650C::
; Leaf function (calls nothing)
; arm at 0x020A650C, 0x6C bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0                   ; 020A650C 000050e3
	moveq    r0, #4                   ; 020A6510 0400a003
	bxeq     lr                       ; 020A6514 1eff2f01
	cmp      r0, #1                   ; 020A6518 010050e3
	blt      .loc_020A652C            ; 020A651C 020000ba
	cmp      r0, #8                   ; 020A6520 080050e3
	suble    r0, r0, #1               ; 020A6524 010040d2
	bxle     lr                       ; 020A6528 1eff2fd1
.loc_020A652C:
	cmp      r0, #9                   ; 020A652C 090050e3
	blt      .loc_020A6540            ; 020A6530 020000ba
	cmp      r0, #0x10                ; 020A6534 100050e3
	suble    r0, r0, #9               ; 020A6538 090040d2
	bxle     lr                       ; 020A653C 1eff2fd1
.loc_020A6540:
	cmp      r0, #0x11                ; 020A6540 110050e3
	blt      .loc_020A6554            ; 020A6544 020000ba
	cmp      r0, #0x18                ; 020A6548 180050e3
	suble    r0, r0, #0x11            ; 020A654C 110040d2
	bxle     lr                       ; 020A6550 1eff2fd1
.loc_020A6554:
	cmp      r0, #0x19                ; 020A6554 190050e3
	blt      .loc_020A6568            ; 020A6558 020000ba
	cmp      r0, #0x20                ; 020A655C 200050e3
	suble    r0, r0, #0x19            ; 020A6560 190040d2
	bxle     lr                       ; 020A6564 1eff2fd1
.loc_020A6568:
	cmp      r0, #0x21                ; 020A6568 210050e3
	moveq    r0, #4                   ; 020A656C 0400a003
	mvnne    r0, #0                   ; 020A6570 0000e013
	bx       lr                       ; 020A6574 1eff2fe1


Sub_020A6578::
; Leaf function (calls nothing)
; arm at 0x020A6578, 0x6C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 020A6578 000050e3
	moveq    r0, #0                   ; 020A657C 0000a003
	bxeq     lr                       ; 020A6580 1eff2f01
	cmp      r0, #1                   ; 020A6584 010050e3
	blt      .loc_020A6598            ; 020A6588 020000ba
	cmp      r0, #8                   ; 020A658C 080050e3
	movle    r0, #1                   ; 020A6590 0100a0d3
	bxle     lr                       ; 020A6594 1eff2fd1
.loc_020A6598:
	cmp      r0, #9                   ; 020A6598 090050e3
	blt      .loc_020A65AC            ; 020A659C 020000ba
	cmp      r0, #0x10                ; 020A65A0 100050e3
	movle    r0, #2                   ; 020A65A4 0200a0d3
	bxle     lr                       ; 020A65A8 1eff2fd1
.loc_020A65AC:
	cmp      r0, #0x11                ; 020A65AC 110050e3
	blt      .loc_020A65C0            ; 020A65B0 020000ba
	cmp      r0, #0x18                ; 020A65B4 180050e3
	movle    r0, #3                   ; 020A65B8 0300a0d3
	bxle     lr                       ; 020A65BC 1eff2fd1
.loc_020A65C0:
	cmp      r0, #0x19                ; 020A65C0 190050e3
	blt      .loc_020A65D4            ; 020A65C4 020000ba
	cmp      r0, #0x20                ; 020A65C8 200050e3
	movle    r0, #4                   ; 020A65CC 0400a0d3
	bxle     lr                       ; 020A65D0 1eff2fd1
.loc_020A65D4:
	cmp      r0, #0x21                ; 020A65D4 210050e3
	moveq    r0, #5                   ; 020A65D8 0500a003
	mvnne    r0, #0                   ; 020A65DC 0000e013
	bx       lr                       ; 020A65E0 1eff2fe1


Memcpy_020A65E4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020A65E4, 0x68 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020A65E4 10402de9
	sub      sp, sp, #0x10            ; 020A65E8 10d04de2
	; ptr 0x02121F54
	ldr      r4, [pc, #0x54]          ; 020A65EC 54409fe5
	add      lr, sp, #0               ; 020A65F0 00e08de2
	mov      ip, #8                   ; 020A65F4 08c0a0e3
.loc_020A65F8:
	ldrb     r2, [r4, #1]             ; 020A65F8 0120d4e5
	ldrb     r3, [r4], #2             ; 020A65FC 0230d4e4
	subs     ip, ip, #1               ; 020A6600 01c05ce2
	strb     r2, [lr, #1]             ; 020A6604 0120cee5
	strb     r3, [lr], #2             ; 020A6608 0230cee4
	bne      .loc_020A65F8            ; 020A660C f9ffff1a
	lsl      ip, r0, #1               ; 020A6610 80c0a0e1
	add      r2, sp, #0               ; 020A6614 00208de2
	ldrsb    r3, [r2, ip]             ; 020A6618 dc3092e1
	add      r0, sp, #1               ; 020A661C 01008de2
	ldrsb    r2, [r0, ip]             ; 020A6620 dc2090e1
	mov      r0, #0                   ; 020A6624 0000a0e3
	lsl      r3, r3, #0xc             ; 020A6628 0336a0e1
	lsl      r2, r2, #0xc             ; 020A662C 0226a0e1
	str      r0, [r1, #8]             ; 020A6630 080081e5
	str      r3, [r1]                 ; 020A6634 003081e5
	str      r2, [r1, #4]             ; 020A6638 042081e5
	mov      r0, #1                   ; 020A663C 0100a0e3
	add      sp, sp, #0x10            ; 020A6640 10d08de2
	pop      {r4, pc}                 ; 020A6644 1080bde8
	.word    0x02121F54          ; 020A6648


Memcpy_020A664C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020A664C, 0x80 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020A664C 78402de9
	sub      sp, sp, #0xc             ; 020A6650 0cd04de2
	; ptr 0x02121F48
	ldr      r4, [pc, #0x6c]          ; 020A6654 6c409fe5
	add      lr, sp, #0               ; 020A6658 00e08de2
	mov      ip, #4                   ; 020A665C 04c0a0e3
.loc_020A6660:
	ldrb     r2, [r4, #1]             ; 020A6660 0120d4e5
	ldrb     r3, [r4], #2             ; 020A6664 0230d4e4
	subs     ip, ip, #1               ; 020A6668 01c05ce2
	strb     r2, [lr, #1]             ; 020A666C 0120cee5
	strb     r3, [lr], #2             ; 020A6670 0230cee4
	bne      .loc_020A6660            ; 020A6674 f9ffff1a
	cmp      r0, #0                   ; 020A6678 000050e3
	movlt    r5, #0                   ; 020A667C 0050a0b3
	cmp      r0, #0                   ; 020A6680 000050e3
	moveq    r5, #1                   ; 020A6684 0150a003
	ldrb     r2, [r4]                 ; 020A6688 0020d4e5
	cmp      r0, #0                   ; 020A668C 000050e3
	movgt    r5, #2                   ; 020A6690 0250a0c3
	cmp      r1, #0                   ; 020A6694 000051e3
	movlt    r6, #0                   ; 020A6698 0060a0b3
	cmp      r1, #0                   ; 020A669C 000051e3
	moveq    r6, #1                   ; 020A66A0 0160a003
	cmp      r1, #0                   ; 020A66A4 000051e3
	movgt    r6, #2                   ; 020A66A8 0260a0c3
	add      r0, r5, r5, lsl #1       ; 020A66AC 850085e0
	strb     r2, [lr]                 ; 020A66B0 0020cee5
	add      r1, sp, #0               ; 020A66B4 00108de2
	add      r0, r6, r0               ; 020A66B8 000086e0
	ldrsb    r0, [r1, r0]             ; 020A66BC d00091e1
	add      sp, sp, #0xc             ; 020A66C0 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020A66C4 7880bde8
	.word    0x02121F48          ; 020A66C8


Sub_020A66CC::
; General logic (not yet identified)
; arm at 0x020A66CC, 0x7C bytes
; calls: EventFlagTest
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A66CC 10402de9
	cmp      r0, #0x178               ; 020A66D0 5e0f50e3
	bne      .loc_020A66F4            ; 020A66D4 0600001a
	mov      r4, #0x97                ; 020A66D8 9740a0e3
	mov      r0, r4                   ; 020A66DC 0400a0e1
	bl       EventFlagTest            ; 020A66E0 7d1a00eb
	cmp      r0, #0                   ; 020A66E4 000050e3
	addne    r0, r4, #0xe2            ; 020A66E8 e2008412
	addeq    r0, r4, #0xe3            ; 020A66EC e3008402
	pop      {r4, pc}                 ; 020A66F0 1080bde8
.loc_020A66F4:
	ldr      r1, [pc, #0x48]          ; 020A66F4 48109fe5
	cmp      r0, r1                   ; 020A66F8 010050e1
	bne      .loc_020A671C            ; 020A66FC 0600001a
	mov      r4, #0x97                ; 020A6700 9740a0e3
	mov      r0, r4                   ; 020A6704 0400a0e1
	bl       EventFlagTest            ; 020A6708 731a00eb
	cmp      r0, #0                   ; 020A670C 000050e3
	movne    r0, #0x17c               ; 020A6710 5f0fa013
	addeq    r0, r4, #0xe6            ; 020A6714 e6008402
	pop      {r4, pc}                 ; 020A6718 1080bde8
.loc_020A671C:
	add      r1, r1, #3               ; 020A671C 031081e2
	cmp      r0, r1                   ; 020A6720 010050e1
	popne    {r4, pc}                 ; 020A6724 1080bd18
	mov      r4, #0x97                ; 020A6728 9740a0e3
	mov      r0, r4                   ; 020A672C 0400a0e1
	bl       EventFlagTest            ; 020A6730 691a00eb
	cmp      r0, #0                   ; 020A6734 000050e3
	addne    r0, r4, #0xe8            ; 020A6738 e8008412
	moveq    r0, #0x180               ; 020A673C 060da003
	pop      {r4, pc}                 ; 020A6740 1080bde8
	.word    0x0000017B          ; 020A6744


FollowerGetSpeed::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020A6748, 0x6C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r1, #8]             ; 020A6748 081091e5
	tst      r1, #0x700               ; 020A674C 070c11e3
	moveq    r0, #0                   ; 020A6750 0000a003
	bxeq     lr                       ; 020A6754 1eff2f01
	tst      r1, #0x800               ; 020A6758 020b11e3
	movne    r0, #0                   ; 020A675C 0000a013
	bxne     lr                       ; 020A6760 1eff2f11
	mvn      ip, #0                   ; 020A6764 00c0e0e3
	tst      r1, #0x400               ; 020A6768 010b11e3
	movne    ip, #0x1e                ; 020A676C 1ec0a013
	tst      r1, #0x200               ; 020A6770 020c11e3
	movne    ip, #0x14                ; 020A6774 14c0a013
	tst      r1, #0x100               ; 020A6778 010c11e3
	movne    ip, #0xa                 ; 020A677C 0ac0a013
	mvn      r2, #0                   ; 020A6780 0020e0e3
	cmp      ip, r2                   ; 020A6784 02005ce1
	moveq    r0, #0                   ; 020A6788 0000a003
	bxeq     lr                       ; 020A678C 1eff2f01
	mov      r1, #6                   ; 020A6790 0610a0e3
	mul      r3, ip, r1               ; 020A6794 9c0103e0
	ldrsh    r1, [r0, r3]             ; 020A6798 f31090e1
	add      r0, r0, r3               ; 020A679C 030080e0
	cmp      r1, r2                   ; 020A67A0 020051e1
	ldrsheq  r1, [r0, #4]             ; 020A67A4 f410d001
	cmpeq    r1, r2                   ; 020A67A8 02005101
	moveq    r0, #0                   ; 020A67AC 0000a003
	bx       lr                       ; 020A67B0 1eff2fe1


Sub_020A67B4::
; Leaf function (calls nothing)
; arm at 0x020A67B4, 0x20 bytes
; called from 15 known site(s)
	.arm
	cmp      r0, #0                   ; 020A67B4 000050e3
	moveq    r0, #0                   ; 020A67B8 0000a003
	bxeq     lr                       ; 020A67BC 1eff2f01
	ldr      r0, [r0, #0x1c]          ; 020A67C0 1c0090e5
	tst      r0, #0x80000000          ; 020A67C4 020110e3
	movne    r0, #1                   ; 020A67C8 0100a013
	moveq    r0, #0                   ; 020A67CC 0000a003
	bx       lr                       ; 020A67D0 1eff2fe1


Sub_020A67D4::
; Leaf function (calls nothing)
; arm at 0x020A67D4, 0x14 bytes
; called from 5 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 020A67D4 08c09fe5
	mov      r1, #0                   ; 020A67D8 0010a0e3
	mov      r2, #0x88                ; 020A67DC 8820a0e3
	bx       ip                       ; 020A67E0 1cff2fe1
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 020A67E4


Memset_020A67E8::
; Small leaf loop that only stores memory (memset/fill-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020A67E8, 0x30 bytes, class: memset
; called from 5 known site(s)
	.arm
	mov      ip, #0                   ; 020A67E8 00c0a0e3
	mvn      r2, #0                   ; 020A67EC 0020e0e3
	mov      r1, #6                   ; 020A67F0 0610a0e3
.loc_020A67F4:
	mul      r3, ip, r1               ; 020A67F4 9c0103e0
	strh     r2, [r0, r3]             ; 020A67F8 b32080e1
	add      r3, r0, r3               ; 020A67FC 033080e0
	strh     r2, [r3, #2]             ; 020A6800 b220c3e1
	add      ip, ip, #1               ; 020A6804 01c08ce2
	strh     r2, [r3, #4]             ; 020A6808 b420c3e1
	cmp      ip, #0x28                ; 020A680C 28005ce3
	blt      .loc_020A67F4            ; 020A6810 f7ffffba
	bx       lr                       ; 020A6814 1eff2fe1


Sub_020A6818::
; Uses multiply instructions
; Contains a loop
; arm at 0x020A6818, 0x78 bytes
; calls: Sub_020A67D4, Memset_020A67E8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020A6818 f0412de9
	ldr      r6, [pc, #0x54]          ; 020A681C 54609fe5
	ldr      r5, [pc, #0x54]          ; 020A6820 54509fe5
	mov      r7, #0                   ; 020A6824 0070a0e3
	mov      r4, #0x88                ; 020A6828 8840a0e3
.loc_020A682C:
	mul      r8, r7, r4               ; 020A682C 970408e0
	add      r0, r6, r8               ; 020A6830 080086e0
	bl       Sub_020A67D4             ; 020A6834 e6ffffeb
	add      r0, r5, r8               ; 020A6838 080085e0
	bl       Sub_020A67D4             ; 020A683C e4ffffeb
	add      r7, r7, #1               ; 020A6840 017087e2
	cmp      r7, #0x30                ; 020A6844 300057e3
	blt      .loc_020A682C            ; 020A6848 f7ffffba
	ldr      r0, [pc, #0x2c]          ; 020A684C 2c009fe5
	bl       Memset_020A67E8          ; 020A6850 e4ffffeb
	ldr      r1, [pc, #0x28]          ; 020A6854 28109fe5
	mov      r2, #0                   ; 020A6858 0020a0e3
	ldr      r0, [pc, #0x24]          ; 020A685C 24009fe5
	str      r2, [r1]                 ; 020A6860 002081e5
	bl       Memset_020A67E8          ; 020A6864 dfffffeb
	ldr      r1, [pc, #0x1c]          ; 020A6868 1c109fe5
	mov      r0, #1                   ; 020A686C 0100a0e3
	str      r0, [r1, #0xa74]         ; 020A6870 740a81e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020A6874 f081bde8
	.word    0x02232C6C          ; 020A6878
	.word    0x022346E0          ; 020A687C
	.word    0x022345EC          ; 020A6880
	.word    0x02232C68          ; 020A6884
	.word    0x02236060          ; 020A6888
	.word    0x02233C68          ; 020A688C


Sub_020A6890::
; Leaf function (calls nothing)
; arm at 0x020A6890, 0x24 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0                   ; 020A6890 000050e3
	ldreq    r0, [pc, #0x10]          ; 020A6894 10009f05
	bxeq     lr                       ; 020A6898 1eff2f01
	cmp      r0, #1                   ; 020A689C 010050e3
	ldreq    r0, [pc, #8]             ; 020A68A0 08009f05
	movne    r0, #0                   ; 020A68A4 0000a013
	bx       lr                       ; 020A68A8 1eff2fe1
	.word    0x02232C68          ; 020A68AC
	.word    0x022346DC          ; 020A68B0


Sub_020A68B4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020A68B4, 0x6C bytes
; calls: ChrValid, Sub_020A6ED4, Sub_020A67D4, Memset_020A67E8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020A68B4 f8402de9
	mov      r7, r0                   ; 020A68B8 0070a0e1
	mov      r4, #0                   ; 020A68BC 0040a0e3
.loc_020A68C0:
	mov      r0, r7                   ; 020A68C0 0700a0e1
	mov      r1, r4                   ; 020A68C4 0410a0e1
	bl       ChrValid                 ; 020A68C8 9b0100eb
	cmp      r0, #1                   ; 020A68CC 010050e3
	bne      .loc_020A68E0            ; 020A68D0 0200001a
	mov      r0, r7                   ; 020A68D4 0700a0e1
	mov      r1, r4                   ; 020A68D8 0410a0e1
	bl       Sub_020A6ED4             ; 020A68DC 7c0100eb
.loc_020A68E0:
	add      r4, r4, #1               ; 020A68E0 014084e2
	cmp      r4, #0x30                ; 020A68E4 300054e3
	blt      .loc_020A68C0            ; 020A68E8 f4ffffba
	mov      r6, #0                   ; 020A68EC 0060a0e3
	add      r5, r7, #4               ; 020A68F0 045087e2
	mov      r4, #0x88                ; 020A68F4 8840a0e3
.loc_020A68F8:
	mla      r0, r6, r4, r5           ; 020A68F8 965420e0
	bl       Sub_020A67D4             ; 020A68FC b4ffffeb
	add      r6, r6, #1               ; 020A6900 016086e2
	cmp      r6, #0x30                ; 020A6904 300056e3
	blt      .loc_020A68F8            ; 020A6908 faffffba
	add      r0, r7, #0x184           ; 020A690C 610f87e2
	add      r0, r0, #0x1800          ; 020A6910 060b80e2
	bl       Memset_020A67E8          ; 020A6914 b3ffffeb
	mov      r0, #1                   ; 020A6918 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020A691C f880bde8


ChrGet::
; Uses multiply instructions
; arm at 0x020A6920, 0x34 bytes
; calls: Sub_020A67B4
; called from 21 known site(s)
	.arm
	push     {r4, lr}                 ; 020A6920 10402de9
	cmp      r1, #0x30                ; 020A6924 300051e3
	movhs    r0, #0                   ; 020A6928 0000a023
	pophs    {r4, pc}                 ; 020A692C 1080bd28
	add      r2, r0, #4               ; 020A6930 042080e2
	mov      r0, #0x88                ; 020A6934 8800a0e3
	mla      r4, r1, r0, r2           ; 020A6938 912024e0
	mov      r0, r4                   ; 020A693C 0400a0e1
	bl       Sub_020A67B4             ; 020A6940 9bffffeb
	cmp      r0, #0                   ; 020A6944 000050e3
	moveq    r4, #0                   ; 020A6948 0040a003
	mov      r0, r4                   ; 020A694C 0400a0e1
	pop      {r4, pc}                 ; 020A6950 1080bde8


FieldActorsUpdate::
; Uses multiply instructions
; Contains a loop
; arm at 0x020A6954, 0x3C0 bytes
; calls: ChrGet, FollowerGetSpeed, FieldSub_020A8260, PlayerMove, PaletteAnimIsRunning, ActorStepMove, Memcpy_020A664C, ActorCollide ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020A6954 f04f2de9
	sub      sp, sp, #0xc             ; 020A6958 0cd04de2
	str      r0, [sp]                 ; 020A695C 00008de5
	mov      r0, #0                   ; 020A6960 0000a0e3
	str      r1, [sp, #4]             ; 020A6964 04108de5
	lsl      sb, r2, #0xc             ; 020A6968 0296a0e1
	lsl      sl, r3, #0xc             ; 020A696C 03a6a0e1
	str      r0, [sp, #8]             ; 020A6970 08008de5
.loc_020A6974:
	ldr      r0, [sp]                 ; 020A6974 00009de5
	ldr      r1, [sp, #8]             ; 020A6978 08109de5
	bl       ChrGet                   ; 020A697C e7ffffeb
	movs     r6, r0                   ; 020A6980 0060b0e1
	beq      .loc_020A6CF0            ; 020A6984 d900000a
	ldr      r0, [sp]                 ; 020A6988 00009de5
	ldr      r1, [r6, #0x1c]          ; 020A698C 1c1096e5
	add      r2, r0, #0x184           ; 020A6990 612f80e2
	bic      r0, r1, #0x1f            ; 020A6994 1f00c1e3
	str      r0, [r6, #0x1c]          ; 020A6998 1c0086e5
	mov      r0, #0                   ; 020A699C 0000a0e3
	str      r0, [r6, #0x38]          ; 020A69A0 380086e5
	str      r0, [r6, #0x3c]          ; 020A69A4 3c0086e5
	mov      r1, r6                   ; 020A69A8 0610a0e1
	add      r0, r2, #0x1800          ; 020A69AC 060b82e2
	bl       FollowerGetSpeed         ; 020A69B0 64ffffeb
	ldr      r1, [r6, #8]             ; 020A69B4 081096e5
	mov      r7, r0                   ; 020A69B8 0070a0e1
	tst      r1, #0x4000              ; 020A69BC 010911e3
	beq      .loc_020A69CC            ; 020A69C0 0100000a
	mov      r0, r6                   ; 020A69C4 0600a0e1
	bl       FieldSub_020A8260        ; 020A69C8 240600eb
.loc_020A69CC:
	ldr      r0, [r6, #8]             ; 020A69CC 080096e5
	tst      r0, #0x40                ; 020A69D0 400010e3
	beq      .loc_020A69E4            ; 020A69D4 0200000a
	ldr      r1, [sp, #4]             ; 020A69D8 04109de5
	mov      r0, r6                   ; 020A69DC 0600a0e1
	bl       PlayerMove               ; 020A69E0 970400eb
.loc_020A69E4:
	cmp      r7, #0                   ; 020A69E4 000057e3
	beq      .loc_020A6A24            ; 020A69E8 0d00000a
	ldrsh    r1, [r7]                 ; 020A69EC f010d7e1
	lsl      r0, r1, #0xc             ; 020A69F0 0106a0e1
	str      r0, [r6, #0x30]          ; 020A69F4 300086e5
	ldrsh    r0, [r7, #2]             ; 020A69F8 f200d7e1
	lsl      r0, r0, #0xc             ; 020A69FC 0006a0e1
	str      r0, [r6, #0x34]          ; 020A6A00 340086e5
	ldr      r0, [r6, #0x28]          ; 020A6A04 280096e5
	cmp      r0, r1, lsl #12          ; 020A6A08 010650e1
	ldreq    r1, [r6, #0x34]          ; 020A6A0C 34109605
	ldreq    r0, [r6, #0x2c]          ; 020A6A10 2c009605
	cmpeq    r1, r0                   ; 020A6A14 00005101
	ldrne    r0, [r6, #0x1c]          ; 020A6A18 1c009615
	orrne    r0, r0, #1               ; 020A6A1C 01008013
	strne    r0, [r6, #0x1c]          ; 020A6A20 1c008615
.loc_020A6A24:
	ldr      r0, [r6, #0x50]          ; 020A6A24 500096e5
	cmp      r0, #0                   ; 020A6A28 000050e3
	beq      .loc_020A6A40            ; 020A6A2C 0300000a
	bl       PaletteAnimIsRunning     ; 020A6A30 4591ffeb
	cmp      r0, #0                   ; 020A6A34 000050e3
	moveq    r0, #0                   ; 020A6A38 0000a003
	streq    r0, [r6, #0x50]          ; 020A6A3C 50008605
.loc_020A6A40:
	mov      r0, r6                   ; 020A6A40 0600a0e1
	bl       ActorStepMove            ; 020A6A44 e50400eb
	ldr      r0, [r6, #0x30]          ; 020A6A48 300096e5
	cmp      r0, sb                   ; 020A6A4C 090050e1
	strgt    sb, [r6, #0x30]          ; 020A6A50 309086c5
	bgt      .loc_020A6A64            ; 020A6A54 020000ca
	cmp      r0, #0                   ; 020A6A58 000050e3
	movlt    r0, #0                   ; 020A6A5C 0000a0b3
	strlt    r0, [r6, #0x30]          ; 020A6A60 300086b5
.loc_020A6A64:
	ldr      r0, [r6, #0x34]          ; 020A6A64 340096e5
	cmp      r0, sl                   ; 020A6A68 0a0050e1
	strgt    sl, [r6, #0x34]          ; 020A6A6C 34a086c5
	bgt      .loc_020A6A80            ; 020A6A70 020000ca
	cmp      r0, #0                   ; 020A6A74 000050e3
	movlt    r0, #0                   ; 020A6A78 0000a0b3
	strlt    r0, [r6, #0x34]          ; 020A6A7C 340086b5
.loc_020A6A80:
	ldr      r1, [r6, #0x30]          ; 020A6A80 301096e5
	ldr      r0, [r6, #0x28]          ; 020A6A84 280096e5
	sub      r0, r1, r0               ; 020A6A88 000041e0
	str      r0, [r6, #0x38]          ; 020A6A8C 380086e5
	ldr      r1, [r6, #0x34]          ; 020A6A90 341096e5
	ldr      r0, [r6, #0x2c]          ; 020A6A94 2c0096e5
	sub      r0, r1, r0               ; 020A6A98 000041e0
	str      r0, [r6, #0x3c]          ; 020A6A9C 3c0086e5
	ldr      r0, [r6, #8]             ; 020A6AA0 080096e5
	tst      r0, #0x20                ; 020A6AA4 200010e3
	bne      .loc_020A6AD4            ; 020A6AA8 0900001a
	ldr      r0, [r6, #0x38]          ; 020A6AAC 380096e5
	cmp      r0, #0                   ; 020A6AB0 000050e3
	bne      .loc_020A6AC4            ; 020A6AB4 0200001a
	ldr      r1, [r6, #0x3c]          ; 020A6AB8 3c1096e5
	cmp      r1, #0                   ; 020A6ABC 000051e3
	beq      .loc_020A6AD4            ; 020A6AC0 0300000a
.loc_020A6AC4:
	ldr      r1, [r6, #0x3c]          ; 020A6AC4 3c1096e5
	bl       Memcpy_020A664C          ; 020A6AC8 dffeffeb
	cmn      r0, #1                   ; 020A6ACC 010070e3
	strne    r0, [r6, #0x40]          ; 020A6AD0 40008615
.loc_020A6AD4:
	ldr      r0, [r6, #8]             ; 020A6AD4 080096e5
	tst      r0, #6                   ; 020A6AD8 060010e3
	beq      .loc_020A6AE8            ; 020A6ADC 0100000a
	mov      r0, r6                   ; 020A6AE0 0600a0e1
	bl       ActorCollide             ; 020A6AE4 a30400eb
.loc_020A6AE8:
	ldr      r0, [r6, #0x1c]          ; 020A6AE8 1c0096e5
	tst      r0, #1                   ; 020A6AEC 010010e3
	beq      .loc_020A6C3C            ; 020A6AF0 5100000a
	ldr      r0, [r6, #8]             ; 020A6AF4 080096e5
	tst      r0, #8                   ; 020A6AF8 080010e3
	beq      .loc_020A6B1C            ; 020A6AFC 0600000a
	ldr      r1, [r6, #0x28]          ; 020A6B00 281096e5
	ldr      r2, [r6, #0x2c]          ; 020A6B04 2c2096e5
	ldrsh    r3, [r6, #0x4a]          ; 020A6B08 fa34d6e1
	ldr      r0, [r6, #0xc]           ; 020A6B0C 0c0096e5
	asr      r1, r1, #0xc             ; 020A6B10 4116a0e1
	asr      r2, r2, #0xc             ; 020A6B14 4226a0e1
	bl       Sub_020A8690             ; 020A6B18 dc0600eb
.loc_020A6B1C:
	ldr      r1, [r6, #0x28]          ; 020A6B1C 281096e5
	ldr      r0, [r6, #0x38]          ; 020A6B20 380096e5
	add      r2, r1, r0               ; 020A6B24 002081e0
	str      r2, [r6, #0x28]          ; 020A6B28 282086e5
	ldr      r1, [r6, #0x2c]          ; 020A6B2C 2c1096e5
	ldr      r0, [r6, #0x3c]          ; 020A6B30 3c0096e5
	cmp      r2, sb                   ; 020A6B34 090052e1
	add      r0, r1, r0               ; 020A6B38 000081e0
	str      r0, [r6, #0x2c]          ; 020A6B3C 2c0086e5
	strgt    sb, [r6, #0x28]          ; 020A6B40 289086c5
	bgt      .loc_020A6B54            ; 020A6B44 020000ca
	mov      r0, #0                   ; 020A6B48 0000a0e3
	cmp      r2, #0                   ; 020A6B4C 000052e3
	strlt    r0, [r6, #0x28]          ; 020A6B50 280086b5
.loc_020A6B54:
	ldr      r1, [r6, #0x2c]          ; 020A6B54 2c1096e5
	mov      r0, #0                   ; 020A6B58 0000a0e3
	cmp      r1, sl                   ; 020A6B5C 0a0051e1
	strgt    sl, [r6, #0x2c]          ; 020A6B60 2ca086c5
	bgt      .loc_020A6B70            ; 020A6B64 010000ca
	cmp      r1, #0                   ; 020A6B68 000051e3
	strlt    r0, [r6, #0x2c]          ; 020A6B6C 2c0086b5
.loc_020A6B70:
	ldr      r1, [r6, #0x28]          ; 020A6B70 281096e5
	ldr      r2, [r6, #0x2c]          ; 020A6B74 2c2096e5
	ldr      r0, [r6, #0x10]          ; 020A6B78 100096e5
	asr      r1, r1, #0xc             ; 020A6B7C 4116a0e1
	asr      r2, r2, #0xc             ; 020A6B80 4226a0e1
	bl       ObjSetPosition           ; 020A6B84 b678ffeb
	ldr      r0, [r6, #0x14]          ; 020A6B88 140096e5
	cmn      r0, #1                   ; 020A6B8C 010070e3
	beq      .loc_020A6BA8            ; 020A6B90 0400000a
	ldr      r1, [r6, #0x28]          ; 020A6B94 281096e5
	ldr      r2, [r6, #0x2c]          ; 020A6B98 2c2096e5
	asr      r1, r1, #0xc             ; 020A6B9C 4116a0e1
	asr      r2, r2, #0xc             ; 020A6BA0 4226a0e1
	bl       ObjSetPosition           ; 020A6BA4 ae78ffeb
.loc_020A6BA8:
	ldr      r0, [r6, #8]             ; 020A6BA8 080096e5
	tst      r0, #0x80                ; 020A6BAC 800010e3
	beq      .loc_020A6C14            ; 020A6BB0 1700000a
	mov      fp, #6                   ; 020A6BB4 06b0a0e3
	mov      r8, #0x27                ; 020A6BB8 2780a0e3
	mov      r4, fp                   ; 020A6BBC 0b40a0e1
	mov      r5, fp                   ; 020A6BC0 0b50a0e1
.loc_020A6BC4:
	ldr      r2, [r6, #0x80]          ; 020A6BC4 802096e5
	sub      r1, r8, #1               ; 020A6BC8 011048e2
	mla      r0, r1, r4, r2           ; 020A6BCC 912420e0
	mla      r1, r8, r5, r2           ; 020A6BD0 982521e0
	mov      r2, fp                   ; 020A6BD4 0b20a0e1
	bl       Memcpy_02007EA8          ; 020A6BD8 b284fdeb
	sub      r8, r8, #1               ; 020A6BDC 018048e2
	cmp      r8, #1                   ; 020A6BE0 010058e3
	bge      .loc_020A6BC4            ; 020A6BE4 f6ffffaa
	ldr      r1, [r6, #0x28]          ; 020A6BE8 281096e5
	ldr      r0, [r6, #0x80]          ; 020A6BEC 800096e5
	asr      r1, r1, #0xc             ; 020A6BF0 4116a0e1
	strh     r1, [r0]                 ; 020A6BF4 b010c0e1
	ldr      r1, [r6, #0x2c]          ; 020A6BF8 2c1096e5
	ldr      r0, [r6, #0x80]          ; 020A6BFC 800096e5
	asr      r1, r1, #0xc             ; 020A6C00 4116a0e1
	strh     r1, [r0, #2]             ; 020A6C04 b210c0e1
	ldr      r1, [r6, #0x40]          ; 020A6C08 401096e5
	ldr      r0, [r6, #0x80]          ; 020A6C0C 800096e5
	strh     r1, [r0, #4]             ; 020A6C10 b410c0e1
.loc_020A6C14:
	ldr      r0, [r6, #8]             ; 020A6C14 080096e5
	tst      r0, #8                   ; 020A6C18 080010e3
	beq      .loc_020A6C3C            ; 020A6C1C 0600000a
	ldr      r1, [r6, #0x28]          ; 020A6C20 281096e5
	ldr      r2, [r6, #0x2c]          ; 020A6C24 2c2096e5
	ldrsh    r3, [r6, #0x4a]          ; 020A6C28 fa34d6e1
	ldr      r0, [r6, #0xc]           ; 020A6C2C 0c0096e5
	asr      r1, r1, #0xc             ; 020A6C30 4116a0e1
	asr      r2, r2, #0xc             ; 020A6C34 4226a0e1
	bl       Sub_020A8614             ; 020A6C38 750600eb
.loc_020A6C3C:
	ldr      r0, [r6, #8]             ; 020A6C3C 080096e5
	mvn      r2, #0                   ; 020A6C40 0020e0e3
	mov      r5, r2                   ; 020A6C44 0250a0e1
	tst      r0, #0x20                ; 020A6C48 200010e3
	beq      .loc_020A6C84            ; 020A6C4C 0c00000a
	ldrh     r1, [r6, #0x58]          ; 020A6C50 b815d6e1
	ldr      r4, [r6, #0x40]          ; 020A6C54 404096e5
	tst      r1, #1                   ; 020A6C58 010011e3
	beq      .loc_020A6C7C            ; 020A6C5C 0600000a
	ldr      r0, [pc, #0xa8]          ; 020A6C60 a8009fe5
	ldrsh    r4, [r6, #0x5a]          ; 020A6C64 fa45d6e1
	ldrsh    r5, [r6, #0x5c]          ; 020A6C68 fc55d6e1
	and      r0, r1, r0               ; 020A6C6C 000001e0
	strh     r0, [r6, #0x58]          ; 020A6C70 b805c6e1
	str      r2, [r6, #0x44]          ; 020A6C74 442086e5
	str      r4, [r6, #0x40]          ; 020A6C78 404086e5
.loc_020A6C7C:
	ldr      r0, [r6, #0x10]          ; 020A6C7C 100096e5
	b        .loc_020A6CB8            ; 020A6C80 0c0000ea
.loc_020A6C84:
	ldr      r0, [r6, #0x40]          ; 020A6C84 400096e5
	cmp      r7, #0                   ; 020A6C88 000057e3
	ldrshne  r0, [r7, #4]             ; 020A6C8C f400d711
	ldr      r1, [r6, #0x1c]          ; 020A6C90 1c1096e5
	bl       Sub_020A6498             ; 020A6C94 fffdffeb
	ldr      r1, [r6, #0x1c]          ; 020A6C98 1c1096e5
	mov      r4, r0                   ; 020A6C9C 0040a0e1
	and      r0, r1, #3               ; 020A6CA0 030001e2
	cmp      r0, #3                   ; 020A6CA4 030050e3
	ldr      r0, [r6, #0x10]          ; 020A6CA8 100096e5
	bne      .loc_020A6CB8            ; 020A6CAC 0100001a
	mov      r1, #0x1800              ; 020A6CB0 061ba0e3
	b        .loc_020A6CBC            ; 020A6CB4 000000ea
.loc_020A6CB8:
	mov      r1, #0x1000              ; 020A6CB8 011aa0e3
.loc_020A6CBC:
	bl       ObjSetAnimSpeed          ; 020A6CBC 617affeb
	cmn      r4, #1                   ; 020A6CC0 010074e3
	ldrne    r0, [r6, #0x44]          ; 020A6CC4 44009615
	cmpne    r0, r4                   ; 020A6CC8 04005011
	beq      .loc_020A6CE8            ; 020A6CCC 0500000a
	ldr      r0, [r6, #0x10]          ; 020A6CD0 100096e5
	mov      r1, r4                   ; 020A6CD4 0410a0e1
	mov      r2, r5                   ; 020A6CD8 0520a0e1
	mov      r3, #0                   ; 020A6CDC 0030a0e3
	bl       ObjSetAnimEx             ; 020A6CE0 8b78ffeb
	str      r4, [r6, #0x44]          ; 020A6CE4 444086e5
.loc_020A6CE8:
	mov      r0, r6                   ; 020A6CE8 0600a0e1
	bl       FieldSub_020A7F2C        ; 020A6CEC 8e0400eb
.loc_020A6CF0:
	ldr      r0, [sp, #8]             ; 020A6CF0 08009de5
	add      r0, r0, #1               ; 020A6CF4 010080e2
	str      r0, [sp, #8]             ; 020A6CF8 08008de5
	cmp      r0, #0x30                ; 020A6CFC 300050e3
	blt      .loc_020A6974            ; 020A6D00 1bffffba
	mov      r0, #1                   ; 020A6D04 0100a0e3
	add      sp, sp, #0xc             ; 020A6D08 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A6D0C f08fbde8
	.word    0x0000FFFE          ; 020A6D10


Sub_020A6D14::
; General logic (not yet identified)
; arm at 0x020A6D14, 0x20 bytes
; calls: BgSetScroll
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020A6D14 08402de9
	ldr      r0, [r0]                 ; 020A6D18 000090e5
	mov      r3, r2                   ; 020A6D1C 0230a0e1
	mov      r2, r1                   ; 020A6D20 0120a0e1
	mov      r1, #4                   ; 020A6D24 0410a0e3
	bl       BgSetScroll              ; 020A6D28 8863ffeb
	mov      r0, #1                   ; 020A6D2C 0100a0e3
	pop      {r3, pc}                 ; 020A6D30 0880bde8


FieldObjectsLoad::
; Uses multiply instructions
; Contains a loop
; arm at 0x020A6D34, 0x11C bytes
; calls: MapSpriteFind, Sub_020A6E7C, Sub_020A67D4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020A6D34 f04f2de9
	sub      sp, sp, #0x2c            ; 020A6D38 2cd04de2
	mov      sl, r0                   ; 020A6D3C 00a0a0e1
	mov      sb, r1                   ; 020A6D40 0190a0e1
	mov      r8, r2                   ; 020A6D44 0280a0e1
	mov      r7, r3                   ; 020A6D48 0370a0e1
	ldr      r6, [sp, #0x50]          ; 020A6D4C 50609de5
	mov      r4, #0                   ; 020A6D50 0040a0e3
	ldr      fp, [pc, #0xf0]          ; 020A6D54 f0b09fe5
	b        .loc_020A6E04            ; 020A6D58 290000ea
.loc_020A6D5C:
	add      r5, sb, r4, lsl #4       ; 020A6D5C 045289e0
	ldr      r0, [r5]                 ; 020A6D60 000095e5
	bl       MapSpriteFind            ; 020A6D64 fd73ffeb
	str      fp, [sp, #8]             ; 020A6D68 08b08de5
	str      r0, [sp, #4]             ; 020A6D6C 04008de5
	ldrsh    r0, [r5, #4]             ; 020A6D70 f400d5e1
	str      r0, [sp, #0xc]           ; 020A6D74 0c008de5
	ldrsh    r0, [r5, #6]             ; 020A6D78 f600d5e1
	str      r0, [sp, #0x10]          ; 020A6D7C 10008de5
	ldrsh    r0, [r5, #8]             ; 020A6D80 f800d5e1
	str      r0, [sp, #0x14]          ; 020A6D84 14008de5
	ldrsb    r0, [r5, #0xa]           ; 020A6D88 da00d5e1
	cmp      r0, #0                   ; 020A6D8C 000050e3
	moveq    r0, #2                   ; 020A6D90 0200a003
	streq    r0, [sp, #0x18]          ; 020A6D94 18008d05
	beq      .loc_020A6DC0            ; 020A6D98 0800000a
	cmp      r0, #1                   ; 020A6D9C 010050e3
	moveq    r0, #7                   ; 020A6DA0 0700a003
	streq    r0, [sp, #0x18]          ; 020A6DA4 18008d05
	beq      .loc_020A6DC0            ; 020A6DA8 0400000a
	cmp      r0, #2                   ; 020A6DAC 020050e3
	moveq    r0, #0xc                 ; 020A6DB0 0c00a003
	streq    r0, [sp, #0x18]          ; 020A6DB4 18008d05
	movne    r0, #7                   ; 020A6DB8 0700a013
	strne    r0, [sp, #0x18]          ; 020A6DBC 18008d15
.loc_020A6DC0:
	ldrsb    r0, [r5, #0xb]           ; 020A6DC0 db00d5e1
	cmp      r0, #0                   ; 020A6DC4 000050e3
	moveq    r0, #0                   ; 020A6DC8 0000a003
	streq    r0, [sp, #0x1c]          ; 020A6DCC 1c008d05
	beq      .loc_020A6DE8            ; 020A6DD0 0400000a
	cmp      r0, #1                   ; 020A6DD4 010050e3
	moveq    r0, #1                   ; 020A6DD8 0100a003
	streq    r0, [sp, #0x1c]          ; 020A6DDC 1c008d05
	movne    r0, #2                   ; 020A6DE0 0200a013
	strne    r0, [sp, #0x1c]          ; 020A6DE4 1c008d15
.loc_020A6DE8:
	mov      r0, sl                   ; 020A6DE8 0a00a0e1
	add      r1, r4, #0x20            ; 020A6DEC 201084e2
	add      r2, sp, #4               ; 020A6DF0 04208de2
	mov      r3, r7                   ; 020A6DF4 0730a0e1
	str      r6, [sp]                 ; 020A6DF8 00608de5
	bl       Sub_020A6E7C             ; 020A6DFC 1e0000eb
	add      r4, r4, #1               ; 020A6E00 014084e2
.loc_020A6E04:
	cmp      r4, r8                   ; 020A6E04 080054e1
	bhs      .loc_020A6E14            ; 020A6E08 0100002a
	cmp      r4, #0x10                ; 020A6E0C 100054e3
	blt      .loc_020A6D5C            ; 020A6E10 d1ffffba
.loc_020A6E14:
	mov      r7, r4                   ; 020A6E14 0470a0e1
	cmp      r4, #0x10                ; 020A6E18 100054e3
	bge      .loc_020A6E40            ; 020A6E1C 070000aa
	add      r6, sl, #4               ; 020A6E20 04608ae2
	mov      r5, #0x88                ; 020A6E24 8850a0e3
.loc_020A6E28:
	add      r1, r4, #0x20            ; 020A6E28 201084e2
	mla      r0, r1, r5, r6           ; 020A6E2C 916520e0
	bl       Sub_020A67D4             ; 020A6E30 67feffeb
	add      r4, r4, #1               ; 020A6E34 014084e2
	cmp      r4, #0x10                ; 020A6E38 100054e3
	blt      .loc_020A6E28            ; 020A6E3C f9ffffba
.loc_020A6E40:
	mov      r0, r7                   ; 020A6E40 0700a0e1
	add      sp, sp, #0x2c            ; 020A6E44 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020A6E48 f08fbde8
	.word    0x00001028          ; 020A6E4C


Sub_020A6E50::
; Contains a loop
; arm at 0x020A6E50, 0x2C bytes
; calls: Sub_020A6ED4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A6E50 38402de9
	mov      r5, r0                   ; 020A6E54 0050a0e1
	mov      r4, #0                   ; 020A6E58 0040a0e3
.loc_020A6E5C:
	mov      r0, r5                   ; 020A6E5C 0500a0e1
	add      r1, r4, #0x20            ; 020A6E60 201084e2
	bl       Sub_020A6ED4             ; 020A6E64 1a0000eb
	add      r4, r4, #1               ; 020A6E68 014084e2
	cmp      r4, #0x10                ; 020A6E6C 100054e3
	blt      .loc_020A6E5C            ; 020A6E70 f9ffffba
	mov      r0, #1                   ; 020A6E74 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020A6E78 3880bde8


Sub_020A6E7C::
; Uses multiply instructions
; arm at 0x020A6E7C, 0x58 bytes
; calls: Sub_020A77F4
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 020A6E7C 10402de9
	sub      sp, sp, #8               ; 020A6E80 08d04de2
	movs     r4, r1                   ; 020A6E84 0140b0e1
	mov      r1, r0                   ; 020A6E88 0010a0e1
	mov      lr, r2                   ; 020A6E8C 02e0a0e1
	bmi      .loc_020A6E9C            ; 020A6E90 0100004a
	cmp      r4, #0x30                ; 020A6E94 300054e3
	blt      .loc_020A6EA8            ; 020A6E98 020000ba
.loc_020A6E9C:
	add      sp, sp, #8               ; 020A6E9C 08d08de2
	mov      r0, #0                   ; 020A6EA0 0000a0e3
	pop      {r4, pc}                 ; 020A6EA4 1080bde8
.loc_020A6EA8:
	add      r2, r1, #4               ; 020A6EA8 042081e2
	mov      r0, #0x88                ; 020A6EAC 8800a0e3
	mla      r0, r4, r0, r2           ; 020A6EB0 942020e0
	str      r3, [sp]                 ; 020A6EB4 00308de5
	ldr      ip, [sp, #0x10]          ; 020A6EB8 10c09de5
	mov      r2, r4                   ; 020A6EBC 0420a0e1
	mov      r3, lr                   ; 020A6EC0 0e30a0e1
	str      ip, [sp, #4]             ; 020A6EC4 04c08de5
	bl       Sub_020A77F4             ; 020A6EC8 490200eb
	add      sp, sp, #8               ; 020A6ECC 08d08de2
	pop      {r4, pc}                 ; 020A6ED0 1080bde8


Sub_020A6ED4::
; Uses multiply instructions
; arm at 0x020A6ED4, 0x24 bytes
; calls: Sub_020A7B80
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 020A6ED4 08402de9
	cmp      r1, #0x30                ; 020A6ED8 300051e3
	movhs    r0, #0                   ; 020A6EDC 0000a023
	pophs    {r3, pc}                 ; 020A6EE0 0880bd28
	add      r2, r0, #4               ; 020A6EE4 042080e2
	mov      r0, #0x88                ; 020A6EE8 8800a0e3
	mla      r0, r1, r0, r2           ; 020A6EEC 912020e0
	bl       Sub_020A7B80             ; 020A6EF0 220300eb
	pop      {r3, pc}                 ; 020A6EF4 0880bde8


ScriptSub_020A6EF8::
; Uses multiply instructions
; arm at 0x020A6EF8, 0x44 bytes
; calls: Sub_020A7B80
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020A6EF8 08402de9
	cmp      r1, #0x30                ; 020A6EFC 300051e3
	movhs    r0, #0                   ; 020A6F00 0000a023
	pophs    {r3, pc}                 ; 020A6F04 0880bd28
	add      r2, r0, #4               ; 020A6F08 042080e2
	mov      r0, #0x88                ; 020A6F0C 8800a0e3
	mla      r0, r1, r0, r2           ; 020A6F10 912020e0
	ldr      r1, [r0, #0x1c]          ; 020A6F14 1c1090e5
	tst      r1, #0x80000000          ; 020A6F18 020111e3
	moveq    r0, #0                   ; 020A6F1C 0000a003
	popeq    {r3, pc}                 ; 020A6F20 0880bd08
	ldr      r1, [r0, #0x78]          ; 020A6F24 781090e5
	cmp      r1, #0                   ; 020A6F28 000051e3
	movne    r0, #0                   ; 020A6F2C 0000a013
	popne    {r3, pc}                 ; 020A6F30 0880bd18
	bl       Sub_020A7B80             ; 020A6F34 110300eb
	pop      {r3, pc}                 ; 020A6F38 0880bde8


ChrValid::
; Uses multiply instructions
; arm at 0x020A6F3C, 0x24 bytes
; calls: Sub_020A67B4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020A6F3C 08402de9
	cmp      r1, #0x30                ; 020A6F40 300051e3
	movhs    r0, #0                   ; 020A6F44 0000a023
	pophs    {r3, pc}                 ; 020A6F48 0880bd28
	add      r2, r0, #4               ; 020A6F4C 042080e2
	mov      r0, #0x88                ; 020A6F50 8800a0e3
	mla      r0, r1, r0, r2           ; 020A6F54 912020e0
	bl       Sub_020A67B4             ; 020A6F58 15feffeb
	pop      {r3, pc}                 ; 020A6F5C 0880bde8


FieldSub_020A6F60::
; Uses multiply instructions
; Contains a loop
; arm at 0x020A6F60, 0x70 bytes
; calls: FieldSub_020A7FB4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A6F60 70402de9
	mov      r5, r0                   ; 020A6F64 0050a0e1
	mov      r4, r1                   ; 020A6F68 0140a0e1
	mov      lr, #0                   ; 020A6F6C 00e0a0e3
	mov      r0, #6                   ; 020A6F70 0600a0e3
.loc_020A6F74:
	mul      ip, lr, r0               ; 020A6F74 9e000ce0
	add      r1, r5, ip               ; 020A6F78 0c1085e0
	add      r1, r1, #0x1900          ; 020A6F7C 191c81e2
	ldrsh    r2, [r1, #0x84]          ; 020A6F80 f428d1e1
	add      lr, lr, #1               ; 020A6F84 01e08ee2
	add      r3, r4, ip               ; 020A6F88 0c3084e0
	strh     r2, [r4, ip]             ; 020A6F8C bc2084e1
	ldrsh    r2, [r1, #0x86]          ; 020A6F90 f628d1e1
	cmp      lr, #0x28                ; 020A6F94 28005ee3
	strh     r2, [r3, #2]             ; 020A6F98 b220c3e1
	ldrsh    r1, [r1, #0x88]          ; 020A6F9C f818d1e1
	strh     r1, [r3, #4]             ; 020A6FA0 b410c3e1
	blt      .loc_020A6F74            ; 020A6FA4 f2ffffba
	mov      r6, #0                   ; 020A6FA8 0060a0e3
.loc_020A6FAC:
	mov      r0, r5                   ; 020A6FAC 0500a0e1
	mov      r1, r4                   ; 020A6FB0 0410a0e1
	mov      r2, r6                   ; 020A6FB4 0620a0e1
	bl       FieldSub_020A7FB4        ; 020A6FB8 fd0300eb
	add      r6, r6, #1               ; 020A6FBC 016086e2
	cmp      r6, #0x30                ; 020A6FC0 300056e3
	blt      .loc_020A6FAC            ; 020A6FC4 f8ffffba
	mov      r0, #1                   ; 020A6FC8 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020A6FCC 7080bde8


Sub_020A6FD0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020A6FD0, 0xB8 bytes
; calls: Sub_020A6890, Sub_020A67D4, Memset_020A67E8, Sub_020A80D8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020A6FD0 f8472de9
	sub      sp, sp, #4               ; 020A6FD4 04d04de2
	mov      r7, r1                   ; 020A6FD8 0170a0e1
	mov      r6, r2                   ; 020A6FDC 0260a0e1
	mov      r5, r3                   ; 020A6FE0 0350a0e1
	bl       Sub_020A6890             ; 020A6FE4 29feffeb
	mov      r4, r0                   ; 020A6FE8 0040a0e1
	mov      sl, #0                   ; 020A6FEC 00a0a0e3
	add      sb, r4, #4               ; 020A6FF0 049084e2
	mov      r8, #0x88                ; 020A6FF4 8880a0e3
.loc_020A6FF8:
	mla      r0, sl, r8, sb           ; 020A6FF8 9a9820e0
	bl       Sub_020A67D4             ; 020A6FFC f4fdffeb
	add      sl, sl, #1               ; 020A7000 01a08ae2
	cmp      sl, #0x30                ; 020A7004 30005ae3
	blt      .loc_020A6FF8            ; 020A7008 faffffba
	add      r0, r4, #0x184           ; 020A700C 610f84e2
	add      r0, r0, #0x1800          ; 020A7010 060b80e2
	bl       Memset_020A67E8          ; 020A7014 f3fdffeb
	mov      r8, #0                   ; 020A7018 0080a0e3
	mov      r0, #6                   ; 020A701C 0600a0e3
.loc_020A7020:
	mul      r3, r8, r0               ; 020A7020 980003e0
	ldrsh    r2, [r7, r3]             ; 020A7024 f32097e1
	add      r1, r4, r3               ; 020A7028 031084e0
	add      r1, r1, #0x1900          ; 020A702C 191c81e2
	strh     r2, [r1, #0x84]          ; 020A7030 b428c1e1
	add      r3, r7, r3               ; 020A7034 033087e0
	ldrsh    r2, [r3, #2]             ; 020A7038 f220d3e1
	add      r8, r8, #1               ; 020A703C 018088e2
	cmp      r8, #0x28                ; 020A7040 280058e3
	strh     r2, [r1, #0x86]          ; 020A7044 b628c1e1
	ldrsh    r2, [r3, #4]             ; 020A7048 f420d3e1
	strh     r2, [r1, #0x88]          ; 020A704C b828c1e1
	blt      .loc_020A7020            ; 020A7050 f2ffffba
	mov      r8, #0                   ; 020A7054 0080a0e3
.loc_020A7058:
	mov      r0, r4                   ; 020A7058 0400a0e1
	mov      r1, r7                   ; 020A705C 0710a0e1
	mov      r2, r8                   ; 020A7060 0820a0e1
	mov      r3, r6                   ; 020A7064 0630a0e1
	str      r5, [sp]                 ; 020A7068 00508de5
	bl       Sub_020A80D8             ; 020A706C 190400eb
	add      r8, r8, #1               ; 020A7070 018088e2
	cmp      r8, #0x30                ; 020A7074 300058e3
	blt      .loc_020A7058            ; 020A7078 f6ffffba
	mov      r0, r4                   ; 020A707C 0400a0e1
	add      sp, sp, #4               ; 020A7080 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020A7084 f887bde8


PartySub_020A7088::
; Uses multiply instructions
; arm at 0x020A7088, 0x50 bytes
; calls: Sub_020A67B4, Memset_020A67E8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A7088 10402de9
	cmp      r1, #0x30                ; 020A708C 300051e3
	movhs    r0, #0                   ; 020A7090 0000a023
	pophs    {r4, pc}                 ; 020A7094 1080bd28
	add      r2, r0, #4               ; 020A7098 042080e2
	mov      r0, #0x88                ; 020A709C 8800a0e3
	mla      r4, r1, r0, r2           ; 020A70A0 912024e0
	mov      r0, r4                   ; 020A70A4 0400a0e1
	bl       Sub_020A67B4             ; 020A70A8 c1fdffeb
	cmp      r0, #0                   ; 020A70AC 000050e3
	moveq    r0, #0                   ; 020A70B0 0000a003
	popeq    {r4, pc}                 ; 020A70B4 1080bd08
	ldr      r0, [r4, #8]             ; 020A70B8 080094e5
	tst      r0, #0x80                ; 020A70BC 800010e3
	moveq    r0, #0                   ; 020A70C0 0000a003
	popeq    {r4, pc}                 ; 020A70C4 1080bd08
	ldr      r0, [r4, #0x80]          ; 020A70C8 800094e5
	bl       Memset_020A67E8          ; 020A70CC c5fdffeb
	mov      r0, #1                   ; 020A70D0 0100a0e3
	pop      {r4, pc}                 ; 020A70D4 1080bde8


ScriptSub_020A70D8::
; Uses multiply instructions
; arm at 0x020A70D8, 0x4C bytes
; calls: Sub_020A67B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A70D8 38402de9
	mov      r5, r2                   ; 020A70DC 0250a0e1
	cmp      r1, #0x30                ; 020A70E0 300051e3
	movhs    r0, #0                   ; 020A70E4 0000a023
	pophs    {r3, r4, r5, pc}         ; 020A70E8 3880bd28
	add      r2, r0, #4               ; 020A70EC 042080e2
	mov      r0, #0x88                ; 020A70F0 8800a0e3
	mla      r4, r1, r0, r2           ; 020A70F4 912024e0
	mov      r0, r4                   ; 020A70F8 0400a0e1
	bl       Sub_020A67B4             ; 020A70FC acfdffeb
	cmp      r0, #0                   ; 020A7100 000050e3
	moveq    r0, #0                   ; 020A7104 0000a003
	popeq    {r3, r4, r5, pc}         ; 020A7108 3880bd08
	ldr      r0, [r4, #8]             ; 020A710C 080094e5
	tst      r0, #0x10                ; 020A7110 100010e3
	moveq    r0, #0                   ; 020A7114 0000a003
	strne    r5, [r4, #0x78]          ; 020A7118 78508415
	movne    r0, #1                   ; 020A711C 0100a013
	pop      {r3, r4, r5, pc}         ; 020A7120 3880bde8


Sub_020A7124::
; General logic (not yet identified)
; arm at 0x020A7124, 0x2C bytes
; calls: RandRange
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A7124 10402de9
	mov      r4, r0                   ; 020A7128 0040a0e1
	ldr      r0, [r4, #8]             ; 020A712C 080094e5
	tst      r1, #0x4000              ; 020A7130 010911e3
	orr      r0, r0, r1               ; 020A7134 010080e1
	str      r0, [r4, #8]             ; 020A7138 080084e5
	popeq    {r4, pc}                 ; 020A713C 1080bd08
	mov      r0, #0x12c               ; 020A7140 4b0fa0e3
	bl       RandRange                ; 020A7144 2a48ffeb
	str      r0, [r4, #0x84]          ; 020A7148 840084e5
	pop      {r4, pc}                 ; 020A714C 1080bde8


Sub_020A7150::
; Leaf function (calls nothing)
; arm at 0x020A7150, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #8]             ; 020A7150 082090e5
	mvn      r1, r1                   ; 020A7154 0110e0e1
	and      r1, r2, r1               ; 020A7158 011002e0
	str      r1, [r0, #8]             ; 020A715C 081080e5
	bx       lr                       ; 020A7160 1eff2fe1


Sub_020A7164::
; Uses multiply instructions
; arm at 0x020A7164, 0xF4 bytes
; calls: Sub_020A67B4, Memcpy_020A65E4, Math_0200144C, Sub_02001330, Memcpy_020016FC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A7164 70402de9
	sub      sp, sp, #0x18            ; 020A7168 18d04de2
	mov      r5, r0                   ; 020A716C 0050a0e1
	mov      r6, r1                   ; 020A7170 0160a0e1
	mov      r4, r2                   ; 020A7174 0240a0e1
	bl       Sub_020A67B4             ; 020A7178 8dfdffeb
	cmp      r0, #0                   ; 020A717C 000050e3
	beq      .loc_020A7194            ; 020A7180 0300000a
	mov      r0, r6                   ; 020A7184 0600a0e1
	bl       Sub_020A67B4             ; 020A7188 89fdffeb
	cmp      r0, #0                   ; 020A718C 000050e3
	bne      .loc_020A71A0            ; 020A7190 0200001a
.loc_020A7194:
	add      sp, sp, #0x18            ; 020A7194 18d08de2
	mov      r0, #0                   ; 020A7198 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020A719C 7080bde8
.loc_020A71A0:
	ldr      r0, [r5, #8]             ; 020A71A0 080095e5
	tst      r0, #0x20                ; 020A71A4 200010e3
	addne    sp, sp, #0x18            ; 020A71A8 18d08d12
	mov      r0, #0                   ; 020A71AC 0000a0e3
	popne    {r4, r5, r6, pc}         ; 020A71B0 7080bd18
	ldr      r2, [r6, #0x28]          ; 020A71B4 282096e5
	ldr      r1, [r5, #0x28]          ; 020A71B8 281095e5
	str      r0, [sp, #0x14]          ; 020A71BC 14008de5
	subs     r3, r2, r1               ; 020A71C0 013052e0
	ldr      r2, [r6, #0x2c]          ; 020A71C4 2c2096e5
	ldr      r1, [r5, #0x2c]          ; 020A71C8 2c1095e5
	str      r3, [sp, #0xc]           ; 020A71CC 0c308de5
	sub      r1, r2, r1               ; 020A71D0 011042e0
	str      r1, [sp, #0x10]          ; 020A71D4 10108de5
	bne      .loc_020A71E8            ; 020A71D8 0200001a
	cmp      r1, #0                   ; 020A71DC 000051e3
	addeq    sp, sp, #0x18            ; 020A71E0 18d08d02
	popeq    {r4, r5, r6, pc}         ; 020A71E4 7080bd08
.loc_020A71E8:
	add      r6, sp, #0               ; 020A71E8 00608de2
	ldr      r0, [r5, #0x40]          ; 020A71EC 400095e5
	mov      r1, r6                   ; 020A71F0 0610a0e1
	bl       Memcpy_020A65E4          ; 020A71F4 fafcffeb
	add      r5, sp, #0xc             ; 020A71F8 0c508de2
	mov      r0, r5                   ; 020A71FC 0500a0e1
	mov      r1, r5                   ; 020A7200 0510a0e1
	bl       Math_0200144C            ; 020A7204 9068fdeb
	mov      r0, r6                   ; 020A7208 0600a0e1
	mov      r1, r6                   ; 020A720C 0610a0e1
	bl       Math_0200144C            ; 020A7210 8d68fdeb
	mov      r0, r5                   ; 020A7214 0500a0e1
	mov      r1, r6                   ; 020A7218 0610a0e1
	bl       Sub_02001330             ; 020A721C 4368fdeb
	bl       Memcpy_020016FC          ; 020A7220 3569fdeb
	lsl      r2, r4, #0xe             ; 020A7224 0427a0e1
	ldr      r3, [pc, #0x24]          ; 020A7228 24309fe5
	lsr      r1, r2, #0x1f            ; 020A722C a21fa0e1
	smull    r2, r5, r3, r2           ; 020A7230 9322c5e0
	add      r5, r5, r4, lsl #14      ; 020A7234 045785e0
	add      r5, r1, r5, asr #6       ; 020A7238 455381e0
	lsl      r1, r5, #0x10            ; 020A723C 0518a0e1
	cmp      r0, r1, lsr #16          ; 020A7240 210850e1
	movlo    r0, #1                   ; 020A7244 0100a033
	movhs    r0, #0                   ; 020A7248 0000a023
	add      sp, sp, #0x18            ; 020A724C 18d08de2
	pop      {r4, r5, r6, pc}         ; 020A7250 7080bde8
	.word    0xB60B60B7          ; 020A7254


Sub_020A7258::
; General logic (not yet identified)
; arm at 0x020A7258, 0xEC bytes
; calls: Sub_020A67B4, Sub_020A650C, Sub_020A6578, Sub_020A64B4
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A7258 70402de9
	mov      r5, r0                   ; 020A725C 0050a0e1
	mov      r4, r1                   ; 020A7260 0140a0e1
	mov      r6, r2                   ; 020A7264 0260a0e1
	bl       Sub_020A67B4             ; 020A7268 51fdffeb
	cmp      r0, #0                   ; 020A726C 000050e3
	moveq    r0, #0                   ; 020A7270 0000a003
	popeq    {r4, r5, r6, pc}         ; 020A7274 7080bd08
	mvn      r0, #0                   ; 020A7278 0000e0e3
	cmp      r4, r0                   ; 020A727C 000054e1
	cmpeq    r6, r0                   ; 020A7280 00005601
	bne      .loc_020A72B4            ; 020A7284 0a00001a
	ldrsh    r0, [r5, #0x5a]          ; 020A7288 fa05d5e1
	bl       Sub_020A650C             ; 020A728C 9efcffeb
	ldr      r1, [r5, #8]             ; 020A7290 081095e5
	str      r0, [r5, #0x40]          ; 020A7294 400085e5
	cmp      r0, #0                   ; 020A7298 000050e3
	movlt    r0, #4                   ; 020A729C 0400a0b3
	bic      r1, r1, #0x20            ; 020A72A0 2010c1e3
	strlt    r0, [r5, #0x40]          ; 020A72A4 400085b5
	mov      r0, #1                   ; 020A72A8 0100a0e3
	str      r1, [r5, #8]             ; 020A72AC 081085e5
	pop      {r4, r5, r6, pc}         ; 020A72B0 7080bde8
.loc_020A72B4:
	cmp      r4, #8                   ; 020A72B4 080054e3
	blo      .loc_020A72E0            ; 020A72B8 0800003a
	ldrh     r0, [r5, #0x58]          ; 020A72BC b805d5e1
	tst      r0, #1                   ; 020A72C0 010010e3
	beq      .loc_020A72D0            ; 020A72C4 0100000a
	ldrsh    r0, [r5, #0x5a]          ; 020A72C8 fa05d5e1
	b        .loc_020A72D4            ; 020A72CC 000000ea
.loc_020A72D0:
	ldr      r0, [r5, #0x44]          ; 020A72D0 440095e5
.loc_020A72D4:
	bl       Sub_020A650C             ; 020A72D4 8cfcffeb
	movs     r4, r0                   ; 020A72D8 0040b0e1
	movmi    r4, #4                   ; 020A72DC 0440a043
.loc_020A72E0:
	cmp      r6, #0                   ; 020A72E0 000056e3
	bge      .loc_020A730C            ; 020A72E4 080000aa
	ldrh     r0, [r5, #0x58]          ; 020A72E8 b805d5e1
	tst      r0, #1                   ; 020A72EC 010010e3
	beq      .loc_020A72FC            ; 020A72F0 0100000a
	ldrsh    r0, [r5, #0x5a]          ; 020A72F4 fa05d5e1
	b        .loc_020A7300            ; 020A72F8 000000ea
.loc_020A72FC:
	ldr      r0, [r5, #0x44]          ; 020A72FC 440095e5
.loc_020A7300:
	bl       Sub_020A6578             ; 020A7300 9cfcffeb
	movs     r6, r0                   ; 020A7304 0060b0e1
	movmi    r6, #1                   ; 020A7308 0160a043
.loc_020A730C:
	ldrh     r1, [r5, #0x58]          ; 020A730C b815d5e1
	ldr      r2, [r5, #8]             ; 020A7310 082095e5
	mov      r0, r6                   ; 020A7314 0600a0e1
	orr      r3, r2, #0x20            ; 020A7318 203082e3
	orr      r2, r1, #1               ; 020A731C 012081e3
	mov      r1, r4                   ; 020A7320 0410a0e1
	str      r3, [r5, #8]             ; 020A7324 083085e5
	strh     r2, [r5, #0x58]          ; 020A7328 b825c5e1
	bl       Sub_020A64B4             ; 020A732C 60fcffeb
	mvn      r1, #0                   ; 020A7330 0010e0e3
	strh     r0, [r5, #0x5a]          ; 020A7334 ba05c5e1
	strh     r1, [r5, #0x5c]          ; 020A7338 bc15c5e1
	mov      r0, #1                   ; 020A733C 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020A7340 7080bde8


ActorSub_020A7344::
; General logic (not yet identified)
; arm at 0x020A7344, 0x2C bytes
; calls: Memcpy_020A664C, Sub_020A7258
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020A7344 38402de9
	mov      r5, r0                   ; 020A7348 0050a0e1
	mov      r0, r1                   ; 020A734C 0100a0e1
	mov      r4, r3                   ; 020A7350 0340a0e1
	mov      r1, r2                   ; 020A7354 0210a0e1
	bl       Memcpy_020A664C          ; 020A7358 bbfcffeb
	mov      r1, r0                   ; 020A735C 0010a0e1
	mov      r0, r5                   ; 020A7360 0500a0e1
	mov      r2, r4                   ; 020A7364 0420a0e1
	bl       Sub_020A7258             ; 020A7368 baffffeb
	pop      {r3, r4, r5, pc}         ; 020A736C 3880bde8


ActorSub_020A7370::
; General logic (not yet identified)
; arm at 0x020A7370, 0x48 bytes
; calls: Sub_020A67B4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A7370 70402de9
	mov      r6, r0                   ; 020A7374 0060a0e1
	mov      r5, r1                   ; 020A7378 0150a0e1
	mov      r4, r2                   ; 020A737C 0240a0e1
	bl       Sub_020A67B4             ; 020A7380 0bfdffeb
	cmp      r0, #0                   ; 020A7384 000050e3
	moveq    r0, #0                   ; 020A7388 0000a003
	popeq    {r4, r5, r6, pc}         ; 020A738C 7080bd08
	ldrh     r0, [r6, #0x58]          ; 020A7390 b805d6e1
	ldr      r1, [r6, #8]             ; 020A7394 081096e5
	strh     r5, [r6, #0x5a]          ; 020A7398 ba55c6e1
	orr      r1, r1, #0x20            ; 020A739C 201081e3
	orr      r0, r0, #1               ; 020A73A0 010080e3
	str      r1, [r6, #8]             ; 020A73A4 081086e5
	strh     r0, [r6, #0x58]          ; 020A73A8 b805c6e1
	strh     r4, [r6, #0x5c]          ; 020A73AC bc45c6e1
	mov      r0, #1                   ; 020A73B0 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020A73B4 7080bde8


ActorStartMove::
; Uses multiply instructions
; arm at 0x020A73B8, 0xF0 bytes, class: math
; calls: Sub_020A67B4, Math_0200144C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020A73B8 f0402de9
	sub      sp, sp, #0xc             ; 020A73BC 0cd04de2
	mov      r6, r0                   ; 020A73C0 0060a0e1
	mov      r7, r1                   ; 020A73C4 0170a0e1
	mov      r5, r2                   ; 020A73C8 0250a0e1
	mov      r4, r3                   ; 020A73CC 0340a0e1
	bl       Sub_020A67B4             ; 020A73D0 f7fcffeb
	cmp      r0, #0                   ; 020A73D4 000050e3
	addeq    sp, sp, #0xc             ; 020A73D8 0cd08d02
	moveq    r0, #0                   ; 020A73DC 0000a003
	popeq    {r4, r5, r6, r7, pc}     ; 020A73E0 f080bd08
	ldr      r0, [r6, #0x28]          ; 020A73E4 280096e5
	lsl      r3, r7, #0xc             ; 020A73E8 0736a0e1
	cmp      r0, r7, lsl #12          ; 020A73EC 070650e1
	ldreq    r0, [r6, #0x2c]          ; 020A73F0 2c009605
	cmpeq    r0, r5, lsl #12          ; 020A73F4 05065001
	addeq    sp, sp, #0xc             ; 020A73F8 0cd08d02
	moveq    r0, #1                   ; 020A73FC 0100a003
	popeq    {r4, r5, r6, r7, pc}     ; 020A7400 f080bd08
	ldrh     r2, [r6, #0x58]          ; 020A7404 b825d6e1
	lsl      r1, r5, #0xc             ; 020A7408 0516a0e1
	ldr      r0, [r6, #0x28]          ; 020A740C 280096e5
	orr      r2, r2, #2               ; 020A7410 022082e3
	strh     r2, [r6, #0x58]          ; 020A7414 b825c6e1
	str      r3, [r6, #0x60]          ; 020A7418 603086e5
	str      r1, [r6, #0x64]          ; 020A741C 641086e5
	subs     r0, r3, r0               ; 020A7420 000053e0
	str      r0, [sp]                 ; 020A7424 00008de5
	rsbmi    r0, r0, #0               ; 020A7428 00006042
	strmi    r0, [sp]                 ; 020A742C 00008d45
	ldr      r1, [r6, #0x64]          ; 020A7430 641096e5
	ldr      r0, [r6, #0x2c]          ; 020A7434 2c0096e5
	mov      r5, #0                   ; 020A7438 0050a0e3
	subs     r0, r1, r0               ; 020A743C 000051e0
	str      r0, [sp, #4]             ; 020A7440 04008de5
	rsbmi    r0, r0, #0               ; 020A7444 00006042
	strmi    r0, [sp, #4]             ; 020A7448 04008d45
	add      r0, sp, #0               ; 020A744C 00008de2
	mov      r1, r0                   ; 020A7450 0010a0e1
	str      r5, [sp, #8]             ; 020A7454 08508de5
	bl       Math_0200144C            ; 020A7458 fb67fdeb
	cmp      r4, #0                   ; 020A745C 000054e3
	ldr      r1, [sp]                 ; 020A7460 00109de5
	movlt    r4, r5                   ; 020A7464 0540a0b1
	smull    r3, r2, r1, r4           ; 020A7468 9134c2e0
	adds     r3, r3, #0x800           ; 020A746C 023b93e2
	adc      r1, r2, #0               ; 020A7470 0010a2e2
	lsr      r2, r3, #0xc             ; 020A7474 2326a0e1
	orr      r2, r2, r1, lsl #20      ; 020A7478 012a82e1
	str      r2, [r6, #0x68]          ; 020A747C 682086e5
	ldr      r1, [sp, #4]             ; 020A7480 04109de5
	mov      r0, #1                   ; 020A7484 0100a0e3
	smull    r3, r2, r1, r4           ; 020A7488 9134c2e0
	adds     r3, r3, #0x800           ; 020A748C 023b93e2
	adc      r1, r2, #0               ; 020A7490 0010a2e2
	lsr      r2, r3, #0xc             ; 020A7494 2326a0e1
	orr      r2, r2, r1, lsl #20      ; 020A7498 012a82e1
	str      r2, [r6, #0x6c]          ; 020A749C 6c2086e5
	add      sp, sp, #0xc             ; 020A74A0 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020A74A4 f080bde8


Sub_020A74A8::
; General logic (not yet identified)
; arm at 0x020A74A8, 0x58 bytes
; calls: Sub_020A67B4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A74A8 10402de9
	mov      r4, r0                   ; 020A74AC 0040a0e1
	bl       Sub_020A67B4             ; 020A74B0 bffcffeb
	cmp      r0, #0                   ; 020A74B4 000050e3
	moveq    r0, #0                   ; 020A74B8 0000a003
	popeq    {r4, pc}                 ; 020A74BC 1080bd08
	ldrh     r3, [r4, #0x58]          ; 020A74C0 b835d4e1
	ldr      r0, [pc, #0x2c]          ; 020A74C4 2c009fe5
	ldr      r2, [r4, #0x28]          ; 020A74C8 282094e5
	ldr      r1, [r4, #0x2c]          ; 020A74CC 2c1094e5
	and      ip, r3, r0               ; 020A74D0 00c003e0
	ldr      r3, [r4, #0x1c]          ; 020A74D4 1c3094e5
	ldr      r0, [pc, #0x1c]          ; 020A74D8 1c009fe5
	strh     ip, [r4, #0x58]          ; 020A74DC b8c5c4e1
	and      r0, r3, r0               ; 020A74E0 000003e0
	str      r0, [r4, #0x1c]          ; 020A74E4 1c0084e5
	str      r2, [r4, #0x30]          ; 020A74E8 302084e5
	str      r1, [r4, #0x34]          ; 020A74EC 341084e5
	mov      r0, #1                   ; 020A74F0 0100a0e3
	pop      {r4, pc}                 ; 020A74F4 1080bde8
	.word    0x0000FFFD          ; 020A74F8
	.word    0xFFFEFFFC          ; 020A74FC


ActorSub_020A7500::
; General logic (not yet identified)
; arm at 0x020A7500, 0x48 bytes
; calls: Sub_020A67B4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020A7500 70402de9
	mov      r6, r0                   ; 020A7504 0060a0e1
	mov      r5, r1                   ; 020A7508 0150a0e1
	mov      r4, r2                   ; 020A750C 0240a0e1
	bl       Sub_020A67B4             ; 020A7510 a7fcffeb
	cmp      r0, #0                   ; 020A7514 000050e3
	moveq    r0, #0                   ; 020A7518 0000a003
	popeq    {r4, r5, r6, pc}         ; 020A751C 7080bd08
	cmp      r5, #0                   ; 020A7520 000055e3
	ldrne    r0, [r6, #0x28]          ; 020A7524 28009615
	asrne    r0, r0, #0xc             ; 020A7528 4006a011
	strne    r0, [r5]                 ; 020A752C 00008515
	cmp      r4, #0                   ; 020A7530 000054e3
	ldrne    r0, [r6, #0x2c]          ; 020A7534 2c009615
	asrne    r0, r0, #0xc             ; 020A7538 4006a011
	strne    r0, [r4]                 ; 020A753C 00008415
	mov      r0, #1                   ; 020A7540 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020A7544 7080bde8


ActorSub_020A7548::
; General logic (not yet identified)
; arm at 0x020A7548, 0x24 bytes
; calls: Sub_020A67B4, Sub_020A650C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A7548 10402de9
	mov      r4, r0                   ; 020A754C 0040a0e1
	bl       Sub_020A67B4             ; 020A7550 97fcffeb
	cmp      r0, #0                   ; 020A7554 000050e3
	mvneq    r0, #0                   ; 020A7558 0000e003
	popeq    {r4, pc}                 ; 020A755C 1080bd08
	ldr      r0, [r4, #0x44]          ; 020A7560 440094e5
	bl       Sub_020A650C             ; 020A7564 e8fbffeb
	pop      {r4, pc}                 ; 020A7568 1080bde8


ActorSub_020A756C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020A756C, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020A756C 00c09fe5
	bx       ip                       ; 020A7570 1cff2fe1
	; func pointer -> Sub_020A7E7C
	.word    0x020A7E7C          ; 020A7574


ActorSub_020A7578::
; General logic (not yet identified)
; arm at 0x020A7578, 0x2C bytes
; calls: Sub_020A67B4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A7578 10402de9
	mov      r4, r0                   ; 020A757C 0040a0e1
	bl       Sub_020A67B4             ; 020A7580 8bfcffeb
	cmp      r0, #0                   ; 020A7584 000050e3
	moveq    r0, #1                   ; 020A7588 0100a003
	popeq    {r4, pc}                 ; 020A758C 1080bd08
	ldr      r0, [r4, #0x18]          ; 020A7590 180094e5
	cmn      r0, #1                   ; 020A7594 010070e3
	moveq    r0, #1                   ; 020A7598 0100a003
	movne    r0, #0                   ; 020A759C 0000a013
	pop      {r4, pc}                 ; 020A75A0 1080bde8


ChrShowShadow::
; General logic (not yet identified)
; arm at 0x020A75A4, 0x74 bytes
; calls: ObjFlagsSet, ObjFlagsClear
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A75A4 10402de9
	movs     r4, r0                   ; 020A75A8 0040b0e1
	moveq    r0, #0                   ; 020A75AC 0000a003
	popeq    {r4, pc}                 ; 020A75B0 1080bd08
	cmp      r1, #0                   ; 020A75B4 000051e3
	ldr      r0, [r4, #0x1c]          ; 020A75B8 1c0094e5
	bne      .loc_020A75E8            ; 020A75BC 0900001a
	tst      r0, #0x20                ; 020A75C0 200010e3
	bne      .loc_020A7610            ; 020A75C4 1100001a
	ldr      r0, [r4, #0x14]          ; 020A75C8 140094e5
	cmn      r0, #1                   ; 020A75CC 010070e3
	beq      .loc_020A75DC            ; 020A75D0 0100000a
	mov      r1, #2                   ; 020A75D4 0210a0e3
	bl       ObjFlagsSet              ; 020A75D8 a976ffeb
.loc_020A75DC:
	ldr      r0, [r4, #0x1c]          ; 020A75DC 1c0094e5
	orr      r0, r0, #0x20            ; 020A75E0 200080e3
	b        .loc_020A760C            ; 020A75E4 080000ea
.loc_020A75E8:
	tst      r0, #0x20                ; 020A75E8 200010e3
	beq      .loc_020A7610            ; 020A75EC 0700000a
	ldr      r0, [r4, #0x14]          ; 020A75F0 140094e5
	cmn      r0, #1                   ; 020A75F4 010070e3
	beq      .loc_020A7604            ; 020A75F8 0100000a
	mov      r1, #2                   ; 020A75FC 0210a0e3
	bl       ObjFlagsClear            ; 020A7600 a976ffeb
.loc_020A7604:
	ldr      r0, [r4, #0x1c]          ; 020A7604 1c0094e5
	bic      r0, r0, #0x20            ; 020A7608 2000c0e3
.loc_020A760C:
	str      r0, [r4, #0x1c]          ; 020A760C 1c0084e5
.loc_020A7610:
	mov      r0, #1                   ; 020A7610 0100a0e3
	pop      {r4, pc}                 ; 020A7614 1080bde8


ChrShow::
; General logic (not yet identified)
; arm at 0x020A7618, 0x7C bytes
; calls: ObjFlagsSet, ObjFlagsClear
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020A7618 10402de9
	movs     r4, r0                   ; 020A761C 0040b0e1
	moveq    r0, #0                   ; 020A7620 0000a003
	popeq    {r4, pc}                 ; 020A7624 1080bd08
	cmp      r1, #0                   ; 020A7628 000051e3
	ldr      r0, [r4, #0x1c]          ; 020A762C 1c0094e5
	bne      .loc_020A7660            ; 020A7630 0a00001a
	tst      r0, #0x40                ; 020A7634 400010e3
	bne      .loc_020A768C            ; 020A7638 1300001a
	ldr      r0, [r4, #0x14]          ; 020A763C 140094e5
	cmn      r0, #1                   ; 020A7640 010070e3
	beq      .loc_020A7654            ; 020A7644 0200000a
	ldr      r0, [r4, #0x10]          ; 020A7648 100094e5
	mov      r1, #2                   ; 020A764C 0210a0e3
	bl       ObjFlagsSet              ; 020A7650 8b76ffeb
.loc_020A7654:
	ldr      r0, [r4, #0x1c]          ; 020A7654 1c0094e5
	orr      r0, r0, #0x40            ; 020A7658 400080e3
	b        .loc_020A7688            ; 020A765C 090000ea
.loc_020A7660:
	tst      r0, #0x40                ; 020A7660 400010e3
	beq      .loc_020A768C            ; 020A7664 0800000a
	ldr      r0, [r4, #0x14]          ; 020A7668 140094e5
	cmn      r0, #1                   ; 020A766C 010070e3
	beq      .loc_020A7680            ; 020A7670 0200000a
	ldr      r0, [r4, #0x10]          ; 020A7674 100094e5
	mov      r1, #2                   ; 020A7678 0210a0e3
	bl       ObjFlagsClear            ; 020A767C 8a76ffeb
.loc_020A7680:
	ldr      r0, [r4, #0x1c]          ; 020A7680 1c0094e5
	bic      r0, r0, #0x40            ; 020A7684 4000c0e3
.loc_020A7688:
	str      r0, [r4, #0x1c]          ; 020A7688 1c0084e5
.loc_020A768C:
	mov      r0, #1                   ; 020A768C 0100a0e3
	pop      {r4, pc}                 ; 020A7690 1080bde8


ActorSub_020A7694::
; General logic (not yet identified)
; arm at 0x020A7694, 0xC4 bytes
; calls: ChrGet, PaletteFlashStart
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020A7694 f0432de9
	sub      sp, sp, #0xc             ; 020A7698 0cd04de2
	mov      sb, r0                   ; 020A769C 0090a0e1
	mov      r8, r1                   ; 020A76A0 0180a0e1
	mov      r7, r2                   ; 020A76A4 0270a0e1
	mov      r6, r3                   ; 020A76A8 0360a0e1
	mov      r5, #0                   ; 020A76AC 0050a0e3
	bl       ChrGet                   ; 020A76B0 9afcffeb
	movs     r4, r0                   ; 020A76B4 0040b0e1
	addeq    sp, sp, #0xc             ; 020A76B8 0cd08d02
	moveq    r0, r5                   ; 020A76BC 0500a001
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 020A76C0 f083bd08
	ldr      r0, [r4, #0x50]          ; 020A76C4 500094e5
	cmp      r0, #0                   ; 020A76C8 000050e3
	addne    sp, sp, #0xc             ; 020A76CC 0cd08d12
	movne    r0, r5                   ; 020A76D0 0500a011
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 020A76D4 f083bd18
	lsr      r2, r8, #0x1f            ; 020A76D8 a82fa0e1
	asr      r0, r8, #2               ; 020A76DC 4801a0e1
	rsb      r1, r2, r8, lsl #29      ; 020A76E0 881e62e0
	add      r0, r8, r0, lsr #29      ; 020A76E4 a00e88e0
	add      r1, r2, r1, ror #29      ; 020A76E8 e11e82e0
	asr      r2, r0, #3               ; 020A76EC c021a0e1
	lsl      r0, r1, #1               ; 020A76F0 8100a0e1
	and      r1, r2, #0xff            ; 020A76F4 ff1002e2
	and      r2, r0, #0xff            ; 020A76F8 ff2000e2
	lsl      r0, r1, #8               ; 020A76FC 0104a0e1
	ldr      r3, [sb]                 ; 020A7700 003099e5
	ldr      r1, [pc, #0x48]          ; 020A7704 48109fe5
	cmp      r3, #1                   ; 020A7708 010053e3
	lsl      r3, r6, #0xc             ; 020A770C 0636a0e1
	str      r1, [sp]                 ; 020A7710 00108de5
	add      r0, r0, #0x100           ; 020A7714 010c80e2
	str      r3, [sp, #4]             ; 020A7718 04308de5
	ldr      r6, [sp, #0x28]          ; 020A771C 28609de5
	moveq    r5, #2                   ; 020A7720 0250a003
	lsl      r1, r0, #0x10            ; 020A7724 0018a0e1
	lsl      r2, r2, #4               ; 020A7728 0222a0e1
	add      r1, r2, r1, lsr #16      ; 020A772C 211882e0
	mov      r0, r5                   ; 020A7730 0500a0e1
	mov      r3, r7                   ; 020A7734 0730a0e1
	mov      r2, #0x20                ; 020A7738 2020a0e3
	str      r6, [sp, #8]             ; 020A773C 08608de5
	bl       PaletteFlashStart        ; 020A7740 de8dffeb
	str      r0, [r4, #0x50]          ; 020A7744 500084e5
	mov      r0, #1                   ; 020A7748 0100a0e3
	add      sp, sp, #0xc             ; 020A774C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020A7750 f083bde8
	.word    0x00007FFF          ; 020A7754


ActorSub_020A7758::
; General logic (not yet identified)
; arm at 0x020A7758, 0x28 bytes
; calls: ChrGet
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020A7758 08402de9
	bl       ChrGet                   ; 020A775C 6ffcffeb
	cmp      r0, #0                   ; 020A7760 000050e3
	moveq    r0, #1                   ; 020A7764 0100a003
	popeq    {r3, pc}                 ; 020A7768 0880bd08
	ldr      r0, [r0, #0x50]          ; 020A776C 500090e5
	cmp      r0, #0                   ; 020A7770 000050e3
	moveq    r0, #1                   ; 020A7774 0100a003
	movne    r0, #0                   ; 020A7778 0000a013
	pop      {r3, pc}                 ; 020A777C 0880bde8


CacheMpu_020A7780::
; Contains a loop
; arm at 0x020A7780, 0x74 bytes, class: cache_mpu
; calls: ChrGet, CacheMpu_020852CC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020A7780 f8432de9
	movs     r8, r1                   ; 020A7784 0180b0e1
	movmi    r8, #0                   ; 020A7788 0080a043
	movmi    r5, #0x30                ; 020A778C 3050a043
	addpl    r5, r8, #1               ; 020A7790 01508852
	mov      sb, r0                   ; 020A7794 0090a0e1
	mov      r7, r2                   ; 020A7798 0270a0e1
	mov      r6, r3                   ; 020A779C 0360a0e1
	cmp      r8, r5                   ; 020A77A0 050058e1
	bge      .loc_020A77EC            ; 020A77A4 100000aa
	mvn      r4, #0                   ; 020A77A8 0040e0e3
.loc_020A77AC:
	mov      r0, sb                   ; 020A77AC 0900a0e1
	mov      r1, r8                   ; 020A77B0 0810a0e1
	bl       ChrGet                   ; 020A77B4 59fcffeb
	cmp      r0, #0                   ; 020A77B8 000050e3
	ldrne    r0, [r0, #0x10]          ; 020A77BC 10009015
	cmpne    r0, r4                   ; 020A77C0 04005011
	beq      .loc_020A77E0            ; 020A77C4 0500000a
	mov      r1, r7                   ; 020A77C8 0710a0e1
	mov      r2, r6                   ; 020A77CC 0620a0e1
	bl       CacheMpu_020852CC        ; 020A77D0 bd76ffeb
	cmp      r0, #0                   ; 020A77D4 000050e3
	movne    r0, r8                   ; 020A77D8 0800a011
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A77DC f883bd18
.loc_020A77E0:
	add      r8, r8, #1               ; 020A77E0 018088e2
	cmp      r8, r5                   ; 020A77E4 050058e1
	blt      .loc_020A77AC            ; 020A77E8 efffffba
.loc_020A77EC:
	mvn      r0, #0                   ; 020A77EC 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020A77F0 f883bde8

