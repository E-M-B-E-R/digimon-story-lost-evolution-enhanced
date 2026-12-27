; unknown/unknown_0225E900.s  0x0225E900-0x0226050C  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_0225E900::
; Leaf function (calls nothing)
; arm at 0x0225E900, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0225E900 10009fe5
	ldr      r0, [r0]                 ; 0225E904 000090e5
	cmp      r0, #0                   ; 0225E908 000050e3
	ldrne    r0, [r0, #0x1c]          ; 0225E90C 1c009015
	moveq    r0, #0                   ; 0225E910 0000a003
	bx       lr                       ; 0225E914 1eff2fe1
	.word    0x02263EA4          ; 0225E918


Sub_0225E91C::
; Leaf function (calls nothing)
; arm at 0x0225E91C, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225E91C 14009fe5
	ldr      r1, [r0]                 ; 0225E920 001090e5
	cmp      r1, #0                   ; 0225E924 000051e3
	ldrne    r0, [r1, #0x1c]          ; 0225E928 1c009115
	orrne    r0, r0, #4               ; 0225E92C 04008013
	strne    r0, [r1, #0x1c]          ; 0225E930 1c008115
	bx       lr                       ; 0225E934 1eff2fe1
	.word    0x02263EA4          ; 0225E938


Sub_0225E93C::
; Leaf function (calls nothing)
; arm at 0x0225E93C, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225E93C 14009fe5
	ldr      r1, [r0]                 ; 0225E940 001090e5
	cmp      r1, #0                   ; 0225E944 000051e3
	ldrne    r0, [r1, #0x1c]          ; 0225E948 1c009115
	orrne    r0, r0, #1               ; 0225E94C 01008013
	strne    r0, [r1, #0x1c]          ; 0225E950 1c008115
	bx       lr                       ; 0225E954 1eff2fe1
	.word    0x02263EA4          ; 0225E958


Sub_0225E95C::
; Leaf function (calls nothing)
; arm at 0x0225E95C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225E95C 14009fe5
	ldr      r1, [r0]                 ; 0225E960 001090e5
	cmp      r1, #0                   ; 0225E964 000051e3
	ldrne    r0, [r1, #0x1c]          ; 0225E968 1c009115
	orrne    r0, r0, #2               ; 0225E96C 02008013
	strne    r0, [r1, #0x1c]          ; 0225E970 1c008115
	bx       lr                       ; 0225E974 1eff2fe1
	.word    0x02263EA4          ; 0225E978


Sub_0225E97C::
; Leaf function (calls nothing)
; arm at 0x0225E97C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0225E97C 10009fe5
	ldr      r0, [r0]                 ; 0225E980 000090e5
	cmp      r0, #0                   ; 0225E984 000050e3
	moveq    r0, #1                   ; 0225E988 0100a003
	movne    r0, #0                   ; 0225E98C 0000a013
	bx       lr                       ; 0225E990 1eff2fe1
	.word    0x02263EA4          ; 0225E994


Sub_0225E998::
; Leaf function (calls nothing)
; arm at 0x0225E998, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0225E998 10009fe5
	ldr      r0, [r0]                 ; 0225E99C 000090e5
	cmp      r0, #0                   ; 0225E9A0 000050e3
	ldrne    r0, [r0, #0x50]          ; 0225E9A4 50009015
	moveq    r0, #0                   ; 0225E9A8 0000a003
	bx       lr                       ; 0225E9AC 1eff2fe1
	.word    0x02263EA4          ; 0225E9B0


Sub_0225E9B4::
; Leaf function (calls nothing)
; arm at 0x0225E9B4, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x28]          ; 0225E9B4 28109fe5
	ldr      r2, [r1]                 ; 0225E9B8 002091e5
	cmp      r2, #0                   ; 0225E9BC 000052e3
	bxeq     lr                       ; 0225E9C0 1eff2f01
	ldr      r1, [r2, #0x54]          ; 0225E9C4 541092e5
	cmp      r0, r1                   ; 0225E9C8 010050e1
	movge    r0, r1                   ; 0225E9CC 0100a0a1
	bge      .loc_0225E9DC            ; 0225E9D0 010000aa
	cmp      r0, #0                   ; 0225E9D4 000050e3
	movle    r0, #0                   ; 0225E9D8 0000a0d3
.loc_0225E9DC:
	str      r0, [r2, #0x50]          ; 0225E9DC 500082e5
	bx       lr                       ; 0225E9E0 1eff2fe1
	.word    0x02263EA4          ; 0225E9E4


Sub_0225E9E8::
; Leaf function (calls nothing)
; arm at 0x0225E9E8, 0x40 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x34]          ; 0225E9E8 34109fe5
	ldr      r2, [r1]                 ; 0225E9EC 002091e5
	cmp      r2, #0                   ; 0225E9F0 000052e3
	bxeq     lr                       ; 0225E9F4 1eff2f01
	str      r0, [r2, #0x60]          ; 0225E9F8 600082e5
	ldr      r2, [r1]                 ; 0225E9FC 002091e5
	ldr      r1, [r2, #0x64]          ; 0225EA00 641092e5
	ldr      r0, [r2, #0x60]          ; 0225EA04 600092e5
	cmp      r0, r1                   ; 0225EA08 010050e1
	strge    r1, [r2, #0x60]          ; 0225EA0C 601082a5
	bxge     lr                       ; 0225EA10 1eff2fa1
	cmp      r0, #0                   ; 0225EA14 000050e3
	movle    r0, #0                   ; 0225EA18 0000a0d3
	strle    r0, [r2, #0x60]          ; 0225EA1C 600082d5
	bx       lr                       ; 0225EA20 1eff2fe1
	.word    0x02263EA4          ; 0225EA24


Sub_0225EA28::
; Leaf function (calls nothing)
; arm at 0x0225EA28, 0x48 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x3c]          ; 0225EA28 3c109fe5
	ldr      r3, [r1]                 ; 0225EA2C 003091e5
	cmp      r3, #0                   ; 0225EA30 000053e3
	bxeq     lr                       ; 0225EA34 1eff2f01
	ldr      r2, [r3, #0x60]          ; 0225EA38 602093e5
	add      r0, r2, r0               ; 0225EA3C 000082e0
	str      r0, [r3, #0x60]          ; 0225EA40 600083e5
	ldr      r2, [r1]                 ; 0225EA44 002091e5
	ldr      r1, [r2, #0x64]          ; 0225EA48 641092e5
	ldr      r0, [r2, #0x60]          ; 0225EA4C 600092e5
	cmp      r0, r1                   ; 0225EA50 010050e1
	strge    r1, [r2, #0x60]          ; 0225EA54 601082a5
	bxge     lr                       ; 0225EA58 1eff2fa1
	cmp      r0, #0                   ; 0225EA5C 000050e3
	movle    r0, #0                   ; 0225EA60 0000a0d3
	strle    r0, [r2, #0x60]          ; 0225EA64 600082d5
	bx       lr                       ; 0225EA68 1eff2fe1
	.word    0x02263EA4          ; 0225EA6C


Thunk_0225EA70::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225EA70, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0225EA70 04c09fe5
	rsb      r0, r0, #0               ; 0225EA74 000060e2
	bx       ip                       ; 0225EA78 1cff2fe1
	; func pointer -> Sub_0225EA28
	.word    0x0225EA28          ; 0225EA7C


Sub_0225EA80::
; General logic (not yet identified)
; arm at 0x0225EA80, 0x28 bytes
; calls: Sub_0225EA28
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EA80 08402de9
	ldr      r0, [pc, #0x18]          ; 0225EA84 18009fe5
	ldr      r0, [r0]                 ; 0225EA88 000090e5
	cmp      r0, #0                   ; 0225EA8C 000050e3
	popeq    {r3, pc}                 ; 0225EA90 0880bd08
	ldr      r0, [r0, #0x6c]          ; 0225EA94 6c0090e5
	rsb      r0, r0, #0               ; 0225EA98 000060e2
	bl       Sub_0225EA28             ; 0225EA9C e1ffffeb
	pop      {r3, pc}                 ; 0225EAA0 0880bde8
	.word    0x02263EA4          ; 0225EAA4


Sub_0225EAA8::
; General logic (not yet identified)
; arm at 0x0225EAA8, 0x28 bytes
; calls: Sub_0225E9E8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EAA8 08402de9
	ldr      r0, [pc, #0x14]          ; 0225EAAC 14009fe5
	ldr      r0, [r0]                 ; 0225EAB0 000090e5
	cmp      r0, #0                   ; 0225EAB4 000050e3
	popeq    {r3, pc}                 ; 0225EAB8 0880bd08
	ldr      r0, [pc, #8]             ; 0225EABC 08009fe5
	bl       Sub_0225E9E8             ; 0225EAC0 c8ffffeb
	pop      {r3, pc}                 ; 0225EAC4 0880bde8
	.word    0x02263EA4          ; 0225EAC8
	.word    0x0000270F          ; 0225EACC


Sub_0225EAD0::
; Leaf function (calls nothing)
; arm at 0x0225EAD0, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225EAD0 14009fe5
	ldr      r1, [r0]                 ; 0225EAD4 001090e5
	cmp      r1, #0                   ; 0225EAD8 000051e3
	ldrne    r0, [r1, #0x1c]          ; 0225EADC 1c009115
	orrne    r0, r0, #0x20            ; 0225EAE0 20008013
	strne    r0, [r1, #0x1c]          ; 0225EAE4 1c008115
	bx       lr                       ; 0225EAE8 1eff2fe1
	.word    0x02263EA4          ; 0225EAEC


Sub_0225EAF0::
; Leaf function (calls nothing)
; arm at 0x0225EAF0, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0225EAF0 10009fe5
	ldr      r0, [r0]                 ; 0225EAF4 000090e5
	cmp      r0, #0                   ; 0225EAF8 000050e3
	ldrne    r0, [r0, #0x60]          ; 0225EAFC 60009015
	moveq    r0, #0                   ; 0225EB00 0000a003
	bx       lr                       ; 0225EB04 1eff2fe1
	.word    0x02263EA4          ; 0225EB08


Sub_0225EB0C::
; Leaf function (calls nothing)
; arm at 0x0225EB0C, 0x40 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EB0C 08402de9
	ldr      r1, [pc, #0x30]          ; 0225EB10 30109fe5
	ldr      r1, [r1]                 ; 0225EB14 001091e5
	cmp      r1, #0                   ; 0225EB18 000051e3
	popeq    {r3, pc}                 ; 0225EB1C 0880bd08
	cmp      r0, #0                   ; 0225EB20 000050e3
	bne      .loc_0225EB38            ; 0225EB24 0300001a
	ldr      r0, [r1, #0x38]          ; 0225EB28 380091e5
	mov      r1, #2                   ; 0225EB2C 0210a0e3
	bl       ObjFlagsClear            ; 0225EB30 5d99f8eb
	pop      {r3, pc}                 ; 0225EB34 0880bde8
.loc_0225EB38:
	ldr      r0, [r1, #0x3c]          ; 0225EB38 3c0091e5
	mov      r1, #2                   ; 0225EB3C 0210a0e3
	bl       ObjFlagsClear            ; 0225EB40 5999f8eb
	pop      {r3, pc}                 ; 0225EB44 0880bde8
	.word    0x02263EA4          ; 0225EB48


Sub_0225EB4C::
; Leaf function (calls nothing)
; arm at 0x0225EB4C, 0x40 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EB4C 08402de9
	ldr      r1, [pc, #0x30]          ; 0225EB50 30109fe5
	ldr      r1, [r1]                 ; 0225EB54 001091e5
	cmp      r1, #0                   ; 0225EB58 000051e3
	popeq    {r3, pc}                 ; 0225EB5C 0880bd08
	cmp      r0, #0                   ; 0225EB60 000050e3
	bne      .loc_0225EB78            ; 0225EB64 0300001a
	ldr      r0, [r1, #0x38]          ; 0225EB68 380091e5
	mov      r1, #2                   ; 0225EB6C 0210a0e3
	bl       ObjFlagsSet              ; 0225EB70 4399f8eb
	pop      {r3, pc}                 ; 0225EB74 0880bde8
.loc_0225EB78:
	ldr      r0, [r1, #0x3c]          ; 0225EB78 3c0091e5
	mov      r1, #2                   ; 0225EB7C 0210a0e3
	bl       ObjFlagsSet              ; 0225EB80 3f99f8eb
	pop      {r3, pc}                 ; 0225EB84 0880bde8
	.word    0x02263EA4          ; 0225EB88


Sub_0225EB8C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225EB8C, 0x148 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225EB8C f84f2de9
	ldr      r4, [pc, #0x114]         ; 0225EB90 14419fe5
	ldr      r0, [r4]                 ; 0225EB94 000094e5
	cmp      r0, #0                   ; 0225EB98 000050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225EB9C f88fbd18
	; func pointer
	ldr      r0, [pc, #0x108]         ; 0225EBA0 08019fe5
	mov      r1, #0x200               ; 0225EBA4 021ca0e3
	bl       TaskCreate               ; 0225EBA8 1f69f8eb
	; func pointer
	ldr      r1, [pc, #0x100]         ; 0225EBAC 00119fe5
	mov      r8, #0                   ; 0225EBB0 0080a0e3
	str      r1, [r0, #0x10]          ; 0225EBB4 101080e5
	strh     r8, [r0, #0x20]          ; 0225EBB8 b082c0e1
	sub      r1, r8, #1               ; 0225EBBC 011048e2
	strh     r1, [r0, #0x22]          ; 0225EBC0 b212c0e1
	str      r8, [r0, #0x1c]          ; 0225EBC4 1c8080e5
	str      r1, [r0, #0x28]          ; 0225EBC8 281080e5
	str      r1, [r0, #0x2c]          ; 0225EBCC 2c1080e5
	strh     r8, [r0, #0x24]          ; 0225EBD0 b482c0e1
	str      r8, [r0, #0x7c]          ; 0225EBD4 7c8080e5
	str      r8, [r0, #0x34]          ; 0225EBD8 348080e5
	; ptr 0x02263860
	ldr      r7, [pc, #0xd4]          ; 0225EBDC d4709fe5
	str      r0, [r4]                 ; 0225EBE0 000084e5
	ldr      r0, [r7, #0x10]          ; 0225EBE4 100097e5
	cmp      r0, #2                   ; 0225EBE8 020050e3
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225EBEC f88fbdc8
	mov      r1, #0xc                 ; 0225EBF0 0c10a0e3
	; ptr 0x022637D2
	ldr      r6, [pc, #0xc0]          ; 0225EBF4 c0609fe5
	; ptr 0x022637DE
	ldr      r5, [pc, #0xc0]          ; 0225EBF8 c0509fe5
	; ptr 0x022637CC
	ldr      r4, [pc, #0xc0]          ; 0225EBFC c0409fe5
	; ptr 0x02263814
	ldr      lr, [pc, #0xc0]          ; 0225EC00 c0e09fe5
	; ptr 0x022637EA
	ldr      ip, [pc, #0xc0]          ; 0225EC04 c0c09fe5
	; ptr 0x02263834
	ldr      r3, [pc, #0xc0]          ; 0225EC08 c0309fe5
	mov      r0, r1                   ; 0225EC0C 0100a0e1
	mov      r2, #0x14                ; 0225EC10 1420a0e3
.loc_0225EC14:
	mla      sb, r8, r2, r7           ; 0225EC14 987229e0
	ldr      sl, [sb, #4]             ; 0225EC18 04a099e5
	add      r8, r8, #1               ; 0225EC1C 018088e2
	cmp      sl, #0                   ; 0225EC20 00005ae3
	ldreq    sl, [sb, #0x10]          ; 0225EC24 10a09905
	mlaeq    fp, sl, r1, r6           ; 0225EC28 9a612b00
	streq    fp, [sb, #0x10]          ; 0225EC2C 10b08905
	ldr      sl, [sb, #4]             ; 0225EC30 04a099e5
	cmp      sl, #1                   ; 0225EC34 01005ae3
	ldreq    sl, [sb, #0x10]          ; 0225EC38 10a09905
	mlaeq    fp, sl, r0, r5           ; 0225EC3C 9a502b00
	streq    fp, [sb, #0x10]          ; 0225EC40 10b08905
	ldr      sl, [sb, #4]             ; 0225EC44 04a099e5
	cmp      sl, #2                   ; 0225EC48 02005ae3
	ldreq    fp, [sb, #0x10]          ; 0225EC4C 10b09905
	moveq    sl, #6                   ; 0225EC50 06a0a003
	mlaeq    sl, fp, sl, r4           ; 0225EC54 9b4a2a00
	streq    sl, [sb, #0x10]          ; 0225EC58 10a08905
	ldr      sl, [sb, #4]             ; 0225EC5C 04a099e5
	cmp      sl, #3                   ; 0225EC60 03005ae3
	ldreq    sl, [sb, #0x10]          ; 0225EC64 10a09905
	addeq    sl, lr, sl, lsl #4       ; 0225EC68 0aa28e00
	streq    sl, [sb, #0x10]          ; 0225EC6C 10a08905
	ldr      sl, [sb, #4]             ; 0225EC70 04a099e5
	cmp      sl, #4                   ; 0225EC74 04005ae3
	ldreq    fp, [sb, #0x10]          ; 0225EC78 10b09905
	moveq    sl, #0x12                ; 0225EC7C 12a0a003
	mlaeq    sl, fp, sl, ip           ; 0225EC80 9bca2a00
	streq    sl, [sb, #0x10]          ; 0225EC84 10a08905
	ldr      sl, [sb, #4]             ; 0225EC88 04a099e5
	cmp      sl, #5                   ; 0225EC8C 05005ae3
	ldreq    fp, [sb, #0x10]          ; 0225EC90 10b09905
	moveq    sl, #0x16                ; 0225EC94 16a0a003
	mlaeq    sl, fp, sl, r3           ; 0225EC98 9b3a2a00
	streq    sl, [sb, #0x10]          ; 0225EC9C 10a08905
	cmp      r8, #8                   ; 0225ECA0 080058e3
	blt      .loc_0225EC14            ; 0225ECA4 daffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225ECA8 f88fbde8
	.word    0x02263EA8          ; 0225ECAC
	; func pointer -> Sub_0225ECD4
	.word    0x0225ECD4          ; 0225ECB0
	; func pointer -> Sub_0225EE34
	.word    0x0225EE34          ; 0225ECB4
	.word    0x02263860          ; 0225ECB8
	.word    0x022637D2          ; 0225ECBC
	.word    0x022637DE          ; 0225ECC0
	.word    0x022637CC          ; 0225ECC4
	.word    0x02263814          ; 0225ECC8
	.word    0x022637EA          ; 0225ECCC
	.word    0x02263834          ; 0225ECD0


Sub_0225ECD4::
; General logic (not yet identified)
; arm at 0x0225ECD4, 0x160 bytes
; calls: Sub_022565A0, Memcpy_022530A4, Sub_0225EE54, Sub_02257520
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225ECD4 38402de9
	bl       TaskGetCurrent           ; 0225ECD8 1869f8eb
	mov      r4, r0                   ; 0225ECDC 0040a0e1
	ldr      r0, [r4, #0x34]          ; 0225ECE0 340094e5
	add      r0, r0, #1               ; 0225ECE4 010080e2
	str      r0, [r4, #0x34]          ; 0225ECE8 340084e5
	ldrsh    r0, [r4, #0x24]          ; 0225ECEC f402d4e1
	cmp      r0, #0                   ; 0225ECF0 000050e3
	beq      .loc_0225ED0C            ; 0225ECF4 0400000a
	sub      r0, r0, #1               ; 0225ECF8 010040e2
	strh     r0, [r4, #0x24]          ; 0225ECFC b402c4e1
	ldrsh    r0, [r4, #0x24]          ; 0225ED00 f402d4e1
	cmp      r0, #0                   ; 0225ED04 000050e3
	popne    {r3, r4, r5, pc}         ; 0225ED08 3880bd18
.loc_0225ED0C:
	ldrsh    r1, [r4, #0x20]          ; 0225ED0C f012d4e1
	ldr      r0, [pc, #0x114]         ; 0225ED10 14019fe5
	cmp      r1, r0                   ; 0225ED14 000051e1
	beq      .loc_0225ED24            ; 0225ED18 0100000a
	cmp      r1, #0x190               ; 0225ED1C 190e51e3
	bne      .loc_0225ED40            ; 0225ED20 0600001a
.loc_0225ED24:
	ldr      r0, [r4, #0x1c]          ; 0225ED24 1c0094e5
	tst      r0, #1                   ; 0225ED28 010010e3
	movne    r0, #0xc8                ; 0225ED2C c800a013
	strhne   r0, [r4, #0x22]          ; 0225ED30 b202c411
	ldrne    r0, [r4, #0x1c]          ; 0225ED34 1c009415
	bicne    r0, r0, #1               ; 0225ED38 0100c013
	strne    r0, [r4, #0x1c]          ; 0225ED3C 1c008415
.loc_0225ED40:
	ldrsh    r1, [r4, #0x22]          ; 0225ED40 f212d4e1
	mvn      r0, #0                   ; 0225ED44 0000e0e3
	cmp      r1, r0                   ; 0225ED48 000051e1
	strhne   r1, [r4, #0x20]          ; 0225ED4C b012c411
	strhne   r0, [r4, #0x22]          ; 0225ED50 b202c411
	ldrsh    r2, [r4, #0x20]          ; 0225ED54 f022d4e1
	cmp      r2, #0x190               ; 0225ED58 190e52e3
	bgt      .loc_0225ED84            ; 0225ED5C 080000ca
	bge      .loc_0225EDF0            ; 0225ED60 220000aa
	cmp      r2, #0                   ; 0225ED64 000052e3
	bgt      .loc_0225ED74            ; 0225ED68 010000ca
	beq      .loc_0225EDBC            ; 0225ED6C 1200000a
	pop      {r3, r4, r5, pc}         ; 0225ED70 3880bde8
.loc_0225ED74:
	cmp      r2, #0xc8                ; 0225ED74 c80052e3
	moveq    r0, #0x190               ; 0225ED78 190ea003
	strheq   r0, [r4, #0x22]          ; 0225ED7C b202c401
	pop      {r3, r4, r5, pc}         ; 0225ED80 3880bde8
.loc_0225ED84:
	cmp      r2, #0x258               ; 0225ED84 960f52e3
	bgt      .loc_0225ED94            ; 0225ED88 010000ca
	beq      .loc_0225EDFC            ; 0225ED8C 1a00000a
	pop      {r3, r4, r5, pc}         ; 0225ED90 3880bde8
.loc_0225ED94:
	ldr      r1, [pc, #0x94]          ; 0225ED94 94109fe5
	cmp      r2, r1                   ; 0225ED98 010052e1
	popgt    {r3, r4, r5, pc}         ; 0225ED9C 3880bdc8
	sub      r0, r1, #1               ; 0225EDA0 010041e2
	cmp      r2, r0                   ; 0225EDA4 000052e1
	poplt    {r3, r4, r5, pc}         ; 0225EDA8 3880bdb8
	popeq    {r3, r4, r5, pc}         ; 0225EDAC 3880bd08
	cmp      r2, r1                   ; 0225EDB0 010052e1
	beq      .loc_0225EE20            ; 0225EDB4 1900000a
	pop      {r3, r4, r5, pc}         ; 0225EDB8 3880bde8
.loc_0225EDBC:
	mov      r0, #0x20                ; 0225EDBC 2000a0e3
	bl       Sub_022565A0             ; 0225EDC0 f6ddffeb
	str      r0, [r4, #0x38]          ; 0225EDC4 380084e5
	mov      r0, #0x9b                ; 0225EDC8 9b00a0e3
	mov      r5, #0x20000000          ; 0225EDCC 0252a0e3
	bl       EventFlagTest            ; 0225EDD0 c138f9eb
	cmp      r0, #0                   ; 0225EDD4 000050e3
	orrne    r5, r5, #0x40000000      ; 0225EDD8 01518513
	mov      r0, r5                   ; 0225EDDC 0500a0e1
	bl       Memcpy_022530A4          ; 0225EDE0 afd0ffeb
	ldr      r0, [pc, #0x40]          ; 0225EDE4 40009fe5
	strh     r0, [r4, #0x22]          ; 0225EDE8 b202c4e1
	pop      {r3, r4, r5, pc}         ; 0225EDEC 3880bde8
.loc_0225EDF0:
	mov      r0, r4                   ; 0225EDF0 0400a0e1
	bl       Sub_0225EE54             ; 0225EDF4 160000eb
	pop      {r3, r4, r5, pc}         ; 0225EDF8 3880bde8
.loc_0225EDFC:
	bl       Sub_02257520             ; 0225EDFC c7e1ffeb
	cmp      r0, #0                   ; 0225EE00 000050e3
	popeq    {r3, r4, r5, pc}         ; 0225EE04 3880bd08
	ldr      r1, [r4, #0x1c]          ; 0225EE08 1c1094e5
	mov      r0, #0x190               ; 0225EE0C 190ea0e3
	bic      r1, r1, #4               ; 0225EE10 0410c1e3
	str      r1, [r4, #0x1c]          ; 0225EE14 1c1084e5
	strh     r0, [r4, #0x22]          ; 0225EE18 b202c4e1
	pop      {r3, r4, r5, pc}         ; 0225EE1C 3880bde8
.loc_0225EE20:
	mov      r0, r4                   ; 0225EE20 0400a0e1
	bl       TaskDelete               ; 0225EE24 bb68f8eb
	pop      {r3, r4, r5, pc}         ; 0225EE28 3880bde8
	.word    0x0000270F          ; 0225EE2C
	.word    0x00002710          ; 0225EE30


Sub_0225EE34::
; General logic (not yet identified)
; arm at 0x0225EE34, 0x20 bytes
; calls: Sub_0225F0AC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EE34 08402de9
	bl       TaskGetCurrent           ; 0225EE38 c068f8eb
	bl       Sub_0225F0AC             ; 0225EE3C 9a0000eb
	ldr      r0, [pc, #8]             ; 0225EE40 08009fe5
	mov      r1, #0                   ; 0225EE44 0010a0e3
	str      r1, [r0]                 ; 0225EE48 001080e5
	pop      {r3, pc}                 ; 0225EE4C 0880bde8
	.word    0x02263EA8          ; 0225EE50


Sub_0225EE54::
; General logic (not yet identified)
; arm at 0x0225EE54, 0xA4 bytes
; calls: Sub_022538E8, Sub_0225F334, Sub_0225F50C, Sub_0225F7B8, Sub_0225FA1C, Sub_0225FFDC, Ov0TouchUpdate
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225EE54 10402de9
	mov      r4, r0                   ; 0225EE58 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 0225EE5C 1c0094e5
	tst      r0, #4                   ; 0225EE60 040010e3
	popne    {r4, pc}                 ; 0225EE64 1080bd18
	bl       Sub_022538E8             ; 0225EE68 9ed2ffeb
	cmp      r0, #0                   ; 0225EE6C 000050e3
	ldr      r0, [r4, #0x1c]          ; 0225EE70 1c0094e5
	orrne    r0, r0, #8               ; 0225EE74 08008013
	biceq    r0, r0, #8               ; 0225EE78 0800c003
	str      r0, [r4, #0x1c]          ; 0225EE7C 1c0084e5
	ldr      r0, [r4, #0x2c]          ; 0225EE80 2c0094e5
	add      r0, r0, #1               ; 0225EE84 010080e2
	cmp      r0, #6                   ; 0225EE88 060050e3
	addls    pc, pc, r0, lsl #2       ; 0225EE8C 00f18f90
	pop      {r4, pc}                 ; 0225EE90 1080bde8
.loc_0225EE94:
	pop      {r4, pc}                 ; 0225EE94 1080bde8
.loc_0225EE98:
	b        .loc_0225EEC8            ; 0225EE98 0a0000ea
.loc_0225EE9C:
	b        .loc_0225EEBC            ; 0225EE9C 060000ea
.loc_0225EEA0:
	b        .loc_0225EEB0            ; 0225EEA0 020000ea
.loc_0225EEA4:
	b        .loc_0225EED4            ; 0225EEA4 0a0000ea
.loc_0225EEA8:
	b        .loc_0225EEE0            ; 0225EEA8 0c0000ea
.loc_0225EEAC:
	b        .loc_0225EEEC            ; 0225EEAC 0e0000ea
.loc_0225EEB0:
	mov      r0, r4                   ; 0225EEB0 0400a0e1
	bl       Sub_0225F334             ; 0225EEB4 1e0100eb
	pop      {r4, pc}                 ; 0225EEB8 1080bde8
.loc_0225EEBC:
	mov      r0, r4                   ; 0225EEBC 0400a0e1
	bl       Sub_0225F50C             ; 0225EEC0 910100eb
	pop      {r4, pc}                 ; 0225EEC4 1080bde8
.loc_0225EEC8:
	mov      r0, r4                   ; 0225EEC8 0400a0e1
	bl       Sub_0225F7B8             ; 0225EECC 390200eb
	pop      {r4, pc}                 ; 0225EED0 1080bde8
.loc_0225EED4:
	mov      r0, r4                   ; 0225EED4 0400a0e1
	bl       Sub_0225FA1C             ; 0225EED8 cf0200eb
	pop      {r4, pc}                 ; 0225EEDC 1080bde8
.loc_0225EEE0:
	mov      r0, r4                   ; 0225EEE0 0400a0e1
	bl       Sub_0225FFDC             ; 0225EEE4 3c0400eb
	pop      {r4, pc}                 ; 0225EEE8 1080bde8
.loc_0225EEEC:
	mov      r0, r4                   ; 0225EEEC 0400a0e1
	bl       Ov0TouchUpdate           ; 0225EEF0 850500eb
	pop      {r4, pc}                 ; 0225EEF4 1080bde8


Sub_0225EEF8::
; Leaf function (calls nothing)
; arm at 0x0225EEF8, 0xCC bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225EEF8 f0412de9
	sub      sp, sp, #0x28            ; 0225EEFC 28d04de2
	ldr      r0, [pc, #0xb0]          ; 0225EF00 b0009fe5
	ldr      r4, [r0]                 ; 0225EF04 004090e5
	cmp      r4, #0                   ; 0225EF08 000054e3
	addeq    sp, sp, #0x28            ; 0225EF0C 28d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0225EF10 f081bd08
	ldr      r0, [r4, #0x1c]          ; 0225EF14 1c0094e5
	tst      r0, #0x10                ; 0225EF18 100010e3
	addne    sp, sp, #0x28            ; 0225EF1C 28d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0225EF20 f081bd18
	ldr      r1, [pc, #0x90]          ; 0225EF24 90109fe5
	mov      r2, #0x21                ; 0225EF28 2120a0e3
	mov      r0, #9                   ; 0225EF2C 0900a0e3
	mov      r5, #0                   ; 0225EF30 0050a0e3
	str      r2, [sp, #4]             ; 0225EF34 04208de5
	ldr      r7, [pc, #0x80]          ; 0225EF38 80709fe5
	strb     r0, [sp, #0x1c]          ; 0225EF3C 1c00cde5
	mov      r6, #2                   ; 0225EF40 0260a0e3
	add      r8, sp, #4               ; 0225EF44 04808de2
	str      r1, [sp, #8]             ; 0225EF48 08108de5
	str      r1, [sp, #0xc]           ; 0225EF4C 0c108de5
	mov      r0, r7                   ; 0225EF50 0700a0e1
	mov      r1, r6                   ; 0225EF54 0610a0e1
	mov      r2, r5                   ; 0225EF58 0520a0e1
	mov      r3, r5                   ; 0225EF5C 0530a0e1
	str      r8, [sp]                 ; 0225EF60 00808de5
	bl       ObjCreate                ; 0225EF64 9096f8eb
	str      r0, [r4, #0x80]          ; 0225EF68 800084e5
	mov      r1, r6                   ; 0225EF6C 0610a0e1
	mov      r2, r5                   ; 0225EF70 0520a0e1
	mov      r3, r5                   ; 0225EF74 0530a0e1
	str      r8, [sp]                 ; 0225EF78 00808de5
	add      r0, r7, #0x11            ; 0225EF7C 110087e2
	bl       ObjCreate                ; 0225EF80 8996f8eb
	str      r0, [r4, #0x94]          ; 0225EF84 940084e5
	mov      r1, r6                   ; 0225EF88 0610a0e1
	mov      r2, r5                   ; 0225EF8C 0520a0e1
	str      r8, [sp]                 ; 0225EF90 00808de5
	mov      r3, r5                   ; 0225EF94 0530a0e1
	sub      r0, r7, #0xb             ; 0225EF98 0b0047e2
	bl       ObjCreate                ; 0225EF9C 8296f8eb
	str      r0, [r4, #0x84]          ; 0225EFA0 840084e5
	ldr      r0, [r4, #0x1c]          ; 0225EFA4 1c0094e5
	orr      r0, r0, #0x10            ; 0225EFA8 100080e3
	str      r0, [r4, #0x1c]          ; 0225EFAC 1c0084e5
	add      sp, sp, #0x28            ; 0225EFB0 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0225EFB4 f081bde8
	.word    0x02263EA8          ; 0225EFB8
	.word    0x000003E7          ; 0225EFBC
	.word    0x000009AE          ; 0225EFC0


Sub_0225EFC4::
; General logic (not yet identified)
; arm at 0x0225EFC4, 0xE8 bytes
; calls: Sub_02260920, Sub_0226090C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225EFC4 f8402de9
	sub      sp, sp, #0x28            ; 0225EFC8 28d04de2
	ldr      r0, [pc, #0xcc]          ; 0225EFCC cc009fe5
	ldr      r4, [r0]                 ; 0225EFD0 004090e5
	cmp      r4, #0                   ; 0225EFD4 000054e3
	addeq    sp, sp, #0x28            ; 0225EFD8 28d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0225EFDC f880bd08
	ldr      r0, [r4, #0x1c]          ; 0225EFE0 1c0094e5
	tst      r0, #0x20                ; 0225EFE4 200010e3
	addne    sp, sp, #0x28            ; 0225EFE8 28d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 0225EFEC f880bd18
	ldr      r2, [pc, #0xac]          ; 0225EFF0 ac209fe5
	mov      r3, #0x21                ; 0225EFF4 2130a0e3
	mov      r1, #9                   ; 0225EFF8 0910a0e3
	mov      r0, #5                   ; 0225EFFC 0500a0e3
	str      r3, [sp, #4]             ; 0225F000 04308de5
	str      r2, [sp, #8]             ; 0225F004 08208de5
	str      r2, [sp, #0xc]           ; 0225F008 0c208de5
	strb     r1, [sp, #0x1c]          ; 0225F00C 1c10cde5
	bl       Sub_02260920             ; 0225F010 420600eb
	bl       Sub_0226090C             ; 0225F014 3c0600eb
	mov      r5, #0                   ; 0225F018 0050a0e3
	add      r7, sp, #4               ; 0225F01C 04708de2
	str      r7, [sp]                 ; 0225F020 00708de5
	ldr      r0, [r0, #0x10]          ; 0225F024 100090e5
	mov      r6, #2                   ; 0225F028 0260a0e3
	ldrsh    r0, [r0, #0x14]          ; 0225F02C f401d0e1
	mov      r1, r6                   ; 0225F030 0610a0e1
	mov      r2, r5                   ; 0225F034 0520a0e1
	mov      r3, r5                   ; 0225F038 0530a0e1
	bl       ObjCreate                ; 0225F03C 5a96f8eb
	str      r0, [r4, #0x90]          ; 0225F040 900084e5
	ldr      r0, [pc, #0x5c]          ; 0225F044 5c009fe5
	str      r7, [sp]                 ; 0225F048 00708de5
	mov      r1, r6                   ; 0225F04C 0610a0e1
	mov      r2, r5                   ; 0225F050 0520a0e1
	mov      r3, r5                   ; 0225F054 0530a0e1
	bl       ObjCreate                ; 0225F058 5396f8eb
	str      r0, [r4, #0x8c]          ; 0225F05C 8c0084e5
	mov      r0, #3                   ; 0225F060 0300a0e3
	bl       Sub_02260920             ; 0225F064 2d0600eb
	bl       Sub_0226090C             ; 0225F068 270600eb
	str      r7, [sp]                 ; 0225F06C 00708de5
	ldr      r0, [r0, #0x10]          ; 0225F070 100090e5
	mov      r1, r6                   ; 0225F074 0610a0e1
	ldrsh    r0, [r0, #0xe]           ; 0225F078 fe00d0e1
	mov      r2, r5                   ; 0225F07C 0520a0e1
	mov      r3, r5                   ; 0225F080 0530a0e1
	bl       ObjCreate                ; 0225F084 4896f8eb
	str      r0, [r4, #0x88]          ; 0225F088 880084e5
	ldr      r0, [r4, #0x1c]          ; 0225F08C 1c0094e5
	orr      r0, r0, #0x20            ; 0225F090 200080e3
	str      r0, [r4, #0x1c]          ; 0225F094 1c0084e5
	add      sp, sp, #0x28            ; 0225F098 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0225F09C f880bde8
	.word    0x02263EA8          ; 0225F0A0
	.word    0x000003E7          ; 0225F0A4
	.word    0x000009AA          ; 0225F0A8


Sub_0225F0AC::
; Leaf function (calls nothing)
; arm at 0x0225F0AC, 0x9C bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0225F0AC 10402de9
	ldr      r0, [pc, #0x8c]          ; 0225F0B0 8c009fe5
	ldr      r4, [r0]                 ; 0225F0B4 004090e5
	cmp      r4, #0                   ; 0225F0B8 000054e3
	popeq    {r4, pc}                 ; 0225F0BC 1080bd08
	ldr      r0, [r4, #0x1c]          ; 0225F0C0 1c0094e5
	tst      r0, #0x10                ; 0225F0C4 100010e3
	beq      .loc_0225F100            ; 0225F0C8 0c00000a
	ldr      r0, [r4, #0x80]          ; 0225F0CC 800094e5
	bl       ObjDestroy               ; 0225F0D0 3397f8eb
	ldr      r0, [r4, #0x94]          ; 0225F0D4 940094e5
	bl       ObjDestroy               ; 0225F0D8 3197f8eb
	ldr      r0, [r4, #0x84]          ; 0225F0DC 840094e5
	bl       ObjDestroy               ; 0225F0E0 2f97f8eb
	mvn      r0, #0                   ; 0225F0E4 0000e0e3
	str      r0, [r4, #0x80]          ; 0225F0E8 800084e5
	str      r0, [r4, #0x94]          ; 0225F0EC 940084e5
	str      r0, [r4, #0x84]          ; 0225F0F0 840084e5
	ldr      r0, [r4, #0x1c]          ; 0225F0F4 1c0094e5
	bic      r0, r0, #0x10            ; 0225F0F8 1000c0e3
	str      r0, [r4, #0x1c]          ; 0225F0FC 1c0084e5
.loc_0225F100:
	ldr      r0, [r4, #0x1c]          ; 0225F100 1c0094e5
	tst      r0, #0x20                ; 0225F104 200010e3
	popeq    {r4, pc}                 ; 0225F108 1080bd08
	ldr      r0, [r4, #0x88]          ; 0225F10C 880094e5
	bl       ObjDestroy               ; 0225F110 2397f8eb
	ldr      r0, [r4, #0x8c]          ; 0225F114 8c0094e5
	bl       ObjDestroy               ; 0225F118 2197f8eb
	ldr      r0, [r4, #0x90]          ; 0225F11C 900094e5
	bl       ObjDestroy               ; 0225F120 1f97f8eb
	mvn      r0, #0                   ; 0225F124 0000e0e3
	str      r0, [r4, #0x88]          ; 0225F128 880084e5
	str      r0, [r4, #0x8c]          ; 0225F12C 8c0084e5
	str      r0, [r4, #0x90]          ; 0225F130 900084e5
	ldr      r0, [r4, #0x1c]          ; 0225F134 1c0094e5
	bic      r0, r0, #0x20            ; 0225F138 2000c0e3
	str      r0, [r4, #0x1c]          ; 0225F13C 1c0084e5
	pop      {r4, pc}                 ; 0225F140 1080bde8
	.word    0x02263EA8          ; 0225F144


Sub_0225F148::
; Leaf function (calls nothing)
; arm at 0x0225F148, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225F148 14009fe5
	ldr      r1, [r0]                 ; 0225F14C 001090e5
	cmp      r1, #0                   ; 0225F150 000051e3
	ldrne    r0, [r1, #0x1c]          ; 0225F154 1c009115
	orrne    r0, r0, #1               ; 0225F158 01008013
	strne    r0, [r1, #0x1c]          ; 0225F15C 1c008115
	bx       lr                       ; 0225F160 1eff2fe1
	.word    0x02263EA8          ; 0225F164


Sub_0225F168::
; Leaf function (calls nothing)
; arm at 0x0225F168, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 0225F168 20009fe5
	ldr      r0, [r0]                 ; 0225F16C 000090e5
	cmp      r0, #0                   ; 0225F170 000050e3
	moveq    r0, #0                   ; 0225F174 0000a003
	bxeq     lr                       ; 0225F178 1eff2f01
	ldrsh    r0, [r0, #0x20]          ; 0225F17C f002d0e1
	cmp      r0, #0x190               ; 0225F180 190e50e3
	moveq    r0, #1                   ; 0225F184 0100a003
	movne    r0, #0                   ; 0225F188 0000a013
	bx       lr                       ; 0225F18C 1eff2fe1
	.word    0x02263EA8          ; 0225F190


Sub_0225F194::
; Leaf function (calls nothing)
; arm at 0x0225F194, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0225F194 10009fe5
	ldr      r1, [r0]                 ; 0225F198 001090e5
	cmp      r1, #0                   ; 0225F19C 000051e3
	ldrne    r0, [pc, #8]             ; 0225F1A0 08009f15
	strhne   r0, [r1, #0x22]          ; 0225F1A4 b202c111
	bx       lr                       ; 0225F1A8 1eff2fe1
	.word    0x02263EA8          ; 0225F1AC
	.word    0x00002710          ; 0225F1B0


Sub_0225F1B4::
; Leaf function (calls nothing)
; arm at 0x0225F1B4, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0225F1B4 10009fe5
	ldr      r0, [r0]                 ; 0225F1B8 000090e5
	cmp      r0, #0                   ; 0225F1BC 000050e3
	moveq    r0, #1                   ; 0225F1C0 0100a003
	movne    r0, #0                   ; 0225F1C4 0000a013
	bx       lr                       ; 0225F1C8 1eff2fe1
	.word    0x02263EA8          ; 0225F1CC


Sub_0225F1D0::
; General logic (not yet identified)
; arm at 0x0225F1D0, 0xBC bytes
; calls: Sub_0226090C, Thunk_0225F304, Sub_0225F4C4, Sub_0225F768, Sub_0225F9D0, Sub_0225FF90, Sub_02260494, Sub_022559D4 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225F1D0 38402de9
	ldr      r1, [pc, #0xac]          ; 0225F1D4 ac109fe5
	mov      r5, r0                   ; 0225F1D8 0050a0e1
	ldr      r4, [r1]                 ; 0225F1DC 004091e5
	cmp      r4, #0                   ; 0225F1E0 000054e3
	ldrne    r1, [r4, #0x28]          ; 0225F1E4 28109415
	cmpne    r1, r5                   ; 0225F1E8 05005111
	popeq    {r3, r4, r5, pc}         ; 0225F1EC 3880bd08
	bl       Sub_0226090C             ; 0225F1F0 c50500eb
	str      r5, [r4, #0x28]          ; 0225F1F4 285084e5
	ldr      r1, [r0, #4]             ; 0225F1F8 041090e5
	str      r1, [r4, #0x2c]          ; 0225F1FC 2c1084e5
	str      r0, [r4, #0x30]          ; 0225F200 300084e5
	cmp      r1, #5                   ; 0225F204 050051e3
	addls    pc, pc, r1, lsl #2       ; 0225F208 01f18f90
	b        .loc_0225F26C            ; 0225F20C 160000ea
.loc_0225F210:
	b        .loc_0225F240            ; 0225F210 0a0000ea
.loc_0225F214:
	b        .loc_0225F234            ; 0225F214 060000ea
.loc_0225F218:
	b        .loc_0225F228            ; 0225F218 020000ea
.loc_0225F21C:
	b        .loc_0225F24C            ; 0225F21C 0a0000ea
.loc_0225F220:
	b        .loc_0225F258            ; 0225F220 0c0000ea
.loc_0225F224:
	b        .loc_0225F264            ; 0225F224 0e0000ea
.loc_0225F228:
	mov      r0, r4                   ; 0225F228 0400a0e1
	bl       Thunk_0225F304           ; 0225F22C 340000eb
	b        .loc_0225F26C            ; 0225F230 0d0000ea
.loc_0225F234:
	mov      r0, r4                   ; 0225F234 0400a0e1
	bl       Sub_0225F4C4             ; 0225F238 a10000eb
	b        .loc_0225F26C            ; 0225F23C 0a0000ea
.loc_0225F240:
	mov      r0, r4                   ; 0225F240 0400a0e1
	bl       Sub_0225F768             ; 0225F244 470100eb
	b        .loc_0225F26C            ; 0225F248 070000ea
.loc_0225F24C:
	mov      r0, r4                   ; 0225F24C 0400a0e1
	bl       Sub_0225F9D0             ; 0225F250 de0100eb
	b        .loc_0225F26C            ; 0225F254 040000ea
.loc_0225F258:
	mov      r0, r4                   ; 0225F258 0400a0e1
	bl       Sub_0225FF90             ; 0225F25C 4b0300eb
	b        .loc_0225F26C            ; 0225F260 010000ea
.loc_0225F264:
	mov      r0, r4                   ; 0225F264 0400a0e1
	bl       Sub_02260494             ; 0225F268 890400eb
.loc_0225F26C:
	bl       Sub_022559D4             ; 0225F26C d8d9ffeb
	mvn      r0, #0                   ; 0225F270 0000e0e3
	mov      r1, r0                   ; 0225F274 0010a0e1
	mov      r2, r0                   ; 0225F278 0020a0e1
	mov      r3, r0                   ; 0225F27C 0030a0e1
	bl       Sub_022562E8             ; 0225F280 18dcffeb
	pop      {r3, r4, r5, pc}         ; 0225F284 3880bde8
	.word    0x02263EA8          ; 0225F288


Sub_0225F28C::
; General logic (not yet identified)
; arm at 0x0225F28C, 0x58 bytes
; calls: Sub_0225F310, Sub_0225F4DC, Sub_0225F77C, Sub_0225F9F8, Sub_0225FFA4, Sub_022604B4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225F28C 10402de9
	ldr      r4, [pc, #0x48]          ; 0225F290 48409fe5
	ldr      r0, [r4]                 ; 0225F294 000094e5
	cmp      r0, #0                   ; 0225F298 000050e3
	popeq    {r4, pc}                 ; 0225F29C 1080bd08
	bl       Sub_0225F310             ; 0225F2A0 1a0000eb
	ldr      r0, [r4]                 ; 0225F2A4 000094e5
	bl       Sub_0225F4DC             ; 0225F2A8 8b0000eb
	ldr      r0, [r4]                 ; 0225F2AC 000094e5
	bl       Sub_0225F77C             ; 0225F2B0 310100eb
	ldr      r0, [r4]                 ; 0225F2B4 000094e5
	bl       Sub_0225F9F8             ; 0225F2B8 ce0100eb
	ldr      r0, [r4]                 ; 0225F2BC 000094e5
	bl       Sub_0225FFA4             ; 0225F2C0 370300eb
	ldr      r0, [r4]                 ; 0225F2C4 000094e5
	bl       Sub_022604B4             ; 0225F2C8 790400eb
	ldr      r1, [r4]                 ; 0225F2CC 001094e5
	ldr      r0, [r1, #0x1c]          ; 0225F2D0 1c0091e5
	orr      r0, r0, #4               ; 0225F2D4 040080e3
	str      r0, [r1, #0x1c]          ; 0225F2D8 1c0081e5
	pop      {r4, pc}                 ; 0225F2DC 1080bde8
	.word    0x02263EA8          ; 0225F2E0


Sub_0225F2E4::
; Leaf function (calls nothing)
; arm at 0x0225F2E4, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225F2E4 14009fe5
	ldr      r1, [r0]                 ; 0225F2E8 001090e5
	cmp      r1, #0                   ; 0225F2EC 000051e3
	ldrne    r0, [r1, #0x1c]          ; 0225F2F0 1c009115
	bicne    r0, r0, #4               ; 0225F2F4 0400c013
	strne    r0, [r1, #0x1c]          ; 0225F2F8 1c008115
	bx       lr                       ; 0225F2FC 1eff2fe1
	.word    0x02263EA8          ; 0225F300


Thunk_0225F304::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225F304, 0xC bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 0225F304 0010a0e3
	str      r1, [r0, #0x44]          ; 0225F308 441080e5
	bx       lr                       ; 0225F30C 1eff2fe1


Sub_0225F310::
; Leaf function (calls nothing)
; arm at 0x0225F310, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225F310 08402de9
	ldr      r0, [r0, #0x80]          ; 0225F314 800090e5
	mvn      r2, #0                   ; 0225F318 0020e0e3
	cmp      r0, r2                   ; 0225F31C 020050e1
	popeq    {r3, pc}                 ; 0225F320 0880bd08
	add      r1, r2, #0x3e8           ; 0225F324 fa1f82e2
	add      r2, r2, #0x3e8           ; 0225F328 fa2f82e2
	bl       ObjSetPosition           ; 0225F32C cc96f8eb
	pop      {r3, pc}                 ; 0225F330 0880bde8


Sub_0225F334::
; Contains a loop
; arm at 0x0225F334, 0x190 bytes
; calls: Sub_02256FAC, Sub_022562E8, Sub_022588F0, Sub_02259898, Sub_022582B0, Sub_0225756C, Sub_022559BC, Sub_0225C4A4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0225F334 f0432de9
	sub      sp, sp, #0x14            ; 0225F338 14d04de2
	mov      r8, r0                   ; 0225F33C 0080a0e1
	bl       Thunk_0207B370           ; 0225F340 0a70f8eb
	cmp      r0, #0                   ; 0225F344 000050e3
	addeq    sp, sp, #0x14            ; 0225F348 14d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 0225F34C f083bd08
	ldr      r0, [r8, #0x1c]          ; 0225F350 1c0098e5
	tst      r0, #8                   ; 0225F354 080010e3
	addne    sp, sp, #0x14            ; 0225F358 14d08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0225F35C f083bd18
	ldr      r1, [r8, #0x44]          ; 0225F360 441098e5
	ldr      r0, [r8, #0x34]          ; 0225F364 340098e5
	cmp      r1, r0                   ; 0225F368 000051e1
	addgt    sp, sp, #0x14            ; 0225F36C 14d08dc2
	popgt    {r4, r5, r6, r7, r8, sb, pc} ; 0225F370 f083bdc8
	mvn      r6, #0                   ; 0225F374 0060e0e3
	bl       TouchGetX                ; 0225F378 0c70f8eb
	mov      r5, r0                   ; 0225F37C 0050a0e1
	bl       TouchGetY                ; 0225F380 0e70f8eb
	mov      r4, r0                   ; 0225F384 0040a0e1
	add      r2, sp, #0x10            ; 0225F388 10208de2
	add      r3, sp, #0xc             ; 0225F38C 0c308de2
	mov      r0, r5                   ; 0225F390 0500a0e1
	mov      r1, r4                   ; 0225F394 0410a0e1
	bl       Sub_02256FAC             ; 0225F398 03dfffeb
	cmp      r0, #0                   ; 0225F39C 000050e3
	beq      .loc_0225F46C            ; 0225F3A0 3100000a
	ldr      r0, [r8, #0x80]          ; 0225F3A4 800098e5
	mov      r1, r5                   ; 0225F3A8 0510a0e1
	mov      r2, r4                   ; 0225F3AC 0420a0e1
	bl       ObjSetPosition           ; 0225F3B0 ab96f8eb
	mov      r6, #0                   ; 0225F3B4 0060a0e3
	ldr      r0, [r8, #0x80]          ; 0225F3B8 800098e5
	mov      r1, r6                   ; 0225F3BC 0610a0e1
	mov      r3, r6                   ; 0225F3C0 0630a0e1
	mov      r2, #1                   ; 0225F3C4 0120a0e3
	bl       ObjSetAnimEx             ; 0225F3C8 d196f8eb
	ldr      r0, [sp, #0x10]          ; 0225F3CC 10009de5
	ldr      r1, [sp, #0xc]           ; 0225F3D0 0c109de5
	mov      r2, #0xd                 ; 0225F3D4 0d20a0e3
	mov      r3, r2                   ; 0225F3D8 0230a0e1
	sub      r0, r0, #6               ; 0225F3DC 060040e2
	sub      r1, r1, #6               ; 0225F3E0 061041e2
	bl       Sub_022562E8             ; 0225F3E4 bfdbffeb
	bl       Sub_022588F0             ; 0225F3E8 40e5ffeb
	mov      r7, #6                   ; 0225F3EC 0670a0e3
	mov      sb, #0x80                ; 0225F3F0 8090a0e3
	add      r5, sp, #4               ; 0225F3F4 04508de2
	add      r4, sp, #8               ; 0225F3F8 08408de2
.loc_0225F3FC:
	str      r5, [sp]                 ; 0225F3FC 00508de5
	ldr      r0, [sp, #0x10]          ; 0225F400 10009de5
	ldr      r1, [sp, #0xc]           ; 0225F404 0c109de5
	mov      r2, r7                   ; 0225F408 0720a0e1
	mov      r3, r4                   ; 0225F40C 0430a0e1
	bl       Sub_02259898             ; 0225F410 20e9ffeb
	ldr      r1, [sp, #8]             ; 0225F414 08109de5
	cmp      r1, #2                   ; 0225F418 020051e3
	blt      .loc_0225F458            ; 0225F41C 0d0000ba
	cmp      r1, #0x1b                ; 0225F420 1b0051e3
	bge      .loc_0225F458            ; 0225F424 0b0000aa
	ldr      r2, [sp, #4]             ; 0225F428 04209de5
	cmp      r2, #2                   ; 0225F42C 020052e3
	blt      .loc_0225F458            ; 0225F430 080000ba
	cmp      r2, #0x14                ; 0225F434 140052e3
	bge      .loc_0225F458            ; 0225F438 060000aa
	ldr      r0, [r8, #0x30]          ; 0225F43C 300098e5
	mov      r3, sb                   ; 0225F440 0930a0e1
	ldr      r0, [r0, #0x10]          ; 0225F444 100090e5
	ldrsh    r0, [r0]                 ; 0225F448 f000d0e1
	bl       Sub_022582B0             ; 0225F44C 97e3ffeb
	cmp      r0, #0                   ; 0225F450 000050e3
	addne    r6, r6, #1               ; 0225F454 01608612
.loc_0225F458:
	subs     r7, r7, #1               ; 0225F458 017057e2
	bpl      .loc_0225F3FC            ; 0225F45C e6ffff5a
	cmp      r6, #0                   ; 0225F460 000056e3
	beq      .loc_0225F46C            ; 0225F464 0000000a
	bl       Sub_0225756C             ; 0225F468 3fe0ffeb
.loc_0225F46C:
	cmp      r6, #0                   ; 0225F46C 000056e3
	blt      .loc_0225F48C            ; 0225F470 050000ba
	ldr      r0, [pc, #0x44]          ; 0225F474 44009fe5
	bl       Sub_022559BC             ; 0225F478 4fd9ffeb
	mov      r0, #3                   ; 0225F47C 0300a0e3
	mov      r1, #0x78                ; 0225F480 7810a0e3
	mov      r2, #0                   ; 0225F484 0020a0e3
	bl       Sub_0225C4A4             ; 0225F488 05f4ffeb
.loc_0225F48C:
	ldr      r0, [r8, #0x1c]          ; 0225F48C 1c0098e5
	mov      r2, #0x258               ; 0225F490 962fa0e3
	orr      r1, r0, #4               ; 0225F494 041080e3
	ldr      r0, [r8, #0x30]          ; 0225F498 300098e5
	strh     r2, [r8, #0x22]          ; 0225F49C b222c8e1
	str      r1, [r8, #0x1c]          ; 0225F4A0 1c1088e5
	ldr      r0, [r0, #0x10]          ; 0225F4A4 100090e5
	ldr      r1, [r8, #0x34]          ; 0225F4A8 341098e5
	ldrsh    r0, [r0, #2]             ; 0225F4AC f200d0e1
	add      r0, r1, r0               ; 0225F4B0 000081e0
	str      r0, [r8, #0x44]          ; 0225F4B4 440088e5
	add      sp, sp, #0x14            ; 0225F4B8 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225F4BC f083bde8
	.word    0x00100008          ; 0225F4C0


Sub_0225F4C4::
; Leaf function (calls nothing)
; arm at 0x0225F4C4, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 0225F4C4 0010a0e3
	str      r1, [r0, #0x40]          ; 0225F4C8 401080e5
	str      r1, [r0, #0x44]          ; 0225F4CC 441080e5
	str      r1, [r0, #0x48]          ; 0225F4D0 481080e5
	str      r1, [r0, #0x4c]          ; 0225F4D4 4c1080e5
	bx       lr                       ; 0225F4D8 1eff2fe1


Sub_0225F4DC::
; Leaf function (calls nothing)
; arm at 0x0225F4DC, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225F4DC 10402de9
	mov      r4, r0                   ; 0225F4E0 0040a0e1
	ldr      r0, [r4, #0x94]          ; 0225F4E4 940094e5
	mvn      r2, #0                   ; 0225F4E8 0020e0e3
	cmp      r0, r2                   ; 0225F4EC 020050e1
	popeq    {r4, pc}                 ; 0225F4F0 1080bd08
	add      r1, r2, #0x3e8           ; 0225F4F4 fa1f82e2
	add      r2, r2, #0x3e8           ; 0225F4F8 fa2f82e2
	bl       ObjSetPosition           ; 0225F4FC 5896f8eb
	mov      r0, #0                   ; 0225F500 0000a0e3
	str      r0, [r4, #0x4c]          ; 0225F504 4c0084e5
	pop      {r4, pc}                 ; 0225F508 1080bde8


Sub_0225F50C::
; Contains a loop
; arm at 0x0225F50C, 0x25C bytes
; calls: Sub_02256FAC, Sub_02256F70, Sub_022562E8, Sub_022588F0, Sub_02259898, Sub_022582B0, Sub_0225754C, Sub_0225756C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0225F50C f8472de9
	sub      sp, sp, #0x14            ; 0225F510 14d04de2
	mov      sb, r0                   ; 0225F514 0090a0e1
	bl       TouchGetFlag             ; 0225F518 906ff8eb
	cmp      r0, #0                   ; 0225F51C 000050e3
	beq      .loc_0225F560            ; 0225F520 0e00000a
	ldr      r0, [sb, #0x1c]          ; 0225F524 1c0099e5
	tst      r0, #8                   ; 0225F528 080010e3
	bne      .loc_0225F560            ; 0225F52C 0b00001a
	ldr      r0, [sb, #0x4c]          ; 0225F530 4c0099e5
	cmp      r0, #0                   ; 0225F534 000050e3
	bne      .loc_0225F578            ; 0225F538 0e00001a
	mov      r1, #1                   ; 0225F53C 0110a0e3
	ldr      r0, [sb, #0x30]          ; 0225F540 300099e5
	str      r1, [sb, #0x4c]          ; 0225F544 4c1089e5
	ldr      r0, [r0, #0x10]          ; 0225F548 100090e5
	ldr      r1, [sb, #0x34]          ; 0225F54C 341099e5
	ldrsh    r0, [r0, #8]             ; 0225F550 f800d0e1
	add      r0, r1, r0               ; 0225F554 000081e0
	str      r0, [sb, #0x48]          ; 0225F558 480089e5
	b        .loc_0225F578            ; 0225F55C 050000ea
.loc_0225F560:
	ldr      r1, [pc, #0x1f8]         ; 0225F560 f8119fe5
	ldr      r0, [sb, #0x94]          ; 0225F564 940099e5
	mov      r2, r1                   ; 0225F568 0120a0e1
	bl       ObjSetPosition           ; 0225F56C 3c96f8eb
	mov      r0, #0                   ; 0225F570 0000a0e3
	str      r0, [sb, #0x4c]          ; 0225F574 4c0089e5
.loc_0225F578:
	bl       Thunk_0207B370           ; 0225F578 7c6ff8eb
	cmp      r0, #0                   ; 0225F57C 000050e3
	bne      .loc_0225F5A8            ; 0225F580 0800001a
	ldr      r1, [sb, #0x48]          ; 0225F584 481099e5
	ldr      r0, [sb, #0x34]          ; 0225F588 340099e5
	cmp      r1, r0                   ; 0225F58C 000051e1
	addgt    sp, sp, #0x14            ; 0225F590 14d08dc2
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225F594 f887bdc8
	ldr      r0, [sb, #0x4c]          ; 0225F598 4c0099e5
	cmp      r0, #0                   ; 0225F59C 000050e3
	addeq    sp, sp, #0x14            ; 0225F5A0 14d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225F5A4 f887bd08
.loc_0225F5A8:
	ldr      r0, [sb, #0x1c]          ; 0225F5A8 1c0099e5
	tst      r0, #8                   ; 0225F5AC 080010e3
	addne    sp, sp, #0x14            ; 0225F5B0 14d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225F5B4 f887bd18
	ldr      r1, [sb, #0x44]          ; 0225F5B8 441099e5
	ldr      r0, [sb, #0x34]          ; 0225F5BC 340099e5
	cmp      r1, r0                   ; 0225F5C0 000051e1
	addgt    sp, sp, #0x14            ; 0225F5C4 14d08dc2
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225F5C8 f887bdc8
	mvn      r7, #0                   ; 0225F5CC 0070e0e3
	bl       TouchGetX                ; 0225F5D0 766ff8eb
	mov      r4, r0                   ; 0225F5D4 0040a0e1
	bl       TouchGetY                ; 0225F5D8 786ff8eb
	mov      r1, r0                   ; 0225F5DC 0010a0e1
	add      r2, sp, #0x10            ; 0225F5E0 10208de2
	add      r3, sp, #0xc             ; 0225F5E4 0c308de2
	mov      r0, r4                   ; 0225F5E8 0400a0e1
	bl       Sub_02256FAC             ; 0225F5EC 6edeffeb
	cmp      r0, #0                   ; 0225F5F0 000050e3
	beq      .loc_0225F704            ; 0225F5F4 4200000a
	ldr      r0, [sp, #0x10]          ; 0225F5F8 10009de5
	ldr      r1, [sp, #0xc]           ; 0225F5FC 0c109de5
	add      r2, sp, #8               ; 0225F600 08208de2
	add      r3, sp, #4               ; 0225F604 04308de2
	bl       Sub_02256F70             ; 0225F608 58deffeb
	cmp      r0, #0                   ; 0225F60C 000050e3
	beq      .loc_0225F640            ; 0225F610 0a00000a
	ldr      r1, [sp, #8]             ; 0225F614 08109de5
	ldr      r2, [sp, #4]             ; 0225F618 04209de5
	ldr      r0, [sb, #0x94]          ; 0225F61C 940099e5
	add      r1, r1, #5               ; 0225F620 051081e2
	add      r2, r2, #4               ; 0225F624 042082e2
	bl       ObjSetPosition           ; 0225F628 0d96f8eb
	mov      r1, #0                   ; 0225F62C 0010a0e3
	ldr      r0, [sb, #0x94]          ; 0225F630 940099e5
	mov      r3, r1                   ; 0225F634 0130a0e1
	mov      r2, #1                   ; 0225F638 0120a0e3
	bl       ObjSetAnimEx             ; 0225F63C 3496f8eb
.loc_0225F640:
	ldr      r0, [sp, #0x10]          ; 0225F640 10009de5
	ldr      r1, [sp, #0xc]           ; 0225F644 0c109de5
	mov      r2, #0xd                 ; 0225F648 0d20a0e3
	mov      r3, r2                   ; 0225F64C 0230a0e1
	sub      r0, r0, #6               ; 0225F650 060040e2
	sub      r1, r1, #6               ; 0225F654 061041e2
	bl       Sub_022562E8             ; 0225F658 22dbffeb
	bl       Sub_022588F0             ; 0225F65C a3e4ffeb
	mov      sl, #0x200               ; 0225F660 02aca0e3
	mov      r7, #0                   ; 0225F664 0070a0e3
	mov      r8, #6                   ; 0225F668 0680a0e3
	mov      r4, sl                   ; 0225F66C 0a40a0e1
	add      r6, sp, #4               ; 0225F670 04608de2
	add      r5, sp, #8               ; 0225F674 08508de2
.loc_0225F678:
	str      r6, [sp]                 ; 0225F678 00608de5
	ldr      r0, [sp, #0x10]          ; 0225F67C 10009de5
	ldr      r1, [sp, #0xc]           ; 0225F680 0c109de5
	mov      r2, r8                   ; 0225F684 0820a0e1
	mov      r3, r5                   ; 0225F688 0530a0e1
	bl       Sub_02259898             ; 0225F68C 81e8ffeb
	ldr      r1, [sp, #8]             ; 0225F690 08109de5
	cmp      r1, #2                   ; 0225F694 020051e3
	blt      .loc_0225F6EC            ; 0225F698 130000ba
	cmp      r1, #0x1b                ; 0225F69C 1b0051e3
	bge      .loc_0225F6EC            ; 0225F6A0 110000aa
	ldr      r2, [sp, #4]             ; 0225F6A4 04209de5
	cmp      r2, #2                   ; 0225F6A8 020052e3
	blt      .loc_0225F6EC            ; 0225F6AC 0e0000ba
	cmp      r2, #0x14                ; 0225F6B0 140052e3
	bge      .loc_0225F6EC            ; 0225F6B4 0c0000aa
	cmp      r8, #6                   ; 0225F6B8 060058e3
	ldr      r0, [sb, #0x30]          ; 0225F6BC 300099e5
	bne      .loc_0225F6D4            ; 0225F6C0 0300001a
	ldr      r0, [r0, #0x10]          ; 0225F6C4 100090e5
	mov      r3, r4                   ; 0225F6C8 0430a0e1
	ldrsh    r0, [r0, #2]             ; 0225F6CC f200d0e1
	b        .loc_0225F6E0            ; 0225F6D0 020000ea
.loc_0225F6D4:
	ldr      r0, [r0, #0x10]          ; 0225F6D4 100090e5
	mov      r3, sl                   ; 0225F6D8 0a30a0e1
	ldrsh    r0, [r0, #6]             ; 0225F6DC f600d0e1
.loc_0225F6E0:
	bl       Sub_022582B0             ; 0225F6E0 f2e2ffeb
	cmp      r0, #0                   ; 0225F6E4 000050e3
	addne    r7, r7, #1               ; 0225F6E8 01708712
.loc_0225F6EC:
	subs     r8, r8, #1               ; 0225F6EC 018058e2
	bpl      .loc_0225F678            ; 0225F6F0 e0ffff5a
	cmp      r7, #0                   ; 0225F6F4 000057e3
	beq      .loc_0225F704            ; 0225F6F8 0100000a
	bl       Sub_0225754C             ; 0225F6FC 92dfffeb
	bl       Sub_0225756C             ; 0225F700 99dfffeb
.loc_0225F704:
	cmp      r7, #0                   ; 0225F704 000057e3
	blt      .loc_0225F724            ; 0225F708 050000ba
	ldr      r0, [pc, #0x50]          ; 0225F70C 50009fe5
	bl       Sub_022559BC             ; 0225F710 a9d8ffeb
	mov      r0, #3                   ; 0225F714 0300a0e3
	mov      r1, #0x78                ; 0225F718 7810a0e3
	mov      r2, #0                   ; 0225F71C 0020a0e3
	bl       Sub_0225C4A4             ; 0225F720 5ff3ffeb
.loc_0225F724:
	ldr      r0, [sb, #0x1c]          ; 0225F724 1c0099e5
	mov      r2, #0x258               ; 0225F728 962fa0e3
	orr      r1, r0, #4               ; 0225F72C 041080e3
	ldr      r0, [sb, #0x30]          ; 0225F730 300099e5
	strh     r2, [sb, #0x22]          ; 0225F734 b222c9e1
	str      r1, [sb, #0x1c]          ; 0225F738 1c1089e5
	ldr      r0, [r0, #0x10]          ; 0225F73C 100090e5
	ldr      r2, [sb, #0x34]          ; 0225F740 342099e5
	ldrsh    r1, [r0, #8]             ; 0225F744 f810d0e1
	add      r0, r2, #0x10            ; 0225F748 100082e2
	add      r1, r2, r1               ; 0225F74C 011082e0
	str      r1, [sb, #0x48]          ; 0225F750 481089e5
	str      r0, [sb, #0x44]          ; 0225F754 440089e5
	add      sp, sp, #0x14            ; 0225F758 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225F75C f887bde8
	.word    0x000003E7          ; 0225F760
	.word    0x00080008          ; 0225F764


Sub_0225F768::
; Leaf function (calls nothing)
; arm at 0x0225F768, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r2, #0xc8                ; 0225F768 c820a0e3
	mov      r1, #0                   ; 0225F76C 0010a0e3
	str      r2, [r0, #0x40]          ; 0225F770 402080e5
	str      r1, [r0, #0x44]          ; 0225F774 441080e5
	bx       lr                       ; 0225F778 1eff2fe1


Sub_0225F77C::
; Leaf function (calls nothing)
; arm at 0x0225F77C, 0x3C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225F77C 38402de9
	mov      r5, r0                   ; 0225F780 0050a0e1
	ldr      r0, [r5, #0x84]          ; 0225F784 840095e5
	mvn      r4, #0                   ; 0225F788 0040e0e3
	cmp      r0, r4                   ; 0225F78C 040050e1
	popeq    {r3, r4, r5, pc}         ; 0225F790 3880bd08
	mov      r0, #0xf4                ; 0225F794 f400a0e3
	bl       SoundEffectStop          ; 0225F798 cfb2f8eb
	add      r1, r4, #0x3e8           ; 0225F79C fa1f84e2
	ldr      r0, [r5, #0x84]          ; 0225F7A0 840095e5
	mov      r2, r1                   ; 0225F7A4 0120a0e1
	bl       ObjSetPosition           ; 0225F7A8 ad95f8eb
	mov      r0, #0                   ; 0225F7AC 0000a0e3
	str      r0, [r5, #0x44]          ; 0225F7B0 440085e5
	pop      {r3, r4, r5, pc}         ; 0225F7B4 3880bde8


Sub_0225F7B8::
; General logic (not yet identified)
; arm at 0x0225F7B8, 0x218 bytes
; calls: Sub_02256FAC, Sub_022562E8, Sub_022588F0, Sub_022582B0, Sub_022559BC, Sub_0225C4A4, Sub_0225C61C, Sub_0225C4D8 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225F7B8 70402de9
	sub      sp, sp, #8               ; 0225F7BC 08d04de2
	mov      r6, r0                   ; 0225F7C0 0060a0e1
	bl       TouchGetX                ; 0225F7C4 f96ef8eb
	mov      r4, r0                   ; 0225F7C8 0040a0e1
	bl       TouchGetY                ; 0225F7CC fb6ef8eb
	mov      r5, r0                   ; 0225F7D0 0050a0e1
	bl       TouchGetFlag             ; 0225F7D4 e16ef8eb
	cmp      r0, #0                   ; 0225F7D8 000050e3
	beq      .loc_0225F81C            ; 0225F7DC 0e00000a
	ldr      r0, [r6, #0x1c]          ; 0225F7E0 1c0096e5
	tst      r0, #8                   ; 0225F7E4 080010e3
	bne      .loc_0225F81C            ; 0225F7E8 0b00001a
	ldr      r0, [r6, #0x44]          ; 0225F7EC 440096e5
	cmp      r0, #0                   ; 0225F7F0 000050e3
	bne      .loc_0225F84C            ; 0225F7F4 1400001a
	mov      r1, #1                   ; 0225F7F8 0110a0e3
	ldr      r0, [r6, #0x30]          ; 0225F7FC 300096e5
	str      r1, [r6, #0x44]          ; 0225F800 441086e5
	ldr      r0, [r0, #0x10]          ; 0225F804 100090e5
	ldr      r1, [r6, #0x34]          ; 0225F808 341096e5
	ldrsh    r0, [r0, #8]             ; 0225F80C f800d0e1
	add      r0, r1, r0               ; 0225F810 000081e0
	str      r0, [r6, #0x48]          ; 0225F814 480086e5
	b        .loc_0225F84C            ; 0225F818 0b0000ea
.loc_0225F81C:
	mov      r0, #0xf4                ; 0225F81C f400a0e3
	bl       SoundEffectStop          ; 0225F820 adb2f8eb
	mov      r0, #0xf6                ; 0225F824 f600a0e3
	bl       SoundEffectStop          ; 0225F828 abb2f8eb
	mov      r0, #0xf8                ; 0225F82C f800a0e3
	bl       SoundEffectStop          ; 0225F830 a9b2f8eb
	ldr      r1, [pc, #0x17c]         ; 0225F834 7c119fe5
	ldr      r0, [r6, #0x84]          ; 0225F838 840096e5
	mov      r2, r1                   ; 0225F83C 0120a0e1
	bl       ObjSetPosition           ; 0225F840 8795f8eb
	mov      r0, #0                   ; 0225F844 0000a0e3
	str      r0, [r6, #0x44]          ; 0225F848 440086e5
.loc_0225F84C:
	ldr      r0, [r6, #0x44]          ; 0225F84C 440096e5
	cmp      r0, #0                   ; 0225F850 000050e3
	beq      .loc_0225F988            ; 0225F854 4b00000a
	ldr      r0, [r6, #0x84]          ; 0225F858 840096e5
	mov      r1, r4                   ; 0225F85C 0410a0e1
	mov      r2, r5                   ; 0225F860 0520a0e1
	bl       ObjSetPosition           ; 0225F864 7e95f8eb
	ldr      r1, [r6, #0x48]          ; 0225F868 481096e5
	ldr      r0, [r6, #0x34]          ; 0225F86C 340096e5
	cmp      r1, r0                   ; 0225F870 000051e1
	addgt    sp, sp, #8               ; 0225F874 08d08dc2
	popgt    {r4, r5, r6, pc}         ; 0225F878 7080bdc8
	add      r2, sp, #4               ; 0225F87C 04208de2
	add      r3, sp, #0               ; 0225F880 00308de2
	mov      r0, r4                   ; 0225F884 0400a0e1
	mov      r1, r5                   ; 0225F888 0510a0e1
	bl       Sub_02256FAC             ; 0225F88C c6ddffeb
	ldr      r0, [sp, #4]             ; 0225F890 04009de5
	ldr      r1, [sp]                 ; 0225F894 00109de5
	mov      r2, #7                   ; 0225F898 0720a0e3
	mov      r3, r2                   ; 0225F89C 0230a0e1
	sub      r0, r0, #3               ; 0225F8A0 030040e2
	sub      r1, r1, #3               ; 0225F8A4 031041e2
	bl       Sub_022562E8             ; 0225F8A8 8edaffeb
	bl       Sub_022588F0             ; 0225F8AC 0fe4ffeb
	ldr      r0, [r6, #0x30]          ; 0225F8B0 300096e5
	ldr      r1, [sp, #4]             ; 0225F8B4 04109de5
	ldr      r0, [r0, #0x10]          ; 0225F8B8 100090e5
	ldr      r2, [sp]                 ; 0225F8BC 00209de5
	ldrsh    r0, [r0, #2]             ; 0225F8C0 f200d0e1
	mov      r3, #0x114               ; 0225F8C4 453fa0e3
	bl       Sub_022582B0             ; 0225F8C8 78e2ffeb
	cmp      r0, #4                   ; 0225F8CC 040050e3
	addls    pc, pc, r0, lsl #2       ; 0225F8D0 00f18f90
	b        .loc_0225F950            ; 0225F8D4 1d0000ea
.loc_0225F8D8:
	b        .loc_0225F950            ; 0225F8D8 1c0000ea
.loc_0225F8DC:
	b        .loc_0225F8EC            ; 0225F8DC 020000ea
.loc_0225F8E0:
	b        .loc_0225F908            ; 0225F8E0 080000ea
.loc_0225F8E4:
	b        .loc_0225F918            ; 0225F8E4 0b0000ea
.loc_0225F8E8:
	b        .loc_0225F948            ; 0225F8E8 160000ea
.loc_0225F8EC:
	ldr      r0, [pc, #0xc8]          ; 0225F8EC c8009fe5
	bl       Sub_022559BC             ; 0225F8F0 31d8ffeb
	mov      r0, #0xf                 ; 0225F8F4 0f00a0e3
	mov      r1, #0x78                ; 0225F8F8 7810a0e3
	mov      r2, #0                   ; 0225F8FC 0020a0e3
	bl       Sub_0225C4A4             ; 0225F900 e7f2ffeb
	b        .loc_0225F950            ; 0225F904 110000ea
.loc_0225F908:
	ldr      r0, [pc, #0xb0]          ; 0225F908 b0009fe5
	bl       Sub_022559BC             ; 0225F90C 2ad8ffeb
	bl       Sub_0225C61C             ; 0225F910 41f3ffeb
	b        .loc_0225F950            ; 0225F914 0d0000ea
.loc_0225F918:
	mov      r0, #2                   ; 0225F918 0200a0e3
	bl       RandRange                ; 0225F91C 3466f8eb
	; ptr 0x022624B8
	ldr      r2, [pc, #0x9c]          ; 0225F920 9c209fe5
	lsl      r3, r0, #2               ; 0225F924 0031a0e1
	; ptr 0x022624BA
	ldr      r1, [pc, #0x98]          ; 0225F928 98109fe5
	ldrsh    r0, [r2, r3]             ; 0225F92C f30092e1
	ldrsh    r1, [r1, r3]             ; 0225F930 f31091e1
	mov      r2, #0x78                ; 0225F934 7820a0e3
	mov      r3, #0                   ; 0225F938 0030a0e3
	bl       Sub_0225C4D8             ; 0225F93C e5f2ffeb
	ldr      r0, [pc, #0x84]          ; 0225F940 84009fe5
	b        .loc_0225F94C            ; 0225F944 000000ea
.loc_0225F948:
	mov      r0, #2                   ; 0225F948 0200a0e3
.loc_0225F94C:
	bl       Sub_022559BC             ; 0225F94C 1ad8ffeb
.loc_0225F950:
	bl       Sub_022575A8             ; 0225F950 14dfffeb
	ldr      r1, [r6, #0x30]          ; 0225F954 301096e5
	ldr      r0, [r6, #0x1c]          ; 0225F958 1c0096e5
	ldr      r1, [r1, #0x10]          ; 0225F95C 101091e5
	ldr      r3, [r6, #0x34]          ; 0225F960 343096e5
	ldrsh    r2, [r1, #8]             ; 0225F964 f820d1e1
	orr      r0, r0, #4               ; 0225F968 040080e3
	mov      r1, #0x258               ; 0225F96C 961fa0e3
	add      r2, r3, r2               ; 0225F970 022083e0
	add      sp, sp, #8               ; 0225F974 08d08de2
	str      r2, [r6, #0x48]          ; 0225F978 482086e5
	strh     r1, [r6, #0x22]          ; 0225F97C b212c6e1
	str      r0, [r6, #0x1c]          ; 0225F980 1c0086e5
	pop      {r4, r5, r6, pc}         ; 0225F984 7080bde8
.loc_0225F988:
	mov      r0, #0xf4                ; 0225F988 f400a0e3
	bl       SoundEffectStop          ; 0225F98C 52b2f8eb
	mov      r0, #0xf6                ; 0225F990 f600a0e3
	bl       SoundEffectStop          ; 0225F994 50b2f8eb
	mov      r0, #0xf8                ; 0225F998 f800a0e3
	bl       SoundEffectStop          ; 0225F99C 4eb2f8eb
	ldr      r1, [pc, #0x10]          ; 0225F9A0 10109fe5
	ldr      r0, [r6, #0x84]          ; 0225F9A4 840096e5
	mov      r2, r1                   ; 0225F9A8 0120a0e1
	bl       ObjSetPosition           ; 0225F9AC 2c95f8eb
	add      sp, sp, #8               ; 0225F9B0 08d08de2
	pop      {r4, r5, r6, pc}         ; 0225F9B4 7080bde8
	.word    0x000003E7          ; 0225F9B8
	.word    0x00040008          ; 0225F9BC
	.word    0x00040004          ; 0225F9C0
	.word    0x022624B8          ; 0225F9C4
	.word    0x022624BA          ; 0225F9C8
	.word    0x00040001          ; 0225F9CC


Sub_0225F9D0::
; General logic (not yet identified)
; arm at 0x0225F9D0, 0x28 bytes
; calls: Sub_022565A0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225F9D0 10402de9
	mov      r4, r0                   ; 0225F9D4 0040a0e1
	mov      r0, #0x100               ; 0225F9D8 010ca0e3
	bl       Sub_022565A0             ; 0225F9DC efdaffeb
	mov      r2, #0xc8                ; 0225F9E0 c820a0e3
	mov      r1, #0                   ; 0225F9E4 0010a0e3
	str      r0, [r4, #0x3c]          ; 0225F9E8 3c0084e5
	str      r2, [r4, #0x40]          ; 0225F9EC 402084e5
	str      r1, [r4, #0x44]          ; 0225F9F0 441084e5
	pop      {r4, pc}                 ; 0225F9F4 1080bde8


Sub_0225F9F8::
; Leaf function (calls nothing)
; arm at 0x0225F9F8, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225F9F8 08402de9
	ldr      r0, [r0, #0x88]          ; 0225F9FC 880090e5
	mvn      r2, #0                   ; 0225FA00 0020e0e3
	cmp      r0, r2                   ; 0225FA04 020050e1
	popeq    {r3, pc}                 ; 0225FA08 0880bd08
	add      r1, r2, #0x3e8           ; 0225FA0C fa1f82e2
	add      r2, r2, #0x3e8           ; 0225FA10 fa2f82e2
	bl       ObjSetPosition           ; 0225FA14 1295f8eb
	pop      {r3, pc}                 ; 0225FA18 0880bde8


Sub_0225FA1C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225FA1C, 0x544 bytes
; calls: Sub_02256FAC, Sub_02256F70, Sub_022588F0, Sub_0225C4A4, Sub_022562E8, Sub_0225FF60, Sub_02259898, Sub_022565A0 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0225FA1C f8472de9
	sub      sp, sp, #0x24            ; 0225FA20 24d04de2
	mov      r4, r0                   ; 0225FA24 0040a0e1
	mov      r5, #0x1b                ; 0225FA28 1b50a0e3
	mov      r6, #6                   ; 0225FA2C 0660a0e3
	ldr      r7, [pc, #0x520]         ; 0225FA30 20759fe5
	mov      r8, #0                   ; 0225FA34 0080a0e3
	bl       TouchGetX                ; 0225FA38 5c6ef8eb
	mov      sl, r0                   ; 0225FA3C 00a0a0e1
	bl       TouchGetY                ; 0225FA40 5e6ef8eb
	mov      sb, r0                   ; 0225FA44 0090a0e1
	bl       TouchGetFlag             ; 0225FA48 446ef8eb
	cmp      r0, #0                   ; 0225FA4C 000050e3
	bne      .loc_0225FA88            ; 0225FA50 0c00001a
	ldr      r0, [r4, #0x44]          ; 0225FA54 440094e5
	cmp      r0, #0                   ; 0225FA58 000050e3
	addeq    sp, sp, #0x24            ; 0225FA5C 24d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225FA60 f887bd08
	ldr      r1, [pc, #0x4f0]         ; 0225FA64 f0149fe5
	ldr      r0, [r4, #0x88]          ; 0225FA68 880094e5
	mov      r2, r1                   ; 0225FA6C 0120a0e1
	bl       ObjSetPosition           ; 0225FA70 fb94f8eb
	mov      r0, #0xc8                ; 0225FA74 c800a0e3
	add      sp, sp, #0x24            ; 0225FA78 24d08de2
	str      r0, [r4, #0x40]          ; 0225FA7C 400084e5
	str      r8, [r4, #0x44]          ; 0225FA80 448084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225FA84 f887bde8
.loc_0225FA88:
	ldr      r0, [r4, #0x40]          ; 0225FA88 400094e5
	cmp      r0, #0x190               ; 0225FA8C 190e50e3
	bgt      .loc_0225FEF0            ; 0225FA90 160100ca
	bge      .loc_0225FD98            ; 0225FA94 bf0000aa
	cmp      r0, #0xc9                ; 0225FA98 c90050e3
	bgt      .loc_0225FEF0            ; 0225FA9C 130100ca
	cmp      r0, #0xc8                ; 0225FAA0 c80050e3
	blt      .loc_0225FEF0            ; 0225FAA4 110100ba
	beq      .loc_0225FAB8            ; 0225FAA8 0200000a
	cmp      r0, #0xc9                ; 0225FAAC c90050e3
	beq      .loc_0225FB9C            ; 0225FAB0 3900000a
	b        .loc_0225FEF0            ; 0225FAB4 0d0100ea
.loc_0225FAB8:
	add      r2, sp, #0x20            ; 0225FAB8 20208de2
	add      r3, sp, #0x1c            ; 0225FABC 1c308de2
	mov      r0, sl                   ; 0225FAC0 0a00a0e1
	mov      r1, sb                   ; 0225FAC4 0910a0e1
	bl       Sub_02256FAC             ; 0225FAC8 37ddffeb
	cmp      r0, #0                   ; 0225FACC 000050e3
	beq      .loc_0225FEF0            ; 0225FAD0 0601000a
	ldr      r1, [sp, #0x1c]          ; 0225FAD4 1c109de5
	ldr      r0, [sp, #0x20]          ; 0225FAD8 20009de5
	ldr      r2, [r4, #0x38]          ; 0225FADC 382094e5
	mla      r3, r1, r5, r0           ; 0225FAE0 910523e0
	ldr      r2, [r2, #0x20]          ; 0225FAE4 202092e5
	mla      r2, r3, r6, r2           ; 0225FAE8 932622e0
	ldrh     r2, [r2, #4]             ; 0225FAEC b420d2e1
	lsl      r2, r2, #0x1f            ; 0225FAF0 822fa0e1
	lsrs     r2, r2, #0x1f            ; 0225FAF4 a22fb0e1
	beq      .loc_0225FB88            ; 0225FAF8 2200000a
	ldr      r2, [r4, #0x44]          ; 0225FAFC 442094e5
	cmp      r2, #0                   ; 0225FB00 000052e3
	bne      .loc_0225FB88            ; 0225FB04 1f00001a
	add      r2, sp, #0x18            ; 0225FB08 18208de2
	add      r3, sp, #0x14            ; 0225FB0C 14308de2
	bl       Sub_02256F70             ; 0225FB10 16ddffeb
	ldr      r1, [sp, #0x18]          ; 0225FB14 18109de5
	ldr      r2, [sp, #0x14]          ; 0225FB18 14209de5
	ldr      r0, [r4, #0x88]          ; 0225FB1C 880094e5
	add      r1, r1, #4               ; 0225FB20 041081e2
	add      r2, r2, #4               ; 0225FB24 042082e2
	bl       ObjSetPosition           ; 0225FB28 cd94f8eb
	ldr      r0, [r4, #0x88]          ; 0225FB2C 880094e5
	mov      r1, r8                   ; 0225FB30 0810a0e1
	mov      r3, r8                   ; 0225FB34 0830a0e1
	sub      r2, r8, #1               ; 0225FB38 012048e2
	bl       ObjSetAnimEx             ; 0225FB3C f494f8eb
	mov      r1, #1                   ; 0225FB40 0110a0e3
	ldr      r0, [r4, #0x40]          ; 0225FB44 400094e5
	str      r8, [r4, #0x48]          ; 0225FB48 488084e5
	str      r8, [r4, #0x4c]          ; 0225FB4C 4c8084e5
	str      r8, [r4, #0x50]          ; 0225FB50 508084e5
	str      r1, [r4, #0x44]          ; 0225FB54 441084e5
	ldr      r1, [sp, #0x20]          ; 0225FB58 20109de5
	add      r0, r0, #1               ; 0225FB5C 010080e2
	str      r1, [r4, #0x54]          ; 0225FB60 541084e5
	ldr      r1, [sp, #0x1c]          ; 0225FB64 1c109de5
	str      r1, [r4, #0x58]          ; 0225FB68 581084e5
	ldr      r1, [sp, #0x20]          ; 0225FB6C 20109de5
	str      r1, [r4, #0x5c]          ; 0225FB70 5c1084e5
	ldr      r1, [sp, #0x1c]          ; 0225FB74 1c109de5
	str      r1, [r4, #0x60]          ; 0225FB78 601084e5
	str      r0, [r4, #0x40]          ; 0225FB7C 400084e5
	bl       Sub_022588F0             ; 0225FB80 5ae3ffeb
	b        .loc_0225FEF0            ; 0225FB84 d90000ea
.loc_0225FB88:
	mov      r0, #7                   ; 0225FB88 0700a0e3
	mov      r1, #0x78                ; 0225FB8C 7810a0e3
	mov      r2, #0                   ; 0225FB90 0020a0e3
	bl       Sub_0225C4A4             ; 0225FB94 42f2ffeb
	b        .loc_0225FEF0            ; 0225FB98 d40000ea
.loc_0225FB9C:
	add      r2, sp, #0x20            ; 0225FB9C 20208de2
	add      r3, sp, #0x1c            ; 0225FBA0 1c308de2
	mov      r0, sl                   ; 0225FBA4 0a00a0e1
	mov      r1, sb                   ; 0225FBA8 0910a0e1
	bl       Sub_02256FAC             ; 0225FBAC fedcffeb
	ldr      r0, [sp, #0x20]          ; 0225FBB0 20009de5
	ldr      r1, [sp, #0x1c]          ; 0225FBB4 1c109de5
	mov      r2, #5                   ; 0225FBB8 0520a0e3
	mov      r3, r2                   ; 0225FBBC 0230a0e1
	sub      r0, r0, #2               ; 0225FBC0 020040e2
	sub      r1, r1, #2               ; 0225FBC4 021041e2
	bl       Sub_022562E8             ; 0225FBC8 c6d9ffeb
	bl       Sub_022588F0             ; 0225FBCC 47e3ffeb
	ldr      r2, [sp, #0x20]          ; 0225FBD0 20209de5
	ldr      r0, [r4, #0x54]          ; 0225FBD4 540094e5
	cmp      r2, r0                   ; 0225FBD8 000052e1
	ldreq    r3, [sp, #0x1c]          ; 0225FBDC 1c309d05
	ldreq    r0, [r4, #0x58]          ; 0225FBE0 58009405
	cmpeq    r3, r0                   ; 0225FBE4 00005301
	bne      .loc_0225FD00            ; 0225FBE8 4400001a
	mla      r1, r3, r5, r2           ; 0225FBEC 932521e0
	ldr      r0, [r4, #0x38]          ; 0225FBF0 380094e5
	ldr      r0, [r0, #0x20]          ; 0225FBF4 200090e5
	mla      r0, r1, r6, r0           ; 0225FBF8 910620e0
	ldrh     r0, [r0, #4]             ; 0225FBFC b400d0e1
	lsl      r0, r0, #0x1f            ; 0225FC00 800fa0e1
	lsrs     r0, r0, #0x1f            ; 0225FC04 a00fb0e1
	beq      .loc_0225FCEC            ; 0225FC08 3700000a
	ldr      r1, [r4, #0x50]          ; 0225FC0C 501094e5
	cmp      r1, #0                   ; 0225FC10 000051e3
	bne      .loc_0225FC4C            ; 0225FC14 0c00001a
	ldr      r0, [r4, #0x48]          ; 0225FC18 480094e5
	cmp      r0, #0                   ; 0225FC1C 000050e3
	blt      .loc_0225FC4C            ; 0225FC20 090000ba
	mov      r0, #1                   ; 0225FC24 0100a0e3
	str      r0, [r4, #0x50]          ; 0225FC28 500084e5
	ldr      r0, [r4, #0x30]          ; 0225FC2C 300094e5
	ldr      r2, [sp, #0x20]          ; 0225FC30 20209de5
	ldr      r0, [r0, #0x10]          ; 0225FC34 100090e5
	ldr      r3, [sp, #0x1c]          ; 0225FC38 1c309de5
	ldrsh    r1, [r0]                 ; 0225FC3C f010d0e1
	mov      r0, r4                   ; 0225FC40 0400a0e1
	bl       Sub_0225FF60             ; 0225FC44 c50000eb
	b        .loc_0225FD70            ; 0225FC48 480000ea
.loc_0225FC4C:
	cmp      r1, #1                   ; 0225FC4C 010051e3
	bne      .loc_0225FD70            ; 0225FC50 4600001a
	ldr      r0, [r4, #0x30]          ; 0225FC54 300094e5
	ldr      r1, [r4, #0x48]          ; 0225FC58 481094e5
	ldr      r0, [r0, #0x10]          ; 0225FC5C 100090e5
	ldrsh    r0, [r0, #8]             ; 0225FC60 f800d0e1
	cmp      r1, r0                   ; 0225FC64 000051e1
	blt      .loc_0225FD70            ; 0225FC68 400000ba
	mov      r0, #2                   ; 0225FC6C 0200a0e3
	str      r0, [r4, #0x50]          ; 0225FC70 500084e5
	mov      sb, #0                   ; 0225FC74 0090a0e3
	add      r8, sp, #0xc             ; 0225FC78 0c808de2
	add      r7, sp, #0x10            ; 0225FC7C 10708de2
.loc_0225FC80:
	str      r8, [sp]                 ; 0225FC80 00808de5
	ldr      r0, [sp, #0x20]          ; 0225FC84 20009de5
	ldr      r1, [sp, #0x1c]          ; 0225FC88 1c109de5
	mov      r2, sb                   ; 0225FC8C 0920a0e1
	mov      r3, r7                   ; 0225FC90 0730a0e1
	bl       Sub_02259898             ; 0225FC94 ffe6ffeb
	ldr      r0, [r4, #0x38]          ; 0225FC98 380094e5
	ldr      r3, [sp, #0xc]           ; 0225FC9C 0c309de5
	ldr      r2, [sp, #0x10]          ; 0225FCA0 10209de5
	ldr      r0, [r0, #0x20]          ; 0225FCA4 200090e5
	mla      r1, r3, r5, r2           ; 0225FCA8 932521e0
	mla      r0, r1, r6, r0           ; 0225FCAC 910620e0
	ldrh     r0, [r0, #4]             ; 0225FCB0 b400d0e1
	lsl      r0, r0, #0x1f            ; 0225FCB4 800fa0e1
	lsrs     r0, r0, #0x1f            ; 0225FCB8 a00fb0e1
	beq      .loc_0225FCD4            ; 0225FCBC 0400000a
	ldr      r1, [r4, #0x30]          ; 0225FCC0 301094e5
	mov      r0, r4                   ; 0225FCC4 0400a0e1
	ldr      r1, [r1, #0x10]          ; 0225FCC8 101091e5
	ldrsh    r1, [r1]                 ; 0225FCCC f010d1e1
	bl       Sub_0225FF60             ; 0225FCD0 a20000eb
.loc_0225FCD4:
	add      sb, sb, #1               ; 0225FCD4 019089e2
	cmp      sb, #6                   ; 0225FCD8 060059e3
	ldr      r0, [pc, #0x274]         ; 0225FCDC 74029fe5
	blt      .loc_0225FC80            ; 0225FCE0 e6ffffba
.loc_0225FCE4:
	str      r0, [r4, #0x40]          ; 0225FCE4 400084e5
	b        .loc_0225FD70            ; 0225FCE8 200000ea
.loc_0225FCEC:
	mov      r0, #7                   ; 0225FCEC 0700a0e3
	mov      r1, #0x78                ; 0225FCF0 7810a0e3
	mov      r2, r8                   ; 0225FCF4 0820a0e1
	bl       Sub_0225C4A4             ; 0225FCF8 e9f1ffeb
	b        .loc_0225FD70            ; 0225FCFC 1b0000ea
.loc_0225FD00:
	ldr      r0, [r4, #0x50]          ; 0225FD00 500094e5
	cmp      r0, #1                   ; 0225FD04 010050e3
	bne      .loc_0225FD70            ; 0225FD08 1800001a
	ldr      r3, [sp, #0x1c]          ; 0225FD0C 1c309de5
	ldr      r0, [r4, #0x38]          ; 0225FD10 380094e5
	mla      r1, r3, r5, r2           ; 0225FD14 932521e0
	ldr      r0, [r0, #0x20]          ; 0225FD18 200090e5
	mla      r0, r1, r6, r0           ; 0225FD1C 910620e0
	ldrh     r0, [r0, #4]             ; 0225FD20 b400d0e1
	lsl      r0, r0, #0x1f            ; 0225FD24 800fa0e1
	lsrs     r0, r0, #0x1f            ; 0225FD28 a00fb0e1
	beq      .loc_0225FD5C            ; 0225FD2C 0a00000a
	ldr      r1, [r4, #0x30]          ; 0225FD30 301094e5
	mov      r0, r4                   ; 0225FD34 0400a0e1
	ldr      r1, [r1, #0x10]          ; 0225FD38 101091e5
	ldrsh    r1, [r1]                 ; 0225FD3C f010d1e1
	bl       Sub_0225FF60             ; 0225FD40 860000eb
	ldr      r1, [sp, #0x20]          ; 0225FD44 20109de5
	mov      r0, #0x190               ; 0225FD48 190ea0e3
	str      r1, [r4, #0x54]          ; 0225FD4C 541084e5
	ldr      r1, [sp, #0x1c]          ; 0225FD50 1c109de5
	str      r1, [r4, #0x58]          ; 0225FD54 581084e5
	b        .loc_0225FCE4            ; 0225FD58 e1ffffea
.loc_0225FD5C:
	mov      r0, #7                   ; 0225FD5C 0700a0e3
	mov      r1, #0x78                ; 0225FD60 7810a0e3
	mov      r2, #0                   ; 0225FD64 0020a0e3
	bl       Sub_0225C4A4             ; 0225FD68 cdf1ffeb
	str      r7, [r4, #0x40]          ; 0225FD6C 407084e5
.loc_0225FD70:
	mov      r0, #0x100               ; 0225FD70 010ca0e3
	bl       Sub_022565A0             ; 0225FD74 09daffeb
	mov      r5, r0                   ; 0225FD78 0050a0e1
	bl       Sub_022589B8             ; 0225FD7C 0de3ffeb
	mov      r0, r5                   ; 0225FD80 0500a0e1
	bl       Sub_02257FBC             ; 0225FD84 8ce0ffeb
	ldr      r0, [r5, #8]             ; 0225FD88 080095e5
	ldr      r1, [r5, #0x1c]          ; 0225FD8C 1c1095e5
	bl       Memcpy_0225981C          ; 0225FD90 a1e6ffeb
	b        .loc_0225FEF0            ; 0225FD94 550000ea
.loc_0225FD98:
	add      r2, sp, #0x20            ; 0225FD98 20208de2
	add      r3, sp, #0x1c            ; 0225FD9C 1c308de2
	mov      r0, sl                   ; 0225FDA0 0a00a0e1
	mov      r1, sb                   ; 0225FDA4 0910a0e1
	bl       Sub_02256FAC             ; 0225FDA8 7fdcffeb
	ldr      r0, [sp, #0x20]          ; 0225FDAC 20009de5
	ldr      r1, [r4, #0x54]          ; 0225FDB0 541094e5
	cmp      r0, r1                   ; 0225FDB4 010050e1
	bne      .loc_0225FDCC            ; 0225FDB8 0300001a
	ldr      r2, [sp, #0x1c]          ; 0225FDBC 1c209de5
	ldr      r1, [r4, #0x58]          ; 0225FDC0 581094e5
	cmp      r2, r1                   ; 0225FDC4 010052e1
	beq      .loc_0225FEF0            ; 0225FDC8 4800000a
.loc_0225FDCC:
	ldr      r1, [sp, #0x1c]          ; 0225FDCC 1c109de5
	ldr      r2, [r4, #0x38]          ; 0225FDD0 382094e5
	mla      r3, r1, r5, r0           ; 0225FDD4 910523e0
	ldr      r2, [r2, #0x20]          ; 0225FDD8 202092e5
	mla      r2, r3, r6, r2           ; 0225FDDC 932622e0
	ldrh     r2, [r2, #4]             ; 0225FDE0 b420d2e1
	lsl      r2, r2, #0x1f            ; 0225FDE4 822fa0e1
	lsrs     r2, r2, #0x1f            ; 0225FDE8 a22fb0e1
	beq      .loc_0225FEDC            ; 0225FDEC 3a00000a
	add      r2, sp, #8               ; 0225FDF0 08208de2
	add      r3, sp, #4               ; 0225FDF4 04308de2
	bl       Sub_02256F70             ; 0225FDF8 5cdcffeb
	ldr      r1, [sp, #8]             ; 0225FDFC 08109de5
	ldr      r2, [sp, #4]             ; 0225FE00 04209de5
	ldr      r0, [r4, #0x88]          ; 0225FE04 880094e5
	add      r1, r1, #4               ; 0225FE08 041081e2
	add      r2, r2, #4               ; 0225FE0C 042082e2
	bl       ObjSetPosition           ; 0225FE10 1394f8eb
	ldr      r1, [r4, #0x5c]          ; 0225FE14 5c1094e5
	ldr      r0, [sp, #0x20]          ; 0225FE18 20009de5
	cmp      r1, r0                   ; 0225FE1C 000051e1
	bne      .loc_0225FE34            ; 0225FE20 0300001a
	ldr      r1, [r4, #0x60]          ; 0225FE24 601094e5
	ldr      r0, [sp, #0x1c]          ; 0225FE28 1c009de5
	cmp      r1, r0                   ; 0225FE2C 000051e1
	beq      .loc_0225FEF0            ; 0225FE30 2e00000a
.loc_0225FE34:
	mov      r0, #0x100               ; 0225FE34 010ca0e3
	bl       Sub_022565A0             ; 0225FE38 d8d9ffeb
	mov      r5, #5                   ; 0225FE3C 0550a0e3
	ldr      r1, [sp, #0x1c]          ; 0225FE40 1c109de5
	ldr      r8, [sp, #0x20]          ; 0225FE44 20809de5
	mov      r6, r0                   ; 0225FE48 0060a0e1
	mov      r2, r5                   ; 0225FE4C 0520a0e1
	mov      r3, r5                   ; 0225FE50 0530a0e1
	sub      r0, r8, #2               ; 0225FE54 020048e2
	sub      r1, r1, #2               ; 0225FE58 021041e2
	bl       Sub_022562E8             ; 0225FE5C 21d9ffeb
	bl       Sub_022588F0             ; 0225FE60 a2e2ffeb
	ldr      r1, [r4, #0x30]          ; 0225FE64 301094e5
	ldr      r2, [sp, #0x20]          ; 0225FE68 20209de5
	ldr      r1, [r1, #0x10]          ; 0225FE6C 101091e5
	ldr      r3, [sp, #0x1c]          ; 0225FE70 1c309de5
	ldrsh    r1, [r1]                 ; 0225FE74 f010d1e1
	mov      r0, r4                   ; 0225FE78 0400a0e1
	bl       Sub_0225FF60             ; 0225FE7C 370000eb
	mov      r0, r6                   ; 0225FE80 0600a0e1
	bl       Sub_022589B8             ; 0225FE84 cbe2ffeb
	mov      r0, r6                   ; 0225FE88 0600a0e1
	bl       Sub_02257FBC             ; 0225FE8C 4ae0ffeb
	ldr      r0, [r6, #8]             ; 0225FE90 080096e5
	ldr      r1, [r6, #0x1c]          ; 0225FE94 1c1096e5
	bl       Memcpy_0225981C          ; 0225FE98 5fe6ffeb
	ldr      r0, [r4, #0x30]          ; 0225FE9C 300094e5
	ldr      r1, [r4, #0x4c]          ; 0225FEA0 4c1094e5
	ldr      r0, [r0, #0x10]          ; 0225FEA4 100090e5
	ldrsh    r0, [r0, #0xc]           ; 0225FEA8 fc00d0e1
	cmp      r1, r0                   ; 0225FEAC 000051e1
	blt      .loc_0225FEC8            ; 0225FEB0 040000ba
	rsb      r1, r5, #0x3ec           ; 0225FEB4 fb1f65e2
	ldr      r0, [r4, #0x88]          ; 0225FEB8 880094e5
	mov      r2, r1                   ; 0225FEBC 0120a0e1
	bl       ObjSetPosition           ; 0225FEC0 e793f8eb
	str      r7, [r4, #0x40]          ; 0225FEC4 407084e5
.loc_0225FEC8:
	ldr      r0, [sp, #0x20]          ; 0225FEC8 20009de5
	str      r0, [r4, #0x5c]          ; 0225FECC 5c0084e5
	ldr      r0, [sp, #0x1c]          ; 0225FED0 1c009de5
	str      r0, [r4, #0x60]          ; 0225FED4 600084e5
	b        .loc_0225FEF0            ; 0225FED8 040000ea
.loc_0225FEDC:
	mov      r0, #7                   ; 0225FEDC 0700a0e3
	mov      r1, #0x78                ; 0225FEE0 7810a0e3
	mov      r2, #0                   ; 0225FEE4 0020a0e3
	bl       Sub_0225C4A4             ; 0225FEE8 6df1ffeb
	str      r7, [r4, #0x40]          ; 0225FEEC 407084e5
.loc_0225FEF0:
	ldr      r1, [r4, #0x54]          ; 0225FEF0 541094e5
	ldr      r0, [sp, #0x20]          ; 0225FEF4 20009de5
	mov      r5, #0                   ; 0225FEF8 0050a0e3
	cmp      r1, r0                   ; 0225FEFC 000051e1
	bne      .loc_0225FF14            ; 0225FF00 0300001a
	ldr      r1, [r4, #0x58]          ; 0225FF04 581094e5
	ldr      r0, [sp, #0x1c]          ; 0225FF08 1c009de5
	cmp      r1, r0                   ; 0225FF0C 000051e1
	beq      .loc_0225FF34            ; 0225FF10 0700000a
.loc_0225FF14:
	ldr      r0, [r4, #0x50]          ; 0225FF14 500094e5
	cmp      r0, #0                   ; 0225FF18 000050e3
	bne      .loc_0225FF30            ; 0225FF1C 0300001a
	ldr      r1, [pc, #0x34]          ; 0225FF20 34109fe5
	ldr      r0, [r4, #0x88]          ; 0225FF24 880094e5
	mov      r2, r1                   ; 0225FF28 0120a0e1
	bl       ObjSetPosition           ; 0225FF2C cc93f8eb
.loc_0225FF30:
	str      r5, [r4, #0x48]          ; 0225FF30 485084e5
.loc_0225FF34:
	ldr      r1, [sp, #0x20]          ; 0225FF34 20109de5
	ldr      r0, [r4, #0x48]          ; 0225FF38 480094e5
	str      r1, [r4, #0x54]          ; 0225FF3C 541084e5
	ldr      r1, [sp, #0x1c]          ; 0225FF40 1c109de5
	add      r0, r0, #1               ; 0225FF44 010080e2
	str      r1, [r4, #0x58]          ; 0225FF48 581084e5
	str      r0, [r4, #0x48]          ; 0225FF4C 480084e5
	add      sp, sp, #0x24            ; 0225FF50 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225FF54 f887bde8
	.word    0x0000270F          ; 0225FF58
	.word    0x000003E7          ; 0225FF5C


Sub_0225FF60::
; General logic (not yet identified)
; arm at 0x0225FF60, 0x30 bytes
; calls: Sub_0225860C, Sub_022559BC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225FF60 10402de9
	mov      r4, r0                   ; 0225FF64 0040a0e1
	mov      r0, r1                   ; 0225FF68 0100a0e1
	mov      r1, r2                   ; 0225FF6C 0210a0e1
	mov      r2, r3                   ; 0225FF70 0320a0e1
	bl       Sub_0225860C             ; 0225FF74 a4e1ffeb
	mov      r0, #0x40                ; 0225FF78 4000a0e3
	bl       Sub_022559BC             ; 0225FF7C 8ed6ffeb
	ldr      r0, [r4, #0x4c]          ; 0225FF80 4c0094e5
	add      r0, r0, #1               ; 0225FF84 010080e2
	str      r0, [r4, #0x4c]          ; 0225FF88 4c0084e5
	pop      {r4, pc}                 ; 0225FF8C 1080bde8


Sub_0225FF90::
; Leaf function (calls nothing)
; arm at 0x0225FF90, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r2, #0xc8                ; 0225FF90 c820a0e3
	mov      r1, #0                   ; 0225FF94 0010a0e3
	str      r2, [r0, #0x40]          ; 0225FF98 402080e5
	str      r1, [r0, #0x44]          ; 0225FF9C 441080e5
	bx       lr                       ; 0225FFA0 1eff2fe1


Sub_0225FFA4::
; Leaf function (calls nothing)
; arm at 0x0225FFA4, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225FFA4 10402de9
	mov      r4, r0                   ; 0225FFA8 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 0225FFAC 8c0094e5
	mvn      r2, #0                   ; 0225FFB0 0020e0e3
	cmp      r0, r2                   ; 0225FFB4 020050e1
	popeq    {r4, pc}                 ; 0225FFB8 1080bd08
	add      r1, r2, #0x3e8           ; 0225FFBC fa1f82e2
	add      r2, r2, #0x3e8           ; 0225FFC0 fa2f82e2
	bl       ObjSetPosition           ; 0225FFC4 a693f8eb
	mov      r1, #0xc8                ; 0225FFC8 c810a0e3
	mov      r0, #0                   ; 0225FFCC 0000a0e3
	str      r1, [r4, #0x40]          ; 0225FFD0 401084e5
	str      r0, [r4, #0x44]          ; 0225FFD4 440084e5
	pop      {r4, pc}                 ; 0225FFD8 1080bde8


Sub_0225FFDC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225FFDC, 0x4B8 bytes
; calls: Sub_02256FAC, Sub_022588F0, Sub_022565A0, Sub_022562E8, Sub_02258E64, Sub_02259898, Thunk_02256558, Sub_02256F70 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225FFDC f04f2de9
	sub      sp, sp, #0x2c            ; 0225FFE0 2cd04de2
	mov      sl, r0                   ; 0225FFE4 00a0a0e1
	mov      r7, #1                   ; 0225FFE8 0170a0e3
	mov      r4, #0                   ; 0225FFEC 0040a0e3
	bl       TouchGetX                ; 0225FFF0 ee6cf8eb
	mov      r6, r0                   ; 0225FFF4 0060a0e1
	bl       TouchGetY                ; 0225FFF8 f06cf8eb
	mov      r5, r0                   ; 0225FFFC 0050a0e1
	bl       TouchGetFlag             ; 02260000 d66cf8eb
	cmp      r0, #0                   ; 02260004 000050e3
	bne      .loc_02260040            ; 02260008 0c00001a
	ldr      r0, [sl, #0x44]          ; 0226000C 44009ae5
	cmp      r0, #0                   ; 02260010 000050e3
	addeq    sp, sp, #0x2c            ; 02260014 2cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02260018 f08fbd08
	ldr      r1, [pc, #0x46c]         ; 0226001C 6c149fe5
	ldr      r0, [sl, #0x8c]          ; 02260020 8c009ae5
	mov      r2, r1                   ; 02260024 0120a0e1
	bl       ObjSetPosition           ; 02260028 8d93f8eb
	mov      r0, #0xc8                ; 0226002C c800a0e3
	add      sp, sp, #0x2c            ; 02260030 2cd08de2
	str      r0, [sl, #0x40]          ; 02260034 40008ae5
	str      r4, [sl, #0x44]          ; 02260038 44408ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226003C f08fbde8
.loc_02260040:
	add      r2, sp, #0x28            ; 02260040 28208de2
	add      r3, sp, #0x24            ; 02260044 24308de2
	mov      r0, r6                   ; 02260048 0600a0e1
	mov      r1, r5                   ; 0226004C 0510a0e1
	bl       Sub_02256FAC             ; 02260050 d5dbffeb
	ldr      r1, [sl, #0x40]          ; 02260054 40109ae5
	cmp      r1, #0xc8                ; 02260058 c80051e3
	beq      .loc_02260070            ; 0226005C 0300000a
	cmp      r1, #0x190               ; 02260060 190e51e3
	beq      .loc_02260104            ; 02260064 2600000a
	add      sp, sp, #0x2c            ; 02260068 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226006C f08fbde8
.loc_02260070:
	ldr      r0, [sl, #0x44]          ; 02260070 44009ae5
	cmp      r0, #0                   ; 02260074 000050e3
	addne    sp, sp, #0x2c            ; 02260078 2cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226007C f08fbd18
	ldr      r0, [sl, #0x8c]          ; 02260080 8c009ae5
	mov      r1, r6                   ; 02260084 0610a0e1
	mov      r2, r5                   ; 02260088 0520a0e1
	bl       ObjSetPosition           ; 0226008C 7493f8eb
	ldr      r0, [sl, #0x8c]          ; 02260090 8c009ae5
	mov      r1, r4                   ; 02260094 0410a0e1
	mov      r3, r4                   ; 02260098 0430a0e1
	sub      r2, r4, #1               ; 0226009C 012044e2
	bl       ObjSetAnimEx             ; 022600A0 9b93f8eb
	str      r7, [sl, #0x44]          ; 022600A4 44708ae5
	str      r4, [sl, #0x4c]          ; 022600A8 4c408ae5
	ldr      r0, [sp, #0x28]          ; 022600AC 28009de5
	ldr      r1, [sl, #0x30]          ; 022600B0 30109ae5
	str      r0, [sl, #0x58]          ; 022600B4 58008ae5
	ldr      r2, [sp, #0x24]          ; 022600B8 24209de5
	mov      r0, #0x190               ; 022600BC 190ea0e3
	str      r2, [sl, #0x5c]          ; 022600C0 5c208ae5
	str      r4, [sl, #0x60]          ; 022600C4 60408ae5
	str      r4, [sl, #0x6c]          ; 022600C8 6c408ae5
	str      r4, [sl, #0x64]          ; 022600CC 64408ae5
	str      r4, [sl, #0x68]          ; 022600D0 68408ae5
	str      r4, [sl, #0x50]          ; 022600D4 50408ae5
	ldr      r1, [r1, #0x10]          ; 022600D8 101091e5
	ldrsh    r1, [r1, #0xe]           ; 022600DC fe10d1e1
	str      r1, [sl, #0x54]          ; 022600E0 54108ae5
	str      r4, [sl, #0x48]          ; 022600E4 48408ae5
	str      r0, [sl, #0x40]          ; 022600E8 40008ae5
	str      r4, [sl, #0x70]          ; 022600EC 70408ae5
	str      r6, [sl, #0x74]          ; 022600F0 74608ae5
	str      r5, [sl, #0x78]          ; 022600F4 78508ae5
	bl       Sub_022588F0             ; 022600F8 fce1ffeb
	add      sp, sp, #0x2c            ; 022600FC 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02260100 f08fbde8
.loc_02260104:
	ldr      r0, [sl, #0x78]          ; 02260104 78009ae5
	ldr      r1, [sl, #0x74]          ; 02260108 74109ae5
	sub      r2, r5, r0               ; 0226010C 002045e0
	mul      r0, r2, r2               ; 02260110 920200e0
	sub      r2, r6, r1               ; 02260114 012046e0
	mla      r1, r2, r2, r0           ; 02260118 920221e0
	ldr      r2, [sl, #0x70]          ; 0226011C 70209ae5
	ldr      r0, [sl, #0x50]          ; 02260120 50009ae5
	add      r1, r2, r1               ; 02260124 011082e0
	sub      r0, r0, #1               ; 02260128 010040e2
	str      r1, [sl, #0x70]          ; 0226012C 70108ae5
	str      r6, [sl, #0x74]          ; 02260130 74608ae5
	str      r5, [sl, #0x78]          ; 02260134 78508ae5
	str      r0, [sl, #0x50]          ; 02260138 50008ae5
	cmp      r0, #1                   ; 0226013C 010050e3
	bge      .loc_022601E0            ; 02260140 260000aa
	asr      r0, r1, #2               ; 02260144 4101a0e1
	add      r0, r1, r0, lsr #29      ; 02260148 a00e81e0
	asr      r0, r0, #3               ; 0226014C c001a0e1
	mov      r7, r4                   ; 02260150 0470a0e1
	cmp      r0, #1                   ; 02260154 010050e3
	mov      r1, #8                   ; 02260158 0810a0e3
	str      r7, [sl, #0x70]          ; 0226015C 70708ae5
	ldr      r0, [sl, #0x48]          ; 02260160 48009ae5
	movge    r7, #1                   ; 02260164 0170a0a3
	str      r1, [sl, #0x50]          ; 02260168 50108ae5
	cmp      r7, r0                   ; 0226016C 000057e1
	beq      .loc_0226018C            ; 02260170 0500000a
	ldr      r0, [sl, #0x4c]          ; 02260174 4c009ae5
	add      r0, r0, #1               ; 02260178 010080e2
	cmp      r0, #2                   ; 0226017C 020050e3
	str      r0, [sl, #0x4c]          ; 02260180 4c008ae5
	mvnlt    r7, #0                   ; 02260184 0070e0b3
	b        .loc_02260190            ; 02260188 000000ea
.loc_0226018C:
	str      r4, [sl, #0x4c]          ; 0226018C 4c408ae5
.loc_02260190:
	cmn      r7, #1                   ; 02260190 010077e3
	ldrne    r0, [sl, #0x48]          ; 02260194 48009a15
	cmpne    r0, r7                   ; 02260198 07005011
	beq      .loc_022601E0            ; 0226019C 0f00000a
	cmp      r7, #1                   ; 022601A0 010057e3
	bne      .loc_022601B4            ; 022601A4 0200001a
	ldr      r0, [sl, #0x8c]          ; 022601A8 8c009ae5
	mov      r1, #0                   ; 022601AC 0010a0e3
	b        .loc_022601C4            ; 022601B0 030000ea
.loc_022601B4:
	cmp      r7, #2                   ; 022601B4 020057e3
	bne      .loc_022601C8            ; 022601B8 0200001a
	ldr      r0, [sl, #0x8c]          ; 022601BC 8c009ae5
	mov      r1, #1                   ; 022601C0 0110a0e3
.loc_022601C4:
	bl       ObjSetAnim               ; 022601C4 4d93f8eb
.loc_022601C8:
	ldr      r0, [sl, #0x30]          ; 022601C8 30009ae5
	ldr      r0, [r0, #0x10]          ; 022601CC 100090e5
	ldrsh    r0, [r0, #0xe]           ; 022601D0 fe00d0e1
	str      r0, [sl, #0x54]          ; 022601D4 54008ae5
	str      r4, [sl, #0x4c]          ; 022601D8 4c408ae5
	str      r7, [sl, #0x48]          ; 022601DC 48708ae5
.loc_022601E0:
	ldr      r0, [sl, #0x48]          ; 022601E0 48009ae5
	cmp      r0, #0                   ; 022601E4 000050e3
	beq      .loc_022601FC            ; 022601E8 0300000a
	ldr      r0, [sl, #0x8c]          ; 022601EC 8c009ae5
	mov      r1, r6                   ; 022601F0 0610a0e1
	mov      r2, r5                   ; 022601F4 0520a0e1
	b        .loc_02260208            ; 022601F8 020000ea
.loc_022601FC:
	ldr      r1, [pc, #0x28c]         ; 022601FC 8c129fe5
	ldr      r0, [sl, #0x8c]          ; 02260200 8c009ae5
	mov      r2, r1                   ; 02260204 0120a0e1
.loc_02260208:
	bl       ObjSetPosition           ; 02260208 1593f8eb
	ldr      r0, [sl, #0x48]          ; 0226020C 48009ae5
	cmp      r0, #0                   ; 02260210 000050e3
	ldrne    r0, [sl, #0x54]          ; 02260214 54009a15
	subne    r0, r0, #1               ; 02260218 01004012
	strne    r0, [sl, #0x54]          ; 0226021C 54008a15
	cmpne    r0, #1                   ; 02260220 01005013
	addge    sp, sp, #0x2c            ; 02260224 2cd08da2
	popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02260228 f08fbda8
	mov      r0, #0x100               ; 0226022C 010ca0e3
	mvn      r8, #0                   ; 02260230 0080e0e3
	bl       Sub_022565A0             ; 02260234 d9d8ffeb
	mov      fp, r0                   ; 02260238 00b0a0e1
	mov      r0, #0x80                ; 0226023C 8000a0e3
	bl       Sub_022565A0             ; 02260240 d6d8ffeb
	str      r0, [sp, #0x10]          ; 02260244 10008de5
	mov      r0, #0x40                ; 02260248 4000a0e3
	bl       Sub_022565A0             ; 0226024C d3d8ffeb
	str      r0, [sp, #0xc]           ; 02260250 0c008de5
	ldr      r0, [sp, #0x28]          ; 02260254 28009de5
	ldr      r1, [sp, #0x24]          ; 02260258 24109de5
	mov      r2, #5                   ; 0226025C 0520a0e3
	sub      r0, r0, #2               ; 02260260 020040e2
	sub      r1, r1, #2               ; 02260264 021041e2
	mov      r3, r2                   ; 02260268 0230a0e1
	bl       Sub_022562E8             ; 0226026C 1dd8ffeb
	bl       Sub_022588F0             ; 02260270 9ee1ffeb
	ldr      r0, [sl, #0x48]          ; 02260274 48009ae5
	cmp      r0, #1                   ; 02260278 010050e3
	bne      .loc_022602A4            ; 0226027C 0800001a
	ldr      r0, [sl, #0x30]          ; 02260280 30009ae5
	ldr      r1, [sp, #0x28]          ; 02260284 28109de5
	ldr      r0, [r0, #0x10]          ; 02260288 100090e5
	ldr      r2, [sp, #0x24]          ; 0226028C 24209de5
	ldrsh    r0, [r0, #2]             ; 02260290 f200d0e1
	bl       Sub_02258E64             ; 02260294 f2e2ffeb
	cmp      r0, #0                   ; 02260298 000050e3
	movne    r8, #1                   ; 0226029C 0180a013
	b        .loc_0226035C            ; 022602A0 2d0000ea
.loc_022602A4:
	cmp      r0, #2                   ; 022602A4 020050e3
	bne      .loc_0226035C            ; 022602A8 2b00001a
	ldr      r0, [sl, #0x30]          ; 022602AC 30009ae5
	ldr      r1, [sp, #0x28]          ; 022602B0 28109de5
	ldr      r0, [r0, #0x10]          ; 022602B4 100090e5
	ldr      r2, [sp, #0x24]          ; 022602B8 24209de5
	ldrsh    r0, [r0, #8]             ; 022602BC f800d0e1
	bl       Sub_02258E64             ; 022602C0 e7e2ffeb
	cmp      r0, #0                   ; 022602C4 000050e3
	movne    r8, #1                   ; 022602C8 0180a013
	mov      sb, #0                   ; 022602CC 0090a0e3
	add      r7, sp, #0x1c            ; 022602D0 1c708de2
	add      r6, sp, #0x20            ; 022602D4 20608de2
	mov      r4, #0x1b                ; 022602D8 1b40a0e3
	mov      r5, #6                   ; 022602DC 0650a0e3
.loc_022602E0:
	str      r7, [sp]                 ; 022602E0 00708de5
	ldr      r0, [sp, #0x28]          ; 022602E4 28009de5
	ldr      r1, [sp, #0x24]          ; 022602E8 24109de5
	mov      r2, sb                   ; 022602EC 0920a0e1
	mov      r3, r6                   ; 022602F0 0630a0e1
	bl       Sub_02259898             ; 022602F4 67e5ffeb
	ldr      r1, [sp, #0x20]          ; 022602F8 20109de5
	cmp      r1, #2                   ; 022602FC 020051e3
	blt      .loc_02260350            ; 02260300 120000ba
	cmp      r1, #0x1b                ; 02260304 1b0051e3
	bge      .loc_02260350            ; 02260308 100000aa
	ldr      r2, [sp, #0x1c]          ; 0226030C 1c209de5
	cmp      r2, #2                   ; 02260310 020052e3
	blt      .loc_02260350            ; 02260314 0d0000ba
	cmp      r2, #0x14                ; 02260318 140052e3
	bge      .loc_02260350            ; 0226031C 0b0000aa
	mla      r3, r2, r4, r1           ; 02260320 921423e0
	ldr      r0, [sl, #0x38]          ; 02260324 38009ae5
	ldr      r0, [r0, #0x20]          ; 02260328 200090e5
	mla      r0, r3, r5, r0           ; 0226032C 930520e0
	ldrh     r0, [r0, #4]             ; 02260330 b400d0e1
	lsl      r0, r0, #0x1f            ; 02260334 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02260338 a00fb0e1
	ldr      r0, [sl, #0x30]          ; 0226033C 30009ae5
	addne    r8, r8, #1               ; 02260340 01808812
	ldr      r0, [r0, #0x10]          ; 02260344 100090e5
	ldrsh    r0, [r0, #0xc]           ; 02260348 fc00d0e1
	bl       Sub_02258E64             ; 0226034C c4e2ffeb
.loc_02260350:
	add      sb, sb, #1               ; 02260350 019089e2
	cmp      sb, #6                   ; 02260354 060059e3
	blt      .loc_022602E0            ; 02260358 e0ffffba
.loc_0226035C:
	cmp      r8, #0                   ; 0226035C 000058e3
	mov      r4, #0                   ; 02260360 0040a0e3
	ble      .loc_022603F0            ; 02260364 210000da
	bl       Thunk_02256558           ; 02260368 7ad8ffeb
	mov      r5, r0                   ; 0226036C 0050a0e1
	ldr      r0, [sp, #0x28]          ; 02260370 28009de5
	ldr      r1, [sp, #0x24]          ; 02260374 24109de5
	add      r2, sp, #0x18            ; 02260378 18208de2
	add      r3, sp, #0x14            ; 0226037C 14308de2
	bl       Sub_02256F70             ; 02260380 fadaffeb
	ldr      r2, [sp, #0x28]          ; 02260384 28209de5
	ldr      r1, [sp, #0x24]          ; 02260388 24109de5
	mov      r0, #0x1b                ; 0226038C 1b00a0e3
	mla      r2, r1, r0, r2           ; 02260390 912022e0
	ldr      r3, [sl, #0x3c]          ; 02260394 3c309ae5
	mov      r0, #6                   ; 02260398 0600a0e3
	ldr      r1, [r3, #0x20]          ; 0226039C 201093e5
	mov      r6, #2                   ; 022603A0 0260a0e3
	mla      r0, r2, r0, r1           ; 022603A4 921020e0
	ldrsh    r0, [r0, #2]             ; 022603A8 f200d0e1
	mov      r7, #0x20                ; 022603AC 2070a0e3
	cmp      r0, #0                   ; 022603B0 000050e3
	mov      r0, r6                   ; 022603B4 0600a0e1
	moveq    r7, #0x40                ; 022603B8 4070a003
	bl       RandRange                ; 022603BC 8c63f8eb
	str      r0, [sp]                 ; 022603C0 00008de5
	sub      r0, r6, #3               ; 022603C4 030046e2
	stmib    sp, {r0, r7}             ; 022603C8 81008de9
	ldr      r1, [sp, #0x18]          ; 022603CC 18109de5
	ldr      r2, [sp, #0x14]          ; 022603D0 14209de5
	ldr      r0, [r5, #0x30]          ; 022603D4 300095e5
	add      r1, r1, #5               ; 022603D8 051081e2
	add      r2, r2, #4               ; 022603DC 042082e2
	mov      r3, #8                   ; 022603E0 0830a0e3
	bl       Sub_02254FF0             ; 022603E4 01d3ffeb
	mov      r0, #0x100               ; 022603E8 010ca0e3
	b        .loc_02260404            ; 022603EC 040000ea
.loc_022603F0:
	mov      r0, #8                   ; 022603F0 0800a0e3
	mov      r1, #0x78                ; 022603F4 7810a0e3
	mov      r2, r4                   ; 022603F8 0420a0e1
	bl       Sub_0225C4A4             ; 022603FC 28f0ffeb
	mov      r0, #0x200               ; 02260400 020ca0e3
.loc_02260404:
	bl       Sub_022559BC             ; 02260404 6cd5ffeb
	mov      r0, fp                   ; 02260408 0b00a0e1
	bl       Sub_022589B8             ; 0226040C 69e1ffeb
	mov      r0, fp                   ; 02260410 0b00a0e1
	bl       Sub_02257FBC             ; 02260414 e8deffeb
	ldr      r0, [fp, #8]             ; 02260418 08009be5
	ldr      r1, [fp, #0x1c]          ; 0226041C 1c109be5
	bl       Memcpy_0225981C          ; 02260420 fde4ffeb
	ldr      r0, [sp, #0x10]          ; 02260424 10009de5
	mov      r1, r4                   ; 02260428 0410a0e1
	bl       Sub_02258BB8             ; 0226042C e1e1ffeb
	ldr      r0, [sp, #0x10]          ; 02260430 10009de5
	bl       Sub_02257FBC             ; 02260434 e0deffeb
	ldr      r0, [sp, #0x10]          ; 02260438 10009de5
	ldr      r1, [sp, #0x10]          ; 0226043C 10109de5
	ldr      r0, [r0, #8]             ; 02260440 080090e5
	ldr      r1, [r1, #0x1c]          ; 02260444 1c1091e5
	bl       Memcpy_0225981C          ; 02260448 f3e4ffeb
	ldr      r0, [sp, #0xc]           ; 0226044C 0c009de5
	mov      r1, fp                   ; 02260450 0b10a0e1
	mov      r2, r4                   ; 02260454 0420a0e1
	bl       Sub_02259060             ; 02260458 00e3ffeb
	ldr      r0, [sp, #0xc]           ; 0226045C 0c009de5
	bl       Sub_0225921C             ; 02260460 6de3ffeb
	ldr      r0, [sp, #0xc]           ; 02260464 0c009de5
	ldr      r1, [sp, #0xc]           ; 02260468 0c109de5
	ldr      r0, [r0, #8]             ; 0226046C 080090e5
	ldr      r1, [r1, #0x1c]          ; 02260470 1c1091e5
	bl       Memcpy_0225981C          ; 02260474 e8e4ffeb
	ldr      r0, [sl, #0x30]          ; 02260478 30009ae5
	ldr      r0, [r0, #0x10]          ; 0226047C 100090e5
	ldrsh    r0, [r0, #0xe]           ; 02260480 fe00d0e1
	str      r0, [sl, #0x54]          ; 02260484 54008ae5
	add      sp, sp, #0x2c            ; 02260488 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226048C f08fbde8
	.word    0x000003E7          ; 02260490


Sub_02260494::
; Leaf function (calls nothing)
; arm at 0x02260494, 0x20 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #0x14]          ; 02260494 14c09fe5
	mov      r1, #0                   ; 02260498 0010a0e3
	mov      r2, #0xc8                ; 0226049C c820a0e3
	str      r2, [r0, #0x40]          ; 022604A0 402080e5
	str      r1, [r0, #0x44]          ; 022604A4 441080e5
	str      r1, [r0, #0x58]          ; 022604A8 581080e5
	bx       ip                       ; 022604AC 1cff2fe1
	; func pointer -> Sub_022588F0
	.word    0x022588F0          ; 022604B0


Sub_022604B4::
; General logic (not yet identified)
; arm at 0x022604B4, 0x58 bytes
; calls: Sub_022559D4, Thunk_02256558, Memcpy_02254F1C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022604B4 38402de9
	mov      r5, r0                   ; 022604B8 0050a0e1
	ldr      r0, [r5, #0x90]          ; 022604BC 900095e5
	mvn      r4, #0                   ; 022604C0 0040e0e3
	cmp      r0, r4                   ; 022604C4 040050e1
	popeq    {r3, r4, r5, pc}         ; 022604C8 3880bd08
	bl       Sub_022559D4             ; 022604CC 40d5ffeb
	add      r1, r4, #0x3e8           ; 022604D0 fa1f84e2
	ldr      r0, [r5, #0x90]          ; 022604D4 900095e5
	mov      r2, r1                   ; 022604D8 0120a0e1
	bl       ObjSetPosition           ; 022604DC 6092f8eb
	mov      r0, #0                   ; 022604E0 0000a0e3
	mov      r1, #0xc8                ; 022604E4 c810a0e3
	str      r1, [r5, #0x40]          ; 022604E8 401085e5
	str      r0, [r5, #0x44]          ; 022604EC 440085e5
	str      r0, [r5, #0x58]          ; 022604F0 580085e5
	bl       Thunk_02256558           ; 022604F4 17d8ffeb
	cmp      r0, #0                   ; 022604F8 000050e3
	popeq    {r3, r4, r5, pc}         ; 022604FC 3880bd08
	ldr      r0, [r0, #0x30]          ; 02260500 300090e5
	bl       Memcpy_02254F1C          ; 02260504 84d2ffeb
	pop      {r3, r4, r5, pc}         ; 02260508 3880bde8

