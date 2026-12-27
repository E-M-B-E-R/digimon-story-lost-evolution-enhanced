; cache_mpu/cache_mpu_0202CD3C.s  0x0202CD3C-0x020305B8  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


Sub_0202CD3C::
; Contains a loop
; arm at 0x0202CD3C, 0x48 bytes
; calls: Sub_0202CC20
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0202CD3C 08402de9
	ldr      r0, [r0]                 ; 0202CD40 000090e5
	ldr      r0, [r0, #0x10]          ; 0202CD44 100090e5
	cmp      r0, #0                   ; 0202CD48 000050e3
	beq      .loc_0202CD78            ; 0202CD4C 0900000a
.loc_0202CD50:
	ldrh     r2, [r0]                 ; 0202CD50 b020d0e1
	cmp      r2, r1                   ; 0202CD54 010052e1
	ldrhls   r2, [r0, #2]             ; 0202CD58 b220d091
	cmpls    r1, r2                   ; 0202CD5C 02005191
	bhi      .loc_0202CD6C            ; 0202CD60 0100008a
	bl       Sub_0202CC20             ; 0202CD64 adffffeb
	pop      {r3, pc}                 ; 0202CD68 0880bde8
.loc_0202CD6C:
	ldr      r0, [r0, #8]             ; 0202CD6C 080090e5
	cmp      r0, #0                   ; 0202CD70 000050e3
	bne      .loc_0202CD50            ; 0202CD74 f5ffff1a
.loc_0202CD78:
	ldr      r0, [pc]                 ; 0202CD78 00009fe5
	pop      {r3, pc}                 ; 0202CD7C 0880bde8
	.word    0x0000FFFF          ; 0202CD80


Strlen_0202CD84::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202CD84, 0x4C bytes, class: strlen
; called from 4 known site(s)
	.arm
	ldr      ip, [r0]                 ; 0202CD84 00c090e5
	ldr      r3, [ip, #0xc]           ; 0202CD88 0c309ce5
	cmp      r3, #0                   ; 0202CD8C 000053e3
	beq      .loc_0202CDC8            ; 0202CD90 0c00000a
.loc_0202CD94:
	ldrh     r2, [r3]                 ; 0202CD94 b020d3e1
	cmp      r2, r1                   ; 0202CD98 010052e1
	ldrhls   r0, [r3, #2]             ; 0202CD9C b200d391
	cmpls    r1, r0                   ; 0202CDA0 00005191
	bhi      .loc_0202CDBC            ; 0202CDA4 0400008a
	sub      r0, r1, r2               ; 0202CDA8 020041e0
	add      r1, r3, #8               ; 0202CDAC 081083e2
	add      r0, r0, r0, lsl #1       ; 0202CDB0 800080e0
	add      r0, r1, r0               ; 0202CDB4 000081e0
	bx       lr                       ; 0202CDB8 1eff2fe1
.loc_0202CDBC:
	ldr      r3, [r3, #4]             ; 0202CDBC 043093e5
	cmp      r3, #0                   ; 0202CDC0 000053e3
	bne      .loc_0202CD94            ; 0202CDC4 f2ffff1a
.loc_0202CDC8:
	add      r0, ip, #4               ; 0202CDC8 04008ce2
	bx       lr                       ; 0202CDCC 1eff2fe1


Sub_0202CDD0::
; Contains a loop
; arm at 0x0202CDD0, 0xAC bytes
; calls: Sub_0202CD3C, Strlen_0202CD84
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0202CDD0 f8472de9
	sub      sp, sp, #4               ; 0202CDD4 04d04de2
	mov      r8, r0                   ; 0202CDD8 0080a0e1
	str      r2, [sp]                 ; 0202CDDC 00208de5
	ldr      r5, [r8, #4]             ; 0202CDE0 045098e5
	add      r0, sp, #0               ; 0202CDE4 00008de2
	mov      r7, r1                   ; 0202CDE8 0170a0e1
	mov      r6, r3                   ; 0202CDEC 0360a0e1
	mov      r4, #0                   ; 0202CDF0 0040a0e3
	blx      r5                       ; 0202CDF4 35ff2fe1
	movs     r1, r0                   ; 0202CDF8 0010b0e1
	beq      .loc_0202CE4C            ; 0202CDFC 1200000a
	ldr      sb, [pc, #0x70]          ; 0202CE00 70909fe5
	add      sl, sp, #0               ; 0202CE04 00a08de2
.loc_0202CE08:
	cmp      r1, #0xa                 ; 0202CE08 0a0051e3
	beq      .loc_0202CE4C            ; 0202CE0C 0e00000a
	mov      r0, r8                   ; 0202CE10 0800a0e1
	bl       Sub_0202CD3C             ; 0202CE14 c8ffffeb
	mov      r1, r0                   ; 0202CE18 0010a0e1
	cmp      r1, sb                   ; 0202CE1C 090051e1
	ldreq    r0, [r8]                 ; 0202CE20 00009805
	ldrheq   r1, [r0, #2]             ; 0202CE24 b210d001
	mov      r0, r8                   ; 0202CE28 0800a0e1
	bl       Strlen_0202CD84          ; 0202CE2C d4ffffeb
	ldrsb    r1, [r0, #2]             ; 0202CE30 d210d0e1
	mov      r0, sl                   ; 0202CE34 0a00a0e1
	add      r1, r7, r1               ; 0202CE38 011087e0
	add      r4, r4, r1               ; 0202CE3C 014084e0
	blx      r5                       ; 0202CE40 35ff2fe1
	movs     r1, r0                   ; 0202CE44 0010b0e1
	bne      .loc_0202CE08            ; 0202CE48 eeffff1a
.loc_0202CE4C:
	cmp      r6, #0                   ; 0202CE4C 000056e3
	beq      .loc_0202CE64            ; 0202CE50 0300000a
	cmp      r1, #0xa                 ; 0202CE54 0a0051e3
	ldreq    r0, [sp]                 ; 0202CE58 00009d05
	movne    r0, #0                   ; 0202CE5C 0000a013
	str      r0, [r6]                 ; 0202CE60 000086e5
.loc_0202CE64:
	cmp      r4, #0                   ; 0202CE64 000054e3
	subgt    r4, r4, r7               ; 0202CE68 074044c0
	mov      r0, r4                   ; 0202CE6C 0400a0e1
	add      sp, sp, #4               ; 0202CE70 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0202CE74 f887bde8
	.word    0x0000FFFF          ; 0202CE78


Memcpy_0202CE7C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202CE7C, 0x74 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0202CE7C f8412de9
	sub      sp, sp, #0xc             ; 0202CE80 0cd04de2
	add      r4, sp, #0               ; 0202CE84 00408de2
	mov      r3, #0                   ; 0202CE88 0030a0e3
	mov      r8, r0                   ; 0202CE8C 0080a0e1
	str      r2, [sp, #8]             ; 0202CE90 08208de5
	str      r3, [r4]                 ; 0202CE94 003084e5
	str      r3, [r4, #4]             ; 0202CE98 043084e5
	ldr      r7, [r8, #4]             ; 0202CE9C 047098e5
	add      r0, sp, #8               ; 0202CEA0 08008de2
	mov      r4, r1                   ; 0202CEA4 0140a0e1
	mov      r6, #1                   ; 0202CEA8 0160a0e3
	blx      r7                       ; 0202CEAC 37ff2fe1
	cmp      r0, #0                   ; 0202CEB0 000050e3
	beq      .loc_0202CED4            ; 0202CEB4 0600000a
	add      r5, sp, #8               ; 0202CEB8 08508de2
.loc_0202CEBC:
	cmp      r0, #0xa                 ; 0202CEBC 0a0050e3
	mov      r0, r5                   ; 0202CEC0 0500a0e1
	addeq    r6, r6, #1               ; 0202CEC4 01608602
	blx      r7                       ; 0202CEC8 37ff2fe1
	cmp      r0, #0                   ; 0202CECC 000050e3
	bne      .loc_0202CEBC            ; 0202CED0 f9ffff1a
.loc_0202CED4:
	ldr      r0, [r8]                 ; 0202CED4 000098e5
	ldrsb    r0, [r0, #1]             ; 0202CED8 d100d0e1
	add      r0, r4, r0               ; 0202CEDC 000084e0
	mul      r0, r6, r0               ; 0202CEE0 960000e0
	sub      r0, r0, r4               ; 0202CEE4 040040e0
	add      sp, sp, #0xc             ; 0202CEE8 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0202CEEC f881bde8


Sub_0202CEF0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202CEF0, 0x94 bytes
; calls: Sub_0202CDD0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0202CEF0 f8432de9
	sub      sp, sp, #8               ; 0202CEF4 08d04de2
	mov      r6, r2                   ; 0202CEF8 0260a0e1
	ldr      r2, [sp, #0x28]          ; 0202CEFC 28209de5
	add      sb, sp, #0               ; 0202CF00 00908de2
	mov      r4, #0                   ; 0202CF04 0040a0e3
	mov      r8, r0                   ; 0202CF08 0080a0e1
	mov      r7, r1                   ; 0202CF0C 0170a0e1
	mov      r5, r3                   ; 0202CF10 0350a0e1
	str      r4, [sb]                 ; 0202CF14 004089e5
	str      r4, [sb, #4]             ; 0202CF18 044089e5
	cmp      r2, #0                   ; 0202CF1C 000052e3
	mov      r4, #1                   ; 0202CF20 0140a0e3
	beq      .loc_0202CF58            ; 0202CF24 0b00000a
	add      sb, sp, #0x28            ; 0202CF28 28908de2
.loc_0202CF2C:
	mov      r0, r7                   ; 0202CF2C 0700a0e1
	mov      r1, r6                   ; 0202CF30 0610a0e1
	mov      r3, sb                   ; 0202CF34 0930a0e1
	bl       Sub_0202CDD0             ; 0202CF38 a4ffffeb
	ldr      r1, [sp]                 ; 0202CF3C 00109de5
	ldr      r2, [sp, #0x28]          ; 0202CF40 28209de5
	cmp      r0, r1                   ; 0202CF44 010050e1
	strgt    r0, [sp]                 ; 0202CF48 00008dc5
	add      r4, r4, #1               ; 0202CF4C 014084e2
	cmp      r2, #0                   ; 0202CF50 000052e3
	bne      .loc_0202CF2C            ; 0202CF54 f4ffff1a
.loc_0202CF58:
	ldr      r0, [r7]                 ; 0202CF58 000097e5
	sub      r2, r4, #1               ; 0202CF5C 012044e2
	ldrsb    r1, [r0, #1]             ; 0202CF60 d110d0e1
	ldr      r0, [sp]                 ; 0202CF64 00009de5
	add      r1, r5, r1               ; 0202CF68 011085e0
	mul      r1, r2, r1               ; 0202CF6C 920101e0
	sub      r1, r1, r5               ; 0202CF70 051041e0
	str      r1, [sp, #4]             ; 0202CF74 04108de5
	stm      r8, {r0, r1}             ; 0202CF78 030088e8
	add      sp, sp, #8               ; 0202CF7C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0202CF80 f883bde8


Sub_0202CF84::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202CF84, 0xF0 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0202CF84 f0472de9
	mov      sl, #3                   ; 0202CF88 03a0a0e3
	ldr      r7, [sp, #0x20]          ; 0202CF8C 20709de5
	ldr      r6, [sp, #0x24]          ; 0202CF90 24609de5
	; ptr 0x0211C0A0
	ldr      r8, [pc, #0xdc]          ; 0202CF94 dc809fe5
	mov      r5, #0                   ; 0202CF98 0050a0e3
	mov      sb, sl                   ; 0202CF9C 0a90a0e1
	mvn      r4, #0                   ; 0202CFA0 0040e0e3
.loc_0202CFA4:
	and      ip, r3, r4, lsl r6       ; 0202CFA4 14c603e0
	cmp      ip, r1                   ; 0202CFA8 01005ce1
	and      lr, r2, r4, lsl r7       ; 0202CFAC 14e702e0
	bhi      .loc_0202CFE8            ; 0202CFB0 0c00008a
	mla      r5, r2, ip, r5           ; 0202CFB4 925c25e0
	cmp      lr, r0                   ; 0202CFB8 00005ee1
	bhi      .loc_0202CFD8            ; 0202CFBC 0500008a
	sub      r3, r3, ip               ; 0202CFC0 0c3043e0
	mla      r5, lr, r3, r5           ; 0202CFC4 9e5325e0
	sub      r0, r0, lr               ; 0202CFC8 0e0040e0
	sub      r1, r1, ip               ; 0202CFCC 0c1041e0
	sub      r2, r2, lr               ; 0202CFD0 0e2042e0
	b        .loc_0202D030            ; 0202CFD4 150000ea
.loc_0202CFD8:
	mov      r2, lr                   ; 0202CFD8 0e20a0e1
	sub      r1, r1, ip               ; 0202CFDC 0c1041e0
	sub      r3, r3, ip               ; 0202CFE0 0c3043e0
	b        .loc_0202D030            ; 0202CFE4 110000ea
.loc_0202CFE8:
	cmp      lr, r0                   ; 0202CFE8 00005ee1
	mvn      r3, r4, lsl r6           ; 0202CFEC 1436e0e1
	bhi      .loc_0202D008            ; 0202CFF0 0400008a
	mla      r5, lr, ip, r5           ; 0202CFF4 9e5c25e0
	mov      r3, ip                   ; 0202CFF8 0c30a0e1
	sub      r0, r0, lr               ; 0202CFFC 0e0040e0
	sub      r2, r2, lr               ; 0202D000 0e2042e0
	b        .loc_0202D030            ; 0202D004 090000ea
.loc_0202D008:
	and      r2, r1, r4, lsl r6       ; 0202D008 142601e0
	mla      r5, lr, r2, r5           ; 0202D00C 9e5225e0
	and      r2, r0, r4, lsl r7       ; 0202D010 142700e0
	mvn      r4, r4, lsl r7           ; 0202D014 1447e0e1
	add      r2, r5, r2, lsl r6       ; 0202D018 122685e0
	and      r1, r1, r3               ; 0202D01C 031001e0
	add      r1, r2, r1, lsl r7       ; 0202D020 111782e0
	and      r0, r0, r4               ; 0202D024 040000e0
	add      r0, r1, r0               ; 0202D028 000081e0
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0202D02C f087bde8
.loc_0202D030:
	cmp      r2, #8                   ; 0202D030 080052e3
	movge    r6, sl                   ; 0202D034 0a60a0a1
	movlt    r6, r2                   ; 0202D038 0260a0b1
	clzlt    r6, r6                   ; 0202D03C 166f6fb1
	rsblt    r6, r6, #0x1f            ; 0202D040 1f6066b2
	cmp      r3, #8                   ; 0202D044 080053e3
	movge    r7, sb                   ; 0202D048 0970a0a1
	movlt    r7, r3                   ; 0202D04C 0370a0b1
	clzlt    r7, r7                   ; 0202D050 177f6fb1
	rsblt    r7, r7, #0x1f            ; 0202D054 1f7067b2
	add      r7, r8, r7, lsl #3       ; 0202D058 877188e0
	add      ip, r7, r6, lsl #1       ; 0202D05C 86c087e0
	ldrb     r7, [r7, r6, lsl #1]     ; 0202D060 8670d7e7
	ldrb     r6, [ip, #1]             ; 0202D064 0160dce5
	str      r7, [sp, #0x20]          ; 0202D068 20708de5
	str      r6, [sp, #0x24]          ; 0202D06C 24608de5
	b        .loc_0202CFA4            ; 0202D070 cbffffea


Sub_0202D074::
; General logic (not yet identified)
; arm at 0x0202D074, 0x8 bytes
; called from 0 known site(s)
	.arm
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0202D074 f087bde8
	.word    0x0211C0A0          ; 0202D078


Sub_0202D07C::
; Leaf function (calls nothing)
; arm at 0x0202D07C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldrb     r3, [r0, #1]             ; 0202D07C 0130d0e5
	; ptr 0x0211C0C0
	ldr      r2, [pc, #0xc]           ; 0202D080 0c209fe5
	ldrb     r1, [r0]                 ; 0202D084 0010d0e5
	add      r0, r2, r3, lsl #4       ; 0202D088 030282e0
	ldr      r0, [r0, r1, lsl #2]     ; 0202D08C 010190e7
	bx       lr                       ; 0202D090 1eff2fe1
	.word    0x0211C0C0          ; 0202D094


Sub_0202D098::
; Contains a loop
; arm at 0x0202D098, 0x138 bytes
; calls: Memcpy_02007EF0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202D098 38402de9
	cmp      r3, #8                   ; 0202D09C 080053e3
	ldreq    r4, [sp, #0x10]          ; 0202D0A0 10409d05
	mov      ip, r0                   ; 0202D0A4 00c0a0e1
	ldr      r0, [sp, #0x14]          ; 0202D0A8 14009de5
	cmpeq    r4, #8                   ; 0202D0AC 08005403
	bne      .loc_0202D0C8            ; 0202D0B0 0400001a
	ldr      r2, [sp, #0x18]          ; 0202D0B4 18209de5
	mov      r1, ip                   ; 0202D0B8 0c10a0e1
	lsl      r2, r2, #3               ; 0202D0BC 8221a0e1
	bl       Memcpy_02007EF0          ; 0202D0C0 8a6bffeb
	pop      {r3, r4, r5, pc}         ; 0202D0C4 3880bde8
.loc_0202D0C8:
	ldr      r4, [sp, #0x18]          ; 0202D0C8 18409de5
	cmp      r4, #4                   ; 0202D0CC 040054e3
	bne      .loc_0202D128            ; 0202D0D0 1400001a
	lsl      r5, r1, #2               ; 0202D0D4 0151a0e1
	add      r4, r5, r3, lsl #2       ; 0202D0D8 034185e0
	mvn      r3, #0                   ; 0202D0DC 0030e0e3
	rsb      r4, r4, #0x20            ; 0202D0E0 204064e2
	lsr      r3, r3, r5               ; 0202D0E4 3335a0e1
	add      r1, r4, r1, lsl #2       ; 0202D0E8 011184e0
	lsl      r3, r3, r1               ; 0202D0EC 1331a0e1
	ldr      r1, [sp, #0x10]          ; 0202D0F0 10109de5
	add      r2, ip, r2, lsl #2       ; 0202D0F4 02218ce0
	add      r5, r2, r1, lsl #2       ; 0202D0F8 015182e0
	and      r1, r0, r3, lsr r4       ; 0202D0FC 331400e0
	mvn      r3, r3, lsr r4           ; 0202D100 3334e0e1
	cmp      r2, r5                   ; 0202D104 050052e1
	pophs    {r3, r4, r5, pc}         ; 0202D108 3880bd28
.loc_0202D10C:
	ldr      r0, [r2]                 ; 0202D10C 000092e5
	and      r0, r0, r3               ; 0202D110 030000e0
	orr      r0, r1, r0               ; 0202D114 000081e1
	str      r0, [r2], #4             ; 0202D118 040082e4
	cmp      r2, r5                   ; 0202D11C 050052e1
	blo      .loc_0202D10C            ; 0202D120 f9ffff3a
	pop      {r3, r4, r5, pc}         ; 0202D124 3880bde8
.loc_0202D128:
	lsl      r1, r1, #3               ; 0202D128 8111a0e1
	mvn      r4, #0                   ; 0202D12C 0040e0e3
	add      r3, r1, r3, lsl #3       ; 0202D130 833181e0
	rsb      r3, r3, #0x40            ; 0202D134 403063e2
	lsr      r5, r4, r1               ; 0202D138 3451a0e1
	cmp      r3, #0x20                ; 0202D13C 200053e3
	lsllo    r5, r5, r1               ; 0202D140 1551a031
	blo      .loc_0202D158            ; 0202D144 0300003a
	sub      lr, r3, #0x20            ; 0202D148 20e043e2
	add      r4, r1, lr               ; 0202D14C 0e4081e0
	lsl      r4, r5, r4               ; 0202D150 1544a0e1
	lsr      r5, r4, lr               ; 0202D154 345ea0e1
.loc_0202D158:
	mvn      lr, #0                   ; 0202D158 00e0e0e3
	lsl      r4, lr, r3               ; 0202D15C 1e43a0e1
	cmp      r1, #0x20                ; 0202D160 200051e3
	lsrlo    r3, r4, r3               ; 0202D164 3433a031
	blo      .loc_0202D17C            ; 0202D168 0300003a
	sub      lr, r1, #0x20            ; 0202D16C 20e041e2
	add      r1, lr, r3               ; 0202D170 03108ee0
	lsr      r1, r4, r1               ; 0202D174 3411a0e1
	lsl      r3, r1, lr               ; 0202D178 113ea0e1
.loc_0202D17C:
	ldr      r1, [sp, #0x10]          ; 0202D17C 10109de5
	add      r4, ip, r2, lsl #3       ; 0202D180 82418ce0
	add      ip, r4, r1, lsl #3       ; 0202D184 81c184e0
	and      r1, r0, r5               ; 0202D188 051000e0
	and      r2, r0, r3               ; 0202D18C 032000e0
	mvn      r5, r5                   ; 0202D190 0550e0e1
	mvn      r3, r3                   ; 0202D194 0330e0e1
	cmp      r4, ip                   ; 0202D198 0c0054e1
	pophs    {r3, r4, r5, pc}         ; 0202D19C 3880bd28
.loc_0202D1A0:
	ldr      r0, [r4]                 ; 0202D1A0 000094e5
	and      r0, r0, r5               ; 0202D1A4 050000e0
	orr      r0, r1, r0               ; 0202D1A8 000081e1
	str      r0, [r4]                 ; 0202D1AC 000084e5
	ldr      r0, [r4, #4]             ; 0202D1B0 040094e5
	and      r0, r0, r3               ; 0202D1B4 030000e0
	orr      r0, r2, r0               ; 0202D1B8 000082e1
	str      r0, [r4, #4]             ; 0202D1BC 040084e5
	add      r4, r4, #8               ; 0202D1C0 084084e2
	cmp      r4, ip                   ; 0202D1C4 0c0054e1
	blo      .loc_0202D1A0            ; 0202D1C8 f4ffff3a
	pop      {r3, r4, r5, pc}         ; 0202D1CC 3880bde8


Sub_0202D1D0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202D1D0, 0x240 bytes
; calls: Sub_0202E940
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202D1D0 f84f2de9
	sub      sp, sp, #0x28            ; 0202D1D4 28d04de2
	ldr      r5, [r0, #8]             ; 0202D1D8 085090e5
	ldr      r4, [r0, #0xc]           ; 0202D1DC 0c4090e5
	cmp      r5, #0                   ; 0202D1E0 000055e3
	strge    r5, [sp]                 ; 0202D1E4 00508da5
	movlt    r1, #0                   ; 0202D1E8 0010a0b3
	strlt    r1, [sp]                 ; 0202D1EC 00108db5
	ldr      r1, [r0, #0x10]          ; 0202D1F0 101090e5
	cmp      r4, #0                   ; 0202D1F4 000054e3
	add      sl, r5, r1               ; 0202D1F8 01a085e0
	ldr      r1, [r0, #0x14]          ; 0202D1FC 141090e5
	movge    r2, r4                   ; 0202D200 0420a0a1
	movlt    r2, #0                   ; 0202D204 0020a0b3
	cmp      sl, #8                   ; 0202D208 08005ae3
	add      r3, r4, r1               ; 0202D20C 013084e0
	movge    sl, #8                   ; 0202D210 08a0a0a3
	cmp      r3, #8                   ; 0202D214 080053e3
	movge    r3, #8                   ; 0202D218 0830a0a3
	cmp      r4, #0                   ; 0202D21C 000054e3
	movgt    r4, #0                   ; 0202D220 0040a0c3
	cmp      r5, #0                   ; 0202D224 000055e3
	ldr      r7, [r0, #0x20]          ; 0202D228 207090e5
	movgt    r5, #0                   ; 0202D22C 0050a0c3
	rsb      r1, r4, #0               ; 0202D230 001064e2
	mul      r6, sl, r7               ; 0202D234 9a0706e0
	ldr      r8, [r0, #0x1c]          ; 0202D238 1c8090e5
	rsb      r4, r5, #0               ; 0202D23C 004065e2
	mul      sb, r8, r4               ; 0202D240 980409e0
	ldr      r4, [r0, #0x18]          ; 0202D244 184090e5
	mov      sl, r6                   ; 0202D248 06a0a0e1
	str      r4, [sp, #0x10]          ; 0202D24C 10408de5
	ldr      r4, [sp]                 ; 0202D250 00409de5
	cmp      r7, #4                   ; 0202D254 040057e3
	mul      r5, r4, r7               ; 0202D258 940705e0
	ldr      r4, [sp, #0x10]          ; 0202D25C 10409de5
	str      r5, [sp]                 ; 0202D260 00508de5
	mla      r4, r1, r4, sb           ; 0202D264 919424e0
	ldr      r1, [r0, #4]             ; 0202D268 041090e5
	str      r1, [sp, #0x14]          ; 0202D26C 14108de5
	ldr      r1, [r0]                 ; 0202D270 001090e5
	bne      .loc_0202D340            ; 0202D274 3100001a
	ldr      r7, [r0, #0x24]          ; 0202D278 247090e5
	add      r0, r1, r2, lsl #2       ; 0202D27C 020181e0
	str      r0, [sp, #0xc]           ; 0202D280 0c008de5
	add      r0, r1, r3, lsl #2       ; 0202D284 030181e0
	ldr      r1, [sp, #0xc]           ; 0202D288 0c109de5
	str      r0, [sp, #8]             ; 0202D28C 08008de5
	cmp      r1, r0                   ; 0202D290 000051e1
	addhs    sp, sp, #0x28            ; 0202D294 28d08d22
	pophs    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D298 f88fbd28
	mov      fp, #0xf                 ; 0202D29C 0fb0a0e3
	add      r5, sp, #0x20            ; 0202D2A0 20508de2
.loc_0202D2A4:
	ldr      r0, [sp, #0xc]           ; 0202D2A4 0c009de5
	lsr      r1, r4, #0x1f            ; 0202D2A8 a41fa0e1
	ldr      sb, [r0]                 ; 0202D2AC 009090e5
	ldr      r0, [sp, #0x14]          ; 0202D2B0 14009de5
	rsb      r2, r1, r4, lsl #29      ; 0202D2B4 842e61e0
	add      r0, r0, r4, lsr #3       ; 0202D2B8 a40180e0
	str      r0, [sp, #0x20]          ; 0202D2BC 20008de5
	mov      r0, #0                   ; 0202D2C0 0000a0e3
	strb     r0, [sp, #0x24]          ; 0202D2C4 2400cde5
	strb     r0, [sp, #0x25]          ; 0202D2C8 2500cde5
	mov      r0, r5                   ; 0202D2CC 0500a0e1
	add      r1, r1, r2, ror #29      ; 0202D2D0 e21e81e0
	bl       Sub_0202E940             ; 0202D2D4 990500eb
	ldr      r6, [sp]                 ; 0202D2D8 00609de5
	mov      r0, r6                   ; 0202D2DC 0600a0e1
	cmp      r0, sl                   ; 0202D2E0 0a0050e1
	bhs      .loc_0202D318            ; 0202D2E4 0b00002a
.loc_0202D2E8:
	mov      r0, r5                   ; 0202D2E8 0500a0e1
	mov      r1, r8                   ; 0202D2EC 0810a0e1
	bl       Sub_0202E940             ; 0202D2F0 920500eb
	cmp      r0, #0                   ; 0202D2F4 000050e3
	beq      .loc_0202D30C            ; 0202D2F8 0300000a
	add      r0, r7, r0               ; 0202D2FC 000087e0
	mvn      r1, fp, lsl r6           ; 0202D300 1b16e0e1
	and      r1, sb, r1               ; 0202D304 011009e0
	orr      sb, r1, r0, lsl r6       ; 0202D308 109681e1
.loc_0202D30C:
	add      r6, r6, #4               ; 0202D30C 046086e2
	cmp      r6, sl                   ; 0202D310 0a0056e1
	blo      .loc_0202D2E8            ; 0202D314 f3ffff3a
.loc_0202D318:
	ldr      r1, [sp, #0xc]           ; 0202D318 0c109de5
	ldr      r0, [sp, #8]             ; 0202D31C 08009de5
	str      sb, [r1], #4             ; 0202D320 049081e4
	cmp      r1, r0                   ; 0202D324 000051e1
	ldr      r0, [sp, #0x10]          ; 0202D328 10009de5
	str      r1, [sp, #0xc]           ; 0202D32C 0c108de5
	add      r4, r4, r0               ; 0202D330 004084e0
	blo      .loc_0202D2A4            ; 0202D334 daffff3a
	add      sp, sp, #0x28            ; 0202D338 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D33C f88fbde8
.loc_0202D340:
	ldr      r5, [r0, #0x24]          ; 0202D340 245090e5
	add      r0, r1, r3, lsl #3       ; 0202D344 830181e0
	add      fp, r1, r2, lsl #3       ; 0202D348 82b181e0
	str      r0, [sp, #4]             ; 0202D34C 04008de5
	cmp      fp, r0                   ; 0202D350 00005be1
	addhs    sp, sp, #0x28            ; 0202D354 28d08d22
	pophs    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D358 f88fbd28
.loc_0202D35C:
	lsr      r1, r4, #0x1f            ; 0202D35C a41fa0e1
	rsb      r0, r1, r4, lsl #29      ; 0202D360 840e61e0
	add      r1, r1, r0, ror #29      ; 0202D364 e01e81e0
	ldr      r0, [sp, #0x14]          ; 0202D368 14009de5
	ldm      fp, {r6, r7}             ; 0202D36C c0009be8
	mov      r2, #0                   ; 0202D370 0020a0e3
	add      r0, r0, r4, lsr #3       ; 0202D374 a40180e0
	str      r0, [sp, #0x18]          ; 0202D378 18008de5
	add      r0, sp, #0x18            ; 0202D37C 18008de2
	strb     r2, [sp, #0x1c]          ; 0202D380 1c20cde5
	strb     r2, [sp, #0x1d]          ; 0202D384 1d20cde5
	bl       Sub_0202E940             ; 0202D388 6c0500eb
	ldr      sb, [sp]                 ; 0202D38C 00909de5
	mov      r0, sb                   ; 0202D390 0900a0e1
	cmp      r0, sl                   ; 0202D394 0a0050e1
	bhs      .loc_0202D3EC            ; 0202D398 1300002a
.loc_0202D39C:
	add      r0, sp, #0x18            ; 0202D39C 18008de2
	mov      r1, r8                   ; 0202D3A0 0810a0e1
	bl       Sub_0202E940             ; 0202D3A4 650500eb
	cmp      r0, #0                   ; 0202D3A8 000050e3
	beq      .loc_0202D3E0            ; 0202D3AC 0b00000a
	add      r1, r5, r0               ; 0202D3B0 001085e0
	cmp      sb, #0x20                ; 0202D3B4 200059e3
	mov      r0, #0xff                ; 0202D3B8 ff00a0e3
	bhs      .loc_0202D3D0            ; 0202D3BC 0300002a
	mvn      r0, r0, lsl sb           ; 0202D3C0 1009e0e1
	and      r0, r6, r0               ; 0202D3C4 000006e0
	orr      r6, r0, r1, lsl sb       ; 0202D3C8 116980e1
	b        .loc_0202D3E0            ; 0202D3CC 030000ea
.loc_0202D3D0:
	sub      r2, sb, #0x20            ; 0202D3D0 202049e2
	mvn      r0, r0, lsl r2           ; 0202D3D4 1002e0e1
	and      r0, r7, r0               ; 0202D3D8 000007e0
	orr      r7, r0, r1, lsl r2       ; 0202D3DC 117280e1
.loc_0202D3E0:
	add      sb, sb, #8               ; 0202D3E0 089089e2
	cmp      sb, sl                   ; 0202D3E4 0a0059e1
	blo      .loc_0202D39C            ; 0202D3E8 ebffff3a
.loc_0202D3EC:
	ldr      r0, [sp, #4]             ; 0202D3EC 04009de5
	stm      fp, {r6, r7}             ; 0202D3F0 c0008be8
	add      fp, fp, #8               ; 0202D3F4 08b08be2
	cmp      fp, r0                   ; 0202D3F8 00005be1
	ldr      r0, [sp, #0x10]          ; 0202D3FC 10009de5
	add      r4, r4, r0               ; 0202D400 004084e0
	blo      .loc_0202D35C            ; 0202D404 d4ffff3a
	add      sp, sp, #0x28            ; 0202D408 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D40C f88fbde8


Sub_0202D410::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202D410, 0x198 bytes
; calls: Sub_0202D1D0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202D410 f04f2de9
	sub      sp, sp, #0x2c            ; 0202D414 2cd04de2
	ldr      r4, [sp, #0x54]          ; 0202D418 54409de5
	ldrb     r6, [r0, #0xc]           ; 0202D41C 0c60d0e5
	str      r4, [sp, #0x54]          ; 0202D420 54408de5
	ldr      r4, [r4]                 ; 0202D424 004094e5
	ldr      r5, [r1]                 ; 0202D428 005091e5
	lsl      r7, r6, #6               ; 0202D42C 0673a0e1
	ldrb     r4, [r4, #1]             ; 0202D430 0140d4e5
	asr      r6, r7, #2               ; 0202D434 4761a0e1
	add      r6, r7, r6, lsr #29      ; 0202D438 a66e87e0
	cmp      r4, #0                   ; 0202D43C 000054e3
	ldr      r5, [r5, #8]             ; 0202D440 085095e5
	mov      sl, r2                   ; 0202D444 02a0a0e1
	mov      sb, r3                   ; 0202D448 0390a0e1
	asr      r8, r6, #3               ; 0202D44C c681a0e1
	addeq    sp, sp, #0x2c            ; 0202D450 2cd08d02
	ldmib    r0, {fp, ip}             ; 0202D454 001890e9
	ldr      lr, [r0]                 ; 0202D458 00e090e5
	ldrb     r2, [r5, #1]             ; 0202D45C 0120d5e5
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D460 f08fbd08
	adds     r7, sl, r4               ; 0202D464 04709ae0
	addmi    sp, sp, #0x2c            ; 0202D468 2cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D46C f08fbd48
	adds     r3, sb, r2               ; 0202D470 023099e0
	addmi    sp, sp, #0x2c            ; 0202D474 2cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D478 f08fbd48
	cmp      sl, #0                   ; 0202D47C 00005ae3
	movle    r5, #0                   ; 0202D480 0050a0d3
	lsrgt    r5, sl, #3               ; 0202D484 aa51a0c1
	cmp      sb, #0                   ; 0202D488 000059e3
	movle    r6, #0                   ; 0202D48C 0060a0d3
	add      r7, r7, #7               ; 0202D490 077087e2
	lsrgt    r6, sb, #3               ; 0202D494 a961a0c1
	cmp      fp, r7, lsr #3           ; 0202D498 a7015be1
	lsr      r7, r7, #3               ; 0202D49C a771a0e1
	add      r3, r3, #7               ; 0202D4A0 073083e2
	movls    r7, fp                   ; 0202D4A4 0b70a091
	lsr      fp, r3, #3               ; 0202D4A8 a3b1a0e1
	cmp      ip, r3, lsr #3           ; 0202D4AC a3015ce1
	movls    fp, ip                   ; 0202D4B0 0cb0a091
	subs     r3, r7, r5               ; 0202D4B4 053057e0
	sub      fp, fp, r6               ; 0202D4B8 06b04be0
	addmi    sp, sp, #0x2c            ; 0202D4BC 2cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D4C0 f08fbd48
	cmp      fp, #0                   ; 0202D4C4 00005be3
	addlt    sp, sp, #0x2c            ; 0202D4C8 2cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D4CC f08fbdb8
	ldr      r7, [r0, #0x10]          ; 0202D4D0 107090e5
	cmp      sl, #0                   ; 0202D4D4 00005ae3
	mla      r6, r7, r6, r5           ; 0202D4D8 975626e0
	sub      r5, r7, r3               ; 0202D4DC 035047e0
	mul      r5, r8, r5               ; 0202D4E0 980505e0
	str      r5, [sp]                 ; 0202D4E4 00508de5
	ldr      r5, [sp, #0x54]          ; 0202D4E8 54509de5
	mla      r7, r8, r6, lr           ; 0202D4EC 98e627e0
	ldr      ip, [r5, #4]             ; 0202D4F0 04c095e5
	ldr      r6, [sp, #0x50]          ; 0202D4F4 50609de5
	str      ip, [sp, #8]             ; 0202D4F8 08c08de5
	sub      r5, r6, #1               ; 0202D4FC 015046e2
	str      r4, [sp, #0x14]          ; 0202D500 14408de5
	str      r5, [sp, #0x28]          ; 0202D504 28508de5
	str      r2, [sp, #0x18]          ; 0202D508 18208de5
	ldr      r2, [r1]                 ; 0202D50C 002091e5
	andge    sl, sl, #7               ; 0202D510 07a00aa2
	ldr      r2, [r2, #8]             ; 0202D514 082092e5
	cmp      sb, #0                   ; 0202D518 000059e3
	ldrb     r2, [r2, #6]             ; 0202D51C 0620d2e5
	andge    sb, sb, #7               ; 0202D520 079009a2
	sub      fp, sb, fp, lsl #3       ; 0202D524 8bb149e0
	str      r2, [sp, #0x20]          ; 0202D528 20208de5
	ldrb     r0, [r0, #0xc]           ; 0202D52C 0c00d0e5
	cmp      sb, fp                   ; 0202D530 0b0059e1
	sub      r6, sl, r3, lsl #3       ; 0202D534 83614ae0
	str      r0, [sp, #0x24]          ; 0202D538 24008de5
	ldr      r0, [r1]                 ; 0202D53C 000091e5
	ldr      r0, [r0, #8]             ; 0202D540 080090e5
	ldrb     r0, [r0]                 ; 0202D544 0000d0e5
	smulbb   r0, r2, r0               ; 0202D548 820060e1
	str      r0, [sp, #0x1c]          ; 0202D54C 1c008de5
	addle    sp, sp, #0x2c            ; 0202D550 2cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D554 f08fbdd8
	add      r4, sp, #4               ; 0202D558 04408de2
.loc_0202D55C:
	mov      r5, sl                   ; 0202D55C 0a50a0e1
	str      sb, [sp, #0x10]          ; 0202D560 10908de5
	cmp      sl, r6                   ; 0202D564 06005ae1
	ble      .loc_0202D58C            ; 0202D568 070000da
.loc_0202D56C:
	mov      r0, r4                   ; 0202D56C 0400a0e1
	str      r7, [sp, #4]             ; 0202D570 04708de5
	str      r5, [sp, #0xc]           ; 0202D574 0c508de5
	bl       Sub_0202D1D0             ; 0202D578 14ffffeb
	sub      r5, r5, #8               ; 0202D57C 085045e2
	cmp      r5, r6                   ; 0202D580 060055e1
	add      r7, r7, r8               ; 0202D584 087087e0
	bgt      .loc_0202D56C            ; 0202D588 f7ffffca
.loc_0202D58C:
	ldr      r0, [sp]                 ; 0202D58C 00009de5
	sub      sb, sb, #8               ; 0202D590 089049e2
	cmp      sb, fp                   ; 0202D594 0b0059e1
	add      r7, r7, r0               ; 0202D598 007087e0
	bgt      .loc_0202D55C            ; 0202D59C eeffffca
	add      sp, sp, #0x2c            ; 0202D5A0 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D5A4 f08fbde8


Sub_0202D5A8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202D5A8, 0x210 bytes
; calls: Sub_0202CF84, Sub_0202D1D0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202D5A8 f04f2de9
	sub      sp, sp, #0x4c            ; 0202D5AC 4cd04de2
	ldr      r6, [sp, #0x74]          ; 0202D5B0 74609de5
	ldrb     r5, [r0, #0xc]           ; 0202D5B4 0c50d0e5
	ldr      r4, [r6]                 ; 0202D5B8 004096e5
	ldr      r7, [r1]                 ; 0202D5BC 007091e5
	lsl      r8, r5, #6               ; 0202D5C0 0583a0e1
	ldrb     r4, [r4, #1]             ; 0202D5C4 0140d4e5
	asr      r5, r8, #2               ; 0202D5C8 4851a0e1
	add      r5, r8, r5, lsr #29      ; 0202D5CC a55e88e0
	ldr      r7, [r7, #8]             ; 0202D5D0 087097e5
	str      r2, [sp, #8]             ; 0202D5D4 08208de5
	str      r3, [sp, #0xc]           ; 0202D5D8 0c308de5
	cmp      r4, #0                   ; 0202D5DC 000054e3
	asr      sb, r5, #3               ; 0202D5E0 c591a0e1
	addeq    sp, sp, #0x4c            ; 0202D5E4 4cd08d02
	ldmib    r0, {r3, r5}             ; 0202D5E8 280090e9
	ldrb     r2, [r7, #1]             ; 0202D5EC 0120d7e5
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D5F0 f08fbd08
	ldr      r7, [sp, #8]             ; 0202D5F4 08709de5
	adds     r7, r7, r4               ; 0202D5F8 047097e0
	addmi    sp, sp, #0x4c            ; 0202D5FC 4cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D600 f08fbd48
	ldr      r8, [sp, #0xc]           ; 0202D604 0c809de5
	adds     r8, r8, r2               ; 0202D608 028098e0
	addmi    sp, sp, #0x4c            ; 0202D60C 4cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D610 f08fbd48
	ldr      sl, [sp, #8]             ; 0202D614 08a09de5
	add      r7, r7, #7               ; 0202D618 077087e2
	cmp      sl, #0                   ; 0202D61C 00005ae3
	movle    sl, #0                   ; 0202D620 00a0a0d3
	strle    sl, [sp, #0x10]          ; 0202D624 10a08dd5
	lsrgt    sl, sl, #3               ; 0202D628 aaa1a0c1
	strgt    sl, [sp, #0x10]          ; 0202D62C 10a08dc5
	ldr      sl, [sp, #0xc]           ; 0202D630 0ca09de5
	cmp      sl, #0                   ; 0202D634 00005ae3
	movle    sl, #0                   ; 0202D638 00a0a0d3
	lsrgt    sl, sl, #3               ; 0202D63C aaa1a0c1
	cmp      r3, r7, lsr #3           ; 0202D640 a70153e1
	lsr      r7, r7, #3               ; 0202D644 a771a0e1
	movls    r7, r3                   ; 0202D648 0370a091
	add      r3, r8, #7               ; 0202D64C 073088e2
	cmp      r5, r3, lsr #3           ; 0202D650 a30155e1
	lsr      r8, r3, #3               ; 0202D654 a381a0e1
	ldr      r3, [sp, #0x10]          ; 0202D658 10309de5
	movls    r8, r5                   ; 0202D65C 0580a091
	subs     r5, r7, r3               ; 0202D660 035057e0
	sub      r7, r8, sl               ; 0202D664 0a7048e0
	addmi    sp, sp, #0x4c            ; 0202D668 4cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D66C f08fbd48
	cmp      r7, #0                   ; 0202D670 000057e3
	addlt    sp, sp, #0x4c            ; 0202D674 4cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D678 f08fbdb8
	ldr      r3, [sp, #8]             ; 0202D67C 08309de5
	ldr      fp, [r0]                 ; 0202D680 00b090e5
	cmp      r3, #0                   ; 0202D684 000053e3
	andge    r3, r3, #7               ; 0202D688 073003a2
	strge    r3, [sp, #8]             ; 0202D68C 08308da5
	ldr      r3, [sp, #0xc]           ; 0202D690 0c309de5
	ldr      r8, [sp, #8]             ; 0202D694 08809de5
	ldr      r6, [r6, #4]             ; 0202D698 046096e5
	cmp      r3, #0                   ; 0202D69C 000053e3
	andge    r3, r3, #7               ; 0202D6A0 073003a2
	strge    r3, [sp, #0xc]           ; 0202D6A4 0c308da5
	ldr      r3, [sp, #0x70]          ; 0202D6A8 70309de5
	sub      r5, r8, r5, lsl #3       ; 0202D6AC 855148e0
	ldr      r8, [sp, #0xc]           ; 0202D6B0 0c809de5
	sub      r3, r3, #1               ; 0202D6B4 013043e2
	str      r3, [sp, #0x48]          ; 0202D6B8 48308de5
	sub      r7, r8, r7, lsl #3       ; 0202D6BC 877148e0
	str      r2, [sp, #0x38]          ; 0202D6C0 38208de5
	str      r6, [sp, #0x28]          ; 0202D6C4 28608de5
	str      r4, [sp, #0x34]          ; 0202D6C8 34408de5
	ldr      r4, [r1]                 ; 0202D6CC 004091e5
	mov      r3, r8                   ; 0202D6D0 0830a0e1
	mov      r2, r7                   ; 0202D6D4 0720a0e1
	cmp      r3, r2                   ; 0202D6D8 020053e1
	ldr      r2, [r4, #8]             ; 0202D6DC 082094e5
	str      r7, [sp, #0x1c]          ; 0202D6E0 1c708de5
	ldrb     r3, [r2, #6]             ; 0202D6E4 0630d2e5
	str      r3, [sp, #0x40]          ; 0202D6E8 40308de5
	ldrb     r2, [r0, #0xc]           ; 0202D6EC 0c20d0e5
	str      r2, [sp, #0x44]          ; 0202D6F0 44208de5
	ldr      r1, [r1]                 ; 0202D6F4 001091e5
	ldr      r1, [r1, #8]             ; 0202D6F8 081091e5
	ldrb     r1, [r1]                 ; 0202D6FC 0010d1e5
	smulbb   r1, r3, r1               ; 0202D700 830161e1
	str      r1, [sp, #0x3c]          ; 0202D704 3c108de5
	ldr      r3, [r0, #0x10]          ; 0202D708 103090e5
	ldr      r1, [r0, #4]             ; 0202D70C 041090e5
	ldr      r0, [r0, #8]             ; 0202D710 080090e5
	str      r1, [sp, #0x14]          ; 0202D714 14108de5
	lsl      r2, r3, #0x18            ; 0202D718 032ca0e1
	lsl      r1, r3, #0x10            ; 0202D71C 0318a0e1
	str      r3, [sp, #0x20]          ; 0202D720 20308de5
	str      r0, [sp, #0x18]          ; 0202D724 18008de5
	lsr      r8, r2, #0x18            ; 0202D728 228ca0e1
	lsr      r7, r1, #0x18            ; 0202D72C 217ca0e1
	addle    sp, sp, #0x4c            ; 0202D730 4cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D734 f08fbdd8
.loc_0202D738:
	ldr      r0, [sp, #0xc]           ; 0202D738 0c009de5
	ldr      r6, [sp, #0x10]          ; 0202D73C 10609de5
	str      r0, [sp, #0x30]          ; 0202D740 30008de5
	ldr      r0, [sp, #8]             ; 0202D744 08009de5
	cmp      r0, r5                   ; 0202D748 050050e1
	mov      r4, r0                   ; 0202D74C 0040a0e1
	ble      .loc_0202D794            ; 0202D750 0f0000da
.loc_0202D754:
	ldr      r2, [sp, #0x14]          ; 0202D754 14209de5
	str      r8, [sp]                 ; 0202D758 00808de5
	ldr      r3, [sp, #0x18]          ; 0202D75C 18309de5
	mov      r0, r6                   ; 0202D760 0600a0e1
	mov      r1, sl                   ; 0202D764 0a10a0e1
	str      r7, [sp, #4]             ; 0202D768 04708de5
	bl       Sub_0202CF84             ; 0202D76C 04feffeb
	mla      r1, r0, sb, fp           ; 0202D770 90b921e0
	add      r0, sp, #0x24            ; 0202D774 24008de2
	str      r4, [sp, #0x2c]          ; 0202D778 2c408de5
	str      r1, [sp, #0x24]          ; 0202D77C 24108de5
	bl       Sub_0202D1D0             ; 0202D780 92feffeb
	sub      r4, r4, #8               ; 0202D784 084044e2
	add      r6, r6, #1               ; 0202D788 016086e2
	cmp      r4, r5                   ; 0202D78C 050054e1
	bgt      .loc_0202D754            ; 0202D790 efffffca
.loc_0202D794:
	ldr      r0, [sp, #0xc]           ; 0202D794 0c009de5
	add      sl, sl, #1               ; 0202D798 01a08ae2
	sub      r1, r0, #8               ; 0202D79C 081040e2
	ldr      r0, [sp, #0x1c]          ; 0202D7A0 1c009de5
	str      r1, [sp, #0xc]           ; 0202D7A4 0c108de5
	cmp      r1, r0                   ; 0202D7A8 000051e1
	bgt      .loc_0202D738            ; 0202D7AC e1ffffca
	add      sp, sp, #0x4c            ; 0202D7B0 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D7B4 f08fbde8


Sub_0202D7B8::
; Uses multiply instructions
; arm at 0x0202D7B8, 0x50 bytes
; calls: Memcpy_02007EF0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0202D7B8 08402de9
	mov      r3, r0                   ; 0202D7BC 0030a0e1
	ldrb     r2, [r3, #0xc]           ; 0202D7C0 0c20d3e5
	ldr      ip, [r3, #4]             ; 0202D7C4 04c093e5
	cmp      r2, #4                   ; 0202D7C8 040052e3
	orreq    r0, r1, r1, lsl #4       ; 0202D7CC 01028101
	orreq    r0, r0, r0, lsl #8       ; 0202D7D0 00048001
	orrne    r0, r1, r1, lsl #8       ; 0202D7D4 01048111
	orr      r1, r0, r0, lsl #16      ; 0202D7D8 001880e1
	ldr      r0, [r3, #8]             ; 0202D7DC 080093e5
	lsl      r2, r2, #6               ; 0202D7E0 0223a0e1
	mul      lr, ip, r0               ; 0202D7E4 9c000ee0
	asr      r0, r2, #2               ; 0202D7E8 4201a0e1
	add      r0, r2, r0, lsr #29      ; 0202D7EC a00e82e0
	asr      r2, r0, #3               ; 0202D7F0 c021a0e1
	mov      r0, r1                   ; 0202D7F4 0100a0e1
	mul      r2, lr, r2               ; 0202D7F8 9e0202e0
	ldr      r1, [r3]                 ; 0202D7FC 001093e5
	bl       Memcpy_02007EF0          ; 0202D800 ba69ffeb
	pop      {r3, pc}                 ; 0202D804 0880bde8


Sub_0202D808::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202D808, 0x80 bytes
; calls: Memcpy_02007EF0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0202D808 f8432de9
	mov      r7, r0                   ; 0202D80C 0070a0e1
	ldrb     r2, [r7, #0xc]           ; 0202D810 0c20d7e5
	mov      r6, r1                   ; 0202D814 0160a0e1
	ldr      sb, [r7]                 ; 0202D818 009097e5
	cmp      r2, #4                   ; 0202D81C 040052e3
	orreq    r0, r6, r6, lsl #4       ; 0202D820 06028601
	orreq    r0, r0, r0, lsl #8       ; 0202D824 00048001
	orrne    r0, r6, r6, lsl #8       ; 0202D828 06048611
	lsl      r1, r2, #6               ; 0202D82C 0213a0e1
	orr      r6, r0, r0, lsl #16      ; 0202D830 006880e1
	asr      r0, r1, #2               ; 0202D834 4101a0e1
	add      r0, r1, r0, lsr #29      ; 0202D838 a00e81e0
	asr      r3, r0, #3               ; 0202D83C c031a0e1
	ldr      r2, [r7, #0x10]          ; 0202D840 102097e5
	ldr      r1, [r7, #4]             ; 0202D844 041097e5
	ldr      r0, [r7, #8]             ; 0202D848 080097e5
	mul      r5, r3, r2               ; 0202D84C 930205e0
	mul      r4, r3, r1               ; 0202D850 930104e0
	mov      r8, #0                   ; 0202D854 0080a0e3
	cmp      r0, #0                   ; 0202D858 000050e3
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0202D85C f883bdd8
.loc_0202D860:
	mov      r0, r6                   ; 0202D860 0600a0e1
	mov      r1, sb                   ; 0202D864 0910a0e1
	mov      r2, r4                   ; 0202D868 0420a0e1
	bl       Memcpy_02007EF0          ; 0202D86C 9f69ffeb
	ldr      r0, [r7, #8]             ; 0202D870 080097e5
	add      r8, r8, #1               ; 0202D874 018088e2
	cmp      r8, r0                   ; 0202D878 000058e1
	add      sb, sb, r5               ; 0202D87C 059089e0
	blt      .loc_0202D860            ; 0202D880 f6ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0202D884 f883bde8


Sub_0202D888::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202D888, 0x19C bytes
; calls: Sub_0202D098
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202D888 f84f2de9
	sub      sp, sp, #0x30            ; 0202D88C 30d04de2
	ldr      r4, [sp, #0x58]          ; 0202D890 58409de5
	mov      sb, r2                   ; 0202D894 0290a0e1
	ldrb     fp, [r0, #0xc]           ; 0202D898 0cb0d0e5
	mov      sl, r1                   ; 0202D89C 01a0a0e1
	add      r1, sb, r4               ; 0202D8A0 041089e0
	str      r1, [sp, #0x28]          ; 0202D8A4 28108de5
	ldr      r2, [sp, #0x5c]          ; 0202D8A8 5c209de5
	mov      r1, r3                   ; 0202D8AC 0310a0e1
	add      r1, r1, r2               ; 0202D8B0 021081e0
	cmp      fp, #4                   ; 0202D8B4 04005be3
	str      r1, [sp, #0x24]          ; 0202D8B8 24108de5
	orreq    r1, sl, sl, lsl #4       ; 0202D8BC 0a128a01
	orreq    r1, r1, r1, lsl #8       ; 0202D8C0 01148101
	orrne    r1, sl, sl, lsl #8       ; 0202D8C4 0a148a11
	str      r3, [sp, #0xc]           ; 0202D8C8 0c308de5
	orr      sl, r1, r1, lsl #16      ; 0202D8CC 01a881e1
	ldr      r1, [sp, #0xc]           ; 0202D8D0 0c109de5
	lsl      r6, fp, #6               ; 0202D8D4 0b63a0e1
	bic      r1, r1, #7               ; 0202D8D8 0710c1e3
	asr      r4, r6, #2               ; 0202D8DC 4641a0e1
	asr      r2, r1, #2               ; 0202D8E0 4121a0e1
	str      r1, [sp, #0x2c]          ; 0202D8E4 2c108de5
	add      r1, r1, r2, lsr #29      ; 0202D8E8 a21e81e0
	ldr      r2, [r0, #0x10]          ; 0202D8EC 102090e5
	asr      r3, r1, #3               ; 0202D8F0 c131a0e1
	mul      r1, r3, r2               ; 0202D8F4 930201e0
	bic      r3, sb, #7               ; 0202D8F8 0730c9e3
	asr      r5, r3, #2               ; 0202D8FC 4351a0e1
	add      r4, r6, r4, lsr #29      ; 0202D900 a44e86e0
	str      r3, [sp, #0x18]          ; 0202D904 18308de5
	add      r5, r3, r5, lsr #29      ; 0202D908 a55e83e0
	asr      r3, r4, #3               ; 0202D90C c431a0e1
	str      r3, [sp, #0x14]          ; 0202D910 14308de5
	add      r4, r1, r5, asr #3       ; 0202D914 c54181e0
	ldr      r3, [sp, #0x24]          ; 0202D918 24309de5
	ldr      r5, [r0]                 ; 0202D91C 005090e5
	ldr      r1, [sp, #0x14]          ; 0202D920 14109de5
	ldr      r0, [sp, #0x28]          ; 0202D924 28009de5
	mla      r4, r1, r4, r5           ; 0202D928 915424e0
	add      r3, r3, #7               ; 0202D92C 073083e2
	bic      r1, r3, #7               ; 0202D930 0710c3e3
	str      r1, [sp, #0x20]          ; 0202D934 20108de5
	ldr      r1, [sp, #0x14]          ; 0202D938 14109de5
	add      r0, r0, #7               ; 0202D93C 070080e2
	mul      r1, r2, r1               ; 0202D940 920101e0
	str      r1, [sp, #0x10]          ; 0202D944 10108de5
	ldr      r2, [sp, #0x2c]          ; 0202D948 2c209de5
	ldr      r1, [sp, #0x20]          ; 0202D94C 20109de5
	str      r4, [sp, #0x1c]          ; 0202D950 1c408de5
	cmp      r2, r1                   ; 0202D954 010052e1
	bic      r6, r0, #7               ; 0202D958 0760c0e3
	addge    sp, sp, #0x30            ; 0202D95C 30d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202D960 f88fbda8
.loc_0202D964:
	ldr      r1, [sp, #0x2c]          ; 0202D964 2c109de5
	ldr      r0, [sp, #0xc]           ; 0202D968 0c009de5
	cmp      r1, r0                   ; 0202D96C 000051e1
	movge    r8, #0                   ; 0202D970 0080a0a3
	bge      .loc_0202D984            ; 0202D974 020000aa
	mov      r1, r0                   ; 0202D978 0010a0e1
	ldr      r0, [sp, #0x2c]          ; 0202D97C 2c009de5
	sub      r8, r1, r0               ; 0202D980 008041e0
.loc_0202D984:
	ldr      r1, [sp, #0x24]          ; 0202D984 24109de5
	ldr      r0, [sp, #0x2c]          ; 0202D988 2c009de5
	ldr      r7, [sp, #0x1c]          ; 0202D98C 1c709de5
	sub      r0, r1, r0               ; 0202D990 000041e0
	cmp      r0, #8                   ; 0202D994 080050e3
	movgt    r0, #8                   ; 0202D998 0800a0c3
	sub      r5, r0, r8               ; 0202D99C 085040e0
	ldr      r0, [sp, #0x18]          ; 0202D9A0 18009de5
	cmp      r0, r6                   ; 0202D9A4 060050e1
	mov      r4, r0                   ; 0202D9A8 0040a0e1
	bge      .loc_0202D9F4            ; 0202D9AC 100000aa
.loc_0202D9B0:
	ldr      r0, [sp, #0x28]          ; 0202D9B0 28009de5
	cmp      r4, sb                   ; 0202D9B4 090054e1
	sublt    r1, sb, r4               ; 0202D9B8 041049b0
	sub      r0, r0, r4               ; 0202D9BC 040040e0
	movge    r1, #0                   ; 0202D9C0 0010a0a3
	cmp      r0, #8                   ; 0202D9C4 080050e3
	movgt    r0, #8                   ; 0202D9C8 0800a0c3
	sub      r3, r0, r1               ; 0202D9CC 013040e0
	mov      r0, r7                   ; 0202D9D0 0700a0e1
	mov      r2, r8                   ; 0202D9D4 0820a0e1
	stm      sp, {r5, sl, fp}         ; 0202D9D8 200c8de8
	bl       Sub_0202D098             ; 0202D9DC adfdffeb
	ldr      r0, [sp, #0x14]          ; 0202D9E0 14009de5
	add      r4, r4, #8               ; 0202D9E4 084084e2
	add      r7, r7, r0               ; 0202D9E8 007087e0
	cmp      r4, r6                   ; 0202D9EC 060054e1
	blt      .loc_0202D9B0            ; 0202D9F0 eeffffba
.loc_0202D9F4:
	ldr      r1, [sp, #0x1c]          ; 0202D9F4 1c109de5
	ldr      r0, [sp, #0x10]          ; 0202D9F8 10009de5
	add      r0, r1, r0               ; 0202D9FC 000081e0
	str      r0, [sp, #0x1c]          ; 0202DA00 1c008de5
	ldr      r0, [sp, #0x2c]          ; 0202DA04 2c009de5
	add      r1, r0, #8               ; 0202DA08 081080e2
	ldr      r0, [sp, #0x20]          ; 0202DA0C 20009de5
	str      r1, [sp, #0x2c]          ; 0202DA10 2c108de5
	cmp      r1, r0                   ; 0202DA14 000051e1
	blt      .loc_0202D964            ; 0202DA18 d1ffffba
	add      sp, sp, #0x30            ; 0202DA1C 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202DA20 f88fbde8


Sub_0202DA24::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202DA24, 0x1F4 bytes
; calls: Sub_0202CF84, Sub_0202D098
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202DA24 f84f2de9
	sub      sp, sp, #0x48            ; 0202DA28 48d04de2
	ldrb     r4, [r0, #0xc]           ; 0202DA2C 0c40d0e5
	mov      sl, r2                   ; 0202DA30 02a0a0e1
	mov      fp, r1                   ; 0202DA34 01b0a0e1
	str      r4, [sp, #0x10]          ; 0202DA38 10408de5
	ldr      r1, [sp, #0x10]          ; 0202DA3C 10109de5
	ldr      r4, [sp, #0x70]          ; 0202DA40 70409de5
	cmp      r1, #4                   ; 0202DA44 040051e3
	add      r1, sl, r4               ; 0202DA48 04108ae0
	str      r1, [sp, #0x3c]          ; 0202DA4C 3c108de5
	ldr      r2, [sp, #0x74]          ; 0202DA50 74209de5
	mov      r1, r3                   ; 0202DA54 0310a0e1
	add      r1, r1, r2               ; 0202DA58 021081e0
	bic      r2, sl, #7               ; 0202DA5C 0720cae3
	str      r1, [sp, #0x38]          ; 0202DA60 38108de5
	str      r3, [sp, #0xc]           ; 0202DA64 0c308de5
	str      r2, [sp, #0x28]          ; 0202DA68 28208de5
	ldr      r2, [sp, #0xc]           ; 0202DA6C 0c209de5
	orreq    r1, fp, fp, lsl #4       ; 0202DA70 0b128b01
	bic      r2, r2, #7               ; 0202DA74 0720c2e3
	str      r2, [sp, #0x40]          ; 0202DA78 40208de5
	ldr      r2, [sp, #0x10]          ; 0202DA7C 10209de5
	orreq    r1, r1, r1, lsl #8       ; 0202DA80 01148101
	lsl      r5, r2, #6               ; 0202DA84 0253a0e1
	ldr      r2, [sp, #0x38]          ; 0202DA88 38209de5
	asr      r3, r5, #2               ; 0202DA8C 4531a0e1
	add      r6, r2, #7               ; 0202DA90 076082e2
	ldr      r2, [sp, #0x28]          ; 0202DA94 28209de5
	add      r3, r5, r3, lsr #29      ; 0202DA98 a33e85e0
	asr      r4, r2, #2               ; 0202DA9C 4241a0e1
	ldr      r2, [sp, #0x40]          ; 0202DAA0 40209de5
	orrne    r1, fp, fp, lsl #8       ; 0202DAA4 0b148b11
	asr      r5, r2, #2               ; 0202DAA8 4251a0e1
	bic      r2, r6, #7               ; 0202DAAC 0720c6e3
	str      r2, [sp, #0x34]          ; 0202DAB0 34208de5
	asr      r2, r3, #3               ; 0202DAB4 c321a0e1
	str      r2, [sp, #0x14]          ; 0202DAB8 14208de5
	ldr      r2, [sp, #0x28]          ; 0202DABC 28209de5
	orr      fp, r1, r1, lsl #16      ; 0202DAC0 01b881e1
	add      r2, r2, r4, lsr #29      ; 0202DAC4 a42e82e0
	asr      r2, r2, #3               ; 0202DAC8 c221a0e1
	str      r2, [sp, #0x2c]          ; 0202DACC 2c208de5
	ldr      r2, [sp, #0x40]          ; 0202DAD0 40209de5
	ldr      r1, [r0, #0x10]          ; 0202DAD4 101090e5
	add      r2, r2, r5, lsr #29      ; 0202DAD8 a52e82e0
	asr      r8, r2, #3               ; 0202DADC c281a0e1
	ldr      r3, [sp, #0x40]          ; 0202DAE0 40309de5
	ldr      r2, [sp, #0x34]          ; 0202DAE4 34209de5
	str      r1, [sp, #0x44]          ; 0202DAE8 44108de5
	cmp      r3, r2                   ; 0202DAEC 020053e1
	ldr      r2, [sp, #0x3c]          ; 0202DAF0 3c209de5
	add      r2, r2, #7               ; 0202DAF4 072082e2
	bic      r7, r2, #7               ; 0202DAF8 0770c2e3
	ldr      r2, [r0, #4]             ; 0202DAFC 042090e5
	str      r2, [sp, #0x18]          ; 0202DB00 18208de5
	ldr      r2, [r0, #8]             ; 0202DB04 082090e5
	ldr      r0, [r0]                 ; 0202DB08 000090e5
	str      r2, [sp, #0x1c]          ; 0202DB0C 1c208de5
	str      r0, [sp, #0x30]          ; 0202DB10 30008de5
	lsl      r0, r1, #0x18            ; 0202DB14 010ca0e1
	lsr      r0, r0, #0x18            ; 0202DB18 200ca0e1
	str      r0, [sp, #0x20]          ; 0202DB1C 20008de5
	lsl      r0, r1, #0x10            ; 0202DB20 0108a0e1
	lsr      r0, r0, #0x18            ; 0202DB24 200ca0e1
	str      r0, [sp, #0x24]          ; 0202DB28 24008de5
	addge    sp, sp, #0x48            ; 0202DB2C 48d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202DB30 f88fbda8
.loc_0202DB34:
	ldr      r1, [sp, #0x40]          ; 0202DB34 40109de5
	ldr      r0, [sp, #0xc]           ; 0202DB38 0c009de5
	cmp      r1, r0                   ; 0202DB3C 000051e1
	movge    sb, #0                   ; 0202DB40 0090a0a3
	bge      .loc_0202DB54            ; 0202DB44 020000aa
	mov      r1, r0                   ; 0202DB48 0010a0e1
	ldr      r0, [sp, #0x40]          ; 0202DB4C 40009de5
	sub      sb, r1, r0               ; 0202DB50 009041e0
.loc_0202DB54:
	ldr      r1, [sp, #0x38]          ; 0202DB54 38109de5
	ldr      r0, [sp, #0x40]          ; 0202DB58 40009de5
	ldr      r6, [sp, #0x2c]          ; 0202DB5C 2c609de5
	sub      r0, r1, r0               ; 0202DB60 000041e0
	cmp      r0, #8                   ; 0202DB64 080050e3
	movgt    r0, #8                   ; 0202DB68 0800a0c3
	sub      r5, r0, sb               ; 0202DB6C 095040e0
	ldr      r0, [sp, #0x28]          ; 0202DB70 28009de5
	cmp      r0, r7                   ; 0202DB74 070050e1
	mov      r4, r0                   ; 0202DB78 0040a0e1
	bge      .loc_0202DBF4            ; 0202DB7C 1c0000aa
.loc_0202DB80:
	ldr      r0, [sp, #0x20]          ; 0202DB80 20009de5
	ldr      r2, [sp, #0x18]          ; 0202DB84 18209de5
	str      r0, [sp]                 ; 0202DB88 00008de5
	ldr      r0, [sp, #0x24]          ; 0202DB8C 24009de5
	ldr      r3, [sp, #0x1c]          ; 0202DB90 1c309de5
	str      r0, [sp, #4]             ; 0202DB94 04008de5
	mov      r0, r6                   ; 0202DB98 0600a0e1
	mov      r1, r8                   ; 0202DB9C 0810a0e1
	bl       Sub_0202CF84             ; 0202DBA0 f7fcffeb
	ldr      r2, [sp, #0x3c]          ; 0202DBA4 3c209de5
	cmp      r4, sl                   ; 0202DBA8 0a0054e1
	sublt    r1, sl, r4               ; 0202DBAC 04104ab0
	sub      r2, r2, r4               ; 0202DBB0 042042e0
	movge    r1, #0                   ; 0202DBB4 0010a0a3
	cmp      r2, #8                   ; 0202DBB8 080052e3
	movgt    r2, #8                   ; 0202DBBC 0820a0c3
	stm      sp, {r5, fp}             ; 0202DBC0 20088de8
	sub      r3, r2, r1               ; 0202DBC4 013042e0
	ldr      r2, [sp, #0x10]          ; 0202DBC8 10209de5
	ldr      ip, [sp, #0x14]          ; 0202DBCC 14c09de5
	str      r2, [sp, #8]             ; 0202DBD0 08208de5
	ldr      r2, [sp, #0x30]          ; 0202DBD4 30209de5
	mla      r0, ip, r0, r2           ; 0202DBD8 9c2020e0
	mov      r2, sb                   ; 0202DBDC 0920a0e1
	bl       Sub_0202D098             ; 0202DBE0 2cfdffeb
	add      r4, r4, #8               ; 0202DBE4 084084e2
	add      r6, r6, #1               ; 0202DBE8 016086e2
	cmp      r4, r7                   ; 0202DBEC 070054e1
	blt      .loc_0202DB80            ; 0202DBF0 e2ffffba
.loc_0202DBF4:
	ldr      r0, [sp, #0x40]          ; 0202DBF4 40009de5
	add      r8, r8, #1               ; 0202DBF8 018088e2
	add      r1, r0, #8               ; 0202DBFC 081080e2
	ldr      r0, [sp, #0x34]          ; 0202DC00 34009de5
	str      r1, [sp, #0x40]          ; 0202DC04 40108de5
	cmp      r1, r0                   ; 0202DC08 000051e1
	blt      .loc_0202DB34            ; 0202DC0C c8ffffba
	add      sp, sp, #0x48            ; 0202DC10 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202DC14 f88fbde8


Sub_0202DC18::
; Leaf function (calls nothing)
; arm at 0x0202DC18, 0x28 bytes
; called from 2 known site(s)
	.arm
	str      r2, [r0, #4]             ; 0202DC18 042080e5
	ldr      r2, [sp]                 ; 0202DC1C 00209de5
	str      r3, [r0, #8]             ; 0202DC20 083080e5
	strb     r2, [r0, #0xc]           ; 0202DC24 0c20c0e5
	ldr      r2, [sp, #4]             ; 0202DC28 04209de5
	str      r1, [r0]                 ; 0202DC2C 001080e5
	ldr      r1, [sp, #8]             ; 0202DC30 08109de5
	str      r2, [r0, #0x14]          ; 0202DC34 142080e5
	str      r1, [r0, #0x10]          ; 0202DC38 101080e5
	bx       lr                       ; 0202DC3C 1eff2fe1


Sub_0202DC40::
; Uses multiply instructions
; arm at 0x0202DC40, 0x124 bytes
; calls: Sub_0202CD3C, Strlen_0202CD84
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0202DC40 f0412de9
	sub      sp, sp, #0x10            ; 0202DC44 10d04de2
	mov      r7, r1                   ; 0202DC48 0170a0e1
	ldrh     r1, [sp, #0x2c]          ; 0202DC4C bc12dde1
	mov      r8, r0                   ; 0202DC50 0080a0e1
	mov      r0, r7                   ; 0202DC54 0700a0e1
	mov      r6, r2                   ; 0202DC58 0260a0e1
	mov      r5, r3                   ; 0202DC5C 0350a0e1
	bl       Sub_0202CD3C             ; 0202DC60 35fcffeb
	ldr      r1, [pc, #0xf4]          ; 0202DC64 f4109fe5
	mov      r4, r0                   ; 0202DC68 0040a0e1
	cmp      r4, r1                   ; 0202DC6C 010054e1
	ldreq    r0, [r7]                 ; 0202DC70 00009705
	ldrheq   r4, [r0, #2]             ; 0202DC74 b240d001
	mov      r0, r7                   ; 0202DC78 0700a0e1
	mov      r1, r4                   ; 0202DC7C 0410a0e1
	bl       Strlen_0202CD84          ; 0202DC80 3ffcffeb
	str      r0, [sp, #8]             ; 0202DC84 08008de5
	ldr      r1, [r7]                 ; 0202DC88 001097e5
	ldr      r2, [r1, #8]             ; 0202DC8C 082091e5
	ldrh     r1, [r2, #2]             ; 0202DC90 b210d2e1
	add      r2, r2, #8               ; 0202DC94 082082e2
	mla      r1, r4, r1, r2           ; 0202DC98 942121e0
	str      r1, [sp, #0xc]           ; 0202DC9C 0c108de5
	ldr      r1, [r7]                 ; 0202DCA0 001097e5
	ldr      r3, [r1, #8]             ; 0202DCA4 083091e5
	ldrb     r1, [r3, #7]             ; 0202DCA8 0710d3e5
	cmp      r1, #7                   ; 0202DCAC 070051e3
	addls    pc, pc, r1, lsl #2       ; 0202DCB0 01f18f90
	b        .loc_0202DD24            ; 0202DCB4 1a0000ea
.loc_0202DCB8:
	b        .loc_0202DCD8            ; 0202DCB8 060000ea
.loc_0202DCBC:
	b        .loc_0202DCE4            ; 0202DCBC 080000ea
.loc_0202DCC0:
	b        .loc_0202DCE4            ; 0202DCC0 070000ea
.loc_0202DCC4:
	b        .loc_0202DCF8            ; 0202DCC4 0b0000ea
.loc_0202DCC8:
	b        .loc_0202DCF8            ; 0202DCC8 0a0000ea
.loc_0202DCCC:
	b        .loc_0202DD14            ; 0202DCCC 100000ea
.loc_0202DCD0:
	b        .loc_0202DD14            ; 0202DCD0 0f0000ea
.loc_0202DCD4:
	b        .loc_0202DCD8            ; 0202DCD4 ffffffea
.loc_0202DCD8:
	ldrsb    r0, [r0]                 ; 0202DCD8 d000d0e1
	add      r6, r6, r0               ; 0202DCDC 006086e0
	b        .loc_0202DD24            ; 0202DCE0 0f0000ea
.loc_0202DCE4:
	ldrb     r1, [r3]                 ; 0202DCE4 0010d3e5
	ldrsb    r0, [r0]                 ; 0202DCE8 d000d0e1
	sub      r6, r6, r1               ; 0202DCEC 016046e0
	add      r5, r5, r0               ; 0202DCF0 005085e0
	b        .loc_0202DD24            ; 0202DCF4 0a0000ea
.loc_0202DCF8:
	ldrsb    r2, [r0]                 ; 0202DCF8 d020d0e1
	ldrb     r1, [r0, #1]             ; 0202DCFC 0110d0e5
	ldrb     r0, [r3, #1]             ; 0202DD00 0100d3e5
	add      r1, r2, r1               ; 0202DD04 011082e0
	sub      r6, r6, r1               ; 0202DD08 016046e0
	sub      r5, r5, r0               ; 0202DD0C 005045e0
	b        .loc_0202DD24            ; 0202DD10 030000ea
.loc_0202DD14:
	ldrsb    r1, [r0]                 ; 0202DD14 d010d0e1
	ldrb     r0, [r3, #1]             ; 0202DD18 0100d3e5
	add      r0, r1, r0               ; 0202DD1C 000081e0
	sub      r5, r5, r0               ; 0202DD20 005045e0
.loc_0202DD24:
	ldr      r1, [sp, #0x28]          ; 0202DD24 28109de5
	add      r0, sp, #8               ; 0202DD28 08008de2
	str      r1, [sp]                 ; 0202DD2C 00108de5
	str      r0, [sp, #4]             ; 0202DD30 04008de5
	ldr      r1, [r8, #0x14]          ; 0202DD34 141098e5
	mov      r0, r8                   ; 0202DD38 0800a0e1
	ldr      r4, [r1]                 ; 0202DD3C 004091e5
	mov      r1, r7                   ; 0202DD40 0710a0e1
	mov      r2, r6                   ; 0202DD44 0620a0e1
	mov      r3, r5                   ; 0202DD48 0530a0e1
	blx      r4                       ; 0202DD4C 34ff2fe1
	ldr      r0, [sp, #8]             ; 0202DD50 08009de5
	ldrsb    r0, [r0, #2]             ; 0202DD54 d200d0e1
	add      sp, sp, #0x10            ; 0202DD58 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0202DD5C f081bde8
	.word    0x0000FFFF          ; 0202DD60


Sub_0202DD64::
; General logic (not yet identified)
; arm at 0x0202DD64, 0x2C bytes
; calls: Sub_0202DC18
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0202DD64 00402de9
	sub      sp, sp, #0xc             ; 0202DD68 0cd04de2
	ldr      lr, [sp, #0x10]          ; 0202DD6C 10e09de5
	; ptr 0x0211C088
	ldr      ip, [pc, #0x14]          ; 0202DD70 14c09fe5
	str      lr, [sp]                 ; 0202DD74 00e08de5
	str      ip, [sp, #4]             ; 0202DD78 04c08de5
	str      r2, [sp, #8]             ; 0202DD7C 08208de5
	bl       Sub_0202DC18             ; 0202DD80 a4ffffeb
	add      sp, sp, #0xc             ; 0202DD84 0cd08de2
	ldm      sp!, {pc}                ; 0202DD88 0080bde8
	.word    0x0211C088          ; 0202DD8C


Sub_0202DD90::
; General logic (not yet identified)
; arm at 0x0202DD90, 0x88 bytes
; calls: Sub_0202DC18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202DD90 38402de9
	sub      sp, sp, #0x10            ; 0202DD94 10d04de2
	cmp      r2, #8                   ; 0202DD98 080052e3
	movlt    r4, r2                   ; 0202DD9C 0240a0b1
	movge    ip, #3                   ; 0202DDA0 03c0a0a3
	clzlt    r4, r4                   ; 0202DDA4 144f6fb1
	rsblt    ip, r4, #0x1f            ; 0202DDA8 1fc064b2
	cmp      r3, #8                   ; 0202DDAC 080053e3
	movlt    r4, r3                   ; 0202DDB0 0340a0b1
	movge    r5, #3                   ; 0202DDB4 0350a0a3
	clzlt    r4, r4                   ; 0202DDB8 144f6fb1
	rsblt    r5, r4, #0x1f            ; 0202DDBC 1f5064b2
	; ptr 0x0211C0A0
	ldr      r4, [pc, #0x48]          ; 0202DDC0 48409fe5
	ldr      lr, [sp, #0xc]           ; 0202DDC4 0ce09de5
	add      r5, r4, r5, lsl #3       ; 0202DDC8 855184e0
	add      r4, r5, ip, lsl #1       ; 0202DDCC 8c4085e0
	ldrb     ip, [r5, ip, lsl #1]     ; 0202DDD0 8cc0d5e7
	bic      r5, lr, #0xff            ; 0202DDD4 ff50cee3
	ldrb     r4, [r4, #1]             ; 0202DDD8 0140d4e5
	ldr      lr, [sp, #0x20]          ; 0202DDDC 20e09de5
	orr      r5, r5, ip               ; 0202DDE0 0c5085e1
	str      lr, [sp]                 ; 0202DDE4 00e08de5
	; ptr 0x0211C094
	ldr      ip, [pc, #0x24]          ; 0202DDE8 24c09fe5
	bic      lr, r5, #0xff00          ; 0202DDEC ffecc5e3
	lsl      r4, r4, #0x18            ; 0202DDF0 044ca0e1
	orr      r4, lr, r4, lsr #16      ; 0202DDF4 24488ee1
	str      ip, [sp, #4]             ; 0202DDF8 04c08de5
	str      r4, [sp, #0xc]           ; 0202DDFC 0c408de5
	str      r4, [sp, #8]             ; 0202DE00 08408de5
	bl       Sub_0202DC18             ; 0202DE04 83ffffeb
	add      sp, sp, #0x10            ; 0202DE08 10d08de2
	pop      {r3, r4, r5, pc}         ; 0202DE0C 3880bde8
	.word    0x0211C0A0          ; 0202DE10
	.word    0x0211C094          ; 0202DE14


Sub_0202DE18::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202DE18, 0xB0 bytes
; calls: Memcpy_0202DEC8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0202DE18 f0412de9
	sub      sp, sp, #8               ; 0202DE1C 08d04de2
	ldr      r5, [sp, #0x24]          ; 0202DE20 24509de5
	ldr      lr, [sp, #0x20]          ; 0202DE24 20e09de5
	cmp      r5, #0x20                ; 0202DE28 200055e3
	ldr      ip, [sp, #0x28]          ; 0202DE2C 28c09de5
	bgt      .loc_0202DE54            ; 0202DE30 070000ca
	mla      r4, r5, lr, r3           ; 0202DE34 953e24e0
	ldr      lr, [sp, #0x2c]          ; 0202DE38 2ce09de5
	mov      r3, r5                   ; 0202DE3C 0530a0e1
	add      r0, r0, r4, lsl #1       ; 0202DE40 840080e0
	stm      sp, {ip, lr}             ; 0202DE44 00508de8
	bl       Memcpy_0202DEC8          ; 0202DE48 1e0000eb
	add      sp, sp, #8               ; 0202DE4C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0202DE50 f081bde8
.loc_0202DE54:
	add      r6, lr, r2               ; 0202DE54 02608ee0
	ldr      r4, [sp, #0x2c]          ; 0202DE58 2c409de5
	cmp      lr, r6                   ; 0202DE5C 06005ee1
	add      r5, r3, r1               ; 0202DE60 015083e0
	addge    sp, sp, #8               ; 0202DE64 08d08da2
	lsl      r1, r4, #0x1c            ; 0202DE68 041ea0e1
	popge    {r4, r5, r6, r7, r8, pc} ; 0202DE6C f081bda8
.loc_0202DE70:
	cmp      lr, #0x20                ; 0202DE70 20005ee3
	movlt    r2, lr                   ; 0202DE74 0e20a0b1
	addge    r2, lr, #0x20            ; 0202DE78 20208ea2
	mov      r7, r3                   ; 0202DE7C 0370a0e1
	cmp      r3, r5                   ; 0202DE80 050053e1
	add      r8, r0, r2, lsl #6       ; 0202DE84 028380e0
	bge      .loc_0202DEB4            ; 0202DE88 090000aa
.loc_0202DE8C:
	cmp      r7, #0x20                ; 0202DE8C 200057e3
	movlt    r2, r7                   ; 0202DE90 0720a0b1
	addge    r2, r7, #0x3e0           ; 0202DE94 3e2e87a2
	orr      r4, ip, r1, lsr #16      ; 0202DE98 21488ce1
	lsl      r2, r2, #1               ; 0202DE9C 8220a0e1
	add      r7, r7, #1               ; 0202DEA0 017087e2
	strh     r4, [r8, r2]             ; 0202DEA4 b24088e1
	cmp      r7, r5                   ; 0202DEA8 050057e1
	add      ip, ip, #1               ; 0202DEAC 01c08ce2
	blt      .loc_0202DE8C            ; 0202DEB0 f5ffffba
.loc_0202DEB4:
	add      lr, lr, #1               ; 0202DEB4 01e08ee2
	cmp      lr, r6                   ; 0202DEB8 06005ee1
	blt      .loc_0202DE70            ; 0202DEBC ebffffba
	add      sp, sp, #8               ; 0202DEC0 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0202DEC4 f081bde8


Memcpy_0202DEC8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202DEC8, 0x5C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0202DEC8 f0412de9
	ldr      r4, [sp, #0x1c]          ; 0202DECC 1c409de5
	ldr      r8, [sp, #0x18]          ; 0202DED0 18809de5
	mov      r6, #0                   ; 0202DED4 0060a0e3
	cmp      r2, #0                   ; 0202DED8 000052e3
	lsl      ip, r4, #0x1c            ; 0202DEDC 04cea0e1
	pople    {r4, r5, r6, r7, r8, pc} ; 0202DEE0 f081bdd8
	mov      r4, r6                   ; 0202DEE4 0640a0e1
.loc_0202DEE8:
	mov      r7, r0                   ; 0202DEE8 0070a0e1
	mov      r5, r4                   ; 0202DEEC 0450a0e1
	cmp      r1, #0                   ; 0202DEF0 000051e3
	ble      .loc_0202DF10            ; 0202DEF4 050000da
.loc_0202DEF8:
	orr      lr, r8, ip, lsr #16      ; 0202DEF8 2ce888e1
	add      r5, r5, #1               ; 0202DEFC 015085e2
	cmp      r5, r1                   ; 0202DF00 010055e1
	add      r8, r8, #1               ; 0202DF04 018088e2
	strh     lr, [r7], #2             ; 0202DF08 b2e0c7e0
	blt      .loc_0202DEF8            ; 0202DF0C f9ffffba
.loc_0202DF10:
	add      r6, r6, #1               ; 0202DF10 016086e2
	cmp      r6, r2                   ; 0202DF14 020056e1
	add      r0, r0, r3, lsl #1       ; 0202DF18 830080e0
	blt      .loc_0202DEE8            ; 0202DF1C f1ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0202DF20 f081bde8


Sub_0202DF24::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202DF24, 0x5C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202DF24 38402de9
	lsr      r3, r0, #3               ; 0202DF28 a031a0e1
	lsr      r5, r1, #3               ; 0202DF2C a151a0e1
	mov      r2, #0                   ; 0202DF30 0020a0e3
	mla      lr, r3, r5, r2           ; 0202DF34 93252ee0
	and      r4, r0, #2               ; 0202DF38 024000e2
	and      r2, r0, #1               ; 0202DF3C 012000e2
	add      r2, r2, r4, lsr #1       ; 0202DF40 a42082e0
	and      r0, r0, #4               ; 0202DF44 040000e2
	lsl      ip, r2, #1               ; 0202DF48 82c0a0e1
	add      ip, ip, r0, lsr #2       ; 0202DF4C 20c18ce0
	mla      ip, r5, ip, lr           ; 0202DF50 95ec2ce0
	and      r4, r1, #2               ; 0202DF54 024001e2
	and      lr, r1, #1               ; 0202DF58 01e001e2
	add      r4, lr, r4, lsr #1       ; 0202DF5C a4408ee0
	and      lr, r1, #4               ; 0202DF60 04e001e2
	lsl      r1, r4, #1               ; 0202DF64 8410a0e1
	add      r1, r1, lr, lsr #2       ; 0202DF68 2e1181e0
	mla      ip, r3, r1, ip           ; 0202DF6C 93c12ce0
	add      r1, r2, r0, lsr #2       ; 0202DF70 201182e0
	add      r0, r4, lr, lsr #2       ; 0202DF74 2e0184e0
	mla      r0, r1, r0, ip           ; 0202DF78 91c020e0
	pop      {r3, r4, r5, pc}         ; 0202DF7C 3880bde8


Sub_0202DF80::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202DF80, 0x2F8 bytes
; calls: Sub_0202D07C, Sub_0202DF80
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202DF80 f84f2de9
	sub      sp, sp, #0x38            ; 0202DF84 38d04de2
	mov      r7, r0                   ; 0202DF88 0070a0e1
	mov      r0, r1                   ; 0202DF8C 0100a0e1
	cmp      r0, #8                   ; 0202DF90 080050e3
	ldr      r0, [sp, #0x60]          ; 0202DF94 60009de5
	str      r1, [sp, #0x10]          ; 0202DF98 10108de5
	str      r0, [sp, #0x60]          ; 0202DF9C 60008de5
	str      r2, [sp, #0x14]          ; 0202DFA0 14208de5
	ldrlt    r0, [sp, #0x10]          ; 0202DFA4 10009db5
	str      r3, [sp, #0x34]          ; 0202DFA8 34308de5
	ldr      r6, [sp, #0x64]          ; 0202DFAC 64609de5
	ldr      r5, [sp, #0x68]          ; 0202DFB0 68509de5
	ldr      r4, [sp, #0x6c]          ; 0202DFB4 6c409de5
	movge    r2, #3                   ; 0202DFB8 0320a0a3
	clzlt    r0, r0                   ; 0202DFBC 100f6fb1
	rsblt    r2, r0, #0x1f            ; 0202DFC0 1f2060b2
	ldr      r0, [sp, #0x14]          ; 0202DFC4 14009de5
	cmp      r0, #8                   ; 0202DFC8 080050e3
	ldrlt    r0, [sp, #0x14]          ; 0202DFCC 14009db5
	movge    r1, #3                   ; 0202DFD0 0310a0a3
	clzlt    r0, r0                   ; 0202DFD4 100f6fb1
	rsblt    r1, r0, #0x1f            ; 0202DFD8 1f1060b2
	; ptr 0x0211C0A0
	ldr      r0, [pc, #0x288]         ; 0202DFDC 88029fe5
	mvn      r3, #0                   ; 0202DFE0 0030e0e3
	add      r1, r0, r1, lsl #3       ; 0202DFE4 811180e0
	add      r0, r1, r2, lsl #1       ; 0202DFE8 820081e0
	ldrb     fp, [r1, r2, lsl #1]     ; 0202DFEC 82b0d1e7
	ldrb     r1, [r0, #1]             ; 0202DFF0 0110d0e5
	ldr      r2, [sp, #0x14]          ; 0202DFF4 14209de5
	cmp      r6, #0                   ; 0202DFF8 000056e3
	str      r1, [sp, #0x30]          ; 0202DFFC 30108de5
	ldr      r1, [sp, #0x10]          ; 0202E000 10109de5
	and      r1, r1, r3, lsl fp       ; 0202E004 131b01e0
	str      r1, [sp, #0x2c]          ; 0202E008 2c108de5
	ldr      r1, [sp, #0x30]          ; 0202E00C 30109de5
	and      r1, r2, r3, lsl r1       ; 0202E010 131102e0
	str      r1, [sp, #0x28]          ; 0202E014 28108de5
	moveq    r1, #1                   ; 0202E018 0110a003
	streq    r1, [sp, #0x18]          ; 0202E01C 18108d05
	movne    r1, #2                   ; 0202E020 0210a013
	strne    r1, [sp, #0x18]          ; 0202E024 18108d15
	mov      r1, #0                   ; 0202E028 0010a0e3
	str      r1, [sp, #0x24]          ; 0202E02C 24108de5
	bl       Sub_0202D07C             ; 0202E030 11fcffeb
	ldr      r1, [sp, #0x10]          ; 0202E034 10109de5
	ldr      r2, [sp, #0x14]          ; 0202E038 14209de5
	asr      sb, r1, fp               ; 0202E03C 519ba0e1
	ldr      r1, [sp, #0x30]          ; 0202E040 30109de5
	asr      r1, r2, r1               ; 0202E044 5211a0e1
	str      r1, [sp, #0x20]          ; 0202E048 20108de5
	ldr      r1, [sp, #0x18]          ; 0202E04C 18109de5
	lsl      r2, r1, fp               ; 0202E050 112ba0e1
	ldr      r1, [sp, #0x30]          ; 0202E054 30109de5
	lsl      r8, r2, r1               ; 0202E058 1281a0e1
	mov      r1, #0                   ; 0202E05C 0010a0e3
	str      r1, [sp, #0x1c]          ; 0202E060 1c108de5
	b        .loc_0202E100            ; 0202E064 250000ea
.loc_0202E068:
	ldr      r2, [sp, #0x1c]          ; 0202E068 1c209de5
	ldr      r1, [sp, #0x30]          ; 0202E06C 30109de5
	mov      sl, #0                   ; 0202E070 00a0a0e3
	lsl      r2, r2, r1               ; 0202E074 1221a0e1
	ldr      r1, [sp, #0x60]          ; 0202E078 60109de5
	add      r1, r1, r2, lsl #3       ; 0202E07C 821181e0
	mov      r2, #0x400               ; 0202E080 012ba0e3
	and      r3, r1, #0xff            ; 0202E084 ff3001e2
	rsb      r2, r2, #0               ; 0202E088 002062e2
	b        .loc_0202E0EC            ; 0202E08C 160000ea
.loc_0202E090:
	lsl      ip, sl, fp               ; 0202E090 1acba0e1
	ldr      r1, [sp, #0x34]          ; 0202E094 34109de5
	add      sl, sl, #1               ; 0202E098 01a08ae2
	add      r1, r1, ip, lsl #3       ; 0202E09C 8c1181e0
	lsl      lr, r1, #0x17            ; 0202E0A0 81eba0e1
	ldr      ip, [r7]                 ; 0202E0A4 00c097e5
	ldr      r1, [pc, #0x1c0]         ; 0202E0A8 c0119fe5
	and      r1, ip, r1               ; 0202E0AC 01100ce0
	orr      r1, r1, r3               ; 0202E0B0 031081e1
	orr      ip, r1, lr, lsr #7       ; 0202E0B4 aec381e1
	ldr      r1, [pc, #0x1b4]         ; 0202E0B8 b4119fe5
	and      r1, ip, r1               ; 0202E0BC 01100ce0
	orr      r1, r1, r0               ; 0202E0C0 001081e1
	str      r1, [r7]                 ; 0202E0C4 001087e5
	ldrh     r1, [r7, #4]             ; 0202E0C8 b410d7e1
	and      r1, r1, r2               ; 0202E0CC 021001e0
	orr      r1, r1, r5               ; 0202E0D0 051081e1
	strh     r1, [r7, #4]             ; 0202E0D4 b410c7e1
	ldr      r1, [r7]                 ; 0202E0D8 001097e5
	add      r5, r5, r8, asr r4       ; 0202E0DC 585485e0
	bic      r1, r1, #0x2000          ; 0202E0E0 021ac1e3
	orr      r1, r1, r6, lsl #13      ; 0202E0E4 861681e1
	str      r1, [r7], #8             ; 0202E0E8 081087e4
.loc_0202E0EC:
	cmp      sl, sb                   ; 0202E0EC 09005ae1
	blt      .loc_0202E090            ; 0202E0F0 e6ffffba
	ldr      r1, [sp, #0x1c]          ; 0202E0F4 1c109de5
	add      r1, r1, #1               ; 0202E0F8 011081e2
	str      r1, [sp, #0x1c]          ; 0202E0FC 1c108de5
.loc_0202E100:
	ldr      r2, [sp, #0x1c]          ; 0202E100 1c209de5
	ldr      r1, [sp, #0x20]          ; 0202E104 20109de5
	cmp      r2, r1                   ; 0202E108 010052e1
	blt      .loc_0202E068            ; 0202E10C d5ffffba
	ldr      r0, [sp, #0x24]          ; 0202E110 24009de5
	mla      r0, sb, r1, r0           ; 0202E114 990120e0
	str      r0, [sp, #0x24]          ; 0202E118 24008de5
	ldr      r1, [sp, #0x2c]          ; 0202E11C 2c109de5
	ldr      r0, [sp, #0x10]          ; 0202E120 10009de5
	cmp      r1, r0                   ; 0202E124 000051e1
	bhs      .loc_0202E188            ; 0202E128 1600002a
	ldr      r0, [sp, #0x60]          ; 0202E12C 60009de5
	ldr      r1, [sp, #0x10]          ; 0202E130 10109de5
	stm      sp, {r0, r6}             ; 0202E134 41008de8
	ldr      r0, [sp, #0x2c]          ; 0202E138 2c009de5
	ldr      r2, [sp, #0x2c]          ; 0202E13C 2c209de5
	sub      r8, r1, r0               ; 0202E140 008041e0
	ldr      r1, [sp, #0x34]          ; 0202E144 34109de5
	str      r5, [sp, #8]             ; 0202E148 08508de5
	add      r3, r1, r2, lsl #3       ; 0202E14C 823181e0
	ldr      r2, [sp, #0x28]          ; 0202E150 28209de5
	mov      r0, r7                   ; 0202E154 0700a0e1
	mov      r1, r8                   ; 0202E158 0810a0e1
	str      r4, [sp, #0xc]           ; 0202E15C 0c408de5
	bl       Sub_0202DF80             ; 0202E160 86ffffeb
	ldr      r1, [sp, #0x18]          ; 0202E164 18109de5
	add      r7, r7, r0, lsl #3       ; 0202E168 807187e0
	mul      r2, r1, r8               ; 0202E16C 910802e0
	ldr      r1, [sp, #0x28]          ; 0202E170 28109de5
	mul      r2, r1, r2               ; 0202E174 910202e0
	ldr      r1, [sp, #0x24]          ; 0202E178 24109de5
	add      r5, r5, r2, lsr r4       ; 0202E17C 325485e0
	add      r0, r1, r0               ; 0202E180 000081e0
	str      r0, [sp, #0x24]          ; 0202E184 24008de5
.loc_0202E188:
	ldr      r1, [sp, #0x28]          ; 0202E188 28109de5
	ldr      r0, [sp, #0x14]          ; 0202E18C 14009de5
	cmp      r1, r0                   ; 0202E190 000051e1
	bhs      .loc_0202E1F4            ; 0202E194 1600002a
	ldr      r1, [sp, #0x60]          ; 0202E198 60109de5
	ldr      r0, [sp, #0x28]          ; 0202E19C 28009de5
	ldr      r3, [sp, #0x34]          ; 0202E1A0 34309de5
	add      r0, r1, r0, lsl #3       ; 0202E1A4 800181e0
	stm      sp, {r0, r6}             ; 0202E1A8 41008de8
	str      r5, [sp, #8]             ; 0202E1AC 08508de5
	ldr      r1, [sp, #0x14]          ; 0202E1B0 14109de5
	ldr      r0, [sp, #0x28]          ; 0202E1B4 28009de5
	str      r4, [sp, #0xc]           ; 0202E1B8 0c408de5
	sub      r8, r1, r0               ; 0202E1BC 008041e0
	ldr      r1, [sp, #0x2c]          ; 0202E1C0 2c109de5
	mov      r0, r7                   ; 0202E1C4 0700a0e1
	mov      r2, r8                   ; 0202E1C8 0820a0e1
	bl       Sub_0202DF80             ; 0202E1CC 6bffffeb
	ldr      r2, [sp, #0x18]          ; 0202E1D0 18209de5
	ldr      r1, [sp, #0x2c]          ; 0202E1D4 2c109de5
	add      r7, r7, r0, lsl #3       ; 0202E1D8 807187e0
	mul      r1, r2, r1               ; 0202E1DC 920101e0
	mul      r1, r8, r1               ; 0202E1E0 980101e0
	add      r5, r5, r1, lsr r4       ; 0202E1E4 315485e0
	ldr      r1, [sp, #0x24]          ; 0202E1E8 24109de5
	add      r0, r1, r0               ; 0202E1EC 000081e0
	str      r0, [sp, #0x24]          ; 0202E1F0 24008de5
.loc_0202E1F4:
	ldr      r1, [sp, #0x2c]          ; 0202E1F4 2c109de5
	ldr      r0, [sp, #0x10]          ; 0202E1F8 10009de5
	cmp      r1, r0                   ; 0202E1FC 000051e1
	ldrlo    r1, [sp, #0x28]          ; 0202E200 28109d35
	ldrlo    r0, [sp, #0x14]          ; 0202E204 14009d35
	cmplo    r1, r0                   ; 0202E208 00005131
	bhs      .loc_0202E260            ; 0202E20C 1300002a
	ldr      r1, [sp, #0x60]          ; 0202E210 60109de5
	ldr      r0, [sp, #0x28]          ; 0202E214 28009de5
	ldr      r2, [sp, #0x10]          ; 0202E218 10209de5
	add      r0, r1, r0, lsl #3       ; 0202E21C 800181e0
	stm      sp, {r0, r6}             ; 0202E220 41008de8
	str      r5, [sp, #8]             ; 0202E224 08508de5
	ldr      r1, [sp, #0x2c]          ; 0202E228 2c109de5
	ldr      r3, [sp, #0x14]          ; 0202E22C 14309de5
	sub      r1, r2, r1               ; 0202E230 011042e0
	ldr      r2, [sp, #0x28]          ; 0202E234 28209de5
	ldr      r5, [sp, #0x2c]          ; 0202E238 2c509de5
	sub      r2, r3, r2               ; 0202E23C 022043e0
	ldr      r3, [sp, #0x34]          ; 0202E240 34309de5
	mov      r0, r7                   ; 0202E244 0700a0e1
	add      r3, r3, r5, lsl #3       ; 0202E248 853183e0
	str      r4, [sp, #0xc]           ; 0202E24C 0c408de5
	bl       Sub_0202DF80             ; 0202E250 4affffeb
	ldr      r1, [sp, #0x24]          ; 0202E254 24109de5
	add      r0, r1, r0               ; 0202E258 000081e0
	str      r0, [sp, #0x24]          ; 0202E25C 24008de5
.loc_0202E260:
	ldr      r0, [sp, #0x24]          ; 0202E260 24009de5
	add      sp, sp, #0x38            ; 0202E264 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202E268 f88fbde8
	.word    0x0211C0A0          ; 0202E26C
	.word    0xFE00FF00          ; 0202E270
	.word    0x3FFF3FFF          ; 0202E274


Sub_0202E278::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202E278, 0xB4 bytes
; calls: Sub_0202DC40
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202E278 f84f2de9
	sub      sp, sp, #0x10            ; 0202E27C 10d04de2
	mov      fp, r0                   ; 0202E280 00b0a0e1
	ldr      r4, [fp, #8]             ; 0202E284 08409be5
	ldr      r5, [fp, #4]             ; 0202E288 04509be5
	ldr      r6, [sp, #0x38]          ; 0202E28C 38609de5
	add      r0, sp, #0xc             ; 0202E290 0c008de2
	str      r6, [sp, #0xc]           ; 0202E294 0c608de5
	ldr      r6, [r5, #4]             ; 0202E298 046095e5
	mov      sl, r1                   ; 0202E29C 01a0a0e1
	mov      sb, r2                   ; 0202E2A0 0290a0e1
	str      r3, [sp, #8]             ; 0202E2A4 08308de5
	ldrsb    r8, [sp, #0x41]          ; 0202E2A8 d184dde1
	blx      r6                       ; 0202E2AC 36ff2fe1
	cmp      r0, #0                   ; 0202E2B0 000050e3
	beq      .loc_0202E300            ; 0202E2B4 1100000a
	ldrsb    r7, [sp, #0x40]          ; 0202E2B8 d074dde1
.loc_0202E2BC:
	cmp      r0, #0xa                 ; 0202E2BC 0a0050e3
	beq      .loc_0202E300            ; 0202E2C0 0e00000a
	ldr      r1, [sp, #8]             ; 0202E2C4 08109de5
	mov      r2, sl                   ; 0202E2C8 0a20a0e1
	str      r1, [sp]                 ; 0202E2CC 00108de5
	str      r0, [sp, #4]             ; 0202E2D0 04008de5
	ldr      r0, [fp]                 ; 0202E2D4 00009be5
	mov      r1, r5                   ; 0202E2D8 0510a0e1
	mov      r3, sb                   ; 0202E2DC 0930a0e1
	bl       Sub_0202DC40             ; 0202E2E0 56feffeb
	add      r0, r4, r0               ; 0202E2E4 000084e0
	mla      sl, r0, r7, sl           ; 0202E2E8 90a72ae0
	mla      sb, r0, r8, sb           ; 0202E2EC 909829e0
	add      r0, sp, #0xc             ; 0202E2F0 0c008de2
	blx      r6                       ; 0202E2F4 36ff2fe1
	cmp      r0, #0                   ; 0202E2F8 000050e3
	bne      .loc_0202E2BC            ; 0202E2FC eeffff1a
.loc_0202E300:
	ldr      r1, [sp, #0x3c]          ; 0202E300 3c109de5
	cmp      r1, #0                   ; 0202E304 000051e3
	addeq    sp, sp, #0x10            ; 0202E308 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202E30C f88fbd08
	cmp      r0, #0xa                 ; 0202E310 0a0050e3
	ldreq    r1, [sp, #0xc]           ; 0202E314 0c109d05
	ldr      r0, [sp, #0x3c]          ; 0202E318 3c009de5
	movne    r1, #0                   ; 0202E31C 0010a013
	str      r1, [r0]                 ; 0202E320 001080e5
	add      sp, sp, #0x10            ; 0202E324 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202E328 f88fbde8


Sub_0202E32C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202E32C, 0x168 bytes
; calls: Sub_0202CDD0, Sub_0202E278
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202E32C f04f2de9
	sub      sp, sp, #0x34            ; 0202E330 34d04de2
	mov      sl, r0                   ; 0202E334 00a0a0e1
	ldr      r0, [sl, #4]             ; 0202E338 04009ae5
	ldr      r4, [sp, #0x60]          ; 0202E33C 60409de5
	ldr      r0, [r0]                 ; 0202E340 000090e5
	ldrsb    r8, [sp, #0x65]          ; 0202E344 d586dde1
	ldrsb    r0, [r0, #1]             ; 0202E348 d100d0e1
	ldr      r5, [sl, #0xc]           ; 0202E34C 0c509ae5
	ldrsb    sb, [sp, #0x64]          ; 0202E350 d496dde1
	add      r5, r5, r0               ; 0202E354 005085e0
	rsb      r0, r8, #0               ; 0202E358 000068e2
	mul      r0, r5, r0               ; 0202E35C 950000e0
	str      r0, [sp, #0x20]          ; 0202E360 20008de5
	mul      r0, r5, sb               ; 0202E364 950900e0
	str      r0, [sp, #0x1c]          ; 0202E368 1c008de5
	ldr      r0, [sp, #0x58]          ; 0202E36C 58009de5
	str      r1, [sp, #0xc]           ; 0202E370 0c108de5
	str      r2, [sp, #0x10]          ; 0202E374 10208de5
	mov      fp, r3                   ; 0202E378 03b0a0e1
	str      r4, [sp, #0x30]          ; 0202E37C 30408de5
	cmp      r4, #0                   ; 0202E380 000054e3
	str      r0, [sp, #0x58]          ; 0202E384 58008de5
	addeq    sp, sp, #0x34            ; 0202E388 34d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202E38C f08fbd08
	ldr      r2, [sp, #0x5c]          ; 0202E390 5c209de5
	mov      r6, #0                   ; 0202E394 0060a0e3
	and      r0, r2, #0x800           ; 0202E398 020b02e2
	add      r1, fp, #1               ; 0202E39C 01108be2
	str      r0, [sp, #0x18]          ; 0202E3A0 18008de5
	add      r0, r1, r1, lsr #31      ; 0202E3A4 a10f81e0
	str      r0, [sp, #0x2c]          ; 0202E3A8 2c008de5
	and      r0, r2, #0x400           ; 0202E3AC 010b02e2
	str      r0, [sp, #0x14]          ; 0202E3B0 14008de5
	ldrb     r0, [sp, #0x64]          ; 0202E3B4 6400dde5
	mov      r7, r6                   ; 0202E3B8 0670a0e1
	str      r0, [sp, #0x24]          ; 0202E3BC 24008de5
	ldrb     r0, [sp, #0x65]          ; 0202E3C0 6500dde5
	str      r0, [sp, #0x28]          ; 0202E3C4 28008de5
.loc_0202E3C8:
	ldr      r0, [sp, #0x18]          ; 0202E3C8 18009de5
	cmp      r0, #0                   ; 0202E3CC 000050e3
	ldr      r0, [sp, #0xc]           ; 0202E3D0 0c009de5
	add      r4, r0, r6               ; 0202E3D4 064080e0
	ldr      r0, [sp, #0x10]          ; 0202E3D8 10009de5
	add      r5, r0, r7               ; 0202E3DC 075080e0
	beq      .loc_0202E404            ; 0202E3E0 0700000a
	ldr      r2, [sp, #0x30]          ; 0202E3E4 30209de5
	mov      r3, #0                   ; 0202E3E8 0030a0e3
	ldmib    sl, {r0, r1}             ; 0202E3EC 03009ae9
	bl       Sub_0202CDD0             ; 0202E3F0 76faffeb
	sub      r0, fp, r0               ; 0202E3F4 00004be0
	mla      r4, r0, sb, r4           ; 0202E3F8 904924e0
	mla      r5, r0, r8, r5           ; 0202E3FC 905825e0
	b        .loc_0202E43C            ; 0202E400 0d0000ea
.loc_0202E404:
	ldr      r0, [sp, #0x14]          ; 0202E404 14009de5
	cmp      r0, #0                   ; 0202E408 000050e3
	beq      .loc_0202E43C            ; 0202E40C 0a00000a
	ldr      r2, [sp, #0x30]          ; 0202E410 30209de5
	mov      r3, #0                   ; 0202E414 0030a0e3
	ldmib    sl, {r0, r1}             ; 0202E418 03009ae9
	bl       Sub_0202CDD0             ; 0202E41C 6bfaffeb
	add      r0, r0, #1               ; 0202E420 010080e2
	add      r0, r0, r0, lsr #31      ; 0202E424 a00f80e0
	asr      r1, r0, #1               ; 0202E428 c010a0e1
	ldr      r0, [sp, #0x2c]          ; 0202E42C 2c009de5
	rsb      r0, r1, r0, asr #1       ; 0202E430 c00061e0
	mla      r4, r0, sb, r4           ; 0202E434 904924e0
	mla      r5, r0, r8, r5           ; 0202E438 905825e0
.loc_0202E43C:
	ldr      r3, [sp, #0x30]          ; 0202E43C 30309de5
	mov      r1, r4                   ; 0202E440 0410a0e1
	str      r3, [sp]                 ; 0202E444 00308de5
	add      r3, sp, #0x30            ; 0202E448 30308de2
	str      r3, [sp, #4]             ; 0202E44C 04308de5
	ldr      r3, [sp, #0x24]          ; 0202E450 24309de5
	mov      r2, r5                   ; 0202E454 0520a0e1
	strb     r3, [sp, #8]             ; 0202E458 0830cde5
	ldr      r3, [sp, #0x28]          ; 0202E45C 28309de5
	mov      r0, sl                   ; 0202E460 0a00a0e1
	strb     r3, [sp, #9]             ; 0202E464 0930cde5
	ldr      r3, [sp, #0x58]          ; 0202E468 58309de5
	bl       Sub_0202E278             ; 0202E46C 81ffffeb
	ldr      r0, [sp, #0x20]          ; 0202E470 20009de5
	add      r6, r6, r0               ; 0202E474 006086e0
	ldr      r0, [sp, #0x1c]          ; 0202E478 1c009de5
	add      r7, r7, r0               ; 0202E47C 007087e0
	ldr      r0, [sp, #0x30]          ; 0202E480 30009de5
	cmp      r0, #0                   ; 0202E484 000050e3
	bne      .loc_0202E3C8            ; 0202E488 ceffff1a
	add      sp, sp, #0x34            ; 0202E48C 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202E490 f08fbde8


Sub_0202E494::
; Uses multiply instructions
; arm at 0x0202E494, 0x124 bytes
; calls: Sub_0202CEF0, Sub_0202E32C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0202E494 f0412de9
	sub      sp, sp, #0x28            ; 0202E498 28d04de2
	ldr      r4, [sp, #0x44]          ; 0202E49C 44409de5
	mov      r8, r0                   ; 0202E4A0 0080a0e1
	str      r4, [sp]                 ; 0202E4A4 00408de5
	add      r0, sp, #0x18            ; 0202E4A8 18008de2
	mov      r7, r1                   ; 0202E4AC 0170a0e1
	mov      r6, r2                   ; 0202E4B0 0260a0e1
	mov      r5, r3                   ; 0202E4B4 0350a0e1
	ldmib    r8, {r1, r2, r3}         ; 0202E4B8 0e0098e9
	ldr      r4, [sp, #0x40]          ; 0202E4BC 40409de5
	bl       Sub_0202CEF0             ; 0202E4C0 8afaffeb
	ldr      r2, [sp, #0x18]          ; 0202E4C4 18209de5
	ldr      r0, [sp, #0x1c]          ; 0202E4C8 1c009de5
	str      r2, [sp, #0x10]          ; 0202E4CC 10208de5
	str      r0, [sp, #0x14]          ; 0202E4D0 14008de5
	str      r2, [sp, #0x20]          ; 0202E4D4 20208de5
	str      r0, [sp, #0x24]          ; 0202E4D8 24008de5
	tst      r4, #0x10                ; 0202E4DC 100014e3
	beq      .loc_0202E508            ; 0202E4E0 0800000a
	add      r0, r2, #1               ; 0202E4E4 010082e2
	rsb      r0, r0, #0               ; 0202E4E8 000060e2
	add      r0, r0, r0, lsr #31      ; 0202E4EC a00f80e0
	ldrsb    r1, [sp, #0x48]          ; 0202E4F0 d814dde1
	asr      r2, r0, #1               ; 0202E4F4 c020a0e1
	ldrsb    r0, [sp, #0x49]          ; 0202E4F8 d904dde1
	mla      r7, r2, r1, r7           ; 0202E4FC 927127e0
	mla      r6, r2, r0, r6           ; 0202E500 926026e0
	b        .loc_0202E524            ; 0202E504 060000ea
.loc_0202E508:
	tst      r4, #0x20                ; 0202E508 200014e3
	beq      .loc_0202E524            ; 0202E50C 0400000a
	ldrsb    r1, [sp, #0x48]          ; 0202E510 d814dde1
	ldrsb    r0, [sp, #0x49]          ; 0202E514 d904dde1
	rsb      r2, r2, #0               ; 0202E518 002062e2
	mla      r7, r2, r1, r7           ; 0202E51C 927127e0
	mla      r6, r2, r0, r6           ; 0202E520 926026e0
.loc_0202E524:
	tst      r4, #2                   ; 0202E524 020014e3
	beq      .loc_0202E558            ; 0202E528 0a00000a
	ldr      r0, [sp, #0x24]          ; 0202E52C 24009de5
	ldrsb    r2, [sp, #0x49]          ; 0202E530 d924dde1
	add      r0, r0, #1               ; 0202E534 010080e2
	rsb      r0, r0, #0               ; 0202E538 000060e2
	add      r0, r0, r0, lsr #31      ; 0202E53C a00f80e0
	ldrsb    r1, [sp, #0x48]          ; 0202E540 d814dde1
	asr      r3, r0, #1               ; 0202E544 c030a0e1
	rsb      r0, r2, #0               ; 0202E548 000062e2
	mla      r7, r3, r0, r7           ; 0202E54C 937027e0
	mla      r6, r3, r1, r6           ; 0202E550 936126e0
	b        .loc_0202E57C            ; 0202E554 080000ea
.loc_0202E558:
	tst      r4, #4                   ; 0202E558 040014e3
	beq      .loc_0202E57C            ; 0202E55C 0600000a
	ldrsb    r1, [sp, #0x49]          ; 0202E560 d914dde1
	ldr      r2, [sp, #0x24]          ; 0202E564 24209de5
	ldrsb    r0, [sp, #0x48]          ; 0202E568 d804dde1
	rsb      r2, r2, #0               ; 0202E56C 002062e2
	rsb      r1, r1, #0               ; 0202E570 001061e2
	mla      r7, r2, r1, r7           ; 0202E574 927127e0
	mla      r6, r2, r0, r6           ; 0202E578 926026e0
.loc_0202E57C:
	str      r5, [sp]                 ; 0202E57C 00508de5
	ldr      r1, [sp, #0x44]          ; 0202E580 44109de5
	str      r4, [sp, #4]             ; 0202E584 04408de5
	ldrb     r0, [sp, #0x48]          ; 0202E588 4800dde5
	str      r1, [sp, #8]             ; 0202E58C 08108de5
	ldrb     r4, [sp, #0x49]          ; 0202E590 4940dde5
	strb     r0, [sp, #0xc]           ; 0202E594 0c00cde5
	ldr      r3, [sp, #0x20]          ; 0202E598 20309de5
	mov      r0, r8                   ; 0202E59C 0800a0e1
	mov      r1, r7                   ; 0202E5A0 0710a0e1
	mov      r2, r6                   ; 0202E5A4 0620a0e1
	strb     r4, [sp, #0xd]           ; 0202E5A8 0d40cde5
	bl       Sub_0202E32C             ; 0202E5AC 5effffeb
	add      sp, sp, #0x28            ; 0202E5B0 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0202E5B4 f081bde8


Sub_0202E5B8::
; Uses multiply instructions
; arm at 0x0202E5B8, 0xE0 bytes
; calls: Memcpy_0202CE7C, Sub_0202E32C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202E5B8 f8402de9
	sub      sp, sp, #0x10            ; 0202E5BC 10d04de2
	ldr      ip, [sp, #0x30]          ; 0202E5C0 30c09de5
	mov      r7, r0                   ; 0202E5C4 0070a0e1
	mov      r6, r1                   ; 0202E5C8 0160a0e1
	mov      r5, r2                   ; 0202E5CC 0250a0e1
	mov      r4, r3                   ; 0202E5D0 0340a0e1
	tst      ip, #0x100               ; 0202E5D4 010c1ce3
	beq      .loc_0202E60C            ; 0202E5D8 0b00000a
	ldr      r0, [r7, #4]             ; 0202E5DC 040097e5
	ldr      r1, [r7, #0xc]           ; 0202E5E0 0c1097e5
	ldr      r2, [sp, #0x34]          ; 0202E5E4 34209de5
	bl       Memcpy_0202CE7C          ; 0202E5E8 23faffeb
	ldrsb    r2, [sp, #0x39]          ; 0202E5EC d923dde1
	ldr      r3, [sp, #0x28]          ; 0202E5F0 28309de5
	ldrsb    r1, [sp, #0x38]          ; 0202E5F4 d813dde1
	sub      r3, r3, r0               ; 0202E5F8 003043e0
	rsb      r0, r2, #0               ; 0202E5FC 000062e2
	mla      r6, r3, r0, r6           ; 0202E600 936026e0
	mla      r5, r3, r1, r5           ; 0202E604 935125e0
	b        .loc_0202E654            ; 0202E608 110000ea
.loc_0202E60C:
	tst      ip, #0x80                ; 0202E60C 80001ce3
	beq      .loc_0202E654            ; 0202E610 0f00000a
	ldr      r0, [r7, #4]             ; 0202E614 040097e5
	ldr      r1, [r7, #0xc]           ; 0202E618 0c1097e5
	ldr      r2, [sp, #0x34]          ; 0202E61C 34209de5
	bl       Memcpy_0202CE7C          ; 0202E620 15faffeb
	ldr      r1, [sp, #0x28]          ; 0202E624 28109de5
	add      r0, r0, #1               ; 0202E628 010080e2
	ldrsb    r3, [sp, #0x39]          ; 0202E62C d933dde1
	add      ip, r1, #1               ; 0202E630 01c081e2
	add      r1, r0, r0, lsr #31      ; 0202E634 a01f80e0
	ldrsb    r2, [sp, #0x38]          ; 0202E638 d823dde1
	add      r0, ip, ip, lsr #31      ; 0202E63C ac0f8ce0
	asr      r1, r1, #1               ; 0202E640 c110a0e1
	rsb      r1, r1, r0, asr #1       ; 0202E644 c01061e0
	rsb      r0, r3, #0               ; 0202E648 000063e2
	mla      r6, r1, r0, r6           ; 0202E64C 916026e0
	mla      r5, r1, r2, r5           ; 0202E650 915225e0
.loc_0202E654:
	ldr      r1, [sp, #0x2c]          ; 0202E654 2c109de5
	ldr      r0, [sp, #0x30]          ; 0202E658 30009de5
	str      r1, [sp]                 ; 0202E65C 00108de5
	ldr      r1, [sp, #0x34]          ; 0202E660 34109de5
	str      r0, [sp, #4]             ; 0202E664 04008de5
	ldrb     r0, [sp, #0x38]          ; 0202E668 3800dde5
	str      r1, [sp, #8]             ; 0202E66C 08108de5
	ldrb     ip, [sp, #0x39]          ; 0202E670 39c0dde5
	strb     r0, [sp, #0xc]           ; 0202E674 0c00cde5
	mov      r0, r7                   ; 0202E678 0700a0e1
	mov      r1, r6                   ; 0202E67C 0610a0e1
	mov      r2, r5                   ; 0202E680 0520a0e1
	mov      r3, r4                   ; 0202E684 0430a0e1
	strb     ip, [sp, #0xd]           ; 0202E688 0dc0cde5
	bl       Sub_0202E32C             ; 0202E68C 26ffffeb
	add      sp, sp, #0x10            ; 0202E690 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0202E694 f880bde8


CacheMpu_0202E698::
; General logic (not yet identified)
; arm at 0x0202E698, 0x1CC bytes, class: cache_mpu
; calls: CacheMpu_020076A4, Sub_0202E864, Strlen_02028E50
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0202E698 70402de9
	movs     r6, r0                   ; 0202E69C 0060b0e1
	mov      r5, r1                   ; 0202E6A0 0150a0e1
	mov      r4, #0                   ; 0202E6A4 0040a0e3
	beq      .loc_0202E710            ; 0202E6A8 1800000a
	cmp      r6, #0                   ; 0202E6AC 000056e3
	beq      .loc_0202E6C8            ; 0202E6B0 0400000a
	ldr      r1, [r6]                 ; 0202E6B4 001096e5
	ldr      r0, [pc, #0x194]         ; 0202E6B8 94019fe5
	cmp      r1, r0                   ; 0202E6BC 000051e1
	moveq    r0, #1                   ; 0202E6C0 0100a003
	beq      .loc_0202E6CC            ; 0202E6C4 0000000a
.loc_0202E6C8:
	mov      r0, #0                   ; 0202E6C8 0000a0e3
.loc_0202E6CC:
	cmp      r0, #0                   ; 0202E6CC 000050e3
	movne    r0, #1                   ; 0202E6D0 0100a013
	moveq    r0, #0                   ; 0202E6D4 0000a003
	cmp      r0, #0                   ; 0202E6D8 000050e3
	beq      .loc_0202E714            ; 0202E6DC 0c00000a
	cmp      r6, #0                   ; 0202E6E0 000056e3
	beq      .loc_0202E6FC            ; 0202E6E4 0400000a
	ldrh     r1, [r6, #6]             ; 0202E6E8 b610d6e1
	ldr      r0, [pc, #0x164]         ; 0202E6EC 64019fe5
	cmp      r1, r0                   ; 0202E6F0 000051e1
	movhs    r0, #1                   ; 0202E6F4 0100a023
	bhs      .loc_0202E700            ; 0202E6F8 0000002a
.loc_0202E6FC:
	mov      r0, #0                   ; 0202E6FC 0000a0e3
.loc_0202E700:
	cmp      r0, #0                   ; 0202E700 000050e3
	movne    r0, #1                   ; 0202E704 0100a013
	moveq    r0, #0                   ; 0202E708 0000a003
	b        .loc_0202E714            ; 0202E70C 000000ea
.loc_0202E710:
	mov      r0, r4                   ; 0202E710 0400a0e1
.loc_0202E714:
	cmp      r0, #0                   ; 0202E714 000050e3
	bne      .loc_0202E808            ; 0202E718 3a00001a
	cmp      r6, #0                   ; 0202E71C 000056e3
	beq      .loc_0202E784            ; 0202E720 1700000a
	beq      .loc_0202E73C            ; 0202E724 0400000a
	ldr      r1, [r6]                 ; 0202E728 001096e5
	ldr      r0, [pc, #0x120]         ; 0202E72C 20019fe5
	cmp      r1, r0                   ; 0202E730 000051e1
	moveq    r0, #1                   ; 0202E734 0100a003
	beq      .loc_0202E740            ; 0202E738 0000000a
.loc_0202E73C:
	mov      r0, #0                   ; 0202E73C 0000a0e3
.loc_0202E740:
	cmp      r0, #0                   ; 0202E740 000050e3
	movne    r0, #1                   ; 0202E744 0100a013
	moveq    r0, #0                   ; 0202E748 0000a003
	cmp      r0, #0                   ; 0202E74C 000050e3
	beq      .loc_0202E788            ; 0202E750 0c00000a
	cmp      r6, #0                   ; 0202E754 000056e3
	beq      .loc_0202E770            ; 0202E758 0400000a
	ldrh     r1, [r6, #6]             ; 0202E75C b610d6e1
	ldr      r0, [pc, #0xf4]          ; 0202E760 f4009fe5
	cmp      r1, r0                   ; 0202E764 000051e1
	movhs    r0, #1                   ; 0202E768 0100a023
	bhs      .loc_0202E774            ; 0202E76C 0000002a
.loc_0202E770:
	mov      r0, #0                   ; 0202E770 0000a0e3
.loc_0202E774:
	cmp      r0, #0                   ; 0202E774 000050e3
	movne    r0, #1                   ; 0202E778 0100a013
	moveq    r0, #0                   ; 0202E77C 0000a003
	b        .loc_0202E788            ; 0202E780 000000ea
.loc_0202E784:
	mov      r0, #0                   ; 0202E784 0000a0e3
.loc_0202E788:
	cmp      r0, #0                   ; 0202E788 000050e3
	bne      .loc_0202E808            ; 0202E78C 1d00001a
	cmp      r6, #0                   ; 0202E790 000056e3
	beq      .loc_0202E7F4            ; 0202E794 1600000a
	beq      .loc_0202E7B0            ; 0202E798 0400000a
	ldr      r1, [r6]                 ; 0202E79C 001096e5
	ldr      r0, [pc, #0xac]          ; 0202E7A0 ac009fe5
	cmp      r1, r0                   ; 0202E7A4 000051e1
	moveq    r0, #1                   ; 0202E7A8 0100a003
	beq      .loc_0202E7B4            ; 0202E7AC 0000000a
.loc_0202E7B0:
	mov      r0, #0                   ; 0202E7B0 0000a0e3
.loc_0202E7B4:
	cmp      r0, #0                   ; 0202E7B4 000050e3
	movne    r0, #1                   ; 0202E7B8 0100a013
	moveq    r0, #0                   ; 0202E7BC 0000a003
	cmp      r0, #0                   ; 0202E7C0 000050e3
	beq      .loc_0202E7F8            ; 0202E7C4 0b00000a
	cmp      r6, #0                   ; 0202E7C8 000056e3
	beq      .loc_0202E7E0            ; 0202E7CC 0300000a
	ldrh     r0, [r6, #6]             ; 0202E7D0 b600d6e1
	cmp      r0, #0x100               ; 0202E7D4 010c50e3
	movhs    r0, #1                   ; 0202E7D8 0100a023
	bhs      .loc_0202E7E4            ; 0202E7DC 0000002a
.loc_0202E7E0:
	mov      r0, #0                   ; 0202E7E0 0000a0e3
.loc_0202E7E4:
	cmp      r0, #0                   ; 0202E7E4 000050e3
	movne    r0, #1                   ; 0202E7E8 0100a013
	moveq    r0, #0                   ; 0202E7EC 0000a003
	b        .loc_0202E7F8            ; 0202E7F0 000000ea
.loc_0202E7F4:
	mov      r0, #0                   ; 0202E7F4 0000a0e3
.loc_0202E7F8:
	cmp      r0, #0                   ; 0202E7F8 000050e3
	bne      .loc_0202E804            ; 0202E7FC 0000001a
	bl       CacheMpu_020076A4        ; 0202E800 a763ffeb
.loc_0202E804:
	mov      r4, #1                   ; 0202E804 0140a0e3
.loc_0202E808:
	mov      r0, r6                   ; 0202E808 0600a0e1
	bl       Sub_0202E864             ; 0202E80C 140000eb
	ldr      r1, [pc, #0x48]          ; 0202E810 48109fe5
	mov      r0, r6                   ; 0202E814 0600a0e1
	bl       Strlen_02028E50          ; 0202E818 8ce9ffeb
	cmp      r0, #0                   ; 0202E81C 000050e3
	moveq    r0, #0                   ; 0202E820 0000a003
	streq    r0, [r5]                 ; 0202E824 00008505
	popeq    {r4, r5, r6, pc}         ; 0202E828 7080bd08
	add      r0, r0, #8               ; 0202E82C 080080e2
	str      r0, [r5]                 ; 0202E830 000085e5
	cmp      r4, #0                   ; 0202E834 000054e3
	beq      .loc_0202E84C            ; 0202E838 0300000a
	ldr      r0, [r5]                 ; 0202E83C 000095e5
	mov      r1, #0                   ; 0202E840 0010a0e3
	ldr      r0, [r0, #8]             ; 0202E844 080090e5
	strb     r1, [r0, #7]             ; 0202E848 0710c0e5
.loc_0202E84C:
	mov      r0, #1                   ; 0202E84C 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0202E850 7080bde8
	.word    0x4E465452          ; 0202E854
	.word    0x00000102          ; 0202E858
	.word    0x00000101          ; 0202E85C
	.word    0x46494E46          ; 0202E860


Sub_0202E864::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202E864, 0xDC bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0202E864 70402de9
	ldrh     r1, [r0, #0xc]           ; 0202E868 bc10d0e1
	ldrh     r3, [r0, #0xe]           ; 0202E86C be30d0e1
	mov      r2, #0                   ; 0202E870 0020a0e3
	add      r1, r0, r1               ; 0202E874 011080e0
	cmp      r3, #0                   ; 0202E878 000053e3
	pople    {r4, r5, r6, pc}         ; 0202E87C 7080bdd8
	ldr      r3, [pc, #0xa8]          ; 0202E880 a8309fe5
	ldr      ip, [pc, #0xa8]          ; 0202E884 a8c09fe5
	ldr      r4, [pc, #0xa8]          ; 0202E888 a8409fe5
	ldr      lr, [pc, #0xa8]          ; 0202E88C a8e09fe5
.loc_0202E890:
	ldr      r5, [r1]                 ; 0202E890 005091e5
	cmp      r5, r4                   ; 0202E894 040055e1
	bhi      .loc_0202E8A8            ; 0202E898 0200008a
	bhs      .loc_0202E904            ; 0202E89C 1800002a
	cmp      r5, lr                   ; 0202E8A0 0e0055e1
	b        .loc_0202E914            ; 0202E8A4 1a0000ea
.loc_0202E8A8:
	cmp      r5, ip                   ; 0202E8A8 0c0055e1
	bhi      .loc_0202E8B8            ; 0202E8AC 0100008a
	beq      .loc_0202E8F0            ; 0202E8B0 0e00000a
	b        .loc_0202E914            ; 0202E8B4 160000ea
.loc_0202E8B8:
	cmp      r5, r3                   ; 0202E8B8 030055e1
	bne      .loc_0202E914            ; 0202E8BC 1400001a
	ldr      r5, [r1, #0x10]          ; 0202E8C0 105091e5
	add      r5, r5, r0               ; 0202E8C4 005085e0
	str      r5, [r1, #0x10]          ; 0202E8C8 105081e5
	ldr      r5, [r1, #0x14]          ; 0202E8CC 145091e5
	cmp      r5, #0                   ; 0202E8D0 000055e3
	addne    r5, r5, r0               ; 0202E8D4 00508510
	strne    r5, [r1, #0x14]          ; 0202E8D8 14508115
	ldr      r5, [r1, #0x18]          ; 0202E8DC 185091e5
	cmp      r5, #0                   ; 0202E8E0 000055e3
	addne    r5, r5, r0               ; 0202E8E4 00508510
	strne    r5, [r1, #0x18]          ; 0202E8E8 18508115
	b        .loc_0202E914            ; 0202E8EC 080000ea
.loc_0202E8F0:
	ldr      r5, [r1, #0xc]           ; 0202E8F0 0c5091e5
	cmp      r5, #0                   ; 0202E8F4 000055e3
	addne    r5, r5, r0               ; 0202E8F8 00508510
	strne    r5, [r1, #0xc]           ; 0202E8FC 0c508115
	b        .loc_0202E914            ; 0202E900 030000ea
.loc_0202E904:
	ldr      r5, [r1, #0x10]          ; 0202E904 105091e5
	cmp      r5, #0                   ; 0202E908 000055e3
	addne    r5, r5, r0               ; 0202E90C 00508510
	strne    r5, [r1, #0x10]          ; 0202E910 10508115
.loc_0202E914:
	ldrh     r5, [r0, #0xe]           ; 0202E914 be50d0e1
	ldr      r6, [r1, #4]             ; 0202E918 046091e5
	add      r2, r2, #1               ; 0202E91C 012082e2
	cmp      r2, r5                   ; 0202E920 050052e1
	add      r1, r1, r6               ; 0202E924 061081e0
	blt      .loc_0202E890            ; 0202E928 d8ffffba
	pop      {r4, r5, r6, pc}         ; 0202E92C 7080bde8
	.word    0x46494E46          ; 0202E930
	.word    0x43574448          ; 0202E934
	.word    0x434D4150          ; 0202E938
	.word    0x43474C50          ; 0202E93C


Sub_0202E940::
; General logic (not yet identified)
; arm at 0x0202E940, 0x60 bytes
; calls: Sub_0202E940
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0202E940 70402de9
	ldrsb    r3, [r0, #4]             ; 0202E944 d430d0e1
	ldrb     r4, [r0, #5]             ; 0202E948 0540d0e5
	mov      r5, r1                   ; 0202E94C 0150a0e1
	cmp      r3, r5                   ; 0202E950 050053e1
	subge    r1, r3, r5               ; 0202E954 051043a0
	lsrge    r2, r4, r1               ; 0202E958 3421a0a1
	strbge   r1, [r0, #4]             ; 0202E95C 0410c0a5
	bge      .loc_0202E990            ; 0202E960 0a0000aa
	ldr      r2, [r0]                 ; 0202E964 002090e5
	sub      r6, r5, r3               ; 0202E968 036045e0
	add      r1, r2, #1               ; 0202E96C 011082e2
	str      r1, [r0]                 ; 0202E970 001080e5
	ldrb     r3, [r2]                 ; 0202E974 0030d2e5
	mov      r1, r6                   ; 0202E978 0610a0e1
	mov      r2, #8                   ; 0202E97C 0820a0e3
	strb     r3, [r0, #5]             ; 0202E980 0530c0e5
	strb     r2, [r0, #4]             ; 0202E984 0420c0e5
	bl       Sub_0202E940             ; 0202E988 ecffffeb
	orr      r2, r0, r4, lsl r6       ; 0202E98C 142680e1
.loc_0202E990:
	rsb      r0, r5, #8               ; 0202E990 080065e2
	mov      r1, #0xff                ; 0202E994 ff10a0e3
	and      r0, r2, r1, asr r0       ; 0202E998 510002e0
	pop      {r4, r5, r6, pc}         ; 0202E99C 7080bde8


Sub_0202E9A0::
; Leaf function (calls nothing)
; arm at 0x0202E9A0, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [r0]                 ; 0202E9A0 001090e5
	ldrh     r2, [r1], #2             ; 0202E9A4 b220d1e0
	str      r1, [r0]                 ; 0202E9A8 001080e5
	mov      r0, r2                   ; 0202E9AC 0200a0e1
	bx       lr                       ; 0202E9B0 1eff2fe1


Sub_0202E9B4::
; Leaf function (calls nothing)
; arm at 0x0202E9B4, 0x7C bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [r0]                 ; 0202E9B4 002090e5
	ldrb     r3, [r2]                 ; 0202E9B8 0030d2e5
	tst      r3, #0x80                ; 0202E9BC 800013e3
	addeq    r1, r2, #1               ; 0202E9C0 01108202
	streq    r1, [r0]                 ; 0202E9C4 00108005
	beq      .loc_0202EA28            ; 0202E9C8 1600000a
	and      r1, r3, #0xe0            ; 0202E9CC e01003e2
	cmp      r1, #0xc0                ; 0202E9D0 c00051e3
	ldrb     r1, [r2, #1]             ; 0202E9D4 0110d2e5
	bne      .loc_0202E9FC            ; 0202E9D8 0700001a
	lsl      r3, r3, #0x1b            ; 0202E9DC 833da0e1
	and      r1, r1, #0x3f            ; 0202E9E0 3f1001e2
	orr      r1, r1, r3, lsr #21      ; 0202E9E4 a31a81e1
	add      r2, r2, #2               ; 0202E9E8 022082e2
	lsl      r1, r1, #0x10            ; 0202E9EC 0118a0e1
	str      r2, [r0]                 ; 0202E9F0 002080e5
	lsr      r3, r1, #0x10            ; 0202E9F4 2138a0e1
	b        .loc_0202EA28            ; 0202E9F8 0a0000ea
.loc_0202E9FC:
	ldrb     ip, [r2, #2]             ; 0202E9FC 02c0d2e5
	lsl      r1, r1, #0x1a            ; 0202EA00 011da0e1
	lsl      r3, r3, #0x1b            ; 0202EA04 833da0e1
	lsr      r1, r1, #0x14            ; 0202EA08 211aa0e1
	and      ip, ip, #0x3f            ; 0202EA0C 3fc00ce2
	orr      r1, r1, r3, lsr #15      ; 0202EA10 a31781e1
	orr      r1, ip, r1               ; 0202EA14 01108ce1
	add      r2, r2, #3               ; 0202EA18 032082e2
	lsl      r1, r1, #0x10            ; 0202EA1C 0118a0e1
	str      r2, [r0]                 ; 0202EA20 002080e5
	lsr      r3, r1, #0x10            ; 0202EA24 2138a0e1
.loc_0202EA28:
	mov      r0, r3                   ; 0202EA28 0300a0e1
	bx       lr                       ; 0202EA2C 1eff2fe1


TextNextChar::
; Leaf function (calls nothing)
; arm at 0x0202EA30, 0x54 bytes
; called from 12 known site(s)
	.arm
	ldr      r1, [r0]                 ; 0202EA30 001090e5
	ldrb     r3, [r1]                 ; 0202EA34 0030d1e5
	cmp      r3, #0x81                ; 0202EA38 810053e3
	blo      .loc_0202EA48            ; 0202EA3C 0100003a
	cmp      r3, #0xa0                ; 0202EA40 a00053e3
	blo      .loc_0202EA50            ; 0202EA44 0100003a
.loc_0202EA48:
	cmp      r3, #0xe0                ; 0202EA48 e00053e3
	blo      .loc_0202EA70            ; 0202EA4C 0700003a
.loc_0202EA50:
	ldrb     r1, [r1, #1]             ; 0202EA50 0110d1e5
	ldr      r2, [r0]                 ; 0202EA54 002090e5
	orr      r1, r1, r3, lsl #8       ; 0202EA58 031481e1
	lsl      r1, r1, #0x10            ; 0202EA5C 0118a0e1
	add      r2, r2, #2               ; 0202EA60 022082e2
	str      r2, [r0]                 ; 0202EA64 002080e5
	lsr      r3, r1, #0x10            ; 0202EA68 2138a0e1
	b        .loc_0202EA7C            ; 0202EA6C 020000ea
.loc_0202EA70:
	ldr      r1, [r0]                 ; 0202EA70 001090e5
	add      r1, r1, #1               ; 0202EA74 011081e2
	str      r1, [r0]                 ; 0202EA78 001080e5
.loc_0202EA7C:
	mov      r0, r3                   ; 0202EA7C 0300a0e1
	bx       lr                       ; 0202EA80 1eff2fe1


Sub_0202EA84::
; Leaf function (calls nothing)
; arm at 0x0202EA84, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [r0]                 ; 0202EA84 001090e5
	ldrb     r2, [r1], #1             ; 0202EA88 0120d1e4
	str      r1, [r0]                 ; 0202EA8C 001080e5
	mov      r0, r2                   ; 0202EA90 0200a0e1
	bx       lr                       ; 0202EA94 1eff2fe1


Thunk_0202EA98::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202EA98, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 0202EA98 0000a0e3
	bx       lr                       ; 0202EA9C 1eff2fe1


Thunk_0202EAA0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202EAA0, 0x8 bytes
; called from 0 known site(s)
	.arm
	mvn      r0, #0                   ; 0202EAA0 0000e0e3
	bx       lr                       ; 0202EAA4 1eff2fe1


Thunk_0202EAA8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202EAA8, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 0202EAA8 0000a0e3
	bx       lr                       ; 0202EAAC 1eff2fe1


Thunk_0202EAB0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202EAB0, 0x8 bytes
; called from 0 known site(s)
	.arm
	mvn      r0, #0                   ; 0202EAB0 0000e0e3
	bx       lr                       ; 0202EAB4 1eff2fe1


Sub_0202EAB8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202EAB8, 0xE4 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0202EAB8 f0412de9
	ldr      r3, [r0]                 ; 0202EABC 003090e5
	mov      lr, #0                   ; 0202EAC0 00e0a0e3
	cmp      r3, #0                   ; 0202EAC4 000053e3
	beq      .loc_0202EB94            ; 0202EAC8 3100000a
	mov      r8, lr                   ; 0202EACC 0e80a0e1
	mov      r4, lr                   ; 0202EAD0 0e40a0e1
.loc_0202EAD4:
	ldr      r6, [r3]                 ; 0202EAD4 006093e5
	ldr      r5, [r2, #4]             ; 0202EAD8 045092e5
	ldr      ip, [r3, #0xc]           ; 0202EADC 0cc093e5
	cmp      r6, r5                   ; 0202EAE0 050056e1
	bne      .loc_0202EB30            ; 0202EAE4 1100001a
	ldr      r5, [r3, #4]             ; 0202EAE8 045093e5
	orr      lr, lr, #1               ; 0202EAEC 01e08ee3
	add      r5, r6, r5               ; 0202EAF0 055086e0
	str      r5, [r2, #4]             ; 0202EAF4 045082e5
	ldr      r6, [r3, #8]             ; 0202EAF8 086093e5
	ldr      r5, [r3, #0xc]           ; 0202EAFC 0c5093e5
	cmp      r6, #0                   ; 0202EB00 000056e3
	strne    r5, [r6, #0xc]           ; 0202EB04 0c508615
	streq    r5, [r0]                 ; 0202EB08 00508005
	cmp      r5, #0                   ; 0202EB0C 000055e3
	strne    r6, [r5, #8]             ; 0202EB10 08608515
	ldr      r5, [r1]                 ; 0202EB14 005091e5
	cmp      r5, #0                   ; 0202EB18 000055e3
	strne    r3, [r5, #8]             ; 0202EB1C 08308515
	ldr      r5, [r1]                 ; 0202EB20 005091e5
	str      r5, [r3, #0xc]           ; 0202EB24 0c5083e5
	str      r8, [r3, #8]             ; 0202EB28 088083e5
	str      r3, [r1]                 ; 0202EB2C 003081e5
.loc_0202EB30:
	ldr      r7, [r3]                 ; 0202EB30 007093e5
	ldr      r5, [r3, #4]             ; 0202EB34 045093e5
	ldr      r6, [r2]                 ; 0202EB38 006092e5
	add      r5, r7, r5               ; 0202EB3C 055087e0
	cmp      r6, r5                   ; 0202EB40 050056e1
	bne      .loc_0202EB88            ; 0202EB44 0f00001a
	str      r7, [r2]                 ; 0202EB48 007082e5
	ldr      r6, [r3, #8]             ; 0202EB4C 086093e5
	ldr      r5, [r3, #0xc]           ; 0202EB50 0c5093e5
	cmp      r6, #0                   ; 0202EB54 000056e3
	strne    r5, [r6, #0xc]           ; 0202EB58 0c508615
	streq    r5, [r0]                 ; 0202EB5C 00508005
	cmp      r5, #0                   ; 0202EB60 000055e3
	strne    r6, [r5, #8]             ; 0202EB64 08608515
	ldr      r5, [r1]                 ; 0202EB68 005091e5
	orr      lr, lr, #1               ; 0202EB6C 01e08ee3
	cmp      r5, #0                   ; 0202EB70 000055e3
	strne    r3, [r5, #8]             ; 0202EB74 08308515
	ldr      r5, [r1]                 ; 0202EB78 005091e5
	str      r5, [r3, #0xc]           ; 0202EB7C 0c5083e5
	str      r4, [r3, #8]             ; 0202EB80 084083e5
	str      r3, [r1]                 ; 0202EB84 003081e5
.loc_0202EB88:
	mov      r3, ip                   ; 0202EB88 0c30a0e1
	cmp      ip, #0                   ; 0202EB8C 00005ce3
	bne      .loc_0202EAD4            ; 0202EB90 cfffff1a
.loc_0202EB94:
	mov      r0, lr                   ; 0202EB94 0e00a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0202EB98 f081bde8


Thunk_0202EB9C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202EB9C, 0xC bytes
; called from 2 known site(s)
	.arm
	mov      r1, #0                   ; 0202EB9C 0010a0e3
	str      r1, [r0]                 ; 0202EBA0 001080e5
	bx       lr                       ; 0202EBA4 1eff2fe1


Memcpy_0202EBA8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202EBA8, 0x4C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0202EBA8 10402de9
	subs     lr, r1, #1               ; 0202EBAC 01e051e2
	mov      r2, #0                   ; 0202EBB0 0020a0e3
	beq      .loc_0202EBE0            ; 0202EBB4 0900000a
	mov      r4, r0                   ; 0202EBB8 0040a0e1
.loc_0202EBBC:
	add      r3, r2, #1               ; 0202EBBC 013082e2
	add      r2, r0, r2, lsl #4       ; 0202EBC0 022280e0
	add      ip, r0, r3, lsl #4       ; 0202EBC4 03c280e0
	str      ip, [r2, #0xc]           ; 0202EBC8 0cc082e5
	str      r4, [r2, #0x18]          ; 0202EBCC 184082e5
	mov      r2, r3                   ; 0202EBD0 0320a0e1
	cmp      r3, lr                   ; 0202EBD4 0e0053e1
	add      r4, r4, #0x10            ; 0202EBD8 104084e2
	blo      .loc_0202EBBC            ; 0202EBDC f6ffff3a
.loc_0202EBE0:
	mov      r2, #0                   ; 0202EBE0 0020a0e3
	str      r2, [r0, #8]             ; 0202EBE4 082080e5
	add      r1, r0, r1, lsl #4       ; 0202EBE8 011280e0
	str      r2, [r1, #-4]            ; 0202EBEC 042001e5
	pop      {r4, pc}                 ; 0202EBF0 1080bde8


Sub_0202EBF4::
; Leaf function (calls nothing)
; arm at 0x0202EBF4, 0x5C bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0202EBF4 08402de9
	ldr      lr, [r1]                 ; 0202EBF8 00e091e5
	cmp      lr, #0                   ; 0202EBFC 00005ee3
	ldrne    ip, [lr, #0xc]           ; 0202EC00 0cc09e15
	strne    ip, [r1]                 ; 0202EC04 00c08115
	cmp      lr, #0                   ; 0202EC08 00005ee3
	beq      .loc_0202EC48            ; 0202EC0C 0d00000a
	stm      lr, {r2, r3}             ; 0202EC10 0c008ee8
	mov      r1, #0                   ; 0202EC14 0010a0e3
	str      r1, [lr, #8]             ; 0202EC18 08108ee5
	str      r1, [lr, #0xc]           ; 0202EC1C 0c108ee5
	ldr      r1, [r0]                 ; 0202EC20 001090e5
	cmp      r1, #0                   ; 0202EC24 000051e3
	strne    lr, [r1, #8]             ; 0202EC28 08e08115
	ldr      r2, [r0]                 ; 0202EC2C 002090e5
	mov      r1, #0                   ; 0202EC30 0010a0e3
	str      r2, [lr, #0xc]           ; 0202EC34 0c208ee5
	str      r1, [lr, #8]             ; 0202EC38 08108ee5
	str      lr, [r0]                 ; 0202EC3C 00e080e5
	mov      r0, #1                   ; 0202EC40 0100a0e3
	pop      {r3, pc}                 ; 0202EC44 0880bde8
.loc_0202EC48:
	mov      r0, #0                   ; 0202EC48 0000a0e3
	pop      {r3, pc}                 ; 0202EC4C 0880bde8


Sub_0202EC50::
; General logic (not yet identified)
; arm at 0x0202EC50, 0x14 bytes
; calls: Sub_0202EC64
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0202EC50 08402de9
	mov      ip, #0                   ; 0202EC54 00c0a0e3
	str      ip, [sp]                 ; 0202EC58 00c08de5
	bl       Sub_0202EC64             ; 0202EC5C 000000eb
	pop      {r3, pc}                 ; 0202EC60 0880bde8


Sub_0202EC64::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202EC64, 0x140 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202EC64 f84f2de9
	ldr      r7, [r0]                 ; 0202EC68 007090e5
	ldr      sb, [sp, #0x28]          ; 0202EC6C 28909de5
	cmp      r7, #0                   ; 0202EC70 000057e3
	mov      r6, #0                   ; 0202EC74 0060a0e3
	beq      .loc_0202ECCC            ; 0202EC78 1300000a
	sub      ip, sb, #1               ; 0202EC7C 01c049e2
	mvn      r8, ip                   ; 0202EC80 0c80e0e1
	mov      fp, r6                   ; 0202EC84 06b0a0e1
.loc_0202EC88:
	cmp      sb, #1                   ; 0202EC88 010059e3
	ldrls    lr, [r7]                 ; 0202EC8C 00e09795
	movls    r5, fp                   ; 0202EC90 0b50a091
	movls    r4, r3                   ; 0202EC94 0340a091
	bls      .loc_0202ECB0            ; 0202EC98 0400009a
	ldr      r5, [r7]                 ; 0202EC9C 005097e5
	add      r4, r5, ip               ; 0202ECA0 0c4085e0
	and      lr, r8, r4               ; 0202ECA4 04e008e0
	sub      r5, lr, r5               ; 0202ECA8 05504ee0
	add      r4, r3, r5               ; 0202ECAC 054083e0
.loc_0202ECB0:
	ldr      sl, [r7, #4]             ; 0202ECB0 04a097e5
	cmp      sl, r4                   ; 0202ECB4 04005ae1
	movhs    r6, r7                   ; 0202ECB8 0760a021
	bhs      .loc_0202ECCC            ; 0202ECBC 0200002a
	ldr      r7, [r7, #0xc]           ; 0202ECC0 0c7097e5
	cmp      r7, #0                   ; 0202ECC4 000057e3
	bne      .loc_0202EC88            ; 0202ECC8 eeffff1a
.loc_0202ECCC:
	cmp      r6, #0                   ; 0202ECCC 000056e3
	beq      .loc_0202ED98            ; 0202ECD0 3000000a
	cmp      r5, #0                   ; 0202ECD4 000055e3
	beq      .loc_0202ED2C            ; 0202ECD8 1300000a
	ldr      r8, [r1]                 ; 0202ECDC 008091e5
	cmp      r8, #0                   ; 0202ECE0 000058e3
	ldrne    r3, [r8, #0xc]           ; 0202ECE4 0c309815
	strne    r3, [r1]                 ; 0202ECE8 00308115
	cmp      r8, #0                   ; 0202ECEC 000058e3
	beq      .loc_0202ED98            ; 0202ECF0 2800000a
	ldr      r7, [r6]                 ; 0202ECF4 007096e5
	mov      r3, #0                   ; 0202ECF8 0030a0e3
	str      r7, [r8]                 ; 0202ECFC 007088e5
	str      r5, [r8, #4]             ; 0202ED00 045088e5
	str      r3, [r8, #8]             ; 0202ED04 083088e5
	str      r3, [r8, #0xc]           ; 0202ED08 0c3088e5
	ldr      r3, [r0]                 ; 0202ED0C 003090e5
	cmp      r3, #0                   ; 0202ED10 000053e3
	strne    r8, [r3, #8]             ; 0202ED14 08808315
	ldr      r5, [r0]                 ; 0202ED18 005090e5
	mov      r3, #0                   ; 0202ED1C 0030a0e3
	str      r5, [r8, #0xc]           ; 0202ED20 0c5088e5
	str      r3, [r8, #8]             ; 0202ED24 083088e5
	str      r8, [r0]                 ; 0202ED28 008080e5
.loc_0202ED2C:
	ldr      r3, [r6, #4]             ; 0202ED2C 043096e5
	sub      r3, r3, r4               ; 0202ED30 043043e0
	str      r3, [r6, #4]             ; 0202ED34 043086e5
	ldr      r3, [r6]                 ; 0202ED38 003096e5
	add      r3, r3, r4               ; 0202ED3C 043083e0
	str      r3, [r6]                 ; 0202ED40 003086e5
	ldr      r3, [r6, #4]             ; 0202ED44 043096e5
	cmp      r3, #0                   ; 0202ED48 000053e3
	bne      .loc_0202ED8C            ; 0202ED4C 0e00001a
	ldr      r4, [r6, #8]             ; 0202ED50 084096e5
	ldr      r3, [r6, #0xc]           ; 0202ED54 0c3096e5
	cmp      r4, #0                   ; 0202ED58 000054e3
	strne    r3, [r4, #0xc]           ; 0202ED5C 0c308415
	streq    r3, [r0]                 ; 0202ED60 00308005
	cmp      r3, #0                   ; 0202ED64 000053e3
	strne    r4, [r3, #8]             ; 0202ED68 08408315
	ldr      r0, [r1]                 ; 0202ED6C 000091e5
	cmp      r0, #0                   ; 0202ED70 000050e3
	strne    r6, [r0, #8]             ; 0202ED74 08608015
	ldr      r3, [r1]                 ; 0202ED78 003091e5
	mov      r0, #0                   ; 0202ED7C 0000a0e3
	str      r3, [r6, #0xc]           ; 0202ED80 0c3086e5
	str      r0, [r6, #8]             ; 0202ED84 080086e5
	str      r6, [r1]                 ; 0202ED88 006081e5
.loc_0202ED8C:
	str      lr, [r2]                 ; 0202ED8C 00e082e5
	mov      r0, #1                   ; 0202ED90 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202ED94 f88fbde8
.loc_0202ED98:
	mov      r0, #0                   ; 0202ED98 0000a0e3
	str      r0, [r2]                 ; 0202ED9C 000082e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202EDA0 f88fbde8


Sub_0202EDA4::
; Contains a loop
; arm at 0x0202EDA4, 0x84 bytes
; calls: Sub_0202EAB8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202EDA4 f8402de9
	sub      sp, sp, #8               ; 0202EDA8 08d04de2
	mov      r7, r0                   ; 0202EDAC 0070a0e1
	ldr      r5, [r7]                 ; 0202EDB0 005097e5
	mov      r6, r1                   ; 0202EDB4 0160a0e1
	cmp      r5, #0                   ; 0202EDB8 000055e3
	addeq    sp, sp, #8               ; 0202EDBC 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0202EDC0 f880bd08
	add      r4, sp, #0               ; 0202EDC4 00408de2
.loc_0202EDC8:
	ldr      r1, [r5]                 ; 0202EDC8 001095e5
	mov      r0, r7                   ; 0202EDCC 0700a0e1
	str      r1, [sp]                 ; 0202EDD0 00108de5
	ldr      r3, [r5]                 ; 0202EDD4 003095e5
	ldr      r2, [r5, #4]             ; 0202EDD8 042095e5
	mov      r1, r6                   ; 0202EDDC 0610a0e1
	add      r3, r3, r2               ; 0202EDE0 023083e0
	mov      r2, r4                   ; 0202EDE4 0420a0e1
	str      r3, [sp, #4]             ; 0202EDE8 04308de5
	bl       Sub_0202EAB8             ; 0202EDEC 31ffffeb
	cmp      r0, #0                   ; 0202EDF0 000050e3
	ldreq    r5, [r5, #0xc]           ; 0202EDF4 0c509505
	beq      .loc_0202EE18            ; 0202EDF8 0600000a
	ldr      r0, [sp]                 ; 0202EDFC 00009de5
	str      r0, [r5]                 ; 0202EE00 000085e5
	ldr      r1, [sp, #4]             ; 0202EE04 04109de5
	ldr      r0, [sp]                 ; 0202EE08 00009de5
	sub      r0, r1, r0               ; 0202EE0C 000041e0
	str      r0, [r5, #4]             ; 0202EE10 040085e5
	ldr      r5, [r7]                 ; 0202EE14 005097e5
.loc_0202EE18:
	cmp      r5, #0                   ; 0202EE18 000055e3
	bne      .loc_0202EDC8            ; 0202EE1C e9ffff1a
	add      sp, sp, #8               ; 0202EE20 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0202EE24 f880bde8


Sub_0202EE28::
; General logic (not yet identified)
; arm at 0x0202EE28, 0x90 bytes
; calls: Sub_0202EAB8
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202EE28 38402de9
	sub      sp, sp, #8               ; 0202EE2C 08d04de2
	add      r3, r2, r3               ; 0202EE30 033082e0
	str      r2, [sp]                 ; 0202EE34 00208de5
	add      r2, sp, #0               ; 0202EE38 00208de2
	mov      r5, r1                   ; 0202EE3C 0150a0e1
	str      r3, [sp, #4]             ; 0202EE40 04308de5
	mov      r4, r0                   ; 0202EE44 0040a0e1
	bl       Sub_0202EAB8             ; 0202EE48 1affffeb
	ldr      r3, [r5]                 ; 0202EE4C 003095e5
	cmp      r3, #0                   ; 0202EE50 000053e3
	ldrne    r0, [r3, #0xc]           ; 0202EE54 0c009315
	strne    r0, [r5]                 ; 0202EE58 00008515
	cmp      r3, #0                   ; 0202EE5C 000053e3
	addeq    sp, sp, #8               ; 0202EE60 08d08d02
	mov      r0, #0                   ; 0202EE64 0000a0e3
	popeq    {r3, r4, r5, pc}         ; 0202EE68 3880bd08
	ldr      r1, [sp]                 ; 0202EE6C 00109de5
	str      r1, [r3]                 ; 0202EE70 001083e5
	ldr      r2, [sp, #4]             ; 0202EE74 04209de5
	ldr      r1, [sp]                 ; 0202EE78 00109de5
	sub      r1, r2, r1               ; 0202EE7C 011042e0
	str      r1, [r3, #4]             ; 0202EE80 041083e5
	str      r0, [r3, #8]             ; 0202EE84 080083e5
	str      r0, [r3, #0xc]           ; 0202EE88 0c0083e5
	ldr      r0, [r4]                 ; 0202EE8C 000094e5
	cmp      r0, #0                   ; 0202EE90 000050e3
	strne    r3, [r0, #8]             ; 0202EE94 08308015
	ldr      r1, [r4]                 ; 0202EE98 001094e5
	mov      r0, #0                   ; 0202EE9C 0000a0e3
	str      r1, [r3, #0xc]           ; 0202EEA0 0c1083e5
	str      r0, [r3, #8]             ; 0202EEA4 080083e5
	str      r3, [r4]                 ; 0202EEA8 003084e5
	mov      r0, #1                   ; 0202EEAC 0100a0e3
	add      sp, sp, #8               ; 0202EEB0 08d08de2
	pop      {r3, r4, r5, pc}         ; 0202EEB4 3880bde8


Thunk_0202EEB8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202EEB8, 0x8 bytes
; called from 1 known site(s)
	.arm
	lsl      r0, r0, #4               ; 0202EEB8 0002a0e1
	bx       lr                       ; 0202EEBC 1eff2fe1


Sub_0202EEC0::
; General logic (not yet identified)
; arm at 0x0202EEC0, 0x58 bytes
; calls: Sub_0202F01C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0202EEC0 08402de9
	ldr      ip, [pc, #0x38]          ; 0202EEC4 38c09fe5
	str      r0, [ip, #0xc]           ; 0202EEC8 0c008ce5
	str      r1, [ip, #0x10]          ; 0202EECC 10108ce5
	str      r2, [ip, #0x14]          ; 0202EED0 14208ce5
	str      r3, [ip, #0x18]          ; 0202EED4 18308ce5
	bl       Sub_0202F01C             ; 0202EED8 4f0000eb
	ldr      r0, [sp, #8]             ; 0202EEDC 08009de5
	cmp      r0, #0                   ; 0202EEE0 000050e3
	popeq    {r3, pc}                 ; 0202EEE4 0880bd08
	; func pointer
	ldr      r3, [pc, #0x18]          ; 0202EEE8 18309fe5
	; ptr 0x0214C178
	ldr      r1, [pc, #0x18]          ; 0202EEEC 18109fe5
	; func pointer
	ldr      r2, [pc, #0x18]          ; 0202EEF0 18209fe5
	; ptr 0x0214C17C
	ldr      r0, [pc, #0x18]          ; 0202EEF4 18009fe5
	str      r3, [r1]                 ; 0202EEF8 003081e5
	str      r2, [r0]                 ; 0202EEFC 002080e5
	pop      {r3, pc}                 ; 0202EF00 0880bde8
	.word    0x021641A8          ; 0202EF04
	; func pointer -> Sub_0202EF18
	.word    0x0202EF18          ; 0202EF08
	.word    0x0214C178          ; 0202EF0C
	; func pointer -> Sub_0202EFA8
	.word    0x0202EFA8          ; 0202EF10
	.word    0x0214C17C          ; 0202EF14


Sub_0202EF18::
; General logic (not yet identified)
; arm at 0x0202EF18, 0x90 bytes
; calls: Sub_0202EC50
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202EF18 38402de9
	cmp      r0, #0                   ; 0202EF1C 000050e3
	moveq    r5, #0x10                ; 0202EF20 1050a003
	addne    r0, r0, #0xf             ; 0202EF24 0f008012
	bicne    r5, r0, #0xf             ; 0202EF28 0f50c013
	ldr      r0, [pc, #0x64]          ; 0202EF2C 64009fe5
	mov      r4, r1                   ; 0202EF30 0140a0e1
	cmp      r5, r0                   ; 0202EF34 000055e1
	movhs    r0, #0                   ; 0202EF38 0000a023
	pophs    {r3, r4, r5, pc}         ; 0202EF3C 3880bd28
	cmp      r4, #0                   ; 0202EF40 000054e3
	add      r2, sp, #0               ; 0202EF44 00208de2
	beq      .loc_0202EF60            ; 0202EF48 0400000a
	ldr      r0, [pc, #0x48]          ; 0202EF4C 48009fe5
	ldr      r1, [pc, #0x48]          ; 0202EF50 48109fe5
	mov      r3, r5                   ; 0202EF54 0530a0e1
	bl       Sub_0202EC50             ; 0202EF58 3cffffeb
	b        .loc_0202EF70            ; 0202EF5C 030000ea
.loc_0202EF60:
	ldr      r0, [pc, #0x3c]          ; 0202EF60 3c009fe5
	ldr      r1, [pc, #0x34]          ; 0202EF64 34109fe5
	mov      r3, r5                   ; 0202EF68 0530a0e1
	bl       Sub_0202EC50             ; 0202EF6C 37ffffeb
.loc_0202EF70:
	cmp      r0, #0                   ; 0202EF70 000050e3
	moveq    r0, #0                   ; 0202EF74 0000a003
	popeq    {r3, r4, r5, pc}         ; 0202EF78 3880bd08
	ldr      r0, [sp]                 ; 0202EF7C 00009de5
	lsr      r1, r5, #4               ; 0202EF80 2512a0e1
	lsl      r0, r0, #0xd             ; 0202EF84 8006a0e1
	lsr      r0, r0, #0x10            ; 0202EF88 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 0202EF8C 010880e1
	orr      r0, r0, r4, lsl #31      ; 0202EF90 840f80e1
	pop      {r3, r4, r5, pc}         ; 0202EF94 3880bde8
	.word    0x0007FFF0          ; 0202EF98
	.word    0x021641AC          ; 0202EF9C
	.word    0x021641B0          ; 0202EFA0
	.word    0x021641A8          ; 0202EFA4


Sub_0202EFA8::
; General logic (not yet identified)
; arm at 0x0202EFA8, 0x74 bytes
; calls: Sub_0202EE28
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0202EFA8 08402de9
	ldr      r1, [pc, #0x58]          ; 0202EFAC 58109fe5
	lsl      r2, r0, #0x10            ; 0202EFB0 0028a0e1
	and      r1, r0, r1               ; 0202EFB4 011000e0
	lsr      r1, r1, #0x10            ; 0202EFB8 2118a0e1
	and      r0, r0, #0x80000000      ; 0202EFBC 020100e2
	lsr      r2, r2, #0xd             ; 0202EFC0 a226a0e1
	lsls     r3, r1, #4               ; 0202EFC4 0132b0e1
	lsr      r0, r0, #0x1f            ; 0202EFC8 a00fa0e1
	beq      .loc_0202F004            ; 0202EFCC 0c00000a
	cmp      r0, #0                   ; 0202EFD0 000050e3
	beq      .loc_0202EFE8            ; 0202EFD4 0300000a
	ldr      r0, [pc, #0x30]          ; 0202EFD8 30009fe5
	ldr      r1, [pc, #0x30]          ; 0202EFDC 30109fe5
	bl       Sub_0202EE28             ; 0202EFE0 90ffffeb
	b        .loc_0202EFF4            ; 0202EFE4 020000ea
.loc_0202EFE8:
	ldr      r0, [pc, #0x28]          ; 0202EFE8 28009fe5
	ldr      r1, [pc, #0x20]          ; 0202EFEC 20109fe5
	bl       Sub_0202EE28             ; 0202EFF0 8cffffeb
.loc_0202EFF4:
	cmp      r0, #0                   ; 0202EFF4 000050e3
	movne    r0, #0                   ; 0202EFF8 0000a013
	moveq    r0, #1                   ; 0202EFFC 0100a003
	pop      {r3, pc}                 ; 0202F000 0880bde8
.loc_0202F004:
	mov      r0, #2                   ; 0202F004 0200a0e3
	pop      {r3, pc}                 ; 0202F008 0880bde8
	.word    0x7FFF0000          ; 0202F00C
	.word    0x021641AC          ; 0202F010
	.word    0x021641B0          ; 0202F014
	.word    0x021641A8          ; 0202F018


Sub_0202F01C::
; Contains a loop
; arm at 0x0202F01C, 0x1FC bytes
; calls: Thunk_0202EB9C, Memcpy_0202EBA8, Sub_0202EBF4, Sub_0202EDA4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0202F01C 10402de9
	sub      sp, sp, #0x30            ; 0202F020 30d04de2
	; ptr 0x0211C100
	ldr      lr, [pc, #0x1d8]         ; 0202F024 d8e19fe5
	add      r4, sp, #0               ; 0202F028 00408de2
	ldm      lr!, {r0, r1, r2, r3}    ; 0202F02C 0f00bee8
	mov      ip, r4                   ; 0202F030 04c0a0e1
	stm      r4!, {r0, r1, r2, r3}    ; 0202F034 0f00a4e8
	ldm      lr!, {r0, r1, r2, r3}    ; 0202F038 0f00bee8
	stm      r4!, {r0, r1, r2, r3}    ; 0202F03C 0f00a4e8
	ldm      lr, {r0, r1, r2, r3}     ; 0202F040 0f009ee8
	stm      r4, {r0, r1, r2, r3}     ; 0202F044 0f0084e8
	ldr      r0, [pc, #0x1b8]         ; 0202F048 b8019fe5
	mov      r3, #0                   ; 0202F04C 0030a0e3
	ldr      r2, [r0, #0x10]          ; 0202F050 102090e5
	ldr      r1, [r0, #0xc]           ; 0202F054 0c1090e5
	add      r0, r2, r2, lsr #1       ; 0202F058 a20082e0
	lsr      r4, r2, #1               ; 0202F05C a240a0e1
	sub      r1, r1, r0               ; 0202F060 001041e0
.loc_0202F064:
	cmp      r3, #0                   ; 0202F064 000053e3
	cmpne    r3, #2                   ; 0202F068 02005313
	bne      .loc_0202F0A4            ; 0202F06C 0c00001a
	ldr      lr, [ip]                 ; 0202F070 00e09ce5
	cmp      lr, #0                   ; 0202F074 00005ee3
	cmpne    r2, #0                   ; 0202F078 00005213
	beq      .loc_0202F0A4            ; 0202F07C 0800000a
	ldr      r0, [ip, #8]             ; 0202F080 08009ce5
	cmp      lr, r2                   ; 0202F084 02005ee1
	movhi    lr, r2                   ; 0202F088 02e0a081
	add      r0, r0, lr               ; 0202F08C 0e0080e0
	str      r0, [ip, #8]             ; 0202F090 08008ce5
	ldr      r0, [ip]                 ; 0202F094 00009ce5
	sub      r2, r2, lr               ; 0202F098 0e2042e0
	sub      r0, r0, lr               ; 0202F09C 0e0040e0
	str      r0, [ip]                 ; 0202F0A0 00008ce5
.loc_0202F0A4:
	add      r3, r3, #1               ; 0202F0A4 013083e2
	cmp      r3, #4                   ; 0202F0A8 040053e3
	add      ip, ip, #0xc             ; 0202F0AC 0cc08ce2
	blo      .loc_0202F064            ; 0202F0B0 ebffff3a
	ldr      r0, [sp, #0xc]           ; 0202F0B4 0c009de5
	add      r2, sp, #0               ; 0202F0B8 00208de2
	sub      r0, r0, r4               ; 0202F0BC 040040e0
	str      r0, [sp, #0xc]           ; 0202F0C0 0c008de5
	mov      r3, #0                   ; 0202F0C4 0030a0e3
.loc_0202F0C8:
	ldr      ip, [r2]                 ; 0202F0C8 00c092e5
	cmp      ip, #0                   ; 0202F0CC 00005ce3
	cmpne    r1, #0                   ; 0202F0D0 00005113
	beq      .loc_0202F0FC            ; 0202F0D4 0800000a
	ldr      r0, [r2, #4]             ; 0202F0D8 040092e5
	cmp      ip, r1                   ; 0202F0DC 01005ce1
	movhi    ip, r1                   ; 0202F0E0 01c0a081
	add      r0, r0, ip               ; 0202F0E4 0c0080e0
	str      r0, [r2, #4]             ; 0202F0E8 040082e5
	ldr      r0, [r2]                 ; 0202F0EC 000092e5
	sub      r1, r1, ip               ; 0202F0F0 0c1041e0
	sub      r0, r0, ip               ; 0202F0F4 0c0040e0
	str      r0, [r2]                 ; 0202F0F8 000082e5
.loc_0202F0FC:
	add      r3, r3, #1               ; 0202F0FC 013083e2
	cmp      r3, #4                   ; 0202F100 040053e3
	add      r2, r2, #0xc             ; 0202F104 0c2082e2
	blo      .loc_0202F0C8            ; 0202F108 eeffff3a
	ldr      r0, [pc, #0xf8]          ; 0202F10C f8009fe5
	bl       Thunk_0202EB9C           ; 0202F110 a1feffeb
	ldr      r0, [pc, #0xf4]          ; 0202F114 f4009fe5
	bl       Thunk_0202EB9C           ; 0202F118 9ffeffeb
	ldr      r0, [pc, #0xe4]          ; 0202F11C e4009fe5
	ldr      r1, [r0, #0x18]          ; 0202F120 181090e5
	ldr      r0, [r0, #0x14]          ; 0202F124 140090e5
	lsr      r1, r1, #4               ; 0202F128 2112a0e1
	bl       Memcpy_0202EBA8          ; 0202F12C 9dfeffeb
	ldr      r3, [sp, #8]             ; 0202F130 08309de5
	ldr      r1, [pc, #0xcc]          ; 0202F134 cc109fe5
	cmp      r3, #0                   ; 0202F138 000053e3
	str      r0, [r1, #8]             ; 0202F13C 080081e5
	beq      .loc_0202F154            ; 0202F140 0300000a
	ldr      r0, [pc, #0xc4]          ; 0202F144 c4009fe5
	ldr      r1, [pc, #0xc4]          ; 0202F148 c4109fe5
	mov      r2, #0                   ; 0202F14C 0020a0e3
	bl       Sub_0202EBF4             ; 0202F150 a7feffeb
.loc_0202F154:
	ldr      r3, [sp, #4]             ; 0202F154 04309de5
	ldr      r2, [sp, #8]             ; 0202F158 08209de5
	cmp      r3, #0                   ; 0202F15C 000053e3
	beq      .loc_0202F170            ; 0202F160 0200000a
	ldr      r0, [pc, #0xa0]          ; 0202F164 a0009fe5
	ldr      r1, [pc, #0xa4]          ; 0202F168 a4109fe5
	bl       Sub_0202EBF4             ; 0202F16C a0feffeb
.loc_0202F170:
	ldr      r3, [sp, #0x20]          ; 0202F170 20309de5
	cmp      r3, #0                   ; 0202F174 000053e3
	beq      .loc_0202F18C            ; 0202F178 0300000a
	ldr      r0, [pc, #0x8c]          ; 0202F17C 8c009fe5
	ldr      r1, [pc, #0x8c]          ; 0202F180 8c109fe5
	mov      r2, #0x40000             ; 0202F184 0127a0e3
	bl       Sub_0202EBF4             ; 0202F188 99feffeb
.loc_0202F18C:
	ldr      r3, [sp, #0x1c]          ; 0202F18C 1c309de5
	ldr      r2, [sp, #0x20]          ; 0202F190 20209de5
	cmp      r3, #0                   ; 0202F194 000053e3
	beq      .loc_0202F1AC            ; 0202F198 0300000a
	ldr      r0, [pc, #0x68]          ; 0202F19C 68009fe5
	ldr      r1, [pc, #0x6c]          ; 0202F1A0 6c109fe5
	add      r2, r2, #0x40000         ; 0202F1A4 012782e2
	bl       Sub_0202EBF4             ; 0202F1A8 91feffeb
.loc_0202F1AC:
	ldr      r3, [sp, #0x28]          ; 0202F1AC 28309de5
	cmp      r3, #0                   ; 0202F1B0 000053e3
	beq      .loc_0202F1C8            ; 0202F1B4 0300000a
	ldr      r0, [pc, #0x4c]          ; 0202F1B8 4c009fe5
	ldr      r1, [pc, #0x50]          ; 0202F1BC 50109fe5
	mov      r2, #0x60000             ; 0202F1C0 0628a0e3
	bl       Sub_0202EBF4             ; 0202F1C4 8afeffeb
.loc_0202F1C8:
	ldr      r3, [sp, #0x10]          ; 0202F1C8 10309de5
	cmp      r3, #0                   ; 0202F1CC 000053e3
	beq      .loc_0202F1E4            ; 0202F1D0 0300000a
	ldr      r0, [pc, #0x30]          ; 0202F1D4 30009fe5
	ldr      r1, [pc, #0x34]          ; 0202F1D8 34109fe5
	add      r2, r4, #0x20000         ; 0202F1DC 022884e2
	bl       Sub_0202EBF4             ; 0202F1E0 83feffeb
.loc_0202F1E4:
	ldr      r0, [pc, #0x20]          ; 0202F1E4 20009fe5
	ldr      r1, [pc, #0x24]          ; 0202F1E8 24109fe5
	bl       Sub_0202EDA4             ; 0202F1EC ecfeffeb
	ldr      r0, [pc, #0x18]          ; 0202F1F0 18009fe5
	ldr      r1, [pc, #0x18]          ; 0202F1F4 18109fe5
	bl       Sub_0202EDA4             ; 0202F1F8 e9feffeb
	add      sp, sp, #0x30            ; 0202F1FC 30d08de2
	pop      {r4, pc}                 ; 0202F200 1080bde8
	.word    0x0211C100          ; 0202F204
	.word    0x021641A8          ; 0202F208
	.word    0x021641A8          ; 0202F20C
	.word    0x021641AC          ; 0202F210
	.word    0x021641B0          ; 0202F214


Thunk_0202F218::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202F218, 0x8 bytes
; called from 1 known site(s)
	.arm
	lsl      r0, r0, #4               ; 0202F218 0002a0e1
	bx       lr                       ; 0202F21C 1eff2fe1


Sub_0202F220::
; General logic (not yet identified)
; arm at 0x0202F220, 0x54 bytes
; calls: Sub_0202F384
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202F220 10402de9
	ldr      ip, [pc, #0x34]          ; 0202F224 34c09fe5
	mov      r4, r3                   ; 0202F228 0340a0e1
	str      r0, [ip, #8]             ; 0202F22C 08008ce5
	str      r1, [ip, #0xc]           ; 0202F230 0c108ce5
	str      r2, [ip, #0x10]          ; 0202F234 10208ce5
	bl       Sub_0202F384             ; 0202F238 510000eb
	cmp      r4, #0                   ; 0202F23C 000054e3
	popeq    {r4, pc}                 ; 0202F240 1080bd08
	; func pointer
	ldr      r3, [pc, #0x18]          ; 0202F244 18309fe5
	; ptr 0x0214C180
	ldr      r1, [pc, #0x18]          ; 0202F248 18109fe5
	; func pointer
	ldr      r2, [pc, #0x18]          ; 0202F24C 18209fe5
	; ptr 0x0214C184
	ldr      r0, [pc, #0x18]          ; 0202F250 18009fe5
	str      r3, [r1]                 ; 0202F254 003081e5
	str      r2, [r0]                 ; 0202F258 002080e5
	pop      {r4, pc}                 ; 0202F25C 1080bde8
	.word    0x021641C4          ; 0202F260
	; func pointer -> Sub_0202F274
	.word    0x0202F274          ; 0202F264
	.word    0x0214C180          ; 0202F268
	; func pointer -> Sub_0202F340
	.word    0x0202F340          ; 0202F26C
	.word    0x0214C184          ; 0202F270


Sub_0202F274::
; General logic (not yet identified)
; arm at 0x0202F274, 0xCC bytes
; calls: Sub_0202EC64, Sub_0202EE28
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0202F274 10402de9
	sub      sp, sp, #8               ; 0202F278 08d04de2
	cmp      r0, #0                   ; 0202F27C 000050e3
	moveq    r4, #8                   ; 0202F280 0840a003
	addne    r0, r0, #7               ; 0202F284 07008012
	bicne    r4, r0, #7               ; 0202F288 0740c013
	ldr      r0, [pc, #0xa0]          ; 0202F28C a0009fe5
	cmp      r4, r0                   ; 0202F290 000054e1
	addhs    sp, sp, #8               ; 0202F294 08d08d22
	movhs    r0, #0                   ; 0202F298 0000a023
	pophs    {r4, pc}                 ; 0202F29C 1080bd28
	cmp      r1, #0                   ; 0202F2A0 000051e3
	add      r2, sp, #4               ; 0202F2A4 04208de2
	beq      .loc_0202F2F0            ; 0202F2A8 1000000a
	mov      ip, #8                   ; 0202F2AC 08c0a0e3
	ldr      r0, [pc, #0x80]          ; 0202F2B0 80009fe5
	ldr      r1, [pc, #0x80]          ; 0202F2B4 80109fe5
	mov      r3, r4                   ; 0202F2B8 0430a0e1
	str      ip, [sp]                 ; 0202F2BC 00c08de5
	bl       Sub_0202EC64             ; 0202F2C0 67feffeb
	ldr      r2, [sp, #4]             ; 0202F2C4 04209de5
	add      r1, r2, r4               ; 0202F2C8 041082e0
	cmp      r1, #0x10000             ; 0202F2CC 010851e3
	bls      .loc_0202F308            ; 0202F2D0 0c00009a
	ldr      r0, [pc, #0x5c]          ; 0202F2D4 5c009fe5
	ldr      r1, [pc, #0x5c]          ; 0202F2D8 5c109fe5
	mov      r3, r4                   ; 0202F2DC 0430a0e1
	bl       Sub_0202EE28             ; 0202F2E0 d0feffeb
	add      sp, sp, #8               ; 0202F2E4 08d08de2
	mov      r0, #0                   ; 0202F2E8 0000a0e3
	pop      {r4, pc}                 ; 0202F2EC 1080bde8
.loc_0202F2F0:
	ldr      r0, [pc, #0x40]          ; 0202F2F0 40009fe5
	mov      ip, #0x10                ; 0202F2F4 10c0a0e3
	ldr      r1, [pc, #0x3c]          ; 0202F2F8 3c109fe5
	mov      r3, r4                   ; 0202F2FC 0430a0e1
	str      ip, [sp]                 ; 0202F300 00c08de5
	bl       Sub_0202EC64             ; 0202F304 56feffeb
.loc_0202F308:
	cmp      r0, #0                   ; 0202F308 000050e3
	addeq    sp, sp, #8               ; 0202F30C 08d08d02
	moveq    r0, #0                   ; 0202F310 0000a003
	popeq    {r4, pc}                 ; 0202F314 1080bd08
	ldr      r0, [sp, #4]             ; 0202F318 04009de5
	lsr      r1, r4, #3               ; 0202F31C a411a0e1
	lsl      r0, r0, #0xd             ; 0202F320 8006a0e1
	lsr      r0, r0, #0x10            ; 0202F324 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 0202F328 010880e1
	add      sp, sp, #8               ; 0202F32C 08d08de2
	pop      {r4, pc}                 ; 0202F330 1080bde8
	.word    0x0007FFF8          ; 0202F334
	.word    0x021641C4          ; 0202F338
	.word    0x021641C8          ; 0202F33C


Sub_0202F340::
; General logic (not yet identified)
; arm at 0x0202F340, 0x44 bytes
; calls: Sub_0202EE28
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0202F340 08402de9
	mov      r1, #0x10000             ; 0202F344 0118a0e3
	rsb      r1, r1, #0               ; 0202F348 001061e2
	and      r1, r0, r1               ; 0202F34C 011000e0
	lsl      r2, r0, #0x10            ; 0202F350 0028a0e1
	lsr      r3, r1, #0x10            ; 0202F354 2138a0e1
	ldr      r0, [pc, #0x1c]          ; 0202F358 1c009fe5
	ldr      r1, [pc, #0x1c]          ; 0202F35C 1c109fe5
	lsr      r2, r2, #0xd             ; 0202F360 a226a0e1
	lsl      r3, r3, #3               ; 0202F364 8331a0e1
	bl       Sub_0202EE28             ; 0202F368 aefeffeb
	cmp      r0, #0                   ; 0202F36C 000050e3
	moveq    r0, #1                   ; 0202F370 0100a003
	movne    r0, #0                   ; 0202F374 0000a013
	pop      {r3, pc}                 ; 0202F378 0880bde8
	.word    0x021641C4          ; 0202F37C
	.word    0x021641C8          ; 0202F380


Sub_0202F384::
; General logic (not yet identified)
; arm at 0x0202F384, 0x5C bytes
; calls: Memcpy_0202EBA8, Thunk_0202EB9C, Sub_0202EBF4, Sub_0202EDA4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0202F384 08402de9
	ldr      r0, [pc, #0x44]          ; 0202F388 44009fe5
	ldr      r1, [r0, #0x10]          ; 0202F38C 101090e5
	ldr      r0, [r0, #0xc]           ; 0202F390 0c0090e5
	lsr      r1, r1, #4               ; 0202F394 2112a0e1
	bl       Memcpy_0202EBA8          ; 0202F398 02feffeb
	ldr      r1, [pc, #0x30]          ; 0202F39C 30109fe5
	str      r0, [r1, #4]             ; 0202F3A0 040081e5
	ldr      r0, [pc, #0x2c]          ; 0202F3A4 2c009fe5
	bl       Thunk_0202EB9C           ; 0202F3A8 fbfdffeb
	ldr      r1, [pc, #0x20]          ; 0202F3AC 20109fe5
	ldr      r0, [pc, #0x20]          ; 0202F3B0 20009fe5
	ldr      r3, [r1, #8]             ; 0202F3B4 083091e5
	ldr      r1, [pc, #0x1c]          ; 0202F3B8 1c109fe5
	mov      r2, #0                   ; 0202F3BC 0020a0e3
	bl       Sub_0202EBF4             ; 0202F3C0 0bfeffeb
	ldr      r0, [pc, #0xc]           ; 0202F3C4 0c009fe5
	ldr      r1, [pc, #0xc]           ; 0202F3C8 0c109fe5
	bl       Sub_0202EDA4             ; 0202F3CC 74feffeb
	pop      {r3, pc}                 ; 0202F3D0 0880bde8
	.word    0x021641C4          ; 0202F3D4
	.word    0x021641C4          ; 0202F3D8
	.word    0x021641C8          ; 0202F3DC


Sub_0202F3E0::
; Contains a loop
; arm at 0x0202F3E0, 0xB0 bytes
; calls: DivmodU32
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202F3E0 f84f2de9
	ldr      r7, [sp, #0x28]          ; 0202F3E4 28709de5
	ldr      r6, [sp, #0x2c]          ; 0202F3E8 2c609de5
	movs     sb, r1                   ; 0202F3EC 0190b0e1
	mov      sl, r0                   ; 0202F3F0 00a0a0e1
	mov      fp, r2                   ; 0202F3F4 02b0a0e1
	mov      r8, r3                   ; 0202F3F8 0380a0e1
	moveq    r0, #0                   ; 0202F3FC 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202F400 f88fbd08
	cmp      sb, #1                   ; 0202F404 010059e3
	mov      r4, #0                   ; 0202F408 0040a0e3
	mov      r5, #1                   ; 0202F40C 0150a0e3
	bls      .loc_0202F424            ; 0202F410 0300009a
.loc_0202F414:
	lsl      r0, r5, #1               ; 0202F414 8500a0e1
	add      r5, r0, #1               ; 0202F418 015080e2
	cmp      r5, sb                   ; 0202F41C 090055e1
	blo      .loc_0202F414            ; 0202F420 fbffff3a
.loc_0202F424:
	ldr      r2, [r6]                 ; 0202F424 002096e5
	add      r4, r4, #1               ; 0202F428 014084e2
	add      r0, r2, #1               ; 0202F42C 010082e2
	str      r0, [r6]                 ; 0202F430 000086e5
	ldrb     r1, [r7]                 ; 0202F434 0010d7e5
	ldrb     r0, [fp, r2]             ; 0202F438 0200dbe7
	ldrb     r1, [sl, r1]             ; 0202F43C 0110dae7
	add      r0, r1, r0               ; 0202F440 000081e0
	strb     r0, [r7]                 ; 0202F444 0000c7e5
	ldr      r0, [r6]                 ; 0202F448 000096e5
	cmp      r0, r8                   ; 0202F44C 080050e1
	movhs    r0, #0                   ; 0202F450 0000a023
	strhs    r0, [r6]                 ; 0202F454 00008625
	ldrbhs   r0, [r7]                 ; 0202F458 0000d725
	addhs    r0, r0, r8               ; 0202F45C 08008020
	strbhs   r0, [r7]                 ; 0202F460 0000c725
	ldrb     r0, [r7]                 ; 0202F464 0000d7e5
	cmp      r4, #0xb                 ; 0202F468 0b0054e3
	and      r0, r5, r0               ; 0202F46C 000005e0
	bls      .loc_0202F480            ; 0202F470 0200009a
	mov      r1, sb                   ; 0202F474 0910a0e1
	bl       DivmodU32                ; 0202F478 3dd3ffeb
	mov      r0, r1                   ; 0202F47C 0100a0e1
.loc_0202F480:
	cmp      r0, sb                   ; 0202F480 090050e1
	bhi      .loc_0202F424            ; 0202F484 e6ffff8a
	and      r0, r0, #0xff            ; 0202F488 ff0000e2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202F48C f88fbde8


Memcpy_0202F490::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202F490, 0x4C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0202F490 08402de9
	mov      lr, #1                   ; 0202F494 01e0a0e3
	mov      ip, #3                   ; 0202F498 03c0a0e3
	mov      r3, #5                   ; 0202F49C 0530a0e3
	mov      r2, #7                   ; 0202F4A0 0720a0e3
	mov      r1, #0xb                 ; 0202F4A4 0b10a0e3
	strb     r2, [r0, #0x103]         ; 0202F4A8 0321c0e5
	strb     r1, [r0, #0x104]         ; 0202F4AC 0411c0e5
	strb     lr, [r0, #0x100]         ; 0202F4B0 00e1c0e5
	strb     ip, [r0, #0x101]         ; 0202F4B4 01c1c0e5
	strb     r3, [r0, #0x102]         ; 0202F4B8 0231c0e5
	mov      r1, #0                   ; 0202F4BC 0010a0e3
	mov      r2, #0xff                ; 0202F4C0 ff20a0e3
.loc_0202F4C4:
	strb     r2, [r0, r1]             ; 0202F4C4 0120c0e7
	add      r1, r1, #1               ; 0202F4C8 011081e2
	cmp      r1, #0x100               ; 0202F4CC 010c51e3
	sub      r2, r2, #1               ; 0202F4D0 012042e2
	blt      .loc_0202F4C4            ; 0202F4D4 faffffba
	pop      {r3, pc}                 ; 0202F4D8 0880bde8


Sub_0202F4DC::
; Contains a loop
; arm at 0x0202F4DC, 0xBC bytes
; calls: Memcpy_0202F490, Sub_0202F3E0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0202F4DC f8432de9
	sub      sp, sp, #0x10            ; 0202F4E0 10d04de2
	mov      r7, r2                   ; 0202F4E4 0270a0e1
	mov      sb, r0                   ; 0202F4E8 0090a0e1
	mov      r8, r1                   ; 0202F4EC 0180a0e1
	cmp      r7, #1                   ; 0202F4F0 010057e3
	bhs      .loc_0202F504            ; 0202F4F4 0200002a
	bl       Memcpy_0202F490          ; 0202F4F8 e4ffffeb
	add      sp, sp, #0x10            ; 0202F4FC 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0202F500 f883bde8
.loc_0202F504:
	mov      r0, #0                   ; 0202F504 0000a0e3
.loc_0202F508:
	strb     r0, [sb, r0]             ; 0202F508 0000c9e7
	add      r0, r0, #1               ; 0202F50C 010080e2
	cmp      r0, #0x100               ; 0202F510 010c50e3
	blt      .loc_0202F508            ; 0202F514 fbffffba
	mov      r0, #0                   ; 0202F518 0000a0e3
	str      r0, [sp, #0xc]           ; 0202F51C 0c008de5
	strb     r0, [sp, #8]             ; 0202F520 0800cde5
	mov      r6, #0xff                ; 0202F524 ff60a0e3
	add      r5, sp, #8               ; 0202F528 08508de2
	add      r4, sp, #0xc             ; 0202F52C 0c408de2
.loc_0202F530:
	str      r5, [sp]                 ; 0202F530 00508de5
	mov      r0, sb                   ; 0202F534 0900a0e1
	mov      r1, r6                   ; 0202F538 0610a0e1
	mov      r2, r8                   ; 0202F53C 0820a0e1
	mov      r3, r7                   ; 0202F540 0730a0e1
	str      r4, [sp, #4]             ; 0202F544 04408de5
	bl       Sub_0202F3E0             ; 0202F548 a4ffffeb
	ldrb     r2, [sb, r6]             ; 0202F54C 0620d9e7
	ldrb     r1, [sb, r0]             ; 0202F550 0010d9e7
	strb     r1, [sb, r6]             ; 0202F554 0610c9e7
	strb     r2, [sb, r0]             ; 0202F558 0020c9e7
	subs     r6, r6, #1               ; 0202F55C 016056e2
	bpl      .loc_0202F530            ; 0202F560 f2ffff5a
	ldrb     r3, [sb, #1]             ; 0202F564 0130d9e5
	ldrb     r2, [sb, #3]             ; 0202F568 0320d9e5
	ldrb     r1, [sb, #5]             ; 0202F56C 0510d9e5
	ldrb     r0, [sb, #7]             ; 0202F570 0700d9e5
	strb     r3, [sb, #0x100]         ; 0202F574 0031c9e5
	strb     r2, [sb, #0x101]         ; 0202F578 0121c9e5
	strb     r1, [sb, #0x102]         ; 0202F57C 0211c9e5
	strb     r0, [sb, #0x103]         ; 0202F580 0301c9e5
	ldrb     r0, [sp, #8]             ; 0202F584 0800dde5
	ldrb     r0, [sb, r0]             ; 0202F588 0000d9e7
	strb     r0, [sb, #0x104]         ; 0202F58C 0401c9e5
	add      sp, sp, #0x10            ; 0202F590 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0202F594 f883bde8


Sub_0202F598::
; Leaf function (calls nothing)
; arm at 0x0202F598, 0xCC bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202F598 10402de9
	ldrb     ip, [r0, #0x100]         ; 0202F59C 00c1d0e5
	ldrb     r4, [r0, #0x101]         ; 0202F5A0 0141d0e5
	ldrb     r3, [r0, #0x104]         ; 0202F5A4 0431d0e5
	add      r2, ip, #1               ; 0202F5A8 01208ce2
	strb     r2, [r0, #0x100]         ; 0202F5AC 0021c0e5
	ldrb     r2, [r0, ip]             ; 0202F5B0 0c20d0e7
	add      r2, r4, r2               ; 0202F5B4 022084e0
	strb     r2, [r0, #0x101]         ; 0202F5B8 0121c0e5
	and      r2, r2, #0xff            ; 0202F5BC ff2002e2
	ldrb     r4, [r0, r3]             ; 0202F5C0 0340d0e7
	ldrb     r2, [r0, r2]             ; 0202F5C4 0220d0e7
	strb     r2, [r0, r3]             ; 0202F5C8 0320c0e7
	ldrb     r3, [r0, #0x103]         ; 0202F5CC 0331d0e5
	ldrb     r2, [r0, #0x101]         ; 0202F5D0 0121d0e5
	ldrb     r3, [r0, r3]             ; 0202F5D4 0330d0e7
	strb     r3, [r0, r2]             ; 0202F5D8 0230c0e7
	ldrb     r3, [r0, #0x100]         ; 0202F5DC 0031d0e5
	ldrb     r2, [r0, #0x103]         ; 0202F5E0 0321d0e5
	ldrb     r3, [r0, r3]             ; 0202F5E4 0330d0e7
	strb     r3, [r0, r2]             ; 0202F5E8 0230c0e7
	ldrb     r2, [r0, #0x100]         ; 0202F5EC 0021d0e5
	strb     r4, [r0, r2]             ; 0202F5F0 0240c0e7
	ldrb     ip, [r0, #0x102]         ; 0202F5F4 02c1d0e5
	ldrb     r4, [r0, r4]             ; 0202F5F8 0440d0e7
	ldrb     r3, [r0, #0x103]         ; 0202F5FC 0331d0e5
	ldrb     r2, [r0, #0x104]         ; 0202F600 0421d0e5
	add      r4, ip, r4               ; 0202F604 04408ce0
	strb     r4, [r0, #0x102]         ; 0202F608 0241c0e5
	ldrb     ip, [r0, #0x101]         ; 0202F60C 01c1d0e5
	ldrb     lr, [r0, #0x100]         ; 0202F610 00e1d0e5
	and      r4, r4, #0xff            ; 0202F614 ff4004e2
	ldrb     r3, [r0, r3]             ; 0202F618 0330d0e7
	ldrb     r2, [r0, r2]             ; 0202F61C 0220d0e7
	ldrb     ip, [r0, ip]             ; 0202F620 0cc0d0e7
	ldrb     r4, [r0, r4]             ; 0202F624 0440d0e7
	add      r2, r3, r2               ; 0202F628 022083e0
	ldrb     r3, [r0, lr]             ; 0202F62C 0e30d0e7
	add      r2, ip, r2               ; 0202F630 02208ce0
	and      r2, r2, #0xff            ; 0202F634 ff2002e2
	add      r3, r4, r3               ; 0202F638 033084e0
	ldrb     r2, [r0, r2]             ; 0202F63C 0220d0e7
	and      r3, r3, #0xff            ; 0202F640 ff3003e2
	ldrb     r3, [r0, r3]             ; 0202F644 0330d0e7
	ldrb     r2, [r0, r2]             ; 0202F648 0220d0e7
	eor      r3, r1, r3               ; 0202F64C 033021e0
	eor      r2, r3, r2               ; 0202F650 022023e0
	strb     r2, [r0, #0x103]         ; 0202F654 0321c0e5
	strb     r1, [r0, #0x104]         ; 0202F658 0411c0e5
	and      r0, r2, #0xff            ; 0202F65C ff0002e2
	pop      {r4, pc}                 ; 0202F660 1080bde8


Sub_0202F664::
; Contains a loop
; arm at 0x0202F664, 0x3C bytes
; calls: Sub_0202F598
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202F664 f8402de9
	mov      r5, r2                   ; 0202F668 0250a0e1
	mov      r7, r0                   ; 0202F66C 0070a0e1
	mov      r6, r1                   ; 0202F670 0160a0e1
	mov      r4, #0                   ; 0202F674 0040a0e3
	cmp      r5, #0                   ; 0202F678 000055e3
	pople    {r3, r4, r5, r6, r7, pc} ; 0202F67C f880bdd8
.loc_0202F680:
	ldrb     r1, [r6, r4]             ; 0202F680 0410d6e7
	mov      r0, r7                   ; 0202F684 0700a0e1
	bl       Sub_0202F598             ; 0202F688 c2ffffeb
	strb     r0, [r6, r4]             ; 0202F68C 0400c6e7
	add      r4, r4, #1               ; 0202F690 014084e2
	cmp      r4, r5                   ; 0202F694 050054e1
	blt      .loc_0202F680            ; 0202F698 f8ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0202F69C f880bde8


Sub_0202F6A0::
; Leaf function (calls nothing)
; arm at 0x0202F6A0, 0x34 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [r0, #4]             ; 0202F6A0 042090e5
	cmp      r2, #0                   ; 0202F6A4 000052e3
	strne    r1, [r2, #0x24]          ; 0202F6A8 24108215
	str      r1, [r0, #4]             ; 0202F6AC 041080e5
	mov      r2, #0                   ; 0202F6B0 0020a0e3
	str      r2, [r1, #0x24]          ; 0202F6B4 242081e5
	ldr      r2, [r0]                 ; 0202F6B8 002090e5
	cmp      r2, #0                   ; 0202F6BC 000052e3
	streq    r1, [r0]                 ; 0202F6C0 00108005
	ldr      r1, [r0, #8]             ; 0202F6C4 081090e5
	add      r1, r1, #1               ; 0202F6C8 011081e2
	str      r1, [r0, #8]             ; 0202F6CC 081080e5
	bx       lr                       ; 0202F6D0 1eff2fe1


Sub_0202F6D4::
; Leaf function (calls nothing)
; arm at 0x0202F6D4, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0]                 ; 0202F6D4 002090e5
	str      r2, [r1, #0x24]          ; 0202F6D8 242081e5
	ldr      r2, [r0, #4]             ; 0202F6DC 042090e5
	str      r1, [r0]                 ; 0202F6E0 001080e5
	cmp      r2, #0                   ; 0202F6E4 000052e3
	streq    r1, [r0, #4]             ; 0202F6E8 04108005
	ldr      r1, [r0, #8]             ; 0202F6EC 081090e5
	add      r1, r1, #1               ; 0202F6F0 011081e2
	str      r1, [r0, #8]             ; 0202F6F4 081080e5
	bx       lr                       ; 0202F6F8 1eff2fe1


Sub_0202F6FC::
; Leaf function (calls nothing)
; arm at 0x0202F6FC, 0x34 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [r0]                 ; 0202F6FC 002090e5
	cmp      r2, #0                   ; 0202F700 000052e3
	beq      .loc_0202F728            ; 0202F704 0700000a
	ldr      r1, [r2, #0x24]          ; 0202F708 241092e5
	str      r1, [r0]                 ; 0202F70C 001080e5
	cmp      r1, #0                   ; 0202F710 000051e3
	moveq    r1, #0                   ; 0202F714 0010a003
	streq    r1, [r0, #4]             ; 0202F718 04108005
	ldr      r1, [r0, #8]             ; 0202F71C 081090e5
	sub      r1, r1, #1               ; 0202F720 011041e2
	str      r1, [r0, #8]             ; 0202F724 081080e5
.loc_0202F728:
	mov      r0, r2                   ; 0202F728 0200a0e1
	bx       lr                       ; 0202F72C 1eff2fe1


Memcpy_0202F730::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202F730, 0x6C bytes, class: memcpy
; called from 3 known site(s)
	.arm
	ldr      r2, [r0]                 ; 0202F730 002090e5
	mov      r3, #0                   ; 0202F734 0030a0e3
	cmp      r2, #0                   ; 0202F738 000052e3
	beq      .loc_0202F794            ; 0202F73C 1400000a
.loc_0202F740:
	cmp      r2, r1                   ; 0202F740 010052e1
	bne      .loc_0202F784            ; 0202F744 0e00001a
	cmp      r3, #0                   ; 0202F748 000053e3
	ldrne    r1, [r2, #0x24]          ; 0202F74C 24109215
	strne    r1, [r3, #0x24]          ; 0202F750 24108315
	ldr      r1, [r0]                 ; 0202F754 001090e5
	cmp      r1, r2                   ; 0202F758 020051e1
	ldreq    r1, [r2, #0x24]          ; 0202F75C 24109205
	streq    r1, [r0]                 ; 0202F760 00108005
	ldr      r1, [r0, #4]             ; 0202F764 041090e5
	cmp      r1, r2                   ; 0202F768 020051e1
	ldr      r1, [r0, #8]             ; 0202F76C 081090e5
	streq    r3, [r0, #4]             ; 0202F770 04308005
	sub      r1, r1, #1               ; 0202F774 011041e2
	str      r1, [r0, #8]             ; 0202F778 081080e5
	mov      r0, #1                   ; 0202F77C 0100a0e3
	bx       lr                       ; 0202F780 1eff2fe1
.loc_0202F784:
	mov      r3, r2                   ; 0202F784 0230a0e1
	ldr      r2, [r2, #0x24]          ; 0202F788 242092e5
	cmp      r2, #0                   ; 0202F78C 000052e3
	bne      .loc_0202F740            ; 0202F790 eaffff1a
.loc_0202F794:
	mov      r0, #0                   ; 0202F794 0000a0e3
	bx       lr                       ; 0202F798 1eff2fe1


Sub_0202F79C::
; Leaf function (calls nothing)
; arm at 0x0202F79C, 0x14 bytes
; called from 3 known site(s)
	.arm
	mov      r1, #0                   ; 0202F79C 0010a0e3
	str      r1, [r0, #4]             ; 0202F7A0 041080e5
	str      r1, [r0]                 ; 0202F7A4 001080e5
	str      r1, [r0, #8]             ; 0202F7A8 081080e5
	bx       lr                       ; 0202F7AC 1eff2fe1


Gamespy_0202F7B0::
; References strings: "\basic\\info\" | "\status\"
; Contains a loop
; arm at 0x0202F7B0, 0x2A0 bytes, class: timer
; calls: Timer_020358B4, Sub_02035434, Sub_0202F6A0
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0202F7B0 f8472de9
	sub      sp, sp, #0x114           ; 0202F7B4 45df4de2
	mov      r2, #2                   ; 0202F7B8 0220a0e3
	mov      r8, #0                   ; 0202F7BC 0080a0e3
	mov      r5, r1                   ; 0202F7C0 0150a0e1
	strb     r2, [sp, #0xd]           ; 0202F7C4 0d20cde5
	mov      r6, r0                   ; 0202F7C8 0060a0e1
	mov      r7, r8                   ; 0202F7CC 0870a0e1
	add      sb, sp, #0x14            ; 0202F7D0 14908de2
	mov      r4, r8                   ; 0202F7D4 0840a0e1
	bl       Timer_020358B4           ; 0202F7D8 351800eb
	ldrb     r1, [r5, #0x14]          ; 0202F7DC 1410d5e5
	str      r0, [r5, #0x1c]          ; 0202F7E0 1c0085e5
	tst      r1, #0x20                ; 0202F7E4 200011e3
	bne      .loc_0202FA24            ; 0202F7E8 8d00001a
	ldr      r0, [r6]                 ; 0202F7EC 000096e5
	cmp      r0, #1                   ; 0202F7F0 010050e3
	bne      .loc_0202F968            ; 0202F7F4 5b00001a
	tst      r1, #0x80                ; 0202F7F8 800011e3
	beq      .loc_0202F844            ; 0202F7FC 1000000a
	mov      r2, #0xfe                ; 0202F800 fe20a0e3
	mov      r1, #0xfd                ; 0202F804 fd10a0e3
	mov      r0, #9                   ; 0202F808 0900a0e3
	strb     r2, [sp, #0x14]          ; 0202F80C 1420cde5
	strb     r1, [sp, #0x15]          ; 0202F810 1510cde5
	strb     r0, [sp, #0x16]          ; 0202F814 1600cde5
	ldrb     r1, [r5, #0x1c]          ; 0202F818 1c10d5e5
	ldrb     r0, [r5, #0x1d]          ; 0202F81C 1d00d5e5
	add      r3, sp, #0x17            ; 0202F820 17308de2
	mov      r2, #7                   ; 0202F824 0720a0e3
	strb     r1, [r3]                 ; 0202F828 0010c3e5
	strb     r0, [r3, #1]             ; 0202F82C 0100c3e5
	ldrb     r1, [r5, #0x1e]          ; 0202F830 1e10d5e5
	ldrb     r0, [r5, #0x1f]          ; 0202F834 1f00d5e5
	strb     r1, [r3, #2]             ; 0202F838 0210c3e5
	strb     r0, [r3, #3]             ; 0202F83C 0300c3e5
	b        .loc_0202F9C8            ; 0202F840 600000ea
.loc_0202F844:
	ldr      sl, [r5, #0x20]          ; 0202F844 20a095e5
	mov      r1, #0xfe                ; 0202F848 fe10a0e3
	mov      r0, #0xfd                ; 0202F84C fd00a0e3
	strb     r1, [sp, #0x14]          ; 0202F850 1410cde5
	strb     r0, [sp, #0x15]          ; 0202F854 1500cde5
	strb     r4, [sp, #0x16]          ; 0202F858 1640cde5
	lsr      r2, sl, #0x18            ; 0202F85C 2a2ca0e1
	lsr      r1, sl, #8               ; 0202F860 2a14a0e1
	lsl      r3, sl, #8               ; 0202F864 0a34a0e1
	lsl      ip, sl, #0x18            ; 0202F868 0acca0e1
	ldrb     sl, [r5, #0x1c]          ; 0202F86C 1ca0d5e5
	ldrb     lr, [r5, #0x1d]          ; 0202F870 1de0d5e5
	add      r0, sp, #0x17            ; 0202F874 17008de2
	and      r2, r2, #0xff            ; 0202F878 ff2002e2
	and      r1, r1, #0xff00          ; 0202F87C ff1c01e2
	strb     sl, [r0]                 ; 0202F880 00a0c0e5
	strb     lr, [r0, #1]             ; 0202F884 01e0c0e5
	orr      sl, r2, r1               ; 0202F888 01a082e1
	and      r3, r3, #0xff0000        ; 0202F88C ff3803e2
	ldrb     r2, [r5, #0x1e]          ; 0202F890 1e20d5e5
	ldrb     r1, [r5, #0x1f]          ; 0202F894 1f10d5e5
	and      ip, ip, #0xff000000      ; 0202F898 ffc40ce2
	orr      r3, r3, sl               ; 0202F89C 0a3083e1
	orrs     r3, ip, r3               ; 0202F8A0 03309ce1
	str      r3, [sp, #8]             ; 0202F8A4 08308de5
	strb     r2, [r0, #2]             ; 0202F8A8 0220c0e5
	strb     r1, [r0, #3]             ; 0202F8AC 0310c0e5
	add      r0, r4, #7               ; 0202F8B0 070084e2
	beq      .loc_0202F8E4            ; 0202F8B4 0a00000a
	add      r4, sp, #8               ; 0202F8B8 08408de2
	ldrb     r3, [r4]                 ; 0202F8BC 0030d4e5
	ldrb     r1, [r4, #1]             ; 0202F8C0 0110d4e5
	ldrb     r2, [r4, #2]             ; 0202F8C4 0220d4e5
	strb     r3, [sb, r0]             ; 0202F8C8 0030c9e7
	add      r3, sb, r0               ; 0202F8CC 003089e0
	strb     r1, [r3, #1]             ; 0202F8D0 0110c3e5
	ldrb     r1, [r4, #3]             ; 0202F8D4 0310d4e5
	strb     r2, [r3, #2]             ; 0202F8D8 0220c3e5
	add      r0, r0, #4               ; 0202F8DC 040080e2
	strb     r1, [r3, #3]             ; 0202F8E0 0310c3e5
.loc_0202F8E4:
	ldrb     r1, [r5, #0x14]          ; 0202F8E4 1410d5e5
	tst      r1, #4                   ; 0202F8E8 040011e3
	beq      .loc_0202F93C            ; 0202F8EC 1200000a
	ldr      r1, [r6, #0x40]          ; 0202F8F0 401096e5
	mov      r2, #0                   ; 0202F8F4 0020a0e3
	strb     r1, [sb, r0]             ; 0202F8F8 0010c9e7
	cmp      r1, #0                   ; 0202F8FC 000051e3
	add      r0, r0, #1               ; 0202F900 010080e2
	ble      .loc_0202F928            ; 0202F904 070000da
.loc_0202F908:
	add      r1, r6, r2               ; 0202F908 021086e0
	ldrb     r1, [r1, #0x2c]          ; 0202F90C 2c10d1e5
	add      r2, r2, #1               ; 0202F910 012082e2
	strb     r1, [sb, r0]             ; 0202F914 0010c9e7
	ldr      r1, [r6, #0x40]          ; 0202F918 401096e5
	add      r0, r0, #1               ; 0202F91C 010080e2
	cmp      r2, r1                   ; 0202F920 010052e1
	blt      .loc_0202F908            ; 0202F924 f7ffffba
.loc_0202F928:
	strb     r8, [sb, r0]             ; 0202F928 0080c9e7
	add      r1, r0, #1               ; 0202F92C 011080e2
	strb     r8, [sb, r1]             ; 0202F930 0180c9e7
	add      r2, r0, #2               ; 0202F934 022080e2
	b        .loc_0202F9C8            ; 0202F938 220000ea
.loc_0202F93C:
	mov      r2, #0xff                ; 0202F93C ff20a0e3
	strb     r2, [sb, r0]             ; 0202F940 0020c9e7
	add      r1, r0, #1               ; 0202F944 011080e2
	strb     r2, [sb, r1]             ; 0202F948 0120c9e7
	add      r1, r0, #2               ; 0202F94C 021080e2
	strb     r2, [sb, r1]             ; 0202F950 0120c9e7
	add      r1, r0, #3               ; 0202F954 031080e2
	mov      r2, #1                   ; 0202F958 0120a0e3
	strb     r2, [sb, r1]             ; 0202F95C 0120c9e7
	add      r2, r0, #4               ; 0202F960 042080e2
	b        .loc_0202F9C8            ; 0202F964 170000ea
.loc_0202F968:
	tst      r1, #4                   ; 0202F968 040011e3
	add      r4, sp, #0x14            ; 0202F96C 14408de2
	beq      .loc_0202F9A4            ; 0202F970 0b00000a
	; string "\basic\\info\"
	ldr      r3, [pc, #0xcc]          ; 0202F974 cc309fe5
	mov      r2, #6                   ; 0202F978 0620a0e3
.loc_0202F97C:
	ldrb     r0, [r3, #1]             ; 0202F97C 0100d3e5
	ldrb     r1, [r3], #2             ; 0202F980 0210d3e4
	subs     r2, r2, #1               ; 0202F984 012052e2
	strb     r0, [r4, #1]             ; 0202F988 0100c4e5
	strb     r1, [r4], #2             ; 0202F98C 0210c4e4
	bne      .loc_0202F97C            ; 0202F990 f9ffff1a
	ldrb     r0, [r3]                 ; 0202F994 0000d3e5
	mov      r2, #0xd                 ; 0202F998 0d20a0e3
	strb     r0, [r4]                 ; 0202F99C 0000c4e5
	b        .loc_0202F9C8            ; 0202F9A0 080000ea
.loc_0202F9A4:
	; string "\status\"
	ldr      r3, [pc, #0xa0]          ; 0202F9A4 a0309fe5
	mov      r2, #4                   ; 0202F9A8 0420a0e3
.loc_0202F9AC:
	ldrb     r0, [r3, #1]             ; 0202F9AC 0100d3e5
	ldrb     r1, [r3], #2             ; 0202F9B0 0210d3e4
	subs     r2, r2, #1               ; 0202F9B4 012052e2
	strb     r0, [r4, #1]             ; 0202F9B8 0100c4e5
	strb     r1, [r4], #2             ; 0202F9BC 0210c4e4
	bne      .loc_0202F9AC            ; 0202F9C0 f9ffff1a
	mov      r2, #8                   ; 0202F9C4 0820a0e3
.loc_0202F9C8:
	ldr      r1, [r5]                 ; 0202F9C8 001095e5
	ldr      r0, [r6, #0x28]          ; 0202F9CC 280096e5
	cmp      r1, r0                   ; 0202F9D0 000051e1
	bne      .loc_0202F9F4            ; 0202F9D4 0600001a
	ldrb     r0, [r5, #0x15]          ; 0202F9D8 1500d5e5
	tst      r0, #2                   ; 0202F9DC 020010e3
	ldrne    r0, [r5, #8]             ; 0202F9E0 08009515
	strne    r0, [sp, #0x10]          ; 0202F9E4 10008d15
	ldrhne   r0, [r5, #0xc]           ; 0202F9E8 bc00d511
	strhne   r0, [sp, #0xe]           ; 0202F9EC be00cd11
	bne      .loc_0202FA00            ; 0202F9F0 0200001a
.loc_0202F9F4:
	str      r1, [sp, #0x10]          ; 0202F9F4 10108de5
	ldrh     r0, [r5, #4]             ; 0202F9F8 b400d5e1
	strh     r0, [sp, #0xe]           ; 0202F9FC be00cde1
.loc_0202FA00:
	add      r1, sp, #0xc             ; 0202FA00 0c108de2
	str      r1, [sp]                 ; 0202FA04 00108de5
	mov      r0, #8                   ; 0202FA08 0800a0e3
	str      r0, [sp, #4]             ; 0202FA0C 04008de5
	ldr      r0, [r6, #0x20]          ; 0202FA10 200096e5
	add      r1, sp, #0x14            ; 0202FA14 14108de2
	mov      r3, #0                   ; 0202FA18 0030a0e3
	bl       Sub_02035434             ; 0202FA1C 841600eb
	mov      r4, #1                   ; 0202FA20 0140a0e3
.loc_0202FA24:
	cmp      r4, #0                   ; 0202FA24 000054e3
	addeq    sp, sp, #0x114           ; 0202FA28 45df8d02
	streq    r7, [r5, #0x1c]          ; 0202FA2C 1c708505
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0202FA30 f887bd08
	mov      r1, r5                   ; 0202FA34 0510a0e1
	add      r0, r6, #8               ; 0202FA38 080086e2
	bl       Sub_0202F6A0             ; 0202FA3C 17ffffeb
	add      sp, sp, #0x114           ; 0202FA40 45df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0202FA44 f887bde8
	; ptr to string "\basic\\info\"
	.word    0x0214C188          ; 0202FA48
	; ptr to string "\status\"
	.word    0x0214C198          ; 0202FA4C


Sub_0202FA50::
; General logic (not yet identified)
; arm at 0x0202FA50, 0x74 bytes
; calls: Thunk_020358AC, Sub_02035304, Sub_0202F79C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0202FA50 70402de9
	mov      r6, r0                   ; 0202FA54 0060a0e1
	mov      r5, r1                   ; 0202FA58 0150a0e1
	mov      r4, r2                   ; 0202FA5C 0240a0e1
	cmp      r3, #0                   ; 0202FA60 000053e3
	bne      .loc_0202FA78            ; 0202FA64 0300001a
	ldr      r0, [pc, #0x50]          ; 0202FA68 50009fe5
	ldr      r0, [r0]                 ; 0202FA6C 000090e5
	cmp      r0, #1                   ; 0202FA70 010050e3
	popne    {r4, r5, r6, pc}         ; 0202FA74 7080bd18
.loc_0202FA78:
	bl       Thunk_020358AC           ; 0202FA78 8b1700eb
	mov      r0, #2                   ; 0202FA7C 0200a0e3
	ldr      ip, [sp, #0x10]          ; 0202FA80 10c09de5
	stm      r6, {r4, r5}             ; 0202FA84 300086e8
	mov      r2, #0                   ; 0202FA88 0020a0e3
	ldr      r3, [sp, #0x14]          ; 0202FA8C 14309de5
	mov      r1, r0                   ; 0202FA90 0010a0e1
	str      r2, [r6, #0x40]          ; 0202FA94 402086e5
	str      ip, [r6, #0x44]          ; 0202FA98 44c086e5
	str      r3, [r6, #0x48]          ; 0202FA9C 483086e5
	str      r2, [r6, #0x28]          ; 0202FAA0 282086e5
	bl       Sub_02035304             ; 0202FAA4 161600eb
	str      r0, [r6, #0x20]          ; 0202FAA8 200086e5
	add      r0, r6, #0x14            ; 0202FAAC 140086e2
	bl       Sub_0202F79C             ; 0202FAB0 39ffffeb
	add      r0, r6, #8               ; 0202FAB4 080086e2
	bl       Sub_0202F79C             ; 0202FAB8 37ffffeb
	pop      {r4, r5, r6, pc}         ; 0202FABC 7080bde8
	.word    0x021642EC          ; 0202FAC0


Thunk_0202FAC4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202FAC4, 0x8 bytes
; called from 1 known site(s)
	.arm
	str      r1, [r0, #0x28]          ; 0202FAC4 281080e5
	bx       lr                       ; 0202FAC8 1eff2fe1


Sub_0202FACC::
; General logic (not yet identified)
; arm at 0x0202FACC, 0x1C bytes
; calls: Sub_0202F79C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202FACC 10402de9
	mov      r4, r0                   ; 0202FAD0 0040a0e1
	add      r0, r4, #0x14            ; 0202FAD4 140084e2
	bl       Sub_0202F79C             ; 0202FAD8 2fffffeb
	add      r0, r4, #8               ; 0202FADC 080084e2
	bl       Sub_0202F79C             ; 0202FAE0 2dffffeb
	pop      {r4, pc}                 ; 0202FAE4 1080bde8


Sub_0202FAE8::
; General logic (not yet identified)
; arm at 0x0202FAE8, 0x2C bytes
; calls: Sub_02035318, Sub_0202F79C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202FAE8 10402de9
	mov      r4, r0                   ; 0202FAEC 0040a0e1
	ldr      r0, [r4, #0x20]          ; 0202FAF0 200094e5
	bl       Sub_02035318             ; 0202FAF4 071600eb
	mvn      r1, #0                   ; 0202FAF8 0010e0e3
	add      r0, r4, #0x14            ; 0202FAFC 140084e2
	str      r1, [r4, #0x20]          ; 0202FB00 201084e5
	bl       Sub_0202F79C             ; 0202FB04 24ffffeb
	add      r0, r4, #8               ; 0202FB08 080084e2
	bl       Sub_0202F79C             ; 0202FB0C 22ffffeb
	pop      {r4, pc}                 ; 0202FB10 1080bde8


Timer_0202FB14::
; General logic (not yet identified)
; arm at 0x0202FB14, 0xB0 bytes, class: timer
; calls: Gamespy_0202F7B0, Sub_0202F6D4, Sub_0202F6A0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0202FB14 08402de9
	ldrb     lr, [r1, #0x14]          ; 0202FB18 14e0d1e5
	mov      ip, #0                   ; 0202FB1C 00c0a0e3
	strb     ip, [r1, #0x28]          ; 0202FB20 28c0c1e5
	and      lr, lr, #0x43            ; 0202FB24 43e00ee2
	strb     lr, [r1, #0x14]          ; 0202FB28 14e0c1e5
	str      ip, [r1, #0x20]          ; 0202FB2C 20c081e5
	cmp      r3, #2                   ; 0202FB30 020053e3
	popeq    {r3, pc}                 ; 0202FB34 0880bd08
	cmp      r3, #0                   ; 0202FB38 000053e3
	andeq    ip, lr, #0xff            ; 0202FB3C ffc00e02
	orreq    ip, ip, #4               ; 0202FB40 04c08c03
	strbeq   ip, [r1, #0x14]          ; 0202FB44 14c0c105
	beq      .loc_0202FB74            ; 0202FB48 0900000a
	cmp      r3, #1                   ; 0202FB4C 010053e3
	andeq    ip, lr, #0xff            ; 0202FB50 ffc00e02
	orreq    ip, ip, #8               ; 0202FB54 08c08c03
	strbeq   ip, [r1, #0x14]          ; 0202FB58 14c0c105
	beq      .loc_0202FB74            ; 0202FB5C 0400000a
	cmp      r3, #2                   ; 0202FB60 020053e3
	popne    {r3, pc}                 ; 0202FB64 0880bd18
	and      ip, lr, #0xff            ; 0202FB68 ffc00ee2
	orr      ip, ip, #0x20            ; 0202FB6C 20c08ce3
	strb     ip, [r1, #0x14]          ; 0202FB70 14c0c1e5
.loc_0202FB74:
	ldr      ip, [sp, #8]             ; 0202FB74 08c09de5
	cmp      ip, #0                   ; 0202FB78 00005ce3
	beq      .loc_0202FB90            ; 0202FB7C 0300000a
	cmp      r3, #1                   ; 0202FB80 010053e3
	ldrbls   r3, [r1, #0x14]          ; 0202FB84 1430d195
	orrls    r3, r3, #0x80            ; 0202FB88 80308393
	strbls   r3, [r1, #0x14]          ; 0202FB8C 1430c195
.loc_0202FB90:
	ldr      ip, [r0, #0x10]          ; 0202FB90 10c090e5
	ldr      r3, [r0, #4]             ; 0202FB94 043090e5
	cmp      ip, r3                   ; 0202FB98 03005ce1
	bge      .loc_0202FBA8            ; 0202FB9C 010000aa
	bl       Gamespy_0202F7B0         ; 0202FBA0 02ffffeb
	pop      {r3, pc}                 ; 0202FBA4 0880bde8
.loc_0202FBA8:
	cmp      r2, #0                   ; 0202FBA8 000052e3
	add      r0, r0, #0x14            ; 0202FBAC 140080e2
	beq      .loc_0202FBBC            ; 0202FBB0 0100000a
	bl       Sub_0202F6D4             ; 0202FBB4 c6feffeb
	pop      {r3, pc}                 ; 0202FBB8 0880bde8
.loc_0202FBBC:
	bl       Sub_0202F6A0             ; 0202FBBC b7feffeb
	pop      {r3, pc}                 ; 0202FBC0 0880bde8


Gamespy_0202FBC4::
; References strings: "splitnum"
; Contains a loop
; arm at 0x0202FBC4, 0x1B8 bytes, class: timer
; calls: Sub_020201C0, Memcpy_0202F730, Gamespy_0202F7B0, Strlen_02031B18, GamespySub_0204DC60, Sub_02030208, Strlen_0201EC70, Gamespy_020307A4 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202FBC4 f84f2de9
	mov      r8, r2                   ; 0202FBC8 0280a0e1
	ldrsb    r2, [r8]                 ; 0202FBCC d020d8e1
	mov      sl, r0                   ; 0202FBD0 00a0a0e1
	mov      sb, r1                   ; 0202FBD4 0190a0e1
	mov      r7, r3                   ; 0202FBD8 0370a0e1
	cmp      r2, #0                   ; 0202FBDC 000052e3
	beq      .loc_0202FBEC            ; 0202FBE0 0100000a
	cmp      r2, #9                   ; 0202FBE4 090052e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202FBE8 f88fbd18
.loc_0202FBEC:
	ldrb     r0, [sb, #0x14]          ; 0202FBEC 1400d9e5
	add      r8, r8, #5               ; 0202FBF0 058088e2
	sub      r7, r7, #5               ; 0202FBF4 057047e2
	tst      r0, #0x80                ; 0202FBF8 800010e3
	beq      .loc_0202FC50            ; 0202FBFC 1300000a
	and      r0, r0, #0x7f            ; 0202FC00 7f0000e2
	strb     r0, [sb, #0x14]          ; 0202FC04 1400c9e5
	cmp      r7, #0                   ; 0202FC08 000057e3
	ble      .loc_0202FD30            ; 0202FC0C 470000da
	mov      r0, r8                   ; 0202FC10 0800a0e1
	bl       Sub_020201C0             ; 0202FC14 69c1ffeb
	str      r0, [sb, #0x20]          ; 0202FC18 200089e5
	mov      r1, sb                   ; 0202FC1C 0910a0e1
	add      r0, sl, #8               ; 0202FC20 08008ae2
	bl       Memcpy_0202F730          ; 0202FC24 c1feffeb
	mov      r0, sl                   ; 0202FC28 0a00a0e1
	mov      r1, sb                   ; 0202FC2C 0910a0e1
	bl       Gamespy_0202F7B0         ; 0202FC30 defeffeb
	ldr      r3, [sl, #0x48]          ; 0202FC34 48309ae5
	ldr      r4, [sl, #0x44]          ; 0202FC38 44409ae5
	mov      r2, sb                   ; 0202FC3C 0920a0e1
	mov      r0, sl                   ; 0202FC40 0a00a0e1
	mov      r1, #3                   ; 0202FC44 0310a0e3
	blx      r4                       ; 0202FC48 34ff2fe1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202FC4C f88fbde8
.loc_0202FC50:
	tst      r0, #4                   ; 0202FC50 040010e3
	beq      .loc_0202FCD0            ; 0202FC54 1d00000a
	ldr      r0, [sl, #0x40]          ; 0202FC58 40009ae5
	mov      r4, #0                   ; 0202FC5C 0040a0e3
	cmp      r0, #0                   ; 0202FC60 000050e3
	ble      .loc_0202FCC4            ; 0202FC64 160000da
	; ptr 0x0214FC10
	ldr      fp, [pc, #0x104]         ; 0202FC68 04b19fe5
.loc_0202FC6C:
	mov      r0, r8                   ; 0202FC6C 0800a0e1
	mov      r1, r7                   ; 0202FC70 0710a0e1
	bl       Strlen_02031B18          ; 0202FC74 a70700eb
	movs     r5, r0                   ; 0202FC78 0050b0e1
	bmi      .loc_0202FCC4            ; 0202FC7C 1000004a
	add      r6, sl, r4               ; 0202FC80 04608ae0
	ldrb     r0, [r6, #0x2c]          ; 0202FC84 2c00d6e5
	ldr      r0, [fp, r0, lsl #2]     ; 0202FC88 00019be7
	bl       GamespySub_0204DC60      ; 0202FC8C f37700eb
	cmp      r0, #0                   ; 0202FC90 000050e3
	bne      .loc_0202FCAC            ; 0202FC94 0400001a
	ldrb     r1, [r6, #0x2c]          ; 0202FC98 2c10d6e5
	mov      r0, sb                   ; 0202FC9C 0900a0e1
	mov      r2, r8                   ; 0202FCA0 0820a0e1
	ldr      r1, [fp, r1, lsl #2]     ; 0202FCA4 01119be7
	bl       Sub_02030208             ; 0202FCA8 560100eb
.loc_0202FCAC:
	ldr      r0, [sl, #0x40]          ; 0202FCAC 40009ae5
	add      r4, r4, #1               ; 0202FCB0 014084e2
	cmp      r4, r0                   ; 0202FCB4 000054e1
	add      r8, r8, r5               ; 0202FCB8 058088e0
	sub      r7, r7, r5               ; 0202FCBC 057047e0
	blt      .loc_0202FC6C            ; 0202FCC0 e9ffffba
.loc_0202FCC4:
	ldrb     r0, [sb, #0x14]          ; 0202FCC4 1400d9e5
	orr      r0, r0, #0x41            ; 0202FCC8 410080e3
	b        .loc_0202FD2C            ; 0202FCCC 160000ea
.loc_0202FCD0:
	ldrsb    r0, [r8]                 ; 0202FCD0 d000d8e1
	cmp      r0, #0                   ; 0202FCD4 000050e3
	beq      .loc_0202FD14            ; 0202FCD8 0d00000a
	; string "splitnum"
	ldr      r0, [pc, #0x94]          ; 0202FCDC 94009fe5
	mov      r1, r8                   ; 0202FCE0 0810a0e1
	mov      r2, #8                   ; 0202FCE4 0820a0e3
	bl       Strlen_0201EC70          ; 0202FCE8 e0bbffeb
	cmp      r0, #0                   ; 0202FCEC 000050e3
	bne      .loc_0202FD14            ; 0202FCF0 0700001a
	mov      r0, sb                   ; 0202FCF4 0900a0e1
	mov      r1, r8                   ; 0202FCF8 0810a0e1
	mov      r2, r7                   ; 0202FCFC 0720a0e1
	bl       Gamespy_020307A4         ; 0202FD00 a70200eb
	ldrb     r0, [sb, #0x28]          ; 0202FD04 2800d9e5
	cmp      r0, #0xff                ; 0202FD08 ff0050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202FD0C f88fbd18
	b        .loc_0202FD24            ; 0202FD10 030000ea
.loc_0202FD14:
	mov      r0, sb                   ; 0202FD14 0900a0e1
	mov      r1, r8                   ; 0202FD18 0810a0e1
	mov      r2, r7                   ; 0202FD1C 0720a0e1
	bl       GamespySub_020305B8      ; 0202FD20 240200eb
.loc_0202FD24:
	ldrb     r0, [sb, #0x14]          ; 0202FD24 1400d9e5
	orr      r0, r0, #0x43            ; 0202FD28 430080e3
.loc_0202FD2C:
	strb     r0, [sb, #0x14]          ; 0202FD2C 1400c9e5
.loc_0202FD30:
	ldrb     r0, [sb, #0x14]          ; 0202FD30 1400d9e5
	and      r0, r0, #0xf3            ; 0202FD34 f30000e2
	strb     r0, [sb, #0x14]          ; 0202FD38 1400c9e5
	bl       Timer_020358B4           ; 0202FD3C dc1600eb
	ldr      r2, [sb, #0x1c]          ; 0202FD40 1c2099e5
	mov      r1, sb                   ; 0202FD44 0910a0e1
	sub      r0, r0, r2               ; 0202FD48 020040e0
	str      r0, [sb, #0x1c]          ; 0202FD4C 1c0089e5
	add      r0, sl, #8               ; 0202FD50 08008ae2
	bl       Memcpy_0202F730          ; 0202FD54 75feffeb
	ldr      r3, [sl, #0x48]          ; 0202FD58 48309ae5
	ldr      r4, [sl, #0x44]          ; 0202FD5C 44409ae5
	mov      r0, sl                   ; 0202FD60 0a00a0e1
	mov      r2, sb                   ; 0202FD64 0920a0e1
	mov      r1, #0                   ; 0202FD68 0010a0e3
	blx      r4                       ; 0202FD6C 34ff2fe1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202FD70 f88fbde8
	.word    0x0214FC10          ; 0202FD74
	; ptr to string "splitnum"
	.word    0x0214C1A4          ; 0202FD78


Gamespy_0202FD7C::
; References strings: "\final\"
; arm at 0x0202FD7C, 0x94 bytes, class: timer
; calls: Memcpy_0201ECDC, GamespySub_02030528, Timer_020358B4, Memcpy_0202F730
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202FD7C f8402de9
	mov      r4, r1                   ; 0202FD80 0140a0e1
	mov      r7, r2                   ; 0202FD84 0270a0e1
	mov      r5, r0                   ; 0202FD88 0050a0e1
	; string "\final\"
	ldr      r1, [pc, #0x78]          ; 0202FD8C 78109fe5
	mov      r0, r7                   ; 0202FD90 0700a0e1
	bl       Memcpy_0201ECDC          ; 0202FD94 d0bbffeb
	cmp      r0, #0                   ; 0202FD98 000050e3
	mov      r6, #1                   ; 0202FD9C 0160a0e3
	moveq    r6, #0                   ; 0202FDA0 0060a003
	mov      r0, r4                   ; 0202FDA4 0400a0e1
	mov      r1, r7                   ; 0202FDA8 0710a0e1
	bl       GamespySub_02030528      ; 0202FDAC dd0100eb
	cmp      r6, #0                   ; 0202FDB0 000056e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0202FDB4 f880bd08
	ldrb     r0, [r4, #0x14]          ; 0202FDB8 1400d4e5
	tst      r0, #4                   ; 0202FDBC 040010e3
	orrne    r0, r0, #0x41            ; 0202FDC0 41008013
	orreq    r0, r0, #0x42            ; 0202FDC4 42008003
	and      r0, r0, #0xff            ; 0202FDC8 ff0000e2
	and      r0, r0, #0xf3            ; 0202FDCC f30000e2
	strb     r0, [r4, #0x14]          ; 0202FDD0 1400c4e5
	bl       Timer_020358B4           ; 0202FDD4 b61600eb
	ldr      r2, [r4, #0x1c]          ; 0202FDD8 1c2094e5
	mov      r1, r4                   ; 0202FDDC 0410a0e1
	sub      r0, r0, r2               ; 0202FDE0 020040e0
	str      r0, [r4, #0x1c]          ; 0202FDE4 1c0084e5
	add      r0, r5, #8               ; 0202FDE8 080085e2
	bl       Memcpy_0202F730          ; 0202FDEC 4ffeffeb
	ldr      r3, [r5, #0x48]          ; 0202FDF0 483095e5
	ldr      ip, [r5, #0x44]          ; 0202FDF4 44c095e5
	mov      r0, r5                   ; 0202FDF8 0500a0e1
	mov      r2, r4                   ; 0202FDFC 0420a0e1
	mov      r1, #0                   ; 0202FE00 0010a0e3
	blx      ip                       ; 0202FE04 3cff2fe1
	pop      {r3, r4, r5, r6, r7, pc} ; 0202FE08 f880bde8
	; ptr to string "\final\"
	.word    0x0214C1B0          ; 0202FE0C


Thunk_0202FE10::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202FE10, 0x8 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #1                   ; 0202FE10 0100a0e3
	bx       lr                       ; 0202FE14 1eff2fe1


Sub_0202FE18::
; Contains a loop
; arm at 0x0202FE18, 0x18C bytes
; calls: Sub_0203567C, Sub_020353F0, Thunk_0202FE10, Gamespy_0202FBC4, Gamespy_0202FD7C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0202FE18 f0432de9
	sub      sp, sp, #0x14            ; 0202FE1C 14d04de2
	sub      sp, sp, #0x800           ; 0202FE20 02db4de2
	movs     r8, r1                   ; 0202FE24 0180b0e1
	mov      r1, #8                   ; 0202FE28 0810a0e3
	mov      sb, r0                   ; 0202FE2C 0090a0e1
	str      r1, [sp, #8]             ; 0202FE30 08108de5
	mov      r7, #0                   ; 0202FE34 0070a0e3
	ldreq    r7, [sb, #0x20]          ; 0202FE38 20709905
	mov      r0, r7                   ; 0202FE3C 0700a0e1
	bl       Sub_0203567C             ; 0202FE40 0d1600eb
	cmp      r0, #0                   ; 0202FE44 000050e3
	addeq    sp, sp, #0x14            ; 0202FE48 14d08d02
	addeq    sp, sp, #0x800           ; 0202FE4C 02db8d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 0202FE50 f083bd08
.loc_0202FE54:
	add      r0, sp, #0xc             ; 0202FE54 0c008de2
	add      r4, sp, #0x14            ; 0202FE58 14408de2
	mov      r6, #0                   ; 0202FE5C 0060a0e3
	str      r0, [sp]                 ; 0202FE60 00008de5
	add      r5, sp, #8               ; 0202FE64 08508de2
	ldr      r2, [pc, #0x130]         ; 0202FE68 30219fe5
	mov      r0, r7                   ; 0202FE6C 0700a0e1
	mov      r1, r4                   ; 0202FE70 0410a0e1
	mov      r3, r6                   ; 0202FE74 0630a0e1
	str      r5, [sp, #4]             ; 0202FE78 04508de5
	bl       Sub_020353F0             ; 0202FE7C 5b1500eb
	mov      r5, r0                   ; 0202FE80 0050a0e1
	sub      r0, r6, #1               ; 0202FE84 010046e2
	cmp      r5, r0                   ; 0202FE88 000055e1
	addeq    sp, sp, #0x14            ; 0202FE8C 14d08d02
	addeq    sp, sp, #0x800           ; 0202FE90 02db8d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 0202FE94 f083bd08
	strb     r6, [r4, r5]             ; 0202FE98 0560c4e7
	ldr      r6, [sb, #8]             ; 0202FE9C 086099e5
	cmp      r6, #0                   ; 0202FEA0 000056e3
	beq      .loc_0202FF84            ; 0202FEA4 3600000a
.loc_0202FEA8:
	cmp      r8, #0                   ; 0202FEA8 000058e3
	beq      .loc_0202FECC            ; 0202FEAC 0600000a
	ldrb     r0, [r6, #0x15]          ; 0202FEB0 1500d6e5
	tst      r0, #8                   ; 0202FEB4 080010e3
	beq      .loc_0202FECC            ; 0202FEB8 0300000a
	ldr      r1, [r6, #0x10]          ; 0202FEBC 101096e5
	ldr      r0, [sp, #0x10]          ; 0202FEC0 10009de5
	cmp      r1, r0                   ; 0202FEC4 000051e1
	beq      .loc_0202FF24            ; 0202FEC8 1500000a
.loc_0202FECC:
	ldr      r3, [sp, #0x10]          ; 0202FECC 10309de5
	ldr      r2, [r6]                 ; 0202FED0 002096e5
	cmp      r2, r3                   ; 0202FED4 030052e1
	bne      .loc_0202FEF4            ; 0202FED8 0500001a
	ldrh     r1, [r6, #4]             ; 0202FEDC b410d6e1
	ldrh     r0, [sp, #0xe]           ; 0202FEE0 be00dde1
	cmp      r1, r0                   ; 0202FEE4 000051e1
	beq      .loc_0202FF24            ; 0202FEE8 0d00000a
	cmp      r8, #0                   ; 0202FEEC 000058e3
	bne      .loc_0202FF24            ; 0202FEF0 0b00001a
.loc_0202FEF4:
	ldr      r0, [sb, #0x28]          ; 0202FEF4 280099e5
	cmp      r2, r0                   ; 0202FEF8 000052e1
	bne      .loc_0202FF78            ; 0202FEFC 1d00001a
	ldrb     r0, [r6, #0x15]          ; 0202FF00 1500d6e5
	tst      r0, #2                   ; 0202FF04 020010e3
	beq      .loc_0202FF78            ; 0202FF08 1a00000a
	ldr      r0, [r6, #8]             ; 0202FF0C 080096e5
	cmp      r0, r3                   ; 0202FF10 030050e1
	ldrheq   r1, [r6, #0xc]           ; 0202FF14 bc10d601
	ldrheq   r0, [sp, #0xe]           ; 0202FF18 be00dd01
	cmpeq    r1, r0                   ; 0202FF1C 00005101
	bne      .loc_0202FF78            ; 0202FF20 1400001a
.loc_0202FF24:
	cmp      r8, #0                   ; 0202FF24 000058e3
	beq      .loc_0202FF4C            ; 0202FF28 0700000a
	mov      r0, sb                   ; 0202FF2C 0900a0e1
	mov      r1, r6                   ; 0202FF30 0610a0e1
	mov      r2, r4                   ; 0202FF34 0420a0e1
	mov      r3, r5                   ; 0202FF38 0530a0e1
	bl       Thunk_0202FE10           ; 0202FF3C b3ffffeb
	cmp      r0, #0                   ; 0202FF40 000050e3
	bne      .loc_0202FF84            ; 0202FF44 0e00001a
	b        .loc_0202FF78            ; 0202FF48 0a0000ea
.loc_0202FF4C:
	ldr      r0, [sb]                 ; 0202FF4C 000099e5
	add      r2, sp, #0x14            ; 0202FF50 14208de2
	cmp      r0, #1                   ; 0202FF54 010050e3
	mov      r0, sb                   ; 0202FF58 0900a0e1
	mov      r1, r6                   ; 0202FF5C 0610a0e1
	mov      r3, r5                   ; 0202FF60 0530a0e1
	bne      .loc_0202FF70            ; 0202FF64 0100001a
	bl       Gamespy_0202FBC4         ; 0202FF68 15ffffeb
	b        .loc_0202FF84            ; 0202FF6C 040000ea
.loc_0202FF70:
	bl       Gamespy_0202FD7C         ; 0202FF70 81ffffeb
	b        .loc_0202FF84            ; 0202FF74 020000ea
.loc_0202FF78:
	ldr      r6, [r6, #0x24]          ; 0202FF78 246096e5
	cmp      r6, #0                   ; 0202FF7C 000056e3
	bne      .loc_0202FEA8            ; 0202FF80 c8ffff1a
.loc_0202FF84:
	mov      r0, r7                   ; 0202FF84 0700a0e1
	bl       Sub_0203567C             ; 0202FF88 bb1500eb
	cmp      r0, #0                   ; 0202FF8C 000050e3
	bne      .loc_0202FE54            ; 0202FF90 afffff1a
	add      sp, sp, #0x14            ; 0202FF94 14d08de2
	add      sp, sp, #0x800           ; 0202FF98 02db8de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0202FF9C f083bde8
	.word    0x000007FF          ; 0202FFA0


Timer_0202FFA4::
; Contains a loop
; arm at 0x0202FFA4, 0x90 bytes, class: timer
; calls: Timer_020358B4, Sub_0202F6FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202FFA4 f8402de9
	mov      r6, r0                   ; 0202FFA8 0060a0e1
	bl       Timer_020358B4           ; 0202FFAC 401600eb
	ldr      r3, [r6, #8]             ; 0202FFB0 083096e5
	mov      r5, r0                   ; 0202FFB4 0050a0e1
	cmp      r3, #0                   ; 0202FFB8 000053e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0202FFBC f880bd08
	ldr      r4, [pc, #0x68]          ; 0202FFC0 68409fe5
	mov      r7, #1                   ; 0202FFC4 0170a0e3
.loc_0202FFC8:
	ldr      r0, [r3, #0x1c]          ; 0202FFC8 1c0093e5
	add      r0, r0, #0x1c4           ; 0202FFCC 710f80e2
	add      r0, r0, #0x800           ; 0202FFD0 020b80e2
	cmp      r5, r0                   ; 0202FFD4 000055e1
	popls    {r3, r4, r5, r6, r7, pc} ; 0202FFD8 f880bd98
	ldrb     r2, [r3, #0x15]          ; 0202FFDC 1520d3e5
	mov      r0, r6                   ; 0202FFE0 0600a0e1
	mov      r1, r7                   ; 0202FFE4 0710a0e1
	orr      r2, r2, #0x10            ; 0202FFE8 102082e3
	strb     r2, [r3, #0x15]          ; 0202FFEC 1520c3e5
	ldr      r2, [r6, #8]             ; 0202FFF0 082096e5
	str      r4, [r2, #0x1c]          ; 0202FFF4 1c4082e5
	ldr      r3, [r6, #8]             ; 0202FFF8 083096e5
	ldrb     r2, [r3, #0x15]          ; 0202FFFC 1520d3e5
	and      r2, r2, #0xd3            ; 02030000 d32002e2
	strb     r2, [r3, #0x15]          ; 02030004 1520c3e5
	ldr      r2, [r6, #8]             ; 02030008 082096e5
	ldr      r3, [r6, #0x48]          ; 0203000C 483096e5
	ldr      ip, [r6, #0x44]          ; 02030010 44c096e5
	blx      ip                       ; 02030014 3cff2fe1
	add      r0, r6, #8               ; 02030018 080086e2
	bl       Sub_0202F6FC             ; 0203001C b6fdffeb
	ldr      r3, [r6, #8]             ; 02030020 083096e5
	cmp      r3, #0                   ; 02030024 000053e3
	bne      .loc_0202FFC8            ; 02030028 e6ffff1a
	pop      {r3, r4, r5, r6, r7, pc} ; 0203002C f880bde8
	.word    0x000009C4          ; 02030030


Timer_02030034::
; Contains a loop
; arm at 0x02030034, 0x40 bytes, class: timer
; calls: Sub_0202F6FC, Gamespy_0202F7B0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02030034 10402de9
	mov      r4, r0                   ; 02030038 0040a0e1
	b        .loc_02030054            ; 0203003C 040000ea
.loc_02030040:
	add      r0, r4, #0x14            ; 02030040 140084e2
	bl       Sub_0202F6FC             ; 02030044 acfdffeb
	mov      r1, r0                   ; 02030048 0010a0e1
	mov      r0, r4                   ; 0203004C 0400a0e1
	bl       Gamespy_0202F7B0         ; 02030050 d6fdffeb
.loc_02030054:
	ldr      r1, [r4, #0x10]          ; 02030054 101094e5
	ldr      r0, [r4, #4]             ; 02030058 040094e5
	cmp      r1, r0                   ; 0203005C 000051e1
	popge    {r4, pc}                 ; 02030060 1080bda8
	ldr      r0, [r4, #0x1c]          ; 02030064 1c0094e5
	cmp      r0, #0                   ; 02030068 000050e3
	bgt      .loc_02030040            ; 0203006C f3ffffca
	pop      {r4, pc}                 ; 02030070 1080bde8


Timer_02030074::
; General logic (not yet identified)
; arm at 0x02030074, 0x60 bytes, class: timer
; calls: Sub_0202FE18, Timer_0202FFA4, Timer_02030034
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02030074 10402de9
	mov      r4, r0                   ; 02030078 0040a0e1
	ldr      r1, [r4, #0x10]          ; 0203007C 101094e5
	cmp      r1, #0                   ; 02030080 000051e3
	popeq    {r4, pc}                 ; 02030084 1080bd08
	mov      r1, #0                   ; 02030088 0010a0e3
	bl       Sub_0202FE18             ; 0203008C 61ffffeb
	mov      r0, r4                   ; 02030090 0400a0e1
	bl       Timer_0202FFA4           ; 02030094 c2ffffeb
	ldr      r0, [r4, #0x1c]          ; 02030098 1c0094e5
	cmp      r0, #0                   ; 0203009C 000050e3
	ble      .loc_020300AC            ; 020300A0 010000da
	mov      r0, r4                   ; 020300A4 0400a0e1
	bl       Timer_02030034           ; 020300A8 e1ffffeb
.loc_020300AC:
	ldr      r0, [r4, #0x10]          ; 020300AC 100094e5
	cmp      r0, #0                   ; 020300B0 000050e3
	popne    {r4, pc}                 ; 020300B4 1080bd18
	ldr      r3, [r4, #0x48]          ; 020300B8 483094e5
	ldr      ip, [r4, #0x44]          ; 020300BC 44c094e5
	mov      r0, r4                   ; 020300C0 0400a0e1
	mov      r1, #2                   ; 020300C4 0210a0e3
	mov      r2, #0                   ; 020300C8 0020a0e3
	blx      ip                       ; 020300CC 3cff2fe1
	pop      {r4, pc}                 ; 020300D0 1080bde8


Sub_020300D4::
; Leaf function (calls nothing)
; arm at 0x020300D4, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #0x40]          ; 020300D4 403090e5
	cmp      r3, #0x14                ; 020300D8 140053e3
	addlt    r2, r3, #1               ; 020300DC 012083b2
	strlt    r2, [r0, #0x40]          ; 020300E0 402080b5
	addlt    r0, r0, r3               ; 020300E4 030080b0
	strblt   r1, [r0, #0x2c]          ; 020300E8 2c10c0b5
	bx       lr                       ; 020300EC 1eff2fe1


Sub_020300F0::
; General logic (not yet identified)
; arm at 0x020300F0, 0x2C bytes
; calls: Memcpy_0202F730
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020300F0 38402de9
	mov      r5, r0                   ; 020300F4 0050a0e1
	add      r0, r5, #8               ; 020300F8 080085e2
	mov      r4, r1                   ; 020300FC 0140a0e1
	bl       Memcpy_0202F730          ; 02030100 8afdffeb
	cmp      r0, #0                   ; 02030104 000050e3
	popne    {r3, r4, r5, pc}         ; 02030108 3880bd18
	mov      r1, r4                   ; 0203010C 0410a0e1
	add      r0, r5, #0x14            ; 02030110 140085e2
	bl       Memcpy_0202F730          ; 02030114 85fdffeb
	pop      {r3, r4, r5, pc}         ; 02030118 3880bde8


Thunk_0203011C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0203011C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0]                 ; 0203011C 000090e5
	; func pointer
	ldr      ip, [pc]                 ; 02030120 00c09fe5
	bx       ip                       ; 02030124 1cff2fe1
	; func pointer -> Sub_02030A34
	.word    0x02030A34          ; 02030128


Sub_0203012C::
; Leaf function (calls nothing)
; arm at 0x0203012C, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0]                 ; 0203012C 000090e5
	ldr      r1, [r1]                 ; 02030130 001091e5
	; func pointer
	ldr      ip, [pc]                 ; 02030134 00c09fe5
	bx       ip                       ; 02030138 1cff2fe1
	; func pointer -> Thunk_02022B84
	.word    0x02022B84          ; 0203013C


Thunk_02030140::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030140, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0]                 ; 02030140 000090e5
	; func pointer
	ldr      ip, [pc]                 ; 02030144 00c09fe5
	bx       ip                       ; 02030148 1cff2fe1
	; func pointer -> Sub_02035FE4
	.word    0x02035FE4          ; 0203014C


Sub_02030150::
; General logic (not yet identified)
; arm at 0x02030150, 0x5C bytes
; calls: Sub_02034028
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02030150 10402de9
	sub      sp, sp, #8               ; 02030154 08d04de2
	ldr      r4, [pc, #0x3c]          ; 02030158 3c409fe5
	ldr      r0, [r4, #4]             ; 0203015C 040094e5
	cmp      r0, #0                   ; 02030160 000050e3
	addne    sp, sp, #8               ; 02030164 08d08d12
	popne    {r4, pc}                 ; 02030168 1080bd18
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 0203016C 2c009fe5
	; func pointer
	ldr      ip, [pc, #0x2c]          ; 02030170 2cc09fe5
	str      r0, [sp]                 ; 02030174 00008de5
	; func pointer
	ldr      r3, [pc, #0x28]          ; 02030178 28309fe5
	mov      r0, #8                   ; 0203017C 0800a0e3
	mov      r1, #0x64                ; 02030180 6410a0e3
	mov      r2, #2                   ; 02030184 0220a0e3
	str      ip, [sp, #4]             ; 02030188 04c08de5
	bl       Sub_02034028             ; 0203018C a50f00eb
	str      r0, [r4, #4]             ; 02030190 040084e5
	add      sp, sp, #8               ; 02030194 08d08de2
	pop      {r4, pc}                 ; 02030198 1080bde8
	.word    0x021641D8          ; 0203019C
	; func pointer -> Sub_0203012C
	.word    0x0203012C          ; 020301A0
	; func pointer -> Thunk_02030140
	.word    0x02030140          ; 020301A4
	; func pointer -> Thunk_0203011C
	.word    0x0203011C          ; 020301A8


Sub_020301AC::
; General logic (not yet identified)
; arm at 0x020301AC, 0x38 bytes
; calls: Sub_020340F0, Sub_020340A4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020301AC 10402de9
	ldr      r4, [pc, #0x28]          ; 020301B0 28409fe5
	ldr      r0, [r4, #4]             ; 020301B4 040094e5
	cmp      r0, #0                   ; 020301B8 000050e3
	popeq    {r4, pc}                 ; 020301BC 1080bd08
	bl       Sub_020340F0             ; 020301C0 ca0f00eb
	cmp      r0, #0                   ; 020301C4 000050e3
	popne    {r4, pc}                 ; 020301C8 1080bd18
	ldr      r0, [r4, #4]             ; 020301CC 040094e5
	bl       Sub_020340A4             ; 020301D0 b30f00eb
	mov      r0, #0                   ; 020301D4 0000a0e3
	str      r0, [r4, #4]             ; 020301D8 040084e5
	pop      {r4, pc}                 ; 020301DC 1080bde8
	.word    0x021641D8          ; 020301E0


Sub_020301E4::
; General logic (not yet identified)
; arm at 0x020301E4, 0x24 bytes
; calls: Sub_020340A4, Sub_02035FE4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020301E4 10402de9
	ldr      r4, [r0]                 ; 020301E8 004090e5
	ldr      r0, [r4, #0x18]          ; 020301EC 180094e5
	bl       Sub_020340A4             ; 020301F0 ab0f00eb
	mov      r1, #0                   ; 020301F4 0010a0e3
	mov      r0, r4                   ; 020301F8 0400a0e1
	str      r1, [r4, #0x18]          ; 020301FC 181084e5
	bl       Sub_02035FE4             ; 02030200 771700eb
	pop      {r4, pc}                 ; 02030204 1080bde8


Sub_02030208::
; General logic (not yet identified)
; arm at 0x02030208, 0x68 bytes
; calls: Sub_02031A50, Sub_0203413C, Sub_02035E3C
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02030208 f8402de9
	sub      sp, sp, #0x10            ; 0203020C 10d04de2
	mov      r4, #0                   ; 02030210 0040a0e3
	mov      r7, r0                   ; 02030214 0070a0e1
	mov      r5, r2                   ; 02030218 0250a0e1
	mov      r0, r4                   ; 0203021C 0400a0e1
	mov      r6, r1                   ; 02030220 0160a0e1
	bl       Sub_02031A50             ; 02030224 090600eb
	str      r0, [sp, #8]             ; 02030228 08008de5
	mov      r0, r4                   ; 0203022C 0400a0e1
	mov      r1, r5                   ; 02030230 0510a0e1
	bl       Sub_02031A50             ; 02030234 050600eb
	str      r0, [sp, #0xc]           ; 02030238 0c008de5
	ldr      r0, [r7, #0x18]          ; 0203023C 180097e5
	add      r1, sp, #8               ; 02030240 08108de2
	bl       Sub_0203413C             ; 02030244 bc0f00eb
	mov      r0, #4                   ; 02030248 0400a0e3
	str      r6, [sp]                 ; 0203024C 00608de5
	; ptr 0x0214C1D0
	ldr      r3, [pc, #0x14]          ; 02030250 14309fe5
	mov      r1, r0                   ; 02030254 0010a0e1
	mov      r2, #0x10                ; 02030258 1020a0e3
	str      r5, [sp, #4]             ; 0203025C 04508de5
	bl       Sub_02035E3C             ; 02030260 f51600eb
	add      sp, sp, #0x10            ; 02030264 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02030268 f880bde8
	.word    0x0214C1D0          ; 0203026C


Sub_02030270::
; General logic (not yet identified)
; arm at 0x02030270, 0x3C bytes
; calls: Sub_02004F4C, Sub_02030208
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02030270 78402de9
	sub      sp, sp, #0x14            ; 02030274 14d04de2
	mov      r5, r1                   ; 02030278 0150a0e1
	add      r4, sp, #0               ; 0203027C 00408de2
	mov      r6, r0                   ; 02030280 0060a0e1
	; ptr 0x0214C1F4
	ldr      r1, [pc, #0x1c]          ; 02030284 1c109fe5
	mov      r0, r4                   ; 02030288 0400a0e1
	bl       Sub_02004F4C             ; 0203028C 2e53ffeb
	mov      r0, r6                   ; 02030290 0600a0e1
	mov      r1, r5                   ; 02030294 0510a0e1
	mov      r2, r4                   ; 02030298 0420a0e1
	bl       Sub_02030208             ; 0203029C d9ffffeb
	add      sp, sp, #0x14            ; 020302A0 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020302A4 7880bde8
	.word    0x0214C1F4          ; 020302A8


Sub_020302AC::
; General logic (not yet identified)
; arm at 0x020302AC, 0x60 bytes
; calls: Sub_0203421C, Strlen
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020302AC 38402de9
	sub      sp, sp, #8               ; 020302B0 08d04de2
	cmp      r0, #0                   ; 020302B4 000050e3
	mov      r5, r2                   ; 020302B8 0250a0e1
	addeq    sp, sp, #8               ; 020302BC 08d08d02
	moveq    r0, #0                   ; 020302C0 0000a003
	popeq    {r3, r4, r5, pc}         ; 020302C4 3880bd08
	str      r1, [sp]                 ; 020302C8 00108de5
	ldr      r0, [r0, #0x18]          ; 020302CC 180090e5
	add      r1, sp, #0               ; 020302D0 00108de2
	bl       Sub_0203421C             ; 020302D4 d00f00eb
	cmp      r0, #0                   ; 020302D8 000050e3
	beq      .loc_020302F4            ; 020302DC 0400000a
	ldr      r4, [r0, #4]             ; 020302E0 044090e5
	mov      r0, r4                   ; 020302E4 0400a0e1
	bl       Strlen                   ; 020302E8 c2b9ffeb
	cmp      r0, #0                   ; 020302EC 000050e3
	bne      .loc_02030300            ; 020302F0 0200001a
.loc_020302F4:
	add      sp, sp, #8               ; 020302F4 08d08de2
	mov      r0, r5                   ; 020302F8 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020302FC 3880bde8
.loc_02030300:
	mov      r0, r4                   ; 02030300 0400a0e1
	add      sp, sp, #8               ; 02030304 08d08de2
	pop      {r3, r4, r5, pc}         ; 02030308 3880bde8


Sub_0203030C::
; References strings: "ping"
; arm at 0x0203030C, 0x98 bytes
; calls: Sub_0201EB5C, Thunk_02030AE4, Sub_020302AC, Sub_020201C0
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0203030C 70402de9
	movs     r6, r0                   ; 02030310 0060b0e1
	mov      r4, r2                   ; 02030314 0240a0e1
	mov      r5, r1                   ; 02030318 0150a0e1
	moveq    r0, r4                   ; 0203031C 0400a001
	popeq    {r4, r5, r6, pc}         ; 02030320 7080bd08
	; string "ping"
	ldr      r1, [pc, #0x70]          ; 02030324 70109fe5
	mov      r0, r5                   ; 02030328 0500a0e1
	bl       Sub_0201EB5C             ; 0203032C 0abaffeb
	cmp      r0, #0                   ; 02030330 000050e3
	mov      r0, r6                   ; 02030334 0600a0e1
	bne      .loc_02030344            ; 02030338 0100001a
	bl       Thunk_02030AE4           ; 0203033C e80100eb
	pop      {r4, r5, r6, pc}         ; 02030340 7080bde8
.loc_02030344:
	mov      r1, r5                   ; 02030344 0510a0e1
	mov      r2, #0                   ; 02030348 0020a0e3
	bl       Sub_020302AC             ; 0203034C d6ffffeb
	cmp      r0, #0                   ; 02030350 000050e3
	moveq    r0, r4                   ; 02030354 0400a001
	popeq    {r4, r5, r6, pc}         ; 02030358 7080bd08
	ldrsb    r1, [r0]                 ; 0203035C d010d0e1
	cmp      r1, #0x2d                ; 02030360 2d0051e3
	movne    r1, r0                   ; 02030364 0010a011
	addeq    r1, r0, #1               ; 02030368 01108002
	ldrb     r2, [r1]                 ; 0203036C 0020d1e5
	cmp      r2, #0x80                ; 02030370 800052e3
	movhs    r1, #0                   ; 02030374 0010a023
	; ptr 0x0211BE08
	ldrlo    r1, [pc, #0x20]          ; 02030378 20109f35
	lsllo    r2, r2, #1               ; 0203037C 8220a031
	ldrhlo   r1, [r1, r2]             ; 02030380 b2109131
	andlo    r1, r1, #8               ; 02030384 08100132
	cmp      r1, #0                   ; 02030388 000051e3
	moveq    r0, r4                   ; 0203038C 0400a001
	popeq    {r4, r5, r6, pc}         ; 02030390 7080bd08
	bl       Sub_020201C0             ; 02030394 89bfffeb
	pop      {r4, r5, r6, pc}         ; 02030398 7080bde8
	; ptr to string "ping"
	.word    0x0214C1F8          ; 0203039C
	.word    0x0211BE08          ; 020303A0


Sub_020303A4::
; General logic (not yet identified)
; arm at 0x020303A4, 0x34 bytes
; calls: Sub_020302AC, Thunk_0201FCE8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020303A4 38402de9
	mov      r5, r2                   ; 020303A8 0250a0e1
	mov      r2, #0                   ; 020303AC 0020a0e3
	mov      r4, r3                   ; 020303B0 0340a0e1
	bl       Sub_020302AC             ; 020303B4 bcffffeb
	cmp      r0, #0                   ; 020303B8 000050e3
	beq      .loc_020303CC            ; 020303BC 0200000a
	bl       Thunk_0201FCE8           ; 020303C0 48beffeb
	mov      r5, r0                   ; 020303C4 0050a0e1
	mov      r4, r1                   ; 020303C8 0140a0e1
.loc_020303CC:
	mov      r0, r5                   ; 020303CC 0500a0e1
	mov      r1, r4                   ; 020303D0 0410a0e1
	pop      {r3, r4, r5, pc}         ; 020303D4 3880bde8


Thunk_020303D8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020303D8, 0x8 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [r0]                 ; 020303D8 000090e5
	bx       lr                       ; 020303DC 1eff2fe1


Sub_020303E0::
; Leaf function (calls nothing)
; arm at 0x020303E0, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldrh     r0, [r0, #4]             ; 020303E0 b400d0e1
	asr      r1, r0, #8               ; 020303E4 4014a0e1
	lsl      r0, r0, #8               ; 020303E8 0004a0e1
	and      r1, r1, #0xff            ; 020303EC ff1001e2
	and      r0, r0, #0xff00          ; 020303F0 ff0c00e2
	orr      r0, r1, r0               ; 020303F4 000081e1
	lsl      r0, r0, #0x10            ; 020303F8 0008a0e1
	lsr      r0, r0, #0x10            ; 020303FC 2008a0e1
	bx       lr                       ; 02030400 1eff2fe1


Thunk_02030404::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030404, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldrh     r0, [r0, #4]             ; 02030404 b400d0e1
	bx       lr                       ; 02030408 1eff2fe1


Sub_0203040C::
; Leaf function (calls nothing)
; arm at 0x0203040C, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldrb     r0, [r0, #0x15]          ; 0203040C 1500d0e5
	and      r0, r0, #2               ; 02030410 020000e2
	cmp      r0, #2                   ; 02030414 020050e3
	moveq    r0, #1                   ; 02030418 0100a003
	movne    r0, #0                   ; 0203041C 0000a013
	bx       lr                       ; 02030420 1eff2fe1


Thunk_02030424::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030424, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #8]             ; 02030424 080090e5
	bx       lr                       ; 02030428 1eff2fe1


Sub_0203042C::
; Leaf function (calls nothing)
; arm at 0x0203042C, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldrh     r0, [r0, #0xc]           ; 0203042C bc00d0e1
	asr      r1, r0, #8               ; 02030430 4014a0e1
	lsl      r0, r0, #8               ; 02030434 0004a0e1
	and      r1, r1, #0xff            ; 02030438 ff1001e2
	and      r0, r0, #0xff00          ; 0203043C ff0c00e2
	orr      r0, r1, r0               ; 02030440 000081e1
	lsl      r0, r0, #0x10            ; 02030444 0008a0e1
	lsr      r0, r0, #0x10            ; 02030448 2008a0e1
	bx       lr                       ; 0203044C 1eff2fe1


Thunk_02030450::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030450, 0x8 bytes
; called from 1 known site(s)
	.arm
	str      r1, [r0, #0x24]          ; 02030450 241080e5
	bx       lr                       ; 02030454 1eff2fe1


Thunk_02030458::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030458, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0x24]          ; 02030458 240090e5
	bx       lr                       ; 0203045C 1eff2fe1


GamespySub_02030460::
; Contains a loop
; arm at 0x02030460, 0x60 bytes
; calls: Sub_0201EB5C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02030460 70402de9
	sub      sp, sp, #8               ; 02030464 08d04de2
	; ptr 0x0214C1C0
	ldr      r1, [pc, #0x4c]          ; 02030468 4c109fe5
	add      r4, sp, #0               ; 0203046C 00408de2
	ldr      r2, [r1]                 ; 02030470 002091e5
	ldr      r1, [r1, #4]             ; 02030474 041091e5
	mov      r6, r0                   ; 02030478 0060a0e1
	str      r2, [sp]                 ; 0203047C 00208de5
	str      r1, [sp, #4]             ; 02030480 04108de5
	mov      r5, #0                   ; 02030484 0050a0e3
.loc_02030488:
	ldr      r1, [r4, r5, lsl #2]     ; 02030488 051194e7
	mov      r0, r6                   ; 0203048C 0600a0e1
	bl       Sub_0201EB5C             ; 02030490 b1b9ffeb
	cmp      r0, #0                   ; 02030494 000050e3
	addeq    sp, sp, #8               ; 02030498 08d08d02
	moveq    r0, #0                   ; 0203049C 0000a003
	popeq    {r4, r5, r6, pc}         ; 020304A0 7080bd08
	add      r5, r5, #1               ; 020304A4 015085e2
	cmp      r5, #2                   ; 020304A8 020055e3
	blo      .loc_02030488            ; 020304AC f5ffff3a
	mov      r0, #1                   ; 020304B0 0100a0e3
	add      sp, sp, #8               ; 020304B4 08d08de2
	pop      {r4, r5, r6, pc}         ; 020304B8 7080bde8
	.word    0x0214C1C0          ; 020304BC


GamespySub_020304C0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020304C0, 0x68 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 020304C0 000050e3
	ldrne    r2, [pc, #0x58]          ; 020304C4 58209f15
	strne    r0, [r2]                 ; 020304C8 00008215
	ldr      r2, [pc, #0x50]          ; 020304CC 50209fe5
	ldr      r0, [r2]                 ; 020304D0 000092e5
	mov      ip, r0                   ; 020304D4 00c0a0e1
	b        .loc_020304E4            ; 020304D8 010000ea
.loc_020304DC:
	add      ip, ip, #1               ; 020304DC 01c08ce2
	str      ip, [r2]                 ; 020304E0 00c082e5
.loc_020304E4:
	ldrsb    r3, [ip]                 ; 020304E4 d030dce1
	cmp      r3, #0                   ; 020304E8 000053e3
	beq      .loc_020304F8            ; 020304EC 0100000a
	cmp      r3, r1                   ; 020304F0 010053e1
	bne      .loc_020304DC            ; 020304F4 f8ffff1a
.loc_020304F8:
	cmp      ip, r0                   ; 020304F8 00005ce1
	moveq    r0, #0                   ; 020304FC 0000a003
	cmp      r3, #0                   ; 02030500 000053e3
	bxeq     lr                       ; 02030504 1eff2f01
	ldr      r1, [pc, #0x14]          ; 02030508 14109fe5
	mov      r2, #0                   ; 0203050C 0020a0e3
	ldr      r3, [r1]                 ; 02030510 003091e5
	strb     r2, [ip]                 ; 02030514 0020cce5
	add      r2, r3, #1               ; 02030518 012083e2
	str      r2, [r1]                 ; 0203051C 002081e5
	bx       lr                       ; 02030520 1eff2fe1
	.word    0x021641D8          ; 02030524


GamespySub_02030528::
; Contains a loop
; arm at 0x02030528, 0x90 bytes
; calls: GamespySub_020304C0, GamespySub_02030460, GamespySub_0204DC60, Sub_02030208
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02030528 f84f2de9
	mov      sl, r0                   ; 0203052C 00a0a0e1
	add      r0, r1, #1               ; 02030530 010081e2
	mov      r1, #0x5c                ; 02030534 5c10a0e3
	bl       GamespySub_020304C0      ; 02030538 e0ffffeb
	movs     r8, r0                   ; 0203053C 0080b0e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030540 f88fbd08
	mov      r4, #0                   ; 02030544 0040a0e3
	mov      fp, #0x5c                ; 02030548 5cb0a0e3
	; ptr 0x0214C200
	ldr      r5, [pc, #0x60]          ; 0203054C 60509fe5
	mov      r7, r4                   ; 02030550 0470a0e1
	mov      r6, fp                   ; 02030554 0b60a0e1
.loc_02030558:
	mov      r0, r7                   ; 02030558 0700a0e1
	mov      r1, r6                   ; 0203055C 0610a0e1
	bl       GamespySub_020304C0      ; 02030560 d6ffffeb
	movs     sb, r0                   ; 02030564 0090b0e1
	mov      r0, r8                   ; 02030568 0800a0e1
	moveq    sb, r5                   ; 0203056C 0590a001
	bl       GamespySub_02030460      ; 02030570 baffffeb
	cmp      r0, #0                   ; 02030574 000050e3
	beq      .loc_0203059C            ; 02030578 0700000a
	mov      r0, r8                   ; 0203057C 0800a0e1
	bl       GamespySub_0204DC60      ; 02030580 b67500eb
	cmp      r0, #0                   ; 02030584 000050e3
	bne      .loc_0203059C            ; 02030588 0300001a
	mov      r0, sl                   ; 0203058C 0a00a0e1
	mov      r1, r8                   ; 02030590 0810a0e1
	mov      r2, sb                   ; 02030594 0920a0e1
	bl       Sub_02030208             ; 02030598 1affffeb
.loc_0203059C:
	mov      r0, r4                   ; 0203059C 0400a0e1
	mov      r1, fp                   ; 020305A0 0b10a0e1
	bl       GamespySub_020304C0      ; 020305A4 c5ffffeb
	movs     r8, r0                   ; 020305A8 0080b0e1
	bne      .loc_02030558            ; 020305AC e9ffff1a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020305B0 f88fbde8
	.word    0x0214C200          ; 020305B4

