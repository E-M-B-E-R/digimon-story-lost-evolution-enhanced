; display/display_0224F760.s  0x0224F760-0x02257738  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


BattleSub_0224F760::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0224F760, 0x90 bytes, class: display
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224F760 38402de9
	sub      sp, sp, #0x18            ; 0224F764 18d04de2
	mov      r4, #0                   ; 0224F768 0040a0e3
	mov      r5, r0                   ; 0224F76C 0050a0e1
	mov      r3, #0x11                ; 0224F770 1130a0e3
	mov      r2, #0x20                ; 0224F774 2020a0e3
	mov      r1, #0xe                 ; 0224F778 0e10a0e3
	mov      r0, r4                   ; 0224F77C 0400a0e1
	strh     r4, [sp, #0x10]          ; 0224F780 b041cde1
	strh     r4, [sp, #0x12]          ; 0224F784 b241cde1
	strh     r3, [sp, #0x14]          ; 0224F788 b431cde1
	strh     r2, [sp, #0x16]          ; 0224F78C b621cde1
	strh     r1, [sp, #0xc]           ; 0224F790 bc10cde1
	strh     r4, [sp, #0xe]           ; 0224F794 be40cde1
	bl       Display_02001A20         ; 0224F798 a0c8f6eb
	; HW: Engine B display regs
	ldr      r2, [pc, #0x48]          ; 0224F79C 48209fe5
	mov      r0, r5                   ; 0224F7A0 0500a0e1
	; HW: Engine B display regs
	ldrh     r1, [r2]                 ; 0224F7A4 b010d2e1
	and      r1, r1, #0x43            ; 0224F7A8 431001e2
	orr      r1, r1, #4               ; 0224F7AC 041081e3
	; HW: Engine B display regs
	strh     r1, [r2]                 ; 0224F7B0 b010c2e1
	bl       ImageLoad                ; 0224F7B4 5be2f8eb
	mov      r1, #3                   ; 0224F7B8 0310a0e3
	add      r2, sp, #0x10            ; 0224F7BC 10208de2
	stm      sp, {r1, r2}             ; 0224F7C0 06008de8
	add      r0, sp, #0xc             ; 0224F7C4 0c008de2
	str      r0, [sp, #8]             ; 0224F7C8 08008de5
	mov      r2, r5                   ; 0224F7CC 0520a0e1
	mov      r3, r4                   ; 0224F7D0 0430a0e1
	mov      r0, #1                   ; 0224F7D4 0100a0e3
	bl       Sub_02087A48             ; 0224F7D8 9ae0f8eb
	mov      r0, r5                   ; 0224F7DC 0500a0e1
	bl       Sub_020881FC             ; 0224F7E0 85e2f8eb
	add      sp, sp, #0x18            ; 0224F7E4 18d08de2
	pop      {r3, r4, r5, pc}         ; 0224F7E8 3880bde8
	; HW: Engine B display regs
	.word    0x0400100E          ; 0224F7EC


BattleSub_0224F7F0::
; Leaf function (calls nothing)
; arm at 0x0224F7F0, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0224F7F0 0c009fe5
	mvn      r1, #0                   ; 0224F7F4 0010e0e3
	ldr      r0, [r0]                 ; 0224F7F8 000090e5
	str      r1, [r0, #0x720]         ; 0224F7FC 201780e5
	bx       lr                       ; 0224F800 1eff2fe1
	.word    0x0225F900          ; 0224F804


BattleSub_0224F808::
; Leaf function (calls nothing)
; arm at 0x0224F808, 0xA8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224F808 70402de9
	ldr      r6, [pc, #0x98]          ; 0224F80C 98609fe5
	mov      r5, #1                   ; 0224F810 0150a0e3
	ldr      r0, [r6]                 ; 0224F814 000096e5
	mov      r4, #0                   ; 0224F818 0040a0e3
	add      r0, r0, #0x700           ; 0224F81C 070c80e2
	ldrsh    r1, [r0, #0x1e]          ; 0224F820 fe11d0e1
	cmp      r1, #0                   ; 0224F824 000051e3
	beq      .loc_0224F880            ; 0224F828 1400000a
	ldrsh    r1, [r0, #0x1c]          ; 0224F82C fc11d0e1
	mov      r3, r4                   ; 0224F830 0430a0e1
	add      r1, r1, #1               ; 0224F834 011081e2
	strh     r1, [r0, #0x1c]          ; 0224F838 bc11c0e1
	ldr      r1, [r6]                 ; 0224F83C 001096e5
	mov      r0, r5                   ; 0224F840 0500a0e1
	add      r1, r1, #0x700           ; 0224F844 071c81e2
	ldrsh    r2, [r1, #0x1c]          ; 0224F848 fc21d1e1
	mov      r1, r5                   ; 0224F84C 0510a0e1
	and      r2, r2, #0xff            ; 0224F850 ff2002e2
	bl       BgSetScroll              ; 0224F854 bdc0f8eb
	ldr      r1, [r6]                 ; 0224F858 001096e5
	mov      r0, r5                   ; 0224F85C 0500a0e1
	add      r1, r1, #0x700           ; 0224F860 071c81e2
	ldrsh    r3, [r1, #0x1c]          ; 0224F864 fc31d1e1
	mov      r1, r4                   ; 0224F868 0410a0e1
	mov      r2, r4                   ; 0224F86C 0420a0e1
	asr      r3, r3, #1               ; 0224F870 c330a0e1
	and      r3, r3, #0xff            ; 0224F874 ff3003e2
	bl       BgSetScroll              ; 0224F878 b4c0f8eb
	pop      {r4, r5, r6, pc}         ; 0224F87C 7080bde8
.loc_0224F880:
	mov      r0, r5                   ; 0224F880 0500a0e1
	mov      r1, r5                   ; 0224F884 0510a0e1
	mov      r2, r4                   ; 0224F888 0420a0e1
	mov      r3, r4                   ; 0224F88C 0430a0e1
	bl       BgSetScroll              ; 0224F890 aec0f8eb
	mov      r0, r5                   ; 0224F894 0500a0e1
	mov      r1, r4                   ; 0224F898 0410a0e1
	mov      r2, r4                   ; 0224F89C 0420a0e1
	mov      r3, r4                   ; 0224F8A0 0430a0e1
	bl       BgSetScroll              ; 0224F8A4 a9c0f8eb
	pop      {r4, r5, r6, pc}         ; 0224F8A8 7080bde8
	.word    0x0225F900          ; 0224F8AC


BattleSub_0224F8B0::
; Leaf function (calls nothing)
; arm at 0x0224F8B0, 0x8C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0224F8B0 78402de9
	sub      sp, sp, #4               ; 0224F8B4 04d04de2
	ldr      r0, [pc, #0x74]          ; 0224F8B8 74009fe5
	ldr      r0, [r0]                 ; 0224F8BC 000090e5
	add      r0, r0, #0x720           ; 0224F8C0 720e80e2
	bl       Sub_020CA8C8             ; 0224F8C4 ffebf9eb
	ldr      r6, [pc, #0x68]          ; 0224F8C8 68609fe5
	mov      r5, #0                   ; 0224F8CC 0050a0e3
	mov      r4, #0x40                ; 0224F8D0 4040a0e3
	mov      r0, r6                   ; 0224F8D4 0600a0e1
	mov      r1, r5                   ; 0224F8D8 0510a0e1
	mov      r2, r4                   ; 0224F8DC 0420a0e1
	bl       MiCpuFill8               ; 0224F8E0 a8e1f6eb
	mov      r0, r5                   ; 0224F8E4 0500a0e1
	mov      r2, r5                   ; 0224F8E8 0520a0e1
	mov      r3, r6                   ; 0224F8EC 0630a0e1
	str      r4, [sp]                 ; 0224F8F0 00408de5
	mov      r1, #2                   ; 0224F8F4 0210a0e3
	bl       Sub_0207B55C             ; 0224F8F8 17aff8eb
	str      r4, [sp]                 ; 0224F8FC 00408de5
	mov      r0, r5                   ; 0224F900 0500a0e1
	mov      r1, #1                   ; 0224F904 0110a0e3
	mov      r2, r5                   ; 0224F908 0520a0e1
	mov      r3, r6                   ; 0224F90C 0630a0e1
	bl       Sub_0207B55C             ; 0224F910 11aff8eb
	str      r4, [sp]                 ; 0224F914 00408de5
	mov      r3, r6                   ; 0224F918 0630a0e1
	mov      r0, r5                   ; 0224F91C 0500a0e1
	mov      r1, r5                   ; 0224F920 0510a0e1
	mov      r2, r5                   ; 0224F924 0520a0e1
	bl       Sub_0207B55C             ; 0224F928 0baff8eb
	add      sp, sp, #4               ; 0224F92C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224F930 7880bde8
	.word    0x0225F900          ; 0224F934
	.word    0x0225F908          ; 0224F938


BattleSub_0224F93C::
; Leaf function (calls nothing)
; arm at 0x0224F93C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0224F93C 10009fe5
	mov      r1, #1                   ; 0224F940 0110a0e3
	ldr      r0, [r0]                 ; 0224F944 000090e5
	add      r0, r0, #0xf00           ; 0224F948 0f0c80e2
	strh     r1, [r0, #0x18]          ; 0224F94C b811c0e1
	bx       lr                       ; 0224F950 1eff2fe1
	.word    0x0225F900          ; 0224F954


BattleSub_0224F958::
; Leaf function (calls nothing)
; arm at 0x0224F958, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224F958 38402de9
	ldr      r4, [pc, #0x28]          ; 0224F95C 28409fe5
	mov      r5, #0                   ; 0224F960 0050a0e3
	ldr      r1, [r4]                 ; 0224F964 001094e5
	mov      r0, r5                   ; 0224F968 0500a0e1
	add      r1, r1, #0x304           ; 0224F96C c11f81e2
	add      r2, r1, #0xc00           ; 0224F970 032b81e2
	mov      r1, #4                   ; 0224F974 0410a0e3
	bl       Memset_020CA784          ; 0224F978 81ebf9eb
	ldr      r0, [r4]                 ; 0224F97C 000094e5
	add      r0, r0, #0xf00           ; 0224F980 0f0c80e2
	strh     r5, [r0, #0x18]          ; 0224F984 b851c0e1
	pop      {r3, r4, r5, pc}         ; 0224F988 3880bde8
	.word    0x0225F900          ; 0224F98C


BattleSub_0224F990::
; Leaf function (calls nothing)
; arm at 0x0224F990, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 0224F990 18109fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 0224F994 18c09fe5
	ldr      r2, [r1]                 ; 0224F998 002091e5
	mov      r0, #0                   ; 0224F99C 0000a0e3
	add      r2, r2, #0x304           ; 0224F9A0 c12f82e2
	mov      r1, #4                   ; 0224F9A4 0410a0e3
	add      r2, r2, #0xc00           ; 0224F9A8 032b82e2
	bx       ip                       ; 0224F9AC 1cff2fe1
	.word    0x0225F900          ; 0224F9B0
	.word    0x020CA888          ; 0224F9B4


BattleSub_0224F9B8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224F9B8, 0x200 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224F9B8 f04f2de9
	sub      sp, sp, #0x54            ; 0224F9BC 54d04de2
	; ptr 0x0225F270
	ldr      r6, [pc, #0x1e0]         ; 0224F9C0 e0619fe5
	add      r5, sp, #8               ; 0224F9C4 08508de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0224F9C8 0f00b6e8
	mov      r8, r5                   ; 0224F9CC 0580a0e1
	stm      r5!, {r0, r1, r2, r3}    ; 0224F9D0 0f00a5e8
	ldm      r6!, {r0, r1, r2, r3}    ; 0224F9D4 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0224F9D8 0f00a5e8
	ldr      r4, [pc, #0x1c8]         ; 0224F9DC c8419fe5
	ldm      r6, {r0, r1}             ; 0224F9E0 030096e8
	ldr      r2, [r4]                 ; 0224F9E4 002094e5
	stm      r5, {r0, r1}             ; 0224F9E8 030085e8
	add      r0, r2, #0xf00           ; 0224F9EC 0f0c82e2
	ldrsh    r0, [r0, #0x18]          ; 0224F9F0 f801d0e1
	cmp      r0, #1                   ; 0224F9F4 010050e3
	bne      .loc_0224FAEC            ; 0224F9F8 3b00001a
	mov      sb, #0                   ; 0224F9FC 0090a0e3
	ldr      r7, [pc, #0x1a8]         ; 0224FA00 a8719fe5
	add      r6, sp, #0x30            ; 0224FA04 30608de2
	mov      r5, sb                   ; 0224FA08 0950a0e1
	mov      fp, #0x114               ; 0224FA0C 45bfa0e3
.loc_0224FA10:
	mla      sl, sb, fp, r7           ; 0224FA10 997b2ae0
	add      r0, sl, #0x600           ; 0224FA14 060c8ae2
	ldrsh    r1, [r0, #0xa0]          ; 0224FA18 f01ad0e1
	cmp      r1, #0                   ; 0224FA1C 000051e3
	blt      .loc_0224FAB8            ; 0224FA20 240000ba
	ldrsb    r1, [r0, #0xe6]          ; 0224FA24 d61ed0e1
	ldrsb    r2, [r0, #0xe7]          ; 0224FA28 d72ed0e1
	lsl      r1, r1, #1               ; 0224FA2C 8110a0e1
	cmp      r2, #2                   ; 0224FA30 020052e3
	ldr      r0, [r8, r1, lsl #2]     ; 0224FA34 010198e7
	subge    r2, r2, #1               ; 0224FA38 012042a2
	addge    r2, r2, r2, lsl #3       ; 0224FA3C 822182a0
	addge    r0, r0, r2               ; 0224FA40 020080a0
	add      r2, sl, #0x600           ; 0224FA44 062c8ae2
	ldrh     r3, [r2, #0xa8]          ; 0224FA48 b83ad2e1
	ldr      r2, [pc, #0x160]         ; 0224FA4C 60219fe5
	add      r1, r8, r1, lsl #2       ; 0224FA50 011188e0
	ldr      r1, [r1, #4]             ; 0224FA54 041091e5
	cmp      r3, r2                   ; 0224FA58 020053e1
	beq      .loc_0224FAB8            ; 0224FA5C 1500000a
	str      r0, [sp]                 ; 0224FA60 00008de5
	str      r1, [sp, #4]             ; 0224FA64 04108de5
	mov      r0, r6                   ; 0224FA68 0600a0e1
	mov      r1, #0xa                 ; 0224FA6C 0a10a0e3
	mov      r2, r5                   ; 0224FA70 0520a0e1
	mov      r3, r5                   ; 0224FA74 0530a0e1
	bl       Sub_020CA7AC             ; 0224FA78 4bebf9eb
	stm      sp, {r5, r6}             ; 0224FA7C 60008de8
	add      r0, sl, #0x600           ; 0224FA80 060c8ae2
	ldrh     r1, [r0, #0xa8]          ; 0224FA84 b81ad0e1
	ldr      r0, [r4]                 ; 0224FA88 000094e5
	mov      r2, #1                   ; 0224FA8C 0120a0e3
	add      r0, r0, #0x304           ; 0224FA90 c10f80e2
	add      r0, r0, #0xc00           ; 0224FA94 030b80e2
	add      r0, r0, sb, lsl #2       ; 0224FA98 090180e0
	and      r3, sb, #0xff            ; 0224FA9C ff3009e2
	bl       Sub_020CA7D4             ; 0224FAA0 4bebf9eb
	ldr      r0, [r4]                 ; 0224FAA4 000094e5
	mov      r1, #0x10                ; 0224FAA8 1010a0e3
	add      r0, r0, sb, lsl #2       ; 0224FAAC 090180e0
	ldr      r0, [r0, #0xf04]         ; 0224FAB0 040f90e5
	bl       ObjFlagsClear            ; 0224FAB4 7cd5f8eb
.loc_0224FAB8:
	add      r0, sb, #1               ; 0224FAB8 010089e2
	lsl      r0, r0, #0x10            ; 0224FABC 0008a0e1
	asr      sb, r0, #0x10            ; 0224FAC0 4098a0e1
	cmp      sb, #5                   ; 0224FAC4 050059e3
	blt      .loc_0224FA10            ; 0224FAC8 d0ffffba
	ldr      r0, [pc, #0xd8]          ; 0224FACC d8009fe5
	add      sp, sp, #0x54            ; 0224FAD0 54d08de2
	ldr      r0, [r0]                 ; 0224FAD4 000090e5
	add      r0, r0, #0xf00           ; 0224FAD8 0f0c80e2
	ldrsh    r1, [r0, #0x18]          ; 0224FADC f811d0e1
	add      r1, r1, #1               ; 0224FAE0 011081e2
	strh     r1, [r0, #0x18]          ; 0224FAE4 b811c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FAE8 f08fbde8
.loc_0224FAEC:
	cmp      r0, #2                   ; 0224FAEC 020050e3
	addne    sp, sp, #0x54            ; 0224FAF0 54d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FAF4 f08fbd18
	ldr      r7, [pc, #0xb0]          ; 0224FAF8 b0709fe5
	mov      sl, #0                   ; 0224FAFC 00a0a0e3
	mov      fp, #1                   ; 0224FB00 01b0a0e3
	mov      r5, #0x114               ; 0224FB04 455fa0e3
	mvn      r6, #0                   ; 0224FB08 0060e0e3
.loc_0224FB0C:
	ldr      r1, [r4]                 ; 0224FB0C 001094e5
	add      r0, r1, sl, lsl #2       ; 0224FB10 0a0181e0
	ldr      r0, [r0, #0xf04]         ; 0224FB14 040f90e5
	cmp      r0, r6                   ; 0224FB18 060050e1
	beq      .loc_0224FB8C            ; 0224FB1C 1a00000a
	mla      sb, sl, r5, r7           ; 0224FB20 9a7529e0
	ldr      r0, [sb, #0x6ac]         ; 0224FB24 ac0699e5
	cmp      r0, #0                   ; 0224FB28 000050e3
	add      r0, r1, #0x304           ; 0224FB2C c10f81e2
	add      r0, r0, #0xc00           ; 0224FB30 030b80e2
	ble      .loc_0224FB80            ; 0224FB34 110000da
	mov      r1, fp                   ; 0224FB38 0b10a0e1
	add      r0, r0, sl, lsl #2       ; 0224FB3C 0a0180e0
	bl       UiObjSetFlag2            ; 0224FB40 87ebf9eb
	add      r0, sb, #0x600           ; 0224FB44 060c89e2
	ldrsb    r1, [r0, #0xe6]          ; 0224FB48 d61ed0e1
	ldrsb    r0, [r0, #0xe7]          ; 0224FB4C d70ed0e1
	add      r2, r8, r1, lsl #3       ; 0224FB50 812188e0
	cmp      r0, #2                   ; 0224FB54 020050e3
	subge    r0, r0, #1               ; 0224FB58 010040a2
	addge    r0, r0, r0, lsl #3       ; 0224FB5C 800180a0
	ldm      r2, {r1, r2}             ; 0224FB60 060092e8
	addge    r1, r1, r0               ; 0224FB64 001081a0
	ldr      r0, [r4]                 ; 0224FB68 000094e5
	add      r0, r0, #0x304           ; 0224FB6C c10f80e2
	add      r0, r0, #0xc00           ; 0224FB70 030b80e2
	add      r0, r0, sl, lsl #2       ; 0224FB74 0a0180e0
	bl       Sub_020CA8EC             ; 0224FB78 5bebf9eb
	b        .loc_0224FB8C            ; 0224FB7C 020000ea
.loc_0224FB80:
	mov      r1, #0                   ; 0224FB80 0010a0e3
	add      r0, r0, sl, lsl #2       ; 0224FB84 0a0180e0
	bl       UiObjSetFlag2            ; 0224FB88 75ebf9eb
.loc_0224FB8C:
	add      r0, sl, #1               ; 0224FB8C 01008ae2
	lsl      r0, r0, #0x10            ; 0224FB90 0008a0e1
	asr      sl, r0, #0x10            ; 0224FB94 40a8a0e1
	cmp      sl, #5                   ; 0224FB98 05005ae3
	blt      .loc_0224FB0C            ; 0224FB9C daffffba
	add      sp, sp, #0x54            ; 0224FBA0 54d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FBA4 f08fbde8
	.word    0x0225F270          ; 0224FBA8
	.word    0x0225F900          ; 0224FBAC
	.word    0x0225FB7C          ; 0224FBB0
	.word    0x0000FFFF          ; 0224FBB4


BattleRandomFill::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224FBB8, 0x50 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224FBB8 70402de9
	ldr      r5, [pc, #0x38]          ; 0224FBBC 38509fe5
	ldr      r4, [pc, #0x38]          ; 0224FBC0 38409fe5
	mov      r6, #0                   ; 0224FBC4 0060a0e3
.loc_0224FBC8:
	mov      r0, r5                   ; 0224FBC8 0500a0e1
	bl       RandRange                ; 0224FBCC 88a5f8eb
	add      r1, r6, #1               ; 0224FBD0 011086e2
	lsl      r2, r6, #1               ; 0224FBD4 8620a0e1
	lsl      r1, r1, #0x10            ; 0224FBD8 0118a0e1
	asr      r6, r1, #0x10            ; 0224FBDC 4168a0e1
	strh     r0, [r4, r2]             ; 0224FBE0 b20084e1
	cmp      r6, #0x40                ; 0224FBE4 400056e3
	blt      .loc_0224FBC8            ; 0224FBE8 f6ffffba
	ldr      r0, [pc, #0x10]          ; 0224FBEC 10009fe5
	mov      r1, #0                   ; 0224FBF0 0010a0e3
	str      r1, [r0, #0xc]           ; 0224FBF4 0c1080e5
	pop      {r4, r5, r6, pc}         ; 0224FBF8 7080bde8
	.word    0x00007FBC          ; 0224FBFC
	.word    0x0225F9DC          ; 0224FC00
	.word    0x0225F948          ; 0224FC04


BattleRandom::
; battle_random: next of 64 numbers at 0x0225F9DC, which battle_random_fill
; makes.
; arm at 0x0224FC08, 0x34 bytes
; called from 15 known site(s)
	.arm
	ldr      r1, [pc, #0x24]          ; 0224FC08 24109fe5
	ldr      r2, [pc, #0x24]          ; 0224FC0C 24209fe5
	ldr      r3, [r1, #0xc]           ; 0224FC10 0c3091e5
	add      r0, r3, #1               ; 0224FC14 010083e2
	lsl      r3, r3, #1               ; 0224FC18 8330a0e1
	str      r0, [r1, #0xc]           ; 0224FC1C 0c0081e5
	cmp      r0, #0x40                ; 0224FC20 400050e3
	ldrsh    r0, [r2, r3]             ; 0224FC24 f30092e1
	movge    r2, #0                   ; 0224FC28 0020a0a3
	strge    r2, [r1, #0xc]           ; 0224FC2C 0c2081a5
	bx       lr                       ; 0224FC30 1eff2fe1
	.word    0x0225F948          ; 0224FC34
	.word    0x0225F9DC          ; 0224FC38


BattleSub_0224FC3C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224FC3C, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0224FC3C 00009fe5
	bx       lr                       ; 0224FC40 1eff2fe1
	.word    0x0225F9DC          ; 0224FC44


TurnSortBySpeed::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224FC48, 0x120 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224FC48 f84f2de9
	sub      sp, sp, #0x10            ; 0224FC4C 10d04de2
	mov      sb, r0                   ; 0224FC50 0090a0e1
	mov      r0, r1                   ; 0224FC54 0100a0e1
	str      r1, [sp]                 ; 0224FC58 00108de5
	cmp      r0, #2                   ; 0224FC5C 020050e3
	addlt    sp, sp, #0x10            ; 0224FC60 10d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FC64 f88fbdb8
	sub      r0, r0, #1               ; 0224FC68 010040e2
	cmp      r0, #0                   ; 0224FC6C 000050e3
	mov      r6, #0                   ; 0224FC70 0060a0e3
	addle    sp, sp, #0x10            ; 0224FC74 10d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FC78 f88fbdd8
.loc_0224FC7C:
	ldr      r0, [sp]                 ; 0224FC7C 00009de5
	sub      r7, r0, #1               ; 0224FC80 017040e2
	cmp      r7, r6                   ; 0224FC84 060057e1
	ble      .loc_0224FD4C            ; 0224FC88 2f0000da
	mov      fp, #0xc                 ; 0224FC8C 0cb0a0e3
	add      r5, sp, #4               ; 0224FC90 04508de2
	mov      r4, fp                   ; 0224FC94 0b40a0e1
.loc_0224FC98:
	mov      r0, #0xc                 ; 0224FC98 0c00a0e3
	mul      r8, r7, r0               ; 0224FC9C 970008e0
	add      sl, sb, r8               ; 0224FCA0 08a089e0
	ldr      r0, [sl, #-4]            ; 0224FCA4 04001ae5
	ldr      r1, [sl, #8]             ; 0224FCA8 08109ae5
	bl       FloatEq                  ; 0224FCAC c44ff7eb
	bne      .loc_0224FCFC            ; 0224FCB0 1100001a
	ldr      r1, [sl, #-8]            ; 0224FCB4 08101ae5
	ldr      r0, [sl, #4]             ; 0224FCB8 04009ae5
	cmp      r1, r0                   ; 0224FCBC 000051e1
	bge      .loc_0224FD40            ; 0224FCC0 1e0000aa
	mov      r1, r5                   ; 0224FCC4 0510a0e1
	mov      r2, r4                   ; 0224FCC8 0420a0e1
	mov      r0, sl                   ; 0224FCCC 0a00a0e1
	bl       MiCpuCopy8               ; 0224FCD0 0ae1f6eb
	sub      sl, r8, #0xc             ; 0224FCD4 0ca048e2
	mov      r2, r4                   ; 0224FCD8 0420a0e1
	add      r1, sb, r8               ; 0224FCDC 081089e0
	add      r0, sb, sl               ; 0224FCE0 0a0089e0
	bl       MiCpuCopy8               ; 0224FCE4 05e1f6eb
	add      r1, sb, sl               ; 0224FCE8 0a1089e0
	mov      r0, r5                   ; 0224FCEC 0500a0e1
	mov      r2, r4                   ; 0224FCF0 0420a0e1
	bl       MiCpuCopy8               ; 0224FCF4 01e1f6eb
	b        .loc_0224FD40            ; 0224FCF8 100000ea
.loc_0224FCFC:
	ldr      r0, [sl, #-4]            ; 0224FCFC 04001ae5
	ldr      r1, [sl, #8]             ; 0224FD00 08109ae5
	bl       FloatLt                  ; 0224FD04 974ff7eb
	bhs      .loc_0224FD40            ; 0224FD08 0c00002a
	mov      r1, r5                   ; 0224FD0C 0510a0e1
	mov      r2, fp                   ; 0224FD10 0b20a0e1
	mov      r0, sl                   ; 0224FD14 0a00a0e1
	bl       MiCpuCopy8               ; 0224FD18 f8e0f6eb
	sub      sl, r8, #0xc             ; 0224FD1C 0ca048e2
	mov      r2, fp                   ; 0224FD20 0b20a0e1
	add      r1, sb, r8               ; 0224FD24 081089e0
	add      r0, sb, sl               ; 0224FD28 0a0089e0
	bl       MiCpuCopy8               ; 0224FD2C f3e0f6eb
	add      r1, sb, sl               ; 0224FD30 0a1089e0
	mov      r0, r5                   ; 0224FD34 0500a0e1
	mov      r2, fp                   ; 0224FD38 0b20a0e1
	bl       MiCpuCopy8               ; 0224FD3C efe0f6eb
.loc_0224FD40:
	sub      r7, r7, #1               ; 0224FD40 017047e2
	cmp      r7, r6                   ; 0224FD44 060057e1
	bgt      .loc_0224FC98            ; 0224FD48 d2ffffca
.loc_0224FD4C:
	ldr      r0, [sp]                 ; 0224FD4C 00009de5
	add      r6, r6, #1               ; 0224FD50 016086e2
	sub      r0, r0, #1               ; 0224FD54 010040e2
	cmp      r6, r0                   ; 0224FD58 000056e1
	blt      .loc_0224FC7C            ; 0224FD5C c6ffffba
	add      sp, sp, #0x10            ; 0224FD60 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FD64 f88fbde8


TurnOrderBuild::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224FD68, 0x26C bytes
; calls: UnitsUpdateBonuses, TurnSortBySpeed, TurnSub_0224FFD8
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224FD68 f84f2de9
	ldr      r7, [pc, #0x23c]         ; 0224FD6C 3c729fe5
	mov      r8, #0                   ; 0224FD70 0080a0e3
	mov      r0, r7                   ; 0224FD74 0700a0e1
	mov      r1, r8                   ; 0224FD78 0810a0e1
	mov      r2, #0x78                ; 0224FD7C 7820a0e3
	mov      r4, #0xc                 ; 0224FD80 0c40a0e3
	bl       MiCpuFill8               ; 0224FD84 7fe0f6eb
	ldr      r5, [pc, #0x224]         ; 0224FD88 24529fe5
	ldr      r6, [pc, #0x224]         ; 0224FD8C 24629fe5
	ldr      fp, [pc, #0x224]         ; 0224FD90 24b29fe5
	mov      r1, r8                   ; 0224FD94 0810a0e1
	str      r8, [r5, #4]             ; 0224FD98 048085e5
.loc_0224FD9C:
	mov      r0, #0x114               ; 0224FD9C 450fa0e3
	mla      sl, r8, r0, r6           ; 0224FDA0 98602ae0
	ldr      r0, [sl, #0x34]          ; 0224FDA4 34009ae5
	cmp      r0, #0                   ; 0224FDA8 000050e3
	ldrsbne  r0, [sl, #0x6e]          ; 0224FDAC de06da11
	cmpne    r0, #0x10                ; 0224FDB0 10005013
	bge      .loc_0224FE50            ; 0224FDB4 250000aa
	lsl      r0, r8, #0x10            ; 0224FDB8 0808a0e1
	asr      r0, r0, #0x10            ; 0224FDBC 4008a0e1
	bl       UnitsUpdateBonuses       ; 0224FDC0 150800eb
	ldr      r1, [r5, #4]             ; 0224FDC4 041095e5
	ldrsh    r0, [sl, #0xf8]          ; 0224FDC8 f80fdae1
	mul      r2, r1, r4               ; 0224FDCC 910402e0
	str      r8, [r7, r2]             ; 0224FDD0 028087e7
	add      sb, r7, r2               ; 0224FDD4 029087e0
	bl       FloatFromS32             ; 0224FDD8 b44ff7eb
	mov      r1, r0                   ; 0224FDDC 0010a0e1
	ldr      r0, [sl, #0xc8]          ; 0224FDE0 c8009ae5
	bl       FloatAdd                 ; 0224FDE4 b352f7eb
	mov      r1, r0                   ; 0224FDE8 0010a0e1
	ldr      r0, [sl, #0xbc]          ; 0224FDEC bc009ae5
	bl       FloatAdd                 ; 0224FDF0 b052f7eb
	ldr      r1, [sl, #0x8c]          ; 0224FDF4 8c109ae5
	bl       FloatAdd                 ; 0224FDF8 ae52f7eb
	str      r0, [sb, #8]             ; 0224FDFC 080089e5
	ldrsh    r1, [sl, #0x80]          ; 0224FE00 f018dae1
	ldr      r0, [fp]                 ; 0224FE04 00009be5
	str      r1, [sb, #4]             ; 0224FE08 041089e5
	cmp      r0, #0                   ; 0224FE0C 000050e3
	beq      .loc_0224FE44            ; 0224FE10 0b00000a
	bl       #0x2266e40               ; 0224FE14 095c00eb
	cmp      r0, #0                   ; 0224FE18 000050e3
	beq      .loc_0224FE44            ; 0224FE1C 0800000a
	ldr      r0, [r5, #4]             ; 0224FE20 040095e5
	mla      sb, r0, r4, r7           ; 0224FE24 907429e0
	ldr      r0, [sb, #8]             ; 0224FE28 080099e5
	bl       FloatToDouble            ; 0224FE2C 7e4ff7eb
	ldr      r2, [pc, #0x188]         ; 0224FE30 88219fe5
	ldr      r3, [pc, #0x188]         ; 0224FE34 88319fe5
	bl       Sub_02022B90             ; 0224FE38 544bf7eb
	bl       DoubleToFloat            ; 0224FE3C e54df7eb
	str      r0, [sb, #8]             ; 0224FE40 080089e5
.loc_0224FE44:
	ldr      r0, [r5, #4]             ; 0224FE44 040095e5
	add      r1, r0, #1               ; 0224FE48 011080e2
	str      r1, [r5, #4]             ; 0224FE4C 041085e5
.loc_0224FE50:
	add      r8, r8, #1               ; 0224FE50 018088e2
	cmp      r8, #6                   ; 0224FE54 060058e3
	blt      .loc_0224FD9C            ; 0224FE58 cfffffba
	ldr      r6, [pc, #0x14c]         ; 0224FE5C 4c619fe5
	ldr      r7, [pc, #0x150]         ; 0224FE60 50719fe5
	ldr      r5, [pc, #0x148]         ; 0224FE64 48519fe5
	ldr      fp, [pc, #0x14c]         ; 0224FE68 4cb19fe5
	mov      r4, #0xc                 ; 0224FE6C 0c40a0e3
	mov      sl, #6                   ; 0224FE70 06a0a0e3
.loc_0224FE74:
	mov      r0, #0x114               ; 0224FE74 450fa0e3
	mla      sb, sl, r0, r7           ; 0224FE78 9a7029e0
	ldr      r0, [sb, #0x34]          ; 0224FE7C 340099e5
	cmp      r0, #0                   ; 0224FE80 000050e3
	ldrsbne  r0, [sb, #0x6e]          ; 0224FE84 de06d911
	cmpne    r0, #0x10                ; 0224FE88 10005013
	bge      .loc_0224FF1C            ; 0224FE8C 220000aa
	lsl      r0, sl, #0x10            ; 0224FE90 0a08a0e1
	asr      r0, r0, #0x10            ; 0224FE94 4008a0e1
	bl       UnitsUpdateBonuses       ; 0224FE98 df0700eb
	ldr      r1, [r5, #4]             ; 0224FE9C 041095e5
	ldrsh    r0, [sb, #0xf8]          ; 0224FEA0 f80fd9e1
	mul      r2, r1, r4               ; 0224FEA4 910402e0
	str      sl, [r6, r2]             ; 0224FEA8 02a086e7
	add      r8, r6, r2               ; 0224FEAC 028086e0
	bl       FloatFromS32             ; 0224FEB0 7e4ff7eb
	mov      r1, r0                   ; 0224FEB4 0010a0e1
	ldr      r0, [sb, #0xc8]          ; 0224FEB8 c80099e5
	bl       FloatAdd                 ; 0224FEBC 7d52f7eb
	mov      r1, r0                   ; 0224FEC0 0010a0e1
	ldr      r0, [sb, #0xbc]          ; 0224FEC4 bc0099e5
	bl       FloatAdd                 ; 0224FEC8 7a52f7eb
	ldr      r1, [sb, #0x8c]          ; 0224FECC 8c1099e5
	bl       FloatAdd                 ; 0224FED0 7852f7eb
	str      r0, [r8, #8]             ; 0224FED4 080088e5
	ldrsh    r1, [sb, #0x80]          ; 0224FED8 f018d9e1
	ldr      r0, [fp]                 ; 0224FEDC 00009be5
	str      r1, [r8, #4]             ; 0224FEE0 041088e5
	cmp      r0, #0                   ; 0224FEE4 000050e3
	beq      .loc_0224FF10            ; 0224FEE8 0800000a
	bl       #0x2266e40               ; 0224FEEC d35b00eb
	cmp      r0, #0                   ; 0224FEF0 000050e3
	bne      .loc_0224FF10            ; 0224FEF4 0500001a
	ldr      r0, [r5, #4]             ; 0224FEF8 040095e5
	ldr      r1, [pc, #0xc4]          ; 0224FEFC c4109fe5
	mla      r8, r0, r4, r6           ; 0224FF00 906428e0
	ldr      r0, [r8, #8]             ; 0224FF04 080098e5
	bl       FloatAdd                 ; 0224FF08 6a52f7eb
	str      r0, [r8, #8]             ; 0224FF0C 080088e5
.loc_0224FF10:
	ldr      r0, [r5, #4]             ; 0224FF10 040095e5
	add      r1, r0, #1               ; 0224FF14 011080e2
	str      r1, [r5, #4]             ; 0224FF18 041085e5
.loc_0224FF1C:
	add      sl, sl, #1               ; 0224FF1C 01a08ae2
	cmp      sl, #0xb                 ; 0224FF20 0b005ae3
	blt      .loc_0224FE74            ; 0224FF24 d2ffffba
	ldr      r4, [pc, #0x80]          ; 0224FF28 80409fe5
	mov      r5, #0xc                 ; 0224FF2C 0c50a0e3
	mov      r0, r4                   ; 0224FF30 0400a0e1
	bl       TurnSortBySpeed          ; 0224FF34 43ffffeb
	bl       TurnSub_0224FFD8         ; 0224FF38 260000eb
	mov      sl, #0                   ; 0224FF3C 00a0a0e3
	ldr      r2, [pc, #0x6c]          ; 0224FF40 6c209fe5
	ldr      r7, [pc, #0x80]          ; 0224FF44 80709fe5
	ldr      r0, [r2, #4]             ; 0224FF48 040092e5
	ldr      r3, [pc, #0x7c]          ; 0224FF4C 7c309fe5
	mov      r1, sl                   ; 0224FF50 0a10a0e1
	mov      sb, sl                   ; 0224FF54 0a90a0e1
	mov      r8, sl                   ; 0224FF58 0a80a0e1
.loc_0224FF5C:
	mul      r6, sb, r5               ; 0224FF5C 990506e0
	add      sb, sb, #1               ; 0224FF60 019089e2
	cmp      r0, sb                   ; 0224FF64 090050e1
	ldr      fp, [r4, r6]             ; 0224FF68 06b094e7
	addle    sl, sl, #1               ; 0224FF6C 01a08ad2
	movle    sb, r8                   ; 0224FF70 0890a0d1
	cmple    sl, #3                   ; 0224FF74 03005ad3
	subeq    r6, r1, #1               ; 0224FF78 01604102
	streq    r6, [r2, #8]             ; 0224FF7C 08608205
	ldrsb    r6, [r7, fp]             ; 0224FF80 db6097e1
	cmp      r6, #0                   ; 0224FF84 000056e3
	subne    r6, r6, #1               ; 0224FF88 01604612
	strbeq   fp, [r3, r1]             ; 0224FF8C 01b0c307
	addeq    r1, r1, #1               ; 0224FF90 01108102
	strbne   r6, [r7, fp]             ; 0224FF94 0b60c717
	cmp      r1, #0x80                ; 0224FF98 800051e3
	blt      .loc_0224FF5C            ; 0224FF9C eeffffba
	ldr      r0, [pc, #0xc]           ; 0224FFA0 0c009fe5
	mov      r1, #0                   ; 0224FFA4 0010a0e3
	str      r1, [r0]                 ; 0224FFA8 001080e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FFAC f88fbde8
	.word    0x0225F964          ; 0224FFB0
	.word    0x0225F948          ; 0224FFB4
	.word    0x0225FB7C          ; 0224FFB8
	.word    0x0225FB10          ; 0224FFBC
	.word    0x851EB852          ; 0224FFC0
	.word    0x3FC851EB          ; 0224FFC4
	.word    0x3E428F5C          ; 0224FFC8
	.word    0x0225F958          ; 0224FFCC
	.word    0x0225FA5C          ; 0224FFD0


BattleSub_0224FFD4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224FFD4, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0224FFD4 1eff2fe1


TurnSub_0224FFD8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224FFD8, 0x4C bytes
; calls: TurnGetCurrentUnit
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224FFD8 10402de9
	bl       TurnGetCurrentUnit       ; 0224FFDC 54c9ffeb
	mov      r4, #0                   ; 0224FFE0 0040a0e3
	ldr      lr, [pc, #0x30]          ; 0224FFE4 30e09fe5
	ldr      r3, [pc, #0x30]          ; 0224FFE8 30309fe5
	mov      r1, #1                   ; 0224FFEC 0110a0e3
	mov      ip, r4                   ; 0224FFF0 04c0a0e1
	mov      r0, #0x114               ; 0224FFF4 450fa0e3
.loc_0224FFF8:
	mla      r2, r4, r0, r3           ; 0224FFF8 943022e0
	ldrsh    r2, [r2, #0x7e]          ; 0224FFFC fe27d2e1
	strb     ip, [lr, r4]             ; 02250000 04c0cee7
	cmp      r2, #0                   ; 02250004 000052e3
	strbne   r1, [lr, r4]             ; 02250008 0410ce17
	add      r4, r4, #1               ; 0225000C 014084e2
	cmp      r4, #0xc                 ; 02250010 0c0054e3
	blt      .loc_0224FFF8            ; 02250014 f7ffffba
	pop      {r4, pc}                 ; 02250018 1080bde8
	.word    0x0225F958          ; 0225001C
	.word    0x0225FB7C          ; 02250020


TurnNext::
; Leaf function (calls nothing)
; arm at 0x02250024, 0x4C bytes
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 02250024 08402de9
	ldr      r1, [pc, #0x38]          ; 02250028 38109fe5
	ldr      lr, [r1, #4]             ; 0225002C 04e091e5
	cmp      lr, #0                   ; 02250030 00005ee3
	mvneq    r0, #0                   ; 02250034 0000e003
	popeq    {r3, pc}                 ; 02250038 0880bd08
	ldr      r2, [r1]                 ; 0225003C 002091e5
	ldr      r0, [pc, #0x24]          ; 02250040 24009fe5
	add      ip, r2, #1               ; 02250044 01c082e2
	str      ip, [r1]                 ; 02250048 00c081e5
	ldr      r3, [r1, #8]             ; 0225004C 083091e5
	ldrsb    r0, [r0, r2]             ; 02250050 d20090e1
	add      r2, lr, r3               ; 02250054 03208ee0
	sub      r2, r2, #1               ; 02250058 012042e2
	cmp      r2, ip                   ; 0225005C 0c0052e1
	strlt    r3, [r1]                 ; 02250060 003081b5
	pop      {r3, pc}                 ; 02250064 0880bde8
	.word    0x0225F948          ; 02250068
	.word    0x0225FA5C          ; 0225006C


BattleSub_02250070::
; Contains a loop
; arm at 0x02250070, 0x98 bytes
; calls: TurnNext
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02250070 70402de9
	ldr      r2, [pc, #0x84]          ; 02250074 84209fe5
	ldr      lr, [pc, #0x84]          ; 02250078 84e09fe5
	ldr      r1, [r2, #8]             ; 0225007C 081092e5
	ldr      r6, [r2, #4]             ; 02250080 046092e5
	mov      r4, #0                   ; 02250084 0040a0e3
	add      r3, r6, r1               ; 02250088 013086e0
	sub      r5, r3, #1               ; 0225008C 015043e2
	ldr      r3, [r2]                 ; 02250090 003092e5
	lsl      r0, r0, #0x18            ; 02250094 000ca0e1
.loc_02250098:
	ldrsb    ip, [lr, r3]             ; 02250098 d3c09ee1
	cmp      ip, r0, asr #24          ; 0225009C 400c5ce1
	addne    r3, r3, #1               ; 022500A0 01308312
	strne    r3, [r2]                 ; 022500A4 00308215
	bne      .loc_022500E0            ; 022500A8 0c00001a
	add      r0, r6, r1               ; 022500AC 010086e0
	sub      r4, r0, #1               ; 022500B0 014040e2
	add      ip, r3, #1               ; 022500B4 01c083e2
	cmp      r4, ip                   ; 022500B8 0c0054e1
	movlt    ip, r1                   ; 022500BC 01c0a0b1
	add      r3, ip, #1               ; 022500C0 01308ce2
	ldr      r2, [pc, #0x34]          ; 022500C4 34209fe5
	ldr      r0, [pc, #0x34]          ; 022500C8 34009fe5
	str      r3, [r2]                 ; 022500CC 003082e5
	cmp      r4, r3                   ; 022500D0 030054e1
	strlt    r1, [r2]                 ; 022500D4 001082b5
	ldrsb    r0, [r0, ip]             ; 022500D8 dc0090e1
	pop      {r4, r5, r6, pc}         ; 022500DC 7080bde8
.loc_022500E0:
	add      r4, r4, #1               ; 022500E0 014084e2
	cmp      r5, r3                   ; 022500E4 030055e1
	movlt    r3, r1                   ; 022500E8 0130a0b1
	strlt    r1, [r2]                 ; 022500EC 001082b5
	cmp      r4, #0x80                ; 022500F0 800054e3
	blt      .loc_02250098            ; 022500F4 e7ffffba
	bl       TurnNext                 ; 022500F8 c9ffffeb
	pop      {r4, r5, r6, pc}         ; 022500FC 7080bde8
	.word    0x0225F948          ; 02250100
	.word    0x0225FA5C          ; 02250104


BattleSub_02250108::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02250108, 0xA8 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02250108 f8402de9
	ldr      r2, [pc, #0x94]          ; 0225010C 94209fe5
	mov      r3, #0                   ; 02250110 0030a0e3
	ldr      r6, [r2, #8]             ; 02250114 086092e5
	ldr      r7, [r2, #4]             ; 02250118 047092e5
	ldr      r2, [r2]                 ; 0225011C 002092e5
	add      r4, r7, r6               ; 02250120 064087e0
	ldr      ip, [pc, #0x80]          ; 02250124 80c09fe5
	mov      lr, r3                   ; 02250128 03e0a0e1
	sub      r5, r4, #1               ; 0225012C 015044e2
	lsl      r1, r1, #0x18            ; 02250130 011ca0e1
.loc_02250134:
	ldrsb    r4, [ip, r2]             ; 02250134 d2409ce1
	cmp      r4, r1, asr #24          ; 02250138 410c54e1
	addne    r2, r2, #1               ; 0225013C 01208212
	bne      .loc_02250190            ; 02250140 1200001a
	add      r1, r7, r6               ; 02250144 061087e0
	add      r2, r2, #1               ; 02250148 012082e2
	sub      r1, r1, #1               ; 0225014C 011041e2
	cmp      r1, r2                   ; 02250150 020051e1
	ldr      r4, [pc, #0x50]          ; 02250154 50409fe5
	ldr      r1, [pc, #0x48]          ; 02250158 48109fe5
	movlt    r2, r6                   ; 0225015C 0620a0b1
.loc_02250160:
	ldrsb    ip, [r4, r2]             ; 02250160 d2c094e1
	add      r2, r2, #1               ; 02250164 012082e2
	str      ip, [r0, r3, lsl #2]     ; 02250168 03c180e7
	ldmib    r1, {ip, lr}             ; 0225016C 005091e9
	add      ip, ip, lr               ; 02250170 0ec08ce0
	sub      ip, ip, #1               ; 02250174 01c04ce2
	cmp      ip, r2                   ; 02250178 02005ce1
	add      r3, r3, #1               ; 0225017C 013083e2
	movlt    r2, lr                   ; 02250180 0e20a0b1
	cmp      r3, #5                   ; 02250184 050053e3
	blt      .loc_02250160            ; 02250188 f4ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0225018C f880bde8
.loc_02250190:
	add      lr, lr, #1               ; 02250190 01e08ee2
	cmp      r5, r2                   ; 02250194 020055e1
	movlt    r2, r6                   ; 02250198 0620a0b1
	cmp      lr, #0x80                ; 0225019C 80005ee3
	blt      .loc_02250134            ; 022501A0 e3ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 022501A4 f880bde8
	.word    0x0225F948          ; 022501A8
	.word    0x0225FA5C          ; 022501AC


BattleSub_022501B0::
; Contains a loop
; arm at 0x022501B0, 0x30 bytes
; calls: TurnOrderBuild, TurnGetCurrentUnit, BattleSub_02250070, TurnPlatesUpdate, TurnNext
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 022501B0 10402de9
	bl       TurnOrderBuild           ; 022501B4 ebfeffeb
	bl       TurnGetCurrentUnit       ; 022501B8 ddc8ffeb
	bl       BattleSub_02250070       ; 022501BC abffffeb
	bl       TurnPlatesUpdate         ; 022501C0 c9c6ffeb
	mov      r4, #0                   ; 022501C4 0040a0e3
.loc_022501C8:
	bl       TurnNext                 ; 022501C8 95ffffeb
	bl       TurnPlatesUpdate         ; 022501CC c6c6ffeb
	add      r4, r4, #1               ; 022501D0 014084e2
	cmp      r4, #4                   ; 022501D4 040054e3
	blt      .loc_022501C8            ; 022501D8 faffffba
	pop      {r4, pc}                 ; 022501DC 1080bde8


TurnClearActed::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022501E0, 0xA0 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022501E0 08402de9
	mov      lr, #0                   ; 022501E4 00e0a0e3
	ldr      r2, [pc, #0x8c]          ; 022501E8 8c209fe5
	mov      ip, lr                   ; 022501EC 0ec0a0e1
	mov      r1, #0x114               ; 022501F0 451fa0e3
.loc_022501F4:
	smlabb   r3, ip, r1, r2           ; 022501F4 8c2103e1
	ldrsh    r0, [r3, #0x28]          ; 022501F8 f802d3e1
	cmp      r0, #0                   ; 022501FC 000050e3
	blt      .loc_02250230            ; 02250200 0a0000ba
	ldrsb    r0, [r3, #0x6e]          ; 02250204 de06d3e1
	cmp      r0, #5                   ; 02250208 050050e3
	bge      .loc_02250230            ; 0225020C 070000aa
	ldr      r0, [r3, #0x34]          ; 02250210 340093e5
	cmp      r0, #0                   ; 02250214 000050e3
	ble      .loc_02250230            ; 02250218 040000da
	ldrsh    r0, [r3, #0x7e]          ; 0225021C fe07d3e1
	cmp      r0, #0                   ; 02250220 000050e3
	addeq    r0, lr, #1               ; 02250224 01008e02
	lsleq    r0, r0, #0x10            ; 02250228 0008a001
	asreq    lr, r0, #0x10            ; 0225022C 40e8a001
.loc_02250230:
	add      r0, ip, #1               ; 02250230 01008ce2
	lsl      r0, r0, #0x10            ; 02250234 0008a0e1
	asr      ip, r0, #0x10            ; 02250238 40c8a0e1
	cmp      ip, #0xb                 ; 0225023C 0b005ce3
	blt      .loc_022501F4            ; 02250240 ebffffba
	cmp      lr, #0                   ; 02250244 00005ee3
	popne    {r3, pc}                 ; 02250248 0880bd18
	mov      lr, #0                   ; 0225024C 00e0a0e3
	ldr      r3, [pc, #0x24]          ; 02250250 24309fe5
	mov      ip, lr                   ; 02250254 0ec0a0e1
	mov      r0, #0x114               ; 02250258 450fa0e3
.loc_0225025C:
	add      r1, lr, #1               ; 0225025C 01108ee2
	smlabb   r2, lr, r0, r3           ; 02250260 8e3002e1
	lsl      r1, r1, #0x10            ; 02250264 0118a0e1
	asr      lr, r1, #0x10            ; 02250268 41e8a0e1
	strh     ip, [r2, #0x7e]          ; 0225026C bec7c2e1
	cmp      lr, #0xb                 ; 02250270 0b005ee3
	blt      .loc_0225025C            ; 02250274 f8ffffba
	pop      {r3, pc}                 ; 02250278 0880bde8
	.word    0x0225FB7C          ; 0225027C


BattleSub_02250280::
; Contains a loop
; arm at 0x02250280, 0x30 bytes
; calls: TurnOrderBuild, BattleSub_02242170, BattleSub_022421C0, BattleSub_02250070, TurnPlatesUpdate
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 02250280 08402de9
	bl       TurnOrderBuild           ; 02250284 b7feffeb
.loc_02250288:
	bl       BattleSub_02242170       ; 02250288 b8c7ffeb
	cmp      r0, #5                   ; 0225028C 050050e3
	popge    {r3, pc}                 ; 02250290 0880bda8
	bl       BattleSub_022421C0       ; 02250294 c9c7ffeb
	bl       BattleSub_02250070       ; 02250298 74ffffeb
	lsl      r0, r0, #0x10            ; 0225029C 0008a0e1
	asrs     r0, r0, #0x10            ; 022502A0 4008b0e1
	bmi      .loc_02250288            ; 022502A4 f7ffff4a
	bl       TurnPlatesUpdate         ; 022502A8 8fc6ffeb
	b        .loc_02250288            ; 022502AC f5ffffea


Sub_022502B0::
; General logic (not yet identified)
; arm at 0x022502B0, 0x4 bytes
; called from 0 known site(s)
	.arm
	pop      {r3, pc}                 ; 022502B0 0880bde8


BattleSub_022502B4::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022502B4, 0xE0 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022502B4 38402de9
	mov      r1, #0                   ; 022502B8 0010a0e3
	ldr      ip, [pc, #0xcc]          ; 022502BC ccc09fe5
	mov      r0, r1                   ; 022502C0 0100a0e1
	mov      lr, r1                   ; 022502C4 01e0a0e1
	mov      r3, #0x114               ; 022502C8 453fa0e3
.loc_022502CC:
	smlabb   r4, lr, r3, ip           ; 022502CC 8ec304e1
	ldr      r5, [r4, #0x34]          ; 022502D0 345094e5
	cmp      r5, #0                   ; 022502D4 000055e3
	ble      .loc_022502F0            ; 022502D8 040000da
	ldrsb    r2, [r4, #0x6e]          ; 022502DC de26d4e1
	cmp      r2, #0x10                ; 022502E0 100052e3
	addlt    r0, r0, #1               ; 022502E4 010080b2
	lsllt    r0, r0, #0x10            ; 022502E8 0008a0b1
	asrlt    r0, r0, #0x10            ; 022502EC 4008a0b1
.loc_022502F0:
	cmp      r5, #0                   ; 022502F0 000055e3
	ble      .loc_0225030C            ; 022502F4 040000da
	ldrsb    r2, [r4, #0x6e]          ; 022502F8 de26d4e1
	cmp      r2, #0x10                ; 022502FC 100052e3
	addge    r1, r1, #1               ; 02250300 011081a2
	lslge    r1, r1, #0x10            ; 02250304 0118a0a1
	asrge    r1, r1, #0x10            ; 02250308 4118a0a1
.loc_0225030C:
	add      r2, lr, #1               ; 0225030C 01208ee2
	lsl      r2, r2, #0x10            ; 02250310 0228a0e1
	asr      lr, r2, #0x10            ; 02250314 42e8a0e1
	cmp      lr, #6                   ; 02250318 06005ee3
	blt      .loc_022502CC            ; 0225031C eaffffba
	mov      lr, #0                   ; 02250320 00e0a0e3
	ldr      ip, [pc, #0x64]          ; 02250324 64c09fe5
	mov      r4, lr                   ; 02250328 0e40a0e1
	mov      r3, #0x114               ; 0225032C 453fa0e3
.loc_02250330:
	smlabb   r2, r4, r3, ip           ; 02250330 84c302e1
	ldr      r2, [r2, #0x6ac]         ; 02250334 ac2692e5
	cmp      r2, #0                   ; 02250338 000052e3
	addne    r2, lr, #1               ; 0225033C 01208e12
	lslne    r2, r2, #0x10            ; 02250340 0228a011
	asrne    lr, r2, #0x10            ; 02250344 42e8a011
	add      r2, r4, #1               ; 02250348 012084e2
	lsl      r2, r2, #0x10            ; 0225034C 0228a0e1
	asr      r4, r2, #0x10            ; 02250350 4248a0e1
	cmp      r4, #5                   ; 02250354 050054e3
	blt      .loc_02250330            ; 02250358 f4ffffba
	cmp      r0, #0                   ; 0225035C 000050e3
	cmpeq    r1, #0                   ; 02250360 00005103
	moveq    r0, #1                   ; 02250364 0100a003
	popeq    {r3, r4, r5, pc}         ; 02250368 3880bd08
	cmp      r0, #0                   ; 0225036C 000050e3
	bne      .loc_02250380            ; 02250370 0200001a
	cmp      r1, #0                   ; 02250374 000051e3
	movne    r0, #2                   ; 02250378 0200a013
	popne    {r3, r4, r5, pc}         ; 0225037C 3880bd18
.loc_02250380:
	mov      r0, #0                   ; 02250380 0000a0e3
	cmp      lr, #0                   ; 02250384 00005ee3
	mvnne    r0, #0                   ; 02250388 0000e013
	pop      {r3, r4, r5, pc}         ; 0225038C 3880bde8
	.word    0x0225FB7C          ; 02250390


BattleCountLiving::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02250394, 0x60 bytes, class: memcpy
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 02250394 08402de9
	mov      r0, #0                   ; 02250398 0000a0e3
	ldr      r3, [pc, #0x4c]          ; 0225039C 4c309fe5
	mov      lr, r0                   ; 022503A0 00e0a0e1
	mov      r2, #0x114               ; 022503A4 452fa0e3
.loc_022503A8:
	smlabb   ip, lr, r2, r3           ; 022503A8 8e320ce1
	ldrsh    r1, [ip, #0x28]          ; 022503AC f812dce1
	cmp      r1, #0                   ; 022503B0 000051e3
	blt      .loc_022503D8            ; 022503B4 070000ba
	ldrsb    r1, [ip, #0x6e]          ; 022503B8 de16dce1
	cmp      r1, #0x10                ; 022503BC 100051e3
	bge      .loc_022503D8            ; 022503C0 040000aa
	ldr      r1, [ip, #0x34]          ; 022503C4 34109ce5
	cmp      r1, #0                   ; 022503C8 000051e3
	addgt    r0, r0, #1               ; 022503CC 010080c2
	lslgt    r0, r0, #0x10            ; 022503D0 0008a0c1
	asrgt    r0, r0, #0x10            ; 022503D4 4008a0c1
.loc_022503D8:
	add      r1, lr, #1               ; 022503D8 01108ee2
	lsl      r1, r1, #0x10            ; 022503DC 0118a0e1
	asr      lr, r1, #0x10            ; 022503E0 41e8a0e1
	cmp      lr, #0xb                 ; 022503E4 0b005ee3
	blt      .loc_022503A8            ; 022503E8 eeffffba
	pop      {r3, pc}                 ; 022503EC 0880bde8
	.word    0x0225FB7C          ; 022503F0


BattleGetTargets::
; battle_get_targets(side, filter): bit mask.  Filter 0 alive, 1 fainted, 3
; all, 4 confused, 5 paralysed, 6 poisoned, 7 asleep.
; arm at 0x022503F4, 0x268 bytes
; called from 10 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022503F4 70402de9
	cmp      r0, #0                   ; 022503F8 000050e3
	mov      r3, #1                   ; 022503FC 0130a0e3
	mov      r0, #0                   ; 02250400 0000a0e3
	bne      .loc_02250508            ; 02250404 3f00001a
	ldr      r2, [pc, #0x244]         ; 02250408 44229fe5
	mov      ip, r0                   ; 0225040C 00c0a0e1
.loc_02250410:
	cmp      r1, #0                   ; 02250410 000051e3
	bne      .loc_0225042C            ; 02250414 0400001a
	ldr      r4, [r2, #0x34]          ; 02250418 344092e5
	cmp      r4, #0                   ; 0225041C 000054e3
	ldrsbne  r4, [r2, #0x6e]          ; 02250420 de46d211
	cmpne    r4, #0x10                ; 02250424 10005413
	b        .loc_02250460            ; 02250428 0c0000ea
.loc_0225042C:
	cmp      r1, #1                   ; 0225042C 010051e3
	bne      .loc_02250444            ; 02250430 0300001a
	ldr      r4, [r2, #0x34]          ; 02250434 344092e5
	cmp      r4, #0                   ; 02250438 000054e3
	bne      .loc_022504EC            ; 0225043C 2a00001a
	b        .loc_02250458            ; 02250440 040000ea
.loc_02250444:
	cmp      r1, #3                   ; 02250444 030051e3
	bne      .loc_02250470            ; 02250448 0800001a
	ldrsh    r4, [r2, #0x28]          ; 0225044C f842d2e1
	cmp      r4, #0                   ; 02250450 000054e3
	blt      .loc_022504EC            ; 02250454 240000ba
.loc_02250458:
	ldrsb    r4, [r2, #0x6e]          ; 02250458 de46d2e1
	cmp      r4, #0x10                ; 0225045C 100054e3
.loc_02250460:
	lsllt    r4, r3, r4               ; 02250460 1344a0b1
	andlt    r4, r4, #0xff            ; 02250464 ff4004b2
	orrlt    r0, r0, r4               ; 02250468 040080b1
	b        .loc_022504EC            ; 0225046C 1e0000ea
.loc_02250470:
	cmp      r1, #4                   ; 02250470 040051e3
	bne      .loc_0225048C            ; 02250474 0400001a
	ldrsh    r4, [r2, #0x28]          ; 02250478 f842d2e1
	cmp      r4, #0                   ; 0225047C 000054e3
	ldrbge   r4, [r2, #0x74]          ; 02250480 7440d2a5
	cmpge    r4, #2                   ; 02250484 020054a3
	b        .loc_022504DC            ; 02250488 130000ea
.loc_0225048C:
	cmp      r1, #5                   ; 0225048C 050051e3
	bne      .loc_022504A8            ; 02250490 0400001a
	ldrsh    r4, [r2, #0x28]          ; 02250494 f842d2e1
	cmp      r4, #0                   ; 02250498 000054e3
	ldrbge   r4, [r2, #0x74]          ; 0225049C 7440d2a5
	cmpge    r4, #4                   ; 022504A0 040054a3
	b        .loc_022504DC            ; 022504A4 0c0000ea
.loc_022504A8:
	cmp      r1, #6                   ; 022504A8 060051e3
	bne      .loc_022504C4            ; 022504AC 0400001a
	ldrsh    r4, [r2, #0x28]          ; 022504B0 f842d2e1
	cmp      r4, #0                   ; 022504B4 000054e3
	ldrbge   r4, [r2, #0x74]          ; 022504B8 7440d2a5
	cmpge    r4, #1                   ; 022504BC 010054a3
	b        .loc_022504DC            ; 022504C0 050000ea
.loc_022504C4:
	cmp      r1, #7                   ; 022504C4 070051e3
	bne      .loc_022504EC            ; 022504C8 0700001a
	ldrsh    r4, [r2, #0x28]          ; 022504CC f842d2e1
	cmp      r4, #0                   ; 022504D0 000054e3
	ldrbge   r4, [r2, #0x74]          ; 022504D4 7440d2a5
	cmpge    r4, #5                   ; 022504D8 050054a3
.loc_022504DC:
	ldrsbeq  r4, [r2, #0x6e]          ; 022504DC de46d201
	lsleq    r4, r3, r4               ; 022504E0 1344a001
	andeq    r4, r4, #0xff            ; 022504E4 ff400402
	orreq    r0, r0, r4               ; 022504E8 04008001
.loc_022504EC:
	add      r4, ip, #1               ; 022504EC 01408ce2
	lsl      ip, r4, #0x10            ; 022504F0 04c8a0e1
	asr      ip, ip, #0x10            ; 022504F4 4cc8a0e1
	cmp      ip, #6                   ; 022504F8 06005ce3
	add      r2, r2, #0x114           ; 022504FC 452f82e2
	blt      .loc_02250410            ; 02250500 c2ffffba
	pop      {r4, r5, r6, pc}         ; 02250504 7080bde8
.loc_02250508:
	ldr      ip, [pc, #0x148]         ; 02250508 48c19fe5
	mov      lr, r0                   ; 0225050C 00e0a0e1
.loc_02250510:
	cmp      r1, #0                   ; 02250510 000051e3
	bne      .loc_022505F4            ; 02250514 3600001a
	ldr      r2, [ip, #0x34]          ; 02250518 34209ce5
	cmp      r2, #0                   ; 0225051C 000052e3
	beq      .loc_02250638            ; 02250520 4400000a
	ldrsb    r2, [ip, #0x6e]          ; 02250524 de26dce1
	ldrsb    r4, [ip, #0x6f]          ; 02250528 df46dce1
	lsl      r5, r3, r2               ; 0225052C 1352a0e1
	and      r5, r5, #0xff            ; 02250530 ff5005e2
	cmp      r4, #5                   ; 02250534 050054e3
	orr      r0, r0, r5               ; 02250538 050080e1
	addls    pc, pc, r4, lsl #2       ; 0225053C 04f18f90
	b        .loc_02250638            ; 02250540 3c0000ea
.loc_02250544:
	b        .loc_02250638            ; 02250544 3b0000ea
.loc_02250548:
	b        .loc_02250638            ; 02250548 3a0000ea
.loc_0225054C:
	b        .loc_0225055C            ; 0225054C 020000ea
.loc_02250550:
	b        .loc_02250570            ; 02250550 060000ea
.loc_02250554:
	b        .loc_0225058C            ; 02250554 0c0000ea
.loc_02250558:
	b        .loc_022505C0            ; 02250558 180000ea
.loc_0225055C:
	add      r2, r2, #1               ; 0225055C 012082e2
	lsl      r2, r3, r2               ; 02250560 1322a0e1
	and      r2, r2, #0xff            ; 02250564 ff2002e2
	orr      r0, r0, r2               ; 02250568 020080e1
	b        .loc_02250638            ; 0225056C 310000ea
.loc_02250570:
	add      r4, r2, #1               ; 02250570 014082e2
	lsl      r4, r3, r4               ; 02250574 1344a0e1
	add      r2, r2, #2               ; 02250578 022082e2
	lsl      r2, r3, r2               ; 0225057C 1322a0e1
	and      r4, r4, #0xff            ; 02250580 ff4004e2
	orr      r4, r0, r4               ; 02250584 044080e1
	b        .loc_022505B4            ; 02250588 090000ea
.loc_0225058C:
	add      r4, r2, #1               ; 0225058C 014082e2
	lsl      r5, r3, r4               ; 02250590 1354a0e1
	add      r4, r2, #2               ; 02250594 024082e2
	lsl      r4, r3, r4               ; 02250598 1344a0e1
	add      r2, r2, #3               ; 0225059C 032082e2
	and      r5, r5, #0xff            ; 022505A0 ff5005e2
	lsl      r2, r3, r2               ; 022505A4 1322a0e1
	orr      r5, r0, r5               ; 022505A8 055080e1
.loc_022505AC:
	and      r0, r4, #0xff            ; 022505AC ff0004e2
	orr      r4, r5, r0               ; 022505B0 004085e1
.loc_022505B4:
	and      r0, r2, #0xff            ; 022505B4 ff0002e2
	orr      r0, r4, r0               ; 022505B8 000084e1
	b        .loc_02250638            ; 022505BC 1d0000ea
.loc_022505C0:
	add      r4, r2, #1               ; 022505C0 014082e2
	lsl      r6, r3, r4               ; 022505C4 1364a0e1
	add      r4, r2, #2               ; 022505C8 024082e2
	lsl      r5, r3, r4               ; 022505CC 1354a0e1
	add      r4, r2, #3               ; 022505D0 034082e2
	and      r6, r6, #0xff            ; 022505D4 ff6006e2
	lsl      r4, r3, r4               ; 022505D8 1344a0e1
	add      r2, r2, #4               ; 022505DC 042082e2
	lsl      r2, r3, r2               ; 022505E0 1322a0e1
	orr      r6, r0, r6               ; 022505E4 066080e1
	and      r0, r5, #0xff            ; 022505E8 ff0005e2
	orr      r5, r6, r0               ; 022505EC 005086e1
	b        .loc_022505AC            ; 022505F0 edffffea
.loc_022505F4:
	cmp      r1, #1                   ; 022505F4 010051e3
	bne      .loc_02250618            ; 022505F8 0600001a
	ldr      r2, [ip, #0x34]          ; 022505FC 34209ce5
	cmp      r2, #0                   ; 02250600 000052e3
	ldrsbeq  r2, [ip, #0x6e]          ; 02250604 de26dc01
	lsleq    r2, r3, r2               ; 02250608 1322a001
	andeq    r2, r2, #0xff            ; 0225060C ff200202
	orreq    r0, r0, r2               ; 02250610 02008001
	b        .loc_02250638            ; 02250614 070000ea
.loc_02250618:
	cmp      r1, #2                   ; 02250618 020051e3
	bne      .loc_02250638            ; 0225061C 0500001a
	ldr      r2, [ip, #0x34]          ; 02250620 34209ce5
	cmp      r2, #0                   ; 02250624 000052e3
	ldrsbne  r2, [ip, #0x6e]          ; 02250628 de26dc11
	lslne    r2, r3, r2               ; 0225062C 1322a011
	andne    r2, r2, #0xff            ; 02250630 ff200212
	orrne    r0, r0, r2               ; 02250634 02008011
.loc_02250638:
	add      r2, lr, #1               ; 02250638 01208ee2
	lsl      r2, r2, #0x10            ; 0225063C 0228a0e1
	asr      lr, r2, #0x10            ; 02250640 42e8a0e1
	cmp      lr, #5                   ; 02250644 05005ee3
	add      ip, ip, #0x114           ; 02250648 45cf8ce2
	blt      .loc_02250510            ; 0225064C afffffba
	pop      {r4, r5, r6, pc}         ; 02250650 7080bde8
	.word    0x0225FB7C          ; 02250654
	.word    0x022601F4          ; 02250658


BattleFindUnitIndex::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225065C, 0x20C bytes
; called from 28 known site(s)
	.arm
	push     {r3, lr}                 ; 0225065C 08402de9
	cmp      r1, #0                   ; 02250660 000051e3
	bne      .loc_022506A4            ; 02250664 0e00001a
	ldr      r3, [pc, #0x1f4]         ; 02250668 f4319fe5
	mov      ip, #0                   ; 0225066C 00c0a0e3
	mov      r2, #0x114               ; 02250670 452fa0e3
.loc_02250674:
	smlabb   r1, ip, r2, r3           ; 02250674 8c3201e1
	ldrsb    r1, [r1, #0x6e]          ; 02250678 de16d1e1
	cmp      r0, r1                   ; 0225067C 010050e1
	lsleq    r0, ip, #0x10            ; 02250680 0c08a001
	asreq    r0, r0, #0x10            ; 02250684 4008a001
	popeq    {r3, pc}                 ; 02250688 0880bd08
	add      r1, ip, #1               ; 0225068C 01108ce2
	lsl      r1, r1, #0x10            ; 02250690 0118a0e1
	asr      ip, r1, #0x10            ; 02250694 41c8a0e1
	cmp      ip, #6                   ; 02250698 06005ce3
	blt      .loc_02250674            ; 0225069C f4ffffba
	b        .loc_0225085C            ; 022506A0 6d0000ea
.loc_022506A4:
	cmp      r1, #1                   ; 022506A4 010051e3
	bne      .loc_02250814            ; 022506A8 5900001a
	ldr      r1, [pc, #0x1b0]         ; 022506AC b0119fe5
	mov      r2, #0                   ; 022506B0 0020a0e3
	mov      r3, #0x114               ; 022506B4 453fa0e3
.loc_022506B8:
	mla      ip, r2, r3, r1           ; 022506B8 92132ce0
	add      ip, ip, #0x600           ; 022506BC 06cc8ce2
	ldrsb    lr, [ip, #0xe6]          ; 022506C0 d6eedce1
	cmp      r0, lr                   ; 022506C4 0e0050e1
	addeq    r0, r2, #6               ; 022506C8 06008202
	lsleq    r0, r0, #0x10            ; 022506CC 0008a001
	asreq    r0, r0, #0x10            ; 022506D0 4008a001
	popeq    {r3, pc}                 ; 022506D4 0880bd08
	ldrsb    ip, [ip, #0xe7]          ; 022506D8 d7cedce1
	cmp      ip, #5                   ; 022506DC 05005ce3
	addls    pc, pc, ip, lsl #2       ; 022506E0 0cf18f90
	b        .loc_022507FC            ; 022506E4 440000ea
.loc_022506E8:
	b        .loc_022507FC            ; 022506E8 430000ea
.loc_022506EC:
	b        .loc_022507FC            ; 022506EC 420000ea
.loc_022506F0:
	b        .loc_02250700            ; 022506F0 020000ea
.loc_022506F4:
	b        .loc_0225071C            ; 022506F4 080000ea
.loc_022506F8:
	b        .loc_02250750            ; 022506F8 140000ea
.loc_022506FC:
	b        .loc_0225079C            ; 022506FC 260000ea
.loc_02250700:
	add      ip, lr, #1               ; 02250700 01c08ee2
	cmp      r0, ip                   ; 02250704 0c0050e1
	bne      .loc_022507FC            ; 02250708 3b00001a
	add      r0, r2, #6               ; 0225070C 060082e2
	lsl      r0, r0, #0x10            ; 02250710 0008a0e1
	asr      r0, r0, #0x10            ; 02250714 4008a0e1
	pop      {r3, pc}                 ; 02250718 0880bde8
.loc_0225071C:
	add      ip, lr, #1               ; 0225071C 01c08ee2
	cmp      r0, ip                   ; 02250720 0c0050e1
	addeq    r0, r2, #6               ; 02250724 06008202
	lsleq    r0, r0, #0x10            ; 02250728 0008a001
	asreq    r0, r0, #0x10            ; 0225072C 4008a001
	popeq    {r3, pc}                 ; 02250730 0880bd08
	add      ip, lr, #2               ; 02250734 02c08ee2
	cmp      r0, ip                   ; 02250738 0c0050e1
	bne      .loc_022507FC            ; 0225073C 2e00001a
	add      r0, r2, #6               ; 02250740 060082e2
	lsl      r0, r0, #0x10            ; 02250744 0008a0e1
	asr      r0, r0, #0x10            ; 02250748 4008a0e1
	pop      {r3, pc}                 ; 0225074C 0880bde8
.loc_02250750:
	add      ip, lr, #1               ; 02250750 01c08ee2
	cmp      r0, ip                   ; 02250754 0c0050e1
	addeq    r0, r2, #6               ; 02250758 06008202
	lsleq    r0, r0, #0x10            ; 0225075C 0008a001
	asreq    r0, r0, #0x10            ; 02250760 4008a001
	popeq    {r3, pc}                 ; 02250764 0880bd08
	add      ip, lr, #2               ; 02250768 02c08ee2
	cmp      r0, ip                   ; 0225076C 0c0050e1
	addeq    r0, r2, #6               ; 02250770 06008202
	lsleq    r0, r0, #0x10            ; 02250774 0008a001
	asreq    r0, r0, #0x10            ; 02250778 4008a001
	popeq    {r3, pc}                 ; 0225077C 0880bd08
	add      ip, lr, #3               ; 02250780 03c08ee2
	cmp      r0, ip                   ; 02250784 0c0050e1
	bne      .loc_022507FC            ; 02250788 1b00001a
	add      r0, r2, #6               ; 0225078C 060082e2
	lsl      r0, r0, #0x10            ; 02250790 0008a0e1
	asr      r0, r0, #0x10            ; 02250794 4008a0e1
	pop      {r3, pc}                 ; 02250798 0880bde8
.loc_0225079C:
	add      ip, lr, #1               ; 0225079C 01c08ee2
	cmp      r0, ip                   ; 022507A0 0c0050e1
	addeq    r0, r2, #6               ; 022507A4 06008202
	lsleq    r0, r0, #0x10            ; 022507A8 0008a001
	asreq    r0, r0, #0x10            ; 022507AC 4008a001
	popeq    {r3, pc}                 ; 022507B0 0880bd08
	add      ip, lr, #2               ; 022507B4 02c08ee2
	cmp      r0, ip                   ; 022507B8 0c0050e1
	addeq    r0, r2, #6               ; 022507BC 06008202
	lsleq    r0, r0, #0x10            ; 022507C0 0008a001
	asreq    r0, r0, #0x10            ; 022507C4 4008a001
	popeq    {r3, pc}                 ; 022507C8 0880bd08
	add      ip, lr, #3               ; 022507CC 03c08ee2
	cmp      r0, ip                   ; 022507D0 0c0050e1
	addeq    r0, r2, #6               ; 022507D4 06008202
	lsleq    r0, r0, #0x10            ; 022507D8 0008a001
	asreq    r0, r0, #0x10            ; 022507DC 4008a001
	popeq    {r3, pc}                 ; 022507E0 0880bd08
	add      ip, lr, #4               ; 022507E4 04c08ee2
	cmp      r0, ip                   ; 022507E8 0c0050e1
	addeq    r0, r2, #6               ; 022507EC 06008202
	lsleq    r0, r0, #0x10            ; 022507F0 0008a001
	asreq    r0, r0, #0x10            ; 022507F4 4008a001
	popeq    {r3, pc}                 ; 022507F8 0880bd08
.loc_022507FC:
	add      r2, r2, #1               ; 022507FC 012082e2
	lsl      r2, r2, #0x10            ; 02250800 0228a0e1
	asr      r2, r2, #0x10            ; 02250804 4228a0e1
	cmp      r2, #5                   ; 02250808 050052e3
	blt      .loc_022506B8            ; 0225080C a9ffffba
	b        .loc_0225085C            ; 02250810 110000ea
.loc_02250814:
	cmp      r1, #2                   ; 02250814 020051e3
	bne      .loc_0225085C            ; 02250818 0f00001a
	ldr      r3, [pc, #0x40]          ; 0225081C 40309fe5
	mov      ip, #0                   ; 02250820 00c0a0e3
	mov      r2, #0x114               ; 02250824 452fa0e3
.loc_02250828:
	mla      r1, ip, r2, r3           ; 02250828 9c3221e0
	add      r1, r1, #0x600           ; 0225082C 061c81e2
	ldrsb    r1, [r1, #0xe6]          ; 02250830 d61ed1e1
	cmp      r0, r1                   ; 02250834 010050e1
	addeq    r0, ip, #6               ; 02250838 06008c02
	lsleq    r0, r0, #0x10            ; 0225083C 0008a001
	asreq    r0, r0, #0x10            ; 02250840 4008a001
	popeq    {r3, pc}                 ; 02250844 0880bd08
	add      r1, ip, #1               ; 02250848 01108ce2
	lsl      r1, r1, #0x10            ; 0225084C 0118a0e1
	asr      ip, r1, #0x10            ; 02250850 41c8a0e1
	cmp      ip, #5                   ; 02250854 05005ce3
	blt      .loc_02250828            ; 02250858 f2ffffba
.loc_0225085C:
	mvn      r0, #0                   ; 0225085C 0000e0e3
	pop      {r3, pc}                 ; 02250860 0880bde8
	.word    0x0225FB7C          ; 02250864


Sub_02250868::
; Leaf function (calls nothing)
; arm at 0x02250868, 0x40 bytes
; called from 2 known site(s)
	.arm
	tst      r0, #1                   ; 02250868 010010e3
	movne    r0, #0                   ; 0225086C 0000a013
	bxne     lr                       ; 02250870 1eff2f11
	tst      r0, #2                   ; 02250874 020010e3
	movne    r0, #1                   ; 02250878 0100a013
	bxne     lr                       ; 0225087C 1eff2f11
	tst      r0, #4                   ; 02250880 040010e3
	movne    r0, #2                   ; 02250884 0200a013
	bxne     lr                       ; 02250888 1eff2f11
	tst      r0, #8                   ; 0225088C 080010e3
	movne    r0, #3                   ; 02250890 0300a013
	bxne     lr                       ; 02250894 1eff2f11
	tst      r0, #0x10                ; 02250898 100010e3
	movne    r0, #4                   ; 0225089C 0400a013
	moveq    r0, #0                   ; 022508A0 0000a003
	bx       lr                       ; 022508A4 1eff2fe1


Sub_022508A8::
; Leaf function (calls nothing)
; arm at 0x022508A8, 0x7C bytes
; called from 2 known site(s)
	.arm
	cmp      r1, #0                   ; 022508A8 000051e3
	bne      .loc_022508F0            ; 022508AC 0f00001a
	tst      r0, #1                   ; 022508B0 010010e3
	movne    r0, #0                   ; 022508B4 0000a013
	bxne     lr                       ; 022508B8 1eff2f11
	tst      r0, #2                   ; 022508BC 020010e3
	movne    r0, #1                   ; 022508C0 0100a013
	bxne     lr                       ; 022508C4 1eff2f11
	tst      r0, #4                   ; 022508C8 040010e3
	movne    r0, #2                   ; 022508CC 0200a013
	bxne     lr                       ; 022508D0 1eff2f11
	tst      r0, #8                   ; 022508D4 080010e3
	movne    r0, #3                   ; 022508D8 0300a013
	bxne     lr                       ; 022508DC 1eff2f11
	tst      r0, #0x10                ; 022508E0 100010e3
	movne    r0, #4                   ; 022508E4 0400a013
	moveq    r0, #0                   ; 022508E8 0000a003
	bx       lr                       ; 022508EC 1eff2fe1
.loc_022508F0:
	tst      r0, #0x10                ; 022508F0 100010e3
	movne    r0, #4                   ; 022508F4 0400a013
	bxne     lr                       ; 022508F8 1eff2f11
	tst      r0, #8                   ; 022508FC 080010e3
	movne    r0, #3                   ; 02250900 0300a013
	bxne     lr                       ; 02250904 1eff2f11
	tst      r0, #4                   ; 02250908 040010e3
	movne    r0, #2                   ; 0225090C 0200a013
	bxne     lr                       ; 02250910 1eff2f11
	tst      r0, #2                   ; 02250914 020010e3
	movne    r0, #1                   ; 02250918 0100a013
	moveq    r0, #0                   ; 0225091C 0000a003
	bx       lr                       ; 02250920 1eff2fe1


BattleListPlayers::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02250924, 0x74 bytes, class: memcpy
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02250924 08402de9
	mov      r3, #0                   ; 02250928 0030a0e3
	mvn      r2, #0                   ; 0225092C 0020e0e3
.loc_02250930:
	add      r1, r3, #1               ; 02250930 011083e2
	lsl      r1, r1, #0x10            ; 02250934 0118a0e1
	strb     r2, [r0, r3]             ; 02250938 0320c0e7
	asr      r3, r1, #0x10            ; 0225093C 4138a0e1
	cmp      r3, #8                   ; 02250940 080053e3
	blt      .loc_02250930            ; 02250944 f9ffffba
	ldr      r3, [pc, #0x44]          ; 02250948 44309fe5
	mov      lr, #0                   ; 0225094C 00e0a0e3
	mov      r2, #0x114               ; 02250950 452fa0e3
.loc_02250954:
	smlabb   ip, lr, r2, r3           ; 02250954 8e320ce1
	ldrb     r1, [ip, #0x70]          ; 02250958 7010dce5
	cmp      r1, #0                   ; 0225095C 000051e3
	beq      .loc_0225097C            ; 02250960 0500000a
	ldrsb    r1, [ip, #0x6e]          ; 02250964 de16dce1
	cmp      r1, #0x10                ; 02250968 100051e3
	strblt   lr, [r0, r1]             ; 0225096C 01e0c0b7
	andge    r1, r1, #0xf             ; 02250970 0f1001a2
	addge    r1, r0, r1               ; 02250974 011080a0
	strbge   lr, [r1, #5]             ; 02250978 05e0c1a5
.loc_0225097C:
	add      r1, lr, #1               ; 0225097C 01108ee2
	lsl      r1, r1, #0x10            ; 02250980 0118a0e1
	asr      lr, r1, #0x10            ; 02250984 41e8a0e1
	cmp      lr, #6                   ; 02250988 06005ee3
	blt      .loc_02250954            ; 0225098C f0ffffba
	pop      {r3, pc}                 ; 02250990 0880bde8
	.word    0x0225FB7C          ; 02250994


BattleListEnemies::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02250998, 0x6C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250998 08402de9
	mov      r3, #0                   ; 0225099C 0030a0e3
	mvn      r2, #0                   ; 022509A0 0020e0e3
.loc_022509A4:
	add      r1, r3, #1               ; 022509A4 011083e2
	lsl      r1, r1, #0x10            ; 022509A8 0118a0e1
	strb     r2, [r0, r3]             ; 022509AC 0320c0e7
	asr      r3, r1, #0x10            ; 022509B0 4138a0e1
	cmp      r3, #5                   ; 022509B4 050053e3
	blt      .loc_022509A4            ; 022509B8 f9ffffba
	ldr      ip, [pc, #0x3c]          ; 022509BC 3cc09fe5
	mov      lr, #0                   ; 022509C0 00e0a0e3
	mov      r2, #0x114               ; 022509C4 452fa0e3
.loc_022509C8:
	mla      r3, lr, r2, ip           ; 022509C8 9ec223e0
	ldrb     r1, [r3, #0x6e8]         ; 022509CC e816d3e5
	cmp      r1, #0                   ; 022509D0 000051e3
	addne    r1, r3, #0x600           ; 022509D4 061c8312
	ldrsbne  r3, [r1, #0xe6]          ; 022509D8 d63ed111
	cmpne    r3, #0x10                ; 022509DC 10005313
	addlt    r1, lr, #6               ; 022509E0 06108eb2
	strblt   r1, [r0, r3]             ; 022509E4 0310c0b7
	add      r1, lr, #1               ; 022509E8 01108ee2
	lsl      r1, r1, #0x10            ; 022509EC 0118a0e1
	asr      lr, r1, #0x10            ; 022509F0 41e8a0e1
	cmp      lr, #5                   ; 022509F4 05005ee3
	blt      .loc_022509C8            ; 022509F8 f2ffffba
	pop      {r3, pc}                 ; 022509FC 0880bde8
	.word    0x0225FB7C          ; 02250A00


BattleHasReserve::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02250A04, 0x5C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02250A04 08402de9
	mov      lr, #0                   ; 02250A08 00e0a0e3
	ldr      r2, [pc, #0x48]          ; 02250A0C 48209fe5
	mov      ip, lr                   ; 02250A10 0ec0a0e1
	mov      r1, #0x114               ; 02250A14 451fa0e3
.loc_02250A18:
	smlabb   r3, ip, r1, r2           ; 02250A18 8c2103e1
	ldrsb    r0, [r3, #0x6e]          ; 02250A1C de06d3e1
	cmp      r0, #0x10                ; 02250A20 100050e3
	ldrge    r0, [r3, #0x34]          ; 02250A24 340093a5
	cmpge    r0, #0                   ; 02250A28 000050a3
	addgt    r0, lr, #1               ; 02250A2C 01008ec2
	lslgt    r0, r0, #0x10            ; 02250A30 0008a0c1
	asrgt    lr, r0, #0x10            ; 02250A34 40e8a0c1
	add      r0, ip, #1               ; 02250A38 01008ce2
	lsl      r0, r0, #0x10            ; 02250A3C 0008a0e1
	asr      ip, r0, #0x10            ; 02250A40 40c8a0e1
	cmp      ip, #6                   ; 02250A44 06005ce3
	blt      .loc_02250A18            ; 02250A48 f2ffffba
	mov      r0, #1                   ; 02250A4C 0100a0e3
	cmp      lr, #0                   ; 02250A50 00005ee3
	moveq    r0, #0                   ; 02250A54 0000a003
	pop      {r3, pc}                 ; 02250A58 0880bde8
	.word    0x0225FB7C          ; 02250A5C


BattleSub_02250A60::
; Leaf function (calls nothing)
; arm at 0x02250A60, 0x34 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 02250A60 0010a0e3
	tst      r0, #1                   ; 02250A64 010010e3
	orrne    r1, r1, #0x10            ; 02250A68 10108113
	tst      r0, #2                   ; 02250A6C 020010e3
	orrne    r1, r1, #8               ; 02250A70 08108113
	tst      r0, #4                   ; 02250A74 040010e3
	orrne    r1, r1, #4               ; 02250A78 04108113
	tst      r0, #8                   ; 02250A7C 080010e3
	orrne    r1, r1, #2               ; 02250A80 02108113
	tst      r0, #0x10                ; 02250A84 100010e3
	orrne    r1, r1, #1               ; 02250A88 01108113
	mov      r0, r1                   ; 02250A8C 0100a0e1
	bx       lr                       ; 02250A90 1eff2fe1


BattleSub_02250A94::
; Leaf function (calls nothing)
; arm at 0x02250A94, 0x18 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #6                   ; 02250A94 060050e3
	addlt    r0, r0, #6               ; 02250A98 060080b2
	subge    r0, r0, #6               ; 02250A9C 060040a2
	lsl      r0, r0, #0x10            ; 02250AA0 0008a0e1
	asr      r0, r0, #0x10            ; 02250AA4 4008a0e1
	bx       lr                       ; 02250AA8 1eff2fe1


AiChooseHealTarget::
; Uses multiply instructions
; Contains a loop
; arm at 0x02250AAC, 0x314 bytes
; calls: BattleGetTargets, MaskCountCommon, BattleFindUnitIndex
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02250AAC f04f2de9
	sub      sp, sp, #0x1c            ; 02250AB0 1cd04de2
	str      r2, [sp]                 ; 02250AB4 00208de5
	sub      r2, r2, #2               ; 02250AB8 022042e2
	lsl      r2, r2, #0x10            ; 02250ABC 0228a0e1
	asr      r2, r2, #0x10            ; 02250AC0 4228a0e1
	lsl      r2, r2, #0x10            ; 02250AC4 0228a0e1
	lsr      r2, r2, #0x10            ; 02250AC8 2228a0e1
	mov      sl, r0                   ; 02250ACC 00a0a0e1
	mov      sb, r1                   ; 02250AD0 0190a0e1
	cmp      r2, #1                   ; 02250AD4 010052e3
	mov      r5, #0                   ; 02250AD8 0050a0e3
	bhi      .loc_02250C80            ; 02250ADC 6700008a
	mov      r0, r5                   ; 02250AE0 0500a0e1
	mov      r1, r5                   ; 02250AE4 0510a0e1
	bl       BattleGetTargets         ; 02250AE8 41feffeb
	str      r0, [sp, #4]             ; 02250AEC 04008de5
	ldr      r0, [sp]                 ; 02250AF0 00009de5
	mov      r6, #0x64                ; 02250AF4 6460a0e3
	cmp      r0, #3                   ; 02250AF8 030050e3
	moveq    r6, r5                   ; 02250AFC 0560a001
	mvn      r5, #0                   ; 02250B00 0050e0e3
	mov      r4, #0                   ; 02250B04 0040a0e3
.loc_02250B08:
	ldr      r0, [pc, #0x2a4]         ; 02250B08 a4029fe5
	mov      r1, #0x114               ; 02250B0C 451fa0e3
	mla      r1, r4, r1, r0           ; 02250B10 940121e0
	ldrsh    r0, [r1, #0x28]          ; 02250B14 f802d1e1
	cmp      r0, #0                   ; 02250B18 000050e3
	blt      .loc_02250B9C            ; 02250B1C 1e0000ba
	ldrsb    fp, [r1, #0x6e]          ; 02250B20 deb6d1e1
	cmp      fp, #0x10                ; 02250B24 10005be3
	bge      .loc_02250B9C            ; 02250B28 1b0000aa
	ldr      r8, [r1, #0x38]          ; 02250B2C 388091e5
	ldr      r0, [pc, #0x280]         ; 02250B30 80029fe5
	ldr      r7, [r1, #0x34]          ; 02250B34 347091e5
	smull    r1, r2, r0, r8           ; 02250B38 9018c2e0
	add      r2, r2, r8, lsr #31      ; 02250B3C a82f82e0
	cmp      r7, r2                   ; 02250B40 020057e1
	bge      .loc_02250B7C            ; 02250B44 0c0000aa
	cmp      r7, #0                   ; 02250B48 000057e3
	ble      .loc_02250B7C            ; 02250B4C 0a0000da
	ldr      r0, [sp]                 ; 02250B50 00009de5
	cmp      r0, #2                   ; 02250B54 020050e3
	bne      .loc_02250B7C            ; 02250B58 0700001a
	mov      r0, #0x64                ; 02250B5C 6400a0e3
	mul      r0, r7, r0               ; 02250B60 970000e0
	mov      r1, r8                   ; 02250B64 0810a0e1
	bl       MathSdivSoft             ; 02250B68 fe4cf7eb
	cmp      r6, r0                   ; 02250B6C 000056e1
	lslgt    r0, r0, #0x10            ; 02250B70 0008a0c1
	movgt    r5, fp                   ; 02250B74 0b50a0c1
	asrgt    r6, r0, #0x10            ; 02250B78 4068a0c1
.loc_02250B7C:
	cmp      r7, #0                   ; 02250B7C 000057e3
	ldrle    r0, [sp]                 ; 02250B80 00009dd5
	cmple    r0, #3                   ; 02250B84 030050d3
	bne      .loc_02250B9C            ; 02250B88 0300001a
	cmp      r6, r8                   ; 02250B8C 080056e1
	lsllt    r0, r8, #0x10            ; 02250B90 0808a0b1
	movlt    r5, fp                   ; 02250B94 0b50a0b1
	asrlt    r6, r0, #0x10            ; 02250B98 4068a0b1
.loc_02250B9C:
	add      r0, r4, #1               ; 02250B9C 010084e2
	lsl      r0, r0, #0x10            ; 02250BA0 0008a0e1
	asr      r4, r0, #0x10            ; 02250BA4 4048a0e1
	cmp      r4, #6                   ; 02250BA8 060054e3
	blt      .loc_02250B08            ; 02250BAC d5ffffba
	cmp      sb, #4                   ; 02250BB0 040059e3
	moveq    r0, #1                   ; 02250BB4 0100a003
	lsleq    r0, r0, r5               ; 02250BB8 1005a001
	addeq    sp, sp, #0x1c            ; 02250BBC 1cd08d02
	strbeq   r0, [sl]                 ; 02250BC0 0000ca05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250BC4 f08fbd08
	and      r0, sb, #0xff            ; 02250BC8 ff0009e2
	mov      r4, #1                   ; 02250BCC 0140a0e3
	tst      r0, r4, lsl r5           ; 02250BD0 140510e1
	mov      r6, #0                   ; 02250BD4 0060a0e3
	addeq    sp, sp, #0x1c            ; 02250BD8 1cd08d02
	strb     sb, [sl]                 ; 02250BDC 0090cae5
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250BE0 f08fbd08
	mov      r7, r6                   ; 02250BE4 0670a0e1
.loc_02250BE8:
	tst      sb, #1                   ; 02250BE8 010019e3
	bne      .loc_02250C2C            ; 02250BEC 0e00001a
	asr      r0, sb, #1               ; 02250BF0 c900a0e1
	and      sb, r0, #0xff            ; 02250BF4 ff9000e2
	tst      sb, r4, lsl r5           ; 02250BF8 140519e1
	beq      .loc_02250C18            ; 02250BFC 0500000a
	ldr      r1, [sp, #4]             ; 02250C00 04109de5
	mov      r0, sb                   ; 02250C04 0900a0e1
	bl       MaskCountCommon          ; 02250C08 6c0000eb
	cmp      r0, r6                   ; 02250C0C 060050e1
	movgt    r6, r0                   ; 02250C10 0060a0c1
	strbgt   sb, [sl]                 ; 02250C14 0090cac5
.loc_02250C18:
	add      r0, r7, #1               ; 02250C18 010087e2
	lsl      r0, r0, #0x10            ; 02250C1C 0008a0e1
	asr      r7, r0, #0x10            ; 02250C20 4078a0e1
	cmp      r7, #4                   ; 02250C24 040057e3
	blt      .loc_02250BE8            ; 02250C28 eeffffba
.loc_02250C2C:
	mov      r7, #0                   ; 02250C2C 0070a0e3
.loc_02250C30:
	tst      sb, #0x10                ; 02250C30 100019e3
	addne    sp, sp, #0x1c            ; 02250C34 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250C38 f08fbd18
	lsl      r0, sb, #1               ; 02250C3C 8900a0e1
	and      sb, r0, #0xff            ; 02250C40 ff9000e2
	tst      sb, r4, lsl r5           ; 02250C44 140519e1
	beq      .loc_02250C64            ; 02250C48 0500000a
	ldr      r1, [sp, #4]             ; 02250C4C 04109de5
	mov      r0, sb                   ; 02250C50 0900a0e1
	bl       MaskCountCommon          ; 02250C54 590000eb
	cmp      r0, r6                   ; 02250C58 060050e1
	movgt    r6, r0                   ; 02250C5C 0060a0c1
	strbgt   sb, [sl]                 ; 02250C60 0090cac5
.loc_02250C64:
	add      r0, r7, #1               ; 02250C64 010087e2
	lsl      r0, r0, #0x10            ; 02250C68 0008a0e1
	asr      r7, r0, #0x10            ; 02250C6C 4078a0e1
	cmp      r7, #4                   ; 02250C70 040057e3
	blt      .loc_02250C30            ; 02250C74 edffffba
	add      sp, sp, #0x1c            ; 02250C78 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250C7C f08fbde8
.loc_02250C80:
	mov      r8, r5                   ; 02250C80 0580a0e1
	ldr      r0, [sp]                 ; 02250C84 00009de5
	mov      r1, r8                   ; 02250C88 0810a0e1
	bl       BattleGetTargets         ; 02250C8C d8fdffeb
	ldr      r7, [pc, #0x124]         ; 02250C90 24719fe5
	ldr      fp, [pc, #0x118]         ; 02250C94 18b19fe5
	mov      r6, r0                   ; 02250C98 0060a0e1
	add      r4, sp, #8               ; 02250C9C 08408de2
.loc_02250CA0:
	mov      r1, #1                   ; 02250CA0 0110a0e3
	and      r0, r8, #0xff            ; 02250CA4 ff0008e2
	bl       BattleFindUnitIndex      ; 02250CA8 6bfeffeb
	cmp      r0, #0                   ; 02250CAC 000050e3
	strlt    r5, [r4, r8, lsl #2]     ; 02250CB0 085184b7
	blt      .loc_02250CDC            ; 02250CB4 080000ba
	mov      r1, #0x114               ; 02250CB8 451fa0e3
	smlabb   r0, r0, r1, fp           ; 02250CBC 80b100e1
	ldr      r0, [r0, #0x34]          ; 02250CC0 340090e5
	cmp      r0, #0                   ; 02250CC4 000050e3
	streq    r5, [r4, r8, lsl #2]     ; 02250CC8 08518407
	beq      .loc_02250CDC            ; 02250CCC 0200000a
	cmp      r7, r0                   ; 02250CD0 000057e1
	str      r0, [r4, r8, lsl #2]     ; 02250CD4 080184e7
	movgt    r7, r8                   ; 02250CD8 0870a0c1
.loc_02250CDC:
	add      r0, r8, #1               ; 02250CDC 010088e2
	lsl      r0, r0, #0x10            ; 02250CE0 0008a0e1
	asr      r8, r0, #0x10            ; 02250CE4 4088a0e1
	cmp      r8, #5                   ; 02250CE8 050058e3
	blt      .loc_02250CA0            ; 02250CEC ebffffba
	cmp      sb, #4                   ; 02250CF0 040059e3
	moveq    r0, #1                   ; 02250CF4 0100a003
	lsleq    r0, r0, r7               ; 02250CF8 1007a001
	addeq    sp, sp, #0x1c            ; 02250CFC 1cd08d02
	strbeq   r0, [sl]                 ; 02250D00 0000ca05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250D04 f08fbd08
	mov      r0, sb                   ; 02250D08 0900a0e1
	mov      r1, r6                   ; 02250D0C 0610a0e1
	mov      r4, #0                   ; 02250D10 0040a0e3
	bl       MaskCountCommon          ; 02250D14 290000eb
	cmp      r0, #0                   ; 02250D18 000050e3
	movgt    r4, r0                   ; 02250D1C 0040a0c1
	strbgt   sb, [sl]                 ; 02250D20 0090cac5
	mov      r5, sb                   ; 02250D24 0950a0e1
	mov      r7, #0                   ; 02250D28 0070a0e3
.loc_02250D2C:
	tst      r5, #1                   ; 02250D2C 010015e3
	bne      .loc_02250D68            ; 02250D30 0c00001a
	asr      r0, r5, #1               ; 02250D34 c500a0e1
	and      r5, r0, #0xff            ; 02250D38 ff5000e2
	mov      r0, r5                   ; 02250D3C 0500a0e1
	mov      r1, r6                   ; 02250D40 0610a0e1
	bl       MaskCountCommon          ; 02250D44 1d0000eb
	cmp      r4, r0                   ; 02250D48 000054e1
	movlt    r4, r0                   ; 02250D4C 0040a0b1
	add      r0, r7, #1               ; 02250D50 010087e2
	lsl      r0, r0, #0x10            ; 02250D54 0008a0e1
	asr      r7, r0, #0x10            ; 02250D58 4078a0e1
	strblt   r5, [sl]                 ; 02250D5C 0050cab5
	cmp      r7, #4                   ; 02250D60 040057e3
	blt      .loc_02250D2C            ; 02250D64 f0ffffba
.loc_02250D68:
	mov      r5, #0                   ; 02250D68 0050a0e3
.loc_02250D6C:
	tst      sb, #0x10                ; 02250D6C 100019e3
	addne    sp, sp, #0x1c            ; 02250D70 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250D74 f08fbd18
	lsl      r0, sb, #1               ; 02250D78 8900a0e1
	and      sb, r0, #0xff            ; 02250D7C ff9000e2
	mov      r0, sb                   ; 02250D80 0900a0e1
	mov      r1, r6                   ; 02250D84 0610a0e1
	bl       MaskCountCommon          ; 02250D88 0c0000eb
	cmp      r4, r0                   ; 02250D8C 000054e1
	movlt    r4, r0                   ; 02250D90 0040a0b1
	add      r0, r5, #1               ; 02250D94 010085e2
	lsl      r0, r0, #0x10            ; 02250D98 0008a0e1
	asr      r5, r0, #0x10            ; 02250D9C 4058a0e1
	strblt   sb, [sl]                 ; 02250DA0 0090cab5
	cmp      r5, #4                   ; 02250DA4 040055e3
	blt      .loc_02250D6C            ; 02250DA8 efffffba
	add      sp, sp, #0x1c            ; 02250DAC 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250DB0 f08fbde8
	.word    0x0225FB7C          ; 02250DB4
	.word    0x55555556          ; 02250DB8
	.word    0x000F423F          ; 02250DBC


MaskCountCommon::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02250DC0, 0x44 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02250DC0 08402de9
	mov      lr, #0                   ; 02250DC4 00e0a0e3
	mov      ip, lr                   ; 02250DC8 0ec0a0e1
	mov      r3, #1                   ; 02250DCC 0130a0e3
.loc_02250DD0:
	tst      r0, r3, lsl ip           ; 02250DD0 130c10e1
	beq      .loc_02250DE8            ; 02250DD4 0300000a
	tst      r1, r3, lsl ip           ; 02250DD8 130c11e1
	addne    r2, lr, #1               ; 02250DDC 01208e12
	lslne    r2, r2, #0x10            ; 02250DE0 0228a011
	asrne    lr, r2, #0x10            ; 02250DE4 42e8a011
.loc_02250DE8:
	add      r2, ip, #1               ; 02250DE8 01208ce2
	lsl      r2, r2, #0x10            ; 02250DEC 0228a0e1
	asr      ip, r2, #0x10            ; 02250DF0 42c8a0e1
	cmp      ip, #5                   ; 02250DF4 05005ce3
	blt      .loc_02250DD0            ; 02250DF8 f4ffffba
	mov      r0, lr                   ; 02250DFC 0e00a0e1
	pop      {r3, pc}                 ; 02250E00 0880bde8


BattlePositionIsGuarded::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02250E04, 0x90 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250E04 08402de9
	cmp      r0, #6                   ; 02250E08 060050e3
	mov      r2, #0x114               ; 02250E0C 452fa0e3
	bge      .loc_02250E50            ; 02250E10 0e0000aa
	ldr      r3, [pc, #0x74]          ; 02250E14 74309fe5
	mov      lr, #0                   ; 02250E18 00e0a0e3
.loc_02250E1C:
	smlabb   ip, lr, r2, r3           ; 02250E1C 8e320ce1
	ldrsh    r1, [ip, #0x28]          ; 02250E20 f812dce1
	cmp      r1, #0                   ; 02250E24 000051e3
	ldrsbge  r1, [ip, #0x77]          ; 02250E28 d717dca1
	cmpge    r0, r1                   ; 02250E2C 010050a1
	moveq    r0, #1                   ; 02250E30 0100a003
	popeq    {r3, pc}                 ; 02250E34 0880bd08
	add      r1, lr, #1               ; 02250E38 01108ee2
	lsl      r1, r1, #0x10            ; 02250E3C 0118a0e1
	asr      lr, r1, #0x10            ; 02250E40 41e8a0e1
	cmp      lr, #6                   ; 02250E44 06005ee3
	blt      .loc_02250E1C            ; 02250E48 f3ffffba
	b        .loc_02250E88            ; 02250E4C 0d0000ea
.loc_02250E50:
	ldr      r3, [pc, #0x38]          ; 02250E50 38309fe5
	mov      lr, #6                   ; 02250E54 06e0a0e3
.loc_02250E58:
	smlabb   ip, lr, r2, r3           ; 02250E58 8e320ce1
	ldrsh    r1, [ip, #0x28]          ; 02250E5C f812dce1
	cmp      r1, #0                   ; 02250E60 000051e3
	ldrsbge  r1, [ip, #0x77]          ; 02250E64 d717dca1
	cmpge    r0, r1                   ; 02250E68 010050a1
	moveq    r0, #1                   ; 02250E6C 0100a003
	popeq    {r3, pc}                 ; 02250E70 0880bd08
	add      r1, lr, #1               ; 02250E74 01108ee2
	lsl      r1, r1, #0x10            ; 02250E78 0118a0e1
	asr      lr, r1, #0x10            ; 02250E7C 41e8a0e1
	cmp      lr, #0xb                 ; 02250E80 0b005ee3
	ble      .loc_02250E58            ; 02250E84 f3ffffda
.loc_02250E88:
	mov      r0, #0                   ; 02250E88 0000a0e3
	pop      {r3, pc}                 ; 02250E8C 0880bde8
	.word    0x0225FB7C          ; 02250E90


BattleSub_02250E94::
; Leaf function (calls nothing)
; arm at 0x02250E94, 0x58 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x4c]          ; 02250E94 4c209fe5
	cmp      r0, r2                   ; 02250E98 020050e1
	moveq    r0, #1                   ; 02250E9C 0100a003
	bxeq     lr                       ; 02250EA0 1eff2f01
	add      r1, r2, #1               ; 02250EA4 011082e2
	cmp      r0, r1                   ; 02250EA8 010050e1
	moveq    r0, #2                   ; 02250EAC 0200a003
	bxeq     lr                       ; 02250EB0 1eff2f01
	add      r1, r2, #2               ; 02250EB4 021082e2
	cmp      r0, r1                   ; 02250EB8 010050e1
	moveq    r0, #3                   ; 02250EBC 0300a003
	bxeq     lr                       ; 02250EC0 1eff2f01
	add      r1, r2, #3               ; 02250EC4 031082e2
	cmp      r0, r1                   ; 02250EC8 010050e1
	moveq    r0, #4                   ; 02250ECC 0400a003
	bxeq     lr                       ; 02250ED0 1eff2f01
	add      r1, r2, #4               ; 02250ED4 041082e2
	cmp      r0, r1                   ; 02250ED8 010050e1
	moveq    r0, #5                   ; 02250EDC 0500a003
	movne    r0, #0                   ; 02250EE0 0000a013
	bx       lr                       ; 02250EE4 1eff2fe1
	.word    0x0000272C          ; 02250EE8


UnitClampHpMp::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02250EEC, 0x6C bytes
; called from 10 known site(s)
	.arm
	mov      r1, #0x114               ; 02250EEC 451fa0e3
	mul      r3, r0, r1               ; 02250EF0 900103e0
	ldr      r2, [pc, #0x4c]          ; 02250EF4 4c209fe5
	ldr      r1, [pc, #0x4c]          ; 02250EF8 4c109fe5
	ldr      r0, [r2, r3]             ; 02250EFC 030092e7
	cmp      r0, #0                   ; 02250F00 000050e3
	movle    r0, #0                   ; 02250F04 0000a0d3
	strle    r0, [r2, r3]             ; 02250F08 030082d7
	ldr      r0, [r2, r3]             ; 02250F0C 030092e7
	ldr      r1, [r1, r3]             ; 02250F10 031091e7
	cmp      r0, r1                   ; 02250F14 010050e1
	strgt    r1, [r2, r3]             ; 02250F18 031082c7
	ldr      r2, [pc, #0x2c]          ; 02250F1C 2c209fe5
	ldr      r1, [pc, #0x2c]          ; 02250F20 2c109fe5
	ldrsh    r0, [r2, r3]             ; 02250F24 f30092e1
	cmp      r0, #0                   ; 02250F28 000050e3
	movle    r0, #0                   ; 02250F2C 0000a0d3
	strhle   r0, [r2, r3]             ; 02250F30 b30082d1
	ldrsh    r0, [r2, r3]             ; 02250F34 f30092e1
	ldrsh    r1, [r1, r3]             ; 02250F38 f31091e1
	cmp      r0, r1                   ; 02250F3C 010050e1
	strhgt   r1, [r2, r3]             ; 02250F40 b31082c1
	bx       lr                       ; 02250F44 1eff2fe1
	.word    0x0225FBB0          ; 02250F48
	.word    0x0225FBB4          ; 02250F4C
	.word    0x0225FBB8          ; 02250F50
	.word    0x0225FBBA          ; 02250F54


BattleCalcHitChance::
; Leaf function (calls nothing)
; arm at 0x02250F58, 0x150 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02250F58 f0412de9
	mov      r5, r0                   ; 02250F5C 0050a0e1
	ldr      r4, [pc, #0x134]         ; 02250F60 34419fe5
	ldr      r0, [r5, #0xc]           ; 02250F64 0c0095e5
	mov      r1, r4                   ; 02250F68 0410a0e1
	bl       FloatDiv                 ; 02250F6C 7e4ff7eb
	sub      r8, r4, #0xe00000        ; 02250F70 0e8644e2
	mov      r1, r8                   ; 02250F74 0810a0e1
	bl       FloatSub                 ; 02250F78 da4ef7eb
	mov      r1, r0                   ; 02250F7C 0010a0e1
	ldr      r0, [pc, #0x118]         ; 02250F80 18019fe5
	bl       FloatMul                 ; 02250F84 d34df7eb
	mov      r6, r0                   ; 02250F88 0060a0e1
	ldmib    r5, {r0, r1}             ; 02250F8C 030095e9
	bl       FloatAdd                 ; 02250F90 484ef7eb
	mov      r1, r0                   ; 02250F94 0010a0e1
	mov      r0, r6                   ; 02250F98 0600a0e1
	bl       FloatAdd                 ; 02250F9C 454ef7eb
	mov      r7, r0                   ; 02250FA0 0070a0e1
	ldr      r0, [r5, #0x10]          ; 02250FA4 100095e5
	mov      r1, r4                   ; 02250FA8 0410a0e1
	bl       FloatDiv                 ; 02250FAC 6e4ff7eb
	mov      r1, r8                   ; 02250FB0 0810a0e1
	bl       FloatSub                 ; 02250FB4 cb4ef7eb
	mov      r1, r0                   ; 02250FB8 0010a0e1
	ldr      r0, [pc, #0xe0]          ; 02250FBC e0009fe5
	bl       FloatMul                 ; 02250FC0 c44df7eb
	mov      r6, r0                   ; 02250FC4 0060a0e1
	ldr      r0, [r5, #0x20]          ; 02250FC8 200095e5
	ldr      r1, [r5, #0x24]          ; 02250FCC 241095e5
	bl       FloatAdd                 ; 02250FD0 384ef7eb
	mov      r1, r0                   ; 02250FD4 0010a0e1
	mov      r0, r6                   ; 02250FD8 0600a0e1
	bl       FloatAdd                 ; 02250FDC 354ef7eb
	mov      r8, r0                   ; 02250FE0 0080a0e1
	ldr      r0, [r5, #0x14]          ; 02250FE4 140095e5
	sub      r1, r4, #0x800000        ; 02250FE8 021544e2
	bl       FloatDiv                 ; 02250FEC 5e4ff7eb
	mov      r6, r0                   ; 02250FF0 0060a0e1
	ldr      r0, [r5]                 ; 02250FF4 000095e5
	mov      r1, r7                   ; 02250FF8 0710a0e1
	bl       FloatAdd                 ; 02250FFC 2d4ef7eb
	mov      r1, r0                   ; 02251000 0010a0e1
	mov      r0, r6                   ; 02251004 0600a0e1
	bl       FloatAdd                 ; 02251008 2a4ef7eb
	mov      r6, r0                   ; 0225100C 0060a0e1
	ldr      r0, [r5, #0x14]          ; 02251010 140095e5
	ldr      r1, [r5, #0x18]          ; 02251014 181095e5
	bl       FloatSub                 ; 02251018 b24ef7eb
	sub      r1, r4, #0xa00000        ; 0225101C 0a1644e2
	bl       FloatDiv                 ; 02251020 514ff7eb
	mov      r1, r0                   ; 02251024 0010a0e1
	mov      r0, r6                   ; 02251028 0600a0e1
	bl       FloatAdd                 ; 0225102C 214ef7eb
	mov      r7, r0                   ; 02251030 0070a0e1
	ldr      r0, [r5, #0x18]          ; 02251034 180095e5
	add      r1, r4, #0x800000        ; 02251038 021584e2
	bl       FloatDiv                 ; 0225103C 4a4ff7eb
	mov      r6, r0                   ; 02251040 0060a0e1
	ldr      r0, [r5, #0x1c]          ; 02251044 1c0095e5
	mov      r1, r8                   ; 02251048 0810a0e1
	bl       FloatAdd                 ; 0225104C 194ef7eb
	mov      r1, r0                   ; 02251050 0010a0e1
	mov      r0, r6                   ; 02251054 0600a0e1
	bl       FloatAdd                 ; 02251058 164ef7eb
	add      r1, r4, #0x1a80000       ; 0225105C 6a1784e2
	bl       FloatDiv                 ; 02251060 414ff7eb
	mov      r1, r0                   ; 02251064 0010a0e1
	mov      r0, #0x3f800000          ; 02251068 fe05a0e3
	bl       FloatSub                 ; 0225106C 9d4ef7eb
	mov      r1, r0                   ; 02251070 0010a0e1
	mov      r0, r7                   ; 02251074 0700a0e1
	bl       FloatMul                 ; 02251078 964df7eb
	mov      r1, r0                   ; 0225107C 0010a0e1
	ldr      r0, [r5, #0x28]          ; 02251080 280095e5
	bl       FloatMul                 ; 02251084 934df7eb
	ldr      r1, [r5, #0x2c]          ; 02251088 2c1095e5
	bl       FloatGt                  ; 0225108C 844af7eb
	movhi    r0, #1                   ; 02251090 0100a083
	movls    r0, #0                   ; 02251094 0000a093
	pop      {r4, r5, r6, r7, r8, pc} ; 02251098 f081bde8
	.word    0x41200000          ; 0225109C
	.word    0x400CCCCD          ; 022510A0
	.word    0x3FB33333          ; 022510A4


BattleRollHit::
; battle_roll_hit(attacker, target, skill): 1 = hit.  A confused attacker has
; 50%.
; arm at 0x022510A8, 0x1A8 bytes
; calls: BattleRandom, SkillGetAccuracy, BattleCalcHitChance
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022510A8 f8402de9
	sub      sp, sp, #0x30            ; 022510AC 30d04de2
	mov      r6, #0x114               ; 022510B0 456fa0e3
	mul      r5, r0, r6               ; 022510B4 900605e0
	ldr      r0, [pc, #0x15c]         ; 022510B8 5c019fe5
	mov      r4, r1                   ; 022510BC 0140a0e1
	ldrb     r0, [r0, r5]             ; 022510C0 0500d0e7
	cmp      r0, #2                   ; 022510C4 020050e3
	bne      .loc_02251100            ; 022510C8 0c00001a
	bl       BattleRandom             ; 022510CC cdfaffeb
	ldr      r3, [pc, #0x148]         ; 022510D0 48319fe5
	lsr      r1, r0, #0x1f            ; 022510D4 a01fa0e1
	smull    r2, r4, r3, r0           ; 022510D8 9320c4e0
	add      r4, r1, r4, asr #5       ; 022510DC c44281e0
	mov      r3, #0x64                ; 022510E0 6430a0e3
	smull    r1, r2, r3, r4           ; 022510E4 9314c2e0
	sub      r4, r0, r1               ; 022510E8 014040e0
	mov      r0, #1                   ; 022510EC 0100a0e3
	cmp      r4, #0x32                ; 022510F0 320054e3
	add      sp, sp, #0x30            ; 022510F4 30d08de2
	movge    r0, #0                   ; 022510F8 0000a0a3
	pop      {r3, r4, r5, r6, r7, pc} ; 022510FC f880bde8
.loc_02251100:
	mov      r0, r2                   ; 02251100 0200a0e1
	bl       SkillGetAccuracy         ; 02251104 07b7ffeb
	bl       FloatFromS32             ; 02251108 e84af7eb
	ldr      r1, [pc, #0x110]         ; 0225110C 10119fe5
	str      r0, [sp]                 ; 02251110 00008de5
	ldrsh    r0, [r1, r5]             ; 02251114 f50091e1
	bl       FloatFromS32             ; 02251118 e44af7eb
	ldr      r1, [pc, #0x104]         ; 0225111C 04119fe5
	ldr      r2, [pc, #0x104]         ; 02251120 04219fe5
	str      r0, [sp, #4]             ; 02251124 04008de5
	ldr      r0, [r2, r5]             ; 02251128 050092e7
	ldr      r1, [r1, r5]             ; 0225112C 051091e7
	bl       FloatAdd                 ; 02251130 e04df7eb
	ldr      r7, [pc, #0xf4]          ; 02251134 f4709fe5
	str      r0, [sp, #8]             ; 02251138 08008de5
	ldrsh    r0, [r7, r5]             ; 0225113C f50097e1
	bl       FloatFromS32             ; 02251140 da4af7eb
	smulbb   r4, r4, r6               ; 02251144 840664e1
	str      r0, [sp, #0xc]           ; 02251148 0c008de5
	ldrsh    r0, [r7, r4]             ; 0225114C f40097e1
	bl       FloatFromS32             ; 02251150 d64af7eb
	ldr      r6, [pc, #0xd8]          ; 02251154 d8609fe5
	str      r0, [sp, #0x10]          ; 02251158 10008de5
	ldrb     r0, [r6, r5]             ; 0225115C 0500d6e7
	bl       FloatFromU32             ; 02251160 e44af7eb
	str      r0, [sp, #0x14]          ; 02251164 14008de5
	ldrb     r0, [r6, r4]             ; 02251168 0400d6e7
	bl       FloatFromU32             ; 0225116C e14af7eb
	str      r0, [sp, #0x18]          ; 02251170 18008de5
	ldr      r0, [pc, #0xbc]          ; 02251174 bc009fe5
	ldr      r1, [pc, #0xbc]          ; 02251178 bc109fe5
	ldrsh    r0, [r0, r4]             ; 0225117C f40090e1
	ldr      r1, [r1, r4]             ; 02251180 041091e7
	str      r1, [sp, #0x1c]          ; 02251184 1c108de5
	bl       FloatFromS32             ; 02251188 c84af7eb
	str      r0, [sp, #0x20]          ; 0225118C 20008de5
	ldr      r0, [pc, #0xa8]          ; 02251190 a8009fe5
	ldr      r0, [r0, r4]             ; 02251194 040090e7
	str      r0, [sp, #0x24]          ; 02251198 24008de5
	bl       BattleRandom             ; 0225119C 99faffeb
	ldr      r3, [pc, #0x9c]          ; 022511A0 9c309fe5
	lsr      r1, r0, #0x1f            ; 022511A4 a01fa0e1
	smull    r2, r4, r3, r0           ; 022511A8 9320c4e0
	add      r4, r1, r4, asr #3       ; 022511AC c44181e0
	mov      r3, #0x14                ; 022511B0 1430a0e3
	smull    r1, r2, r3, r4           ; 022511B4 9314c2e0
	sub      r4, r0, r1               ; 022511B8 014040e0
	mov      r0, r4                   ; 022511BC 0400a0e1
	bl       FloatFromS32             ; 022511C0 ba4af7eb
	mov      r1, r0                   ; 022511C4 0010a0e1
	ldr      r0, [pc, #0x78]          ; 022511C8 78009fe5
	bl       FloatMul                 ; 022511CC 414df7eb
	mov      r1, r0                   ; 022511D0 0010a0e1
	ldr      r0, [pc, #0x70]          ; 022511D4 70009fe5
	bl       FloatAdd                 ; 022511D8 b64df7eb
	str      r0, [sp, #0x28]          ; 022511DC 28008de5
	bl       BattleRandom             ; 022511E0 88faffeb
	ldr      r3, [pc, #0x34]          ; 022511E4 34309fe5
	lsr      r1, r0, #0x1f            ; 022511E8 a01fa0e1
	smull    r2, r4, r3, r0           ; 022511EC 9320c4e0
	add      r4, r1, r4, asr #5       ; 022511F0 c44281e0
	mov      r3, #0x64                ; 022511F4 6430a0e3
	smull    r1, r2, r3, r4           ; 022511F8 9314c2e0
	sub      r4, r0, r1               ; 022511FC 014040e0
	mov      r0, r4                   ; 02251200 0400a0e1
	bl       FloatFromS32             ; 02251204 a94af7eb
	str      r0, [sp, #0x2c]          ; 02251208 2c008de5
	add      r0, sp, #0               ; 0225120C 00008de2
	bl       BattleCalcHitChance      ; 02251210 50ffffeb
	add      sp, sp, #0x30            ; 02251214 30d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02251218 f880bde8
	.word    0x0225FBF0          ; 0225121C
	.word    0x51EB851F          ; 02251220
	.word    0x0225FC76          ; 02251224
	.word    0x0225FC48          ; 02251228
	.word    0x0225FC1C          ; 0225122C
	.word    0x0225FBAE          ; 02251230
	.word    0x0225FBEC          ; 02251234
	.word    0x0225FC78          ; 02251238
	.word    0x0225FC18          ; 0225123C
	.word    0x0225FC4C          ; 02251240
	.word    0x66666667          ; 02251244
	.word    0x3C23D70A          ; 02251248
	.word    0x3F666666          ; 0225124C


BattleCalcAttack::
; battle_calc_attack: attack side of the damage formula (docs/battle.md).
; arm at 0x02251250, 0x13C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02251250 f0412de9
	mov      r5, r0                   ; 02251254 0050a0e1
	mov      r4, #0                   ; 02251258 0040a0e3
	ldr      r0, [r5, #8]             ; 0225125C 080095e5
	mov      r1, r4                   ; 02251260 0410a0e1
	bl       FloatLe                  ; 02251264 254af7eb
	strls    r4, [r5, #0xc]           ; 02251268 0c408595
	mov      r4, #0x40000000          ; 0225126C 0141a0e3
	ldr      r1, [r5, #0x10]          ; 02251270 101095e5
	mov      r0, r4                   ; 02251274 0400a0e1
	bl       FloatMul                 ; 02251278 164df7eb
	mov      r7, r0                   ; 0225127C 0070a0e1
	ldm      r5, {r0, r1}             ; 02251280 030095e8
	bl       FloatAdd                 ; 02251284 8b4df7eb
	mov      r6, r0                   ; 02251288 0060a0e1
	ldr      r0, [r5, #0xc]           ; 0225128C 0c0095e5
	add      r1, r4, #0xa00000        ; 02251290 0a1684e2
	bl       FloatDiv                 ; 02251294 b44ef7eb
	mov      r1, r0                   ; 02251298 0010a0e1
	ldr      r0, [r5, #8]             ; 0225129C 080095e5
	bl       FloatAdd                 ; 022512A0 844df7eb
	mov      r1, r0                   ; 022512A4 0010a0e1
	mov      r0, r6                   ; 022512A8 0600a0e1
	bl       FloatAdd                 ; 022512AC 814df7eb
	mov      r1, r0                   ; 022512B0 0010a0e1
	mov      r0, r7                   ; 022512B4 0700a0e1
	bl       FloatAdd                 ; 022512B8 7e4df7eb
	mov      r1, r0                   ; 022512BC 0010a0e1
	ldr      r0, [r5, #0x14]          ; 022512C0 140095e5
	bl       FloatAdd                 ; 022512C4 7b4df7eb
	mov      r1, r0                   ; 022512C8 0010a0e1
	ldr      r0, [r5, #0x18]          ; 022512CC 180095e5
	bl       FloatAdd                 ; 022512D0 784df7eb
	mov      r8, r0                   ; 022512D4 0080a0e1
	ldr      r0, [r5, #0x1c]          ; 022512D8 1c0095e5
	add      r1, r4, #0x3340000       ; 022512DC cd1784e2
	bl       FloatDiv                 ; 022512E0 a14ef7eb
	mov      r7, #0x3f800000          ; 022512E4 fe75a0e3
	mov      r1, r0                   ; 022512E8 0010a0e1
	mov      r0, r7                   ; 022512EC 0700a0e1
	bl       FloatAdd                 ; 022512F0 704df7eb
	mov      r6, r0                   ; 022512F4 0060a0e1
	ldr      r0, [r5, #0x10]          ; 022512F8 100095e5
	sub      r1, r7, #0xfe000000      ; 022512FC fe1447e2
	bl       FloatDiv                 ; 02251300 994ef7eb
	mov      r1, r0                   ; 02251304 0010a0e1
	mov      r0, r4                   ; 02251308 0400a0e1
	bl       FloatAdd                 ; 0225130C 694df7eb
	mov      r1, r0                   ; 02251310 0010a0e1
	mov      r0, r6                   ; 02251314 0600a0e1
	bl       FloatMul                 ; 02251318 ee4cf7eb
	mov      r6, r0                   ; 0225131C 0060a0e1
	ldr      r0, [r5, #0x20]          ; 02251320 200095e5
	add      r1, r7, #0xc00000        ; 02251324 031587e2
	bl       FloatDiv                 ; 02251328 8f4ef7eb
	mov      r1, r0                   ; 0225132C 0010a0e1
	add      r0, r4, #0xa00000        ; 02251330 0a0684e2
	bl       FloatAdd                 ; 02251334 5f4df7eb
	add      r1, r7, #0x3340000       ; 02251338 cd1787e2
	bl       FloatDiv                 ; 0225133C 8a4ef7eb
	mov      r1, r0                   ; 02251340 0010a0e1
	mov      r0, r7                   ; 02251344 0700a0e1
	bl       FloatAdd                 ; 02251348 5a4df7eb
	mov      r4, r0                   ; 0225134C 0040a0e1
	mov      r1, r6                   ; 02251350 0610a0e1
	mov      r0, r8                   ; 02251354 0800a0e1
	bl       FloatMul                 ; 02251358 de4cf7eb
	sub      r1, r7, #0xff000000      ; 0225135C ff1447e2
	bl       FloatDiv                 ; 02251360 814ef7eb
	mov      r1, r0                   ; 02251364 0010a0e1
	mov      r0, r4                   ; 02251368 0400a0e1
	bl       FloatMul                 ; 0225136C d94cf7eb
	mov      r1, r0                   ; 02251370 0010a0e1
	ldr      r0, [r5, #0x24]          ; 02251374 240095e5
	bl       FloatMul                 ; 02251378 d64cf7eb
	mov      r1, r0                   ; 0225137C 0010a0e1
	ldr      r0, [r5, #0x28]          ; 02251380 280095e5
	bl       FloatMul                 ; 02251384 d34cf7eb
	pop      {r4, r5, r6, r7, r8, pc} ; 02251388 f081bde8


BattleCalcDefense::
; battle_calc_defense: defense side of the damage formula (docs/battle.md).
; arm at 0x0225138C, 0xEC bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225138C f0412de9
	mov      r4, r0                   ; 02251390 0040a0e1
	mov      r5, #0                   ; 02251394 0050a0e3
	ldr      r0, [r4, #8]             ; 02251398 080094e5
	mov      r1, r5                   ; 0225139C 0510a0e1
	bl       FloatLe                  ; 022513A0 d649f7eb
	strls    r5, [r4, #0xc]           ; 022513A4 0c508495
	ldm      r4, {r0, r1}             ; 022513A8 030094e8
	bl       FloatAdd                 ; 022513AC 414df7eb
	ldr      r8, [pc, #0xb8]          ; 022513B0 b8809fe5
	mov      r5, r0                   ; 022513B4 0050a0e1
	ldr      r0, [r4, #0xc]           ; 022513B8 0c0094e5
	mov      r1, r8                   ; 022513BC 0810a0e1
	bl       FloatDiv                 ; 022513C0 694ef7eb
	mov      r1, r0                   ; 022513C4 0010a0e1
	ldr      r0, [r4, #8]             ; 022513C8 080094e5
	bl       FloatAdd                 ; 022513CC 394df7eb
	mov      r1, r0                   ; 022513D0 0010a0e1
	mov      r0, r5                   ; 022513D4 0500a0e1
	bl       FloatAdd                 ; 022513D8 364df7eb
	mov      r1, r0                   ; 022513DC 0010a0e1
	ldr      r0, [r4, #0x10]          ; 022513E0 100094e5
	bl       FloatAdd                 ; 022513E4 334df7eb
	mov      r1, r0                   ; 022513E8 0010a0e1
	ldr      r0, [r4, #0x14]          ; 022513EC 140094e5
	bl       FloatAdd                 ; 022513F0 304df7eb
	mov      r7, r0                   ; 022513F4 0070a0e1
	ldr      r0, [r4, #0x18]          ; 022513F8 180094e5
	add      r1, r8, #0x2500000       ; 022513FC 251688e2
	bl       FloatDiv                 ; 02251400 594ef7eb
	mov      r6, #0x3f800000          ; 02251404 fe65a0e3
	mov      r1, r0                   ; 02251408 0010a0e1
	mov      r0, r6                   ; 0225140C 0600a0e1
	bl       FloatAdd                 ; 02251410 284df7eb
	mov      r5, r0                   ; 02251414 0050a0e1
	ldr      r0, [r4, #0x1c]          ; 02251418 1c0094e5
	mov      r1, #0x40000000          ; 0225141C 0111a0e3
	bl       FloatDiv                 ; 02251420 514ef7eb
	mov      r1, r0                   ; 02251424 0010a0e1
	mov      r0, r8                   ; 02251428 0800a0e1
	bl       FloatAdd                 ; 0225142C 214df7eb
	ldr      r1, [pc, #0x3c]          ; 02251430 3c109fe5
	bl       FloatDiv                 ; 02251434 4c4ef7eb
	mov      r1, r0                   ; 02251438 0010a0e1
	mov      r0, r6                   ; 0225143C 0600a0e1
	bl       FloatAdd                 ; 02251440 1c4df7eb
	mov      r1, r5                   ; 02251444 0510a0e1
	mov      r5, r0                   ; 02251448 0050a0e1
	mov      r0, r7                   ; 0225144C 0700a0e1
	bl       FloatMul                 ; 02251450 a04cf7eb
	mov      r1, r0                   ; 02251454 0010a0e1
	mov      r0, r5                   ; 02251458 0500a0e1
	bl       FloatMul                 ; 0225145C 9d4cf7eb
	mov      r1, r0                   ; 02251460 0010a0e1
	ldr      r0, [r4, #0x20]          ; 02251464 200094e5
	bl       FloatMul                 ; 02251468 9a4cf7eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0225146C f081bde8
	.word    0x40A00000          ; 02251470
	.word    0x42820000          ; 02251474


BattleCalcDamage::
; battle_calc_damage: (attack - defense) x stage factor + equipment %,
; 1..9999.  Formula: docs/battle.md.
; arm at 0x02251478, 0x30C bytes
; calls: UnitsUpdateBonuses, SkillGetEffectValue, BattleRandom, SkillGetElement, BattleCalcAttack, BattleCalcDefense
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02251478 f8412de9
	sub      sp, sp, #0x6c            ; 0225147C 6cd04de2
	; ptr 0x0225F298
	ldr      r5, [pc, #0x29c]         ; 02251480 9c529fe5
	add      r4, sp, #0               ; 02251484 00408de2
	mov      r8, r0                   ; 02251488 0080a0e1
	mov      r7, r1                   ; 0225148C 0170a0e1
	mov      r6, r2                   ; 02251490 0260a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 02251494 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 02251498 0f00a4e8
	ldm      r5, {r0, r1, r2}         ; 0225149C 070095e8
	stm      r4, {r0, r1, r2}         ; 022514A0 070084e8
	mov      r0, r8                   ; 022514A4 0800a0e1
	bl       UnitsUpdateBonuses       ; 022514A8 5b0200eb
	mov      r0, r7                   ; 022514AC 0700a0e1
	bl       UnitsUpdateBonuses       ; 022514B0 590200eb
	mov      r4, #0x114               ; 022514B4 454fa0e3
	mul      r5, r8, r4               ; 022514B8 980405e0
	ldr      r0, [pc, #0x264]         ; 022514BC 64029fe5
	ldr      r1, [pc, #0x264]         ; 022514C0 64129fe5
	ldrsh    r0, [r0, r5]             ; 022514C4 f50090e1
	ldr      r1, [r1, r5]             ; 022514C8 051091e7
	str      r1, [sp, #0x40]          ; 022514CC 40108de5
	bl       FloatFromS32             ; 022514D0 f649f7eb
	ldr      r1, [pc, #0x254]         ; 022514D4 54129fe5
	ldr      r1, [r1, r5]             ; 022514D8 051091e7
	bl       FloatAdd                 ; 022514DC f54cf7eb
	str      r0, [sp, #0x44]          ; 022514E0 44008de5
	ldr      r0, [pc, #0x248]         ; 022514E4 48029fe5
	ldr      r1, [pc, #0x248]         ; 022514E8 48129fe5
	ldrsh    r0, [r0, r5]             ; 022514EC f50090e1
	ldr      r1, [r1, r5]             ; 022514F0 051091e7
	str      r1, [sp, #0x48]          ; 022514F4 48108de5
	bl       FloatFromS32             ; 022514F8 ec49f7eb
	mov      r8, #0                   ; 022514FC 0080a0e3
	str      r0, [sp, #0x4c]          ; 02251500 4c008de5
	mov      r0, r6                   ; 02251504 0600a0e1
	mov      r1, r8                   ; 02251508 0810a0e1
	bl       SkillGetEffectValue      ; 0225150C d7b5ffeb
	bl       FloatFromS32             ; 02251510 e649f7eb
	str      r0, [sp, #0x50]          ; 02251514 50008de5
	ldr      r0, [pc, #0x21c]         ; 02251518 1c029fe5
	str      r8, [sp, #0x54]          ; 0225151C 54808de5
	ldrb     r0, [r0, r5]             ; 02251520 0500d0e7
	str      r8, [sp, #0x58]          ; 02251524 58808de5
	bl       FloatFromU32             ; 02251528 f249f7eb
	str      r0, [sp, #0x5c]          ; 0225152C 5c008de5
	ldr      r0, [pc, #0x208]         ; 02251530 08029fe5
	ldrsh    r0, [r0, r5]             ; 02251534 f50090e1
	bl       FloatFromS32             ; 02251538 dc49f7eb
	str      r0, [sp, #0x60]          ; 0225153C 60008de5
	bl       BattleRandom             ; 02251540 b0f9ffeb
	ldr      r3, [pc, #0x1f8]         ; 02251544 f8319fe5
	lsr      r1, r0, #0x1f            ; 02251548 a01fa0e1
	smull    r2, ip, r3, r0           ; 0225154C 9320cce0
	add      ip, r1, ip, asr #2       ; 02251550 4cc181e0
	mov      r3, #0xa                 ; 02251554 0a30a0e3
	smull    r1, r2, r3, ip           ; 02251558 931cc2e0
	sub      ip, r0, r1               ; 0225155C 01c040e0
	mov      r0, ip                   ; 02251560 0c00a0e1
	bl       FloatFromS32             ; 02251564 d149f7eb
	mov      r1, r0                   ; 02251568 0010a0e1
	ldr      r0, [pc, #0x1d4]         ; 0225156C d4019fe5
	bl       FloatMul                 ; 02251570 584cf7eb
	mov      r1, r0                   ; 02251574 0010a0e1
	ldr      r0, [pc, #0x1cc]         ; 02251578 cc019fe5
	bl       FloatAdd                 ; 0225157C cd4cf7eb
	str      r0, [sp, #0x64]          ; 02251580 64008de5
	mov      r0, #0x3f800000          ; 02251584 fe05a0e3
	str      r0, [sp, #0x68]          ; 02251588 68008de5
	mov      r0, r6                   ; 0225158C 0600a0e1
	bl       SkillGetElement          ; 02251590 ddb5ffeb
	lsl      r0, r0, #0x18            ; 02251594 000ca0e1
	asr      r1, r0, #0x18            ; 02251598 401ca0e1
	mul      r4, r7, r4               ; 0225159C 970404e0
	ldr      r0, [pc, #0x1a8]         ; 022515A0 a8019fe5
	ldrsb    r0, [r0, r4]             ; 022515A4 d40090e1
	cmp      r1, r0                   ; 022515A8 000051e1
	ldrne    r0, [pc, #0x1a0]         ; 022515AC a0019f15
	ldrsbne  r0, [r0, r4]             ; 022515B0 d4009011
	cmpne    r1, r0                   ; 022515B4 00005111
	moveq    r0, #0x3fc00000          ; 022515B8 ff05a003
	streq    r0, [sp, #0x68]          ; 022515BC 68008d05
	ldr      r0, [pc, #0x190]         ; 022515C0 90019fe5
	ldr      r1, [pc, #0x190]         ; 022515C4 90119fe5
	ldrsh    r0, [r0, r4]             ; 022515C8 f40090e1
	ldr      r1, [r1, r4]             ; 022515CC 041091e7
	str      r1, [sp, #0x1c]          ; 022515D0 1c108de5
	bl       FloatFromS32             ; 022515D4 b549f7eb
	ldr      r1, [pc, #0x180]         ; 022515D8 80119fe5
	ldr      r1, [r1, r4]             ; 022515DC 041091e7
	bl       FloatAdd                 ; 022515E0 b44cf7eb
	ldr      r2, [pc, #0x178]         ; 022515E4 78219fe5
	ldr      r1, [pc, #0x144]         ; 022515E8 44119fe5
	str      r0, [sp, #0x20]          ; 022515EC 20008de5
	ldr      r2, [r2, r4]             ; 022515F0 042092e7
	ldrsh    r0, [r1, r4]             ; 022515F4 f40091e1
	str      r2, [sp, #0x24]          ; 022515F8 24208de5
	bl       FloatFromS32             ; 022515FC ab49f7eb
	mov      r2, #0                   ; 02251600 0020a0e3
	ldr      r1, [pc, #0x130]         ; 02251604 30119fe5
	str      r0, [sp, #0x28]          ; 02251608 28008de5
	ldrb     r0, [r1, r4]             ; 0225160C 0400d1e7
	str      r2, [sp, #0x2c]          ; 02251610 2c208de5
	str      r2, [sp, #0x30]          ; 02251614 30208de5
	bl       FloatFromU32             ; 02251618 b649f7eb
	ldr      r1, [pc, #0x11c]         ; 0225161C 1c119fe5
	str      r0, [sp, #0x34]          ; 02251620 34008de5
	ldrsh    r0, [r1, r4]             ; 02251624 f40091e1
	bl       FloatFromS32             ; 02251628 a049f7eb
	str      r0, [sp, #0x38]          ; 0225162C 38008de5
	mov      r1, #0x3f800000          ; 02251630 fe15a0e3
	mov      r0, r6                   ; 02251634 0600a0e1
	str      r1, [sp, #0x3c]          ; 02251638 3c108de5
	bl       SkillGetElement          ; 0225163C b2b5ffeb
	ldr      r1, [pc, #0x120]         ; 02251640 20119fe5
	lsl      r0, r0, #0x18            ; 02251644 000ca0e1
	ldrsb    r1, [r1, r4]             ; 02251648 d41091e1
	asr      r2, r0, #0x18            ; 0225164C 402ca0e1
	cmp      r2, r1                   ; 02251650 010052e1
	ldrne    r0, [pc, #0x110]         ; 02251654 10019f15
	ldrsbne  r0, [r0, r4]             ; 02251658 d4009011
	cmpne    r2, r0                   ; 0225165C 00005211
	ldreq    r0, [pc, #0x108]         ; 02251660 08019f05
	streq    r0, [sp, #0x3c]          ; 02251664 3c008d05
	add      r0, sp, #0x40            ; 02251668 40008de2
	bl       BattleCalcAttack         ; 0225166C f7feffeb
	mov      r4, r0                   ; 02251670 0040a0e1
	add      r0, sp, #0x1c            ; 02251674 1c008de2
	bl       BattleCalcDefense        ; 02251678 43ffffeb
	mov      r1, r0                   ; 0225167C 0010a0e1
	mov      r0, r4                   ; 02251680 0400a0e1
	bl       FloatSub                 ; 02251684 174df7eb
	ldr      r1, [pc, #0xe4]          ; 02251688 e4109fe5
	mov      r4, r0                   ; 0225168C 0040a0e1
	ldrsh    r0, [r1, r5]             ; 02251690 f50091e1
	bl       SpeciesGetInfo           ; 02251694 4f6cf9eb
	ldr      r0, [r0]                 ; 02251698 000090e5
	add      r1, sp, #0               ; 0225169C 00108de2
	ldrsb    r2, [r0, #2]             ; 022516A0 d220d0e1
	mov      r0, r4                   ; 022516A4 0400a0e1
	ldr      r1, [r1, r2, lsl #2]     ; 022516A8 021191e7
	bl       FloatMul                 ; 022516AC 094cf7eb
	ldr      r1, [pc, #0xc0]          ; 022516B0 c0109fe5
	mov      r6, r0                   ; 022516B4 0060a0e1
	ldrsh    r0, [r1, r5]             ; 022516B8 f50091e1
	cmp      r0, #0                   ; 022516BC 000050e3
	beq      .loc_022516EC            ; 022516C0 0900000a
	bl       FloatFromS32             ; 022516C4 7949f7eb
	mov      r1, r0                   ; 022516C8 0010a0e1
	mov      r0, r6                   ; 022516CC 0600a0e1
	bl       FloatMul                 ; 022516D0 004cf7eb
	ldr      r1, [pc, #0xa0]          ; 022516D4 a0109fe5
	bl       FloatDiv                 ; 022516D8 a34df7eb
	mov      r1, r0                   ; 022516DC 0010a0e1
	mov      r0, r6                   ; 022516E0 0600a0e1
	bl       FloatAdd                 ; 022516E4 734cf7eb
	mov      r6, r0                   ; 022516E8 0060a0e1
.loc_022516EC:
	mov      r4, #0x3f800000          ; 022516EC fe45a0e3
	mov      r0, r6                   ; 022516F0 0600a0e1
	mov      r1, r4                   ; 022516F4 0410a0e1
	bl       FloatLt                  ; 022516F8 1a49f7eb
	movlo    r6, r4                   ; 022516FC 0460a031
	ldr      r4, [pc, #0x78]          ; 02251700 78409fe5
	mov      r0, r6                   ; 02251704 0600a0e1
	mov      r1, r4                   ; 02251708 0410a0e1
	bl       FloatGe                  ; 0225170C cd48f7eb
	subhs    r6, r4, #0x400           ; 02251710 016b4422
	mov      r0, r6                   ; 02251714 0600a0e1
	bl       FloatToS32               ; 02251718 0e4bf7eb
	add      sp, sp, #0x6c            ; 0225171C 6cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02251720 f881bde8
	.word    0x0225F298          ; 02251724
	.word    0x0225FC70          ; 02251728
	.word    0x0225FC00          ; 0225172C
	.word    0x0225FC3C          ; 02251730
	.word    0x0225FBAE          ; 02251734
	.word    0x0225FC30          ; 02251738
	.word    0x0225FBEC          ; 0225173C
	.word    0x0225FBE8          ; 02251740
	.word    0x66666667          ; 02251744
	.word    0x3C23D70A          ; 02251748
	.word    0x3F733333          ; 0225174C
	.word    0x0225FC2A          ; 02251750
	.word    0x0225FC2B          ; 02251754
	.word    0x0225FC72          ; 02251758
	.word    0x0225FC10          ; 0225175C
	.word    0x0225FC40          ; 02251760
	.word    0x0225FC34          ; 02251764
	.word    0x0225FC2C          ; 02251768
	.word    0x0225FC2D          ; 0225176C
	.word    0x3FD33333          ; 02251770
	.word    0x0225FBA4          ; 02251774
	.word    0x0225FC7E          ; 02251778
	.word    0x42C80000          ; 0225177C
	.word    0x461C4000          ; 02251780


BattleRollCritical::
; battle_roll_critical(attacker, skill): 1 = critical hit.
; arm at 0x02251784, 0xC0 bytes
; calls: SkillGetCriticalBonus, BattleRandom, BattleCalcCriticalChance
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02251784 10402de9
	sub      sp, sp, #0x18            ; 02251788 18d04de2
	mov      r4, r0                   ; 0225178C 0040a0e1
	mov      r0, r1                   ; 02251790 0100a0e1
	bl       SkillGetCriticalBonus    ; 02251794 81b5ffeb
	bl       FloatFromS32             ; 02251798 4449f7eb
	mov      r1, #0x114               ; 0225179C 451fa0e3
	smulbb   r4, r4, r1               ; 022517A0 840164e1
	ldr      r1, [pc, #0x84]          ; 022517A4 84109fe5
	str      r0, [sp]                 ; 022517A8 00008de5
	ldrsh    r0, [r1, r4]             ; 022517AC f40091e1
	bl       FloatFromS32             ; 022517B0 3e49f7eb
	ldr      r1, [pc, #0x78]          ; 022517B4 78109fe5
	str      r0, [sp, #4]             ; 022517B8 04008de5
	ldrsh    r0, [r1, r4]             ; 022517BC f40091e1
	bl       FloatFromS32             ; 022517C0 3a49f7eb
	ldr      r1, [pc, #0x6c]          ; 022517C4 6c109fe5
	str      r0, [sp, #8]             ; 022517C8 08008de5
	ldrsh    r0, [r1, r4]             ; 022517CC f40091e1
	bl       FloatFromS32             ; 022517D0 3649f7eb
	ldr      r1, [pc, #0x60]          ; 022517D4 60109fe5
	str      r0, [sp, #0xc]           ; 022517D8 0c008de5
	ldrb     r0, [r1, r4]             ; 022517DC 0400d1e7
	bl       FloatFromU32             ; 022517E0 4449f7eb
	str      r0, [sp, #0x10]          ; 022517E4 10008de5
	bl       BattleRandom             ; 022517E8 06f9ffeb
	ldr      r3, [pc, #0x4c]          ; 022517EC 4c309fe5
	lsr      r1, r0, #0x1f            ; 022517F0 a01fa0e1
	smull    r2, ip, r3, r0           ; 022517F4 9320cce0
	add      ip, r1, ip, asr #5       ; 022517F8 ccc281e0
	mov      r3, #0x64                ; 022517FC 6430a0e3
	smull    r1, r2, r3, ip           ; 02251800 931cc2e0
	sub      ip, r0, r1               ; 02251804 01c040e0
	mov      r0, ip                   ; 02251808 0c00a0e1
	bl       FloatFromS32             ; 0225180C 2749f7eb
	mov      r1, r0                   ; 02251810 0010a0e1
	mov      r0, #0x3f800000          ; 02251814 fe05a0e3
	bl       FloatAdd                 ; 02251818 264cf7eb
	str      r0, [sp, #0x14]          ; 0225181C 14008de5
	add      r0, sp, #0               ; 02251820 00008de2
	bl       BattleCalcCriticalChance ; 02251824 060000eb
	add      sp, sp, #0x18            ; 02251828 18d08de2
	pop      {r4, pc}                 ; 0225182C 1080bde8
	.word    0x0225FC7A          ; 02251830
	.word    0x0225FC5E          ; 02251834
	.word    0x0225FC26          ; 02251838
	.word    0x0225FBEC          ; 0225183C
	.word    0x51EB851F          ; 02251840


BattleCalcCriticalChance::
; Leaf function (calls nothing)
; arm at 0x02251844, 0x68 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02251844 38402de9
	mov      r5, r0                   ; 02251848 0050a0e1
	ldr      r0, [r5, #0x10]          ; 0225184C 100095e5
	ldr      r1, [pc, #0x50]          ; 02251850 50109fe5
	bl       FloatDiv                 ; 02251854 444df7eb
	mov      r4, r0                   ; 02251858 0040a0e1
	ldr      r1, [r5]                 ; 0225185C 001095e5
	mov      r0, #0x3f800000          ; 02251860 fe05a0e3
	bl       FloatAdd                 ; 02251864 134cf7eb
	ldr      r1, [r5, #4]             ; 02251868 041095e5
	bl       FloatAdd                 ; 0225186C 114cf7eb
	mov      r1, r0                   ; 02251870 0010a0e1
	ldr      r0, [r5, #8]             ; 02251874 080095e5
	bl       FloatAdd                 ; 02251878 0e4cf7eb
	mov      r1, r0                   ; 0225187C 0010a0e1
	ldr      r0, [r5, #0xc]           ; 02251880 0c0095e5
	bl       FloatAdd                 ; 02251884 0b4cf7eb
	mov      r1, r0                   ; 02251888 0010a0e1
	mov      r0, r4                   ; 0225188C 0400a0e1
	bl       FloatAdd                 ; 02251890 084cf7eb
	ldr      r1, [r5, #0x14]          ; 02251894 141095e5
	bl       FloatGt                  ; 02251898 8148f7eb
	movhi    r0, #1                   ; 0225189C 0100a083
	movls    r0, #0                   ; 022518A0 0000a093
	pop      {r3, r4, r5, pc}         ; 022518A4 3880bde8
	.word    0x41C00000          ; 022518A8


BattleGetAttackCount::
; Uses multiply instructions
; Contains a loop
; arm at 0x022518AC, 0x3A8 bytes
; calls: BattleRandom
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022518AC f0472de9
	mov      r5, r0                   ; 022518B0 0050a0e1
	mov      r0, #0x114               ; 022518B4 450fa0e3
	smulbb   r6, r5, r0               ; 022518B8 850066e1
	ldr      r0, [pc, #0x368]         ; 022518BC 68039fe5
	ldr      r1, [pc, #0x368]         ; 022518C0 68139fe5
	ldrsh    r0, [r0, r6]             ; 022518C4 f60090e1
	ldr      r4, [r1, r6]             ; 022518C8 064091e7
	bl       FloatFromS32             ; 022518CC f748f7eb
	mov      r1, r0                   ; 022518D0 0010a0e1
	mov      r0, r4                   ; 022518D4 0400a0e1
	bl       FloatAdd                 ; 022518D8 f64bf7eb
	ldr      r1, [pc, #0x350]         ; 022518DC 50139fe5
	mov      r4, r0                   ; 022518E0 0040a0e1
	ldrsh    r0, [r1, r6]             ; 022518E4 f60091e1
	bl       FloatFromS32             ; 022518E8 f048f7eb
	mov      r1, r0                   ; 022518EC 0010a0e1
	mov      r0, r4                   ; 022518F0 0400a0e1
	bl       FloatAdd                 ; 022518F4 ef4bf7eb
	cmp      r5, #6                   ; 022518F8 060055e3
	mov      r4, r0                   ; 022518FC 0040a0e1
	mov      r5, #0                   ; 02251900 0050a0e3
	mov      r6, #0x114               ; 02251904 456fa0e3
	bge      .loc_02251984            ; 02251908 1d0000aa
	ldr      r7, [pc, #0x324]         ; 0225190C 24739fe5
	mov      r8, r5                   ; 02251910 0580a0e1
	mov      sb, r5                   ; 02251914 0590a0e1
.loc_02251918:
	mla      sl, sb, r6, r7           ; 02251918 99762ae0
	ldrb     r0, [sl, #0x6e8]         ; 0225191C e806dae5
	cmp      r0, #0                   ; 02251920 000050e3
	beq      .loc_02251968            ; 02251924 0f00000a
	ldr      r1, [sl, #0x704]         ; 02251928 04179ae5
	mov      r0, r5                   ; 0225192C 0500a0e1
	bl       FloatAdd                 ; 02251930 e04bf7eb
	ldr      r1, [sl, #0x740]         ; 02251934 40179ae5
	bl       FloatAdd                 ; 02251938 de4bf7eb
	add      r1, sl, #0x700           ; 0225193C 071c8ae2
	mov      r5, r0                   ; 02251940 0050a0e1
	ldrsh    r0, [r1, #0x70]          ; 02251944 f007d1e1
	bl       FloatFromS32             ; 02251948 d848f7eb
	mov      r1, r0                   ; 0225194C 0010a0e1
	mov      r0, r5                   ; 02251950 0500a0e1
	bl       FloatAdd                 ; 02251954 d74bf7eb
	add      r1, r8, #1               ; 02251958 011088e2
	lsl      r1, r1, #0x10            ; 0225195C 0118a0e1
	mov      r5, r0                   ; 02251960 0050a0e1
	asr      r8, r1, #0x10            ; 02251964 4188a0e1
.loc_02251968:
	add      r0, sb, #1               ; 02251968 010089e2
	lsl      r0, r0, #0x10            ; 0225196C 0008a0e1
	asr      sb, r0, #0x10            ; 02251970 4098a0e1
	cmp      sb, #6                   ; 02251974 060059e3
	blt      .loc_02251918            ; 02251978 e6ffffba
	mov      r0, r8                   ; 0225197C 0800a0e1
	b        .loc_022519F4            ; 02251980 1b0000ea
.loc_02251984:
	ldr      r7, [pc, #0x2ac]         ; 02251984 ac729fe5
	mov      sb, r5                   ; 02251988 0590a0e1
	mov      sl, r5                   ; 0225198C 05a0a0e1
.loc_02251990:
	mla      r8, sl, r6, r7           ; 02251990 9a7628e0
	ldrb     r0, [r8, #0x70]          ; 02251994 7000d8e5
	cmp      r0, #0                   ; 02251998 000050e3
	beq      .loc_022519DC            ; 0225199C 0e00000a
	ldr      r1, [r8, #0x8c]          ; 022519A0 8c1098e5
	mov      r0, r5                   ; 022519A4 0500a0e1
	bl       FloatAdd                 ; 022519A8 c24bf7eb
	ldr      r1, [r8, #0xc8]          ; 022519AC c81098e5
	bl       FloatAdd                 ; 022519B0 c04bf7eb
	mov      r5, r0                   ; 022519B4 0050a0e1
	ldrsh    r0, [r8, #0xf8]          ; 022519B8 f80fd8e1
	bl       FloatFromS32             ; 022519BC bb48f7eb
	mov      r1, r0                   ; 022519C0 0010a0e1
	mov      r0, r5                   ; 022519C4 0500a0e1
	bl       FloatAdd                 ; 022519C8 ba4bf7eb
	add      r1, sb, #1               ; 022519CC 011089e2
	lsl      r1, r1, #0x10            ; 022519D0 0118a0e1
	mov      r5, r0                   ; 022519D4 0050a0e1
	asr      sb, r1, #0x10            ; 022519D8 4198a0e1
.loc_022519DC:
	add      r0, sl, #1               ; 022519DC 01008ae2
	lsl      r0, r0, #0x10            ; 022519E0 0008a0e1
	asr      sl, r0, #0x10            ; 022519E4 40a8a0e1
	cmp      sl, #6                   ; 022519E8 06005ae3
	blt      .loc_02251990            ; 022519EC e7ffffba
	mov      r0, sb                   ; 022519F0 0900a0e1
.loc_022519F4:
	bl       FloatFromS32             ; 022519F4 ad48f7eb
	mov      r1, r0                   ; 022519F8 0010a0e1
	mov      r0, r5                   ; 022519FC 0500a0e1
	bl       FloatDiv                 ; 02251A00 d94cf7eb
	mov      r5, r0                   ; 02251A04 0050a0e1
	ldr      r0, [pc, #0x22c]         ; 02251A08 2c029fe5
	mov      r1, r4                   ; 02251A0C 0410a0e1
	bl       FloatAdd                 ; 02251A10 a84bf7eb
	ldr      r7, [pc, #0x224]         ; 02251A14 24729fe5
	mov      r1, r7                   ; 02251A18 0710a0e1
	bl       FloatDiv                 ; 02251A1C d24cf7eb
	mov      r6, r0                   ; 02251A20 0060a0e1
	bl       BattleRandom             ; 02251A24 77f8ffeb
	ldr      r3, [pc, #0x214]         ; 02251A28 14329fe5
	lsr      r1, r0, #0x1f            ; 02251A2C a01fa0e1
	smull    r2, r8, r3, r0           ; 02251A30 9320c8e0
	add      r8, r1, r8, asr #5       ; 02251A34 c88281e0
	mov      r3, #0x62                ; 02251A38 6230a0e3
	smull    r1, r2, r3, r8           ; 02251A3C 9318c2e0
	sub      r8, r0, r1               ; 02251A40 018040e0
	add      r0, r8, #1               ; 02251A44 010088e2
	bl       FloatFromS32             ; 02251A48 9848f7eb
	mov      r1, r6                   ; 02251A4C 0610a0e1
	bl       FloatLt                  ; 02251A50 4448f7eb
	bhs      .loc_02251ABC            ; 02251A54 1800002a
	bl       BattleRandom             ; 02251A58 6af8ffeb
	ldr      r3, [pc, #0x1e4]         ; 02251A5C e4319fe5
	lsr      r1, r0, #0x1f            ; 02251A60 a01fa0e1
	smull    r2, r6, r3, r0           ; 02251A64 9320c6e0
	add      r6, r0, r6               ; 02251A68 066080e0
	add      r6, r1, r6, asr #6       ; 02251A6C 466381e0
	mov      r3, #0x63                ; 02251A70 6330a0e3
	smull    r1, r2, r3, r6           ; 02251A74 9316c2e0
	sub      r6, r0, r1               ; 02251A78 016040e0
	add      r0, r6, #1               ; 02251A7C 010086e2
	lsl      r0, r0, #0x10            ; 02251A80 0008a0e1
	asr      r0, r0, #0x10            ; 02251A84 4008a0e1
	bl       FloatFromS32             ; 02251A88 8848f7eb
	mov      r6, r0                   ; 02251A8C 0060a0e1
	mov      r0, r4                   ; 02251A90 0400a0e1
	mov      r1, r5                   ; 02251A94 0510a0e1
	bl       FloatSub                 ; 02251A98 124cf7eb
	mov      r1, r0                   ; 02251A9C 0010a0e1
	add      r0, r7, #0xa80000        ; 02251AA0 2a0787e2
	bl       FloatAdd                 ; 02251AA4 834bf7eb
	mov      r1, r0                   ; 02251AA8 0010a0e1
	mov      r0, r6                   ; 02251AAC 0600a0e1
	bl       FloatLe                  ; 02251AB0 1248f7eb
	movls    r0, #4                   ; 02251AB4 0400a093
	popls    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02251AB8 f087bd98
.loc_02251ABC:
	ldr      r0, [pc, #0x188]         ; 02251ABC 88019fe5
	mov      r1, r4                   ; 02251AC0 0410a0e1
	bl       FloatAdd                 ; 02251AC4 7b4bf7eb
	ldr      r7, [pc, #0x170]         ; 02251AC8 70719fe5
	mov      r1, r7                   ; 02251ACC 0710a0e1
	bl       FloatDiv                 ; 02251AD0 a54cf7eb
	mov      r6, r0                   ; 02251AD4 0060a0e1
	bl       BattleRandom             ; 02251AD8 4af8ffeb
	ldr      r3, [pc, #0x160]         ; 02251ADC 60319fe5
	lsr      r1, r0, #0x1f            ; 02251AE0 a01fa0e1
	smull    r2, r8, r3, r0           ; 02251AE4 9320c8e0
	add      r8, r1, r8, asr #5       ; 02251AE8 c88281e0
	mov      r3, #0x62                ; 02251AEC 6230a0e3
	smull    r1, r2, r3, r8           ; 02251AF0 9318c2e0
	sub      r8, r0, r1               ; 02251AF4 018040e0
	add      r0, r8, #1               ; 02251AF8 010088e2
	bl       FloatFromS32             ; 02251AFC 6b48f7eb
	mov      r1, r6                   ; 02251B00 0610a0e1
	bl       FloatLt                  ; 02251B04 1748f7eb
	bhs      .loc_02251B70            ; 02251B08 1800002a
	bl       BattleRandom             ; 02251B0C 3df8ffeb
	ldr      r3, [pc, #0x130]         ; 02251B10 30319fe5
	lsr      r1, r0, #0x1f            ; 02251B14 a01fa0e1
	smull    r2, r6, r3, r0           ; 02251B18 9320c6e0
	add      r6, r0, r6               ; 02251B1C 066080e0
	add      r6, r1, r6, asr #6       ; 02251B20 466381e0
	mov      r3, #0x63                ; 02251B24 6330a0e3
	smull    r1, r2, r3, r6           ; 02251B28 9316c2e0
	sub      r6, r0, r1               ; 02251B2C 016040e0
	add      r0, r6, #1               ; 02251B30 010086e2
	lsl      r0, r0, #0x10            ; 02251B34 0008a0e1
	asr      r0, r0, #0x10            ; 02251B38 4008a0e1
	bl       FloatFromS32             ; 02251B3C 5b48f7eb
	mov      r6, r0                   ; 02251B40 0060a0e1
	mov      r0, r4                   ; 02251B44 0400a0e1
	mov      r1, r5                   ; 02251B48 0510a0e1
	bl       FloatSub                 ; 02251B4C e54bf7eb
	mov      r1, r0                   ; 02251B50 0010a0e1
	add      r0, r7, #0xec0000        ; 02251B54 3b0787e2
	bl       FloatAdd                 ; 02251B58 564bf7eb
	mov      r1, r0                   ; 02251B5C 0010a0e1
	mov      r0, r6                   ; 02251B60 0600a0e1
	bl       FloatLe                  ; 02251B64 e547f7eb
	movls    r0, #3                   ; 02251B68 0300a093
	popls    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02251B6C f087bd98
.loc_02251B70:
	ldr      r0, [pc, #0xd8]          ; 02251B70 d8009fe5
	mov      r1, r4                   ; 02251B74 0410a0e1
	bl       FloatAdd                 ; 02251B78 4e4bf7eb
	ldr      r7, [pc, #0xbc]          ; 02251B7C bc709fe5
	mov      r1, r7                   ; 02251B80 0710a0e1
	bl       FloatDiv                 ; 02251B84 784cf7eb
	mov      r6, r0                   ; 02251B88 0060a0e1
	bl       BattleRandom             ; 02251B8C 1df8ffeb
	ldr      r3, [pc, #0xac]          ; 02251B90 ac309fe5
	lsr      r1, r0, #0x1f            ; 02251B94 a01fa0e1
	smull    r2, r8, r3, r0           ; 02251B98 9320c8e0
	add      r8, r1, r8, asr #5       ; 02251B9C c88281e0
	mov      r3, #0x62                ; 02251BA0 6230a0e3
	smull    r1, r2, r3, r8           ; 02251BA4 9318c2e0
	sub      r8, r0, r1               ; 02251BA8 018040e0
	add      r0, r8, #1               ; 02251BAC 010088e2
	bl       FloatFromS32             ; 02251BB0 3e48f7eb
	mov      r1, r6                   ; 02251BB4 0610a0e1
	bl       FloatLt                  ; 02251BB8 ea47f7eb
	bhs      .loc_02251C24            ; 02251BBC 1800002a
	bl       BattleRandom             ; 02251BC0 10f8ffeb
	ldr      r3, [pc, #0x7c]          ; 02251BC4 7c309fe5
	lsr      r1, r0, #0x1f            ; 02251BC8 a01fa0e1
	smull    r2, r6, r3, r0           ; 02251BCC 9320c6e0
	add      r6, r0, r6               ; 02251BD0 066080e0
	add      r6, r1, r6, asr #6       ; 02251BD4 466381e0
	mov      r3, #0x63                ; 02251BD8 6330a0e3
	smull    r1, r2, r3, r6           ; 02251BDC 9316c2e0
	sub      r6, r0, r1               ; 02251BE0 016040e0
	add      r0, r6, #1               ; 02251BE4 010086e2
	lsl      r0, r0, #0x10            ; 02251BE8 0008a0e1
	asr      r0, r0, #0x10            ; 02251BEC 4008a0e1
	bl       FloatFromS32             ; 02251BF0 2e48f7eb
	mov      r6, r0                   ; 02251BF4 0060a0e1
	mov      r0, r4                   ; 02251BF8 0400a0e1
	mov      r1, r5                   ; 02251BFC 0510a0e1
	bl       FloatSub                 ; 02251C00 b84bf7eb
	mov      r1, r0                   ; 02251C04 0010a0e1
	add      r0, r7, #0x1140000       ; 02251C08 450787e2
	bl       FloatAdd                 ; 02251C0C 294bf7eb
	mov      r1, r0                   ; 02251C10 0010a0e1
	mov      r0, r6                   ; 02251C14 0600a0e1
	bl       FloatLe                  ; 02251C18 b847f7eb
	movls    r0, #2                   ; 02251C1C 0200a093
	popls    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02251C20 f087bd98
.loc_02251C24:
	mov      r0, #1                   ; 02251C24 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02251C28 f087bde8
	.word    0x0225FC74          ; 02251C2C
	.word    0x0225FC08          ; 02251C30
	.word    0x0225FC5E          ; 02251C34
	.word    0x0225FB7C          ; 02251C38
	.word    0xC4C80000          ; 02251C3C
	.word    0x41200000          ; 02251C40
	.word    0x5397829D          ; 02251C44
	.word    0xA57EB503          ; 02251C48
	.word    0xC4480000          ; 02251C4C
	.word    0xC3960000          ; 02251C50


UnitRollConfusion::
; Uses multiply instructions
; arm at 0x02251C54, 0xC4 bytes
; calls: BattleRandom
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02251C54 70402de9
	mov      r1, #0x114               ; 02251C58 451fa0e3
	smulbb   r6, r0, r1               ; 02251C5C 800166e1
	ldr      r0, [pc, #0xa0]          ; 02251C60 a0009fe5
	ldrb     r0, [r0, r6]             ; 02251C64 0600d0e7
	bl       FloatFromU32             ; 02251C68 2248f7eb
	ldr      r5, [pc, #0x98]          ; 02251C6C 98509fe5
	mov      r1, r5                   ; 02251C70 0510a0e1
	bl       FloatDiv                 ; 02251C74 3c4cf7eb
	ldr      r1, [pc, #0x90]          ; 02251C78 90109fe5
	mov      r4, r0                   ; 02251C7C 0040a0e1
	ldrsh    r0, [r1, r6]             ; 02251C80 f60091e1
	bl       FloatFromS32             ; 02251C84 0948f7eb
	sub      r1, r5, #0xff000000      ; 02251C88 ff1445e2
	bl       FloatDiv                 ; 02251C8C 364cf7eb
	mov      r1, r0                   ; 02251C90 0010a0e1
	mov      r0, r4                   ; 02251C94 0400a0e1
	bl       FloatAdd                 ; 02251C98 064bf7eb
	sub      r1, r5, #0xa80000        ; 02251C9C 2a1745e2
	bl       FloatDiv                 ; 02251CA0 314cf7eb
	mov      r4, #0x3f800000          ; 02251CA4 fe45a0e3
	mov      r1, r0                   ; 02251CA8 0010a0e1
	mov      r0, r4                   ; 02251CAC 0400a0e1
	bl       FloatSub                 ; 02251CB0 8c4bf7eb
	mov      r1, r0                   ; 02251CB4 0010a0e1
	add      r0, r4, #0x3200000       ; 02251CB8 320684e2
	bl       FloatMul                 ; 02251CBC 854af7eb
	mov      r4, r0                   ; 02251CC0 0040a0e1
	bl       BattleRandom             ; 02251CC4 cff7ffeb
	ldr      r3, [pc, #0x44]          ; 02251CC8 44309fe5
	lsr      r1, r0, #0x1f            ; 02251CCC a01fa0e1
	smull    r2, ip, r3, r0           ; 02251CD0 9320cce0
	add      ip, r0, ip               ; 02251CD4 0cc080e0
	add      ip, r1, ip, asr #6       ; 02251CD8 4cc381e0
	mov      r3, #0x63                ; 02251CDC 6330a0e3
	smull    r1, r2, r3, ip           ; 02251CE0 931cc2e0
	sub      ip, r0, r1               ; 02251CE4 01c040e0
	add      r0, ip, #1               ; 02251CE8 01008ce2
	bl       FloatFromS32             ; 02251CEC ef47f7eb
	mov      r1, r0                   ; 02251CF0 0010a0e1
	mov      r0, r4                   ; 02251CF4 0400a0e1
	bl       FloatLt                  ; 02251CF8 9a47f7eb
	movlo    r0, #1                   ; 02251CFC 0100a033
	movhs    r0, #0                   ; 02251D00 0000a023
	pop      {r4, r5, r6, pc}         ; 02251D04 7080bde8
	.word    0x0225FBEC          ; 02251D08
	.word    0x41C80000          ; 02251D0C
	.word    0x0225FBAE          ; 02251D10
	.word    0xA57EB503          ; 02251D14


UnitRollParalysis::
; Uses multiply instructions
; arm at 0x02251D18, 0xC4 bytes
; calls: BattleRandom
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02251D18 70402de9
	mov      r1, #0x114               ; 02251D1C 451fa0e3
	smulbb   r6, r0, r1               ; 02251D20 800166e1
	ldr      r0, [pc, #0xa0]          ; 02251D24 a0009fe5
	ldrb     r0, [r0, r6]             ; 02251D28 0600d0e7
	bl       FloatFromU32             ; 02251D2C f147f7eb
	ldr      r5, [pc, #0x98]          ; 02251D30 98509fe5
	mov      r1, r5                   ; 02251D34 0510a0e1
	bl       FloatDiv                 ; 02251D38 0b4cf7eb
	ldr      r1, [pc, #0x90]          ; 02251D3C 90109fe5
	mov      r4, r0                   ; 02251D40 0040a0e1
	ldrsh    r0, [r1, r6]             ; 02251D44 f60091e1
	bl       FloatFromS32             ; 02251D48 d847f7eb
	add      r1, r5, #0xd80000        ; 02251D4C 361785e2
	bl       FloatDiv                 ; 02251D50 054cf7eb
	mov      r1, r0                   ; 02251D54 0010a0e1
	mov      r0, r4                   ; 02251D58 0400a0e1
	bl       FloatAdd                 ; 02251D5C d54af7eb
	sub      r1, r5, #0xa80000        ; 02251D60 2a1745e2
	bl       FloatDiv                 ; 02251D64 004cf7eb
	mov      r4, #0x3f800000          ; 02251D68 fe45a0e3
	mov      r1, r0                   ; 02251D6C 0010a0e1
	mov      r0, r4                   ; 02251D70 0400a0e1
	bl       FloatSub                 ; 02251D74 5b4bf7eb
	mov      r1, r0                   ; 02251D78 0010a0e1
	add      r0, r4, #0x2dc0000       ; 02251D7C b70784e2
	bl       FloatMul                 ; 02251D80 544af7eb
	mov      r4, r0                   ; 02251D84 0040a0e1
	bl       BattleRandom             ; 02251D88 9ef7ffeb
	ldr      r3, [pc, #0x44]          ; 02251D8C 44309fe5
	lsr      r1, r0, #0x1f            ; 02251D90 a01fa0e1
	smull    r2, ip, r3, r0           ; 02251D94 9320cce0
	add      ip, r0, ip               ; 02251D98 0cc080e0
	add      ip, r1, ip, asr #6       ; 02251D9C 4cc381e0
	mov      r3, #0x63                ; 02251DA0 6330a0e3
	smull    r1, r2, r3, ip           ; 02251DA4 931cc2e0
	sub      ip, r0, r1               ; 02251DA8 01c040e0
	add      r0, ip, #1               ; 02251DAC 01008ce2
	bl       FloatFromS32             ; 02251DB0 be47f7eb
	mov      r1, r0                   ; 02251DB4 0010a0e1
	mov      r0, r4                   ; 02251DB8 0400a0e1
	bl       FloatLt                  ; 02251DBC 6947f7eb
	movlo    r0, #1                   ; 02251DC0 0100a033
	movhs    r0, #0                   ; 02251DC4 0000a023
	pop      {r4, r5, r6, pc}         ; 02251DC8 7080bde8
	.word    0x0225FBEC          ; 02251DCC
	.word    0x41C80000          ; 02251DD0
	.word    0x0225FBAE          ; 02251DD4
	.word    0xA57EB503          ; 02251DD8


UnitRollCounter::
; Uses multiply instructions
; arm at 0x02251DDC, 0x40 bytes
; calls: BattleRandom
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02251DDC 08402de9
	bl       BattleRandom             ; 02251DE0 88f7ffeb
	ldr      r3, [pc, #0x2c]          ; 02251DE4 2c309fe5
	lsr      r1, r0, #0x1f            ; 02251DE8 a01fa0e1
	smull    r2, ip, r3, r0           ; 02251DEC 9320cce0
	add      ip, r1, ip, asr #5       ; 02251DF0 ccc281e0
	mov      r3, #0x64                ; 02251DF4 6430a0e3
	smull    r1, r2, r3, ip           ; 02251DF8 931cc2e0
	sub      ip, r0, r1               ; 02251DFC 01c040e0
	lsl      r0, ip, #0x10            ; 02251E00 0c08a0e1
	asr      r0, r0, #0x10            ; 02251E04 4008a0e1
	cmp      r0, #0x32                ; 02251E08 320050e3
	movlt    r0, #1                   ; 02251E0C 0100a0b3
	movge    r0, #0                   ; 02251E10 0000a0a3
	pop      {r3, pc}                 ; 02251E14 0880bde8
	.word    0x51EB851F          ; 02251E18


UnitsUpdateBonuses::
; Uses multiply instructions
; Contains a loop
; arm at 0x02251E1C, 0x64 bytes
; calls: UnitApplyTrait, UnitsUpdateNeighbourBonuses
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02251E1C 70402de9
	ldr      r1, [pc, #0x54]          ; 02251E20 54109fe5
	mov      r4, r0                   ; 02251E24 0040a0e1
	mov      r0, #0x114               ; 02251E28 450fa0e3
	mla      r6, r4, r0, r1           ; 02251E2C 941026e0
	mov      r5, #0                   ; 02251E30 0050a0e3
	mov      r1, r5                   ; 02251E34 0510a0e1
	add      r0, r6, #0xb4            ; 02251E38 b40086e2
	mov      r2, #0x40                ; 02251E3C 4020a0e3
	bl       MiCpuFill8               ; 02251E40 50d8f6eb
.loc_02251E44:
	add      r0, r6, r5, lsl #1       ; 02251E44 850086e0
	ldrsh    r1, [r0, #0x62]          ; 02251E48 f216d0e1
	cmp      r1, #0                   ; 02251E4C 000051e3
	blt      .loc_02251E5C            ; 02251E50 010000ba
	mov      r0, r4                   ; 02251E54 0400a0e1
	bl       UnitApplyTrait           ; 02251E58 080000eb
.loc_02251E5C:
	add      r0, r5, #1               ; 02251E5C 010085e2
	lsl      r0, r0, #0x10            ; 02251E60 0008a0e1
	asr      r5, r0, #0x10            ; 02251E64 4058a0e1
	cmp      r5, #4                   ; 02251E68 040055e3
	blt      .loc_02251E44            ; 02251E6C f4ffffba
	mov      r0, r4                   ; 02251E70 0400a0e1
	bl       UnitsUpdateNeighbourBonuses ; 02251E74 ef0100eb
	pop      {r4, r5, r6, pc}         ; 02251E78 7080bde8
	.word    0x0225FB7C          ; 02251E7C


UnitApplyTrait::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02251E80, 0x520 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02251E80 f8432de9
	mov      r7, r0                   ; 02251E84 0070a0e1
	mov      r0, r1                   ; 02251E88 0100a0e1
	ldr      r4, [pc, #0x498]         ; 02251E8C 98449fe5
	mov      r6, #0x114               ; 02251E90 456fa0e3
	bl       TraitGetRecord           ; 02251E94 776af9eb
	ldr      sb, [r0]                 ; 02251E98 009090e5
	ldrsh    r5, [sb, #4]             ; 02251E9C f450d9e1
	ldrsb    r8, [sb, #3]             ; 02251EA0 d380d9e1
	mov      r0, r5                   ; 02251EA4 0500a0e1
	bl       FloatFromS32             ; 02251EA8 8047f7eb
	ldrsb    r2, [sb, #2]             ; 02251EAC d220d9e1
	mov      r1, r0                   ; 02251EB0 0010a0e1
	cmp      r2, #0x1d                ; 02251EB4 1d0052e3
	addls    pc, pc, r2, lsl #2       ; 02251EB8 02f18f90
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02251EBC f883bde8
.loc_02251EC0:
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02251EC0 f883bde8
.loc_02251EC4:
	b        .loc_02251F38            ; 02251EC4 1b0000ea
.loc_02251EC8:
	b        .loc_02251F7C            ; 02251EC8 2b0000ea
.loc_02251ECC:
	b        .loc_02251FC0            ; 02251ECC 3b0000ea
.loc_02251ED0:
	b        .loc_02252004            ; 02251ED0 4b0000ea
.loc_02251ED4:
	b        .loc_02252048            ; 02251ED4 5b0000ea
.loc_02251ED8:
	b        .loc_0225208C            ; 02251ED8 6b0000ea
.loc_02251EDC:
	b        .loc_022520B0            ; 02251EDC 730000ea
.loc_02251EE0:
	b        .loc_022520D4            ; 02251EE0 7b0000ea
.loc_02251EE4:
	b        .loc_022520F8            ; 02251EE4 830000ea
.loc_02251EE8:
	b        .loc_0225211C            ; 02251EE8 8b0000ea
.loc_02251EEC:
	b        .loc_02252140            ; 02251EEC 930000ea
.loc_02251EF0:
	b        .loc_022521D4            ; 02251EF0 b70000ea
.loc_02251EF4:
	b        .loc_022521E4            ; 02251EF4 ba0000ea
.loc_02251EF8:
	b        .loc_022521F4            ; 02251EF8 bd0000ea
.loc_02251EFC:
	b        .loc_02252204            ; 02251EFC c00000ea
.loc_02251F00:
	b        .loc_02252214            ; 02251F00 c30000ea
.loc_02251F04:
	b        .loc_02252224            ; 02251F04 c60000ea
.loc_02251F08:
	b        .loc_02252254            ; 02251F08 d10000ea
.loc_02251F0C:
	b        .loc_02252264            ; 02251F0C d40000ea
.loc_02251F10:
	b        .loc_02252274            ; 02251F10 d70000ea
.loc_02251F14:
	b        .loc_022522BC            ; 02251F14 e80000ea
.loc_02251F18:
	b        .loc_022522CC            ; 02251F18 eb0000ea
.loc_02251F1C:
	b        .loc_022522DC            ; 02251F1C ee0000ea
.loc_02251F20:
	b        .loc_022522EC            ; 02251F20 f10000ea
.loc_02251F24:
	b        .loc_022522FC            ; 02251F24 f40000ea
.loc_02251F28:
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02251F28 f883bde8
.loc_02251F2C:
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02251F2C f883bde8
.loc_02251F30:
	b        .loc_0225230C            ; 02251F30 f50000ea
.loc_02251F34:
	b        .loc_0225231C            ; 02251F34 f80000ea
.loc_02251F38:
	cmp      r8, #0                   ; 02251F38 000058e3
	beq      .loc_02251F64            ; 02251F3C 0800000a
	mov      r0, r5                   ; 02251F40 0500a0e1
	bl       FloatFromS32             ; 02251F44 5947f7eb
	smulbb   r2, r7, r6               ; 02251F48 870662e1
	ldr      r1, [pc, #0x3dc]         ; 02251F4C dc139fe5
	ldr      r1, [r1, r2]             ; 02251F50 021091e7
	bl       FloatMul                 ; 02251F54 df49f7eb
	ldr      r1, [pc, #0x3d4]         ; 02251F58 d4139fe5
	bl       FloatDiv                 ; 02251F5C 824bf7eb
	mov      r1, r0                   ; 02251F60 0010a0e1
.loc_02251F64:
	smulbb   r4, r7, r6               ; 02251F64 870664e1
	ldr      r5, [pc, #0x3c8]         ; 02251F68 c8539fe5
	ldr      r0, [r5, r4]             ; 02251F6C 040095e7
	bl       FloatAdd                 ; 02251F70 504af7eb
	str      r0, [r5, r4]             ; 02251F74 040085e7
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02251F78 f883bde8
.loc_02251F7C:
	cmp      r8, #0                   ; 02251F7C 000058e3
	beq      .loc_02251FA8            ; 02251F80 0800000a
	mov      r0, r5                   ; 02251F84 0500a0e1
	bl       FloatFromS32             ; 02251F88 4847f7eb
	smulbb   r2, r7, r6               ; 02251F8C 870662e1
	ldr      r1, [pc, #0x3a4]         ; 02251F90 a4139fe5
	ldr      r1, [r1, r2]             ; 02251F94 021091e7
	bl       FloatMul                 ; 02251F98 ce49f7eb
	ldr      r1, [pc, #0x390]         ; 02251F9C 90139fe5
	bl       FloatDiv                 ; 02251FA0 714bf7eb
	mov      r1, r0                   ; 02251FA4 0010a0e1
.loc_02251FA8:
	smulbb   r4, r7, r6               ; 02251FA8 870664e1
	ldr      r5, [pc, #0x38c]         ; 02251FAC 8c539fe5
	ldr      r0, [r5, r4]             ; 02251FB0 040095e7
	bl       FloatAdd                 ; 02251FB4 3f4af7eb
	str      r0, [r5, r4]             ; 02251FB8 040085e7
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02251FBC f883bde8
.loc_02251FC0:
	cmp      r8, #0                   ; 02251FC0 000058e3
	beq      .loc_02251FEC            ; 02251FC4 0800000a
	mov      r0, r5                   ; 02251FC8 0500a0e1
	bl       FloatFromS32             ; 02251FCC 3747f7eb
	smulbb   r2, r7, r6               ; 02251FD0 870662e1
	ldr      r1, [pc, #0x368]         ; 02251FD4 68139fe5
	ldr      r1, [r1, r2]             ; 02251FD8 021091e7
	bl       FloatMul                 ; 02251FDC bd49f7eb
	ldr      r1, [pc, #0x34c]         ; 02251FE0 4c139fe5
	bl       FloatDiv                 ; 02251FE4 604bf7eb
	mov      r1, r0                   ; 02251FE8 0010a0e1
.loc_02251FEC:
	smulbb   r4, r7, r6               ; 02251FEC 870664e1
	ldr      r5, [pc, #0x350]         ; 02251FF0 50539fe5
	ldr      r0, [r5, r4]             ; 02251FF4 040095e7
	bl       FloatAdd                 ; 02251FF8 2e4af7eb
	str      r0, [r5, r4]             ; 02251FFC 040085e7
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252000 f883bde8
.loc_02252004:
	cmp      r8, #0                   ; 02252004 000058e3
	beq      .loc_02252030            ; 02252008 0800000a
	mov      r0, r5                   ; 0225200C 0500a0e1
	bl       FloatFromS32             ; 02252010 2647f7eb
	smulbb   r2, r7, r6               ; 02252014 870662e1
	ldr      r1, [pc, #0x32c]         ; 02252018 2c139fe5
	ldr      r1, [r1, r2]             ; 0225201C 021091e7
	bl       FloatMul                 ; 02252020 ac49f7eb
	ldr      r1, [pc, #0x308]         ; 02252024 08139fe5
	bl       FloatDiv                 ; 02252028 4f4bf7eb
	mov      r1, r0                   ; 0225202C 0010a0e1
.loc_02252030:
	smulbb   r4, r7, r6               ; 02252030 870664e1
	ldr      r5, [pc, #0x314]         ; 02252034 14539fe5
	ldr      r0, [r5, r4]             ; 02252038 040095e7
	bl       FloatAdd                 ; 0225203C 1d4af7eb
	str      r0, [r5, r4]             ; 02252040 040085e7
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252044 f883bde8
.loc_02252048:
	cmp      r8, #0                   ; 02252048 000058e3
	beq      .loc_02252074            ; 0225204C 0800000a
	mov      r0, r5                   ; 02252050 0500a0e1
	bl       FloatFromS32             ; 02252054 1547f7eb
	smulbb   r2, r7, r6               ; 02252058 870662e1
	ldr      r1, [pc, #0x2f0]         ; 0225205C f0129fe5
	ldr      r1, [r1, r2]             ; 02252060 021091e7
	bl       FloatMul                 ; 02252064 9b49f7eb
	ldr      r1, [pc, #0x2c4]         ; 02252068 c4129fe5
	bl       FloatDiv                 ; 0225206C 3e4bf7eb
	mov      r1, r0                   ; 02252070 0010a0e1
.loc_02252074:
	smulbb   r4, r7, r6               ; 02252074 870664e1
	ldr      r5, [pc, #0x2d8]         ; 02252078 d8529fe5
	ldr      r0, [r5, r4]             ; 0225207C 040095e7
	bl       FloatAdd                 ; 02252080 0c4af7eb
	str      r0, [r5, r4]             ; 02252084 040085e7
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252088 f883bde8
.loc_0225208C:
	smulbb   r1, r7, r6               ; 0225208C 870661e1
	ldr      r2, [pc, #0x2c4]         ; 02252090 c4229fe5
	ldrsh    r0, [r2, r1]             ; 02252094 f10092e1
	add      r0, r0, r5               ; 02252098 050080e0
	strh     r0, [r2, r1]             ; 0225209C b10082e1
	ldrsh    r0, [r2, r1]             ; 022520A0 f10092e1
	cmp      r0, r4                   ; 022520A4 040050e1
	strhgt   r4, [r2, r1]             ; 022520A8 b14082c1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022520AC f883bde8
.loc_022520B0:
	smulbb   r1, r7, r6               ; 022520B0 870661e1
	ldr      r2, [pc, #0x2a4]         ; 022520B4 a4229fe5
	ldrsh    r0, [r2, r1]             ; 022520B8 f10092e1
	add      r0, r0, r5               ; 022520BC 050080e0
	strh     r0, [r2, r1]             ; 022520C0 b10082e1
	ldrsh    r0, [r2, r1]             ; 022520C4 f10092e1
	cmp      r0, r4                   ; 022520C8 040050e1
	strhgt   r4, [r2, r1]             ; 022520CC b14082c1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022520D0 f883bde8
.loc_022520D4:
	smulbb   r1, r7, r6               ; 022520D4 870661e1
	ldr      r2, [pc, #0x284]         ; 022520D8 84229fe5
	ldrsh    r0, [r2, r1]             ; 022520DC f10092e1
	add      r0, r0, r5               ; 022520E0 050080e0
	strh     r0, [r2, r1]             ; 022520E4 b10082e1
	ldrsh    r0, [r2, r1]             ; 022520E8 f10092e1
	cmp      r0, r4                   ; 022520EC 040050e1
	strhgt   r4, [r2, r1]             ; 022520F0 b14082c1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022520F4 f883bde8
.loc_022520F8:
	smulbb   r1, r7, r6               ; 022520F8 870661e1
	ldr      r2, [pc, #0x264]         ; 022520FC 64229fe5
	ldrsh    r0, [r2, r1]             ; 02252100 f10092e1
	add      r0, r0, r5               ; 02252104 050080e0
	strh     r0, [r2, r1]             ; 02252108 b10082e1
	ldrsh    r0, [r2, r1]             ; 0225210C f10092e1
	cmp      r0, r4                   ; 02252110 040050e1
	strhgt   r4, [r2, r1]             ; 02252114 b14082c1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252118 f883bde8
.loc_0225211C:
	smulbb   r1, r7, r6               ; 0225211C 870661e1
	ldr      r2, [pc, #0x244]         ; 02252120 44229fe5
	ldrsh    r0, [r2, r1]             ; 02252124 f10092e1
	add      r0, r0, r5               ; 02252128 050080e0
	strh     r0, [r2, r1]             ; 0225212C b10082e1
	ldrsh    r0, [r2, r1]             ; 02252130 f10092e1
	cmp      r0, r4                   ; 02252134 040050e1
	strhgt   r4, [r2, r1]             ; 02252138 b14082c1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225213C f883bde8
.loc_02252140:
	smulbb   ip, r7, r6               ; 02252140 87066ce1
	ldr      r6, [pc, #0x210]         ; 02252144 10629fe5
	ldr      r3, [pc, #0x210]         ; 02252148 10329fe5
	ldrsh    r0, [r6, ip]             ; 0225214C fc0096e1
	ldr      r2, [pc, #0x20c]         ; 02252150 0c229fe5
	ldr      r1, [pc, #0x20c]         ; 02252154 0c129fe5
	add      r0, r0, r5               ; 02252158 050080e0
	strh     r0, [r6, ip]             ; 0225215C bc0086e1
	ldrsh    r7, [r3, ip]             ; 02252160 fc7093e1
	ldr      r0, [pc, #0x200]         ; 02252164 00029fe5
	add      r7, r7, r5               ; 02252168 057087e0
	strh     r7, [r3, ip]             ; 0225216C bc7083e1
	ldrsh    r7, [r2, ip]             ; 02252170 fc7092e1
	add      r7, r7, r5               ; 02252174 057087e0
	strh     r7, [r2, ip]             ; 02252178 bc7082e1
	ldrsh    r7, [r1, ip]             ; 0225217C fc7091e1
	add      r7, r7, r5               ; 02252180 057087e0
	strh     r7, [r1, ip]             ; 02252184 bc7081e1
	ldrsh    r7, [r0, ip]             ; 02252188 fc7090e1
	add      r5, r7, r5               ; 0225218C 055087e0
	strh     r5, [r0, ip]             ; 02252190 bc5080e1
	ldrsh    r5, [r6, ip]             ; 02252194 fc5096e1
	cmp      r5, r4                   ; 02252198 040055e1
	strhgt   r4, [r6, ip]             ; 0225219C bc4086c1
	ldrsh    r5, [r3, ip]             ; 022521A0 fc5093e1
	cmp      r5, r4                   ; 022521A4 040055e1
	strhgt   r4, [r3, ip]             ; 022521A8 bc4083c1
	ldrsh    r3, [r2, ip]             ; 022521AC fc3092e1
	cmp      r3, r4                   ; 022521B0 040053e1
	strhgt   r4, [r2, ip]             ; 022521B4 bc4082c1
	ldrsh    r2, [r1, ip]             ; 022521B8 fc2091e1
	cmp      r2, r4                   ; 022521BC 040052e1
	strhgt   r4, [r1, ip]             ; 022521C0 bc4081c1
	ldrsh    r1, [r0, ip]             ; 022521C4 fc1090e1
	cmp      r1, r4                   ; 022521C8 040051e1
	strhgt   r4, [r0, ip]             ; 022521CC bc4080c1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022521D0 f883bde8
.loc_022521D4:
	smulbb   r1, r7, r6               ; 022521D4 870661e1
	ldr      r0, [pc, #0x17c]         ; 022521D8 7c019fe5
	strh     r4, [r0, r1]             ; 022521DC b14080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022521E0 f883bde8
.loc_022521E4:
	smulbb   r1, r7, r6               ; 022521E4 870661e1
	ldr      r0, [pc, #0x170]         ; 022521E8 70019fe5
	strh     r4, [r0, r1]             ; 022521EC b14080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022521F0 f883bde8
.loc_022521F4:
	smulbb   r1, r7, r6               ; 022521F4 870661e1
	ldr      r0, [pc, #0x164]         ; 022521F8 64019fe5
	strh     r4, [r0, r1]             ; 022521FC b14080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252200 f883bde8
.loc_02252204:
	smulbb   r1, r7, r6               ; 02252204 870661e1
	ldr      r0, [pc, #0x158]         ; 02252208 58019fe5
	strh     r4, [r0, r1]             ; 0225220C b14080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252210 f883bde8
.loc_02252214:
	smulbb   r1, r7, r6               ; 02252214 870661e1
	ldr      r0, [pc, #0x14c]         ; 02252218 4c019fe5
	strh     r4, [r0, r1]             ; 0225221C b14080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252220 f883bde8
.loc_02252224:
	smulbb   r2, r7, r6               ; 02252224 870662e1
	ldr      r0, [pc, #0x12c]         ; 02252228 2c019fe5
	ldr      r1, [pc, #0x12c]         ; 0225222C 2c119fe5
	strh     r4, [r0, r2]             ; 02252230 b24080e1
	strh     r4, [r1, r2]             ; 02252234 b24081e1
	ldr      r0, [pc, #0x124]         ; 02252238 24019fe5
	ldr      r1, [pc, #0x124]         ; 0225223C 24119fe5
	strh     r4, [r0, r2]             ; 02252240 b24080e1
	ldr      r0, [pc, #0x120]         ; 02252244 20019fe5
	strh     r4, [r1, r2]             ; 02252248 b24081e1
	strh     r4, [r0, r2]             ; 0225224C b24080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252250 f883bde8
.loc_02252254:
	smulbb   r1, r7, r6               ; 02252254 870661e1
	ldr      r0, [pc, #0x110]         ; 02252258 10019fe5
	strh     r4, [r0, r1]             ; 0225225C b14080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252260 f883bde8
.loc_02252264:
	smulbb   r1, r7, r6               ; 02252264 870661e1
	ldr      r0, [pc, #0x104]         ; 02252268 04019fe5
	strh     r5, [r0, r1]             ; 0225226C b15080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252270 f883bde8
.loc_02252274:
	cmp      r8, #0                   ; 02252274 000058e3
	beq      .loc_022522A4            ; 02252278 0900000a
	smulbb   r2, r7, r6               ; 0225227C 870662e1
	ldr      r0, [pc, #0xf0]          ; 02252280 f0009fe5
	ldr      r1, [pc, #0xf0]          ; 02252284 f0109fe5
	ldrsh    r0, [r0, r2]             ; 02252288 f20090e1
	smulbb   r2, r5, r0               ; 0225228C 850062e1
	smull    r0, r3, r1, r2           ; 02252290 9102c3e0
	lsr      r0, r2, #0x1f            ; 02252294 a20fa0e1
	add      r3, r0, r3, asr #5       ; 02252298 c33280e0
	lsl      r0, r3, #0x10            ; 0225229C 0308a0e1
	asr      r5, r0, #0x10            ; 022522A0 4058a0e1
.loc_022522A4:
	smulbb   r1, r7, r6               ; 022522A4 870661e1
	ldr      r2, [pc, #0xd0]          ; 022522A8 d0209fe5
	ldrsh    r0, [r2, r1]             ; 022522AC f10092e1
	add      r0, r0, r5               ; 022522B0 050080e0
	strh     r0, [r2, r1]             ; 022522B4 b10082e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022522B8 f883bde8
.loc_022522BC:
	smulbb   r1, r7, r6               ; 022522BC 870661e1
	ldr      r0, [pc, #0xbc]          ; 022522C0 bc009fe5
	strh     r5, [r0, r1]             ; 022522C4 b15080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022522C8 f883bde8
.loc_022522CC:
	smulbb   r1, r7, r6               ; 022522CC 870661e1
	ldr      r0, [pc, #0xb0]          ; 022522D0 b0009fe5
	strh     r5, [r0, r1]             ; 022522D4 b15080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022522D8 f883bde8
.loc_022522DC:
	smulbb   r1, r7, r6               ; 022522DC 870661e1
	ldr      r0, [pc, #0xa4]          ; 022522E0 a4009fe5
	strh     r5, [r0, r1]             ; 022522E4 b15080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022522E8 f883bde8
.loc_022522EC:
	smulbb   r1, r7, r6               ; 022522EC 870661e1
	ldr      r0, [pc, #0x98]          ; 022522F0 98009fe5
	strh     r5, [r0, r1]             ; 022522F4 b15080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022522F8 f883bde8
.loc_022522FC:
	smulbb   r1, r7, r6               ; 022522FC 870661e1
	ldr      r0, [pc, #0x8c]          ; 02252300 8c009fe5
	strh     r5, [r0, r1]             ; 02252304 b15080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252308 f883bde8
.loc_0225230C:
	smulbb   r1, r7, r6               ; 0225230C 870661e1
	ldr      r0, [pc, #0x80]          ; 02252310 80009fe5
	strh     r5, [r0, r1]             ; 02252314 b15080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252318 f883bde8
.loc_0225231C:
	smulbb   r1, r7, r6               ; 0225231C 870661e1
	ldr      r0, [pc, #0x74]          ; 02252320 74009fe5
	strh     r5, [r0, r1]             ; 02252324 b15080e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02252328 f883bde8
	.word    0x000003E7          ; 0225232C
	.word    0x0225FC0C          ; 02252330
	.word    0x42C80000          ; 02252334
	.word    0x0225FC3C          ; 02252338
	.word    0x0225FC10          ; 0225233C
	.word    0x0225FC40          ; 02252340
	.word    0x0225FC14          ; 02252344
	.word    0x0225FC44          ; 02252348
	.word    0x0225FC1C          ; 0225234C
	.word    0x0225FC48          ; 02252350
	.word    0x0225FC18          ; 02252354
	.word    0x0225FC4C          ; 02252358
	.word    0x0225FC50          ; 0225235C
	.word    0x0225FC52          ; 02252360
	.word    0x0225FC54          ; 02252364
	.word    0x0225FC56          ; 02252368
	.word    0x0225FC58          ; 0225236C
	.word    0x0225FC5A          ; 02252370
	.word    0x0225FC5C          ; 02252374
	.word    0x0225FC26          ; 02252378
	.word    0x51EB851F          ; 0225237C
	.word    0x0225FC5E          ; 02252380
	.word    0x0225FC60          ; 02252384
	.word    0x0225FC62          ; 02252388
	.word    0x0225FC64          ; 0225238C
	.word    0x0225FC66          ; 02252390
	.word    0x0225FC68          ; 02252394
	.word    0x0225FC6A          ; 02252398
	.word    0x0225FC6C          ; 0225239C


BattleSub_022523A0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022523A0, 0x78 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 022523A0 10402de9
	mov      r4, #0                   ; 022523A4 0040a0e3
	ldr      r3, [pc, #0x64]          ; 022523A8 64309fe5
	mov      lr, r4                   ; 022523AC 04e0a0e1
	mov      r1, #0x114               ; 022523B0 451fa0e3
.loc_022523B4:
	mla      ip, lr, r1, r3           ; 022523B4 9e312ce0
	ldrsh    r2, [ip, #0x28]          ; 022523B8 f822dce1
	cmp      r2, #0                   ; 022523BC 000052e3
	ldrge    r2, [ip, #0x34]          ; 022523C0 34209ca5
	cmpge    r2, #0                   ; 022523C4 000052a3
	ble      .loc_022523FC            ; 022523C8 0b0000da
	cmp      r0, #0x16                ; 022523CC 160050e3
	beq      .loc_022523EC            ; 022523D0 0500000a
	cmp      r0, #0x17                ; 022523D4 170050e3
	beq      .loc_022523F4            ; 022523D8 0500000a
	cmp      r0, #0x1d                ; 022523DC 1d0050e3
	ldrsheq  r2, [ip, #0xf0]          ; 022523E0 f02fdc01
	addeq    r4, r4, r2               ; 022523E4 02408400
	b        .loc_022523FC            ; 022523E8 030000ea
.loc_022523EC:
	ldrsh    r2, [ip, #0xe6]          ; 022523EC f62edce1
	b        .loc_022523F8            ; 022523F0 000000ea
.loc_022523F4:
	ldrsh    r2, [ip, #0xe8]          ; 022523F4 f82edce1
.loc_022523F8:
	add      r4, r4, r2               ; 022523F8 024084e0
.loc_022523FC:
	add      lr, lr, #1               ; 022523FC 01e08ee2
	cmp      lr, #6                   ; 02252400 06005ee3
	blt      .loc_022523B4            ; 02252404 eaffffba
	lsl      r0, r4, #0x10            ; 02252408 0408a0e1
	asr      r0, r0, #0x10            ; 0225240C 4008a0e1
	pop      {r4, pc}                 ; 02252410 1080bde8
	.word    0x0225FB7C          ; 02252414


BattleSub_02252418::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02252418, 0x90 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02252418 10402de9
	mov      r4, #0                   ; 0225241C 0040a0e3
	ldr      r3, [pc, #0x7c]          ; 02252420 7c309fe5
	mov      lr, r4                   ; 02252424 04e0a0e1
	mov      r2, #0x114               ; 02252428 452fa0e3
.loc_0225242C:
	mla      ip, lr, r2, r3           ; 0225242C 9e322ce0
	ldrsh    r1, [ip, #0x28]          ; 02252430 f812dce1
	cmp      r1, #0                   ; 02252434 000051e3
	ldrge    r1, [ip, #0x34]          ; 02252438 34109ca5
	cmpge    r1, #0                   ; 0225243C 000051a3
	ble      .loc_0225248C            ; 02252440 110000da
	cmp      r0, #0x15                ; 02252444 150050e3
	beq      .loc_02252460            ; 02252448 0400000a
	cmp      r0, #0x16                ; 0225244C 160050e3
	beq      .loc_02252470            ; 02252450 0600000a
	cmp      r0, #0x17                ; 02252454 170050e3
	beq      .loc_0225247C            ; 02252458 0700000a
	b        .loc_0225248C            ; 0225245C 0a0000ea
.loc_02252460:
	add      r1, ip, #0x100           ; 02252460 011c8ce2
	ldrsh    r1, [r1]                 ; 02252464 f010d1e1
	add      r4, r4, r1               ; 02252468 014084e0
	b        .loc_0225248C            ; 0225246C 060000ea
.loc_02252470:
	add      r1, ip, #0x100           ; 02252470 011c8ce2
	ldrsh    r1, [r1, #4]             ; 02252474 f410d1e1
	b        .loc_02252484            ; 02252478 010000ea
.loc_0225247C:
	add      r1, ip, #0x100           ; 0225247C 011c8ce2
	ldrsh    r1, [r1, #6]             ; 02252480 f610d1e1
.loc_02252484:
	cmp      r4, r1                   ; 02252484 010054e1
	addlt    r4, r4, r1               ; 02252488 014084b0
.loc_0225248C:
	add      lr, lr, #1               ; 0225248C 01e08ee2
	cmp      lr, #6                   ; 02252490 06005ee3
	blt      .loc_0225242C            ; 02252494 e4ffffba
	lsl      r0, r4, #0x10            ; 02252498 0408a0e1
	asr      r0, r0, #0x10            ; 0225249C 4008a0e1
	pop      {r4, pc}                 ; 022524A0 1080bde8
	.word    0x0225FB7C          ; 022524A4


UnitsSub_022524A8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022524A8, 0x54 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022524A8 08402de9
	cmp      r0, #0                   ; 022524AC 000050e3
	mvnlt    r0, #0                   ; 022524B0 0000e0b3
	poplt    {r3, pc}                 ; 022524B4 0880bdb8
	mov      r1, #0x114               ; 022524B8 451fa0e3
	smulbb   r1, r0, r1               ; 022524BC 800161e1
	ldr      r0, [pc, #0x2c]          ; 022524C0 2c009fe5
	ldr      r0, [r0, r1]             ; 022524C4 010090e7
	cmp      r0, #0                   ; 022524C8 000050e3
	mvneq    r0, #0                   ; 022524CC 0000e003
	popeq    {r3, pc}                 ; 022524D0 0880bd08
	ldr      r0, [pc, #0x1c]          ; 022524D4 1c009fe5
	ldrsh    r0, [r0, r1]             ; 022524D8 f10090e1
	bl       SpeciesGetInfo           ; 022524DC bd68f9eb
	cmp      r0, #0                   ; 022524E0 000050e3
	mvneq    r0, #0                   ; 022524E4 0000e003
	ldrne    r0, [r0]                 ; 022524E8 00009015
	ldrshne  r0, [r0, #0x14]          ; 022524EC f401d011
	pop      {r3, pc}                 ; 022524F0 0880bde8
	.word    0x0225FBB0          ; 022524F4
	.word    0x0225FBA4          ; 022524F8


UnitApplyNeighbourTrait::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022524FC, 0x13C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022524FC f0412de9
	mov      r4, r0                   ; 02252500 0040a0e1
	mov      r5, #0x114               ; 02252504 455fa0e3
	cmp      r1, #0                   ; 02252508 000051e3
	poplt    {r4, r5, r6, r7, r8, pc} ; 0225250C f081bdb8
	mov      r0, r1                   ; 02252510 0100a0e1
	bl       TraitGetRecord           ; 02252514 d768f9eb
	ldr      r8, [r0]                 ; 02252518 008090e5
	ldrsh    r7, [r8, #4]             ; 0225251C f470d8e1
	ldrsb    r6, [r8, #3]             ; 02252520 d360d8e1
	mov      r0, r7                   ; 02252524 0700a0e1
	bl       FloatFromS32             ; 02252528 e045f7eb
	ldrsb    r2, [r8, #2]             ; 0225252C d220d8e1
	mov      r1, r0                   ; 02252530 0010a0e1
	cmp      r2, #1                   ; 02252534 010052e3
	beq      .loc_02252550            ; 02252538 0400000a
	cmp      r2, #2                   ; 0225253C 020052e3
	beq      .loc_02252594            ; 02252540 1300000a
	cmp      r2, #3                   ; 02252544 030052e3
	beq      .loc_022525D8            ; 02252548 2200000a
	pop      {r4, r5, r6, r7, r8, pc} ; 0225254C f081bde8
.loc_02252550:
	cmp      r6, #0                   ; 02252550 000056e3
	beq      .loc_0225257C            ; 02252554 0800000a
	mov      r0, r7                   ; 02252558 0700a0e1
	bl       FloatFromS32             ; 0225255C d345f7eb
	smulbb   r2, r4, r5               ; 02252560 840562e1
	ldr      r1, [pc, #0xb0]          ; 02252564 b0109fe5
	ldr      r1, [r1, r2]             ; 02252568 021091e7
	bl       FloatMul                 ; 0225256C 5948f7eb
	ldr      r1, [pc, #0xa8]          ; 02252570 a8109fe5
	bl       FloatDiv                 ; 02252574 fc49f7eb
	mov      r1, r0                   ; 02252578 0010a0e1
.loc_0225257C:
	smulbb   r4, r4, r5               ; 0225257C 840564e1
	ldr      r5, [pc, #0x9c]          ; 02252580 9c509fe5
	ldr      r0, [r5, r4]             ; 02252584 040095e7
	bl       FloatAdd                 ; 02252588 ca48f7eb
	str      r0, [r5, r4]             ; 0225258C 040085e7
	pop      {r4, r5, r6, r7, r8, pc} ; 02252590 f081bde8
.loc_02252594:
	cmp      r6, #0                   ; 02252594 000056e3
	beq      .loc_022525C0            ; 02252598 0800000a
	mov      r0, r7                   ; 0225259C 0700a0e1
	bl       FloatFromS32             ; 022525A0 c245f7eb
	smulbb   r2, r4, r5               ; 022525A4 840562e1
	ldr      r1, [pc, #0x78]          ; 022525A8 78109fe5
	ldr      r1, [r1, r2]             ; 022525AC 021091e7
	bl       FloatMul                 ; 022525B0 4848f7eb
	ldr      r1, [pc, #0x64]          ; 022525B4 64109fe5
	bl       FloatDiv                 ; 022525B8 eb49f7eb
	mov      r1, r0                   ; 022525BC 0010a0e1
.loc_022525C0:
	smulbb   r4, r4, r5               ; 022525C0 840564e1
	ldr      r5, [pc, #0x60]          ; 022525C4 60509fe5
	ldr      r0, [r5, r4]             ; 022525C8 040095e7
	bl       FloatAdd                 ; 022525CC b948f7eb
	str      r0, [r5, r4]             ; 022525D0 040085e7
	pop      {r4, r5, r6, r7, r8, pc} ; 022525D4 f081bde8
.loc_022525D8:
	cmp      r6, #0                   ; 022525D8 000056e3
	beq      .loc_02252604            ; 022525DC 0800000a
	mov      r0, r7                   ; 022525E0 0700a0e1
	bl       FloatFromS32             ; 022525E4 b145f7eb
	smulbb   r2, r4, r5               ; 022525E8 840562e1
	ldr      r1, [pc, #0x3c]          ; 022525EC 3c109fe5
	ldr      r1, [r1, r2]             ; 022525F0 021091e7
	bl       FloatMul                 ; 022525F4 3748f7eb
	ldr      r1, [pc, #0x20]          ; 022525F8 20109fe5
	bl       FloatDiv                 ; 022525FC da49f7eb
	mov      r1, r0                   ; 02252600 0010a0e1
.loc_02252604:
	smulbb   r4, r4, r5               ; 02252604 840564e1
	ldr      r5, [pc, #0x24]          ; 02252608 24509fe5
	ldr      r0, [r5, r4]             ; 0225260C 040095e7
	bl       FloatAdd                 ; 02252610 a848f7eb
	str      r0, [r5, r4]             ; 02252614 040085e7
	pop      {r4, r5, r6, r7, r8, pc} ; 02252618 f081bde8
	.word    0x0225FC0C          ; 0225261C
	.word    0x42C80000          ; 02252620
	.word    0x0225FC30          ; 02252624
	.word    0x0225FC10          ; 02252628
	.word    0x0225FC34          ; 0225262C
	.word    0x0225FC14          ; 02252630
	.word    0x0225FC38          ; 02252634


UnitsUpdateNeighbourBonuses::
; Uses multiply instructions
; Contains a loop
; arm at 0x02252638, 0x1C8 bytes
; calls: BattleListPlayers, BattleListEnemies, UnitsSub_022524A8, UnitApplyNeighbourTrait
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02252638 38402de9
	sub      sp, sp, #8               ; 0225263C 08d04de2
	mov      r5, r0                   ; 02252640 0050a0e1
	cmp      r5, #6                   ; 02252644 060055e3
	add      r0, sp, #0               ; 02252648 00008de2
	bge      .loc_02252658            ; 0225264C 010000aa
	bl       BattleListPlayers        ; 02252650 b3f8ffeb
	b        .loc_0225265C            ; 02252654 000000ea
.loc_02252658:
	bl       BattleListEnemies        ; 02252658 cef8ffeb
.loc_0225265C:
	mov      r2, #0                   ; 0225265C 0020a0e3
	add      r1, sp, #0               ; 02252660 00108de2
.loc_02252664:
	ldrsb    r0, [r1, r2]             ; 02252664 d20091e1
	cmp      r0, r5                   ; 02252668 050050e1
	lsleq    r0, r2, #0x18            ; 0225266C 020ca001
	asreq    r4, r0, #0x18            ; 02252670 404ca001
	add      r0, r2, #1               ; 02252674 010082e2
	lsl      r0, r0, #0x10            ; 02252678 0008a0e1
	asr      r2, r0, #0x10            ; 0225267C 4028a0e1
	cmp      r2, #5                   ; 02252680 050052e3
	blt      .loc_02252664            ; 02252684 f6ffffba
	mov      r0, #0x114               ; 02252688 450fa0e3
	smulbb   r3, r5, r0               ; 0225268C 850063e1
	ldr      r0, [pc, #0x15c]         ; 02252690 5c019fe5
	mov      r2, #0                   ; 02252694 0020a0e3
	ldr      r1, [pc, #0x158]         ; 02252698 58119fe5
	str      r2, [r0, r3]             ; 0225269C 032080e7
	ldr      r0, [pc, #0x154]         ; 022526A0 54019fe5
	str      r2, [r1, r3]             ; 022526A4 032081e7
	str      r2, [r0, r3]             ; 022526A8 032080e7
	cmp      r4, #0                   ; 022526AC 000054e3
	bne      .loc_022526DC            ; 022526B0 0900001a
	ldrsb    r0, [sp, #1]             ; 022526B4 d100dde1
	cmp      r0, #0                   ; 022526B8 000050e3
	addlt    sp, sp, #8               ; 022526BC 08d08db2
	poplt    {r3, r4, r5, pc}         ; 022526C0 3880bdb8
	bl       UnitsSub_022524A8        ; 022526C4 77ffffeb
	mov      r1, r0                   ; 022526C8 0010a0e1
	mov      r0, r5                   ; 022526CC 0500a0e1
	bl       UnitApplyNeighbourTrait  ; 022526D0 89ffffeb
	add      sp, sp, #8               ; 022526D4 08d08de2
	pop      {r3, r4, r5, pc}         ; 022526D8 3880bde8
.loc_022526DC:
	cmp      r4, #1                   ; 022526DC 010054e3
	bne      .loc_02252728            ; 022526E0 1000001a
	ldrsb    r0, [sp]                 ; 022526E4 d000dde1
	cmp      r0, #0                   ; 022526E8 000050e3
	blt      .loc_02252700            ; 022526EC 030000ba
	bl       UnitsSub_022524A8        ; 022526F0 6cffffeb
	mov      r1, r0                   ; 022526F4 0010a0e1
	mov      r0, r5                   ; 022526F8 0500a0e1
	bl       UnitApplyNeighbourTrait  ; 022526FC 7effffeb
.loc_02252700:
	ldrsb    r0, [sp, #2]             ; 02252700 d200dde1
	cmp      r0, #0                   ; 02252704 000050e3
	addlt    sp, sp, #8               ; 02252708 08d08db2
	poplt    {r3, r4, r5, pc}         ; 0225270C 3880bdb8
	bl       UnitsSub_022524A8        ; 02252710 64ffffeb
	mov      r1, r0                   ; 02252714 0010a0e1
	mov      r0, r5                   ; 02252718 0500a0e1
	bl       UnitApplyNeighbourTrait  ; 0225271C 76ffffeb
	add      sp, sp, #8               ; 02252720 08d08de2
	pop      {r3, r4, r5, pc}         ; 02252724 3880bde8
.loc_02252728:
	cmp      r4, #2                   ; 02252728 020054e3
	bne      .loc_02252774            ; 0225272C 1000001a
	ldrsb    r0, [sp, #1]             ; 02252730 d100dde1
	cmp      r0, #0                   ; 02252734 000050e3
	blt      .loc_0225274C            ; 02252738 030000ba
	bl       UnitsSub_022524A8        ; 0225273C 59ffffeb
	mov      r1, r0                   ; 02252740 0010a0e1
	mov      r0, r5                   ; 02252744 0500a0e1
	bl       UnitApplyNeighbourTrait  ; 02252748 6bffffeb
.loc_0225274C:
	ldrsb    r0, [sp, #3]             ; 0225274C d300dde1
	cmp      r0, #0                   ; 02252750 000050e3
	addlt    sp, sp, #8               ; 02252754 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02252758 3880bdb8
	bl       UnitsSub_022524A8        ; 0225275C 51ffffeb
	mov      r1, r0                   ; 02252760 0010a0e1
	mov      r0, r5                   ; 02252764 0500a0e1
	bl       UnitApplyNeighbourTrait  ; 02252768 63ffffeb
	add      sp, sp, #8               ; 0225276C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02252770 3880bde8
.loc_02252774:
	cmp      r4, #3                   ; 02252774 030054e3
	bne      .loc_022527C0            ; 02252778 1000001a
	ldrsb    r0, [sp, #2]             ; 0225277C d200dde1
	cmp      r0, #0                   ; 02252780 000050e3
	blt      .loc_02252798            ; 02252784 030000ba
	bl       UnitsSub_022524A8        ; 02252788 46ffffeb
	mov      r1, r0                   ; 0225278C 0010a0e1
	mov      r0, r5                   ; 02252790 0500a0e1
	bl       UnitApplyNeighbourTrait  ; 02252794 58ffffeb
.loc_02252798:
	ldrsb    r0, [sp, #4]             ; 02252798 d400dde1
	cmp      r0, #0                   ; 0225279C 000050e3
	addlt    sp, sp, #8               ; 022527A0 08d08db2
	poplt    {r3, r4, r5, pc}         ; 022527A4 3880bdb8
	bl       UnitsSub_022524A8        ; 022527A8 3effffeb
	mov      r1, r0                   ; 022527AC 0010a0e1
	mov      r0, r5                   ; 022527B0 0500a0e1
	bl       UnitApplyNeighbourTrait  ; 022527B4 50ffffeb
	add      sp, sp, #8               ; 022527B8 08d08de2
	pop      {r3, r4, r5, pc}         ; 022527BC 3880bde8
.loc_022527C0:
	cmp      r4, #4                   ; 022527C0 040054e3
	addne    sp, sp, #8               ; 022527C4 08d08d12
	popne    {r3, r4, r5, pc}         ; 022527C8 3880bd18
	ldrsb    r0, [sp, #3]             ; 022527CC d300dde1
	cmp      r0, #0                   ; 022527D0 000050e3
	addlt    sp, sp, #8               ; 022527D4 08d08db2
	poplt    {r3, r4, r5, pc}         ; 022527D8 3880bdb8
	bl       UnitsSub_022524A8        ; 022527DC 31ffffeb
	mov      r1, r0                   ; 022527E0 0010a0e1
	mov      r0, r5                   ; 022527E4 0500a0e1
	bl       UnitApplyNeighbourTrait  ; 022527E8 43ffffeb
	add      sp, sp, #8               ; 022527EC 08d08de2
	pop      {r3, r4, r5, pc}         ; 022527F0 3880bde8
	.word    0x0225FC30          ; 022527F4
	.word    0x0225FC34          ; 022527F8
	.word    0x0225FC38          ; 022527FC


BattleScanGain::
; General logic (not yet identified)
; arm at 0x02252800, 0x114 bytes
; calls: BattleFlagsGet, BattleRandom, BattleSub_022523A0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02252800 38402de9
	mov      r5, r0                   ; 02252804 0050a0e1
	bl       BattleFlagsGet           ; 02252808 e7a8ffeb
	tst      r0, #0x20                ; 0225280C 200010e3
	mvnne    r0, #1                   ; 02252810 0100e013
	popne    {r3, r4, r5, pc}         ; 02252814 3880bd18
	mov      r0, r5                   ; 02252818 0500a0e1
	bl       SpeciesGetInfo           ; 0225281C ed67f9eb
	mov      r4, r0                   ; 02252820 0040a0e1
	mov      r0, r5                   ; 02252824 0500a0e1
	bl       DexGetScanRate           ; 02252828 b66ff9eb
	ldr      r1, [r4]                 ; 0225282C 001094e5
	lsl      r0, r0, #0x10            ; 02252830 0008a0e1
	ldrsb    r1, [r1, #2]             ; 02252834 d210d1e1
	asr      r0, r0, #0x10            ; 02252838 4008a0e1
	cmp      r1, #6                   ; 0225283C 060051e3
	addls    pc, pc, r1, lsl #2       ; 02252840 01f18f90
	b        .loc_022528CC            ; 02252844 200000ea
.loc_02252848:
	b        .loc_022528CC            ; 02252848 1f0000ea
.loc_0225284C:
	b        .loc_02252864            ; 0225284C 040000ea
.loc_02252850:
	b        .loc_02252878            ; 02252850 080000ea
.loc_02252854:
	b        .loc_0225287C            ; 02252854 080000ea
.loc_02252858:
	b        .loc_02252894            ; 02252858 0d0000ea
.loc_0225285C:
	b        .loc_022528A0            ; 0225285C 0f0000ea
.loc_02252860:
	b        .loc_022528B8            ; 02252860 140000ea
.loc_02252864:
	cmp      r0, #0x64                ; 02252864 640050e3
	movlt    r5, #0x14                ; 02252868 1450a0b3
	movlt    r4, #5                   ; 0225286C 0540a0b3
	movge    r5, #2                   ; 02252870 0250a0a3
	b        .loc_0225288C            ; 02252874 040000ea
.loc_02252878:
	b        .loc_0225287C            ; 02252878 ffffffea
.loc_0225287C:
	cmp      r0, #0x64                ; 0225287C 640050e3
	movlt    r5, #0xf                 ; 02252880 0f50a0b3
	movlt    r4, #5                   ; 02252884 0540a0b3
	movge    r5, #1                   ; 02252888 0150a0a3
.loc_0225288C:
	movge    r4, r5                   ; 0225288C 0540a0a1
	b        .loc_022528D4            ; 02252890 0f0000ea
.loc_02252894:
	cmp      r0, #0x64                ; 02252894 640050e3
	movlt    r5, #5                   ; 02252898 0550a0b3
	b        .loc_022528A8            ; 0225289C 010000ea
.loc_022528A0:
	cmp      r0, #0x64                ; 022528A0 640050e3
	movlt    r5, #4                   ; 022528A4 0450a0b3
.loc_022528A8:
	movlt    r4, r5                   ; 022528A8 0540a0b1
	movge    r5, #1                   ; 022528AC 0150a0a3
	movge    r4, #0                   ; 022528B0 0040a0a3
	b        .loc_022528D4            ; 022528B4 060000ea
.loc_022528B8:
	cmp      r0, #0x64                ; 022528B8 640050e3
	movlt    r5, #0x14                ; 022528BC 1450a0b3
	mov      r4, #0                   ; 022528C0 0040a0e3
	movge    r5, #1                   ; 022528C4 0150a0a3
	b        .loc_022528D4            ; 022528C8 010000ea
.loc_022528CC:
	mvn      r0, #0                   ; 022528CC 0000e0e3
	pop      {r3, r4, r5, pc}         ; 022528D0 3880bde8
.loc_022528D4:
	cmp      r4, #0                   ; 022528D4 000054e3
	beq      .loc_022528F4            ; 022528D8 0500000a
	bl       BattleRandom             ; 022528DC c9f4ffeb
	add      r1, r4, #1               ; 022528E0 011084e2
	bl       MathSdivSoft             ; 022528E4 9f45f7eb
	add      r0, r5, r1               ; 022528E8 010085e0
	lsl      r0, r0, #0x10            ; 022528EC 0008a0e1
	asr      r5, r0, #0x10            ; 022528F0 4058a0e1
.loc_022528F4:
	mov      r0, #0x1d                ; 022528F4 1d00a0e3
	bl       BattleSub_022523A0       ; 022528F8 a8feffeb
	cmp      r0, #0                   ; 022528FC 000050e3
	addne    r0, r5, r0               ; 02252900 00008510
	lslne    r0, r0, #0x10            ; 02252904 0008a011
	asrne    r5, r0, #0x10            ; 02252908 4058a011
	mov      r0, r5                   ; 0225290C 0500a0e1
	pop      {r3, r4, r5, pc}         ; 02252910 3880bde8


BattleRollEscape::
; Uses multiply instructions
; arm at 0x02252914, 0x68 bytes
; calls: TurnGetCurrentUnit, BattleSub_02252418, BattleRandom
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02252914 10402de9
	bl       TurnGetCurrentUnit       ; 02252918 05bfffeb
	mov      r1, #0x114               ; 0225291C 451fa0e3
	smulbb   r2, r0, r1               ; 02252920 800162e1
	ldr      r1, [pc, #0x48]          ; 02252924 48109fe5
	mov      r0, #0x15                ; 02252928 1500a0e3
	ldrsh    r1, [r1, r2]             ; 0225292C f21091e1
	add      r4, r1, #0x42            ; 02252930 424081e2
	bl       BattleSub_02252418       ; 02252934 b7feffeb
	add      r4, r4, r0               ; 02252938 004084e0
	bl       BattleRandom             ; 0225293C b1f4ffeb
	ldr      r3, [pc, #0x30]          ; 02252940 30309fe5
	lsr      r1, r0, #0x1f            ; 02252944 a01fa0e1
	smull    r2, ip, r3, r0           ; 02252948 9320cce0
	add      ip, r1, ip, asr #5       ; 0225294C ccc281e0
	mov      r3, #0x64                ; 02252950 6430a0e3
	smull    r1, r2, r3, ip           ; 02252954 931cc2e0
	sub      ip, r0, r1               ; 02252958 01c040e0
	mov      r0, #1                   ; 0225295C 0100a0e3
	cmp      ip, r4                   ; 02252960 04005ce1
	movge    r0, #0                   ; 02252964 0000a0a3
	lsl      r0, r0, #0x10            ; 02252968 0008a0e1
	asr      r0, r0, #0x10            ; 0225296C 4008a0e1
	pop      {r4, pc}                 ; 02252970 1080bde8
	.word    0x0225FC60          ; 02252974
	.word    0x51EB851F          ; 02252978


UnitsStartRound::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225297C, 0x80 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225297C 10402de9
	mov      r4, #0                   ; 02252980 0040a0e3
	ldr      ip, [pc, #0x6c]          ; 02252984 6cc09fe5
	mov      r3, r4                   ; 02252988 0430a0e1
	mvn      r2, #0                   ; 0225298C 0020e0e3
	mov      r1, #0x114               ; 02252990 451fa0e3
.loc_02252994:
	mla      lr, r4, r1, ip           ; 02252994 94c12ee0
	ldrsh    r0, [lr, #0x28]          ; 02252998 f802dee1
	cmp      r0, #0                   ; 0225299C 000050e3
	ldrbge   r0, [lr, #0x74]          ; 022529A0 7400dea5
	cmpge    r0, #3                   ; 022529A4 030050a3
	bne      .loc_022529E0            ; 022529A8 0c00001a
	strb     r3, [lr, #0x75]          ; 022529AC 7530cee5
	strb     r2, [lr, #0x77]          ; 022529B0 7720cee5
	strb     r3, [lr, #0x79]          ; 022529B4 7930cee5
	strb     r3, [lr, #0x78]          ; 022529B8 7830cee5
	ldr      r0, [lr, #0x90]          ; 022529BC 90009ee5
	str      r0, [lr, #0x84]          ; 022529C0 84008ee5
	ldr      r0, [lr, #0x94]          ; 022529C4 94009ee5
	str      r0, [lr, #0x88]          ; 022529C8 88008ee5
	ldr      r0, [lr, #0x98]          ; 022529CC 98009ee5
	str      r0, [lr, #0x8c]          ; 022529D0 8c008ee5
	strh     r3, [lr, #0xa4]          ; 022529D4 b43acee1
	strh     r3, [lr, #0xa6]          ; 022529D8 b63acee1
	strh     r3, [lr, #0xa8]          ; 022529DC b83acee1
.loc_022529E0:
	add      r0, r4, #1               ; 022529E0 010084e2
	lsl      r0, r0, #0x10            ; 022529E4 0008a0e1
	asr      r4, r0, #0x10            ; 022529E8 4048a0e1
	cmp      r4, #0xb                 ; 022529EC 0b0054e3
	blt      .loc_02252994            ; 022529F0 e7ffffba
	pop      {r4, pc}                 ; 022529F4 1080bde8
	.word    0x0225FB7C          ; 022529F8


UnitAddEquipment::
; Leaf function (calls nothing)
; arm at 0x022529FC, 0x378 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022529FC f84f2de9
	mov      r5, r0                   ; 02252A00 0050a0e1
	mov      r6, r1                   ; 02252A04 0160a0e1
	mov      r4, #0x1e                ; 02252A08 1e40a0e3
	mov      fp, r2                   ; 02252A0C 02b0a0e1
	mov      r2, r4                   ; 02252A10 0420a0e1
	add      r0, r5, #0xf4            ; 02252A14 f40085e2
	mov      r1, #0                   ; 02252A18 0010a0e3
	bl       MiCpuFill8               ; 02252A1C 59d5f6eb
	sub      r0, r4, #0x1f            ; 02252A20 1f0044e2
	cmp      r6, r0                   ; 02252A24 000056e1
	beq      .loc_02252BB0            ; 02252A28 6000000a
	mov      r0, r6                   ; 02252A2C 0600a0e1
	bl       ItemGetRecord            ; 02252A30 ab67f9eb
	mov      r4, r0                   ; 02252A34 0040a0e1
	ldrsh    r0, [r5, #0xf4]          ; 02252A38 f40fd5e1
	bl       FloatFromS32             ; 02252A3C 9b44f7eb
	ldr      r1, [r4, #0xc]           ; 02252A40 0c1094e5
	mov      r6, r0                   ; 02252A44 0060a0e1
	ldrh     r0, [r1, #4]             ; 02252A48 b400d1e1
	bl       FloatFromU32             ; 02252A4C a944f7eb
	mov      r1, r0                   ; 02252A50 0010a0e1
	mov      r0, r6                   ; 02252A54 0600a0e1
	bl       FloatAdd                 ; 02252A58 9647f7eb
	bl       FloatToS32               ; 02252A5C 3d46f7eb
	strh     r0, [r5, #0xf4]          ; 02252A60 b40fc5e1
	ldrsh    r0, [r5, #0xf6]          ; 02252A64 f60fd5e1
	bl       FloatFromS32             ; 02252A68 9044f7eb
	mov      r6, r0                   ; 02252A6C 0060a0e1
	ldr      r0, [r4, #0xc]           ; 02252A70 0c0094e5
	ldrh     r0, [r0, #6]             ; 02252A74 b600d0e1
	bl       FloatFromU32             ; 02252A78 9e44f7eb
	mov      r1, r0                   ; 02252A7C 0010a0e1
	mov      r0, r6                   ; 02252A80 0600a0e1
	bl       FloatAdd                 ; 02252A84 8b47f7eb
	bl       FloatToS32               ; 02252A88 3246f7eb
	strh     r0, [r5, #0xf6]          ; 02252A8C b60fc5e1
	ldrsh    r0, [r5, #0xf8]          ; 02252A90 f80fd5e1
	bl       FloatFromS32             ; 02252A94 8544f7eb
	mov      r6, r0                   ; 02252A98 0060a0e1
	ldr      r0, [r4, #0xc]           ; 02252A9C 0c0094e5
	ldrh     r0, [r0, #8]             ; 02252AA0 b800d0e1
	bl       FloatFromU32             ; 02252AA4 9344f7eb
	mov      r1, r0                   ; 02252AA8 0010a0e1
	mov      r0, r6                   ; 02252AAC 0600a0e1
	bl       FloatAdd                 ; 02252AB0 8047f7eb
	bl       FloatToS32               ; 02252AB4 2746f7eb
	strh     r0, [r5, #0xf8]          ; 02252AB8 b80fc5e1
	ldrsh    r6, [r5, #0xfa]          ; 02252ABC fa6fd5e1
	ldr      r0, [r4, #0xc]           ; 02252AC0 0c0094e5
	ldrsh    r3, [r5, #0xfc]          ; 02252AC4 fc3fd5e1
	ldrsh    r1, [r0, #0xa]           ; 02252AC8 fa10d0e1
	ldrsh    r2, [r5, #0xfe]          ; 02252ACC fe2fd5e1
	add      r0, r5, #0x100           ; 02252AD0 010c85e2
	add      r1, r6, r1               ; 02252AD4 011086e0
	strh     r1, [r5, #0xfa]          ; 02252AD8 ba1fc5e1
	ldr      r1, [r4, #0xc]           ; 02252ADC 0c1094e5
	ldrsh    sl, [r0]                 ; 02252AE0 f0a0d0e1
	ldrsh    r1, [r1, #0xc]           ; 02252AE4 fc10d1e1
	ldrsh    r8, [r0, #2]             ; 02252AE8 f280d0e1
	ldrsh    r7, [r0, #4]             ; 02252AEC f470d0e1
	add      r1, r3, r1               ; 02252AF0 011083e0
	strh     r1, [r5, #0xfc]          ; 02252AF4 bc1fc5e1
	ldr      r1, [r4, #0xc]           ; 02252AF8 0c1094e5
	ldrsh    r6, [r0, #6]             ; 02252AFC f660d0e1
	ldrsh    r1, [r1, #0xe]           ; 02252B00 fe10d1e1
	ldrsh    lr, [r0, #8]             ; 02252B04 f8e0d0e1
	ldrsh    ip, [r0, #0xa]           ; 02252B08 fac0d0e1
	add      r1, r2, r1               ; 02252B0C 011082e0
	strh     r1, [r5, #0xfe]          ; 02252B10 be1fc5e1
	ldr      r1, [r4, #0xc]           ; 02252B14 0c1094e5
	ldrsh    r3, [r0, #0xc]           ; 02252B18 fc30d0e1
	ldrsh    sb, [r1, #0x10]          ; 02252B1C f091d1e1
	ldrsh    r2, [r0, #0xe]           ; 02252B20 fe20d0e1
	ldrsh    r1, [r0, #0x10]          ; 02252B24 f011d0e1
	add      sb, sl, sb               ; 02252B28 09908ae0
	strh     sb, [r0]                 ; 02252B2C b090c0e1
	ldr      sb, [r4, #0xc]           ; 02252B30 0c9094e5
	ldrsh    sb, [sb, #0x12]          ; 02252B34 f291d9e1
	add      r8, r8, sb               ; 02252B38 098088e0
	strh     r8, [r0, #2]             ; 02252B3C b280c0e1
	ldr      r8, [r4, #0xc]           ; 02252B40 0c8094e5
	ldrsh    r8, [r8, #0x14]          ; 02252B44 f481d8e1
	add      r7, r7, r8               ; 02252B48 087087e0
	strh     r7, [r0, #4]             ; 02252B4C b470c0e1
	ldr      r7, [r4, #0xc]           ; 02252B50 0c7094e5
	ldrsh    r7, [r7, #0x16]          ; 02252B54 f671d7e1
	add      r6, r6, r7               ; 02252B58 076086e0
	strh     r6, [r0, #6]             ; 02252B5C b660c0e1
	ldr      r6, [r4, #0xc]           ; 02252B60 0c6094e5
	ldrsh    r6, [r6, #0x18]          ; 02252B64 f861d6e1
	add      r6, lr, r6               ; 02252B68 06608ee0
	strh     r6, [r0, #8]             ; 02252B6C b860c0e1
	ldr      r6, [r4, #0xc]           ; 02252B70 0c6094e5
	ldrsh    r6, [r6, #0x1a]          ; 02252B74 fa61d6e1
	add      r6, ip, r6               ; 02252B78 06608ce0
	strh     r6, [r0, #0xa]           ; 02252B7C ba60c0e1
	ldr      r6, [r4, #0xc]           ; 02252B80 0c6094e5
	ldrsh    r6, [r6, #0x1c]          ; 02252B84 fc61d6e1
	add      r3, r3, r6               ; 02252B88 063083e0
	strh     r3, [r0, #0xc]           ; 02252B8C bc30c0e1
	ldr      r3, [r4, #0xc]           ; 02252B90 0c3094e5
	ldrsh    r3, [r3, #0x1e]          ; 02252B94 fe31d3e1
	add      r2, r2, r3               ; 02252B98 032082e0
	strh     r2, [r0, #0xe]           ; 02252B9C be20c0e1
	ldr      r2, [r4, #0xc]           ; 02252BA0 0c2094e5
	ldrsh    r2, [r2, #0x20]          ; 02252BA4 f022d2e1
	add      r1, r1, r2               ; 02252BA8 021081e0
	strh     r1, [r0, #0x10]          ; 02252BAC b011c0e1
.loc_02252BB0:
	cmn      fp, #1                   ; 02252BB0 01007be3
	beq      .loc_02252D3C            ; 02252BB4 6000000a
	mov      r0, fp                   ; 02252BB8 0b00a0e1
	bl       ItemGetRecord            ; 02252BBC 4867f9eb
	mov      r4, r0                   ; 02252BC0 0040a0e1
	ldrsh    r0, [r5, #0xf4]          ; 02252BC4 f40fd5e1
	bl       FloatFromS32             ; 02252BC8 3844f7eb
	ldr      r1, [r4, #0xc]           ; 02252BCC 0c1094e5
	mov      r6, r0                   ; 02252BD0 0060a0e1
	ldrh     r0, [r1, #4]             ; 02252BD4 b400d1e1
	bl       FloatFromU32             ; 02252BD8 4644f7eb
	mov      r1, r0                   ; 02252BDC 0010a0e1
	mov      r0, r6                   ; 02252BE0 0600a0e1
	bl       FloatAdd                 ; 02252BE4 3347f7eb
	bl       FloatToS32               ; 02252BE8 da45f7eb
	strh     r0, [r5, #0xf4]          ; 02252BEC b40fc5e1
	ldrsh    r0, [r5, #0xf6]          ; 02252BF0 f60fd5e1
	bl       FloatFromS32             ; 02252BF4 2d44f7eb
	ldr      r1, [r4, #0xc]           ; 02252BF8 0c1094e5
	mov      r6, r0                   ; 02252BFC 0060a0e1
	ldrh     r0, [r1, #6]             ; 02252C00 b600d1e1
	bl       FloatFromU32             ; 02252C04 3b44f7eb
	mov      r1, r0                   ; 02252C08 0010a0e1
	mov      r0, r6                   ; 02252C0C 0600a0e1
	bl       FloatAdd                 ; 02252C10 2847f7eb
	bl       FloatToS32               ; 02252C14 cf45f7eb
	strh     r0, [r5, #0xf6]          ; 02252C18 b60fc5e1
	ldrsh    r0, [r5, #0xf8]          ; 02252C1C f80fd5e1
	bl       FloatFromS32             ; 02252C20 2244f7eb
	mov      r6, r0                   ; 02252C24 0060a0e1
	ldr      r0, [r4, #0xc]           ; 02252C28 0c0094e5
	ldrh     r0, [r0, #8]             ; 02252C2C b800d0e1
	bl       FloatFromU32             ; 02252C30 3044f7eb
	mov      r1, r0                   ; 02252C34 0010a0e1
	mov      r0, r6                   ; 02252C38 0600a0e1
	bl       FloatAdd                 ; 02252C3C 1d47f7eb
	bl       FloatToS32               ; 02252C40 c445f7eb
	strh     r0, [r5, #0xf8]          ; 02252C44 b80fc5e1
	ldrsh    r6, [r5, #0xfa]          ; 02252C48 fa6fd5e1
	ldr      r0, [r4, #0xc]           ; 02252C4C 0c0094e5
	ldrsh    r3, [r5, #0xfc]          ; 02252C50 fc3fd5e1
	ldrsh    r1, [r0, #0xa]           ; 02252C54 fa10d0e1
	ldrsh    r2, [r5, #0xfe]          ; 02252C58 fe2fd5e1
	add      r0, r5, #0x100           ; 02252C5C 010c85e2
	add      r1, r6, r1               ; 02252C60 011086e0
	strh     r1, [r5, #0xfa]          ; 02252C64 ba1fc5e1
	ldr      r1, [r4, #0xc]           ; 02252C68 0c1094e5
	ldrsh    ip, [r0]                 ; 02252C6C f0c0d0e1
	ldrsh    r1, [r1, #0xc]           ; 02252C70 fc10d1e1
	ldrsh    fp, [r0, #2]             ; 02252C74 f2b0d0e1
	ldrsh    sl, [r0, #4]             ; 02252C78 f4a0d0e1
	add      r1, r3, r1               ; 02252C7C 011083e0
	strh     r1, [r5, #0xfc]          ; 02252C80 bc1fc5e1
	ldr      r1, [r4, #0xc]           ; 02252C84 0c1094e5
	ldrsh    sb, [r0, #6]             ; 02252C88 f690d0e1
	ldrsh    r1, [r1, #0xe]           ; 02252C8C fe10d1e1
	ldrsh    r8, [r0, #8]             ; 02252C90 f880d0e1
	ldrsh    r7, [r0, #0xa]           ; 02252C94 fa70d0e1
	add      r1, r2, r1               ; 02252C98 011082e0
	strh     r1, [r5, #0xfe]          ; 02252C9C be1fc5e1
	ldr      r1, [r4, #0xc]           ; 02252CA0 0c1094e5
	ldrsh    r6, [r0, #0xc]           ; 02252CA4 fc60d0e1
	ldrsh    r1, [r1, #0x10]          ; 02252CA8 f011d1e1
	ldrsh    r3, [r0, #0xe]           ; 02252CAC fe30d0e1
	ldrsh    r2, [r0, #0x10]          ; 02252CB0 f021d0e1
	add      r1, ip, r1               ; 02252CB4 01108ce0
	strh     r1, [r0]                 ; 02252CB8 b010c0e1
	ldr      r1, [r4, #0xc]           ; 02252CBC 0c1094e5
	ldrsh    r1, [r1, #0x12]          ; 02252CC0 f211d1e1
	add      r1, fp, r1               ; 02252CC4 01108be0
	strh     r1, [r0, #2]             ; 02252CC8 b210c0e1
	ldr      r1, [r4, #0xc]           ; 02252CCC 0c1094e5
	ldrsh    r1, [r1, #0x14]          ; 02252CD0 f411d1e1
	add      r1, sl, r1               ; 02252CD4 01108ae0
	strh     r1, [r0, #4]             ; 02252CD8 b410c0e1
	ldr      r1, [r4, #0xc]           ; 02252CDC 0c1094e5
	ldrsh    r1, [r1, #0x16]          ; 02252CE0 f611d1e1
	add      r1, sb, r1               ; 02252CE4 011089e0
	strh     r1, [r0, #6]             ; 02252CE8 b610c0e1
	ldr      r1, [r4, #0xc]           ; 02252CEC 0c1094e5
	ldrsh    r1, [r1, #0x18]          ; 02252CF0 f811d1e1
	add      r1, r8, r1               ; 02252CF4 011088e0
	strh     r1, [r0, #8]             ; 02252CF8 b810c0e1
	ldr      r1, [r4, #0xc]           ; 02252CFC 0c1094e5
	ldrsh    r1, [r1, #0x1a]          ; 02252D00 fa11d1e1
	add      r1, r7, r1               ; 02252D04 011087e0
	strh     r1, [r0, #0xa]           ; 02252D08 ba10c0e1
	ldr      r1, [r4, #0xc]           ; 02252D0C 0c1094e5
	ldrsh    r1, [r1, #0x1c]          ; 02252D10 fc11d1e1
	add      r1, r6, r1               ; 02252D14 011086e0
	strh     r1, [r0, #0xc]           ; 02252D18 bc10c0e1
	ldr      r1, [r4, #0xc]           ; 02252D1C 0c1094e5
	ldrsh    r1, [r1, #0x1e]          ; 02252D20 fe11d1e1
	add      r1, r3, r1               ; 02252D24 011083e0
	strh     r1, [r0, #0xe]           ; 02252D28 be10c0e1
	ldr      r1, [r4, #0xc]           ; 02252D2C 0c1094e5
	ldrsh    r1, [r1, #0x20]          ; 02252D30 f012d1e1
	add      r1, r2, r1               ; 02252D34 011082e0
	strh     r1, [r0, #0x10]          ; 02252D38 b011c0e1
.loc_02252D3C:
	ldrsh    r1, [r5, #0xf4]          ; 02252D3C f41fd5e1
	ldr      r0, [pc, #0x28]          ; 02252D40 28009fe5
	cmp      r1, r0                   ; 02252D44 000051e1
	strhgt   r0, [r5, #0xf4]          ; 02252D48 b40fc5c1
	ldrsh    r1, [r5, #0xf6]          ; 02252D4C f61fd5e1
	ldr      r0, [pc, #0x18]          ; 02252D50 18009fe5
	cmp      r1, r0                   ; 02252D54 000051e1
	strhgt   r0, [r5, #0xf6]          ; 02252D58 b60fc5c1
	ldrsh    r1, [r5, #0xf8]          ; 02252D5C f81fd5e1
	ldr      r0, [pc, #8]             ; 02252D60 08009fe5
	cmp      r1, r0                   ; 02252D64 000051e1
	strhgt   r0, [r5, #0xf8]          ; 02252D68 b80fc5c1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252D6C f88fbde8
	.word    0x000003E7          ; 02252D70


BattleSetupPlayers::
; Uses multiply instructions
; Contains a loop
; arm at 0x02252D74, 0x328 bytes
; calls: UnitAddEquipment
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02252D74 f0472de9
	ldr      r5, [pc, #0x300]         ; 02252D78 00539fe5
	mov      r7, #0                   ; 02252D7C 0070a0e3
	ldr      r2, [pc, #0x2fc]         ; 02252D80 fc229fe5
	mov      r0, r5                   ; 02252D84 0500a0e1
	mov      r1, r7                   ; 02252D88 0710a0e1
	bl       MiCpuFill8               ; 02252D8C 7dd4f6eb
	mvn      r0, #0                   ; 02252D90 0000e0e3
	mov      r2, r7                   ; 02252D94 0720a0e1
	add      r3, r0, #0x10000         ; 02252D98 013880e2
	mov      r1, #0x114               ; 02252D9C 451fa0e3
.loc_02252DA0:
	smlabb   r4, r2, r1, r5           ; 02252DA0 825104e1
	strh     r0, [r4, #0x28]          ; 02252DA4 b802c4e1
	strh     r3, [r4, #0x2a]          ; 02252DA8 ba32c4e1
	strh     r3, [r4, #0x2c]          ; 02252DAC bc32c4e1
	strh     r3, [r4, #0x2e]          ; 02252DB0 be32c4e1
	add      r2, r2, #1               ; 02252DB4 012082e2
	strh     r3, [r4, #0x30]          ; 02252DB8 b033c4e1
	lsl      r2, r2, #0x10            ; 02252DBC 0228a0e1
	strh     r0, [r4, #0x60]          ; 02252DC0 b006c4e1
	asr      r2, r2, #0x10            ; 02252DC4 4228a0e1
	strb     r0, [r4, #0x6e]          ; 02252DC8 6e00c4e5
	cmp      r2, #6                   ; 02252DCC 060052e3
	blt      .loc_02252DA0            ; 02252DD0 f2ffffba
	bl       PartyNext                ; 02252DD4 6c6df9eb
	mov      sl, r0                   ; 02252DD8 00a0a0e1
	cmn      sl, #1                   ; 02252DDC 01007ae3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02252DE0 f087bd08
.loc_02252DE4:
	mov      r0, sl                   ; 02252DE4 0a00a0e1
	bl       PartyGetUid              ; 02252DE8 5f6df9eb
	mov      r8, r0                   ; 02252DEC 0080a0e1
	mov      sb, r1                   ; 02252DF0 0190a0e1
	bl       SaveDigimonFindSlot      ; 02252DF4 016cf9eb
	bl       SaveDigimonGet           ; 02252DF8 196cf9eb
	ldr      r2, [pc, #0x27c]         ; 02252DFC 7c229fe5
	mov      r1, #0x114               ; 02252E00 451fa0e3
	mla      r5, r7, r1, r2           ; 02252E04 972125e0
	cmp      sl, #5                   ; 02252E08 05005ae3
	mov      r4, r0                   ; 02252E0C 0040a0e1
	strblt   sl, [r5, #0x6e]          ; 02252E10 6ea0c5b5
	addge    r0, sl, #0xb             ; 02252E14 0b008aa2
	strbge   r0, [r5, #0x6e]          ; 02252E18 6e00c5a5
	ldrsh    r0, [r4, #0xc]           ; 02252E1C fc00d4e1
	bl       SpeciesGetInfo           ; 02252E20 6c66f9eb
	mov      r6, r0                   ; 02252E24 0060a0e1
	add      r0, r5, #0xc             ; 02252E28 0c0085e2
	add      r1, r4, #0xe             ; 02252E2C 0e1084e2
	bl       Strcpy                   ; 02252E30 811ff7eb
	stm      r5, {r8, sb}             ; 02252E34 000385e8
	ldr      r1, [r4, #0x40]          ; 02252E38 401094e5
	mov      r0, #0                   ; 02252E3C 0000a0e3
	str      r1, [r5, #0x20]          ; 02252E40 201085e5
	ldrsh    r2, [r4, #0xc]           ; 02252E44 fc20d4e1
	mov      r1, #1                   ; 02252E48 0110a0e3
	mvn      sb, #0                   ; 02252E4C 0090e0e3
	strh     r2, [r5, #0x28]          ; 02252E50 b822c5e1
	ldr      r2, [r6, #4]             ; 02252E54 042096e5
	ldrsh    r2, [r2, #4]             ; 02252E58 f420d2e1
	strh     r2, [r5, #0x2a]          ; 02252E5C ba22c5e1
	ldr      r2, [r6, #4]             ; 02252E60 042096e5
	ldrsh    r2, [r2, #6]             ; 02252E64 f620d2e1
	strh     r2, [r5, #0x2c]          ; 02252E68 bc22c5e1
	ldr      r2, [r6, #4]             ; 02252E6C 042096e5
	ldrsh    r2, [r2]                 ; 02252E70 f020d2e1
	strh     r2, [r5, #0x2e]          ; 02252E74 be22c5e1
	ldr      r2, [r6, #4]             ; 02252E78 042096e5
	ldrsh    r2, [r2, #8]             ; 02252E7C f820d2e1
	strh     r2, [r5, #0x30]          ; 02252E80 b023c5e1
	ldrsb    r2, [r4, #0x3a]          ; 02252E84 da23d4e1
	strh     r2, [r5, #0x32]          ; 02252E88 b223c5e1
	strb     r0, [r5, #0x7b]          ; 02252E8C 7b00c5e5
	strb     r1, [r5, #0x6f]          ; 02252E90 6f10c5e5
	ldrsh    r1, [r4, #0x28]          ; 02252E94 f812d4e1
	str      r1, [r5, #0x34]          ; 02252E98 341085e5
	ldrsh    r1, [r4, #0x2a]          ; 02252E9C fa12d4e1
	str      r1, [r5, #0x38]          ; 02252EA0 381085e5
	ldrsh    r1, [r4, #0x2c]          ; 02252EA4 fc12d4e1
	strh     r1, [r5, #0x3c]          ; 02252EA8 bc13c5e1
	ldrsh    r1, [r4, #0x2e]          ; 02252EAC fe12d4e1
	strh     r1, [r5, #0x3e]          ; 02252EB0 be13c5e1
	ldrsb    r1, [r4, #0x3c]          ; 02252EB4 dc13d4e1
	strb     r1, [r5, #0x70]          ; 02252EB8 7010c5e5
.loc_02252EBC:
	add      r1, r4, r0, lsl #1       ; 02252EBC 801084e0
	ldrsh    r2, [r1, #0x46]          ; 02252EC0 f624d1e1
	add      r3, r5, r0, lsl #1       ; 02252EC4 803085e0
	add      r1, r0, #1               ; 02252EC8 011080e2
	strh     r2, [r3, #0x40]          ; 02252ECC b024c3e1
	strh     sb, [r3, #0x48]          ; 02252ED0 b894c3e1
	strh     sb, [r3, #0x50]          ; 02252ED4 b095c3e1
	strh     sb, [r3, #0x58]          ; 02252ED8 b895c3e1
	ldr      r2, [r6]                 ; 02252EDC 002096e5
	lsl      r1, r1, #0x10            ; 02252EE0 0118a0e1
	add      r0, r2, r0, lsl #1       ; 02252EE4 800082e0
	ldrsh    r2, [r0, #0x16]          ; 02252EE8 f621d0e1
	asr      r0, r1, #0x10            ; 02252EEC 4108a0e1
	cmp      r0, #4                   ; 02252EF0 040050e3
	strh     r2, [r3, #0x62]          ; 02252EF4 b226c3e1
	blt      .loc_02252EBC            ; 02252EF8 efffffba
	ldr      r0, [r6]                 ; 02252EFC 000096e5
	ldrsh    r0, [r0, #0x14]          ; 02252F00 f401d0e1
	strh     r0, [r5, #0x6a]          ; 02252F04 ba06c5e1
	ldrsh    r0, [r4, #0x36]          ; 02252F08 f603d4e1
	strh     r0, [r5, #0x6c]          ; 02252F0C bc06c5e1
	ldrsh    r0, [r4, #0x30]          ; 02252F10 f003d4e1
	bl       FloatFromS32             ; 02252F14 6543f7eb
	str      r0, [r5, #0x90]          ; 02252F18 900085e5
	ldrsh    r0, [r4, #0x32]          ; 02252F1C f203d4e1
	bl       FloatFromS32             ; 02252F20 6243f7eb
	str      r0, [r5, #0x94]          ; 02252F24 940085e5
	ldrsh    r0, [r4, #0x34]          ; 02252F28 f403d4e1
	bl       FloatFromS32             ; 02252F2C 5f43f7eb
	str      r0, [r5, #0x98]          ; 02252F30 980085e5
	ldr      r0, [r6]                 ; 02252F34 000096e5
	ldrsb    r0, [r0, #0x10]          ; 02252F38 d001d0e1
	bl       FloatFromS32             ; 02252F3C 5b43f7eb
	str      r0, [r5, #0x9c]          ; 02252F40 9c0085e5
	mov      r8, #0                   ; 02252F44 0080a0e3
	str      r8, [r5, #0xa0]          ; 02252F48 a08085e5
	strh     r8, [r5, #0xaa]          ; 02252F4C ba8ac5e1
	strh     r8, [r5, #0xac]          ; 02252F50 bc8ac5e1
	ldr      r1, [r6]                 ; 02252F54 001096e5
	mov      r0, r5                   ; 02252F58 0500a0e1
	ldr      r1, [r1, #0x2c]          ; 02252F5C 2c1091e5
	ldrsb    r1, [r1, #2]             ; 02252F60 d210d1e1
	strb     r1, [r5, #0xae]          ; 02252F64 ae10c5e5
	ldr      r1, [r6]                 ; 02252F68 001096e5
	ldr      r1, [r1, #0x2c]          ; 02252F6C 2c1091e5
	ldrsb    r1, [r1, #3]             ; 02252F70 d310d1e1
	strb     r1, [r5, #0xaf]          ; 02252F74 af10c5e5
	ldr      r1, [r6]                 ; 02252F78 001096e5
	ldr      r1, [r1, #0x2c]          ; 02252F7C 2c1091e5
	ldrsb    r1, [r1]                 ; 02252F80 d010d1e1
	strb     r1, [r5, #0xb0]          ; 02252F84 b010c5e5
	ldr      r1, [r6]                 ; 02252F88 001096e5
	ldr      r1, [r1, #0x2c]          ; 02252F8C 2c1091e5
	ldrsb    r1, [r1, #1]             ; 02252F90 d110d1e1
	strb     r1, [r5, #0xb1]          ; 02252F94 b110c5e5
	strb     r7, [r5, #0x76]          ; 02252F98 7670c5e5
	ldr      r1, [r6]                 ; 02252F9C 001096e5
	ldrsb    r1, [r1, #2]             ; 02252FA0 d210d1e1
	strb     r1, [r5, #0x73]          ; 02252FA4 7310c5e5
	ldr      r1, [r6]                 ; 02252FA8 001096e5
	ldrsb    r1, [r1, #3]             ; 02252FAC d310d1e1
	strb     r1, [r5, #0x71]          ; 02252FB0 7110c5e5
	strb     r8, [r5, #0x72]          ; 02252FB4 7280c5e5
	strb     r8, [r5, #0x74]          ; 02252FB8 7480c5e5
	strb     sb, [r5, #0x77]          ; 02252FBC 7790c5e5
	strh     sb, [r5, #0x60]          ; 02252FC0 b096c5e1
	strb     r8, [r5, #0x78]          ; 02252FC4 7880c5e5
	strb     r8, [r5, #0x79]          ; 02252FC8 7980c5e5
	strb     r8, [r5, #0x7a]          ; 02252FCC 7a80c5e5
	strh     r8, [r5, #0x7c]          ; 02252FD0 bc87c5e1
	strh     r8, [r5, #0x7e]          ; 02252FD4 be87c5e1
	strh     r7, [r5, #0x80]          ; 02252FD8 b078c5e1
	ldrsh    r1, [r4, #0x4e]          ; 02252FDC fe14d4e1
	ldrsh    r2, [r4, #0x50]          ; 02252FE0 f025d4e1
	bl       UnitAddEquipment         ; 02252FE4 84feffeb
	ldr      r1, [r5, #0x90]          ; 02252FE8 901095e5
	ldr      r0, [pc, #0x94]          ; 02252FEC 94009fe5
	str      r1, [r5, #0x84]          ; 02252FF0 841085e5
	ldr      r1, [r5, #0x94]          ; 02252FF4 941095e5
	str      r1, [r5, #0x88]          ; 02252FF8 881085e5
	ldr      r1, [r5, #0x98]          ; 02252FFC 981095e5
	str      r1, [r5, #0x8c]          ; 02253000 8c1085e5
	strh     r8, [r5, #0xa4]          ; 02253004 b48ac5e1
	strh     r8, [r5, #0xa6]          ; 02253008 b68ac5e1
	strh     r8, [r5, #0xa8]          ; 0225300C b88ac5e1
	ldrh     r1, [r5, #0x2a]          ; 02253010 ba12d5e1
	cmp      r1, r0                   ; 02253014 000051e1
	ldreq    r0, [pc, #0x6c]          ; 02253018 6c009f05
	strheq   r0, [r5, #0x2a]          ; 0225301C ba02c501
	ldrh     r1, [r5, #0x2c]          ; 02253020 bc12d5e1
	ldr      r0, [pc, #0x5c]          ; 02253024 5c009fe5
	cmp      r1, r0                   ; 02253028 000051e1
	ldreq    r0, [pc, #0x5c]          ; 0225302C 5c009f05
	strheq   r0, [r5, #0x2c]          ; 02253030 bc02c501
	ldrh     r1, [r5, #0x2e]          ; 02253034 be12d5e1
	ldr      r0, [pc, #0x48]          ; 02253038 48009fe5
	cmp      r1, r0                   ; 0225303C 000051e1
	ldreq    r0, [pc, #0x4c]          ; 02253040 4c009f05
	strheq   r0, [r5, #0x2e]          ; 02253044 be02c501
	ldrh     r1, [r5, #0x30]          ; 02253048 b013d5e1
	ldr      r0, [pc, #0x34]          ; 0225304C 34009fe5
	cmp      r1, r0                   ; 02253050 000051e1
	ldreq    r0, [pc, #0x3c]          ; 02253054 3c009f05
	strheq   r0, [r5, #0x30]          ; 02253058 b003c501
	add      r0, r7, #1               ; 0225305C 010087e2
	lsl      r1, r0, #0x18            ; 02253060 001ca0e1
	mov      r0, sl                   ; 02253064 0a00a0e1
	asr      r7, r1, #0x18            ; 02253068 417ca0e1
	bl       PartyNext                ; 0225306C c66cf9eb
	mov      sl, r0                   ; 02253070 00a0a0e1
	cmn      sl, #1                   ; 02253074 01007ae3
	bne      .loc_02252DE4            ; 02253078 59ffff1a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225307C f087bde8
	.word    0x0225FB7C          ; 02253080
	.word    0x00000678          ; 02253084
	.word    0x0000FFFF          ; 02253088
	.word    0x000007DF          ; 0225308C
	.word    0x0000040F          ; 02253090
	.word    0x000001DB          ; 02253094
	.word    0x00000552          ; 02253098


BattleSetupEnemy::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225309C, 0x4E0 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225309C f84f2de9
	ldr      r3, [pc, #0x4b8]         ; 022530A0 b8349fe5
	mov      r8, r2                   ; 022530A4 0280a0e1
	mov      sl, r0                   ; 022530A8 00a0a0e1
	mov      r2, #0x114               ; 022530AC 452fa0e3
	mla      r7, sl, r2, r3           ; 022530B0 9a3227e0
	mov      r6, #0                   ; 022530B4 0060a0e3
	mov      sb, r1                   ; 022530B8 0190a0e1
	mov      r0, r7                   ; 022530BC 0700a0e1
	mov      r1, r6                   ; 022530C0 0610a0e1
	ldr      r4, [pc, #0x498]         ; 022530C4 98449fe5
	mov      fp, r6                   ; 022530C8 06b0a0e1
	bl       MiCpuFill8               ; 022530CC add3f6eb
	cmp      sb, #0                   ; 022530D0 000059e3
	bge      .loc_02253100            ; 022530D4 090000aa
	sub      r1, r6, #1               ; 022530D8 011046e2
	ldr      r0, [pc, #0x480]         ; 022530DC 80049fe5
	strh     r1, [r7, #0x28]          ; 022530E0 b812c7e1
	strh     r0, [r7, #0x2a]          ; 022530E4 ba02c7e1
	strh     r0, [r7, #0x2c]          ; 022530E8 bc02c7e1
	strh     r0, [r7, #0x2e]          ; 022530EC be02c7e1
	strh     r0, [r7, #0x30]          ; 022530F0 b003c7e1
	strh     r1, [r7, #0x60]          ; 022530F4 b016c7e1
	strb     r1, [r7, #0x6e]          ; 022530F8 6e10c7e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022530FC f88fbde8
.loc_02253100:
	cmp      sl, #6                   ; 02253100 06005ae3
	mov      r0, sb                   ; 02253104 0900a0e1
	blo      .loc_0225311C            ; 02253108 0300003a
	bl       EnemyGetRecord           ; 0225310C e765f9eb
	mov      r6, r0                   ; 02253110 0060a0e1
	ldrsh    r0, [r6]                 ; 02253114 f000d6e1
	b        .loc_0225311C            ; 02253118 ffffffea
.loc_0225311C:
	bl       SpeciesGetInfo           ; 0225311C ad65f9eb
	cmp      sl, #6                   ; 02253120 06005ae3
	strhs    sb, [r7, #8]             ; 02253124 08908725
	mov      r5, r0                   ; 02253128 0050a0e1
	ldrshhs  r0, [r6]                 ; 0225312C f000d621
	mov      r1, #0                   ; 02253130 0010a0e3
	mov      r2, #0x14                ; 02253134 1420a0e3
	strhhs   r0, [r7, #0x28]          ; 02253138 b802c721
	strhlo   sb, [r7, #0x28]          ; 0225313C b892c731
	add      r0, r7, #0xc             ; 02253140 0c0087e2
	bl       MiCpuFill8               ; 02253144 8fd3f6eb
	ldr      r0, [r5, #4]             ; 02253148 040095e5
	ldrsh    r0, [r0, #4]             ; 0225314C f400d0e1
	strh     r0, [r7, #0x2a]          ; 02253150 ba02c7e1
	ldr      r0, [r5, #4]             ; 02253154 040095e5
	ldrsh    r0, [r0, #6]             ; 02253158 f600d0e1
	strh     r0, [r7, #0x2c]          ; 0225315C bc02c7e1
	ldr      r0, [r5, #4]             ; 02253160 040095e5
	ldrsh    r0, [r0]                 ; 02253164 f000d0e1
	strh     r0, [r7, #0x2e]          ; 02253168 be02c7e1
	ldr      r0, [r5, #4]             ; 0225316C 040095e5
	ldrsh    r0, [r0, #8]             ; 02253170 f800d0e1
	strh     r0, [r7, #0x30]          ; 02253174 b003c7e1
	ldrh     r0, [r7, #0x2a]          ; 02253178 ba02d7e1
	cmp      r0, r4                   ; 0225317C 040050e1
	ldreq    r0, [pc, #0x3e0]         ; 02253180 e0039f05
	strheq   r0, [r7, #0x2a]          ; 02253184 ba02c701
	ldrh     r0, [r7, #0x2c]          ; 02253188 bc02d7e1
	cmp      r0, r4                   ; 0225318C 040050e1
	ldreq    r0, [pc, #0x3d4]         ; 02253190 d4039f05
	strheq   r0, [r7, #0x2c]          ; 02253194 bc02c701
	ldrh     r0, [r7, #0x2e]          ; 02253198 be02d7e1
	cmp      r0, r4                   ; 0225319C 040050e1
	ldreq    r0, [pc, #0x3c8]         ; 022531A0 c8039f05
	strheq   r0, [r7, #0x2e]          ; 022531A4 be02c701
	ldrh     r0, [r7, #0x30]          ; 022531A8 b003d7e1
	cmp      r0, r4                   ; 022531AC 040050e1
	ldreq    r0, [pc, #0x3bc]         ; 022531B0 bc039f05
	strheq   r0, [r7, #0x30]          ; 022531B4 b003c701
	cmp      sl, #6                   ; 022531B8 06005ae3
	bhs      .loc_02253308            ; 022531BC 5100002a
	mov      r0, #0x64                ; 022531C0 6400a0e3
	strh     r0, [r7, #0x32]          ; 022531C4 b203c7e1
	mov      r0, #1                   ; 022531C8 0100a0e3
	strb     fp, [r7, #0x7b]          ; 022531CC 7bb0c7e5
	strb     r0, [r7, #0x6f]          ; 022531D0 6f00c7e5
	ldr      r1, [r5]                 ; 022531D4 001095e5
	sub      r0, r0, #2               ; 022531D8 020040e2
	ldrsh    r1, [r1, #6]             ; 022531DC f610d1e1
	str      r1, [r7, #0x38]          ; 022531E0 381087e5
	str      r1, [r7, #0x34]          ; 022531E4 341087e5
	ldr      r1, [r5]                 ; 022531E8 001095e5
	ldrsh    r1, [r1, #8]             ; 022531EC f810d1e1
	strh     r1, [r7, #0x3e]          ; 022531F0 be13c7e1
	strh     r1, [r7, #0x3c]          ; 022531F4 bc13c7e1
	ldr      r1, [r5]                 ; 022531F8 001095e5
	ldrsb    r1, [r1, #5]             ; 022531FC d510d1e1
	strb     r1, [r7, #0x70]          ; 02253200 7010c7e5
	ldr      r1, [r5]                 ; 02253204 001095e5
	ldrsh    r1, [r1, #0x1e]          ; 02253208 fe11d1e1
	strh     r1, [r7, #0x40]          ; 0225320C b014c7e1
	ldr      r1, [r5]                 ; 02253210 001095e5
	ldrsh    r1, [r1, #0x20]          ; 02253214 f012d1e1
	strh     r1, [r7, #0x42]          ; 02253218 b214c7e1
	ldr      r1, [r5]                 ; 0225321C 001095e5
	ldrsh    r1, [r1, #0x22]          ; 02253220 f212d1e1
	strh     r1, [r7, #0x44]          ; 02253224 b414c7e1
	ldr      r1, [r5]                 ; 02253228 001095e5
	ldrsh    r1, [r1, #0x24]          ; 0225322C f412d1e1
	strh     r1, [r7, #0x46]          ; 02253230 b614c7e1
	strh     r0, [r7, #0x50]          ; 02253234 b005c7e1
	strh     r0, [r7, #0x52]          ; 02253238 b205c7e1
	strh     r0, [r7, #0x54]          ; 0225323C b405c7e1
	strh     r0, [r7, #0x56]          ; 02253240 b605c7e1
	ldr      r0, [r5]                 ; 02253244 000095e5
	ldrsh    r0, [r0, #0x16]          ; 02253248 f601d0e1
	strh     r0, [r7, #0x62]          ; 0225324C b206c7e1
	ldr      r0, [r5]                 ; 02253250 000095e5
	ldrsh    r0, [r0, #0x18]          ; 02253254 f801d0e1
	strh     r0, [r7, #0x64]          ; 02253258 b406c7e1
	ldr      r0, [r5]                 ; 0225325C 000095e5
	ldrsh    r0, [r0, #0x1a]          ; 02253260 fa01d0e1
	strh     r0, [r7, #0x66]          ; 02253264 b606c7e1
	ldr      r0, [r5]                 ; 02253268 000095e5
	ldrsh    r0, [r0, #0x1c]          ; 0225326C fc01d0e1
	strh     r0, [r7, #0x68]          ; 02253270 b806c7e1
	ldr      r0, [r5]                 ; 02253274 000095e5
	ldrsh    r0, [r0, #0x14]          ; 02253278 f401d0e1
	strh     r0, [r7, #0x6a]          ; 0225327C ba06c7e1
	ldr      r0, [r5]                 ; 02253280 000095e5
	ldrsh    r0, [r0, #0xa]           ; 02253284 fa00d0e1
	bl       FloatFromS32             ; 02253288 8842f7eb
	str      r0, [r7, #0x90]          ; 0225328C 900087e5
	ldr      r0, [r5]                 ; 02253290 000095e5
	ldrsh    r0, [r0, #0xc]           ; 02253294 fc00d0e1
	bl       FloatFromS32             ; 02253298 8442f7eb
	str      r0, [r7, #0x94]          ; 0225329C 940087e5
	ldr      r0, [r5]                 ; 022532A0 000095e5
	ldrsh    r0, [r0, #0xe]           ; 022532A4 fe00d0e1
	bl       FloatFromS32             ; 022532A8 8042f7eb
	str      r0, [r7, #0x98]          ; 022532AC 980087e5
	str      fp, [r7, #0x9c]          ; 022532B0 9cb087e5
	str      fp, [r7, #0xa0]          ; 022532B4 a0b087e5
	strh     fp, [r7, #0xaa]          ; 022532B8 babac7e1
	strh     fp, [r7, #0xac]          ; 022532BC bcbac7e1
	ldr      r0, [r5]                 ; 022532C0 000095e5
	ldr      r0, [r0, #0x2c]          ; 022532C4 2c0090e5
	ldrsb    r0, [r0, #2]             ; 022532C8 d200d0e1
	strb     r0, [r7, #0xae]          ; 022532CC ae00c7e5
	ldr      r0, [r5]                 ; 022532D0 000095e5
	ldr      r0, [r0, #0x2c]          ; 022532D4 2c0090e5
	ldrsb    r0, [r0, #3]             ; 022532D8 d300d0e1
	strb     r0, [r7, #0xaf]          ; 022532DC af00c7e5
	ldr      r0, [r5]                 ; 022532E0 000095e5
	ldr      r0, [r0, #0x2c]          ; 022532E4 2c0090e5
	ldrsb    r0, [r0]                 ; 022532E8 d000d0e1
	strb     r0, [r7, #0xb0]          ; 022532EC b000c7e5
	ldr      r0, [r5]                 ; 022532F0 000095e5
	ldr      r0, [r0, #0x2c]          ; 022532F4 2c0090e5
	ldrsb    r0, [r0, #1]             ; 022532F8 d100d0e1
	strb     r0, [r7, #0xb1]          ; 022532FC b100c7e5
	strb     fp, [r7, #0x72]          ; 02253300 72b0c7e5
	b        .loc_02253464            ; 02253304 560000ea
.loc_02253308:
	cmp      r6, #0                   ; 02253308 000056e3
	bne      .loc_0225331C            ; 0225330C 0200001a
	mov      r0, #0                   ; 02253310 0000a0e3
	bl       EnemyGetRecord           ; 02253314 6565f9eb
	mov      r6, r0                   ; 02253318 0060a0e1
.loc_0225331C:
	ldr      r0, [r6, #0x30]          ; 0225331C 300096e5
	mov      r1, #0x1e                ; 02253320 1e10a0e3
	str      r0, [r7, #0x20]          ; 02253324 200087e5
	ldr      r2, [r6, #0x2c]          ; 02253328 2c2096e5
	mov      r0, #1                   ; 0225332C 0100a0e3
	str      r2, [r7, #0x24]          ; 02253330 242087e5
	strh     r1, [r7, #0x32]          ; 02253334 b213c7e1
	strb     r0, [r7, #0x7b]          ; 02253338 7b00c7e5
	ldrb     r2, [r6, #2]             ; 0225333C 0220d6e5
	ldr      r1, [pc, #0x230]         ; 02253340 30129fe5
	mov      r0, #0                   ; 02253344 0000a0e3
	lsl      r2, r2, #0x18            ; 02253348 022ca0e1
	lsr      r2, r2, #0x19            ; 0225334C a22ca0e1
	strb     r2, [r7, #0x6f]          ; 02253350 6f20c7e5
	ldr      r2, [r6, #4]             ; 02253354 042096e5
	str      r2, [r7, #0x38]          ; 02253358 382087e5
	str      r2, [r7, #0x34]          ; 0225335C 342087e5
	strh     r1, [r7, #0x3e]          ; 02253360 be13c7e1
	ldrsh    r1, [r7, #0x3e]          ; 02253364 fe13d7e1
	mvn      r2, #0                   ; 02253368 0020e0e3
	strh     r1, [r7, #0x3c]          ; 0225336C bc13c7e1
	ldrb     r1, [r6, #3]             ; 02253370 0310d6e5
	strb     r1, [r7, #0x70]          ; 02253374 7010c7e5
.loc_02253378:
	add      r4, r6, r0, lsl #1       ; 02253378 804086e0
	ldrsh    r1, [r4, #0x1a]          ; 0225337C fa11d4e1
	add      r3, r7, r0, lsl #1       ; 02253380 803087e0
	add      r0, r0, #1               ; 02253384 010080e2
	strh     r1, [r3, #0x40]          ; 02253388 b014c3e1
	strh     r2, [r3, #0x48]          ; 0225338C b824c3e1
	ldrsh    r1, [r4, #0x22]          ; 02253390 f212d4e1
	lsl      r0, r0, #0x10            ; 02253394 0008a0e1
	asr      r0, r0, #0x10            ; 02253398 4008a0e1
	strh     r1, [r3, #0x50]          ; 0225339C b015c3e1
	strh     r2, [r3, #0x58]          ; 022533A0 b825c3e1
	ldrsh    r1, [r4, #0x12]          ; 022533A4 f211d4e1
	cmp      r0, #4                   ; 022533A8 040050e3
	strh     r1, [r3, #0x62]          ; 022533AC b216c3e1
	blt      .loc_02253378            ; 022533B0 f0ffffba
	ldr      r1, [r5]                 ; 022533B4 001095e5
	mov      r0, #0                   ; 022533B8 0000a0e3
	ldrsh    r1, [r1, #0x14]          ; 022533BC f411d1e1
	strh     r1, [r7, #0x6a]          ; 022533C0 ba16c7e1
	strh     r0, [r7, #0x6c]          ; 022533C4 bc06c7e1
	ldrsh    r0, [r6, #8]             ; 022533C8 f800d6e1
	bl       FloatFromS32             ; 022533CC 3742f7eb
	str      r0, [r7, #0x90]          ; 022533D0 900087e5
	ldrsh    r0, [r6, #0xa]           ; 022533D4 fa00d6e1
	bl       FloatFromS32             ; 022533D8 3442f7eb
	str      r0, [r7, #0x94]          ; 022533DC 940087e5
	ldrsh    r0, [r6, #0xc]           ; 022533E0 fc00d6e1
	bl       FloatFromS32             ; 022533E4 3142f7eb
	str      r0, [r7, #0x98]          ; 022533E8 980087e5
	ldrsb    r0, [r6, #0xe]           ; 022533EC de00d6e1
	bl       FloatFromS32             ; 022533F0 2e42f7eb
	str      r0, [r7, #0x9c]          ; 022533F4 9c0087e5
	ldrb     r0, [r6, #0xf]           ; 022533F8 0f00d6e5
	bl       FloatFromU32             ; 022533FC 3d42f7eb
	str      r0, [r7, #0xa0]          ; 02253400 a00087e5
	ldrb     r0, [r6, #0x10]          ; 02253404 1000d6e5
	strh     r0, [r7, #0xaa]          ; 02253408 ba0ac7e1
	ldrb     r0, [r6, #0x11]          ; 0225340C 1100d6e5
	strh     r0, [r7, #0xac]          ; 02253410 bc0ac7e1
	ldr      r0, [r5]                 ; 02253414 000095e5
	ldr      r0, [r0, #0x2c]          ; 02253418 2c0090e5
	ldrsb    r0, [r0, #2]             ; 0225341C d200d0e1
	strb     r0, [r7, #0xae]          ; 02253420 ae00c7e5
	ldr      r0, [r5]                 ; 02253424 000095e5
	ldr      r0, [r0, #0x2c]          ; 02253428 2c0090e5
	ldrsb    r0, [r0, #3]             ; 0225342C d300d0e1
	strb     r0, [r7, #0xaf]          ; 02253430 af00c7e5
	ldr      r0, [r5]                 ; 02253434 000095e5
	ldr      r0, [r0, #0x2c]          ; 02253438 2c0090e5
	ldrsb    r0, [r0]                 ; 0225343C d000d0e1
	strb     r0, [r7, #0xb0]          ; 02253440 b000c7e5
	ldr      r0, [r5]                 ; 02253444 000095e5
	ldr      r0, [r0, #0x2c]          ; 02253448 2c0090e5
	ldrsb    r0, [r0, #1]             ; 0225344C d100d0e1
	strb     r0, [r7, #0xb1]          ; 02253450 b100c7e5
	ldrb     r0, [r6, #2]             ; 02253454 0200d6e5
	lsl      r0, r0, #0x1f            ; 02253458 800fa0e1
	lsr      r0, r0, #0x1f            ; 0225345C a00fa0e1
	strb     r0, [r7, #0x72]          ; 02253460 7200c7e5
.loc_02253464:
	ldr      r0, [r5]                 ; 02253464 000095e5
	mov      r1, #0                   ; 02253468 0010a0e3
	ldrsb    r2, [r0, #2]             ; 0225346C d220d0e1
	sub      r0, r1, #1               ; 02253470 010041e2
	strb     r2, [r7, #0x73]          ; 02253474 7320c7e5
	strb     r8, [r7, #0x6e]          ; 02253478 6e80c7e5
	ldr      r2, [r5]                 ; 0225347C 002095e5
	ldrsb    r2, [r2, #3]             ; 02253480 d320d2e1
	strb     r2, [r7, #0x71]          ; 02253484 7120c7e5
	strb     r1, [r7, #0x74]          ; 02253488 7410c7e5
	strb     sl, [r7, #0x76]          ; 0225348C 76a0c7e5
	strb     r0, [r7, #0x77]          ; 02253490 7700c7e5
	strh     r0, [r7, #0x60]          ; 02253494 b006c7e1
	strb     r1, [r7, #0x78]          ; 02253498 7810c7e5
	strb     r1, [r7, #0x79]          ; 0225349C 7910c7e5
	strb     r1, [r7, #0x7a]          ; 022534A0 7a10c7e5
	ldrsb    r0, [r7, #0x6f]          ; 022534A4 df06d7e1
	cmp      r0, #2                   ; 022534A8 020050e3
	moveq    r0, #0x2c                ; 022534AC 2c00a003
	strheq   r0, [r7, #0x7c]          ; 022534B0 bc07c701
	beq      .loc_022534E4            ; 022534B4 0a00000a
	cmp      r0, #3                   ; 022534B8 030050e3
	moveq    r0, #0x58                ; 022534BC 5800a003
	strheq   r0, [r7, #0x7c]          ; 022534C0 bc07c701
	beq      .loc_022534E4            ; 022534C4 0600000a
	cmp      r0, #4                   ; 022534C8 040050e3
	moveq    r0, #0x84                ; 022534CC 8400a003
	strheq   r0, [r7, #0x7c]          ; 022534D0 bc07c701
	beq      .loc_022534E4            ; 022534D4 0200000a
	cmp      r0, #5                   ; 022534D8 050050e3
	moveq    r0, #0xb0                ; 022534DC b000a003
	strheq   r0, [r7, #0x7c]          ; 022534E0 bc07c701
.loc_022534E4:
	mov      r1, #0                   ; 022534E4 0010a0e3
	strh     r1, [r7, #0x7e]          ; 022534E8 be17c7e1
	strh     sl, [r7, #0x80]          ; 022534EC b0a8c7e1
	ldr      r0, [r7, #0x90]          ; 022534F0 900097e5
	mov      r4, #0x1e                ; 022534F4 1e40a0e3
	str      r0, [r7, #0x84]          ; 022534F8 840087e5
	ldr      r0, [r7, #0x94]          ; 022534FC 940097e5
	mov      r2, r4                   ; 02253500 0420a0e1
	str      r0, [r7, #0x88]          ; 02253504 880087e5
	ldr      r3, [r7, #0x98]          ; 02253508 983097e5
	add      r0, r7, #0xf4            ; 0225350C f40087e2
	str      r3, [r7, #0x8c]          ; 02253510 8c3087e5
	strh     r1, [r7, #0xa4]          ; 02253514 b41ac7e1
	strh     r1, [r7, #0xa6]          ; 02253518 b61ac7e1
	strh     r1, [r7, #0xa8]          ; 0225351C b81ac7e1
	bl       MiCpuFill8               ; 02253520 98d2f6eb
	ldrsh    r0, [r7, #0x40]          ; 02253524 f004d7e1
	cmp      r0, #0                   ; 02253528 000050e3
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225352C f88fbda8
	add      r0, r4, #0x1e8           ; 02253530 7a0f84e2
	strh     r0, [r7, #0x40]          ; 02253534 b004c7e1
	sub      r1, r4, #0x1f            ; 02253538 1f1044e2
	strh     r1, [r7, #0x42]          ; 0225353C b214c7e1
	strh     r1, [r7, #0x44]          ; 02253540 b414c7e1
	strh     r1, [r7, #0x46]          ; 02253544 b614c7e1
	mov      r0, #0x64                ; 02253548 6400a0e3
	strh     r0, [r7, #0x50]          ; 0225354C b005c7e1
	strh     r1, [r7, #0x52]          ; 02253550 b215c7e1
	strh     r1, [r7, #0x54]          ; 02253554 b415c7e1
	strh     r1, [r7, #0x56]          ; 02253558 b615c7e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225355C f88fbde8
	.word    0x0225FB7C          ; 02253560
	.word    0x0000FFFF          ; 02253564
	.word    0x000007DF          ; 02253568
	.word    0x0000040F          ; 0225356C
	.word    0x000001DB          ; 02253570
	.word    0x00000552          ; 02253574
	.word    0x0000270F          ; 02253578


BattleWriteBack::
; battle_write_back: HP, MP and friendship of the party back into the save
; data.
; arm at 0x0225357C, 0x10C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225357C f84f2de9
	mov      r8, #0                   ; 02253580 0080a0e3
	ldr      r7, [pc, #0xf8]          ; 02253584 f8709fe5
	mov      r5, #0x64                ; 02253588 6450a0e3
	mov      r6, #1                   ; 0225358C 0160a0e3
	mov      fp, r8                   ; 02253590 08b0a0e1
	mov      r4, #0x114               ; 02253594 454fa0e3
.loc_02253598:
	mla      sl, r8, r4, r7           ; 02253598 98742ae0
	ldrsh    r0, [sl, #0x28]          ; 0225359C f802dae1
	cmp      r0, #0                   ; 022535A0 000050e3
	blt      .loc_0225366C            ; 022535A4 300000ba
	ldm      sl, {r0, r1}             ; 022535A8 03009ae8
	bl       SaveDigimonFindSlot      ; 022535AC 136af9eb
	bl       SaveDigimonGet           ; 022535B0 2b6af9eb
	cmp      r0, #0                   ; 022535B4 000050e3
	beq      .loc_0225366C            ; 022535B8 2b00000a
	ldr      r1, [sl, #0x34]          ; 022535BC 34109ae5
	cmp      r1, #0                   ; 022535C0 000051e3
	bgt      .loc_022535E8            ; 022535C4 070000ca
	str      r6, [sl, #0x34]          ; 022535C8 34608ae5
	ldrsb    r1, [r0, #0x3a]          ; 022535CC da13d0e1
	sub      r1, r1, #4               ; 022535D0 041041e2
	strb     r1, [r0, #0x3a]          ; 022535D4 3a10c0e5
	ldrsb    r1, [r0, #0x3a]          ; 022535D8 da13d0e1
	cmp      r1, #1                   ; 022535DC 010051e3
	strblt   r6, [r0, #0x3a]          ; 022535E0 3a60c0b5
	b        .loc_02253600            ; 022535E4 050000ea
.loc_022535E8:
	ldrsb    r1, [r0, #0x3a]          ; 022535E8 da13d0e1
	add      r1, r1, #1               ; 022535EC 011081e2
	strb     r1, [r0, #0x3a]          ; 022535F0 3a10c0e5
	ldrsb    r1, [r0, #0x3a]          ; 022535F4 da13d0e1
	cmp      r1, #0x64                ; 022535F8 640051e3
	strbgt   r5, [r0, #0x3a]          ; 022535FC 3a50c0c5
.loc_02253600:
	ldr      r1, [sl, #0x34]          ; 02253600 34109ae5
	strh     r1, [r0, #0x28]          ; 02253604 b812c0e1
	ldrsh    r1, [sl, #0x3c]          ; 02253608 fc13dae1
	strh     r1, [r0, #0x2c]          ; 0225360C bc12c0e1
	ldm      sl, {r0, r1}             ; 02253610 03009ae8
	bl       PartyFind                ; 02253614 646bf9eb
	ldrsb    r1, [sl, #0x6e]          ; 02253618 de16dae1
	cmp      r1, #0                   ; 0225361C 000051e3
	moveq    sb, fp                   ; 02253620 0b90a001
	cmp      r1, #1                   ; 02253624 010051e3
	moveq    sb, #1                   ; 02253628 0190a003
	cmp      r1, #2                   ; 0225362C 020051e3
	moveq    sb, #2                   ; 02253630 0290a003
	cmp      r1, #3                   ; 02253634 030051e3
	moveq    sb, #3                   ; 02253638 0390a003
	cmp      r1, #4                   ; 0225363C 040051e3
	moveq    sb, #4                   ; 02253640 0490a003
	cmp      r1, #0x10                ; 02253644 100051e3
	moveq    sb, #5                   ; 02253648 0590a003
	cmp      r1, #0x11                ; 0225364C 110051e3
	moveq    sb, #6                   ; 02253650 0690a003
	cmp      r1, #0x12                ; 02253654 120051e3
	moveq    sb, #7                   ; 02253658 0790a003
	cmp      r0, sb                   ; 0225365C 090050e1
	beq      .loc_0225366C            ; 02253660 0100000a
	mov      r1, sb                   ; 02253664 0910a0e1
	bl       PartySwap                ; 02253668 586bf9eb
.loc_0225366C:
	add      r0, r8, #1               ; 0225366C 010088e2
	lsl      r0, r0, #0x10            ; 02253670 0008a0e1
	asr      r8, r0, #0x10            ; 02253674 4088a0e1
	cmp      r8, #6                   ; 02253678 060058e3
	blt      .loc_02253598            ; 0225367C c5ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02253680 f88fbde8
	.word    0x0225FB7C          ; 02253684


BattleSetupLinkUnits::
; Uses multiply instructions
; Contains a loop
; arm at 0x02253688, 0x5BC bytes
; calls: UnitAddEquipment
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02253688 f84f2de9
	sub      sp, sp, #0x10            ; 0225368C 10d04de2
	; ptr 0x0225F2B4
	ldr      r2, [pc, #0x5a4]         ; 02253690 a4259fe5
	add      r4, sp, #0               ; 02253694 00408de2
	mov      r7, r0                   ; 02253698 0070a0e1
	mov      r6, r1                   ; 0225369C 0160a0e1
	ldm      r2, {r0, r1, r2, r3}     ; 022536A0 0f0092e8
	stm      r4, {r0, r1, r2, r3}     ; 022536A4 0f0084e8
	ldr      fp, [pc, #0x590]         ; 022536A8 90b59fe5
	mov      r3, #0                   ; 022536AC 0030a0e3
	mvn      r1, #0                   ; 022536B0 0010e0e3
.loc_022536B4:
	mov      r0, #0x114               ; 022536B4 450fa0e3
	smlabb   r2, r3, r0, fp           ; 022536B8 83b002e1
	add      r0, r3, #1               ; 022536BC 010083e2
	lsl      r0, r0, #0x10            ; 022536C0 0008a0e1
	strb     r1, [r2, #0x6e]          ; 022536C4 6e10c2e5
	asr      r3, r0, #0x10            ; 022536C8 4038a0e1
	strh     r1, [r2, #0x28]          ; 022536CC b812c2e1
	cmp      r3, #0xc                 ; 022536D0 0c0053e3
	blt      .loc_022536B4            ; 022536D4 f6ffffba
	mov      r5, #0                   ; 022536D8 0050a0e3
.loc_022536DC:
	ldrsh    r0, [r7]                 ; 022536DC f000d7e1
	cmp      r0, #0                   ; 022536E0 000050e3
	bgt      .loc_02253718            ; 022536E4 0b0000ca
	mov      r0, #0x114               ; 022536E8 450fa0e3
	smlabb   r2, r5, r0, fp           ; 022536EC 85b002e1
	mvn      r1, #0                   ; 022536F0 0010e0e3
	strh     r1, [r2, #0x28]          ; 022536F4 b812c2e1
	add      r0, r1, #0x10000         ; 022536F8 010881e2
	strh     r0, [r2, #0x2a]          ; 022536FC ba02c2e1
	strh     r0, [r2, #0x2c]          ; 02253700 bc02c2e1
	strh     r0, [r2, #0x2e]          ; 02253704 be02c2e1
	strh     r0, [r2, #0x30]          ; 02253708 b003c2e1
	strh     r1, [r2, #0x60]          ; 0225370C b016c2e1
	strb     r1, [r2, #0x6e]          ; 02253710 6e10c2e5
	b        .loc_0225396C            ; 02253714 940000ea
.loc_02253718:
	bl       SpeciesGetInfo           ; 02253718 2e64f9eb
	mov      r1, #0x114               ; 0225371C 451fa0e3
	mul      r1, r5, r1               ; 02253720 950101e0
	mov      sl, #0                   ; 02253724 00a0a0e3
	str      sl, [fp, r1]             ; 02253728 01a08be7
	add      r4, fp, r1               ; 0225372C 01408be0
	mov      sb, r0                   ; 02253730 0090a0e1
	str      sl, [r4, #4]             ; 02253734 04a084e5
	sub      r8, sl, #1               ; 02253738 01804ae2
	str      r8, [r4, #8]             ; 0225373C 088084e5
	add      r0, r4, #0xc             ; 02253740 0c0084e2
	add      r1, r7, #2               ; 02253744 021087e2
	bl       Strcpy                   ; 02253748 3b1df7eb
	str      sl, [r4, #0x20]          ; 0225374C 20a084e5
	str      sl, [r4, #0x24]          ; 02253750 24a084e5
	ldrsh    r0, [r7]                 ; 02253754 f000d7e1
	strh     r0, [r4, #0x28]          ; 02253758 b802c4e1
	ldr      r0, [sb, #4]             ; 0225375C 040099e5
	ldrsh    r0, [r0, #4]             ; 02253760 f400d0e1
	strh     r0, [r4, #0x2a]          ; 02253764 ba02c4e1
	ldr      r0, [sb, #4]             ; 02253768 040099e5
	ldrsh    r0, [r0, #6]             ; 0225376C f600d0e1
	strh     r0, [r4, #0x2c]          ; 02253770 bc02c4e1
	ldr      r0, [sb, #4]             ; 02253774 040099e5
	ldrsh    r0, [r0]                 ; 02253778 f000d0e1
	strh     r0, [r4, #0x2e]          ; 0225377C be02c4e1
	ldr      r0, [sb, #4]             ; 02253780 040099e5
	ldrsh    r0, [r0, #8]             ; 02253784 f800d0e1
	strh     r0, [r4, #0x30]          ; 02253788 b003c4e1
	ldrsh    r0, [r7, #0x16]          ; 0225378C f601d7e1
	strh     r0, [r4, #0x32]          ; 02253790 b203c4e1
	ldr      r0, [r7, #0x20]          ; 02253794 200097e5
	bl       FloatFromS32             ; 02253798 4441f7eb
	ldrsh    r2, [r6]                 ; 0225379C f020d6e1
	add      r1, sp, #0               ; 022537A0 00108de2
	ldr      r1, [r1, r2, lsl #2]     ; 022537A4 021191e7
	bl       FloatMul                 ; 022537A8 ca43f7eb
	bl       FloatToS32               ; 022537AC e942f7eb
	str      r0, [r4, #0x34]          ; 022537B0 340084e5
	str      r0, [r4, #0x38]          ; 022537B4 380084e5
	ldrsh    r0, [r7, #0x24]          ; 022537B8 f402d7e1
	bl       FloatFromS32             ; 022537BC 3b41f7eb
	ldrsh    r2, [r6]                 ; 022537C0 f020d6e1
	add      r1, sp, #0               ; 022537C4 00108de2
	ldr      r1, [r1, r2, lsl #2]     ; 022537C8 021191e7
	bl       FloatMul                 ; 022537CC c143f7eb
	bl       FloatToS32               ; 022537D0 e042f7eb
	strh     r0, [r4, #0x3c]          ; 022537D4 bc03c4e1
	ldrsh    r0, [r4, #0x3c]          ; 022537D8 fc03d4e1
	strh     r0, [r4, #0x3e]          ; 022537DC be03c4e1
.loc_022537E0:
	add      r0, r7, sl, lsl #1       ; 022537E0 8a0087e0
	ldrsh    r2, [r0, #0x26]          ; 022537E4 f622d0e1
	add      r0, r4, sl, lsl #1       ; 022537E8 8a0084e0
	add      r1, sl, #1               ; 022537EC 01108ae2
	strh     r2, [r0, #0x40]          ; 022537F0 b024c0e1
	strh     r8, [r0, #0x48]          ; 022537F4 b884c0e1
	ldr      r2, [sb]                 ; 022537F8 002099e5
	lsl      r1, r1, #0x10            ; 022537FC 0118a0e1
	add      r2, r2, sl, lsl #1       ; 02253800 8a2082e0
	ldrsh    r2, [r2, #0x16]          ; 02253804 f621d2e1
	asr      sl, r1, #0x10            ; 02253808 41a8a0e1
	cmp      sl, #4                   ; 0225380C 04005ae3
	strh     r2, [r0, #0x62]          ; 02253810 b226c0e1
	ldr      r2, [pc, #0x424]         ; 02253814 24249fe5
	blt      .loc_022537E0            ; 02253818 f0ffffba
	mov      r0, #0x114               ; 0225381C 450fa0e3
	mla      sl, r5, r0, r2           ; 02253820 95202ae0
	ldr      r1, [sb]                 ; 02253824 001099e5
	ldrsh    r0, [r1, #0x14]          ; 02253828 f401d1e1
	strh     r0, [sl, #0x6a]          ; 0225382C ba06cae1
	ldrb     r0, [r7, #0x2f]          ; 02253830 2f00d7e5
	strb     r0, [sl, #0x70]          ; 02253834 7000cae5
	ldr      r0, [sb]                 ; 02253838 000099e5
	ldrsb    r0, [r0, #3]             ; 0225383C d300d0e1
	strb     r0, [sl, #0x71]          ; 02253840 7100cae5
	ldr      r0, [sb]                 ; 02253844 000099e5
	ldrsb    r0, [r0, #2]             ; 02253848 d200d0e1
	strb     r0, [sl, #0x73]          ; 0225384C 7300cae5
	ldrsb    r0, [r7, #0x2e]          ; 02253850 de02d7e1
	strb     r0, [sl, #0x6e]          ; 02253854 6e00cae5
	ldrsh    r0, [r7, #0x18]          ; 02253858 f801d7e1
	bl       FloatFromS32             ; 0225385C 1341f7eb
	ldrsh    r2, [r6]                 ; 02253860 f020d6e1
	add      r1, sp, #0               ; 02253864 00108de2
	ldr      r1, [r1, r2, lsl #2]     ; 02253868 021191e7
	bl       FloatMul                 ; 0225386C 9943f7eb
	str      r0, [sl, #0x90]          ; 02253870 90008ae5
	ldrsh    r0, [r7, #0x1a]          ; 02253874 fa01d7e1
	bl       FloatFromS32             ; 02253878 0c41f7eb
	ldrsh    r2, [r6]                 ; 0225387C f020d6e1
	add      r1, sp, #0               ; 02253880 00108de2
	ldr      r1, [r1, r2, lsl #2]     ; 02253884 021191e7
	bl       FloatMul                 ; 02253888 9243f7eb
	str      r0, [sl, #0x94]          ; 0225388C 94008ae5
	ldrsh    r0, [r7, #0x1c]          ; 02253890 fc01d7e1
	bl       FloatFromS32             ; 02253894 0541f7eb
	ldrsh    r2, [r6]                 ; 02253898 f020d6e1
	add      r1, sp, #0               ; 0225389C 00108de2
	ldr      r1, [r1, r2, lsl #2]     ; 022538A0 021191e7
	bl       FloatMul                 ; 022538A4 8b43f7eb
	str      r0, [sl, #0x98]          ; 022538A8 98008ae5
	mov      r1, #0                   ; 022538AC 0010a0e3
	str      r1, [sl, #0x9c]          ; 022538B0 9c108ae5
	str      r1, [sl, #0xa0]          ; 022538B4 a0108ae5
	strh     r1, [sl, #0xaa]          ; 022538B8 ba1acae1
	strh     r1, [sl, #0xac]          ; 022538BC bc1acae1
	ldr      r2, [sb]                 ; 022538C0 002099e5
	ldr      r2, [r2, #0x2c]          ; 022538C4 2c2092e5
	ldrsb    r2, [r2, #2]             ; 022538C8 d220d2e1
	strb     r2, [sl, #0xae]          ; 022538CC ae20cae5
	ldr      r2, [sb]                 ; 022538D0 002099e5
	ldr      r2, [r2, #0x2c]          ; 022538D4 2c2092e5
	ldrsb    r2, [r2, #3]             ; 022538D8 d320d2e1
	strb     r2, [sl, #0xaf]          ; 022538DC af20cae5
	ldr      r2, [sb]                 ; 022538E0 002099e5
	ldr      r2, [r2, #0x2c]          ; 022538E4 2c2092e5
	ldrsb    r2, [r2]                 ; 022538E8 d020d2e1
	strb     r2, [sl, #0xb0]          ; 022538EC b020cae5
	ldr      r2, [sb]                 ; 022538F0 002099e5
	ldr      r2, [r2, #0x2c]          ; 022538F4 2c2092e5
	ldrsb    r2, [r2, #1]             ; 022538F8 d120d2e1
	strb     r2, [sl, #0xb1]          ; 022538FC b120cae5
	strb     r1, [sl, #0x7b]          ; 02253900 7b10cae5
	strh     r1, [sl, #0x6c]          ; 02253904 bc16cae1
	ldr      r2, [sl, #0x90]          ; 02253908 90209ae5
	str      r2, [sl, #0x84]          ; 0225390C 84208ae5
	ldr      r2, [sl, #0x94]          ; 02253910 94209ae5
	str      r2, [sl, #0x88]          ; 02253914 88208ae5
	str      r0, [sl, #0x8c]          ; 02253918 8c008ae5
	strh     r1, [sl, #0xa4]          ; 0225391C b41acae1
	strh     r1, [sl, #0xa6]          ; 02253920 b61acae1
	strh     r1, [sl, #0xa8]          ; 02253924 b81acae1
	strb     r1, [sl, #0x74]          ; 02253928 7410cae5
	strb     r5, [sl, #0x76]          ; 0225392C 7650cae5
	strb     r8, [sl, #0x77]          ; 02253930 7780cae5
	strh     r8, [sl, #0x60]          ; 02253934 b086cae1
	strb     r1, [sl, #0x78]          ; 02253938 7810cae5
	strb     r1, [sl, #0x79]          ; 0225393C 7910cae5
	strb     r1, [sl, #0x7a]          ; 02253940 7a10cae5
	strh     r1, [sl, #0x7e]          ; 02253944 be17cae1
	bl       #0x2266e40               ; 02253948 3c4d00eb
	cmp      r0, #0                   ; 0225394C 000050e3
	strhne   r5, [r4, #0x80]          ; 02253950 b058c411
	addeq    r0, r5, #3               ; 02253954 03008502
	strheq   r0, [r4, #0x80]          ; 02253958 b008c401
	ldrsh    r1, [r7, #0x30]          ; 0225395C f013d7e1
	ldrsh    r2, [r7, #0x32]          ; 02253960 f223d7e1
	mov      r0, r4                   ; 02253964 0400a0e1
	bl       UnitAddEquipment         ; 02253968 23fcffeb
.loc_0225396C:
	add      r0, r5, #1               ; 0225396C 010085e2
	lsl      r0, r0, #0x10            ; 02253970 0008a0e1
	asr      r5, r0, #0x10            ; 02253974 4058a0e1
	cmp      r5, #3                   ; 02253978 030055e3
	add      r7, r7, #0x34            ; 0225397C 347087e2
	blt      .loc_022536DC            ; 02253980 55ffffba
	mov      sb, #6                   ; 02253984 0690a0e3
.loc_02253988:
	ldrsh    r0, [r7]                 ; 02253988 f000d7e1
	cmp      r0, #0                   ; 0225398C 000050e3
	bgt      .loc_022539C8            ; 02253990 0c0000ca
	ldr      r0, [pc, #0x2a4]         ; 02253994 a4029fe5
	mov      r1, #0x114               ; 02253998 451fa0e3
	smlabb   r1, sb, r1, r0           ; 0225399C 890101e1
	mvn      r2, #0                   ; 022539A0 0020e0e3
	strh     r2, [r1, #0x28]          ; 022539A4 b822c1e1
	add      r0, r2, #0x10000         ; 022539A8 010882e2
	strh     r0, [r1, #0x2a]          ; 022539AC ba02c1e1
	strh     r0, [r1, #0x2c]          ; 022539B0 bc02c1e1
	strh     r0, [r1, #0x2e]          ; 022539B4 be02c1e1
	strh     r0, [r1, #0x30]          ; 022539B8 b003c1e1
	strh     r2, [r1, #0x60]          ; 022539BC b026c1e1
	strb     r2, [r1, #0x6e]          ; 022539C0 6e20c1e5
	b        .loc_02253C1C            ; 022539C4 940000ea
.loc_022539C8:
	bl       SpeciesGetInfo           ; 022539C8 8263f9eb
	mov      r1, #0x114               ; 022539CC 451fa0e3
	mul      r2, sb, r1               ; 022539D0 990102e0
	ldr      r1, [pc, #0x264]         ; 022539D4 64129fe5
	mov      r5, #0                   ; 022539D8 0050a0e3
	str      r5, [r1, r2]             ; 022539DC 025081e7
	add      r8, r1, r2               ; 022539E0 028081e0
	mov      sl, r0                   ; 022539E4 00a0a0e1
	str      r5, [r8, #4]             ; 022539E8 045088e5
	sub      r4, r5, #1               ; 022539EC 014045e2
	str      r4, [r8, #8]             ; 022539F0 084088e5
	add      r0, r8, #0xc             ; 022539F4 0c0088e2
	add      r1, r7, #2               ; 022539F8 021087e2
	bl       Strcpy                   ; 022539FC 8e1cf7eb
	str      r5, [r8, #0x20]          ; 02253A00 205088e5
	str      r5, [r8, #0x24]          ; 02253A04 245088e5
	ldrsh    r0, [r7]                 ; 02253A08 f000d7e1
	strh     r0, [r8, #0x28]          ; 02253A0C b802c8e1
	ldr      r0, [sl, #4]             ; 02253A10 04009ae5
	ldrsh    r0, [r0, #4]             ; 02253A14 f400d0e1
	strh     r0, [r8, #0x2a]          ; 02253A18 ba02c8e1
	ldr      r0, [sl, #4]             ; 02253A1C 04009ae5
	ldrsh    r0, [r0, #6]             ; 02253A20 f600d0e1
	strh     r0, [r8, #0x2c]          ; 02253A24 bc02c8e1
	ldr      r0, [sl, #4]             ; 02253A28 04009ae5
	ldrsh    r0, [r0]                 ; 02253A2C f000d0e1
	strh     r0, [r8, #0x2e]          ; 02253A30 be02c8e1
	ldr      r0, [sl, #4]             ; 02253A34 04009ae5
	ldrsh    r0, [r0, #8]             ; 02253A38 f800d0e1
	strh     r0, [r8, #0x30]          ; 02253A3C b003c8e1
	ldrsh    r0, [r7, #0x16]          ; 02253A40 f601d7e1
	strh     r0, [r8, #0x32]          ; 02253A44 b203c8e1
	ldr      r0, [r7, #0x20]          ; 02253A48 200097e5
	bl       FloatFromS32             ; 02253A4C 9740f7eb
	ldrsh    r2, [r6, #2]             ; 02253A50 f220d6e1
	add      r1, sp, #0               ; 02253A54 00108de2
	ldr      r1, [r1, r2, lsl #2]     ; 02253A58 021191e7
	bl       FloatMul                 ; 02253A5C 1d43f7eb
	bl       FloatToS32               ; 02253A60 3c42f7eb
	str      r0, [r8, #0x34]          ; 02253A64 340088e5
	str      r0, [r8, #0x38]          ; 02253A68 380088e5
	ldrsh    r0, [r7, #0x24]          ; 02253A6C f402d7e1
	bl       FloatFromS32             ; 02253A70 8e40f7eb
	ldrsh    r2, [r6, #2]             ; 02253A74 f220d6e1
	add      r1, sp, #0               ; 02253A78 00108de2
	ldr      r1, [r1, r2, lsl #2]     ; 02253A7C 021191e7
	bl       FloatMul                 ; 02253A80 1443f7eb
	bl       FloatToS32               ; 02253A84 3342f7eb
	strh     r0, [r8, #0x3c]          ; 02253A88 bc03c8e1
	ldrsh    r0, [r8, #0x3c]          ; 02253A8C fc03d8e1
	strh     r0, [r8, #0x3e]          ; 02253A90 be03c8e1
.loc_02253A94:
	add      r0, r7, r5, lsl #1       ; 02253A94 850087e0
	ldrsh    r1, [r0, #0x26]          ; 02253A98 f612d0e1
	add      r2, r8, r5, lsl #1       ; 02253A9C 852088e0
	add      r0, r5, #1               ; 02253AA0 010085e2
	strh     r1, [r2, #0x40]          ; 02253AA4 b014c2e1
	strh     r4, [r2, #0x48]          ; 02253AA8 b844c2e1
	ldr      r1, [sl]                 ; 02253AAC 00109ae5
	lsl      r0, r0, #0x10            ; 02253AB0 0008a0e1
	add      r1, r1, r5, lsl #1       ; 02253AB4 851081e0
	ldrsh    r1, [r1, #0x16]          ; 02253AB8 f611d1e1
	asr      r5, r0, #0x10            ; 02253ABC 4058a0e1
	cmp      r5, #4                   ; 02253AC0 040055e3
	strh     r1, [r2, #0x62]          ; 02253AC4 b216c2e1
	ldr      r2, [pc, #0x170]         ; 02253AC8 70219fe5
	blt      .loc_02253A94            ; 02253ACC f0ffffba
	mov      r0, #0x114               ; 02253AD0 450fa0e3
	mla      r5, sb, r0, r2           ; 02253AD4 992025e0
	ldr      r1, [sl]                 ; 02253AD8 00109ae5
	ldrsh    r0, [r1, #0x14]          ; 02253ADC f401d1e1
	strh     r0, [r5, #0x6a]          ; 02253AE0 ba06c5e1
	ldrb     r0, [r7, #0x2f]          ; 02253AE4 2f00d7e5
	strb     r0, [r5, #0x70]          ; 02253AE8 7000c5e5
	ldr      r0, [sl]                 ; 02253AEC 00009ae5
	ldrsb    r0, [r0, #3]             ; 02253AF0 d300d0e1
	strb     r0, [r5, #0x71]          ; 02253AF4 7100c5e5
	ldr      r0, [sl]                 ; 02253AF8 00009ae5
	ldrsb    r0, [r0, #2]             ; 02253AFC d200d0e1
	strb     r0, [r5, #0x73]          ; 02253B00 7300c5e5
	ldrsb    r0, [r7, #0x2e]          ; 02253B04 de02d7e1
	rsb      r0, r0, #4               ; 02253B08 040060e2
	strb     r0, [r5, #0x6e]          ; 02253B0C 6e00c5e5
	ldrsh    r0, [r7, #0x18]          ; 02253B10 f801d7e1
	bl       FloatFromS32             ; 02253B14 6540f7eb
	ldrsh    r1, [r6, #2]             ; 02253B18 f210d6e1
	add      fp, sp, #0               ; 02253B1C 00b08de2
	ldr      r1, [fp, r1, lsl #2]     ; 02253B20 01119be7
	bl       FloatMul                 ; 02253B24 eb42f7eb
	str      r0, [r5, #0x90]          ; 02253B28 900085e5
	ldrsh    r0, [r7, #0x1a]          ; 02253B2C fa01d7e1
	bl       FloatFromS32             ; 02253B30 5e40f7eb
	ldrsh    r1, [r6, #2]             ; 02253B34 f210d6e1
	ldr      r1, [fp, r1, lsl #2]     ; 02253B38 01119be7
	bl       FloatMul                 ; 02253B3C e542f7eb
	str      r0, [r5, #0x94]          ; 02253B40 940085e5
	ldrsh    r0, [r7, #0x1c]          ; 02253B44 fc01d7e1
	bl       FloatFromS32             ; 02253B48 5840f7eb
	ldrsh    r1, [r6, #2]             ; 02253B4C f210d6e1
	ldr      r1, [fp, r1, lsl #2]     ; 02253B50 01119be7
	bl       FloatMul                 ; 02253B54 df42f7eb
	str      r0, [r5, #0x98]          ; 02253B58 980085e5
	mov      r1, #0                   ; 02253B5C 0010a0e3
	str      r1, [r5, #0x9c]          ; 02253B60 9c1085e5
	str      r1, [r5, #0xa0]          ; 02253B64 a01085e5
	strh     r1, [r5, #0xaa]          ; 02253B68 ba1ac5e1
	strh     r1, [r5, #0xac]          ; 02253B6C bc1ac5e1
	ldr      r2, [sl]                 ; 02253B70 00209ae5
	ldr      r2, [r2, #0x2c]          ; 02253B74 2c2092e5
	ldrsb    r2, [r2, #2]             ; 02253B78 d220d2e1
	strb     r2, [r5, #0xae]          ; 02253B7C ae20c5e5
	ldr      r2, [sl]                 ; 02253B80 00209ae5
	ldr      r2, [r2, #0x2c]          ; 02253B84 2c2092e5
	ldrsb    r2, [r2, #3]             ; 02253B88 d320d2e1
	strb     r2, [r5, #0xaf]          ; 02253B8C af20c5e5
	ldr      r2, [sl]                 ; 02253B90 00209ae5
	ldr      r2, [r2, #0x2c]          ; 02253B94 2c2092e5
	ldrsb    r2, [r2]                 ; 02253B98 d020d2e1
	strb     r2, [r5, #0xb0]          ; 02253B9C b020c5e5
	ldr      r2, [sl]                 ; 02253BA0 00209ae5
	ldr      r2, [r2, #0x2c]          ; 02253BA4 2c2092e5
	ldrsb    r2, [r2, #1]             ; 02253BA8 d120d2e1
	strb     r2, [r5, #0xb1]          ; 02253BAC b120c5e5
	strb     r1, [r5, #0x7b]          ; 02253BB0 7b10c5e5
	strh     r1, [r5, #0x6c]          ; 02253BB4 bc16c5e1
	ldr      r2, [r5, #0x90]          ; 02253BB8 902095e5
	str      r2, [r5, #0x84]          ; 02253BBC 842085e5
	ldr      r2, [r5, #0x94]          ; 02253BC0 942095e5
	str      r2, [r5, #0x88]          ; 02253BC4 882085e5
	str      r0, [r5, #0x8c]          ; 02253BC8 8c0085e5
	strh     r1, [r5, #0xa4]          ; 02253BCC b41ac5e1
	strh     r1, [r5, #0xa6]          ; 02253BD0 b61ac5e1
	strh     r1, [r5, #0xa8]          ; 02253BD4 b81ac5e1
	strb     r1, [r5, #0x74]          ; 02253BD8 7410c5e5
	strb     sb, [r5, #0x76]          ; 02253BDC 7690c5e5
	strb     r4, [r5, #0x77]          ; 02253BE0 7740c5e5
	strh     r4, [r5, #0x60]          ; 02253BE4 b046c5e1
	strb     r1, [r5, #0x78]          ; 02253BE8 7810c5e5
	strb     r1, [r5, #0x79]          ; 02253BEC 7910c5e5
	strb     r1, [r5, #0x7a]          ; 02253BF0 7a10c5e5
	strh     r1, [r5, #0x7e]          ; 02253BF4 be17c5e1
	bl       #0x2266e40               ; 02253BF8 904c00eb
	cmp      r0, #0                   ; 02253BFC 000050e3
	addne    r0, sb, #3               ; 02253C00 03008912
	strhne   r0, [r8, #0x80]          ; 02253C04 b008c811
	strheq   sb, [r8, #0x80]          ; 02253C08 b098c801
	ldrsh    r1, [r7, #0x30]          ; 02253C0C f013d7e1
	ldrsh    r2, [r7, #0x32]          ; 02253C10 f223d7e1
	mov      r0, r8                   ; 02253C14 0800a0e1
	bl       UnitAddEquipment         ; 02253C18 77fbffeb
.loc_02253C1C:
	add      r0, sb, #1               ; 02253C1C 010089e2
	lsl      r0, r0, #0x10            ; 02253C20 0008a0e1
	asr      sb, r0, #0x10            ; 02253C24 4098a0e1
	cmp      sb, #9                   ; 02253C28 090059e3
	add      r7, r7, #0x34            ; 02253C2C 347087e2
	blt      .loc_02253988            ; 02253C30 54ffffba
	add      sp, sp, #0x10            ; 02253C34 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02253C38 f88fbde8
	.word    0x0225F2B4          ; 02253C3C
	.word    0x0225FB7C          ; 02253C40


BattleSub_02253C44::
; Leaf function (calls nothing)
; arm at 0x02253C44, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02253C44 08009fe5
	mov      r1, #0                   ; 02253C48 0010a0e3
	str      r1, [r0]                 ; 02253C4C 001080e5
	bx       lr                       ; 02253C50 1eff2fe1
	.word    0x0225FADC          ; 02253C54


AiChooseAction::
; Uses multiply instructions
; Contains a loop
; arm at 0x02253C58, 0x144 bytes
; calls: TurnGetCurrentUnit, AiCheckFlee, BattleRandom, AiChooseTarget
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02253C58 f0412de9
	mov      r8, r0                   ; 02253C5C 0080a0e1
	bl       TurnGetCurrentUnit       ; 02253C60 33baffeb
	mov      r4, r0                   ; 02253C64 0040a0e1
	mov      r0, #0x114               ; 02253C68 450fa0e3
	mul      r6, r4, r0               ; 02253C6C 940006e0
	ldr      r0, [pc, #0x114]         ; 02253C70 14019fe5
	ldr      r0, [r0, r6]             ; 02253C74 060090e7
	bl       EnemyGetRecord           ; 02253C78 0c63f9eb
	ldrb     r1, [r0, #0x34]          ; 02253C7C 3410d0e5
	mov      r0, r4                   ; 02253C80 0400a0e1
	bl       AiCheckFlee              ; 02253C84 970000eb
	cmp      r0, #0                   ; 02253C88 000050e3
	movne    r0, #8                   ; 02253C8C 0800a013
	strhne   r0, [r8]                 ; 02253C90 b000c811
	popne    {r4, r5, r6, r7, r8, pc} ; 02253C94 f081bd18
	ldr      r0, [pc, #0xf0]          ; 02253C98 f0009fe5
	mov      r5, #0                   ; 02253C9C 0050a0e3
	add      r7, r0, r6               ; 02253CA0 067080e0
.loc_02253CA4:
	mov      r4, #0                   ; 02253CA4 0040a0e3
	bl       BattleRandom             ; 02253CA8 d6efffeb
	ldr      r3, [pc, #0xe0]          ; 02253CAC e0309fe5
	lsr      r1, r0, #0x1f            ; 02253CB0 a01fa0e1
	smull    r2, ip, r3, r0           ; 02253CB4 9320cce0
	add      ip, r1, ip, asr #5       ; 02253CB8 ccc281e0
	mov      r3, #0x64                ; 02253CBC 6430a0e3
	smull    r1, r2, r3, ip           ; 02253CC0 931cc2e0
	sub      ip, r0, r1               ; 02253CC4 01c040e0
	lsl      r0, ip, #0x10            ; 02253CC8 0c08a0e1
	mov      r1, r4                   ; 02253CCC 0410a0e1
	asr      r2, r0, #0x10            ; 02253CD0 4028a0e1
.loc_02253CD4:
	add      r0, r7, r1, lsl #1       ; 02253CD4 810087e0
	ldrsh    r0, [r0, #0x50]          ; 02253CD8 f005d0e1
	add      r0, r4, r0               ; 02253CDC 000084e0
	lsl      r0, r0, #0x10            ; 02253CE0 0008a0e1
	cmp      r2, r0, asr #16          ; 02253CE4 400852e1
	asr      r4, r0, #0x10            ; 02253CE8 4048a0e1
	blt      .loc_02253D04            ; 02253CEC 040000ba
	add      r0, r1, #1               ; 02253CF0 010081e2
	lsl      r0, r0, #0x10            ; 02253CF4 0008a0e1
	asr      r1, r0, #0x10            ; 02253CF8 4018a0e1
	cmp      r1, #4                   ; 02253CFC 040051e3
	blt      .loc_02253CD4            ; 02253D00 f3ffffba
.loc_02253D04:
	mov      r4, #1                   ; 02253D04 0140a0e3
	strh     r4, [r8]                 ; 02253D08 b040c8e1
	add      r0, r7, r1, lsl #1       ; 02253D0C 810087e0
	ldrsh    r0, [r0, #0x40]          ; 02253D10 f004d0e1
	strh     r0, [r8, #2]             ; 02253D14 b200c8e1
	bl       SkillGetRecord           ; 02253D18 c262f9eb
	ldr      r0, [r0]                 ; 02253D1C 000090e5
	ldrsh    r1, [r8, #2]             ; 02253D20 f210d8e1
	ldrsb    r0, [r0, #5]             ; 02253D24 d500d0e1
	cmp      r0, #0                   ; 02253D28 000050e3
	bne      .loc_02253D40            ; 02253D2C 0300001a
	mov      r2, #0                   ; 02253D30 0020a0e3
	mov      r3, r2                   ; 02253D34 0230a0e1
	add      r0, r8, #6               ; 02253D38 060088e2
	b        .loc_02253D4C            ; 02253D3C 020000ea
.loc_02253D40:
	mov      r2, r4                   ; 02253D40 0420a0e1
	add      r0, r8, #6               ; 02253D44 060088e2
	mov      r3, #0                   ; 02253D48 0030a0e3
.loc_02253D4C:
	bl       AiChooseTarget           ; 02253D4C 120000eb
	cmp      r0, #0                   ; 02253D50 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 02253D54 f081bd18
	add      r0, r5, #1               ; 02253D58 010085e2
	lsl      r0, r0, #0x10            ; 02253D5C 0008a0e1
	asr      r5, r0, #0x10            ; 02253D60 4058a0e1
	cmp      r5, #0x32                ; 02253D64 320055e3
	ble      .loc_02253CA4            ; 02253D68 cdffffda
	mov      r1, #0x100               ; 02253D6C 011ca0e3
	ldr      r0, [pc, #0x20]          ; 02253D70 20009fe5
	strh     r1, [r8]                 ; 02253D74 b010c8e1
	ldrsb    r0, [r0, r6]             ; 02253D78 d60090e1
	mov      r1, #1                   ; 02253D7C 0110a0e3
	lsl      r0, r1, r0               ; 02253D80 1100a0e1
	strb     r0, [r8, #6]             ; 02253D84 0600c8e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02253D88 f081bde8
	.word    0x0225FB84          ; 02253D8C
	.word    0x0225FB7C          ; 02253D90
	.word    0x51EB851F          ; 02253D94
	.word    0x0225FBEA          ; 02253D98


AiChooseTarget::
; Contains a loop
; arm at 0x02253D9C, 0x14C bytes
; calls: SkillGetTargets, BattleGetTargets, SkillHitsAll, BattleRandom
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02253D9C f0472de9
	sub      sp, sp, #8               ; 02253DA0 08d04de2
	mov      sb, r1                   ; 02253DA4 0190a0e1
	mov      sl, r0                   ; 02253DA8 00a0a0e1
	mov      r0, sb                   ; 02253DAC 0900a0e1
	mov      r6, r2                   ; 02253DB0 0260a0e1
	mov      r8, r3                   ; 02253DB4 0380a0e1
	add      r4, sp, #0               ; 02253DB8 00408de2
	bl       SkillGetTargets          ; 02253DBC 6fabffeb
	mov      r5, #0                   ; 02253DC0 0050a0e3
	mov      r7, r0                   ; 02253DC4 0070a0e1
	mov      r0, r6                   ; 02253DC8 0600a0e1
	mov      r1, r5                   ; 02253DCC 0510a0e1
	bl       BattleGetTargets         ; 02253DD0 87f1ffeb
	mov      r6, r0                   ; 02253DD4 0060a0e1
	add      r0, sp, #0               ; 02253DD8 00008de2
	mov      r1, r5                   ; 02253DDC 0510a0e1
	mov      r2, #5                   ; 02253DE0 0520a0e3
	bl       MiCpuFill8               ; 02253DE4 67d0f6eb
	mov      r0, sb                   ; 02253DE8 0900a0e1
	bl       SkillHitsAll             ; 02253DEC 7fabffeb
	cmp      r0, #0                   ; 02253DF0 000050e3
	beq      .loc_02253E10            ; 02253DF4 0500000a
	tst      r7, r6                   ; 02253DF8 060017e1
	movne    r0, #1                   ; 02253DFC 0100a013
	add      sp, sp, #8               ; 02253E00 08d08de2
	strbne   r7, [sl]                 ; 02253E04 0070ca15
	moveq    r0, r5                   ; 02253E08 0500a001
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02253E0C f087bde8
.loc_02253E10:
	tst      r7, r6                   ; 02253E10 060017e1
	addne    r0, r5, #1               ; 02253E14 01008512
	lslne    r0, r0, #0x10            ; 02253E18 0008a011
	strbne   r7, [sp]                 ; 02253E1C 0070cd15
	asrne    r5, r0, #0x10            ; 02253E20 4058a011
	mov      r1, #0                   ; 02253E24 0010a0e3
.loc_02253E28:
	tst      r7, #1                   ; 02253E28 010017e3
	bne      .loc_02253E60            ; 02253E2C 0b00001a
	asr      r0, r7, #1               ; 02253E30 c700a0e1
	and      r7, r0, #0xff            ; 02253E34 ff7000e2
	tst      r7, r6                   ; 02253E38 060017e1
	addne    r0, r5, #1               ; 02253E3C 01008512
	lslne    r0, r0, #0x10            ; 02253E40 0008a011
	strbne   r7, [r4, r5]             ; 02253E44 0570c417
	asrne    r5, r0, #0x10            ; 02253E48 4058a011
	add      r0, r1, #1               ; 02253E4C 010081e2
	lsl      r0, r0, #0x10            ; 02253E50 0008a0e1
	asr      r1, r0, #0x10            ; 02253E54 4018a0e1
	cmp      r1, #2                   ; 02253E58 020051e3
	blt      .loc_02253E28            ; 02253E5C f1ffffba
.loc_02253E60:
	mov      r0, sb                   ; 02253E60 0900a0e1
	bl       SkillGetTargets          ; 02253E64 45abffeb
	mov      r2, #0                   ; 02253E68 0020a0e3
.loc_02253E6C:
	tst      r0, #0x10                ; 02253E6C 100010e3
	bne      .loc_02253EA4            ; 02253E70 0b00001a
	lsl      r0, r0, #1               ; 02253E74 8000a0e1
	and      r0, r0, #0xff            ; 02253E78 ff0000e2
	tst      r0, r6                   ; 02253E7C 060010e1
	addne    r1, r5, #1               ; 02253E80 01108512
	lslne    r1, r1, #0x10            ; 02253E84 0118a011
	strbne   r0, [r4, r5]             ; 02253E88 0500c417
	asrne    r5, r1, #0x10            ; 02253E8C 4158a011
	add      r1, r2, #1               ; 02253E90 011082e2
	lsl      r1, r1, #0x10            ; 02253E94 0118a0e1
	asr      r2, r1, #0x10            ; 02253E98 4128a0e1
	cmp      r2, #2                   ; 02253E9C 020052e3
	blt      .loc_02253E6C            ; 02253EA0 f1ffffba
.loc_02253EA4:
	cmp      r5, #0                   ; 02253EA4 000055e3
	addeq    sp, sp, #8               ; 02253EA8 08d08d02
	moveq    r0, #0                   ; 02253EAC 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02253EB0 f087bd08
	cmp      r8, #0                   ; 02253EB4 000058e3
	beq      .loc_02253EC4            ; 02253EB8 0100000a
	bl       BattleRandom             ; 02253EBC 51efffeb
	b        .loc_02253ECC            ; 02253EC0 010000ea
.loc_02253EC4:
	mov      r0, #0x1f4               ; 02253EC4 7d0fa0e3
	bl       RandRange                ; 02253EC8 c994f8eb
.loc_02253ECC:
	mov      r1, r5                   ; 02253ECC 0510a0e1
	bl       MathSdivSoft             ; 02253ED0 2440f7eb
	ldrb     r0, [r4, r1]             ; 02253ED4 0100d4e7
	strb     r0, [sl]                 ; 02253ED8 0000cae5
	mov      r0, #1                   ; 02253EDC 0100a0e3
	add      sp, sp, #8               ; 02253EE0 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02253EE4 f087bde8


AiCheckFlee::
; Uses multiply instructions
; arm at 0x02253EE8, 0x90 bytes
; calls: BattleRandom
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02253EE8 08402de9
	cmp      r1, #0                   ; 02253EEC 000051e3
	moveq    r0, #0                   ; 02253EF0 0000a003
	popeq    {r3, pc}                 ; 02253EF4 0880bd08
	mov      r2, #0x114               ; 02253EF8 452fa0e3
	smulbb   lr, r0, r2               ; 02253EFC 80026ee1
	ldr      r0, [pc, #0x60]          ; 02253F00 60009fe5
	ldr      r3, [pc, #0x60]          ; 02253F04 60309fe5
	ldr      r0, [r0, lr]             ; 02253F08 0e0090e7
	ldr      r2, [pc, #0x5c]          ; 02253F0C 5c209fe5
	mul      r1, r0, r1               ; 02253F10 900101e0
	smull    r0, ip, r2, r1           ; 02253F14 9201cce0
	lsr      r0, r1, #0x1f            ; 02253F18 a10fa0e1
	ldr      r1, [r3, lr]             ; 02253F1C 0e1093e7
	add      ip, r0, ip, asr #5       ; 02253F20 ccc280e0
	cmp      ip, r1                   ; 02253F24 01005ce1
	blt      .loc_02253F60            ; 02253F28 0c0000ba
	bl       BattleRandom             ; 02253F2C 35efffeb
	ldr      r3, [pc, #0x3c]          ; 02253F30 3c309fe5
	lsr      r1, r0, #0x1f            ; 02253F34 a01fa0e1
	smull    r2, ip, r3, r0           ; 02253F38 9320cce0
	add      ip, r0, ip               ; 02253F3C 0cc080e0
	add      ip, r1, ip, asr #6       ; 02253F40 4cc381e0
	mov      r3, #0x63                ; 02253F44 6330a0e3
	smull    r1, r2, r3, ip           ; 02253F48 931cc2e0
	sub      ip, r0, r1               ; 02253F4C 01c040e0
	add      r0, ip, #1               ; 02253F50 01008ce2
	cmp      r0, #0x32                ; 02253F54 320050e3
	movle    r0, #1                   ; 02253F58 0100a0d3
	pople    {r3, pc}                 ; 02253F5C 0880bdd8
.loc_02253F60:
	mov      r0, #0                   ; 02253F60 0000a0e3
	pop      {r3, pc}                 ; 02253F64 0880bde8
	.word    0x0225FBB4          ; 02253F68
	.word    0x0225FBB0          ; 02253F6C
	.word    0x51EB851F          ; 02253F70
	.word    0xA57EB503          ; 02253F74


BattleSub_02253F78::
; Leaf function (calls nothing)
; arm at 0x02253F78, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02253F78 08009fe5
	mov      r1, #0x64                ; 02253F7C 6410a0e3
	str      r1, [r0]                 ; 02253F80 001080e5
	bx       lr                       ; 02253F84 1eff2fe1
	.word    0x0225FAE0          ; 02253F88


BattleCommandMenu::
; Uses multiply instructions
; Contains a loop
; arm at 0x02253F8C, 0xEC4 bytes
; calls: TurnGetCurrentUnit, BattleSub_0223CBC4, BattleSub_0223C9C0, BattleSub_0223CCA0, AiAutoBattle, Sub_022424D0, BattleSub_022453AC, BattleSub_0225B7B4 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02253F8C f04f2de9
	sub      sp, sp, #0x14            ; 02253F90 14d04de2
	; ptr 0x0225F2C4
	ldr      r1, [pc, #0xe88]         ; 02253F94 881e9fe5
	mov      sb, r0                   ; 02253F98 0090a0e1
	ldrb     r5, [r1]                 ; 02253F9C 0050d1e5
	ldrb     r4, [r1, #1]             ; 02253FA0 0140d1e5
	ldrb     r3, [r1, #2]             ; 02253FA4 0230d1e5
	ldrb     r2, [r1, #3]             ; 02253FA8 0320d1e5
	ldrb     r0, [r1, #4]             ; 02253FAC 0400d1e5
	strb     r5, [sp, #0xc]           ; 02253FB0 0c50cde5
	strb     r4, [sp, #0xd]           ; 02253FB4 0d40cde5
	strb     r3, [sp, #0xe]           ; 02253FB8 0e30cde5
	strb     r2, [sp, #0xf]           ; 02253FBC 0f20cde5
	strb     r0, [sp, #0x10]          ; 02253FC0 1000cde5
	mov      fp, #0                   ; 02253FC4 00b0a0e3
	mov      r6, #1                   ; 02253FC8 0160a0e3
	add      sl, sp, #0xc             ; 02253FCC 0ca08de2
	bl       TurnGetCurrentUnit       ; 02253FD0 57b9ffeb
	ldr      r4, [pc, #0xe4c]         ; 02253FD4 4c4e9fe5
	ldr      r5, [pc, #0xe4c]         ; 02253FD8 4c5e9fe5
	ldr      r1, [r4]                 ; 02253FDC 001094e5
	mov      r8, r0                   ; 02253FE0 0080a0e1
	cmp      r1, r5                   ; 02253FE4 050051e1
	bgt      .loc_02254174            ; 02253FE8 610000ca
	bge      .loc_02254A90            ; 02253FEC a70200aa
	sub      r0, r5, #0xca            ; 02253FF0 ca0045e2
	cmp      r1, r0                   ; 02253FF4 000051e1
	bgt      .loc_022540DC            ; 02253FF8 370000ca
	cmp      r1, r0                   ; 02253FFC 000051e1
	ldr      r7, [pc, #0xe20]         ; 02254000 207e9fe5
	bge      .loc_022548FC            ; 02254004 3c0200aa
	cmp      r1, #0xca                ; 02254008 ca0051e3
	mov      sl, #0xc8                ; 0225400C c8a0a0e3
	bgt      .loc_02254060            ; 02254010 120000ca
	cmp      r1, #0xca                ; 02254014 ca0051e3
	bge      .loc_02254544            ; 02254018 490100aa
	cmp      r1, #0xc8                ; 0225401C c80051e3
	bgt      .loc_02254048            ; 02254020 080000ca
	bge      .loc_02254460            ; 02254024 0d0100aa
	sub      r0, r1, #0x64            ; 02254028 640041e2
	cmp      r0, #3                   ; 0225402C 030050e3
	addls    pc, pc, r0, lsl #2       ; 02254030 00f18f90
	b        .loc_02254E18            ; 02254034 770300ea
.loc_02254038:
	b        .loc_022542C0            ; 02254038 a00000ea
.loc_0225403C:
	b        .loc_022542F0            ; 0225403C ab0000ea
.loc_02254040:
	b        .loc_022543D4            ; 02254040 e30000ea
.loc_02254044:
	b        .loc_02254414            ; 02254044 f20000ea
.loc_02254048:
	cmp      r1, #0xc9                ; 02254048 c90051e3
	ldr      r4, [pc, #0xddc]         ; 0225404C dc4d9fe5
	mov      r5, #0x64                ; 02254050 6450a0e3
	mov      r6, #0x114               ; 02254054 456fa0e3
	beq      .loc_0225446C            ; 02254058 0301000a
	b        .loc_02254E18            ; 0225405C 6d0300ea
.loc_02254060:
	cmp      r1, #0x12c               ; 02254060 4b0f51e3
	mov      r5, #0x64                ; 02254064 6450a0e3
	bgt      .loc_022540B8            ; 02254068 120000ca
	cmp      r1, #0x12c               ; 0225406C 4b0f51e3
	bge      .loc_0225481C            ; 02254070 e90100aa
	sub      r0, r1, #0xcb            ; 02254074 cb0041e2
	cmp      r0, #0xc                 ; 02254078 0c0050e3
	addls    pc, pc, r0, lsl #2       ; 0225407C 00f18f90
	b        .loc_02254E18            ; 02254080 640300ea
.loc_02254084:
	b        .loc_02254558            ; 02254084 330100ea
.loc_02254088:
	b        .loc_022545F4            ; 02254088 590100ea
.loc_0225408C:
	b        .loc_0225460C            ; 0225408C 5e0100ea
.loc_02254090:
	b        .loc_02254660            ; 02254090 720100ea
.loc_02254094:
	b        .loc_02254668            ; 02254094 730100ea
.loc_02254098:
	b        .loc_02254E18            ; 02254098 5e0300ea
.loc_0225409C:
	b        .loc_02254E18            ; 0225409C 5d0300ea
.loc_022540A0:
	b        .loc_022546C4            ; 022540A0 870100ea
.loc_022540A4:
	b        .loc_022546FC            ; 022540A4 940100ea
.loc_022540A8:
	b        .loc_02254768            ; 022540A8 ae0100ea
.loc_022540AC:
	b        .loc_02254790            ; 022540AC b70100ea
.loc_022540B0:
	b        .loc_022547A8            ; 022540B0 bc0100ea
.loc_022540B4:
	b        .loc_022547BC            ; 022540B4 c00100ea
.loc_022540B8:
	ldr      r0, [pc, #0xd74]         ; 022540B8 740d9fe5
	cmp      r1, r0                   ; 022540BC 000051e1
	bgt      .loc_022540CC            ; 022540C0 010000ca
	beq      .loc_02254824            ; 022540C4 d601000a
	b        .loc_02254E18            ; 022540C8 520300ea
.loc_022540CC:
	add      r0, r0, #1               ; 022540CC 010080e2
	cmp      r1, r0                   ; 022540D0 000051e1
	beq      .loc_02254888            ; 022540D4 eb01000a
	b        .loc_02254E18            ; 022540D8 4e0300ea
.loc_022540DC:
	cmp      r1, #0x1f4               ; 022540DC 7d0f51e3
	ldr      r7, [pc, #0xd40]         ; 022540E0 407d9fe5
	bgt      .loc_02254118            ; 022540E4 0b0000ca
	cmp      r1, #0x1f4               ; 022540E8 7d0f51e3
	bge      .loc_02254994            ; 022540EC 280200aa
	sub      r0, r5, #0xc8            ; 022540F0 c80045e2
	cmp      r1, r0                   ; 022540F4 000051e1
	bgt      .loc_0225410C            ; 022540F8 030000ca
	bge      .loc_02254968            ; 022540FC 190200aa
	cmp      r1, #0x130               ; 02254100 130e51e3
	beq      .loc_0225493C            ; 02254104 0c02000a
	b        .loc_02254E18            ; 02254108 420300ea
.loc_0225410C:
	cmp      r1, #0x190               ; 0225410C 190e51e3
	beq      .loc_02254988            ; 02254110 1c02000a
	b        .loc_02254E18            ; 02254114 3f0300ea
.loc_02254118:
	sub      r0, r5, #3               ; 02254118 030045e2
	cmp      r1, r0                   ; 0225411C 000051e1
	bgt      .loc_0225414C            ; 02254120 090000ca
	ldrge    r0, [pc, #0xd04]         ; 02254124 040d9fa5
	ldrge    sl, [pc, #0xd08]         ; 02254128 08ad9fa5
	movge    r6, #0x114               ; 0225412C 456fa0a3
	bge      .loc_022549E4            ; 02254130 2b0200aa
	sub      r0, r5, #4               ; 02254134 040045e2
	cmp      r1, r0                   ; 02254138 000051e1
	ldr      r5, [pc, #0xcf8]         ; 0225413C f85c9fe5
	mov      r7, #0x114               ; 02254140 457fa0e3
	beq      .loc_022549B0            ; 02254144 1902000a
	b        .loc_02254E18            ; 02254148 320300ea
.loc_0225414C:
	sub      r0, r5, #2               ; 0225414C 020045e2
	cmp      r1, r0                   ; 02254150 000051e1
	mov      r6, #0x64                ; 02254154 6460a0e3
	bgt      .loc_02254168            ; 02254158 020000ca
	cmp      r1, r0                   ; 0225415C 000051e1
	beq      .loc_02254A5C            ; 02254160 3d02000a
	b        .loc_02254E18            ; 02254164 2b0300ea
.loc_02254168:
	cmp      r1, #0x1f8               ; 02254168 7e0f51e3
	beq      .loc_02254A78            ; 0225416C 4102000a
	b        .loc_02254E18            ; 02254170 280300ea
.loc_02254174:
	add      r0, r5, #0x66            ; 02254174 660085e2
	cmp      r1, r0                   ; 02254178 000051e1
	mov      fp, #0x114               ; 0225417C 45bfa0e3
	ldr      sl, [pc, #0xca0]         ; 02254180 a0ac9fe5
	bgt      .loc_0225422C            ; 02254184 280000ca
	cmp      r1, r0                   ; 02254188 000051e1
	mov      r7, #0x64                ; 0225418C 6470a0e3
	bge      .loc_02254BDC            ; 02254190 910200aa
	add      r0, r5, #0x61            ; 02254194 610085e2
	cmp      r1, r0                   ; 02254198 000051e1
	bgt      .loc_022541E4            ; 0225419C 100000ca
	cmp      r1, r0                   ; 022541A0 000051e1
	ldr      sl, [pc, #0xc90]         ; 022541A4 90ac9fe5
	ldr      fp, [pc, #0xc88]         ; 022541A8 88bc9fe5
	bge      .loc_02254B24            ; 022541AC 5c0200aa
	cmp      r1, #0x258               ; 022541B0 960f51e3
	mov      r7, #0x100               ; 022541B4 017ca0e3
	bgt      .loc_022541D4            ; 022541B8 050000ca
	cmp      r1, #0x258               ; 022541BC 960f51e3
	bge      .loc_02254AF8            ; 022541C0 4c0200aa
	add      r0, r5, #1               ; 022541C4 010085e2
	cmp      r1, r0                   ; 022541C8 000051e1
	beq      .loc_02254AA4            ; 022541CC 3402000a
	b        .loc_02254E18            ; 022541D0 100300ea
.loc_022541D4:
	add      r0, r5, #0x60            ; 022541D4 600085e2
	cmp      r1, r0                   ; 022541D8 000051e1
	beq      .loc_02254B14            ; 022541DC 4c02000a
	b        .loc_02254E18            ; 022541E0 0c0300ea
.loc_022541E4:
	cmp      r1, #0x25c               ; 022541E4 970f51e3
	ldr      r2, [pc, #0xc40]         ; 022541E8 402c9fe5
	bgt      .loc_02254208            ; 022541EC 050000ca
	cmp      r1, #0x25c               ; 022541F0 970f51e3
	bge      .loc_02254BA0            ; 022541F4 690200aa
	add      r0, r5, #0x62            ; 022541F8 620085e2
	cmp      r1, r0                   ; 022541FC 000051e1
	beq      .loc_02254B3C            ; 02254200 4d02000a
	b        .loc_02254E18            ; 02254204 030300ea
.loc_02254208:
	add      r0, r5, #0x64            ; 02254208 640085e2
	cmp      r1, r0                   ; 0225420C 000051e1
	bgt      .loc_0225421C            ; 02254210 010000ca
	beq      .loc_02254BB8            ; 02254214 6702000a
	b        .loc_02254E18            ; 02254218 fe0200ea
.loc_0225421C:
	add      r0, r5, #0x65            ; 0225421C 650085e2
	cmp      r1, r0                   ; 02254220 000051e1
	beq      .loc_02254BD4            ; 02254224 6a02000a
	b        .loc_02254E18            ; 02254228 fa0200ea
.loc_0225422C:
	add      r0, r5, #0xc5            ; 0225422C c50085e2
	cmp      r1, r0                   ; 02254230 000051e1
	bgt      .loc_02254278            ; 02254234 0f0000ca
	cmp      r1, r0                   ; 02254238 000051e1
	ldr      sl, [pc, #0xbf8]         ; 0225423C f8ab9fe5
	ldr      fp, [pc, #0xbf0]         ; 02254240 f0bb9fe5
	bge      .loc_02254C80            ; 02254244 8d0200aa
	cmp      r1, #0x2bc               ; 02254248 af0f51e3
	mov      r7, #0x100               ; 0225424C 017ca0e3
	bgt      .loc_02254268            ; 02254250 040000ca
	cmp      r1, #0x2bc               ; 02254254 af0f51e3
	bge      .loc_02254C40            ; 02254258 780200aa
	cmp      r1, #0x260               ; 0225425C 260e51e3
	beq      .loc_02254BEC            ; 02254260 6102000a
	b        .loc_02254E18            ; 02254264 eb0200ea
.loc_02254268:
	add      r0, r5, #0xc4            ; 02254268 c40085e2
	cmp      r1, r0                   ; 0225426C 000051e1
	beq      .loc_02254C68            ; 02254270 7c02000a
	b        .loc_02254E18            ; 02254274 e70200ea
.loc_02254278:
	cmp      r1, #0x2c0               ; 02254278 0b0d51e3
	ldr      r6, [pc, #0xbb8]         ; 0225427C b86b9fe5
	bgt      .loc_0225429C            ; 02254280 050000ca
	cmp      r1, #0x2c0               ; 02254284 0b0d51e3
	bge      .loc_02254D30            ; 02254288 a80200aa
	add      r0, r5, #0xc6            ; 0225428C c60085e2
	cmp      r1, r0                   ; 02254290 000051e1
	beq      .loc_02254CF0            ; 02254294 9502000a
	b        .loc_02254E18            ; 02254298 de0200ea
.loc_0225429C:
	add      r0, r5, #0xc8            ; 0225429C c80085e2
	cmp      r1, r0                   ; 022542A0 000051e1
	bgt      .loc_022542B0            ; 022542A4 010000ca
	beq      .loc_02254DDC            ; 022542A8 cb02000a
	b        .loc_02254E18            ; 022542AC d90200ea
.loc_022542B0:
	add      r0, r5, #0xcd            ; 022542B0 cd0085e2
	cmp      r1, r0                   ; 022542B4 000051e1
	beq      .loc_02254DFC            ; 022542B8 cf02000a
	b        .loc_02254E18            ; 022542BC d50200ea
.loc_022542C0:
	ldr      r7, [pc, #0xb70]         ; 022542C0 707b9fe5
	mov      r6, #0x114               ; 022542C4 456fa0e3
	bl       BattleSub_0223CBC4       ; 022542C8 3da2ffeb
	cmp      r0, #0                   ; 022542CC 000050e3
	bne      .loc_02254E18            ; 022542D0 d002001a
	mov      r0, r8                   ; 022542D4 0800a0e1
	bl       BattleSub_0223C9C0       ; 022542D8 b8a1ffeb
	smulbb   r0, r8, r6               ; 022542DC 880660e1
	rsb      r1, r5, #0x1f8           ; 022542E0 7e1f65e2
	strb     r1, [r7, r0]             ; 022542E4 0010c7e7
	strb     r1, [sb, #0xa]           ; 022542E8 0a10c9e5
	b        .loc_02254D24            ; 022542EC 8c0200ea
.loc_022542F0:
	ldr      fp, [pc, #0xb38]         ; 022542F0 38bb9fe5
	mov      r5, #0x100               ; 022542F4 015ca0e3
	bl       BattleSub_0223CCA0       ; 022542F8 68a2ffeb
	lsl      r0, r0, #0x10            ; 022542FC 0008a0e1
	lsr      r0, r0, #0x10            ; 02254300 2008a0e1
	cmp      r0, #6                   ; 02254304 060050e3
	addls    pc, pc, r0, lsl #2       ; 02254308 00f18f90
	b        .loc_022543A8            ; 0225430C 250000ea
.loc_02254310:
	b        .loc_02254358            ; 02254310 100000ea
.loc_02254314:
	b        .loc_02254374            ; 02254314 160000ea
.loc_02254318:
	b        .loc_02254364            ; 02254318 110000ea
.loc_0225431C:
	b        .loc_02254390            ; 0225431C 1b0000ea
.loc_02254320:
	b        .loc_0225433C            ; 02254320 050000ea
.loc_02254324:
	b        .loc_0225432C            ; 02254324 000000ea
.loc_02254328:
	b        .loc_02254398            ; 02254328 1a0000ea
.loc_0225432C:
	mov      r0, #8                   ; 0225432C 0800a0e3
	strh     r0, [sb]                 ; 02254330 b000c9e1
	mov      r1, #0x190               ; 02254334 191ea0e3
	b        .loc_0225439C            ; 02254338 170000ea
.loc_0225433C:
	mov      r0, r8                   ; 0225433C 0800a0e1
	bl       AiAutoBattle             ; 02254340 c40a00eb
	mov      r0, #0                   ; 02254344 0000a0e3
	bl       Sub_022424D0             ; 02254348 60b8ffeb
	mov      r0, #0xd5                ; 0225434C d500a0e3
.loc_02254350:
	str      r0, [r4]                 ; 02254350 000084e5
	b        .loc_022543A8            ; 02254354 130000ea
.loc_02254358:
	strh     r6, [sb]                 ; 02254358 b060c9e1
	str      sl, [r4]                 ; 0225435C 00a084e5
	b        .loc_022543A8            ; 02254360 100000ea
.loc_02254364:
	mov      r0, #4                   ; 02254364 0400a0e3
	strh     r0, [sb]                 ; 02254368 b000c9e1
	mov      r0, #0x12c               ; 0225436C 4b0fa0e3
	b        .loc_02254350            ; 02254370 f6ffffea
.loc_02254374:
	mov      r0, #0                   ; 02254374 0000a0e3
	strh     r5, [sb]                 ; 02254378 b050c9e1
	bl       Sub_022424D0             ; 0225437C 53b8ffeb
	mov      r0, #3                   ; 02254380 0300a0e3
	bl       BattleSub_022453AC       ; 02254384 08c4ffeb
	mov      r0, #0x1f4               ; 02254388 7d0fa0e3
	b        .loc_02254350            ; 0225438C efffffea
.loc_02254390:
	mov      r1, #0x258               ; 02254390 961fa0e3
	b        .loc_0225439C            ; 02254394 000000ea
.loc_02254398:
	mov      r1, #0x2bc               ; 02254398 af1fa0e3
.loc_0225439C:
	mov      r0, #0                   ; 0225439C 0000a0e3
	str      r1, [r4]                 ; 022543A0 001084e5
	bl       Sub_022424D0             ; 022543A4 49b8ffeb
.loc_022543A8:
	ldr      r0, [fp]                 ; 022543A8 00009be5
	cmp      r0, #0                   ; 022543AC 000050e3
	beq      .loc_02254E18            ; 022543B0 9802000a
	bl       BattleSub_0225B7B4       ; 022543B4 fe1c00eb
	cmp      r0, #0                   ; 022543B8 000050e3
	beq      .loc_02254E18            ; 022543BC 9502000a
	mov      r1, #0x66                ; 022543C0 6610a0e3
	mov      r0, #1                   ; 022543C4 0100a0e3
	str      r1, [r7]                 ; 022543C8 001087e5
	bl       BattleSub_0223CCC4       ; 022543CC 3ca2ffeb
	b        .loc_02254E18            ; 022543D0 900200ea
.loc_022543D4:
	mov      r4, #0x100               ; 022543D4 014ca0e3
	bl       BattleSub_0223CBE8       ; 022543D8 02a2ffeb
	cmp      r0, #0                   ; 022543DC 000050e3
	bne      .loc_022543F0            ; 022543E0 0200001a
	bl       BattleSub_0223CBC4       ; 022543E4 f6a1ffeb
	cmp      r0, #0                   ; 022543E8 000050e3
	bne      .loc_02254E18            ; 022543EC 8902001a
.loc_022543F0:
	mov      r0, #0                   ; 022543F0 0000a0e3
	strh     r4, [sb]                 ; 022543F4 b040c9e1
	bl       Sub_022424D0             ; 022543F8 34b8ffeb
	mov      r0, #3                   ; 022543FC 0300a0e3
	bl       BattleSub_022453AC       ; 02254400 e9c3ffeb
.loc_02254404:
	ldr      r0, [r7]                 ; 02254404 000097e5
	add      r0, r0, #1               ; 02254408 010080e2
.loc_0225440C:
	str      r0, [r7]                 ; 0225440C 000087e5
	b        .loc_02254E18            ; 02254410 800200ea
.loc_02254414:
	ldr      r7, [pc, #0xa20]         ; 02254414 207a9fe5
	ldr      r5, [pc, #0xa18]         ; 02254418 185a9fe5
	mov      r4, #0x114               ; 0225441C 454fa0e3
	bl       BattleSub_0223CBC4       ; 02254420 e7a1ffeb
	cmp      r0, #0                   ; 02254424 000050e3
	bne      .loc_02254E18            ; 02254428 7a02001a
	smulbb   r4, r8, r4               ; 0225442C 880464e1
	ldrsb    r0, [r7, r4]             ; 02254430 d40097e1
	lsl      r1, r6, r0               ; 02254434 1610a0e1
	and      r0, r1, #0xff            ; 02254438 ff0001e2
	strb     r1, [sb, #6]             ; 0225443C 0610c9e5
	strb     r8, [sb, #0xa]           ; 02254440 0a80c9e5
	bl       Sub_02250868             ; 02254444 07f1ffeb
	mov      r1, fp                   ; 02254448 0b10a0e1
	bl       BattleFindUnitIndex      ; 0225444C 82f0ffeb
	strb     r0, [r5, r4]             ; 02254450 0400c5e7
	add      sp, sp, #0x14            ; 02254454 14d08de2
	mov      r0, r6                   ; 02254458 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225445C f08fbde8
.loc_02254460:
	and      r0, r8, #0xff            ; 02254460 ff0008e2
	bl       BattleSub_0224DCE4       ; 02254464 1ee6ffeb
	b        .loc_02254D24            ; 02254468 2d0200ea
.loc_0225446C:
	bl       BattleSub_0224DDA8       ; 0225446C 4de6ffeb
	mvn      r1, #1                   ; 02254470 0110e0e3
	cmp      r0, r1                   ; 02254474 010050e1
	beq      .loc_02254518            ; 02254478 2600000a
	add      r1, r1, #1               ; 0225447C 011081e2
	cmp      r0, r1                   ; 02254480 010050e1
	streq    r5, [r7]                 ; 02254484 00508705
	beq      .loc_02254518            ; 02254488 2200000a
	ldr      r1, [pc, #0x9ac]         ; 0225448C ac199fe5
	strb     fp, [sb, #0xb]           ; 02254490 0bb0c9e5
	smlabb   r1, r8, r6, r1           ; 02254494 881601e1
	lsl      r0, r0, #1               ; 02254498 8000a0e1
	ldrsh    r0, [r0, r1]             ; 0225449C f10090e1
	strh     r0, [sb, #2]             ; 022544A0 b200c9e1
	bl       Sub_0223ED44             ; 022544A4 26aaffeb
	cmp      r0, #0                   ; 022544A8 000050e3
	bne      .loc_022544F0            ; 022544AC 0f00001a
	ldr      r0, [r7]                 ; 022544B0 000097e5
	add      r0, r0, #1               ; 022544B4 010080e2
	str      r0, [r7]                 ; 022544B8 000087e5
	ldrsh    r0, [sb, #2]             ; 022544BC f200d9e1
	bl       SkillGetTargets          ; 022544C0 aea9ffeb
	mov      r5, r0                   ; 022544C4 0050a0e1
	ldrsh    r0, [sb, #2]             ; 022544C8 f200d9e1
	bl       SkillHitsAll             ; 022544CC c7a9ffeb
	mov      r1, r0                   ; 022544D0 0010a0e1
	mov      r0, r5                   ; 022544D4 0500a0e1
	bl       BattleSub_0224CB94       ; 022544D8 ade1ffeb
	mov      r0, fp                   ; 022544DC 0b00a0e1
	bl       Sub_022424D0             ; 022544E0 fab7ffeb
	mov      r0, #1                   ; 022544E4 0100a0e3
	bl       BattleSub_022453AC       ; 022544E8 afc3ffeb
	b        .loc_02254518            ; 022544EC 090000ea
.loc_022544F0:
	mov      r1, #0xd2                ; 022544F0 d210a0e3
	mov      r0, fp                   ; 022544F4 0b00a0e1
	str      r1, [r7]                 ; 022544F8 001087e5
	bl       Sub_022424D0             ; 022544FC f3b7ffeb
	mov      r0, #3                   ; 02254500 0300a0e3
	bl       BattleSub_022453AC       ; 02254504 a8c3ffeb
	mov      r0, #1                   ; 02254508 0100a0e3
	bl       BattleSub_02247298       ; 0225450C 61cbffeb
	mov      r0, r5                   ; 02254510 0500a0e1
	bl       Sub_022472C8             ; 02254514 6bcbffeb
.loc_02254518:
	ldr      r0, [r4]                 ; 02254518 000094e5
	cmp      r0, #0                   ; 0225451C 000050e3
	beq      .loc_02254E18            ; 02254520 3c02000a
	bl       BattleSub_0225B7B4       ; 02254524 a21c00eb
	cmp      r0, #0                   ; 02254528 000050e3
	beq      .loc_02254E18            ; 0225452C 3902000a
	mov      r1, #0xcc                ; 02254530 cc10a0e3
.loc_02254534:
	mov      r0, #0                   ; 02254534 0000a0e3
	str      r1, [r7]                 ; 02254538 001087e5
	bl       Sub_022424D0             ; 0225453C e3b7ffeb
	b        .loc_02254E18            ; 02254540 340200ea
.loc_02254544:
	bl       BattleSub_02242514       ; 02254544 f2b7ffeb
	cmp      r0, #1                   ; 02254548 010050e3
	ldreq    r0, [r4]                 ; 0225454C 00009405
	addeq    r0, r0, #1               ; 02254550 01008002
	b        .loc_02254CE8            ; 02254554 e30100ea
.loc_02254558:
	mov      r0, r6                   ; 02254558 0600a0e1
	mov      r1, fp                   ; 0225455C 0b10a0e1
	ldr      sl, [pc, #0x8c8]         ; 02254560 c8a89fe5
	mov      r5, #0xc8                ; 02254564 c850a0e3
	bl       BattleGetTargets         ; 02254568 a1efffeb
	mov      r8, r0                   ; 0225456C 0080a0e1
	bl       BattleSub_0224CC00       ; 02254570 a2e1ffeb
	mov      r1, r8                   ; 02254574 0810a0e1
	mov      r2, fp                   ; 02254578 0b20a0e1
	bl       Sub_02244638             ; 0225457C 2dc0ffeb
	bl       BattleSub_0224CC14       ; 02254580 a3e1ffeb
	cmp      r0, #1                   ; 02254584 010050e3
	bne      .loc_022545D4            ; 02254588 1100001a
	bl       BattleSub_0224CC00       ; 0225458C 9be1ffeb
	cmp      r0, #0                   ; 02254590 000050e3
	bne      .loc_022545B8            ; 02254594 0700001a
	mov      r0, r6                   ; 02254598 0600a0e1
	bl       Sub_022424D0             ; 0225459C cbb7ffeb
	mov      r0, fp                   ; 022545A0 0b00a0e1
	str      r5, [r4]                 ; 022545A4 005084e5
	bl       BattleSub_0224451C       ; 022545A8 dbbfffeb
	mov      r0, #3                   ; 022545AC 0300a0e3
	bl       BattleSub_022453AC       ; 022545B0 7dc3ffeb
	b        .loc_022545D4            ; 022545B4 060000ea
.loc_022545B8:
	bl       BattleSub_0224CC00       ; 022545B8 90e1ffeb
	strb     r0, [sb, #6]             ; 022545BC 0600c9e5
	mov      r0, #3                   ; 022545C0 0300a0e3
	bl       BattleSub_022453AC       ; 022545C4 78c3ffeb
	add      sp, sp, #0x14            ; 022545C8 14d08de2
	mov      r0, r6                   ; 022545CC 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022545D0 f08fbde8
.loc_022545D4:
	ldr      r0, [sl]                 ; 022545D4 00009ae5
	cmp      r0, #0                   ; 022545D8 000050e3
	beq      .loc_02254E18            ; 022545DC 0d02000a
	bl       BattleSub_0225B7B4       ; 022545E0 731c00eb
	cmp      r0, #0                   ; 022545E4 000050e3
	beq      .loc_02254E18            ; 022545E8 0a02000a
	mov      r1, #0xce                ; 022545EC ce10a0e3
	b        .loc_02254534            ; 022545F0 cfffffea
.loc_022545F4:
	bl       BattleSub_0224DDD8       ; 022545F4 f7e5ffeb
	cmp      r0, #0                   ; 022545F8 000050e3
	beq      .loc_02254E18            ; 022545FC 0502000a
	mov      r0, #3                   ; 02254600 0300a0e3
	bl       BattleSub_022453AC       ; 02254604 68c3ffeb
	b        .loc_02254D24            ; 02254608 c50100ea
.loc_0225460C:
	mov      r7, #0x100               ; 0225460C 017ca0e3
	ldr      r5, [pc, #0x824]         ; 02254610 24589fe5
	ldr      r4, [pc, #0x81c]         ; 02254614 1c489fe5
	mov      sl, #0x114               ; 02254618 45afa0e3
	bl       BattleSub_0224DD84       ; 0225461C d8e5ffeb
	cmp      r0, #0                   ; 02254620 000050e3
	bne      .loc_02254E18            ; 02254624 fb01001a
	smulbb   sl, r8, sl               ; 02254628 880a6ae1
	strh     r7, [sb]                 ; 0225462C b070c9e1
	ldrsb    r0, [r5, sl]             ; 02254630 da0095e1
	lsl      r1, r6, r0               ; 02254634 1610a0e1
	and      r0, r1, #0xff            ; 02254638 ff0001e2
	strb     r1, [sb, #6]             ; 0225463C 0610c9e5
	strb     r8, [sb, #0xa]           ; 02254640 0a80c9e5
	bl       Sub_02250868             ; 02254644 87f0ffeb
	mov      r1, fp                   ; 02254648 0b10a0e1
	bl       BattleFindUnitIndex      ; 0225464C 02f0ffeb
	strb     r0, [r4, sl]             ; 02254650 0a00c4e7
	add      sp, sp, #0x14            ; 02254654 14d08de2
	mov      r0, r6                   ; 02254658 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225465C f08fbde8
.loc_02254660:
	bl       BattleSub_0224CC38       ; 02254660 74e1ffeb
	b        .loc_02254D24            ; 02254664 ae0100ea
.loc_02254668:
	mov      r7, #0x100               ; 02254668 017ca0e3
	ldr      r5, [pc, #0x7c8]         ; 0225466C c8579fe5
	ldr      r4, [pc, #0x7c0]         ; 02254670 c0479fe5
	mov      sl, #0x114               ; 02254674 45afa0e3
	bl       BattleSub_0224CC14       ; 02254678 65e1ffeb
	cmp      r0, #0                   ; 0225467C 000050e3
	beq      .loc_02254E18            ; 02254680 e401000a
	smulbb   sl, r8, sl               ; 02254684 880a6ae1
	strh     r7, [sb]                 ; 02254688 b070c9e1
	ldrsb    r0, [r5, sl]             ; 0225468C da0095e1
	lsl      r1, r6, r0               ; 02254690 1610a0e1
	and      r0, r1, #0xff            ; 02254694 ff0001e2
	strb     r1, [sb, #6]             ; 02254698 0610c9e5
	strb     r8, [sb, #0xa]           ; 0225469C 0a80c9e5
	bl       Sub_02250868             ; 022546A0 70f0ffeb
	mov      r1, fp                   ; 022546A4 0b10a0e1
	bl       BattleFindUnitIndex      ; 022546A8 ebefffeb
	strb     r0, [r4, sl]             ; 022546AC 0a00c4e7
	mov      r0, #3                   ; 022546B0 0300a0e3
	bl       BattleSub_022453AC       ; 022546B4 3cc3ffeb
	add      sp, sp, #0x14            ; 022546B8 14d08de2
	mov      r0, r6                   ; 022546BC 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022546C0 f08fbde8
.loc_022546C4:
	bl       UnitPanelsBusy           ; 022546C4 18cdffeb
	cmp      r0, #0                   ; 022546C8 000050e3
	bne      .loc_02254E18            ; 022546CC d101001a
	ldrsh    r0, [sb, #2]             ; 022546D0 f200d9e1
	mov      r1, fp                   ; 022546D4 0b10a0e1
	bl       SkillGetEffectType       ; 022546D8 4ea9ffeb
	cmp      r0, #0xf                 ; 022546DC 0f0050e3
	bne      .loc_022546EC            ; 022546E0 0100001a
	mov      r0, r6                   ; 022546E4 0600a0e1
	bl       BattleSub_02248044       ; 022546E8 55ceffeb
.loc_022546EC:
	ldrsh    r0, [sb, #2]             ; 022546EC f200d9e1
	bl       SkillGetTargets          ; 022546F0 22a9ffeb
.loc_022546F4:
	bl       BattleSub_02247E70       ; 022546F4 ddcdffeb
	b        .loc_02254404            ; 022546F8 41ffffea
.loc_022546FC:
	ldr      r0, [pc, #0x72c]         ; 022546FC 2c079fe5
	ldr      r0, [r0]                 ; 02254700 000090e5
	cmp      r0, #0                   ; 02254704 000050e3
	beq      .loc_02254728            ; 02254708 0600000a
	bl       BattleSub_0225B7B4       ; 0225470C 281c00eb
	cmp      r0, #0                   ; 02254710 000050e3
	beq      .loc_02254728            ; 02254714 0300000a
	mov      r1, #0xd6                ; 02254718 d610a0e3
	mov      r0, fp                   ; 0225471C 0b00a0e1
	str      r1, [r4]                 ; 02254720 001084e5
	bl       Sub_022424D0             ; 02254724 69b7ffeb
.loc_02254728:
	bl       BattleSub_02248024       ; 02254728 3dceffeb
	mov      r4, r0                   ; 0225472C 0040a0e1
	cmp      r4, #0xff                ; 02254730 ff0054e3
	beq      .loc_02254E18            ; 02254734 b701000a
	cmp      r4, #0                   ; 02254738 000054e3
	bne      .loc_02254750            ; 0225473C 0300001a
	mov      r0, #0xc8                ; 02254740 c800a0e3
	bl       Sub_022472C8             ; 02254744 dfcaffeb
	mov      r0, #0xd4                ; 02254748 d400a0e3
	b        .loc_0225440C            ; 0225474C 2effffea
.loc_02254750:
	mov      r0, #0xd5                ; 02254750 d500a0e3
	str      r0, [r7]                 ; 02254754 000087e5
	mov      r0, #0xc8                ; 02254758 c800a0e3
	bl       Sub_022472C8             ; 0225475C d9caffeb
	strb     r4, [sb, #6]             ; 02254760 0640c9e5
	b        .loc_02254E18            ; 02254764 ab0100ea
.loc_02254768:
	bl       UnitPanelsBusy           ; 02254768 efccffeb
	cmp      r0, #0                   ; 0225476C 000050e3
	bne      .loc_02254E18            ; 02254770 a801001a
	bl       BattleSub_02242514       ; 02254774 66b7ffeb
	cmp      r0, #1                   ; 02254778 010050e3
	bne      .loc_02254E18            ; 0225477C a501001a
	mov      r0, r6                   ; 02254780 0600a0e1
	bl       Sub_022424D0             ; 02254784 51b7ffeb
	str      sl, [r4]                 ; 02254788 00a084e5
	b        .loc_02254E18            ; 0225478C a10100ea
.loc_02254790:
	bl       UnitPanelsBusy           ; 02254790 e5ccffeb
	cmp      r0, #0                   ; 02254794 000050e3
	bne      .loc_02254E18            ; 02254798 9e01001a
	add      sp, sp, #0x14            ; 0225479C 14d08de2
	mov      r0, r6                   ; 022547A0 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022547A4 f08fbde8
.loc_022547A8:
	bl       BattleSub_0224805C       ; 022547A8 2bceffeb
	cmp      r0, #0                   ; 022547AC 000050e3
	beq      .loc_02254E18            ; 022547B0 9801000a
	mov      r0, sl                   ; 022547B4 0a00a0e1
.loc_022547B8:
	b        .loc_02254BB0            ; 022547B8 fc0000ea
.loc_022547BC:
	mov      r7, #0x100               ; 022547BC 017ca0e3
	ldr      r5, [pc, #0x674]         ; 022547C0 74569fe5
	ldr      r4, [pc, #0x66c]         ; 022547C4 6c469fe5
	mov      sl, #0x114               ; 022547C8 45afa0e3
	bl       BattleSub_02247B7C       ; 022547CC eaccffeb
	cmp      r0, #0                   ; 022547D0 000050e3
	bne      .loc_02254E18            ; 022547D4 8f01001a
	bl       UnitPanelsBusy           ; 022547D8 d3ccffeb
	cmp      r0, #0                   ; 022547DC 000050e3
	bne      .loc_02254E18            ; 022547E0 8c01001a
	smulbb   sl, r8, sl               ; 022547E4 880a6ae1
	strh     r7, [sb]                 ; 022547E8 b070c9e1
	ldrsb    r0, [r5, sl]             ; 022547EC da0095e1
	lsl      r1, r6, r0               ; 022547F0 1610a0e1
	and      r0, r1, #0xff            ; 022547F4 ff0001e2
	strb     r1, [sb, #6]             ; 022547F8 0610c9e5
	strb     r8, [sb, #0xa]           ; 022547FC 0a80c9e5
	bl       Sub_02250868             ; 02254800 18f0ffeb
	mov      r1, fp                   ; 02254804 0b10a0e1
	bl       BattleFindUnitIndex      ; 02254808 93efffeb
	strb     r0, [r4, sl]             ; 0225480C 0a00c4e7
	add      sp, sp, #0x14            ; 02254810 14d08de2
	mov      r0, r6                   ; 02254814 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254818 f08fbde8
.loc_0225481C:
	bl       BattleSub_02245C7C       ; 0225481C 16c5ffeb
	b        .loc_02254D24            ; 02254820 3f0100ea
.loc_02254824:
	bl       BattleSub_02245CE8       ; 02254824 2fc5ffeb
	mvn      r1, #1                   ; 02254828 0110e0e3
	cmp      r0, r1                   ; 0225482C 010050e1
	beq      .loc_02254E18            ; 02254830 7801000a
	add      r1, r1, #1               ; 02254834 011081e2
	cmp      r0, r1                   ; 02254838 010050e1
	streq    r5, [r7]                 ; 0225483C 00508705
	beq      .loc_02254E18            ; 02254840 7401000a
	add      r1, sp, #2               ; 02254844 02108de2
	add      r2, sp, #0               ; 02254848 00208de2
	bl       BattleSub_02245C48       ; 0225484C fdc4ffeb
	ldrsh    r1, [sp, #2]             ; 02254850 f210dde1
	mov      r0, #0                   ; 02254854 0000a0e3
	strh     r1, [sb, #2]             ; 02254858 b210c9e1
	ldr      r1, [r7]                 ; 0225485C 001097e5
	add      r1, r1, #1               ; 02254860 011081e2
	str      r1, [r7]                 ; 02254864 001087e5
	bl       Sub_022424D0             ; 02254868 18b7ffeb
	mov      r0, #3                   ; 0225486C 0300a0e3
	bl       BattleSub_022453AC       ; 02254870 cdc2ffeb
	mov      r0, #1                   ; 02254874 0100a0e3
	bl       BattleSub_02247298       ; 02254878 86caffeb
	mov      r0, #0x64                ; 0225487C 6400a0e3
	bl       Sub_022472C8             ; 02254880 90caffeb
	b        .loc_02254E18            ; 02254884 630100ea
.loc_02254888:
	bl       UnitPanelsBusy           ; 02254888 a7ccffeb
	cmp      r0, #0                   ; 0225488C 000050e3
	bne      .loc_02254E18            ; 02254890 6001001a
	ldrsh    r0, [sb, #2]             ; 02254894 f200d9e1
	bl       ItemGetKind              ; 02254898 79a9ffeb
	mov      r4, r0                   ; 0225489C 0040a0e1
	cmp      r4, #9                   ; 022548A0 090054e3
	bne      .loc_022548B0            ; 022548A4 0100001a
	mov      r0, #1                   ; 022548A8 0100a0e3
	bl       BattleSub_02248044       ; 022548AC e4cdffeb
.loc_022548B0:
	cmp      r4, #3                   ; 022548B0 030054e3
	bne      .loc_022548C0            ; 022548B4 0100001a
	mov      r0, #4                   ; 022548B8 0400a0e3
	bl       BattleSub_02248044       ; 022548BC e0cdffeb
.loc_022548C0:
	cmp      r4, #4                   ; 022548C0 040054e3
	bne      .loc_022548D0            ; 022548C4 0100001a
	mov      r0, #5                   ; 022548C8 0500a0e3
	bl       BattleSub_02248044       ; 022548CC dccdffeb
.loc_022548D0:
	cmp      r4, #5                   ; 022548D0 050054e3
	bne      .loc_022548E0            ; 022548D4 0100001a
	mov      r0, #6                   ; 022548D8 0600a0e3
	bl       BattleSub_02248044       ; 022548DC d8cdffeb
.loc_022548E0:
	cmp      r4, #6                   ; 022548E0 060054e3
	bne      .loc_022548F0            ; 022548E4 0100001a
	mov      r0, #7                   ; 022548E8 0700a0e3
	bl       BattleSub_02248044       ; 022548EC d4cdffeb
.loc_022548F0:
	ldrsh    r0, [sb, #2]             ; 022548F0 f200d9e1
	bl       ItemGetTargets           ; 022548F4 48a9ffeb
	b        .loc_022546F4            ; 022548F8 7dffffea
.loc_022548FC:
	bl       BattleSub_02248024       ; 022548FC c8cdffeb
	mov      r6, r0                   ; 02254900 0060a0e1
	cmp      r6, #0xff                ; 02254904 ff0056e3
	beq      .loc_02254E18            ; 02254908 4201000a
	cmp      r6, #0                   ; 0225490C 000056e3
	bne      .loc_02254924            ; 02254910 0300001a
	mov      r0, #0xc8                ; 02254914 c800a0e3
	bl       Sub_022472C8             ; 02254918 6acaffeb
	mov      r0, #0x130               ; 0225491C 130ea0e3
	b        .loc_02254E14            ; 02254920 3b0100ea
.loc_02254924:
	sub      r0, r5, #0xc8            ; 02254924 c80045e2
	str      r0, [r4]                 ; 02254928 000084e5
	mov      r0, #0xc8                ; 0225492C c800a0e3
	bl       Sub_022472C8             ; 02254930 64caffeb
	strb     r6, [sb, #6]             ; 02254934 0660c9e5
	b        .loc_02254E18            ; 02254938 360100ea
.loc_0225493C:
	bl       UnitPanelsBusy           ; 0225493C 7accffeb
	cmp      r0, #0                   ; 02254940 000050e3
	bne      .loc_02254E18            ; 02254944 3301001a
	bl       BattleSub_02242514       ; 02254948 f1b6ffeb
	cmp      r0, #1                   ; 0225494C 010050e3
	bne      .loc_02254E18            ; 02254950 3001001a
	mov      r0, r6                   ; 02254954 0600a0e1
	bl       Sub_022424D0             ; 02254958 dcb6ffeb
	bl       BattleSub_02245C7C       ; 0225495C c6c4ffeb
	add      r0, r6, #0x12c           ; 02254960 4b0f86e2
	b        .loc_02254E14            ; 02254964 2a0100ea
.loc_02254968:
	bl       UnitPanelsBusy           ; 02254968 6fccffeb
	cmp      r0, #0                   ; 0225496C 000050e3
	bne      .loc_02254E18            ; 02254970 2801001a
	mov      r0, #0xc8                ; 02254974 c800a0e3
	bl       Sub_022472C8             ; 02254978 52caffeb
	add      sp, sp, #0x14            ; 0225497C 14d08de2
	mov      r0, r6                   ; 02254980 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254984 f08fbde8
.loc_02254988:
	add      sp, sp, #0x14            ; 02254988 14d08de2
	mov      r0, r6                   ; 0225498C 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254990 f08fbde8
.loc_02254994:
	bl       BattleSub_02242514       ; 02254994 deb6ffeb
	cmp      r0, #1                   ; 02254998 010050e3
	bne      .loc_02254E18            ; 0225499C 1d01001a
	mov      r0, r6                   ; 022549A0 0600a0e1
	bl       BattleSub_02247298       ; 022549A4 3bcaffeb
.loc_022549A8:
	mov      r0, #0x64                ; 022549A8 6400a0e3
	b        .loc_02254BB0            ; 022549AC 7f0000ea
.loc_022549B0:
	bl       UnitPanelsBusy           ; 022549B0 5dccffeb
	cmp      r0, #0                   ; 022549B4 000050e3
	bne      .loc_02254E18            ; 022549B8 1601001a
	smulbb   r7, r8, r7               ; 022549BC 880767e1
	ldrsb    r0, [r5, r7]             ; 022549C0 d70095e1
	lsl      r0, r6, r0               ; 022549C4 1600a0e1
	and      r0, r0, #0xff            ; 022549C8 ff0000e2
	bl       BattleSub_02247E70       ; 022549CC 27cdffeb
	ldrsb    r0, [r5, r7]             ; 022549D0 d70095e1
	ldrb     r0, [sl, r0]             ; 022549D4 0000dae7
	bl       BattleSub_02247F4C       ; 022549D8 5bcdffeb
	strb     fp, [sb, #6]             ; 022549DC 06b0c9e5
	b        .loc_02254D24            ; 022549E0 cf0000ea
.loc_022549E4:
	ldr      r0, [r0]                 ; 022549E4 000090e5
	cmp      r0, #0                   ; 022549E8 000050e3
	beq      .loc_02254A00            ; 022549EC 0300000a
	bl       BattleSub_0225B7B4       ; 022549F0 6f1b00eb
	cmp      r0, #0                   ; 022549F4 000050e3
	strne    r5, [r4]                 ; 022549F8 00508415
	bne      .loc_02254E18            ; 022549FC 0501001a
.loc_02254A00:
	bl       BattleSub_02248024       ; 02254A00 87cdffeb
	mov      r4, r0                   ; 02254A04 0040a0e1
	cmp      r4, #0xff                ; 02254A08 ff0054e3
	beq      .loc_02254E18            ; 02254A0C 0101000a
	cmp      r4, #0                   ; 02254A10 000054e3
	mov      r0, #0xc8                ; 02254A14 c800a0e3
	bne      .loc_02254A28            ; 02254A18 0200001a
	bl       Sub_022472C8             ; 02254A1C 29caffeb
	ldr      r0, [pc, #0x41c]         ; 02254A20 1c049fe5
	b        .loc_0225440C            ; 02254A24 78feffea
.loc_02254A28:
	mov      r1, #0x1f8               ; 02254A28 7e1fa0e3
	str      r1, [r7]                 ; 02254A2C 001087e5
	bl       Sub_022472C8             ; 02254A30 24caffeb
	mov      r0, r4                   ; 02254A34 0400a0e1
	smulbb   r5, r8, r6               ; 02254A38 880665e1
	strb     r4, [sb, #6]             ; 02254A3C 0640c9e5
	bl       Sub_02250868             ; 02254A40 88efffeb
	mov      r1, #0                   ; 02254A44 0010a0e3
	bl       BattleFindUnitIndex      ; 02254A48 03efffeb
	strb     r0, [sl, r5]             ; 02254A4C 0500cae7
	ldrsb    r0, [sl, r5]             ; 02254A50 d5009ae1
	strb     r0, [sb, #0xa]           ; 02254A54 0a00c9e5
	b        .loc_02254E18            ; 02254A58 ee0000ea
.loc_02254A5C:
	bl       UnitPanelsBusy           ; 02254A5C 32ccffeb
	cmp      r0, #0                   ; 02254A60 000050e3
	bne      .loc_02254E18            ; 02254A64 eb00001a
	mov      r0, #1                   ; 02254A68 0100a0e3
	bl       Sub_022424D0             ; 02254A6C 97b6ffeb
	str      r6, [r4]                 ; 02254A70 006084e5
	b        .loc_02254E18            ; 02254A74 e70000ea
.loc_02254A78:
	bl       UnitPanelsBusy           ; 02254A78 2bccffeb
	cmp      r0, #0                   ; 02254A7C 000050e3
	bne      .loc_02254E18            ; 02254A80 e400001a
	add      sp, sp, #0x14            ; 02254A84 14d08de2
	mov      r0, #1                   ; 02254A88 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254A8C f08fbde8
.loc_02254A90:
	bl       BattleSub_0224805C       ; 02254A90 71cdffeb
	cmp      r0, #0                   ; 02254A94 000050e3
	beq      .loc_02254E18            ; 02254A98 de00000a
.loc_02254A9C:
	mov      r0, #0xc8                ; 02254A9C c800a0e3
	b        .loc_02254BB0            ; 02254AA0 420000ea
.loc_02254AA4:
	bl       BattleSub_02247B7C       ; 02254AA4 34ccffeb
	cmp      r0, #0                   ; 02254AA8 000050e3
	bne      .loc_02254E18            ; 02254AAC d900001a
	bl       UnitPanelsBusy           ; 02254AB0 1dccffeb
	cmp      r0, #0                   ; 02254AB4 000050e3
	bne      .loc_02254E18            ; 02254AB8 d600001a
	mov      r0, #0x114               ; 02254ABC 450fa0e3
	smulbb   r4, r8, r0               ; 02254AC0 880064e1
	strh     r7, [sb]                 ; 02254AC4 b070c9e1
	ldrsb    r0, [sl, r4]             ; 02254AC8 d4009ae1
	lsl      r1, r6, r0               ; 02254ACC 1610a0e1
	and      r0, r1, #0xff            ; 02254AD0 ff0001e2
	strb     r1, [sb, #6]             ; 02254AD4 0610c9e5
	strb     r8, [sb, #0xa]           ; 02254AD8 0a80c9e5
	bl       Sub_02250868             ; 02254ADC 61efffeb
	mov      r1, #0                   ; 02254AE0 0010a0e3
	bl       BattleFindUnitIndex      ; 02254AE4 dceeffeb
	strb     r0, [fp, r4]             ; 02254AE8 0400cbe7
	add      sp, sp, #0x14            ; 02254AEC 14d08de2
	mov      r0, r6                   ; 02254AF0 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254AF4 f08fbde8
.loc_02254AF8:
	bl       BattleSub_02242514       ; 02254AF8 85b6ffeb
	cmp      r0, #1                   ; 02254AFC 010050e3
	bne      .loc_02254E18            ; 02254B00 c400001a
	mov      r0, r6                   ; 02254B04 0600a0e1
	bl       BattleSub_02247298       ; 02254B08 e2c9ffeb
	mov      r0, #0x12c               ; 02254B0C 4b0fa0e3
	b        .loc_022547B8            ; 02254B10 28ffffea
.loc_02254B14:
	bl       UnitPanelsBusy           ; 02254B14 04ccffeb
	cmp      r0, #0                   ; 02254B18 000050e3
	bne      .loc_02254E18            ; 02254B1C bd00001a
	b        .loc_022549A8            ; 02254B20 a0ffffea
.loc_02254B24:
	bl       UnitPanelsBusy           ; 02254B24 00ccffeb
	cmp      r0, #0                   ; 02254B28 000050e3
	bne      .loc_02254E18            ; 02254B2C b900001a
	mov      r0, #4                   ; 02254B30 0400a0e3
	bl       BattleSub_02247EC0       ; 02254B34 e1ccffeb
	b        .loc_02254D24            ; 02254B38 790000ea
.loc_02254B3C:
	ldr      r0, [r2]                 ; 02254B3C 000092e5
	cmp      r0, #0                   ; 02254B40 000050e3
	beq      .loc_02254B64            ; 02254B44 0600000a
	bl       BattleSub_0225B7B4       ; 02254B48 191b00eb
	cmp      r0, #0                   ; 02254B4C 000050e3
	beq      .loc_02254B64            ; 02254B50 0300000a
	add      r0, r5, #0x65            ; 02254B54 650085e2
	str      r0, [r4]                 ; 02254B58 000084e5
	bl       BattleSub_02247F60       ; 02254B5C ffccffeb
	b        .loc_02254E18            ; 02254B60 ac0000ea
.loc_02254B64:
	bl       BattleSub_02248024       ; 02254B64 2ecdffeb
	cmp      r0, #0xff                ; 02254B68 ff0050e3
	beq      .loc_02254E18            ; 02254B6C a900000a
	cmp      r0, #0                   ; 02254B70 000050e3
	bne      .loc_02254E18            ; 02254B74 a700001a
	mov      r0, #0xc8                ; 02254B78 c800a0e3
	bl       Sub_022472C8             ; 02254B7C d1c9ffeb
	bl       BattleSub_0223C0D0       ; 02254B80 529dffeb
	bl       BattleSub_0223BFF8       ; 02254B84 1b9dffeb
	mov      r0, #0                   ; 02254B88 0000a0e3
	bl       BattleSub_0223BC00       ; 02254B8C 1b9cffeb
.loc_02254B90:
	ldr      r0, [sl]                 ; 02254B90 00009ae5
	add      r0, r0, #1               ; 02254B94 010080e2
	str      r0, [sl]                 ; 02254B98 00008ae5
	b        .loc_02254E18            ; 02254B9C 9d0000ea
.loc_02254BA0:
	bl       UnitPanelsBusy           ; 02254BA0 e1cbffeb
	cmp      r0, #0                   ; 02254BA4 000050e3
	bne      .loc_02254E18            ; 02254BA8 9a00001a
.loc_02254BAC:
	mov      r0, #0x190               ; 02254BAC 190ea0e3
.loc_02254BB0:
	bl       Sub_022472C8             ; 02254BB0 c4c9ffeb
	b        .loc_02254D24            ; 02254BB4 5a0000ea
.loc_02254BB8:
	bl       UnitPanelsBusy           ; 02254BB8 dbcbffeb
	cmp      r0, #0                   ; 02254BBC 000050e3
	bne      .loc_02254E18            ; 02254BC0 9400001a
	mov      r0, r6                   ; 02254BC4 0600a0e1
	bl       Sub_022424D0             ; 02254BC8 40b6ffeb
	str      r7, [r4]                 ; 02254BCC 007084e5
	b        .loc_02254E18            ; 02254BD0 900000ea
.loc_02254BD4:
	bl       BattleSub_0224805C       ; 02254BD4 20cdffeb
	b        .loc_02254A9C            ; 02254BD8 afffffea
.loc_02254BDC:
	bl       UnitPanelsBusy           ; 02254BDC d2cbffeb
	cmp      r0, #0                   ; 02254BE0 000050e3
	bne      .loc_02254E18            ; 02254BE4 8b00001a
	b        .loc_02254BAC            ; 02254BE8 efffffea
.loc_02254BEC:
	bl       BattleSub_02247B7C       ; 02254BEC e2cbffeb
	cmp      r0, #0                   ; 02254BF0 000050e3
	bne      .loc_02254E18            ; 02254BF4 8700001a
	bl       UnitPanelsBusy           ; 02254BF8 cbcbffeb
	cmp      r0, #0                   ; 02254BFC 000050e3
	bne      .loc_02254E18            ; 02254C00 8400001a
	mov      r0, #0x114               ; 02254C04 450fa0e3
	smulbb   r4, r8, r0               ; 02254C08 880064e1
	strh     r7, [sb]                 ; 02254C0C b070c9e1
	ldrsb    r0, [sl, r4]             ; 02254C10 d4009ae1
	lsl      r1, r6, r0               ; 02254C14 1610a0e1
	and      r0, r1, #0xff            ; 02254C18 ff0001e2
	strb     r1, [sb, #6]             ; 02254C1C 0610c9e5
	strb     r8, [sb, #0xa]           ; 02254C20 0a80c9e5
	bl       Sub_02250868             ; 02254C24 0fefffeb
	mov      r1, #0                   ; 02254C28 0010a0e3
	bl       BattleFindUnitIndex      ; 02254C2C 8aeeffeb
	strb     r0, [fp, r4]             ; 02254C30 0400cbe7
	add      sp, sp, #0x14            ; 02254C34 14d08de2
	mov      r0, r6                   ; 02254C38 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254C3C f08fbde8
.loc_02254C40:
	bl       BattleSub_02242514       ; 02254C40 33b6ffeb
	cmp      r0, #1                   ; 02254C44 010050e3
	bne      .loc_02254E18            ; 02254C48 7200001a
	mov      r0, r6                   ; 02254C4C 0600a0e1
	bl       BattleSub_02247298       ; 02254C50 90c9ffeb
	mov      r0, #0x3e8               ; 02254C54 fa0fa0e3
	bl       Sub_022472C8             ; 02254C58 9ac9ffeb
	ldr      r0, [pc, #0x1e4]         ; 02254C5C e4019fe5
	bl       BattleListPlayers        ; 02254C60 2fefffeb
	b        .loc_02254D24            ; 02254C64 2e0000ea
.loc_02254C68:
	bl       UnitPanelsBusy           ; 02254C68 afcbffeb
	cmp      r0, #0                   ; 02254C6C 000050e3
	bne      .loc_02254E18            ; 02254C70 6800001a
	mov      r0, #0                   ; 02254C74 0000a0e3
	bl       BattleSub_02247F04       ; 02254C78 a1ccffeb
	b        .loc_02254D24            ; 02254C7C 280000ea
.loc_02254C80:
	bl       BattleSub_02248024       ; 02254C80 e7ccffeb
	cmp      r0, #0xff                ; 02254C84 ff0050e3
	beq      .loc_02254E18            ; 02254C88 6200000a
	cmp      r0, #0                   ; 02254C8C 000050e3
	bne      .loc_02254E18            ; 02254C90 6000001a
	ldr      r0, [pc, #0x1b0]         ; 02254C94 b0019fe5
	bl       Sub_022472C8             ; 02254C98 8ac9ffeb
	bl       BattleSub_0223C0D0       ; 02254C9C 0b9dffeb
	bl       BattleSub_0223BFF8       ; 02254CA0 d49cffeb
	mov      r0, #0                   ; 02254CA4 0000a0e3
	bl       BattleSub_0223BC00       ; 02254CA8 d49bffeb
	ldr      r1, [r4]                 ; 02254CAC 001094e5
	add      r0, sp, #4               ; 02254CB0 04008de2
	add      r1, r1, #1               ; 02254CB4 011081e2
	str      r1, [r4]                 ; 02254CB8 001084e5
	bl       BattleListPlayers        ; 02254CBC 18efffeb
	ldrsb    r1, [r4, #9]             ; 02254CC0 d910d4e1
	ldrsb    r0, [sp, #9]             ; 02254CC4 d900dde1
	cmp      r1, r0                   ; 02254CC8 000051e1
	ldrsbeq  r1, [r4, #0xa]           ; 02254CCC da10d401
	ldrsbeq  r0, [sp, #0xa]           ; 02254CD0 da00dd01
	cmpeq    r1, r0                   ; 02254CD4 00005101
	ldrsbeq  r1, [r4, #0xb]           ; 02254CD8 db10d401
	ldrsbeq  r0, [sp, #0xb]           ; 02254CDC db00dd01
	cmpeq    r1, r0                   ; 02254CE0 00005101
	addeq    r0, r5, #0xcd            ; 02254CE4 cd008502
.loc_02254CE8:
	streq    r0, [r4]                 ; 02254CE8 00008405
	b        .loc_02254E18            ; 02254CEC 490000ea
.loc_02254CF0:
	bl       UnitPanelsBusy           ; 02254CF0 8dcbffeb
	cmp      r0, #0                   ; 02254CF4 000050e3
	bne      .loc_02254E18            ; 02254CF8 4600001a
	mov      r0, r8                   ; 02254CFC 0800a0e1
	bl       BattleSub_02250070       ; 02254D00 daecffeb
	str      r0, [r4, #0xc]           ; 02254D04 0c0084e5
	bl       BattleSub_02250070       ; 02254D08 d8ecffeb
	str      r0, [r4, #0x10]          ; 02254D0C 100084e5
	bl       BattleSub_02250070       ; 02254D10 d6ecffeb
	str      r0, [r4, #0x14]          ; 02254D14 140084e5
	bl       BattleSub_02250070       ; 02254D18 d4ecffeb
	str      r0, [r4, #0x18]          ; 02254D1C 180084e5
	bl       BattleSub_022420F8       ; 02254D20 f4b4ffeb
.loc_02254D24:
	ldr      r0, [r4]                 ; 02254D24 000094e5
	add      r0, r0, #1               ; 02254D28 010080e2
	b        .loc_02254E14            ; 02254D2C 380000ea
.loc_02254D30:
	bl       TurnPlatesMoving         ; 02254D30 08b5ffeb
	cmp      r0, #0                   ; 02254D34 000050e3
	bne      .loc_02254E18            ; 02254D38 3600001a
	bl       TurnOrderBuild           ; 02254D3C 09ecffeb
	ldr      r1, [r4, #0xc]           ; 02254D40 0c1094e5
	mul      r0, r1, fp               ; 02254D44 910b00e0
	ldrsb    r0, [r6, r0]             ; 02254D48 d00096e1
	cmp      r0, #0x10                ; 02254D4C 100050e3
	movlt    r7, r1                   ; 02254D50 0170a0b1
	blt      .loc_02254D9C            ; 02254D54 100000ba
	ldr      r1, [r4, #0x10]          ; 02254D58 101094e5
	mul      r0, r1, fp               ; 02254D5C 910b00e0
	ldrsb    r0, [r6, r0]             ; 02254D60 d00096e1
	cmp      r0, #0x10                ; 02254D64 100050e3
	movlt    r7, r1                   ; 02254D68 0170a0b1
	blt      .loc_02254D9C            ; 02254D6C 0a0000ba
	ldr      r1, [r4, #0x14]          ; 02254D70 141094e5
	mul      r0, r1, fp               ; 02254D74 910b00e0
	ldrsb    r0, [r6, r0]             ; 02254D78 d00096e1
	cmp      r0, #0x10                ; 02254D7C 100050e3
	movlt    r7, r1                   ; 02254D80 0170a0b1
	blt      .loc_02254D9C            ; 02254D84 040000ba
	ldr      r1, [r4, #0x18]          ; 02254D88 181094e5
	mul      r0, r1, fp               ; 02254D8C 910b00e0
	ldrsb    r0, [r6, r0]             ; 02254D90 d00096e1
	cmp      r0, #0x10                ; 02254D94 100050e3
	movlt    r7, r1                   ; 02254D98 0170a0b1
.loc_02254D9C:
	mov      r0, r7                   ; 02254D9C 0700a0e1
	bl       TurnPlatesUpdate         ; 02254DA0 d1b3ffeb
	mov      r4, #0                   ; 02254DA4 0040a0e3
.loc_02254DA8:
	cmp      r4, #0                   ; 02254DA8 000054e3
	bne      .loc_02254DBC            ; 02254DAC 0200001a
	mov      r0, r7                   ; 02254DB0 0700a0e1
	bl       BattleSub_02250070       ; 02254DB4 adecffeb
	b        .loc_02254DC0            ; 02254DB8 000000ea
.loc_02254DBC:
	bl       TurnNext                 ; 02254DBC 98ecffeb
.loc_02254DC0:
	mov      r7, r0                   ; 02254DC0 0070a0e1
	mov      r0, r7                   ; 02254DC4 0700a0e1
	bl       TurnPlatesUpdate         ; 02254DC8 c7b3ffeb
	add      r4, r4, #1               ; 02254DCC 014084e2
	cmp      r4, #4                   ; 02254DD0 040054e3
	blt      .loc_02254DA8            ; 02254DD4 f3ffffba
	b        .loc_02254B90            ; 02254DD8 6cffffea
.loc_02254DDC:
	bl       TurnPlatesMoving         ; 02254DDC ddb4ffeb
	cmp      r0, #0                   ; 02254DE0 000050e3
	bne      .loc_02254E18            ; 02254DE4 0b00001a
	mov      r0, #2                   ; 02254DE8 0200a0e3
	strh     r0, [sb]                 ; 02254DEC b000c9e1
	add      sp, sp, #0x14            ; 02254DF0 14d08de2
	mov      r0, #1                   ; 02254DF4 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254DF8 f08fbde8
.loc_02254DFC:
	bl       UnitPanelsBusy           ; 02254DFC 4acbffeb
	cmp      r0, #0                   ; 02254E00 000050e3
	bne      .loc_02254E18            ; 02254E04 0300001a
	mov      r0, #1                   ; 02254E08 0100a0e3
	bl       Sub_022424D0             ; 02254E0C afb5ffeb
	mov      r0, #0x64                ; 02254E10 6400a0e3
.loc_02254E14:
	str      r0, [r4]                 ; 02254E14 000084e5
.loc_02254E18:
	mov      r0, #0                   ; 02254E18 0000a0e3
	add      sp, sp, #0x14            ; 02254E1C 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254E20 f08fbde8
	.word    0x0225F2C4          ; 02254E24
	.word    0x0225FAE0          ; 02254E28
	.word    0x000001F9          ; 02254E2C
	.word    0x0225FB10          ; 02254E30
	.word    0x0000012D          ; 02254E34
	.word    0x0225FBF3          ; 02254E38
	.word    0x0225FBEA          ; 02254E3C
	.word    0x0225FBBC          ; 02254E40
	.word    0x000001F7          ; 02254E44
	.word    0x0225FAE4          ; 02254E48
	.word    0x0000044C          ; 02254E4C


Sub_02254E50::
; Leaf function (calls nothing)
; arm at 0x02254E50, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02254E50 10009fe5
	ldr      r0, [r0, #0x20]          ; 02254E54 200090e5
	cmp      r0, #0                   ; 02254E58 000050e3
	moveq    r0, #1                   ; 02254E5C 0100a003
	movne    r0, #0                   ; 02254E60 0000a013
	bx       lr                       ; 02254E64 1eff2fe1
	.word    0x0225FAFC          ; 02254E68


BattleStart::
; Contains a loop
; arm at 0x02254E6C, 0x108 bytes
; calls: BattleRandomFill, BattleSetupPlayers, BattleSetupEnemy, BattleInit, BattleHasReserve, BattleFlagsSet
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02254E6C 70402de9
	mov      r6, r0                   ; 02254E70 0060a0e1
	ldr      r2, [pc, #0xd4]          ; 02254E74 d4209fe5
	mov      r4, #0                   ; 02254E78 0040a0e3
	; func pointer
	ldr      r0, [pc, #0xd0]          ; 02254E7C d0009fe5
	ldr      r1, [pc, #0xd0]          ; 02254E80 d0109fe5
	str      r4, [r2, #0x14]          ; 02254E84 144082e5
	bl       TaskCreate               ; 02254E88 6790f8eb
	; func pointer
	ldr      r1, [pc, #0xc8]          ; 02254E8C c8109fe5
	mov      r5, r0                   ; 02254E90 0050a0e1
	str      r1, [r5, #0x10]          ; 02254E94 101085e5
	bl       BattleRandomFill         ; 02254E98 46ebffeb
	ldr      r0, [pc, #0xbc]          ; 02254E9C bc009fe5
	mov      r1, r4                   ; 02254EA0 0410a0e1
	mov      r2, #0xcf0               ; 02254EA4 cf2ea0e3
	bl       MiCpuFill8               ; 02254EA8 36ccf6eb
	bl       BattleSetupPlayers       ; 02254EAC b0f7ffeb
.loc_02254EB0:
	add      r1, r6, r4, lsl #1       ; 02254EB0 841086e0
	add      r0, r6, r4               ; 02254EB4 040086e0
	add      r3, r4, #6               ; 02254EB8 063084e2
	ldrsh    r1, [r1, #0xc]           ; 02254EBC fc10d1e1
	ldrb     r2, [r0, #0x1c]          ; 02254EC0 1c20d0e5
	and      r0, r3, #0xff            ; 02254EC4 ff0003e2
	bl       BattleSetupEnemy         ; 02254EC8 73f8ffeb
	add      r0, r4, #1               ; 02254ECC 010084e2
	lsl      r0, r0, #0x10            ; 02254ED0 0008a0e1
	asr      r4, r0, #0x10            ; 02254ED4 4048a0e1
	cmp      r4, #5                   ; 02254ED8 050054e3
	blt      .loc_02254EB0            ; 02254EDC f3ffffba
	mov      r0, r5                   ; 02254EE0 0500a0e1
	bl       BattleInit               ; 02254EE4 4c0000eb
	bl       BattleHasReserve         ; 02254EE8 c5eeffeb
	cmp      r0, #0                   ; 02254EEC 000050e3
	ldrbeq   r0, [r6, #0x21]          ; 02254EF0 2100d605
	orreq    r0, r0, #0x10            ; 02254EF4 10008003
	strbeq   r0, [r6, #0x21]          ; 02254EF8 2100c605
	ldrb     r0, [r6, #0x21]          ; 02254EFC 2100d6e5
	bl       BattleFlagsSet           ; 02254F00 209fffeb
	ldr      r1, [pc, #0x58]          ; 02254F04 58109fe5
	add      r0, r6, #0x2a            ; 02254F08 2a0086e2
	mov      r2, #0xa                 ; 02254F0C 0a20a0e3
	bl       MiCpuCopy8               ; 02254F10 7accf6eb
	ldrsh    r3, [r6, #0x24]          ; 02254F14 f432d6e1
	; ptr 0x0225F4C4
	ldr      r0, [pc, #0x48]          ; 02254F18 48009fe5
	; ptr 0x0225F534
	ldr      r1, [pc, #0x48]          ; 02254F1C 48109fe5
	ldr      r2, [r0, r3, lsl #2]     ; 02254F20 032190e7
	ldr      r0, [pc, #0x24]          ; 02254F24 24009fe5
	ldr      r1, [r1, r3, lsl #2]     ; 02254F28 031191e7
	str      r2, [r0, #0x10]          ; 02254F2C 102080e5
	str      r1, [r0, #0x24]          ; 02254F30 241080e5
	ldrsh    r0, [r6, #0x26]          ; 02254F34 f602d6e1
	bl       MusicPlay                ; 02254F38 28dcf8eb
	ldr      r1, [pc, #0x2c]          ; 02254F3C 2c109fe5
	mov      r0, r6                   ; 02254F40 0600a0e1
	mov      r2, #0x34                ; 02254F44 3420a0e3
	bl       MiCpuCopy8               ; 02254F48 6cccf6eb
	pop      {r4, r5, r6, pc}         ; 02254F4C 7080bde8
	.word    0x0225FAFC          ; 02254F50
	; func pointer -> BattleTask
	.word    0x02255084          ; 02254F54
	.word    0x00000202          ; 02254F58
	; func pointer -> BattleTaskEnd
	.word    0x022550B8          ; 02254F5C
	.word    0x0225FB7C          ; 02254F60
	.word    0x0225FB28          ; 02254F64
	.word    0x0225F4C4          ; 02254F68
	.word    0x0225F534          ; 02254F6C
	.word    0x0225FB46          ; 02254F70


BattleStartLink::
; General logic (not yet identified)
; arm at 0x02254F74, 0xA8 bytes
; calls: BattleRandomFill, BattleSetupLinkUnits, BattleInit, BattleFlagsSet
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02254F74 70402de9
	mov      r6, r0                   ; 02254F78 0060a0e1
	ldr      r4, [pc, #0x7c]          ; 02254F7C 7c409fe5
	mov      r2, #1                   ; 02254F80 0120a0e3
	; func pointer
	ldr      r0, [pc, #0x78]          ; 02254F84 78009fe5
	ldr      r1, [pc, #0x78]          ; 02254F88 78109fe5
	str      r2, [r4, #0x14]          ; 02254F8C 142084e5
	bl       TaskCreate               ; 02254F90 2590f8eb
	; func pointer
	ldr      r1, [pc, #0x70]          ; 02254F94 70109fe5
	mov      r5, r0                   ; 02254F98 0050a0e1
	str      r1, [r5, #0x10]          ; 02254F9C 101085e5
	bl       BattleRandomFill         ; 02254FA0 04ebffeb
	ldr      r0, [pc, #0x64]          ; 02254FA4 64009fe5
	mov      r1, #0                   ; 02254FA8 0010a0e3
	mov      r2, #0xcf0               ; 02254FAC cf2ea0e3
	bl       MiCpuFill8               ; 02254FB0 f4cbf6eb
	add      r1, r6, #0x3e            ; 02254FB4 3e1086e2
	mov      r0, r6                   ; 02254FB8 0600a0e1
	add      r1, r1, #0x100           ; 02254FBC 011c81e2
	bl       BattleSetupLinkUnits     ; 02254FC0 b0f9ffeb
	mov      r0, r5                   ; 02254FC4 0500a0e1
	bl       BattleInit               ; 02254FC8 130000eb
	mov      r0, #0x38                ; 02254FCC 3800a0e3
	bl       BattleFlagsSet           ; 02254FD0 ec9effeb
	add      r0, r6, #0x100           ; 02254FD4 010c86e2
	ldrsh    r3, [r0, #0x3a]          ; 02254FD8 fa33d0e1
	; ptr 0x0225F4C4
	ldr      r2, [pc, #0x30]          ; 02254FDC 30209fe5
	; ptr 0x0225F534
	ldr      r1, [pc, #0x30]          ; 02254FE0 30109fe5
	ldr      r2, [r2, r3, lsl #2]     ; 02254FE4 032192e7
	str      r2, [r4, #0x10]          ; 02254FE8 102084e5
	ldr      r1, [r1, r3, lsl #2]     ; 02254FEC 031191e7
	str      r1, [r4, #0x24]          ; 02254FF0 241084e5
	ldrsh    r0, [r0, #0x3c]          ; 02254FF4 fc03d0e1
	bl       MusicPlay                ; 02254FF8 f8dbf8eb
	pop      {r4, r5, r6, pc}         ; 02254FFC 7080bde8
	.word    0x0225FAFC          ; 02255000
	; func pointer -> BattleTask
	.word    0x02255084          ; 02255004
	.word    0x00000202          ; 02255008
	; func pointer -> BattleTaskEnd
	.word    0x022550B8          ; 0225500C
	.word    0x0225FB7C          ; 02255010
	.word    0x0225F4C4          ; 02255014
	.word    0x0225F534          ; 02255018


BattleInit::
; General logic (not yet identified)
; arm at 0x0225501C, 0x68 bytes
; calls: BattleSub_02255120, BattleSub_0225BAF0, BattleLoadEffectData, BattleStepsAlloc
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225501C 38402de9
	mov      r5, r0                   ; 02255020 0050a0e1
	mov      r0, #7                   ; 02255024 0700a0e3
	bl       ModeChange               ; 02255028 b7baf8eb
	ldr      r4, [pc, #0x4c]          ; 0225502C 4c409fe5
	mov      r1, #0                   ; 02255030 0010a0e3
	str      r1, [r4, #0xc]           ; 02255034 0c1084e5
	mov      r0, r5                   ; 02255038 0500a0e1
	str      r1, [r4, #0x1c]          ; 0225503C 1c1084e5
	bl       BattleSub_02255120       ; 02255040 360000eb
	ldr      r0, [r4, #0x14]          ; 02255044 140094e5
	cmp      r0, #0                   ; 02255048 000050e3
	beq      .loc_02255054            ; 0225504C 0000000a
	bl       BattleSub_0225BAF0       ; 02255050 a61a00eb
.loc_02255054:
	bl       BattleLoadEffectData     ; 02255054 4ba8ffeb
	bl       BattleStepsAlloc         ; 02255058 1a0900eb
	mov      r0, #0x64                ; 0225505C 6400a0e3
	bl       EventFlagClear           ; 02255060 0d60f9eb
	mov      r0, #0x65                ; 02255064 6500a0e3
	bl       EventFlagClear           ; 02255068 0b60f9eb
	mov      r0, #0x66                ; 0225506C 6600a0e3
	bl       EventFlagClear           ; 02255070 0960f9eb
	mov      r0, #0x67                ; 02255074 6700a0e3
	bl       EventFlagClear           ; 02255078 0760f9eb
	pop      {r3, r4, r5, pc}         ; 0225507C 3880bde8
	.word    0x0225FAFC          ; 02255080


BattleTask::
; General logic (not yet identified)
; arm at 0x02255084, 0x34 bytes
; calls: BattleSub_0225BE4C, BattleUpdate, BattleUiUpdate
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02255084 10402de9
	bl       TaskGetCurrent           ; 02255088 2c90f8eb
	ldr      r1, [pc, #0x20]          ; 0225508C 20109fe5
	mov      r4, r0                   ; 02255090 0040a0e1
	ldr      r0, [r1, #0x14]          ; 02255094 140091e5
	cmp      r0, #0                   ; 02255098 000050e3
	beq      .loc_022550A4            ; 0225509C 0000000a
	bl       BattleSub_0225BE4C       ; 022550A0 691b00eb
.loc_022550A4:
	mov      r0, r4                   ; 022550A4 0400a0e1
	bl       BattleUpdate             ; 022550A8 300000eb
	bl       BattleUiUpdate           ; 022550AC 9ea8ffeb
	pop      {r4, pc}                 ; 022550B0 1080bde8
	.word    0x0225FAFC          ; 022550B4


BattleTaskEnd::
; General logic (not yet identified)
; arm at 0x022550B8, 0x68 bytes
; calls: BattleStepsFree, BattleUnload, BattleSub_0225BBA0, BattleSub_02255150
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 022550B8 18402de9
	sub      sp, sp, #4               ; 022550BC 04d04de2
	bl       TaskGetCurrent           ; 022550C0 1e90f8eb
	mov      r4, r0                   ; 022550C4 0040a0e1
	bl       BattleStepsFree          ; 022550C8 230900eb
	bl       BattleUnload             ; 022550CC 72a8ffeb
	ldr      r0, [pc, #0x44]          ; 022550D0 44009fe5
	ldr      r0, [r0, #0x14]          ; 022550D4 140090e5
	cmp      r0, #0                   ; 022550D8 000050e3
	beq      .loc_022550E4            ; 022550DC 0000000a
	bl       BattleSub_0225BBA0       ; 022550E0 ae1a00eb
.loc_022550E4:
	mov      r0, #0                   ; 022550E4 0000a0e3
	mov      r1, #5                   ; 022550E8 0510a0e3
	mov      r2, #0x3a                ; 022550EC 3a20a0e3
	mov      r3, #0x64                ; 022550F0 6430a0e3
	str      r0, [sp]                 ; 022550F4 00008de5
	bl       BlendSetPercent          ; 022550F8 71abf8eb
	mov      r0, r4                   ; 022550FC 0400a0e1
	bl       BattleSub_02255150       ; 02255100 120000eb
	bl       Display_02083B54         ; 02255104 92baf8eb
	ldr      r0, [pc, #0xc]           ; 02255108 0c009fe5
	mov      r1, #1                   ; 0225510C 0110a0e3
	str      r1, [r0, #0x20]          ; 02255110 201080e5
	add      sp, sp, #4               ; 02255114 04d08de2
	pop      {r3, r4, pc}             ; 02255118 1880bde8
	.word    0x0225FAFC          ; 0225511C


BattleSub_02255120::
; Leaf function (calls nothing)
; arm at 0x02255120, 0x30 bytes
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 02255120 0020a0e3
	ldr      r1, [pc, #0x1c]          ; 02255124 1c109fe5
	str      r2, [r0, #0x1c]          ; 02255128 1c2080e5
	str      r2, [r0, #0x20]          ; 0225512C 202080e5
	str      r2, [r0, #0x24]          ; 02255130 242080e5
	str      r2, [r1, #0x20]          ; 02255134 202081e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 02255138 0cc09fe5
	mov      r0, r2                   ; 0225513C 0200a0e1
	str      r2, [r1, #0xc]           ; 02255140 0c2081e5
	bx       ip                       ; 02255144 1cff2fe1
	.word    0x0225FAFC          ; 02255148
	.word    0x02088D2C          ; 0225514C


BattleSub_02255150::
; Leaf function (calls nothing)
; arm at 0x02255150, 0x20 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02255150 10402de9
	mov      r4, #0                   ; 02255154 0040a0e3
	str      r4, [r0, #0x1c]          ; 02255158 1c4080e5
	mov      r0, r4                   ; 0225515C 0400a0e1
	bl       ResourceRefRelease       ; 02255160 0fcff8eb
	mov      r0, r4                   ; 02255164 0400a0e1
	bl       Thunk_020E1280           ; 02255168 4430faeb
	pop      {r4, pc}                 ; 0225516C 1080bde8


BattleUpdate::
; Uses multiply instructions
; Contains a loop
; arm at 0x02255170, 0x160C bytes
; calls: TurnGetCurrentUnit, UnitsUpdateBonuses, BattleSub_0224F5DC, BattleSub_0223F664, BattleSub_02244498, BattleFindUnitIndex, BattleSub_02245000, BattleSub_0224492C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02255170 f04f2de9
	sub      sp, sp, #0xc             ; 02255174 0cd04de2
	mov      r7, r0                   ; 02255178 0070a0e1
	mov      fp, #1                   ; 0225517C 01b0a0e3
	ldr      r4, [pc, #0xf18]         ; 02255180 184f9fe5
	bl       TurnGetCurrentUnit       ; 02255184 eab4ffeb
	ldr      r1, [r7, #0x1c]          ; 02255188 1c1097e5
	ldr      r8, [pc, #0xf10]         ; 0225518C 108f9fe5
	mov      r5, r0                   ; 02255190 0050a0e1
	cmp      r1, r8                   ; 02255194 080051e1
	bgt      .loc_0225536C            ; 02255198 730000ca
	mov      r6, #0x3d4               ; 0225519C f56fa0e3
	cmp      r1, r8                   ; 022551A0 080051e1
	movge    r5, r6                   ; 022551A4 0650a0a1
	bge      .loc_02255FD4            ; 022551A8 890300aa
	ldr      r8, [pc, #0xef4]         ; 022551AC f48e9fe5
	cmp      r1, r8                   ; 022551B0 080051e1
	bgt      .loc_022552AC            ; 022551B4 3c0000ca
	bge      .loc_02255B54            ; 022551B8 650200aa
	cmp      r1, #0xd3                ; 022551BC d30051e3
	bgt      .loc_0225524C            ; 022551C0 210000ca
	cmp      r1, #0xcb                ; 022551C4 cb0051e3
	mov      sb, #3                   ; 022551C8 0390a0e3
	blt      .loc_022551F0            ; 022551CC 070000ba
	cmp      r1, #0xcb                ; 022551D0 cb0051e3
	beq      .loc_0225586C            ; 022551D4 a401000a
	cmp      r1, #0xd2                ; 022551D8 d20051e3
	beq      .loc_02255898            ; 022551DC ad01000a
	cmp      r1, #0xd3                ; 022551E0 d30051e3
	beq      .loc_022558C4            ; 022551E4 b601000a
	add      sp, sp, #0xc             ; 022551E8 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022551EC f08fbde8
.loc_022551F0:
	cmp      r1, #0xc8                ; 022551F0 c80051e3
	mvn      r8, #0                   ; 022551F4 0080e0e3
	mov      r6, #0x114               ; 022551F8 456fa0e3
	bgt      .loc_02255228            ; 022551FC 090000ca
	cmp      r1, #0xc8                ; 02255200 c80051e3
	mov      sl, #0xc8                ; 02255204 c8a0a0e3
	bge      .loc_02255750            ; 02255208 500100aa
	cmp      r1, #3                   ; 0225520C 030051e3
	addls    pc, pc, r1, lsl #2       ; 02255210 01f18f90
	b        .loc_0225676C            ; 02255214 540500ea
.loc_02255218:
	b        .loc_02255508            ; 02255218 ba0000ea
.loc_0225521C:
	b        .loc_02255590            ; 0225521C db0000ea
.loc_02255220:
	b        .loc_02255640            ; 02255220 060100ea
.loc_02255224:
	b        .loc_02255728            ; 02255224 3f0100ea
.loc_02255228:
	cmp      r1, #0xc9                ; 02255228 c90051e3
	bgt      .loc_0225523C            ; 0225522C 020000ca
	beq      .loc_02255794            ; 02255230 5701000a
	add      sp, sp, #0xc             ; 02255234 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255238 f08fbde8
.loc_0225523C:
	cmp      r1, #0xca                ; 0225523C ca0051e3
	beq      .loc_022557D8            ; 02255240 6401000a
	add      sp, sp, #0xc             ; 02255244 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255248 f08fbde8
.loc_0225524C:
	cmp      r1, #0x190               ; 0225524C 190e51e3
	bgt      .loc_02255270            ; 02255250 060000ca
	cmp      r1, #0x190               ; 02255254 190e51e3
	mov      r6, #0x258               ; 02255258 966fa0e3
	bge      .loc_0225594C            ; 0225525C ba0100aa
	cmp      r1, #0x12c               ; 02255260 4b0f51e3
	beq      .loc_02255934            ; 02255264 b201000a
	add      sp, sp, #0xc             ; 02255268 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225526C f08fbde8
.loc_02255270:
	sub      r0, r8, #2               ; 02255270 020048e2
	cmp      r1, r0                   ; 02255274 000051e1
	mov      sb, #0x258               ; 02255278 969fa0e3
	mov      r0, #0x114               ; 0225527C 450fa0e3
	bgt      .loc_02255298            ; 02255280 040000ca
	sub      r2, r8, #2               ; 02255284 022048e2
	cmp      r1, r2                   ; 02255288 020051e1
	beq      .loc_02255ADC            ; 0225528C 1202000a
	add      sp, sp, #0xc             ; 02255290 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255294 f08fbde8
.loc_02255298:
	sub      r0, r8, #1               ; 02255298 010048e2
	cmp      r1, r0                   ; 0225529C 000051e1
	beq      .loc_02255B34            ; 022552A0 2302000a
	add      sp, sp, #0xc             ; 022552A4 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022552A8 f08fbde8
.loc_022552AC:
	add      r0, r8, #0x64            ; 022552AC 640088e2
	cmp      r1, r0                   ; 022552B0 000051e1
	mov      sl, #0x114               ; 022552B4 45afa0e3
	bgt      .loc_02255320            ; 022552B8 180000ca
	cmp      r1, r0                   ; 022552BC 000051e1
	movge    r8, #0x258               ; 022552C0 968fa0a3
	movge    r5, sl                   ; 022552C4 0a50a0a1
	bge      .loc_02255D28            ; 022552C8 960200aa
	cmp      r1, #0x1f4               ; 022552CC 7d0f51e3
	mov      sb, #0x258               ; 022552D0 969fa0e3
	bgt      .loc_022552F4            ; 022552D4 060000ca
	cmp      r1, #0x1f4               ; 022552D8 7d0f51e3
	mvn      r8, #0                   ; 022552DC 0080e0e3
	bge      .loc_02255C08            ; 022552E0 480200aa
	cmp      r1, #0x194               ; 022552E4 650f51e3
	beq      .loc_02255B70            ; 022552E8 2002000a
	add      sp, sp, #0xc             ; 022552EC 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022552F0 f08fbde8
.loc_022552F4:
	add      r0, r8, #0x62            ; 022552F4 620088e2
	cmp      r1, r0                   ; 022552F8 000051e1
	bgt      .loc_0225530C            ; 022552FC 020000ca
	beq      .loc_02255CE8            ; 02255300 7802000a
	add      sp, sp, #0xc             ; 02255304 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255308 f08fbde8
.loc_0225530C:
	add      r0, r8, #0x63            ; 0225530C 630088e2
	cmp      r1, r0                   ; 02255310 000051e1
	beq      .loc_02255D04            ; 02255314 7a02000a
	add      sp, sp, #0xc             ; 02255318 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225531C f08fbde8
.loc_02255320:
	cmp      r1, #0x258               ; 02255320 960f51e3
	mov      sb, #0x258               ; 02255324 969fa0e3
	bgt      .loc_02255344            ; 02255328 050000ca
	cmp      r1, #0x258               ; 0225532C 960f51e3
	bge      .loc_02255E00            ; 02255330 b20200aa
	cmp      r1, #0x1f8               ; 02255334 7e0f51e3
	beq      .loc_02255DE0            ; 02255338 a802000a
	add      sp, sp, #0xc             ; 0225533C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255340 f08fbde8
.loc_02255344:
	cmp      r1, #0x2bc               ; 02255344 af0f51e3
	bgt      .loc_02255358            ; 02255348 020000ca
	beq      .loc_02255E2C            ; 0225534C b602000a
	add      sp, sp, #0xc             ; 02255350 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255354 f08fbde8
.loc_02255358:
	rsb      r0, r8, #0x450           ; 02255358 450e68e2
	cmp      r1, r0                   ; 0225535C 000051e1
	beq      .loc_02255F54            ; 02255360 fb02000a
	add      sp, sp, #0xc             ; 02255364 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255368 f08fbde8
.loc_0225536C:
	ldr      sb, [pc, #0xd38]         ; 0225536C 389d9fe5
	mov      r8, #3                   ; 02255370 0380a0e3
	cmp      r1, sb                   ; 02255374 090051e1
	mov      sl, #0x3d4               ; 02255378 f5afa0e3
	bgt      .loc_0225542C            ; 0225537C 2a0000ca
	cmp      r1, sb                   ; 02255380 090051e1
	mov      r6, #0xc8                ; 02255384 c860a0e3
	bge      .loc_02256410            ; 02255388 200400aa
	cmp      r1, #0x3d4               ; 0225538C f50f51e3
	bgt      .loc_022553E0            ; 02255390 120000ca
	bge      .loc_022561BC            ; 02255394 880300aa
	cmp      r1, #0x2c0               ; 02255398 0b0d51e3
	bgt      .loc_022553B8            ; 0225539C 050000ca
	bge      .loc_02256118            ; 022553A0 5c0300aa
	sub      r0, sb, #0x12c           ; 022553A4 4b0f49e2
	cmp      r1, r0                   ; 022553A8 000051e1
	beq      .loc_02256078            ; 022553AC 3103000a
	add      sp, sp, #0xc             ; 022553B0 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022553B4 f08fbde8
.loc_022553B8:
	cmp      r1, #0x320               ; 022553B8 320e51e3
	bgt      .loc_022553CC            ; 022553BC 020000ca
	beq      .loc_02256154            ; 022553C0 6303000a
	add      sp, sp, #0xc             ; 022553C4 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022553C8 f08fbde8
.loc_022553CC:
	sub      r0, sb, #0xca            ; 022553CC ca0049e2
	cmp      r1, r0                   ; 022553D0 000051e1
	beq      .loc_0225617C            ; 022553D4 6803000a
	add      sp, sp, #0xc             ; 022553D8 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022553DC f08fbde8
.loc_022553E0:
	cmp      r1, #0x3e8               ; 022553E0 fa0f51e3
	bgt      .loc_02255400            ; 022553E4 050000ca
	bge      .loc_0225627C            ; 022553E8 a30300aa
	sub      r0, sb, #0x16            ; 022553EC 160049e2
	cmp      r1, r0                   ; 022553F0 000051e1
	beq      .loc_0225620C            ; 022553F4 8403000a
	add      sp, sp, #0xc             ; 022553F8 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022553FC f08fbde8
.loc_02255400:
	sub      r0, sb, #2               ; 02255400 020049e2
	cmp      r1, r0                   ; 02255404 000051e1
	bgt      .loc_02255418            ; 02255408 020000ca
	beq      .loc_022562A4            ; 0225540C a403000a
	add      sp, sp, #0xc             ; 02255410 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255414 f08fbde8
.loc_02255418:
	sub      r0, sb, #1               ; 02255418 010049e2
	cmp      r1, r0                   ; 0225541C 000051e1
	beq      .loc_022562C4            ; 02255420 a703000a
	add      sp, sp, #0xc             ; 02255424 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255428 f08fbde8
.loc_0225542C:
	add      r0, sb, #0x63            ; 0225542C 630089e2
	cmp      r1, r0                   ; 02255430 000051e1
	mov      r8, #0x114               ; 02255434 458fa0e3
	bgt      .loc_02255490            ; 02255438 140000ca
	cmp      r1, r0                   ; 0225543C 000051e1
	bge      .loc_022564F4            ; 02255440 2b0400aa
	add      r0, sb, #2               ; 02255444 020089e2
	cmp      r1, r0                   ; 02255448 000051e1
	bgt      .loc_02255464            ; 0225544C 040000ca
	bge      .loc_02256474            ; 02255450 070400aa
	cmp      r1, #0x3ec               ; 02255454 fb0f51e3
	beq      .loc_02256454            ; 02255458 fd03000a
	add      sp, sp, #0xc             ; 0225545C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255460 f08fbde8
.loc_02255464:
	add      r0, sb, #0x61            ; 02255464 610089e2
	cmp      r1, r0                   ; 02255468 000051e1
	bgt      .loc_0225547C            ; 0225546C 020000ca
	beq      .loc_02256498            ; 02255470 0804000a
	add      sp, sp, #0xc             ; 02255474 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255478 f08fbde8
.loc_0225547C:
	add      r0, sb, #0x62            ; 0225547C 620089e2
	cmp      r1, r0                   ; 02255480 000051e1
	beq      .loc_022564D8            ; 02255484 1304000a
	add      sp, sp, #0xc             ; 02255488 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225548C f08fbde8
.loc_02255490:
	cmp      r1, #0x450               ; 02255490 450e51e3
	mov      sl, #0xc8                ; 02255494 c8a0a0e3
	bgt      .loc_022554B8            ; 02255498 060000ca
	cmp      r1, #0x450               ; 0225549C 450e51e3
	bge      .loc_02256554            ; 022554A0 2b0400aa
	add      r0, sb, #0x64            ; 022554A4 640089e2
	cmp      r1, r0                   ; 022554A8 000051e1
	beq      .loc_02256528            ; 022554AC 1d04000a
	add      sp, sp, #0xc             ; 022554B0 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022554B4 f08fbde8
.loc_022554B8:
	add      r0, sb, #0x68            ; 022554B8 680089e2
	cmp      r1, r0                   ; 022554BC 000051e1
	bgt      .loc_022554F8            ; 022554C0 0c0000ca
	add      r0, sb, #0x66            ; 022554C4 660089e2
	cmp      r1, r0                   ; 022554C8 000051e1
	addlt    sp, sp, #0xc             ; 022554CC 0cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022554D0 f08fbdb8
	beq      .loc_0225659C            ; 022554D4 3004000a
	add      r0, sb, #0x67            ; 022554D8 670089e2
	cmp      r1, r0                   ; 022554DC 000051e1
	beq      .loc_022565EC            ; 022554E0 4104000a
	add      r0, sb, #0x68            ; 022554E4 680089e2
	cmp      r1, r0                   ; 022554E8 000051e1
	beq      .loc_022566B4            ; 022554EC 7004000a
	add      sp, sp, #0xc             ; 022554F0 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022554F4 f08fbde8
.loc_022554F8:
	cmp      r1, #0x7d0               ; 022554F8 7d0e51e3
	beq      .loc_02256738            ; 022554FC 8d04000a
	add      sp, sp, #0xc             ; 02255500 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255504 f08fbde8
.loc_02255508:
	ldr      r5, [pc, #0xba0]         ; 02255508 a05b9fe5
	mov      r8, #0                   ; 0225550C 0080a0e3
.loc_02255510:
	mla      r0, r8, r6, r5           ; 02255510 985620e0
	ldrsh    r0, [r0, #0x28]          ; 02255514 f802d0e1
	cmp      r0, #0                   ; 02255518 000050e3
	blt      .loc_0225552C            ; 0225551C 020000ba
	lsl      r0, r8, #0x10            ; 02255520 0808a0e1
	asr      r0, r0, #0x10            ; 02255524 4008a0e1
	bl       UnitsUpdateBonuses       ; 02255528 3bf2ffeb
.loc_0225552C:
	add      r8, r8, #1               ; 0225552C 018088e2
	cmp      r8, #0xb                 ; 02255530 0b0058e3
	blt      .loc_02255510            ; 02255534 f5ffffba
	bl       BattleSub_0224F5DC       ; 02255538 27e8ffeb
	mov      r5, #0x14                ; 0225553C 1450a0e3
	mov      r0, fp                   ; 02255540 0b00a0e1
	mov      r1, #0                   ; 02255544 0010a0e3
	mov      r2, fp                   ; 02255548 0b20a0e1
	mov      r3, r5                   ; 0225554C 0530a0e1
	bl       ScreenEffectStart        ; 02255550 a590f8eb
	mov      r0, #0                   ; 02255554 0000a0e3
	mov      r3, r5                   ; 02255558 0530a0e1
	mov      r1, fp                   ; 0225555C 0b10a0e1
	mov      r2, fp                   ; 02255560 0b20a0e1
	bl       ScreenEffectStart        ; 02255564 a090f8eb
	ldr      r0, [r7, #0x1c]          ; 02255568 1c0097e5
	add      sp, sp, #0xc             ; 0225556C 0cd08de2
	add      r0, r0, #1               ; 02255570 010080e2
	str      r0, [r7, #0x1c]          ; 02255574 1c0087e5
	mov      r0, #0                   ; 02255578 0000a0e3
	strh     r0, [r4, #2]             ; 0225557C b200c4e1
	strh     r0, [r4, #6]             ; 02255580 b600c4e1
	strb     r0, [r4, #0x41]          ; 02255584 4100c4e5
	str      r0, [r4, #0x28]          ; 02255588 280084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225558C f08fbde8
.loc_02255590:
	mov      r0, fp                   ; 02255590 0b00a0e1
	bl       ScreenEffectIsIdle       ; 02255594 e190f8eb
	cmp      r0, #0                   ; 02255598 000050e3
	addeq    sp, sp, #0xc             ; 0225559C 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022555A0 f08fbd08
	ldr      r0, [r4, #0x14]          ; 022555A4 140094e5
	cmp      r0, #0                   ; 022555A8 000050e3
	beq      .loc_022555B8            ; 022555AC 0100000a
	mov      r0, fp                   ; 022555B0 0b00a0e1
	b        .loc_022555BC            ; 022555B4 000000ea
.loc_022555B8:
	mov      r0, #0                   ; 022555B8 0000a0e3
.loc_022555BC:
	bl       BattleSub_0223F664       ; 022555BC 28a8ffeb
	ldr      r0, [r7, #0x1c]          ; 022555C0 1c0097e5
	add      r0, r0, #1               ; 022555C4 010080e2
	str      r0, [r7, #0x1c]          ; 022555C8 1c0087e5
	ldr      r0, [r4, #0x10]          ; 022555CC 100094e5
	lsl      r0, r0, #0x10            ; 022555D0 0008a0e1
	asr      r0, r0, #0x10            ; 022555D4 4008a0e1
	bl       BattleSub_02244498       ; 022555D8 aebbffeb
	mov      r4, #2                   ; 022555DC 0240a0e3
	mov      r0, #0                   ; 022555E0 0000a0e3
	mov      r1, r4                   ; 022555E4 0410a0e1
	bl       BattleFindUnitIndex      ; 022555E8 1becffeb
	mov      r0, fp                   ; 022555EC 0b00a0e1
	mov      r1, r4                   ; 022555F0 0410a0e1
	bl       BattleFindUnitIndex      ; 022555F4 18ecffeb
	mov      r0, r4                   ; 022555F8 0400a0e1
	mov      r1, r4                   ; 022555FC 0410a0e1
	bl       BattleFindUnitIndex      ; 02255600 15ecffeb
	mov      r0, #3                   ; 02255604 0300a0e3
	mov      r1, r4                   ; 02255608 0410a0e1
	bl       BattleFindUnitIndex      ; 0225560C 12ecffeb
	mov      r1, r4                   ; 02255610 0410a0e1
	mov      r0, #4                   ; 02255614 0400a0e3
	bl       BattleFindUnitIndex      ; 02255618 0fecffeb
	bl       BattleSub_02245000       ; 0225561C 77beffeb
	bl       BattleSub_0224492C       ; 02255620 c1bcffeb
	mov      r0, #0                   ; 02255624 0000a0e3
	mov      r2, fp                   ; 02255628 0b20a0e1
	mov      r1, r0                   ; 0225562C 0010a0e1
	mov      r3, #0x14                ; 02255630 1430a0e3
	bl       ScreenEffectStart        ; 02255634 6c90f8eb
	add      sp, sp, #0xc             ; 02255638 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225563C f08fbde8
.loc_02255640:
	bl       BattleSub_0223F6DC       ; 02255640 25a8ffeb
	cmp      r0, #0                   ; 02255644 000050e3
	ldrsheq  r0, [r4, #6]             ; 02255648 f600d401
	cmpeq    r0, #0                   ; 0225564C 00005003
	bne      .loc_022556A4            ; 02255650 1300001a
	bl       BattleSub_0223F6B8       ; 02255654 17a8ffeb
	bl       BattleSub_0224F638       ; 02255658 f6e7ffeb
	ldr      r0, [r4, #0x24]          ; 0225565C 240094e5
	bl       BattleSub_0224F760       ; 02255660 3ee8ffeb
	bl       BattleSub_0224F93C       ; 02255664 b4e8ffeb
	mov      r5, #0                   ; 02255668 0050a0e3
	mov      r0, r5                   ; 0225566C 0500a0e1
	bl       BattleSub_0223BC00       ; 02255670 6299ffeb
	bl       TurnOrderBuild           ; 02255674 bbe9ffeb
.loc_02255678:
	bl       TurnNext                 ; 02255678 69eaffeb
	bl       TurnPlatesUpdate         ; 0225567C 9ab1ffeb
	add      r5, r5, #1               ; 02255680 015085e2
	cmp      r5, #6                   ; 02255684 060055e3
	blt      .loc_02255678            ; 02255688 faffffba
	mov      r0, #1                   ; 0225568C 0100a0e3
	bl       BattleSub_022427D0       ; 02255690 4eb4ffeb
	ldrsh    r0, [r4, #6]             ; 02255694 f600d4e1
	add      r0, r0, #1               ; 02255698 010080e2
.loc_0225569C:
	strh     r0, [r4, #6]             ; 0225569C b600c4e1
	b        .loc_022556E4            ; 022556A0 0f0000ea
.loc_022556A4:
	ldrsh    r0, [r4, #6]             ; 022556A4 f600d4e1
	cmp      r0, #1                   ; 022556A8 010050e3
	bne      .loc_022556CC            ; 022556AC 0600001a
	mov      r0, #1                   ; 022556B0 0100a0e3
	mov      r2, r0                   ; 022556B4 0020a0e1
	mov      r1, #0                   ; 022556B8 0010a0e3
	mov      r3, #0x14                ; 022556BC 1430a0e3
	bl       ScreenEffectStart        ; 022556C0 4990f8eb
	mov      r0, #2                   ; 022556C4 0200a0e3
	b        .loc_0225569C            ; 022556C8 f3ffffea
.loc_022556CC:
	cmp      r0, #2                   ; 022556CC 020050e3
	bne      .loc_022556E4            ; 022556D0 0300001a
	mov      r0, #1                   ; 022556D4 0100a0e3
	bl       ScreenEffectIsIdle       ; 022556D8 9090f8eb
	cmp      r0, #0                   ; 022556DC 000050e3
	strhne   sb, [r4, #6]             ; 022556E0 b690c411
.loc_022556E4:
	ldrsh    r0, [r4, #2]             ; 022556E4 f200d4e1
	cmp      r0, #0                   ; 022556E8 000050e3
	bne      .loc_02255704            ; 022556EC 0400001a
	bl       BattleSub_0223F708       ; 022556F0 04a8ffeb
	cmp      r0, #0                   ; 022556F4 000050e3
	ldrsheq  r0, [r4, #2]             ; 022556F8 f200d401
	addeq    r0, r0, #1               ; 022556FC 01008002
	strheq   r0, [r4, #2]             ; 02255700 b200c401
.loc_02255704:
	ldrsh    r0, [r4, #6]             ; 02255704 f600d4e1
	cmp      r0, #3                   ; 02255708 030050e3
	addne    sp, sp, #0xc             ; 0225570C 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255710 f08fbd18
	ldrsh    r0, [r4, #2]             ; 02255714 f200d4e1
	add      sp, sp, #0xc             ; 02255718 0cd08de2
	cmp      r0, #0                   ; 0225571C 000050e3
	strne    sb, [r7, #0x1c]          ; 02255720 1c908715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255724 f08fbde8
.loc_02255728:
	mov      r0, fp                   ; 02255728 0b00a0e1
	bl       ScreenEffectIsIdle       ; 0225572C 7b90f8eb
	cmp      r0, #0                   ; 02255730 000050e3
	addeq    sp, sp, #0xc             ; 02255734 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255738 f08fbd08
	mov      r0, #0                   ; 0225573C 0000a0e3
	str      sl, [r7, #0x1c]          ; 02255740 1ca087e5
	bl       BattleSub_0224451C       ; 02255744 74bbffeb
	add      sp, sp, #0xc             ; 02255748 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225574C f08fbde8
.loc_02255750:
	bl       TurnPlatesMoving         ; 02255750 80b2ffeb
	cmp      r0, #0                   ; 02255754 000050e3
	addne    sp, sp, #0xc             ; 02255758 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225575C f08fbd18
	bl       BattleRandomFill         ; 02255760 14e9ffeb
	mov      r0, #0xc9                ; 02255764 c900a0e3
	str      r0, [r7, #0x1c]          ; 02255768 1c0087e5
	bl       UnitsStartRound          ; 0225576C 82f4ffeb
	cmp      r5, #0                   ; 02255770 000055e3
	addlt    sp, sp, #0xc             ; 02255774 0cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255778 f08fbdb8
	smulbb   r1, r5, r6               ; 0225577C 850661e1
	ldr      r0, [pc, #0x92c]         ; 02255780 2c099fe5
	strh     fp, [r0, r1]             ; 02255784 b1b080e1
	bl       TurnClearActed           ; 02255788 94eaffeb
	add      sp, sp, #0xc             ; 0225578C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255790 f08fbde8
.loc_02255794:
	bl       BattleSub_02242248       ; 02255794 abb2ffeb
	cmp      r0, #1                   ; 02255798 010050e3
	addne    sp, sp, #0xc             ; 0225579C 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022557A0 f08fbd18
	mov      r4, #0                   ; 022557A4 0040a0e3
.loc_022557A8:
	bl       BattleSub_02242170       ; 022557A8 70b2ffeb
	cmp      r0, #6                   ; 022557AC 060050e3
	bge      .loc_022557C8            ; 022557B0 040000aa
	bl       BattleSub_0224261C       ; 022557B4 98b3ffeb
	bl       BattleSub_02250070       ; 022557B8 2ceaffeb
	bl       TurnPlatesUpdate         ; 022557BC 4ab1ffeb
	add      r4, r4, #1               ; 022557C0 014084e2
	b        .loc_022557A8            ; 022557C4 f7ffffea
.loc_022557C8:
	mov      r0, #0xca                ; 022557C8 ca00a0e3
	add      sp, sp, #0xc             ; 022557CC 0cd08de2
	str      r0, [r7, #0x1c]          ; 022557D0 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022557D4 f08fbde8
.loc_022557D8:
	strh     r5, [r4, #0x3a]          ; 022557D8 ba53c4e1
	cmp      r5, #0                   ; 022557DC 000055e3
	addlt    sp, sp, #0xc             ; 022557E0 0cd08db2
	strb     r8, [r4, #0x3f]          ; 022557E4 3f80c4e5
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022557E8 f08fbdb8
	ldr      r0, [r4, #0x28]          ; 022557EC 280094e5
	add      r0, r0, #1               ; 022557F0 010080e2
	str      r0, [r4, #0x28]          ; 022557F4 280084e5
	bl       BattleSub_0224FFD4       ; 022557F8 f5e9ffeb
	mov      r0, #0                   ; 022557FC 0000a0e3
	strb     r0, [r4, #0x41]          ; 02255800 4100c4e5
	smulbb   r2, r5, r6               ; 02255804 850662e1
	ldr      r1, [pc, #0x8a8]         ; 02255808 a8189fe5
	ldr      r0, [pc, #0x8a8]         ; 0225580C a8089fe5
	strb     r8, [r1, r2]             ; 02255810 0280c1e7
	ldrsb    r0, [r0, r2]             ; 02255814 d20090e1
	strb     r0, [r4]                 ; 02255818 0000c4e5
	ldr      r0, [r4, #0x14]          ; 0225581C 140094e5
	cmp      r0, #0                   ; 02255820 000050e3
	moveq    r0, #0                   ; 02255824 0000a003
	streq    r0, [r4, #0x18]          ; 02255828 18008405
	moveq    r0, #0x12c               ; 0225582C 4b0fa003
	addeq    sp, sp, #0xc             ; 02255830 0cd08d02
	streq    r0, [r7, #0x1c]          ; 02255834 1c008705
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255838 f08fbd08
	bl       BattleRandomFill         ; 0225583C dde8ffeb
	cmp      r5, #6                   ; 02255840 060055e3
	bge      .loc_02255854            ; 02255844 020000aa
	bl       BattleSub_0224FC3C       ; 02255848 fbe8ffeb
	bl       BattleSub_0225BC5C       ; 0225584C 021900eb
	b        .loc_0225585C            ; 02255850 010000ea
.loc_02255854:
	bl       BattleSub_0224FC3C       ; 02255854 f8e8ffeb
	bl       BattleSub_0225BC84       ; 02255858 091900eb
.loc_0225585C:
	mov      r0, #0xcb                ; 0225585C cb00a0e3
	add      sp, sp, #0xc             ; 02255860 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255864 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255868 f08fbde8
.loc_0225586C:
	bl       BattleSub_0225BC1C       ; 0225586C ea1800eb
	cmp      r0, #0                   ; 02255870 000050e3
	moveq    r0, #0                   ; 02255874 0000a003
	streq    r0, [r4, #0x18]          ; 02255878 18008405
	moveq    r0, #0x12c               ; 0225587C 4b0fa003
	streq    r0, [r7, #0x1c]          ; 02255880 1c008705
	bl       BattleSub_0225BC3C       ; 02255884 ec1800eb
	cmp      r0, #0                   ; 02255888 000050e3
	add      sp, sp, #0xc             ; 0225588C 0cd08de2
	strne    r6, [r7, #0x1c]          ; 02255890 1c608715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255894 f08fbde8
.loc_02255898:
	bl       BattleSub_0223C770       ; 02255898 b49bffeb
	cmp      r0, #0                   ; 0225589C 000050e3
	addne    sp, sp, #0xc             ; 022558A0 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022558A4 f08fbd18
	ldrsh    r0, [r4, #4]             ; 022558A8 f400d4e1
	bl       BattleSub_02242838       ; 022558AC e1b3ffeb
	ldr      r0, [r7, #0x1c]          ; 022558B0 1c0097e5
	add      sp, sp, #0xc             ; 022558B4 0cd08de2
	add      r0, r0, #1               ; 022558B8 010080e2
	str      r0, [r7, #0x1c]          ; 022558BC 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022558C0 f08fbde8
.loc_022558C4:
	bl       TurnPlatesMoving         ; 022558C4 23b2ffeb
	cmp      r0, #0                   ; 022558C8 000050e3
	addne    sp, sp, #0xc             ; 022558CC 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022558D0 f08fbd18
	cmp      r5, #6                   ; 022558D4 060055e3
	bge      .loc_02255908            ; 022558D8 0a0000aa
	bl       BattleSub_02253F78       ; 022558DC a5f9ffeb
	mov      r0, #0x1f4               ; 022558E0 7d0fa0e3
	str      r0, [r7, #0x1c]          ; 022558E4 1c0087e5
	ldr      r0, [r4, #0x14]          ; 022558E8 140094e5
	cmp      r0, #0                   ; 022558EC 000050e3
	addeq    sp, sp, #0xc             ; 022558F0 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022558F4 f08fbd08
	mov      r0, #0x1e                ; 022558F8 1e00a0e3
	bl       BattleSub_0225B734       ; 022558FC 8c1700eb
	add      sp, sp, #0xc             ; 02255900 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255904 f08fbde8
.loc_02255908:
	ldr      r0, [r4, #0x14]          ; 02255908 140094e5
	cmp      r0, #0                   ; 0225590C 000050e3
	addne    r0, r8, #0x63            ; 02255910 63008812
	addne    sp, sp, #0xc             ; 02255914 0cd08d12
	strne    r0, [r7, #0x1c]          ; 02255918 1c008715
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225591C f08fbd18
	bl       BattleSub_02253C44       ; 02255920 c7f8ffeb
	add      r0, r8, #0x62            ; 02255924 620088e2
	add      sp, sp, #0xc             ; 02255928 0cd08de2
	str      r0, [r7, #0x1c]          ; 0225592C 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255930 f08fbde8
.loc_02255934:
	bl       BattleSub_0225677C       ; 02255934 900300eb
	cmp      r0, #0                   ; 02255938 000050e3
	movne    r0, #0x190               ; 0225593C 190ea013
	add      sp, sp, #0xc             ; 02255940 0cd08de2
	strne    r0, [r7, #0x1c]          ; 02255944 1c008715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255948 f08fbde8
.loc_0225594C:
	cmp      r5, #6                   ; 0225594C 060055e3
	strblt   fp, [r4, #0x3d]          ; 02255950 3db0c4b5
	movge    r0, #0                   ; 02255954 0000a0a3
	strbge   r0, [r4, #0x3d]          ; 02255958 3d00c4a5
	mov      r0, r5                   ; 0225595C 0500a0e1
	bl       UnitCheckCanAct          ; 02255960 9b0400eb
	cmp      r0, #4                   ; 02255964 040050e3
	addls    pc, pc, r0, lsl #2       ; 02255968 00f18f90
	b        .loc_0225676C            ; 0225596C 7e0300ea
.loc_02255970:
	b        .loc_02255984            ; 02255970 030000ea
.loc_02255974:
	b        .loc_02255A28            ; 02255974 2b0000ea
.loc_02255978:
	b        .loc_02255A50            ; 02255978 340000ea
.loc_0225597C:
	b        .loc_02255A90            ; 0225597C 430000ea
.loc_02255980:
	b        .loc_02255AB4            ; 02255980 4b0000ea
.loc_02255984:
	mov      r0, r5                   ; 02255984 0500a0e1
	bl       BattleGetAttackCount     ; 02255988 c7efffeb
	strh     r0, [r4, #4]             ; 0225598C b400c4e1
	ldrsh    r0, [r4, #4]             ; 02255990 f400d4e1
	cmp      r0, #1                   ; 02255994 010050e3
	ble      .loc_022559B0            ; 02255998 040000da
	bl       BattleSub_0223C74C       ; 0225599C 6a9bffeb
	mov      r0, #0xd2                ; 022559A0 d200a0e3
	add      sp, sp, #0xc             ; 022559A4 0cd08de2
	str      r0, [r7, #0x1c]          ; 022559A8 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022559AC f08fbde8
.loc_022559B0:
	ldr      r0, [r4, #0x14]          ; 022559B0 140094e5
	cmp      r0, #0                   ; 022559B4 000050e3
	bne      .loc_022559EC            ; 022559B8 0b00001a
	cmp      r5, #6                   ; 022559BC 060055e3
	bge      .loc_022559D8            ; 022559C0 040000aa
	bl       BattleSub_02253F78       ; 022559C4 6bf9ffeb
	mov      r0, #0x1f4               ; 022559C8 7d0fa0e3
	add      sp, sp, #0xc             ; 022559CC 0cd08de2
	str      r0, [r7, #0x1c]          ; 022559D0 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022559D4 f08fbde8
.loc_022559D8:
	bl       BattleSub_02253C44       ; 022559D8 99f8ffeb
	ldr      r0, [pc, #0x6dc]         ; 022559DC dc069fe5
	add      sp, sp, #0xc             ; 022559E0 0cd08de2
	str      r0, [r7, #0x1c]          ; 022559E4 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022559E8 f08fbde8
.loc_022559EC:
	cmp      r5, #6                   ; 022559EC 060055e3
	bge      .loc_02255A10            ; 022559F0 060000aa
	mov      r0, #0x1e                ; 022559F4 1e00a0e3
	bl       BattleSub_0225B734       ; 022559F8 4d1700eb
	bl       BattleSub_02253F78       ; 022559FC 5df9ffeb
	mov      r0, #0x1f4               ; 02255A00 7d0fa0e3
	add      sp, sp, #0xc             ; 02255A04 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255A08 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255A0C f08fbde8
.loc_02255A10:
	mvn      r0, #0                   ; 02255A10 0000e0e3
	bl       BattleSub_0225B734       ; 02255A14 461700eb
	ldr      r0, [pc, #0x6a4]         ; 02255A18 a4069fe5
	add      sp, sp, #0xc             ; 02255A1C 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255A20 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255A24 f08fbde8
.loc_02255A28:
	str      r6, [r7, #0x1c]          ; 02255A28 1c6087e5
	mov      r0, #0                   ; 02255A2C 0000a0e3
	strb     r0, [r4, #0x3e]          ; 02255A30 3e00c4e5
	bl       BattleStepsClear         ; 02255A34 d90600eb
	ldr      r0, [pc, #0x688]         ; 02255A38 88069fe5
	bl       BattleSub_02257688       ; 02255A3C 110700eb
	mov      r0, #0x2bc               ; 02255A40 af0fa0e3
	add      sp, sp, #0xc             ; 02255A44 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255A48 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255A4C f08fbde8
.loc_02255A50:
	mov      r0, r5                   ; 02255A50 0500a0e1
	bl       UnitConfusedAction       ; 02255A54 970400eb
	ldr      r0, [r4, #0x14]          ; 02255A58 140094e5
	cmp      r0, #0                   ; 02255A5C 000050e3
	streq    r6, [r7, #0x1c]          ; 02255A60 1c608705
	beq      .loc_02255A80            ; 02255A64 0500000a
	ldrb     r0, [r4, #0x3d]          ; 02255A68 3d00d4e5
	cmp      r0, #0                   ; 02255A6C 000050e3
	ldrne    r0, [pc, #0x654]         ; 02255A70 54069f15
	strne    r0, [r7, #0x1c]          ; 02255A74 1c008715
	ldreq    r0, [pc, #0x628]         ; 02255A78 28069f05
	streq    r0, [r7, #0x1c]          ; 02255A7C 1c008705
.loc_02255A80:
	mov      r0, #0                   ; 02255A80 0000a0e3
	bl       Sub_022424D0             ; 02255A84 91b2ffeb
	add      sp, sp, #0xc             ; 02255A88 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255A8C f08fbde8
.loc_02255A90:
	str      r6, [r7, #0x1c]          ; 02255A90 1c6087e5
	strb     fp, [r4, #0x3e]          ; 02255A94 3eb0c4e5
	bl       BattleStepsClear         ; 02255A98 c00600eb
	ldr      r0, [pc, #0x624]         ; 02255A9C 24069fe5
	bl       BattleSub_02257688       ; 02255AA0 f80600eb
	mov      r0, #0x2bc               ; 02255AA4 af0fa0e3
	add      sp, sp, #0xc             ; 02255AA8 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255AAC 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255AB0 f08fbde8
.loc_02255AB4:
	str      r6, [r7, #0x1c]          ; 02255AB4 1c6087e5
	mov      r0, #2                   ; 02255AB8 0200a0e3
	strb     r0, [r4, #0x3e]          ; 02255ABC 3e00c4e5
	bl       BattleStepsClear         ; 02255AC0 b60600eb
	ldr      r0, [pc, #0x5fc]         ; 02255AC4 fc059fe5
	bl       BattleSub_02257688       ; 02255AC8 ee0600eb
	mov      r0, #0x2bc               ; 02255ACC af0fa0e3
	add      sp, sp, #0xc             ; 02255AD0 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255AD4 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255AD8 f08fbde8
.loc_02255ADC:
	smulbb   r5, r5, r0               ; 02255ADC 850065e1
	ldr      r0, [pc, #0x5e8]         ; 02255AE0 e8059fe5
	ldr      r1, [pc, #0x5e8]         ; 02255AE4 e8159fe5
	ldrsh    r2, [r0, r5]             ; 02255AE8 f52090e1
	ldr      r0, [pc, #0x5e4]         ; 02255AEC e4059fe5
	strh     r2, [r4, #0x42]          ; 02255AF0 b224c4e1
	ldrsh    r3, [r1, r5]             ; 02255AF4 f53091e1
	ldr      r2, [pc, #0x5dc]         ; 02255AF8 dc259fe5
	sub      r1, r8, #0x194           ; 02255AFC 651f48e2
	strh     r3, [r4, #0x44]          ; 02255B00 b434c4e1
	ldrsh    r3, [r0, r5]             ; 02255B04 f53090e1
	ldr      r0, [pc, #0x5b8]         ; 02255B08 b8059fe5
	strh     r3, [r4, #0x46]          ; 02255B0C b634c4e1
	ldrsh    r2, [r2, r5]             ; 02255B10 f52092e1
	strh     r2, [r4, #0x48]          ; 02255B14 b824c4e1
	strb     r1, [r4, #0x3f]          ; 02255B18 3f10c4e5
	bl       BattleSub_0225BCA4       ; 02255B1C 601800eb
	ldr      r0, [r7, #0x1c]          ; 02255B20 1c0097e5
	add      sp, sp, #0xc             ; 02255B24 0cd08de2
	add      r0, r0, #1               ; 02255B28 010080e2
	str      r0, [r7, #0x1c]          ; 02255B2C 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255B30 f08fbde8
.loc_02255B34:
	bl       BattleSub_0225BC1C       ; 02255B34 381800eb
	cmp      r0, #0                   ; 02255B38 000050e3
	streq    sb, [r7, #0x1c]          ; 02255B3C 1c908705
	bl       BattleSub_0225BC3C       ; 02255B40 3d1800eb
	cmp      r0, #0                   ; 02255B44 000050e3
	add      sp, sp, #0xc             ; 02255B48 0cd08de2
	strne    r6, [r7, #0x1c]          ; 02255B4C 1c608715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255B50 f08fbde8
.loc_02255B54:
	ldr      r0, [pc, #0x56c]         ; 02255B54 6c059fe5
	bl       BattleSub_0225BCD0       ; 02255B58 5c1800eb
	ldr      r0, [r7, #0x1c]          ; 02255B5C 1c0097e5
	add      sp, sp, #0xc             ; 02255B60 0cd08de2
	add      r0, r0, #1               ; 02255B64 010080e2
	str      r0, [r7, #0x1c]          ; 02255B68 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255B6C f08fbde8
.loc_02255B70:
	bl       BattleSub_0225BC1C       ; 02255B70 291800eb
	cmp      r0, #0                   ; 02255B74 000050e3
	bne      .loc_02255BF4            ; 02255B78 1d00001a
	bl       BattleSub_0225B7A8       ; 02255B7C 091700eb
	mov      r0, #0                   ; 02255B80 0000a0e3
	strb     r0, [r4, #0x3d]          ; 02255B84 3d00c4e5
	str      sb, [r7, #0x1c]          ; 02255B88 1c9087e5
	ldrsh    r0, [r4, #0x3a]          ; 02255B8C fa03d4e1
	bl       BattleSub_02250A94       ; 02255B90 bfebffeb
	strh     r0, [r4, #0x3a]          ; 02255B94 ba03c4e1
	ldrb     r0, [r4, #0x3c]          ; 02255B98 3c00d4e5
	bl       BattleSub_02250A60       ; 02255B9C afebffeb
	strb     r0, [r4, #0x3c]          ; 02255BA0 3c00c4e5
	ldrsh    r0, [r4, #0x3a]          ; 02255BA4 fa03d4e1
	ldrsh    r1, [r4, #0x42]          ; 02255BA8 f214d4e1
	ldr      r2, [pc, #0x520]         ; 02255BAC 20259fe5
	smulbb   r5, r0, sl               ; 02255BB0 800a65e1
	ldr      r0, [pc, #0x514]         ; 02255BB4 14059fe5
	strh     r1, [r0, r5]             ; 02255BB8 b51080e1
	ldrsh    r3, [r4, #0x44]          ; 02255BBC f434d4e1
	ldr      r1, [pc, #0x510]         ; 02255BC0 10159fe5
	ldr      r0, [pc, #0x510]         ; 02255BC4 10059fe5
	strh     r3, [r2, r5]             ; 02255BC8 b53082e1
	ldrsh    r2, [r4, #0x46]          ; 02255BCC f624d4e1
	strh     r2, [r1, r5]             ; 02255BD0 b52081e1
	ldrsh    r1, [r4, #0x48]          ; 02255BD4 f814d4e1
	strh     r1, [r0, r5]             ; 02255BD8 b51080e1
	ldrh     r0, [r4, #0x36]          ; 02255BDC b603d4e1
	cmp      r0, #8                   ; 02255BE0 080050e3
	ldreq    r0, [r4, #0xc]           ; 02255BE4 0c009405
	orreq    r0, r0, #4               ; 02255BE8 04008003
	streq    r0, [r4, #0xc]           ; 02255BEC 0c008405
	streq    r6, [r7, #0x1c]          ; 02255BF0 1c608705
.loc_02255BF4:
	bl       BattleSub_0225BC3C       ; 02255BF4 101800eb
	cmp      r0, #0                   ; 02255BF8 000050e3
	add      sp, sp, #0xc             ; 02255BFC 0cd08de2
	strne    r6, [r7, #0x1c]          ; 02255C00 1c608715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255C04 f08fbde8
.loc_02255C08:
	ldr      r0, [pc, #0x4b8]         ; 02255C08 b8049fe5
	bl       BattleCommandMenu        ; 02255C0C def8ffeb
	cmp      r0, #1                   ; 02255C10 010050e3
	bne      .loc_02255CC4            ; 02255C14 2a00001a
	ldr      r0, [r4, #0x14]          ; 02255C18 140094e5
	cmp      r0, #0                   ; 02255C1C 000050e3
	beq      .loc_02255C28            ; 02255C20 0000000a
	bl       BattleSub_0225B7A8       ; 02255C24 df1600eb
.loc_02255C28:
	strb     fp, [r4, #0x3d]          ; 02255C28 3db0c4e5
	ldrh     r0, [r4, #0x36]          ; 02255C2C b603d4e1
	cmp      r0, #2                   ; 02255C30 020050e3
	moveq    r0, #0xc8                ; 02255C34 c800a003
	streq    r0, [r7, #0x1c]          ; 02255C38 1c008705
	strne    sb, [r7, #0x1c]          ; 02255C3C 1c908715
	ldr      r0, [r4, #0x14]          ; 02255C40 140094e5
	cmp      r0, #0                   ; 02255C44 000050e3
	beq      .loc_02255CC4            ; 02255C48 1d00000a
	mul      r1, r5, sl               ; 02255C4C 950a01e0
	ldr      r2, [pc, #0x464]         ; 02255C50 64249fe5
	ldrsb    r0, [r4]                 ; 02255C54 d000d4e1
	ldrsb    r2, [r2, r1]             ; 02255C58 d12092e1
	ldr      r3, [pc, #0x474]         ; 02255C5C 74349fe5
	cmp      r0, r2                   ; 02255C60 020050e1
	strbne   r2, [r4, #0x3f]          ; 02255C64 3f20c415
	strbne   r2, [r4]                 ; 02255C68 0020c415
	ldr      r0, [pc, #0x45c]         ; 02255C6C 5c049fe5
	strbeq   r8, [r4, #0x3f]          ; 02255C70 3f80c405
	ldrsh    r2, [r0, r1]             ; 02255C74 f12090e1
	ldr      r0, [pc, #0x454]         ; 02255C78 54049fe5
	strh     r2, [r4, #0x42]          ; 02255C7C b224c4e1
	ldrsh    r5, [r0, r1]             ; 02255C80 f15090e1
	ldr      r2, [pc, #0x450]         ; 02255C84 50249fe5
	ldr      r0, [pc, #0x438]         ; 02255C88 38049fe5
	strh     r5, [r4, #0x44]          ; 02255C8C b454c4e1
	ldrsh    r3, [r3, r1]             ; 02255C90 f13093e1
	strh     r3, [r4, #0x46]          ; 02255C94 b634c4e1
	ldrsh    r1, [r2, r1]             ; 02255C98 f11092e1
	strh     r1, [r4, #0x48]          ; 02255C9C b814c4e1
	bl       BattleSub_0225BCA4       ; 02255CA0 ff1700eb
	mov      r0, #0x1f8               ; 02255CA4 7e0fa0e3
	str      r0, [r7, #0x1c]          ; 02255CA8 1c0087e5
	ldrh     r0, [r4, #0x36]          ; 02255CAC b603d4e1
	cmp      r0, #8                   ; 02255CB0 080050e3
	ldreq    r0, [r4, #0xc]           ; 02255CB4 0c009405
	biceq    r0, r0, #4               ; 02255CB8 0400c003
	streq    r0, [r4, #0xc]           ; 02255CBC 0c008405
	streq    r6, [r7, #0x1c]          ; 02255CC0 1c608705
.loc_02255CC4:
	ldr      r0, [r4, #0x14]          ; 02255CC4 140094e5
	cmp      r0, #0                   ; 02255CC8 000050e3
	addeq    sp, sp, #0xc             ; 02255CCC 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255CD0 f08fbd08
	bl       BattleSub_0225BC3C       ; 02255CD4 d81700eb
	cmp      r0, #0                   ; 02255CD8 000050e3
	add      sp, sp, #0xc             ; 02255CDC 0cd08de2
	strne    r6, [r7, #0x1c]          ; 02255CE0 1c608715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255CE4 f08fbde8
.loc_02255CE8:
	ldr      r0, [pc, #0x3d8]         ; 02255CE8 d8039fe5
	bl       AiChooseAction           ; 02255CEC d9f7ffeb
	mov      r0, #0                   ; 02255CF0 0000a0e3
	strb     r0, [r4, #0x3d]          ; 02255CF4 3d00c4e5
	add      sp, sp, #0xc             ; 02255CF8 0cd08de2
	str      sb, [r7, #0x1c]          ; 02255CFC 1c9087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255D00 f08fbde8
.loc_02255D04:
	sub      r0, r8, #0x194           ; 02255D04 650f48e2
	bl       BattleSub_0225B734       ; 02255D08 891600eb
	ldr      r0, [pc, #0x3b4]         ; 02255D0C b4039fe5
	bl       BattleSub_0225BCD0       ; 02255D10 ee1700eb
	ldr      r0, [r7, #0x1c]          ; 02255D14 1c0097e5
	add      sp, sp, #0xc             ; 02255D18 0cd08de2
	add      r0, r0, #1               ; 02255D1C 010080e2
	str      r0, [r7, #0x1c]          ; 02255D20 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255D24 f08fbde8
.loc_02255D28:
	bl       BattleSub_0225BC1C       ; 02255D28 bb1700eb
	cmp      r0, #0                   ; 02255D2C 000050e3
	bne      .loc_02255DBC            ; 02255D30 2100001a
	bl       BattleSub_0225B7A8       ; 02255D34 9b1600eb
	mov      r0, #0                   ; 02255D38 0000a0e3
	strb     r0, [r4, #0x3d]          ; 02255D3C 3d00c4e5
	str      r8, [r7, #0x1c]          ; 02255D40 1c8087e5
	ldrsh    r0, [r4, #0x3a]          ; 02255D44 fa03d4e1
	bl       BattleSub_02250A94       ; 02255D48 51ebffeb
	strh     r0, [r4, #0x3a]          ; 02255D4C ba03c4e1
	ldrb     r0, [r4, #0x3c]          ; 02255D50 3c00d4e5
	bl       BattleSub_02250A60       ; 02255D54 41ebffeb
	strb     r0, [r4, #0x3c]          ; 02255D58 3c00c4e5
	ldrsb    r0, [r4, #0x3f]          ; 02255D5C df03d4e1
	ldr      r2, [pc, #0x36c]         ; 02255D60 6c239fe5
	cmp      r0, #0                   ; 02255D64 000050e3
	rsbge    r0, r0, #4               ; 02255D68 040060a2
	strbge   r0, [r4, #0x3f]          ; 02255D6C 3f00c4a5
	ldrsh    r0, [r4, #0x3a]          ; 02255D70 fa03d4e1
	ldrsh    r1, [r4, #0x42]          ; 02255D74 f214d4e1
	smulbb   r5, r0, r5               ; 02255D78 800565e1
	ldr      r0, [pc, #0x34c]         ; 02255D7C 4c039fe5
	strh     r1, [r0, r5]             ; 02255D80 b51080e1
	ldrsh    r3, [r4, #0x44]          ; 02255D84 f434d4e1
	ldr      r1, [pc, #0x348]         ; 02255D88 48139fe5
	ldr      r0, [pc, #0x348]         ; 02255D8C 48039fe5
	strh     r3, [r2, r5]             ; 02255D90 b53082e1
	ldrsh    r2, [r4, #0x46]          ; 02255D94 f624d4e1
	strh     r2, [r1, r5]             ; 02255D98 b52081e1
	ldrsh    r1, [r4, #0x48]          ; 02255D9C f814d4e1
	strh     r1, [r0, r5]             ; 02255DA0 b51080e1
	ldrh     r0, [r4, #0x36]          ; 02255DA4 b603d4e1
	cmp      r0, #8                   ; 02255DA8 080050e3
	ldreq    r0, [r4, #0xc]           ; 02255DAC 0c009405
	orreq    r0, r0, #4               ; 02255DB0 04008003
	streq    r0, [r4, #0xc]           ; 02255DB4 0c008405
	streq    r6, [r7, #0x1c]          ; 02255DB8 1c608705
.loc_02255DBC:
	ldr      r0, [r4, #0x14]          ; 02255DBC 140094e5
	cmp      r0, #0                   ; 02255DC0 000050e3
	addeq    sp, sp, #0xc             ; 02255DC4 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255DC8 f08fbd08
	bl       BattleSub_0225BC3C       ; 02255DCC 9a1700eb
	cmp      r0, #0                   ; 02255DD0 000050e3
	add      sp, sp, #0xc             ; 02255DD4 0cd08de2
	strne    r6, [r7, #0x1c]          ; 02255DD8 1c608715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255DDC f08fbde8
.loc_02255DE0:
	bl       BattleSub_0225BC1C       ; 02255DE0 8d1700eb
	cmp      r0, #0                   ; 02255DE4 000050e3
	streq    sb, [r7, #0x1c]          ; 02255DE8 1c908705
	bl       BattleSub_0225BC3C       ; 02255DEC 921700eb
	cmp      r0, #0                   ; 02255DF0 000050e3
	add      sp, sp, #0xc             ; 02255DF4 0cd08de2
	strne    r6, [r7, #0x1c]          ; 02255DF8 1c608715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255DFC f08fbde8
.loc_02255E00:
	bl       TurnPlatesMoving         ; 02255E00 d4b0ffeb
	cmp      r0, #0                   ; 02255E04 000050e3
	addne    sp, sp, #0xc             ; 02255E08 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255E0C f08fbd18
	bl       BattleStepsClear         ; 02255E10 e20500eb
	ldr      r0, [pc, #0x2ac]         ; 02255E14 ac029fe5
	bl       BattleActionBuild        ; 02255E18 460600eb
	mov      r0, #0x2bc               ; 02255E1C af0fa0e3
	add      sp, sp, #0xc             ; 02255E20 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255E24 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255E28 f08fbde8
.loc_02255E2C:
	bl       BattleSub_0225BFD4       ; 02255E2C 681800eb
	cmp      r0, #1                   ; 02255E30 010050e3
	addne    sp, sp, #0xc             ; 02255E34 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255E38 f08fbd18
	mov      r0, #0                   ; 02255E3C 0000a0e3
	strb     r0, [r4, #0x41]          ; 02255E40 4100c4e5
	ldr      r0, [r4, #0xc]           ; 02255E44 0c0094e5
	tst      r0, #1                   ; 02255E48 010010e3
	movne    r0, #0x320               ; 02255E4C 320ea013
	strne    r0, [r7, #0x1c]          ; 02255E50 1c008715
	bne      .loc_02255F30            ; 02255E54 3500001a
	bl       BattleSub_022502B4       ; 02255E58 15e9ffeb
	cmp      r0, #0                   ; 02255E5C 000050e3
	beq      .loc_02255E78            ; 02255E60 0400000a
	cmp      r0, #1                   ; 02255E64 010050e3
	beq      .loc_02255EA4            ; 02255E68 0d00000a
	cmp      r0, #2                   ; 02255E6C 020050e3
	beq      .loc_02255EC4            ; 02255E70 1300000a
	b        .loc_02255ED0            ; 02255E74 150000ea
.loc_02255E78:
	ldr      r0, [r4, #0x14]          ; 02255E78 140094e5
	cmp      r0, #0                   ; 02255E7C 000050e3
	moveq    r0, #0x3e8               ; 02255E80 fa0fa003
	streq    r0, [r7, #0x1c]          ; 02255E84 1c008705
	strne    r6, [r7, #0x1c]          ; 02255E88 1c608715
	mvn      r0, #0                   ; 02255E8C 0000e0e3
	bl       MusicStop                ; 02255E90 8ed8f8eb
	ldr      r0, [r4, #0xc]           ; 02255E94 0c0094e5
	orr      r0, r0, #6               ; 02255E98 060080e3
.loc_02255E9C:
	str      r0, [r4, #0xc]           ; 02255E9C 0c0084e5
	b        .loc_02255F30            ; 02255EA0 220000ea
.loc_02255EA4:
	mov      r0, #0                   ; 02255EA4 0000a0e3
	str      r6, [r7, #0x1c]          ; 02255EA8 1c6087e5
	sub      r0, r0, #1               ; 02255EAC 010040e2
	bl       MusicStop                ; 02255EB0 86d8f8eb
	ldr      r0, [r4, #0xc]           ; 02255EB4 0c0094e5
	orr      r0, r0, #2               ; 02255EB8 020080e3
	bic      r0, r0, #4               ; 02255EBC 0400c0e3
	b        .loc_02255E9C            ; 02255EC0 f5ffffea
.loc_02255EC4:
	ldr      r0, [pc, #0x214]         ; 02255EC4 14029fe5
.loc_02255EC8:
	str      r0, [r7, #0x1c]          ; 02255EC8 1c0087e5
	b        .loc_02255F30            ; 02255ECC 170000ea
.loc_02255ED0:
	smulbb   r1, r5, sl               ; 02255ED0 850a61e1
	ldr      r0, [pc, #0x208]         ; 02255ED4 08029fe5
	ldr      r0, [r0, r1]             ; 02255ED8 010090e7
	cmp      r0, #0                   ; 02255EDC 000050e3
	moveq    r0, #0                   ; 02255EE0 0000a003
	strheq   r0, [r4, #4]             ; 02255EE4 b400c401
	ldrsh    r0, [r4, #4]             ; 02255EE8 f400d4e1
	cmp      r0, #0                   ; 02255EEC 000050e3
	subne    r0, r0, #1               ; 02255EF0 01004012
	strhne   r0, [r4, #4]             ; 02255EF4 b400c411
	ldrsh    r0, [r4, #4]             ; 02255EF8 f400d4e1
	cmp      r0, #0                   ; 02255EFC 000050e3
	beq      .loc_02255F1C            ; 02255F00 0500000a
	mov      r0, #1                   ; 02255F04 0100a0e3
	bl       Sub_022424D0             ; 02255F08 70b1ffeb
	ldrsh    r0, [r4, #4]             ; 02255F0C f400d4e1
	bl       BattleSub_02242838       ; 02255F10 48b2ffeb
	ldr      r0, [pc, #0x1cc]         ; 02255F14 cc019fe5
	b        .loc_02255EC8            ; 02255F18 eaffffea
.loc_02255F1C:
	ldr      r0, [pc, #0x180]         ; 02255F1C 80019fe5
	str      r0, [r7, #0x1c]          ; 02255F20 1c0087e5
	bl       BattleStepsClear         ; 02255F24 9d0500eb
	ldr      r0, [pc, #0x198]         ; 02255F28 98019fe5
	bl       BattleSub_022576F8       ; 02255F2C f10500eb
.loc_02255F30:
	ldr      r0, [r4, #0x14]          ; 02255F30 140094e5
	cmp      r0, #0                   ; 02255F34 000050e3
	addeq    sp, sp, #0xc             ; 02255F38 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255F3C f08fbd08
	bl       BattleSub_0225BC3C       ; 02255F40 3d1700eb
	cmp      r0, #0                   ; 02255F44 000050e3
	add      sp, sp, #0xc             ; 02255F48 0cd08de2
	strne    r6, [r7, #0x1c]          ; 02255F4C 1c608715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255F50 f08fbde8
.loc_02255F54:
	bl       TurnPlatesMoving         ; 02255F54 7fb0ffeb
	cmp      r0, #0                   ; 02255F58 000050e3
	addne    sp, sp, #0xc             ; 02255F5C 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255F60 f08fbd18
	cmp      r5, #6                   ; 02255F64 060055e3
	bge      .loc_02255F9C            ; 02255F68 0b0000aa
	bl       BattleSub_02253F78       ; 02255F6C 01f8ffeb
	ldr      r0, [r4, #0x14]          ; 02255F70 140094e5
	cmp      r0, #0                   ; 02255F74 000050e3
	beq      .loc_02255F8C            ; 02255F78 0300000a
	mov      r0, #0x1e                ; 02255F7C 1e00a0e3
	bl       BattleSub_0225B734       ; 02255F80 eb1500eb
	sub      r0, r8, #0x194           ; 02255F84 650f48e2
	strb     r0, [r4, #0x3f]          ; 02255F88 3f00c4e5
.loc_02255F8C:
	mov      r0, #0x1f4               ; 02255F8C 7d0fa0e3
	add      sp, sp, #0xc             ; 02255F90 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255F94 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255F98 f08fbde8
.loc_02255F9C:
	ldr      r0, [r4, #0x14]          ; 02255F9C 140094e5
	cmp      r0, #0                   ; 02255FA0 000050e3
	bne      .loc_02255FBC            ; 02255FA4 0400001a
	bl       BattleSub_02253C44       ; 02255FA8 25f7ffeb
	add      r0, r8, #0x62            ; 02255FAC 620088e2
	add      sp, sp, #0xc             ; 02255FB0 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255FB4 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255FB8 f08fbde8
.loc_02255FBC:
	sub      r0, r8, #0x194           ; 02255FBC 650f48e2
	bl       BattleSub_0225B734       ; 02255FC0 db1500eb
	add      r0, r8, #0x63            ; 02255FC4 630088e2
	add      sp, sp, #0xc             ; 02255FC8 0cd08de2
	str      r0, [r7, #0x1c]          ; 02255FCC 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255FD0 f08fbde8
.loc_02255FD4:
	bl       BattleSub_0225BFD4       ; 02255FD4 fe1700eb
	cmp      r0, #1                   ; 02255FD8 010050e3
	addne    sp, sp, #0xc             ; 02255FDC 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255FE0 f08fbd18
	bl       BattleSub_022502B4       ; 02255FE4 b2e8ffeb
	cmp      r0, #0                   ; 02255FE8 000050e3
	beq      .loc_02256004            ; 02255FEC 0400000a
	cmp      r0, #1                   ; 02255FF0 010050e3
	beq      .loc_02256034            ; 02255FF4 0e00000a
	cmp      r0, #2                   ; 02255FF8 020050e3
	beq      .loc_02256058            ; 02255FFC 1500000a
	b        .loc_02256068            ; 02256000 180000ea
.loc_02256004:
	ldr      r0, [r4, #0x14]          ; 02256004 140094e5
	cmp      r0, #0                   ; 02256008 000050e3
	moveq    r0, #0x3e8               ; 0225600C fa0fa003
	streq    r0, [r7, #0x1c]          ; 02256010 1c008705
	strne    r5, [r7, #0x1c]          ; 02256014 1c508715
	mvn      r0, #0                   ; 02256018 0000e0e3
	bl       MusicStop                ; 0225601C 2bd8f8eb
	ldr      r0, [r4, #0xc]           ; 02256020 0c0094e5
	add      sp, sp, #0xc             ; 02256024 0cd08de2
	orr      r0, r0, #6               ; 02256028 060080e3
	str      r0, [r4, #0xc]           ; 0225602C 0c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256030 f08fbde8
.loc_02256034:
	mvn      r0, #0                   ; 02256034 0000e0e3
	str      r5, [r7, #0x1c]          ; 02256038 1c5087e5
	bl       MusicStop                ; 0225603C 23d8f8eb
	ldr      r0, [r4, #0xc]           ; 02256040 0c0094e5
	add      sp, sp, #0xc             ; 02256044 0cd08de2
	orr      r0, r0, #2               ; 02256048 020080e3
	bic      r0, r0, #4               ; 0225604C 0400c0e3
	str      r0, [r4, #0xc]           ; 02256050 0c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256054 f08fbde8
.loc_02256058:
	ldr      r0, [pc, #0x80]          ; 02256058 80009fe5
	add      sp, sp, #0xc             ; 0225605C 0cd08de2
	str      r0, [r7, #0x1c]          ; 02256060 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256064 f08fbde8
.loc_02256068:
	add      r0, r8, #1               ; 02256068 010088e2
	add      sp, sp, #0xc             ; 0225606C 0cd08de2
	str      r0, [r7, #0x1c]          ; 02256070 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256074 f08fbde8
.loc_02256078:
	ldr      r0, [r4, #0x14]          ; 02256078 140094e5
	cmp      r0, #0                   ; 0225607C 000050e3
	addeq    sp, sp, #0xc             ; 02256080 0cd08d02
	streq    r6, [r7, #0x1c]          ; 02256084 1c608705
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256088 f08fbd08
	cmp      r5, #6                   ; 0225608C 060055e3
	bge      .loc_022560F0            ; 02256090 160000aa
	mov      r0, #0x7f                ; 02256094 7f00a0e3
	bl       BattleSub_0225BCF0       ; 02256098 141700eb
	b        .loc_022560F8            ; 0225609C 150000ea
	.word    0x0225FAFC          ; 022560A0
	.word    0x000002BE          ; 022560A4
	.word    0x00000193          ; 022560A8
	.word    0x000003EB          ; 022560AC
	.word    0x0225FB7C          ; 022560B0
	.word    0x0225FBFA          ; 022560B4
	.word    0x0225FBF3          ; 022560B8
	.word    0x0225FBEA          ; 022560BC
	.word    0x000001F5          ; 022560C0
	.word    0x000001F6          ; 022560C4
	.word    0x0225FB32          ; 022560C8
	.word    0x00000191          ; 022560CC
	.word    0x0225FBBC          ; 022560D0
	.word    0x0225FBBE          ; 022560D4
	.word    0x0225FBC0          ; 022560D8
	.word    0x0225FBC2          ; 022560DC
	.word    0x0000044C          ; 022560E0
	.word    0x0225FBB0          ; 022560E4
	.word    0x000002BD          ; 022560E8
	.word    0x0225FB04          ; 022560EC
.loc_022560F0:
	ldr      r0, [pc, #-0xc]          ; 022560F0 0c001fe5
	bl       BattleSub_0225BD10       ; 022560F4 051700eb
.loc_022560F8:
	ldr      r0, [r7, #0x1c]          ; 022560F8 1c0097e5
	add      r0, r0, #1               ; 022560FC 010080e2
	str      r0, [r7, #0x1c]          ; 02256100 1c0087e5
	bl       BattleSub_0225BC3C       ; 02256104 cc1600eb
	cmp      r0, #0                   ; 02256108 000050e3
	add      sp, sp, #0xc             ; 0225610C 0cd08de2
	strne    sl, [r7, #0x1c]          ; 02256110 1ca08715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256114 f08fbde8
.loc_02256118:
	bl       BattleSub_0225BC1C       ; 02256118 bf1600eb
	cmp      r0, #0                   ; 0225611C 000050e3
	bne      .loc_02256140            ; 02256120 0600001a
	cmp      r5, #6                   ; 02256124 060055e3
	strlt    r6, [r7, #0x1c]          ; 02256128 1c6087b5
	blt      .loc_02256140            ; 0225612C 030000ba
	ldr      r0, [r4, #8]             ; 02256130 080094e5
	cmp      r0, #0x7f                ; 02256134 7f0050e3
	streq    r6, [r7, #0x1c]          ; 02256138 1c608705
	strne    sl, [r7, #0x1c]          ; 0225613C 1ca08715
.loc_02256140:
	bl       BattleSub_0225BC3C       ; 02256140 bd1600eb
	cmp      r0, #0                   ; 02256144 000050e3
	add      sp, sp, #0xc             ; 02256148 0cd08de2
	strne    sl, [r7, #0x1c]          ; 0225614C 1ca08715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256150 f08fbde8
.loc_02256154:
	mov      r1, fp                   ; 02256154 0b10a0e1
	mov      r2, r1                   ; 02256158 0120a0e1
	mov      r0, r8                   ; 0225615C 0800a0e1
	mov      r3, #0x3c                ; 02256160 3c30a0e3
	bl       ScreenEffectStart        ; 02256164 a08df8eb
	ldr      r0, [r7, #0x1c]          ; 02256168 1c0097e5
	add      sp, sp, #0xc             ; 0225616C 0cd08de2
	add      r0, r0, #1               ; 02256170 010080e2
	str      r0, [r7, #0x1c]          ; 02256174 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256178 f08fbde8
.loc_0225617C:
	mov      r0, r8                   ; 0225617C 0800a0e1
	bl       ScreenEffectIsIdle       ; 02256180 e68df8eb
	cmp      r0, #0                   ; 02256184 000050e3
	addeq    sp, sp, #0xc             ; 02256188 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225618C f08fbd08
	ldr      r1, [r4, #0xc]           ; 02256190 0c1094e5
	mov      r0, #0x67                ; 02256194 6700a0e3
	orr      r1, r1, #2               ; 02256198 021081e3
	str      r1, [r4, #0xc]           ; 0225619C 0c1084e5
	bl       EventFlagSet             ; 022561A0 ad5bf9eb
	bl       BattleWriteBack          ; 022561A4 f4f4ffeb
	bl       TaskGetCurrent           ; 022561A8 e48bf8eb
	bl       TaskDelete               ; 022561AC d98bf8eb
	bl       Sub_020AF1E0             ; 022561B0 0a64f9eb
	add      sp, sp, #0xc             ; 022561B4 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022561B8 f08fbde8
.loc_022561BC:
	mov      r0, r8                   ; 022561BC 0800a0e1
	mov      r1, fp                   ; 022561C0 0b10a0e1
	mov      r2, #0                   ; 022561C4 0020a0e3
	mov      r3, #0x3c                ; 022561C8 3c30a0e3
	bl       ScreenEffectStart        ; 022561CC 868df8eb
	ldr      r0, [r4, #0xc]           ; 022561D0 0c0094e5
	tst      r0, #4                   ; 022561D4 040010e3
	bne      .loc_022561E0            ; 022561D8 0000001a
	bl       BattleSub_02241BC4       ; 022561DC 78aeffeb
.loc_022561E0:
	ldr      r0, [r7, #0x1c]          ; 022561E0 1c0097e5
	add      r0, r0, #1               ; 022561E4 010080e2
	str      r0, [r7, #0x1c]          ; 022561E8 1c0087e5
	ldr      r0, [r4, #0x14]          ; 022561EC 140094e5
	cmp      r0, #0                   ; 022561F0 000050e3
	addeq    sp, sp, #0xc             ; 022561F4 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022561F8 f08fbd08
	mvn      r0, #0                   ; 022561FC 0000e0e3
	bl       MusicStop                ; 02256200 b2d7f8eb
	add      sp, sp, #0xc             ; 02256204 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256208 f08fbde8
.loc_0225620C:
	ldr      r0, [r4, #0xc]           ; 0225620C 0c0094e5
	tst      r0, #4                   ; 02256210 040010e3
	bne      .loc_0225621C            ; 02256214 0000001a
	bl       BattleSub_02241BDC       ; 02256218 6faeffeb
.loc_0225621C:
	mov      r0, #3                   ; 0225621C 0300a0e3
	bl       ScreenEffectIsIdle       ; 02256220 be8df8eb
	cmp      r0, #0                   ; 02256224 000050e3
	addeq    sp, sp, #0xc             ; 02256228 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225622C f08fbd08
	ldr      r0, [r4, #0xc]           ; 02256230 0c0094e5
	orr      r0, r0, #2               ; 02256234 020080e3
	str      r0, [r4, #0xc]           ; 02256238 0c0084e5
	tst      r0, #2                   ; 0225623C 020010e3
	beq      .loc_0225625C            ; 02256240 0500000a
	tst      r0, #4                   ; 02256244 040010e3
	beq      .loc_02256254            ; 02256248 0100000a
	mov      r0, #0x64                ; 0225624C 6400a0e3
	b        .loc_02256258            ; 02256250 000000ea
.loc_02256254:
	mov      r0, #0x65                ; 02256254 6500a0e3
.loc_02256258:
	bl       EventFlagSet             ; 02256258 7f5bf9eb
.loc_0225625C:
	ldr      r0, [r4, #0x14]          ; 0225625C 140094e5
	cmp      r0, #0                   ; 02256260 000050e3
	bne      .loc_0225626C            ; 02256264 0000001a
	bl       BattleWriteBack          ; 02256268 c3f4ffeb
.loc_0225626C:
	bl       TaskGetCurrent           ; 0225626C b38bf8eb
	bl       TaskDelete               ; 02256270 a88bf8eb
	add      sp, sp, #0xc             ; 02256274 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256278 f08fbde8
.loc_0225627C:
	mov      r0, r8                   ; 0225627C 0800a0e1
	mov      r1, fp                   ; 02256280 0b10a0e1
	mov      r2, #0                   ; 02256284 0020a0e3
	mov      r3, #0xf                 ; 02256288 0f30a0e3
	bl       ScreenEffectStart        ; 0225628C 568df8eb
	ldr      r0, [r7, #0x1c]          ; 02256290 1c0097e5
	add      sp, sp, #0xc             ; 02256294 0cd08de2
	add      r0, r0, #1               ; 02256298 010080e2
	str      r0, [r7, #0x1c]          ; 0225629C 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022562A0 f08fbde8
.loc_022562A4:
	mov      r0, r8                   ; 022562A4 0800a0e1
	bl       ScreenEffectIsIdle       ; 022562A8 9c8df8eb
	cmp      r0, #0                   ; 022562AC 000050e3
	ldrne    r0, [r7, #0x1c]          ; 022562B0 1c009715
	add      sp, sp, #0xc             ; 022562B4 0cd08de2
	addne    r0, r0, #1               ; 022562B8 01008012
	strne    r0, [r7, #0x1c]          ; 022562BC 1c008715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022562C0 f08fbde8
.loc_022562C4:
	bl       TurnPlatesMoving         ; 022562C4 a3afffeb
	cmp      r0, #0                   ; 022562C8 000050e3
	addne    sp, sp, #0xc             ; 022562CC 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022562D0 f08fbd18
	bl       BattleUnload             ; 022562D4 f0a3ffeb
	mov      r1, #0                   ; 022562D8 0010a0e3
	mov      r6, #0x40                ; 022562DC 4060a0e3
	str      r6, [sp]                 ; 022562E0 00608de5
	mov      r5, #0x20                ; 022562E4 2050a0e3
	str      r5, [sp, #4]             ; 022562E8 04508de5
	mov      r4, r1                   ; 022562EC 0140a0e1
	mov      r0, fp                   ; 022562F0 0b00a0e1
	mov      r2, r1                   ; 022562F4 0120a0e1
	mov      r3, r1                   ; 022562F8 0130a0e1
	str      r4, [sp, #8]             ; 022562FC 08408de5
	bl       GfxDrawClipped           ; 02256300 7b9cf8eb
	str      r6, [sp]                 ; 02256304 00608de5
	mov      r2, r4                   ; 02256308 0420a0e1
	str      r5, [sp, #4]             ; 0225630C 04508de5
	mov      r0, r4                   ; 02256310 0400a0e1
	str      r0, [sp, #8]             ; 02256314 08008de5
	mov      r0, fp                   ; 02256318 0b00a0e1
	mov      r1, fp                   ; 0225631C 0b10a0e1
	mov      r3, r2                   ; 02256320 0230a0e1
	bl       GfxDrawClipped           ; 02256324 729cf8eb
	str      r6, [sp]                 ; 02256328 00608de5
	mov      r0, r4                   ; 0225632C 0400a0e1
	str      r5, [sp, #4]             ; 02256330 04508de5
	mov      r4, #2                   ; 02256334 0240a0e3
	mov      r2, #0                   ; 02256338 0020a0e3
	str      r0, [sp, #8]             ; 0225633C 08008de5
	mov      r0, fp                   ; 02256340 0b00a0e1
	mov      r1, r4                   ; 02256344 0410a0e1
	mov      r3, r2                   ; 02256348 0230a0e1
	bl       GfxDrawClipped           ; 0225634C 689cf8eb
	str      r6, [sp]                 ; 02256350 00608de5
	mov      r2, #0                   ; 02256354 0020a0e3
	str      r5, [sp, #4]             ; 02256358 04508de5
	mov      r0, #0                   ; 0225635C 0000a0e3
	str      r0, [sp, #8]             ; 02256360 08008de5
	mov      r0, fp                   ; 02256364 0b00a0e1
	mov      r1, r8                   ; 02256368 0810a0e1
	mov      r3, r2                   ; 0225636C 0230a0e1
	bl       GfxDrawClipped           ; 02256370 5f9cf8eb
	mov      r0, #0                   ; 02256374 0000a0e3
	str      r6, [sp]                 ; 02256378 00608de5
	str      r5, [sp, #4]             ; 0225637C 04508de5
	str      r0, [sp, #8]             ; 02256380 08008de5
	mov      r1, r0                   ; 02256384 0010a0e1
	mov      r2, r0                   ; 02256388 0020a0e1
	mov      r3, r0                   ; 0225638C 0030a0e1
	bl       GfxDrawClipped           ; 02256390 579cf8eb
	mov      r0, #0                   ; 02256394 0000a0e3
	str      r6, [sp]                 ; 02256398 00608de5
	str      r5, [sp, #4]             ; 0225639C 04508de5
	mov      r1, fp                   ; 022563A0 0b10a0e1
	str      r0, [sp, #8]             ; 022563A4 08008de5
	mov      r2, r0                   ; 022563A8 0020a0e1
	mov      r3, r0                   ; 022563AC 0030a0e1
	bl       GfxDrawClipped           ; 022563B0 4f9cf8eb
	mov      r0, #0                   ; 022563B4 0000a0e3
	str      r6, [sp]                 ; 022563B8 00608de5
	str      r5, [sp, #4]             ; 022563BC 04508de5
	mov      r1, r4                   ; 022563C0 0410a0e1
	str      r0, [sp, #8]             ; 022563C4 08008de5
	mov      r2, r0                   ; 022563C8 0020a0e1
	mov      r3, r0                   ; 022563CC 0030a0e1
	bl       GfxDrawClipped           ; 022563D0 479cf8eb
	mov      r0, #0                   ; 022563D4 0000a0e3
	str      r6, [sp]                 ; 022563D8 00608de5
	str      r5, [sp, #4]             ; 022563DC 04508de5
	mov      r1, r8                   ; 022563E0 0810a0e1
	mov      r2, r0                   ; 022563E4 0020a0e1
	mov      r3, r0                   ; 022563E8 0030a0e1
	str      r0, [sp, #8]             ; 022563EC 08008de5
	bl       GfxDrawClipped           ; 022563F0 3f9cf8eb
	mov      r0, #4                   ; 022563F4 0400a0e3
	bl       MusicPlay                ; 022563F8 f8d6f8eb
	ldr      r0, [r7, #0x1c]          ; 022563FC 1c0097e5
	add      sp, sp, #0xc             ; 02256400 0cd08de2
	add      r0, r0, #1               ; 02256404 010080e2
	str      r0, [r7, #0x1c]          ; 02256408 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225640C f08fbde8
.loc_02256410:
	bl       BattleLoadEffectData     ; 02256410 5ca3ffeb
	bl       BattleSub_0224F5DC       ; 02256414 70e4ffeb
	mov      r0, #0xcb                ; 02256418 cb00a0e3
	bl       BattleSub_02244498       ; 0225641C 1db8ffeb
	ldr      r0, [pc, #0x34c]         ; 02256420 4c039fe5
	bl       BattleSub_022401A0       ; 02256424 5da7ffeb
	bl       BattleSub_02240144       ; 02256428 45a7ffeb
	mov      r1, #0                   ; 0225642C 0010a0e3
	mov      r0, r8                   ; 02256430 0800a0e1
	mov      r2, r1                   ; 02256434 0120a0e1
	mov      r3, #0xf                 ; 02256438 0f30a0e3
	bl       ScreenEffectStart        ; 0225643C ea8cf8eb
	ldr      r0, [r7, #0x1c]          ; 02256440 1c0097e5
	add      sp, sp, #0xc             ; 02256444 0cd08de2
	add      r0, r0, #1               ; 02256448 010080e2
	str      r0, [r7, #0x1c]          ; 0225644C 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256450 f08fbde8
.loc_02256454:
	mov      r0, #3                   ; 02256454 0300a0e3
	bl       ScreenEffectIsIdle       ; 02256458 308df8eb
	cmp      r0, #0                   ; 0225645C 000050e3
	ldrne    r0, [r7, #0x1c]          ; 02256460 1c009715
	add      sp, sp, #0xc             ; 02256464 0cd08de2
	addne    r0, r0, #1               ; 02256468 01008012
	strne    r0, [r7, #0x1c]          ; 0225646C 1c008715
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256470 f08fbde8
.loc_02256474:
	bl       BattleSub_0224017C       ; 02256474 40a7ffeb
	cmp      r0, #0                   ; 02256478 000050e3
	addne    sp, sp, #0xc             ; 0225647C 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256480 f08fbd18
	sub      r0, sb, #0x3ec           ; 02256484 fb0f49e2
	str      sl, [r7, #0x1c]          ; 02256488 1ca087e5
	bl       MusicStop                ; 0225648C 0fd7f8eb
	add      sp, sp, #0xc             ; 02256490 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256494 f08fbde8
.loc_02256498:
	mov      r0, #0                   ; 02256498 0000a0e3
	bl       Sub_022424D0             ; 0225649C 0bb0ffeb
	mov      r0, #0x78                ; 022564A0 7800a0e3
	mov      r3, #0                   ; 022564A4 0030a0e3
	str      r0, [sp]                 ; 022564A8 00008de5
	mov      r0, r3                   ; 022564AC 0300a0e1
	str      r0, [sp, #4]             ; 022564B0 04008de5
	mov      r0, #0x50                ; 022564B4 5000a0e3
	mov      r1, #0x10                ; 022564B8 1010a0e3
	mov      r2, #0x13                ; 022564BC 1320a0e3
	bl       BattleBannerShow         ; 022564C0 1bc2ffeb
	ldr      r0, [r7, #0x1c]          ; 022564C4 1c0097e5
	add      sp, sp, #0xc             ; 022564C8 0cd08de2
	add      r0, r0, #1               ; 022564CC 010080e2
	str      r0, [r7, #0x1c]          ; 022564D0 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022564D4 f08fbde8
.loc_022564D8:
	bl       BattleBannerBusy         ; 022564D8 50c2ffeb
	cmp      r0, #0                   ; 022564DC 000050e3
	ldreq    r0, [r7, #0x1c]          ; 022564E0 1c009705
	add      sp, sp, #0xc             ; 022564E4 0cd08de2
	addeq    r0, r0, #1               ; 022564E8 01008002
	streq    r0, [r7, #0x1c]          ; 022564EC 1c008705
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022564F0 f08fbde8
.loc_022564F4:
	bl       BattleSub_02242514       ; 022564F4 06b0ffeb
	cmp      r0, #1                   ; 022564F8 010050e3
	addne    sp, sp, #0xc             ; 022564FC 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256500 f08fbd18
	mov      r0, fp                   ; 02256504 0b00a0e1
	bl       BattleSub_02247298       ; 02256508 62c3ffeb
	mov      r0, #0x3e8               ; 0225650C fa0fa0e3
	bl       Sub_022472C8             ; 02256510 6cc3ffeb
	ldr      r0, [r7, #0x1c]          ; 02256514 1c0097e5
	add      sp, sp, #0xc             ; 02256518 0cd08de2
	add      r0, r0, #1               ; 0225651C 010080e2
	str      r0, [r7, #0x1c]          ; 02256520 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256524 f08fbde8
.loc_02256528:
	bl       UnitPanelsBusy           ; 02256528 7fc5ffeb
	cmp      r0, #0                   ; 0225652C 000050e3
	addne    sp, sp, #0xc             ; 02256530 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256534 f08fbd18
	mov      r0, fp                   ; 02256538 0b00a0e1
	bl       BattleSub_02247F04       ; 0225653C 70c6ffeb
	ldr      r0, [r7, #0x1c]          ; 02256540 1c0097e5
	add      sp, sp, #0xc             ; 02256544 0cd08de2
	add      r0, r0, #1               ; 02256548 010080e2
	str      r0, [r7, #0x1c]          ; 0225654C 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256550 f08fbde8
.loc_02256554:
	bl       BattleSub_02248024       ; 02256554 b2c6ffeb
	cmp      r0, #0xff                ; 02256558 ff0050e3
	addeq    sp, sp, #0xc             ; 0225655C 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256560 f08fbd08
	cmp      r0, #0                   ; 02256564 000050e3
	addne    sp, sp, #0xc             ; 02256568 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225656C f08fbd18
	add      r0, sb, #0x61            ; 02256570 610089e2
	bl       Sub_022472C8             ; 02256574 53c3ffeb
	bl       BattleSub_0223C0D0       ; 02256578 d496ffeb
	bl       BattleSub_0223BFF8       ; 0225657C 9d96ffeb
	mov      r0, #0                   ; 02256580 0000a0e3
	bl       BattleSub_0223BC00       ; 02256584 9d95ffeb
	ldr      r0, [r7, #0x1c]          ; 02256588 1c0097e5
	add      sp, sp, #0xc             ; 0225658C 0cd08de2
	add      r0, r0, #1               ; 02256590 010080e2
	str      r0, [r7, #0x1c]          ; 02256594 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256598 f08fbde8
.loc_0225659C:
	bl       UnitPanelsBusy           ; 0225659C 62c5ffeb
	cmp      r0, #0                   ; 022565A0 000050e3
	addne    sp, sp, #0xc             ; 022565A4 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022565A8 f08fbd18
	mov      r0, r5                   ; 022565AC 0500a0e1
	bl       BattleSub_02250070       ; 022565B0 aee6ffeb
	ldr      r4, [pc, #0x1bc]         ; 022565B4 bc419fe5
	str      r0, [r4]                 ; 022565B8 000084e5
	bl       BattleSub_02250070       ; 022565BC abe6ffeb
	str      r0, [r4, #4]             ; 022565C0 040084e5
	bl       BattleSub_02250070       ; 022565C4 a9e6ffeb
	str      r0, [r4, #8]             ; 022565C8 080084e5
	bl       BattleSub_02250070       ; 022565CC a7e6ffeb
	str      r0, [r4, #0xc]           ; 022565D0 0c0084e5
	bl       BattleSub_022420F8       ; 022565D4 c7aeffeb
	ldr      r0, [r7, #0x1c]          ; 022565D8 1c0097e5
	add      sp, sp, #0xc             ; 022565DC 0cd08de2
	add      r0, r0, #1               ; 022565E0 010080e2
	str      r0, [r7, #0x1c]          ; 022565E4 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022565E8 f08fbde8
.loc_022565EC:
	bl       TurnPlatesMoving         ; 022565EC d9aeffeb
	cmp      r0, #0                   ; 022565F0 000050e3
	addne    sp, sp, #0xc             ; 022565F4 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022565F8 f08fbd18
	bl       TurnOrderBuild           ; 022565FC d9e5ffeb
	ldr      r1, [pc, #0x170]         ; 02256600 70119fe5
	ldr      r0, [pc, #-0x550]        ; 02256604 50051fe5
	ldr      r3, [r1]                 ; 02256608 003091e5
	mul      r2, r3, r8               ; 0225660C 930802e0
	ldrsb    r2, [r0, r2]             ; 02256610 d22090e1
	cmp      r2, #0x10                ; 02256614 100052e3
	movlt    r6, r3                   ; 02256618 0360a0b1
	blt      .loc_02256664            ; 0225661C 100000ba
	ldr      r3, [r1, #4]             ; 02256620 043091e5
	mul      r2, r3, r8               ; 02256624 930802e0
	ldrsb    r2, [r0, r2]             ; 02256628 d22090e1
	cmp      r2, #0x10                ; 0225662C 100052e3
	movlt    r6, r3                   ; 02256630 0360a0b1
	blt      .loc_02256664            ; 02256634 0a0000ba
	ldr      r3, [r1, #8]             ; 02256638 083091e5
	mul      r2, r3, r8               ; 0225663C 930802e0
	ldrsb    r2, [r0, r2]             ; 02256640 d22090e1
	cmp      r2, #0x10                ; 02256644 100052e3
	movlt    r6, r3                   ; 02256648 0360a0b1
	blt      .loc_02256664            ; 0225664C 040000ba
	ldr      r2, [r1, #0xc]           ; 02256650 0c2091e5
	mul      r1, r2, r8               ; 02256654 920801e0
	ldrsb    r0, [r0, r1]             ; 02256658 d10090e1
	cmp      r0, #0x10                ; 0225665C 100050e3
	movlt    r6, r2                   ; 02256660 0260a0b1
.loc_02256664:
	mov      r0, r6                   ; 02256664 0600a0e1
	bl       TurnPlatesUpdate         ; 02256668 9fadffeb
	mov      r4, #0                   ; 0225666C 0040a0e3
.loc_02256670:
	cmp      r4, #0                   ; 02256670 000054e3
	bne      .loc_02256684            ; 02256674 0200001a
	mov      r0, r6                   ; 02256678 0600a0e1
	bl       BattleSub_02250070       ; 0225667C 7be6ffeb
	b        .loc_02256688            ; 02256680 000000ea
.loc_02256684:
	bl       TurnNext                 ; 02256684 66e6ffeb
.loc_02256688:
	mov      r6, r0                   ; 02256688 0060a0e1
	mov      r0, r6                   ; 0225668C 0600a0e1
	bl       TurnPlatesUpdate         ; 02256690 95adffeb
	add      r4, r4, #1               ; 02256694 014084e2
	cmp      r4, #4                   ; 02256698 040054e3
	blt      .loc_02256670            ; 0225669C f3ffffba
	ldr      r0, [r7, #0x1c]          ; 022566A0 1c0097e5
	add      sp, sp, #0xc             ; 022566A4 0cd08de2
	add      r0, r0, #1               ; 022566A8 010080e2
	str      r0, [r7, #0x1c]          ; 022566AC 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022566B0 f08fbde8
.loc_022566B4:
	bl       TurnPlatesMoving         ; 022566B4 a7aeffeb
	cmp      r0, #0                   ; 022566B8 000050e3
	addne    sp, sp, #0xc             ; 022566BC 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022566C0 f08fbd18
	smulbb   r1, r5, r8               ; 022566C4 850861e1
	ldr      r0, [pc, #-0x5ec]        ; 022566C8 ec051fe5
	ldr      r0, [r0, r1]             ; 022566CC 010090e7
	cmp      r0, #0                   ; 022566D0 000050e3
	moveq    r0, #0                   ; 022566D4 0000a003
	strheq   r0, [r4, #4]             ; 022566D8 b400c401
	ldrsh    r0, [r4, #4]             ; 022566DC f400d4e1
	cmp      r0, #0                   ; 022566E0 000050e3
	subne    r0, r0, #1               ; 022566E4 01004012
	strhne   r0, [r4, #4]             ; 022566E8 b400c411
	ldrsh    r0, [r4, #4]             ; 022566EC f400d4e1
	cmp      r0, #0                   ; 022566F0 000050e3
	beq      .loc_0225671C            ; 022566F4 0800000a
	str      sl, [r7, #0x1c]          ; 022566F8 1ca087e5
	mov      r0, #1                   ; 022566FC 0100a0e3
	bl       Sub_022424D0             ; 02256700 72afffeb
	ldrsh    r0, [r4, #4]             ; 02256704 f400d4e1
	bl       BattleSub_02242838       ; 02256708 4ab0ffeb
	ldr      r0, [pc, #-0x62c]        ; 0225670C 2c061fe5
	add      sp, sp, #0xc             ; 02256710 0cd08de2
	str      r0, [r7, #0x1c]          ; 02256714 1c0087e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256718 f08fbde8
.loc_0225671C:
	ldr      r0, [pc, #-0x680]        ; 0225671C 80061fe5
	str      r0, [r7, #0x1c]          ; 02256720 1c0087e5
	bl       BattleStepsClear         ; 02256724 9d0300eb
	ldr      r0, [pc, #-0x668]        ; 02256728 68061fe5
	bl       BattleSub_022576F8       ; 0225672C f10300eb
	add      sp, sp, #0xc             ; 02256730 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256734 f08fbde8
.loc_02256738:
	bl       PadGetPressed            ; 02256738 208ff8eb
	tst      r0, #1                   ; 0225673C 010010e3
	beq      .loc_02256754            ; 02256740 0300000a
	mov      r0, #0x17                ; 02256744 1700a0e3
	bl       BattleSub_02244820       ; 02256748 34b8ffeb
	add      sp, sp, #0xc             ; 0225674C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256750 f08fbde8
.loc_02256754:
	bl       PadGetPressed            ; 02256754 198ff8eb
	tst      r0, #2                   ; 02256758 020010e3
	addeq    sp, sp, #0xc             ; 0225675C 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256760 f08fbd08
	mov      r0, #0x1f                ; 02256764 1f00a0e3
	bl       BattleSub_02244820       ; 02256768 2cb8ffeb
.loc_0225676C:
	add      sp, sp, #0xc             ; 0225676C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256770 f08fbde8
	.word    0x0225FB28          ; 02256774
	.word    0x0225FAEC          ; 02256778


BattleSub_0225677C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225677C, 0x458 bytes
; calls: BattleBannerShow, BattleBannerBusy, TurnOrderBuild, TurnGetCurrentUnit, BattleSub_02250070, TurnNext, TurnGetPredictedUnit, BattleSub_022420F8 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225677C f8402de9
	sub      sp, sp, #0x48            ; 02256780 48d04de2
	ldr      r4, [pc, #0x414]         ; 02256784 14449fe5
	mov      r1, #0x114               ; 02256788 451fa0e3
	ldr      r2, [r4, #0x18]          ; 0225678C 182094e5
	mov      r7, #0x3c                ; 02256790 3c70a0e3
	cmp      r2, #0                   ; 02256794 000052e3
	mov      r5, #0                   ; 02256798 0050a0e3
	bne      .loc_02256808            ; 0225679C 1900001a
	mul      r5, r0, r1               ; 022567A0 900105e0
	ldr      r1, [pc, #0x3f8]         ; 022567A4 f8139fe5
	mov      r2, #0xa                 ; 022567A8 0a20a0e3
	ldrsh    r0, [r1, r5]             ; 022567AC f50091e1
	str      r2, [r4, #0x18]          ; 022567B0 182084e5
	cmp      r0, #0                   ; 022567B4 000050e3
	beq      .loc_02256B94            ; 022567B8 f500000a
	sub      r0, r0, #1               ; 022567BC 010040e2
	strh     r0, [r1, r5]             ; 022567C0 b50081e1
	ldrsh    r0, [r1, r5]             ; 022567C4 f50091e1
	cmp      r0, #0                   ; 022567C8 000050e3
	bne      .loc_02256B94            ; 022567CC f000001a
	str      r7, [sp]                 ; 022567D0 00708de5
	mov      r3, #0                   ; 022567D4 0030a0e3
	mov      r0, #0x50                ; 022567D8 5000a0e3
	mov      r1, #0x10                ; 022567DC 1010a0e3
	mov      r2, #0x14                ; 022567E0 1420a0e3
	str      r3, [sp, #4]             ; 022567E4 04308de5
	bl       BattleBannerShow         ; 022567E8 51c1ffeb
	ldr      r1, [pc, #0x3b4]         ; 022567EC b4139fe5
	mov      r0, #1                   ; 022567F0 0100a0e3
	ldr      r2, [r1, r5]             ; 022567F4 052091e7
	ldr      r1, [pc, #0x3ac]         ; 022567F8 ac139fe5
.loc_022567FC:
	str      r0, [r4, #0x18]          ; 022567FC 180084e5
	str      r2, [r1, r5]             ; 02256800 052081e7
	b        .loc_02256B94            ; 02256804 e20000ea
.loc_02256808:
	cmp      r2, #1                   ; 02256808 010052e3
	bne      .loc_02256820            ; 0225680C 0300001a
	bl       BattleBannerBusy         ; 02256810 82c1ffeb
	cmp      r0, #0                   ; 02256814 000050e3
	moveq    r0, #0xa                 ; 02256818 0a00a003
	b        .loc_02256AF8            ; 0225681C b50000ea
.loc_02256820:
	cmp      r2, #0xa                 ; 02256820 0a0052e3
	bne      .loc_02256888            ; 02256824 1700001a
	mul      r5, r0, r1               ; 02256828 900105e0
	ldr      r1, [pc, #0x37c]         ; 0225682C 7c139fe5
	mov      r2, #0x14                ; 02256830 1420a0e3
	ldrsh    r0, [r1, r5]             ; 02256834 f50091e1
	str      r2, [r4, #0x18]          ; 02256838 182084e5
	cmp      r0, #0                   ; 0225683C 000050e3
	beq      .loc_02256B94            ; 02256840 d300000a
	sub      r0, r0, #1               ; 02256844 010040e2
	strh     r0, [r1, r5]             ; 02256848 b50081e1
	ldrsh    r0, [r1, r5]             ; 0225684C f50091e1
	cmp      r0, #0                   ; 02256850 000050e3
	bne      .loc_02256B94            ; 02256854 ce00001a
	str      r7, [sp]                 ; 02256858 00708de5
	mov      r3, #0                   ; 0225685C 0030a0e3
	mov      r0, #0x50                ; 02256860 5000a0e3
	mov      r1, #0x10                ; 02256864 1010a0e3
	mov      r2, #0x15                ; 02256868 1520a0e3
	str      r3, [sp, #4]             ; 0225686C 04308de5
	bl       BattleBannerShow         ; 02256870 2fc1ffeb
	ldr      r1, [pc, #0x338]         ; 02256874 38139fe5
	mov      r0, #0xb                 ; 02256878 0b00a0e3
	ldr      r2, [r1, r5]             ; 0225687C 052091e7
	ldr      r1, [pc, #0x330]         ; 02256880 30139fe5
	b        .loc_022567FC            ; 02256884 dcffffea
.loc_02256888:
	cmp      r2, #0xb                 ; 02256888 0b0052e3
	bne      .loc_022568A0            ; 0225688C 0300001a
	bl       BattleBannerBusy         ; 02256890 62c1ffeb
	cmp      r0, #0                   ; 02256894 000050e3
	moveq    r0, #0x14                ; 02256898 1400a003
	b        .loc_02256AF8            ; 0225689C 950000ea
.loc_022568A0:
	cmp      r2, #0x14                ; 022568A0 140052e3
	bne      .loc_02256908            ; 022568A4 1700001a
	mul      r5, r0, r1               ; 022568A8 900105e0
	ldr      r1, [pc, #0x308]         ; 022568AC 08139fe5
	mov      r2, #0x1e                ; 022568B0 1e20a0e3
	ldrsh    r0, [r1, r5]             ; 022568B4 f50091e1
	str      r2, [r4, #0x18]          ; 022568B8 182084e5
	cmp      r0, #0                   ; 022568BC 000050e3
	beq      .loc_02256B94            ; 022568C0 b300000a
	sub      r0, r0, #1               ; 022568C4 010040e2
	strh     r0, [r1, r5]             ; 022568C8 b50081e1
	ldrsh    r0, [r1, r5]             ; 022568CC f50091e1
	cmp      r0, #0                   ; 022568D0 000050e3
	bne      .loc_02256B94            ; 022568D4 ae00001a
	str      r7, [sp]                 ; 022568D8 00708de5
	mov      r3, #0                   ; 022568DC 0030a0e3
	mov      r0, #0x50                ; 022568E0 5000a0e3
	mov      r1, #0x10                ; 022568E4 1010a0e3
	mov      r2, #0x16                ; 022568E8 1620a0e3
	str      r3, [sp, #4]             ; 022568EC 04308de5
	bl       BattleBannerShow         ; 022568F0 0fc1ffeb
	ldr      r1, [pc, #0x2c4]         ; 022568F4 c4129fe5
	mov      r0, #0x15                ; 022568F8 1500a0e3
	ldr      r2, [r1, r5]             ; 022568FC 052091e7
	ldr      r1, [pc, #0x2bc]         ; 02256900 bc129fe5
	b        .loc_022567FC            ; 02256904 bcffffea
.loc_02256908:
	cmp      r2, #0x15                ; 02256908 150052e3
	bne      .loc_02256920            ; 0225690C 0300001a
	bl       BattleBannerBusy         ; 02256910 42c1ffeb
	cmp      r0, #0                   ; 02256914 000050e3
	moveq    r0, #0x16                ; 02256918 1600a003
	b        .loc_02256AF8            ; 0225691C 750000ea
.loc_02256920:
	cmp      r2, #0x16                ; 02256920 160052e3
	bne      .loc_022569B4            ; 02256924 2200001a
	bl       TurnOrderBuild           ; 02256928 0ee5ffeb
	bl       TurnGetCurrentUnit       ; 0225692C 00afffeb
	bl       BattleSub_02250070       ; 02256930 cee5ffeb
	str      r0, [sp, #0x28]          ; 02256934 28008de5
	add      r4, sp, #0x28            ; 02256938 28408de2
.loc_0225693C:
	bl       TurnNext                 ; 0225693C b8e5ffeb
	add      r1, r4, r5, lsl #2       ; 02256940 051184e0
	add      r5, r5, #1               ; 02256944 015085e2
	str      r0, [r1, #4]             ; 02256948 040081e5
	cmp      r5, #6                   ; 0225694C 060055e3
	blt      .loc_0225693C            ; 02256950 f9ffffba
	add      r4, sp, #8               ; 02256954 08408de2
	mov      r0, r4                   ; 02256958 0400a0e1
	bl       TurnGetPredictedUnit     ; 0225695C faaeffeb
	mov      r3, #0                   ; 02256960 0030a0e3
	mov      r5, r3                   ; 02256964 0350a0e1
	add      r2, sp, #0x28            ; 02256968 28208de2
.loc_0225696C:
	ldr      r1, [r2, r5, lsl #2]     ; 0225696C 051192e7
	ldr      r0, [r4, r5, lsl #2]     ; 02256970 050194e7
	add      r5, r5, #1               ; 02256974 015085e2
	cmp      r1, r0                   ; 02256978 000051e1
	addne    r3, r3, #1               ; 0225697C 01308312
	cmp      r5, #5                   ; 02256980 050055e3
	blt      .loc_0225696C            ; 02256984 f8ffffba
	cmp      r3, #0                   ; 02256988 000053e3
	ldreq    r0, [pc, #0x20c]         ; 0225698C 0c029f05
	moveq    r1, #0x1e                ; 02256990 1e10a003
	streq    r1, [r0, #0x18]          ; 02256994 18108005
	beq      .loc_02256B94            ; 02256998 7d00000a
	bl       BattleSub_022420F8       ; 0225699C d5adffeb
.loc_022569A0:
	ldr      r0, [pc, #0x1f8]         ; 022569A0 f8019fe5
	ldr      r1, [r0, #0x18]          ; 022569A4 181090e5
	add      r1, r1, #1               ; 022569A8 011081e2
	str      r1, [r0, #0x18]          ; 022569AC 181080e5
	b        .loc_02256B94            ; 022569B0 770000ea
.loc_022569B4:
	cmp      r2, #0x17                ; 022569B4 170052e3
	bne      .loc_022569DC            ; 022569B8 0700001a
	bl       TurnPlatesMoving         ; 022569BC e5adffeb
	cmp      r0, #0                   ; 022569C0 000050e3
	bne      .loc_02256B94            ; 022569C4 7200001a
	bl       BattleSub_022501B0       ; 022569C8 f8e5ffeb
	ldr      r0, [r4, #0x18]          ; 022569CC 180094e5
	add      r0, r0, #1               ; 022569D0 010080e2
.loc_022569D4:
	str      r0, [r4, #0x18]          ; 022569D4 180084e5
	b        .loc_02256B94            ; 022569D8 6d0000ea
.loc_022569DC:
	cmp      r2, #0x18                ; 022569DC 180052e3
	bne      .loc_022569F4            ; 022569E0 0300001a
	bl       TurnPlatesMoving         ; 022569E4 dbadffeb
	cmp      r0, #0                   ; 022569E8 000050e3
	moveq    r0, #0x1e                ; 022569EC 1e00a003
	b        .loc_02256AF8            ; 022569F0 400000ea
.loc_022569F4:
	cmp      r2, #0x1e                ; 022569F4 1e0052e3
	bne      .loc_02256AE4            ; 022569F8 3900001a
	mul      r6, r0, r1               ; 022569FC 900106e0
	ldr      r1, [pc, #0x1c0]         ; 02256A00 c0119fe5
	ldrb     r0, [r1, r6]             ; 02256A04 0600d1e7
	cmp      r0, #0                   ; 02256A08 000050e3
	beq      .loc_02256ADC            ; 02256A0C 3200000a
	sub      r0, r0, #1               ; 02256A10 010040e2
	strb     r0, [r1, r6]             ; 02256A14 0600c1e7
	tst      r0, #0xff                ; 02256A18 ff0010e3
	bne      .loc_02256AD8            ; 02256A1C 2d00001a
	ldr      r4, [pc, #0x1a4]         ; 02256A20 a4419fe5
	ldrb     r0, [r4, r6]             ; 02256A24 0600d4e7
	cmp      r0, #2                   ; 02256A28 020050e3
	bne      .loc_02256A4C            ; 02256A2C 0600001a
	str      r7, [sp]                 ; 02256A30 00708de5
	mov      r3, r5                   ; 02256A34 0530a0e1
	mov      r0, #0x50                ; 02256A38 5000a0e3
	mov      r1, #0x10                ; 02256A3C 1010a0e3
	mov      r2, #0x18                ; 02256A40 1820a0e3
	str      r3, [sp, #4]             ; 02256A44 04308de5
	bl       BattleBannerShow         ; 02256A48 b9c0ffeb
.loc_02256A4C:
	ldrb     r0, [r4, r6]             ; 02256A4C 0600d4e7
	cmp      r0, #4                   ; 02256A50 040050e3
	bne      .loc_02256A74            ; 02256A54 0600001a
	str      r7, [sp]                 ; 02256A58 00708de5
	mov      r3, #0                   ; 02256A5C 0030a0e3
	mov      r0, #0x50                ; 02256A60 5000a0e3
	mov      r1, #0x10                ; 02256A64 1010a0e3
	mov      r2, #0x17                ; 02256A68 1720a0e3
	str      r3, [sp, #4]             ; 02256A6C 04308de5
	bl       BattleBannerShow         ; 02256A70 afc0ffeb
.loc_02256A74:
	ldrb     r0, [r4, r6]             ; 02256A74 0600d4e7
	cmp      r0, #5                   ; 02256A78 050050e3
	bne      .loc_02256A9C            ; 02256A7C 0600001a
	str      r7, [sp]                 ; 02256A80 00708de5
	mov      r3, #0                   ; 02256A84 0030a0e3
	mov      r0, #0x50                ; 02256A88 5000a0e3
	mov      r1, #0x10                ; 02256A8C 1010a0e3
	mov      r2, #0x19                ; 02256A90 1920a0e3
	str      r3, [sp, #4]             ; 02256A94 04308de5
	bl       BattleBannerShow         ; 02256A98 a5c0ffeb
.loc_02256A9C:
	ldrb     r0, [r4, r6]             ; 02256A9C 0600d4e7
	cmp      r0, #1                   ; 02256AA0 010050e3
	bne      .loc_02256AC4            ; 02256AA4 0600001a
	str      r7, [sp]                 ; 02256AA8 00708de5
	mov      r3, #0                   ; 02256AAC 0030a0e3
	mov      r0, #0x50                ; 02256AB0 5000a0e3
	mov      r1, #0x10                ; 02256AB4 1010a0e3
	mov      r2, #0x1a                ; 02256AB8 1a20a0e3
	str      r3, [sp, #4]             ; 02256ABC 04308de5
	bl       BattleBannerShow         ; 02256AC0 9bc0ffeb
.loc_02256AC4:
	strb     r5, [r4, r6]             ; 02256AC4 0650c4e7
	bl       BattleHpMpBarRetarget    ; 02256AC8 d9aeffeb
	bl       BattleHpMpBarRetargetB   ; 02256ACC 32c4ffeb
	bl       BattleDrawHpTextA        ; 02256AD0 5d94ffeb
	b        .loc_022569A0            ; 02256AD4 b1ffffea
.loc_02256AD8:
	b        .loc_02256ADC            ; 02256AD8 ffffffea
.loc_02256ADC:
	mov      r0, #0x28                ; 02256ADC 2800a0e3
	b        .loc_022569D4            ; 02256AE0 bbffffea
.loc_02256AE4:
	cmp      r2, #0x1f                ; 02256AE4 1f0052e3
	bne      .loc_02256B00            ; 02256AE8 0400001a
	bl       BattleBannerBusy         ; 02256AEC cbc0ffeb
	cmp      r0, #0                   ; 02256AF0 000050e3
	moveq    r0, #0x28                ; 02256AF4 2800a003
.loc_02256AF8:
	streq    r0, [r4, #0x18]          ; 02256AF8 18008405
	b        .loc_02256B94            ; 02256AFC 240000ea
.loc_02256B00:
	cmp      r2, #0x28                ; 02256B00 280052e3
	bne      .loc_02256B74            ; 02256B04 1a00001a
	mul      r2, r0, r1               ; 02256B08 900102e0
	ldr      r1, [pc, #0xbc]          ; 02256B0C bc109fe5
	ldrsb    r0, [r1, r2]             ; 02256B10 d20091e1
	cmp      r0, #0                   ; 02256B14 000050e3
	beq      .loc_02256B64            ; 02256B18 1100000a
	sub      r0, r0, #1               ; 02256B1C 010040e2
	strb     r0, [r1, r2]             ; 02256B20 0200c1e7
	ldrsb    r0, [r1, r2]             ; 02256B24 d20091e1
	cmp      r0, #0                   ; 02256B28 000050e3
	bne      .loc_02256B54            ; 02256B2C 0800001a
	str      r7, [sp]                 ; 02256B30 00708de5
	mov      r3, r5                   ; 02256B34 0530a0e1
	mov      r0, #0x50                ; 02256B38 5000a0e3
	mov      r1, #0x10                ; 02256B3C 1010a0e3
	mov      r2, #0x1c                ; 02256B40 1c20a0e3
	str      r3, [sp, #4]             ; 02256B44 04308de5
	bl       BattleBannerShow         ; 02256B48 79c0ffeb
	mov      r0, #0x29                ; 02256B4C 2900a0e3
	b        .loc_022569D4            ; 02256B50 9fffffea
.loc_02256B54:
	add      sp, sp, #0x48            ; 02256B54 48d08de2
	str      r5, [r4, #0x18]          ; 02256B58 185084e5
	mov      r0, #1                   ; 02256B5C 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02256B60 f880bde8
.loc_02256B64:
	add      sp, sp, #0x48            ; 02256B64 48d08de2
	str      r5, [r4, #0x18]          ; 02256B68 185084e5
	mov      r0, #1                   ; 02256B6C 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02256B70 f880bde8
.loc_02256B74:
	cmp      r2, #0x29                ; 02256B74 290052e3
	bne      .loc_02256B94            ; 02256B78 0500001a
	bl       BattleBannerBusy         ; 02256B7C a7c0ffeb
	cmp      r0, #0                   ; 02256B80 000050e3
	addeq    sp, sp, #0x48            ; 02256B84 48d08d02
	streq    r5, [r4, #0x18]          ; 02256B88 18508405
	moveq    r0, #1                   ; 02256B8C 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02256B90 f880bd08
.loc_02256B94:
	mov      r0, #0                   ; 02256B94 0000a0e3
	add      sp, sp, #0x48            ; 02256B98 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02256B9C f880bde8
	.word    0x0225FAFC          ; 02256BA0
	.word    0x0225FC20          ; 02256BA4
	.word    0x0225FC0C          ; 02256BA8
	.word    0x0225FC00          ; 02256BAC
	.word    0x0225FC22          ; 02256BB0
	.word    0x0225FC10          ; 02256BB4
	.word    0x0225FC04          ; 02256BB8
	.word    0x0225FC24          ; 02256BBC
	.word    0x0225FC14          ; 02256BC0
	.word    0x0225FC08          ; 02256BC4
	.word    0x0225FBF1          ; 02256BC8
	.word    0x0225FBF0          ; 02256BCC
	.word    0x0225FBF5          ; 02256BD0


UnitCheckCanAct::
; unit_check_can_act: stun, paralysis, sleep, confusion, and not obeying below
; a friendship of 50.
; arm at 0x02256BD4, 0xE4 bytes
; calls: UnitRollParalysis, UnitRollConfusion, BattleRandom
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02256BD4 38402de9
	mov      r1, #0x114               ; 02256BD8 451fa0e3
	smulbb   r5, r0, r1               ; 02256BDC 800165e1
	ldr      r2, [pc, #0xbc]          ; 02256BE0 bc209fe5
	ldr      r3, [pc, #0xbc]          ; 02256BE4 bc309fe5
	ldrsb    r1, [r2, r5]             ; 02256BE8 d51092e1
	ldrsh    r4, [r3, r5]             ; 02256BEC f54093e1
	cmp      r1, #0                   ; 02256BF0 000051e3
	movne    r0, #0                   ; 02256BF4 0000a013
	strbne   r0, [r2, r5]             ; 02256BF8 0500c217
	movne    r0, #4                   ; 02256BFC 0400a013
	popne    {r3, r4, r5, pc}         ; 02256C00 3880bd18
	ldr      r1, [pc, #0xa0]          ; 02256C04 a0109fe5
	ldrb     r1, [r1, r5]             ; 02256C08 0510d1e7
	cmp      r1, #2                   ; 02256C0C 020051e3
	beq      .loc_02256C44            ; 02256C10 0b00000a
	cmp      r1, #4                   ; 02256C14 040051e3
	beq      .loc_02256C28            ; 02256C18 0200000a
	cmp      r1, #5                   ; 02256C1C 050051e3
	beq      .loc_02256C3C            ; 02256C20 0500000a
	b        .loc_02256C54            ; 02256C24 0a0000ea
.loc_02256C28:
	bl       UnitRollParalysis        ; 02256C28 3aecffeb
	cmp      r0, #1                   ; 02256C2C 010050e3
	bne      .loc_02256C54            ; 02256C30 0700001a
	mov      r0, #1                   ; 02256C34 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02256C38 3880bde8
.loc_02256C3C:
	mov      r0, #1                   ; 02256C3C 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02256C40 3880bde8
.loc_02256C44:
	bl       UnitRollConfusion        ; 02256C44 02ecffeb
	cmp      r0, #1                   ; 02256C48 010050e3
	moveq    r0, #2                   ; 02256C4C 0200a003
	popeq    {r3, r4, r5, pc}         ; 02256C50 3880bd08
.loc_02256C54:
	ldr      r0, [pc, #0x54]          ; 02256C54 54009fe5
	ldrb     r0, [r0, r5]             ; 02256C58 0500d0e7
	tst      r0, #1                   ; 02256C5C 010010e3
	bne      .loc_02256C9C            ; 02256C60 0d00001a
	cmp      r4, #0x32                ; 02256C64 320054e3
	bge      .loc_02256C9C            ; 02256C68 0b0000aa
	bl       BattleRandom             ; 02256C6C e5e3ffeb
	ldr      r3, [pc, #0x3c]          ; 02256C70 3c309fe5
	lsr      r1, r0, #0x1f            ; 02256C74 a01fa0e1
	smull    r2, r5, r3, r0           ; 02256C78 9320c5e0
	add      r5, r1, r5, asr #5       ; 02256C7C c55281e0
	mov      r3, #0x64                ; 02256C80 6430a0e3
	smull    r1, r2, r3, r5           ; 02256C84 9315c2e0
	rsb      r2, r4, #0x46            ; 02256C88 462064e2
	sub      r5, r0, r1               ; 02256C8C 015040e0
	cmp      r2, r5                   ; 02256C90 050052e1
	movge    r0, #3                   ; 02256C94 0300a0a3
	popge    {r3, r4, r5, pc}         ; 02256C98 3880bda8
.loc_02256C9C:
	mov      r0, #0                   ; 02256C9C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02256CA0 3880bde8
	.word    0x0225FBF4          ; 02256CA4
	.word    0x0225FBAE          ; 02256CA8
	.word    0x0225FBF0          ; 02256CAC
	.word    0x0225FBF7          ; 02256CB0
	.word    0x51EB851F          ; 02256CB4


UnitConfusedAction::
; Uses multiply instructions
; Contains a loop
; arm at 0x02256CB8, 0x1A0 bytes
; calls: SkillGetMpCost, Sub_0223ED44, AiChooseTarget, SkillGetEffectValue
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02256CB8 f84f2de9
	sub      sp, sp, #0x10            ; 02256CBC 10d04de2
	mvn      r1, #0                   ; 02256CC0 0010e0e3
	strh     r1, [sp, #0xc]           ; 02256CC4 bc10cde1
	ldrsh    r2, [sp, #0xc]           ; 02256CC8 fc20dde1
	mov      r6, #0                   ; 02256CCC 0060a0e3
	mov      sl, r0                   ; 02256CD0 00a0a0e1
	ldr      r1, [pc, #0x170]         ; 02256CD4 70119fe5
	mov      r0, #0x114               ; 02256CD8 450fa0e3
	mov      r5, r6                   ; 02256CDC 0650a0e1
	smlabb   r8, sl, r0, r1           ; 02256CE0 8a1008e1
	add      r0, r5, #1               ; 02256CE4 010085e2
	lsl      r0, r0, #0x10            ; 02256CE8 0008a0e1
	mov      sb, r6                   ; 02256CEC 0690a0e1
	strh     r2, [sp, #0xa]           ; 02256CF0 ba20cde1
	strh     r2, [sp, #8]             ; 02256CF4 b820cde1
	strh     r2, [sp, #6]             ; 02256CF8 b620cde1
	asr      r4, r0, #0x10            ; 02256CFC 4048a0e1
	add      fp, sp, #6               ; 02256D00 06b08de2
.loc_02256D04:
	add      r0, r8, sb, lsl #1       ; 02256D04 890088e0
	ldrsh    r1, [r0, #0x40]          ; 02256D08 f014d0e1
	mov      r7, r5                   ; 02256D0C 0570a0e1
	cmp      r1, #0                   ; 02256D10 000051e3
	blt      .loc_02256D60            ; 02256D14 110000ba
	mov      r0, sl                   ; 02256D18 0a00a0e1
	bl       SkillGetMpCost           ; 02256D1C de9fffeb
	ldrsh    r1, [r8, #0x3c]          ; 02256D20 fc13d8e1
	cmp      r0, r1                   ; 02256D24 010050e1
	bgt      .loc_02256D60            ; 02256D28 0c0000ca
	add      r0, r8, sb, lsl #1       ; 02256D2C 890088e0
	ldrsh    r0, [r0, #0x40]          ; 02256D30 f004d0e1
	bl       Sub_0223ED44             ; 02256D34 02a0ffeb
	cmp      r0, #0                   ; 02256D38 000050e3
	bne      .loc_02256D60            ; 02256D3C 0700001a
	add      r0, r8, sb, lsl #1       ; 02256D40 890088e0
	ldrsh    r1, [r0, #0x40]          ; 02256D44 f014d0e1
	add      r0, sp, #0               ; 02256D48 00008de2
	mov      r2, #1                   ; 02256D4C 0120a0e3
	mov      r3, r5                   ; 02256D50 0530a0e1
	bl       AiChooseTarget           ; 02256D54 10f4ffeb
	cmp      r0, #1                   ; 02256D58 010050e3
	moveq    r7, r4                   ; 02256D5C 0470a001
.loc_02256D60:
	cmp      r7, #0                   ; 02256D60 000057e3
	beq      .loc_02256D90            ; 02256D64 0900000a
	add      r0, r8, sb, lsl #1       ; 02256D68 890088e0
	ldrsh    r7, [r0, #0x40]          ; 02256D6C f074d0e1
	ldrb     r2, [sp]                 ; 02256D70 0020dde5
	add      r0, sp, #1               ; 02256D74 01008de2
	lsl      r3, r6, #1               ; 02256D78 8630a0e1
	add      r1, r6, #1               ; 02256D7C 011086e2
	strb     r2, [r0, r6]             ; 02256D80 0620c0e7
	lsl      r0, r1, #0x10            ; 02256D84 0108a0e1
	strh     r7, [fp, r3]             ; 02256D88 b3708be1
	asr      r6, r0, #0x10            ; 02256D8C 4068a0e1
.loc_02256D90:
	add      r0, sb, #1               ; 02256D90 010089e2
	lsl      r0, r0, #0x10            ; 02256D94 0008a0e1
	asr      sb, r0, #0x10            ; 02256D98 4098a0e1
	cmp      sb, #4                   ; 02256D9C 040059e3
	blt      .loc_02256D04            ; 02256DA0 d7ffffba
	cmp      r6, #0                   ; 02256DA4 000056e3
	beq      .loc_02256E30            ; 02256DA8 2000000a
	ldr      sl, [pc, #0x9c]          ; 02256DAC 9ca09fe5
	cmp      r6, #0                   ; 02256DB0 000056e3
	mov      r4, #0                   ; 02256DB4 0040a0e3
	addle    sp, sp, #0x10            ; 02256DB8 10d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256DBC f88fbdd8
	ldr      r5, [pc, #0x8c]          ; 02256DC0 8c509fe5
	mov      r7, #1                   ; 02256DC4 0170a0e3
	add      fp, sp, #1               ; 02256DC8 01b08de2
	add      sb, sp, #6               ; 02256DCC 06908de2
	mov      r8, r4                   ; 02256DD0 0480a0e1
.loc_02256DD4:
	lsl      r0, r4, #1               ; 02256DD4 8400a0e1
	ldrsh    r0, [sb, r0]             ; 02256DD8 f00099e1
	mov      r1, r8                   ; 02256DDC 0810a0e1
	bl       SkillGetEffectValue      ; 02256DE0 a29fffeb
	cmp      r0, sl                   ; 02256DE4 0a0050e1
	bge      .loc_02256E14            ; 02256DE8 090000aa
	lsl      r0, r4, #1               ; 02256DEC 8400a0e1
	ldrsh    sl, [sb, r0]             ; 02256DF0 f0a099e1
	mov      r1, r8                   ; 02256DF4 0810a0e1
	mov      r0, sl                   ; 02256DF8 0a00a0e1
	bl       SkillGetEffectValue      ; 02256DFC 9b9fffeb
	strh     r7, [r5, #0x36]          ; 02256E00 b673c5e1
	ldrb     r1, [fp, r4]             ; 02256E04 0410dbe7
	strh     sl, [r5, #0x38]          ; 02256E08 b8a3c5e1
	mov      sl, r0                   ; 02256E0C 00a0a0e1
	strb     r1, [r5, #0x3c]          ; 02256E10 3c10c5e5
.loc_02256E14:
	add      r0, r4, #1               ; 02256E14 010084e2
	lsl      r0, r0, #0x10            ; 02256E18 0008a0e1
	cmp      r6, r0, asr #16          ; 02256E1C 400856e1
	asr      r4, r0, #0x10            ; 02256E20 4048a0e1
	bgt      .loc_02256DD4            ; 02256E24 eaffffca
	add      sp, sp, #0x10            ; 02256E28 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256E2C f88fbde8
.loc_02256E30:
	ldr      r0, [pc, #0x1c]          ; 02256E30 1c009fe5
	mov      r1, #0x100               ; 02256E34 011ca0e3
	strh     r1, [r0, #0x36]          ; 02256E38 b613c0e1
	rsb      r1, r1, #0xff            ; 02256E3C ff1061e2
	strh     r1, [r0, #0x38]          ; 02256E40 b813c0e1
	add      sp, sp, #0x10            ; 02256E44 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256E48 f88fbde8
	.word    0x0225FB7C          ; 02256E4C
	.word    0x0000270F          ; 02256E50
	.word    0x0225FAFC          ; 02256E54


AiAutoBattle::
; Uses multiply instructions
; Contains a loop
; arm at 0x02256E58, 0x670 bytes
; calls: SkillGetMpCost, Sub_0223ED44, SkillGetEffectType, SkillGetTargets, AiChooseHealTarget, AiChooseTarget, BattleGetTargets, MaskCountCommon ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02256E58 f84f2de9
	sub      sp, sp, #0x18            ; 02256E5C 18d04de2
	mov      sl, r0                   ; 02256E60 00a0a0e1
	mov      r0, #0x114               ; 02256E64 450fa0e3
	mul      r0, sl, r0               ; 02256E68 9a0000e0
	str      r0, [sp]                 ; 02256E6C 00008de5
	mvn      r0, #0                   ; 02256E70 0000e0e3
	strh     r0, [sp, #0x14]          ; 02256E74 b401cde1
	ldrsh    r2, [sp, #0x14]          ; 02256E78 f421dde1
	mov      r6, #0                   ; 02256E7C 0060a0e3
	ldr      r1, [pc, #0x628]         ; 02256E80 28169fe5
	ldr      r0, [sp]                 ; 02256E84 00009de5
	strh     r2, [sp, #0x12]          ; 02256E88 b221cde1
	ldrsh    r0, [r1, r0]             ; 02256E8C f00091e1
	strh     r2, [sp, #0x10]          ; 02256E90 b021cde1
	strh     r2, [sp, #0xe]           ; 02256E94 be20cde1
	strh     r6, [sp, #0xc]           ; 02256E98 bc60cde1
	strh     r6, [sp, #0xa]           ; 02256E9C ba60cde1
	strh     r6, [sp, #8]             ; 02256EA0 b860cde1
	strh     r6, [sp, #6]             ; 02256EA4 b660cde1
	cmp      r0, #0x64                ; 02256EA8 640050e3
	add      r4, sp, #0xe             ; 02256EAC 0e408de2
	mov      fp, r6                   ; 02256EB0 06b0a0e1
	bne      .loc_02257148            ; 02256EB4 a300001a
	ldr      r1, [pc, #0x5f4]         ; 02256EB8 f4159fe5
	ldr      r0, [sp]                 ; 02256EBC 00009de5
	mov      r8, r6                   ; 02256EC0 0680a0e1
	add      sb, r1, r0               ; 02256EC4 009081e0
	add      r0, fp, #1               ; 02256EC8 01008be2
	lsl      r0, r0, #0x10            ; 02256ECC 0008a0e1
	asr      r5, r0, #0x10            ; 02256ED0 4058a0e1
.loc_02256ED4:
	add      r0, sb, r8, lsl #1       ; 02256ED4 880089e0
	ldrsh    r1, [r0, #0x40]          ; 02256ED8 f014d0e1
	mov      r7, fp                   ; 02256EDC 0b70a0e1
	cmp      r1, #0                   ; 02256EE0 000051e3
	blt      .loc_02256F28            ; 02256EE4 0f0000ba
	mov      r0, sl                   ; 02256EE8 0a00a0e1
	bl       SkillGetMpCost           ; 02256EEC 6a9fffeb
	ldrsh    r1, [sb, #0x3c]          ; 02256EF0 fc13d9e1
	cmp      r0, r1                   ; 02256EF4 010050e1
	bgt      .loc_02256F28            ; 02256EF8 0a0000ca
	add      r0, sb, r8, lsl #1       ; 02256EFC 880089e0
	ldrsh    r0, [r0, #0x40]          ; 02256F00 f004d0e1
	bl       Sub_0223ED44             ; 02256F04 8e9fffeb
	cmp      r0, #0                   ; 02256F08 000050e3
	beq      .loc_02256F28            ; 02256F0C 0500000a
	add      r0, sb, r8, lsl #1       ; 02256F10 880089e0
	ldrsh    r0, [r0, #0x40]          ; 02256F14 f004d0e1
	mov      r1, fp                   ; 02256F18 0b10a0e1
	bl       SkillGetEffectType       ; 02256F1C 3d9fffeb
	cmp      r0, #0xc                 ; 02256F20 0c0050e3
	moveq    r7, r5                   ; 02256F24 0570a001
.loc_02256F28:
	cmp      r7, #0                   ; 02256F28 000057e3
	beq      .loc_02256F50            ; 02256F2C 0700000a
	add      r0, sb, r8, lsl #1       ; 02256F30 880089e0
	ldrsh    r0, [r0, #0x40]          ; 02256F34 f004d0e1
	lsl      r1, r6, #1               ; 02256F38 8610a0e1
	strh     r0, [r4, r1]             ; 02256F3C b10084e1
	bl       SkillGetTargets          ; 02256F40 0e9fffeb
	add      r0, r6, #1               ; 02256F44 010086e2
	lsl      r0, r0, #0x10            ; 02256F48 0008a0e1
	asr      r6, r0, #0x10            ; 02256F4C 4068a0e1
.loc_02256F50:
	add      r0, r8, #1               ; 02256F50 010088e2
	lsl      r0, r0, #0x10            ; 02256F54 0008a0e1
	asr      r8, r0, #0x10            ; 02256F58 4088a0e1
	cmp      r8, #4                   ; 02256F5C 040058e3
	blt      .loc_02256ED4            ; 02256F60 dbffffba
	cmp      r6, #0                   ; 02256F64 000056e3
	ldr      r0, [pc, #0x544]         ; 02256F68 44059fe5
	beq      .loc_02257010            ; 02256F6C 2700000a
	ldr      r3, [pc, #0x540]         ; 02256F70 40359fe5
	mov      r1, #0                   ; 02256F74 0010a0e3
	mov      r5, #0x114               ; 02256F78 455fa0e3
.loc_02256F7C:
	mla      r7, r1, r5, r0           ; 02256F7C 910527e0
	ldrsh    r2, [r7, #0x28]          ; 02256F80 f822d7e1
	cmp      r2, #0                   ; 02256F84 000052e3
	blt      .loc_02256FFC            ; 02256F88 1b0000ba
	ldrsb    r2, [r7, #0x6e]          ; 02256F8C de26d7e1
	cmp      r2, #5                   ; 02256F90 050052e3
	bge      .loc_02256FFC            ; 02256F94 180000aa
	ldr      fp, [r7, #0x34]          ; 02256F98 34b097e5
	cmp      fp, #0                   ; 02256F9C 00005be3
	ble      .loc_02256FFC            ; 02256FA0 150000da
	ldrb     r2, [r7, #0x74]          ; 02256FA4 7420d7e5
	cmp      r2, #3                   ; 02256FA8 030052e3
	ldrne    r7, [r7, #0x38]          ; 02256FAC 38709715
	smullne  r2, r8, r3, r7           ; 02256FB0 9327c810
	addne    r8, r8, r7, lsr #31      ; 02256FB4 a78f8810
	cmpne    fp, r8                   ; 02256FB8 08005b11
	bge      .loc_02256FFC            ; 02256FBC 0e0000aa
	sub      r1, r6, #1               ; 02256FC0 011046e2
	add      r0, sp, #0xe             ; 02256FC4 0e008de2
	lsl      r1, r1, #1               ; 02256FC8 8110a0e1
	ldrsh    r0, [r0, r1]             ; 02256FCC f10090e1
	ldr      r1, [pc, #0x4e4]         ; 02256FD0 e4149fe5
	mov      r2, #1                   ; 02256FD4 0120a0e3
	strh     r2, [r1, #0x36]          ; 02256FD8 b623c1e1
	strh     r0, [r1, #0x38]          ; 02256FDC b803c1e1
	bl       SkillGetTargets          ; 02256FE0 e69effeb
	mov      r1, r0                   ; 02256FE4 0010a0e1
	ldr      r0, [pc, #0x4d0]         ; 02256FE8 d0049fe5
	mov      r2, #2                   ; 02256FEC 0220a0e3
	bl       AiChooseHealTarget       ; 02256FF0 ade6ffeb
	add      sp, sp, #0x18            ; 02256FF4 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02256FF8 f88fbde8
.loc_02256FFC:
	add      r1, r1, #1               ; 02256FFC 011081e2
	lsl      r1, r1, #0x10            ; 02257000 0118a0e1
	asr      r1, r1, #0x10            ; 02257004 4118a0e1
	cmp      r1, #6                   ; 02257008 060051e3
	blt      .loc_02256F7C            ; 0225700C daffffba
.loc_02257010:
	mov      r6, #0                   ; 02257010 0060a0e3
	mov      r0, r6                   ; 02257014 0600a0e1
	add      r0, r0, #1               ; 02257018 010080e2
	lsl      r0, r0, #0x10            ; 0225701C 0008a0e1
	mov      r7, r6                   ; 02257020 0670a0e1
	asr      r5, r0, #0x10            ; 02257024 4058a0e1
.loc_02257028:
	add      r0, sb, r7, lsl #1       ; 02257028 870089e0
	ldrsh    r1, [r0, #0x40]          ; 0225702C f014d0e1
	mov      r8, #0                   ; 02257030 0080a0e3
	cmp      r1, #0                   ; 02257034 000051e3
	blt      .loc_0225707C            ; 02257038 0f0000ba
	mov      r0, sl                   ; 0225703C 0a00a0e1
	bl       SkillGetMpCost           ; 02257040 159fffeb
	ldrsh    r1, [sb, #0x3c]          ; 02257044 fc13d9e1
	cmp      r0, r1                   ; 02257048 010050e1
	bgt      .loc_0225707C            ; 0225704C 0a0000ca
	add      r0, sb, r7, lsl #1       ; 02257050 870089e0
	ldrsh    r0, [r0, #0x40]          ; 02257054 f004d0e1
	bl       Sub_0223ED44             ; 02257058 399fffeb
	cmp      r0, #0                   ; 0225705C 000050e3
	beq      .loc_0225707C            ; 02257060 0500000a
	add      r0, sb, r7, lsl #1       ; 02257064 870089e0
	ldrsh    r0, [r0, #0x40]          ; 02257068 f004d0e1
	mov      r1, r8                   ; 0225706C 0810a0e1
	bl       SkillGetEffectType       ; 02257070 e89effeb
	cmp      r0, #0xf                 ; 02257074 0f0050e3
	moveq    r8, r5                   ; 02257078 0580a001
.loc_0225707C:
	cmp      r8, #0                   ; 0225707C 000058e3
	beq      .loc_022570A8            ; 02257080 0800000a
	add      r0, sb, r7, lsl #1       ; 02257084 870089e0
	ldrsh    r0, [r0, #0x40]          ; 02257088 f004d0e1
	lsl      r2, r6, #1               ; 0225708C 8620a0e1
	add      r1, sp, #0xe             ; 02257090 0e108de2
	strh     r0, [r1, r2]             ; 02257094 b20081e1
	bl       SkillGetTargets          ; 02257098 b89effeb
	add      r0, r6, #1               ; 0225709C 010086e2
	lsl      r0, r0, #0x10            ; 022570A0 0008a0e1
	asr      r6, r0, #0x10            ; 022570A4 4068a0e1
.loc_022570A8:
	add      r0, r7, #1               ; 022570A8 010087e2
	lsl      r0, r0, #0x10            ; 022570AC 0008a0e1
	asr      r7, r0, #0x10            ; 022570B0 4078a0e1
	cmp      r7, #4                   ; 022570B4 040057e3
	add      r2, sp, #0xe             ; 022570B8 0e208de2
	blt      .loc_02257028            ; 022570BC d9ffffba
	cmp      r6, #0                   ; 022570C0 000056e3
	ldr      r5, [pc, #0x3e8]         ; 022570C4 e8539fe5
	beq      .loc_02257148            ; 022570C8 1e00000a
	mov      r7, #0                   ; 022570CC 0070a0e3
	mov      r1, #0x114               ; 022570D0 451fa0e3
.loc_022570D4:
	smlabb   r3, r7, r1, r5           ; 022570D4 875103e1
	ldrsh    r0, [r3, #0x28]          ; 022570D8 f802d3e1
	cmp      r0, #0                   ; 022570DC 000050e3
	blt      .loc_02257134            ; 022570E0 130000ba
	ldrsb    r0, [r3, #0x6e]          ; 022570E4 de06d3e1
	cmp      r0, #0x10                ; 022570E8 100050e3
	bge      .loc_02257134            ; 022570EC 100000aa
	ldr      r0, [r3, #0x34]          ; 022570F0 340093e5
	mov      r3, #1                   ; 022570F4 0130a0e3
	cmp      r0, #0                   ; 022570F8 000050e3
	bgt      .loc_02257134            ; 022570FC 0c0000ca
	sub      r0, r6, #1               ; 02257100 010046e2
	lsl      r0, r0, #1               ; 02257104 8000a0e1
	ldr      r1, [pc, #0x3ac]         ; 02257108 ac139fe5
	ldrsh    r0, [r2, r0]             ; 0225710C f00092e1
	strh     r3, [r1, #0x36]          ; 02257110 b633c1e1
	strh     r0, [r1, #0x38]          ; 02257114 b803c1e1
	bl       SkillGetTargets          ; 02257118 989effeb
	mov      r1, r0                   ; 0225711C 0010a0e1
	ldr      r0, [pc, #0x398]         ; 02257120 98039fe5
	mov      r2, #3                   ; 02257124 0320a0e3
	bl       AiChooseHealTarget       ; 02257128 5fe6ffeb
	add      sp, sp, #0x18            ; 0225712C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257130 f88fbde8
.loc_02257134:
	add      r0, r7, #1               ; 02257134 010087e2
	lsl      r0, r0, #0x10            ; 02257138 0008a0e1
	asr      r7, r0, #0x10            ; 0225713C 4078a0e1
	cmp      r7, #6                   ; 02257140 060057e3
	blt      .loc_022570D4            ; 02257144 e2ffffba
.loc_02257148:
	mvn      r0, #0                   ; 02257148 0000e0e3
	strh     r0, [sp, #0x14]          ; 0225714C b401cde1
	ldrsh    r0, [sp, #0x14]          ; 02257150 f401dde1
	mov      r7, #0                   ; 02257154 0070a0e3
	ldr      r1, [pc, #0x354]         ; 02257158 54139fe5
	strh     r0, [sp, #0x12]          ; 0225715C b201cde1
	strh     r0, [sp, #0x10]          ; 02257160 b001cde1
	strh     r0, [sp, #0xe]           ; 02257164 be00cde1
	ldr      r0, [sp]                 ; 02257168 00009de5
	mov      r8, r7                   ; 0225716C 0780a0e1
	add      r6, r1, r0               ; 02257170 006081e0
	mov      r0, r7                   ; 02257174 0700a0e1
	add      r0, r0, #1               ; 02257178 010080e2
	lsl      r0, r0, #0x10            ; 0225717C 0008a0e1
	strh     r7, [sp, #0xc]           ; 02257180 bc70cde1
	strh     r7, [sp, #0xa]           ; 02257184 ba70cde1
	strh     r7, [sp, #8]             ; 02257188 b870cde1
	strh     r7, [sp, #6]             ; 0225718C b670cde1
	asr      r5, r0, #0x10            ; 02257190 4058a0e1
	add      fp, sp, #4               ; 02257194 04b08de2
.loc_02257198:
	add      r0, r6, r8, lsl #1       ; 02257198 880086e0
	ldrsh    r1, [r0, #0x40]          ; 0225719C f014d0e1
	mov      sb, #0                   ; 022571A0 0090a0e3
	cmp      r1, #0                   ; 022571A4 000051e3
	blt      .loc_022571F4            ; 022571A8 110000ba
	mov      r0, sl                   ; 022571AC 0a00a0e1
	bl       SkillGetMpCost           ; 022571B0 b99effeb
	ldrsh    r1, [r6, #0x3c]          ; 022571B4 fc13d6e1
	cmp      r0, r1                   ; 022571B8 010050e1
	bgt      .loc_022571F4            ; 022571BC 0c0000ca
	add      r0, r6, r8, lsl #1       ; 022571C0 880086e0
	ldrsh    r0, [r0, #0x40]          ; 022571C4 f004d0e1
	bl       Sub_0223ED44             ; 022571C8 dd9effeb
	cmp      r0, #0                   ; 022571CC 000050e3
	bne      .loc_022571F4            ; 022571D0 0700001a
	add      r0, r6, r8, lsl #1       ; 022571D4 880086e0
	ldrsh    r1, [r0, #0x40]          ; 022571D8 f014d0e1
	mov      r0, fp                   ; 022571DC 0b00a0e1
	mov      r2, #1                   ; 022571E0 0120a0e3
	mov      r3, sb                   ; 022571E4 0930a0e1
	bl       AiChooseTarget           ; 022571E8 ebf2ffeb
	cmp      r0, #1                   ; 022571EC 010050e3
	moveq    sb, r5                   ; 022571F0 0590a001
.loc_022571F4:
	cmp      sb, #0                   ; 022571F4 000059e3
	beq      .loc_02257218            ; 022571F8 0600000a
	add      r0, r6, r8, lsl #1       ; 022571FC 880086e0
	ldrsh    r2, [r0, #0x40]          ; 02257200 f024d0e1
	add      r0, r7, #1               ; 02257204 010087e2
	lsl      r1, r7, #1               ; 02257208 8710a0e1
	strh     r2, [r4, r1]             ; 0225720C b12084e1
	lsl      r0, r0, #0x10            ; 02257210 0008a0e1
	asr      r7, r0, #0x10            ; 02257214 4078a0e1
.loc_02257218:
	add      r0, r8, #1               ; 02257218 010088e2
	lsl      r0, r0, #0x10            ; 0225721C 0008a0e1
	asr      r8, r0, #0x10            ; 02257220 4088a0e1
	cmp      r8, #4                   ; 02257224 040058e3
	blt      .loc_02257198            ; 02257228 daffffba
	cmp      r7, #0                   ; 0225722C 000057e3
	ldr      fp, [pc, #0x284]         ; 02257230 84b29fe5
	mov      r4, #1                   ; 02257234 0140a0e3
	add      r5, sp, #0xe             ; 02257238 0e508de2
	beq      .loc_02257498            ; 0225723C 9500000a
	ldr      r1, [pc, #0x268]         ; 02257240 68129fe5
	ldr      r0, [sp]                 ; 02257244 00009de5
	ldrsh    r0, [r1, r0]             ; 02257248 f00091e1
	cmp      r0, #0x64                ; 0225724C 640050e3
	bge      .loc_022572C4            ; 02257250 1b0000aa
	cmp      r7, #0                   ; 02257254 000057e3
	rsb      r6, r4, #0x3e8           ; 02257258 fa6f64e2
	mov      sb, #0                   ; 0225725C 0090a0e3
	addle    sp, sp, #0x18            ; 02257260 18d08dd2
	strh     r4, [fp, #0x36]          ; 02257264 b643cbe1
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257268 f88fbdd8
.loc_0225726C:
	lsl      r0, sb, #1               ; 0225726C 8900a0e1
	ldrsh    r8, [r5, r0]             ; 02257270 f08095e1
	mov      r0, sl                   ; 02257274 0a00a0e1
	mov      r1, r8                   ; 02257278 0810a0e1
	bl       SkillGetMpCost           ; 0225727C 869effeb
	cmp      r0, r6                   ; 02257280 060050e1
	bge      .loc_022572A8            ; 02257284 070000aa
	mov      r6, r0                   ; 02257288 0060a0e1
	mov      r0, r8                   ; 0225728C 0800a0e1
	strh     r8, [fp, #0x38]          ; 02257290 b883cbe1
	bl       SkillGetTargets          ; 02257294 399effeb
	mov      r1, r0                   ; 02257298 0010a0e1
	ldr      r0, [pc, #0x21c]         ; 0225729C 1c029fe5
	mov      r2, r4                   ; 022572A0 0420a0e1
	bl       AiChooseHealTarget       ; 022572A4 00e6ffeb
.loc_022572A8:
	add      r0, sb, #1               ; 022572A8 010089e2
	lsl      r0, r0, #0x10            ; 022572AC 0008a0e1
	cmp      r7, r0, asr #16          ; 022572B0 400857e1
	asr      sb, r0, #0x10            ; 022572B4 4098a0e1
	bgt      .loc_0225726C            ; 022572B8 ebffffca
	add      sp, sp, #0x18            ; 022572BC 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022572C0 f88fbde8
.loc_022572C4:
	mov      r8, #0                   ; 022572C4 0080a0e3
	mov      r0, r4                   ; 022572C8 0400a0e1
	mov      r1, r8                   ; 022572CC 0810a0e1
	bl       BattleGetTargets         ; 022572D0 47e4ffeb
	mov      r1, #0x1f                ; 022572D4 1f10a0e3
	bl       MaskCountCommon          ; 022572D8 b8e6ffeb
	cmp      r0, #3                   ; 022572DC 030050e3
	bge      .loc_02257414            ; 022572E0 4b0000aa
	ldr      r2, [pc, #0x1d0]         ; 022572E4 d0219fe5
	ldr      r3, [r6, #0x38]          ; 022572E8 383096e5
	strh     r4, [r2, #0x36]          ; 022572EC b643c2e1
	add      r4, r3, r3, lsr #31      ; 022572F0 a34f83e0
	ldr      r0, [pc, #0x1b8]         ; 022572F4 b8019fe5
	mov      r1, r8                   ; 022572F8 0810a0e1
	mov      r3, #0x114               ; 022572FC 453fa0e3
.loc_02257300:
	smlabb   r2, r1, r3, r0           ; 02257300 810302e1
	ldr      r2, [r2, #0x6b0]         ; 02257304 b02692e5
	add      r1, r1, #1               ; 02257308 011081e2
	cmp      r2, r4, asr #1           ; 0225730C c40052e1
	addgt    r2, r8, #1               ; 02257310 012088c2
	lsl      r1, r1, #0x10            ; 02257314 0118a0e1
	lslgt    r2, r2, #0x10            ; 02257318 0228a0c1
	asr      r1, r1, #0x10            ; 0225731C 4118a0e1
	asrgt    r8, r2, #0x10            ; 02257320 4288a0c1
	cmp      r1, #5                   ; 02257324 050051e3
	blt      .loc_02257300            ; 02257328 f4ffffba
	cmp      r8, #0                   ; 0225732C 000058e3
	ldr      fp, [pc, #0x188]         ; 02257330 88b19fe5
	ldr      r4, [pc, #0x180]         ; 02257334 80419fe5
	bne      .loc_022573A8            ; 02257338 1a00001a
	ldr      sb, [pc, #0x180]         ; 0225733C 80919fe5
	cmp      r7, #0                   ; 02257340 000057e3
	mov      r8, #0                   ; 02257344 0080a0e3
	addle    sp, sp, #0x18            ; 02257348 18d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225734C f88fbdd8
.loc_02257350:
	lsl      r0, r8, #1               ; 02257350 8800a0e1
	ldrsh    r6, [r5, r0]             ; 02257354 f06095e1
	mov      r0, sl                   ; 02257358 0a00a0e1
	mov      r1, r6                   ; 0225735C 0610a0e1
	bl       SkillGetMpCost           ; 02257360 4d9effeb
	cmp      r0, sb                   ; 02257364 090050e1
	bge      .loc_0225738C            ; 02257368 070000aa
	mov      sb, r0                   ; 0225736C 0090a0e1
	mov      r0, r6                   ; 02257370 0600a0e1
	strh     r6, [r4, #0x38]          ; 02257374 b863c4e1
	bl       SkillGetTargets          ; 02257378 009effeb
	mov      r1, r0                   ; 0225737C 0010a0e1
	mov      r0, fp                   ; 02257380 0b00a0e1
	mov      r2, #1                   ; 02257384 0120a0e3
	bl       AiChooseHealTarget       ; 02257388 c7e5ffeb
.loc_0225738C:
	add      r0, r8, #1               ; 0225738C 010088e2
	lsl      r0, r0, #0x10            ; 02257390 0008a0e1
	cmp      r7, r0, asr #16          ; 02257394 400857e1
	asr      r8, r0, #0x10            ; 02257398 4088a0e1
	bgt      .loc_02257350            ; 0225739C ebffffca
	add      sp, sp, #0x18            ; 022573A0 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022573A4 f88fbde8
.loc_022573A8:
	mov      r6, #0                   ; 022573A8 0060a0e3
	cmp      r7, #0                   ; 022573AC 000057e3
	mov      r8, r6                   ; 022573B0 0680a0e1
	addle    sp, sp, #0x18            ; 022573B4 18d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022573B8 f88fbdd8
.loc_022573BC:
	lsl      r0, r8, #1               ; 022573BC 8800a0e1
	ldrsh    sb, [r5, r0]             ; 022573C0 f09095e1
	mov      r1, #0                   ; 022573C4 0010a0e3
	mov      r0, sb                   ; 022573C8 0900a0e1
	bl       SkillGetEffectValue      ; 022573CC 279effeb
	cmp      r0, r6                   ; 022573D0 060050e1
	ble      .loc_022573F8            ; 022573D4 070000da
	mov      r6, r0                   ; 022573D8 0060a0e1
	mov      r0, sb                   ; 022573DC 0900a0e1
	strh     sb, [r4, #0x38]          ; 022573E0 b893c4e1
	bl       SkillGetTargets          ; 022573E4 e59dffeb
	mov      r1, r0                   ; 022573E8 0010a0e1
	mov      r0, fp                   ; 022573EC 0b00a0e1
	mov      r2, #1                   ; 022573F0 0120a0e3
	bl       AiChooseHealTarget       ; 022573F4 ace5ffeb
.loc_022573F8:
	add      r0, r8, #1               ; 022573F8 010088e2
	lsl      r0, r0, #0x10            ; 022573FC 0008a0e1
	cmp      r7, r0, asr #16          ; 02257400 400857e1
	asr      r8, r0, #0x10            ; 02257404 4088a0e1
	bgt      .loc_022573BC            ; 02257408 ebffffca
	add      sp, sp, #0x18            ; 0225740C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257410 f88fbde8
.loc_02257414:
	ldr      r6, [pc, #0xa0]          ; 02257414 a0609fe5
	cmp      r7, #0                   ; 02257418 000057e3
	mov      sl, r8                   ; 0225741C 08a0a0e1
	addle    sp, sp, #0x18            ; 02257420 18d08dd2
	strh     r4, [r6, #0x36]          ; 02257424 b643c6e1
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257428 f88fbdd8
	mov      fp, #0x1f                ; 0225742C 1fb0a0e3
	add      sb, sp, #6               ; 02257430 06908de2
.loc_02257434:
	lsl      r0, sl, #1               ; 02257434 8a00a0e1
	ldrsh    r0, [r5, r0]             ; 02257438 f00095e1
	bl       SkillGetTargets          ; 0225743C cf9dffeb
	mov      r1, fp                   ; 02257440 0b10a0e1
	bl       MaskCountCommon          ; 02257444 5de6ffeb
	lsl      r2, sl, #1               ; 02257448 8a20a0e1
	strh     r0, [sb, r2]             ; 0225744C b20089e1
	ldrsh    r1, [sb, r2]             ; 02257450 f21099e1
	cmp      r8, r1                   ; 02257454 010058e1
	bge      .loc_0225747C            ; 02257458 070000aa
	ldrsh    r0, [r5, r2]             ; 0225745C f20095e1
	mov      r8, r1                   ; 02257460 0180a0e1
	strh     r0, [r6, #0x38]          ; 02257464 b803c6e1
	bl       SkillGetTargets          ; 02257468 c49dffeb
	mov      r1, r0                   ; 0225746C 0010a0e1
	ldr      r0, [pc, #0x48]          ; 02257470 48009fe5
	mov      r2, r4                   ; 02257474 0420a0e1
	bl       AiChooseHealTarget       ; 02257478 8be5ffeb
.loc_0225747C:
	add      r0, sl, #1               ; 0225747C 01008ae2
	lsl      r0, r0, #0x10            ; 02257480 0008a0e1
	cmp      r7, r0, asr #16          ; 02257484 400857e1
	asr      sl, r0, #0x10            ; 02257488 40a8a0e1
	bgt      .loc_02257434            ; 0225748C e8ffffca
	add      sp, sp, #0x18            ; 02257490 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02257494 f88fbde8
.loc_02257498:
	mov      r0, #0x100               ; 02257498 010ca0e3
	strh     r0, [fp, #0x36]          ; 0225749C b603cbe1
	rsb      r0, r0, #0xff            ; 022574A0 ff0060e2
	strh     r0, [fp, #0x38]          ; 022574A4 b803cbe1
	add      sp, sp, #0x18            ; 022574A8 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022574AC f88fbde8
	.word    0x0225FBAE          ; 022574B0
	.word    0x0225FB7C          ; 022574B4
	.word    0x55555556          ; 022574B8
	.word    0x0225FAFC          ; 022574BC
	.word    0x0225FB38          ; 022574C0
	.word    0x000003E7          ; 022574C4


BattleStepsAlloc::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022574C8, 0x94 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022574C8 10402de9
	ldr      r0, [pc, #0x78]          ; 022574CC 78009fe5
	ldr      r0, [r0, #8]             ; 022574D0 080090e5
	cmp      r0, #0                   ; 022574D4 000050e3
	bne      .loc_02257504            ; 022574D8 0900001a
	ldr      r0, [pc, #0x6c]          ; 022574DC 6c009fe5
	mov      r1, #0x400               ; 022574E0 011ba0e3
	ldr      r0, [r0]                 ; 022574E4 000090e5
	mov      r2, #4                   ; 022574E8 0420a0e3
	bl       HeapAlloc                ; 022574EC 7644f7eb
	movs     r4, r0                   ; 022574F0 0040b0e1
	beq      .loc_022574FC            ; 022574F4 0000000a
	bl       AllocCountInc            ; 022574F8 068bf8eb
.loc_022574FC:
	ldr      r0, [pc, #0x48]          ; 022574FC 48009fe5
	str      r4, [r0, #8]             ; 02257500 084080e5
.loc_02257504:
	ldr      r0, [pc, #0x40]          ; 02257504 40009fe5
	mov      lr, #0                   ; 02257508 00e0a0e3
	strb     lr, [r0]                 ; 0225750C 00e0c0e5
	strb     lr, [r0, #2]             ; 02257510 02e0c0e5
	strh     lr, [r0, #6]             ; 02257514 b6e0c0e1
	ldr      r3, [pc, #0x34]          ; 02257518 34309fe5
	ldr      r1, [pc, #0x34]          ; 0225751C 34109fe5
	strb     lr, [r0, #1]             ; 02257520 01e0c0e5
	mov      ip, #1                   ; 02257524 01c0a0e3
	mov      r2, lr                   ; 02257528 0e20a0e1
.loc_0225752C:
	add      r0, lr, #1               ; 0225752C 01008ee2
	lsl      r0, r0, #0x10            ; 02257530 0008a0e1
	str      ip, [r3, lr, lsl #2]     ; 02257534 0ec183e7
	str      r2, [r1, lr, lsl #2]     ; 02257538 0e2181e7
	asr      lr, r0, #0x10            ; 0225753C 40e8a0e1
	cmp      lr, #5                   ; 02257540 05005ee3
	blt      .loc_0225752C            ; 02257544 f8ffffba
	pop      {r4, pc}                 ; 02257548 1080bde8
	.word    0x0226086C          ; 0225754C
	.word    0x02173614          ; 02257550
	.word    0x02260890          ; 02257554
	.word    0x022608A4          ; 02257558


BattleStepsFree::
; Leaf function (calls nothing)
; arm at 0x0225755C, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225755C 10402de9
	ldr      r0, [pc, #0x30]          ; 02257560 30009fe5
	ldr      r4, [r0, #8]             ; 02257564 084090e5
	cmp      r4, #0                   ; 02257568 000054e3
	popeq    {r4, pc}                 ; 0225756C 1080bd08
	beq      .loc_02257578            ; 02257570 0000000a
	bl       AllocCountDec            ; 02257574 ed8af8eb
.loc_02257578:
	ldr      r0, [pc, #0x1c]          ; 02257578 1c009fe5
	mov      r1, r4                   ; 0225757C 0410a0e1
	ldr      r0, [r0]                 ; 02257580 000090e5
	bl       HeapFree                 ; 02257584 5c44f7eb
	ldr      r0, [pc, #8]             ; 02257588 08009fe5
	mov      r1, #0                   ; 0225758C 0010a0e3
	str      r1, [r0, #8]             ; 02257590 081080e5
	pop      {r4, pc}                 ; 02257594 1080bde8
	.word    0x0226086C          ; 02257598
	.word    0x02173614          ; 0225759C


BattleStepsClear::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022575A0, 0x58 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022575A0 08402de9
	ldr      r0, [pc, #0x40]          ; 022575A4 40009fe5
	mov      lr, #0                   ; 022575A8 00e0a0e3
	strb     lr, [r0]                 ; 022575AC 00e0c0e5
	strb     lr, [r0, #2]             ; 022575B0 02e0c0e5
	ldr      r1, [r0, #8]             ; 022575B4 081090e5
	ldr      r3, [pc, #0x30]          ; 022575B8 30309fe5
	str      r1, [r0, #0xc]           ; 022575BC 0c1080e5
	ldr      r1, [pc, #0x2c]          ; 022575C0 2c109fe5
	mov      ip, #1                   ; 022575C4 01c0a0e3
	mov      r2, lr                   ; 022575C8 0e20a0e1
.loc_022575CC:
	add      r0, lr, #1               ; 022575CC 01008ee2
	lsl      r0, r0, #0x10            ; 022575D0 0008a0e1
	str      ip, [r3, lr, lsl #2]     ; 022575D4 0ec183e7
	str      r2, [r1, lr, lsl #2]     ; 022575D8 0e2181e7
	asr      lr, r0, #0x10            ; 022575DC 40e8a0e1
	cmp      lr, #5                   ; 022575E0 05005ee3
	blt      .loc_022575CC            ; 022575E4 f8ffffba
	pop      {r3, pc}                 ; 022575E8 0880bde8
	.word    0x0226086C          ; 022575EC
	.word    0x02260890          ; 022575F0
	.word    0x022608A4          ; 022575F4


BattleStepAdd::
; battle_step_add(step, side, ...): adds a step to the list that the battle
; plays.  Steps: docs/battle.md.
; arm at 0x022575F8, 0x90 bytes
; called from 8 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 022575F8 0f002de9
	ldr      r2, [pc, #0x80]          ; 022575FC 80209fe5
	add      r1, sp, #4               ; 02257600 04108de2
	ldr      r3, [r2, #0xc]           ; 02257604 0c3092e5
	bic      r1, r1, #3               ; 02257608 0310c1e3
	strh     r0, [r3]                 ; 0225760C b000c3e1
	ldrsh    r3, [r1, #4]             ; 02257610 f430d1e1
	ldr      r0, [r2, #0xc]           ; 02257614 0c0092e5
	strh     r3, [r0, #2]             ; 02257618 b230c0e1
	ldrsh    r3, [r1, #8]             ; 0225761C f830d1e1
	ldr      r0, [r2, #0xc]           ; 02257620 0c0092e5
	strh     r3, [r0, #4]             ; 02257624 b430c0e1
	ldrsh    r3, [r1, #0xc]           ; 02257628 fc30d1e1
	ldr      r0, [r2, #0xc]           ; 0225762C 0c0092e5
	strh     r3, [r0, #6]             ; 02257630 b630c0e1
	ldrsh    r3, [r1, #0x10]          ; 02257634 f031d1e1
	ldr      r0, [r2, #0xc]           ; 02257638 0c0092e5
	strh     r3, [r0, #8]             ; 0225763C b830c0e1
	ldrsh    r3, [r1, #0x14]          ; 02257640 f431d1e1
	ldr      r0, [r2, #0xc]           ; 02257644 0c0092e5
	strh     r3, [r0, #0xa]           ; 02257648 ba30c0e1
	ldrsh    r3, [r1, #0x18]          ; 0225764C f831d1e1
	ldr      r0, [r2, #0xc]           ; 02257650 0c0092e5
	strh     r3, [r0, #0xc]           ; 02257654 bc30c0e1
	ldrsh    r1, [r1, #0x1c]          ; 02257658 fc11d1e1
	ldr      r0, [r2, #0xc]           ; 0225765C 0c0092e5
	strh     r1, [r0, #0xe]           ; 02257660 be10c0e1
	ldr      r0, [r2, #0xc]           ; 02257664 0c0092e5
	add      r0, r0, #0x10            ; 02257668 100080e2
	str      r0, [r2, #0xc]           ; 0225766C 0c0082e5
	ldrsh    r0, [r2, #4]             ; 02257670 f400d2e1
	add      r0, r0, #1               ; 02257674 010080e2
	strh     r0, [r2, #4]             ; 02257678 b400c2e1
	add      sp, sp, #0x10            ; 0225767C 10d08de2
	bx       lr                       ; 02257680 1eff2fe1
	.word    0x0226086C          ; 02257684


BattleSub_02257688::
; General logic (not yet identified)
; arm at 0x02257688, 0x70 bytes
; calls: BattleSub_0225B4C4, BattleSub_0225B60C, BattleSub_0225B6A0, BattleStepAdd
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02257688 10402de9
	ldr      r2, [pc, #0x60]          ; 0225768C 60209fe5
	mov      r4, r0                   ; 02257690 0040a0e1
	ldr      r0, [r2, #8]             ; 02257694 080092e5
	mov      r1, #0                   ; 02257698 0010a0e3
	str      r0, [r2, #0xc]           ; 0225769C 0c0082e5
	mov      r2, #0x400               ; 022576A0 012ba0e3
	bl       MiCpuFill8               ; 022576A4 37c2f6eb
	ldrsb    r0, [r4, #8]             ; 022576A8 d800d4e1
	cmp      r0, #0                   ; 022576AC 000050e3
	bne      .loc_022576C0            ; 022576B0 0200001a
	mov      r0, r4                   ; 022576B4 0400a0e1
	bl       BattleSub_0225B4C4       ; 022576B8 810f00eb
	b        .loc_022576E4            ; 022576BC 080000ea
.loc_022576C0:
	cmp      r0, #1                   ; 022576C0 010050e3
	bne      .loc_022576D4            ; 022576C4 0200001a
	mov      r0, r4                   ; 022576C8 0400a0e1
	bl       BattleSub_0225B60C       ; 022576CC ce0f00eb
	b        .loc_022576E4            ; 022576D0 030000ea
.loc_022576D4:
	cmp      r0, #2                   ; 022576D4 020050e3
	bne      .loc_022576E4            ; 022576D8 0100001a
	mov      r0, r4                   ; 022576DC 0400a0e1
	bl       BattleSub_0225B6A0       ; 022576E0 ee0f00eb
.loc_022576E4:
	mov      r0, #0x25                ; 022576E4 2500a0e3
	mov      r1, #0                   ; 022576E8 0010a0e3
	bl       BattleStepAdd            ; 022576EC c1ffffeb
	pop      {r4, pc}                 ; 022576F0 1080bde8
	.word    0x0226086C          ; 022576F4


BattleSub_022576F8::
; General logic (not yet identified)
; arm at 0x022576F8, 0x40 bytes
; calls: BattleSub_0225B15C, BattleStepAdd
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022576F8 38402de9
	ldr      r3, [pc, #0x30]          ; 022576FC 30309fe5
	mov      r5, r0                   ; 02257700 0050a0e1
	ldr      r0, [r3, #8]             ; 02257704 080093e5
	mov      r4, #0                   ; 02257708 0040a0e3
	mov      r1, r4                   ; 0225770C 0410a0e1
	mov      r2, #0x400               ; 02257710 012ba0e3
	str      r0, [r3, #0xc]           ; 02257714 0c0083e5
	bl       MiCpuFill8               ; 02257718 1ac2f6eb
	mov      r0, r5                   ; 0225771C 0500a0e1
	bl       BattleSub_0225B15C       ; 02257720 8d0e00eb
	mov      r1, r4                   ; 02257724 0410a0e1
	mov      r0, #0x25                ; 02257728 2500a0e3
	bl       BattleStepAdd            ; 0225772C b1ffffeb
	pop      {r3, r4, r5, pc}         ; 02257730 3880bde8
	.word    0x0226086C          ; 02257734

