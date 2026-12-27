; cache_mpu/cache_mpu_0210EAF4.s  0x0210EAF4-0x02110CD0  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


CacheMpu_0210EAF4::
; General logic (not yet identified)
; arm at 0x0210EAF4, 0x68 bytes, class: cache_mpu
; calls: CacheMpu_02079040
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0210EAF4 70402de9
	ldr      r4, [pc, #0x50]          ; 0210EAF8 50409fe5
	mov      r6, r0                   ; 0210EAFC 0060a0e1
	ldr      r0, [r4]                 ; 0210EB00 000094e5
	mov      r5, r1                   ; 0210EB04 0150a0e1
	cmp      r0, #0                   ; 0210EB08 000050e3
	movne    r0, #0                   ; 0210EB0C 0000a013
	popne    {r4, r5, r6, pc}         ; 0210EB10 7080bd18
	; func pointer
	ldr      r0, [pc, #0x38]          ; 0210EB14 38009fe5
	; func pointer
	ldr      r1, [pc, #0x38]          ; 0210EB18 38109fe5
	mov      r2, #0x200               ; 0210EB1C 022ca0e3
	bl       CacheMpu_02079040        ; 0210EB20 46a9fdeb
	ldr      r2, [r0, #0x14]          ; 0210EB24 142090e5
	mov      r1, #0                   ; 0210EB28 0010a0e3
	str      r2, [r4]                 ; 0210EB2C 002084e5
	str      r1, [r0, #0x30]          ; 0210EB30 301080e5
	str      r1, [r0, #0x34]          ; 0210EB34 341080e5
	str      r1, [r0, #0x2c]          ; 0210EB38 2c1080e5
	str      r5, [r0, #0x24]          ; 0210EB3C 245080e5
	str      r6, [r0, #0x1c]          ; 0210EB40 1c6080e5
	str      r1, [r0, #0x20]          ; 0210EB44 201080e5
	mov      r0, #1                   ; 0210EB48 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0210EB4C 7080bde8
	.word    0x0223BB80          ; 0210EB50
	; func pointer -> Sub_0210EBB4
	.word    0x0210EBB4          ; 0210EB54
	; func pointer -> Sub_0210F020
	.word    0x0210F020          ; 0210EB58


Sub_0210EB5C::
; General logic (not yet identified)
; arm at 0x0210EB5C, 0x18 bytes
; calls: Sub_0210EA4C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0210EB5C 08402de9
	bl       Sub_0210EA4C             ; 0210EB60 b9ffffeb
	cmp      r0, #0                   ; 0210EB64 000050e3
	ldrne    r0, [r0, #0x30]          ; 0210EB68 30009015
	mvneq    r0, #0                   ; 0210EB6C 0000e003
	pop      {r3, pc}                 ; 0210EB70 0880bde8


Sub_0210EB74::
; General logic (not yet identified)
; arm at 0x0210EB74, 0x24 bytes
; calls: Sub_0210EA4C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0210EB74 08402de9
	bl       Sub_0210EA4C             ; 0210EB78 b3ffffeb
	cmp      r0, #0                   ; 0210EB7C 000050e3
	moveq    r0, #0                   ; 0210EB80 0000a003
	ldrne    r1, [r0, #0x20]          ; 0210EB84 20109015
	orrne    r1, r1, #1               ; 0210EB88 01108113
	strne    r1, [r0, #0x20]          ; 0210EB8C 20108015
	movne    r0, #1                   ; 0210EB90 0100a013
	pop      {r3, pc}                 ; 0210EB94 0880bde8


Sub_0210EB98::
; Leaf function (calls nothing)
; arm at 0x0210EB98, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0210EB98 10009fe5
	ldr      r0, [r0]                 ; 0210EB9C 000090e5
	cmp      r0, #0                   ; 0210EBA0 000050e3
	moveq    r0, #1                   ; 0210EBA4 0100a003
	movne    r0, #0                   ; 0210EBA8 0000a013
	bx       lr                       ; 0210EBAC 1eff2fe1
	.word    0x0223BB80          ; 0210EBB0


Sub_0210EBB4::
; General logic (not yet identified)
; arm at 0x0210EBB4, 0x46C bytes
; calls: TaskGetCurrent, Sub_0210F034, Sub_0210F1EC, ScreenEffectIsIdle, Sub_020E2DB4, Sub_020E01E0, Sub_020E2DDC, Thunk_020E2EF4 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0210EBB4 f0412de9
	sub      sp, sp, #0x50            ; 0210EBB8 50d04de2
	mov      r5, #0                   ; 0210EBBC 0050a0e3
	bl       TaskGetCurrent           ; 0210EBC0 5ea9fdeb
	mov      r6, r0                   ; 0210EBC4 0060a0e1
	ldr      r1, [r6, #0x2c]          ; 0210EBC8 2c1096e5
	ldr      r4, [pc, #0x444]         ; 0210EBCC 44449fe5
	cmp      r1, r4                   ; 0210EBD0 040051e1
	bgt      .loc_0210EC00            ; 0210EBD4 090000ca
	bge      .loc_0210EC8C            ; 0210EBD8 2b0000aa
	cmp      r1, #0                   ; 0210EBDC 000051e3
	bgt      .loc_0210EBF0            ; 0210EBE0 020000ca
	beq      .loc_0210EC34            ; 0210EBE4 1200000a
	add      sp, sp, #0x50            ; 0210EBE8 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0210EBEC f081bde8
.loc_0210EBF0:
	cmp      r1, #0x3e8               ; 0210EBF0 fa0f51e3
	beq      .loc_0210EC50            ; 0210EBF4 1500000a
	add      sp, sp, #0x50            ; 0210EBF8 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0210EBFC f081bde8
.loc_0210EC00:
	ldr      r4, [pc, #0x414]         ; 0210EC00 14449fe5
	cmp      r1, r4                   ; 0210EC04 040051e1
	bgt      .loc_0210EC20            ; 0210EC08 040000ca
	bge      .loc_0210EFAC            ; 0210EC0C e60000aa
	cmp      r1, #0x7d0               ; 0210EC10 7d0e51e3
	beq      .loc_0210EF94            ; 0210EC14 de00000a
	add      sp, sp, #0x50            ; 0210EC18 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0210EC1C f081bde8
.loc_0210EC20:
	add      r0, r4, #0x64            ; 0210EC20 640084e2
	cmp      r1, r0                   ; 0210EC24 000051e1
	beq      .loc_0210EFE0            ; 0210EC28 ec00000a
	add      sp, sp, #0x50            ; 0210EC2C 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0210EC30 f081bde8
.loc_0210EC34:
	bl       Sub_0210F034             ; 0210EC34 fe0000eb
	mov      r0, r6                   ; 0210EC38 0600a0e1
	bl       Sub_0210F1EC             ; 0210EC3C 6a0100eb
	mov      r0, #0x3e8               ; 0210EC40 fa0fa0e3
	add      sp, sp, #0x50            ; 0210EC44 50d08de2
	str      r0, [r6, #0x2c]          ; 0210EC48 2c0086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0210EC4C f081bde8
.loc_0210EC50:
	mov      r0, #3                   ; 0210EC50 0300a0e3
	bl       ScreenEffectIsIdle       ; 0210EC54 31abfdeb
	cmp      r0, #0                   ; 0210EC58 000050e3
	addeq    sp, sp, #0x50            ; 0210EC5C 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0210EC60 f081bd08
	mov      r0, r5                   ; 0210EC64 0500a0e1
	bl       Sub_020E2DB4             ; 0210EC68 5150ffeb
	mov      r7, #1                   ; 0210EC6C 0170a0e3
	ldr      r0, [r6, #0x48]          ; 0210EC70 480096e5
	mov      r2, r7                   ; 0210EC74 0720a0e1
	mvn      r1, #0                   ; 0210EC78 0010e0e3
	bl       Sub_020E01E0             ; 0210EC7C 5745ffeb
	mov      r0, r7                   ; 0210EC80 0700a0e1
	bl       Sub_020E2DDC             ; 0210EC84 5450ffeb
	str      r4, [r6, #0x2c]          ; 0210EC88 2c4086e5
.loc_0210EC8C:
	bl       Thunk_020E2EF4           ; 0210EC8C 9850ffeb
	mov      r4, r0                   ; 0210EC90 0040a0e1
	ldr      r0, [r6, #0x24]          ; 0210EC94 240096e5
	ldr      r1, [r6, #0x28]          ; 0210EC98 281096e5
	bl       Sub_0210F278             ; 0210EC9C 750100eb
	bl       Sub_020E3354             ; 0210ECA0 ab51ffeb
	cmp      r0, #0                   ; 0210ECA4 000050e3
	ldr      r0, [r6, #0x20]          ; 0210ECA8 200096e5
	beq      .loc_0210ECD4            ; 0210ECAC 0800000a
	tst      r0, #4                   ; 0210ECB0 040010e3
	bne      .loc_0210ECF8            ; 0210ECB4 0f00001a
	ldr      r0, [r6, #0x48]          ; 0210ECB8 480096e5
	mvn      r1, #0                   ; 0210ECBC 0010e0e3
	mov      r2, #0                   ; 0210ECC0 0020a0e3
	bl       Sub_020E01E0             ; 0210ECC4 4545ffeb
	ldr      r0, [r6, #0x20]          ; 0210ECC8 200096e5
	orr      r0, r0, #4               ; 0210ECCC 040080e3
	b        .loc_0210ECF4            ; 0210ECD0 070000ea
.loc_0210ECD4:
	tst      r0, #4                   ; 0210ECD4 040010e3
	beq      .loc_0210ECF8            ; 0210ECD8 0600000a
	ldr      r0, [r6, #0x48]          ; 0210ECDC 480096e5
	mvn      r1, #0                   ; 0210ECE0 0010e0e3
	mov      r2, #1                   ; 0210ECE4 0120a0e3
	bl       Sub_020E01E0             ; 0210ECE8 3c45ffeb
	ldr      r0, [r6, #0x20]          ; 0210ECEC 200096e5
	bic      r0, r0, #4               ; 0210ECF0 0400c0e3
.loc_0210ECF4:
	str      r0, [r6, #0x20]          ; 0210ECF4 200086e5
.loc_0210ECF8:
	ldr      r0, [r6, #0x20]          ; 0210ECF8 200096e5
	tst      r0, #4                   ; 0210ECFC 040010e3
	bne      .loc_0210ED48            ; 0210ED00 1000001a
	bl       Thunk_0207B370           ; 0210ED04 99b1fdeb
	cmp      r0, #0                   ; 0210ED08 000050e3
	beq      .loc_0210ED48            ; 0210ED0C 0d00000a
	bl       TouchGetX                ; 0210ED10 a6b1fdeb
	mov      r7, r0                   ; 0210ED14 0070a0e1
	bl       TouchGetY                ; 0210ED18 a8b1fdeb
	mov      r3, r0                   ; 0210ED1C 0030a0e1
	ldr      r0, [r6, #0x48]          ; 0210ED20 480096e5
	mov      r2, r7                   ; 0210ED24 0720a0e1
	mov      r1, #0                   ; 0210ED28 0010a0e3
	bl       CacheMpu_020E00F0        ; 0210ED2C ef44ffeb
	mvn      r1, #0                   ; 0210ED30 0010e0e3
	cmp      r0, r1                   ; 0210ED34 010050e1
	beq      .loc_0210ED48            ; 0210ED38 0200000a
	mov      r0, #2                   ; 0210ED3C 0200a0e3
	sub      r4, r1, #1               ; 0210ED40 014041e2
	bl       SoundEffectPlay          ; 0210ED44 22f5fdeb
.loc_0210ED48:
	bl       PadGetHeld               ; 0210ED48 98adfdeb
	tst      r0, #0xf0                ; 0210ED4C f00010e3
	bne      .loc_0210ED78            ; 0210ED50 0800001a
	bl       Sub_020936E4             ; 0210ED54 6212feeb
	cmp      r0, #0                   ; 0210ED58 000050e3
	bne      .loc_0210ED78            ; 0210ED5C 0500001a
	bl       Sub_020EE21C             ; 0210ED60 2d7dffeb
	cmp      r0, #0                   ; 0210ED64 000050e3
	beq      .loc_0210ED78            ; 0210ED68 0200000a
	bl       Sub_020ECFF8             ; 0210ED6C a178ffeb
	cmp      r0, #0                   ; 0210ED70 000050e3
	bne      .loc_0210ED80            ; 0210ED74 0100001a
.loc_0210ED78:
	str      r5, [r6, #0x50]          ; 0210ED78 505086e5
	b        .loc_0210ED90            ; 0210ED7C 030000ea
.loc_0210ED80:
	ldr      r0, [r6, #0x50]          ; 0210ED80 500096e5
	cmp      r0, #0xf                 ; 0210ED84 0f0050e3
	addlt    r0, r0, #1               ; 0210ED88 010080b2
	strlt    r0, [r6, #0x50]          ; 0210ED8C 500086b5
.loc_0210ED90:
	cmn      r4, #3                   ; 0210ED90 030074e3
	movne    r0, #0xf                 ; 0210ED94 0f00a013
	strne    r0, [r6, #0x50]          ; 0210ED98 50008615
	ldr      r0, [r6, #0x28]          ; 0210ED9C 280096e5
	cmp      r0, #0                   ; 0210EDA0 000050e3
	ble      .loc_0210EDE8            ; 0210EDA4 0f0000da
	ldr      r0, [r6, #0x50]          ; 0210EDA8 500096e5
	cmp      r0, #0xf                 ; 0210EDAC 0f0050e3
	bne      .loc_0210EDE8            ; 0210EDB0 0c00001a
	ldr      r1, [r6, #0x24]          ; 0210EDB4 241096e5
	ldr      r8, [r6, #0x3c]          ; 0210EDB8 3c8096e5
	ldr      r2, [r6, #0x40]          ; 0210EDBC 402096e5
	ldm      r1, {r0, r1}             ; 0210EDC0 030091e8
	cmp      r2, r1                   ; 0210EDC4 010052e1
	cmpeq    r8, r0                   ; 0210EDC8 00005801
	beq      .loc_0210EDE8            ; 0210EDCC 0500000a
	str      r0, [r6, #0x3c]          ; 0210EDD0 3c0086e5
	str      r1, [r6, #0x40]          ; 0210EDD4 401086e5
	bl       Sub_020EE33C             ; 0210EDD8 577dffeb
	ldr      r0, [r6, #0x3c]          ; 0210EDDC 3c0096e5
	ldr      r1, [r6, #0x40]          ; 0210EDE0 401096e5
	bl       Sub_020ED0C4             ; 0210EDE4 b678ffeb
.loc_0210EDE8:
	cmn      r4, #3                   ; 0210EDE8 030074e3
	addeq    sp, sp, #0x50            ; 0210EDEC 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0210EDF0 f081bd08
	mov      r7, #1                   ; 0210EDF4 0170a0e3
	mov      r0, r7                   ; 0210EDF8 0700a0e1
	bl       Sub_020E2DB4             ; 0210EDFC ec4fffeb
	sub      r0, r7, #3               ; 0210EE00 030047e2
	cmp      r4, r0                   ; 0210EE04 000054e1
	ldreq    r0, [pc, #0x20c]         ; 0210EE08 0c029f05
	streq    r7, [r6, #0x34]          ; 0210EE0C 34708605
	addeq    sp, sp, #0x50            ; 0210EE10 50d08d02
	streq    r0, [r6, #0x2c]          ; 0210EE14 2c008605
	popeq    {r4, r5, r6, r7, r8, pc} ; 0210EE18 f081bd08
	ldr      r1, [r6, #0x24]          ; 0210EE1C 241096e5
	ldm      r1, {r0, r1}             ; 0210EE20 030091e8
	bl       Sub_0210EA70             ; 0210EE24 11ffffeb
	movs     r4, r0                   ; 0210EE28 0040b0e1
	moveq    r1, #2                   ; 0210EE2C 0210a003
	ldreq    r0, [pc, #0x1e4]         ; 0210EE30 e4019f05
	streq    r1, [r6, #0x34]          ; 0210EE34 34108605
	addeq    sp, sp, #0x50            ; 0210EE38 50d08d02
	streq    r0, [r6, #0x2c]          ; 0210EE3C 2c008605
	popeq    {r4, r5, r6, r7, r8, pc} ; 0210EE40 f081bd08
	mov      r0, #0                   ; 0210EE44 0000a0e3
	str      r0, [sp]                 ; 0210EE48 00008de5
	tst      r4, #2                   ; 0210EE4C 020014e3
	beq      .loc_0210EE64            ; 0210EE50 0300000a
	ldr      r0, [r6, #0x1c]          ; 0210EE54 1c0096e5
	mov      r1, #0x43                ; 0210EE58 4310a0e3
	bl       MsgGetString             ; 0210EE5C 825afeeb
	str      r0, [sp]                 ; 0210EE60 00008de5
.loc_0210EE64:
	tst      r4, #4                   ; 0210EE64 040014e3
	beq      .loc_0210EE7C            ; 0210EE68 0300000a
	ldr      r0, [r6, #0x1c]          ; 0210EE6C 1c0096e5
	mov      r1, #0x44                ; 0210EE70 4410a0e3
	bl       MsgGetString             ; 0210EE74 7c5afeeb
	str      r0, [sp]                 ; 0210EE78 00008de5
.loc_0210EE7C:
	tst      r4, #8                   ; 0210EE7C 080014e3
	beq      .loc_0210EE94            ; 0210EE80 0300000a
	ldr      r0, [r6, #0x1c]          ; 0210EE84 1c0096e5
	mov      r1, #0x45                ; 0210EE88 4510a0e3
	bl       MsgGetString             ; 0210EE8C 765afeeb
	str      r0, [sp]                 ; 0210EE90 00008de5
.loc_0210EE94:
	tst      r4, #0x10                ; 0210EE94 100014e3
	beq      .loc_0210EEAC            ; 0210EE98 0300000a
	ldr      r0, [r6, #0x1c]          ; 0210EE9C 1c0096e5
	mov      r1, #0x46                ; 0210EEA0 4610a0e3
	bl       MsgGetString             ; 0210EEA4 705afeeb
	str      r0, [sp]                 ; 0210EEA8 00008de5
.loc_0210EEAC:
	tst      r4, #0x20                ; 0210EEAC 200014e3
	beq      .loc_0210EEC4            ; 0210EEB0 0300000a
	ldr      r0, [r6, #0x1c]          ; 0210EEB4 1c0096e5
	mov      r1, #0x46                ; 0210EEB8 4610a0e3
	bl       MsgGetString             ; 0210EEBC 6a5afeeb
	str      r0, [sp]                 ; 0210EEC0 00008de5
.loc_0210EEC4:
	tst      r4, #0x40                ; 0210EEC4 400014e3
	beq      .loc_0210EEDC            ; 0210EEC8 0300000a
	ldr      r0, [r6, #0x1c]          ; 0210EECC 1c0096e5
	mov      r1, #0x47                ; 0210EED0 4710a0e3
	bl       MsgGetString             ; 0210EED4 645afeeb
	str      r0, [sp]                 ; 0210EED8 00008de5
.loc_0210EEDC:
	tst      r4, #1                   ; 0210EEDC 010014e3
	beq      .loc_0210EEF4            ; 0210EEE0 0300000a
	ldr      r0, [r6, #0x1c]          ; 0210EEE4 1c0096e5
	mov      r1, #0x37                ; 0210EEE8 3710a0e3
	bl       MsgGetString             ; 0210EEEC 5e5afeeb
	str      r0, [sp]                 ; 0210EEF0 00008de5
.loc_0210EEF4:
	cmp      r0, #0                   ; 0210EEF4 000050e3
	bne      .loc_0210EF08            ; 0210EEF8 0200001a
	mov      r0, #0                   ; 0210EEFC 0000a0e3
	bl       MsgGetStringBank7        ; 0210EF00 5bddffeb
	str      r0, [sp]                 ; 0210EF04 00008de5
.loc_0210EF08:
	mov      r0, #0x10                ; 0210EF08 1000a0e3
	orr      ip, r0, #0x200000        ; 0210EF0C 02c680e3
	sub      r4, r5, #1               ; 0210EF10 014045e2
	mov      r8, #0xb                 ; 0210EF14 0b80a0e3
	mov      r7, #0xc                 ; 0210EF18 0c70a0e3
	mov      lr, #0xd                 ; 0210EF1C 0de0a0e3
	mov      r3, #0xe                 ; 0210EF20 0e30a0e3
	add      r0, sp, #4               ; 0210EF24 04008de2
	add      r2, sp, #0               ; 0210EF28 00208de2
	mov      r1, r5                   ; 0210EF2C 0510a0e1
	str      r5, [sp, #4]             ; 0210EF30 04508de5
	str      r5, [sp, #8]             ; 0210EF34 08508de5
	str      r4, [sp, #0xc]           ; 0210EF38 0c408de5
	strb     r8, [sp, #0x10]          ; 0210EF3C 1080cde5
	strb     r7, [sp, #0x11]          ; 0210EF40 1170cde5
	strb     lr, [sp, #0x12]          ; 0210EF44 12e0cde5
	str      r5, [sp, #0x14]          ; 0210EF48 14508de5
	str      r5, [sp, #0x18]          ; 0210EF4C 18508de5
	str      r5, [sp, #0x28]          ; 0210EF50 28508de5
	str      r5, [sp, #0x30]          ; 0210EF54 30508de5
	str      ip, [sp, #0x2c]          ; 0210EF58 2cc08de5
	strb     r3, [sp, #0x38]          ; 0210EF5C 3830cde5
	bl       MsgWindowOpen            ; 0210EF60 d627feeb
	mov      r0, #3                   ; 0210EF64 0300a0e3
	bl       SoundEffectPlay          ; 0210EF68 99f4fdeb
	ldr      r0, [r6, #0x48]          ; 0210EF6C 480096e5
	mov      r1, r4                   ; 0210EF70 0410a0e1
	mov      r2, r5                   ; 0210EF74 0520a0e1
	bl       Sub_020E01E0             ; 0210EF78 9844ffeb
	mov      r0, r5                   ; 0210EF7C 0500a0e1
	bl       Sub_020E2DDC             ; 0210EF80 954fffeb
	mov      r0, #0x7d0               ; 0210EF84 7d0ea0e3
	add      sp, sp, #0x50            ; 0210EF88 50d08de2
	str      r0, [r6, #0x2c]          ; 0210EF8C 2c0086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0210EF90 f081bde8
.loc_0210EF94:
	bl       MsgWindowIsClosed        ; 0210EF94 f32efeeb
	cmp      r0, #0                   ; 0210EF98 000050e3
	movne    r0, #0x3e8               ; 0210EF9C fa0fa013
	add      sp, sp, #0x50            ; 0210EFA0 50d08de2
	strne    r0, [r6, #0x2c]          ; 0210EFA4 2c008615
	pop      {r4, r5, r6, r7, r8, pc} ; 0210EFA8 f081bde8
.loc_0210EFAC:
	ldr      r1, [r6, #0x34]          ; 0210EFAC 341096e5
	str      r1, [r6, #0x30]          ; 0210EFB0 301086e5
	ldr      r1, [r6, #0x20]          ; 0210EFB4 201096e5
	tst      r1, #1                   ; 0210EFB8 010011e3
	addeq    sp, sp, #0x50            ; 0210EFBC 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0210EFC0 f081bd08
	bl       Thunk_0210F26C           ; 0210EFC4 a80000eb
	bl       Sub_020EE234             ; 0210EFC8 997cffeb
	bl       Sub_020ED010             ; 0210EFCC 0f78ffeb
	add      r0, r4, #0x64            ; 0210EFD0 640084e2
	add      sp, sp, #0x50            ; 0210EFD4 50d08de2
	str      r0, [r6, #0x2c]          ; 0210EFD8 2c0086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0210EFDC f081bde8
.loc_0210EFE0:
	bl       Sub_020EE258             ; 0210EFE0 9c7cffeb
	cmp      r0, #0                   ; 0210EFE4 000050e3
	addeq    sp, sp, #0x50            ; 0210EFE8 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0210EFEC f081bd08
	bl       Sub_020ED034             ; 0210EFF0 0f78ffeb
	cmp      r0, #0                   ; 0210EFF4 000050e3
	addeq    sp, sp, #0x50            ; 0210EFF8 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0210EFFC f081bd08
	mov      r0, r6                   ; 0210F000 0600a0e1
	bl       Sub_0210F198             ; 0210F004 630000eb
	mov      r0, r6                   ; 0210F008 0600a0e1
	bl       TaskDelete               ; 0210F00C 41a8fdeb
	add      sp, sp, #0x50            ; 0210F010 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0210F014 f081bde8
	.word    0x0000044C          ; 0210F018
	.word    0x00002328          ; 0210F01C


Sub_0210F020::
; Leaf function (calls nothing)
; arm at 0x0210F020, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0210F020 08009fe5
	mov      r1, #0                   ; 0210F024 0010a0e3
	str      r1, [r0]                 ; 0210F028 001080e5
	bx       lr                       ; 0210F02C 1eff2fe1
	.word    0x0223BB80          ; 0210F030


Sub_0210F034::
; General logic (not yet identified)
; arm at 0x0210F034, 0x164 bytes
; calls: ObjCreate, CacheMpu_020EE1D0, CacheMpu_020ECFAC, Sub_020ECC44, MsgGetString, Sub_020ECEE0, Sub_020DFEAC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0210F034 f8432de9
	sub      sp, sp, #0x60            ; 0210F038 60d04de2
	mov      r8, #0                   ; 0210F03C 0080a0e3
	mov      r2, #0x61                ; 0210F040 6120a0e3
	mov      r1, #0x14                ; 0210F044 1410a0e3
	mov      r7, #3                   ; 0210F048 0370a0e3
	mov      sb, r0                   ; 0210F04C 0090a0e1
	str      r2, [sp, #0x3c]          ; 0210F050 3c208de5
	mov      r6, #1                   ; 0210F054 0160a0e3
	strb     r1, [sp, #0x54]          ; 0210F058 5410cde5
	add      r0, sp, #0x3c            ; 0210F05C 3c008de2
	str      r8, [sp, #0x40]          ; 0210F060 40808de5
	str      r8, [sp, #0x44]          ; 0210F064 44808de5
	strb     r7, [sp, #0x55]          ; 0210F068 5570cde5
	str      r0, [sp]                 ; 0210F06C 00008de5
	mov      r1, r6                   ; 0210F070 0610a0e1
	mov      r2, r8                   ; 0210F074 0820a0e1
	mov      r3, r8                   ; 0210F078 0830a0e1
	mov      r0, #0x1c                ; 0210F07C 1c00a0e3
	bl       ObjCreate                ; 0210F080 49d6fdeb
	str      r0, [sb, #0x38]          ; 0210F084 380089e5
	mov      r5, #2                   ; 0210F088 0250a0e3
	mov      r2, #6                   ; 0210F08C 0620a0e3
	mov      r0, #0xb                 ; 0210F090 0b00a0e3
	mov      r4, #0xa                 ; 0210F094 0a40a0e3
	mov      r1, #4                   ; 0210F098 0410a0e3
	strb     r0, [sp, #0x31]          ; 0210F09C 3100cde5
	add      r0, sp, #0x24            ; 0210F0A0 24008de2
	strb     r1, [sp, #0x39]          ; 0210F0A4 3910cde5
	str      r6, [sp, #0x24]          ; 0210F0A8 24608de5
	str      r5, [sp, #0x28]          ; 0210F0AC 28508de5
	strh     r6, [sp, #0x2c]          ; 0210F0B0 bc62cde1
	strh     r2, [sp, #0x2e]          ; 0210F0B4 be22cde1
	strb     r4, [sp, #0x30]          ; 0210F0B8 3040cde5
	strb     r5, [sp, #0x32]          ; 0210F0BC 3250cde5
	strb     r8, [sp, #0x33]          ; 0210F0C0 3380cde5
	strh     r6, [sp, #0x34]          ; 0210F0C4 b463cde1
	strb     r6, [sp, #0x36]          ; 0210F0C8 3660cde5
	strb     r5, [sp, #0x37]          ; 0210F0CC 3750cde5
	strb     r7, [sp, #0x38]          ; 0210F0D0 3870cde5
	strb     r2, [sp, #0x3a]          ; 0210F0D4 3a20cde5
	bl       CacheMpu_020EE1D0        ; 0210F0D8 3c7cffeb
	mov      r0, #0xc8                ; 0210F0DC c800a0e3
	str      r0, [sp, #0x14]          ; 0210F0E0 14008de5
	strb     r4, [sp, #0x1c]          ; 0210F0E4 1c40cde5
	strb     r4, [sp, #0x21]          ; 0210F0E8 2140cde5
	mov      r4, #0x98                ; 0210F0EC 9840a0e3
	str      r5, [sp, #0x10]          ; 0210F0F0 10508de5
	str      r6, [sp, #0xc]           ; 0210F0F4 0c608de5
	str      r4, [sp, #0x18]          ; 0210F0F8 18408de5
	strb     r8, [sp, #0x1d]          ; 0210F0FC 1d80cde5
	strb     r7, [sp, #0x1e]          ; 0210F100 1e70cde5
	strb     r7, [sp, #0x1f]          ; 0210F104 1f70cde5
	add      r0, sp, #0xc             ; 0210F108 0c008de2
	strb     r8, [sp, #0x20]          ; 0210F10C 2080cde5
	bl       CacheMpu_020ECFAC        ; 0210F110 a577ffeb
	sub      r0, r4, #0x99            ; 0210F114 990044e2
	str      r8, [sb, #0x3c]          ; 0210F118 3c8089e5
	str      r8, [sb, #0x40]          ; 0210F11C 408089e5
	str      r0, [sp]                 ; 0210F120 00008de5
	mov      r0, #7                   ; 0210F124 0700a0e3
	stmib    sp, {r0, r8}             ; 0210F128 01018de9
	mov      r0, r8                   ; 0210F12C 0800a0e1
	mov      r1, r6                   ; 0210F130 0610a0e1
	mov      r2, r6                   ; 0210F134 0620a0e1
	mov      r3, r8                   ; 0210F138 0830a0e1
	bl       Sub_020ECC44             ; 0210F13C c076ffeb
	str      r0, [sb, #0x44]          ; 0210F140 440089e5
	ldrh     r2, [r0, #0x12]          ; 0210F144 b221d0e1
	mov      r1, #0x38                ; 0210F148 3810a0e3
	orr      r2, r2, #3               ; 0210F14C 032082e3
	strh     r2, [r0, #0x12]          ; 0210F150 b221c0e1
	ldr      r0, [sb, #0x1c]          ; 0210F154 1c0099e5
	bl       MsgGetString             ; 0210F158 c359feeb
	mov      r1, r0                   ; 0210F15C 0010a0e1
	ldr      r0, [sb, #0x44]          ; 0210F160 440099e5
	bl       Sub_020ECEE0             ; 0210F164 5d77ffeb
	mov      r4, #0xf                 ; 0210F168 0f40a0e3
	; ptr 0x0214584C
	ldr      r1, [pc, #0x20]          ; 0210F16C 20109fe5
	mov      r2, r6                   ; 0210F170 0620a0e1
	mov      r0, r8                   ; 0210F174 0800a0e1
	mov      r3, r4                   ; 0210F178 0430a0e1
	str      r8, [sp]                 ; 0210F17C 00808de5
	bl       Sub_020DFEAC             ; 0210F180 4943ffeb
	str      r0, [sb, #0x48]          ; 0210F184 480089e5
	str      r4, [sb, #0x50]          ; 0210F188 504089e5
	add      sp, sp, #0x60            ; 0210F18C 60d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210F190 f883bde8
	.word    0x0214584C          ; 0210F194


Sub_0210F198::
; General logic (not yet identified)
; arm at 0x0210F198, 0x54 bytes
; calls: ObjDestroy, Sub_020ECE34, Sub_020DFFD8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0210F198 38402de9
	mov      r5, r0                   ; 0210F19C 0050a0e1
	ldr      r0, [r5, #0x38]          ; 0210F1A0 380095e5
	mvn      r4, #0                   ; 0210F1A4 0040e0e3
	cmp      r0, r4                   ; 0210F1A8 040050e1
	beq      .loc_0210F1B8            ; 0210F1AC 0100000a
	bl       ObjDestroy               ; 0210F1B0 fbd6fdeb
	str      r4, [r5, #0x38]          ; 0210F1B4 384085e5
.loc_0210F1B8:
	ldr      r0, [r5, #0x44]          ; 0210F1B8 440095e5
	cmp      r0, #0                   ; 0210F1BC 000050e3
	beq      .loc_0210F1D0            ; 0210F1C0 0200000a
	bl       Sub_020ECE34             ; 0210F1C4 1a77ffeb
	mov      r0, #0                   ; 0210F1C8 0000a0e3
	str      r0, [r5, #0x44]          ; 0210F1CC 440085e5
.loc_0210F1D0:
	ldr      r0, [r5, #0x48]          ; 0210F1D0 480095e5
	cmp      r0, #0                   ; 0210F1D4 000050e3
	poplt    {r3, r4, r5, pc}         ; 0210F1D8 3880bdb8
	bl       Sub_020DFFD8             ; 0210F1DC 7d43ffeb
	mvn      r0, #0                   ; 0210F1E0 0000e0e3
	str      r0, [r5, #0x48]          ; 0210F1E4 480085e5
	pop      {r3, r4, r5, pc}         ; 0210F1E8 3880bde8


Sub_0210F1EC::
; General logic (not yet identified)
; arm at 0x0210F1EC, 0x80 bytes
; calls: Sub_020E2CCC, Sub_020E2DB4, StorageCount
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0210F1EC 18402de9
	sub      sp, sp, #0x24            ; 0210F1F0 24d04de2
	mov      r2, #0                   ; 0210F1F4 0020a0e3
	mov      r1, #2                   ; 0210F1F8 0210a0e3
	mov      r4, r0                   ; 0210F1FC 0040a0e1
	str      r1, [sp, #4]             ; 0210F200 04108de5
	str      r2, [sp]                 ; 0210F204 00208de5
	str      r2, [sp, #8]             ; 0210F208 08208de5
	strh     r2, [sp, #0xc]           ; 0210F20C bc20cde1
	strh     r2, [sp, #0xe]           ; 0210F210 be20cde1
	strh     r2, [sp, #0x10]          ; 0210F214 b021cde1
	ldr      lr, [r4, #0x24]          ; 0210F218 24e094e5
	mov      r0, #0xff                ; 0210F21C ff00a0e3
	ldrsh    r3, [lr, #0xc]           ; 0210F220 fc30dee1
	orr      r2, r0, #0xe000          ; 0210F224 0e2a80e3
	add      r1, sp, #0               ; 0210F228 00108de2
	strh     r3, [sp, #0x12]          ; 0210F22C b231cde1
	ldrsh    ip, [lr, #0xa]           ; 0210F230 fac0dee1
	mov      r3, #5                   ; 0210F234 0530a0e3
	mov      r0, #0x200               ; 0210F238 020ca0e3
	strh     ip, [sp, #0x14]          ; 0210F23C b4c1cde1
	ldrsh    ip, [lr, #8]             ; 0210F240 f8c0dee1
	strh     ip, [sp, #0x16]          ; 0210F244 b6c1cde1
	strb     r3, [sp, #0x20]          ; 0210F248 2030cde5
	str      r2, [sp, #0x1c]          ; 0210F24C 1c208de5
	bl       Sub_020E2CCC             ; 0210F250 9d4effeb
	mov      r0, #1                   ; 0210F254 0100a0e3
	bl       Sub_020E2DB4             ; 0210F258 d54effeb
	bl       StorageCount             ; 0210F25C b97bfeeb
	str      r0, [r4, #0x28]          ; 0210F260 280084e5
	add      sp, sp, #0x24            ; 0210F264 24d08de2
	pop      {r3, r4, pc}             ; 0210F268 1880bde8


Thunk_0210F26C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0210F26C, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0210F26C 00c09fe5
	bx       ip                       ; 0210F270 1cff2fe1
	; func pointer -> Sub_020E2D64
	.word    0x020E2D64          ; 0210F274


Sub_0210F278::
; General logic (not yet identified)
; arm at 0x0210F278, 0x50 bytes
; calls: Sub_020E2E8C, Sub_020E2F1C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0210F278 10402de9
	mov      r4, r0                   ; 0210F27C 0040a0e1
	cmp      r1, #0                   ; 0210F280 000051e3
	bne      .loc_0210F2A8            ; 0210F284 0700001a
	mov      r0, #0                   ; 0210F288 0000a0e3
	str      r0, [r4]                 ; 0210F28C 000084e5
	str      r0, [r4, #4]             ; 0210F290 040084e5
	strh     r0, [r4, #0xc]           ; 0210F294 bc00c4e1
	strh     r0, [r4, #8]             ; 0210F298 b800c4e1
	strh     r0, [r4, #0xa]           ; 0210F29C ba00c4e1
	strh     r0, [r4, #0xe]           ; 0210F2A0 be00c4e1
	pop      {r4, pc}                 ; 0210F2A4 1080bde8
.loc_0210F2A8:
	bl       Sub_020E2E8C             ; 0210F2A8 f74effeb
	stm      r4, {r0, r1}             ; 0210F2AC 030084e8
	add      r0, r4, #0xe             ; 0210F2B0 0e0084e2
	add      r1, r4, #0xc             ; 0210F2B4 0c1084e2
	add      r2, r4, #0xa             ; 0210F2B8 0a2084e2
	add      r3, r4, #8               ; 0210F2BC 083084e2
	bl       Sub_020E2F1C             ; 0210F2C0 154fffeb
	pop      {r4, pc}                 ; 0210F2C4 1080bde8


Sub_0210F2C8::
; General logic (not yet identified)
; arm at 0x0210F2C8, 0x24 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0210F2C8 08402de9
	ldr      r0, [pc, #0x14]          ; 0210F2CC 14009fe5
	ldr      r0, [r0]                 ; 0210F2D0 000090e5
	cmp      r0, #0                   ; 0210F2D4 000050e3
	moveq    r0, #0                   ; 0210F2D8 0000a003
	popeq    {r3, pc}                 ; 0210F2DC 0880bd08
	bl       TaskFindById             ; 0210F2E0 9da7fdeb
	pop      {r3, pc}                 ; 0210F2E4 0880bde8
	.word    0x0223BB84          ; 0210F2E8


Sub_0210F2EC::
; General logic (not yet identified)
; arm at 0x0210F2EC, 0x88 bytes
; calls: CacheMpu_02079040, HeapAlloc, AllocCountInc, Sub_0210F41C, Sub_0210F908
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0210F2EC 70402de9
	ldr      r4, [pc, #0x6c]          ; 0210F2F0 6c409fe5
	mov      r6, r0                   ; 0210F2F4 0060a0e1
	ldr      r0, [r4]                 ; 0210F2F8 000094e5
	cmp      r0, #0                   ; 0210F2FC 000050e3
	movne    r0, #0                   ; 0210F300 0000a013
	popne    {r4, r5, r6, pc}         ; 0210F304 7080bd18
	; func pointer
	ldr      r0, [pc, #0x58]          ; 0210F308 58009fe5
	; func pointer
	ldr      r1, [pc, #0x58]          ; 0210F30C 58109fe5
	mov      r2, #0x200               ; 0210F310 022ca0e3
	bl       CacheMpu_02079040        ; 0210F314 49a7fdeb
	mov      r5, r0                   ; 0210F318 0050a0e1
	ldr      r0, [pc, #0x4c]          ; 0210F31C 4c009fe5
	ldr      r3, [r5, #0x14]          ; 0210F320 143095e5
	ldr      r0, [r0]                 ; 0210F324 000090e5
	mov      r1, #0xe8                ; 0210F328 e810a0e3
	mov      r2, #4                   ; 0210F32C 0420a0e3
	str      r3, [r4]                 ; 0210F330 003084e5
	bl       HeapAlloc                ; 0210F334 e464fceb
	movs     r4, r0                   ; 0210F338 0040b0e1
	beq      .loc_0210F344            ; 0210F33C 0000000a
	bl       AllocCountInc            ; 0210F340 74abfdeb
.loc_0210F344:
	mov      r0, r5                   ; 0210F344 0500a0e1
	mov      r1, r6                   ; 0210F348 0610a0e1
	str      r4, [r5, #0x48]          ; 0210F34C 484085e5
	bl       Sub_0210F41C             ; 0210F350 310000eb
	mov      r0, r5                   ; 0210F354 0500a0e1
	bl       Sub_0210F908             ; 0210F358 6a0100eb
	mov      r0, #1                   ; 0210F35C 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0210F360 7080bde8
	.word    0x0223BB84          ; 0210F364
	; func pointer -> Sub_0210F3CC
	.word    0x0210F3CC          ; 0210F368
	; func pointer -> Sub_0210F3DC
	.word    0x0210F3DC          ; 0210F36C
	.word    0x02173614          ; 0210F370


Sub_0210F374::
; General logic (not yet identified)
; arm at 0x0210F374, 0x18 bytes
; calls: Sub_0210F3B0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0210F374 08402de9
	bl       Sub_0210F3B0             ; 0210F378 0c0000eb
	cmp      r0, #0                   ; 0210F37C 000050e3
	moveq    r0, #1                   ; 0210F380 0100a003
	movne    r0, #0                   ; 0210F384 0000a013
	pop      {r3, pc}                 ; 0210F388 0880bde8


Sub_0210F38C::
; General logic (not yet identified)
; arm at 0x0210F38C, 0x24 bytes
; calls: Sub_0210F2C8
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0210F38C 08402de9
	bl       Sub_0210F2C8             ; 0210F390 ccffffeb
	cmp      r0, #0                   ; 0210F394 000050e3
	moveq    r0, #0                   ; 0210F398 0000a003
	ldrne    r1, [r0, #0x44]          ; 0210F39C 44109015
	orrne    r1, r1, #0x80000000      ; 0210F3A0 02118113
	strne    r1, [r0, #0x44]          ; 0210F3A4 44108015
	movne    r0, #1                   ; 0210F3A8 0100a013
	pop      {r3, pc}                 ; 0210F3AC 0880bde8


Sub_0210F3B0::
; Leaf function (calls nothing)
; arm at 0x0210F3B0, 0x1C bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0210F3B0 10009fe5
	ldr      r0, [r0]                 ; 0210F3B4 000090e5
	cmp      r0, #0                   ; 0210F3B8 000050e3
	moveq    r0, #1                   ; 0210F3BC 0100a003
	movne    r0, #0                   ; 0210F3C0 0000a013
	bx       lr                       ; 0210F3C4 1eff2fe1
	.word    0x0223BB84          ; 0210F3C8


Sub_0210F3CC::
; General logic (not yet identified)
; arm at 0x0210F3CC, 0x10 bytes
; calls: TaskGetCurrent, Sub_0210F7D0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0210F3CC 08402de9
	bl       TaskGetCurrent           ; 0210F3D0 5aa7fdeb
	bl       Sub_0210F7D0             ; 0210F3D4 fd0000eb
	pop      {r3, pc}                 ; 0210F3D8 0880bde8


Sub_0210F3DC::
; General logic (not yet identified)
; arm at 0x0210F3DC, 0x40 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0210F3DC 10402de9
	bl       TaskGetCurrent           ; 0210F3E0 56a7fdeb
	ldr      r4, [r0, #0x48]          ; 0210F3E4 484090e5
	cmp      r4, #0                   ; 0210F3E8 000054e3
	beq      .loc_0210F3F4            ; 0210F3EC 0000000a
	bl       AllocCountDec            ; 0210F3F0 4eabfdeb
.loc_0210F3F4:
	ldr      r0, [pc, #0x18]          ; 0210F3F4 18009fe5
	mov      r1, r4                   ; 0210F3F8 0410a0e1
	ldr      r0, [r0]                 ; 0210F3FC 000090e5
	bl       HeapFree                 ; 0210F400 bd64fceb
	ldr      r0, [pc, #0xc]           ; 0210F404 0c009fe5
	mov      r1, #0                   ; 0210F408 0010a0e3
	str      r1, [r0]                 ; 0210F40C 001080e5
	pop      {r4, pc}                 ; 0210F410 1080bde8
	.word    0x02173614          ; 0210F414
	.word    0x0223BB84          ; 0210F418


Sub_0210F41C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0210F41C, 0x3B4 bytes
; calls: DigimonFindByUid, MiCpuCopy8, Thunk_020AE190, ResourceRefAcquire, Thunk_02088138, Sub_02087A48, Sub_02088154, Sub_020881FC ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0210F41C f04f2de9
	sub      sp, sp, #0xa4            ; 0210F420 a4d04de2
	mov      sl, r0                   ; 0210F424 00a0a0e1
	ldr      r7, [sl, #0x48]          ; 0210F428 48709ae5
	mov      r5, r1                   ; 0210F42C 0150a0e1
	add      r4, sl, #0x1c            ; 0210F430 1c408ae2
	ldm      r5!, {r0, r1, r2, r3}    ; 0210F434 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0210F438 0f00a4e8
	ldm      r5, {r0, r1, r2, r3}     ; 0210F43C 0f0095e8
	stm      r4, {r0, r1, r2, r3}     ; 0210F440 0f0084e8
	ldr      r0, [sl, #0x24]          ; 0210F444 24009ae5
	ldr      r1, [sl, #0x28]          ; 0210F448 28109ae5
	mov      r6, #0                   ; 0210F44C 0060a0e3
	bl       DigimonFindByUid         ; 0210F450 957afeeb
	str      r0, [sl, #0x3c]          ; 0210F454 3c008ae5
	ldr      r0, [sl, #0x2c]          ; 0210F458 2c009ae5
	ldr      r1, [sl, #0x30]          ; 0210F45C 30109ae5
	bl       DigimonFindByUid         ; 0210F460 917afeeb
	str      r0, [sl, #0x40]          ; 0210F464 40008ae5
	ldr      r0, [sl, #0x3c]          ; 0210F468 3c009ae5
	add      r1, r7, #0x3c            ; 0210F46C 3c1087e2
	mov      r2, #0x78                ; 0210F470 7820a0e3
	bl       MiCpuCopy8               ; 0210F474 21e3fbeb
	ldr      r1, [sl, #0x40]          ; 0210F478 40109ae5
	add      r0, r7, #0x3c            ; 0210F47C 3c0087e2
	bl       Thunk_020AE190           ; 0210F480 427bfeeb
	mov      r2, r6                   ; 0210F484 0620a0e1
	mvn      r1, #0                   ; 0210F488 0010e0e3
.loc_0210F48C:
	add      r0, r7, r2, lsl #2       ; 0210F48C 020187e0
	add      r2, r2, #1               ; 0210F490 012082e2
	str      r1, [r0, #0xb4]          ; 0210F494 b41080e5
	cmp      r2, #6                   ; 0210F498 060052e3
	blt      .loc_0210F48C            ; 0210F49C faffffba
	mov      r0, #0                   ; 0210F4A0 0000a0e3
	str      r1, [r7, #0xcc]          ; 0210F4A4 cc1087e5
	bl       ResourceRefAcquire       ; 0210F4A8 1fe6fdeb
	mov      r4, #0x33                ; 0210F4AC 3340a0e3
	mov      r0, r4                   ; 0210F4B0 0400a0e1
	bl       Thunk_02088138           ; 0210F4B4 1fe3fdeb
	; ptr 0x02145860
	ldr      r2, [pc, #0x304]         ; 0210F4B8 04239fe5
	ldrh     r8, [sl, #0x3a]          ; 0210F4BC ba83dae1
	ldrh     r5, [r2]                 ; 0210F4C0 b050d2e1
	ldrh     r3, [r2, #2]             ; 0210F4C4 b230d2e1
	add      r1, sp, #0x10            ; 0210F4C8 10108de2
	strh     r5, [sp, #0x10]          ; 0210F4CC b051cde1
	strh     r3, [sp, #0x12]          ; 0210F4D0 b231cde1
	ldrh     sb, [r2, #4]             ; 0210F4D4 b490d2e1
	ldrh     r5, [r2, #6]             ; 0210F4D8 b650d2e1
	; ptr 0x0214585C
	ldr      r3, [pc, #0x2e4]         ; 0210F4DC e4329fe5
	add      r0, sp, #0xc             ; 0210F4E0 0c008de2
	strh     sb, [sp, #0x14]          ; 0210F4E4 b491cde1
	strh     r5, [sp, #0x16]          ; 0210F4E8 b651cde1
	ldrh     r5, [r3, #2]             ; 0210F4EC b250d3e1
	ldrh     sb, [r3]                 ; 0210F4F0 b090d3e1
	mov      r2, r4                   ; 0210F4F4 0420a0e1
	strh     r5, [sp, #0xe]           ; 0210F4F8 be50cde1
	strh     sb, [sp, #0xc]           ; 0210F4FC bc90cde1
	ldrb     r5, [sl, #0x34]          ; 0210F500 3450dae5
	mov      r3, r8                   ; 0210F504 0830a0e1
	str      r5, [sp]                 ; 0210F508 00508de5
	str      r1, [sp, #4]             ; 0210F50C 04108de5
	str      r0, [sp, #8]             ; 0210F510 08008de5
	ldr      r0, [sl, #0x1c]          ; 0210F514 1c009ae5
	ldr      r1, [sl, #0x20]          ; 0210F518 20109ae5
	bl       Sub_02087A48             ; 0210F51C 49e1fdeb
	mov      r0, r4                   ; 0210F520 0400a0e1
	bl       Sub_02088154             ; 0210F524 0ae3fdeb
	add      r0, r8, r0               ; 0210F528 000088e0
	lsl      r0, r0, #0x10            ; 0210F52C 0008a0e1
	lsr      r8, r0, #0x10            ; 0210F530 2088a0e1
	mov      r0, r4                   ; 0210F534 0400a0e1
	bl       Sub_020881FC             ; 0210F538 2fe3fdeb
	ldr      r0, [pc, #0x288]         ; 0210F53C 88029fe5
	mov      r1, #0x1e0               ; 0210F540 1e1ea0e3
	ldr      r0, [r0]                 ; 0210F544 000090e5
	mov      r2, #4                   ; 0210F548 0420a0e3
	bl       HeapAlloc                ; 0210F54C 5e64fceb
	movs     r4, r0                   ; 0210F550 0040b0e1
	beq      .loc_0210F55C            ; 0210F554 0000000a
	bl       AllocCountInc            ; 0210F558 eeaafdeb
.loc_0210F55C:
	str      r4, [r7, #4]             ; 0210F55C 044087e5
	mov      sb, #0                   ; 0210F560 0090a0e3
	mov      fp, #0x1c                ; 0210F564 1cb0a0e3
	mov      r5, #7                   ; 0210F568 0750a0e3
	mov      r4, #9                   ; 0210F56C 0940a0e3
.loc_0210F570:
	ldr      r0, [sl, #0x1c]          ; 0210F570 1c009ae5
	lsr      r1, sb, #0x1f            ; 0210F574 a91fa0e1
	str      r0, [sp, #0x74]          ; 0210F578 74008de5
	ldr      r2, [sl, #0x20]          ; 0210F57C 20209ae5
	rsb      r0, r1, sb, lsl #31      ; 0210F580 890f61e0
	adds     r0, r1, r0, ror #31      ; 0210F584 e00f91e0
	str      r2, [sp, #0x78]          ; 0210F588 78208de5
	str      r6, [sp, #0x7c]          ; 0210F58C 7c608de5
	str      r5, [sp, #0x80]          ; 0210F590 80508de5
	ldrb     r0, [sl, #0x34]          ; 0210F594 3400dae5
	add      r1, sp, #0x74            ; 0210F598 74108de2
	add      r0, r0, #3               ; 0210F59C 030080e2
	str      r0, [sp, #0x84]          ; 0210F5A0 84008de5
	movne    r0, #0xf                 ; 0210F5A4 0f00a013
	moveq    r0, #0xe                 ; 0210F5A8 0e00a003
	str      r0, [sp, #0x8c]          ; 0210F5AC 8c008de5
	mov      r0, #2                   ; 0210F5B0 0200a0e3
	strh     fp, [sp, #0x94]          ; 0210F5B4 b4b9cde1
	strh     r0, [sp, #0x96]          ; 0210F5B8 b609cde1
	strh     r0, [sp, #0x98]          ; 0210F5BC b809cde1
	lsl      r0, sb, #1               ; 0210F5C0 8900a0e1
	add      r0, r0, #9               ; 0210F5C4 090080e2
	strh     r0, [sp, #0x9a]          ; 0210F5C8 ba09cde1
	ldrsh    r3, [sp, #0x94]          ; 0210F5CC f439dde1
	ldrsh    r0, [sp, #0x96]          ; 0210F5D0 f609dde1
	str      r4, [sp, #0x88]          ; 0210F5D4 88408de5
	str      r8, [sp, #0x90]          ; 0210F5D8 90808de5
	smulbb   r0, r3, r0               ; 0210F5DC 830060e1
	lsl      r0, r0, #0x11            ; 0210F5E0 8008a0e1
	strh     r6, [sp, #0x9c]          ; 0210F5E4 bc69cde1
	add      r0, r8, r0, lsr #16      ; 0210F5E8 200888e0
	lsl      r0, r0, #0x10            ; 0210F5EC 0008a0e1
	lsr      r8, r0, #0x10            ; 0210F5F0 2088a0e1
	ldr      r2, [r7, #4]             ; 0210F5F4 042097e5
	mov      r0, #0x50                ; 0210F5F8 5000a0e3
	mla      r0, sb, r0, r2           ; 0210F5FC 992020e0
	bl       Thunk_02088E5C           ; 0210F600 15e6fdeb
	add      sb, sb, #1               ; 0210F604 019089e2
	cmp      sb, #6                   ; 0210F608 060059e3
	blt      .loc_0210F570            ; 0210F60C d7ffffba
	mov      fp, #1                   ; 0210F610 01b0a0e3
	mov      r4, #0xd                 ; 0210F614 0d40a0e3
	mov      r0, fp                   ; 0210F618 0b00a0e1
	mov      r1, r4                   ; 0210F61C 0410a0e1
	bl       Memcpy_020A5950          ; 0210F620 ca58feeb
	sub      r1, r4, #0xe             ; 0210F624 0e1044e2
	str      r0, [r7]                 ; 0210F628 000087e5
	cmp      r0, r1                   ; 0210F62C 010050e1
	bne      .loc_0210F658            ; 0210F630 0800001a
	bl       MsgAllocSlot             ; 0210F634 e358feeb
	mov      r1, fp                   ; 0210F638 0b10a0e1
	mov      r2, r4                   ; 0210F63C 0420a0e1
	mov      r3, r6                   ; 0210F640 0630a0e1
	str      r0, [r7]                 ; 0210F644 000087e5
	bl       MsgLoadPack              ; 0210F648 0258feeb
	ldr      r0, [sl, #0x44]          ; 0210F64C 44009ae5
	orr      r0, r0, #8               ; 0210F650 080080e3
	str      r0, [sl, #0x44]          ; 0210F654 44008ae5
.loc_0210F658:
	ldr      r1, [sl, #0x1c]          ; 0210F658 1c109ae5
	mov      r0, #0x10                ; 0210F65C 1000a0e3
	mov      r4, #0x28                ; 0210F660 2840a0e3
	str      r1, [sp, #0x60]          ; 0210F664 60108de5
	str      r0, [sp, #0x68]          ; 0210F668 68008de5
	str      fp, [sp, #0x64]          ; 0210F66C 64b08de5
	str      r4, [sp, #0x6c]          ; 0210F670 6c408de5
	ldrb     r2, [sl, #0x35]          ; 0210F674 3520dae5
	add      r1, sp, #0x60            ; 0210F678 60108de2
	add      r0, r7, #0xc             ; 0210F67C 0c0087e2
	strb     r2, [sp, #0x70]          ; 0210F680 7020cde5
	ldrb     r2, [sl, #0x37]          ; 0210F684 3720dae5
	strb     r2, [sp, #0x71]          ; 0210F688 7120cde5
	ldrb     r2, [sl, #0x38]          ; 0210F68C 3820dae5
	strb     r2, [sp, #0x72]          ; 0210F690 7220cde5
	bl       Sub_020F8B30             ; 0210F694 25a5ffeb
	ldr      r1, [sl, #0x3c]          ; 0210F698 3c109ae5
	add      r0, r7, #0xc             ; 0210F69C 0c0087e2
	sub      r2, r4, #0x29            ; 0210F6A0 292044e2
	bl       Sub_020F8FB8             ; 0210F6A4 43a6ffeb
	mov      r0, #0x61                ; 0210F6A8 6100a0e3
	str      r0, [sp, #0x3c]          ; 0210F6AC 3c008de5
	ldrb     r0, [sl, #0x38]          ; 0210F6B0 3800dae5
	mov      r8, #0                   ; 0210F6B4 0080a0e3
	add      r5, sp, #0x3c            ; 0210F6B8 3c508de2
	strb     r0, [sp, #0x54]          ; 0210F6BC 5400cde5
	ldrb     r0, [sl, #0x37]          ; 0210F6C0 3700dae5
	mov      r4, #0x35                ; 0210F6C4 3540a0e3
	mov      sb, r8                   ; 0210F6C8 0890a0e1
	strb     r0, [sp, #0x55]          ; 0210F6CC 5500cde5
	mov      r6, #0x94                ; 0210F6D0 9460a0e3
.loc_0210F6D4:
	add      r0, r8, #4               ; 0210F6D4 040088e2
	lsl      r0, r0, #1               ; 0210F6D8 8000a0e1
	add      r0, r0, #1               ; 0210F6DC 010080e2
	lsl      r0, r0, #3               ; 0210F6E0 8001a0e1
	str      r6, [sp, #0x40]          ; 0210F6E4 40608de5
	str      r0, [sp, #0x44]          ; 0210F6E8 44008de5
	ldr      r0, [sl, #0x1c]          ; 0210F6EC 1c009ae5
	mov      r1, #0                   ; 0210F6F0 0010a0e3
	str      r5, [sp]                 ; 0210F6F4 00508de5
	ldrb     r2, [sl, #0x35]          ; 0210F6F8 3520dae5
	cmp      r0, #0                   ; 0210F6FC 000050e3
	movne    r1, fp                   ; 0210F700 0b10a011
	add      r2, r2, #4               ; 0210F704 042082e2
	mov      r0, r4                   ; 0210F708 0400a0e1
	mov      r3, sb                   ; 0210F70C 0930a0e1
	and      r2, r2, #0xff            ; 0210F710 ff2002e2
	bl       ObjCreate                ; 0210F714 a4d4fdeb
	add      r1, r7, r8, lsl #2       ; 0210F718 081187e0
	add      r8, r8, #1               ; 0210F71C 018088e2
	str      r0, [r1, #0xb4]          ; 0210F720 b40081e5
	cmp      r8, #6                   ; 0210F724 060058e3
	blt      .loc_0210F6D4            ; 0210F728 e9ffffba
	ldr      r0, [sl, #0x3c]          ; 0210F72C 3c009ae5
	ldrsh    r0, [r0, #0xc]           ; 0210F730 fc00d0e1
	bl       SpeciesGetInfo           ; 0210F734 2774feeb
	cmp      r0, #0                   ; 0210F738 000050e3
	ldrne    r1, [r0]                 ; 0210F73C 00109015
	cmpne    r1, #0                   ; 0210F740 00005113
	beq      .loc_0210F7B8            ; 0210F744 1b00000a
	ldr      r1, [r0, #4]             ; 0210F748 041090e5
	ldrsh    r1, [r1]                 ; 0210F74C f010d1e1
	cmp      r1, #0                   ; 0210F750 000051e3
	blt      .loc_0210F7B8            ; 0210F754 170000ba
	mov      r4, #0x65                ; 0210F758 6540a0e3
	mov      r3, #0xe0                ; 0210F75C e030a0e3
	mov      r2, #0x34                ; 0210F760 3420a0e3
	mov      r1, #5                   ; 0210F764 0510a0e3
	str      r3, [sp, #0x1c]          ; 0210F768 1c308de5
	str      r2, [sp, #0x20]          ; 0210F76C 20208de5
	str      r4, [sp, #0x18]          ; 0210F770 18408de5
	str      r1, [sp, #0x28]          ; 0210F774 28108de5
	ldrb     r1, [sl, #0x38]          ; 0210F778 3810dae5
	add      r2, sp, #0x18            ; 0210F77C 18208de2
	mov      r3, #0                   ; 0210F780 0030a0e3
	strb     r1, [sp, #0x30]          ; 0210F784 3010cde5
	ldrb     r1, [sl, #0x37]          ; 0210F788 3710dae5
	strb     r1, [sp, #0x31]          ; 0210F78C 3110cde5
	ldr      r1, [sl, #0x1c]          ; 0210F790 1c109ae5
	str      r2, [sp]                 ; 0210F794 00208de5
	ldr      r0, [r0, #4]             ; 0210F798 040090e5
	cmp      r1, #0                   ; 0210F79C 000051e3
	movne    sb, #1                   ; 0210F7A0 0190a013
	ldrb     r2, [sl, #0x36]          ; 0210F7A4 3620dae5
	ldrsh    r0, [r0]                 ; 0210F7A8 f000d0e1
	mov      r1, sb                   ; 0210F7AC 0910a0e1
	bl       ObjCreate                ; 0210F7B0 7dd4fdeb
	str      r0, [r7, #0xcc]          ; 0210F7B4 cc0087e5
.loc_0210F7B8:
	mov      r0, #1                   ; 0210F7B8 0100a0e3
	add      sp, sp, #0xa4            ; 0210F7BC a4d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0210F7C0 f08fbde8
	.word    0x02145860          ; 0210F7C4
	.word    0x0214585C          ; 0210F7C8
	.word    0x02173614          ; 0210F7CC


Sub_0210F7D0::
; General logic (not yet identified)
; arm at 0x0210F7D0, 0x2C bytes
; calls: Sub_0210F7FC, TaskDelete
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0210F7D0 10402de9
	mov      r4, r0                   ; 0210F7D4 0040a0e1
	ldr      r1, [r4, #0x44]          ; 0210F7D8 441094e5
	tst      r1, #0x80000000          ; 0210F7DC 020111e3
	moveq    r0, #1                   ; 0210F7E0 0100a003
	popeq    {r4, pc}                 ; 0210F7E4 1080bd08
	bl       Sub_0210F7FC             ; 0210F7E8 030000eb
	mov      r0, r4                   ; 0210F7EC 0400a0e1
	bl       TaskDelete               ; 0210F7F0 48a6fdeb
	mov      r0, #1                   ; 0210F7F4 0100a0e3
	pop      {r4, pc}                 ; 0210F7F8 1080bde8


Sub_0210F7FC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0210F7FC, 0x10C bytes
; calls: ObjDestroy, Sub_020F8F1C, MsgFreeSlot, GfxResourceFree, AllocCountDec, HeapFree, Sub_0207B7B0, GfxDrawClipped ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0210F7FC f0402de9
	sub      sp, sp, #0xc             ; 0210F800 0cd04de2
	mov      r5, r0                   ; 0210F804 0050a0e1
	ldr      r4, [r5, #0x48]          ; 0210F808 484095e5
	mov      r7, #0                   ; 0210F80C 0070a0e3
	mvn      r6, #0                   ; 0210F810 0060e0e3
.loc_0210F814:
	add      r0, r4, r7, lsl #2       ; 0210F814 070184e0
	ldr      r0, [r0, #0xb4]          ; 0210F818 b40090e5
	cmp      r0, r6                   ; 0210F81C 060050e1
	beq      .loc_0210F830            ; 0210F820 0200000a
	bl       ObjDestroy               ; 0210F824 5ed5fdeb
	add      r0, r4, r7, lsl #2       ; 0210F828 070184e0
	str      r6, [r0, #0xb4]          ; 0210F82C b46080e5
.loc_0210F830:
	add      r7, r7, #1               ; 0210F830 017087e2
	cmp      r7, #6                   ; 0210F834 060057e3
	blt      .loc_0210F814            ; 0210F838 f5ffffba
	ldr      r0, [r4, #0xcc]          ; 0210F83C cc0094e5
	mvn      r6, #0                   ; 0210F840 0060e0e3
	cmp      r0, r6                   ; 0210F844 060050e1
	beq      .loc_0210F854            ; 0210F848 0100000a
	bl       ObjDestroy               ; 0210F84C 54d5fdeb
	str      r6, [r4, #0xcc]          ; 0210F850 cc6084e5
.loc_0210F854:
	add      r0, r4, #0xc             ; 0210F854 0c0084e2
	bl       Sub_020F8F1C             ; 0210F858 afa5ffeb
	ldr      r0, [r5, #0x44]          ; 0210F85C 440095e5
	tst      r0, #8                   ; 0210F860 080010e3
	beq      .loc_0210F870            ; 0210F864 0100000a
	ldr      r0, [r4]                 ; 0210F868 000094e5
	bl       MsgFreeSlot              ; 0210F86C e957feeb
.loc_0210F870:
	mov      r7, #0                   ; 0210F870 0070a0e3
	mov      r6, #0x50                ; 0210F874 5060a0e3
.loc_0210F878:
	ldr      r0, [r4, #4]             ; 0210F878 040094e5
	mla      r0, r7, r6, r0           ; 0210F87C 970620e0
	bl       GfxResourceFree          ; 0210F880 64e6fdeb
	add      r7, r7, #1               ; 0210F884 017087e2
	cmp      r7, #6                   ; 0210F888 060057e3
	blt      .loc_0210F878            ; 0210F88C f9ffffba
	ldr      r4, [r4, #4]             ; 0210F890 044094e5
	cmp      r4, #0                   ; 0210F894 000054e3
	beq      .loc_0210F8A0            ; 0210F898 0000000a
	bl       AllocCountDec            ; 0210F89C 23aafdeb
.loc_0210F8A0:
	ldr      r0, [pc, #0x5c]          ; 0210F8A0 5c009fe5
	mov      r1, r4                   ; 0210F8A4 0410a0e1
	ldr      r0, [r0]                 ; 0210F8A8 000090e5
	bl       HeapFree                 ; 0210F8AC 9263fceb
	mov      r4, #0                   ; 0210F8B0 0040a0e3
	mov      r6, #0x20                ; 0210F8B4 2060a0e3
	str      r6, [sp]                 ; 0210F8B8 00608de5
	ldr      r0, [r5, #0x1c]          ; 0210F8BC 1c0095e5
	ldr      r1, [r5, #0x20]          ; 0210F8C0 201095e5
	mov      r2, r4                   ; 0210F8C4 0420a0e1
	mov      r3, r4                   ; 0210F8C8 0430a0e1
	bl       Sub_0207B7B0             ; 0210F8CC b7affdeb
	str      r6, [sp]                 ; 0210F8D0 00608de5
	mov      r0, #0x18                ; 0210F8D4 1800a0e3
	stmib    sp, {r0, r4}             ; 0210F8D8 11008de9
	ldr      r0, [r5, #0x1c]          ; 0210F8DC 1c0095e5
	ldr      r1, [r5, #0x20]          ; 0210F8E0 201095e5
	mov      r2, r4                   ; 0210F8E4 0420a0e1
	mov      r3, r4                   ; 0210F8E8 0430a0e1
	bl       GfxDrawClipped           ; 0210F8EC 00b7fdeb
	mov      r0, r4                   ; 0210F8F0 0400a0e1
	bl       ResourceRefRelease       ; 0210F8F4 2ae5fdeb
	mov      r0, #1                   ; 0210F8F8 0100a0e3
	add      sp, sp, #0xc             ; 0210F8FC 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0210F900 f080bde8
	.word    0x02173614          ; 0210F904


Sub_0210F908::
; References strings: "%3d/%3d"
; Uses multiply instructions
; Contains a loop
; arm at 0x0210F908, 0x4FC bytes
; calls: Sub_02089268, MsgGetString, CanvasDrawText, CanvasUpload, Sub_0201B7F0, Sub_020E9B74
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0210F908 f84f2de9
	sub      sp, sp, #0x40            ; 0210F90C 40d04de2
	; ptr 0x02145868
	ldr      r1, [pc, #0x4b0]         ; 0210F910 b0149fe5
	mov      sb, r0                   ; 0210F914 0090a0e1
	ldrh     r6, [r1]                 ; 0210F918 b060d1e1
	ldrh     r5, [r1, #2]             ; 0210F91C b250d1e1
	ldrh     r4, [r1, #4]             ; 0210F920 b440d1e1
	ldrh     r3, [r1, #6]             ; 0210F924 b630d1e1
	ldrh     r2, [r1, #8]             ; 0210F928 b820d1e1
	ldrh     r0, [r1, #0xa]           ; 0210F92C ba00d1e1
	strh     r6, [sp, #0x34]          ; 0210F930 b463cde1
	mov      r6, #0                   ; 0210F934 0060a0e3
	strh     r4, [sp, #0x38]          ; 0210F938 b843cde1
	ldr      r7, [sb, #0x48]          ; 0210F93C 487099e5
	add      fp, sp, #0x34            ; 0210F940 34b08de2
	strh     r5, [sp, #0x36]          ; 0210F944 b653cde1
	strh     r3, [sp, #0x3a]          ; 0210F948 ba33cde1
	strh     r2, [sp, #0x3c]          ; 0210F94C bc23cde1
	strh     r0, [sp, #0x3e]          ; 0210F950 be03cde1
	mvn      r4, #0                   ; 0210F954 0040e0e3
	mov      r8, r6                   ; 0210F958 0680a0e1
.loc_0210F95C:
	mov      r0, #0x50                ; 0210F95C 5000a0e3
	mul      sl, r6, r0               ; 0210F960 96000ae0
	ldr      r0, [r7, #4]             ; 0210F964 040097e5
	mov      r1, #9                   ; 0210F968 0910a0e3
	add      r0, r0, sl               ; 0210F96C 0a0080e0
	bl       Sub_02089268             ; 0210F970 3ce6fdeb
	lsl      r0, r6, #1               ; 0210F974 8600a0e1
	ldrh     r1, [fp, r0]             ; 0210F978 b0109be1
	ldr      r0, [r7]                 ; 0210F97C 000097e5
	bl       MsgGetString             ; 0210F980 b957feeb
	ldr      r5, [r7, #4]             ; 0210F984 045097e5
	mov      r1, r8                   ; 0210F988 0810a0e1
	str      r4, [sp]                 ; 0210F98C 00408de5
	str      r0, [sp, #4]             ; 0210F990 04008de5
	add      r0, r5, sl               ; 0210F994 0a0085e0
	mov      r2, r8                   ; 0210F998 0820a0e1
	mov      r3, r8                   ; 0210F99C 0830a0e1
	bl       CanvasDrawText           ; 0210F9A0 35e6fdeb
	add      r0, r5, sl               ; 0210F9A4 0a0085e0
	bl       CanvasUpload             ; 0210F9A8 3de6fdeb
	add      r6, r6, #1               ; 0210F9AC 016086e2
	cmp      r6, #6                   ; 0210F9B0 060056e3
	blt      .loc_0210F95C            ; 0210F9B4 e8ffffba
	add      r5, r7, #0xd8            ; 0210F9B8 d85087e2
	mvn      fp, #0                   ; 0210F9BC 00b0e0e3
	mov      sl, #0                   ; 0210F9C0 00a0a0e3
.loc_0210F9C4:
	mov      r0, #0x50                ; 0210F9C4 5000a0e3
	mul      r6, r8, r0               ; 0210F9C8 980006e0
	ldr      r0, [r7, #4]             ; 0210F9CC 040097e5
	mov      r1, #1                   ; 0210F9D0 0110a0e3
	add      r0, r0, r6               ; 0210F9D4 060080e0
	bl       Sub_02089268             ; 0210F9D8 22e6fdeb
	cmp      r8, #0                   ; 0210F9DC 000058e3
	bne      .loc_0210FA00            ; 0210F9E0 0600001a
	ldr      r1, [sb, #0x3c]          ; 0210F9E4 3c1099e5
	; ptr 0x0215B42C
	ldr      r2, [pc, #0x3dc]         ; 0210F9E8 dc239fe5
	ldrsh    r3, [r1, #0x2a]          ; 0210F9EC fa32d1e1
	add      r0, r7, #0xd0            ; 0210F9F0 d00087e2
	mov      r1, #8                   ; 0210F9F4 0810a0e3
	strh     r3, [sp, #0x26]          ; 0210F9F8 b632cde1
	bl       Sub_0201B7F0             ; 0210F9FC 7b2ffceb
.loc_0210FA00:
	cmp      r8, #1                   ; 0210FA00 010058e3
	bne      .loc_0210FA24            ; 0210FA04 0600001a
	ldr      r1, [sb, #0x3c]          ; 0210FA08 3c1099e5
	; ptr 0x0215B430
	ldr      r2, [pc, #0x3bc]         ; 0210FA0C bc239fe5
	ldrsh    r3, [r1, #0x2e]          ; 0210FA10 fe32d1e1
	add      r0, r7, #0xd0            ; 0210FA14 d00087e2
	mov      r1, #8                   ; 0210FA18 0810a0e3
	strh     r3, [sp, #0x28]          ; 0210FA1C b832cde1
	bl       Sub_0201B7F0             ; 0210FA20 722ffceb
.loc_0210FA24:
	cmp      r8, #2                   ; 0210FA24 020058e3
	bne      .loc_0210FA48            ; 0210FA28 0600001a
	ldr      r1, [sb, #0x3c]          ; 0210FA2C 3c1099e5
	; ptr 0x0215B434
	ldr      r2, [pc, #0x39c]         ; 0210FA30 9c239fe5
	ldrsh    r3, [r1, #0x30]          ; 0210FA34 f033d1e1
	add      r0, r7, #0xd0            ; 0210FA38 d00087e2
	mov      r1, #8                   ; 0210FA3C 0810a0e3
	strh     r3, [sp, #0x2a]          ; 0210FA40 ba32cde1
	bl       Sub_0201B7F0             ; 0210FA44 692ffceb
.loc_0210FA48:
	cmp      r8, #3                   ; 0210FA48 030058e3
	bne      .loc_0210FA6C            ; 0210FA4C 0600001a
	ldr      r1, [sb, #0x3c]          ; 0210FA50 3c1099e5
	; ptr 0x0215B438
	ldr      r2, [pc, #0x37c]         ; 0210FA54 7c239fe5
	ldrsh    r3, [r1, #0x32]          ; 0210FA58 f233d1e1
	add      r0, r7, #0xd0            ; 0210FA5C d00087e2
	mov      r1, #8                   ; 0210FA60 0810a0e3
	strh     r3, [sp, #0x2c]          ; 0210FA64 bc32cde1
	bl       Sub_0201B7F0             ; 0210FA68 602ffceb
.loc_0210FA6C:
	cmp      r8, #4                   ; 0210FA6C 040058e3
	bne      .loc_0210FA90            ; 0210FA70 0600001a
	ldr      r1, [sb, #0x3c]          ; 0210FA74 3c1099e5
	; ptr 0x0215B43C
	ldr      r2, [pc, #0x35c]         ; 0210FA78 5c239fe5
	ldrsh    r3, [r1, #0x34]          ; 0210FA7C f433d1e1
	add      r0, r7, #0xd0            ; 0210FA80 d00087e2
	mov      r1, #8                   ; 0210FA84 0810a0e3
	strh     r3, [sp, #0x2e]          ; 0210FA88 be32cde1
	bl       Sub_0201B7F0             ; 0210FA8C 572ffceb
.loc_0210FA90:
	cmp      r8, #5                   ; 0210FA90 050058e3
	bne      .loc_0210FAC0            ; 0210FA94 0900001a
	ldr      r1, [sb, #0x3c]          ; 0210FA98 3c1099e5
	add      r0, r7, #0xd0            ; 0210FA9C d00087e2
	ldrsh    r3, [r1, #0x36]          ; 0210FAA0 f633d1e1
	ldrsh    r2, [r1, #0x38]          ; 0210FAA4 f823d1e1
	mov      r1, #8                   ; 0210FAA8 0810a0e3
	strh     r3, [sp, #0x30]          ; 0210FAAC b033cde1
	strh     r2, [sp, #0x32]          ; 0210FAB0 b223cde1
	str      r2, [sp]                 ; 0210FAB4 00208de5
	; string "%3d/%3d"
	ldr      r2, [pc, #0x320]         ; 0210FAB8 20239fe5
	bl       Sub_0201B7F0             ; 0210FABC 4b2ffceb
.loc_0210FAC0:
	mov      r0, #1                   ; 0210FAC0 0100a0e3
	add      r1, r7, #0xd0            ; 0210FAC4 d01087e2
	mov      r2, r5                   ; 0210FAC8 0520a0e1
	mov      r3, #0x10                ; 0210FACC 1030a0e3
	bl       Sub_020E9B74             ; 0210FAD0 2768ffeb
	ldr      r4, [r7, #4]             ; 0210FAD4 044097e5
	mov      r1, #0x48                ; 0210FAD8 4810a0e3
	str      fp, [sp]                 ; 0210FADC 00b08de5
	add      r0, r4, r6               ; 0210FAE0 060084e0
	mov      r2, sl                   ; 0210FAE4 0a20a0e1
	mov      r3, sl                   ; 0210FAE8 0a30a0e1
	str      r5, [sp, #4]             ; 0210FAEC 04508de5
	bl       CanvasDrawText           ; 0210FAF0 e1e5fdeb
	add      r0, r4, r6               ; 0210FAF4 060084e0
	bl       CanvasUpload             ; 0210FAF8 e9e5fdeb
	add      r8, r8, #1               ; 0210FAFC 018088e2
	cmp      r8, #6                   ; 0210FB00 060058e3
	blt      .loc_0210F9C4            ; 0210FB04 aeffffba
	ldrsh    r0, [sp, #0x30]          ; 0210FB08 f003dde1
	mov      r6, #1                   ; 0210FB0C 0160a0e3
	mov      fp, #8                   ; 0210FB10 08b0a0e3
	str      r0, [sp, #0xc]           ; 0210FB14 0c008de5
	ldrsh    r0, [sp, #0x32]          ; 0210FB18 f203dde1
	add      r5, r7, #0xd8            ; 0210FB1C d85087e2
	mvn      r4, #0                   ; 0210FB20 0040e0e3
	str      r0, [sp, #8]             ; 0210FB24 08008de5
.loc_0210FB28:
	mov      r0, #0x50                ; 0210FB28 5000a0e3
	mul      r8, sl, r0               ; 0210FB2C 9a0008e0
	ldr      r0, [r7, #4]             ; 0210FB30 040097e5
	mov      r1, r6                   ; 0210FB34 0610a0e1
	add      r0, r0, r8               ; 0210FB38 080080e0
	bl       Sub_02089268             ; 0210FB3C c9e5fdeb
	cmp      sl, #0                   ; 0210FB40 00005ae3
	bne      .loc_0210FB60            ; 0210FB44 0500001a
	ldrsh    r3, [r7, #0x66]          ; 0210FB48 f636d7e1
	; ptr 0x0215B448
	ldr      r2, [pc, #0x290]         ; 0210FB4C 90229fe5
	add      r0, r7, #0xd0            ; 0210FB50 d00087e2
	mov      r1, fp                   ; 0210FB54 0b10a0e1
	strh     r3, [sp, #0x18]          ; 0210FB58 b831cde1
	bl       Sub_0201B7F0             ; 0210FB5C 232ffceb
.loc_0210FB60:
	cmp      sl, #1                   ; 0210FB60 01005ae3
	bne      .loc_0210FB80            ; 0210FB64 0500001a
	ldrsh    r3, [r7, #0x6a]          ; 0210FB68 fa36d7e1
	; ptr 0x0215B44C
	ldr      r2, [pc, #0x274]         ; 0210FB6C 74229fe5
	add      r0, r7, #0xd0            ; 0210FB70 d00087e2
	mov      r1, fp                   ; 0210FB74 0b10a0e1
	strh     r3, [sp, #0x1a]          ; 0210FB78 ba31cde1
	bl       Sub_0201B7F0             ; 0210FB7C 1b2ffceb
.loc_0210FB80:
	cmp      sl, #2                   ; 0210FB80 02005ae3
	bne      .loc_0210FBA0            ; 0210FB84 0500001a
	ldrsh    r3, [r7, #0x6c]          ; 0210FB88 fc36d7e1
	; ptr 0x0215B450
	ldr      r2, [pc, #0x258]         ; 0210FB8C 58229fe5
	add      r0, r7, #0xd0            ; 0210FB90 d00087e2
	mov      r1, fp                   ; 0210FB94 0b10a0e1
	strh     r3, [sp, #0x1c]          ; 0210FB98 bc31cde1
	bl       Sub_0201B7F0             ; 0210FB9C 132ffceb
.loc_0210FBA0:
	cmp      sl, #3                   ; 0210FBA0 03005ae3
	bne      .loc_0210FBC0            ; 0210FBA4 0500001a
	ldrsh    r3, [r7, #0x6e]          ; 0210FBA8 fe36d7e1
	; ptr 0x0215B454
	ldr      r2, [pc, #0x23c]         ; 0210FBAC 3c229fe5
	add      r0, r7, #0xd0            ; 0210FBB0 d00087e2
	mov      r1, fp                   ; 0210FBB4 0b10a0e1
	strh     r3, [sp, #0x1e]          ; 0210FBB8 be31cde1
	bl       Sub_0201B7F0             ; 0210FBBC 0b2ffceb
.loc_0210FBC0:
	cmp      sl, #4                   ; 0210FBC0 04005ae3
	bne      .loc_0210FBE0            ; 0210FBC4 0500001a
	ldrsh    r3, [r7, #0x70]          ; 0210FBC8 f037d7e1
	; ptr 0x0215B458
	ldr      r2, [pc, #0x220]         ; 0210FBCC 20229fe5
	add      r0, r7, #0xd0            ; 0210FBD0 d00087e2
	mov      r1, fp                   ; 0210FBD4 0b10a0e1
	strh     r3, [sp, #0x20]          ; 0210FBD8 b032cde1
	bl       Sub_0201B7F0             ; 0210FBDC 032ffceb
.loc_0210FBE0:
	cmp      sl, #5                   ; 0210FBE0 05005ae3
	bne      .loc_0210FD44            ; 0210FBE4 5600001a
	ldrsh    r0, [r7, #0x74]          ; 0210FBE8 f407d7e1
	ldrsh    r2, [r7, #0x72]          ; 0210FBEC f227d7e1
	mov      r1, r6                   ; 0210FBF0 0610a0e1
	strh     r0, [sp, #0x24]          ; 0210FBF4 b402cde1
	ldr      r0, [sp, #0xc]           ; 0210FBF8 0c009de5
	strh     r2, [sp, #0x22]          ; 0210FBFC b222cde1
	cmp      r0, r2                   ; 0210FC00 020050e1
	ldr      r0, [sp, #0xc]           ; 0210FC04 0c009de5
	movlt    r1, #7                   ; 0210FC08 0710a0b3
	cmp      r0, r2                   ; 0210FC0C 020050e1
	mov      r0, #0x50                ; 0210FC10 5000a0e3
	mul      sb, sl, r0               ; 0210FC14 9a0009e0
	ldr      r0, [r7, #4]             ; 0210FC18 040097e5
	movgt    r1, #5                   ; 0210FC1C 0510a0c3
	and      r1, r1, #0xff            ; 0210FC20 ff1001e2
	add      r0, r0, sb               ; 0210FC24 090080e0
	bl       Sub_02089268             ; 0210FC28 8ee5fdeb
	ldrsh    r3, [r7, #0x72]          ; 0210FC2C f237d7e1
	; ptr 0x0215B45C
	ldr      r2, [pc, #0x1c0]         ; 0210FC30 c0219fe5
	add      r0, r7, #0xd0            ; 0210FC34 d00087e2
	mov      r1, fp                   ; 0210FC38 0b10a0e1
	bl       Sub_0201B7F0             ; 0210FC3C eb2efceb
	mov      r0, r6                   ; 0210FC40 0600a0e1
	add      r1, r7, #0xd0            ; 0210FC44 d01087e2
	mov      r2, r5                   ; 0210FC48 0520a0e1
	mov      r3, #0x10                ; 0210FC4C 1030a0e3
	bl       Sub_020E9B74             ; 0210FC50 c767ffeb
	ldr      r0, [r7, #4]             ; 0210FC54 040097e5
	mov      r2, #0                   ; 0210FC58 0020a0e3
	str      r0, [sp, #0x10]          ; 0210FC5C 10008de5
	mov      r1, #0xa8                ; 0210FC60 a810a0e3
	add      r0, r0, sb               ; 0210FC64 090080e0
	mov      r3, r2                   ; 0210FC68 0230a0e1
	stm      sp, {r4, r5}             ; 0210FC6C 30008de8
	bl       CanvasDrawText           ; 0210FC70 81e5fdeb
	ldr      r0, [sp, #0x10]          ; 0210FC74 10009de5
	add      r0, r0, sb               ; 0210FC78 090080e0
	bl       CanvasUpload             ; 0210FC7C 88e5fdeb
	ldr      r0, [r7, #4]             ; 0210FC80 040097e5
	mov      r1, r6                   ; 0210FC84 0610a0e1
	add      r0, r0, sb               ; 0210FC88 090080e0
	bl       Sub_02089268             ; 0210FC8C 75e5fdeb
	; ptr 0x0215B460
	ldr      r2, [pc, #0x164]         ; 0210FC90 64219fe5
	add      r0, r7, #0xd0            ; 0210FC94 d00087e2
	mov      r1, fp                   ; 0210FC98 0b10a0e1
	bl       Sub_0201B7F0             ; 0210FC9C d32efceb
	mov      r0, r6                   ; 0210FCA0 0600a0e1
	add      r1, r7, #0xd0            ; 0210FCA4 d01087e2
	mov      r2, r5                   ; 0210FCA8 0520a0e1
	mov      r3, #0x10                ; 0210FCAC 1030a0e3
	bl       Sub_020E9B74             ; 0210FCB0 af67ffeb
	ldr      r0, [r7, #4]             ; 0210FCB4 040097e5
	mov      r2, #0                   ; 0210FCB8 0020a0e3
	str      r0, [sp, #0x14]          ; 0210FCBC 14008de5
	mov      r1, #0xc0                ; 0210FCC0 c010a0e3
	add      r0, r0, sb               ; 0210FCC4 090080e0
	mov      r3, r2                   ; 0210FCC8 0230a0e1
	stm      sp, {r4, r5}             ; 0210FCCC 30008de8
	bl       CanvasDrawText           ; 0210FCD0 69e5fdeb
	ldr      r0, [sp, #0x14]          ; 0210FCD4 14009de5
	add      r0, r0, sb               ; 0210FCD8 090080e0
	bl       CanvasUpload             ; 0210FCDC 70e5fdeb
	ldrsh    r1, [sp, #0x24]          ; 0210FCE0 f412dde1
	ldr      r0, [sp, #8]             ; 0210FCE4 08009de5
	mov      r2, r6                   ; 0210FCE8 0620a0e1
	cmp      r0, r1                   ; 0210FCEC 010050e1
	ldr      r0, [sp, #8]             ; 0210FCF0 08009de5
	movlt    r2, #7                   ; 0210FCF4 0720a0b3
	cmp      r0, r1                   ; 0210FCF8 010050e1
	ldr      r0, [r7, #4]             ; 0210FCFC 040097e5
	movgt    r2, #5                   ; 0210FD00 0520a0c3
	and      r1, r2, #0xff            ; 0210FD04 ff1002e2
	add      r0, r0, r8               ; 0210FD08 080080e0
	bl       Sub_02089268             ; 0210FD0C 55e5fdeb
	ldrsh    r3, [r7, #0x74]          ; 0210FD10 f437d7e1
	; ptr 0x0215B464
	ldr      r2, [pc, #0xe4]          ; 0210FD14 e4209fe5
	add      r0, r7, #0xd0            ; 0210FD18 d00087e2
	mov      r1, fp                   ; 0210FD1C 0b10a0e1
	bl       Sub_0201B7F0             ; 0210FD20 b22efceb
	mov      r0, r6                   ; 0210FD24 0600a0e1
	add      r1, r7, #0xd0            ; 0210FD28 d01087e2
	mov      r2, r5                   ; 0210FD2C 0520a0e1
	mov      r3, #0x10                ; 0210FD30 1030a0e3
	bl       Sub_020E9B74             ; 0210FD34 8e67ffeb
	ldr      sb, [r7, #4]             ; 0210FD38 049097e5
	mov      r1, #0xc8                ; 0210FD3C c810a0e3
	b        .loc_0210FD98            ; 0210FD40 140000ea
.loc_0210FD44:
	lsl      r1, sl, #1               ; 0210FD44 8a10a0e1
	add      r0, sp, #0x18            ; 0210FD48 18008de2
	ldrsh    r2, [r0, r1]             ; 0210FD4C f12090e1
	add      r0, sp, #0x26            ; 0210FD50 26008de2
	ldrsh    r0, [r0, r1]             ; 0210FD54 f10090e1
	mov      sb, r6                   ; 0210FD58 0690a0e1
	add      r1, r7, #0xd0            ; 0210FD5C d01087e2
	cmp      r0, r2                   ; 0210FD60 020050e1
	movlt    sb, #7                   ; 0210FD64 0790a0b3
	cmp      r0, r2                   ; 0210FD68 020050e1
	mov      r0, r6                   ; 0210FD6C 0600a0e1
	mov      r2, r5                   ; 0210FD70 0520a0e1
	mov      r3, #0x10                ; 0210FD74 1030a0e3
	movgt    sb, #5                   ; 0210FD78 0590a0c3
	bl       Sub_020E9B74             ; 0210FD7C 7c67ffeb
	ldr      r0, [r7, #4]             ; 0210FD80 040097e5
	and      r1, sb, #0xff            ; 0210FD84 ff1009e2
	add      r0, r0, r8               ; 0210FD88 080080e0
	bl       Sub_02089268             ; 0210FD8C 35e5fdeb
	ldr      sb, [r7, #4]             ; 0210FD90 049097e5
	mov      r1, #0xa8                ; 0210FD94 a810a0e3
.loc_0210FD98:
	mov      r2, #0                   ; 0210FD98 0020a0e3
	add      r0, sb, r8               ; 0210FD9C 080089e0
	mov      r3, r2                   ; 0210FDA0 0230a0e1
	stm      sp, {r4, r5}             ; 0210FDA4 30008de8
	bl       CanvasDrawText           ; 0210FDA8 33e5fdeb
	add      r0, sb, r8               ; 0210FDAC 080089e0
	bl       CanvasUpload             ; 0210FDB0 3be5fdeb
	add      sl, sl, #1               ; 0210FDB4 01a08ae2
	cmp      sl, #6                   ; 0210FDB8 06005ae3
	blt      .loc_0210FB28            ; 0210FDBC 59ffffba
	add      sp, sp, #0x40            ; 0210FDC0 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0210FDC4 f88fbde8
	.word    0x02145868          ; 0210FDC8
	.word    0x0215B42C          ; 0210FDCC
	.word    0x0215B430          ; 0210FDD0
	.word    0x0215B434          ; 0210FDD4
	.word    0x0215B438          ; 0210FDD8
	.word    0x0215B43C          ; 0210FDDC
	; ptr to string "%3d/%3d"
	.word    0x0215B440          ; 0210FDE0
	.word    0x0215B448          ; 0210FDE4
	.word    0x0215B44C          ; 0210FDE8
	.word    0x0215B450          ; 0210FDEC
	.word    0x0215B454          ; 0210FDF0
	.word    0x0215B458          ; 0210FDF4
	.word    0x0215B45C          ; 0210FDF8
	.word    0x0215B460          ; 0210FDFC
	.word    0x0215B464          ; 0210FE00


Memcpy_0210FE04::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0210FE04, 0x3C bytes, class: memcpy
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0210FE04 08402de9
	; ptr 0x0215B478
	ldr      ip, [pc, #0x2c]          ; 0210FE08 2cc09fe5
	mov      lr, #0                   ; 0210FE0C 00e0a0e3
	mov      r1, #0x68                ; 0210FE10 6810a0e3
.loc_0210FE14:
	mul      r3, lr, r1               ; 0210FE14 9e0103e0
	ldr      r2, [ip, r3]             ; 0210FE18 03209ce7
	cmp      r0, r2                   ; 0210FE1C 020050e1
	addeq    r0, ip, r3               ; 0210FE20 03008c00
	popeq    {r3, pc}                 ; 0210FE24 0880bd08
	add      lr, lr, #1               ; 0210FE28 01e08ee2
	cmp      lr, #0xa                 ; 0210FE2C 0a005ee3
	blt      .loc_0210FE14            ; 0210FE30 f7ffffba
	mov      r0, #0                   ; 0210FE34 0000a0e3
	pop      {r3, pc}                 ; 0210FE38 0880bde8
	.word    0x0215B478          ; 0210FE3C


Memcpy_0210FE40::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0210FE40, 0x3C bytes, class: memcpy
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0210FE40 08402de9
	; ptr 0x0215B888
	ldr      ip, [pc, #0x2c]          ; 0210FE44 2cc09fe5
	mov      lr, #0                   ; 0210FE48 00e0a0e3
	mov      r1, #0x28                ; 0210FE4C 2810a0e3
.loc_0210FE50:
	mul      r3, lr, r1               ; 0210FE50 9e0103e0
	ldr      r2, [ip, r3]             ; 0210FE54 03209ce7
	cmp      r0, r2                   ; 0210FE58 020050e1
	addeq    r0, ip, r3               ; 0210FE5C 03008c00
	popeq    {r3, pc}                 ; 0210FE60 0880bd08
	add      lr, lr, #1               ; 0210FE64 01e08ee2
	cmp      lr, #0x1e                ; 0210FE68 1e005ee3
	blt      .loc_0210FE50            ; 0210FE6C f7ffffba
	mov      r0, #0                   ; 0210FE70 0000a0e3
	pop      {r3, pc}                 ; 0210FE74 0880bde8
	.word    0x0215B888          ; 0210FE78


Thunk_0210FE7C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0210FE7C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0215B467
	ldr      r1, [pc, #4]             ; 0210FE7C 04109fe5
	ldrsb    r0, [r1, r0]             ; 0210FE80 d00091e1
	bx       lr                       ; 0210FE84 1eff2fe1
	.word    0x0215B467          ; 0210FE88


Sub_0210FE8C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0210FE8C, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 0210FE8C 14209fe5
	lsr      r1, r0, #0x1f            ; 0210FE90 a01fa0e1
	smull    r0, r3, r2, r0           ; 0210FE94 9200c3e0
	; ptr 0x0215B46E
	ldr      r0, [pc, #0xc]           ; 0210FE98 0c009fe5
	add      r3, r1, r3, asr #2       ; 0210FE9C 433181e0
	ldrsb    r0, [r0, r3]             ; 0210FEA0 d30090e1
	bx       lr                       ; 0210FEA4 1eff2fe1
	.word    0x66666667          ; 0210FEA8
	.word    0x0215B46E          ; 0210FEAC


Sub_0210FEB0::
; Uses multiply instructions
; arm at 0x0210FEB0, 0x10C bytes
; calls: RandRange
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0210FEB0 10402de9
	mov      r4, r2                   ; 0210FEB4 0240a0e1
	cmp      r1, #8                   ; 0210FEB8 080051e3
	addls    pc, pc, r1, lsl #2       ; 0210FEBC 01f18f90
	b        .loc_0210FFB0            ; 0210FEC0 3a0000ea
.loc_0210FEC4:
	b        .loc_0210FEE8            ; 0210FEC4 070000ea
.loc_0210FEC8:
	b        .loc_0210FEF0            ; 0210FEC8 080000ea
.loc_0210FECC:
	b        .loc_0210FF04            ; 0210FECC 0c0000ea
.loc_0210FED0:
	b        .loc_0210FF18            ; 0210FED0 100000ea
.loc_0210FED4:
	b        .loc_0210FF2C            ; 0210FED4 140000ea
.loc_0210FED8:
	b        .loc_0210FF40            ; 0210FED8 180000ea
.loc_0210FEDC:
	b        .loc_0210FF54            ; 0210FEDC 1c0000ea
.loc_0210FEE0:
	b        .loc_0210FF68            ; 0210FEE0 200000ea
.loc_0210FEE4:
	b        .loc_0210FF7C            ; 0210FEE4 240000ea
.loc_0210FEE8:
	mov      r0, #1                   ; 0210FEE8 0100a0e3
	pop      {r4, pc}                 ; 0210FEEC 1080bde8
.loc_0210FEF0:
	ldrsh    r0, [r0, #0x2a]          ; 0210FEF0 fa02d0e1
	cmp      r0, r4                   ; 0210FEF4 040050e1
	blt      .loc_0210FFB0            ; 0210FEF8 2c0000ba
	mov      r0, #1                   ; 0210FEFC 0100a0e3
	pop      {r4, pc}                 ; 0210FF00 1080bde8
.loc_0210FF04:
	ldrsh    r0, [r0, #0x2e]          ; 0210FF04 fe02d0e1
	cmp      r0, r4                   ; 0210FF08 040050e1
	blt      .loc_0210FFB0            ; 0210FF0C 270000ba
	mov      r0, #1                   ; 0210FF10 0100a0e3
	pop      {r4, pc}                 ; 0210FF14 1080bde8
.loc_0210FF18:
	ldrsh    r0, [r0, #0x30]          ; 0210FF18 f003d0e1
	cmp      r0, r4                   ; 0210FF1C 040050e1
	blt      .loc_0210FFB0            ; 0210FF20 220000ba
	mov      r0, #1                   ; 0210FF24 0100a0e3
	pop      {r4, pc}                 ; 0210FF28 1080bde8
.loc_0210FF2C:
	ldrsh    r0, [r0, #0x32]          ; 0210FF2C f203d0e1
	cmp      r0, r4                   ; 0210FF30 040050e1
	blt      .loc_0210FFB0            ; 0210FF34 1d0000ba
	mov      r0, #1                   ; 0210FF38 0100a0e3
	pop      {r4, pc}                 ; 0210FF3C 1080bde8
.loc_0210FF40:
	ldrsh    r0, [r0, #0x34]          ; 0210FF40 f403d0e1
	cmp      r0, r4                   ; 0210FF44 040050e1
	blt      .loc_0210FFB0            ; 0210FF48 180000ba
	mov      r0, #1                   ; 0210FF4C 0100a0e3
	pop      {r4, pc}                 ; 0210FF50 1080bde8
.loc_0210FF54:
	ldrsb    r0, [r0, #0x3a]          ; 0210FF54 da03d0e1
	cmp      r0, r4                   ; 0210FF58 040050e1
	blt      .loc_0210FFB0            ; 0210FF5C 130000ba
	mov      r0, #1                   ; 0210FF60 0100a0e3
	pop      {r4, pc}                 ; 0210FF64 1080bde8
.loc_0210FF68:
	ldrsb    r0, [r0, #0x3c]          ; 0210FF68 dc03d0e1
	cmp      r0, r4                   ; 0210FF6C 040050e1
	blt      .loc_0210FFB0            ; 0210FF70 0e0000ba
	mov      r0, #1                   ; 0210FF74 0100a0e3
	pop      {r4, pc}                 ; 0210FF78 1080bde8
.loc_0210FF7C:
	mov      r0, #0x12c               ; 0210FF7C 4b0fa0e3
	bl       RandRange                ; 0210FF80 9ba4fdeb
	ldr      r3, [pc, #0x2c]          ; 0210FF84 2c309fe5
	lsr      r1, r0, #0x1f            ; 0210FF88 a01fa0e1
	smull    r2, ip, r3, r0           ; 0210FF8C 9320cce0
	add      ip, r1, ip, asr #5       ; 0210FF90 ccc281e0
	mov      r3, #0x64                ; 0210FF94 6430a0e3
	smull    r1, r2, r3, ip           ; 0210FF98 931cc2e0
	sub      ip, r0, r1               ; 0210FF9C 01c040e0
	lsl      r0, ip, #0x10            ; 0210FFA0 0c08a0e1
	cmp      r4, r0, asr #16          ; 0210FFA4 400854e1
	movlt    r0, #1                   ; 0210FFA8 0100a0b3
	poplt    {r4, pc}                 ; 0210FFAC 1080bdb8
.loc_0210FFB0:
	mov      r0, #0                   ; 0210FFB0 0000a0e3
	pop      {r4, pc}                 ; 0210FFB4 1080bde8
	.word    0x51EB851F          ; 0210FFB8


Sub_0210FFBC::
; Contains a loop
; arm at 0x0210FFBC, 0xEC bytes
; calls: SaveDigimonFindSlot, SaveDigimonGet, SpeciesGetInfo, Memcpy_0210FE04, Sub_0210FE8C, Thunk_0210FE7C, RandRange, Sub_0210FEB0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0210FFBC f8432de9
	mov      r4, r2                   ; 0210FFC0 0240a0e1
	mvn      sb, #0                   ; 0210FFC4 0090e0e3
	bl       SaveDigimonFindSlot      ; 0210FFC8 8c77feeb
	bl       SaveDigimonGet           ; 0210FFCC a477feeb
	movs     r5, r0                   ; 0210FFD0 0050b0e1
	moveq    r0, sb                   ; 0210FFD4 0900a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210FFD8 f883bd08
	ldrsh    r0, [r5, #0xc]           ; 0210FFDC fc00d5e1
	bl       SpeciesGetInfo           ; 0210FFE0 fc71feeb
	movs     r6, r0                   ; 0210FFE4 0060b0e1
	moveq    r0, sb                   ; 0210FFE8 0900a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210FFEC f883bd08
	mov      r0, r4                   ; 0210FFF0 0400a0e1
	bl       Memcpy_0210FE04          ; 0210FFF4 82ffffeb
	movs     r4, r0                   ; 0210FFF8 0040b0e1
	moveq    r0, sb                   ; 0210FFFC 0900a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02110000 f883bd08
	ldrsb    r0, [r5, #0x3c]          ; 02110004 dc03d5e1
	bl       Sub_0210FE8C             ; 02110008 9fffffeb
	ldr      r1, [r6]                 ; 0211000C 001096e5
	mov      r6, r0                   ; 02110010 0060a0e1
	ldrsb    r0, [r1, #2]             ; 02110014 d200d1e1
	bl       Thunk_0210FE7C           ; 02110018 97ffffeb
	add      r1, r6, r0               ; 0211001C 001086e0
	ldrsb    r2, [r4, #0x14]          ; 02110020 d421d4e1
	mov      r6, #0x64                ; 02110024 6460a0e3
	mov      r0, r6                   ; 02110028 0600a0e1
	add      r7, r2, r1               ; 0211002C 017082e0
	bl       RandRange                ; 02110030 6fa4fdeb
	cmp      r0, r7                   ; 02110034 070050e1
	bgt      .loc_021100A0            ; 02110038 180000ca
	sub      r6, r6, #0x65            ; 0211003C 656046e2
	mov      r7, #0                   ; 02110040 0070a0e3
.loc_02110044:
	add      r8, r4, r7               ; 02110044 078084e0
	add      r0, r4, r7, lsl #1       ; 02110048 870084e0
	ldrsh    r2, [r0, #0x24]          ; 0211004C f422d0e1
	ldrsb    r1, [r8, #0x1e]          ; 02110050 de11d8e1
	mov      r0, r5                   ; 02110054 0500a0e1
	bl       Sub_0210FEB0             ; 02110058 94ffffeb
	cmp      r0, #0                   ; 0211005C 000050e3
	beq      .loc_02110084            ; 02110060 0700000a
	add      r0, r4, r7, lsl #1       ; 02110064 870084e0
	ldrsh    r2, [r0, #0x2a]          ; 02110068 fa22d0e1
	ldrsb    r1, [r8, #0x21]          ; 0211006C d112d8e1
	mov      r0, r5                   ; 02110070 0500a0e1
	bl       Sub_0210FEB0             ; 02110074 8dffffeb
	cmp      r0, #0                   ; 02110078 000050e3
	movne    r6, r7                   ; 0211007C 0760a011
	bne      .loc_02110090            ; 02110080 0200001a
.loc_02110084:
	add      r7, r7, #1               ; 02110084 017087e2
	cmp      r7, #3                   ; 02110088 030057e3
	blt      .loc_02110044            ; 0211008C ecffffba
.loc_02110090:
	cmp      r6, sb                   ; 02110090 090056e1
	lslne    r0, r6, #0x10            ; 02110094 0608a011
	asrne    r0, r0, #0x10            ; 02110098 4008a011
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0211009C f883bd18
.loc_021100A0:
	mvn      r0, #0                   ; 021100A0 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 021100A4 f883bde8


DigireportSub_021100A8::
; Uses multiply instructions
; arm at 0x021100A8, 0x198 bytes
; calls: SaveDigimonFindSlot, SaveDigimonGet, SpeciesGetInfo, Memcpy_0210FE04, InventoryAddItem
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 021100A8 f0412de9
	ldr      r6, [sp, #0x20]          ; 021100AC 20609de5
	mov      r8, r2                   ; 021100B0 0280a0e1
	mov      r7, r3                   ; 021100B4 0370a0e1
	bl       SaveDigimonFindSlot      ; 021100B8 5077feeb
	bl       SaveDigimonGet           ; 021100BC 6877feeb
	movs     r4, r0                   ; 021100C0 0040b0e1
	popeq    {r4, r5, r6, r7, r8, pc} ; 021100C4 f081bd08
	ldrsh    r0, [r4, #0xc]           ; 021100C8 fc00d4e1
	bl       SpeciesGetInfo           ; 021100CC c171feeb
	movs     r5, r0                   ; 021100D0 0050b0e1
	popeq    {r4, r5, r6, r7, r8, pc} ; 021100D4 f081bd08
	mov      r0, r8                   ; 021100D8 0800a0e1
	bl       Memcpy_0210FE04          ; 021100DC 48ffffeb
	cmp      r0, #0                   ; 021100E0 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 021100E4 f081bd08
	ldrsb    r3, [r0, #0x15]          ; 021100E8 d531d0e1
	ldr      r2, [sp, #0x18]          ; 021100EC 18209de5
	add      r1, r0, r7, lsl #1       ; 021100F0 871080e0
	strh     r3, [r2]                 ; 021100F4 b030c2e1
	ldrsh    r3, [r1, #0x16]          ; 021100F8 f631d1e1
	ldr      r2, [sp, #0x1c]          ; 021100FC 1c209de5
	strh     r3, [r2]                 ; 02110100 b030c2e1
	ldrsb    r2, [r0, #0x15]          ; 02110104 d521d0e1
	cmp      r2, #5                   ; 02110108 050052e3
	addls    pc, pc, r2, lsl #2       ; 0211010C 02f18f90
	b        .loc_02110218            ; 02110110 400000ea
.loc_02110114:
	b        .loc_02110218            ; 02110114 3f0000ea
.loc_02110118:
	b        .loc_0211012C            ; 02110118 030000ea
.loc_0211011C:
	b        .loc_0211015C            ; 0211011C 0e0000ea
.loc_02110120:
	b        .loc_0211018C            ; 02110120 190000ea
.loc_02110124:
	b        .loc_021101BC            ; 02110124 240000ea
.loc_02110128:
	b        .loc_021101EC            ; 02110128 2f0000ea
.loc_0211012C:
	ldrsh    r3, [r4, #0x2a]          ; 0211012C fa32d4e1
	ldrsh    r2, [r0, #0x1c]          ; 02110130 fc21d0e1
	cmp      r3, r2                   ; 02110134 020053e1
	bge      .loc_02110218            ; 02110138 360000aa
	ldrsh    r1, [r1, #0x16]          ; 0211013C f611d1e1
	add      r1, r3, r1               ; 02110140 011083e0
	strh     r1, [r4, #0x2a]          ; 02110144 ba12c4e1
	ldrsh    r2, [r0, #0x1c]          ; 02110148 fc21d0e1
	ldrsh    r1, [r4, #0x2a]          ; 0211014C fa12d4e1
	cmp      r1, r2                   ; 02110150 020051e1
	strhge   r2, [r4, #0x2a]          ; 02110154 ba22c4a1
	b        .loc_02110218            ; 02110158 2e0000ea
.loc_0211015C:
	ldrsh    r3, [r4, #0x2e]          ; 0211015C fe32d4e1
	ldrsh    r2, [r0, #0x1c]          ; 02110160 fc21d0e1
	cmp      r3, r2                   ; 02110164 020053e1
	bge      .loc_02110218            ; 02110168 2a0000aa
	ldrsh    r1, [r1, #0x16]          ; 0211016C f611d1e1
	add      r1, r3, r1               ; 02110170 011083e0
	strh     r1, [r4, #0x2e]          ; 02110174 be12c4e1
	ldrsh    r2, [r0, #0x1c]          ; 02110178 fc21d0e1
	ldrsh    r1, [r4, #0x2e]          ; 0211017C fe12d4e1
	cmp      r1, r2                   ; 02110180 020051e1
	strhge   r2, [r4, #0x2e]          ; 02110184 be22c4a1
	b        .loc_02110218            ; 02110188 220000ea
.loc_0211018C:
	ldrsh    r3, [r4, #0x30]          ; 0211018C f033d4e1
	ldrsh    r2, [r0, #0x1c]          ; 02110190 fc21d0e1
	cmp      r3, r2                   ; 02110194 020053e1
	bge      .loc_02110218            ; 02110198 1e0000aa
	ldrsh    r1, [r1, #0x16]          ; 0211019C f611d1e1
	add      r1, r3, r1               ; 021101A0 011083e0
	strh     r1, [r4, #0x30]          ; 021101A4 b013c4e1
	ldrsh    r2, [r0, #0x1c]          ; 021101A8 fc21d0e1
	ldrsh    r1, [r4, #0x30]          ; 021101AC f013d4e1
	cmp      r1, r2                   ; 021101B0 020051e1
	strhge   r2, [r4, #0x30]          ; 021101B4 b023c4a1
	b        .loc_02110218            ; 021101B8 160000ea
.loc_021101BC:
	ldrsh    r3, [r4, #0x32]          ; 021101BC f233d4e1
	ldrsh    r2, [r0, #0x1c]          ; 021101C0 fc21d0e1
	cmp      r3, r2                   ; 021101C4 020053e1
	bge      .loc_02110218            ; 021101C8 120000aa
	ldrsh    r1, [r1, #0x16]          ; 021101CC f611d1e1
	add      r1, r3, r1               ; 021101D0 011083e0
	strh     r1, [r4, #0x32]          ; 021101D4 b213c4e1
	ldrsh    r2, [r0, #0x1c]          ; 021101D8 fc21d0e1
	ldrsh    r1, [r4, #0x32]          ; 021101DC f213d4e1
	cmp      r1, r2                   ; 021101E0 020051e1
	strhge   r2, [r4, #0x32]          ; 021101E4 b223c4a1
	b        .loc_02110218            ; 021101E8 0a0000ea
.loc_021101EC:
	ldrsh    r3, [r4, #0x34]          ; 021101EC f433d4e1
	ldrsh    r2, [r0, #0x1c]          ; 021101F0 fc21d0e1
	cmp      r3, r2                   ; 021101F4 020053e1
	bge      .loc_02110218            ; 021101F8 060000aa
	ldrsh    r1, [r1, #0x16]          ; 021101FC f611d1e1
	add      r1, r3, r1               ; 02110200 011083e0
	strh     r1, [r4, #0x34]          ; 02110204 b413c4e1
	ldrsh    r2, [r0, #0x1c]          ; 02110208 fc21d0e1
	ldrsh    r1, [r4, #0x34]          ; 0211020C f413d4e1
	cmp      r1, r2                   ; 02110210 020051e1
	strhge   r2, [r4, #0x34]          ; 02110214 b423c4a1
.loc_02110218:
	mov      r1, #0x12                ; 02110218 1210a0e3
	mla      r2, r7, r1, r0           ; 0211021C 970122e0
	ldr      r0, [r5]                 ; 02110220 000095e5
	mov      r1, #1                   ; 02110224 0110a0e3
	ldrsb    r0, [r0, #3]             ; 02110228 d300d0e1
	add      r0, r2, r0, lsl #1       ; 0211022C 800082e0
	ldrsh    r0, [r0, #0x30]          ; 02110230 f003d0e1
	strh     r0, [r6]                 ; 02110234 b000c6e1
	bl       InventoryAddItem         ; 02110238 7a74feeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0211023C f081bde8


DigireportSub_02110240::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02110240, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0215BD38
	ldr      r2, [pc, #8]             ; 02110240 08209fe5
	mov      r1, #0x1c                ; 02110244 1c10a0e3
	mla      r0, r1, r0, r2           ; 02110248 912020e0
	bx       lr                       ; 0211024C 1eff2fe1
	.word    0x0215BD38          ; 02110250


DigireportSub_02110254::
; Uses multiply instructions
; arm at 0x02110254, 0xC4 bytes
; calls: SaveDigimonFindSlot, SaveDigimonGet, SpeciesGetInfo, RandRange
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02110254 38402de9
	bl       SaveDigimonFindSlot      ; 02110258 e876feeb
	bl       SaveDigimonGet           ; 0211025C 0077feeb
	mov      r4, r0                   ; 02110260 0040a0e1
	ldrsh    r0, [r4, #0xc]           ; 02110264 fc00d4e1
	bl       SpeciesGetInfo           ; 02110268 5a71feeb
	ldr      r0, [r0]                 ; 0211026C 000090e5
	ldrsb    r0, [r0, #2]             ; 02110270 d200d0e1
	cmp      r0, #1                   ; 02110274 010050e3
	mvnlt    r0, #0                   ; 02110278 0000e0b3
	poplt    {r3, r4, r5, pc}         ; 0211027C 3880bdb8
	ldrsb    r5, [r4, #0x3a]          ; 02110280 da53d4e1
	mov      r0, #0x3e8               ; 02110284 fa0fa0e3
	cmp      r5, #0xa                 ; 02110288 0a0055e3
	movlt    r5, #0xa                 ; 0211028C 0a50a0b3
	bl       RandRange                ; 02110290 d7a3fdeb
	ldr      r3, [pc, #0x74]          ; 02110294 74309fe5
	lsr      r1, r0, #0x1f            ; 02110298 a01fa0e1
	smull    r2, ip, r3, r0           ; 0211029C 9320cce0
	add      ip, r0, ip               ; 021102A0 0cc080e0
	add      ip, r1, ip, asr #6       ; 021102A4 4cc381e0
	mov      r3, #0x78                ; 021102A8 7830a0e3
	smull    r1, r2, r3, ip           ; 021102AC 931cc2e0
	sub      ip, r0, r1               ; 021102B0 01c040e0
	lsl      r0, ip, #0x10            ; 021102B4 0c08a0e1
	cmp      r5, r0, asr #16          ; 021102B8 400855e1
	blt      .loc_02110308            ; 021102BC 110000ba
	ldrsb    r3, [r4, #0x3c]          ; 021102C0 dc33d4e1
	ldr      r2, [pc, #0x48]          ; 021102C4 48209fe5
	mov      r0, #3                   ; 021102C8 0300a0e3
	smull    r1, r4, r2, r3           ; 021102CC 9213c4e0
	add      r4, r4, r3, lsr #31      ; 021102D0 a34f84e0
	lsl      r4, r4, #0x10            ; 021102D4 0448a0e1
	bl       RandRange                ; 021102D8 c5a3fdeb
	lsl      r0, r0, #0x10            ; 021102DC 0008a0e1
	asr      r0, r0, #0x10            ; 021102E0 4008a0e1
	rsb      r0, r0, r4, asr #16      ; 021102E4 440860e0
	lsl      r0, r0, #0x10            ; 021102E8 0008a0e1
	asrs     r0, r0, #0x10            ; 021102EC 4008b0e1
	movmi    r0, #0                   ; 021102F0 0000a043
	cmp      r0, #0x18                ; 021102F4 180050e3
	movgt    r0, #0x18                ; 021102F8 1800a0c3
	lsl      r0, r0, #0x18            ; 021102FC 000ca0e1
	asr      r0, r0, #0x18            ; 02110300 400ca0e1
	pop      {r3, r4, r5, pc}         ; 02110304 3880bde8
.loc_02110308:
	sub      r0, r3, #0x79            ; 02110308 790043e2
	pop      {r3, r4, r5, pc}         ; 0211030C 3880bde8
	.word    0x88888889          ; 02110310
	.word    0x55555556          ; 02110314


DigireportSub_02110318::
; General logic (not yet identified)
; arm at 0x02110318, 0x7C bytes
; calls: SaveDigimonFindSlot, SaveDigimonGet, SpeciesGetInfo, DigireportSub_02110240, InventoryAddItem
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02110318 f0412de9
	mov      r6, r3                   ; 0211031C 0360a0e1
	mvn      r3, #0                   ; 02110320 0030e0e3
	ldr      r5, [sp, #0x18]          ; 02110324 18509de5
	strh     r3, [r6]                 ; 02110328 b030c6e1
	mov      r8, r2                   ; 0211032C 0280a0e1
	str      r3, [r5]                 ; 02110330 003085e5
	bl       SaveDigimonFindSlot      ; 02110334 b176feeb
	bl       SaveDigimonGet           ; 02110338 c976feeb
	mov      r4, r0                   ; 0211033C 0040a0e1
	ldrsh    r0, [r4, #0xc]           ; 02110340 fc00d4e1
	bl       SpeciesGetInfo           ; 02110344 2371feeb
	mov      r7, r0                   ; 02110348 0070a0e1
	mov      r0, r8                   ; 0211034C 0800a0e1
	bl       DigireportSub_02110240   ; 02110350 baffffeb
	ldr      r2, [r7]                 ; 02110354 002097e5
	mov      r1, #1                   ; 02110358 0110a0e3
	ldrsb    r2, [r2, #2]             ; 0211035C d220d2e1
	sub      r2, r2, #1               ; 02110360 012042e2
	ldr      r2, [r0, r2, lsl #2]     ; 02110364 022190e7
	strh     r2, [r6]                 ; 02110368 b020c6e1
	ldr      r0, [r0, #0x18]          ; 0211036C 180090e5
	str      r0, [r5]                 ; 02110370 000085e5
	ldrsh    r0, [r6]                 ; 02110374 f000d6e1
	bl       InventoryAddItem         ; 02110378 2a74feeb
	ldr      r0, [r5]                 ; 0211037C 000095e5
	ldrh     r1, [r4, #0x44]          ; 02110380 b414d4e1
	lsl      r0, r0, #0x10            ; 02110384 0008a0e1
	add      r0, r1, r0, lsr #16      ; 02110388 200881e0
	strh     r0, [r4, #0x44]          ; 0211038C b404c4e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02110390 f081bde8


Sub_02110394::
; General logic (not yet identified)
; arm at 0x02110394, 0xB0 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, Strcpy, ResourceRefAcquire
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02110394 f8402de9
	ldr      r6, [pc, #0x94]          ; 02110398 94609fe5
	mov      r5, r0                   ; 0211039C 0050a0e1
	ldr      r0, [r6]                 ; 021103A0 000096e5
	mov      r4, r1                   ; 021103A4 0140a0e1
	cmp      r0, #0                   ; 021103A8 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 021103AC f880bd18
	; func pointer
	ldr      r0, [pc, #0x80]          ; 021103B0 80009fe5
	mov      r1, #0x200               ; 021103B4 021ca0e3
	bl       TaskCreate               ; 021103B8 1ba3fdeb
	; func pointer
	ldr      r2, [pc, #0x78]          ; 021103BC 78209fe5
	str      r0, [r6]                 ; 021103C0 000086e5
	str      r2, [r0, #0x10]          ; 021103C4 102080e5
	ldr      r1, [pc, #0x70]          ; 021103C8 70109fe5
	mov      r2, #4                   ; 021103CC 0420a0e3
	ldr      r0, [r1]                 ; 021103D0 000091e5
	mov      r1, #0xe4                ; 021103D4 e410a0e3
	bl       HeapAlloc                ; 021103D8 bb60fceb
	movs     r7, r0                   ; 021103DC 0070b0e1
	beq      .loc_021103E8            ; 021103E0 0000000a
	bl       AllocCountInc            ; 021103E4 4ba7fdeb
.loc_021103E8:
	ldr      r6, [pc, #0x44]          ; 021103E8 44609fe5
	mov      r1, #0                   ; 021103EC 0010a0e3
	ldr      r0, [r6]                 ; 021103F0 000096e5
	mov      r2, #0xe4                ; 021103F4 e420a0e3
	str      r7, [r0, #0x1c]          ; 021103F8 1c7080e5
	ldr      r0, [r6]                 ; 021103FC 000096e5
	ldr      r0, [r0, #0x1c]          ; 02110400 1c0090e5
	bl       MiCpuFill8               ; 02110404 dfdefbeb
	ldr      r0, [r6]                 ; 02110408 000096e5
	mov      r1, r5                   ; 0211040C 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 02110410 1c0090e5
	add      r0, r0, #0x50            ; 02110414 500080e2
	bl       Strcpy                   ; 02110418 072afceb
	ldr      r1, [r6]                 ; 0211041C 001096e5
	mov      r0, #7                   ; 02110420 0700a0e3
	ldr      r1, [r1, #0x1c]          ; 02110424 1c1091e5
	strb     r4, [r1, #0xd0]          ; 02110428 d040c1e5
	bl       ResourceRefAcquire       ; 0211042C 3ee2fdeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02110430 f880bde8
	.word    0x0223BB88          ; 02110434
	; func pointer -> Sub_021104F4
	.word    0x021104F4          ; 02110438
	; func pointer -> Sub_02110460
	.word    0x02110460          ; 0211043C
	.word    0x02173614          ; 02110440


Sub_02110444::
; Leaf function (calls nothing)
; arm at 0x02110444, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02110444 10009fe5
	ldr      r0, [r0]                 ; 02110448 000090e5
	cmp      r0, #0                   ; 0211044C 000050e3
	movne    r0, #1                   ; 02110450 0100a013
	moveq    r0, #0                   ; 02110454 0000a003
	bx       lr                       ; 02110458 1eff2fe1
	.word    0x0223BB88          ; 0211045C


Sub_02110460::
; General logic (not yet identified)
; arm at 0x02110460, 0x94 bytes
; calls: CanvasClear, GfxResourceFree, GfxDrawClipped, ResourceRefRelease, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02110460 18402de9
	sub      sp, sp, #0xc             ; 02110464 0cd04de2
	ldr      r4, [pc, #0x7c]          ; 02110468 7c409fe5
	ldr      r0, [r4]                 ; 0211046C 000094e5
	ldr      r0, [r0, #0x1c]          ; 02110470 1c0090e5
	bl       CanvasClear              ; 02110474 95e3fdeb
	ldr      r0, [r4]                 ; 02110478 000094e5
	ldr      r0, [r0, #0x1c]          ; 0211047C 1c0090e5
	bl       GfxResourceFree          ; 02110480 64e3fdeb
	mov      r0, #0                   ; 02110484 0000a0e3
	mov      r1, #0x20                ; 02110488 2010a0e3
	str      r1, [sp]                 ; 0211048C 00108de5
	mov      r1, #4                   ; 02110490 0410a0e3
	str      r1, [sp, #4]             ; 02110494 04108de5
	mov      r1, r0                   ; 02110498 0010a0e1
	mov      r2, r0                   ; 0211049C 0020a0e1
	mov      r3, #0x14                ; 021104A0 1430a0e3
	str      r0, [sp, #8]             ; 021104A4 08008de5
	bl       GfxDrawClipped           ; 021104A8 11b4fdeb
	mov      r0, #7                   ; 021104AC 0700a0e3
	bl       ResourceRefRelease       ; 021104B0 3be2fdeb
	ldr      r0, [r4]                 ; 021104B4 000094e5
	ldr      r4, [r0, #0x1c]          ; 021104B8 1c4090e5
	cmp      r4, #0                   ; 021104BC 000054e3
	beq      .loc_021104C8            ; 021104C0 0000000a
	bl       AllocCountDec            ; 021104C4 19a7fdeb
.loc_021104C8:
	ldr      r0, [pc, #0x20]          ; 021104C8 20009fe5
	mov      r1, r4                   ; 021104CC 0410a0e1
	ldr      r0, [r0]                 ; 021104D0 000090e5
	bl       HeapFree                 ; 021104D4 8860fceb
	ldr      r0, [pc, #0xc]           ; 021104D8 0c009fe5
	mov      r1, #0                   ; 021104DC 0010a0e3
	str      r1, [r0]                 ; 021104E0 001080e5
	add      sp, sp, #0xc             ; 021104E4 0cd08de2
	pop      {r3, r4, pc}             ; 021104E8 1880bde8
	.word    0x0223BB88          ; 021104EC
	.word    0x02173614          ; 021104F0


Sub_021104F4::
; Contains a loop
; arm at 0x021104F4, 0x314 bytes
; calls: Thunk_02088E5C, MiCpuFill8, MiCpuCopy8, CanvasClear, Memcpy_0201AD98, CanvasDrawText, CanvasUpload, CacheMpu_02079258 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 021104F4 f0402de9
	sub      sp, sp, #0x3c            ; 021104F8 3cd04de2
	ldr      r6, [pc, #0x2fc]         ; 021104FC fc629fe5
	mov      r5, #0                   ; 02110500 0050a0e3
	ldr      ip, [r6]                 ; 02110504 00c096e5
	ldr      r1, [ip, #0x1c]          ; 02110508 1c109ce5
	ldr      r0, [r1, #0xd4]          ; 0211050C d40091e5
	cmp      r0, #0                   ; 02110510 000050e3
	bne      .loc_021105B8            ; 02110514 2700001a
	mov      r1, #7                   ; 02110518 0710a0e3
	mov      r0, #5                   ; 0211051C 0500a0e3
	str      r1, [sp, #0x14]          ; 02110520 14108de5
	str      r5, [sp, #0xc]           ; 02110524 0c508de5
	str      r5, [sp, #0x10]          ; 02110528 10508de5
	str      r0, [sp, #0x18]          ; 0211052C 18008de5
	ldr      r0, [ip, #0x1c]          ; 02110530 1c009ce5
	mov      r2, #1                   ; 02110534 0120a0e3
	ldrb     r3, [r0, #0xd0]          ; 02110538 d030d0e5
	mov      r4, #2                   ; 0211053C 0240a0e3
	mov      r1, #0x1c                ; 02110540 1c10a0e3
	mov      r0, #0x15                ; 02110544 1500a0e3
	strh     r1, [sp, #0x2c]          ; 02110548 bc12cde1
	str      r3, [sp, #0x1c]          ; 0211054C 1c308de5
	str      r2, [sp, #0x20]          ; 02110550 20208de5
	str      r5, [sp, #0x24]          ; 02110554 24508de5
	str      r2, [sp, #0x28]          ; 02110558 28208de5
	strh     r4, [sp, #0x2e]          ; 0211055C be42cde1
	strh     r4, [sp, #0x30]          ; 02110560 b043cde1
	strh     r2, [sp, #0x34]          ; 02110564 b423cde1
	strh     r0, [sp, #0x32]          ; 02110568 b203cde1
	ldr      r0, [ip, #0x1c]          ; 0211056C 1c009ce5
	add      r1, sp, #0xc             ; 02110570 0c108de2
	bl       Thunk_02088E5C           ; 02110574 38e2fdeb
	ldr      r0, [r6]                 ; 02110578 000096e5
	mov      r1, #0x3c                ; 0211057C 3c10a0e3
	ldr      r0, [r0, #0x1c]          ; 02110580 1c0090e5
	str      r5, [r0, #0xdc]          ; 02110584 dc5080e5
	ldr      r0, [r6]                 ; 02110588 000096e5
	ldr      r0, [r0, #0x1c]          ; 0211058C 1c0090e5
	str      r4, [r0, #0xd8]          ; 02110590 d84080e5
	ldr      r0, [r6]                 ; 02110594 000096e5
	ldr      r2, [r0, #0x1c]          ; 02110598 1c2090e5
	ldr      r0, [r2, #0xd4]          ; 0211059C d40092e5
	add      r0, r0, #1               ; 021105A0 010080e2
	str      r0, [r2, #0xd4]          ; 021105A4 d40082e5
	ldr      r0, [r6]                 ; 021105A8 000096e5
	ldr      r0, [r0, #0x1c]          ; 021105AC 1c0090e5
	str      r1, [r0, #0xe0]          ; 021105B0 e01080e5
	b        .loc_0211077C            ; 021105B4 700000ea
.loc_021105B8:
	cmp      r0, #1                   ; 021105B8 010050e3
	bne      .loc_021106E4            ; 021105BC 4800001a
	ldr      r0, [r1, #0xd8]          ; 021105C0 d80091e5
	sub      r0, r0, #1               ; 021105C4 010040e2
	str      r0, [r1, #0xd8]          ; 021105C8 d80081e5
	ldr      r0, [r6]                 ; 021105CC 000096e5
	ldr      r1, [r0, #0x1c]          ; 021105D0 1c1090e5
	ldr      r0, [r1, #0xd8]          ; 021105D4 d80091e5
	cmp      r0, #0                   ; 021105D8 000050e3
	bne      .loc_0211077C            ; 021105DC 6600001a
	mov      r0, #5                   ; 021105E0 0500a0e3
	str      r0, [r1, #0xd8]          ; 021105E4 d80081e5
	ldr      r0, [r6]                 ; 021105E8 000096e5
	mov      r4, #0x40                ; 021105EC 4040a0e3
	ldr      r0, [r0, #0x1c]          ; 021105F0 1c0090e5
	mov      r1, r5                   ; 021105F4 0510a0e1
	mov      r2, r4                   ; 021105F8 0420a0e1
	add      r0, r0, #0x90            ; 021105FC 900080e2
	bl       MiCpuFill8               ; 02110600 60defbeb
	ldr      r0, [r6]                 ; 02110604 000096e5
	ldr      r1, [r0, #0x1c]          ; 02110608 1c1090e5
	ldr      r0, [r1, #0xdc]          ; 0211060C dc0091e5
	add      r0, r0, #2               ; 02110610 020080e2
	str      r0, [r1, #0xdc]          ; 02110614 dc0081e5
	ldr      r0, [r6]                 ; 02110618 000096e5
	ldr      r1, [r0, #0x1c]          ; 0211061C 1c1090e5
	ldr      r2, [r1, #0xdc]          ; 02110620 dc2091e5
	add      r0, r1, #0x50            ; 02110624 500081e2
	add      r1, r1, #0x90            ; 02110628 901081e2
	bl       MiCpuCopy8               ; 0211062C b3defbeb
	ldr      r0, [r6]                 ; 02110630 000096e5
	ldr      r0, [r0, #0x1c]          ; 02110634 1c0090e5
	bl       CanvasClear              ; 02110638 24e3fdeb
	ldr      r0, [r6]                 ; 0211063C 000096e5
	ldr      r7, [r0, #0x1c]          ; 02110640 1c7090e5
	add      r0, r7, #0x50            ; 02110644 500087e2
	bl       Memcpy_0201AD98          ; 02110648 d229fceb
	ldr      r1, [r7, #0xdc]          ; 0211064C dc1097e5
	sub      r4, r4, #0x41            ; 02110650 414044e2
	cmp      r0, r1                   ; 02110654 010050e1
	ldr      r0, [r6]                 ; 02110658 000096e5
	bgt      .loc_021106B4            ; 0211065C 140000ca
	ldr      r7, [r0, #0x1c]          ; 02110660 1c7090e5
	mov      r1, r5                   ; 02110664 0510a0e1
	str      r4, [sp]                 ; 02110668 00408de5
	add      r4, r7, #0x50            ; 0211066C 504087e2
	mov      r0, r7                   ; 02110670 0700a0e1
	mov      r2, r5                   ; 02110674 0520a0e1
	mov      r3, r5                   ; 02110678 0530a0e1
	str      r4, [sp, #4]             ; 0211067C 04408de5
	bl       CanvasDrawText           ; 02110680 fde2fdeb
	mov      r0, r7                   ; 02110684 0700a0e1
	bl       CanvasUpload             ; 02110688 05e3fdeb
	ldr      r0, [r6]                 ; 0211068C 000096e5
	mov      r1, #0x3c                ; 02110690 3c10a0e3
	ldr      r2, [r0, #0x1c]          ; 02110694 1c2090e5
	ldr      r0, [r2, #0xd4]          ; 02110698 d40092e5
.loc_0211069C:
	add      r0, r0, #1               ; 0211069C 010080e2
	str      r0, [r2, #0xd4]          ; 021106A0 d40082e5
	ldr      r0, [r6]                 ; 021106A4 000096e5
	ldr      r0, [r0, #0x1c]          ; 021106A8 1c0090e5
	str      r1, [r0, #0xd8]          ; 021106AC d81080e5
	b        .loc_0211077C            ; 021106B0 310000ea
.loc_021106B4:
	ldr      r6, [r0, #0x1c]          ; 021106B4 1c6090e5
	mov      r1, r5                   ; 021106B8 0510a0e1
	str      r4, [sp]                 ; 021106BC 00408de5
	add      r4, r6, #0x90            ; 021106C0 904086e2
	mov      r0, r6                   ; 021106C4 0600a0e1
	mov      r2, r5                   ; 021106C8 0520a0e1
	mov      r3, r5                   ; 021106CC 0530a0e1
	str      r4, [sp, #4]             ; 021106D0 04408de5
	bl       CanvasDrawText           ; 021106D4 e8e2fdeb
	mov      r0, r6                   ; 021106D8 0600a0e1
	bl       CanvasUpload             ; 021106DC f0e2fdeb
	b        .loc_0211077C            ; 021106E0 250000ea
.loc_021106E4:
	cmp      r0, #2                   ; 021106E4 020050e3
	bne      .loc_02110718            ; 021106E8 0a00001a
	ldr      r0, [r1, #0xd8]          ; 021106EC d80091e5
	sub      r0, r0, #1               ; 021106F0 010040e2
	str      r0, [r1, #0xd8]          ; 021106F4 d80081e5
	ldr      r0, [r6]                 ; 021106F8 000096e5
	ldr      r2, [r0, #0x1c]          ; 021106FC 1c2090e5
	ldr      r0, [r2, #0xd8]          ; 02110700 d80092e5
	cmp      r0, #0                   ; 02110704 000050e3
	bne      .loc_0211077C            ; 02110708 1b00001a
	ldr      r0, [r2, #0xd4]          ; 0211070C d40092e5
	mov      r1, #0x3c                ; 02110710 3c10a0e3
	b        .loc_0211069C            ; 02110714 e0ffffea
.loc_02110718:
	cmp      r0, #3                   ; 02110718 030050e3
	bne      .loc_02110760            ; 0211071C 0f00001a
	; func pointer
	ldr      r0, [pc, #0xdc]          ; 02110720 dc009fe5
	add      r1, sp, #8               ; 02110724 08108de2
	bl       CacheMpu_02079258        ; 02110728 caa2fdeb
	ldr      r0, [r6]                 ; 0211072C 000096e5
	ldr      r1, [r0, #0x1c]          ; 02110730 1c1090e5
	ldr      r0, [r1, #0xd8]          ; 02110734 d80091e5
	sub      r0, r0, #1               ; 02110738 010040e2
	str      r0, [r1, #0xd8]          ; 0211073C d80081e5
	ldr      r0, [r6]                 ; 02110740 000096e5
	ldr      r1, [r0, #0x1c]          ; 02110744 1c1090e5
	ldr      r0, [r1, #0xd8]          ; 02110748 d80091e5
	cmp      r0, #0                   ; 0211074C 000050e3
	ldreq    r0, [r1, #0xd4]          ; 02110750 d4009105
	addeq    r0, r0, #1               ; 02110754 01008002
	streq    r0, [r1, #0xd4]          ; 02110758 d4008105
	b        .loc_0211077C            ; 0211075C 060000ea
.loc_02110760:
	cmp      r0, #4                   ; 02110760 040050e3
	bne      .loc_0211077C            ; 02110764 0400001a
	bl       TaskGetCurrent           ; 02110768 74a2fdeb
	bl       TaskDelete               ; 0211076C 69a2fdeb
	add      r0, r5, #1               ; 02110770 010085e2
	lsl      r0, r0, #0x10            ; 02110774 0008a0e1
	asr      r5, r0, #0x10            ; 02110778 4058a0e1
.loc_0211077C:
	ldr      r0, [pc, #0x7c]          ; 0211077C 7c009fe5
	ldr      r0, [r0]                 ; 02110780 000090e5
	ldr      r1, [r0, #0x1c]          ; 02110784 1c1090e5
	ldr      r0, [r1, #0xe0]          ; 02110788 e00091e5
	cmp      r0, #0                   ; 0211078C 000050e3
	subne    r0, r0, #1               ; 02110790 01004012
	strne    r0, [r1, #0xe0]          ; 02110794 e0008115
	cmp      r5, #0                   ; 02110798 000055e3
	addne    sp, sp, #0x3c            ; 0211079C 3cd08d12
	popne    {r4, r5, r6, r7, pc}     ; 021107A0 f080bd18
	bl       PadGetHeld               ; 021107A4 01a7fdeb
	tst      r0, #0x40                ; 021107A8 400010e3
	bne      .loc_021107F0            ; 021107AC 0f00001a
	bl       PadGetHeld               ; 021107B0 fea6fdeb
	tst      r0, #0x80                ; 021107B4 800010e3
	bne      .loc_021107F0            ; 021107B8 0c00001a
	bl       PadGetHeld               ; 021107BC fba6fdeb
	tst      r0, #0x20                ; 021107C0 200010e3
	bne      .loc_021107F0            ; 021107C4 0900001a
	bl       PadGetHeld               ; 021107C8 f8a6fdeb
	tst      r0, #0x10                ; 021107CC 100010e3
	bne      .loc_021107F0            ; 021107D0 0600001a
	bl       PadGetHeld               ; 021107D4 f5a6fdeb
	tst      r0, #1                   ; 021107D8 010010e3
	bne      .loc_021107F0            ; 021107DC 0300001a
	bl       PadGetHeld               ; 021107E0 f2a6fdeb
	tst      r0, #2                   ; 021107E4 020010e3
	addeq    sp, sp, #0x3c            ; 021107E8 3cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 021107EC f080bd08
.loc_021107F0:
	bl       TaskGetCurrent           ; 021107F0 52a2fdeb
	bl       TaskDelete               ; 021107F4 47a2fdeb
	add      sp, sp, #0x3c            ; 021107F8 3cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 021107FC f080bde8
	.word    0x0223BB88          ; 02110800
	; func pointer -> Display_02110808
	.word    0x02110808          ; 02110804


Display_02110808::
; Uses multiply instructions
; Contains a loop
; arm at 0x02110808, 0xAC bytes, class: display
; calls: Display_02002268, RandRange
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02110808 f84f2de9
	sub      sp, sp, #8               ; 0211080C 08d04de2
	; ptr 0x02145874
	ldr      r0, [pc, #0x94]          ; 02110810 94009fe5
	add      r7, sp, #0               ; 02110814 00708de2
	ldrh     r3, [r0]                 ; 02110818 b030d0e1
	ldrh     r2, [r0, #2]             ; 0211081C b220d0e1
	ldrh     r1, [r0, #4]             ; 02110820 b410d0e1
	ldrh     r0, [r0, #6]             ; 02110824 b600d0e1
	strh     r3, [sp]                 ; 02110828 b030cde1
	strh     r2, [sp, #2]             ; 0211082C b220cde1
	strh     r1, [sp, #4]             ; 02110830 b410cde1
	strh     r0, [sp, #6]             ; 02110834 b600cde1
	bl       Display_02002268         ; 02110838 8ac6fbeb
	ldr      r5, [pc, #0x6c]          ; 0211083C 6c509fe5
	mov      r8, r0                   ; 02110840 0080a0e1
	mov      sl, #0                   ; 02110844 00a0a0e3
	mov      r6, #0x800               ; 02110848 026ba0e3
	mov      fp, #0x100               ; 0211084C 01bca0e3
	mov      r4, #0x380               ; 02110850 0e4da0e3
.loc_02110854:
	mov      r0, r6                   ; 02110854 0600a0e1
	bl       RandRange                ; 02110858 65a2fdeb
	smull    r1, sb, r5, r0           ; 0211085C 9510c9e0
	add      sb, r0, sb               ; 02110860 099080e0
	lsr      r1, r0, #0x1f            ; 02110864 a01fa0e1
	add      sb, r1, sb, asr #9       ; 02110868 c99481e0
	smull    r1, r2, r4, sb           ; 0211086C 9419c2e0
	sub      sb, r0, r1               ; 02110870 019040e0
	mov      r0, fp                   ; 02110874 0b00a0e1
	bl       RandRange                ; 02110878 5da2fdeb
	lsl      r0, r0, #0x1e            ; 0211087C 000fa0e1
	add      r2, r8, sb, lsl #1       ; 02110880 892088e0
	lsr      r0, r0, #0x1d            ; 02110884 a00ea0e1
	add      sl, sl, #1               ; 02110888 01a08ae2
	ldrh     r0, [r7, r0]             ; 0211088C b00097e1
	cmp      sl, #0x80                ; 02110890 80005ae3
	ldrh     r1, [r2, #0x20]          ; 02110894 b012d2e1
	and      r0, r1, r0               ; 02110898 000001e0
	strh     r0, [r2, #0x20]          ; 0211089C b002c2e1
	blt      .loc_02110854            ; 021108A0 ebffffba
	add      sp, sp, #8               ; 021108A4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021108A8 f88fbde8
	.word    0x02145874          ; 021108AC
	.word    0x92492493          ; 021108B0


Thunk_021108B4::
; Thunk/veneer: forwards control to another routine
; arm at 0x021108B4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021458B4
	ldr      r1, [pc, #4]             ; 021108B4 04109fe5
	add      r0, r1, r0, lsl #4       ; 021108B8 000281e0
	bx       lr                       ; 021108BC 1eff2fe1
	.word    0x021458B4          ; 021108C0


Thunk_021108C4::
; Thunk/veneer: forwards control to another routine
; arm at 0x021108C4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021458A4
	ldr      r1, [pc, #4]             ; 021108C4 04109fe5
	add      r0, r1, r0, lsl #4       ; 021108C8 000281e0
	bx       lr                       ; 021108CC 1eff2fe1
	.word    0x021458A4          ; 021108D0


Sub_021108D4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x021108D4, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145896
	ldr      r2, [pc, #8]             ; 021108D4 08209fe5
	mov      r1, #0xe                 ; 021108D8 0e10a0e3
	mla      r0, r1, r0, r2           ; 021108DC 912020e0
	bx       lr                       ; 021108E0 1eff2fe1
	.word    0x02145896          ; 021108E4


Sub_021108E8::
; Uses multiply instructions
; arm at 0x021108E8, 0x20C bytes
; calls: ResourceRefAcquire, HeapAlloc, AllocCountInc, Thunk_02088138, Sub_02087A48, Sub_02088154, Sub_020881FC, Thunk_02088E5C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 021108E8 f84f2de9
	sub      sp, sp, #0x40            ; 021108EC 40d04de2
	ldr      r6, [sp, #0x70]          ; 021108F0 70609de5
	mov      sl, r0                   ; 021108F4 00a0a0e1
	cmp      r6, #9                   ; 021108F8 090056e3
	mov      sb, r1                   ; 021108FC 0190a0e1
	mov      r8, r2                   ; 02110900 0280a0e1
	mov      r7, r3                   ; 02110904 0370a0e1
	movgt    r6, #9                   ; 02110908 0960a0c3
	bgt      .loc_02110918            ; 0211090C 010000ca
	cmp      r6, #0                   ; 02110910 000056e3
	movlt    r6, #0                   ; 02110914 0060a0b3
.loc_02110918:
	mov      r0, #0                   ; 02110918 0000a0e3
	bl       ResourceRefAcquire       ; 0211091C 02e1fdeb
	ldr      r0, [pc, #0x1a4]         ; 02110920 a4019fe5
	mov      r1, #0x68                ; 02110924 6810a0e3
	ldr      r0, [r0]                 ; 02110928 000090e5
	mov      r2, #4                   ; 0211092C 0420a0e3
	bl       HeapAlloc                ; 02110930 655ffceb
	movs     r4, r0                   ; 02110934 0040b0e1
	beq      .loc_02110940            ; 02110938 0000000a
	bl       AllocCountInc            ; 0211093C f5a5fdeb
.loc_02110940:
	mov      r0, #0x14                ; 02110940 1400a0e3
	mul      r5, r6, r0               ; 02110944 960005e0
	mov      r1, #0                   ; 02110948 0010a0e3
	; ptr 0x0215BFFA
	ldr      r0, [pc, #0x17c]         ; 0211094C 7c019fe5
	strh     r1, [r4, #0x64]          ; 02110950 b416c4e1
	ldrsh    r0, [r0, r5]             ; 02110954 f50090e1
	cmp      r0, #0                   ; 02110958 000050e3
	; ptr 0x0215BFFC
	ldrne    r0, [pc, #0x170]         ; 0211095C 70019f15
	ldrshne  r0, [r0, r5]             ; 02110960 f5009011
	cmpne    r0, #0                   ; 02110964 00005013
	beq      .loc_021109E8            ; 02110968 1e00000a
	ldrsh    r1, [sp, #0x68]          ; 0211096C f816dde1
	; ptr 0x0215BFF4
	ldr      r0, [pc, #0x160]         ; 02110970 60019fe5
	strh     r7, [sp, #0xc]           ; 02110974 bc70cde1
	strh     r1, [sp, #0xe]           ; 02110978 be10cde1
	; ptr 0x0215BFF4
	ldr      r1, [pc, #0x154]         ; 0211097C 54119fe5
	ldrsh    r0, [r0, r5]             ; 02110980 f50090e1
	add      fp, r1, r5               ; 02110984 05b081e0
	bl       Thunk_02088138           ; 02110988 eaddfdeb
	ldrb     r2, [sp, #0x6c]          ; 0211098C 6c20dde5
	add      r1, fp, #2               ; 02110990 02108be2
	add      r0, sp, #0xc             ; 02110994 0c008de2
	add      r2, r2, #1               ; 02110998 012082e2
	and      r2, r2, #0xff            ; 0211099C ff2002e2
	str      r2, [sp]                 ; 021109A0 00208de5
	str      r1, [sp, #4]             ; 021109A4 04108de5
	str      r0, [sp, #8]             ; 021109A8 08008de5
	; ptr 0x0215BFF4
	ldr      r0, [pc, #0x124]         ; 021109AC 24019fe5
	mov      r1, sb                   ; 021109B0 0910a0e1
	ldrsh    r2, [r0, r5]             ; 021109B4 f52090e1
	mov      r0, sl                   ; 021109B8 0a00a0e1
	mov      r3, r8                   ; 021109BC 0830a0e1
	bl       Sub_02087A48             ; 021109C0 20dcfdeb
	; ptr 0x0215BFF4
	ldr      r0, [pc, #0x10c]         ; 021109C4 0c019fe5
	ldrsh    r0, [r0, r5]             ; 021109C8 f50090e1
	bl       Sub_02088154             ; 021109CC e0ddfdeb
	ldrh     r1, [r4, #0x64]          ; 021109D0 b416d4e1
	add      r0, r1, r0               ; 021109D4 000081e0
	strh     r0, [r4, #0x64]          ; 021109D8 b406c4e1
	; ptr 0x0215BFF4
	ldr      r0, [pc, #0xf4]          ; 021109DC f4009fe5
	ldrsh    r0, [r0, r5]             ; 021109E0 f50090e1
	bl       Sub_020881FC             ; 021109E4 04defdeb
.loc_021109E8:
	; ptr 0x0215C006
	ldr      r1, [pc, #0xec]          ; 021109E8 ec109fe5
	; ptr 0x0215C007
	ldr      r0, [pc, #0xec]          ; 021109EC ec009fe5
	ldrb     ip, [r1, r5]             ; 021109F0 05c0d1e7
	ldrb     r1, [r0, r5]             ; 021109F4 0510d0e7
	ldrb     r3, [sp, #0x6c]          ; 021109F8 6c30dde5
	mov      fp, #0                   ; 021109FC 00b0a0e3
	mov      r2, #9                   ; 02110A00 0920a0e3
	str      r2, [sp, #0x1c]          ; 02110A04 1c208de5
	str      r3, [sp, #0x20]          ; 02110A08 20308de5
	; ptr 0x0215C002
	ldr      r2, [pc, #0xd0]          ; 02110A0C d0209fe5
	str      ip, [sp, #0x24]          ; 02110A10 24c08de5
	; ptr 0x0215BFFE
	ldr      r0, [pc, #0xcc]          ; 02110A14 cc009fe5
	str      sl, [sp, #0x10]          ; 02110A18 10a08de5
	ldrsh    ip, [r0, r5]             ; 02110A1C f5c090e1
	; ptr 0x0215C004
	ldr      r3, [pc, #0xc4]          ; 02110A20 c4309fe5
	str      sb, [sp, #0x14]          ; 02110A24 14908de5
	str      fp, [sp, #0x18]          ; 02110A28 18b08de5
	str      r1, [sp, #0x28]          ; 02110A2C 28108de5
	ldrh     r1, [r4, #0x64]          ; 02110A30 b416d4e1
	ldrsh    r0, [r3, r5]             ; 02110A34 f50093e1
	ldrsh    r2, [r2, r5]             ; 02110A38 f52092e1
	add      r3, r8, r1               ; 02110A3C 013088e0
	; ptr 0x0215C000
	ldr      lr, [pc, #0xa8]          ; 02110A40 a8e09fe5
	add      ip, r7, ip               ; 02110A44 0cc087e0
	strh     r0, [sp, #0x32]          ; 02110A48 b203cde1
	ldrsh    r8, [sp, #0x68]          ; 02110A4C f886dde1
	ldrsh    r5, [lr, r5]             ; 02110A50 f5509ee1
	str      r3, [sp, #0x2c]          ; 02110A54 2c308de5
	add      r1, sp, #0x10            ; 02110A58 10108de2
	add      r3, r8, r5               ; 02110A5C 053088e0
	strh     r2, [sp, #0x30]          ; 02110A60 b023cde1
	strh     ip, [sp, #0x34]          ; 02110A64 b4c3cde1
	strh     r3, [sp, #0x36]          ; 02110A68 b633cde1
	strh     fp, [sp, #0x38]          ; 02110A6C b8b3cde1
	add      r0, r4, #0x14            ; 02110A70 140084e2
	bl       Thunk_02088E5C           ; 02110A74 f8e0fdeb
	ldrh     r2, [r4, #0x64]          ; 02110A78 b426d4e1
	ldrsh    r1, [sp, #0x68]          ; 02110A7C f816dde1
	add      r0, r2, r0               ; 02110A80 000082e0
	strh     r0, [r4, #0x64]          ; 02110A84 b406c4e1
	str      sl, [r4]                 ; 02110A88 00a084e5
	str      sb, [r4, #4]             ; 02110A8C 049084e5
	strh     r7, [r4, #0xa]           ; 02110A90 ba70c4e1
	strh     r1, [r4, #0xc]           ; 02110A94 bc10c4e1
	strh     r6, [r4, #8]             ; 02110A98 b860c4e1
	strh     fp, [r4, #0xe]           ; 02110A9C beb0c4e1
	strh     fp, [r4, #0x10]          ; 02110AA0 b0b1c4e1
	strh     fp, [r4, #0x12]          ; 02110AA4 b2b1c4e1
	ldrsh    r1, [sp, #0x30]          ; 02110AA8 f013dde1
	ldrsh    r2, [sp, #0x32]          ; 02110AAC f223dde1
	mov      r0, r4                   ; 02110AB0 0400a0e1
	lsl      r1, r1, #1               ; 02110AB4 8110a0e1
	mul      r1, r2, r1               ; 02110AB8 920101e0
	lsr      r1, r1, #1               ; 02110ABC a110a0e1
	strh     r1, [r4, #0x66]          ; 02110AC0 b616c4e1
	add      sp, sp, #0x40            ; 02110AC4 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02110AC8 f88fbde8
	.word    0x02173614          ; 02110ACC
	.word    0x0215BFFA          ; 02110AD0
	.word    0x0215BFFC          ; 02110AD4
	.word    0x0215BFF4          ; 02110AD8
	.word    0x0215C006          ; 02110ADC
	.word    0x0215C007          ; 02110AE0
	.word    0x0215C002          ; 02110AE4
	.word    0x0215BFFE          ; 02110AE8
	.word    0x0215C004          ; 02110AEC
	.word    0x0215C000          ; 02110AF0


Sub_02110AF4::
; Uses multiply instructions
; arm at 0x02110AF4, 0xAC bytes
; calls: GfxDrawClipped, GfxResourceFree, AllocCountDec, HeapFree, ResourceRefRelease
; called from 3 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02110AF4 18402de9
	sub      sp, sp, #0xc             ; 02110AF8 0cd04de2
	mov      r4, r0                   ; 02110AFC 0040a0e1
	ldrsh    r2, [r4, #8]             ; 02110B00 f820d4e1
	mov      r0, #0x14                ; 02110B04 1400a0e3
	; ptr 0x0215BFFA
	ldr      r1, [pc, #0x7c]          ; 02110B08 7c109fe5
	smulbb   ip, r2, r0               ; 02110B0C 82006ce1
	; ptr 0x0215BFFC
	ldr      r0, [pc, #0x78]          ; 02110B10 78009fe5
	ldrsh    r1, [r1, ip]             ; 02110B14 fc1091e1
	ldrsh    r0, [r0, ip]             ; 02110B18 fc0090e1
	ldrsh    r2, [r4, #0xa]           ; 02110B1C fa20d4e1
	cmp      r1, #0                   ; 02110B20 000051e3
	cmpne    r0, #0                   ; 02110B24 00005013
	; ptr 0x0215C002
	ldreq    r1, [pc, #0x64]          ; 02110B28 64109f05
	; ptr 0x0215C004
	ldreq    r0, [pc, #0x64]          ; 02110B2C 64009f05
	ldrsh    r3, [r4, #0xc]           ; 02110B30 fc30d4e1
	ldrsheq  r1, [r1, ip]             ; 02110B34 fc109101
	ldrsheq  r0, [r0, ip]             ; 02110B38 fc009001
	str      r1, [sp]                 ; 02110B3C 00108de5
	str      r0, [sp, #4]             ; 02110B40 04008de5
	mov      r0, #0                   ; 02110B44 0000a0e3
	str      r0, [sp, #8]             ; 02110B48 08008de5
	ldm      r4, {r0, r1}             ; 02110B4C 030094e8
	bl       GfxDrawClipped           ; 02110B50 67b2fdeb
	add      r0, r4, #0x14            ; 02110B54 140084e2
	bl       GfxResourceFree          ; 02110B58 aee1fdeb
	cmp      r4, #0                   ; 02110B5C 000054e3
	beq      .loc_02110B68            ; 02110B60 0000000a
	bl       AllocCountDec            ; 02110B64 71a5fdeb
.loc_02110B68:
	ldr      r0, [pc, #0x2c]          ; 02110B68 2c009fe5
	mov      r1, r4                   ; 02110B6C 0410a0e1
	ldr      r0, [r0]                 ; 02110B70 000090e5
	bl       HeapFree                 ; 02110B74 e05efceb
	mov      r0, #0                   ; 02110B78 0000a0e3
	bl       ResourceRefRelease       ; 02110B7C 88e0fdeb
	mov      r0, #1                   ; 02110B80 0100a0e3
	add      sp, sp, #0xc             ; 02110B84 0cd08de2
	pop      {r3, r4, pc}             ; 02110B88 1880bde8
	.word    0x0215BFFA          ; 02110B8C
	.word    0x0215BFFC          ; 02110B90
	.word    0x0215C002          ; 02110B94
	.word    0x0215C004          ; 02110B98
	.word    0x02173614          ; 02110B9C


Sub_02110BA0::
; General logic (not yet identified)
; arm at 0x02110BA0, 0x1C bytes
; calls: CanvasClear, CanvasUpload
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02110BA0 10402de9
	mov      r4, r0                   ; 02110BA4 0040a0e1
	add      r0, r4, #0x14            ; 02110BA8 140084e2
	bl       CanvasClear              ; 02110BAC c7e1fdeb
	add      r0, r4, #0x14            ; 02110BB0 140084e2
	bl       CanvasUpload             ; 02110BB4 bae1fdeb
	pop      {r4, pc}                 ; 02110BB8 1080bde8


Sub_02110BBC::
; General logic (not yet identified)
; arm at 0x02110BBC, 0x4 bytes
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02110BBC 0f002de9


Sub_02110BC0::
; General logic (not yet identified)
; arm at 0x02110BC0, 0x24 bytes
; calls: Sub_02110BE4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02110BC0 08402de9
	add      r2, sp, #0xc             ; 02110BC4 0c208de2
	bic      r2, r2, #3               ; 02110BC8 0320c2e3
	ldr      r1, [sp, #0xc]           ; 02110BCC 0c109de5
	add      r2, r2, #4               ; 02110BD0 042082e2
	bl       Sub_02110BE4             ; 02110BD4 020000eb
	pop      {r3, lr}                 ; 02110BD8 0840bde8
	add      sp, sp, #0x10            ; 02110BDC 10d08de2
	bx       lr                       ; 02110BE0 1eff2fe1


Sub_02110BE4::
; General logic (not yet identified)
; arm at 0x02110BE4, 0xE4 bytes
; calls: HeapAlloc, AllocCountInc, Sub_020E9FF0, CanvasClear, CanvasDrawText, CanvasUpload, AllocCountDec, HeapFree
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02110BE4 f8402de9
	sub      sp, sp, #8               ; 02110BE8 08d04de2
	mov      r5, r0                   ; 02110BEC 0050a0e1
	ldr      r0, [pc, #0xc4]          ; 02110BF0 c4009fe5
	mov      r7, r1                   ; 02110BF4 0170a0e1
	mov      r6, r2                   ; 02110BF8 0260a0e1
	ldrh     r1, [r5, #0x66]          ; 02110BFC b616d5e1
	ldr      r0, [r0]                 ; 02110C00 000090e5
	mvn      r2, #3                   ; 02110C04 0320e0e3
	bl       HeapAlloc                ; 02110C08 af5efceb
	movs     r4, r0                   ; 02110C0C 0040b0e1
	beq      .loc_02110C18            ; 02110C10 0000000a
	bl       AllocCountInc            ; 02110C14 3fa5fdeb
.loc_02110C18:
	ldrh     r1, [r5, #0x66]          ; 02110C18 b616d5e1
	mov      r0, r4                   ; 02110C1C 0400a0e1
	mov      r2, r7                   ; 02110C20 0720a0e1
	mov      r3, r6                   ; 02110C24 0630a0e1
	bl       Sub_020E9FF0             ; 02110C28 f064ffeb
	add      r0, r5, #0x14            ; 02110C2C 140085e2
	bl       CanvasClear              ; 02110C30 a6e1fdeb
	ldrh     r0, [r5, #0x12]          ; 02110C34 b201d5e1
	mov      r3, #0                   ; 02110C38 0030a0e3
	tst      r0, #1                   ; 02110C3C 010010e3
	ldrhne   r0, [r5, #0x24]          ; 02110C40 b402d511
	ldrheq   r1, [r5, #0x24]          ; 02110C44 b412d501
	orrne    r0, r0, #2               ; 02110C48 02008013
	ldreq    r0, [pc, #0x6c]          ; 02110C4C 6c009f05
	andeq    r0, r1, r0               ; 02110C50 00000100
	strh     r0, [r5, #0x24]          ; 02110C54 b402c5e1
	ldrh     r0, [r5, #0x12]          ; 02110C58 b201d5e1
	tst      r0, #2                   ; 02110C5C 020010e3
	ldrhne   r0, [r5, #0x24]          ; 02110C60 b402d511
	ldrheq   r1, [r5, #0x24]          ; 02110C64 b412d501
	orrne    r0, r0, #8               ; 02110C68 08008013
	ldreq    r0, [pc, #0x50]          ; 02110C6C 50009f05
	andeq    r0, r1, r0               ; 02110C70 00000100
	strh     r0, [r5, #0x24]          ; 02110C74 b402c5e1
	mvn      r0, #0                   ; 02110C78 0000e0e3
	stm      sp, {r0, r4}             ; 02110C7C 11008de8
	ldrsh    r1, [r5, #0xe]           ; 02110C80 fe10d5e1
	ldrsh    r2, [r5, #0x10]          ; 02110C84 f021d5e1
	add      r0, r5, #0x14            ; 02110C88 140085e2
	bl       CanvasDrawText           ; 02110C8C 7ae1fdeb
	add      r0, r5, #0x14            ; 02110C90 140085e2
	bl       CanvasUpload             ; 02110C94 82e1fdeb
	cmp      r4, #0                   ; 02110C98 000054e3
	beq      .loc_02110CA4            ; 02110C9C 0000000a
	bl       AllocCountDec            ; 02110CA0 22a5fdeb
.loc_02110CA4:
	ldr      r0, [pc, #0x10]          ; 02110CA4 10009fe5
	mov      r1, r4                   ; 02110CA8 0410a0e1
	ldr      r0, [r0]                 ; 02110CAC 000090e5
	bl       HeapFree                 ; 02110CB0 915efceb
	add      sp, sp, #8               ; 02110CB4 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02110CB8 f880bde8
	.word    0x02173614          ; 02110CBC
	.word    0x0000FFFD          ; 02110CC0
	.word    0x0000FFF7          ; 02110CC4


Thunk_02110CC8::
; Thunk/veneer: forwards control to another routine
; arm at 0x02110CC8, 0x8 bytes
; called from 2 known site(s)
	.arm
	strh     r1, [r0, #0x12]          ; 02110CC8 b211c0e1
	bx       lr                       ; 02110CCC 1eff2fe1

