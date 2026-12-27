; display/display_020FA110.s  0x020FA110-0x020FBD1C  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Sub_020FA110::
; General logic (not yet identified)
; arm at 0x020FA110, 0x3BC bytes
; calls: PadGetPressed, Thunk_0207B3A0, ScreenEffectIsIdle, Gx3d_02079980, ScreenEffectStart, Sub_020B8A78, GfxDrawClipped, Sub_021170F0 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020FA110 f0402de9
	sub      sp, sp, #0xc             ; 020FA114 0cd04de2
	mov      r7, #0                   ; 020FA118 0070a0e3
	ldr      r4, [pc, #0x39c]         ; 020FA11C 9c439fe5
	mov      r6, #1                   ; 020FA120 0160a0e3
	mov      r5, r7                   ; 020FA124 0750a0e1
	bl       PadGetPressed            ; 020FA128 a400feeb
	tst      r0, #1                   ; 020FA12C 010010e3
	bne      .loc_020FA13C            ; 020FA130 0100001a
	tst      r0, #8                   ; 020FA134 080010e3
	beq      .loc_020FA140            ; 020FA138 0000000a
.loc_020FA13C:
	mov      r5, #1                   ; 020FA13C 0150a0e3
.loc_020FA140:
	bl       Thunk_0207B3A0           ; 020FA140 9604feeb
	cmp      r0, #1                   ; 020FA144 010050e3
	moveq    r5, #1                   ; 020FA148 0150a003
	cmp      r5, #0                   ; 020FA14C 000055e3
	addeq    sp, sp, #0xc             ; 020FA150 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020FA154 f080bd08
	ldr      r1, [r4, #8]             ; 020FA158 081094e5
	cmp      r1, #0xfa                ; 020FA15C fa0051e3
	bgt      .loc_020FA1A0            ; 020FA160 0e0000ca
	bge      .loc_020FA3D8            ; 020FA164 9b0000aa
	cmp      r1, #0xc8                ; 020FA168 c80051e3
	bgt      .loc_020FA17C            ; 020FA16C 020000ca
	bge      .loc_020FA294            ; 020FA170 470000aa
	add      sp, sp, #0xc             ; 020FA174 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FA178 f080bde8
.loc_020FA17C:
	cmp      r1, #0xe6                ; 020FA17C e60051e3
	bgt      .loc_020FA190            ; 020FA180 020000ca
	beq      .loc_020FA310            ; 020FA184 6100000a
	add      sp, sp, #0xc             ; 020FA188 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FA18C f080bde8
.loc_020FA190:
	cmp      r1, #0xee                ; 020FA190 ee0051e3
	beq      .loc_020FA310            ; 020FA194 5d00000a
	add      sp, sp, #0xc             ; 020FA198 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FA19C f080bde8
.loc_020FA1A0:
	cmp      r1, #0x258               ; 020FA1A0 960f51e3
	bgt      .loc_020FA1C4            ; 020FA1A4 060000ca
	bge      .loc_020FA1F0            ; 020FA1A8 100000aa
	cmp      r1, #0x104               ; 020FA1AC 410f51e3
	addgt    sp, sp, #0xc             ; 020FA1B0 0cd08dc2
	popgt    {r4, r5, r6, r7, pc}     ; 020FA1B4 f080bdc8
	beq      .loc_020FA454            ; 020FA1B8 a500000a
	add      sp, sp, #0xc             ; 020FA1BC 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FA1C0 f080bde8
.loc_020FA1C4:
	ldr      r0, [pc, #0x2f8]         ; 020FA1C4 f8029fe5
	cmp      r1, r0                   ; 020FA1C8 000051e1
	bgt      .loc_020FA1DC            ; 020FA1CC 020000ca
	beq      .loc_020FA258            ; 020FA1D0 2000000a
	add      sp, sp, #0xc             ; 020FA1D4 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FA1D8 f080bde8
.loc_020FA1DC:
	add      r0, r0, #5               ; 020FA1DC 050080e2
	cmp      r1, r0                   ; 020FA1E0 000051e1
	beq      .loc_020FA258            ; 020FA1E4 1b00000a
	add      sp, sp, #0xc             ; 020FA1E8 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FA1EC f080bde8
.loc_020FA1F0:
	mov      r0, r7                   ; 020FA1F0 0700a0e1
	bl       ScreenEffectIsIdle       ; 020FA1F4 c9fdfdeb
	cmp      r0, #0                   ; 020FA1F8 000050e3
	bne      .loc_020FA208            ; 020FA1FC 0100001a
	mov      r0, r7                   ; 020FA200 0700a0e1
	bl       Gx3d_02079980            ; 020FA204 ddfdfdeb
.loc_020FA208:
	mov      r0, r6                   ; 020FA208 0600a0e1
	bl       ScreenEffectIsIdle       ; 020FA20C c3fdfdeb
	cmp      r0, #0                   ; 020FA210 000050e3
	bne      .loc_020FA220            ; 020FA214 0100001a
	mov      r0, r6                   ; 020FA218 0600a0e1
	bl       Gx3d_02079980            ; 020FA21C d7fdfdeb
.loc_020FA220:
	mov      r0, r7                   ; 020FA220 0700a0e1
	mov      r1, r7                   ; 020FA224 0710a0e1
	mov      r2, r6                   ; 020FA228 0620a0e1
	mov      r3, r7                   ; 020FA22C 0730a0e1
	bl       ScreenEffectStart        ; 020FA230 6dfdfdeb
	mov      r0, r6                   ; 020FA234 0600a0e1
	mov      r1, r7                   ; 020FA238 0710a0e1
	mov      r2, r6                   ; 020FA23C 0620a0e1
	mov      r3, r7                   ; 020FA240 0730a0e1
	bl       ScreenEffectStart        ; 020FA244 68fdfdeb
	add      r0, r6, #0x25c           ; 020FA248 970f86e2
	add      sp, sp, #0xc             ; 020FA24C 0cd08de2
	str      r0, [r4, #8]             ; 020FA250 080084e5
	pop      {r4, r5, r6, r7, pc}     ; 020FA254 f080bde8
.loc_020FA258:
	mov      r5, #0x3c                ; 020FA258 3c50a0e3
	mov      r1, r6                   ; 020FA25C 0610a0e1
	mov      r2, r6                   ; 020FA260 0620a0e1
	mov      r3, r5                   ; 020FA264 0530a0e1
	mov      r0, #0                   ; 020FA268 0000a0e3
	bl       ScreenEffectStart        ; 020FA26C 5efdfdeb
	mov      r0, r6                   ; 020FA270 0600a0e1
	mov      r1, r6                   ; 020FA274 0610a0e1
	mov      r2, r6                   ; 020FA278 0620a0e1
	mov      r3, r5                   ; 020FA27C 0530a0e1
	bl       ScreenEffectStart        ; 020FA280 59fdfdeb
	mov      r0, #0x26c               ; 020FA284 9b0fa0e3
	add      sp, sp, #0xc             ; 020FA288 0cd08de2
	str      r0, [r4, #8]             ; 020FA28C 080084e5
	pop      {r4, r5, r6, r7, pc}     ; 020FA290 f080bde8
.loc_020FA294:
	mov      r0, r7                   ; 020FA294 0700a0e1
	bl       ScreenEffectIsIdle       ; 020FA298 a0fdfdeb
	cmp      r0, #0                   ; 020FA29C 000050e3
	bne      .loc_020FA2AC            ; 020FA2A0 0100001a
	mov      r0, r7                   ; 020FA2A4 0700a0e1
	bl       Gx3d_02079980            ; 020FA2A8 b4fdfdeb
.loc_020FA2AC:
	mov      r0, r6                   ; 020FA2AC 0600a0e1
	bl       ScreenEffectIsIdle       ; 020FA2B0 9afdfdeb
	cmp      r0, #0                   ; 020FA2B4 000050e3
	bne      .loc_020FA2C4            ; 020FA2B8 0100001a
	mov      r0, r6                   ; 020FA2BC 0600a0e1
	bl       Gx3d_02079980            ; 020FA2C0 aefdfdeb
.loc_020FA2C4:
	mov      r0, r7                   ; 020FA2C4 0700a0e1
	mov      r1, r7                   ; 020FA2C8 0710a0e1
	mov      r2, r6                   ; 020FA2CC 0620a0e1
	mov      r3, r7                   ; 020FA2D0 0730a0e1
	bl       ScreenEffectStart        ; 020FA2D4 44fdfdeb
	mov      r0, r6                   ; 020FA2D8 0600a0e1
	mov      r1, r7                   ; 020FA2DC 0710a0e1
	mov      r2, r6                   ; 020FA2E0 0620a0e1
	mov      r3, r7                   ; 020FA2E4 0730a0e1
	bl       ScreenEffectStart        ; 020FA2E8 3ffdfdeb
	mov      r1, #0x78                ; 020FA2EC 7810a0e3
	ldr      r0, [pc, #0x1d0]         ; 020FA2F0 d0019fe5
	mov      r2, r7                   ; 020FA2F4 0720a0e1
	sub      r3, r1, #0x79            ; 020FA2F8 793041e2
	bl       Sub_020B8A78             ; 020FA2FC ddf9feeb
	mov      r0, #0xe6                ; 020FA300 e600a0e3
	add      sp, sp, #0xc             ; 020FA304 0cd08de2
	str      r0, [r4, #8]             ; 020FA308 080084e5
	pop      {r4, r5, r6, r7, pc}     ; 020FA30C f080bde8
.loc_020FA310:
	mov      r0, r7                   ; 020FA310 0700a0e1
	bl       ScreenEffectIsIdle       ; 020FA314 81fdfdeb
	cmp      r0, #0                   ; 020FA318 000050e3
	bne      .loc_020FA328            ; 020FA31C 0100001a
	mov      r0, r7                   ; 020FA320 0700a0e1
	bl       Gx3d_02079980            ; 020FA324 95fdfdeb
.loc_020FA328:
	mov      r0, r6                   ; 020FA328 0600a0e1
	bl       ScreenEffectIsIdle       ; 020FA32C 7bfdfdeb
	cmp      r0, #0                   ; 020FA330 000050e3
	bne      .loc_020FA340            ; 020FA334 0100001a
	mov      r0, r6                   ; 020FA338 0600a0e1
	bl       Gx3d_02079980            ; 020FA33C 8ffdfdeb
.loc_020FA340:
	mov      r5, #0x20                ; 020FA340 2050a0e3
	str      r5, [sp]                 ; 020FA344 00508de5
	stmib    sp, {r5, r7}             ; 020FA348 a0008de9
	mov      r0, r7                   ; 020FA34C 0700a0e1
	mov      r1, r6                   ; 020FA350 0610a0e1
	mov      r2, r7                   ; 020FA354 0720a0e1
	mov      r3, r7                   ; 020FA358 0730a0e1
	bl       GfxDrawClipped           ; 020FA35C 640cfeeb
	str      r5, [sp]                 ; 020FA360 00508de5
	mov      r0, r6                   ; 020FA364 0600a0e1
	mov      r1, r6                   ; 020FA368 0610a0e1
	mov      r2, r7                   ; 020FA36C 0720a0e1
	mov      r3, r7                   ; 020FA370 0730a0e1
	stmib    sp, {r5, r7}             ; 020FA374 a0008de9
	bl       GfxDrawClipped           ; 020FA378 5d0cfeeb
	mov      r5, #4                   ; 020FA37C 0450a0e3
	mov      r0, r5                   ; 020FA380 0500a0e1
	bl       Sub_021170F0             ; 020FA384 597300eb
	sub      r5, r5, #5               ; 020FA388 055045e2
	mov      r1, r5                   ; 020FA38C 0510a0e1
	mov      r2, r5                   ; 020FA390 0520a0e1
	mov      r3, r5                   ; 020FA394 0530a0e1
	bl       Sub_020B7EE0             ; 020FA398 d0f6feeb
	mov      r0, #6                   ; 020FA39C 0600a0e3
	bl       Sub_021170F0             ; 020FA3A0 527300eb
	mov      r1, r5                   ; 020FA3A4 0510a0e1
	mov      r2, r5                   ; 020FA3A8 0520a0e1
	mov      r3, r5                   ; 020FA3AC 0530a0e1
	bl       Sub_020B7EE0             ; 020FA3B0 caf6feeb
	ldr      r0, [pc, #0x10c]         ; 020FA3B4 0c019fe5
	mov      r2, r7                   ; 020FA3B8 0720a0e1
	mov      r3, r5                   ; 020FA3BC 0530a0e1
	mov      r1, #0x78                ; 020FA3C0 7810a0e3
	bl       Sub_020B8A78             ; 020FA3C4 abf9feeb
	mov      r0, #0x104               ; 020FA3C8 410fa0e3
	add      sp, sp, #0xc             ; 020FA3CC 0cd08de2
	str      r0, [r4, #8]             ; 020FA3D0 080084e5
	pop      {r4, r5, r6, r7, pc}     ; 020FA3D4 f080bde8
.loc_020FA3D8:
	mov      r0, r7                   ; 020FA3D8 0700a0e1
	bl       ScreenEffectIsIdle       ; 020FA3DC 4ffdfdeb
	cmp      r0, #0                   ; 020FA3E0 000050e3
	bne      .loc_020FA3F0            ; 020FA3E4 0100001a
	mov      r0, r7                   ; 020FA3E8 0700a0e1
	bl       Gx3d_02079980            ; 020FA3EC 63fdfdeb
.loc_020FA3F0:
	mov      r0, r6                   ; 020FA3F0 0600a0e1
	bl       ScreenEffectIsIdle       ; 020FA3F4 49fdfdeb
	cmp      r0, #0                   ; 020FA3F8 000050e3
	bne      .loc_020FA408            ; 020FA3FC 0100001a
	mov      r0, r6                   ; 020FA400 0600a0e1
	bl       Gx3d_02079980            ; 020FA404 5dfdfdeb
.loc_020FA408:
	mov      r0, r6                   ; 020FA408 0600a0e1
	mov      r1, r7                   ; 020FA40C 0710a0e1
	mov      r2, r6                   ; 020FA410 0620a0e1
	mov      r3, r7                   ; 020FA414 0730a0e1
	bl       ScreenEffectStart        ; 020FA418 f3fcfdeb
	mov      r0, r7                   ; 020FA41C 0700a0e1
	mov      r1, r7                   ; 020FA420 0710a0e1
	mov      r2, r6                   ; 020FA424 0620a0e1
	mov      r3, r7                   ; 020FA428 0730a0e1
	bl       ScreenEffectStart        ; 020FA42C eefcfdeb
	mov      r1, #0x78                ; 020FA430 7810a0e3
	ldr      r0, [pc, #0x8c]          ; 020FA434 8c009fe5
	mov      r2, r7                   ; 020FA438 0720a0e1
	sub      r3, r1, #0x79            ; 020FA43C 793041e2
	bl       Sub_020B8A78             ; 020FA440 8cf9feeb
	mov      r0, #0x104               ; 020FA444 410fa0e3
	add      sp, sp, #0xc             ; 020FA448 0cd08de2
	str      r0, [r4, #8]             ; 020FA44C 080084e5
	pop      {r4, r5, r6, r7, pc}     ; 020FA450 f080bde8
.loc_020FA454:
	mov      r0, r7                   ; 020FA454 0700a0e1
	bl       ScreenEffectIsIdle       ; 020FA458 30fdfdeb
	cmp      r0, #0                   ; 020FA45C 000050e3
	bne      .loc_020FA46C            ; 020FA460 0100001a
	mov      r0, r7                   ; 020FA464 0700a0e1
	bl       Gx3d_02079980            ; 020FA468 44fdfdeb
.loc_020FA46C:
	mov      r0, r6                   ; 020FA46C 0600a0e1
	bl       ScreenEffectIsIdle       ; 020FA470 2afdfdeb
	cmp      r0, #0                   ; 020FA474 000050e3
	bne      .loc_020FA484            ; 020FA478 0100001a
	mov      r0, r6                   ; 020FA47C 0600a0e1
	bl       Gx3d_02079980            ; 020FA480 3efdfdeb
.loc_020FA484:
	mov      r5, #0x3c                ; 020FA484 3c50a0e3
	mov      r1, r6                   ; 020FA488 0610a0e1
	mov      r2, r6                   ; 020FA48C 0620a0e1
	mov      r3, r5                   ; 020FA490 0530a0e1
	mov      r0, #0                   ; 020FA494 0000a0e3
	bl       ScreenEffectStart        ; 020FA498 d3fcfdeb
	mov      r0, r6                   ; 020FA49C 0600a0e1
	mov      r1, r6                   ; 020FA4A0 0610a0e1
	mov      r2, r6                   ; 020FA4A4 0620a0e1
	mov      r3, r5                   ; 020FA4A8 0530a0e1
	bl       ScreenEffectStart        ; 020FA4AC cefcfdeb
	add      r0, r5, #0xd2            ; 020FA4B0 d20085e2
	str      r0, [r4, #8]             ; 020FA4B4 080084e5
	add      sp, sp, #0xc             ; 020FA4B8 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FA4BC f080bde8
	.word    0x0223B5B4          ; 020FA4C0
	.word    0x00000262          ; 020FA4C4
	.word    0x0223B5D0          ; 020FA4C8


Sub_020FA4CC::
; General logic (not yet identified)
; arm at 0x020FA4CC, 0x38 bytes
; calls: TaskCreate, Sub_020FA538
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020FA4CC 08402de9
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020FA4D0 20009fe5
	mov      r1, #0x200               ; 020FA4D4 021ca0e3
	bl       TaskCreate               ; 020FA4D8 d3fafdeb
	; func pointer
	ldr      r2, [pc, #0x18]          ; 020FA4DC 18209fe5
	ldr      r1, [pc, #0x18]          ; 020FA4E0 18109fe5
	str      r2, [r0, #0x10]          ; 020FA4E4 102080e5
	ldr      r0, [r0, #0x14]          ; 020FA4E8 140090e5
	str      r0, [r1]                 ; 020FA4EC 000081e5
	bl       Sub_020FA538             ; 020FA4F0 100000eb
	pop      {r3, pc}                 ; 020FA4F4 0880bde8
	; func pointer -> Sub_020FA700
	.word    0x020FA700          ; 020FA4F8
	; func pointer -> Sub_020FA73C
	.word    0x020FA73C          ; 020FA4FC
	.word    0x0223B5E8          ; 020FA500


Sub_020FA504::
; Leaf function (calls nothing)
; arm at 0x020FA504, 0x34 bytes
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020FA504 0f002de9
	ldr      r2, [sp]                 ; 020FA508 00209de5
	ldr      r0, [pc, #0x20]          ; 020FA50C 20009fe5
	ldr      r1, [sp, #4]             ; 020FA510 04109de5
	str      r2, [r0, #0xb0]          ; 020FA514 b02080e5
	ldr      r2, [sp, #8]             ; 020FA518 08209de5
	str      r1, [r0, #0xb4]          ; 020FA51C b41080e5
	ldr      r1, [sp, #0xc]           ; 020FA520 0c109de5
	str      r2, [r0, #0xb8]          ; 020FA524 b82080e5
	str      r1, [r0, #0xbc]          ; 020FA528 bc1080e5
	add      sp, sp, #0x10            ; 020FA52C 10d08de2
	bx       lr                       ; 020FA530 1eff2fe1
	.word    0x0223B5EC          ; 020FA534


Sub_020FA538::
; General logic (not yet identified)
; arm at 0x020FA538, 0x1C8 bytes
; calls: ScreenEffectIsIdle, Gx3d_02079980, ScreenEffectStart, ResourceRefAcquire, Sub_02080E98, Sub_02080EAC, GfxDrawClipped, Sub_021108D4 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020FA538 f0402de9
	sub      sp, sp, #0xc             ; 020FA53C 0cd04de2
	mov      r4, #0                   ; 020FA540 0040a0e3
	ldr      r1, [pc, #0x1ac]         ; 020FA544 ac119fe5
	mov      r0, r4                   ; 020FA548 0400a0e1
	str      r4, [r1]                 ; 020FA54C 004081e5
	bl       ScreenEffectIsIdle       ; 020FA550 f2fcfdeb
	cmp      r0, #0                   ; 020FA554 000050e3
	bne      .loc_020FA564            ; 020FA558 0100001a
	mov      r0, r4                   ; 020FA55C 0400a0e1
	bl       Gx3d_02079980            ; 020FA560 06fdfdeb
.loc_020FA564:
	mov      r4, #1                   ; 020FA564 0140a0e3
	mov      r0, r4                   ; 020FA568 0400a0e1
	bl       ScreenEffectIsIdle       ; 020FA56C ebfcfdeb
	cmp      r0, #0                   ; 020FA570 000050e3
	bne      .loc_020FA580            ; 020FA574 0100001a
	mov      r0, r4                   ; 020FA578 0400a0e1
	bl       Gx3d_02079980            ; 020FA57C fffcfdeb
.loc_020FA580:
	mov      r5, #0                   ; 020FA580 0050a0e3
	mov      r0, r5                   ; 020FA584 0500a0e1
	mov      r1, r5                   ; 020FA588 0510a0e1
	mov      r2, r5                   ; 020FA58C 0520a0e1
	mov      r3, r5                   ; 020FA590 0530a0e1
	bl       ScreenEffectStart        ; 020FA594 94fcfdeb
	mov      r1, r5                   ; 020FA598 0510a0e1
	mov      r2, r5                   ; 020FA59C 0520a0e1
	mov      r3, r5                   ; 020FA5A0 0530a0e1
	mov      r0, #1                   ; 020FA5A4 0100a0e3
	bl       ScreenEffectStart        ; 020FA5A8 8ffcfdeb
	mov      r0, r5                   ; 020FA5AC 0500a0e1
	bl       ResourceRefAcquire       ; 020FA5B0 dd39feeb
	ldr      r0, [pc, #0x13c]         ; 020FA5B4 3c019fe5
	ldr      r1, [r0, #0xb0]          ; 020FA5B8 b01090e5
	ldr      r0, [r0, #0xb4]          ; 020FA5BC b40090e5
	cmp      r1, #0                   ; 020FA5C0 000051e3
	bne      .loc_020FA5D0            ; 020FA5C4 0100001a
	bl       Sub_02080E98             ; 020FA5C8 321afeeb
	b        .loc_020FA5DC            ; 020FA5CC 020000ea
.loc_020FA5D0:
	cmp      r1, #1                   ; 020FA5D0 010051e3
	bne      .loc_020FA5E0            ; 020FA5D4 0100001a
	bl       Sub_02080EAC             ; 020FA5D8 331afeeb
.loc_020FA5DC:
	mov      r5, r0                   ; 020FA5DC 0050a0e1
.loc_020FA5E0:
	ldr      r4, [pc, #0x110]         ; 020FA5E0 10419fe5
	mov      r7, #0                   ; 020FA5E4 0070a0e3
	str      r5, [r4, #4]             ; 020FA5E8 045084e5
	mov      r0, #0x20                ; 020FA5EC 2000a0e3
	str      r0, [sp]                 ; 020FA5F0 00008de5
	stmib    sp, {r0, r7}             ; 020FA5F4 81008de9
	ldr      r0, [r4, #0xb0]          ; 020FA5F8 b00094e5
	ldr      r1, [r4, #0xb4]          ; 020FA5FC b41094e5
	mov      r2, r7                   ; 020FA600 0720a0e1
	mov      r3, r7                   ; 020FA604 0730a0e1
	bl       GfxDrawClipped           ; 020FA608 b90bfeeb
	mov      r0, r7                   ; 020FA60C 0700a0e1
	bl       Sub_021108D4             ; 020FA610 af5800eb
	sub      r6, r7, #1               ; 020FA614 016047e2
	str      r6, [sp]                 ; 020FA618 00608de5
	str      r6, [sp, #4]             ; 020FA61C 04608de5
	ldr      r1, [r4, #0xb0]          ; 020FA620 b01094e5
	ldr      r2, [r4, #0xb4]          ; 020FA624 b42094e5
	ldr      r3, [r4, #0xbc]          ; 020FA628 bc3094e5
	lsl      r1, r1, #0x10            ; 020FA62C 0118a0e1
	lsl      r2, r2, #0x10            ; 020FA630 0228a0e1
	lsl      r3, r3, #0x10            ; 020FA634 0338a0e1
	asr      r1, r1, #0x10            ; 020FA638 4118a0e1
	asr      r2, r2, #0x10            ; 020FA63C 4228a0e1
	asr      r3, r3, #0x10            ; 020FA640 4338a0e1
	bl       ResourceLoadFromTemplate ; 020FA644 78f6feeb
	mov      r0, r7                   ; 020FA648 0700a0e1
	ldr      r5, [pc, #0xa8]          ; 020FA64C a8509fe5
	bl       Thunk_021108C4           ; 020FA650 9b5800eb
	ldr      r2, [r4, #0xbc]          ; 020FA654 bc2094e5
	mov      r1, r0                   ; 020FA658 0010a0e1
	lsl      r2, r2, #0x10            ; 020FA65C 0228a0e1
	asr      r2, r2, #0x10            ; 020FA660 4228a0e1
	str      r2, [sp]                 ; 020FA664 00208de5
	ldr      r2, [r4, #0xb0]          ; 020FA668 b02094e5
	ldr      r3, [r4, #0xb4]          ; 020FA66C b43094e5
	lsl      r2, r2, #0x10            ; 020FA670 0228a0e1
	lsl      r3, r3, #0x10            ; 020FA674 0338a0e1
	mov      r0, r5                   ; 020FA678 0500a0e1
	asr      r2, r2, #0x10            ; 020FA67C 4228a0e1
	asr      r3, r3, #0x10            ; 020FA680 4338a0e1
	bl       CanvasCreateFromTemplate ; 020FA684 25f7feeb
	mov      r0, r5                   ; 020FA688 0500a0e1
	bl       CanvasClear              ; 020FA68C 0f3bfeeb
	bl       MsgAllocSlot             ; 020FA690 ccacfeeb
	mov      r1, #1                   ; 020FA694 0110a0e3
	str      r0, [r4, #0xac]          ; 020FA698 ac0084e5
	mov      r2, #0xd                 ; 020FA69C 0d20a0e3
	mov      r3, r1                   ; 020FA6A0 0130a0e1
	bl       MsgLoadPack              ; 020FA6A4 ebabfeeb
	ldr      r1, [r4, #0xb8]          ; 020FA6A8 b81094e5
	ldr      r0, [r4, #0xac]          ; 020FA6AC ac0094e5
	add      r1, r1, #0xc5            ; 020FA6B0 c51081e2
	bl       MsgGetString             ; 020FA6B4 6cacfeeb
	str      r6, [sp]                 ; 020FA6B8 00608de5
	str      r0, [sp, #4]             ; 020FA6BC 04008de5
	mov      r0, r5                   ; 020FA6C0 0500a0e1
	mov      r1, r7                   ; 020FA6C4 0710a0e1
	mov      r2, r7                   ; 020FA6C8 0720a0e1
	mov      r3, r7                   ; 020FA6CC 0730a0e1
	bl       CanvasDrawText           ; 020FA6D0 e93afeeb
	mov      r0, r5                   ; 020FA6D4 0500a0e1
	bl       CanvasUpload             ; 020FA6D8 f13afeeb
	ldr      r0, [r4, #0xb8]          ; 020FA6DC b80094e5
	cmp      r0, #2                   ; 020FA6E0 020050e3
	addhi    sp, sp, #0xc             ; 020FA6E4 0cd08d82
	pophi    {r4, r5, r6, r7, pc}     ; 020FA6E8 f080bd88
	bl       Sub_020FA7A0             ; 020FA6EC 2b0000eb
	add      sp, sp, #0xc             ; 020FA6F0 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FA6F4 f080bde8
	.word    0x0223B5EC          ; 020FA6F8
	.word    0x0223B5F8          ; 020FA6FC


Sub_020FA700::
; Leaf function (calls nothing)
; arm at 0x020FA700, 0x3C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x30]          ; 020FA700 30009fe5
	ldr      r1, [r0]                 ; 020FA704 001090e5
	cmp      r1, #0xc8                ; 020FA708 c80051e3
	bgt      .loc_020FA724            ; 020FA70C 040000ca
	bge      .loc_020FA72C            ; 020FA710 050000aa
	cmp      r1, #0                   ; 020FA714 000051e3
	moveq    r1, #0xc8                ; 020FA718 c810a003
	streq    r1, [r0]                 ; 020FA71C 00108005
	bx       lr                       ; 020FA720 1eff2fe1
.loc_020FA724:
	cmp      r1, #0xd2                ; 020FA724 d20051e3
	bx       lr                       ; 020FA728 1eff2fe1
.loc_020FA72C:
	mov      r1, #0xd2                ; 020FA72C d210a0e3
	str      r1, [r0]                 ; 020FA730 001080e5
	bx       lr                       ; 020FA734 1eff2fe1
	.word    0x0223B5EC          ; 020FA738


Sub_020FA73C::
; General logic (not yet identified)
; arm at 0x020FA73C, 0x64 bytes
; calls: CanvasFree, ResourceRefRelease, MsgFreeSlot, Sub_02080EC0, Sub_02080ED8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020FA73C 10402de9
	ldr      r0, [pc, #0x4c]          ; 020FA740 4c009fe5
	bl       CanvasFree               ; 020FA744 eff6feeb
	mov      r0, #0                   ; 020FA748 0000a0e3
	bl       ResourceRefRelease       ; 020FA74C 9439feeb
	ldr      r4, [pc, #0x40]          ; 020FA750 40409fe5
	ldr      r0, [r4, #0xac]          ; 020FA754 ac0094e5
	bl       MsgFreeSlot              ; 020FA758 2eacfeeb
	ldr      r2, [r4, #0xb0]          ; 020FA75C b02094e5
	ldr      r1, [r4, #4]             ; 020FA760 041094e5
	cmp      r2, #0                   ; 020FA764 000052e3
	ldr      r0, [r4, #0xb4]          ; 020FA768 b40094e5
	bne      .loc_020FA778            ; 020FA76C 0100001a
	bl       Sub_02080EC0             ; 020FA770 d219feeb
	b        .loc_020FA784            ; 020FA774 020000ea
.loc_020FA778:
	cmp      r2, #1                   ; 020FA778 010052e3
	bne      .loc_020FA784            ; 020FA77C 0000001a
	bl       Sub_02080ED8             ; 020FA780 d419feeb
.loc_020FA784:
	ldr      r0, [pc, #0x10]          ; 020FA784 10009fe5
	mov      r1, #0                   ; 020FA788 0010a0e3
	str      r1, [r0]                 ; 020FA78C 001080e5
	pop      {r4, pc}                 ; 020FA790 1080bde8
	.word    0x0223B5F8          ; 020FA794
	.word    0x0223B5EC          ; 020FA798
	.word    0x0223B5E8          ; 020FA79C


Sub_020FA7A0::
; General logic (not yet identified)
; arm at 0x020FA7A0, 0x6C bytes
; calls: Sub_0208C0BC, BgShowLayers, Sub_0207EF80, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020FA7A0 70402de9
	bl       Sub_0208C0BC             ; 020FA7A4 4446feeb
	ldr      r4, [pc, #0x58]          ; 020FA7A8 58409fe5
	mov      r6, #0                   ; 020FA7AC 0060a0e3
	ldr      r0, [r4, #0xb0]          ; 020FA7B0 b00094e5
	mov      r1, r6                   ; 020FA7B4 0610a0e1
	rsb      r0, r0, #1               ; 020FA7B8 010060e2
	bl       BgShowLayers             ; 020FA7BC 9e15feeb
	ldr      r0, [r4, #0xb4]          ; 020FA7C0 b40094e5
	mov      r5, #1                   ; 020FA7C4 0150a0e3
	lsl      r1, r5, r0               ; 020FA7C8 1510a0e1
	ldr      r0, [r4, #0xb0]          ; 020FA7CC b00094e5
	bl       BgShowLayers             ; 020FA7D0 9915feeb
	mov      r0, r6                   ; 020FA7D4 0600a0e1
	mov      r1, r6                   ; 020FA7D8 0610a0e1
	mov      r2, r5                   ; 020FA7DC 0520a0e1
	mov      r3, r6                   ; 020FA7E0 0630a0e1
	bl       Sub_0207EF80             ; 020FA7E4 e511feeb
	mov      r0, r5                   ; 020FA7E8 0500a0e1
	mov      r2, r5                   ; 020FA7EC 0520a0e1
	mov      r1, r6                   ; 020FA7F0 0610a0e1
	mov      r3, r6                   ; 020FA7F4 0630a0e1
	bl       Sub_0207EF80             ; 020FA7F8 e011feeb
	mov      r0, #3                   ; 020FA7FC 0300a0e3
	bl       SoundEffectPlay          ; 020FA800 7346feeb
	pop      {r4, r5, r6, pc}         ; 020FA804 7080bde8
	.word    0x0223B5EC          ; 020FA808


Sub_020FA80C::
; General logic (not yet identified)
; arm at 0x020FA80C, 0x38 bytes
; calls: TaskCreate, Sub_020FA8B4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020FA80C 08402de9
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020FA810 20009fe5
	mov      r1, #0x200               ; 020FA814 021ca0e3
	bl       TaskCreate               ; 020FA818 03fafdeb
	; func pointer
	ldr      r2, [pc, #0x18]          ; 020FA81C 18209fe5
	ldr      r1, [pc, #0x18]          ; 020FA820 18109fe5
	str      r2, [r0, #0x10]          ; 020FA824 102080e5
	ldr      r0, [r0, #0x14]          ; 020FA828 140090e5
	str      r0, [r1]                 ; 020FA82C 000081e5
	bl       Sub_020FA8B4             ; 020FA830 1f0000eb
	pop      {r3, pc}                 ; 020FA834 0880bde8
	; func pointer -> Sub_020FAA0C
	.word    0x020FAA0C          ; 020FA838
	; func pointer -> Sub_020FAA38
	.word    0x020FAA38          ; 020FA83C
	.word    0x0223B6AC          ; 020FA840


Sub_020FA844::
; Leaf function (calls nothing)
; arm at 0x020FA844, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020FA844 0f002de9
	ldr      r2, [sp]                 ; 020FA848 00209de5
	ldr      r0, [pc, #0x30]          ; 020FA84C 30009fe5
	ldr      r1, [sp, #4]             ; 020FA850 04109de5
	str      r2, [r0, #0x14]          ; 020FA854 142080e5
	ldr      r2, [sp, #8]             ; 020FA858 08209de5
	str      r1, [r0, #0x18]          ; 020FA85C 181080e5
	ldr      r1, [sp, #0xc]           ; 020FA860 0c109de5
	str      r2, [r0, #0x1c]          ; 020FA864 1c2080e5
	ldr      r2, [sp, #0x14]          ; 020FA868 14209de5
	str      r1, [r0, #0x20]          ; 020FA86C 201080e5
	ldr      r1, [sp, #0x10]          ; 020FA870 10109de5
	str      r2, [r0, #0x28]          ; 020FA874 282080e5
	str      r1, [r0, #0x24]          ; 020FA878 241080e5
	add      sp, sp, #0x10            ; 020FA87C 10d08de2
	bx       lr                       ; 020FA880 1eff2fe1
	.word    0x0223B6AC          ; 020FA884


Sub_020FA888::
; Leaf function (calls nothing)
; arm at 0x020FA888, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020FA888 10009fe5
	ldr      r0, [r0]                 ; 020FA88C 000090e5
	cmp      r0, #0                   ; 020FA890 000050e3
	moveq    r0, #1                   ; 020FA894 0100a003
	movne    r0, #0                   ; 020FA898 0000a013
	bx       lr                       ; 020FA89C 1eff2fe1
	.word    0x0223B6AC          ; 020FA8A0


Thunk_020FA8A4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020FA8A4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020FA8A4 04c09fe5
	mov      r0, #2                   ; 020FA8A8 0200a0e3
	bx       ip                       ; 020FA8AC 1cff2fe1
	; func pointer -> UiScreenClose
	.word    0x020BBA38          ; 020FA8B0


Sub_020FA8B4::
; Contains a loop
; arm at 0x020FA8B4, 0x158 bytes
; calls: Sub_020BB588, Sub_0210CD64, Sub_020BBA54
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020FA8B4 f0402de9
	sub      sp, sp, #0xdc            ; 020FA8B8 dcd04de2
	ldr      r0, [pc, #0x12c]         ; 020FA8BC 2c019fe5
	mov      r6, #0                   ; 020FA8C0 0060a0e3
	strh     r6, [r0, #8]             ; 020FA8C4 b860c0e1
	sub      r1, r6, #2               ; 020FA8C8 021046e2
	str      r1, [r0, #4]             ; 020FA8CC 041080e5
	sub      r1, r6, #1               ; 020FA8D0 011046e2
	strh     r1, [r0, #0xa]           ; 020FA8D4 ba10c0e1
	mov      r1, #0x41                ; 020FA8D8 4110a0e3
	strh     r1, [r0, #0xc]           ; 020FA8DC bc10c0e1
	strh     r6, [r0, #0xe]           ; 020FA8E0 be60c0e1
	ldr      r5, [r0, #0x24]          ; 020FA8E4 245090e5
	mov      r1, #0x20                ; 020FA8E8 2010a0e3
	strh     r5, [r0, #0x10]          ; 020FA8EC b051c0e1
	ldr      r4, [r0, #0x14]          ; 020FA8F0 144090e5
	ldr      r3, [r0, #0x18]          ; 020FA8F4 183090e5
	ldr      r2, [r0, #0x1c]          ; 020FA8F8 1c2090e5
	ldr      r0, [r0, #0x20]          ; 020FA8FC 200090e5
	str      r4, [sp, #0x70]          ; 020FA900 70408de5
	str      r3, [sp, #0x74]          ; 020FA904 74308de5
	str      r2, [sp, #0x78]          ; 020FA908 78208de5
	str      r0, [sp, #0x7c]          ; 020FA90C 7c008de5
	str      r6, [sp, #0x80]          ; 020FA910 80608de5
	str      r1, [sp, #0x84]          ; 020FA914 84108de5
	cmp      r5, #1                   ; 020FA918 010055e3
	beq      .loc_020FA92C            ; 020FA91C 0200000a
	sub      r0, r5, #3               ; 020FA920 030045e2
	cmp      r0, #1                   ; 020FA924 010050e3
	bhi      .loc_020FA934            ; 020FA928 0100008a
.loc_020FA92C:
	mov      r0, #0x22                ; 020FA92C 2200a0e3
	str      r0, [sp, #0x84]          ; 020FA930 84008de5
.loc_020FA934:
	ldr      r6, [pc, #0xb8]          ; 020FA934 b8609fe5
	mov      r7, #0                   ; 020FA938 0070a0e3
	ldr      ip, [pc, #0xb4]          ; 020FA93C b4c09fe5
	ldr      r3, [pc, #0xb4]          ; 020FA940 b4309fe5
	ldr      r2, [pc, #0xb4]          ; 020FA944 b4209fe5
	ldr      r1, [pc, #0xb4]          ; 020FA948 b4109fe5
	ldr      r0, [pc, #0xb4]          ; 020FA94C b4009fe5
	sub      r5, sp, #0xc             ; 020FA950 0c504de2
	str      ip, [sp, #0x90]          ; 020FA954 90c08de5
	add      r4, sp, #0x70            ; 020FA958 70408de2
	mov      lr, r5                   ; 020FA95C 05e0a0e1
	strh     r7, [sp, #0x88]          ; 020FA960 b878cde1
	strh     r7, [sp, #0x8a]          ; 020FA964 ba78cde1
	str      r6, [sp, #0x8c]          ; 020FA968 8c608de5
	str      r3, [sp, #0x94]          ; 020FA96C 94308de5
	str      r2, [sp, #0x98]          ; 020FA970 98208de5
	str      r1, [sp, #0x9c]          ; 020FA974 9c108de5
	str      r0, [sp, #0xa8]          ; 020FA978 a8008de5
	mov      ip, #6                   ; 020FA97C 06c0a0e3
.loc_020FA980:
	ldm      r4!, {r0, r1, r2, r3}    ; 020FA980 0f00b4e8
	stm      lr!, {r0, r1, r2, r3}    ; 020FA984 0f00aee8
	subs     ip, ip, #1               ; 020FA988 01c05ce2
	bne      .loc_020FA980            ; 020FA98C fbffff1a
	ldm      r4, {r0, r1, r2}         ; 020FA990 070094e8
	stm      lr, {r0, r1, r2}         ; 020FA994 07008ee8
	mov      r0, #2                   ; 020FA998 0200a0e3
	ldm      r5, {r1, r2, r3}         ; 020FA99C 0e0095e8
	bl       Sub_020BB588             ; 020FA9A0 f802ffeb
	ldr      r0, [pc, #0x44]          ; 020FA9A4 44009fe5
	ldr      r1, [sp, #0x84]          ; 020FA9A8 84109de5
	ldr      r0, [r0, #0x28]          ; 020FA9AC 280090e5
	mov      r2, #3                   ; 020FA9B0 0320a0e3
	str      r2, [sp, #0x60]          ; 020FA9B4 60208de5
	strh     r0, [sp, #0x68]          ; 020FA9B8 b806cde1
	cmp      r1, #0x22                ; 020FA9BC 220051e3
	bne      .loc_020FA9CC            ; 020FA9C0 0100001a
	bl       Sub_0210CD64             ; 020FA9C4 e64800eb
	strh     r0, [sp, #0x68]          ; 020FA9C8 b806cde1
.loc_020FA9CC:
	add      r0, sp, #0x60            ; 020FA9CC 60008de2
	sub      ip, sp, #0xc             ; 020FA9D0 0cc04de2
	ldm      r0, {r0, r1, r2, r3}     ; 020FA9D4 0f0090e8
	stm      ip, {r0, r1, r2, r3}     ; 020FA9D8 0f008ce8
	mov      r0, #2                   ; 020FA9DC 0200a0e3
	ldm      ip, {r1, r2, r3}         ; 020FA9E0 0e009ce8
	bl       Sub_020BBA54             ; 020FA9E4 1a04ffeb
	add      sp, sp, #0xdc            ; 020FA9E8 dcd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FA9EC f080bde8
	.word    0x0223B6AC          ; 020FA9F0
	.word    0x0223B6B0          ; 020FA9F4
	.word    0x0223B6B8          ; 020FA9F8
	.word    0x0223B6B4          ; 020FA9FC
	.word    0x0223B6B6          ; 020FAA00
	.word    0x0223B6BA          ; 020FAA04
	.word    0x0223B6BC          ; 020FAA08


Sub_020FAA0C::
; General logic (not yet identified)
; arm at 0x020FAA0C, 0x2C bytes
; calls: UiScreenIsClosed, TaskFindById, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FAA0C 08402de9
	mov      r0, #2                   ; 020FAA10 0200a0e3
	bl       UiScreenIsClosed         ; 020FAA14 0004ffeb
	cmp      r0, #1                   ; 020FAA18 010050e3
	popne    {r3, pc}                 ; 020FAA1C 0880bd18
	ldr      r0, [pc, #0xc]           ; 020FAA20 0c009fe5
	ldr      r0, [r0]                 ; 020FAA24 000090e5
	bl       TaskFindById             ; 020FAA28 cbf9fdeb
	bl       TaskDelete               ; 020FAA2C b9f9fdeb
	pop      {r3, pc}                 ; 020FAA30 0880bde8
	.word    0x0223B6AC          ; 020FAA34


Sub_020FAA38::
; Leaf function (calls nothing)
; arm at 0x020FAA38, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020FAA38 08009fe5
	mov      r1, #0                   ; 020FAA3C 0010a0e3
	str      r1, [r0]                 ; 020FAA40 001080e5
	bx       lr                       ; 020FAA44 1eff2fe1
	.word    0x0223B6AC          ; 020FAA48


Sub_020FAA4C::
; General logic (not yet identified)
; arm at 0x020FAA4C, 0x3C bytes
; calls: TaskCreate, Sub_020FAAD0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020FAA4C 08402de9
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020FAA50 24009fe5
	mov      r1, #0x200               ; 020FAA54 021ca0e3
	bl       TaskCreate               ; 020FAA58 73f9fdeb
	; func pointer
	ldr      r2, [pc, #0x1c]          ; 020FAA5C 1c209fe5
	ldr      r1, [pc, #0x1c]          ; 020FAA60 1c109fe5
	str      r2, [r0, #0x10]          ; 020FAA64 102080e5
	ldr      r2, [r0, #0x14]          ; 020FAA68 142090e5
	mov      r0, #0                   ; 020FAA6C 0000a0e3
	str      r2, [r1]                 ; 020FAA70 002081e5
	bl       Sub_020FAAD0             ; 020FAA74 150000eb
	pop      {r3, pc}                 ; 020FAA78 0880bde8
	; func pointer -> Sub_020FAB54
	.word    0x020FAB54          ; 020FAA7C
	; func pointer -> Sub_020FB0FC
	.word    0x020FB0FC          ; 020FAA80
	.word    0x0223B6D8          ; 020FAA84


Sub_020FAA88::
; Leaf function (calls nothing)
; arm at 0x020FAA88, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020FAA88 10009fe5
	ldr      r0, [r0]                 ; 020FAA8C 000090e5
	cmp      r0, #0                   ; 020FAA90 000050e3
	moveq    r0, #1                   ; 020FAA94 0100a003
	movne    r0, #0                   ; 020FAA98 0000a013
	bx       lr                       ; 020FAA9C 1eff2fe1
	.word    0x0223B6D8          ; 020FAAA0


Sub_020FAAA4::
; Leaf function (calls nothing)
; arm at 0x020FAAA4, 0x2C bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020FAAA4 0f002de9
	ldr      r1, [sp]                 ; 020FAAA8 00109de5
	ldr      r0, [pc, #0x18]          ; 020FAAAC 18009fe5
	ldr      r2, [sp, #4]             ; 020FAAB0 04209de5
	str      r1, [r0, #0x110]         ; 020FAAB4 101180e5
	ldr      r1, [sp, #8]             ; 020FAAB8 08109de5
	str      r2, [r0, #0x114]         ; 020FAABC 142180e5
	str      r1, [r0, #0x118]         ; 020FAAC0 181180e5
	add      sp, sp, #0x10            ; 020FAAC4 10d08de2
	bx       lr                       ; 020FAAC8 1eff2fe1
	.word    0x0223B700          ; 020FAACC


Sub_020FAAD0::
; General logic (not yet identified)
; arm at 0x020FAAD0, 0x84 bytes
; calls: ModeChange, Thunk_0207B418, ResourceRefAcquire, SoundMark, SoundLoadMarked
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020FAAD0 10402de9
	ldr      r1, [pc, #0x68]          ; 020FAAD4 68109fe5
	mov      r4, #0                   ; 020FAAD8 0040a0e3
	str      r4, [r1, #0xd0]          ; 020FAADC d04081e5
	str      r4, [r1, #0xd4]          ; 020FAAE0 d44081e5
	cmp      r0, #1                   ; 020FAAE4 010050e3
	bne      .loc_020FAB24            ; 020FAAE8 0d00001a
	orr      r0, r4, #1               ; 020FAAEC 010084e3
	ldr      r2, [pc, #0x50]          ; 020FAAF0 50209fe5
	str      r0, [r1, #0xd4]          ; 020FAAF4 d40081e5
	ldr      r0, [pc, #0x4c]          ; 020FAAF8 4c009fe5
	str      r2, [r1, #0x110]         ; 020FAAFC 102181e5
	ldr      r2, [pc, #0x48]          ; 020FAB00 48209fe5
	str      r0, [r1, #0x114]         ; 020FAB04 140181e5
	mov      r0, #0xc                 ; 020FAB08 0c00a0e3
	str      r2, [r1, #0x118]         ; 020FAB0C 182181e5
	bl       ModeChange               ; 020FAB10 fd23feeb
	mov      r0, r4                   ; 020FAB14 0400a0e1
	mov      r2, r4                   ; 020FAB18 0420a0e1
	mov      r1, #0xf                 ; 020FAB1C 0f10a0e3
	bl       Thunk_0207B418           ; 020FAB20 3c02feeb
.loc_020FAB24:
	mov      r0, #4                   ; 020FAB24 0400a0e3
	bl       ResourceRefAcquire       ; 020FAB28 7f38feeb
	mov      r0, #9                   ; 020FAB2C 0900a0e3
	bl       SoundMark                ; 020FAB30 d444feeb
	mov      r0, #0x7f                ; 020FAB34 7f00a0e3
	bl       SoundMark                ; 020FAB38 d244feeb
	bl       SoundLoadMarked          ; 020FAB3C dc44feeb
	pop      {r4, pc}                 ; 020FAB40 1080bde8
	.word    0x0223B700          ; 020FAB44
	.word    0x0223B6E0          ; 020FAB48
	.word    0x0223B6DC          ; 020FAB4C
	.word    0x0223B6E4          ; 020FAB50


Sub_020FAB54::
; Contains a loop
; arm at 0x020FAB54, 0x5A8 bytes
; calls: Sub_020FB32C, MusicPlay, Sub_020B8A98, Sub_02111070, Sub_020B7EE0, Sub_020FB5D4, Sub_020B8A78, Thunk_021110A8 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020FAB54 f0412de9
	sub      sp, sp, #0x10            ; 020FAB58 10d04de2
	ldr      r6, [pc, #0x584]         ; 020FAB5C 84659fe5
	ldr      r4, [pc, #0x584]         ; 020FAB60 84459fe5
	ldr      r1, [r6, #0xd0]          ; 020FAB64 d01096e5
	mov      r8, #2                   ; 020FAB68 0280a0e3
	cmp      r1, r4                   ; 020FAB6C 040051e1
	mov      r5, #1                   ; 020FAB70 0150a0e3
	mov      r7, #0                   ; 020FAB74 0070a0e3
	bgt      .loc_020FABFC            ; 020FAB78 1f0000ca
	cmp      r1, r4                   ; 020FAB7C 040051e1
	bge      .loc_020FAF8C            ; 020FAB80 010100aa
	cmp      r1, #0xdc                ; 020FAB84 dc0051e3
	bgt      .loc_020FABBC            ; 020FAB88 0b0000ca
	bge      .loc_020FAD9C            ; 020FAB8C 820000aa
	cmp      r1, #0xc8                ; 020FAB90 c80051e3
	bgt      .loc_020FABAC            ; 020FAB94 040000ca
	bge      .loc_020FAC9C            ; 020FAB98 3f0000aa
	cmp      r1, #0                   ; 020FAB9C 000051e3
	beq      .loc_020FAC80            ; 020FABA0 3600000a
	add      sp, sp, #0x10            ; 020FABA4 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FABA8 f081bde8
.loc_020FABAC:
	cmp      r1, #0xd2                ; 020FABAC d20051e3
	beq      .loc_020FACE0            ; 020FABB0 4a00000a
	add      sp, sp, #0x10            ; 020FABB4 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FABB8 f081bde8
.loc_020FABBC:
	cmp      r1, #0xf0                ; 020FABBC f00051e3
	bgt      .loc_020FABD8            ; 020FABC0 040000ca
	bge      .loc_020FAE48            ; 020FABC4 9f0000aa
	cmp      r1, #0xe6                ; 020FABC8 e60051e3
	beq      .loc_020FADF4            ; 020FABCC 8800000a
	add      sp, sp, #0x10            ; 020FABD0 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FABD4 f081bde8
.loc_020FABD8:
	cmp      r1, #0xfa                ; 020FABD8 fa0051e3
	bgt      .loc_020FABEC            ; 020FABDC 020000ca
	beq      .loc_020FAE60            ; 020FABE0 9e00000a
	add      sp, sp, #0x10            ; 020FABE4 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FABE8 f081bde8
.loc_020FABEC:
	cmp      r1, #0x104               ; 020FABEC 410f51e3
	beq      .loc_020FAEE0            ; 020FABF0 ba00000a
	add      sp, sp, #0x10            ; 020FABF4 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FABF8 f081bde8
.loc_020FABFC:
	cmp      r1, #0x1a4               ; 020FABFC 690f51e3
	bgt      .loc_020FAC38            ; 020FAC00 0c0000ca
	bge      .loc_020FB018            ; 020FAC04 030100aa
	cmp      r1, #0x190               ; 020FAC08 190e51e3
	bgt      .loc_020FAC24            ; 020FAC0C 040000ca
	bge      .loc_020FAFE0            ; 020FAC10 f20000aa
	cmp      r1, #0x118               ; 020FAC14 460f51e3
	beq      .loc_020FAFC4            ; 020FAC18 e900000a
	add      sp, sp, #0x10            ; 020FAC1C 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAC20 f081bde8
.loc_020FAC24:
	add      r0, r4, #0x8c            ; 020FAC24 8c0084e2
	cmp      r1, r0                   ; 020FAC28 000051e1
	beq      .loc_020FAFF4            ; 020FAC2C f000000a
	add      sp, sp, #0x10            ; 020FAC30 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAC34 f081bde8
.loc_020FAC38:
	cmp      r1, #0x1b8               ; 020FAC38 6e0f51e3
	bgt      .loc_020FAC58            ; 020FAC3C 050000ca
	bge      .loc_020FB0A0            ; 020FAC40 160100aa
	add      r0, r4, #0xa0            ; 020FAC44 a00084e2
	cmp      r1, r0                   ; 020FAC48 000051e1
	beq      .loc_020FB030            ; 020FAC4C f700000a
	add      sp, sp, #0x10            ; 020FAC50 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAC54 f081bde8
.loc_020FAC58:
	cmp      r1, #0x1cc               ; 020FAC58 730f51e3
	bgt      .loc_020FAC6C            ; 020FAC5C 020000ca
	beq      .loc_020FB0D8            ; 020FAC60 1c01000a
	add      sp, sp, #0x10            ; 020FAC64 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAC68 f081bde8
.loc_020FAC6C:
	ldr      r0, [pc, #0x47c]         ; 020FAC6C 7c049fe5
	cmp      r1, r0                   ; 020FAC70 000051e1
	beq      .loc_020FB0D8            ; 020FAC74 1701000a
	add      sp, sp, #0x10            ; 020FAC78 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAC7C f081bde8
.loc_020FAC80:
	bl       Sub_020FB32C             ; 020FAC80 a90100eb
	mov      r0, r7                   ; 020FAC84 0700a0e1
	bl       MusicPlay                ; 020FAC88 d444feeb
	mov      r0, #0xc8                ; 020FAC8C c800a0e3
	add      sp, sp, #0x10            ; 020FAC90 10d08de2
	str      r0, [r6, #0xd0]          ; 020FAC94 d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAC98 f081bde8
.loc_020FAC9C:
	ldr      r0, [pc, #0x450]         ; 020FAC9C 50049fe5
	bl       Sub_020B8A98             ; 020FACA0 7cf7feeb
	cmp      r0, #1                   ; 020FACA4 010050e3
	addne    sp, sp, #0x10            ; 020FACA8 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020FACAC f081bd18
	mov      r0, r8                   ; 020FACB0 0800a0e1
	bl       Sub_02111070             ; 020FACB4 ed5800eb
	sub      r1, r8, #3               ; 020FACB8 031048e2
	mov      r2, r1                   ; 020FACBC 0120a0e1
	mov      r3, r1                   ; 020FACC0 0130a0e1
	bl       Sub_020B7EE0             ; 020FACC4 85f4feeb
	mov      r0, r7                   ; 020FACC8 0700a0e1
	bl       Sub_020FB5D4             ; 020FACCC 400200eb
	mov      r0, #0xd2                ; 020FACD0 d200a0e3
	add      sp, sp, #0x10            ; 020FACD4 10d08de2
	str      r0, [r6, #0xd0]          ; 020FACD8 d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FACDC f081bde8
.loc_020FACE0:
	mov      r0, r5                   ; 020FACE0 0500a0e1
	bl       Sub_020FB5D4             ; 020FACE4 3a0200eb
	cmp      r0, #1                   ; 020FACE8 010050e3
	addne    sp, sp, #0x10            ; 020FACEC 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020FACF0 f081bd18
	sub      r4, r7, #1               ; 020FACF4 014047e2
	ldr      r0, [pc, #0x3f4]         ; 020FACF8 f4039fe5
	mov      r2, r7                   ; 020FACFC 0720a0e1
	mov      r3, r4                   ; 020FAD00 0430a0e1
	mov      r1, #0xf                 ; 020FAD04 0f10a0e3
	bl       Sub_020B8A78             ; 020FAD08 5af7feeb
	mov      r0, #3                   ; 020FAD0C 0300a0e3
	bl       Sub_02111070             ; 020FAD10 d65800eb
	mov      r1, r4                   ; 020FAD14 0410a0e1
	mov      r2, r4                   ; 020FAD18 0420a0e1
	mov      r3, r4                   ; 020FAD1C 0430a0e1
	bl       Sub_020B7EE0             ; 020FAD20 6ef4feeb
	mov      r0, r7                   ; 020FAD24 0700a0e1
	bl       Thunk_021110A8           ; 020FAD28 de5800eb
	str      r4, [sp]                 ; 020FAD2C 00408de5
	mov      r1, r0                   ; 020FAD30 0010a0e1
	ldr      r0, [r6, #0x88]          ; 020FAD34 880096e5
	mov      r2, r4                   ; 020FAD38 0420a0e1
	mov      r3, r4                   ; 020FAD3C 0430a0e1
	bl       Sub_020B8128             ; 020FAD40 f8f4feeb
	ldr      r0, [r6, #0x88]          ; 020FAD44 880096e5
	bl       CanvasClear              ; 020FAD48 6039feeb
	str      r7, [r6, #0x90]          ; 020FAD4C 907086e5
	mov      r0, r7                   ; 020FAD50 0700a0e1
	bl       Sub_02111094             ; 020FAD54 ce5800eb
	mov      r1, r0                   ; 020FAD58 0010a0e1
	ldr      r0, [r6, #0x98]          ; 020FAD5C 980096e5
	bl       MsgGetString             ; 020FAD60 c1aafeeb
	ldr      r5, [r6, #0x88]          ; 020FAD64 885096e5
	mov      r1, r7                   ; 020FAD68 0710a0e1
	str      r4, [sp]                 ; 020FAD6C 00408de5
	str      r0, [sp, #4]             ; 020FAD70 04008de5
	mov      r0, r5                   ; 020FAD74 0500a0e1
	mov      r2, r7                   ; 020FAD78 0720a0e1
	mov      r3, r7                   ; 020FAD7C 0730a0e1
	bl       CanvasDrawText           ; 020FAD80 3d39feeb
	mov      r0, r5                   ; 020FAD84 0500a0e1
	bl       CanvasUpload             ; 020FAD88 4539feeb
	mov      r0, #0xdc                ; 020FAD8C dc00a0e3
	add      sp, sp, #0x10            ; 020FAD90 10d08de2
	str      r0, [r6, #0xd0]          ; 020FAD94 d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAD98 f081bde8
.loc_020FAD9C:
	ldr      r0, [pc, #0x350]         ; 020FAD9C 50039fe5
	bl       Sub_020B8A98             ; 020FADA0 3cf7feeb
	cmp      r0, #1                   ; 020FADA4 010050e3
	addne    sp, sp, #0x10            ; 020FADA8 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020FADAC f081bd18
	mov      r4, r7                   ; 020FADB0 0740a0e1
	mov      r0, r4                   ; 020FADB4 0400a0e1
	bl       Sub_020FB660             ; 020FADB8 280200eb
.loc_020FADBC:
	ldr      r0, [r6, r4, lsl #2]     ; 020FADBC 040196e7
	mov      r1, r8                   ; 020FADC0 0810a0e1
	bl       ObjFlagsClear            ; 020FADC4 b828feeb
	add      r0, r4, #1               ; 020FADC8 010084e2
	lsl      r0, r0, #0x10            ; 020FADCC 0008a0e1
	asr      r4, r0, #0x10            ; 020FADD0 4048a0e1
	cmp      r4, #4                   ; 020FADD4 040054e3
	blt      .loc_020FADBC            ; 020FADD8 f7ffffba
	mov      r0, #9                   ; 020FADDC 0900a0e3
	bl       SoundEffectPlay          ; 020FADE0 fb44feeb
	mov      r0, #0xe6                ; 020FADE4 e600a0e3
	add      sp, sp, #0x10            ; 020FADE8 10d08de2
	str      r0, [r6, #0xd0]          ; 020FADEC d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FADF0 f081bde8
.loc_020FADF4:
	mov      r0, r5                   ; 020FADF4 0500a0e1
	bl       Sub_020FB660             ; 020FADF8 180200eb
	cmp      r0, #1                   ; 020FADFC 010050e3
	addne    sp, sp, #0x10            ; 020FAE00 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020FAE04 f081bd18
	mov      r0, r7                   ; 020FAE08 0700a0e1
	mov      r1, r5                   ; 020FAE0C 0510a0e1
	bl       Sub_020FB7C8             ; 020FAE10 6c0200eb
	mov      r0, r5                   ; 020FAE14 0500a0e1
	mov      r1, r8                   ; 020FAE18 0810a0e1
	bl       Sub_020FB7C8             ; 020FAE1C 690200eb
	mov      r0, r7                   ; 020FAE20 0700a0e1
	mov      r1, r7                   ; 020FAE24 0710a0e1
	bl       Sub_020FB7E0             ; 020FAE28 6c0200eb
	mov      r0, r5                   ; 020FAE2C 0500a0e1
	mov      r1, #0x27                ; 020FAE30 2710a0e3
	bl       Sub_020FB7E0             ; 020FAE34 690200eb
	mov      r0, #0xf0                ; 020FAE38 f000a0e3
	add      sp, sp, #0x10            ; 020FAE3C 10d08de2
	str      r0, [r6, #0xd0]          ; 020FAE40 d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAE44 f081bde8
.loc_020FAE48:
	bl       Sub_020FB7FC             ; 020FAE48 6b0200eb
	cmp      r0, #1                   ; 020FAE4C 010050e3
	moveq    r0, #0xfa                ; 020FAE50 fa00a003
	add      sp, sp, #0x10            ; 020FAE54 10d08de2
	streq    r0, [r6, #0xd0]          ; 020FAE58 d0008605
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAE5C f081bde8
.loc_020FAE60:
	ldr      r0, [pc, #0x290]         ; 020FAE60 90029fe5
	add      r1, sp, #8               ; 020FAE64 08108de2
	ldrsh    r5, [r0, #0xc]           ; 020FAE68 fc50d0e1
	add      r2, sp, #0xc             ; 020FAE6C 0c208de2
	add      r4, r5, #2               ; 020FAE70 024085e2
	ldr      r0, [r6, r4, lsl #2]     ; 020FAE74 040196e7
	bl       ObjGetPosition           ; 020FAE78 0528feeb
	cmp      r5, #0                   ; 020FAE7C 000055e3
	bne      .loc_020FAEA8            ; 020FAE80 0800001a
	ldr      r0, [sp, #8]             ; 020FAE84 08009de5
	add      r0, r0, #4               ; 020FAE88 040080e2
	str      r0, [sp, #8]             ; 020FAE8C 08008de5
	cmp      r0, #0x80                ; 020FAE90 800050e3
	movge    r0, #0x80                ; 020FAE94 8000a0a3
	strge    r0, [sp, #8]             ; 020FAE98 08008da5
	movge    r0, #0x104               ; 020FAE9C 410fa0a3
	strge    r0, [r6, #0xd0]          ; 020FAEA0 d00086a5
	b        .loc_020FAEC8            ; 020FAEA4 070000ea
.loc_020FAEA8:
	ldr      r0, [sp, #8]             ; 020FAEA8 08009de5
	sub      r0, r0, #4               ; 020FAEAC 040040e2
	str      r0, [sp, #8]             ; 020FAEB0 08008de5
	cmp      r0, #0x80                ; 020FAEB4 800050e3
	movle    r0, #0x80                ; 020FAEB8 8000a0d3
	strle    r0, [sp, #8]             ; 020FAEBC 08008dd5
	movle    r0, #0x104               ; 020FAEC0 410fa0d3
	strle    r0, [r6, #0xd0]          ; 020FAEC4 d00086d5
.loc_020FAEC8:
	ldr      r0, [r6, r4, lsl #2]     ; 020FAEC8 040196e7
	ldr      r1, [sp, #8]             ; 020FAECC 08109de5
	ldr      r2, [sp, #0xc]           ; 020FAED0 0c209de5
	bl       ObjSetPosition           ; 020FAED4 e227feeb
	add      sp, sp, #0x10            ; 020FAED8 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAEDC f081bde8
.loc_020FAEE0:
	ldr      r0, [pc, #0x210]         ; 020FAEE0 10029fe5
	add      r1, sp, #8               ; 020FAEE4 08108de2
	ldrsh    r5, [r0, #0xc]           ; 020FAEE8 fc50d0e1
	add      r2, sp, #0xc             ; 020FAEEC 0c208de2
	add      r7, r5, #2               ; 020FAEF0 027085e2
	ldr      r0, [r6, r7, lsl #2]     ; 020FAEF4 070196e7
	bl       ObjGetPosition           ; 020FAEF8 e527feeb
	ldr      r1, [sp, #0xc]           ; 020FAEFC 0c109de5
	rsb      r0, r4, #0xf6            ; 020FAF00 f60064e2
	sub      r1, r1, #4               ; 020FAF04 041041e2
	str      r1, [sp, #0xc]           ; 020FAF08 0c108de5
	cmp      r1, r0                   ; 020FAF0C 000051e1
	bgt      .loc_020FAF40            ; 020FAF10 0a0000ca
	mov      ip, r0                   ; 020FAF14 00c0a0e1
	mov      r2, #0                   ; 020FAF18 0020a0e3
	ldr      r0, [pc, #0x1d0]         ; 020FAF1C d0019fe5
	sub      r3, r2, #1               ; 020FAF20 013042e2
	mov      r1, #0x1e                ; 020FAF24 1e10a0e3
	str      ip, [sp, #0xc]           ; 020FAF28 0cc08de5
	bl       Sub_020B8A78             ; 020FAF2C d1f6feeb
	ldr      r0, [r6, r7, lsl #2]     ; 020FAF30 070196e7
	mov      r1, r8                   ; 020FAF34 0810a0e1
	bl       ObjFlagsSet              ; 020FAF38 5128feeb
	str      r4, [r6, #0xd0]          ; 020FAF3C d04086e5
.loc_020FAF40:
	ldr      r0, [r6, r7, lsl #2]     ; 020FAF40 070196e7
	ldr      r1, [sp, #8]             ; 020FAF44 08109de5
	ldr      r2, [sp, #0xc]           ; 020FAF48 0c209de5
	bl       ObjSetPosition           ; 020FAF4C c427feeb
	ldr      r0, [sp, #0xc]           ; 020FAF50 0c009de5
	cmp      r0, #0x18                ; 020FAF54 180050e3
	bgt      .loc_020FAF6C            ; 020FAF58 030000ca
	add      r0, r5, #4               ; 020FAF5C 040085e2
	ldr      r0, [r6, r0, lsl #2]     ; 020FAF60 000196e7
	mov      r1, #2                   ; 020FAF64 0210a0e3
	bl       ObjFlagsClear            ; 020FAF68 4f28feeb
.loc_020FAF6C:
	ldr      r2, [sp, #0xc]           ; 020FAF6C 0c209de5
	add      r0, r5, #4               ; 020FAF70 040085e2
	ldr      r0, [r6, r0, lsl #2]     ; 020FAF74 000196e7
	ldr      r1, [sp, #8]             ; 020FAF78 08109de5
	add      r2, r2, #0xc0            ; 020FAF7C c02082e2
	bl       ObjSetPosition           ; 020FAF80 b727feeb
	add      sp, sp, #0x10            ; 020FAF84 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAF88 f081bde8
.loc_020FAF8C:
	ldr      r0, [pc, #0x160]         ; 020FAF8C 60019fe5
	bl       Sub_020B8A98             ; 020FAF90 c0f6feeb
	cmp      r0, #1                   ; 020FAF94 010050e3
	addne    sp, sp, #0x10            ; 020FAF98 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020FAF9C f081bd18
	mov      r0, r7                   ; 020FAFA0 0700a0e1
	mov      r2, r0                   ; 020FAFA4 0020a0e1
	mov      r1, r5                   ; 020FAFA8 0510a0e1
	mov      r3, #8                   ; 020FAFAC 0830a0e3
	bl       ScreenEffectStart        ; 020FAFB0 0dfafdeb
	mov      r0, #0x118               ; 020FAFB4 460fa0e3
	add      sp, sp, #0x10            ; 020FAFB8 10d08de2
	str      r0, [r6, #0xd0]          ; 020FAFBC d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAFC0 f081bde8
.loc_020FAFC4:
	mov      r0, r7                   ; 020FAFC4 0700a0e1
	bl       ScreenEffectIsIdle       ; 020FAFC8 54fafdeb
	cmp      r0, #1                   ; 020FAFCC 010050e3
	moveq    r0, #0x190               ; 020FAFD0 190ea003
	add      sp, sp, #0x10            ; 020FAFD4 10d08de2
	streq    r0, [r6, #0xd0]          ; 020FAFD8 d0008605
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAFDC f081bde8
.loc_020FAFE0:
	bl       Sub_020FB928             ; 020FAFE0 500200eb
	add      r0, r4, #0x8c            ; 020FAFE4 8c0084e2
	add      sp, sp, #0x10            ; 020FAFE8 10d08de2
	str      r0, [r6, #0xd0]          ; 020FAFEC d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FAFF0 f081bde8
.loc_020FAFF4:
	bl       Sub_020B7084             ; 020FAFF4 22f0feeb
	cmp      r0, #1                   ; 020FAFF8 010050e3
	addne    sp, sp, #0x10            ; 020FAFFC 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020FB000 f081bd18
	bl       Sub_020FBA98             ; 020FB004 a30200eb
	mov      r0, #0x1a4               ; 020FB008 690fa0e3
	add      sp, sp, #0x10            ; 020FB00C 10d08de2
	str      r0, [r6, #0xd0]          ; 020FB010 d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FB014 f081bde8
.loc_020FB018:
	bl       Sub_020FBBA0             ; 020FB018 e00200eb
	cmp      r0, #1                   ; 020FB01C 010050e3
	addeq    r0, r4, #0xa0            ; 020FB020 a0008402
	add      sp, sp, #0x10            ; 020FB024 10d08de2
	streq    r0, [r6, #0xd0]          ; 020FB028 d0008605
	pop      {r4, r5, r6, r7, r8, pc} ; 020FB02C f081bde8
.loc_020FB030:
	mov      r0, #0x7f                ; 020FB030 7f00a0e3
	bl       SoundEffectIsPlaying     ; 020FB034 e144feeb
	mov      r4, r0                   ; 020FB038 0040a0e1
	ldr      r0, [pc, #0xb0]          ; 020FB03C b0009fe5
	bl       Sub_020B8A98             ; 020FB040 94f6feeb
	cmp      r0, #1                   ; 020FB044 010050e3
	addne    sp, sp, #0x10            ; 020FB048 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020FB04C f081bd18
	cmp      r4, #1                   ; 020FB050 010054e3
	addeq    sp, sp, #0x10            ; 020FB054 10d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020FB058 f081bd08
	mov      r4, #0x1e                ; 020FB05C 1e40a0e3
	mov      r0, r7                   ; 020FB060 0700a0e1
	mov      r1, r5                   ; 020FB064 0510a0e1
	mov      r2, r7                   ; 020FB068 0720a0e1
	mov      r3, r4                   ; 020FB06C 0430a0e1
	bl       ScreenEffectStart        ; 020FB070 ddf9fdeb
	mov      r0, r5                   ; 020FB074 0500a0e1
	mov      r1, r5                   ; 020FB078 0510a0e1
	mov      r2, r7                   ; 020FB07C 0720a0e1
	mov      r3, r4                   ; 020FB080 0430a0e1
	bl       ScreenEffectStart        ; 020FB084 d8f9fdeb
	mov      r0, r4                   ; 020FB088 0400a0e1
	bl       MusicStop                ; 020FB08C 0f44feeb
	mov      r0, #0x1b8               ; 020FB090 6e0fa0e3
	add      sp, sp, #0x10            ; 020FB094 10d08de2
	str      r0, [r6, #0xd0]          ; 020FB098 d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FB09C f081bde8
.loc_020FB0A0:
	mov      r0, r7                   ; 020FB0A0 0700a0e1
	bl       ScreenEffectIsIdle       ; 020FB0A4 1dfafdeb
	cmp      r0, #1                   ; 020FB0A8 010050e3
	addne    sp, sp, #0x10            ; 020FB0AC 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020FB0B0 f081bd18
	ldr      r0, [r6, #0xd8]          ; 020FB0B4 d80096e5
	add      sp, sp, #0x10            ; 020FB0B8 10d08de2
	cmp      r0, #0                   ; 020FB0BC 000050e3
	ldr      r0, [r6, #0x110]         ; 020FB0C0 100196e5
	streq    r7, [r0]                 ; 020FB0C4 00708005
	strne    r5, [r0]                 ; 020FB0C8 00508015
	mov      r0, #0x1cc               ; 020FB0CC 730fa0e3
	str      r0, [r6, #0xd0]          ; 020FB0D0 d00086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020FB0D4 f081bde8
.loc_020FB0D8:
	bl       TaskGetCurrent           ; 020FB0D8 18f8fdeb
	bl       TaskDelete               ; 020FB0DC 0df8fdeb
	add      sp, sp, #0x10            ; 020FB0E0 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FB0E4 f081bde8
	.word    0x0223B700          ; 020FB0E8
	.word    0x0000010E          ; 020FB0EC
	.word    0x00002710          ; 020FB0F0
	.word    0x0223B748          ; 020FB0F4
	.word    0x0223B800          ; 020FB0F8


Sub_020FB0FC::
; Contains a loop
; arm at 0x020FB0FC, 0x230 bytes
; calls: Sub_02080ED8, Sub_02080EC0, ObjDestroy, PaletteAnimStop, MsgFreeSlot, CanvasFree, AllocCountDec, HeapFree ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020FB0FC f8432de9
	ldr      r6, [pc, #0x214]         ; 020FB100 14629fe5
	mov      r4, #3                   ; 020FB104 0340a0e3
	ldr      r1, [r6, #0xdc]          ; 020FB108 dc1096e5
	mov      r0, r4                   ; 020FB10C 0400a0e1
	mov      r5, #0                   ; 020FB110 0050a0e3
	bl       Sub_02080ED8             ; 020FB114 6f17feeb
	ldr      r1, [r6, #0xe0]          ; 020FB118 e01096e5
	mov      r0, #2                   ; 020FB11C 0200a0e3
	bl       Sub_02080ED8             ; 020FB120 6c17feeb
	ldr      r1, [r6, #0xe4]          ; 020FB124 e41096e5
	mov      r0, r4                   ; 020FB128 0400a0e1
	bl       Sub_02080EC0             ; 020FB12C 6317feeb
	ldr      r1, [r6, #0xe8]          ; 020FB130 e81096e5
	mov      r0, #1                   ; 020FB134 0100a0e3
	bl       Sub_02080EC0             ; 020FB138 6017feeb
	mov      r7, r5                   ; 020FB13C 0570a0e1
	mvn      r4, #0                   ; 020FB140 0040e0e3
.loc_020FB144:
	ldr      r0, [r6, r7, lsl #2]     ; 020FB144 070196e7
	cmp      r0, r4                   ; 020FB148 040050e1
	beq      .loc_020FB158            ; 020FB14C 0100000a
	bl       ObjDestroy               ; 020FB150 1327feeb
	str      r4, [r6, r7, lsl #2]     ; 020FB154 074186e7
.loc_020FB158:
	add      r0, r7, #1               ; 020FB158 010087e2
	lsl      r0, r0, #0x10            ; 020FB15C 0008a0e1
	asr      r7, r0, #0x10            ; 020FB160 4078a0e1
	cmp      r7, #0x10                ; 020FB164 100057e3
	blt      .loc_020FB144            ; 020FB168 f5ffffba
	mov      r4, #0                   ; 020FB16C 0040a0e3
.loc_020FB170:
	add      r0, r6, r4, lsl #2       ; 020FB170 040186e0
	ldr      r0, [r0, #0x40]          ; 020FB174 400090e5
	cmp      r0, #0                   ; 020FB178 000050e3
	beq      .loc_020FB18C            ; 020FB17C 0200000a
	bl       PaletteAnimStop          ; 020FB180 8e3ffeeb
	add      r0, r6, r4, lsl #2       ; 020FB184 040186e0
	str      r5, [r0, #0x40]          ; 020FB188 405080e5
.loc_020FB18C:
	add      r0, r4, #1               ; 020FB18C 010084e2
	lsl      r0, r0, #0x10            ; 020FB190 0008a0e1
	asr      r4, r0, #0x10            ; 020FB194 4048a0e1
	cmp      r4, #2                   ; 020FB198 020054e3
	blt      .loc_020FB170            ; 020FB19C f3ffffba
	mov      r7, #0                   ; 020FB1A0 0070a0e3
	mvn      r4, #0                   ; 020FB1A4 0040e0e3
.loc_020FB1A8:
	add      r0, r6, r7, lsl #2       ; 020FB1A8 070186e0
	ldr      r0, [r0, #0x98]          ; 020FB1AC 980090e5
	cmp      r0, r4                   ; 020FB1B0 040050e1
	beq      .loc_020FB1C4            ; 020FB1B4 0200000a
	bl       MsgFreeSlot              ; 020FB1B8 96a9feeb
	add      r0, r6, r7, lsl #2       ; 020FB1BC 070186e0
	str      r4, [r0, #0x98]          ; 020FB1C0 984080e5
.loc_020FB1C4:
	add      r0, r7, #1               ; 020FB1C4 010087e2
	lsl      r0, r0, #0x10            ; 020FB1C8 0008a0e1
	asr      r7, r0, #0x10            ; 020FB1CC 4078a0e1
	cmp      r7, #2                   ; 020FB1D0 020057e3
	blt      .loc_020FB1A8            ; 020FB1D4 f3ffffba
	ldr      r8, [pc, #0x140]         ; 020FB1D8 40819fe5
	mov      r7, #0                   ; 020FB1DC 0070a0e3
	mvn      r4, #0                   ; 020FB1E0 0040e0e3
.loc_020FB1E4:
	add      r1, r6, r7, lsl #2       ; 020FB1E4 071186e0
	ldr      r0, [r1, #0x90]          ; 020FB1E8 900091e5
	cmp      r0, r4                   ; 020FB1EC 040050e1
	beq      .loc_020FB204            ; 020FB1F0 0300000a
	ldr      r0, [r1, #0x88]          ; 020FB1F4 880091e5
	bl       CanvasFree               ; 020FB1F8 42f4feeb
	add      r0, r6, r7, lsl #2       ; 020FB1FC 070186e0
	str      r4, [r0, #0x90]          ; 020FB200 904080e5
.loc_020FB204:
	add      r0, r6, r7, lsl #2       ; 020FB204 070186e0
	ldr      sb, [r0, #0x88]          ; 020FB208 889090e5
	cmp      sb, #0                   ; 020FB20C 000059e3
	beq      .loc_020FB218            ; 020FB210 0000000a
	bl       AllocCountDec            ; 020FB214 c5fbfdeb
.loc_020FB218:
	ldr      r0, [r8]                 ; 020FB218 000098e5
	mov      r1, sb                   ; 020FB21C 0910a0e1
	bl       HeapFree                 ; 020FB220 35b5fceb
	add      r0, r7, #1               ; 020FB224 010087e2
	add      r1, r6, r7, lsl #2       ; 020FB228 071186e0
	lsl      r0, r0, #0x10            ; 020FB22C 0008a0e1
	asr      r7, r0, #0x10            ; 020FB230 4078a0e1
	str      r5, [r1, #0x88]          ; 020FB234 885081e5
	cmp      r7, #2                   ; 020FB238 020057e3
	blt      .loc_020FB1E4            ; 020FB23C e8ffffba
	ldr      r4, [r6, #0x108]         ; 020FB240 084196e5
	cmp      r4, #0                   ; 020FB244 000054e3
	beq      .loc_020FB250            ; 020FB248 0000000a
	bl       AllocCountDec            ; 020FB24C b7fbfdeb
.loc_020FB250:
	ldr      r0, [pc, #0xc8]          ; 020FB250 c8009fe5
	mov      r1, r4                   ; 020FB254 0410a0e1
	ldr      r0, [r0]                 ; 020FB258 000090e5
	bl       HeapFree                 ; 020FB25C 26b5fceb
	str      r5, [r6, #0x108]         ; 020FB260 085186e5
	mov      r0, #4                   ; 020FB264 0400a0e3
	bl       ResourceRefRelease       ; 020FB268 cd36feeb
	ldr      r0, [r6, #0xd4]          ; 020FB26C d40096e5
	tst      r0, #1                   ; 020FB270 010010e3
	beq      .loc_020FB280            ; 020FB274 0100000a
	bl       Thunk_0207B41C           ; 020FB278 6700feeb
	bl       Display_02083B54         ; 020FB27C 3422feeb
.loc_020FB280:
	bl       SoundFreeLoaded          ; 020FB280 2243feeb
	ldr      r1, [pc, #0x98]          ; 020FB284 98109fe5
	mov      r0, #0                   ; 020FB288 0000a0e3
	str      r0, [r1]                 ; 020FB28C 000081e5
	ldr      r1, [r6, #0xd8]          ; 020FB290 d81096e5
	cmp      r1, #0                   ; 020FB294 000051e3
	bne      .loc_020FB2E0            ; 020FB298 1000001a
	ldr      r2, [r6, #0x110]         ; 020FB29C 102196e5
	ldr      r1, [pc, #0x80]          ; 020FB2A0 80109fe5
	str      r0, [r2]                 ; 020FB2A4 000082e5
	ldrsh    r2, [r1, #0xc]           ; 020FB2A8 fc20d1e1
	ldr      r1, [r6, #0x114]         ; 020FB2AC 141196e5
	str      r2, [r1]                 ; 020FB2B0 002081e5
.loc_020FB2B4:
	add      r2, r6, r0, lsl #1       ; 020FB2B4 802086e0
	add      r1, r0, #1               ; 020FB2B8 011080e2
	ldrh     r3, [r2, #0xec]          ; 020FB2BC bc3ed2e1
	lsl      r1, r1, #0x10            ; 020FB2C0 0118a0e1
	lsl      r4, r0, #1               ; 020FB2C4 8040a0e1
	ldr      r2, [r6, #0x118]         ; 020FB2C8 182196e5
	asr      r0, r1, #0x10            ; 020FB2CC 4108a0e1
	strh     r3, [r2, r4]             ; 020FB2D0 b43082e1
	cmp      r0, #5                   ; 020FB2D4 050050e3
	blt      .loc_020FB2B4            ; 020FB2D8 f5ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020FB2DC f883bde8
.loc_020FB2E0:
	ldr      r1, [r6, #0x110]         ; 020FB2E0 101196e5
	mov      r2, #1                   ; 020FB2E4 0120a0e3
	str      r2, [r1]                 ; 020FB2E8 002081e5
	ldr      r1, [r6, #0x114]         ; 020FB2EC 141196e5
	sub      r2, r2, #2               ; 020FB2F0 022042e2
	str      r2, [r1]                 ; 020FB2F4 002081e5
.loc_020FB2F8:
	add      r1, r0, #1               ; 020FB2F8 011080e2
	lsl      r1, r1, #0x10            ; 020FB2FC 0118a0e1
	lsl      r2, r0, #1               ; 020FB300 8020a0e1
	ldr      r3, [r6, #0x118]         ; 020FB304 183196e5
	asr      r0, r1, #0x10            ; 020FB308 4108a0e1
	strh     r5, [r3, r2]             ; 020FB30C b25083e1
	cmp      r0, #5                   ; 020FB310 050050e3
	blt      .loc_020FB2F8            ; 020FB314 f7ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020FB318 f883bde8
	.word    0x0223B700          ; 020FB31C
	.word    0x02173614          ; 020FB320
	.word    0x0223B6D8          ; 020FB324
	.word    0x0223B800          ; 020FB328


Sub_020FB32C::
; Contains a loop
; arm at 0x020FB32C, 0x2A8 bytes
; calls: HeapAlloc, AllocCountInc, Sub_02080EAC, Sub_02080E98, Sub_02111070, Sub_020B7EE0, Sub_0208AC90, Thunk_02111084 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020FB32C f8472de9
	sub      sp, sp, #0xc             ; 020FB330 0cd04de2
	ldr      r0, [pc, #0x288]         ; 020FB334 88029fe5
	mov      r3, #0                   ; 020FB338 0030a0e3
	ldr      r2, [pc, #0x284]         ; 020FB33C 84229fe5
	strh     r3, [r0, #0xc]           ; 020FB340 bc30c0e1
	ldr      r0, [r2, #0x110]         ; 020FB344 100192e5
	sub      r1, r3, #1               ; 020FB348 011043e2
	str      r1, [r0]                 ; 020FB34C 001080e5
.loc_020FB350:
	add      r0, r3, #1               ; 020FB350 010083e2
	lsl      r0, r0, #0x10            ; 020FB354 0008a0e1
	str      r1, [r2, r3, lsl #2]     ; 020FB358 031182e7
	asr      r3, r0, #0x10            ; 020FB35C 4038a0e1
	cmp      r3, #0x10                ; 020FB360 100053e3
	blt      .loc_020FB350            ; 020FB364 f9ffffba
	mov      r4, #0                   ; 020FB368 0040a0e3
	mov      r3, r4                   ; 020FB36C 0430a0e1
.loc_020FB370:
	add      r0, r4, #1               ; 020FB370 010084e2
	lsl      r0, r0, #0x10            ; 020FB374 0008a0e1
	add      r1, r2, r4, lsl #2       ; 020FB378 041182e0
	asr      r4, r0, #0x10            ; 020FB37C 4048a0e1
	str      r3, [r1, #0x40]          ; 020FB380 403081e5
	cmp      r4, #2                   ; 020FB384 020054e3
	blt      .loc_020FB370            ; 020FB388 f8ffffba
	ldr      r8, [pc, #0x234]         ; 020FB38C 34829fe5
	mvn      r2, #0                   ; 020FB390 0020e0e3
.loc_020FB394:
	add      r0, r3, #1               ; 020FB394 010083e2
	lsl      r0, r0, #0x10            ; 020FB398 0008a0e1
	add      r1, r8, r3, lsl #2       ; 020FB39C 031188e0
	asr      r3, r0, #0x10            ; 020FB3A0 4038a0e1
	str      r2, [r1, #0x98]          ; 020FB3A4 982081e5
	cmp      r3, #2                   ; 020FB3A8 020053e3
	blt      .loc_020FB394            ; 020FB3AC f8ffffba
	ldr      r4, [pc, #0x214]         ; 020FB3B0 14429fe5
	mov      sl, #0                   ; 020FB3B4 00a0a0e3
	mvn      r5, #0                   ; 020FB3B8 0050e0e3
	mov      r7, #0x50                ; 020FB3BC 5070a0e3
	mov      r6, #4                   ; 020FB3C0 0460a0e3
.loc_020FB3C4:
	ldr      r0, [r4]                 ; 020FB3C4 000094e5
	mov      r1, r7                   ; 020FB3C8 0710a0e1
	mov      r2, r6                   ; 020FB3CC 0620a0e1
	bl       HeapAlloc                ; 020FB3D0 bdb4fceb
	movs     sb, r0                   ; 020FB3D4 0090b0e1
	beq      .loc_020FB3E0            ; 020FB3D8 0000000a
	bl       AllocCountInc            ; 020FB3DC 4dfbfdeb
.loc_020FB3E0:
	add      r0, sl, #1               ; 020FB3E0 01008ae2
	add      r1, r8, sl, lsl #2       ; 020FB3E4 0a1188e0
	lsl      r0, r0, #0x10            ; 020FB3E8 0008a0e1
	str      sb, [r1, #0x88]          ; 020FB3EC 889081e5
	asr      sl, r0, #0x10            ; 020FB3F0 40a8a0e1
	str      r5, [r1, #0x90]          ; 020FB3F4 905081e5
	cmp      sl, #2                   ; 020FB3F8 02005ae3
	blt      .loc_020FB3C4            ; 020FB3FC f0ffffba
	ldr      r0, [pc, #0x1c4]         ; 020FB400 c4019fe5
	mov      r1, #0x100               ; 020FB404 011ca0e3
	ldr      r0, [r0]                 ; 020FB408 000090e5
	mov      r2, #4                   ; 020FB40C 0420a0e3
	bl       HeapAlloc                ; 020FB410 adb4fceb
	movs     r4, r0                   ; 020FB414 0040b0e1
	beq      .loc_020FB420            ; 020FB418 0000000a
	bl       AllocCountInc            ; 020FB41C 3dfbfdeb
.loc_020FB420:
	mov      r2, #0                   ; 020FB420 0020a0e3
	str      r4, [r8, #0x108]         ; 020FB424 084188e5
	mov      r6, r2                   ; 020FB428 0260a0e1
.loc_020FB42C:
	add      r0, r2, #1               ; 020FB42C 010082e2
	ldr      r1, [r8, #0x108]         ; 020FB430 081198e5
	lsl      r0, r0, #0x10            ; 020FB434 0008a0e1
	strb     r6, [r1, r2]             ; 020FB438 0260c1e7
	asr      r2, r0, #0x10            ; 020FB43C 4028a0e1
	cmp      r2, #0x100               ; 020FB440 010c52e3
	blt      .loc_020FB42C            ; 020FB444 f8ffffba
	mov      r4, #3                   ; 020FB448 0340a0e3
	mov      r0, r4                   ; 020FB44C 0400a0e1
	bl       Sub_02080EAC             ; 020FB450 9516feeb
	str      r0, [r8, #0xdc]          ; 020FB454 dc0088e5
	mov      r0, #2                   ; 020FB458 0200a0e3
	bl       Sub_02080EAC             ; 020FB45C 9216feeb
	str      r0, [r8, #0xe0]          ; 020FB460 e00088e5
	mov      r0, r4                   ; 020FB464 0400a0e1
	bl       Sub_02080E98             ; 020FB468 8a16feeb
	mov      sl, #1                   ; 020FB46C 01a0a0e3
	str      r0, [r8, #0xe4]          ; 020FB470 e40088e5
	mov      r0, sl                   ; 020FB474 0a00a0e1
	bl       Sub_02080E98             ; 020FB478 8616feeb
	str      r0, [r8, #0xe8]          ; 020FB47C e80088e5
	mov      r0, r6                   ; 020FB480 0600a0e1
	bl       Sub_02111070             ; 020FB484 f95600eb
	sub      r5, sl, #2               ; 020FB488 02504ae2
	mov      r1, r5                   ; 020FB48C 0510a0e1
	mov      r2, r5                   ; 020FB490 0520a0e1
	mov      r3, r5                   ; 020FB494 0530a0e1
	bl       Sub_020B7EE0             ; 020FB498 90f2feeb
	mov      sb, #0x6000              ; 020FB49C 069aa0e3
	mov      r7, #4                   ; 020FB4A0 0470a0e3
	mov      r4, #0xc                 ; 020FB4A4 0c40a0e3
	str      sb, [sp]                 ; 020FB4A8 00908de5
	mov      r0, #6                   ; 020FB4AC 0600a0e3
	mov      r1, r7                   ; 020FB4B0 0710a0e1
	mov      r2, r4                   ; 020FB4B4 0420a0e1
	mov      r3, sl                   ; 020FB4B8 0a30a0e1
	bl       Sub_0208AC90             ; 020FB4BC f33dfeeb
	str      r0, [r8, #0x40]          ; 020FB4C0 400088e5
	mov      r0, sl                   ; 020FB4C4 0a00a0e1
	bl       Sub_02111070             ; 020FB4C8 e85600eb
	mov      r1, r5                   ; 020FB4CC 0510a0e1
	mov      r2, r5                   ; 020FB4D0 0520a0e1
	mov      r3, r5                   ; 020FB4D4 0530a0e1
	bl       Sub_020B7EE0             ; 020FB4D8 80f2feeb
	mov      r2, r4                   ; 020FB4DC 0420a0e1
	mov      r3, sl                   ; 020FB4E0 0a30a0e1
	mov      r0, r7                   ; 020FB4E4 0700a0e1
	mov      r1, r7                   ; 020FB4E8 0710a0e1
	str      sb, [sp]                 ; 020FB4EC 00908de5
	bl       Sub_0208AC90             ; 020FB4F0 e63dfeeb
	ldr      r7, [pc, #0xcc]          ; 020FB4F4 cc709fe5
	str      r0, [r8, #0x44]          ; 020FB4F8 440088e5
	mov      r4, #0                   ; 020FB4FC 0040a0e3
.loc_020FB500:
	mov      r0, r6                   ; 020FB500 0600a0e1
	bl       Thunk_02111084           ; 020FB504 de5600eb
	mov      r1, r5                   ; 020FB508 0510a0e1
	mov      r2, r5                   ; 020FB50C 0520a0e1
	bl       Thunk_020B805C           ; 020FB510 d1f2feeb
	add      r1, r6, #1               ; 020FB514 011086e2
	lsl      r1, r1, #0x10            ; 020FB518 0118a0e1
	str      r0, [r8, r6, lsl #2]     ; 020FB51C 060188e7
	asr      r6, r1, #0x10            ; 020FB520 4168a0e1
	cmp      r6, #6                   ; 020FB524 060056e3
	blt      .loc_020FB500            ; 020FB528 f4ffffba
	ldr      r0, [pc, #0x9c]          ; 020FB52C 9c009fe5
	mov      r2, r4                   ; 020FB530 0420a0e1
	mov      r3, r5                   ; 020FB534 0530a0e1
	mov      r1, #0x1e                ; 020FB538 1e10a0e3
	bl       Sub_020B8A78             ; 020FB53C 4df5feeb
	bl       MsgAllocSlot             ; 020FB540 20a9feeb
	mov      r6, #1                   ; 020FB544 0160a0e3
	mov      r1, r6                   ; 020FB548 0610a0e1
	mov      r2, r6                   ; 020FB54C 0620a0e1
	mov      r3, r6                   ; 020FB550 0630a0e1
	str      r0, [r7, #0x98]          ; 020FB554 980087e5
	bl       MsgLoadPack              ; 020FB558 3ea8feeb
	mov      r5, #8                   ; 020FB55C 0850a0e3
	mov      r0, r4                   ; 020FB560 0400a0e1
	mov      r1, r4                   ; 020FB564 0410a0e1
	mov      r2, r4                   ; 020FB568 0420a0e1
	mov      r3, r5                   ; 020FB56C 0530a0e1
	bl       ScreenEffectStart        ; 020FB570 9df8fdeb
	mov      r3, r5                   ; 020FB574 0530a0e1
	mov      r0, r6                   ; 020FB578 0600a0e1
	mov      r1, r4                   ; 020FB57C 0410a0e1
	mov      r2, r4                   ; 020FB580 0420a0e1
	bl       ScreenEffectStart        ; 020FB584 98f8fdeb
	mov      r0, #0x20                ; 020FB588 2000a0e3
	str      r0, [sp]                 ; 020FB58C 00008de5
	mov      r0, #0x40                ; 020FB590 4000a0e3
	mov      r5, #2                   ; 020FB594 0250a0e3
	stmib    sp, {r0, r4}             ; 020FB598 11008de9
	mov      r0, r6                   ; 020FB59C 0600a0e1
	mov      r1, r5                   ; 020FB5A0 0510a0e1
	mov      r2, r4                   ; 020FB5A4 0420a0e1
	mov      r3, r4                   ; 020FB5A8 0430a0e1
	bl       GfxDrawClipped           ; 020FB5AC d007feeb
	mov      r0, r6                   ; 020FB5B0 0600a0e1
	mov      r1, r5                   ; 020FB5B4 0510a0e1
	bl       Sub_020B8370             ; 020FB5B8 6cf3feeb
	add      sp, sp, #0xc             ; 020FB5BC 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020FB5C0 f887bde8
	.word    0x0223B800          ; 020FB5C4
	.word    0x0223B700          ; 020FB5C8
	.word    0x02173614          ; 020FB5CC
	.word    0x0223B748          ; 020FB5D0


Sub_020FB5D4::
; General logic (not yet identified)
; arm at 0x020FB5D4, 0x8C bytes
; calls: Sub_020B8980, Sub_020B89C0, BgSetScroll
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020FB5D4 78402de9
	sub      sp, sp, #0xc             ; 020FB5D8 0cd04de2
	mov      r5, #0                   ; 020FB5DC 0050a0e3
	mov      r6, r5                   ; 020FB5E0 0560a0e1
	cmp      r0, #0                   ; 020FB5E4 000050e3
	bne      .loc_020FB620            ; 020FB5E8 0c00001a
	str      r5, [sp]                 ; 020FB5EC 00508de5
	mov      r4, #0xc0                ; 020FB5F0 c040a0e3
	ldr      r0, [pc, #0x5c]          ; 020FB5F4 5c009fe5
	mov      r1, r5                   ; 020FB5F8 0510a0e1
	mov      r2, r4                   ; 020FB5FC 0420a0e1
	mov      r3, r5                   ; 020FB600 0530a0e1
	str      r5, [sp, #4]             ; 020FB604 04508de5
	sub      ip, r5, #4               ; 020FB608 04c045e2
	str      ip, [sp, #8]             ; 020FB60C 08c08de5
	bl       Sub_020B8980             ; 020FB610 daf4feeb
	mov      r2, r5                   ; 020FB614 0520a0e1
	mov      r3, r4                   ; 020FB618 0430a0e1
	b        .loc_020FB640            ; 020FB61C 070000ea
.loc_020FB620:
	cmp      r0, #1                   ; 020FB620 010050e3
	bne      .loc_020FB64C            ; 020FB624 0800001a
	ldr      r0, [pc, #0x28]          ; 020FB628 28009fe5
	bl       Sub_020B89C0             ; 020FB62C e3f4feeb
	ldr      r1, [pc, #0x24]          ; 020FB630 24109fe5
	mov      r6, r0                   ; 020FB634 0060a0e1
	ldrsh    r3, [r1, #0x6e]          ; 020FB638 fe36d1e1
	mov      r2, r5                   ; 020FB63C 0520a0e1
.loc_020FB640:
	mov      r0, #1                   ; 020FB640 0100a0e3
	mov      r1, #2                   ; 020FB644 0210a0e3
	bl       BgSetScroll              ; 020FB648 4011feeb
.loc_020FB64C:
	mov      r0, r6                   ; 020FB64C 0600a0e1
	add      sp, sp, #0xc             ; 020FB650 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FB654 7880bde8
	.word    0x0223B760          ; 020FB658
	.word    0x0223B700          ; 020FB65C


Sub_020FB660::
; Contains a loop
; arm at 0x020FB660, 0x168 bytes
; calls: Sub_020B8980, Thunk_02111084, ObjSetPosition, Sub_020B89C0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020FB660 f0402de9
	sub      sp, sp, #0xc             ; 020FB664 0cd04de2
	mov      r5, #0                   ; 020FB668 0050a0e3
	mov      r4, r5                   ; 020FB66C 0540a0e1
	cmp      r0, #0                   ; 020FB670 000050e3
	bne      .loc_020FB720            ; 020FB674 2900001a
	mov      r1, #4                   ; 020FB678 0410a0e3
	str      r5, [sp]                 ; 020FB67C 00508de5
	str      r1, [sp, #4]             ; 020FB680 04108de5
	ldr      r0, [pc, #0x134]         ; 020FB684 34019fe5
	mov      r2, r5                   ; 020FB688 0520a0e1
	mov      r3, r5                   ; 020FB68C 0530a0e1
	sub      r1, r1, #0x84            ; 020FB690 841041e2
	str      r5, [sp, #8]             ; 020FB694 08508de5
	bl       Sub_020B8980             ; 020FB698 b8f4feeb
	ldr      r6, [pc, #0x120]         ; 020FB69C 20619fe5
.loc_020FB6A0:
	lsl      r7, r5, #1               ; 020FB6A0 8570a0e1
	mov      r0, r7                   ; 020FB6A4 0700a0e1
	bl       Thunk_02111084           ; 020FB6A8 755600eb
	ldrsh    r3, [r0, #6]             ; 020FB6AC f630d0e1
	ldrsh    r1, [r6, #0x80]          ; 020FB6B0 f018d6e1
	ldrsh    r2, [r0, #8]             ; 020FB6B4 f820d0e1
	ldr      r0, [r6, r7, lsl #2]     ; 020FB6B8 070196e7
	add      r1, r3, r1               ; 020FB6BC 011083e0
	bl       ObjSetPosition           ; 020FB6C0 e725feeb
	add      r0, r5, #1               ; 020FB6C4 010085e2
	lsl      r0, r0, #0x10            ; 020FB6C8 0008a0e1
	asr      r5, r0, #0x10            ; 020FB6CC 4058a0e1
	cmp      r5, #2                   ; 020FB6D0 020055e3
	blt      .loc_020FB6A0            ; 020FB6D4 f1ffffba
	ldr      r6, [pc, #0xe4]          ; 020FB6D8 e4609fe5
	mov      r7, #0                   ; 020FB6DC 0070a0e3
.loc_020FB6E0:
	lsl      r5, r7, #1               ; 020FB6E0 8750a0e1
	add      r0, r5, #1               ; 020FB6E4 010085e2
	bl       Thunk_02111084           ; 020FB6E8 655600eb
	ldrsh    r3, [r0, #6]             ; 020FB6EC f630d0e1
	ldrsh    r1, [r6, #0x80]          ; 020FB6F0 f018d6e1
	add      r5, r6, r5, lsl #2       ; 020FB6F4 055186e0
	ldrsh    r2, [r0, #8]             ; 020FB6F8 f820d0e1
	ldr      r0, [r5, #4]             ; 020FB6FC 040095e5
	sub      r1, r3, r1               ; 020FB700 011043e0
	bl       ObjSetPosition           ; 020FB704 d625feeb
	add      r0, r7, #1               ; 020FB708 010087e2
	lsl      r0, r0, #0x10            ; 020FB70C 0008a0e1
	asr      r7, r0, #0x10            ; 020FB710 4078a0e1
	cmp      r7, #2                   ; 020FB714 020057e3
	blt      .loc_020FB6E0            ; 020FB718 f0ffffba
	b        .loc_020FB7B4            ; 020FB71C 240000ea
.loc_020FB720:
	cmp      r0, #1                   ; 020FB720 010050e3
	bne      .loc_020FB7B4            ; 020FB724 2200001a
	ldr      r0, [pc, #0x90]          ; 020FB728 90009fe5
	bl       Sub_020B89C0             ; 020FB72C a3f4feeb
	ldr      r6, [pc, #0x8c]          ; 020FB730 8c609fe5
	mov      r4, r0                   ; 020FB734 0040a0e1
.loc_020FB738:
	lsl      r7, r5, #1               ; 020FB738 8570a0e1
	mov      r0, r7                   ; 020FB73C 0700a0e1
	bl       Thunk_02111084           ; 020FB740 4f5600eb
	ldrsh    r3, [r0, #6]             ; 020FB744 f630d0e1
	ldrsh    r1, [r6, #0x80]          ; 020FB748 f018d6e1
	ldrsh    r2, [r0, #8]             ; 020FB74C f820d0e1
	ldr      r0, [r6, r7, lsl #2]     ; 020FB750 070196e7
	add      r1, r3, r1               ; 020FB754 011083e0
	bl       ObjSetPosition           ; 020FB758 c125feeb
	add      r0, r5, #1               ; 020FB75C 010085e2
	lsl      r0, r0, #0x10            ; 020FB760 0008a0e1
	asr      r5, r0, #0x10            ; 020FB764 4058a0e1
	cmp      r5, #2                   ; 020FB768 020055e3
	blt      .loc_020FB738            ; 020FB76C f1ffffba
	ldr      r6, [pc, #0x4c]          ; 020FB770 4c609fe5
	mov      r7, #0                   ; 020FB774 0070a0e3
.loc_020FB778:
	lsl      r5, r7, #1               ; 020FB778 8750a0e1
	add      r0, r5, #1               ; 020FB77C 010085e2
	bl       Thunk_02111084           ; 020FB780 3f5600eb
	ldrsh    r3, [r0, #6]             ; 020FB784 f630d0e1
	ldrsh    r1, [r6, #0x80]          ; 020FB788 f018d6e1
	add      r5, r6, r5, lsl #2       ; 020FB78C 055186e0
	ldrsh    r2, [r0, #8]             ; 020FB790 f820d0e1
	ldr      r0, [r5, #4]             ; 020FB794 040095e5
	sub      r1, r3, r1               ; 020FB798 011043e0
	bl       ObjSetPosition           ; 020FB79C b025feeb
	add      r0, r7, #1               ; 020FB7A0 010087e2
	lsl      r0, r0, #0x10            ; 020FB7A4 0008a0e1
	asr      r7, r0, #0x10            ; 020FB7A8 4078a0e1
	cmp      r7, #2                   ; 020FB7AC 020057e3
	blt      .loc_020FB778            ; 020FB7B0 f0ffffba
.loc_020FB7B4:
	mov      r0, r4                   ; 020FB7B4 0400a0e1
	add      sp, sp, #0xc             ; 020FB7B8 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FB7BC f080bde8
	.word    0x0223B774          ; 020FB7C0
	.word    0x0223B700          ; 020FB7C4


Sub_020FB7C8::
; Leaf function (calls nothing)
; arm at 0x020FB7C8, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 020FB7C8 08209fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 020FB7CC 08c09fe5
	ldr      r0, [r2, r0, lsl #2]     ; 020FB7D0 000192e7
	bx       ip                       ; 020FB7D4 1cff2fe1
	.word    0x0223B700          ; 020FB7D8
	; func pointer -> ObjSetAnim
	.word    0x02084F00          ; 020FB7DC


Sub_020FB7E0::
; Leaf function (calls nothing)
; arm at 0x020FB7E0, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 020FB7E0 0c209fe5
	add      r0, r0, #2               ; 020FB7E4 020080e2
	ldr      r0, [r2, r0, lsl #2]     ; 020FB7E8 000192e7
	; func pointer
	ldr      ip, [pc, #4]             ; 020FB7EC 04c09fe5
	bx       ip                       ; 020FB7F0 1cff2fe1
	.word    0x0223B700          ; 020FB7F4
	; func pointer -> ObjSetAnim
	.word    0x02084F00          ; 020FB7F8


Sub_020FB7FC::
; General logic (not yet identified)
; arm at 0x020FB7FC, 0x12C bytes
; calls: PadGetPressed, Thunk_021110B8, TouchFindRect, Sub_020FB7C8, SoundEffectPlay, Sub_020FB7E0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020FB7FC f0412de9
	ldr      r7, [pc, #0x11c]         ; 020FB800 1c719fe5
	mov      r4, #0                   ; 020FB804 0040a0e3
	ldrsh    r5, [r7, #0xc]           ; 020FB808 fc50d7e1
	bl       PadGetPressed            ; 020FB80C ebfafdeb
	mov      r6, r0                   ; 020FB810 0060a0e1
	mov      r0, r4                   ; 020FB814 0400a0e1
	bl       Thunk_021110B8           ; 020FB818 265600eb
	mov      r8, #2                   ; 020FB81C 0280a0e3
	mov      r1, r0                   ; 020FB820 0010a0e1
	mov      r0, r4                   ; 020FB824 0400a0e1
	mov      r2, r8                   ; 020FB828 0820a0e1
	bl       TouchFindRect            ; 020FB82C b6f4feeb
	mov      r0, r4                   ; 020FB830 0400a0e1
	bl       Thunk_021110B8           ; 020FB834 1f5600eb
	mov      r2, r8                   ; 020FB838 0820a0e1
	mov      r8, #1                   ; 020FB83C 0180a0e3
	mov      r1, r0                   ; 020FB840 0010a0e1
	mov      r0, r8                   ; 020FB844 0800a0e1
	bl       TouchFindRect            ; 020FB848 aff4feeb
	tst      r6, #0x20                ; 020FB84C 200016e3
	strhne   r4, [r7, #0xc]           ; 020FB850 bc40c711
	bne      .loc_020FB860            ; 020FB854 0100001a
	tst      r6, #0x10                ; 020FB858 100016e3
	strhne   r8, [r7, #0xc]           ; 020FB85C bc80c711
.loc_020FB860:
	cmp      r0, #0                   ; 020FB860 000050e3
	mov      r2, #0                   ; 020FB864 0020a0e3
	blt      .loc_020FB884            ; 020FB868 050000ba
	cmp      r0, #1                   ; 020FB86C 010050e3
	ldrle    r1, [pc, #0xac]          ; 020FB870 ac109fd5
	strhle   r0, [r1, #0xc]           ; 020FB874 bc00c1d1
	ldrshle  r0, [r1, #0xc]           ; 020FB878 fc00d1d1
	cmple    r5, r0                   ; 020FB87C 000055d1
	moveq    r2, #1                   ; 020FB880 0120a003
.loc_020FB884:
	tst      r6, #1                   ; 020FB884 010016e3
	mov      r0, #0                   ; 020FB888 0000a0e3
	bne      .loc_020FB898            ; 020FB88C 0100001a
	cmp      r2, #1                   ; 020FB890 010052e3
	bne      .loc_020FB89C            ; 020FB894 0000001a
.loc_020FB898:
	mov      r0, #1                   ; 020FB898 0100a0e3
.loc_020FB89C:
	cmp      r0, #0                   ; 020FB89C 000050e3
	beq      .loc_020FB8C4            ; 020FB8A0 0700000a
	cmp      r0, #1                   ; 020FB8A4 010050e3
	bne      .loc_020FB8C4            ; 020FB8A8 0500001a
	mov      r0, r5                   ; 020FB8AC 0500a0e1
	mov      r4, #1                   ; 020FB8B0 0140a0e3
	mov      r1, #3                   ; 020FB8B4 0310a0e3
	bl       Sub_020FB7C8             ; 020FB8B8 c2ffffeb
	mov      r0, r4                   ; 020FB8BC 0400a0e1
	bl       SoundEffectPlay          ; 020FB8C0 4342feeb
.loc_020FB8C4:
	ldr      r0, [pc, #0x58]          ; 020FB8C4 58009fe5
	ldrsh    r6, [r0, #0xc]           ; 020FB8C8 fc60d0e1
	cmp      r5, r6                   ; 020FB8CC 060055e1
	beq      .loc_020FB91C            ; 020FB8D0 1100000a
	mov      r0, r6                   ; 020FB8D4 0600a0e1
	mov      r1, #1                   ; 020FB8D8 0110a0e3
	bl       Sub_020FB7C8             ; 020FB8DC b9ffffeb
	rsb      r7, r6, #1               ; 020FB8E0 017066e2
	lsl      r0, r7, #0x10            ; 020FB8E4 0708a0e1
	asr      r0, r0, #0x10            ; 020FB8E8 4008a0e1
	mov      r1, #2                   ; 020FB8EC 0210a0e3
	bl       Sub_020FB7C8             ; 020FB8F0 b4ffffeb
	mov      r5, #0                   ; 020FB8F4 0050a0e3
	mov      r0, r6                   ; 020FB8F8 0600a0e1
	mov      r1, r5                   ; 020FB8FC 0510a0e1
	bl       Sub_020FB7E0             ; 020FB900 b6ffffeb
	lsl      r0, r7, #0x10            ; 020FB904 0708a0e1
	asr      r0, r0, #0x10            ; 020FB908 4008a0e1
	mov      r1, #0x27                ; 020FB90C 2710a0e3
	bl       Sub_020FB7E0             ; 020FB910 b2ffffeb
	mov      r0, r5                   ; 020FB914 0500a0e1
	bl       SoundEffectPlay          ; 020FB918 2d42feeb
.loc_020FB91C:
	mov      r0, r4                   ; 020FB91C 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020FB920 f081bde8
	.word    0x0223B800          ; 020FB924


Sub_020FB928::
; Contains a loop
; arm at 0x020FB928, 0x170 bytes
; calls: GfxDrawClipped, ObjFlagsSet, ScreenEffectStart, Sub_02111094, MsgGetString, MsgExpandEscapes, Sub_020B6F9C, Sub_020B6F64
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020FB928 70402de9
	sub      sp, sp, #0xd0            ; 020FB92C d0d04de2
	mov      r4, #0x20                ; 020FB930 2040a0e3
	mov      r6, #0                   ; 020FB934 0060a0e3
	str      r4, [sp]                 ; 020FB938 00408de5
	stmib    sp, {r4, r6}             ; 020FB93C 50008de9
	mov      r0, r6                   ; 020FB940 0600a0e1
	mov      r1, r6                   ; 020FB944 0610a0e1
	mov      r2, r6                   ; 020FB948 0620a0e1
	mov      r3, r6                   ; 020FB94C 0630a0e1
	bl       GfxDrawClipped           ; 020FB950 e706feeb
	str      r4, [sp]                 ; 020FB954 00408de5
	mov      r0, r6                   ; 020FB958 0600a0e1
	mov      r2, r6                   ; 020FB95C 0620a0e1
	mov      r3, r6                   ; 020FB960 0630a0e1
	mov      r1, #1                   ; 020FB964 0110a0e3
	stmib    sp, {r4, r6}             ; 020FB968 50008de9
	bl       GfxDrawClipped           ; 020FB96C e006feeb
	ldr      r5, [pc, #0x114]         ; 020FB970 14519fe5
	mov      r4, #2                   ; 020FB974 0240a0e3
.loc_020FB978:
	ldr      r0, [r5, r6, lsl #2]     ; 020FB978 060195e7
	mov      r1, r4                   ; 020FB97C 0410a0e1
	bl       ObjFlagsSet              ; 020FB980 bf25feeb
	add      r0, r6, #1               ; 020FB984 010086e2
	lsl      r0, r0, #0x10            ; 020FB988 0008a0e1
	asr      r6, r0, #0x10            ; 020FB98C 4068a0e1
	cmp      r6, #4                   ; 020FB990 040056e3
	blt      .loc_020FB978            ; 020FB994 f7ffffba
	mov      r5, #0                   ; 020FB998 0050a0e3
	mov      r0, r5                   ; 020FB99C 0500a0e1
	mov      r1, r5                   ; 020FB9A0 0510a0e1
	mov      r2, r5                   ; 020FB9A4 0520a0e1
	mov      r3, #8                   ; 020FB9A8 0830a0e3
	bl       ScreenEffectStart        ; 020FB9AC 8ef7fdeb
	mov      r0, #4                   ; 020FB9B0 0400a0e3
	mov      r2, #1                   ; 020FB9B4 0120a0e3
	mov      r1, #5                   ; 020FB9B8 0510a0e3
	str      r2, [sp, #0x64]          ; 020FB9BC 64208de5
	str      r5, [sp, #0x60]          ; 020FB9C0 60508de5
	str      r5, [sp, #0x68]          ; 020FB9C4 68508de5
	str      r1, [sp, #0x6c]          ; 020FB9C8 6c108de5
	str      r0, [sp, #0x70]          ; 020FB9CC 70008de5
	str      r0, [sp, #0x74]          ; 020FB9D0 74008de5
	mov      r2, r5                   ; 020FB9D4 0520a0e1
	add      r4, sp, #0x60            ; 020FB9D8 60408de2
.loc_020FB9DC:
	add      r1, r4, r5, lsl #1       ; 020FB9DC 851084e0
	add      r0, r5, #1               ; 020FB9E0 010085e2
	strh     r2, [r1, #0x18]          ; 020FB9E4 b821c1e1
	lsl      r0, r0, #0x10            ; 020FB9E8 0008a0e1
	strh     r2, [r1, #0x34]          ; 020FB9EC b423c1e1
	asr      r5, r0, #0x10            ; 020FB9F0 4058a0e1
	strh     r2, [r1, #0x50]          ; 020FB9F4 b025c1e1
	cmp      r5, #0xe                 ; 020FB9F8 0e0055e3
	blt      .loc_020FB9DC            ; 020FB9FC f6ffffba
	ldr      r0, [pc, #0x88]          ; 020FBA00 88009fe5
	ldrsh    r0, [r0, #0xc]           ; 020FBA04 fc00d0e1
	add      r0, r0, #4               ; 020FBA08 040080e2
	lsl      r0, r0, #1               ; 020FBA0C 8000a0e1
	bl       Sub_02111094             ; 020FBA10 9f5500eb
	ldr      r2, [pc, #0x70]          ; 020FBA14 70209fe5
	mov      r1, r0                   ; 020FBA18 0010a0e1
	ldr      r0, [r2, #0x98]          ; 020FBA1C 980092e5
	bl       MsgGetString             ; 020FBA20 91a7feeb
	ldr      r2, [sp, #0x6c]          ; 020FBA24 6c209de5
	add      r1, sp, #0x78            ; 020FBA28 78108de2
	lsl      r2, r2, #0x10            ; 020FBA2C 0228a0e1
	asr      r2, r2, #0x10            ; 020FBA30 4228a0e1
	mov      r5, r0                   ; 020FBA34 0050a0e1
	bl       MsgExpandEscapes         ; 020FBA38 c0a3feeb
	ldr      r0, [sp, #0x6c]          ; 020FBA3C 6c009de5
	add      r1, sp, #0xb0            ; 020FBA40 b0108de2
	lsl      r2, r0, #0x10            ; 020FBA44 0028a0e1
	mov      r0, r5                   ; 020FBA48 0500a0e1
	asr      r2, r2, #0x10            ; 020FBA4C 4228a0e1
	bl       MsgExpandEscapes         ; 020FBA50 baa3feeb
	ldr      r0, [pc, #0x38]          ; 020FBA54 38009fe5
	sub      r5, sp, #0x10            ; 020FBA58 10504de2
	mov      lr, r5                   ; 020FBA5C 05e0a0e1
	str      r0, [sp, #0xcc]          ; 020FBA60 cc008de5
	mov      ip, #7                   ; 020FBA64 07c0a0e3
.loc_020FBA68:
	ldm      r4!, {r0, r1, r2, r3}    ; 020FBA68 0f00b4e8
	stm      lr!, {r0, r1, r2, r3}    ; 020FBA6C 0f00aee8
	subs     ip, ip, #1               ; 020FBA70 01c05ce2
	bne      .loc_020FBA68            ; 020FBA74 fbffff1a
	ldm      r5, {r0, r1, r2, r3}     ; 020FBA78 0f0095e8
	bl       Sub_020B6F9C             ; 020FBA7C 46edfeeb
	bl       Sub_020B6F64             ; 020FBA80 37edfeeb
	add      sp, sp, #0xd0            ; 020FBA84 d0d08de2
	pop      {r4, r5, r6, pc}         ; 020FBA88 7080bde8
	.word    0x0223B700          ; 020FBA8C
	.word    0x0223B800          ; 020FBA90
	.word    0x0223B7EC          ; 020FBA94


Sub_020FBA98::
; General logic (not yet identified)
; arm at 0x020FBA98, 0x108 bytes
; calls: MsgNameSlotSet, Sub_02111094, MsgGetString, MsgExpandEscapes, MsgWindowOpen
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020FBA98 f8402de9
	sub      sp, sp, #0x58            ; 020FBA9C 58d04de2
	mov      r6, #1                   ; 020FBAA0 0160a0e3
	ldr      r2, [pc, #0xe4]          ; 020FBAA4 e4209fe5
	sub      r7, r6, #2               ; 020FBAA8 027046e2
	mov      r0, #0                   ; 020FBAAC 0000a0e3
	mov      r5, #4                   ; 020FBAB0 0450a0e3
	mov      r3, #5                   ; 020FBAB4 0530a0e3
	mov      r4, #6                   ; 020FBAB8 0640a0e3
	ldr      r1, [pc, #0xd0]          ; 020FBABC d0109fe5
	str      r0, [sp, #0xc]           ; 020FBAC0 0c008de5
	str      r6, [sp, #0x10]          ; 020FBAC4 10608de5
	str      r7, [sp, #0x14]          ; 020FBAC8 14708de5
	strb     r5, [sp, #0x18]          ; 020FBACC 1850cde5
	strb     r3, [sp, #0x19]          ; 020FBAD0 1930cde5
	strb     r4, [sp, #0x1a]          ; 020FBAD4 1a40cde5
	str      r6, [sp, #0x20]          ; 020FBAD8 20608de5
	str      r2, [sp, #0x30]          ; 020FBADC 30208de5
	str      r6, [sp, #0x34]          ; 020FBAE0 34608de5
	bl       MsgNameSlotSet           ; 020FBAE4 94a5feeb
	ldr      r0, [pc, #0xa8]          ; 020FBAE8 a8009fe5
	ldrsh    r0, [r0, #0xc]           ; 020FBAEC fc00d0e1
	add      r0, r0, #6               ; 020FBAF0 060080e2
	lsl      r0, r0, #1               ; 020FBAF4 8000a0e1
	bl       Sub_02111094             ; 020FBAF8 655500eb
	ldr      r7, [pc, #0x98]          ; 020FBAFC 98709fe5
	mov      r1, r0                   ; 020FBB00 0010a0e1
	ldr      r0, [r7, #0x98]          ; 020FBB04 980097e5
	bl       MsgGetString             ; 020FBB08 57a7feeb
	mov      r1, r0                   ; 020FBB0C 0010a0e1
	mov      r0, r6                   ; 020FBB10 0600a0e1
	str      r1, [sp]                 ; 020FBB14 00108de5
	bl       MsgNameSlotSet           ; 020FBB18 87a5feeb
	mov      r0, #0x10                ; 020FBB1C 1000a0e3
	bl       Sub_02111094             ; 020FBB20 5b5500eb
	mov      r1, r0                   ; 020FBB24 0010a0e1
	ldr      r0, [r7, #0x98]          ; 020FBB28 980097e5
	bl       MsgGetString             ; 020FBB2C 4ea7feeb
	str      r0, [sp]                 ; 020FBB30 00008de5
	ldr      r1, [r7, #0x108]         ; 020FBB34 081197e5
	mov      r2, #0x80                ; 020FBB38 8020a0e3
	bl       MsgExpandEscapes         ; 020FBB3C 7fa3feeb
	ldr      r1, [r7, #0x108]         ; 020FBB40 081197e5
	mov      r0, r5                   ; 020FBB44 0500a0e1
	str      r1, [sp]                 ; 020FBB48 00108de5
	bl       Sub_02111094             ; 020FBB4C 505500eb
	mov      r1, r0                   ; 020FBB50 0010a0e1
	ldr      r0, [r7, #0x98]          ; 020FBB54 980097e5
	bl       MsgGetString             ; 020FBB58 43a7feeb
	str      r0, [sp, #4]             ; 020FBB5C 04008de5
	mov      r0, r4                   ; 020FBB60 0400a0e1
	bl       Sub_02111094             ; 020FBB64 4a5500eb
	mov      r1, r0                   ; 020FBB68 0010a0e1
	ldr      r0, [r7, #0x98]          ; 020FBB6C 980097e5
	bl       MsgGetString             ; 020FBB70 3da7feeb
	str      r0, [sp, #8]             ; 020FBB74 08008de5
	ldr      r1, [sp]                 ; 020FBB78 00109de5
	add      r0, sp, #0xc             ; 020FBB7C 0c008de2
	add      r2, sp, #4               ; 020FBB80 04208de2
	bl       MsgWindowOpen            ; 020FBB84 cd74feeb
	add      sp, sp, #0x58            ; 020FBB88 58d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020FBB8C f880bde8
	.word    0x0223B7D8          ; 020FBB90
	.word    0x0223B7EC          ; 020FBB94
	.word    0x0223B800          ; 020FBB98
	.word    0x0223B700          ; 020FBB9C


Sub_020FBBA0::
; General logic (not yet identified)
; arm at 0x020FBBA0, 0x60 bytes
; calls: MsgWindowIsClosed, Sub_020B8A78, MusicStop, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FBBA0 38402de9
	mov      r5, #0                   ; 020FBBA4 0050a0e3
	bl       MsgWindowIsClosed        ; 020FBBA8 ee7bfeeb
	cmp      r0, #1                   ; 020FBBAC 010050e3
	bne      .loc_020FBBF0            ; 020FBBB0 0e00001a
	mov      r4, #0x1e                ; 020FBBB4 1e40a0e3
	ldr      r0, [pc, #0x38]          ; 020FBBB8 38009fe5
	mov      r1, r4                   ; 020FBBBC 0410a0e1
	mov      r2, r5                   ; 020FBBC0 0520a0e1
	sub      r3, r4, #0x1f            ; 020FBBC4 1f3044e2
	bl       Sub_020B8A78             ; 020FBBC8 aaf3feeb
	ldr      r0, [pc, #0x28]          ; 020FBBCC 28009fe5
	ldr      r0, [r0, #0xd8]          ; 020FBBD0 d80090e5
	cmp      r0, #0                   ; 020FBBD4 000050e3
	bne      .loc_020FBBEC            ; 020FBBD8 0300001a
	mov      r0, r4                   ; 020FBBDC 0400a0e1
	bl       MusicStop                ; 020FBBE0 3a41feeb
	mov      r0, #0x7f                ; 020FBBE4 7f00a0e3
	bl       SoundEffectPlay          ; 020FBBE8 7941feeb
.loc_020FBBEC:
	mov      r5, #1                   ; 020FBBEC 0150a0e3
.loc_020FBBF0:
	mov      r0, r5                   ; 020FBBF0 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020FBBF4 3880bde8
	.word    0x0223B748          ; 020FBBF8
	.word    0x0223B700          ; 020FBBFC


Sub_020FBC00::
; Leaf function (calls nothing)
; arm at 0x020FBC00, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FBC00 08402de9
	cmp      r0, #0                   ; 020FBC04 000050e3
	beq      .loc_020FBC10            ; 020FBC08 0000000a
	blx      r0                       ; 020FBC0C 30ff2fe1
.loc_020FBC10:
	ldr      r0, [pc]                 ; 020FBC10 00009fe5
	pop      {r3, pc}                 ; 020FBC14 0880bde8
	.word    0xFFE41136          ; 020FBC18


Sub_020FBC1C::
; Leaf function (calls nothing)
; arm at 0x020FBC1C, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FBC1C 08402de9
	cmp      r0, #0                   ; 020FBC20 000050e3
	beq      .loc_020FBC2C            ; 020FBC24 0000000a
	blx      r0                       ; 020FBC28 30ff2fe1
.loc_020FBC2C:
	ldr      r0, [pc]                 ; 020FBC2C 00009fe5
	pop      {r3, pc}                 ; 020FBC30 0880bde8
	.word    0xFFE412C4          ; 020FBC34


Sub_020FBC38::
; Leaf function (calls nothing)
; arm at 0x020FBC38, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FBC38 08402de9
	cmp      r0, #0                   ; 020FBC3C 000050e3
	beq      .loc_020FBC48            ; 020FBC40 0000000a
	blx      r0                       ; 020FBC44 30ff2fe1
.loc_020FBC48:
	ldr      r0, [pc]                 ; 020FBC48 00009fe5
	pop      {r3, pc}                 ; 020FBC4C 0880bde8
	.word    0xFFE412C4          ; 020FBC50


Sub_020FBC54::
; Leaf function (calls nothing)
; arm at 0x020FBC54, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FBC54 08402de9
	cmp      r0, #0                   ; 020FBC58 000050e3
	beq      .loc_020FBC64            ; 020FBC5C 0000000a
	blx      r0                       ; 020FBC60 30ff2fe1
.loc_020FBC64:
	ldr      r0, [pc]                 ; 020FBC64 00009fe5
	pop      {r3, pc}                 ; 020FBC68 0880bde8
	.word    0x001BF27F          ; 020FBC6C


Sub_020FBC70::
; Leaf function (calls nothing)
; arm at 0x020FBC70, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FBC70 08402de9
	cmp      r0, #0                   ; 020FBC74 000050e3
	beq      .loc_020FBC80            ; 020FBC78 0000000a
	blx      r0                       ; 020FBC7C 30ff2fe1
.loc_020FBC80:
	ldr      r0, [pc]                 ; 020FBC80 00009fe5
	pop      {r3, pc}                 ; 020FBC84 0880bde8
	.word    0x001BEFCB          ; 020FBC88


Sub_020FBC8C::
; Leaf function (calls nothing)
; arm at 0x020FBC8C, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FBC8C 08402de9
	cmp      r0, #0                   ; 020FBC90 000050e3
	beq      .loc_020FBC9C            ; 020FBC94 0000000a
	blx      r0                       ; 020FBC98 30ff2fe1
.loc_020FBC9C:
	ldr      r0, [pc]                 ; 020FBC9C 00009fe5
	pop      {r3, pc}                 ; 020FBCA0 0880bde8
	.word    0x001BEB10          ; 020FBCA4


TitleScreenStart::
; General logic (not yet identified)
; arm at 0x020FBCA8, 0x3C bytes, class: display
; calls: TaskCreate, Display_020FBD1C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FBCA8 08402de9
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020FBCAC 24009fe5
	mov      r1, #0x200               ; 020FBCB0 021ca0e3
	bl       TaskCreate               ; 020FBCB4 dcf4fdeb
	; func pointer
	ldr      r2, [pc, #0x1c]          ; 020FBCB8 1c209fe5
	ldr      r1, [pc, #0x1c]          ; 020FBCBC 1c109fe5
	str      r2, [r0, #0x10]          ; 020FBCC0 102080e5
	ldr      r2, [r0, #0x14]          ; 020FBCC4 142090e5
	mov      r0, #0                   ; 020FBCC8 0000a0e3
	str      r2, [r1, #4]             ; 020FBCCC 042081e5
	bl       Display_020FBD1C         ; 020FBCD0 110000eb
	pop      {r3, pc}                 ; 020FBCD4 0880bde8
	; func pointer -> Sub_020FBD98
	.word    0x020FBD98          ; 020FBCD8
	; func pointer -> Sub_020FC904
	.word    0x020FC904          ; 020FBCDC
	.word    0x0223B81C          ; 020FBCE0


ScriptSub_020FBCE4::
; Leaf function (calls nothing)
; arm at 0x020FBCE4, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020FBCE4 0f002de9
	ldr      r1, [sp]                 ; 020FBCE8 00109de5
	ldr      r0, [pc, #8]             ; 020FBCEC 08009fe5
	str      r1, [r0, #0x130]         ; 020FBCF0 301180e5
	add      sp, sp, #0x10            ; 020FBCF4 10d08de2
	bx       lr                       ; 020FBCF8 1eff2fe1
	.word    0x0223B824          ; 020FBCFC


Sub_020FBD00::
; Leaf function (calls nothing)
; arm at 0x020FBD00, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020FBD00 10009fe5
	ldr      r0, [r0, #4]             ; 020FBD04 040090e5
	cmp      r0, #0                   ; 020FBD08 000050e3
	moveq    r0, #1                   ; 020FBD0C 0100a003
	movne    r0, #0                   ; 020FBD10 0000a013
	bx       lr                       ; 020FBD14 1eff2fe1
	.word    0x0223B81C          ; 020FBD18

