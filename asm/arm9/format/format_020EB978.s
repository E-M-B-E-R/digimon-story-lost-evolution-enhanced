; format/format_020EB978.s  0x020EB978-0x020EE21C  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_020EB978::
; References strings: "DigiConvertMovieStep=%d"
; arm at 0x020EB978, 0x41C bytes, class: format
; calls: TaskGetCurrent, Thunk_0207B40C, Sub_020ED3C8, Sub_020EE274, Sub_020EDC7C, ScreenEffectIsIdle, ScreenEffectStart, Sub_020EDD58 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020EB978 f0412de9
	sub      sp, sp, #0x10            ; 020EB97C 10d04de2
	mov      r5, #2                   ; 020EB980 0250a0e3
	mov      r4, #1                   ; 020EB984 0140a0e3
	bl       TaskGetCurrent           ; 020EB988 ec35feeb
	mov      r7, r0                   ; 020EB98C 0070a0e1
	mov      r6, #0                   ; 020EB990 0060a0e3
	ldr      r3, [r7, #0x28]          ; 020EB994 283097e5
	; string "DigiConvertMovieStep=%d"
	ldr      r2, [pc, #0x3e8]         ; 020EB998 e8239fe5
	mov      r0, r6                   ; 020EB99C 0600a0e1
	mov      r1, #4                   ; 020EB9A0 0410a0e3
	bl       Thunk_0207B40C           ; 020EB9A4 983efeeb
	ldr      r1, [r7, #0x28]          ; 020EB9A8 281097e5
	ldr      r8, [pc, #0x3d8]         ; 020EB9AC d8839fe5
	cmp      r1, r8                   ; 020EB9B0 080051e1
	bgt      .loc_020EBA34            ; 020EB9B4 1e0000ca
	bge      .loc_020EBC90            ; 020EB9B8 b40000aa
	sub      r0, r8, #0xf             ; 020EB9BC 0f0048e2
	cmp      r1, r0                   ; 020EB9C0 000051e1
	bgt      .loc_020EBA24            ; 020EB9C4 160000ca
	subs     r0, r1, #0x3e8           ; 020EB9C8 fa0f51e2
	addpl    pc, pc, r0, lsl #2       ; 020EB9CC 00f18f50
	b        .loc_020EBA14            ; 020EB9D0 0f0000ea
.loc_020EB9D4:
	b        .loc_020EBAD4            ; 020EB9D4 3e0000ea
.loc_020EB9D8:
	b        .loc_020EBD80            ; 020EB9D8 e80000ea
.loc_020EB9DC:
	b        .loc_020EBD80            ; 020EB9DC e70000ea
.loc_020EB9E0:
	b        .loc_020EBD80            ; 020EB9E0 e60000ea
.loc_020EB9E4:
	b        .loc_020EBD80            ; 020EB9E4 e50000ea
.loc_020EB9E8:
	b        .loc_020EBD80            ; 020EB9E8 e40000ea
.loc_020EB9EC:
	b        .loc_020EBD80            ; 020EB9EC e30000ea
.loc_020EB9F0:
	b        .loc_020EBD80            ; 020EB9F0 e20000ea
.loc_020EB9F4:
	b        .loc_020EBD80            ; 020EB9F4 e10000ea
.loc_020EB9F8:
	b        .loc_020EBD80            ; 020EB9F8 e00000ea
.loc_020EB9FC:
	b        .loc_020EBAF4            ; 020EB9FC 3c0000ea
.loc_020EBA00:
	b        .loc_020EBB1C            ; 020EBA00 450000ea
.loc_020EBA04:
	b        .loc_020EBB3C            ; 020EBA04 4c0000ea
.loc_020EBA08:
	b        .loc_020EBB78            ; 020EBA08 5a0000ea
.loc_020EBA0C:
	b        .loc_020EBBB8            ; 020EBA0C 690000ea
.loc_020EBA10:
	b        .loc_020EBBF4            ; 020EBA10 770000ea
.loc_020EBA14:
	cmp      r1, #0                   ; 020EBA14 000051e3
	beq      .loc_020EBA7C            ; 020EBA18 1700000a
	add      sp, sp, #0x10            ; 020EBA1C 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBA20 f081bde8
.loc_020EBA24:
	cmp      r1, #0x3fc               ; 020EBA24 ff0f51e3
	beq      .loc_020EBC38            ; 020EBA28 8200000a
	add      sp, sp, #0x10            ; 020EBA2C 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBA30 f081bde8
.loc_020EBA34:
	cmp      r1, #0x7d0               ; 020EBA34 7d0e51e3
	bgt      .loc_020EBA50            ; 020EBA38 040000ca
	bge      .loc_020EBCDC            ; 020EBA3C a60000aa
	cmp      r1, #0x410               ; 020EBA40 410e51e3
	beq      .loc_020EBCAC            ; 020EBA44 9800000a
	add      sp, sp, #0x10            ; 020EBA48 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBA4C f081bde8
.loc_020EBA50:
	add      r0, r8, #0x3d4           ; 020EBA50 f50f88e2
	cmp      r1, r0                   ; 020EBA54 000051e1
	bgt      .loc_020EBA68            ; 020EBA58 020000ca
	beq      .loc_020EBD20            ; 020EBA5C af00000a
	add      sp, sp, #0x10            ; 020EBA60 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBA64 f081bde8
.loc_020EBA68:
	ldr      r0, [pc, #0x320]         ; 020EBA68 20039fe5
	cmp      r1, r0                   ; 020EBA6C 000051e1
	beq      .loc_020EBD68            ; 020EBA70 bc00000a
	add      sp, sp, #0x10            ; 020EBA74 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBA78 f081bde8
.loc_020EBA7C:
	ldr      r0, [r7, #0x1c]          ; 020EBA7C 1c0097e5
	cmp      r0, #0                   ; 020EBA80 000050e3
	ldrne    r0, [pc, #0x304]         ; 020EBA84 04039f15
	addne    sp, sp, #0x10            ; 020EBA88 10d08d12
	strne    r0, [r7, #0x28]          ; 020EBA8C 28008715
	popne    {r4, r5, r6, r7, r8, pc} ; 020EBA90 f081bd18
	mov      r1, #0xc                 ; 020EBA94 0c10a0e3
	mov      r0, #0                   ; 020EBA98 0000a0e3
	str      r1, [sp]                 ; 020EBA9C 00108de5
	str      r0, [sp, #4]             ; 020EBAA0 04008de5
	mov      r1, #3                   ; 020EBAA4 0310a0e3
	str      r1, [sp, #8]             ; 020EBAA8 08108de5
	str      r0, [sp, #0xc]           ; 020EBAAC 0c008de5
	ldr      r2, [r7, #0x2c]          ; 020EBAB0 2c2097e5
	mov      r3, r0                   ; 020EBAB4 0030a0e1
	bl       Sub_020ED3C8             ; 020EBAB8 420600eb
	ldr      r0, [r7, #0x2c]          ; 020EBABC 2c0097e5
	bl       Sub_020EE274             ; 020EBAC0 eb0900eb
	mov      r0, #0x3e8               ; 020EBAC4 fa0fa0e3
	add      sp, sp, #0x10            ; 020EBAC8 10d08de2
	str      r0, [r7, #0x28]          ; 020EBACC 280087e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBAD0 f081bde8
.loc_020EBAD4:
	bl       Sub_020EDC7C             ; 020EBAD4 680800eb
	cmp      r0, #0                   ; 020EBAD8 000050e3
	movne    r0, #0x1e                ; 020EBADC 1e00a013
	strne    r0, [r7, #0x3c]          ; 020EBAE0 3c008715
	addne    r0, r0, #0x3d4           ; 020EBAE4 f50f8012
	add      sp, sp, #0x10            ; 020EBAE8 10d08de2
	strne    r0, [r7, #0x28]          ; 020EBAEC 28008715
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBAF0 f081bde8
.loc_020EBAF4:
	ldr      r0, [r7, #0x3c]          ; 020EBAF4 3c0097e5
	add      sp, sp, #0x10            ; 020EBAF8 10d08de2
	sub      r0, r0, #1               ; 020EBAFC 010040e2
	str      r0, [r7, #0x3c]          ; 020EBB00 3c0087e5
	cmp      r0, #0                   ; 020EBB04 000050e3
	strle    r5, [r7, #0x3c]          ; 020EBB08 3c5087d5
	strle    r6, [r7, #0x40]          ; 020EBB0C 406087d5
	addle    r0, r5, #0x3f4           ; 020EBB10 fd0f85d2
	strle    r0, [r7, #0x28]          ; 020EBB14 280087d5
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBB18 f081bde8
.loc_020EBB1C:
	mov      r0, r4                   ; 020EBB1C 0400a0e1
	bl       ScreenEffectIsIdle       ; 020EBB20 7e37feeb
	cmp      r0, #0                   ; 020EBB24 000050e3
	strne    r5, [r7, #0x3c]          ; 020EBB28 3c508715
	movne    r0, #0x3f4               ; 020EBB2C fd0fa013
	add      sp, sp, #0x10            ; 020EBB30 10d08de2
	strne    r0, [r7, #0x28]          ; 020EBB34 28008715
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBB38 f081bde8
.loc_020EBB3C:
	ldr      r0, [r7, #0x3c]          ; 020EBB3C 3c0097e5
	sub      r0, r0, #1               ; 020EBB40 010040e2
	cmp      r0, #0                   ; 020EBB44 000050e3
	addgt    sp, sp, #0x10            ; 020EBB48 10d08dc2
	str      r0, [r7, #0x3c]          ; 020EBB4C 3c0087e5
	popgt    {r4, r5, r6, r7, r8, pc} ; 020EBB50 f081bdc8
	mov      r0, r4                   ; 020EBB54 0400a0e1
	mov      r1, r6                   ; 020EBB58 0610a0e1
	mov      r2, r4                   ; 020EBB5C 0420a0e1
	mov      r3, r5                   ; 020EBB60 0530a0e1
	bl       ScreenEffectStart        ; 020EBB64 2037feeb
	add      r0, r4, #0x3f4           ; 020EBB68 fd0f84e2
	add      sp, sp, #0x10            ; 020EBB6C 10d08de2
	str      r0, [r7, #0x28]          ; 020EBB70 280087e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBB74 f081bde8
.loc_020EBB78:
	mov      r0, r4                   ; 020EBB78 0400a0e1
	bl       ScreenEffectIsIdle       ; 020EBB7C 6737feeb
	cmp      r0, #0                   ; 020EBB80 000050e3
	addeq    sp, sp, #0x10            ; 020EBB84 10d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020EBB88 f081bd08
	ldr      r0, [r7, #0x40]          ; 020EBB8C 400097e5
	add      sp, sp, #0x10            ; 020EBB90 10d08de2
	add      r0, r0, #1               ; 020EBB94 010080e2
	str      r0, [r7, #0x40]          ; 020EBB98 400087e5
	cmp      r0, #2                   ; 020EBB9C 020050e3
	str      r5, [r7, #0x3c]          ; 020EBBA0 3c5087e5
	rsbge    r0, r4, #0x3f8           ; 020EBBA4 fe0f64a2
	strge    r0, [r7, #0x28]          ; 020EBBA8 280087a5
	addlt    r0, r5, #0x3f4           ; 020EBBAC fd0f85b2
	strlt    r0, [r7, #0x28]          ; 020EBBB0 280087b5
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBBB4 f081bde8
.loc_020EBBB8:
	ldr      r0, [r7, #0x3c]          ; 020EBBB8 3c0097e5
	sub      r0, r0, #1               ; 020EBBBC 010040e2
	cmp      r0, #0                   ; 020EBBC0 000050e3
	addgt    sp, sp, #0x10            ; 020EBBC4 10d08dc2
	str      r0, [r7, #0x3c]          ; 020EBBC8 3c0087e5
	popgt    {r4, r5, r6, r7, r8, pc} ; 020EBBCC f081bdc8
	mov      r0, r4                   ; 020EBBD0 0400a0e1
	mov      r1, r4                   ; 020EBBD4 0410a0e1
	mov      r2, r4                   ; 020EBBD8 0420a0e1
	mov      r3, r5                   ; 020EBBDC 0530a0e1
	bl       ScreenEffectStart        ; 020EBBE0 0137feeb
	rsb      r0, r4, #0x3f4           ; 020EBBE4 fd0f64e2
	add      sp, sp, #0x10            ; 020EBBE8 10d08de2
	str      r0, [r7, #0x28]          ; 020EBBEC 280087e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBBF0 f081bde8
.loc_020EBBF4:
	ldr      r0, [r7, #0x3c]          ; 020EBBF4 3c0097e5
	sub      r0, r0, #1               ; 020EBBF8 010040e2
	cmp      r0, #0                   ; 020EBBFC 000050e3
	addgt    sp, sp, #0x10            ; 020EBC00 10d08dc2
	str      r0, [r7, #0x3c]          ; 020EBC04 3c0087e5
	popgt    {r4, r5, r6, r7, r8, pc} ; 020EBC08 f081bdc8
	mov      r0, r4                   ; 020EBC0C 0400a0e1
	mov      r1, r4                   ; 020EBC10 0410a0e1
	mov      r2, r4                   ; 020EBC14 0420a0e1
	mov      r3, #0x3c                ; 020EBC18 3c30a0e3
	bl       ScreenEffectStart        ; 020EBC1C f236feeb
	mov      r0, r4                   ; 020EBC20 0400a0e1
	bl       Sub_020EDD58             ; 020EBC24 4b0800eb
	mov      r0, #0x3fc               ; 020EBC28 ff0fa0e3
	add      sp, sp, #0x10            ; 020EBC2C 10d08de2
	str      r0, [r7, #0x28]          ; 020EBC30 280087e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBC34 f081bde8
.loc_020EBC38:
	mov      r0, r4                   ; 020EBC38 0400a0e1
	bl       ScreenEffectIsIdle       ; 020EBC3C 3737feeb
	cmp      r0, #0                   ; 020EBC40 000050e3
	addeq    sp, sp, #0x10            ; 020EBC44 10d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020EBC48 f081bd08
	mov      r0, r5                   ; 020EBC4C 0500a0e1
	bl       Sub_020EDD58             ; 020EBC50 400800eb
	ldr      r0, [r7, #0x34]          ; 020EBC54 340097e5
	ldr      r1, [r7, #0x38]          ; 020EBC58 381097e5
	bl       DigimonFindByUid         ; 020EBC5C 9208ffeb
	cmp      r0, #0                   ; 020EBC60 000050e3
	beq      .loc_020EBC6C            ; 020EBC64 0000000a
	bl       Sub_020EE2D8             ; 020EBC68 9a0900eb
.loc_020EBC6C:
	mov      r0, #1                   ; 020EBC6C 0100a0e3
	mov      r2, r0                   ; 020EBC70 0020a0e1
	mov      r1, #0                   ; 020EBC74 0010a0e3
	mov      r3, #0x3c                ; 020EBC78 3c30a0e3
	bl       ScreenEffectStart        ; 020EBC7C da36feeb
	ldr      r0, [pc, #0x104]         ; 020EBC80 04019fe5
	add      sp, sp, #0x10            ; 020EBC84 10d08de2
	str      r0, [r7, #0x28]          ; 020EBC88 280087e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBC8C f081bde8
.loc_020EBC90:
	mov      r0, r4                   ; 020EBC90 0400a0e1
	bl       ScreenEffectIsIdle       ; 020EBC94 2137feeb
	cmp      r0, #0                   ; 020EBC98 000050e3
	movne    r0, #0x410               ; 020EBC9C 410ea013
	add      sp, sp, #0x10            ; 020EBCA0 10d08de2
	strne    r0, [r7, #0x28]          ; 020EBCA4 28008715
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBCA8 f081bde8
.loc_020EBCAC:
	bl       PadGetPressed            ; 020EBCAC c339feeb
	tst      r0, #1                   ; 020EBCB0 010010e3
	bne      .loc_020EBCC8            ; 020EBCB4 0300001a
	bl       Thunk_0207B370           ; 020EBCB8 ac3dfeeb
	cmp      r0, #0                   ; 020EBCBC 000050e3
	addeq    sp, sp, #0x10            ; 020EBCC0 10d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020EBCC4 f081bd08
.loc_020EBCC8:
	str      r4, [r7, #0x24]          ; 020EBCC8 244087e5
	mov      r0, #0x7d0               ; 020EBCCC 7d0ea0e3
	add      sp, sp, #0x10            ; 020EBCD0 10d08de2
	str      r0, [r7, #0x28]          ; 020EBCD4 280087e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBCD8 f081bde8
.loc_020EBCDC:
	ldr      r0, [r7, #0x20]          ; 020EBCDC 200097e5
	cmp      r0, #0                   ; 020EBCE0 000050e3
	addeq    sp, sp, #0x10            ; 020EBCE4 10d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020EBCE8 f081bd08
	bl       Sub_020EE234             ; 020EBCEC 500900eb
	bl       Sub_020EDD94             ; 020EBCF0 270800eb
	ldr      r0, [r7, #0x1c]          ; 020EBCF4 1c0097e5
	cmp      r0, #1                   ; 020EBCF8 010050e3
	addeq    r0, r8, #0x3d4           ; 020EBCFC f50f8802
	addeq    sp, sp, #0x10            ; 020EBD00 10d08d02
	streq    r0, [r7, #0x28]          ; 020EBD04 28008705
	popeq    {r4, r5, r6, r7, r8, pc} ; 020EBD08 f081bd08
	bl       Sub_020EDCA4             ; 020EBD0C e40700eb
	add      r0, r8, #0x3d4           ; 020EBD10 f50f88e2
	add      sp, sp, #0x10            ; 020EBD14 10d08de2
	str      r0, [r7, #0x28]          ; 020EBD18 280087e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBD1C f081bde8
.loc_020EBD20:
	bl       Sub_020EDCC4             ; 020EBD20 e70700eb
	cmp      r0, #0                   ; 020EBD24 000050e3
	addeq    sp, sp, #0x10            ; 020EBD28 10d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020EBD2C f081bd08
	bl       Sub_020EE258             ; 020EBD30 480900eb
	cmp      r0, #0                   ; 020EBD34 000050e3
	addeq    sp, sp, #0x10            ; 020EBD38 10d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020EBD3C f081bd08
	bl       Sub_020EDDB4             ; 020EBD40 1b0800eb
	cmp      r0, #0                   ; 020EBD44 000050e3
	addeq    sp, sp, #0x10            ; 020EBD48 10d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020EBD4C f081bd08
	mov      r0, r7                   ; 020EBD50 0700a0e1
	bl       Sub_020EBEB0             ; 020EBD54 550000eb
	mov      r0, r7                   ; 020EBD58 0700a0e1
	bl       TaskDelete               ; 020EBD5C ed34feeb
	add      sp, sp, #0x10            ; 020EBD60 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBD64 f081bde8
.loc_020EBD68:
	mov      r0, #3                   ; 020EBD68 0300a0e3
	bl       ScreenEffectIsIdle       ; 020EBD6C eb36feeb
	cmp      r0, #0                   ; 020EBD70 000050e3
	strne    r4, [r7, #0x24]          ; 020EBD74 24408715
	movne    r0, #0x7d0               ; 020EBD78 7d0ea013
	strne    r0, [r7, #0x28]          ; 020EBD7C 28008715
.loc_020EBD80:
	add      sp, sp, #0x10            ; 020EBD80 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020EBD84 f081bde8
	; ptr to string "DigiConvertMovieStep=%d"
	.word    0x0215AFA0          ; 020EBD88
	.word    0x00000406          ; 020EBD8C
	.word    0x00000BB8          ; 020EBD90


Sub_020EBD94::
; Leaf function (calls nothing)
; arm at 0x020EBD94, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020EBD94 08009fe5
	mov      r1, #0                   ; 020EBD98 0010a0e3
	str      r1, [r0]                 ; 020EBD9C 001080e5
	bx       lr                       ; 020EBDA0 1eff2fe1
	.word    0x0223B538          ; 020EBDA4


Sub_020EBDA8::
; General logic (not yet identified)
; arm at 0x020EBDA8, 0x108 bytes
; calls: DexGetScanRate, PartyCreateDigimon, MiCpuFill8, CacheMpu_020EE1D0, CacheMpu_020EDD04
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020EBDA8 f8432de9
	sub      sp, sp, #0x28            ; 020EBDAC 28d04de2
	mov      sb, r0                   ; 020EBDB0 0090a0e1
	mov      r8, #0                   ; 020EBDB4 0080a0e3
	mov      r0, r1                   ; 020EBDB8 0100a0e1
	str      r1, [sb, #0x2c]          ; 020EBDBC 2c1089e5
	str      r8, [sb, #0x20]          ; 020EBDC0 208089e5
	str      r8, [sb, #0x24]          ; 020EBDC4 248089e5
	str      r8, [sb, #0x28]          ; 020EBDC8 288089e5
	str      r8, [sb, #0x1c]          ; 020EBDCC 1c8089e5
	bl       DexGetScanRate           ; 020EBDD0 4c0affeb
	mov      r1, r0                   ; 020EBDD4 0010a0e1
	mov      r7, #1                   ; 020EBDD8 0170a0e3
	ldr      r0, [sb, #0x2c]          ; 020EBDDC 2c0099e5
	mov      r2, r7                   ; 020EBDE0 0720a0e1
	str      r1, [sb, #0x30]          ; 020EBDE4 301089e5
	bl       PartyCreateDigimon       ; 020EBDE8 4608ffeb
	mov      r6, #4                   ; 020EBDEC 0460a0e3
	str      r0, [sb, #0x34]          ; 020EBDF0 340089e5
	str      r1, [sb, #0x38]          ; 020EBDF4 381089e5
	mov      r1, r8                   ; 020EBDF8 0810a0e1
	mov      r2, r6                   ; 020EBDFC 0620a0e1
	add      r0, sb, #0x44            ; 020EBE00 440089e2
	bl       MiCpuFill8               ; 020EBE04 5f70fceb
	sub      r0, r6, #5               ; 020EBE08 050046e2
	str      r0, [sb, #0x44]          ; 020EBE0C 440089e5
	mov      r0, #2                   ; 020EBE10 0200a0e3
	mov      r5, #8                   ; 020EBE14 0850a0e3
	mov      r4, #7                   ; 020EBE18 0740a0e3
	str      r0, [sp, #0x14]          ; 020EBE1C 14008de5
	strb     r0, [sp, #0x1e]          ; 020EBE20 1e00cde5
	strb     r0, [sp, #0x23]          ; 020EBE24 2300cde5
	mov      r0, #0xa                 ; 020EBE28 0a00a0e3
	strb     r0, [sp, #0x1c]          ; 020EBE2C 1c00cde5
	mov      r0, #9                   ; 020EBE30 0900a0e3
	strb     r0, [sp, #0x1d]          ; 020EBE34 1d00cde5
	mov      r0, #3                   ; 020EBE38 0300a0e3
	strb     r0, [sp, #0x24]          ; 020EBE3C 2400cde5
	mov      r0, #5                   ; 020EBE40 0500a0e3
	strb     r0, [sp, #0x26]          ; 020EBE44 2600cde5
	add      r0, sp, #0x10            ; 020EBE48 10008de2
	str      r7, [sp, #0x10]          ; 020EBE4C 10708de5
	strb     r7, [sp, #0x1f]          ; 020EBE50 1f70cde5
	strh     r7, [sp, #0x20]          ; 020EBE54 b072cde1
	strb     r7, [sp, #0x22]          ; 020EBE58 2270cde5
	strb     r6, [sp, #0x25]          ; 020EBE5C 2560cde5
	strh     r5, [sp, #0x18]          ; 020EBE60 b851cde1
	strh     r4, [sp, #0x1a]          ; 020EBE64 ba41cde1
	bl       CacheMpu_020EE1D0        ; 020EBE68 d80800eb
	strb     r5, [sp, #0xc]           ; 020EBE6C 0c50cde5
	str      r7, [sp]                 ; 020EBE70 00708de5
	str      r7, [sp, #4]             ; 020EBE74 04708de5
	strb     r7, [sp, #0xe]           ; 020EBE78 0e70cde5
	strh     r4, [sp, #8]             ; 020EBE7C b840cde1
	strb     r4, [sp, #0xd]           ; 020EBE80 0d40cde5
	strh     r8, [sp, #0xa]           ; 020EBE84 ba80cde1
	strb     r8, [sp, #0xf]           ; 020EBE88 0f80cde5
	ldr      r1, [sb, #0x30]          ; 020EBE8C 301099e5
	add      r0, sp, #0               ; 020EBE90 00008de2
	bl       CacheMpu_020EDD04        ; 020EBE94 9a0700eb
	add      r0, sb, #0x48            ; 020EBE98 480089e2
	mov      r1, r8                   ; 020EBE9C 0810a0e1
	mov      r2, r6                   ; 020EBEA0 0620a0e1
	bl       MiCpuFill8               ; 020EBEA4 3770fceb
	add      sp, sp, #0x28            ; 020EBEA8 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EBEAC f883bde8


Sub_020EBEB0::
; General logic (not yet identified)
; arm at 0x020EBEB0, 0x24 bytes
; calls: ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EBEB0 38402de9
	mov      r5, r0                   ; 020EBEB4 0050a0e1
	ldr      r0, [r5, #0x44]          ; 020EBEB8 440095e5
	mvn      r4, #0                   ; 020EBEBC 0040e0e3
	cmp      r0, r4                   ; 020EBEC0 040050e1
	popeq    {r3, r4, r5, pc}         ; 020EBEC4 3880bd08
	bl       ObjDestroy               ; 020EBEC8 b563feeb
	str      r4, [r5, #0x44]          ; 020EBECC 444085e5
	pop      {r3, r4, r5, pc}         ; 020EBED0 3880bde8


Sub_020EBED4::
; General logic (not yet identified)
; arm at 0x020EBED4, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020EBED4 08402de9
	ldr      r0, [pc, #0x14]          ; 020EBED8 14009fe5
	ldr      r0, [r0]                 ; 020EBEDC 000090e5
	cmp      r0, #0                   ; 020EBEE0 000050e3
	moveq    r0, #0                   ; 020EBEE4 0000a003
	popeq    {r3, pc}                 ; 020EBEE8 0880bd08
	bl       TaskFindById             ; 020EBEEC 9a34feeb
	pop      {r3, pc}                 ; 020EBEF0 0880bde8
	.word    0x0223B53C          ; 020EBEF4


Sub_020EBEF8::
; General logic (not yet identified)
; arm at 0x020EBEF8, 0xB0 bytes
; calls: ModeChange, CacheMpu_02079040, Sub_020F0D9C, Memcpy_020A5950, MsgAllocSlot, MsgLoadPack
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020EBEF8 f8402de9
	ldr      r5, [pc, #0x98]          ; 020EBEFC 98509fe5
	ldr      r0, [r5]                 ; 020EBF00 000095e5
	cmp      r0, #0                   ; 020EBF04 000050e3
	movne    r0, #0                   ; 020EBF08 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020EBF0C f880bd18
	mov      r0, #0xa                 ; 020EBF10 0a00a0e3
	bl       ModeChange               ; 020EBF14 fc5efeeb
	; func pointer
	ldr      r0, [pc, #0x80]          ; 020EBF18 80009fe5
	; func pointer
	ldr      r1, [pc, #0x80]          ; 020EBF1C 80109fe5
	mov      r2, #0x200               ; 020EBF20 022ca0e3
	bl       CacheMpu_02079040        ; 020EBF24 4534feeb
	mov      r4, r0                   ; 020EBF28 0040a0e1
	ldr      r0, [r4, #0x14]          ; 020EBF2C 140094e5
	mov      r7, #0                   ; 020EBF30 0070a0e3
	str      r0, [r5]                 ; 020EBF34 000085e5
	str      r7, [r4, #0x1c]          ; 020EBF38 1c7084e5
	str      r7, [r4, #0x20]          ; 020EBF3C 207084e5
	add      r0, r4, #0x2c            ; 020EBF40 2c0084e2
	str      r7, [r4, #0x24]          ; 020EBF44 247084e5
	bl       Sub_020F0D9C             ; 020EBF48 931300eb
	mov      r6, #1                   ; 020EBF4C 0160a0e3
	mov      r5, #8                   ; 020EBF50 0850a0e3
	mov      r0, r6                   ; 020EBF54 0600a0e1
	mov      r1, r5                   ; 020EBF58 0510a0e1
	bl       Memcpy_020A5950          ; 020EBF5C 7be6feeb
	sub      r1, r5, #9               ; 020EBF60 091045e2
	str      r0, [r4, #0x44]          ; 020EBF64 440084e5
	cmp      r0, r1                   ; 020EBF68 010050e1
	bne      .loc_020EBF94            ; 020EBF6C 0800001a
	bl       MsgAllocSlot             ; 020EBF70 94e6feeb
	mov      r1, r6                   ; 020EBF74 0610a0e1
	mov      r2, r5                   ; 020EBF78 0520a0e1
	mov      r3, r7                   ; 020EBF7C 0730a0e1
	str      r0, [r4, #0x44]          ; 020EBF80 440084e5
	bl       MsgLoadPack              ; 020EBF84 b3e5feeb
	ldr      r0, [r4, #0x1c]          ; 020EBF88 1c0094e5
	orr      r0, r0, #4               ; 020EBF8C 040080e3
	str      r0, [r4, #0x1c]          ; 020EBF90 1c0084e5
.loc_020EBF94:
	mov      r0, #1                   ; 020EBF94 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020EBF98 f880bde8
	.word    0x0223B53C          ; 020EBF9C
	; func pointer -> Sub_020EC000
	.word    0x020EC000          ; 020EBFA0
	; func pointer -> Display_020EC404
	.word    0x020EC404          ; 020EBFA4


Sub_020EBFA8::
; General logic (not yet identified)
; arm at 0x020EBFA8, 0x18 bytes
; calls: Sub_020EBED4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EBFA8 08402de9
	bl       Sub_020EBED4             ; 020EBFAC c8ffffeb
	cmp      r0, #0                   ; 020EBFB0 000050e3
	ldrne    r0, [r0, #0x20]          ; 020EBFB4 20009015
	mvneq    r0, #0                   ; 020EBFB8 0000e003
	pop      {r3, pc}                 ; 020EBFBC 0880bde8


Sub_020EBFC0::
; General logic (not yet identified)
; arm at 0x020EBFC0, 0x24 bytes
; calls: Sub_020EBED4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EBFC0 08402de9
	bl       Sub_020EBED4             ; 020EBFC4 c2ffffeb
	cmp      r0, #0                   ; 020EBFC8 000050e3
	moveq    r0, #0                   ; 020EBFCC 0000a003
	ldrne    r1, [r0, #0x1c]          ; 020EBFD0 1c109015
	orrne    r1, r1, #1               ; 020EBFD4 01108113
	strne    r1, [r0, #0x1c]          ; 020EBFD8 1c108015
	movne    r0, #1                   ; 020EBFDC 0100a013
	pop      {r3, pc}                 ; 020EBFE0 0880bde8


Sub_020EBFE4::
; Leaf function (calls nothing)
; arm at 0x020EBFE4, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EBFE4 10009fe5
	ldr      r0, [r0]                 ; 020EBFE8 000090e5
	cmp      r0, #0                   ; 020EBFEC 000050e3
	moveq    r0, #1                   ; 020EBFF0 0100a003
	movne    r0, #0                   ; 020EBFF4 0000a013
	bx       lr                       ; 020EBFF8 1eff2fe1
	.word    0x0223B53C          ; 020EBFFC


Sub_020EC000::
; General logic (not yet identified)
; arm at 0x020EC000, 0x404 bytes
; calls: TaskGetCurrent, CacheMpu_020F0DBC, Sub_020F0C98, ScreenEffectStart, Sub_020F0E48, ScreenEffectIsIdle, Sub_020F0E60, Sub_020F0D50 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020EC000 f8402de9
	sub      sp, sp, #8               ; 020EC004 08d04de2
	mov      r6, #0                   ; 020EC008 0060a0e3
	mov      r5, #3                   ; 020EC00C 0350a0e3
	bl       TaskGetCurrent           ; 020EC010 4a34feeb
	; ptr 0x02144A1C
	ldr      r1, [pc, #0x3d4]         ; 020EC014 d4139fe5
	mov      r4, r0                   ; 020EC018 0040a0e1
	ldr      r0, [r1, #4]             ; 020EC01C 040091e5
	ldr      r1, [r1]                 ; 020EC020 001091e5
	str      r0, [sp, #4]             ; 020EC024 04008de5
	str      r1, [sp]                 ; 020EC028 00108de5
	ldr      r1, [r4, #0x24]          ; 020EC02C 241094e5
	add      r7, sp, #0               ; 020EC030 00708de2
	cmp      r1, #0x4b0               ; 020EC034 4b0e51e3
	bgt      .loc_020EC0A0            ; 020EC038 180000ca
	bge      .loc_020EC2A8            ; 020EC03C 990000aa
	cmp      r1, #0xc8                ; 020EC040 c80051e3
	bgt      .loc_020EC070            ; 020EC044 090000ca
	bge      .loc_020EC184            ; 020EC048 4d0000aa
	cmp      r1, #0                   ; 020EC04C 000051e3
	bgt      .loc_020EC060            ; 020EC050 020000ca
	beq      .loc_020EC110            ; 020EC054 2d00000a
	add      sp, sp, #8               ; 020EC058 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC05C f880bde8
.loc_020EC060:
	cmp      r1, #0x64                ; 020EC060 640051e3
	beq      .loc_020EC14C            ; 020EC064 3800000a
	add      sp, sp, #8               ; 020EC068 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC06C f880bde8
.loc_020EC070:
	cmp      r1, #0x3e8               ; 020EC070 fa0f51e3
	bgt      .loc_020EC08C            ; 020EC074 040000ca
	bge      .loc_020EC21C            ; 020EC078 670000aa
	cmp      r1, #0x12c               ; 020EC07C 4b0f51e3
	beq      .loc_020EC1B0            ; 020EC080 4a00000a
	add      sp, sp, #8               ; 020EC084 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC088 f880bde8
.loc_020EC08C:
	ldr      r0, [pc, #0x360]         ; 020EC08C 60039fe5
	cmp      r1, r0                   ; 020EC090 000051e1
	beq      .loc_020EC268            ; 020EC094 7300000a
	add      sp, sp, #8               ; 020EC098 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC09C f880bde8
.loc_020EC0A0:
	ldr      r5, [pc, #0x350]         ; 020EC0A0 50539fe5
	cmp      r1, r5                   ; 020EC0A4 050051e1
	bgt      .loc_020EC0D8            ; 020EC0A8 0a0000ca
	bge      .loc_020EC344            ; 020EC0AC a40000aa
	sub      r0, r5, #0x320           ; 020EC0B0 320e45e2
	cmp      r1, r0                   ; 020EC0B4 000051e1
	bgt      .loc_020EC0C8            ; 020EC0B8 020000ca
	beq      .loc_020EC2D8            ; 020EC0BC 8500000a
	add      sp, sp, #8               ; 020EC0C0 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC0C4 f880bde8
.loc_020EC0C8:
	cmp      r1, #0x7d0               ; 020EC0C8 7d0e51e3
	beq      .loc_020EC30C            ; 020EC0CC 8e00000a
	add      sp, sp, #8               ; 020EC0D0 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC0D4 f880bde8
.loc_020EC0D8:
	add      r0, r5, #0xc8            ; 020EC0D8 c80085e2
	cmp      r1, r0                   ; 020EC0DC 000051e1
	bgt      .loc_020EC0FC            ; 020EC0E0 050000ca
	bge      .loc_020EC3A4            ; 020EC0E4 ae0000aa
	add      r0, r5, #0x64            ; 020EC0E8 640085e2
	cmp      r1, r0                   ; 020EC0EC 000051e1
	beq      .loc_020EC378            ; 020EC0F0 a000000a
	add      sp, sp, #8               ; 020EC0F4 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC0F8 f880bde8
.loc_020EC0FC:
	ldr      r0, [pc, #0x2f8]         ; 020EC0FC f8029fe5
	cmp      r1, r0                   ; 020EC100 000051e1
	beq      .loc_020EC3B8            ; 020EC104 ab00000a
	add      sp, sp, #8               ; 020EC108 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC10C f880bde8
.loc_020EC110:
	ldr      r0, [r4, #0x44]          ; 020EC110 440094e5
	add      r1, r4, #0x2c            ; 020EC114 2c1084e2
	bl       CacheMpu_020F0DBC        ; 020EC118 271300eb
	mov      r0, r7                   ; 020EC11C 0700a0e1
	mov      r1, r7                   ; 020EC120 0710a0e1
	bl       Sub_020F0C98             ; 020EC124 db1200eb
	mov      r1, r6                   ; 020EC128 0610a0e1
	mov      r2, r1                   ; 020EC12C 0120a0e1
	sub      r3, r1, #1               ; 020EC130 013041e2
	mov      r0, r5                   ; 020EC134 0500a0e1
	bl       ScreenEffectStart        ; 020EC138 ab35feeb
	mov      r0, #0x64                ; 020EC13C 6400a0e3
	add      sp, sp, #8               ; 020EC140 08d08de2
	str      r0, [r4, #0x24]          ; 020EC144 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC148 f880bde8
.loc_020EC14C:
	bl       Sub_020F0E48             ; 020EC14C 3d1300eb
	cmp      r0, #0                   ; 020EC150 000050e3
	addeq    sp, sp, #8               ; 020EC154 08d08d02
	str      r0, [r4, #0x28]          ; 020EC158 280084e5
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC15C f880bd08
	mov      r2, r6                   ; 020EC160 0620a0e1
	sub      r3, r2, #1               ; 020EC164 013042e2
	mov      r0, r5                   ; 020EC168 0500a0e1
	mov      r1, #1                   ; 020EC16C 0110a0e3
	bl       ScreenEffectStart        ; 020EC170 9d35feeb
	mov      r0, #0xc8                ; 020EC174 c800a0e3
	add      sp, sp, #8               ; 020EC178 08d08de2
	str      r0, [r4, #0x24]          ; 020EC17C 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC180 f880bde8
.loc_020EC184:
	mov      r0, r5                   ; 020EC184 0500a0e1
	bl       ScreenEffectIsIdle       ; 020EC188 e435feeb
	cmp      r0, #0                   ; 020EC18C 000050e3
	addeq    sp, sp, #8               ; 020EC190 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC194 f880bd08
	bl       Sub_020F0E60             ; 020EC198 301300eb
	bl       Sub_020F0D50             ; 020EC19C eb1200eb
	mov      r0, #0x12c               ; 020EC1A0 4b0fa0e3
	add      sp, sp, #8               ; 020EC1A4 08d08de2
	str      r0, [r4, #0x24]          ; 020EC1A8 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC1AC f880bde8
.loc_020EC1B0:
	bl       Sub_020F0E84             ; 020EC1B0 331300eb
	cmp      r0, #0                   ; 020EC1B4 000050e3
	addeq    sp, sp, #8               ; 020EC1B8 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC1BC f880bd08
	ldr      r0, [r4, #0x28]          ; 020EC1C0 280094e5
	cmp      r0, #1                   ; 020EC1C4 010050e3
	ldreq    r0, [pc, #0x22c]         ; 020EC1C8 2c029f05
	addeq    sp, sp, #8               ; 020EC1CC 08d08d02
	streq    r0, [r4, #0x24]          ; 020EC1D0 24008405
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC1D4 f880bd08
	cmp      r0, #2                   ; 020EC1D8 020050e3
	bne      .loc_020EC20C            ; 020EC1DC 0a00001a
	ldr      r0, [r4, #0x2c]          ; 020EC1E0 2c0094e5
	cmp      r0, #0                   ; 020EC1E4 000050e3
	ldrlt    r0, [pc, #0x20c]         ; 020EC1E8 0c029fb5
	addlt    sp, sp, #8               ; 020EC1EC 08d08db2
	strlt    r0, [r4, #0x24]          ; 020EC1F0 240084b5
	poplt    {r3, r4, r5, r6, r7, pc} ; 020EC1F4 f880bdb8
	bl       Sub_0208C0BC             ; 020EC1F8 af7ffeeb
	mov      r0, #0x3e8               ; 020EC1FC fa0fa0e3
	add      sp, sp, #8               ; 020EC200 08d08de2
	str      r0, [r4, #0x24]          ; 020EC204 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC208 f880bde8
.loc_020EC20C:
	ldr      r0, [pc, #0x1e8]         ; 020EC20C e8019fe5
	add      sp, sp, #8               ; 020EC210 08d08de2
	str      r0, [r4, #0x24]          ; 020EC214 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC218 f880bde8
.loc_020EC21C:
	bl       Display_02083B54         ; 020EC21C 4c5efeeb
	mov      r0, #0xb                 ; 020EC220 0b00a0e3
	bl       ModeChange               ; 020EC224 385efeeb
	mov      r0, r6                   ; 020EC228 0600a0e1
	mov      r1, r7                   ; 020EC22C 0710a0e1
	bl       Sub_020F0C98             ; 020EC230 981200eb
	mov      r0, r5                   ; 020EC234 0500a0e1
	bl       MusicPlay                ; 020EC238 687ffeeb
	ldr      r0, [r4, #0x2c]          ; 020EC23C 2c0094e5
	bl       CacheMpu_020EB8B0        ; 020EC240 9afdffeb
	mov      r0, r5                   ; 020EC244 0500a0e1
	sub      r3, r5, #4               ; 020EC248 043045e2
	mov      r1, r6                   ; 020EC24C 0610a0e1
	mov      r2, r6                   ; 020EC250 0620a0e1
	bl       ScreenEffectStart        ; 020EC254 6435feeb
	ldr      r0, [pc, #0x194]         ; 020EC258 94019fe5
	add      sp, sp, #8               ; 020EC25C 08d08de2
	str      r0, [r4, #0x24]          ; 020EC260 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC264 f880bde8
.loc_020EC268:
	bl       Sub_020EB900             ; 020EC268 a4fdffeb
	cmp      r0, #0                   ; 020EC26C 000050e3
	addeq    sp, sp, #8               ; 020EC270 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC274 f880bd08
	bl       Sub_020EB918             ; 020EC278 a6fdffeb
	str      r0, [r4, #0x3c]          ; 020EC27C 3c0084e5
	mov      r2, r6                   ; 020EC280 0620a0e1
	str      r1, [r4, #0x40]          ; 020EC284 401084e5
	sub      r3, r2, #1               ; 020EC288 013042e2
	mov      r0, r5                   ; 020EC28C 0500a0e1
	mov      r1, #1                   ; 020EC290 0110a0e3
	bl       ScreenEffectStart        ; 020EC294 5435feeb
	mov      r0, #0x4b0               ; 020EC298 4b0ea0e3
	add      sp, sp, #8               ; 020EC29C 08d08de2
	str      r0, [r4, #0x24]          ; 020EC2A0 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC2A4 f880bde8
.loc_020EC2A8:
	mov      r0, r5                   ; 020EC2A8 0500a0e1
	bl       ScreenEffectIsIdle       ; 020EC2AC 9b35feeb
	cmp      r0, #0                   ; 020EC2B0 000050e3
	addeq    sp, sp, #8               ; 020EC2B4 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC2B8 f880bd08
	bl       Sub_0208C0BC             ; 020EC2BC 7e7ffeeb
	bl       Sub_020F0D50             ; 020EC2C0 a21200eb
	bl       Sub_020EB93C             ; 020EC2C4 9cfdffeb
	ldr      r0, [pc, #0x130]         ; 020EC2C8 30019fe5
	add      sp, sp, #8               ; 020EC2CC 08d08de2
	str      r0, [r4, #0x24]          ; 020EC2D0 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC2D4 f880bde8
.loc_020EC2D8:
	bl       Sub_020EB95C             ; 020EC2D8 9ffdffeb
	cmp      r0, #0                   ; 020EC2DC 000050e3
	addeq    sp, sp, #8               ; 020EC2E0 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC2E4 f880bd08
	mov      r0, r6                   ; 020EC2E8 0600a0e1
	bl       MusicPlay                ; 020EC2EC 3b7ffeeb
	bl       Display_02083B54         ; 020EC2F0 175efeeb
	mov      r0, #0xa                 ; 020EC2F4 0a00a0e3
	bl       ModeChange               ; 020EC2F8 035efeeb
	mov      r0, #0x7d0               ; 020EC2FC 7d0ea0e3
	add      sp, sp, #8               ; 020EC300 08d08de2
	str      r0, [r4, #0x24]          ; 020EC304 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC308 f880bde8
.loc_020EC30C:
	ldr      r0, [r4, #0x3c]          ; 020EC30C 3c0094e5
	ldr      r1, [r4, #0x40]          ; 020EC310 401094e5
	bl       CacheMpu_020EB49C        ; 020EC314 60fcffeb
	mov      r0, r7                   ; 020EC318 0700a0e1
	mov      r1, r7                   ; 020EC31C 0710a0e1
	bl       Sub_020F0C98             ; 020EC320 5c1200eb
	mov      r1, r6                   ; 020EC324 0610a0e1
	mov      r2, r1                   ; 020EC328 0120a0e1
	sub      r3, r1, #1               ; 020EC32C 013041e2
	mov      r0, #3                   ; 020EC330 0300a0e3
	bl       ScreenEffectStart        ; 020EC334 2c35feeb
	add      sp, sp, #8               ; 020EC338 08d08de2
	str      r5, [r4, #0x24]          ; 020EC33C 245084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC340 f880bde8
.loc_020EC344:
	bl       Sub_020EB4F4             ; 020EC344 6afcffeb
	cmp      r0, #0                   ; 020EC348 000050e3
	addeq    sp, sp, #8               ; 020EC34C 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC350 f880bd08
	mov      r2, r6                   ; 020EC354 0620a0e1
	sub      r3, r2, #1               ; 020EC358 013042e2
	mov      r0, #3                   ; 020EC35C 0300a0e3
	mov      r1, #1                   ; 020EC360 0110a0e3
	bl       ScreenEffectStart        ; 020EC364 2035feeb
	add      r0, r5, #0x64            ; 020EC368 640085e2
	add      sp, sp, #8               ; 020EC36C 08d08de2
	str      r0, [r4, #0x24]          ; 020EC370 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC374 f880bde8
.loc_020EC378:
	mov      r0, #3                   ; 020EC378 0300a0e3
	bl       ScreenEffectIsIdle       ; 020EC37C 6735feeb
	cmp      r0, #0                   ; 020EC380 000050e3
	addeq    sp, sp, #8               ; 020EC384 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC388 f880bd08
	bl       Sub_020F0D50             ; 020EC38C 6f1200eb
	bl       Sub_020EB50C             ; 020EC390 5dfcffeb
	add      r0, r5, #0xc8            ; 020EC394 c80085e2
	add      sp, sp, #8               ; 020EC398 08d08de2
	str      r0, [r4, #0x24]          ; 020EC39C 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC3A0 f880bde8
.loc_020EC3A4:
	bl       Sub_020EB52C             ; 020EC3A4 60fcffeb
	cmp      r0, #0                   ; 020EC3A8 000050e3
	add      sp, sp, #8               ; 020EC3AC 08d08de2
	strne    r6, [r4, #0x24]          ; 020EC3B0 24608415
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC3B4 f880bde8
.loc_020EC3B8:
	mov      r0, #1                   ; 020EC3B8 0100a0e3
	str      r0, [r4, #0x20]          ; 020EC3BC 200084e5
	ldr      r0, [r4, #0x1c]          ; 020EC3C0 1c0094e5
	tst      r0, #1                   ; 020EC3C4 010010e3
	addeq    sp, sp, #8               ; 020EC3C8 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EC3CC f880bd08
	tst      r0, #4                   ; 020EC3D0 040010e3
	beq      .loc_020EC3E0            ; 020EC3D4 0100000a
	ldr      r0, [r4, #0x44]          ; 020EC3D8 440094e5
	bl       MsgFreeSlot              ; 020EC3DC 0de5feeb
.loc_020EC3E0:
	mov      r0, r4                   ; 020EC3E0 0400a0e1
	bl       TaskDelete               ; 020EC3E4 4b33feeb
	add      sp, sp, #8               ; 020EC3E8 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EC3EC f880bde8
	.word    0x02144A1C          ; 020EC3F0
	.word    0x0000044C          ; 020EC3F4
	.word    0x00000834          ; 020EC3F8
	.word    0x00002328          ; 020EC3FC
	.word    0x00000514          ; 020EC400


Display_020EC404::
; General logic (not yet identified)
; arm at 0x020EC404, 0x1C bytes, class: display
; calls: Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC404 08402de9
	bl       Display_02083B54         ; 020EC408 d15dfeeb
	ldr      r0, [pc, #8]             ; 020EC40C 08009fe5
	mov      r1, #0                   ; 020EC410 0010a0e3
	str      r1, [r0]                 ; 020EC414 001080e5
	pop      {r3, pc}                 ; 020EC418 0880bde8
	.word    0x0223B53C          ; 020EC41C


Sub_020EC420::
; General logic (not yet identified)
; arm at 0x020EC420, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC420 08402de9
	ldr      r0, [pc, #0x14]          ; 020EC424 14009fe5
	ldr      r0, [r0]                 ; 020EC428 000090e5
	cmp      r0, #0                   ; 020EC42C 000050e3
	moveq    r0, #0                   ; 020EC430 0000a003
	popeq    {r3, pc}                 ; 020EC434 0880bd08
	bl       TaskFindById             ; 020EC438 4733feeb
	pop      {r3, pc}                 ; 020EC43C 0880bde8
	.word    0x0223B540          ; 020EC440


Sub_020EC444::
; General logic (not yet identified)
; arm at 0x020EC444, 0xB8 bytes
; calls: ModeChange, CacheMpu_02079040, Memcpy_020A5950, MsgAllocSlot, MsgLoadPack
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020EC444 f8432de9
	ldr      r7, [pc, #0xa0]          ; 020EC448 a0709fe5
	mov      r6, r0                   ; 020EC44C 0060a0e1
	ldr      r0, [r7]                 ; 020EC450 000097e5
	mov      r5, r1                   ; 020EC454 0150a0e1
	cmp      r0, #0                   ; 020EC458 000050e3
	movne    r0, #0                   ; 020EC45C 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EC460 f883bd18
	mov      r0, #0xa                 ; 020EC464 0a00a0e3
	bl       ModeChange               ; 020EC468 a75dfeeb
	; func pointer
	ldr      r0, [pc, #0x80]          ; 020EC46C 80009fe5
	; func pointer
	ldr      r1, [pc, #0x80]          ; 020EC470 80109fe5
	mov      r2, #0x200               ; 020EC474 022ca0e3
	bl       CacheMpu_02079040        ; 020EC478 f032feeb
	mov      r4, r0                   ; 020EC47C 0040a0e1
	ldr      r0, [r4, #0x14]          ; 020EC480 140094e5
	mov      sb, #1                   ; 020EC484 0190a0e3
	mov      r8, #8                   ; 020EC488 0880a0e3
	str      r0, [r7]                 ; 020EC48C 000087e5
	mov      r7, #0                   ; 020EC490 0070a0e3
	str      r7, [r4, #0x1c]          ; 020EC494 1c7084e5
	str      r6, [r4, #0x24]          ; 020EC498 246084e5
	str      r7, [r4, #0x28]          ; 020EC49C 287084e5
	str      r5, [r4, #0x2c]          ; 020EC4A0 2c5084e5
	mov      r0, sb                   ; 020EC4A4 0900a0e1
	mov      r1, r8                   ; 020EC4A8 0810a0e1
	str      r7, [r4, #0x30]          ; 020EC4AC 307084e5
	bl       Memcpy_020A5950          ; 020EC4B0 26e5feeb
	sub      r1, r8, #9               ; 020EC4B4 091048e2
	str      r0, [r4, #0x20]          ; 020EC4B8 200084e5
	cmp      r0, r1                   ; 020EC4BC 010050e1
	bne      .loc_020EC4E8            ; 020EC4C0 0800001a
	bl       MsgAllocSlot             ; 020EC4C4 3fe5feeb
	mov      r1, sb                   ; 020EC4C8 0910a0e1
	mov      r2, r8                   ; 020EC4CC 0820a0e1
	mov      r3, r7                   ; 020EC4D0 0730a0e1
	str      r0, [r4, #0x20]          ; 020EC4D4 200084e5
	bl       MsgLoadPack              ; 020EC4D8 5ee4feeb
	ldr      r0, [r4, #0x1c]          ; 020EC4DC 1c0094e5
	orr      r0, r0, #4               ; 020EC4E0 040080e3
	str      r0, [r4, #0x1c]          ; 020EC4E4 1c0084e5
.loc_020EC4E8:
	mov      r0, #1                   ; 020EC4E8 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EC4EC f883bde8
	.word    0x0223B540          ; 020EC4F0
	; func pointer -> Sub_020EC554
	.word    0x020EC554          ; 020EC4F4
	; func pointer -> Display_020EC6E4
	.word    0x020EC6E4          ; 020EC4F8


Sub_020EC4FC::
; General logic (not yet identified)
; arm at 0x020EC4FC, 0x18 bytes
; calls: Sub_020EC420
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC4FC 08402de9
	bl       Sub_020EC420             ; 020EC500 c6ffffeb
	cmp      r0, #0                   ; 020EC504 000050e3
	ldrne    r0, [r0, #0x28]          ; 020EC508 28009015
	moveq    r0, #0                   ; 020EC50C 0000a003
	pop      {r3, pc}                 ; 020EC510 0880bde8


Sub_020EC514::
; General logic (not yet identified)
; arm at 0x020EC514, 0x24 bytes
; calls: Sub_020EC420
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC514 08402de9
	bl       Sub_020EC420             ; 020EC518 c0ffffeb
	cmp      r0, #0                   ; 020EC51C 000050e3
	moveq    r0, #0                   ; 020EC520 0000a003
	ldrne    r1, [r0, #0x1c]          ; 020EC524 1c109015
	orrne    r1, r1, #1               ; 020EC528 01108113
	strne    r1, [r0, #0x1c]          ; 020EC52C 1c108015
	movne    r0, #1                   ; 020EC530 0100a013
	pop      {r3, pc}                 ; 020EC534 0880bde8


Sub_020EC538::
; Leaf function (calls nothing)
; arm at 0x020EC538, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EC538 10009fe5
	ldr      r0, [r0]                 ; 020EC53C 000090e5
	cmp      r0, #0                   ; 020EC540 000050e3
	moveq    r0, #1                   ; 020EC544 0100a003
	movne    r0, #0                   ; 020EC548 0000a013
	bx       lr                       ; 020EC54C 1eff2fe1
	.word    0x0223B540          ; 020EC550


Sub_020EC554::
; General logic (not yet identified)
; arm at 0x020EC554, 0x190 bytes
; calls: TaskGetCurrent, Sub_020F0C98, Sub_020F20A8, ScreenEffectStart, Sub_020F21C0, ScreenEffectIsIdle, Sub_020F21D8, Sub_020F21F8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EC554 38402de9
	sub      sp, sp, #8               ; 020EC558 08d04de2
	bl       TaskGetCurrent           ; 020EC55C f732feeb
	; ptr 0x02144A24
	ldr      r1, [pc, #0x170]         ; 020EC560 70119fe5
	mov      r4, r0                   ; 020EC564 0040a0e1
	ldr      r0, [r1, #4]             ; 020EC568 040091e5
	ldr      r1, [r1]                 ; 020EC56C 001091e5
	str      r0, [sp, #4]             ; 020EC570 04008de5
	str      r1, [sp]                 ; 020EC574 00108de5
	ldr      r1, [r4, #0x30]          ; 020EC578 301094e5
	ldr      r5, [pc, #0x158]         ; 020EC57C 58519fe5
	add      r0, sp, #0               ; 020EC580 00008de2
	cmp      r1, r5                   ; 020EC584 050051e1
	bgt      .loc_020EC5B4            ; 020EC588 090000ca
	bge      .loc_020EC654            ; 020EC58C 300000aa
	cmp      r1, #0                   ; 020EC590 000051e3
	bgt      .loc_020EC5A4            ; 020EC594 020000ca
	beq      .loc_020EC5DC            ; 020EC598 0f00000a
	add      sp, sp, #8               ; 020EC59C 08d08de2
	pop      {r3, r4, r5, pc}         ; 020EC5A0 3880bde8
.loc_020EC5A4:
	cmp      r1, #0x3e8               ; 020EC5A4 fa0f51e3
	beq      .loc_020EC620            ; 020EC5A8 1c00000a
	add      sp, sp, #8               ; 020EC5AC 08d08de2
	pop      {r3, r4, r5, pc}         ; 020EC5B0 3880bde8
.loc_020EC5B4:
	cmp      r1, #0x4b0               ; 020EC5B4 4b0e51e3
	bgt      .loc_020EC5C8            ; 020EC5B8 020000ca
	beq      .loc_020EC67C            ; 020EC5BC 2e00000a
	add      sp, sp, #8               ; 020EC5C0 08d08de2
	pop      {r3, r4, r5, pc}         ; 020EC5C4 3880bde8
.loc_020EC5C8:
	ldr      r0, [pc, #0x110]         ; 020EC5C8 10019fe5
	cmp      r1, r0                   ; 020EC5CC 000051e1
	beq      .loc_020EC6A0            ; 020EC5D0 3200000a
	add      sp, sp, #8               ; 020EC5D4 08d08de2
	pop      {r3, r4, r5, pc}         ; 020EC5D8 3880bde8
.loc_020EC5DC:
	mov      r5, #0                   ; 020EC5DC 0050a0e3
	mov      r1, r0                   ; 020EC5E0 0010a0e1
	str      r5, [r4, #0x28]          ; 020EC5E4 285084e5
	bl       Sub_020F0C98             ; 020EC5E8 aa1100eb
	ldr      r0, [r4, #0x20]          ; 020EC5EC 200094e5
	ldr      r1, [r4, #0x24]          ; 020EC5F0 241094e5
	ldr      r2, [r4, #0x2c]          ; 020EC5F4 2c2094e5
	bl       Sub_020F20A8             ; 020EC5F8 aa1600eb
	mov      r0, #3                   ; 020EC5FC 0300a0e3
	mov      r1, r5                   ; 020EC600 0510a0e1
	mov      r2, r5                   ; 020EC604 0520a0e1
	sub      r3, r0, #4               ; 020EC608 043040e2
	bl       ScreenEffectStart        ; 020EC60C 7634feeb
	mov      r0, #0x3e8               ; 020EC610 fa0fa0e3
	add      sp, sp, #8               ; 020EC614 08d08de2
	str      r0, [r4, #0x30]          ; 020EC618 300084e5
	pop      {r3, r4, r5, pc}         ; 020EC61C 3880bde8
.loc_020EC620:
	bl       Sub_020F21C0             ; 020EC620 e61600eb
	cmp      r0, #0                   ; 020EC624 000050e3
	addeq    sp, sp, #8               ; 020EC628 08d08d02
	str      r0, [r4, #0x2c]          ; 020EC62C 2c0084e5
	popeq    {r3, r4, r5, pc}         ; 020EC630 3880bd08
	mov      r2, #0                   ; 020EC634 0020a0e3
	sub      r3, r2, #1               ; 020EC638 013042e2
	mov      r0, #3                   ; 020EC63C 0300a0e3
	mov      r1, #1                   ; 020EC640 0110a0e3
	bl       ScreenEffectStart        ; 020EC644 6834feeb
	add      sp, sp, #8               ; 020EC648 08d08de2
	str      r5, [r4, #0x30]          ; 020EC64C 305084e5
	pop      {r3, r4, r5, pc}         ; 020EC650 3880bde8
.loc_020EC654:
	mov      r0, #3                   ; 020EC654 0300a0e3
	bl       ScreenEffectIsIdle       ; 020EC658 b034feeb
	cmp      r0, #0                   ; 020EC65C 000050e3
	addeq    sp, sp, #8               ; 020EC660 08d08d02
	popeq    {r3, r4, r5, pc}         ; 020EC664 3880bd08
	bl       Sub_020F21D8             ; 020EC668 da1600eb
	mov      r0, #0x4b0               ; 020EC66C 4b0ea0e3
	add      sp, sp, #8               ; 020EC670 08d08de2
	str      r0, [r4, #0x30]          ; 020EC674 300084e5
	pop      {r3, r4, r5, pc}         ; 020EC678 3880bde8
.loc_020EC67C:
	bl       Sub_020F21F8             ; 020EC67C dd1600eb
	cmp      r0, #0                   ; 020EC680 000050e3
	addeq    sp, sp, #8               ; 020EC684 08d08d02
	popeq    {r3, r4, r5, pc}         ; 020EC688 3880bd08
	bl       Sub_020F0D50             ; 020EC68C af1100eb
	ldr      r0, [pc, #0x48]          ; 020EC690 48009fe5
	add      sp, sp, #8               ; 020EC694 08d08de2
	str      r0, [r4, #0x30]          ; 020EC698 300084e5
	pop      {r3, r4, r5, pc}         ; 020EC69C 3880bde8
.loc_020EC6A0:
	ldr      r0, [r4, #0x2c]          ; 020EC6A0 2c0094e5
	str      r0, [r4, #0x28]          ; 020EC6A4 280084e5
	ldr      r0, [r4, #0x1c]          ; 020EC6A8 1c0094e5
	tst      r0, #1                   ; 020EC6AC 010010e3
	addeq    sp, sp, #8               ; 020EC6B0 08d08d02
	popeq    {r3, r4, r5, pc}         ; 020EC6B4 3880bd08
	tst      r0, #4                   ; 020EC6B8 040010e3
	beq      .loc_020EC6C8            ; 020EC6BC 0100000a
	ldr      r0, [r4, #0x20]          ; 020EC6C0 200094e5
	bl       MsgFreeSlot              ; 020EC6C4 53e4feeb
.loc_020EC6C8:
	mov      r0, r4                   ; 020EC6C8 0400a0e1
	bl       TaskDelete               ; 020EC6CC 9132feeb
	add      sp, sp, #8               ; 020EC6D0 08d08de2
	pop      {r3, r4, r5, pc}         ; 020EC6D4 3880bde8
	.word    0x02144A24          ; 020EC6D8
	.word    0x0000044C          ; 020EC6DC
	.word    0x00002328          ; 020EC6E0


Display_020EC6E4::
; General logic (not yet identified)
; arm at 0x020EC6E4, 0x1C bytes, class: display
; calls: Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC6E4 08402de9
	bl       Display_02083B54         ; 020EC6E8 195dfeeb
	ldr      r0, [pc, #8]             ; 020EC6EC 08009fe5
	mov      r1, #0                   ; 020EC6F0 0010a0e3
	str      r1, [r0]                 ; 020EC6F4 001080e5
	pop      {r3, pc}                 ; 020EC6F8 0880bde8
	.word    0x0223B540          ; 020EC6FC


LabStart::
; General logic (not yet identified)
; arm at 0x020EC700, 0x44 bytes
; calls: CacheMpu_02079040, LabSub_020EC808
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020EC700 10402de9
	ldr      r4, [pc, #0x2c]          ; 020EC704 2c409fe5
	ldr      r0, [r4]                 ; 020EC708 000094e5
	cmp      r0, #0                   ; 020EC70C 000050e3
	movne    r0, #0                   ; 020EC710 0000a013
	popne    {r4, pc}                 ; 020EC714 1080bd18
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 020EC718 1c009fe5
	; func pointer
	ldr      r1, [pc, #0x1c]          ; 020EC71C 1c109fe5
	mov      r2, #0x200               ; 020EC720 022ca0e3
	bl       CacheMpu_02079040        ; 020EC724 4532feeb
	ldr      r1, [r0, #0x14]          ; 020EC728 141090e5
	str      r1, [r4]                 ; 020EC72C 001084e5
	bl       LabSub_020EC808          ; 020EC730 340000eb
	pop      {r4, pc}                 ; 020EC734 1080bde8
	.word    0x0223B544          ; 020EC738
	; func pointer -> Sub_020EC7D4
	.word    0x020EC7D4          ; 020EC73C
	; func pointer -> Sub_020EC7E4
	.word    0x020EC7E4          ; 020EC740


LabIsClosed::
; Leaf function (calls nothing)
; arm at 0x020EC744, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EC744 10009fe5
	ldr      r0, [r0]                 ; 020EC748 000090e5
	cmp      r0, #0                   ; 020EC74C 000050e3
	moveq    r0, #1                   ; 020EC750 0100a003
	movne    r0, #0                   ; 020EC754 0000a013
	bx       lr                       ; 020EC758 1eff2fe1
	.word    0x0223B544          ; 020EC75C


Sub_020EC760::
; General logic (not yet identified)
; arm at 0x020EC760, 0x68 bytes
; calls: SoundFreeLoaded, SoundMark, SoundLoadMarked
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC760 08402de9
	bl       SoundFreeLoaded          ; 020EC764 e97dfeeb
	mov      r0, #0xfe                ; 020EC768 fe00a0e3
	bl       SoundMark                ; 020EC76C c57dfeeb
	mov      r0, #0xfc                ; 020EC770 fc00a0e3
	bl       SoundMark                ; 020EC774 c37dfeeb
	mov      r0, #0xfd                ; 020EC778 fd00a0e3
	bl       SoundMark                ; 020EC77C c17dfeeb
	mov      r0, #0xeb                ; 020EC780 eb00a0e3
	bl       SoundMark                ; 020EC784 bf7dfeeb
	mov      r0, #0xec                ; 020EC788 ec00a0e3
	bl       SoundMark                ; 020EC78C bd7dfeeb
	mov      r0, #0xed                ; 020EC790 ed00a0e3
	bl       SoundMark                ; 020EC794 bb7dfeeb
	mov      r0, #0xee                ; 020EC798 ee00a0e3
	bl       SoundMark                ; 020EC79C b97dfeeb
	mov      r0, #0xef                ; 020EC7A0 ef00a0e3
	bl       SoundMark                ; 020EC7A4 b77dfeeb
	mov      r0, #0xff                ; 020EC7A8 ff00a0e3
	bl       SoundMark                ; 020EC7AC b57dfeeb
	mov      r0, #0x7f                ; 020EC7B0 7f00a0e3
	bl       SoundMark                ; 020EC7B4 b37dfeeb
	mov      r0, #0xf8                ; 020EC7B8 f800a0e3
	bl       SoundMark                ; 020EC7BC b17dfeeb
	bl       SoundLoadMarked          ; 020EC7C0 bb7dfeeb
	pop      {r3, pc}                 ; 020EC7C4 0880bde8


Thunk_020EC7C8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020EC7C8, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020EC7C8 00c09fe5
	bx       ip                       ; 020EC7CC 1cff2fe1
	; func pointer -> SoundFreeLoaded
	.word    0x0208BF10          ; 020EC7D0


Sub_020EC7D4::
; General logic (not yet identified)
; arm at 0x020EC7D4, 0x10 bytes
; calls: TaskGetCurrent, Sub_020EC86C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC7D4 08402de9
	bl       TaskGetCurrent           ; 020EC7D8 5832feeb
	bl       Sub_020EC86C             ; 020EC7DC 220000eb
	pop      {r3, pc}                 ; 020EC7E0 0880bde8


Sub_020EC7E4::
; General logic (not yet identified)
; arm at 0x020EC7E4, 0x24 bytes
; calls: TaskGetCurrent, Sub_020EC854, Thunk_020DFEA0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC7E4 08402de9
	bl       TaskGetCurrent           ; 020EC7E8 5432feeb
	bl       Sub_020EC854             ; 020EC7EC 180000eb
	bl       Thunk_020DFEA0           ; 020EC7F0 aacdffeb
	ldr      r0, [pc, #8]             ; 020EC7F4 08009fe5
	mov      r1, #0                   ; 020EC7F8 0010a0e3
	str      r1, [r0]                 ; 020EC7FC 001080e5
	pop      {r3, pc}                 ; 020EC800 0880bde8
	.word    0x0223B544          ; 020EC804


LabSub_020EC808::
; General logic (not yet identified)
; arm at 0x020EC808, 0x4C bytes, class: format
; calls: MsgAllocSlot, MsgLoadPack, Sub_020EC760
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020EC808 70402de9
	mov      r6, r0                   ; 020EC80C 0060a0e1
	mov      r5, #0                   ; 020EC810 0050a0e3
	mov      r0, #2                   ; 020EC814 0200a0e3
	str      r5, [r6, #0x20]          ; 020EC818 205086e5
	str      r5, [r6, #0x24]          ; 020EC81C 245086e5
	str      r5, [r6, #0x28]          ; 020EC820 285086e5
	str      r0, [r6, #0x2c]          ; 020EC824 2c0086e5
	bl       MsgAllocSlot             ; 020EC828 66e4feeb
	mov      r4, #1                   ; 020EC82C 0140a0e3
	mov      r1, r4                   ; 020EC830 0410a0e1
	mov      r3, r5                   ; 020EC834 0530a0e1
	mov      r2, #8                   ; 020EC838 0820a0e3
	str      r0, [r6, #0x1c]          ; 020EC83C 1c0086e5
	bl       MsgLoadPack              ; 020EC840 84e3feeb
	str      r5, [r6, #0x24]          ; 020EC844 245086e5
	bl       Sub_020EC760             ; 020EC848 c4ffffeb
	mov      r0, r4                   ; 020EC84C 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020EC850 7080bde8


Sub_020EC854::
; General logic (not yet identified)
; arm at 0x020EC854, 0x18 bytes
; calls: MsgFreeSlot, Thunk_020EC7C8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC854 08402de9
	ldr      r0, [r0, #0x1c]          ; 020EC858 1c0090e5
	bl       MsgFreeSlot              ; 020EC85C ede3feeb
	bl       Thunk_020EC7C8           ; 020EC860 d8ffffeb
	mov      r0, #1                   ; 020EC864 0100a0e3
	pop      {r3, pc}                 ; 020EC868 0880bde8


Sub_020EC86C::
; General logic (not yet identified)
; arm at 0x020EC86C, 0x58 bytes
; calls: TaskDelete
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020EC86C 10402de9
	mov      r4, r0                   ; 020EC870 0040a0e1
	ldr      r2, [r4, #0x20]          ; 020EC874 202094e5
	cmn      r2, #1                   ; 020EC878 010072e3
	moveq    r0, #1                   ; 020EC87C 0100a003
	popeq    {r4, pc}                 ; 020EC880 1080bd08
	; ptr 0x0215AFB8
	ldr      r1, [pc, #0x34]          ; 020EC884 34109fe5
	add      r0, r4, #0x24            ; 020EC888 240084e2
	ldr      r1, [r1, r2, lsl #2]     ; 020EC88C 021191e7
	blx      r1                       ; 020EC890 31ff2fe1
	ldr      r1, [r4, #0x20]          ; 020EC894 201094e5
	cmp      r1, r0                   ; 020EC898 000051e1
	movne    r1, #0                   ; 020EC89C 0010a013
	strne    r0, [r4, #0x20]          ; 020EC8A0 20008415
	strne    r1, [r4, #0x28]          ; 020EC8A4 28108415
	cmn      r0, #1                   ; 020EC8A8 010070e3
	bne      .loc_020EC8B8            ; 020EC8AC 0100001a
	mov      r0, r4                   ; 020EC8B0 0400a0e1
	bl       TaskDelete               ; 020EC8B4 1732feeb
.loc_020EC8B8:
	mov      r0, #1                   ; 020EC8B8 0100a0e3
	pop      {r4, pc}                 ; 020EC8BC 1080bde8
	.word    0x0215AFB8          ; 020EC8C0


Sub_020EC8C4::
; General logic (not yet identified)
; arm at 0x020EC8C4, 0x14 bytes
; calls: MusicPlay
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EC8C4 08402de9
	mov      r0, #0                   ; 020EC8C8 0000a0e3
	bl       MusicPlay                ; 020EC8CC c37dfeeb
	mov      r0, #1                   ; 020EC8D0 0100a0e3
	pop      {r3, pc}                 ; 020EC8D4 0880bde8


Sub_020EC8D8::
; Contains a loop
; arm at 0x020EC8D8, 0xCC bytes
; calls: Sub_020EC444, Sub_020EC4FC, Sub_020EC514, Sub_020EC538
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020EC8D8 10402de9
	mov      r4, r0                   ; 020EC8DC 0040a0e1
	ldr      r0, [r4, #4]             ; 020EC8E0 040094e5
	cmp      r0, #0                   ; 020EC8E4 000050e3
	beq      .loc_020EC900            ; 020EC8E8 0400000a
	cmp      r0, #0x64                ; 020EC8EC 640050e3
	beq      .loc_020EC918            ; 020EC8F0 0800000a
	cmp      r0, #0xc8                ; 020EC8F4 c80050e3
	beq      .loc_020EC934            ; 020EC8F8 0d00000a
	b        .loc_020EC99C            ; 020EC8FC 260000ea
.loc_020EC900:
	ldr      r0, [r4]                 ; 020EC900 000094e5
	ldr      r1, [r4, #8]             ; 020EC904 081094e5
	bl       Sub_020EC444             ; 020EC908 cdfeffeb
	mov      r0, #0x64                ; 020EC90C 6400a0e3
.loc_020EC910:
	str      r0, [r4, #4]             ; 020EC910 040084e5
	b        .loc_020EC99C            ; 020EC914 200000ea
.loc_020EC918:
	bl       Sub_020EC4FC             ; 020EC918 f7feffeb
	str      r0, [r4, #8]             ; 020EC91C 080084e5
	cmp      r0, #0                   ; 020EC920 000050e3
	beq      .loc_020EC99C            ; 020EC924 1c00000a
	bl       Sub_020EC514             ; 020EC928 f9feffeb
	mov      r0, #0xc8                ; 020EC92C c800a0e3
	b        .loc_020EC910            ; 020EC930 f6ffffea
.loc_020EC934:
	bl       Sub_020EC538             ; 020EC934 fffeffeb
	cmp      r0, #0                   ; 020EC938 000050e3
	beq      .loc_020EC99C            ; 020EC93C 1600000a
	ldr      r0, [r4, #8]             ; 020EC940 080094e5
	cmp      r0, #1                   ; 020EC944 010050e3
	moveq    r0, #8                   ; 020EC948 0800a003
	popeq    {r4, pc}                 ; 020EC94C 1080bd08
	cmp      r0, #5                   ; 020EC950 050050e3
	moveq    r0, #2                   ; 020EC954 0200a003
	popeq    {r4, pc}                 ; 020EC958 1080bd08
	cmp      r0, #6                   ; 020EC95C 060050e3
	moveq    r0, #3                   ; 020EC960 0300a003
	popeq    {r4, pc}                 ; 020EC964 1080bd08
	cmp      r0, #2                   ; 020EC968 020050e3
	moveq    r0, #4                   ; 020EC96C 0400a003
	popeq    {r4, pc}                 ; 020EC970 1080bd08
	cmp      r0, #4                   ; 020EC974 040050e3
	moveq    r0, #5                   ; 020EC978 0500a003
	popeq    {r4, pc}                 ; 020EC97C 1080bd08
	cmp      r0, #3                   ; 020EC980 030050e3
	moveq    r0, #6                   ; 020EC984 0600a003
	popeq    {r4, pc}                 ; 020EC988 1080bd08
	cmp      r0, #7                   ; 020EC98C 070050e3
	moveq    r0, #7                   ; 020EC990 0700a003
	movne    r0, #8                   ; 020EC994 0800a013
	pop      {r4, pc}                 ; 020EC998 1080bde8
.loc_020EC99C:
	mov      r0, #1                   ; 020EC99C 0100a0e3
	pop      {r4, pc}                 ; 020EC9A0 1080bde8


Sub_020EC9A4::
; Contains a loop
; arm at 0x020EC9A4, 0x6C bytes
; calls: Sub_020EBEF8, Sub_020EBFA8, Sub_020EBFC0, Sub_020EBFE4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020EC9A4 10402de9
	mov      r4, r0                   ; 020EC9A8 0040a0e1
	ldr      r0, [r4, #4]             ; 020EC9AC 040094e5
	cmp      r0, #0                   ; 020EC9B0 000050e3
	beq      .loc_020EC9CC            ; 020EC9B4 0400000a
	cmp      r0, #0x64                ; 020EC9B8 640050e3
	beq      .loc_020EC9DC            ; 020EC9BC 0600000a
	cmp      r0, #0xc8                ; 020EC9C0 c80050e3
	beq      .loc_020EC9F8            ; 020EC9C4 0b00000a
	b        .loc_020ECA08            ; 020EC9C8 0e0000ea
.loc_020EC9CC:
	bl       Sub_020EBEF8             ; 020EC9CC 49fdffeb
	mov      r0, #0x64                ; 020EC9D0 6400a0e3
.loc_020EC9D4:
	str      r0, [r4, #4]             ; 020EC9D4 040084e5
	b        .loc_020ECA08            ; 020EC9D8 0a0000ea
.loc_020EC9DC:
	bl       Sub_020EBFA8             ; 020EC9DC 71fdffeb
	str      r0, [r4, #0xc]           ; 020EC9E0 0c0084e5
	cmp      r0, #0                   ; 020EC9E4 000050e3
	beq      .loc_020ECA08            ; 020EC9E8 0600000a
	bl       Sub_020EBFC0             ; 020EC9EC 73fdffeb
	mov      r0, #0xc8                ; 020EC9F0 c800a0e3
	b        .loc_020EC9D4            ; 020EC9F4 f6ffffea
.loc_020EC9F8:
	bl       Sub_020EBFE4             ; 020EC9F8 79fdffeb
	cmp      r0, #0                   ; 020EC9FC 000050e3
	movne    r0, #1                   ; 020ECA00 0100a013
	popne    {r4, pc}                 ; 020ECA04 1080bd18
.loc_020ECA08:
	mov      r0, #2                   ; 020ECA08 0200a0e3
	pop      {r4, pc}                 ; 020ECA0C 1080bde8


Sub_020ECA10::
; Contains a loop
; arm at 0x020ECA10, 0x74 bytes
; calls: Sub_020F3220, Sub_020F32F4, Sub_020F330C, Sub_020F3330
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020ECA10 10402de9
	mov      r4, r0                   ; 020ECA14 0040a0e1
	ldr      r0, [r4, #4]             ; 020ECA18 040094e5
	cmp      r0, #0                   ; 020ECA1C 000050e3
	beq      .loc_020ECA38            ; 020ECA20 0400000a
	cmp      r0, #0x64                ; 020ECA24 640050e3
	beq      .loc_020ECA50            ; 020ECA28 0800000a
	cmp      r0, #0xc8                ; 020ECA2C c80050e3
	beq      .loc_020ECA6C            ; 020ECA30 0d00000a
	b        .loc_020ECA7C            ; 020ECA34 100000ea
.loc_020ECA38:
	mov      r0, #0                   ; 020ECA38 0000a0e3
	mov      r1, r0                   ; 020ECA3C 0010a0e1
	bl       Sub_020F3220             ; 020ECA40 f61900eb
	mov      r0, #0x64                ; 020ECA44 6400a0e3
.loc_020ECA48:
	str      r0, [r4, #4]             ; 020ECA48 040084e5
	b        .loc_020ECA7C            ; 020ECA4C 0a0000ea
.loc_020ECA50:
	bl       Sub_020F32F4             ; 020ECA50 271a00eb
	str      r0, [r4, #0xc]           ; 020ECA54 0c0084e5
	cmp      r0, #0                   ; 020ECA58 000050e3
	beq      .loc_020ECA7C            ; 020ECA5C 0600000a
	bl       Sub_020F330C             ; 020ECA60 291a00eb
	mov      r0, #0xc8                ; 020ECA64 c800a0e3
	b        .loc_020ECA48            ; 020ECA68 f6ffffea
.loc_020ECA6C:
	bl       Sub_020F3330             ; 020ECA6C 2f1a00eb
	cmp      r0, #0                   ; 020ECA70 000050e3
	movne    r0, #1                   ; 020ECA74 0100a013
	popne    {r4, pc}                 ; 020ECA78 1080bd18
.loc_020ECA7C:
	mov      r0, #3                   ; 020ECA7C 0300a0e3
	pop      {r4, pc}                 ; 020ECA80 1080bde8


Sub_020ECA84::
; Contains a loop
; arm at 0x020ECA84, 0x6C bytes
; calls: Sub_020F0224, Sub_020F02DC, Sub_020F02F4, Sub_020F0318
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020ECA84 10402de9
	mov      r4, r0                   ; 020ECA88 0040a0e1
	ldr      r0, [r4, #4]             ; 020ECA8C 040094e5
	cmp      r0, #0                   ; 020ECA90 000050e3
	beq      .loc_020ECAAC            ; 020ECA94 0400000a
	cmp      r0, #0x64                ; 020ECA98 640050e3
	beq      .loc_020ECABC            ; 020ECA9C 0600000a
	cmp      r0, #0xc8                ; 020ECAA0 c80050e3
	beq      .loc_020ECAD8            ; 020ECAA4 0b00000a
	b        .loc_020ECAE8            ; 020ECAA8 0e0000ea
.loc_020ECAAC:
	bl       Sub_020F0224             ; 020ECAAC dc0d00eb
	mov      r0, #0x64                ; 020ECAB0 6400a0e3
.loc_020ECAB4:
	str      r0, [r4, #4]             ; 020ECAB4 040084e5
	b        .loc_020ECAE8            ; 020ECAB8 0a0000ea
.loc_020ECABC:
	bl       Sub_020F02DC             ; 020ECABC 060e00eb
	str      r0, [r4, #0xc]           ; 020ECAC0 0c0084e5
	cmp      r0, #0                   ; 020ECAC4 000050e3
	beq      .loc_020ECAE8            ; 020ECAC8 0600000a
	bl       Sub_020F02F4             ; 020ECACC 080e00eb
	mov      r0, #0xc8                ; 020ECAD0 c800a0e3
	b        .loc_020ECAB4            ; 020ECAD4 f6ffffea
.loc_020ECAD8:
	bl       Sub_020F0318             ; 020ECAD8 0e0e00eb
	cmp      r0, #0                   ; 020ECADC 000050e3
	movne    r0, #1                   ; 020ECAE0 0100a013
	popne    {r4, pc}                 ; 020ECAE4 1080bd18
.loc_020ECAE8:
	mov      r0, #4                   ; 020ECAE8 0400a0e3
	pop      {r4, pc}                 ; 020ECAEC 1080bde8


Sub_020ECAF0::
; Contains a loop
; arm at 0x020ECAF0, 0x6C bytes
; calls: Sub_020F067C, Sub_020F072C, Sub_020F0744, Sub_020F0768
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020ECAF0 10402de9
	mov      r4, r0                   ; 020ECAF4 0040a0e1
	ldr      r0, [r4, #4]             ; 020ECAF8 040094e5
	cmp      r0, #0                   ; 020ECAFC 000050e3
	beq      .loc_020ECB18            ; 020ECB00 0400000a
	cmp      r0, #0x64                ; 020ECB04 640050e3
	beq      .loc_020ECB28            ; 020ECB08 0600000a
	cmp      r0, #0xc8                ; 020ECB0C c80050e3
	beq      .loc_020ECB44            ; 020ECB10 0b00000a
	b        .loc_020ECB54            ; 020ECB14 0e0000ea
.loc_020ECB18:
	bl       Sub_020F067C             ; 020ECB18 d70e00eb
	mov      r0, #0x64                ; 020ECB1C 6400a0e3
.loc_020ECB20:
	str      r0, [r4, #4]             ; 020ECB20 040084e5
	b        .loc_020ECB54            ; 020ECB24 0a0000ea
.loc_020ECB28:
	bl       Sub_020F072C             ; 020ECB28 ff0e00eb
	str      r0, [r4, #0xc]           ; 020ECB2C 0c0084e5
	cmp      r0, #0                   ; 020ECB30 000050e3
	beq      .loc_020ECB54            ; 020ECB34 0600000a
	bl       Sub_020F0744             ; 020ECB38 010f00eb
	mov      r0, #0xc8                ; 020ECB3C c800a0e3
	b        .loc_020ECB20            ; 020ECB40 f6ffffea
.loc_020ECB44:
	bl       Sub_020F0768             ; 020ECB44 070f00eb
	cmp      r0, #0                   ; 020ECB48 000050e3
	movne    r0, #1                   ; 020ECB4C 0100a013
	popne    {r4, pc}                 ; 020ECB50 1080bd18
.loc_020ECB54:
	mov      r0, #5                   ; 020ECB54 0500a0e3
	pop      {r4, pc}                 ; 020ECB58 1080bde8


Sub_020ECB5C::
; Contains a loop
; arm at 0x020ECB5C, 0x6C bytes
; calls: Sub_020EFBD8, Sub_020EFC80, Sub_020EFC98, Sub_020EFCBC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020ECB5C 10402de9
	mov      r4, r0                   ; 020ECB60 0040a0e1
	ldr      r0, [r4, #4]             ; 020ECB64 040094e5
	cmp      r0, #0                   ; 020ECB68 000050e3
	beq      .loc_020ECB84            ; 020ECB6C 0400000a
	cmp      r0, #0x64                ; 020ECB70 640050e3
	beq      .loc_020ECB94            ; 020ECB74 0600000a
	cmp      r0, #0xc8                ; 020ECB78 c80050e3
	beq      .loc_020ECBB0            ; 020ECB7C 0b00000a
	b        .loc_020ECBC0            ; 020ECB80 0e0000ea
.loc_020ECB84:
	bl       Sub_020EFBD8             ; 020ECB84 130c00eb
	mov      r0, #0x64                ; 020ECB88 6400a0e3
.loc_020ECB8C:
	str      r0, [r4, #4]             ; 020ECB8C 040084e5
	b        .loc_020ECBC0            ; 020ECB90 0a0000ea
.loc_020ECB94:
	bl       Sub_020EFC80             ; 020ECB94 390c00eb
	str      r0, [r4, #0xc]           ; 020ECB98 0c0084e5
	cmp      r0, #0                   ; 020ECB9C 000050e3
	beq      .loc_020ECBC0            ; 020ECBA0 0600000a
	bl       Sub_020EFC98             ; 020ECBA4 3b0c00eb
	mov      r0, #0xc8                ; 020ECBA8 c800a0e3
	b        .loc_020ECB8C            ; 020ECBAC f6ffffea
.loc_020ECBB0:
	bl       Sub_020EFCBC             ; 020ECBB0 410c00eb
	cmp      r0, #0                   ; 020ECBB4 000050e3
	movne    r0, #1                   ; 020ECBB8 0100a013
	popne    {r4, pc}                 ; 020ECBBC 1080bd18
.loc_020ECBC0:
	mov      r0, #6                   ; 020ECBC0 0600a0e3
	pop      {r4, pc}                 ; 020ECBC4 1080bde8


Sub_020ECBC8::
; Contains a loop
; arm at 0x020ECBC8, 0x6C bytes
; calls: Sub_020EF670, Sub_020EF718, Sub_020EF730, Sub_020EF754
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020ECBC8 10402de9
	mov      r4, r0                   ; 020ECBCC 0040a0e1
	ldr      r0, [r4, #4]             ; 020ECBD0 040094e5
	cmp      r0, #0                   ; 020ECBD4 000050e3
	beq      .loc_020ECBF0            ; 020ECBD8 0400000a
	cmp      r0, #0x64                ; 020ECBDC 640050e3
	beq      .loc_020ECC00            ; 020ECBE0 0600000a
	cmp      r0, #0xc8                ; 020ECBE4 c80050e3
	beq      .loc_020ECC1C            ; 020ECBE8 0b00000a
	b        .loc_020ECC2C            ; 020ECBEC 0e0000ea
.loc_020ECBF0:
	bl       Sub_020EF670             ; 020ECBF0 9e0a00eb
	mov      r0, #0x64                ; 020ECBF4 6400a0e3
.loc_020ECBF8:
	str      r0, [r4, #4]             ; 020ECBF8 040084e5
	b        .loc_020ECC2C            ; 020ECBFC 0a0000ea
.loc_020ECC00:
	bl       Sub_020EF718             ; 020ECC00 c40a00eb
	str      r0, [r4, #0xc]           ; 020ECC04 0c0084e5
	cmp      r0, #0                   ; 020ECC08 000050e3
	beq      .loc_020ECC2C            ; 020ECC0C 0600000a
	bl       Sub_020EF730             ; 020ECC10 c60a00eb
	mov      r0, #0xc8                ; 020ECC14 c800a0e3
	b        .loc_020ECBF8            ; 020ECC18 f6ffffea
.loc_020ECC1C:
	bl       Sub_020EF754             ; 020ECC1C cc0a00eb
	cmp      r0, #0                   ; 020ECC20 000050e3
	movne    r0, #1                   ; 020ECC24 0100a013
	popne    {r4, pc}                 ; 020ECC28 1080bd18
.loc_020ECC2C:
	mov      r0, #7                   ; 020ECC2C 0700a0e3
	pop      {r4, pc}                 ; 020ECC30 1080bde8


Sub_020ECC34::
; General logic (not yet identified)
; arm at 0x020ECC34, 0x10 bytes
; calls: Sub_0208C0BC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020ECC34 08402de9
	bl       Sub_0208C0BC             ; 020ECC38 1f7dfeeb
	mvn      r0, #0                   ; 020ECC3C 0000e0e3
	pop      {r3, pc}                 ; 020ECC40 0880bde8


Sub_020ECC44::
; Uses multiply instructions
; arm at 0x020ECC44, 0x1F0 bytes
; calls: ResourceRefAcquire, HeapAlloc, AllocCountInc, Thunk_02088138, Sub_02087A48, Sub_02088154, Sub_020881FC, Thunk_02088E5C
; called from 10 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020ECC44 f04f2de9
	sub      sp, sp, #0x44            ; 020ECC48 44d04de2
	ldr      r5, [sp, #0x70]          ; 020ECC4C 70509de5
	mov      r8, r0                   ; 020ECC50 0080a0e1
	cmp      r5, #4                   ; 020ECC54 040055e3
	mov      r7, r1                   ; 020ECC58 0170a0e1
	str      r2, [sp, #0xc]           ; 020ECC5C 0c208de5
	mov      r6, r3                   ; 020ECC60 0360a0e1
	movgt    r5, #4                   ; 020ECC64 0450a0c3
	bgt      .loc_020ECC74            ; 020ECC68 010000ca
	cmp      r5, #0                   ; 020ECC6C 000055e3
	movlt    r5, #0                   ; 020ECC70 0050a0b3
.loc_020ECC74:
	mov      r0, #0                   ; 020ECC74 0000a0e3
	bl       ResourceRefAcquire       ; 020ECC78 2b70feeb
	ldr      r0, [pc, #0x188]         ; 020ECC7C 88019fe5
	mov      r1, #0x68                ; 020ECC80 6810a0e3
	ldr      r0, [r0]                 ; 020ECC84 000090e5
	mov      r2, #4                   ; 020ECC88 0420a0e3
	bl       HeapAlloc                ; 020ECC8C 8eeefceb
	movs     sl, r0                   ; 020ECC90 00a0b0e1
	beq      .loc_020ECC9C            ; 020ECC94 0000000a
	bl       AllocCountInc            ; 020ECC98 1e35feeb
.loc_020ECC9C:
	mov      r0, #0x14                ; 020ECC9C 1400a0e3
	mul      r4, r5, r0               ; 020ECCA0 950004e0
	mov      sb, #0                   ; 020ECCA4 0090a0e3
	; ptr 0x0215AFE2
	ldr      r0, [pc, #0x160]         ; 020ECCA8 60019fe5
	strh     sb, [sl, #0x64]          ; 020ECCAC b496cae1
	ldrsh    r0, [r0, r4]             ; 020ECCB0 f40090e1
	cmp      r0, #0                   ; 020ECCB4 000050e3
	; ptr 0x0215AFE4
	ldrne    r0, [pc, #0x154]         ; 020ECCB8 54019f15
	ldrshne  r0, [r0, r4]             ; 020ECCBC f4009011
	cmpne    r0, #0                   ; 020ECCC0 00005013
	beq      .loc_020ECD24            ; 020ECCC4 1600000a
	; ptr 0x0215AFDC
	ldr      fp, [pc, #0x148]         ; 020ECCC8 48b19fe5
	ldrsh    r1, [sp, #0x68]          ; 020ECCCC f816dde1
	ldrsh    r0, [fp, r4]             ; 020ECCD0 f4009be1
	strh     r6, [sp, #0x10]          ; 020ECCD4 b061cde1
	strh     r1, [sp, #0x12]          ; 020ECCD8 b211cde1
	add      sb, fp, r4               ; 020ECCDC 04908be0
	bl       Thunk_02088138           ; 020ECCE0 146dfeeb
	ldrb     r2, [sp, #0x6c]          ; 020ECCE4 6c20dde5
	add      r1, sb, #2               ; 020ECCE8 021089e2
	add      r0, sp, #0x10            ; 020ECCEC 10008de2
	str      r2, [sp]                 ; 020ECCF0 00208de5
	str      r1, [sp, #4]             ; 020ECCF4 04108de5
	str      r0, [sp, #8]             ; 020ECCF8 08008de5
	ldrsh    r2, [fp, r4]             ; 020ECCFC f4209be1
	ldr      r3, [sp, #0xc]           ; 020ECD00 0c309de5
	mov      r0, r8                   ; 020ECD04 0800a0e1
	mov      r1, r7                   ; 020ECD08 0710a0e1
	bl       Sub_02087A48             ; 020ECD0C 4d6bfeeb
	ldrsh    r0, [fp, r4]             ; 020ECD10 f4009be1
	bl       Sub_02088154             ; 020ECD14 0e6dfeeb
	mov      sb, r0                   ; 020ECD18 0090a0e1
	ldrsh    r0, [fp, r4]             ; 020ECD1C f4009be1
	bl       Sub_020881FC             ; 020ECD20 356dfeeb
.loc_020ECD24:
	ldrh     r1, [sl, #0x64]          ; 020ECD24 b416dae1
	lsl      r0, sb, #0x10            ; 020ECD28 0908a0e1
	ldrb     r3, [sp, #0x6c]          ; 020ECD2C 6c30dde5
	add      r0, r1, r0, lsr #16      ; 020ECD30 200881e0
	strh     r0, [sl, #0x64]          ; 020ECD34 b406cae1
	; ptr 0x0215AFEE
	ldr      r1, [pc, #0xdc]          ; 020ECD38 dc109fe5
	; ptr 0x0215AFEF
	ldr      r0, [pc, #0xdc]          ; 020ECD3C dc009fe5
	ldrb     r2, [r1, r4]             ; 020ECD40 0420d1e7
	ldrb     r0, [r0, r4]             ; 020ECD44 0400d0e7
	add      r1, r3, #3               ; 020ECD48 031083e2
	and      r3, r1, #0xff            ; 020ECD4C ff3001e2
	mov      sb, #0                   ; 020ECD50 0090a0e3
	mov      fp, #8                   ; 020ECD54 08b0a0e3
	str      fp, [sp, #0x20]          ; 020ECD58 20b08de5
	str      r3, [sp, #0x24]          ; 020ECD5C 24308de5
	; ptr 0x0215AFEA
	ldr      fp, [pc, #0xbc]          ; 020ECD60 bcb09fe5
	; ptr 0x0215AFEC
	ldr      r3, [pc, #0xbc]          ; 020ECD64 bc309fe5
	; ptr 0x0215AFE6
	ldr      ip, [pc, #0xbc]          ; 020ECD68 bcc09fe5
	str      r2, [sp, #0x28]          ; 020ECD6C 28208de5
	ldrsh    r2, [ip, r4]             ; 020ECD70 f4209ce1
	str      r8, [sp, #0x14]          ; 020ECD74 14808de5
	str      r7, [sp, #0x18]          ; 020ECD78 18708de5
	str      sb, [sp, #0x1c]          ; 020ECD7C 1c908de5
	str      r0, [sp, #0x2c]          ; 020ECD80 2c008de5
	ldrh     r0, [sl, #0x64]          ; 020ECD84 b406dae1
	ldr      ip, [sp, #0xc]           ; 020ECD88 0cc09de5
	ldrsh    fp, [fp, r4]             ; 020ECD8C f4b09be1
	add      ip, ip, r0               ; 020ECD90 00c08ce0
	ldrsh    r3, [r3, r4]             ; 020ECD94 f43093e1
	; ptr 0x0215AFE8
	ldr      r1, [pc, #0x90]          ; 020ECD98 90109fe5
	add      r2, r6, r2               ; 020ECD9C 022086e0
	ldrsh    r4, [r1, r4]             ; 020ECDA0 f44091e1
	ldrsh    r0, [sp, #0x68]          ; 020ECDA4 f806dde1
	add      r1, sp, #0x14            ; 020ECDA8 14108de2
	str      ip, [sp, #0x30]          ; 020ECDAC 30c08de5
	add      r0, r0, r4               ; 020ECDB0 040080e0
	strh     r0, [sp, #0x3a]          ; 020ECDB4 ba03cde1
	strh     fp, [sp, #0x34]          ; 020ECDB8 b4b3cde1
	strh     r3, [sp, #0x36]          ; 020ECDBC b633cde1
	strh     r2, [sp, #0x38]          ; 020ECDC0 b823cde1
	strh     sb, [sp, #0x3c]          ; 020ECDC4 bc93cde1
	add      r0, sl, #0x14            ; 020ECDC8 14008ae2
	bl       Thunk_02088E5C           ; 020ECDCC 2270feeb
	ldrh     r2, [sl, #0x64]          ; 020ECDD0 b426dae1
	ldrsh    r1, [sp, #0x68]          ; 020ECDD4 f816dde1
	add      r0, r2, r0               ; 020ECDD8 000082e0
	strh     r0, [sl, #0x64]          ; 020ECDDC b406cae1
	str      r8, [sl]                 ; 020ECDE0 00808ae5
	str      r7, [sl, #4]             ; 020ECDE4 04708ae5
	strh     r6, [sl, #0xa]           ; 020ECDE8 ba60cae1
	strh     r1, [sl, #0xc]           ; 020ECDEC bc10cae1
	strh     r5, [sl, #8]             ; 020ECDF0 b850cae1
	strh     sb, [sl, #0xe]           ; 020ECDF4 be90cae1
	strh     sb, [sl, #0x10]          ; 020ECDF8 b091cae1
	mov      r0, sl                   ; 020ECDFC 0a00a0e1
	strh     sb, [sl, #0x12]          ; 020ECE00 b291cae1
	add      sp, sp, #0x44            ; 020ECE04 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020ECE08 f08fbde8
	.word    0x02173614          ; 020ECE0C
	.word    0x0215AFE2          ; 020ECE10
	.word    0x0215AFE4          ; 020ECE14
	.word    0x0215AFDC          ; 020ECE18
	.word    0x0215AFEE          ; 020ECE1C
	.word    0x0215AFEF          ; 020ECE20
	.word    0x0215AFEA          ; 020ECE24
	.word    0x0215AFEC          ; 020ECE28
	.word    0x0215AFE6          ; 020ECE2C
	.word    0x0215AFE8          ; 020ECE30


Sub_020ECE34::
; Uses multiply instructions
; arm at 0x020ECE34, 0xAC bytes
; calls: GfxResourceFree, AllocCountDec, HeapFree, ResourceRefRelease, GfxDrawClipped
; called from 10 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020ECE34 18402de9
	sub      sp, sp, #0xc             ; 020ECE38 0cd04de2
	mov      r4, r0                   ; 020ECE3C 0040a0e1
	add      r0, r4, #0x14            ; 020ECE40 140084e2
	bl       GfxResourceFree          ; 020ECE44 f370feeb
	cmp      r4, #0                   ; 020ECE48 000054e3
	beq      .loc_020ECE54            ; 020ECE4C 0000000a
	bl       AllocCountDec            ; 020ECE50 b634feeb
.loc_020ECE54:
	ldr      r0, [pc, #0x70]          ; 020ECE54 70009fe5
	mov      r1, r4                   ; 020ECE58 0410a0e1
	ldr      r0, [r0]                 ; 020ECE5C 000090e5
	bl       HeapFree                 ; 020ECE60 25eefceb
	mov      r0, #0                   ; 020ECE64 0000a0e3
	bl       ResourceRefRelease       ; 020ECE68 cd6ffeeb
	ldrsh    r2, [r4, #8]             ; 020ECE6C f820d4e1
	mov      r0, #0x14                ; 020ECE70 1400a0e3
	; ptr 0x0215AFE2
	ldr      r1, [pc, #0x54]          ; 020ECE74 54109fe5
	smulbb   ip, r2, r0               ; 020ECE78 82006ce1
	; ptr 0x0215AFE4
	ldr      r0, [pc, #0x50]          ; 020ECE7C 50009fe5
	ldrsh    r1, [r1, ip]             ; 020ECE80 fc1091e1
	ldrsh    r0, [r0, ip]             ; 020ECE84 fc0090e1
	ldrsh    r2, [r4, #0xa]           ; 020ECE88 fa20d4e1
	cmp      r1, #0                   ; 020ECE8C 000051e3
	cmpne    r0, #0                   ; 020ECE90 00005013
	; ptr 0x0215AFEA
	ldreq    r1, [pc, #0x3c]          ; 020ECE94 3c109f05
	; ptr 0x0215AFEC
	ldreq    r0, [pc, #0x3c]          ; 020ECE98 3c009f05
	ldrsh    r3, [r4, #0xc]           ; 020ECE9C fc30d4e1
	ldrsheq  r1, [r1, ip]             ; 020ECEA0 fc109101
	ldrsheq  r0, [r0, ip]             ; 020ECEA4 fc009001
	str      r1, [sp]                 ; 020ECEA8 00108de5
	str      r0, [sp, #4]             ; 020ECEAC 04008de5
	mov      r0, #0                   ; 020ECEB0 0000a0e3
	str      r0, [sp, #8]             ; 020ECEB4 08008de5
	ldm      r4, {r0, r1}             ; 020ECEB8 030094e8
	bl       GfxDrawClipped           ; 020ECEBC 8c41feeb
	mov      r0, #1                   ; 020ECEC0 0100a0e3
	add      sp, sp, #0xc             ; 020ECEC4 0cd08de2
	pop      {r3, r4, pc}             ; 020ECEC8 1880bde8
	.word    0x02173614          ; 020ECECC
	.word    0x0215AFE2          ; 020ECED0
	.word    0x0215AFE4          ; 020ECED4
	.word    0x0215AFEA          ; 020ECED8
	.word    0x0215AFEC          ; 020ECEDC


Sub_020ECEE0::
; General logic (not yet identified)
; arm at 0x020ECEE0, 0x8C bytes
; calls: CanvasClear, CanvasDrawText, CanvasUpload
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ECEE0 38402de9
	sub      sp, sp, #8               ; 020ECEE4 08d04de2
	mov      r5, r0                   ; 020ECEE8 0050a0e1
	add      r0, r5, #0x14            ; 020ECEEC 140085e2
	mov      r4, r1                   ; 020ECEF0 0140a0e1
	bl       CanvasClear              ; 020ECEF4 f570feeb
	ldrh     r0, [r5, #0x12]          ; 020ECEF8 b201d5e1
	mov      r3, #0                   ; 020ECEFC 0030a0e3
	tst      r0, #1                   ; 020ECF00 010010e3
	ldrhne   r0, [r5, #0x24]          ; 020ECF04 b402d511
	ldrheq   r1, [r5, #0x24]          ; 020ECF08 b412d501
	orrne    r0, r0, #2               ; 020ECF0C 02008013
	ldreq    r0, [pc, #0x4c]          ; 020ECF10 4c009f05
	andeq    r0, r1, r0               ; 020ECF14 00000100
	strh     r0, [r5, #0x24]          ; 020ECF18 b402c5e1
	ldrh     r0, [r5, #0x12]          ; 020ECF1C b201d5e1
	tst      r0, #2                   ; 020ECF20 020010e3
	ldrhne   r0, [r5, #0x24]          ; 020ECF24 b402d511
	ldrheq   r1, [r5, #0x24]          ; 020ECF28 b412d501
	orrne    r0, r0, #8               ; 020ECF2C 08008013
	ldreq    r0, [pc, #0x30]          ; 020ECF30 30009f05
	andeq    r0, r1, r0               ; 020ECF34 00000100
	strh     r0, [r5, #0x24]          ; 020ECF38 b402c5e1
	mvn      r0, #0                   ; 020ECF3C 0000e0e3
	stm      sp, {r0, r4}             ; 020ECF40 11008de8
	ldrsh    r1, [r5, #0xe]           ; 020ECF44 fe10d5e1
	ldrsh    r2, [r5, #0x10]          ; 020ECF48 f021d5e1
	add      r0, r5, #0x14            ; 020ECF4C 140085e2
	bl       CanvasDrawText           ; 020ECF50 c970feeb
	add      r0, r5, #0x14            ; 020ECF54 140085e2
	bl       CanvasUpload             ; 020ECF58 d170feeb
	add      sp, sp, #8               ; 020ECF5C 08d08de2
	pop      {r3, r4, r5, pc}         ; 020ECF60 3880bde8
	.word    0x0000FFFD          ; 020ECF64
	.word    0x0000FFF7          ; 020ECF68


Sub_020ECF6C::
; General logic (not yet identified)
; arm at 0x020ECF6C, 0x1C bytes
; calls: CanvasClear, CanvasUpload
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020ECF6C 10402de9
	mov      r4, r0                   ; 020ECF70 0040a0e1
	add      r0, r4, #0x14            ; 020ECF74 140084e2
	bl       CanvasClear              ; 020ECF78 d470feeb
	add      r0, r4, #0x14            ; 020ECF7C 140084e2
	bl       CanvasUpload             ; 020ECF80 c770feeb
	pop      {r4, pc}                 ; 020ECF84 1080bde8


Sub_020ECF88::
; General logic (not yet identified)
; arm at 0x020ECF88, 0x24 bytes
; calls: TaskFindById
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020ECF88 08402de9
	ldr      r0, [pc, #0x14]          ; 020ECF8C 14009fe5
	ldr      r0, [r0]                 ; 020ECF90 000090e5
	cmp      r0, #0                   ; 020ECF94 000050e3
	moveq    r0, #0                   ; 020ECF98 0000a003
	popeq    {r3, pc}                 ; 020ECF9C 0880bd08
	bl       TaskFindById             ; 020ECFA0 6d30feeb
	pop      {r3, pc}                 ; 020ECFA4 0880bde8
	.word    0x0223B548          ; 020ECFA8


CacheMpu_020ECFAC::
; General logic (not yet identified)
; arm at 0x020ECFAC, 0x4C bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020ED120
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ECFAC 38402de9
	ldr      r4, [pc, #0x34]          ; 020ECFB0 34409fe5
	mov      r5, r0                   ; 020ECFB4 0050a0e1
	ldr      r0, [r4]                 ; 020ECFB8 000094e5
	cmp      r0, #0                   ; 020ECFBC 000050e3
	movne    r0, #0                   ; 020ECFC0 0000a013
	popne    {r3, r4, r5, pc}         ; 020ECFC4 3880bd18
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020ECFC8 20009fe5
	; func pointer
	ldr      r1, [pc, #0x20]          ; 020ECFCC 20109fe5
	mov      r2, #0x200               ; 020ECFD0 022ca0e3
	bl       CacheMpu_02079040        ; 020ECFD4 1930feeb
	ldr      r2, [r0, #0x14]          ; 020ECFD8 142090e5
	mov      r1, r5                   ; 020ECFDC 0510a0e1
	str      r2, [r4]                 ; 020ECFE0 002084e5
	bl       Sub_020ED120             ; 020ECFE4 4d0000eb
	pop      {r3, r4, r5, pc}         ; 020ECFE8 3880bde8
	.word    0x0223B548          ; 020ECFEC
	; func pointer -> Sub_020ED0FC
	.word    0x020ED0FC          ; 020ECFF0
	; func pointer -> Sub_020ED10C
	.word    0x020ED10C          ; 020ECFF4


Sub_020ECFF8::
; General logic (not yet identified)
; arm at 0x020ECFF8, 0x18 bytes
; calls: Sub_020ED034
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 020ECFF8 08402de9
	bl       Sub_020ED034             ; 020ECFFC 0c0000eb
	cmp      r0, #0                   ; 020ED000 000050e3
	moveq    r0, #1                   ; 020ED004 0100a003
	movne    r0, #0                   ; 020ED008 0000a013
	pop      {r3, pc}                 ; 020ED00C 0880bde8


Sub_020ED010::
; General logic (not yet identified)
; arm at 0x020ED010, 0x24 bytes
; calls: Sub_020ECF88
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 020ED010 08402de9
	bl       Sub_020ECF88             ; 020ED014 dbffffeb
	cmp      r0, #0                   ; 020ED018 000050e3
	moveq    r0, #0                   ; 020ED01C 0000a003
	ldrne    r1, [r0, #0x34]          ; 020ED020 34109015
	orrne    r1, r1, #0x80000000      ; 020ED024 02118113
	strne    r1, [r0, #0x34]          ; 020ED028 34108015
	movne    r0, #1                   ; 020ED02C 0100a013
	pop      {r3, pc}                 ; 020ED030 0880bde8


Sub_020ED034::
; Leaf function (calls nothing)
; arm at 0x020ED034, 0x1C bytes
; called from 7 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020ED034 10009fe5
	ldr      r0, [r0]                 ; 020ED038 000090e5
	cmp      r0, #0                   ; 020ED03C 000050e3
	moveq    r0, #1                   ; 020ED040 0100a003
	movne    r0, #0                   ; 020ED044 0000a013
	bx       lr                       ; 020ED048 1eff2fe1
	.word    0x0223B548          ; 020ED04C


Sub_020ED050::
; General logic (not yet identified)
; arm at 0x020ED050, 0x44 bytes
; calls: Sub_020ECF88
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020ED050 10402de9
	mov      r4, r0                   ; 020ED054 0040a0e1
	bl       Sub_020ECF88             ; 020ED058 caffffeb
	cmp      r0, #0                   ; 020ED05C 000050e3
	moveq    r0, #0                   ; 020ED060 0000a003
	popeq    {r4, pc}                 ; 020ED064 1080bd08
	ldr      r1, [r0, #0x34]          ; 020ED068 341090e5
	cmp      r4, #0                   ; 020ED06C 000054e3
	bic      r1, r1, #0xa             ; 020ED070 0a10c1e3
	str      r1, [r0, #0x34]          ; 020ED074 341080e5
	mov      r1, r1                   ; 020ED078 0110a0e1
	orrlt    r1, r1, #8               ; 020ED07C 081081b3
	orrge    r1, r1, #2               ; 020ED080 021081a3
	str      r1, [r0, #0x34]          ; 020ED084 341080e5
	str      r4, [r0, #0x38]          ; 020ED088 384080e5
	mov      r0, #1                   ; 020ED08C 0100a0e3
	pop      {r4, pc}                 ; 020ED090 1080bde8


Sub_020ED094::
; General logic (not yet identified)
; arm at 0x020ED094, 0x30 bytes
; calls: DigimonUidValid, Sub_020ED0D4, Sub_020ED050
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 020ED094 10402de9
	movs     r4, r0                   ; 020ED098 0040b0e1
	beq      .loc_020ED0AC            ; 020ED09C 0200000a
	bl       DigimonUidValid          ; 020ED0A0 7803ffeb
	cmp      r0, #0                   ; 020ED0A4 000050e3
	bne      .loc_020ED0B8            ; 020ED0A8 0200001a
.loc_020ED0AC:
	bl       Sub_020ED0D4             ; 020ED0AC 080000eb
	mov      r0, #1                   ; 020ED0B0 0100a0e3
	pop      {r4, pc}                 ; 020ED0B4 1080bde8
.loc_020ED0B8:
	ldrsh    r0, [r4, #0xc]           ; 020ED0B8 fc00d4e1
	bl       Sub_020ED050             ; 020ED0BC e3ffffeb
	pop      {r4, pc}                 ; 020ED0C0 1080bde8


Sub_020ED0C4::
; General logic (not yet identified)
; arm at 0x020ED0C4, 0x10 bytes
; calls: DigimonFindByUid, Sub_020ED094
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020ED0C4 08402de9
	bl       DigimonFindByUid         ; 020ED0C8 7703ffeb
	bl       Sub_020ED094             ; 020ED0CC f0ffffeb
	pop      {r3, pc}                 ; 020ED0D0 0880bde8


Sub_020ED0D4::
; General logic (not yet identified)
; arm at 0x020ED0D4, 0x28 bytes
; calls: Sub_020ECF88
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020ED0D4 08402de9
	bl       Sub_020ECF88             ; 020ED0D8 aaffffeb
	cmp      r0, #0                   ; 020ED0DC 000050e3
	moveq    r0, #0                   ; 020ED0E0 0000a003
	ldrne    r1, [r0, #0x34]          ; 020ED0E4 34109015
	bicne    r1, r1, #0xa             ; 020ED0E8 0a10c113
	orrne    r1, r1, #8               ; 020ED0EC 08108113
	strne    r1, [r0, #0x34]          ; 020ED0F0 34108015
	movne    r0, #1                   ; 020ED0F4 0100a013
	pop      {r3, pc}                 ; 020ED0F8 0880bde8


Sub_020ED0FC::
; General logic (not yet identified)
; arm at 0x020ED0FC, 0x10 bytes
; calls: TaskGetCurrent, Sub_020ED1E0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020ED0FC 08402de9
	bl       TaskGetCurrent           ; 020ED100 0e30feeb
	bl       Sub_020ED1E0             ; 020ED104 350000eb
	pop      {r3, pc}                 ; 020ED108 0880bde8


Sub_020ED10C::
; Leaf function (calls nothing)
; arm at 0x020ED10C, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020ED10C 08009fe5
	mov      r1, #0                   ; 020ED110 0010a0e3
	str      r1, [r0]                 ; 020ED114 001080e5
	bx       lr                       ; 020ED118 1eff2fe1
	.word    0x0223B548          ; 020ED11C


Sub_020ED120::
; General logic (not yet identified)
; arm at 0x020ED120, 0xC0 bytes
; calls: MiCpuFill8, ObjCreate
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020ED120 70402de9
	sub      sp, sp, #0x28            ; 020ED124 28d04de2
	mov      r5, r0                   ; 020ED128 0050a0e1
	mov      r4, #0                   ; 020ED12C 0040a0e3
	mov      ip, r1                   ; 020ED130 01c0a0e1
	str      r4, [r5, #0x34]          ; 020ED134 344085e5
	add      r6, r5, #0x1c            ; 020ED138 1c6085e2
	ldm      ip!, {r0, r1, r2, r3}    ; 020ED13C 0f00bce8
	stm      r6!, {r0, r1, r2, r3}    ; 020ED140 0f00a6e8
	ldm      ip, {r0, r1}             ; 020ED144 03009ce8
	stm      r6, {r0, r1}             ; 020ED148 030086e8
	mov      r6, #8                   ; 020ED14C 0860a0e3
	mov      r1, r4                   ; 020ED150 0410a0e1
	mov      r2, r6                   ; 020ED154 0620a0e1
	add      r0, r5, #0x40            ; 020ED158 400085e2
	bl       MiCpuFill8               ; 020ED15C 896bfceb
	sub      r1, r6, #9               ; 020ED160 091046e2
	ldr      r0, [r5, #0x20]          ; 020ED164 200095e5
	str      r1, [r5, #0x40]          ; 020ED168 401085e5
	str      r1, [r5, #0x44]          ; 020ED16C 441085e5
	tst      r0, #2                   ; 020ED170 020010e3
	bne      .loc_020ED1CC            ; 020ED174 1400001a
	mov      r0, #0x61                ; 020ED178 6100a0e3
	str      r0, [sp, #4]             ; 020ED17C 04008de5
	ldr      r0, [r5, #0x24]          ; 020ED180 240095e5
	mov      r3, #0                   ; 020ED184 0030a0e3
	str      r0, [sp, #8]             ; 020ED188 08008de5
	ldr      r0, [r5, #0x28]          ; 020ED18C 280095e5
	str      r0, [sp, #0xc]           ; 020ED190 0c008de5
	ldrb     r0, [r5, #0x31]          ; 020ED194 3100d5e5
	strb     r0, [sp, #0x1c]          ; 020ED198 1c00cde5
	ldrb     r0, [r5, #0x2f]          ; 020ED19C 2f00d5e5
	strb     r0, [sp, #0x1d]          ; 020ED1A0 1d00cde5
	ldr      r0, [r5, #0x1c]          ; 020ED1A4 1c0095e5
	cmp      r0, #0                   ; 020ED1A8 000050e3
	add      r0, sp, #4               ; 020ED1AC 04008de2
	str      r0, [sp]                 ; 020ED1B0 00008de5
	movne    r4, #1                   ; 020ED1B4 0140a013
	ldrb     r2, [r5, #0x2c]          ; 020ED1B8 2c20d5e5
	mov      r1, r4                   ; 020ED1BC 0410a0e1
	mov      r0, #0x2a                ; 020ED1C0 2a00a0e3
	bl       ObjCreate                ; 020ED1C4 f85dfeeb
	str      r0, [r5, #0x44]          ; 020ED1C8 440085e5
.loc_020ED1CC:
	mov      r0, #0                   ; 020ED1CC 0000a0e3
	str      r0, [r5, #0x3c]          ; 020ED1D0 3c0085e5
	mov      r0, #1                   ; 020ED1D4 0100a0e3
	add      sp, sp, #0x28            ; 020ED1D8 28d08de2
	pop      {r4, r5, r6, pc}         ; 020ED1DC 7080bde8


Sub_020ED1E0::
; General logic (not yet identified)
; arm at 0x020ED1E0, 0x9C bytes
; calls: Sub_020ED27C, TaskDelete, Sub_020ED2AC, Sub_020ED380
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020ED1E0 10402de9
	mov      r4, r0                   ; 020ED1E4 0040a0e1
	ldr      r1, [r4, #0x34]          ; 020ED1E8 341094e5
	tst      r1, #0x80000000          ; 020ED1EC 020111e3
	beq      .loc_020ED208            ; 020ED1F0 0400000a
	bl       Sub_020ED27C             ; 020ED1F4 200000eb
	mov      r0, r4                   ; 020ED1F8 0400a0e1
	bl       TaskDelete               ; 020ED1FC c52ffeeb
	mov      r0, #1                   ; 020ED200 0100a0e3
	pop      {r4, pc}                 ; 020ED204 1080bde8
.loc_020ED208:
	ldr      r0, [r4, #0x3c]          ; 020ED208 3c0094e5
	cmp      r0, #0                   ; 020ED20C 000050e3
	subgt    r0, r0, #1               ; 020ED210 010040c2
	strgt    r0, [r4, #0x3c]          ; 020ED214 3c0084c5
	movgt    r0, #1                   ; 020ED218 0100a0c3
	popgt    {r4, pc}                 ; 020ED21C 1080bdc8
	tst      r1, #2                   ; 020ED220 020011e3
	beq      .loc_020ED24C            ; 020ED224 0800000a
	ldr      r1, [r4, #0x38]          ; 020ED228 381094e5
	add      r0, r4, #0x40            ; 020ED22C 400084e2
	add      r2, r4, #0x1c            ; 020ED230 1c2084e2
	bl       Sub_020ED2AC             ; 020ED234 1c0000eb
	ldr      r1, [r4, #0x34]          ; 020ED238 341094e5
	mov      r0, #0xf                 ; 020ED23C 0f00a0e3
	bic      r1, r1, #2               ; 020ED240 0210c1e3
	str      r1, [r4, #0x34]          ; 020ED244 341084e5
	str      r0, [r4, #0x3c]          ; 020ED248 3c0084e5
.loc_020ED24C:
	ldr      r0, [r4, #0x34]          ; 020ED24C 340094e5
	tst      r0, #8                   ; 020ED250 080010e3
	beq      .loc_020ED274            ; 020ED254 0600000a
	add      r0, r4, #0x40            ; 020ED258 400084e2
	bl       Sub_020ED380             ; 020ED25C 470000eb
	ldr      r1, [r4, #0x34]          ; 020ED260 341094e5
	mov      r0, #0xf                 ; 020ED264 0f00a0e3
	bic      r1, r1, #8               ; 020ED268 0810c1e3
	str      r1, [r4, #0x34]          ; 020ED26C 341084e5
	str      r0, [r4, #0x3c]          ; 020ED270 3c0084e5
.loc_020ED274:
	mov      r0, #1                   ; 020ED274 0100a0e3
	pop      {r4, pc}                 ; 020ED278 1080bde8


Sub_020ED27C::
; General logic (not yet identified)
; arm at 0x020ED27C, 0x30 bytes
; calls: Sub_020ED380, ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ED27C 38402de9
	mov      r5, r0                   ; 020ED280 0050a0e1
	add      r0, r5, #0x40            ; 020ED284 400085e2
	bl       Sub_020ED380             ; 020ED288 3c0000eb
	ldr      r0, [r5, #0x44]          ; 020ED28C 440095e5
	mvn      r4, #0                   ; 020ED290 0040e0e3
	cmp      r0, r4                   ; 020ED294 040050e1
	beq      .loc_020ED2A4            ; 020ED298 0100000a
	bl       ObjDestroy               ; 020ED29C c05efeeb
	str      r4, [r5, #0x44]          ; 020ED2A0 444085e5
.loc_020ED2A4:
	mov      r0, #1                   ; 020ED2A4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020ED2A8 3880bde8


Sub_020ED2AC::
; General logic (not yet identified)
; arm at 0x020ED2AC, 0xD4 bytes
; calls: SpeciesGetInfo, Sub_020ED380, Sub_02106154, ObjCreate
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020ED2AC f0412de9
	sub      sp, sp, #0x30            ; 020ED2B0 30d04de2
	mov      r7, r1                   ; 020ED2B4 0170a0e1
	mov      r6, r0                   ; 020ED2B8 0060a0e1
	mov      r0, r7                   ; 020ED2BC 0700a0e1
	mov      r5, r2                   ; 020ED2C0 0250a0e1
	bl       SpeciesGetInfo           ; 020ED2C4 43fdfeeb
	mov      r4, r0                   ; 020ED2C8 0040a0e1
	mov      r0, r6                   ; 020ED2CC 0600a0e1
	bl       Sub_020ED380             ; 020ED2D0 2a0000eb
	cmp      r4, #0                   ; 020ED2D4 000054e3
	bne      .loc_020ED2EC            ; 020ED2D8 0300001a
	ldr      r0, [r4, #4]             ; 020ED2DC 040094e5
	cmp      r0, #0                   ; 020ED2E0 000050e3
	addeq    sp, sp, #0x30            ; 020ED2E4 30d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020ED2E8 f081bd08
.loc_020ED2EC:
	ldr      r0, [r4, #4]             ; 020ED2EC 040094e5
	add      r1, sp, #8               ; 020ED2F0 08108de2
	ldrsh    r4, [r0, #6]             ; 020ED2F4 f640d0e1
	add      r2, sp, #4               ; 020ED2F8 04208de2
	mov      r0, r7                   ; 020ED2FC 0700a0e1
	cmp      r4, #0                   ; 020ED300 000054e3
	ldrlt    r4, [pc, #0x70]          ; 020ED304 70409fb5
	bl       Sub_02106154             ; 020ED308 916300eb
	ldrb     r2, [r5, #0x12]          ; 020ED30C 1220d5e5
	ldr      lr, [r5, #0xc]           ; 020ED310 0ce095e5
	ldrb     r3, [r5, #0x14]          ; 020ED314 1430d5e5
	ldr      r1, [r5]                 ; 020ED318 001095e5
	strb     r2, [sp, #0x25]          ; 020ED31C 2520cde5
	mov      r0, #0x61                ; 020ED320 6100a0e3
	cmp      r1, #0                   ; 020ED324 000051e3
	moveq    r1, #0                   ; 020ED328 0010a003
	str      r0, [sp, #0xc]           ; 020ED32C 0c008de5
	strb     r3, [sp, #0x24]          ; 020ED330 2430cde5
	ldr      r8, [r5, #8]             ; 020ED334 088095e5
	ldr      r7, [sp, #8]             ; 020ED338 08709de5
	ldrb     r2, [r5, #0x11]          ; 020ED33C 1120d5e5
	add      r7, r8, r7               ; 020ED340 077088e0
	ldr      ip, [sp, #4]             ; 020ED344 04c09de5
	sub      lr, lr, #0x60            ; 020ED348 60e04ee2
	add      ip, lr, ip               ; 020ED34C 0cc08ee0
	str      r7, [sp, #0x10]          ; 020ED350 10708de5
	str      ip, [sp, #0x14]          ; 020ED354 14c08de5
	add      r5, sp, #0xc             ; 020ED358 0c508de2
	movne    r1, #1                   ; 020ED35C 0110a013
	mov      r0, r4                   ; 020ED360 0400a0e1
	mov      r3, #0                   ; 020ED364 0030a0e3
	str      r5, [sp]                 ; 020ED368 00508de5
	bl       ObjCreate                ; 020ED36C 8e5dfeeb
	str      r0, [r6]                 ; 020ED370 000086e5
	add      sp, sp, #0x30            ; 020ED374 30d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020ED378 f081bde8
	.word    0x00000401          ; 020ED37C


Sub_020ED380::
; General logic (not yet identified)
; arm at 0x020ED380, 0x24 bytes
; calls: ObjDestroy
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ED380 38402de9
	mov      r5, r0                   ; 020ED384 0050a0e1
	ldr      r0, [r5]                 ; 020ED388 000095e5
	mvn      r4, #0                   ; 020ED38C 0040e0e3
	cmp      r0, r4                   ; 020ED390 040050e1
	popeq    {r3, r4, r5, pc}         ; 020ED394 3880bd08
	bl       ObjDestroy               ; 020ED398 815efeeb
	str      r4, [r5]                 ; 020ED39C 004085e5
	pop      {r3, r4, r5, pc}         ; 020ED3A0 3880bde8


Sub_020ED3A4::
; General logic (not yet identified)
; arm at 0x020ED3A4, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020ED3A4 08402de9
	ldr      r0, [pc, #0x14]          ; 020ED3A8 14009fe5
	ldr      r0, [r0]                 ; 020ED3AC 000090e5
	cmp      r0, #0                   ; 020ED3B0 000050e3
	moveq    r0, #0                   ; 020ED3B4 0000a003
	popeq    {r3, pc}                 ; 020ED3B8 0880bd08
	bl       TaskFindById             ; 020ED3BC 662ffeeb
	pop      {r3, pc}                 ; 020ED3C0 0880bde8
	.word    0x0223B54C          ; 020ED3C4


Sub_020ED3C8::
; General logic (not yet identified)
; arm at 0x020ED3C8, 0x2A8 bytes
; calls: CacheMpu_02079040, MsgAllocSlot, SpeciesGetInfo, MsgLoadPack, HeapAlloc, AllocCountInc, Sub_0208D780, MsgGetString ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020ED3C8 f04f2de9
	sub      sp, sp, #0x24            ; 020ED3CC 24d04de2
	mov      r8, r0                   ; 020ED3D0 0080a0e1
	mov      r6, r1                   ; 020ED3D4 0160a0e1
	mov      r4, r2                   ; 020ED3D8 0240a0e1
	; func pointer
	ldr      r0, [pc, #0x27c]         ; 020ED3DC 7c029fe5
	; func pointer
	ldr      r1, [pc, #0x27c]         ; 020ED3E0 7c129fe5
	mov      r2, #0x200               ; 020ED3E4 022ca0e3
	mov      r5, r3                   ; 020ED3E8 0350a0e1
	bl       CacheMpu_02079040        ; 020ED3EC 132ffeeb
	mov      r7, r0                   ; 020ED3F0 0070a0e1
	ldr      r1, [r7, #0x14]          ; 020ED3F4 141097e5
	ldr      r0, [pc, #0x268]         ; 020ED3F8 68029fe5
	str      r1, [r0]                 ; 020ED3FC 001080e5
	str      r8, [r7, #0x1c]          ; 020ED400 1c8087e5
	str      r6, [r7, #0x20]          ; 020ED404 206087e5
	bl       MsgAllocSlot             ; 020ED408 6ee1feeb
	str      r0, [r7, #0x24]          ; 020ED40C 240087e5
	mov      r6, #0                   ; 020ED410 0060a0e3
	ldrb     r1, [sp, #0x48]          ; 020ED414 4810dde5
	strb     r5, [r7, #0x28]          ; 020ED418 2850c7e5
	ldrb     r0, [sp, #0x4c]          ; 020ED41C 4c00dde5
	strb     r1, [r7, #0x29]          ; 020ED420 2910c7e5
	ldrb     r1, [sp, #0x50]          ; 020ED424 5010dde5
	strb     r0, [r7, #0x2a]          ; 020ED428 2a00c7e5
	ldrb     r0, [sp, #0x54]          ; 020ED42C 5400dde5
	strb     r1, [r7, #0x2b]          ; 020ED430 2b10c7e5
	sub      r8, r6, #1               ; 020ED434 018046e2
	strb     r0, [r7, #0x2c]          ; 020ED438 2c00c7e5
	strh     r4, [r7, #0x30]          ; 020ED43C b043c7e1
	str      r6, [r7, #0x38]          ; 020ED440 386087e5
	str      r6, [r7, #0x3c]          ; 020ED444 3c6087e5
	str      r8, [r7, #0x48]          ; 020ED448 488087e5
	str      r8, [r7, #0x44]          ; 020ED44C 448087e5
	str      r6, [r7, #0x54]          ; 020ED450 546087e5
	str      r6, [r7, #0x50]          ; 020ED454 506087e5
	str      r6, [r7, #0x4c]          ; 020ED458 4c6087e5
	str      r6, [r7, #0x58]          ; 020ED45C 586087e5
	str      r6, [r7, #0x5c]          ; 020ED460 5c6087e5
	str      r6, [r7, #0x70]          ; 020ED464 706087e5
	str      r6, [r7, #0x74]          ; 020ED468 746087e5
	str      r6, [r7, #0x78]          ; 020ED46C 786087e5
	ldrsh    r0, [r7, #0x30]          ; 020ED470 f003d7e1
	bl       SpeciesGetInfo           ; 020ED474 d7fcfeeb
	str      r0, [r7, #0x34]          ; 020ED478 340087e5
	ldr      r1, [r0]                 ; 020ED47C 001090e5
	cmp      r1, #0                   ; 020ED480 000051e3
	ldrsbne  r1, [r1, #2]             ; 020ED484 d210d111
	cmpne    r1, #0                   ; 020ED488 00005113
	ble      .loc_020ED49C            ; 020ED48C 020000da
	cmp      r1, #7                   ; 020ED490 070051e3
	addlt    r1, r1, #0x12            ; 020ED494 121081b2
	addlt    r8, r1, #0xa00           ; 020ED498 0a8c81b2
.loc_020ED49C:
	ldr      r0, [r0, #4]             ; 020ED49C 040090e5
	mvn      sb, #0                   ; 020ED4A0 0090e0e3
	cmp      r0, #0                   ; 020ED4A4 000050e3
	ldrshne  sb, [r0, #0xe]           ; 020ED4A8 fe90d011
	ldr      r0, [r7, #0x24]          ; 020ED4AC 240097e5
	cmp      r8, #0                   ; 020ED4B0 000058e3
	movlt    r8, #0                   ; 020ED4B4 0080a0b3
	cmp      sb, #0                   ; 020ED4B8 000059e3
	mov      r1, #1                   ; 020ED4BC 0110a0e3
	mov      r2, #9                   ; 020ED4C0 0920a0e3
	mov      r3, #0                   ; 020ED4C4 0030a0e3
	movlt    sb, #0                   ; 020ED4C8 0090a0b3
	bl       MsgLoadPack              ; 020ED4CC 61e0feeb
	ldr      r0, [pc, #0x194]         ; 020ED4D0 94019fe5
	mov      r1, #0x41                ; 020ED4D4 4110a0e3
	ldr      r0, [r0]                 ; 020ED4D8 000090e5
	mov      r2, #4                   ; 020ED4DC 0420a0e3
	bl       HeapAlloc                ; 020ED4E0 79ecfceb
	movs     sl, r0                   ; 020ED4E4 00a0b0e1
	beq      .loc_020ED4F0            ; 020ED4E8 0000000a
	bl       AllocCountInc            ; 020ED4EC 0933feeb
.loc_020ED4F0:
	strb     r6, [sl]                 ; 020ED4F0 0060cae5
	ldr      r1, [r7, #0x1c]          ; 020ED4F4 1c1097e5
	mov      fp, #4                   ; 020ED4F8 04b0a0e3
	mov      r0, #6                   ; 020ED4FC 0600a0e3
	str      r1, [sp]                 ; 020ED500 00108de5
	str      r6, [sp, #4]             ; 020ED504 04608de5
	str      fp, [sp, #8]             ; 020ED508 08b08de5
	str      r6, [sp, #0x10]          ; 020ED50C 10608de5
	str      r6, [sp, #0x14]          ; 020ED510 14608de5
	str      r0, [sp, #0xc]           ; 020ED514 0c008de5
	ldrb     r0, [r7, #0x2c]          ; 020ED518 2c00d7e5
	sub      r5, fp, #0x104           ; 020ED51C 415f4be2
	str      r0, [sp, #0x18]          ; 020ED520 18008de5
	ldrb     r1, [r7, #0x2b]          ; 020ED524 2b10d7e5
	add      r0, sp, #0               ; 020ED528 00008de2
	str      r1, [sp, #0x1c]          ; 020ED52C 1c108de5
	ldrb     r1, [r7, #0x29]          ; 020ED530 2910d7e5
	add      r1, r1, #1               ; 020ED534 011081e2
	str      r1, [sp, #0x20]          ; 020ED538 20108de5
	str      r5, [sp, #0x10]          ; 020ED53C 10508de5
	str      r6, [sp, #0x14]          ; 020ED540 14608de5
	bl       Sub_0208D780             ; 020ED544 8d80feeb
	str      r0, [r7, #0x4c]          ; 020ED548 4c0087e5
	sub      r4, r6, #0x100000        ; 020ED54C 014646e2
	str      r4, [r7, #0x58]          ; 020ED550 584087e5
	str      r6, [r7, #0x5c]          ; 020ED554 5c6087e5
	ldr      r0, [r7, #0x24]          ; 020ED558 240097e5
	mov      r1, r6                   ; 020ED55C 0610a0e1
	bl       MsgGetString             ; 020ED560 c1e0feeb
	mov      r1, r0                   ; 020ED564 0010a0e1
	ldr      r0, [r7, #0x4c]          ; 020ED568 4c0097e5
	bl       Sub_0208D950             ; 020ED56C f780feeb
	str      r5, [sp, #0x10]          ; 020ED570 10508de5
	str      r6, [sp, #0x14]          ; 020ED574 14608de5
	add      r0, sp, #0               ; 020ED578 00008de2
	bl       Sub_0208D780             ; 020ED57C 7f80feeb
	str      r0, [r7, #0x50]          ; 020ED580 500087e5
	str      r4, [r7, #0x60]          ; 020ED584 604087e5
	mov      r0, r8                   ; 020ED588 0800a0e1
	str      r6, [r7, #0x64]          ; 020ED58C 646087e5
	bl       MsgGetStringBank7        ; 020ED590 b76300eb
	mov      r1, r0                   ; 020ED594 0010a0e1
	mov      r0, r6                   ; 020ED598 0600a0e1
	bl       MsgNameSlotSet           ; 020ED59C e6defeeb
	ldr      r0, [r7, #0x24]          ; 020ED5A0 240097e5
	mov      r1, #3                   ; 020ED5A4 0310a0e3
	bl       MsgGetString             ; 020ED5A8 afe0feeb
	mov      r4, #0x20                ; 020ED5AC 2040a0e3
	mov      r1, sl                   ; 020ED5B0 0a10a0e1
	mov      r2, r4                   ; 020ED5B4 0420a0e1
	bl       MsgExpandEscapes         ; 020ED5B8 e0dcfeeb
	ldr      r0, [r7, #0x50]          ; 020ED5BC 500097e5
	mov      r1, sl                   ; 020ED5C0 0a10a0e1
	bl       Sub_0208D950             ; 020ED5C4 e180feeb
	mov      r1, #0x100               ; 020ED5C8 011ca0e3
	ldr      r2, [sp, #4]             ; 020ED5CC 04209de5
	str      r1, [sp, #0x10]          ; 020ED5D0 10108de5
	orr      r1, r2, #1               ; 020ED5D4 011082e3
	str      r1, [sp, #4]             ; 020ED5D8 04108de5
	mov      r1, #0xac                ; 020ED5DC ac10a0e3
	add      r0, sp, #0               ; 020ED5E0 00008de2
	str      r1, [sp, #0x14]          ; 020ED5E4 14108de5
	bl       Sub_0208D780             ; 020ED5E8 6480feeb
	str      r0, [r7, #0x54]          ; 020ED5EC 540087e5
	mov      r1, #0x100000            ; 020ED5F0 0116a0e3
	str      r1, [r7, #0x68]          ; 020ED5F4 681087e5
	mov      r1, #0xac000             ; 020ED5F8 2b19a0e3
	mov      r0, sb                   ; 020ED5FC 0900a0e1
	str      r1, [r7, #0x6c]          ; 020ED600 6c1087e5
	bl       MsgGetStringBank7        ; 020ED604 9a6300eb
	mov      r1, r0                   ; 020ED608 0010a0e1
	mov      r0, r6                   ; 020ED60C 0600a0e1
	bl       MsgNameSlotSet           ; 020ED610 c9defeeb
	ldr      r0, [r7, #0x24]          ; 020ED614 240097e5
	mov      r1, fp                   ; 020ED618 0b10a0e1
	bl       MsgGetString             ; 020ED61C 92e0feeb
	mov      r2, r4                   ; 020ED620 0420a0e1
	mov      r1, sl                   ; 020ED624 0a10a0e1
	bl       MsgExpandEscapes         ; 020ED628 c4dcfeeb
	ldr      r0, [r7, #0x54]          ; 020ED62C 540097e5
	mov      r1, sl                   ; 020ED630 0a10a0e1
	bl       Sub_0208D950             ; 020ED634 c580feeb
	cmp      sl, #0                   ; 020ED638 00005ae3
	beq      .loc_020ED644            ; 020ED63C 0000000a
	bl       AllocCountDec            ; 020ED640 ba32feeb
.loc_020ED644:
	ldr      r0, [pc, #0x20]          ; 020ED644 20009fe5
	mov      r1, sl                   ; 020ED648 0a10a0e1
	ldr      r0, [r0]                 ; 020ED64C 000090e5
	bl       HeapFree                 ; 020ED650 29ecfceb
	mov      r0, #1                   ; 020ED654 0100a0e3
	add      sp, sp, #0x24            ; 020ED658 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020ED65C f08fbde8
	; func pointer -> Sub_020ED670
	.word    0x020ED670          ; 020ED660
	; func pointer -> Sub_020EDC58
	.word    0x020EDC58          ; 020ED664
	.word    0x0223B54C          ; 020ED668
	.word    0x02173614          ; 020ED66C


Sub_020ED670::
; Uses multiply instructions
; Contains a loop
; arm at 0x020ED670, 0x5E8 bytes
; calls: TaskGetCurrent, CacheMpu_0208938C, ObjCreate, SoundEffectPlay, Sub_02079BE8, PaletteFlashStart, Sub_0208AE1C, PaletteAnimIsRunning ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020ED670 f0402de9
	sub      sp, sp, #0x74            ; 020ED674 74d04de2
	mov      r6, #1                   ; 020ED678 0160a0e3
	mov      r4, #0x3c                ; 020ED67C 3c40a0e3
	mov      r5, #0                   ; 020ED680 0050a0e3
	bl       TaskGetCurrent           ; 020ED684 ad2efeeb
	mov      r7, r0                   ; 020ED688 0070a0e1
	ldr      r0, [r7, #0x38]          ; 020ED68C 380097e5
	cmp      r0, #0x11                ; 020ED690 110050e3
	addls    pc, pc, r0, lsl #2       ; 020ED694 00f18f90
	b        .loc_020EDC04            ; 020ED698 590100ea
.loc_020ED69C:
	b        .loc_020ED6E4            ; 020ED69C 100000ea
.loc_020ED6A0:
	b        .loc_020ED720            ; 020ED6A0 1e0000ea
.loc_020ED6A4:
	b        .loc_020ED794            ; 020ED6A4 3a0000ea
.loc_020ED6A8:
	b        .loc_020ED7B8            ; 020ED6A8 420000ea
.loc_020ED6AC:
	b        .loc_020ED7E0            ; 020ED6AC 4b0000ea
.loc_020ED6B0:
	b        .loc_020ED800            ; 020ED6B0 520000ea
.loc_020ED6B4:
	b        .loc_020ED84C            ; 020ED6B4 640000ea
.loc_020ED6B8:
	b        .loc_020ED8C8            ; 020ED6B8 820000ea
.loc_020ED6BC:
	b        .loc_020ED910            ; 020ED6BC 930000ea
.loc_020ED6C0:
	b        .loc_020EDA0C            ; 020ED6C0 d10000ea
.loc_020ED6C4:
	b        .loc_020EDA64            ; 020ED6C4 e60000ea
.loc_020ED6C8:
	b        .loc_020EDA88            ; 020ED6C8 ee0000ea
.loc_020ED6CC:
	b        .loc_020EDAD0            ; 020ED6CC ff0000ea
.loc_020ED6D0:
	b        .loc_020EDAF0            ; 020ED6D0 060100ea
.loc_020ED6D4:
	b        .loc_020EDB00            ; 020ED6D4 090100ea
.loc_020ED6D8:
	b        .loc_020EDB64            ; 020ED6D8 210100ea
.loc_020ED6DC:
	b        .loc_020EDB7C            ; 020ED6DC 260100ea
.loc_020ED6E0:
	b        .loc_020EDB90            ; 020ED6E0 2a0100ea
.loc_020ED6E4:
	ldr      r1, [r7, #0x1c]          ; 020ED6E4 1c1097e5
	add      r0, sp, #0x5c            ; 020ED6E8 5c008de2
	str      r1, [sp, #0x5c]          ; 020ED6EC 5c108de5
	ldr      r1, [r7, #0x20]          ; 020ED6F0 201097e5
	str      r1, [sp, #0x60]          ; 020ED6F4 60108de5
	ldrb     r2, [r7, #0x28]          ; 020ED6F8 2820d7e5
	mov      r1, #0x1e                ; 020ED6FC 1e10a0e3
	str      r2, [sp, #0x64]          ; 020ED700 64208de5
	str      r5, [sp, #0x68]          ; 020ED704 68508de5
	str      r5, [sp, #0x6c]          ; 020ED708 6c508de5
	str      r1, [sp, #0x70]          ; 020ED70C 70108de5
	bl       CacheMpu_0208938C        ; 020ED710 1d6ffeeb
	str      r4, [r7, #0x40]          ; 020ED714 404087e5
	str      r6, [r7, #0x38]          ; 020ED718 386087e5
	b        .loc_020EDC04            ; 020ED71C 380100ea
.loc_020ED720:
	ldr      r0, [r7, #0x40]          ; 020ED720 400097e5
	sub      r0, r0, #1               ; 020ED724 010040e2
	str      r0, [r7, #0x40]          ; 020ED728 400087e5
	cmp      r0, #0                   ; 020ED72C 000050e3
	bgt      .loc_020EDC04            ; 020ED730 330100ca
	mov      r2, #0x61                ; 020ED734 6120a0e3
	mov      r1, #0x80                ; 020ED738 8010a0e3
	mov      r0, #0x60                ; 020ED73C 6000a0e3
	str      r2, [sp, #0x38]          ; 020ED740 38208de5
	str      r1, [sp, #0x3c]          ; 020ED744 3c108de5
	str      r0, [sp, #0x40]          ; 020ED748 40008de5
	ldrb     r0, [r7, #0x2b]          ; 020ED74C 2b00d7e5
	add      r2, sp, #0x38            ; 020ED750 38208de2
	mov      r1, r5                   ; 020ED754 0510a0e1
	strb     r0, [sp, #0x51]          ; 020ED758 5100cde5
	ldrb     r0, [r7, #0x2c]          ; 020ED75C 2c00d7e5
	mov      r3, #0                   ; 020ED760 0030a0e3
	strb     r0, [sp, #0x50]          ; 020ED764 5000cde5
	ldr      r0, [r7, #0x1c]          ; 020ED768 1c0097e5
	cmp      r0, #0                   ; 020ED76C 000050e3
	str      r2, [sp]                 ; 020ED770 00208de5
	ldrb     r2, [r7, #0x29]          ; 020ED774 2920d7e5
	movne    r1, r6                   ; 020ED778 0610a011
	mov      r0, #0x3b                ; 020ED77C 3b00a0e3
	bl       ObjCreate                ; 020ED780 895cfeeb
	str      r0, [r7, #0x44]          ; 020ED784 440087e5
	str      r4, [r7, #0x40]          ; 020ED788 404087e5
	mov      r0, #2                   ; 020ED78C 0200a0e3
	b        .loc_020EDA04            ; 020ED790 9b0000ea
.loc_020ED794:
	ldr      r0, [r7, #0x40]          ; 020ED794 400097e5
	sub      r0, r0, #1               ; 020ED798 010040e2
	str      r0, [r7, #0x40]          ; 020ED79C 400087e5
	cmp      r0, #0                   ; 020ED7A0 000050e3
	bgt      .loc_020EDC04            ; 020ED7A4 160100ca
	mov      r0, #6                   ; 020ED7A8 0600a0e3
	bl       SoundEffectPlay          ; 020ED7AC 887afeeb
	mov      r0, #3                   ; 020ED7B0 0300a0e3
	b        .loc_020EDA04            ; 020ED7B4 920000ea
.loc_020ED7B8:
	mov      r1, r5                   ; 020ED7B8 0510a0e1
	ldr      r0, [r7, #0x58]          ; 020ED7BC 580097e5
	sub      r2, r1, #0x4000          ; 020ED7C0 012941e2
	bl       Sub_02079BE8             ; 020ED7C4 0731feeb
	str      r0, [r7, #0x58]          ; 020ED7C8 580087e5
	cmp      r0, #0                   ; 020ED7CC 000050e3
	movge    r0, #0x78                ; 020ED7D0 7800a0a3
	strge    r0, [r7, #0x40]          ; 020ED7D4 400087a5
	movge    r0, #4                   ; 020ED7D8 0400a0a3
	b        .loc_020ED844            ; 020ED7DC 180000ea
.loc_020ED7E0:
	ldr      r0, [r7, #0x40]          ; 020ED7E0 400097e5
	sub      r0, r0, #1               ; 020ED7E4 010040e2
	str      r0, [r7, #0x40]          ; 020ED7E8 400087e5
	cmp      r0, #0                   ; 020ED7EC 000050e3
	movle    r0, #0x1000              ; 020ED7F0 010aa0d3
	strle    r0, [r7, #0x70]          ; 020ED7F4 700087d5
	movle    r0, #5                   ; 020ED7F8 0500a0d3
	b        .loc_020EDB5C            ; 020ED7FC d60000ea
.loc_020ED800:
	ldr      r1, [r7, #0x70]          ; 020ED800 701097e5
	ldr      r0, [pc, #0x438]         ; 020ED804 38049fe5
	umull    r3, r2, r1, r0           ; 020ED808 913082e0
	mla      r2, r1, r5, r2           ; 020ED80C 912522e0
	asr      r1, r1, #0x1f            ; 020ED810 c11fa0e1
	mla      r2, r1, r0, r2           ; 020ED814 912022e0
	adds     r3, r3, #0x800           ; 020ED818 023b93e2
	adc      r0, r2, r5               ; 020ED81C 0500a2e0
	lsr      r1, r3, #0xc             ; 020ED820 2316a0e1
	orr      r1, r1, r0, lsl #20      ; 020ED824 001a81e1
	str      r1, [r7, #0x70]          ; 020ED828 701087e5
	ldr      r0, [r7, #0x58]          ; 020ED82C 580097e5
	add      r0, r0, r1               ; 020ED830 010080e0
	str      r0, [r7, #0x58]          ; 020ED834 580087e5
	cmp      r0, #0x100000            ; 020ED838 010650e3
	strge    r4, [r7, #0x40]          ; 020ED83C 404087a5
	movge    r0, #6                   ; 020ED840 0600a0a3
.loc_020ED844:
	strge    r0, [r7, #0x38]          ; 020ED844 380087a5
	b        .loc_020EDC04            ; 020ED848 ed0000ea
.loc_020ED84C:
	ldr      r0, [r7, #0x40]          ; 020ED84C 400097e5
	sub      r0, r0, #1               ; 020ED850 010040e2
	str      r0, [r7, #0x40]          ; 020ED854 400087e5
	cmp      r0, #0                   ; 020ED858 000050e3
	bgt      .loc_020EDC04            ; 020ED85C e80000ca
	ldr      r5, [pc, #0x3e0]         ; 020ED860 e0539fe5
	mov      r4, #0x6000              ; 020ED864 064aa0e3
	str      r5, [sp]                 ; 020ED868 00508de5
	stmib    sp, {r4, r6}             ; 020ED86C 50008de9
	ldrb     r0, [r7, #0x28]          ; 020ED870 2800d7e5
	rsb      r6, r6, #0x8000          ; 020ED874 026966e2
	mov      r3, r6                   ; 020ED878 0630a0e1
	lsl      r0, r0, #8               ; 020ED87C 0004a0e1
	add      r0, r0, #0x100           ; 020ED880 010c80e2
	lsl      r0, r0, #0x10            ; 020ED884 0008a0e1
	lsr      r1, r0, #0x10            ; 020ED888 2018a0e1
	mov      r0, #0xc4                ; 020ED88C c400a0e3
	mov      r2, #0x100               ; 020ED890 012ca0e3
	bl       PaletteFlashStart        ; 020ED894 8975feeb
	str      r0, [r7, #0x74]          ; 020ED898 740087e5
	str      r5, [sp]                 ; 020ED89C 00508de5
	str      r4, [sp, #4]             ; 020ED8A0 04408de5
	ldrb     r1, [r7, #0x29]          ; 020ED8A4 2910d7e5
	mov      r3, r6                   ; 020ED8A8 0630a0e1
	mov      r0, #0                   ; 020ED8AC 0000a0e3
	lsl      r1, r1, #4               ; 020ED8B0 0112a0e1
	mov      r2, #0x10                ; 020ED8B4 1020a0e3
	bl       Sub_0208AE1C             ; 020ED8B8 5775feeb
	str      r0, [r7, #0x78]          ; 020ED8BC 780087e5
	mov      r0, #7                   ; 020ED8C0 0700a0e3
	b        .loc_020EDA04            ; 020ED8C4 4e0000ea
.loc_020ED8C8:
	ldr      r0, [r7, #0x78]          ; 020ED8C8 780097e5
	bl       PaletteAnimIsRunning     ; 020ED8CC 9e75feeb
	cmp      r0, #0                   ; 020ED8D0 000050e3
	bne      .loc_020EDC04            ; 020ED8D4 ca00001a
	ldr      r0, [r7, #0x74]          ; 020ED8D8 740097e5
	bl       Sub_0208AF98             ; 020ED8DC ad75feeb
	cmp      r0, #0                   ; 020ED8E0 000050e3
	beq      .loc_020EDC04            ; 020ED8E4 c600000a
	str      r5, [r7, #0x78]          ; 020ED8E8 785087e5
	ldr      r0, [r7, #0x44]          ; 020ED8EC 440097e5
	sub      r1, r5, #1               ; 020ED8F0 011045e2
	cmp      r0, r1                   ; 020ED8F4 010050e1
	beq      .loc_020ED908            ; 020ED8F8 0200000a
	bl       ObjDestroy               ; 020ED8FC 285dfeeb
	sub      r0, r5, #1               ; 020ED900 010045e2
	str      r0, [r7, #0x44]          ; 020ED904 440087e5
.loc_020ED908:
	mov      r0, #8                   ; 020ED908 0800a0e3
	b        .loc_020EDA04            ; 020ED90C 3c0000ea
.loc_020ED910:
	ldr      r0, [r7, #0x34]          ; 020ED910 340097e5
	mvn      r4, #0                   ; 020ED914 0040e0e3
	ldr      r0, [r0, #4]             ; 020ED918 040090e5
	add      r1, sp, #0x10            ; 020ED91C 10108de2
	cmp      r0, #0                   ; 020ED920 000050e3
	ldrshne  r4, [r0, #6]             ; 020ED924 f640d011
	ldrsh    r0, [r7, #0x30]          ; 020ED928 f003d7e1
	add      r2, sp, #0xc             ; 020ED92C 0c208de2
	cmp      r4, #0                   ; 020ED930 000054e3
	ldrlt    r4, [pc, #0x310]         ; 020ED934 10439fb5
	bl       Sub_02106154             ; 020ED938 056200eb
	ldr      r1, [sp, #0x10]          ; 020ED93C 10109de5
	ldr      r0, [sp, #0xc]           ; 020ED940 0c009de5
	add      r1, r1, #0x80            ; 020ED944 801081e2
	mov      r2, #0x61                ; 020ED948 6120a0e3
	add      r0, r0, #0x38            ; 020ED94C 380080e2
	str      r1, [sp, #0x18]          ; 020ED950 18108de5
	str      r2, [sp, #0x14]          ; 020ED954 14208de5
	str      r0, [sp, #0x1c]          ; 020ED958 1c008de5
	ldrb     r0, [r7, #0x2b]          ; 020ED95C 2b00d7e5
	mov      r1, #0                   ; 020ED960 0010a0e3
	mov      r3, r5                   ; 020ED964 0530a0e1
	strb     r0, [sp, #0x2d]          ; 020ED968 2d00cde5
	ldrb     r0, [r7, #0x2c]          ; 020ED96C 2c00d7e5
	strb     r0, [sp, #0x2c]          ; 020ED970 2c00cde5
	ldr      r0, [r7, #0x1c]          ; 020ED974 1c0097e5
	cmp      r0, #0                   ; 020ED978 000050e3
	add      r0, sp, #0x14            ; 020ED97C 14008de2
	str      r0, [sp]                 ; 020ED980 00008de5
	ldrb     r2, [r7, #0x2a]          ; 020ED984 2a20d7e5
	movne    r1, #1                   ; 020ED988 0110a013
	mov      r0, r4                   ; 020ED98C 0400a0e1
	bl       ObjCreate                ; 020ED990 055cfeeb
	str      r0, [r7, #0x44]          ; 020ED994 440087e5
	ldr      r1, [pc, #0x2b0]         ; 020ED998 b0129fe5
	mov      r0, #0x6000              ; 020ED99C 060aa0e3
	str      r1, [sp]                 ; 020ED9A0 00108de5
	str      r0, [sp, #4]             ; 020ED9A4 04008de5
	ldrb     r1, [r7, #0x2a]          ; 020ED9A8 2a10d7e5
	ldr      r3, [pc, #0x2a0]         ; 020ED9AC a0329fe5
	mov      r0, #0x20                ; 020ED9B0 2000a0e3
	lsl      r1, r1, #8               ; 020ED9B4 0114a0e1
	add      r1, r1, #0x100           ; 020ED9B8 011c81e2
	mov      r2, #0x100               ; 020ED9BC 012ca0e3
	bl       Sub_0208AE1C             ; 020ED9C0 1575feeb
	mov      r1, #1                   ; 020ED9C4 0110a0e3
	str      r0, [r7, #0x78]          ; 020ED9C8 780087e5
	bl       Sub_0208AF64             ; 020ED9CC 6475feeb
	mov      r4, #0x1e                ; 020ED9D0 1e40a0e3
	mov      r0, r5                   ; 020ED9D4 0500a0e1
	mov      r1, r4                   ; 020ED9D8 0410a0e1
	bl       Sub_02089498             ; 020ED9DC ad6efeeb
	mov      r0, r4                   ; 020ED9E0 0400a0e1
	mov      r1, #0x3c                ; 020ED9E4 3c10a0e3
	bl       Sub_02089430             ; 020ED9E8 906efeeb
	ldr      r0, [r7, #0x74]          ; 020ED9EC 740097e5
	mov      r1, r5                   ; 020ED9F0 0510a0e1
	bl       Sub_0208AF64             ; 020ED9F4 5a75feeb
	mov      r0, #0x96                ; 020ED9F8 9600a0e3
	str      r0, [r7, #0x40]          ; 020ED9FC 400087e5
	mov      r0, #9                   ; 020EDA00 0900a0e3
.loc_020EDA04:
	str      r0, [r7, #0x38]          ; 020EDA04 380087e5
	b        .loc_020EDC04            ; 020EDA08 7d0000ea
.loc_020EDA0C:
	ldr      r0, [r7, #0x40]          ; 020EDA0C 400097e5
	cmp      r0, #0                   ; 020EDA10 000050e3
	ble      .loc_020EDA30            ; 020EDA14 050000da
	subs     r0, r0, #1               ; 020EDA18 010050e2
	str      r0, [r7, #0x40]          ; 020EDA1C 400087e5
	bne      .loc_020EDA30            ; 020EDA20 0200001a
	ldr      r0, [r7, #0x78]          ; 020EDA24 780097e5
	mov      r1, r5                   ; 020EDA28 0510a0e1
	bl       Sub_0208AF64             ; 020EDA2C 4c75feeb
.loc_020EDA30:
	ldr      r0, [r7, #0x74]          ; 020EDA30 740097e5
	bl       PaletteAnimIsRunning     ; 020EDA34 4475feeb
	cmp      r0, #0                   ; 020EDA38 000050e3
	bne      .loc_020EDC04            ; 020EDA3C 7000001a
	ldr      r0, [r7, #0x78]          ; 020EDA40 780097e5
	bl       PaletteAnimIsRunning     ; 020EDA44 4075feeb
	cmp      r0, #0                   ; 020EDA48 000050e3
	bne      .loc_020EDC04            ; 020EDA4C 6c00001a
	str      r5, [r7, #0x74]          ; 020EDA50 745087e5
	str      r5, [r7, #0x78]          ; 020EDA54 785087e5
	str      r4, [r7, #0x40]          ; 020EDA58 404087e5
	mov      r0, #0xa                 ; 020EDA5C 0a00a0e3
	b        .loc_020EDA04            ; 020EDA60 e7ffffea
.loc_020EDA64:
	ldr      r0, [r7, #0x40]          ; 020EDA64 400097e5
	sub      r0, r0, #1               ; 020EDA68 010040e2
	str      r0, [r7, #0x40]          ; 020EDA6C 400087e5
	cmp      r0, #0                   ; 020EDA70 000050e3
	bgt      .loc_020EDC04            ; 020EDA74 620000ca
	mov      r0, #6                   ; 020EDA78 0600a0e3
	bl       SoundEffectPlay          ; 020EDA7C d479feeb
	mov      r0, #0xb                 ; 020EDA80 0b00a0e3
	b        .loc_020EDA04            ; 020EDA84 deffffea
.loc_020EDA88:
	sub      r4, r5, #0x4000          ; 020EDA88 014945e2
	ldr      r0, [r7, #0x60]          ; 020EDA8C 600097e5
	mov      r1, r5                   ; 020EDA90 0510a0e1
	mov      r2, r4                   ; 020EDA94 0420a0e1
	bl       Sub_02079BE8             ; 020EDA98 5230feeb
	str      r0, [r7, #0x60]          ; 020EDA9C 600087e5
	ldr      r0, [r7, #0x68]          ; 020EDAA0 680097e5
	mov      r1, r5                   ; 020EDAA4 0510a0e1
	mov      r2, r4                   ; 020EDAA8 0420a0e1
	bl       Sub_02079BE8             ; 020EDAAC 4d30feeb
	str      r0, [r7, #0x68]          ; 020EDAB0 680087e5
	ldr      r0, [r7, #0x60]          ; 020EDAB4 600097e5
	cmp      r0, #0                   ; 020EDAB8 000050e3
	blt      .loc_020EDC04            ; 020EDABC 500000ba
	ldr      r0, [r7, #0x68]          ; 020EDAC0 680097e5
	cmp      r0, #0                   ; 020EDAC4 000050e3
	movle    r0, #0xc                 ; 020EDAC8 0c00a0d3
	b        .loc_020EDB5C            ; 020EDACC 220000ea
.loc_020EDAD0:
	bl       PadGetPressed            ; 020EDAD0 3a32feeb
	tst      r0, #1                   ; 020EDAD4 010010e3
	bne      .loc_020EDAE8            ; 020EDAD8 0200001a
	bl       Thunk_0207B370           ; 020EDADC 2336feeb
	cmp      r0, #0                   ; 020EDAE0 000050e3
	beq      .loc_020EDC04            ; 020EDAE4 4600000a
.loc_020EDAE8:
	mov      r0, #0xd                 ; 020EDAE8 0d00a0e3
	b        .loc_020EDA04            ; 020EDAEC c4ffffea
.loc_020EDAF0:
	mov      r0, #0x1000              ; 020EDAF0 010aa0e3
	str      r0, [r7, #0x70]          ; 020EDAF4 700087e5
	mov      r0, #0xe                 ; 020EDAF8 0e00a0e3
	b        .loc_020EDA04            ; 020EDAFC c0ffffea
.loc_020EDB00:
	ldr      r1, [r7, #0x70]          ; 020EDB00 701097e5
	ldr      r0, [pc, #0x138]         ; 020EDB04 38019fe5
	umull    r3, r2, r1, r0           ; 020EDB08 913082e0
	mla      r2, r1, r5, r2           ; 020EDB0C 912522e0
	asr      r1, r1, #0x1f            ; 020EDB10 c11fa0e1
	mla      r2, r1, r0, r2           ; 020EDB14 912022e0
	adds     r3, r3, #0x800           ; 020EDB18 023b93e2
	adc      r0, r2, r5               ; 020EDB1C 0500a2e0
	lsr      r2, r3, #0xc             ; 020EDB20 2326a0e1
	orr      r2, r2, r0, lsl #20      ; 020EDB24 002a82e1
	str      r2, [r7, #0x70]          ; 020EDB28 702087e5
	ldr      r0, [r7, #0x60]          ; 020EDB2C 600097e5
	add      r1, r0, r2               ; 020EDB30 021080e0
	str      r1, [r7, #0x60]          ; 020EDB34 601087e5
	ldr      r0, [r7, #0x68]          ; 020EDB38 680097e5
	cmp      r1, #0x100000            ; 020EDB3C 010651e3
	sub      r0, r0, r2               ; 020EDB40 020040e0
	str      r0, [r7, #0x68]          ; 020EDB44 680087e5
	blt      .loc_020EDC04            ; 020EDB48 2d0000ba
	ldr      r1, [r7, #0x68]          ; 020EDB4C 681097e5
	sub      r0, r5, #0x100000        ; 020EDB50 010645e2
	cmp      r1, r0                   ; 020EDB54 000051e1
	movle    r0, #0xf                 ; 020EDB58 0f00a0d3
.loc_020EDB5C:
	strle    r0, [r7, #0x38]          ; 020EDB5C 380087d5
	b        .loc_020EDC04            ; 020EDB60 270000ea
.loc_020EDB64:
	ldr      r0, [r7, #0x3c]          ; 020EDB64 3c0097e5
	cmp      r0, #0                   ; 020EDB68 000050e3
	beq      .loc_020EDC04            ; 020EDB6C 2400000a
	bl       Sub_020893F8             ; 020EDB70 206efeeb
	mov      r0, #0x10                ; 020EDB74 1000a0e3
	b        .loc_020EDA04            ; 020EDB78 a1ffffea
.loc_020EDB7C:
	bl       Sub_02089414             ; 020EDB7C 246efeeb
	cmp      r0, #0                   ; 020EDB80 000050e3
	movne    r0, #0x11                ; 020EDB84 1100a013
	strne    r0, [r7, #0x38]          ; 020EDB88 38008715
	b        .loc_020EDC04            ; 020EDB8C 1c0000ea
.loc_020EDB90:
	ldr      r0, [r7, #0x44]          ; 020EDB90 440097e5
	mvn      r4, #0                   ; 020EDB94 0040e0e3
	cmp      r0, r4                   ; 020EDB98 040050e1
	beq      .loc_020EDBA8            ; 020EDB9C 0100000a
	bl       ObjDestroy               ; 020EDBA0 7f5cfeeb
	str      r4, [r7, #0x44]          ; 020EDBA4 444087e5
.loc_020EDBA8:
	ldr      r0, [r7, #0x48]          ; 020EDBA8 480097e5
	mvn      r4, #0                   ; 020EDBAC 0040e0e3
	cmp      r0, r4                   ; 020EDBB0 040050e1
	beq      .loc_020EDBC0            ; 020EDBB4 0100000a
	bl       ObjDestroy               ; 020EDBB8 795cfeeb
	str      r4, [r7, #0x48]          ; 020EDBBC 484087e5
.loc_020EDBC0:
	ldr      r0, [r7, #0x4c]          ; 020EDBC0 4c0097e5
	cmp      r0, #0                   ; 020EDBC4 000050e3
	beq      .loc_020EDBD4            ; 020EDBC8 0100000a
	bl       Sub_0208D7D4             ; 020EDBCC 007ffeeb
	str      r5, [r7, #0x4c]          ; 020EDBD0 4c5087e5
.loc_020EDBD4:
	ldr      r0, [r7, #0x50]          ; 020EDBD4 500097e5
	cmp      r0, #0                   ; 020EDBD8 000050e3
	beq      .loc_020EDBE8            ; 020EDBDC 0100000a
	bl       Sub_0208D7D4             ; 020EDBE0 fb7efeeb
	str      r5, [r7, #0x50]          ; 020EDBE4 505087e5
.loc_020EDBE8:
	ldr      r0, [r7, #0x54]          ; 020EDBE8 540097e5
	cmp      r0, #0                   ; 020EDBEC 000050e3
	beq      .loc_020EDBFC            ; 020EDBF0 0100000a
	bl       Sub_0208D7D4             ; 020EDBF4 f67efeeb
	str      r5, [r7, #0x54]          ; 020EDBF8 545087e5
.loc_020EDBFC:
	mov      r0, r7                   ; 020EDBFC 0700a0e1
	bl       TaskDelete               ; 020EDC00 442dfeeb
.loc_020EDC04:
	mov      r4, #0                   ; 020EDC04 0040a0e3
.loc_020EDC08:
	add      r0, r7, r4, lsl #2       ; 020EDC08 040187e0
	ldr      r0, [r0, #0x4c]          ; 020EDC0C 4c0090e5
	cmp      r0, #0                   ; 020EDC10 000050e3
	beq      .loc_020EDC30            ; 020EDC14 0500000a
	add      r2, r7, r4, lsl #3       ; 020EDC18 842187e0
	ldr      r1, [r2, #0x58]          ; 020EDC1C 581092e5
	ldr      r2, [r2, #0x5c]          ; 020EDC20 5c2092e5
	asr      r1, r1, #0xc             ; 020EDC24 4116a0e1
	asr      r2, r2, #0xc             ; 020EDC28 4226a0e1
	bl       Sub_0208D814             ; 020EDC2C f87efeeb
.loc_020EDC30:
	add      r4, r4, #1               ; 020EDC30 014084e2
	cmp      r4, #3                   ; 020EDC34 030054e3
	blt      .loc_020EDC08            ; 020EDC38 f2ffffba
	add      sp, sp, #0x74            ; 020EDC3C 74d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EDC40 f080bde8
	.word    0x00001333          ; 020EDC44
	.word    0x00000421          ; 020EDC48
	.word    0x00000401          ; 020EDC4C
	.word    0x00000842          ; 020EDC50
	.word    0x00007FFF          ; 020EDC54


Sub_020EDC58::
; General logic (not yet identified)
; arm at 0x020EDC58, 0x24 bytes
; calls: TaskGetCurrent, MsgFreeSlot
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EDC58 08402de9
	bl       TaskGetCurrent           ; 020EDC5C 372dfeeb
	ldr      r0, [r0, #0x24]          ; 020EDC60 240090e5
	bl       MsgFreeSlot              ; 020EDC64 ebdefeeb
	ldr      r0, [pc, #8]             ; 020EDC68 08009fe5
	mov      r1, #0                   ; 020EDC6C 0010a0e3
	str      r1, [r0]                 ; 020EDC70 001080e5
	pop      {r3, pc}                 ; 020EDC74 0880bde8
	.word    0x0223B54C          ; 020EDC78


Sub_020EDC7C::
; General logic (not yet identified)
; arm at 0x020EDC7C, 0x28 bytes
; calls: Sub_020ED3A4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EDC7C 08402de9
	bl       Sub_020ED3A4             ; 020EDC80 c7fdffeb
	cmp      r0, #0                   ; 020EDC84 000050e3
	moveq    r0, #0                   ; 020EDC88 0000a003
	popeq    {r3, pc}                 ; 020EDC8C 0880bd08
	ldr      r0, [r0, #0x38]          ; 020EDC90 380090e5
	cmp      r0, #0xf                 ; 020EDC94 0f0050e3
	moveq    r0, #1                   ; 020EDC98 0100a003
	movne    r0, #0                   ; 020EDC9C 0000a013
	pop      {r3, pc}                 ; 020EDCA0 0880bde8


Sub_020EDCA4::
; General logic (not yet identified)
; arm at 0x020EDCA4, 0x20 bytes
; calls: Sub_020ED3A4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EDCA4 08402de9
	bl       Sub_020ED3A4             ; 020EDCA8 bdfdffeb
	cmp      r0, #0                   ; 020EDCAC 000050e3
	moveq    r0, #1                   ; 020EDCB0 0100a003
	movne    r1, #1                   ; 020EDCB4 0110a013
	strne    r1, [r0, #0x3c]          ; 020EDCB8 3c108015
	movne    r0, r1                   ; 020EDCBC 0100a011
	pop      {r3, pc}                 ; 020EDCC0 0880bde8


Sub_020EDCC4::
; Leaf function (calls nothing)
; arm at 0x020EDCC4, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EDCC4 10009fe5
	ldr      r0, [r0]                 ; 020EDCC8 000090e5
	cmp      r0, #0                   ; 020EDCCC 000050e3
	moveq    r0, #1                   ; 020EDCD0 0100a003
	movne    r0, #0                   ; 020EDCD4 0000a013
	bx       lr                       ; 020EDCD8 1eff2fe1
	.word    0x0223B54C          ; 020EDCDC


Sub_020EDCE0::
; General logic (not yet identified)
; arm at 0x020EDCE0, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020EDCE0 08402de9
	ldr      r0, [pc, #0x14]          ; 020EDCE4 14009fe5
	ldr      r0, [r0]                 ; 020EDCE8 000090e5
	cmp      r0, #0                   ; 020EDCEC 000050e3
	moveq    r0, #0                   ; 020EDCF0 0000a003
	popeq    {r3, pc}                 ; 020EDCF4 0880bd08
	bl       TaskFindById             ; 020EDCF8 172dfeeb
	pop      {r3, pc}                 ; 020EDCFC 0880bde8
	.word    0x0223B550          ; 020EDD00


CacheMpu_020EDD04::
; General logic (not yet identified)
; arm at 0x020EDD04, 0x54 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020EDDF4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020EDD04 70402de9
	ldr      r4, [pc, #0x3c]          ; 020EDD08 3c409fe5
	mov      r6, r0                   ; 020EDD0C 0060a0e1
	ldr      r0, [r4]                 ; 020EDD10 000094e5
	mov      r5, r1                   ; 020EDD14 0150a0e1
	cmp      r0, #0                   ; 020EDD18 000050e3
	movne    r0, #0                   ; 020EDD1C 0000a013
	popne    {r4, r5, r6, pc}         ; 020EDD20 7080bd18
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020EDD24 24009fe5
	; func pointer
	ldr      r1, [pc, #0x24]          ; 020EDD28 24109fe5
	mov      r2, #0x200               ; 020EDD2C 022ca0e3
	bl       CacheMpu_02079040        ; 020EDD30 c22cfeeb
	ldr      r3, [r0, #0x14]          ; 020EDD34 143090e5
	mov      r1, r6                   ; 020EDD38 0610a0e1
	mov      r2, r5                   ; 020EDD3C 0520a0e1
	str      r3, [r4]                 ; 020EDD40 003084e5
	bl       Sub_020EDDF4             ; 020EDD44 2a0000eb
	pop      {r4, r5, r6, pc}         ; 020EDD48 7080bde8
	.word    0x0223B550          ; 020EDD4C
	; func pointer -> Sub_020EDDD0
	.word    0x020EDDD0          ; 020EDD50
	; func pointer -> Sub_020EDDE0
	.word    0x020EDDE0          ; 020EDD54


Sub_020EDD58::
; General logic (not yet identified)
; arm at 0x020EDD58, 0x3C bytes
; calls: Sub_020EDCE0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020EDD58 10402de9
	mov      r4, r0                   ; 020EDD5C 0040a0e1
	bl       Sub_020EDCE0             ; 020EDD60 deffffeb
	cmp      r0, #0                   ; 020EDD64 000050e3
	moveq    r0, #0                   ; 020EDD68 0000a003
	popeq    {r4, pc}                 ; 020EDD6C 1080bd08
	cmp      r4, #0                   ; 020EDD70 000054e3
	blt      .loc_020EDD80            ; 020EDD74 010000ba
	cmp      r4, #2                   ; 020EDD78 020054e3
	ble      .loc_020EDD88            ; 020EDD7C 010000da
.loc_020EDD80:
	mov      r0, #0                   ; 020EDD80 0000a0e3
	pop      {r4, pc}                 ; 020EDD84 1080bde8
.loc_020EDD88:
	str      r4, [r0, #0x34]          ; 020EDD88 344080e5
	mov      r0, #1                   ; 020EDD8C 0100a0e3
	pop      {r4, pc}                 ; 020EDD90 1080bde8


Sub_020EDD94::
; General logic (not yet identified)
; arm at 0x020EDD94, 0x20 bytes
; calls: Sub_020EDCE0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EDD94 08402de9
	bl       Sub_020EDCE0             ; 020EDD98 d0ffffeb
	cmp      r0, #0                   ; 020EDD9C 000050e3
	moveq    r0, #0                   ; 020EDDA0 0000a003
	movne    r1, #1                   ; 020EDDA4 0110a013
	strne    r1, [r0, #0x2c]          ; 020EDDA8 2c108015
	movne    r0, r1                   ; 020EDDAC 0100a011
	pop      {r3, pc}                 ; 020EDDB0 0880bde8


Sub_020EDDB4::
; Leaf function (calls nothing)
; arm at 0x020EDDB4, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EDDB4 10009fe5
	ldr      r0, [r0]                 ; 020EDDB8 000090e5
	cmp      r0, #0                   ; 020EDDBC 000050e3
	moveq    r0, #1                   ; 020EDDC0 0100a003
	movne    r0, #0                   ; 020EDDC4 0000a013
	bx       lr                       ; 020EDDC8 1eff2fe1
	.word    0x0223B550          ; 020EDDCC


Sub_020EDDD0::
; General logic (not yet identified)
; arm at 0x020EDDD0, 0x10 bytes
; calls: TaskGetCurrent, Sub_020EDF44
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EDDD0 08402de9
	bl       TaskGetCurrent           ; 020EDDD4 d92cfeeb
	bl       Sub_020EDF44             ; 020EDDD8 590000eb
	pop      {r3, pc}                 ; 020EDDDC 0880bde8


Sub_020EDDE0::
; Leaf function (calls nothing)
; arm at 0x020EDDE0, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020EDDE0 08009fe5
	mov      r1, #0                   ; 020EDDE4 0010a0e3
	str      r1, [r0]                 ; 020EDDE8 001080e5
	bx       lr                       ; 020EDDEC 1eff2fe1
	.word    0x0223B550          ; 020EDDF0


Sub_020EDDF4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020EDDF4, 0x150 bytes
; calls: Thunk_02088138, Sub_02087A48, Sub_020881FC, ObjCreate, Sub_020EE0A8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020EDDF4 f84f2de9
	sub      sp, sp, #0x38            ; 020EDDF8 38d04de2
	mov      sl, r0                   ; 020EDDFC 00a0a0e1
	add      r4, sl, #0x1c            ; 020EDE00 1c408ae2
	mov      r6, r2                   ; 020EDE04 0260a0e1
	ldm      r1, {r0, r1, r2, r3}     ; 020EDE08 0f0091e8
	stm      r4, {r0, r1, r2, r3}     ; 020EDE0C 0f0084e8
	mov      sb, #0                   ; 020EDE10 0090a0e3
	sub      r0, sb, #1               ; 020EDE14 010049e2
	; ptr 0x02144A2C
	ldr      r1, [pc, #0x120]         ; 020EDE18 20119fe5
	str      sb, [sl, #0x2c]          ; 020EDE1C 2c908ae5
	str      r0, [sl, #0x34]          ; 020EDE20 34008ae5
	mov      r5, #0x33                ; 020EDE24 3350a0e3
	str      sb, [sl, #0x38]          ; 020EDE28 38908ae5
	str      r6, [sl, #0x30]          ; 020EDE2C 30608ae5
	ldrh     r3, [r1]                 ; 020EDE30 b030d1e1
	ldrh     r2, [r1, #2]             ; 020EDE34 b220d1e1
	mov      r0, r5                   ; 020EDE38 0500a0e1
	strh     r3, [sp, #0xc]           ; 020EDE3C bc30cde1
	strh     r2, [sp, #0xe]           ; 020EDE40 be20cde1
	ldrh     r2, [r1, #4]             ; 020EDE44 b420d1e1
	ldrh     r1, [r1, #6]             ; 020EDE48 b610d1e1
	add      r4, sp, #0xc             ; 020EDE4C 0c408de2
	strh     r2, [sp, #0x10]          ; 020EDE50 b021cde1
	strh     r1, [sp, #0x12]          ; 020EDE54 b211cde1
	bl       Thunk_02088138           ; 020EDE58 b668feeb
	ldrb     r1, [sl, #0x29]          ; 020EDE5C 2910dae5
	add      r0, sl, #0x24            ; 020EDE60 24008ae2
	mov      r2, r5                   ; 020EDE64 0520a0e1
	stm      sp, {r1, r4}             ; 020EDE68 12008de8
	str      r0, [sp, #8]             ; 020EDE6C 08008de5
	ldr      r0, [sl, #0x1c]          ; 020EDE70 1c009ae5
	ldr      r1, [sl, #0x20]          ; 020EDE74 20109ae5
	mov      r3, sb                   ; 020EDE78 0930a0e1
	bl       Sub_02087A48             ; 020EDE7C f166feeb
	mov      r0, r5                   ; 020EDE80 0500a0e1
	bl       Sub_020881FC             ; 020EDE84 dc68feeb
	mov      r0, #0x65                ; 020EDE88 6500a0e3
	strb     sb, [sp, #0x2c]          ; 020EDE8C 2c90cde5
	strb     sb, [sp, #0x2d]          ; 020EDE90 2d90cde5
	str      r0, [sp, #0x14]          ; 020EDE94 14008de5
	mov      r7, sb                   ; 020EDE98 0970a0e1
	mov      r8, #0xb                 ; 020EDE9C 0b80a0e3
	mov      fp, #1                   ; 020EDEA0 01b0a0e3
	mov      r6, sb                   ; 020EDEA4 0960a0e1
	add      r5, sp, #0x14            ; 020EDEA8 14508de2
	mov      r4, #0x14                ; 020EDEAC 1440a0e3
.loc_020EDEB0:
	ldrsh    r0, [sl, #0x24]          ; 020EDEB0 f402dae1
	cmp      sb, #3                   ; 020EDEB4 030059e3
	mov      r1, r6                   ; 020EDEB8 0610a0e1
	lsl      r0, r0, #3               ; 020EDEBC 8001a0e1
	add      r0, r0, #0x28            ; 020EDEC0 280080e2
	mla      r0, sb, r4, r0           ; 020EDEC4 990420e0
	str      r0, [sp, #0x18]          ; 020EDEC8 18008de5
	ldrsh    r0, [sl, #0x26]          ; 020EDECC f602dae1
	mov      r3, #0                   ; 020EDED0 0030a0e3
	lsl      r0, r0, #3               ; 020EDED4 8001a0e1
	add      r0, r0, #0x12            ; 020EDED8 120080e2
	str      r0, [sp, #0x1c]          ; 020EDEDC 1c008de5
	moveq    r0, r8                   ; 020EDEE0 0800a001
	movne    r0, r7                   ; 020EDEE4 0700a011
	str      r0, [sp, #0x24]          ; 020EDEE8 24008de5
	ldr      r0, [sl, #0x1c]          ; 020EDEEC 1c009ae5
	cmp      r0, #0                   ; 020EDEF0 000050e3
	str      r5, [sp]                 ; 020EDEF4 00508de5
	ldrb     r2, [sl, #0x28]          ; 020EDEF8 2820dae5
	movne    r1, fp                   ; 020EDEFC 0b10a011
	mov      r0, #0x79                ; 020EDF00 7900a0e3
	bl       ObjCreate                ; 020EDF04 a85afeeb
	add      r1, sl, sb, lsl #2       ; 020EDF08 09118ae0
	add      sb, sb, #1               ; 020EDF0C 019089e2
	str      r0, [r1, #0x44]          ; 020EDF10 440081e5
	cmp      sb, #4                   ; 020EDF14 040059e3
	blt      .loc_020EDEB0            ; 020EDF18 e4ffffba
	ldr      r2, [sl, #0x30]          ; 020EDF1C 30209ae5
	mvn      r1, #0                   ; 020EDF20 0010e0e3
	mov      r0, sl                   ; 020EDF24 0a00a0e1
	str      r2, [sl, #0x3c]          ; 020EDF28 3c208ae5
	str      r1, [sl, #0x40]          ; 020EDF2C 40108ae5
	bl       Sub_020EE0A8             ; 020EDF30 5c0000eb
	mov      r0, #1                   ; 020EDF34 0100a0e3
	add      sp, sp, #0x38            ; 020EDF38 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EDF3C f88fbde8
	.word    0x02144A2C          ; 020EDF40


Sub_020EDF44::
; General logic (not yet identified)
; arm at 0x020EDF44, 0xDC bytes
; calls: Sub_020EE020, TaskDelete, Sub_020EE0A8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020EDF44 10402de9
	mov      r4, r0                   ; 020EDF48 0040a0e1
	ldr      r1, [r4, #0x2c]          ; 020EDF4C 2c1094e5
	cmp      r1, #0                   ; 020EDF50 000051e3
	beq      .loc_020EDF6C            ; 020EDF54 0400000a
	bl       Sub_020EE020             ; 020EDF58 300000eb
	mov      r0, r4                   ; 020EDF5C 0400a0e1
	bl       TaskDelete               ; 020EDF60 6c2cfeeb
	mov      r0, #1                   ; 020EDF64 0100a0e3
	pop      {r4, pc}                 ; 020EDF68 1080bde8
.loc_020EDF6C:
	ldr      r0, [r4, #0x34]          ; 020EDF6C 340094e5
	cmp      r0, #0                   ; 020EDF70 000050e3
	blt      .loc_020EDFD8            ; 020EDF74 170000ba
	cmp      r0, #2                   ; 020EDF78 020050e3
	bgt      .loc_020EDFD8            ; 020EDF7C 150000ca
	cmp      r0, #0                   ; 020EDF80 000050e3
	bne      .loc_020EDF98            ; 020EDF84 0300001a
	ldr      r0, [r4, #0x38]          ; 020EDF88 380094e5
	cmp      r0, #0                   ; 020EDF8C 000050e3
	ldrne    r0, [r4, #0x30]          ; 020EDF90 30009415
	strne    r0, [r4, #0x3c]          ; 020EDF94 3c008415
.loc_020EDF98:
	ldr      r0, [r4, #0x34]          ; 020EDF98 340094e5
	cmp      r0, #1                   ; 020EDF9C 010050e3
	bne      .loc_020EDFB4            ; 020EDFA0 0300001a
	ldr      r0, [r4, #0x38]          ; 020EDFA4 380094e5
	cmp      r0, #1                   ; 020EDFA8 010050e3
	movne    r0, #1                   ; 020EDFAC 0100a013
	strne    r0, [r4, #0x54]          ; 020EDFB0 54008415
.loc_020EDFB4:
	ldr      r0, [r4, #0x34]          ; 020EDFB4 340094e5
	cmp      r0, #2                   ; 020EDFB8 020050e3
	bne      .loc_020EDFD0            ; 020EDFBC 0300001a
	ldr      r0, [r4, #0x38]          ; 020EDFC0 380094e5
	cmp      r0, #2                   ; 020EDFC4 020050e3
	movne    r0, #0                   ; 020EDFC8 0000a013
	strne    r0, [r4, #0x3c]          ; 020EDFCC 3c008415
.loc_020EDFD0:
	ldr      r0, [r4, #0x34]          ; 020EDFD0 340094e5
	str      r0, [r4, #0x38]          ; 020EDFD4 380084e5
.loc_020EDFD8:
	ldr      r0, [r4, #0x38]          ; 020EDFD8 380094e5
	cmp      r0, #1                   ; 020EDFDC 010050e3
	bne      .loc_020EE010            ; 020EDFE0 0a00001a
	ldr      r1, [r4, #0x40]          ; 020EDFE4 401094e5
	cmp      r1, #0                   ; 020EDFE8 000051e3
	ble      .loc_020EE010            ; 020EDFEC 070000da
	ldr      r0, [r4, #0x54]          ; 020EDFF0 540094e5
	sub      r0, r0, #1               ; 020EDFF4 010040e2
	cmp      r0, #0                   ; 020EDFF8 000050e3
	str      r0, [r4, #0x54]          ; 020EDFFC 540084e5
	suble    r1, r1, #1               ; 020EE000 011041d2
	movle    r0, #1                   ; 020EE004 0100a0d3
	strle    r1, [r4, #0x3c]          ; 020EE008 3c1084d5
	strle    r0, [r4, #0x54]          ; 020EE00C 540084d5
.loc_020EE010:
	mov      r0, r4                   ; 020EE010 0400a0e1
	bl       Sub_020EE0A8             ; 020EE014 230000eb
	mov      r0, #1                   ; 020EE018 0100a0e3
	pop      {r4, pc}                 ; 020EE01C 1080bde8


Sub_020EE020::
; Contains a loop
; arm at 0x020EE020, 0x88 bytes
; calls: ObjDestroy, Sub_0207B7B0, GfxDrawClipped
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020EE020 78402de9
	sub      sp, sp, #0xc             ; 020EE024 0cd04de2
	mov      r4, r0                   ; 020EE028 0040a0e1
	mov      r6, #0                   ; 020EE02C 0060a0e3
	mvn      r5, #0                   ; 020EE030 0050e0e3
.loc_020EE034:
	add      r0, r4, r6, lsl #2       ; 020EE034 060184e0
	ldr      r0, [r0, #0x44]          ; 020EE038 440090e5
	cmp      r0, r5                   ; 020EE03C 050050e1
	beq      .loc_020EE050            ; 020EE040 0200000a
	bl       ObjDestroy               ; 020EE044 565bfeeb
	add      r0, r4, r6, lsl #2       ; 020EE048 060184e0
	str      r5, [r0, #0x44]          ; 020EE04C 445080e5
.loc_020EE050:
	add      r6, r6, #1               ; 020EE050 016086e2
	cmp      r6, #4                   ; 020EE054 040056e3
	blt      .loc_020EE034            ; 020EE058 f5ffffba
	mov      r6, #0x20                ; 020EE05C 2060a0e3
	str      r6, [sp]                 ; 020EE060 00608de5
	mov      r5, #0                   ; 020EE064 0050a0e3
	ldr      r0, [r4, #0x1c]          ; 020EE068 1c0094e5
	ldr      r1, [r4, #0x20]          ; 020EE06C 201094e5
	mov      r2, r5                   ; 020EE070 0520a0e1
	mov      r3, r5                   ; 020EE074 0530a0e1
	bl       Sub_0207B7B0             ; 020EE078 cc35feeb
	str      r6, [sp]                 ; 020EE07C 00608de5
	mov      r0, #0x18                ; 020EE080 1800a0e3
	stmib    sp, {r0, r5}             ; 020EE084 21008de9
	ldr      r0, [r4, #0x1c]          ; 020EE088 1c0094e5
	ldr      r1, [r4, #0x20]          ; 020EE08C 201094e5
	mov      r2, r5                   ; 020EE090 0520a0e1
	mov      r3, r5                   ; 020EE094 0530a0e1
	bl       GfxDrawClipped           ; 020EE098 153dfeeb
	mov      r0, #1                   ; 020EE09C 0100a0e3
	add      sp, sp, #0xc             ; 020EE0A0 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020EE0A4 7880bde8


Sub_020EE0A8::
; Uses multiply instructions
; arm at 0x020EE0A8, 0x104 bytes
; calls: ObjFlagsSet, ObjFlagsClear, ObjSetAnim
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EE0A8 38402de9
	mov      r4, r0                   ; 020EE0AC 0040a0e1
	ldr      r5, [r4, #0x3c]          ; 020EE0B0 3c5094e5
	ldr      r0, [r4, #0x40]          ; 020EE0B4 400094e5
	cmp      r0, r5                   ; 020EE0B8 050050e1
	popeq    {r3, r4, r5, pc}         ; 020EE0BC 3880bd08
	cmp      r5, #0x64                ; 020EE0C0 640055e3
	ldr      r0, [r4, #0x44]          ; 020EE0C4 440094e5
	mov      r1, #2                   ; 020EE0C8 0210a0e3
	bge      .loc_020EE0D8            ; 020EE0CC 010000aa
	bl       ObjFlagsSet              ; 020EE0D0 eb5bfeeb
	b        .loc_020EE110            ; 020EE0D4 0d0000ea
.loc_020EE0D8:
	bl       ObjFlagsClear            ; 020EE0D8 f35bfeeb
	ldr      r2, [pc, #0xc0]          ; 020EE0DC c0209fe5
	lsr      r0, r5, #0x1f            ; 020EE0E0 a50fa0e1
	smull    r1, ip, r2, r5           ; 020EE0E4 9215cce0
	add      ip, r0, ip, asr #5       ; 020EE0E8 ccc280e0
	ldr      r3, [pc, #0xb4]          ; 020EE0EC b4309fe5
	lsr      r0, ip, #0x1f            ; 020EE0F0 ac0fa0e1
	smull    r2, r1, r3, ip           ; 020EE0F4 932cc1e0
	add      r1, r0, r1, asr #2       ; 020EE0F8 411180e0
	mov      r2, #0xa                 ; 020EE0FC 0a20a0e3
	smull    r1, r0, r2, r1           ; 020EE100 9211c0e0
	ldr      r0, [r4, #0x44]          ; 020EE104 440094e5
	sub      r1, ip, r1               ; 020EE108 01104ce0
	bl       ObjSetAnim               ; 020EE10C 7b5bfeeb
.loc_020EE110:
	ldr      r5, [r4, #0x3c]          ; 020EE110 3c5094e5
	ldr      r0, [r4, #0x48]          ; 020EE114 480094e5
	cmp      r5, #0xa                 ; 020EE118 0a0055e3
	mov      r1, #2                   ; 020EE11C 0210a0e3
	bge      .loc_020EE12C            ; 020EE120 010000aa
	bl       ObjFlagsSet              ; 020EE124 d65bfeeb
	b        .loc_020EE160            ; 020EE128 0c0000ea
.loc_020EE12C:
	bl       ObjFlagsClear            ; 020EE12C de5bfeeb
	ldr      r3, [pc, #0x70]          ; 020EE130 70309fe5
	lsr      r0, r5, #0x1f            ; 020EE134 a50fa0e1
	smull    r1, ip, r3, r5           ; 020EE138 9315cce0
	add      ip, r0, ip, asr #2       ; 020EE13C 4cc180e0
	smull    r2, r1, r3, ip           ; 020EE140 932cc1e0
	lsr      r0, ip, #0x1f            ; 020EE144 ac0fa0e1
	add      r1, r0, r1, asr #2       ; 020EE148 411180e0
	mov      r2, #0xa                 ; 020EE14C 0a20a0e3
	smull    r1, r0, r2, r1           ; 020EE150 9211c0e0
	ldr      r0, [r4, #0x48]          ; 020EE154 480094e5
	sub      r1, ip, r1               ; 020EE158 01104ce0
	bl       ObjSetAnim               ; 020EE15C 675bfeeb
.loc_020EE160:
	ldr      r3, [r4, #0x3c]          ; 020EE160 3c3094e5
	ldr      r2, [pc, #0x3c]          ; 020EE164 3c209fe5
	lsr      r0, r3, #0x1f            ; 020EE168 a30fa0e1
	smull    r1, r5, r2, r3           ; 020EE16C 9213c5e0
	add      r5, r0, r5, asr #2       ; 020EE170 455180e0
	mov      r1, #0xa                 ; 020EE174 0a10a0e3
	smull    r2, r0, r1, r5           ; 020EE178 9125c0e0
	ldr      r0, [r4, #0x4c]          ; 020EE17C 4c0094e5
	mov      r1, #2                   ; 020EE180 0210a0e3
	sub      r5, r3, r2               ; 020EE184 025043e0
	bl       ObjFlagsClear            ; 020EE188 c75bfeeb
	ldr      r0, [r4, #0x4c]          ; 020EE18C 4c0094e5
	mov      r1, r5                   ; 020EE190 0510a0e1
	bl       ObjSetAnim               ; 020EE194 595bfeeb
	ldr      r0, [r4, #0x3c]          ; 020EE198 3c0094e5
	str      r0, [r4, #0x40]          ; 020EE19C 400084e5
	pop      {r3, r4, r5, pc}         ; 020EE1A0 3880bde8
	.word    0x51EB851F          ; 020EE1A4
	.word    0x66666667          ; 020EE1A8


Sub_020EE1AC::
; General logic (not yet identified)
; arm at 0x020EE1AC, 0x24 bytes
; calls: TaskFindById
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020EE1AC 08402de9
	ldr      r0, [pc, #0x14]          ; 020EE1B0 14009fe5
	ldr      r0, [r0]                 ; 020EE1B4 000090e5
	cmp      r0, #0                   ; 020EE1B8 000050e3
	moveq    r0, #0                   ; 020EE1BC 0000a003
	popeq    {r3, pc}                 ; 020EE1C0 0880bd08
	bl       TaskFindById             ; 020EE1C4 e42bfeeb
	pop      {r3, pc}                 ; 020EE1C8 0880bde8
	.word    0x0223B554          ; 020EE1CC


CacheMpu_020EE1D0::
; General logic (not yet identified)
; arm at 0x020EE1D0, 0x4C bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020EE370
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EE1D0 38402de9
	ldr      r4, [pc, #0x34]          ; 020EE1D4 34409fe5
	mov      r5, r0                   ; 020EE1D8 0050a0e1
	ldr      r0, [r4]                 ; 020EE1DC 000094e5
	cmp      r0, #0                   ; 020EE1E0 000050e3
	movne    r0, #0                   ; 020EE1E4 0000a013
	popne    {r3, r4, r5, pc}         ; 020EE1E8 3880bd18
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020EE1EC 20009fe5
	; func pointer
	ldr      r1, [pc, #0x20]          ; 020EE1F0 20109fe5
	mov      r2, #0x200               ; 020EE1F4 022ca0e3
	bl       CacheMpu_02079040        ; 020EE1F8 902bfeeb
	ldr      r2, [r0, #0x14]          ; 020EE1FC 142090e5
	mov      r1, r5                   ; 020EE200 0510a0e1
	str      r2, [r4]                 ; 020EE204 002084e5
	bl       Sub_020EE370             ; 020EE208 580000eb
	pop      {r3, r4, r5, pc}         ; 020EE20C 3880bde8
	.word    0x0223B554          ; 020EE210
	; func pointer -> Sub_020EE34C
	.word    0x020EE34C          ; 020EE214
	; func pointer -> Sub_020EE35C
	.word    0x020EE35C          ; 020EE218

