; display/display_020BB038.s  0x020BB038-0x020C302C  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_020BB038::
; General logic (not yet identified)
; arm at 0x020BB038, 0x4C bytes, class: display
; calls: Thunk_0207B41C, Display_02083B54, Sub_020BB294
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020BB038 08402de9
	ldr      r0, [pc, #0x38]          ; 020BB03C 38009fe5
	ldr      r0, [r0]                 ; 020BB040 000090e5
	tst      r0, #0x10                ; 020BB044 100010e3
	beq      .loc_020BB050            ; 020BB048 0000000a
	bl       Thunk_0207B41C           ; 020BB04C f200ffeb
.loc_020BB050:
	ldr      r0, [pc, #0x24]          ; 020BB050 24009fe5
	ldr      r0, [r0, #0x90]          ; 020BB054 900090e5
	ldrh     r0, [r0]                 ; 020BB058 b000d0e1
	tst      r0, #0x800               ; 020BB05C 020b10e3
	bne      .loc_020BB068            ; 020BB060 0000001a
	bl       Display_02083B54         ; 020BB064 ba22ffeb
.loc_020BB068:
	ldr      r0, [pc, #0x10]          ; 020BB068 10009fe5
	mov      r1, #0                   ; 020BB06C 0010a0e3
	str      r1, [r0, #4]             ; 020BB070 041080e5
	bl       Sub_020BB294             ; 020BB074 860000eb
	pop      {r3, pc}                 ; 020BB078 0880bde8
	.word    0x0223AEF8          ; 020BB07C
	.word    0x0223AEA4          ; 020BB080


UiScreenOpenSlot::
; Uses multiply instructions
; Contains a loop
; arm at 0x020BB084, 0xFC bytes
; calls: UiGetParty, DigimonUidValid, Sub_020BB588
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020BB084 f0472de9
	sub      sp, sp, #0x78            ; 020BB088 78d04de2
	mov      sl, r0                   ; 020BB08C 00a0a0e1
	mov      r0, #0x6c                ; 020BB090 6c00a0e3
	mul      r8, sl, r0               ; 020BB094 9a0008e0
	ldr      r6, [pc, #0xbc]          ; 020BB098 bc609fe5
	ldr      r2, [pc, #0xbc]          ; 020BB09C bc209fe5
	ldr      r3, [pc, #0xbc]          ; 020BB0A0 bc309fe5
	str      r1, [r6, r8]             ; 020BB0A4 081086e7
	add      r1, r3, sl, lsl #2       ; 020BB0A8 0a1183e0
	ldr      r4, [pc, #0xb4]          ; 020BB0AC b4409fe5
	ldr      r0, [pc, #0xb4]          ; 020BB0B0 b4009fe5
	str      r1, [r4, r8]             ; 020BB0B4 081084e7
	ldr      r3, [pc, #0xb0]          ; 020BB0B8 b0309fe5
	add      r4, r0, sl, lsl #1       ; 020BB0BC 8a4080e0
	add      r5, sp, #0x60            ; 020BB0C0 60508de2
	ldr      r1, [pc, #0xa8]          ; 020BB0C4 a8109fe5
	mov      r0, r5                   ; 020BB0C8 0500a0e1
	str      r4, [r3, r8]             ; 020BB0CC 084083e7
	add      r2, r2, sl, lsl #1       ; 020BB0D0 8a2082e0
	str      r2, [r1, r8]             ; 020BB0D4 082081e7
	bl       UiGetParty               ; 020BB0D8 a23400eb
	ldr      r0, [pc, #0x94]          ; 020BB0DC 94009fe5
	mov      sb, #0                   ; 020BB0E0 0090a0e3
	add      r7, r0, r8               ; 020BB0E4 087080e0
	mov      r4, sb                   ; 020BB0E8 0940a0e1
.loc_020BB0EC:
	ldr      r6, [r5, sb, lsl #2]     ; 020BB0EC 096195e7
	mov      r0, r6                   ; 020BB0F0 0600a0e1
	bl       DigimonUidValid          ; 020BB0F4 63cbffeb
	cmp      r0, #0                   ; 020BB0F8 000050e3
	add      r0, sb, #1               ; 020BB0FC 010089e2
	lsl      r0, r0, #0x10            ; 020BB100 0008a0e1
	add      r1, r7, sb, lsl #2       ; 020BB104 091187e0
	moveq    r6, r4                   ; 020BB108 0460a001
	asr      sb, r0, #0x10            ; 020BB10C 4098a0e1
	str      r6, [r1, #0x58]          ; 020BB110 586081e5
	cmp      sb, #6                   ; 020BB114 060059e3
	blt      .loc_020BB0EC            ; 020BB118 f3ffffba
	ldr      r0, [pc, #0x58]          ; 020BB11C 58009fe5
	sub      r7, sp, #0xc             ; 020BB120 0c704de2
	mov      r5, r7                   ; 020BB124 0750a0e1
	add      r6, r0, r8               ; 020BB128 086080e0
	mov      r4, #6                   ; 020BB12C 0640a0e3
.loc_020BB130:
	ldm      r6!, {r0, r1, r2, r3}    ; 020BB130 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 020BB134 0f00a5e8
	subs     r4, r4, #1               ; 020BB138 014054e2
	bne      .loc_020BB130            ; 020BB13C fbffff1a
	ldm      r6, {r0, r1, r2}         ; 020BB140 070096e8
	stm      r5, {r0, r1, r2}         ; 020BB144 070085e8
	mov      r0, sl                   ; 020BB148 0a00a0e1
	ldm      r7, {r1, r2, r3}         ; 020BB14C 0e0097e8
	bl       Sub_020BB588             ; 020BB150 0c0100eb
	add      sp, sp, #0x78            ; 020BB154 78d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BB158 f087bde8
	.word    0x0223AF10          ; 020BB15C
	.word    0x0223AFD8          ; 020BB160
	.word    0x0223AFDC          ; 020BB164
	.word    0x0223AF2C          ; 020BB168
	.word    0x0223AFD4          ; 020BB16C
	.word    0x0223AF30          ; 020BB170
	.word    0x0223AF34          ; 020BB174
	.word    0x0223AEF8          ; 020BB178
	.word    0x0223AEFC          ; 020BB17C


Sub_020BB180::
; General logic (not yet identified)
; arm at 0x020BB180, 0x114 bytes
; calls: UiScreenClose, UiScreenIsClosed, TaskFindById, TaskDelete, TaskGetCurrent, UiScreenOpenSlot
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020BB180 70402de9
	ldr      r1, [pc, #0x100]         ; 020BB184 00119fe5
	ldr      r2, [r1]                 ; 020BB188 002091e5
	tst      r2, #2                   ; 020BB18C 020012e3
	bne      .loc_020BB1B4            ; 020BB190 0700001a
	ldr      r0, [r1, #0x8c]          ; 020BB194 8c0091e5
	ldr      r0, [r0]                 ; 020BB198 000090e5
	cmn      r0, #2                   ; 020BB19C 020070e3
	beq      .loc_020BB1B4            ; 020BB1A0 0300000a
	orr      r2, r2, #2               ; 020BB1A4 022082e3
	mov      r0, #1                   ; 020BB1A8 0100a0e3
	str      r2, [r1]                 ; 020BB1AC 002081e5
	bl       UiScreenClose            ; 020BB1B0 200200eb
.loc_020BB1B4:
	ldr      r6, [pc, #0xd0]          ; 020BB1B4 d0609fe5
	ldr      r0, [r6]                 ; 020BB1B8 000096e5
	tst      r0, #1                   ; 020BB1BC 010010e3
	bne      .loc_020BB1EC            ; 020BB1C0 0900001a
	mov      r0, #1                   ; 020BB1C4 0100a0e3
	bl       UiScreenIsClosed         ; 020BB1C8 130200eb
	cmp      r0, #1                   ; 020BB1CC 010050e3
	popne    {r4, r5, r6, pc}         ; 020BB1D0 7080bd18
	ldr      r1, [r6]                 ; 020BB1D4 001096e5
	mov      r0, #0                   ; 020BB1D8 0000a0e3
	orr      r1, r1, #1               ; 020BB1DC 011081e3
	str      r1, [r6]                 ; 020BB1E0 001086e5
	bl       UiScreenClose            ; 020BB1E4 130200eb
	pop      {r4, r5, r6, pc}         ; 020BB1E8 7080bde8
.loc_020BB1EC:
	mov      r5, #0                   ; 020BB1EC 0050a0e3
	mov      r0, r5                   ; 020BB1F0 0500a0e1
	bl       UiScreenIsClosed         ; 020BB1F4 080200eb
	cmp      r0, #1                   ; 020BB1F8 010050e3
	popne    {r4, r5, r6, pc}         ; 020BB1FC 7080bd18
	ldr      r1, [r6]                 ; 020BB200 001096e5
	sub      r0, r5, #1               ; 020BB204 010045e2
	bic      r1, r1, #1               ; 020BB208 0110c1e3
	bic      r1, r1, #2               ; 020BB20C 0210c1e3
	str      r1, [r6]                 ; 020BB210 001086e5
	ldr      r1, [r6, #0x8c]          ; 020BB214 8c1096e5
	ldr      r1, [r1]                 ; 020BB218 001091e5
	cmp      r1, r0                   ; 020BB21C 000051e1
	bne      .loc_020BB24C            ; 020BB220 0900001a
	ldr      r0, [pc, #0x64]          ; 020BB224 64009fe5
	ldr      r0, [r0, #4]             ; 020BB228 040090e5
	cmp      r0, #0                   ; 020BB22C 000050e3
	beq      .loc_020BB240            ; 020BB230 0200000a
	bl       TaskFindById             ; 020BB234 c8f7feeb
	bl       TaskDelete               ; 020BB238 b6f7feeb
	pop      {r4, r5, r6, pc}         ; 020BB23C 7080bde8
.loc_020BB240:
	bl       TaskGetCurrent           ; 020BB240 bef7feeb
	bl       TaskDelete               ; 020BB244 b3f7feeb
	pop      {r4, r5, r6, pc}         ; 020BB248 7080bde8
.loc_020BB24C:
	lsl      r1, r1, #0x10            ; 020BB24C 0118a0e1
	mov      r4, #1                   ; 020BB250 0140a0e3
	mov      r0, r4                   ; 020BB254 0400a0e1
	asr      r1, r1, #0x10            ; 020BB258 4118a0e1
	bl       UiScreenOpenSlot         ; 020BB25C 88ffffeb
	ldr      r1, [r6, #0x8c]          ; 020BB260 8c1096e5
	mov      r0, r5                   ; 020BB264 0500a0e1
	ldr      r1, [r1]                 ; 020BB268 001091e5
	sub      r1, r1, #1               ; 020BB26C 011041e2
	lsl      r1, r1, #0x10            ; 020BB270 0118a0e1
	asr      r1, r1, #0x10            ; 020BB274 4118a0e1
	bl       UiScreenOpenSlot         ; 020BB278 81ffffeb
	ldr      r0, [r6, #0x8c]          ; 020BB27C 8c0096e5
	sub      r1, r4, #3               ; 020BB280 031044e2
	str      r1, [r0]                 ; 020BB284 001080e5
	pop      {r4, r5, r6, pc}         ; 020BB288 7080bde8
	.word    0x0223AEF8          ; 020BB28C
	.word    0x0223AEA4          ; 020BB290


Sub_020BB294::
; Uses multiply instructions
; Contains a loop
; arm at 0x020BB294, 0xC0 bytes
; calls: Sub_020F3220, Sub_020BAD10
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020BB294 70402de9
	ldr      r4, [pc, #0xa4]          ; 020BB298 a4409fe5
	ldr      r0, [r4, #0x90]          ; 020BB29C 900094e5
	ldrh     r0, [r0]                 ; 020BB2A0 b000d0e1
	tst      r0, #0x4000              ; 020BB2A4 010910e3
	popeq    {r4, r5, r6, pc}         ; 020BB2A8 7080bd08
	ldr      r1, [r4, #0x94]          ; 020BB2AC 941094e5
	ldr      r0, [pc, #0x90]          ; 020BB2B0 90009fe5
	ldrsh    r1, [r1]                 ; 020BB2B4 f010d1e1
	ldr      r6, [r0, r1, lsl #2]     ; 020BB2B8 016190e7
	ldm      r6, {r0, r1}             ; 020BB2BC 030096e8
	bl       Sub_020F3220             ; 020BB2C0 d6df00eb
	ldr      r0, [pc, #0x80]          ; 020BB2C4 80009fe5
	ldm      r6, {r2, r3}             ; 020BB2C8 0c0096e8
	mov      r5, #1                   ; 020BB2CC 0150a0e3
	stm      r0, {r2, r3}             ; 020BB2D0 0c0080e8
	mov      r0, r5                   ; 020BB2D4 0500a0e1
	bl       Sub_020BAD10             ; 020BB2D8 8cfeffeb
	ldr      r3, [r4, #0x90]          ; 020BB2DC 903094e5
	rsb      r1, r5, #0xc000          ; 020BB2E0 031965e2
	ldrh     r2, [r3]                 ; 020BB2E4 b020d3e1
	ldr      lr, [pc, #0x60]          ; 020BB2E8 60e09fe5
	mov      r0, #0                   ; 020BB2EC 0000a0e3
	and      r1, r2, r1               ; 020BB2F0 011002e0
	strh     r1, [r3]                 ; 020BB2F4 b010c3e1
	mov      r1, #0x6c                ; 020BB2F8 6c10a0e3
.loc_020BB2FC:
	mla      r5, r0, r1, r4           ; 020BB2FC 904125e0
	ldr      r2, [r5, #0x20]          ; 020BB300 202095e5
	ldr      r3, [r5, #0x24]          ; 020BB304 243095e5
	str      r2, [lr, r0, lsl #2]     ; 020BB308 00218ee7
	add      ip, lr, r0, lsl #2       ; 020BB30C 00c18ee0
	add      r0, r0, #1               ; 020BB310 010080e2
	lsl      r0, r0, #0x10            ; 020BB314 0008a0e1
	asr      r0, r0, #0x10            ; 020BB318 4008a0e1
	ldr      r2, [r5, #0x28]          ; 020BB31C 282095e5
	str      r3, [ip, #0x18]          ; 020BB320 18308ce5
	ldr      r3, [r5, #0x2c]          ; 020BB324 2c3095e5
	str      r2, [ip, #8]             ; 020BB328 08208ce5
	ldr      r2, [r5, #0x30]          ; 020BB32C 302095e5
	str      r3, [ip, #0x10]          ; 020BB330 10308ce5
	str      r2, [ip, #0x20]          ; 020BB334 20208ce5
	cmp      r0, #2                   ; 020BB338 020050e3
	blt      .loc_020BB2FC            ; 020BB33C eeffffba
	pop      {r4, r5, r6, pc}         ; 020BB340 7080bde8
	.word    0x0223AEF8          ; 020BB344
	.word    0x0223AFBC          ; 020BB348
	.word    0x0223AEAC          ; 020BB34C
	.word    0x0223AED0          ; 020BB350


Thunk_020BB354::
; Thunk/veneer: forwards control to another routine
; arm at 0x020BB354, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 020BB354 1eff2fe1


Sub_020BB358::
; Contains a loop
; arm at 0x020BB358, 0x64 bytes
; calls: UiGetParty
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020BB358 70402de9
	sub      sp, sp, #0x18            ; 020BB35C 18d04de2
	add      r4, sp, #0               ; 020BB360 00408de2
	mov      r6, r0                   ; 020BB364 0060a0e1
	mov      r0, r4                   ; 020BB368 0400a0e1
	mov      r5, r1                   ; 020BB36C 0150a0e1
	bl       UiGetParty               ; 020BB370 fc3300eb
	mov      r0, #0                   ; 020BB374 0000a0e3
.loc_020BB378:
	ldr      r2, [r4, r0, lsl #2]     ; 020BB378 002194e7
	cmp      r2, #0                   ; 020BB37C 000052e3
	beq      .loc_020BB39C            ; 020BB380 0500000a
	ldr      r1, [r2, #4]             ; 020BB384 041092e5
	ldr      r2, [r2]                 ; 020BB388 002092e5
	cmp      r5, r1                   ; 020BB38C 010055e1
	cmpeq    r6, r2                   ; 020BB390 02005601
	addeq    sp, sp, #0x18            ; 020BB394 18d08d02
	popeq    {r4, r5, r6, pc}         ; 020BB398 7080bd08
.loc_020BB39C:
	add      r0, r0, #1               ; 020BB39C 010080e2
	lsl      r0, r0, #0x10            ; 020BB3A0 0008a0e1
	asr      r0, r0, #0x10            ; 020BB3A4 4008a0e1
	cmp      r0, #6                   ; 020BB3A8 060050e3
	blt      .loc_020BB378            ; 020BB3AC f1ffffba
	mov      r0, #0                   ; 020BB3B0 0000a0e3
	add      sp, sp, #0x18            ; 020BB3B4 18d08de2
	pop      {r4, r5, r6, pc}         ; 020BB3B8 7080bde8


Sub_020BB3BC::
; Contains a loop
; arm at 0x020BB3BC, 0x190 bytes
; calls: Sub_020BB358, Sub_020BAAD0, Sub_020BAA78, Sub_020BAD10
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020BB3BC f0432de9
	sub      sp, sp, #0xcc            ; 020BB3C0 ccd04de2
	ldr      r4, [pc, #0x17c]         ; 020BB3C4 7c419fe5
	ldr      r0, [r4, #8]             ; 020BB3C8 080094e5
	ldr      r1, [r4, #0xc]           ; 020BB3CC 0c1094e5
	bl       Sub_020BB358             ; 020BB3D0 e0ffffeb
	ldr      r2, [r4, #0x34]          ; 020BB3D4 342094e5
	mvn      r5, #1                   ; 020BB3D8 0150e0e3
	strh     r0, [r2]                 ; 020BB3DC b000c2e1
	ldr      r2, [r4, #0x38]          ; 020BB3E0 382094e5
	mov      r1, #0                   ; 020BB3E4 0010a0e3
	strh     r0, [r2]                 ; 020BB3E8 b000c2e1
	ldr      r0, [r4, #0x2c]          ; 020BB3EC 2c0094e5
	add      r3, r5, #1               ; 020BB3F0 013085e2
	str      r5, [r0]                 ; 020BB3F4 005080e5
	ldr      r0, [r4, #0x30]          ; 020BB3F8 300094e5
	mov      r2, #1                   ; 020BB3FC 0120a0e3
	str      r5, [r0]                 ; 020BB400 005080e5
	ldr      r0, [r4, #0x3c]          ; 020BB404 3c0094e5
	mov      sb, #4                   ; 020BB408 0490a0e3
	strh     r3, [r0]                 ; 020BB40C b030c0e1
	ldr      r0, [r4, #0x40]          ; 020BB410 400094e5
	sub      r7, sp, #0xc             ; 020BB414 0c704de2
	strh     r3, [r0]                 ; 020BB418 b030c0e1
	ldr      r0, [r4, #0x44]          ; 020BB41C 440094e5
	mov      lr, #2                   ; 020BB420 02e0a0e3
	strh     r2, [r0]                 ; 020BB424 b020c0e1
	ldr      r0, [r4, #0x48]          ; 020BB428 480094e5
	str      r2, [sp, #0x60]          ; 020BB42C 60208de5
	strh     r2, [r0]                 ; 020BB430 b020c0e1
	ldr      r0, [r4, #0x4c]          ; 020BB434 4c0094e5
	add      r6, sp, #0x60            ; 020BB438 60608de2
	strh     r1, [r0]                 ; 020BB43C b010c0e1
	ldr      r0, [r4, #0x50]          ; 020BB440 500094e5
	mov      r5, r7                   ; 020BB444 0750a0e1
	strh     sb, [r0]                 ; 020BB448 b090c0e1
	ldr      ip, [r4, #0x2c]          ; 020BB44C 2cc094e5
	ldr      r8, [r4, #0x44]          ; 020BB450 448094e5
	ldr      r3, [r4, #0x34]          ; 020BB454 343094e5
	ldr      r2, [r4, #0x3c]          ; 020BB458 3c2094e5
	ldr      r0, [r4, #0x4c]          ; 020BB45C 4c0094e5
	str      lr, [sp, #0x64]          ; 020BB460 64e08de5
	str      r1, [sp, #0x68]          ; 020BB464 68108de5
	str      r1, [sp, #0x6c]          ; 020BB468 6c108de5
	str      r1, [sp, #0x70]          ; 020BB46C 70108de5
	str      sb, [sp, #0x74]          ; 020BB470 74908de5
	str      ip, [sp, #0x7c]          ; 020BB474 7cc08de5
	str      r8, [sp, #0x80]          ; 020BB478 80808de5
	str      r3, [sp, #0x84]          ; 020BB47C 84308de5
	str      r2, [sp, #0x88]          ; 020BB480 88208de5
	str      r0, [sp, #0x8c]          ; 020BB484 8c008de5
	mov      r4, #6                   ; 020BB488 0640a0e3
.loc_020BB48C:
	ldm      r6!, {r0, r1, r2, r3}    ; 020BB48C 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 020BB490 0f00a5e8
	subs     r4, r4, #1               ; 020BB494 014054e2
	bne      .loc_020BB48C            ; 020BB498 fbffff1a
	mov      r4, #0                   ; 020BB49C 0040a0e3
	ldm      r6, {r0, r1, r2}         ; 020BB4A0 070096e8
	stm      r5, {r0, r1, r2}         ; 020BB4A4 070085e8
	mov      r0, r4                   ; 020BB4A8 0400a0e1
	ldm      r7, {r1, r2, r3}         ; 020BB4AC 0e0097e8
	bl       Sub_020BAAD0             ; 020BB4B0 86fdffeb
	ldr      r0, [pc, #0x8c]          ; 020BB4B4 8c009fe5
	sub      r5, sp, #0xc             ; 020BB4B8 0c504de2
	ldr      r6, [r0, #0x30]          ; 020BB4BC 306090e5
	ldr      r3, [r0, #0x48]          ; 020BB4C0 483090e5
	ldr      r2, [r0, #0x38]          ; 020BB4C4 382090e5
	ldr      r1, [r0, #0x40]          ; 020BB4C8 401090e5
	ldr      r0, [r0, #0x50]          ; 020BB4CC 500090e5
	mov      r8, #2                   ; 020BB4D0 0280a0e3
	mov      r7, #5                   ; 020BB4D4 0570a0e3
	add      lr, sp, #0x60            ; 020BB4D8 60e08de2
	mov      ip, r5                   ; 020BB4DC 05c0a0e1
	str      r8, [sp, #0x64]          ; 020BB4E0 64808de5
	str      r4, [sp, #0x60]          ; 020BB4E4 60408de5
	str      r4, [sp, #0x68]          ; 020BB4E8 68408de5
	str      r4, [sp, #0x6c]          ; 020BB4EC 6c408de5
	str      r4, [sp, #0x70]          ; 020BB4F0 70408de5
	str      r7, [sp, #0x74]          ; 020BB4F4 74708de5
	str      r6, [sp, #0x7c]          ; 020BB4F8 7c608de5
	str      r3, [sp, #0x80]          ; 020BB4FC 80308de5
	str      r2, [sp, #0x84]          ; 020BB500 84208de5
	str      r1, [sp, #0x88]          ; 020BB504 88108de5
	str      r0, [sp, #0x8c]          ; 020BB508 8c008de5
	mov      r4, #6                   ; 020BB50C 0640a0e3
.loc_020BB510:
	ldm      lr!, {r0, r1, r2, r3}    ; 020BB510 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 020BB514 0f00ace8
	subs     r4, r4, #1               ; 020BB518 014054e2
	bne      .loc_020BB510            ; 020BB51C fbffff1a
	ldm      lr, {r0, r1, r2}         ; 020BB520 07009ee8
	stm      ip, {r0, r1, r2}         ; 020BB524 07008ce8
	mov      r0, #1                   ; 020BB528 0100a0e3
	ldm      r5, {r1, r2, r3}         ; 020BB52C 0e0095e8
	bl       Sub_020BAAD0             ; 020BB530 66fdffeb
	bl       Sub_020BAA78             ; 020BB534 4ffdffeb
	mov      r0, #0                   ; 020BB538 0000a0e3
	bl       Sub_020BAD10             ; 020BB53C f3fdffeb
	add      sp, sp, #0xcc            ; 020BB540 ccd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020BB544 f083bde8
	.word    0x0223AEA4          ; 020BB548


Thunk_020BB54C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020BB54C, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020BB54C 1eff2fe1


UiScreenCallStart::
; Leaf function (calls nothing)
; arm at 0x020BB550, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020BB550 08402de9
	; ptr 0x0215A38C
	ldr      r2, [pc, #8]             ; 020BB554 08209fe5
	ldr      r1, [r2, r1, lsl #2]     ; 020BB558 011192e7
	blx      r1                       ; 020BB55C 31ff2fe1
	pop      {r3, pc}                 ; 020BB560 0880bde8
	.word    0x0215A38C          ; 020BB564


UiScreenCallUpdateOrEnd::
; Leaf function (calls nothing)
; arm at 0x020BB568, 0x20 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020BB568 08402de9
	sub      r2, r1, #1               ; 020BB56C 012041e2
	; ptr 0x0215A70C
	ldr      r1, [pc, #0xc]           ; 020BB570 0c109fe5
	add      r0, r2, r0, lsl #1       ; 020BB574 800082e0
	ldr      r0, [r1, r0, lsl #2]     ; 020BB578 000191e7
	blx      r0                       ; 020BB57C 30ff2fe1
	pop      {r3, pc}                 ; 020BB580 0880bde8
	.word    0x0215A70C          ; 020BB584


Sub_020BB588::
; General logic (not yet identified)
; arm at 0x020BB588, 0x4 bytes
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020BB588 0f002de9


UiScreenOpen::
; ui_screen_open(display, ...): starts the task of a menu screen.  Tables of
; the screens: docs/menus.md.
; arm at 0x020BB58C, 0x490 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, Sub_020B8370, Sub_02080E98, Sub_02080EAC, UiSub_020C82E4, UiScreenCallStart
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020BB58C f0472de9
	ldr      r1, [pc, #0x470]         ; 020BB590 70149fe5
	mov      r4, r0                   ; 020BB594 0040a0e1
	ldr      r0, [r1, r4, lsl #2]     ; 020BB598 040191e7
	cmp      r0, #0                   ; 020BB59C 000050e3
	mvnne    r0, #0                   ; 020BB5A0 0000e013
	popne    {r4, r5, r6, r7, r8, sb, sl, lr} ; 020BB5A4 f047bd18
	addne    sp, sp, #0x10            ; 020BB5A8 10d08d12
	bxne     lr                       ; 020BB5AC 1eff2f11
	; func pointer
	ldr      r0, [pc, #0x454]         ; 020BB5B0 54049fe5
	mov      r1, #0x200               ; 020BB5B4 021ca0e3
	bl       TaskCreate               ; 020BB5B8 9bf6feeb
	mov      r8, r0                   ; 020BB5BC 0080a0e1
	ldr      r1, [sp, #0x24]          ; 020BB5C0 24109de5
	str      r4, [r8, #0x1c]          ; 020BB5C4 1c4088e5
	str      r1, [r8, #0x20]          ; 020BB5C8 201088e5
	ldr      r0, [sp, #0x28]          ; 020BB5CC 28009de5
	ldr      r1, [sp, #0x2c]          ; 020BB5D0 2c109de5
	str      r0, [r8, #0x24]          ; 020BB5D4 240088e5
	str      r1, [r8, #0x28]          ; 020BB5D8 281088e5
	ldr      r0, [sp, #0x30]          ; 020BB5DC 30009de5
	ldr      r1, [sp, #0x34]          ; 020BB5E0 34109de5
	str      r0, [r8, #0x2c]          ; 020BB5E4 2c0088e5
	str      r1, [r8, #0x30]          ; 020BB5E8 301088e5
	ldr      r0, [sp, #0x38]          ; 020BB5EC 38009de5
	ldrsh    r1, [sp, #0x3c]          ; 020BB5F0 fc13dde1
	str      r0, [r8, #0x34]          ; 020BB5F4 340088e5
	ldrsh    r0, [sp, #0x3e]          ; 020BB5F8 fe03dde1
	strh     r1, [r8, #0x38]          ; 020BB5FC b813c8e1
	ldr      r1, [sp, #0x40]          ; 020BB600 40109de5
	strh     r0, [r8, #0x3a]          ; 020BB604 ba03c8e1
	str      r1, [r8, #0x3c]          ; 020BB608 3c1088e5
	ldr      r0, [sp, #0x44]          ; 020BB60C 44009de5
	ldr      r1, [sp, #0x48]          ; 020BB610 48109de5
	str      r0, [r8, #0x40]          ; 020BB614 400088e5
	str      r1, [r8, #0x44]          ; 020BB618 441088e5
	ldr      r0, [sp, #0x4c]          ; 020BB61C 4c009de5
	ldr      r1, [sp, #0x50]          ; 020BB620 50109de5
	str      r0, [r8, #0x48]          ; 020BB624 480088e5
	str      r1, [r8, #0x4c]          ; 020BB628 4c1088e5
	ldr      r0, [sp, #0x54]          ; 020BB62C 54009de5
	ldr      r1, [sp, #0x58]          ; 020BB630 58109de5
	str      r0, [r8, #0x50]          ; 020BB634 500088e5
	str      r1, [r8, #0x54]          ; 020BB638 541088e5
	ldr      r0, [sp, #0x5c]          ; 020BB63C 5c009de5
	ldr      r1, [sp, #0x60]          ; 020BB640 60109de5
	str      r0, [r8, #0x58]          ; 020BB644 580088e5
	str      r1, [r8, #0x5c]          ; 020BB648 5c1088e5
	ldr      r0, [sp, #0x74]          ; 020BB64C 74009de5
	ldr      r1, [sp, #0x64]          ; 020BB650 64109de5
	str      r0, [r8, #0x70]          ; 020BB654 700088e5
	str      r1, [r8, #0x60]          ; 020BB658 601088e5
	ldr      r0, [sp, #0x68]          ; 020BB65C 68009de5
	ldr      r1, [sp, #0x6c]          ; 020BB660 6c109de5
	str      r0, [r8, #0x64]          ; 020BB664 640088e5
	ldr      r0, [sp, #0x70]          ; 020BB668 70009de5
	str      r1, [r8, #0x68]          ; 020BB66C 681088e5
	str      r0, [r8, #0x6c]          ; 020BB670 6c0088e5
	mov      r5, #0                   ; 020BB674 0050a0e3
	add      r3, sp, #0x24            ; 020BB678 24308de2
.loc_020BB67C:
	add      r2, r3, r5, lsl #2       ; 020BB67C 052183e0
	add      r0, r5, #1               ; 020BB680 010085e2
	lsl      r0, r0, #0x10            ; 020BB684 0008a0e1
	add      r1, r8, r5, lsl #2       ; 020BB688 051188e0
	ldr      r2, [r2, #0x54]          ; 020BB68C 542092e5
	asr      r5, r0, #0x10            ; 020BB690 4058a0e1
	str      r2, [r1, #0x74]          ; 020BB694 742081e5
	cmp      r5, #6                   ; 020BB698 060055e3
	blt      .loc_020BB67C            ; 020BB69C f6ffffba
	ldr      r0, [pc, #0x368]         ; 020BB6A0 68039fe5
	mov      r1, #0x228               ; 020BB6A4 8a1fa0e3
	ldr      r0, [r0]                 ; 020BB6A8 000090e5
	mov      r2, #4                   ; 020BB6AC 0420a0e3
	bl       HeapAlloc                ; 020BB6B0 05b4fdeb
	movs     r5, r0                   ; 020BB6B4 0050b0e1
	beq      .loc_020BB6C0            ; 020BB6B8 0000000a
	bl       AllocCountInc            ; 020BB6BC 95fafeeb
.loc_020BB6C0:
	str      r5, [r8, #0x8c]          ; 020BB6C0 8c5088e5
	ldr      r5, [pc, #0x344]         ; 020BB6C4 44539fe5
	mov      sl, #0                   ; 020BB6C8 00a0a0e3
	mov      r7, #0x50                ; 020BB6CC 5070a0e3
	mov      r6, #4                   ; 020BB6D0 0460a0e3
.loc_020BB6D4:
	ldr      r0, [r5]                 ; 020BB6D4 000095e5
	mov      r1, r7                   ; 020BB6D8 0710a0e1
	mov      r2, r6                   ; 020BB6DC 0620a0e1
	bl       HeapAlloc                ; 020BB6E0 f9b3fdeb
	movs     sb, r0                   ; 020BB6E4 0090b0e1
	beq      .loc_020BB6F0            ; 020BB6E8 0000000a
	bl       AllocCountInc            ; 020BB6EC 89fafeeb
.loc_020BB6F0:
	add      r0, sl, #1               ; 020BB6F0 01008ae2
	ldr      r1, [r8, #0x8c]          ; 020BB6F4 8c1098e5
	lsl      r0, r0, #0x10            ; 020BB6F8 0008a0e1
	str      sb, [r1, sl, lsl #2]     ; 020BB6FC 0a9181e7
	asr      sl, r0, #0x10            ; 020BB700 40a8a0e1
	cmp      sl, #0xa                 ; 020BB704 0a005ae3
	blt      .loc_020BB6D4            ; 020BB708 f1ffffba
	mov      r2, #0                   ; 020BB70C 0020a0e3
	mov      r3, r2                   ; 020BB710 0230a0e1
.loc_020BB714:
	add      r0, r2, #1               ; 020BB714 010082e2
	ldr      r1, [r8, #0x8c]          ; 020BB718 8c1098e5
	lsl      r0, r0, #0x10            ; 020BB71C 0008a0e1
	add      r1, r1, r2, lsl #2       ; 020BB720 021181e0
	asr      r2, r0, #0x10            ; 020BB724 4028a0e1
	str      r3, [r1, #0xf4]          ; 020BB728 f43081e5
	cmp      r2, #0xc                 ; 020BB72C 0c0052e3
	blt      .loc_020BB714            ; 020BB730 f7ffffba
	mov      r2, #0                   ; 020BB734 0020a0e3
.loc_020BB738:
	add      r0, r3, #1               ; 020BB738 010083e2
	ldr      r1, [r8, #0x8c]          ; 020BB73C 8c1098e5
	lsl      r0, r0, #0x10            ; 020BB740 0008a0e1
	add      r1, r1, r3, lsl #2       ; 020BB744 031181e0
	asr      r3, r0, #0x10            ; 020BB748 4038a0e1
	str      r2, [r1, #0x124]         ; 020BB74C 242181e5
	cmp      r3, #0x18                ; 020BB750 180053e3
	blt      .loc_020BB738            ; 020BB754 f7ffffba
	mov      r3, #0                   ; 020BB758 0030a0e3
.loc_020BB75C:
	add      r0, r2, #1               ; 020BB75C 010082e2
	ldr      r1, [r8, #0x8c]          ; 020BB760 8c1098e5
	lsl      r0, r0, #0x10            ; 020BB764 0008a0e1
	add      r1, r1, r2, lsl #2       ; 020BB768 021181e0
	asr      r2, r0, #0x10            ; 020BB76C 4028a0e1
	str      r3, [r1, #0x184]         ; 020BB770 843181e5
	cmp      r2, #2                   ; 020BB774 020052e3
	blt      .loc_020BB75C            ; 020BB778 f7ffffba
	mov      r1, #0                   ; 020BB77C 0010a0e3
.loc_020BB780:
	add      r0, r3, #1               ; 020BB780 010083e2
	ldr      r2, [r8, #0x8c]          ; 020BB784 8c2098e5
	lsl      r0, r0, #0x10            ; 020BB788 0008a0e1
	add      r2, r2, r3, lsl #2       ; 020BB78C 032182e0
	asr      r3, r0, #0x10            ; 020BB790 4038a0e1
	str      r1, [r2, #0x18c]         ; 020BB794 8c1182e5
	cmp      r3, #4                   ; 020BB798 040053e3
	blt      .loc_020BB780            ; 020BB79C f7ffffba
	ldr      r0, [r8, #0x8c]          ; 020BB7A0 8c0098e5
	mvn      r2, #1                   ; 020BB7A4 0120e0e3
	str      r1, [r0, #0x1c4]         ; 020BB7A8 c41180e5
	ldr      r0, [r8, #0x8c]          ; 020BB7AC 8c0098e5
	str      r1, [r0, #0x1c8]         ; 020BB7B0 c81180e5
	ldr      r0, [r8, #0x8c]          ; 020BB7B4 8c0098e5
	str      r1, [r0, #0x1cc]         ; 020BB7B8 cc1180e5
	ldr      r0, [r8, #0x8c]          ; 020BB7BC 8c0098e5
	str      r1, [r0, #0x1d4]         ; 020BB7C0 d41180e5
	ldr      r0, [r8, #0x8c]          ; 020BB7C4 8c0098e5
	str      r2, [r0, #0x1d8]         ; 020BB7C8 d82180e5
	ldr      r0, [r8, #0x8c]          ; 020BB7CC 8c0098e5
	str      r1, [r0, #0x1dc]         ; 020BB7D0 dc1180e5
	ldr      r0, [r8, #0x8c]          ; 020BB7D4 8c0098e5
	add      r0, r0, #0x100           ; 020BB7D8 010c80e2
	strh     r1, [r0, #0xe8]          ; 020BB7DC b81ec0e1
	ldr      r0, [r8, #0x8c]          ; 020BB7E0 8c0098e5
	add      r0, r0, #0x100           ; 020BB7E4 010c80e2
	strh     r1, [r0, #0xea]          ; 020BB7E8 ba1ec0e1
	ldr      r0, [r8, #0x8c]          ; 020BB7EC 8c0098e5
	add      r0, r0, #0x100           ; 020BB7F0 010c80e2
	strh     r1, [r0, #0xec]          ; 020BB7F4 bc1ec0e1
	ldr      r0, [r8, #0x8c]          ; 020BB7F8 8c0098e5
	add      r0, r0, #0x100           ; 020BB7FC 010c80e2
	strh     r1, [r0, #0xee]          ; 020BB800 be1ec0e1
	mov      r0, #0                   ; 020BB804 0000a0e3
.loc_020BB808:
	ldr      r2, [r8, #0x8c]          ; 020BB808 8c2098e5
	add      r3, r1, #1               ; 020BB80C 013081e2
	add      r2, r2, r1, lsl #1       ; 020BB810 812082e0
	add      r2, r2, #0x100           ; 020BB814 012c82e2
	strh     r0, [r2, #0xf0]          ; 020BB818 b00fc2e1
	ldr      r2, [r8, #0x8c]          ; 020BB81C 8c2098e5
	lsl      r3, r3, #0x10            ; 020BB820 0338a0e1
	add      r1, r2, r1, lsl #1       ; 020BB824 811082e0
	add      r2, r1, #0x200           ; 020BB828 022c81e2
	asr      r1, r3, #0x10            ; 020BB82C 4318a0e1
	strh     r0, [r2]                 ; 020BB830 b000c2e1
	cmp      r1, #8                   ; 020BB834 080051e3
	blt      .loc_020BB808            ; 020BB838 f2ffffba
	ldr      r1, [r8, #0x8c]          ; 020BB83C 8c1098e5
	mov      r5, #0                   ; 020BB840 0050a0e3
	add      r1, r1, #0x200           ; 020BB844 021c81e2
	strh     r0, [r1, #0x10]          ; 020BB848 b001c1e1
	ldr      r1, [r8, #0x8c]          ; 020BB84C 8c1098e5
	add      r1, r1, #0x200           ; 020BB850 021c81e2
	strh     r0, [r1, #0x12]          ; 020BB854 b201c1e1
	ldr      r1, [r8, #0x8c]          ; 020BB858 8c1098e5
	add      r1, r1, #0x200           ; 020BB85C 021c81e2
	strh     r0, [r1, #0x14]          ; 020BB860 b401c1e1
	ldr      r1, [r8, #0x8c]          ; 020BB864 8c1098e5
	add      r1, r1, #0x200           ; 020BB868 021c81e2
	strh     r0, [r1, #0x16]          ; 020BB86C b601c1e1
.loc_020BB870:
	ldr      r2, [r8, #0x8c]          ; 020BB870 8c2098e5
	add      r1, r0, #1               ; 020BB874 011080e2
	add      r2, r2, r0, lsl #1       ; 020BB878 802082e0
	lsl      r0, r1, #0x10            ; 020BB87C 0108a0e1
	add      r1, r2, #0x200           ; 020BB880 021c82e2
	asr      r0, r0, #0x10            ; 020BB884 4008a0e1
	strh     r5, [r1, #0x18]          ; 020BB888 b851c1e1
	cmp      r0, #4                   ; 020BB88C 040050e3
	blt      .loc_020BB870            ; 020BB890 f6ffffba
	ldr      r0, [r8, #0x8c]          ; 020BB894 8c0098e5
	; func pointer
	ldr      r1, [pc, #0x174]         ; 020BB898 74119fe5
	str      r5, [r0, #0x220]         ; 020BB89C 205280e5
	ldr      r2, [r8, #0x8c]          ; 020BB8A0 8c2098e5
	ldr      r0, [pc, #0x15c]         ; 020BB8A4 5c019fe5
	str      r5, [r2, #0x224]         ; 020BB8A8 245282e5
	str      r1, [r8, #0x10]          ; 020BB8AC 101088e5
	ldr      r2, [r8, #0x14]          ; 020BB8B0 142098e5
	mov      r1, r5                   ; 020BB8B4 0510a0e1
	str      r2, [r0, r4, lsl #2]     ; 020BB8B8 042180e7
	ldr      r0, [r8, #0x20]          ; 020BB8BC 200098e5
	bl       Sub_020B8370             ; 020BB8C0 aaf2ffeb
	mov      r6, #1                   ; 020BB8C4 0160a0e3
	ldr      r0, [r8, #0x20]          ; 020BB8C8 200098e5
	mov      r1, r6                   ; 020BB8CC 0610a0e1
	bl       Sub_020B8370             ; 020BB8D0 a6f2ffeb
	ldr      r0, [r8, #0x20]          ; 020BB8D4 200098e5
	mov      r1, #2                   ; 020BB8D8 0210a0e3
	bl       Sub_020B8370             ; 020BB8DC a3f2ffeb
	ldr      r0, [r8, #0x24]          ; 020BB8E0 240098e5
	cmp      r0, #1                   ; 020BB8E4 010050e3
	ldr      r0, [r8, #0x20]          ; 020BB8E8 200098e5
	bne      .loc_020BB958            ; 020BB8EC 1900001a
	cmp      r0, #0                   ; 020BB8F0 000050e3
	bne      .loc_020BB904            ; 020BB8F4 0200001a
	mov      r0, r5                   ; 020BB8F8 0500a0e1
	bl       Sub_02080E98             ; 020BB8FC 6515ffeb
	b        .loc_020BB914            ; 020BB900 030000ea
.loc_020BB904:
	cmp      r0, #1                   ; 020BB904 010050e3
	bne      .loc_020BB918            ; 020BB908 0200001a
	mov      r0, r5                   ; 020BB90C 0500a0e1
	bl       Sub_02080EAC             ; 020BB910 6515ffeb
.loc_020BB914:
	mov      r5, r0                   ; 020BB914 0050a0e1
.loc_020BB918:
	ldr      r0, [r8, #0x8c]          ; 020BB918 8c0098e5
	str      r5, [r0, #0xe8]          ; 020BB91C e85080e5
	ldr      r0, [r8, #0x20]          ; 020BB920 200098e5
	cmp      r0, #0                   ; 020BB924 000050e3
	bne      .loc_020BB938            ; 020BB928 0200001a
	mov      r0, #1                   ; 020BB92C 0100a0e3
	bl       Sub_02080E98             ; 020BB930 5815ffeb
	b        .loc_020BB94C            ; 020BB934 040000ea
.loc_020BB938:
	cmp      r0, #1                   ; 020BB938 010050e3
	movne    r0, #0                   ; 020BB93C 0000a013
	bne      .loc_020BB94C            ; 020BB940 0100001a
	mov      r0, #1                   ; 020BB944 0100a0e3
	bl       Sub_02080EAC             ; 020BB948 5715ffeb
.loc_020BB94C:
	ldr      r1, [r8, #0x8c]          ; 020BB94C 8c1098e5
	str      r0, [r1, #0xec]          ; 020BB950 ec0081e5
	b        .loc_020BB9BC            ; 020BB954 180000ea
.loc_020BB958:
	cmp      r0, #0                   ; 020BB958 000050e3
	bne      .loc_020BB96C            ; 020BB95C 0200001a
	mov      r0, r6                   ; 020BB960 0600a0e1
	bl       Sub_02080E98             ; 020BB964 4b15ffeb
	b        .loc_020BB97C            ; 020BB968 030000ea
.loc_020BB96C:
	cmp      r0, #1                   ; 020BB96C 010050e3
	bne      .loc_020BB980            ; 020BB970 0200001a
	mov      r0, r6                   ; 020BB974 0600a0e1
	bl       Sub_02080EAC             ; 020BB978 4b15ffeb
.loc_020BB97C:
	mov      r5, r0                   ; 020BB97C 0050a0e1
.loc_020BB980:
	ldr      r0, [r8, #0x8c]          ; 020BB980 8c0098e5
	str      r5, [r0, #0xec]          ; 020BB984 ec5080e5
	ldr      r0, [r8, #0x20]          ; 020BB988 200098e5
	cmp      r0, #0                   ; 020BB98C 000050e3
	bne      .loc_020BB9A0            ; 020BB990 0200001a
	mov      r0, #2                   ; 020BB994 0200a0e3
	bl       Sub_02080E98             ; 020BB998 3e15ffeb
	b        .loc_020BB9B4            ; 020BB99C 040000ea
.loc_020BB9A0:
	cmp      r0, #1                   ; 020BB9A0 010050e3
	movne    r0, #0                   ; 020BB9A4 0000a013
	bne      .loc_020BB9B4            ; 020BB9A8 0100001a
	mov      r0, #2                   ; 020BB9AC 0200a0e3
	bl       Sub_02080EAC             ; 020BB9B0 3d15ffeb
.loc_020BB9B4:
	ldr      r1, [r8, #0x8c]          ; 020BB9B4 8c1098e5
	str      r0, [r1, #0xf0]          ; 020BB9B8 f00081e5
.loc_020BB9BC:
	ldr      r0, [r8, #0x40]          ; 020BB9BC 400098e5
	ldrh     r0, [r0]                 ; 020BB9C0 b000d0e1
	tst      r0, #0x40                ; 020BB9C4 400010e3
	bne      .loc_020BB9D8            ; 020BB9C8 0200001a
	lsl      r0, r4, #0x10            ; 020BB9CC 0408a0e1
	asr      r0, r0, #0x10            ; 020BB9D0 4008a0e1
	bl       UiSub_020C82E4           ; 020BB9D4 423200eb
.loc_020BB9D8:
	ldr      r3, [r8, #0x40]          ; 020BB9D8 403098e5
	ldr      r1, [pc, #0x34]          ; 020BB9DC 34109fe5
	ldrh     r2, [r3]                 ; 020BB9E0 b020d3e1
	mov      r0, r8                   ; 020BB9E4 0800a0e1
	and      r1, r2, r1               ; 020BB9E8 011002e0
	strh     r1, [r3]                 ; 020BB9EC b010c3e1
	ldr      r1, [r8, #0x34]          ; 020BB9F0 341098e5
	bl       UiScreenCallStart        ; 020BB9F4 d5feffeb
	mov      r0, #0                   ; 020BB9F8 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 020BB9FC f047bde8
	add      sp, sp, #0x10            ; 020BBA00 10d08de2
	bx       lr                       ; 020BBA04 1eff2fe1
	.word    0x0223AFE4          ; 020BBA08
	; func pointer -> UiScreenTask
	.word    0x020BBAC0          ; 020BBA0C
	.word    0x02173614          ; 020BBA10
	; func pointer -> UiScreenTaskEnd
	.word    0x020BBAF4          ; 020BBA14
	.word    0x0000FFBF          ; 020BBA18


UiScreenIsClosed::
; Leaf function (calls nothing)
; arm at 0x020BBA1C, 0x1C bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 020BBA1C 10109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020BBA20 000191e7
	cmp      r0, #0                   ; 020BBA24 000050e3
	moveq    r0, #1                   ; 020BBA28 0100a003
	movne    r0, #0                   ; 020BBA2C 0000a013
	bx       lr                       ; 020BBA30 1eff2fe1
	.word    0x0223AFE4          ; 020BBA34


UiScreenClose::
; General logic (not yet identified)
; arm at 0x020BBA38, 0x1C bytes
; calls: TaskFindById, TaskDelete
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020BBA38 08402de9
	ldr      r1, [pc, #0xc]           ; 020BBA3C 0c109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020BBA40 000191e7
	bl       TaskFindById             ; 020BBA44 c4f5feeb
	bl       TaskDelete               ; 020BBA48 b2f5feeb
	pop      {r3, pc}                 ; 020BBA4C 0880bde8
	.word    0x0223AFE4          ; 020BBA50


Sub_020BBA54::
; General logic (not yet identified)
; arm at 0x020BBA54, 0x4 bytes
; called from 28 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020BBA54 0f002de9


UiScreenSendEvent::
; General logic (not yet identified)
; arm at 0x020BBA58, 0x50 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020BBA58 08402de9
	ldr      r1, [pc, #0x3c]          ; 020BBA5C 3c109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020BBA60 000191e7
	bl       TaskFindById             ; 020BBA64 bcf5feeb
	add      r1, sp, #0xc             ; 020BBA68 0c108de2
	mov      ip, r0                   ; 020BBA6C 00c0a0e1
	sub      lr, sp, #0xc             ; 020BBA70 0ce04de2
	ldm      r1, {r0, r1, r2, r3}     ; 020BBA74 0f0091e8
	stm      lr, {r0, r1, r2, r3}     ; 020BBA78 0f008ee8
	ldr      r2, [ip, #0x34]          ; 020BBA7C 34209ce5
	; ptr 0x0215A54C
	ldr      r1, [pc, #0x1c]          ; 020BBA80 1c109fe5
	mov      r0, ip                   ; 020BBA84 0c00a0e1
	ldr      ip, [r1, r2, lsl #2]     ; 020BBA88 02c191e7
	ldm      lr, {r1, r2, r3}         ; 020BBA8C 0e009ee8
	blx      ip                       ; 020BBA90 3cff2fe1
	pop      {r3, lr}                 ; 020BBA94 0840bde8
	add      sp, sp, #0x10            ; 020BBA98 10d08de2
	bx       lr                       ; 020BBA9C 1eff2fe1
	.word    0x0223AFE4          ; 020BBAA0
	.word    0x0215A54C          ; 020BBAA4


UiScreenGetTask::
; Leaf function (calls nothing)
; arm at 0x020BBAA8, 0x18 bytes
; called from 9 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 020BBAA8 08109fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 020BBAAC 08c09fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020BBAB0 000191e7
	bx       ip                       ; 020BBAB4 1cff2fe1
	.word    0x0223AFE4          ; 020BBAB8
	; func pointer -> TaskFindById
	.word    0x0207915C          ; 020BBABC


UiScreenTask::
; General logic (not yet identified)
; arm at 0x020BBAC0, 0x34 bytes
; calls: TaskGetCurrent, UiScreenCallUpdateOrEnd, UiScreenRequestNext
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020BBAC0 10402de9
	bl       TaskGetCurrent           ; 020BBAC4 9df5feeb
	mov      r4, r0                   ; 020BBAC8 0040a0e1
	ldr      r0, [r4, #0x34]          ; 020BBACC 340094e5
	mov      r1, #1                   ; 020BBAD0 0110a0e3
	bl       UiScreenCallUpdateOrEnd  ; 020BBAD4 a3feffeb
	ldr      r2, [r4, #0x8c]          ; 020BBAD8 8c2094e5
	mov      r0, r4                   ; 020BBADC 0400a0e1
	ldr      r1, [r2, #0x1dc]         ; 020BBAE0 dc1192e5
	add      r1, r1, #1               ; 020BBAE4 011081e2
	str      r1, [r2, #0x1dc]         ; 020BBAE8 dc1182e5
	bl       UiScreenRequestNext      ; 020BBAEC ce0000eb
	pop      {r4, pc}                 ; 020BBAF0 1080bde8


UiScreenTaskEnd::
; Contains a loop
; arm at 0x020BBAF4, 0x338 bytes
; calls: TaskGetCurrent, UiScreenCallUpdateOrEnd, UiSub_020C8050, GfxDrawClipped, Sub_02080EC0, Sub_02080ED8, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020BBAF4 f0412de9
	sub      sp, sp, #0x10            ; 020BBAF8 10d04de2
	ldr      r4, [pc, #0x31c]         ; 020BBAFC 1c439fe5
	mov      r5, #0                   ; 020BBB00 0050a0e3
	bl       TaskGetCurrent           ; 020BBB04 8df5feeb
	mov      r6, r0                   ; 020BBB08 0060a0e1
	ldr      r0, [r6, #0x34]          ; 020BBB0C 340096e5
	mov      r1, #2                   ; 020BBB10 0210a0e3
	bl       UiScreenCallUpdateOrEnd  ; 020BBB14 93feffeb
	ldr      r0, [r6, #0x40]          ; 020BBB18 400096e5
	ldrh     r0, [r0]                 ; 020BBB1C b000d0e1
	tst      r0, #0x80                ; 020BBB20 800010e3
	bne      .loc_020BBB58            ; 020BBB24 0b00001a
	ldr      r0, [r6, #0x3c]          ; 020BBB28 3c0096e5
	ldr      r2, [r6, #0x34]          ; 020BBB2C 342096e5
	ldr      r1, [r0]                 ; 020BBB30 001090e5
	lsl      r0, r2, #0x10            ; 020BBB34 0208a0e1
	lsl      r1, r1, #0x10            ; 020BBB38 0118a0e1
	add      r2, sp, #0xc             ; 020BBB3C 0c208de2
	asr      r0, r0, #0x10            ; 020BBB40 4008a0e1
	asr      r1, r1, #0x10            ; 020BBB44 4118a0e1
	bl       UiSub_020C8050           ; 020BBB48 403100eb
	ldrsh    r1, [sp, #0xe]           ; 020BBB4C fe10dde1
	ldr      r0, [r6, #0x4c]          ; 020BBB50 4c0096e5
	strh     r1, [r0]                 ; 020BBB54 b010c0e1
.loc_020BBB58:
	ldr      r2, [r6, #0x40]          ; 020BBB58 402096e5
	ldr      r0, [pc, #0x2c0]         ; 020BBB5C c0029fe5
	ldrh     r1, [r2]                 ; 020BBB60 b010d2e1
	and      r0, r1, r0               ; 020BBB64 000001e0
	strh     r0, [r2]                 ; 020BBB68 b000c2e1
	ldr      r0, [r6, #0x40]          ; 020BBB6C 400096e5
	ldrh     r0, [r0]                 ; 020BBB70 b000d0e1
	tst      r0, #0x1000              ; 020BBB74 010a10e3
	bne      .loc_020BBC04            ; 020BBB78 2100001a
	ldr      r0, [r6, #0x24]          ; 020BBB7C 240096e5
	mov      r7, #0x20                ; 020BBB80 2070a0e3
	str      r7, [sp]                 ; 020BBB84 00708de5
	str      r7, [sp, #4]             ; 020BBB88 04708de5
	cmp      r0, #1                   ; 020BBB8C 010050e3
	str      r5, [sp, #8]             ; 020BBB90 08508de5
	bne      .loc_020BBBD0            ; 020BBB94 0d00001a
	ldr      r0, [r6, #0x20]          ; 020BBB98 200096e5
	mov      r1, r5                   ; 020BBB9C 0510a0e1
	mov      r2, r5                   ; 020BBBA0 0520a0e1
	mov      r3, r5                   ; 020BBBA4 0530a0e1
	bl       GfxDrawClipped           ; 020BBBA8 5106ffeb
	str      r7, [sp]                 ; 020BBBAC 00708de5
	str      r7, [sp, #4]             ; 020BBBB0 04708de5
	str      r5, [sp, #8]             ; 020BBBB4 08508de5
	ldr      r0, [r6, #0x20]          ; 020BBBB8 200096e5
	mov      r2, r5                   ; 020BBBBC 0520a0e1
	mov      r3, r5                   ; 020BBBC0 0530a0e1
	mov      r1, #1                   ; 020BBBC4 0110a0e3
	bl       GfxDrawClipped           ; 020BBBC8 4906ffeb
	b        .loc_020BBC04            ; 020BBBCC 0c0000ea
.loc_020BBBD0:
	ldr      r0, [r6, #0x20]          ; 020BBBD0 200096e5
	mov      r2, r5                   ; 020BBBD4 0520a0e1
	mov      r3, r5                   ; 020BBBD8 0530a0e1
	mov      r1, #1                   ; 020BBBDC 0110a0e3
	bl       GfxDrawClipped           ; 020BBBE0 4306ffeb
	str      r7, [sp]                 ; 020BBBE4 00708de5
	str      r7, [sp, #4]             ; 020BBBE8 04708de5
	str      r5, [sp, #8]             ; 020BBBEC 08508de5
	ldr      r0, [r6, #0x20]          ; 020BBBF0 200096e5
	mov      r2, r5                   ; 020BBBF4 0520a0e1
	mov      r3, r5                   ; 020BBBF8 0530a0e1
	mov      r1, #2                   ; 020BBBFC 0210a0e3
	bl       GfxDrawClipped           ; 020BBC00 3b06ffeb
.loc_020BBC04:
	ldr      r0, [r6, #0x40]          ; 020BBC04 400096e5
	ldrh     r0, [r0]                 ; 020BBC08 b000d0e1
	tst      r0, #1                   ; 020BBC0C 010010e3
	beq      .loc_020BBC34            ; 020BBC10 0700000a
	mov      r0, #0x20                ; 020BBC14 2000a0e3
	mov      r2, #0                   ; 020BBC18 0020a0e3
	str      r0, [sp]                 ; 020BBC1C 00008de5
	stmib    sp, {r0, r2}             ; 020BBC20 05008de9
	ldr      r0, [r6, #0x20]          ; 020BBC24 200096e5
	mov      r3, r2                   ; 020BBC28 0230a0e1
	mov      r1, #3                   ; 020BBC2C 0310a0e3
	bl       GfxDrawClipped           ; 020BBC30 2f06ffeb
.loc_020BBC34:
	ldr      r0, [r6, #0x24]          ; 020BBC34 240096e5
	ldr      r1, [r6, #0x8c]          ; 020BBC38 8c1096e5
	cmp      r0, #1                   ; 020BBC3C 010050e3
	ldr      r0, [r6, #0x20]          ; 020BBC40 200096e5
	bne      .loc_020BBCA0            ; 020BBC44 1500001a
	ldr      r1, [r1, #0xe8]          ; 020BBC48 e81091e5
	cmp      r0, #0                   ; 020BBC4C 000050e3
	bne      .loc_020BBC60            ; 020BBC50 0200001a
	mov      r0, #0                   ; 020BBC54 0000a0e3
	bl       Sub_02080EC0             ; 020BBC58 9814ffeb
	b        .loc_020BBC70            ; 020BBC5C 030000ea
.loc_020BBC60:
	cmp      r0, #1                   ; 020BBC60 010050e3
	bne      .loc_020BBC70            ; 020BBC64 0100001a
	mov      r0, #0                   ; 020BBC68 0000a0e3
	bl       Sub_02080ED8             ; 020BBC6C 9914ffeb
.loc_020BBC70:
	ldr      r1, [r6, #0x8c]          ; 020BBC70 8c1096e5
	ldr      r0, [r6, #0x20]          ; 020BBC74 200096e5
	ldr      r1, [r1, #0xec]          ; 020BBC78 ec1091e5
	cmp      r0, #0                   ; 020BBC7C 000050e3
	bne      .loc_020BBC90            ; 020BBC80 0200001a
	mov      r0, #1                   ; 020BBC84 0100a0e3
.loc_020BBC88:
	bl       Sub_02080EC0             ; 020BBC88 8c14ffeb
	b        .loc_020BBCF4            ; 020BBC8C 180000ea
.loc_020BBC90:
	cmp      r0, #1                   ; 020BBC90 010050e3
	bne      .loc_020BBCF4            ; 020BBC94 1600001a
	mov      r0, #1                   ; 020BBC98 0100a0e3
	b        .loc_020BBCF0            ; 020BBC9C 130000ea
.loc_020BBCA0:
	ldr      r1, [r1, #0xec]          ; 020BBCA0 ec1091e5
	cmp      r0, #0                   ; 020BBCA4 000050e3
	bne      .loc_020BBCB8            ; 020BBCA8 0200001a
	mov      r0, #1                   ; 020BBCAC 0100a0e3
	bl       Sub_02080EC0             ; 020BBCB0 8214ffeb
	b        .loc_020BBCC8            ; 020BBCB4 030000ea
.loc_020BBCB8:
	cmp      r0, #1                   ; 020BBCB8 010050e3
	bne      .loc_020BBCC8            ; 020BBCBC 0100001a
	mov      r0, #1                   ; 020BBCC0 0100a0e3
	bl       Sub_02080ED8             ; 020BBCC4 8314ffeb
.loc_020BBCC8:
	ldr      r1, [r6, #0x8c]          ; 020BBCC8 8c1096e5
	ldr      r0, [r6, #0x20]          ; 020BBCCC 200096e5
	ldr      r1, [r1, #0xf0]          ; 020BBCD0 f01091e5
	cmp      r0, #0                   ; 020BBCD4 000050e3
	bne      .loc_020BBCE4            ; 020BBCD8 0100001a
	mov      r0, #2                   ; 020BBCDC 0200a0e3
	b        .loc_020BBC88            ; 020BBCE0 e8ffffea
.loc_020BBCE4:
	cmp      r0, #1                   ; 020BBCE4 010050e3
	bne      .loc_020BBCF4            ; 020BBCE8 0100001a
	mov      r0, #2                   ; 020BBCEC 0200a0e3
.loc_020BBCF0:
	bl       Sub_02080ED8             ; 020BBCF0 7814ffeb
.loc_020BBCF4:
	ldr      r0, [r6, #0x8c]          ; 020BBCF4 8c0096e5
	ldr      r7, [r0, #0x220]         ; 020BBCF8 207290e5
	cmp      r7, #0                   ; 020BBCFC 000057e3
	beq      .loc_020BBD20            ; 020BBD00 0600000a
	beq      .loc_020BBD0C            ; 020BBD04 0000000a
	bl       AllocCountDec            ; 020BBD08 08f9feeb
.loc_020BBD0C:
	ldr      r0, [r4]                 ; 020BBD0C 000094e5
	mov      r1, r7                   ; 020BBD10 0710a0e1
	bl       HeapFree                 ; 020BBD14 78b2fdeb
	ldr      r0, [r6, #0x8c]          ; 020BBD18 8c0096e5
	str      r5, [r0, #0x220]         ; 020BBD1C 205280e5
.loc_020BBD20:
	ldr      r0, [r6, #0x8c]          ; 020BBD20 8c0096e5
	ldr      r7, [r0, #0x224]         ; 020BBD24 247290e5
	cmp      r7, #0                   ; 020BBD28 000057e3
	beq      .loc_020BBD4C            ; 020BBD2C 0600000a
	beq      .loc_020BBD38            ; 020BBD30 0000000a
	bl       AllocCountDec            ; 020BBD34 fdf8feeb
.loc_020BBD38:
	ldr      r0, [r4]                 ; 020BBD38 000094e5
	mov      r1, r7                   ; 020BBD3C 0710a0e1
	bl       HeapFree                 ; 020BBD40 6db2fdeb
	ldr      r0, [r6, #0x8c]          ; 020BBD44 8c0096e5
	str      r5, [r0, #0x224]         ; 020BBD48 245280e5
.loc_020BBD4C:
	ldr      r0, [r6, #0x8c]          ; 020BBD4C 8c0096e5
	ldr      r7, [r0, #0x1c4]         ; 020BBD50 c47190e5
	cmp      r7, #0                   ; 020BBD54 000057e3
	beq      .loc_020BBD78            ; 020BBD58 0600000a
	beq      .loc_020BBD64            ; 020BBD5C 0000000a
	bl       AllocCountDec            ; 020BBD60 f2f8feeb
.loc_020BBD64:
	ldr      r0, [r4]                 ; 020BBD64 000094e5
	mov      r1, r7                   ; 020BBD68 0710a0e1
	bl       HeapFree                 ; 020BBD6C 62b2fdeb
	ldr      r0, [r6, #0x8c]          ; 020BBD70 8c0096e5
	str      r5, [r0, #0x1c4]         ; 020BBD74 c45180e5
.loc_020BBD78:
	ldr      r0, [r6, #0x8c]          ; 020BBD78 8c0096e5
	ldr      r7, [r0, #0x1c8]         ; 020BBD7C c87190e5
	cmp      r7, #0                   ; 020BBD80 000057e3
	beq      .loc_020BBDA4            ; 020BBD84 0600000a
	beq      .loc_020BBD90            ; 020BBD88 0000000a
	bl       AllocCountDec            ; 020BBD8C e7f8feeb
.loc_020BBD90:
	ldr      r0, [r4]                 ; 020BBD90 000094e5
	mov      r1, r7                   ; 020BBD94 0710a0e1
	bl       HeapFree                 ; 020BBD98 57b2fdeb
	ldr      r0, [r6, #0x8c]          ; 020BBD9C 8c0096e5
	str      r5, [r0, #0x1c8]         ; 020BBDA0 c85180e5
.loc_020BBDA4:
	mov      r7, #0                   ; 020BBDA4 0070a0e3
.loc_020BBDA8:
	ldr      r0, [r6, #0x8c]          ; 020BBDA8 8c0096e5
	ldr      r8, [r0, r7, lsl #2]     ; 020BBDAC 078190e7
	cmp      r8, #0                   ; 020BBDB0 000058e3
	beq      .loc_020BBDBC            ; 020BBDB4 0000000a
	bl       AllocCountDec            ; 020BBDB8 dcf8feeb
.loc_020BBDBC:
	ldr      r0, [r4]                 ; 020BBDBC 000094e5
	mov      r1, r8                   ; 020BBDC0 0810a0e1
	bl       HeapFree                 ; 020BBDC4 4cb2fdeb
	add      r0, r7, #1               ; 020BBDC8 010087e2
	ldr      r1, [r6, #0x8c]          ; 020BBDCC 8c1096e5
	lsl      r0, r0, #0x10            ; 020BBDD0 0008a0e1
	str      r5, [r1, r7, lsl #2]     ; 020BBDD4 075181e7
	asr      r7, r0, #0x10            ; 020BBDD8 4078a0e1
	cmp      r7, #0xa                 ; 020BBDDC 0a0057e3
	blt      .loc_020BBDA8            ; 020BBDE0 f0ffffba
	ldr      r7, [r6, #0x8c]          ; 020BBDE4 8c7096e5
	cmp      r7, #0                   ; 020BBDE8 000057e3
	beq      .loc_020BBDF4            ; 020BBDEC 0000000a
	bl       AllocCountDec            ; 020BBDF0 cef8feeb
.loc_020BBDF4:
	ldr      r0, [r4]                 ; 020BBDF4 000094e5
	mov      r1, r7                   ; 020BBDF8 0710a0e1
	bl       HeapFree                 ; 020BBDFC 3eb2fdeb
	str      r5, [r6, #0x8c]          ; 020BBE00 8c5086e5
	ldr      r2, [r6, #0x1c]          ; 020BBE04 1c2096e5
	ldr      r1, [pc, #0x18]          ; 020BBE08 18109fe5
	sub      r0, r5, #1               ; 020BBE0C 010045e2
	str      r5, [r1, r2, lsl #2]     ; 020BBE10 025181e7
	str      r0, [r6, #0x1c]          ; 020BBE14 1c0086e5
	add      sp, sp, #0x10            ; 020BBE18 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020BBE1C f081bde8
	.word    0x02173614          ; 020BBE20
	.word    0x0000FF7F          ; 020BBE24
	.word    0x0223AFE4          ; 020BBE28


UiScreenRequestNext::
; Leaf function (calls nothing)
; arm at 0x020BBE2C, 0x70 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #0x8c]          ; 020BBE2C 8c3090e5
	ldr      r1, [r0, #0x3c]          ; 020BBE30 3c1090e5
	ldr      r2, [r3, #0x1d4]         ; 020BBE34 d42193e5
	bic      r2, r2, #0x10000000      ; 020BBE38 0122c2e3
	str      r2, [r3, #0x1d4]         ; 020BBE3C d42183e5
	ldr      r2, [r0, #0x8c]          ; 020BBE40 8c2090e5
	add      r2, r2, #0x200           ; 020BBE44 022c82e2
	ldrsh    r3, [r2, #0x16]          ; 020BBE48 f631d2e1
	sub      r3, r3, #1               ; 020BBE4C 013043e2
	strh     r3, [r2, #0x16]          ; 020BBE50 b631c2e1
	ldr      r2, [r0, #0x8c]          ; 020BBE54 8c2090e5
	add      r2, r2, #0x200           ; 020BBE58 022c82e2
	ldrsh    r3, [r2, #0x16]          ; 020BBE5C f631d2e1
	cmp      r3, #0                   ; 020BBE60 000053e3
	movle    r3, #0                   ; 020BBE64 0030a0d3
	strhle   r3, [r2, #0x16]          ; 020BBE68 b631c2d1
	ldr      r3, [r0, #0x8c]          ; 020BBE6C 8c3090e5
	ldr      r2, [r3, #0x1d8]         ; 020BBE70 d82193e5
	cmn      r2, #2                   ; 020BBE74 020072e3
	bxeq     lr                       ; 020BBE78 1eff2f01
	add      r0, r3, #0x200           ; 020BBE7C 020c83e2
	ldrsh    r0, [r0, #0x16]          ; 020BBE80 f601d0e1
	cmp      r0, #0                   ; 020BBE84 000050e3
	streq    r2, [r1]                 ; 020BBE88 00208105
	ldrne    r0, [r3, #0x1d4]         ; 020BBE8C d4019315
	orrne    r0, r0, #0x10000000      ; 020BBE90 01028013
	strne    r0, [r3, #0x1d4]         ; 020BBE94 d4018315
	bx       lr                       ; 020BBE98 1eff2fe1


MenuEquipmentCurrentStart::
; Contains a loop
; arm at 0x020BBE9C, 0x1B4 bytes
; calls: MenuSub_020CA100, UiBackgroundLoad, MenuSub_020CA148, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA138, CanvasCreateFromTemplate, MenuSub_020C83D8 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020BBE9C 70402de9
	sub      sp, sp, #8               ; 020BBEA0 08d04de2
	mov      r5, r0                   ; 020BBEA4 0050a0e1
	ldr      r0, [r5, #0x44]          ; 020BBEA8 440095e5
	mov      r4, #0                   ; 020BBEAC 0040a0e3
	ldrsh    r2, [r0]                 ; 020BBEB0 f020d0e1
	ldr      r1, [r5, #0x8c]          ; 020BBEB4 8c1095e5
	mov      r0, r4                   ; 020BBEB8 0400a0e1
	add      r2, r5, r2, lsl #2       ; 020BBEBC 022185e0
	ldr      r2, [r2, #0x74]          ; 020BBEC0 742092e5
	str      r2, [r1, #0x1cc]         ; 020BBEC4 cc2181e5
	bl       MenuSub_020CA100         ; 020BBEC8 8c3800eb
	mov      r6, #1                   ; 020BBECC 0160a0e3
	mov      r1, r0                   ; 020BBED0 0010a0e1
	mov      r0, r5                   ; 020BBED4 0500a0e1
	mov      r2, r6                   ; 020BBED8 0620a0e1
	bl       UiBackgroundLoad         ; 020BBEDC db2f00eb
	mov      r0, r4                   ; 020BBEE0 0400a0e1
	bl       MenuSub_020CA148         ; 020BBEE4 973800eb
	sub      r1, r6, #2               ; 020BBEE8 021046e2
	str      r1, [sp]                 ; 020BBEEC 00108de5
	str      r1, [sp, #4]             ; 020BBEF0 04108de5
	ldr      r1, [r5, #0x20]          ; 020BBEF4 201095e5
	ldr      r2, [r5, #0x24]          ; 020BBEF8 242095e5
	lsl      r1, r1, #0x10            ; 020BBEFC 0118a0e1
	asr      r1, r1, #0x10            ; 020BBF00 4118a0e1
	lsl      r2, r2, #0x10            ; 020BBF04 0228a0e1
	asr      r2, r2, #0x10            ; 020BBF08 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020BBF0C 283095e5
	lsl      r3, r3, #0x10            ; 020BBF10 0338a0e1
	asr      r3, r3, #0x10            ; 020BBF14 4338a0e1
	bl       ResourceLoadFromTemplate ; 020BBF18 43f0ffeb
	mov      r0, r4                   ; 020BBF1C 0400a0e1
	bl       ResourceRefAcquire       ; 020BBF20 8133ffeb
	mov      r0, #3                   ; 020BBF24 0300a0e3
	bl       ResourceRefAcquire       ; 020BBF28 7f33ffeb
.loc_020BBF2C:
	mov      r0, r4                   ; 020BBF2C 0400a0e1
	bl       MenuSub_020CA138         ; 020BBF30 803800eb
	ldr      r2, [r5, #0x28]          ; 020BBF34 282095e5
	mov      r1, r0                   ; 020BBF38 0010a0e1
	lsl      r0, r2, #0x10            ; 020BBF3C 0208a0e1
	asr      r0, r0, #0x10            ; 020BBF40 4008a0e1
	str      r0, [sp]                 ; 020BBF44 00008de5
	ldr      r0, [r5, #0x24]          ; 020BBF48 240095e5
	ldr      r6, [r5, #0x8c]          ; 020BBF4C 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020BBF50 202095e5
	sub      r0, r0, #1               ; 020BBF54 010040e2
	lsl      r2, r2, #0x10            ; 020BBF58 0228a0e1
	lsl      r3, r0, #0x10            ; 020BBF5C 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020BBF60 040196e7
	asr      r2, r2, #0x10            ; 020BBF64 4228a0e1
	asr      r3, r3, #0x10            ; 020BBF68 4338a0e1
	bl       CanvasCreateFromTemplate ; 020BBF6C ebf0ffeb
	add      r0, r4, #1               ; 020BBF70 010084e2
	lsl      r0, r0, #0x10            ; 020BBF74 0008a0e1
	asr      r4, r0, #0x10            ; 020BBF78 4048a0e1
	cmp      r4, #7                   ; 020BBF7C 070054e3
	blt      .loc_020BBF2C            ; 020BBF80 e9ffffba
	mov      r0, r5                   ; 020BBF84 0500a0e1
	mov      r1, #3                   ; 020BBF88 0310a0e3
	mov      r2, #7                   ; 020BBF8C 0720a0e3
	bl       MenuSub_020C83D8         ; 020BBF90 103100eb
	mov      r6, #0                   ; 020BBF94 0060a0e3
	mov      r0, r5                   ; 020BBF98 0500a0e1
	mov      r1, r6                   ; 020BBF9C 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020BBFA0 e92a00eb
	mov      r0, r6                   ; 020BBFA4 0600a0e1
	bl       MenuSub_020CA114         ; 020BBFA8 593800eb
	mov      r1, r0                   ; 020BBFAC 0010a0e1
	mov      r0, r5                   ; 020BBFB0 0500a0e1
	mov      r2, #5                   ; 020BBFB4 0520a0e3
	bl       UiCreateObjects          ; 020BBFB8 582b00eb
	bl       MsgAllocSlot             ; 020BBFBC 81a6ffeb
	ldr      r2, [r5, #0x8c]          ; 020BBFC0 8c2095e5
	mov      r1, r6                   ; 020BBFC4 0610a0e1
	str      r0, [r2, #0x18c]         ; 020BBFC8 8c0182e5
	ldr      r0, [r5, #0x8c]          ; 020BBFCC 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020BBFD0 8c0190e5
	bl       MsgSetupPack4            ; 020BBFD4 5e2901eb
	mov      r0, r5                   ; 020BBFD8 0500a0e1
	mov      r4, #1                   ; 020BBFDC 0140a0e3
	mov      r1, r4                   ; 020BBFE0 0410a0e1
	bl       UiMsgSlotLoad            ; 020BBFE4 3c3000eb
	mov      r0, r6                   ; 020BBFE8 0600a0e1
	bl       MenuSub_020CA124         ; 020BBFEC 4c3800eb
	mov      r2, r0                   ; 020BBFF0 0020a0e1
	mov      r0, r5                   ; 020BBFF4 0500a0e1
	mov      r1, r4                   ; 020BBFF8 0410a0e1
	bl       UiMsgSlotGetString       ; 020BBFFC 503000eb
	sub      r3, r4, #2               ; 020BC000 023044e2
	ldr      r2, [r5, #0x8c]          ; 020BC004 8c2095e5
	mov      r1, r6                   ; 020BC008 0610a0e1
	ldr      r4, [r2, #0x18]          ; 020BC00C 184092e5
	mov      r2, r6                   ; 020BC010 0620a0e1
	str      r3, [sp]                 ; 020BC014 00308de5
	mov      r3, r6                   ; 020BC018 0630a0e1
	str      r0, [sp, #4]             ; 020BC01C 04008de5
	mov      r0, r4                   ; 020BC020 0400a0e1
	bl       CanvasDrawText           ; 020BC024 9434ffeb
	mov      r0, r4                   ; 020BC028 0400a0e1
	bl       CanvasUpload             ; 020BC02C 9c34ffeb
	mov      r0, r5                   ; 020BC030 0500a0e1
	bl       MenuSub_020C879C         ; 020BC034 d83100eb
	mov      r0, r5                   ; 020BC038 0500a0e1
	ldr      r1, [r5, #0x8c]          ; 020BC03C 8c1095e5
	ldr      r1, [r1, #0x1cc]         ; 020BC040 cc1191e5
	bl       Sub_020BC108             ; 020BC044 2f0000eb
	add      sp, sp, #8               ; 020BC048 08d08de2
	pop      {r4, r5, r6, pc}         ; 020BC04C 7080bde8


MenuEquipmentCurrentUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020BC050, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020BC050 00c09fe5
	bx       ip                       ; 020BC054 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020BC058


MenuEquipmentCurrentEnd::
; Contains a loop
; arm at 0x020BC05C, 0x78 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, MsgFreeSlot_021065F0, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BC05C 38402de9
	bl       TaskGetCurrent           ; 020BC060 36f4feeb
	mov      r5, r0                   ; 020BC064 0050a0e1
	mov      r4, #0                   ; 020BC068 0040a0e3
.loc_020BC06C:
	ldr      r0, [r5, #0x8c]          ; 020BC06C 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020BC070 040190e7
	bl       CanvasFree               ; 020BC074 a3f0ffeb
	add      r0, r4, #1               ; 020BC078 010084e2
	lsl      r0, r0, #0x10            ; 020BC07C 0008a0e1
	asr      r4, r0, #0x10            ; 020BC080 4048a0e1
	cmp      r4, #7                   ; 020BC084 070054e3
	blt      .loc_020BC06C            ; 020BC088 f7ffffba
	mov      r0, #0                   ; 020BC08C 0000a0e3
	bl       ResourceRefRelease       ; 020BC090 4333ffeb
	mov      r0, #3                   ; 020BC094 0300a0e3
	bl       ResourceRefRelease       ; 020BC098 4133ffeb
	mov      r4, #1                   ; 020BC09C 0140a0e3
	mov      r0, r5                   ; 020BC0A0 0500a0e1
	mov      r1, r4                   ; 020BC0A4 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020BC0A8 a72a00eb
	ldr      r0, [r5, #0x8c]          ; 020BC0AC 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020BC0B0 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020BC0B4 4d2901eb
	mov      r0, r5                   ; 020BC0B8 0500a0e1
	mov      r1, r4                   ; 020BC0BC 0410a0e1
	bl       UiBackgroundFree         ; 020BC0C0 8d2f00eb
	mov      r0, r5                   ; 020BC0C4 0500a0e1
	mov      r1, r4                   ; 020BC0C8 0410a0e1
	bl       UiMsgSlotFree            ; 020BC0CC 163000eb
	pop      {r3, r4, r5, pc}         ; 020BC0D0 3880bde8


MenuEquipmentCurrentEvent::
; General logic (not yet identified)
; arm at 0x020BC0D4, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020BC0D4 0f002de9


Sub_020BC0D8::
; General logic (not yet identified)
; arm at 0x020BC0D8, 0x30 bytes
; calls: Sub_020BC108
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020BC0D8 08402de9
	ldr      r1, [sp, #0xc]           ; 020BC0DC 0c109de5
	cmp      r1, #0xa                 ; 020BC0E0 0a0051e3
	popne    {r3, lr}                 ; 020BC0E4 0840bd18
	addne    sp, sp, #0x10            ; 020BC0E8 10d08d12
	bxne     lr                       ; 020BC0EC 1eff2f11
	ldr      r1, [r0, #0x8c]          ; 020BC0F0 8c1090e5
	ldr      r1, [r1, #0x1cc]         ; 020BC0F4 cc1191e5
	bl       Sub_020BC108             ; 020BC0F8 020000eb
	pop      {r3, lr}                 ; 020BC0FC 0840bde8
	add      sp, sp, #0x10            ; 020BC100 10d08de2
	bx       lr                       ; 020BC104 1eff2fe1


Sub_020BC108::
; Contains a loop
; arm at 0x020BC108, 0x44C bytes
; calls: CanvasClear, ObjFlagsSet, CanvasDrawText, CanvasUpload, ItemGetRecord, MsgGetStringBank7, Format_0210659C, Sub_02090718 ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020BC108 f04f2de9
	sub      sp, sp, #0x24            ; 020BC10C 24d04de2
	mov      r5, #0                   ; 020BC110 0050a0e3
	mov      sl, r0                   ; 020BC114 00a0a0e1
	mov      sb, r1                   ; 020BC118 0190a0e1
	mov      r4, r5                   ; 020BC11C 0540a0e1
.loc_020BC120:
	ldr      r0, [sl, #0x8c]          ; 020BC120 8c009ae5
	ldr      r0, [r0, r4, lsl #2]     ; 020BC124 040190e7
	bl       CanvasClear              ; 020BC128 6834ffeb
	add      r0, r4, #1               ; 020BC12C 010084e2
	lsl      r0, r0, #0x10            ; 020BC130 0008a0e1
	asr      r4, r0, #0x10            ; 020BC134 4048a0e1
	cmp      r4, #6                   ; 020BC138 060054e3
	blt      .loc_020BC120            ; 020BC13C f7ffffba
	mov      r6, #0                   ; 020BC140 0060a0e3
	mov      r4, #2                   ; 020BC144 0240a0e3
.loc_020BC148:
	ldr      r0, [sl, #0x8c]          ; 020BC148 8c009ae5
	mov      r1, r4                   ; 020BC14C 0410a0e1
	add      r0, r0, r6, lsl #2       ; 020BC150 060180e0
	ldr      r0, [r0, #0x2c]          ; 020BC154 2c0090e5
	bl       ObjFlagsSet              ; 020BC158 c923ffeb
	ldr      r0, [sl, #0x8c]          ; 020BC15C 8c009ae5
	mov      r1, r4                   ; 020BC160 0410a0e1
	add      r0, r0, r6, lsl #2       ; 020BC164 060180e0
	ldr      r0, [r0, #0x34]          ; 020BC168 340090e5
	bl       ObjFlagsSet              ; 020BC16C c423ffeb
	add      r0, r6, #1               ; 020BC170 010086e2
	lsl      r0, r0, #0x10            ; 020BC174 0008a0e1
	asr      r6, r0, #0x10            ; 020BC178 4068a0e1
	cmp      r6, #2                   ; 020BC17C 020056e3
	blt      .loc_020BC148            ; 020BC180 f0ffffba
	cmp      sb, #0                   ; 020BC184 000059e3
	addeq    sp, sp, #0x24            ; 020BC188 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BC18C f08fbd08
	ldrsh    r0, [sb, #0x4e]          ; 020BC190 fe04d9e1
	mvn      r4, #0                   ; 020BC194 0040e0e3
	cmp      r0, r4                   ; 020BC198 040050e1
	bne      .loc_020BC230            ; 020BC19C 2300001a
	ldr      r0, [sl, #0x8c]          ; 020BC1A0 8c009ae5
	; ptr 0x0215AA8C
	ldr      r6, [pc, #0x390]         ; 020BC1A4 90639fe5
	ldr      r7, [r0, #0x10]          ; 020BC1A8 107090e5
	mov      r1, r5                   ; 020BC1AC 0510a0e1
	mov      r0, r7                   ; 020BC1B0 0700a0e1
	mov      r2, r5                   ; 020BC1B4 0520a0e1
	mov      r3, r5                   ; 020BC1B8 0530a0e1
	stm      sp, {r4, r6}             ; 020BC1BC 50008de8
	bl       CanvasDrawText           ; 020BC1C0 2d34ffeb
	mov      r0, r7                   ; 020BC1C4 0700a0e1
	bl       CanvasUpload             ; 020BC1C8 3534ffeb
	ldr      r0, [sl, #0x8c]          ; 020BC1CC 8c009ae5
	; ptr 0x0215AA90
	ldr      r2, [pc, #0x368]         ; 020BC1D0 68239fe5
	ldr      r6, [r0]                 ; 020BC1D4 006090e5
	mov      r1, r5                   ; 020BC1D8 0510a0e1
	str      r4, [sp]                 ; 020BC1DC 00408de5
	str      r2, [sp, #4]             ; 020BC1E0 04208de5
	mov      r0, r6                   ; 020BC1E4 0600a0e1
	mov      r2, r5                   ; 020BC1E8 0520a0e1
	mov      r3, r5                   ; 020BC1EC 0530a0e1
	bl       CanvasDrawText           ; 020BC1F0 2134ffeb
	mov      r0, r6                   ; 020BC1F4 0600a0e1
	bl       CanvasUpload             ; 020BC1F8 2934ffeb
	ldr      r0, [sl, #0x8c]          ; 020BC1FC 8c009ae5
	; ptr 0x0215AA94
	ldr      r3, [pc, #0x33c]         ; 020BC200 3c339fe5
	ldr      r6, [r0, #4]             ; 020BC204 046090e5
	mov      r1, r5                   ; 020BC208 0510a0e1
	str      r4, [sp]                 ; 020BC20C 00408de5
	str      r3, [sp, #4]             ; 020BC210 04308de5
	mov      r2, r5                   ; 020BC214 0520a0e1
	mov      r3, r5                   ; 020BC218 0530a0e1
	mov      r0, r6                   ; 020BC21C 0600a0e1
	bl       CanvasDrawText           ; 020BC220 1534ffeb
	mov      r0, r6                   ; 020BC224 0600a0e1
	bl       CanvasUpload             ; 020BC228 1d34ffeb
	b        .loc_020BC35C            ; 020BC22C 4a0000ea
.loc_020BC230:
	bl       ItemGetRecord            ; 020BC230 abc1ffeb
	mov      r5, r0                   ; 020BC234 0050a0e1
	ldrsh    r0, [r5, #4]             ; 020BC238 f400d5e1
	bl       MsgGetStringBank7        ; 020BC23C 8c2801eb
	ldr      r1, [sl, #0x8c]          ; 020BC240 8c109ae5
	mov      fp, r0                   ; 020BC244 00b0a0e1
	ldr      r0, [r1, #0x18c]         ; 020BC248 8c0191e5
	ldrsh    r1, [r5, #6]             ; 020BC24C f610d5e1
	bl       Format_0210659C          ; 020BC250 d12801eb
	ldr      r1, [sl, #0x8c]          ; 020BC254 8c109ae5
	ldr      r7, [r1, #0x224]         ; 020BC258 247291e5
	mov      r1, r7                   ; 020BC25C 0710a0e1
	add      r2, r7, #0x40            ; 020BC260 402087e2
	bl       Sub_02090718             ; 020BC264 2b51ffeb
	mov      r8, #0                   ; 020BC268 0080a0e3
	ldr      r0, [sl, #0x8c]          ; 020BC26C 8c009ae5
	mov      r1, r8                   ; 020BC270 0810a0e1
	ldr      r6, [r0, #0x10]          ; 020BC274 106090e5
	mov      r2, r8                   ; 020BC278 0820a0e1
	stm      sp, {r4, fp}             ; 020BC27C 10088de8
	mov      r0, r6                   ; 020BC280 0600a0e1
	mov      r3, r8                   ; 020BC284 0830a0e1
	bl       CanvasDrawText           ; 020BC288 fb33ffeb
	mov      r0, r6                   ; 020BC28C 0600a0e1
	bl       CanvasUpload             ; 020BC290 0334ffeb
	ldr      r0, [sl, #0x8c]          ; 020BC294 8c009ae5
	mov      r1, r8                   ; 020BC298 0810a0e1
	ldr      r6, [r0]                 ; 020BC29C 006090e5
	mov      r2, r8                   ; 020BC2A0 0820a0e1
	stm      sp, {r4, r7}             ; 020BC2A4 90008de8
	mov      r0, r6                   ; 020BC2A8 0600a0e1
	mov      r3, r8                   ; 020BC2AC 0830a0e1
	bl       CanvasDrawText           ; 020BC2B0 f133ffeb
	mov      r0, r6                   ; 020BC2B4 0600a0e1
	bl       CanvasUpload             ; 020BC2B8 f933ffeb
	ldr      r2, [sl, #0x8c]          ; 020BC2BC 8c209ae5
	add      r0, r7, #0x40            ; 020BC2C0 400087e2
	ldr      r6, [r2, #4]             ; 020BC2C4 046092e5
	mov      r1, r8                   ; 020BC2C8 0810a0e1
	str      r4, [sp]                 ; 020BC2CC 00408de5
	str      r0, [sp, #4]             ; 020BC2D0 04008de5
	mov      r2, r8                   ; 020BC2D4 0820a0e1
	mov      r0, r6                   ; 020BC2D8 0600a0e1
	mov      r3, r8                   ; 020BC2DC 0830a0e1
	bl       CanvasDrawText           ; 020BC2E0 e533ffeb
	mov      r0, r6                   ; 020BC2E4 0600a0e1
	bl       CanvasUpload             ; 020BC2E8 ed33ffeb
	mov      r4, #2                   ; 020BC2EC 0240a0e3
.loc_020BC2F0:
	ldr      r0, [sl, #0x8c]          ; 020BC2F0 8c009ae5
	mov      r1, r4                   ; 020BC2F4 0410a0e1
	add      r0, r0, r8, lsl #2       ; 020BC2F8 080180e0
	ldr      r0, [r0, #0x2c]          ; 020BC2FC 2c0090e5
	bl       ObjFlagsClear            ; 020BC300 6923ffeb
	add      r0, r8, #1               ; 020BC304 010088e2
	lsl      r0, r0, #0x10            ; 020BC308 0008a0e1
	asr      r8, r0, #0x10            ; 020BC30C 4088a0e1
	cmp      r8, #2                   ; 020BC310 020058e3
	blt      .loc_020BC2F0            ; 020BC314 f5ffffba
	ldr      r0, [r5, #0xc]           ; 020BC318 0c0095e5
	ldrsh    r0, [r0]                 ; 020BC31C f000d0e1
	bl       Sub_020C8200             ; 020BC320 b62f00eb
	mov      r1, r0                   ; 020BC324 0010a0e1
	cmn      r1, #1                   ; 020BC328 010071e3
	beq      .loc_020BC33C            ; 020BC32C 0200000a
	ldr      r0, [sl, #0x8c]          ; 020BC330 8c009ae5
	ldr      r0, [r0, #0x2c]          ; 020BC334 2c0090e5
	bl       ObjSetAnim               ; 020BC338 f022ffeb
.loc_020BC33C:
	ldrsb    r1, [r5, #2]             ; 020BC33C d210d5e1
	add      r2, sp, #8               ; 020BC340 08208de2
	mov      r0, #7                   ; 020BC344 0700a0e3
	bl       Sub_020C6E30             ; 020BC348 b82a00eb
	ldr      r0, [sl, #0x8c]          ; 020BC34C 8c009ae5
	ldrh     r1, [sp, #0x20]          ; 020BC350 b012dde1
	ldr      r0, [r0, #0x30]          ; 020BC354 300090e5
	bl       ObjSetAnim               ; 020BC358 e822ffeb
.loc_020BC35C:
	ldrsh    r0, [sb, #0x50]          ; 020BC35C f005d9e1
	mvn      r5, #0                   ; 020BC360 0050e0e3
	mov      r4, #0                   ; 020BC364 0040a0e3
	cmp      r0, r5                   ; 020BC368 050050e1
	bne      .loc_020BC404            ; 020BC36C 2400001a
	ldr      r0, [sl, #0x8c]          ; 020BC370 8c009ae5
	; ptr 0x0215AA98
	ldr      r6, [pc, #0x1cc]         ; 020BC374 cc619fe5
	ldr      r7, [r0, #0x14]          ; 020BC378 147090e5
	mov      r1, r4                   ; 020BC37C 0410a0e1
	mov      r0, r7                   ; 020BC380 0700a0e1
	mov      r2, r4                   ; 020BC384 0420a0e1
	mov      r3, r4                   ; 020BC388 0430a0e1
	stm      sp, {r5, r6}             ; 020BC38C 60008de8
	bl       CanvasDrawText           ; 020BC390 b933ffeb
	mov      r0, r7                   ; 020BC394 0700a0e1
	bl       CanvasUpload             ; 020BC398 c133ffeb
	ldr      r0, [sl, #0x8c]          ; 020BC39C 8c009ae5
	; ptr 0x0215AA9C
	ldr      r2, [pc, #0x1a4]         ; 020BC3A0 a4219fe5
	ldr      r6, [r0, #8]             ; 020BC3A4 086090e5
	mov      r1, r4                   ; 020BC3A8 0410a0e1
	str      r5, [sp]                 ; 020BC3AC 00508de5
	str      r2, [sp, #4]             ; 020BC3B0 04208de5
	mov      r0, r6                   ; 020BC3B4 0600a0e1
	mov      r2, r4                   ; 020BC3B8 0420a0e1
	mov      r3, r4                   ; 020BC3BC 0430a0e1
	bl       CanvasDrawText           ; 020BC3C0 ad33ffeb
	mov      r0, r6                   ; 020BC3C4 0600a0e1
	bl       CanvasUpload             ; 020BC3C8 b533ffeb
	ldr      r0, [sl, #0x8c]          ; 020BC3CC 8c009ae5
	; ptr 0x0215AAA0
	ldr      r2, [pc, #0x178]         ; 020BC3D0 78219fe5
	ldr      r6, [r0, #0xc]           ; 020BC3D4 0c6090e5
	mov      r1, r4                   ; 020BC3D8 0410a0e1
	str      r5, [sp]                 ; 020BC3DC 00508de5
	str      r2, [sp, #4]             ; 020BC3E0 04208de5
	mov      r0, r6                   ; 020BC3E4 0600a0e1
	mov      r2, r4                   ; 020BC3E8 0420a0e1
	mov      r3, r4                   ; 020BC3EC 0430a0e1
	bl       CanvasDrawText           ; 020BC3F0 a133ffeb
	mov      r0, r6                   ; 020BC3F4 0600a0e1
	bl       CanvasUpload             ; 020BC3F8 a933ffeb
	add      sp, sp, #0x24            ; 020BC3FC 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BC400 f08fbde8
.loc_020BC404:
	bl       ItemGetRecord            ; 020BC404 36c1ffeb
	mov      r7, r0                   ; 020BC408 0070a0e1
	ldrsh    r0, [r7, #4]             ; 020BC40C f400d7e1
	bl       MsgGetStringBank7        ; 020BC410 172801eb
	ldr      r2, [sl, #0x8c]          ; 020BC414 8c209ae5
	mov      r4, r0                   ; 020BC418 0040a0e1
	ldrsh    r1, [r7, #6]             ; 020BC41C f610d7e1
	ldr      r0, [r2, #0x18c]         ; 020BC420 8c0192e5
	bl       Format_0210659C          ; 020BC424 5c2801eb
	ldr      r1, [sl, #0x8c]          ; 020BC428 8c109ae5
	ldr      r8, [r1, #0x224]         ; 020BC42C 248291e5
	mov      r1, r8                   ; 020BC430 0810a0e1
	add      r2, r8, #0x40            ; 020BC434 402088e2
	bl       Sub_02090718             ; 020BC438 b650ffeb
	mov      r6, #0                   ; 020BC43C 0060a0e3
	ldr      r0, [sl, #0x8c]          ; 020BC440 8c009ae5
	mov      r1, r6                   ; 020BC444 0610a0e1
	ldr      sb, [r0, #0x14]          ; 020BC448 149090e5
	mov      r2, r6                   ; 020BC44C 0620a0e1
	str      r5, [sp]                 ; 020BC450 00508de5
	mov      r0, sb                   ; 020BC454 0900a0e1
	mov      r3, r6                   ; 020BC458 0630a0e1
	str      r4, [sp, #4]             ; 020BC45C 04408de5
	bl       CanvasDrawText           ; 020BC460 8533ffeb
	mov      r0, sb                   ; 020BC464 0900a0e1
	bl       CanvasUpload             ; 020BC468 8d33ffeb
	ldr      r0, [sl, #0x8c]          ; 020BC46C 8c009ae5
	mov      r1, r6                   ; 020BC470 0610a0e1
	ldr      r4, [r0, #8]             ; 020BC474 084090e5
	mov      r2, r6                   ; 020BC478 0620a0e1
	stm      sp, {r5, r8}             ; 020BC47C 20018de8
	mov      r0, r4                   ; 020BC480 0400a0e1
	mov      r3, r6                   ; 020BC484 0630a0e1
	bl       CanvasDrawText           ; 020BC488 7b33ffeb
	mov      r0, r4                   ; 020BC48C 0400a0e1
	bl       CanvasUpload             ; 020BC490 8333ffeb
	ldr      r2, [sl, #0x8c]          ; 020BC494 8c209ae5
	add      r0, r8, #0x40            ; 020BC498 400088e2
	ldr      r4, [r2, #0xc]           ; 020BC49C 0c4092e5
	mov      r1, r6                   ; 020BC4A0 0610a0e1
	str      r5, [sp]                 ; 020BC4A4 00508de5
	str      r0, [sp, #4]             ; 020BC4A8 04008de5
	mov      r2, r6                   ; 020BC4AC 0620a0e1
	mov      r0, r4                   ; 020BC4B0 0400a0e1
	mov      r3, r6                   ; 020BC4B4 0630a0e1
	bl       CanvasDrawText           ; 020BC4B8 6f33ffeb
	mov      r0, r4                   ; 020BC4BC 0400a0e1
	bl       CanvasUpload             ; 020BC4C0 7733ffeb
	mov      r4, #2                   ; 020BC4C4 0240a0e3
.loc_020BC4C8:
	ldr      r0, [sl, #0x8c]          ; 020BC4C8 8c009ae5
	mov      r1, r4                   ; 020BC4CC 0410a0e1
	add      r0, r0, r6, lsl #2       ; 020BC4D0 060180e0
	ldr      r0, [r0, #0x34]          ; 020BC4D4 340090e5
	bl       ObjFlagsClear            ; 020BC4D8 f322ffeb
	add      r0, r6, #1               ; 020BC4DC 010086e2
	lsl      r0, r0, #0x10            ; 020BC4E0 0008a0e1
	asr      r6, r0, #0x10            ; 020BC4E4 4068a0e1
	cmp      r6, #2                   ; 020BC4E8 020056e3
	blt      .loc_020BC4C8            ; 020BC4EC f5ffffba
	ldr      r0, [r7, #0xc]           ; 020BC4F0 0c0097e5
	ldrsh    r0, [r0]                 ; 020BC4F4 f000d0e1
	bl       Sub_020C8200             ; 020BC4F8 402f00eb
	mov      r1, r0                   ; 020BC4FC 0010a0e1
	cmn      r1, #1                   ; 020BC500 010071e3
	beq      .loc_020BC514            ; 020BC504 0200000a
	ldr      r0, [sl, #0x8c]          ; 020BC508 8c009ae5
	ldr      r0, [r0, #0x34]          ; 020BC50C 340090e5
	bl       ObjSetAnim               ; 020BC510 7a22ffeb
.loc_020BC514:
	ldrsb    r1, [r7, #2]             ; 020BC514 d210d7e1
	add      r2, sp, #8               ; 020BC518 08208de2
	mov      r0, #7                   ; 020BC51C 0700a0e3
	bl       Sub_020C6E30             ; 020BC520 422a00eb
	ldr      r0, [sl, #0x8c]          ; 020BC524 8c009ae5
	ldrh     r1, [sp, #0x20]          ; 020BC528 b012dde1
	ldr      r0, [r0, #0x38]          ; 020BC52C 380090e5
	bl       ObjSetAnim               ; 020BC530 7222ffeb
	add      sp, sp, #0x24            ; 020BC534 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BC538 f08fbde8
	.word    0x0215AA8C          ; 020BC53C
	.word    0x0215AA90          ; 020BC540
	.word    0x0215AA94          ; 020BC544
	.word    0x0215AA98          ; 020BC548
	.word    0x0215AA9C          ; 020BC54C
	.word    0x0215AAA0          ; 020BC550


MenuDigimonEntriesStart::
; Uses multiply instructions
; Contains a loop
; arm at 0x020BC554, 0x3DC bytes
; calls: MenuSub_020C880C, MenuSub_020CA15C, UiBackgroundLoad, MenuSub_020CA1B8, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA1A8, CanvasCreateFromTemplate ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020BC554 f0472de9
	sub      sp, sp, #8               ; 020BC558 08d04de2
	mov      r4, r0                   ; 020BC55C 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020BC560 8c0094e5
	mov      r7, #0                   ; 020BC564 0070a0e3
	str      r7, [r0, #0x1d4]         ; 020BC568 d47180e5
	ldr      r0, [r4, #0x8c]          ; 020BC56C 8c0094e5
	add      r0, r0, #0x200           ; 020BC570 020c80e2
	strh     r7, [r0, #0x1c]          ; 020BC574 bc71c0e1
	ldr      r0, [r4, #0x8c]          ; 020BC578 8c0094e5
	add      r0, r0, #0x200           ; 020BC57C 020c80e2
	strh     r7, [r0, #0x1e]          ; 020BC580 be71c0e1
	ldr      r1, [r4, #0x8c]          ; 020BC584 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020BC588 d40191e5
	orr      r0, r0, #4               ; 020BC58C 040080e3
	str      r0, [r1, #0x1d4]         ; 020BC590 d40181e5
	ldr      r1, [r4, #0x4c]          ; 020BC594 4c1094e5
	ldr      r0, [r4, #0x8c]          ; 020BC598 8c0094e5
	ldrsh    r1, [r1]                 ; 020BC59C f010d1e1
	add      r0, r0, #0x100           ; 020BC5A0 010c80e2
	strh     r1, [r0, #0xea]          ; 020BC5A4 ba1ec0e1
	ldr      r0, [r4, #0x40]          ; 020BC5A8 400094e5
	ldrh     r0, [r0]                 ; 020BC5AC b000d0e1
	tst      r0, #0x100               ; 020BC5B0 010c10e3
	beq      .loc_020BC5D4            ; 020BC5B4 0600000a
	ldr      r1, [r4, #0x8c]          ; 020BC5B8 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020BC5BC d40191e5
	orr      r0, r0, #0x100           ; 020BC5C0 010c80e3
.loc_020BC5C4:
	str      r0, [r1, #0x1d4]         ; 020BC5C4 d40181e5
	ldr      r0, [r4, #0x8c]          ; 020BC5C8 8c0094e5
	str      r7, [r0, #0x1cc]         ; 020BC5CC cc7180e5
	b        .loc_020BC664            ; 020BC5D0 230000ea
.loc_020BC5D4:
	tst      r0, #4                   ; 020BC5D4 040010e3
	beq      .loc_020BC5EC            ; 020BC5D8 0300000a
	ldr      r1, [r4, #0x8c]          ; 020BC5DC 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020BC5E0 d40191e5
	orr      r0, r0, #0x300           ; 020BC5E4 030c80e3
	b        .loc_020BC5C4            ; 020BC5E8 f5ffffea
.loc_020BC5EC:
	tst      r0, #0x10                ; 020BC5EC 100010e3
	beq      .loc_020BC604            ; 020BC5F0 0300000a
	ldr      r1, [r4, #0x8c]          ; 020BC5F4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020BC5F8 d40191e5
	orr      r0, r0, #0x10000         ; 020BC5FC 010880e3
	b        .loc_020BC618            ; 020BC600 040000ea
.loc_020BC604:
	tst      r0, #0x20                ; 020BC604 200010e3
	beq      .loc_020BC64C            ; 020BC608 0f00000a
	ldr      r1, [r4, #0x8c]          ; 020BC60C 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020BC610 d40191e5
	orr      r0, r0, #0x30000         ; 020BC614 030880e3
.loc_020BC618:
	str      r0, [r1, #0x1d4]         ; 020BC618 d40181e5
	ldr      r1, [r4, #0x5c]          ; 020BC61C 5c1094e5
	ldr      r0, [r4, #0x8c]          ; 020BC620 8c0094e5
	str      r1, [r0, #0x1cc]         ; 020BC624 cc1180e5
	ldr      r0, [r4, #0x8c]          ; 020BC628 8c0094e5
	ldr      r0, [r0, #0x1cc]         ; 020BC62C cc0190e5
	bl       MenuSub_020C880C         ; 020BC630 753000eb
	cmp      r0, #1                   ; 020BC634 010050e3
	ldreq    r1, [r4, #0x8c]          ; 020BC638 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020BC63C d4019105
	orreq    r0, r0, #0x40000         ; 020BC640 01078003
	streq    r0, [r1, #0x1d4]         ; 020BC644 d4018105
	b        .loc_020BC664            ; 020BC648 050000ea
.loc_020BC64C:
	ldr      r1, [r4, #0x44]          ; 020BC64C 441094e5
	ldr      r0, [r4, #0x8c]          ; 020BC650 8c0094e5
	ldrsh    r1, [r1]                 ; 020BC654 f010d1e1
	add      r1, r4, r1, lsl #2       ; 020BC658 011184e0
	ldr      r1, [r1, #0x74]          ; 020BC65C 741091e5
	str      r1, [r0, #0x1cc]         ; 020BC660 cc1180e5
.loc_020BC664:
	mov      r0, r7                   ; 020BC664 0700a0e1
	bl       MenuSub_020CA15C         ; 020BC668 bb3600eb
	mov      r5, #1                   ; 020BC66C 0150a0e3
	mov      r1, r0                   ; 020BC670 0010a0e1
	mov      r0, r4                   ; 020BC674 0400a0e1
	mov      r2, r5                   ; 020BC678 0520a0e1
	bl       UiBackgroundLoad         ; 020BC67C f32d00eb
	mov      r0, r7                   ; 020BC680 0700a0e1
	bl       MenuSub_020CA1B8         ; 020BC684 cb3600eb
	sub      r1, r5, #2               ; 020BC688 021045e2
	str      r1, [sp]                 ; 020BC68C 00108de5
	str      r1, [sp, #4]             ; 020BC690 04108de5
	ldr      r1, [r4, #0x20]          ; 020BC694 201094e5
	ldr      r2, [r4, #0x24]          ; 020BC698 242094e5
	ldr      r3, [r4, #0x28]          ; 020BC69C 283094e5
	lsl      r1, r1, #0x10            ; 020BC6A0 0118a0e1
	lsl      r2, r2, #0x10            ; 020BC6A4 0228a0e1
	lsl      r3, r3, #0x10            ; 020BC6A8 0338a0e1
	asr      r1, r1, #0x10            ; 020BC6AC 4118a0e1
	asr      r2, r2, #0x10            ; 020BC6B0 4228a0e1
	asr      r3, r3, #0x10            ; 020BC6B4 4338a0e1
	bl       ResourceLoadFromTemplate ; 020BC6B8 5beeffeb
	ldr      r0, [r4, #0x8c]          ; 020BC6BC 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020BC6C0 d40190e5
	tst      r0, #0x100               ; 020BC6C4 010c10e3
	bne      .loc_020BC6D4            ; 020BC6C8 0100001a
	tst      r0, #0x10000             ; 020BC6CC 010810e3
	beq      .loc_020BC6D8            ; 020BC6D0 0000000a
.loc_020BC6D4:
	mov      r5, #2                   ; 020BC6D4 0250a0e3
.loc_020BC6D8:
	tst      r0, #0x20000             ; 020BC6D8 020810e3
	movne    r5, #3                   ; 020BC6DC 0350a013
	tst      r0, #0x40000             ; 020BC6E0 010710e3
	movne    r5, #4                   ; 020BC6E4 0450a013
	mov      r0, r5                   ; 020BC6E8 0500a0e1
	bl       MenuSub_020CA1B8         ; 020BC6EC b13600eb
	mvn      r1, #0                   ; 020BC6F0 0010e0e3
	str      r1, [sp]                 ; 020BC6F4 00108de5
	str      r1, [sp, #4]             ; 020BC6F8 04108de5
	ldr      r1, [r4, #0x20]          ; 020BC6FC 201094e5
	ldr      r2, [r4, #0x24]          ; 020BC700 242094e5
	ldr      r3, [r4, #0x28]          ; 020BC704 283094e5
	lsl      r1, r1, #0x10            ; 020BC708 0118a0e1
	lsl      r2, r2, #0x10            ; 020BC70C 0228a0e1
	lsl      r3, r3, #0x10            ; 020BC710 0338a0e1
	asr      r1, r1, #0x10            ; 020BC714 4118a0e1
	asr      r2, r2, #0x10            ; 020BC718 4228a0e1
	asr      r3, r3, #0x10            ; 020BC71C 4338a0e1
	bl       ResourceLoadFromTemplate ; 020BC720 41eeffeb
	mov      r0, r7                   ; 020BC724 0700a0e1
	bl       ResourceRefAcquire       ; 020BC728 7f31ffeb
	mov      r0, r7                   ; 020BC72C 0700a0e1
	bl       MenuSub_020CA1A8         ; 020BC730 9c3600eb
	mov      r1, r0                   ; 020BC734 0010a0e1
	ldr      r0, [r4, #0x28]          ; 020BC738 280094e5
	lsl      r0, r0, #0x10            ; 020BC73C 0008a0e1
	asr      r0, r0, #0x10            ; 020BC740 4008a0e1
	str      r0, [sp]                 ; 020BC744 00008de5
	ldr      r3, [r4, #0x24]          ; 020BC748 243094e5
	ldr      r0, [r4, #0x8c]          ; 020BC74C 8c0094e5
	ldr      r2, [r4, #0x20]          ; 020BC750 202094e5
	sub      r3, r3, #1               ; 020BC754 013043e2
	lsl      r2, r2, #0x10            ; 020BC758 0228a0e1
	lsl      r3, r3, #0x10            ; 020BC75C 0338a0e1
	ldr      r0, [r0]                 ; 020BC760 000090e5
	asr      r2, r2, #0x10            ; 020BC764 4228a0e1
	asr      r3, r3, #0x10            ; 020BC768 4338a0e1
	bl       CanvasCreateFromTemplate ; 020BC76C ebeeffeb
	ldr      r0, [r4, #0x8c]          ; 020BC770 8c0094e5
	ldr      r0, [r0]                 ; 020BC774 000090e5
	bl       CanvasClear              ; 020BC778 d432ffeb
	mov      r6, #1                   ; 020BC77C 0160a0e3
	mov      r0, r6                   ; 020BC780 0600a0e1
	bl       MenuSub_020CA1A8         ; 020BC784 873600eb
	mov      r1, r0                   ; 020BC788 0010a0e1
	ldr      r0, [r4, #0x28]          ; 020BC78C 280094e5
	lsl      r0, r0, #0x10            ; 020BC790 0008a0e1
	asr      r0, r0, #0x10            ; 020BC794 4008a0e1
	str      r0, [sp]                 ; 020BC798 00008de5
	ldr      r3, [r4, #0x24]          ; 020BC79C 243094e5
	ldr      r0, [r4, #0x8c]          ; 020BC7A0 8c0094e5
	ldr      r2, [r4, #0x20]          ; 020BC7A4 202094e5
	sub      r3, r3, #1               ; 020BC7A8 013043e2
	lsl      r2, r2, #0x10            ; 020BC7AC 0228a0e1
	lsl      r3, r3, #0x10            ; 020BC7B0 0338a0e1
	ldr      r0, [r0, #4]             ; 020BC7B4 040090e5
	asr      r2, r2, #0x10            ; 020BC7B8 4228a0e1
	asr      r3, r3, #0x10            ; 020BC7BC 4338a0e1
	bl       CanvasCreateFromTemplate ; 020BC7C0 d6eeffeb
	ldr      r0, [r4, #0x8c]          ; 020BC7C4 8c0094e5
	ldr      r0, [r0, #4]             ; 020BC7C8 040090e5
	bl       CanvasClear              ; 020BC7CC bf32ffeb
	mov      r0, r4                   ; 020BC7D0 0400a0e1
	mov      r1, r7                   ; 020BC7D4 0710a0e1
	bl       UiObjSlotsResetOrFree    ; 020BC7D8 db2800eb
	mov      r0, r7                   ; 020BC7DC 0700a0e1
	bl       MenuSub_020CA170         ; 020BC7E0 623600eb
	mov      r5, #2                   ; 020BC7E4 0250a0e3
	mov      r1, r0                   ; 020BC7E8 0010a0e1
	mov      r0, r4                   ; 020BC7EC 0400a0e1
	mov      r2, r5                   ; 020BC7F0 0520a0e1
	bl       UiCreateObjects          ; 020BC7F4 492900eb
	mov      r0, r4                   ; 020BC7F8 0400a0e1
	mov      r1, r6                   ; 020BC7FC 0610a0e1
	bl       UiMsgSlotLoad            ; 020BC800 352e00eb
	ldr      r0, [r4, #0x34]          ; 020BC804 340094e5
	mov      r8, r7                   ; 020BC808 0780a0e1
	mov      sb, #8                   ; 020BC80C 0890a0e3
	cmp      r0, #0xd                 ; 020BC810 0d0050e3
	bne      .loc_020BC850            ; 020BC814 0d00001a
	mov      r0, r4                   ; 020BC818 0400a0e1
	mov      r1, r6                   ; 020BC81C 0610a0e1
	mov      r8, r6                   ; 020BC820 0680a0e1
	bl       MenuSub_020C76A8         ; 020BC824 9f2b00eb
	ldr      r2, [r4, #0x8c]          ; 020BC828 8c2094e5
	mov      r1, r5                   ; 020BC82C 0510a0e1
	add      r2, r2, #0x200           ; 020BC830 022c82e2
	strh     r0, [r2, #0x1c]          ; 020BC834 bc01c2e1
	mov      r0, r4                   ; 020BC838 0400a0e1
	bl       MenuSub_020C76A8         ; 020BC83C 992b00eb
	ldr      r1, [r4, #0x8c]          ; 020BC840 8c1094e5
	mov      sb, r7                   ; 020BC844 0790a0e1
	add      r1, r1, #0x200           ; 020BC848 021c81e2
	strh     r0, [r1, #0x1e]          ; 020BC84C be01c1e1
.loc_020BC850:
	lsl      r0, r8, #1               ; 020BC850 8800a0e1
	bl       MenuSub_020CA180         ; 020BC854 493600eb
	mov      r5, #1                   ; 020BC858 0150a0e3
	mov      r2, r0                   ; 020BC85C 0020a0e1
	mov      r0, r4                   ; 020BC860 0400a0e1
	mov      r1, r5                   ; 020BC864 0510a0e1
	bl       UiMsgSlotGetString       ; 020BC868 352e00eb
	mov      r8, #0                   ; 020BC86C 0080a0e3
	ldr      r1, [r4, #0x8c]          ; 020BC870 8c1094e5
	sub      r6, r5, #2               ; 020BC874 026045e2
	ldr      r5, [r1]                 ; 020BC878 005091e5
	mov      r2, sb                   ; 020BC87C 0920a0e1
	str      r6, [sp]                 ; 020BC880 00608de5
	str      r0, [sp, #4]             ; 020BC884 04008de5
	mov      r0, r5                   ; 020BC888 0500a0e1
	mov      r1, r8                   ; 020BC88C 0810a0e1
	mov      r3, r8                   ; 020BC890 0830a0e1
	bl       CanvasDrawText           ; 020BC894 7832ffeb
	mov      r0, r5                   ; 020BC898 0500a0e1
	bl       CanvasUpload             ; 020BC89C 8032ffeb
	mov      r5, #1                   ; 020BC8A0 0150a0e3
	mov      sb, #0x18                ; 020BC8A4 1890a0e3
.loc_020BC8A8:
	add      r0, r8, #2               ; 020BC8A8 020088e2
	lsl      r0, r0, #1               ; 020BC8AC 8000a0e1
	bl       MenuSub_020CA180         ; 020BC8B0 323600eb
	mov      r2, r0                   ; 020BC8B4 0020a0e1
	mov      r0, r4                   ; 020BC8B8 0400a0e1
	mov      r1, r5                   ; 020BC8BC 0510a0e1
	bl       UiMsgSlotGetString       ; 020BC8C0 1f2e00eb
	ldr      r2, [r4, #0x8c]          ; 020BC8C4 8c2094e5
	mov      r1, r7                   ; 020BC8C8 0710a0e1
	ldr      sl, [r2, #4]             ; 020BC8CC 04a092e5
	mul      r2, r8, sb               ; 020BC8D0 980902e0
	str      r6, [sp]                 ; 020BC8D4 00608de5
	str      r0, [sp, #4]             ; 020BC8D8 04008de5
	mov      r0, sl                   ; 020BC8DC 0a00a0e1
	mov      r3, r7                   ; 020BC8E0 0730a0e1
	bl       CanvasDrawText           ; 020BC8E4 6432ffeb
	mov      r0, sl                   ; 020BC8E8 0a00a0e1
	bl       CanvasUpload             ; 020BC8EC 6c32ffeb
	add      r0, r8, #1               ; 020BC8F0 010088e2
	lsl      r0, r0, #0x10            ; 020BC8F4 0008a0e1
	asr      r8, r0, #0x10            ; 020BC8F8 4088a0e1
	cmp      r8, #5                   ; 020BC8FC 050058e3
	blt      .loc_020BC8A8            ; 020BC900 e8ffffba
	ldr      r0, [r4, #0x34]          ; 020BC904 340094e5
	cmp      r0, #0xd                 ; 020BC908 0d0050e3
	addne    sp, sp, #8               ; 020BC90C 08d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BC910 f087bd18
	mov      r0, r4                   ; 020BC914 0400a0e1
	mov      r1, r7                   ; 020BC918 0710a0e1
	bl       MenuSub_020BCDA0         ; 020BC91C 1f0100eb
	mov      r0, r4                   ; 020BC920 0400a0e1
	bl       MenuSub_020BD014         ; 020BC924 ba0100eb
	add      sp, sp, #8               ; 020BC928 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BC92C f087bde8


MenuDigimonEntriesUpdate::
; General logic (not yet identified)
; arm at 0x020BC930, 0x24 bytes
; calls: TaskGetCurrent, MenuSub_020BCE50, MenuSub_020BC9AC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020BC930 08402de9
	bl       TaskGetCurrent           ; 020BC934 01f2feeb
	ldr      r1, [r0, #0x34]          ; 020BC938 341090e5
	cmp      r1, #0xd                 ; 020BC93C 0d0051e3
	bne      .loc_020BC94C            ; 020BC940 0100001a
	bl       MenuSub_020BCE50         ; 020BC944 410100eb
	pop      {r3, pc}                 ; 020BC948 0880bde8
.loc_020BC94C:
	bl       MenuSub_020BC9AC         ; 020BC94C 160000eb
	pop      {r3, pc}                 ; 020BC950 0880bde8


MenuDigimonEntriesEnd::
; General logic (not yet identified)
; arm at 0x020BC954, 0x58 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BC954 38402de9
	bl       TaskGetCurrent           ; 020BC958 f8f1feeb
	mov      r5, r0                   ; 020BC95C 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020BC960 8c0095e5
	ldr      r0, [r0]                 ; 020BC964 000090e5
	bl       CanvasFree               ; 020BC968 66eeffeb
	ldr      r0, [r5, #0x8c]          ; 020BC96C 8c0095e5
	ldr      r0, [r0, #4]             ; 020BC970 040090e5
	bl       CanvasFree               ; 020BC974 63eeffeb
	mov      r0, #0                   ; 020BC978 0000a0e3
	bl       ResourceRefRelease       ; 020BC97C 0831ffeb
	mov      r4, #1                   ; 020BC980 0140a0e3
	mov      r0, r5                   ; 020BC984 0500a0e1
	mov      r1, r4                   ; 020BC988 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020BC98C 6e2800eb
	mov      r0, r5                   ; 020BC990 0500a0e1
	mov      r1, r4                   ; 020BC994 0410a0e1
	bl       UiBackgroundFree         ; 020BC998 572d00eb
	mov      r0, r5                   ; 020BC99C 0500a0e1
	mov      r1, r4                   ; 020BC9A0 0410a0e1
	bl       UiMsgSlotFree            ; 020BC9A4 e02d00eb
	pop      {r3, r4, r5, pc}         ; 020BC9A8 3880bde8


MenuSub_020BC9AC::
; Uses multiply instructions
; Contains a loop
; arm at 0x020BC9AC, 0x3F4 bytes
; calls: PadGetPressed, PadGetRepeat, MenuSub_020CA1CC, TouchFindRectSmall, MenuSub_020BCDA0, SoundEffectPlay, MenuSub_020B8F60, UiFadeIn ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020BC9AC f0412de9
	sub      sp, sp, #8               ; 020BC9B0 08d04de2
	mov      r6, r0                   ; 020BC9B4 0060a0e1
	ldr      r1, [r6, #0x8c]          ; 020BC9B8 8c1096e5
	mov      r4, #0                   ; 020BC9BC 0040a0e3
	ldr      r0, [r1, #0x1d4]         ; 020BC9C0 d40191e5
	tst      r0, #0x10000000          ; 020BC9C4 010210e3
	addne    sp, sp, #8               ; 020BC9C8 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020BC9CC f081bd18
	add      r0, r1, #0x100           ; 020BC9D0 010c81e2
	ldrsh    r0, [r0, #0xea]          ; 020BC9D4 fa0ed0e1
	strh     r0, [sp]                 ; 020BC9D8 b000cde1
	bl       PadGetPressed            ; 020BC9DC 77f6feeb
	mov      r5, r0                   ; 020BC9E0 0050a0e1
	bl       PadGetRepeat             ; 020BC9E4 81f6feeb
	mov      r8, r0                   ; 020BC9E8 0080a0e1
	mov      r0, r4                   ; 020BC9EC 0400a0e1
	bl       MenuSub_020CA1CC         ; 020BC9F0 f53500eb
	mov      r7, #6                   ; 020BC9F4 0670a0e3
	mov      r1, r0                   ; 020BC9F8 0010a0e1
	mov      r0, r4                   ; 020BC9FC 0400a0e1
	mov      r2, r7                   ; 020BCA00 0720a0e1
	bl       TouchFindRectSmall       ; 020BCA04 85f0ffeb
	mov      r0, r4                   ; 020BCA08 0400a0e1
	bl       MenuSub_020CA1CC         ; 020BCA0C ee3500eb
	mov      r1, r0                   ; 020BCA10 0010a0e1
	mov      r2, r7                   ; 020BCA14 0720a0e1
	mov      r0, #1                   ; 020BCA18 0100a0e3
	bl       TouchFindRectSmall       ; 020BCA1C 7ff0ffeb
	ldr      r2, [r6, #0x8c]          ; 020BCA20 8c2096e5
	ldr      r1, [r2, #0x1d4]         ; 020BCA24 d41192e5
	tst      r1, #2                   ; 020BCA28 020011e3
	bne      .loc_020BCC4C            ; 020BCA2C 8600001a
	tst      r8, #0x40                ; 020BCA30 400018e3
	beq      .loc_020BCA60            ; 020BCA34 0900000a
	add      r1, r2, #0x100           ; 020BCA38 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020BCA3C fa2ed1e1
	sub      r2, r2, #1               ; 020BCA40 012042e2
	strh     r2, [r1, #0xea]          ; 020BCA44 ba2ec1e1
	ldr      r1, [r6, #0x8c]          ; 020BCA48 8c1096e5
	add      r1, r1, #0x100           ; 020BCA4C 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020BCA50 fa2ed1e1
	cmp      r2, #0                   ; 020BCA54 000052e3
	strhle   r4, [r1, #0xea]          ; 020BCA58 ba4ec1d1
	b        .loc_020BCA90            ; 020BCA5C 0b0000ea
.loc_020BCA60:
	tst      r8, #0x80                ; 020BCA60 800018e3
	beq      .loc_020BCA90            ; 020BCA64 0900000a
	add      r1, r2, #0x100           ; 020BCA68 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020BCA6C fa2ed1e1
	add      r2, r2, #1               ; 020BCA70 012082e2
	strh     r2, [r1, #0xea]          ; 020BCA74 ba2ec1e1
	ldr      r1, [r6, #0x8c]          ; 020BCA78 8c1096e5
	add      r1, r1, #0x100           ; 020BCA7C 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020BCA80 fa2ed1e1
	cmp      r2, #4                   ; 020BCA84 040052e3
	movge    r2, #4                   ; 020BCA88 0420a0a3
	strhge   r2, [r1, #0xea]          ; 020BCA8C ba2ec1a1
.loc_020BCA90:
	cmp      r0, #0                   ; 020BCA90 000050e3
	mov      r3, #0                   ; 020BCA94 0030a0e3
	blt      .loc_020BCAC8            ; 020BCA98 0a0000ba
	cmp      r0, #4                   ; 020BCA9C 040050e3
	bgt      .loc_020BCAC8            ; 020BCAA0 080000ca
	ldr      r1, [r6, #0x8c]          ; 020BCAA4 8c1096e5
	ldrsh    r2, [sp]                 ; 020BCAA8 f020dde1
	add      r1, r1, #0x100           ; 020BCAAC 011c81e2
	strh     r0, [r1, #0xea]          ; 020BCAB0 ba0ec1e1
	ldr      r1, [r6, #0x8c]          ; 020BCAB4 8c1096e5
	add      r1, r1, #0x100           ; 020BCAB8 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020BCABC fa1ed1e1
	cmp      r2, r1                   ; 020BCAC0 010052e1
	moveq    r3, #1                   ; 020BCAC4 0130a003
.loc_020BCAC8:
	tst      r5, #1                   ; 020BCAC8 010015e3
	bne      .loc_020BCAD8            ; 020BCACC 0100001a
	cmp      r3, #1                   ; 020BCAD0 010053e3
	bne      .loc_020BCB70            ; 020BCAD4 2500001a
.loc_020BCAD8:
	ldr      r2, [r6, #0x8c]          ; 020BCAD8 8c2096e5
	mov      r1, #0                   ; 020BCADC 0010a0e3
	ldr      r0, [r2, #0x1d4]         ; 020BCAE0 d40192e5
	tst      r0, #0x40000             ; 020BCAE4 010710e3
	beq      .loc_020BCB00            ; 020BCAE8 0400000a
	add      r0, r2, #0x100           ; 020BCAEC 010c82e2
	ldrsh    r0, [r0, #0xea]          ; 020BCAF0 fa0ed0e1
	cmp      r0, #0                   ; 020BCAF4 000050e3
	subne    r1, r1, #1               ; 020BCAF8 01104112
	b        .loc_020BCB40            ; 020BCAFC 0f0000ea
.loc_020BCB00:
	tst      r0, #0x20000             ; 020BCB00 020810e3
	beq      .loc_020BCB1C            ; 020BCB04 0400000a
	add      r0, r2, #0x100           ; 020BCB08 010c82e2
	ldrsh    r0, [r0, #0xea]          ; 020BCB0C fa0ed0e1
	cmp      r0, #2                   ; 020BCB10 020050e3
	subeq    r1, r1, #1               ; 020BCB14 01104102
	b        .loc_020BCB40            ; 020BCB18 080000ea
.loc_020BCB1C:
	tst      r0, #0x100               ; 020BCB1C 010c10e3
	bne      .loc_020BCB2C            ; 020BCB20 0100001a
	tst      r0, #0x10000             ; 020BCB24 010810e3
	beq      .loc_020BCB40            ; 020BCB28 0400000a
.loc_020BCB2C:
	add      r0, r2, #0x100           ; 020BCB2C 010c82e2
	ldrsh    r0, [r0, #0xea]          ; 020BCB30 fa0ed0e1
	cmp      r0, #2                   ; 020BCB34 020050e3
	cmpne    r0, #4                   ; 020BCB38 04005013
	mvneq    r1, #0                   ; 020BCB3C 0010e003
.loc_020BCB40:
	cmp      r1, #0                   ; 020BCB40 000051e3
	bne      .loc_020BCB64            ; 020BCB44 0600001a
	mov      r4, #1                   ; 020BCB48 0140a0e3
	mov      r0, r6                   ; 020BCB4C 0600a0e1
	mov      r1, r4                   ; 020BCB50 0410a0e1
	bl       MenuSub_020BCDA0         ; 020BCB54 910000eb
	mov      r0, r4                   ; 020BCB58 0400a0e1
.loc_020BCB5C:
	bl       SoundEffectPlay          ; 020BCB5C 9c3dffeb
	b        .loc_020BCCF8            ; 020BCB60 640000ea
.loc_020BCB64:
	mov      r0, #3                   ; 020BCB64 0300a0e3
	bl       MenuSub_020B8F60         ; 020BCB68 fcf0ffeb
	b        .loc_020BCCF8            ; 020BCB6C 610000ea
.loc_020BCB70:
	tst      r5, #2                   ; 020BCB70 020015e3
	bne      .loc_020BCB80            ; 020BCB74 0100001a
	cmp      r0, #5                   ; 020BCB78 050050e3
	bne      .loc_020BCCF8            ; 020BCB7C 5d00001a
.loc_020BCB80:
	ldr      r0, [r6, #0x8c]          ; 020BCB80 8c0096e5
	ldr      r0, [r0, #0x1d4]         ; 020BCB84 d40190e5
	tst      r0, #0x100               ; 020BCB88 010c10e3
	beq      .loc_020BCC00            ; 020BCB8C 1b00000a
	tst      r0, #0x200               ; 020BCB90 020c10e3
	beq      .loc_020BCBC4            ; 020BCB94 0a00000a
	bl       UiFadeIn                 ; 020BCB98 e32d00eb
	ldr      r0, [r6, #0x8c]          ; 020BCB9C 8c0096e5
	mvn      r1, #0                   ; 020BCBA0 0010e0e3
	str      r1, [r0, #0x1d8]         ; 020BCBA4 d81180e5
	ldr      r0, [r6, #0x40]          ; 020BCBA8 400096e5
	ldrh     r0, [r0]                 ; 020BCBAC b000d0e1
	tst      r0, #8                   ; 020BCBB0 080010e3
	bne      .loc_020BCBD4            ; 020BCBB4 0600001a
	mov      r0, #4                   ; 020BCBB8 0400a0e3
	bl       MusicStop                ; 020BCBBC 433dffeb
	b        .loc_020BCBD4            ; 020BCBC0 030000ea
.loc_020BCBC4:
	bl       UiFadeOut                ; 020BCBC4 d22d00eb
	ldr      r0, [r6, #0x8c]          ; 020BCBC8 8c0096e5
	mov      r1, #0x3b                ; 020BCBCC 3b10a0e3
	str      r1, [r0, #0x1d8]         ; 020BCBD0 d81180e5
.loc_020BCBD4:
	ldr      r0, [r6, #0x1c]          ; 020BCBD4 1c0096e5
	mov      r1, #2                   ; 020BCBD8 0210a0e3
	lsl      r0, r0, #0x10            ; 020BCBDC 0008a0e1
	asr      r0, r0, #0x10            ; 020BCBE0 4008a0e1
	bl       MenuSub_020C7F3C         ; 020BCBE4 d42c00eb
	ldr      r0, [r6, #0x1c]          ; 020BCBE8 1c0096e5
	mov      r1, #3                   ; 020BCBEC 0310a0e3
	lsl      r0, r0, #0x10            ; 020BCBF0 0008a0e1
	asr      r0, r0, #0x10            ; 020BCBF4 4008a0e1
	bl       MenuSub_020C7F3C         ; 020BCBF8 cf2c00eb
	b        .loc_020BCC44            ; 020BCBFC 100000ea
.loc_020BCC00:
	tst      r0, #0x10000             ; 020BCC00 010810e3
	beq      .loc_020BCC34            ; 020BCC04 0a00000a
	bl       UiFadeIn                 ; 020BCC08 c72d00eb
	ldr      r0, [r6, #0x8c]          ; 020BCC0C 8c0096e5
	mvn      r1, #0                   ; 020BCC10 0010e0e3
	str      r1, [r0, #0x1d8]         ; 020BCC14 d81180e5
	ldr      r0, [r6, #0x40]          ; 020BCC18 400096e5
	ldrh     r0, [r0]                 ; 020BCC1C b000d0e1
	tst      r0, #8                   ; 020BCC20 080010e3
	bne      .loc_020BCC44            ; 020BCC24 0600001a
	mov      r0, #4                   ; 020BCC28 0400a0e3
	bl       MusicStop                ; 020BCC2C 273dffeb
	b        .loc_020BCC44            ; 020BCC30 030000ea
.loc_020BCC34:
	bl       UiFadeOut                ; 020BCC34 b62d00eb
	ldr      r0, [r6, #0x8c]          ; 020BCC38 8c0096e5
	mov      r1, #1                   ; 020BCC3C 0110a0e3
	str      r1, [r0, #0x1d8]         ; 020BCC40 d81180e5
.loc_020BCC44:
	mov      r0, #2                   ; 020BCC44 0200a0e3
	b        .loc_020BCB5C            ; 020BCC48 c3ffffea
.loc_020BCC4C:
	mov      r4, #2                   ; 020BCC4C 0240a0e3
	mov      r0, r6                   ; 020BCC50 0600a0e1
	mov      r1, r4                   ; 020BCC54 0410a0e1
	bl       MenuSub_020BCDA0         ; 020BCC58 500000eb
	cmp      r0, #1                   ; 020BCC5C 010050e3
	bne      .loc_020BCCF8            ; 020BCC60 2400001a
	ldr      r0, [r6, #0x8c]          ; 020BCC64 8c0096e5
	add      r0, r0, #0x100           ; 020BCC68 010c80e2
	ldrsh    r0, [r0, #0xea]          ; 020BCC6C fa0ed0e1
	cmp      r0, #0                   ; 020BCC70 000050e3
	bne      .loc_020BCC88            ; 020BCC74 0300001a
	bl       UiFadeOut                ; 020BCC78 a52d00eb
	ldr      r0, [r6, #0x8c]          ; 020BCC7C 8c0096e5
	mov      r1, #7                   ; 020BCC80 0710a0e3
	b        .loc_020BCCF4            ; 020BCC84 1a0000ea
.loc_020BCC88:
	cmp      r0, #1                   ; 020BCC88 010050e3
	bne      .loc_020BCCA0            ; 020BCC8C 0300001a
	bl       UiFadeOut                ; 020BCC90 9f2d00eb
	ldr      r0, [r6, #0x8c]          ; 020BCC94 8c0096e5
	mov      r1, #9                   ; 020BCC98 0910a0e3
	b        .loc_020BCCF4            ; 020BCC9C 140000ea
.loc_020BCCA0:
	cmp      r0, #2                   ; 020BCCA0 020050e3
	bne      .loc_020BCCB8            ; 020BCCA4 0300001a
	bl       UiFadeOut                ; 020BCCA8 992d00eb
	ldr      r0, [r6, #0x8c]          ; 020BCCAC 8c0096e5
	mov      r1, #0xd                 ; 020BCCB0 0d10a0e3
	b        .loc_020BCCF4            ; 020BCCB4 0e0000ea
.loc_020BCCB8:
	cmp      r0, #3                   ; 020BCCB8 030050e3
	bne      .loc_020BCCD0            ; 020BCCBC 0300001a
	bl       UiFadeOut                ; 020BCCC0 932d00eb
	ldr      r0, [r6, #0x8c]          ; 020BCCC4 8c0096e5
	mov      r1, #0x13                ; 020BCCC8 1310a0e3
	b        .loc_020BCCF4            ; 020BCCCC 080000ea
.loc_020BCCD0:
	cmp      r0, #4                   ; 020BCCD0 040050e3
	bne      .loc_020BCCF8            ; 020BCCD4 0700001a
	bl       UiFadeIn                 ; 020BCCD8 932d00eb
	ldr      r2, [r6, #0x40]          ; 020BCCDC 402096e5
	sub      r1, r4, #3               ; 020BCCE0 031044e2
	ldrh     r0, [r2]                 ; 020BCCE4 b000d2e1
	orr      r0, r0, #0x4000          ; 020BCCE8 010980e3
	strh     r0, [r2]                 ; 020BCCEC b000c2e1
	ldr      r0, [r6, #0x8c]          ; 020BCCF0 8c0096e5
.loc_020BCCF4:
	str      r1, [r0, #0x1d8]         ; 020BCCF4 d81180e5
.loc_020BCCF8:
	ldr      r2, [r6, #0x8c]          ; 020BCCF8 8c2096e5
	ldrsh    r1, [sp]                 ; 020BCCFC f010dde1
	add      r0, r2, #0x100           ; 020BCD00 010c82e2
	ldrsh    r0, [r0, #0xea]          ; 020BCD04 fa0ed0e1
	cmp      r1, r0                   ; 020BCD08 000051e1
	bne      .loc_020BCD20            ; 020BCD0C 0300001a
	ldr      r0, [r2, #0x1d4]         ; 020BCD10 d40192e5
	tst      r0, #4                   ; 020BCD14 040010e3
	addeq    sp, sp, #8               ; 020BCD18 08d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020BCD1C f081bd08
.loc_020BCD20:
	mov      r5, #0                   ; 020BCD20 0050a0e3
	add      r4, sp, #0               ; 020BCD24 00408de2
.loc_020BCD28:
	mov      r0, r5                   ; 020BCD28 0500a0e1
	bl       MenuSub_020CA194         ; 020BCD2C 183500eb
	add      r1, r5, #1               ; 020BCD30 011085e2
	lsl      r2, r5, #1               ; 020BCD34 8520a0e1
	lsl      r1, r1, #0x10            ; 020BCD38 0118a0e1
	asr      r5, r1, #0x10            ; 020BCD3C 4158a0e1
	strh     r0, [r4, r2]             ; 020BCD40 b20084e1
	cmp      r5, #4                   ; 020BCD44 040055e3
	blt      .loc_020BCD28            ; 020BCD48 f6ffffba
	ldr      r5, [r6, #0x8c]          ; 020BCD4C 8c5096e5
	ldrsh    r4, [sp, #2]             ; 020BCD50 f240dde1
	add      r0, r5, #0x100           ; 020BCD54 010c85e2
	ldrsh    r3, [r0, #0xea]          ; 020BCD58 fa3ed0e1
	ldrsh    r2, [sp, #6]             ; 020BCD5C f620dde1
	ldrsh    r1, [sp]                 ; 020BCD60 f010dde1
	ldr      r0, [r5, #0x28]          ; 020BCD64 280095e5
	smlabb   r2, r3, r2, r4           ; 020BCD68 834202e1
	bl       ObjSetPosition           ; 020BCD6C 3c20ffeb
	ldr      r0, [r6, #0x8c]          ; 020BCD70 8c0096e5
	ldr      r0, [r0, #0x1d4]         ; 020BCD74 d40190e5
	tst      r0, #4                   ; 020BCD78 040010e3
	bne      .loc_020BCD88            ; 020BCD7C 0100001a
	mov      r0, #0                   ; 020BCD80 0000a0e3
	bl       SoundEffectPlay          ; 020BCD84 123dffeb
.loc_020BCD88:
	ldr      r1, [r6, #0x8c]          ; 020BCD88 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020BCD8C d40191e5
	bic      r0, r0, #4               ; 020BCD90 0400c0e3
	str      r0, [r1, #0x1d4]         ; 020BCD94 d40181e5
	add      sp, sp, #8               ; 020BCD98 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020BCD9C f081bde8


MenuSub_020BCDA0::
; General logic (not yet identified)
; arm at 0x020BCDA0, 0xB0 bytes
; calls: ObjFlagsSet, ObjSetAnim, ObjGetAnim, ObjGetFlags
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020BCDA0 70402de9
	mov      r5, r0                   ; 020BCDA4 0050a0e1
	cmp      r1, #0                   ; 020BCDA8 000051e3
	mov      r4, #0                   ; 020BCDAC 0040a0e3
	bne      .loc_020BCDD8            ; 020BCDB0 0800001a
	ldr      r2, [r5, #0x8c]          ; 020BCDB4 8c2095e5
	mov      r1, #2                   ; 020BCDB8 0210a0e3
	ldr      r0, [r2, #0x1d4]         ; 020BCDBC d40192e5
	orr      r0, r0, #1               ; 020BCDC0 010080e3
	str      r0, [r2, #0x1d4]         ; 020BCDC4 d40182e5
	ldr      r0, [r5, #0x8c]          ; 020BCDC8 8c0095e5
	ldr      r0, [r0, #0x28]          ; 020BCDCC 280090e5
	bl       ObjFlagsSet              ; 020BCDD0 ab20ffeb
	b        .loc_020BCE48            ; 020BCDD4 1b0000ea
.loc_020BCDD8:
	cmp      r1, #1                   ; 020BCDD8 010051e3
	bne      .loc_020BCE04            ; 020BCDDC 0800001a
	ldr      r2, [r5, #0x8c]          ; 020BCDE0 8c2095e5
	mov      r1, #1                   ; 020BCDE4 0110a0e3
	ldr      r0, [r2, #0x1d4]         ; 020BCDE8 d40192e5
	orr      r0, r0, #2               ; 020BCDEC 020080e3
	str      r0, [r2, #0x1d4]         ; 020BCDF0 d40182e5
	ldr      r0, [r5, #0x8c]          ; 020BCDF4 8c0095e5
	ldr      r0, [r0, #0x28]          ; 020BCDF8 280090e5
	bl       ObjSetAnim               ; 020BCDFC 3f20ffeb
	b        .loc_020BCE48            ; 020BCE00 100000ea
.loc_020BCE04:
	cmp      r1, #2                   ; 020BCE04 020051e3
	bne      .loc_020BCE48            ; 020BCE08 0e00001a
	ldr      r0, [r5, #0x8c]          ; 020BCE0C 8c0095e5
	ldr      r0, [r0, #0x28]          ; 020BCE10 280090e5
	bl       ObjGetAnim               ; 020BCE14 4b20ffeb
	ldr      r1, [r5, #0x8c]          ; 020BCE18 8c1095e5
	mov      r6, r0                   ; 020BCE1C 0060a0e1
	ldr      r0, [r1, #0x28]          ; 020BCE20 280091e5
	bl       ObjGetFlags              ; 020BCE24 ab20ffeb
	cmp      r6, #1                   ; 020BCE28 010056e3
	bne      .loc_020BCE48            ; 020BCE2C 0500001a
	tst      r0, #0x40                ; 020BCE30 400010e3
	ldrne    r1, [r5, #0x8c]          ; 020BCE34 8c109515
	movne    r4, #1                   ; 020BCE38 0140a013
	ldrne    r0, [r1, #0x1d4]         ; 020BCE3C d4019115
	bicne    r0, r0, #2               ; 020BCE40 0200c013
	strne    r0, [r1, #0x1d4]         ; 020BCE44 d4018115
.loc_020BCE48:
	mov      r0, r4                   ; 020BCE48 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020BCE4C 7080bde8


MenuSub_020BCE50::
; General logic (not yet identified)
; arm at 0x020BCE50, 0x1C4 bytes
; calls: MsgWindowIsClosed, UiObjSetFlag2ByHandle, UiFadeOut, MenuSub_020C79BC, MenuSub_020C7E30, Sub_020BBA54
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020BCE50 70402de9
	sub      sp, sp, #0x18            ; 020BCE54 18d04de2
	mov      r5, r0                   ; 020BCE58 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020BCE5C 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020BCE60 d40190e5
	tst      r0, #0x10000000          ; 020BCE64 010210e3
	addne    sp, sp, #0x18            ; 020BCE68 18d08d12
	popne    {r4, r5, r6, pc}         ; 020BCE6C 7080bd18
	tst      r0, #0x10                ; 020BCE70 100010e3
	addeq    sp, sp, #0x18            ; 020BCE74 18d08d02
	popeq    {r4, r5, r6, pc}         ; 020BCE78 7080bd08
	bl       MsgWindowIsClosed        ; 020BCE7C 3977ffeb
	cmp      r0, #1                   ; 020BCE80 010050e3
	addne    sp, sp, #0x18            ; 020BCE84 18d08d12
	popne    {r4, r5, r6, pc}         ; 020BCE88 7080bd18
	ldr      r2, [r5, #0x8c]          ; 020BCE8C 8c2095e5
	mov      r4, #1                   ; 020BCE90 0140a0e3
	ldr      r1, [r2, #0x1d4]         ; 020BCE94 d41192e5
	mov      r0, r4                   ; 020BCE98 0400a0e1
	bic      r1, r1, #0x10            ; 020BCE9C 1010c1e3
	str      r1, [r2, #0x1d4]         ; 020BCEA0 d41182e5
	ldr      r1, [r5, #0x8c]          ; 020BCEA4 8c1095e5
	ldr      r1, [r1, #0x2c]          ; 020BCEA8 2c1091e5
	bl       UiObjSetFlag2ByHandle    ; 020BCEAC eb2500eb
	ldr      r0, [r5, #0x8c]          ; 020BCEB0 8c0095e5
	ldr      r1, [r0, #0x1d0]         ; 020BCEB4 d01190e5
	cmp      r1, #0                   ; 020BCEB8 000051e3
	bne      .loc_020BCED8            ; 020BCEBC 0500001a
	bl       UiFadeOut                ; 020BCEC0 132d00eb
	ldr      r0, [r5, #0x8c]          ; 020BCEC4 8c0095e5
	mov      r1, #0xf                 ; 020BCEC8 0f10a0e3
	str      r1, [r0, #0x1d8]         ; 020BCECC d81180e5
	add      sp, sp, #0x18            ; 020BCED0 18d08de2
	pop      {r4, r5, r6, pc}         ; 020BCED4 7080bde8
.loc_020BCED8:
	cmp      r1, #1                   ; 020BCED8 010051e3
	bne      .loc_020BCEF8            ; 020BCEDC 0500001a
	bl       UiFadeOut                ; 020BCEE0 0b2d00eb
	ldr      r0, [r5, #0x8c]          ; 020BCEE4 8c0095e5
	mov      r1, #0x11                ; 020BCEE8 1110a0e3
	str      r1, [r0, #0x1d8]         ; 020BCEEC d81180e5
	add      sp, sp, #0x18            ; 020BCEF0 18d08de2
	pop      {r4, r5, r6, pc}         ; 020BCEF4 7080bde8
.loc_020BCEF8:
	cmp      r1, #2                   ; 020BCEF8 020051e3
	bne      .loc_020BCF50            ; 020BCEFC 1300001a
	ldr      r1, [r0, #0x1cc]         ; 020BCF00 cc1190e5
	add      r2, sp, #4               ; 020BCF04 04208de2
	mov      r0, r5                   ; 020BCF08 0500a0e1
	bl       MenuSub_020C79BC         ; 020BCF0C aa2a00eb
	ldr      r0, [r5, #0x8c]          ; 020BCF10 8c0095e5
	ldrsh    r2, [sp, #4]             ; 020BCF14 f420dde1
	ldr      r0, [r0, #0x1cc]         ; 020BCF18 cc0190e5
	mov      r1, #0                   ; 020BCF1C 0010a0e3
	bl       MenuSub_020C7E30         ; 020BCF20 c22b00eb
	ldr      r0, [r5, #0x8c]          ; 020BCF24 8c0095e5
	ldrsh    r2, [sp, #6]             ; 020BCF28 f620dde1
	ldr      r0, [r0, #0x1cc]         ; 020BCF2C cc0190e5
	mov      r1, r4                   ; 020BCF30 0410a0e1
	bl       MenuSub_020C7E30         ; 020BCF34 bd2b00eb
	bl       UiFadeOut                ; 020BCF38 f52c00eb
	ldr      r0, [r5, #0x8c]          ; 020BCF3C 8c0095e5
	mov      r1, #0xd                 ; 020BCF40 0d10a0e3
	str      r1, [r0, #0x1d8]         ; 020BCF44 d81180e5
	add      sp, sp, #0x18            ; 020BCF48 18d08de2
	pop      {r4, r5, r6, pc}         ; 020BCF4C 7080bde8
.loc_020BCF50:
	cmp      r1, #3                   ; 020BCF50 030051e3
	bne      .loc_020BCFC8            ; 020BCF54 1b00001a
	mov      r1, #0                   ; 020BCF58 0010a0e3
	sub      r6, r1, #1               ; 020BCF5C 016041e2
	ldr      r0, [r0, #0x1cc]         ; 020BCF60 cc0190e5
	mov      r2, r6                   ; 020BCF64 0620a0e1
	bl       MenuSub_020C7E30         ; 020BCF68 b02b00eb
	ldr      r0, [r5, #0x8c]          ; 020BCF6C 8c0095e5
	mov      r1, r4                   ; 020BCF70 0410a0e1
	ldr      r0, [r0, #0x1cc]         ; 020BCF74 cc0190e5
	mov      r2, r6                   ; 020BCF78 0620a0e1
	bl       MenuSub_020C7E30         ; 020BCF7C ab2b00eb
	ldr      r0, [r5, #0x1c]          ; 020BCF80 1c0095e5
	mov      r1, #0xa                 ; 020BCF84 0a10a0e3
	rsb      r2, r0, #1               ; 020BCF88 012060e2
	add      r0, sp, #8               ; 020BCF8C 08008de2
	strh     r2, [sp, #4]             ; 020BCF90 b420cde1
	str      r1, [sp, #8]             ; 020BCF94 08108de5
	sub      r4, sp, #0xc             ; 020BCF98 0c404de2
	ldm      r0, {r0, r1, r2, r3}     ; 020BCF9C 0f0090e8
	stm      r4, {r0, r1, r2, r3}     ; 020BCFA0 0f0084e8
	ldrsh    r0, [sp, #4]             ; 020BCFA4 f400dde1
	ldm      r4, {r1, r2, r3}         ; 020BCFA8 0e0094e8
	bl       Sub_020BBA54             ; 020BCFAC a8faffeb
	bl       UiFadeOut                ; 020BCFB0 d72c00eb
	ldr      r0, [r5, #0x8c]          ; 020BCFB4 8c0095e5
	mov      r1, #0xd                 ; 020BCFB8 0d10a0e3
	str      r1, [r0, #0x1d8]         ; 020BCFBC d81180e5
	add      sp, sp, #0x18            ; 020BCFC0 18d08de2
	pop      {r4, r5, r6, pc}         ; 020BCFC4 7080bde8
.loc_020BCFC8:
	cmp      r1, #4                   ; 020BCFC8 040051e3
	bne      .loc_020BCFE8            ; 020BCFCC 0500001a
	bl       UiFadeOut                ; 020BCFD0 cf2c00eb
	ldr      r0, [r5, #0x8c]          ; 020BCFD4 8c0095e5
	mov      r1, #5                   ; 020BCFD8 0510a0e3
	str      r1, [r0, #0x1d8]         ; 020BCFDC d81180e5
	add      sp, sp, #0x18            ; 020BCFE0 18d08de2
	pop      {r4, r5, r6, pc}         ; 020BCFE4 7080bde8
.loc_020BCFE8:
	ldr      r0, [pc, #0x20]          ; 020BCFE8 20009fe5
	cmp      r1, r0                   ; 020BCFEC 000051e1
	addne    sp, sp, #0x18            ; 020BCFF0 18d08d12
	popne    {r4, r5, r6, pc}         ; 020BCFF4 7080bd18
	bl       UiFadeOut                ; 020BCFF8 c52c00eb
	ldr      r0, [r5, #0x8c]          ; 020BCFFC 8c0095e5
	mov      r1, #5                   ; 020BD000 0510a0e3
	str      r1, [r0, #0x1d8]         ; 020BD004 d81180e5
	add      sp, sp, #0x18            ; 020BD008 18d08de2
	pop      {r4, r5, r6, pc}         ; 020BD00C 7080bde8
	.word    0x0000270F          ; 020BD010


MenuSub_020BD014::
; Contains a loop
; arm at 0x020BD014, 0x148 bytes
; calls: Sub_020C7B44, MenuSub_020CA180, UiMsgSlotGetString, Sub_020C651C, UiObjSetFlag2ByHandle
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020BD014 f8412de9
	sub      sp, sp, #0x3c            ; 020BD018 3cd04de2
	mov      r7, r0                   ; 020BD01C 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020BD020 8c0097e5
	add      r1, sp, #0xc             ; 020BD024 0c108de2
	ldr      r0, [r0, #0x1cc]         ; 020BD028 cc0190e5
	mov      r6, #0                   ; 020BD02C 0060a0e3
	bl       Sub_020C7B44             ; 020BD030 c32a00eb
	sub      r1, r6, #1               ; 020BD034 011046e2
	cmp      r0, r1                   ; 020BD038 010050e1
	addeq    sp, sp, #0x3c            ; 020BD03C 3cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020BD040 f881bd08
	mov      r5, r6                   ; 020BD044 0650a0e1
	mov      r4, #1                   ; 020BD048 0140a0e3
	add      r8, sp, #0x24            ; 020BD04C 24808de2
.loc_020BD050:
	add      r0, r5, #7               ; 020BD050 070085e2
	lsl      r0, r0, #1               ; 020BD054 8000a0e1
	bl       MenuSub_020CA180         ; 020BD058 483400eb
	mov      r2, r0                   ; 020BD05C 0020a0e1
	mov      r0, r7                   ; 020BD060 0700a0e1
	mov      r1, r4                   ; 020BD064 0410a0e1
	bl       UiMsgSlotGetString       ; 020BD068 352c00eb
	add      r1, r5, #1               ; 020BD06C 011085e2
	lsl      r1, r1, #0x10            ; 020BD070 0118a0e1
	str      r0, [r8, r5, lsl #2]     ; 020BD074 050188e7
	asr      r5, r1, #0x10            ; 020BD078 4158a0e1
	cmp      r5, #6                   ; 020BD07C 060055e3
	blt      .loc_020BD050            ; 020BD080 f2ffffba
	ldrsh    r0, [sp, #0xc]           ; 020BD084 fc00dde1
	cmn      r0, #1                   ; 020BD088 010070e3
	beq      .loc_020BD0AC            ; 020BD08C 0600000a
	mov      r0, #0x1a                ; 020BD090 1a00a0e3
	bl       MenuSub_020CA180         ; 020BD094 393400eb
	mov      r2, r0                   ; 020BD098 0020a0e1
	mov      r0, r7                   ; 020BD09C 0700a0e1
	mov      r1, r4                   ; 020BD0A0 0410a0e1
	bl       UiMsgSlotGetString       ; 020BD0A4 262c00eb
	str      r0, [sp, #0x28]          ; 020BD0A8 28008de5
.loc_020BD0AC:
	ldrsh    r0, [sp, #0xe]           ; 020BD0AC fe00dde1
	cmn      r0, #1                   ; 020BD0B0 010070e3
	beq      .loc_020BD0D4            ; 020BD0B4 0600000a
	mov      r0, #0x1c                ; 020BD0B8 1c00a0e3
	bl       MenuSub_020CA180         ; 020BD0BC 2f3400eb
	mov      r2, r0                   ; 020BD0C0 0020a0e1
	mov      r0, r7                   ; 020BD0C4 0700a0e1
	mov      r1, #1                   ; 020BD0C8 0110a0e3
	bl       UiMsgSlotGetString       ; 020BD0CC 1c2c00eb
	str      r0, [sp, #0x2c]          ; 020BD0D0 2c008de5
.loc_020BD0D4:
	ldr      r2, [r7, #0x8c]          ; 020BD0D4 8c2097e5
	mov      r4, #0                   ; 020BD0D8 0040a0e3
	add      r0, r2, #0x200           ; 020BD0DC 020c82e2
	ldrsh    r1, [r0, #0x1c]          ; 020BD0E0 fc11d0e1
	add      r3, sp, #0x28            ; 020BD0E4 28308de2
	cmp      r1, #0                   ; 020BD0E8 000051e3
	ldrsheq  r0, [r0, #0x1e]          ; 020BD0EC fe01d001
	ldrsh    r1, [sp, #0xc]           ; 020BD0F0 fc10dde1
	cmpeq    r0, #0                   ; 020BD0F4 00005003
	mvn      r0, #0                   ; 020BD0F8 0000e0e3
	orreq    r6, r6, #0x2000          ; 020BD0FC 026a8603
	cmp      r1, r0                   ; 020BD100 000051e1
	ldrsheq  r1, [sp, #0xe]           ; 020BD104 fe10dd01
	cmpeq    r1, r0                   ; 020BD108 00005101
	orreq    r6, r6, #0x4000          ; 020BD10C 01698603
	orr      r0, r6, #0x10000         ; 020BD110 010886e3
	str      r0, [sp]                 ; 020BD114 00008de5
	str      r4, [sp, #4]             ; 020BD118 04408de5
	ldr      r0, [r2, #0x2c]          ; 020BD11C 2c0092e5
	mov      r1, #5                   ; 020BD120 0510a0e3
	str      r0, [sp, #8]             ; 020BD124 08008de5
	ldr      r2, [sp, #0x24]          ; 020BD128 24209de5
	mov      r0, r7                   ; 020BD12C 0700a0e1
	bl       Sub_020C651C             ; 020BD130 f92400eb
	ldr      r2, [r7, #0x8c]          ; 020BD134 8c2097e5
	mov      r0, r4                   ; 020BD138 0400a0e1
	ldr      r1, [r2, #0x1d4]         ; 020BD13C d41192e5
	orr      r1, r1, #0x10            ; 020BD140 101081e3
	str      r1, [r2, #0x1d4]         ; 020BD144 d41182e5
	ldr      r1, [r7, #0x8c]          ; 020BD148 8c1097e5
	ldr      r1, [r1, #0x2c]          ; 020BD14C 2c1091e5
	bl       UiObjSetFlag2ByHandle    ; 020BD150 422500eb
	add      sp, sp, #0x3c            ; 020BD154 3cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020BD158 f881bde8


MenuSkillInfoStart::
; Contains a loop
; arm at 0x020BD15C, 0x248 bytes
; calls: MenuSub_020CA1DC, UiBackgroundLoad, MenuSub_020CA238, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA228, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020BD15C f0412de9
	sub      sp, sp, #8               ; 020BD160 08d04de2
	mov      r7, r0                   ; 020BD164 0070a0e1
	ldr      r0, [r7, #0x40]          ; 020BD168 400097e5
	mov      r4, #0                   ; 020BD16C 0040a0e3
	ldrh     r0, [r0]                 ; 020BD170 b000d0e1
	tst      r0, #0x100               ; 020BD174 010c10e3
	bne      .loc_020BD184            ; 020BD178 0100001a
	tst      r0, #4                   ; 020BD17C 040010e3
	beq      .loc_020BD1A4            ; 020BD180 0700000a
.loc_020BD184:
	ldr      r0, [r7, #0x8c]          ; 020BD184 8c0097e5
	mov      r6, #1                   ; 020BD188 0160a0e3
	str      r4, [r0, #0x1cc]         ; 020BD18C cc4180e5
	ldr      r1, [r7, #0x48]          ; 020BD190 481097e5
	ldr      r0, [r7, #0x8c]          ; 020BD194 8c0097e5
	ldrsh    r1, [r1]                 ; 020BD198 f010d1e1
	add      r0, r0, #0x200           ; 020BD19C 020c80e2
	b        .loc_020BD1F8            ; 020BD1A0 140000ea
.loc_020BD1A4:
	tst      r0, #0x10                ; 020BD1A4 100010e3
	bne      .loc_020BD1B4            ; 020BD1A8 0100001a
	tst      r0, #0x20                ; 020BD1AC 200010e3
	beq      .loc_020BD1D0            ; 020BD1B0 0600000a
.loc_020BD1B4:
	ldr      r1, [r7, #0x5c]          ; 020BD1B4 5c1097e5
	ldr      r0, [r7, #0x8c]          ; 020BD1B8 8c0097e5
	mov      r6, #0                   ; 020BD1BC 0060a0e3
	str      r1, [r0, #0x1cc]         ; 020BD1C0 cc1180e5
	ldr      r0, [r7, #0x8c]          ; 020BD1C4 8c0097e5
	sub      r1, r6, #1               ; 020BD1C8 011046e2
	b        .loc_020BD1F4            ; 020BD1CC 080000ea
.loc_020BD1D0:
	ldr      r0, [r7, #0x44]          ; 020BD1D0 440097e5
	mov      r6, r4                   ; 020BD1D4 0460a0e1
	ldrsh    r2, [r0]                 ; 020BD1D8 f020d0e1
	ldr      r0, [r7, #0x8c]          ; 020BD1DC 8c0097e5
	sub      r1, r6, #1               ; 020BD1E0 011046e2
	add      r2, r7, r2, lsl #2       ; 020BD1E4 022187e0
	ldr      r2, [r2, #0x74]          ; 020BD1E8 742092e5
	str      r2, [r0, #0x1cc]         ; 020BD1EC cc2180e5
	ldr      r0, [r7, #0x8c]          ; 020BD1F0 8c0097e5
.loc_020BD1F4:
	add      r0, r0, #0x200           ; 020BD1F4 020c80e2
.loc_020BD1F8:
	strh     r1, [r0, #0x1a]          ; 020BD1F8 ba11c0e1
	mov      r5, #0                   ; 020BD1FC 0050a0e3
	mov      r0, r5                   ; 020BD200 0500a0e1
	bl       MenuSub_020CA1DC         ; 020BD204 f43300eb
	mov      r8, #1                   ; 020BD208 0180a0e3
	mov      r1, r0                   ; 020BD20C 0010a0e1
	mov      r0, r7                   ; 020BD210 0700a0e1
	mov      r2, r8                   ; 020BD214 0820a0e1
	bl       UiBackgroundLoad         ; 020BD218 0c2b00eb
	mov      r0, r5                   ; 020BD21C 0500a0e1
	bl       MenuSub_020CA238         ; 020BD220 043400eb
	sub      r1, r8, #2               ; 020BD224 021048e2
	str      r1, [sp]                 ; 020BD228 00108de5
	str      r1, [sp, #4]             ; 020BD22C 04108de5
	ldr      r1, [r7, #0x20]          ; 020BD230 201097e5
	ldr      r2, [r7, #0x24]          ; 020BD234 242097e5
	ldr      r3, [r7, #0x28]          ; 020BD238 283097e5
	lsl      r1, r1, #0x10            ; 020BD23C 0118a0e1
	lsl      r2, r2, #0x10            ; 020BD240 0228a0e1
	lsl      r3, r3, #0x10            ; 020BD244 0338a0e1
	asr      r1, r1, #0x10            ; 020BD248 4118a0e1
	asr      r2, r2, #0x10            ; 020BD24C 4228a0e1
	asr      r3, r3, #0x10            ; 020BD250 4338a0e1
	bl       ResourceLoadFromTemplate ; 020BD254 74ebffeb
	mov      r0, r5                   ; 020BD258 0500a0e1
	bl       ResourceRefAcquire       ; 020BD25C b22effeb
	mov      r0, #3                   ; 020BD260 0300a0e3
	bl       ResourceRefAcquire       ; 020BD264 b02effeb
.loc_020BD268:
	add      r0, r5, #4               ; 020BD268 040085e2
	bl       MenuSub_020CA228         ; 020BD26C ed3300eb
	ldr      r2, [r7, #0x28]          ; 020BD270 282097e5
	mov      r1, r0                   ; 020BD274 0010a0e1
	lsl      r0, r2, #0x10            ; 020BD278 0208a0e1
	asr      r0, r0, #0x10            ; 020BD27C 4008a0e1
	str      r0, [sp]                 ; 020BD280 00008de5
	ldr      r0, [r7, #0x24]          ; 020BD284 240097e5
	ldr      r2, [r7, #0x20]          ; 020BD288 202097e5
	sub      r0, r0, #1               ; 020BD28C 010040e2
	lsl      r2, r2, #0x10            ; 020BD290 0228a0e1
	lsl      r3, r0, #0x10            ; 020BD294 0038a0e1
	ldr      r8, [r7, #0x8c]          ; 020BD298 8c8097e5
	asr      r2, r2, #0x10            ; 020BD29C 4228a0e1
	ldr      r0, [r8, r5, lsl #2]     ; 020BD2A0 050198e7
	asr      r3, r3, #0x10            ; 020BD2A4 4338a0e1
	bl       CanvasCreateFromTemplate ; 020BD2A8 1cecffeb
	ldr      r0, [r7, #0x8c]          ; 020BD2AC 8c0097e5
	ldr      r0, [r0, r5, lsl #2]     ; 020BD2B0 050190e7
	bl       CanvasClear              ; 020BD2B4 0530ffeb
	add      r0, r5, #1               ; 020BD2B8 010085e2
	lsl      r0, r0, #0x10            ; 020BD2BC 0008a0e1
	asr      r5, r0, #0x10            ; 020BD2C0 4058a0e1
	cmp      r5, #7                   ; 020BD2C4 070055e3
	blt      .loc_020BD268            ; 020BD2C8 e6ffffba
	mov      r5, #3                   ; 020BD2CC 0350a0e3
	mov      r0, r7                   ; 020BD2D0 0700a0e1
	mov      r1, r5                   ; 020BD2D4 0510a0e1
	mov      r2, #7                   ; 020BD2D8 0720a0e3
	bl       MenuSub_020C83D8         ; 020BD2DC 3d2c00eb
	bl       MsgAllocSlot             ; 020BD2E0 b8a1ffeb
	ldr      r1, [r7, #0x8c]          ; 020BD2E4 8c1097e5
	str      r0, [r1, #0x18c]         ; 020BD2E8 8c0181e5
	ldr      r0, [r7, #0x8c]          ; 020BD2EC 8c0097e5
	mov      r1, r4                   ; 020BD2F0 0410a0e1
	ldr      r0, [r0, #0x18c]         ; 020BD2F4 8c0190e5
	bl       MsgSetupPack4            ; 020BD2F8 952401eb
	mov      r0, r7                   ; 020BD2FC 0700a0e1
	mov      r1, r4                   ; 020BD300 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020BD304 102600eb
	mov      r0, #0xa                 ; 020BD308 0a00a0e3
	bl       Thunk_020CA1F0           ; 020BD30C b73300eb
	mov      r1, r0                   ; 020BD310 0010a0e1
	mov      r2, r5                   ; 020BD314 0520a0e1
	mov      r0, r7                   ; 020BD318 0700a0e1
	bl       UiCreateObjects          ; 020BD31C 7f2600eb
	mov      r8, #1                   ; 020BD320 0180a0e3
	mov      r0, r7                   ; 020BD324 0700a0e1
	mov      r1, r8                   ; 020BD328 0810a0e1
	bl       UiMsgSlotLoad            ; 020BD32C 6a2b00eb
	mov      r5, #0xc                 ; 020BD330 0c50a0e3
	mov      r0, r5                   ; 020BD334 0500a0e1
	bl       Sub_020CA214             ; 020BD338 b53300eb
	mov      r2, r0                   ; 020BD33C 0020a0e1
	mov      r1, r8                   ; 020BD340 0810a0e1
	mov      r0, r7                   ; 020BD344 0700a0e1
	bl       UiMsgSlotGetString       ; 020BD348 7d2b00eb
	ldr      r2, [r7, #0x8c]          ; 020BD34C 8c2097e5
	sub      r3, r5, #0xd             ; 020BD350 0d3045e2
	ldr      r5, [r2, #0xc]           ; 020BD354 0c5092e5
	mov      r1, r4                   ; 020BD358 0410a0e1
	str      r3, [sp]                 ; 020BD35C 00308de5
	str      r0, [sp, #4]             ; 020BD360 04008de5
	mov      r2, r4                   ; 020BD364 0420a0e1
	mov      r0, r5                   ; 020BD368 0500a0e1
	mov      r3, r4                   ; 020BD36C 0430a0e1
	bl       CanvasDrawText           ; 020BD370 c12fffeb
	mov      r0, r5                   ; 020BD374 0500a0e1
	bl       CanvasUpload             ; 020BD378 c92fffeb
	ldr      r3, [r7, #0x8c]          ; 020BD37C 8c3097e5
	mov      r1, r6                   ; 020BD380 0610a0e1
	str      r4, [sp]                 ; 020BD384 00408de5
	ldr      r2, [r3, #0x1cc]         ; 020BD388 cc2193e5
	add      r3, r3, #0x200           ; 020BD38C 023c83e2
	ldrsh    r3, [r3, #0x1a]          ; 020BD390 fa31d3e1
	mov      r0, r7                   ; 020BD394 0700a0e1
	bl       Sub_020BD500             ; 020BD398 580000eb
	add      sp, sp, #8               ; 020BD39C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020BD3A0 f081bde8


MenuSkillInfoUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020BD3A4, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020BD3A4 00c09fe5
	bx       ip                       ; 020BD3A8 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020BD3AC


MenuSkillInfoEnd::
; Contains a loop
; arm at 0x020BD3B0, 0x78 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, MsgFreeSlot_021065F0, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BD3B0 38402de9
	bl       TaskGetCurrent           ; 020BD3B4 61effeeb
	mov      r5, r0                   ; 020BD3B8 0050a0e1
	mov      r4, #0                   ; 020BD3BC 0040a0e3
.loc_020BD3C0:
	ldr      r0, [r5, #0x8c]          ; 020BD3C0 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020BD3C4 040190e7
	bl       CanvasFree               ; 020BD3C8 ceebffeb
	add      r0, r4, #1               ; 020BD3CC 010084e2
	lsl      r0, r0, #0x10            ; 020BD3D0 0008a0e1
	asr      r4, r0, #0x10            ; 020BD3D4 4048a0e1
	cmp      r4, #7                   ; 020BD3D8 070054e3
	blt      .loc_020BD3C0            ; 020BD3DC f7ffffba
	mov      r0, #0                   ; 020BD3E0 0000a0e3
	bl       ResourceRefRelease       ; 020BD3E4 6e2effeb
	mov      r0, #3                   ; 020BD3E8 0300a0e3
	bl       ResourceRefRelease       ; 020BD3EC 6c2effeb
	ldr      r0, [r5, #0x8c]          ; 020BD3F0 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020BD3F4 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020BD3F8 7c2401eb
	mov      r4, #1                   ; 020BD3FC 0140a0e3
	mov      r0, r5                   ; 020BD400 0500a0e1
	mov      r1, r4                   ; 020BD404 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020BD408 cf2500eb
	mov      r0, r5                   ; 020BD40C 0500a0e1
	mov      r1, r4                   ; 020BD410 0410a0e1
	bl       UiBackgroundFree         ; 020BD414 b82a00eb
	mov      r0, r5                   ; 020BD418 0500a0e1
	mov      r1, r4                   ; 020BD41C 0410a0e1
	bl       UiMsgSlotFree            ; 020BD420 412b00eb
	pop      {r3, r4, r5, pc}         ; 020BD424 3880bde8


MenuSkillInfoEvent::
; General logic (not yet identified)
; arm at 0x020BD428, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020BD428 0f002de9


Sub_020BD42C::
; General logic (not yet identified)
; arm at 0x020BD42C, 0xD4 bytes
; calls: Sub_020BD500
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020BD42C 08402de9
	ldr      r1, [sp, #0xc]           ; 020BD430 0c109de5
	cmp      r1, #0xe                 ; 020BD434 0e0051e3
	popne    {r3, lr}                 ; 020BD438 0840bd18
	addne    sp, sp, #0x10            ; 020BD43C 10d08d12
	bxne     lr                       ; 020BD440 1eff2f11
	ldr      r1, [r0, #0x40]          ; 020BD444 401090e5
	ldrh     r1, [r1]                 ; 020BD448 b010d1e1
	tst      r1, #0x100               ; 020BD44C 010c11e3
	bne      .loc_020BD45C            ; 020BD450 0100001a
	tst      r1, #4                   ; 020BD454 040011e3
	beq      .loc_020BD480            ; 020BD458 0800000a
.loc_020BD45C:
	ldr      r1, [r0, #0x8c]          ; 020BD45C 8c1090e5
	mov      r2, #0                   ; 020BD460 0020a0e3
	str      r2, [r1, #0x1cc]         ; 020BD464 cc2181e5
	ldr      r2, [r0, #0x48]          ; 020BD468 482090e5
	ldr      r1, [r0, #0x8c]          ; 020BD46C 8c1090e5
	ldrsh    r3, [r2]                 ; 020BD470 f030d2e1
	add      r2, r1, #0x200           ; 020BD474 022c81e2
	mov      r1, #1                   ; 020BD478 0110a0e3
	b        .loc_020BD4D4            ; 020BD47C 140000ea
.loc_020BD480:
	tst      r1, #0x10                ; 020BD480 100011e3
	bne      .loc_020BD490            ; 020BD484 0100001a
	tst      r1, #0x20                ; 020BD488 200011e3
	beq      .loc_020BD4AC            ; 020BD48C 0600000a
.loc_020BD490:
	ldr      r3, [r0, #0x5c]          ; 020BD490 5c3090e5
	ldr      r2, [r0, #0x8c]          ; 020BD494 8c2090e5
	mov      r1, #0                   ; 020BD498 0010a0e3
	str      r3, [r2, #0x1cc]         ; 020BD49C cc3182e5
	ldr      r2, [r0, #0x8c]          ; 020BD4A0 8c2090e5
	sub      r3, r1, #1               ; 020BD4A4 013041e2
	b        .loc_020BD4D0            ; 020BD4A8 080000ea
.loc_020BD4AC:
	ldr      r2, [r0, #0x44]          ; 020BD4AC 442090e5
	mov      r1, #0                   ; 020BD4B0 0010a0e3
	ldrsh    ip, [r2]                 ; 020BD4B4 f0c0d2e1
	ldr      r2, [r0, #0x8c]          ; 020BD4B8 8c2090e5
	sub      r3, r1, #1               ; 020BD4BC 013041e2
	add      ip, r0, ip, lsl #2       ; 020BD4C0 0cc180e0
	ldr      ip, [ip, #0x74]          ; 020BD4C4 74c09ce5
	str      ip, [r2, #0x1cc]         ; 020BD4C8 ccc182e5
	ldr      r2, [r0, #0x8c]          ; 020BD4CC 8c2090e5
.loc_020BD4D0:
	add      r2, r2, #0x200           ; 020BD4D0 022c82e2
.loc_020BD4D4:
	strh     r3, [r2, #0x1a]          ; 020BD4D4 ba31c2e1
	ldrsh    r2, [sp, #0x14]          ; 020BD4D8 f421dde1
	ldr      ip, [r0, #0x8c]          ; 020BD4DC 8cc090e5
	str      r2, [sp]                 ; 020BD4E0 00208de5
	add      r2, ip, #0x200           ; 020BD4E4 022c8ce2
	ldrsh    r3, [r2, #0x1a]          ; 020BD4E8 fa31d2e1
	ldr      r2, [ip, #0x1cc]         ; 020BD4EC cc219ce5
	bl       Sub_020BD500             ; 020BD4F0 020000eb
	pop      {r3, lr}                 ; 020BD4F4 0840bde8
	add      sp, sp, #0x10            ; 020BD4F8 10d08de2
	bx       lr                       ; 020BD4FC 1eff2fe1


Sub_020BD500::
; Contains a loop
; arm at 0x020BD500, 0x5CC bytes
; calls: CanvasClear, SpeciesGetInfo, SkillGetRecord, Sub_020AD768, MsgGetStringBank7, Sub_020CA214, CanvasDrawText, CanvasUpload ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020BD500 f04f2de9
	sub      sp, sp, #0x24            ; 020BD504 24d04de2
	movs     sb, r1                   ; 020BD508 0190b0e1
	mov      sl, r0                   ; 020BD50C 00a0a0e1
	mov      r6, r2                   ; 020BD510 0260a0e1
	mov      r8, r3                   ; 020BD514 0380a0e1
	ldr      r7, [sp, #0x48]          ; 020BD518 48709de5
	mvn      r4, #0                   ; 020BD51C 0040e0e3
	bne      .loc_020BD530            ; 020BD520 0200001a
	cmp      r6, #0                   ; 020BD524 000056e3
	addeq    sp, sp, #0x24            ; 020BD528 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BD52C f08fbd08
.loc_020BD530:
	cmp      sb, #1                   ; 020BD530 010059e3
	bne      .loc_020BD544            ; 020BD534 0200001a
	cmp      r8, r4                   ; 020BD538 040058e1
	addeq    sp, sp, #0x24            ; 020BD53C 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BD540 f08fbd08
.loc_020BD544:
	mov      r5, #0                   ; 020BD544 0050a0e3
.loc_020BD548:
	cmp      r5, #3                   ; 020BD548 030055e3
	beq      .loc_020BD55C            ; 020BD54C 0200000a
	ldr      r0, [sl, #0x8c]          ; 020BD550 8c009ae5
	ldr      r0, [r0, r5, lsl #2]     ; 020BD554 050190e7
	bl       CanvasClear              ; 020BD558 5c2fffeb
.loc_020BD55C:
	add      r0, r5, #1               ; 020BD55C 010085e2
	lsl      r0, r0, #0x10            ; 020BD560 0008a0e1
	asr      r5, r0, #0x10            ; 020BD564 4058a0e1
	cmp      r5, #7                   ; 020BD568 070055e3
	blt      .loc_020BD548            ; 020BD56C f5ffffba
	cmp      sb, #0                   ; 020BD570 000059e3
	ldrsheq  r8, [r6, #0xc]           ; 020BD574 fc80d601
	cmp      sb, #0                   ; 020BD578 000059e3
	bne      .loc_020BD598            ; 020BD57C 0500001a
	add      r0, r6, r7, lsl #1       ; 020BD580 870086e0
	ldrsh    r0, [r0, #0x46]          ; 020BD584 f604d0e1
	cmp      r0, r4                   ; 020BD588 040050e1
	addeq    sp, sp, #0x24            ; 020BD58C 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BD590 f08fbd08
	b        .loc_020BD5B8            ; 020BD594 070000ea
.loc_020BD598:
	mov      r0, r8                   ; 020BD598 0800a0e1
	bl       SpeciesGetInfo           ; 020BD59C 8dbcffeb
	ldr      r0, [r0]                 ; 020BD5A0 000090e5
	add      r0, r0, r7, lsl #1       ; 020BD5A4 870080e0
	ldrsh    r0, [r0, #0x1e]          ; 020BD5A8 fe01d0e1
	cmp      r0, r4                   ; 020BD5AC 040050e1
	addeq    sp, sp, #0x24            ; 020BD5B0 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BD5B4 f08fbd08
.loc_020BD5B8:
	bl       SkillGetRecord           ; 020BD5B8 9abcffeb
	mov      r6, r0                   ; 020BD5BC 0060a0e1
	ldr      r0, [sl, #0x8c]          ; 020BD5C0 8c009ae5
	mov      sb, #5                   ; 020BD5C4 0590a0e3
	add      r0, r0, #0x200           ; 020BD5C8 020c80e2
	strh     sb, [r0, #0x1c]          ; 020BD5CC bc91c0e1
	ldr      r0, [sl, #0x40]          ; 020BD5D0 40009ae5
	mov      r5, #0                   ; 020BD5D4 0050a0e3
	ldrh     r0, [r0]                 ; 020BD5D8 b000d0e1
	tst      r0, #0x100               ; 020BD5DC 010c10e3
	beq      .loc_020BD650            ; 020BD5E0 1a00000a
	mov      r0, r8                   ; 020BD5E4 0800a0e1
	bl       Sub_020AD768             ; 020BD5E8 5ec0ffeb
	ldr      r1, [sl, #0x8c]          ; 020BD5EC 8c109ae5
	cmp      r7, #1                   ; 020BD5F0 010057e3
	add      r1, r1, #0x200           ; 020BD5F4 021c81e2
	strh     r0, [r1, #0x1c]          ; 020BD5F8 bc01c1e1
	bne      .loc_020BD614            ; 020BD5FC 0400001a
	ldr      r0, [sl, #0x8c]          ; 020BD600 8c009ae5
	add      r0, r0, #0x200           ; 020BD604 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020BD608 fc01d0e1
	cmp      r0, #1                   ; 020BD60C 010050e3
	b        .loc_020BD62C            ; 020BD610 050000ea
.loc_020BD614:
	cmp      r7, #2                   ; 020BD614 020057e3
	bne      .loc_020BD634            ; 020BD618 0500001a
	ldr      r0, [sl, #0x8c]          ; 020BD61C 8c009ae5
	add      r0, r0, #0x200           ; 020BD620 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020BD624 fc01d0e1
	cmp      r0, #3                   ; 020BD628 030050e3
.loc_020BD62C:
	sublt    r5, sb, #6               ; 020BD62C 065049b2
	b        .loc_020BD650            ; 020BD630 060000ea
.loc_020BD634:
	cmp      r7, #3                   ; 020BD634 030057e3
	bne      .loc_020BD650            ; 020BD638 0400001a
	ldr      r0, [sl, #0x8c]          ; 020BD63C 8c009ae5
	add      r0, r0, #0x200           ; 020BD640 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020BD644 fc01d0e1
	cmp      r0, #5                   ; 020BD648 050050e3
	subne    r5, sb, #6               ; 020BD64C 06504912
.loc_020BD650:
	cmp      r5, #0                   ; 020BD650 000055e3
	bne      .loc_020BD684            ; 020BD654 0a00001a
	ldr      r0, [r6]                 ; 020BD658 000096e5
	ldrsh    r0, [r0, #0x1a]          ; 020BD65C fa01d0e1
	bl       MsgGetStringBank7        ; 020BD660 832301eb
	ldr      r2, [sl, #0x8c]          ; 020BD664 8c209ae5
	mov      r1, #0                   ; 020BD668 0010a0e3
	ldr      r7, [r2, #0x10]          ; 020BD66C 107092e5
	mov      r2, r1                   ; 020BD670 0120a0e1
	str      r4, [sp]                 ; 020BD674 00408de5
	str      r0, [sp, #4]             ; 020BD678 04008de5
	mov      r0, r7                   ; 020BD67C 0700a0e1
	b        .loc_020BD6B4            ; 020BD680 0b0000ea
.loc_020BD684:
	mov      r7, #0x22                ; 020BD684 2270a0e3
	mov      r0, r7                   ; 020BD688 0700a0e1
	bl       Sub_020CA214             ; 020BD68C e03200eb
	bl       MsgGetStringBank7        ; 020BD690 772301eb
	mov      r1, #0                   ; 020BD694 0010a0e3
	ldr      r2, [sl, #0x8c]          ; 020BD698 8c209ae5
	sub      r3, r7, #0x23            ; 020BD69C 233047e2
	ldr      r7, [r2, #0x10]          ; 020BD6A0 107092e5
	mov      r2, r1                   ; 020BD6A4 0120a0e1
	str      r3, [sp]                 ; 020BD6A8 00308de5
	str      r0, [sp, #4]             ; 020BD6AC 04008de5
	mov      r0, r7                   ; 020BD6B0 0700a0e1
.loc_020BD6B4:
	mov      r3, r1                   ; 020BD6B4 0130a0e1
	bl       CanvasDrawText           ; 020BD6B8 ef2effeb
	mov      r0, r7                   ; 020BD6BC 0700a0e1
	bl       CanvasUpload             ; 020BD6C0 f72effeb
	mov      sb, #0                   ; 020BD6C4 0090a0e3
	mov      fp, #1                   ; 020BD6C8 01b0a0e3
	mov      r8, sb                   ; 020BD6CC 0980a0e1
.loc_020BD6D0:
	lsl      r0, sb, #1               ; 020BD6D0 8900a0e1
	bl       Sub_020CA214             ; 020BD6D4 ce3200eb
	mov      r2, r0                   ; 020BD6D8 0020a0e1
	mov      r0, sl                   ; 020BD6DC 0a00a0e1
	mov      r1, fp                   ; 020BD6E0 0b10a0e1
	bl       UiMsgSlotGetString       ; 020BD6E4 962a00eb
	ldr      r2, [sl, #0x8c]          ; 020BD6E8 8c209ae5
	mov      r1, r8                   ; 020BD6EC 0810a0e1
	ldr      r7, [r2]                 ; 020BD6F0 007092e5
	lsl      r2, sb, #4               ; 020BD6F4 0922a0e1
	str      r4, [sp]                 ; 020BD6F8 00408de5
	str      r0, [sp, #4]             ; 020BD6FC 04008de5
	mov      r0, r7                   ; 020BD700 0700a0e1
	mov      r3, r8                   ; 020BD704 0830a0e1
	bl       CanvasDrawText           ; 020BD708 db2effeb
	mov      r0, r7                   ; 020BD70C 0700a0e1
	bl       CanvasUpload             ; 020BD710 e32effeb
	add      r0, sb, #1               ; 020BD714 010089e2
	lsl      r0, r0, #0x10            ; 020BD718 0008a0e1
	asr      sb, r0, #0x10            ; 020BD71C 4098a0e1
	cmp      sb, #3                   ; 020BD720 030059e3
	blt      .loc_020BD6D0            ; 020BD724 e9ffffba
	cmp      r5, #0                   ; 020BD728 000055e3
	mvn      r4, #0                   ; 020BD72C 0040e0e3
	mov      r2, #0                   ; 020BD730 0020a0e3
	bne      .loc_020BD770            ; 020BD734 0d00001a
	ldr      r0, [r6]                 ; 020BD738 000096e5
	mov      r3, #0x10                ; 020BD73C 1030a0e3
	ldrsh    r1, [r0, #8]             ; 020BD740 f810d0e1
	cmp      r1, #0                   ; 020BD744 000051e3
	rsblt    r0, r1, #0               ; 020BD748 000061b2
	lsllt    r0, r0, #0x10            ; 020BD74C 0008a0b1
	asrlt    r1, r0, #0x10            ; 020BD750 4018a0b1
	mov      r0, #8                   ; 020BD754 0800a0e3
	stm      sp, {r0, r2}             ; 020BD758 05008de8
	ldr      r0, [sl, #0x8c]          ; 020BD75C 8c009ae5
	mov      r2, #0x18                ; 020BD760 1820a0e3
	ldr      r0, [r0, #0x14]          ; 020BD764 140090e5
	bl       CanvasDrawNumber         ; 020BD768 8aebffeb
	b        .loc_020BD7A4            ; 020BD76C 0c0000ea
.loc_020BD770:
	mov      r7, #0x10                ; 020BD770 1070a0e3
.loc_020BD774:
	ldr      r0, [sl, #0x8c]          ; 020BD774 8c009ae5
	lsl      r2, r8, #0x13            ; 020BD778 8829a0e1
	ldr      r0, [r0, #0x14]          ; 020BD77C 140090e5
	mov      r1, r7                   ; 020BD780 0710a0e1
	mov      r3, r7                   ; 020BD784 0730a0e1
	asr      r2, r2, #0x10            ; 020BD788 4228a0e1
	bl       Sub_020B8868             ; 020BD78C 35ecffeb
	add      r0, r8, #1               ; 020BD790 010088e2
	lsl      r0, r0, #0x10            ; 020BD794 0008a0e1
	asr      r8, r0, #0x10            ; 020BD798 4088a0e1
	cmp      r8, #4                   ; 020BD79C 040058e3
	blt      .loc_020BD774            ; 020BD7A0 f3ffffba
.loc_020BD7A4:
	ldr      r0, [r6]                 ; 020BD7A4 000096e5
	mov      r7, #0x10                ; 020BD7A8 1070a0e3
	ldrsb    r0, [r0, #5]             ; 020BD7AC d500d0e1
	bl       Sub_020C81B0             ; 020BD7B0 7e2a00eb
	cmp      r0, r4                   ; 020BD7B4 040050e1
	beq      .loc_020BD830            ; 020BD7B8 1c00000a
	cmp      r5, #0                   ; 020BD7BC 000055e3
	bne      .loc_020BD7F8            ; 020BD7C0 0c00001a
	bl       MsgGetStringBank7        ; 020BD7C4 2a2301eb
	ldr      r2, [sl, #0x8c]          ; 020BD7C8 8c209ae5
	mov      r1, #0                   ; 020BD7CC 0010a0e3
	ldr      r7, [r2, #0x14]          ; 020BD7D0 147092e5
	mov      r3, r1                   ; 020BD7D4 0130a0e1
	str      r4, [sp]                 ; 020BD7D8 00408de5
	str      r0, [sp, #4]             ; 020BD7DC 04008de5
	mov      r0, r7                   ; 020BD7E0 0700a0e1
	mov      r2, #0x20                ; 020BD7E4 2020a0e3
	bl       CanvasDrawText           ; 020BD7E8 a32effeb
	mov      r0, r7                   ; 020BD7EC 0700a0e1
	bl       CanvasUpload             ; 020BD7F0 ab2effeb
	b        .loc_020BD830            ; 020BD7F4 0d0000ea
.loc_020BD7F8:
	mov      r8, #0                   ; 020BD7F8 0080a0e3
	mov      r4, #0x20                ; 020BD7FC 2040a0e3
.loc_020BD800:
	ldr      r0, [sl, #0x8c]          ; 020BD800 8c009ae5
	lsl      r2, r8, #0x13            ; 020BD804 8829a0e1
	ldr      r0, [r0, #0x14]          ; 020BD808 140090e5
	mov      r1, r7                   ; 020BD80C 0710a0e1
	mov      r3, r4                   ; 020BD810 0430a0e1
	asr      r2, r2, #0x10            ; 020BD814 4228a0e1
	bl       Sub_020B8868             ; 020BD818 12ecffeb
	add      r0, r8, #1               ; 020BD81C 010088e2
	lsl      r0, r0, #0x10            ; 020BD820 0008a0e1
	asr      r8, r0, #0x10            ; 020BD824 4088a0e1
	cmp      r8, #4                   ; 020BD828 040058e3
	blt      .loc_020BD800            ; 020BD82C f3ffffba
.loc_020BD830:
	cmp      r5, #0                   ; 020BD830 000055e3
	mvn      r4, #0                   ; 020BD834 0040e0e3
	bne      .loc_020BD884            ; 020BD838 1100001a
	ldr      r0, [r6]                 ; 020BD83C 000096e5
	add      r2, sp, #8               ; 020BD840 08208de2
	ldrsb    r1, [r0, #4]             ; 020BD844 d410d0e1
	mov      r0, #4                   ; 020BD848 0400a0e3
	bl       Sub_020C6E30             ; 020BD84C 772500eb
	ldr      r0, [sl, #0x8c]          ; 020BD850 8c009ae5
	ldr      r0, [r0, #0x28]          ; 020BD854 280090e5
	bl       ObjDestroy               ; 020BD858 511dffeb
	mov      r0, #0xa                 ; 020BD85C 0a00a0e3
	bl       Thunk_020CA1F0           ; 020BD860 623200eb
	ldr      r1, [sl, #0x20]          ; 020BD864 20109ae5
	ldr      r2, [sl, #0x2c]          ; 020BD868 2c209ae5
	lsl      r1, r1, #0x10            ; 020BD86C 0118a0e1
	lsl      r2, r2, #0x10            ; 020BD870 0228a0e1
	asr      r1, r1, #0x10            ; 020BD874 4118a0e1
	asr      r2, r2, #0x10            ; 020BD878 4228a0e1
	ldrsh    r3, [sp, #0x1c]          ; 020BD87C fc31dde1
	b        .loc_020BD8C0            ; 020BD880 0e0000ea
.loc_020BD884:
	mov      r0, #0x24                ; 020BD884 2400a0e3
	bl       Sub_020CA214             ; 020BD888 613200eb
	ldr      r1, [sl, #0x8c]          ; 020BD88C 8c109ae5
	mov      r7, r0                   ; 020BD890 0070a0e1
	ldr      r0, [r1, #0x28]          ; 020BD894 280091e5
	bl       ObjDestroy               ; 020BD898 411dffeb
	mov      r0, #0xa                 ; 020BD89C 0a00a0e3
	bl       Thunk_020CA1F0           ; 020BD8A0 523200eb
	ldr      r1, [sl, #0x20]          ; 020BD8A4 20109ae5
	ldr      r2, [sl, #0x2c]          ; 020BD8A8 2c209ae5
	lsl      r1, r1, #0x10            ; 020BD8AC 0118a0e1
	lsl      r2, r2, #0x10            ; 020BD8B0 0228a0e1
	mov      r3, r7                   ; 020BD8B4 0730a0e1
	asr      r1, r1, #0x10            ; 020BD8B8 4118a0e1
	asr      r2, r2, #0x10            ; 020BD8BC 4228a0e1
.loc_020BD8C0:
	bl       ObjCreateFromTemplate    ; 020BD8C0 e9e9ffeb
	ldr      r1, [sl, #0x8c]          ; 020BD8C4 8c109ae5
	mov      sb, #0                   ; 020BD8C8 0090a0e3
	str      r0, [r1, #0x28]          ; 020BD8CC 280081e5
	mov      fp, #1                   ; 020BD8D0 01b0a0e3
	mov      r8, sb                   ; 020BD8D4 0980a0e1
.loc_020BD8D8:
	add      r0, sb, #3               ; 020BD8D8 030089e2
	lsl      r0, r0, #1               ; 020BD8DC 8000a0e1
	bl       Sub_020CA214             ; 020BD8E0 4b3200eb
	mov      r2, r0                   ; 020BD8E4 0020a0e1
	mov      r0, sl                   ; 020BD8E8 0a00a0e1
	mov      r1, fp                   ; 020BD8EC 0b10a0e1
	bl       UiMsgSlotGetString       ; 020BD8F0 132a00eb
	ldr      r2, [sl, #0x8c]          ; 020BD8F4 8c209ae5
	mov      r1, r8                   ; 020BD8F8 0810a0e1
	ldr      r7, [r2, #4]             ; 020BD8FC 047092e5
	lsl      r2, sb, #4               ; 020BD900 0922a0e1
	str      r4, [sp]                 ; 020BD904 00408de5
	str      r0, [sp, #4]             ; 020BD908 04008de5
	mov      r0, r7                   ; 020BD90C 0700a0e1
	mov      r3, r8                   ; 020BD910 0830a0e1
	bl       CanvasDrawText           ; 020BD914 582effeb
	mov      r0, r7                   ; 020BD918 0700a0e1
	bl       CanvasUpload             ; 020BD91C 602effeb
	add      r0, sb, #1               ; 020BD920 010089e2
	lsl      r0, r0, #0x10            ; 020BD924 0008a0e1
	asr      sb, r0, #0x10            ; 020BD928 4098a0e1
	cmp      sb, #3                   ; 020BD92C 030059e3
	blt      .loc_020BD8D8            ; 020BD930 e8ffffba
	cmp      r5, #0                   ; 020BD934 000055e3
	mov      r4, #0                   ; 020BD938 0040a0e3
	bne      .loc_020BD968            ; 020BD93C 0900001a
	mov      r0, #8                   ; 020BD940 0800a0e3
	stm      sp, {r0, r8}             ; 020BD944 01018de8
	ldr      r0, [r6]                 ; 020BD948 000096e5
	ldr      r2, [sl, #0x8c]          ; 020BD94C 8c209ae5
	ldrsh    r1, [r0, #2]             ; 020BD950 f210d0e1
	ldr      r0, [r2, #0x18]          ; 020BD954 180092e5
	mov      r2, #0x18                ; 020BD958 1820a0e3
	mov      r3, #0x10                ; 020BD95C 1030a0e3
	bl       CanvasDrawNumber         ; 020BD960 0cebffeb
	b        .loc_020BD99C            ; 020BD964 0c0000ea
.loc_020BD968:
	mov      r7, #0x10                ; 020BD968 1070a0e3
.loc_020BD96C:
	ldr      r0, [sl, #0x8c]          ; 020BD96C 8c009ae5
	lsl      r2, r8, #0x13            ; 020BD970 8829a0e1
	ldr      r0, [r0, #0x18]          ; 020BD974 180090e5
	mov      r1, r7                   ; 020BD978 0710a0e1
	mov      r3, r7                   ; 020BD97C 0730a0e1
	asr      r2, r2, #0x10            ; 020BD980 4228a0e1
	bl       Sub_020B8868             ; 020BD984 b7ebffeb
	add      r0, r8, #1               ; 020BD988 010088e2
	lsl      r0, r0, #0x10            ; 020BD98C 0008a0e1
	asr      r8, r0, #0x10            ; 020BD990 4088a0e1
	cmp      r8, #4                   ; 020BD994 040058e3
	blt      .loc_020BD96C            ; 020BD998 f3ffffba
.loc_020BD99C:
	cmp      r5, #0                   ; 020BD99C 000055e3
	mov      r7, #0x10                ; 020BD9A0 1070a0e3
	bne      .loc_020BD9D0            ; 020BD9A4 0900001a
	mov      r0, #8                   ; 020BD9A8 0800a0e3
	stm      sp, {r0, r4}             ; 020BD9AC 11008de8
	ldr      r0, [r6]                 ; 020BD9B0 000096e5
	ldr      r2, [sl, #0x8c]          ; 020BD9B4 8c209ae5
	ldrsb    r1, [r0]                 ; 020BD9B8 d010d0e1
	ldr      r0, [r2, #0x18]          ; 020BD9BC 180092e5
	mov      r2, #0x18                ; 020BD9C0 1820a0e3
	mov      r3, #0x20                ; 020BD9C4 2030a0e3
	bl       CanvasDrawNumber         ; 020BD9C8 f2eaffeb
	b        .loc_020BDA10            ; 020BD9CC 0f0000ea
.loc_020BD9D0:
	mov      r8, #0                   ; 020BD9D0 0080a0e3
	mov      r4, #0x20                ; 020BD9D4 2040a0e3
.loc_020BD9D8:
	lsl      r0, r8, #3               ; 020BD9D8 8801a0e1
	ldr      r1, [sl, #0x8c]          ; 020BD9DC 8c109ae5
	add      r0, r0, #0x10            ; 020BD9E0 100080e2
	lsl      r2, r0, #0x10            ; 020BD9E4 0028a0e1
	ldr      r0, [r1, #0x18]          ; 020BD9E8 180091e5
	mov      r1, r7                   ; 020BD9EC 0710a0e1
	mov      r3, r4                   ; 020BD9F0 0430a0e1
	asr      r2, r2, #0x10            ; 020BD9F4 4228a0e1
	bl       Sub_020B8868             ; 020BD9F8 9aebffeb
	add      r0, r8, #1               ; 020BD9FC 010088e2
	lsl      r0, r0, #0x10            ; 020BDA00 0008a0e1
	asr      r8, r0, #0x10            ; 020BDA04 4088a0e1
	cmp      r8, #2                   ; 020BDA08 020058e3
	blt      .loc_020BD9D8            ; 020BDA0C f1ffffba
.loc_020BDA10:
	cmp      r5, #0                   ; 020BDA10 000055e3
	mvn      r4, #0                   ; 020BDA14 0040e0e3
	bne      .loc_020BDA5C            ; 020BDA18 0f00001a
	ldr      r0, [r6]                 ; 020BDA1C 000096e5
	ldr      r2, [sl, #0x8c]          ; 020BDA20 8c209ae5
	ldrsh    r1, [r0, #0x1c]          ; 020BDA24 fc11d0e1
	ldr      r0, [r2, #0x18c]         ; 020BDA28 8c0192e5
	bl       Format_0210659C          ; 020BDA2C da2201eb
	ldr      r2, [sl, #0x8c]          ; 020BDA30 8c209ae5
	mov      r1, #0                   ; 020BDA34 0010a0e3
	ldr      r7, [r2, #8]             ; 020BDA38 087092e5
	mov      r2, r1                   ; 020BDA3C 0120a0e1
	str      r4, [sp]                 ; 020BDA40 00408de5
	str      r0, [sp, #4]             ; 020BDA44 04008de5
	mov      r0, r7                   ; 020BDA48 0700a0e1
	mov      r3, r1                   ; 020BDA4C 0130a0e1
	bl       CanvasDrawText           ; 020BDA50 092effeb
	mov      r0, r7                   ; 020BDA54 0700a0e1
	b        .loc_020BDA98            ; 020BDA58 0e0000ea
.loc_020BDA5C:
	mov      r4, #0x22                ; 020BDA5C 2240a0e3
	mov      r0, r4                   ; 020BDA60 0400a0e1
	bl       Sub_020CA214             ; 020BDA64 ea3100eb
	bl       MsgGetStringBank7        ; 020BDA68 812201eb
	mov      r1, #0                   ; 020BDA6C 0010a0e3
	ldr      r2, [sl, #0x8c]          ; 020BDA70 8c209ae5
	sub      r3, r4, #0x23            ; 020BDA74 233044e2
	ldr      r4, [r2, #8]             ; 020BDA78 084092e5
	mov      r2, r1                   ; 020BDA7C 0120a0e1
	str      r3, [sp]                 ; 020BDA80 00308de5
	str      r0, [sp, #4]             ; 020BDA84 04008de5
	mov      r0, r4                   ; 020BDA88 0400a0e1
	mov      r3, r1                   ; 020BDA8C 0130a0e1
	bl       CanvasDrawText           ; 020BDA90 f92dffeb
	mov      r0, r4                   ; 020BDA94 0400a0e1
.loc_020BDA98:
	bl       CanvasUpload             ; 020BDA98 012effeb
	cmp      r5, #0                   ; 020BDA9C 000055e3
	mov      r0, sl                   ; 020BDAA0 0a00a0e1
	mov      r2, #2                   ; 020BDAA4 0220a0e3
	bne      .loc_020BDABC            ; 020BDAA8 0300001a
	mov      r1, r6                   ; 020BDAAC 0610a0e1
	bl       Sub_020C7C00             ; 020BDAB0 522800eb
	add      sp, sp, #0x24            ; 020BDAB4 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BDAB8 f08fbde8
.loc_020BDABC:
	mov      r1, #0                   ; 020BDABC 0010a0e3
	bl       Sub_020C7C00             ; 020BDAC0 4e2800eb
	add      sp, sp, #0x24            ; 020BDAC4 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BDAC8 f08fbde8


MenuSkillListStart::
; Contains a loop
; arm at 0x020BDACC, 0x39C bytes
; calls: MenuSub_020CA1DC, UiBackgroundLoad, MenuSub_020CA238, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA228, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020BDACC f84f2de9
	sub      sp, sp, #8               ; 020BDAD0 08d04de2
	mov      r6, r0                   ; 020BDAD4 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020BDAD8 8c0096e5
	mov      r7, #0                   ; 020BDADC 0070a0e3
	str      r7, [r0, #0x1d4]         ; 020BDAE0 d47180e5
	ldr      r0, [r6, #0x8c]          ; 020BDAE4 8c0096e5
	mov      r1, r7                   ; 020BDAE8 0710a0e1
	add      r0, r0, #0x100           ; 020BDAEC 010c80e2
	strh     r7, [r0, #0xe8]          ; 020BDAF0 b87ec0e1
	ldr      r0, [r6, #0x8c]          ; 020BDAF4 8c0096e5
	add      r0, r0, #0x100           ; 020BDAF8 010c80e2
	strh     r7, [r0, #0xea]          ; 020BDAFC ba7ec0e1
	ldr      r0, [r6, #0x8c]          ; 020BDB00 8c0096e5
	add      r0, r0, #0x100           ; 020BDB04 010c80e2
	strh     r7, [r0, #0xec]          ; 020BDB08 bc7ec0e1
	ldr      r0, [r6, #0x8c]          ; 020BDB0C 8c0096e5
	add      r0, r0, #0x100           ; 020BDB10 010c80e2
	strh     r7, [r0, #0xee]          ; 020BDB14 be7ec0e1
	ldr      r0, [r6, #0x40]          ; 020BDB18 400096e5
	ldrh     r0, [r0]                 ; 020BDB1C b000d0e1
	tst      r0, #0x100               ; 020BDB20 010c10e3
	bne      .loc_020BDB30            ; 020BDB24 0100001a
	tst      r0, #4                   ; 020BDB28 040010e3
	beq      .loc_020BDB5C            ; 020BDB2C 0a00000a
.loc_020BDB30:
	ldr      r2, [r6, #0x8c]          ; 020BDB30 8c2096e5
	mov      sl, #1                   ; 020BDB34 01a0a0e3
	ldr      r0, [r2, #0x1d4]         ; 020BDB38 d40192e5
	orr      r0, r0, #0x100           ; 020BDB3C 010c80e3
	str      r0, [r2, #0x1d4]         ; 020BDB40 d40182e5
	ldr      r0, [r6, #0x8c]          ; 020BDB44 8c0096e5
	str      r1, [r0, #0x1cc]         ; 020BDB48 cc1180e5
	ldr      r1, [r6, #0x48]          ; 020BDB4C 481096e5
	ldr      r0, [r6, #0x8c]          ; 020BDB50 8c0096e5
	ldrsh    r1, [r1]                 ; 020BDB54 f010d1e1
	b        .loc_020BDBB4            ; 020BDB58 150000ea
.loc_020BDB5C:
	tst      r0, #0x10                ; 020BDB5C 100010e3
	bne      .loc_020BDB6C            ; 020BDB60 0100001a
	tst      r0, #0x20                ; 020BDB64 200010e3
	beq      .loc_020BDB90            ; 020BDB68 0800000a
.loc_020BDB6C:
	ldr      r2, [r6, #0x8c]          ; 020BDB6C 8c2096e5
	mov      sl, #0                   ; 020BDB70 00a0a0e3
	ldr      r0, [r2, #0x1d4]         ; 020BDB74 d40192e5
	sub      r1, sl, #1               ; 020BDB78 01104ae2
	orr      r0, r0, #0x200           ; 020BDB7C 020c80e3
	str      r0, [r2, #0x1d4]         ; 020BDB80 d40182e5
	ldr      r2, [r6, #0x5c]          ; 020BDB84 5c2096e5
	ldr      r0, [r6, #0x8c]          ; 020BDB88 8c0096e5
	b        .loc_020BDBAC            ; 020BDB8C 060000ea
.loc_020BDB90:
	ldr      r1, [r6, #0x44]          ; 020BDB90 441096e5
	ldr      r0, [r6, #0x8c]          ; 020BDB94 8c0096e5
	ldrsh    r2, [r1]                 ; 020BDB98 f020d1e1
	sub      r1, r7, #1               ; 020BDB9C 011047e2
	mov      sl, r7                   ; 020BDBA0 07a0a0e1
	add      r2, r6, r2, lsl #2       ; 020BDBA4 022186e0
	ldr      r2, [r2, #0x74]          ; 020BDBA8 742092e5
.loc_020BDBAC:
	str      r2, [r0, #0x1cc]         ; 020BDBAC cc2180e5
	ldr      r0, [r6, #0x8c]          ; 020BDBB0 8c0096e5
.loc_020BDBB4:
	add      r0, r0, #0x200           ; 020BDBB4 020c80e2
	strh     r1, [r0, #0x1a]          ; 020BDBB8 ba11c0e1
	mov      r5, #0                   ; 020BDBBC 0050a0e3
	mov      r0, r5                   ; 020BDBC0 0500a0e1
	bl       MenuSub_020CA1DC         ; 020BDBC4 843100eb
	mov      r1, r0                   ; 020BDBC8 0010a0e1
	mov      r0, r6                   ; 020BDBCC 0600a0e1
	mov      r2, #1                   ; 020BDBD0 0120a0e3
	bl       UiBackgroundLoad         ; 020BDBD4 9d2800eb
	mvn      r4, #0                   ; 020BDBD8 0040e0e3
.loc_020BDBDC:
	add      r0, r5, #1               ; 020BDBDC 010085e2
	mov      fp, #1                   ; 020BDBE0 01b0a0e3
	bl       MenuSub_020CA238         ; 020BDBE4 933100eb
	str      r4, [sp]                 ; 020BDBE8 00408de5
	str      r4, [sp, #4]             ; 020BDBEC 04408de5
	ldr      r1, [r6, #0x20]          ; 020BDBF0 201096e5
	ldr      r2, [r6, #0x24]          ; 020BDBF4 242096e5
	ldr      r3, [r6, #0x28]          ; 020BDBF8 283096e5
	lsl      r1, r1, #0x10            ; 020BDBFC 0118a0e1
	lsl      r2, r2, #0x10            ; 020BDC00 0228a0e1
	lsl      r3, r3, #0x10            ; 020BDC04 0338a0e1
	asr      r1, r1, #0x10            ; 020BDC08 4118a0e1
	asr      r2, r2, #0x10            ; 020BDC0C 4228a0e1
	asr      r3, r3, #0x10            ; 020BDC10 4338a0e1
	bl       ResourceLoadFromTemplate ; 020BDC14 04e9ffeb
	add      r0, r5, #1               ; 020BDC18 010085e2
	lsl      r0, r0, #0x10            ; 020BDC1C 0008a0e1
	asr      r5, r0, #0x10            ; 020BDC20 4058a0e1
	cmp      r5, #2                   ; 020BDC24 020055e3
	blt      .loc_020BDBDC            ; 020BDC28 ebffffba
	mov      r4, #0                   ; 020BDC2C 0040a0e3
	mov      r0, r4                   ; 020BDC30 0400a0e1
	bl       ResourceRefAcquire       ; 020BDC34 3c2cffeb
.loc_020BDC38:
	mov      r0, r4                   ; 020BDC38 0400a0e1
	bl       MenuSub_020CA228         ; 020BDC3C 793100eb
	ldr      r2, [r6, #0x28]          ; 020BDC40 282096e5
	mov      r1, r0                   ; 020BDC44 0010a0e1
	lsl      r0, r2, #0x10            ; 020BDC48 0208a0e1
	asr      r0, r0, #0x10            ; 020BDC4C 4008a0e1
	str      r0, [sp]                 ; 020BDC50 00008de5
	ldr      r3, [r6, #0x24]          ; 020BDC54 243096e5
	ldr      r0, [r6, #0x8c]          ; 020BDC58 8c0096e5
	ldr      r2, [r6, #0x20]          ; 020BDC5C 202096e5
	sub      r3, r3, #1               ; 020BDC60 013043e2
	lsl      r2, r2, #0x10            ; 020BDC64 0228a0e1
	lsl      r3, r3, #0x10            ; 020BDC68 0338a0e1
	ldr      r0, [r0, r4, lsl #2]     ; 020BDC6C 040190e7
	asr      r2, r2, #0x10            ; 020BDC70 4228a0e1
	asr      r3, r3, #0x10            ; 020BDC74 4338a0e1
	bl       CanvasCreateFromTemplate ; 020BDC78 a8e9ffeb
	ldr      r0, [r6, #0x8c]          ; 020BDC7C 8c0096e5
	ldr      r0, [r0, r4, lsl #2]     ; 020BDC80 040190e7
	bl       CanvasClear              ; 020BDC84 912dffeb
	add      r0, r4, #1               ; 020BDC88 010084e2
	lsl      r0, r0, #0x10            ; 020BDC8C 0008a0e1
	asr      r4, r0, #0x10            ; 020BDC90 4048a0e1
	cmp      r4, #4                   ; 020BDC94 040054e3
	blt      .loc_020BDC38            ; 020BDC98 e6ffffba
	ldr      r0, [r6, #0x34]          ; 020BDC9C 340096e5
	ldr      r1, [r6, #0x4c]          ; 020BDCA0 4c1096e5
	cmp      r0, #0xb                 ; 020BDCA4 0b0050e3
	ldr      r0, [r6, #0x8c]          ; 020BDCA8 8c0096e5
	mov      r4, #0                   ; 020BDCAC 0040a0e3
	ldrsh    r1, [r1]                 ; 020BDCB0 f010d1e1
	add      r0, r0, #0x100           ; 020BDCB4 010c80e2
	bne      .loc_020BDCE0            ; 020BDCB8 0800001a
	strh     r1, [r0, #0xee]          ; 020BDCBC be1ec0e1
	ldr      r0, [r6, #0x8c]          ; 020BDCC0 8c0096e5
	mov      r7, #1                   ; 020BDCC4 0170a0e3
	add      r0, r0, #0x100           ; 020BDCC8 010c80e2
	ldrsh    r1, [r0, #0xee]          ; 020BDCCC fe1ed0e1
	mov      r4, #8                   ; 020BDCD0 0840a0e3
	cmp      r1, #0                   ; 020BDCD4 000051e3
	strheq   r7, [r0, #0xea]          ; 020BDCD8 ba7ec001
	b        .loc_020BDCE4            ; 020BDCDC 000000ea
.loc_020BDCE0:
	strh     r1, [r0, #0xea]          ; 020BDCE0 ba1ec0e1
.loc_020BDCE4:
	ldr      r0, [r6, #0x8c]          ; 020BDCE4 8c0096e5
	mov      r5, #0                   ; 020BDCE8 0050a0e3
	ldr      r0, [r0, #0x1d4]         ; 020BDCEC d40190e5
	mov      r1, r5                   ; 020BDCF0 0510a0e1
	tst      r0, #0x300               ; 020BDCF4 030c10e3
	mov      r0, r6                   ; 020BDCF8 0600a0e1
	movne    r7, #2                   ; 020BDCFC 0270a013
	movne    r4, #8                   ; 020BDD00 0840a013
	bl       UiObjSlotsResetOrFree    ; 020BDD04 902300eb
	mov      r0, r5                   ; 020BDD08 0500a0e1
	bl       Thunk_020CA1F0           ; 020BDD0C 373100eb
	mov      r1, r0                   ; 020BDD10 0010a0e1
	mov      r0, r6                   ; 020BDD14 0600a0e1
	mov      r2, #0xa                 ; 020BDD18 0a20a0e3
	bl       UiCreateObjects          ; 020BDD1C ff2300eb
	mov      r0, r6                   ; 020BDD20 0600a0e1
	mov      r1, fp                   ; 020BDD24 0b10a0e1
	bl       UiMsgSlotLoad            ; 020BDD28 eb2800eb
	add      r0, r7, #0xe             ; 020BDD2C 0e0087e2
	lsl      r0, r0, #1               ; 020BDD30 8000a0e1
	bl       Sub_020CA214             ; 020BDD34 363100eb
	mov      r2, r0                   ; 020BDD38 0020a0e1
	mov      r0, r6                   ; 020BDD3C 0600a0e1
	mov      r1, fp                   ; 020BDD40 0b10a0e1
	bl       UiMsgSlotGetString       ; 020BDD44 fe2800eb
	ldr      r1, [r6, #0x8c]          ; 020BDD48 8c1096e5
	mov      r2, r4                   ; 020BDD4C 0420a0e1
	ldr      r4, [r1, #8]             ; 020BDD50 084091e5
	sub      sb, fp, #2               ; 020BDD54 02904be2
	str      sb, [sp]                 ; 020BDD58 00908de5
	str      r0, [sp, #4]             ; 020BDD5C 04008de5
	mov      r1, r5                   ; 020BDD60 0510a0e1
	mov      r0, r4                   ; 020BDD64 0400a0e1
	mov      r3, r5                   ; 020BDD68 0530a0e1
	bl       CanvasDrawText           ; 020BDD6C 422dffeb
	mov      r0, r4                   ; 020BDD70 0400a0e1
	bl       CanvasUpload             ; 020BDD74 4a2dffeb
	mov      r4, r5                   ; 020BDD78 0540a0e1
.loc_020BDD7C:
	lsl      r7, r5, #1               ; 020BDD7C 8570a0e1
	mov      r0, r7                   ; 020BDD80 0700a0e1
	bl       MenuSub_020CA200         ; 020BDD84 1d3100eb
	mov      r8, r0                   ; 020BDD88 0080a0e1
	add      r0, r7, #1               ; 020BDD8C 010087e2
	bl       MenuSub_020CA200         ; 020BDD90 1a3100eb
	mov      r7, r0                   ; 020BDD94 0070a0e1
	add      r0, r5, #7               ; 020BDD98 070085e2
	lsl      r0, r0, #1               ; 020BDD9C 8000a0e1
	bl       Sub_020CA214             ; 020BDDA0 1b3100eb
	mov      r2, r0                   ; 020BDDA4 0020a0e1
	mov      r0, r6                   ; 020BDDA8 0600a0e1
	mov      r1, fp                   ; 020BDDAC 0b10a0e1
	bl       UiMsgSlotGetString       ; 020BDDB0 e32800eb
	mov      r1, r8                   ; 020BDDB4 0810a0e1
	mov      r2, r7                   ; 020BDDB8 0720a0e1
	ldr      r7, [r6, #0x8c]          ; 020BDDBC 8c7096e5
	mov      r3, r4                   ; 020BDDC0 0430a0e1
	ldr      r7, [r7, #0xc]           ; 020BDDC4 0c7097e5
	str      sb, [sp]                 ; 020BDDC8 00908de5
	str      r0, [sp, #4]             ; 020BDDCC 04008de5
	mov      r0, r7                   ; 020BDDD0 0700a0e1
	bl       CanvasDrawText           ; 020BDDD4 282dffeb
	mov      r0, r7                   ; 020BDDD8 0700a0e1
	bl       CanvasUpload             ; 020BDDDC 302dffeb
	add      r0, r5, #1               ; 020BDDE0 010085e2
	lsl      r0, r0, #0x10            ; 020BDDE4 0008a0e1
	asr      r5, r0, #0x10            ; 020BDDE8 4058a0e1
	cmp      r5, #4                   ; 020BDDEC 040055e3
	blt      .loc_020BDD7C            ; 020BDDF0 e1ffffba
.loc_020BDDF4:
	ldr      r2, [r6, #0x8c]          ; 020BDDF4 8c2096e5
	mov      r0, r6                   ; 020BDDF8 0600a0e1
	str      r4, [sp]                 ; 020BDDFC 00408de5
	add      r1, r2, #0x200           ; 020BDE00 021c82e2
	ldrsh    r3, [r1, #0x1a]          ; 020BDE04 fa31d1e1
	ldr      r2, [r2, #0x1cc]         ; 020BDE08 cc2192e5
	mov      r1, sl                   ; 020BDE0C 0a10a0e1
	bl       MenuSub_020BDEF0         ; 020BDE10 360000eb
	add      r0, r4, #1               ; 020BDE14 010084e2
	lsl      r0, r0, #0x10            ; 020BDE18 0008a0e1
	asr      r4, r0, #0x10            ; 020BDE1C 4048a0e1
	cmp      r4, #4                   ; 020BDE20 040054e3
	blt      .loc_020BDDF4            ; 020BDE24 f2ffffba
	ldr      r2, [r6, #0x8c]          ; 020BDE28 8c2096e5
	mov      r1, sl                   ; 020BDE2C 0a10a0e1
	add      r0, r2, #0x200           ; 020BDE30 020c82e2
	ldrsh    r3, [r0, #0x1a]          ; 020BDE34 fa31d0e1
	ldr      r2, [r2, #0x1cc]         ; 020BDE38 cc2192e5
	mov      r0, #0                   ; 020BDE3C 0000a0e3
	bl       MenuSub_020C7D3C         ; 020BDE40 bd2700eb
	ldr      r1, [r6, #0x8c]          ; 020BDE44 8c1096e5
	add      r1, r1, #0x200           ; 020BDE48 021c81e2
	strh     r0, [r1, #0x18]          ; 020BDE4C b801c1e1
	ldr      r1, [r6, #0x8c]          ; 020BDE50 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020BDE54 d40191e5
	orr      r0, r0, #2               ; 020BDE58 020080e3
	str      r0, [r1, #0x1d4]         ; 020BDE5C d40181e5
	add      sp, sp, #8               ; 020BDE60 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BDE64 f88fbde8


MenuSkillListUpdate::
; General logic (not yet identified)
; arm at 0x020BDE68, 0x24 bytes
; calls: TaskGetCurrent, MenuSub_020BE2C4, MenuSub_020BE5B4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020BDE68 08402de9
	bl       TaskGetCurrent           ; 020BDE6C b3ecfeeb
	ldr      r1, [r0, #0x34]          ; 020BDE70 341090e5
	cmp      r1, #9                   ; 020BDE74 090051e3
	bne      .loc_020BDE84            ; 020BDE78 0100001a
	bl       MenuSub_020BE2C4         ; 020BDE7C 100100eb
	pop      {r3, pc}                 ; 020BDE80 0880bde8
.loc_020BDE84:
	bl       MenuSub_020BE5B4         ; 020BDE84 ca0100eb
	pop      {r3, pc}                 ; 020BDE88 0880bde8


MenuSkillListEnd::
; Contains a loop
; arm at 0x020BDE8C, 0x64 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BDE8C 38402de9
	bl       TaskGetCurrent           ; 020BDE90 aaecfeeb
	mov      r5, r0                   ; 020BDE94 0050a0e1
	mov      r4, #0                   ; 020BDE98 0040a0e3
.loc_020BDE9C:
	ldr      r0, [r5, #0x8c]          ; 020BDE9C 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020BDEA0 040190e7
	bl       CanvasFree               ; 020BDEA4 17e9ffeb
	add      r0, r4, #1               ; 020BDEA8 010084e2
	lsl      r0, r0, #0x10            ; 020BDEAC 0008a0e1
	asr      r4, r0, #0x10            ; 020BDEB0 4048a0e1
	cmp      r4, #4                   ; 020BDEB4 040054e3
	blt      .loc_020BDE9C            ; 020BDEB8 f7ffffba
	mov      r0, #0                   ; 020BDEBC 0000a0e3
	bl       ResourceRefRelease       ; 020BDEC0 b72bffeb
	mov      r4, #1                   ; 020BDEC4 0140a0e3
	mov      r0, r5                   ; 020BDEC8 0500a0e1
	mov      r1, r4                   ; 020BDECC 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020BDED0 1d2300eb
	mov      r0, r5                   ; 020BDED4 0500a0e1
	mov      r1, r4                   ; 020BDED8 0410a0e1
	bl       UiBackgroundFree         ; 020BDEDC 062800eb
	mov      r0, r5                   ; 020BDEE0 0500a0e1
	mov      r1, r4                   ; 020BDEE4 0410a0e1
	bl       UiMsgSlotFree            ; 020BDEE8 8f2800eb
	pop      {r3, r4, r5, pc}         ; 020BDEEC 3880bde8


MenuSub_020BDEF0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020BDEF0, 0x3D4 bytes
; calls: ObjFlagsSet, SpeciesGetInfo, SkillGetRecord, Sub_020AD768, MsgGetString, Sub_020CA214, MsgGetStringBank7, CanvasDrawText ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020BDEF0 f04f2de9
	sub      sp, sp, #0x24            ; 020BDEF4 24d04de2
	mov      sl, r0                   ; 020BDEF8 00a0a0e1
	ldr      sb, [sp, #0x48]          ; 020BDEFC 48909de5
	ldr      r0, [sl, #0x8c]          ; 020BDF00 8c009ae5
	mov      r4, #2                   ; 020BDF04 0240a0e3
	add      r0, r0, sb, lsl #2       ; 020BDF08 090180e0
	mov      r7, r1                   ; 020BDF0C 0170a0e1
	ldr      r0, [r0, #0x28]          ; 020BDF10 280090e5
	mov      r1, r4                   ; 020BDF14 0410a0e1
	mov      r5, r2                   ; 020BDF18 0250a0e1
	mov      r6, r3                   ; 020BDF1C 0360a0e1
	bl       ObjFlagsSet              ; 020BDF20 571cffeb
	ldr      r1, [sl, #0x8c]          ; 020BDF24 8c109ae5
	add      r0, sb, #4               ; 020BDF28 040089e2
	add      r0, r1, r0, lsl #2       ; 020BDF2C 000181e0
	ldr      r0, [r0, #0x28]          ; 020BDF30 280090e5
	mov      r1, r4                   ; 020BDF34 0410a0e1
	bl       ObjFlagsSet              ; 020BDF38 511cffeb
	cmp      r7, #0                   ; 020BDF3C 000057e3
	ldrsheq  r6, [r5, #0xc]           ; 020BDF40 fc60d501
	cmp      r7, #0                   ; 020BDF44 000057e3
	bne      .loc_020BDF64            ; 020BDF48 0500001a
	add      r0, r5, sb, lsl #1       ; 020BDF4C 890085e0
	ldrsh    r0, [r0, #0x46]          ; 020BDF50 f604d0e1
	cmn      r0, #1                   ; 020BDF54 010070e3
	addeq    sp, sp, #0x24            ; 020BDF58 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BDF5C f08fbd08
	b        .loc_020BDF84            ; 020BDF60 070000ea
.loc_020BDF64:
	mov      r0, r6                   ; 020BDF64 0600a0e1
	bl       SpeciesGetInfo           ; 020BDF68 1abaffeb
	ldr      r0, [r0]                 ; 020BDF6C 000090e5
	add      r0, r0, sb, lsl #1       ; 020BDF70 890080e0
	ldrsh    r0, [r0, #0x1e]          ; 020BDF74 fe01d0e1
	cmn      r0, #1                   ; 020BDF78 010070e3
	addeq    sp, sp, #0x24            ; 020BDF7C 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BDF80 f08fbd08
.loc_020BDF84:
	bl       SkillGetRecord           ; 020BDF84 27baffeb
	mov      r7, r0                   ; 020BDF88 0070a0e1
	ldr      r0, [sl, #0x8c]          ; 020BDF8C 8c009ae5
	mov      r4, #5                   ; 020BDF90 0540a0e3
	add      r0, r0, #0x200           ; 020BDF94 020c80e2
	strh     r4, [r0, #0x1c]          ; 020BDF98 bc41c0e1
	ldr      r0, [sl, #0x40]          ; 020BDF9C 40009ae5
	mov      r5, #0                   ; 020BDFA0 0050a0e3
	ldrh     r0, [r0]                 ; 020BDFA4 b000d0e1
	tst      r0, #0x100               ; 020BDFA8 010c10e3
	beq      .loc_020BE01C            ; 020BDFAC 1a00000a
	mov      r0, r6                   ; 020BDFB0 0600a0e1
	bl       Sub_020AD768             ; 020BDFB4 ebbdffeb
	ldr      r1, [sl, #0x8c]          ; 020BDFB8 8c109ae5
	cmp      sb, #1                   ; 020BDFBC 010059e3
	add      r1, r1, #0x200           ; 020BDFC0 021c81e2
	strh     r0, [r1, #0x1c]          ; 020BDFC4 bc01c1e1
	bne      .loc_020BDFE0            ; 020BDFC8 0400001a
	ldr      r0, [sl, #0x8c]          ; 020BDFCC 8c009ae5
	add      r0, r0, #0x200           ; 020BDFD0 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020BDFD4 fc01d0e1
	cmp      r0, #1                   ; 020BDFD8 010050e3
	b        .loc_020BDFF8            ; 020BDFDC 050000ea
.loc_020BDFE0:
	cmp      sb, #2                   ; 020BDFE0 020059e3
	bne      .loc_020BE000            ; 020BDFE4 0500001a
	ldr      r0, [sl, #0x8c]          ; 020BDFE8 8c009ae5
	add      r0, r0, #0x200           ; 020BDFEC 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020BDFF0 fc01d0e1
	cmp      r0, #3                   ; 020BDFF4 030050e3
.loc_020BDFF8:
	sublt    r5, r4, #6               ; 020BDFF8 065044b2
	b        .loc_020BE01C            ; 020BDFFC 060000ea
.loc_020BE000:
	cmp      sb, #3                   ; 020BE000 030059e3
	bne      .loc_020BE01C            ; 020BE004 0400001a
	ldr      r0, [sl, #0x8c]          ; 020BE008 8c009ae5
	add      r0, r0, #0x200           ; 020BE00C 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020BE010 fc01d0e1
	cmp      r0, #5                   ; 020BE014 050050e3
	subne    r5, r4, #6               ; 020BE018 06504412
.loc_020BE01C:
	cmp      r5, #0                   ; 020BE01C 000055e3
	bne      .loc_020BE050            ; 020BE020 0a00001a
	ldr      r1, [r7]                 ; 020BE024 001097e5
	mov      r0, #7                   ; 020BE028 0700a0e3
	ldrsh    r1, [r1, #0x1a]          ; 020BE02C fa11d1e1
	bl       MsgGetString             ; 020BE030 0d9effeb
	mov      r2, #0x18                ; 020BE034 1820a0e3
	mul      r8, sb, r2               ; 020BE038 990208e0
	ldr      r3, [sl, #0x8c]          ; 020BE03C 8c309ae5
	mov      r1, #0                   ; 020BE040 0010a0e3
	ldr      r4, [r3]                 ; 020BE044 004093e5
	sub      r2, r2, #0x19            ; 020BE048 192042e2
	b        .loc_020BE074            ; 020BE04C 080000ea
.loc_020BE050:
	mov      r0, #0x22                ; 020BE050 2200a0e3
	bl       Sub_020CA214             ; 020BE054 6e3000eb
	bl       MsgGetStringBank7        ; 020BE058 052101eb
	mov      r1, #0x18                ; 020BE05C 1810a0e3
	mul      r8, sb, r1               ; 020BE060 990108e0
	ldr      r3, [sl, #0x8c]          ; 020BE064 8c309ae5
	sub      r2, r1, #0x19            ; 020BE068 192041e2
	ldr      r4, [r3]                 ; 020BE06C 004093e5
	mov      r1, #0                   ; 020BE070 0010a0e3
.loc_020BE074:
	str      r2, [sp]                 ; 020BE074 00208de5
	str      r0, [sp, #4]             ; 020BE078 04008de5
	mov      r0, r4                   ; 020BE07C 0400a0e1
	mov      r2, r8                   ; 020BE080 0820a0e1
	mov      r3, r1                   ; 020BE084 0130a0e1
	bl       CanvasDrawText           ; 020BE088 7b2cffeb
	mov      r0, r4                   ; 020BE08C 0400a0e1
	bl       CanvasUpload             ; 020BE090 832cffeb
	cmp      r5, #0                   ; 020BE094 000055e3
	bne      .loc_020BE108            ; 020BE098 1a00001a
	ldr      r0, [r7]                 ; 020BE09C 000097e5
	add      r2, sp, #8               ; 020BE0A0 08208de2
	ldrsb    r1, [r0, #4]             ; 020BE0A4 d410d0e1
	mov      r0, #4                   ; 020BE0A8 0400a0e3
	bl       Sub_020C6E30             ; 020BE0AC 5f2300eb
	ldr      r0, [sl, #0x8c]          ; 020BE0B0 8c009ae5
	add      r4, sb, #4               ; 020BE0B4 044089e2
	add      r0, r0, r4, lsl #2       ; 020BE0B8 040180e0
	ldr      r0, [r0, #0x28]          ; 020BE0BC 280090e5
	bl       ObjDestroy               ; 020BE0C0 371bffeb
	mov      r0, r4                   ; 020BE0C4 0400a0e1
	bl       Thunk_020CA1F0           ; 020BE0C8 483000eb
	ldr      r1, [sl, #0x20]          ; 020BE0CC 20109ae5
	ldr      r2, [sl, #0x2c]          ; 020BE0D0 2c209ae5
	lsl      r1, r1, #0x10            ; 020BE0D4 0118a0e1
	lsl      r2, r2, #0x10            ; 020BE0D8 0228a0e1
	ldrsh    r3, [sp, #0x1c]          ; 020BE0DC fc31dde1
	asr      r1, r1, #0x10            ; 020BE0E0 4118a0e1
	asr      r2, r2, #0x10            ; 020BE0E4 4228a0e1
	bl       ObjCreateFromTemplate    ; 020BE0E8 dfe7ffeb
	ldr      r2, [sl, #0x8c]          ; 020BE0EC 8c209ae5
	mov      r1, #2                   ; 020BE0F0 0210a0e3
	add      r2, r2, r4, lsl #2       ; 020BE0F4 042182e0
	str      r0, [r2, #0x28]          ; 020BE0F8 280082e5
	ldr      r0, [sl, #0x8c]          ; 020BE0FC 8c009ae5
	add      r0, r0, r4, lsl #2       ; 020BE100 040180e0
	b        .loc_020BE168            ; 020BE104 170000ea
.loc_020BE108:
	mov      r0, #0x24                ; 020BE108 2400a0e3
	bl       Sub_020CA214             ; 020BE10C 403000eb
	ldr      r1, [sl, #0x8c]          ; 020BE110 8c109ae5
	add      r6, sb, #4               ; 020BE114 046089e2
	add      r1, r1, r6, lsl #2       ; 020BE118 061181e0
	mov      r4, r0                   ; 020BE11C 0040a0e1
	ldr      r0, [r1, #0x28]          ; 020BE120 280091e5
	bl       ObjDestroy               ; 020BE124 1e1bffeb
	mov      r0, r6                   ; 020BE128 0600a0e1
	bl       Thunk_020CA1F0           ; 020BE12C 2f3000eb
	mov      r3, r4                   ; 020BE130 0430a0e1
	ldr      r1, [sl, #0x20]          ; 020BE134 20109ae5
	ldr      r2, [sl, #0x2c]          ; 020BE138 2c209ae5
	lsl      r1, r1, #0x10            ; 020BE13C 0118a0e1
	asr      r1, r1, #0x10            ; 020BE140 4118a0e1
	lsl      r2, r2, #0x10            ; 020BE144 0228a0e1
	asr      r2, r2, #0x10            ; 020BE148 4228a0e1
	bl       ObjCreateFromTemplate    ; 020BE14C c6e7ffeb
	ldr      r2, [sl, #0x8c]          ; 020BE150 8c209ae5
	mov      r1, #2                   ; 020BE154 0210a0e3
	add      r2, r2, r6, lsl #2       ; 020BE158 062182e0
	str      r0, [r2, #0x28]          ; 020BE15C 280082e5
	ldr      r0, [sl, #0x8c]          ; 020BE160 8c009ae5
	add      r0, r0, r6, lsl #2       ; 020BE164 060180e0
.loc_020BE168:
	ldr      r0, [r0, #0x28]          ; 020BE168 280090e5
	bl       ObjFlagsClear            ; 020BE16C ce1bffeb
	cmp      r5, #0                   ; 020BE170 000055e3
	mov      r2, #0                   ; 020BE174 0020a0e3
	bne      .loc_020BE1B8            ; 020BE178 0e00001a
	ldr      r0, [r7]                 ; 020BE17C 000097e5
	ldrsh    r1, [r0, #8]             ; 020BE180 f810d0e1
	cmp      r1, #0                   ; 020BE184 000051e3
	rsblt    r0, r1, #0               ; 020BE188 000061b2
	lsllt    r0, r0, #0x10            ; 020BE18C 0008a0b1
	asrlt    r1, r0, #0x10            ; 020BE190 4018a0b1
	mov      r0, #8                   ; 020BE194 0800a0e3
	stm      sp, {r0, r2}             ; 020BE198 05008de8
	ldr      r0, [sl, #0x8c]          ; 020BE19C 8c009ae5
	lsl      r2, r8, #0x10            ; 020BE1A0 0828a0e1
	asr      r3, r2, #0x10            ; 020BE1A4 4238a0e1
	ldr      r0, [r0, #4]             ; 020BE1A8 040090e5
	mov      r2, #0x18                ; 020BE1AC 1820a0e3
	bl       CanvasDrawNumber         ; 020BE1B0 f8e8ffeb
	b        .loc_020BE1F8            ; 020BE1B4 0f0000ea
.loc_020BE1B8:
	lsl      r0, r8, #0x10            ; 020BE1B8 0808a0e1
	mov      r6, r2                   ; 020BE1BC 0260a0e1
	asr      r4, r0, #0x10            ; 020BE1C0 4048a0e1
	mov      fp, #0x10                ; 020BE1C4 10b0a0e3
.loc_020BE1C8:
	ldr      r0, [sl, #0x8c]          ; 020BE1C8 8c009ae5
	lsl      r2, r6, #0x13            ; 020BE1CC 8629a0e1
	ldr      r0, [r0, #4]             ; 020BE1D0 040090e5
	mov      r1, fp                   ; 020BE1D4 0b10a0e1
	mov      r3, r4                   ; 020BE1D8 0430a0e1
	asr      r2, r2, #0x10            ; 020BE1DC 4228a0e1
	bl       Sub_020B8868             ; 020BE1E0 a0e9ffeb
	add      r0, r6, #1               ; 020BE1E4 010086e2
	lsl      r0, r0, #0x10            ; 020BE1E8 0008a0e1
	asr      r6, r0, #0x10            ; 020BE1EC 4068a0e1
	cmp      r6, #4                   ; 020BE1F0 040056e3
	blt      .loc_020BE1C8            ; 020BE1F4 f3ffffba
.loc_020BE1F8:
	cmp      r5, #0                   ; 020BE1F8 000055e3
	mov      r0, #0                   ; 020BE1FC 0000a0e3
	bne      .loc_020BE234            ; 020BE200 0b00001a
	mov      r1, #8                   ; 020BE204 0810a0e3
	str      r1, [sp]                 ; 020BE208 00108de5
	str      r0, [sp, #4]             ; 020BE20C 04008de5
	ldr      r0, [r7]                 ; 020BE210 000097e5
	ldr      r3, [sl, #0x8c]          ; 020BE214 8c309ae5
	ldrsh    r1, [r0, #2]             ; 020BE218 f210d0e1
	lsl      r2, r8, #0x10            ; 020BE21C 0828a0e1
	ldr      r0, [r3, #4]             ; 020BE220 040093e5
	asr      r3, r2, #0x10            ; 020BE224 4238a0e1
	mov      r2, #0x60                ; 020BE228 6020a0e3
	bl       CanvasDrawNumber         ; 020BE22C d9e8ffeb
	b        .loc_020BE27C            ; 020BE230 110000ea
.loc_020BE234:
	mov      r4, r0                   ; 020BE234 0040a0e1
	lsl      r0, r8, #0x10            ; 020BE238 0808a0e1
	asr      r6, r0, #0x10            ; 020BE23C 4068a0e1
	mov      r8, #0x10                ; 020BE240 1080a0e3
.loc_020BE244:
	lsl      r0, r4, #3               ; 020BE244 8401a0e1
	ldr      r1, [sl, #0x8c]          ; 020BE248 8c109ae5
	add      r0, r0, #0x48            ; 020BE24C 480080e2
	lsl      r2, r0, #0x10            ; 020BE250 0028a0e1
	ldr      r0, [r1, #4]             ; 020BE254 040091e5
	mov      r1, r8                   ; 020BE258 0810a0e1
	mov      r3, r6                   ; 020BE25C 0630a0e1
	asr      r2, r2, #0x10            ; 020BE260 4228a0e1
	bl       Sub_020B8868             ; 020BE264 7fe9ffeb
	add      r0, r4, #1               ; 020BE268 010084e2
	lsl      r0, r0, #0x10            ; 020BE26C 0008a0e1
	asr      r4, r0, #0x10            ; 020BE270 4048a0e1
	cmp      r4, #4                   ; 020BE274 040054e3
	blt      .loc_020BE244            ; 020BE278 f1ffffba
.loc_020BE27C:
	ldr      r0, [sl, #0x8c]          ; 020BE27C 8c009ae5
	mov      r1, #2                   ; 020BE280 0210a0e3
	add      r0, r0, sb, lsl #2       ; 020BE284 090180e0
	ldr      r0, [r0, #0x28]          ; 020BE288 280090e5
	bl       ObjFlagsClear            ; 020BE28C 861bffeb
	cmp      r5, #0                   ; 020BE290 000055e3
	mov      r0, sl                   ; 020BE294 0a00a0e1
	bne      .loc_020BE2B0            ; 020BE298 0400001a
	mov      r1, r7                   ; 020BE29C 0710a0e1
	mov      r2, sb                   ; 020BE2A0 0920a0e1
	bl       Sub_020C7C00             ; 020BE2A4 552600eb
	add      sp, sp, #0x24            ; 020BE2A8 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BE2AC f08fbde8
.loc_020BE2B0:
	mov      r2, sb                   ; 020BE2B0 0920a0e1
	mov      r1, #0                   ; 020BE2B4 0010a0e3
	bl       Sub_020C7C00             ; 020BE2B8 502600eb
	add      sp, sp, #0x24            ; 020BE2BC 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BE2C0 f08fbde8


MenuSub_020BE2C4::
; General logic (not yet identified)
; arm at 0x020BE2C4, 0x2F0 bytes
; calls: PadGetPressed, PadGetRepeat, MsgWindowIsClosed, UiObjSetFlag2ByHandle, UiFadeOut, MenuSub_020CA24C, TouchFindRectSmall, MenuSub_020BE960 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020BE2C4 f8432de9
	sub      sp, sp, #0x18            ; 020BE2C8 18d04de2
	mov      r4, r0                   ; 020BE2CC 0040a0e1
	ldr      r1, [r4, #0x8c]          ; 020BE2D0 8c1094e5
	mov      r6, #0                   ; 020BE2D4 0060a0e3
	ldr      r0, [r1, #0x1d4]         ; 020BE2D8 d40191e5
	tst      r0, #0x10000000          ; 020BE2DC 010210e3
	addne    sp, sp, #0x18            ; 020BE2E0 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BE2E4 f883bd18
	add      r0, r1, #0x100           ; 020BE2E8 010c81e2
	ldrsh    sb, [r0, #0xea]          ; 020BE2EC fa9ed0e1
	bl       PadGetPressed            ; 020BE2F0 32f0feeb
	mov      r8, r0                   ; 020BE2F4 0080a0e1
	bl       PadGetRepeat             ; 020BE2F8 3cf0feeb
	ldr      r2, [r4, #0x8c]          ; 020BE2FC 8c2094e5
	ldr      r1, [r2, #0x1d4]         ; 020BE300 d41192e5
	tst      r1, #1                   ; 020BE304 010011e3
	beq      .loc_020BE398            ; 020BE308 2200000a
	bl       MsgWindowIsClosed        ; 020BE30C 1572ffeb
	cmp      r0, #1                   ; 020BE310 010050e3
	bne      .loc_020BE4EC            ; 020BE314 7400001a
	ldr      r2, [r4, #0x8c]          ; 020BE318 8c2094e5
	mov      r0, #1                   ; 020BE31C 0100a0e3
	ldr      r1, [r2, #0x1d4]         ; 020BE320 d41192e5
	bic      r1, r1, #1               ; 020BE324 0110c1e3
	str      r1, [r2, #0x1d4]         ; 020BE328 d41182e5
	ldr      r1, [r4, #0x8c]          ; 020BE32C 8c1094e5
	ldr      r1, [r1, #0x48]          ; 020BE330 481091e5
	bl       UiObjSetFlag2ByHandle    ; 020BE334 c92000eb
	ldr      r0, [r4, #0x8c]          ; 020BE338 8c0094e5
	ldr      r0, [r0, #0x1d0]         ; 020BE33C d00190e5
	cmp      r0, #0                   ; 020BE340 000050e3
	bne      .loc_020BE358            ; 020BE344 0300001a
	bl       UiFadeOut                ; 020BE348 f12700eb
	ldr      r0, [r4, #0x8c]          ; 020BE34C 8c0094e5
	mov      r1, #0xb                 ; 020BE350 0b10a0e3
	b        .loc_020BE36C            ; 020BE354 040000ea
.loc_020BE358:
	cmp      r0, #1                   ; 020BE358 010050e3
	bne      .loc_020BE4EC            ; 020BE35C 6200001a
	bl       UiFadeOut                ; 020BE360 eb2700eb
	ldr      r0, [r4, #0x8c]          ; 020BE364 8c0094e5
	mov      r1, #0x39                ; 020BE368 3910a0e3
.loc_020BE36C:
	str      r1, [r0, #0x1d8]         ; 020BE36C d81180e5
	ldr      r1, [r4, #0x40]          ; 020BE370 401094e5
	ldrh     r0, [r1]                 ; 020BE374 b000d1e1
	orr      r0, r0, #0x80            ; 020BE378 800080e3
	strh     r0, [r1]                 ; 020BE37C b000c1e1
	ldr      r0, [r4, #0x8c]          ; 020BE380 8c0094e5
	ldr      r1, [r4, #0x4c]          ; 020BE384 4c1094e5
	add      r0, r0, #0x100           ; 020BE388 010c80e2
	ldrsh    r0, [r0, #0xea]          ; 020BE38C fa0ed0e1
	strh     r0, [r1]                 ; 020BE390 b000c1e1
	b        .loc_020BE4EC            ; 020BE394 540000ea
.loc_020BE398:
	tst      r0, #0x40                ; 020BE398 400010e3
	beq      .loc_020BE3C8            ; 020BE39C 0900000a
	add      r0, r2, #0x100           ; 020BE3A0 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020BE3A4 fa1ed0e1
	sub      r1, r1, #1               ; 020BE3A8 011041e2
	strh     r1, [r0, #0xea]          ; 020BE3AC ba1ec0e1
	ldr      r0, [r4, #0x8c]          ; 020BE3B0 8c0094e5
	add      r0, r0, #0x100           ; 020BE3B4 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020BE3B8 fa1ed0e1
	cmp      r1, #0                   ; 020BE3BC 000051e3
	strhle   r6, [r0, #0xea]          ; 020BE3C0 ba6ec0d1
	b        .loc_020BE400            ; 020BE3C4 0d0000ea
.loc_020BE3C8:
	tst      r0, #0x80                ; 020BE3C8 800010e3
	beq      .loc_020BE400            ; 020BE3CC 0b00000a
	add      r0, r2, #0x100           ; 020BE3D0 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020BE3D4 fa1ed0e1
	add      r1, r1, #1               ; 020BE3D8 011081e2
	strh     r1, [r0, #0xea]          ; 020BE3DC ba1ec0e1
	ldr      r1, [r4, #0x8c]          ; 020BE3E0 8c1094e5
	add      r0, r1, #0x200           ; 020BE3E4 020c81e2
	ldrsh    r2, [r0, #0x18]          ; 020BE3E8 f821d0e1
	add      r1, r1, #0x100           ; 020BE3EC 011c81e2
	ldrsh    r0, [r1, #0xea]          ; 020BE3F0 fa0ed1e1
	sub      r2, r2, #1               ; 020BE3F4 012042e2
	cmp      r0, r2                   ; 020BE3F8 020050e1
	strhge   r2, [r1, #0xea]          ; 020BE3FC ba2ec1a1
.loc_020BE400:
	mov      r7, #0                   ; 020BE400 0070a0e3
	mov      r0, r7                   ; 020BE404 0700a0e1
	bl       MenuSub_020CA24C         ; 020BE408 8f2f00eb
	mov      r5, #5                   ; 020BE40C 0550a0e3
	mov      r1, r0                   ; 020BE410 0010a0e1
	mov      r0, r7                   ; 020BE414 0700a0e1
	mov      r2, r5                   ; 020BE418 0520a0e1
	bl       TouchFindRectSmall       ; 020BE41C ffe9ffeb
	mov      r0, r7                   ; 020BE420 0700a0e1
	bl       MenuSub_020CA24C         ; 020BE424 882f00eb
	mov      r2, r5                   ; 020BE428 0520a0e1
	mov      r1, r0                   ; 020BE42C 0010a0e1
	mov      r5, #1                   ; 020BE430 0150a0e3
	mov      r0, r5                   ; 020BE434 0500a0e1
	bl       TouchFindRectSmall       ; 020BE438 f8e9ffeb
	cmp      r0, #0                   ; 020BE43C 000050e3
	blt      .loc_020BE47C            ; 020BE440 0d0000ba
	ldr      r2, [r4, #0x8c]          ; 020BE444 8c2094e5
	add      r1, r2, #0x200           ; 020BE448 021c82e2
	ldrsh    r1, [r1, #0x18]          ; 020BE44C f811d1e1
	sub      r1, r1, #1               ; 020BE450 011041e2
	lsl      r1, r1, #0x10            ; 020BE454 0118a0e1
	cmp      r0, r1, asr #16          ; 020BE458 410850e1
	bgt      .loc_020BE47C            ; 020BE45C 060000ca
	add      r1, r2, #0x100           ; 020BE460 011c82e2
	strh     r0, [r1, #0xea]          ; 020BE464 ba0ec1e1
	ldr      r1, [r4, #0x8c]          ; 020BE468 8c1094e5
	add      r1, r1, #0x100           ; 020BE46C 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020BE470 fa1ed1e1
	cmp      sb, r1                   ; 020BE474 010059e1
	moveq    r7, r5                   ; 020BE478 0570a001
.loc_020BE47C:
	tst      r8, #1                   ; 020BE47C 010018e3
	bne      .loc_020BE48C            ; 020BE480 0100001a
	cmp      r7, #1                   ; 020BE484 010057e3
	bne      .loc_020BE4B0            ; 020BE488 0800001a
.loc_020BE48C:
	ldr      r0, [r4, #0x8c]          ; 020BE48C 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020BE490 d40190e5
	tst      r0, #0x100               ; 020BE494 010c10e3
	bne      .loc_020BE4C4            ; 020BE498 0900001a
	tst      r0, #0x200               ; 020BE49C 020c10e3
	bne      .loc_020BE4C4            ; 020BE4A0 0700001a
	mov      r0, r4                   ; 020BE4A4 0400a0e1
	bl       MenuSub_020BE960         ; 020BE4A8 2c0100eb
	b        .loc_020BE4C4            ; 020BE4AC 040000ea
.loc_020BE4B0:
	tst      r8, #2                   ; 020BE4B0 020018e3
	bne      .loc_020BE4C0            ; 020BE4B4 0100001a
	cmp      r0, #4                   ; 020BE4B8 040050e3
	bne      .loc_020BE4C4            ; 020BE4BC 0000001a
.loc_020BE4C0:
	mov      r6, #1                   ; 020BE4C0 0160a0e3
.loc_020BE4C4:
	cmp      r6, #0                   ; 020BE4C4 000056e3
	beq      .loc_020BE4EC            ; 020BE4C8 0700000a
	cmp      r6, #1                   ; 020BE4CC 010056e3
	bne      .loc_020BE4EC            ; 020BE4D0 0500001a
	bl       UiFadeOut                ; 020BE4D4 8e2700eb
	ldr      r1, [r4, #0x8c]          ; 020BE4D8 8c1094e5
	mov      r2, #5                   ; 020BE4DC 0520a0e3
	mov      r0, #2                   ; 020BE4E0 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020BE4E4 d82181e5
	bl       SoundEffectPlay          ; 020BE4E8 3937ffeb
.loc_020BE4EC:
	ldr      r1, [r4, #0x8c]          ; 020BE4EC 8c1094e5
	mov      r0, r4                   ; 020BE4F0 0400a0e1
	add      r1, r1, #0x100           ; 020BE4F4 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020BE4F8 fa1ed1e1
	bl       MenuSub_020C6800         ; 020BE4FC bf2000eb
	ldr      r1, [r4, #0x8c]          ; 020BE500 8c1094e5
	add      r0, r1, #0x100           ; 020BE504 010c81e2
	ldrsh    r6, [r0, #0xea]          ; 020BE508 fa6ed0e1
	cmp      sb, r6                   ; 020BE50C 060059e1
	bne      .loc_020BE524            ; 020BE510 0300001a
	ldr      r0, [r1, #0x1d4]         ; 020BE514 d40191e5
	tst      r0, #2                   ; 020BE518 020010e3
	addeq    sp, sp, #0x18            ; 020BE51C 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BE520 f883bd08
.loc_020BE524:
	mov      r5, #0                   ; 020BE524 0050a0e3
	cmp      sb, #1                   ; 020BE528 010059e3
	str      r5, [sp]                 ; 020BE52C 00508de5
	mov      r2, #0                   ; 020BE530 0020a0e3
	cmpne    sb, #3                   ; 020BE534 03005913
	moveq    r2, #2                   ; 020BE538 0220a003
	mov      r0, r4                   ; 020BE53C 0400a0e1
	mov      r1, sb                   ; 020BE540 0910a0e1
	mov      r3, r5                   ; 020BE544 0530a0e1
	str      r5, [sp, #4]             ; 020BE548 04508de5
	bl       MenuSub_020C6868         ; 020BE54C c52000eb
	mov      r1, #0xe                 ; 020BE550 0e10a0e3
	strh     r6, [sp, #0x10]          ; 020BE554 b061cde1
	add      r0, sp, #8               ; 020BE558 08008de2
	str      r1, [sp, #8]             ; 020BE55C 08108de5
	sub      r6, sp, #0xc             ; 020BE560 0c604de2
	ldm      r0, {r0, r1, r2, r3}     ; 020BE564 0f0090e8
	stm      r6, {r0, r1, r2, r3}     ; 020BE568 0f0086e8
	ldr      r0, [r4, #0x1c]          ; 020BE56C 1c0094e5
	ldm      r6, {r1, r2, r3}         ; 020BE570 0e0096e8
	rsb      r0, r0, #1               ; 020BE574 010060e2
	lsl      r0, r0, #0x10            ; 020BE578 0008a0e1
	asr      r0, r0, #0x10            ; 020BE57C 4008a0e1
	bl       Sub_020BBA54             ; 020BE580 33f5ffeb
	ldr      r0, [r4, #0x8c]          ; 020BE584 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020BE588 d40190e5
	tst      r0, #2                   ; 020BE58C 020010e3
	bne      .loc_020BE59C            ; 020BE590 0100001a
	mov      r0, r5                   ; 020BE594 0500a0e1
	bl       SoundEffectPlay          ; 020BE598 0d37ffeb
.loc_020BE59C:
	ldr      r1, [r4, #0x8c]          ; 020BE59C 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020BE5A0 d40191e5
	bic      r0, r0, #2               ; 020BE5A4 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020BE5A8 d40181e5
	add      sp, sp, #0x18            ; 020BE5AC 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BE5B0 f883bde8


MenuSub_020BE5B4::
; General logic (not yet identified)
; arm at 0x020BE5B4, 0x3AC bytes
; calls: PadGetPressed, PadGetRepeat, MenuSub_020CA24C, TouchFindRectSmall, MenuSub_020BEB18, UiFadeOut, SoundEffectPlay, MenuSub_020C6800 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020BE5B4 f84f2de9
	sub      sp, sp, #0x18            ; 020BE5B8 18d04de2
	mov      sl, r0                   ; 020BE5BC 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020BE5C0 8c109ae5
	mov      r4, #0                   ; 020BE5C4 0040a0e3
	ldr      r0, [r1, #0x1d4]         ; 020BE5C8 d40191e5
	mov      fp, #1                   ; 020BE5CC 01b0a0e3
	tst      r0, #0x10000000          ; 020BE5D0 010210e3
	mov      r5, r4                   ; 020BE5D4 0450a0e1
	addne    sp, sp, #0x18            ; 020BE5D8 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BE5DC f88fbd18
	add      r0, r1, #0x100           ; 020BE5E0 010c81e2
	ldrsh    r8, [r0, #0xea]          ; 020BE5E4 fa8ed0e1
	bl       PadGetPressed            ; 020BE5E8 74effeeb
	mov      r6, r0                   ; 020BE5EC 0060a0e1
	bl       PadGetRepeat             ; 020BE5F0 7eeffeeb
	ldr      r2, [sl, #0x8c]          ; 020BE5F4 8c209ae5
	add      r1, r2, #0x200           ; 020BE5F8 021c82e2
	ldrsh    r1, [r1, #0x18]          ; 020BE5FC f811d1e1
	cmp      r1, #1                   ; 020BE600 010051e3
	beq      .loc_020BE7A8            ; 020BE604 6700000a
	tst      r0, #0x40                ; 020BE608 400010e3
	beq      .loc_020BE674            ; 020BE60C 1800000a
	add      r0, r2, #0x100           ; 020BE610 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020BE614 fa1ed0e1
	sub      r1, r1, #1               ; 020BE618 011041e2
	strh     r1, [r0, #0xea]          ; 020BE61C ba1ec0e1
	ldr      r0, [sl, #0x8c]          ; 020BE620 8c009ae5
	add      r0, r0, #0x100           ; 020BE624 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020BE628 fa1ed0e1
	cmp      r1, #0                   ; 020BE62C 000051e3
	strhle   r5, [r0, #0xea]          ; 020BE630 ba5ec0d1
	ldr      r0, [sl, #0x8c]          ; 020BE634 8c009ae5
	add      r0, r0, #0x100           ; 020BE638 010c80e2
	ldrsh    r2, [r0, #0xea]          ; 020BE63C fa2ed0e1
	ldrsh    r1, [r0, #0xee]          ; 020BE640 fe1ed0e1
	cmp      r2, r1                   ; 020BE644 010052e1
	bne      .loc_020BE6F4            ; 020BE648 2900001a
	sub      r1, r2, #1               ; 020BE64C 011042e2
	strh     r1, [r0, #0xea]          ; 020BE650 ba1ec0e1
	ldr      r0, [sl, #0x8c]          ; 020BE654 8c009ae5
	add      r0, r0, #0x100           ; 020BE658 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020BE65C fa1ed0e1
	cmp      r1, #0                   ; 020BE660 000051e3
	ldrshlt  r1, [r0, #0xee]          ; 020BE664 fe1ed0b1
	addlt    r1, r1, #1               ; 020BE668 011081b2
	strhlt   r1, [r0, #0xea]          ; 020BE66C ba1ec0b1
	b        .loc_020BE6F4            ; 020BE670 1f0000ea
.loc_020BE674:
	tst      r0, #0x80                ; 020BE674 800010e3
	beq      .loc_020BE6F4            ; 020BE678 1d00000a
	add      r0, r2, #0x100           ; 020BE67C 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020BE680 fa1ed0e1
	add      r1, r1, #1               ; 020BE684 011081e2
	strh     r1, [r0, #0xea]          ; 020BE688 ba1ec0e1
	ldr      r1, [sl, #0x8c]          ; 020BE68C 8c109ae5
	add      r0, r1, #0x200           ; 020BE690 020c81e2
	ldrsh    r2, [r0, #0x18]          ; 020BE694 f821d0e1
	add      r1, r1, #0x100           ; 020BE698 011c81e2
	ldrsh    r0, [r1, #0xea]          ; 020BE69C fa0ed1e1
	sub      r2, r2, #1               ; 020BE6A0 012042e2
	cmp      r0, r2                   ; 020BE6A4 020050e1
	strhge   r2, [r1, #0xea]          ; 020BE6A8 ba2ec1a1
	ldr      r0, [sl, #0x8c]          ; 020BE6AC 8c009ae5
	add      r0, r0, #0x100           ; 020BE6B0 010c80e2
	ldrsh    r2, [r0, #0xea]          ; 020BE6B4 fa2ed0e1
	ldrsh    r1, [r0, #0xee]          ; 020BE6B8 fe1ed0e1
	cmp      r2, r1                   ; 020BE6BC 010052e1
	bne      .loc_020BE6F4            ; 020BE6C0 0b00001a
	add      r1, r2, #1               ; 020BE6C4 011082e2
	strh     r1, [r0, #0xea]          ; 020BE6C8 ba1ec0e1
	ldr      r0, [sl, #0x8c]          ; 020BE6CC 8c009ae5
	add      r1, r0, #0x200           ; 020BE6D0 021c80e2
	add      r0, r0, #0x100           ; 020BE6D4 010c80e2
	ldrsh    r1, [r1, #0x18]          ; 020BE6D8 f811d1e1
	ldrsh    r2, [r0, #0xea]          ; 020BE6DC fa2ed0e1
	sub      r1, r1, #1               ; 020BE6E0 011041e2
	cmp      r2, r1                   ; 020BE6E4 010052e1
	ldrshgt  r1, [r0, #0xee]          ; 020BE6E8 fe1ed0c1
	subgt    r1, r1, #1               ; 020BE6EC 011041c2
	strhgt   r1, [r0, #0xea]          ; 020BE6F0 ba1ec0c1
.loc_020BE6F4:
	mov      r7, #0                   ; 020BE6F4 0070a0e3
	mov      r0, r7                   ; 020BE6F8 0700a0e1
	bl       MenuSub_020CA24C         ; 020BE6FC d22e00eb
	mov      sb, #5                   ; 020BE700 0590a0e3
	mov      r1, r0                   ; 020BE704 0010a0e1
	mov      r0, r7                   ; 020BE708 0700a0e1
	mov      r2, sb                   ; 020BE70C 0920a0e1
	bl       TouchFindRectSmall       ; 020BE710 42e9ffeb
	mov      r0, r7                   ; 020BE714 0700a0e1
	bl       MenuSub_020CA24C         ; 020BE718 cb2e00eb
	mov      r1, r0                   ; 020BE71C 0010a0e1
	mov      r2, sb                   ; 020BE720 0920a0e1
	mov      r0, fp                   ; 020BE724 0b00a0e1
	bl       TouchFindRectSmall       ; 020BE728 3ce9ffeb
	movs     sb, r0                   ; 020BE72C 0090b0e1
	bmi      .loc_020BE778            ; 020BE730 1000004a
	ldr      r1, [sl, #0x8c]          ; 020BE734 8c109ae5
	add      r0, r1, #0x200           ; 020BE738 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020BE73C f801d0e1
	sub      r0, r0, #1               ; 020BE740 010040e2
	lsl      r0, r0, #0x10            ; 020BE744 0008a0e1
	cmp      sb, r0, asr #16          ; 020BE748 400859e1
	bgt      .loc_020BE778            ; 020BE74C 090000ca
	add      r0, r1, #0x100           ; 020BE750 010c81e2
	ldrsh    r1, [r0, #0xee]          ; 020BE754 fe1ed0e1
	cmp      sb, r1                   ; 020BE758 010059e1
	beq      .loc_020BE778            ; 020BE75C 0500000a
	strh     sb, [r0, #0xea]          ; 020BE760 ba9ec0e1
	ldr      r0, [sl, #0x8c]          ; 020BE764 8c009ae5
	add      r0, r0, #0x100           ; 020BE768 010c80e2
	ldrsh    r0, [r0, #0xea]          ; 020BE76C fa0ed0e1
	cmp      r8, r0                   ; 020BE770 000058e1
	moveq    r7, fp                   ; 020BE774 0b70a001
.loc_020BE778:
	tst      r6, #1                   ; 020BE778 010016e3
	bne      .loc_020BE788            ; 020BE77C 0100001a
	cmp      r7, #1                   ; 020BE780 010057e3
	bne      .loc_020BE7C4            ; 020BE784 0e00001a
.loc_020BE788:
	ldr      r1, [sl, #0x8c]          ; 020BE788 8c109ae5
	mov      r0, sl                   ; 020BE78C 0a00a0e1
	add      r2, r1, #0x100           ; 020BE790 012c81e2
	ldrsh    r1, [r2, #0xea]          ; 020BE794 fa1ed2e1
	ldrsh    r2, [r2, #0xee]          ; 020BE798 fe2ed2e1
	bl       MenuSub_020BEB18         ; 020BE79C dd0000eb
	mov      r5, #2                   ; 020BE7A0 0250a0e3
	b        .loc_020BE7C4            ; 020BE7A4 060000ea
.loc_020BE7A8:
	mov      r0, r5                   ; 020BE7A8 0500a0e1
	bl       MenuSub_020CA24C         ; 020BE7AC a62e00eb
	mov      r1, r0                   ; 020BE7B0 0010a0e1
	mov      r0, fp                   ; 020BE7B4 0b00a0e1
	mov      r2, #5                   ; 020BE7B8 0520a0e3
	bl       TouchFindRectSmall       ; 020BE7BC 17e9ffeb
	mov      sb, r0                   ; 020BE7C0 0090a0e1
.loc_020BE7C4:
	tst      r6, #2                   ; 020BE7C4 020016e3
	bne      .loc_020BE7D4            ; 020BE7C8 0100001a
	cmp      sb, #4                   ; 020BE7CC 040059e3
	bne      .loc_020BE7DC            ; 020BE7D0 0100001a
.loc_020BE7D4:
	cmp      r5, #0                   ; 020BE7D4 000055e3
	moveq    r5, #1                   ; 020BE7D8 0150a003
.loc_020BE7DC:
	cmp      r5, #0                   ; 020BE7DC 000055e3
	beq      .loc_020BE848            ; 020BE7E0 1800000a
	cmp      r5, #1                   ; 020BE7E4 010055e3
	bne      .loc_020BE804            ; 020BE7E8 0500001a
	bl       UiFadeOut                ; 020BE7EC c82600eb
	ldr      r1, [sl, #0x8c]          ; 020BE7F0 8c109ae5
	mov      r2, #9                   ; 020BE7F4 0920a0e3
	mov      r0, #2                   ; 020BE7F8 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020BE7FC d82181e5
	b        .loc_020BE844            ; 020BE800 0f0000ea
.loc_020BE804:
	cmp      r5, #2                   ; 020BE804 020055e3
	bne      .loc_020BE848            ; 020BE808 0e00001a
	bl       UiFadeOut                ; 020BE80C c02600eb
	ldr      r0, [sl, #0x8c]          ; 020BE810 8c009ae5
	mov      r1, #9                   ; 020BE814 0910a0e3
	str      r1, [r0, #0x1d8]         ; 020BE818 d81180e5
	ldr      r2, [sl, #0x40]          ; 020BE81C 40209ae5
	mov      r0, #1                   ; 020BE820 0100a0e3
	ldrh     r1, [r2]                 ; 020BE824 b010d2e1
	orr      r1, r1, #0x80            ; 020BE828 801081e3
	strh     r1, [r2]                 ; 020BE82C b010c2e1
	ldr      r1, [sl, #0x8c]          ; 020BE830 8c109ae5
	ldr      r2, [sl, #0x4c]          ; 020BE834 4c209ae5
	add      r1, r1, #0x100           ; 020BE838 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020BE83C fa1ed1e1
	strh     r1, [r2]                 ; 020BE840 b010c2e1
.loc_020BE844:
	bl       SoundEffectPlay          ; 020BE844 6236ffeb
.loc_020BE848:
	ldr      r1, [sl, #0x8c]          ; 020BE848 8c109ae5
	mov      r0, sl                   ; 020BE84C 0a00a0e1
	add      r1, r1, #0x100           ; 020BE850 011c81e2
	ldrsh    r1, [r1, #0xee]          ; 020BE854 fe1ed1e1
	bl       MenuSub_020C6800         ; 020BE858 e81f00eb
	mov      r3, #0                   ; 020BE85C 0030a0e3
	str      r3, [sp]                 ; 020BE860 00308de5
	mov      r0, #0x1f                ; 020BE864 1f00a0e3
	str      r0, [sp, #4]             ; 020BE868 04008de5
	ldr      r1, [sl, #0x8c]          ; 020BE86C 8c109ae5
	mov      r0, sl                   ; 020BE870 0a00a0e1
	add      r1, r1, #0x100           ; 020BE874 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020BE878 fa1ed1e1
	mov      r2, #1                   ; 020BE87C 0120a0e3
	bl       MenuSub_020C6868         ; 020BE880 f81f00eb
	ldr      r2, [sl, #0x8c]          ; 020BE884 8c209ae5
	add      r0, r2, #0x200           ; 020BE888 020c82e2
	ldrsh    r1, [r0, #0x18]          ; 020BE88C f811d0e1
	add      r0, r2, #0x100           ; 020BE890 010c82e2
	ldrsh    r5, [r0, #0xea]          ; 020BE894 fa5ed0e1
	cmp      r1, #1                   ; 020BE898 010051e3
	addeq    sp, sp, #0x18            ; 020BE89C 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BE8A0 f88fbd08
	cmp      r8, r5                   ; 020BE8A4 050058e1
	bne      .loc_020BE8BC            ; 020BE8A8 0300001a
	ldr      r0, [r2, #0x1d4]         ; 020BE8AC d40192e5
	tst      r0, #2                   ; 020BE8B0 020010e3
	addeq    sp, sp, #0x18            ; 020BE8B4 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BE8B8 f88fbd08
.loc_020BE8BC:
	str      r4, [sp]                 ; 020BE8BC 00408de5
	cmp      r8, #1                   ; 020BE8C0 010058e3
	mov      r2, #0                   ; 020BE8C4 0020a0e3
	cmpne    r8, #3                   ; 020BE8C8 03005813
	moveq    r2, #2                   ; 020BE8CC 0220a003
	mov      r0, sl                   ; 020BE8D0 0a00a0e1
	mov      r1, r8                   ; 020BE8D4 0810a0e1
	mov      r3, r4                   ; 020BE8D8 0430a0e1
	str      r4, [sp, #4]             ; 020BE8DC 04408de5
	bl       MenuSub_020C6868         ; 020BE8E0 e01f00eb
	ldr      r1, [sl, #0x8c]          ; 020BE8E4 8c109ae5
	mov      r0, sl                   ; 020BE8E8 0a00a0e1
	add      r2, r1, #0x100           ; 020BE8EC 012c81e2
	ldrsh    r1, [r2, #0xee]          ; 020BE8F0 fe1ed2e1
	ldrsh    r2, [r2, #0xea]          ; 020BE8F4 fa2ed2e1
	bl       MenuSub_020BEAA8         ; 020BE8F8 6a0000eb
	mov      r1, #0xe                 ; 020BE8FC 0e10a0e3
	strh     r5, [sp, #0x10]          ; 020BE900 b051cde1
	add      r0, sp, #8               ; 020BE904 08008de2
	str      r1, [sp, #8]             ; 020BE908 08108de5
	sub      r5, sp, #0xc             ; 020BE90C 0c504de2
	ldm      r0, {r0, r1, r2, r3}     ; 020BE910 0f0090e8
	stm      r5, {r0, r1, r2, r3}     ; 020BE914 0f0085e8
	ldr      r0, [sl, #0x1c]          ; 020BE918 1c009ae5
	ldm      r5, {r1, r2, r3}         ; 020BE91C 0e0095e8
	rsb      r0, r0, #1               ; 020BE920 010060e2
	lsl      r0, r0, #0x10            ; 020BE924 0008a0e1
	asr      r0, r0, #0x10            ; 020BE928 4008a0e1
	bl       Sub_020BBA54             ; 020BE92C 48f4ffeb
	ldr      r0, [sl, #0x8c]          ; 020BE930 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020BE934 d40190e5
	tst      r0, #2                   ; 020BE938 020010e3
	bne      .loc_020BE948            ; 020BE93C 0100001a
	mov      r0, r4                   ; 020BE940 0400a0e1
	bl       SoundEffectPlay          ; 020BE944 2236ffeb
.loc_020BE948:
	ldr      r1, [sl, #0x8c]          ; 020BE948 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020BE94C d40191e5
	bic      r0, r0, #2               ; 020BE950 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020BE954 d40181e5
	add      sp, sp, #0x18            ; 020BE958 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BE95C f88fbde8


MenuSub_020BE960::
; Contains a loop
; arm at 0x020BE960, 0x148 bytes
; calls: SpeciesGetInfo, SkillGetRecord, MsgGetStringBank7, Sub_020CA214, UiMsgSlotGetString, Sub_020C651C, UiObjSetFlag2ByHandle
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020BE960 f8412de9
	sub      sp, sp, #0x1c            ; 020BE964 1cd04de2
	mov      r8, r0                   ; 020BE968 0080a0e1
	ldr      r1, [r8, #0x8c]          ; 020BE96C 8c1098e5
	mov      r7, #0                   ; 020BE970 0070a0e3
	ldr      r0, [r1, #0x1d4]         ; 020BE974 d40191e5
	tst      r0, #0x100               ; 020BE978 010c10e3
	beq      .loc_020BE9B8            ; 020BE97C 0d00000a
	add      r0, r1, #0x200           ; 020BE980 020c81e2
	ldrsh    r0, [r0, #0x1a]          ; 020BE984 fa01d0e1
	bl       SpeciesGetInfo           ; 020BE988 92b7ffeb
	ldr      r1, [r8, #0x8c]          ; 020BE98C 8c1098e5
	ldr      r2, [r0]                 ; 020BE990 002090e5
	add      r0, r1, #0x100           ; 020BE994 010c81e2
	ldrsh    r0, [r0, #0xea]          ; 020BE998 fa0ed0e1
	sub      r1, r7, #1               ; 020BE99C 011047e2
	add      r0, r2, r0, lsl #1       ; 020BE9A0 800082e0
	ldrsh    r0, [r0, #0x1e]          ; 020BE9A4 fe01d0e1
	cmp      r0, r1                   ; 020BE9A8 010050e1
	addeq    sp, sp, #0x1c            ; 020BE9AC 1cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020BE9B0 f881bd08
	b        .loc_020BE9DC            ; 020BE9B4 080000ea
.loc_020BE9B8:
	add      r0, r1, #0x100           ; 020BE9B8 010c81e2
	ldrsh    r0, [r0, #0xea]          ; 020BE9BC fa0ed0e1
	ldr      r2, [r1, #0x1cc]         ; 020BE9C0 cc2191e5
	sub      r1, r7, #1               ; 020BE9C4 011047e2
	add      r0, r2, r0, lsl #1       ; 020BE9C8 800082e0
	ldrsh    r0, [r0, #0x46]          ; 020BE9CC f604d0e1
	cmp      r0, r1                   ; 020BE9D0 010050e1
	addeq    sp, sp, #0x1c            ; 020BE9D4 1cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020BE9D8 f881bd08
.loc_020BE9DC:
	bl       SkillGetRecord           ; 020BE9DC 91b7ffeb
	ldr      r0, [r0]                 ; 020BE9E0 000090e5
	ldrsh    r0, [r0, #0x1a]          ; 020BE9E4 fa01d0e1
	bl       MsgGetStringBank7        ; 020BE9E8 a11e01eb
	str      r0, [sp, #0xc]           ; 020BE9EC 0c008de5
	mov      r6, #0                   ; 020BE9F0 0060a0e3
	mov      r5, #1                   ; 020BE9F4 0150a0e3
	add      r4, sp, #0xc             ; 020BE9F8 0c408de2
.loc_020BE9FC:
	add      r0, r6, #0xb             ; 020BE9FC 0b0086e2
	lsl      r0, r0, #1               ; 020BEA00 8000a0e1
	bl       Sub_020CA214             ; 020BEA04 022e00eb
	mov      r2, r0                   ; 020BEA08 0020a0e1
	mov      r0, r8                   ; 020BEA0C 0800a0e1
	mov      r1, r5                   ; 020BEA10 0510a0e1
	bl       UiMsgSlotGetString       ; 020BEA14 ca2500eb
	add      r1, r6, #1               ; 020BEA18 011086e2
	add      r2, r4, r6, lsl #2       ; 020BEA1C 062184e0
	lsl      r1, r1, #0x10            ; 020BEA20 0118a0e1
	asr      r6, r1, #0x10            ; 020BEA24 4168a0e1
	str      r0, [r2, #4]             ; 020BEA28 040082e5
	cmp      r6, #3                   ; 020BEA2C 030056e3
	blt      .loc_020BE9FC            ; 020BEA30 f1ffffba
	ldr      r1, [r8, #0x8c]          ; 020BEA34 8c1098e5
	mov      r4, #0                   ; 020BEA38 0040a0e3
	add      r0, r1, #0x200           ; 020BEA3C 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020BEA40 f801d0e1
	add      r3, sp, #0x10            ; 020BEA44 10308de2
	cmp      r0, #1                   ; 020BEA48 010050e3
	ldr      r0, [r1, #0x1d4]         ; 020BEA4C d40191e5
	orrle    r7, r7, #0x800           ; 020BEA50 027b87d3
	tst      r0, #0x100               ; 020BEA54 010c10e3
	orrne    r7, r7, #0x800           ; 020BEA58 027b8713
	orr      r0, r7, #0x10000         ; 020BEA5C 010887e3
	str      r0, [sp]                 ; 020BEA60 00008de5
	str      r4, [sp, #4]             ; 020BEA64 04408de5
	ldr      r0, [r1, #0x48]          ; 020BEA68 480091e5
	mov      r1, #3                   ; 020BEA6C 0310a0e3
	str      r0, [sp, #8]             ; 020BEA70 08008de5
	ldr      r2, [sp, #0xc]           ; 020BEA74 0c209de5
	mov      r0, r8                   ; 020BEA78 0800a0e1
	bl       Sub_020C651C             ; 020BEA7C a61e00eb
	ldr      r2, [r8, #0x8c]          ; 020BEA80 8c2098e5
	mov      r0, r4                   ; 020BEA84 0400a0e1
	ldr      r1, [r2, #0x1d4]         ; 020BEA88 d41192e5
	orr      r1, r1, #1               ; 020BEA8C 011081e3
	str      r1, [r2, #0x1d4]         ; 020BEA90 d41182e5
	ldr      r1, [r8, #0x8c]          ; 020BEA94 8c1098e5
	ldr      r1, [r1, #0x48]          ; 020BEA98 481091e5
	bl       UiObjSetFlag2ByHandle    ; 020BEA9C ef1e00eb
	add      sp, sp, #0x1c            ; 020BEAA0 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020BEAA4 f881bde8


MenuSub_020BEAA8::
; Uses multiply instructions
; arm at 0x020BEAA8, 0x70 bytes
; calls: ObjSetPosition, ObjSetAnim, ObjFlagsClear
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BEAA8 38402de9
	mov      r4, r0                   ; 020BEAAC 0040a0e1
	cmp      r2, r1                   ; 020BEAB0 010052e1
	subgt    r0, r2, r1               ; 020BEAB4 010042c0
	lslgt    r0, r0, #0x10            ; 020BEAB8 0008a0c1
	asrgt    r5, r0, #0x10            ; 020BEABC 4058a0c1
	bgt      .loc_020BEAD8            ; 020BEAC0 040000ca
	cmp      r1, r2                   ; 020BEAC4 020051e1
	subgt    r0, r1, r2               ; 020BEAC8 020041c0
	lslgt    r0, r0, #0x10            ; 020BEACC 0008a0c1
	movgt    r1, r2                   ; 020BEAD0 0210a0c1
	asrgt    r5, r0, #0x10            ; 020BEAD4 4058a0c1
.loc_020BEAD8:
	ldr      r2, [r4, #0x8c]          ; 020BEAD8 8c2094e5
	mov      r0, #0x18                ; 020BEADC 1800a0e3
	smulbb   r1, r1, r0               ; 020BEAE0 810061e1
	ldr      r0, [r2, #0x4c]          ; 020BEAE4 4c0092e5
	add      r2, r1, #0x50            ; 020BEAE8 502081e2
	mov      r1, #0x10                ; 020BEAEC 1010a0e3
	bl       ObjSetPosition           ; 020BEAF0 db18ffeb
	ldr      r0, [r4, #0x8c]          ; 020BEAF4 8c0094e5
	sub      r1, r5, #1               ; 020BEAF8 011045e2
	ldr      r0, [r0, #0x4c]          ; 020BEAFC 4c0090e5
	bl       ObjSetAnim               ; 020BEB00 fe18ffeb
	ldr      r0, [r4, #0x8c]          ; 020BEB04 8c0094e5
	mov      r1, #2                   ; 020BEB08 0210a0e3
	ldr      r0, [r0, #0x4c]          ; 020BEB0C 4c0090e5
	bl       ObjFlagsClear            ; 020BEB10 6519ffeb
	pop      {r3, r4, r5, pc}         ; 020BEB14 3880bde8


MenuSub_020BEB18::
; Leaf function (calls nothing)
; arm at 0x020BEB18, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020BEB18 08402de9
	ldr      r0, [r0, #0x8c]          ; 020BEB1C 8c0090e5
	ldr      lr, [r0, #0x1cc]         ; 020BEB20 cce190e5
	cmp      lr, #0                   ; 020BEB24 00005ee3
	addne    ip, lr, r1, lsl #1       ; 020BEB28 81c08e10
	ldrshne  r3, [ip, #0x46]          ; 020BEB2C f634dc11
	mvnne    r0, #0                   ; 020BEB30 0000e013
	cmpne    r3, r0                   ; 020BEB34 00005311
	addne    r2, lr, r2, lsl #1       ; 020BEB38 82208e10
	ldrshne  r1, [r2, #0x46]          ; 020BEB3C f614d211
	cmpne    r1, r0                   ; 020BEB40 00005111
	strhne   r1, [ip, #0x46]          ; 020BEB44 b614cc11
	strhne   r3, [r2, #0x46]          ; 020BEB48 b634c211
	pop      {r3, pc}                 ; 020BEB4C 0880bde8


MenuTraitInfoStart::
; Contains a loop
; arm at 0x020BEB50, 0x240 bytes
; calls: MenuSub_020CA25C, UiBackgroundLoad, MenuSub_020CA2A4, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA294, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020BEB50 f0412de9
	sub      sp, sp, #8               ; 020BEB54 08d04de2
	mov      r7, r0                   ; 020BEB58 0070a0e1
	ldr      r0, [r7, #0x40]          ; 020BEB5C 400097e5
	mov      r4, #0                   ; 020BEB60 0040a0e3
	ldrh     r0, [r0]                 ; 020BEB64 b000d0e1
	tst      r0, #0x100               ; 020BEB68 010c10e3
	bne      .loc_020BEB78            ; 020BEB6C 0100001a
	tst      r0, #4                   ; 020BEB70 040010e3
	beq      .loc_020BEB98            ; 020BEB74 0700000a
.loc_020BEB78:
	ldr      r0, [r7, #0x8c]          ; 020BEB78 8c0097e5
	mov      r6, #1                   ; 020BEB7C 0160a0e3
	str      r4, [r0, #0x1cc]         ; 020BEB80 cc4180e5
	ldr      r1, [r7, #0x48]          ; 020BEB84 481097e5
	ldr      r0, [r7, #0x8c]          ; 020BEB88 8c0097e5
	ldrsh    r1, [r1]                 ; 020BEB8C f010d1e1
	add      r0, r0, #0x200           ; 020BEB90 020c80e2
	b        .loc_020BEBEC            ; 020BEB94 140000ea
.loc_020BEB98:
	tst      r0, #0x10                ; 020BEB98 100010e3
	bne      .loc_020BEBA8            ; 020BEB9C 0100001a
	tst      r0, #0x20                ; 020BEBA0 200010e3
	beq      .loc_020BEBC4            ; 020BEBA4 0600000a
.loc_020BEBA8:
	ldr      r1, [r7, #0x5c]          ; 020BEBA8 5c1097e5
	ldr      r0, [r7, #0x8c]          ; 020BEBAC 8c0097e5
	mov      r6, #0                   ; 020BEBB0 0060a0e3
	str      r1, [r0, #0x1cc]         ; 020BEBB4 cc1180e5
	ldr      r0, [r7, #0x8c]          ; 020BEBB8 8c0097e5
	sub      r1, r6, #1               ; 020BEBBC 011046e2
	b        .loc_020BEBE8            ; 020BEBC0 080000ea
.loc_020BEBC4:
	ldr      r0, [r7, #0x44]          ; 020BEBC4 440097e5
	mov      r6, r4                   ; 020BEBC8 0460a0e1
	ldrsh    r2, [r0]                 ; 020BEBCC f020d0e1
	ldr      r0, [r7, #0x8c]          ; 020BEBD0 8c0097e5
	sub      r1, r6, #1               ; 020BEBD4 011046e2
	add      r2, r7, r2, lsl #2       ; 020BEBD8 022187e0
	ldr      r2, [r2, #0x74]          ; 020BEBDC 742092e5
	str      r2, [r0, #0x1cc]         ; 020BEBE0 cc2180e5
	ldr      r0, [r7, #0x8c]          ; 020BEBE4 8c0097e5
.loc_020BEBE8:
	add      r0, r0, #0x200           ; 020BEBE8 020c80e2
.loc_020BEBEC:
	strh     r1, [r0, #0x1a]          ; 020BEBEC ba11c0e1
	mov      r5, #0                   ; 020BEBF0 0050a0e3
	mov      r0, r5                   ; 020BEBF4 0500a0e1
	bl       MenuSub_020CA25C         ; 020BEBF8 972d00eb
	mov      r8, #1                   ; 020BEBFC 0180a0e3
	mov      r1, r0                   ; 020BEC00 0010a0e1
	mov      r0, r7                   ; 020BEC04 0700a0e1
	mov      r2, r8                   ; 020BEC08 0820a0e1
	bl       UiBackgroundLoad         ; 020BEC0C 8f2400eb
	mov      r0, r5                   ; 020BEC10 0500a0e1
	bl       MenuSub_020CA2A4         ; 020BEC14 a22d00eb
	sub      r1, r8, #2               ; 020BEC18 021048e2
	str      r1, [sp]                 ; 020BEC1C 00108de5
	str      r1, [sp, #4]             ; 020BEC20 04108de5
	ldr      r1, [r7, #0x20]          ; 020BEC24 201097e5
	ldr      r2, [r7, #0x24]          ; 020BEC28 242097e5
	ldr      r3, [r7, #0x28]          ; 020BEC2C 283097e5
	lsl      r1, r1, #0x10            ; 020BEC30 0118a0e1
	lsl      r2, r2, #0x10            ; 020BEC34 0228a0e1
	lsl      r3, r3, #0x10            ; 020BEC38 0338a0e1
	asr      r1, r1, #0x10            ; 020BEC3C 4118a0e1
	asr      r2, r2, #0x10            ; 020BEC40 4228a0e1
	asr      r3, r3, #0x10            ; 020BEC44 4338a0e1
	bl       ResourceLoadFromTemplate ; 020BEC48 f7e4ffeb
	mov      r0, r5                   ; 020BEC4C 0500a0e1
	bl       ResourceRefAcquire       ; 020BEC50 3528ffeb
	mov      r0, #3                   ; 020BEC54 0300a0e3
	bl       ResourceRefAcquire       ; 020BEC58 3328ffeb
.loc_020BEC5C:
	add      r0, r5, #3               ; 020BEC5C 030085e2
	bl       MenuSub_020CA294         ; 020BEC60 8b2d00eb
	ldr      r2, [r7, #0x28]          ; 020BEC64 282097e5
	mov      r1, r0                   ; 020BEC68 0010a0e1
	lsl      r0, r2, #0x10            ; 020BEC6C 0208a0e1
	asr      r0, r0, #0x10            ; 020BEC70 4008a0e1
	str      r0, [sp]                 ; 020BEC74 00008de5
	ldr      r0, [r7, #0x24]          ; 020BEC78 240097e5
	ldr      r2, [r7, #0x20]          ; 020BEC7C 202097e5
	sub      r0, r0, #1               ; 020BEC80 010040e2
	lsl      r2, r2, #0x10            ; 020BEC84 0228a0e1
	lsl      r3, r0, #0x10            ; 020BEC88 0038a0e1
	ldr      ip, [r7, #0x8c]          ; 020BEC8C 8cc097e5
	asr      r2, r2, #0x10            ; 020BEC90 4228a0e1
	ldr      r0, [ip, r5, lsl #2]     ; 020BEC94 05019ce7
	asr      r3, r3, #0x10            ; 020BEC98 4338a0e1
	bl       CanvasCreateFromTemplate ; 020BEC9C 9fe5ffeb
	ldr      r0, [r7, #0x8c]          ; 020BECA0 8c0097e5
	ldr      r0, [r0, r5, lsl #2]     ; 020BECA4 050190e7
	bl       CanvasClear              ; 020BECA8 8829ffeb
	add      r0, r5, #1               ; 020BECAC 010085e2
	lsl      r0, r0, #0x10            ; 020BECB0 0008a0e1
	asr      r5, r0, #0x10            ; 020BECB4 4058a0e1
	cmp      r5, #3                   ; 020BECB8 030055e3
	blt      .loc_020BEC5C            ; 020BECBC e6ffffba
	mov      r0, r7                   ; 020BECC0 0700a0e1
	mov      r1, #3                   ; 020BECC4 0310a0e3
	mov      r2, #7                   ; 020BECC8 0720a0e3
	bl       MenuSub_020C83D8         ; 020BECCC c12500eb
	mov      r0, r7                   ; 020BECD0 0700a0e1
	mov      r1, r4                   ; 020BECD4 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020BECD8 9b1f00eb
	mov      r0, r4                   ; 020BECDC 0400a0e1
	bl       MenuSub_020CA270         ; 020BECE0 622d00eb
	mov      r5, #1                   ; 020BECE4 0150a0e3
	mov      r1, r0                   ; 020BECE8 0010a0e1
	mov      r0, r7                   ; 020BECEC 0700a0e1
	mov      r2, r5                   ; 020BECF0 0520a0e1
	bl       UiCreateObjects          ; 020BECF4 092000eb
	bl       MsgAllocSlot             ; 020BECF8 329bffeb
	ldr      r2, [r7, #0x8c]          ; 020BECFC 8c2097e5
	mov      r1, r4                   ; 020BED00 0410a0e1
	str      r0, [r2, #0x18c]         ; 020BED04 8c0182e5
	ldr      r0, [r7, #0x8c]          ; 020BED08 8c0097e5
	ldr      r0, [r0, #0x18c]         ; 020BED0C 8c0190e5
	bl       MsgSetupPack4            ; 020BED10 0f1e01eb
	mov      r0, r7                   ; 020BED14 0700a0e1
	mov      r1, r5                   ; 020BED18 0510a0e1
	bl       UiMsgSlotLoad            ; 020BED1C ee2400eb
	mov      r0, r4                   ; 020BED20 0400a0e1
	bl       MenuSub_020CA280         ; 020BED24 552d00eb
	mov      r2, r0                   ; 020BED28 0020a0e1
	mov      r0, r7                   ; 020BED2C 0700a0e1
	mov      r1, r5                   ; 020BED30 0510a0e1
	bl       UiMsgSlotGetString       ; 020BED34 022500eb
	ldr      r2, [r7, #0x8c]          ; 020BED38 8c2097e5
	sub      r3, r5, #2               ; 020BED3C 023045e2
	ldr      r5, [r2, #8]             ; 020BED40 085092e5
	mov      r1, r4                   ; 020BED44 0410a0e1
	str      r3, [sp]                 ; 020BED48 00308de5
	str      r0, [sp, #4]             ; 020BED4C 04008de5
	mov      r2, r4                   ; 020BED50 0420a0e1
	mov      r0, r5                   ; 020BED54 0500a0e1
	mov      r3, r4                   ; 020BED58 0430a0e1
	bl       CanvasDrawText           ; 020BED5C 4629ffeb
	mov      r0, r5                   ; 020BED60 0500a0e1
	bl       CanvasUpload             ; 020BED64 4e29ffeb
	ldr      r3, [r7, #0x8c]          ; 020BED68 8c3097e5
	mov      r1, r6                   ; 020BED6C 0610a0e1
	str      r4, [sp]                 ; 020BED70 00408de5
	ldr      r2, [r3, #0x1cc]         ; 020BED74 cc2193e5
	add      r3, r3, #0x200           ; 020BED78 023c83e2
	ldrsh    r3, [r3, #0x1a]          ; 020BED7C fa31d3e1
	mov      r0, r7                   ; 020BED80 0700a0e1
	bl       Sub_020BEE7C             ; 020BED84 3c0000eb
	add      sp, sp, #8               ; 020BED88 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020BED8C f081bde8


MenuTraitInfoUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020BED90, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020BED90 00c09fe5
	bx       ip                       ; 020BED94 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020BED98


MenuTraitInfoEnd::
; Contains a loop
; arm at 0x020BED9C, 0x78 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, MsgFreeSlot_021065F0, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BED9C 38402de9
	bl       TaskGetCurrent           ; 020BEDA0 e6e8feeb
	mov      r5, r0                   ; 020BEDA4 0050a0e1
	mov      r4, #0                   ; 020BEDA8 0040a0e3
.loc_020BEDAC:
	ldr      r0, [r5, #0x8c]          ; 020BEDAC 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020BEDB0 040190e7
	bl       CanvasFree               ; 020BEDB4 53e5ffeb
	add      r0, r4, #1               ; 020BEDB8 010084e2
	lsl      r0, r0, #0x10            ; 020BEDBC 0008a0e1
	asr      r4, r0, #0x10            ; 020BEDC0 4048a0e1
	cmp      r4, #3                   ; 020BEDC4 030054e3
	blt      .loc_020BEDAC            ; 020BEDC8 f7ffffba
	mov      r0, #0                   ; 020BEDCC 0000a0e3
	bl       ResourceRefRelease       ; 020BEDD0 f327ffeb
	mov      r0, #3                   ; 020BEDD4 0300a0e3
	bl       ResourceRefRelease       ; 020BEDD8 f127ffeb
	mov      r4, #1                   ; 020BEDDC 0140a0e3
	mov      r0, r5                   ; 020BEDE0 0500a0e1
	mov      r1, r4                   ; 020BEDE4 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020BEDE8 571f00eb
	ldr      r0, [r5, #0x8c]          ; 020BEDEC 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020BEDF0 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020BEDF4 fd1d01eb
	mov      r0, r5                   ; 020BEDF8 0500a0e1
	mov      r1, r4                   ; 020BEDFC 0410a0e1
	bl       UiBackgroundFree         ; 020BEE00 3d2400eb
	mov      r0, r5                   ; 020BEE04 0500a0e1
	mov      r1, r4                   ; 020BEE08 0410a0e1
	bl       UiMsgSlotFree            ; 020BEE0C c62400eb
	pop      {r3, r4, r5, pc}         ; 020BEE10 3880bde8


MenuTraitInfoEvent::
; General logic (not yet identified)
; arm at 0x020BEE14, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020BEE14 0f002de9


Sub_020BEE18::
; General logic (not yet identified)
; arm at 0x020BEE18, 0x64 bytes
; calls: Sub_020BEE7C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020BEE18 08402de9
	ldr      r1, [sp, #0xc]           ; 020BEE1C 0c109de5
	cmp      r1, #0xb                 ; 020BEE20 0b0051e3
	popne    {r3, lr}                 ; 020BEE24 0840bd18
	addne    sp, sp, #0x10            ; 020BEE28 10d08d12
	bxne     lr                       ; 020BEE2C 1eff2f11
	ldr      r1, [r0, #0x40]          ; 020BEE30 401090e5
	ldrh     r1, [r1]                 ; 020BEE34 b010d1e1
	tst      r1, #0x100               ; 020BEE38 010c11e3
	bne      .loc_020BEE48            ; 020BEE3C 0100001a
	tst      r1, #4                   ; 020BEE40 040011e3
	beq      .loc_020BEE50            ; 020BEE44 0100000a
.loc_020BEE48:
	mov      r1, #1                   ; 020BEE48 0110a0e3
	b        .loc_020BEE54            ; 020BEE4C 000000ea
.loc_020BEE50:
	mov      r1, #0                   ; 020BEE50 0010a0e3
.loc_020BEE54:
	ldrsh    r2, [sp, #0x14]          ; 020BEE54 f421dde1
	ldr      ip, [r0, #0x8c]          ; 020BEE58 8cc090e5
	str      r2, [sp]                 ; 020BEE5C 00208de5
	add      r2, ip, #0x200           ; 020BEE60 022c8ce2
	ldrsh    r3, [r2, #0x1a]          ; 020BEE64 fa31d2e1
	ldr      r2, [ip, #0x1cc]         ; 020BEE68 cc219ce5
	bl       Sub_020BEE7C             ; 020BEE6C 020000eb
	pop      {r3, lr}                 ; 020BEE70 0840bde8
	add      sp, sp, #0x10            ; 020BEE74 10d08de2
	bx       lr                       ; 020BEE78 1eff2fe1


Sub_020BEE7C::
; Contains a loop
; arm at 0x020BEE7C, 0xC0 bytes
; calls: CanvasClear, CanvasDrawText, CanvasUpload, Sub_020BEF3C, Sub_020BF004
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020BEE7C f0472de9
	sub      sp, sp, #8               ; 020BEE80 08d04de2
	mov      sb, r0                   ; 020BEE84 0090a0e1
	mov      r8, r3                   ; 020BEE88 0380a0e1
	cmp      r1, #0                   ; 020BEE8C 000051e3
	bne      .loc_020BEEA8            ; 020BEE90 0400001a
	cmp      r2, #0                   ; 020BEE94 000052e3
	addeq    sp, sp, #8               ; 020BEE98 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BEE9C f087bd08
	ldrsh    r8, [r2, #0xc]           ; 020BEEA0 fc80d2e1
	b        .loc_020BEEB4            ; 020BEEA4 020000ea
.loc_020BEEA8:
	cmn      r8, #1                   ; 020BEEA8 010078e3
	addeq    sp, sp, #8               ; 020BEEAC 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BEEB0 f087bd08
.loc_020BEEB4:
	mov      r6, #0                   ; 020BEEB4 0060a0e3
	; ptr 0x0215AAA4
	ldr      r7, [pc, #0x78]          ; 020BEEB8 78709fe5
	mvn      r5, #0                   ; 020BEEBC 0050e0e3
	mov      r4, r6                   ; 020BEEC0 0640a0e1
.loc_020BEEC4:
	ldr      r0, [sb, #0x8c]          ; 020BEEC4 8c0099e5
	ldr      r0, [r0, r6, lsl #2]     ; 020BEEC8 060190e7
	bl       CanvasClear              ; 020BEECC ff28ffeb
	ldr      r0, [sb, #0x8c]          ; 020BEED0 8c0099e5
	mov      r1, r4                   ; 020BEED4 0410a0e1
	ldr      sl, [r0, r6, lsl #2]     ; 020BEED8 06a190e7
	mov      r2, r4                   ; 020BEEDC 0420a0e1
	mov      r0, sl                   ; 020BEEE0 0a00a0e1
	mov      r3, r4                   ; 020BEEE4 0430a0e1
	stm      sp, {r5, r7}             ; 020BEEE8 a0008de8
	bl       CanvasDrawText           ; 020BEEEC e228ffeb
	mov      r0, sl                   ; 020BEEF0 0a00a0e1
	bl       CanvasUpload             ; 020BEEF4 ea28ffeb
	add      r0, r6, #1               ; 020BEEF8 010086e2
	lsl      r0, r0, #0x10            ; 020BEEFC 0008a0e1
	asr      r6, r0, #0x10            ; 020BEF00 4068a0e1
	cmp      r6, #2                   ; 020BEF04 020056e3
	blt      .loc_020BEEC4            ; 020BEF08 edffffba
	ldrsh    r2, [sp, #0x28]          ; 020BEF0C f822dde1
	mov      r0, sb                   ; 020BEF10 0900a0e1
	mov      r1, r8                   ; 020BEF14 0810a0e1
	cmp      r2, #4                   ; 020BEF18 040052e3
	bge      .loc_020BEF2C            ; 020BEF1C 020000aa
	bl       Sub_020BEF3C             ; 020BEF20 050000eb
	add      sp, sp, #8               ; 020BEF24 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BEF28 f087bde8
.loc_020BEF2C:
	bl       Sub_020BF004             ; 020BEF2C 340000eb
	add      sp, sp, #8               ; 020BEF30 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BEF34 f087bde8
	.word    0x0215AAA4          ; 020BEF38


Sub_020BEF3C::
; General logic (not yet identified)
; arm at 0x020BEF3C, 0xC8 bytes
; calls: SpeciesGetInfo, TraitGetRecord, MsgGetStringBank7, CanvasDrawText, CanvasUpload, Format_0210659C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020BEF3C f0412de9
	sub      sp, sp, #8               ; 020BEF40 08d04de2
	mov      r4, r0                   ; 020BEF44 0040a0e1
	mov      r0, r1                   ; 020BEF48 0100a0e1
	mov      r5, r2                   ; 020BEF4C 0250a0e1
	bl       SpeciesGetInfo           ; 020BEF50 20b6ffeb
	ldr      r0, [r0]                 ; 020BEF54 000090e5
	mvn      r6, #0                   ; 020BEF58 0060e0e3
	add      r0, r0, r5, lsl #1       ; 020BEF5C 850080e0
	ldrsh    r0, [r0, #0x16]          ; 020BEF60 f601d0e1
	cmp      r0, r6                   ; 020BEF64 060050e1
	addeq    sp, sp, #8               ; 020BEF68 08d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020BEF6C f081bd08
	bl       TraitGetRecord           ; 020BEF70 40b6ffeb
	movs     r7, r0                   ; 020BEF74 0070b0e1
	addeq    sp, sp, #8               ; 020BEF78 08d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020BEF7C f081bd08
	ldr      r0, [r7]                 ; 020BEF80 000097e5
	ldrsh    r0, [r0, #6]             ; 020BEF84 f600d0e1
	bl       MsgGetStringBank7        ; 020BEF88 391d01eb
	ldr      r1, [r4, #0x8c]          ; 020BEF8C 8c1094e5
	mov      r5, #0                   ; 020BEF90 0050a0e3
	ldr      r8, [r1]                 ; 020BEF94 008091e5
	mov      r1, r5                   ; 020BEF98 0510a0e1
	str      r6, [sp]                 ; 020BEF9C 00608de5
	str      r0, [sp, #4]             ; 020BEFA0 04008de5
	mov      r0, r8                   ; 020BEFA4 0800a0e1
	mov      r2, r5                   ; 020BEFA8 0520a0e1
	mov      r3, r5                   ; 020BEFAC 0530a0e1
	bl       CanvasDrawText           ; 020BEFB0 b128ffeb
	mov      r0, r8                   ; 020BEFB4 0800a0e1
	bl       CanvasUpload             ; 020BEFB8 b928ffeb
	ldr      r0, [r7]                 ; 020BEFBC 000097e5
	ldr      r2, [r4, #0x8c]          ; 020BEFC0 8c2094e5
	ldrsh    r1, [r0, #8]             ; 020BEFC4 f810d0e1
	ldr      r0, [r2, #0x18c]         ; 020BEFC8 8c0192e5
	bl       Format_0210659C          ; 020BEFCC 721d01eb
	ldr      r2, [r4, #0x8c]          ; 020BEFD0 8c2094e5
	mov      r1, r5                   ; 020BEFD4 0510a0e1
	ldr      r4, [r2, #4]             ; 020BEFD8 044092e5
	mov      r2, r5                   ; 020BEFDC 0520a0e1
	str      r6, [sp]                 ; 020BEFE0 00608de5
	mov      r3, r5                   ; 020BEFE4 0530a0e1
	str      r0, [sp, #4]             ; 020BEFE8 04008de5
	mov      r0, r4                   ; 020BEFEC 0400a0e1
	bl       CanvasDrawText           ; 020BEFF0 a128ffeb
	mov      r0, r4                   ; 020BEFF4 0400a0e1
	bl       CanvasUpload             ; 020BEFF8 a928ffeb
	add      sp, sp, #8               ; 020BEFFC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020BF000 f081bde8


Sub_020BF004::
; General logic (not yet identified)
; arm at 0x020BF004, 0x188 bytes
; calls: SpeciesGetInfo, TraitGetRecord, MsgGetStringBank7, CanvasDrawText, CanvasUpload, Format_0210659C, Sub_020C6E30, UiMsgSlotGetString
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020BF004 f8412de9
	sub      sp, sp, #0x24            ; 020BF008 24d04de2
	mov      r7, r0                   ; 020BF00C 0070a0e1
	mov      r0, r1                   ; 020BF010 0100a0e1
	mov      r4, r2                   ; 020BF014 0240a0e1
	bl       SpeciesGetInfo           ; 020BF018 eeb5ffeb
	mov      r6, r0                   ; 020BF01C 0060a0e1
	cmp      r4, #4                   ; 020BF020 040054e3
	ldr      r0, [r6]                 ; 020BF024 000096e5
	bne      .loc_020BF0C8            ; 020BF028 2600001a
	ldrsh    r0, [r0, #0x14]          ; 020BF02C f401d0e1
	bl       TraitGetRecord           ; 020BF030 10b6ffeb
	movs     r6, r0                   ; 020BF034 0060b0e1
	addeq    sp, sp, #0x24            ; 020BF038 24d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020BF03C f881bd08
	ldr      r0, [r6]                 ; 020BF040 000096e5
	ldrsh    r0, [r0, #6]             ; 020BF044 f600d0e1
	bl       MsgGetStringBank7        ; 020BF048 091d01eb
	ldr      r1, [r7, #0x8c]          ; 020BF04C 8c1097e5
	mov      r4, #0                   ; 020BF050 0040a0e3
	ldr      r8, [r1]                 ; 020BF054 008091e5
	mvn      r5, #0                   ; 020BF058 0050e0e3
	str      r5, [sp]                 ; 020BF05C 00508de5
	str      r0, [sp, #4]             ; 020BF060 04008de5
	mov      r0, r8                   ; 020BF064 0800a0e1
	mov      r1, r4                   ; 020BF068 0410a0e1
	mov      r2, r4                   ; 020BF06C 0420a0e1
	mov      r3, r4                   ; 020BF070 0430a0e1
	bl       CanvasDrawText           ; 020BF074 8028ffeb
	mov      r0, r8                   ; 020BF078 0800a0e1
	bl       CanvasUpload             ; 020BF07C 8828ffeb
	ldr      r0, [r6]                 ; 020BF080 000096e5
	ldr      r2, [r7, #0x8c]          ; 020BF084 8c2097e5
	ldrsh    r1, [r0, #8]             ; 020BF088 f810d0e1
	ldr      r0, [r2, #0x18c]         ; 020BF08C 8c0192e5
	bl       Format_0210659C          ; 020BF090 411d01eb
	ldr      r2, [r7, #0x8c]          ; 020BF094 8c2097e5
	mov      r1, r4                   ; 020BF098 0410a0e1
	ldr      r6, [r2, #4]             ; 020BF09C 046092e5
	mov      r2, r4                   ; 020BF0A0 0420a0e1
	str      r5, [sp]                 ; 020BF0A4 00508de5
	str      r0, [sp, #4]             ; 020BF0A8 04008de5
	mov      r3, r4                   ; 020BF0AC 0430a0e1
	mov      r0, r6                   ; 020BF0B0 0600a0e1
	bl       CanvasDrawText           ; 020BF0B4 7028ffeb
	mov      r0, r6                   ; 020BF0B8 0600a0e1
	bl       CanvasUpload             ; 020BF0BC 7828ffeb
	add      sp, sp, #0x24            ; 020BF0C0 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020BF0C4 f881bde8
.loc_020BF0C8:
	ldrh     r1, [r0, #0x12]          ; 020BF0C8 b211d0e1
	mov      r5, #6                   ; 020BF0CC 0650a0e3
	add      r2, sp, #8               ; 020BF0D0 08208de2
	lsl      r1, r1, #0x18            ; 020BF0D4 011ca0e1
	mov      r0, r5                   ; 020BF0D8 0500a0e1
	lsr      r1, r1, #0x1b            ; 020BF0DC a11da0e1
	bl       Sub_020C6E30             ; 020BF0E0 521f00eb
	sub      r1, r5, #7               ; 020BF0E4 071045e2
	cmp      r0, r1                   ; 020BF0E8 010050e1
	addeq    sp, sp, #0x24            ; 020BF0EC 24d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020BF0F0 f881bd08
	ldrh     r0, [sp, #0x18]          ; 020BF0F4 b801dde1
	bl       MsgGetStringBank7        ; 020BF0F8 dd1c01eb
	ldr      r1, [r7, #0x8c]          ; 020BF0FC 8c1097e5
	mov      r4, #0                   ; 020BF100 0040a0e3
	ldr      r8, [r1]                 ; 020BF104 008091e5
	sub      r5, r5, #7               ; 020BF108 075045e2
	str      r5, [sp]                 ; 020BF10C 00508de5
	str      r0, [sp, #4]             ; 020BF110 04008de5
	mov      r0, r8                   ; 020BF114 0800a0e1
	mov      r1, r4                   ; 020BF118 0410a0e1
	mov      r2, r4                   ; 020BF11C 0420a0e1
	mov      r3, r4                   ; 020BF120 0430a0e1
	bl       CanvasDrawText           ; 020BF124 5428ffeb
	mov      r0, r8                   ; 020BF128 0800a0e1
	bl       CanvasUpload             ; 020BF12C 5c28ffeb
	ldr      r0, [r6]                 ; 020BF130 000096e5
	ldrh     r0, [r0, #0x12]          ; 020BF134 b201d0e1
	lsl      r0, r0, #0x18            ; 020BF138 000ca0e1
	lsrs     r0, r0, #0x1b            ; 020BF13C a00db0e1
	addeq    sp, sp, #0x24            ; 020BF140 24d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020BF144 f881bd08
	ldrh     r2, [sp, #0x1a]          ; 020BF148 ba21dde1
	mov      r0, r7                   ; 020BF14C 0700a0e1
	mov      r1, #1                   ; 020BF150 0110a0e3
	bl       UiMsgSlotGetString       ; 020BF154 fa2300eb
	ldr      r2, [r7, #0x8c]          ; 020BF158 8c2097e5
	mov      r1, r4                   ; 020BF15C 0410a0e1
	ldr      r6, [r2, #4]             ; 020BF160 046092e5
	mov      r2, r4                   ; 020BF164 0420a0e1
	str      r5, [sp]                 ; 020BF168 00508de5
	str      r0, [sp, #4]             ; 020BF16C 04008de5
	mov      r0, r6                   ; 020BF170 0600a0e1
	mov      r3, r4                   ; 020BF174 0430a0e1
	bl       CanvasDrawText           ; 020BF178 3f28ffeb
	mov      r0, r6                   ; 020BF17C 0600a0e1
	bl       CanvasUpload             ; 020BF180 4728ffeb
	add      sp, sp, #0x24            ; 020BF184 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020BF188 f881bde8


MenuTraitListStart::
; Contains a loop
; arm at 0x020BF18C, 0x340 bytes
; calls: MenuSub_020CA25C, UiBackgroundLoad, MenuSub_020CA2A4, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA294, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020BF18C f8432de9
	sub      sp, sp, #8               ; 020BF190 08d04de2
	mov      r7, r0                   ; 020BF194 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020BF198 8c0097e5
	mov      r6, #0                   ; 020BF19C 0060a0e3
	add      r0, r0, #0x100           ; 020BF1A0 010c80e2
	strh     r6, [r0, #0xe8]          ; 020BF1A4 b86ec0e1
	ldr      r0, [r7, #0x8c]          ; 020BF1A8 8c0097e5
	mov      r3, #0x31                ; 020BF1AC 3130a0e3
	add      r0, r0, #0x100           ; 020BF1B0 010c80e2
	strh     r6, [r0, #0xea]          ; 020BF1B4 ba6ec0e1
	ldr      r0, [r7, #0x8c]          ; 020BF1B8 8c0097e5
	mov      r1, r6                   ; 020BF1BC 0610a0e1
	add      r0, r0, #0x200           ; 020BF1C0 020c80e2
	strh     r3, [r0, #0x1c]          ; 020BF1C4 bc31c0e1
	ldr      r0, [r7, #0x40]          ; 020BF1C8 400097e5
	ldrh     r0, [r0]                 ; 020BF1CC b000d0e1
	tst      r0, #0x100               ; 020BF1D0 010c10e3
	bne      .loc_020BF1E0            ; 020BF1D4 0100001a
	tst      r0, #4                   ; 020BF1D8 040010e3
	beq      .loc_020BF200            ; 020BF1DC 0700000a
.loc_020BF1E0:
	ldr      r0, [r7, #0x8c]          ; 020BF1E0 8c0097e5
	mov      r6, #1                   ; 020BF1E4 0160a0e3
	str      r1, [r0, #0x1cc]         ; 020BF1E8 cc1180e5
	ldr      r1, [r7, #0x48]          ; 020BF1EC 481097e5
	ldr      r0, [r7, #0x8c]          ; 020BF1F0 8c0097e5
	ldrsh    r1, [r1]                 ; 020BF1F4 f010d1e1
	add      r0, r0, #0x200           ; 020BF1F8 020c80e2
	b        .loc_020BF250            ; 020BF1FC 130000ea
.loc_020BF200:
	tst      r0, #0x10                ; 020BF200 100010e3
	bne      .loc_020BF210            ; 020BF204 0100001a
	tst      r0, #0x20                ; 020BF208 200010e3
	beq      .loc_020BF22C            ; 020BF20C 0600000a
.loc_020BF210:
	ldr      r1, [r7, #0x5c]          ; 020BF210 5c1097e5
	ldr      r0, [r7, #0x8c]          ; 020BF214 8c0097e5
	mov      r6, #0                   ; 020BF218 0060a0e3
	str      r1, [r0, #0x1cc]         ; 020BF21C cc1180e5
	ldr      r0, [r7, #0x8c]          ; 020BF220 8c0097e5
	sub      r1, r6, #1               ; 020BF224 011046e2
	b        .loc_020BF24C            ; 020BF228 070000ea
.loc_020BF22C:
	ldr      r1, [r7, #0x44]          ; 020BF22C 441097e5
	ldr      r0, [r7, #0x8c]          ; 020BF230 8c0097e5
	ldrsh    r2, [r1]                 ; 020BF234 f020d1e1
	sub      r1, r3, #0x32            ; 020BF238 321043e2
	add      r2, r7, r2, lsl #2       ; 020BF23C 022187e0
	ldr      r2, [r2, #0x74]          ; 020BF240 742092e5
	str      r2, [r0, #0x1cc]         ; 020BF244 cc2180e5
	ldr      r0, [r7, #0x8c]          ; 020BF248 8c0097e5
.loc_020BF24C:
	add      r0, r0, #0x200           ; 020BF24C 020c80e2
.loc_020BF250:
	strh     r1, [r0, #0x1a]          ; 020BF250 ba11c0e1
	mov      r5, #0                   ; 020BF254 0050a0e3
	mov      r0, r5                   ; 020BF258 0500a0e1
	bl       MenuSub_020CA25C         ; 020BF25C fe2b00eb
	mov      r1, r0                   ; 020BF260 0010a0e1
	mov      r0, r7                   ; 020BF264 0700a0e1
	mov      r2, #1                   ; 020BF268 0120a0e3
	bl       UiBackgroundLoad         ; 020BF26C f72200eb
	mvn      r4, #0                   ; 020BF270 0040e0e3
.loc_020BF274:
	add      r0, r5, #1               ; 020BF274 010085e2
	bl       MenuSub_020CA2A4         ; 020BF278 092c00eb
	str      r4, [sp]                 ; 020BF27C 00408de5
	str      r4, [sp, #4]             ; 020BF280 04408de5
	ldr      r1, [r7, #0x20]          ; 020BF284 201097e5
	ldr      r2, [r7, #0x24]          ; 020BF288 242097e5
	ldr      r3, [r7, #0x28]          ; 020BF28C 283097e5
	lsl      r1, r1, #0x10            ; 020BF290 0118a0e1
	lsl      r2, r2, #0x10            ; 020BF294 0228a0e1
	lsl      r3, r3, #0x10            ; 020BF298 0338a0e1
	asr      r1, r1, #0x10            ; 020BF29C 4118a0e1
	asr      r2, r2, #0x10            ; 020BF2A0 4228a0e1
	asr      r3, r3, #0x10            ; 020BF2A4 4338a0e1
	bl       ResourceLoadFromTemplate ; 020BF2A8 5fe3ffeb
	add      r0, r5, #1               ; 020BF2AC 010085e2
	lsl      r0, r0, #0x10            ; 020BF2B0 0008a0e1
	asr      r5, r0, #0x10            ; 020BF2B4 4058a0e1
	cmp      r5, #2                   ; 020BF2B8 020055e3
	blt      .loc_020BF274            ; 020BF2BC ecffffba
	mov      r4, #0                   ; 020BF2C0 0040a0e3
	mov      r0, r4                   ; 020BF2C4 0400a0e1
	bl       ResourceRefAcquire       ; 020BF2C8 9726ffeb
	mov      r0, #3                   ; 020BF2CC 0300a0e3
	bl       ResourceRefAcquire       ; 020BF2D0 9526ffeb
.loc_020BF2D4:
	mov      r0, r4                   ; 020BF2D4 0400a0e1
	bl       MenuSub_020CA294         ; 020BF2D8 ed2b00eb
	ldr      r2, [r7, #0x28]          ; 020BF2DC 282097e5
	mov      r1, r0                   ; 020BF2E0 0010a0e1
	lsl      r0, r2, #0x10            ; 020BF2E4 0208a0e1
	asr      r0, r0, #0x10            ; 020BF2E8 4008a0e1
	str      r0, [sp]                 ; 020BF2EC 00008de5
	ldr      r0, [r7, #0x24]          ; 020BF2F0 240097e5
	ldr      r5, [r7, #0x8c]          ; 020BF2F4 8c5097e5
	ldr      r2, [r7, #0x20]          ; 020BF2F8 202097e5
	sub      r0, r0, #1               ; 020BF2FC 010040e2
	lsl      r2, r2, #0x10            ; 020BF300 0228a0e1
	lsl      r3, r0, #0x10            ; 020BF304 0038a0e1
	ldr      r0, [r5, r4, lsl #2]     ; 020BF308 040195e7
	asr      r2, r2, #0x10            ; 020BF30C 4228a0e1
	asr      r3, r3, #0x10            ; 020BF310 4338a0e1
	bl       CanvasCreateFromTemplate ; 020BF314 01e4ffeb
	ldr      r0, [r7, #0x8c]          ; 020BF318 8c0097e5
	ldr      r0, [r0, r4, lsl #2]     ; 020BF31C 040190e7
	bl       CanvasClear              ; 020BF320 ea27ffeb
	add      r0, r4, #1               ; 020BF324 010084e2
	lsl      r0, r0, #0x10            ; 020BF328 0008a0e1
	asr      r4, r0, #0x10            ; 020BF32C 4048a0e1
	cmp      r4, #3                   ; 020BF330 030054e3
	blt      .loc_020BF2D4            ; 020BF334 e6ffffba
	mov      r0, r7                   ; 020BF338 0700a0e1
	mov      r1, #3                   ; 020BF33C 0310a0e3
	mov      r2, #7                   ; 020BF340 0720a0e3
	bl       MenuSub_020C83D8         ; 020BF344 232400eb
	mov      r5, #0                   ; 020BF348 0050a0e3
	mov      r0, r7                   ; 020BF34C 0700a0e1
	mov      r1, r5                   ; 020BF350 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020BF354 fc1d00eb
	mov      r4, #1                   ; 020BF358 0140a0e3
	mov      r0, r4                   ; 020BF35C 0400a0e1
	bl       MenuSub_020CA270         ; 020BF360 c22b00eb
	mov      r1, r0                   ; 020BF364 0010a0e1
	mov      r0, r7                   ; 020BF368 0700a0e1
	mov      r2, r4                   ; 020BF36C 0420a0e1
	bl       UiCreateObjects          ; 020BF370 6a1e00eb
	mov      r0, r7                   ; 020BF374 0700a0e1
	mov      r1, r4                   ; 020BF378 0410a0e1
	bl       UiMsgSlotLoad            ; 020BF37C 562300eb
	mov      r8, #0xa                 ; 020BF380 0a80a0e3
	mov      r0, r8                   ; 020BF384 0800a0e1
	bl       MenuSub_020CA280         ; 020BF388 bc2b00eb
	mov      r2, r0                   ; 020BF38C 0020a0e1
	mov      r0, r7                   ; 020BF390 0700a0e1
	mov      r1, r4                   ; 020BF394 0410a0e1
	bl       UiMsgSlotGetString       ; 020BF398 692300eb
	sub      r8, r8, #0xb             ; 020BF39C 0b8048e2
	ldr      r2, [r7, #0x8c]          ; 020BF3A0 8c2097e5
	mov      r1, r5                   ; 020BF3A4 0510a0e1
	ldr      sb, [r2]                 ; 020BF3A8 009092e5
	mov      r2, #0x48                ; 020BF3AC 4820a0e3
	str      r8, [sp]                 ; 020BF3B0 00808de5
	str      r0, [sp, #4]             ; 020BF3B4 04008de5
	mov      r0, sb                   ; 020BF3B8 0900a0e1
	mov      r3, r5                   ; 020BF3BC 0530a0e1
	bl       CanvasDrawText           ; 020BF3C0 ad27ffeb
	mov      r0, sb                   ; 020BF3C4 0900a0e1
	bl       CanvasUpload             ; 020BF3C8 b527ffeb
	mov      r0, #0xc                 ; 020BF3CC 0c00a0e3
	bl       MenuSub_020CA280         ; 020BF3D0 aa2b00eb
	mov      r2, r0                   ; 020BF3D4 0020a0e1
	mov      r0, r7                   ; 020BF3D8 0700a0e1
	mov      r1, r4                   ; 020BF3DC 0410a0e1
	bl       UiMsgSlotGetString       ; 020BF3E0 572300eb
	ldr      r2, [r7, #0x8c]          ; 020BF3E4 8c2097e5
	mov      r1, r5                   ; 020BF3E8 0510a0e1
	ldr      sb, [r2]                 ; 020BF3EC 009092e5
	mov      r2, #0x60                ; 020BF3F0 6020a0e3
	str      r8, [sp]                 ; 020BF3F4 00808de5
	str      r0, [sp, #4]             ; 020BF3F8 04008de5
	mov      r0, sb                   ; 020BF3FC 0900a0e1
	mov      r3, r5                   ; 020BF400 0530a0e1
	bl       CanvasDrawText           ; 020BF404 9c27ffeb
	mov      r0, sb                   ; 020BF408 0900a0e1
	bl       CanvasUpload             ; 020BF40C a427ffeb
	mov      r0, #0xe                 ; 020BF410 0e00a0e3
	bl       MenuSub_020CA280         ; 020BF414 992b00eb
	mov      r2, r0                   ; 020BF418 0020a0e1
	mov      r0, r7                   ; 020BF41C 0700a0e1
	mov      r1, r4                   ; 020BF420 0410a0e1
	bl       UiMsgSlotGetString       ; 020BF424 462300eb
	ldr      r2, [r7, #0x8c]          ; 020BF428 8c2097e5
	mov      r1, r5                   ; 020BF42C 0510a0e1
	ldr      sb, [r2, #8]             ; 020BF430 089092e5
	mov      r2, r5                   ; 020BF434 0520a0e1
	str      r8, [sp]                 ; 020BF438 00808de5
	str      r0, [sp, #4]             ; 020BF43C 04008de5
	mov      r0, sb                   ; 020BF440 0900a0e1
	mov      r3, r5                   ; 020BF444 0530a0e1
	bl       CanvasDrawText           ; 020BF448 8b27ffeb
	mov      r0, sb                   ; 020BF44C 0900a0e1
	bl       CanvasUpload             ; 020BF450 9327ffeb
	mov      r0, r4                   ; 020BF454 0400a0e1
	ldr      r3, [r7, #0x8c]          ; 020BF458 8c3097e5
	mov      r1, r6                   ; 020BF45C 0610a0e1
	ldr      r2, [r3, #0x1cc]         ; 020BF460 cc2193e5
	add      r3, r3, #0x200           ; 020BF464 023c83e2
	ldrsh    r3, [r3, #0x1a]          ; 020BF468 fa31d3e1
	bl       MenuSub_020C7D3C         ; 020BF46C 322200eb
	cmp      r0, #0                   ; 020BF470 000050e3
	ble      .loc_020BF4A8            ; 020BF474 0b0000da
.loc_020BF478:
	ldr      r2, [r7, #0x8c]          ; 020BF478 8c2097e5
	lsl      r1, r4, r5               ; 020BF47C 1415a0e1
	add      r2, r2, #0x200           ; 020BF480 022c82e2
	ldrsh    ip, [r2, #0x1c]          ; 020BF484 fcc1d2e1
	lsl      r1, r1, #0x10            ; 020BF488 0118a0e1
	add      r3, r5, #1               ; 020BF48C 013085e2
	lsl      r3, r3, #0x10            ; 020BF490 0338a0e1
	orr      r1, ip, r1, asr #16      ; 020BF494 41188ce1
	strh     r1, [r2, #0x1c]          ; 020BF498 bc11c2e1
	cmp      r0, r3, asr #16          ; 020BF49C 430850e1
	asr      r5, r3, #0x10            ; 020BF4A0 4358a0e1
	bgt      .loc_020BF478            ; 020BF4A4 f3ffffca
.loc_020BF4A8:
	ldr      r2, [r7, #0x8c]          ; 020BF4A8 8c2097e5
	mov      r0, r7                   ; 020BF4AC 0700a0e1
	add      r1, r2, #0x200           ; 020BF4B0 021c82e2
	ldrsh    r3, [r1, #0x1a]          ; 020BF4B4 fa31d1e1
	ldr      r2, [r2, #0x1cc]         ; 020BF4B8 cc2192e5
	mov      r1, r6                   ; 020BF4BC 0610a0e1
	bl       MenuSub_020BF548         ; 020BF4C0 200000eb
	add      sp, sp, #8               ; 020BF4C4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BF4C8 f883bde8


MenuTraitListUpdate::
; General logic (not yet identified)
; arm at 0x020BF4CC, 0x10 bytes
; calls: TaskGetCurrent, MenuSub_020BF6F8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020BF4CC 08402de9
	bl       TaskGetCurrent           ; 020BF4D0 1ae7feeb
	bl       MenuSub_020BF6F8         ; 020BF4D4 870000eb
	pop      {r3, pc}                 ; 020BF4D8 0880bde8


MenuTraitListEnd::
; Contains a loop
; arm at 0x020BF4DC, 0x6C bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BF4DC 38402de9
	bl       TaskGetCurrent           ; 020BF4E0 16e7feeb
	mov      r5, r0                   ; 020BF4E4 0050a0e1
	mov      r4, #0                   ; 020BF4E8 0040a0e3
.loc_020BF4EC:
	ldr      r0, [r5, #0x8c]          ; 020BF4EC 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020BF4F0 040190e7
	bl       CanvasFree               ; 020BF4F4 83e3ffeb
	add      r0, r4, #1               ; 020BF4F8 010084e2
	lsl      r0, r0, #0x10            ; 020BF4FC 0008a0e1
	asr      r4, r0, #0x10            ; 020BF500 4048a0e1
	cmp      r4, #3                   ; 020BF504 030054e3
	blt      .loc_020BF4EC            ; 020BF508 f7ffffba
	mov      r0, #0                   ; 020BF50C 0000a0e3
	bl       ResourceRefRelease       ; 020BF510 2326ffeb
	mov      r0, #3                   ; 020BF514 0300a0e3
	bl       ResourceRefRelease       ; 020BF518 2126ffeb
	mov      r4, #1                   ; 020BF51C 0140a0e3
	mov      r0, r5                   ; 020BF520 0500a0e1
	mov      r1, r4                   ; 020BF524 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020BF528 871d00eb
	mov      r0, r5                   ; 020BF52C 0500a0e1
	mov      r1, r4                   ; 020BF530 0410a0e1
	bl       UiBackgroundFree         ; 020BF534 702200eb
	mov      r0, r5                   ; 020BF538 0500a0e1
	mov      r1, r4                   ; 020BF53C 0410a0e1
	bl       UiMsgSlotFree            ; 020BF540 f92200eb
	pop      {r3, r4, r5, pc}         ; 020BF544 3880bde8


MenuSub_020BF548::
; Contains a loop
; arm at 0x020BF548, 0x1B0 bytes
; calls: SpeciesGetInfo, TraitGetRecord, MsgGetStringBank7, CanvasDrawText, CanvasUpload, MenuSub_020CA280, UiMsgSlotGetString, Sub_020C6E30
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020BF548 f04f2de9
	sub      sp, sp, #0x24            ; 020BF54C 24d04de2
	mov      sl, r0                   ; 020BF550 00a0a0e1
	cmp      r1, #0                   ; 020BF554 000051e3
	bne      .loc_020BF56C            ; 020BF558 0300001a
	cmp      r2, #0                   ; 020BF55C 000052e3
	addeq    sp, sp, #0x24            ; 020BF560 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BF564 f08fbd08
	ldrsh    r3, [r2, #0xc]           ; 020BF568 fc30d2e1
.loc_020BF56C:
	mov      r0, r3                   ; 020BF56C 0300a0e1
	bl       SpeciesGetInfo           ; 020BF570 98b4ffeb
	mov      r6, #0                   ; 020BF574 0060a0e3
	mov      r7, r0                   ; 020BF578 0070a0e1
	mvn      r5, #0                   ; 020BF57C 0050e0e3
	mov      r4, r6                   ; 020BF580 0640a0e1
	mov      fp, #1                   ; 020BF584 01b0a0e3
.loc_020BF588:
	ldr      r0, [r7]                 ; 020BF588 000097e5
	add      r0, r0, r6, lsl #1       ; 020BF58C 860080e0
	ldrsh    r0, [r0, #0x16]          ; 020BF590 f601d0e1
	cmp      r0, r5                   ; 020BF594 050050e1
	beq      .loc_020BF624            ; 020BF598 2100000a
	bl       TraitGetRecord           ; 020BF59C b5b4ffeb
	ldr      r0, [r0]                 ; 020BF5A0 000090e5
	ldrsh    r0, [r0, #6]             ; 020BF5A4 f600d0e1
	bl       MsgGetStringBank7        ; 020BF5A8 b11b01eb
	ldr      r1, [sl, #0x8c]          ; 020BF5AC 8c109ae5
	lsl      sb, r6, #4               ; 020BF5B0 0692a0e1
	ldr      r8, [r1, #4]             ; 020BF5B4 048091e5
	mov      r1, r4                   ; 020BF5B8 0410a0e1
	str      r5, [sp]                 ; 020BF5BC 00508de5
	str      r0, [sp, #4]             ; 020BF5C0 04008de5
	mov      r0, r8                   ; 020BF5C4 0800a0e1
	mov      r2, sb                   ; 020BF5C8 0920a0e1
	mov      r3, r4                   ; 020BF5CC 0430a0e1
	bl       CanvasDrawText           ; 020BF5D0 2927ffeb
	mov      r0, r8                   ; 020BF5D4 0800a0e1
	bl       CanvasUpload             ; 020BF5D8 3127ffeb
	add      r0, r6, #1               ; 020BF5DC 010086e2
	lsl      r0, r0, #1               ; 020BF5E0 8000a0e1
	bl       MenuSub_020CA280         ; 020BF5E4 252b00eb
	mov      r2, r0                   ; 020BF5E8 0020a0e1
	mov      r0, sl                   ; 020BF5EC 0a00a0e1
	mov      r1, fp                   ; 020BF5F0 0b10a0e1
	bl       UiMsgSlotGetString       ; 020BF5F4 d22200eb
	mov      r2, sb                   ; 020BF5F8 0920a0e1
	ldr      r3, [sl, #0x8c]          ; 020BF5FC 8c309ae5
	mov      r1, r4                   ; 020BF600 0410a0e1
	ldr      r8, [r3]                 ; 020BF604 008093e5
	mov      r3, r4                   ; 020BF608 0430a0e1
	str      r5, [sp]                 ; 020BF60C 00508de5
	str      r0, [sp, #4]             ; 020BF610 04008de5
	mov      r0, r8                   ; 020BF614 0800a0e1
	bl       CanvasDrawText           ; 020BF618 1727ffeb
	mov      r0, r8                   ; 020BF61C 0800a0e1
	bl       CanvasUpload             ; 020BF620 1f27ffeb
.loc_020BF624:
	add      r0, r6, #1               ; 020BF624 010086e2
	lsl      r0, r0, #0x10            ; 020BF628 0008a0e1
	asr      r6, r0, #0x10            ; 020BF62C 4068a0e1
	cmp      r6, #4                   ; 020BF630 040056e3
	blt      .loc_020BF588            ; 020BF634 d3ffffba
	ldr      r0, [r7]                 ; 020BF638 000097e5
	ldrsh    r0, [r0, #0x14]          ; 020BF63C f401d0e1
	bl       TraitGetRecord           ; 020BF640 8cb4ffeb
	cmp      r0, #0                   ; 020BF644 000050e3
	beq      .loc_020BF688            ; 020BF648 0e00000a
	ldr      r0, [r0]                 ; 020BF64C 000090e5
	ldrsh    r0, [r0, #6]             ; 020BF650 f600d0e1
	bl       MsgGetStringBank7        ; 020BF654 861b01eb
	ldr      r2, [sl, #0x8c]          ; 020BF658 8c209ae5
	mov      r1, #0                   ; 020BF65C 0010a0e3
	ldr      r4, [r2, #4]             ; 020BF660 044092e5
	mvn      r2, #0                   ; 020BF664 0020e0e3
	str      r2, [sp]                 ; 020BF668 00208de5
	str      r0, [sp, #4]             ; 020BF66C 04008de5
	mov      r0, r4                   ; 020BF670 0400a0e1
	mov      r3, r1                   ; 020BF674 0130a0e1
	mov      r2, #0x48                ; 020BF678 4820a0e3
	bl       CanvasDrawText           ; 020BF67C fe26ffeb
	mov      r0, r4                   ; 020BF680 0400a0e1
	bl       CanvasUpload             ; 020BF684 0627ffeb
.loc_020BF688:
	ldr      r0, [r7]                 ; 020BF688 000097e5
	mov      r4, #6                   ; 020BF68C 0640a0e3
	ldrh     r1, [r0, #0x12]          ; 020BF690 b211d0e1
	add      r2, sp, #8               ; 020BF694 08208de2
	mov      r0, r4                   ; 020BF698 0400a0e1
	lsl      r1, r1, #0x18            ; 020BF69C 011ca0e1
	lsr      r1, r1, #0x1b            ; 020BF6A0 a11da0e1
	bl       Sub_020C6E30             ; 020BF6A4 e11d00eb
	sub      r1, r4, #7               ; 020BF6A8 071044e2
	cmp      r0, r1                   ; 020BF6AC 010050e1
	addeq    sp, sp, #0x24            ; 020BF6B0 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BF6B4 f08fbd08
	ldrh     r0, [sp, #0x18]          ; 020BF6B8 b801dde1
	bl       MsgGetStringBank7        ; 020BF6BC 6c1b01eb
	ldr      r2, [sl, #0x8c]          ; 020BF6C0 8c209ae5
	mov      r1, #0                   ; 020BF6C4 0010a0e3
	ldr      r5, [r2, #4]             ; 020BF6C8 045092e5
	sub      r2, r4, #7               ; 020BF6CC 072044e2
	str      r2, [sp]                 ; 020BF6D0 00208de5
	str      r0, [sp, #4]             ; 020BF6D4 04008de5
	mov      r0, r5                   ; 020BF6D8 0500a0e1
	mov      r3, r1                   ; 020BF6DC 0130a0e1
	mov      r2, #0x60                ; 020BF6E0 6020a0e3
	bl       CanvasDrawText           ; 020BF6E4 e426ffeb
	mov      r0, r5                   ; 020BF6E8 0500a0e1
	bl       CanvasUpload             ; 020BF6EC ec26ffeb
	add      sp, sp, #0x24            ; 020BF6F0 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BF6F4 f08fbde8


MenuSub_020BF6F8::
; General logic (not yet identified)
; arm at 0x020BF6F8, 0x214 bytes
; calls: PadGetPressed, PadGetRepeat, MenuSub_020CA2B8, TouchFindRect, MenuSub_020BF90C, MenuSub_020BF9E0, UiFadeOut, SoundEffectPlay ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020BF6F8 f8432de9
	sub      sp, sp, #0x18            ; 020BF6FC 18d04de2
	mov      r8, r0                   ; 020BF700 0080a0e1
	ldr      r1, [r8, #0x8c]          ; 020BF704 8c1098e5
	mov      r4, #0                   ; 020BF708 0040a0e3
	ldr      r0, [r1, #0x1d4]         ; 020BF70C d40191e5
	tst      r0, #0x10000000          ; 020BF710 010210e3
	addne    sp, sp, #0x18            ; 020BF714 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BF718 f883bd18
	add      r0, r1, #0x100           ; 020BF71C 010c81e2
	ldrsh    r6, [r0, #0xea]          ; 020BF720 fa6ed0e1
	bl       PadGetPressed            ; 020BF724 25ebfeeb
	mov      r5, r0                   ; 020BF728 0050a0e1
	bl       PadGetRepeat             ; 020BF72C 2febfeeb
	mov      sb, r0                   ; 020BF730 0090a0e1
	mov      r0, r4                   ; 020BF734 0400a0e1
	bl       MenuSub_020CA2B8         ; 020BF738 de2a00eb
	mov      r1, r0                   ; 020BF73C 0010a0e1
	mov      r0, r4                   ; 020BF740 0400a0e1
	mov      r7, #7                   ; 020BF744 0770a0e3
	mov      r2, r7                   ; 020BF748 0720a0e1
	bl       TouchFindRect            ; 020BF74C eee4ffeb
	mov      r0, r4                   ; 020BF750 0400a0e1
	bl       MenuSub_020CA2B8         ; 020BF754 d72a00eb
	mov      r2, r7                   ; 020BF758 0720a0e1
	mov      r1, r0                   ; 020BF75C 0010a0e1
	mov      r0, #1                   ; 020BF760 0100a0e3
	bl       TouchFindRect            ; 020BF764 e8e4ffeb
	mov      r7, r0                   ; 020BF768 0070a0e1
	tst      sb, #0x40                ; 020BF76C 400019e3
	beq      .loc_020BF7A0            ; 020BF770 0a00000a
	ldr      r0, [r8, #0x8c]          ; 020BF774 8c0098e5
	add      r0, r0, #0x100           ; 020BF778 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020BF77C fa1ed0e1
	sub      r1, r1, #1               ; 020BF780 011041e2
	strh     r1, [r0, #0xea]          ; 020BF784 ba1ec0e1
	ldr      r0, [r8, #0x8c]          ; 020BF788 8c0098e5
	add      r0, r0, #0x100           ; 020BF78C 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020BF790 fa1ed0e1
	cmp      r1, #0                   ; 020BF794 000051e3
	strhlt   r4, [r0, #0xea]          ; 020BF798 ba4ec0b1
	b        .loc_020BF7D4            ; 020BF79C 0c0000ea
.loc_020BF7A0:
	tst      sb, #0x80                ; 020BF7A0 800019e3
	beq      .loc_020BF7D4            ; 020BF7A4 0a00000a
	ldr      r0, [r8, #0x8c]          ; 020BF7A8 8c0098e5
	add      r0, r0, #0x100           ; 020BF7AC 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020BF7B0 fa1ed0e1
	add      r1, r1, #1               ; 020BF7B4 011081e2
	strh     r1, [r0, #0xea]          ; 020BF7B8 ba1ec0e1
	ldr      r0, [r8, #0x8c]          ; 020BF7BC 8c0098e5
	add      r0, r0, #0x100           ; 020BF7C0 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020BF7C4 fa1ed0e1
	cmp      r1, #5                   ; 020BF7C8 050051e3
	movge    r1, #5                   ; 020BF7CC 0510a0a3
	strhge   r1, [r0, #0xea]          ; 020BF7D0 ba1ec0a1
.loc_020BF7D4:
	ldr      r1, [r8, #0x8c]          ; 020BF7D4 8c1098e5
	mov      r0, r8                   ; 020BF7D8 0800a0e1
	add      r1, r1, #0x100           ; 020BF7DC 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020BF7E0 fa2ed1e1
	mov      r1, r6                   ; 020BF7E4 0610a0e1
	bl       MenuSub_020BF90C         ; 020BF7E8 470000eb
	ldr      r1, [r8, #0x8c]          ; 020BF7EC 8c1098e5
	cmp      r7, #0                   ; 020BF7F0 000057e3
	add      r1, r1, #0x100           ; 020BF7F4 011c81e2
	strh     r0, [r1, #0xea]          ; 020BF7F8 ba0ec1e1
	blt      .loc_020BF824            ; 020BF7FC 080000ba
	cmp      r7, #5                   ; 020BF800 050057e3
	bgt      .loc_020BF824            ; 020BF804 060000ca
	mov      r0, r8                   ; 020BF808 0800a0e1
	mov      r1, r7                   ; 020BF80C 0710a0e1
	bl       MenuSub_020BF9E0         ; 020BF810 720000eb
	cmp      r0, #1                   ; 020BF814 010050e3
	ldreq    r0, [r8, #0x8c]          ; 020BF818 8c009805
	addeq    r0, r0, #0x100           ; 020BF81C 010c8002
	strheq   r7, [r0, #0xea]          ; 020BF820 ba7ec001
.loc_020BF824:
	tst      r5, #2                   ; 020BF824 020015e3
	bne      .loc_020BF834            ; 020BF828 0100001a
	cmp      r7, #6                   ; 020BF82C 060057e3
	bne      .loc_020BF838            ; 020BF830 0000001a
.loc_020BF834:
	mov      r4, #1                   ; 020BF834 0140a0e3
.loc_020BF838:
	cmp      r4, #0                   ; 020BF838 000054e3
	beq      .loc_020BF860            ; 020BF83C 0700000a
	cmp      r4, #1                   ; 020BF840 010054e3
	bne      .loc_020BF860            ; 020BF844 0500001a
	bl       UiFadeOut                ; 020BF848 b12200eb
	ldr      r1, [r8, #0x8c]          ; 020BF84C 8c1098e5
	mov      r2, #5                   ; 020BF850 0520a0e3
	mov      r0, #2                   ; 020BF854 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020BF858 d82181e5
	bl       SoundEffectPlay          ; 020BF85C 5c32ffeb
.loc_020BF860:
	ldr      r1, [r8, #0x8c]          ; 020BF860 8c1098e5
	mov      r0, r8                   ; 020BF864 0800a0e1
	add      r1, r1, #0x100           ; 020BF868 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020BF86C fa1ed1e1
	bl       MenuSub_020C6800         ; 020BF870 e21b00eb
	ldr      r0, [r8, #0x8c]          ; 020BF874 8c0098e5
	add      r0, r0, #0x100           ; 020BF878 010c80e2
	ldrsh    r0, [r0, #0xea]          ; 020BF87C fa0ed0e1
	cmp      r6, r0                   ; 020BF880 000056e1
	addeq    sp, sp, #0x18            ; 020BF884 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BF888 f883bd08
	mov      r4, #0                   ; 020BF88C 0040a0e3
	str      r4, [sp]                 ; 020BF890 00408de5
	cmp      r6, #1                   ; 020BF894 010056e3
	cmpne    r6, #3                   ; 020BF898 03005613
	mov      r2, #0                   ; 020BF89C 0020a0e3
	cmpne    r6, #5                   ; 020BF8A0 05005613
	moveq    r2, #2                   ; 020BF8A4 0220a003
	mov      r0, r8                   ; 020BF8A8 0800a0e1
	mov      r1, r6                   ; 020BF8AC 0610a0e1
	mov      r3, r4                   ; 020BF8B0 0430a0e1
	str      r4, [sp, #4]             ; 020BF8B4 04408de5
	bl       MenuSub_020C6868         ; 020BF8B8 ea1b00eb
	ldr      r0, [r8, #0x8c]          ; 020BF8BC 8c0098e5
	mov      r2, #0xb                 ; 020BF8C0 0b20a0e3
	add      r0, r0, #0x100           ; 020BF8C4 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020BF8C8 fa1ed0e1
	add      r0, sp, #8               ; 020BF8CC 08008de2
	sub      r5, sp, #0xc             ; 020BF8D0 0c504de2
	str      r2, [sp, #8]             ; 020BF8D4 08208de5
	strh     r1, [sp, #0x10]          ; 020BF8D8 b011cde1
	ldm      r0, {r0, r1, r2, r3}     ; 020BF8DC 0f0090e8
	stm      r5, {r0, r1, r2, r3}     ; 020BF8E0 0f0085e8
	ldr      r0, [r8, #0x1c]          ; 020BF8E4 1c0098e5
	ldm      r5, {r1, r2, r3}         ; 020BF8E8 0e0095e8
	rsb      r0, r0, #1               ; 020BF8EC 010060e2
	lsl      r0, r0, #0x10            ; 020BF8F0 0008a0e1
	asr      r0, r0, #0x10            ; 020BF8F4 4008a0e1
	bl       Sub_020BBA54             ; 020BF8F8 55f0ffeb
	mov      r0, r4                   ; 020BF8FC 0400a0e1
	bl       SoundEffectPlay          ; 020BF900 3332ffeb
	add      sp, sp, #0x18            ; 020BF904 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BF908 f883bde8


MenuSub_020BF90C::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020BF90C, 0xD4 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, r2                   ; 020BF90C 020051e1
	moveq    r0, r1                   ; 020BF910 0100a001
	bxeq     lr                       ; 020BF914 1eff2f01
	sub      r1, r2, r1               ; 020BF918 011042e0
	lsl      r1, r1, #0x10            ; 020BF91C 0118a0e1
	asr      r1, r1, #0x10            ; 020BF920 4118a0e1
	cmp      r1, #0                   ; 020BF924 000051e3
	ble      .loc_020BF98C            ; 020BF928 170000da
	sub      r1, r2, #4               ; 020BF92C 041042e2
	lsl      r1, r1, #0x10            ; 020BF930 0118a0e1
	asr      r1, r1, #0x10            ; 020BF934 4118a0e1
	lsl      r1, r1, #0x10            ; 020BF938 0118a0e1
	lsr      r1, r1, #0x10            ; 020BF93C 2118a0e1
	cmp      r1, #1                   ; 020BF940 010051e3
	movls    r0, r2                   ; 020BF944 0200a091
	bxls     lr                       ; 020BF948 1eff2f91
	ldr      r0, [r0, #0x8c]          ; 020BF94C 8c0090e5
	mov      r3, #0                   ; 020BF950 0030a0e3
	add      r0, r0, #0x200           ; 020BF954 020c80e2
	ldrsh    ip, [r0, #0x1c]          ; 020BF958 fcc1d0e1
	mov      r1, #1                   ; 020BF95C 0110a0e3
.loc_020BF960:
	add      r0, r2, r3               ; 020BF960 030082e0
	tst      ip, r1, lsl r0           ; 020BF964 11001ce1
	lslne    r0, r0, #0x10            ; 020BF968 0008a011
	asrne    r0, r0, #0x10            ; 020BF96C 4008a011
	bxne     lr                       ; 020BF970 1eff2f11
	add      r0, r3, #1               ; 020BF974 010083e2
	lsl      r0, r0, #0x10            ; 020BF978 0008a0e1
	asr      r3, r0, #0x10            ; 020BF97C 4038a0e1
	cmp      r3, #4                   ; 020BF980 040053e3
	blt      .loc_020BF960            ; 020BF984 f5ffffba
	b        .loc_020BF9D8            ; 020BF988 120000ea
.loc_020BF98C:
	cmp      r2, #0                   ; 020BF98C 000052e3
	cmpne    r2, #4                   ; 020BF990 04005213
	moveq    r0, r2                   ; 020BF994 0200a001
	bxeq     lr                       ; 020BF998 1eff2f01
	ldr      r0, [r0, #0x8c]          ; 020BF99C 8c0090e5
	mov      ip, #0                   ; 020BF9A0 00c0a0e3
	add      r0, r0, #0x200           ; 020BF9A4 020c80e2
	ldrsh    r3, [r0, #0x1c]          ; 020BF9A8 fc31d0e1
	mov      r1, #1                   ; 020BF9AC 0110a0e3
.loc_020BF9B0:
	sub      r0, r2, ip               ; 020BF9B0 0c0042e0
	tst      r3, r1, lsl r0           ; 020BF9B4 110013e1
	lslne    r0, r0, #0x10            ; 020BF9B8 0008a011
	asrne    r0, r0, #0x10            ; 020BF9BC 4008a011
	bxne     lr                       ; 020BF9C0 1eff2f11
	add      r0, ip, #1               ; 020BF9C4 01008ce2
	lsl      r0, r0, #0x10            ; 020BF9C8 0008a0e1
	asr      ip, r0, #0x10            ; 020BF9CC 40c8a0e1
	cmp      ip, #4                   ; 020BF9D0 04005ce3
	blt      .loc_020BF9B0            ; 020BF9D4 f5ffffba
.loc_020BF9D8:
	mov      r0, #0                   ; 020BF9D8 0000a0e3
	bx       lr                       ; 020BF9DC 1eff2fe1


MenuSub_020BF9E0::
; Leaf function (calls nothing)
; arm at 0x020BF9E0, 0x30 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 020BF9E0 000051e3
	blt      .loc_020BFA08            ; 020BF9E4 070000ba
	cmp      r1, #5                   ; 020BF9E8 050051e3
	bgt      .loc_020BFA08            ; 020BF9EC 050000ca
	ldr      r2, [r0, #0x8c]          ; 020BF9F0 8c2090e5
	mov      r0, #1                   ; 020BF9F4 0100a0e3
	add      r2, r2, #0x200           ; 020BF9F8 022c82e2
	ldrsh    r2, [r2, #0x1c]          ; 020BF9FC fc21d2e1
	tst      r2, r0, lsl r1           ; 020BFA00 100112e1
	bxne     lr                       ; 020BFA04 1eff2f11
.loc_020BFA08:
	mov      r0, #0                   ; 020BFA08 0000a0e3
	bx       lr                       ; 020BFA0C 1eff2fe1


MenuDigimonStrengthStart::
; Contains a loop
; arm at 0x020BFA10, 0x434 bytes
; calls: MenuSub_020CA2C8, UiBackgroundLoad, MenuSub_020CA310, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA300, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020BFA10 f0472de9
	sub      sp, sp, #8               ; 020BFA14 08d04de2
	mov      r4, r0                   ; 020BFA18 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020BFA1C 8c0094e5
	mov      r7, #0                   ; 020BFA20 0070a0e3
	str      r7, [r0, #0x1d4]         ; 020BFA24 d47180e5
	ldr      r0, [r4, #0x40]          ; 020BFA28 400094e5
	mov      r1, r7                   ; 020BFA2C 0710a0e1
	ldrh     r0, [r0]                 ; 020BFA30 b000d0e1
	tst      r0, #0x100               ; 020BFA34 010c10e3
	bne      .loc_020BFA44            ; 020BFA38 0100001a
	tst      r0, #4                   ; 020BFA3C 040010e3
	beq      .loc_020BFA64            ; 020BFA40 0700000a
.loc_020BFA44:
	ldr      r0, [r4, #0x8c]          ; 020BFA44 8c0094e5
	mov      r7, #1                   ; 020BFA48 0170a0e3
	str      r1, [r0, #0x1cc]         ; 020BFA4C cc1180e5
	ldr      r1, [r4, #0x48]          ; 020BFA50 481094e5
	ldr      r0, [r4, #0x8c]          ; 020BFA54 8c0094e5
	ldrsh    r1, [r1]                 ; 020BFA58 f010d1e1
	add      r0, r0, #0x200           ; 020BFA5C 020c80e2
	b        .loc_020BFAB4            ; 020BFA60 130000ea
.loc_020BFA64:
	tst      r0, #0x10                ; 020BFA64 100010e3
	bne      .loc_020BFA74            ; 020BFA68 0100001a
	tst      r0, #0x20                ; 020BFA6C 200010e3
	beq      .loc_020BFA90            ; 020BFA70 0600000a
.loc_020BFA74:
	ldr      r1, [r4, #0x5c]          ; 020BFA74 5c1094e5
	ldr      r0, [r4, #0x8c]          ; 020BFA78 8c0094e5
	mov      r7, #0                   ; 020BFA7C 0070a0e3
	str      r1, [r0, #0x1cc]         ; 020BFA80 cc1180e5
	ldr      r0, [r4, #0x8c]          ; 020BFA84 8c0094e5
	sub      r1, r7, #1               ; 020BFA88 011047e2
	b        .loc_020BFAB0            ; 020BFA8C 070000ea
.loc_020BFA90:
	ldr      r1, [r4, #0x44]          ; 020BFA90 441094e5
	ldr      r0, [r4, #0x8c]          ; 020BFA94 8c0094e5
	ldrsh    r2, [r1]                 ; 020BFA98 f020d1e1
	sub      r1, r7, #1               ; 020BFA9C 011047e2
	add      r2, r4, r2, lsl #2       ; 020BFAA0 022184e0
	ldr      r2, [r2, #0x74]          ; 020BFAA4 742092e5
	str      r2, [r0, #0x1cc]         ; 020BFAA8 cc2180e5
	ldr      r0, [r4, #0x8c]          ; 020BFAAC 8c0094e5
.loc_020BFAB0:
	add      r0, r0, #0x200           ; 020BFAB0 020c80e2
.loc_020BFAB4:
	strh     r1, [r0, #0x1a]          ; 020BFAB4 ba11c0e1
	ldr      r0, [r4, #0x34]          ; 020BFAB8 340094e5
	mov      r5, #0                   ; 020BFABC 0050a0e3
	cmp      r0, #0x48                ; 020BFAC0 480050e3
	ldreq    r1, [r4, #0x8c]          ; 020BFAC4 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020BFAC8 d4019105
	orreq    r0, r0, #1               ; 020BFACC 01008003
	streq    r0, [r1, #0x1d4]         ; 020BFAD0 d4018105
	ldr      r0, [r4, #0x34]          ; 020BFAD4 340094e5
	cmp      r0, #0x4c                ; 020BFAD8 4c0050e3
	ldreq    r1, [r4, #0x8c]          ; 020BFADC 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020BFAE0 d4019105
	orreq    r0, r0, #2               ; 020BFAE4 02008003
	streq    r0, [r1, #0x1d4]         ; 020BFAE8 d4018105
	ldr      r0, [r4, #0x34]          ; 020BFAEC 340094e5
	cmp      r0, #0x50                ; 020BFAF0 500050e3
	ldreq    r1, [r4, #0x8c]          ; 020BFAF4 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020BFAF8 d4019105
	orreq    r0, r0, #4               ; 020BFAFC 04008003
	streq    r0, [r1, #0x1d4]         ; 020BFB00 d4018105
	ldr      r0, [r4, #0x34]          ; 020BFB04 340094e5
	cmp      r0, #0x54                ; 020BFB08 540050e3
	ldreq    r1, [r4, #0x8c]          ; 020BFB0C 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020BFB10 d4019105
	orreq    r0, r0, #8               ; 020BFB14 08008003
	streq    r0, [r1, #0x1d4]         ; 020BFB18 d4018105
	ldr      r0, [r4, #0x34]          ; 020BFB1C 340094e5
	cmp      r0, #0x5a                ; 020BFB20 5a0050e3
	ldreq    r1, [r4, #0x8c]          ; 020BFB24 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020BFB28 d4019105
	orreq    r0, r0, #0x10            ; 020BFB2C 10008003
	streq    r0, [r1, #0x1d4]         ; 020BFB30 d4018105
	ldr      r0, [r4, #0x34]          ; 020BFB34 340094e5
	cmp      r0, #0x5e                ; 020BFB38 5e0050e3
	ldreq    r1, [r4, #0x8c]          ; 020BFB3C 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020BFB40 d4019105
	orreq    r0, r0, #0x20            ; 020BFB44 20008003
	streq    r0, [r1, #0x1d4]         ; 020BFB48 d4018105
	ldr      r0, [r4, #0x34]          ; 020BFB4C 340094e5
	cmp      r0, #0x6e                ; 020BFB50 6e0050e3
	ldreq    r1, [r4, #0x8c]          ; 020BFB54 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020BFB58 d4019105
	orreq    r0, r0, #0x40            ; 020BFB5C 40008003
	streq    r0, [r1, #0x1d4]         ; 020BFB60 d4018105
	mov      r0, r5                   ; 020BFB64 0500a0e1
	bl       MenuSub_020CA2C8         ; 020BFB68 d62900eb
	mov      r6, #1                   ; 020BFB6C 0160a0e3
	mov      r1, r0                   ; 020BFB70 0010a0e1
	mov      r0, r4                   ; 020BFB74 0400a0e1
	mov      r2, r6                   ; 020BFB78 0620a0e1
	bl       UiBackgroundLoad         ; 020BFB7C b32000eb
	mov      r0, r5                   ; 020BFB80 0500a0e1
	bl       MenuSub_020CA310         ; 020BFB84 e12900eb
	sub      r1, r6, #2               ; 020BFB88 021046e2
	str      r1, [sp]                 ; 020BFB8C 00108de5
	str      r1, [sp, #4]             ; 020BFB90 04108de5
	ldr      r1, [r4, #0x20]          ; 020BFB94 201094e5
	ldr      r2, [r4, #0x24]          ; 020BFB98 242094e5
	ldr      r3, [r4, #0x28]          ; 020BFB9C 283094e5
	lsl      r1, r1, #0x10            ; 020BFBA0 0118a0e1
	lsl      r2, r2, #0x10            ; 020BFBA4 0228a0e1
	lsl      r3, r3, #0x10            ; 020BFBA8 0338a0e1
	asr      r1, r1, #0x10            ; 020BFBAC 4118a0e1
	asr      r2, r2, #0x10            ; 020BFBB0 4228a0e1
	asr      r3, r3, #0x10            ; 020BFBB4 4338a0e1
	bl       ResourceLoadFromTemplate ; 020BFBB8 1be1ffeb
	mov      r0, r5                   ; 020BFBBC 0500a0e1
	bl       ResourceRefAcquire       ; 020BFBC0 5924ffeb
	mov      r0, #3                   ; 020BFBC4 0300a0e3
	bl       ResourceRefAcquire       ; 020BFBC8 5724ffeb
.loc_020BFBCC:
	add      r0, r5, #3               ; 020BFBCC 030085e2
	bl       MenuSub_020CA300         ; 020BFBD0 ca2900eb
	ldr      r2, [r4, #0x28]          ; 020BFBD4 282094e5
	mov      r1, r0                   ; 020BFBD8 0010a0e1
	lsl      r0, r2, #0x10            ; 020BFBDC 0208a0e1
	asr      r0, r0, #0x10            ; 020BFBE0 4008a0e1
	str      r0, [sp]                 ; 020BFBE4 00008de5
	ldr      r0, [r4, #0x24]          ; 020BFBE8 240094e5
	ldr      r6, [r4, #0x8c]          ; 020BFBEC 8c6094e5
	ldr      r2, [r4, #0x20]          ; 020BFBF0 202094e5
	sub      r0, r0, #1               ; 020BFBF4 010040e2
	lsl      r2, r2, #0x10            ; 020BFBF8 0228a0e1
	lsl      r3, r0, #0x10            ; 020BFBFC 0038a0e1
	ldr      r0, [r6, r5, lsl #2]     ; 020BFC00 050196e7
	asr      r2, r2, #0x10            ; 020BFC04 4228a0e1
	asr      r3, r3, #0x10            ; 020BFC08 4338a0e1
	bl       CanvasCreateFromTemplate ; 020BFC0C c3e1ffeb
	ldr      r0, [r4, #0x8c]          ; 020BFC10 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 020BFC14 050190e7
	bl       CanvasClear              ; 020BFC18 ac25ffeb
	add      r0, r5, #1               ; 020BFC1C 010085e2
	lsl      r0, r0, #0x10            ; 020BFC20 0008a0e1
	asr      r5, r0, #0x10            ; 020BFC24 4058a0e1
	cmp      r5, #4                   ; 020BFC28 040055e3
	blt      .loc_020BFBCC            ; 020BFC2C e6ffffba
	mov      r6, #0                   ; 020BFC30 0060a0e3
	mov      r0, r4                   ; 020BFC34 0400a0e1
	mov      r1, r6                   ; 020BFC38 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020BFC3C c21b00eb
	mov      r0, r6                   ; 020BFC40 0600a0e1
	bl       Thunk_020CA2DC           ; 020BFC44 a42900eb
	mov      r1, r0                   ; 020BFC48 0010a0e1
	mov      r0, r4                   ; 020BFC4C 0400a0e1
	mov      r2, #6                   ; 020BFC50 0620a0e3
	bl       UiCreateObjects          ; 020BFC54 311c00eb
	mvn      r5, #0                   ; 020BFC58 0050e0e3
.loc_020BFC5C:
	mov      r0, r6                   ; 020BFC5C 0600a0e1
	bl       MenuSub_020CA324         ; 020BFC60 af2900eb
	str      r5, [sp]                 ; 020BFC64 00508de5
	ldr      r1, [r4, #0x20]          ; 020BFC68 201094e5
	ldr      r2, [r4, #0x2c]          ; 020BFC6C 2c2094e5
	lsl      r1, r1, #0x10            ; 020BFC70 0118a0e1
	lsl      r2, r2, #0x10            ; 020BFC74 0228a0e1
	mov      r3, r5                   ; 020BFC78 0530a0e1
	asr      r1, r1, #0x10            ; 020BFC7C 4118a0e1
	asr      r2, r2, #0x10            ; 020BFC80 4228a0e1
	bl       MenuSub_020B8DA8         ; 020BFC84 47e4ffeb
	add      r1, r6, #1               ; 020BFC88 011086e2
	ldr      r2, [r4, #0x8c]          ; 020BFC8C 8c2094e5
	lsl      r1, r1, #0x10            ; 020BFC90 0118a0e1
	add      r2, r2, r6, lsl #2       ; 020BFC94 062182e0
	asr      r6, r1, #0x10            ; 020BFC98 4168a0e1
	str      r0, [r2, #0xf4]          ; 020BFC9C f40082e5
	cmp      r6, #2                   ; 020BFCA0 020056e3
	blt      .loc_020BFC5C            ; 020BFCA4 ecffffba
	mov      r5, #0                   ; 020BFCA8 0050a0e3
	mov      r8, r5                   ; 020BFCAC 0580a0e1
.loc_020BFCB0:
	mov      r0, r5                   ; 020BFCB0 0500a0e1
	bl       MenuSub_020CA338         ; 020BFCB4 9f2900eb
	ldr      r1, [r4, #0x20]          ; 020BFCB8 201094e5
	ldr      r2, [r4, #0x2c]          ; 020BFCBC 2c2094e5
	lsl      r1, r1, #0x10            ; 020BFCC0 0118a0e1
	lsl      r2, r2, #0x10            ; 020BFCC4 0228a0e1
	mov      r3, r8                   ; 020BFCC8 0830a0e1
	asr      r1, r1, #0x10            ; 020BFCCC 4118a0e1
	asr      r2, r2, #0x10            ; 020BFCD0 4228a0e1
	bl       MenuSub_020B8E74         ; 020BFCD4 66e4ffeb
	add      r1, r5, #1               ; 020BFCD8 011085e2
	ldr      r2, [r4, #0x8c]          ; 020BFCDC 8c2094e5
	lsl      r1, r1, #0x10            ; 020BFCE0 0118a0e1
	add      r2, r2, r5, lsl #2       ; 020BFCE4 052182e0
	asr      r5, r1, #0x10            ; 020BFCE8 4158a0e1
	str      r0, [r2, #0x124]         ; 020BFCEC 240182e5
	cmp      r5, #2                   ; 020BFCF0 020055e3
	blt      .loc_020BFCB0            ; 020BFCF4 edffffba
	mov      r0, r4                   ; 020BFCF8 0400a0e1
	mov      r1, #1                   ; 020BFCFC 0110a0e3
	bl       UiMsgSlotLoad            ; 020BFD00 f52000eb
	mov      r6, #1                   ; 020BFD04 0160a0e3
	mvn      r5, #0                   ; 020BFD08 0050e0e3
	mov      sb, #0                   ; 020BFD0C 0090a0e3
.loc_020BFD10:
	lsl      r0, r8, #1               ; 020BFD10 8800a0e1
	bl       Sub_020CA2EC             ; 020BFD14 742900eb
	mov      r2, r0                   ; 020BFD18 0020a0e1
	mov      r0, r4                   ; 020BFD1C 0400a0e1
	mov      r1, r6                   ; 020BFD20 0610a0e1
	bl       UiMsgSlotGetString       ; 020BFD24 062100eb
	ldr      r2, [r4, #0x8c]          ; 020BFD28 8c2094e5
	mov      r1, sb                   ; 020BFD2C 0910a0e1
	ldr      sl, [r2]                 ; 020BFD30 00a092e5
	lsl      r2, r8, #4               ; 020BFD34 0822a0e1
	str      r5, [sp]                 ; 020BFD38 00508de5
	str      r0, [sp, #4]             ; 020BFD3C 04008de5
	mov      r0, sl                   ; 020BFD40 0a00a0e1
	mov      r3, sb                   ; 020BFD44 0930a0e1
	bl       CanvasDrawText           ; 020BFD48 4b25ffeb
	mov      r0, sl                   ; 020BFD4C 0a00a0e1
	bl       CanvasUpload             ; 020BFD50 5325ffeb
	add      r0, r8, #1               ; 020BFD54 010088e2
	lsl      r0, r0, #0x10            ; 020BFD58 0008a0e1
	asr      r8, r0, #0x10            ; 020BFD5C 4088a0e1
	cmp      r8, #5                   ; 020BFD60 050058e3
	blt      .loc_020BFD10            ; 020BFD64 e9ffffba
	ldr      r0, [r4, #0x8c]          ; 020BFD68 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020BFD6C d40190e5
	tst      r0, #1                   ; 020BFD70 010010e3
	movne    sb, #0x13                ; 020BFD74 1390a013
	bne      .loc_020BFDB4            ; 020BFD78 0d00001a
	tst      r0, #2                   ; 020BFD7C 020010e3
	bne      .loc_020BFD8C            ; 020BFD80 0100001a
	tst      r0, #4                   ; 020BFD84 040010e3
	beq      .loc_020BFD94            ; 020BFD88 0100000a
.loc_020BFD8C:
	mov      sb, #0x15                ; 020BFD8C 1590a0e3
	b        .loc_020BFDB4            ; 020BFD90 070000ea
.loc_020BFD94:
	tst      r0, #8                   ; 020BFD94 080010e3
	movne    sb, #0x16                ; 020BFD98 1690a013
	bne      .loc_020BFDB4            ; 020BFD9C 0400001a
	tst      r0, #0x10                ; 020BFDA0 100010e3
	bne      .loc_020BFDB0            ; 020BFDA4 0100001a
	tst      r0, #0x20                ; 020BFDA8 200010e3
	beq      .loc_020BFDB4            ; 020BFDAC 0000000a
.loc_020BFDB0:
	mov      sb, #0x14                ; 020BFDB0 1490a0e3
.loc_020BFDB4:
	cmp      sb, #0                   ; 020BFDB4 000059e3
	beq      .loc_020BFE04            ; 020BFDB8 1100000a
	lsl      r0, sb, #1               ; 020BFDBC 8900a0e1
	bl       Sub_020CA2EC             ; 020BFDC0 492900eb
	ldr      r1, [r4, #0x8c]          ; 020BFDC4 8c1094e5
	mov      r5, r0                   ; 020BFDC8 0050a0e1
	ldr      r0, [r1, #0x3c]          ; 020BFDCC 3c0091e5
	bl       ObjDestroy               ; 020BFDD0 f313ffeb
	mov      r0, #5                   ; 020BFDD4 0500a0e3
	bl       Thunk_020CA2DC           ; 020BFDD8 3f2900eb
	mov      r3, r5                   ; 020BFDDC 0530a0e1
	ldr      r1, [r4, #0x20]          ; 020BFDE0 201094e5
	ldr      r2, [r4, #0x2c]          ; 020BFDE4 2c2094e5
	lsl      r1, r1, #0x10            ; 020BFDE8 0118a0e1
	asr      r1, r1, #0x10            ; 020BFDEC 4118a0e1
	lsl      r2, r2, #0x10            ; 020BFDF0 0228a0e1
	asr      r2, r2, #0x10            ; 020BFDF4 4228a0e1
	bl       ObjCreateFromTemplate    ; 020BFDF8 9be0ffeb
	ldr      r1, [r4, #0x8c]          ; 020BFDFC 8c1094e5
	str      r0, [r1, #0x3c]          ; 020BFE00 3c0081e5
.loc_020BFE04:
	ldr      r1, [r4, #0x8c]          ; 020BFE04 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020BFE08 d40191e5
	tst      r0, #0x40                ; 020BFE0C 400010e3
	beq      .loc_020BFE20            ; 020BFE10 0200000a
	ldr      r0, [r1, #0x3c]          ; 020BFE14 3c0091e5
	mov      r1, #2                   ; 020BFE18 0210a0e3
	bl       ObjFlagsSet              ; 020BFE1C 9814ffeb
.loc_020BFE20:
	ldr      r2, [r4, #0x8c]          ; 020BFE20 8c2094e5
	mov      r0, r4                   ; 020BFE24 0400a0e1
	add      r1, r2, #0x200           ; 020BFE28 021c82e2
	ldrsh    r3, [r1, #0x1a]          ; 020BFE2C fa31d1e1
	ldr      r2, [r2, #0x1cc]         ; 020BFE30 cc2192e5
	mov      r1, r7                   ; 020BFE34 0710a0e1
	bl       Sub_020BFF0C             ; 020BFE38 330000eb
	add      sp, sp, #8               ; 020BFE3C 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BFE40 f087bde8


MenuDigimonStrengthUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020BFE44, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020BFE44 00c09fe5
	bx       ip                       ; 020BFE48 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020BFE4C


MenuDigimonStrengthEnd::
; Contains a loop
; arm at 0x020BFE50, 0xBC bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, MenuSub_020B8E68, MenuSub_020B8F48, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BFE50 38402de9
	bl       TaskGetCurrent           ; 020BFE54 b9e4feeb
	mov      r4, r0                   ; 020BFE58 0040a0e1
	mov      r5, #0                   ; 020BFE5C 0050a0e3
.loc_020BFE60:
	ldr      r0, [r4, #0x8c]          ; 020BFE60 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 020BFE64 050190e7
	bl       CanvasFree               ; 020BFE68 26e1ffeb
	add      r0, r5, #1               ; 020BFE6C 010085e2
	lsl      r0, r0, #0x10            ; 020BFE70 0008a0e1
	asr      r5, r0, #0x10            ; 020BFE74 4058a0e1
	cmp      r5, #4                   ; 020BFE78 040055e3
	blt      .loc_020BFE60            ; 020BFE7C f7ffffba
	mov      r5, #0                   ; 020BFE80 0050a0e3
	mov      r0, r5                   ; 020BFE84 0500a0e1
	bl       ResourceRefRelease       ; 020BFE88 c523ffeb
	mov      r0, #3                   ; 020BFE8C 0300a0e3
	bl       ResourceRefRelease       ; 020BFE90 c323ffeb
	mov      r0, r4                   ; 020BFE94 0400a0e1
	mov      r1, #1                   ; 020BFE98 0110a0e3
	bl       UiObjSlotsResetOrFree    ; 020BFE9C 2a1b00eb
.loc_020BFEA0:
	ldr      r0, [r4, #0x8c]          ; 020BFEA0 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020BFEA4 050180e0
	ldr      r0, [r0, #0xf4]          ; 020BFEA8 f40090e5
	bl       MenuSub_020B8E68         ; 020BFEAC ede3ffeb
	add      r0, r5, #1               ; 020BFEB0 010085e2
	lsl      r0, r0, #0x10            ; 020BFEB4 0008a0e1
	asr      r5, r0, #0x10            ; 020BFEB8 4058a0e1
	cmp      r5, #2                   ; 020BFEBC 020055e3
	blt      .loc_020BFEA0            ; 020BFEC0 f6ffffba
	mov      r5, #0                   ; 020BFEC4 0050a0e3
.loc_020BFEC8:
	ldr      r0, [r4, #0x8c]          ; 020BFEC8 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020BFECC 050180e0
	ldr      r0, [r0, #0x124]         ; 020BFED0 240190e5
	bl       MenuSub_020B8F48         ; 020BFED4 1be4ffeb
	add      r0, r5, #1               ; 020BFED8 010085e2
	lsl      r0, r0, #0x10            ; 020BFEDC 0008a0e1
	asr      r5, r0, #0x10            ; 020BFEE0 4058a0e1
	cmp      r5, #2                   ; 020BFEE4 020055e3
	blt      .loc_020BFEC8            ; 020BFEE8 f6ffffba
	mov      r5, #1                   ; 020BFEEC 0150a0e3
	mov      r0, r4                   ; 020BFEF0 0400a0e1
	mov      r1, r5                   ; 020BFEF4 0510a0e1
	bl       UiBackgroundFree         ; 020BFEF8 ff1f00eb
	mov      r0, r4                   ; 020BFEFC 0400a0e1
	mov      r1, r5                   ; 020BFF00 0510a0e1
	bl       UiMsgSlotFree            ; 020BFF04 882000eb
	pop      {r3, r4, r5, pc}         ; 020BFF08 3880bde8


Sub_020BFF0C::
; Uses multiply instructions
; Contains a loop
; arm at 0x020BFF0C, 0x5A4 bytes
; calls: CanvasClear, CanvasDrawText, CanvasUpload, CanvasDrawNumber, Sub_020C7B44, Sub_020B8650, Sub_020B8E2C, Sub_020B8F10 ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020BFF0C f84f2de9
	sub      sp, sp, #0x38            ; 020BFF10 38d04de2
	mov      r4, #0                   ; 020BFF14 0040a0e3
	mov      sl, r0                   ; 020BFF18 00a0a0e1
	mov      r7, r1                   ; 020BFF1C 0170a0e1
	mov      r5, r2                   ; 020BFF20 0250a0e1
	mov      fp, r3                   ; 020BFF24 03b0a0e1
	mov      r6, r4                   ; 020BFF28 0460a0e1
.loc_020BFF2C:
	ldr      r0, [sl, #0x8c]          ; 020BFF2C 8c009ae5
	add      r0, r0, r6, lsl #2       ; 020BFF30 060180e0
	ldr      r0, [r0, #4]             ; 020BFF34 040090e5
	bl       CanvasClear              ; 020BFF38 e424ffeb
	add      r0, r6, #1               ; 020BFF3C 010086e2
	lsl      r0, r0, #0x10            ; 020BFF40 0008a0e1
	asr      r6, r0, #0x10            ; 020BFF44 4068a0e1
	cmp      r6, #3                   ; 020BFF48 030056e3
	blt      .loc_020BFF2C            ; 020BFF4C f6ffffba
	cmp      r7, #0                   ; 020BFF50 000057e3
	bne      .loc_020BFF64            ; 020BFF54 0200001a
	cmp      r5, #0                   ; 020BFF58 000055e3
	addeq    sp, sp, #0x38            ; 020BFF5C 38d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BFF60 f88fbd08
.loc_020BFF64:
	cmp      r7, #1                   ; 020BFF64 010057e3
	bne      .loc_020BFF78            ; 020BFF68 0200001a
	cmn      fp, #1                   ; 020BFF6C 01007be3
	addeq    sp, sp, #0x38            ; 020BFF70 38d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BFF74 f88fbd08
.loc_020BFF78:
	cmp      r7, #0                   ; 020BFF78 000057e3
	ldrsheq  fp, [r5, #0xc]           ; 020BFF7C fcb0d501
	cmp      r7, #0                   ; 020BFF80 000057e3
	bne      .loc_020C0174            ; 020BFF84 7a00001a
	ldr      r0, [sl, #0x8c]          ; 020BFF88 8c009ae5
	mvn      r8, #0                   ; 020BFF8C 0080e0e3
	ldr      r7, [r0, #0xc]           ; 020BFF90 0c7090e5
	mov      r1, r4                   ; 020BFF94 0410a0e1
	mov      r0, r7                   ; 020BFF98 0700a0e1
	mov      r2, r4                   ; 020BFF9C 0420a0e1
	mov      r3, r4                   ; 020BFFA0 0430a0e1
	str      r8, [sp]                 ; 020BFFA4 00808de5
	add      r6, r5, #0xe             ; 020BFFA8 0e6085e2
	str      r6, [sp, #4]             ; 020BFFAC 04608de5
	bl       CanvasDrawText           ; 020BFFB0 b124ffeb
	mov      r0, r7                   ; 020BFFB4 0700a0e1
	bl       CanvasUpload             ; 020BFFB8 b924ffeb
	mov      r7, #8                   ; 020BFFBC 0870a0e3
	str      r7, [sp]                 ; 020BFFC0 00708de5
	str      r4, [sp, #4]             ; 020BFFC4 04408de5
	ldr      r0, [sl, #0x8c]          ; 020BFFC8 8c009ae5
	mov      r6, #0x10                ; 020BFFCC 1060a0e3
	ldrsb    r1, [r5, #0x3c]          ; 020BFFD0 dc13d5e1
	ldr      r0, [r0, #4]             ; 020BFFD4 040090e5
	mov      r2, r6                   ; 020BFFD8 0620a0e1
	mov      r3, r4                   ; 020BFFDC 0430a0e1
	bl       CanvasDrawNumber         ; 020BFFE0 6ce1ffeb
	str      r7, [sp]                 ; 020BFFE4 00708de5
	str      r4, [sp, #4]             ; 020BFFE8 04408de5
	ldr      r0, [sl, #0x8c]          ; 020BFFEC 8c009ae5
	ldrsb    r1, [r5, #0x3d]          ; 020BFFF0 dd13d5e1
	ldr      r0, [r0, #4]             ; 020BFFF4 040090e5
	mov      r2, r6                   ; 020BFFF8 0620a0e1
	mov      r3, r6                   ; 020BFFFC 0630a0e1
	bl       CanvasDrawNumber         ; 020C0000 64e1ffeb
	str      r7, [sp]                 ; 020C0004 00708de5
	str      r4, [sp, #4]             ; 020C0008 04408de5
	ldr      r0, [sl, #0x8c]          ; 020C000C 8c009ae5
	ldrsh    r1, [r5, #0x30]          ; 020C0010 f013d5e1
	ldr      r0, [r0, #4]             ; 020C0014 040090e5
	mov      r2, r6                   ; 020C0018 0620a0e1
	mov      r3, #0x20                ; 020C001C 2030a0e3
	bl       CanvasDrawNumber         ; 020C0020 5ce1ffeb
	str      r7, [sp]                 ; 020C0024 00708de5
	str      r4, [sp, #4]             ; 020C0028 04408de5
	ldr      r0, [sl, #0x8c]          ; 020C002C 8c009ae5
	ldrsh    r1, [r5, #0x32]          ; 020C0030 f213d5e1
	ldr      r0, [r0, #4]             ; 020C0034 040090e5
	mov      r2, r6                   ; 020C0038 0620a0e1
	mov      r3, #0x30                ; 020C003C 3030a0e3
	bl       CanvasDrawNumber         ; 020C0040 54e1ffeb
	str      r7, [sp]                 ; 020C0044 00708de5
	str      r4, [sp, #4]             ; 020C0048 04408de5
	ldr      r0, [sl, #0x8c]          ; 020C004C 8c009ae5
	ldrsh    r1, [r5, #0x34]          ; 020C0050 f413d5e1
	ldr      r0, [r0, #4]             ; 020C0054 040090e5
	mov      r2, r6                   ; 020C0058 0620a0e1
	mov      r3, #0x40                ; 020C005C 4030a0e3
	bl       CanvasDrawNumber         ; 020C0060 4ce1ffeb
	mov      r0, r5                   ; 020C0064 0500a0e1
	add      r1, sp, #8               ; 020C0068 08108de2
	bl       Sub_020C7B44             ; 020C006C b41e00eb
	ldrsh    r1, [sp, #0x12]          ; 020C0070 f211dde1
	ldrsh    r0, [sp, #0x14]          ; 020C0074 f401dde1
	add      r0, r1, r0               ; 020C0078 000081e0
	lsl      r0, r0, #0x10            ; 020C007C 0008a0e1
	asr      r1, r0, #0x10            ; 020C0080 4018a0e1
	cmp      r1, #0                   ; 020C0084 000051e3
	ble      .loc_020C00AC            ; 020C0088 070000da
	add      r0, r8, #0x3e8           ; 020C008C fa0f88e2
	cmp      r1, r0                   ; 020C0090 000051e1
	movge    r1, r0                   ; 020C0094 0010a0a1
	ldr      r0, [sl, #0x8c]          ; 020C0098 8c009ae5
	mov      r2, #0x18                ; 020C009C 1820a0e3
	ldr      r0, [r0, #4]             ; 020C00A0 040090e5
	mov      r3, #0x20                ; 020C00A4 2030a0e3
	bl       Sub_020B8650             ; 020C00A8 68e1ffeb
.loc_020C00AC:
	ldrsh    r1, [sp, #0x16]          ; 020C00AC f611dde1
	ldrsh    r0, [sp, #0x18]          ; 020C00B0 f801dde1
	add      r0, r1, r0               ; 020C00B4 000081e0
	lsl      r0, r0, #0x10            ; 020C00B8 0008a0e1
	asr      r1, r0, #0x10            ; 020C00BC 4018a0e1
	cmp      r1, #0                   ; 020C00C0 000051e3
	ble      .loc_020C00E8            ; 020C00C4 070000da
	ldr      r0, [pc, #0x3dc]         ; 020C00C8 dc039fe5
	mov      r2, #0x18                ; 020C00CC 1820a0e3
	cmp      r1, r0                   ; 020C00D0 000051e1
	movge    r1, r0                   ; 020C00D4 0010a0a1
	ldr      r0, [sl, #0x8c]          ; 020C00D8 8c009ae5
	mov      r3, #0x30                ; 020C00DC 3030a0e3
	ldr      r0, [r0, #4]             ; 020C00E0 040090e5
	bl       Sub_020B8650             ; 020C00E4 59e1ffeb
.loc_020C00E8:
	ldrsh    r1, [sp, #0x1a]          ; 020C00E8 fa11dde1
	ldrsh    r0, [sp, #0x1c]          ; 020C00EC fc01dde1
	add      r0, r1, r0               ; 020C00F0 000081e0
	lsl      r0, r0, #0x10            ; 020C00F4 0008a0e1
	asr      r1, r0, #0x10            ; 020C00F8 4018a0e1
	cmp      r1, #0                   ; 020C00FC 000051e3
	ble      .loc_020C0124            ; 020C0100 070000da
	ldr      r0, [pc, #0x3a0]         ; 020C0104 a0039fe5
	mov      r2, #0x18                ; 020C0108 1820a0e3
	cmp      r1, r0                   ; 020C010C 000051e1
	movge    r1, r0                   ; 020C0110 0010a0a1
	ldr      r0, [sl, #0x8c]          ; 020C0114 8c009ae5
	mov      r3, #0x40                ; 020C0118 4030a0e3
	ldr      r0, [r0, #4]             ; 020C011C 040090e5
	bl       Sub_020B8650             ; 020C0120 4ae1ffeb
.loc_020C0124:
	ldr      r0, [sl, #0x8c]          ; 020C0124 8c009ae5
	ldrsh    r1, [r5, #0x28]          ; 020C0128 f812d5e1
	ldrsh    r2, [r5, #0x2a]          ; 020C012C fa22d5e1
	ldr      r0, [r0, #0xf4]          ; 020C0130 f40090e5
	bl       Sub_020B8E2C             ; 020C0134 3ce3ffeb
	ldr      r0, [sl, #0x8c]          ; 020C0138 8c009ae5
	ldrsh    r1, [r5, #0x2c]          ; 020C013C fc12d5e1
	ldrsh    r2, [r5, #0x2e]          ; 020C0140 fe22d5e1
	ldr      r0, [r0, #0xf8]          ; 020C0144 f80090e5
	bl       Sub_020B8E2C             ; 020C0148 37e3ffeb
	ldr      r0, [sl, #0x8c]          ; 020C014C 8c009ae5
	ldrsh    r1, [r5, #0x28]          ; 020C0150 f812d5e1
	ldrsh    r2, [r5, #0x2a]          ; 020C0154 fa22d5e1
	ldr      r0, [r0, #0x124]         ; 020C0158 240190e5
	bl       Sub_020B8F10             ; 020C015C 6be3ffeb
	ldr      r0, [sl, #0x8c]          ; 020C0160 8c009ae5
	ldrsh    r1, [r5, #0x2c]          ; 020C0164 fc12d5e1
	ldr      r0, [r0, #0x128]         ; 020C0168 280190e5
	ldrsh    r2, [r5, #0x2e]          ; 020C016C fe22d5e1
	b        .loc_020C02C4            ; 020C0170 530000ea
.loc_020C0174:
	mov      r0, fp                   ; 020C0174 0b00a0e1
	bl       SpeciesGetInfo           ; 020C0178 96b1ffeb
	mov      r7, r0                   ; 020C017C 0070a0e1
	ldr      r0, [r7, #4]             ; 020C0180 040097e5
	ldrsh    r0, [r0, #0xe]           ; 020C0184 fe00d0e1
	bl       MsgGetStringBank7        ; 020C0188 b91801eb
	ldr      r1, [sl, #0x8c]          ; 020C018C 8c109ae5
	mvn      r2, #0                   ; 020C0190 0020e0e3
	ldr      r5, [r1, #0xc]           ; 020C0194 0c5091e5
	mov      r1, r4                   ; 020C0198 0410a0e1
	str      r2, [sp]                 ; 020C019C 00208de5
	str      r0, [sp, #4]             ; 020C01A0 04008de5
	mov      r0, r5                   ; 020C01A4 0500a0e1
	mov      r2, r4                   ; 020C01A8 0420a0e1
	mov      r3, r4                   ; 020C01AC 0430a0e1
	bl       CanvasDrawText           ; 020C01B0 3124ffeb
	mov      r0, r5                   ; 020C01B4 0500a0e1
	bl       CanvasUpload             ; 020C01B8 3924ffeb
	mov      r6, #8                   ; 020C01BC 0860a0e3
	str      r6, [sp]                 ; 020C01C0 00608de5
	str      r4, [sp, #4]             ; 020C01C4 04408de5
	ldr      r0, [sl, #0x8c]          ; 020C01C8 8c009ae5
	mov      r5, #0x10                ; 020C01CC 1050a0e3
	ldr      r0, [r0, #4]             ; 020C01D0 040090e5
	mov      r1, #1                   ; 020C01D4 0110a0e3
	mov      r2, r5                   ; 020C01D8 0520a0e1
	mov      r3, r4                   ; 020C01DC 0430a0e1
	bl       CanvasDrawNumber         ; 020C01E0 ece0ffeb
	ldr      r0, [sl, #0x8c]          ; 020C01E4 8c009ae5
	mov      r1, #2                   ; 020C01E8 0210a0e3
	ldr      r0, [r0, #4]             ; 020C01EC 040090e5
	mov      r2, r6                   ; 020C01F0 0620a0e1
	mov      r3, r5                   ; 020C01F4 0530a0e1
	bl       Sub_020B86B4             ; 020C01F8 2de1ffeb
	str      r6, [sp]                 ; 020C01FC 00608de5
	str      r4, [sp, #4]             ; 020C0200 04408de5
	ldr      r1, [r7]                 ; 020C0204 001097e5
	ldr      r0, [sl, #0x8c]          ; 020C0208 8c009ae5
	ldrsh    r1, [r1, #0xa]           ; 020C020C fa10d1e1
	ldr      r0, [r0, #4]             ; 020C0210 040090e5
	mov      r2, r5                   ; 020C0214 0520a0e1
	mov      r3, #0x20                ; 020C0218 2030a0e3
	bl       CanvasDrawNumber         ; 020C021C dde0ffeb
	str      r6, [sp]                 ; 020C0220 00608de5
	str      r4, [sp, #4]             ; 020C0224 04408de5
	ldr      r1, [r7]                 ; 020C0228 001097e5
	ldr      r0, [sl, #0x8c]          ; 020C022C 8c009ae5
	ldrsh    r1, [r1, #0xc]           ; 020C0230 fc10d1e1
	ldr      r0, [r0, #4]             ; 020C0234 040090e5
	mov      r2, r5                   ; 020C0238 0520a0e1
	mov      r3, #0x30                ; 020C023C 3030a0e3
	bl       CanvasDrawNumber         ; 020C0240 d4e0ffeb
	str      r6, [sp]                 ; 020C0244 00608de5
	str      r4, [sp, #4]             ; 020C0248 04408de5
	ldr      r1, [r7]                 ; 020C024C 001097e5
	ldr      r0, [sl, #0x8c]          ; 020C0250 8c009ae5
	ldrsh    r1, [r1, #0xe]           ; 020C0254 fe10d1e1
	ldr      r0, [r0, #4]             ; 020C0258 040090e5
	mov      r2, r5                   ; 020C025C 0520a0e1
	mov      r3, #0x40                ; 020C0260 4030a0e3
	bl       CanvasDrawNumber         ; 020C0264 cbe0ffeb
	ldr      r1, [r7]                 ; 020C0268 001097e5
	ldr      r0, [sl, #0x8c]          ; 020C026C 8c009ae5
	ldrsh    r1, [r1, #6]             ; 020C0270 f610d1e1
	ldr      r0, [r0, #0xf4]          ; 020C0274 f40090e5
	mov      r2, r1                   ; 020C0278 0120a0e1
	bl       Sub_020B8E2C             ; 020C027C eae2ffeb
	ldr      r1, [r7]                 ; 020C0280 001097e5
	ldr      r0, [sl, #0x8c]          ; 020C0284 8c009ae5
	ldrsh    r1, [r1, #8]             ; 020C0288 f810d1e1
	ldr      r0, [r0, #0xf8]          ; 020C028C f80090e5
	mov      r2, r1                   ; 020C0290 0120a0e1
	bl       Sub_020B8E2C             ; 020C0294 e4e2ffeb
	ldr      r1, [r7]                 ; 020C0298 001097e5
	ldr      r0, [sl, #0x8c]          ; 020C029C 8c009ae5
	ldrsh    r1, [r1, #6]             ; 020C02A0 f610d1e1
	ldr      r0, [r0, #0x124]         ; 020C02A4 240190e5
	mov      r2, r1                   ; 020C02A8 0120a0e1
	bl       Sub_020B8F10             ; 020C02AC 17e3ffeb
	ldr      r1, [r7]                 ; 020C02B0 001097e5
	ldr      r0, [sl, #0x8c]          ; 020C02B4 8c009ae5
	ldrsh    r1, [r1, #8]             ; 020C02B8 f810d1e1
	ldr      r0, [r0, #0x128]         ; 020C02BC 280190e5
	mov      r2, r1                   ; 020C02C0 0120a0e1
.loc_020C02C4:
	bl       Sub_020B8F10             ; 020C02C4 11e3ffeb
	mov      r5, #0                   ; 020C02C8 0050a0e3
	mov      sb, r5                   ; 020C02CC 0590a0e1
	mov      r7, #1                   ; 020C02D0 0170a0e3
	mvn      r6, #0                   ; 020C02D4 0060e0e3
	mov      r4, #0x28                ; 020C02D8 2840a0e3
.loc_020C02DC:
	add      r0, sb, #5               ; 020C02DC 050089e2
	lsl      r0, r0, #1               ; 020C02E0 8000a0e1
	bl       Sub_020CA2EC             ; 020C02E4 002800eb
	mov      r2, r0                   ; 020C02E8 0020a0e1
	mov      r0, sl                   ; 020C02EC 0a00a0e1
	mov      r1, r7                   ; 020C02F0 0710a0e1
	bl       UiMsgSlotGetString       ; 020C02F4 921f00eb
	ldr      r2, [sl, #0x8c]          ; 020C02F8 8c209ae5
	mov      r1, r5                   ; 020C02FC 0510a0e1
	ldr      r8, [r2, #8]             ; 020C0300 088092e5
	mul      r2, sb, r4               ; 020C0304 990402e0
	str      r6, [sp]                 ; 020C0308 00608de5
	str      r0, [sp, #4]             ; 020C030C 04008de5
	mov      r0, r8                   ; 020C0310 0800a0e1
	mov      r3, r5                   ; 020C0314 0530a0e1
	bl       CanvasDrawText           ; 020C0318 d723ffeb
	mov      r0, r8                   ; 020C031C 0800a0e1
	bl       CanvasUpload             ; 020C0320 df23ffeb
	add      r0, sb, #1               ; 020C0324 010089e2
	lsl      r0, r0, #0x10            ; 020C0328 0008a0e1
	asr      sb, r0, #0x10            ; 020C032C 4098a0e1
	cmp      sb, #3                   ; 020C0330 030059e3
	blt      .loc_020C02DC            ; 020C0334 e8ffffba
	ldr      r0, [sl, #0x8c]          ; 020C0338 8c009ae5
	ldr      r0, [r0, #0x28]          ; 020C033C 280090e5
	bl       ObjDestroy               ; 020C0340 9712ffeb
	mov      r0, fp                   ; 020C0344 0b00a0e1
	bl       SpeciesGetInfo           ; 020C0348 22b1ffeb
	mov      r8, r0                   ; 020C034C 0080a0e1
	mov      r0, r5                   ; 020C0350 0500a0e1
	bl       Thunk_020CA2DC           ; 020C0354 e02700eb
	ldr      r3, [r8, #4]             ; 020C0358 043098e5
	ldr      r1, [sl, #0x20]          ; 020C035C 20109ae5
	ldr      r2, [sl, #0x30]          ; 020C0360 30209ae5
	lsl      r1, r1, #0x10            ; 020C0364 0118a0e1
	lsl      r2, r2, #0x10            ; 020C0368 0228a0e1
	ldrsh    r3, [r3]                 ; 020C036C f030d3e1
	asr      r1, r1, #0x10            ; 020C0370 4118a0e1
	asr      r2, r2, #0x10            ; 020C0374 4228a0e1
	bl       ObjCreateFromTemplate    ; 020C0378 3bdfffeb
	ldr      r2, [sl, #0x8c]          ; 020C037C 8c209ae5
	mov      r1, #5                   ; 020C0380 0510a0e3
	str      r0, [r2, #0x28]          ; 020C0384 280082e5
	ldr      r0, [sl, #0x8c]          ; 020C0388 8c009ae5
	ldr      r0, [r0, #0x28]          ; 020C038C 280090e5
	bl       ObjSetAnim               ; 020C0390 da12ffeb
	ldr      r1, [r8]                 ; 020C0394 001098e5
	add      r4, sp, #0x1e            ; 020C0398 1e408de2
	ldrsb    r1, [r1, #2]             ; 020C039C d210d1e1
	mov      r0, #2                   ; 020C03A0 0200a0e3
	mov      r2, r4                   ; 020C03A4 0420a0e1
	bl       Sub_020C6E30             ; 020C03A8 a01a00eb
	ldr      r0, [sl, #0x8c]          ; 020C03AC 8c009ae5
	ldrsh    r1, [sp, #0x26]          ; 020C03B0 f612dde1
	ldr      r0, [r0, #0x2c]          ; 020C03B4 2c0090e5
	bl       ObjSetAnim               ; 020C03B8 d012ffeb
	ldrh     r0, [sp, #0x28]          ; 020C03BC b802dde1
	bl       MsgGetStringBank7        ; 020C03C0 2b1801eb
	ldr      r1, [sl, #0x8c]          ; 020C03C4 8c109ae5
	mov      fp, #0x10                ; 020C03C8 10b0a0e3
	ldr      sb, [r1, #8]             ; 020C03CC 089091e5
	mov      r1, fp                   ; 020C03D0 0b10a0e1
	str      r6, [sp]                 ; 020C03D4 00608de5
	str      r0, [sp, #4]             ; 020C03D8 04008de5
	mov      r0, sb                   ; 020C03DC 0900a0e1
	mov      r2, fp                   ; 020C03E0 0b20a0e1
	mov      r3, r5                   ; 020C03E4 0530a0e1
	bl       CanvasDrawText           ; 020C03E8 a323ffeb
	mov      r0, sb                   ; 020C03EC 0900a0e1
	bl       CanvasUpload             ; 020C03F0 ab23ffeb
	ldr      r1, [r8]                 ; 020C03F4 001098e5
	mov      r0, r5                   ; 020C03F8 0500a0e1
	ldrsb    r1, [r1, #3]             ; 020C03FC d310d1e1
	mov      r2, r4                   ; 020C0400 0420a0e1
	bl       Sub_020C6E30             ; 020C0404 891a00eb
	ldr      r0, [sl, #0x8c]          ; 020C0408 8c009ae5
	ldrsh    r1, [sp, #0x1e]          ; 020C040C fe11dde1
	ldr      r0, [r0, #0x30]          ; 020C0410 300090e5
	bl       ObjSetAnim               ; 020C0414 b912ffeb
	ldrh     r0, [sp, #0x20]          ; 020C0418 b002dde1
	bl       MsgGetStringBank7        ; 020C041C 141801eb
	ldr      r2, [sl, #0x8c]          ; 020C0420 8c209ae5
	mov      r1, fp                   ; 020C0424 0b10a0e1
	ldr      sb, [r2, #8]             ; 020C0428 089092e5
	mov      r2, #0x38                ; 020C042C 3820a0e3
	str      r6, [sp]                 ; 020C0430 00608de5
	str      r0, [sp, #4]             ; 020C0434 04008de5
	mov      r0, sb                   ; 020C0438 0900a0e1
	mov      r3, r5                   ; 020C043C 0530a0e1
	bl       CanvasDrawText           ; 020C0440 8d23ffeb
	mov      r0, sb                   ; 020C0444 0900a0e1
	bl       CanvasUpload             ; 020C0448 9523ffeb
	ldr      r1, [r8]                 ; 020C044C 001098e5
	mov      r0, r7                   ; 020C0450 0700a0e1
	ldrsb    r1, [r1, #4]             ; 020C0454 d410d1e1
	mov      r2, r4                   ; 020C0458 0420a0e1
	bl       Sub_020C6E30             ; 020C045C 731a00eb
	ldr      r0, [sl, #0x8c]          ; 020C0460 8c009ae5
	ldrsh    r1, [sp, #0x22]          ; 020C0464 f212dde1
	ldr      r0, [r0, #0x34]          ; 020C0468 340090e5
	bl       ObjSetAnim               ; 020C046C a312ffeb
	ldrh     r0, [sp, #0x24]          ; 020C0470 b402dde1
	bl       MsgGetStringBank7        ; 020C0474 fe1701eb
	ldr      r2, [sl, #0x8c]          ; 020C0478 8c209ae5
	mov      r1, fp                   ; 020C047C 0b10a0e1
	ldr      r4, [r2, #8]             ; 020C0480 084092e5
	mov      r3, r5                   ; 020C0484 0530a0e1
	str      r6, [sp]                 ; 020C0488 00608de5
	str      r0, [sp, #4]             ; 020C048C 04008de5
	mov      r0, r4                   ; 020C0490 0400a0e1
	mov      r2, #0x60                ; 020C0494 6020a0e3
	bl       CanvasDrawText           ; 020C0498 7723ffeb
	mov      r0, r4                   ; 020C049C 0400a0e1
	bl       CanvasUpload             ; 020C04A0 7f23ffeb
	add      sp, sp, #0x38            ; 020C04A4 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C04A8 f88fbde8
	.word    0x000003E7          ; 020C04AC


MenuDigimonStrengthEvent::
; General logic (not yet identified)
; arm at 0x020C04B0, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020C04B0 0f002de9


Sub_020C04B4::
; General logic (not yet identified)
; arm at 0x020C04B4, 0x44 bytes
; calls: Sub_020BFF0C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020C04B4 08402de9
	ldr      r1, [sp, #0xc]           ; 020C04B8 0c109de5
	ldr      r3, [sp, #0x10]          ; 020C04BC 10309de5
	cmp      r1, #0x10                ; 020C04C0 100051e3
	popne    {r3, lr}                 ; 020C04C4 0840bd18
	addne    sp, sp, #0x10            ; 020C04C8 10d08d12
	bxne     lr                       ; 020C04CC 1eff2f11
	ldr      r2, [r0, #0x8c]          ; 020C04D0 8c2090e5
	mov      r1, #0                   ; 020C04D4 0010a0e3
	str      r3, [r2, #0x1cc]         ; 020C04D8 cc3182e5
	ldr      r2, [r0, #0x8c]          ; 020C04DC 8c2090e5
	sub      r3, r1, #1               ; 020C04E0 013041e2
	ldr      r2, [r2, #0x1cc]         ; 020C04E4 cc2192e5
	bl       Sub_020BFF0C             ; 020C04E8 87feffeb
	pop      {r3, lr}                 ; 020C04EC 0840bde8
	add      sp, sp, #0x10            ; 020C04F0 10d08de2
	bx       lr                       ; 020C04F4 1eff2fe1


MenuDigimonProfileStart::
; Contains a loop
; arm at 0x020C04F8, 0x3FC bytes
; calls: MenuSub_020CA2C8, UiBackgroundLoad, MenuSub_020CA310, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA300, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020C04F8 f0472de9
	sub      sp, sp, #8               ; 020C04FC 08d04de2
	mov      sb, r0                   ; 020C0500 0090a0e1
	ldr      r0, [sb, #0x8c]          ; 020C0504 8c0099e5
	mov      r7, #0                   ; 020C0508 0070a0e3
	str      r7, [r0, #0x1d4]         ; 020C050C d47180e5
	ldr      r0, [sb, #0x40]          ; 020C0510 400099e5
	mvn      r6, #0                   ; 020C0514 0060e0e3
	ldrh     r0, [r0]                 ; 020C0518 b000d0e1
	mov      r1, r7                   ; 020C051C 0710a0e1
	mov      r4, r7                   ; 020C0520 0740a0e1
	tst      r0, #0x100               ; 020C0524 010c10e3
	bne      .loc_020C0534            ; 020C0528 0100001a
	tst      r0, #4                   ; 020C052C 040010e3
	beq      .loc_020C0554            ; 020C0530 0700000a
.loc_020C0534:
	ldr      r0, [sb, #0x8c]          ; 020C0534 8c0099e5
	mov      r7, #1                   ; 020C0538 0170a0e3
	str      r1, [r0, #0x1cc]         ; 020C053C cc1180e5
	ldr      r1, [sb, #0x48]          ; 020C0540 481099e5
	ldr      r0, [sb, #0x8c]          ; 020C0544 8c0099e5
	ldrsh    r1, [r1]                 ; 020C0548 f010d1e1
	add      r0, r0, #0x200           ; 020C054C 020c80e2
	b        .loc_020C05A4            ; 020C0550 130000ea
.loc_020C0554:
	tst      r0, #0x10                ; 020C0554 100010e3
	bne      .loc_020C0564            ; 020C0558 0100001a
	tst      r0, #0x20                ; 020C055C 200010e3
	beq      .loc_020C0580            ; 020C0560 0600000a
.loc_020C0564:
	ldr      r1, [sb, #0x5c]          ; 020C0564 5c1099e5
	ldr      r0, [sb, #0x8c]          ; 020C0568 8c0099e5
	mov      r7, #0                   ; 020C056C 0070a0e3
	str      r1, [r0, #0x1cc]         ; 020C0570 cc1180e5
	ldr      r0, [sb, #0x8c]          ; 020C0574 8c0099e5
	sub      r1, r7, #1               ; 020C0578 011047e2
	b        .loc_020C05A0            ; 020C057C 070000ea
.loc_020C0580:
	ldr      r1, [sb, #0x44]          ; 020C0580 441099e5
	ldr      r0, [sb, #0x8c]          ; 020C0584 8c0099e5
	ldrsh    r2, [r1]                 ; 020C0588 f020d1e1
	sub      r1, r7, #1               ; 020C058C 011047e2
	add      r2, sb, r2, lsl #2       ; 020C0590 022189e0
	ldr      r2, [r2, #0x74]          ; 020C0594 742092e5
	str      r2, [r0, #0x1cc]         ; 020C0598 cc2180e5
	ldr      r0, [sb, #0x8c]          ; 020C059C 8c0099e5
.loc_020C05A0:
	add      r0, r0, #0x200           ; 020C05A0 020c80e2
.loc_020C05A4:
	strh     r1, [r0, #0x1a]          ; 020C05A4 ba11c0e1
	ldr      r0, [sb, #0x34]          ; 020C05A8 340099e5
	cmp      r0, #0x49                ; 020C05AC 490050e3
	ldreq    r1, [sb, #0x8c]          ; 020C05B0 8c109905
	ldreq    r0, [r1, #0x1d4]         ; 020C05B4 d4019105
	orreq    r0, r0, #2               ; 020C05B8 02008003
	streq    r0, [r1, #0x1d4]         ; 020C05BC d4018105
	ldr      r0, [sb, #0x34]          ; 020C05C0 340099e5
	cmp      r0, #0x4d                ; 020C05C4 4d0050e3
	bne      .loc_020C0608            ; 020C05C8 0e00001a
	ldr      r1, [sb, #0x68]          ; 020C05CC 681099e5
	ldr      r0, [sb, #0x8c]          ; 020C05D0 8c0099e5
	ldr      r1, [r1]                 ; 020C05D4 001091e5
	str      r1, [r0, #0x1cc]         ; 020C05D8 cc1180e5
	ldr      r0, [sb, #0x8c]          ; 020C05DC 8c0099e5
	add      r0, r0, #0x200           ; 020C05E0 020c80e2
	strh     r6, [r0, #0x1a]          ; 020C05E4 ba61c0e1
	ldr      r1, [sb, #0x8c]          ; 020C05E8 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C05EC d40191e5
	orr      r0, r0, #4               ; 020C05F0 040080e3
	str      r0, [r1, #0x1d4]         ; 020C05F4 d40181e5
	ldr      r1, [sb, #0x8c]          ; 020C05F8 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C05FC d40191e5
	orr      r0, r0, #1               ; 020C0600 010080e3
	str      r0, [r1, #0x1d4]         ; 020C0604 d40181e5
.loc_020C0608:
	ldr      r0, [sb, #0x34]          ; 020C0608 340099e5
	cmp      r0, #0x51                ; 020C060C 510050e3
	bne      .loc_020C0650            ; 020C0610 0e00001a
	ldr      r1, [sb, #0x68]          ; 020C0614 681099e5
	ldr      r0, [sb, #0x8c]          ; 020C0618 8c0099e5
	ldr      r1, [r1]                 ; 020C061C 001091e5
	str      r1, [r0, #0x1cc]         ; 020C0620 cc1180e5
	ldr      r0, [sb, #0x8c]          ; 020C0624 8c0099e5
	add      r0, r0, #0x200           ; 020C0628 020c80e2
	strh     r6, [r0, #0x1a]          ; 020C062C ba61c0e1
	ldr      r1, [sb, #0x8c]          ; 020C0630 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C0634 d40191e5
	orr      r0, r0, #8               ; 020C0638 080080e3
	str      r0, [r1, #0x1d4]         ; 020C063C d40181e5
	ldr      r1, [sb, #0x8c]          ; 020C0640 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C0644 d40191e5
	orr      r0, r0, #1               ; 020C0648 010080e3
	str      r0, [r1, #0x1d4]         ; 020C064C d40181e5
.loc_020C0650:
	ldr      r0, [sb, #0x34]          ; 020C0650 340099e5
	cmp      r0, #0x55                ; 020C0654 550050e3
	bne      .loc_020C0698            ; 020C0658 0e00001a
	ldr      r1, [sb, #0x68]          ; 020C065C 681099e5
	ldr      r0, [sb, #0x8c]          ; 020C0660 8c0099e5
	ldr      r1, [r1]                 ; 020C0664 001091e5
	str      r1, [r0, #0x1cc]         ; 020C0668 cc1180e5
	ldr      r0, [sb, #0x8c]          ; 020C066C 8c0099e5
	add      r0, r0, #0x200           ; 020C0670 020c80e2
	strh     r6, [r0, #0x1a]          ; 020C0674 ba61c0e1
	ldr      r1, [sb, #0x8c]          ; 020C0678 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C067C d40191e5
	orr      r0, r0, #0x10            ; 020C0680 100080e3
	str      r0, [r1, #0x1d4]         ; 020C0684 d40181e5
	ldr      r1, [sb, #0x8c]          ; 020C0688 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C068C d40191e5
	orr      r0, r0, #1               ; 020C0690 010080e3
	str      r0, [r1, #0x1d4]         ; 020C0694 d40181e5
.loc_020C0698:
	ldr      r0, [sb, #0x34]          ; 020C0698 340099e5
	cmp      r0, #0x5b                ; 020C069C 5b0050e3
	bne      .loc_020C06E0            ; 020C06A0 0e00001a
	ldr      r1, [sb, #0x68]          ; 020C06A4 681099e5
	ldr      r0, [sb, #0x8c]          ; 020C06A8 8c0099e5
	ldr      r1, [r1]                 ; 020C06AC 001091e5
	str      r1, [r0, #0x1cc]         ; 020C06B0 cc1180e5
	ldr      r0, [sb, #0x8c]          ; 020C06B4 8c0099e5
	add      r0, r0, #0x200           ; 020C06B8 020c80e2
	strh     r6, [r0, #0x1a]          ; 020C06BC ba61c0e1
	ldr      r1, [sb, #0x8c]          ; 020C06C0 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C06C4 d40191e5
	orr      r0, r0, #0x20            ; 020C06C8 200080e3
	str      r0, [r1, #0x1d4]         ; 020C06CC d40181e5
	ldr      r1, [sb, #0x8c]          ; 020C06D0 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C06D4 d40191e5
	orr      r0, r0, #1               ; 020C06D8 010080e3
	str      r0, [r1, #0x1d4]         ; 020C06DC d40181e5
.loc_020C06E0:
	ldr      r0, [sb, #0x34]          ; 020C06E0 340099e5
	cmp      r0, #0x5f                ; 020C06E4 5f0050e3
	bne      .loc_020C0728            ; 020C06E8 0e00001a
	ldr      r1, [sb, #0x68]          ; 020C06EC 681099e5
	ldr      r0, [sb, #0x8c]          ; 020C06F0 8c0099e5
	ldr      r1, [r1]                 ; 020C06F4 001091e5
	str      r1, [r0, #0x1cc]         ; 020C06F8 cc1180e5
	ldr      r0, [sb, #0x8c]          ; 020C06FC 8c0099e5
	add      r0, r0, #0x200           ; 020C0700 020c80e2
	strh     r6, [r0, #0x1a]          ; 020C0704 ba61c0e1
	ldr      r1, [sb, #0x8c]          ; 020C0708 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C070C d40191e5
	orr      r0, r0, #0x40            ; 020C0710 400080e3
	str      r0, [r1, #0x1d4]         ; 020C0714 d40181e5
	ldr      r1, [sb, #0x8c]          ; 020C0718 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C071C d40191e5
	orr      r0, r0, #1               ; 020C0720 010080e3
	str      r0, [r1, #0x1d4]         ; 020C0724 d40181e5
.loc_020C0728:
	ldr      r0, [sb, #0x34]          ; 020C0728 340099e5
	cmp      r0, #0x6f                ; 020C072C 6f0050e3
	bne      .loc_020C0774            ; 020C0730 0f00001a
	ldr      r2, [sb, #0x8c]          ; 020C0734 8c2099e5
	mov      r7, #0                   ; 020C0738 0070a0e3
	ldr      r0, [r2, #0x1d4]         ; 020C073C d40192e5
	sub      r1, r7, #1               ; 020C0740 011047e2
	orr      r0, r0, #0x80            ; 020C0744 800080e3
	str      r0, [r2, #0x1d4]         ; 020C0748 d40182e5
	ldr      r2, [sb, #0x5c]          ; 020C074C 5c2099e5
	ldr      r0, [sb, #0x8c]          ; 020C0750 8c0099e5
	str      r2, [r0, #0x1cc]         ; 020C0754 cc2180e5
	ldr      r0, [sb, #0x8c]          ; 020C0758 8c0099e5
	add      r0, r0, #0x200           ; 020C075C 020c80e2
	strh     r1, [r0, #0x1a]          ; 020C0760 ba11c0e1
	ldr      r1, [sb, #0x8c]          ; 020C0764 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020C0768 d40191e5
	orr      r0, r0, #1               ; 020C076C 010080e3
	str      r0, [r1, #0x1d4]         ; 020C0770 d40181e5
.loc_020C0774:
	mov      r5, #0                   ; 020C0774 0050a0e3
	mov      r0, r5                   ; 020C0778 0500a0e1
	bl       MenuSub_020CA2C8         ; 020C077C d12600eb
	mov      r8, #1                   ; 020C0780 0180a0e3
	mov      r1, r0                   ; 020C0784 0010a0e1
	mov      r0, sb                   ; 020C0788 0900a0e1
	mov      r2, r8                   ; 020C078C 0820a0e1
	bl       UiBackgroundLoad         ; 020C0790 ae1d00eb
	mov      r0, r8                   ; 020C0794 0800a0e1
	bl       MenuSub_020CA310         ; 020C0798 dc2600eb
	sub      r1, r8, #2               ; 020C079C 021048e2
	str      r1, [sp]                 ; 020C07A0 00108de5
	str      r1, [sp, #4]             ; 020C07A4 04108de5
	ldr      r1, [sb, #0x20]          ; 020C07A8 201099e5
	ldr      r2, [sb, #0x24]          ; 020C07AC 242099e5
	ldr      r3, [sb, #0x28]          ; 020C07B0 283099e5
	lsl      r1, r1, #0x10            ; 020C07B4 0118a0e1
	lsl      r2, r2, #0x10            ; 020C07B8 0228a0e1
	lsl      r3, r3, #0x10            ; 020C07BC 0338a0e1
	asr      r1, r1, #0x10            ; 020C07C0 4118a0e1
	asr      r2, r2, #0x10            ; 020C07C4 4228a0e1
	asr      r3, r3, #0x10            ; 020C07C8 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C07CC 16deffeb
	mov      r0, r5                   ; 020C07D0 0500a0e1
	bl       ResourceRefAcquire       ; 020C07D4 5421ffeb
.loc_020C07D8:
	mov      r0, r5                   ; 020C07D8 0500a0e1
	bl       MenuSub_020CA300         ; 020C07DC c72600eb
	ldr      r2, [sb, #0x28]          ; 020C07E0 282099e5
	mov      r1, r0                   ; 020C07E4 0010a0e1
	lsl      r0, r2, #0x10            ; 020C07E8 0208a0e1
	asr      r0, r0, #0x10            ; 020C07EC 4008a0e1
	str      r0, [sp]                 ; 020C07F0 00008de5
	ldr      r0, [sb, #0x24]          ; 020C07F4 240099e5
	ldr      r3, [sb, #0x8c]          ; 020C07F8 8c3099e5
	sub      r2, r0, #1               ; 020C07FC 012040e2
	lsl      r2, r2, #0x10            ; 020C0800 0228a0e1
	ldr      r0, [r3, r5, lsl #2]     ; 020C0804 050193e7
	asr      r3, r2, #0x10            ; 020C0808 4238a0e1
	ldr      r2, [sb, #0x20]          ; 020C080C 202099e5
	lsl      r2, r2, #0x10            ; 020C0810 0228a0e1
	asr      r2, r2, #0x10            ; 020C0814 4228a0e1
	bl       CanvasCreateFromTemplate ; 020C0818 c0deffeb
	ldr      r0, [sb, #0x8c]          ; 020C081C 8c0099e5
	ldr      r0, [r0, r5, lsl #2]     ; 020C0820 050190e7
	bl       CanvasClear              ; 020C0824 a922ffeb
	add      r0, r5, #1               ; 020C0828 010085e2
	lsl      r0, r0, #0x10            ; 020C082C 0008a0e1
	asr      r5, r0, #0x10            ; 020C0830 4058a0e1
	cmp      r5, #3                   ; 020C0834 030055e3
	blt      .loc_020C07D8            ; 020C0838 e6ffffba
	mov      r8, #0                   ; 020C083C 0080a0e3
	mov      r0, sb                   ; 020C0840 0900a0e1
	mov      r1, r8                   ; 020C0844 0810a0e1
	bl       UiObjSlotsResetOrFree    ; 020C0848 bf1800eb
	mov      r0, #6                   ; 020C084C 0600a0e3
	bl       Thunk_020CA2DC           ; 020C0850 a12600eb
	mov      r1, r0                   ; 020C0854 0010a0e1
	mov      r0, sb                   ; 020C0858 0900a0e1
	mov      r2, #5                   ; 020C085C 0520a0e3
	bl       UiCreateObjects          ; 020C0860 2e1900eb
	mov      r0, sb                   ; 020C0864 0900a0e1
	mov      r1, #1                   ; 020C0868 0110a0e3
	bl       UiMsgSlotLoad            ; 020C086C 1a1e00eb
	mov      r5, #1                   ; 020C0870 0150a0e3
.loc_020C0874:
	add      r0, r8, #8               ; 020C0874 080088e2
	lsl      r0, r0, #1               ; 020C0878 8000a0e1
	bl       Sub_020CA2EC             ; 020C087C 9a2600eb
	mov      r2, r0                   ; 020C0880 0020a0e1
	mov      r0, sb                   ; 020C0884 0900a0e1
	mov      r1, r5                   ; 020C0888 0510a0e1
	bl       UiMsgSlotGetString       ; 020C088C 2c1e00eb
	ldr      r2, [sb, #0x8c]          ; 020C0890 8c2099e5
	mov      r1, r4                   ; 020C0894 0410a0e1
	ldr      sl, [r2]                 ; 020C0898 00a092e5
	lsl      r2, r8, #4               ; 020C089C 0822a0e1
	str      r6, [sp]                 ; 020C08A0 00608de5
	str      r0, [sp, #4]             ; 020C08A4 04008de5
	mov      r0, sl                   ; 020C08A8 0a00a0e1
	mov      r3, r4                   ; 020C08AC 0430a0e1
	bl       CanvasDrawText           ; 020C08B0 7122ffeb
	mov      r0, sl                   ; 020C08B4 0a00a0e1
	bl       CanvasUpload             ; 020C08B8 7922ffeb
	add      r0, r8, #1               ; 020C08BC 010088e2
	lsl      r0, r0, #0x10            ; 020C08C0 0008a0e1
	asr      r8, r0, #0x10            ; 020C08C4 4088a0e1
	cmp      r8, #7                   ; 020C08C8 070058e3
	blt      .loc_020C0874            ; 020C08CC e8ffffba
	ldr      r2, [sb, #0x8c]          ; 020C08D0 8c2099e5
	mov      r0, sb                   ; 020C08D4 0900a0e1
	add      r1, r2, #0x200           ; 020C08D8 021c82e2
	ldrsh    r3, [r1, #0x1a]          ; 020C08DC fa31d1e1
	ldr      r2, [r2, #0x1cc]         ; 020C08E0 cc2192e5
	mov      r1, r7                   ; 020C08E4 0710a0e1
	bl       MenuSub_020C0B18         ; 020C08E8 8a0000eb
	add      sp, sp, #8               ; 020C08EC 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C08F0 f087bde8


MenuDigimonProfileUpdate::
; General logic (not yet identified)
; arm at 0x020C08F4, 0x10 bytes
; calls: TaskGetCurrent, MenuSub_020C0968
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020C08F4 08402de9
	bl       TaskGetCurrent           ; 020C08F8 10e2feeb
	bl       MenuSub_020C0968         ; 020C08FC 190000eb
	pop      {r3, pc}                 ; 020C0900 0880bde8


MenuDigimonProfileEnd::
; Contains a loop
; arm at 0x020C0904, 0x64 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C0904 38402de9
	bl       TaskGetCurrent           ; 020C0908 0ce2feeb
	mov      r5, r0                   ; 020C090C 0050a0e1
	mov      r4, #0                   ; 020C0910 0040a0e3
.loc_020C0914:
	ldr      r0, [r5, #0x8c]          ; 020C0914 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020C0918 040190e7
	bl       CanvasFree               ; 020C091C 79deffeb
	add      r0, r4, #1               ; 020C0920 010084e2
	lsl      r0, r0, #0x10            ; 020C0924 0008a0e1
	asr      r4, r0, #0x10            ; 020C0928 4048a0e1
	cmp      r4, #3                   ; 020C092C 030054e3
	blt      .loc_020C0914            ; 020C0930 f7ffffba
	mov      r0, #0                   ; 020C0934 0000a0e3
	bl       ResourceRefRelease       ; 020C0938 1921ffeb
	mov      r4, #1                   ; 020C093C 0140a0e3
	mov      r0, r5                   ; 020C0940 0500a0e1
	mov      r1, r4                   ; 020C0944 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020C0948 7f1800eb
	mov      r0, r5                   ; 020C094C 0500a0e1
	mov      r1, r4                   ; 020C0950 0410a0e1
	bl       UiBackgroundFree         ; 020C0954 681d00eb
	mov      r0, r5                   ; 020C0958 0500a0e1
	mov      r1, r4                   ; 020C095C 0410a0e1
	bl       UiMsgSlotFree            ; 020C0960 f11d00eb
	pop      {r3, r4, r5, pc}         ; 020C0964 3880bde8


MenuSub_020C0968::
; Contains a loop
; arm at 0x020C0968, 0x1B0 bytes
; calls: MenuSub_020FDBA4, UiObjSetFlag2ByHandle, PadGetPressed, MenuSub_020CA34C, TouchFindRect, UiFadeOut, SoundEffectPlay, MenuSub_020C1268
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C0968 f0412de9
	mov      r5, r0                   ; 020C096C 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020C0970 8c0095e5
	mov      r4, #0                   ; 020C0974 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020C0978 d40190e5
	tst      r0, #0x10000000          ; 020C097C 010210e3
	popne    {r4, r5, r6, r7, r8, pc} ; 020C0980 f081bd18
	tst      r0, #2                   ; 020C0984 020010e3
	beq      .loc_020C09B0            ; 020C0988 0800000a
	bl       MenuSub_020FDBA4         ; 020C098C 84f400eb
	ldr      r0, [r0]                 ; 020C0990 000090e5
	tst      r0, #1                   ; 020C0994 010010e3
	beq      .loc_020C09B0            ; 020C0998 0400000a
	ldr      r1, [r5, #0x8c]          ; 020C099C 8c1095e5
	mov      r0, r4                   ; 020C09A0 0400a0e1
	ldr      r1, [r1, #0x28]          ; 020C09A4 281091e5
	bl       UiObjSetFlag2ByHandle    ; 020C09A8 2c1700eb
	pop      {r4, r5, r6, r7, r8, pc} ; 020C09AC f081bde8
.loc_020C09B0:
	bl       PadGetPressed            ; 020C09B0 82e6feeb
	mov      r7, #0                   ; 020C09B4 0070a0e3
	mov      r8, r0                   ; 020C09B8 0080a0e1
	mov      r0, r7                   ; 020C09BC 0700a0e1
	bl       MenuSub_020CA34C         ; 020C09C0 612600eb
	mov      r6, #1                   ; 020C09C4 0160a0e3
	mov      r1, r0                   ; 020C09C8 0010a0e1
	mov      r0, r7                   ; 020C09CC 0700a0e1
	mov      r2, r6                   ; 020C09D0 0620a0e1
	bl       TouchFindRect            ; 020C09D4 4ce0ffeb
	mov      r0, r7                   ; 020C09D8 0700a0e1
	bl       MenuSub_020CA34C         ; 020C09DC 5a2600eb
	mov      r1, r0                   ; 020C09E0 0010a0e1
	mov      r0, r6                   ; 020C09E4 0600a0e1
	mov      r2, r6                   ; 020C09E8 0620a0e1
	bl       TouchFindRect            ; 020C09EC 46e0ffeb
	tst      r8, #2                   ; 020C09F0 020018e3
	bne      .loc_020C0A00            ; 020C09F4 0100001a
	cmp      r0, #0                   ; 020C09F8 000050e3
	bne      .loc_020C0A04            ; 020C09FC 0000001a
.loc_020C0A00:
	mov      r4, #1                   ; 020C0A00 0140a0e3
.loc_020C0A04:
	cmp      r4, #0                   ; 020C0A04 000054e3
	beq      .loc_020C0AE8            ; 020C0A08 3600000a
	cmp      r4, #1                   ; 020C0A0C 010054e3
	bne      .loc_020C0AE8            ; 020C0A10 3400001a
	ldr      r1, [r5, #0x8c]          ; 020C0A14 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020C0A18 d40191e5
	tst      r0, #2                   ; 020C0A1C 020010e3
	beq      .loc_020C0A34            ; 020C0A20 0300000a
	bl       UiFadeOut                ; 020C0A24 3a1e00eb
	ldr      r0, [r5, #0x8c]          ; 020C0A28 8c0095e5
	mov      r1, #0x47                ; 020C0A2C 4710a0e3
	b        .loc_020C0ADC            ; 020C0A30 290000ea
.loc_020C0A34:
	tst      r0, #4                   ; 020C0A34 040010e3
	beq      .loc_020C0A4C            ; 020C0A38 0300000a
	bl       UiFadeOut                ; 020C0A3C 341e00eb
	ldr      r0, [r5, #0x8c]          ; 020C0A40 8c0095e5
	mov      r1, #0x4b                ; 020C0A44 4b10a0e3
	b        .loc_020C0ADC            ; 020C0A48 230000ea
.loc_020C0A4C:
	tst      r0, #8                   ; 020C0A4C 080010e3
	beq      .loc_020C0A78            ; 020C0A50 0800000a
	bl       UiFadeOut                ; 020C0A54 2e1e00eb
	ldr      r0, [r5, #0x8c]          ; 020C0A58 8c0095e5
	mov      r1, #0x4f                ; 020C0A5C 4f10a0e3
.loc_020C0A60:
	str      r1, [r0, #0x1d8]         ; 020C0A60 d81180e5
	ldr      r1, [r5, #0x40]          ; 020C0A64 401095e5
	ldrh     r0, [r1]                 ; 020C0A68 b000d1e1
	orr      r0, r0, #0x80            ; 020C0A6C 800080e3
	strh     r0, [r1]                 ; 020C0A70 b000c1e1
	b        .loc_020C0AE0            ; 020C0A74 190000ea
.loc_020C0A78:
	tst      r0, #0x10                ; 020C0A78 100010e3
	beq      .loc_020C0A90            ; 020C0A7C 0300000a
	bl       UiFadeOut                ; 020C0A80 231e00eb
	ldr      r0, [r5, #0x8c]          ; 020C0A84 8c0095e5
	mov      r1, #0x53                ; 020C0A88 5310a0e3
	b        .loc_020C0A60            ; 020C0A8C f3ffffea
.loc_020C0A90:
	tst      r0, #0x20                ; 020C0A90 200010e3
	beq      .loc_020C0AA8            ; 020C0A94 0300000a
	bl       UiFadeOut                ; 020C0A98 1d1e00eb
	ldr      r0, [r5, #0x8c]          ; 020C0A9C 8c0095e5
	mov      r1, #0x59                ; 020C0AA0 5910a0e3
	b        .loc_020C0ADC            ; 020C0AA4 0c0000ea
.loc_020C0AA8:
	tst      r0, #0x40                ; 020C0AA8 400010e3
	beq      .loc_020C0AC0            ; 020C0AAC 0300000a
	bl       UiFadeOut                ; 020C0AB0 171e00eb
	ldr      r0, [r5, #0x8c]          ; 020C0AB4 8c0095e5
	mov      r1, #0x5d                ; 020C0AB8 5d10a0e3
	b        .loc_020C0A60            ; 020C0ABC e7ffffea
.loc_020C0AC0:
	tst      r0, #0x80                ; 020C0AC0 800010e3
	mvnne    r0, #0                   ; 020C0AC4 0000e013
	strne    r0, [r1, #0x1d8]         ; 020C0AC8 d8018115
	bne      .loc_020C0AE0            ; 020C0ACC 0300001a
	bl       UiFadeOut                ; 020C0AD0 0f1e00eb
	ldr      r0, [r5, #0x8c]          ; 020C0AD4 8c0095e5
	mov      r1, #5                   ; 020C0AD8 0510a0e3
.loc_020C0ADC:
	str      r1, [r0, #0x1d8]         ; 020C0ADC d81180e5
.loc_020C0AE0:
	mov      r0, #2                   ; 020C0AE0 0200a0e3
	bl       SoundEffectPlay          ; 020C0AE4 ba2dffeb
.loc_020C0AE8:
	ldr      r1, [r5, #0x8c]          ; 020C0AE8 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020C0AEC d40191e5
	tst      r0, #1                   ; 020C0AF0 010010e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020C0AF4 f081bd08
	ldr      r1, [r1, #0x1cc]         ; 020C0AF8 cc1191e5
	mov      r0, r5                   ; 020C0AFC 0500a0e1
	bl       MenuSub_020C1268         ; 020C0B00 d80100eb
	ldr      r1, [r5, #0x8c]          ; 020C0B04 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020C0B08 d40191e5
	bic      r0, r0, #1               ; 020C0B0C 0100c0e3
	str      r0, [r1, #0x1d4]         ; 020C0B10 d40181e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020C0B14 f081bde8


MenuSub_020C0B18::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C0B18, 0x750 bytes
; calls: CanvasClear, SpeciesGetInfo, CanvasDrawNumber, Sub_020B8868, Sub_020B8530, Sub_020C6E30, MsgGetStringBank7, CanvasDrawText ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C0B18 f04f2de9
	sub      sp, sp, #0x24            ; 020C0B1C 24d04de2
	mov      sl, r0                   ; 020C0B20 00a0a0e1
	movs     r8, r1                   ; 020C0B24 0180b0e1
	mov      sb, r2                   ; 020C0B28 0290a0e1
	mov      r5, r3                   ; 020C0B2C 0350a0e1
	add      r6, sp, #8               ; 020C0B30 08608de2
	mov      r4, #0x28                ; 020C0B34 2840a0e3
	mov      fp, #0x10                ; 020C0B38 10b0a0e3
	mov      r7, #8                   ; 020C0B3C 0870a0e3
	mvn      r0, #0                   ; 020C0B40 0000e0e3
	bne      .loc_020C0B54            ; 020C0B44 0200001a
	cmp      sb, #0                   ; 020C0B48 000059e3
	addeq    sp, sp, #0x24            ; 020C0B4C 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C0B50 f08fbd08
.loc_020C0B54:
	cmp      r8, #1                   ; 020C0B54 010058e3
	bne      .loc_020C0B68            ; 020C0B58 0200001a
	cmp      r5, r0                   ; 020C0B5C 000055e1
	addeq    sp, sp, #0x24            ; 020C0B60 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C0B64 f08fbd08
.loc_020C0B68:
	ldr      r0, [sl, #0x8c]          ; 020C0B68 8c009ae5
	cmp      r8, #0                   ; 020C0B6C 000058e3
	ldr      r0, [r0, #4]             ; 020C0B70 040090e5
	ldrsheq  r5, [sb, #0xc]           ; 020C0B74 fc50d901
	bl       CanvasClear              ; 020C0B78 d421ffeb
	ldr      r0, [sl, #0x8c]          ; 020C0B7C 8c009ae5
	ldr      r0, [r0, #8]             ; 020C0B80 080090e5
	bl       CanvasClear              ; 020C0B84 d121ffeb
	cmp      r8, #0                   ; 020C0B88 000058e3
	mov      r0, r5                   ; 020C0B8C 0500a0e1
	bne      .loc_020C0F40            ; 020C0B90 ea00001a
	bl       SpeciesGetInfo           ; 020C0B94 0fafffeb
	mov      r8, #0                   ; 020C0B98 0080a0e3
	stm      sp, {r7, r8}             ; 020C0B9C 80018de8
	ldr      r2, [sl, #0x8c]          ; 020C0BA0 8c209ae5
	mov      r5, r0                   ; 020C0BA4 0050a0e1
	ldr      r0, [r2, #4]             ; 020C0BA8 040092e5
	ldrsh    r1, [sb, #0x36]          ; 020C0BAC f613d9e1
	mov      r2, fp                   ; 020C0BB0 0b20a0e1
	mov      r3, r8                   ; 020C0BB4 0830a0e1
	bl       CanvasDrawNumber         ; 020C0BB8 76deffeb
	ldr      r0, [sl, #0x8c]          ; 020C0BBC 8c009ae5
	mov      r4, #0x18                ; 020C0BC0 1840a0e3
	ldr      r0, [r0, #4]             ; 020C0BC4 040090e5
	mov      r1, #0xd                 ; 020C0BC8 0d10a0e3
	mov      r2, r4                   ; 020C0BCC 0420a0e1
	mov      r3, r8                   ; 020C0BD0 0830a0e1
	bl       Sub_020B8868             ; 020C0BD4 23dfffeb
	ldr      r0, [sl, #0x8c]          ; 020C0BD8 8c009ae5
	ldrsh    r1, [sb, #0x38]          ; 020C0BDC f813d9e1
	ldr      r0, [r0, #4]             ; 020C0BE0 040090e5
	mov      r2, #0x20                ; 020C0BE4 2020a0e3
	mov      r3, r8                   ; 020C0BE8 0830a0e1
	bl       Sub_020B8530             ; 020C0BEC 4fdeffeb
	stm      sp, {r7, r8}             ; 020C0BF0 80018de8
	ldr      r0, [sl, #0x8c]          ; 020C0BF4 8c009ae5
	ldrsb    r1, [sb, #0x3a]          ; 020C0BF8 da13d9e1
	ldr      r0, [r0, #4]             ; 020C0BFC 040090e5
	mov      r2, fp                   ; 020C0C00 0b20a0e1
	mov      r3, fp                   ; 020C0C04 0b30a0e1
	bl       CanvasDrawNumber         ; 020C0C08 62deffeb
	ldr      r0, [sl, #0x8c]          ; 020C0C0C 8c009ae5
	mov      r2, r4                   ; 020C0C10 0420a0e1
	ldr      r0, [r0, #4]             ; 020C0C14 040090e5
	mov      r3, fp                   ; 020C0C18 0b30a0e1
	mov      r1, #0xc                 ; 020C0C1C 0c10a0e3
	bl       Sub_020B8868             ; 020C0C20 10dfffeb
	mov      r4, #3                   ; 020C0C24 0340a0e3
	ldrsb    r1, [sb, #0x20]          ; 020C0C28 d012d9e1
	mov      r0, r4                   ; 020C0C2C 0400a0e1
	mov      r2, r6                   ; 020C0C30 0620a0e1
	bl       Sub_020C6E30             ; 020C0C34 7d1800eb
	ldrh     r0, [sp, #0x14]          ; 020C0C38 b401dde1
	bl       MsgGetStringBank7        ; 020C0C3C 0c1601eb
	ldr      r2, [sl, #0x8c]          ; 020C0C40 8c209ae5
	sub      r7, r4, #4               ; 020C0C44 047044e2
	ldr      r4, [r2, #4]             ; 020C0C48 044092e5
	mov      r1, r8                   ; 020C0C4C 0810a0e1
	str      r7, [sp]                 ; 020C0C50 00708de5
	str      r0, [sp, #4]             ; 020C0C54 04008de5
	mov      r2, #0x50                ; 020C0C58 5020a0e3
	mov      r0, r4                   ; 020C0C5C 0400a0e1
	mov      r3, r8                   ; 020C0C60 0830a0e1
	bl       CanvasDrawText           ; 020C0C64 8421ffeb
	mov      r0, r4                   ; 020C0C68 0400a0e1
	bl       CanvasUpload             ; 020C0C6C 8c21ffeb
	ldr      r1, [r5]                 ; 020C0C70 001095e5
	mov      r2, r6                   ; 020C0C74 0620a0e1
	ldrh     r1, [r1, #0x12]          ; 020C0C78 b211d1e1
	mov      r0, #5                   ; 020C0C7C 0500a0e3
	lsl      r1, r1, #0x1d            ; 020C0C80 811ea0e1
	lsr      r1, r1, #0x1d            ; 020C0C84 a11ea0e1
	bl       Sub_020C6E30             ; 020C0C88 681800eb
	ldrh     r0, [sp, #0x16]          ; 020C0C8C b601dde1
	bl       MsgGetStringBank7        ; 020C0C90 f71501eb
	ldr      r2, [sl, #0x8c]          ; 020C0C94 8c209ae5
	mov      r1, r8                   ; 020C0C98 0810a0e1
	ldr      r4, [r2, #4]             ; 020C0C9C 044092e5
	mov      r2, #0x60                ; 020C0CA0 6020a0e3
	str      r7, [sp]                 ; 020C0CA4 00708de5
	str      r0, [sp, #4]             ; 020C0CA8 04008de5
	mov      r0, r4                   ; 020C0CAC 0400a0e1
	mov      r3, r8                   ; 020C0CB0 0830a0e1
	bl       CanvasDrawText           ; 020C0CB4 7021ffeb
	mov      r0, r4                   ; 020C0CB8 0400a0e1
	bl       CanvasUpload             ; 020C0CBC 7821ffeb
	mov      r6, r8                   ; 020C0CC0 0860a0e1
	mov      fp, #0x28                ; 020C0CC4 28b0a0e3
.loc_020C0CC8:
	cmp      r8, #0                   ; 020C0CC8 000058e3
	bne      .loc_020C0CE0            ; 020C0CCC 0300001a
	ldr      r0, [sl, #0x8c]          ; 020C0CD0 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020C0CD4 d40190e5
	tst      r0, #2                   ; 020C0CD8 020010e3
	bne      .loc_020C0D28            ; 020C0CDC 1100001a
.loc_020C0CE0:
	add      r0, r8, #0xf             ; 020C0CE0 0f0088e2
	lsl      r0, r0, #1               ; 020C0CE4 8000a0e1
	bl       Sub_020CA2EC             ; 020C0CE8 7f2500eb
	mov      r2, r0                   ; 020C0CEC 0020a0e1
	mov      r0, sl                   ; 020C0CF0 0a00a0e1
	mov      r1, #1                   ; 020C0CF4 0110a0e3
	bl       UiMsgSlotGetString       ; 020C0CF8 111d00eb
	ldr      r2, [sl, #0x8c]          ; 020C0CFC 8c209ae5
	mov      r1, r6                   ; 020C0D00 0610a0e1
	ldr      r4, [r2, #8]             ; 020C0D04 084092e5
	mul      r2, r8, fp               ; 020C0D08 980b02e0
	str      r7, [sp]                 ; 020C0D0C 00708de5
	str      r0, [sp, #4]             ; 020C0D10 04008de5
	mov      r0, r4                   ; 020C0D14 0400a0e1
	mov      r3, r6                   ; 020C0D18 0630a0e1
	bl       CanvasDrawText           ; 020C0D1C 5621ffeb
	mov      r0, r4                   ; 020C0D20 0400a0e1
	bl       CanvasUpload             ; 020C0D24 5e21ffeb
.loc_020C0D28:
	add      r0, r8, #1               ; 020C0D28 010088e2
	lsl      r0, r0, #0x10            ; 020C0D2C 0008a0e1
	asr      r8, r0, #0x10            ; 020C0D30 4088a0e1
	cmp      r8, #3                   ; 020C0D34 030058e3
	mvn      r4, #0                   ; 020C0D38 0040e0e3
	blt      .loc_020C0CC8            ; 020C0D3C e1ffffba
	mov      r0, #0x24                ; 020C0D40 2400a0e3
	mov      fp, #0x28                ; 020C0D44 28b0a0e3
	bl       Sub_020CA2EC             ; 020C0D48 672500eb
	mov      r2, r0                   ; 020C0D4C 0020a0e1
	mov      r0, sl                   ; 020C0D50 0a00a0e1
	mov      r1, #1                   ; 020C0D54 0110a0e3
	bl       UiMsgSlotGetString       ; 020C0D58 f91c00eb
	mov      r8, r0                   ; 020C0D5C 0080a0e1
	mov      r7, #0                   ; 020C0D60 0070a0e3
.loc_020C0D64:
	ldr      r0, [sl, #0x8c]          ; 020C0D64 8c009ae5
	smulbb   r2, r7, fp               ; 020C0D68 870b62e1
	ldr      r6, [r0, #8]             ; 020C0D6C 086090e5
	mov      r1, #0x34                ; 020C0D70 3410a0e3
	mov      r0, r6                   ; 020C0D74 0600a0e1
	mov      r3, #0                   ; 020C0D78 0030a0e3
	add      r2, r2, #0x38            ; 020C0D7C 382082e2
	stm      sp, {r4, r8}             ; 020C0D80 10018de8
	bl       CanvasDrawText           ; 020C0D84 3c21ffeb
	mov      r0, r6                   ; 020C0D88 0600a0e1
	bl       CanvasUpload             ; 020C0D8C 4421ffeb
	add      r0, r7, #1               ; 020C0D90 010087e2
	lsl      r0, r0, #0x10            ; 020C0D94 0008a0e1
	asr      r7, r0, #0x10            ; 020C0D98 4078a0e1
	cmp      r7, #2                   ; 020C0D9C 020057e3
	blt      .loc_020C0D64            ; 020C0DA0 efffffba
	ldr      r1, [sl, #0x8c]          ; 020C0DA4 8c109ae5
	mvn      r7, #0                   ; 020C0DA8 0070e0e3
	ldr      r0, [r1, #0x1d4]         ; 020C0DAC d40191e5
	mov      r6, #0                   ; 020C0DB0 0060a0e3
	tst      r0, #2                   ; 020C0DB4 020010e3
	bne      .loc_020C0E0C            ; 020C0DB8 1300001a
	ldr      r0, [r5]                 ; 020C0DBC 000095e5
	add      r2, sp, #8               ; 020C0DC0 08208de2
	ldrh     r1, [r0, #0x12]          ; 020C0DC4 b211d0e1
	mov      r0, #6                   ; 020C0DC8 0600a0e3
	lsl      r1, r1, #0x18            ; 020C0DCC 011ca0e1
	lsr      r1, r1, #0x1b            ; 020C0DD0 a11da0e1
	bl       Sub_020C6E30             ; 020C0DD4 151800eb
	ldrh     r0, [sp, #0x18]          ; 020C0DD8 b801dde1
	bl       MsgGetStringBank7        ; 020C0DDC a41501eb
	ldr      r2, [sl, #0x8c]          ; 020C0DE0 8c209ae5
	mov      r1, r6                   ; 020C0DE4 0610a0e1
	ldr      r7, [r2, #8]             ; 020C0DE8 087092e5
	mov      r3, r6                   ; 020C0DEC 0630a0e1
	str      r4, [sp]                 ; 020C0DF0 00408de5
	str      r0, [sp, #4]             ; 020C0DF4 04008de5
	mov      r0, r7                   ; 020C0DF8 0700a0e1
	mov      r2, #0x10                ; 020C0DFC 1020a0e3
	bl       CanvasDrawText           ; 020C0E00 1d21ffeb
	mov      r0, r7                   ; 020C0E04 0700a0e1
	b        .loc_020C0ED4            ; 020C0E08 310000ea
.loc_020C0E0C:
	ldrsh    r0, [sb, #0x4e]          ; 020C0E0C fe04d9e1
	cmp      r0, r7                   ; 020C0E10 070050e1
	bne      .loc_020C0E38            ; 020C0E14 0700001a
	mov      r0, r6                   ; 020C0E18 0600a0e1
	str      r0, [sp]                 ; 020C0E1C 00008de5
	ldr      r0, [r1, #8]             ; 020C0E20 080091e5
	mov      r3, r6                   ; 020C0E24 0630a0e1
	mov      r1, #0xb                 ; 020C0E28 0b10a0e3
	mov      r2, #8                   ; 020C0E2C 0820a0e3
	bl       Sub_020B8934             ; 020C0E30 bfdeffeb
	b        .loc_020C0E70            ; 020C0E34 0d0000ea
.loc_020C0E38:
	bl       ItemGetRecord            ; 020C0E38 a9aeffeb
	ldrsh    r0, [r0, #4]             ; 020C0E3C f400d0e1
	bl       MsgGetStringBank7        ; 020C0E40 8b1501eb
	ldr      r2, [sl, #0x8c]          ; 020C0E44 8c209ae5
	mov      r1, r6                   ; 020C0E48 0610a0e1
	ldr      r8, [r2, #8]             ; 020C0E4C 088092e5
	mov      r2, r6                   ; 020C0E50 0620a0e1
	str      r4, [sp]                 ; 020C0E54 00408de5
	str      r0, [sp, #4]             ; 020C0E58 04008de5
	mov      r3, r6                   ; 020C0E5C 0630a0e1
	mov      r0, r8                   ; 020C0E60 0800a0e1
	bl       CanvasDrawText           ; 020C0E64 0421ffeb
	mov      r0, r8                   ; 020C0E68 0800a0e1
	bl       CanvasUpload             ; 020C0E6C 0c21ffeb
.loc_020C0E70:
	ldrsh    r0, [sb, #0x50]          ; 020C0E70 f005d9e1
	mov      r1, #0x10                ; 020C0E74 1010a0e3
	cmp      r0, r7                   ; 020C0E78 070050e1
	bne      .loc_020C0EA0            ; 020C0E7C 0700001a
	str      r1, [sp]                 ; 020C0E80 00108de5
	ldr      r0, [sl, #0x8c]          ; 020C0E84 8c009ae5
	mov      r1, #0xb                 ; 020C0E88 0b10a0e3
	ldr      r0, [r0, #8]             ; 020C0E8C 080090e5
	mov      r2, #8                   ; 020C0E90 0820a0e3
	mov      r3, #0                   ; 020C0E94 0030a0e3
	bl       Sub_020B8934             ; 020C0E98 a5deffeb
	b        .loc_020C0ED8            ; 020C0E9C 0d0000ea
.loc_020C0EA0:
	bl       ItemGetRecord            ; 020C0EA0 8faeffeb
	ldrsh    r0, [r0, #4]             ; 020C0EA4 f400d0e1
	bl       MsgGetStringBank7        ; 020C0EA8 711501eb
	ldr      r2, [sl, #0x8c]          ; 020C0EAC 8c209ae5
	mov      r1, #0                   ; 020C0EB0 0010a0e3
	ldr      r4, [r2, #8]             ; 020C0EB4 084092e5
	mov      r2, #0x10                ; 020C0EB8 1020a0e3
	str      r7, [sp]                 ; 020C0EBC 00708de5
	str      r0, [sp, #4]             ; 020C0EC0 04008de5
	mov      r0, r4                   ; 020C0EC4 0400a0e1
	mov      r3, r1                   ; 020C0EC8 0130a0e1
	bl       CanvasDrawText           ; 020C0ECC ea20ffeb
	mov      r0, r4                   ; 020C0ED0 0400a0e1
.loc_020C0ED4:
	bl       CanvasUpload             ; 020C0ED4 f220ffeb
.loc_020C0ED8:
	mov      r4, #8                   ; 020C0ED8 0840a0e3
	stm      sp, {r4, r6}             ; 020C0EDC 50008de8
	ldr      r0, [sl, #0x8c]          ; 020C0EE0 8c009ae5
	ldr      r1, [sb, #0x40]          ; 020C0EE4 401099e5
	ldr      r0, [r0, #8]             ; 020C0EE8 080090e5
	mov      r2, #0x28                ; 020C0EEC 2820a0e3
	mov      r3, #0x38                ; 020C0EF0 3830a0e3
	bl       CanvasDrawNumber         ; 020C0EF4 a7ddffeb
	ldrsb    r1, [sb, #0x3c]          ; 020C0EF8 dc13d9e1
	ldrsb    r0, [sb, #0x3d]          ; 020C0EFC dd03d9e1
	cmp      r1, r0                   ; 020C0F00 000051e1
	movge    r1, r6                   ; 020C0F04 0610a0a1
	bge      .loc_020C0F24            ; 020C0F08 050000aa
	add      r0, r1, #1               ; 020C0F0C 010081e2
	bl       Sub_020CF768             ; 020C0F10 143a00eb
	ldr      r1, [sb, #0x40]          ; 020C0F14 401099e5
	sub      r1, r0, r1               ; 020C0F18 011040e0
	cmp      r1, #0                   ; 020C0F1C 000051e3
	movle    r1, r6                   ; 020C0F20 0610a0d1
.loc_020C0F24:
	stm      sp, {r4, r6}             ; 020C0F24 50008de8
	ldr      r0, [sl, #0x8c]          ; 020C0F28 8c009ae5
	mov      r2, #0x28                ; 020C0F2C 2820a0e3
	ldr      r0, [r0, #8]             ; 020C0F30 080090e5
	mov      r3, #0x60                ; 020C0F34 6030a0e3
	bl       CanvasDrawNumber         ; 020C0F38 96ddffeb
	b        .loc_020C1170            ; 020C0F3C 8b0000ea
.loc_020C0F40:
	bl       SpeciesGetInfo           ; 020C0F40 24aeffeb
	mov      sb, #0                   ; 020C0F44 0090a0e3
	ldr      r1, [sl, #0x8c]          ; 020C0F48 8c109ae5
	mov      r5, r0                   ; 020C0F4C 0050a0e1
	mov      r6, #3                   ; 020C0F50 0360a0e3
	ldr      r0, [r1, #4]             ; 020C0F54 040091e5
	mov      r1, r6                   ; 020C0F58 0610a0e1
	mov      r2, sb                   ; 020C0F5C 0920a0e1
	mov      r3, sb                   ; 020C0F60 0930a0e1
	bl       Sub_020B86B4             ; 020C0F64 d2ddffeb
	ldr      r0, [sl, #0x8c]          ; 020C0F68 8c009ae5
	mov      r1, #0xd                 ; 020C0F6C 0d10a0e3
	ldr      r0, [r0, #4]             ; 020C0F70 040090e5
	mov      r2, #0x18                ; 020C0F74 1820a0e3
	mov      r3, sb                   ; 020C0F78 0930a0e1
	bl       Sub_020B8868             ; 020C0F7C 39deffeb
	ldr      r0, [sl, #0x8c]          ; 020C0F80 8c009ae5
	mov      r1, r6                   ; 020C0F84 0610a0e1
	ldr      r0, [r0, #4]             ; 020C0F88 040090e5
	mov      r2, #0x20                ; 020C0F8C 2020a0e3
	mov      r3, sb                   ; 020C0F90 0930a0e1
	bl       Sub_020B86B4             ; 020C0F94 c6ddffeb
	ldr      r0, [sl, #0x8c]          ; 020C0F98 8c009ae5
	mov      r1, #2                   ; 020C0F9C 0210a0e3
	ldr      r0, [r0, #4]             ; 020C0FA0 040090e5
	mov      r2, #8                   ; 020C0FA4 0820a0e3
	mov      r3, #0x10                ; 020C0FA8 1030a0e3
	bl       Sub_020B86B4             ; 020C0FAC c0ddffeb
	ldr      r0, [sl, #0x8c]          ; 020C0FB0 8c009ae5
	mov      r1, #6                   ; 020C0FB4 0610a0e3
	ldr      r0, [r0, #4]             ; 020C0FB8 040090e5
	mov      r2, #4                   ; 020C0FBC 0420a0e3
	mov      r3, #0x50                ; 020C0FC0 5030a0e3
	bl       Sub_020B86B4             ; 020C0FC4 baddffeb
	ldr      r1, [r5]                 ; 020C0FC8 001095e5
	mov      r6, #5                   ; 020C0FCC 0560a0e3
	ldrh     r1, [r1, #0x12]          ; 020C0FD0 b211d1e1
	mov      r0, r6                   ; 020C0FD4 0600a0e1
	add      r2, sp, #8               ; 020C0FD8 08208de2
	lsl      r1, r1, #0x1d            ; 020C0FDC 811ea0e1
	lsr      r1, r1, #0x1d            ; 020C0FE0 a11ea0e1
	bl       Sub_020C6E30             ; 020C0FE4 911700eb
	ldrh     r0, [sp, #0x16]          ; 020C0FE8 b601dde1
	bl       MsgGetStringBank7        ; 020C0FEC 201501eb
	ldr      r2, [sl, #0x8c]          ; 020C0FF0 8c209ae5
	sub      r6, r6, #6               ; 020C0FF4 066046e2
	ldr      r7, [r2, #4]             ; 020C0FF8 047092e5
	mov      r1, sb                   ; 020C0FFC 0910a0e1
	str      r6, [sp]                 ; 020C1000 00608de5
	str      r0, [sp, #4]             ; 020C1004 04008de5
	mov      r2, #0x60                ; 020C1008 6020a0e3
	mov      r0, r7                   ; 020C100C 0700a0e1
	mov      r3, sb                   ; 020C1010 0930a0e1
	bl       CanvasDrawText           ; 020C1014 9820ffeb
	mov      r0, r7                   ; 020C1018 0700a0e1
	bl       CanvasUpload             ; 020C101C a020ffeb
	mov      fp, #1                   ; 020C1020 01b0a0e3
	mov      r8, sb                   ; 020C1024 0980a0e1
.loc_020C1028:
	add      r0, sb, #0xf             ; 020C1028 0f0089e2
	lsl      r0, r0, #1               ; 020C102C 8000a0e1
	bl       Sub_020CA2EC             ; 020C1030 ad2400eb
	mov      r2, r0                   ; 020C1034 0020a0e1
	mov      r0, sl                   ; 020C1038 0a00a0e1
	mov      r1, fp                   ; 020C103C 0b10a0e1
	bl       UiMsgSlotGetString       ; 020C1040 3f1c00eb
	ldr      r2, [sl, #0x8c]          ; 020C1044 8c209ae5
	mov      r1, r8                   ; 020C1048 0810a0e1
	ldr      r7, [r2, #8]             ; 020C104C 087092e5
	mul      r2, sb, r4               ; 020C1050 990402e0
	str      r6, [sp]                 ; 020C1054 00608de5
	str      r0, [sp, #4]             ; 020C1058 04008de5
	mov      r0, r7                   ; 020C105C 0700a0e1
	mov      r3, r8                   ; 020C1060 0830a0e1
	bl       CanvasDrawText           ; 020C1064 8420ffeb
	mov      r0, r7                   ; 020C1068 0700a0e1
	bl       CanvasUpload             ; 020C106C 8c20ffeb
	add      r0, sb, #1               ; 020C1070 010089e2
	lsl      r0, r0, #0x10            ; 020C1074 0008a0e1
	asr      sb, r0, #0x10            ; 020C1078 4098a0e1
	cmp      sb, #3                   ; 020C107C 030059e3
	blt      .loc_020C1028            ; 020C1080 e8ffffba
	mov      r0, #0x24                ; 020C1084 2400a0e3
	mov      r4, #0x28                ; 020C1088 2840a0e3
	mvn      r6, #0                   ; 020C108C 0060e0e3
	bl       Sub_020CA2EC             ; 020C1090 952400eb
	mov      r2, r0                   ; 020C1094 0020a0e1
	mov      r0, sl                   ; 020C1098 0a00a0e1
	mov      r1, fp                   ; 020C109C 0b10a0e1
	bl       UiMsgSlotGetString       ; 020C10A0 271c00eb
	mov      sb, r0                   ; 020C10A4 0090a0e1
	mov      fp, #0x34                ; 020C10A8 34b0a0e3
.loc_020C10AC:
	ldr      r0, [sl, #0x8c]          ; 020C10AC 8c009ae5
	smulbb   r2, r8, r4               ; 020C10B0 880462e1
	ldr      r7, [r0, #8]             ; 020C10B4 087090e5
	mov      r1, fp                   ; 020C10B8 0b10a0e1
	mov      r0, r7                   ; 020C10BC 0700a0e1
	mov      r3, #0                   ; 020C10C0 0030a0e3
	add      r2, r2, #0x38            ; 020C10C4 382082e2
	stm      sp, {r6, sb}             ; 020C10C8 40028de8
	bl       CanvasDrawText           ; 020C10CC 6a20ffeb
	mov      r0, r7                   ; 020C10D0 0700a0e1
	bl       CanvasUpload             ; 020C10D4 7220ffeb
	add      r0, r8, #1               ; 020C10D8 010088e2
	lsl      r0, r0, #0x10            ; 020C10DC 0008a0e1
	asr      r8, r0, #0x10            ; 020C10E0 4088a0e1
	cmp      r8, #2                   ; 020C10E4 020058e3
	blt      .loc_020C10AC            ; 020C10E8 efffffba
	ldr      r0, [r5]                 ; 020C10EC 000095e5
	mov      r4, #6                   ; 020C10F0 0640a0e3
	ldrh     r1, [r0, #0x12]          ; 020C10F4 b211d0e1
	add      r2, sp, #8               ; 020C10F8 08208de2
	mov      r0, r4                   ; 020C10FC 0400a0e1
	lsl      r1, r1, #0x18            ; 020C1100 011ca0e1
	lsr      r1, r1, #0x1b            ; 020C1104 a11da0e1
	bl       Sub_020C6E30             ; 020C1108 481700eb
	ldrh     r0, [sp, #0x18]          ; 020C110C b801dde1
	bl       MsgGetStringBank7        ; 020C1110 d71401eb
	ldr      r2, [sl, #0x8c]          ; 020C1114 8c209ae5
	mov      r1, #0                   ; 020C1118 0010a0e3
	ldr      r7, [r2, #8]             ; 020C111C 087092e5
	mov      r2, #0x10                ; 020C1120 1020a0e3
	str      r6, [sp]                 ; 020C1124 00608de5
	str      r0, [sp, #4]             ; 020C1128 04008de5
	mov      r0, r7                   ; 020C112C 0700a0e1
	mov      r3, r1                   ; 020C1130 0130a0e1
	bl       CanvasDrawText           ; 020C1134 5020ffeb
	mov      r0, r7                   ; 020C1138 0700a0e1
	bl       CanvasUpload             ; 020C113C 5820ffeb
	ldr      r0, [sl, #0x8c]          ; 020C1140 8c009ae5
	mov      r1, r4                   ; 020C1144 0410a0e1
	ldr      r0, [r0, #8]             ; 020C1148 080090e5
	mov      r2, #0                   ; 020C114C 0020a0e3
	mov      r3, #0x38                ; 020C1150 3830a0e3
	bl       Sub_020B86B4             ; 020C1154 56ddffeb
	ldr      r0, [sl, #0x8c]          ; 020C1158 8c009ae5
	mov      r1, r4                   ; 020C115C 0410a0e1
	ldr      r0, [r0, #8]             ; 020C1160 080090e5
	mov      r2, #0                   ; 020C1164 0020a0e3
	mov      r3, #0x60                ; 020C1168 6030a0e3
	bl       Sub_020B86B4             ; 020C116C 50ddffeb
.loc_020C1170:
	add      r7, sp, #8               ; 020C1170 08708de2
	mvn      r4, #0                   ; 020C1174 0040e0e3
	mov      sb, #0                   ; 020C1178 0090a0e3
	mov      r8, #4                   ; 020C117C 0480a0e3
	mov      r6, #2                   ; 020C1180 0260a0e3
.loc_020C1184:
	ldr      r0, [r5]                 ; 020C1184 000095e5
	ldr      r0, [r0, #0x2c]          ; 020C1188 2c0090e5
	ldrsb    r1, [r0, sb]             ; 020C118C d91090e1
	cmp      r1, r4                   ; 020C1190 040051e1
	beq      .loc_020C11FC            ; 020C1194 1800000a
	mov      r0, r8                   ; 020C1198 0800a0e1
	mov      r2, r7                   ; 020C119C 0720a0e1
	bl       Sub_020C6E30             ; 020C11A0 221700eb
	ldr      r0, [sl, #0x8c]          ; 020C11A4 8c009ae5
	add      r0, r0, sb, lsl #2       ; 020C11A8 090180e0
	ldr      r0, [r0, #0x2c]          ; 020C11AC 2c0090e5
	bl       ObjDestroy               ; 020C11B0 fb0effeb
	add      r0, sb, #7               ; 020C11B4 070089e2
	bl       Thunk_020CA2DC           ; 020C11B8 472400eb
	ldr      r1, [sl, #0x20]          ; 020C11BC 20109ae5
	ldr      r2, [sl, #0x2c]          ; 020C11C0 2c209ae5
	lsl      r1, r1, #0x10            ; 020C11C4 0118a0e1
	asr      r1, r1, #0x10            ; 020C11C8 4118a0e1
	lsl      r2, r2, #0x10            ; 020C11CC 0228a0e1
	asr      r2, r2, #0x10            ; 020C11D0 4228a0e1
	ldrsh    r3, [sp, #0x1c]          ; 020C11D4 fc31dde1
	bl       ObjCreateFromTemplate    ; 020C11D8 a3dbffeb
	ldr      r2, [sl, #0x8c]          ; 020C11DC 8c209ae5
	mov      r1, r6                   ; 020C11E0 0610a0e1
	add      r2, r2, sb, lsl #2       ; 020C11E4 092182e0
	str      r0, [r2, #0x2c]          ; 020C11E8 2c0082e5
	ldr      r0, [sl, #0x8c]          ; 020C11EC 8c009ae5
	add      r0, r0, sb, lsl #2       ; 020C11F0 090180e0
	ldr      r0, [r0, #0x2c]          ; 020C11F4 2c0090e5
	bl       ObjFlagsClear            ; 020C11F8 ab0fffeb
.loc_020C11FC:
	add      r0, sb, #1               ; 020C11FC 010089e2
	lsl      r0, r0, #0x10            ; 020C1200 0008a0e1
	asr      sb, r0, #0x10            ; 020C1204 4098a0e1
	cmp      sb, #4                   ; 020C1208 040059e3
	blt      .loc_020C1184            ; 020C120C dcffffba
	mov      r1, #0                   ; 020C1210 0010a0e3
	ldr      r2, [r5]                 ; 020C1214 002095e5
	mov      r3, r1                   ; 020C1218 0130a0e1
.loc_020C121C:
	add      r0, r2, r3, lsl #1       ; 020C121C 830082e0
	ldrsh    r0, [r0, #0x16]          ; 020C1220 f601d0e1
	cmp      r0, r4                   ; 020C1224 040050e1
	cmpne    r0, #0x2c                ; 020C1228 2c005013
	addne    r0, r1, #1               ; 020C122C 01008112
	lslne    r0, r0, #0x10            ; 020C1230 0008a011
	asrne    r1, r0, #0x10            ; 020C1234 4018a011
	add      r0, r3, #1               ; 020C1238 010083e2
	lsl      r0, r0, #0x10            ; 020C123C 0008a0e1
	asr      r3, r0, #0x10            ; 020C1240 4038a0e1
	cmp      r3, #4                   ; 020C1244 040053e3
	blt      .loc_020C121C            ; 020C1248 f3ffffba
	ldr      r0, [sl, #0x8c]          ; 020C124C 8c009ae5
	mov      r2, #8                   ; 020C1250 0820a0e3
	ldr      r0, [r0, #4]             ; 020C1254 040090e5
	mov      r3, #0x20                ; 020C1258 2030a0e3
	bl       Sub_020B8530             ; 020C125C b3dcffeb
	add      sp, sp, #0x24            ; 020C1260 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C1264 f08fbde8


MenuSub_020C1268::
; General logic (not yet identified)
; arm at 0x020C1268, 0x48 bytes
; calls: Sub_020BBA54
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020C1268 00402de9
	sub      sp, sp, #0x14            ; 020C126C 14d04de2
	mov      r3, #0x10                ; 020C1270 1030a0e3
	add      r2, sp, #4               ; 020C1274 04208de2
	sub      ip, sp, #0xc             ; 020C1278 0cc04de2
	mov      lr, r0                   ; 020C127C 00e0a0e1
	str      r3, [sp, #4]             ; 020C1280 04308de5
	str      r1, [sp, #8]             ; 020C1284 08108de5
	ldm      r2, {r0, r1, r2, r3}     ; 020C1288 0f0092e8
	stm      ip, {r0, r1, r2, r3}     ; 020C128C 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020C1290 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020C1294 0e009ce8
	rsb      r0, r0, #1               ; 020C1298 010060e2
	lsl      r0, r0, #0x10            ; 020C129C 0008a0e1
	asr      r0, r0, #0x10            ; 020C12A0 4008a0e1
	bl       Sub_020BBA54             ; 020C12A4 eae9ffeb
	add      sp, sp, #0x14            ; 020C12A8 14d08de2
	ldm      sp!, {pc}                ; 020C12AC 0080bde8


MenuPartyStatsStart::
; Contains a loop
; arm at 0x020C12B0, 0x52C bytes
; calls: MenuSub_020CA404, UiBackgroundLoad, MenuSub_020CA470, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA460, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C12B0 f8402de9
	sub      sp, sp, #8               ; 020C12B4 08d04de2
	mov      r5, r0                   ; 020C12B8 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020C12BC 8c0095e5
	mov      r2, #0                   ; 020C12C0 0020a0e3
	str      r2, [r0, #0x1d4]         ; 020C12C4 d42180e5
	ldr      r0, [r5, #0x8c]          ; 020C12C8 8c0095e5
	mov      r3, #1                   ; 020C12CC 0130a0e3
	add      r0, r0, #0x100           ; 020C12D0 010c80e2
	strh     r2, [r0, #0xf0]          ; 020C12D4 b02fc0e1
	ldr      r0, [r5, #0x8c]          ; 020C12D8 8c0095e5
	mov      r1, #2                   ; 020C12DC 0210a0e3
	add      r0, r0, #0x100           ; 020C12E0 010c80e2
	strh     r3, [r0, #0xf2]          ; 020C12E4 b23fc0e1
	ldr      r0, [r5, #0x8c]          ; 020C12E8 8c0095e5
	mov      r3, #3                   ; 020C12EC 0330a0e3
	add      r0, r0, #0x100           ; 020C12F0 010c80e2
	strh     r1, [r0, #0xf4]          ; 020C12F4 b41fc0e1
	ldr      r0, [r5, #0x8c]          ; 020C12F8 8c0095e5
	mov      r1, #4                   ; 020C12FC 0410a0e3
	add      r0, r0, #0x100           ; 020C1300 010c80e2
	strh     r3, [r0, #0xf6]          ; 020C1304 b63fc0e1
	ldr      r3, [r5, #0x8c]          ; 020C1308 8c3095e5
	mov      r0, #5                   ; 020C130C 0500a0e3
	add      r3, r3, #0x100           ; 020C1310 013c83e2
	strh     r1, [r3, #0xf8]          ; 020C1314 b81fc3e1
	ldr      r3, [r5, #0x34]          ; 020C1318 343095e5
	cmp      r3, #4                   ; 020C131C 040053e3
	bne      .loc_020C133C            ; 020C1320 0500001a
	ldr      r3, [r5, #0x8c]          ; 020C1324 8c3095e5
	add      r3, r3, #0x100           ; 020C1328 013c83e2
	strh     r1, [r3, #0xf6]          ; 020C132C b61fc3e1
	ldr      r3, [r5, #0x8c]          ; 020C1330 8c3095e5
	add      r3, r3, #0x100           ; 020C1334 013c83e2
	strh     r0, [r3, #0xf8]          ; 020C1338 b80fc3e1
.loc_020C133C:
	ldr      r3, [r5, #0x40]          ; 020C133C 403095e5
	ldrh     r3, [r3]                 ; 020C1340 b030d3e1
	tst      r3, #0x100               ; 020C1344 010c13e3
	bne      .loc_020C1354            ; 020C1348 0100001a
	tst      r3, #4                   ; 020C134C 040013e3
	beq      .loc_020C1380            ; 020C1350 0a00000a
.loc_020C1354:
	ldr      r6, [r5, #0x8c]          ; 020C1354 8c6095e5
	mov      r4, #1                   ; 020C1358 0140a0e3
	ldr      r3, [r6, #0x1d4]         ; 020C135C d43196e5
	orr      r3, r3, #0x10000         ; 020C1360 013883e3
	str      r3, [r6, #0x1d4]         ; 020C1364 d43186e5
	ldr      r3, [r5, #0x8c]          ; 020C1368 8c3095e5
	str      r2, [r3, #0x1cc]         ; 020C136C cc2183e5
	ldr      r6, [r5, #0x48]          ; 020C1370 486095e5
	ldr      r3, [r5, #0x8c]          ; 020C1374 8c3095e5
	ldrsh    r6, [r6]                 ; 020C1378 f060d6e1
	b        .loc_020C13F0            ; 020C137C 1b0000ea
.loc_020C1380:
	tst      r3, #0x10                ; 020C1380 100013e3
	bne      .loc_020C1390            ; 020C1384 0100001a
	tst      r3, #0x20                ; 020C1388 200013e3
	beq      .loc_020C13BC            ; 020C138C 0a00000a
.loc_020C1390:
	ldr      r7, [r5, #0x8c]          ; 020C1390 8c7095e5
	mov      r4, #0                   ; 020C1394 0040a0e3
	ldr      r3, [r7, #0x1d4]         ; 020C1398 d43197e5
	sub      r6, r4, #1               ; 020C139C 016044e2
	orr      r3, r3, #0x20000         ; 020C13A0 023883e3
	str      r3, [r7, #0x1d4]         ; 020C13A4 d43187e5
	ldr      r7, [r5, #0x5c]          ; 020C13A8 5c7095e5
	ldr      r3, [r5, #0x8c]          ; 020C13AC 8c3095e5
	str      r7, [r3, #0x1cc]         ; 020C13B0 cc7183e5
	ldr      r3, [r5, #0x8c]          ; 020C13B4 8c3095e5
	b        .loc_020C13F0            ; 020C13B8 0c0000ea
.loc_020C13BC:
	ldr      r3, [r5, #0x44]          ; 020C13BC 443095e5
	mov      r4, #0                   ; 020C13C0 0040a0e3
	ldrsh    r6, [r3]                 ; 020C13C4 f060d3e1
	sub      r3, r4, #1               ; 020C13C8 013044e2
	cmp      r6, r3                   ; 020C13CC 030056e1
	ldreq    r3, [r5, #0x8c]          ; 020C13D0 8c309505
	streq    r4, [r3, #0x1cc]         ; 020C13D4 cc418305
	addne    r3, r5, r6, lsl #2       ; 020C13D8 06318510
	ldrne    r6, [r3, #0x74]          ; 020C13DC 74609315
	ldrne    r3, [r5, #0x8c]          ; 020C13E0 8c309515
	strne    r6, [r3, #0x1cc]         ; 020C13E4 cc618315
	ldr      r3, [r5, #0x8c]          ; 020C13E8 8c3095e5
	mvn      r6, #0                   ; 020C13EC 0060e0e3
.loc_020C13F0:
	add      r3, r3, #0x200           ; 020C13F0 023c83e2
	strh     r6, [r3, #0x1a]          ; 020C13F4 ba61c3e1
	ldr      r3, [r5, #0x34]          ; 020C13F8 343095e5
	cmp      r3, #0x46                ; 020C13FC 460053e3
	bne      .loc_020C1434            ; 020C1400 0b00001a
	ldr      ip, [r5, #0x8c]          ; 020C1404 8cc095e5
	mov      r7, #6                   ; 020C1408 0670a0e3
	ldr      r3, [ip, #0x1d4]         ; 020C140C d4319ce5
	mov      r6, #7                   ; 020C1410 0760a0e3
	orr      r3, r3, #1               ; 020C1414 013083e3
	str      r3, [ip, #0x1d4]         ; 020C1418 d4318ce5
	ldr      r3, [r5, #0x8c]          ; 020C141C 8c3095e5
	add      r3, r3, #0x100           ; 020C1420 013c83e2
	strh     r7, [r3, #0xf6]          ; 020C1424 b67fc3e1
	ldr      r3, [r5, #0x8c]          ; 020C1428 8c3095e5
	add      r3, r3, #0x100           ; 020C142C 013c83e2
	strh     r6, [r3, #0xf8]          ; 020C1430 b86fc3e1
.loc_020C1434:
	ldr      r3, [r5, #0x34]          ; 020C1434 343095e5
	cmp      r3, #0x4a                ; 020C1438 4a0053e3
	bne      .loc_020C1470            ; 020C143C 0b00001a
	ldr      r6, [r5, #0x8c]          ; 020C1440 8c6095e5
	ldr      r3, [r6, #0x1d4]         ; 020C1444 d43196e5
	orr      r3, r3, #2               ; 020C1448 023083e3
	str      r3, [r6, #0x1d4]         ; 020C144C d43186e5
	ldr      r3, [r5, #0x8c]          ; 020C1450 8c3095e5
	add      r3, r3, #0x100           ; 020C1454 013c83e2
	strh     r1, [r3, #0xf6]          ; 020C1458 b61fc3e1
	ldr      r3, [r5, #0x8c]          ; 020C145C 8c3095e5
	add      r3, r3, #0x100           ; 020C1460 013c83e2
	strh     r0, [r3, #0xf8]          ; 020C1464 b80fc3e1
	ldr      r3, [r5, #0x8c]          ; 020C1468 8c3095e5
	str      r2, [r3, #0x1cc]         ; 020C146C cc2183e5
.loc_020C1470:
	ldr      r3, [r5, #0x34]          ; 020C1470 343095e5
	cmp      r3, #0x4e                ; 020C1474 4e0053e3
	bne      .loc_020C14AC            ; 020C1478 0b00001a
	ldr      r6, [r5, #0x8c]          ; 020C147C 8c6095e5
	ldr      r3, [r6, #0x1d4]         ; 020C1480 d43196e5
	orr      r3, r3, #4               ; 020C1484 043083e3
	str      r3, [r6, #0x1d4]         ; 020C1488 d43186e5
	ldr      r3, [r5, #0x8c]          ; 020C148C 8c3095e5
	add      r3, r3, #0x100           ; 020C1490 013c83e2
	strh     r1, [r3, #0xf6]          ; 020C1494 b61fc3e1
	ldr      r3, [r5, #0x8c]          ; 020C1498 8c3095e5
	add      r3, r3, #0x100           ; 020C149C 013c83e2
	strh     r0, [r3, #0xf8]          ; 020C14A0 b80fc3e1
	ldr      r3, [r5, #0x8c]          ; 020C14A4 8c3095e5
	str      r2, [r3, #0x1cc]         ; 020C14A8 cc2183e5
.loc_020C14AC:
	ldr      r3, [r5, #0x34]          ; 020C14AC 343095e5
	cmp      r3, #0x52                ; 020C14B0 520053e3
	bne      .loc_020C14E8            ; 020C14B4 0b00001a
	ldr      r6, [r5, #0x8c]          ; 020C14B8 8c6095e5
	ldr      r3, [r6, #0x1d4]         ; 020C14BC d43196e5
	orr      r3, r3, #8               ; 020C14C0 083083e3
	str      r3, [r6, #0x1d4]         ; 020C14C4 d43186e5
	ldr      r3, [r5, #0x8c]          ; 020C14C8 8c3095e5
	add      r3, r3, #0x100           ; 020C14CC 013c83e2
	strh     r1, [r3, #0xf6]          ; 020C14D0 b61fc3e1
	ldr      r3, [r5, #0x8c]          ; 020C14D4 8c3095e5
	add      r3, r3, #0x100           ; 020C14D8 013c83e2
	strh     r0, [r3, #0xf8]          ; 020C14DC b80fc3e1
	ldr      r3, [r5, #0x8c]          ; 020C14E0 8c3095e5
	str      r2, [r3, #0x1cc]         ; 020C14E4 cc2183e5
.loc_020C14E8:
	ldr      r3, [r5, #0x34]          ; 020C14E8 343095e5
	cmp      r3, #0x58                ; 020C14EC 580053e3
	bne      .loc_020C150C            ; 020C14F0 0500001a
	ldr      r6, [r5, #0x8c]          ; 020C14F4 8c6095e5
	ldr      r3, [r6, #0x1d4]         ; 020C14F8 d43196e5
	orr      r3, r3, #0x10            ; 020C14FC 103083e3
	str      r3, [r6, #0x1d4]         ; 020C1500 d43186e5
	ldr      r3, [r5, #0x8c]          ; 020C1504 8c3095e5
	str      r2, [r3, #0x1cc]         ; 020C1508 cc2183e5
.loc_020C150C:
	ldr      r3, [r5, #0x34]          ; 020C150C 343095e5
	cmp      r3, #0x5c                ; 020C1510 5c0053e3
	bne      .loc_020C1530            ; 020C1514 0500001a
	ldr      r6, [r5, #0x8c]          ; 020C1518 8c6095e5
	ldr      r3, [r6, #0x1d4]         ; 020C151C d43196e5
	orr      r3, r3, #0x20            ; 020C1520 203083e3
	str      r3, [r6, #0x1d4]         ; 020C1524 d43186e5
	ldr      r3, [r5, #0x8c]          ; 020C1528 8c3095e5
	str      r2, [r3, #0x1cc]         ; 020C152C cc2183e5
.loc_020C1530:
	ldr      r2, [r5, #0x34]          ; 020C1530 342095e5
	cmp      r2, #0x6c                ; 020C1534 6c0052e3
	bne      .loc_020C1564            ; 020C1538 0900001a
	ldr      r3, [r5, #0x8c]          ; 020C153C 8c3095e5
	ldr      r2, [r3, #0x1d4]         ; 020C1540 d42193e5
	orr      r2, r2, #0x40            ; 020C1544 402082e3
	str      r2, [r3, #0x1d4]         ; 020C1548 d42183e5
	ldr      r2, [r5, #0x8c]          ; 020C154C 8c2095e5
	add      r2, r2, #0x100           ; 020C1550 012c82e2
	strh     r1, [r2, #0xf6]          ; 020C1554 b61fc2e1
	ldr      r1, [r5, #0x8c]          ; 020C1558 8c1095e5
	add      r1, r1, #0x100           ; 020C155C 011c81e2
	strh     r0, [r1, #0xf8]          ; 020C1560 b80fc1e1
.loc_020C1564:
	mov      r7, #0                   ; 020C1564 0070a0e3
	mov      r0, r7                   ; 020C1568 0700a0e1
	bl       MenuSub_020CA404         ; 020C156C a42300eb
	mov      r6, #1                   ; 020C1570 0160a0e3
	mov      r1, r0                   ; 020C1574 0010a0e1
	mov      r0, r5                   ; 020C1578 0500a0e1
	mov      r2, r6                   ; 020C157C 0620a0e1
	bl       UiBackgroundLoad         ; 020C1580 321a00eb
	mov      r0, r7                   ; 020C1584 0700a0e1
	bl       MenuSub_020CA470         ; 020C1588 b82300eb
	sub      r1, r6, #2               ; 020C158C 021046e2
	str      r1, [sp]                 ; 020C1590 00108de5
	str      r1, [sp, #4]             ; 020C1594 04108de5
	ldr      r1, [r5, #0x20]          ; 020C1598 201095e5
	ldr      r2, [r5, #0x24]          ; 020C159C 242095e5
	lsl      r1, r1, #0x10            ; 020C15A0 0118a0e1
	asr      r1, r1, #0x10            ; 020C15A4 4118a0e1
	lsl      r2, r2, #0x10            ; 020C15A8 0228a0e1
	asr      r2, r2, #0x10            ; 020C15AC 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020C15B0 283095e5
	lsl      r3, r3, #0x10            ; 020C15B4 0338a0e1
	asr      r3, r3, #0x10            ; 020C15B8 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C15BC 9adaffeb
	mov      r0, r7                   ; 020C15C0 0700a0e1
	bl       ResourceRefAcquire       ; 020C15C4 d81dffeb
	mov      r0, #3                   ; 020C15C8 0300a0e3
	bl       ResourceRefAcquire       ; 020C15CC d61dffeb
	mov      r0, r6                   ; 020C15D0 0600a0e1
	bl       ResourceRefAcquire       ; 020C15D4 d41dffeb
.loc_020C15D8:
	add      r0, r7, #1               ; 020C15D8 010087e2
	bl       MenuSub_020CA460         ; 020C15DC 9f2300eb
	ldr      r2, [r5, #0x28]          ; 020C15E0 282095e5
	mov      r1, r0                   ; 020C15E4 0010a0e1
	lsl      r0, r2, #0x10            ; 020C15E8 0208a0e1
	asr      r0, r0, #0x10            ; 020C15EC 4008a0e1
	str      r0, [sp]                 ; 020C15F0 00008de5
	ldr      r0, [r5, #0x24]          ; 020C15F4 240095e5
	ldr      r6, [r5, #0x8c]          ; 020C15F8 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020C15FC 202095e5
	sub      r0, r0, #1               ; 020C1600 010040e2
	lsl      r2, r2, #0x10            ; 020C1604 0228a0e1
	lsl      r3, r0, #0x10            ; 020C1608 0038a0e1
	ldr      r0, [r6, r7, lsl #2]     ; 020C160C 070196e7
	asr      r2, r2, #0x10            ; 020C1610 4228a0e1
	asr      r3, r3, #0x10            ; 020C1614 4338a0e1
	bl       CanvasCreateFromTemplate ; 020C1618 40dbffeb
	ldr      r0, [r5, #0x8c]          ; 020C161C 8c0095e5
	ldr      r0, [r0, r7, lsl #2]     ; 020C1620 070190e7
	bl       CanvasClear              ; 020C1624 291fffeb
	add      r0, r7, #1               ; 020C1628 010087e2
	lsl      r0, r0, #0x10            ; 020C162C 0008a0e1
	asr      r7, r0, #0x10            ; 020C1630 4078a0e1
	cmp      r7, #5                   ; 020C1634 050057e3
	blt      .loc_020C15D8            ; 020C1638 e6ffffba
	mov      r7, #0                   ; 020C163C 0070a0e3
	mov      r0, r5                   ; 020C1640 0500a0e1
	mov      r1, r7                   ; 020C1644 0710a0e1
	bl       UiObjSlotsResetOrFree    ; 020C1648 3f1500eb
	mov      r0, r7                   ; 020C164C 0700a0e1
	bl       Thunk_020CA418           ; 020C1650 702300eb
	mov      r1, r0                   ; 020C1654 0010a0e1
	mov      r0, r5                   ; 020C1658 0500a0e1
	mov      r2, #9                   ; 020C165C 0920a0e3
	bl       UiCreateObjects          ; 020C1660 ae1500eb
	mvn      r6, #0                   ; 020C1664 0060e0e3
.loc_020C1668:
	mov      r0, r7                   ; 020C1668 0700a0e1
	bl       MenuSub_020CA484         ; 020C166C 842300eb
	str      r6, [sp]                 ; 020C1670 00608de5
	ldr      r1, [r5, #0x20]          ; 020C1674 201095e5
	ldr      r2, [r5, #0x2c]          ; 020C1678 2c2095e5
	lsl      r1, r1, #0x10            ; 020C167C 0118a0e1
	lsl      r2, r2, #0x10            ; 020C1680 0228a0e1
	mov      r3, r6                   ; 020C1684 0630a0e1
	asr      r1, r1, #0x10            ; 020C1688 4118a0e1
	asr      r2, r2, #0x10            ; 020C168C 4228a0e1
	bl       MenuSub_020B8DA8         ; 020C1690 c4ddffeb
	add      r1, r7, #1               ; 020C1694 011087e2
	ldr      r2, [r5, #0x8c]          ; 020C1698 8c2095e5
	lsl      r1, r1, #0x10            ; 020C169C 0118a0e1
	add      r2, r2, r7, lsl #2       ; 020C16A0 072182e0
	asr      r7, r1, #0x10            ; 020C16A4 4178a0e1
	str      r0, [r2, #0xf4]          ; 020C16A8 f40082e5
	cmp      r7, #2                   ; 020C16AC 020057e3
	blt      .loc_020C1668            ; 020C16B0 ecffffba
	mov      r7, #0                   ; 020C16B4 0070a0e3
	mov      r6, r7                   ; 020C16B8 0760a0e1
.loc_020C16BC:
	mov      r0, r7                   ; 020C16BC 0700a0e1
	bl       MenuSub_020CA498         ; 020C16C0 742300eb
	ldr      r1, [r5, #0x20]          ; 020C16C4 201095e5
	ldr      r2, [r5, #0x2c]          ; 020C16C8 2c2095e5
	lsl      r1, r1, #0x10            ; 020C16CC 0118a0e1
	lsl      r2, r2, #0x10            ; 020C16D0 0228a0e1
	mov      r3, r6                   ; 020C16D4 0630a0e1
	asr      r1, r1, #0x10            ; 020C16D8 4118a0e1
	asr      r2, r2, #0x10            ; 020C16DC 4228a0e1
	bl       MenuSub_020B8E74         ; 020C16E0 e3ddffeb
	add      r1, r7, #1               ; 020C16E4 011087e2
	ldr      r2, [r5, #0x8c]          ; 020C16E8 8c2095e5
	lsl      r1, r1, #0x10            ; 020C16EC 0118a0e1
	add      r2, r2, r7, lsl #2       ; 020C16F0 072182e0
	asr      r7, r1, #0x10            ; 020C16F4 4178a0e1
	str      r0, [r2, #0x124]         ; 020C16F8 240182e5
	cmp      r7, #2                   ; 020C16FC 020057e3
	blt      .loc_020C16BC            ; 020C1700 edffffba
	mov      r0, r5                   ; 020C1704 0500a0e1
	mov      r1, #1                   ; 020C1708 0110a0e3
	bl       UiMsgSlotLoad            ; 020C170C 721a00eb
	ldr      r0, [r5, #0x8c]          ; 020C1710 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020C1714 d40190e5
	tst      r0, #1                   ; 020C1718 010010e3
	movne    r6, #0x11                ; 020C171C 1160a013
	bne      .loc_020C1768            ; 020C1720 1000001a
	tst      r0, #2                   ; 020C1724 020010e3
	bne      .loc_020C1734            ; 020C1728 0100001a
	tst      r0, #4                   ; 020C172C 040010e3
	beq      .loc_020C173C            ; 020C1730 0100000a
.loc_020C1734:
	mov      r6, #0x13                ; 020C1734 1360a0e3
	b        .loc_020C1768            ; 020C1738 0a0000ea
.loc_020C173C:
	tst      r0, #8                   ; 020C173C 080010e3
	movne    r6, #0x14                ; 020C1740 1460a013
	bne      .loc_020C1768            ; 020C1744 0700001a
	tst      r0, #0x10                ; 020C1748 100010e3
	bne      .loc_020C1758            ; 020C174C 0100001a
	tst      r0, #0x20                ; 020C1750 200010e3
	beq      .loc_020C1760            ; 020C1754 0100000a
.loc_020C1758:
	mov      r6, #0x12                ; 020C1758 1260a0e3
	b        .loc_020C1768            ; 020C175C 010000ea
.loc_020C1760:
	tst      r0, #0x40                ; 020C1760 400010e3
	movne    r6, #0x16                ; 020C1764 1660a013
.loc_020C1768:
	cmp      r6, #0                   ; 020C1768 000056e3
	beq      .loc_020C17B8            ; 020C176C 1100000a
	lsl      r0, r6, #1               ; 020C1770 8600a0e1
	bl       Sub_020CA43C             ; 020C1774 302300eb
	ldr      r1, [r5, #0x8c]          ; 020C1778 8c1095e5
	mov      r6, r0                   ; 020C177C 0060a0e1
	ldr      r0, [r1, #0x38]          ; 020C1780 380091e5
	bl       ObjDestroy               ; 020C1784 860dffeb
	mov      r0, #4                   ; 020C1788 0400a0e3
	bl       Thunk_020CA418           ; 020C178C 212300eb
	mov      r3, r6                   ; 020C1790 0630a0e1
	ldr      r1, [r5, #0x20]          ; 020C1794 201095e5
	ldr      r2, [r5, #0x2c]          ; 020C1798 2c2095e5
	lsl      r1, r1, #0x10            ; 020C179C 0118a0e1
	asr      r1, r1, #0x10            ; 020C17A0 4118a0e1
	lsl      r2, r2, #0x10            ; 020C17A4 0228a0e1
	asr      r2, r2, #0x10            ; 020C17A8 4228a0e1
	bl       ObjCreateFromTemplate    ; 020C17AC 2edaffeb
	ldr      r1, [r5, #0x8c]          ; 020C17B0 8c1095e5
	str      r0, [r1, #0x38]          ; 020C17B4 380081e5
.loc_020C17B8:
	ldr      r2, [r5, #0x8c]          ; 020C17B8 8c2095e5
	mov      r0, r5                   ; 020C17BC 0500a0e1
	add      r1, r2, #0x200           ; 020C17C0 021c82e2
	ldrsh    r3, [r1, #0x1a]          ; 020C17C4 fa31d1e1
	ldr      r2, [r2, #0x1cc]         ; 020C17C8 cc2192e5
	mov      r1, r4                   ; 020C17CC 0410a0e1
	bl       Sub_020C1968             ; 020C17D0 640000eb
	add      sp, sp, #8               ; 020C17D4 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020C17D8 f880bde8


MenuPartyStatsUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020C17DC, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020C17DC 00c09fe5
	bx       ip                       ; 020C17E0 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020C17E4


MenuPartyStatsEnd::
; Contains a loop
; arm at 0x020C17E8, 0xC8 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, MenuSub_020B8E68, MenuSub_020B8F48, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C17E8 70402de9
	bl       TaskGetCurrent           ; 020C17EC 53defeeb
	mov      r4, r0                   ; 020C17F0 0040a0e1
	mov      r5, #0                   ; 020C17F4 0050a0e3
.loc_020C17F8:
	ldr      r0, [r4, #0x8c]          ; 020C17F8 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 020C17FC 050190e7
	bl       CanvasFree               ; 020C1800 c0daffeb
	add      r0, r5, #1               ; 020C1804 010085e2
	lsl      r0, r0, #0x10            ; 020C1808 0008a0e1
	asr      r5, r0, #0x10            ; 020C180C 4058a0e1
	cmp      r5, #5                   ; 020C1810 050055e3
	blt      .loc_020C17F8            ; 020C1814 f7ffffba
	mov      r6, #0                   ; 020C1818 0060a0e3
	mov      r0, r6                   ; 020C181C 0600a0e1
	bl       ResourceRefRelease       ; 020C1820 5f1dffeb
	mov      r0, #3                   ; 020C1824 0300a0e3
	bl       ResourceRefRelease       ; 020C1828 5d1dffeb
	mov      r5, #1                   ; 020C182C 0150a0e3
	mov      r0, r5                   ; 020C1830 0500a0e1
	bl       ResourceRefRelease       ; 020C1834 5a1dffeb
	mov      r0, r4                   ; 020C1838 0400a0e1
	mov      r1, r5                   ; 020C183C 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020C1840 c11400eb
.loc_020C1844:
	ldr      r0, [r4, #0x8c]          ; 020C1844 8c0094e5
	add      r0, r0, r6, lsl #2       ; 020C1848 060180e0
	ldr      r0, [r0, #0xf4]          ; 020C184C f40090e5
	bl       MenuSub_020B8E68         ; 020C1850 84ddffeb
	add      r0, r6, #1               ; 020C1854 010086e2
	lsl      r0, r0, #0x10            ; 020C1858 0008a0e1
	asr      r6, r0, #0x10            ; 020C185C 4068a0e1
	cmp      r6, #2                   ; 020C1860 020056e3
	blt      .loc_020C1844            ; 020C1864 f6ffffba
	mov      r5, #0                   ; 020C1868 0050a0e3
.loc_020C186C:
	ldr      r0, [r4, #0x8c]          ; 020C186C 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020C1870 050180e0
	ldr      r0, [r0, #0x124]         ; 020C1874 240190e5
	bl       MenuSub_020B8F48         ; 020C1878 b2ddffeb
	add      r0, r5, #1               ; 020C187C 010085e2
	lsl      r0, r0, #0x10            ; 020C1880 0008a0e1
	asr      r5, r0, #0x10            ; 020C1884 4058a0e1
	cmp      r5, #2                   ; 020C1888 020055e3
	blt      .loc_020C186C            ; 020C188C f6ffffba
	mov      r5, #1                   ; 020C1890 0150a0e3
	mov      r0, r4                   ; 020C1894 0400a0e1
	mov      r1, r5                   ; 020C1898 0510a0e1
	bl       UiBackgroundFree         ; 020C189C 961900eb
	mov      r0, r4                   ; 020C18A0 0400a0e1
	mov      r1, r5                   ; 020C18A4 0510a0e1
	bl       UiMsgSlotFree            ; 020C18A8 1f1a00eb
	pop      {r4, r5, r6, pc}         ; 020C18AC 7080bde8


MenuPartyStatsEvent::
; General logic (not yet identified)
; arm at 0x020C18B0, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020C18B0 0f002de9


Sub_020C18B4::
; General logic (not yet identified)
; arm at 0x020C18B4, 0xB4 bytes
; calls: UiGetParty, Sub_020C1968
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C18B4 f8402de9
	sub      sp, sp, #0x18            ; 020C18B8 18d04de2
	add      r4, sp, #0               ; 020C18BC 00408de2
	mov      r7, r0                   ; 020C18C0 0070a0e1
	mov      r0, r4                   ; 020C18C4 0400a0e1
	ldrsh    r6, [sp, #0x3c]          ; 020C18C8 fc63dde1
	ldr      r5, [sp, #0x38]          ; 020C18CC 38509de5
	bl       UiGetParty               ; 020C18D0 a41a00eb
	ldr      r0, [sp, #0x34]          ; 020C18D4 34009de5
	cmp      r0, #0                   ; 020C18D8 000050e3
	bne      .loc_020C1920            ; 020C18DC 0f00001a
	ldr      r0, [r7, #0x44]          ; 020C18E0 440097e5
	mov      r2, #0                   ; 020C18E4 0020a0e3
	strh     r6, [r0]                 ; 020C18E8 b060c0e1
	ldr      r1, [r7, #0x8c]          ; 020C18EC 8c1097e5
	sub      r0, r2, #1               ; 020C18F0 010042e2
	str      r2, [r1, #0x1cc]         ; 020C18F4 cc2181e5
	cmp      r6, r0                   ; 020C18F8 000056e1
	ldrne    r1, [r4, r6, lsl #2]     ; 020C18FC 06119417
	ldrne    r0, [r7, #0x8c]          ; 020C1900 8c009715
	strne    r1, [r0, #0x1cc]         ; 020C1904 cc118015
	ldr      r0, [r7, #0x8c]          ; 020C1908 8c0097e5
	mov      r1, #0                   ; 020C190C 0010a0e3
	ldr      r2, [r0, #0x1cc]         ; 020C1910 cc2190e5
	mov      r0, r7                   ; 020C1914 0700a0e1
	sub      r3, r1, #1               ; 020C1918 013041e2
	bl       Sub_020C1968             ; 020C191C 110000eb
.loc_020C1920:
	ldr      r0, [sp, #0x34]          ; 020C1920 34009de5
	cmp      r0, #0xd                 ; 020C1924 0d0050e3
	addne    sp, sp, #0x18            ; 020C1928 18d08d12
	popne    {r3, r4, r5, r6, r7, lr} ; 020C192C f840bd18
	addne    sp, sp, #0x10            ; 020C1930 10d08d12
	bxne     lr                       ; 020C1934 1eff2f11
	ldr      r0, [r7, #0x8c]          ; 020C1938 8c0097e5
	mov      r1, #0                   ; 020C193C 0010a0e3
	str      r5, [r0, #0x1cc]         ; 020C1940 cc5180e5
	ldr      r2, [r7, #0x8c]          ; 020C1944 8c2097e5
	mov      r0, r7                   ; 020C1948 0700a0e1
	ldr      r2, [r2, #0x1cc]         ; 020C194C cc2192e5
	sub      r3, r1, #1               ; 020C1950 013041e2
	bl       Sub_020C1968             ; 020C1954 030000eb
	add      sp, sp, #0x18            ; 020C1958 18d08de2
	pop      {r3, r4, r5, r6, r7, lr} ; 020C195C f840bde8
	add      sp, sp, #0x10            ; 020C1960 10d08de2
	bx       lr                       ; 020C1964 1eff2fe1


Sub_020C1968::
; Contains a loop
; arm at 0x020C1968, 0xB0C bytes
; calls: CanvasClear, CanvasDrawText, CanvasUpload, ObjFlagsSet, Sub_020B8E2C, Thunk_020B8F3C, ObjFlagsClear, Sub_020CA43C ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C1968 f04f2de9
	sub      sp, sp, #0x5c            ; 020C196C 5cd04de2
	movs     r4, r1                   ; 020C1970 0140b0e1
	mov      sb, r0                   ; 020C1974 0090a0e1
	str      r2, [sp, #8]             ; 020C1978 08208de5
	str      r3, [sp, #0xc]           ; 020C197C 0c308de5
	mvn      r5, #0                   ; 020C1980 0050e0e3
	mov      r6, #2                   ; 020C1984 0260a0e3
	mov      r1, #0                   ; 020C1988 0010a0e3
	bne      .loc_020C1998            ; 020C198C 0100001a
	movs     r0, r2                   ; 020C1990 0200b0e1
	subeq    r1, r1, #1               ; 020C1994 01104102
.loc_020C1998:
	cmp      r4, #1                   ; 020C1998 010054e3
	ldreq    r0, [sp, #0xc]           ; 020C199C 0c009d05
	mov      r7, #0                   ; 020C19A0 0070a0e3
	cmpeq    r0, r5                   ; 020C19A4 05005001
	moveq    r1, r5                   ; 020C19A8 0510a001
	cmp      r1, r5                   ; 020C19AC 050051e1
	bne      .loc_020C1AC0            ; 020C19B0 4200001a
	; ptr 0x0215AAA8
	ldr      r4, [pc, #0xaa4]         ; 020C19B4 a44a9fe5
	mov      r6, r7                   ; 020C19B8 0760a0e1
.loc_020C19BC:
	ldr      r0, [sb, #0x8c]          ; 020C19BC 8c0099e5
	ldr      r0, [r0, r7, lsl #2]     ; 020C19C0 070190e7
	bl       CanvasClear              ; 020C19C4 411effeb
	ldr      r0, [sb, #0x8c]          ; 020C19C8 8c0099e5
	mov      r1, r6                   ; 020C19CC 0610a0e1
	ldr      r8, [r0, r7, lsl #2]     ; 020C19D0 078190e7
	mov      r2, r6                   ; 020C19D4 0620a0e1
	str      r5, [sp]                 ; 020C19D8 00508de5
	mov      r0, r8                   ; 020C19DC 0800a0e1
	mov      r3, r6                   ; 020C19E0 0630a0e1
	str      r4, [sp, #4]             ; 020C19E4 04408de5
	bl       CanvasDrawText           ; 020C19E8 231effeb
	mov      r0, r8                   ; 020C19EC 0800a0e1
	bl       CanvasUpload             ; 020C19F0 2b1effeb
	add      r0, r7, #1               ; 020C19F4 010087e2
	lsl      r0, r0, #0x10            ; 020C19F8 0008a0e1
	asr      r7, r0, #0x10            ; 020C19FC 4078a0e1
	cmp      r7, #5                   ; 020C1A00 050057e3
	blt      .loc_020C19BC            ; 020C1A04 ecffffba
	ldr      r0, [sb, #0x8c]          ; 020C1A08 8c0099e5
	mov      r4, #2                   ; 020C1A0C 0240a0e3
	ldr      r0, [r0, #0x28]          ; 020C1A10 280090e5
	mov      r1, r4                   ; 020C1A14 0410a0e1
	mov      r5, #0                   ; 020C1A18 0050a0e3
	bl       ObjFlagsSet              ; 020C1A1C 980dffeb
	ldr      r0, [sb, #0x8c]          ; 020C1A20 8c0099e5
	mov      r1, r4                   ; 020C1A24 0410a0e1
	ldr      r0, [r0, #0x2c]          ; 020C1A28 2c0090e5
	bl       ObjFlagsSet              ; 020C1A2C 940dffeb
	ldr      r0, [sb, #0x8c]          ; 020C1A30 8c0099e5
	mov      r1, r4                   ; 020C1A34 0410a0e1
	ldr      r0, [r0, #0x34]          ; 020C1A38 340090e5
	bl       ObjFlagsSet              ; 020C1A3C 900dffeb
	ldr      r0, [sb, #0x8c]          ; 020C1A40 8c0099e5
	mov      r1, r4                   ; 020C1A44 0410a0e1
	ldr      r0, [r0, #0x30]          ; 020C1A48 300090e5
	bl       ObjFlagsSet              ; 020C1A4C 8c0dffeb
.loc_020C1A50:
	ldr      r0, [sb, #0x8c]          ; 020C1A50 8c0099e5
	mov      r1, r4                   ; 020C1A54 0410a0e1
	add      r0, r0, r6, lsl #2       ; 020C1A58 060180e0
	ldr      r0, [r0, #0x3c]          ; 020C1A5C 3c0090e5
	bl       ObjFlagsSet              ; 020C1A60 870dffeb
	add      r0, r6, #1               ; 020C1A64 010086e2
	lsl      r0, r0, #0x10            ; 020C1A68 0008a0e1
	asr      r6, r0, #0x10            ; 020C1A6C 4068a0e1
	cmp      r6, #4                   ; 020C1A70 040056e3
	blt      .loc_020C1A50            ; 020C1A74 f5ffffba
	ldr      r0, [sb, #0x8c]          ; 020C1A78 8c0099e5
	mov      r1, r5                   ; 020C1A7C 0510a0e1
	ldr      r0, [r0, #0xf4]          ; 020C1A80 f40090e5
	mov      r2, r5                   ; 020C1A84 0520a0e1
	bl       Sub_020B8E2C             ; 020C1A88 e7dcffeb
	ldr      r0, [sb, #0x8c]          ; 020C1A8C 8c0099e5
	mov      r1, r5                   ; 020C1A90 0510a0e1
	ldr      r0, [r0, #0xf8]          ; 020C1A94 f80090e5
	mov      r2, r5                   ; 020C1A98 0520a0e1
	bl       Sub_020B8E2C             ; 020C1A9C e2dcffeb
	ldr      r0, [sb, #0x8c]          ; 020C1AA0 8c0099e5
	ldr      r0, [r0, #0x124]         ; 020C1AA4 240190e5
	bl       Thunk_020B8F3C           ; 020C1AA8 23ddffeb
	ldr      r0, [sb, #0x8c]          ; 020C1AAC 8c0099e5
	ldr      r0, [r0, #0x128]         ; 020C1AB0 280190e5
	bl       Thunk_020B8F3C           ; 020C1AB4 20ddffeb
	add      sp, sp, #0x5c            ; 020C1AB8 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C1ABC f08fbde8
.loc_020C1AC0:
	ldr      r0, [sb, #0x8c]          ; 020C1AC0 8c0099e5
	mov      r1, r6                   ; 020C1AC4 0610a0e1
	ldr      r0, [r0, #0x28]          ; 020C1AC8 280090e5
	bl       ObjFlagsClear            ; 020C1ACC 760dffeb
	ldr      r0, [sb, #0x8c]          ; 020C1AD0 8c0099e5
	mov      r1, r6                   ; 020C1AD4 0610a0e1
	ldr      r0, [r0, #0x2c]          ; 020C1AD8 2c0090e5
	bl       ObjFlagsClear            ; 020C1ADC 720dffeb
	ldr      r0, [sb, #0x8c]          ; 020C1AE0 8c0099e5
	mov      r1, r6                   ; 020C1AE4 0610a0e1
	ldr      r0, [r0, #0x34]          ; 020C1AE8 340090e5
	bl       ObjFlagsClear            ; 020C1AEC 6e0dffeb
	ldr      r0, [sb, #0x8c]          ; 020C1AF0 8c0099e5
	mov      r1, r6                   ; 020C1AF4 0610a0e1
	ldr      r0, [r0, #0x30]          ; 020C1AF8 300090e5
	bl       ObjFlagsClear            ; 020C1AFC 6a0dffeb
.loc_020C1B00:
	ldr      r0, [sb, #0x8c]          ; 020C1B00 8c0099e5
	mov      r1, r6                   ; 020C1B04 0610a0e1
	add      r0, r0, r7, lsl #2       ; 020C1B08 070180e0
	ldr      r0, [r0, #0x3c]          ; 020C1B0C 3c0090e5
	mvn      r5, #0                   ; 020C1B10 0050e0e3
	bl       ObjFlagsSet              ; 020C1B14 5a0dffeb
	add      r0, r7, #1               ; 020C1B18 010087e2
	lsl      r0, r0, #0x10            ; 020C1B1C 0008a0e1
	asr      r7, r0, #0x10            ; 020C1B20 4078a0e1
	cmp      r7, #4                   ; 020C1B24 040057e3
	blt      .loc_020C1B00            ; 020C1B28 f4ffffba
	mov      r8, #0                   ; 020C1B2C 0080a0e3
	mov      sl, #1                   ; 020C1B30 01a0a0e3
	mov      r7, r8                   ; 020C1B34 0870a0e1
.loc_020C1B38:
	ldr      r0, [sb, #0x8c]          ; 020C1B38 8c0099e5
	add      r0, r0, r8, lsl #1       ; 020C1B3C 880080e0
	add      r0, r0, #0x100           ; 020C1B40 010c80e2
	ldrsh    r0, [r0, #0xf0]          ; 020C1B44 f00fd0e1
	lsl      r0, r0, #1               ; 020C1B48 8000a0e1
	bl       Sub_020CA43C             ; 020C1B4C 3a2200eb
	strh     r0, [sp, #0x20]          ; 020C1B50 b002cde1
	ldrsh    r2, [sp, #0x20]          ; 020C1B54 f022dde1
	mov      r0, sb                   ; 020C1B58 0900a0e1
	mov      r1, sl                   ; 020C1B5C 0a10a0e1
	bl       UiMsgSlotGetString       ; 020C1B60 771900eb
	ldr      r2, [sb, #0x8c]          ; 020C1B64 8c2099e5
	mov      r1, r7                   ; 020C1B68 0710a0e1
	ldr      r6, [r2]                 ; 020C1B6C 006092e5
	lsl      r2, r8, #4               ; 020C1B70 0822a0e1
	str      r5, [sp]                 ; 020C1B74 00508de5
	str      r0, [sp, #4]             ; 020C1B78 04008de5
	mov      r0, r6                   ; 020C1B7C 0600a0e1
	mov      r3, r7                   ; 020C1B80 0730a0e1
	bl       CanvasDrawText           ; 020C1B84 bc1dffeb
	mov      r0, r6                   ; 020C1B88 0600a0e1
	bl       CanvasUpload             ; 020C1B8C c41dffeb
	add      r0, r8, #1               ; 020C1B90 010088e2
	lsl      r0, r0, #0x10            ; 020C1B94 0008a0e1
	asr      r8, r0, #0x10            ; 020C1B98 4088a0e1
	cmp      r8, #5                   ; 020C1B9C 050058e3
	blt      .loc_020C1B38            ; 020C1BA0 e4ffffba
	mvn      r5, #0                   ; 020C1BA4 0050e0e3
.loc_020C1BA8:
	ldr      r0, [sb, #0x8c]          ; 020C1BA8 8c0099e5
	add      r0, r0, r7, lsl #2       ; 020C1BAC 070180e0
	ldr      r0, [r0, #4]             ; 020C1BB0 040090e5
	bl       CanvasClear              ; 020C1BB4 c51dffeb
	add      r0, r7, #1               ; 020C1BB8 010087e2
	lsl      r0, r0, #0x10            ; 020C1BBC 0008a0e1
	asr      r7, r0, #0x10            ; 020C1BC0 4078a0e1
	cmp      r7, #4                   ; 020C1BC4 040057e3
	blt      .loc_020C1BA8            ; 020C1BC8 f6ffffba
	ldr      r0, [sb, #0x8c]          ; 020C1BCC 8c0099e5
	mov      r1, #0                   ; 020C1BD0 0010a0e3
	ldr      r7, [r0, #8]             ; 020C1BD4 087090e5
	; ptr 0x0215AAAC
	ldr      r6, [pc, #0x884]         ; 020C1BD8 84689fe5
	mov      r0, r7                   ; 020C1BDC 0700a0e1
	mov      r2, r1                   ; 020C1BE0 0120a0e1
	mov      r3, r1                   ; 020C1BE4 0130a0e1
	stm      sp, {r5, r6}             ; 020C1BE8 60008de8
	bl       CanvasDrawText           ; 020C1BEC a21dffeb
	mov      r0, r7                   ; 020C1BF0 0700a0e1
	bl       CanvasUpload             ; 020C1BF4 aa1dffeb
	cmp      r4, #0                   ; 020C1BF8 000054e3
	ldreq    r0, [sp, #8]             ; 020C1BFC 08009d05
	ldrsheq  r0, [r0, #0xc]           ; 020C1C00 fc00d001
	streq    r0, [sp, #0xc]           ; 020C1C04 0c008d05
	mov      r0, #0x24                ; 020C1C08 2400a0e3
	bl       Sub_020CA428             ; 020C1C0C 052200eb
	mov      r6, #0x25                ; 020C1C10 2560a0e3
	str      r0, [sp, #0x14]          ; 020C1C14 14008de5
	mov      r0, r6                   ; 020C1C18 0600a0e1
	bl       Sub_020CA428             ; 020C1C1C 012200eb
	mov      r5, r0                   ; 020C1C20 0050a0e1
	cmp      r4, #0                   ; 020C1C24 000054e3
	bne      .loc_020C212C            ; 020C1C28 3f01001a
	ldr      r0, [sb, #0x8c]          ; 020C1C2C 8c0099e5
	mov      fp, #0                   ; 020C1C30 00b0a0e3
	ldr      r4, [r0, #0xc]           ; 020C1C34 0c4090e5
	ldr      r7, [sp, #8]             ; 020C1C38 08709de5
	sub      r6, r6, #0x26            ; 020C1C3C 266046e2
	mov      r0, r4                   ; 020C1C40 0400a0e1
	mov      r1, fp                   ; 020C1C44 0b10a0e1
	mov      r2, fp                   ; 020C1C48 0b20a0e1
	mov      r3, fp                   ; 020C1C4C 0b30a0e1
	str      r6, [sp]                 ; 020C1C50 00608de5
	add      r7, r7, #0xe             ; 020C1C54 0e7087e2
	str      r7, [sp, #4]             ; 020C1C58 04708de5
	bl       CanvasDrawText           ; 020C1C5C 861dffeb
	mov      r0, r4                   ; 020C1C60 0400a0e1
	bl       CanvasUpload             ; 020C1C64 8e1dffeb
	ldr      r2, [sp, #8]             ; 020C1C68 08209de5
	add      r4, sp, #0x24            ; 020C1C6C 24408de2
	ldrsb    r2, [r2, #0x3c]          ; 020C1C70 dc23d2e1
	; ptr 0x0215AAB0
	ldr      r1, [pc, #0x7ec]         ; 020C1C74 ec179fe5
	mov      r0, r4                   ; 020C1C78 0400a0e1
	bl       Sprintf                  ; 020C1C7C ca72fdeb
	ldr      r0, [sb, #0x8c]          ; 020C1C80 8c0099e5
	mov      r1, fp                   ; 020C1C84 0b10a0e1
	ldr      r7, [r0, #0x10]          ; 020C1C88 107090e5
	mov      r2, #8                   ; 020C1C8C 0820a0e3
	str      r6, [sp]                 ; 020C1C90 00608de5
	mov      r0, r7                   ; 020C1C94 0700a0e1
	mov      r3, fp                   ; 020C1C98 0b30a0e1
	str      r4, [sp, #4]             ; 020C1C9C 04408de5
	bl       CanvasDrawText           ; 020C1CA0 751dffeb
	mov      r0, r7                   ; 020C1CA4 0700a0e1
	bl       CanvasUpload             ; 020C1CA8 7d1dffeb
	ldr      r0, [sp, #8]             ; 020C1CAC 08009de5
	add      r1, sp, #0x2c            ; 020C1CB0 2c108de2
	bl       Sub_020C7B44             ; 020C1CB4 a21700eb
	add      r0, r5, #0x68            ; 020C1CB8 680085e2
	str      r0, [sp, #0x10]          ; 020C1CBC 10008de5
	ldr      r0, [sp, #0x14]          ; 020C1CC0 14009de5
	add      r6, r0, #0x44            ; 020C1CC4 446080e2
.loc_020C1CC8:
	ldr      r0, [sb, #0x8c]          ; 020C1CC8 8c0099e5
	add      r1, r0, fp, lsl #1       ; 020C1CCC 8b1080e0
	add      r1, r1, #0x100           ; 020C1CD0 011c81e2
	ldrsh    r1, [r1, #0xf0]          ; 020C1CD4 f01fd1e1
	cmp      r1, #7                   ; 020C1CD8 070051e3
	addls    pc, pc, r1, lsl #2       ; 020C1CDC 01f18f90
	b        .loc_020C20B0            ; 020C1CE0 f20000ea
.loc_020C1CE4:
	b        .loc_020C1D04            ; 020C1CE4 060000ea
.loc_020C1CE8:
	b        .loc_020C1D54            ; 020C1CE8 190000ea
.loc_020C1CEC:
	b        .loc_020C1DA4            ; 020C1CEC 2c0000ea
.loc_020C1CF0:
	b        .loc_020C1E1C            ; 020C1CF0 490000ea
.loc_020C1CF4:
	b        .loc_020C1E8C            ; 020C1CF4 640000ea
.loc_020C1CF8:
	b        .loc_020C1EC0            ; 020C1CF8 700000ea
.loc_020C1CFC:
	b        .loc_020C1F10            ; 020C1CFC 830000ea
.loc_020C1D00:
	b        .loc_020C1FE0            ; 020C1D00 b60000ea
.loc_020C1D04:
	mov      r1, #8                   ; 020C1D04 0810a0e3
	str      r1, [sp]                 ; 020C1D08 00108de5
	mov      r1, #0                   ; 020C1D0C 0010a0e3
	str      r1, [sp, #4]             ; 020C1D10 04108de5
	ldr      r1, [sp, #8]             ; 020C1D14 08109de5
	add      r4, r5, fp, lsl #4       ; 020C1D18 0b4285e0
	lsl      r3, r4, #0x10            ; 020C1D1C 0438a0e1
	ldrsh    r1, [r1, #0x30]          ; 020C1D20 f013d1e1
	ldr      r0, [r0, #4]             ; 020C1D24 040090e5
	ldr      r2, [sp, #0x14]          ; 020C1D28 14209de5
	asr      r3, r3, #0x10            ; 020C1D2C 4338a0e1
	bl       CanvasDrawNumber         ; 020C1D30 18daffeb
	ldrsh    r1, [sp, #0x36]          ; 020C1D34 f613dde1
	ldrsh    r0, [sp, #0x38]          ; 020C1D38 f803dde1
	add      r0, r1, r0               ; 020C1D3C 000081e0
	strh     r0, [sp, #0x20]          ; 020C1D40 b002cde1
	ldrsh    r1, [sp, #0x20]          ; 020C1D44 f012dde1
	cmp      r1, #0                   ; 020C1D48 000051e3
	ble      .loc_020C20B0            ; 020C1D4C d70000da
	b        .loc_020C1DF0            ; 020C1D50 260000ea
.loc_020C1D54:
	mov      r1, #8                   ; 020C1D54 0810a0e3
	str      r1, [sp]                 ; 020C1D58 00108de5
	mov      r1, #0                   ; 020C1D5C 0010a0e3
	str      r1, [sp, #4]             ; 020C1D60 04108de5
	ldr      r1, [sp, #8]             ; 020C1D64 08109de5
	add      r4, r5, fp, lsl #4       ; 020C1D68 0b4285e0
	lsl      r3, r4, #0x10            ; 020C1D6C 0438a0e1
	ldrsh    r1, [r1, #0x32]          ; 020C1D70 f213d1e1
	ldr      r0, [r0, #4]             ; 020C1D74 040090e5
	ldr      r2, [sp, #0x14]          ; 020C1D78 14209de5
	asr      r3, r3, #0x10            ; 020C1D7C 4338a0e1
	bl       CanvasDrawNumber         ; 020C1D80 04daffeb
	ldrsh    r1, [sp, #0x3a]          ; 020C1D84 fa13dde1
	ldrsh    r0, [sp, #0x3c]          ; 020C1D88 fc03dde1
	add      r0, r1, r0               ; 020C1D8C 000081e0
	strh     r0, [sp, #0x20]          ; 020C1D90 b002cde1
	ldrsh    r1, [sp, #0x20]          ; 020C1D94 f012dde1
	cmp      r1, #0                   ; 020C1D98 000051e3
	ble      .loc_020C20B0            ; 020C1D9C c30000da
	b        .loc_020C1DF0            ; 020C1DA0 120000ea
.loc_020C1DA4:
	mov      r1, #8                   ; 020C1DA4 0810a0e3
	str      r1, [sp]                 ; 020C1DA8 00108de5
	mov      r1, #0                   ; 020C1DAC 0010a0e3
	str      r1, [sp, #4]             ; 020C1DB0 04108de5
	ldr      r1, [sp, #8]             ; 020C1DB4 08109de5
	add      r4, r5, fp, lsl #4       ; 020C1DB8 0b4285e0
	lsl      r3, r4, #0x10            ; 020C1DBC 0438a0e1
	ldrsh    r1, [r1, #0x34]          ; 020C1DC0 f413d1e1
	ldr      r0, [r0, #4]             ; 020C1DC4 040090e5
	ldr      r2, [sp, #0x14]          ; 020C1DC8 14209de5
	asr      r3, r3, #0x10            ; 020C1DCC 4338a0e1
	bl       CanvasDrawNumber         ; 020C1DD0 f0d9ffeb
	ldrsh    r1, [sp, #0x3e]          ; 020C1DD4 fe13dde1
	ldrsh    r0, [sp, #0x40]          ; 020C1DD8 f004dde1
	add      r0, r1, r0               ; 020C1DDC 000081e0
	strh     r0, [sp, #0x20]          ; 020C1DE0 b002cde1
	ldrsh    r1, [sp, #0x20]          ; 020C1DE4 f012dde1
	cmp      r1, #0                   ; 020C1DE8 000051e3
	ble      .loc_020C20B0            ; 020C1DEC af0000da
.loc_020C1DF0:
	ldr      r0, [pc, #0x674]         ; 020C1DF0 74069fe5
	lsl      r2, r4, #0x10            ; 020C1DF4 0428a0e1
	cmp      r1, r0                   ; 020C1DF8 000051e1
	strhge   r0, [sp, #0x20]          ; 020C1DFC b002cda1
	ldr      r0, [sb, #0x8c]          ; 020C1E00 8c0099e5
	asr      r3, r2, #0x10            ; 020C1E04 4238a0e1
	ldrsh    r1, [sp, #0x20]          ; 020C1E08 f012dde1
	ldr      r0, [r0, #8]             ; 020C1E0C 080090e5
	mov      r2, #0                   ; 020C1E10 0020a0e3
	bl       Sub_020B8650             ; 020C1E14 0ddaffeb
	b        .loc_020C20B0            ; 020C1E18 a40000ea
.loc_020C1E1C:
	mov      r4, #8                   ; 020C1E1C 0840a0e3
	str      r4, [sp]                 ; 020C1E20 00408de5
	mov      r8, #0                   ; 020C1E24 0080a0e3
	str      r8, [sp, #4]             ; 020C1E28 04808de5
	ldr      r1, [sp, #8]             ; 020C1E2C 08109de5
	add      r7, r5, fp, lsl #4       ; 020C1E30 0b7285e0
	lsl      r2, r7, #0x10            ; 020C1E34 0728a0e1
	asr      r3, r2, #0x10            ; 020C1E38 4238a0e1
	ldrsh    r1, [r1, #0x36]          ; 020C1E3C f613d1e1
	ldr      r0, [r0, #4]             ; 020C1E40 040090e5
	ldr      r2, [sp, #0x14]          ; 020C1E44 14209de5
	bl       CanvasDrawNumber         ; 020C1E48 d2d9ffeb
	ldr      r0, [sb, #0x8c]          ; 020C1E4C 8c0099e5
	lsl      r3, r7, #0x10            ; 020C1E50 0738a0e1
	ldr      r0, [r0, #8]             ; 020C1E54 080090e5
	mov      r2, r8                   ; 020C1E58 0820a0e1
	mov      r1, #0xd                 ; 020C1E5C 0d10a0e3
	asr      r3, r3, #0x10            ; 020C1E60 4338a0e1
	bl       Sub_020B8868             ; 020C1E64 7fdaffeb
	lsl      r0, r7, #0x10            ; 020C1E68 0708a0e1
	asr      r3, r0, #0x10            ; 020C1E6C 4038a0e1
	ldr      r0, [sp, #8]             ; 020C1E70 08009de5
	mov      r2, r4                   ; 020C1E74 0420a0e1
	ldr      r4, [sb, #0x8c]          ; 020C1E78 8c4099e5
	ldrsh    r1, [r0, #0x38]          ; 020C1E7C f813d0e1
	ldr      r0, [r4, #8]             ; 020C1E80 080094e5
	bl       Sub_020B8530             ; 020C1E84 a9d9ffeb
	b        .loc_020C20B0            ; 020C1E88 880000ea
.loc_020C1E8C:
	mov      r1, #8                   ; 020C1E8C 0810a0e3
	str      r1, [sp]                 ; 020C1E90 00108de5
	mov      r1, #0                   ; 020C1E94 0010a0e3
	str      r1, [sp, #4]             ; 020C1E98 04108de5
	add      r1, r5, fp, lsl #4       ; 020C1E9C 0b1285e0
	lsl      r3, r1, #0x10            ; 020C1EA0 0138a0e1
	ldr      r1, [sp, #8]             ; 020C1EA4 08109de5
	ldr      r0, [r0, #4]             ; 020C1EA8 040090e5
	ldrsb    r1, [r1, #0x3d]          ; 020C1EAC dd13d1e1
	ldr      r2, [sp, #0x14]          ; 020C1EB0 14209de5
	asr      r3, r3, #0x10            ; 020C1EB4 4338a0e1
	bl       CanvasDrawNumber         ; 020C1EB8 b6d9ffeb
	b        .loc_020C20B0            ; 020C1EBC 7b0000ea
.loc_020C1EC0:
	mov      r1, #8                   ; 020C1EC0 0810a0e3
	str      r1, [sp]                 ; 020C1EC4 00108de5
	mov      r7, #0                   ; 020C1EC8 0070a0e3
	str      r7, [sp, #4]             ; 020C1ECC 04708de5
	ldr      r1, [sp, #8]             ; 020C1ED0 08109de5
	add      r4, r5, fp, lsl #4       ; 020C1ED4 0b4285e0
	lsl      r3, r4, #0x10            ; 020C1ED8 0438a0e1
	ldrsb    r1, [r1, #0x3a]          ; 020C1EDC da13d1e1
	ldr      r0, [r0, #4]             ; 020C1EE0 040090e5
	ldr      r2, [sp, #0x14]          ; 020C1EE4 14209de5
	asr      r3, r3, #0x10            ; 020C1EE8 4338a0e1
	bl       CanvasDrawNumber         ; 020C1EEC a9d9ffeb
	lsl      r0, r4, #0x10            ; 020C1EF0 0408a0e1
	asr      r3, r0, #0x10            ; 020C1EF4 4038a0e1
	ldr      r0, [sb, #0x8c]          ; 020C1EF8 8c0099e5
	mov      r2, r7                   ; 020C1EFC 0720a0e1
	ldr      r0, [r0, #8]             ; 020C1F00 080090e5
	mov      r1, #0xc                 ; 020C1F04 0c10a0e3
	bl       Sub_020B8868             ; 020C1F08 56daffeb
	b        .loc_020C20B0            ; 020C1F0C 670000ea
.loc_020C1F10:
	ldr      r0, [sp, #8]             ; 020C1F10 08009de5
	ldrsh    r0, [r0, #0xc]           ; 020C1F14 fc00d0e1
	bl       SpeciesGetInfo           ; 020C1F18 2eaaffeb
	mov      sl, r0                   ; 020C1F1C 00a0a0e1
	ldr      r0, [sp, #0x10]          ; 020C1F20 10009de5
	mov      r7, #0                   ; 020C1F24 0070a0e3
	add      r8, r0, fp, lsl #4       ; 020C1F28 0b8280e0
	mvn      r4, #0                   ; 020C1F2C 0040e0e3
.loc_020C1F30:
	ldr      r0, [sl]                 ; 020C1F30 00009ae5
	ldr      r0, [r0, #0x2c]          ; 020C1F34 2c0090e5
	ldrsb    r0, [r0, r7]             ; 020C1F38 d70090e1
	strh     r0, [sp, #0x20]          ; 020C1F3C b002cde1
	ldrsh    r1, [sp, #0x20]          ; 020C1F40 f012dde1
	cmp      r1, r4                   ; 020C1F44 040051e1
	beq      .loc_020C1FC8            ; 020C1F48 1e00000a
	mov      r0, #4                   ; 020C1F4C 0400a0e3
	add      r2, sp, #0x42            ; 020C1F50 42208de2
	bl       Sub_020C6E30             ; 020C1F54 b51300eb
	ldr      r0, [sb, #0x8c]          ; 020C1F58 8c0099e5
	add      r0, r0, r7, lsl #2       ; 020C1F5C 070180e0
	ldr      r0, [r0, #0x3c]          ; 020C1F60 3c0090e5
	bl       ObjDestroy               ; 020C1F64 8e0bffeb
	add      r0, r7, #5               ; 020C1F68 050087e2
	bl       Thunk_020CA418           ; 020C1F6C 292100eb
	ldr      r1, [sb, #0x20]          ; 020C1F70 201099e5
	ldr      r2, [sb, #0x2c]          ; 020C1F74 2c2099e5
	lsl      r1, r1, #0x10            ; 020C1F78 0118a0e1
	lsl      r2, r2, #0x10            ; 020C1F7C 0228a0e1
	ldrsh    r3, [sp, #0x56]          ; 020C1F80 f635dde1
	asr      r1, r1, #0x10            ; 020C1F84 4118a0e1
	asr      r2, r2, #0x10            ; 020C1F88 4228a0e1
	bl       ObjCreateFromTemplate    ; 020C1F8C 36d8ffeb
	ldr      r2, [sb, #0x8c]          ; 020C1F90 8c2099e5
	mov      r1, #2                   ; 020C1F94 0210a0e3
	add      r2, r2, r7, lsl #2       ; 020C1F98 072182e0
	str      r0, [r2, #0x3c]          ; 020C1F9C 3c0082e5
	ldr      r0, [sb, #0x8c]          ; 020C1FA0 8c0099e5
	add      r0, r0, r7, lsl #2       ; 020C1FA4 070180e0
	ldr      r0, [r0, #0x3c]          ; 020C1FA8 3c0090e5
	bl       ObjFlagsClear            ; 020C1FAC 3e0cffeb
	ldr      r0, [sb, #0x8c]          ; 020C1FB0 8c0099e5
	add      r1, r6, r7, lsl #4       ; 020C1FB4 071286e0
	add      r0, r0, r7, lsl #2       ; 020C1FB8 070180e0
	ldr      r0, [r0, #0x3c]          ; 020C1FBC 3c0090e5
	mov      r2, r8                   ; 020C1FC0 0820a0e1
	bl       ObjSetPosition           ; 020C1FC4 a60bffeb
.loc_020C1FC8:
	add      r0, r7, #1               ; 020C1FC8 010087e2
	lsl      r0, r0, #0x10            ; 020C1FCC 0008a0e1
	asr      r7, r0, #0x10            ; 020C1FD0 4078a0e1
	cmp      r7, #2                   ; 020C1FD4 020057e3
	blt      .loc_020C1F30            ; 020C1FD8 d4ffffba
	b        .loc_020C20B0            ; 020C1FDC 330000ea
.loc_020C1FE0:
	ldr      r0, [sp, #8]             ; 020C1FE0 08009de5
	ldrsh    r0, [r0, #0xc]           ; 020C1FE4 fc00d0e1
	bl       SpeciesGetInfo           ; 020C1FE8 faa9ffeb
	mov      r7, r0                   ; 020C1FEC 0070a0e1
	ldr      r0, [sp, #0x10]          ; 020C1FF0 10009de5
	mov      r8, #0                   ; 020C1FF4 0080a0e3
	add      sl, r0, fp, lsl #4       ; 020C1FF8 0ba280e0
	mvn      r4, #0                   ; 020C1FFC 0040e0e3
.loc_020C2000:
	ldr      r0, [r7]                 ; 020C2000 000097e5
	ldr      r0, [r0, #0x2c]          ; 020C2004 2c0090e5
	add      r0, r0, r8               ; 020C2008 080080e0
	ldrsb    r0, [r0, #2]             ; 020C200C d200d0e1
	strh     r0, [sp, #0x20]          ; 020C2010 b002cde1
	ldrsh    r1, [sp, #0x20]          ; 020C2014 f012dde1
	cmp      r1, r4                   ; 020C2018 040051e1
	beq      .loc_020C209C            ; 020C201C 1e00000a
	mov      r0, #4                   ; 020C2020 0400a0e3
	add      r2, sp, #0x42            ; 020C2024 42208de2
	bl       Sub_020C6E30             ; 020C2028 801300eb
	ldr      r0, [sb, #0x8c]          ; 020C202C 8c0099e5
	add      r0, r0, r8, lsl #2       ; 020C2030 080180e0
	ldr      r0, [r0, #0x44]          ; 020C2034 440090e5
	bl       ObjDestroy               ; 020C2038 590bffeb
	add      r0, r8, #7               ; 020C203C 070088e2
	bl       Thunk_020CA418           ; 020C2040 f42000eb
	ldr      r1, [sb, #0x20]          ; 020C2044 201099e5
	ldr      r2, [sb, #0x2c]          ; 020C2048 2c2099e5
	lsl      r1, r1, #0x10            ; 020C204C 0118a0e1
	lsl      r2, r2, #0x10            ; 020C2050 0228a0e1
	ldrsh    r3, [sp, #0x56]          ; 020C2054 f635dde1
	asr      r1, r1, #0x10            ; 020C2058 4118a0e1
	asr      r2, r2, #0x10            ; 020C205C 4228a0e1
	bl       ObjCreateFromTemplate    ; 020C2060 01d8ffeb
	ldr      r2, [sb, #0x8c]          ; 020C2064 8c2099e5
	mov      r1, #2                   ; 020C2068 0210a0e3
	add      r2, r2, r8, lsl #2       ; 020C206C 082182e0
	str      r0, [r2, #0x44]          ; 020C2070 440082e5
	ldr      r0, [sb, #0x8c]          ; 020C2074 8c0099e5
	add      r0, r0, r8, lsl #2       ; 020C2078 080180e0
	ldr      r0, [r0, #0x44]          ; 020C207C 440090e5
	bl       ObjFlagsClear            ; 020C2080 090cffeb
	ldr      r0, [sb, #0x8c]          ; 020C2084 8c0099e5
	add      r1, r6, r8, lsl #4       ; 020C2088 081286e0
	add      r0, r0, r8, lsl #2       ; 020C208C 080180e0
	ldr      r0, [r0, #0x44]          ; 020C2090 440090e5
	mov      r2, sl                   ; 020C2094 0a20a0e1
	bl       ObjSetPosition           ; 020C2098 710bffeb
.loc_020C209C:
	add      r0, r8, #1               ; 020C209C 010088e2
	lsl      r0, r0, #0x10            ; 020C20A0 0008a0e1
	asr      r8, r0, #0x10            ; 020C20A4 4088a0e1
	cmp      r8, #2                   ; 020C20A8 020058e3
	blt      .loc_020C2000            ; 020C20AC d3ffffba
.loc_020C20B0:
	add      r0, fp, #1               ; 020C20B0 01008be2
	lsl      r0, r0, #0x10            ; 020C20B4 0008a0e1
	asr      fp, r0, #0x10            ; 020C20B8 40b8a0e1
	cmp      fp, #5                   ; 020C20BC 05005be3
	blt      .loc_020C1CC8            ; 020C20C0 00ffffba
	ldr      r0, [sp, #8]             ; 020C20C4 08009de5
	ldr      r3, [sb, #0x8c]          ; 020C20C8 8c3099e5
	ldrsh    r1, [r0, #0x28]          ; 020C20CC f812d0e1
	ldrsh    r2, [r0, #0x2a]          ; 020C20D0 fa22d0e1
	ldr      r0, [r3, #0xf4]          ; 020C20D4 f40093e5
	bl       Sub_020B8E2C             ; 020C20D8 53dbffeb
	ldr      r0, [sp, #8]             ; 020C20DC 08009de5
	ldr      r3, [sb, #0x8c]          ; 020C20E0 8c3099e5
	ldrsh    r1, [r0, #0x2c]          ; 020C20E4 fc12d0e1
	ldrsh    r2, [r0, #0x2e]          ; 020C20E8 fe22d0e1
	ldr      r0, [r3, #0xf8]          ; 020C20EC f80093e5
	bl       Sub_020B8E2C             ; 020C20F0 4ddbffeb
	ldr      r0, [sp, #8]             ; 020C20F4 08009de5
	ldr      r3, [sb, #0x8c]          ; 020C20F8 8c3099e5
	ldrsh    r1, [r0, #0x28]          ; 020C20FC f812d0e1
	ldrsh    r2, [r0, #0x2a]          ; 020C2100 fa22d0e1
	ldr      r0, [r3, #0x124]         ; 020C2104 240193e5
	bl       Sub_020B8F10             ; 020C2108 80dbffeb
	ldr      r0, [sp, #8]             ; 020C210C 08009de5
	ldr      r2, [sb, #0x8c]          ; 020C2110 8c2099e5
	ldrsh    r1, [r0, #0x2c]          ; 020C2114 fc12d0e1
	ldr      r0, [r2, #0x128]         ; 020C2118 280192e5
	ldr      r2, [sp, #8]             ; 020C211C 08209de5
	ldrsh    r2, [r2, #0x2e]          ; 020C2120 fe22d2e1
	bl       Sub_020B8F10             ; 020C2124 79dbffeb
	b        .loc_020C2308            ; 020C2128 760000ea
.loc_020C212C:
	ldr      r0, [sp, #0xc]           ; 020C212C 0c009de5
	bl       SpeciesGetInfo           ; 020C2130 a8a9ffeb
	mov      r8, r0                   ; 020C2134 0080a0e1
	ldr      r0, [r8, #4]             ; 020C2138 040098e5
	ldrsh    r0, [r0, #0xe]           ; 020C213C fe00d0e1
	bl       MsgGetStringBank7        ; 020C2140 cb1001eb
	mov      r7, #0                   ; 020C2144 0070a0e3
	ldr      r1, [sb, #0x8c]          ; 020C2148 8c1099e5
	sub      r4, r6, #0x26            ; 020C214C 264046e2
	ldr      r6, [r1, #0xc]           ; 020C2150 0c6091e5
	mov      r1, r7                   ; 020C2154 0710a0e1
	str      r4, [sp]                 ; 020C2158 00408de5
	str      r0, [sp, #4]             ; 020C215C 04008de5
	mov      r0, r6                   ; 020C2160 0600a0e1
	mov      r2, r7                   ; 020C2164 0720a0e1
	mov      r3, r7                   ; 020C2168 0730a0e1
	bl       CanvasDrawText           ; 020C216C 421cffeb
	mov      r0, r6                   ; 020C2170 0600a0e1
	bl       CanvasUpload             ; 020C2174 4a1cffeb
	add      sl, sp, #0x24            ; 020C2178 24a08de2
	; ptr 0x0215AAB4
	ldr      r1, [pc, #0x2ec]         ; 020C217C ec129fe5
	mov      r0, sl                   ; 020C2180 0a00a0e1
	mov      r2, #1                   ; 020C2184 0120a0e3
	bl       Sprintf                  ; 020C2188 8771fdeb
	ldr      r0, [sb, #0x8c]          ; 020C218C 8c0099e5
	mov      r1, r7                   ; 020C2190 0710a0e1
	ldr      r6, [r0, #0x10]          ; 020C2194 106090e5
	mov      r2, #8                   ; 020C2198 0820a0e3
	stm      sp, {r4, sl}             ; 020C219C 10048de8
	mov      r0, r6                   ; 020C21A0 0600a0e1
	mov      r3, r7                   ; 020C21A4 0730a0e1
	bl       CanvasDrawText           ; 020C21A8 331cffeb
	mov      r0, r6                   ; 020C21AC 0600a0e1
	bl       CanvasUpload             ; 020C21B0 3b1cffeb
	ldr      r0, [sp, #0x14]          ; 020C21B4 14009de5
	mov      fp, #8                   ; 020C21B8 08b0a0e3
	sub      r0, r0, #8               ; 020C21BC 080040e2
	lsl      r0, r0, #0x10            ; 020C21C0 0008a0e1
	asr      r4, r0, #0x10            ; 020C21C4 4048a0e1
	mov      r6, fp                   ; 020C21C8 0b60a0e1
	mov      sl, r7                   ; 020C21CC 07a0a0e1
.loc_020C21D0:
	ldr      r0, [sb, #0x8c]          ; 020C21D0 8c0099e5
	add      r1, r0, r7, lsl #1       ; 020C21D4 871080e0
	add      r1, r1, #0x100           ; 020C21D8 011c81e2
	ldrsh    r1, [r1, #0xf0]          ; 020C21DC f01fd1e1
	cmp      r1, #5                   ; 020C21E0 050051e3
	addls    pc, pc, r1, lsl #2       ; 020C21E4 01f18f90
	b        .loc_020C2294            ; 020C21E8 290000ea
.loc_020C21EC:
	b        .loc_020C2204            ; 020C21EC 040000ea
.loc_020C21F0:
	b        .loc_020C222C            ; 020C21F0 0d0000ea
.loc_020C21F4:
	b        .loc_020C224C            ; 020C21F4 140000ea
.loc_020C21F8:
	b        .loc_020C2270            ; 020C21F8 1c0000ea
.loc_020C21FC:
	b        .loc_020C2274            ; 020C21FC 1c0000ea
.loc_020C2200:
	b        .loc_020C2278            ; 020C2200 1c0000ea
.loc_020C2204:
	stm      sp, {r6, sl}             ; 020C2204 40048de8
	ldr      r1, [r8]                 ; 020C2208 001098e5
	ldr      r0, [r0, #4]             ; 020C220C 040090e5
	ldrsh    r1, [r1, #0xa]           ; 020C2210 fa10d1e1
	ldr      r2, [sp, #0x14]          ; 020C2214 14209de5
.loc_020C2218:
	add      r3, r5, r7, lsl #4       ; 020C2218 073285e0
	lsl      r3, r3, #0x10            ; 020C221C 0338a0e1
	asr      r3, r3, #0x10            ; 020C2220 4338a0e1
	bl       CanvasDrawNumber         ; 020C2224 dbd8ffeb
	b        .loc_020C2294            ; 020C2228 190000ea
.loc_020C222C:
	str      fp, [sp]                 ; 020C222C 00b08de5
	mov      r1, #0                   ; 020C2230 0010a0e3
	str      r1, [sp, #4]             ; 020C2234 04108de5
	ldr      r1, [r8]                 ; 020C2238 001098e5
	ldr      r0, [r0, #4]             ; 020C223C 040090e5
	ldr      r2, [sp, #0x14]          ; 020C2240 14209de5
	ldrsh    r1, [r1, #0xc]           ; 020C2244 fc10d1e1
	b        .loc_020C2218            ; 020C2248 f2ffffea
.loc_020C224C:
	mov      r1, #8                   ; 020C224C 0810a0e3
	str      r1, [sp]                 ; 020C2250 00108de5
	mov      r1, #0                   ; 020C2254 0010a0e3
	str      r1, [sp, #4]             ; 020C2258 04108de5
	ldr      r1, [r8]                 ; 020C225C 001098e5
	ldr      r0, [r0, #4]             ; 020C2260 040090e5
	ldr      r2, [sp, #0x14]          ; 020C2264 14209de5
	ldrsh    r1, [r1, #0xe]           ; 020C2268 fe10d1e1
	b        .loc_020C2218            ; 020C226C e9ffffea
.loc_020C2270:
	b        .loc_020C2278            ; 020C2270 000000ea
.loc_020C2274:
	b        .loc_020C2278            ; 020C2274 ffffffea
.loc_020C2278:
	add      r3, r5, r7, lsl #4       ; 020C2278 073285e0
	lsl      r3, r3, #0x10            ; 020C227C 0338a0e1
	ldr      r0, [r0, #4]             ; 020C2280 040090e5
	mov      r1, #2                   ; 020C2284 0210a0e3
	mov      r2, r4                   ; 020C2288 0420a0e1
	asr      r3, r3, #0x10            ; 020C228C 4338a0e1
	bl       Sub_020B86B4             ; 020C2290 07d9ffeb
.loc_020C2294:
	add      r0, r7, #1               ; 020C2294 010087e2
	lsl      r0, r0, #0x10            ; 020C2298 0008a0e1
	asr      r7, r0, #0x10            ; 020C229C 4078a0e1
	cmp      r7, #5                   ; 020C22A0 050057e3
	blt      .loc_020C21D0            ; 020C22A4 c9ffffba
	ldr      r1, [r8]                 ; 020C22A8 001098e5
	ldr      r0, [sb, #0x8c]          ; 020C22AC 8c0099e5
	ldrsh    r1, [r1, #6]             ; 020C22B0 f610d1e1
	ldr      r0, [r0, #0xf4]          ; 020C22B4 f40090e5
	mov      r2, r1                   ; 020C22B8 0120a0e1
	bl       Sub_020B8E2C             ; 020C22BC dadaffeb
	ldr      r1, [r8]                 ; 020C22C0 001098e5
	ldr      r0, [sb, #0x8c]          ; 020C22C4 8c0099e5
	ldrsh    r1, [r1, #8]             ; 020C22C8 f810d1e1
	ldr      r0, [r0, #0xf8]          ; 020C22CC f80090e5
	mov      r2, r1                   ; 020C22D0 0120a0e1
	bl       Sub_020B8E2C             ; 020C22D4 d4daffeb
	ldr      r1, [r8]                 ; 020C22D8 001098e5
	ldr      r0, [sb, #0x8c]          ; 020C22DC 8c0099e5
	ldrsh    r1, [r1, #6]             ; 020C22E0 f610d1e1
	ldr      r0, [r0, #0x124]         ; 020C22E4 240190e5
	mov      r2, r1                   ; 020C22E8 0120a0e1
	bl       Sub_020B8F10             ; 020C22EC 07dbffeb
	ldr      r1, [r8]                 ; 020C22F0 001098e5
	ldr      r0, [sb, #0x8c]          ; 020C22F4 8c0099e5
	ldrsh    r1, [r1, #8]             ; 020C22F8 f810d1e1
	ldr      r0, [r0, #0x128]         ; 020C22FC 280190e5
	mov      r2, r1                   ; 020C2300 0120a0e1
	bl       Sub_020B8F10             ; 020C2304 01dbffeb
.loc_020C2308:
	ldr      r0, [sp, #0xc]           ; 020C2308 0c009de5
	bl       SpeciesGetInfo           ; 020C230C 31a9ffeb
	mov      r4, r0                   ; 020C2310 0040a0e1
	ldr      r0, [r4, #4]             ; 020C2314 040094e5
	ldrsh    r0, [r0, #6]             ; 020C2318 f600d0e1
	cmn      r0, #1                   ; 020C231C 010070e3
	bne      .loc_020C2370            ; 020C2320 1200001a
	ldr      r0, [r4]                 ; 020C2324 000094e5
	ldrsb    r0, [r0, #4]             ; 020C2328 d400d0e1
	cmp      r0, #0x20                ; 020C232C 200050e3
	bne      .loc_020C240C            ; 020C2330 3500001a
	ldr      r0, [sb, #0x8c]          ; 020C2334 8c0099e5
	ldr      r0, [r0, #0x34]          ; 020C2338 340090e5
	bl       ObjDestroy               ; 020C233C 980affeb
	mov      r0, #3                   ; 020C2340 0300a0e3
	bl       Thunk_020CA418           ; 020C2344 332000eb
	ldr      r1, [sb, #0x20]          ; 020C2348 201099e5
	ldr      r2, [sb, #0x30]          ; 020C234C 302099e5
	lsl      r1, r1, #0x10            ; 020C2350 0118a0e1
	lsl      r2, r2, #0x10            ; 020C2354 0228a0e1
	asr      r1, r1, #0x10            ; 020C2358 4118a0e1
	asr      r2, r2, #0x10            ; 020C235C 4228a0e1
	bl       Thunk_020B805C           ; 020C2360 3dd7ffeb
	ldr      r1, [sb, #0x8c]          ; 020C2364 8c1099e5
	str      r0, [r1, #0x34]          ; 020C2368 340081e5
	b        .loc_020C240C            ; 020C236C 260000ea
.loc_020C2370:
	ldr      r0, [sb, #0x8c]          ; 020C2370 8c0099e5
	ldr      r0, [r0, #0x34]          ; 020C2374 340090e5
	bl       ObjDestroy               ; 020C2378 890affeb
	mov      r0, #3                   ; 020C237C 0300a0e3
	bl       Thunk_020CA418           ; 020C2380 242000eb
	ldr      r3, [r4, #4]             ; 020C2384 043094e5
	ldr      r1, [sb, #0x20]          ; 020C2388 201099e5
	ldr      r2, [sb, #0x30]          ; 020C238C 302099e5
	lsl      r1, r1, #0x10            ; 020C2390 0118a0e1
	lsl      r2, r2, #0x10            ; 020C2394 0228a0e1
	ldrsh    r3, [r3, #6]             ; 020C2398 f630d3e1
	asr      r1, r1, #0x10            ; 020C239C 4118a0e1
	asr      r2, r2, #0x10            ; 020C23A0 4228a0e1
	bl       ObjCreateFromTemplate    ; 020C23A4 30d7ffeb
	ldr      r1, [sp, #0xc]           ; 020C23A8 0c109de5
	ldr      r3, [sb, #0x8c]          ; 020C23AC 8c3099e5
	lsl      r2, r1, #0x10            ; 020C23B0 0128a0e1
	str      r0, [r3, #0x34]          ; 020C23B4 340083e5
	add      r1, sp, #0x20            ; 020C23B8 20108de2
	asr      r0, r2, #0x10            ; 020C23BC 4208a0e1
	bl       Sub_020C8590             ; 020C23C0 721800eb
	cmp      r0, #0                   ; 020C23C4 000050e3
	bne      .loc_020C240C            ; 020C23C8 0f00001a
	ldr      r0, [sb, #0x8c]          ; 020C23CC 8c0099e5
	add      r1, sp, #0x18            ; 020C23D0 18108de2
	ldr      r0, [r0, #0x34]          ; 020C23D4 340090e5
	add      r2, sp, #0x1c            ; 020C23D8 1c208de2
	bl       ObjGetPosition           ; 020C23DC ac0affeb
	ldrsh    r1, [sp, #0x20]          ; 020C23E0 f012dde1
	ldr      r3, [sp, #0x18]          ; 020C23E4 18309de5
	ldrsh    r0, [sp, #0x22]          ; 020C23E8 f202dde1
	ldr      r2, [sp, #0x1c]          ; 020C23EC 1c209de5
	add      r1, r3, r1               ; 020C23F0 011083e0
	add      r2, r2, r0               ; 020C23F4 002082e0
	str      r1, [sp, #0x18]          ; 020C23F8 18108de5
	str      r2, [sp, #0x1c]          ; 020C23FC 1c208de5
	ldr      r0, [sb, #0x8c]          ; 020C2400 8c0099e5
	ldr      r0, [r0, #0x34]          ; 020C2404 340090e5
	bl       ObjSetPosition           ; 020C2408 950affeb
.loc_020C240C:
	ldr      r0, [r4]                 ; 020C240C 000094e5
	add      r5, sp, #0x42            ; 020C2410 42508de2
	ldrsb    r1, [r0, #3]             ; 020C2414 d310d0e1
	mov      r2, r5                   ; 020C2418 0520a0e1
	mov      r0, #0                   ; 020C241C 0000a0e3
	bl       Sub_020C6E30             ; 020C2420 821200eb
	ldr      r0, [sb, #0x8c]          ; 020C2424 8c0099e5
	ldrsh    r1, [sp, #0x42]          ; 020C2428 f214dde1
	ldr      r0, [r0, #0x2c]          ; 020C242C 2c0090e5
	bl       ObjSetAnim               ; 020C2430 b20affeb
	ldr      r0, [r4]                 ; 020C2434 000094e5
	mov      r2, r5                   ; 020C2438 0520a0e1
	ldrsb    r1, [r0, #2]             ; 020C243C d210d0e1
	mov      r0, #2                   ; 020C2440 0200a0e3
	bl       Sub_020C6E30             ; 020C2444 791200eb
	ldr      r0, [sb, #0x8c]          ; 020C2448 8c0099e5
	ldrsh    r1, [sp, #0x4a]          ; 020C244C fa14dde1
	ldr      r0, [r0, #0x28]          ; 020C2450 280090e5
	bl       ObjSetAnim               ; 020C2454 a90affeb
	add      sp, sp, #0x5c            ; 020C2458 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C245C f08fbde8
	.word    0x0215AAA8          ; 020C2460
	.word    0x0215AAAC          ; 020C2464
	.word    0x0215AAB0          ; 020C2468
	.word    0x000003E7          ; 020C246C
	.word    0x0215AAB4          ; 020C2470


MenuPartyStart::
; References strings: "BTLEFF.BIN" | "BTLEFFPK.PAK"
; Uses multiply instructions
; Contains a loop
; arm at 0x020C2474, 0x530 bytes
; calls: MenuSub_0208EC60, MenuSub_0208DCE0, MenuSub_020C4D0C, HeapAlloc, AllocCountInc, PartyFind, MenuSub_020CA404, UiBackgroundLoad ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020C2474 f8412de9
	sub      sp, sp, #0x14            ; 020C2478 14d04de2
	mov      r4, r0                   ; 020C247C 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020C2480 8c0094e5
	mov      r6, #0                   ; 020C2484 0060a0e3
	add      r0, r0, #0x100           ; 020C2488 010c80e2
	strh     r6, [r0, #0xe8]          ; 020C248C b86ec0e1
	ldr      r0, [r4, #0x8c]          ; 020C2490 8c0094e5
	mov      r1, #0x28                ; 020C2494 2810a0e3
	add      r0, r0, #0x100           ; 020C2498 010c80e2
	strh     r6, [r0, #0xea]          ; 020C249C ba6ec0e1
	ldr      r0, [r4, #0x8c]          ; 020C24A0 8c0094e5
	add      r0, r0, #0x100           ; 020C24A4 010c80e2
	strh     r6, [r0, #0xec]          ; 020C24A8 bc6ec0e1
	ldr      r0, [r4, #0x8c]          ; 020C24AC 8c0094e5
	add      r0, r0, #0x100           ; 020C24B0 010c80e2
	strh     r6, [r0, #0xee]          ; 020C24B4 be6ec0e1
	ldr      r0, [r4, #0x8c]          ; 020C24B8 8c0094e5
	str      r6, [r0, #0x1d4]         ; 020C24BC d46180e5
	ldr      r0, [r4, #0x8c]          ; 020C24C0 8c0094e5
	add      r0, r0, #0x200           ; 020C24C4 020c80e2
	strh     r1, [r0, #0x14]          ; 020C24C8 b411c0e1
	ldr      r0, [r4, #0x34]          ; 020C24CC 340094e5
	cmp      r0, #0x3d                ; 020C24D0 3d0050e3
	bne      .loc_020C259C            ; 020C24D4 3000001a
	ldr      r2, [r4, #0x8c]          ; 020C24D8 8c2094e5
	; string "BTLEFF.BIN"
	ldr      r0, [pc, #0x4ac]         ; 020C24DC ac049fe5
	ldr      r1, [r2, #0x1d4]         ; 020C24E0 d41192e5
	orr      r1, r1, #0x100           ; 020C24E4 011c81e3
	str      r1, [r2, #0x1d4]         ; 020C24E8 d41182e5
	ldr      r2, [r4, #0x4c]          ; 020C24EC 4c2094e5
	ldr      r1, [r4, #0x8c]          ; 020C24F0 8c1094e5
	ldrsh    r2, [r2]                 ; 020C24F4 f020d2e1
	add      r1, r1, #0x200           ; 020C24F8 021c81e2
	strh     r2, [r1, #0x18]          ; 020C24FC b821c1e1
	ldr      r2, [r4, #0x8c]          ; 020C2500 8c2094e5
	ldr      r1, [r2, #0x1d4]         ; 020C2504 d41192e5
	orr      r1, r1, #0x200           ; 020C2508 021c81e3
	str      r1, [r2, #0x1d4]         ; 020C250C d41182e5
	bl       MenuSub_0208EC60         ; 020C2510 d231ffeb
	mov      r0, #0xc                 ; 020C2514 0c00a0e3
	str      r0, [sp]                 ; 020C2518 00008de5
	mov      r0, #9                   ; 020C251C 0900a0e3
	str      r0, [sp, #4]             ; 020C2520 04008de5
	mov      r0, #0xa                 ; 020C2524 0a00a0e3
	str      r0, [sp, #8]             ; 020C2528 08008de5
	mov      r0, #5                   ; 020C252C 0500a0e3
	str      r0, [sp, #0xc]           ; 020C2530 0c008de5
	ldr      r5, [pc, #0x458]         ; 020C2534 58549fe5
	; string "BTLEFFPK.PAK"
	ldr      r3, [pc, #0x458]         ; 020C2538 58349fe5
	mov      r0, r6                   ; 020C253C 0600a0e1
	mov      r1, r6                   ; 020C2540 0610a0e1
	mov      r2, r6                   ; 020C2544 0620a0e1
	str      r5, [sp, #0x10]          ; 020C2548 10508de5
	bl       MenuSub_0208DCE0         ; 020C254C e32dffeb
	ldr      r0, [r4, #0x8c]          ; 020C2550 8c0094e5
	add      r0, r0, #0x200           ; 020C2554 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020C2558 f801d0e1
	bl       MenuSub_020C4D0C         ; 020C255C ea0900eb
	cmp      r0, #0                   ; 020C2560 000050e3
	ldreq    r1, [r4, #0x8c]          ; 020C2564 8c109405
	mov      r2, #4                   ; 020C2568 0420a0e3
	ldreq    r0, [r1, #0x1d4]         ; 020C256C d4019105
	orreq    r0, r0, #0x800           ; 020C2570 020b8003
	streq    r0, [r1, #0x1d4]         ; 020C2574 d4018105
	ldr      r0, [pc, #0x41c]         ; 020C2578 1c049fe5
	mov      r1, #0x14                ; 020C257C 1410a0e3
	ldr      r0, [r0]                 ; 020C2580 000090e5
	bl       HeapAlloc                ; 020C2584 5098fdeb
	movs     r5, r0                   ; 020C2588 0050b0e1
	beq      .loc_020C2594            ; 020C258C 0000000a
	bl       AllocCountInc            ; 020C2590 e0defeeb
.loc_020C2594:
	ldr      r0, [r4, #0x8c]          ; 020C2594 8c0094e5
	str      r5, [r0, #0x220]         ; 020C2598 205280e5
.loc_020C259C:
	ldr      r0, [r4, #0x34]          ; 020C259C 340094e5
	mov      r3, #0                   ; 020C25A0 0030a0e3
	cmp      r0, #0x47                ; 020C25A4 470050e3
	ldreq    r1, [r4, #0x8c]          ; 020C25A8 8c109405
	mvn      r2, #0                   ; 020C25AC 0020e0e3
	ldreq    r0, [r1, #0x1d4]         ; 020C25B0 d4019105
	orreq    r0, r0, #0x100000        ; 020C25B4 01068003
	streq    r0, [r1, #0x1d4]         ; 020C25B8 d4018105
	ldr      r0, [r4, #0x8c]          ; 020C25BC 8c0094e5
	mov      r1, #0x12                ; 020C25C0 1210a0e3
	add      r0, r0, #0x200           ; 020C25C4 020c80e2
	strh     r1, [r0, #0x1c]          ; 020C25C8 bc11c0e1
	ldr      r1, [r4, #0x8c]          ; 020C25CC 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020C25D0 d40191e5
	tst      r0, #0x100000            ; 020C25D4 010610e3
	addne    r0, r1, #0x200           ; 020C25D8 020c8112
	movne    r1, #6                   ; 020C25DC 0610a013
	strhne   r1, [r0, #0x1c]          ; 020C25E0 bc11c011
.loc_020C25E4:
	ldr      r0, [r4, #0x8c]          ; 020C25E4 8c0094e5
	add      r1, r3, #1               ; 020C25E8 011083e2
	add      r0, r0, r3, lsl #1       ; 020C25EC 830080e0
	add      r0, r0, #0x100           ; 020C25F0 010c80e2
	strh     r2, [r0, #0xf0]          ; 020C25F4 b02fc0e1
	ldr      r0, [r4, #0x8c]          ; 020C25F8 8c0094e5
	lsl      r1, r1, #0x10            ; 020C25FC 0118a0e1
	add      r0, r0, r3, lsl #1       ; 020C2600 830080e0
	add      r0, r0, #0x200           ; 020C2604 020c80e2
	asr      r3, r1, #0x10            ; 020C2608 4138a0e1
	strh     r2, [r0]                 ; 020C260C b020c0e1
	cmp      r3, #8                   ; 020C2610 080053e3
	blt      .loc_020C25E4            ; 020C2614 f2ffffba
	mov      r5, #0                   ; 020C2618 0050a0e3
.loc_020C261C:
	add      r0, r4, r5, lsl #2       ; 020C261C 050184e0
	ldr      r1, [r0, #0x74]          ; 020C2620 741090e5
	cmp      r1, #0                   ; 020C2624 000051e3
	beq      .loc_020C2654            ; 020C2628 0900000a
	ldm      r1, {r0, r1}             ; 020C262C 030091e8
	bl       PartyFind                ; 020C2630 5dafffeb
	ldr      r1, [r4, #0x8c]          ; 020C2634 8c1094e5
	add      r1, r1, r0, lsl #1       ; 020C2638 801081e0
	add      r1, r1, #0x100           ; 020C263C 011c81e2
	strh     r5, [r1, #0xf0]          ; 020C2640 b05fc1e1
	ldr      r1, [r4, #0x8c]          ; 020C2644 8c1094e5
	add      r0, r1, r0, lsl #1       ; 020C2648 800081e0
	add      r0, r0, #0x200           ; 020C264C 020c80e2
	strh     r5, [r0]                 ; 020C2650 b050c0e1
.loc_020C2654:
	add      r0, r5, #1               ; 020C2654 010085e2
	lsl      r0, r0, #0x10            ; 020C2658 0008a0e1
	asr      r5, r0, #0x10            ; 020C265C 4058a0e1
	cmp      r5, #6                   ; 020C2660 060055e3
	blt      .loc_020C261C            ; 020C2664 ecffffba
	ldr      r1, [r4, #0x44]          ; 020C2668 441094e5
	ldr      r0, [r4, #0x8c]          ; 020C266C 8c0094e5
	ldrsh    r3, [r1]                 ; 020C2670 f030d1e1
	mov      r1, #0                   ; 020C2674 0010a0e3
.loc_020C2678:
	add      r2, r0, r1, lsl #1       ; 020C2678 812080e0
	add      r2, r2, #0x100           ; 020C267C 012c82e2
	ldrsh    r2, [r2, #0xf0]          ; 020C2680 f02fd2e1
	cmp      r3, r2                   ; 020C2684 020053e1
	bne      .loc_020C26C8            ; 020C2688 0e00001a
	ldr      r8, [pc, #0x30c]         ; 020C268C 0c839fe5
	lsr      r7, r1, #0x1f            ; 020C2690 a17fa0e1
	smull    r2, r3, r8, r1           ; 020C2694 9821c3e0
	add      r3, r7, r3, asr #1       ; 020C2698 c33087e0
	mov      r5, #5                   ; 020C269C 0550a0e3
	smull    r2, r3, r5, r3           ; 020C26A0 9523c3e0
	smull    r3, r5, r8, r1           ; 020C26A4 9831c5e0
	sub      r3, r1, r2               ; 020C26A8 023041e0
	add      r0, r0, #0x100           ; 020C26AC 010c80e2
	strh     r3, [r0, #0xe8]          ; 020C26B0 b83ec0e1
	ldr      r0, [r4, #0x8c]          ; 020C26B4 8c0094e5
	add      r5, r7, r5, asr #1       ; 020C26B8 c55087e0
	add      r0, r0, #0x100           ; 020C26BC 010c80e2
	strh     r5, [r0, #0xea]          ; 020C26C0 ba5ec0e1
	b        .loc_020C26DC            ; 020C26C4 040000ea
.loc_020C26C8:
	add      r1, r1, #1               ; 020C26C8 011081e2
	lsl      r1, r1, #0x10            ; 020C26CC 0118a0e1
	asr      r1, r1, #0x10            ; 020C26D0 4118a0e1
	cmp      r1, #8                   ; 020C26D4 080051e3
	blt      .loc_020C2678            ; 020C26D8 e6ffffba
.loc_020C26DC:
	mov      r7, #0                   ; 020C26DC 0070a0e3
	mov      r0, r7                   ; 020C26E0 0700a0e1
	bl       MenuSub_020CA404         ; 020C26E4 461f00eb
	mov      r5, #1                   ; 020C26E8 0150a0e3
	mov      r1, r0                   ; 020C26EC 0010a0e1
	mov      r0, r4                   ; 020C26F0 0400a0e1
	mov      r2, r5                   ; 020C26F4 0520a0e1
	bl       UiBackgroundLoad         ; 020C26F8 d41500eb
	mov      r0, r5                   ; 020C26FC 0500a0e1
	bl       MenuSub_020CA470         ; 020C2700 5a1f00eb
	sub      r5, r5, #2               ; 020C2704 025045e2
	str      r5, [sp]                 ; 020C2708 00508de5
	str      r5, [sp, #4]             ; 020C270C 04508de5
	ldr      r1, [r4, #0x20]          ; 020C2710 201094e5
	ldr      r2, [r4, #0x24]          ; 020C2714 242094e5
	ldr      r3, [r4, #0x28]          ; 020C2718 283094e5
	lsl      r1, r1, #0x10            ; 020C271C 0118a0e1
	lsl      r2, r2, #0x10            ; 020C2720 0228a0e1
	lsl      r3, r3, #0x10            ; 020C2724 0338a0e1
	asr      r1, r1, #0x10            ; 020C2728 4118a0e1
	asr      r2, r2, #0x10            ; 020C272C 4228a0e1
	asr      r3, r3, #0x10            ; 020C2730 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C2734 3cd6ffeb
	mov      r0, r7                   ; 020C2738 0700a0e1
	bl       ResourceRefAcquire       ; 020C273C 7a19ffeb
	mov      r0, r7                   ; 020C2740 0700a0e1
	bl       MenuSub_020CA460         ; 020C2744 451f00eb
	mov      r1, r0                   ; 020C2748 0010a0e1
	ldr      r0, [r4, #0x28]          ; 020C274C 280094e5
	lsl      r0, r0, #0x10            ; 020C2750 0008a0e1
	asr      r0, r0, #0x10            ; 020C2754 4008a0e1
	str      r0, [sp]                 ; 020C2758 00008de5
	ldr      r0, [r4, #0x8c]          ; 020C275C 8c0094e5
	ldr      r2, [r4, #0x20]          ; 020C2760 202094e5
	ldr      r3, [r4, #0x24]          ; 020C2764 243094e5
	lsl      r2, r2, #0x10            ; 020C2768 0228a0e1
	lsl      r3, r3, #0x10            ; 020C276C 0338a0e1
	ldr      r0, [r0]                 ; 020C2770 000090e5
	asr      r2, r2, #0x10            ; 020C2774 4228a0e1
	asr      r3, r3, #0x10            ; 020C2778 4338a0e1
	bl       CanvasCreateFromTemplate ; 020C277C e7d6ffeb
	ldr      r0, [r4, #0x8c]          ; 020C2780 8c0094e5
	ldr      r0, [r0]                 ; 020C2784 000090e5
	bl       CanvasClear              ; 020C2788 d01affeb
	mov      r0, r4                   ; 020C278C 0400a0e1
	mov      r1, r7                   ; 020C2790 0710a0e1
	bl       UiObjSlotsResetOrFree    ; 020C2794 ec1000eb
	mov      r0, #9                   ; 020C2798 0900a0e3
	bl       Thunk_020CA418           ; 020C279C 1d1f00eb
	mov      r1, r0                   ; 020C27A0 0010a0e1
	mov      r0, r4                   ; 020C27A4 0400a0e1
	mov      r2, #0x21                ; 020C27A8 2120a0e3
	bl       UiCreateObjects          ; 020C27AC 5b1100eb
.loc_020C27B0:
	add      r0, r7, #2               ; 020C27B0 020087e2
	bl       MenuSub_020CA484         ; 020C27B4 321f00eb
	str      r5, [sp]                 ; 020C27B8 00508de5
	ldr      r1, [r4, #0x20]          ; 020C27BC 201094e5
	ldr      r2, [r4, #0x2c]          ; 020C27C0 2c2094e5
	lsl      r1, r1, #0x10            ; 020C27C4 0118a0e1
	lsl      r2, r2, #0x10            ; 020C27C8 0228a0e1
	mov      r3, r5                   ; 020C27CC 0530a0e1
	asr      r1, r1, #0x10            ; 020C27D0 4118a0e1
	asr      r2, r2, #0x10            ; 020C27D4 4228a0e1
	bl       MenuSub_020B8DA8         ; 020C27D8 72d9ffeb
	add      r1, r7, #1               ; 020C27DC 011087e2
	ldr      r2, [r4, #0x8c]          ; 020C27E0 8c2094e5
	lsl      r1, r1, #0x10            ; 020C27E4 0118a0e1
	add      r2, r2, r7, lsl #2       ; 020C27E8 072182e0
	asr      r7, r1, #0x10            ; 020C27EC 4178a0e1
	str      r0, [r2, #0xf4]          ; 020C27F0 f40082e5
	cmp      r7, #0xc                 ; 020C27F4 0c0057e3
	blt      .loc_020C27B0            ; 020C27F8 ecffffba
	ldr      r0, [r4, #0x8c]          ; 020C27FC 8c0094e5
	mov      r8, #0                   ; 020C2800 0080a0e3
	add      r0, r0, #0x200           ; 020C2804 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020C2808 fc01d0e1
	cmp      r0, #0                   ; 020C280C 000050e3
	ble      .loc_020C2878            ; 020C2810 180000da
	mov      r5, #1                   ; 020C2814 0150a0e3
.loc_020C2818:
	mov      r7, r6                   ; 020C2818 0670a0e1
	cmp      r8, #6                   ; 020C281C 060058e3
	add      r0, r8, #2               ; 020C2820 020088e2
	movlt    r7, r5                   ; 020C2824 0570a0b1
	bl       MenuSub_020CA498         ; 020C2828 1a1f00eb
	ldr      r1, [r4, #0x20]          ; 020C282C 201094e5
	ldr      r2, [r4, #0x2c]          ; 020C2830 2c2094e5
	lsl      r1, r1, #0x10            ; 020C2834 0118a0e1
	lsl      r2, r2, #0x10            ; 020C2838 0228a0e1
	mov      r3, r7                   ; 020C283C 0730a0e1
	asr      r1, r1, #0x10            ; 020C2840 4118a0e1
	asr      r2, r2, #0x10            ; 020C2844 4228a0e1
	bl       MenuSub_020B8E74         ; 020C2848 89d9ffeb
	ldr      r1, [r4, #0x8c]          ; 020C284C 8c1094e5
	add      r2, r8, #1               ; 020C2850 012088e2
	add      r1, r1, r8, lsl #2       ; 020C2854 081181e0
	str      r0, [r1, #0x124]         ; 020C2858 240181e5
	ldr      r1, [r4, #0x8c]          ; 020C285C 8c1094e5
	lsl      r0, r2, #0x10            ; 020C2860 0208a0e1
	add      r1, r1, #0x200           ; 020C2864 021c81e2
	ldrsh    r1, [r1, #0x1c]          ; 020C2868 fc11d1e1
	asr      r8, r0, #0x10            ; 020C286C 4088a0e1
	cmp      r1, r0, asr #16          ; 020C2870 400851e1
	bgt      .loc_020C2818            ; 020C2874 e7ffffca
.loc_020C2878:
	mov      r0, r4                   ; 020C2878 0400a0e1
	mov      r1, #1                   ; 020C287C 0110a0e3
	bl       UiMsgSlotLoad            ; 020C2880 151600eb
	ldr      r0, [r4, #0x8c]          ; 020C2884 8c0094e5
	mov      r1, #8                   ; 020C2888 0810a0e3
	ldr      r0, [r0, #0x1d4]         ; 020C288C d40190e5
	mov      r7, #0                   ; 020C2890 0070a0e3
	tst      r0, #0x100               ; 020C2894 010c10e3
	movne    r7, r1                   ; 020C2898 0170a011
	movne    r1, #0xd                 ; 020C289C 0d10a013
	bne      .loc_020C28AC            ; 020C28A0 0100001a
	tst      r0, #0x100000            ; 020C28A4 010610e3
	movne    r1, #0x15                ; 020C28A8 1510a013
.loc_020C28AC:
	lsl      r0, r1, #1               ; 020C28AC 8100a0e1
	bl       Sub_020CA43C             ; 020C28B0 e11e00eb
	mov      r5, #1                   ; 020C28B4 0150a0e3
	mov      r2, r0                   ; 020C28B8 0020a0e1
	mov      r0, r4                   ; 020C28BC 0400a0e1
	mov      r1, r5                   ; 020C28C0 0510a0e1
	bl       UiMsgSlotGetString       ; 020C28C4 1e1600eb
	ldr      r2, [r4, #0x8c]          ; 020C28C8 8c2094e5
	mov      r1, #0                   ; 020C28CC 0010a0e3
	ldr      r6, [r2]                 ; 020C28D0 006092e5
	sub      r5, r5, #2               ; 020C28D4 025045e2
	str      r5, [sp]                 ; 020C28D8 00508de5
	str      r0, [sp, #4]             ; 020C28DC 04008de5
	mov      r0, r6                   ; 020C28E0 0600a0e1
	mov      r2, r7                   ; 020C28E4 0720a0e1
	mov      r3, r1                   ; 020C28E8 0130a0e1
	bl       CanvasDrawText           ; 020C28EC 621affeb
	mov      r0, r6                   ; 020C28F0 0600a0e1
	bl       CanvasUpload             ; 020C28F4 6a1affeb
	mov      r0, r4                   ; 020C28F8 0400a0e1
	bl       MenuSub_020C2E1C         ; 020C28FC 460100eb
	ldr      r1, [r4, #0x8c]          ; 020C2900 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020C2904 d40191e5
	tst      r0, #0x800               ; 020C2908 020b10e3
	add      r0, r1, #0x100           ; 020C290C 010c81e2
	bne      .loc_020C293C            ; 020C2910 0900001a
	ldrsh    r1, [r0, #0xea]          ; 020C2914 fa1ed0e1
	ldrsh    r2, [r0, #0xe8]          ; 020C2918 f82ed0e1
	mov      r0, r4                   ; 020C291C 0400a0e1
	add      r1, r1, r1, lsl #2       ; 020C2920 011181e0
	add      r1, r2, r1               ; 020C2924 011082e0
	lsl      r2, r1, #0x10            ; 020C2928 0128a0e1
	mov      r1, r5                   ; 020C292C 0510a0e1
	asr      r2, r2, #0x10            ; 020C2930 4228a0e1
	bl       MenuSub_020C3568         ; 020C2934 0b0300eb
	b        .loc_020C2954            ; 020C2938 050000ea
.loc_020C293C:
	ldrsh    r2, [r0, #0xea]          ; 020C293C fa2ed0e1
	mov      r0, r4                   ; 020C2940 0400a0e1
	rsb      r1, r2, #1               ; 020C2944 011062e2
	lsl      r1, r1, #0x10            ; 020C2948 0118a0e1
	asr      r1, r1, #0x10            ; 020C294C 4118a0e1
	bl       MenuSub_020C4DA4         ; 020C2950 130900eb
.loc_020C2954:
	ldr      r1, [r4, #0x8c]          ; 020C2954 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020C2958 d40191e5
	tst      r0, #0x100000            ; 020C295C 010610e3
	addeq    sp, sp, #0x14            ; 020C2960 14d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020C2964 f881bd08
	mov      r5, #2                   ; 020C2968 0250a0e3
	ldr      r0, [r1, #0x90]          ; 020C296C 900091e5
	mov      r1, r5                   ; 020C2970 0510a0e1
	bl       ObjFlagsSet              ; 020C2974 c209ffeb
	ldr      r0, [r4, #0x8c]          ; 020C2978 8c0094e5
	mov      r1, r5                   ; 020C297C 0510a0e1
	ldr      r0, [r0, #0xa8]          ; 020C2980 a80090e5
	bl       ObjFlagsClear            ; 020C2984 c809ffeb
	add      sp, sp, #0x14            ; 020C2988 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020C298C f881bde8
	; ptr to string "BTLEFF.BIN"
	.word    0x0215AAB8          ; 020C2990
	.word    0x0000C970          ; 020C2994
	; ptr to string "BTLEFFPK.PAK"
	.word    0x0215AAC4          ; 020C2998
	.word    0x02173614          ; 020C299C
	.word    0x66666667          ; 020C29A0


MenuPartyUpdate::
; General logic (not yet identified)
; arm at 0x020C29A4, 0x5C bytes
; calls: TaskGetCurrent, MenuSub_020C302C, MenuSub_020C5000, MenuSub_020C3E40, MenuSub_020C41F4, MenuSub_020C4C6C, MenuSub_020C3614
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020C29A4 10402de9
	bl       TaskGetCurrent           ; 020C29A8 e4d9feeb
	mov      r4, r0                   ; 020C29AC 0040a0e1
	ldr      r1, [r4, #0x8c]          ; 020C29B0 8c1094e5
	ldr      r1, [r1, #0x1d4]         ; 020C29B4 d41191e5
	tst      r1, #0x100               ; 020C29B8 010c11e3
	bne      .loc_020C29D8            ; 020C29BC 0500001a
	tst      r1, #0x100000            ; 020C29C0 010611e3
	bne      .loc_020C29D0            ; 020C29C4 0100001a
	bl       MenuSub_020C302C         ; 020C29C8 970100eb
	b        .loc_020C29F4            ; 020C29CC 080000ea
.loc_020C29D0:
	bl       MenuSub_020C5000         ; 020C29D0 8a0900eb
	b        .loc_020C29F4            ; 020C29D4 060000ea
.loc_020C29D8:
	tst      r1, #0x800               ; 020C29D8 020b11e3
	bne      .loc_020C29E8            ; 020C29DC 0100001a
	bl       MenuSub_020C3E40         ; 020C29E0 160500eb
	b        .loc_020C29EC            ; 020C29E4 000000ea
.loc_020C29E8:
	bl       MenuSub_020C41F4         ; 020C29E8 010600eb
.loc_020C29EC:
	mov      r0, r4                   ; 020C29EC 0400a0e1
	bl       MenuSub_020C4C6C         ; 020C29F0 9d0800eb
.loc_020C29F4:
	mov      r0, r4                   ; 020C29F4 0400a0e1
	bl       MenuSub_020C3614         ; 020C29F8 050300eb
	pop      {r4, pc}                 ; 020C29FC 1080bde8


MenuPartyEnd::
; Contains a loop
; arm at 0x020C2A00, 0xF4 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, MenuSub_020B8E68, MenuSub_020B8F48, BlendOff, PaletteAnimStop ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C2A00 38402de9
	bl       TaskGetCurrent           ; 020C2A04 cdd9feeb
	mov      r4, r0                   ; 020C2A08 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020C2A0C 8c0094e5
	ldr      r0, [r0]                 ; 020C2A10 000090e5
	bl       CanvasFree               ; 020C2A14 3bd6ffeb
	mov      r5, #0                   ; 020C2A18 0050a0e3
	mov      r0, r5                   ; 020C2A1C 0500a0e1
	bl       ResourceRefRelease       ; 020C2A20 df18ffeb
	mov      r0, r4                   ; 020C2A24 0400a0e1
	mov      r1, #1                   ; 020C2A28 0110a0e3
	bl       UiObjSlotsResetOrFree    ; 020C2A2C 461000eb
.loc_020C2A30:
	ldr      r0, [r4, #0x8c]          ; 020C2A30 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020C2A34 050180e0
	ldr      r0, [r0, #0xf4]          ; 020C2A38 f40090e5
	bl       MenuSub_020B8E68         ; 020C2A3C 09d9ffeb
	add      r0, r5, #1               ; 020C2A40 010085e2
	lsl      r0, r0, #0x10            ; 020C2A44 0008a0e1
	asr      r5, r0, #0x10            ; 020C2A48 4058a0e1
	cmp      r5, #0xc                 ; 020C2A4C 0c0055e3
	blt      .loc_020C2A30            ; 020C2A50 f6ffffba
	ldr      r2, [r4, #0x8c]          ; 020C2A54 8c2094e5
	mov      r5, #0                   ; 020C2A58 0050a0e3
	add      r0, r2, #0x200           ; 020C2A5C 020c82e2
	ldrsh    r0, [r0, #0x1c]          ; 020C2A60 fc01d0e1
	cmp      r0, #0                   ; 020C2A64 000050e3
	ble      .loc_020C2A98            ; 020C2A68 0a0000da
.loc_020C2A6C:
	add      r0, r2, r5, lsl #2       ; 020C2A6C 050182e0
	ldr      r0, [r0, #0x124]         ; 020C2A70 240190e5
	bl       MenuSub_020B8F48         ; 020C2A74 33d9ffeb
	ldr      r2, [r4, #0x8c]          ; 020C2A78 8c2094e5
	add      r0, r5, #1               ; 020C2A7C 010085e2
	add      r1, r2, #0x200           ; 020C2A80 021c82e2
	lsl      r0, r0, #0x10            ; 020C2A84 0008a0e1
	ldrsh    r1, [r1, #0x1c]          ; 020C2A88 fc11d1e1
	asr      r5, r0, #0x10            ; 020C2A8C 4058a0e1
	cmp      r1, r0, asr #16          ; 020C2A90 400851e1
	bgt      .loc_020C2A6C            ; 020C2A94 f4ffffca
.loc_020C2A98:
	ldr      r0, [r4, #0x20]          ; 020C2A98 200094e5
	bl       BlendOff                 ; 020C2A9C 2af5feeb
	ldr      r0, [r4, #0x8c]          ; 020C2AA0 8c0094e5
	ldr      r0, [r0, #0x184]         ; 020C2AA4 840190e5
	cmp      r0, #0                   ; 020C2AA8 000050e3
	beq      .loc_020C2AC0            ; 020C2AAC 0300000a
	bl       PaletteAnimStop          ; 020C2AB0 4221ffeb
	ldr      r0, [r4, #0x8c]          ; 020C2AB4 8c0094e5
	mov      r1, #0                   ; 020C2AB8 0010a0e3
	str      r1, [r0, #0x184]         ; 020C2ABC 841180e5
.loc_020C2AC0:
	mov      r5, #1                   ; 020C2AC0 0150a0e3
	mov      r0, r4                   ; 020C2AC4 0400a0e1
	mov      r1, r5                   ; 020C2AC8 0510a0e1
	bl       UiBackgroundFree         ; 020C2ACC 0a1500eb
	mov      r0, r4                   ; 020C2AD0 0400a0e1
	mov      r1, r5                   ; 020C2AD4 0510a0e1
	bl       UiMsgSlotFree            ; 020C2AD8 931500eb
	ldr      r0, [r4, #0x8c]          ; 020C2ADC 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020C2AE0 d40190e5
	tst      r0, #0x100               ; 020C2AE4 010c10e3
	popeq    {r3, r4, r5, pc}         ; 020C2AE8 3880bd08
	bl       MenuSub_0208ECA8         ; 020C2AEC 6d30ffeb
	pop      {r3, r4, r5, pc}         ; 020C2AF0 3880bde8


MenuSub_020C2AF4::
; Contains a loop
; arm at 0x020C2AF4, 0x328 bytes
; calls: ObjFlagsSet, Sub_020B8E2C, Sub_020CA428, ObjSetPosition, ObjDestroy, SpeciesGetInfo, Thunk_020CA418, ObjCreateFromTemplate ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C2AF4 f84f2de9
	sub      sp, sp, #0x30            ; 020C2AF8 30d04de2
	movs     sb, r1                   ; 020C2AFC 0190b0e1
	mov      sl, r0                   ; 020C2B00 00a0a0e1
	mov      r8, r2                   ; 020C2B04 0280a0e1
	mov      r7, r3                   ; 020C2B08 0370a0e1
	bne      .loc_020C2B9C            ; 020C2B0C 2200001a
	ldr      r1, [sl, #0x8c]          ; 020C2B10 8c109ae5
	add      r0, r8, #0x14            ; 020C2B14 140088e2
	add      r0, r1, r0, lsl #2       ; 020C2B18 000181e0
	mov      r4, #2                   ; 020C2B1C 0240a0e3
	ldr      r0, [r0, #0x28]          ; 020C2B20 280090e5
	mov      r1, r4                   ; 020C2B24 0410a0e1
	bl       ObjFlagsSet              ; 020C2B28 5509ffeb
	ldr      r1, [sl, #0x8c]          ; 020C2B2C 8c109ae5
	add      r0, r8, #6               ; 020C2B30 060088e2
	add      r0, r1, r0, lsl #2       ; 020C2B34 000181e0
	ldr      r0, [r0, #0x28]          ; 020C2B38 280090e5
	mov      r1, r4                   ; 020C2B3C 0410a0e1
	bl       ObjFlagsSet              ; 020C2B40 4f09ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2B44 8c009ae5
	mov      r1, r4                   ; 020C2B48 0410a0e1
	add      r0, r0, r8, lsl #2       ; 020C2B4C 080180e0
	ldr      r0, [r0, #0x28]          ; 020C2B50 280090e5
	bl       ObjFlagsSet              ; 020C2B54 4a09ffeb
	mov      r4, #0                   ; 020C2B58 0040a0e3
	ldr      r0, [sl, #0x8c]          ; 020C2B5C 8c009ae5
	lsl      r5, r8, #1               ; 020C2B60 8850a0e1
	add      r0, r0, r5, lsl #2       ; 020C2B64 050180e0
	ldr      r0, [r0, #0xf4]          ; 020C2B68 f40090e5
	mov      r1, r4                   ; 020C2B6C 0410a0e1
	mov      r2, r4                   ; 020C2B70 0420a0e1
	bl       Sub_020B8E2C             ; 020C2B74 acd8ffeb
	ldr      r1, [sl, #0x8c]          ; 020C2B78 8c109ae5
	add      r0, r5, #1               ; 020C2B7C 010085e2
	add      r0, r1, r0, lsl #2       ; 020C2B80 000181e0
	ldr      r0, [r0, #0xf4]          ; 020C2B84 f40090e5
	mov      r1, r4                   ; 020C2B88 0410a0e1
	mov      r2, r4                   ; 020C2B8C 0420a0e1
	bl       Sub_020B8E2C             ; 020C2B90 a5d8ffeb
	add      sp, sp, #0x30            ; 020C2B94 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C2B98 f88fbde8
.loc_020C2B9C:
	mov      r4, #0                   ; 020C2B9C 0040a0e3
	add      fp, sp, #0x1a            ; 020C2BA0 1ab08de2
.loc_020C2BA4:
	add      r0, r4, #8               ; 020C2BA4 080084e2
	lsl      r5, r0, #1               ; 020C2BA8 8050a0e1
	mov      r0, r5                   ; 020C2BAC 0500a0e1
	lsl      r6, r4, #1               ; 020C2BB0 8460a0e1
	bl       Sub_020CA428             ; 020C2BB4 1b1e00eb
	lsl      r1, r6, #1               ; 020C2BB8 8610a0e1
	strh     r0, [fp, r1]             ; 020C2BBC b1008be1
	add      r0, r5, #1               ; 020C2BC0 010085e2
	bl       Sub_020CA428             ; 020C2BC4 171e00eb
	add      r1, r4, #1               ; 020C2BC8 011084e2
	lsl      r1, r1, #0x10            ; 020C2BCC 0118a0e1
	add      r2, fp, r6, lsl #1       ; 020C2BD0 86208be0
	asr      r4, r1, #0x10            ; 020C2BD4 4148a0e1
	strh     r0, [r2, #2]             ; 020C2BD8 b200c2e1
	cmp      r4, #5                   ; 020C2BDC 050054e3
	blt      .loc_020C2BA4            ; 020C2BE0 efffffba
	ldr      r2, [sl, #0x8c]          ; 020C2BE4 8c209ae5
	add      r0, r8, #0x14            ; 020C2BE8 140088e2
	ldrsh    r1, [sp, #0x1a]          ; 020C2BEC fa11dde1
	add      r0, r2, r0, lsl #2       ; 020C2BF0 000182e0
	ldrsh    r4, [sp, #0x58]          ; 020C2BF4 f845dde1
	ldrsh    r2, [sp, #0x1c]          ; 020C2BF8 fc21dde1
	ldr      r0, [r0, #0x28]          ; 020C2BFC 280090e5
	add      r1, r7, r1               ; 020C2C00 011087e0
	add      r2, r4, r2               ; 020C2C04 022084e0
	bl       ObjSetPosition           ; 020C2C08 9508ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2C0C 8c009ae5
	add      r0, r0, r8, lsl #2       ; 020C2C10 080180e0
	ldr      r0, [r0, #0x28]          ; 020C2C14 280090e5
	bl       ObjDestroy               ; 020C2C18 6108ffeb
	ldrsh    r0, [sb, #0xc]           ; 020C2C1C fc00d9e1
	bl       SpeciesGetInfo           ; 020C2C20 eca6ffeb
	mov      r5, r0                   ; 020C2C24 0050a0e1
	ldr      r0, [r5, #4]             ; 020C2C28 040095e5
	ldrsh    r6, [r0, #4]             ; 020C2C2C f460d0e1
	cmn      r6, #1                   ; 020C2C30 010076e3
	beq      .loc_020C2C6C            ; 020C2C34 0c00000a
	add      r0, r8, #9               ; 020C2C38 090088e2
	bl       Thunk_020CA418           ; 020C2C3C f51d00eb
	ldr      r1, [sl, #0x20]          ; 020C2C40 20109ae5
	ldr      r2, [sl, #0x2c]          ; 020C2C44 2c209ae5
	lsl      r1, r1, #0x10            ; 020C2C48 0118a0e1
	lsl      r2, r2, #0x10            ; 020C2C4C 0228a0e1
	mov      r3, r6                   ; 020C2C50 0630a0e1
	asr      r1, r1, #0x10            ; 020C2C54 4118a0e1
	asr      r2, r2, #0x10            ; 020C2C58 4228a0e1
	bl       ObjCreateFromTemplate    ; 020C2C5C 02d5ffeb
	ldr      r1, [sl, #0x8c]          ; 020C2C60 8c109ae5
	add      r1, r1, r8, lsl #2       ; 020C2C64 081181e0
	str      r0, [r1, #0x28]          ; 020C2C68 280081e5
.loc_020C2C6C:
	ldr      r0, [sl, #0x8c]          ; 020C2C6C 8c009ae5
	ldrsh    r1, [sp, #0x1e]          ; 020C2C70 fe11dde1
	ldrsh    r2, [sp, #0x20]          ; 020C2C74 f022dde1
	add      r0, r0, r8, lsl #2       ; 020C2C78 080180e0
	ldr      r0, [r0, #0x28]          ; 020C2C7C 280090e5
	add      r1, r7, r1               ; 020C2C80 011087e0
	add      r2, r4, r2               ; 020C2C84 022084e0
	bl       ObjSetPosition           ; 020C2C88 7508ffeb
	ldr      r0, [r5]                 ; 020C2C8C 000095e5
	add      r2, sp, #0               ; 020C2C90 00208de2
	ldrsb    r1, [r0, #3]             ; 020C2C94 d310d0e1
	mov      r0, #0                   ; 020C2C98 0000a0e3
	bl       Sub_020C6E30             ; 020C2C9C 631000eb
	ldr      r0, [sl, #0x8c]          ; 020C2CA0 8c009ae5
	add      r5, r8, #6               ; 020C2CA4 065088e2
	add      r0, r0, r5, lsl #2       ; 020C2CA8 050180e0
	ldrsh    r1, [sp]                 ; 020C2CAC f010dde1
	ldr      r0, [r0, #0x28]          ; 020C2CB0 280090e5
	bl       ObjSetAnim               ; 020C2CB4 9108ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2CB8 8c009ae5
	ldrsh    r1, [sp, #0x22]          ; 020C2CBC f212dde1
	ldrsh    r2, [sp, #0x24]          ; 020C2CC0 f422dde1
	add      r0, r0, r5, lsl #2       ; 020C2CC4 050180e0
	ldr      r0, [r0, #0x28]          ; 020C2CC8 280090e5
	add      r1, r7, r1               ; 020C2CCC 011087e0
	add      r2, r4, r2               ; 020C2CD0 022084e0
	bl       ObjSetPosition           ; 020C2CD4 6208ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2CD8 8c009ae5
	lsl      r5, r8, #1               ; 020C2CDC 8850a0e1
	add      r0, r0, r5, lsl #2       ; 020C2CE0 050180e0
	ldrsh    r1, [sb, #0x28]          ; 020C2CE4 f812d9e1
	ldrsh    r2, [sb, #0x2a]          ; 020C2CE8 fa22d9e1
	ldr      r0, [r0, #0xf4]          ; 020C2CEC f40090e5
	bl       Sub_020B8E2C             ; 020C2CF0 4dd8ffeb
	ldrsh    r1, [sp, #0x26]          ; 020C2CF4 f612dde1
	ldrsh    r2, [sp, #0x28]          ; 020C2CF8 f822dde1
	ldr      r0, [sl, #0x8c]          ; 020C2CFC 8c009ae5
	add      r1, r7, r1               ; 020C2D00 011087e0
	add      r0, r0, r5, lsl #2       ; 020C2D04 050180e0
	add      r2, r4, r2               ; 020C2D08 022084e0
	lsl      r1, r1, #0x10            ; 020C2D0C 0118a0e1
	lsl      r2, r2, #0x10            ; 020C2D10 0228a0e1
	ldr      r0, [r0, #0xf4]          ; 020C2D14 f40090e5
	asr      r1, r1, #0x10            ; 020C2D18 4118a0e1
	asr      r2, r2, #0x10            ; 020C2D1C 4228a0e1
	bl       Thunk_020B8E5C           ; 020C2D20 4dd8ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2D24 8c009ae5
	add      r5, r5, #1               ; 020C2D28 015085e2
	add      r0, r0, r5, lsl #2       ; 020C2D2C 050180e0
	ldrsh    r1, [sb, #0x2c]          ; 020C2D30 fc12d9e1
	ldrsh    r2, [sb, #0x2e]          ; 020C2D34 fe22d9e1
	ldr      r0, [r0, #0xf4]          ; 020C2D38 f40090e5
	bl       Sub_020B8E2C             ; 020C2D3C 3ad8ffeb
	ldrsh    r1, [sp, #0x2a]          ; 020C2D40 fa12dde1
	ldrsh    r2, [sp, #0x2c]          ; 020C2D44 fc22dde1
	ldr      r0, [sl, #0x8c]          ; 020C2D48 8c009ae5
	add      r1, r7, r1               ; 020C2D4C 011087e0
	add      r0, r0, r5, lsl #2       ; 020C2D50 050180e0
	add      r2, r4, r2               ; 020C2D54 022084e0
	lsl      r1, r1, #0x10            ; 020C2D58 0118a0e1
	lsl      r2, r2, #0x10            ; 020C2D5C 0228a0e1
	ldr      r0, [r0, #0xf4]          ; 020C2D60 f40090e5
	asr      r1, r1, #0x10            ; 020C2D64 4118a0e1
	asr      r2, r2, #0x10            ; 020C2D68 4228a0e1
	bl       Thunk_020B8E5C           ; 020C2D6C 3ad8ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2D70 8c009ae5
	ldrsb    r1, [sb, #0x3c]          ; 020C2D74 dc13d9e1
	add      r0, r0, r8, lsl #2       ; 020C2D78 080180e0
	ldr      r0, [r0, #0x124]         ; 020C2D7C 240190e5
	bl       Sub_020B8EF8             ; 020C2D80 5cd8ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2D84 8c009ae5
	sub      r1, r7, #6               ; 020C2D88 061047e2
	add      r0, r0, r8, lsl #2       ; 020C2D8C 080180e0
	ldr      r0, [r0, #0x124]         ; 020C2D90 240190e5
	add      r2, r4, #0x28            ; 020C2D94 282084e2
	bl       Thunk_020B8F54           ; 020C2D98 6dd8ffeb
	ldr      r1, [sl, #0x8c]          ; 020C2D9C 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020C2DA0 d40191e5
	tst      r0, #0x100               ; 020C2DA4 010c10e3
	addeq    sp, sp, #0x30            ; 020C2DA8 30d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C2DAC f88fbd08
	add      r5, r8, #6               ; 020C2DB0 065088e2
	add      r0, r1, r5, lsl #2       ; 020C2DB4 050181e0
	ldrsh    r1, [sb, #0x28]          ; 020C2DB8 f812d9e1
	ldrsh    r2, [sb, #0x2a]          ; 020C2DBC fa22d9e1
	ldr      r0, [r0, #0x124]         ; 020C2DC0 240190e5
	bl       Sub_020B8F10             ; 020C2DC4 51d8ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2DC8 8c009ae5
	add      r1, r7, #0xc             ; 020C2DCC 0c1087e2
	add      r0, r0, r5, lsl #2       ; 020C2DD0 050180e0
	ldr      r0, [r0, #0x124]         ; 020C2DD4 240190e5
	add      r2, r4, #0x34            ; 020C2DD8 342084e2
	bl       Thunk_020B8F54           ; 020C2DDC 5cd8ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2DE0 8c009ae5
	add      r5, r8, #0xc             ; 020C2DE4 0c5088e2
	add      r0, r0, r5, lsl #2       ; 020C2DE8 050180e0
	ldrsh    r1, [sb, #0x2c]          ; 020C2DEC fc12d9e1
	ldrsh    r2, [sb, #0x2e]          ; 020C2DF0 fe22d9e1
	ldr      r0, [r0, #0x124]         ; 020C2DF4 240190e5
	bl       Sub_020B8F10             ; 020C2DF8 44d8ffeb
	ldr      r0, [sl, #0x8c]          ; 020C2DFC 8c009ae5
	add      r1, r7, #0xc             ; 020C2E00 0c1087e2
	add      r0, r0, r5, lsl #2       ; 020C2E04 050180e0
	ldr      r0, [r0, #0x124]         ; 020C2E08 240190e5
	add      r2, r4, #0x3e            ; 020C2E0C 3e2084e2
	bl       Thunk_020B8F54           ; 020C2E10 4fd8ffeb
	add      sp, sp, #0x30            ; 020C2E14 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C2E18 f88fbde8


MenuSub_020C2E1C::
; Contains a loop
; arm at 0x020C2E1C, 0x124 bytes
; calls: UiGetParty, ObjFlagsClear, ObjFlagsSet, Sub_020CA428, MenuSub_020C2AF4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C2E1C f04f2de9
	sub      sp, sp, #0x1c            ; 020C2E20 1cd04de2
	mov      sl, r0                   ; 020C2E24 00a0a0e1
	add      r0, sp, #4               ; 020C2E28 04008de2
	bl       UiGetParty               ; 020C2E2C 4d1500eb
	mov      r7, #0                   ; 020C2E30 0070a0e3
	mov      sb, r7                   ; 020C2E34 0790a0e1
	mov      fp, #2                   ; 020C2E38 02b0a0e3
	mvn      r4, #0                   ; 020C2E3C 0040e0e3
.loc_020C2E40:
	ldr      r0, [sl, #0x8c]          ; 020C2E40 8c009ae5
	mov      r1, fp                   ; 020C2E44 0b10a0e1
	add      r0, r0, sb, lsl #2       ; 020C2E48 090180e0
	ldr      r0, [r0, #0x58]          ; 020C2E4C 580090e5
	bl       ObjFlagsClear            ; 020C2E50 9508ffeb
	ldr      r1, [sl, #0x8c]          ; 020C2E54 8c109ae5
	add      r0, r1, sb, lsl #1       ; 020C2E58 890081e0
	add      r0, r0, #0x100           ; 020C2E5C 010c80e2
	ldrsh    r5, [r0, #0xf0]          ; 020C2E60 f05fd0e1
	cmp      r5, r4                   ; 020C2E64 040055e1
	beq      .loc_020C2EE4            ; 020C2E68 1d00000a
	add      r0, r1, sb, lsl #2       ; 020C2E6C 090181e0
	ldr      r0, [r0, #0x58]          ; 020C2E70 580090e5
	mov      r1, fp                   ; 020C2E74 0b10a0e1
	bl       ObjFlagsSet              ; 020C2E78 8108ffeb
	add      r0, sp, #4               ; 020C2E7C 04008de2
	ldr      r5, [r0, r5, lsl #2]     ; 020C2E80 055190e7
	mov      r6, #0                   ; 020C2E84 0060a0e3
	mov      r0, r6                   ; 020C2E88 0600a0e1
	cmp      r5, #0                   ; 020C2E8C 000055e3
	beq      .loc_020C2EAC            ; 020C2E90 0500000a
	lsl      r8, sb, #1               ; 020C2E94 8980a0e1
	mov      r0, r8                   ; 020C2E98 0800a0e1
	bl       Sub_020CA428             ; 020C2E9C 611d00eb
	mov      r6, r0                   ; 020C2EA0 0060a0e1
	add      r0, r8, #1               ; 020C2EA4 010088e2
	bl       Sub_020CA428             ; 020C2EA8 5e1d00eb
.loc_020C2EAC:
	ldr      r2, [sl, #0x8c]          ; 020C2EAC 8c209ae5
	mov      r1, r5                   ; 020C2EB0 0510a0e1
	add      r2, r2, sb, lsl #1       ; 020C2EB4 892082e0
	add      r2, r2, #0x200           ; 020C2EB8 022c82e2
	ldrsh    r5, [r2]                 ; 020C2EBC f050d2e1
	mov      r3, r6                   ; 020C2EC0 0630a0e1
	str      r0, [sp]                 ; 020C2EC4 00008de5
	mov      r0, sl                   ; 020C2EC8 0a00a0e1
	mov      r2, r5                   ; 020C2ECC 0520a0e1
	bl       MenuSub_020C2AF4         ; 020C2ED0 07ffffeb
	mov      r0, #1                   ; 020C2ED4 0100a0e3
	lsl      r0, r0, r5               ; 020C2ED8 1005a0e1
	lsl      r0, r0, #0x10            ; 020C2EDC 0008a0e1
	orr      r7, r7, r0, asr #16      ; 020C2EE0 407887e1
.loc_020C2EE4:
	add      r0, sb, #1               ; 020C2EE4 010089e2
	lsl      r0, r0, #0x10            ; 020C2EE8 0008a0e1
	asr      sb, r0, #0x10            ; 020C2EEC 4098a0e1
	cmp      sb, #8                   ; 020C2EF0 080059e3
	blt      .loc_020C2E40            ; 020C2EF4 d1ffffba
	mov      r6, #0                   ; 020C2EF8 0060a0e3
	mov      r4, r6                   ; 020C2EFC 0640a0e1
	mov      r5, #1                   ; 020C2F00 0150a0e3
.loc_020C2F04:
	tst      r7, r5, lsl r6           ; 020C2F04 150617e1
	bne      .loc_020C2F24            ; 020C2F08 0500001a
	mov      r0, sl                   ; 020C2F0C 0a00a0e1
	mov      r1, r4                   ; 020C2F10 0410a0e1
	mov      r2, r6                   ; 020C2F14 0620a0e1
	mov      r3, r4                   ; 020C2F18 0430a0e1
	str      r4, [sp]                 ; 020C2F1C 00408de5
	bl       MenuSub_020C2AF4         ; 020C2F20 f3feffeb
.loc_020C2F24:
	add      r0, r6, #1               ; 020C2F24 010086e2
	lsl      r0, r0, #0x10            ; 020C2F28 0008a0e1
	asr      r6, r0, #0x10            ; 020C2F2C 4068a0e1
	cmp      r6, #6                   ; 020C2F30 060056e3
	blt      .loc_020C2F04            ; 020C2F34 f2ffffba
	add      sp, sp, #0x1c            ; 020C2F38 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C2F3C f08fbde8


MenuSub_020C2F40::
; Contains a loop
; arm at 0x020C2F40, 0xEC bytes
; calls: UiGetParty, Sub_020CA43C, UiMsgSlotGetString, Sub_020C651C, UiObjSetFlag2ByHandle
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020C2F40 f8412de9
	sub      sp, sp, #0x34            ; 020C2F44 34d04de2
	add      r4, sp, #0xc             ; 020C2F48 0c408de2
	mov      r6, r0                   ; 020C2F4C 0060a0e1
	mov      r0, r4                   ; 020C2F50 0400a0e1
	bl       UiGetParty               ; 020C2F54 031500eb
	ldr      r3, [r6, #0x8c]          ; 020C2F58 8c3096e5
	add      r0, r3, #0x100           ; 020C2F5C 010c83e2
	ldrsh    r1, [r0, #0xea]          ; 020C2F60 fa1ed0e1
	ldrsh    r2, [r0, #0xe8]          ; 020C2F64 f82ed0e1
	add      r0, r1, r1, lsl #2       ; 020C2F68 010181e0
	add      r0, r2, r0               ; 020C2F6C 000082e0
	add      r0, r3, r0, lsl #1       ; 020C2F70 800083e0
	add      r0, r0, #0x100           ; 020C2F74 010c80e2
	ldrsh    r0, [r0, #0xf0]          ; 020C2F78 f00fd0e1
	cmn      r0, #1                   ; 020C2F7C 010070e3
	addeq    sp, sp, #0x34            ; 020C2F80 34d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020C2F84 f881bd08
	ldr      r5, [r4, r0, lsl #2]     ; 020C2F88 005194e7
	mov      r4, #0                   ; 020C2F8C 0040a0e3
	mov      r8, #1                   ; 020C2F90 0180a0e3
	add      r7, sp, #0x24            ; 020C2F94 24708de2
.loc_020C2F98:
	add      r0, r4, #9               ; 020C2F98 090084e2
	lsl      r0, r0, #1               ; 020C2F9C 8000a0e1
	bl       Sub_020CA43C             ; 020C2FA0 251d00eb
	mov      r2, r0                   ; 020C2FA4 0020a0e1
	mov      r0, r6                   ; 020C2FA8 0600a0e1
	mov      r1, r8                   ; 020C2FAC 0810a0e1
	bl       UiMsgSlotGetString       ; 020C2FB0 631400eb
	add      r1, r4, #1               ; 020C2FB4 011084e2
	lsl      r1, r1, #0x10            ; 020C2FB8 0118a0e1
	str      r0, [r7, r4, lsl #2]     ; 020C2FBC 040187e7
	asr      r4, r1, #0x10            ; 020C2FC0 4148a0e1
	cmp      r4, #4                   ; 020C2FC4 040054e3
	blt      .loc_020C2F98            ; 020C2FC8 f2ffffba
	add      r0, r5, #0xe             ; 020C2FCC 0e0085e2
	str      r0, [sp, #0x24]          ; 020C2FD0 24008de5
	mov      r0, #0x10000             ; 020C2FD4 0108a0e3
	str      r0, [sp]                 ; 020C2FD8 00008de5
	mov      r4, #0                   ; 020C2FDC 0040a0e3
	str      r4, [sp, #4]             ; 020C2FE0 04408de5
	ldr      r0, [r6, #0x8c]          ; 020C2FE4 8c0096e5
	add      r3, sp, #0x28            ; 020C2FE8 28308de2
	ldr      r1, [r0, #0x90]          ; 020C2FEC 901090e5
	mov      r0, r6                   ; 020C2FF0 0600a0e1
	str      r1, [sp, #8]             ; 020C2FF4 08108de5
	ldr      r2, [sp, #0x24]          ; 020C2FF8 24209de5
	mov      r1, #3                   ; 020C2FFC 0310a0e3
	bl       Sub_020C651C             ; 020C3000 450d00eb
	ldr      r2, [r6, #0x8c]          ; 020C3004 8c2096e5
	mov      r0, r4                   ; 020C3008 0400a0e1
	ldr      r1, [r2, #0x1d4]         ; 020C300C d41192e5
	orr      r1, r1, #1               ; 020C3010 011081e3
	str      r1, [r2, #0x1d4]         ; 020C3014 d41182e5
	ldr      r1, [r6, #0x8c]          ; 020C3018 8c1096e5
	ldr      r1, [r1, #0x90]          ; 020C301C 901091e5
	bl       UiObjSetFlag2ByHandle    ; 020C3020 8e0d00eb
	add      sp, sp, #0x34            ; 020C3024 34d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020C3028 f881bde8

