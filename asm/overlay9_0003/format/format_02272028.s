; format/format_02272028.s  0x02272028-0x02273F78  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


NetStepBattleResult::
; References strings: "btl result step=%d"
; arm at 0x02272028, 0x7C0 bytes, class: format
; calls: Sub_02266F0C, Sub_02266F44, NetSub_022727E8, Sub_02266F80, Sub_02266FA8, Sub_02266FFC, Sub_02267038, Sub_02267054 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02272028 f8432de9
	sub      sp, sp, #0x58            ; 0227202C 58d04de2
	ldr      sb, [pc, #0x788]         ; 02272030 88979fe5
	mov      r8, #1                   ; 02272034 0180a0e3
	mov      r7, #0                   ; 02272038 0070a0e3
	bl       TaskGetCurrent           ; 0227203C 3f1cf8eb
	mov      r4, r0                   ; 02272040 0040a0e1
	mov      r5, #0x13                ; 02272044 1350a0e3
	ldr      r3, [r4, #0x1c]          ; 02272048 1c3094e5
	; string "btl result step=%d"
	ldr      r2, [pc, #0x770]         ; 0227204C 70279fe5
	mov      r1, r5                   ; 02272050 0510a0e1
	mov      r0, r7                   ; 02272054 0700a0e1
	bl       Thunk_0207B40C           ; 02272058 eb24f8eb
	ldr      r1, [r4, #0x50]          ; 0227205C 501094e5
	sub      r0, r5, #0x14            ; 02272060 140045e2
	cmp      r1, r0                   ; 02272064 000051e1
	beq      .loc_02272088            ; 02272068 0600000a
	bl       Sub_02266F0C             ; 0227206C a6d3ffeb
	cmp      r0, #0                   ; 02272070 000050e3
	bne      .loc_02272088            ; 02272074 0300001a
	ldr      r0, [r4, #0x50]          ; 02272078 500094e5
	bl       Sub_02266F44             ; 0227207C b0d3ffeb
	sub      r0, r5, #0x14            ; 02272080 140045e2
	str      r0, [r4, #0x50]          ; 02272084 500084e5
.loc_02272088:
	ldr      r0, [r4, #0x1c]          ; 02272088 1c0094e5
	ldr      r6, [pc, #0x734]         ; 0227208C 34679fe5
	cmp      r0, r6                   ; 02272090 060050e1
	bgt      .loc_0227213C            ; 02272094 280000ca
	bge      .loc_022724DC            ; 02272098 0f0100aa
	ldr      r5, [pc, #0x728]         ; 0227209C 28579fe5
	cmp      r0, r5                   ; 022720A0 050050e1
	bgt      .loc_022720F0            ; 022720A4 110000ca
	bge      .loc_022722F8            ; 022720A8 920000aa
	cmp      r0, #0x3e8               ; 022720AC fa0f50e3
	bgt      .loc_022720C8            ; 022720B0 040000ca
	bge      .loc_02272244            ; 022720B4 620000aa
	cmp      r0, #0                   ; 022720B8 000050e3
	beq      .loc_02272204            ; 022720BC 5000000a
	add      sp, sp, #0x58            ; 022720C0 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022720C4 f883bde8
.loc_022720C8:
	sub      r1, r6, #0xfa0           ; 022720C8 fa1e46e2
	cmp      r0, r1                   ; 022720CC 010050e1
	bgt      .loc_022720E0            ; 022720D0 020000ca
	beq      .loc_02272260            ; 022720D4 6100000a
	add      sp, sp, #0x58            ; 022720D8 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022720DC f883bde8
.loc_022720E0:
	cmp      r0, #0x4b0               ; 022720E0 4b0e50e3
	beq      .loc_022722A0            ; 022720E4 6d00000a
	add      sp, sp, #0x58            ; 022720E8 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022720EC f883bde8
.loc_022720F0:
	sub      r1, r6, #0x3e8           ; 022720F0 fa1f46e2
	cmp      r0, r1                   ; 022720F4 010050e1
	bgt      .loc_02272110            ; 022720F8 040000ca
	bge      .loc_02272450            ; 022720FC d30000aa
	cmp      r0, #0xfa0               ; 02272100 fa0e50e3
	beq      .loc_022723A0            ; 02272104 a500000a
	add      sp, sp, #0x58            ; 02272108 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227210C f883bde8
.loc_02272110:
	ldr      r1, [pc, #0x6b8]         ; 02272110 b8169fe5
	cmp      r0, r1                   ; 02272114 010050e1
	bgt      .loc_02272128            ; 02272118 020000ca
	beq      .loc_022724A4            ; 0227211C e000000a
	add      sp, sp, #0x58            ; 02272120 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272124 f883bde8
.loc_02272128:
	add      r1, r5, #0x7d0           ; 02272128 7d1e85e2
	cmp      r0, r1                   ; 0227212C 010050e1
	beq      .loc_022724C0            ; 02272130 e200000a
	add      sp, sp, #0x58            ; 02272134 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272138 f883bde8
.loc_0227213C:
	ldr      r5, [pc, #0x690]         ; 0227213C 90569fe5
	cmp      r0, r5                   ; 02272140 050050e1
	bgt      .loc_0227219C            ; 02272144 140000ca
	bge      .loc_02272624            ; 02272148 350100aa
	sub      r1, r5, #0x384           ; 0227214C e11f45e2
	cmp      r0, r1                   ; 02272150 010050e1
	bgt      .loc_02272170            ; 02272154 050000ca
	bge      .loc_0227255C            ; 02272158 ff0000aa
	sub      r1, r5, #0x3e8           ; 0227215C fa1f45e2
	cmp      r0, r1                   ; 02272160 010050e1
	beq      .loc_0227252C            ; 02272164 f000000a
	add      sp, sp, #0x58            ; 02272168 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227216C f883bde8
.loc_02272170:
	sub      r1, r5, #0xc8            ; 02272170 c81045e2
	cmp      r0, r1                   ; 02272174 010050e1
	bgt      .loc_02272188            ; 02272178 020000ca
	beq      .loc_02272590            ; 0227217C 0301000a
	add      sp, sp, #0x58            ; 02272180 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272184 f883bde8
.loc_02272188:
	sub      r1, r5, #0x64            ; 02272188 641045e2
	cmp      r0, r1                   ; 0227218C 010050e1
	beq      .loc_022725DC            ; 02272190 1101000a
	add      sp, sp, #0x58            ; 02272194 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272198 f883bde8
.loc_0227219C:
	add      r1, r5, #0x384           ; 0227219C e11f85e2
	cmp      r0, r1                   ; 022721A0 010050e1
	bgt      .loc_022721D8            ; 022721A4 0b0000ca
	bge      .loc_02272704            ; 022721A8 550100aa
	add      r1, r5, #0x64            ; 022721AC 641085e2
	cmp      r0, r1                   ; 022721B0 010050e1
	bgt      .loc_022721C4            ; 022721B4 020000ca
	beq      .loc_02272668            ; 022721B8 2a01000a
	add      sp, sp, #0x58            ; 022721BC 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022721C0 f883bde8
.loc_022721C4:
	add      r1, r5, #0x320           ; 022721C4 321e85e2
	cmp      r0, r1                   ; 022721C8 010050e1
	beq      .loc_022726B4            ; 022721CC 3801000a
	add      sp, sp, #0x58            ; 022721D0 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022721D4 f883bde8
.loc_022721D8:
	add      r1, r5, #0xaf0           ; 022721D8 af1e85e2
	cmp      r0, r1                   ; 022721DC 010050e1
	bgt      .loc_022721F0            ; 022721E0 020000ca
	beq      .loc_02272734            ; 022721E4 5201000a
	add      sp, sp, #0x58            ; 022721E8 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022721EC f883bde8
.loc_022721F0:
	add      r1, r6, #0xfa0           ; 022721F0 fa1e86e2
	cmp      r0, r1                   ; 022721F4 010050e1
	beq      .loc_0227276C            ; 022721F8 5b01000a
	add      sp, sp, #0x58            ; 022721FC 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272200 f883bde8
.loc_02272204:
	mov      r0, #0xe                 ; 02272204 0e00a0e3
	bl       ModeChange               ; 02272208 3f46f8eb
	mov      r0, r4                   ; 0227220C 0400a0e1
	bl       NetSub_022727E8          ; 02272210 740100eb
	; func pointer
	ldr      r0, [pc, #0x5bc]         ; 02272214 bc059fe5
	mov      r1, r4                   ; 02272218 0410a0e1
	bl       Sub_02266F80             ; 0227221C 57d3ffeb
	mov      r1, #0                   ; 02272220 0010a0e3
	mov      r0, #3                   ; 02272224 0300a0e3
	mov      r2, r1                   ; 02272228 0120a0e1
	sub      r3, r1, #1               ; 0227222C 013041e2
	bl       ScreenEffectStart        ; 02272230 6d1df8eb
	mov      r0, #0x3e8               ; 02272234 fa0fa0e3
	add      sp, sp, #0x58            ; 02272238 58d08de2
	str      r0, [r4, #0x1c]          ; 0227223C 1c0084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272240 f883bde8
.loc_02272244:
	mov      r0, #3                   ; 02272244 0300a0e3
	bl       ScreenEffectIsIdle       ; 02272248 b41df8eb
	cmp      r0, #0                   ; 0227224C 000050e3
	subne    r0, r6, #0xfa0           ; 02272250 fa0e4612
	add      sp, sp, #0x58            ; 02272254 58d08de2
	strne    r0, [r4, #0x1c]          ; 02272258 1c008415
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227225C f883bde8
.loc_02272260:
	bl       Sub_02266FA8             ; 02272260 50d3ffeb
	cmp      r0, #0                   ; 02272264 000050e3
	addne    sp, sp, #0x58            ; 02272268 58d08d12
	strne    sb, [r4, #0x1c]          ; 0227226C 1c908415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272270 f883bd18
	bl       Sub_02266F0C             ; 02272274 24d3ffeb
	cmp      r0, #0                   ; 02272278 000050e3
	addne    sp, sp, #0x58            ; 0227227C 58d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272280 f883bd18
	mov      r0, #1                   ; 02272284 0100a0e3
	bl       Sub_02266FFC             ; 02272288 5bd3ffeb
	cmp      r0, #0                   ; 0227228C 000050e3
	movne    r0, #0x4b0               ; 02272290 4b0ea013
	add      sp, sp, #0x58            ; 02272294 58d08de2
	strne    r0, [r4, #0x1c]          ; 02272298 1c008415
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227229C f883bde8
.loc_022722A0:
	bl       Sub_02266FA8             ; 022722A0 40d3ffeb
	cmp      r0, #0                   ; 022722A4 000050e3
	addne    sp, sp, #0x58            ; 022722A8 58d08d12
	strne    sb, [r4, #0x1c]          ; 022722AC 1c908415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022722B0 f883bd18
	bl       Sub_02266F0C             ; 022722B4 14d3ffeb
	cmp      r0, #0                   ; 022722B8 000050e3
	addne    sp, sp, #0x58            ; 022722BC 58d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022722C0 f883bd18
	bl       Sub_02267038             ; 022722C4 5bd3ffeb
	cmp      r0, #1                   ; 022722C8 010050e3
	addne    sp, sp, #0x58            ; 022722CC 58d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022722D0 f883bd18
	bl       Sub_02267054             ; 022722D4 5ed3ffeb
	bl       NetSub_0226A328          ; 022722D8 12e0ffeb
	ldr      r0, [r4, #0x38]          ; 022722DC 380094e5
	mov      r1, #0                   ; 022722E0 0010a0e3
	mov      r2, #1                   ; 022722E4 0120a0e3
	bl       Sub_020E01E0             ; 022722E8 bcb7f9eb
	add      sp, sp, #0x58            ; 022722EC 58d08de2
	str      r5, [r4, #0x1c]          ; 022722F0 1c5084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022722F4 f883bde8
.loc_022722F8:
	mov      r6, #0                   ; 022722F8 0060a0e3
	bl       Sub_02266FA8             ; 022722FC 29d3ffeb
	cmp      r0, #0                   ; 02272300 000050e3
	addne    sp, sp, #0x58            ; 02272304 58d08d12
	strne    sb, [r4, #0x1c]          ; 02272308 1c908415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227230C f883bd18
	bl       NetSub_0226A3EC          ; 02272310 35e0ffeb
	cmp      r0, #0                   ; 02272314 000050e3
	beq      .loc_02272338            ; 02272318 0600000a
	mov      r0, #2                   ; 0227231C 0200a0e3
	bl       SoundEffectPlay          ; 02272320 ab67f8eb
	str      r8, [r4, #0x3c]          ; 02272324 3c8084e5
	add      r0, r5, #0x7d0           ; 02272328 7d0e85e2
	add      sp, sp, #0x58            ; 0227232C 58d08de2
	str      r0, [r4, #0x1c]          ; 02272330 1c0084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272334 f883bde8
.loc_02272338:
	bl       Thunk_0207B370           ; 02272338 0c24f8eb
	cmp      r0, #0                   ; 0227233C 000050e3
	beq      .loc_02272370            ; 02272340 0a00000a
	bl       TouchGetX                ; 02272344 1924f8eb
	mov      r5, r0                   ; 02272348 0050a0e1
	bl       TouchGetY                ; 0227234C 1b24f8eb
	mov      r3, r0                   ; 02272350 0030a0e1
	ldr      r0, [r4, #0x38]          ; 02272354 380094e5
	mov      r1, r6                   ; 02272358 0610a0e1
	mov      r2, r5                   ; 0227235C 0520a0e1
	bl       CacheMpu_020E00F0        ; 02272360 62b7f9eb
	cmp      r0, #0                   ; 02272364 000050e3
	moveq    r6, #1                   ; 02272368 0160a003
	b        .loc_0227237C            ; 0227236C 020000ea
.loc_02272370:
	bl       PadGetPressed            ; 02272370 1220f8eb
	tst      r0, #1                   ; 02272374 010010e3
	movne    r6, #1                   ; 02272378 0160a013
.loc_0227237C:
	cmp      r6, #0                   ; 0227237C 000056e3
	addeq    sp, sp, #0x58            ; 02272380 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272384 f883bd08
	mov      r0, #1                   ; 02272388 0100a0e3
	bl       SoundEffectPlay          ; 0227238C 9067f8eb
	mov      r0, #0xfa0               ; 02272390 fa0ea0e3
	add      sp, sp, #0x58            ; 02272394 58d08de2
	str      r0, [r4, #0x1c]          ; 02272398 1c0084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227239C f883bde8
.loc_022723A0:
	bl       Sub_0226AFD0             ; 022723A0 0ae3ffeb
	mov      r1, r0                   ; 022723A4 0010a0e1
	mov      r0, r7                   ; 022723A8 0700a0e1
	bl       MsgNameSlotSet           ; 022723AC 62cbf8eb
	mov      r0, #0x5a                ; 022723B0 5a00a0e3
	bl       Sub_0226AE7C             ; 022723B4 b0e2ffeb
	mov      r5, #0x3c                ; 022723B8 3c50a0e3
	ldr      r1, [r4, #0xa4]          ; 022723BC a41094e5
	mov      r2, r5                   ; 022723C0 0520a0e1
	bl       MsgExpandEscapes         ; 022723C4 5dc9f8eb
	ldr      sb, [r4, #0xa4]          ; 022723C8 a49094e5
	mov      r0, #0x5b                ; 022723CC 5b00a0e3
	bl       Sub_0226AE7C             ; 022723D0 a9e2ffeb
	mov      r6, #0x5c                ; 022723D4 5c60a0e3
	str      r0, [sp, #4]             ; 022723D8 04008de5
	mov      r0, r6                   ; 022723DC 0600a0e1
	bl       Sub_0226AE7C             ; 022723E0 a5e2ffeb
	str      r0, [sp, #8]             ; 022723E4 08008de5
	mov      r0, #2                   ; 022723E8 0200a0e3
	sub      r1, r6, #0x5d            ; 022723EC 5d1046e2
	strb     r0, [sp, #0x1a]          ; 022723F0 1a00cde5
	add      r0, r4, #0x3c            ; 022723F4 3c0084e2
	str      r1, [sp, #0x14]          ; 022723F8 14108de5
	str      r0, [sp, #0x30]          ; 022723FC 30008de5
	mov      r1, sb                   ; 02272400 0910a0e1
	str      r7, [sp, #0xc]           ; 02272404 0c708de5
	str      r7, [sp, #0x10]          ; 02272408 10708de5
	strb     r7, [sp, #0x18]          ; 0227240C 1870cde5
	strb     r8, [sp, #0x19]          ; 02272410 1980cde5
	str      r8, [sp, #0x34]          ; 02272414 34808de5
	str      r7, [sp, #0x1c]          ; 02272418 1c708de5
	str      r7, [sp, #0x20]          ; 0227241C 20708de5
	str      r7, [sp, #0x38]          ; 02272420 38708de5
	add      r0, sp, #0xc             ; 02272424 0c008de2
	add      r2, sp, #4               ; 02272428 04208de2
	bl       MsgWindowOpen            ; 0227242C a39af8eb
	ldr      r0, [r4, #0x38]          ; 02272430 380094e5
	mov      r1, r7                   ; 02272434 0710a0e1
	mov      r2, r7                   ; 02272438 0720a0e1
	bl       Sub_020E01E0             ; 0227243C 67b7f9eb
	rsb      r0, r5, #0x1040          ; 02272440 410d65e2
	add      sp, sp, #0x58            ; 02272444 58d08de2
	str      r0, [r4, #0x1c]          ; 02272448 1c0084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227244C f883bde8
.loc_02272450:
	bl       Sub_02266FA8             ; 02272450 d4d2ffeb
	cmp      r0, #0                   ; 02272454 000050e3
	beq      .loc_0227246C            ; 02272458 0300000a
	bl       Thunk_0209AB34           ; 0227245C b4a1f8eb
	add      sp, sp, #0x58            ; 02272460 58d08de2
	str      sb, [r4, #0x1c]          ; 02272464 1c9084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272468 f883bde8
.loc_0227246C:
	bl       NetSub_0226A3EC          ; 0227246C dedfffeb
	cmp      r0, #0                   ; 02272470 000050e3
	beq      .loc_0227248C            ; 02272474 0400000a
	bl       Thunk_0209AB34           ; 02272478 ada1f8eb
	ldr      r0, [pc, #0x34c]         ; 0227247C 4c039fe5
	add      sp, sp, #0x58            ; 02272480 58d08de2
	str      r0, [r4, #0x1c]          ; 02272484 1c0084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272488 f883bde8
.loc_0227248C:
	bl       MsgWindowIsClosed        ; 0227248C b5a1f8eb
	cmp      r0, #0                   ; 02272490 000050e3
	addne    r0, r5, #0x7d0           ; 02272494 7d0e8512
	add      sp, sp, #0x58            ; 02272498 58d08de2
	strne    r0, [r4, #0x1c]          ; 0227249C 1c008415
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022724A0 f883bde8
.loc_022724A4:
	bl       MsgWindowIsClosed        ; 022724A4 afa1f8eb
	cmp      r0, #0                   ; 022724A8 000050e3
	strne    r8, [r4, #0x3c]          ; 022724AC 3c808415
	addne    r0, r5, #0x7d0           ; 022724B0 7d0e8512
	add      sp, sp, #0x58            ; 022724B4 58d08de2
	strne    r0, [r4, #0x1c]          ; 022724B8 1c008415
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022724BC f883bde8
.loc_022724C0:
	mov      r1, #0                   ; 022724C0 0010a0e3
	ldr      r0, [r4, #0x38]          ; 022724C4 380094e5
	mov      r2, r1                   ; 022724C8 0120a0e1
	bl       Sub_020E01E0             ; 022724CC 43b7f9eb
	add      sp, sp, #0x58            ; 022724D0 58d08de2
	str      r6, [r4, #0x1c]          ; 022724D4 1c6084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022724D8 f883bde8
.loc_022724DC:
	bl       Sub_02266FA8             ; 022724DC b1d2ffeb
	cmp      r0, #0                   ; 022724E0 000050e3
	addne    sp, sp, #0x58            ; 022724E4 58d08d12
	strne    sb, [r4, #0x1c]          ; 022724E8 1c908415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022724EC f883bd18
	bl       Sub_02266F0C             ; 022724F0 85d2ffeb
	cmp      r0, #0                   ; 022724F4 000050e3
	addne    sp, sp, #0x58            ; 022724F8 58d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022724FC f883bd18
	ldr      r0, [r4, #0x3c]          ; 02272500 3c0094e5
	mov      r1, r7                   ; 02272504 0710a0e1
	mov      r2, r7                   ; 02272508 0720a0e1
	bl       Sub_02266EC4             ; 0227250C 6cd2ffeb
	sub      r1, r7, #1               ; 02272510 011047e2
	str      r0, [r4, #0x4c]          ; 02272514 4c0084e5
	cmp      r0, r1                   ; 02272518 010050e1
	addne    r0, r6, #0x64            ; 0227251C 64008612
	add      sp, sp, #0x58            ; 02272520 58d08de2
	strne    r0, [r4, #0x1c]          ; 02272524 1c008415
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272528 f883bde8
.loc_0227252C:
	bl       Sub_02266FA8             ; 0227252C 9dd2ffeb
	cmp      r0, #0                   ; 02272530 000050e3
	addne    r0, r5, #0xaf0           ; 02272534 af0e8512
	addne    sp, sp, #0x58            ; 02272538 58d08d12
	strne    r0, [r4, #0x1c]          ; 0227253C 1c008415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272540 f883bd18
	bl       Sub_02266F0C             ; 02272544 70d2ffeb
	cmp      r0, #0                   ; 02272548 000050e3
	subeq    r0, r5, #0x384           ; 0227254C e10f4502
	add      sp, sp, #0x58            ; 02272550 58d08de2
	streq    r0, [r4, #0x1c]          ; 02272554 1c008405
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272558 f883bde8
.loc_0227255C:
	bl       Sub_02266FA8             ; 0227255C 91d2ffeb
	cmp      r0, #0                   ; 02272560 000050e3
	addne    r0, r5, #0xaf0           ; 02272564 af0e8512
	addne    sp, sp, #0x58            ; 02272568 58d08d12
	strne    r0, [r4, #0x1c]          ; 0227256C 1c008415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272570 f883bd18
	bl       Sub_02266FE0             ; 02272574 99d2ffeb
	ldr      r1, [r4, #0x4c]          ; 02272578 4c1094e5
	add      sp, sp, #0x58            ; 0227257C 58d08de2
	cmp      r1, r0                   ; 02272580 000051e1
	subeq    r0, r5, #0xc8            ; 02272584 c8004502
	streq    r0, [r4, #0x1c]          ; 02272588 1c008405
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227258C f883bde8
.loc_02272590:
	ldr      r0, [r4, #0x44]          ; 02272590 440094e5
	mov      r5, #0x1d                ; 02272594 1d50a0e3
	cmp      r0, #0                   ; 02272598 000050e3
	movlt    r5, #0x1b                ; 0227259C 1b50a0b3
	bl       Sub_02111110             ; 022725A0 da7afaeb
	; ptr 0x02274B24
	ldr      r0, [pc, #0x230]         ; 022725A4 30029fe5
	bl       Sub_02111140             ; 022725A8 e47afaeb
	mov      r0, r5                   ; 022725AC 0500a0e1
	bl       Sub_0226AE7C             ; 022725B0 31e2ffeb
	str      r0, [sp]                 ; 022725B4 00008de5
	mov      r0, #0                   ; 022725B8 0000a0e3
	mov      r1, r0                   ; 022725BC 0010a0e1
	mov      r2, r0                   ; 022725C0 0020a0e1
	mov      r3, r0                   ; 022725C4 0030a0e1
	bl       Sub_021111B0             ; 022725C8 f87afaeb
	ldr      r0, [pc, #0x20c]         ; 022725CC 0c029fe5
	add      sp, sp, #0x58            ; 022725D0 58d08de2
	str      r0, [r4, #0x1c]          ; 022725D4 1c0084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022725D8 f883bde8
.loc_022725DC:
	bl       Sub_02266FA8             ; 022725DC 71d2ffeb
	cmp      r0, #0                   ; 022725E0 000050e3
	addne    r0, r5, #0xaf0           ; 022725E4 af0e8512
	addne    sp, sp, #0x58            ; 022725E8 58d08d12
	strne    r0, [r4, #0x1c]          ; 022725EC 1c008415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022725F0 f883bd18
	bl       SaveSub_02111320         ; 022725F4 497bfaeb
	cmp      r0, #0                   ; 022725F8 000050e3
	addne    sp, sp, #0x58            ; 022725FC 58d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272600 f883bd18
	ldr      r0, [r4, #0x44]          ; 02272604 440094e5
	cmp      r0, #0                   ; 02272608 000050e3
	addlt    sp, sp, #0x58            ; 0227260C 58d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272610 f883bdb8
	bl       NetSub_0226A378          ; 02272614 57dfffeb
	add      sp, sp, #0x58            ; 02272618 58d08de2
	str      r5, [r4, #0x1c]          ; 0227261C 1c5084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272620 f883bde8
.loc_02272624:
	bl       Sub_02266FA8             ; 02272624 5fd2ffeb
	cmp      r0, #0                   ; 02272628 000050e3
	addne    r0, r5, #0xaf0           ; 0227262C af0e8512
	addne    sp, sp, #0x58            ; 02272630 58d08d12
	strne    r0, [r4, #0x1c]          ; 02272634 1c008415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272638 f883bd18
	bl       Sub_02266F0C             ; 0227263C 32d2ffeb
	cmp      r0, #0                   ; 02272640 000050e3
	addne    sp, sp, #0x58            ; 02272644 58d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272648 f883bd18
	mov      r0, #2                   ; 0227264C 0200a0e3
	bl       Sub_02266FFC             ; 02272650 69d2ffeb
	cmp      r0, #0                   ; 02272654 000050e3
	addne    r0, r5, #0x64            ; 02272658 64008512
	add      sp, sp, #0x58            ; 0227265C 58d08de2
	strne    r0, [r4, #0x1c]          ; 02272660 1c008415
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272664 f883bde8
.loc_02272668:
	bl       Sub_02266FA8             ; 02272668 4ed2ffeb
	cmp      r0, #0                   ; 0227266C 000050e3
	addne    r0, r5, #0xaf0           ; 02272670 af0e8512
	addne    sp, sp, #0x58            ; 02272674 58d08d12
	strne    r0, [r4, #0x1c]          ; 02272678 1c008415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227267C f883bd18
	bl       Sub_02266F0C             ; 02272680 21d2ffeb
	cmp      r0, #0                   ; 02272684 000050e3
	addne    sp, sp, #0x58            ; 02272688 58d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227268C f883bd18
	bl       Sub_02267038             ; 02272690 68d2ffeb
	cmp      r0, #2                   ; 02272694 020050e3
	addne    sp, sp, #0x58            ; 02272698 58d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227269C f883bd18
	bl       Sub_02267054             ; 022726A0 6bd2ffeb
	add      r0, r5, #0x320           ; 022726A4 320e85e2
	add      sp, sp, #0x58            ; 022726A8 58d08de2
	str      r0, [r4, #0x1c]          ; 022726AC 1c0084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022726B0 f883bde8
.loc_022726B4:
	ldr      r0, [r4, #0x3c]          ; 022726B4 3c0094e5
	mov      r5, #0x5d                ; 022726B8 5d50a0e3
	cmp      r0, #0                   ; 022726BC 000050e3
	ldreq    r0, [r4, #0x44]          ; 022726C0 44009405
	cmpeq    r0, #0                   ; 022726C4 00005003
	streq    r7, [r4, #0x24]          ; 022726C8 24708405
	strne    r8, [r4, #0x24]          ; 022726CC 24808415
	ldr      r0, [r4, #0x24]          ; 022726D0 240094e5
	cmp      r0, #0                   ; 022726D4 000050e3
	movne    r5, #0x5e                ; 022726D8 5e50a013
	mov      r0, #0x78                ; 022726DC 7800a0e3
	bl       Thunk_02111190           ; 022726E0 aa7afaeb
	mov      r0, r5                   ; 022726E4 0500a0e1
	bl       Sub_0226AE7C             ; 022726E8 e3e1ffeb
	bl       Sub_02111370             ; 022726EC 1f7bfaeb
	bl       Sub_021113B0             ; 022726F0 2e7bfaeb
	ldr      r0, [pc, #0xe8]          ; 022726F4 e8009fe5
	add      sp, sp, #0x58            ; 022726F8 58d08de2
	str      r0, [r4, #0x1c]          ; 022726FC 1c0084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272700 f883bde8
.loc_02272704:
	bl       Sub_02266FA8             ; 02272704 27d2ffeb
	cmp      r0, #0                   ; 02272708 000050e3
	addne    r0, r5, #0xaf0           ; 0227270C af0e8512
	addne    sp, sp, #0x58            ; 02272710 58d08d12
	strne    r0, [r4, #0x1c]          ; 02272714 1c008415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272718 f883bd18
	bl       Sub_02111348             ; 0227271C 097bfaeb
	cmp      r0, #0                   ; 02272720 000050e3
	addne    r0, r5, #0xaf0           ; 02272724 af0e8512
	add      sp, sp, #0x58            ; 02272728 58d08de2
	strne    r0, [r4, #0x1c]          ; 0227272C 1c008415
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272730 f883bde8
.loc_02272734:
	bl       MsgWindowIsClosed        ; 02272734 0ba1f8eb
	cmp      r0, #0                   ; 02272738 000050e3
	addeq    sp, sp, #0x58            ; 0227273C 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272740 f883bd08
	bl       Sub_0211129C             ; 02272744 d47afaeb
	mov      r2, #0                   ; 02272748 0020a0e3
	sub      r3, r2, #1               ; 0227274C 013042e2
	mov      r0, #3                   ; 02272750 0300a0e3
	mov      r1, #1                   ; 02272754 0110a0e3
	bl       ScreenEffectStart        ; 02272758 231cf8eb
	add      r0, r6, #0xfa0           ; 0227275C fa0e86e2
	add      sp, sp, #0x58            ; 02272760 58d08de2
	str      r0, [r4, #0x1c]          ; 02272764 1c0084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02272768 f883bde8
.loc_0227276C:
	mov      r0, #3                   ; 0227276C 0300a0e3
	bl       ScreenEffectIsIdle       ; 02272770 6a1cf8eb
	cmp      r0, #0                   ; 02272774 000050e3
	addeq    sp, sp, #0x58            ; 02272778 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0227277C f883bd08
	mov      r0, r4                   ; 02272780 0400a0e1
	bl       NetSub_02272B44          ; 02272784 ee0000eb
	bl       Display_02083B54         ; 02272788 f144f8eb
	bl       Sub_02266FA8             ; 0227278C 05d2ffeb
	cmp      r0, #0                   ; 02272790 000050e3
	strne    r8, [r4, #0x24]          ; 02272794 24808415
	mov      r0, #0                   ; 02272798 0000a0e3
	ldr      r3, [r4, #0x24]          ; 0227279C 243094e5
	ldr      r2, [r4, #0x28]          ; 022727A0 282094e5
	mov      r1, r0                   ; 022727A4 0010a0e1
	str      r3, [r2]                 ; 022727A8 003082e5
	bl       Sub_02266F80             ; 022727AC f3d1ffeb
	mov      r0, r4                   ; 022727B0 0400a0e1
	bl       TaskDelete               ; 022727B4 571af8eb
	add      sp, sp, #0x58            ; 022727B8 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022727BC f883bde8
	.word    0x00002328          ; 022727C0
	; ptr to string "btl result step=%d"
	.word    0x02275998          ; 022727C4
	.word    0x000013EC          ; 022727C8
	.word    0x00000BB8          ; 022727CC
	.word    0x0000100E          ; 022727D0
	.word    0x00001838          ; 022727D4
	; func pointer -> Sub_02271F00
	.word    0x02271F00          ; 022727D8
	.word    0x02274B24          ; 022727DC
	.word    0x000017D4          ; 022727E0
	.word    0x00001BBC          ; 022727E4


NetSub_022727E8::
; General logic (not yet identified)
; arm at 0x022727E8, 0x35C bytes
; calls: Sub_02269FF0, NetSub_0226A1B8, NetSub_0226A2E4, NetSub_0226AFB8, Sub_0226AFD0, Sub_02266E14, Sub_02266DE8, NetSub_02266E98 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 022727E8 f0432de9
	sub      sp, sp, #0x5c            ; 022727EC 5cd04de2
	; ptr 0x02274B48
	ldr      r1, [pc, #0x33c]         ; 022727F0 3c139fe5
	; ptr 0x02274B60
	ldr      r3, [pc, #0x33c]         ; 022727F4 3c339fe5
	mov      r7, r0                   ; 022727F8 0070a0e1
	add      r4, sp, #0x20            ; 022727FC 20408de2
	ldm      r1, {r0, r1, r2}         ; 02272800 070091e8
	stm      r4, {r0, r1, r2}         ; 02272804 070084e8
	ldm      r3, {r0, r1, r2}         ; 02272808 070093e8
	add      r5, sp, #0x14            ; 0227280C 14508de2
	stm      r5, {r0, r1, r2}         ; 02272810 070085e8
	; ptr 0x02274B54
	ldr      r4, [pc, #0x320]         ; 02272814 20439fe5
	add      r3, sp, #8               ; 02272818 08308de2
	ldm      r4, {r0, r1, r2}         ; 0227281C 070094e8
	stm      r3, {r0, r1, r2}         ; 02272820 070083e8
	ldr      r0, [r7, #0x34]          ; 02272824 340097e5
	cmp      r0, #0                   ; 02272828 000050e3
	moveq    r5, r3                   ; 0227282C 0350a001
	add      r0, sp, #0x20            ; 02272830 20008de2
	mov      r1, r5                   ; 02272834 0510a0e1
	bl       Sub_021061D0             ; 02272838 644efaeb
	mov      r5, #1                   ; 0227283C 0150a0e3
	sub      r4, r5, #2               ; 02272840 024045e2
	str      r0, [r7, #0x20]          ; 02272844 200087e5
	mov      r6, #0                   ; 02272848 0060a0e3
	str      r6, [sp]                 ; 0227284C 00608de5
	mov      r0, r5                   ; 02272850 0500a0e1
	mov      r1, r4                   ; 02272854 0410a0e1
	mov      r2, r4                   ; 02272858 0420a0e1
	mov      r3, r5                   ; 0227285C 0530a0e1
	str      r6, [sp, #4]             ; 02272860 04608de5
	bl       Sub_02269FF0             ; 02272864 e1ddffeb
	mov      r0, #3                   ; 02272868 0300a0e3
	mov      r8, #0xa8                ; 0227286C a880a0e3
	mov      sb, #2                   ; 02272870 0290a0e3
	stm      sp, {r0, r6}             ; 02272874 41008de8
	mov      r0, r6                   ; 02272878 0600a0e1
	mov      r1, r6                   ; 0227287C 0610a0e1
	mov      r2, r8                   ; 02272880 0820a0e1
	mov      r3, sb                   ; 02272884 0930a0e1
	bl       NetSub_0226A1B8          ; 02272888 4adeffeb
	add      r0, r8, #0x660           ; 0227288C 660e88e2
	mov      r1, r5                   ; 02272890 0510a0e1
	mov      r2, #0x3c                ; 02272894 3c20a0e3
	bl       NetSub_0226A2E4          ; 02272898 91deffeb
	; ptr 0x02274B28
	ldr      r1, [pc, #0x29c]         ; 0227289C 9c129fe5
	mov      r0, r6                   ; 022728A0 0600a0e1
	mov      r2, sb                   ; 022728A4 0920a0e1
	mov      r3, r6                   ; 022728A8 0630a0e1
	str      r6, [sp]                 ; 022728AC 00608de5
	bl       Sub_020DFEAC             ; 022728B0 7db5f9eb
	mov      r1, r6                   ; 022728B4 0610a0e1
	mov      r2, r6                   ; 022728B8 0620a0e1
	str      r0, [r7, #0x38]          ; 022728BC 380087e5
	bl       Sub_020E01E0             ; 022728C0 46b6f9eb
	mov      r8, #6                   ; 022728C4 0680a0e3
	mov      r0, r8                   ; 022728C8 0800a0e1
	bl       ResourceRefAcquire       ; 022728CC 1659f8eb
	mov      r0, #0xe                 ; 022728D0 0e00a0e3
	str      r0, [sp, #0x3c]          ; 022728D4 3c008de5
	mov      r0, #0x10                ; 022728D8 1000a0e3
	strh     r0, [sp, #0x4c]          ; 022728DC bc04cde1
	mov      r0, #0x12                ; 022728E0 1200a0e3
	str      sb, [sp, #0x30]          ; 022728E4 30908de5
	str      r6, [sp, #0x2c]          ; 022728E8 2c608de5
	str      r8, [sp, #0x34]          ; 022728EC 34808de5
	str      r8, [sp, #0x38]          ; 022728F0 38808de5
	str      r5, [sp, #0x40]          ; 022728F4 40508de5
	str      r6, [sp, #0x44]          ; 022728F8 44608de5
	str      r5, [sp, #0x48]          ; 022728FC 48508de5
	strh     r5, [sp, #0x52]          ; 02272900 b255cde1
	strh     r6, [sp, #0x54]          ; 02272904 b465cde1
	strh     r0, [sp, #0x4e]          ; 02272908 be04cde1
	strh     r0, [sp, #0x50]          ; 0227290C b005cde1
	add      r0, r7, #0x54            ; 02272910 540087e2
	add      r1, sp, #0x2c            ; 02272914 2c108de2
	bl       Thunk_02088E5C           ; 02272918 4f59f8eb
	bl       NetSub_0226AFB8          ; 0227291C a5e1ffeb
	mov      r8, r0                   ; 02272920 0080a0e1
	bl       Sub_0226AFD0             ; 02272924 a9e1ffeb
	mov      r5, r0                   ; 02272928 0050a0e1
	ldr      r0, [r7, #0x34]          ; 0227292C 340097e5
	mov      r1, r6                   ; 02272930 0610a0e1
	cmp      r0, #0                   ; 02272934 000050e3
	mov      r2, #8                   ; 02272938 0820a0e3
	mov      r3, r6                   ; 0227293C 0630a0e1
	add      r0, r7, #0x54            ; 02272940 540087e2
	beq      .loc_022729AC            ; 02272944 1800000a
	stm      sp, {r4, r8}             ; 02272948 10018de8
	bl       CanvasDrawText           ; 0227294C 4a5af8eb
	add      r0, r7, #0x54            ; 02272950 540087e2
	bl       CanvasUpload             ; 02272954 525af8eb
	mov      r1, r6                   ; 02272958 0610a0e1
	mov      r3, r6                   ; 0227295C 0630a0e1
	add      r0, r7, #0x54            ; 02272960 540087e2
	mov      r2, #0x20                ; 02272964 2020a0e3
	stm      sp, {r4, r5}             ; 02272968 30008de8
	bl       CanvasDrawText           ; 0227296C 425af8eb
	add      r0, r7, #0x54            ; 02272970 540087e2
	bl       CanvasUpload             ; 02272974 4a5af8eb
	bl       Sub_02266E14             ; 02272978 25d1ffeb
	cmp      r0, #0                   ; 0227297C 000050e3
	movne    r6, #0xc8                ; 02272980 c860a013
	bl       Sub_02266DE8             ; 02272984 17d1ffeb
	cmp      r0, #0                   ; 02272988 000050e3
	beq      .loc_02272A0C            ; 0227298C 1e00000a
	bl       NetSub_02266E98          ; 02272990 40d1ffeb
	cmp      r0, #0                   ; 02272994 000050e3
	movne    r6, #0xc8                ; 02272998 c860a013
	bl       NetSub_02266E6C          ; 0227299C 32d1ffeb
	cmp      r0, #0                   ; 022729A0 000050e3
	movne    r6, #0xc8                ; 022729A4 c860a013
	b        .loc_02272A0C            ; 022729A8 170000ea
.loc_022729AC:
	stm      sp, {r4, r5}             ; 022729AC 30008de8
	bl       CanvasDrawText           ; 022729B0 315af8eb
	add      r0, r7, #0x54            ; 022729B4 540087e2
	bl       CanvasUpload             ; 022729B8 395af8eb
	mov      r1, r6                   ; 022729BC 0610a0e1
	mov      r3, r6                   ; 022729C0 0630a0e1
	add      r0, r7, #0x54            ; 022729C4 540087e2
	mov      r2, #0x20                ; 022729C8 2020a0e3
	stm      sp, {r4, r8}             ; 022729CC 10018de8
	bl       CanvasDrawText           ; 022729D0 295af8eb
	add      r0, r7, #0x54            ; 022729D4 540087e2
	bl       CanvasUpload             ; 022729D8 315af8eb
	bl       Sub_02266E14             ; 022729DC 0cd1ffeb
	cmp      r0, #0                   ; 022729E0 000050e3
	movne    r6, #0x64                ; 022729E4 6460a013
	bl       Sub_02266DE8             ; 022729E8 fed0ffeb
	cmp      r0, #0                   ; 022729EC 000050e3
	beq      .loc_02272A0C            ; 022729F0 0500000a
	bl       NetSub_02266E98          ; 022729F4 27d1ffeb
	cmp      r0, #0                   ; 022729F8 000050e3
	movne    r6, #0x64                ; 022729FC 6460a013
	bl       NetSub_02266E6C          ; 02272A00 19d1ffeb
	cmp      r0, #0                   ; 02272A04 000050e3
	movne    r6, #0x64                ; 02272A08 6460a013
.loc_02272A0C:
	mov      r4, #0                   ; 02272A0C 0040a0e3
	mov      r5, #0x28                ; 02272A10 2850a0e3
	mov      r0, r4                   ; 02272A14 0400a0e1
	mov      r1, r6                   ; 02272A18 0610a0e1
	asr      r2, r6, #0x1f            ; 02272A1C c62fa0e1
	mov      r3, #7                   ; 02272A20 0730a0e3
	str      r5, [sp]                 ; 02272A24 00508de5
	bl       Sub_020A5168             ; 02272A28 cec9f8eb
	bl       Sub_020AF0CC             ; 02272A2C a6f1f8eb
	mov      r5, #3                   ; 02272A30 0350a0e3
	mov      r1, r0                   ; 02272A34 0010a0e1
	mov      r3, r5                   ; 02272A38 0530a0e1
	str      r4, [sp]                 ; 02272A3C 00408de5
	mov      r0, #1                   ; 02272A40 0100a0e3
	mov      r2, #0                   ; 02272A44 0020a0e3
	bl       Sub_020A5168             ; 02272A48 c6c9f8eb
	bl       Sub_020AF0EC             ; 02272A4C a6f1f8eb
	mov      r3, r5                   ; 02272A50 0530a0e1
	str      r4, [sp]                 ; 02272A54 00408de5
	mov      r1, r0                   ; 02272A58 0010a0e1
	mov      r0, #2                   ; 02272A5C 0200a0e3
	mov      r2, #0                   ; 02272A60 0020a0e3
	bl       Sub_020A5168             ; 02272A64 bfc9f8eb
	mov      r0, #0x57                ; 02272A68 5700a0e3
	bl       Sub_0226AE7C             ; 02272A6C 02e1ffeb
	ldr      r1, [r7, #0xa4]          ; 02272A70 a41097e5
	mov      r8, #0x3c                ; 02272A74 3c80a0e3
	mov      r2, r8                   ; 02272A78 0820a0e1
	bl       MsgExpandEscapes         ; 02272A7C afc7f8eb
	sub      r5, r8, #0x3d            ; 02272A80 3d5048e2
	str      r5, [sp]                 ; 02272A84 00508de5
	ldr      r1, [r7, #0xa4]          ; 02272A88 a41097e5
	add      r0, r7, #0x54            ; 02272A8C 540087e2
	str      r1, [sp, #4]             ; 02272A90 04108de5
	mov      r1, r4                   ; 02272A94 0410a0e1
	mov      r2, #0x48                ; 02272A98 4820a0e3
	mov      r3, r4                   ; 02272A9C 0430a0e1
	bl       CanvasDrawText           ; 02272AA0 f559f8eb
	add      r0, r7, #0x54            ; 02272AA4 540087e2
	bl       CanvasUpload             ; 02272AA8 fd59f8eb
	mov      r0, #0x58                ; 02272AAC 5800a0e3
	bl       Sub_0226AE7C             ; 02272AB0 f1e0ffeb
	ldr      r1, [r7, #0xa4]          ; 02272AB4 a41097e5
	mov      r2, r8                   ; 02272AB8 0820a0e1
	bl       MsgExpandEscapes         ; 02272ABC 9fc7f8eb
	str      r5, [sp]                 ; 02272AC0 00508de5
	ldr      r1, [r7, #0xa4]          ; 02272AC4 a41097e5
	add      r0, r7, #0x54            ; 02272AC8 540087e2
	str      r1, [sp, #4]             ; 02272ACC 04108de5
	mov      r1, r4                   ; 02272AD0 0410a0e1
	mov      r2, #0x60                ; 02272AD4 6020a0e3
	mov      r3, r4                   ; 02272AD8 0430a0e1
	bl       CanvasDrawText           ; 02272ADC e659f8eb
	add      r0, r7, #0x54            ; 02272AE0 540087e2
	bl       CanvasUpload             ; 02272AE4 ee59f8eb
	mov      r0, #0x59                ; 02272AE8 5900a0e3
	bl       Sub_0226AE7C             ; 02272AEC e2e0ffeb
	mov      r2, r8                   ; 02272AF0 0820a0e1
	ldr      r1, [r7, #0xa4]          ; 02272AF4 a41097e5
	bl       MsgExpandEscapes         ; 02272AF8 90c7f8eb
	str      r5, [sp]                 ; 02272AFC 00508de5
	ldr      r1, [r7, #0xa4]          ; 02272B00 a41097e5
	add      r0, r7, #0x54            ; 02272B04 540087e2
	str      r1, [sp, #4]             ; 02272B08 04108de5
	mov      r1, r4                   ; 02272B0C 0410a0e1
	mov      r3, r4                   ; 02272B10 0430a0e1
	mov      r2, #0x70                ; 02272B14 7020a0e3
	bl       CanvasDrawText           ; 02272B18 d759f8eb
	add      r0, r7, #0x54            ; 02272B1C 540087e2
	bl       CanvasUpload             ; 02272B20 df59f8eb
	mov      r0, r6                   ; 02272B24 0600a0e1
	bl       TamerPointsAdd           ; 02272B28 6eebf8eb
	add      sp, sp, #0x5c            ; 02272B2C 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02272B30 f083bde8
	.word    0x02274B48          ; 02272B34
	.word    0x02274B60          ; 02272B38
	.word    0x02274B54          ; 02272B3C
	.word    0x02274B28          ; 02272B40


NetSub_02272B44::
; General logic (not yet identified)
; arm at 0x02272B44, 0x58 bytes
; calls: NetSub_0226A290, Sub_0226A0C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02272B44 38402de9
	mov      r5, r0                   ; 02272B48 0050a0e1
	ldr      r4, [r5, #0xa4]          ; 02272B4C a44095e5
	cmp      r4, #0                   ; 02272B50 000054e3
	beq      .loc_02272B5C            ; 02272B54 0000000a
	bl       AllocCountDec            ; 02272B58 741df8eb
.loc_02272B5C:
	ldr      r0, [pc, #0x34]          ; 02272B5C 34009fe5
	mov      r1, r4                   ; 02272B60 0410a0e1
	ldr      r0, [r0]                 ; 02272B64 000090e5
	bl       HeapFree                 ; 02272B68 e3d6f6eb
	add      r0, r5, #0x54            ; 02272B6C 540085e2
	bl       GfxResourceFree          ; 02272B70 a859f8eb
	mov      r0, #6                   ; 02272B74 0600a0e3
	bl       ResourceRefRelease       ; 02272B78 8958f8eb
	ldr      r0, [r5, #0x38]          ; 02272B7C 380095e5
	bl       Sub_020DFFD8             ; 02272B80 14b5f9eb
	bl       NetSub_0226A290          ; 02272B84 c1ddffeb
	bl       Sub_0226A0C4             ; 02272B88 4dddffeb
	ldr      r0, [r5, #0x20]          ; 02272B8C 200095e5
	bl       Sub_02106358             ; 02272B90 f04dfaeb
	pop      {r3, r4, r5, pc}         ; 02272B94 3880bde8
	.word    0x02173614          ; 02272B98


Sub_02272B9C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02272B9C, 0x28 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02272B9C 10402de9
	ldr      r4, [sp, #8]             ; 02272BA0 08409de5
	mov      r0, r2                   ; 02272BA4 0200a0e1
	ldr      r3, [r4, #0x40]          ; 02272BA8 403094e5
	mov      r2, #0x1d8               ; 02272BAC 762fa0e3
	mla      r1, r2, r1, r3           ; 02272BB0 923121e0
	bl       MiCpuCopy8               ; 02272BB4 5155f6eb
	mov      r0, #1                   ; 02272BB8 0100a0e3
	str      r0, [r4, #0x48]          ; 02272BBC 480084e5
	pop      {r4, pc}                 ; 02272BC0 1080bde8


NetSub_02272BC4::
; Leaf function (calls nothing)
; arm at 0x02272BC4, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02272BC4 38402de9
	mov      r5, r0                   ; 02272BC8 0050a0e1
	mov      r4, r1                   ; 02272BCC 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x40]          ; 02272BD0 40009fe5
	mov      r1, #0x200               ; 02272BD4 021ca0e3
	bl       TaskCreate               ; 02272BD8 1319f8eb
	mov      r2, #0                   ; 02272BDC 0020a0e3
	str      r2, [r0, #0x1c]          ; 02272BE0 1c2080e5
	str      r5, [r0, #0x20]          ; 02272BE4 205080e5
	sub      r1, r2, #1               ; 02272BE8 011042e2
	str      r1, [r5]                 ; 02272BEC 001085e5
	str      r2, [r0, #0x28]          ; 02272BF0 282080e5
	str      r2, [r0, #0x2c]          ; 02272BF4 2c2080e5
	str      r2, [r0, #0x30]          ; 02272BF8 302080e5
	str      r4, [r0, #0x34]          ; 02272BFC 344080e5
	str      r2, [r0, #0x38]          ; 02272C00 382080e5
	str      r2, [r0, #0x3c]          ; 02272C04 3c2080e5
	str      r2, [r0, #0x40]          ; 02272C08 402080e5
	str      r2, [r0, #0x44]          ; 02272C0C 442080e5
	str      r2, [r0, #0x48]          ; 02272C10 482080e5
	pop      {r3, r4, r5, pc}         ; 02272C14 3880bde8
	; func pointer -> Sub_02272C1C
	.word    0x02272C1C          ; 02272C18


Sub_02272C1C::
; Uses multiply instructions
; arm at 0x02272C1C, 0x508 bytes
; calls: Sub_02266F80, Sub_02273124, Sub_02266FA8, Sub_02266F0C, Sub_02266FFC, Sub_02267038, Sub_02267054, Sub_0226AE7C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02272C1C f8402de9
	mov      r7, #0                   ; 02272C20 0070a0e3
	ldr      r4, [pc, #0x4d0]         ; 02272C24 d0449fe5
	bl       TaskGetCurrent           ; 02272C28 4419f8eb
	mov      r5, r0                   ; 02272C2C 0050a0e1
	ldr      r0, [r5, #0x1c]          ; 02272C30 1c0095e5
	cmp      r0, #0x960               ; 02272C34 960e50e3
	bgt      .loc_02272CA4            ; 02272C38 190000ca
	bge      .loc_02272ED0            ; 02272C3C a30000aa
	cmp      r0, #0x7d0               ; 02272C40 7d0e50e3
	bgt      .loc_02272C74            ; 02272C44 0a0000ca
	bge      .loc_02272DE0            ; 02272C48 640000aa
	cmp      r0, #0x3e8               ; 02272C4C fa0f50e3
	bgt      .loc_02272C64            ; 02272C50 030000ca
	bge      .loc_02272D60            ; 02272C54 410000aa
	cmp      r0, #0                   ; 02272C58 000050e3
	beq      .loc_02272D24            ; 02272C5C 3000000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02272C60 f880bde8
.loc_02272C64:
	ldr      r1, [pc, #0x494]         ; 02272C64 94149fe5
	cmp      r0, r1                   ; 02272C68 010050e1
	beq      .loc_02272DA4            ; 02272C6C 4c00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02272C70 f880bde8
.loc_02272C74:
	ldr      r6, [pc, #0x488]         ; 02272C74 88649fe5
	cmp      r0, r6                   ; 02272C78 060050e1
	bgt      .loc_02272C94            ; 02272C7C 040000ca
	bge      .loc_02272E54            ; 02272C80 730000aa
	sub      r1, r6, #0x64            ; 02272C84 641046e2
	cmp      r0, r1                   ; 02272C88 010050e1
	beq      .loc_02272E2C            ; 02272C8C 6600000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02272C90 f880bde8
.loc_02272C94:
	add      r1, r6, #0x64            ; 02272C94 641086e2
	cmp      r0, r1                   ; 02272C98 010050e1
	beq      .loc_02272E90            ; 02272C9C 7b00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02272CA0 f880bde8
.loc_02272CA4:
	ldr      r4, [pc, #0x45c]         ; 02272CA4 5c449fe5
	cmp      r0, r4                   ; 02272CA8 040050e1
	bgt      .loc_02272CE0            ; 02272CAC 0b0000ca
	bge      .loc_02272FF0            ; 02272CB0 ce0000aa
	sub      r1, r4, #0x384           ; 02272CB4 e11f44e2
	cmp      r0, r1                   ; 02272CB8 010050e1
	bgt      .loc_02272CD0            ; 02272CBC 030000ca
	bge      .loc_02272F5C            ; 02272CC0 a50000aa
	cmp      r0, #0xfa0               ; 02272CC4 fa0e50e3
	beq      .loc_02272F24            ; 02272CC8 9500000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02272CCC f880bde8
.loc_02272CD0:
	sub      r1, r4, #0x320           ; 02272CD0 321e44e2
	cmp      r0, r1                   ; 02272CD4 010050e1
	beq      .loc_02272FC4            ; 02272CD8 b900000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02272CDC f880bde8
.loc_02272CE0:
	add      r1, r4, #0xc8            ; 02272CE0 c81084e2
	cmp      r0, r1                   ; 02272CE4 010050e1
	bgt      .loc_02272D00            ; 02272CE8 040000ca
	bge      .loc_02273070            ; 02272CEC df0000aa
	add      r1, r4, #0x64            ; 02272CF0 641084e2
	cmp      r0, r1                   ; 02272CF4 010050e1
	beq      .loc_02273028            ; 02272CF8 ca00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02272CFC f880bde8
.loc_02272D00:
	add      r1, r4, #0x3e8           ; 02272D00 fa1f84e2
	cmp      r0, r1                   ; 02272D04 010050e1
	bgt      .loc_02272D14            ; 02272D08 010000ca
	beq      .loc_0227309C            ; 02272D0C e200000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02272D10 f880bde8
.loc_02272D14:
	ldr      r1, [pc, #0x3f0]         ; 02272D14 f0139fe5
	cmp      r0, r1                   ; 02272D18 010050e1
	beq      .loc_022730C0            ; 02272D1C e700000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02272D20 f880bde8
.loc_02272D24:
	mov      r0, #0xe                 ; 02272D24 0e00a0e3
	bl       ModeChange               ; 02272D28 7743f8eb
	; func pointer
	ldr      r0, [pc, #0x3dc]         ; 02272D2C dc039fe5
	mov      r1, r5                   ; 02272D30 0510a0e1
	bl       Sub_02266F80             ; 02272D34 91d0ffeb
	mov      r0, r5                   ; 02272D38 0500a0e1
	bl       Sub_02273124             ; 02272D3C f80000eb
	mov      r1, r7                   ; 02272D40 0710a0e1
	mov      r0, #3                   ; 02272D44 0300a0e3
	mov      r2, r1                   ; 02272D48 0120a0e1
	sub      r3, r1, #1               ; 02272D4C 013041e2
	bl       ScreenEffectStart        ; 02272D50 a51af8eb
	mov      r0, #0x3e8               ; 02272D54 fa0fa0e3
	str      r0, [r5, #0x1c]          ; 02272D58 1c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02272D5C f880bde8
.loc_02272D60:
	mov      r0, #3                   ; 02272D60 0300a0e3
	bl       ScreenEffectIsIdle       ; 02272D64 ed1af8eb
	cmp      r0, #0                   ; 02272D68 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02272D6C f880bd08
	bl       Sub_02266FA8             ; 02272D70 8cd0ffeb
	cmp      r0, #0                   ; 02272D74 000050e3
	strne    r4, [r5, #0x1c]          ; 02272D78 1c408515
	popne    {r3, r4, r5, r6, r7, pc} ; 02272D7C f880bd18
	bl       Sub_02266F0C             ; 02272D80 61d0ffeb
	cmp      r0, #0                   ; 02272D84 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02272D88 f880bd18
	ldr      r0, [pc, #0x380]         ; 02272D8C 80039fe5
	bl       Sub_02266FFC             ; 02272D90 99d0ffeb
	cmp      r0, #0                   ; 02272D94 000050e3
	ldrne    r0, [pc, #0x360]         ; 02272D98 60039f15
	strne    r0, [r5, #0x1c]          ; 02272D9C 1c008515
	pop      {r3, r4, r5, r6, r7, pc} ; 02272DA0 f880bde8
.loc_02272DA4:
	bl       Sub_02266FA8             ; 02272DA4 7fd0ffeb
	cmp      r0, #0                   ; 02272DA8 000050e3
	strne    r4, [r5, #0x1c]          ; 02272DAC 1c408515
	popne    {r3, r4, r5, r6, r7, pc} ; 02272DB0 f880bd18
	bl       Sub_02266F0C             ; 02272DB4 54d0ffeb
	cmp      r0, #0                   ; 02272DB8 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02272DBC f880bd18
	bl       Sub_02267038             ; 02272DC0 9cd0ffeb
	ldr      r1, [pc, #0x348]         ; 02272DC4 48139fe5
	cmp      r0, r1                   ; 02272DC8 010050e1
	popne    {r3, r4, r5, r6, r7, pc} ; 02272DCC f880bd18
	bl       Sub_02267054             ; 02272DD0 9fd0ffeb
	mov      r0, #0x7d0               ; 02272DD4 7d0ea0e3
	str      r0, [r5, #0x1c]          ; 02272DD8 1c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02272DDC f880bde8
.loc_02272DE0:
	mov      r0, #0x5f                ; 02272DE0 5f00a0e3
	bl       Sub_0226AE7C             ; 02272DE4 24e0ffeb
	mov      r4, #0x3c                ; 02272DE8 3c40a0e3
	ldr      r1, [r5, #0x38]          ; 02272DEC 381095e5
	mov      r2, r4                   ; 02272DF0 0420a0e1
	bl       MsgExpandEscapes         ; 02272DF4 d1c6f8eb
	bl       Sub_02111110             ; 02272DF8 c478faeb
	; ptr 0x02274B6C
	ldr      r0, [pc, #0x314]         ; 02272DFC 14039fe5
	bl       Sub_02111140             ; 02272E00 ce78faeb
	mov      r0, r7                   ; 02272E04 0700a0e1
	ldr      r1, [r5, #0x38]          ; 02272E08 381095e5
	mov      r2, r0                   ; 02272E0C 0020a0e1
	str      r1, [sp]                 ; 02272E10 00108de5
	mov      r1, r0                   ; 02272E14 0010a0e1
	mov      r3, r0                   ; 02272E18 0030a0e1
	bl       Sub_021111B0             ; 02272E1C e378faeb
	rsb      r0, r4, #0x870           ; 02272E20 870e64e2
	str      r0, [r5, #0x1c]          ; 02272E24 1c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02272E28 f880bde8
.loc_02272E2C:
	bl       Sub_02266FA8             ; 02272E2C 5dd0ffeb
	cmp      r0, #0                   ; 02272E30 000050e3
	strne    r4, [r5, #0x1c]          ; 02272E34 1c408515
	popne    {r3, r4, r5, r6, r7, pc} ; 02272E38 f880bd18
	bl       SaveSub_02111320         ; 02272E3C 3779faeb
	cmp      r0, #0                   ; 02272E40 000050e3
	streq    r7, [r5, #0x48]          ; 02272E44 48708505
	streq    r7, [r5, #0x44]          ; 02272E48 44708505
	streq    r6, [r5, #0x1c]          ; 02272E4C 1c608505
	pop      {r3, r4, r5, r6, r7, pc} ; 02272E50 f880bde8
.loc_02272E54:
	bl       Sub_02266FA8             ; 02272E54 53d0ffeb
	cmp      r0, #0                   ; 02272E58 000050e3
	strne    r4, [r5, #0x1c]          ; 02272E5C 1c408515
	popne    {r3, r4, r5, r6, r7, pc} ; 02272E60 f880bd18
	bl       Sub_02266F0C             ; 02272E64 28d0ffeb
	cmp      r0, #0                   ; 02272E68 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02272E6C f880bd18
	ldr      r0, [r5, #0x44]          ; 02272E70 440095e5
	ldr      r1, [r5, #0x3c]          ; 02272E74 3c1095e5
	mov      r2, #0x1d8               ; 02272E78 762fa0e3
	mla      r1, r0, r2, r1           ; 02272E7C 901221e0
	bl       Sub_02266EC4             ; 02272E80 0fd0ffeb
	add      r0, r6, #0x64            ; 02272E84 640086e2
	str      r0, [r5, #0x1c]          ; 02272E88 1c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02272E8C f880bde8
.loc_02272E90:
	bl       Sub_02266FA8             ; 02272E90 44d0ffeb
	cmp      r0, #0                   ; 02272E94 000050e3
	strne    r4, [r5, #0x1c]          ; 02272E98 1c408515
	popne    {r3, r4, r5, r6, r7, pc} ; 02272E9C f880bd18
	bl       Sub_02266F0C             ; 02272EA0 19d0ffeb
	cmp      r0, #0                   ; 02272EA4 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02272EA8 f880bd18
	ldr      r0, [r5, #0x48]          ; 02272EAC 480095e5
	cmp      r0, #0                   ; 02272EB0 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02272EB4 f880bd08
	ldr      r0, [r5, #0x44]          ; 02272EB8 440095e5
	bl       Sub_02266FFC             ; 02272EBC 4ed0ffeb
	cmp      r0, #0                   ; 02272EC0 000050e3
	movne    r0, #0x960               ; 02272EC4 960ea013
	strne    r0, [r5, #0x1c]          ; 02272EC8 1c008515
	pop      {r3, r4, r5, r6, r7, pc} ; 02272ECC f880bde8
.loc_02272ED0:
	bl       Sub_02266FA8             ; 02272ED0 34d0ffeb
	cmp      r0, #0                   ; 02272ED4 000050e3
	strne    r4, [r5, #0x1c]          ; 02272ED8 1c408515
	popne    {r3, r4, r5, r6, r7, pc} ; 02272EDC f880bd18
	bl       Sub_02266F0C             ; 02272EE0 09d0ffeb
	cmp      r0, #0                   ; 02272EE4 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02272EE8 f880bd18
	bl       Sub_02267038             ; 02272EEC 51d0ffeb
	ldr      r1, [r5, #0x44]          ; 02272EF0 441095e5
	cmp      r1, r0                   ; 02272EF4 000051e1
	popne    {r3, r4, r5, r6, r7, pc} ; 02272EF8 f880bd18
	str      r7, [r5, #0x48]          ; 02272EFC 487085e5
	ldr      r0, [r5, #0x44]          ; 02272F00 440095e5
	add      r0, r0, #1               ; 02272F04 010080e2
	str      r0, [r5, #0x44]          ; 02272F08 440085e5
	cmp      r0, #0xc                 ; 02272F0C 0c0050e3
	moveq    r0, #0xfa0               ; 02272F10 fa0ea003
	streq    r0, [r5, #0x1c]          ; 02272F14 1c008505
	ldrne    r0, [pc, #0x1e4]         ; 02272F18 e4019f15
	strne    r0, [r5, #0x1c]          ; 02272F1C 1c008515
	pop      {r3, r4, r5, r6, r7, pc} ; 02272F20 f880bde8
.loc_02272F24:
	bl       Sub_02266FA8             ; 02272F24 1fd0ffeb
	cmp      r0, #0                   ; 02272F28 000050e3
	addne    r0, r4, #0x3e8           ; 02272F2C fa0f8412
	strne    r0, [r5, #0x1c]          ; 02272F30 1c008515
	popne    {r3, r4, r5, r6, r7, pc} ; 02272F34 f880bd18
	bl       Sub_02266F0C             ; 02272F38 f3cfffeb
	cmp      r0, #0                   ; 02272F3C 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02272F40 f880bd18
	ldr      r0, [pc, #0x1d0]         ; 02272F44 d0019fe5
	bl       Sub_02266FFC             ; 02272F48 2bd0ffeb
	cmp      r0, #0                   ; 02272F4C 000050e3
	subne    r0, r4, #0x384           ; 02272F50 e10f4412
	strne    r0, [r5, #0x1c]          ; 02272F54 1c008515
	pop      {r3, r4, r5, r6, r7, pc} ; 02272F58 f880bde8
.loc_02272F5C:
	bl       Sub_02266FA8             ; 02272F5C 11d0ffeb
	cmp      r0, #0                   ; 02272F60 000050e3
	addne    r0, r4, #0x3e8           ; 02272F64 fa0f8412
	strne    r0, [r5, #0x1c]          ; 02272F68 1c008515
	popne    {r3, r4, r5, r6, r7, pc} ; 02272F6C f880bd18
	bl       Sub_02266F0C             ; 02272F70 e5cfffeb
	cmp      r0, #0                   ; 02272F74 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02272F78 f880bd18
	bl       Sub_02267038             ; 02272F7C 2dd0ffeb
	ldr      r1, [pc, #0x194]         ; 02272F80 94119fe5
	cmp      r0, r1                   ; 02272F84 010050e1
	popne    {r3, r4, r5, r6, r7, pc} ; 02272F88 f880bd18
	bl       Sub_02267054             ; 02272F8C 30d0ffeb
	mov      r0, #0x60                ; 02272F90 6000a0e3
	bl       Sub_0226AE7C             ; 02272F94 b8dfffeb
	ldr      r1, [r5, #0x38]          ; 02272F98 381095e5
	mov      r2, #0x3c                ; 02272F9C 3c20a0e3
	bl       MsgExpandEscapes         ; 02272FA0 66c6f8eb
	mov      r0, #0xb4                ; 02272FA4 b400a0e3
	bl       Thunk_02111190           ; 02272FA8 7878faeb
	ldr      r0, [r5, #0x38]          ; 02272FAC 380095e5
	bl       Sub_02111370             ; 02272FB0 ee78faeb
	bl       Sub_021113B0             ; 02272FB4 fd78faeb
	sub      r0, r4, #0x320           ; 02272FB8 320e44e2
	str      r0, [r5, #0x1c]          ; 02272FBC 1c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02272FC0 f880bde8
.loc_02272FC4:
	bl       Sub_02266FA8             ; 02272FC4 f7cfffeb
	cmp      r0, #0                   ; 02272FC8 000050e3
	addne    r0, r4, #0x3e8           ; 02272FCC fa0f8412
	strne    r0, [r5, #0x1c]          ; 02272FD0 1c008515
	popne    {r3, r4, r5, r6, r7, pc} ; 02272FD4 f880bd18
	bl       Sub_02111348             ; 02272FD8 da78faeb
	cmp      r0, #0                   ; 02272FDC 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02272FE0 f880bd08
	bl       Sub_0211129C             ; 02272FE4 ac78faeb
	str      r4, [r5, #0x1c]          ; 02272FE8 1c4085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02272FEC f880bde8
.loc_02272FF0:
	bl       Sub_02266FA8             ; 02272FF0 eccfffeb
	cmp      r0, #0                   ; 02272FF4 000050e3
	addne    r0, r4, #0x3e8           ; 02272FF8 fa0f8412
	strne    r0, [r5, #0x1c]          ; 02272FFC 1c008515
	popne    {r3, r4, r5, r6, r7, pc} ; 02273000 f880bd18
	bl       Sub_02266F0C             ; 02273004 c0cfffeb
	cmp      r0, #0                   ; 02273008 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0227300C f880bd18
	ldr      r0, [pc, #0x108]         ; 02273010 08019fe5
	bl       Sub_02266FFC             ; 02273014 f8cfffeb
	cmp      r0, #0                   ; 02273018 000050e3
	addne    r0, r4, #0x64            ; 0227301C 64008412
	strne    r0, [r5, #0x1c]          ; 02273020 1c008515
	pop      {r3, r4, r5, r6, r7, pc} ; 02273024 f880bde8
.loc_02273028:
	bl       Sub_02266FA8             ; 02273028 decfffeb
	cmp      r0, #0                   ; 0227302C 000050e3
	addne    r0, r4, #0x3e8           ; 02273030 fa0f8412
	strne    r0, [r5, #0x1c]          ; 02273034 1c008515
	popne    {r3, r4, r5, r6, r7, pc} ; 02273038 f880bd18
	bl       Sub_02266F0C             ; 0227303C b2cfffeb
	cmp      r0, #0                   ; 02273040 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02273044 f880bd18
	bl       Sub_02267038             ; 02273048 facfffeb
	ldr      r1, [pc, #0xcc]          ; 0227304C cc109fe5
	cmp      r0, r1                   ; 02273050 010050e1
	popne    {r3, r4, r5, r6, r7, pc} ; 02273054 f880bd18
	bl       Sub_02267054             ; 02273058 fdcfffeb
	mov      r0, #0x1e                ; 0227305C 1e00a0e3
	str      r0, [r5, #0x30]          ; 02273060 300085e5
	add      r0, r4, #0xc8            ; 02273064 c80084e2
	str      r0, [r5, #0x1c]          ; 02273068 1c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0227306C f880bde8
.loc_02273070:
	bl       Sub_02266FA8             ; 02273070 cccfffeb
	cmp      r0, #0                   ; 02273074 000050e3
	addne    r0, r4, #0x3e8           ; 02273078 fa0f8412
	strne    r0, [r5, #0x1c]          ; 0227307C 1c008515
	popne    {r3, r4, r5, r6, r7, pc} ; 02273080 f880bd18
	ldr      r0, [r5, #0x30]          ; 02273084 300095e5
	subs     r0, r0, #1               ; 02273088 010050e2
	str      r0, [r5, #0x30]          ; 0227308C 300085e5
	addmi    r0, r4, #0x3e8           ; 02273090 fa0f8442
	strmi    r0, [r5, #0x1c]          ; 02273094 1c008545
	pop      {r3, r4, r5, r6, r7, pc} ; 02273098 f880bde8
.loc_0227309C:
	bl       Sub_0211129C             ; 0227309C 7e78faeb
	mov      r2, r7                   ; 022730A0 0720a0e1
	sub      r3, r2, #1               ; 022730A4 013042e2
	mov      r0, #3                   ; 022730A8 0300a0e3
	mov      r1, #1                   ; 022730AC 0110a0e3
	bl       ScreenEffectStart        ; 022730B0 cd19f8eb
	ldr      r0, [pc, #0x50]          ; 022730B4 50009fe5
	str      r0, [r5, #0x1c]          ; 022730B8 1c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022730BC f880bde8
.loc_022730C0:
	mov      r0, #3                   ; 022730C0 0300a0e3
	bl       ScreenEffectIsIdle       ; 022730C4 151af8eb
	cmp      r0, #0                   ; 022730C8 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 022730CC f880bd08
	mov      r0, r5                   ; 022730D0 0500a0e1
	bl       Sub_02273288             ; 022730D4 6b0000eb
	mov      r0, r7                   ; 022730D8 0700a0e1
	ldr      r2, [r5, #0x20]          ; 022730DC 202095e5
	mov      r1, r0                   ; 022730E0 0010a0e1
	str      r0, [r2]                 ; 022730E4 000082e5
	bl       Sub_02266F80             ; 022730E8 a4cfffeb
	bl       Display_02083B54         ; 022730EC 9842f8eb
	mov      r0, r5                   ; 022730F0 0500a0e1
	bl       TaskDelete               ; 022730F4 0718f8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 022730F8 f880bde8
	.word    0x00001770          ; 022730FC
	.word    0x0000044C          ; 02273100
	.word    0x00000898          ; 02273104
	.word    0x00001388          ; 02273108
	.word    0x000017D4          ; 0227310C
	; func pointer -> Sub_02272B9C
	.word    0x02272B9C          ; 02273110
	.word    0x0000270F          ; 02273114
	.word    0x02274B6C          ; 02273118
	.word    0x0000270E          ; 0227311C
	.word    0x0000270D          ; 02273120


Sub_02273124::
; General logic (not yet identified)
; arm at 0x02273124, 0x164 bytes
; calls: Sub_0226AFD0, Sub_02269FF0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02273124 70402de9
	sub      sp, sp, #0x38            ; 02273128 38d04de2
	; ptr 0x02274B70
	ldr      r1, [pc, #0x148]         ; 0227312C 48119fe5
	add      r3, sp, #0x2c            ; 02273130 2c308de2
	mov      r4, r0                   ; 02273134 0040a0e1
	ldm      r1, {r0, r1, r2}         ; 02273138 070091e8
	stm      r3, {r0, r1, r2}         ; 0227313C 070083e8
	ldr      r0, [pc, #0x138]         ; 02273140 38019fe5
	mov      r1, #0x7a                ; 02273144 7a10a0e3
	ldr      r0, [r0]                 ; 02273148 000090e5
	mov      r2, #4                   ; 0227314C 0420a0e3
	bl       HeapAlloc                ; 02273150 5dd5f6eb
	movs     r5, r0                   ; 02273154 0050b0e1
	beq      .loc_02273160            ; 02273158 0000000a
	bl       AllocCountInc            ; 0227315C ed1bf8eb
.loc_02273160:
	mov      r6, #0                   ; 02273160 0060a0e3
	mov      r0, r5                   ; 02273164 0500a0e1
	mov      r1, r6                   ; 02273168 0610a0e1
	mov      r2, #0x7a                ; 0227316C 7a20a0e3
	str      r5, [r4, #0x38]          ; 02273170 385084e5
	bl       MiCpuFill8               ; 02273174 8353f6eb
	bl       Sub_0226AFD0             ; 02273178 94dfffeb
	mov      r1, r0                   ; 0227317C 0010a0e1
	mov      r0, r6                   ; 02273180 0600a0e1
	bl       MsgNameSlotSet           ; 02273184 ecc7f8eb
	mov      r0, #0x61                ; 02273188 6100a0e3
	str      r0, [sp, #8]             ; 0227318C 08008de5
	str      r6, [sp, #0xc]           ; 02273190 0c608de5
	str      r6, [sp, #0x10]          ; 02273194 10608de5
	strb     r6, [sp, #0x20]          ; 02273198 2060cde5
	strb     r6, [sp, #0x21]          ; 0227319C 2160cde5
	add      r1, sp, #8               ; 022731A0 08108de2
	mov      r5, #1                   ; 022731A4 0150a0e3
	str      r1, [sp]                 ; 022731A8 00108de5
	mov      r0, #0xa6                ; 022731AC a600a0e3
	mov      r1, r5                   ; 022731B0 0510a0e1
	mov      r2, r6                   ; 022731B4 0620a0e1
	mov      r3, r6                   ; 022731B8 0630a0e1
	bl       ObjCreate                ; 022731BC fa45f8eb
	str      r0, [r4, #0x24]          ; 022731C0 240084e5
	add      r0, sp, #0x2c            ; 022731C4 2c008de2
	mov      r1, r0                   ; 022731C8 0010a0e1
	bl       Sub_021061D0             ; 022731CC ff4bfaeb
	str      r0, [r4, #0x28]          ; 022731D0 280084e5
	sub      r1, r5, #2               ; 022731D4 021045e2
	str      r6, [sp]                 ; 022731D8 00608de5
	mov      r0, r5                   ; 022731DC 0500a0e1
	mov      r3, r5                   ; 022731E0 0530a0e1
	mov      r2, r1                   ; 022731E4 0120a0e1
	str      r6, [sp, #4]             ; 022731E8 04608de5
	bl       Sub_02269FF0             ; 022731EC 7fdbffeb
	ldr      r0, [pc, #0x88]          ; 022731F0 88009fe5
	ldr      r1, [pc, #0x88]          ; 022731F4 88109fe5
	ldr      r0, [r0]                 ; 022731F8 000090e5
	mov      r2, #4                   ; 022731FC 0420a0e3
	bl       HeapAlloc                ; 02273200 31d5f6eb
	movs     r6, r0                   ; 02273204 0060b0e1
	beq      .loc_02273210            ; 02273208 0000000a
	bl       AllocCountInc            ; 0227320C c11bf8eb
.loc_02273210:
	ldr      r5, [pc, #0x6c]          ; 02273210 6c509fe5
	mov      r0, r6                   ; 02273214 0600a0e1
	mov      r2, r5                   ; 02273218 0520a0e1
	mov      r1, #0                   ; 0227321C 0010a0e3
	str      r6, [r4, #0x3c]          ; 02273220 3c6084e5
	bl       MiCpuFill8               ; 02273224 5753f6eb
	ldr      r0, [pc, #0x50]          ; 02273228 50009fe5
	mov      r1, r5                   ; 0227322C 0510a0e1
	ldr      r0, [r0]                 ; 02273230 000090e5
	mov      r2, #4                   ; 02273234 0420a0e3
	bl       HeapAlloc                ; 02273238 23d5f6eb
	movs     r6, r0                   ; 0227323C 0060b0e1
	beq      .loc_02273248            ; 02273240 0000000a
	bl       AllocCountInc            ; 02273244 b31bf8eb
.loc_02273248:
	ldr      r5, [pc, #0x34]          ; 02273248 34509fe5
	mov      r0, r6                   ; 0227324C 0600a0e1
	mov      r2, r5                   ; 02273250 0520a0e1
	mov      r1, #0                   ; 02273254 0010a0e3
	str      r6, [r4, #0x40]          ; 02273258 406084e5
	bl       MiCpuFill8               ; 0227325C 4953f6eb
	ldr      r0, [r4, #0x34]          ; 02273260 340094e5
	ldr      r1, [r4, #0x3c]          ; 02273264 3c1094e5
	ldr      r0, [r0]                 ; 02273268 000090e5
	sub      r2, r5, #8               ; 0227326C 082045e2
	bl       MiCpuCopy8               ; 02273270 a253f6eb
	add      sp, sp, #0x38            ; 02273274 38d08de2
	pop      {r4, r5, r6, pc}         ; 02273278 7080bde8
	.word    0x02274B70          ; 0227327C
	.word    0x02173614          ; 02273280
	.word    0x00001624          ; 02273284


Sub_02273288::
; General logic (not yet identified)
; arm at 0x02273288, 0xB4 bytes
; calls: Sub_02266FA8, Sub_0226A0C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02273288 38402de9
	mov      r4, r0                   ; 0227328C 0040a0e1
	bl       Sub_02266FA8             ; 02273290 44cfffeb
	cmp      r0, #0                   ; 02273294 000050e3
	bne      .loc_022732B0            ; 02273298 0400001a
	ldr      r1, [r4, #0x34]          ; 0227329C 341094e5
	ldr      r0, [r4, #0x40]          ; 022732A0 400094e5
	ldr      r2, [pc, #0x88]          ; 022732A4 88209fe5
	add      r1, r1, #4               ; 022732A8 041081e2
	bl       MiCpuCopy8               ; 022732AC 9353f6eb
.loc_022732B0:
	ldr      r5, [r4, #0x3c]          ; 022732B0 3c5094e5
	cmp      r5, #0                   ; 022732B4 000055e3
	beq      .loc_022732C0            ; 022732B8 0000000a
	bl       AllocCountDec            ; 022732BC 9b1bf8eb
.loc_022732C0:
	ldr      r0, [pc, #0x70]          ; 022732C0 70009fe5
	mov      r1, r5                   ; 022732C4 0510a0e1
	ldr      r0, [r0]                 ; 022732C8 000090e5
	bl       HeapFree                 ; 022732CC 0ad5f6eb
	ldr      r5, [r4, #0x40]          ; 022732D0 405094e5
	cmp      r5, #0                   ; 022732D4 000055e3
	beq      .loc_022732E0            ; 022732D8 0000000a
	bl       AllocCountDec            ; 022732DC 931bf8eb
.loc_022732E0:
	ldr      r0, [pc, #0x50]          ; 022732E0 50009fe5
	mov      r1, r5                   ; 022732E4 0510a0e1
	ldr      r0, [r0]                 ; 022732E8 000090e5
	bl       HeapFree                 ; 022732EC 02d5f6eb
	ldr      r5, [r4, #0x38]          ; 022732F0 385094e5
	cmp      r5, #0                   ; 022732F4 000055e3
	beq      .loc_0227331C            ; 022732F8 0700000a
	beq      .loc_02273304            ; 022732FC 0000000a
	bl       AllocCountDec            ; 02273300 8a1bf8eb
.loc_02273304:
	ldr      r0, [pc, #0x2c]          ; 02273304 2c009fe5
	mov      r1, r5                   ; 02273308 0510a0e1
	ldr      r0, [r0]                 ; 0227330C 000090e5
	bl       HeapFree                 ; 02273310 f9d4f6eb
	mov      r0, #0                   ; 02273314 0000a0e3
	str      r0, [r4, #0x38]          ; 02273318 380084e5
.loc_0227331C:
	ldr      r0, [r4, #0x24]          ; 0227331C 240094e5
	bl       ObjDestroy               ; 02273320 9f46f8eb
	bl       Sub_0226A0C4             ; 02273324 66dbffeb
	ldr      r0, [r4, #0x28]          ; 02273328 280094e5
	bl       Sub_02106358             ; 0227332C 094cfaeb
	pop      {r3, r4, r5, pc}         ; 02273330 3880bde8
	.word    0x0000161C          ; 02273334
	.word    0x02173614          ; 02273338


NetSub_0227333C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0227333C, 0x2C4 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0227333C 38402de9
	cmp      r0, #0                   ; 02273340 000050e3
	blt      .loc_02273390            ; 02273344 110000ba
	moveq    r0, #0x85                ; 02273348 8500a003
	popeq    {r3, r4, r5, pc}         ; 0227334C 3880bd08
	cmp      r0, #1                   ; 02273350 010050e3
	moveq    r0, #0x85                ; 02273354 8500a003
	popeq    {r3, r4, r5, pc}         ; 02273358 3880bd08
	cmp      r0, #2                   ; 0227335C 020050e3
	moveq    r0, #0x85                ; 02273360 8500a003
	popeq    {r3, r4, r5, pc}         ; 02273364 3880bd08
	cmp      r0, #3                   ; 02273368 030050e3
	moveq    r0, #0x86                ; 0227336C 8600a003
	popeq    {r3, r4, r5, pc}         ; 02273370 3880bd08
	cmp      r0, #4                   ; 02273374 040050e3
	moveq    r0, #0x87                ; 02273378 8700a003
	popeq    {r3, r4, r5, pc}         ; 0227337C 3880bd08
	cmp      r0, #5                   ; 02273380 050050e3
	moveq    r0, #0x88                ; 02273384 8800a003
	movne    r0, #0x85                ; 02273388 8500a013
	pop      {r3, r4, r5, pc}         ; 0227338C 3880bde8
.loc_02273390:
	rsb      ip, r0, #0               ; 02273390 00c060e2
	ldr      r4, [pc, #0x234]         ; 02273394 34429fe5
	lsr      r5, ip, #0x1f            ; 02273398 ac5fa0e1
	smull    r0, r3, r4, ip           ; 0227339C 940cc3e0
	ldr      lr, [pc, #0x22c]         ; 022733A0 2ce29fe5
	smull    r2, r0, r4, ip           ; 022733A4 942cc0e0
	smull    r4, r2, lr, ip           ; 022733A8 9e4cc2e0
	add      r2, r5, r2, asr #6       ; 022733AC 422385e0
	add      r3, r5, r3, asr #5       ; 022733B0 c33285e0
	mov      lr, #0x64                ; 022733B4 64e0a0e3
	smull    r3, r4, lr, r3           ; 022733B8 9e33c4e0
	cmp      r2, #0x14                ; 022733BC 140052e3
	add      r0, r5, r0, asr #5       ; 022733C0 c00285e0
	sub      r3, ip, r3               ; 022733C4 03304ce0
	mov      r5, #0                   ; 022733C8 0050a0e3
	bne      .loc_022733EC            ; 022733CC 0600001a
	ldr      lr, [pc, #0x200]         ; 022733D0 00e29fe5
	cmp      ip, lr                   ; 022733D4 0e005ce1
	addne    r4, lr, #7               ; 022733D8 07408e12
	cmpne    ip, r4                   ; 022733DC 04005c11
	addne    r4, lr, #9               ; 022733E0 09408e12
	cmpne    ip, r4                   ; 022733E4 04005c11
	movne    r5, #1                   ; 022733E8 0150a013
.loc_022733EC:
	sub      r4, r0, #0x208           ; 022733EC 824f40e2
	cmp      r4, #2                   ; 022733F0 020054e3
	bhi      .loc_0227341C            ; 022733F4 0800008a
	cmp      r3, #0                   ; 022733F8 000053e3
	blt      .loc_02273408            ; 022733FC 010000ba
	cmp      r3, #3                   ; 02273400 030053e3
	ble      .loc_0227341C            ; 02273404 040000da
.loc_02273408:
	cmp      r3, #0xa                 ; 02273408 0a0053e3
	blt      .loc_02273418            ; 0227340C 010000ba
	cmp      r3, #0xc                 ; 02273410 0c0053e3
	ble      .loc_0227341C            ; 02273414 000000da
.loc_02273418:
	mov      r5, #1                   ; 02273418 0150a0e3
.loc_0227341C:
	ldr      r4, [pc, #0x1b8]         ; 0227341C b8419fe5
	cmp      r0, r4                   ; 02273420 040050e1
	beq      .loc_02273438            ; 02273424 0300000a
	ldr      r4, [pc, #0x1b0]         ; 02273428 b0419fe5
	add      r4, r0, r4               ; 0227342C 044080e0
	cmp      r4, #2                   ; 02273430 020054e3
	bhi      .loc_0227343C            ; 02273434 0000008a
.loc_02273438:
	mov      r5, #1                   ; 02273438 0150a0e3
.loc_0227343C:
	cmp      r5, #0                   ; 0227343C 000055e3
	movne    r0, #0x77                ; 02273440 7700a013
	popne    {r3, r4, r5, pc}         ; 02273444 3880bd18
	ldr      r4, [pc, #0x188]         ; 02273448 88419fe5
	mov      r5, #0                   ; 0227344C 0050a0e3
	cmp      ip, r4                   ; 02273450 04005ce1
	cmpne    r2, #0x17                ; 02273454 17005213
	moveq    r5, #1                   ; 02273458 0150a003
	cmp      r5, #0                   ; 0227345C 000055e3
	movne    r0, #0x78                ; 02273460 7800a013
	popne    {r3, r4, r5, pc}         ; 02273464 3880bd18
	ldr      r4, [pc, #0x174]         ; 02273468 74419fe5
	mov      r5, #0                   ; 0227346C 0050a0e3
	cmp      ip, r4                   ; 02273470 04005ce1
	moveq    r5, #1                   ; 02273474 0150a003
	cmp      r5, #0                   ; 02273478 000055e3
	movne    r0, #0x79                ; 0227347C 7900a013
	popne    {r3, r4, r5, pc}         ; 02273480 3880bd18
	ldr      r4, [pc, #0x15c]         ; 02273484 5c419fe5
	mov      r5, #0                   ; 02273488 0050a0e3
	cmp      ip, r4                   ; 0227348C 04005ce1
	moveq    r5, #1                   ; 02273490 0150a003
	cmp      r5, #0                   ; 02273494 000055e3
	movne    r0, #0x7a                ; 02273498 7a00a013
	popne    {r3, r4, r5, pc}         ; 0227349C 3880bd18
	mov      r4, #0                   ; 022734A0 0040a0e3
	cmp      r0, #0x1f4               ; 022734A4 7d0f50e3
	moveq    r4, #1                   ; 022734A8 0140a003
	cmp      r4, #0                   ; 022734AC 000054e3
	movne    r0, #0x7b                ; 022734B0 7b00a013
	popne    {r3, r4, r5, pc}         ; 022734B4 3880bd18
	ldr      lr, [pc, #0x12c]         ; 022734B8 2ce19fe5
	mov      r5, #0                   ; 022734BC 0050a0e3
	cmp      r0, lr                   ; 022734C0 0e0050e1
	addne    r4, lr, #1               ; 022734C4 01408e12
	cmpne    r0, r4                   ; 022734C8 04005011
	addne    r4, lr, #3               ; 022734CC 03408e12
	cmpne    r0, r4                   ; 022734D0 04005011
	moveq    r5, #1                   ; 022734D4 0150a003
	cmp      r5, #0                   ; 022734D8 000055e3
	movne    r0, #0x7c                ; 022734DC 7c00a013
	popne    {r3, r4, r5, pc}         ; 022734E0 3880bd18
	mov      r4, #0                   ; 022734E4 0040a0e3
	cmp      r0, #0x200               ; 022734E8 020c50e3
	moveq    r4, #1                   ; 022734EC 0140a003
	cmp      r4, #0                   ; 022734F0 000054e3
	movne    r0, #0x7d                ; 022734F4 7d00a013
	popne    {r3, r4, r5, pc}         ; 022734F8 3880bd18
	cmp      r0, #0x208               ; 022734FC 820f50e3
	ldrne    r4, [pc, #0xe8]          ; 02273500 e8409f15
	mov      r5, #0                   ; 02273504 0050a0e3
	cmpne    r0, r4                   ; 02273508 04005011
	addne    lr, r4, #1               ; 0227350C 01e08412
	cmpne    r0, lr                   ; 02273510 0e005011
	cmpne    r0, #0x20c               ; 02273514 830f5013
	addne    lr, r4, #4               ; 02273518 04e08412
	cmpne    r0, lr                   ; 0227351C 0e005011
	beq      .loc_02273530            ; 02273520 0200000a
	add      lr, r4, #6               ; 02273524 06e084e2
	cmp      r0, lr                   ; 02273528 0e0050e1
	bne      .loc_02273554            ; 0227352C 0800001a
.loc_02273530:
	cmp      r3, #0                   ; 02273530 000053e3
	blt      .loc_02273540            ; 02273534 010000ba
	cmp      r3, #3                   ; 02273538 030053e3
	ble      .loc_02273550            ; 0227353C 030000da
.loc_02273540:
	cmp      r3, #0xa                 ; 02273540 0a0053e3
	blt      .loc_02273554            ; 02273544 020000ba
	cmp      r3, #0xc                 ; 02273548 0c0053e3
	bgt      .loc_02273554            ; 0227354C 000000ca
.loc_02273550:
	mov      r5, #1                   ; 02273550 0150a0e3
.loc_02273554:
	cmp      r5, #0                   ; 02273554 000055e3
	movne    r0, #0x7e                ; 02273558 7e00a013
	popne    {r3, r4, r5, pc}         ; 0227355C 3880bd18
	ldr      r0, [pc, #0x8c]          ; 02273560 8c009fe5
	mov      r3, #0                   ; 02273564 0030a0e3
	cmp      ip, r0                   ; 02273568 00005ce1
	moveq    r3, #1                   ; 0227356C 0130a003
	cmp      r3, #0                   ; 02273570 000053e3
	movne    r0, #0x7f                ; 02273574 7f00a013
	popne    {r3, r4, r5, pc}         ; 02273578 3880bd18
	ldr      r0, [pc, #0x74]          ; 0227357C 74009fe5
	mov      r3, #0                   ; 02273580 0030a0e3
	cmp      ip, r0                   ; 02273584 00005ce1
	moveq    r3, #1                   ; 02273588 0130a003
	cmp      r3, #0                   ; 0227358C 000053e3
	movne    r0, #0x80                ; 02273590 8000a013
	popne    {r3, r4, r5, pc}         ; 02273594 3880bd18
	ldr      r0, [pc, #0x5c]          ; 02273598 5c009fe5
	mov      r3, #0                   ; 0227359C 0030a0e3
	cmp      ip, r0                   ; 022735A0 00005ce1
	moveq    r3, #1                   ; 022735A4 0130a003
	cmp      r3, #0                   ; 022735A8 000053e3
	movne    r0, #0x81                ; 022735AC 8100a013
	popne    {r3, r4, r5, pc}         ; 022735B0 3880bd18
	cmp      r1, #7                   ; 022735B4 070051e3
	moveq    r0, #0x84                ; 022735B8 8400a003
	popeq    {r3, r4, r5, pc}         ; 022735BC 3880bd08
	mov      r0, #0x83                ; 022735C0 8300a0e3
	cmp      r2, #0x1f                ; 022735C4 1f0052e3
	movne    r0, #0x82                ; 022735C8 8200a013
	pop      {r3, r4, r5, pc}         ; 022735CC 3880bde8
	.word    0x51EB851F          ; 022735D0
	.word    0x10624DD3          ; 022735D4
	.word    0x00004E85          ; 022735D8
	.word    0x0000020B          ; 022735DC
	.word    0xFFFFFDEE          ; 022735E0
	.word    0x00004E8C          ; 022735E4
	.word    0x00004E8E          ; 022735E8
	.word    0x000001FE          ; 022735EC
	.word    0x00000209          ; 022735F0
	.word    0x00013A2E          ; 022735F4
	.word    0x00013A2F          ; 022735F8
	.word    0x00013A30          ; 022735FC


Sub_02273600::
; Leaf function (calls nothing)
; arm at 0x02273600, 0x2C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02273600 38402de9
	ldr      r4, [sp, #0x10]          ; 02273604 10409de5
	mov      r5, r0                   ; 02273608 0050a0e1
	ldr      r1, [r4, #0x50]          ; 0227360C 501094e5
	mov      r0, r2                   ; 02273610 0200a0e1
	mov      r2, #0x1c                ; 02273614 1c20a0e3
	bl       MiCpuCopy8               ; 02273618 b852f6eb
	str      r5, [r4, #0x30]          ; 0227361C 305084e5
	mov      r0, #1                   ; 02273620 0100a0e3
	str      r0, [r4, #0x54]          ; 02273624 540084e5
	pop      {r3, r4, r5, pc}         ; 02273628 3880bde8


Sub_0227362C::
; Leaf function (calls nothing)
; arm at 0x0227362C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 0227362C 08c09fe5
	mov      r1, #0                   ; 02273630 0010a0e3
	mov      r2, #0x1c                ; 02273634 1c20a0e3
	bx       ip                       ; 02273638 1cff2fe1
	.word    0x02007F88          ; 0227363C


Sub_02273640::
; General logic (not yet identified)
; arm at 0x02273640, 0x48 bytes
; calls: Sub_022666F4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02273640 70402de9
	mov      r5, r1                   ; 02273644 0150a0e1
	mov      r4, #0                   ; 02273648 0040a0e3
	mov      r6, r0                   ; 0227364C 0060a0e1
	mov      r0, r5                   ; 02273650 0500a0e1
	mov      r1, r4                   ; 02273654 0410a0e1
	mov      r2, #0x1c                ; 02273658 1c20a0e3
	bl       MiCpuFill8               ; 0227365C 4952f6eb
	mov      r0, r6                   ; 02273660 0600a0e1
	mov      r1, r5                   ; 02273664 0510a0e1
	bl       Sub_022666F4             ; 02273668 21ccffeb
	bl       GetPlayerNamePtr         ; 0227366C 09e9f8eb
	add      r2, r5, #0xc             ; 02273670 0c2085e2
	mov      r1, r0                   ; 02273674 0010a0e1
	mov      r0, r4                   ; 02273678 0400a0e1
	mov      r3, #0x10                ; 0227367C 1030a0e3
	bl       Sub_020E9B74             ; 02273680 3bd9f9eb
	pop      {r4, r5, r6, pc}         ; 02273684 7080bde8


Sub_02273688::
; General logic (not yet identified)
; arm at 0x02273688, 0x78 bytes
; calls: Sub_0227362C, Sub_02273640
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02273688 f8402de9
	mov      r7, r0                   ; 0227368C 0070a0e1
	mov      r6, r1                   ; 02273690 0160a0e1
	; func pointer
	ldr      r0, [pc, #0x60]          ; 02273694 60009fe5
	mov      r1, #0x200               ; 02273698 021ca0e3
	bl       TaskCreate               ; 0227369C 6216f8eb
	mov      r5, r0                   ; 022736A0 0050a0e1
	mov      r4, #0                   ; 022736A4 0040a0e3
	str      r4, [r5, #0x1c]          ; 022736A8 1c4085e5
	str      r7, [r5, #0x20]          ; 022736AC 207085e5
	str      r4, [r5, #0x24]          ; 022736B0 244085e5
	bl       Sub_020AD398             ; 022736B4 37e7f8eb
	str      r0, [r5, #0x60]          ; 022736B8 600085e5
	sub      r0, r4, #1               ; 022736BC 010044e2
	str      r0, [r5, #0x28]          ; 022736C0 280085e5
	str      r0, [r5, #0x2c]          ; 022736C4 2c0085e5
	str      r0, [r5, #0x30]          ; 022736C8 300085e5
	mov      r0, r6                   ; 022736CC 0600a0e1
	str      r6, [r5, #0x50]          ; 022736D0 506085e5
	bl       Sub_0227362C             ; 022736D4 d4ffffeb
	add      r0, r5, #0x34            ; 022736D8 340085e2
	bl       Sub_0227362C             ; 022736DC d2ffffeb
	ldr      r0, [r5, #0x60]          ; 022736E0 600095e5
	add      r1, r5, #0x34            ; 022736E4 341085e2
	bl       Sub_02273640             ; 022736E8 d4ffffeb
	str      r4, [r5, #0x54]          ; 022736EC 544085e5
	ldr      r0, [r5, #0x20]          ; 022736F0 200095e5
	str      r4, [r0]                 ; 022736F4 004080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022736F8 f880bde8
	; func pointer -> Sub_02273700
	.word    0x02273700          ; 022736FC


Sub_02273700::
; General logic (not yet identified)
; arm at 0x02273700, 0x3D8 bytes
; calls: Sub_02266F0C, Sub_02266F44, Sub_02266F80, Sub_02273AD8, Sub_02266FA8, Sub_02266FFC, Sub_02267038, Sub_02267054 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02273700 f8402de9
	mov      r5, #0                   ; 02273704 0050a0e3
	ldr      r6, [pc, #0x3b8]         ; 02273708 b8639fe5
	bl       TaskGetCurrent           ; 0227370C 8b16f8eb
	mov      r7, r0                   ; 02273710 0070a0e1
	ldr      r0, [r7, #0x30]          ; 02273714 300097e5
	mvn      r4, #0                   ; 02273718 0040e0e3
	cmp      r0, r4                   ; 0227371C 040050e1
	beq      .loc_0227373C            ; 02273720 0500000a
	bl       Sub_02266F0C             ; 02273724 f8cdffeb
	cmp      r0, #0                   ; 02273728 000050e3
	bne      .loc_0227373C            ; 0227372C 0200001a
	ldr      r0, [r7, #0x30]          ; 02273730 300097e5
	bl       Sub_02266F44             ; 02273734 02ceffeb
	str      r4, [r7, #0x30]          ; 02273738 304087e5
.loc_0227373C:
	ldr      r0, [r7, #0x1c]          ; 0227373C 1c0097e5
	ldr      r4, [pc, #0x384]         ; 02273740 84439fe5
	cmp      r0, r4                   ; 02273744 040050e1
	bgt      .loc_022737A8            ; 02273748 160000ca
	bge      .loc_02273980            ; 0227374C 8b0000aa
	sub      r1, r4, #0x4b0           ; 02273750 4b1e44e2
	cmp      r0, r1                   ; 02273754 010050e1
	bgt      .loc_0227377C            ; 02273758 070000ca
	bge      .loc_02273884            ; 0227375C 480000aa
	cmp      r0, #0                   ; 02273760 000050e3
	bgt      .loc_02273770            ; 02273764 010000ca
	beq      .loc_02273804            ; 02273768 2500000a
	pop      {r3, r4, r5, r6, r7, pc} ; 0227376C f880bde8
.loc_02273770:
	cmp      r0, #0x3e8               ; 02273770 fa0f50e3
	beq      .loc_02273840            ; 02273774 3100000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02273778 f880bde8
.loc_0227377C:
	sub      r1, r4, #0xc8            ; 0227377C c81044e2
	cmp      r0, r1                   ; 02273780 010050e1
	bgt      .loc_02273798            ; 02273784 030000ca
	bge      .loc_02273918            ; 02273788 620000aa
	cmp      r0, #0x7d0               ; 0227378C 7d0e50e3
	beq      .loc_022738BC            ; 02273790 4900000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02273794 f880bde8
.loc_02273798:
	sub      r1, r4, #0x64            ; 02273798 641044e2
	cmp      r0, r1                   ; 0227379C 010050e1
	beq      .loc_02273960            ; 022737A0 6e00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 022737A4 f880bde8
.loc_022737A8:
	rsb      r1, r4, #0x1900          ; 022737A8 191c64e2
	cmp      r0, r1                   ; 022737AC 010050e1
	bgt      .loc_022737D8            ; 022737B0 080000ca
	bge      .loc_02273A00            ; 022737B4 910000aa
	add      r1, r4, #0x2bc           ; 022737B8 af1f84e2
	cmp      r0, r1                   ; 022737BC 010050e1
	bgt      .loc_022737CC            ; 022737C0 010000ca
	beq      .loc_022739A8            ; 022737C4 7700000a
	pop      {r3, r4, r5, r6, r7, pc} ; 022737C8 f880bde8
.loc_022737CC:
	cmp      r0, #0xfa0               ; 022737CC fa0e50e3
	beq      .loc_022739CC            ; 022737D0 7d00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 022737D4 f880bde8
.loc_022737D8:
	cmp      r0, r6                   ; 022737D8 060050e1
	bgt      .loc_022737F4            ; 022737DC 040000ca
	bge      .loc_02273A64            ; 022737E0 9f0000aa
	sub      r1, r6, #0x320           ; 022737E4 321e46e2
	cmp      r0, r1                   ; 022737E8 010050e1
	beq      .loc_02273A40            ; 022737EC 9300000a
	pop      {r3, r4, r5, r6, r7, pc} ; 022737F0 f880bde8
.loc_022737F4:
	add      r1, r6, #0x64            ; 022737F4 641086e2
	cmp      r0, r1                   ; 022737F8 010050e1
	beq      .loc_02273A88            ; 022737FC a100000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02273800 f880bde8
.loc_02273804:
	mov      r0, #0xe                 ; 02273804 0e00a0e3
	bl       ModeChange               ; 02273808 bf40f8eb
	; func pointer
	ldr      r0, [pc, #0x2bc]         ; 0227380C bc029fe5
	mov      r1, r7                   ; 02273810 0710a0e1
	bl       Sub_02266F80             ; 02273814 d9cdffeb
	mov      r0, r7                   ; 02273818 0700a0e1
	bl       Sub_02273AD8             ; 0227381C ad0000eb
	mov      r1, #0                   ; 02273820 0010a0e3
	mov      r0, #3                   ; 02273824 0300a0e3
	mov      r2, r1                   ; 02273828 0120a0e1
	sub      r3, r1, #1               ; 0227382C 013041e2
	bl       ScreenEffectStart        ; 02273830 ed17f8eb
	mov      r0, #0x3e8               ; 02273834 fa0fa0e3
	str      r0, [r7, #0x1c]          ; 02273838 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0227383C f880bde8
.loc_02273840:
	mov      r0, #3                   ; 02273840 0300a0e3
	bl       ScreenEffectIsIdle       ; 02273844 3518f8eb
	cmp      r0, #0                   ; 02273848 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0227384C f880bd08
	bl       Sub_02266FA8             ; 02273850 d4cdffeb
	cmp      r0, #0                   ; 02273854 000050e3
	strne    r6, [r7, #0x1c]          ; 02273858 1c608715
	popne    {r3, r4, r5, r6, r7, pc} ; 0227385C f880bd18
	bl       Sub_02266F0C             ; 02273860 a9cdffeb
	cmp      r0, #0                   ; 02273864 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02273868 f880bd18
	mov      r0, #1                   ; 0227386C 0100a0e3
	bl       Sub_02266FFC             ; 02273870 e1cdffeb
	cmp      r0, #0                   ; 02273874 000050e3
	subne    r0, r4, #0x4b0           ; 02273878 4b0e4412
	strne    r0, [r7, #0x1c]          ; 0227387C 1c008715
	pop      {r3, r4, r5, r6, r7, pc} ; 02273880 f880bde8
.loc_02273884:
	bl       Sub_02266FA8             ; 02273884 c7cdffeb
	cmp      r0, #0                   ; 02273888 000050e3
	strne    r6, [r7, #0x1c]          ; 0227388C 1c608715
	popne    {r3, r4, r5, r6, r7, pc} ; 02273890 f880bd18
	bl       Sub_02266F0C             ; 02273894 9ccdffeb
	cmp      r0, #0                   ; 02273898 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0227389C f880bd18
	bl       Sub_02267038             ; 022738A0 e4cdffeb
	cmp      r0, #1                   ; 022738A4 010050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 022738A8 f880bd18
	bl       Sub_02267054             ; 022738AC e8cdffeb
	mov      r0, #0x7d0               ; 022738B0 7d0ea0e3
	str      r0, [r7, #0x1c]          ; 022738B4 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022738B8 f880bde8
.loc_022738BC:
	bl       Sub_0226AFD0             ; 022738BC c3ddffeb
	mov      r1, r0                   ; 022738C0 0010a0e1
	mov      r0, r5                   ; 022738C4 0500a0e1
	bl       MsgNameSlotSet           ; 022738C8 1bc6f8eb
	mov      r0, #0x3a                ; 022738CC 3a00a0e3
	bl       Sub_0226AE7C             ; 022738D0 69ddffeb
	mov      r1, #0x5a                ; 022738D4 5a10a0e3
	bl       Sub_020EA074             ; 022738D8 e5d9f9eb
	mov      r6, r0                   ; 022738DC 0060a0e1
	bl       Sub_02111110             ; 022738E0 0a76faeb
	; ptr 0x02274B7C
	ldr      r0, [pc, #0x1e8]         ; 022738E4 e8019fe5
	bl       Sub_02111140             ; 022738E8 1476faeb
	mov      r0, r5                   ; 022738EC 0500a0e1
	mov      r1, r5                   ; 022738F0 0510a0e1
	mov      r2, r5                   ; 022738F4 0520a0e1
	mov      r3, r5                   ; 022738F8 0530a0e1
	str      r6, [sp]                 ; 022738FC 00608de5
	bl       Sub_021111B0             ; 02273900 2a76faeb
	mov      r0, r6                   ; 02273904 0600a0e1
	bl       Sub_020EA0D8             ; 02273908 f2d9f9eb
	sub      r0, r4, #0xc8            ; 0227390C c80044e2
	str      r0, [r7, #0x1c]          ; 02273910 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02273914 f880bde8
.loc_02273918:
	bl       Sub_02266FA8             ; 02273918 a2cdffeb
	cmp      r0, #0                   ; 0227391C 000050e3
	strne    r6, [r7, #0x1c]          ; 02273920 1c608715
	popne    {r3, r4, r5, r6, r7, pc} ; 02273924 f880bd18
	bl       SaveSub_02111320         ; 02273928 7c76faeb
	cmp      r0, #0                   ; 0227392C 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02273930 f880bd18
	bl       Sub_02266F0C             ; 02273934 74cdffeb
	cmp      r0, #0                   ; 02273938 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0227393C f880bd18
	add      r1, r7, #0x34            ; 02273940 341087e2
	mov      r0, #0                   ; 02273944 0000a0e3
	mov      r2, #0x1c                ; 02273948 1c20a0e3
	bl       Sub_02266EC4             ; 0227394C 5ccdffeb
	str      r0, [r7, #0x2c]          ; 02273950 2c0087e5
	sub      r0, r4, #0x64            ; 02273954 640044e2
	str      r0, [r7, #0x1c]          ; 02273958 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0227395C f880bde8
.loc_02273960:
	bl       Sub_02266FA8             ; 02273960 90cdffeb
	cmp      r0, #0                   ; 02273964 000050e3
	strne    r6, [r7, #0x1c]          ; 02273968 1c608715
	popne    {r3, r4, r5, r6, r7, pc} ; 0227396C f880bd18
	bl       Sub_02266F0C             ; 02273970 65cdffeb
	cmp      r0, #0                   ; 02273974 000050e3
	streq    r4, [r7, #0x1c]          ; 02273978 1c408705
	pop      {r3, r4, r5, r6, r7, pc} ; 0227397C f880bde8
.loc_02273980:
	bl       Sub_02266FA8             ; 02273980 88cdffeb
	cmp      r0, #0                   ; 02273984 000050e3
	strne    r6, [r7, #0x1c]          ; 02273988 1c608715
	popne    {r3, r4, r5, r6, r7, pc} ; 0227398C f880bd18
	bl       Sub_02266FE0             ; 02273990 92cdffeb
	ldr      r1, [r7, #0x2c]          ; 02273994 2c1097e5
	cmp      r1, r0                   ; 02273998 000051e1
	addeq    r0, r4, #0x2bc           ; 0227399C af0f8402
	streq    r0, [r7, #0x1c]          ; 022739A0 1c008705
	pop      {r3, r4, r5, r6, r7, pc} ; 022739A4 f880bde8
.loc_022739A8:
	bl       Sub_02266FA8             ; 022739A8 7ecdffeb
	cmp      r0, #0                   ; 022739AC 000050e3
	strne    r6, [r7, #0x1c]          ; 022739B0 1c608715
	popne    {r3, r4, r5, r6, r7, pc} ; 022739B4 f880bd18
	ldr      r0, [r7, #0x54]          ; 022739B8 540097e5
	cmp      r0, #0                   ; 022739BC 000050e3
	movne    r0, #0xfa0               ; 022739C0 fa0ea013
	strne    r0, [r7, #0x1c]          ; 022739C4 1c008715
	pop      {r3, r4, r5, r6, r7, pc} ; 022739C8 f880bde8
.loc_022739CC:
	bl       Sub_02266FA8             ; 022739CC 75cdffeb
	cmp      r0, #0                   ; 022739D0 000050e3
	strne    r6, [r7, #0x1c]          ; 022739D4 1c608715
	popne    {r3, r4, r5, r6, r7, pc} ; 022739D8 f880bd18
	bl       Sub_02266F0C             ; 022739DC 4acdffeb
	cmp      r0, #0                   ; 022739E0 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 022739E4 f880bd18
	mov      r0, #2                   ; 022739E8 0200a0e3
	bl       Sub_02266FFC             ; 022739EC 82cdffeb
	cmp      r0, #0                   ; 022739F0 000050e3
	rsbne    r0, r4, #0x1900          ; 022739F4 190c6412
	strne    r0, [r7, #0x1c]          ; 022739F8 1c008715
	pop      {r3, r4, r5, r6, r7, pc} ; 022739FC f880bde8
.loc_02273A00:
	bl       Sub_02266FA8             ; 02273A00 68cdffeb
	cmp      r0, #0                   ; 02273A04 000050e3
	strne    r6, [r7, #0x1c]          ; 02273A08 1c608715
	popne    {r3, r4, r5, r6, r7, pc} ; 02273A0C f880bd18
	bl       Sub_02266F0C             ; 02273A10 3dcdffeb
	cmp      r0, #0                   ; 02273A14 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02273A18 f880bd18
	bl       Sub_02267038             ; 02273A1C 85cdffeb
	cmp      r0, #2                   ; 02273A20 020050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02273A24 f880bd18
	bl       Sub_02267054             ; 02273A28 89cdffeb
	mov      r0, #0x78                ; 02273A2C 7800a0e3
	str      r0, [r7, #0x58]          ; 02273A30 580087e5
	add      r0, r0, #0xff0           ; 02273A34 ff0e80e2
	str      r0, [r7, #0x1c]          ; 02273A38 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02273A3C f880bde8
.loc_02273A40:
	bl       Sub_02266FA8             ; 02273A40 58cdffeb
	cmp      r0, #0                   ; 02273A44 000050e3
	strne    r6, [r7, #0x1c]          ; 02273A48 1c608715
	popne    {r3, r4, r5, r6, r7, pc} ; 02273A4C f880bd18
	ldr      r0, [r7, #0x58]          ; 02273A50 580097e5
	subs     r0, r0, #1               ; 02273A54 010050e2
	str      r0, [r7, #0x58]          ; 02273A58 580087e5
	strmi    r6, [r7, #0x1c]          ; 02273A5C 1c608745
	pop      {r3, r4, r5, r6, r7, pc} ; 02273A60 f880bde8
.loc_02273A64:
	bl       Sub_0211129C             ; 02273A64 0c76faeb
	mov      r2, #0                   ; 02273A68 0020a0e3
	sub      r3, r2, #1               ; 02273A6C 013042e2
	mov      r0, #3                   ; 02273A70 0300a0e3
	mov      r1, #1                   ; 02273A74 0110a0e3
	bl       ScreenEffectStart        ; 02273A78 5b17f8eb
	add      r0, r6, #0x64            ; 02273A7C 640086e2
	str      r0, [r7, #0x1c]          ; 02273A80 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02273A84 f880bde8
.loc_02273A88:
	mov      r0, #3                   ; 02273A88 0300a0e3
	bl       ScreenEffectIsIdle       ; 02273A8C a317f8eb
	cmp      r0, #0                   ; 02273A90 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02273A94 f880bd08
	mov      r0, r7                   ; 02273A98 0700a0e1
	bl       Sub_02273B5C             ; 02273A9C 2e0000eb
	mov      r0, #0                   ; 02273AA0 0000a0e3
	ldr      r2, [r7, #0x20]          ; 02273AA4 202097e5
	mov      r3, #1                   ; 02273AA8 0130a0e3
	mov      r1, r0                   ; 02273AAC 0010a0e1
	str      r3, [r2]                 ; 02273AB0 003082e5
	bl       Sub_02266F80             ; 02273AB4 31cdffeb
	bl       Display_02083B54         ; 02273AB8 2540f8eb
	mov      r0, r7                   ; 02273ABC 0700a0e1
	bl       TaskDelete               ; 02273AC0 9415f8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02273AC4 f880bde8
	.word    0x00001388          ; 02273AC8
	.word    0x000008FC          ; 02273ACC
	; func pointer -> Sub_02273600
	.word    0x02273600          ; 02273AD0
	.word    0x02274B7C          ; 02273AD4


Sub_02273AD8::
; General logic (not yet identified)
; arm at 0x02273AD8, 0x84 bytes
; calls: Sub_02269FF0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02273AD8 78402de9
	sub      sp, sp, #0x2c            ; 02273ADC 2cd04de2
	mov      r6, r0                   ; 02273AE0 0060a0e1
	; ptr 0x02274B80
	ldr      r0, [pc, #0x6c]          ; 02273AE4 6c009fe5
	mov      r1, r0                   ; 02273AE8 0010a0e1
	bl       Sub_021061D0             ; 02273AEC b749faeb
	mov      r4, #1                   ; 02273AF0 0140a0e3
	str      r0, [r6, #0x24]          ; 02273AF4 240086e5
	sub      r1, r4, #2               ; 02273AF8 021044e2
	mov      r5, #0                   ; 02273AFC 0050a0e3
	str      r5, [sp]                 ; 02273B00 00508de5
	mov      r0, r4                   ; 02273B04 0400a0e1
	mov      r2, r1                   ; 02273B08 0120a0e1
	mov      r3, r4                   ; 02273B0C 0430a0e1
	str      r5, [sp, #4]             ; 02273B10 04508de5
	bl       Sub_02269FF0             ; 02273B14 35d9ffeb
	mov      r1, #0x61                ; 02273B18 6110a0e3
	str      r1, [sp, #8]             ; 02273B1C 08108de5
	add      r0, sp, #8               ; 02273B20 08008de2
	str      r5, [sp, #0xc]           ; 02273B24 0c508de5
	str      r5, [sp, #0x10]          ; 02273B28 10508de5
	strb     r5, [sp, #0x20]          ; 02273B2C 2050cde5
	strb     r5, [sp, #0x21]          ; 02273B30 2150cde5
	str      r0, [sp]                 ; 02273B34 00008de5
	mov      r1, r4                   ; 02273B38 0410a0e1
	mov      r2, r5                   ; 02273B3C 0520a0e1
	mov      r3, r5                   ; 02273B40 0530a0e1
	mov      r0, #0xae                ; 02273B44 ae00a0e3
	bl       ObjCreate                ; 02273B48 9743f8eb
	str      r0, [r6, #0x28]          ; 02273B4C 280086e5
	add      sp, sp, #0x2c            ; 02273B50 2cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02273B54 7880bde8
	.word    0x02274B80          ; 02273B58


Sub_02273B5C::
; General logic (not yet identified)
; arm at 0x02273B5C, 0x30 bytes
; calls: Sub_0226A0C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02273B5C 38402de9
	mov      r5, r0                   ; 02273B60 0050a0e1
	ldr      r0, [r5, #0x28]          ; 02273B64 280095e5
	mvn      r4, #0                   ; 02273B68 0040e0e3
	cmp      r0, r4                   ; 02273B6C 040050e1
	beq      .loc_02273B7C            ; 02273B70 0100000a
	bl       ObjDestroy               ; 02273B74 8a44f8eb
	str      r4, [r5, #0x28]          ; 02273B78 284085e5
.loc_02273B7C:
	bl       Sub_0226A0C4             ; 02273B7C 50d9ffeb
	ldr      r0, [r5, #0x24]          ; 02273B80 240095e5
	bl       Sub_02106358             ; 02273B84 f349faeb
	pop      {r3, r4, r5, pc}         ; 02273B88 3880bde8


Sub_02273B8C::
; Leaf function (calls nothing)
; arm at 0x02273B8C, 0x50 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02273B8C 70402de9
	mov      r6, r0                   ; 02273B90 0060a0e1
	mov      r5, r1                   ; 02273B94 0150a0e1
	; func pointer
	ldr      r0, [pc, #0x38]          ; 02273B98 38009fe5
	mov      r1, #0x200               ; 02273B9C 021ca0e3
	bl       TaskCreate               ; 02273BA0 2115f8eb
	mov      r1, #0                   ; 02273BA4 0010a0e3
	mov      r4, r0                   ; 02273BA8 0040a0e1
	str      r1, [r4, #0x1c]          ; 02273BAC 1c1084e5
	str      r6, [r4, #0x20]          ; 02273BB0 206084e5
	str      r1, [r4, #0x24]          ; 02273BB4 241084e5
	sub      r0, r1, #1               ; 02273BB8 010041e2
	str      r0, [r4, #0x28]          ; 02273BBC 280084e5
	str      r1, [r6]                 ; 02273BC0 001086e5
	str      r5, [r4, #0x50]          ; 02273BC4 505084e5
	str      r0, [r4, #0x5c]          ; 02273BC8 5c0084e5
	bl       Sub_020AD398             ; 02273BCC f1e5f8eb
	str      r0, [r4, #0x60]          ; 02273BD0 600084e5
	pop      {r4, r5, r6, pc}         ; 02273BD4 7080bde8
	; func pointer -> Sub_02273BDC
	.word    0x02273BDC          ; 02273BD8


Sub_02273BDC::
; General logic (not yet identified)
; arm at 0x02273BDC, 0x39C bytes
; calls: Sub_022663F4, Sub_0226AE7C, Sub_0226629C, Sub_022662DC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02273BDC 78402de9
	sub      sp, sp, #0x34            ; 02273BE0 34d04de2
	mov      r5, #0                   ; 02273BE4 0050a0e3
	bl       TaskGetCurrent           ; 02273BE8 5415f8eb
	mov      r4, r0                   ; 02273BEC 0040a0e1
	ldr      r1, [r4, #0x1c]          ; 02273BF0 1c1094e5
	cmp      r1, #0x7d0               ; 02273BF4 7d0e51e3
	bgt      .loc_02273C44            ; 02273BF8 110000ca
	bge      .loc_02273E14            ; 02273BFC 840000aa
	cmp      r1, #0x64                ; 02273C00 640051e3
	bgt      .loc_02273C1C            ; 02273C04 040000ca
	bge      .loc_02273D20            ; 02273C08 440000aa
	cmp      r1, #0                   ; 02273C0C 000051e3
	beq      .loc_02273CAC            ; 02273C10 2500000a
	add      sp, sp, #0x34            ; 02273C14 34d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02273C18 7880bde8
.loc_02273C1C:
	cmp      r1, #0x3e8               ; 02273C1C fa0f51e3
	bgt      .loc_02273C30            ; 02273C20 020000ca
	beq      .loc_02273D88            ; 02273C24 5700000a
	add      sp, sp, #0x34            ; 02273C28 34d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02273C2C 7880bde8
.loc_02273C30:
	ldr      r0, [pc, #0x31c]         ; 02273C30 1c039fe5
	cmp      r1, r0                   ; 02273C34 000051e1
	beq      .loc_02273DFC            ; 02273C38 6f00000a
	add      sp, sp, #0x34            ; 02273C3C 34d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02273C40 7880bde8
.loc_02273C44:
	ldr      r5, [pc, #0x30c]         ; 02273C44 0c539fe5
	cmp      r1, r5                   ; 02273C48 050051e1
	bgt      .loc_02273C80            ; 02273C4C 0b0000ca
	bge      .loc_02273EC0            ; 02273C50 9a0000aa
	sub      r0, r5, #0x3e8           ; 02273C54 fa0f45e2
	cmp      r1, r0                   ; 02273C58 000051e1
	bgt      .loc_02273C6C            ; 02273C5C 020000ca
	beq      .loc_02273E50            ; 02273C60 7a00000a
	add      sp, sp, #0x34            ; 02273C64 34d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02273C68 7880bde8
.loc_02273C6C:
	sub      r0, r5, #0x64            ; 02273C6C 640045e2
	cmp      r1, r0                   ; 02273C70 000051e1
	beq      .loc_02273E68            ; 02273C74 7b00000a
	add      sp, sp, #0x34            ; 02273C78 34d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02273C7C 7880bde8
.loc_02273C80:
	ldr      r5, [pc, #0x2d4]         ; 02273C80 d4529fe5
	cmp      r1, r5                   ; 02273C84 050051e1
	bgt      .loc_02273C98            ; 02273C88 020000ca
	beq      .loc_02273ED8            ; 02273C8C 9100000a
	add      sp, sp, #0x34            ; 02273C90 34d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02273C94 7880bde8
.loc_02273C98:
	add      r0, r5, #0x64            ; 02273C98 640085e2
	cmp      r1, r0                   ; 02273C9C 000051e1
	beq      .loc_02273EFC            ; 02273CA0 9500000a
	add      sp, sp, #0x34            ; 02273CA4 34d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02273CA8 7880bde8
.loc_02273CAC:
	mov      r0, #0xe                 ; 02273CAC 0e00a0e3
	bl       ModeChange               ; 02273CB0 953ff8eb
	; ptr 0x02274B80
	ldr      r0, [pc, #0x2a4]         ; 02273CB4 a4029fe5
	mov      r1, r0                   ; 02273CB8 0010a0e1
	bl       Sub_021061D0             ; 02273CBC 4349faeb
	str      r0, [r4, #0x24]          ; 02273CC0 240084e5
	mov      r1, #0x61                ; 02273CC4 6110a0e3
	str      r1, [sp, #0x10]          ; 02273CC8 10108de5
	add      r0, sp, #0x10            ; 02273CCC 10008de2
	str      r5, [sp, #0x14]          ; 02273CD0 14508de5
	str      r5, [sp, #0x18]          ; 02273CD4 18508de5
	strb     r5, [sp, #0x28]          ; 02273CD8 2850cde5
	strb     r5, [sp, #0x29]          ; 02273CDC 2950cde5
	str      r0, [sp]                 ; 02273CE0 00008de5
	mov      r2, r5                   ; 02273CE4 0520a0e1
	mov      r3, r5                   ; 02273CE8 0530a0e1
	mov      r0, #0xae                ; 02273CEC ae00a0e3
	mov      r1, #1                   ; 02273CF0 0110a0e3
	bl       ObjCreate                ; 02273CF4 2c43f8eb
	str      r0, [r4, #0x28]          ; 02273CF8 280084e5
	mov      r0, #3                   ; 02273CFC 0300a0e3
	mov      r1, r5                   ; 02273D00 0510a0e1
	mov      r2, r5                   ; 02273D04 0520a0e1
	sub      r3, r0, #4               ; 02273D08 043040e2
	bl       ScreenEffectStart        ; 02273D0C b616f8eb
	mov      r0, #0x64                ; 02273D10 6400a0e3
	add      sp, sp, #0x34            ; 02273D14 34d08de2
	str      r0, [r4, #0x1c]          ; 02273D18 1c0084e5
	pop      {r3, r4, r5, r6, pc}     ; 02273D1C 7880bde8
.loc_02273D20:
	mov      r5, #3                   ; 02273D20 0350a0e3
	mov      r0, r5                   ; 02273D24 0500a0e1
	bl       ScreenEffectIsIdle       ; 02273D28 fc16f8eb
	cmp      r0, #0                   ; 02273D2C 000050e3
	addeq    sp, sp, #0x34            ; 02273D30 34d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02273D34 7880bd08
	ldr      r1, [r4, #0x50]          ; 02273D38 501094e5
	add      r0, r1, #0xc             ; 02273D3C 0c0081e2
	str      r0, [sp]                 ; 02273D40 00008de5
	ldm      r1, {r1, r2, r3}         ; 02273D44 0e0091e8
	ldr      r0, [r4, #0x60]          ; 02273D48 600094e5
	bl       Sub_022663F4             ; 02273D4C a8c9ffeb
	cmp      r0, #0                   ; 02273D50 000050e3
	str      r0, [r4, #0x5c]          ; 02273D54 5c0084e5
	movge    r0, #0x3e8               ; 02273D58 fa0fa0a3
	addge    sp, sp, #0x34            ; 02273D5C 34d08da2
	strge    r0, [r4, #0x1c]          ; 02273D60 1c0084a5
	popge    {r3, r4, r5, r6, pc}     ; 02273D64 7880bda8
	sub      r1, r5, #4               ; 02273D68 041045e2
	cmp      r0, r1                   ; 02273D6C 010050e1
	moveq    r0, #0x3e8               ; 02273D70 fa0fa003
	streq    r0, [r4, #0x1c]          ; 02273D74 1c008405
	movne    r0, #0x7d0               ; 02273D78 7d0ea013
	add      sp, sp, #0x34            ; 02273D7C 34d08de2
	strne    r0, [r4, #0x1c]          ; 02273D80 1c008415
	pop      {r3, r4, r5, r6, pc}     ; 02273D84 7880bde8
.loc_02273D88:
	ldr      r0, [r4, #0x5c]          ; 02273D88 5c0094e5
	ldr      r1, [r4, #0x50]          ; 02273D8C 501094e5
	cmn      r0, #1                   ; 02273D90 010070e3
	moveq    r6, #0x3c                ; 02273D94 3c60a003
	movne    r6, #0x3b                ; 02273D98 3b60a013
	mov      r0, r5                   ; 02273D9C 0500a0e1
	add      r1, r1, #0xc             ; 02273DA0 0c1081e2
	bl       MsgNameSlotSet           ; 02273DA4 e4c4f8eb
	mov      r0, r6                   ; 02273DA8 0600a0e1
	bl       Sub_0226AE7C             ; 02273DAC 32dcffeb
	mov      r1, #0x3c                ; 02273DB0 3c10a0e3
	bl       Sub_020EA074             ; 02273DB4 aed8f9eb
	mov      r6, r0                   ; 02273DB8 0060a0e1
	bl       Sub_02111110             ; 02273DBC d374faeb
	; ptr 0x02274B7C
	ldr      r0, [pc, #0x19c]         ; 02273DC0 9c019fe5
	bl       Sub_02111140             ; 02273DC4 dd74faeb
	mov      r0, r5                   ; 02273DC8 0500a0e1
	mov      r1, r5                   ; 02273DCC 0510a0e1
	mov      r2, r5                   ; 02273DD0 0520a0e1
	ldr      r5, [pc, #0x18c]         ; 02273DD4 8c519fe5
	str      r6, [sp]                 ; 02273DD8 00608de5
	mov      r3, r5                   ; 02273DDC 0530a0e1
	bl       Sub_021111B0             ; 02273DE0 f274faeb
	mov      r0, r6                   ; 02273DE4 0600a0e1
	bl       Sub_020EA0D8             ; 02273DE8 bad8f9eb
	add      r0, r5, #0x4b            ; 02273DEC 4b0085e2
	add      sp, sp, #0x34            ; 02273DF0 34d08de2
	str      r0, [r4, #0x1c]          ; 02273DF4 1c0084e5
	pop      {r3, r4, r5, r6, pc}     ; 02273DF8 7880bde8
.loc_02273DFC:
	bl       Sub_02111304             ; 02273DFC 4075faeb
	cmp      r0, #0                   ; 02273E00 000050e3
	ldrne    r0, [pc, #0x160]         ; 02273E04 60019f15
	add      sp, sp, #0x34            ; 02273E08 34d08de2
	strne    r0, [r4, #0x1c]          ; 02273E0C 1c008415
	pop      {r3, r4, r5, r6, pc}     ; 02273E10 7880bde8
.loc_02273E14:
	bl       Sub_02111110             ; 02273E14 bd74faeb
	; ptr 0x02274B7C
	ldr      r0, [pc, #0x144]         ; 02273E18 44019fe5
	bl       Sub_02111140             ; 02273E1C c774faeb
	mov      r0, #0x3d                ; 02273E20 3d00a0e3
	bl       Sub_0226AE7C             ; 02273E24 14dcffeb
	str      r0, [sp]                 ; 02273E28 00008de5
	mov      r0, r5                   ; 02273E2C 0500a0e1
	ldr      r3, [pc, #0x138]         ; 02273E30 38319fe5
	mov      r1, r0                   ; 02273E34 0010a0e1
	mov      r2, r0                   ; 02273E38 0020a0e1
	bl       Sub_021111B0             ; 02273E3C db74faeb
	ldr      r0, [pc, #0x12c]         ; 02273E40 2c019fe5
	add      sp, sp, #0x34            ; 02273E44 34d08de2
	str      r0, [r4, #0x1c]          ; 02273E48 1c0084e5
	pop      {r3, r4, r5, r6, pc}     ; 02273E4C 7880bde8
.loc_02273E50:
	bl       Sub_02111304             ; 02273E50 2b75faeb
	cmp      r0, #0                   ; 02273E54 000050e3
	subne    r0, r5, #0x64            ; 02273E58 64004512
	add      sp, sp, #0x34            ; 02273E5C 34d08de2
	strne    r0, [r4, #0x1c]          ; 02273E60 1c008415
	pop      {r3, r4, r5, r6, pc}     ; 02273E64 7880bde8
.loc_02273E68:
	ldr      r0, [r4, #0x60]          ; 02273E68 600094e5
	bl       Sub_0226629C             ; 02273E6C 0ac9ffeb
	cmp      r0, #0                   ; 02273E70 000050e3
	ldreq    r0, [pc, #0xe0]          ; 02273E74 e0009f05
	addeq    sp, sp, #0x34            ; 02273E78 34d08d02
	streq    r0, [r4, #0x1c]          ; 02273E7C 1c008405
	popeq    {r3, r4, r5, r6, pc}     ; 02273E80 7880bd08
	ldr      r0, [r4, #0x60]          ; 02273E84 600094e5
	bl       Sub_022662DC             ; 02273E88 13c9ffeb
	mov      r2, #0                   ; 02273E8C 0020a0e3
	add      r1, sp, #4               ; 02273E90 04108de2
	add      r0, r4, #0x64            ; 02273E94 640084e2
	str      r2, [sp, #4]             ; 02273E98 04208de5
	str      r2, [sp, #8]             ; 02273E9C 08208de5
	strb     r2, [sp, #0xc]           ; 02273EA0 0c20cde5
	strb     r2, [sp, #0xd]           ; 02273EA4 0d20cde5
	strb     r2, [sp, #0xe]           ; 02273EA8 0e20cde5
	strb     r2, [sp, #0xf]           ; 02273EAC 0f20cde5
	bl       SaveScreenStart          ; 02273EB0 8673faeb
	add      sp, sp, #0x34            ; 02273EB4 34d08de2
	str      r5, [r4, #0x1c]          ; 02273EB8 1c5084e5
	pop      {r3, r4, r5, r6, pc}     ; 02273EBC 7880bde8
.loc_02273EC0:
	ldr      r0, [r4, #0x64]          ; 02273EC0 640094e5
	add      sp, sp, #0x34            ; 02273EC4 34d08de2
	cmp      r0, #0                   ; 02273EC8 000050e3
	ldrne    r0, [pc, #0x88]          ; 02273ECC 88009f15
	strne    r0, [r4, #0x1c]          ; 02273ED0 1c008415
	pop      {r3, r4, r5, r6, pc}     ; 02273ED4 7880bde8
.loc_02273ED8:
	mov      r2, #0                   ; 02273ED8 0020a0e3
	sub      r3, r2, #1               ; 02273EDC 013042e2
	mov      r0, #3                   ; 02273EE0 0300a0e3
	mov      r1, #1                   ; 02273EE4 0110a0e3
	bl       ScreenEffectStart        ; 02273EE8 3f16f8eb
	add      r0, r5, #0x64            ; 02273EEC 640085e2
	add      sp, sp, #0x34            ; 02273EF0 34d08de2
	str      r0, [r4, #0x1c]          ; 02273EF4 1c0084e5
	pop      {r3, r4, r5, r6, pc}     ; 02273EF8 7880bde8
.loc_02273EFC:
	mov      r0, #3                   ; 02273EFC 0300a0e3
	bl       ScreenEffectIsIdle       ; 02273F00 8616f8eb
	cmp      r0, #0                   ; 02273F04 000050e3
	addeq    sp, sp, #0x34            ; 02273F08 34d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02273F0C 7880bd08
	ldr      r0, [r4, #0x24]          ; 02273F10 240094e5
	bl       Sub_02106358             ; 02273F14 0f49faeb
	mov      r5, #1                   ; 02273F18 0150a0e3
	ldr      r0, [r4, #0x20]          ; 02273F1C 200094e5
	sub      r1, r5, #2               ; 02273F20 021045e2
	str      r5, [r0]                 ; 02273F24 005080e5
	ldr      r0, [r4, #0x28]          ; 02273F28 280094e5
	cmp      r0, r1                   ; 02273F2C 010050e1
	beq      .loc_02273F40            ; 02273F30 0200000a
	bl       ObjDestroy               ; 02273F34 9a43f8eb
	sub      r0, r5, #2               ; 02273F38 020045e2
	str      r0, [r4, #0x28]          ; 02273F3C 280084e5
.loc_02273F40:
	bl       Display_02083B54         ; 02273F40 033ff8eb
	mov      r0, r4                   ; 02273F44 0400a0e1
	bl       TaskDelete               ; 02273F48 7214f8eb
	add      sp, sp, #0x34            ; 02273F4C 34d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02273F50 7880bde8
	.word    0x0000044C          ; 02273F54
	.word    0x00000C1C          ; 02273F58
	.word    0x00001388          ; 02273F5C
	.word    0x02274B80          ; 02273F60
	.word    0x02274B7C          ; 02273F64
	.word    0x00000401          ; 02273F68
	.word    0x00000BB8          ; 02273F6C
	.word    0x00000501          ; 02273F70
	.word    0x00000834          ; 02273F74

