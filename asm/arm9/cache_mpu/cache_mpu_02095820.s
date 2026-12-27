; cache_mpu/cache_mpu_02095820.s  0x02095820-0x02098E2C  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


Sub_02095820::
; Uses multiply instructions
; Contains a loop
; arm at 0x02095820, 0x1EEC bytes
; calls: BgSetScroll, Sub_020943A8, CacheMpu_02079258, UiObjSetFlag2, Sub_020CA930, Sub_02097838, SoundEffectStop, SoundEffectPlay ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02095820 f84f2de9
	sub      sp, sp, #0xa0            ; 02095824 a0d04de2
	ldr      r1, [pc, #0xf94]         ; 02095828 941f9fe5
	mov      r6, #0                   ; 0209582C 0060a0e3
	ldr      r0, [r1, #4]             ; 02095830 040091e5
	mov      r7, r6                   ; 02095834 0670a0e1
	ldr      r0, [r0, #0x1c]          ; 02095838 1c0090e5
	mov      sb, r6                   ; 0209583C 0690a0e1
	add      r0, r0, #0x700           ; 02095840 070c80e2
	strh     r6, [r0, #0xc6]          ; 02095844 b66cc0e1
	ldr      r0, [r1, #4]             ; 02095848 040091e5
	mov      r8, r6                   ; 0209584C 0680a0e1
	ldr      r2, [r0, #0x1c]          ; 02095850 1c2090e5
	ldrsh    r1, [r2, #0xba]          ; 02095854 fa1bd2e1
	add      r3, r2, #0x700           ; 02095858 073c82e2
	str      r1, [sp, #0xc]           ; 0209585C 0c108de5
	cmp      r1, #6                   ; 02095860 060051e3
	ldrgt    r1, [sp, #0xc]           ; 02095864 0c109dc5
	subgt    r1, r1, #6               ; 02095868 061041c2
	lslgt    r1, r1, #0x10            ; 0209586C 0118a0c1
	asrgt    r7, r1, #0x10            ; 02095870 4178a0c1
	ldr      r1, [sp, #0xc]           ; 02095874 0c109de5
	str      r1, [sp, #8]             ; 02095878 08108de5
	ldr      r1, [sp, #0xc]           ; 0209587C 0c109de5
	cmp      r1, #6                   ; 02095880 060051e3
	movgt    r1, #6                   ; 02095884 0610a0c3
	strgt    r1, [sp, #8]             ; 02095888 08108dc5
	ldrsh    r1, [r3, #0xba]          ; 0209588C fa1bd3e1
	cmp      r1, #0x12c               ; 02095890 4b0f51e3
	bgt      .loc_020958E4            ; 02095894 120000ca
	movge    fp, #0                   ; 02095898 00b0a0a3
	bge      .loc_02095C5C            ; 0209589C ee0000aa
	cmp      r1, #0x66                ; 020958A0 660051e3
	ldr      r5, [pc, #0xf18]         ; 020958A4 185f9fe5
	mov      r4, #0                   ; 020958A8 0040a0e3
	bgt      .loc_020958D4            ; 020958AC 080000ca
	cmp      r1, #0x64                ; 020958B0 640051e3
	blt      .loc_02096608            ; 020958B4 530300ba
	beq      .loc_02095910            ; 020958B8 1400000a
	cmp      r1, #0x65                ; 020958BC 650051e3
	mov      r8, r5                   ; 020958C0 0580a0e1
	beq      .loc_02095968            ; 020958C4 2700000a
	cmp      r1, #0x66                ; 020958C8 660051e3
	beq      .loc_02095980            ; 020958CC 2b00000a
	b        .loc_02096608            ; 020958D0 4c0300ea
.loc_020958D4:
	cmp      r1, #0xc8                ; 020958D4 c80051e3
	mov      r4, #1                   ; 020958D8 0140a0e3
	beq      .loc_02095C1C            ; 020958DC ce00000a
	b        .loc_02096608            ; 020958E0 480300ea
.loc_020958E4:
	cmp      r1, #0x190               ; 020958E4 190e51e3
	mov      r5, #1                   ; 020958E8 0150a0e3
	ldr      r4, [pc, #0xed0]         ; 020958EC d04e9fe5
	mov      r8, #0                   ; 020958F0 0080a0e3
	bgt      .loc_02095904            ; 020958F4 020000ca
	cmp      r1, #0x190               ; 020958F8 190e51e3
	beq      .loc_02096594            ; 020958FC 2403000a
	b        .loc_02096608            ; 02095900 400300ea
.loc_02095904:
	cmp      r1, #0x1f4               ; 02095904 7d0f51e3
	beq      .loc_02096604            ; 02095908 3d03000a
	b        .loc_02096608            ; 0209590C 3d0300ea
.loc_02095910:
	ldr      r0, [r2, #0xa8]          ; 02095910 a80092e5
	ldr      r1, [r2, #0xac]          ; 02095914 ac1092e5
	mov      r3, r4                   ; 02095918 0430a0e1
	mov      r2, #0x100               ; 0209591C 012ca0e3
	bl       BgSetScroll              ; 02095920 8aa8ffeb
	mov      r0, r4                   ; 02095924 0400a0e1
	bl       Sub_020943A8             ; 02095928 9efaffeb
	ldr      r0, [r5, #4]             ; 0209592C 040095e5
	sub      r1, r4, #3               ; 02095930 031044e2
	ldr      r0, [r0, #0x1c]          ; 02095934 1c0090e5
	add      r0, r0, #0x700           ; 02095938 070c80e2
	strh     r4, [r0, #0xbc]          ; 0209593C bc4bc0e1
	ldr      r0, [r5, #4]             ; 02095940 040095e5
	ldr      r0, [r0, #0x1c]          ; 02095944 1c0090e5
	add      r0, r0, #0x700           ; 02095948 070c80e2
	ldrsh    r2, [r0, #0xba]          ; 0209594C fa2bd0e1
	add      r2, r2, #1               ; 02095950 012082e2
	strh     r2, [r0, #0xba]          ; 02095954 ba2bc0e1
	ldr      r0, [r5, #4]             ; 02095958 040095e5
	ldr      r0, [r0, #0x1c]          ; 0209595C 1c0090e5
	add      r0, r0, #0x700           ; 02095960 070c80e2
	b        .loc_02096568            ; 02095964 ff0200ea
.loc_02095968:
	add      r0, r6, #1               ; 02095968 010086e2
	lsl      r0, r0, #0x10            ; 0209596C 0008a0e1
	add      r1, r1, #1               ; 02095970 011081e2
	strh     r1, [r3, #0xba]          ; 02095974 ba1bc3e1
	asr      r6, r0, #0x10            ; 02095978 4068a0e1
	b        .loc_02096608            ; 0209597C 210300ea
.loc_02095980:
	strh     r4, [sp, #0x10]          ; 02095980 b041cde1
	ldr      r1, [r0, #0x1c]          ; 02095984 1c1090e5
	; func pointer
	ldr      r0, [pc, #0xe38]         ; 02095988 380e9fe5
	add      r2, r1, #0x700           ; 0209598C 072c81e2
	add      r1, sp, #0x10            ; 02095990 10108de2
	strh     r4, [r2, #0xc0]          ; 02095994 b04cc2e1
	bl       CacheMpu_02079258        ; 02095998 2e8effeb
	ldr      r0, [r8, #4]             ; 0209599C 040098e5
	ldr      r0, [r0, #0x1c]          ; 020959A0 1c0090e5
	add      r0, r0, #0x700           ; 020959A4 070c80e2
	ldrsh    r1, [r0, #0xbc]          ; 020959A8 fc1bd0e1
	cmp      r1, #0x32                ; 020959AC 320051e3
	blt      .loc_020959E4            ; 020959B0 0b0000ba
	mov      r1, #0x12c               ; 020959B4 4b1fa0e3
	strh     r1, [r0, #0xba]          ; 020959B8 ba1bc0e1
	ldr      r0, [r8, #4]             ; 020959BC 040098e5
	mov      r2, r4                   ; 020959C0 0420a0e1
	ldr      r1, [r0, #0x1c]          ; 020959C4 1c1090e5
	mov      r3, r4                   ; 020959C8 0430a0e1
	ldr      r0, [r1, #0xa8]          ; 020959CC a80091e5
	ldr      r1, [r1, #0xac]          ; 020959D0 ac1091e5
	bl       BgSetScroll              ; 020959D4 5da8ffeb
	add      r0, r6, #1               ; 020959D8 010086e2
	lsl      r0, r0, #0x10            ; 020959DC 0008a0e1
	asr      r6, r0, #0x10            ; 020959E0 4068a0e1
.loc_020959E4:
	ldr      r0, [sp, #8]             ; 020959E4 08009de5
	mov      sl, #1                   ; 020959E8 01a0a0e3
	cmp      r0, #0                   ; 020959EC 000050e3
	mov      r5, #0                   ; 020959F0 0050a0e3
	ble      .loc_02095B24            ; 020959F4 4a0000da
.loc_020959F8:
	ldr      r0, [r8, #4]             ; 020959F8 040098e5
	lsl      r1, r5, #1               ; 020959FC 8510a0e1
	ldr      r0, [r0, #0x1c]          ; 02095A00 1c0090e5
	add      r2, r1, #6               ; 02095A04 062081e2
	add      r1, r0, #0x700           ; 02095A08 071c80e2
	ldrsh    r1, [r1, #0xbc]          ; 02095A0C fc1bd1e1
	cmp      r1, r2                   ; 02095A10 020051e1
	add      r1, r0, r5, lsl #5       ; 02095A14 851280e0
	add      r1, r1, #0x600           ; 02095A18 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02095A1C dc1ed1e1
	blt      .loc_02095AC0            ; 02095A20 260000ba
	cmp      r1, #0xc                 ; 02095A24 0c0051e3
	bge      .loc_02095A78            ; 02095A28 120000aa
	add      sb, r5, #3               ; 02095A2C 039085e2
	add      r0, r0, sb, lsl #2       ; 02095A30 090180e0
	mov      r1, sl                   ; 02095A34 0a10a0e1
	bl       UiObjSetFlag2            ; 02095A38 c9d300eb
	ldr      r1, [r8, #4]             ; 02095A3C 041098e5
	add      r0, r5, #9               ; 02095A40 090085e2
	ldr      r2, [r1, #0x1c]          ; 02095A44 1c2091e5
	mov      r1, r4                   ; 02095A48 0410a0e1
	add      r0, r2, r0, lsl #2       ; 02095A4C 000182e0
	bl       UiObjSetFlag2            ; 02095A50 c3d300eb
	ldr      r0, [r8, #4]             ; 02095A54 040098e5
	ldr      r1, [r0, #0x1c]          ; 02095A58 1c1090e5
	add      r0, r1, sb, lsl #2       ; 02095A5C 090181e0
	add      r1, r1, r5, lsl #5       ; 02095A60 851281e0
	add      r1, r1, #0x600           ; 02095A64 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02095A68 dc1ed1e1
	sub      r1, r1, #1               ; 02095A6C 011041e2
.loc_02095A70:
	bl       Sub_020CA930             ; 02095A70 aed300eb
	b        .loc_02095B0C            ; 02095A74 240000ea
.loc_02095A78:
	add      sb, r5, #9               ; 02095A78 099085e2
	add      r0, r0, sb, lsl #2       ; 02095A7C 090180e0
	mov      r1, sl                   ; 02095A80 0a10a0e1
	bl       UiObjSetFlag2            ; 02095A84 b6d300eb
	ldr      r1, [r8, #4]             ; 02095A88 041098e5
	add      r0, r5, #3               ; 02095A8C 030085e2
	ldr      r2, [r1, #0x1c]          ; 02095A90 1c2091e5
	mov      r1, r4                   ; 02095A94 0410a0e1
	add      r0, r2, r0, lsl #2       ; 02095A98 000182e0
	bl       UiObjSetFlag2            ; 02095A9C b0d300eb
	ldr      r0, [r8, #4]             ; 02095AA0 040098e5
	ldr      r1, [r0, #0x1c]          ; 02095AA4 1c1090e5
	add      r0, r1, sb, lsl #2       ; 02095AA8 090181e0
	add      r1, r1, r5, lsl #5       ; 02095AAC 851281e0
	add      r1, r1, #0x600           ; 02095AB0 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02095AB4 dc1ed1e1
	sub      r1, r1, #0xd             ; 02095AB8 0d1041e2
	b        .loc_02095A70            ; 02095ABC ebffffea
.loc_02095AC0:
	cmp      r1, #0xc                 ; 02095AC0 0c0051e3
	bge      .loc_02095AE4            ; 02095AC4 060000aa
	add      r1, r5, #3               ; 02095AC8 031085e2
	add      r0, r0, r1, lsl #2       ; 02095ACC 010180e0
	mov      r1, r4                   ; 02095AD0 0410a0e1
	bl       UiObjSetFlag2            ; 02095AD4 a2d300eb
	ldr      r1, [r8, #4]             ; 02095AD8 041098e5
	add      r0, r5, #9               ; 02095ADC 090085e2
	b        .loc_02095AFC            ; 02095AE0 050000ea
.loc_02095AE4:
	add      r1, r5, #9               ; 02095AE4 091085e2
	add      r0, r0, r1, lsl #2       ; 02095AE8 010180e0
	mov      r1, r4                   ; 02095AEC 0410a0e1
	bl       UiObjSetFlag2            ; 02095AF0 9bd300eb
	ldr      r1, [r8, #4]             ; 02095AF4 041098e5
	add      r0, r5, #3               ; 02095AF8 030085e2
.loc_02095AFC:
	ldr      r2, [r1, #0x1c]          ; 02095AFC 1c2091e5
	mov      r1, sl                   ; 02095B00 0a10a0e1
	add      r0, r2, r0, lsl #2       ; 02095B04 000182e0
	bl       UiObjSetFlag2            ; 02095B08 95d300eb
.loc_02095B0C:
	add      r0, r5, #1               ; 02095B0C 010085e2
	lsl      r1, r0, #0x10            ; 02095B10 0018a0e1
	ldr      r0, [sp, #8]             ; 02095B14 08009de5
	asr      r5, r1, #0x10            ; 02095B18 4158a0e1
	cmp      r0, r1, asr #16          ; 02095B1C 410850e1
	bgt      .loc_020959F8            ; 02095B20 b4ffffca
.loc_02095B24:
	ldr      r4, [pc, #0xc98]         ; 02095B24 984c9fe5
	ldr      r0, [r4, #4]             ; 02095B28 040094e5
	ldr      r1, [r0, #0x1c]          ; 02095B2C 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02095B30 c80091e5
	tst      r0, #1                   ; 02095B34 010010e3
	beq      .loc_02095B58            ; 02095B38 0600000a
	add      r0, r1, #0x700           ; 02095B3C 070c81e2
	ldrsh    r0, [r0, #0xbc]          ; 02095B40 fc0bd0e1
	cmp      r0, #0x14                ; 02095B44 140050e3
	blt      .loc_02095B58            ; 02095B48 020000ba
	add      r0, r1, #0x6c            ; 02095B4C 6c0081e2
	mov      r1, #1                   ; 02095B50 0110a0e3
	bl       UiObjSetFlag2            ; 02095B54 82d300eb
.loc_02095B58:
	ldr      r0, [r4, #4]             ; 02095B58 040094e5
	ldr      r1, [r0, #0x1c]          ; 02095B5C 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02095B60 c80091e5
	tst      r0, #2                   ; 02095B64 020010e3
	beq      .loc_02095B88            ; 02095B68 0600000a
	add      r0, r1, #0x700           ; 02095B6C 070c81e2
	ldrsh    r0, [r0, #0xbc]          ; 02095B70 fc0bd0e1
	cmp      r0, #0x18                ; 02095B74 180050e3
	blt      .loc_02095B88            ; 02095B78 020000ba
	add      r0, r1, #0x70            ; 02095B7C 700081e2
	mov      r1, #1                   ; 02095B80 0110a0e3
	bl       UiObjSetFlag2            ; 02095B84 76d300eb
.loc_02095B88:
	ldr      r0, [r4, #4]             ; 02095B88 040094e5
	ldr      r1, [r0, #0x1c]          ; 02095B8C 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02095B90 c80091e5
	tst      r0, #4                   ; 02095B94 040010e3
	beq      .loc_02095BB8            ; 02095B98 0600000a
	add      r0, r1, #0x700           ; 02095B9C 070c81e2
	ldrsh    r0, [r0, #0xbc]          ; 02095BA0 fc0bd0e1
	cmp      r0, #0x18                ; 02095BA4 180050e3
	blt      .loc_02095BB8            ; 02095BA8 020000ba
	add      r0, r1, #0x74            ; 02095BAC 740081e2
	mov      r1, #1                   ; 02095BB0 0110a0e3
	bl       UiObjSetFlag2            ; 02095BB4 6ad300eb
.loc_02095BB8:
	ldr      r0, [r4, #4]             ; 02095BB8 040094e5
	ldr      r1, [r0, #0x1c]          ; 02095BBC 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02095BC0 c80091e5
	tst      r0, #8                   ; 02095BC4 080010e3
	beq      .loc_02095BE8            ; 02095BC8 0600000a
	add      r0, r1, #0x700           ; 02095BCC 070c81e2
	ldrsh    r0, [r0, #0xbc]          ; 02095BD0 fc0bd0e1
	cmp      r0, #0x14                ; 02095BD4 140050e3
	blt      .loc_02095BE8            ; 02095BD8 020000ba
	add      r0, r1, #0x78            ; 02095BDC 780081e2
	mov      r1, #1                   ; 02095BE0 0110a0e3
	bl       UiObjSetFlag2            ; 02095BE4 5ed300eb
.loc_02095BE8:
	ldr      r0, [r4, #4]             ; 02095BE8 040094e5
	ldr      r1, [r0, #0x1c]          ; 02095BEC 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02095BF0 c80091e5
	tst      r0, #0x10                ; 02095BF4 100010e3
	beq      .loc_02096608            ; 02095BF8 8202000a
	add      r0, r1, #0x700           ; 02095BFC 070c81e2
	ldrsh    r0, [r0, #0xbc]          ; 02095C00 fc0bd0e1
	cmp      r0, #0x18                ; 02095C04 180050e3
	blt      .loc_02096608            ; 02095C08 7e0200ba
	add      r0, r1, #0x7c            ; 02095C0C 7c0081e2
	mov      r1, #1                   ; 02095C10 0110a0e3
	bl       UiObjSetFlag2            ; 02095C14 52d300eb
	b        .loc_02096608            ; 02095C18 7a0200ea
.loc_02095C1C:
	mov      r0, r4                   ; 02095C1C 0400a0e1
	bl       Sub_020943A8             ; 02095C20 e0f9ffeb
	ldr      r0, [r5, #4]             ; 02095C24 040095e5
	mov      r2, #0x12c               ; 02095C28 4b2fa0e3
	ldr      r0, [r0, #0x1c]          ; 02095C2C 1c0090e5
	add      r1, r6, #1               ; 02095C30 011086e2
	add      r0, r0, #0x700           ; 02095C34 070c80e2
	strh     r2, [r0, #0xba]          ; 02095C38 ba2bc0e1
	ldr      r0, [r5, #4]             ; 02095C3C 040095e5
	lsl      r1, r1, #0x10            ; 02095C40 0118a0e1
	ldr      r0, [r0, #0x1c]          ; 02095C44 1c0090e5
	sub      r2, r4, #4               ; 02095C48 042044e2
	add      r0, r0, #0x700           ; 02095C4C 070c80e2
	strh     r2, [r0, #0xb8]          ; 02095C50 b82bc0e1
	asr      r6, r1, #0x10            ; 02095C54 4168a0e1
	b        .loc_02096608            ; 02095C58 6a0200ea
.loc_02095C5C:
	ldrsh    r0, [r3, #0xb6]          ; 02095C5C f60bd3e1
	cmp      r0, #0                   ; 02095C60 000050e3
	ldrsheq  r0, [r3, #0xce]          ; 02095C64 fe0cd301
	moveq    r4, #1                   ; 02095C68 0140a003
	cmpeq    r0, #0                   ; 02095C6C 00005003
	bne      .loc_02096520            ; 02095C70 2a02001a
	stm      sp, {r4, fp}             ; 02095C74 10088de8
	ldrsh    r0, [r2, #0xbe]          ; 02095C78 fe0bd2e1
	mov      sl, #0x10                ; 02095C7C 10a0a0e3
	mov      r5, #0x48                ; 02095C80 4850a0e3
	lsl      r0, r0, #3               ; 02095C84 8001a0e1
	add      r0, r0, #0x18            ; 02095C88 180080e2
	lsl      r1, r0, #0x10            ; 02095C8C 0018a0e1
	mov      r0, r5                   ; 02095C90 0500a0e1
	mov      r2, sl                   ; 02095C94 0a20a0e1
	mov      r3, sl                   ; 02095C98 0a30a0e1
	asr      r1, r1, #0x10            ; 02095C9C 4118a0e1
	bl       Sub_02097838             ; 02095CA0 e40600eb
	cmp      r0, #0                   ; 02095CA4 000050e3
	beq      .loc_02095D1C            ; 02095CA8 1b00000a
	ldr      r0, [pc, #0xb10]         ; 02095CAC 100b9fe5
	ldr      r1, [r0, #4]             ; 02095CB0 041090e5
	ldr      r2, [r1, #0x1c]          ; 02095CB4 1c2091e5
	ldrsh    r1, [r2, #0xc2]          ; 02095CB8 f21cd2e1
	cmp      r1, #0                   ; 02095CBC 000051e3
	beq      .loc_02095EA0            ; 02095CC0 7600000a
	sub      r1, r1, #1               ; 02095CC4 011041e2
	strh     r1, [r2, #0xc2]          ; 02095CC8 b21cc2e1
	ldr      r0, [r0, #4]             ; 02095CCC 040090e5
	add      r1, r8, #1               ; 02095CD0 011088e2
	ldr      r0, [r0, #0x1c]          ; 02095CD4 1c0090e5
	add      r2, r6, #1               ; 02095CD8 012086e2
	add      r0, r0, #0x700           ; 02095CDC 070c80e2
	ldrsh    r3, [r0, #0xc2]          ; 02095CE0 f23cd0e1
	lsl      r1, r1, #0x10            ; 02095CE4 0118a0e1
	lsl      r2, r2, #0x10            ; 02095CE8 0228a0e1
	add      r3, r3, #1               ; 02095CEC 013083e2
	strh     r3, [r0, #0xc2]          ; 02095CF0 b23cc0e1
	ldr      r0, [sp, #8]             ; 02095CF4 08009de5
	asr      r8, r1, #0x10            ; 02095CF8 4188a0e1
	cmp      r0, #0                   ; 02095CFC 000050e3
	asr      r6, r2, #0x10            ; 02095D00 4268a0e1
	beq      .loc_02095EA0            ; 02095D04 6500000a
.loc_02095D08:
	mov      r0, fp                   ; 02095D08 0b00a0e1
	bl       SoundEffectStop          ; 02095D0C 72d9ffeb
	mov      r0, fp                   ; 02095D10 0b00a0e1
	bl       SoundEffectPlay          ; 02095D14 2ed9ffeb
	b        .loc_02095EA0            ; 02095D18 600000ea
.loc_02095D1C:
	str      r4, [sp]                 ; 02095D1C 00408de5
	ldr      r4, [pc, #0xa9c]         ; 02095D20 9c4a9fe5
	str      fp, [sp, #4]             ; 02095D24 04b08de5
	ldr      r1, [r4, #4]             ; 02095D28 041094e5
	mov      r0, r5                   ; 02095D2C 0500a0e1
	ldr      r1, [r1, #0x1c]          ; 02095D30 1c1091e5
	mov      r2, sl                   ; 02095D34 0a20a0e1
	ldrsh    r1, [r1, #0xbe]          ; 02095D38 fe1bd1e1
	mov      r3, sl                   ; 02095D3C 0a30a0e1
	lsl      r1, r1, #3               ; 02095D40 8111a0e1
	add      r1, r1, #0x7c            ; 02095D44 7c1081e2
	lsl      r1, r1, #0x10            ; 02095D48 0118a0e1
	asr      r1, r1, #0x10            ; 02095D4C 4118a0e1
	bl       Sub_02097838             ; 02095D50 b80600eb
	cmp      r0, #0                   ; 02095D54 000050e3
	beq      .loc_02095DB8            ; 02095D58 1600000a
	ldr      r0, [r4, #4]             ; 02095D5C 040094e5
	ldr      r1, [r0, #0x1c]          ; 02095D60 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 02095D64 f20cd1e1
	cmp      r0, r7                   ; 02095D68 070050e1
	bge      .loc_02095EA0            ; 02095D6C 4b0000aa
	add      r0, r0, #1               ; 02095D70 010080e2
	strh     r0, [r1, #0xc2]          ; 02095D74 b20cc1e1
	ldr      r0, [r4, #4]             ; 02095D78 040094e5
	add      r1, r8, #1               ; 02095D7C 011088e2
	ldr      r0, [r0, #0x1c]          ; 02095D80 1c0090e5
	add      r2, r6, #1               ; 02095D84 012086e2
	add      r0, r0, #0x700           ; 02095D88 070c80e2
	ldrsh    r3, [r0, #0xc2]          ; 02095D8C f23cd0e1
	lsl      r1, r1, #0x10            ; 02095D90 0118a0e1
	lsl      r2, r2, #0x10            ; 02095D94 0228a0e1
	add      r3, r3, #1               ; 02095D98 013083e2
	strh     r3, [r0, #0xc2]          ; 02095D9C b23cc0e1
	ldr      r0, [sp, #8]             ; 02095DA0 08009de5
	asr      r8, r1, #0x10            ; 02095DA4 4188a0e1
	cmp      r0, #0                   ; 02095DA8 000050e3
	asr      r6, r2, #0x10            ; 02095DAC 4268a0e1
	beq      .loc_02095EA0            ; 02095DB0 3a00000a
	b        .loc_02095D08            ; 02095DB4 d3ffffea
.loc_02095DB8:
	bl       TouchGetFlag             ; 02095DB8 6895ffeb
	cmp      r0, #0                   ; 02095DBC 000050e3
	beq      .loc_02095EA0            ; 02095DC0 3600000a
	ldr      r0, [r4, #4]             ; 02095DC4 040094e5
	ldr      r0, [r0, #0x1c]          ; 02095DC8 1c0090e5
	ldrsh    sl, [r0, #0xc2]          ; 02095DCC f2acd0e1
	bl       TouchGetX                ; 02095DD0 7695ffeb
	lsl      r0, r0, #0x10            ; 02095DD4 0008a0e1
	asr      r5, r0, #0x10            ; 02095DD8 4058a0e1
	bl       TouchGetY                ; 02095DDC 7795ffeb
	lsl      r0, r0, #0x10            ; 02095DE0 0008a0e1
	cmp      r5, #0xe8                ; 02095DE4 e80055e3
	asr      r1, r0, #0x10            ; 02095DE8 4018a0e1
	blt      .loc_02095EA0            ; 02095DEC 2b0000ba
	ldr      r0, [r4, #4]             ; 02095DF0 040094e5
	ldr      r0, [r0, #0x1c]          ; 02095DF4 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 02095DF8 fe2bd0e1
	lsl      r2, r2, #3               ; 02095DFC 8221a0e1
	add      r3, r2, #9               ; 02095E00 093082e2
	cmp      r1, r3                   ; 02095E04 030051e1
	blt      .loc_02095EA0            ; 02095E08 240000ba
	add      r2, r2, #0x7e            ; 02095E0C 7e2082e2
	cmp      r1, r2                   ; 02095E10 020051e1
	bgt      .loc_02095EA0            ; 02095E14 210000ca
	sub      r1, r1, r3               ; 02095E18 031041e0
	mul      r5, r7, r1               ; 02095E1C 970105e0
	ldr      r3, [pc, #0x9a4]         ; 02095E20 a4399fe5
	lsr      r1, r5, #0x1f            ; 02095E24 a51fa0e1
	smull    r2, ip, r3, r5           ; 02095E28 9325cce0
	add      ip, r5, ip               ; 02095E2C 0cc085e0
	add      ip, r1, ip, asr #6       ; 02095E30 4cc381e0
	strh     ip, [r0, #0xc2]          ; 02095E34 b2ccc0e1
	ldr      r0, [r4, #4]             ; 02095E38 040094e5
	ldr      r1, [r0, #0x1c]          ; 02095E3C 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 02095E40 f20cd1e1
	cmp      r0, #0                   ; 02095E44 000050e3
	ldr      r0, [pc, #0x974]         ; 02095E48 74099fe5
	strhlt   fp, [r1, #0xc2]          ; 02095E4C b2bcc1b1
	ldr      r1, [r0, #4]             ; 02095E50 041090e5
	ldr      r2, [r1, #0x1c]          ; 02095E54 1c2091e5
	ldrsh    r1, [r2, #0xc2]          ; 02095E58 f21cd2e1
	cmp      r1, r7                   ; 02095E5C 070051e1
	strhgt   r7, [r2, #0xc2]          ; 02095E60 b27cc2c1
	ldr      r0, [r0, #4]             ; 02095E64 040090e5
	ldr      r1, [r0, #0x1c]          ; 02095E68 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 02095E6C f20cd1e1
	cmp      sl, r0                   ; 02095E70 00005ae1
	beq      .loc_02095EA0            ; 02095E74 0900000a
	add      r0, r1, #0x700           ; 02095E78 070c81e2
	ldrsh    r3, [r0, #0xc2]          ; 02095E7C f23cd0e1
	add      r1, r6, #1               ; 02095E80 011086e2
	add      r2, r8, #1               ; 02095E84 012088e2
	add      r3, r3, #1               ; 02095E88 013083e2
	lsl      r1, r1, #0x10            ; 02095E8C 0118a0e1
	lsl      r2, r2, #0x10            ; 02095E90 0228a0e1
	strh     r3, [r0, #0xc2]          ; 02095E94 b23cc0e1
	asr      r6, r1, #0x10            ; 02095E98 4168a0e1
	asr      r8, r2, #0x10            ; 02095E9C 4288a0e1
.loc_02095EA0:
	cmp      r8, #0                   ; 02095EA0 000058e3
	mov      fp, #1                   ; 02095EA4 01b0a0e3
	ldr      r4, [pc, #0x914]         ; 02095EA8 14499fe5
	mov      r5, #0                   ; 02095EAC 0050a0e3
	bne      .loc_02095F8C            ; 02095EB0 3500001a
	ldr      r0, [sp, #8]             ; 02095EB4 08009de5
	mov      sl, r5                   ; 02095EB8 05a0a0e1
	cmp      r0, #0                   ; 02095EBC 000050e3
	ble      .loc_02095F8C            ; 02095EC0 310000da
.loc_02095EC4:
	str      fp, [sp]                 ; 02095EC4 00b08de5
	str      fp, [sp, #4]             ; 02095EC8 04b08de5
	ldr      r1, [r4, #4]             ; 02095ECC 041094e5
	mov      r0, #8                   ; 02095ED0 0800a0e3
	ldr      r1, [r1, #0x1c]          ; 02095ED4 1c1091e5
	mov      r2, #0xe0                ; 02095ED8 e020a0e3
	ldrsh    r1, [r1, #0xbe]          ; 02095EDC fe1bd1e1
	mov      r3, #0x10                ; 02095EE0 1030a0e3
	lsl      r1, r1, #3               ; 02095EE4 8111a0e1
	add      r1, r1, #0x20            ; 02095EE8 201081e2
	add      r1, r1, sl, lsl #4       ; 02095EEC 0a1281e0
	lsl      r1, r1, #0x10            ; 02095EF0 0118a0e1
	asr      r1, r1, #0x10            ; 02095EF4 4118a0e1
	bl       Sub_02097838             ; 02095EF8 4e0600eb
	cmp      r0, #0                   ; 02095EFC 000050e3
	beq      .loc_02095F74            ; 02095F00 1b00000a
	ldr      r1, [r4, #4]             ; 02095F04 041094e5
	add      r0, r8, #1               ; 02095F08 010088e2
	lsl      r0, r0, #0x10            ; 02095F0C 0008a0e1
	asr      r8, r0, #0x10            ; 02095F10 4088a0e1
	add      r0, r6, #1               ; 02095F14 010086e2
	lsl      r0, r0, #0x10            ; 02095F18 0008a0e1
	ldr      r1, [r1, #0x1c]          ; 02095F1C 1c1091e5
	asr      r6, r0, #0x10            ; 02095F20 4068a0e1
	ldrsh    r0, [r1, #0xc0]          ; 02095F24 f00cd1e1
	cmp      r0, sl                   ; 02095F28 0a0050e1
	addeq    r0, sb, #1               ; 02095F2C 01008902
	lsleq    r0, r0, #0x10            ; 02095F30 0008a001
	asreq    sb, r0, #0x10            ; 02095F34 4098a001
	beq      .loc_02095F74            ; 02095F38 0d00000a
	strh     sl, [r1, #0xc0]          ; 02095F3C b0acc1e1
	ldr      r0, [sp, #8]             ; 02095F40 08009de5
	ldr      r1, [r4, #4]             ; 02095F44 041094e5
	cmp      r0, #0                   ; 02095F48 000050e3
	ldr      r0, [r1, #0x1c]          ; 02095F4C 1c0091e5
	add      r0, r0, #0x700           ; 02095F50 070c80e2
	ldrsh    r1, [r0, #0xc2]          ; 02095F54 f21cd0e1
	add      r1, r1, #1               ; 02095F58 011081e2
	strh     r1, [r0, #0xc2]          ; 02095F5C b21cc0e1
	beq      .loc_02095F74            ; 02095F60 0300000a
	mov      r0, r5                   ; 02095F64 0500a0e1
	bl       SoundEffectStop          ; 02095F68 dbd8ffeb
	mov      r0, r5                   ; 02095F6C 0500a0e1
	bl       SoundEffectPlay          ; 02095F70 97d8ffeb
.loc_02095F74:
	add      r0, sl, #1               ; 02095F74 01008ae2
	lsl      r1, r0, #0x10            ; 02095F78 0018a0e1
	ldr      r0, [sp, #8]             ; 02095F7C 08009de5
	asr      sl, r1, #0x10            ; 02095F80 41a8a0e1
	cmp      r0, r1, asr #16          ; 02095F84 410850e1
	bgt      .loc_02095EC4            ; 02095F88 cdffffca
.loc_02095F8C:
	cmp      r8, #0                   ; 02095F8C 000058e3
	mov      sl, #1                   ; 02095F90 01a0a0e3
	ldr      r4, [pc, #0x828]         ; 02095F94 28489fe5
	mov      r5, #0                   ; 02095F98 0050a0e3
	bne      .loc_0209604C            ; 02095F9C 2a00001a
	ldr      r0, [r4, #4]             ; 02095FA0 040094e5
	mov      r2, #0x60                ; 02095FA4 6020a0e3
	ldr      r1, [r0, #0x1c]          ; 02095FA8 1c1090e5
	mov      r3, #0x10                ; 02095FAC 1030a0e3
	ldr      r0, [r1, #0xc8]          ; 02095FB0 c80091e5
	tst      r0, #0x20000             ; 02095FB4 020810e3
	mov      r0, #0xa0                ; 02095FB8 a000a0e3
	beq      .loc_02096008            ; 02095FBC 1100000a
	mov      fp, sl                   ; 02095FC0 0ab0a0e1
	str      fp, [sp]                 ; 02095FC4 00b08de5
	str      fp, [sp, #4]             ; 02095FC8 04b08de5
	ldrsh    r1, [r1, #0xbe]          ; 02095FCC fe1bd1e1
	lsl      r1, r1, #3               ; 02095FD0 8111a0e1
	add      r1, r1, #0x88            ; 02095FD4 881081e2
	lsl      r1, r1, #0x10            ; 02095FD8 0118a0e1
	asr      r1, r1, #0x10            ; 02095FDC 4118a0e1
	bl       Sub_02097838             ; 02095FE0 140600eb
	cmp      r0, #0                   ; 02095FE4 000050e3
	beq      .loc_0209604C            ; 02095FE8 1700000a
	ldr      r0, [r4, #4]             ; 02095FEC 040094e5
	add      r2, r8, #1               ; 02095FF0 012088e2
	ldr      r1, [r0, #0x1c]          ; 02095FF4 1c1090e5
	lsl      r0, r2, #0x10            ; 02095FF8 0208a0e1
	add      r1, r1, #0x700           ; 02095FFC 071c81e2
	strh     fp, [r1, #0xc6]          ; 02096000 b6bcc1e1
	b        .loc_02096048            ; 02096004 0f0000ea
.loc_02096008:
	str      sl, [sp]                 ; 02096008 00a08de5
	str      sl, [sp, #4]             ; 0209600C 04a08de5
	ldrsh    r1, [r1, #0xbe]          ; 02096010 fe1bd1e1
	lsl      r1, r1, #3               ; 02096014 8111a0e1
	add      r1, r1, #0x90            ; 02096018 901081e2
	lsl      r1, r1, #0x10            ; 0209601C 0118a0e1
	asr      r1, r1, #0x10            ; 02096020 4118a0e1
	bl       Sub_02097838             ; 02096024 030600eb
	cmp      r0, #0                   ; 02096028 000050e3
	beq      .loc_0209604C            ; 0209602C 0600000a
	ldr      r0, [r4, #4]             ; 02096030 040094e5
	add      r2, r8, #1               ; 02096034 012088e2
	ldr      r1, [r0, #0x1c]          ; 02096038 1c1090e5
	lsl      r0, r2, #0x10            ; 0209603C 0208a0e1
	add      r1, r1, #0x700           ; 02096040 071c81e2
	strh     sl, [r1, #0xc6]          ; 02096044 b6acc1e1
.loc_02096048:
	asr      r8, r0, #0x10            ; 02096048 4088a0e1
.loc_0209604C:
	cmp      r8, #0                   ; 0209604C 000058e3
	bne      .loc_02096520            ; 02096050 3201001a
	bl       PadGetRepeat             ; 02096054 e590ffeb
	tst      r0, #0x40                ; 02096058 400010e3
	beq      .loc_02096194            ; 0209605C 4c00000a
	ldr      r0, [r4, #4]             ; 02096060 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096064 1c1090e5
	ldrsh    r0, [r1, #0xc0]          ; 02096068 f00cd1e1
	cmp      r0, #0                   ; 0209606C 000050e3
	beq      .loc_020960C0            ; 02096070 1200000a
	sub      r0, r0, #1               ; 02096074 010040e2
	strh     r0, [r1, #0xc0]          ; 02096078 b00cc1e1
	ldr      r1, [r4, #4]             ; 0209607C 041094e5
	add      r0, r6, #1               ; 02096080 010086e2
	ldr      r1, [r1, #0x1c]          ; 02096084 1c1091e5
	lsl      r2, r0, #0x10            ; 02096088 0028a0e1
	add      r1, r1, #0x700           ; 0209608C 071c81e2
	ldr      r0, [sp, #8]             ; 02096090 08009de5
	ldrsh    r3, [r1, #0xc2]          ; 02096094 f23cd1e1
	cmp      r0, #0                   ; 02096098 000050e3
	asr      r6, r2, #0x10            ; 0209609C 4268a0e1
	add      r0, r3, #1               ; 020960A0 010083e2
	strh     r0, [r1, #0xc2]          ; 020960A4 b20cc1e1
	beq      .loc_02096520            ; 020960A8 1c01000a
.loc_020960AC:
	mov      r0, r5                   ; 020960AC 0500a0e1
	bl       SoundEffectStop          ; 020960B0 89d8ffeb
	mov      r0, r5                   ; 020960B4 0500a0e1
.loc_020960B8:
	bl       SoundEffectPlay          ; 020960B8 45d8ffeb
	b        .loc_02096520            ; 020960BC 170100ea
.loc_020960C0:
	ldrsh    r0, [r1, #0xc2]          ; 020960C0 f20cd1e1
	cmp      r0, #0                   ; 020960C4 000050e3
	beq      .loc_02096108            ; 020960C8 0e00000a
	sub      r0, r0, #1               ; 020960CC 010040e2
	strh     r0, [r1, #0xc2]          ; 020960D0 b20cc1e1
	ldr      r1, [r4, #4]             ; 020960D4 041094e5
	add      r0, r6, #1               ; 020960D8 010086e2
	ldr      r1, [r1, #0x1c]          ; 020960DC 1c1091e5
	lsl      r2, r0, #0x10            ; 020960E0 0028a0e1
	add      r1, r1, #0x700           ; 020960E4 071c81e2
	ldr      r0, [sp, #8]             ; 020960E8 08009de5
	ldrsh    r3, [r1, #0xc2]          ; 020960EC f23cd1e1
	cmp      r0, #0                   ; 020960F0 000050e3
	asr      r6, r2, #0x10            ; 020960F4 4268a0e1
	add      r0, r3, #1               ; 020960F8 010083e2
	strh     r0, [r1, #0xc2]          ; 020960FC b20cc1e1
	beq      .loc_02096520            ; 02096100 0601000a
	b        .loc_020960AC            ; 02096104 e8ffffea
.loc_02096108:
	bl       PadGetPressed            ; 02096108 ac90ffeb
	tst      r0, #0x40                ; 0209610C 400010e3
	beq      .loc_02096520            ; 02096110 0201000a
	ldr      r1, [r4, #4]             ; 02096114 041094e5
	add      r0, r6, #1               ; 02096118 010086e2
	ldr      r2, [r1, #0x1c]          ; 0209611C 1c2091e5
	lsl      r1, r0, #0x10            ; 02096120 0018a0e1
	add      r0, r2, #0x700           ; 02096124 070c82e2
	ldrsh    r2, [r0, #0xc2]          ; 02096128 f22cd0e1
	asr      r6, r1, #0x10            ; 0209612C 4168a0e1
	add      r2, r2, #1               ; 02096130 012082e2
	strh     r2, [r0, #0xc2]          ; 02096134 b22cc0e1
	ldr      r0, [sp, #8]             ; 02096138 08009de5
	cmp      r0, #0                   ; 0209613C 000050e3
	beq      .loc_02096154            ; 02096140 0300000a
	mov      r0, r5                   ; 02096144 0500a0e1
	bl       SoundEffectStop          ; 02096148 63d8ffeb
	mov      r0, r5                   ; 0209614C 0500a0e1
	bl       SoundEffectPlay          ; 02096150 1fd8ffeb
.loc_02096154:
	ldr      r0, [r4, #4]             ; 02096154 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096158 1c1090e5
	ldrsh    r0, [r1, #0xba]          ; 0209615C fa0bd1e1
	cmp      r0, #6                   ; 02096160 060050e3
	ldrle    r0, [sp, #0xc]           ; 02096164 0c009dd5
	suble    r0, r0, #1               ; 02096168 010040d2
	strhle   r0, [r1, #0xc0]          ; 0209616C b00cc1d1
	ble      .loc_02096520            ; 02096170 ea0000da
	mov      r0, #5                   ; 02096174 0500a0e3
	strh     r0, [r1, #0xc0]          ; 02096178 b00cc1e1
	ldr      r0, [r4, #4]             ; 0209617C 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096180 1c1090e5
	ldrsh    r0, [r1, #0xba]          ; 02096184 fa0bd1e1
	sub      r0, r0, #6               ; 02096188 060040e2
	strh     r0, [r1, #0xc2]          ; 0209618C b20cc1e1
	b        .loc_02096520            ; 02096190 e20000ea
.loc_02096194:
	bl       PadGetRepeat             ; 02096194 9590ffeb
	tst      r0, #0x80                ; 02096198 800010e3
	beq      .loc_02096368            ; 0209619C 7100000a
	cmp      r7, #0                   ; 020961A0 000057e3
	bne      .loc_02096270            ; 020961A4 3100001a
	ldr      r1, [r4, #4]             ; 020961A8 041094e5
	ldr      r0, [sp, #0xc]           ; 020961AC 0c009de5
	ldr      r2, [r1, #0x1c]          ; 020961B0 1c2091e5
	sub      r0, r0, #1               ; 020961B4 010040e2
	ldrsh    r1, [r2, #0xc0]          ; 020961B8 f01cd2e1
	cmp      r1, r0                   ; 020961BC 000051e1
	bge      .loc_02096210            ; 020961C0 120000aa
	add      r0, r1, #1               ; 020961C4 010081e2
	strh     r0, [r2, #0xc0]          ; 020961C8 b00cc2e1
	ldr      r1, [r4, #4]             ; 020961CC 041094e5
	add      r0, r6, #1               ; 020961D0 010086e2
	ldr      r1, [r1, #0x1c]          ; 020961D4 1c1091e5
	lsl      r2, r0, #0x10            ; 020961D8 0028a0e1
	add      r1, r1, #0x700           ; 020961DC 071c81e2
	ldrsh    r3, [r1, #0xc2]          ; 020961E0 f23cd1e1
	ldr      r0, [sp, #8]             ; 020961E4 08009de5
	asr      r6, r2, #0x10            ; 020961E8 4268a0e1
	cmp      r0, #0                   ; 020961EC 000050e3
	add      r0, r3, #1               ; 020961F0 010083e2
	strh     r0, [r1, #0xc2]          ; 020961F4 b20cc1e1
	mov      r4, #0                   ; 020961F8 0040a0e3
	beq      .loc_02096520            ; 020961FC c700000a
	mov      r0, r4                   ; 02096200 0400a0e1
	bl       SoundEffectStop          ; 02096204 34d8ffeb
	mov      r0, r4                   ; 02096208 0400a0e1
	b        .loc_020960B8            ; 0209620C a9ffffea
.loc_02096210:
	ldr      r8, [pc, #0x5ac]         ; 02096210 ac859fe5
	bl       PadGetPressed            ; 02096214 6990ffeb
	tst      r0, #0x80                ; 02096218 800010e3
	beq      .loc_02096520            ; 0209621C bf00000a
	ldr      r0, [r4, #4]             ; 02096220 040094e5
	add      r1, r6, #1               ; 02096224 011086e2
	ldr      r0, [r0, #0x1c]          ; 02096228 1c0090e5
	lsl      r1, r1, #0x10            ; 0209622C 0118a0e1
	add      r0, r0, #0x700           ; 02096230 070c80e2
	ldrsh    r2, [r0, #0xc2]          ; 02096234 f22cd0e1
	asr      r6, r1, #0x10            ; 02096238 4168a0e1
	add      r2, r2, #1               ; 0209623C 012082e2
	strh     r2, [r0, #0xc2]          ; 02096240 b22cc0e1
	ldr      r0, [sp, #8]             ; 02096244 08009de5
	cmp      r0, #0                   ; 02096248 000050e3
	beq      .loc_02096260            ; 0209624C 0300000a
	mov      r0, r5                   ; 02096250 0500a0e1
	bl       SoundEffectStop          ; 02096254 20d8ffeb
	mov      r0, r5                   ; 02096258 0500a0e1
	bl       SoundEffectPlay          ; 0209625C dcd7ffeb
.loc_02096260:
	ldr      r0, [r8, #4]             ; 02096260 040098e5
.loc_02096264:
	ldr      r0, [r0, #0x1c]          ; 02096264 1c0090e5
	strh     r5, [r0, #0xc0]          ; 02096268 b05cc0e1
	b        .loc_02096520            ; 0209626C ab0000ea
.loc_02096270:
	ldr      r0, [r4, #4]             ; 02096270 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096274 1c1090e5
	ldrsh    r0, [r1, #0xc0]          ; 02096278 f00cd1e1
	cmp      r0, #5                   ; 0209627C 050050e3
	bge      .loc_020962C0            ; 02096280 0e0000aa
	add      r0, r0, #1               ; 02096284 010080e2
	strh     r0, [r1, #0xc0]          ; 02096288 b00cc1e1
	ldr      r1, [r4, #4]             ; 0209628C 041094e5
	add      r0, r6, #1               ; 02096290 010086e2
	ldr      r1, [r1, #0x1c]          ; 02096294 1c1091e5
	lsl      r2, r0, #0x10            ; 02096298 0028a0e1
	add      r1, r1, #0x700           ; 0209629C 071c81e2
	ldr      r0, [sp, #8]             ; 020962A0 08009de5
	ldrsh    r3, [r1, #0xc2]          ; 020962A4 f23cd1e1
	cmp      r0, #0                   ; 020962A8 000050e3
	asr      r6, r2, #0x10            ; 020962AC 4268a0e1
	add      r0, r3, #1               ; 020962B0 010083e2
	strh     r0, [r1, #0xc2]          ; 020962B4 b20cc1e1
	beq      .loc_02096520            ; 020962B8 9800000a
	b        .loc_020960AC            ; 020962BC 7affffea
.loc_020962C0:
	ldrsh    r0, [r1, #0xc2]          ; 020962C0 f20cd1e1
	cmp      r0, r7                   ; 020962C4 070050e1
	bge      .loc_02096308            ; 020962C8 0e0000aa
	add      r0, r0, #1               ; 020962CC 010080e2
	strh     r0, [r1, #0xc2]          ; 020962D0 b20cc1e1
	ldr      r1, [r4, #4]             ; 020962D4 041094e5
	add      r0, r6, #1               ; 020962D8 010086e2
	ldr      r1, [r1, #0x1c]          ; 020962DC 1c1091e5
	lsl      r2, r0, #0x10            ; 020962E0 0028a0e1
	add      r1, r1, #0x700           ; 020962E4 071c81e2
	ldr      r0, [sp, #8]             ; 020962E8 08009de5
	ldrsh    r3, [r1, #0xc2]          ; 020962EC f23cd1e1
	cmp      r0, #0                   ; 020962F0 000050e3
	asr      r6, r2, #0x10            ; 020962F4 4268a0e1
	add      r0, r3, #1               ; 020962F8 010083e2
	strh     r0, [r1, #0xc2]          ; 020962FC b20cc1e1
	beq      .loc_02096520            ; 02096300 8600000a
	b        .loc_020960AC            ; 02096304 68ffffea
.loc_02096308:
	bl       PadGetPressed            ; 02096308 2c90ffeb
	tst      r0, #0x80                ; 0209630C 800010e3
	beq      .loc_02096520            ; 02096310 8200000a
	ldr      r1, [r4, #4]             ; 02096314 041094e5
	add      r0, r6, #1               ; 02096318 010086e2
	ldr      r2, [r1, #0x1c]          ; 0209631C 1c2091e5
	lsl      r1, r0, #0x10            ; 02096320 0018a0e1
	add      r0, r2, #0x700           ; 02096324 070c82e2
	ldrsh    r2, [r0, #0xc2]          ; 02096328 f22cd0e1
	asr      r6, r1, #0x10            ; 0209632C 4168a0e1
	add      r2, r2, #1               ; 02096330 012082e2
	strh     r2, [r0, #0xc2]          ; 02096334 b22cc0e1
	ldr      r0, [sp, #8]             ; 02096338 08009de5
	cmp      r0, #0                   ; 0209633C 000050e3
	beq      .loc_02096354            ; 02096340 0300000a
	mov      r0, r5                   ; 02096344 0500a0e1
	bl       SoundEffectStop          ; 02096348 e3d7ffeb
	mov      r0, r5                   ; 0209634C 0500a0e1
	bl       SoundEffectPlay          ; 02096350 9fd7ffeb
.loc_02096354:
	ldr      r0, [r4, #4]             ; 02096354 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096358 1c0090e5
	strh     r5, [r0, #0xc2]          ; 0209635C b25cc0e1
	ldr      r0, [r4, #4]             ; 02096360 040094e5
	b        .loc_02096264            ; 02096364 beffffea
.loc_02096368:
	bl       PadGetRepeat             ; 02096368 2090ffeb
	tst      r0, #0x20                ; 0209636C 200010e3
	beq      .loc_020963F0            ; 02096370 1e00000a
	ldr      r0, [r4, #4]             ; 02096374 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096378 1c0090e5
	strh     r5, [r0, #0xc0]          ; 0209637C b05cc0e1
	ldr      r0, [r4, #4]             ; 02096380 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096384 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 02096388 f20cd1e1
	sub      r0, r0, #6               ; 0209638C 060040e2
	strh     r0, [r1, #0xc2]          ; 02096390 b20cc1e1
	ldr      r0, [r4, #4]             ; 02096394 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096398 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 0209639C f20cd1e1
	cmp      r0, #0                   ; 020963A0 000050e3
	ldr      r0, [pc, #0x418]         ; 020963A4 18049fe5
	strhlt   r5, [r1, #0xc2]          ; 020963A8 b25cc1b1
	ldr      r1, [r0, #4]             ; 020963AC 041090e5
	ldr      r0, [sp, #8]             ; 020963B0 08009de5
	cmp      r0, #0                   ; 020963B4 000050e3
	ldr      r0, [r1, #0x1c]          ; 020963B8 1c0091e5
	add      r0, r0, #0x700           ; 020963BC 070c80e2
	ldrsh    r1, [r0, #0xc2]          ; 020963C0 f21cd0e1
	add      r1, r1, #1               ; 020963C4 011081e2
	strh     r1, [r0, #0xc2]          ; 020963C8 b21cc0e1
	beq      .loc_020963E0            ; 020963CC 0300000a
	mov      r0, r5                   ; 020963D0 0500a0e1
	bl       SoundEffectStop          ; 020963D4 c0d7ffeb
	mov      r0, r5                   ; 020963D8 0500a0e1
	bl       SoundEffectPlay          ; 020963DC 7cd7ffeb
.loc_020963E0:
	add      r0, r6, #1               ; 020963E0 010086e2
	lsl      r0, r0, #0x10            ; 020963E4 0008a0e1
	asr      r6, r0, #0x10            ; 020963E8 4068a0e1
	b        .loc_02096520            ; 020963EC 4b0000ea
.loc_020963F0:
	bl       PadGetRepeat             ; 020963F0 fe8fffeb
	tst      r0, #0x10                ; 020963F4 100010e3
	beq      .loc_02096478            ; 020963F8 1e00000a
	ldr      r0, [sp, #8]             ; 020963FC 08009de5
	ldr      r1, [r4, #4]             ; 02096400 041094e5
	sub      r2, r0, #1               ; 02096404 012040e2
	ldr      r0, [r1, #0x1c]          ; 02096408 1c0091e5
	strh     r2, [r0, #0xc0]          ; 0209640C b02cc0e1
	ldr      r0, [r4, #4]             ; 02096410 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096414 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 02096418 f20cd1e1
	cmp      r0, r7                   ; 0209641C 070050e1
	beq      .loc_02096440            ; 02096420 0600000a
	add      r0, r0, #6               ; 02096424 060080e2
	strh     r0, [r1, #0xc2]          ; 02096428 b20cc1e1
	ldr      r0, [r4, #4]             ; 0209642C 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096430 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 02096434 f20cd1e1
	cmp      r0, r7                   ; 02096438 070050e1
	strhge   r7, [r1, #0xc2]          ; 0209643C b27cc1a1
.loc_02096440:
	ldr      r0, [r4, #4]             ; 02096440 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096444 1c1090e5
	ldr      r0, [sp, #8]             ; 02096448 08009de5
	cmp      r0, #0                   ; 0209644C 000050e3
	add      r0, r1, #0x700           ; 02096450 070c81e2
	ldrsh    r1, [r0, #0xc2]          ; 02096454 f21cd0e1
	add      r1, r1, #1               ; 02096458 011081e2
	strh     r1, [r0, #0xc2]          ; 0209645C b21cc0e1
	beq      .loc_02096474            ; 02096460 0300000a
	mov      r0, r5                   ; 02096464 0500a0e1
	bl       SoundEffectStop          ; 02096468 9bd7ffeb
	mov      r0, r5                   ; 0209646C 0500a0e1
	bl       SoundEffectPlay          ; 02096470 57d7ffeb
.loc_02096474:
	b        .loc_020963E0            ; 02096474 d9ffffea
.loc_02096478:
	bl       PadGetPressed            ; 02096478 d08fffeb
	tst      r0, #1                   ; 0209647C 010010e3
	addne    r0, sb, #1               ; 02096480 01008912
	lslne    r0, r0, #0x10            ; 02096484 0008a011
	asrne    sb, r0, #0x10            ; 02096488 4098a011
	bne      .loc_02096520            ; 0209648C 2300001a
	bl       PadGetPressed            ; 02096490 ca8fffeb
	tst      r0, #2                   ; 02096494 020010e3
	beq      .loc_020964F8            ; 02096498 1600000a
	ldr      r0, [r4, #4]             ; 0209649C 040094e5
	ldr      r0, [r0, #0x1c]          ; 020964A0 1c0090e5
	add      r0, r0, #0x700           ; 020964A4 070c80e2
	ldrsh    r1, [r0, #0xb6]          ; 020964A8 f61bd0e1
	cmp      r1, #0                   ; 020964AC 000051e3
	bne      .loc_02096520            ; 020964B0 1a00001a
	mvn      r1, #1                   ; 020964B4 0110e0e3
	strh     r1, [r0, #0xb8]          ; 020964B8 b81bc0e1
	ldr      r0, [r4, #4]             ; 020964BC 040094e5
	ldr      r1, [r0, #0x1c]          ; 020964C0 1c1090e5
	add      r0, r1, #0x700           ; 020964C4 070c81e2
	ldrsh    r0, [r0, #0xb6]          ; 020964C8 f60bd0e1
	cmp      r0, #0                   ; 020964CC 000050e3
	addne    sp, sp, #0xa0            ; 020964D0 a0d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020964D4 f88fbd18
	ldr      r0, [r1, #0xc8]          ; 020964D8 c80091e5
	tst      r0, #0x100000            ; 020964DC 010610e3
	addne    sp, sp, #0xa0            ; 020964E0 a0d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020964E4 f88fbd18
	mov      r0, #2                   ; 020964E8 0200a0e3
	bl       SoundEffectPlay          ; 020964EC 38d7ffeb
	add      sp, sp, #0xa0            ; 020964F0 a0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020964F4 f88fbde8
.loc_020964F8:
	bl       PadGetPressed            ; 020964F8 b08fffeb
	tst      r0, #0x400               ; 020964FC 010b10e3
	beq      .loc_02096520            ; 02096500 0600000a
	ldr      r1, [r4, #4]             ; 02096504 041094e5
	add      r0, r6, #1               ; 02096508 010086e2
	ldr      r2, [r1, #0x1c]          ; 0209650C 1c2091e5
	lsl      r1, r0, #0x10            ; 02096510 0018a0e1
	add      r0, r2, #0x700           ; 02096514 070c82e2
	strh     sl, [r0, #0xc6]          ; 02096518 b6acc0e1
	asr      r6, r1, #0x10            ; 0209651C 4168a0e1
.loc_02096520:
	ldr      r4, [pc, #0x29c]         ; 02096520 9c429fe5
	ldr      r0, [r4, #4]             ; 02096524 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096528 1c0090e5
	ldr      r1, [r0, #0xc8]          ; 0209652C c81090e5
	tst      r1, #0x10000             ; 02096530 010811e3
	beq      .loc_02096570            ; 02096534 0d00000a
	cmp      sb, #0                   ; 02096538 000059e3
	beq      .loc_02096608            ; 0209653C 3100000a
	tst      r1, #0x80000             ; 02096540 020711e3
	bne      .loc_02096550            ; 02096544 0100001a
	mov      r0, #1                   ; 02096548 0100a0e3
	bl       SoundEffectPlay          ; 0209654C 20d7ffeb
.loc_02096550:
	ldr      r0, [r4, #4]             ; 02096550 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096554 1c0090e5
	ldrsh    r2, [r0, #0xc2]          ; 02096558 f22cd0e1
	ldrsh    r1, [r0, #0xc0]          ; 0209655C f01cd0e1
	add      r0, r0, #0x700           ; 02096560 070c80e2
	add      r1, r2, r1               ; 02096564 011082e0
.loc_02096568:
	strh     r1, [r0, #0xb8]          ; 02096568 b81bc0e1
	b        .loc_02096608            ; 0209656C 250000ea
.loc_02096570:
	cmp      sb, #0                   ; 02096570 000059e3
	ldrne    r0, [sp, #0xc]           ; 02096574 0c009d15
	cmpne    r0, #0                   ; 02096578 00005013
	beq      .loc_02096608            ; 0209657C 2100000a
	tst      r1, #0x80000             ; 02096580 020711e3
	bne      .loc_02096590            ; 02096584 0100001a
	mov      r0, #1                   ; 02096588 0100a0e3
	bl       SoundEffectPlay          ; 0209658C 10d7ffeb
.loc_02096590:
	b        .loc_02096550            ; 02096590 eeffffea
.loc_02096594:
	mov      r0, r2                   ; 02096594 0200a0e1
	mov      r1, r8                   ; 02096598 0810a0e1
	bl       UiObjSetFlag2            ; 0209659C f0d000eb
	ldr      r0, [r4, #4]             ; 020965A0 040094e5
	mov      r1, r8                   ; 020965A4 0810a0e1
	ldr      r0, [r0, #0x1c]          ; 020965A8 1c0090e5
	add      r0, r0, #4               ; 020965AC 040080e2
	bl       UiObjSetFlag2            ; 020965B0 ebd000eb
	ldr      r0, [r4, #4]             ; 020965B4 040094e5
	mov      r1, r8                   ; 020965B8 0810a0e1
	ldr      r0, [r0, #0x1c]          ; 020965BC 1c0090e5
	add      r0, r0, #8               ; 020965C0 080080e2
	bl       UiObjSetFlag2            ; 020965C4 e6d000eb
	strh     r5, [sp, #0x10]          ; 020965C8 b051cde1
	ldr      r1, [r4, #4]             ; 020965CC 041094e5
	; func pointer
	ldr      r0, [pc, #0x1f0]         ; 020965D0 f0019fe5
	ldr      r2, [r1, #0x1c]          ; 020965D4 1c2091e5
	add      r1, sp, #0x10            ; 020965D8 10108de2
	add      r2, r2, #0x700           ; 020965DC 072c82e2
	strh     r5, [r2, #0xc0]          ; 020965E0 b05cc2e1
	bl       CacheMpu_02079258        ; 020965E4 1b8bffeb
	ldr      r0, [r4, #4]             ; 020965E8 040094e5
	ldr      r1, [r0, #0x1c]          ; 020965EC 1c1090e5
	add      r1, r1, #0x700           ; 020965F0 071c81e2
	ldrsh    r1, [r1, #0xbc]          ; 020965F4 fc1bd1e1
	cmp      r1, #0                   ; 020965F8 000051e3
	bgt      .loc_02096608            ; 020965FC 010000ca
	b        .loc_02096604            ; 02096600 ffffffea
.loc_02096604:
	bl       TaskDelete               ; 02096604 c38affeb
.loc_02096608:
	ldr      r0, [sp, #0xc]           ; 02096608 0c009de5
	mov      r8, #1                   ; 0209660C 0180a0e3
	cmp      r0, #0                   ; 02096610 000050e3
	ldr      r4, [pc, #0x1a8]         ; 02096614 a8419fe5
	mov      r5, #0                   ; 02096618 0050a0e3
	beq      .loc_020966C4            ; 0209661C 2800000a
	ldr      r0, [r4, #4]             ; 02096620 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096624 1c0090e5
	add      r0, r0, #0x700           ; 02096628 070c80e2
	ldrsh    r1, [r0, #0xbe]          ; 0209662C fe1bd0e1
	add      r1, r1, #1               ; 02096630 011081e2
	strh     r1, [r0, #0xbe]          ; 02096634 be1bc0e1
	ldr      r0, [r4, #4]             ; 02096638 040094e5
	ldr      r0, [r0, #0x1c]          ; 0209663C 1c0090e5
	add      r1, r0, #0x700           ; 02096640 071c80e2
	ldrsh    r1, [r1, #0xbe]          ; 02096644 fe1bd1e1
	asr      r1, r1, #1               ; 02096648 c110a0e1
	and      r2, r1, #0xf             ; 0209664C 0f2001e2
	tst      r1, #0x10                ; 02096650 100011e3
	rsbne    r1, r2, #0xf             ; 02096654 0f106212
	lslne    r1, r1, #0x10            ; 02096658 0118a011
	asrne    r2, r1, #0x10            ; 0209665C 4128a011
	ldrsh    r1, [r0, #0xb2]          ; 02096660 f21bd0e1
	add      r2, r2, #0xf             ; 02096664 0f2082e2
	orr      r2, r2, r2, lsl #5       ; 02096668 822282e1
	orr      sb, r2, #0x7c00          ; 0209666C 1f9b82e3
	add      r1, r1, #1               ; 02096670 011081e2
	lsl      r1, r1, #0x14            ; 02096674 011aa0e1
	lsr      r1, r1, #0x10            ; 02096678 2118a0e1
	lsl      r3, sb, #0x10            ; 0209667C 0938a0e1
	ldr      r0, [r0, #0xa8]          ; 02096680 a80090e5
	mov      r2, r8                   ; 02096684 0820a0e1
	add      r1, r1, #2               ; 02096688 021081e2
	lsr      r3, r3, #0x10            ; 0209668C 2338a0e1
	bl       Sub_0207EF80             ; 02096690 3aa2ffeb
	ldr      r0, [r4, #4]             ; 02096694 040094e5
	mov      r2, r8                   ; 02096698 0820a0e1
	ldr      r1, [r0, #0x1c]          ; 0209669C 1c1090e5
	lsl      r0, sb, #0x10            ; 020966A0 0908a0e1
	lsr      r3, r0, #0x10            ; 020966A4 2038a0e1
	ldr      r0, [r1, #0xa8]          ; 020966A8 a80091e5
	ldrsh    r1, [r1, #0xb2]          ; 020966AC f21bd1e1
	add      r1, r1, #2               ; 020966B0 021081e2
	lsl      r1, r1, #0x14            ; 020966B4 011aa0e1
	lsr      r1, r1, #0x10            ; 020966B8 2118a0e1
	add      r1, r1, #2               ; 020966BC 021081e2
	bl       Sub_0207EF80             ; 020966C0 2ea2ffeb
.loc_020966C4:
	cmp      r6, #0                   ; 020966C4 000056e3
	bne      .loc_020966E4            ; 020966C8 0500001a
	ldr      r0, [r4, #4]             ; 020966CC 040094e5
	ldr      r0, [r0, #0x1c]          ; 020966D0 1c0090e5
	add      r0, r0, #0x700           ; 020966D4 070c80e2
	ldrsh    r0, [r0, #0xc4]          ; 020966D8 f40cd0e1
	cmp      r0, #0                   ; 020966DC 000050e3
	beq      .loc_020976C0            ; 020966E0 f603000a
.loc_020966E4:
	ldr      r0, [r4, #4]             ; 020966E4 040094e5
	ldr      r6, [pc, #0xe0]          ; 020966E8 e0609fe5
	ldr      r0, [r0, #0x1c]          ; 020966EC 1c0090e5
	mov      r2, r8                   ; 020966F0 0820a0e1
	ldrsh    r1, [r0, #0xb2]          ; 020966F4 f21bd0e1
	ldr      r0, [r0, #0xa8]          ; 020966F8 a80090e5
	mov      r3, r6                   ; 020966FC 0630a0e1
	add      r1, r1, #1               ; 02096700 011081e2
	lsl      r1, r1, #0x14            ; 02096704 011aa0e1
	lsr      r1, r1, #0x10            ; 02096708 2118a0e1
	add      r1, r1, #3               ; 0209670C 031081e2
	bl       Sub_0207EF80             ; 02096710 1aa2ffeb
	ldr      r0, [r4, #4]             ; 02096714 040094e5
	mov      r2, r8                   ; 02096718 0820a0e1
	ldr      r0, [r0, #0x1c]          ; 0209671C 1c0090e5
	mov      r3, r6                   ; 02096720 0630a0e1
	ldrsh    r1, [r0, #0xb2]          ; 02096724 f21bd0e1
	ldr      r0, [r0, #0xa8]          ; 02096728 a80090e5
	add      r1, r1, #2               ; 0209672C 021081e2
	lsl      r1, r1, #0x14            ; 02096730 011aa0e1
	lsr      r1, r1, #0x10            ; 02096734 2118a0e1
	add      r1, r1, #3               ; 02096738 031081e2
	bl       Sub_0207EF80             ; 0209673C 0fa2ffeb
	ldr      r0, [r4, #4]             ; 02096740 040094e5
	mov      r1, r5                   ; 02096744 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 02096748 1c0090e5
	add      r0, r0, #0x700           ; 0209674C 070c80e2
	strh     r5, [r0, #0xc4]          ; 02096750 b45cc0e1
	ldr      r0, [r4, #4]             ; 02096754 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096758 1c0090e5
	bl       UiObjSetFlag2            ; 0209675C 80d000eb
	ldr      r0, [r4, #4]             ; 02096760 040094e5
	mov      r1, r5                   ; 02096764 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 02096768 1c0090e5
	add      r0, r0, #4               ; 0209676C 040080e2
	bl       UiObjSetFlag2            ; 02096770 7bd000eb
	ldr      r0, [r4, #4]             ; 02096774 040094e5
	mov      r1, r5                   ; 02096778 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 0209677C 1c0090e5
	add      r0, r0, #8               ; 02096780 080080e2
	bl       UiObjSetFlag2            ; 02096784 76d000eb
	ldr      r0, [r4, #4]             ; 02096788 040094e5
	ldr      r2, [r0, #0x1c]          ; 0209678C 1c2090e5
	add      r0, r2, #0x700           ; 02096790 070c82e2
	ldrsh    r0, [r0, #0xba]          ; 02096794 fa0bd0e1
	cmp      r0, #0x12c               ; 02096798 4b0f50e3
	blt      .loc_02096854            ; 0209679C 2c0000ba
	ldr      r0, [sp, #0xc]           ; 020967A0 0c009de5
	ldr      r4, [pc, #0x18]          ; 020967A4 18409fe5
	cmp      r0, #6                   ; 020967A8 060050e3
	ble      .loc_02096854            ; 020967AC 280000da
	ldrsh    r0, [r2, #0xc2]          ; 020967B0 f20cd2e1
	cmp      r0, #0                   ; 020967B4 000050e3
	bne      .loc_020967D4            ; 020967B8 0500001a
	mov      r1, r5                   ; 020967BC 0510a0e1
	b        .loc_020967D8            ; 020967C0 040000ea
	.word    0x0223275C          ; 020967C4
	; func pointer -> Sub_0209770C
	.word    0x0209770C          ; 020967C8
	.word    0x964FDA6D          ; 020967CC
	.word    0x00007E65          ; 020967D0
.loc_020967D4:
	mov      r1, r8                   ; 020967D4 0810a0e1
.loc_020967D8:
	add      r0, r2, #4               ; 020967D8 040082e2
	bl       UiObjSetFlag2            ; 020967DC 60d000eb
	ldr      r0, [r4, #4]             ; 020967E0 040094e5
	ldr      r1, [r0, #0x1c]          ; 020967E4 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 020967E8 f20cd1e1
	cmp      r0, r7                   ; 020967EC 070050e1
	add      r0, r1, #8               ; 020967F0 080081e2
	bge      .loc_02096800            ; 020967F4 010000aa
	mov      r1, #1                   ; 020967F8 0110a0e3
	b        .loc_02096804            ; 020967FC 000000ea
.loc_02096800:
	mov      r1, #0                   ; 02096800 0010a0e3
.loc_02096804:
	bl       UiObjSetFlag2            ; 02096804 56d000eb
	ldr      r1, [r4, #4]             ; 02096808 041094e5
	mov      r0, #0x6d                ; 0209680C 6d00a0e3
	ldr      r5, [r1, #0x1c]          ; 02096810 1c5091e5
	mov      r1, r7                   ; 02096814 0710a0e1
	ldrsh    r2, [r5, #0xc2]          ; 02096818 f22cd5e1
	smulbb   r0, r2, r0               ; 0209681C 820060e1
	bl       MathSdivSoft             ; 02096820 d035feeb
	ldrsh    r1, [r5, #0xbe]          ; 02096824 fe1bd5e1
	mov      r2, r0                   ; 02096828 0020a0e1
	mov      r0, r5                   ; 0209682C 0500a0e1
	lsl      r1, r1, #3               ; 02096830 8111a0e1
	add      r1, r1, #9               ; 02096834 091081e2
	add      r2, r1, r2               ; 02096838 022081e0
	mov      r1, #0xeb                ; 0209683C eb10a0e3
	bl       Sub_020CA8EC             ; 02096840 29d000eb
	ldr      r0, [r4, #4]             ; 02096844 040094e5
	mov      r1, #1                   ; 02096848 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 0209684C 1c0090e5
	bl       UiObjSetFlag2            ; 02096850 43d000eb
.loc_02096854:
	ldr      r4, [pc, #-0x98]         ; 02096854 98401fe5
	mov      r6, #3                   ; 02096858 0360a0e3
	ldr      r0, [r4, #4]             ; 0209685C 040094e5
	mov      r5, #0                   ; 02096860 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 02096864 1c0090e5
	ldr      r0, [r0, #0x9c]          ; 02096868 9c0090e5
	cmp      r0, #0                   ; 0209686C 000050e3
	beq      .loc_02096878            ; 02096870 0000000a
	blx      r0                       ; 02096874 30ff2fe1
.loc_02096878:
	ldr      r0, [r4, #4]             ; 02096878 040094e5
	ldr      r2, [r0, #0x1c]          ; 0209687C 1c2090e5
	add      r0, r2, #0x700           ; 02096880 070c82e2
	ldrsh    r1, [r0, #0xc8]          ; 02096884 f81cd0e1
	ldrsh    r0, [r2, #0xba]          ; 02096888 fa0bd2e1
	cmp      r1, r0                   ; 0209688C 000051e1
	beq      .loc_020968AC            ; 02096890 0500000a
	bl       Sub_02093A80             ; 02096894 79f4ffeb
	ldr      r0, [r4, #4]             ; 02096898 040094e5
	ldr      r0, [r0, #0x1c]          ; 0209689C 1c0090e5
	ldrsh    r1, [r0, #0xba]          ; 020968A0 fa1bd0e1
	add      r0, r0, #0x700           ; 020968A4 070c80e2
	strh     r1, [r0, #0xc8]          ; 020968A8 b81cc0e1
.loc_020968AC:
	ldr      r0, [sp, #0xc]           ; 020968AC 0c009de5
	cmp      r0, #0                   ; 020968B0 000050e3
	bne      .loc_020969A8            ; 020968B4 3b00001a
	mov      r5, #0                   ; 020968B8 0050a0e3
.loc_020968BC:
	ldr      r1, [r4, #4]             ; 020968BC 041094e5
	mov      r0, #0x50                ; 020968C0 5000a0e3
	smulbb   r0, r5, r0               ; 020968C4 850060e1
	ldr      r1, [r1, #0x1c]          ; 020968C8 1c1091e5
	tst      r5, #1                   ; 020968CC 010015e3
	add      r2, r1, r0               ; 020968D0 002081e0
	mov      r1, #1                   ; 020968D4 0110a0e3
	strb     r1, [r2, #0x101]         ; 020968D8 0111c2e5
	ldrne    r1, [r4, #4]             ; 020968DC 04109415
	ldrne    r1, [r1, #0x1c]          ; 020968E0 1c109115
	addne    r1, r1, r0               ; 020968E4 00108110
	strbne   r6, [r1, #0x101]         ; 020968E8 0161c115
	ldr      r1, [r4, #4]             ; 020968EC 041094e5
	ldr      r1, [r1, #0x1c]          ; 020968F0 1c1091e5
	add      r1, r1, #0xe0            ; 020968F4 e01081e2
	add      r0, r1, r0               ; 020968F8 000081e0
	bl       CanvasClear              ; 020968FC 73caffeb
	add      r0, r5, #1               ; 02096900 010085e2
	lsl      r0, r0, #0x10            ; 02096904 0008a0e1
	asr      r5, r0, #0x10            ; 02096908 4058a0e1
	cmp      r5, #6                   ; 0209690C 060055e3
	blt      .loc_020968BC            ; 02096910 e9ffffba
	ldr      r0, [r4, #4]             ; 02096914 040094e5
	mvn      r5, #0                   ; 02096918 0050e0e3
	ldr      r1, [r0, #0x1c]          ; 0209691C 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02096920 c80091e5
	tst      r0, #0x1000              ; 02096924 010a10e3
	beq      .loc_02096968            ; 02096928 0e00000a
	ldr      r6, [r1, #0xd4]          ; 0209692C d46091e5
	mov      r0, r6                   ; 02096930 0600a0e1
	bl       Memcpy_0201AD98          ; 02096934 1711feeb
	ldr      r1, [r4, #4]             ; 02096938 041094e5
	mov      r2, #0                   ; 0209693C 0020a0e3
	ldr      r4, [r1, #0x1c]          ; 02096940 1c4091e5
	lsl      r0, r0, #1               ; 02096944 8000a0e1
	rsb      r1, r0, #0x70            ; 02096948 701060e2
	stm      sp, {r5, r6}             ; 0209694C 60008de8
	mov      r3, r2                   ; 02096950 0230a0e1
	add      r0, r4, #0x180           ; 02096954 060d84e2
.loc_02096958:
	bl       CanvasDrawText           ; 02096958 47caffeb
	add      r0, r4, #0x180           ; 0209695C 060d84e2
	bl       CanvasUpload             ; 02096960 4fcaffeb
	b        .loc_02096D68            ; 02096964 ff0000ea
.loc_02096968:
	add      r6, sp, #0x52            ; 02096968 52608de2
	mov      r5, #7                   ; 0209696C 0750a0e3
	mov      r1, r6                   ; 02096970 0610a0e1
	mov      r2, r5                   ; 02096974 0520a0e1
	mov      r0, #0x4c                ; 02096978 4c00a0e3
	bl       MsgCopyStringPack1       ; 0209697C fcd200eb
	ldr      r0, [r4, #4]             ; 02096980 040094e5
	mov      r2, #0                   ; 02096984 0020a0e3
	ldr      r4, [r0, #0x1c]          ; 02096988 1c4090e5
	sub      r0, r5, #8               ; 0209698C 080045e2
	str      r0, [sp]                 ; 02096990 00008de5
	mov      r3, r2                   ; 02096994 0230a0e1
	add      r0, r4, #0x180           ; 02096998 060d84e2
	mov      r1, #0x30                ; 0209699C 3010a0e3
	str      r6, [sp, #4]             ; 020969A0 04608de5
	b        .loc_02096958            ; 020969A4 ebffffea
.loc_020969A8:
	ldr      r0, [sp, #8]             ; 020969A8 08009de5
	mov      sl, #0                   ; 020969AC 00a0a0e3
	cmp      r0, #0                   ; 020969B0 000050e3
	ble      .loc_02096D68            ; 020969B4 eb0000da
.loc_020969B8:
	mov      r0, #0x50                ; 020969B8 5000a0e3
	mul      sb, sl, r0               ; 020969BC 9a0009e0
	ldr      r0, [r4, #4]             ; 020969C0 040094e5
	ands     r6, sl, #1               ; 020969C4 01601ae2
	ldr      r0, [r0, #0x1c]          ; 020969C8 1c0090e5
	add      r1, r0, sb               ; 020969CC 091080e0
	mov      r0, #1                   ; 020969D0 0100a0e3
	strb     r0, [r1, #0x101]         ; 020969D4 0101c1e5
	ldrne    r0, [r4, #4]             ; 020969D8 04009415
	movne    r1, #3                   ; 020969DC 0310a013
	ldrne    r0, [r0, #0x1c]          ; 020969E0 1c009015
	addne    r0, r0, sb               ; 020969E4 09008010
	strbne   r1, [r0, #0x101]         ; 020969E8 0111c015
	ldr      r0, [r4, #4]             ; 020969EC 040094e5
	ldr      r1, [r0, #0x1c]          ; 020969F0 1c1090e5
	ldrsh    r0, [r1, #0xc0]          ; 020969F4 f00cd1e1
	cmp      sl, r0                   ; 020969F8 00005ae1
	addeq    r1, r1, sb               ; 020969FC 09108100
	moveq    r0, #2                   ; 02096A00 0200a003
	strbeq   r0, [r1, #0x101]         ; 02096A04 0101c105
	ldr      r0, [r4, #4]             ; 02096A08 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096A0C 1c0090e5
	add      r0, r0, #0xe0            ; 02096A10 e00080e2
	add      r0, r0, sb               ; 02096A14 090080e0
	bl       CanvasClear              ; 02096A18 2ccaffeb
	ldr      r0, [r4, #4]             ; 02096A1C 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096A20 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02096A24 c80091e5
	tst      r0, #0x8000              ; 02096A28 020910e3
	beq      .loc_02096CB8            ; 02096A2C a100000a
	mov      r0, #0x50                ; 02096A30 5000a0e3
	mul      r8, sl, r0               ; 02096A34 9a0008e0
	add      r0, r1, r8               ; 02096A38 080081e0
	mov      r1, #1                   ; 02096A3C 0110a0e3
	strb     r1, [r0, #0x2e1]         ; 02096A40 e112c0e5
	ldr      r0, [r4, #4]             ; 02096A44 040094e5
	cmp      r6, #0                   ; 02096A48 000056e3
	ldr      r0, [r0, #0x1c]          ; 02096A4C 1c0090e5
	add      r0, r0, r8               ; 02096A50 080080e0
	strb     r1, [r0, #0x4c1]         ; 02096A54 c114c0e5
	beq      .loc_02096A80            ; 02096A58 0800000a
	ldr      r0, [r4, #4]             ; 02096A5C 040094e5
	mov      r1, #3                   ; 02096A60 0310a0e3
	ldr      r0, [r0, #0x1c]          ; 02096A64 1c0090e5
	add      r0, r0, r8               ; 02096A68 080080e0
	strb     r1, [r0, #0x2e1]         ; 02096A6C e112c0e5
	ldr      r0, [r4, #4]             ; 02096A70 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096A74 1c0090e5
	add      r0, r0, r8               ; 02096A78 080080e0
	strb     r1, [r0, #0x4c1]         ; 02096A7C c114c0e5
.loc_02096A80:
	ldr      r0, [r4, #4]             ; 02096A80 040094e5
	mov      r1, #2                   ; 02096A84 0210a0e3
	ldr      r2, [r0, #0x1c]          ; 02096A88 1c2090e5
	ldrsh    r0, [r2, #0xc0]          ; 02096A8C f00cd2e1
	cmp      sl, r0                   ; 02096A90 00005ae1
	bne      .loc_02096AB0            ; 02096A94 0500001a
	add      r0, r2, r8               ; 02096A98 080082e0
	strb     r1, [r0, #0x2e1]         ; 02096A9C e112c0e5
	ldr      r0, [r4, #4]             ; 02096AA0 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096AA4 1c0090e5
	add      r0, r0, r8               ; 02096AA8 080080e0
	strb     r1, [r0, #0x4c1]         ; 02096AAC c114c0e5
.loc_02096AB0:
	add      r1, sl, #6               ; 02096AB0 06108ae2
	mov      fp, #0x50                ; 02096AB4 50b0a0e3
	ldr      r0, [r4, #4]             ; 02096AB8 040094e5
	mul      r6, r1, fp               ; 02096ABC 910b06e0
	ldr      r0, [r0, #0x1c]          ; 02096AC0 1c0090e5
	add      r0, r0, #0xe0            ; 02096AC4 e00080e2
	add      r0, r0, r6               ; 02096AC8 060080e0
	bl       CanvasClear              ; 02096ACC ffc9ffeb
	add      r0, sl, #0xc             ; 02096AD0 0c008ae2
	mul      r7, r0, fp               ; 02096AD4 900b07e0
	ldr      r0, [r4, #4]             ; 02096AD8 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096ADC 1c0090e5
	add      r0, r0, #0xe0            ; 02096AE0 e00080e2
	add      r0, r0, r7               ; 02096AE4 070080e0
	bl       CanvasClear              ; 02096AE8 f8c9ffeb
	ldr      r0, [r4, #4]             ; 02096AEC 040094e5
	ldr      r3, [r0, #0x1c]          ; 02096AF0 1c3090e5
	add      r1, r3, sl, lsl #5       ; 02096AF4 8a1283e0
	ldr      r0, [r1, #0x6dc]         ; 02096AF8 dc0691e5
	cmp      r0, #0                   ; 02096AFC 000050e3
	beq      .loc_02096B5C            ; 02096B00 1500000a
	add      r0, r1, #0x600           ; 02096B04 060c81e2
	ldrsb    r2, [r0, #0xd8]          ; 02096B08 d82dd0e1
	add      r1, r3, r8               ; 02096B0C 081083e0
	sub      r0, fp, #0x51            ; 02096B10 51004be2
	lsl      r2, r2, #2               ; 02096B14 0221a0e1
	add      r2, r2, #4               ; 02096B18 042082e2
	strb     r2, [r1, #0x2e0]         ; 02096B1C e022c1e5
	ldr      r1, [r4, #4]             ; 02096B20 041094e5
	mov      r2, #0                   ; 02096B24 0020a0e3
	ldr      r1, [r1, #0x1c]          ; 02096B28 1c1091e5
	mov      r3, r2                   ; 02096B2C 0230a0e1
	str      r0, [sp]                 ; 02096B30 00008de5
	add      fp, r1, #0xe0            ; 02096B34 e0b081e2
	add      r0, r1, sl, lsl #5       ; 02096B38 8a0281e0
	ldr      r1, [r0, #0x6dc]         ; 02096B3C dc1690e5
	add      r0, r0, #0x600           ; 02096B40 060c80e2
	str      r1, [sp, #4]             ; 02096B44 04108de5
	ldrsh    r1, [r0, #0xd0]          ; 02096B48 f01dd0e1
	add      r0, fp, r6               ; 02096B4C 06008be0
	bl       CanvasDrawText           ; 02096B50 c9c9ffeb
	add      r0, fp, r6               ; 02096B54 06008be0
	bl       CanvasUpload             ; 02096B58 d1c9ffeb
.loc_02096B5C:
	ldr      r2, [pc, #-0x3a0]        ; 02096B5C a0231fe5
	mvn      r3, #0                   ; 02096B60 0030e0e3
	ldr      r0, [r2, #4]             ; 02096B64 040092e5
	ldr      r0, [r0, #0x1c]          ; 02096B68 1c0090e5
	ldrsh    r1, [r0, #0xc4]          ; 02096B6C f41cd0e1
	cmp      r1, #3                   ; 02096B70 030051e3
	bne      .loc_02096BB0            ; 02096B74 0d00001a
	add      r1, r0, sl, lsl #5       ; 02096B78 8a1280e0
	add      r1, r1, #0x600           ; 02096B7C 061c81e2
	ldrsb    r6, [r1, #0xec]          ; 02096B80 dc6ed1e1
	cmp      r6, #0x1f                ; 02096B84 1f0056e3
	blt      .loc_02096BB0            ; 02096B88 080000ba
	; ptr 0x02152980
	ldr      r2, [pc, #0xb5c]         ; 02096B8C 5c2b9fe5
	str      r3, [sp]                 ; 02096B90 00308de5
	str      r2, [sp, #4]             ; 02096B94 04208de5
	add      r6, r0, #0xe0            ; 02096B98 e06080e2
	ldrsh    r1, [r1, #0xd2]          ; 02096B9C f21dd1e1
	add      r0, r6, r7               ; 02096BA0 070086e0
	mov      r2, #8                   ; 02096BA4 0820a0e3
	mov      r3, #0                   ; 02096BA8 0030a0e3
	b        .loc_02096C0C            ; 02096BAC 160000ea
.loc_02096BB0:
	add      r3, r0, sl, lsl #5       ; 02096BB0 8a3280e0
	ldr      r1, [r3, #0x6e0]         ; 02096BB4 e01693e5
	cmp      r1, #0                   ; 02096BB8 000051e3
	beq      .loc_02096C18            ; 02096BBC 1500000a
	add      r1, r0, r8               ; 02096BC0 081080e0
	add      r0, r3, #0x600           ; 02096BC4 060c83e2
	ldrsb    r3, [r0, #0xd9]          ; 02096BC8 d93dd0e1
	mvn      r0, #0                   ; 02096BCC 0000e0e3
	lsl      r3, r3, #2               ; 02096BD0 0331a0e1
	add      r3, r3, #4               ; 02096BD4 043083e2
	strb     r3, [r1, #0x4c0]         ; 02096BD8 c034c1e5
	ldr      r1, [r2, #4]             ; 02096BDC 041092e5
	mov      r2, #8                   ; 02096BE0 0820a0e3
	ldr      r1, [r1, #0x1c]          ; 02096BE4 1c1091e5
	mov      r3, #0                   ; 02096BE8 0030a0e3
	str      r0, [sp]                 ; 02096BEC 00008de5
	add      r0, r1, sl, lsl #5       ; 02096BF0 8a0281e0
	add      r6, r1, #0xe0            ; 02096BF4 e06081e2
	ldr      r1, [r0, #0x6e0]         ; 02096BF8 e01690e5
	add      r0, r0, #0x600           ; 02096BFC 060c80e2
	str      r1, [sp, #4]             ; 02096C00 04108de5
	ldrsh    r1, [r0, #0xd2]          ; 02096C04 f21dd0e1
	add      r0, r6, r7               ; 02096C08 070086e0
.loc_02096C0C:
	bl       CanvasDrawText           ; 02096C0C 9ac9ffeb
	add      r0, r6, r7               ; 02096C10 070086e0
	bl       CanvasUpload             ; 02096C14 a2c9ffeb
.loc_02096C18:
	ldr      fp, [pc, #-0x45c]        ; 02096C18 5cb41fe5
	mvn      r6, #0                   ; 02096C1C 0060e0e3
	mov      r8, #2                   ; 02096C20 0280a0e3
.loc_02096C24:
	ldr      r0, [fp, #4]             ; 02096C24 04009be5
	ldr      r0, [r0, #0x1c]          ; 02096C28 1c0090e5
	add      r2, r0, sl, lsl #5       ; 02096C2C 8a2280e0
	add      r1, r2, r8, lsl #2       ; 02096C30 081182e0
	ldr      r1, [r1, #0x6dc]         ; 02096C34 dc1691e5
	cmp      r1, #0                   ; 02096C38 000051e3
	beq      .loc_02096CA0            ; 02096C3C 1700000a
	add      r1, r8, r2               ; 02096C40 021088e0
	add      r1, r1, #0x600           ; 02096C44 061c81e2
	ldrsb    r1, [r1, #0xd8]          ; 02096C48 d81dd1e1
	mov      r2, #0                   ; 02096C4C 0020a0e3
	add      r0, sb, r0               ; 02096C50 000089e0
	lsl      r1, r1, #1               ; 02096C54 8110a0e1
	add      r1, r1, #7               ; 02096C58 071081e2
	strb     r1, [r0, #0x100]         ; 02096C5C 0011c0e5
	ldr      r0, [fp, #4]             ; 02096C60 04009be5
	mov      r3, r2                   ; 02096C64 0230a0e1
	ldr      r0, [r0, #0x1c]          ; 02096C68 1c0090e5
	add      ip, r0, sl, lsl #5       ; 02096C6C 8ac280e0
	add      r7, r0, #0xe0            ; 02096C70 e07080e2
	str      r6, [sp]                 ; 02096C74 00608de5
	add      r0, ip, r8, lsl #2       ; 02096C78 08018ce0
	ldr      r1, [r0, #0x6dc]         ; 02096C7C dc1690e5
	add      r0, ip, r8, lsl #1       ; 02096C80 88008ce0
	add      r0, r0, #0x600           ; 02096C84 060c80e2
	str      r1, [sp, #4]             ; 02096C88 04108de5
	ldrsh    r1, [r0, #0xd0]          ; 02096C8C f01dd0e1
	add      r0, r7, sb               ; 02096C90 090087e0
	bl       CanvasDrawText           ; 02096C94 78c9ffeb
	add      r0, r7, sb               ; 02096C98 090087e0
	bl       CanvasUpload             ; 02096C9C 80c9ffeb
.loc_02096CA0:
	add      r0, r8, #1               ; 02096CA0 010088e2
	lsl      r0, r0, #0x10            ; 02096CA4 0008a0e1
	asr      r8, r0, #0x10            ; 02096CA8 4088a0e1
	cmp      r8, #4                   ; 02096CAC 040058e3
	blt      .loc_02096C24            ; 02096CB0 dbffffba
	b        .loc_02096D50            ; 02096CB4 250000ea
.loc_02096CB8:
	mvn      r6, #0                   ; 02096CB8 0060e0e3
	mov      r8, #0                   ; 02096CBC 0080a0e3
.loc_02096CC0:
	ldr      r0, [r4, #4]             ; 02096CC0 040094e5
	ldr      r2, [r0, #0x1c]          ; 02096CC4 1c2090e5
	add      r1, r2, sl, lsl #5       ; 02096CC8 8a1282e0
	add      r0, r1, r8, lsl #2       ; 02096CCC 080181e0
	ldr      r0, [r0, #0x6dc]         ; 02096CD0 dc0690e5
	cmp      r0, #0                   ; 02096CD4 000050e3
	beq      .loc_02096D3C            ; 02096CD8 1700000a
	add      r0, r8, r1               ; 02096CDC 010088e0
	add      r0, r0, #0x600           ; 02096CE0 060c80e2
	ldrsb    r1, [r0, #0xd8]          ; 02096CE4 d81dd0e1
	add      r0, sb, r2               ; 02096CE8 020089e0
	mov      r2, r5                   ; 02096CEC 0520a0e1
	lsl      r1, r1, #1               ; 02096CF0 8110a0e1
	add      r1, r1, #7               ; 02096CF4 071081e2
	strb     r1, [r0, #0x100]         ; 02096CF8 0011c0e5
	ldr      r0, [r4, #4]             ; 02096CFC 040094e5
	mov      r3, r5                   ; 02096D00 0530a0e1
	ldr      r0, [r0, #0x1c]          ; 02096D04 1c0090e5
	str      r6, [sp]                 ; 02096D08 00608de5
	add      r7, r0, #0xe0            ; 02096D0C e07080e2
	add      fp, r0, sl, lsl #5       ; 02096D10 8ab280e0
	add      r0, fp, r8, lsl #2       ; 02096D14 08018be0
	ldr      r1, [r0, #0x6dc]         ; 02096D18 dc1690e5
	add      r0, fp, r8, lsl #1       ; 02096D1C 88008be0
	str      r1, [sp, #4]             ; 02096D20 04108de5
	add      r0, r0, #0x600           ; 02096D24 060c80e2
	ldrsh    r1, [r0, #0xd0]          ; 02096D28 f01dd0e1
	add      r0, r7, sb               ; 02096D2C 090087e0
	bl       CanvasDrawText           ; 02096D30 51c9ffeb
	add      r0, r7, sb               ; 02096D34 090087e0
	bl       CanvasUpload             ; 02096D38 59c9ffeb
.loc_02096D3C:
	add      r0, r8, #1               ; 02096D3C 010088e2
	lsl      r0, r0, #0x10            ; 02096D40 0008a0e1
	asr      r8, r0, #0x10            ; 02096D44 4088a0e1
	cmp      r8, #4                   ; 02096D48 040058e3
	blt      .loc_02096CC0            ; 02096D4C dbffffba
.loc_02096D50:
	add      r0, sl, #1               ; 02096D50 01008ae2
	lsl      r1, r0, #0x10            ; 02096D54 0018a0e1
	ldr      r0, [sp, #8]             ; 02096D58 08009de5
	asr      sl, r1, #0x10            ; 02096D5C 41a8a0e1
	cmp      r0, r1, asr #16          ; 02096D60 410850e1
	bgt      .loc_020969B8            ; 02096D64 13ffffca
.loc_02096D68:
	ldr      r7, [pc, #-0x5ac]        ; 02096D68 ac751fe5
	mov      r5, #3                   ; 02096D6C 0350a0e3
	ldr      r0, [r7, #4]             ; 02096D70 040097e5
	mvn      r8, #0                   ; 02096D74 0080e0e3
	ldr      r1, [r0, #0x1c]          ; 02096D78 1c1090e5
	mov      sl, #1                   ; 02096D7C 01a0a0e3
	ldr      r0, [r1, #0xc8]          ; 02096D80 c80091e5
	mov      r4, #0                   ; 02096D84 0040a0e3
	tst      r0, #0x2000              ; 02096D88 020a10e3
	beq      .loc_02096EE0            ; 02096D8C 5300000a
	add      r0, r1, #0x680           ; 02096D90 1a0d81e2
	bl       CanvasClear              ; 02096D94 4dc9ffeb
	ldr      r0, [sp, #0xc]           ; 02096D98 0c009de5
	cmp      r0, #0                   ; 02096D9C 000050e3
	ldr      r0, [r7, #4]             ; 02096DA0 040097e5
	bne      .loc_02096E18            ; 02096DA4 1b00001a
	ldr      r0, [r0, #0x1c]          ; 02096DA8 1c0090e5
	add      r0, r0, #0x700           ; 02096DAC 070c80e2
	ldrsh    r0, [r0, #0xca]          ; 02096DB0 fa0cd0e1
	cmp      r0, r8                   ; 02096DB4 080050e1
	beq      .loc_02096DE4            ; 02096DB8 0900000a
	add      r6, sp, #0x22            ; 02096DBC 22608de2
	mov      r3, r6                   ; 02096DC0 0630a0e1
	asr      r1, r0, #0x1f            ; 02096DC4 c01fa0e1
	mov      r2, #2                   ; 02096DC8 0220a0e3
	str      r4, [sp]                 ; 02096DCC 00408de5
	bl       NumberToText             ; 02096DD0 f83800eb
	add      r0, sp, #0x42            ; 02096DD4 42008de2
	mov      r2, r6                   ; 02096DD8 0620a0e1
	; ptr 0x02152984
	ldr      r1, [pc, #0x910]         ; 02096DDC 10199fe5
	b        .loc_02096DEC            ; 02096DE0 010000ea
.loc_02096DE4:
	; ptr 0x02152990
	ldr      r1, [pc, #0x90c]         ; 02096DE4 0c199fe5
	add      r0, sp, #0x42            ; 02096DE8 42008de2
.loc_02096DEC:
	bl       Sprintf                  ; 02096DEC 6e1efeeb
	ldr      r0, [r7, #4]             ; 02096DF0 040097e5
	mov      r1, #0                   ; 02096DF4 0010a0e3
	ldr      sb, [r0, #0x1c]          ; 02096DF8 1c9090e5
	add      r6, sp, #0x42            ; 02096DFC 42608de2
	str      r8, [sp]                 ; 02096E00 00808de5
	mov      r2, r1                   ; 02096E04 0120a0e1
	mov      r3, r1                   ; 02096E08 0130a0e1
	add      r0, sb, #0x680           ; 02096E0C 1a0d89e2
	str      r6, [sp, #4]             ; 02096E10 04608de5
	b        .loc_02096ED4            ; 02096E14 2e0000ea
.loc_02096E18:
	ldr      r2, [r0, #0x1c]          ; 02096E18 1c2090e5
	add      r3, sp, #0x2a            ; 02096E1C 2a308de2
	add      r0, r2, #0x700           ; 02096E20 070c82e2
	ldrsh    r0, [r0, #0xcc]          ; 02096E24 fc0cd0e1
	cmp      r0, r8                   ; 02096E28 080050e1
	beq      .loc_02096E40            ; 02096E2C 0300000a
	asr      r1, r0, #0x1f            ; 02096E30 c01fa0e1
	str      r4, [sp]                 ; 02096E34 00408de5
	mov      r2, #2                   ; 02096E38 0220a0e3
	b        .loc_02096E5C            ; 02096E3C 060000ea
.loc_02096E40:
	str      r4, [sp]                 ; 02096E40 00408de5
	ldrsh    r1, [r2, #0xc2]          ; 02096E44 f21cd2e1
	ldrsh    r0, [r2, #0xc0]          ; 02096E48 f00cd2e1
	mov      r2, #2                   ; 02096E4C 0220a0e3
	add      r0, r1, r0               ; 02096E50 000081e0
	add      r0, r0, #1               ; 02096E54 010080e2
	asr      r1, r0, #0x1f            ; 02096E58 c01fa0e1
.loc_02096E5C:
	bl       NumberToText             ; 02096E5C d53800eb
	ldr      r0, [r7, #4]             ; 02096E60 040097e5
	add      r3, sp, #0x22            ; 02096E64 22308de2
	ldr      r1, [r0, #0x1c]          ; 02096E68 1c1090e5
	mov      r2, #2                   ; 02096E6C 0220a0e3
	add      r0, r1, #0x700           ; 02096E70 070c81e2
	ldrsh    r0, [r0, #0xca]          ; 02096E74 fa0cd0e1
	cmp      r0, r8                   ; 02096E78 080050e1
	beq      .loc_02096E8C            ; 02096E7C 0200000a
	asr      r1, r0, #0x1f            ; 02096E80 c01fa0e1
	str      r4, [sp]                 ; 02096E84 00408de5
	b        .loc_02096E98            ; 02096E88 020000ea
.loc_02096E8C:
	str      r4, [sp]                 ; 02096E8C 00408de5
	ldrsh    r0, [r1, #0xba]          ; 02096E90 fa0bd1e1
	asr      r1, r0, #0x1f            ; 02096E94 c01fa0e1
.loc_02096E98:
	bl       NumberToText             ; 02096E98 c63800eb
	add      r6, sp, #0x42            ; 02096E9C 42608de2
	; ptr 0x0215299C
	ldr      r1, [pc, #0x854]         ; 02096EA0 54189fe5
	add      r2, sp, #0x2a            ; 02096EA4 2a208de2
	add      r3, sp, #0x22            ; 02096EA8 22308de2
	mov      r0, r6                   ; 02096EAC 0600a0e1
	bl       Sprintf                  ; 02096EB0 3d1efeeb
	mov      r1, #0                   ; 02096EB4 0010a0e3
	ldr      r0, [r7, #4]             ; 02096EB8 040097e5
	mov      r2, r1                   ; 02096EBC 0120a0e1
	ldr      sb, [r0, #0x1c]          ; 02096EC0 1c9090e5
	mov      r3, r1                   ; 02096EC4 0130a0e1
	str      r8, [sp]                 ; 02096EC8 00808de5
	str      r6, [sp, #4]             ; 02096ECC 04608de5
	add      r0, sb, #0x680           ; 02096ED0 1a0d89e2
.loc_02096ED4:
	bl       CanvasDrawText           ; 02096ED4 e8c8ffeb
	add      r0, sb, #0x680           ; 02096ED8 1a0d89e2
	bl       CanvasUpload             ; 02096EDC f0c8ffeb
.loc_02096EE0:
	ldr      r0, [r7, #4]             ; 02096EE0 040097e5
	ldr      r1, [r0, #0x1c]          ; 02096EE4 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02096EE8 c80091e5
	tst      r0, #0x4000              ; 02096EEC 010910e3
	beq      .loc_02097030            ; 02096EF0 4e00000a
	add      r0, r1, #0x680           ; 02096EF4 1a0d81e2
	bl       CanvasClear              ; 02096EF8 f4c8ffeb
	ldr      r0, [sp, #0xc]           ; 02096EFC 0c009de5
	cmp      r0, #0                   ; 02096F00 000050e3
	ldr      r0, [r7, #4]             ; 02096F04 040097e5
	ldr      r0, [r0, #0x1c]          ; 02096F08 1c0090e5
	bne      .loc_02096F84            ; 02096F0C 1c00001a
	add      r0, r0, #0x700           ; 02096F10 070c80e2
	ldrsh    r0, [r0, #0xca]          ; 02096F14 fa0cd0e1
	cmp      r0, r8                   ; 02096F18 080050e1
	beq      .loc_02096F48            ; 02096F1C 0900000a
	add      r5, sp, #0x12            ; 02096F20 12508de2
	mov      r3, r5                   ; 02096F24 0530a0e1
	asr      r1, r0, #0x1f            ; 02096F28 c01fa0e1
	mov      r2, #3                   ; 02096F2C 0320a0e3
	str      r4, [sp]                 ; 02096F30 00408de5
	bl       NumberToText             ; 02096F34 9f3800eb
	add      r0, sp, #0x32            ; 02096F38 32008de2
	; ptr 0x021529A4
	ldr      r1, [pc, #0x7bc]         ; 02096F3C bc179fe5
	mov      r2, r5                   ; 02096F40 0520a0e1
	b        .loc_02096F50            ; 02096F44 010000ea
.loc_02096F48:
	; ptr 0x021529B0
	ldr      r1, [pc, #0x7b4]         ; 02096F48 b4179fe5
	add      r0, sp, #0x32            ; 02096F4C 32008de2
.loc_02096F50:
	bl       Sprintf                  ; 02096F50 151efeeb
	ldr      r0, [r7, #4]             ; 02096F54 040097e5
	mov      r1, #0                   ; 02096F58 0010a0e3
	ldr      r6, [r0, #0x1c]          ; 02096F5C 1c6090e5
	add      r5, sp, #0x32            ; 02096F60 32508de2
	str      r8, [sp]                 ; 02096F64 00808de5
	mov      r2, r1                   ; 02096F68 0120a0e1
	mov      r3, r1                   ; 02096F6C 0130a0e1
	add      r0, r6, #0x680           ; 02096F70 1a0d86e2
	str      r5, [sp, #4]             ; 02096F74 04508de5
	bl       CanvasDrawText           ; 02096F78 bfc8ffeb
	add      r0, r6, #0x680           ; 02096F7C 1a0d86e2
	b        .loc_0209702C            ; 02096F80 290000ea
.loc_02096F84:
	str      r4, [sp]                 ; 02096F84 00408de5
	ldrsh    r1, [r0, #0xc2]          ; 02096F88 f21cd0e1
	ldrsh    r0, [r0, #0xc0]          ; 02096F8C f00cd0e1
	add      r3, sp, #0x1a            ; 02096F90 1a308de2
	mov      r2, r5                   ; 02096F94 0520a0e1
	add      r0, r1, r0               ; 02096F98 000081e0
	add      r0, r0, #1               ; 02096F9C 010080e2
	asr      r1, r0, #0x1f            ; 02096FA0 c01fa0e1
	bl       NumberToText             ; 02096FA4 833800eb
	ldr      r0, [r7, #4]             ; 02096FA8 040097e5
	sub      r1, r5, #4               ; 02096FAC 041045e2
	ldr      r2, [r0, #0x1c]          ; 02096FB0 1c2090e5
	add      r3, sp, #0x12            ; 02096FB4 12308de2
	add      r0, r2, #0x700           ; 02096FB8 070c82e2
	ldrsh    r0, [r0, #0xca]          ; 02096FBC fa0cd0e1
	cmp      r0, r1                   ; 02096FC0 010050e1
	beq      .loc_02096FD8            ; 02096FC4 0300000a
	mov      r2, r5                   ; 02096FC8 0520a0e1
	asr      r1, r0, #0x1f            ; 02096FCC c01fa0e1
	str      r4, [sp]                 ; 02096FD0 00408de5
	b        .loc_02096FE8            ; 02096FD4 030000ea
.loc_02096FD8:
	str      r4, [sp]                 ; 02096FD8 00408de5
	ldrsh    r0, [r2, #0xba]          ; 02096FDC fa0bd2e1
	mov      r2, r5                   ; 02096FE0 0520a0e1
	asr      r1, r0, #0x1f            ; 02096FE4 c01fa0e1
.loc_02096FE8:
	bl       NumberToText             ; 02096FE8 723800eb
	add      r6, sp, #0x32            ; 02096FEC 32608de2
	; ptr 0x021529C0
	ldr      r1, [pc, #0x710]         ; 02096FF0 10179fe5
	add      r2, sp, #0x1a            ; 02096FF4 1a208de2
	add      r3, sp, #0x12            ; 02096FF8 12308de2
	mov      r0, r6                   ; 02096FFC 0600a0e1
	bl       Sprintf                  ; 02097000 e91dfeeb
	mov      r1, #0                   ; 02097004 0010a0e3
	ldr      r0, [r7, #4]             ; 02097008 040097e5
	mov      r2, r1                   ; 0209700C 0120a0e1
	ldr      r5, [r0, #0x1c]          ; 02097010 1c5090e5
	mov      r3, r1                   ; 02097014 0130a0e1
	str      r8, [sp]                 ; 02097018 00808de5
	add      r0, r5, #0x680           ; 0209701C 1a0d85e2
	str      r6, [sp, #4]             ; 02097020 04608de5
	bl       CanvasDrawText           ; 02097024 94c8ffeb
	add      r0, r5, #0x680           ; 02097028 1a0d85e2
.loc_0209702C:
	bl       CanvasUpload             ; 0209702C 9cc8ffeb
.loc_02097030:
	mov      r8, #0                   ; 02097030 0080a0e3
	mov      r5, r8                   ; 02097034 0850a0e1
.loc_02097038:
	ldr      r1, [r7, #4]             ; 02097038 041097e5
	add      r0, r8, #3               ; 0209703C 030088e2
	ldr      r2, [r1, #0x1c]          ; 02097040 1c2091e5
	mov      r1, r5                   ; 02097044 0510a0e1
	add      r0, r2, r0, lsl #2       ; 02097048 000182e0
	mvn      r6, #0                   ; 0209704C 0060e0e3
	bl       UiObjSetFlag2            ; 02097050 43ce00eb
	ldr      r1, [r7, #4]             ; 02097054 041097e5
	add      r0, r8, #9               ; 02097058 090088e2
	ldr      r2, [r1, #0x1c]          ; 0209705C 1c2091e5
	mov      r1, r5                   ; 02097060 0510a0e1
	add      r0, r2, r0, lsl #2       ; 02097064 000182e0
	bl       UiObjSetFlag2            ; 02097068 3dce00eb
	ldr      r1, [r7, #4]             ; 0209706C 041097e5
	add      r0, r8, #0xf             ; 02097070 0f0088e2
	ldr      r2, [r1, #0x1c]          ; 02097074 1c2091e5
	mov      r1, r5                   ; 02097078 0510a0e1
	add      r0, r2, r0, lsl #2       ; 0209707C 000182e0
	bl       UiObjSetFlag2            ; 02097080 37ce00eb
	add      r0, r8, #1               ; 02097084 010088e2
	lsl      r0, r0, #0x10            ; 02097088 0008a0e1
	asr      r8, r0, #0x10            ; 0209708C 4088a0e1
	cmp      r8, #6                   ; 02097090 060058e3
	blt      .loc_02097038            ; 02097094 e7ffffba
	ldr      r0, [sp, #8]             ; 02097098 08009de5
	cmp      r0, #0                   ; 0209709C 000050e3
	ble      .loc_020976C0            ; 020970A0 860100da
	add      r8, sp, #0x7c            ; 020970A4 7c808de2
.loc_020970A8:
	ldr      r0, [r7, #4]             ; 020970A8 040097e5
	ldr      r2, [r0, #0x1c]          ; 020970AC 1c2090e5
	ldrsh    r0, [r2, #0xc4]          ; 020970B0 f40cd2e1
	cmp      r0, #0                   ; 020970B4 000050e3
	bne      .loc_0209713C            ; 020970B8 1f00001a
	add      r0, r2, r5, lsl #5       ; 020970BC 850282e0
	add      r0, r0, #0x600           ; 020970C0 060c80e2
	ldrsb    r1, [r0, #0xec]          ; 020970C4 dc1ed0e1
	cmp      r1, r6                   ; 020970C8 060051e1
	beq      .loc_02097640            ; 020970CC 5b01000a
	cmp      r1, #0xc                 ; 020970D0 0c0051e3
	bge      .loc_02097110            ; 020970D4 0d0000aa
	add      sb, r5, #3               ; 020970D8 039085e2
	add      r0, r2, sb, lsl #2       ; 020970DC 090182e0
	bl       Sub_020CA930             ; 020970E0 12ce00eb
	ldr      r0, [r7, #4]             ; 020970E4 040097e5
	mov      r1, sl                   ; 020970E8 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 020970EC 1c0090e5
	add      r0, r0, sb, lsl #2       ; 020970F0 090180e0
	bl       UiObjSetFlag2            ; 020970F4 1ace00eb
	ldr      r1, [r7, #4]             ; 020970F8 041097e5
	add      r0, r5, #9               ; 020970FC 090085e2
	ldr      r2, [r1, #0x1c]          ; 02097100 1c2091e5
	mov      r1, r4                   ; 02097104 0410a0e1
.loc_02097108:
	add      r0, r2, r0, lsl #2       ; 02097108 000182e0
.loc_0209710C:
	b        .loc_0209763C            ; 0209710C 4a0100ea
.loc_02097110:
	add      sb, r5, #9               ; 02097110 099085e2
	add      r0, r2, sb, lsl #2       ; 02097114 090182e0
	sub      r1, r1, #0xc             ; 02097118 0c1041e2
	bl       Sub_020CA930             ; 0209711C 03ce00eb
	ldr      r1, [r7, #4]             ; 02097120 041097e5
	add      r0, r5, #3               ; 02097124 030085e2
	ldr      r2, [r1, #0x1c]          ; 02097128 1c2091e5
	mov      r1, r4                   ; 0209712C 0410a0e1
	add      r0, r2, r0, lsl #2       ; 02097130 000182e0
	bl       UiObjSetFlag2            ; 02097134 0ace00eb
	b        .loc_02097228            ; 02097138 3a0000ea
.loc_0209713C:
	cmp      r0, #1                   ; 0209713C 010050e3
	bne      .loc_0209715C            ; 02097140 0500001a
	add      sb, r5, #3               ; 02097144 039085e2
	add      r0, r2, sb, lsl #2       ; 02097148 090182e0
	add      r1, r2, r5, lsl #5       ; 0209714C 851282e0
	add      r1, r1, #0x600           ; 02097150 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02097154 dc1ed1e1
	b        .loc_02097224            ; 02097158 310000ea
.loc_0209715C:
	cmp      r0, #2                   ; 0209715C 020050e3
	bne      .loc_0209723C            ; 02097160 3500001a
	add      r0, r5, #3               ; 02097164 030085e2
	add      r0, r2, r0, lsl #2       ; 02097168 000182e0
	mov      r1, r4                   ; 0209716C 0410a0e1
	bl       UiObjSetFlag2            ; 02097170 fbcd00eb
	ldr      r1, [r7, #4]             ; 02097174 041097e5
	add      r0, r5, #9               ; 02097178 090085e2
	ldr      r2, [r1, #0x1c]          ; 0209717C 1c2091e5
	mov      r1, r4                   ; 02097180 0410a0e1
	add      r0, r2, r0, lsl #2       ; 02097184 000182e0
	bl       UiObjSetFlag2            ; 02097188 f5cd00eb
	ldr      r1, [r7, #4]             ; 0209718C 041097e5
	add      r0, r5, #0xf             ; 02097190 0f0085e2
	ldr      r2, [r1, #0x1c]          ; 02097194 1c2091e5
	mov      r1, r4                   ; 02097198 0410a0e1
	add      r0, r2, r0, lsl #2       ; 0209719C 000182e0
	bl       UiObjSetFlag2            ; 020971A0 efcd00eb
	ldr      r0, [r7, #4]             ; 020971A4 040097e5
	ldr      r0, [r0, #0x1c]          ; 020971A8 1c0090e5
	add      r1, r0, r5, lsl #5       ; 020971AC 851280e0
	add      r1, r1, #0x600           ; 020971B0 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 020971B4 dc1ed1e1
	cmp      r1, r6                   ; 020971B8 060051e1
	beq      .loc_02097640            ; 020971BC 1f01000a
	sub      r2, r1, #1               ; 020971C0 012041e2
	cmp      r2, #0xc                 ; 020971C4 0c0052e3
	bge      .loc_020971D8            ; 020971C8 020000aa
	add      sb, r5, #3               ; 020971CC 039085e2
	add      r0, r0, sb, lsl #2       ; 020971D0 090180e0
	b        .loc_02097224            ; 020971D4 120000ea
.loc_020971D8:
	cmp      r1, #0x13                ; 020971D8 130051e3
	bge      .loc_020971F0            ; 020971DC 030000aa
	add      sb, r5, #9               ; 020971E0 099085e2
	add      r0, r0, sb, lsl #2       ; 020971E4 090180e0
	sub      r1, r1, #0xc             ; 020971E8 0c1041e2
	b        .loc_02097224            ; 020971EC 0c0000ea
.loc_020971F0:
	cmp      r1, #0x1d                ; 020971F0 1d0051e3
	bne      .loc_02097208            ; 020971F4 0300001a
	add      sb, r5, #0xf             ; 020971F8 0f9085e2
	add      r0, r0, sb, lsl #2       ; 020971FC 090180e0
	mov      r1, #0x24                ; 02097200 2410a0e3
	b        .loc_02097224            ; 02097204 060000ea
.loc_02097208:
	add      sb, r5, #0xf             ; 02097208 0f9085e2
	cmp      r1, #0x1c                ; 0209720C 1c0051e3
	add      r0, r0, sb, lsl #2       ; 02097210 090180e0
	bne      .loc_02097220            ; 02097214 0100001a
	mov      r1, #9                   ; 02097218 0910a0e3
	b        .loc_02097224            ; 0209721C 000000ea
.loc_02097220:
	sub      r1, r1, #0x13            ; 02097220 131041e2
.loc_02097224:
	bl       Sub_020CA930             ; 02097224 c1cd00eb
.loc_02097228:
	ldr      r0, [r7, #4]             ; 02097228 040097e5
	mov      r1, sl                   ; 0209722C 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 02097230 1c0090e5
	add      r0, r0, sb, lsl #2       ; 02097234 090180e0
	b        .loc_0209710C            ; 02097238 b3ffffea
.loc_0209723C:
	cmp      r0, #3                   ; 0209723C 030050e3
	bne      .loc_020974C8            ; 02097240 a000001a
	ldr      r0, [r2, #0xa8]          ; 02097244 a80092e5
	mov      sb, r4                   ; 02097248 0490a0e1
	cmp      r0, #1                   ; 0209724C 010050e3
	add      r0, r2, r5, lsl #2       ; 02097250 050182e0
	ldr      r0, [r0, #0xc]           ; 02097254 0c0090e5
	moveq    sb, sl                   ; 02097258 0a90a001
	cmp      r0, r6                   ; 0209725C 060050e1
	bne      .loc_020973A0            ; 02097260 4e00001a
	mov      r0, #0x60                ; 02097264 6000a0e3
	str      r0, [sp]                 ; 02097268 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 0209726C fe1bd2e1
	mov      r0, r8                   ; 02097270 0800a0e1
	mov      r3, r4                   ; 02097274 0430a0e1
	lsl      r1, r1, #3               ; 02097278 8111a0e1
	add      r1, r1, #0x30            ; 0209727C 301081e2
	add      r1, r1, r5, lsl #4       ; 02097280 051281e0
	str      r1, [sp, #4]             ; 02097284 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 02097288 f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 0209728C f82bd2e1
	and      r1, r1, #0xff            ; 02097290 ff1001e2
	and      r2, r2, #0xff            ; 02097294 ff2002e2
	bl       Sub_020CA7AC             ; 02097298 43cd00eb
	ldr      r1, [r7, #4]             ; 0209729C 041097e5
	add      r0, r5, #3               ; 020972A0 030085e2
	ldr      r2, [r1, #0x1c]          ; 020972A4 1c2091e5
	mov      r1, #0x37                ; 020972A8 3710a0e3
	stm      sp, {r4, r8}             ; 020972AC 10018de8
	ldrsh    r3, [r2, #0xb4]          ; 020972B0 f43bd2e1
	add      r0, r2, r0, lsl #2       ; 020972B4 000182e0
	mov      r2, sb                   ; 020972B8 0920a0e1
	add      r3, r3, #1               ; 020972BC 013083e2
	and      r3, r3, #0xff            ; 020972C0 ff3003e2
	bl       Sub_020CA7D4             ; 020972C4 42cd00eb
	ldr      r1, [r7, #4]             ; 020972C8 041097e5
	mov      r2, #0x50                ; 020972CC 5020a0e3
	ldr      r1, [r1, #0x1c]          ; 020972D0 1c1091e5
	mov      r0, r8                   ; 020972D4 0800a0e1
	str      r2, [sp]                 ; 020972D8 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 020972DC fe2bd1e1
	mov      r3, r4                   ; 020972E0 0430a0e1
	lsl      r2, r2, #3               ; 020972E4 8221a0e1
	add      r2, r2, #0x30            ; 020972E8 302082e2
	add      r2, r2, r5, lsl #4       ; 020972EC 052282e0
	str      r2, [sp, #4]             ; 020972F0 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 020972F4 f82bd1e1
	ldrsh    fp, [r1, #0xb6]          ; 020972F8 f6bbd1e1
	and      r2, r2, #0xff            ; 020972FC ff2002e2
	and      r1, fp, #0xff            ; 02097300 ff100be2
	bl       Sub_020CA7AC             ; 02097304 28cd00eb
	ldr      r1, [r7, #4]             ; 02097308 041097e5
	add      r0, r5, #9               ; 0209730C 090085e2
	ldr      r2, [r1, #0x1c]          ; 02097310 1c2091e5
	mov      r1, #0x37                ; 02097314 3710a0e3
	stm      sp, {r4, r8}             ; 02097318 10018de8
	ldrsh    r3, [r2, #0xb4]          ; 0209731C f43bd2e1
	add      r0, r2, r0, lsl #2       ; 02097320 000182e0
	mov      r2, sb                   ; 02097324 0920a0e1
	add      r3, r3, #1               ; 02097328 013083e2
	and      r3, r3, #0xff            ; 0209732C ff3003e2
	bl       Sub_020CA7D4             ; 02097330 27cd00eb
	ldr      r1, [r7, #4]             ; 02097334 041097e5
	mov      r2, #0x60                ; 02097338 6020a0e3
	ldr      r1, [r1, #0x1c]          ; 0209733C 1c1091e5
	mov      r0, r8                   ; 02097340 0800a0e1
	str      r2, [sp]                 ; 02097344 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 02097348 fe2bd1e1
	mov      r3, r4                   ; 0209734C 0430a0e1
	lsl      r2, r2, #3               ; 02097350 8221a0e1
	add      r2, r2, #0x30            ; 02097354 302082e2
	add      r2, r2, r5, lsl #4       ; 02097358 052282e0
	str      r2, [sp, #4]             ; 0209735C 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02097360 f82bd1e1
	ldrsh    fp, [r1, #0xb6]          ; 02097364 f6bbd1e1
	and      r2, r2, #0xff            ; 02097368 ff2002e2
	and      r1, fp, #0xff            ; 0209736C ff100be2
	bl       Sub_020CA7AC             ; 02097370 0dcd00eb
	ldr      r1, [r7, #4]             ; 02097374 041097e5
	add      r0, r5, #0xf             ; 02097378 0f0085e2
	ldr      r3, [r1, #0x1c]          ; 0209737C 1c3091e5
	mov      r2, sb                   ; 02097380 0920a0e1
	stm      sp, {r4, r8}             ; 02097384 10018de8
	add      r0, r3, r0, lsl #2       ; 02097388 000183e0
	ldrsh    r3, [r3, #0xb4]          ; 0209738C f43bd3e1
	mov      r1, #0x2d                ; 02097390 2d10a0e3
	add      r3, r3, #2               ; 02097394 023083e2
	and      r3, r3, #0xff            ; 02097398 ff3003e2
	bl       Sub_020CA7D4             ; 0209739C 0ccd00eb
.loc_020973A0:
	ldr      r0, [r7, #4]             ; 020973A0 040097e5
	ldr      r2, [r0, #0x1c]          ; 020973A4 1c2090e5
	add      r0, r2, r5, lsl #5       ; 020973A8 850282e0
	add      r0, r0, #0x600           ; 020973AC 060c80e2
	ldrsb    r1, [r0, #0xec]          ; 020973B0 dc1ed0e1
	cmp      r1, #0                   ; 020973B4 000051e3
	bge      .loc_020973F8            ; 020973B8 0e0000aa
	add      r0, r5, #3               ; 020973BC 030085e2
	add      r0, r2, r0, lsl #2       ; 020973C0 000182e0
	mov      r1, r4                   ; 020973C4 0410a0e1
	bl       UiObjSetFlag2            ; 020973C8 65cd00eb
	ldr      r1, [r7, #4]             ; 020973CC 041097e5
	add      r0, r5, #9               ; 020973D0 090085e2
	ldr      r2, [r1, #0x1c]          ; 020973D4 1c2091e5
	mov      r1, r4                   ; 020973D8 0410a0e1
	add      r0, r2, r0, lsl #2       ; 020973DC 000182e0
	bl       UiObjSetFlag2            ; 020973E0 5fcd00eb
	ldr      r1, [r7, #4]             ; 020973E4 041097e5
	add      r0, r5, #0xf             ; 020973E8 0f0085e2
	ldr      r2, [r1, #0x1c]          ; 020973EC 1c2091e5
	mov      r1, r4                   ; 020973F0 0410a0e1
	b        .loc_02097108            ; 020973F4 43ffffea
.loc_020973F8:
	cmp      r1, #0x1f                ; 020973F8 1f0051e3
	blt      .loc_02097460            ; 020973FC 170000ba
	add      r0, r5, #3               ; 02097400 030085e2
	add      r0, r2, r0, lsl #2       ; 02097404 000182e0
	mov      r1, r4                   ; 02097408 0410a0e1
	bl       UiObjSetFlag2            ; 0209740C 54cd00eb
	ldr      r1, [r7, #4]             ; 02097410 041097e5
	add      r0, r5, #0xf             ; 02097414 0f0085e2
	ldr      r2, [r1, #0x1c]          ; 02097418 1c2091e5
	mov      r1, r4                   ; 0209741C 0410a0e1
	add      r0, r2, r0, lsl #2       ; 02097420 000182e0
	bl       UiObjSetFlag2            ; 02097424 4ecd00eb
	add      sb, r5, #9               ; 02097428 099085e2
	ldr      r0, [r7, #4]             ; 0209742C 040097e5
	mov      r1, sl                   ; 02097430 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 02097434 1c0090e5
	add      r0, r0, sb, lsl #2       ; 02097438 090180e0
	bl       UiObjSetFlag2            ; 0209743C 48cd00eb
	ldr      r0, [r7, #4]             ; 02097440 040097e5
	ldr      r1, [r0, #0x1c]          ; 02097444 1c1090e5
	add      r0, r1, sb, lsl #2       ; 02097448 090181e0
	add      r1, r1, r5, lsl #5       ; 0209744C 851281e0
	add      r1, r1, #0x600           ; 02097450 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02097454 dc1ed1e1
	bl       Sub_020CA930             ; 02097458 34cd00eb
	b        .loc_02097640            ; 0209745C 770000ea
.loc_02097460:
	add      fp, r5, #3               ; 02097460 03b085e2
	add      r0, r2, fp, lsl #2       ; 02097464 0b0182e0
	bl       Sub_020CA930             ; 02097468 30cd00eb
	ldr      r0, [r7, #4]             ; 0209746C 040097e5
	add      sb, r5, #9               ; 02097470 099085e2
	ldr      r1, [r0, #0x1c]          ; 02097474 1c1090e5
	add      r0, r1, sb, lsl #2       ; 02097478 090181e0
	add      r1, r1, r5, lsl #5       ; 0209747C 851281e0
	add      r1, r1, #0x600           ; 02097480 061c81e2
	ldrsb    r1, [r1, #0xed]          ; 02097484 dd1ed1e1
	bl       Sub_020CA930             ; 02097488 28cd00eb
	ldr      r0, [r7, #4]             ; 0209748C 040097e5
	mov      r1, sl                   ; 02097490 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 02097494 1c0090e5
	add      r0, r0, fp, lsl #2       ; 02097498 0b0180e0
	bl       UiObjSetFlag2            ; 0209749C 30cd00eb
	ldr      r0, [r7, #4]             ; 020974A0 040097e5
	mov      r1, sl                   ; 020974A4 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 020974A8 1c0090e5
	add      r0, r0, sb, lsl #2       ; 020974AC 090180e0
	bl       UiObjSetFlag2            ; 020974B0 2bcd00eb
	ldr      r1, [r7, #4]             ; 020974B4 041097e5
	add      r0, r5, #0xf             ; 020974B8 0f0085e2
	ldr      r2, [r1, #0x1c]          ; 020974BC 1c2091e5
	mov      r1, sl                   ; 020974C0 0a10a0e1
	b        .loc_02097108            ; 020974C4 0fffffea
.loc_020974C8:
	cmp      r0, #4                   ; 020974C8 040050e3
	bne      .loc_02097514            ; 020974CC 1000001a
	add      r0, r2, r5, lsl #5       ; 020974D0 850282e0
	add      r0, r0, #0x600           ; 020974D4 060c80e2
	ldrsb    r1, [r0, #0xec]          ; 020974D8 dc1ed0e1
	cmp      r1, #0                   ; 020974DC 000051e3
	bge      .loc_020974F4            ; 020974E0 030000aa
	add      r0, r5, #3               ; 020974E4 030085e2
	add      r0, r2, r0, lsl #2       ; 020974E8 000182e0
	mov      r1, sl                   ; 020974EC 0a10a0e1
	b        .loc_0209710C            ; 020974F0 05ffffea
.loc_020974F4:
	add      sb, r5, #3               ; 020974F4 039085e2
.loc_020974F8:
	add      r0, r2, sb, lsl #2       ; 020974F8 090182e0
	bl       Sub_020CA930             ; 020974FC 0bcd00eb
	ldr      r0, [r7, #4]             ; 02097500 040097e5
	mov      r1, sl                   ; 02097504 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 02097508 1c0090e5
	add      r0, r0, sb, lsl #2       ; 0209750C 090180e0
	b        .loc_0209763C            ; 02097510 490000ea
.loc_02097514:
	cmp      r0, #5                   ; 02097514 050050e3
	bne      .loc_0209753C            ; 02097518 0700001a
	add      r0, r2, r5, lsl #5       ; 0209751C 850282e0
	add      r0, r0, #0x600           ; 02097520 060c80e2
	ldrsb    r1, [r0, #0xec]          ; 02097524 dc1ed0e1
	cmp      r1, r6                   ; 02097528 060051e1
	beq      .loc_02097534            ; 0209752C 0000000a
	b        .loc_020974F4            ; 02097530 efffffea
.loc_02097534:
	add      r0, r5, #3               ; 02097534 030085e2
	b        .loc_02097634            ; 02097538 3d0000ea
.loc_0209753C:
	cmp      r0, #6                   ; 0209753C 060050e3
	bne      .loc_02097640            ; 02097540 3e00001a
	add      sb, r5, #3               ; 02097544 039085e2
	add      r0, r2, sb, lsl #2       ; 02097548 090182e0
	mov      r1, sl                   ; 0209754C 0a10a0e1
	bl       UiObjSetFlag2            ; 02097550 03cd00eb
	ldr      r0, [r7, #4]             ; 02097554 040097e5
	ldr      r1, [r0, #0x1c]          ; 02097558 1c1090e5
	add      r0, r1, sb, lsl #2       ; 0209755C 090181e0
	add      r1, r1, r5, lsl #5       ; 02097560 851281e0
	add      r1, r1, #0x600           ; 02097564 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02097568 dc1ed1e1
	sub      r1, r1, #0xc             ; 0209756C 0c1041e2
	bl       Sub_020CA930             ; 02097570 eecc00eb
	ldr      r0, [r7, #4]             ; 02097574 040097e5
	ldr      r2, [r0, #0x1c]          ; 02097578 1c2090e5
	add      r0, r2, r5, lsl #5       ; 0209757C 850282e0
	add      r0, r0, #0x600           ; 02097580 060c80e2
	ldrsb    r1, [r0, #0xed]          ; 02097584 dd1ed0e1
	cmp      r1, #0                   ; 02097588 000051e3
	blt      .loc_020975B0            ; 0209758C 070000ba
	add      sb, r5, #9               ; 02097590 099085e2
	add      r0, r2, sb, lsl #2       ; 02097594 090182e0
	bl       Sub_020CA930             ; 02097598 e4cc00eb
	ldr      r0, [r7, #4]             ; 0209759C 040097e5
	mov      r1, sl                   ; 020975A0 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 020975A4 1c0090e5
	add      r0, r0, sb, lsl #2       ; 020975A8 090180e0
	b        .loc_020975BC            ; 020975AC 020000ea
.loc_020975B0:
	add      r0, r5, #9               ; 020975B0 090085e2
	add      r0, r2, r0, lsl #2       ; 020975B4 000182e0
	mov      r1, r4                   ; 020975B8 0410a0e1
.loc_020975BC:
	bl       UiObjSetFlag2            ; 020975BC e8cc00eb
	ldr      r0, [r7, #4]             ; 020975C0 040097e5
	ldr      r2, [r0, #0x1c]          ; 020975C4 1c2090e5
	add      r0, r2, r5, lsl #5       ; 020975C8 850282e0
	add      r0, r0, #0x600           ; 020975CC 060c80e2
	ldrsb    r1, [r0, #0xee]          ; 020975D0 de1ed0e1
	cmp      r1, #0                   ; 020975D4 000051e3
	blt      .loc_020975FC            ; 020975D8 070000ba
	add      sb, r5, #0xf             ; 020975DC 0f9085e2
	add      r0, r2, sb, lsl #2       ; 020975E0 090182e0
	bl       Sub_020CA930             ; 020975E4 d1cc00eb
	ldr      r0, [r7, #4]             ; 020975E8 040097e5
	mov      r1, sl                   ; 020975EC 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 020975F0 1c0090e5
	add      r0, r0, sb, lsl #2       ; 020975F4 090180e0
	b        .loc_02097608            ; 020975F8 020000ea
.loc_020975FC:
	add      r0, r5, #0xf             ; 020975FC 0f0085e2
	add      r0, r2, r0, lsl #2       ; 02097600 000182e0
	mov      r1, r4                   ; 02097604 0410a0e1
.loc_02097608:
	bl       UiObjSetFlag2            ; 02097608 d5cc00eb
	ldr      r0, [r7, #4]             ; 0209760C 040097e5
	ldr      r2, [r0, #0x1c]          ; 02097610 1c2090e5
	add      r0, r2, r5, lsl #5       ; 02097614 850282e0
	add      r0, r0, #0x600           ; 02097618 060c80e2
	ldrsb    r1, [r0, #0xef]          ; 0209761C df1ed0e1
	cmp      r1, #0                   ; 02097620 000051e3
	blt      .loc_02097630            ; 02097624 010000ba
	add      sb, r5, #0x15            ; 02097628 159085e2
	b        .loc_020974F8            ; 0209762C b1ffffea
.loc_02097630:
	add      r0, r5, #0x15            ; 02097630 150085e2
.loc_02097634:
	add      r0, r2, r0, lsl #2       ; 02097634 000182e0
	mov      r1, r4                   ; 02097638 0410a0e1
.loc_0209763C:
	bl       UiObjSetFlag2            ; 0209763C c8cc00eb
.loc_02097640:
	ldr      r0, [r7, #4]             ; 02097640 040097e5
	ldr      r1, [r0, #0x1c]          ; 02097644 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02097648 c80091e5
	tst      r0, #0x800               ; 0209764C 020b10e3
	beq      .loc_020976A8            ; 02097650 1400000a
	add      r0, r1, r5, lsl #5       ; 02097654 850281e0
	add      r0, r0, #0x600           ; 02097658 060c80e2
	ldrsb    r0, [r0, #0xee]          ; 0209765C de0ed0e1
	cmp      r0, #0                   ; 02097660 000050e3
	bge      .loc_0209767C            ; 02097664 040000aa
	add      r0, r5, #0x15            ; 02097668 150085e2
	add      r0, r1, r0, lsl #2       ; 0209766C 000181e0
	mov      r1, r4                   ; 02097670 0410a0e1
	bl       UiObjSetFlag2            ; 02097674 bacc00eb
	b        .loc_020976A8            ; 02097678 0a0000ea
.loc_0209767C:
	add      sb, r5, #0x15            ; 0209767C 159085e2
	add      r0, r1, sb, lsl #2       ; 02097680 090181e0
	mov      r1, sl                   ; 02097684 0a10a0e1
	bl       UiObjSetFlag2            ; 02097688 b5cc00eb
	ldr      r0, [r7, #4]             ; 0209768C 040097e5
	ldr      r1, [r0, #0x1c]          ; 02097690 1c1090e5
	add      r0, r1, sb, lsl #2       ; 02097694 090181e0
	add      r1, r1, r5, lsl #5       ; 02097698 851281e0
	add      r1, r1, #0x600           ; 0209769C 061c81e2
	ldrsb    r1, [r1, #0xee]          ; 020976A0 de1ed1e1
	bl       Sub_020CA930             ; 020976A4 a1cc00eb
.loc_020976A8:
	add      r0, r5, #1               ; 020976A8 010085e2
	lsl      r1, r0, #0x10            ; 020976AC 0018a0e1
	ldr      r0, [sp, #8]             ; 020976B0 08009de5
	asr      r5, r1, #0x10            ; 020976B4 4158a0e1
	cmp      r0, r1, asr #16          ; 020976B8 410850e1
	bgt      .loc_020970A8            ; 020976BC 79feffca
.loc_020976C0:
	ldr      r0, [pc, #-0xf04]        ; 020976C0 040f1fe5
	mov      r1, #0                   ; 020976C4 0010a0e3
	ldr      r2, [r0, #4]             ; 020976C8 042090e5
	ldr      r3, [r2, #0x1c]          ; 020976CC 1c3092e5
	ldrsh    r2, [r3, #0xba]          ; 020976D0 fa2bd3e1
	cmp      r2, #0                   ; 020976D4 000052e3
	strheq   r1, [r3, #0xc2]          ; 020976D8 b21cc301
	ldreq    r0, [r0, #4]             ; 020976DC 04009005
	ldreq    r0, [r0, #0x1c]          ; 020976E0 1c009005
	strheq   r1, [r0, #0xc0]          ; 020976E4 b01cc001
	add      sp, sp, #0xa0            ; 020976E8 a0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020976EC f88fbde8
	.word    0x02152980          ; 020976F0
	.word    0x02152984          ; 020976F4
	.word    0x02152990          ; 020976F8
	.word    0x0215299C          ; 020976FC
	.word    0x021529A4          ; 02097700
	.word    0x021529B0          ; 02097704
	.word    0x021529C0          ; 02097708


Sub_0209770C::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0209770C, 0x12C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209770C f8402de9
	mov      r5, #0                   ; 02097710 0050a0e3
.loc_02097714:
	ldr      r4, [pc, #0x114]         ; 02097714 14419fe5
	; ptr 0x02152960
	ldr      r0, [pc, #0x114]         ; 02097718 14019fe5
	ldr      r1, [r4, #4]             ; 0209771C 041094e5
	ldr      r1, [r1, #0x1c]          ; 02097720 1c1091e5
	ldr      r2, [r1, #0xac]          ; 02097724 ac2091e5
	ldr      r1, [r1, #0xa8]          ; 02097728 a81091e5
	add      r1, r2, r1, lsl #2       ; 0209772C 011182e0
	ldr      r0, [r0, r1, lsl #2]     ; 02097730 010190e7
	blx      r0                       ; 02097734 30ff2fe1
	ldr      r1, [r4, #4]             ; 02097738 041094e5
	mov      ip, #0                   ; 0209773C 00c0a0e3
	ldr      r2, [r1, #0x1c]          ; 02097740 1c2091e5
	add      r1, r2, #0x700           ; 02097744 071c82e2
	ldrsh    r1, [r1, #0xbc]          ; 02097748 fc1bd1e1
	ldrsh    r3, [r2, #0xbe]          ; 0209774C fe3bd2e1
	add      r1, r1, #1               ; 02097750 011081e2
	lsl      r1, r1, #0x10            ; 02097754 0118a0e1
	asr      r2, r1, #0x10            ; 02097758 4128a0e1
	mov      r1, ip                   ; 0209775C 0c10a0e1
.loc_02097760:
	cmp      r2, #0                   ; 02097760 000052e3
	blt      .loc_020977C4            ; 02097764 160000ba
	cmp      r2, #0x1f                ; 02097768 1f0052e3
	bgt      .loc_020977C4            ; 0209776C 140000ca
	ldr      r6, [r4, #4]             ; 02097770 046094e5
	ldr      r7, [r6, #0x1c]          ; 02097774 1c7096e5
	ldrsh    r6, [r7, #0xbe]          ; 02097778 fe6bd7e1
	cmp      r3, r6                   ; 0209777C 060053e1
	blt      .loc_020977C4            ; 02097780 0f0000ba
	add      r6, r6, #0x10            ; 02097784 106086e2
	cmp      r3, r6                   ; 02097788 060053e1
	bgt      .loc_020977C4            ; 0209778C 0c0000ca
	add      lr, r7, #0x700           ; 02097790 07ec87e2
	ldrsh    r6, [lr, #0xc0]          ; 02097794 f06cdee1
	cmp      r6, #0                   ; 02097798 000056e3
	addne    r6, r2, r3, lsl #5       ; 0209779C 83628210
	lslne    r6, r6, #1               ; 020977A0 8660a011
	strhne   r1, [r0, r6]             ; 020977A4 b6108011
	bne      .loc_020977C4            ; 020977A8 0500001a
	add      lr, r2, r3, lsl #5       ; 020977AC 83e282e0
	lsl      r6, lr, #1               ; 020977B0 8e60a0e1
	ldrh     r7, [r0, r6]             ; 020977B4 b67090e1
	add      r6, r0, lr, lsl #1       ; 020977B8 8e6080e0
	add      lr, r6, #0x800           ; 020977BC 02eb86e2
	strh     r7, [lr]                 ; 020977C0 b070cee1
.loc_020977C4:
	add      ip, ip, #1               ; 020977C4 01c08ce2
	add      r6, r3, #1               ; 020977C8 016083e2
	sub      lr, r2, #1               ; 020977CC 01e042e2
	lsl      r3, ip, #0x10            ; 020977D0 0c38a0e1
	lsl      r2, r6, #0x10            ; 020977D4 0628a0e1
	lsl      lr, lr, #0x10            ; 020977D8 0ee8a0e1
	asr      ip, r3, #0x10            ; 020977DC 43c8a0e1
	cmp      ip, #0x20                ; 020977E0 20005ce3
	asr      r3, r2, #0x10            ; 020977E4 4238a0e1
	asr      r2, lr, #0x10            ; 020977E8 4e28a0e1
	blt      .loc_02097760            ; 020977EC dbffffba
	ldr      r0, [pc, #0x38]          ; 020977F0 38009fe5
	ldr      r0, [r0, #4]             ; 020977F4 040090e5
	ldr      r0, [r0, #0x1c]          ; 020977F8 1c0090e5
	add      r0, r0, #0x700           ; 020977FC 070c80e2
	ldrsh    r1, [r0, #0xc0]          ; 02097800 f01cd0e1
	cmp      r1, #0                   ; 02097804 000051e3
	ldrsh    r1, [r0, #0xbc]          ; 02097808 fc1bd0e1
	addeq    r1, r1, #1               ; 0209780C 01108102
	subne    r1, r1, #1               ; 02097810 01104112
	strh     r1, [r0, #0xbc]          ; 02097814 bc1bc0e1
	add      r0, r5, #1               ; 02097818 010085e2
	lsl      r0, r0, #0x10            ; 0209781C 0008a0e1
	asr      r5, r0, #0x10            ; 02097820 4058a0e1
	cmp      r5, #2                   ; 02097824 020055e3
	blt      .loc_02097714            ; 02097828 b9ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0209782C f880bde8
	.word    0x0223275C          ; 02097830
	.word    0x02152960          ; 02097834


Sub_02097838::
; General logic (not yet identified)
; arm at 0x02097838, 0xF8 bytes
; calls: Thunk_0207B3A0, Thunk_0207B390, TouchGetX, TouchGetY
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02097838 f0412de9
	ldrsh    r4, [sp, #0x1c]          ; 0209783C fc41dde1
	mov      r8, r0                   ; 02097840 0080a0e1
	mov      r7, r1                   ; 02097844 0170a0e1
	mov      r6, r2                   ; 02097848 0260a0e1
	mov      r5, r3                   ; 0209784C 0350a0e1
	cmp      r4, #0                   ; 02097850 000054e3
	mov      r4, #0                   ; 02097854 0040a0e3
	beq      .loc_02097870            ; 02097858 0400000a
	bl       Thunk_0207B3A0           ; 0209785C cf8effeb
	cmp      r0, #0                   ; 02097860 000050e3
	addne    r0, r4, #1               ; 02097864 01008412
	lslne    r0, r0, #0x10            ; 02097868 0008a011
	asrne    r4, r0, #0x10            ; 0209786C 4048a011
.loc_02097870:
	ldrsh    r0, [sp, #0x1c]          ; 02097870 fc01dde1
	cmp      r0, #0                   ; 02097874 000050e3
	bne      .loc_02097890            ; 02097878 0400001a
	bl       Thunk_0207B390           ; 0209787C c38effeb
	cmp      r0, #0                   ; 02097880 000050e3
	addne    r0, r4, #1               ; 02097884 01008412
	lslne    r0, r0, #0x10            ; 02097888 0008a011
	asrne    r4, r0, #0x10            ; 0209788C 4048a011
.loc_02097890:
	cmp      r4, #0                   ; 02097890 000054e3
	beq      .loc_02097928            ; 02097894 2300000a
	bl       TouchGetX                ; 02097898 c48effeb
	lsl      r0, r0, #0x10            ; 0209789C 0008a0e1
	asr      r4, r0, #0x10            ; 020978A0 4048a0e1
	bl       TouchGetY                ; 020978A4 c58effeb
	ldrsh    r1, [sp, #0x18]          ; 020978A8 f811dde1
	lsl      r0, r0, #0x10            ; 020978AC 0008a0e1
	asr      r0, r0, #0x10            ; 020978B0 4008a0e1
	cmp      r1, #0                   ; 020978B4 000051e3
	bne      .loc_020978FC            ; 020978B8 0f00001a
	add      r1, r6, r6, lsr #31      ; 020978BC a61f86e0
	sub      r2, r8, r1, asr #1       ; 020978C0 c12048e0
	cmp      r4, r2                   ; 020978C4 020054e1
	blt      .loc_02097928            ; 020978C8 160000ba
	add      r1, r8, r1, asr #1       ; 020978CC c11088e0
	cmp      r4, r1                   ; 020978D0 010054e1
	bge      .loc_02097928            ; 020978D4 130000aa
	add      r1, r5, r5, lsr #31      ; 020978D8 a51f85e0
	sub      r2, r7, r1, asr #1       ; 020978DC c12047e0
	cmp      r0, r2                   ; 020978E0 020050e1
	blt      .loc_02097928            ; 020978E4 0f0000ba
	add      r1, r7, r1, asr #1       ; 020978E8 c11087e0
	cmp      r0, r1                   ; 020978EC 010050e1
	bge      .loc_02097928            ; 020978F0 0c0000aa
	mov      r0, #1                   ; 020978F4 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020978F8 f081bde8
.loc_020978FC:
	cmp      r4, r8                   ; 020978FC 080054e1
	blt      .loc_02097928            ; 02097900 080000ba
	add      r1, r8, r6               ; 02097904 061088e0
	cmp      r4, r1                   ; 02097908 010054e1
	bge      .loc_02097928            ; 0209790C 050000aa
	cmp      r0, r7                   ; 02097910 070050e1
	blt      .loc_02097928            ; 02097914 030000ba
	add      r1, r7, r5               ; 02097918 051087e0
	cmp      r0, r1                   ; 0209791C 010050e1
	movlt    r0, #1                   ; 02097920 0100a0b3
	poplt    {r4, r5, r6, r7, r8, pc} ; 02097924 f081bdb8
.loc_02097928:
	mov      r0, #0                   ; 02097928 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0209792C f081bde8


CurveInit::
; General logic (not yet identified)
; arm at 0x02097930, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02097930 0f002de9


Sub_02097934::
; Uses multiply instructions
; arm at 0x02097934, 0xF0 bytes
; calls: MathSdivSoft, CurveStep
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02097934 f84f2de9
	sub      sp, sp, #8               ; 02097938 08d04de2
	mov      sl, r0                   ; 0209793C 00a0a0e1
	mul      r0, sl, sl               ; 02097940 9a0a00e0
	str      r0, [sp]                 ; 02097944 00008de5
	ldr      r0, [sp, #0x3c]          ; 02097948 3c009de5
	ldr      r4, [sp, #0x34]          ; 0209794C 34409de5
	ldr      sb, [sp, #0x4c]          ; 02097950 4c909de5
	lsl      r6, r0, #0x10            ; 02097954 0068a0e1
	lsl      r0, r6, #1               ; 02097958 8600a0e1
	rsb      r0, r0, #0               ; 0209795C 000060e2
	ldr      r5, [sp, #0x38]          ; 02097960 38509de5
	str      r4, [sb, #0x20]          ; 02097964 204089e5
	ldr      r2, [sp, #0x44]          ; 02097968 44209de5
	str      r5, [sb, #0x24]          ; 0209796C 245089e5
	add      r0, r0, r4, lsl #16      ; 02097970 040880e0
	ldr      r8, [sp, #0x48]          ; 02097974 48809de5
	str      r2, [sb, #0x28]          ; 02097978 282089e5
	add      r0, r0, r2, lsl #16      ; 0209797C 020880e0
	lsl      r2, r5, #0x10            ; 02097980 0528a0e1
	ldr      r3, [sp, #0x40]          ; 02097984 40309de5
	ldr      r1, [sp]                 ; 02097988 00109de5
	str      r8, [sb, #0x2c]          ; 0209798C 2c8089e5
	lsl      r7, r4, #0x10            ; 02097990 0478a0e1
	str      r7, [sb, #8]             ; 02097994 087089e5
	str      r2, [sp, #4]             ; 02097998 04208de5
	lsl      r7, r3, #0x10            ; 0209799C 0378a0e1
	bl       MathSdivSoft             ; 020979A0 7031feeb
	add      r1, sl, sl, lsr #31      ; 020979A4 aa1f8ae0
	asr      fp, r1, #1               ; 020979A8 c1b0a0e1
	str      r0, [sb, #0x18]          ; 020979AC 180089e5
	mov      r1, fp                   ; 020979B0 0b10a0e1
	sub      r0, r6, r4, lsl #16      ; 020979B4 040846e0
	bl       MathSdivSoft             ; 020979B8 6a31feeb
	ldr      r2, [sb, #0x18]          ; 020979BC 182099e5
	ldr      r1, [sp]                 ; 020979C0 00109de5
	sub      r0, r0, r2               ; 020979C4 020040e0
	str      r0, [sb, #0x10]          ; 020979C8 100089e5
	ldr      r0, [sp, #4]             ; 020979CC 04009de5
	lsl      r2, r7, #1               ; 020979D0 8720a0e1
	str      r0, [sb, #0xc]           ; 020979D4 0c0089e5
	rsb      r0, r2, #0               ; 020979D8 000062e2
	add      r0, r0, r5, lsl #16      ; 020979DC 050880e0
	add      r0, r0, r8, lsl #16      ; 020979E0 080880e0
	bl       MathSdivSoft             ; 020979E4 5f31feeb
	str      r0, [sb, #0x1c]          ; 020979E8 1c0089e5
	mov      r1, fp                   ; 020979EC 0b10a0e1
	sub      r0, r7, r5, lsl #16      ; 020979F0 050847e0
	bl       MathSdivSoft             ; 020979F4 5b31feeb
	ldr      r2, [sb, #0x1c]          ; 020979F8 1c2099e5
	mov      r1, #0                   ; 020979FC 0010a0e3
	sub      r0, r0, r2               ; 02097A00 020040e0
	str      r0, [sb, #0x14]          ; 02097A04 140089e5
	mov      r0, sb                   ; 02097A08 0900a0e1
	stm      sb, {r1, sl}             ; 02097A0C 020489e8
	bl       CurveStep                ; 02097A10 030000eb
	add      sp, sp, #8               ; 02097A14 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02097A18 f84fbde8
	add      sp, sp, #0x10            ; 02097A1C 10d08de2
	bx       lr                       ; 02097A20 1eff2fe1


CurveStep::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02097A24, 0x8C bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02097A24 38402de9
	ldr      r2, [r0]                 ; 02097A28 002090e5
	ldr      r1, [r0, #4]             ; 02097A2C 041090e5
	cmp      r2, r1                   ; 02097A30 010052e1
	blt      .loc_02097A50            ; 02097A34 050000ba
	ldr      r2, [r0, #0x28]          ; 02097A38 282090e5
	ldr      r1, [r0, #0x2c]          ; 02097A3C 2c1090e5
	str      r2, [r0, #0x20]          ; 02097A40 202080e5
	str      r1, [r0, #0x24]          ; 02097A44 241080e5
	mov      r0, #0                   ; 02097A48 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02097A4C 3880bde8
.loc_02097A50:
	ldr      r4, [r0, #0x10]          ; 02097A50 104090e5
	ldr      r1, [r0, #0x18]          ; 02097A54 181090e5
	ldr      ip, [r0, #0x14]          ; 02097A58 14c090e5
	ldr      r3, [r0, #0x1c]          ; 02097A5C 1c3090e5
	add      r1, r4, r1               ; 02097A60 011084e0
	ldr      lr, [r0, #8]             ; 02097A64 08e090e5
	add      r4, ip, r3               ; 02097A68 03408ce0
	ldr      r3, [r0, #0xc]           ; 02097A6C 0c3090e5
	mla      r5, r1, r2, lr           ; 02097A70 91e225e0
	mla      lr, r4, r2, r3           ; 02097A74 94322ee0
	asr      r3, r5, #0xf             ; 02097A78 c537a0e1
	asr      ip, lr, #0xf             ; 02097A7C cec7a0e1
	add      r3, r5, r3, lsr #16      ; 02097A80 233885e0
	add      ip, lr, ip, lsr #16      ; 02097A84 2cc88ee0
	asr      r5, r3, #0x10            ; 02097A88 4358a0e1
	asr      r3, ip, #0x10            ; 02097A8C 4c38a0e1
	add      r2, r2, #1               ; 02097A90 012082e2
	str      r1, [r0, #0x10]          ; 02097A94 101080e5
	str      r5, [r0, #0x20]          ; 02097A98 205080e5
	str      r4, [r0, #0x14]          ; 02097A9C 144080e5
	str      r3, [r0, #0x24]          ; 02097AA0 243080e5
	str      r2, [r0]                 ; 02097AA4 002080e5
	mov      r0, #1                   ; 02097AA8 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02097AAC 3880bde8


PaletteRotate::
; Contains a loop
; arm at 0x02097AB0, 0xA4 bytes
; calls: HeapAlloc, AllocCountInc, Memcpy_02007EA8, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02097AB0 f0412de9
	ldr      r3, [pc, #0x94]          ; 02097AB4 94309fe5
	mov      r6, r1                   ; 02097AB8 0160a0e1
	mov      r7, r0                   ; 02097ABC 0070a0e1
	lsl      r8, r6, #1               ; 02097AC0 8680a0e1
	mov      r5, r2                   ; 02097AC4 0250a0e1
	ldr      r0, [r3]                 ; 02097AC8 000093e5
	mov      r1, r8                   ; 02097ACC 0810a0e1
	mov      r2, #4                   ; 02097AD0 0420a0e3
	bl       HeapAlloc                ; 02097AD4 fc42feeb
	movs     r4, r0                   ; 02097AD8 0040b0e1
	beq      .loc_02097AE4            ; 02097ADC 0000000a
	bl       AllocCountInc            ; 02097AE0 8c89ffeb
.loc_02097AE4:
	mov      r0, r7                   ; 02097AE4 0700a0e1
	mov      r1, r4                   ; 02097AE8 0410a0e1
	mov      r2, r8                   ; 02097AEC 0820a0e1
	bl       Memcpy_02007EA8          ; 02097AF0 ecc0fdeb
	cmp      r6, #0                   ; 02097AF4 000056e3
	mov      r2, #0                   ; 02097AF8 0020a0e3
	ble      .loc_02097B30            ; 02097AFC 0b0000da
.loc_02097B00:
	adds     r3, r2, r5               ; 02097B00 053092e0
	addmi    r3, r3, r6               ; 02097B04 06308340
	bmi      .loc_02097B14            ; 02097B08 0100004a
	cmp      r3, r6                   ; 02097B0C 060053e1
	subge    r3, r3, r6               ; 02097B10 063043a0
.loc_02097B14:
	lsl      r0, r2, #1               ; 02097B14 8200a0e1
	ldrsh    r1, [r4, r0]             ; 02097B18 f01094e1
	lsl      r0, r3, #1               ; 02097B1C 8300a0e1
	add      r2, r2, #1               ; 02097B20 012082e2
	strh     r1, [r7, r0]             ; 02097B24 b01087e1
	cmp      r2, r6                   ; 02097B28 060052e1
	blt      .loc_02097B00            ; 02097B2C f3ffffba
.loc_02097B30:
	cmp      r4, #0                   ; 02097B30 000054e3
	beq      .loc_02097B3C            ; 02097B34 0000000a
	bl       AllocCountDec            ; 02097B38 7c89ffeb
.loc_02097B3C:
	ldr      r0, [pc, #0xc]           ; 02097B3C 0c009fe5
	mov      r1, r4                   ; 02097B40 0410a0e1
	ldr      r0, [r0]                 ; 02097B44 000090e5
	bl       HeapFree                 ; 02097B48 eb42feeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02097B4C f081bde8
	.word    0x02173614          ; 02097B50


Sub_02097B54::
; Uses multiply instructions
; Contains a loop
; arm at 0x02097B54, 0x16C bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, Sub_0207B3F0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02097B54 f0472de9
	mov      r5, r1                   ; 02097B58 0150a0e1
	cmp      r5, #0x40                ; 02097B5C 400055e3
	mov      r6, r0                   ; 02097B60 0060a0e1
	mov      r4, r2                   ; 02097B64 0240a0e1
	mov      sb, r3                   ; 02097B68 0390a0e1
	ldr      sl, [sp, #0x20]          ; 02097B6C 20a09de5
	mov      r7, #0                   ; 02097B70 0070a0e3
	movge    r5, #0x40                ; 02097B74 4050a0a3
	bge      .loc_02097B84            ; 02097B78 010000aa
	cmp      r5, #1                   ; 02097B7C 010055e3
	movle    r5, #1                   ; 02097B80 0150a0d3
.loc_02097B84:
	; func pointer
	ldr      r0, [pc, #0x124]         ; 02097B84 24019fe5
	mov      r1, #0x200               ; 02097B88 021ca0e3
	bl       TaskCreate               ; 02097B8C 2685ffeb
	mov      r8, r0                   ; 02097B90 0080a0e1
	; func pointer
	ldr      r1, [pc, #0x118]         ; 02097B94 18119fe5
	sub      r0, r7, #1               ; 02097B98 010047e2
	str      r1, [r8, #0x10]          ; 02097B9C 101088e5
	str      r7, [r8, #0x24]          ; 02097BA0 247088e5
	str      r0, [r8, #0x28]          ; 02097BA4 280088e5
	ldr      r0, [pc, #0x108]         ; 02097BA8 08019fe5
	str      r7, [r8, #0x2c]          ; 02097BAC 2c7088e5
	str      r0, [r8, #0x1c]          ; 02097BB0 1c0088e5
	str      r6, [r8, #0x20]          ; 02097BB4 206088e5
	str      sb, [r8, #0x30]          ; 02097BB8 309088e5
	ldr      r0, [pc, #0xf8]          ; 02097BBC f8009fe5
	str      r5, [r8, #0x34]          ; 02097BC0 345088e5
	ldr      r0, [r0]                 ; 02097BC4 000090e5
	lsl      r1, r5, #2               ; 02097BC8 0511a0e1
	mov      r2, #4                   ; 02097BCC 0420a0e3
	bl       HeapAlloc                ; 02097BD0 bd42feeb
	movs     sb, r0                   ; 02097BD4 0090b0e1
	beq      .loc_02097BE0            ; 02097BD8 0000000a
	bl       AllocCountInc            ; 02097BDC 4d89ffeb
.loc_02097BE0:
	mov      r0, #0x18                ; 02097BE0 1800a0e3
	mul      r1, r5, r0               ; 02097BE4 950001e0
	ldr      r0, [pc, #0xcc]          ; 02097BE8 cc009fe5
	str      sb, [r8, #0x3c]          ; 02097BEC 3c9088e5
	ldr      r0, [r0]                 ; 02097BF0 000090e5
	mov      r2, #4                   ; 02097BF4 0420a0e3
	bl       HeapAlloc                ; 02097BF8 b342feeb
	movs     sb, r0                   ; 02097BFC 0090b0e1
	beq      .loc_02097C08            ; 02097C00 0000000a
	bl       AllocCountInc            ; 02097C04 4389ffeb
.loc_02097C08:
	str      sb, [r8, #0x38]          ; 02097C08 389088e5
	cmp      r5, #0                   ; 02097C0C 000055e3
	mov      sb, #0                   ; 02097C10 0090a0e3
	ble      .loc_02097C40            ; 02097C14 090000da
	mvn      r2, #0                   ; 02097C18 0020e0e3
	mov      r0, #0x18                ; 02097C1C 1800a0e3
.loc_02097C20:
	mul      r1, sb, r0               ; 02097C20 990001e0
	ldr      r3, [r8, #0x38]          ; 02097C24 383098e5
	str      r7, [r3, r1]             ; 02097C28 017083e7
	ldr      r1, [r8, #0x3c]          ; 02097C2C 3c1098e5
	str      r2, [r1, sb, lsl #2]     ; 02097C30 092181e7
	add      sb, sb, #1               ; 02097C34 019089e2
	cmp      sb, r5                   ; 02097C38 050059e1
	blt      .loc_02097C20            ; 02097C3C f7ffffba
.loc_02097C40:
	mov      r1, #0                   ; 02097C40 0010a0e3
	str      r1, [r8, #0x40]          ; 02097C44 401088e5
	lsl      r0, r4, #0x10            ; 02097C48 0408a0e1
	str      r1, [r8, #0x44]          ; 02097C4C 441088e5
	sub      r1, r1, #1               ; 02097C50 011041e2
	str      r1, [r8, #0x48]          ; 02097C54 481088e5
	asr      r0, r0, #0x10            ; 02097C58 4008a0e1
	str      r0, [r8, #0x4c]          ; 02097C5C 4c0088e5
	str      r1, [r8, #0x54]          ; 02097C60 541088e5
	str      r1, [r8, #0x50]          ; 02097C64 501088e5
	str      r1, [r8, #0x58]          ; 02097C68 581088e5
	str      sl, [r8, #0x6c]          ; 02097C6C 6ca088e5
	ldr      r0, [r8, #0x14]          ; 02097C70 140098e5
	tst      r6, #0x200               ; 02097C74 020c16e3
	str      r0, [r8, #0x70]          ; 02097C78 700088e5
	ldrne    r0, [r8, #0x40]          ; 02097C7C 40009815
	mov      r1, #0                   ; 02097C80 0010a0e3
	orrne    r0, r0, #1               ; 02097C84 01008013
	strne    r0, [r8, #0x40]          ; 02097C88 40008815
	cmp      sl, #0                   ; 02097C8C 00005ae3
	mvnne    r0, #0                   ; 02097C90 0000e013
	strne    r0, [sl]                 ; 02097C94 00008a15
	add      r0, r8, #0x5c            ; 02097C98 5c0088e2
	mov      r2, #0x10                ; 02097C9C 1020a0e3
	bl       MiCpuFill8               ; 02097CA0 b8c0fdeb
	bl       Sub_0207B3F0             ; 02097CA4 d18dffeb
	ldr      r0, [r8, #0x14]          ; 02097CA8 140098e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02097CAC f087bde8
	; func pointer -> Sub_02097CC0
	.word    0x02097CC0          ; 02097CB0
	; func pointer -> Sub_02097DDC
	.word    0x02097DDC          ; 02097CB4
	.word    0x53454C54          ; 02097CB8
	.word    0x02173614          ; 02097CBC


Sub_02097CC0::
; General logic (not yet identified)
; arm at 0x02097CC0, 0x11C bytes
; calls: TaskGetCurrent, PadGetPressed, Thunk_0207B370, Sub_0209891C, Sub_02097E30, SoundEffectPlay, SoundEffectIsPlaying, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02097CC0 10402de9
	bl       TaskGetCurrent           ; 02097CC4 1d85ffeb
	mov      r4, r0                   ; 02097CC8 0040a0e1
	ldr      r0, [r4, #0x2c]          ; 02097CCC 2c0094e5
	cmp      r0, #0                   ; 02097CD0 000050e3
	subgt    r0, r0, #1               ; 02097CD4 010040c2
	strgt    r0, [r4, #0x2c]          ; 02097CD8 2c0084c5
	popgt    {r4, pc}                 ; 02097CDC 1080bdc8
	ldr      r1, [r4, #0x28]          ; 02097CE0 281094e5
	mvn      r0, #0                   ; 02097CE4 0000e0e3
	cmp      r1, r0                   ; 02097CE8 000051e1
	strne    r1, [r4, #0x24]          ; 02097CEC 24108415
	strne    r0, [r4, #0x28]          ; 02097CF0 28008415
	ldr      r2, [r4, #0x24]          ; 02097CF4 242094e5
	cmp      r2, #0xc8                ; 02097CF8 c80052e3
	bgt      .loc_02097D10            ; 02097CFC 030000ca
	bge      .loc_02097D58            ; 02097D00 140000aa
	cmp      r2, #0                   ; 02097D04 000052e3
	beq      .loc_02097D38            ; 02097D08 0a00000a
	pop      {r4, pc}                 ; 02097D0C 1080bde8
.loc_02097D10:
	ldr      r1, [pc, #0xc0]          ; 02097D10 c0109fe5
	cmp      r2, r1                   ; 02097D14 010052e1
	popgt    {r4, pc}                 ; 02097D18 1080bdc8
	sub      r0, r1, #1               ; 02097D1C 010041e2
	cmp      r2, r0                   ; 02097D20 000052e1
	poplt    {r4, pc}                 ; 02097D24 1080bdb8
	beq      .loc_02097DB0            ; 02097D28 2000000a
	cmp      r2, r1                   ; 02097D2C 010052e1
	beq      .loc_02097DBC            ; 02097D30 2100000a
	pop      {r4, pc}                 ; 02097D34 1080bde8
.loc_02097D38:
	bl       PadGetPressed            ; 02097D38 a089ffeb
	cmp      r0, #0                   ; 02097D3C 000050e3
	popne    {r4, pc}                 ; 02097D40 1080bd18
	bl       Thunk_0207B370           ; 02097D44 898dffeb
	cmp      r0, #0                   ; 02097D48 000050e3
	moveq    r0, #0xc8                ; 02097D4C c800a003
	streq    r0, [r4, #0x28]          ; 02097D50 28008405
	pop      {r4, pc}                 ; 02097D54 1080bde8
.loc_02097D58:
	ldr      r0, [r4, #0x54]          ; 02097D58 540094e5
	cmn      r0, #1                   ; 02097D5C 010070e3
	bne      .loc_02097D70            ; 02097D60 0200001a
	ldr      r0, [r4, #0x70]          ; 02097D64 700094e5
	bl       Sub_0209891C             ; 02097D68 eb0200eb
	str      r0, [r4, #0x54]          ; 02097D6C 540084e5
.loc_02097D70:
	mov      r0, r4                   ; 02097D70 0400a0e1
	bl       Sub_02097E30             ; 02097D74 2d0000eb
	ldr      r1, [r4, #0x30]          ; 02097D78 301094e5
	cmp      r1, #0                   ; 02097D7C 000051e3
	beq      .loc_02097D8C            ; 02097D80 0100000a
	add      r0, r4, #0x40            ; 02097D84 400084e2
	blx      r1                       ; 02097D88 31ff2fe1
.loc_02097D8C:
	ldr      r0, [r4, #0x20]          ; 02097D8C 200094e5
	tst      r0, #0x100               ; 02097D90 010c10e3
	popeq    {r4, pc}                 ; 02097D94 1080bd08
	mov      r0, #0                   ; 02097D98 0000a0e3
	bl       SoundEffectPlay          ; 02097D9C 0cd1ffeb
	ldr      r0, [r4, #0x20]          ; 02097DA0 200094e5
	bic      r0, r0, #0x100           ; 02097DA4 010cc0e3
	str      r0, [r4, #0x20]          ; 02097DA8 200084e5
	pop      {r4, pc}                 ; 02097DAC 1080bde8
.loc_02097DB0:
	mvn      r0, #0                   ; 02097DB0 0000e0e3
	str      r0, [r4, #0x50]          ; 02097DB4 500084e5
	pop      {r4, pc}                 ; 02097DB8 1080bde8
.loc_02097DBC:
	mvn      r0, #0                   ; 02097DBC 0000e0e3
	bl       SoundEffectIsPlaying     ; 02097DC0 7ed1ffeb
	cmp      r0, #0                   ; 02097DC4 000050e3
	popne    {r4, pc}                 ; 02097DC8 1080bd18
	mov      r0, r4                   ; 02097DCC 0400a0e1
	bl       TaskDelete               ; 02097DD0 d084ffeb
	pop      {r4, pc}                 ; 02097DD4 1080bde8
	.word    0x00002710          ; 02097DD8


Sub_02097DDC::
; General logic (not yet identified)
; arm at 0x02097DDC, 0x54 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02097DDC 38402de9
	bl       TaskGetCurrent           ; 02097DE0 d684ffeb
	mov      r4, r0                   ; 02097DE4 0040a0e1
	ldr      r5, [r4, #0x3c]          ; 02097DE8 3c5094e5
	cmp      r5, #0                   ; 02097DEC 000055e3
	beq      .loc_02097DF8            ; 02097DF0 0000000a
	bl       AllocCountDec            ; 02097DF4 cd88ffeb
.loc_02097DF8:
	ldr      r0, [pc, #0x2c]          ; 02097DF8 2c009fe5
	mov      r1, r5                   ; 02097DFC 0510a0e1
	ldr      r0, [r0]                 ; 02097E00 000090e5
	bl       HeapFree                 ; 02097E04 3c42feeb
	ldr      r4, [r4, #0x38]          ; 02097E08 384094e5
	cmp      r4, #0                   ; 02097E0C 000054e3
	beq      .loc_02097E18            ; 02097E10 0000000a
	bl       AllocCountDec            ; 02097E14 c588ffeb
.loc_02097E18:
	ldr      r0, [pc, #0xc]           ; 02097E18 0c009fe5
	mov      r1, r4                   ; 02097E1C 0410a0e1
	ldr      r0, [r0]                 ; 02097E20 000090e5
	bl       HeapFree                 ; 02097E24 3442feeb
	pop      {r3, r4, r5, pc}         ; 02097E28 3880bde8
	.word    0x02173614          ; 02097E2C


Sub_02097E30::
; Uses multiply instructions
; arm at 0x02097E30, 0xD8 bytes
; calls: TouchGetFlag, TouchGetX, TouchGetY, CacheMpu_02097F08, Sub_02097FE8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02097E30 f8402de9
	mov      r6, r0                   ; 02097E34 0060a0e1
	ldr      r4, [r6, #0x38]          ; 02097E38 384096e5
	ldr      r5, [r6, #0x3c]          ; 02097E3C 3c5096e5
	bl       TouchGetFlag             ; 02097E40 468dffeb
	cmp      r0, #0                   ; 02097E44 000050e3
	beq      .loc_02097EF4            ; 02097E48 2900000a
	bl       TouchGetX                ; 02097E4C 578dffeb
	mov      r7, r0                   ; 02097E50 0070a0e1
	bl       TouchGetY                ; 02097E54 598dffeb
	mov      r2, r0                   ; 02097E58 0020a0e1
	mov      r0, r6                   ; 02097E5C 0600a0e1
	mov      r1, r7                   ; 02097E60 0710a0e1
	bl       CacheMpu_02097F08        ; 02097E64 270000eb
	ldr      r1, [r6, #0x48]          ; 02097E68 481096e5
	str      r0, [r6, #0x58]          ; 02097E6C 580086e5
	cmp      r1, r0                   ; 02097E70 000051e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02097E74 f880bd08
	cmn      r0, #1                   ; 02097E78 010070e3
	ldrne    r1, [r6, #0x4c]          ; 02097E7C 4c109615
	cmpne    r0, r1                   ; 02097E80 01005011
	beq      .loc_02097EB0            ; 02097E84 0900000a
	ldr      r3, [r6, #0x20]          ; 02097E88 203096e5
	tst      r3, #8                   ; 02097E8C 080013e3
	bne      .loc_02097EB0            ; 02097E90 0600001a
	ldr      r2, [r5, r0, lsl #2]     ; 02097E94 002195e7
	mov      r1, #0x18                ; 02097E98 1810a0e3
	mul      r1, r2, r1               ; 02097E9C 920101e0
	ldr      r1, [r4, r1]             ; 02097EA0 011094e7
	tst      r1, #8                   ; 02097EA4 080011e3
	orreq    r1, r3, #0x100           ; 02097EA8 011c8303
	streq    r1, [r6, #0x20]          ; 02097EAC 20108605
.loc_02097EB0:
	cmn      r0, #1                   ; 02097EB0 010070e3
	beq      .loc_02097EEC            ; 02097EB4 0c00000a
	ldr      r2, [r5, r0, lsl #2]     ; 02097EB8 002195e7
	mov      r1, #0x18                ; 02097EBC 1810a0e3
	mul      r3, r2, r1               ; 02097EC0 920103e0
	ldr      r2, [r4, r3]             ; 02097EC4 032094e7
	tst      r2, #8                   ; 02097EC8 080012e3
	bne      .loc_02097EEC            ; 02097ECC 0600001a
	ldr      r2, [r6, #0x4c]          ; 02097ED0 4c2096e5
	str      r2, [r6, #0x50]          ; 02097ED4 502086e5
	str      r0, [r6, #0x4c]          ; 02097ED8 4c0086e5
	ldr      r2, [r5, r0, lsl #2]     ; 02097EDC 002195e7
	mla      r1, r2, r1, r4           ; 02097EE0 924121e0
	ldrsh    r1, [r1, #4]             ; 02097EE4 f410d1e1
	str      r1, [r6, #0x54]          ; 02097EE8 541086e5
.loc_02097EEC:
	str      r0, [r6, #0x48]          ; 02097EEC 480086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02097EF0 f880bde8
.loc_02097EF4:
	mvn      r1, #0                   ; 02097EF4 0010e0e3
	mov      r0, r6                   ; 02097EF8 0600a0e1
	str      r1, [r6, #0x48]          ; 02097EFC 481086e5
	bl       Sub_02097FE8             ; 02097F00 380000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02097F04 f880bde8


CacheMpu_02097F08::
; Uses multiply instructions
; Contains a loop
; arm at 0x02097F08, 0xE0 bytes, class: cache_mpu
; calls: PointInQuad, CacheMpu_020852CC, CacheMpu_020AB90C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02097F08 f84f2de9
	mov      sl, r0                   ; 02097F0C 00a0a0e1
	ldr      r0, [sl, #0x34]          ; 02097F10 34009ae5
	mov      sb, r1                   ; 02097F14 0190a0e1
	mov      r8, r2                   ; 02097F18 0280a0e1
	cmp      r0, #0                   ; 02097F1C 000050e3
	ldr      r6, [sl, #0x38]          ; 02097F20 38609ae5
	ldr      r5, [sl, #0x3c]          ; 02097F24 3c509ae5
	mvn      r7, #0                   ; 02097F28 0070e0e3
	mov      r4, #0                   ; 02097F2C 0040a0e3
	ble      .loc_02097FE0            ; 02097F30 2a0000da
	mov      fp, #0x18                ; 02097F34 18b0a0e3
.loc_02097F38:
	ldr      r0, [r5, r4, lsl #2]     ; 02097F38 040195e7
	cmp      r0, r7                   ; 02097F3C 070050e1
	beq      .loc_02097FD0            ; 02097F40 2200000a
	mul      r1, r0, fp               ; 02097F44 900b01e0
	ldr      r0, [r6, r1]             ; 02097F48 010096e7
	add      ip, r6, r1               ; 02097F4C 01c086e0
	tst      r0, #0x20                ; 02097F50 200010e3
	bne      .loc_02097FD0            ; 02097F54 1d00001a
	tst      r0, #1                   ; 02097F58 010010e3
	beq      .loc_02097F84            ; 02097F5C 0800000a
	mov      r1, #0                   ; 02097F60 0010a0e3
	mov      r2, sb                   ; 02097F64 0920a0e1
	mov      r3, r8                   ; 02097F68 0830a0e1
	add      r0, ip, #8               ; 02097F6C 08008ce2
	bl       PointInQuad              ; 02097F70 db87ffeb
	cmp      r0, #0                   ; 02097F74 000050e3
	beq      .loc_02097FD0            ; 02097F78 1400000a
.loc_02097F7C:
	mov      r7, r4                   ; 02097F7C 0470a0e1
	b        .loc_02097FE0            ; 02097F80 160000ea
.loc_02097F84:
	tst      r0, #2                   ; 02097F84 020010e3
	beq      .loc_02097FA8            ; 02097F88 0600000a
	ldr      r0, [ip, #8]             ; 02097F8C 08009ce5
	mov      r1, sb                   ; 02097F90 0910a0e1
	mov      r2, r8                   ; 02097F94 0820a0e1
	bl       CacheMpu_020852CC        ; 02097F98 cbb4ffeb
	cmp      r0, #0                   ; 02097F9C 000050e3
	beq      .loc_02097FD0            ; 02097FA0 0a00000a
	b        .loc_02097F7C            ; 02097FA4 f4ffffea
.loc_02097FA8:
	tst      r0, #0x10                ; 02097FA8 100010e3
	beq      .loc_02097FD0            ; 02097FAC 0700000a
	ldr      r1, [ip, #8]             ; 02097FB0 08109ce5
	mov      r0, #0                   ; 02097FB4 0000a0e3
	mov      r2, sb                   ; 02097FB8 0920a0e1
	mov      r3, r8                   ; 02097FBC 0830a0e1
	bl       CacheMpu_020AB90C        ; 02097FC0 514e00eb
	cmp      r0, r7                   ; 02097FC4 070050e1
	movne    r7, r4                   ; 02097FC8 0470a011
	bne      .loc_02097FE0            ; 02097FCC 0300001a
.loc_02097FD0:
	ldr      r0, [sl, #0x34]          ; 02097FD0 34009ae5
	add      r4, r4, #1               ; 02097FD4 014084e2
	cmp      r4, r0                   ; 02097FD8 000054e1
	blt      .loc_02097F38            ; 02097FDC d5ffffba
.loc_02097FE0:
	mov      r0, r7                   ; 02097FE0 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02097FE4 f88fbde8


Sub_02097FE8::
; Uses multiply instructions
; Contains a loop
; arm at 0x02097FE8, 0x570 bytes
; calls: Sub_02098558, PadGetRepeat, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02097FE8 f04f2de9
	sub      sp, sp, #4               ; 02097FEC 04d04de2
	sub      sp, sp, #0x400           ; 02097FF0 01db4de2
	mov      sl, r0                   ; 02097FF4 00a0a0e1
	add      r4, sp, #4               ; 02097FF8 04408de2
	mov      fp, #0                   ; 02097FFC 00b0a0e3
	mvn      sb, #0                   ; 02098000 0090e0e3
	bl       Sub_02098558             ; 02098004 530100eb
	ldrsh    r8, [r0]                 ; 02098008 f080d0e1
	str      r0, [sp]                 ; 0209800C 00008de5
	add      r5, r0, #2               ; 02098010 025080e2
	cmp      r8, #0                   ; 02098014 000058e3
	addeq    sp, sp, #4               ; 02098018 04d08d02
	addeq    sp, sp, #0x400           ; 0209801C 01db8d02
	streq    fp, [sl, #0x4c]          ; 02098020 4cb08a05
	streq    sb, [sl, #0x48]          ; 02098024 48908a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02098028 f08fbd08
	ldr      r0, [sl, #0x4c]          ; 0209802C 4c009ae5
	cmp      r8, #0                   ; 02098030 000058e3
	lsl      r1, r0, #2               ; 02098034 0011a0e1
	add      r0, r5, r0, lsl #2       ; 02098038 000185e0
	ldrsh    r6, [r5, r1]             ; 0209803C f16095e1
	ldrsh    r7, [r0, #2]             ; 02098040 f270d0e1
	mov      r2, fp                   ; 02098044 0b20a0e1
	ble      .loc_020980A4            ; 02098048 150000da
	mov      r3, #1                   ; 0209804C 0130a0e3
.loc_02098050:
	lsl      r0, r2, #2               ; 02098050 0201a0e1
	ldrsh    r1, [r5, r0]             ; 02098054 f01095e1
	cmp      r1, sb                   ; 02098058 090051e1
	addeq    r0, r4, r2, lsl #4       ; 0209805C 02028400
	streq    fp, [r0, #0xc]           ; 02098060 0cb08005
	beq      .loc_02098098            ; 02098064 0b00000a
	add      r0, r5, r0               ; 02098068 000085e0
	ldrsh    r0, [r0, #2]             ; 0209806C f200d0e1
	sub      r1, r1, r6               ; 02098070 061041e0
	str      r1, [r4, r2, lsl #4]     ; 02098074 021284e7
	sub      r0, r0, r7               ; 02098078 070040e0
	mul      ip, r0, r0               ; 0209807C 90000ce0
	add      r1, r4, r2, lsl #4       ; 02098080 021284e0
	str      r0, [r1, #4]             ; 02098084 040081e5
	ldr      r0, [r4, r2, lsl #4]     ; 02098088 020294e7
	mla      ip, r0, r0, ip           ; 0209808C 90c02ce0
	str      ip, [r1, #8]             ; 02098090 08c081e5
	str      r3, [r1, #0xc]           ; 02098094 0c3081e5
.loc_02098098:
	add      r2, r2, #1               ; 02098098 012082e2
	cmp      r2, r8                   ; 0209809C 080052e1
	blt      .loc_02098050            ; 020980A0 eaffffba
.loc_020980A4:
	ldr      r0, [sl, #0x20]          ; 020980A4 20009ae5
	add      r4, sp, #4               ; 020980A8 04408de2
	tst      r0, #0x40                ; 020980AC 400010e3
	bne      .loc_020981B0            ; 020980B0 3e00001a
	bl       PadGetRepeat             ; 020980B4 cd88ffeb
	tst      r0, #0x10                ; 020980B8 100010e3
	beq      .loc_020981B0            ; 020980BC 3b00000a
	cmp      r8, #0                   ; 020980C0 000058e3
	ldr      r0, [pc, #0x484]         ; 020980C4 84049fe5
	mvn      sb, #0                   ; 020980C8 0090e0e3
	mov      r1, #0                   ; 020980CC 0010a0e3
	ble      .loc_0209812C            ; 020980D0 150000da
.loc_020980D4:
	add      r2, r4, r1, lsl #4       ; 020980D4 012284e0
	ldr      r2, [r2, #0xc]           ; 020980D8 0c2092e5
	cmp      r2, #0                   ; 020980DC 000052e3
	ldrne    r2, [r4, r1, lsl #4]     ; 020980E0 01229417
	cmpne    r2, #0                   ; 020980E4 00005213
	ble      .loc_02098120            ; 020980E8 0c0000da
	ldr      r2, [sl, #0x20]          ; 020980EC 20209ae5
	tst      r2, #2                   ; 020980F0 020012e3
	beq      .loc_02098108            ; 020980F4 0300000a
	add      r2, r5, r1, lsl #2       ; 020980F8 012185e0
	ldrsh    r2, [r2, #2]             ; 020980FC f220d2e1
	cmp      r7, r2                   ; 02098100 020057e1
	bne      .loc_02098120            ; 02098104 0500001a
.loc_02098108:
	add      r2, r4, r1, lsl #4       ; 02098108 012284e0
	ldr      r3, [r2, #8]             ; 0209810C 083092e5
	cmp      r3, r0                   ; 02098110 000053e1
	lsllt    r2, r1, #0x10            ; 02098114 0128a0b1
	movlt    r0, r3                   ; 02098118 0300a0b1
	asrlt    sb, r2, #0x10            ; 0209811C 4298a0b1
.loc_02098120:
	add      r1, r1, #1               ; 02098120 011081e2
	cmp      r1, r8                   ; 02098124 080051e1
	blt      .loc_020980D4            ; 02098128 e9ffffba
.loc_0209812C:
	cmn      sb, #1                   ; 0209812C 010079e3
	add      r1, sp, #4               ; 02098130 04108de2
	bne      .loc_020984D4            ; 02098134 e600001a
	ldr      r0, [sl, #0x20]          ; 02098138 20009ae5
	tst      r0, #0x11                ; 0209813C 110010e3
	bne      .loc_020984D4            ; 02098140 e300001a
	mov      r2, #0                   ; 02098144 0020a0e3
	mov      r3, r2                   ; 02098148 0230a0e1
	cmp      r8, #0                   ; 0209814C 000058e3
	ble      .loc_020984D4            ; 02098150 df0000da
	and      r0, r0, #2               ; 02098154 020000e2
.loc_02098158:
	add      r4, r1, r2, lsl #4       ; 02098158 024281e0
	ldr      r4, [r4, #0xc]           ; 0209815C 0c4094e5
	cmp      r4, #0                   ; 02098160 000054e3
	ldrne    r4, [r1, r2, lsl #4]     ; 02098164 02429117
	cmpne    r4, #0                   ; 02098168 00005413
	bge      .loc_020981A0            ; 0209816C 0b0000aa
	cmp      r0, #0                   ; 02098170 000050e3
	beq      .loc_02098188            ; 02098174 0300000a
	add      r4, r5, r2, lsl #2       ; 02098178 024185e0
	ldrsh    r4, [r4, #2]             ; 0209817C f240d4e1
	cmp      r7, r4                   ; 02098180 040057e1
	bne      .loc_020981A0            ; 02098184 0500001a
.loc_02098188:
	add      r4, r1, r2, lsl #4       ; 02098188 024281e0
	ldr      r6, [r4, #8]             ; 0209818C 086094e5
	cmp      r6, r3                   ; 02098190 030056e1
	lslgt    r4, r2, #0x10            ; 02098194 0248a0c1
	movgt    r3, r6                   ; 02098198 0630a0c1
	asrgt    sb, r4, #0x10            ; 0209819C 4498a0c1
.loc_020981A0:
	add      r2, r2, #1               ; 020981A0 012082e2
	cmp      r2, r8                   ; 020981A4 080052e1
	blt      .loc_02098158            ; 020981A8 eaffffba
	b        .loc_020984D4            ; 020981AC c80000ea
.loc_020981B0:
	ldr      r0, [sl, #0x20]          ; 020981B0 20009ae5
	tst      r0, #0x40                ; 020981B4 400010e3
	bne      .loc_020982B8            ; 020981B8 3e00001a
	bl       PadGetRepeat             ; 020981BC 8b88ffeb
	tst      r0, #0x20                ; 020981C0 200010e3
	beq      .loc_020982B8            ; 020981C4 3b00000a
	cmp      r8, #0                   ; 020981C8 000058e3
	ldr      r1, [pc, #0x37c]         ; 020981CC 7c139fe5
	mvn      sb, #0                   ; 020981D0 0090e0e3
	mov      r0, #0                   ; 020981D4 0000a0e3
	ble      .loc_02098234            ; 020981D8 150000da
.loc_020981DC:
	add      r2, r4, r0, lsl #4       ; 020981DC 002284e0
	ldr      r2, [r2, #0xc]           ; 020981E0 0c2092e5
	cmp      r2, #0                   ; 020981E4 000052e3
	ldrne    r2, [r4, r0, lsl #4]     ; 020981E8 00229417
	cmpne    r2, #0                   ; 020981EC 00005213
	bge      .loc_02098228            ; 020981F0 0c0000aa
	ldr      r2, [sl, #0x20]          ; 020981F4 20209ae5
	tst      r2, #2                   ; 020981F8 020012e3
	beq      .loc_02098210            ; 020981FC 0300000a
	add      r2, r5, r0, lsl #2       ; 02098200 002185e0
	ldrsh    r2, [r2, #2]             ; 02098204 f220d2e1
	cmp      r7, r2                   ; 02098208 020057e1
	bne      .loc_02098228            ; 0209820C 0500001a
.loc_02098210:
	add      r2, r4, r0, lsl #4       ; 02098210 002284e0
	ldr      r3, [r2, #8]             ; 02098214 083092e5
	cmp      r3, r1                   ; 02098218 010053e1
	lsllt    r2, r0, #0x10            ; 0209821C 0028a0b1
	movlt    r1, r3                   ; 02098220 0310a0b1
	asrlt    sb, r2, #0x10            ; 02098224 4298a0b1
.loc_02098228:
	add      r0, r0, #1               ; 02098228 010080e2
	cmp      r0, r8                   ; 0209822C 080050e1
	blt      .loc_020981DC            ; 02098230 e9ffffba
.loc_02098234:
	cmn      sb, #1                   ; 02098234 010079e3
	add      r1, sp, #4               ; 02098238 04108de2
	bne      .loc_020984D4            ; 0209823C a400001a
	ldr      r0, [sl, #0x20]          ; 02098240 20009ae5
	tst      r0, #0x11                ; 02098244 110010e3
	bne      .loc_020984D4            ; 02098248 a100001a
	mov      r2, #0                   ; 0209824C 0020a0e3
	mov      r3, r2                   ; 02098250 0230a0e1
	cmp      r8, #0                   ; 02098254 000058e3
	ble      .loc_020984D4            ; 02098258 9d0000da
	and      r0, r0, #2               ; 0209825C 020000e2
.loc_02098260:
	add      r4, r1, r2, lsl #4       ; 02098260 024281e0
	ldr      r4, [r4, #0xc]           ; 02098264 0c4094e5
	cmp      r4, #0                   ; 02098268 000054e3
	ldrne    r4, [r1, r2, lsl #4]     ; 0209826C 02429117
	cmpne    r4, #0                   ; 02098270 00005413
	ble      .loc_020982A8            ; 02098274 0b0000da
	cmp      r0, #0                   ; 02098278 000050e3
	beq      .loc_02098290            ; 0209827C 0300000a
	add      r4, r5, r2, lsl #2       ; 02098280 024185e0
	ldrsh    r4, [r4, #2]             ; 02098284 f240d4e1
	cmp      r7, r4                   ; 02098288 040057e1
	bne      .loc_020982A8            ; 0209828C 0500001a
.loc_02098290:
	add      r4, r1, r2, lsl #4       ; 02098290 024281e0
	ldr      r6, [r4, #8]             ; 02098294 086094e5
	cmp      r6, r3                   ; 02098298 030056e1
	lslgt    r4, r2, #0x10            ; 0209829C 0248a0c1
	movgt    r3, r6                   ; 020982A0 0630a0c1
	asrgt    sb, r4, #0x10            ; 020982A4 4498a0c1
.loc_020982A8:
	add      r2, r2, #1               ; 020982A8 012082e2
	cmp      r2, r8                   ; 020982AC 080052e1
	blt      .loc_02098260            ; 020982B0 eaffffba
	b        .loc_020984D4            ; 020982B4 860000ea
.loc_020982B8:
	ldr      r0, [sl, #0x20]          ; 020982B8 20009ae5
	tst      r0, #0x80                ; 020982BC 800010e3
	bne      .loc_020983C8            ; 020982C0 4000001a
	bl       PadGetRepeat             ; 020982C4 4988ffeb
	tst      r0, #0x80                ; 020982C8 800010e3
	beq      .loc_020983C8            ; 020982CC 3d00000a
	cmp      r8, #0                   ; 020982D0 000058e3
	ldr      r1, [pc, #0x274]         ; 020982D4 74129fe5
	mvn      sb, #0                   ; 020982D8 0090e0e3
	mov      r0, #0                   ; 020982DC 0000a0e3
	ble      .loc_02098340            ; 020982E0 160000da
.loc_020982E4:
	add      r3, r4, r0, lsl #4       ; 020982E4 003284e0
	ldr      r2, [r3, #0xc]           ; 020982E8 0c2093e5
	cmp      r2, #0                   ; 020982EC 000052e3
	ldrne    r2, [r3, #4]             ; 020982F0 04209315
	cmpne    r2, #0                   ; 020982F4 00005213
	ble      .loc_02098334            ; 020982F8 0d0000da
	lsl      r2, r0, #2               ; 020982FC 0021a0e1
	ldrsh    r3, [r5, r2]             ; 02098300 f23095e1
	ldr      r2, [sl, #0x20]          ; 02098304 20209ae5
	tst      r2, #4                   ; 02098308 040012e3
	sub      r2, r6, r3               ; 0209830C 032046e0
	beq      .loc_0209831C            ; 02098310 0100000a
	cmp      r2, #0                   ; 02098314 000052e3
	bne      .loc_02098334            ; 02098318 0500001a
.loc_0209831C:
	add      r2, r4, r0, lsl #4       ; 0209831C 002284e0
	ldr      r3, [r2, #8]             ; 02098320 083092e5
	cmp      r3, r1                   ; 02098324 010053e1
	lsllt    r2, r0, #0x10            ; 02098328 0028a0b1
	movlt    r1, r3                   ; 0209832C 0310a0b1
	asrlt    sb, r2, #0x10            ; 02098330 4298a0b1
.loc_02098334:
	add      r0, r0, #1               ; 02098334 010080e2
	cmp      r0, r8                   ; 02098338 080050e1
	blt      .loc_020982E4            ; 0209833C e8ffffba
.loc_02098340:
	cmn      sb, #1                   ; 02098340 010079e3
	add      r0, sp, #4               ; 02098344 04008de2
	bne      .loc_020984D4            ; 02098348 6100001a
	ldr      r3, [sl, #0x20]          ; 0209834C 20309ae5
	tst      r3, #0x21                ; 02098350 210013e3
	bne      .loc_020984D4            ; 02098354 5e00001a
	mov      r1, #0                   ; 02098358 0010a0e3
	mov      r2, r1                   ; 0209835C 0120a0e1
	cmp      r8, #0                   ; 02098360 000058e3
	ble      .loc_020984D4            ; 02098364 5a0000da
	and      r7, r3, #4               ; 02098368 047003e2
.loc_0209836C:
	add      r4, r0, r1, lsl #4       ; 0209836C 014280e0
	ldr      r3, [r4, #0xc]           ; 02098370 0c3094e5
	cmp      r3, #0                   ; 02098374 000053e3
	ldrne    r3, [r4, #4]             ; 02098378 04309415
	cmpne    r3, #0                   ; 0209837C 00005313
	bge      .loc_020983B8            ; 02098380 0c0000aa
	lsl      r3, r1, #2               ; 02098384 0131a0e1
	ldrsh    r3, [r5, r3]             ; 02098388 f33095e1
	cmp      r7, #0                   ; 0209838C 000057e3
	sub      r3, r3, r6               ; 02098390 063043e0
	beq      .loc_020983A0            ; 02098394 0100000a
	cmp      r3, #0                   ; 02098398 000053e3
	bne      .loc_020983B8            ; 0209839C 0500001a
.loc_020983A0:
	add      r3, r0, r1, lsl #4       ; 020983A0 013280e0
	ldr      r4, [r3, #8]             ; 020983A4 084093e5
	cmp      r4, r2                   ; 020983A8 020054e1
	lslgt    r3, r1, #0x10            ; 020983AC 0138a0c1
	movgt    r2, r4                   ; 020983B0 0420a0c1
	asrgt    sb, r3, #0x10            ; 020983B4 4398a0c1
.loc_020983B8:
	add      r1, r1, #1               ; 020983B8 011081e2
	cmp      r1, r8                   ; 020983BC 080051e1
	blt      .loc_0209836C            ; 020983C0 e9ffffba
	b        .loc_020984D4            ; 020983C4 420000ea
.loc_020983C8:
	ldr      r0, [sl, #0x20]          ; 020983C8 20009ae5
	tst      r0, #0x80                ; 020983CC 800010e3
	bne      .loc_020984D4            ; 020983D0 3f00001a
	bl       PadGetRepeat             ; 020983D4 0588ffeb
	tst      r0, #0x40                ; 020983D8 400010e3
	beq      .loc_020984D4            ; 020983DC 3c00000a
	cmp      r8, #0                   ; 020983E0 000058e3
	ldr      r1, [pc, #0x164]         ; 020983E4 64119fe5
	mvn      sb, #0                   ; 020983E8 0090e0e3
	mov      r0, #0                   ; 020983EC 0000a0e3
	ble      .loc_02098450            ; 020983F0 160000da
.loc_020983F4:
	add      r3, r4, r0, lsl #4       ; 020983F4 003284e0
	ldr      r2, [r3, #0xc]           ; 020983F8 0c2093e5
	cmp      r2, #0                   ; 020983FC 000052e3
	ldrne    r2, [r3, #4]             ; 02098400 04209315
	cmpne    r2, #0                   ; 02098404 00005213
	bge      .loc_02098444            ; 02098408 0d0000aa
	lsl      r2, r0, #2               ; 0209840C 0021a0e1
	ldrsh    r3, [r5, r2]             ; 02098410 f23095e1
	ldr      r2, [sl, #0x20]          ; 02098414 20209ae5
	tst      r2, #4                   ; 02098418 040012e3
	sub      r2, r3, r6               ; 0209841C 062043e0
	beq      .loc_0209842C            ; 02098420 0100000a
	cmp      r2, #0                   ; 02098424 000052e3
	bne      .loc_02098444            ; 02098428 0500001a
.loc_0209842C:
	add      r2, r4, r0, lsl #4       ; 0209842C 002284e0
	ldr      r3, [r2, #8]             ; 02098430 083092e5
	cmp      r3, r1                   ; 02098434 010053e1
	lsllt    r2, r0, #0x10            ; 02098438 0028a0b1
	movlt    r1, r3                   ; 0209843C 0310a0b1
	asrlt    sb, r2, #0x10            ; 02098440 4298a0b1
.loc_02098444:
	add      r0, r0, #1               ; 02098444 010080e2
	cmp      r0, r8                   ; 02098448 080050e1
	blt      .loc_020983F4            ; 0209844C e8ffffba
.loc_02098450:
	cmn      sb, #1                   ; 02098450 010079e3
	add      r0, sp, #4               ; 02098454 04008de2
	bne      .loc_020984D4            ; 02098458 1d00001a
	ldr      r3, [sl, #0x20]          ; 0209845C 20309ae5
	tst      r3, #0x21                ; 02098460 210013e3
	bne      .loc_020984D4            ; 02098464 1a00001a
	mov      r1, #0                   ; 02098468 0010a0e3
	mov      r2, r1                   ; 0209846C 0120a0e1
	cmp      r8, #0                   ; 02098470 000058e3
	ble      .loc_020984D4            ; 02098474 160000da
	and      r7, r3, #4               ; 02098478 047003e2
.loc_0209847C:
	add      r4, r0, r1, lsl #4       ; 0209847C 014280e0
	ldr      r3, [r4, #0xc]           ; 02098480 0c3094e5
	cmp      r3, #0                   ; 02098484 000053e3
	ldrne    r3, [r4, #4]             ; 02098488 04309415
	cmpne    r3, #0                   ; 0209848C 00005313
	ble      .loc_020984C8            ; 02098490 0c0000da
	lsl      r3, r1, #2               ; 02098494 0131a0e1
	ldrsh    r3, [r5, r3]             ; 02098498 f33095e1
	cmp      r7, #0                   ; 0209849C 000057e3
	sub      r3, r6, r3               ; 020984A0 033046e0
	beq      .loc_020984B0            ; 020984A4 0100000a
	cmp      r3, #0                   ; 020984A8 000053e3
	bne      .loc_020984C8            ; 020984AC 0500001a
.loc_020984B0:
	add      r3, r0, r1, lsl #4       ; 020984B0 013280e0
	ldr      r4, [r3, #8]             ; 020984B4 084093e5
	cmp      r4, r2                   ; 020984B8 020054e1
	lslgt    r3, r1, #0x10            ; 020984BC 0138a0c1
	movgt    r2, r4                   ; 020984C0 0420a0c1
	asrgt    sb, r3, #0x10            ; 020984C4 4398a0c1
.loc_020984C8:
	add      r1, r1, #1               ; 020984C8 011081e2
	cmp      r1, r8                   ; 020984CC 080051e1
	blt      .loc_0209847C            ; 020984D0 e9ffffba
.loc_020984D4:
	cmn      sb, #1                   ; 020984D4 010079e3
	beq      .loc_02098524            ; 020984D8 1100000a
	ldr      r0, [sl, #0x4c]          ; 020984DC 4c009ae5
	cmp      r0, sb                   ; 020984E0 090050e1
	beq      .loc_020984F8            ; 020984E4 0300000a
	ldr      r0, [sl, #0x20]          ; 020984E8 20009ae5
	tst      r0, #8                   ; 020984EC 080010e3
	orreq    r0, r0, #0x100           ; 020984F0 010c8003
	streq    r0, [sl, #0x20]          ; 020984F4 20008a05
.loc_020984F8:
	ldr      r1, [sl, #0x4c]          ; 020984F8 4c109ae5
	ldr      r0, [sl, #0x3c]          ; 020984FC 3c009ae5
	str      r1, [sl, #0x50]          ; 02098500 50108ae5
	str      sb, [sl, #0x4c]          ; 02098504 4c908ae5
	str      sb, [sl, #0x48]          ; 02098508 48908ae5
	ldr      r2, [sl, #0x38]          ; 0209850C 38209ae5
	ldr      r1, [r0, sb, lsl #2]     ; 02098510 091190e7
	mov      r0, #0x18                ; 02098514 1800a0e3
	mla      r0, r1, r0, r2           ; 02098518 912020e0
	ldrsh    r0, [r0, #4]             ; 0209851C f400d0e1
	str      r0, [sl, #0x54]          ; 02098520 54008ae5
.loc_02098524:
	ldr      r0, [sp]                 ; 02098524 00009de5
	cmp      r0, #0                   ; 02098528 000050e3
	beq      .loc_02098534            ; 0209852C 0000000a
	bl       AllocCountDec            ; 02098530 fe86ffeb
.loc_02098534:
	ldr      r0, [pc, #0x18]          ; 02098534 18009fe5
	ldr      r1, [sp]                 ; 02098538 00109de5
	ldr      r0, [r0]                 ; 0209853C 000090e5
	bl       HeapFree                 ; 02098540 6d40feeb
	add      sp, sp, #4               ; 02098544 04d08de2
	add      sp, sp, #0x400           ; 02098548 01db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209854C f08fbde8
	.word    0x000186A0          ; 02098550
	.word    0x02173614          ; 02098554


Sub_02098558::
; Uses multiply instructions
; Contains a loop
; arm at 0x02098558, 0x194 bytes
; calls: HeapAlloc, AllocCountInc, Sub_020ABA78, ActorGetPos, ObjGetPosition
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02098558 f84f2de9
	sub      sp, sp, #0x18            ; 0209855C 18d04de2
	ldr      r1, [pc, #0x17c]         ; 02098560 7c119fe5
	mov      sl, r0                   ; 02098564 00a0a0e1
	ldr      r0, [r1]                 ; 02098568 000091e5
	ldr      r1, [pc, #0x174]         ; 0209856C 74119fe5
	mov      r2, #4                   ; 02098570 0420a0e3
	ldr      fp, [sl, #0x38]          ; 02098574 38b09ae5
	ldr      r6, [sl, #0x3c]          ; 02098578 3c609ae5
	bl       HeapAlloc                ; 0209857C 5240feeb
	movs     r7, r0                   ; 02098580 0070b0e1
	beq      .loc_0209858C            ; 02098584 0000000a
	bl       AllocCountInc            ; 02098588 e286ffeb
.loc_0209858C:
	mov      r8, #0                   ; 0209858C 0080a0e3
	strh     r8, [r7]                 ; 02098590 b080c7e1
	mvn      r4, #0                   ; 02098594 0040e0e3
	b        .loc_020986C0            ; 02098598 480000ea
.loc_0209859C:
	lsl      sb, r8, #1               ; 0209859C 8890a0e1
	add      r1, r7, sb, lsl #1       ; 020985A0 891087e0
	strh     r4, [r1, #2]             ; 020985A4 b240c1e1
	strh     r4, [r1, #4]             ; 020985A8 b440c1e1
	ldr      r2, [r6, r8, lsl #2]     ; 020985AC 082196e7
	mov      r0, #0x18                ; 020985B0 1800a0e3
	mul      r0, r2, r0               ; 020985B4 920000e0
	add      r5, fp, r0               ; 020985B8 00508be0
	ldr      r0, [fp, r0]             ; 020985BC 00009be7
	cmp      r0, #0                   ; 020985C0 000050e3
	beq      .loc_020986BC            ; 020985C4 3c00000a
	tst      r0, #0x28                ; 020985C8 280010e3
	bne      .loc_020986BC            ; 020985CC 3a00001a
	add      r0, r8, #1               ; 020985D0 010088e2
	strh     r0, [r7]                 ; 020985D4 b000c7e1
	ldr      r0, [r5]                 ; 020985D8 000095e5
	tst      r0, #0x10                ; 020985DC 100010e3
	beq      .loc_02098630            ; 020985E0 1200000a
	mov      r0, #0                   ; 020985E4 0000a0e3
	add      r1, sp, #0x14            ; 020985E8 14108de2
	add      r2, sp, #0x10            ; 020985EC 10208de2
	bl       Sub_020ABA78             ; 020985F0 204d00eb
	ldr      r1, [r5, #8]             ; 020985F4 081095e5
	mov      r0, #0                   ; 020985F8 0000a0e3
	add      r2, sp, #0xc             ; 020985FC 0c208de2
	add      r3, sp, #8               ; 02098600 08308de2
	bl       ActorGetPos              ; 02098604 214c00eb
	ldr      r1, [sp, #0xc]           ; 02098608 0c109de5
	ldr      r0, [sp, #0x14]          ; 0209860C 14009de5
	add      r2, r7, sb, lsl #1       ; 02098610 892087e0
	sub      r0, r1, r0               ; 02098614 000041e0
	strh     r0, [r2, #2]             ; 02098618 b200c2e1
	ldr      r1, [sp, #8]             ; 0209861C 08109de5
	ldr      r0, [sp, #0x10]          ; 02098620 10009de5
	sub      r0, r1, r0               ; 02098624 000041e0
	strh     r0, [r2, #4]             ; 02098628 b400c2e1
	b        .loc_020986BC            ; 0209862C 220000ea
.loc_02098630:
	tst      r0, #2                   ; 02098630 020010e3
	beq      .loc_0209865C            ; 02098634 0800000a
	ldr      r0, [r5, #8]             ; 02098638 080095e5
	add      r1, sp, #4               ; 0209863C 04108de2
	add      r2, sp, #0               ; 02098640 00208de2
	bl       ObjGetPosition           ; 02098644 12b2ffeb
	ldr      r0, [sp, #4]             ; 02098648 04009de5
	add      r1, r7, sb, lsl #1       ; 0209864C 891087e0
	strh     r0, [r1, #2]             ; 02098650 b200c1e1
	ldr      r0, [sp]                 ; 02098654 00009de5
	b        .loc_020986B8            ; 02098658 160000ea
.loc_0209865C:
	tst      r0, #1                   ; 0209865C 010010e3
	beq      .loc_020986BC            ; 02098660 1500000a
	ldrsh    r0, [r5, #0xe]           ; 02098664 fe00d5e1
	ldrsh    sb, [r5, #0xc]           ; 02098668 fc90d5e1
	ldrsh    r3, [r5, #8]             ; 0209866C f830d5e1
	ldrsh    r2, [r5, #0xa]           ; 02098670 fa20d5e1
	add      r2, r3, r2               ; 02098674 022083e0
	add      r2, sb, r2               ; 02098678 022089e0
	add      r2, r0, r2               ; 0209867C 022080e0
	asr      r0, r2, #1               ; 02098680 c200a0e1
	add      r0, r2, r0, lsr #30      ; 02098684 200f82e0
	asr      r0, r0, #2               ; 02098688 4001a0e1
	strh     r0, [r1, #2]             ; 0209868C b200c1e1
	ldrsh    r0, [r5, #0x16]          ; 02098690 f601d5e1
	ldrsh    sb, [r5, #0x14]          ; 02098694 f491d5e1
	ldrsh    r3, [r5, #0x10]          ; 02098698 f031d5e1
	ldrsh    r2, [r5, #0x12]          ; 0209869C f221d5e1
	add      r2, r3, r2               ; 020986A0 022083e0
	add      r2, sb, r2               ; 020986A4 022089e0
	add      r2, r0, r2               ; 020986A8 022080e0
	asr      r0, r2, #1               ; 020986AC c200a0e1
	add      r0, r2, r0, lsr #30      ; 020986B0 200f82e0
	asr      r0, r0, #2               ; 020986B4 4001a0e1
.loc_020986B8:
	strh     r0, [r1, #4]             ; 020986B8 b400c1e1
.loc_020986BC:
	add      r8, r8, #1               ; 020986BC 018088e2
.loc_020986C0:
	ldr      r0, [sl, #0x34]          ; 020986C0 34009ae5
	cmp      r8, r0                   ; 020986C4 000058e1
	bge      .loc_020986D8            ; 020986C8 020000aa
	ldr      r0, [r6, r8, lsl #2]     ; 020986CC 080196e7
	cmp      r0, r4                   ; 020986D0 040050e1
	bne      .loc_0209859C            ; 020986D4 b0ffff1a
.loc_020986D8:
	mov      r0, r7                   ; 020986D8 0700a0e1
	add      sp, sp, #0x18            ; 020986DC 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020986E0 f88fbde8
	.word    0x02173614          ; 020986E4
	.word    0x00000101          ; 020986E8


Sub_020986EC::
; General logic (not yet identified)
; arm at 0x020986EC, 0x18 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020986EC 08402de9
	bl       TaskFindById             ; 020986F0 9982ffeb
	ldr      r1, [r0, #0x20]          ; 020986F4 201090e5
	orr      r1, r1, #0x100           ; 020986F8 011c81e3
	str      r1, [r0, #0x20]          ; 020986FC 201080e5
	pop      {r3, pc}                 ; 02098700 0880bde8


Sub_02098704::
; General logic (not yet identified)
; arm at 0x02098704, 0x2C bytes
; calls: PadGetPressed
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02098704 10402de9
	ldr      r0, [r0, #8]             ; 02098708 080090e5
	mov      r4, r1                   ; 0209870C 0140a0e1
	cmn      r0, #1                   ; 02098710 010070e3
	bne      .loc_02098728            ; 02098714 0300001a
	bl       PadGetPressed            ; 02098718 2887ffeb
	tst      r4, r0                   ; 0209871C 000014e1
	movne    r0, #1                   ; 02098720 0100a013
	popne    {r4, pc}                 ; 02098724 1080bd18
.loc_02098728:
	mov      r0, #0                   ; 02098728 0000a0e3
	pop      {r4, pc}                 ; 0209872C 1080bde8


Sub_02098730::
; General logic (not yet identified)
; arm at 0x02098730, 0x4C bytes
; calls: Thunk_0207B3A0
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02098730 10402de9
	mov      r4, r0                   ; 02098734 0040a0e1
	bl       Thunk_0207B3A0           ; 02098738 188bffeb
	cmp      r0, #0                   ; 0209873C 000050e3
	beq      .loc_02098774            ; 02098740 0b00000a
	ldr      r0, [r4, #0x18]          ; 02098744 180094e5
	cmn      r0, #1                   ; 02098748 010070e3
	beq      .loc_02098760            ; 0209874C 0300000a
	ldr      r1, [r4, #0xc]           ; 02098750 0c1094e5
	ldr      r0, [r4, #0x10]          ; 02098754 100094e5
	cmp      r1, r0                   ; 02098758 000051e1
	beq      .loc_0209876C            ; 0209875C 0200000a
.loc_02098760:
	ldr      r0, [r4]                 ; 02098760 000094e5
	tst      r0, #1                   ; 02098764 010010e3
	beq      .loc_02098774            ; 02098768 0100000a
.loc_0209876C:
	mov      r0, #1                   ; 0209876C 0100a0e3
	pop      {r4, pc}                 ; 02098770 1080bde8
.loc_02098774:
	mov      r0, #0                   ; 02098774 0000a0e3
	pop      {r4, pc}                 ; 02098778 1080bde8


Sub_0209877C::
; Leaf function (calls nothing)
; arm at 0x0209877C, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [r0, #8]             ; 0209877C 081090e5
	cmn      r1, #1                   ; 02098780 010071e3
	ldrne    r1, [r0, #0xc]           ; 02098784 0c109015
	ldrne    r0, [r0, #0x10]          ; 02098788 10009015
	cmpne    r1, r0                   ; 0209878C 00005111
	movne    r0, #1                   ; 02098790 0100a013
	moveq    r0, #0                   ; 02098794 0000a003
	bx       lr                       ; 02098798 1eff2fe1


Sub_0209879C::
; General logic (not yet identified)
; arm at 0x0209879C, 0x38 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0209879C 10402de9
	mov      r4, r1                   ; 020987A0 0140a0e1
	bl       TaskFindById             ; 020987A4 6c82ffeb
	cmp      r0, #0                   ; 020987A8 000050e3
	popeq    {r4, pc}                 ; 020987AC 1080bd08
	ldr      r2, [r0, #0x1c]          ; 020987B0 1c2090e5
	ldr      r1, [pc, #0x14]          ; 020987B4 14109fe5
	cmp      r2, r1                   ; 020987B8 010052e1
	popne    {r4, pc}                 ; 020987BC 1080bd18
	ldr      r0, [r0, #0x6c]          ; 020987C0 6c0090e5
	cmp      r0, #0                   ; 020987C4 000050e3
	strne    r4, [r0]                 ; 020987C8 00408015
	pop      {r4, pc}                 ; 020987CC 1080bde8
	.word    0x53454C54          ; 020987D0


Sub_020987D4::
; Uses multiply instructions
; arm at 0x020987D4, 0x5C bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020987D4 10402de9
	mov      r4, r1                   ; 020987D8 0140a0e1
	bl       TaskFindById             ; 020987DC 5e82ffeb
	cmp      r0, #0                   ; 020987E0 000050e3
	popeq    {r4, pc}                 ; 020987E4 1080bd08
	ldr      r2, [r0, #0x1c]          ; 020987E8 1c2090e5
	ldr      r1, [pc, #0x38]          ; 020987EC 38109fe5
	cmp      r2, r1                   ; 020987F0 010052e1
	popne    {r4, pc}                 ; 020987F4 1080bd18
	ldr      r2, [r0, #0x6c]          ; 020987F8 6c2090e5
	cmp      r2, #0                   ; 020987FC 000052e3
	popeq    {r4, pc}                 ; 02098800 1080bd08
	cmp      r4, #0                   ; 02098804 000054e3
	poplt    {r4, pc}                 ; 02098808 1080bdb8
	ldr      r1, [r0, #0x44]          ; 0209880C 441090e5
	cmp      r4, r1                   ; 02098810 010054e1
	ldrlt    r1, [r0, #0x38]          ; 02098814 381090b5
	movlt    r0, #0x18                ; 02098818 1800a0b3
	mlalt    r0, r4, r0, r1           ; 0209881C 941020b0
	ldrshlt  r0, [r0, #4]             ; 02098820 f400d0b1
	strlt    r0, [r2]                 ; 02098824 000082b5
	pop      {r4, pc}                 ; 02098828 1080bde8
	.word    0x53454C54          ; 0209882C


Sub_02098830::
; General logic (not yet identified)
; arm at 0x02098830, 0x30 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02098830 08402de9
	bl       TaskFindById             ; 02098834 4882ffeb
	cmp      r0, #0                   ; 02098838 000050e3
	popeq    {r3, pc}                 ; 0209883C 0880bd08
	ldr      r2, [r0, #0x1c]          ; 02098840 1c2090e5
	ldr      r1, [pc, #0xc]           ; 02098844 0c109fe5
	cmp      r2, r1                   ; 02098848 010052e1
	ldreq    r1, [pc, #8]             ; 0209884C 08109f05
	streq    r1, [r0, #0x28]          ; 02098850 28108005
	pop      {r3, pc}                 ; 02098854 0880bde8
	.word    0x53454C54          ; 02098858
	.word    0x0000270F          ; 0209885C


Sub_02098860::
; General logic (not yet identified)
; arm at 0x02098860, 0x3C bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02098860 08402de9
	bl       TaskFindById             ; 02098864 3c82ffeb
	cmp      r0, #0                   ; 02098868 000050e3
	popeq    {r3, pc}                 ; 0209886C 0880bd08
	ldr      r2, [r0, #0x1c]          ; 02098870 1c2090e5
	ldr      r1, [pc, #0x18]          ; 02098874 18109fe5
	cmp      r2, r1                   ; 02098878 010052e1
	ldreq    r2, [r0, #0x24]          ; 0209887C 24209005
	ldreq    r1, [pc, #0x10]          ; 02098880 10109f05
	cmpeq    r2, r1                   ; 02098884 01005201
	moveq    r1, #0xc8                ; 02098888 c810a003
	streq    r1, [r0, #0x28]          ; 0209888C 28108005
	pop      {r3, pc}                 ; 02098890 0880bde8
	.word    0x53454C54          ; 02098894
	.word    0x0000270F          ; 02098898


Sub_0209889C::
; General logic (not yet identified)
; arm at 0x0209889C, 0x18 bytes
; calls: TaskFindById, TaskDeleteById
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0209889C 10402de9
	mov      r4, r0                   ; 020988A0 0040a0e1
	bl       TaskFindById             ; 020988A4 2c82ffeb
	mov      r0, r4                   ; 020988A8 0400a0e1
	bl       TaskDeleteById           ; 020988AC 1d82ffeb
	pop      {r4, pc}                 ; 020988B0 1080bde8


Sub_020988B4::
; General logic (not yet identified)
; arm at 0x020988B4, 0x34 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020988B4 08402de9
	bl       TaskFindById             ; 020988B8 2782ffeb
	cmp      r0, #0                   ; 020988BC 000050e3
	beq      .loc_020988D4            ; 020988C0 0300000a
	ldr      r1, [r0, #0x1c]          ; 020988C4 1c1090e5
	ldr      r0, [pc, #0x14]          ; 020988C8 14009fe5
	cmp      r1, r0                   ; 020988CC 000051e1
	beq      .loc_020988DC            ; 020988D0 0100000a
.loc_020988D4:
	mov      r0, #1                   ; 020988D4 0100a0e3
	pop      {r3, pc}                 ; 020988D8 0880bde8
.loc_020988DC:
	mov      r0, #0                   ; 020988DC 0000a0e3
	pop      {r3, pc}                 ; 020988E0 0880bde8
	.word    0x53454C54          ; 020988E4


Sub_020988E8::
; General logic (not yet identified)
; arm at 0x020988E8, 0x34 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020988E8 08402de9
	bl       TaskFindById             ; 020988EC 1a82ffeb
	cmp      r0, #0                   ; 020988F0 000050e3
	beq      .loc_02098908            ; 020988F4 0300000a
	ldr      r2, [r0, #0x1c]          ; 020988F8 1c2090e5
	ldr      r1, [pc, #0x14]          ; 020988FC 14109fe5
	cmp      r2, r1                   ; 02098900 010052e1
	beq      .loc_02098910            ; 02098904 0100000a
.loc_02098908:
	mvn      r0, #0                   ; 02098908 0000e0e3
	pop      {r3, pc}                 ; 0209890C 0880bde8
.loc_02098910:
	ldr      r0, [r0, #0x4c]          ; 02098910 4c0090e5
	pop      {r3, pc}                 ; 02098914 0880bde8
	.word    0x53454C54          ; 02098918


Sub_0209891C::
; Uses multiply instructions
; arm at 0x0209891C, 0x4C bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0209891C 08402de9
	bl       TaskFindById             ; 02098920 0d82ffeb
	cmp      r0, #0                   ; 02098924 000050e3
	beq      .loc_0209893C            ; 02098928 0300000a
	ldr      r2, [r0, #0x1c]          ; 0209892C 1c2090e5
	ldr      r1, [pc, #0x2c]          ; 02098930 2c109fe5
	cmp      r2, r1                   ; 02098934 010052e1
	beq      .loc_02098944            ; 02098938 0100000a
.loc_0209893C:
	mvn      r0, #0                   ; 0209893C 0000e0e3
	pop      {r3, pc}                 ; 02098940 0880bde8
.loc_02098944:
	ldr      r2, [r0, #0x3c]          ; 02098944 3c2090e5
	ldr      r1, [r0, #0x4c]          ; 02098948 4c1090e5
	ldr      r3, [r0, #0x38]          ; 0209894C 383090e5
	ldr      r1, [r2, r1, lsl #2]     ; 02098950 011192e7
	mov      r0, #0x18                ; 02098954 1800a0e3
	mla      r0, r1, r0, r3           ; 02098958 913020e0
	ldrsh    r0, [r0, #4]             ; 0209895C f400d0e1
	pop      {r3, pc}                 ; 02098960 0880bde8
	.word    0x53454C54          ; 02098964


Sub_02098968::
; Uses multiply instructions
; Contains a loop
; arm at 0x02098968, 0x90 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02098968 70402de9
	mov      r4, r1                   ; 0209896C 0140a0e1
	bl       TaskFindById             ; 02098970 f981ffeb
	cmp      r0, #0                   ; 02098974 000050e3
	popeq    {r4, r5, r6, pc}         ; 02098978 7080bd08
	ldr      r2, [r0, #0x1c]          ; 0209897C 1c2090e5
	ldr      r1, [pc, #0x6c]          ; 02098980 6c109fe5
	cmp      r2, r1                   ; 02098984 010052e1
	popne    {r4, r5, r6, pc}         ; 02098988 7080bd18
	ldr      r6, [r0, #0x34]          ; 0209898C 346090e5
	mov      ip, #0                   ; 02098990 00c0a0e3
	cmp      r6, #0                   ; 02098994 000056e3
	pople    {r4, r5, r6, pc}         ; 02098998 7080bdd8
	ldr      lr, [r0, #0x38]          ; 0209899C 38e090e5
	ldr      r5, [r0, #0x3c]          ; 020989A0 3c5090e5
	mov      r1, #0x18                ; 020989A4 1810a0e3
.loc_020989A8:
	ldr      r3, [r5, ip, lsl #2]     ; 020989A8 0c3195e7
	mla      r2, r3, r1, lr           ; 020989AC 93e122e0
	ldrsh    r2, [r2, #4]             ; 020989B0 f420d2e1
	cmp      r4, r2                   ; 020989B4 020054e1
	bne      .loc_020989E4            ; 020989B8 0900001a
	ldr      r1, [r0, #0x4c]          ; 020989BC 4c1090e5
	cmp      r1, ip                   ; 020989C0 0c0051e1
	popeq    {r4, r5, r6, pc}         ; 020989C4 7080bd08
	str      r1, [r0, #0x50]          ; 020989C8 501080e5
	str      ip, [r0, #0x4c]          ; 020989CC 4cc080e5
	lsl      r1, r4, #0x10            ; 020989D0 0418a0e1
	str      ip, [r0, #0x48]          ; 020989D4 48c080e5
	asr      r1, r1, #0x10            ; 020989D8 4118a0e1
	str      r1, [r0, #0x54]          ; 020989DC 541080e5
	pop      {r4, r5, r6, pc}         ; 020989E0 7080bde8
.loc_020989E4:
	add      ip, ip, #1               ; 020989E4 01c08ce2
	cmp      ip, r6                   ; 020989E8 06005ce1
	blt      .loc_020989A8            ; 020989EC edffffba
	pop      {r4, r5, r6, pc}         ; 020989F0 7080bde8
	.word    0x53454C54          ; 020989F4


Sub_020989F8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020989F8, 0x78 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020989F8 38402de9
	mov      r4, r1                   ; 020989FC 0140a0e1
	bl       TaskFindById             ; 02098A00 d581ffeb
	cmp      r0, #0                   ; 02098A04 000050e3
	beq      .loc_02098A1C            ; 02098A08 0300000a
	ldr      r2, [r0, #0x1c]          ; 02098A0C 1c2090e5
	ldr      r1, [pc, #0x54]          ; 02098A10 54109fe5
	cmp      r2, r1                   ; 02098A14 010052e1
	beq      .loc_02098A24            ; 02098A18 0100000a
.loc_02098A1C:
	mov      r0, #0                   ; 02098A1C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02098A20 3880bde8
.loc_02098A24:
	ldr      r5, [r0, #0x34]          ; 02098A24 345090e5
	mov      r3, #0                   ; 02098A28 0030a0e3
	cmp      r5, #0                   ; 02098A2C 000055e3
	ble      .loc_02098A64            ; 02098A30 0b0000da
	ldr      ip, [r0, #0x38]          ; 02098A34 38c090e5
	ldr      lr, [r0, #0x3c]          ; 02098A38 3ce090e5
	mov      r0, #0x18                ; 02098A3C 1800a0e3
.loc_02098A40:
	ldr      r2, [lr, r3, lsl #2]     ; 02098A40 03219ee7
	mla      r1, r2, r0, ip           ; 02098A44 92c021e0
	ldrsh    r1, [r1, #4]             ; 02098A48 f410d1e1
	cmp      r4, r1                   ; 02098A4C 010054e1
	moveq    r0, #1                   ; 02098A50 0100a003
	popeq    {r3, r4, r5, pc}         ; 02098A54 3880bd08
	add      r3, r3, #1               ; 02098A58 013083e2
	cmp      r3, r5                   ; 02098A5C 050053e1
	blt      .loc_02098A40            ; 02098A60 f6ffffba
.loc_02098A64:
	mov      r0, #0                   ; 02098A64 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02098A68 3880bde8
	.word    0x53454C54          ; 02098A6C


Sub_02098A70::
; General logic (not yet identified)
; arm at 0x02098A70, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02098A70 0f002de9


Sub_02098A74::
; Uses multiply instructions
; Contains a loop
; arm at 0x02098A74, 0xF8 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02098A74 f8402de9
	mov      r5, r0                   ; 02098A78 0050a0e1
	ldr      r0, [sp, #0x30]          ; 02098A7C 30009de5
	bl       TaskFindById             ; 02098A80 b581ffeb
	cmp      r0, #0                   ; 02098A84 000050e3
	beq      .loc_02098A9C            ; 02098A88 0300000a
	ldr      r2, [r0, #0x1c]          ; 02098A8C 1c2090e5
	ldr      r1, [pc, #0xd0]          ; 02098A90 d0109fe5
	cmp      r2, r1                   ; 02098A94 010052e1
	beq      .loc_02098AAC            ; 02098A98 0300000a
.loc_02098A9C:
	mvn      r0, #0                   ; 02098A9C 0000e0e3
	pop      {r3, r4, r5, r6, r7, lr} ; 02098AA0 f840bde8
	add      sp, sp, #0x10            ; 02098AA4 10d08de2
	bx       lr                       ; 02098AA8 1eff2fe1
.loc_02098AAC:
	ldr      r7, [r0, #0x34]          ; 02098AAC 347090e5
	ldr      r6, [r0, #0x38]          ; 02098AB0 386090e5
	cmp      r7, #0                   ; 02098AB4 000057e3
	ldr      ip, [r0, #0x3c]          ; 02098AB8 3cc090e5
	mov      lr, #0                   ; 02098ABC 00e0a0e3
	ble      .loc_02098AE8            ; 02098AC0 080000da
	mov      r1, #0x18                ; 02098AC4 1810a0e3
.loc_02098AC8:
	mul      r3, lr, r1               ; 02098AC8 9e0103e0
	ldr      r2, [r6, r3]             ; 02098ACC 032096e7
	cmp      r2, #0                   ; 02098AD0 000052e3
	addeq    r4, r6, r3               ; 02098AD4 03408600
	beq      .loc_02098AE8            ; 02098AD8 0200000a
	add      lr, lr, #1               ; 02098ADC 01e08ee2
	cmp      lr, r7                   ; 02098AE0 07005ee1
	blt      .loc_02098AC8            ; 02098AE4 f7ffffba
.loc_02098AE8:
	cmp      r7, #0                   ; 02098AE8 000057e3
	mov      r1, #0                   ; 02098AEC 0010a0e3
	ble      .loc_02098B58            ; 02098AF0 180000da
	mvn      r2, #0                   ; 02098AF4 0020e0e3
.loc_02098AF8:
	ldr      r3, [ip, r1, lsl #2]     ; 02098AF8 01319ce7
	cmp      r3, r2                   ; 02098AFC 020053e1
	bne      .loc_02098B4C            ; 02098B00 1100001a
	ldrh     r2, [sp, #0x2c]          ; 02098B04 bc22dde1
	str      lr, [ip, r1, lsl #2]     ; 02098B08 01e18ce7
	add      r6, sp, #0x1c            ; 02098B0C 1c608de2
	orr      r2, r2, #1               ; 02098B10 012082e3
	str      r2, [r4]                 ; 02098B14 002084e5
	add      lr, r4, #8               ; 02098B18 08e084e2
	mov      ip, #4                   ; 02098B1C 04c0a0e3
.loc_02098B20:
	ldrh     r2, [r6, #2]             ; 02098B20 b220d6e1
	ldrh     r3, [r6], #4             ; 02098B24 b430d6e0
	subs     ip, ip, #1               ; 02098B28 01c05ce2
	strh     r2, [lr, #2]             ; 02098B2C b220cee1
	strh     r3, [lr], #4             ; 02098B30 b430cee0
	bne      .loc_02098B20            ; 02098B34 f9ffff1a
	strh     r5, [r4, #4]             ; 02098B38 b450c4e1
	ldr      r2, [r0, #0x44]          ; 02098B3C 442090e5
	add      r2, r2, #1               ; 02098B40 012082e2
	str      r2, [r0, #0x44]          ; 02098B44 442080e5
	b        .loc_02098B58            ; 02098B48 020000ea
.loc_02098B4C:
	add      r1, r1, #1               ; 02098B4C 011081e2
	cmp      r1, r7                   ; 02098B50 070051e1
	blt      .loc_02098AF8            ; 02098B54 e7ffffba
.loc_02098B58:
	mov      r0, r1                   ; 02098B58 0100a0e1
	pop      {r3, r4, r5, r6, r7, lr} ; 02098B5C f840bde8
	add      sp, sp, #0x10            ; 02098B60 10d08de2
	bx       lr                       ; 02098B64 1eff2fe1
	.word    0x53454C54          ; 02098B68


Sub_02098B6C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02098B6C, 0xCC bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02098B6C f8432de9
	mov      r7, r0                   ; 02098B70 0070a0e1
	mov      r0, r3                   ; 02098B74 0300a0e1
	mov      r6, r1                   ; 02098B78 0160a0e1
	mov      r5, r2                   ; 02098B7C 0250a0e1
	bl       TaskFindById             ; 02098B80 7581ffeb
	cmp      r0, #0                   ; 02098B84 000050e3
	beq      .loc_02098B9C            ; 02098B88 0300000a
	ldr      r2, [r0, #0x1c]          ; 02098B8C 1c2090e5
	ldr      r1, [pc, #0x9c]          ; 02098B90 9c109fe5
	cmp      r2, r1                   ; 02098B94 010052e1
	beq      .loc_02098BA4            ; 02098B98 0100000a
.loc_02098B9C:
	mvn      r0, #0                   ; 02098B9C 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02098BA0 f883bde8
.loc_02098BA4:
	ldr      r1, [r0, #0x34]          ; 02098BA4 341090e5
	ldr      lr, [r0, #0x38]          ; 02098BA8 38e090e5
	cmp      r1, #0                   ; 02098BAC 000051e3
	ldr      r8, [r0, #0x3c]          ; 02098BB0 3c8090e5
	mov      sb, #0                   ; 02098BB4 0090a0e3
	ble      .loc_02098BE0            ; 02098BB8 080000da
	mov      r2, #0x18                ; 02098BBC 1820a0e3
.loc_02098BC0:
	mul      ip, sb, r2               ; 02098BC0 99020ce0
	ldr      r3, [lr, ip]             ; 02098BC4 0c309ee7
	cmp      r3, #0                   ; 02098BC8 000053e3
	addeq    r4, lr, ip               ; 02098BCC 0c408e00
	beq      .loc_02098BE0            ; 02098BD0 0200000a
	add      sb, sb, #1               ; 02098BD4 019089e2
	cmp      sb, r1                   ; 02098BD8 010059e1
	blt      .loc_02098BC0            ; 02098BDC f7ffffba
.loc_02098BE0:
	cmp      r1, #0                   ; 02098BE0 000051e3
	mov      ip, #0                   ; 02098BE4 00c0a0e3
	ble      .loc_02098C2C            ; 02098BE8 0f0000da
	mvn      r2, #0                   ; 02098BEC 0020e0e3
.loc_02098BF0:
	ldr      r3, [r8, ip, lsl #2]     ; 02098BF0 0c3198e7
	cmp      r3, r2                   ; 02098BF4 020053e1
	bne      .loc_02098C20            ; 02098BF8 0800001a
	str      sb, [r8, ip, lsl #2]     ; 02098BFC 0c9188e7
	orr      r1, r5, #2               ; 02098C00 021085e3
	str      r1, [r4]                 ; 02098C04 001084e5
	str      r6, [r4, #8]             ; 02098C08 086084e5
	strh     r7, [r4, #4]             ; 02098C0C b470c4e1
	ldr      r1, [r0, #0x44]          ; 02098C10 441090e5
	add      r1, r1, #1               ; 02098C14 011081e2
	str      r1, [r0, #0x44]          ; 02098C18 441080e5
	b        .loc_02098C2C            ; 02098C1C 020000ea
.loc_02098C20:
	add      ip, ip, #1               ; 02098C20 01c08ce2
	cmp      ip, r1                   ; 02098C24 01005ce1
	blt      .loc_02098BF0            ; 02098C28 f0ffffba
.loc_02098C2C:
	mov      r0, ip                   ; 02098C2C 0c00a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02098C30 f883bde8
	.word    0x53454C54          ; 02098C34


Sub_02098C38::
; Uses multiply instructions
; Contains a loop
; arm at 0x02098C38, 0xCC bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02098C38 f8432de9
	mov      r7, r0                   ; 02098C3C 0070a0e1
	mov      r0, r3                   ; 02098C40 0300a0e1
	mov      r6, r1                   ; 02098C44 0160a0e1
	mov      r5, r2                   ; 02098C48 0250a0e1
	bl       TaskFindById             ; 02098C4C 4281ffeb
	cmp      r0, #0                   ; 02098C50 000050e3
	beq      .loc_02098C68            ; 02098C54 0300000a
	ldr      r2, [r0, #0x1c]          ; 02098C58 1c2090e5
	ldr      r1, [pc, #0x9c]          ; 02098C5C 9c109fe5
	cmp      r2, r1                   ; 02098C60 010052e1
	beq      .loc_02098C70            ; 02098C64 0100000a
.loc_02098C68:
	mvn      r0, #0                   ; 02098C68 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02098C6C f883bde8
.loc_02098C70:
	ldr      r1, [r0, #0x34]          ; 02098C70 341090e5
	ldr      lr, [r0, #0x38]          ; 02098C74 38e090e5
	cmp      r1, #0                   ; 02098C78 000051e3
	ldr      r8, [r0, #0x3c]          ; 02098C7C 3c8090e5
	mov      sb, #0                   ; 02098C80 0090a0e3
	ble      .loc_02098CAC            ; 02098C84 080000da
	mov      r2, #0x18                ; 02098C88 1820a0e3
.loc_02098C8C:
	mul      ip, sb, r2               ; 02098C8C 99020ce0
	ldr      r3, [lr, ip]             ; 02098C90 0c309ee7
	cmp      r3, #0                   ; 02098C94 000053e3
	addeq    r4, lr, ip               ; 02098C98 0c408e00
	beq      .loc_02098CAC            ; 02098C9C 0200000a
	add      sb, sb, #1               ; 02098CA0 019089e2
	cmp      sb, r1                   ; 02098CA4 010059e1
	blt      .loc_02098C8C            ; 02098CA8 f7ffffba
.loc_02098CAC:
	cmp      r1, #0                   ; 02098CAC 000051e3
	mov      ip, #0                   ; 02098CB0 00c0a0e3
	ble      .loc_02098CF8            ; 02098CB4 0f0000da
	mvn      r2, #0                   ; 02098CB8 0020e0e3
.loc_02098CBC:
	ldr      r3, [r8, ip, lsl #2]     ; 02098CBC 0c3198e7
	cmp      r3, r2                   ; 02098CC0 020053e1
	bne      .loc_02098CEC            ; 02098CC4 0800001a
	str      sb, [r8, ip, lsl #2]     ; 02098CC8 0c9188e7
	orr      r1, r5, #0x10            ; 02098CCC 101085e3
	str      r1, [r4]                 ; 02098CD0 001084e5
	str      r6, [r4, #8]             ; 02098CD4 086084e5
	strh     r7, [r4, #4]             ; 02098CD8 b470c4e1
	ldr      r1, [r0, #0x44]          ; 02098CDC 441090e5
	add      r1, r1, #1               ; 02098CE0 011081e2
	str      r1, [r0, #0x44]          ; 02098CE4 441080e5
	b        .loc_02098CF8            ; 02098CE8 020000ea
.loc_02098CEC:
	add      ip, ip, #1               ; 02098CEC 01c08ce2
	cmp      ip, r1                   ; 02098CF0 01005ce1
	blt      .loc_02098CBC            ; 02098CF4 f0ffffba
.loc_02098CF8:
	mov      r0, ip                   ; 02098CF8 0c00a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02098CFC f883bde8
	.word    0x53454C54          ; 02098D00


Sub_02098D04::
; General logic (not yet identified)
; arm at 0x02098D04, 0x4 bytes
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02098D04 0f002de9


Sub_02098D08::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02098D08, 0xAC bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02098D08 38402de9
	sub      sp, sp, #0x10            ; 02098D0C 10d04de2
	ldrsh    ip, [sp, #0x28]          ; 02098D10 f8c2dde1
	tst      r3, #1                   ; 02098D14 010013e3
	movne    r5, #8                   ; 02098D18 0850a013
	ldrsh    r2, [sp, #0x26]          ; 02098D1C f622dde1
	ldrsh    r1, [sp, #0x2a]          ; 02098D20 fa12dde1
	moveq    r5, #1                   ; 02098D24 0150a003
	ldrsh    r4, [sp, #0x24]          ; 02098D28 f442dde1
	add      r1, r2, r1               ; 02098D2C 011082e0
	mul      r3, r2, r5               ; 02098D30 920503e0
	add      r2, r4, ip               ; 02098D34 0c2084e0
	mul      ip, r5, r2               ; 02098D38 95020ce0
	mul      lr, r4, r5               ; 02098D3C 94050ee0
	mul      r2, r5, r1               ; 02098D40 950102e0
	lsl      r1, lr, #0x10            ; 02098D44 0e18a0e1
	asr      r4, r1, #0x10            ; 02098D48 4148a0e1
	lsl      r1, ip, #0x10            ; 02098D4C 0c18a0e1
	asr      lr, r1, #0x10            ; 02098D50 41e8a0e1
	lsl      r1, r3, #0x10            ; 02098D54 0318a0e1
	asr      r3, r1, #0x10            ; 02098D58 4138a0e1
	lsl      r1, r2, #0x10            ; 02098D5C 0218a0e1
	asr      r1, r1, #0x10            ; 02098D60 4118a0e1
	add      ip, sp, #0               ; 02098D64 00c08de2
	strh     r4, [sp]                 ; 02098D68 b040cde1
	strh     lr, [sp, #2]             ; 02098D6C b2e0cde1
	strh     lr, [sp, #4]             ; 02098D70 b4e0cde1
	strh     r4, [sp, #6]             ; 02098D74 b640cde1
	strh     r3, [sp, #8]             ; 02098D78 b830cde1
	strh     r3, [sp, #0xa]           ; 02098D7C ba30cde1
	strh     r1, [sp, #0xc]           ; 02098D80 bc10cde1
	strh     r1, [sp, #0xe]           ; 02098D84 be10cde1
	mov      r3, #4                   ; 02098D88 0430a0e3
.loc_02098D8C:
	ldrh     r1, [ip, #2]             ; 02098D8C b210dce1
	ldrh     r2, [ip], #4             ; 02098D90 b420dce0
	subs     r3, r3, #1               ; 02098D94 013053e2
	strh     r1, [r0, #2]             ; 02098D98 b210c0e1
	strh     r2, [r0], #4             ; 02098D9C b420c0e0
	bne      .loc_02098D8C            ; 02098DA0 f9ffff1a
	add      sp, sp, #0x10            ; 02098DA4 10d08de2
	pop      {r3, r4, r5, lr}         ; 02098DA8 3840bde8
	add      sp, sp, #0x10            ; 02098DAC 10d08de2
	bx       lr                       ; 02098DB0 1eff2fe1


CacheMpu_02098DB4::
; General logic (not yet identified)
; arm at 0x02098DB4, 0x3C bytes, class: cache_mpu
; calls: Thunk_0207B370, TouchGetX, TouchGetY, CacheMpu_020852CC
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02098DB4 38402de9
	mov      r5, r0                   ; 02098DB8 0050a0e1
	bl       Thunk_0207B370           ; 02098DBC 6b89ffeb
	cmp      r0, #0                   ; 02098DC0 000050e3
	cmnne    r5, #1                   ; 02098DC4 01007513
	moveq    r0, #0                   ; 02098DC8 0000a003
	popeq    {r3, r4, r5, pc}         ; 02098DCC 3880bd08
	bl       TouchGetX                ; 02098DD0 7689ffeb
	mov      r4, r0                   ; 02098DD4 0040a0e1
	bl       TouchGetY                ; 02098DD8 7889ffeb
	mov      r2, r0                   ; 02098DDC 0020a0e1
	mov      r0, r5                   ; 02098DE0 0500a0e1
	mov      r1, r4                   ; 02098DE4 0410a0e1
	bl       CacheMpu_020852CC        ; 02098DE8 37b1ffeb
	pop      {r3, r4, r5, pc}         ; 02098DEC 3880bde8


ScriptSub_02098DF0::
; General logic (not yet identified)
; arm at 0x02098DF0, 0x3C bytes, class: cache_mpu
; calls: Thunk_0207B3A0, TouchGetX, TouchGetY, CacheMpu_020852CC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02098DF0 38402de9
	mov      r5, r0                   ; 02098DF4 0050a0e1
	bl       Thunk_0207B3A0           ; 02098DF8 6889ffeb
	cmp      r0, #0                   ; 02098DFC 000050e3
	cmnne    r5, #1                   ; 02098E00 01007513
	moveq    r0, #0                   ; 02098E04 0000a003
	popeq    {r3, r4, r5, pc}         ; 02098E08 3880bd08
	bl       TouchGetX                ; 02098E0C 6789ffeb
	mov      r4, r0                   ; 02098E10 0040a0e1
	bl       TouchGetY                ; 02098E14 6989ffeb
	mov      r2, r0                   ; 02098E18 0020a0e1
	mov      r0, r5                   ; 02098E1C 0500a0e1
	mov      r1, r4                   ; 02098E20 0410a0e1
	bl       CacheMpu_020852CC        ; 02098E24 28b1ffeb
	pop      {r3, r4, r5, pc}         ; 02098E28 3880bde8

