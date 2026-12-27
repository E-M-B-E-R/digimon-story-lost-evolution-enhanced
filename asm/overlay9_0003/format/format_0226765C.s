; format/format_0226765C.s  0x0226765C-0x022691A8  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


NetMatchingDebugPrint::
; References strings: "step=%d" | "myAid=%d" | "opAid=%d"
; Uses multiply instructions
; Contains a loop
; arm at 0x0226765C, 0x710 bytes, class: format
; calls: Thunk_02265628, NetSub_02265648, WhDecideChannel, WhSetupConnectionA, Thunk_02265638, Thunk_02265618, WHFinalize, NetSub_0226565C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0226765C f8432de9
	sub      sp, sp, #8               ; 02267660 08d04de2
	ldr      r1, [pc, #0x6c8]         ; 02267664 c8169fe5
	mov      r8, r0                   ; 02267668 0080a0e1
	ldr      r7, [r1, #4]             ; 0226766C 047091e5
	mov      r4, #0                   ; 02267670 0040a0e3
	cmp      r7, #0                   ; 02267674 000057e3
	addeq    sp, sp, #8               ; 02267678 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226767C f883bd08
	mov      r6, r4                   ; 02267680 0460a0e1
	ldr      r3, [r8, #0x20]          ; 02267684 203098e5
	; string "step=%d"
	ldr      r2, [pc, #0x6a8]         ; 02267688 a8269fe5
	mov      r0, r6                   ; 0226768C 0600a0e1
	mov      r1, #2                   ; 02267690 0210a0e3
	bl       Thunk_0207B40C           ; 02267694 5c4ff8eb
	ldrsb    r3, [r7, #0x39]          ; 02267698 d933d7e1
	; string "myAid=%d"
	ldr      r2, [pc, #0x698]         ; 0226769C 98269fe5
	mov      r0, r6                   ; 022676A0 0600a0e1
	mov      r1, #3                   ; 022676A4 0310a0e3
	bl       Thunk_0207B40C           ; 022676A8 574ff8eb
	ldrsb    r3, [r7, #0x3a]          ; 022676AC da33d7e1
	; string "opAid=%d"
	ldr      r2, [pc, #0x688]         ; 022676B0 88269fe5
	mov      r0, r6                   ; 022676B4 0600a0e1
	mov      r1, #4                   ; 022676B8 0410a0e3
	bl       Thunk_0207B40C           ; 022676BC 524ff8eb
	add      r0, r7, #0x100           ; 022676C0 010c87e2
	ldrsh    r2, [r0, #0x40]          ; 022676C4 f024d0e1
	mov      r0, r6                   ; 022676C8 0600a0e1
	mov      r1, #5                   ; 022676CC 0510a0e3
	str      r2, [sp]                 ; 022676D0 00208de5
	ldrh     r3, [r7, #0xc8]          ; 022676D4 b83cd7e1
	; string "0)tgid=0x%08X count=%d"
	ldr      r2, [pc, #0x664]         ; 022676D8 64269fe5
	bl       Thunk_0207B40C           ; 022676DC 4a4ff8eb
	add      r0, r7, #0x200           ; 022676E0 020c87e2
	ldrsh    r2, [r0, #4]             ; 022676E4 f420d0e1
	add      r3, r7, #0x100           ; 022676E8 013c87e2
	mov      r0, r6                   ; 022676EC 0600a0e1
	str      r2, [sp]                 ; 022676F0 00208de5
	ldrh     r3, [r3, #0x8c]          ; 022676F4 bc38d3e1
	; string "1)tgid=0x%08X count=%d"
	ldr      r2, [pc, #0x648]         ; 022676F8 48269fe5
	mov      r1, #6                   ; 022676FC 0610a0e3
	bl       Thunk_0207B40C           ; 02267700 414ff8eb
	add      r2, r7, #0x200           ; 02267704 022c87e2
	ldrsh    r3, [r2, #0xc8]          ; 02267708 f83cd2e1
	mov      r0, r6                   ; 0226770C 0600a0e1
	mov      r1, #7                   ; 02267710 0710a0e3
	str      r3, [sp]                 ; 02267714 00308de5
	ldrh     r3, [r2, #0x50]          ; 02267718 b035d2e1
	; string "2)tgid=0x%08X count=%d"
	ldr      r2, [pc, #0x628]         ; 0226771C 28269fe5
	bl       Thunk_0207B40C           ; 02267720 394ff8eb
	add      r2, r7, #0x300           ; 02267724 032c87e2
	ldrsh    r3, [r2, #0x8c]          ; 02267728 fc38d2e1
	mov      r0, r6                   ; 0226772C 0600a0e1
	mov      r1, #8                   ; 02267730 0810a0e3
	str      r3, [sp]                 ; 02267734 00308de5
	ldrh     r3, [r2, #0x14]          ; 02267738 b431d2e1
	; string "3)tgid=0x%08X count=%d"
	ldr      r2, [pc, #0x60c]         ; 0226773C 0c269fe5
	bl       Thunk_0207B40C           ; 02267740 314ff8eb
	ldr      r0, [r7, #0x418]         ; 02267744 180497e5
	bic      r0, r0, #1               ; 02267748 0100c0e3
	str      r0, [r7, #0x418]         ; 0226774C 180487e5
	bl       Thunk_02265628           ; 02267750 b4f7ffeb
	mov      r5, r0                   ; 02267754 0050a0e1
	cmp      r5, #0xa                 ; 02267758 0a0055e3
	addls    pc, pc, r5, lsl #2       ; 0226775C 05f18f90
	b        .loc_022677CC            ; 02267760 190000ea
.loc_02267764:
	b        .loc_022677CC            ; 02267764 180000ea
.loc_02267768:
	b        .loc_022677CC            ; 02267768 170000ea
.loc_0226776C:
	b        .loc_022677CC            ; 0226776C 160000ea
.loc_02267770:
	b        .loc_022677CC            ; 02267770 150000ea
.loc_02267774:
	b        .loc_022677CC            ; 02267774 140000ea
.loc_02267778:
	b        .loc_022677CC            ; 02267778 130000ea
.loc_0226777C:
	b        .loc_022677CC            ; 0226777C 120000ea
.loc_02267780:
	b        .loc_022677AC            ; 02267780 090000ea
.loc_02267784:
	b        .loc_02267790            ; 02267784 010000ea
.loc_02267788:
	b        .loc_02267790            ; 02267788 000000ea
.loc_0226778C:
	b        .loc_02267790            ; 0226778C ffffffea
.loc_02267790:
	bl       NetSub_02265648          ; 02267790 acf7ffeb
	mov      r6, r0                   ; 02267794 0060a0e1
	cmp      r5, #0xa                 ; 02267798 0a0055e3
	ldreq    r0, [r7, #0x418]         ; 0226779C 18049705
	orreq    r0, r0, #0x2000          ; 022677A0 020a8003
	streq    r0, [r7, #0x418]         ; 022677A4 18048705
	b        .loc_022677CC            ; 022677A8 070000ea
.loc_022677AC:
	bl       WhDecideChannel          ; 022677AC 3ff8ffeb
	mov      sb, r0                   ; 022677B0 0090a0e1
	bl       Sub_020123D8             ; 022677B4 07abf6eb
	strh     r0, [r7]                 ; 022677B8 b000c7e1
	ldrh     r1, [r7]                 ; 022677BC b010d7e1
	mov      r0, r6                   ; 022677C0 0600a0e1
	mov      r2, sb                   ; 022677C4 0920a0e1
	bl       WhSetupConnectionA       ; 022677C8 e3f8ffeb
.loc_022677CC:
	ldr      r0, [r8, #0x20]          ; 022677CC 200098e5
	cmp      r0, #0xb                 ; 022677D0 0b0050e3
	beq      .loc_022677E0            ; 022677D4 0100000a
	cmp      r0, #0xc                 ; 022677D8 0c0050e3
	bne      .loc_0226780C            ; 022677DC 0a00001a
.loc_022677E0:
	bl       Thunk_02265638           ; 022677E0 94f7ffeb
	cmp      r0, #0                   ; 022677E4 000050e3
	bne      .loc_0226780C            ; 022677E8 0700001a
	bl       Thunk_02265618           ; 022677EC 89f7ffeb
	bl       Sub_0201981C             ; 022677F0 09c8f6eb
	sub      r0, r0, #1               ; 022677F4 010040e2
	tst      r0, #0xff                ; 022677F8 ff0010e3
	bne      .loc_0226780C            ; 022677FC 0200001a
	ldr      r0, [r7, #0x418]         ; 02267800 180497e5
	tst      r0, #0x200               ; 02267804 020c10e3
	moveq    r6, #0x1b                ; 02267808 1b60a003
.loc_0226780C:
	cmp      r6, #0                   ; 0226780C 000056e3
	beq      .loc_02267824            ; 02267810 0300000a
	str      r6, [r8, #0x24]          ; 02267814 246088e5
	bl       WHFinalize               ; 02267818 70f9ffeb
	mov      r0, #0xe                 ; 0226781C 0e00a0e3
	str      r0, [r8, #0x20]          ; 02267820 200088e5
.loc_02267824:
	ldr      r0, [r8, #0x20]          ; 02267824 200098e5
	cmp      r0, #0xe                 ; 02267828 0e0050e3
	addls    pc, pc, r0, lsl #2       ; 0226782C 00f18f90
	b        .loc_02267D2C            ; 02267830 3d0100ea
.loc_02267834:
	b        .loc_02267D2C            ; 02267834 3c0100ea
.loc_02267838:
	b        .loc_02267D2C            ; 02267838 3b0100ea
.loc_0226783C:
	b        .loc_02267870            ; 0226783C 0b0000ea
.loc_02267840:
	b        .loc_02267890            ; 02267840 120000ea
.loc_02267844:
	b        .loc_022679C8            ; 02267844 5f0000ea
.loc_02267848:
	b        .loc_02267970            ; 02267848 480000ea
.loc_0226784C:
	b        .loc_022679DC            ; 0226784C 620000ea
.loc_02267850:
	b        .loc_02267A3C            ; 02267850 790000ea
.loc_02267854:
	b        .loc_02267AC4            ; 02267854 9a0000ea
.loc_02267858:
	b        .loc_02267B1C            ; 02267858 af0000ea
.loc_0226785C:
	b        .loc_02267B64            ; 0226785C c00000ea
.loc_02267860:
	b        .loc_02267BB4            ; 02267860 d30000ea
.loc_02267864:
	b        .loc_02267C78            ; 02267864 030100ea
.loc_02267868:
	b        .loc_02267CD8            ; 02267868 1a0100ea
.loc_0226786C:
	b        .loc_02267D2C            ; 0226786C 2e0100ea
.loc_02267870:
	cmp      r5, #1                   ; 02267870 010055e3
	addne    sp, sp, #8               ; 02267874 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267878 f883bd18
	bl       NetSub_0226565C          ; 0226787C 76f7ffeb
	mov      r0, #3                   ; 02267880 0300a0e3
	add      sp, sp, #8               ; 02267884 08d08de2
	str      r0, [r8, #0x20]          ; 02267888 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226788C f883bde8
.loc_02267890:
	cmp      r5, #4                   ; 02267890 040055e3
	addne    sp, sp, #8               ; 02267894 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267898 f883bd18
	mov      r4, #0                   ; 0226789C 0040a0e3
	strb     r4, [r7, #0x39]          ; 022678A0 3940c7e5
	sub      r0, r4, #1               ; 022678A4 010044e2
	strb     r0, [r7, #0x3a]          ; 022678A8 3a00c7e5
	bl       Sub_02011C84             ; 022678AC f4a8f6eb
	mov      r1, #1                   ; 022678B0 0110a0e3
	b        .loc_022678C8            ; 022678B4 030000ea
.loc_022678B8:
	tst      r0, r1, lsl r4           ; 022678B8 110410e1
	strbne   r4, [r7, #0x3a]          ; 022678BC 3a40c715
	bne      .loc_022678D0            ; 022678C0 0200001a
	add      r4, r4, #1               ; 022678C4 014084e2
.loc_022678C8:
	cmp      r4, #0x10                ; 022678C8 100054e3
	blt      .loc_022678B8            ; 022678CC f9ffffba
.loc_022678D0:
	bl       Thunk_02265618           ; 022678D0 50f7ffeb
	bl       Sub_0201981C             ; 022678D4 d0c7f6eb
	sub      r1, r0, #1               ; 022678D8 011040e2
	ldrb     r0, [r7, #0x38]          ; 022678DC 3800d7e5
	and      r4, r1, #0xff            ; 022678E0 ff4001e2
	cmp      r0, r4                   ; 022678E4 040050e1
	bhs      .loc_02267908            ; 022678E8 0600002a
	ldr      r0, [r7, #0x398]         ; 022678EC 980397e5
	mov      r1, #0                   ; 022678F0 0010a0e3
	mov      r2, #0xa00               ; 022678F4 0a2ca0e3
	bl       MiCpuFill8               ; 022678F8 a281f6eb
	ldr      r0, [r7, #0x418]         ; 022678FC 180497e5
	bic      r0, r0, #0x20            ; 02267900 2000c0e3
	str      r0, [r7, #0x418]         ; 02267904 180487e5
.loc_02267908:
	strb     r4, [r7, #0x38]          ; 02267908 3840c7e5
	ldrsb    r0, [r7, #0x3a]          ; 0226790C da03d7e1
	cmp      r0, #0                   ; 02267910 000050e3
	blt      .loc_02267944            ; 02267914 0a0000ba
	ldr      r0, [r7, #0x418]         ; 02267918 180497e5
	tst      r0, #0x20                ; 0226791C 200010e3
	addeq    sp, sp, #8               ; 02267920 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267924 f883bd08
	mov      r0, #0                   ; 02267928 0000a0e3
	mov      r1, r0                   ; 0226792C 0010a0e1
	bl       Sub_02014068             ; 02267930 ccb1f6eb
	mov      r0, #5                   ; 02267934 0500a0e3
	add      sp, sp, #8               ; 02267938 08d08de2
	str      r0, [r8, #0x20]          ; 0226793C 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267940 f883bde8
.loc_02267944:
	ldrh     r1, [r7]                 ; 02267944 b010d7e1
	; func pointer
	ldr      r0, [pc, #0x404]         ; 02267948 04049fe5
	ldr      r3, [pc, #0x404]         ; 0226794C 04349fe5
	str      r1, [sp]                 ; 02267950 00108de5
	mov      r4, #1                   ; 02267954 0140a0e3
	add      r1, r7, #0x20            ; 02267958 201087e2
	mov      r2, #0x60                ; 0226795C 6020a0e3
	str      r4, [sp, #4]             ; 02267960 04408de5
	bl       CacheMpu_02013E70        ; 02267964 41b1f6eb
	add      sp, sp, #8               ; 02267968 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226796C f883bde8
.loc_02267970:
	; string "PAPPROVE"
	ldr      r2, [pc, #0x3e4]         ; 02267970 e4239fe5
	mov      r0, #0                   ; 02267974 0000a0e3
	mov      r1, #0xa                 ; 02267978 0a10a0e3
	bl       Thunk_0207B40C           ; 0226797C a24ef8eb
	bl       Thunk_02265618           ; 02267980 24f7ffeb
	bl       Sub_0201981C             ; 02267984 a4c7f6eb
	cmp      r0, #1                   ; 02267988 010050e3
	beq      .loc_022679A0            ; 0226798C 0300000a
	ldr      r0, [r7, #0x418]         ; 02267990 180497e5
	tst      r0, #0x20                ; 02267994 200010e3
	addne    sp, sp, #8               ; 02267998 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226799C f883bd18
.loc_022679A0:
	mov      r0, #0                   ; 022679A0 0000a0e3
	mov      r1, #1                   ; 022679A4 0110a0e3
	bl       Sub_02014068             ; 022679A8 aeb1f6eb
	ldr      r1, [r7, #0x418]         ; 022679AC 181497e5
	mov      r0, #3                   ; 022679B0 0300a0e3
	bic      r1, r1, #0x20            ; 022679B4 2010c1e3
	str      r1, [r7, #0x418]         ; 022679B8 181487e5
	add      sp, sp, #8               ; 022679BC 08d08de2
	str      r0, [r8, #0x20]          ; 022679C0 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022679C4 f883bde8
.loc_022679C8:
	cmp      r5, #4                   ; 022679C8 040055e3
	moveq    r0, #0xb                 ; 022679CC 0b00a003
	add      sp, sp, #8               ; 022679D0 08d08de2
	streq    r0, [r8, #0x20]          ; 022679D4 20008805
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022679D8 f883bde8
.loc_022679DC:
	cmp      r5, #1                   ; 022679DC 010055e3
	addne    sp, sp, #8               ; 022679E0 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022679E4 f883bd18
	mvn      r5, #0                   ; 022679E8 0050e0e3
	mov      r0, r5                   ; 022679EC 0500a0e1
	bl       NetSub_02267394          ; 022679F0 67feffeb
	strb     r5, [r7, #0x390]         ; 022679F4 9053c7e5
	ldr      r0, [r7, #0x398]         ; 022679F8 980397e5
	mov      r1, r4                   ; 022679FC 0410a0e1
	mov      r2, #0xa00               ; 02267A00 0a2ca0e3
	bl       MiCpuFill8               ; 02267A04 5f81f6eb
	ldr      r1, [r7, #0x418]         ; 02267A08 181497e5
	; func pointer
	ldr      r0, [pc, #0x34c]         ; 02267A0C 4c039fe5
	bic      r3, r1, #0xe0            ; 02267A10 e030c1e3
	mov      r1, r4                   ; 02267A14 0410a0e1
	mov      r2, r4                   ; 02267A18 0420a0e1
	str      r3, [r7, #0x418]         ; 02267A1C 183487e5
	bl       NetSub_02264854          ; 02267A20 8bf3ffeb
	strb     r5, [r7, #0x39]          ; 02267A24 3950c7e5
	strb     r5, [r7, #0x3a]          ; 02267A28 3a50c7e5
	mov      r0, #7                   ; 02267A2C 0700a0e3
	add      sp, sp, #8               ; 02267A30 08d08de2
	str      r0, [r8, #0x20]          ; 02267A34 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267A38 f883bde8
.loc_02267A3C:
	mov      r0, #0                   ; 02267A3C 0000a0e3
	add      r3, r7, #0x140           ; 02267A40 053d87e2
	mov      r1, #0xc4                ; 02267A44 c410a0e3
	b        .loc_02267A70            ; 02267A48 080000ea
.loc_02267A4C:
	mul      r5, r0, r1               ; 02267A4C 900105e0
	add      r2, r7, r5               ; 02267A50 052087e0
	add      r2, r2, #0x100           ; 02267A54 012c82e2
	ldrsh    r2, [r2, #0x40]          ; 02267A58 f024d2e1
	add      r0, r0, #1               ; 02267A5C 010080e2
	cmp      r2, #0                   ; 02267A60 000052e3
	ldrshgt  r2, [r3, r5]             ; 02267A64 f52093c1
	subgt    r2, r2, #1               ; 02267A68 012042c2
	strhgt   r2, [r3, r5]             ; 02267A6C b52083c1
.loc_02267A70:
	cmp      r0, #4                   ; 02267A70 040050e3
	blt      .loc_02267A4C            ; 02267A74 f4ffffba
	mov      r0, #0                   ; 02267A78 0000a0e3
	add      r6, r7, #0x18            ; 02267A7C 186087e2
	mov      r5, #0xc4                ; 02267A80 c450a0e3
	b        .loc_02267AB4            ; 02267A84 0a0000ea
.loc_02267A88:
	mla      r1, r0, r5, r7           ; 02267A88 907521e0
	add      r1, r1, #0x100           ; 02267A8C 011c81e2
	ldrsh    r1, [r1, #0x40]          ; 02267A90 f014d1e1
	cmp      r1, #1                   ; 02267A94 010051e3
	bne      .loc_02267AB0            ; 02267A98 0400001a
	bl       NetSub_02267394          ; 02267A9C 3cfeffeb
	ldr      r1, [r6, #0x400]         ; 02267AA0 001496e5
	mov      r0, r4                   ; 02267AA4 0400a0e1
	orr      r1, r1, #1               ; 02267AA8 011081e3
	str      r1, [r6, #0x400]         ; 02267AAC 001486e5
.loc_02267AB0:
	add      r0, r0, #1               ; 02267AB0 010080e2
.loc_02267AB4:
	cmp      r0, #4                   ; 02267AB4 040050e3
	blt      .loc_02267A88            ; 02267AB8 f2ffffba
	add      sp, sp, #8               ; 02267ABC 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267AC0 f883bde8
.loc_02267AC4:
	cmp      r5, #2                   ; 02267AC4 020055e3
	bne      .loc_02267AD8            ; 02267AC8 0200001a
	bl       Format_02264CF4          ; 02267ACC 88f4ffeb
	add      sp, sp, #8               ; 02267AD0 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267AD4 f883bde8
.loc_02267AD8:
	cmp      r5, #1                   ; 02267AD8 010055e3
	addne    sp, sp, #8               ; 02267ADC 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267AE0 f883bd18
	add      r0, r7, #0x300           ; 02267AE4 030c87e2
	ldrsb    r1, [r0, #0x90]          ; 02267AE8 d019d0e1
	mov      r0, #0xc4                ; 02267AEC c400a0e3
	add      r5, r7, #0x80            ; 02267AF0 805087e2
	smulbb   r4, r1, r0               ; 02267AF4 810064e1
	add      r0, r5, r4               ; 02267AF8 040085e0
	bl       NetSub_02265658          ; 02267AFC d5f6ffeb
	add      r1, r5, r4               ; 02267B00 041085e0
	mov      r0, #1                   ; 02267B04 0100a0e3
	bl       WhSetupConnectionB       ; 02267B08 54f8ffeb
	mov      r0, #9                   ; 02267B0C 0900a0e3
	add      sp, sp, #8               ; 02267B10 08d08de2
	str      r0, [r8, #0x20]          ; 02267B14 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267B18 f883bde8
.loc_02267B1C:
	cmp      r5, #4                   ; 02267B1C 040055e3
	addne    sp, sp, #8               ; 02267B20 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267B24 f883bd18
	bl       Sub_02011C54             ; 02267B28 49a8f6eb
	strb     r0, [r7, #0x39]          ; 02267B2C 3900c7e5
	mov      r5, #0x60                ; 02267B30 6050a0e3
	mov      r0, r8                   ; 02267B34 0800a0e1
	mov      r3, r5                   ; 02267B38 0530a0e1
	sub      r1, r4, #1               ; 02267B3C 011044e2
	add      r2, r7, #0x20            ; 02267B40 202087e2
	strb     r4, [r7, #0x3a]          ; 02267B44 3a40c7e5
	bl       NetSub_02268294          ; 02267B48 d10100eb
	sub      r1, r5, #0x61            ; 02267B4C 611045e2
	cmp      r0, r1                   ; 02267B50 010050e1
	movne    r0, #0xa                 ; 02267B54 0a00a013
	add      sp, sp, #8               ; 02267B58 08d08de2
	strne    r0, [r8, #0x20]          ; 02267B5C 20008815
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267B60 f883bde8
.loc_02267B64:
	; string "CAPPROVEWAIT"
	ldr      r2, [pc, #0x1f8]         ; 02267B64 f8219fe5
	mov      r0, r4                   ; 02267B68 0400a0e1
	mov      r1, #0xa                 ; 02267B6C 0a10a0e3
	bl       Thunk_0207B40C           ; 02267B70 254ef8eb
	ldr      r0, [r7, #0x418]         ; 02267B74 180497e5
	tst      r0, #0x80                ; 02267B78 800010e3
	beq      .loc_02267BA0            ; 02267B7C 0700000a
	mov      r0, r4                   ; 02267B80 0400a0e1
	mov      r1, r4                   ; 02267B84 0410a0e1
	bl       Sub_02012AD4             ; 02267B88 d1abf6eb
	bl       Format_02265D98          ; 02267B8C 81f8ffeb
	mov      r0, #6                   ; 02267B90 0600a0e3
	add      sp, sp, #8               ; 02267B94 08d08de2
	str      r0, [r8, #0x20]          ; 02267B98 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267B9C f883bde8
.loc_02267BA0:
	tst      r0, #0x40                ; 02267BA0 400010e3
	movne    r0, #0xb                 ; 02267BA4 0b00a013
	add      sp, sp, #8               ; 02267BA8 08d08de2
	strne    r0, [r8, #0x20]          ; 02267BAC 20008815
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267BB0 f883bde8
.loc_02267BB4:
	; string "GAME"
	ldr      r2, [pc, #0x1ac]         ; 02267BB4 ac219fe5
	mov      r0, #0                   ; 02267BB8 0000a0e3
	mov      r1, #0xa                 ; 02267BBC 0a10a0e3
	bl       Thunk_0207B40C           ; 02267BC0 114ef8eb
	ldr      r0, [r7, #0x418]         ; 02267BC4 180497e5
	tst      r0, #0x300               ; 02267BC8 030c10e3
	beq      .loc_02267C0C            ; 02267BCC 0e00000a
	ldr      r0, [r8]                 ; 02267BD0 000098e5
	tst      r0, #0x100               ; 02267BD4 010c10e3
	beq      .loc_02267BF0            ; 02267BD8 0400000a
	bl       Sub_022686E8             ; 02267BDC c10200eb
	mov      r0, #0xc                 ; 02267BE0 0c00a0e3
	add      sp, sp, #8               ; 02267BE4 08d08de2
	str      r0, [r8, #0x20]          ; 02267BE8 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267BEC f883bde8
.loc_02267BF0:
	mov      r0, #0x1c                ; 02267BF0 1c00a0e3
	str      r0, [r8, #0x24]          ; 02267BF4 240088e5
	bl       WHFinalize               ; 02267BF8 78f8ffeb
	mov      r0, #0xe                 ; 02267BFC 0e00a0e3
	add      sp, sp, #8               ; 02267C00 08d08de2
	str      r0, [r8, #0x20]          ; 02267C04 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267C08 f883bde8
.loc_02267C0C:
	bl       Sub_02269E94             ; 02267C0C a00800eb
	cmp      r0, #0                   ; 02267C10 000050e3
	bne      .loc_02267C24            ; 02267C14 0200001a
	ldr      r0, [r7, #0x418]         ; 02267C18 180497e5
	tst      r0, #0x8000              ; 02267C1C 020910e3
	beq      .loc_02267C40            ; 02267C20 0600000a
.loc_02267C24:
	mov      r0, #0x19                ; 02267C24 1900a0e3
	str      r0, [r8, #0x24]          ; 02267C28 240088e5
	bl       WHFinalize               ; 02267C2C 6bf8ffeb
	mov      r0, #0xe                 ; 02267C30 0e00a0e3
	add      sp, sp, #8               ; 02267C34 08d08de2
	str      r0, [r8, #0x20]          ; 02267C38 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267C3C f883bde8
.loc_02267C40:
	bl       Sub_02269FDC             ; 02267C40 e50800eb
	cmp      r0, #0                   ; 02267C44 000050e3
	bne      .loc_02267C5C            ; 02267C48 0300001a
	ldr      r0, [r7, #0x418]         ; 02267C4C 180497e5
	tst      r0, #0x4000              ; 02267C50 010910e3
	addeq    sp, sp, #8               ; 02267C54 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267C58 f883bd08
.loc_02267C5C:
	mov      r0, #0x1a                ; 02267C5C 1a00a0e3
	str      r0, [r8, #0x24]          ; 02267C60 240088e5
	bl       WHFinalize               ; 02267C64 5df8ffeb
	mov      r0, #0xe                 ; 02267C68 0e00a0e3
	add      sp, sp, #8               ; 02267C6C 08d08de2
	str      r0, [r8, #0x20]          ; 02267C70 200088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267C74 f883bde8
.loc_02267C78:
	mov      r0, r8                   ; 02267C78 0800a0e1
	bl       NetSub_02268360          ; 02267C7C b70100eb
	cmp      r0, #0                   ; 02267C80 000050e3
	addne    sp, sp, #8               ; 02267C84 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267C88 f883bd18
	bl       Thunk_02265638           ; 02267C8C 69f6ffeb
	cmp      r0, #1                   ; 02267C90 010050e3
	bne      .loc_02267CB0            ; 02267C94 0500001a
	ldr      r0, [r7, #0x418]         ; 02267C98 180497e5
	tst      r0, #0x100               ; 02267C9C 010c10e3
	movne    r0, #0xd                 ; 02267CA0 0d00a013
	addne    sp, sp, #8               ; 02267CA4 08d08d12
	strne    r0, [r8, #0x20]          ; 02267CA8 20008815
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267CAC f883bd18
.loc_02267CB0:
	bl       Thunk_02265638           ; 02267CB0 60f6ffeb
	cmp      r0, #0                   ; 02267CB4 000050e3
	addne    sp, sp, #8               ; 02267CB8 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267CBC f883bd18
	ldr      r0, [r7, #0x418]         ; 02267CC0 180497e5
	add      sp, sp, #8               ; 02267CC4 08d08de2
	tst      r0, #0x200               ; 02267CC8 020c10e3
	movne    r0, #0xd                 ; 02267CCC 0d00a013
	strne    r0, [r8, #0x20]          ; 02267CD0 20008815
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267CD4 f883bde8
.loc_02267CD8:
	cmp      r5, #4                   ; 02267CD8 040055e3
	bne      .loc_02267CEC            ; 02267CDC 0200001a
	bl       WHFinalize               ; 02267CE0 3ef8ffeb
	add      sp, sp, #8               ; 02267CE4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267CE8 f883bde8
.loc_02267CEC:
	cmp      r5, #2                   ; 02267CEC 020055e3
	bne      .loc_02267D00            ; 02267CF0 0200001a
	bl       Format_02264CF4          ; 02267CF4 fef3ffeb
	add      sp, sp, #8               ; 02267CF8 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267CFC f883bde8
.loc_02267D00:
	cmp      r5, #1                   ; 02267D00 010055e3
	bne      .loc_02267D14            ; 02267D04 0200001a
	bl       NetSub_02265F24          ; 02267D08 85f8ffeb
	add      sp, sp, #8               ; 02267D0C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267D10 f883bde8
.loc_02267D14:
	cmp      r5, #0                   ; 02267D14 000055e3
	addne    sp, sp, #8               ; 02267D18 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267D1C f883bd18
	bl       NetSub_022672F8          ; 02267D20 74fdffeb
	bl       Sub_02269B38             ; 02267D24 830700eb
	str      r4, [r8, #0x20]          ; 02267D28 204088e5
.loc_02267D2C:
	add      sp, sp, #8               ; 02267D2C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267D30 f883bde8
	.word    0x022782C0          ; 02267D34
	; ptr to string "step=%d"
	.word    0x02275748          ; 02267D38
	; ptr to string "myAid=%d"
	.word    0x02275750          ; 02267D3C
	; ptr to string "opAid=%d"
	.word    0x0227575C          ; 02267D40
	; ptr to string "0)tgid=0x%08X count=%d"
	.word    0x02275768          ; 02267D44
	; ptr to string "1)tgid=0x%08X count=%d"
	.word    0x02275780          ; 02267D48
	; ptr to string "2)tgid=0x%08X count=%d"
	.word    0x02275798          ; 02267D4C
	; ptr to string "3)tgid=0x%08X count=%d"
	.word    0x022757B0          ; 02267D50
	; func pointer -> Thunk_02267208
	.word    0x02267208          ; 02267D54
	.word    0x00001354          ; 02267D58
	; ptr to string "PAPPROVE"
	.word    0x022757C8          ; 02267D5C
	; func pointer -> Sub_022674D4
	.word    0x022674D4          ; 02267D60
	; ptr to string "CAPPROVEWAIT"
	.word    0x022757D4          ; 02267D64
	; ptr to string "GAME"
	.word    0x022757E4          ; 02267D68


Sub_02267D6C::
; General logic (not yet identified)
; arm at 0x02267D6C, 0x50 bytes
; calls: Sub_02268784, Sub_0226838C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02267D6C 38402de9
	ldr      r1, [pc, #0x40]          ; 02267D70 40109fe5
	movs     r5, r0                   ; 02267D74 0050b0e1
	ldr      r4, [r1, #4]             ; 02267D78 044091e5
	cmpne    r4, #0                   ; 02267D7C 00005413
	popeq    {r3, r4, r5, pc}         ; 02267D80 3880bd08
	ldr      r0, [r4, #0x41c]         ; 02267D84 1c0494e5
	cmp      r0, #1                   ; 02267D88 010050e3
	ldreq    r0, [r1]                 ; 02267D8C 00009105
	mov      r1, r4                   ; 02267D90 0410a0e1
	cmpeq    r0, #0                   ; 02267D94 00005003
	moveq    r0, #0                   ; 02267D98 0000a003
	streq    r0, [r4, #0x41c]         ; 02267D9C 1c048405
	mov      r0, r5                   ; 02267DA0 0500a0e1
	bl       Sub_02268784             ; 02267DA4 760200eb
	mov      r0, r5                   ; 02267DA8 0500a0e1
	mov      r1, r4                   ; 02267DAC 0410a0e1
	bl       Sub_0226838C             ; 02267DB0 750100eb
	pop      {r3, r4, r5, pc}         ; 02267DB4 3880bde8
	.word    0x022782C0          ; 02267DB8


Sub_02267DBC::
; Leaf function (calls nothing)
; arm at 0x02267DBC, 0x4C bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [pc, #0x40]          ; 02267DBC 40209fe5
	mov      r0, #0                   ; 02267DC0 0000a0e3
	ldr      r2, [r2, #4]             ; 02267DC4 042092e5
	cmp      r2, #0                   ; 02267DC8 000052e3
	bxeq     lr                       ; 02267DCC 1eff2f01
	cmp      r1, #0                   ; 02267DD0 000051e3
	beq      .loc_02267DE4            ; 02267DD4 0200000a
	cmp      r1, #1                   ; 02267DD8 010051e3
	beq      .loc_02267DF4            ; 02267DDC 0400000a
	bx       lr                       ; 02267DE0 1eff2fe1
.loc_02267DE4:
	ldr      r1, [r2, #0x418]         ; 02267DE4 181492e5
	tst      r1, #1                   ; 02267DE8 010011e3
	movne    r0, #1                   ; 02267DEC 0100a013
	bx       lr                       ; 02267DF0 1eff2fe1
.loc_02267DF4:
	ldr      r1, [r2, #0x418]         ; 02267DF4 181492e5
	tst      r1, #0x2000              ; 02267DF8 020a11e3
	movne    r0, #1                   ; 02267DFC 0100a013
	bx       lr                       ; 02267E00 1eff2fe1
	.word    0x022782C0          ; 02267E04


Sub_02267E08::
; Uses multiply instructions
; Contains a loop
; arm at 0x02267E08, 0x220 bytes
; calls: Thunk_02265628, Format_022659E4, Sub_02269B10, Sub_0226720C, Thunk_02265608, WhCheckInitialized, Sub_02268668, Sub_022680E8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02267E08 f8432de9
	mov      r8, r0                   ; 02267E0C 0080a0e1
	mov      sb, r1                   ; 02267E10 0190a0e1
	mov      r7, r2                   ; 02267E14 0270a0e1
	mov      r5, #0                   ; 02267E18 0050a0e3
	bl       Thunk_02265628           ; 02267E1C 01f6ffeb
	ldr      r4, [pc, #0x1f4]         ; 02267E20 f4419fe5
	cmp      sb, #7                   ; 02267E24 070059e3
	ldr      r6, [r4, #4]             ; 02267E28 046094e5
	addls    pc, pc, sb, lsl #2       ; 02267E2C 09f18f90
	b        .loc_02268014            ; 02267E30 770000ea
.loc_02267E34:
	b        .loc_02268014            ; 02267E34 760000ea
.loc_02267E38:
	b        .loc_02267E54            ; 02267E38 050000ea
.loc_02267E3C:
	b        .loc_02267FD0            ; 02267E3C 630000ea
.loc_02267E40:
	b        .loc_02267EBC            ; 02267E40 1d0000ea
.loc_02267E44:
	b        .loc_02267EE0            ; 02267E44 250000ea
.loc_02267E48:
	b        .loc_02267F04            ; 02267E48 2d0000ea
.loc_02267E4C:
	b        .loc_02267F9C            ; 02267E4C 520000ea
.loc_02267E50:
	b        .loc_02268008            ; 02267E50 6c0000ea
.loc_02267E54:
	bl       Format_022659E4          ; 02267E54 e2f6ffeb
	cmp      r0, #0                   ; 02267E58 000050e3
	moveq    r0, r5                   ; 02267E5C 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267E60 f883bd08
	bl       Sub_02269B10             ; 02267E64 290700eb
	bl       Sub_0226720C             ; 02267E68 e7fcffeb
	ldr      r0, [pc, #0x1ac]         ; 02267E6C ac019fe5
	bl       Thunk_02265608           ; 02267E70 e4f5ffeb
	; func pointer
	ldr      r0, [pc, #0x1a8]         ; 02267E74 a8019fe5
	bl       WhCheckInitialized       ; 02267E78 aff7ffeb
	ldr      r0, [r8, #4]             ; 02267E7C 040098e5
	ldr      r2, [r4, #4]             ; 02267E80 042094e5
	lsl      r0, r0, #0x18            ; 02267E84 000ca0e1
	asr      r1, r0, #0x18            ; 02267E88 401ca0e1
	add      r0, r2, #0x400           ; 02267E8C 010b82e2
	strh     r1, [r0, #0x12]          ; 02267E90 b211c0e1
	ldr      r1, [r4, #4]             ; 02267E94 041094e5
	ldr      r0, [r8, #4]             ; 02267E98 040098e5
	strb     r0, [r1, #0x3b]          ; 02267E9C 3b00c1e5
	ldr      r1, [r8]                 ; 02267EA0 001098e5
	mov      r0, #1                   ; 02267EA4 0100a0e3
	bic      r1, r1, #0x18            ; 02267EA8 1810c1e3
	str      r5, [r8, #0x24]          ; 02267EAC 245088e5
.loc_02267EB0:
	str      r1, [r8]                 ; 02267EB0 001088e5
.loc_02267EB4:
	str      r0, [r8, #0x20]          ; 02267EB4 200088e5
	b        .loc_02268014            ; 02267EB8 550000ea
.loc_02267EBC:
	ldr      r0, [r8]                 ; 02267EBC 000098e5
	tst      r0, #1                   ; 02267EC0 010010e3
	moveq    r0, r5                   ; 02267EC4 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267EC8 f883bd08
	str      r5, [r6, #0x418]         ; 02267ECC 185486e5
	ldr      r1, [r8]                 ; 02267ED0 001098e5
	mov      r0, #2                   ; 02267ED4 0200a0e3
	orr      r1, r1, #8               ; 02267ED8 081081e3
	b        .loc_02267EB0            ; 02267EDC f3ffffea
.loc_02267EE0:
	ldr      r0, [r8]                 ; 02267EE0 000098e5
	tst      r0, #1                   ; 02267EE4 010010e3
	moveq    r0, r5                   ; 02267EE8 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267EEC f883bd08
	str      r5, [r6, #0x418]         ; 02267EF0 185486e5
	ldr      r1, [r8]                 ; 02267EF4 001098e5
	mov      r0, #6                   ; 02267EF8 0600a0e3
	orr      r1, r1, #0x10            ; 02267EFC 101081e3
	b        .loc_02267EB0            ; 02267F00 eaffffea
.loc_02267F04:
	ldr      r0, [r8]                 ; 02267F04 000098e5
	tst      r0, #8                   ; 02267F08 080010e3
	beq      .loc_02267F2C            ; 02267F0C 0600000a
	ldr      r0, [r8, #0x20]          ; 02267F10 200098e5
	cmp      r0, #5                   ; 02267F14 050050e3
	mov      r0, r5                   ; 02267F18 0500a0e1
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267F1C f883bd18
	bl       Sub_02268668             ; 02267F20 d00100eb
	mov      r0, #4                   ; 02267F24 0400a0e3
	b        .loc_02267EB4            ; 02267F28 e1ffffea
.loc_02267F2C:
	tst      r0, #0x10                ; 02267F2C 100010e3
	beq      .loc_02268014            ; 02267F30 3700000a
	ldr      r0, [r8, #0x20]          ; 02267F34 200098e5
	cmp      r0, #7                   ; 02267F38 070050e3
	movne    r0, r5                   ; 02267F3C 0500a011
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267F40 f883bd18
	mov      r0, #0xc4                ; 02267F44 c400a0e3
	mla      r0, r7, r0, r6           ; 02267F48 976020e0
	add      r0, r0, #0x100           ; 02267F4C 010c80e2
	ldrsh    r0, [r0, #0x40]          ; 02267F50 f004d0e1
	cmp      r0, #0                   ; 02267F54 000050e3
	movle    r0, r5                   ; 02267F58 0500a0d1
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267F5C f883bdd8
	add      r0, r6, #0x300           ; 02267F60 030c86e2
	ldrsb    r0, [r0, #0x90]          ; 02267F64 d009d0e1
	cmp      r0, #0                   ; 02267F68 000050e3
	bge      .loc_02268014            ; 02267F6C 280000aa
	cmp      r7, #0                   ; 02267F70 000057e3
	blt      .loc_02267F88            ; 02267F74 030000ba
	mov      r0, r8                   ; 02267F78 0800a0e1
	bl       Sub_022680E8             ; 02267F7C 590000eb
	cmp      r7, r0                   ; 02267F80 000057e1
	blt      .loc_02267F90            ; 02267F84 010000ba
.loc_02267F88:
	mov      r0, #0                   ; 02267F88 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267F8C f883bde8
.loc_02267F90:
	strb     r7, [r6, #0x390]         ; 02267F90 9073c6e5
	mov      r0, #8                   ; 02267F94 0800a0e3
	b        .loc_02267EB4            ; 02267F98 c5ffffea
.loc_02267F9C:
	ldr      r0, [r8]                 ; 02267F9C 000098e5
	tst      r0, #8                   ; 02267FA0 080010e3
	beq      .loc_02268014            ; 02267FA4 1a00000a
	ldr      r0, [r8, #0x20]          ; 02267FA8 200098e5
	cmp      r0, #5                   ; 02267FAC 050050e3
	movne    r0, r5                   ; 02267FB0 0500a011
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02267FB4 f883bd18
	mov      r0, #1                   ; 02267FB8 0100a0e3
	bl       Sub_02268668             ; 02267FBC a90100eb
	ldr      r0, [r6, #0x418]         ; 02267FC0 180496e5
	bic      r0, r0, #0x20            ; 02267FC4 2000c0e3
	str      r0, [r6, #0x418]         ; 02267FC8 180486e5
	b        .loc_02268014            ; 02267FCC 100000ea
.loc_02267FD0:
	cmp      r0, #0                   ; 02267FD0 000050e3
	str      r5, [r8, #0x24]          ; 02267FD4 245088e5
	streq    r5, [r8, #0x20]          ; 02267FD8 20508805
	beq      .loc_02268014            ; 02267FDC 0c00000a
	cmp      r0, #4                   ; 02267FE0 040050e3
	bne      .loc_02268000            ; 02267FE4 0500001a
	ldr      r0, [r8]                 ; 02267FE8 000098e5
	tst      r0, #0x100               ; 02267FEC 010c10e3
	beq      .loc_02268000            ; 02267FF0 0200000a
	bl       Sub_022686E8             ; 02267FF4 bb0100eb
	mov      r0, #0xc                 ; 02267FF8 0c00a0e3
	b        .loc_02267EB4            ; 02267FFC acffffea
.loc_02268000:
	mov      r0, #0xd                 ; 02268000 0d00a0e3
	b        .loc_02267EB4            ; 02268004 aaffffea
.loc_02268008:
	ldr      r0, [r8]                 ; 02268008 000098e5
	orr      r0, r0, #0x100           ; 0226800C 010c80e3
	str      r0, [r8]                 ; 02268010 000088e5
.loc_02268014:
	mov      r0, #1                   ; 02268014 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02268018 f883bde8
	.word    0x022782C0          ; 0226801C
	.word    0x00001354          ; 02268020
	; func pointer -> Sub_022675F4
	.word    0x022675F4          ; 02268024


Sub_02268028::
; Leaf function (calls nothing)
; arm at 0x02268028, 0x4C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02268028 08402de9
	bl       CacheMpu_020120C0        ; 0226802C 23a8f6eb
	cmp      r0, #3                   ; 02268030 030050e3
	addls    pc, pc, r0, lsl #2       ; 02268034 00f18f90
	b        .loc_0226806C            ; 02268038 0b0000ea
.loc_0226803C:
	b        .loc_0226804C            ; 0226803C 020000ea
.loc_02268040:
	b        .loc_02268054            ; 02268040 030000ea
.loc_02268044:
	b        .loc_0226805C            ; 02268044 040000ea
.loc_02268048:
	b        .loc_02268064            ; 02268048 050000ea
.loc_0226804C:
	mov      r0, #0                   ; 0226804C 0000a0e3
	pop      {r3, pc}                 ; 02268050 0880bde8
.loc_02268054:
	mov      r0, #1                   ; 02268054 0100a0e3
	pop      {r3, pc}                 ; 02268058 0880bde8
.loc_0226805C:
	mov      r0, #2                   ; 0226805C 0200a0e3
	pop      {r3, pc}                 ; 02268060 0880bde8
.loc_02268064:
	mov      r0, #3                   ; 02268064 0300a0e3
	pop      {r3, pc}                 ; 02268068 0880bde8
.loc_0226806C:
	mvn      r0, #0                   ; 0226806C 0000e0e3
	pop      {r3, pc}                 ; 02268070 0880bde8


Sub_02268074::
; Leaf function (calls nothing)
; arm at 0x02268074, 0x74 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02268074 f0412de9
	ldr      r2, [pc, #0x64]          ; 02268078 64209fe5
	mov      r5, #0x18                ; 0226807C 1850a0e3
	ldr      r7, [r2, #4]             ; 02268080 047092e5
	mov      r6, #0                   ; 02268084 0060a0e3
	mov      r4, r0                   ; 02268088 0040a0e1
	mov      r8, r1                   ; 0226808C 0180a0e1
	mov      r1, r6                   ; 02268090 0610a0e1
	mov      r2, r5                   ; 02268094 0520a0e1
	add      r0, r7, #0x20            ; 02268098 200087e2
	bl       MiCpuFill8               ; 0226809C b97ff6eb
	mov      r0, r8                   ; 022680A0 0800a0e1
	mov      r2, r5                   ; 022680A4 0520a0e1
	add      r1, r7, #0x20            ; 022680A8 201087e2
	bl       MiCpuCopy8               ; 022680AC 1380f6eb
	mov      r5, #0x40                ; 022680B0 4050a0e3
	mov      r1, r6                   ; 022680B4 0610a0e1
	mov      r2, r5                   ; 022680B8 0520a0e1
	add      r0, r7, #0x3c            ; 022680BC 3c0087e2
	bl       MiCpuFill8               ; 022680C0 b07ff6eb
	add      r0, r8, #0x18            ; 022680C4 180088e2
	add      r1, r7, #0x3c            ; 022680C8 3c1087e2
	mov      r2, r5                   ; 022680CC 0520a0e1
	bl       MiCpuCopy8               ; 022680D0 0a80f6eb
	ldr      r0, [r4]                 ; 022680D4 000094e5
	orr      r0, r0, #1               ; 022680D8 010080e3
	str      r0, [r4]                 ; 022680DC 000084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 022680E0 f081bde8
	.word    0x022782C0          ; 022680E4


Sub_022680E8::
; Uses multiply instructions
; Contains a loop
; arm at 0x022680E8, 0x78 bytes
; calls: Thunk_02265618
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022680E8 38402de9
	mov      r5, r0                   ; 022680EC 0050a0e1
	ldr      r1, [r5]                 ; 022680F0 001095e5
	ldr      r0, [pc, #0x60]          ; 022680F4 60009fe5
	tst      r1, #8                   ; 022680F8 080011e3
	ldr      r4, [r0, #4]             ; 022680FC 044090e5
	mov      r0, #0                   ; 02268100 0000a0e3
	beq      .loc_02268120            ; 02268104 0500000a
	ldrsb    r1, [r4, #0x39]          ; 02268108 d913d4e1
	cmp      r1, #0                   ; 0226810C 000051e3
	blt      .loc_02268120            ; 02268110 020000ba
	bl       Thunk_02265618           ; 02268114 3ff5ffeb
	bl       Sub_0201981C             ; 02268118 bfc5f6eb
	sub      r0, r0, #1               ; 0226811C 010040e2
.loc_02268120:
	ldr      r1, [r5]                 ; 02268120 001095e5
	tst      r1, #0x10                ; 02268124 100011e3
	popeq    {r3, r4, r5, pc}         ; 02268128 3880bd08
	mov      r3, #0                   ; 0226812C 0030a0e3
	mov      r1, #0xc4                ; 02268130 c410a0e3
	b        .loc_02268150            ; 02268134 050000ea
.loc_02268138:
	mla      r2, r3, r1, r4           ; 02268138 934122e0
	add      r2, r2, #0x100           ; 0226813C 012c82e2
	ldrsh    r2, [r2, #0x40]          ; 02268140 f024d2e1
	add      r3, r3, #1               ; 02268144 013083e2
	cmp      r2, #0                   ; 02268148 000052e3
	addgt    r0, r0, #1               ; 0226814C 010080c2
.loc_02268150:
	cmp      r3, #4                   ; 02268150 040053e3
	blt      .loc_02268138            ; 02268154 f7ffffba
	pop      {r3, r4, r5, pc}         ; 02268158 3880bde8
	.word    0x022782C0          ; 0226815C


Sub_02268160::
; Uses multiply instructions
; arm at 0x02268160, 0x98 bytes
; calls: Sub_022680E8, Thunk_02265628, Thunk_02265638
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02268160 70402de9
	movs     r6, r1                   ; 02268164 0160b0e1
	mov      r5, r2                   ; 02268168 0250a0e1
	bmi      .loc_02268178            ; 0226816C 0100004a
	cmp      r6, #4                   ; 02268170 040056e3
	blt      .loc_02268180            ; 02268174 010000ba
.loc_02268178:
	mov      r0, #0                   ; 02268178 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0226817C 7080bde8
.loc_02268180:
	bl       Sub_022680E8             ; 02268180 d8ffffeb
	cmp      r6, r0                   ; 02268184 000056e1
	movge    r0, #0                   ; 02268188 0000a0a3
	popge    {r4, r5, r6, pc}         ; 0226818C 7080bda8
	bl       Thunk_02265628           ; 02268190 24f5ffeb
	cmp      r0, #4                   ; 02268194 040050e3
	bne      .loc_022681A8            ; 02268198 0200001a
	bl       Thunk_02265638           ; 0226819C 25f5ffeb
	cmp      r0, #0                   ; 022681A0 000050e3
	moveq    r6, #0                   ; 022681A4 0060a003
.loc_022681A8:
	ldr      r0, [pc, #0x44]          ; 022681A8 44009fe5
	mov      r1, #0xc4                ; 022681AC c410a0e3
	ldr      r2, [r0, #4]             ; 022681B0 042090e5
	mov      r0, r5                   ; 022681B4 0500a0e1
	add      r2, r2, #0x80            ; 022681B8 802082e2
	mla      r4, r6, r1, r2           ; 022681BC 962124e0
	mov      r1, #0                   ; 022681C0 0010a0e3
	mov      r2, #0x58                ; 022681C4 5820a0e3
	bl       MiCpuFill8               ; 022681C8 6e7ff6eb
	mov      r1, r5                   ; 022681CC 0510a0e1
	add      r0, r4, #0x50            ; 022681D0 500084e2
	mov      r2, #0x18                ; 022681D4 1820a0e3
	bl       MiCpuCopy8               ; 022681D8 c87ff6eb
	add      r0, r4, #0x6c            ; 022681DC 6c0084e2
	add      r1, r5, #0x18            ; 022681E0 181085e2
	mov      r2, #0x40                ; 022681E4 4020a0e3
	bl       MiCpuCopy8               ; 022681E8 c47ff6eb
	mov      r0, #1                   ; 022681EC 0100a0e3
	pop      {r4, r5, r6, pc}         ; 022681F0 7080bde8
	.word    0x022782C0          ; 022681F4


Sub_022681F8::
; Leaf function (calls nothing)
; arm at 0x022681F8, 0x6C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022681F8 38402de9
	ldr      r4, [pc, #0x5c]          ; 022681FC 5c409fe5
	mov      r5, r1                   ; 02268200 0150a0e1
	ldr      r1, [r4, #4]             ; 02268204 041094e5
	cmp      r1, #0                   ; 02268208 000051e3
	moveq    r0, #0                   ; 0226820C 0000a003
	popeq    {r3, r4, r5, pc}         ; 02268210 3880bd08
	ldr      r0, [r0]                 ; 02268214 000090e5
	tst      r0, #1                   ; 02268218 010010e3
	moveq    r0, #0                   ; 0226821C 0000a003
	popeq    {r3, r4, r5, pc}         ; 02268220 3880bd08
	mov      r0, r5                   ; 02268224 0500a0e1
	mov      r1, #0                   ; 02268228 0010a0e3
	mov      r2, #0x58                ; 0226822C 5820a0e3
	bl       MiCpuFill8               ; 02268230 547ff6eb
	ldr      r4, [r4, #4]             ; 02268234 044094e5
	mov      r1, r5                   ; 02268238 0510a0e1
	add      r0, r4, #0x20            ; 0226823C 200084e2
	mov      r2, #0x18                ; 02268240 1820a0e3
	bl       MiCpuCopy8               ; 02268244 ad7ff6eb
	add      r0, r4, #0x3c            ; 02268248 3c0084e2
	add      r1, r5, #0x18            ; 0226824C 181085e2
	mov      r2, #0x40                ; 02268250 4020a0e3
	bl       MiCpuCopy8               ; 02268254 a97ff6eb
	mov      r0, #1                   ; 02268258 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0226825C 3880bde8
	.word    0x022782C0          ; 02268260


Sub_02268264::
; Leaf function (calls nothing)
; arm at 0x02268264, 0x30 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0x24]          ; 02268264 24109fe5
	cmp      r0, #0                   ; 02268268 000050e3
	ldr      r2, [r1, #4]             ; 0226826C 042091e5
	mov      r1, #0                   ; 02268270 0010a0e3
	ldreq    r0, [r2, #0x418]         ; 02268274 18049205
	orreq    r0, r0, #0x8000          ; 02268278 02098003
	streq    r0, [r2, #0x418]         ; 0226827C 18048205
	ldr      r0, [pc, #8]             ; 02268280 08009fe5
	str      r1, [r2, #0x41c]         ; 02268284 1c1482e5
	str      r1, [r0]                 ; 02268288 001080e5
	bx       lr                       ; 0226828C 1eff2fe1
	.word    0x022782C0          ; 02268290


NetSub_02268294::
; General logic (not yet identified)
; arm at 0x02268294, 0xCC bytes
; calls: Thunk_02265628, Sub_022671EC, Sub_02269D30, Thunk_02265D8C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02268294 f0412de9
	sub      sp, sp, #8               ; 02268298 08d04de2
	ldr      r4, [pc, #0xb4]          ; 0226829C b4409fe5
	mov      r5, r0                   ; 022682A0 0050a0e1
	ldr      r4, [r4, #4]             ; 022682A4 044094e5
	mov      r6, r1                   ; 022682A8 0160a0e1
	cmp      r4, #0                   ; 022682AC 000054e3
	mov      r8, r2                   ; 022682B0 0280a0e1
	mov      r7, r3                   ; 022682B4 0370a0e1
	addeq    sp, sp, #8               ; 022682B8 08d08d02
	mvneq    r0, #0                   ; 022682BC 0000e003
	popeq    {r4, r5, r6, r7, r8, pc} ; 022682C0 f081bd08
	bl       Thunk_02265628           ; 022682C4 d7f4ffeb
	cmp      r0, #4                   ; 022682C8 040050e3
	addne    sp, sp, #8               ; 022682CC 08d08d12
	mvnne    r0, #0                   ; 022682D0 0000e013
	popne    {r4, r5, r6, r7, r8, pc} ; 022682D4 f081bd18
	ldr      r0, [r4, #0x418]         ; 022682D8 180494e5
	tst      r0, #2                   ; 022682DC 020010e3
	addne    sp, sp, #8               ; 022682E0 08d08d12
	mvnne    r0, #0                   ; 022682E4 0000e013
	popne    {r4, r5, r6, r7, r8, pc} ; 022682E8 f081bd18
	orr      r1, r0, #2               ; 022682EC 021080e3
	mov      r0, r5                   ; 022682F0 0500a0e1
	str      r1, [r4, #0x418]         ; 022682F4 181484e5
	bl       Sub_022671EC             ; 022682F8 bbfbffeb
	str      r8, [sp]                 ; 022682FC 00808de5
	mov      r5, r0                   ; 02268300 0050a0e1
	str      r7, [sp, #4]             ; 02268304 04708de5
	ldr      r0, [r4, #0x3a0]         ; 02268308 a00394e5
	mov      r1, r5                   ; 0226830C 0510a0e1
	mov      r3, r6                   ; 02268310 0630a0e1
	add      r2, r4, #0x20            ; 02268314 202084e2
	bl       Sub_02269D30             ; 02268318 840600eb
	cmp      r0, #0                   ; 0226831C 000050e3
	ldrne    r0, [r4, #0x418]         ; 02268320 18049415
	; func pointer
	ldr      r2, [pc, #0x30]          ; 02268324 30209fe5
	orrne    r0, r0, #4               ; 02268328 04008013
	strne    r0, [r4, #0x418]         ; 0226832C 18048415
	ldr      r0, [r4, #0x3a0]         ; 02268330 a00394e5
	mov      r1, #0x74                ; 02268334 7410a0e3
	bl       Thunk_02265D8C           ; 02268338 93f6ffeb
	mov      r2, #1                   ; 0226833C 0120a0e3
	ldr      r1, [pc, #0x10]          ; 02268340 10109fe5
	str      r2, [r4, #0x41c]         ; 02268344 1c2484e5
	str      r2, [r1]                 ; 02268348 002081e5
	mov      r0, r5                   ; 0226834C 0500a0e1
	add      sp, sp, #8               ; 02268350 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02268354 f081bde8
	.word    0x022782C0          ; 02268358
	; func pointer -> Sub_02268264
	.word    0x02268264          ; 0226835C


NetSub_02268360::
; Leaf function (calls nothing)
; arm at 0x02268360, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02268360 20009fe5
	ldr      r0, [r0, #4]             ; 02268364 040090e5
	cmp      r0, #0                   ; 02268368 000050e3
	moveq    r0, #1                   ; 0226836C 0100a003
	bxeq     lr                       ; 02268370 1eff2f01
	ldr      r0, [r0, #0x418]         ; 02268374 180490e5
	tst      r0, #2                   ; 02268378 020010e3
	movne    r0, #1                   ; 0226837C 0100a013
	moveq    r0, #0                   ; 02268380 0000a003
	bx       lr                       ; 02268384 1eff2fe1
	.word    0x022782C0          ; 02268388


Sub_0226838C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0226838C, 0x1E4 bytes
; calls: Thunk_02265638, Sub_02269EA8, Sub_02269F4C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0226838C f04f2de9
	sub      sp, sp, #0x14            ; 02268390 14d04de2
	movs     sb, r1                   ; 02268394 0190b0e1
	mov      sl, r0                   ; 02268398 00a0a0e1
	addeq    sp, sp, #0x14            ; 0226839C 14d08d02
	moveq    r0, #0                   ; 022683A0 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022683A4 f08fbd08
	bl       Thunk_02265638           ; 022683A8 a2f4ffeb
	cmp      r0, #0                   ; 022683AC 000050e3
	moveq    r0, #1                   ; 022683B0 0100a003
	streq    r0, [sp, #8]             ; 022683B4 08008d05
	bl       Thunk_02265638           ; 022683B8 9ef4ffeb
	cmp      r0, #1                   ; 022683BC 010050e3
	moveq    r0, #0                   ; 022683C0 0000a003
	streq    r0, [sp, #8]             ; 022683C4 08008d05
	add      r1, sb, #0x410           ; 022683C8 411e89e2
	ldr      r0, [sp, #8]             ; 022683CC 08009de5
	str      r1, [sp, #0xc]           ; 022683D0 0c108de5
	ldrsb    r0, [r1, r0]             ; 022683D4 d00091e1
	mov      r8, #0                   ; 022683D8 0080a0e3
	cmp      r0, #0                   ; 022683DC 000050e3
	ble      .loc_02268554            ; 022683E0 5b0000da
	ldr      r0, [sp, #8]             ; 022683E4 08009de5
	mov      r1, #0x28                ; 022683E8 2810a0e3
	mla      r1, r0, r1, sb           ; 022683EC 909121e0
	add      r0, sb, r0               ; 022683F0 000089e0
	add      r0, r0, #0x400           ; 022683F4 010b80e2
	str      r1, [sp, #4]             ; 022683F8 04108de5
	add      r4, sb, #0x18            ; 022683FC 184089e2
	str      r0, [sp, #0x10]          ; 02268400 10008de5
	mvn      fp, #0                   ; 02268404 00b0e0e3
.loc_02268408:
	ldr      r0, [sp, #4]             ; 02268408 04009de5
	add      r0, r0, r8, lsl #2       ; 0226840C 080180e0
	ldr      r5, [r0, #0x3c0]         ; 02268410 c05390e5
	ldrsb    r1, [r5, #0x1c]          ; 02268414 dc11d5e1
	cmp      r1, #0                   ; 02268418 000051e3
	bne      .loc_0226844C            ; 0226841C 0a00001a
	ldr      r0, [r5, #0x20]          ; 02268420 200095e5
	cmp      r0, #0                   ; 02268424 000050e3
	ldreq    r0, [r4, #0x400]         ; 02268428 00049405
	orreq    r0, r0, #0x40            ; 0226842C 40008003
	streq    r0, [r4, #0x400]         ; 02268430 00048405
	beq      .loc_02268540            ; 02268434 4100000a
	cmp      r0, #1                   ; 02268438 010050e3
	ldreq    r0, [r4, #0x400]         ; 0226843C 00049405
	orreq    r0, r0, #0x80            ; 02268440 80008003
	streq    r0, [r4, #0x400]         ; 02268444 00048405
	beq      .loc_02268540            ; 02268448 3c00000a
.loc_0226844C:
	cmp      r1, #5                   ; 0226844C 050051e3
	bne      .loc_02268480            ; 02268450 0a00001a
	ldr      r0, [r5, #0x20]          ; 02268454 200095e5
	cmp      r0, #0                   ; 02268458 000050e3
	ldreq    r0, [r4, #0x400]         ; 0226845C 00049405
	orreq    r0, r0, #0x100           ; 02268460 010c8003
	streq    r0, [r4, #0x400]         ; 02268464 00048405
	beq      .loc_02268540            ; 02268468 3400000a
	cmp      r0, #1                   ; 0226846C 010050e3
	ldreq    r0, [r4, #0x400]         ; 02268470 00049405
	orreq    r0, r0, #0x200           ; 02268474 020c8003
	streq    r0, [r4, #0x400]         ; 02268478 00048405
	beq      .loc_02268540            ; 0226847C 2f00000a
.loc_02268480:
	cmp      r1, #3                   ; 02268480 030051e3
	ldreq    r0, [r5]                 ; 02268484 00009505
	streq    r0, [sl, #0x28]          ; 02268488 28008a05
	beq      .loc_02268540            ; 0226848C 2b00000a
	cmp      r1, #4                   ; 02268490 040051e3
	ldreq    r0, [r5]                 ; 02268494 00009505
	streq    r0, [sl, #0x2c]          ; 02268498 2c008a05
	beq      .loc_02268540            ; 0226849C 2700000a
	ldr      r0, [r5, #0x20]          ; 022684A0 200095e5
	ldr      r6, [sl, #0xc]           ; 022684A4 0c609ae5
	cmp      r0, fp                   ; 022684A8 0b0050e1
	ldr      r7, [sl, #0x10]          ; 022684AC 10709ae5
	ldr      r0, [sb, #0x418]         ; 022684B0 180499e5
	moveq    r7, #0x60                ; 022684B4 6070a003
	addeq    r6, sb, #0xd0            ; 022684B8 d0608902
	tst      r0, #0x10                ; 022684BC 100010e3
	mov      r0, r5                   ; 022684C0 0500a0e1
	bne      .loc_022684E4            ; 022684C4 0600001a
	mov      r1, r6                   ; 022684C8 0610a0e1
	mov      r2, r7                   ; 022684CC 0720a0e1
	bl       Sub_02269EA8             ; 022684D0 740600eb
	cmp      r0, #0                   ; 022684D4 000050e3
	ldreq    r0, [r4, #0x400]         ; 022684D8 00049405
	orreq    r0, r0, #0x10            ; 022684DC 10008003
	b        .loc_022684F4            ; 022684E0 030000ea
.loc_022684E4:
	bl       Sub_02269F4C             ; 022684E4 980600eb
	cmp      r0, #1                   ; 022684E8 010050e3
	ldreq    r0, [r4, #0x400]         ; 022684EC 00049405
	biceq    r0, r0, #0x10            ; 022684F0 1000c003
.loc_022684F4:
	streq    r0, [r4, #0x400]         ; 022684F4 00048405
	ldr      r0, [sb, #0x418]         ; 022684F8 180499e5
	tst      r0, #0x10                ; 022684FC 100010e3
	bne      .loc_02268540            ; 02268500 0e00001a
	ldr      r0, [r5, #0x20]          ; 02268504 200095e5
	cmp      r0, fp                   ; 02268508 0b0050e1
	ldreq    r0, [r4, #0x400]         ; 0226850C 00049405
	orreq    r0, r0, #0x20            ; 02268510 20008003
	streq    r0, [r4, #0x400]         ; 02268514 00048405
	ldr      ip, [sl, #0x14]          ; 02268518 14c09ae5
	cmp      ip, #0                   ; 0226851C 00005ce3
	beq      .loc_02268540            ; 02268520 0600000a
	mov      r2, r6                   ; 02268524 0620a0e1
	mov      r3, r7                   ; 02268528 0730a0e1
	ldr      r0, [sl, #0x18]          ; 0226852C 18009ae5
	str      r0, [sp]                 ; 02268530 00008de5
	ldr      r0, [r5]                 ; 02268534 000095e5
	ldr      r1, [r5, #0x20]          ; 02268538 201095e5
	blx      ip                       ; 0226853C 3cff2fe1
.loc_02268540:
	ldr      r0, [sp, #0x10]          ; 02268540 10009de5
	add      r8, r8, #1               ; 02268544 018088e2
	ldrsb    r0, [r0, #0x10]          ; 02268548 d001d0e1
	cmp      r8, r0                   ; 0226854C 000058e1
	blt      .loc_02268408            ; 02268550 acffffba
.loc_02268554:
	ldr      r1, [sp, #0xc]           ; 02268554 0c109de5
	ldr      r0, [sp, #8]             ; 02268558 08009de5
	mov      r2, #0                   ; 0226855C 0020a0e3
	strb     r2, [r1, r0]             ; 02268560 0020c1e7
	mov      r0, #1                   ; 02268564 0100a0e3
	add      sp, sp, #0x14            ; 02268568 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226856C f08fbde8


Sub_02268570::
; General logic (not yet identified)
; arm at 0x02268570, 0x7C bytes
; calls: Thunk_02265628, Sub_02269C48, Thunk_02265D8C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02268570 70402de9
	ldr      r4, [pc, #0x68]          ; 02268574 68409fe5
	mov      r6, r1                   ; 02268578 0160a0e1
	ldr      r5, [r4, #4]             ; 0226857C 045094e5
	cmp      r5, #0                   ; 02268580 000055e3
	moveq    r0, #0                   ; 02268584 0000a003
	popeq    {r4, r5, r6, pc}         ; 02268588 7080bd08
	bl       Thunk_02265628           ; 0226858C 25f4ffeb
	cmp      r0, #4                   ; 02268590 040050e3
	movne    r0, #0                   ; 02268594 0000a013
	popne    {r4, r5, r6, pc}         ; 02268598 7080bd18
	ldr      r0, [r5, #0x418]         ; 0226859C 180495e5
	tst      r0, #2                   ; 022685A0 020010e3
	movne    r0, #0                   ; 022685A4 0000a013
	popne    {r4, r5, r6, pc}         ; 022685A8 7080bd18
	ldr      r0, [r5, #0x3a0]         ; 022685AC a00395e5
	mov      r1, r6                   ; 022685B0 0610a0e1
	bl       Sub_02269C48             ; 022685B4 a30500eb
	ldr      r0, [r5, #0x418]         ; 022685B8 180495e5
	; func pointer
	ldr      r2, [pc, #0x24]          ; 022685BC 24209fe5
	orr      r0, r0, #6               ; 022685C0 060080e3
	str      r0, [r5, #0x418]         ; 022685C4 180485e5
	ldr      r0, [r5, #0x3a0]         ; 022685C8 a00395e5
	mov      r1, #0x74                ; 022685CC 7410a0e3
	bl       Thunk_02265D8C           ; 022685D0 edf5ffeb
	mov      r0, #1                   ; 022685D4 0100a0e3
	str      r0, [r5, #0x41c]         ; 022685D8 1c0485e5
	str      r0, [r4]                 ; 022685DC 000084e5
	pop      {r4, r5, r6, pc}         ; 022685E0 7080bde8
	.word    0x022782C0          ; 022685E4
	; func pointer -> Sub_02268264
	.word    0x02268264          ; 022685E8


Sub_022685EC::
; General logic (not yet identified)
; arm at 0x022685EC, 0x7C bytes
; calls: Thunk_02265628, Sub_02269CA0, Thunk_02265D8C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022685EC 70402de9
	ldr      r4, [pc, #0x68]          ; 022685F0 68409fe5
	mov      r6, r1                   ; 022685F4 0160a0e1
	ldr      r5, [r4, #4]             ; 022685F8 045094e5
	cmp      r5, #0                   ; 022685FC 000055e3
	moveq    r0, #0                   ; 02268600 0000a003
	popeq    {r4, r5, r6, pc}         ; 02268604 7080bd08
	bl       Thunk_02265628           ; 02268608 06f4ffeb
	cmp      r0, #4                   ; 0226860C 040050e3
	movne    r0, #0                   ; 02268610 0000a013
	popne    {r4, r5, r6, pc}         ; 02268614 7080bd18
	ldr      r0, [r5, #0x418]         ; 02268618 180495e5
	tst      r0, #2                   ; 0226861C 020010e3
	movne    r0, #0                   ; 02268620 0000a013
	popne    {r4, r5, r6, pc}         ; 02268624 7080bd18
	ldr      r0, [r5, #0x3a0]         ; 02268628 a00395e5
	mov      r1, r6                   ; 0226862C 0610a0e1
	bl       Sub_02269CA0             ; 02268630 9a0500eb
	ldr      r0, [r5, #0x418]         ; 02268634 180495e5
	; func pointer
	ldr      r2, [pc, #0x24]          ; 02268638 24209fe5
	orr      r0, r0, #6               ; 0226863C 060080e3
	str      r0, [r5, #0x418]         ; 02268640 180485e5
	ldr      r0, [r5, #0x3a0]         ; 02268644 a00395e5
	mov      r1, #0x74                ; 02268648 7410a0e3
	bl       Thunk_02265D8C           ; 0226864C cef5ffeb
	mov      r0, #1                   ; 02268650 0100a0e3
	str      r0, [r5, #0x41c]         ; 02268654 1c0485e5
	str      r0, [r4]                 ; 02268658 000084e5
	pop      {r4, r5, r6, pc}         ; 0226865C 7080bde8
	.word    0x022782C0          ; 02268660
	; func pointer -> Sub_02268264
	.word    0x02268264          ; 02268664


Sub_02268668::
; General logic (not yet identified)
; arm at 0x02268668, 0x80 bytes
; calls: Thunk_02265628, Sub_02269B9C, Thunk_02265D8C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02268668 70402de9
	ldr      r4, [pc, #0x6c]          ; 0226866C 6c409fe5
	mov      r6, r0                   ; 02268670 0060a0e1
	ldr      r5, [r4, #4]             ; 02268674 045094e5
	cmp      r5, #0                   ; 02268678 000055e3
	moveq    r0, #0                   ; 0226867C 0000a003
	popeq    {r4, r5, r6, pc}         ; 02268680 7080bd08
	bl       Thunk_02265628           ; 02268684 e7f3ffeb
	cmp      r0, #4                   ; 02268688 040050e3
	movne    r0, #0                   ; 0226868C 0000a013
	popne    {r4, r5, r6, pc}         ; 02268690 7080bd18
	ldr      r0, [r5, #0x418]         ; 02268694 180495e5
	tst      r0, #2                   ; 02268698 020010e3
	movne    r0, #0                   ; 0226869C 0000a013
	popne    {r4, r5, r6, pc}         ; 022686A0 7080bd18
	ldr      r0, [r5, #0x3a0]         ; 022686A4 a00395e5
	mov      r1, r6                   ; 022686A8 0610a0e1
	bl       Sub_02269B9C             ; 022686AC 3a0500eb
	ldr      r0, [r5, #0x418]         ; 022686B0 180495e5
	; func pointer
	ldr      r2, [pc, #0x28]          ; 022686B4 28209fe5
	orr      r0, r0, #6               ; 022686B8 060080e3
	str      r0, [r5, #0x418]         ; 022686BC 180485e5
	ldr      r0, [r5, #0x3a0]         ; 022686C0 a00395e5
	mov      r1, #0x74                ; 022686C4 7410a0e3
	bl       Thunk_02265D8C           ; 022686C8 aff5ffeb
	mov      r0, #1                   ; 022686CC 0100a0e3
	str      r0, [r5, #0x41c]         ; 022686D0 1c0485e5
	str      r0, [r4]                 ; 022686D4 000084e5
	mov      r0, #1                   ; 022686D8 0100a0e3
	pop      {r4, r5, r6, pc}         ; 022686DC 7080bde8
	.word    0x022782C0          ; 022686E0
	; func pointer -> Sub_02268264
	.word    0x02268264          ; 022686E4


Sub_022686E8::
; General logic (not yet identified)
; arm at 0x022686E8, 0x9C bytes
; calls: Thunk_02265628, Thunk_02265638, Sub_02269BF0, Thunk_02265D8C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022686E8 38402de9
	ldr      r0, [pc, #0x88]          ; 022686EC 88009fe5
	ldr      r4, [r0, #4]             ; 022686F0 044090e5
	cmp      r4, #0                   ; 022686F4 000054e3
	moveq    r0, #0                   ; 022686F8 0000a003
	popeq    {r3, r4, r5, pc}         ; 022686FC 3880bd08
	bl       Thunk_02265628           ; 02268700 c8f3ffeb
	cmp      r0, #4                   ; 02268704 040050e3
	movne    r0, #0                   ; 02268708 0000a013
	popne    {r3, r4, r5, pc}         ; 0226870C 3880bd18
	ldr      r0, [r4, #0x418]         ; 02268710 180494e5
	tst      r0, #2                   ; 02268714 020010e3
	movne    r0, #0                   ; 02268718 0000a013
	popne    {r3, r4, r5, pc}         ; 0226871C 3880bd18
	mvn      r5, #0                   ; 02268720 0050e0e3
	bl       Thunk_02265638           ; 02268724 c3f3ffeb
	cmp      r0, #0                   ; 02268728 000050e3
	moveq    r5, #0                   ; 0226872C 0050a003
	bl       Thunk_02265638           ; 02268730 c0f3ffeb
	cmp      r0, #1                   ; 02268734 010050e3
	moveq    r5, #1                   ; 02268738 0150a003
	ldr      r0, [r4, #0x3a0]         ; 0226873C a00394e5
	mov      r1, r5                   ; 02268740 0510a0e1
	bl       Sub_02269BF0             ; 02268744 290500eb
	ldr      r0, [r4, #0x418]         ; 02268748 180494e5
	; func pointer
	ldr      r2, [pc, #0x2c]          ; 0226874C 2c209fe5
	orr      r0, r0, #6               ; 02268750 060080e3
	str      r0, [r4, #0x418]         ; 02268754 180484e5
	ldr      r0, [r4, #0x3a0]         ; 02268758 a00394e5
	mov      r1, #0x74                ; 0226875C 7410a0e3
	bl       Thunk_02265D8C           ; 02268760 89f5ffeb
	mov      r1, #1                   ; 02268764 0110a0e3
	ldr      r0, [pc, #0xc]           ; 02268768 0c009fe5
	str      r1, [r4, #0x41c]         ; 0226876C 1c1484e5
	str      r1, [r0]                 ; 02268770 001080e5
	mov      r0, #1                   ; 02268774 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02268778 3880bde8
	.word    0x022782C0          ; 0226877C
	; func pointer -> Sub_02268264
	.word    0x02268264          ; 02268780


Sub_02268784::
; General logic (not yet identified)
; arm at 0x02268784, 0x74 bytes
; calls: Sub_02269E10, Thunk_02265D8C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02268784 10402de9
	movs     r4, r1                   ; 02268788 0140b0e1
	popeq    {r4, pc}                 ; 0226878C 1080bd08
	ldr      r1, [r4, #0x418]         ; 02268790 181494e5
	tst      r1, #2                   ; 02268794 020011e3
	ldrne    r0, [r4, #0x41c]         ; 02268798 1c049415
	cmpne    r0, #1                   ; 0226879C 01005013
	popeq    {r4, pc}                 ; 022687A0 1080bd08
	tst      r1, #4                   ; 022687A4 040011e3
	bicne    r0, r1, #6               ; 022687A8 0600c113
	strne    r0, [r4, #0x418]         ; 022687AC 18048415
	popne    {r4, pc}                 ; 022687B0 1080bd18
	ldr      r0, [r4, #0x3a0]         ; 022687B4 a00394e5
	bl       Sub_02269E10             ; 022687B8 940500eb
	cmp      r0, #0                   ; 022687BC 000050e3
	ldrne    r0, [r4, #0x418]         ; 022687C0 18049415
	; func pointer
	ldr      r2, [pc, #0x24]          ; 022687C4 24209fe5
	orrne    r0, r0, #4               ; 022687C8 04008013
	strne    r0, [r4, #0x418]         ; 022687CC 18048415
	ldr      r0, [r4, #0x3a0]         ; 022687D0 a00394e5
	mov      r1, #0x74                ; 022687D4 7410a0e3
	bl       Thunk_02265D8C           ; 022687D8 6bf5ffeb
	mov      r1, #1                   ; 022687DC 0110a0e3
	ldr      r0, [pc, #0xc]           ; 022687E0 0c009fe5
	str      r1, [r4, #0x41c]         ; 022687E4 1c1484e5
	str      r1, [r0]                 ; 022687E8 001080e5
	pop      {r4, pc}                 ; 022687EC 1080bde8
	; func pointer -> Sub_02268264
	.word    0x02268264          ; 022687F0
	.word    0x022782C0          ; 022687F4


Sub_022687F8::
; General logic (not yet identified)
; arm at 0x022687F8, 0x34 bytes
; calls: Sub_02267070
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022687F8 70402de9
	mov      r6, r1                   ; 022687FC 0160a0e1
	mov      r4, r2                   ; 02268800 0240a0e1
	bl       OsDisableIrq             ; 02268804 ba7af6eb
	mov      r5, r0                   ; 02268808 0050a0e1
	mov      r0, r6                   ; 0226880C 0600a0e1
	mov      r1, r4                   ; 02268810 0410a0e1
	bl       Sub_02267070             ; 02268814 15faffeb
	mov      r4, r0                   ; 02268818 0040a0e1
	mov      r0, r5                   ; 0226881C 0500a0e1
	bl       OsRestoreIrq             ; 02268820 b87af6eb
	mov      r0, r4                   ; 02268824 0400a0e1
	pop      {r4, r5, r6, pc}         ; 02268828 7080bde8


Sub_0226882C::
; General logic (not yet identified)
; arm at 0x0226882C, 0x28 bytes
; calls: Sub_022670C8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226882C 38402de9
	movs     r5, r1                   ; 02268830 0150b0e1
	popeq    {r3, r4, r5, pc}         ; 02268834 3880bd08
	bl       OsDisableIrq             ; 02268838 ad7af6eb
	mov      r4, r0                   ; 0226883C 0040a0e1
	mov      r0, r5                   ; 02268840 0500a0e1
	bl       Sub_022670C8             ; 02268844 1ffaffeb
	mov      r0, r4                   ; 02268848 0400a0e1
	bl       OsRestoreIrq             ; 0226884C ad7af6eb
	pop      {r3, r4, r5, pc}         ; 02268850 3880bde8


Sub_02268854::
; Leaf function (calls nothing)
; arm at 0x02268854, 0x48 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02268854 38402de9
	sub      sp, sp, #8               ; 02268858 08d04de2
	mov      r5, r0                   ; 0226885C 0050a0e1
	mov      r2, #3                   ; 02268860 0320a0e3
	mov      r4, r1                   ; 02268864 0140a0e1
	str      r2, [r5]                 ; 02268868 002085e5
	mov      r2, #1                   ; 0226886C 0120a0e3
	add      r0, sp, #4               ; 02268870 04008de2
	add      r1, sp, #0               ; 02268874 00108de2
	str      r2, [r4]                 ; 02268878 002084e5
	bl       Sub_02060FC4             ; 0226887C d0e1f7eb
	cmp      r0, #0                   ; 02268880 000050e3
	ldrne    r0, [sp, #4]             ; 02268884 04009d15
	strne    r0, [r5]                 ; 02268888 00008515
	ldrne    r0, [sp]                 ; 0226888C 00009d15
	strne    r0, [r4]                 ; 02268890 00008415
	add      sp, sp, #8               ; 02268894 08d08de2
	pop      {r3, r4, r5, pc}         ; 02268898 3880bde8


Thunk_0226889C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0226889C, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 0226889C 1eff2fe1


Sub_022688A0::
; Leaf function (calls nothing)
; arm at 0x022688A0, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r2, #0x68]          ; 022688A0 680092e5
	bic      r0, r0, #0x400           ; 022688A4 010bc0e3
	str      r0, [r2, #0x68]          ; 022688A8 680082e5
	bx       lr                       ; 022688AC 1eff2fe1


Sub_022688B0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022688B0, 0x40 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022688B0 10402de9
	cmp      r1, #0                   ; 022688B4 000051e3
	popeq    {r4, pc}                 ; 022688B8 1080bd08
	add      ip, r3, #0x400           ; 022688BC 01cb83e2
	ldrsb    r4, [ip, #0xc0]          ; 022688C0 d04cdce1
	ldrsb    ip, [r3, #0x81]          ; 022688C4 d1c8d3e1
	add      lr, r4, #1               ; 022688C8 01e084e2
	strb     lr, [r3, #0x4c0]         ; 022688CC c0e4c3e5
	cmp      r0, ip                   ; 022688D0 0c0050e1
	popne    {r4, pc}                 ; 022688D4 1080bd18
	add      ip, r3, #0x120           ; 022688D8 12ce83e2
	mov      r3, #0x74                ; 022688DC 7430a0e3
	mov      r0, r1                   ; 022688E0 0100a0e1
	mla      r1, r4, r3, ip           ; 022688E4 94c321e0
	bl       MiCpuCopy8               ; 022688E8 047ef6eb
	pop      {r4, pc}                 ; 022688EC 1080bde8


Sub_022688F0::
; Leaf function (calls nothing)
; arm at 0x022688F0, 0x5C bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022688F0 10402de9
	mov      r4, r2                   ; 022688F4 0240a0e1
	cmp      r0, #0                   ; 022688F8 000050e3
	popne    {r4, pc}                 ; 022688FC 1080bd18
	ldr      r0, [pc, #0x34]          ; 02268900 34009fe5
	bl       Sub_0206FF54             ; 02268904 921df8eb
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02268908 30009fe5
	mov      r1, #0                   ; 0226890C 0010a0e3
	bl       #0x2064458               ; 02268910 d0eef7eb
	; func pointer
	ldr      r0, [pc, #0x28]          ; 02268914 28009fe5
	mov      r1, r4                   ; 02268918 0410a0e1
	bl       #0x206fe44               ; 0226891C 481df8eb
	; func pointer
	ldr      r0, [pc, #0x20]          ; 02268920 20009fe5
	mov      r1, r4                   ; 02268924 0410a0e1
	bl       #0x206fe6c               ; 02268928 4f1df8eb
	ldr      r0, [r4, #0x68]          ; 0226892C 680094e5
	orr      r0, r0, #2               ; 02268930 020080e3
	str      r0, [r4, #0x68]          ; 02268934 680084e5
	pop      {r4, pc}                 ; 02268938 1080bde8
	.word    0x00007530          ; 0226893C
	; func pointer -> Thunk_0226889C
	.word    0x0226889C          ; 02268940
	; func pointer -> Sub_022688A0
	.word    0x022688A0          ; 02268944
	; func pointer -> Sub_022688B0
	.word    0x022688B0          ; 02268948


Sub_0226894C::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0226894C, 0xAC bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226894C 10402de9
	cmp      r0, #0                   ; 02268950 000050e3
	ldr      r4, [sp, #0xc]           ; 02268954 0c409de5
	beq      .loc_02268970            ; 02268958 0400000a
	cmp      r0, #0xa                 ; 0226895C 0a0050e3
	moveq    r0, #3                   ; 02268960 0300a003
	movne    r0, #4                   ; 02268964 0400a013
	str      r0, [r4, #0x6c]          ; 02268968 6c0084e5
	pop      {r4, pc}                 ; 0226896C 1080bde8
.loc_02268970:
	cmp      r1, #0                   ; 02268970 000051e3
	movne    r0, #2                   ; 02268974 0200a013
	strne    r0, [r4, #0x6c]          ; 02268978 6c008415
	popne    {r4, pc}                 ; 0226897C 1080bd18
	bl       Sub_02064638             ; 02268980 2ceff7eb
	strb     r0, [r4, #0x80]          ; 02268984 8000c4e5
	mvn      r0, #0                   ; 02268988 0000e0e3
	strb     r0, [r4, #0x81]          ; 0226898C 8100c4e5
	bl       Sub_02064708             ; 02268990 5ceff7eb
	ldrsb    r1, [r4, #0x80]          ; 02268994 d018d4e1
	mov      r2, #1                   ; 02268998 0120a0e3
	mov      r3, #0                   ; 0226899C 0030a0e3
	mvn      r1, r2, lsl r1           ; 022689A0 1211e0e1
	and      r2, r0, r1               ; 022689A4 012000e0
	mov      r1, #1                   ; 022689A8 0110a0e3
.loc_022689AC:
	tst      r2, r1, lsl r3           ; 022689AC 110312e1
	strbne   r3, [r4, #0x81]          ; 022689B0 8130c415
	bne      .loc_022689CC            ; 022689B4 0400001a
	add      r0, r3, #1               ; 022689B8 010083e2
	lsl      r0, r0, #0x18            ; 022689BC 000ca0e1
	asr      r3, r0, #0x18            ; 022689C0 403ca0e1
	cmp      r3, #0x10                ; 022689C4 100053e3
	blt      .loc_022689AC            ; 022689C8 f7ffffba
.loc_022689CC:
	ldrsb    r0, [r4, #0x81]          ; 022689CC d108d4e1
	cmn      r0, #1                   ; 022689D0 010070e3
	popeq    {r4, pc}                 ; 022689D4 1080bd08
	add      r1, r4, #0xc1            ; 022689D8 c11084e2
	and      r0, r0, #0xff            ; 022689DC ff0000e2
	add      r1, r1, #0x400           ; 022689E0 011b81e2
	mov      r2, #0x80                ; 022689E4 8020a0e3
	bl       Sub_0206FDF8             ; 022689E8 021df8eb
	mov      r0, #1                   ; 022689EC 0100a0e3
	str      r0, [r4, #0x6c]          ; 022689F0 6c0084e5
	pop      {r4, pc}                 ; 022689F4 1080bde8


NetSetGamespyGameKeys::
; References strings: "game_mode" | "game_grade"
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022689F8, 0x90 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022689F8 f8402de9
	mov      r6, r1                   ; 022689FC 0160a0e1
	mvn      r5, #0                   ; 02268A00 0050e0e3
	; string "game_mode"
	ldr      r1, [pc, #0x70]          ; 02268A04 70109fe5
	mov      r2, r5                   ; 02268A08 0520a0e1
	mov      r7, r0                   ; 02268A0C 0070a0e1
	bl       Sub_02065958             ; 02268A10 d0f3f7eb
	mov      r4, r0                   ; 02268A14 0040a0e1
	; string "game_grade"
	ldr      r1, [pc, #0x60]          ; 02268A18 60109fe5
	mov      r0, r7                   ; 02268A1C 0700a0e1
	mov      r2, r5                   ; 02268A20 0520a0e1
	bl       Sub_02065958             ; 02268A24 cbf3f7eb
	cmp      r6, #0                   ; 02268A28 000056e3
	moveq    r0, #0                   ; 02268A2C 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02268A30 f880bd08
	cmp      r4, r5                   ; 02268A34 050054e1
	cmpne    r0, r5                   ; 02268A38 05005011
	moveq    r0, #0                   ; 02268A3C 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02268A40 f880bd08
	ldr      r1, [r6, #4]             ; 02268A44 041096e5
	cmp      r1, r4                   ; 02268A48 040051e1
	movne    r0, #0                   ; 02268A4C 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 02268A50 f880bd18
	ldr      r1, [r6, #8]             ; 02268A54 081096e5
	subs     r1, r1, r0               ; 02268A58 001051e0
	mulmi    r0, r1, r5               ; 02268A5C 91050040
	movmi    r1, r0                   ; 02268A60 0010a041
	ldr      r0, [pc, #0x18]          ; 02268A64 18009fe5
	cmp      r1, r0                   ; 02268A68 000051e1
	movgt    r1, r0                   ; 02268A6C 0010a0c1
	ldr      r0, [pc, #0xc]           ; 02268A70 0c009fe5
	sub      r0, r0, r1               ; 02268A74 010040e0
	pop      {r3, r4, r5, r6, r7, pc} ; 02268A78 f880bde8
	; ptr to string "game_mode"
	.word    0x02275820          ; 02268A7C
	; ptr to string "game_grade"
	.word    0x0227582C          ; 02268A80
	.word    0x007FFFFF          ; 02268A84


Sub_02268A88::
; Leaf function (calls nothing)
; arm at 0x02268A88, 0x30 bytes
; called from 0 known site(s)
	.arm
	cmp      r0, #0                   ; 02268A88 000050e3
	bxne     lr                       ; 02268A8C 1eff2f11
	ldr      r0, [r2, #0x68]          ; 02268A90 680092e5
	tst      r0, #2                   ; 02268A94 020010e3
	bxeq     lr                       ; 02268A98 1eff2f01
	cmp      r1, #0                   ; 02268A9C 000051e3
	orrne    r0, r0, #0x8000          ; 02268AA0 02098013
	strne    r0, [r2, #0x68]          ; 02268AA4 68008215
	ldr      r0, [r2, #0x68]          ; 02268AA8 680092e5
	orr      r0, r0, #4               ; 02268AAC 040080e3
	str      r0, [r2, #0x68]          ; 02268AB0 680082e5
	bx       lr                       ; 02268AB4 1eff2fe1


Sub_02268AB8::
; Contains a loop
; arm at 0x02268AB8, 0xC4 bytes
; calls: Sub_02266708, Sub_022669A4, Sub_0226671C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02268AB8 f0412de9
	mov      r4, r0                   ; 02268ABC 0040a0e1
	mov      r7, r3                   ; 02268AC0 0370a0e1
	mov      r5, r1                   ; 02268AC4 0150a0e1
	mov      r0, r7                   ; 02268AC8 0700a0e1
	mov      r1, r4                   ; 02268ACC 0410a0e1
	mov      r8, r2                   ; 02268AD0 0280a0e1
	bl       Sub_02266708             ; 02268AD4 0bf7ffeb
	mov      r6, r0                   ; 02268AD8 0060a0e1
	cmp      r5, #0                   ; 02268ADC 000055e3
	beq      .loc_02268AF0            ; 02268AE0 0200000a
	ldrsb    r0, [r8]                 ; 02268AE4 d000d8e1
	cmp      r0, #0                   ; 02268AE8 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02268AEC f081bd08
.loc_02268AF0:
	cmp      r5, #4                   ; 02268AF0 040055e3
	addls    pc, pc, r5, lsl #2       ; 02268AF4 05f18f90
	b        .loc_02268B28            ; 02268AF8 0a0000ea
.loc_02268AFC:
	b        .loc_02268B10            ; 02268AFC 030000ea
.loc_02268B00:
	b        .loc_02268B14            ; 02268B00 030000ea
.loc_02268B04:
	b        .loc_02268B1C            ; 02268B04 040000ea
.loc_02268B08:
	b        .loc_02268B20            ; 02268B08 040000ea
.loc_02268B0C:
	b        .loc_02268B24            ; 02268B0C 040000ea
.loc_02268B10:
	b        .loc_02268B28            ; 02268B10 040000ea
.loc_02268B14:
	mov      r5, #1                   ; 02268B14 0150a0e3
	b        .loc_02268B2C            ; 02268B18 030000ea
.loc_02268B1C:
	b        .loc_02268B14            ; 02268B1C fcffffea
.loc_02268B20:
	b        .loc_02268B14            ; 02268B20 fbffffea
.loc_02268B24:
	b        .loc_02268B14            ; 02268B24 faffffea
.loc_02268B28:
	mov      r5, #0                   ; 02268B28 0050a0e3
.loc_02268B2C:
	mov      r0, r7                   ; 02268B2C 0700a0e1
	mov      r1, r4                   ; 02268B30 0410a0e1
	bl       Sub_022669A4             ; 02268B34 9af7ffeb
	bl       Sub_0205AAA8             ; 02268B38 dac7f7eb
	cmp      r0, #0                   ; 02268B3C 000050e3
	moveq    r5, #0                   ; 02268B40 0050a003
	cmp      r5, #0                   ; 02268B44 000055e3
	cmpne    r6, #0                   ; 02268B48 00005613
	popeq    {r4, r5, r6, r7, r8, pc} ; 02268B4C f081bd08
	mov      r0, r6                   ; 02268B50 0600a0e1
	mov      r1, r8                   ; 02268B54 0810a0e1
	mov      r2, #0x1a                ; 02268B58 1a20a0e3
	bl       Strlen_0201AF04          ; 02268B5C e8c8f6eb
	cmp      r0, #0                   ; 02268B60 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02268B64 f081bd08
	mov      r0, r7                   ; 02268B68 0700a0e1
	mov      r1, r4                   ; 02268B6C 0410a0e1
	mov      r2, r8                   ; 02268B70 0820a0e1
	bl       Sub_0226671C             ; 02268B74 e8f6ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02268B78 f081bde8


Thunk_02268B7C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02268B7C, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02268B7C 04c09fe5
	mov      r0, r2                   ; 02268B80 0200a0e1
	bx       ip                       ; 02268B84 1cff2fe1
	; func pointer -> Sub_02266280
	.word    0x02266280          ; 02268B88


Thunk_02268B8C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02268B8C, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02268B8C 04c09fe5
	mov      r0, r1                   ; 02268B90 0100a0e1
	bx       ip                       ; 02268B94 1cff2fe1
	; func pointer -> Sub_02266280
	.word    0x02266280          ; 02268B98


Sub_02268B9C::
; General logic (not yet identified)
; arm at 0x02268B9C, 0x20 bytes
; calls: Sub_02267070
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02268B9C 08402de9
	mov      r0, #0x690               ; 02268BA0 690ea0e3
	mov      r1, #0x20                ; 02268BA4 2010a0e3
	bl       Sub_02267070             ; 02268BA8 30f9ffeb
	ldr      r1, [pc, #4]             ; 02268BAC 04109fe5
	str      r0, [r1]                 ; 02268BB0 000081e5
	pop      {r3, pc}                 ; 02268BB4 0880bde8
	.word    0x022782C8          ; 02268BB8


Sub_02268BBC::
; General logic (not yet identified)
; arm at 0x02268BBC, 0x20 bytes
; calls: Sub_022670C8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02268BBC 10402de9
	ldr      r4, [pc, #0x10]          ; 02268BC0 10409fe5
	ldr      r0, [r4]                 ; 02268BC4 000094e5
	bl       Sub_022670C8             ; 02268BC8 3ef9ffeb
	mov      r0, #0                   ; 02268BCC 0000a0e3
	str      r0, [r4]                 ; 02268BD0 000084e5
	pop      {r4, pc}                 ; 02268BD4 1080bde8
	.word    0x022782C8          ; 02268BD8


Sub_02268BDC::
; References strings: "digimonsleds"
; Leaf function (calls nothing)
; arm at 0x02268BDC, 0x2C bytes
; called from 0 known site(s)
	.arm
	; string "digimonsleds"
	ldr      r0, [pc, #0x10]          ; 02268BDC 10009fe5
	ldr      r1, [pc, #0x10]          ; 02268BE0 10109fe5
	; func pointer
	ldr      r2, [pc, #0x10]          ; 02268BE4 10209fe5
	; func pointer
	ldr      r3, [pc, #0x10]          ; 02268BE8 10309fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 02268BEC 10c09fe5
	bx       ip                       ; 02268BF0 1cff2fe1
	; ptr to string "digimonsleds"
	.word    0x02275838          ; 02268BF4
	.word    0x424C454A          ; 02268BF8
	; func pointer -> Sub_022687F8
	.word    0x022687F8          ; 02268BFC
	; func pointer -> Sub_0226882C
	.word    0x0226882C          ; 02268C00
	.word    0x020610F4          ; 02268C04


Thunk_02268C08::
; Thunk/veneer: forwards control to another routine
; arm at 0x02268C08, 0xC bytes
; called from 1 known site(s)
	.arm
	; ptr 0x022757EC
	ldr      r0, [pc]                 ; 02268C08 00009fe5
	bx       lr                       ; 02268C0C 1eff2fe1
	.word    0x022757EC          ; 02268C10


Sub_02268C14::
; References strings: "mB26Li" | "op wait"
; Uses multiply instructions
; Contains a loop
; arm at 0x02268C14, 0x560 bytes
; calls: Thunk_0226699C, Sub_022669A4, Memcpy_022665EC, Sub_02266280, Sub_02269668, Sub_02268854, Sub_02269A98, Sub_02269E94 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02268C14 f0472de9
	sub      sp, sp, #0x10            ; 02268C18 10d04de2
	ldr      r1, [pc, #0x52c]         ; 02268C1C 2c159fe5
	mov      r8, r0                   ; 02268C20 0080a0e1
	ldr      r7, [r1]                 ; 02268C24 007091e5
	mov      r4, #0xe                 ; 02268C28 0e40a0e3
	cmp      r7, #0                   ; 02268C2C 000057e3
	mov      r5, #0                   ; 02268C30 0050a0e3
	addeq    sp, sp, #0x10            ; 02268C34 10d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02268C38 f087bd08
	ldr      r0, [r8, #0x20]          ; 02268C3C 200098e5
	cmp      r0, #0xe                 ; 02268C40 0e0050e3
	addls    pc, pc, r0, lsl #2       ; 02268C44 00f18f90
	b        .loc_02269124            ; 02268C48 350100ea
.loc_02268C4C:
	b        .loc_02269124            ; 02268C4C 340100ea
.loc_02268C50:
	b        .loc_02269124            ; 02268C50 330100ea
.loc_02268C54:
	b        .loc_02268C88            ; 02268C54 0b0000ea
.loc_02268C58:
	b        .loc_02268D40            ; 02268C58 380000ea
.loc_02268C5C:
	b        .loc_02268D88            ; 02268C5C 490000ea
.loc_02268C60:
	b        .loc_02268DC8            ; 02268C60 580000ea
.loc_02268C64:
	b        .loc_02268E1C            ; 02268C64 6c0000ea
.loc_02268C68:
	b        .loc_02268EE0            ; 02268C68 9c0000ea
.loc_02268C6C:
	b        .loc_02268F20            ; 02268C6C ab0000ea
.loc_02268C70:
	b        .loc_02268F9C            ; 02268C70 c90000ea
.loc_02268C74:
	b        .loc_02269048            ; 02268C74 f30000ea
.loc_02268C78:
	b        .loc_02269080            ; 02268C78 000100ea
.loc_02268C7C:
	b        .loc_022690A8            ; 02268C7C 090100ea
.loc_02268C80:
	b        .loc_022690D4            ; 02268C80 130100ea
.loc_02268C84:
	b        .loc_022690F4            ; 02268C84 1a0100ea
.loc_02268C88:
	bl       Sub_020582F0             ; 02268C88 98bdf7eb
	bl       Sub_0205829C             ; 02268C8C 82bdf7eb
	cmp      r0, #0                   ; 02268C90 000050e3
	beq      .loc_02269124            ; 02268C94 2201000a
	mov      r0, r5                   ; 02268C98 0500a0e1
	bl       Sub_02060FA4             ; 02268C9C c0e0f7eb
	cmp      r0, #0                   ; 02268CA0 000050e3
	bne      .loc_02269124            ; 02268CA4 1e01001a
	ldr      r0, [r7, #0x68]          ; 02268CA8 680097e5
	orr      r0, r0, #1               ; 02268CAC 010080e3
	str      r0, [r7, #0x68]          ; 02268CB0 680087e5
	ldr      r0, [r8, #0x30]          ; 02268CB4 300098e5
	bl       Thunk_0226699C           ; 02268CB8 37f7ffeb
	bl       Sub_0205B53C             ; 02268CBC 1ecaf7eb
	ldr      r0, [r8, #0x10]          ; 02268CC0 100098e5
	mov      r1, #0x74                ; 02268CC4 7410a0e3
	add      r0, r0, #0x3f            ; 02268CC8 3f0080e2
	bic      r2, r0, #0x3f            ; 02268CCC 3f20c0e3
	asr      r0, r2, #5               ; 02268CD0 c202a0e1
	add      r0, r2, r0, lsr #26      ; 02268CD4 200d82e0
	asr      r0, r0, #6               ; 02268CD8 4003a0e1
	mul      r6, r0, r1               ; 02268CDC 900106e0
	ldr      r0, [r8, #0x30]          ; 02268CE0 300098e5
	bl       Thunk_0226699C           ; 02268CE4 2cf7ffeb
	mov      sl, r0                   ; 02268CE8 00a0a0e1
	ldr      r0, [r8, #0x30]          ; 02268CEC 300098e5
	mov      r1, r5                   ; 02268CF0 0510a0e1
	bl       Sub_022669A4             ; 02268CF4 2af7ffeb
	mov      sb, r0                   ; 02268CF8 0090a0e1
	ldr      r0, [r8, #0x30]          ; 02268CFC 300098e5
	bl       Memcpy_022665EC          ; 02268D00 39f6ffeb
	stm      sp, {r6, sb}             ; 02268D04 40028de8
	str      r0, [sp, #8]             ; 02268D08 08008de5
	ldr      r1, [pc, #0x440]         ; 02268D0C 40149fe5
	; string "mB26Li"
	ldr      r2, [pc, #0x440]         ; 02268D10 40249fe5
	mov      r3, r6                   ; 02268D14 0630a0e1
	mov      r0, sl                   ; 02268D18 0a00a0e1
	bl       Sub_02063A44             ; 02268D1C 48ebf7eb
	add      r0, r7, #0x5e0           ; 02268D20 5e0e87e2
	; func pointer
	ldr      r2, [pc, #0x430]         ; 02268D24 30249fe5
	mov      r1, r5                   ; 02268D28 0510a0e1
	add      r0, r0, #6               ; 02268D2C 060080e2
	mov      r3, r7                   ; 02268D30 0730a0e1
	bl       Sub_02064004             ; 02268D34 b2ecf7eb
	mov      r0, #3                   ; 02268D38 0300a0e3
	b        .loc_02268E90            ; 02268D3C 530000ea
.loc_02268D40:
	bl       Sub_02063DAC             ; 02268D40 19ecf7eb
	ldr      r0, [r7, #0x68]          ; 02268D44 680097e5
	tst      r0, #2                   ; 02268D48 020010e3
	beq      .loc_02269124            ; 02268D4C f400000a
	ldr      r5, [r8, #0x30]          ; 02268D50 305098e5
	; func pointer
	ldr      r0, [pc, #0x404]         ; 02268D54 04049fe5
	str      r5, [sp]                 ; 02268D58 00508de5
	str      r0, [sp, #4]             ; 02268D5C 04008de5
	; func pointer
	ldr      r1, [pc, #0x3fc]         ; 02268D60 fc139fe5
	; func pointer
	ldr      r3, [pc, #0x3fc]         ; 02268D64 fc339fe5
	mov      r2, r7                   ; 02268D68 0720a0e1
	mov      r0, #0                   ; 02268D6C 0000a0e3
	str      r5, [sp, #8]             ; 02268D70 08508de5
	bl       Sub_02064104             ; 02268D74 e2ecf7eb
	add      r0, r8, #0x34            ; 02268D78 340088e2
	bl       Sub_02061844             ; 02268D7C b0e2f7eb
	mov      r0, #4                   ; 02268D80 0400a0e3
	b        .loc_02268E90            ; 02268D84 410000ea
.loc_02268D88:
	bl       Sub_02063DAC             ; 02268D88 07ecf7eb
	ldr      r0, [r7, #0x68]          ; 02268D8C 680097e5
	tst      r0, #4                   ; 02268D90 040010e3
	beq      .loc_02269124            ; 02268D94 e200000a
	tst      r0, #0x8000              ; 02268D98 020910e3
	beq      .loc_02268DB4            ; 02268D9C 0400000a
	ldr      r0, [r8, #0x30]          ; 02268DA0 300098e5
	bl       Sub_02266280             ; 02268DA4 35f5ffeb
	ldr      r0, [r7, #0x68]          ; 02268DA8 680097e5
	bic      r0, r0, #0x8000          ; 02268DAC 0209c0e3
	str      r0, [r7, #0x68]          ; 02268DB0 680087e5
.loc_02268DB4:
	ldr      r1, [r8, #0x30]          ; 02268DB4 301098e5
	; func pointer
	ldr      r0, [pc, #0x3ac]         ; 02268DB8 ac039fe5
	bl       #0x2061920               ; 02268DBC d7e2f7eb
	mov      r0, #5                   ; 02268DC0 0500a0e3
	b        .loc_02268E90            ; 02268DC4 310000ea
.loc_02268DC8:
	bl       Sub_02063DAC             ; 02268DC8 f7ebf7eb
	mvn      r3, #0                   ; 02268DCC 0030e0e3
	str      r3, [r7, #0x6c]          ; 02268DD0 6c3087e5
	mov      r6, #0x80                ; 02268DD4 8060a0e3
	strb     r3, [r7, #0x80]          ; 02268DD8 8030c7e5
	mov      r1, r5                   ; 02268DDC 0510a0e1
	mov      r2, r6                   ; 02268DE0 0620a0e1
	add      r0, r7, #0xa0            ; 02268DE4 a00087e2
	strb     r3, [r7, #0x81]          ; 02268DE8 8130c7e5
	bl       MiCpuFill8               ; 02268DEC 657cf6eb
	mov      r1, r5                   ; 02268DF0 0510a0e1
	add      r0, r7, #0x120           ; 02268DF4 120e87e2
	mov      r2, #0x400               ; 02268DF8 012ba0e3
	bl       MiCpuFill8               ; 02268DFC 617cf6eb
	add      r0, r7, #0xc1            ; 02268E00 c10087e2
	mov      r2, r6                   ; 02268E04 0620a0e1
	add      r0, r0, #0x400           ; 02268E08 010b80e2
	mov      r1, r5                   ; 02268E0C 0510a0e1
	strb     r5, [r7, #0x4c0]         ; 02268E10 c054c7e5
	bl       MiCpuFill8               ; 02268E14 5b7cf6eb
	b        .loc_02269124            ; 02268E18 c10000ea
.loc_02268E1C:
	bl       Sub_02063DAC             ; 02268E1C e2ebf7eb
	ldr      r0, [r7, #0x6c]          ; 02268E20 6c0097e5
	cmp      r0, #0                   ; 02268E24 000050e3
	beq      .loc_02269124            ; 02268E28 bd00000a
	cmp      r0, #1                   ; 02268E2C 010050e3
	bne      .loc_02268E98            ; 02268E30 1800001a
	ldrb     r0, [r7, #0x81]          ; 02268E34 8100d7e5
	bl       Sub_0206474C             ; 02268E38 43eef7eb
	cmp      r0, #0                   ; 02268E3C 000050e3
	beq      .loc_02269124            ; 02268E40 b700000a
	ldrb     r0, [r7, #0x81]          ; 02268E44 8100d7e5
	bl       Thunk_0206FC10           ; 02268E48 701bf8eb
	cmp      r0, #0                   ; 02268E4C 000050e3
	beq      .loc_02269124            ; 02268E50 b300000a
	ldr      r0, [r7, #0x68]          ; 02268E54 680097e5
	orr      r0, r0, #8               ; 02268E58 080080e3
	str      r0, [r7, #0x68]          ; 02268E5C 680087e5
	ldr      r0, [r8]                 ; 02268E60 000098e5
	bic      r2, r0, #0x18            ; 02268E64 1820c0e3
	str      r2, [r8]                 ; 02268E68 002088e5
	ldrsb    r1, [r7, #0x80]          ; 02268E6C d018d7e1
	ldrsb    r0, [r7, #0x81]          ; 02268E70 d108d7e1
	cmp      r1, r0                   ; 02268E74 000051e1
	orrlt    r0, r2, #8               ; 02268E78 080082b3
	orrge    r0, r2, #0x10            ; 02268E7C 100082a3
	str      r0, [r8]                 ; 02268E80 000088e5
	mov      r0, #0x64                ; 02268E84 6400a0e3
	str      r0, [r7, #0x70]          ; 02268E88 700087e5
	mov      r0, #7                   ; 02268E8C 0700a0e3
.loc_02268E90:
	str      r0, [r8, #0x20]          ; 02268E90 200088e5
	b        .loc_02269124            ; 02268E94 a20000ea
.loc_02268E98:
	cmp      r0, #2                   ; 02268E98 020050e3
	moveq    r0, #5                   ; 02268E9C 0500a003
	streq    r0, [r8, #0x20]          ; 02268EA0 20008805
	beq      .loc_02269124            ; 02268EA4 9e00000a
	cmp      r0, #3                   ; 02268EA8 030050e3
	bne      .loc_02268EC8            ; 02268EAC 0500001a
	mov      r1, #4                   ; 02268EB0 0410a0e3
.loc_02268EB4:
	mov      r0, #1                   ; 02268EB4 0100a0e3
	str      r1, [r8, #0x24]          ; 02268EB8 241088e5
	str      r0, [r8, #0x44]          ; 02268EBC 440088e5
.loc_02268EC0:
	str      r4, [r8, #0x20]          ; 02268EC0 204088e5
	b        .loc_02269124            ; 02268EC4 960000ea
.loc_02268EC8:
	cmp      r0, #4                   ; 02268EC8 040050e3
	bne      .loc_02269124            ; 02268ECC 9400001a
	add      r0, r8, #0x24            ; 02268ED0 240088e2
	add      r1, r8, #0x44            ; 02268ED4 441088e2
	bl       Sub_02060FC4             ; 02268ED8 39e0f7eb
	b        .loc_02268EC0            ; 02268EDC f7ffffea
.loc_02268EE0:
	bl       Sub_02063DAC             ; 02268EE0 b1ebf7eb
	ldr      r0, [r7, #0x70]          ; 02268EE4 700097e5
	sub      r0, r0, #1               ; 02268EE8 010040e2
	str      r0, [r7, #0x70]          ; 02268EEC 700087e5
	cmp      r0, #0                   ; 02268EF0 000050e3
	bgt      .loc_02269124            ; 02268EF4 8a0000ca
	mvn      r5, #0                   ; 02268EF8 0050e0e3
	mov      r0, r8                   ; 02268EFC 0800a0e1
	mov      r1, r5                   ; 02268F00 0510a0e1
	add      r2, r7, #0x5e0           ; 02268F04 5e2e87e2
	mov      r3, #0x58                ; 02268F08 5830a0e3
	bl       Sub_02269668             ; 02268F0C d50100eb
	cmp      r0, r5                   ; 02268F10 050050e1
	movne    r0, #8                   ; 02268F14 0800a013
	strne    r0, [r8, #0x20]          ; 02268F18 20008815
	b        .loc_02269124            ; 02268F1C 800000ea
.loc_02268F20:
	bl       Sub_02063DAC             ; 02268F20 a1ebf7eb
	ldrb     r0, [r7, #0x81]          ; 02268F24 8100d7e5
	bl       Sub_0206474C             ; 02268F28 07eef7eb
	cmp      r0, #0                   ; 02268F2C 000050e3
	beq      .loc_02268F44            ; 02268F30 0300000a
	ldrb     r0, [r7, #0x81]          ; 02268F34 8100d7e5
	bl       Thunk_0206FC10           ; 02268F38 341bf8eb
	cmp      r0, #0                   ; 02268F3C 000050e3
	bne      .loc_02268F54            ; 02268F40 0300001a
.loc_02268F44:
	add      r0, r8, #0x24            ; 02268F44 240088e2
	add      r1, r8, #0x44            ; 02268F48 441088e2
	bl       Sub_02268854             ; 02268F4C 40feffeb
	b        .loc_02268EC0            ; 02268F50 daffffea
.loc_02268F54:
	ldr      r0, [r7, #0x68]          ; 02268F54 680097e5
	tst      r0, #0x100               ; 02268F58 010c10e3
	bne      .loc_02269124            ; 02268F5C 7000001a
	tst      r0, #0x10                ; 02268F60 100010e3
	beq      .loc_02268F88            ; 02268F64 0700000a
	bl       Thunk_0207AD98           ; 02268F68 8a47f8eb
	str      r0, [r7, #0x5d4]         ; 02268F6C d40587e5
	str      r5, [r7, #0x5d8]         ; 02268F70 d85587e5
	str      r5, [r7, #0x5dc]         ; 02268F74 dc5587e5
	sub      r1, r5, #1               ; 02268F78 011045e2
	mov      r0, #9                   ; 02268F7C 0900a0e3
	str      r1, [r8, #0x2c]          ; 02268F80 2c1088e5
	b        .loc_02268E90            ; 02268F84 c1ffffea
.loc_02268F88:
	; string "op wait"
	ldr      r2, [pc, #0x1e0]         ; 02268F88 e0219fe5
	mov      r0, r5                   ; 02268F8C 0500a0e1
	mov      r1, #0xb                 ; 02268F90 0b10a0e3
	bl       Thunk_0207B40C           ; 02268F94 1c49f8eb
	b        .loc_02269124            ; 02268F98 610000ea
.loc_02268F9C:
	bl       Sub_02063DAC             ; 02268F9C 82ebf7eb
	bl       Thunk_0207AD98           ; 02268FA0 7c47f8eb
	ldr      r1, [r7, #0x5d4]         ; 02268FA4 d41597e5
	ldr      r2, [r7, #0x5d8]         ; 02268FA8 d82597e5
	sub      r0, r0, r1               ; 02268FAC 010040e0
	add      r0, r2, r0               ; 02268FB0 000082e0
	str      r0, [r7, #0x5d8]         ; 02268FB4 d80587e5
	bl       Thunk_0207AD98           ; 02268FB8 7647f8eb
	str      r0, [r7, #0x5d4]         ; 02268FBC d40587e5
	ldr      r0, [r7, #0x5d8]         ; 02268FC0 d80597e5
	cmp      r0, #0x384               ; 02268FC4 e10f50e3
	blt      .loc_02268FDC            ; 02268FC8 030000ba
	mov      r0, r7                   ; 02268FCC 0700a0e1
	bl       Sub_02269A98             ; 02268FD0 b00200eb
	cmp      r0, #0                   ; 02268FD4 000050e3
	strne    r5, [r7, #0x5d8]         ; 02268FD8 d8558715
.loc_02268FDC:
	ldr      r0, [r8, #0x24]          ; 02268FDC 240098e5
	cmp      r0, #0                   ; 02268FE0 000050e3
	bne      .loc_02269124            ; 02268FE4 4e00001a
	ldrb     r0, [r7, #0x81]          ; 02268FE8 8100d7e5
	bl       Sub_0206474C             ; 02268FEC d6edf7eb
	cmp      r0, #0                   ; 02268FF0 000050e3
	beq      .loc_02269008            ; 02268FF4 0300000a
	ldrb     r0, [r7, #0x81]          ; 02268FF8 8100d7e5
	bl       Thunk_0206FC10           ; 02268FFC 031bf8eb
	cmp      r0, #0                   ; 02269000 000050e3
	bne      .loc_02269018            ; 02269004 0300001a
.loc_02269008:
	ldr      r0, [r8]                 ; 02269008 000098e5
	tst      r0, #0x100               ; 0226900C 010c10e3
	bne      .loc_02269124            ; 02269010 4300001a
	b        .loc_02268F44            ; 02269014 caffffea
.loc_02269018:
	bl       Sub_02269E94             ; 02269018 9d0300eb
	cmp      r0, #0                   ; 0226901C 000050e3
	movne    r0, #1                   ; 02269020 0100a013
	strne    r0, [r8, #0x24]          ; 02269024 24008815
	strne    r0, [r8, #0x44]          ; 02269028 44008815
	strne    r4, [r8, #0x20]          ; 0226902C 20408815
	bne      .loc_02269124            ; 02269030 3b00001a
	bl       Sub_02269FDC             ; 02269034 e80300eb
	cmp      r0, #0                   ; 02269038 000050e3
	beq      .loc_02269124            ; 0226903C 3800000a
	mov      r1, #2                   ; 02269040 0210a0e3
	b        .loc_02268EB4            ; 02269044 9affffea
.loc_02269048:
	bl       Sub_02063DAC             ; 02269048 57ebf7eb
	ldr      r0, [r7, #0x68]          ; 0226904C 680097e5
	tst      r0, #8                   ; 02269050 080010e3
	moveq    r0, #0xb                 ; 02269054 0b00a003
	streq    r0, [r8, #0x20]          ; 02269058 20008805
	beq      .loc_02269124            ; 0226905C 3000000a
	bl       Sub_02064480             ; 02269060 06edf7eb
	ldr      r0, [r8]                 ; 02269064 000098e5
	bic      r0, r0, #0x60            ; 02269068 6000c0e3
	bic      r0, r0, #0x18            ; 0226906C 1800c0e3
	str      r0, [r8]                 ; 02269070 000088e5
	ldr      r0, [r7, #0x68]          ; 02269074 680097e5
	bic      r0, r0, #8               ; 02269078 0800c0e3
	b        .loc_022690A0            ; 0226907C 070000ea
.loc_02269080:
	ldr      r0, [r7, #0x68]          ; 02269080 680097e5
	tst      r0, #2                   ; 02269084 020010e3
	moveq    r0, #0xc                 ; 02269088 0c00a003
	streq    r0, [r8, #0x20]          ; 0226908C 20008805
	beq      .loc_02269124            ; 02269090 2300000a
	bl       Sub_02063C74             ; 02269094 f6eaf7eb
	ldr      r0, [r7, #0x68]          ; 02269098 680097e5
	bic      r0, r0, #2               ; 0226909C 0200c0e3
.loc_022690A0:
	str      r0, [r7, #0x68]          ; 022690A0 680087e5
	b        .loc_02269124            ; 022690A4 1e0000ea
.loc_022690A8:
	ldr      r0, [r7, #0x68]          ; 022690A8 680097e5
	tst      r0, #1                   ; 022690AC 010010e3
	beq      .loc_02269124            ; 022690B0 1b00000a
	bl       Sub_020586B8             ; 022690B4 7fbdf7eb
	cmp      r0, #0                   ; 022690B8 000050e3
	beq      .loc_02269124            ; 022690BC 1800000a
	ldr      r1, [r7, #0x68]          ; 022690C0 681097e5
	mov      r0, #0xd                 ; 022690C4 0d00a0e3
	bic      r1, r1, #1               ; 022690C8 0110c1e3
	str      r1, [r7, #0x68]          ; 022690CC 681087e5
	b        .loc_02268E90            ; 022690D0 6effffea
.loc_022690D4:
	bl       Sub_0205862C             ; 022690D4 54bdf7eb
	bl       Sub_020610A0             ; 022690D8 f0dff7eb
	ldr      r0, [r8, #0x30]          ; 022690DC 300098e5
	bl       Sub_02266810             ; 022690E0 caf5ffeb
	bl       Sub_02268BBC             ; 022690E4 b4feffeb
	bl       Sub_02269B38             ; 022690E8 920200eb
	str      r5, [r8, #0x20]          ; 022690EC 205088e5
	b        .loc_02269124            ; 022690F0 0b0000ea
.loc_022690F4:
	ldr      r0, [r8, #0x44]          ; 022690F4 440098e5
	cmp      r0, #7                   ; 022690F8 070050e3
	beq      .loc_02269124            ; 022690FC 0800000a
	add      r1, sp, #0xc             ; 02269100 0c108de2
	mov      r0, r5                   ; 02269104 0500a0e1
	bl       Sub_02060FC4             ; 02269108 addff7eb
	ldr      r0, [sp, #0xc]           ; 0226910C 0c009de5
	cmp      r0, #7                   ; 02269110 070050e3
	bne      .loc_02269124            ; 02269114 0200001a
	add      r0, r8, #0x24            ; 02269118 240088e2
	add      r1, r8, #0x44            ; 0226911C 441088e2
	bl       Sub_02060FC4             ; 02269120 a7dff7eb
.loc_02269124:
	ldr      r0, [r8, #0x24]          ; 02269124 240098e5
	cmp      r0, #0                   ; 02269128 000050e3
	addne    sp, sp, #0x10            ; 0226912C 10d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02269130 f087bd18
	add      r0, r8, #0x24            ; 02269134 240088e2
	add      r1, r8, #0x44            ; 02269138 441088e2
	bl       Sub_02060FC4             ; 0226913C a0dff7eb
	cmp      r0, #0                   ; 02269140 000050e3
	strne    r4, [r8, #0x20]          ; 02269144 20408815
	add      sp, sp, #0x10            ; 02269148 10d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0226914C f087bde8
	.word    0x022782C8          ; 02269150
	.word    0x00002FC4          ; 02269154
	; ptr to string "mB26Li"
	.word    0x02275848          ; 02269158
	; func pointer -> Sub_022688F0
	.word    0x022688F0          ; 0226915C
	; func pointer -> Thunk_02268B7C
	.word    0x02268B7C          ; 02269160
	; func pointer -> Sub_02268A88
	.word    0x02268A88          ; 02269164
	; func pointer -> Sub_02268AB8
	.word    0x02268AB8          ; 02269168
	; func pointer -> Thunk_02268B8C
	.word    0x02268B8C          ; 0226916C
	; ptr to string "op wait"
	.word    0x02275850          ; 02269170


Sub_02269174::
; General logic (not yet identified)
; arm at 0x02269174, 0x34 bytes
; calls: Sub_0226989C, Sub_0226993C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02269174 38402de9
	ldr      r1, [pc, #0x24]          ; 02269178 24109fe5
	movs     r5, r0                   ; 0226917C 0050b0e1
	ldr      r4, [r1]                 ; 02269180 004091e5
	cmpne    r4, #0                   ; 02269184 00005413
	popeq    {r3, r4, r5, pc}         ; 02269188 3880bd08
	mov      r1, r4                   ; 0226918C 0410a0e1
	bl       Sub_0226989C             ; 02269190 c10100eb
	mov      r0, r5                   ; 02269194 0500a0e1
	mov      r1, r4                   ; 02269198 0410a0e1
	bl       Sub_0226993C             ; 0226919C e60100eb
	pop      {r3, r4, r5, pc}         ; 022691A0 3880bde8
	.word    0x022782C8          ; 022691A4

