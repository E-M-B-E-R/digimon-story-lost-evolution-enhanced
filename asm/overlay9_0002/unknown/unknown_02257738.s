; unknown/unknown_02257738.s  0x02257738-0x0225EE40  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


BattleActionBuild::
; Uses multiply instructions
; Contains a loop
; arm at 0x02257738, 0x10BC bytes
; calls: BattleFindUnitIndex, UnitsUpdateBonuses, BattleStepAdd, Sub_0223ED44, SkillGetMpCost, SkillGetEffectType, SkillGetEffectSubtype, SkillGetEffectValue ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02257738 f84f2de9
	sub      sp, sp, #0x20            ; 0225773C 20d04de2
	mov      r7, #0                   ; 02257740 0070a0e3
	ldr      r5, [pc, #0xea0]         ; 02257744 a05e9fe5
	ldr      r4, [pc, #0xea0]         ; 02257748 a04e9fe5
	mov      sb, r0                   ; 0225774C 0090a0e1
	mov      sl, #1                   ; 02257750 01a0a0e3
	mov      r8, r7                   ; 02257754 0780a0e1
.loc_02257758:
	mov      r1, r7                   ; 02257758 0710a0e1
	and      r0, r8, #0xff            ; 0225775C ff0008e2
	bl       BattleFindUnitIndex      ; 02257760 bde3ffeb
	lsl      r1, r8, #1               ; 02257764 8810a0e1
	strh     r0, [r5, r1]             ; 02257768 b10085e1
	mov      r1, sl                   ; 0225776C 0a10a0e1
	and      r0, r8, #0xff            ; 02257770 ff0008e2
	bl       BattleFindUnitIndex      ; 02257774 b8e3ffeb
	add      r1, r8, #1               ; 02257778 011088e2
	lsl      r2, r8, #1               ; 0225777C 8820a0e1
	lsl      r1, r1, #0x10            ; 02257780 0118a0e1
	asr      r8, r1, #0x10            ; 02257784 4188a0e1
	strh     r0, [r4, r2]             ; 02257788 b20084e1
	cmp      r8, #5                   ; 0225778C 050058e3
	blt      .loc_02257758            ; 02257790 f0ffffba
	ldr      r0, [pc, #0xe58]         ; 02257794 580e9fe5
	ldr      r8, [pc, #0xe58]         ; 02257798 588e9fe5
	ldr      r3, [r0]                 ; 0225779C 003090e5
	mov      r7, #0x114               ; 022577A0 457fa0e3
	cmp      r3, #0                   ; 022577A4 000053e3
	mov      r5, #0                   ; 022577A8 0050a0e3
	beq      .loc_022577EC            ; 022577AC 0e00000a
	ldrb     r0, [sb, #7]             ; 022577B0 0700d9e5
	cmp      r0, #0                   ; 022577B4 000050e3
	bne      .loc_022577EC            ; 022577B8 0b00001a
	ldrsb    r2, [sb, #9]             ; 022577BC d920d9e1
	cmp      r2, #0                   ; 022577C0 000052e3
	blt      .loc_022577EC            ; 022577C4 080000ba
	ldrsh    r0, [sb, #4]             ; 022577C8 f400d9e1
	ldr      r1, [pc, #0xe28]         ; 022577CC 281e9fe5
	lsl      r2, r2, #1               ; 022577D0 8220a0e1
	smulbb   sl, r0, r7               ; 022577D4 80076ae1
	ldrsb    sl, [r1, sl]             ; 022577D8 daa091e1
	mvn      r1, #0                   ; 022577DC 0010e0e3
	lsl      sl, sl, #1               ; 022577E0 8aa0a0e1
	strh     r1, [r4, sl]             ; 022577E4 ba1084e1
	strh     r0, [r4, r2]             ; 022577E8 b20084e1
.loc_022577EC:
	cmp      r3, #0                   ; 022577EC 000053e3
	beq      .loc_02257818            ; 022577F0 0800000a
	ldrsb    r3, [sb, #9]             ; 022577F4 d930d9e1
	cmp      r3, #0                   ; 022577F8 000053e3
	blt      .loc_02257818            ; 022577FC 050000ba
	ldrsh    r0, [sb, #4]             ; 02257800 f400d9e1
	ldr      r2, [pc, #0xdf0]         ; 02257804 f02d9fe5
	smulbb   r1, r0, r7               ; 02257808 800761e1
	ldrsb    r0, [r2, r1]             ; 0225780C d10092e1
	str      r0, [sp, #0x10]          ; 02257810 10008de5
	strb     r3, [r2, r1]             ; 02257814 0130c2e7
.loc_02257818:
	mov      r4, #0                   ; 02257818 0040a0e3
.loc_0225781C:
	smlabb   r0, r4, r7, r8           ; 0225781C 848700e1
	ldrsh    r0, [r0, #0x28]          ; 02257820 f802d0e1
	cmp      r0, #0                   ; 02257824 000050e3
	blt      .loc_02257834            ; 02257828 010000ba
	mov      r0, r4                   ; 0225782C 0400a0e1
	bl       UnitsUpdateBonuses       ; 02257830 79e9ffeb
.loc_02257834:
	add      r0, r4, #1               ; 02257834 010084e2
	lsl      r0, r0, #0x10            ; 02257838 0008a0e1
	asr      r4, r0, #0x10            ; 0225783C 4048a0e1
	cmp      r4, #0xb                 ; 02257840 0b0054e3
	blt      .loc_0225781C            ; 02257844 f4ffffba
	ldr      r4, [pc, #0xdb0]         ; 02257848 b04d9fe5
	mov      r1, r5                   ; 0225784C 0510a0e1
	ldr      r0, [r4, #8]             ; 02257850 080094e5
	mov      r2, #0x400               ; 02257854 012ba0e3
	str      r0, [r4, #0xc]           ; 02257858 0c0084e5
	bl       MiCpuFill8               ; 0225785C c9c1f6eb
	ldr      r0, [pc, #0xd8c]         ; 02257860 8c0d9fe5
	strh     r5, [r4, #4]             ; 02257864 b450c4e1
	ldr      r0, [r0]                 ; 02257868 000090e5
	cmp      r0, #0                   ; 0225786C 000050e3
	beq      .loc_022578F4            ; 02257870 1f00000a
	ldrb     r0, [sb, #7]             ; 02257874 0700d9e5
	mov      r4, #0x2d                ; 02257878 2d40a0e3
	mov      r7, #0xf                 ; 0225787C 0f70a0e3
	cmp      r0, #0                   ; 02257880 000050e3
	mov      r8, #0x1f                ; 02257884 1f80a0e3
	bne      .loc_022578F4            ; 02257888 1900001a
	ldrsb    r0, [sb, #9]             ; 0225788C d900d9e1
	cmp      r0, #0                   ; 02257890 000050e3
	blt      .loc_022578F4            ; 02257894 160000ba
	mov      r0, r8                   ; 02257898 0800a0e1
	mov      r1, r5                   ; 0225789C 0510a0e1
	mov      r2, r7                   ; 022578A0 0720a0e1
	bl       BattleStepAdd            ; 022578A4 53ffffeb
	mov      r0, #1                   ; 022578A8 0100a0e3
	mov      r1, r5                   ; 022578AC 0510a0e1
	mov      r3, r0                   ; 022578B0 0030a0e1
	stm      sp, {r4, r5}             ; 022578B4 30008de8
	mov      r2, #0xd                 ; 022578B8 0d20a0e3
	bl       BattleStepAdd            ; 022578BC 4dffffeb
	mov      r2, r4                   ; 022578C0 0420a0e1
	mov      r0, r8                   ; 022578C4 0800a0e1
	mov      r1, r5                   ; 022578C8 0510a0e1
	bl       BattleStepAdd            ; 022578CC 49ffffeb
	ldrsh    r2, [sb, #4]             ; 022578D0 f420d9e1
	ldrsb    r3, [sb, #9]             ; 022578D4 d930d9e1
	mov      r0, r7                   ; 022578D8 0700a0e1
	mov      r1, r5                   ; 022578DC 0510a0e1
	bl       BattleStepAdd            ; 022578E0 44ffffeb
	mov      r0, r8                   ; 022578E4 0800a0e1
	mov      r2, r7                   ; 022578E8 0720a0e1
	mov      r1, r5                   ; 022578EC 0510a0e1
	bl       BattleStepAdd            ; 022578F0 40ffffeb
.loc_022578F4:
	ldrh     r0, [sb]                 ; 022578F4 b000d9e1
	mov      r7, #0x114               ; 022578F8 457fa0e3
	mov      r4, #0x1f                ; 022578FC 1f40a0e3
	tst      r0, #1                   ; 02257900 010010e3
	mov      fp, #1                   ; 02257904 01b0a0e3
	beq      .loc_02257EAC            ; 02257908 6701000a
	ldrb     r0, [sb, #7]             ; 0225790C 0700d9e5
	mov      r6, #0x2d                ; 02257910 2d60a0e3
	mov      r7, #0xf                 ; 02257914 0f70a0e3
	cmp      r0, #0                   ; 02257918 000050e3
	mov      r8, #0x114               ; 0225791C 458fa0e3
	ldrsh    r0, [sb, #2]             ; 02257920 f200d9e1
	beq      .loc_02257BAC            ; 02257924 a000000a
	bl       Sub_0223ED44             ; 02257928 059dffeb
	cmp      r0, #0                   ; 0225792C 000050e3
	bne      .loc_02257A80            ; 02257930 5200001a
	mov      sl, #0                   ; 02257934 00a0a0e3
	mov      r0, r4                   ; 02257938 0400a0e1
	mov      r1, sl                   ; 0225793C 0a10a0e1
	mov      r2, r7                   ; 02257940 0720a0e1
	bl       BattleStepAdd            ; 02257944 2bffffeb
	str      sl, [sp]                 ; 02257948 00a08de5
	ldrsh    r2, [sb, #2]             ; 0225794C f220d9e1
	ldrb     r3, [sb, #6]             ; 02257950 0630d9e5
	mov      r1, sl                   ; 02257954 0a10a0e1
	mov      r0, #3                   ; 02257958 0300a0e3
	bl       BattleStepAdd            ; 0225795C 25ffffeb
	mov      r0, r4                   ; 02257960 0400a0e1
	mov      r1, sl                   ; 02257964 0a10a0e1
	mov      r2, #5                   ; 02257968 0520a0e3
	bl       BattleStepAdd            ; 0225796C 21ffffeb
	stm      sp, {r6, fp}             ; 02257970 40088de8
	ldrsh    r2, [sb, #2]             ; 02257974 f220d9e1
	mov      r0, fp                   ; 02257978 0b00a0e1
	mov      r1, sl                   ; 0225797C 0a10a0e1
	mov      r3, fp                   ; 02257980 0b30a0e1
	bl       BattleStepAdd            ; 02257984 1bffffeb
	mov      r0, r4                   ; 02257988 0400a0e1
	mov      r2, r7                   ; 0225798C 0720a0e1
	mov      r1, sl                   ; 02257990 0a10a0e1
	bl       BattleStepAdd            ; 02257994 17ffffeb
	ldrsh    r0, [sb, #4]             ; 02257998 f400d9e1
	ldrsh    r1, [sb, #2]             ; 0225799C f210d9e1
	bl       SkillGetMpCost           ; 022579A0 bd9cffeb
	rsb      r0, r0, #0               ; 022579A4 000060e2
	lsl      r0, r0, #0x10            ; 022579A8 0008a0e1
	asr      r3, r0, #0x10            ; 022579AC 4038a0e1
	ldrsh    r2, [sb, #4]             ; 022579B0 f420d9e1
	mov      r0, #0x1b                ; 022579B4 1b00a0e3
	mov      r1, sl                   ; 022579B8 0a10a0e1
	bl       BattleStepAdd            ; 022579BC 0dffffeb
	mov      r0, #0x1d                ; 022579C0 1d00a0e3
	mov      r1, sl                   ; 022579C4 0a10a0e1
	bl       BattleStepAdd            ; 022579C8 0affffeb
	str      sl, [sp]                 ; 022579CC 00a08de5
	ldrsh    r2, [sb, #2]             ; 022579D0 f220d9e1
	ldrb     r3, [sb, #6]             ; 022579D4 0630d9e5
	mov      r0, sl                   ; 022579D8 0a00a0e1
	mov      r1, sl                   ; 022579DC 0a10a0e1
	bl       BattleStepAdd            ; 022579E0 04ffffeb
	mov      r2, fp                   ; 022579E4 0b20a0e1
	mov      r0, #4                   ; 022579E8 0400a0e3
	mov      r1, sl                   ; 022579EC 0a10a0e1
	bl       BattleStepAdd            ; 022579F0 00ffffeb
	mov      r6, fp                   ; 022579F4 0b60a0e1
	mov      r5, #0xc                 ; 022579F8 0c50a0e3
	mov      r4, sl                   ; 022579FC 0a40a0e1
	mov      fp, #0x18                ; 02257A00 18b0a0e3
.loc_02257A04:
	ldrsh    r0, [sb, #2]             ; 02257A04 f200d9e1
	mov      r1, sl                   ; 02257A08 0a10a0e1
	bl       SkillGetEffectType       ; 02257A0C 819cffeb
	mov      r8, r0                   ; 02257A10 0080a0e1
	ldrsh    r0, [sb, #2]             ; 02257A14 f200d9e1
	mov      r1, sl                   ; 02257A18 0a10a0e1
	bl       SkillGetEffectSubtype    ; 02257A1C 889cffeb
	mov      r7, r0                   ; 02257A20 0070a0e1
	ldrsh    r0, [sb, #2]             ; 02257A24 f200d9e1
	mov      r1, sl                   ; 02257A28 0a10a0e1
	bl       SkillGetEffectValue      ; 02257A2C 8f9cffeb
	mov      r1, r8                   ; 02257A30 0810a0e1
	mov      r2, r7                   ; 02257A34 0720a0e1
	str      r6, [sp]                 ; 02257A38 00608de5
	mov      r3, r0                   ; 02257A3C 0030a0e1
	mov      r0, sb                   ; 02257A40 0900a0e1
	bl       BattleActionEffect       ; 02257A44 530400eb
	mov      r0, r5                   ; 02257A48 0500a0e1
	mov      r1, r4                   ; 02257A4C 0410a0e1
	bl       BattleStepAdd            ; 02257A50 e8feffeb
	mov      r0, fp                   ; 02257A54 0b00a0e1
	mov      r1, r4                   ; 02257A58 0410a0e1
	bl       BattleStepAdd            ; 02257A5C e5feffeb
	add      r0, sl, #1               ; 02257A60 01008ae2
	lsl      r0, r0, #0x10            ; 02257A64 0008a0e1
	asr      sl, r0, #0x10            ; 02257A68 40a8a0e1
	cmp      sl, #2                   ; 02257A6C 02005ae3
	blt      .loc_02257A04            ; 02257A70 e3ffffba
	mov      r1, r4                   ; 02257A74 0410a0e1
	mov      r2, r4                   ; 02257A78 0420a0e1
	b        .loc_02257E98            ; 02257A7C 050100ea
.loc_02257A80:
	mov      r5, #0                   ; 02257A80 0050a0e3
	mov      r1, r5                   ; 02257A84 0510a0e1
	mov      r0, #0x23                ; 02257A88 2300a0e3
	bl       BattleStepAdd            ; 02257A8C d9feffeb
	mov      r0, r4                   ; 02257A90 0400a0e1
	mov      r1, r5                   ; 02257A94 0510a0e1
	mov      r2, r7                   ; 02257A98 0720a0e1
	bl       BattleStepAdd            ; 02257A9C d5feffeb
	stm      sp, {r6, fp}             ; 02257AA0 40088de8
	ldrsh    r2, [sb, #2]             ; 02257AA4 f220d9e1
	mov      r0, fp                   ; 02257AA8 0b00a0e1
	mov      r1, r5                   ; 02257AAC 0510a0e1
	mov      r3, fp                   ; 02257AB0 0b30a0e1
	bl       BattleStepAdd            ; 02257AB4 cffeffeb
	mov      r0, r4                   ; 02257AB8 0400a0e1
	mov      r2, r7                   ; 02257ABC 0720a0e1
	mov      r1, r5                   ; 02257AC0 0510a0e1
	bl       BattleStepAdd            ; 02257AC4 cbfeffeb
	mov      r0, #0x20                ; 02257AC8 2000a0e3
	mov      r1, r5                   ; 02257ACC 0510a0e1
	bl       BattleStepAdd            ; 02257AD0 c8feffeb
	ldrsh    r0, [sb, #4]             ; 02257AD4 f400d9e1
	ldrsh    r1, [sb, #2]             ; 02257AD8 f210d9e1
	bl       SkillGetMpCost           ; 02257ADC 6e9cffeb
	rsb      r0, r0, #0               ; 02257AE0 000060e2
	lsl      r0, r0, #0x10            ; 02257AE4 0008a0e1
	asr      r3, r0, #0x10            ; 02257AE8 4038a0e1
	ldrsh    r2, [sb, #4]             ; 02257AEC f420d9e1
	mov      r0, #0x1b                ; 02257AF0 1b00a0e3
	mov      r1, r5                   ; 02257AF4 0510a0e1
	bl       BattleStepAdd            ; 02257AF8 befeffeb
	mov      r0, #0x1d                ; 02257AFC 1d00a0e3
	mov      r1, r5                   ; 02257B00 0510a0e1
	bl       BattleStepAdd            ; 02257B04 bbfeffeb
	mov      r0, #0x10                ; 02257B08 1000a0e3
	mov      r1, r5                   ; 02257B0C 0510a0e1
	mov      r2, fp                   ; 02257B10 0b20a0e1
	bl       BattleStepAdd            ; 02257B14 b7feffeb
	str      fp, [sp]                 ; 02257B18 00b08de5
	ldrsh    r2, [sb, #2]             ; 02257B1C f220d9e1
	ldrb     r3, [sb, #6]             ; 02257B20 0630d9e5
	mov      r0, r5                   ; 02257B24 0500a0e1
	mov      r1, r5                   ; 02257B28 0510a0e1
	bl       BattleStepAdd            ; 02257B2C b1feffeb
	mov      r4, r5                   ; 02257B30 0540a0e1
	mov      r6, fp                   ; 02257B34 0b60a0e1
.loc_02257B38:
	ldrsh    r0, [sb, #2]             ; 02257B38 f200d9e1
	mov      r1, r5                   ; 02257B3C 0510a0e1
	bl       SkillGetEffectType       ; 02257B40 349cffeb
	mov      r8, r0                   ; 02257B44 0080a0e1
	ldrsh    r0, [sb, #2]             ; 02257B48 f200d9e1
	mov      r1, r5                   ; 02257B4C 0510a0e1
	bl       SkillGetEffectSubtype    ; 02257B50 3b9cffeb
	mov      r7, r0                   ; 02257B54 0070a0e1
	ldrsh    r0, [sb, #2]             ; 02257B58 f200d9e1
	mov      r1, r5                   ; 02257B5C 0510a0e1
	bl       SkillGetEffectValue      ; 02257B60 429cffeb
	mov      r3, r0                   ; 02257B64 0030a0e1
	mov      r1, r8                   ; 02257B68 0810a0e1
	mov      r2, r7                   ; 02257B6C 0720a0e1
	mov      r0, sb                   ; 02257B70 0900a0e1
	str      r6, [sp]                 ; 02257B74 00608de5
	bl       BattleActionEffect       ; 02257B78 060400eb
	add      r0, r5, #1               ; 02257B7C 010085e2
	lsl      r0, r0, #0x10            ; 02257B80 0008a0e1
	asr      r5, r0, #0x10            ; 02257B84 4058a0e1
	cmp      r5, #2                   ; 02257B88 020055e3
	blt      .loc_02257B38            ; 02257B8C e9ffffba
	mov      r1, r4                   ; 02257B90 0410a0e1
	mov      r2, r4                   ; 02257B94 0420a0e1
	mov      r0, #0x10                ; 02257B98 1000a0e3
	bl       BattleStepAdd            ; 02257B9C 95feffeb
	mov      r1, r4                   ; 02257BA0 0410a0e1
	mov      r0, #0x24                ; 02257BA4 2400a0e3
.loc_02257BA8:
	b        .loc_02257E9C            ; 02257BA8 bb0000ea
.loc_02257BAC:
	bl       Sub_0223ED44             ; 02257BAC 649cffeb
	cmp      r0, #0                   ; 02257BB0 000050e3
	mov      r0, r4                   ; 02257BB4 0400a0e1
	mov      r2, #0x1e                ; 02257BB8 1e20a0e3
	mov      r1, r5                   ; 02257BBC 0510a0e1
	bne      .loc_02257D30            ; 02257BC0 5a00001a
	bl       BattleStepAdd            ; 02257BC4 8bfeffeb
	mov      r1, r5                   ; 02257BC8 0510a0e1
	mov      r0, #0x20                ; 02257BCC 2000a0e3
	bl       BattleStepAdd            ; 02257BD0 88feffeb
	ldrsh    r2, [sb, #4]             ; 02257BD4 f420d9e1
	mov      r0, #0x21                ; 02257BD8 2100a0e3
	mov      r1, r5                   ; 02257BDC 0510a0e1
	bl       BattleStepAdd            ; 02257BE0 84feffeb
	mov      r0, r4                   ; 02257BE4 0400a0e1
	mov      r1, r5                   ; 02257BE8 0510a0e1
	mov      r2, r7                   ; 02257BEC 0720a0e1
	bl       BattleStepAdd            ; 02257BF0 80feffeb
	mov      r0, fp                   ; 02257BF4 0b00a0e1
	str      r6, [sp]                 ; 02257BF8 00608de5
	str      r0, [sp, #4]             ; 02257BFC 04008de5
	ldrsh    r2, [sb, #2]             ; 02257C00 f220d9e1
	mov      r1, r5                   ; 02257C04 0510a0e1
	mov      r3, r0                   ; 02257C08 0030a0e1
	bl       BattleStepAdd            ; 02257C0C 79feffeb
	mov      r0, r4                   ; 02257C10 0400a0e1
	mov      r2, r7                   ; 02257C14 0720a0e1
	mov      r1, r5                   ; 02257C18 0510a0e1
	bl       BattleStepAdd            ; 02257C1C 75feffeb
	ldrsh    r0, [sb, #4]             ; 02257C20 f400d9e1
	ldr      r1, [pc, #0x9d8]         ; 02257C24 d8199fe5
	smulbb   r2, r0, r8               ; 02257C28 800862e1
	ldrb     r1, [r1, r2]             ; 02257C2C 0210d1e7
	tst      r1, #1                   ; 02257C30 010011e3
	bne      .loc_02257C5C            ; 02257C34 0800001a
	ldrsh    r1, [sb, #2]             ; 02257C38 f210d9e1
	bl       SkillGetMpCost           ; 02257C3C 169cffeb
	rsb      r0, r0, #0               ; 02257C40 000060e2
	lsl      r0, r0, #0x10            ; 02257C44 0008a0e1
	asr      r3, r0, #0x10            ; 02257C48 4038a0e1
	ldrsh    r2, [sb, #4]             ; 02257C4C f420d9e1
	mov      r1, r5                   ; 02257C50 0510a0e1
	mov      r0, #0x1b                ; 02257C54 1b00a0e3
	bl       BattleStepAdd            ; 02257C58 66feffeb
.loc_02257C5C:
	mov      r4, #0                   ; 02257C5C 0040a0e3
	mov      r1, r4                   ; 02257C60 0410a0e1
	mov      r0, #0x1d                ; 02257C64 1d00a0e3
	bl       BattleStepAdd            ; 02257C68 62feffeb
	mov      r6, #1                   ; 02257C6C 0160a0e3
	mov      r1, r4                   ; 02257C70 0410a0e1
	mov      r2, r6                   ; 02257C74 0620a0e1
	mov      r0, #0x10                ; 02257C78 1000a0e3
	bl       BattleStepAdd            ; 02257C7C 5dfeffeb
	ldrsh    r2, [sb, #4]             ; 02257C80 f420d9e1
	mov      r0, #0x22                ; 02257C84 2200a0e3
	mov      r1, r4                   ; 02257C88 0410a0e1
	bl       BattleStepAdd            ; 02257C8C 59feffeb
	str      r6, [sp]                 ; 02257C90 00608de5
	ldrsh    r2, [sb, #2]             ; 02257C94 f220d9e1
	ldrb     r3, [sb, #6]             ; 02257C98 0630d9e5
	mov      r0, r4                   ; 02257C9C 0400a0e1
	mov      r1, r4                   ; 02257CA0 0410a0e1
	bl       BattleStepAdd            ; 02257CA4 53feffeb
	mov      r7, #0x18                ; 02257CA8 1870a0e3
	mov      r6, #0xc                 ; 02257CAC 0c60a0e3
.loc_02257CB0:
	ldrsh    r0, [sb, #2]             ; 02257CB0 f200d9e1
	mov      r1, r4                   ; 02257CB4 0410a0e1
	bl       SkillGetEffectType       ; 02257CB8 d69bffeb
	mov      sl, r0                   ; 02257CBC 00a0a0e1
	ldrsh    r0, [sb, #2]             ; 02257CC0 f200d9e1
	mov      r1, r4                   ; 02257CC4 0410a0e1
	bl       SkillGetEffectSubtype    ; 02257CC8 dd9bffeb
	mov      r8, r0                   ; 02257CCC 0080a0e1
	ldrsh    r0, [sb, #2]             ; 02257CD0 f200d9e1
	mov      r1, r4                   ; 02257CD4 0410a0e1
	bl       SkillGetEffectValue      ; 02257CD8 e49bffeb
	mov      r1, sl                   ; 02257CDC 0a10a0e1
	mov      r2, r8                   ; 02257CE0 0820a0e1
	str      r5, [sp]                 ; 02257CE4 00508de5
	mov      r3, r0                   ; 02257CE8 0030a0e1
	mov      r0, sb                   ; 02257CEC 0900a0e1
	bl       BattleActionEffect       ; 02257CF0 a80300eb
	mov      r0, r7                   ; 02257CF4 0700a0e1
	mov      r1, r5                   ; 02257CF8 0510a0e1
	bl       BattleStepAdd            ; 02257CFC 3dfeffeb
	mov      r0, r6                   ; 02257D00 0600a0e1
	mov      r1, r5                   ; 02257D04 0510a0e1
	bl       BattleStepAdd            ; 02257D08 3afeffeb
	add      r0, r4, #1               ; 02257D0C 010084e2
	lsl      r0, r0, #0x10            ; 02257D10 0008a0e1
	asr      r4, r0, #0x10            ; 02257D14 4048a0e1
	cmp      r4, #2                   ; 02257D18 020054e3
	blt      .loc_02257CB0            ; 02257D1C e3ffffba
	mov      r1, r5                   ; 02257D20 0510a0e1
	mov      r2, r5                   ; 02257D24 0520a0e1
	mov      r0, #0x10                ; 02257D28 1000a0e3
	b        .loc_02257BA8            ; 02257D2C 9dffffea
.loc_02257D30:
	bl       BattleStepAdd            ; 02257D30 30feffeb
	mov      r1, r5                   ; 02257D34 0510a0e1
	mov      r0, #0x20                ; 02257D38 2000a0e3
	bl       BattleStepAdd            ; 02257D3C 2dfeffeb
	ldrsh    r2, [sb, #4]             ; 02257D40 f420d9e1
	mov      r0, #0x21                ; 02257D44 2100a0e3
	mov      r1, r5                   ; 02257D48 0510a0e1
	bl       BattleStepAdd            ; 02257D4C 29feffeb
	mov      r0, r4                   ; 02257D50 0400a0e1
	mov      r1, r5                   ; 02257D54 0510a0e1
	mov      r2, r7                   ; 02257D58 0720a0e1
	bl       BattleStepAdd            ; 02257D5C 25feffeb
	mov      r0, fp                   ; 02257D60 0b00a0e1
	str      r6, [sp]                 ; 02257D64 00608de5
	str      r0, [sp, #4]             ; 02257D68 04008de5
	ldrsh    r2, [sb, #2]             ; 02257D6C f220d9e1
	mov      r1, r5                   ; 02257D70 0510a0e1
	mov      r3, r0                   ; 02257D74 0030a0e1
	bl       BattleStepAdd            ; 02257D78 1efeffeb
	mov      r0, r4                   ; 02257D7C 0400a0e1
	mov      r1, r5                   ; 02257D80 0510a0e1
	mov      r2, r7                   ; 02257D84 0720a0e1
	bl       BattleStepAdd            ; 02257D88 1afeffeb
	ldrsh    r2, [sb, #4]             ; 02257D8C f420d9e1
	mov      r0, #0x22                ; 02257D90 2200a0e3
	mov      r1, r5                   ; 02257D94 0510a0e1
	bl       BattleStepAdd            ; 02257D98 16feffeb
	str      r5, [sp]                 ; 02257D9C 00508de5
	ldrsh    r2, [sb, #2]             ; 02257DA0 f220d9e1
	ldrb     r3, [sb, #6]             ; 02257DA4 0630d9e5
	mov      r0, #3                   ; 02257DA8 0300a0e3
	mov      r1, r5                   ; 02257DAC 0510a0e1
	bl       BattleStepAdd            ; 02257DB0 10feffeb
	mov      r0, r4                   ; 02257DB4 0400a0e1
	mov      r2, r7                   ; 02257DB8 0720a0e1
	mov      r1, r5                   ; 02257DBC 0510a0e1
	bl       BattleStepAdd            ; 02257DC0 0cfeffeb
	ldrsh    r0, [sb, #4]             ; 02257DC4 f400d9e1
	ldr      r1, [pc, #0x834]         ; 02257DC8 34189fe5
	smulbb   r2, r0, r8               ; 02257DCC 800862e1
	ldrb     r1, [r1, r2]             ; 02257DD0 0210d1e7
	tst      r1, #1                   ; 02257DD4 010011e3
	bne      .loc_02257E00            ; 02257DD8 0800001a
	ldrsh    r1, [sb, #2]             ; 02257DDC f210d9e1
	bl       SkillGetMpCost           ; 02257DE0 ad9bffeb
	rsb      r0, r0, #0               ; 02257DE4 000060e2
	lsl      r0, r0, #0x10            ; 02257DE8 0008a0e1
	asr      r3, r0, #0x10            ; 02257DEC 4038a0e1
	ldrsh    r2, [sb, #4]             ; 02257DF0 f420d9e1
	mov      r1, r5                   ; 02257DF4 0510a0e1
	mov      r0, #0x1b                ; 02257DF8 1b00a0e3
	bl       BattleStepAdd            ; 02257DFC fdfdffeb
.loc_02257E00:
	mov      r7, #0                   ; 02257E00 0070a0e3
	mov      r1, r7                   ; 02257E04 0710a0e1
	mov      r0, #0x1d                ; 02257E08 1d00a0e3
	bl       BattleStepAdd            ; 02257E0C f9fdffeb
	str      r7, [sp]                 ; 02257E10 00708de5
	ldrsh    r2, [sb, #2]             ; 02257E14 f220d9e1
	ldrb     r3, [sb, #6]             ; 02257E18 0630d9e5
	mov      r0, r7                   ; 02257E1C 0700a0e1
	mov      r1, r7                   ; 02257E20 0710a0e1
	bl       BattleStepAdd            ; 02257E24 f3fdffeb
	mov      r1, r7                   ; 02257E28 0710a0e1
	mov      r0, #4                   ; 02257E2C 0400a0e3
	mov      r2, #1                   ; 02257E30 0120a0e3
	bl       BattleStepAdd            ; 02257E34 effdffeb
.loc_02257E38:
	ldrsh    r0, [sb, #2]             ; 02257E38 f200d9e1
	mov      r1, r7                   ; 02257E3C 0710a0e1
	bl       SkillGetEffectType       ; 02257E40 749bffeb
	mov      r6, r0                   ; 02257E44 0060a0e1
	ldrsh    r0, [sb, #2]             ; 02257E48 f200d9e1
	mov      r1, r7                   ; 02257E4C 0710a0e1
	bl       SkillGetEffectSubtype    ; 02257E50 7b9bffeb
	mov      r4, r0                   ; 02257E54 0040a0e1
	ldrsh    r0, [sb, #2]             ; 02257E58 f200d9e1
	mov      r1, r7                   ; 02257E5C 0710a0e1
	bl       SkillGetEffectValue      ; 02257E60 829bffeb
	mov      r1, r6                   ; 02257E64 0610a0e1
	mov      r2, r4                   ; 02257E68 0420a0e1
	str      r5, [sp]                 ; 02257E6C 00508de5
	mov      r3, r0                   ; 02257E70 0030a0e1
	mov      r0, sb                   ; 02257E74 0900a0e1
	bl       BattleActionEffect       ; 02257E78 460300eb
	add      r0, r7, #1               ; 02257E7C 010087e2
	lsl      r0, r0, #0x10            ; 02257E80 0008a0e1
	asr      r7, r0, #0x10            ; 02257E84 4078a0e1
	cmp      r7, #2                   ; 02257E88 020057e3
	blt      .loc_02257E38            ; 02257E8C e9ffffba
	mov      r1, r5                   ; 02257E90 0510a0e1
	mov      r2, r5                   ; 02257E94 0520a0e1
.loc_02257E98:
	mov      r0, #4                   ; 02257E98 0400a0e3
.loc_02257E9C:
	bl       BattleStepAdd            ; 02257E9C d5fdffeb
.loc_02257EA0:
	mov      r0, #0x25                ; 02257EA0 2500a0e3
	mov      r1, #0                   ; 02257EA4 0010a0e3
	b        .loc_022587B4            ; 02257EA8 410200ea
.loc_02257EAC:
	tst      r0, #4                   ; 02257EAC 040010e3
	beq      .loc_02258574            ; 02257EB0 af01000a
	ldrsh    r2, [sb, #2]             ; 02257EB4 f220d9e1
	mov      r1, r5                   ; 02257EB8 0510a0e1
	mov      r0, #0x1c                ; 02257EBC 1c00a0e3
	bl       BattleStepAdd            ; 02257EC0 ccfdffeb
	mov      r0, #0x2d                ; 02257EC4 2d00a0e3
	str      r0, [sp]                 ; 02257EC8 00008de5
	mov      r0, #2                   ; 02257ECC 0200a0e3
	str      r0, [sp, #4]             ; 02257ED0 04008de5
	ldrsh    r2, [sb, #2]             ; 02257ED4 f220d9e1
	mov      r0, fp                   ; 02257ED8 0b00a0e1
	mov      r1, r5                   ; 02257EDC 0510a0e1
	mov      r3, fp                   ; 02257EE0 0b30a0e1
	bl       BattleStepAdd            ; 02257EE4 c3fdffeb
	mov      r7, #0xf                 ; 02257EE8 0f70a0e3
	mov      r0, r4                   ; 02257EEC 0400a0e1
	mov      r1, r5                   ; 02257EF0 0510a0e1
	mov      r2, r7                   ; 02257EF4 0720a0e1
	bl       BattleStepAdd            ; 02257EF8 befdffeb
	mov      r0, #0x10                ; 02257EFC 1000a0e3
	mov      r1, r5                   ; 02257F00 0510a0e1
	mov      r2, fp                   ; 02257F04 0b20a0e1
	bl       BattleStepAdd            ; 02257F08 bafdffeb
	mov      r0, #0x23                ; 02257F0C 2300a0e3
	mov      r1, r5                   ; 02257F10 0510a0e1
	bl       BattleStepAdd            ; 02257F14 b7fdffeb
	mov      r0, r4                   ; 02257F18 0400a0e1
	mov      r2, r7                   ; 02257F1C 0720a0e1
	mov      r1, r5                   ; 02257F20 0510a0e1
	bl       BattleStepAdd            ; 02257F24 b3fdffeb
	ldrsh    r0, [sb, #2]             ; 02257F28 f200d9e1
	bl       ItemGetUsedSkill         ; 02257F2C ed9bffeb
	str      fp, [sp]                 ; 02257F30 00b08de5
	mov      r2, r0                   ; 02257F34 0020a0e1
	ldrb     r3, [sb, #6]             ; 02257F38 0630d9e5
	mov      r0, r5                   ; 02257F3C 0500a0e1
	mov      r1, r5                   ; 02257F40 0510a0e1
	bl       BattleStepAdd            ; 02257F44 abfdffeb
	strh     r5, [sp, #0x1c]          ; 02257F48 bc51cde1
	ldrsh    r1, [sp, #0x1c]          ; 02257F4C fc11dde1
	ldrsh    r0, [sb, #2]             ; 02257F50 f200d9e1
	strh     r1, [sp, #0x1a]          ; 02257F54 ba11cde1
	strh     r1, [sp, #0x18]          ; 02257F58 b811cde1
	strh     r1, [sp, #0x16]          ; 02257F5C b611cde1
	strh     r1, [sp, #0x14]          ; 02257F60 b411cde1
	bl       ItemGetKind              ; 02257F64 c69bffeb
	cmp      r0, #9                   ; 02257F68 090050e3
	mov      r0, r5                   ; 02257F6C 0500a0e1
	bne      .loc_02257F7C            ; 02257F70 0100001a
	mov      r1, fp                   ; 02257F74 0b10a0e1
	b        .loc_02257F80            ; 02257F78 000000ea
.loc_02257F7C:
	mov      r1, r5                   ; 02257F7C 0510a0e1
.loc_02257F80:
	bl       BattleGetTargets         ; 02257F80 1be1ffeb
	mov      r8, r0                   ; 02257F84 0080a0e1
	ldrsh    r0, [sb, #2]             ; 02257F88 f200d9e1
	mov      r4, #1                   ; 02257F8C 0140a0e3
	bl       ItemAmountIsPercent      ; 02257F90 c59bffeb
	cmp      r0, #0                   ; 02257F94 000050e3
	bne      .loc_02257FE4            ; 02257F98 1100001a
	mov      r5, #0                   ; 02257F9C 0050a0e3
.loc_02257FA0:
	ldrb     r0, [sb, #6]             ; 02257FA0 0600d9e5
	tst      r0, r4, lsl r5           ; 02257FA4 140510e1
	beq      .loc_02257FCC            ; 02257FA8 0700000a
	tst      r8, r4, lsl r5           ; 02257FAC 140518e1
	beq      .loc_02257FCC            ; 02257FB0 0500000a
	ldrsh    r0, [sb, #2]             ; 02257FB4 f200d9e1
	bl       ItemGetAmount            ; 02257FB8 c39bffeb
	rsb      r2, r0, #0               ; 02257FBC 002060e2
	lsl      r1, r5, #1               ; 02257FC0 8510a0e1
	add      r0, sp, #0x14            ; 02257FC4 14008de2
	strh     r2, [r0, r1]             ; 02257FC8 b12080e1
.loc_02257FCC:
	add      r0, r5, #1               ; 02257FCC 010085e2
	lsl      r0, r0, #0x10            ; 02257FD0 0008a0e1
	asr      r5, r0, #0x10            ; 02257FD4 4058a0e1
	cmp      r5, #5                   ; 02257FD8 050055e3
	blt      .loc_02257FA0            ; 02257FDC efffffba
	b        .loc_022580CC            ; 02257FE0 390000ea
.loc_02257FE4:
	ldr      sl, [pc, #0x60c]         ; 02257FE4 0ca69fe5
	ldr      fp, [pc, #0x618]         ; 02257FE8 18b69fe5
	mov      r7, #0                   ; 02257FEC 0070a0e3
.loc_02257FF0:
	ldrb     r0, [sb, #6]             ; 02257FF0 0600d9e5
	tst      r0, r4, lsl r7           ; 02257FF4 140710e1
	beq      .loc_022580B8            ; 02257FF8 2e00000a
	tst      r8, r4, lsl r7           ; 02257FFC 140718e1
	beq      .loc_022580B8            ; 02258000 2c00000a
	ldr      r0, [pc, #0x5e0]         ; 02258004 e0059fe5
	lsl      r1, r7, #1               ; 02258008 8710a0e1
	ldrsh    r5, [r0, r1]             ; 0225800C f15090e1
	ldrsh    r0, [sb, #2]             ; 02258010 f200d9e1
	bl       ItemGetKind              ; 02258014 9a9bffeb
	cmp      r0, #1                   ; 02258018 010050e3
	ldrsh    r0, [sb, #2]             ; 0225801C f200d9e1
	bne      .loc_02258050            ; 02258020 0a00001a
.loc_02258024:
	bl       ItemGetAmount            ; 02258024 a89bffeb
	mov      r1, #0x114               ; 02258028 451fa0e3
	smlabb   r1, r5, r1, sl           ; 0225802C 85a101e1
	ldr      r1, [r1, #0x38]          ; 02258030 381091e5
	mul      r2, r1, r0               ; 02258034 910002e0
	smull    r0, r1, fp, r2           ; 02258038 9b02c1e0
	lsr      r0, r2, #0x1f            ; 0225803C a20fa0e1
	add      r1, r0, r1, asr #5       ; 02258040 c11280e0
	lsl      r0, r1, #0x10            ; 02258044 0108a0e1
.loc_02258048:
	asr      r6, r0, #0x10            ; 02258048 4068a0e1
	b        .loc_022580A8            ; 0225804C 150000ea
.loc_02258050:
	bl       ItemGetKind              ; 02258050 8b9bffeb
	cmp      r0, #2                   ; 02258054 020050e3
	ldrsh    r0, [sb, #2]             ; 02258058 f200d9e1
	bne      .loc_02258088            ; 0225805C 0900001a
	bl       ItemGetAmount            ; 02258060 999bffeb
	mov      r1, #0x114               ; 02258064 451fa0e3
	smlabb   r1, r5, r1, sl           ; 02258068 85a101e1
	ldrsh    r1, [r1, #0x3e]          ; 0225806C fe13d1e1
	smulbb   r1, r1, r0               ; 02258070 810061e1
	smull    r0, r2, fp, r1           ; 02258074 9b01c2e0
	lsr      r0, r1, #0x1f            ; 02258078 a10fa0e1
	add      r2, r0, r2, asr #5       ; 0225807C c22280e0
	lsl      r0, r2, #0x10            ; 02258080 0208a0e1
	b        .loc_02258048            ; 02258084 efffffea
.loc_02258088:
	bl       ItemGetKind              ; 02258088 7d9bffeb
	cmp      r0, #9                   ; 0225808C 090050e3
	ldrsh    r0, [sb, #2]             ; 02258090 f200d9e1
	bne      .loc_0225809C            ; 02258094 0000001a
	b        .loc_02258024            ; 02258098 e1ffffea
.loc_0225809C:
	bl       ItemGetKind              ; 0225809C 789bffeb
	cmp      r0, #8                   ; 022580A0 080050e3
	ldreq    r6, [pc, #0x560]         ; 022580A4 60659f05
.loc_022580A8:
	rsb      r2, r6, #0               ; 022580A8 002066e2
	lsl      r1, r7, #1               ; 022580AC 8710a0e1
	add      r0, sp, #0x14            ; 022580B0 14008de2
	strh     r2, [r0, r1]             ; 022580B4 b12080e1
.loc_022580B8:
	add      r0, r7, #1               ; 022580B8 010087e2
	lsl      r0, r0, #0x10            ; 022580BC 0008a0e1
	asr      r7, r0, #0x10            ; 022580C0 4078a0e1
	cmp      r7, #5                   ; 022580C4 050057e3
	blt      .loc_02257FF0            ; 022580C8 c8ffffba
.loc_022580CC:
	ldrsh    r0, [sb, #2]             ; 022580CC f200d9e1
	ldr      sl, [pc, #0x520]         ; 022580D0 20a59fe5
	ldr      r5, [pc, #0x510]         ; 022580D4 10559fe5
	add      r6, sp, #0x14            ; 022580D8 14608de2
	mov      r4, #0x114               ; 022580DC 454fa0e3
	mov      r8, #1                   ; 022580E0 0180a0e3
	mov      r7, #0                   ; 022580E4 0070a0e3
	bl       ItemGetKind              ; 022580E8 659bffeb
	cmp      r0, #0xb                 ; 022580EC 0b0050e3
	addls    pc, pc, r0, lsl #2       ; 022580F0 00f18f90
	b        .loc_02258550            ; 022580F4 150100ea
.loc_022580F8:
	b        .loc_02258550            ; 022580F8 140100ea
.loc_022580FC:
	b        .loc_02258128            ; 022580FC 090000ea
.loc_02258100:
	b        .loc_02258158            ; 02258100 140000ea
.loc_02258104:
	b        .loc_02258378            ; 02258104 9b0000ea
.loc_02258108:
	b        .loc_02258330            ; 02258108 880000ea
.loc_0225810C:
	b        .loc_022583C0            ; 0225810C ab0000ea
.loc_02258110:
	b        .loc_02258408            ; 02258110 bc0000ea
.loc_02258114:
	b        .loc_02258450            ; 02258114 cd0000ea
.loc_02258118:
	b        .loc_02258184            ; 02258118 190000ea
.loc_0225811C:
	b        .loc_022582A0            ; 0225811C 5f0000ea
.loc_02258120:
	b        .loc_02258550            ; 02258120 0a0100ea
.loc_02258124:
	b        .loc_02258498            ; 02258124 db0000ea
.loc_02258128:
	ldrsh    r2, [sp, #0x18]          ; 02258128 f821dde1
	ldrsh    r1, [sp, #0x1a]          ; 0225812C fa11dde1
	ldrsh    r0, [sp, #0x1c]          ; 02258130 fc01dde1
	str      r2, [sp]                 ; 02258134 00208de5
	str      r1, [sp, #4]             ; 02258138 04108de5
	str      r0, [sp, #8]             ; 0225813C 08008de5
	ldrsh    r2, [sp, #0x14]          ; 02258140 f421dde1
	ldrsh    r3, [sp, #0x16]          ; 02258144 f631dde1
	mov      r1, r7                   ; 02258148 0710a0e1
	mov      r0, #0x12                ; 0225814C 1200a0e3
	str      r8, [sp, #0xc]           ; 02258150 0c808de5
	b        .loc_0225853C            ; 02258154 f80000ea
.loc_02258158:
	ldrsh    r1, [sp, #0x18]          ; 02258158 f811dde1
	ldrsh    r0, [sp, #0x1a]          ; 0225815C fa01dde1
	ldrsh    r4, [sp, #0x1c]          ; 02258160 fc41dde1
	str      r1, [sp]                 ; 02258164 00108de5
	str      r0, [sp, #4]             ; 02258168 04008de5
	ldrsh    r2, [sp, #0x14]          ; 0225816C f421dde1
	ldrsh    r3, [sp, #0x16]          ; 02258170 f631dde1
	mov      r1, r7                   ; 02258174 0710a0e1
	mov      r0, #0x13                ; 02258178 1300a0e3
	str      r4, [sp, #8]             ; 0225817C 08408de5
	b        .loc_0225853C            ; 02258180 ed0000ea
.loc_02258184:
	ldr      r4, [pc, #0x484]         ; 02258184 84449fe5
	mov      fp, #0x1b                ; 02258188 1bb0a0e3
	mov      sl, r7                   ; 0225818C 07a0a0e1
	mov      r8, r7                   ; 02258190 0780a0e1
.loc_02258194:
	lsl      r1, sl, #1               ; 02258194 8a10a0e1
	ldrsh    r0, [r6, r1]             ; 02258198 f10096e1
	cmp      r0, #0                   ; 0225819C 000050e3
	strhne   r4, [r6, r1]             ; 022581A0 b1408611
	lsl      r0, sl, #1               ; 022581A4 8a00a0e1
	ldrsh    r3, [r6, r0]             ; 022581A8 f03096e1
	ldrsh    r2, [r5, r0]             ; 022581AC f02095e1
	mov      r0, fp                   ; 022581B0 0b00a0e1
	mov      r1, r8                   ; 022581B4 0810a0e1
	rsb      r3, r3, #0               ; 022581B8 003063e2
	bl       BattleStepAdd            ; 022581BC 0dfdffeb
	add      r0, sl, #1               ; 022581C0 01008ae2
	lsl      r0, r0, #0x10            ; 022581C4 0008a0e1
	asr      sl, r0, #0x10            ; 022581C8 40a8a0e1
	cmp      sl, #5                   ; 022581CC 05005ae3
	blt      .loc_02258194            ; 022581D0 efffffba
	ldrsh    r2, [sp, #0x18]          ; 022581D4 f821dde1
	ldrsh    r1, [sp, #0x1a]          ; 022581D8 fa11dde1
	ldrsh    r0, [sp, #0x1c]          ; 022581DC fc01dde1
	str      r2, [sp]                 ; 022581E0 00208de5
	str      r1, [sp, #4]             ; 022581E4 04108de5
	str      r0, [sp, #8]             ; 022581E8 08008de5
	mov      r5, #1                   ; 022581EC 0150a0e3
	ldrsh    r2, [sp, #0x14]          ; 022581F0 f421dde1
	ldrsh    r3, [sp, #0x16]          ; 022581F4 f631dde1
	mov      r1, r8                   ; 022581F8 0810a0e1
	str      r5, [sp, #0xc]           ; 022581FC 0c508de5
	mov      r0, #0x12                ; 02258200 1200a0e3
	mov      r6, #0x114               ; 02258204 456fa0e3
	mov      r4, #0                   ; 02258208 0040a0e3
	bl       BattleStepAdd            ; 0225820C f9fcffeb
	ldrb     sl, [sb, #6]             ; 02258210 06a0d9e5
	ldr      r1, [pc, #0x3d0]         ; 02258214 d0139fe5
	ldr      r0, [pc, #0x3d8]         ; 02258218 d8039fe5
	add      r2, sp, #0x14            ; 0225821C 14208de2
.loc_02258220:
	lsl      r3, r8, #1               ; 02258220 8830a0e1
	strh     r4, [r2, r3]             ; 02258224 b34082e1
	tst      sl, r5, lsl r8           ; 02258228 15081ae1
	beq      .loc_02258248            ; 0225822C 0500000a
	ldrsh    fp, [r1, r3]             ; 02258230 f3b091e1
	smlabb   fp, fp, r6, r0           ; 02258234 8b060be1
	ldrb     fp, [fp, #0x74]          ; 02258238 74b0dbe5
	cmp      fp, #0                   ; 0225823C 00005be3
	cmpne    fp, #3                   ; 02258240 03005b13
	strhne   r5, [r2, r3]             ; 02258244 b3508211
.loc_02258248:
	add      r3, r8, #1               ; 02258248 013088e2
	lsl      r3, r3, #0x10            ; 0225824C 0338a0e1
	asr      r8, r3, #0x10            ; 02258250 4388a0e1
	cmp      r8, #5                   ; 02258254 050058e3
	blt      .loc_02258220            ; 02258258 f0ffffba
.loc_0225825C:
	ldrsh    r1, [sp, #0x18]          ; 0225825C f811dde1
	ldrsh    r0, [sp, #0x1a]          ; 02258260 fa01dde1
	ldrsh    r5, [sp, #0x1c]          ; 02258264 fc51dde1
	str      r1, [sp]                 ; 02258268 00108de5
	str      r0, [sp, #4]             ; 0225826C 04008de5
	mov      r4, #0                   ; 02258270 0040a0e3
	ldrsh    r2, [sp, #0x14]          ; 02258274 f421dde1
	ldrsh    r3, [sp, #0x16]          ; 02258278 f631dde1
	mov      r1, r4                   ; 0225827C 0410a0e1
	mov      r0, #0x17                ; 02258280 1700a0e3
	str      r5, [sp, #8]             ; 02258284 08508de5
	bl       BattleStepAdd            ; 02258288 dafcffeb
	mov      r1, r4                   ; 0225828C 0410a0e1
	mov      r0, #0x1d                ; 02258290 1d00a0e3
	bl       BattleStepAdd            ; 02258294 d7fcffeb
	mov      r1, r4                   ; 02258298 0410a0e1
	b        .loc_02258544            ; 0225829C a80000ea
.loc_022582A0:
	mov      r1, sl                   ; 022582A0 0a10a0e1
	mov      r3, r7                   ; 022582A4 0730a0e1
.loc_022582A8:
	ldrb     r0, [sb, #6]             ; 022582A8 0600d9e5
	tst      r0, r8, lsl r3           ; 022582AC 180310e1
	beq      .loc_022582CC            ; 022582B0 0500000a
	lsl      r0, r3, #1               ; 022582B4 8300a0e1
	ldrsh    r0, [r5, r0]             ; 022582B8 f00095e1
	smlabb   r2, r0, r4, r1           ; 022582BC 801402e1
	ldrb     r0, [r2, #0x74]          ; 022582C0 7400d2e5
	cmp      r0, #3                   ; 022582C4 030050e3
	strbeq   r7, [r2, #0x74]          ; 022582C8 7470c205
.loc_022582CC:
	add      r0, r3, #1               ; 022582CC 010083e2
	lsl      r0, r0, #0x10            ; 022582D0 0008a0e1
	asr      r3, r0, #0x10            ; 022582D4 4038a0e1
	cmp      r3, #5                   ; 022582D8 050053e3
	mov      r6, #1                   ; 022582DC 0160a0e3
	blt      .loc_022582A8            ; 022582E0 f0ffffba
	ldrsh    r2, [sp, #0x18]          ; 022582E4 f821dde1
	ldrsh    r1, [sp, #0x1a]          ; 022582E8 fa11dde1
	ldrsh    r0, [sp, #0x1c]          ; 022582EC fc01dde1
	str      r2, [sp]                 ; 022582F0 00208de5
	str      r1, [sp, #4]             ; 022582F4 04108de5
	str      r0, [sp, #8]             ; 022582F8 08008de5
	ldrsh    r2, [sp, #0x14]          ; 022582FC f421dde1
	ldrsh    r3, [sp, #0x16]          ; 02258300 f631dde1
	mov      r1, r7                   ; 02258304 0710a0e1
	mov      r0, #0x12                ; 02258308 1200a0e3
	str      r6, [sp, #0xc]           ; 0225830C 0c608de5
	bl       BattleStepAdd            ; 02258310 b8fcffeb
	mov      r1, r7                   ; 02258314 0710a0e1
	mov      r0, #0x1d                ; 02258318 1d00a0e3
	bl       BattleStepAdd            ; 0225831C b5fcffeb
	mov      r1, r7                   ; 02258320 0710a0e1
	mov      r2, r6                   ; 02258324 0620a0e1
	mov      r0, #0x1e                ; 02258328 1e00a0e3
	b        .loc_0225854C            ; 0225832C 860000ea
.loc_02258330:
	ldrb     r0, [sb, #6]             ; 02258330 0600d9e5
	mov      r2, sl                   ; 02258334 0a20a0e1
	mov      sl, r7                   ; 02258338 07a0a0e1
.loc_0225833C:
	lsl      r3, sl, #1               ; 0225833C 8a30a0e1
	strh     r7, [r6, r3]             ; 02258340 b37086e1
	tst      r0, r8, lsl sl           ; 02258344 180a10e1
	beq      .loc_02258360            ; 02258348 0400000a
	ldrsh    r1, [r5, r3]             ; 0225834C f31095e1
	smlabb   r1, r1, r4, r2           ; 02258350 812401e1
	ldrb     r1, [r1, #0x74]          ; 02258354 7410d1e5
	cmp      r1, #4                   ; 02258358 040051e3
	strheq   r8, [r6, r3]             ; 0225835C b3808601
.loc_02258360:
	add      r1, sl, #1               ; 02258360 01108ae2
	lsl      r1, r1, #0x10            ; 02258364 0118a0e1
	asr      sl, r1, #0x10            ; 02258368 41a8a0e1
	cmp      sl, #5                   ; 0225836C 05005ae3
	blt      .loc_0225833C            ; 02258370 f1ffffba
	b        .loc_0225825C            ; 02258374 b8ffffea
.loc_02258378:
	ldrb     r0, [sb, #6]             ; 02258378 0600d9e5
	mov      r2, sl                   ; 0225837C 0a20a0e1
	mov      sl, r7                   ; 02258380 07a0a0e1
.loc_02258384:
	lsl      r3, sl, #1               ; 02258384 8a30a0e1
	strh     r7, [r6, r3]             ; 02258388 b37086e1
	tst      r0, r8, lsl sl           ; 0225838C 180a10e1
	beq      .loc_022583A8            ; 02258390 0400000a
	ldrsh    r1, [r5, r3]             ; 02258394 f31095e1
	smlabb   r1, r1, r4, r2           ; 02258398 812401e1
	ldrb     r1, [r1, #0x74]          ; 0225839C 7410d1e5
	cmp      r1, #2                   ; 022583A0 020051e3
	strheq   r8, [r6, r3]             ; 022583A4 b3808601
.loc_022583A8:
	add      r1, sl, #1               ; 022583A8 01108ae2
	lsl      r1, r1, #0x10            ; 022583AC 0118a0e1
	asr      sl, r1, #0x10            ; 022583B0 41a8a0e1
	cmp      sl, #5                   ; 022583B4 05005ae3
	blt      .loc_02258384            ; 022583B8 f1ffffba
	b        .loc_0225825C            ; 022583BC a6ffffea
.loc_022583C0:
	ldrb     r0, [sb, #6]             ; 022583C0 0600d9e5
	mov      r2, sl                   ; 022583C4 0a20a0e1
	mov      sl, r7                   ; 022583C8 07a0a0e1
.loc_022583CC:
	lsl      r3, sl, #1               ; 022583CC 8a30a0e1
	strh     r7, [r6, r3]             ; 022583D0 b37086e1
	tst      r0, r8, lsl sl           ; 022583D4 180a10e1
	beq      .loc_022583F0            ; 022583D8 0400000a
	ldrsh    r1, [r5, r3]             ; 022583DC f31095e1
	smlabb   r1, r1, r4, r2           ; 022583E0 812401e1
	ldrb     r1, [r1, #0x74]          ; 022583E4 7410d1e5
	cmp      r1, #1                   ; 022583E8 010051e3
	strheq   r8, [r6, r3]             ; 022583EC b3808601
.loc_022583F0:
	add      r1, sl, #1               ; 022583F0 01108ae2
	lsl      r1, r1, #0x10            ; 022583F4 0118a0e1
	asr      sl, r1, #0x10            ; 022583F8 41a8a0e1
	cmp      sl, #5                   ; 022583FC 05005ae3
	blt      .loc_022583CC            ; 02258400 f1ffffba
	b        .loc_0225825C            ; 02258404 94ffffea
.loc_02258408:
	ldrb     r0, [sb, #6]             ; 02258408 0600d9e5
	mov      r2, sl                   ; 0225840C 0a20a0e1
	mov      sl, r7                   ; 02258410 07a0a0e1
.loc_02258414:
	lsl      r3, sl, #1               ; 02258414 8a30a0e1
	strh     r7, [r6, r3]             ; 02258418 b37086e1
	tst      r0, r8, lsl sl           ; 0225841C 180a10e1
	beq      .loc_02258438            ; 02258420 0400000a
	ldrsh    r1, [r5, r3]             ; 02258424 f31095e1
	smlabb   r1, r1, r4, r2           ; 02258428 812401e1
	ldrb     r1, [r1, #0x74]          ; 0225842C 7410d1e5
	cmp      r1, #5                   ; 02258430 050051e3
	strheq   r8, [r6, r3]             ; 02258434 b3808601
.loc_02258438:
	add      r1, sl, #1               ; 02258438 01108ae2
	lsl      r1, r1, #0x10            ; 0225843C 0118a0e1
	asr      sl, r1, #0x10            ; 02258440 41a8a0e1
	cmp      sl, #5                   ; 02258444 05005ae3
	blt      .loc_02258414            ; 02258448 f1ffffba
	b        .loc_0225825C            ; 0225844C 82ffffea
.loc_02258450:
	ldrb     r0, [sb, #6]             ; 02258450 0600d9e5
	mov      r3, r7                   ; 02258454 0730a0e1
.loc_02258458:
	lsl      r2, r3, #1               ; 02258458 8320a0e1
	strh     r7, [r6, r2]             ; 0225845C b27086e1
	tst      r0, r8, lsl r3           ; 02258460 180310e1
	beq      .loc_02258480            ; 02258464 0500000a
	ldrsh    r1, [r5, r2]             ; 02258468 f21095e1
	smlabb   r1, r1, r4, sl           ; 0225846C 81a401e1
	ldrb     r1, [r1, #0x74]          ; 02258470 7410d1e5
	cmp      r1, #0                   ; 02258474 000051e3
	cmpne    r1, #3                   ; 02258478 03005113
	strhne   r8, [r6, r2]             ; 0225847C b2808611
.loc_02258480:
	add      r1, r3, #1               ; 02258480 011083e2
	lsl      r1, r1, #0x10            ; 02258484 0118a0e1
	asr      r3, r1, #0x10            ; 02258488 4138a0e1
	cmp      r3, #5                   ; 0225848C 050053e3
	blt      .loc_02258458            ; 02258490 f0ffffba
	b        .loc_0225825C            ; 02258494 70ffffea
.loc_02258498:
	mov      r2, r7                   ; 02258498 0720a0e1
.loc_0225849C:
	lsl      r0, r2, #1               ; 0225849C 8200a0e1
	ldrsh    r1, [r6, r0]             ; 022584A0 f01096e1
	cmp      r1, #0                   ; 022584A4 000051e3
	beq      .loc_022584C4            ; 022584A8 0500000a
	ldr      r0, [pc, #0x160]         ; 022584AC 60019fe5
	rsb      r1, r1, #0               ; 022584B0 001061e2
	ldr      r2, [r0]                 ; 022584B4 002090e5
	add      r1, r2, r1               ; 022584B8 011082e0
	str      r1, [r0]                 ; 022584BC 001080e5
	b        .loc_022584D8            ; 022584C0 040000ea
.loc_022584C4:
	add      r0, r2, #1               ; 022584C4 010082e2
	lsl      r0, r0, #0x10            ; 022584C8 0008a0e1
	asr      r2, r0, #0x10            ; 022584CC 4028a0e1
	cmp      r2, #5                   ; 022584D0 050052e3
	blt      .loc_0225849C            ; 022584D4 f0ffffba
.loc_022584D8:
	ldrb     r3, [sb, #6]             ; 022584D8 0630d9e5
	ldr      r1, [pc, #0x134]         ; 022584DC 34119fe5
	mov      r4, #0                   ; 022584E0 0040a0e3
.loc_022584E4:
	tst      r3, r8, lsl r4           ; 022584E4 180413e1
	lslne    r2, r4, #1               ; 022584E8 8420a011
	ldrshne  r0, [r6, r2]             ; 022584EC f2009611
	cmpne    r0, #0                   ; 022584F0 00005013
	add      r0, r4, #1               ; 022584F4 010084e2
	lsl      r0, r0, #0x10            ; 022584F8 0008a0e1
	asr      r4, r0, #0x10            ; 022584FC 4048a0e1
	strhne   r1, [r6, r2]             ; 02258500 b2108611
	cmp      r4, #5                   ; 02258504 050054e3
	blt      .loc_022584E4            ; 02258508 f5ffffba
	ldrsh    r2, [sp, #0x18]          ; 0225850C f821dde1
	ldrsh    r1, [sp, #0x1a]          ; 02258510 fa11dde1
	ldrsh    r0, [sp, #0x1c]          ; 02258514 fc01dde1
	str      r2, [sp]                 ; 02258518 00208de5
	str      r1, [sp, #4]             ; 0225851C 04108de5
	str      r0, [sp, #8]             ; 02258520 08008de5
	mvn      r4, #0                   ; 02258524 0040e0e3
	ldrsh    r2, [sp, #0x14]          ; 02258528 f421dde1
	ldrsh    r3, [sp, #0x16]          ; 0225852C f631dde1
	mov      r1, r7                   ; 02258530 0710a0e1
	mov      r0, #0x16                ; 02258534 1600a0e3
	str      r4, [sp, #0xc]           ; 02258538 0c408de5
.loc_0225853C:
	bl       BattleStepAdd            ; 0225853C 2dfcffeb
	mov      r1, r7                   ; 02258540 0710a0e1
.loc_02258544:
	mov      r0, #0x1f                ; 02258544 1f00a0e3
	mov      r2, #0x1e                ; 02258548 1e20a0e3
.loc_0225854C:
	bl       BattleStepAdd            ; 0225854C 29fcffeb
.loc_02258550:
	mov      r1, r7                   ; 02258550 0710a0e1
	mov      r0, #0x24                ; 02258554 2400a0e3
	bl       BattleStepAdd            ; 02258558 26fcffeb
	mov      r1, r7                   ; 0225855C 0710a0e1
	mov      r2, r7                   ; 02258560 0720a0e1
	mov      r0, #0x10                ; 02258564 1000a0e3
	bl       BattleStepAdd            ; 02258568 22fcffeb
	mov      r1, r7                   ; 0225856C 0710a0e1
	b        .loc_022587B0            ; 02258570 8e0000ea
.loc_02258574:
	tst      r0, #0x100               ; 02258574 010c10e3
	mov      r8, #0x2d                ; 02258578 2d80a0e3
	mov      r6, #0x1e                ; 0225857C 1e60a0e3
	beq      .loc_02258624            ; 02258580 2700000a
	ldrb     r0, [sb, #7]             ; 02258584 0700d9e5
	cmp      r0, #0                   ; 02258588 000050e3
	beq      .loc_022585A8            ; 0225858C 0500000a
	ldrsh    r0, [sb, #4]             ; 02258590 f400d9e1
	ldrsb    r2, [sb, #0xa]           ; 02258594 da20d9e1
	smulbb   r1, r0, r7               ; 02258598 800761e1
	ldr      r0, [pc, #0x78]          ; 0225859C 78009fe5
	strb     r2, [r0, r1]             ; 022585A0 0120c0e7
	b        .loc_022585C0            ; 022585A4 050000ea
.loc_022585A8:
	ldrsb    r0, [sb, #0xa]           ; 022585A8 da00d9e1
	bl       BattleSub_02250A94       ; 022585AC 38e1ffeb
	ldrsh    r2, [sb, #4]             ; 022585B0 f420d9e1
	ldr      r1, [pc, #0x60]          ; 022585B4 60109fe5
	smulbb   r2, r2, r7               ; 022585B8 820762e1
	strb     r0, [r1, r2]             ; 022585BC 0200c1e7
.loc_022585C0:
	str      r8, [sp]                 ; 022585C0 00808de5
	mov      r1, r5                   ; 022585C4 0510a0e1
	mov      r2, r5                   ; 022585C8 0520a0e1
	mov      r3, r5                   ; 022585CC 0530a0e1
	mov      r0, #1                   ; 022585D0 0100a0e3
	str      r5, [sp, #4]             ; 022585D4 04508de5
	bl       BattleStepAdd            ; 022585D8 06fcffeb
	mov      r1, r5                   ; 022585DC 0510a0e1
	mov      r2, r8                   ; 022585E0 0820a0e1
	mov      r0, #0x1f                ; 022585E4 1f00a0e3
	b        .loc_022587A8            ; 022585E8 6e0000ea
	.word    0x02260886          ; 022585EC
	.word    0x0226087C          ; 022585F0
	.word    0x0225FB10          ; 022585F4
	.word    0x0225FB7C          ; 022585F8
	.word    0x0225FBEA          ; 022585FC
	.word    0x0226086C          ; 02258600
	.word    0x0225FBF7          ; 02258604
	.word    0x51EB851F          ; 02258608
	.word    0x0000270F          ; 0225860C
	.word    0xFFFFD8F1          ; 02258610
	.word    0x0225FB18          ; 02258614
	.word    0x00002739          ; 02258618
	.word    0x0225FBF3          ; 0225861C
	.word    0x0225FB08          ; 02258620
.loc_02258624:
	tst      r0, #8                   ; 02258624 080010e3
	beq      .loc_022587B8            ; 02258628 6200000a
	ldrb     r0, [sb, #7]             ; 0225862C 0700d9e5
	cmp      r0, #0                   ; 02258630 000050e3
	beq      .loc_02258750            ; 02258634 4500000a
	mov      sl, #0x5a                ; 02258638 5aa0a0e3
	str      sl, [sp]                 ; 0225863C 00a08de5
	mov      r0, fp                   ; 02258640 0b00a0e1
	mov      r1, r5                   ; 02258644 0510a0e1
	mov      r3, r5                   ; 02258648 0530a0e1
	mov      r2, #4                   ; 0225864C 0420a0e3
	str      r5, [sp, #4]             ; 02258650 04508de5
	bl       BattleStepAdd            ; 02258654 e7fbffeb
	mov      r8, #2                   ; 02258658 0280a0e3
	mov      r0, r8                   ; 0225865C 0800a0e1
	mov      r1, r5                   ; 02258660 0510a0e1
	bl       BattleStepAdd            ; 02258664 e3fbffeb
	mov      r7, #0x3c                ; 02258668 3c70a0e3
	str      r7, [sp]                 ; 0225866C 00708de5
	mov      r0, fp                   ; 02258670 0b00a0e1
	mov      r1, r5                   ; 02258674 0510a0e1
	mov      r2, #5                   ; 02258678 0520a0e3
	mov      r3, fp                   ; 0225867C 0b30a0e1
	str      r5, [sp, #4]             ; 02258680 04508de5
	bl       BattleStepAdd            ; 02258684 dbfbffeb
	mov      r0, r4                   ; 02258688 0400a0e1
	mov      r1, r5                   ; 0225868C 0510a0e1
	mov      r2, r6                   ; 02258690 0620a0e1
	bl       BattleStepAdd            ; 02258694 d7fbffeb
	str      r7, [sp]                 ; 02258698 00708de5
	mov      r0, fp                   ; 0225869C 0b00a0e1
	mov      r1, r5                   ; 022586A0 0510a0e1
	mov      r2, #6                   ; 022586A4 0620a0e3
	mov      r3, fp                   ; 022586A8 0b30a0e1
	str      r5, [sp, #4]             ; 022586AC 04508de5
	bl       BattleStepAdd            ; 022586B0 d0fbffeb
	mov      r0, r4                   ; 022586B4 0400a0e1
	mov      r1, r5                   ; 022586B8 0510a0e1
	mov      r2, r6                   ; 022586BC 0620a0e1
	bl       BattleStepAdd            ; 022586C0 ccfbffeb
	str      r6, [sp]                 ; 022586C4 00608de5
	mov      r0, fp                   ; 022586C8 0b00a0e1
	mov      r1, r5                   ; 022586CC 0510a0e1
	mov      r2, #7                   ; 022586D0 0720a0e3
	mov      r3, fp                   ; 022586D4 0b30a0e1
	str      r5, [sp, #4]             ; 022586D8 04508de5
	bl       BattleStepAdd            ; 022586DC c5fbffeb
	mov      r0, r8                   ; 022586E0 0800a0e1
	mov      r1, r5                   ; 022586E4 0510a0e1
	bl       BattleStepAdd            ; 022586E8 c2fbffeb
	bl       BattleRollEscape         ; 022586EC 88e8ffeb
	cmp      r0, #0                   ; 022586F0 000050e3
	str      sl, [sp]                 ; 022586F4 00a08de5
	mov      r0, fp                   ; 022586F8 0b00a0e1
	mov      r1, r5                   ; 022586FC 0510a0e1
	mov      r3, r5                   ; 02258700 0530a0e1
	beq      .loc_02258734            ; 02258704 0a00000a
	mov      r2, #9                   ; 02258708 0920a0e3
	str      r5, [sp, #4]             ; 0225870C 04508de5
	bl       BattleStepAdd            ; 02258710 b8fbffeb
	mov      r0, r8                   ; 02258714 0800a0e1
	mov      r1, r5                   ; 02258718 0510a0e1
	bl       BattleStepAdd            ; 0225871C b5fbffeb
	ldr      r0, [pc, #-0x108]        ; 02258720 08011fe5
	ldr      r1, [r0]                 ; 02258724 001090e5
	orr      r1, r1, #1               ; 02258728 011081e3
	str      r1, [r0]                 ; 0225872C 001080e5
	b        .loc_0225874C            ; 02258730 050000ea
.loc_02258734:
	mov      r2, #8                   ; 02258734 0820a0e3
	str      r5, [sp, #4]             ; 02258738 04508de5
	bl       BattleStepAdd            ; 0225873C adfbffeb
	mov      r0, r8                   ; 02258740 0800a0e1
	mov      r1, r5                   ; 02258744 0510a0e1
	bl       BattleStepAdd            ; 02258748 aafbffeb
.loc_0225874C:
	b        .loc_02257EA0            ; 0225874C d3fdffea
.loc_02258750:
	ldrsh    r2, [sb, #4]             ; 02258750 f420d9e1
	mov      r1, r5                   ; 02258754 0510a0e1
	mov      r0, #0x21                ; 02258758 2100a0e3
	bl       BattleStepAdd            ; 0225875C a5fbffeb
	mov      r1, r5                   ; 02258760 0510a0e1
	mov      r0, r4                   ; 02258764 0400a0e1
	mov      r2, #0xf                 ; 02258768 0f20a0e3
	bl       BattleStepAdd            ; 0225876C a1fbffeb
	mov      r0, #0x3c                ; 02258770 3c00a0e3
	str      r0, [sp]                 ; 02258774 00008de5
	mov      r1, r5                   ; 02258778 0510a0e1
	mov      r3, r5                   ; 0225877C 0530a0e1
	mov      r0, fp                   ; 02258780 0b00a0e1
	mov      r2, #0x1b                ; 02258784 1b20a0e3
	str      r5, [sp, #4]             ; 02258788 04508de5
	bl       BattleStepAdd            ; 0225878C 99fbffeb
	mov      r0, #2                   ; 02258790 0200a0e3
	mov      r1, r5                   ; 02258794 0510a0e1
	bl       BattleStepAdd            ; 02258798 96fbffeb
	ldrsh    r2, [sb, #4]             ; 0225879C f420d9e1
	mov      r0, #0xd                 ; 022587A0 0d00a0e3
	mov      r1, r5                   ; 022587A4 0510a0e1
.loc_022587A8:
	bl       BattleStepAdd            ; 022587A8 92fbffeb
	mov      r1, r5                   ; 022587AC 0510a0e1
.loc_022587B0:
	mov      r0, #0x25                ; 022587B0 2500a0e3
.loc_022587B4:
	bl       BattleStepAdd            ; 022587B4 8ffbffeb
.loc_022587B8:
	ldr      r1, [pc, #-0x1cc]        ; 022587B8 cc111fe5
	mov      r0, #0x114               ; 022587BC 450fa0e3
	ldr      r1, [r1]                 ; 022587C0 001091e5
	cmp      r1, #0                   ; 022587C4 000051e3
	addeq    sp, sp, #0x20            ; 022587C8 20d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022587CC f88fbd08
	ldrsb    r1, [sb, #9]             ; 022587D0 d910d9e1
	cmp      r1, #0                   ; 022587D4 000051e3
	ldrshge  r2, [sb, #4]             ; 022587D8 f420d9a1
	ldrge    r1, [pc, #-0x1e8]        ; 022587DC e8111fa5
	smulbbge r2, r2, r0               ; 022587E0 820062a1
	ldrge    r0, [sp, #0x10]          ; 022587E4 10009da5
	strbge   r0, [r1, r2]             ; 022587E8 0200c1a7
	add      sp, sp, #0x20            ; 022587EC 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022587F0 f88fbde8


BattleActionHit::
; battle_action_hit: damage of one attack for each target; doubles critical
; hits, halves for a guarded place, 10000 = miss.
; arm at 0x022587F4, 0x3A4 bytes
; calls: BattleCalcDamage, BattleRollHit, BattleRollCritical, BattlePositionIsGuarded
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022587F4 f04f2de9
	sub      sp, sp, #0xc             ; 022587F8 0cd04de2
	mov      r6, r3                   ; 022587FC 0360a0e1
	mov      r3, #0                   ; 02258800 0030a0e3
	ldr      r5, [sp, #0x30]          ; 02258804 30509de5
	strh     r3, [r6, #8]             ; 02258808 b830c6e1
	strh     r3, [r6, #6]             ; 0225880C b630c6e1
	mov      r8, r1                   ; 02258810 0180a0e1
	strh     r3, [r6, #4]             ; 02258814 b430c6e1
	strh     r3, [r6, #2]             ; 02258818 b230c6e1
	strh     r3, [r6]                 ; 0225881C b030c6e1
	str      r3, [r5, #0x10]          ; 02258820 103085e5
	str      r3, [r5, #0xc]           ; 02258824 0c3085e5
	str      r3, [r5, #8]             ; 02258828 083085e5
	str      r3, [r5, #4]             ; 0225882C 043085e5
	mov      r1, r3                   ; 02258830 0310a0e1
	mov      fp, #1                   ; 02258834 01b0a0e3
	ldr      r4, [sp, #0x34]          ; 02258838 34409de5
	str      r1, [r5]                 ; 0225883C 001085e5
	str      r1, [r4, #0x10]          ; 02258840 101084e5
	str      r1, [r4, #0xc]           ; 02258844 0c1084e5
	str      r1, [r4, #8]             ; 02258848 081084e5
	str      r1, [r4, #4]             ; 0225884C 041084e5
	str      r0, [sp]                 ; 02258850 00008de5
	mov      r0, r3                   ; 02258854 0300a0e1
	str      r0, [r4]                 ; 02258858 000084e5
	ldr      r0, [pc, #0x324]         ; 0225885C 24039fe5
	mov      sb, fp                   ; 02258860 0b90a0e1
	cmp      r8, #6                   ; 02258864 060058e3
	ldr      r0, [r0]                 ; 02258868 000090e5
	movge    sb, r3                   ; 0225886C 0390a0a1
	mov      r7, r2                   ; 02258870 0270a0e1
	cmp      r0, #0                   ; 02258874 000050e3
	beq      .loc_02258884            ; 02258878 0100000a
	cmpne    sb, #0                   ; 0225887C 00005913
	beq      .loc_02258A08            ; 02258880 6000000a
.loc_02258884:
	ldr      r0, [pc, #0x300]         ; 02258884 00039fe5
	mov      sl, #0                   ; 02258888 00a0a0e3
	add      r0, r0, #1               ; 0225888C 010080e2
	str      r0, [sp, #4]             ; 02258890 04008de5
.loc_02258894:
	ldr      r0, [sp]                 ; 02258894 00009de5
	tst      r0, fp, lsl sl           ; 02258898 1b0a10e1
	beq      .loc_022589EC            ; 0225889C 5200000a
	cmp      sb, #1                   ; 022588A0 010059e3
	mov      r0, r8                   ; 022588A4 0800a0e1
	lsl      r2, sl, #1               ; 022588A8 8a20a0e1
	bne      .loc_022588D0            ; 022588AC 0700001a
	ldr      r1, [pc, #0x2d8]         ; 022588B0 d8129fe5
	ldrsh    r1, [r1, r2]             ; 022588B4 f21091e1
	mov      r2, r7                   ; 022588B8 0720a0e1
	bl       BattleCalcDamage         ; 022588BC ede2ffeb
	lsl      r1, sl, #1               ; 022588C0 8a10a0e1
	strh     r0, [r6, r1]             ; 022588C4 b10086e1
	ldr      r0, [pc, #0x2c0]         ; 022588C8 c0029fe5
	b        .loc_022588EC            ; 022588CC 060000ea
.loc_022588D0:
	ldr      r1, [pc, #0x2bc]         ; 022588D0 bc129fe5
	ldrsh    r1, [r1, r2]             ; 022588D4 f21091e1
	mov      r2, r7                   ; 022588D8 0720a0e1
	bl       BattleCalcDamage         ; 022588DC e5e2ffeb
	lsl      r1, sl, #1               ; 022588E0 8a10a0e1
	strh     r0, [r6, r1]             ; 022588E4 b10086e1
	ldr      r0, [pc, #0x2a4]         ; 022588E8 a4029fe5
.loc_022588EC:
	ldrsh    r1, [r0, r1]             ; 022588EC f11090e1
	mov      r0, r8                   ; 022588F0 0800a0e1
	mov      r2, r7                   ; 022588F4 0720a0e1
	bl       BattleRollHit            ; 022588F8 eae1ffeb
	str      r0, [r5, sl, lsl #2]     ; 022588FC 0a0185e7
	mov      r0, #0                   ; 02258900 0000a0e3
	str      r0, [r4, sl, lsl #2]     ; 02258904 0a0184e7
	mov      r0, r8                   ; 02258908 0800a0e1
	mov      r1, r7                   ; 0225890C 0710a0e1
	bl       BattleRollCritical       ; 02258910 9be3ffeb
	cmp      r0, #0                   ; 02258914 000050e3
	strne    fp, [r4, sl, lsl #2]     ; 02258918 0ab18417
	ldr      r0, [r4, sl, lsl #2]     ; 0225891C 0a0194e7
	cmp      r0, #1                   ; 02258920 010050e3
	lsleq    r1, sl, #1               ; 02258924 8a10a001
	ldrsheq  r0, [r6, r1]             ; 02258928 f1009601
	lsleq    r0, r0, #1               ; 0225892C 8000a001
	strheq   r0, [r6, r1]             ; 02258930 b1008601
	lsl      r1, sl, #1               ; 02258934 8a10a0e1
	ldrsh    r0, [r6, r1]             ; 02258938 f10096e1
	cmp      r0, #0                   ; 0225893C 000050e3
	beq      .loc_022589D0            ; 02258940 2200000a
	cmp      sb, #1                   ; 02258944 010059e3
	bne      .loc_02258980            ; 02258948 0c00001a
	ldr      r0, [pc, #0x23c]         ; 0225894C 3c029fe5
	ldrsh    r0, [r0, r1]             ; 02258950 f10090e1
	lsl      r0, r0, #0x18            ; 02258954 000ca0e1
	asr      r0, r0, #0x18            ; 02258958 400ca0e1
	bl       BattlePositionIsGuarded  ; 0225895C 28e1ffeb
	cmp      r0, #0                   ; 02258960 000050e3
	beq      .loc_022589AC            ; 02258964 1000000a
	lsl      r1, sl, #1               ; 02258968 8a10a0e1
	ldrsh    r0, [r6, r1]             ; 0225896C f10096e1
	add      r0, r0, r0, lsr #31      ; 02258970 a00f80e0
	asr      r0, r0, #1               ; 02258974 c000a0e1
	strh     r0, [r6, r1]             ; 02258978 b10086e1
	b        .loc_022589AC            ; 0225897C 0a0000ea
.loc_02258980:
	ldr      r0, [pc, #0x20c]         ; 02258980 0c029fe5
	ldrsh    r0, [r0, r1]             ; 02258984 f10090e1
	lsl      r0, r0, #0x18            ; 02258988 000ca0e1
	asr      r0, r0, #0x18            ; 0225898C 400ca0e1
	bl       BattlePositionIsGuarded  ; 02258990 1be1ffeb
	cmp      r0, #0                   ; 02258994 000050e3
	lslne    r1, sl, #1               ; 02258998 8a10a011
	ldrshne  r0, [r6, r1]             ; 0225899C f1009611
	addne    r0, r0, r0, lsr #31      ; 022589A0 a00f8010
	asrne    r0, r0, #1               ; 022589A4 c000a011
	strhne   r0, [r6, r1]             ; 022589A8 b1008611
.loc_022589AC:
	lsl      r1, sl, #1               ; 022589AC 8a10a0e1
	ldrsh    r0, [r6, r1]             ; 022589B0 f10096e1
	lsl      r2, sl, #1               ; 022589B4 8a20a0e1
	cmp      r0, #0                   ; 022589B8 000050e3
	strhle   fp, [r6, r1]             ; 022589BC b1b086d1
	ldrsh    r1, [r6, r2]             ; 022589C0 f21096e1
	ldr      r0, [pc, #0x1c0]         ; 022589C4 c0019fe5
	cmp      r1, r0                   ; 022589C8 000051e1
	strhge   r0, [r6, r2]             ; 022589CC b20086a1
.loc_022589D0:
	ldr      r0, [r5, sl, lsl #2]     ; 022589D0 0a0195e7
	cmp      r0, #0                   ; 022589D4 000050e3
	ldreq    r0, [sp, #4]             ; 022589D8 04009d05
	lsleq    r1, sl, #1               ; 022589DC 8a10a001
	strheq   r0, [r6, r1]             ; 022589E0 b1008601
	moveq    r0, #0                   ; 022589E4 0000a003
	streq    r0, [r4, sl, lsl #2]     ; 022589E8 0a018407
.loc_022589EC:
	add      r0, sl, #1               ; 022589EC 01008ae2
	lsl      r0, r0, #0x10            ; 022589F0 0008a0e1
	asr      sl, r0, #0x10            ; 022589F4 40a8a0e1
	cmp      sl, #5                   ; 022589F8 05005ae3
	blt      .loc_02258894            ; 022589FC a4ffffba
	add      sp, sp, #0xc             ; 02258A00 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02258A04 f08fbde8
.loc_02258A08:
	ldr      r0, [pc, #0x17c]         ; 02258A08 7c019fe5
	mov      sl, #4                   ; 02258A0C 04a0a0e3
	add      r0, r0, #1               ; 02258A10 010080e2
	str      r0, [sp, #8]             ; 02258A14 08008de5
.loc_02258A18:
	ldr      r0, [sp]                 ; 02258A18 00009de5
	tst      r0, fp, lsl sl           ; 02258A1C 1b0a10e1
	beq      .loc_02258B70            ; 02258A20 5200000a
	cmp      sb, #1                   ; 02258A24 010059e3
	mov      r0, r8                   ; 02258A28 0800a0e1
	lsl      r2, sl, #1               ; 02258A2C 8a20a0e1
	bne      .loc_02258A54            ; 02258A30 0700001a
	ldr      r1, [pc, #0x154]         ; 02258A34 54119fe5
	ldrsh    r1, [r1, r2]             ; 02258A38 f21091e1
	mov      r2, r7                   ; 02258A3C 0720a0e1
	bl       BattleCalcDamage         ; 02258A40 8ce2ffeb
	lsl      r1, sl, #1               ; 02258A44 8a10a0e1
	strh     r0, [r6, r1]             ; 02258A48 b10086e1
	ldr      r0, [pc, #0x13c]         ; 02258A4C 3c019fe5
	b        .loc_02258A70            ; 02258A50 060000ea
.loc_02258A54:
	ldr      r1, [pc, #0x138]         ; 02258A54 38119fe5
	ldrsh    r1, [r1, r2]             ; 02258A58 f21091e1
	mov      r2, r7                   ; 02258A5C 0720a0e1
	bl       BattleCalcDamage         ; 02258A60 84e2ffeb
	lsl      r1, sl, #1               ; 02258A64 8a10a0e1
	strh     r0, [r6, r1]             ; 02258A68 b10086e1
	ldr      r0, [pc, #0x120]         ; 02258A6C 20019fe5
.loc_02258A70:
	ldrsh    r1, [r0, r1]             ; 02258A70 f11090e1
	mov      r0, r8                   ; 02258A74 0800a0e1
	mov      r2, r7                   ; 02258A78 0720a0e1
	bl       BattleRollHit            ; 02258A7C 89e1ffeb
	str      r0, [r5, sl, lsl #2]     ; 02258A80 0a0185e7
	mov      r0, #0                   ; 02258A84 0000a0e3
	str      r0, [r4, sl, lsl #2]     ; 02258A88 0a0184e7
	mov      r0, r8                   ; 02258A8C 0800a0e1
	mov      r1, r7                   ; 02258A90 0710a0e1
	bl       BattleRollCritical       ; 02258A94 3ae3ffeb
	cmp      r0, #0                   ; 02258A98 000050e3
	strne    fp, [r4, sl, lsl #2]     ; 02258A9C 0ab18417
	ldr      r0, [r4, sl, lsl #2]     ; 02258AA0 0a0194e7
	cmp      r0, #1                   ; 02258AA4 010050e3
	lsleq    r1, sl, #1               ; 02258AA8 8a10a001
	ldrsheq  r0, [r6, r1]             ; 02258AAC f1009601
	lsleq    r0, r0, #1               ; 02258AB0 8000a001
	strheq   r0, [r6, r1]             ; 02258AB4 b1008601
	lsl      r1, sl, #1               ; 02258AB8 8a10a0e1
	ldrsh    r0, [r6, r1]             ; 02258ABC f10096e1
	cmp      r0, #0                   ; 02258AC0 000050e3
	beq      .loc_02258B54            ; 02258AC4 2200000a
	cmp      sb, #1                   ; 02258AC8 010059e3
	bne      .loc_02258B04            ; 02258ACC 0c00001a
	ldr      r0, [pc, #0xb8]          ; 02258AD0 b8009fe5
	ldrsh    r0, [r0, r1]             ; 02258AD4 f10090e1
	lsl      r0, r0, #0x18            ; 02258AD8 000ca0e1
	asr      r0, r0, #0x18            ; 02258ADC 400ca0e1
	bl       BattlePositionIsGuarded  ; 02258AE0 c7e0ffeb
	cmp      r0, #0                   ; 02258AE4 000050e3
	beq      .loc_02258B30            ; 02258AE8 1000000a
	lsl      r1, sl, #1               ; 02258AEC 8a10a0e1
	ldrsh    r0, [r6, r1]             ; 02258AF0 f10096e1
	add      r0, r0, r0, lsr #31      ; 02258AF4 a00f80e0
	asr      r0, r0, #1               ; 02258AF8 c000a0e1
	strh     r0, [r6, r1]             ; 02258AFC b10086e1
	b        .loc_02258B30            ; 02258B00 0a0000ea
.loc_02258B04:
	ldr      r0, [pc, #0x88]          ; 02258B04 88009fe5
	ldrsh    r0, [r0, r1]             ; 02258B08 f10090e1
	lsl      r0, r0, #0x18            ; 02258B0C 000ca0e1
	asr      r0, r0, #0x18            ; 02258B10 400ca0e1
	bl       BattlePositionIsGuarded  ; 02258B14 bae0ffeb
	cmp      r0, #0                   ; 02258B18 000050e3
	lslne    r1, sl, #1               ; 02258B1C 8a10a011
	ldrshne  r0, [r6, r1]             ; 02258B20 f1009611
	addne    r0, r0, r0, lsr #31      ; 02258B24 a00f8010
	asrne    r0, r0, #1               ; 02258B28 c000a011
	strhne   r0, [r6, r1]             ; 02258B2C b1008611
.loc_02258B30:
	lsl      r1, sl, #1               ; 02258B30 8a10a0e1
	ldrsh    r0, [r6, r1]             ; 02258B34 f10096e1
	lsl      r2, sl, #1               ; 02258B38 8a20a0e1
	cmp      r0, #0                   ; 02258B3C 000050e3
	strhle   fp, [r6, r1]             ; 02258B40 b1b086d1
	ldrsh    r1, [r6, r2]             ; 02258B44 f21096e1
	ldr      r0, [pc, #0x3c]          ; 02258B48 3c009fe5
	cmp      r1, r0                   ; 02258B4C 000051e1
	strhge   r0, [r6, r2]             ; 02258B50 b20086a1
.loc_02258B54:
	ldr      r0, [r5, sl, lsl #2]     ; 02258B54 0a0195e7
	cmp      r0, #0                   ; 02258B58 000050e3
	ldreq    r0, [sp, #8]             ; 02258B5C 08009d05
	lsleq    r1, sl, #1               ; 02258B60 8a10a001
	strheq   r0, [r6, r1]             ; 02258B64 b1008601
	moveq    r0, #0                   ; 02258B68 0000a003
	streq    r0, [r4, sl, lsl #2]     ; 02258B6C 0a018407
.loc_02258B70:
	sub      r0, sl, #1               ; 02258B70 01004ae2
	lsl      r0, r0, #0x10            ; 02258B74 0008a0e1
	asrs     sl, r0, #0x10            ; 02258B78 40a8b0e1
	bpl      .loc_02258A18            ; 02258B7C a5ffff5a
	add      sp, sp, #0xc             ; 02258B80 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02258B84 f08fbde8
	.word    0x0225FB10          ; 02258B88
	.word    0x0000270F          ; 02258B8C
	.word    0x0226087C          ; 02258B90
	.word    0x02260886          ; 02258B94


BattleActionEffect::
; battle_action_effect: turns one effect of a skill into battle steps.  Effect
; types: docs/skills.md.
; arm at 0x02258B98, 0x25C4 bytes
; calls: BattleGetTargets, BattleActionHit, BattleStepAdd, UnitRollCounter, SkillGetStunChance, BattleRandom, SkillGetKnockBackChance, MaskCountCommon ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02258B98 f04f2de9
	sub      sp, sp, #0xb4            ; 02258B9C b4d04de2
	mov      r8, r0                   ; 02258BA0 0080a0e1
	ldrsh    r0, [r8, #2]             ; 02258BA4 f200d8e1
	mov      r7, r1                   ; 02258BA8 0170a0e1
	mov      r6, r3                   ; 02258BAC 0360a0e1
	str      r2, [sp, #0x40]          ; 02258BB0 40208de5
	ldr      r5, [sp, #0xd8]          ; 02258BB4 d8509de5
	bl       SkillGetRecord           ; 02258BB8 1a4ff9eb
	mov      fp, #0                   ; 02258BBC 00b0a0e3
	str      r0, [sp, #0x1c]          ; 02258BC0 1c008de5
	mov      r4, fp                   ; 02258BC4 0b40a0e1
	add      r3, sp, #0x94            ; 02258BC8 94308de2
	add      r1, sp, #0x9e            ; 02258BCC 9e108de2
	add      ip, sp, #0x58            ; 02258BD0 58c08de2
.loc_02258BD4:
	add      r0, sp, #0x6c            ; 02258BD4 6c008de2
	lsl      sl, fp, #1               ; 02258BD8 8ba0a0e1
	str      r4, [r0, fp, lsl #2]     ; 02258BDC 0b4180e7
	add      r0, sp, #0x80            ; 02258BE0 80008de2
	strh     r4, [r3, sl]             ; 02258BE4 ba4083e1
	str      r4, [r0, fp, lsl #2]     ; 02258BE8 0b4180e7
	ldrsh    r2, [r3, sl]             ; 02258BEC fa2093e1
	add      r0, fp, #1               ; 02258BF0 01008be2
	lsl      r0, r0, #0x10            ; 02258BF4 0008a0e1
	str      r4, [ip, fp, lsl #2]     ; 02258BF8 0b418ce7
	asr      fp, r0, #0x10            ; 02258BFC 40b8a0e1
	add      r0, sp, #0xa8            ; 02258C00 a8008de2
	strh     r2, [r1, sl]             ; 02258C04 ba2081e1
	strh     r2, [r0, sl]             ; 02258C08 ba2080e1
	cmp      fp, #5                   ; 02258C0C 05005be3
	blt      .loc_02258BD4            ; 02258C10 efffffba
	cmp      r7, #0x10                ; 02258C14 100057e3
	addls    pc, pc, r7, lsl #2       ; 02258C18 07f18f90
	b        .loc_0225B124            ; 02258C1C 400900ea
.loc_02258C20:
	b        .loc_02258C64            ; 02258C20 0f0000ea
.loc_02258C24:
	b        .loc_0225983C            ; 02258C24 040300ea
.loc_02258C28:
	b        .loc_02259DA0            ; 02258C28 5c0400ea
.loc_02258C2C:
	b        .loc_0225A288            ; 02258C2C 950500ea
.loc_02258C30:
	b        .loc_0225A288            ; 02258C30 940500ea
.loc_02258C34:
	b        .loc_0225A288            ; 02258C34 930500ea
.loc_02258C38:
	b        .loc_0225A454            ; 02258C38 050600ea
.loc_02258C3C:
	b        .loc_0225A598            ; 02258C3C 550600ea
.loc_02258C40:
	b        .loc_0225A598            ; 02258C40 540600ea
.loc_02258C44:
	b        .loc_0225A598            ; 02258C44 530600ea
.loc_02258C48:
	b        .loc_0225A598            ; 02258C48 520600ea
.loc_02258C4C:
	b        .loc_0225A598            ; 02258C4C 510600ea
.loc_02258C50:
	b        .loc_0225AA0C            ; 02258C50 6d0700ea
.loc_02258C54:
	b        .loc_0225ABFC            ; 02258C54 e80700ea
.loc_02258C58:
	b        .loc_0225B054            ; 02258C58 fd0800ea
.loc_02258C5C:
	b        .loc_0225AD78            ; 02258C5C 450800ea
.loc_02258C60:
	b        .loc_0225AF88            ; 02258C60 c80800ea
.loc_02258C64:
	mov      r0, r5                   ; 02258C64 0500a0e1
	mov      r1, r4                   ; 02258C68 0410a0e1
	add      sl, sp, #0x80            ; 02258C6C 80a08de2
	mov      sb, #0                   ; 02258C70 0090a0e3
	bl       BattleGetTargets         ; 02258C74 deddffeb
	add      r1, sp, #0x80            ; 02258C78 80108de2
	str      r1, [sp]                 ; 02258C7C 00108de5
	add      r1, sp, #0x6c            ; 02258C80 6c108de2
	str      r1, [sp, #4]             ; 02258C84 04108de5
	ldrb     r1, [r8, #0xb]           ; 02258C88 0b10d8e5
	add      r3, sp, #0xa8            ; 02258C8C a8308de2
	str      r1, [sp, #8]             ; 02258C90 08108de5
	ldrb     r6, [r8, #6]             ; 02258C94 0660d8e5
	ldrsh    r1, [r8, #4]             ; 02258C98 f410d8e1
	ldrsh    r2, [r8, #2]             ; 02258C9C f220d8e1
	and      r0, r0, r6               ; 02258CA0 060000e0
	and      r0, r0, #0xff            ; 02258CA4 ff0000e2
	bl       BattleActionHit          ; 02258CA8 d1feffeb
	ldr      r6, [pc, #0xe4c]         ; 02258CAC 4c6e9fe5
	ldr      r1, [pc, #0xe4c]         ; 02258CB0 4c1e9fe5
	mov      r2, r4                   ; 02258CB4 0420a0e1
.loc_02258CB8:
	ldr      r0, [sl, r2, lsl #2]     ; 02258CB8 02019ae7
	add      r7, sp, #0x6c            ; 02258CBC 6c708de2
	cmp      r0, #0                   ; 02258CC0 000050e3
	add      r0, r2, #1               ; 02258CC4 010082e2
	lsl      r0, r0, #0x10            ; 02258CC8 0008a0e1
	streq    sb, [r1, r2, lsl #2]     ; 02258CCC 02918107
	asr      r2, r0, #0x10            ; 02258CD0 4028a0e1
	cmp      r2, #5                   ; 02258CD4 050052e3
	blt      .loc_02258CB8            ; 02258CD8 f6ffffba
	cmp      r5, #0                   ; 02258CDC 000055e3
	beq      .loc_02259194            ; 02258CE0 2b01000a
	ldrsh    r2, [sp, #0xb0]          ; 02258CE4 f02bdde1
	cmp      r2, #0                   ; 02258CE8 000052e3
	ldrsheq  r0, [sp, #0xae]          ; 02258CEC fe0add01
	cmpeq    r0, #0                   ; 02258CF0 00005003
	ldrsheq  r0, [sp, #0xac]          ; 02258CF4 fc0add01
	cmpeq    r0, #0                   ; 02258CF8 00005003
	ldrsheq  r0, [sp, #0xa8]          ; 02258CFC f80add01
	cmpeq    r0, #0                   ; 02258D00 00005003
	ldrsheq  r0, [sp, #0xaa]          ; 02258D04 fa0add01
	cmpeq    r0, #0                   ; 02258D08 00005003
	beq      .loc_02258D38            ; 02258D0C 0900000a
	ldrsh    r3, [sp, #0xac]          ; 02258D10 fc3adde1
	mov      r0, #5                   ; 02258D14 0500a0e3
	mov      r1, #0                   ; 02258D18 0010a0e3
	str      r3, [sp]                 ; 02258D1C 00308de5
	ldrsh    r3, [sp, #0xae]          ; 02258D20 fe3adde1
	str      r3, [sp, #4]             ; 02258D24 04308de5
	str      r2, [sp, #8]             ; 02258D28 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 02258D2C f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 02258D30 fa3adde1
	bl       BattleStepAdd            ; 02258D34 2ffaffeb
.loc_02258D38:
	ldr      r0, [sp, #0x7c]          ; 02258D38 7c009de5
	mov      r1, #0xa                 ; 02258D3C 0a10a0e3
	cmp      r0, #0                   ; 02258D40 000050e3
	ldreq    r0, [sp, #0x78]          ; 02258D44 78009d05
	ldr      r2, [pc, #0xdb8]         ; 02258D48 b82d9fe5
	cmpeq    r0, #0                   ; 02258D4C 00005003
	ldreq    r0, [sp, #0x74]          ; 02258D50 74009d05
	cmpeq    r0, #0                   ; 02258D54 00005003
	ldreq    r0, [sp, #0x6c]          ; 02258D58 6c009d05
	cmpeq    r0, #0                   ; 02258D5C 00005003
	bne      .loc_02258D70            ; 02258D60 0200001a
	ldr      r0, [sp, #0x70]          ; 02258D64 70009de5
	cmp      r0, #0                   ; 02258D68 000050e3
	beq      .loc_02258DC8            ; 02258D6C 1500000a
.loc_02258D70:
	ldr      r0, [r6, #0xc]           ; 02258D70 0c0096e5
	strh     r1, [r0]                 ; 02258D74 b010c0e1
	mov      r0, #0                   ; 02258D78 0000a0e3
.loc_02258D7C:
	ldr      r1, [r6, #0xc]           ; 02258D7C 0c1096e5
	add      r1, r1, r0, lsl #1       ; 02258D80 801081e0
	strh     sb, [r1, #2]             ; 02258D84 b290c1e1
	ldr      r1, [r7, r0, lsl #2]     ; 02258D88 001197e7
	cmp      r1, #0                   ; 02258D8C 000051e3
	ldrne    r1, [r6, #0xc]           ; 02258D90 0c109615
	addne    r1, r1, r0, lsl #1       ; 02258D94 80108110
	add      r0, r0, #1               ; 02258D98 010080e2
	lsl      r0, r0, #0x10            ; 02258D9C 0008a0e1
	strhne   r2, [r1, #2]             ; 02258DA0 b220c111
	asr      r0, r0, #0x10            ; 02258DA4 4008a0e1
	cmp      r0, #5                   ; 02258DA8 050050e3
	ldr      r1, [pc, #0xd4c]         ; 02258DAC 4c1d9fe5
	blt      .loc_02258D7C            ; 02258DB0 f1ffffba
	ldr      r0, [r1, #0xc]           ; 02258DB4 0c0091e5
	strh     sb, [r0, #0xc]           ; 02258DB8 bc90c0e1
	ldr      r0, [r1, #0xc]           ; 02258DBC 0c0091e5
	add      r0, r0, #0x10            ; 02258DC0 100080e2
	str      r0, [r1, #0xc]           ; 02258DC4 0c0081e5
.loc_02258DC8:
	ldrsh    r0, [sp, #0xac]          ; 02258DC8 fc0adde1
	mov      sl, #0                   ; 02258DCC 00a0a0e3
	mov      r1, sl                   ; 02258DD0 0a10a0e1
	str      r0, [sp]                 ; 02258DD4 00008de5
	ldrsh    r2, [sp, #0xae]          ; 02258DD8 fe2adde1
	mov      r0, #6                   ; 02258DDC 0600a0e3
	add      sb, sp, #0xa8            ; 02258DE0 a8908de2
	str      r2, [sp, #4]             ; 02258DE4 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 02258DE8 f02bdde1
	str      r2, [sp, #8]             ; 02258DEC 08208de5
	str      sl, [sp, #0xc]           ; 02258DF0 0ca08de5
	ldrsh    r2, [sp, #0xa8]          ; 02258DF4 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 02258DF8 fa3adde1
	bl       BattleStepAdd            ; 02258DFC fdf9ffeb
	mov      r1, sl                   ; 02258E00 0a10a0e1
	mov      r0, #0x18                ; 02258E04 1800a0e3
	bl       BattleStepAdd            ; 02258E08 faf9ffeb
	mov      r1, sl                   ; 02258E0C 0a10a0e1
	mov      r0, #0xc                 ; 02258E10 0c00a0e3
	bl       BattleStepAdd            ; 02258E14 f7f9ffeb
	ldr      r0, [pc, #0xcec]         ; 02258E18 ec0c9fe5
	ldr      r7, [pc, #0xcec]         ; 02258E1C ec7c9fe5
	ldr      fp, [pc, #0xcec]         ; 02258E20 ecbc9fe5
	strh     sl, [sp, #0x9a]          ; 02258E24 baa9cde1
	strh     sl, [sp, #0x98]          ; 02258E28 b8a9cde1
	strh     sl, [sp, #0xa4]          ; 02258E2C b4aacde1
	strh     sl, [sp, #0x96]          ; 02258E30 b6a9cde1
	strh     sl, [sp, #0x94]          ; 02258E34 b4a9cde1
	strh     sl, [sp, #0x9c]          ; 02258E38 bca9cde1
	strh     sl, [sp, #0xa6]          ; 02258E3C b6aacde1
	strh     sl, [sp, #0xa2]          ; 02258E40 b2aacde1
	strh     sl, [sp, #0xa0]          ; 02258E44 b0aacde1
	strh     sl, [sp, #0x9e]          ; 02258E48 bea9cde1
	str      sl, [sp, #0x68]          ; 02258E4C 68a08de5
	str      sl, [sp, #0x64]          ; 02258E50 64a08de5
	str      sl, [sp, #0x60]          ; 02258E54 60a08de5
	str      sl, [sp, #0x5c]          ; 02258E58 5ca08de5
	str      sl, [sp, #0x58]          ; 02258E5C 58a08de5
	sub      r6, r0, #4               ; 02258E60 046040e2
.loc_02258E64:
	lsl      r0, sl, #1               ; 02258E64 8a00a0e1
	ldrsh    r2, [sb, r0]             ; 02258E68 f02099e1
	cmp      r2, #0                   ; 02258E6C 000052e3
	ble      .loc_02258ED0            ; 02258E70 160000da
	cmp      r2, r6                   ; 02258E74 060052e1
	bge      .loc_02258ED0            ; 02258E78 140000aa
	ldrsh    r1, [fp, r0]             ; 02258E7C f0109be1
	mov      r0, #0x114               ; 02258E80 450fa0e3
	smlabb   r1, r1, r0, r7           ; 02258E84 817001e1
	ldr      r0, [r1, #0x34]          ; 02258E88 340091e5
	subs     r0, r0, r2               ; 02258E8C 020050e0
	bmi      .loc_02258ED0            ; 02258E90 0e00004a
	ldrsb    r0, [r1, #0x79]          ; 02258E94 d907d1e1
	cmp      r0, #0                   ; 02258E98 000050e3
	beq      .loc_02258ED0            ; 02258E9C 0b00000a
	bl       UnitRollCounter          ; 02258EA0 cde3ffeb
	cmp      r0, #1                   ; 02258EA4 010050e3
	bne      .loc_02258ED0            ; 02258EA8 0800001a
	ldr      r1, [pc, #0xc58]         ; 02258EAC 581c9fe5
	lsl      r2, sl, #1               ; 02258EB0 8a20a0e1
	add      r0, sp, #0x94            ; 02258EB4 94008de2
	strh     r1, [r0, r2]             ; 02258EB8 b21080e1
	ldrsh    r2, [sb, r2]             ; 02258EBC f22099e1
	mov      r1, #1                   ; 02258EC0 0110a0e3
	add      r0, sp, #0x44            ; 02258EC4 44008de2
	str      r1, [r0, sl, lsl #2]     ; 02258EC8 0a1180e7
	add      r4, r4, r2               ; 02258ECC 024084e0
.loc_02258ED0:
	add      r0, sl, #1               ; 02258ED0 01008ae2
	lsl      r0, r0, #0x10            ; 02258ED4 0008a0e1
	asr      sl, r0, #0x10            ; 02258ED8 40a8a0e1
	cmp      sl, #5                   ; 02258EDC 05005ae3
	blt      .loc_02258E64            ; 02258EE0 dfffffba
	cmp      r4, #0                   ; 02258EE4 000054e3
	add      r6, sp, #0x9e            ; 02258EE8 9e608de2
	mvn      sb, #0                   ; 02258EEC 0090e0e3
	mov      r7, #0x114               ; 02258EF0 457fa0e3
	mov      fp, #1                   ; 02258EF4 01b0a0e3
	beq      .loc_02258FF8            ; 02258EF8 3e00000a
	ldrsh    r2, [sp, #0x98]          ; 02258EFC f829dde1
	ldrsh    r1, [sp, #0x9a]          ; 02258F00 fa19dde1
	ldrsh    r0, [sp, #0x9c]          ; 02258F04 fc09dde1
	str      r2, [sp]                 ; 02258F08 00208de5
	str      r1, [sp, #4]             ; 02258F0C 04108de5
	str      r0, [sp, #8]             ; 02258F10 08008de5
	ldrsh    r2, [sp, #0x94]          ; 02258F14 f429dde1
	ldrsh    r3, [sp, #0x96]          ; 02258F18 f639dde1
	mov      r1, #0                   ; 02258F1C 0010a0e3
	mov      r0, #9                   ; 02258F20 0900a0e3
	str      sb, [sp, #0xc]           ; 02258F24 0c908de5
	bl       BattleStepAdd            ; 02258F28 b2f9ffeb
	mov      r1, #0                   ; 02258F2C 0010a0e3
	mov      r2, fp                   ; 02258F30 0b20a0e1
	mov      r0, #0x10                ; 02258F34 1000a0e3
	bl       BattleStepAdd            ; 02258F38 aef9ffeb
	ldrsh    r0, [r8, #4]             ; 02258F3C f400d8e1
	ldr      r1, [pc, #0xbd0]         ; 02258F40 d01b9fe5
	smulbb   r2, r0, r7               ; 02258F44 800762e1
	mov      r0, r4                   ; 02258F48 0400a0e1
	ldrb     r4, [r1, r2]             ; 02258F4C 0240d1e7
	bl       FloatFromS32             ; 02258F50 562bf7eb
	mov      r1, r0                   ; 02258F54 0010a0e1
	ldr      r0, [pc, #0xbbc]         ; 02258F58 bc0b9fe5
	bl       FloatMul                 ; 02258F5C dd2df7eb
	bl       FloatToS32               ; 02258F60 fc2cf7eb
	lsl      r1, r4, #1               ; 02258F64 8410a0e1
	strh     r0, [r6, r1]             ; 02258F68 b10086e1
	ldrsh    r0, [r6, r1]             ; 02258F6C f10096e1
	add      r2, sp, #0x9e            ; 02258F70 9e208de2
	lsl      r3, r4, #1               ; 02258F74 8430a0e1
	cmp      r0, #0                   ; 02258F78 000050e3
	strhle   fp, [r6, r1]             ; 02258F7C b1b086d1
	ldrsh    r1, [r2, r3]             ; 02258F80 f31092e1
	ldr      r0, [pc, #0xb94]         ; 02258F84 940b9fe5
	cmp      r1, r0                   ; 02258F88 000051e1
	strhgt   r0, [r2, r3]             ; 02258F8C b30082c1
	ldrsh    r7, [sp, #0xa2]          ; 02258F90 f27adde1
	ldrsh    sb, [sp, #0xa0]          ; 02258F94 f09adde1
	ldrsh    sl, [sp, #0x9e]          ; 02258F98 fea9dde1
	ldrsh    r6, [sp, #0xa4]          ; 02258F9C f46adde1
	str      r7, [sp]                 ; 02258FA0 00708de5
	ldrsh    r4, [sp, #0xa6]          ; 02258FA4 f64adde1
	str      r6, [sp, #4]             ; 02258FA8 04608de5
	mov      r1, #0                   ; 02258FAC 0010a0e3
	mov      r2, sl                   ; 02258FB0 0a20a0e1
	mov      r3, sb                   ; 02258FB4 0930a0e1
	str      r4, [sp, #8]             ; 02258FB8 08408de5
	mov      r0, #0x11                ; 02258FBC 1100a0e3
	bl       BattleStepAdd            ; 02258FC0 8cf9ffeb
	str      r7, [sp]                 ; 02258FC4 00708de5
	str      r6, [sp, #4]             ; 02258FC8 04608de5
	str      r4, [sp, #8]             ; 02258FCC 08408de5
	mov      r1, #0                   ; 02258FD0 0010a0e3
	mov      r2, sl                   ; 02258FD4 0a20a0e1
	mov      r3, sb                   ; 02258FD8 0930a0e1
	mov      r0, #0x12                ; 02258FDC 1200a0e3
	str      fp, [sp, #0xc]           ; 02258FE0 0cb08de5
	bl       BattleStepAdd            ; 02258FE4 83f9ffeb
	mov      r1, #0                   ; 02258FE8 0010a0e3
	mov      r2, r1                   ; 02258FEC 0120a0e1
	mov      r0, #0x10                ; 02258FF0 1000a0e3
	bl       BattleStepAdd            ; 02258FF4 7ff9ffeb
.loc_02258FF8:
	ldrsh    r0, [r8, #2]             ; 02258FF8 f200d8e1
	mov      sl, #0                   ; 02258FFC 00a0a0e3
	strh     sl, [sp, #0x9c]          ; 02259000 bca9cde1
	strh     sl, [sp, #0x9a]          ; 02259004 baa9cde1
	strh     sl, [sp, #0x98]          ; 02259008 b8a9cde1
	strh     sl, [sp, #0x96]          ; 0225900C b6a9cde1
	strh     sl, [sp, #0x94]          ; 02259010 b4a9cde1
	bl       SkillGetStunChance       ; 02259014 5397ffeb
	cmp      r0, #0                   ; 02259018 000050e3
	ble      .loc_0225B124            ; 0225901C 400800da
	ldr      r7, [pc, #0xaec]         ; 02259020 ec7a9fe5
	ldr      r6, [pc, #0xae4]         ; 02259024 e46a9fe5
	ldr      fp, [pc, #0xaf4]         ; 02259028 f4ba9fe5
.loc_0225902C:
	ldr      r0, [pc, #0xaf4]         ; 0225902C f40a9fe5
	mov      sb, sl                   ; 02259030 0a90a0e1
	ldr      r0, [r0]                 ; 02259034 000090e5
	cmp      r0, #0                   ; 02259038 000050e3
	beq      .loc_02259050            ; 0225903C 0300000a
	cmp      r5, #0                   ; 02259040 000055e3
	rsbeq    r0, sl, #4               ; 02259044 04006a02
	lsleq    r0, r0, #0x10            ; 02259048 0008a001
	asreq    sb, r0, #0x10            ; 0225904C 4098a001
.loc_02259050:
	lsl      r1, sb, #1               ; 02259050 8910a0e1
	add      r0, sp, #0xa8            ; 02259054 a8008de2
	ldrsh    r0, [r0, r1]             ; 02259058 f10090e1
	cmp      r0, #0                   ; 0225905C 000050e3
	addne    r0, sp, #0x80            ; 02259060 80008d12
	ldrne    r0, [r0, sb, lsl #2]     ; 02259064 09019017
	cmpne    r0, #0                   ; 02259068 00005013
	beq      .loc_022590F4            ; 0225906C 2000000a
	ldrsh    r0, [r8, #2]             ; 02259070 f200d8e1
	bl       SkillGetStunChance       ; 02259074 3b97ffeb
	lsl      r1, sb, #1               ; 02259078 8910a0e1
	ldrsh    r2, [r7, r1]             ; 0225907C f12097e1
	mov      r1, #0x114               ; 02259080 451fa0e3
	smlabb   r1, r2, r1, r6           ; 02259084 826101e1
	ldrsh    r1, [r1, #0xde]          ; 02259088 fe1dd1e1
	cmp      r1, #0x64                ; 0225908C 640051e3
	movge    r0, #0                   ; 02259090 0000a0a3
	rsb      r1, r1, #0x64            ; 02259094 641061e2
	mul      r1, r0, r1               ; 02259098 900101e0
	smull    r0, r2, fp, r1           ; 0225909C 9b01c2e0
	lsr      r0, r1, #0x1f            ; 022590A0 a10fa0e1
	add      r2, r0, r2, asr #5       ; 022590A4 c22280e0
	lsl      r4, r2, #0x10            ; 022590A8 0248a0e1
	bl       BattleRandom             ; 022590AC d5daffeb
	smull    r1, r2, fp, r0           ; 022590B0 9b10c2e0
	lsr      r1, r0, #0x1f            ; 022590B4 a01fa0e1
	add      r2, r1, r2, asr #5       ; 022590B8 c22281e0
	mov      r1, #0x64                ; 022590BC 6410a0e3
	smull    r2, r3, r1, r2           ; 022590C0 9122c3e0
	sub      r2, r0, r2               ; 022590C4 022040e0
	cmp      r2, r4, asr #16          ; 022590C8 440852e1
	bge      .loc_022590F4            ; 022590CC 080000aa
	lsl      r2, sb, #1               ; 022590D0 8920a0e1
	ldrsh    r1, [r7, r2]             ; 022590D4 f21097e1
	mov      r0, #0x114               ; 022590D8 450fa0e3
	smlabb   r0, r1, r0, r6           ; 022590DC 816000e1
	ldrsb    r0, [r0, #0x78]          ; 022590E0 d807d0e1
	cmp      r0, #0                   ; 022590E4 000050e3
	ldreq    r1, [pc, #0xa3c]         ; 022590E8 3c1a9f05
	addeq    r0, sp, #0x94            ; 022590EC 94008d02
	strheq   r1, [r0, r2]             ; 022590F0 b2108001
.loc_022590F4:
	add      r0, sl, #1               ; 022590F4 01008ae2
	lsl      r0, r0, #0x10            ; 022590F8 0008a0e1
	asr      sl, r0, #0x10            ; 022590FC 40a8a0e1
	cmp      sl, #5                   ; 02259100 05005ae3
	blt      .loc_0225902C            ; 02259104 c8ffffba
	ldrsh    r4, [sp, #0x9c]          ; 02259108 fc49dde1
	mov      r5, #0                   ; 0225910C 0050a0e3
	cmp      r4, #0                   ; 02259110 000054e3
	ldrsheq  r0, [sp, #0x9a]          ; 02259114 fa09dd01
	cmpeq    r0, #0                   ; 02259118 00005003
	ldrsheq  r0, [sp, #0x98]          ; 0225911C f809dd01
	cmpeq    r0, #0                   ; 02259120 00005003
	ldrsheq  r0, [sp, #0x94]          ; 02259124 f409dd01
	cmpeq    r0, #0                   ; 02259128 00005003
	bne      .loc_0225913C            ; 0225912C 0200001a
	ldrsh    r0, [sp, #0x96]          ; 02259130 f609dde1
	cmp      r0, #0                   ; 02259134 000050e3
	beq      .loc_0225B124            ; 02259138 f907000a
.loc_0225913C:
	ldrsh    r7, [sp, #0x98]          ; 0225913C f879dde1
	ldrsh    r6, [sp, #0x9a]          ; 02259140 fa69dde1
	ldrsh    r8, [sp, #0x96]          ; 02259144 f689dde1
	ldrsh    sb, [sp, #0x94]          ; 02259148 f499dde1
	str      r7, [sp]                 ; 0225914C 00708de5
	str      r6, [sp, #4]             ; 02259150 04608de5
	mov      r1, r5                   ; 02259154 0510a0e1
	mov      r2, sb                   ; 02259158 0920a0e1
	mov      r3, r8                   ; 0225915C 0830a0e1
	str      r4, [sp, #8]             ; 02259160 08408de5
	mov      r0, #5                   ; 02259164 0500a0e3
	bl       BattleStepAdd            ; 02259168 22f9ffeb
	str      r7, [sp]                 ; 0225916C 00708de5
	str      r6, [sp, #4]             ; 02259170 04608de5
	str      r4, [sp, #8]             ; 02259174 08408de5
	sub      r4, r5, #1               ; 02259178 014045e2
	mov      r1, r5                   ; 0225917C 0510a0e1
	mov      r2, sb                   ; 02259180 0920a0e1
	mov      r3, r8                   ; 02259184 0830a0e1
	mov      r0, #0xa                 ; 02259188 0a00a0e3
	str      r4, [sp, #0xc]           ; 0225918C 0c408de5
	b        .loc_0225A284            ; 02259190 3b0400ea
.loc_02259194:
	ldrsh    r2, [sp, #0xb0]          ; 02259194 f02bdde1
	cmp      r2, #0                   ; 02259198 000052e3
	ldrsheq  r0, [sp, #0xae]          ; 0225919C fe0add01
	cmpeq    r0, #0                   ; 022591A0 00005003
	ldrsheq  r0, [sp, #0xac]          ; 022591A4 fc0add01
	cmpeq    r0, #0                   ; 022591A8 00005003
	ldrsheq  r0, [sp, #0xa8]          ; 022591AC f80add01
	cmpeq    r0, #0                   ; 022591B0 00005003
	ldrsheq  r0, [sp, #0xaa]          ; 022591B4 fa0add01
	cmpeq    r0, #0                   ; 022591B8 00005003
	beq      .loc_022591E8            ; 022591BC 0900000a
	ldrsh    r3, [sp, #0xac]          ; 022591C0 fc3adde1
	mov      r0, #0x11                ; 022591C4 1100a0e3
	mov      r1, #0                   ; 022591C8 0010a0e3
	str      r3, [sp]                 ; 022591CC 00308de5
	ldrsh    r3, [sp, #0xae]          ; 022591D0 fe3adde1
	str      r3, [sp, #4]             ; 022591D4 04308de5
	str      r2, [sp, #8]             ; 022591D8 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 022591DC f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 022591E0 fa3adde1
	bl       BattleStepAdd            ; 022591E4 03f9ffeb
.loc_022591E8:
	ldr      r0, [sp, #0x7c]          ; 022591E8 7c009de5
	ldr      r2, [pc, #0x914]         ; 022591EC 14299fe5
	cmp      r0, #0                   ; 022591F0 000050e3
	ldreq    r0, [sp, #0x78]          ; 022591F4 78009d05
	mov      r1, #0x16                ; 022591F8 1610a0e3
	cmpeq    r0, #0                   ; 022591FC 00005003
	ldreq    r0, [sp, #0x74]          ; 02259200 74009d05
	cmpeq    r0, #0                   ; 02259204 00005003
	ldreq    r0, [sp, #0x6c]          ; 02259208 6c009d05
	cmpeq    r0, #0                   ; 0225920C 00005003
	bne      .loc_02259220            ; 02259210 0200001a
	ldr      r0, [sp, #0x70]          ; 02259214 70009de5
	cmp      r0, #0                   ; 02259218 000050e3
	beq      .loc_02259278            ; 0225921C 1500000a
.loc_02259220:
	ldr      r0, [r6, #0xc]           ; 02259220 0c0096e5
	strh     r1, [r0]                 ; 02259224 b010c0e1
	mov      r0, #0                   ; 02259228 0000a0e3
.loc_0225922C:
	ldr      r1, [r6, #0xc]           ; 0225922C 0c1096e5
	add      r1, r1, r0, lsl #1       ; 02259230 801081e0
	strh     sb, [r1, #2]             ; 02259234 b290c1e1
	ldr      r1, [r7, r0, lsl #2]     ; 02259238 001197e7
	cmp      r1, #0                   ; 0225923C 000051e3
	ldrne    r1, [r6, #0xc]           ; 02259240 0c109615
	addne    r1, r1, r0, lsl #1       ; 02259244 80108110
	add      r0, r0, #1               ; 02259248 010080e2
	lsl      r0, r0, #0x10            ; 0225924C 0008a0e1
	strhne   r2, [r1, #2]             ; 02259250 b220c111
	asr      r0, r0, #0x10            ; 02259254 4008a0e1
	cmp      r0, #5                   ; 02259258 050050e3
	ldr      r1, [pc, #0x89c]         ; 0225925C 9c189fe5
	blt      .loc_0225922C            ; 02259260 f1ffffba
	ldr      r0, [r1, #0xc]           ; 02259264 0c0091e5
	strh     sb, [r0, #0xc]           ; 02259268 bc90c0e1
	ldr      r0, [r1, #0xc]           ; 0225926C 0c0091e5
	add      r0, r0, #0x10            ; 02259270 100080e2
	str      r0, [r1, #0xc]           ; 02259274 0c0081e5
.loc_02259278:
	ldrsh    r0, [sp, #0xac]          ; 02259278 fc0adde1
	mov      sb, #0                   ; 0225927C 0090a0e3
	mov      r1, sb                   ; 02259280 0910a0e1
	str      r0, [sp]                 ; 02259284 00008de5
	ldrsh    r2, [sp, #0xae]          ; 02259288 fe2adde1
	mov      r0, #0x12                ; 0225928C 1200a0e3
	add      r7, sp, #0xa8            ; 02259290 a8708de2
	str      r2, [sp, #4]             ; 02259294 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 02259298 f02bdde1
	str      r2, [sp, #8]             ; 0225929C 08208de5
	str      sb, [sp, #0xc]           ; 022592A0 0c908de5
	ldrsh    r2, [sp, #0xa8]          ; 022592A4 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 022592A8 fa3adde1
	bl       BattleStepAdd            ; 022592AC d1f8ffeb
	mov      r1, sb                   ; 022592B0 0910a0e1
	mov      r0, #0x18                ; 022592B4 1800a0e3
	bl       BattleStepAdd            ; 022592B8 cef8ffeb
	mov      r1, sb                   ; 022592BC 0910a0e1
	mov      r0, #0xc                 ; 022592C0 0c00a0e3
	bl       BattleStepAdd            ; 022592C4 cbf8ffeb
	ldr      r0, [pc, #0x83c]         ; 022592C8 3c089fe5
	ldr      fp, [pc, #0x83c]         ; 022592CC 3cb89fe5
	strh     sb, [sp, #0x9a]          ; 022592D0 ba99cde1
	strh     sb, [sp, #0x98]          ; 022592D4 b899cde1
	strh     sb, [sp, #0xa4]          ; 022592D8 b49acde1
	strh     sb, [sp, #0x96]          ; 022592DC b699cde1
	strh     sb, [sp, #0x94]          ; 022592E0 b499cde1
	strh     sb, [sp, #0x9c]          ; 022592E4 bc99cde1
	strh     sb, [sp, #0xa6]          ; 022592E8 b69acde1
	strh     sb, [sp, #0xa2]          ; 022592EC b29acde1
	strh     sb, [sp, #0xa0]          ; 022592F0 b09acde1
	strh     sb, [sp, #0x9e]          ; 022592F4 be99cde1
	str      sb, [sp, #0x68]          ; 022592F8 68908de5
	str      sb, [sp, #0x64]          ; 022592FC 64908de5
	str      sb, [sp, #0x60]          ; 02259300 60908de5
	str      sb, [sp, #0x5c]          ; 02259304 5c908de5
	str      sb, [sp, #0x58]          ; 02259308 58908de5
	sub      r6, r0, #4               ; 0225930C 046040e2
.loc_02259310:
	ldr      r0, [pc, #0x810]         ; 02259310 10089fe5
	mov      sl, sb                   ; 02259314 09a0a0e1
	ldr      r0, [r0]                 ; 02259318 000090e5
	cmp      r0, #0                   ; 0225931C 000050e3
	beq      .loc_02259334            ; 02259320 0300000a
	cmp      r5, #0                   ; 02259324 000055e3
	rsbeq    r0, sb, #4               ; 02259328 04006902
	lsleq    r0, r0, #0x10            ; 0225932C 0008a001
	asreq    sl, r0, #0x10            ; 02259330 40a8a001
.loc_02259334:
	lsl      r2, sl, #1               ; 02259334 8a20a0e1
	ldrsh    r0, [r7, r2]             ; 02259338 f20097e1
	cmp      r0, #0                   ; 0225933C 000050e3
	ble      .loc_022593A4            ; 02259340 170000da
	cmp      r0, r6                   ; 02259344 060050e1
	bge      .loc_022593A4            ; 02259348 150000aa
	ldr      r1, [pc, #0x7dc]         ; 0225934C dc179fe5
	ldrsh    r2, [r1, r2]             ; 02259350 f22091e1
	mov      r1, #0x114               ; 02259354 451fa0e3
	smlabb   r2, r2, r1, fp           ; 02259358 82b102e1
	ldr      r1, [r2, #0x34]          ; 0225935C 341092e5
	subs     r0, r1, r0               ; 02259360 000051e0
	bmi      .loc_022593A4            ; 02259364 0e00004a
	ldrsb    r0, [r2, #0x79]          ; 02259368 d907d2e1
	cmp      r0, #0                   ; 0225936C 000050e3
	beq      .loc_022593A4            ; 02259370 0b00000a
	bl       UnitRollCounter          ; 02259374 98e2ffeb
	cmp      r0, #1                   ; 02259378 010050e3
	bne      .loc_022593A4            ; 0225937C 0800001a
	mov      r1, #1                   ; 02259380 0110a0e3
	add      r0, sp, #0x58            ; 02259384 58008de2
	str      r1, [r0, sl, lsl #2]     ; 02259388 0a1180e7
	ldr      r1, [pc, #0x778]         ; 0225938C 78179fe5
	lsl      r2, sl, #1               ; 02259390 8a20a0e1
	add      r0, sp, #0x94            ; 02259394 94008de2
	strh     r1, [r0, r2]             ; 02259398 b21080e1
	ldrsh    r0, [r7, r2]             ; 0225939C f20097e1
	add      r4, r4, r0               ; 022593A0 004084e0
.loc_022593A4:
	add      r0, sb, #1               ; 022593A4 010089e2
	lsl      r0, r0, #0x10            ; 022593A8 0008a0e1
	asr      sb, r0, #0x10            ; 022593AC 4098a0e1
	cmp      sb, #5                   ; 022593B0 050059e3
	blt      .loc_02259310            ; 022593B4 d5ffffba
	cmp      r4, #0                   ; 022593B8 000054e3
	mvn      r6, #0                   ; 022593BC 0060e0e3
	mov      fp, #0                   ; 022593C0 00b0a0e3
	beq      .loc_022594D4            ; 022593C4 4200000a
	ldrsh    r2, [sp, #0x98]          ; 022593C8 f829dde1
	ldrsh    r1, [sp, #0x9a]          ; 022593CC fa19dde1
	ldrsh    r0, [sp, #0x9c]          ; 022593D0 fc09dde1
	str      r2, [sp]                 ; 022593D4 00208de5
	str      r1, [sp, #4]             ; 022593D8 04108de5
	str      r0, [sp, #8]             ; 022593DC 08008de5
	ldrsh    r2, [sp, #0x94]          ; 022593E0 f429dde1
	ldrsh    r3, [sp, #0x96]          ; 022593E4 f639dde1
	mov      r1, fp                   ; 022593E8 0b10a0e1
	mov      r0, #0x15                ; 022593EC 1500a0e3
	str      r6, [sp, #0xc]           ; 022593F0 0c608de5
	bl       BattleStepAdd            ; 022593F4 7ff8ffeb
	mov      r1, fp                   ; 022593F8 0b10a0e1
	mov      r0, #4                   ; 022593FC 0400a0e3
	mov      r2, #1                   ; 02259400 0120a0e3
	bl       BattleStepAdd            ; 02259404 7bf8ffeb
	ldrsh    r3, [r8, #4]             ; 02259408 f430d8e1
	mov      r1, #0x114               ; 0225940C 451fa0e3
	ldr      r2, [pc, #0x700]         ; 02259410 00279fe5
	smulbb   r1, r3, r1               ; 02259414 830161e1
	mov      r0, r4                   ; 02259418 0400a0e1
	ldrb     r4, [r2, r1]             ; 0225941C 0140d2e7
	bl       FloatFromS32             ; 02259420 222af7eb
	mov      r1, r0                   ; 02259424 0010a0e1
	ldr      r0, [pc, #0x6ec]         ; 02259428 ec069fe5
	bl       FloatMul                 ; 0225942C a92cf7eb
	bl       FloatToS32               ; 02259430 c82bf7eb
	lsl      r2, r4, #1               ; 02259434 8420a0e1
	add      r1, sp, #0x9e            ; 02259438 9e108de2
	strh     r0, [r1, r2]             ; 0225943C b20081e1
	ldrsh    r0, [r1, r2]             ; 02259440 f20091e1
	lsl      r3, r4, #1               ; 02259444 8430a0e1
	cmp      r0, #0                   ; 02259448 000050e3
	movle    r0, #1                   ; 0225944C 0100a0d3
	strhle   r0, [r1, r2]             ; 02259450 b20081d1
	add      r2, sp, #0x9e            ; 02259454 9e208de2
	ldrsh    r1, [r2, r3]             ; 02259458 f31092e1
	ldr      r0, [pc, #0x6bc]         ; 0225945C bc069fe5
	cmp      r1, r0                   ; 02259460 000051e1
	strhgt   r0, [r2, r3]             ; 02259464 b30082c1
	ldrsh    r7, [sp, #0xa2]          ; 02259468 f27adde1
	ldrsh    sb, [sp, #0xa0]          ; 0225946C f09adde1
	ldrsh    sl, [sp, #0x9e]          ; 02259470 fea9dde1
	ldrsh    r6, [sp, #0xa4]          ; 02259474 f46adde1
	str      r7, [sp]                 ; 02259478 00708de5
	ldrsh    r4, [sp, #0xa6]          ; 0225947C f64adde1
	str      r6, [sp, #4]             ; 02259480 04608de5
	mov      r0, #5                   ; 02259484 0500a0e3
	str      r4, [sp, #8]             ; 02259488 08408de5
	mov      r1, fp                   ; 0225948C 0b10a0e1
	mov      r2, sl                   ; 02259490 0a20a0e1
	mov      r3, sb                   ; 02259494 0930a0e1
	bl       BattleStepAdd            ; 02259498 56f8ffeb
	str      r7, [sp]                 ; 0225949C 00708de5
	str      r6, [sp, #4]             ; 022594A0 04608de5
	str      r4, [sp, #8]             ; 022594A4 08408de5
	mov      r0, #1                   ; 022594A8 0100a0e3
	str      r0, [sp, #0xc]           ; 022594AC 0c008de5
	mov      r2, sl                   ; 022594B0 0a20a0e1
	mov      r3, sb                   ; 022594B4 0930a0e1
	mov      r0, #6                   ; 022594B8 0600a0e3
	mov      r1, fp                   ; 022594BC 0b10a0e1
	bl       BattleStepAdd            ; 022594C0 4cf8ffeb
	mov      r0, #4                   ; 022594C4 0400a0e3
	mov      r1, fp                   ; 022594C8 0b10a0e1
	mov      r2, fp                   ; 022594CC 0b20a0e1
	bl       BattleStepAdd            ; 022594D0 48f8ffeb
.loc_022594D4:
	ldrsh    r0, [r8, #2]             ; 022594D4 f200d8e1
	mov      sb, #0                   ; 022594D8 0090a0e3
	strh     sb, [sp, #0x9c]          ; 022594DC bc99cde1
	strh     sb, [sp, #0x9a]          ; 022594E0 ba99cde1
	strh     sb, [sp, #0x98]          ; 022594E4 b899cde1
	strh     sb, [sp, #0x96]          ; 022594E8 b699cde1
	strh     sb, [sp, #0x94]          ; 022594EC b499cde1
	bl       SkillGetStunChance       ; 022594F0 1c96ffeb
	cmp      r0, #0                   ; 022594F4 000050e3
	ble      .loc_0225966C            ; 022594F8 5b0000da
	ldr      r7, [pc, #0x62c]         ; 022594FC 2c769fe5
	ldr      r6, [pc, #0x608]         ; 02259500 08669fe5
	ldr      fp, [pc, #0x618]         ; 02259504 18b69fe5
.loc_02259508:
	ldr      r0, [pc, #0x618]         ; 02259508 18069fe5
	mov      sl, sb                   ; 0225950C 09a0a0e1
	ldr      r0, [r0]                 ; 02259510 000090e5
	cmp      r0, #0                   ; 02259514 000050e3
	beq      .loc_0225952C            ; 02259518 0300000a
	cmp      r5, #0                   ; 0225951C 000055e3
	rsbeq    r0, sb, #4               ; 02259520 04006902
	lsleq    r0, r0, #0x10            ; 02259524 0008a001
	asreq    sl, r0, #0x10            ; 02259528 40a8a001
.loc_0225952C:
	lsl      r1, sl, #1               ; 0225952C 8a10a0e1
	add      r0, sp, #0xa8            ; 02259530 a8008de2
	ldrsh    r0, [r0, r1]             ; 02259534 f10090e1
	cmp      r0, #0                   ; 02259538 000050e3
	addne    r0, sp, #0x80            ; 0225953C 80008d12
	ldrne    r0, [r0, sl, lsl #2]     ; 02259540 0a019017
	cmpne    r0, #0                   ; 02259544 00005013
	beq      .loc_022595D0            ; 02259548 2000000a
	ldrsh    r0, [r8, #2]             ; 0225954C f200d8e1
	bl       SkillGetStunChance       ; 02259550 0496ffeb
	lsl      r1, sl, #1               ; 02259554 8a10a0e1
	ldrsh    r2, [r7, r1]             ; 02259558 f12097e1
	mov      r1, #0x114               ; 0225955C 451fa0e3
	smlabb   r1, r2, r1, r6           ; 02259560 826101e1
	ldrsh    r1, [r1, #0xde]          ; 02259564 fe1dd1e1
	cmp      r1, #0x64                ; 02259568 640051e3
	movge    r0, #0                   ; 0225956C 0000a0a3
	rsb      r1, r1, #0x64            ; 02259570 641061e2
	mul      r1, r0, r1               ; 02259574 900101e0
	smull    r0, r2, fp, r1           ; 02259578 9b01c2e0
	lsr      r0, r1, #0x1f            ; 0225957C a10fa0e1
	add      r2, r0, r2, asr #5       ; 02259580 c22280e0
	lsl      r4, r2, #0x10            ; 02259584 0248a0e1
	bl       BattleRandom             ; 02259588 9ed9ffeb
	smull    r1, r2, fp, r0           ; 0225958C 9b10c2e0
	lsr      r1, r0, #0x1f            ; 02259590 a01fa0e1
	add      r2, r1, r2, asr #5       ; 02259594 c22281e0
	mov      r1, #0x64                ; 02259598 6410a0e3
	smull    r2, r3, r1, r2           ; 0225959C 9122c3e0
	sub      r2, r0, r2               ; 022595A0 022040e0
	cmp      r2, r4, asr #16          ; 022595A4 440852e1
	bge      .loc_022595D0            ; 022595A8 080000aa
	lsl      r2, sl, #1               ; 022595AC 8a20a0e1
	ldrsh    r1, [r7, r2]             ; 022595B0 f21097e1
	mov      r0, #0x114               ; 022595B4 450fa0e3
	smlabb   r0, r1, r0, r6           ; 022595B8 816000e1
	ldrsb    r0, [r0, #0x78]          ; 022595BC d807d0e1
	cmp      r0, #0                   ; 022595C0 000050e3
	ldreq    r1, [pc, #0x560]         ; 022595C4 60159f05
	addeq    r0, sp, #0x94            ; 022595C8 94008d02
	strheq   r1, [r0, r2]             ; 022595CC b2108001
.loc_022595D0:
	add      r0, sb, #1               ; 022595D0 010089e2
	lsl      r0, r0, #0x10            ; 022595D4 0008a0e1
	asr      sb, r0, #0x10            ; 022595D8 4098a0e1
	cmp      sb, #5                   ; 022595DC 050059e3
	blt      .loc_02259508            ; 022595E0 c8ffffba
	ldrsh    r4, [sp, #0x9c]          ; 022595E4 fc49dde1
	mov      r5, #0                   ; 022595E8 0050a0e3
	cmp      r4, #0                   ; 022595EC 000054e3
	ldrsheq  r0, [sp, #0x9a]          ; 022595F0 fa09dd01
	cmpeq    r0, #0                   ; 022595F4 00005003
	ldrsheq  r0, [sp, #0x98]          ; 022595F8 f809dd01
	cmpeq    r0, #0                   ; 022595FC 00005003
	ldrsheq  r0, [sp, #0x94]          ; 02259600 f409dd01
	cmpeq    r0, #0                   ; 02259604 00005003
	ldrsheq  r0, [sp, #0x96]          ; 02259608 f609dd01
	cmpeq    r0, #0                   ; 0225960C 00005003
	beq      .loc_0225966C            ; 02259610 1500000a
	ldrsh    r7, [sp, #0x98]          ; 02259614 f879dde1
	ldrsh    r6, [sp, #0x9a]          ; 02259618 fa69dde1
	ldrsh    sb, [sp, #0x96]          ; 0225961C f699dde1
	ldrsh    sl, [sp, #0x94]          ; 02259620 f4a9dde1
	str      r7, [sp]                 ; 02259624 00708de5
	str      r6, [sp, #4]             ; 02259628 04608de5
	mov      r1, r5                   ; 0225962C 0510a0e1
	str      r4, [sp, #8]             ; 02259630 08408de5
	mov      r0, #0x11                ; 02259634 1100a0e3
	mov      r2, sl                   ; 02259638 0a20a0e1
	mov      r3, sb                   ; 0225963C 0930a0e1
	bl       BattleStepAdd            ; 02259640 ecf7ffeb
	str      r7, [sp]                 ; 02259644 00708de5
	str      r6, [sp, #4]             ; 02259648 04608de5
	str      r4, [sp, #8]             ; 0225964C 08408de5
	sub      r0, r5, #1               ; 02259650 010045e2
	str      r0, [sp, #0xc]           ; 02259654 0c008de5
	mov      r2, sl                   ; 02259658 0a20a0e1
	mov      r3, sb                   ; 0225965C 0930a0e1
	mov      r1, r5                   ; 02259660 0510a0e1
	mov      r0, #0x16                ; 02259664 1600a0e3
	bl       BattleStepAdd            ; 02259668 e2f7ffeb
.loc_0225966C:
	ldr      r0, [pc, #0x4b4]         ; 0225966C b4049fe5
	ldr      r0, [r0]                 ; 02259670 000090e5
	cmp      r0, #0                   ; 02259674 000050e3
	bne      .loc_0225B124            ; 02259678 a906001a
	ldrsh    r0, [r8, #2]             ; 0225967C f200d8e1
	bl       SkillGetKnockBackChance  ; 02259680 bf95ffeb
	cmp      r0, #0                   ; 02259684 000050e3
	beq      .loc_0225B124            ; 02259688 a506000a
	mov      sb, #0                   ; 0225968C 0090a0e3
	mov      r0, sb                   ; 02259690 0900a0e1
	mov      r1, sb                   ; 02259694 0910a0e1
	bl       BattleGetTargets         ; 02259698 55dbffeb
	mov      r1, #0x1f                ; 0225969C 1f10a0e3
	bl       MaskCountCommon          ; 022596A0 c6ddffeb
	cmp      r0, #1                   ; 022596A4 010050e3
	ble      .loc_0225B124            ; 022596A8 9d0600da
	add      fp, sp, #0x9e            ; 022596AC 9eb08de2
	bl       BattleHasReserve         ; 022596B0 d3dcffeb
	cmp      r0, #0                   ; 022596B4 000050e3
	beq      .loc_0225B124            ; 022596B8 9906000a
	strh     sb, [sp, #0xa6]          ; 022596BC b69acde1
	ldrsh    r0, [sp, #0xa6]          ; 022596C0 f60adde1
	ldr      r4, [pc, #0x468]         ; 022596C4 68449fe5
	ldr      r7, [pc, #0x434]         ; 022596C8 34749fe5
	mov      sl, sb                   ; 022596CC 09a0a0e1
	strh     r0, [sp, #0xa4]          ; 022596D0 b40acde1
	strh     r0, [sp, #0xa2]          ; 022596D4 b20acde1
	strh     r0, [sp, #0xa0]          ; 022596D8 b00acde1
	strh     r0, [sp, #0x9e]          ; 022596DC be09cde1
	add      r6, sp, #0x58            ; 022596E0 58608de2
.loc_022596E4:
	ldr      r0, [r7, sl, lsl #2]     ; 022596E4 0a0197e7
	cmp      r0, #1                   ; 022596E8 010050e3
	bne      .loc_0225978C            ; 022596EC 2600001a
	lsl      r1, sl, #1               ; 022596F0 8a10a0e1
	add      r0, sp, #0xa8            ; 022596F4 a8008de2
	ldrsh    r0, [r0, r1]             ; 022596F8 f10090e1
	cmp      r0, #0                   ; 022596FC 000050e3
	beq      .loc_0225978C            ; 02259700 2100000a
	ldr      r0, [r6, sl, lsl #2]     ; 02259704 0a0196e7
	cmp      r0, #0                   ; 02259708 000050e3
	bne      .loc_0225978C            ; 0225970C 1e00001a
	ldrsh    r0, [r8, #2]             ; 02259710 f200d8e1
	bl       SkillGetKnockBackChance  ; 02259714 9a95ffeb
	mov      r5, r0                   ; 02259718 0050a0e1
	bl       BattleRandom             ; 0225971C 39d9ffeb
	ldr      r2, [pc, #0x3fc]         ; 02259720 fc239fe5
	smull    r3, r1, r2, r0           ; 02259724 9230c1e0
	lsr      r2, r0, #0x1f            ; 02259728 a02fa0e1
	add      r1, r2, r1, asr #5       ; 0225972C c11282e0
	mov      r2, #0x64                ; 02259730 6420a0e3
	smull    r1, r3, r2, r1           ; 02259734 9211c3e0
	sub      r1, r0, r1               ; 02259738 011040e0
	cmp      r5, r1                   ; 0225973C 010055e1
	ble      .loc_0225978C            ; 02259740 110000da
	cmp      sb, #0                   ; 02259744 000059e3
	bne      .loc_0225978C            ; 02259748 0f00001a
	ldr      r1, [pc, #0x3dc]         ; 0225974C dc139fe5
	lsl      r0, sl, #1               ; 02259750 8a00a0e1
	ldrsh    r3, [r1, r0]             ; 02259754 f03091e1
	ldr      r1, [pc, #0x3b0]         ; 02259758 b0139fe5
	mov      r2, #0x114               ; 0225975C 452fa0e3
	smlabb   r1, r3, r2, r1           ; 02259760 831201e1
	ldr      r1, [r1, #0x34]          ; 02259764 341091e5
	cmp      r1, #0                   ; 02259768 000051e3
	ble      .loc_0225978C            ; 0225976C 060000da
	strh     r4, [fp, r0]             ; 02259770 b0408be1
	ldr      r0, [pc, #0x3bc]         ; 02259774 bc039fe5
	mov      r1, #1                   ; 02259778 0110a0e3
	str      r1, [r0, sl, lsl #2]     ; 0225977C 0a1180e7
	add      r0, sb, #1               ; 02259780 010089e2
	lsl      r0, r0, #0x10            ; 02259784 0008a0e1
	asr      sb, r0, #0x10            ; 02259788 4098a0e1
.loc_0225978C:
	add      r0, sl, #1               ; 0225978C 01008ae2
	lsl      r0, r0, #0x10            ; 02259790 0008a0e1
	asr      sl, r0, #0x10            ; 02259794 40a8a0e1
	cmp      sl, #5                   ; 02259798 05005ae3
	blt      .loc_022596E4            ; 0225979C d0ffffba
	ldrsh    r4, [sp, #0xa6]          ; 022597A0 f64adde1
	mvn      r0, #0                   ; 022597A4 0000e0e3
	mov      r5, #0                   ; 022597A8 0050a0e3
	cmp      r4, #0                   ; 022597AC 000054e3
	ldrsheq  r1, [sp, #0xa4]          ; 022597B0 f41add01
	cmpeq    r1, #0                   ; 022597B4 00005103
	ldrsheq  r1, [sp, #0xa2]          ; 022597B8 f21add01
	cmpeq    r1, #0                   ; 022597BC 00005103
	ldrsheq  r1, [sp, #0x9e]          ; 022597C0 fe19dd01
	cmpeq    r1, #0                   ; 022597C4 00005103
	bne      .loc_022597D8            ; 022597C8 0200001a
	ldrsh    r1, [sp, #0xa0]          ; 022597CC f01adde1
	cmp      r1, #0                   ; 022597D0 000051e3
	beq      .loc_0225B124            ; 022597D4 5206000a
.loc_022597D8:
	ldrsh    r7, [sp, #0xa2]          ; 022597D8 f27adde1
	ldrsh    r6, [sp, #0xa4]          ; 022597DC f46adde1
	ldrsh    r8, [sp, #0xa0]          ; 022597E0 f08adde1
	str      r7, [sp]                 ; 022597E4 00708de5
	ldrsh    sb, [sp, #0x9e]          ; 022597E8 fe99dde1
	str      r6, [sp, #4]             ; 022597EC 04608de5
	str      r4, [sp, #8]             ; 022597F0 08408de5
	str      r0, [sp, #0xc]           ; 022597F4 0c008de5
	mov      r1, r5                   ; 022597F8 0510a0e1
	mov      r2, sb                   ; 022597FC 0920a0e1
	mov      r3, r8                   ; 02259800 0830a0e1
	mov      r0, #0x16                ; 02259804 1600a0e3
	bl       BattleStepAdd            ; 02259808 7af7ffeb
	str      r7, [sp]                 ; 0225980C 00708de5
	str      r6, [sp, #4]             ; 02259810 04608de5
	mov      r1, r5                   ; 02259814 0510a0e1
	mov      r2, sb                   ; 02259818 0920a0e1
	mov      r3, r8                   ; 0225981C 0830a0e1
	mov      r0, #0x19                ; 02259820 1900a0e3
	str      r4, [sp, #8]             ; 02259824 08408de5
	bl       BattleStepAdd            ; 02259828 72f7ffeb
	mov      r1, r5                   ; 0225982C 0510a0e1
	mov      r0, #0x1e                ; 02259830 1e00a0e3
	mov      r2, #1                   ; 02259834 0120a0e3
	b        .loc_0225A284            ; 02259838 910200ea
.loc_0225983C:
	mov      r0, r5                   ; 0225983C 0500a0e1
	mov      r1, r4                   ; 02259840 0410a0e1
	add      sl, sp, #0xa8            ; 02259844 a8a08de2
	mov      r7, #0                   ; 02259848 0070a0e3
	bl       BattleGetTargets         ; 0225984C e8daffeb
	add      r1, sp, #0x80            ; 02259850 80108de2
	str      r1, [sp]                 ; 02259854 00108de5
	add      r1, sp, #0x6c            ; 02259858 6c108de2
	str      r1, [sp, #4]             ; 0225985C 04108de5
	ldrb     r1, [r8, #0xb]           ; 02259860 0b10d8e5
	mov      r3, sl                   ; 02259864 0a30a0e1
	str      r1, [sp, #8]             ; 02259868 08108de5
	ldrb     r6, [r8, #6]             ; 0225986C 0660d8e5
	ldrsh    r1, [r8, #4]             ; 02259870 f410d8e1
	ldrsh    r2, [r8, #2]             ; 02259874 f220d8e1
	and      r0, r0, r6               ; 02259878 060000e0
	and      r0, r0, #0xff            ; 0225987C ff0000e2
	bl       BattleActionHit          ; 02259880 dbfbffeb
	ldr      r6, [pc, #0x2a4]         ; 02259884 a4629fe5
	ldr      r1, [pc, #0x274]         ; 02259888 74129fe5
	add      r2, sp, #0x80            ; 0225988C 80208de2
.loc_02259890:
	ldr      r0, [r2, r4, lsl #2]     ; 02259890 040192e7
	ldr      sb, [pc, #0x278]         ; 02259894 78929fe5
	cmp      r0, #0                   ; 02259898 000050e3
	add      r0, r4, #1               ; 0225989C 010084e2
	lsl      r0, r0, #0x10            ; 022598A0 0008a0e1
	streq    r7, [r1, r4, lsl #2]     ; 022598A4 04718107
	asr      r4, r0, #0x10            ; 022598A8 4048a0e1
	cmp      r4, #5                   ; 022598AC 050054e3
	blt      .loc_02259890            ; 022598B0 f6ffffba
	cmp      r5, #0                   ; 022598B4 000055e3
	ldr      r5, [pc, #0x240]         ; 022598B8 40529fe5
	add      r4, sp, #0x80            ; 022598BC 80408de2
	beq      .loc_02259B40            ; 022598C0 9e00000a
	ldrsh    r0, [sp, #0xac]          ; 022598C4 fc0adde1
	mov      r5, #0                   ; 022598C8 0050a0e3
	mov      r1, r5                   ; 022598CC 0510a0e1
	str      r0, [sp]                 ; 022598D0 00008de5
	ldrsh    r2, [sp, #0xae]          ; 022598D4 fe2adde1
	mov      r0, #5                   ; 022598D8 0500a0e3
	str      r2, [sp, #4]             ; 022598DC 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 022598E0 f02bdde1
	str      r2, [sp, #8]             ; 022598E4 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 022598E8 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 022598EC fa3adde1
	bl       BattleStepAdd            ; 022598F0 40f7ffeb
	ldr      r0, [sp, #0x6c]          ; 022598F4 6c009de5
	cmp      r0, #0                   ; 022598F8 000050e3
	beq      .loc_02259960            ; 022598FC 1700000a
	ldr      r2, [pc, #0x1f8]         ; 02259900 f8219fe5
	ldr      r3, [pc, #0x1fc]         ; 02259904 fc319fe5
	ldr      r1, [r2, #0xc]           ; 02259908 0c1092e5
	mov      sb, #0xa                 ; 0225990C 0a90a0e3
	add      r0, sp, #0x6c            ; 02259910 6c008de2
	strh     sb, [r1]                 ; 02259914 b090c1e1
.loc_02259918:
	ldr      r1, [r2, #0xc]           ; 02259918 0c1092e5
	add      r1, r1, r5, lsl #1       ; 0225991C 851081e0
	strh     r7, [r1, #2]             ; 02259920 b270c1e1
	ldr      r1, [r0, r5, lsl #2]     ; 02259924 051190e7
	cmp      r1, #0                   ; 02259928 000051e3
	ldrne    r1, [r2, #0xc]           ; 0225992C 0c109215
	addne    r1, r1, r5, lsl #1       ; 02259930 85108110
	strhne   r3, [r1, #2]             ; 02259934 b230c111
	add      r1, r5, #1               ; 02259938 011085e2
	lsl      r1, r1, #0x10            ; 0225993C 0118a0e1
	asr      r5, r1, #0x10            ; 02259940 4158a0e1
	cmp      r5, #5                   ; 02259944 050055e3
	blt      .loc_02259918            ; 02259948 f2ffffba
	ldr      r0, [r2, #0xc]           ; 0225994C 0c0092e5
	strh     r7, [r0, #0xc]           ; 02259950 bc70c0e1
	ldr      r0, [r2, #0xc]           ; 02259954 0c0092e5
	add      r0, r0, #0x10            ; 02259958 100080e2
	str      r0, [r2, #0xc]           ; 0225995C 0c0082e5
.loc_02259960:
	ldrsh    r0, [sp, #0xac]          ; 02259960 fc0adde1
	mov      r5, #0                   ; 02259964 0050a0e3
	mov      r1, r5                   ; 02259968 0510a0e1
	str      r0, [sp]                 ; 0225996C 00008de5
	ldrsh    r2, [sp, #0xae]          ; 02259970 fe2adde1
	mov      r0, #6                   ; 02259974 0600a0e3
	str      r2, [sp, #4]             ; 02259978 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225997C f02bdde1
	str      r2, [sp, #8]             ; 02259980 08208de5
	str      r5, [sp, #0xc]           ; 02259984 0c508de5
	ldrsh    r2, [sp, #0xa8]          ; 02259988 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225998C fa3adde1
	bl       BattleStepAdd            ; 02259990 18f7ffeb
	ldrsh    r2, [r8, #4]             ; 02259994 f420d8e1
	mov      r3, r5                   ; 02259998 0530a0e1
	add      r1, sp, #0x94            ; 0225999C 94108de2
.loc_022599A0:
	lsl      r0, r3, #1               ; 022599A0 8300a0e1
	ldrsh    r0, [r6, r0]             ; 022599A4 f00096e1
	cmp      r2, r0                   ; 022599A8 000052e1
	add      r0, r3, #1               ; 022599AC 010083e2
	lsl      r0, r0, #0x10            ; 022599B0 0008a0e1
	andeq    r5, r3, #0xff            ; 022599B4 ff500302
	asr      r3, r0, #0x10            ; 022599B8 4038a0e1
	cmp      r3, #5                   ; 022599BC 050053e3
	blt      .loc_022599A0            ; 022599C0 f6ffffba
	mov      sb, #0                   ; 022599C4 0090a0e3
	mov      r2, sb                   ; 022599C8 0920a0e1
.loc_022599CC:
	ldr      r0, [r4, r2, lsl #2]     ; 022599CC 020194e7
	cmp      r0, #0                   ; 022599D0 000050e3
	lslne    r0, r2, #1               ; 022599D4 8200a011
	ldrshne  r0, [sl, r0]             ; 022599D8 f0009a11
	addne    sb, sb, r0               ; 022599DC 00908910
	add      r0, r2, #1               ; 022599E0 010082e2
	lsl      r0, r0, #0x10            ; 022599E4 0008a0e1
	asr      r2, r0, #0x10            ; 022599E8 4028a0e1
	cmp      r2, #5                   ; 022599EC 050052e3
	blt      .loc_022599CC            ; 022599F0 f5ffffba
	cmp      sb, #0                   ; 022599F4 000059e3
	beq      .loc_0225B124            ; 022599F8 c905000a
	ldr      r2, [pc, #0x138]         ; 022599FC 38219fe5
	mov      fp, #0                   ; 02259A00 00b0a0e3
.loc_02259A04:
	lsl      r3, fp, #1               ; 02259A04 8b30a0e1
	ldrsh    r0, [sl, r3]             ; 02259A08 f3009ae1
	cmp      r0, #0                   ; 02259A0C 000050e3
	beq      .loc_02259A20            ; 02259A10 0200000a
	ldr      r0, [r4, fp, lsl #2]     ; 02259A14 0b0194e7
	cmp      r0, #1                   ; 02259A18 010050e3
	strheq   r2, [r1, r3]             ; 02259A1C b3208101
.loc_02259A20:
	add      r0, fp, #1               ; 02259A20 01008be2
	lsl      r0, r0, #0x10            ; 02259A24 0008a0e1
	asr      fp, r0, #0x10            ; 02259A28 40b8a0e1
	cmp      fp, #5                   ; 02259A2C 05005be3
	add      r8, sp, #0xa8            ; 02259A30 a8808de2
	mov      r6, #1                   ; 02259A34 0160a0e3
	blt      .loc_02259A04            ; 02259A38 f1ffffba
	ldrsh    r2, [sp, #0x98]          ; 02259A3C f829dde1
	ldrsh    r1, [sp, #0x9a]          ; 02259A40 fa19dde1
	ldrsh    r0, [sp, #0x9c]          ; 02259A44 fc09dde1
	str      r2, [sp]                 ; 02259A48 00208de5
	str      r1, [sp, #4]             ; 02259A4C 04108de5
	str      r0, [sp, #8]             ; 02259A50 08008de5
	mvn      r4, #0                   ; 02259A54 0040e0e3
	ldrsh    r2, [sp, #0x94]          ; 02259A58 f429dde1
	ldrsh    r3, [sp, #0x96]          ; 02259A5C f639dde1
	mov      r1, r7                   ; 02259A60 0710a0e1
	mov      r0, #9                   ; 02259A64 0900a0e3
	str      r4, [sp, #0xc]           ; 02259A68 0c408de5
	bl       BattleStepAdd            ; 02259A6C e1f6ffeb
	mov      r1, r7                   ; 02259A70 0710a0e1
	mov      r0, #0x10                ; 02259A74 1000a0e3
	mov      r2, r6                   ; 02259A78 0620a0e1
	bl       BattleStepAdd            ; 02259A7C ddf6ffeb
	ldr      r0, [pc, #0x98]          ; 02259A80 98009fe5
	strh     r7, [sp, #0xb0]          ; 02259A84 b07bcde1
	cmp      sb, r0                   ; 02259A88 000059e1
	movgt    sb, r0                   ; 02259A8C 0090a0c1
	ldrsh    r0, [sp, #0xb0]          ; 02259A90 f00bdde1
	cmp      sb, #2                   ; 02259A94 020059e3
	movlt    sb, #2                   ; 02259A98 0290a0b3
	strh     r0, [sp, #0xae]          ; 02259A9C be0acde1
	strh     r0, [sp, #0xac]          ; 02259AA0 bc0acde1
	strh     r0, [sp, #0xaa]          ; 02259AA4 ba0acde1
	strh     r0, [sp, #0xa8]          ; 02259AA8 b80acde1
	add      r0, sb, sb, lsr #31      ; 02259AAC a90f89e0
	asr      r0, r0, #1               ; 02259AB0 c000a0e1
	rsb      r1, r0, #0               ; 02259AB4 001060e2
	lsl      r0, r5, #1               ; 02259AB8 8500a0e1
	strh     r1, [r8, r0]             ; 02259ABC b01088e1
	ldrsh    r0, [sp, #0xac]          ; 02259AC0 fc0adde1
	mov      r1, r7                   ; 02259AC4 0710a0e1
	str      r0, [sp]                 ; 02259AC8 00008de5
	ldrsh    r2, [sp, #0xae]          ; 02259ACC fe2adde1
	mov      r0, #0x12                ; 02259AD0 1200a0e3
	str      r2, [sp, #4]             ; 02259AD4 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 02259AD8 f02bdde1
	str      r2, [sp, #8]             ; 02259ADC 08208de5
	str      r6, [sp, #0xc]           ; 02259AE0 0c608de5
	ldrsh    r2, [sp, #0xa8]          ; 02259AE4 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 02259AE8 fa3adde1
	bl       BattleStepAdd            ; 02259AEC c1f6ffeb
	mov      r1, r7                   ; 02259AF0 0710a0e1
	mov      r2, r7                   ; 02259AF4 0720a0e1
	mov      r0, #0x10                ; 02259AF8 1000a0e3
	b        .loc_0225A284            ; 02259AFC e00100ea
	.word    0x0226086C          ; 02259B00
	.word    0x02260890          ; 02259B04
	.word    0x00002711          ; 02259B08
	.word    0x00002714          ; 02259B0C
	.word    0x0225FB7C          ; 02259B10
	.word    0x0226087C          ; 02259B14
	.word    0x0225FBEA          ; 02259B18
	.word    0x3F0CCCCD          ; 02259B1C
	.word    0x0000270F          ; 02259B20
	.word    0x51EB851F          ; 02259B24
	.word    0x0225FB10          ; 02259B28
	.word    0x00002712          ; 02259B2C
	.word    0x02260886          ; 02259B30
	.word    0x00002738          ; 02259B34
	.word    0x022608A4          ; 02259B38
	.word    0x00002713          ; 02259B3C
.loc_02259B40:
	ldrsh    r2, [sp, #0xb0]          ; 02259B40 f02bdde1
	cmp      r2, #0                   ; 02259B44 000052e3
	ldrsheq  r0, [sp, #0xae]          ; 02259B48 fe0add01
	cmpeq    r0, #0                   ; 02259B4C 00005003
	ldrsheq  r0, [sp, #0xac]          ; 02259B50 fc0add01
	cmpeq    r0, #0                   ; 02259B54 00005003
	ldrsheq  r0, [sp, #0xa8]          ; 02259B58 f80add01
	cmpeq    r0, #0                   ; 02259B5C 00005003
	ldrsheq  r0, [sp, #0xaa]          ; 02259B60 fa0add01
	cmpeq    r0, #0                   ; 02259B64 00005003
	beq      .loc_02259B94            ; 02259B68 0900000a
	ldrsh    r3, [sp, #0xac]          ; 02259B6C fc3adde1
	mov      r0, #0x11                ; 02259B70 1100a0e3
	mov      r1, #0                   ; 02259B74 0010a0e3
	str      r3, [sp]                 ; 02259B78 00308de5
	ldrsh    r3, [sp, #0xae]          ; 02259B7C fe3adde1
	str      r3, [sp, #4]             ; 02259B80 04308de5
	str      r2, [sp, #8]             ; 02259B84 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 02259B88 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 02259B8C fa3adde1
	bl       BattleStepAdd            ; 02259B90 98f6ffeb
.loc_02259B94:
	ldr      r0, [sp, #0x6c]          ; 02259B94 6c009de5
	ldr      r3, [pc, #-0x98]         ; 02259B98 98301fe5
	cmp      r0, #0                   ; 02259B9C 000050e3
	mov      r2, #0x16                ; 02259BA0 1620a0e3
	add      r0, sp, #0x6c            ; 02259BA4 6c008de2
	beq      .loc_02259C00            ; 02259BA8 1400000a
	ldr      r1, [r5, #0xc]           ; 02259BAC 0c1095e5
	strh     r2, [r1]                 ; 02259BB0 b020c1e1
	mov      r1, #0                   ; 02259BB4 0010a0e3
.loc_02259BB8:
	ldr      r2, [r5, #0xc]           ; 02259BB8 0c2095e5
	add      r2, r2, r1, lsl #1       ; 02259BBC 812082e0
	strh     r7, [r2, #2]             ; 02259BC0 b270c2e1
	ldr      r2, [r0, r1, lsl #2]     ; 02259BC4 012190e7
	cmp      r2, #0                   ; 02259BC8 000052e3
	ldrne    r2, [r5, #0xc]           ; 02259BCC 0c209515
	addne    r2, r2, r1, lsl #1       ; 02259BD0 81208210
	add      r1, r1, #1               ; 02259BD4 011081e2
	lsl      r1, r1, #0x10            ; 02259BD8 0118a0e1
	asr      r1, r1, #0x10            ; 02259BDC 4118a0e1
	strhne   r3, [r2, #2]             ; 02259BE0 b230c211
	cmp      r1, #5                   ; 02259BE4 050051e3
	blt      .loc_02259BB8            ; 02259BE8 f2ffffba
	ldr      r0, [r5, #0xc]           ; 02259BEC 0c0095e5
	strh     r7, [r0, #0xc]           ; 02259BF0 bc70c0e1
	ldr      r0, [r5, #0xc]           ; 02259BF4 0c0095e5
	add      r0, r0, #0x10            ; 02259BF8 100080e2
	str      r0, [r5, #0xc]           ; 02259BFC 0c0085e5
.loc_02259C00:
	ldrsh    r0, [sp, #0xac]          ; 02259C00 fc0adde1
	mov      r5, #0                   ; 02259C04 0050a0e3
	mov      r1, r5                   ; 02259C08 0510a0e1
	str      r0, [sp]                 ; 02259C0C 00008de5
	ldrsh    r2, [sp, #0xae]          ; 02259C10 fe2adde1
	mov      r0, #0x12                ; 02259C14 1200a0e3
	str      r2, [sp, #4]             ; 02259C18 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 02259C1C f02bdde1
	str      r2, [sp, #8]             ; 02259C20 08208de5
	str      r5, [sp, #0xc]           ; 02259C24 0c508de5
	ldrsh    r2, [sp, #0xa8]          ; 02259C28 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 02259C2C fa3adde1
	bl       BattleStepAdd            ; 02259C30 70f6ffeb
	ldrsh    r2, [r8, #4]             ; 02259C34 f420d8e1
	mov      r3, r5                   ; 02259C38 0530a0e1
	add      r1, sp, #0x94            ; 02259C3C 94108de2
.loc_02259C40:
	lsl      r0, r3, #1               ; 02259C40 8300a0e1
	ldrsh    r0, [sb, r0]             ; 02259C44 f00099e1
	cmp      r2, r0                   ; 02259C48 000052e1
	add      r0, r3, #1               ; 02259C4C 010083e2
	lsl      r0, r0, #0x10            ; 02259C50 0008a0e1
	andeq    r5, r3, #0xff            ; 02259C54 ff500302
	asr      r3, r0, #0x10            ; 02259C58 4038a0e1
	cmp      r3, #5                   ; 02259C5C 050053e3
	blt      .loc_02259C40            ; 02259C60 f6ffffba
	mov      sb, #0                   ; 02259C64 0090a0e3
	mov      r2, sb                   ; 02259C68 0920a0e1
.loc_02259C6C:
	ldr      r0, [r4, r2, lsl #2]     ; 02259C6C 020194e7
	cmp      r0, #0                   ; 02259C70 000050e3
	lslne    r0, r2, #1               ; 02259C74 8200a011
	ldrshne  r0, [sl, r0]             ; 02259C78 f0009a11
	addne    sb, sb, r0               ; 02259C7C 00908910
	add      r0, r2, #1               ; 02259C80 010082e2
	lsl      r0, r0, #0x10            ; 02259C84 0008a0e1
	asr      r2, r0, #0x10            ; 02259C88 4028a0e1
	cmp      r2, #5                   ; 02259C8C 050052e3
	blt      .loc_02259C6C            ; 02259C90 f5ffffba
	cmp      sb, #0                   ; 02259C94 000059e3
	beq      .loc_0225B124            ; 02259C98 2105000a
	ldr      r2, [pc, #-0x168]        ; 02259C9C 68211fe5
	mov      fp, #0                   ; 02259CA0 00b0a0e3
.loc_02259CA4:
	lsl      r3, fp, #1               ; 02259CA4 8b30a0e1
	ldrsh    r0, [sl, r3]             ; 02259CA8 f3009ae1
	cmp      r0, #0                   ; 02259CAC 000050e3
	beq      .loc_02259CC0            ; 02259CB0 0200000a
	ldr      r0, [r4, fp, lsl #2]     ; 02259CB4 0b0194e7
	cmp      r0, #1                   ; 02259CB8 010050e3
	strheq   r2, [r1, r3]             ; 02259CBC b3208101
.loc_02259CC0:
	add      r0, fp, #1               ; 02259CC0 01008be2
	lsl      r0, r0, #0x10            ; 02259CC4 0008a0e1
	asr      fp, r0, #0x10            ; 02259CC8 40b8a0e1
	cmp      fp, #5                   ; 02259CCC 05005be3
	add      r8, sp, #0xa8            ; 02259CD0 a8808de2
	mov      r6, #1                   ; 02259CD4 0160a0e3
	blt      .loc_02259CA4            ; 02259CD8 f1ffffba
	ldrsh    r2, [sp, #0x98]          ; 02259CDC f829dde1
	ldrsh    r1, [sp, #0x9a]          ; 02259CE0 fa19dde1
	ldrsh    r0, [sp, #0x9c]          ; 02259CE4 fc09dde1
	str      r2, [sp]                 ; 02259CE8 00208de5
	str      r1, [sp, #4]             ; 02259CEC 04108de5
	str      r0, [sp, #8]             ; 02259CF0 08008de5
	mvn      r4, #0                   ; 02259CF4 0040e0e3
	ldrsh    r2, [sp, #0x94]          ; 02259CF8 f429dde1
	ldrsh    r3, [sp, #0x96]          ; 02259CFC f639dde1
	mov      r1, r7                   ; 02259D00 0710a0e1
	mov      r0, #0x15                ; 02259D04 1500a0e3
	str      r4, [sp, #0xc]           ; 02259D08 0c408de5
	bl       BattleStepAdd            ; 02259D0C 39f6ffeb
	mov      r1, r7                   ; 02259D10 0710a0e1
	mov      r0, #4                   ; 02259D14 0400a0e3
	mov      r2, r6                   ; 02259D18 0620a0e1
	bl       BattleStepAdd            ; 02259D1C 35f6ffeb
	ldr      r0, [pc, #-0x208]        ; 02259D20 08021fe5
	strh     r7, [sp, #0xb0]          ; 02259D24 b07bcde1
	cmp      sb, r0                   ; 02259D28 000059e1
	movgt    sb, r0                   ; 02259D2C 0090a0c1
	ldrsh    r0, [sp, #0xb0]          ; 02259D30 f00bdde1
	cmp      sb, #2                   ; 02259D34 020059e3
	movlt    sb, #2                   ; 02259D38 0290a0b3
	strh     r0, [sp, #0xae]          ; 02259D3C be0acde1
	strh     r0, [sp, #0xac]          ; 02259D40 bc0acde1
	strh     r0, [sp, #0xaa]          ; 02259D44 ba0acde1
	strh     r0, [sp, #0xa8]          ; 02259D48 b80acde1
	add      r0, sb, sb, lsr #31      ; 02259D4C a90f89e0
	asr      r0, r0, #1               ; 02259D50 c000a0e1
	rsb      r1, r0, #0               ; 02259D54 001060e2
	lsl      r0, r5, #1               ; 02259D58 8500a0e1
	strh     r1, [r8, r0]             ; 02259D5C b01088e1
	ldrsh    r0, [sp, #0xac]          ; 02259D60 fc0adde1
	mov      r1, r7                   ; 02259D64 0710a0e1
	str      r0, [sp]                 ; 02259D68 00008de5
	ldrsh    r2, [sp, #0xae]          ; 02259D6C fe2adde1
	mov      r0, #6                   ; 02259D70 0600a0e3
	str      r2, [sp, #4]             ; 02259D74 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 02259D78 f02bdde1
	str      r2, [sp, #8]             ; 02259D7C 08208de5
	str      r6, [sp, #0xc]           ; 02259D80 0c608de5
	ldrsh    r2, [sp, #0xa8]          ; 02259D84 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 02259D88 fa3adde1
	bl       BattleStepAdd            ; 02259D8C 19f6ffeb
	mov      r1, r7                   ; 02259D90 0710a0e1
	mov      r2, r7                   ; 02259D94 0720a0e1
	mov      r0, #4                   ; 02259D98 0400a0e3
	b        .loc_0225A284            ; 02259D9C 380100ea
.loc_02259DA0:
	mov      r0, r5                   ; 02259DA0 0500a0e1
	mov      r1, r4                   ; 02259DA4 0410a0e1
	add      r6, sp, #0xa8            ; 02259DA8 a8608de2
	mov      r7, #0                   ; 02259DAC 0070a0e3
	bl       BattleGetTargets         ; 02259DB0 8fd9ffeb
	add      r1, sp, #0x80            ; 02259DB4 80108de2
	str      r1, [sp]                 ; 02259DB8 00108de5
	add      r1, sp, #0x6c            ; 02259DBC 6c108de2
	str      r1, [sp, #4]             ; 02259DC0 04108de5
	ldrb     r1, [r8, #0xb]           ; 02259DC4 0b10d8e5
	mov      r3, r6                   ; 02259DC8 0630a0e1
	str      r1, [sp, #8]             ; 02259DCC 08108de5
	ldrb     sb, [r8, #6]             ; 02259DD0 0690d8e5
	ldrsh    r1, [r8, #4]             ; 02259DD4 f410d8e1
	ldrsh    r2, [r8, #2]             ; 02259DD8 f220d8e1
	and      r0, r0, sb               ; 02259DDC 090000e0
	and      r0, r0, #0xff            ; 02259DE0 ff0000e2
	bl       BattleActionHit          ; 02259DE4 82faffeb
	ldr      r1, [pc, #-0x2ec]        ; 02259DE8 ec121fe5
	add      sb, sp, #0x80            ; 02259DEC 80908de2
.loc_02259DF0:
	ldr      r0, [sb, r4, lsl #2]     ; 02259DF0 040199e7
	ldr      sl, [pc, #-0x2fc]        ; 02259DF4 fca21fe5
	cmp      r0, #0                   ; 02259DF8 000050e3
	add      r0, r4, #1               ; 02259DFC 010084e2
	lsl      r0, r0, #0x10            ; 02259E00 0008a0e1
	streq    r7, [r1, r4, lsl #2]     ; 02259E04 04718107
	asr      r4, r0, #0x10            ; 02259E08 4048a0e1
	cmp      r4, #5                   ; 02259E0C 050054e3
	blt      .loc_02259DF0            ; 02259E10 f6ffffba
	cmp      r5, #0                   ; 02259E14 000055e3
	add      r5, sp, #0x94            ; 02259E18 94508de2
	beq      .loc_0225A02C            ; 02259E1C 8200000a
	ldrsh    r0, [sp, #0xac]          ; 02259E20 fc0adde1
	mov      r4, #0                   ; 02259E24 0040a0e3
	mov      r1, r4                   ; 02259E28 0410a0e1
	str      r0, [sp]                 ; 02259E2C 00008de5
	ldrsh    r2, [sp, #0xae]          ; 02259E30 fe2adde1
	mov      r0, #5                   ; 02259E34 0500a0e3
	str      r2, [sp, #4]             ; 02259E38 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 02259E3C f02bdde1
	str      r2, [sp, #8]             ; 02259E40 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 02259E44 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 02259E48 fa3adde1
	bl       BattleStepAdd            ; 02259E4C e9f5ffeb
	ldr      r0, [sp, #0x6c]          ; 02259E50 6c009de5
	cmp      r0, #0                   ; 02259E54 000050e3
	beq      .loc_02259EB8            ; 02259E58 1600000a
	ldr      r0, [sl, #0xc]           ; 02259E5C 0c009ae5
	mov      r3, #0xa                 ; 02259E60 0a30a0e3
	ldr      r1, [pc, #-0x364]        ; 02259E64 64131fe5
	add      r2, sp, #0x6c            ; 02259E68 6c208de2
	strh     r3, [r0]                 ; 02259E6C b030c0e1
.loc_02259E70:
	ldr      r0, [sl, #0xc]           ; 02259E70 0c009ae5
	add      r0, r0, r4, lsl #1       ; 02259E74 840080e0
	strh     r7, [r0, #2]             ; 02259E78 b270c0e1
	ldr      r0, [r2, r4, lsl #2]     ; 02259E7C 040192e7
	cmp      r0, #0                   ; 02259E80 000050e3
	ldrne    r0, [sl, #0xc]           ; 02259E84 0c009a15
	addne    r0, r0, r4, lsl #1       ; 02259E88 84008010
	strhne   r1, [r0, #2]             ; 02259E8C b210c011
	add      r0, r4, #1               ; 02259E90 010084e2
	lsl      r0, r0, #0x10            ; 02259E94 0008a0e1
	asr      r4, r0, #0x10            ; 02259E98 4048a0e1
	cmp      r4, #5                   ; 02259E9C 050054e3
	blt      .loc_02259E70            ; 02259EA0 f2ffffba
	ldr      r0, [sl, #0xc]           ; 02259EA4 0c009ae5
	strh     r7, [r0, #0xc]           ; 02259EA8 bc70c0e1
	ldr      r0, [sl, #0xc]           ; 02259EAC 0c009ae5
	add      r0, r0, #0x10            ; 02259EB0 100080e2
	str      r0, [sl, #0xc]           ; 02259EB4 0c008ae5
.loc_02259EB8:
	ldrsh    r0, [sp, #0xac]          ; 02259EB8 fc0adde1
	mov      sl, #0                   ; 02259EBC 00a0a0e3
	mov      r1, sl                   ; 02259EC0 0a10a0e1
	str      r0, [sp]                 ; 02259EC4 00008de5
	ldrsh    r2, [sp, #0xae]          ; 02259EC8 fe2adde1
	mov      r0, #6                   ; 02259ECC 0600a0e3
	add      r5, sp, #0x94            ; 02259ED0 94508de2
	str      r2, [sp, #4]             ; 02259ED4 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 02259ED8 f02bdde1
	str      r2, [sp, #8]             ; 02259EDC 08208de5
	str      sl, [sp, #0xc]           ; 02259EE0 0ca08de5
	ldrsh    r2, [sp, #0xa8]          ; 02259EE4 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 02259EE8 fa3adde1
	bl       BattleStepAdd            ; 02259EEC c1f5ffeb
	ldr      r1, [pc, #-0x3bc]        ; 02259EF0 bc131fe5
.loc_02259EF4:
	lsl      r2, sl, #1               ; 02259EF4 8a20a0e1
	ldrsh    r0, [r6, r2]             ; 02259EF8 f20096e1
	cmp      r0, #0                   ; 02259EFC 000050e3
	beq      .loc_02259F10            ; 02259F00 0200000a
	ldr      r0, [sb, sl, lsl #2]     ; 02259F04 0a0199e7
	cmp      r0, #1                   ; 02259F08 010050e3
	strheq   r1, [r5, r2]             ; 02259F0C b2108501
.loc_02259F10:
	add      r0, sl, #1               ; 02259F10 01008ae2
	lsl      r0, r0, #0x10            ; 02259F14 0008a0e1
	asr      sl, r0, #0x10            ; 02259F18 40a8a0e1
	cmp      sl, #5                   ; 02259F1C 05005ae3
	add      fp, sp, #0x80            ; 02259F20 80b08de2
	ldr      r4, [pc, #-0x3fc]        ; 02259F24 fc431fe5
	blt      .loc_02259EF4            ; 02259F28 f1ffffba
	ldrsh    r2, [sp, #0x98]          ; 02259F2C f829dde1
	ldrsh    r1, [sp, #0x9a]          ; 02259F30 fa19dde1
	ldrsh    r0, [sp, #0x9c]          ; 02259F34 fc09dde1
	str      r2, [sp]                 ; 02259F38 00208de5
	str      r1, [sp, #4]             ; 02259F3C 04108de5
	mov      sb, #0                   ; 02259F40 0090a0e3
	str      r0, [sp, #8]             ; 02259F44 08008de5
	mvn      r0, #0                   ; 02259F48 0000e0e3
	str      r0, [sp, #0xc]           ; 02259F4C 0c008de5
	ldrsh    r2, [sp, #0x94]          ; 02259F50 f429dde1
	ldrsh    r3, [sp, #0x96]          ; 02259F54 f639dde1
	mov      r1, sb                   ; 02259F58 0910a0e1
	mov      r0, #9                   ; 02259F5C 0900a0e3
	bl       BattleStepAdd            ; 02259F60 a4f5ffeb
	ldrsh    r2, [r8, #4]             ; 02259F64 f420d8e1
	ldr      r1, [pc, #-0x450]        ; 02259F68 50141fe5
	mov      r3, sb                   ; 02259F6C 0930a0e1
	mov      r5, #0x10                ; 02259F70 1050a0e3
.loc_02259F74:
	lsl      r0, r3, #1               ; 02259F74 8300a0e1
	ldrsh    r0, [r4, r0]             ; 02259F78 f00094e1
	cmp      r2, r0                   ; 02259F7C 000052e1
	add      r0, r3, #1               ; 02259F80 010083e2
	lsl      r0, r0, #0x10            ; 02259F84 0008a0e1
	andeq    sb, r3, #0xff            ; 02259F88 ff900302
	asr      r3, r0, #0x10            ; 02259F8C 4038a0e1
	cmp      r3, #5                   ; 02259F90 050053e3
	blt      .loc_02259F74            ; 02259F94 f6ffffba
	mov      r0, #0                   ; 02259F98 0000a0e3
	mov      r3, r0                   ; 02259F9C 0030a0e1
.loc_02259FA0:
	ldr      r2, [fp, r3, lsl #2]     ; 02259FA0 03219be7
	cmp      r2, #0                   ; 02259FA4 000052e3
	lslne    r2, r3, #1               ; 02259FA8 8320a011
	ldrshne  r2, [r6, r2]             ; 02259FAC f2209611
	addne    r0, r0, r2               ; 02259FB0 02008010
	add      r2, r3, #1               ; 02259FB4 012083e2
	lsl      r2, r2, #0x10            ; 02259FB8 0228a0e1
	asr      r3, r2, #0x10            ; 02259FBC 4238a0e1
	cmp      r3, #5                   ; 02259FC0 050053e3
	blt      .loc_02259FA0            ; 02259FC4 f5ffffba
	strh     r7, [sp, #0xb0]          ; 02259FC8 b07bcde1
	cmp      r0, r1                   ; 02259FCC 010050e1
	movgt    r0, r1                   ; 02259FD0 0100a0c1
	ldrsh    r1, [sp, #0xb0]          ; 02259FD4 f01bdde1
	cmp      r0, #0                   ; 02259FD8 000050e3
	strh     r1, [sp, #0xae]          ; 02259FDC be1acde1
	strh     r1, [sp, #0xac]          ; 02259FE0 bc1acde1
	strh     r1, [sp, #0xaa]          ; 02259FE4 ba1acde1
	strh     r1, [sp, #0xa8]          ; 02259FE8 b81acde1
	beq      .loc_0225B124            ; 02259FEC 4c04000a
	cmp      r0, #2                   ; 02259FF0 020050e3
	movlt    r0, #2                   ; 02259FF4 0200a0b3
	add      r0, r0, r0, lsr #31      ; 02259FF8 a00f80e0
	asr      r0, r0, #1               ; 02259FFC c000a0e1
	rsb      r3, r0, #0               ; 0225A000 003060e2
	lsl      r2, sb, #1               ; 0225A004 8920a0e1
	strh     r3, [r6, r2]             ; 0225A008 b23086e1
	mov      r0, r5                   ; 0225A00C 0500a0e1
	mov      r1, r7                   ; 0225A010 0710a0e1
	mov      r2, #1                   ; 0225A014 0120a0e3
	bl       BattleStepAdd            ; 0225A018 76f5ffeb
	ldrsh    r2, [sp, #0xac]          ; 0225A01C fc2adde1
	mov      r1, r7                   ; 0225A020 0710a0e1
	mov      r0, #0x13                ; 0225A024 1300a0e3
	b        .loc_0225A258            ; 0225A028 8a0000ea
.loc_0225A02C:
	ldrsh    r2, [sp, #0xb0]          ; 0225A02C f02bdde1
	cmp      r2, #0                   ; 0225A030 000052e3
	ldrsheq  r0, [sp, #0xae]          ; 0225A034 fe0add01
	cmpeq    r0, #0                   ; 0225A038 00005003
	ldrsheq  r0, [sp, #0xac]          ; 0225A03C fc0add01
	cmpeq    r0, #0                   ; 0225A040 00005003
	ldrsheq  r0, [sp, #0xa8]          ; 0225A044 f80add01
	cmpeq    r0, #0                   ; 0225A048 00005003
	ldrsheq  r0, [sp, #0xaa]          ; 0225A04C fa0add01
	cmpeq    r0, #0                   ; 0225A050 00005003
	beq      .loc_0225A080            ; 0225A054 0900000a
	ldrsh    r3, [sp, #0xac]          ; 0225A058 fc3adde1
	mov      r0, #0x11                ; 0225A05C 1100a0e3
	mov      r1, #0                   ; 0225A060 0010a0e3
	str      r3, [sp]                 ; 0225A064 00308de5
	ldrsh    r3, [sp, #0xae]          ; 0225A068 fe3adde1
	str      r3, [sp, #4]             ; 0225A06C 04308de5
	str      r2, [sp, #8]             ; 0225A070 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 0225A074 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225A078 fa3adde1
	bl       BattleStepAdd            ; 0225A07C 5df5ffeb
.loc_0225A080:
	ldr      r0, [sp, #0x6c]          ; 0225A080 6c009de5
	ldr      r3, [pc, #-0x584]        ; 0225A084 84351fe5
	cmp      r0, #0                   ; 0225A088 000050e3
	mov      r2, #0x16                ; 0225A08C 1620a0e3
	add      r0, sp, #0x6c            ; 0225A090 6c008de2
	beq      .loc_0225A0EC            ; 0225A094 1400000a
	ldr      r1, [sl, #0xc]           ; 0225A098 0c109ae5
	strh     r2, [r1]                 ; 0225A09C b020c1e1
	mov      r1, #0                   ; 0225A0A0 0010a0e3
.loc_0225A0A4:
	ldr      r2, [sl, #0xc]           ; 0225A0A4 0c209ae5
	add      r2, r2, r1, lsl #1       ; 0225A0A8 812082e0
	strh     r7, [r2, #2]             ; 0225A0AC b270c2e1
	ldr      r2, [r0, r1, lsl #2]     ; 0225A0B0 012190e7
	cmp      r2, #0                   ; 0225A0B4 000052e3
	ldrne    r2, [sl, #0xc]           ; 0225A0B8 0c209a15
	addne    r2, r2, r1, lsl #1       ; 0225A0BC 81208210
	add      r1, r1, #1               ; 0225A0C0 011081e2
	lsl      r1, r1, #0x10            ; 0225A0C4 0118a0e1
	asr      r1, r1, #0x10            ; 0225A0C8 4118a0e1
	strhne   r3, [r2, #2]             ; 0225A0CC b230c211
	cmp      r1, #5                   ; 0225A0D0 050051e3
	blt      .loc_0225A0A4            ; 0225A0D4 f2ffffba
	ldr      r0, [sl, #0xc]           ; 0225A0D8 0c009ae5
	strh     r7, [r0, #0xc]           ; 0225A0DC bc70c0e1
	ldr      r0, [sl, #0xc]           ; 0225A0E0 0c009ae5
	add      r0, r0, #0x10            ; 0225A0E4 100080e2
	str      r0, [sl, #0xc]           ; 0225A0E8 0c008ae5
.loc_0225A0EC:
	ldrsh    r0, [sp, #0xac]          ; 0225A0EC fc0adde1
	mov      sl, #0                   ; 0225A0F0 00a0a0e3
	mov      r1, sl                   ; 0225A0F4 0a10a0e1
	str      r0, [sp]                 ; 0225A0F8 00008de5
	ldrsh    r2, [sp, #0xae]          ; 0225A0FC fe2adde1
	mov      r0, #0x12                ; 0225A100 1200a0e3
	str      r2, [sp, #4]             ; 0225A104 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225A108 f02bdde1
	str      r2, [sp, #8]             ; 0225A10C 08208de5
	str      sl, [sp, #0xc]           ; 0225A110 0ca08de5
	ldrsh    r2, [sp, #0xa8]          ; 0225A114 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225A118 fa3adde1
	bl       BattleStepAdd            ; 0225A11C 35f5ffeb
	ldr      r1, [pc, #-0x5ec]        ; 0225A120 ec151fe5
.loc_0225A124:
	lsl      r2, sl, #1               ; 0225A124 8a20a0e1
	ldrsh    r0, [r6, r2]             ; 0225A128 f20096e1
	cmp      r0, #0                   ; 0225A12C 000050e3
	beq      .loc_0225A140            ; 0225A130 0200000a
	ldr      r0, [sb, sl, lsl #2]     ; 0225A134 0a0199e7
	cmp      r0, #1                   ; 0225A138 010050e3
	strheq   r1, [r5, r2]             ; 0225A13C b2108501
.loc_0225A140:
	add      r0, sl, #1               ; 0225A140 01008ae2
	lsl      r0, r0, #0x10            ; 0225A144 0008a0e1
	asr      sl, r0, #0x10            ; 0225A148 40a8a0e1
	cmp      sl, #5                   ; 0225A14C 05005ae3
	add      fp, sp, #0x80            ; 0225A150 80b08de2
	ldr      r4, [pc, #-0x648]        ; 0225A154 48461fe5
	blt      .loc_0225A124            ; 0225A158 f1ffffba
	ldrsh    r2, [sp, #0x98]          ; 0225A15C f829dde1
	ldrsh    r1, [sp, #0x9a]          ; 0225A160 fa19dde1
	ldrsh    r0, [sp, #0x9c]          ; 0225A164 fc09dde1
	str      r2, [sp]                 ; 0225A168 00208de5
	str      r1, [sp, #4]             ; 0225A16C 04108de5
	mov      sb, #0                   ; 0225A170 0090a0e3
	str      r0, [sp, #8]             ; 0225A174 08008de5
	mvn      r0, #0                   ; 0225A178 0000e0e3
	str      r0, [sp, #0xc]           ; 0225A17C 0c008de5
	ldrsh    r2, [sp, #0x94]          ; 0225A180 f429dde1
	ldrsh    r3, [sp, #0x96]          ; 0225A184 f639dde1
	mov      r1, sb                   ; 0225A188 0910a0e1
	mov      r0, #0x15                ; 0225A18C 1500a0e3
	bl       BattleStepAdd            ; 0225A190 18f5ffeb
	ldrsh    r2, [r8, #4]             ; 0225A194 f420d8e1
	ldr      r1, [pc, #-0x680]        ; 0225A198 80161fe5
	mov      r3, sb                   ; 0225A19C 0930a0e1
	mov      r5, #4                   ; 0225A1A0 0450a0e3
.loc_0225A1A4:
	lsl      r0, r3, #1               ; 0225A1A4 8300a0e1
	ldrsh    r0, [r4, r0]             ; 0225A1A8 f00094e1
	cmp      r2, r0                   ; 0225A1AC 000052e1
	add      r0, r3, #1               ; 0225A1B0 010083e2
	lsl      r0, r0, #0x10            ; 0225A1B4 0008a0e1
	andeq    sb, r3, #0xff            ; 0225A1B8 ff900302
	asr      r3, r0, #0x10            ; 0225A1BC 4038a0e1
	cmp      r3, #5                   ; 0225A1C0 050053e3
	blt      .loc_0225A1A4            ; 0225A1C4 f6ffffba
	mov      r0, #0                   ; 0225A1C8 0000a0e3
	mov      r3, r0                   ; 0225A1CC 0030a0e1
.loc_0225A1D0:
	ldr      r2, [fp, r3, lsl #2]     ; 0225A1D0 03219be7
	cmp      r2, #0                   ; 0225A1D4 000052e3
	lslne    r2, r3, #1               ; 0225A1D8 8320a011
	ldrshne  r2, [r6, r2]             ; 0225A1DC f2209611
	addne    r0, r0, r2               ; 0225A1E0 02008010
	add      r2, r3, #1               ; 0225A1E4 012083e2
	lsl      r2, r2, #0x10            ; 0225A1E8 0228a0e1
	asr      r3, r2, #0x10            ; 0225A1EC 4238a0e1
	cmp      r3, #5                   ; 0225A1F0 050053e3
	blt      .loc_0225A1D0            ; 0225A1F4 f5ffffba
	strh     r7, [sp, #0xb0]          ; 0225A1F8 b07bcde1
	cmp      r0, r1                   ; 0225A1FC 010050e1
	movgt    r0, r1                   ; 0225A200 0100a0c1
	ldrsh    r1, [sp, #0xb0]          ; 0225A204 f01bdde1
	cmp      r0, #0                   ; 0225A208 000050e3
	strh     r1, [sp, #0xae]          ; 0225A20C be1acde1
	strh     r1, [sp, #0xac]          ; 0225A210 bc1acde1
	strh     r1, [sp, #0xaa]          ; 0225A214 ba1acde1
	strh     r1, [sp, #0xa8]          ; 0225A218 b81acde1
	beq      .loc_0225B124            ; 0225A21C c003000a
	cmp      r0, #2                   ; 0225A220 020050e3
	movlt    r0, #2                   ; 0225A224 0200a0b3
	add      r0, r0, r0, lsr #31      ; 0225A228 a00f80e0
	asr      r0, r0, #1               ; 0225A22C c000a0e1
	rsb      r3, r0, #0               ; 0225A230 003060e2
	lsl      r2, sb, #1               ; 0225A234 8920a0e1
	strh     r3, [r6, r2]             ; 0225A238 b23086e1
	mov      r0, r5                   ; 0225A23C 0500a0e1
	mov      r1, r7                   ; 0225A240 0710a0e1
	mov      r2, #1                   ; 0225A244 0120a0e3
	bl       BattleStepAdd            ; 0225A248 eaf4ffeb
	ldrsh    r2, [sp, #0xac]          ; 0225A24C fc2adde1
	mov      r1, r7                   ; 0225A250 0710a0e1
	mov      r0, #7                   ; 0225A254 0700a0e3
.loc_0225A258:
	str      r2, [sp]                 ; 0225A258 00208de5
	ldrsh    r2, [sp, #0xae]          ; 0225A25C fe2adde1
	str      r2, [sp, #4]             ; 0225A260 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225A264 f02bdde1
	str      r2, [sp, #8]             ; 0225A268 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 0225A26C f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225A270 fa3adde1
	bl       BattleStepAdd            ; 0225A274 dff4ffeb
	mov      r0, r5                   ; 0225A278 0500a0e1
	mov      r1, r7                   ; 0225A27C 0710a0e1
	mov      r2, r7                   ; 0225A280 0720a0e1
.loc_0225A284:
	b        .loc_0225B120            ; 0225A284 a50300ea
.loc_0225A288:
	cmp      r6, #0                   ; 0225A288 000056e3
	eorlt    r5, r5, #1               ; 0225A28C 015025b2
	mov      sl, #0                   ; 0225A290 00a0a0e3
	mov      r0, #1                   ; 0225A294 0100a0e3
	cmp      r5, #0                   ; 0225A298 000055e3
	movne    r0, #0                   ; 0225A29C 0000a013
	mov      r1, sl                   ; 0225A2A0 0a10a0e1
	and      r0, r0, #0xff            ; 0225A2A4 ff0000e2
	bl       BattleGetTargets         ; 0225A2A8 51d8ffeb
	ldrb     r1, [r8, #6]             ; 0225A2AC 0610d8e5
	mov      r4, sl                   ; 0225A2B0 0a40a0e1
	sub      r8, sl, #1               ; 0225A2B4 01804ae2
	and      ip, r0, r1               ; 0225A2B8 01c000e0
	add      r3, sp, #0xa8            ; 0225A2BC a8308de2
	mov      lr, #1                   ; 0225A2C0 01e0a0e3
	mvn      r2, #0                   ; 0225A2C4 0020e0e3
.loc_0225A2C8:
	lsl      r0, r4, #1               ; 0225A2C8 8400a0e1
	mov      r1, #0                   ; 0225A2CC 0010a0e3
	tst      ip, lr, lsl r4           ; 0225A2D0 1e041ce1
	strh     r1, [r3, r0]             ; 0225A2D4 b01083e1
	beq      .loc_0225A360            ; 0225A2D8 2000000a
	ldr      r1, [pc, #-0x7ac]        ; 0225A2DC ac171fe5
	ldr      r1, [r1, r4, lsl #2]     ; 0225A2E0 041191e7
	cmp      r1, #0                   ; 0225A2E4 000051e3
	bne      .loc_0225A360            ; 0225A2E8 1c00001a
	ldr      r1, [sp, #0x40]          ; 0225A2EC 40109de5
	cmp      r1, #0                   ; 0225A2F0 000051e3
	beq      .loc_0225A35C            ; 0225A2F4 1800000a
	ldr      r1, [pc, #-0x7d0]        ; 0225A2F8 d0171fe5
	cmp      r5, #0                   ; 0225A2FC 000055e3
	ldreq    r1, [pc, #-0x7f4]        ; 0225A300 f4171f05
	ldrsh    sb, [r1, r0]             ; 0225A304 f09091e1
	cmp      sb, #0                   ; 0225A308 000059e3
	blt      .loc_0225A35C            ; 0225A30C 120000ba
	ldr      r0, [pc, #-0x808]        ; 0225A310 08081fe5
	mov      r1, #0x114               ; 0225A314 451fa0e3
	smlabb   r0, sb, r1, r0           ; 0225A318 890100e1
	ldrsb    r0, [r0, #0x6f]          ; 0225A31C df06d0e1
	mov      fp, #1                   ; 0225A320 01b0a0e3
	cmp      r0, #2                   ; 0225A324 020050e3
	blt      .loc_0225A338            ; 0225A328 020000ba
	cmp      sb, r8                   ; 0225A32C 080059e1
	cmpne    sb, r2                   ; 0225A330 02005911
	moveq    fp, #0                   ; 0225A334 00b0a003
.loc_0225A338:
	cmp      fp, #0                   ; 0225A338 00005be3
	ldrne    r0, [pc, #-0x840]        ; 0225A33C 40081f15
	ldrne    r0, [r0, r4, lsl #2]     ; 0225A340 04019017
	cmpne    r0, #0                   ; 0225A344 00005013
	lslne    r0, r4, #1               ; 0225A348 8400a011
	strhne   r6, [r3, r0]             ; 0225A34C b0608311
	addne    r0, sl, #1               ; 0225A350 01008a12
	lslne    r0, r0, #0x10            ; 0225A354 0008a011
	asrne    sl, r0, #0x10            ; 0225A358 40a8a011
.loc_0225A35C:
	mov      r8, sb                   ; 0225A35C 0980a0e1
.loc_0225A360:
	add      r0, r4, #1               ; 0225A360 010084e2
	lsl      r0, r0, #0x10            ; 0225A364 0008a0e1
	asr      r4, r0, #0x10            ; 0225A368 4048a0e1
	cmp      r4, #5                   ; 0225A36C 050054e3
	blt      .loc_0225A2C8            ; 0225A370 d4ffffba
	mov      r8, #0                   ; 0225A374 0080a0e3
	cmp      r7, #3                   ; 0225A378 030057e3
	moveq    r4, r8                   ; 0225A37C 0840a001
	cmp      r7, #4                   ; 0225A380 040057e3
	moveq    r4, #1                   ; 0225A384 0140a003
	cmp      r7, #5                   ; 0225A388 050057e3
	moveq    r4, #2                   ; 0225A38C 0240a003
	mov      sb, #0x10                ; 0225A390 1090a0e3
	mov      r6, #4                   ; 0225A394 0460a0e3
	cmp      sl, #0                   ; 0225A398 00005ae3
	beq      .loc_0225B124            ; 0225A39C 6003000a
	cmp      r5, #0                   ; 0225A3A0 000055e3
	mov      r2, #1                   ; 0225A3A4 0120a0e3
	beq      .loc_0225A3F0            ; 0225A3A8 1000000a
	mov      r0, sb                   ; 0225A3AC 0900a0e1
	mov      r1, r8                   ; 0225A3B0 0810a0e1
	bl       BattleStepAdd            ; 0225A3B4 8ff4ffeb
	ldrsh    r2, [sp, #0xac]          ; 0225A3B8 fc2adde1
	mov      r1, r8                   ; 0225A3BC 0810a0e1
	mov      r0, #0x14                ; 0225A3C0 1400a0e3
	str      r2, [sp]                 ; 0225A3C4 00208de5
	ldrsh    r2, [sp, #0xae]          ; 0225A3C8 fe2adde1
	str      r2, [sp, #4]             ; 0225A3CC 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225A3D0 f02bdde1
	str      r2, [sp, #8]             ; 0225A3D4 08208de5
	str      r4, [sp, #0xc]           ; 0225A3D8 0c408de5
	ldrsh    r2, [sp, #0xa8]          ; 0225A3DC f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225A3E0 fa3adde1
	bl       BattleStepAdd            ; 0225A3E4 83f4ffeb
	mov      r0, sb                   ; 0225A3E8 0900a0e1
	b        .loc_0225A430            ; 0225A3EC 0f0000ea
.loc_0225A3F0:
	mov      r0, r6                   ; 0225A3F0 0600a0e1
	mov      r1, r8                   ; 0225A3F4 0810a0e1
	bl       BattleStepAdd            ; 0225A3F8 7ef4ffeb
	ldrsh    r2, [sp, #0xac]          ; 0225A3FC fc2adde1
	mov      r1, r8                   ; 0225A400 0810a0e1
	mov      r0, #8                   ; 0225A404 0800a0e3
	str      r2, [sp]                 ; 0225A408 00208de5
	ldrsh    r2, [sp, #0xae]          ; 0225A40C fe2adde1
	str      r2, [sp, #4]             ; 0225A410 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225A414 f02bdde1
	str      r2, [sp, #8]             ; 0225A418 08208de5
	str      r4, [sp, #0xc]           ; 0225A41C 0c408de5
	ldrsh    r2, [sp, #0xa8]          ; 0225A420 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225A424 fa3adde1
	bl       BattleStepAdd            ; 0225A428 72f4ffeb
	mov      r0, r6                   ; 0225A42C 0600a0e1
.loc_0225A430:
	mov      r1, r8                   ; 0225A430 0810a0e1
	mov      r2, r8                   ; 0225A434 0820a0e1
	bl       BattleStepAdd            ; 0225A438 6ef4ffeb
	cmp      r7, #5                   ; 0225A43C 050057e3
	bne      .loc_0225B124            ; 0225A440 3703001a
	mov      r1, #0                   ; 0225A444 0010a0e3
	mov      r2, r1                   ; 0225A448 0120a0e1
	mov      r0, #0x1e                ; 0225A44C 1e00a0e3
	b        .loc_0225A284            ; 0225A450 8bffffea
.loc_0225A454:
	mov      r6, #1                   ; 0225A454 0160a0e3
	cmp      r5, #0                   ; 0225A458 000055e3
	moveq    r4, r6                   ; 0225A45C 0640a001
	mov      sl, #0                   ; 0225A460 00a0a0e3
	mov      r1, sl                   ; 0225A464 0a10a0e1
	and      r0, r4, #0xff            ; 0225A468 ff0004e2
	ldr      fp, [pc, #-0x960]        ; 0225A46C 60b91fe5
	ldr      r7, [pc, #-0x948]        ; 0225A470 48791fe5
	bl       BattleGetTargets         ; 0225A474 ded7ffeb
	ldrb     r3, [r8, #6]             ; 0225A478 0630d8e5
	ldr      r2, [pc, #0xcb8]         ; 0225A47C b82c9fe5
	add      r1, sp, #0x94            ; 0225A480 94108de2
.loc_0225A484:
	lsl      r4, sl, #1               ; 0225A484 8a40a0e1
	cmp      r5, #0                   ; 0225A488 000055e3
	ldrshne  sb, [r7, r4]             ; 0225A48C f4909711
	ldrsheq  sb, [fp, r4]             ; 0225A490 f4909b01
	tst      r3, r6, lsl sl           ; 0225A494 160a13e1
	beq      .loc_0225A4C8            ; 0225A498 0a00000a
	tst      r0, r6, lsl sl           ; 0225A49C 160a10e1
	beq      .loc_0225A4C8            ; 0225A4A0 0800000a
	cmp      sb, #0                   ; 0225A4A4 000059e3
	blt      .loc_0225A4C8            ; 0225A4A8 060000ba
	ldr      r4, [pc, #-0x9a4]        ; 0225A4AC a4491fe5
	mov      r8, #0x114               ; 0225A4B0 458fa0e3
	smlabb   r4, sb, r8, r4           ; 0225A4B4 894804e1
	ldr      r4, [r4, #0x34]          ; 0225A4B8 344094e5
	cmp      r4, #0                   ; 0225A4BC 000054e3
	lslne    r4, sl, #1               ; 0225A4C0 8a40a011
	strhne   r2, [r1, r4]             ; 0225A4C4 b4208111
.loc_0225A4C8:
	add      r4, sl, #1               ; 0225A4C8 01408ae2
	lsl      r4, r4, #0x10            ; 0225A4CC 0448a0e1
	asr      sl, r4, #0x10            ; 0225A4D0 44a8a0e1
	cmp      sl, #5                   ; 0225A4D4 05005ae3
	blt      .loc_0225A484            ; 0225A4D8 e9ffffba
	cmp      r5, #0                   ; 0225A4DC 000055e3
	mov      r7, #0x10                ; 0225A4E0 1070a0e3
	mov      r4, #4                   ; 0225A4E4 0440a0e3
	mov      r5, #1                   ; 0225A4E8 0150a0e3
	mov      r6, #0                   ; 0225A4EC 0060a0e3
	beq      .loc_0225A540            ; 0225A4F0 1200000a
	mov      r0, r7                   ; 0225A4F4 0700a0e1
	mov      r1, r6                   ; 0225A4F8 0610a0e1
	mov      r2, r5                   ; 0225A4FC 0520a0e1
	bl       BattleStepAdd            ; 0225A500 3cf4ffeb
	ldrsh    r2, [sp, #0x98]          ; 0225A504 f829dde1
	ldrsh    r1, [sp, #0x9a]          ; 0225A508 fa19dde1
	ldrsh    r0, [sp, #0x9c]          ; 0225A50C fc09dde1
	str      r2, [sp]                 ; 0225A510 00208de5
	str      r1, [sp, #4]             ; 0225A514 04108de5
	str      r0, [sp, #8]             ; 0225A518 08008de5
	sub      r4, r5, #2               ; 0225A51C 024045e2
	ldrsh    r2, [sp, #0x94]          ; 0225A520 f429dde1
	ldrsh    r3, [sp, #0x96]          ; 0225A524 f639dde1
	mov      r1, r6                   ; 0225A528 0610a0e1
	mov      r0, #0x15                ; 0225A52C 1500a0e3
	str      r4, [sp, #0xc]           ; 0225A530 0c408de5
	bl       BattleStepAdd            ; 0225A534 2ff4ffeb
	mov      r0, r7                   ; 0225A538 0700a0e1
	b        .loc_0225A588            ; 0225A53C 110000ea
.loc_0225A540:
	mov      r0, r4                   ; 0225A540 0400a0e1
	mov      r1, r6                   ; 0225A544 0610a0e1
	mov      r2, r5                   ; 0225A548 0520a0e1
	bl       BattleStepAdd            ; 0225A54C 29f4ffeb
	ldrsh    r2, [sp, #0x98]          ; 0225A550 f829dde1
	ldrsh    r1, [sp, #0x9a]          ; 0225A554 fa19dde1
	ldrsh    r0, [sp, #0x9c]          ; 0225A558 fc09dde1
	str      r2, [sp]                 ; 0225A55C 00208de5
	str      r1, [sp, #4]             ; 0225A560 04108de5
	str      r0, [sp, #8]             ; 0225A564 08008de5
	sub      r5, r5, #2               ; 0225A568 025045e2
	ldrsh    r2, [sp, #0x94]          ; 0225A56C f429dde1
	ldrsh    r3, [sp, #0x96]          ; 0225A570 f639dde1
	mov      r1, r6                   ; 0225A574 0610a0e1
	mov      r0, #9                   ; 0225A578 0900a0e3
	str      r5, [sp, #0xc]           ; 0225A57C 0c508de5
	bl       BattleStepAdd            ; 0225A580 1cf4ffeb
	mov      r0, r4                   ; 0225A584 0400a0e1
.loc_0225A588:
	mov      r1, r6                   ; 0225A588 0610a0e1
	mov      r2, r6                   ; 0225A58C 0620a0e1
	bl       BattleStepAdd            ; 0225A590 18f4ffeb
	b        .loc_0225B118            ; 0225A594 df0200ea
.loc_0225A598:
	ldr      r0, [sp, #0x1c]          ; 0225A598 1c009de5
	mvn      r2, #0                   ; 0225A59C 0020e0e3
	ldr      r1, [r0]                 ; 0225A5A0 001090e5
	mov      r0, r5                   ; 0225A5A4 0500a0e1
	ldrb     r3, [r1, #0x10]          ; 0225A5A8 1030d1e5
	mov      r1, r4                   ; 0225A5AC 0410a0e1
	str      r2, [sp, #0x10]          ; 0225A5B0 10208de5
	add      r2, r3, #1               ; 0225A5B4 012083e2
	lsl      r2, r2, #0x10            ; 0225A5B8 0228a0e1
	asr      r2, r2, #0x10            ; 0225A5BC 4228a0e1
	str      r2, [sp, #0x20]          ; 0225A5C0 20208de5
	bl       BattleGetTargets         ; 0225A5C4 8ad7ffeb
	str      r4, [sp, #0x14]          ; 0225A5C8 14408de5
	str      r0, [sp, #0x18]          ; 0225A5CC 18008de5
	ldr      r0, [sp, #0x10]          ; 0225A5D0 10009de5
	str      r0, [sp, #0x34]          ; 0225A5D4 34008de5
	add      fp, r0, #0x3e8           ; 0225A5D8 fabf80e2
	ldr      r0, [pc, #0xb5c]         ; 0225A5DC 5c0b9fe5
	sub      r0, r0, #1               ; 0225A5E0 010040e2
	str      r0, [sp, #0x24]          ; 0225A5E4 24008de5
	ldr      r0, [pc, #0xb50]         ; 0225A5E8 500b9fe5
	add      r0, r0, #3               ; 0225A5EC 030080e2
	str      r0, [sp, #0x28]          ; 0225A5F0 28008de5
	ldr      r0, [pc, #0xb44]         ; 0225A5F4 440b9fe5
	add      r0, r0, #2               ; 0225A5F8 020080e2
	str      r0, [sp, #0x2c]          ; 0225A5FC 2c008de5
	ldr      r0, [pc, #0xb38]         ; 0225A600 380b9fe5
	add      r0, r0, #1               ; 0225A604 010080e2
	str      r0, [sp, #0x30]          ; 0225A608 30008de5
	ldr      r0, [sp, #0x10]          ; 0225A60C 10009de5
	add      r0, r0, #0x3e8           ; 0225A610 fa0f80e2
	str      r0, [sp, #0x38]          ; 0225A614 38008de5
	ldr      r0, [sp, #0x10]          ; 0225A618 10009de5
	add      r0, r0, #0x3e8           ; 0225A61C fa0f80e2
	str      r0, [sp, #0x3c]          ; 0225A620 3c008de5
.loc_0225A624:
	ldr      r0, [pc, #-0xb04]        ; 0225A624 040b1fe5
	ldr      sl, [sp, #0x14]          ; 0225A628 14a09de5
	ldr      r0, [r0]                 ; 0225A62C 000090e5
	cmp      r0, #0                   ; 0225A630 000050e3
	beq      .loc_0225A64C            ; 0225A634 0400000a
	cmp      r5, #0                   ; 0225A638 000055e3
	moveq    r0, sl                   ; 0225A63C 0a00a001
	rsbeq    r0, r0, #4               ; 0225A640 04006002
	lsleq    r0, r0, #0x10            ; 0225A644 0008a001
	asreq    sl, r0, #0x10            ; 0225A648 40a8a001
.loc_0225A64C:
	ldr      r0, [pc, #-0xb54]        ; 0225A64C 540b1fe5
	ldr      r1, [r0, #0xc]           ; 0225A650 0c1090e5
	lsl      r0, sl, #1               ; 0225A654 8a00a0e1
	add      r2, r1, sl, lsl #1       ; 0225A658 8a2081e0
	mov      r1, #0                   ; 0225A65C 0010a0e3
	strh     r1, [r2, #2]             ; 0225A660 b210c2e1
	ldrb     r2, [r8, #6]             ; 0225A664 0620d8e5
	ldr      r1, [sp, #0x18]          ; 0225A668 18109de5
	and      r2, r1, r2               ; 0225A66C 022001e0
	mov      r1, #1                   ; 0225A670 0110a0e3
	tst      r2, r1, lsl sl           ; 0225A674 110a12e1
	beq      .loc_0225A8D8            ; 0225A678 9600000a
	ldr      r1, [pc, #-0xb4c]        ; 0225A67C 4c1b1fe5
	ldr      r1, [r1, sl, lsl #2]     ; 0225A680 0a1191e7
	cmp      r1, #0                   ; 0225A684 000051e3
	bne      .loc_0225A8D8            ; 0225A688 9200001a
	ldr      r1, [pc, #-0xb80]        ; 0225A68C 801b1fe5
	cmp      r5, #0                   ; 0225A690 000055e3
	ldreq    r1, [pc, #-0xb6c]        ; 0225A694 6c1b1f05
	ldrsh    sb, [r1, r0]             ; 0225A698 f09091e1
	cmp      sb, #0                   ; 0225A69C 000059e3
	blt      .loc_0225A8D8            ; 0225A6A0 8c0000ba
	ldr      r0, [pc, #-0xb9c]        ; 0225A6A4 9c0b1fe5
	mov      r1, #0x114               ; 0225A6A8 451fa0e3
	mla      r3, sb, r1, r0           ; 0225A6AC 990123e0
	ldrsb    r0, [r3, #0x6f]          ; 0225A6B0 df06d3e1
	mov      ip, #1                   ; 0225A6B4 01c0a0e3
	cmp      r0, #2                   ; 0225A6B8 020050e3
	blt      .loc_0225A6D4            ; 0225A6BC 040000ba
	ldr      r0, [sp, #0x10]          ; 0225A6C0 10009de5
	cmp      sb, r0                   ; 0225A6C4 000059e1
	ldrne    r0, [sp, #0x34]          ; 0225A6C8 34009d15
	cmpne    sb, r0                   ; 0225A6CC 00005911
	moveq    ip, #0                   ; 0225A6D0 00c0a003
.loc_0225A6D4:
	ldr      r0, [sp, #0x1c]          ; 0225A6D4 1c009de5
	ldrsh    lr, [r8, #4]             ; 0225A6D8 f4e0d8e1
	ldr      r0, [r0]                 ; 0225A6DC 000090e5
	mov      r1, #0x114               ; 0225A6E0 451fa0e3
	ldrb     r2, [r0, #0x10]          ; 0225A6E4 1020d0e5
	ldr      r0, [pc, #-0xbe0]        ; 0225A6E8 e00b1fe5
	smlabb   r0, lr, r1, r0           ; 0225A6EC 8e0100e1
	add      r1, r2, #1               ; 0225A6F0 011082e2
	lsl      r1, r1, #0x10            ; 0225A6F4 0118a0e1
	asr      r1, r1, #0x10            ; 0225A6F8 4118a0e1
	str      r1, [sp, #0x20]          ; 0225A6FC 20108de5
	ldrsh    r1, [r0, #0xe0]          ; 0225A700 f01ed0e1
	cmp      r1, #0                   ; 0225A704 000051e3
	ldrne    r0, [sp, #0x20]          ; 0225A708 20009d15
	addne    r0, r0, r1               ; 0225A70C 01008010
	lslne    r0, r0, #0x10            ; 0225A710 0008a011
	asrne    r0, r0, #0x10            ; 0225A714 4008a011
	strne    r0, [sp, #0x20]          ; 0225A718 20008d15
	cmp      ip, #0                   ; 0225A71C 00005ce3
	beq      .loc_0225A8D8            ; 0225A720 6c00000a
	cmp      r7, #9                   ; 0225A724 090057e3
	mov      r1, #0                   ; 0225A728 0010a0e3
	bne      .loc_0225A754            ; 0225A72C 0800001a
	add      r0, r3, #0x100           ; 0225A730 010c83e2
	ldrsh    r1, [r0, #8]             ; 0225A734 f810d0e1
	ldrsh    r2, [r3, #0xd4]          ; 0225A738 f42dd3e1
	ldrb     r0, [r3, #0x74]          ; 0225A73C 7400d3e5
	add      r1, r2, r1               ; 0225A740 011082e0
	cmp      r0, #1                   ; 0225A744 010050e3
	lsl      r0, r1, #0x10            ; 0225A748 0108a0e1
	asr      r1, r0, #0x10            ; 0225A74C 4018a0e1
	moveq    r1, fp                   ; 0225A750 0b10a001
.loc_0225A754:
	cmp      r7, #8                   ; 0225A754 080057e3
	bne      .loc_0225A780            ; 0225A758 0800001a
	add      r0, r3, #0x100           ; 0225A75C 010c83e2
	ldrsh    r1, [r0, #0xa]           ; 0225A760 fa10d0e1
	ldrsh    r2, [r3, #0xd6]          ; 0225A764 f62dd3e1
	ldrb     r0, [r3, #0x74]          ; 0225A768 7400d3e5
	add      r1, r2, r1               ; 0225A76C 011082e0
	cmp      r0, #2                   ; 0225A770 020050e3
	lsl      r0, r1, #0x10            ; 0225A774 0108a0e1
	asr      r1, r0, #0x10            ; 0225A778 4018a0e1
	moveq    r1, fp                   ; 0225A77C 0b10a001
.loc_0225A780:
	cmp      r7, #0xb                 ; 0225A780 0b0057e3
	bne      .loc_0225A7AC            ; 0225A784 0800001a
	add      r0, r3, #0x100           ; 0225A788 010c83e2
	ldrsh    r1, [r0, #0x10]          ; 0225A78C f011d0e1
	ldrsh    r2, [r3, #0xdc]          ; 0225A790 fc2dd3e1
	ldrb     r0, [r3, #0x74]          ; 0225A794 7400d3e5
	add      r1, r2, r1               ; 0225A798 011082e0
	cmp      r0, #5                   ; 0225A79C 050050e3
	lsl      r0, r1, #0x10            ; 0225A7A0 0108a0e1
	asr      r1, r0, #0x10            ; 0225A7A4 4018a0e1
	moveq    r1, fp                   ; 0225A7A8 0b10a001
.loc_0225A7AC:
	cmp      r7, #0xa                 ; 0225A7AC 0a0057e3
	bne      .loc_0225A7D8            ; 0225A7B0 0800001a
	add      r0, r3, #0x100           ; 0225A7B4 010c83e2
	ldrsh    r1, [r0, #0xe]           ; 0225A7B8 fe10d0e1
	ldrsh    r2, [r3, #0xda]          ; 0225A7BC fa2dd3e1
	ldrb     r0, [r3, #0x74]          ; 0225A7C0 7400d3e5
	add      r1, r2, r1               ; 0225A7C4 011082e0
	cmp      r0, #4                   ; 0225A7C8 040050e3
	lsl      r0, r1, #0x10            ; 0225A7CC 0108a0e1
	asr      r1, r0, #0x10            ; 0225A7D0 4018a0e1
	moveq    r1, fp                   ; 0225A7D4 0b10a001
.loc_0225A7D8:
	cmp      r7, #7                   ; 0225A7D8 070057e3
	bne      .loc_0225A7F8            ; 0225A7DC 0500001a
	ldrsh    r1, [r3, #0xd8]          ; 0225A7E0 f81dd3e1
	add      r0, r3, #0x100           ; 0225A7E4 010c83e2
	ldrsh    r0, [r0, #0xc]           ; 0225A7E8 fc00d0e1
	add      r0, r1, r0               ; 0225A7EC 000081e0
	lsl      r0, r0, #0x10            ; 0225A7F0 0008a0e1
	asr      r1, r0, #0x10            ; 0225A7F4 4018a0e1
.loc_0225A7F8:
	ldr      r0, [sp, #0x38]          ; 0225A7F8 38009de5
	cmp      r1, r0                   ; 0225A7FC 000051e1
	bge      .loc_0225A8DC            ; 0225A800 350000aa
	ldr      r0, [sp, #0x3c]          ; 0225A804 3c009de5
	sub      r0, r0, r1               ; 0225A808 010040e0
	smulbb   r2, r6, r0               ; 0225A80C 860062e1
	ldr      r0, [pc, #0x92c]         ; 0225A810 2c099fe5
	smull    r1, r3, r0, r2           ; 0225A814 9012c3e0
	add      r3, r2, r3               ; 0225A818 033082e0
	lsr      r0, r2, #0x1f            ; 0225A81C a20fa0e1
	add      r3, r0, r3, asr #9       ; 0225A820 c33480e0
	lsl      r0, r3, #0x10            ; 0225A824 0308a0e1
	asr      r6, r0, #0x10            ; 0225A828 4068a0e1
	bl       BattleRandom             ; 0225A82C f5d4ffeb
	ldr      r2, [pc, #0x910]         ; 0225A830 10299fe5
	smull    r3, r1, r2, r0           ; 0225A834 9230c1e0
	lsr      r2, r0, #0x1f            ; 0225A838 a02fa0e1
	add      r1, r2, r1, asr #6       ; 0225A83C 411382e0
	mov      r2, #0x3e8               ; 0225A840 fa2fa0e3
	smull    r1, r3, r2, r1           ; 0225A844 9211c3e0
	sub      r1, r0, r1               ; 0225A848 011040e0
	lsl      r0, r1, #0x10            ; 0225A84C 0108a0e1
	cmp      r6, r0, asr #16          ; 0225A850 400856e1
	ble      .loc_0225A8D8            ; 0225A854 1f0000da
	ldr      r0, [pc, #-0xd5c]        ; 0225A858 5c0d1fe5
	ldr      r0, [r0, sl, lsl #2]     ; 0225A85C 0a0190e7
	cmp      r0, #0                   ; 0225A860 000050e3
	beq      .loc_0225A8D8            ; 0225A864 1b00000a
	cmp      r7, #8                   ; 0225A868 080057e3
	ldreq    r1, [pc, #0x8cc]         ; 0225A86C cc189f05
	lsleq    r2, sl, #1               ; 0225A870 8a20a001
	addeq    r0, sp, #0x94            ; 0225A874 94008d02
	strheq   r1, [r0, r2]             ; 0225A878 b2108001
	cmp      r7, #9                   ; 0225A87C 090057e3
	ldreq    r1, [sp, #0x24]          ; 0225A880 24109d05
	lsleq    r2, sl, #1               ; 0225A884 8a20a001
	addeq    r0, sp, #0x94            ; 0225A888 94008d02
	strheq   r1, [r0, r2]             ; 0225A88C b2108001
	cmp      r7, #0xb                 ; 0225A890 0b0057e3
	ldreq    r1, [sp, #0x28]          ; 0225A894 28109d05
	lsleq    r2, sl, #1               ; 0225A898 8a20a001
	addeq    r0, sp, #0x94            ; 0225A89C 94008d02
	strheq   r1, [r0, r2]             ; 0225A8A0 b2108001
	cmp      r7, #0xa                 ; 0225A8A4 0a0057e3
	ldreq    r1, [sp, #0x2c]          ; 0225A8A8 2c109d05
	lsleq    r2, sl, #1               ; 0225A8AC 8a20a001
	addeq    r0, sp, #0x94            ; 0225A8B0 94008d02
	strheq   r1, [r0, r2]             ; 0225A8B4 b2108001
	cmp      r7, #7                   ; 0225A8B8 070057e3
	ldreq    r1, [sp, #0x30]          ; 0225A8BC 30109d05
	lsleq    r2, sl, #1               ; 0225A8C0 8a20a001
	addeq    r0, sp, #0x94            ; 0225A8C4 94008d02
	strheq   r1, [r0, r2]             ; 0225A8C8 b2108001
	add      r0, r4, #1               ; 0225A8CC 010084e2
	lsl      r0, r0, #0x10            ; 0225A8D0 0008a0e1
	asr      r4, r0, #0x10            ; 0225A8D4 4048a0e1
.loc_0225A8D8:
	str      sb, [sp, #0x10]          ; 0225A8D8 10908de5
.loc_0225A8DC:
	ldr      r0, [sp, #0x14]          ; 0225A8DC 14009de5
	add      r0, r0, #1               ; 0225A8E0 010080e2
	lsl      r0, r0, #0x10            ; 0225A8E4 0008a0e1
	asr      r0, r0, #0x10            ; 0225A8E8 4008a0e1
	str      r0, [sp, #0x14]          ; 0225A8EC 14008de5
	cmp      r0, #5                   ; 0225A8F0 050050e3
	blt      .loc_0225A624            ; 0225A8F4 4affffba
	cmp      r4, #0                   ; 0225A8F8 000054e3
	mov      r6, #0                   ; 0225A8FC 0060a0e3
	beq      .loc_0225B124            ; 0225A900 0702000a
	cmp      r5, #0                   ; 0225A904 000055e3
	beq      .loc_0225A98C            ; 0225A908 1f00000a
	ldrsh    r8, [sp, #0x98]          ; 0225A90C f889dde1
	ldrsh    r5, [sp, #0x9a]          ; 0225A910 fa59dde1
	ldrsh    sb, [sp, #0x96]          ; 0225A914 f699dde1
	ldrsh    sl, [sp, #0x94]          ; 0225A918 f4a9dde1
	str      r8, [sp]                 ; 0225A91C 00808de5
	ldrsh    r4, [sp, #0x9c]          ; 0225A920 fc49dde1
	str      r5, [sp, #4]             ; 0225A924 04508de5
	mov      r1, r6                   ; 0225A928 0610a0e1
	mov      r2, sl                   ; 0225A92C 0a20a0e1
	mov      r3, sb                   ; 0225A930 0930a0e1
	str      r4, [sp, #8]             ; 0225A934 08408de5
	mov      r0, #5                   ; 0225A938 0500a0e3
	bl       BattleStepAdd            ; 0225A93C 2df3ffeb
	str      r8, [sp]                 ; 0225A940 00808de5
	str      r5, [sp, #4]             ; 0225A944 04508de5
	str      r4, [sp, #8]             ; 0225A948 08408de5
	ldr      r4, [sp, #0x20]          ; 0225A94C 20409de5
	mov      r1, r6                   ; 0225A950 0610a0e1
	mov      r2, sl                   ; 0225A954 0a20a0e1
	mov      r3, sb                   ; 0225A958 0930a0e1
	mov      r0, #0xa                 ; 0225A95C 0a00a0e3
	str      r4, [sp, #0xc]           ; 0225A960 0c408de5
	bl       BattleStepAdd            ; 0225A964 23f3ffeb
	cmp      r7, #7                   ; 0225A968 070057e3
	bne      .loc_0225A988            ; 0225A96C 0500001a
	mov      r1, r6                   ; 0225A970 0610a0e1
	mov      r0, #0xc                 ; 0225A974 0c00a0e3
	bl       BattleStepAdd            ; 0225A978 1ef3ffeb
	mov      r1, r6                   ; 0225A97C 0610a0e1
	mov      r0, #0x18                ; 0225A980 1800a0e3
	bl       BattleStepAdd            ; 0225A984 1bf3ffeb
.loc_0225A988:
	b        .loc_0225B118            ; 0225A988 e20100ea
.loc_0225A98C:
	ldrsh    r8, [sp, #0x98]          ; 0225A98C f889dde1
	ldrsh    r5, [sp, #0x9a]          ; 0225A990 fa59dde1
	ldrsh    sb, [sp, #0x96]          ; 0225A994 f699dde1
	ldrsh    sl, [sp, #0x94]          ; 0225A998 f4a9dde1
	str      r8, [sp]                 ; 0225A99C 00808de5
	ldrsh    r4, [sp, #0x9c]          ; 0225A9A0 fc49dde1
	str      r5, [sp, #4]             ; 0225A9A4 04508de5
	mov      r1, r6                   ; 0225A9A8 0610a0e1
	mov      r2, sl                   ; 0225A9AC 0a20a0e1
	mov      r3, sb                   ; 0225A9B0 0930a0e1
	str      r4, [sp, #8]             ; 0225A9B4 08408de5
	mov      r0, #0x11                ; 0225A9B8 1100a0e3
	bl       BattleStepAdd            ; 0225A9BC 0df3ffeb
	str      r8, [sp]                 ; 0225A9C0 00808de5
	str      r5, [sp, #4]             ; 0225A9C4 04508de5
	str      r4, [sp, #8]             ; 0225A9C8 08408de5
	ldr      r4, [sp, #0x20]          ; 0225A9CC 20409de5
	mov      r1, r6                   ; 0225A9D0 0610a0e1
	mov      r2, sl                   ; 0225A9D4 0a20a0e1
	mov      r3, sb                   ; 0225A9D8 0930a0e1
	mov      r0, #0x16                ; 0225A9DC 1600a0e3
	str      r4, [sp, #0xc]           ; 0225A9E0 0c408de5
	bl       BattleStepAdd            ; 0225A9E4 03f3ffeb
	cmp      r7, #7                   ; 0225A9E8 070057e3
	bne      .loc_0225AA08            ; 0225A9EC 0500001a
	mov      r1, r6                   ; 0225A9F0 0610a0e1
	mov      r0, #0xc                 ; 0225A9F4 0c00a0e3
	bl       BattleStepAdd            ; 0225A9F8 fef2ffeb
	mov      r1, r6                   ; 0225A9FC 0610a0e1
	mov      r0, #0x18                ; 0225AA00 1800a0e3
	bl       BattleStepAdd            ; 0225AA04 fbf2ffeb
.loc_0225AA08:
	b        .loc_0225B118            ; 0225AA08 c20100ea
.loc_0225AA0C:
	ldr      r0, [sp, #0x40]          ; 0225AA0C 40009de5
	ldr      lr, [pc, #-0xee8]        ; 0225AA10 e8ee1fe5
	cmp      r0, #0                   ; 0225AA14 000050e3
	ldr      r0, [pc, #-0xf10]        ; 0225AA18 100f1fe5
	mov      r3, #0x114               ; 0225AA1C 453fa0e3
	add      sl, sp, #0xa8            ; 0225AA20 a8a08de2
	bne      .loc_0225AACC            ; 0225AA24 2800001a
	rsb      r1, r6, #0               ; 0225AA28 001066e2
	lsl      r1, r1, #0x10            ; 0225AA2C 0118a0e1
	ldr      r2, [pc, #-0xf14]        ; 0225AA30 142f1fe5
	asr      ip, r1, #0x10            ; 0225AA34 41c8a0e1
.loc_0225AA38:
	cmp      r5, #0                   ; 0225AA38 000055e3
	lslne    r1, r4, #1               ; 0225AA3C 8410a011
	ldrshne  r7, [lr, r1]             ; 0225AA40 f1709e11
	ldreq    r1, [pc, #-0xf38]        ; 0225AA44 381f1f05
	lsleq    r6, r4, #1               ; 0225AA48 8460a001
	ldrsheq  r7, [r1, r6]             ; 0225AA4C f6709101
	ldrb     r6, [r8, #6]             ; 0225AA50 0660d8e5
	mov      r1, #1                   ; 0225AA54 0110a0e3
	tst      r6, r1, lsl r4           ; 0225AA58 110416e1
	beq      .loc_0225AAB4            ; 0225AA5C 1400000a
	cmp      r7, #0                   ; 0225AA60 000057e3
	blt      .loc_0225AAB4            ; 0225AA64 120000ba
	smlabb   r1, r7, r3, r0           ; 0225AA68 870301e1
	ldr      r1, [r1, #0x34]          ; 0225AA6C 341091e5
	cmp      r1, #0                   ; 0225AA70 000051e3
	ble      .loc_0225AAB4            ; 0225AA74 0e0000da
	lsl      fp, r4, #1               ; 0225AA78 84b0a0e1
	strh     ip, [sl, fp]             ; 0225AA7C bbc08ae1
	ldrsh    r1, [r8, #4]             ; 0225AA80 f410d8e1
	smlabb   r1, r1, r3, r0           ; 0225AA84 810301e1
	ldrsh    r1, [r1, #0xee]          ; 0225AA88 fe1ed1e1
	cmp      r1, #0                   ; 0225AA8C 000051e3
	beq      .loc_0225AAB4            ; 0225AA90 0700000a
	ldrsh    sb, [sl, fp]             ; 0225AA94 fb909ae1
	smulbb   r6, sb, r1               ; 0225AA98 890166e1
	smull    r1, r7, r2, r6           ; 0225AA9C 9216c7e0
	lsr      r1, r6, #0x1f            ; 0225AAA0 a61fa0e1
	add      r7, r1, r7, asr #5       ; 0225AAA4 c77281e0
	lsl      r1, r7, #0x10            ; 0225AAA8 0718a0e1
	add      r1, sb, r1, asr #16      ; 0225AAAC 411889e0
	strh     r1, [sl, fp]             ; 0225AAB0 bb108ae1
.loc_0225AAB4:
	add      r1, r4, #1               ; 0225AAB4 011084e2
	lsl      r1, r1, #0x10            ; 0225AAB8 0118a0e1
	asr      r4, r1, #0x10            ; 0225AABC 4148a0e1
	cmp      r4, #5                   ; 0225AAC0 050054e3
	blt      .loc_0225AA38            ; 0225AAC4 dbffffba
	b        .loc_0225AB94            ; 0225AAC8 310000ea
.loc_0225AACC:
	ldr      lr, [pc, #0x678]         ; 0225AACC 78e69fe5
	ldr      ip, [pc, #0x678]         ; 0225AAD0 78c69fe5
	ldr      fp, [pc, #0x678]         ; 0225AAD4 78b69fe5
	ldr      r1, [pc, #0x678]         ; 0225AAD8 78169fe5
	add      sb, sp, #0xa8            ; 0225AADC a8908de2
.loc_0225AAE0:
	lsl      r0, r4, #1               ; 0225AAE0 8400a0e1
	cmp      r5, #0                   ; 0225AAE4 000055e3
	ldrshne  r0, [ip, r0]             ; 0225AAE8 f0009c11
	ldrb     r2, [r8, #6]             ; 0225AAEC 0620d8e5
	ldrsheq  r0, [lr, r0]             ; 0225AAF0 f0009e01
	and      r3, r0, #0xff            ; 0225AAF4 ff3000e2
	mov      r0, #1                   ; 0225AAF8 0100a0e3
	tst      r2, r0, lsl r4           ; 0225AAFC 100412e1
	beq      .loc_0225AB80            ; 0225AB00 1e00000a
	cmp      r3, #0                   ; 0225AB04 000053e3
	blt      .loc_0225AB80            ; 0225AB08 1c0000ba
	mov      r0, #0x114               ; 0225AB0C 450fa0e3
	smlabb   r2, r3, r0, fp           ; 0225AB10 83b002e1
	ldr      r0, [r2, #0x34]          ; 0225AB14 340092e5
	cmp      r0, #0                   ; 0225AB18 000050e3
	ble      .loc_0225AB80            ; 0225AB1C 170000da
	ldr      r0, [r2, #0x38]          ; 0225AB20 380092e5
	lsl      sl, r4, #1               ; 0225AB24 84a0a0e1
	mul      r3, r6, r0               ; 0225AB28 960003e0
	smull    r2, r0, r1, r3           ; 0225AB2C 9123c0e0
	lsr      r2, r3, #0x1f            ; 0225AB30 a32fa0e1
	add      r0, r2, r0, asr #5       ; 0225AB34 c00282e0
	lsl      r0, r0, #0x10            ; 0225AB38 0008a0e1
	asr      r0, r0, #0x10            ; 0225AB3C 4008a0e1
	rsb      r0, r0, #0               ; 0225AB40 000060e2
	strh     r0, [sb, sl]             ; 0225AB44 ba0089e1
	ldrsh    r2, [r8, #4]             ; 0225AB48 f420d8e1
	mov      r0, #0x114               ; 0225AB4C 450fa0e3
	smlabb   r0, r2, r0, fp           ; 0225AB50 82b000e1
	ldrsh    r0, [r0, #0xee]          ; 0225AB54 fe0ed0e1
	cmp      r0, #0                   ; 0225AB58 000050e3
	beq      .loc_0225AB80            ; 0225AB5C 0700000a
	ldrsh    r7, [sb, sl]             ; 0225AB60 fa7099e1
	smulbb   r2, r7, r0               ; 0225AB64 870062e1
	smull    r0, r3, r1, r2           ; 0225AB68 9102c3e0
	lsr      r0, r2, #0x1f            ; 0225AB6C a20fa0e1
	add      r3, r0, r3, asr #5       ; 0225AB70 c33280e0
	lsl      r0, r3, #0x10            ; 0225AB74 0308a0e1
	add      r0, r7, r0, asr #16      ; 0225AB78 400887e0
	strh     r0, [sb, sl]             ; 0225AB7C ba0089e1
.loc_0225AB80:
	add      r0, r4, #1               ; 0225AB80 010084e2
	lsl      r0, r0, #0x10            ; 0225AB84 0008a0e1
	asr      r4, r0, #0x10            ; 0225AB88 4048a0e1
	cmp      r4, #5                   ; 0225AB8C 050054e3
	blt      .loc_0225AAE0            ; 0225AB90 d2ffffba
.loc_0225AB94:
	cmp      r5, #0                   ; 0225AB94 000055e3
	mov      r3, #1                   ; 0225AB98 0130a0e3
	mov      r4, #0                   ; 0225AB9C 0040a0e3
	beq      .loc_0225ABB0            ; 0225ABA0 0200000a
	ldrsh    r1, [sp, #0xac]          ; 0225ABA4 fc1adde1
	mov      r0, #0x12                ; 0225ABA8 1200a0e3
	b        .loc_0225ABB8            ; 0225ABAC 010000ea
.loc_0225ABB0:
	ldrsh    r1, [sp, #0xac]          ; 0225ABB0 fc1adde1
	mov      r0, #6                   ; 0225ABB4 0600a0e3
.loc_0225ABB8:
	str      r1, [sp]                 ; 0225ABB8 00108de5
	ldrsh    r2, [sp, #0xae]          ; 0225ABBC fe2adde1
	mov      r1, r4                   ; 0225ABC0 0410a0e1
	str      r2, [sp, #4]             ; 0225ABC4 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225ABC8 f02bdde1
	str      r2, [sp, #8]             ; 0225ABCC 08208de5
	str      r3, [sp, #0xc]           ; 0225ABD0 0c308de5
	ldrsh    r2, [sp, #0xa8]          ; 0225ABD4 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225ABD8 fa3adde1
	bl       BattleStepAdd            ; 0225ABDC 85f2ffeb
.loc_0225ABE0:
	mov      r1, r4                   ; 0225ABE0 0410a0e1
	mov      r0, #0x1d                ; 0225ABE4 1d00a0e3
	bl       BattleStepAdd            ; 0225ABE8 82f2ffeb
	mov      r1, r4                   ; 0225ABEC 0410a0e1
	mov      r0, #0x1f                ; 0225ABF0 1f00a0e3
	mov      r2, #0x1e                ; 0225ABF4 1e20a0e3
	b        .loc_0225B120            ; 0225ABF8 480100ea
.loc_0225ABFC:
	mov      sb, #1                   ; 0225ABFC 0190a0e3
	cmp      r5, #0                   ; 0225AC00 000055e3
	mov      r7, #0                   ; 0225AC04 0070a0e3
	moveq    r4, sb                   ; 0225AC08 0940a001
	mov      sl, r0                   ; 0225AC0C 00a0a0e1
	mov      r1, r7                   ; 0225AC10 0710a0e1
	and      r0, r4, #0xff            ; 0225AC14 ff0004e2
	bl       BattleGetTargets         ; 0225AC18 f5d5ffeb
	ldr      r1, [sp, #0x40]          ; 0225AC1C 40109de5
	cmp      r1, #0                   ; 0225AC20 000051e3
	bne      .loc_0225AC9C            ; 0225AC24 1c00001a
	rsb      r1, r6, #0               ; 0225AC28 001066e2
	lsl      r1, r1, #0x10            ; 0225AC2C 0118a0e1
	ldr      r4, [pc, #0x518]         ; 0225AC30 18459fe5
	ldr      r2, [pc, #0x518]         ; 0225AC34 18259fe5
	ldr      r3, [pc, #0x50c]         ; 0225AC38 0c359fe5
	asr      r1, r1, #0x10            ; 0225AC3C 4118a0e1
.loc_0225AC40:
	ldrb     r6, [r8, #6]             ; 0225AC40 0660d8e5
	tst      r6, sb, lsl r7           ; 0225AC44 190716e1
	beq      .loc_0225AC84            ; 0225AC48 0d00000a
	tst      r0, sb, lsl r7           ; 0225AC4C 190710e1
	beq      .loc_0225AC84            ; 0225AC50 0b00000a
	lsl      r6, r7, #1               ; 0225AC54 8760a0e1
	cmp      r5, #0                   ; 0225AC58 000055e3
	ldrshne  fp, [r4, r6]             ; 0225AC5C f6b09411
	ldrsheq  fp, [r3, r6]             ; 0225AC60 f6b09301
	cmp      fp, #0                   ; 0225AC64 00005be3
	blt      .loc_0225AC84            ; 0225AC68 050000ba
	mov      r6, #0x114               ; 0225AC6C 456fa0e3
	smlabb   r6, fp, r6, r2           ; 0225AC70 8b2606e1
	ldr      r6, [r6, #0x34]          ; 0225AC74 346096e5
	cmp      r6, #0                   ; 0225AC78 000056e3
	lslgt    r6, r7, #1               ; 0225AC7C 8760a0c1
	strhgt   r1, [sl, r6]             ; 0225AC80 b6108ac1
.loc_0225AC84:
	add      r6, r7, #1               ; 0225AC84 016087e2
	lsl      r6, r6, #0x10            ; 0225AC88 0668a0e1
	asr      r7, r6, #0x10            ; 0225AC8C 4678a0e1
	cmp      r7, #5                   ; 0225AC90 050057e3
	blt      .loc_0225AC40            ; 0225AC94 e9ffffba
	b        .loc_0225AD30            ; 0225AC98 240000ea
.loc_0225AC9C:
	ldr      sl, [pc, #0x4a8]         ; 0225AC9C a8a49fe5
	ldr      fp, [pc, #0x4a8]         ; 0225ACA0 a8b49fe5
	ldr      lr, [pc, #0x4a8]         ; 0225ACA4 a8e49fe5
	mov      ip, #1                   ; 0225ACA8 01c0a0e3
.loc_0225ACAC:
	ldrb     r1, [r8, #6]             ; 0225ACAC 0610d8e5
	tst      r1, ip, lsl r7           ; 0225ACB0 1c0711e1
	beq      .loc_0225AD1C            ; 0225ACB4 1800000a
	tst      r0, ip, lsl r7           ; 0225ACB8 1c0710e1
	beq      .loc_0225AD1C            ; 0225ACBC 1600000a
	lsl      r1, r7, #1               ; 0225ACC0 8710a0e1
	cmp      r5, #0                   ; 0225ACC4 000055e3
	ldrshne  r2, [fp, r1]             ; 0225ACC8 f1209b11
	ldrsheq  r2, [sl, r1]             ; 0225ACCC f1209a01
	cmp      r2, #0                   ; 0225ACD0 000052e3
	blt      .loc_0225AD1C            ; 0225ACD4 100000ba
	mov      r1, #0x114               ; 0225ACD8 451fa0e3
	smlabb   r2, r2, r1, lr           ; 0225ACDC 82e102e1
	ldr      r1, [r2, #0x34]          ; 0225ACE0 341092e5
	cmp      r1, #0                   ; 0225ACE4 000051e3
	ble      .loc_0225AD1C            ; 0225ACE8 0b0000da
	ldrsh    r1, [r2, #0x3e]          ; 0225ACEC fe13d2e1
	lsl      r3, r7, #1               ; 0225ACF0 8730a0e1
	mul      r4, r6, r1               ; 0225ACF4 960104e0
	ldr      r1, [pc, #0x458]         ; 0225ACF8 58149fe5
	smull    r2, sb, r1, r4           ; 0225ACFC 9124c9e0
	lsr      r1, r4, #0x1f            ; 0225AD00 a41fa0e1
	add      sb, r1, sb, asr #5       ; 0225AD04 c99281e0
	lsl      r1, sb, #0x10            ; 0225AD08 0918a0e1
	asr      r1, r1, #0x10            ; 0225AD0C 4118a0e1
	rsb      r2, r1, #0               ; 0225AD10 002061e2
	add      r1, sp, #0xa8            ; 0225AD14 a8108de2
	strh     r2, [r1, r3]             ; 0225AD18 b32081e1
.loc_0225AD1C:
	add      r1, r7, #1               ; 0225AD1C 011087e2
	lsl      r1, r1, #0x10            ; 0225AD20 0118a0e1
	asr      r7, r1, #0x10            ; 0225AD24 4178a0e1
	cmp      r7, #5                   ; 0225AD28 050057e3
	blt      .loc_0225ACAC            ; 0225AD2C deffffba
.loc_0225AD30:
	cmp      r5, #0                   ; 0225AD30 000055e3
	mov      r4, #0                   ; 0225AD34 0040a0e3
	beq      .loc_0225AD48            ; 0225AD38 0200000a
	ldrsh    r2, [sp, #0xac]          ; 0225AD3C fc2adde1
	mov      r0, #0x13                ; 0225AD40 1300a0e3
	b        .loc_0225AD50            ; 0225AD44 010000ea
.loc_0225AD48:
	ldrsh    r2, [sp, #0xac]          ; 0225AD48 fc2adde1
	mov      r0, #7                   ; 0225AD4C 0700a0e3
.loc_0225AD50:
	str      r2, [sp]                 ; 0225AD50 00208de5
	ldrsh    r2, [sp, #0xae]          ; 0225AD54 fe2adde1
	mov      r1, r4                   ; 0225AD58 0410a0e1
	str      r2, [sp, #4]             ; 0225AD5C 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225AD60 f02bdde1
	str      r2, [sp, #8]             ; 0225AD64 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 0225AD68 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225AD6C fa3adde1
	bl       BattleStepAdd            ; 0225AD70 20f2ffeb
	b        .loc_0225ABE0            ; 0225AD74 99ffffea
.loc_0225AD78:
	mov      sl, #1                   ; 0225AD78 01a0a0e3
	cmp      r5, #0                   ; 0225AD7C 000055e3
	moveq    r4, sl                   ; 0225AD80 0a40a001
	mov      sb, r0                   ; 0225AD84 0090a0e1
	and      r0, r4, #0xff            ; 0225AD88 ff0004e2
	mov      r1, #1                   ; 0225AD8C 0110a0e3
	mov      r7, #0x114               ; 0225AD90 457fa0e3
	bl       BattleGetTargets         ; 0225AD94 96d5ffeb
	ldr      r1, [sp, #0x40]          ; 0225AD98 40109de5
	cmp      r1, #0                   ; 0225AD9C 000051e3
	bne      .loc_0225AE10            ; 0225ADA0 1a00001a
	rsb      r1, r6, #0               ; 0225ADA4 001066e2
	lsl      r1, r1, #0x10            ; 0225ADA8 0118a0e1
	ldr      r4, [pc, #0x39c]         ; 0225ADAC 9c439fe5
	ldr      r2, [pc, #0x39c]         ; 0225ADB0 9c239fe5
	ldr      r3, [pc, #0x390]         ; 0225ADB4 90339fe5
	mov      r6, #0                   ; 0225ADB8 0060a0e3
	asr      r1, r1, #0x10            ; 0225ADBC 4118a0e1
.loc_0225ADC0:
	lsl      fp, r6, #1               ; 0225ADC0 86b0a0e1
	cmp      r5, #0                   ; 0225ADC4 000055e3
	ldrshne  ip, [r4, fp]             ; 0225ADC8 fbc09411
	ldrsheq  ip, [r3, fp]             ; 0225ADCC fbc09301
	ldrb     fp, [r8, #6]             ; 0225ADD0 06b0d8e5
	tst      fp, sl, lsl r6           ; 0225ADD4 1a061be1
	beq      .loc_0225ADF8            ; 0225ADD8 0600000a
	tst      r0, sl, lsl r6           ; 0225ADDC 1a0610e1
	beq      .loc_0225ADF8            ; 0225ADE0 0400000a
	smlabb   fp, ip, r7, r2           ; 0225ADE4 8c270be1
	ldr      fp, [fp, #0x34]          ; 0225ADE8 34b09be5
	cmp      fp, #0                   ; 0225ADEC 00005be3
	lsleq    fp, r6, #1               ; 0225ADF0 86b0a001
	strheq   r1, [sb, fp]             ; 0225ADF4 bb108901
.loc_0225ADF8:
	add      r6, r6, #1               ; 0225ADF8 016086e2
	lsl      r6, r6, #0x10            ; 0225ADFC 0668a0e1
	asr      r6, r6, #0x10            ; 0225AE00 4668a0e1
	cmp      r6, #5                   ; 0225AE04 050056e3
	blt      .loc_0225ADC0            ; 0225AE08 ecffffba
	b        .loc_0225AE9C            ; 0225AE0C 220000ea
.loc_0225AE10:
	ldr      lr, [pc, #0x338]         ; 0225AE10 38e39fe5
	mov      ip, #0                   ; 0225AE14 00c0a0e3
.loc_0225AE18:
	ldrb     r1, [r8, #6]             ; 0225AE18 0610d8e5
	tst      r1, sl, lsl ip           ; 0225AE1C 1a0c11e1
	beq      .loc_0225AE88            ; 0225AE20 1800000a
	tst      r0, sl, lsl ip           ; 0225AE24 1a0c10e1
	beq      .loc_0225AE88            ; 0225AE28 1600000a
	cmp      r5, #0                   ; 0225AE2C 000055e3
	lslne    r1, ip, #1               ; 0225AE30 8c10a011
	ldrshne  r1, [lr, r1]             ; 0225AE34 f1109e11
	lsleq    r2, ip, #1               ; 0225AE38 8c20a001
	ldreq    r1, [pc, #0x308]         ; 0225AE3C 08139f05
	ldrsheq  r1, [r1, r2]             ; 0225AE40 f2109101
	and      r2, r1, #0xff            ; 0225AE44 ff2001e2
	ldr      r1, [pc, #0x304]         ; 0225AE48 04139fe5
	smlabb   r2, r2, r7, r1           ; 0225AE4C 821702e1
	ldr      r1, [r2, #0x34]          ; 0225AE50 341092e5
	cmp      r1, #0                   ; 0225AE54 000051e3
	bne      .loc_0225AE88            ; 0225AE58 0a00001a
	ldr      r1, [r2, #0x38]          ; 0225AE5C 381092e5
	lsl      r3, ip, #1               ; 0225AE60 8c30a0e1
	mul      r4, r6, r1               ; 0225AE64 960104e0
	ldr      r1, [pc, #0x2e8]         ; 0225AE68 e8129fe5
	smull    r2, fp, r1, r4           ; 0225AE6C 9124cbe0
	lsr      r1, r4, #0x1f            ; 0225AE70 a41fa0e1
	add      fp, r1, fp, asr #5       ; 0225AE74 cbb281e0
	lsl      r1, fp, #0x10            ; 0225AE78 0b18a0e1
	asr      r1, r1, #0x10            ; 0225AE7C 4118a0e1
	rsb      r1, r1, #0               ; 0225AE80 001061e2
	strh     r1, [sb, r3]             ; 0225AE84 b31089e1
.loc_0225AE88:
	add      r1, ip, #1               ; 0225AE88 01108ce2
	lsl      r1, r1, #0x10            ; 0225AE8C 0118a0e1
	asr      ip, r1, #0x10            ; 0225AE90 41c8a0e1
	cmp      ip, #5                   ; 0225AE94 05005ce3
	blt      .loc_0225AE18            ; 0225AE98 deffffba
.loc_0225AE9C:
	cmp      r5, #0                   ; 0225AE9C 000055e3
	mov      r4, #0x1e                ; 0225AEA0 1e40a0e3
	mov      r6, #1                   ; 0225AEA4 0160a0e3
	mov      r5, #0                   ; 0225AEA8 0050a0e3
	beq      .loc_0225AF0C            ; 0225AEAC 1600000a
	ldrsh    r0, [sp, #0xac]          ; 0225AEB0 fc0adde1
	mov      r1, r5                   ; 0225AEB4 0510a0e1
	str      r0, [sp]                 ; 0225AEB8 00008de5
	ldrsh    r2, [sp, #0xae]          ; 0225AEBC fe2adde1
	mov      r0, #0x12                ; 0225AEC0 1200a0e3
	str      r2, [sp, #4]             ; 0225AEC4 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225AEC8 f02bdde1
	str      r2, [sp, #8]             ; 0225AECC 08208de5
	str      r6, [sp, #0xc]           ; 0225AED0 0c608de5
	ldrsh    r2, [sp, #0xa8]          ; 0225AED4 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225AED8 fa3adde1
	bl       BattleStepAdd            ; 0225AEDC c5f1ffeb
	mov      r1, r5                   ; 0225AEE0 0510a0e1
	mov      r0, #0x1d                ; 0225AEE4 1d00a0e3
	bl       BattleStepAdd            ; 0225AEE8 c2f1ffeb
	mov      r0, r4                   ; 0225AEEC 0400a0e1
	mov      r1, r5                   ; 0225AEF0 0510a0e1
	mov      r2, r6                   ; 0225AEF4 0620a0e1
.loc_0225AEF8:
	bl       BattleStepAdd            ; 0225AEF8 bef1ffeb
	mov      r1, r5                   ; 0225AEFC 0510a0e1
	mov      r2, r4                   ; 0225AF00 0420a0e1
	mov      r0, #0x1f                ; 0225AF04 1f00a0e3
	b        .loc_0225B120            ; 0225AF08 840000ea
.loc_0225AF0C:
	ldrsh    r0, [sp, #0xac]          ; 0225AF0C fc0adde1
	mov      r1, r5                   ; 0225AF10 0510a0e1
	str      r0, [sp]                 ; 0225AF14 00008de5
	ldrsh    r2, [sp, #0xae]          ; 0225AF18 fe2adde1
	mov      r0, #6                   ; 0225AF1C 0600a0e3
	str      r2, [sp, #4]             ; 0225AF20 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225AF24 f02bdde1
	str      r2, [sp, #8]             ; 0225AF28 08208de5
	str      r6, [sp, #0xc]           ; 0225AF2C 0c608de5
	ldrsh    r2, [sp, #0xa8]          ; 0225AF30 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225AF34 fa3adde1
	bl       BattleStepAdd            ; 0225AF38 aef1ffeb
	ldrsh    r2, [sp, #0xac]          ; 0225AF3C fc2adde1
	mov      r1, r5                   ; 0225AF40 0510a0e1
	mov      r0, #0xe                 ; 0225AF44 0e00a0e3
	str      r2, [sp]                 ; 0225AF48 00208de5
	ldrsh    r2, [sp, #0xae]          ; 0225AF4C fe2adde1
	str      r2, [sp, #4]             ; 0225AF50 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225AF54 f02bdde1
	str      r2, [sp, #8]             ; 0225AF58 08208de5
	str      r6, [sp, #0xc]           ; 0225AF5C 0c608de5
	ldrsh    r2, [sp, #0xa8]          ; 0225AF60 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225AF64 fa3adde1
	bl       BattleStepAdd            ; 0225AF68 a2f1ffeb
	mov      r1, r5                   ; 0225AF6C 0510a0e1
	mov      r0, #0x1d                ; 0225AF70 1d00a0e3
	bl       BattleStepAdd            ; 0225AF74 9ff1ffeb
	mov      r0, r4                   ; 0225AF78 0400a0e1
	mov      r2, r6                   ; 0225AF7C 0620a0e1
	mov      r1, r5                   ; 0225AF80 0510a0e1
	b        .loc_0225AEF8            ; 0225AF84 dbffffea
.loc_0225AF88:
	mov      r7, #1                   ; 0225AF88 0170a0e3
	cmp      r5, #0                   ; 0225AF8C 000055e3
	mov      sl, #0                   ; 0225AF90 00a0a0e3
	moveq    r4, r7                   ; 0225AF94 0740a001
	mov      fp, r0                   ; 0225AF98 00b0a0e1
	mov      r1, sl                   ; 0225AF9C 0a10a0e1
	and      r0, r4, #0xff            ; 0225AFA0 ff0004e2
	ldr      sb, [pc, #0x1a4]         ; 0225AFA4 a4919fe5
	ldr      r6, [pc, #0x1a4]         ; 0225AFA8 a4619fe5
	bl       BattleGetTargets         ; 0225AFAC 10d5ffeb
	ldr      r1, [pc, #0x194]         ; 0225AFB0 94119fe5
.loc_0225AFB4:
	lsl      r2, sl, #1               ; 0225AFB4 8a20a0e1
	cmp      r5, #0                   ; 0225AFB8 000055e3
	ldrshne  r3, [sb, r2]             ; 0225AFBC f2309911
	ldrsheq  r3, [r1, r2]             ; 0225AFC0 f2309101
	ldrb     r2, [r8, #6]             ; 0225AFC4 0620d8e5
	tst      r2, r7, lsl sl           ; 0225AFC8 170a12e1
	beq      .loc_0225AFF8            ; 0225AFCC 0900000a
	tst      r0, r7, lsl sl           ; 0225AFD0 170a10e1
	beq      .loc_0225AFF8            ; 0225AFD4 0700000a
	cmp      r3, #0                   ; 0225AFD8 000053e3
	blt      .loc_0225AFF8            ; 0225AFDC 050000ba
	mov      r2, #0x114               ; 0225AFE0 452fa0e3
	smlabb   r2, r3, r2, r6           ; 0225AFE4 836202e1
	ldrb     r2, [r2, #0x74]          ; 0225AFE8 7420d2e5
	cmp      r2, #1                   ; 0225AFEC 010052e3
	lsleq    r2, sl, #1               ; 0225AFF0 8a20a001
	strheq   r7, [fp, r2]             ; 0225AFF4 b2708b01
.loc_0225AFF8:
	add      r2, sl, #1               ; 0225AFF8 01208ae2
	lsl      r2, r2, #0x10            ; 0225AFFC 0228a0e1
	asr      sl, r2, #0x10            ; 0225B000 42a8a0e1
	cmp      sl, #5                   ; 0225B004 05005ae3
	blt      .loc_0225AFB4            ; 0225B008 e9ffffba
	cmp      r5, #0                   ; 0225B00C 000055e3
	mov      r4, #0                   ; 0225B010 0040a0e3
	beq      .loc_0225B024            ; 0225B014 0200000a
	ldrsh    r2, [sp, #0xac]          ; 0225B018 fc2adde1
	mov      r0, #0x17                ; 0225B01C 1700a0e3
	b        .loc_0225B02C            ; 0225B020 010000ea
.loc_0225B024:
	ldrsh    r2, [sp, #0xac]          ; 0225B024 fc2adde1
	mov      r0, #0xb                 ; 0225B028 0b00a0e3
.loc_0225B02C:
	str      r2, [sp]                 ; 0225B02C 00208de5
	ldrsh    r2, [sp, #0xae]          ; 0225B030 fe2adde1
	mov      r1, r4                   ; 0225B034 0410a0e1
	str      r2, [sp, #4]             ; 0225B038 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225B03C f02bdde1
	str      r2, [sp, #8]             ; 0225B040 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 0225B044 f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225B048 fa3adde1
	bl       BattleStepAdd            ; 0225B04C 69f1ffeb
	b        .loc_0225ABE0            ; 0225B050 e2feffea
.loc_0225B054:
	mov      r7, #1                   ; 0225B054 0170a0e3
	cmp      r5, #0                   ; 0225B058 000055e3
	mov      sl, #0                   ; 0225B05C 00a0a0e3
	moveq    r4, r7                   ; 0225B060 0740a001
	mov      fp, r0                   ; 0225B064 00b0a0e1
	mov      r1, sl                   ; 0225B068 0a10a0e1
	and      r0, r4, #0xff            ; 0225B06C ff0004e2
	ldr      sb, [pc, #0xd8]          ; 0225B070 d8909fe5
	ldr      r6, [pc, #0xd8]          ; 0225B074 d8609fe5
	bl       BattleGetTargets         ; 0225B078 ddd4ffeb
	ldr      r1, [pc, #0xc8]          ; 0225B07C c8109fe5
.loc_0225B080:
	lsl      r2, sl, #1               ; 0225B080 8a20a0e1
	cmp      r5, #0                   ; 0225B084 000055e3
	ldrshne  r3, [sb, r2]             ; 0225B088 f2309911
	ldrsheq  r3, [r1, r2]             ; 0225B08C f2309101
	ldrb     r2, [r8, #6]             ; 0225B090 0620d8e5
	tst      r2, r7, lsl sl           ; 0225B094 170a12e1
	beq      .loc_0225B0C4            ; 0225B098 0900000a
	tst      r0, r7, lsl sl           ; 0225B09C 170a10e1
	beq      .loc_0225B0C4            ; 0225B0A0 0700000a
	cmp      r3, #0                   ; 0225B0A4 000053e3
	blt      .loc_0225B0C4            ; 0225B0A8 050000ba
	mov      r2, #0x114               ; 0225B0AC 452fa0e3
	smlabb   r2, r3, r2, r6           ; 0225B0B0 836202e1
	ldr      r2, [r2, #0x34]          ; 0225B0B4 342092e5
	cmp      r2, #0                   ; 0225B0B8 000052e3
	lslne    r2, sl, #1               ; 0225B0BC 8a20a011
	strhne   r7, [fp, r2]             ; 0225B0C0 b2708b11
.loc_0225B0C4:
	add      r2, sl, #1               ; 0225B0C4 01208ae2
	lsl      r2, r2, #0x10            ; 0225B0C8 0228a0e1
	asr      sl, r2, #0x10            ; 0225B0CC 42a8a0e1
	cmp      sl, #5                   ; 0225B0D0 05005ae3
	blt      .loc_0225B080            ; 0225B0D4 e9ffffba
	cmp      r5, #0                   ; 0225B0D8 000055e3
	mov      r1, #0                   ; 0225B0DC 0010a0e3
	beq      .loc_0225B0F0            ; 0225B0E0 0200000a
	ldrsh    r2, [sp, #0xac]          ; 0225B0E4 fc2adde1
	mov      r0, #0x17                ; 0225B0E8 1700a0e3
	b        .loc_0225B0F8            ; 0225B0EC 010000ea
.loc_0225B0F0:
	ldrsh    r2, [sp, #0xac]          ; 0225B0F0 fc2adde1
	mov      r0, #0xb                 ; 0225B0F4 0b00a0e3
.loc_0225B0F8:
	str      r2, [sp]                 ; 0225B0F8 00208de5
	ldrsh    r2, [sp, #0xae]          ; 0225B0FC fe2adde1
	str      r2, [sp, #4]             ; 0225B100 04208de5
	ldrsh    r2, [sp, #0xb0]          ; 0225B104 f02bdde1
	str      r2, [sp, #8]             ; 0225B108 08208de5
	ldrsh    r2, [sp, #0xa8]          ; 0225B10C f82adde1
	ldrsh    r3, [sp, #0xaa]          ; 0225B110 fa3adde1
	bl       BattleStepAdd            ; 0225B114 37f1ffeb
.loc_0225B118:
	mov      r0, #0x1d                ; 0225B118 1d00a0e3
	mov      r1, #0                   ; 0225B11C 0010a0e3
.loc_0225B120:
	bl       BattleStepAdd            ; 0225B120 34f1ffeb
.loc_0225B124:
	mov      r1, #0                   ; 0225B124 0010a0e3
	mov      r2, r1                   ; 0225B128 0120a0e1
	mov      r0, #0x1e                ; 0225B12C 1e00a0e3
	bl       BattleStepAdd            ; 0225B130 30f1ffeb
	add      sp, sp, #0xb4            ; 0225B134 b4d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225B138 f08fbde8
	.word    0x00002733          ; 0225B13C
	.word    0x0000272D          ; 0225B140
	.word    0x83340521          ; 0225B144
	.word    0x10624DD3          ; 0225B148
	.word    0x0226087C          ; 0225B14C
	.word    0x02260886          ; 0225B150
	.word    0x0225FB7C          ; 0225B154
	.word    0x51EB851F          ; 0225B158


BattleSub_0225B15C::
; Uses multiply instructions
; arm at 0x0225B15C, 0x368 bytes
; calls: BattleStepAdd
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0225B15C f0432de9
	sub      sp, sp, #0x1c            ; 0225B160 1cd04de2
	mov      r5, r0                   ; 0225B164 0050a0e1
	ldrsh    r2, [r5, #4]             ; 0225B168 f420d5e1
	mov      r6, #0x114               ; 0225B16C 456fa0e3
	ldr      r0, [pc, #0x33c]         ; 0225B170 3c039fe5
	smulbb   r1, r2, r6               ; 0225B174 820661e1
	ldrb     r0, [r0, r1]             ; 0225B178 0100d0e7
	mov      r4, #0                   ; 0225B17C 0040a0e3
	cmp      r0, #1                   ; 0225B180 010050e3
	bne      .loc_0225B49C            ; 0225B184 c400001a
	cmp      r2, #6                   ; 0225B188 060052e3
	mov      r1, r4                   ; 0225B18C 0410a0e1
	mov      r0, #0x23                ; 0225B190 2300a0e3
	mov      sb, #0xf                 ; 0225B194 0f90a0e3
	mov      r7, #1                   ; 0225B198 0170a0e3
	bge      .loc_0225B310            ; 0225B19C 5b0000aa
	bl       BattleStepAdd            ; 0225B1A0 14f1ffeb
	mov      r1, r4                   ; 0225B1A4 0410a0e1
	mov      r0, #0x20                ; 0225B1A8 2000a0e3
	bl       BattleStepAdd            ; 0225B1AC 11f1ffeb
	mov      r1, r4                   ; 0225B1B0 0410a0e1
	mov      r2, sb                   ; 0225B1B4 0920a0e1
	mov      r0, #0x1f                ; 0225B1B8 1f00a0e3
	bl       BattleStepAdd            ; 0225B1BC 0df1ffeb
	mov      r0, #0x10                ; 0225B1C0 1000a0e3
	mov      r1, r4                   ; 0225B1C4 0410a0e1
	mov      r2, r7                   ; 0225B1C8 0720a0e1
	bl       BattleStepAdd            ; 0225B1CC 09f1ffeb
	ldrsh    r0, [r5, #4]             ; 0225B1D0 f400d5e1
	strh     r4, [sp, #0x18]          ; 0225B1D4 b841cde1
	ldrsh    r1, [sp, #0x18]          ; 0225B1D8 f811dde1
	sub      r3, r7, #2               ; 0225B1DC 023047e2
	smulbb   r0, r0, r6               ; 0225B1E0 800660e1
	ldr      r8, [pc, #0x2cc]         ; 0225B1E4 cc829fe5
	rsb      r2, r6, #0x2840          ; 0225B1E8 a12d66e2
	ldrsb    ip, [r8, r0]             ; 0225B1EC d0c098e1
	strh     r1, [sp, #0x16]          ; 0225B1F0 b611cde1
	strh     r1, [sp, #0x14]          ; 0225B1F4 b411cde1
	strh     r1, [sp, #0x12]          ; 0225B1F8 b211cde1
	strh     r1, [sp, #0x10]          ; 0225B1FC b011cde1
	add      r7, sp, #0x10            ; 0225B200 10708de2
	lsl      ip, ip, #1               ; 0225B204 8cc0a0e1
	strh     r2, [r7, ip]             ; 0225B208 bc2087e1
	ldrsh    lr, [sp, #0x14]          ; 0225B20C f4e1dde1
	ldrsh    ip, [sp, #0x16]          ; 0225B210 f6c1dde1
	ldrsh    r2, [sp, #0x18]          ; 0225B214 f821dde1
	str      lr, [sp]                 ; 0225B218 00e08de5
	str      ip, [sp, #4]             ; 0225B21C 04c08de5
	str      r2, [sp, #8]             ; 0225B220 08208de5
	str      r3, [sp, #0xc]           ; 0225B224 0c308de5
	ldrsh    r2, [sp, #0x10]          ; 0225B228 f021dde1
	ldrsh    r3, [sp, #0x12]          ; 0225B22C f231dde1
	mov      r0, #0x16                ; 0225B230 1600a0e3
	mov      r1, r4                   ; 0225B234 0410a0e1
	bl       BattleStepAdd            ; 0225B238 eef0ffeb
	ldrsh    r1, [r5, #4]             ; 0225B23C f410d5e1
	strh     r4, [sp, #0x18]          ; 0225B240 b841cde1
	ldrsh    r2, [sp, #0x18]          ; 0225B244 f821dde1
	mul      r4, r1, r6               ; 0225B248 910604e0
	ldr      r0, [pc, #0x268]         ; 0225B24C 68029fe5
	strh     r2, [sp, #0x16]          ; 0225B250 b621cde1
	ldr      r1, [r0, r4]             ; 0225B254 041090e7
	strh     r2, [sp, #0x14]          ; 0225B258 b421cde1
	strh     r2, [sp, #0x12]          ; 0225B25C b221cde1
	strh     r2, [sp, #0x10]          ; 0225B260 b021cde1
	ldr      r2, [pc, #0x254]         ; 0225B264 54229fe5
	lsr      r0, r1, #0x1f            ; 0225B268 a10fa0e1
	smull    r1, r3, r2, r1           ; 0225B26C 9211c3e0
	add      r3, r0, r3, asr #2       ; 0225B270 433180e0
	add      r0, sb, #0x2700          ; 0225B274 270c89e2
	cmp      r3, r0                   ; 0225B278 000053e1
	ldrsb    r0, [r8, r4]             ; 0225B27C d40098e1
	addgt    r1, sb, #0x2700          ; 0225B280 271c89c2
	mov      r5, #0                   ; 0225B284 0050a0e3
	lslgt    r0, r0, #1               ; 0225B288 8000a0c1
	strhgt   r1, [r7, r0]             ; 0225B28C b01087c1
	lslle    r0, r0, #1               ; 0225B290 8000a0d1
	strhle   r3, [r7, r0]             ; 0225B294 b03087d1
	ldrsh    r7, [sp, #0x14]          ; 0225B298 f471dde1
	ldrsh    r8, [sp, #0x12]          ; 0225B29C f281dde1
	ldrsh    sb, [sp, #0x10]          ; 0225B2A0 f091dde1
	ldrsh    r6, [sp, #0x16]          ; 0225B2A4 f661dde1
	str      r7, [sp]                 ; 0225B2A8 00708de5
	ldrsh    r4, [sp, #0x18]          ; 0225B2AC f841dde1
	str      r6, [sp, #4]             ; 0225B2B0 04608de5
	mov      r1, r5                   ; 0225B2B4 0510a0e1
	mov      r2, sb                   ; 0225B2B8 0920a0e1
	mov      r3, r8                   ; 0225B2BC 0830a0e1
	str      r4, [sp, #8]             ; 0225B2C0 08408de5
	mov      r0, #0x11                ; 0225B2C4 1100a0e3
	bl       BattleStepAdd            ; 0225B2C8 caf0ffeb
	str      r7, [sp]                 ; 0225B2CC 00708de5
	str      r6, [sp, #4]             ; 0225B2D0 04608de5
	str      r4, [sp, #8]             ; 0225B2D4 08408de5
	mov      r4, #1                   ; 0225B2D8 0140a0e3
	mov      r1, r5                   ; 0225B2DC 0510a0e1
	mov      r2, sb                   ; 0225B2E0 0920a0e1
	mov      r3, r8                   ; 0225B2E4 0830a0e1
	mov      r0, #0x12                ; 0225B2E8 1200a0e3
	str      r4, [sp, #0xc]           ; 0225B2EC 0c408de5
	bl       BattleStepAdd            ; 0225B2F0 c0f0ffeb
	mov      r1, r5                   ; 0225B2F4 0510a0e1
	mov      r0, #0x18                ; 0225B2F8 1800a0e3
	bl       BattleStepAdd            ; 0225B2FC bdf0ffeb
	mov      r1, r5                   ; 0225B300 0510a0e1
	mov      r2, r5                   ; 0225B304 0520a0e1
	mov      r0, #0x10                ; 0225B308 1000a0e3
	b        .loc_0225B47C            ; 0225B30C 5a0000ea
.loc_0225B310:
	bl       BattleStepAdd            ; 0225B310 b8f0ffeb
	mov      r1, r4                   ; 0225B314 0410a0e1
	mov      r0, #0x20                ; 0225B318 2000a0e3
	bl       BattleStepAdd            ; 0225B31C b5f0ffeb
	mov      r1, r4                   ; 0225B320 0410a0e1
	mov      r2, sb                   ; 0225B324 0920a0e1
	mov      r0, #0x1f                ; 0225B328 1f00a0e3
	bl       BattleStepAdd            ; 0225B32C b1f0ffeb
	mov      r0, #4                   ; 0225B330 0400a0e3
	mov      r1, r4                   ; 0225B334 0410a0e1
	mov      r2, r7                   ; 0225B338 0720a0e1
	bl       BattleStepAdd            ; 0225B33C adf0ffeb
	ldrsh    r0, [r5, #4]             ; 0225B340 f400d5e1
	strh     r4, [sp, #0x18]          ; 0225B344 b841cde1
	ldrsh    r1, [sp, #0x18]          ; 0225B348 f811dde1
	sub      r3, r7, #2               ; 0225B34C 023047e2
	smulbb   r0, r0, r6               ; 0225B350 800660e1
	ldr      r8, [pc, #0x15c]         ; 0225B354 5c819fe5
	rsb      r2, r6, #0x2840          ; 0225B358 a12d66e2
	ldrsb    ip, [r8, r0]             ; 0225B35C d0c098e1
	strh     r1, [sp, #0x16]          ; 0225B360 b611cde1
	strh     r1, [sp, #0x14]          ; 0225B364 b411cde1
	strh     r1, [sp, #0x12]          ; 0225B368 b211cde1
	strh     r1, [sp, #0x10]          ; 0225B36C b011cde1
	add      r7, sp, #0x10            ; 0225B370 10708de2
	lsl      ip, ip, #1               ; 0225B374 8cc0a0e1
	strh     r2, [r7, ip]             ; 0225B378 bc2087e1
	ldrsh    lr, [sp, #0x14]          ; 0225B37C f4e1dde1
	ldrsh    ip, [sp, #0x16]          ; 0225B380 f6c1dde1
	ldrsh    r2, [sp, #0x18]          ; 0225B384 f821dde1
	str      lr, [sp]                 ; 0225B388 00e08de5
	str      ip, [sp, #4]             ; 0225B38C 04c08de5
	str      r2, [sp, #8]             ; 0225B390 08208de5
	str      r3, [sp, #0xc]           ; 0225B394 0c308de5
	ldrsh    r2, [sp, #0x10]          ; 0225B398 f021dde1
	ldrsh    r3, [sp, #0x12]          ; 0225B39C f231dde1
	mov      r0, #0xa                 ; 0225B3A0 0a00a0e3
	mov      r1, r4                   ; 0225B3A4 0410a0e1
	bl       BattleStepAdd            ; 0225B3A8 92f0ffeb
	ldrsh    r1, [r5, #4]             ; 0225B3AC f410d5e1
	strh     r4, [sp, #0x18]          ; 0225B3B0 b841cde1
	ldrsh    r2, [sp, #0x18]          ; 0225B3B4 f821dde1
	mul      r4, r1, r6               ; 0225B3B8 910604e0
	ldr      r0, [pc, #0xf8]          ; 0225B3BC f8009fe5
	strh     r2, [sp, #0x16]          ; 0225B3C0 b621cde1
	ldr      r1, [r0, r4]             ; 0225B3C4 041090e7
	strh     r2, [sp, #0x14]          ; 0225B3C8 b421cde1
	strh     r2, [sp, #0x12]          ; 0225B3CC b221cde1
	strh     r2, [sp, #0x10]          ; 0225B3D0 b021cde1
	ldr      r2, [pc, #0xe4]          ; 0225B3D4 e4209fe5
	lsr      r0, r1, #0x1f            ; 0225B3D8 a10fa0e1
	smull    r1, r3, r2, r1           ; 0225B3DC 9211c3e0
	add      r3, r0, r3, asr #2       ; 0225B3E0 433180e0
	add      r0, sb, #0x2700          ; 0225B3E4 270c89e2
	cmp      r3, r0                   ; 0225B3E8 000053e1
	ldrsb    r0, [r8, r4]             ; 0225B3EC d40098e1
	addgt    r1, sb, #0x2700          ; 0225B3F0 271c89c2
	mov      r5, #0                   ; 0225B3F4 0050a0e3
	lslgt    r0, r0, #1               ; 0225B3F8 8000a0c1
	strhgt   r1, [r7, r0]             ; 0225B3FC b01087c1
	lslle    r0, r0, #1               ; 0225B400 8000a0d1
	strhle   r3, [r7, r0]             ; 0225B404 b03087d1
	ldrsh    r7, [sp, #0x14]          ; 0225B408 f471dde1
	ldrsh    r8, [sp, #0x12]          ; 0225B40C f281dde1
	ldrsh    sb, [sp, #0x10]          ; 0225B410 f091dde1
	ldrsh    r6, [sp, #0x16]          ; 0225B414 f661dde1
	str      r7, [sp]                 ; 0225B418 00708de5
	ldrsh    r4, [sp, #0x18]          ; 0225B41C f841dde1
	str      r6, [sp, #4]             ; 0225B420 04608de5
	mov      r1, r5                   ; 0225B424 0510a0e1
	mov      r2, sb                   ; 0225B428 0920a0e1
	mov      r3, r8                   ; 0225B42C 0830a0e1
	str      r4, [sp, #8]             ; 0225B430 08408de5
	mov      r0, #5                   ; 0225B434 0500a0e3
	bl       BattleStepAdd            ; 0225B438 6ef0ffeb
	str      r7, [sp]                 ; 0225B43C 00708de5
	str      r6, [sp, #4]             ; 0225B440 04608de5
	str      r4, [sp, #8]             ; 0225B444 08408de5
	mov      r4, #1                   ; 0225B448 0140a0e3
	mov      r1, r5                   ; 0225B44C 0510a0e1
	mov      r2, sb                   ; 0225B450 0920a0e1
	mov      r3, r8                   ; 0225B454 0830a0e1
	mov      r0, #6                   ; 0225B458 0600a0e3
	str      r4, [sp, #0xc]           ; 0225B45C 0c408de5
	bl       BattleStepAdd            ; 0225B460 64f0ffeb
	mov      r1, r5                   ; 0225B464 0510a0e1
	mov      r0, #0xc                 ; 0225B468 0c00a0e3
	bl       BattleStepAdd            ; 0225B46C 61f0ffeb
	mov      r1, r5                   ; 0225B470 0510a0e1
	mov      r2, r5                   ; 0225B474 0520a0e1
	mov      r0, #4                   ; 0225B478 0400a0e3
.loc_0225B47C:
	bl       BattleStepAdd            ; 0225B47C 5df0ffeb
	mov      r0, #0x1f                ; 0225B480 1f00a0e3
	mov      r1, r5                   ; 0225B484 0510a0e1
	mov      r2, #0x1e                ; 0225B488 1e20a0e3
	bl       BattleStepAdd            ; 0225B48C 59f0ffeb
	mov      r1, r5                   ; 0225B490 0510a0e1
	mov      r0, #0x24                ; 0225B494 2400a0e3
	bl       BattleStepAdd            ; 0225B498 56f0ffeb
.loc_0225B49C:
	mov      r1, #0                   ; 0225B49C 0010a0e3
	mov      r2, r1                   ; 0225B4A0 0120a0e1
	mov      r0, #0x1e                ; 0225B4A4 1e00a0e3
	bl       BattleStepAdd            ; 0225B4A8 52f0ffeb
	add      sp, sp, #0x1c            ; 0225B4AC 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225B4B0 f083bde8
	.word    0x0225FBF0          ; 0225B4B4
	.word    0x0225FBEA          ; 0225B4B8
	.word    0x0225FBB4          ; 0225B4BC
	.word    0x66666667          ; 0225B4C0


BattleSub_0225B4C4::
; Uses multiply instructions
; arm at 0x0225B4C4, 0x148 bytes
; calls: BattleStepAdd
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225B4C4 70402de9
	sub      sp, sp, #8               ; 0225B4C8 08d04de2
	mov      r4, r0                   ; 0225B4CC 0040a0e1
	ldrsh    r2, [r4, #4]             ; 0225B4D0 f420d4e1
	mov      r0, #0x114               ; 0225B4D4 450fa0e3
	ldr      r1, [pc, #0x128]         ; 0225B4D8 28119fe5
	smulbb   r0, r2, r0               ; 0225B4DC 820060e1
	ldrb     r0, [r1, r0]             ; 0225B4E0 0000d1e7
	cmp      r0, #5                   ; 0225B4E4 050050e3
	bne      .loc_0225B560            ; 0225B4E8 1c00001a
	cmp      r2, #6                   ; 0225B4EC 060052e3
	bge      .loc_0225B524            ; 0225B4F0 0b0000aa
	mov      r5, #0                   ; 0225B4F4 0050a0e3
	mov      r6, #0x2d                ; 0225B4F8 2d60a0e3
	str      r6, [sp]                 ; 0225B4FC 00608de5
	mov      r1, r5                   ; 0225B500 0510a0e1
	mov      r3, r5                   ; 0225B504 0530a0e1
	mov      r0, #1                   ; 0225B508 0100a0e3
	mov      r2, #2                   ; 0225B50C 0220a0e3
	str      r5, [sp, #4]             ; 0225B510 04508de5
	bl       BattleStepAdd            ; 0225B514 37f0ffeb
	mov      r1, r5                   ; 0225B518 0510a0e1
	mov      r2, r6                   ; 0225B51C 0620a0e1
	b        .loc_0225B558            ; 0225B520 0c0000ea
.loc_0225B524:
	mov      r6, #0                   ; 0225B524 0060a0e3
	mov      r1, r6                   ; 0225B528 0610a0e1
	mov      r0, #0x21                ; 0225B52C 2100a0e3
	bl       BattleStepAdd            ; 0225B530 30f0ffeb
	mov      r5, #0x2d                ; 0225B534 2d50a0e3
	mov      r1, r6                   ; 0225B538 0610a0e1
	mov      r3, r6                   ; 0225B53C 0630a0e1
	mov      r0, #1                   ; 0225B540 0100a0e3
	mov      r2, #2                   ; 0225B544 0220a0e3
	stm      sp, {r5, r6}             ; 0225B548 60008de8
	bl       BattleStepAdd            ; 0225B54C 29f0ffeb
	mov      r1, r6                   ; 0225B550 0610a0e1
	mov      r2, r5                   ; 0225B554 0520a0e1
.loc_0225B558:
	mov      r0, #0x1f                ; 0225B558 1f00a0e3
	bl       BattleStepAdd            ; 0225B55C 25f0ffeb
.loc_0225B560:
	ldrsh    r2, [r4, #4]             ; 0225B560 f420d4e1
	mov      r0, #0x114               ; 0225B564 450fa0e3
	ldr      r1, [pc, #0x98]          ; 0225B568 98109fe5
	smulbb   r0, r2, r0               ; 0225B56C 820060e1
	ldrb     r0, [r1, r0]             ; 0225B570 0000d1e7
	cmp      r0, #4                   ; 0225B574 040050e3
	addne    sp, sp, #8               ; 0225B578 08d08d12
	popne    {r4, r5, r6, pc}         ; 0225B57C 7080bd18
	cmp      r2, #6                   ; 0225B580 060052e3
	bge      .loc_0225B5C4            ; 0225B584 0e0000aa
	mov      r4, #0                   ; 0225B588 0040a0e3
	mov      r5, #0x2d                ; 0225B58C 2d50a0e3
	str      r5, [sp]                 ; 0225B590 00508de5
	mov      r1, r4                   ; 0225B594 0410a0e1
	mov      r3, r4                   ; 0225B598 0430a0e1
	mov      r0, #1                   ; 0225B59C 0100a0e3
	mov      r2, #0x11                ; 0225B5A0 1120a0e3
	str      r4, [sp, #4]             ; 0225B5A4 04408de5
	bl       BattleStepAdd            ; 0225B5A8 12f0ffeb
	mov      r1, r4                   ; 0225B5AC 0410a0e1
	mov      r2, r5                   ; 0225B5B0 0520a0e1
	mov      r0, #0x1f                ; 0225B5B4 1f00a0e3
	bl       BattleStepAdd            ; 0225B5B8 0ef0ffeb
	add      sp, sp, #8               ; 0225B5BC 08d08de2
	pop      {r4, r5, r6, pc}         ; 0225B5C0 7080bde8
.loc_0225B5C4:
	mov      r5, #0                   ; 0225B5C4 0050a0e3
	mov      r1, r5                   ; 0225B5C8 0510a0e1
	mov      r0, #0x21                ; 0225B5CC 2100a0e3
	bl       BattleStepAdd            ; 0225B5D0 08f0ffeb
	mov      r4, #0x2d                ; 0225B5D4 2d40a0e3
	mov      r1, r5                   ; 0225B5D8 0510a0e1
	mov      r3, r5                   ; 0225B5DC 0530a0e1
	mov      r0, #1                   ; 0225B5E0 0100a0e3
	mov      r2, #0x11                ; 0225B5E4 1120a0e3
	stm      sp, {r4, r5}             ; 0225B5E8 30008de8
	bl       BattleStepAdd            ; 0225B5EC 01f0ffeb
	mov      r1, r5                   ; 0225B5F0 0510a0e1
	mov      r2, r4                   ; 0225B5F4 0420a0e1
	mov      r0, #0x1f                ; 0225B5F8 1f00a0e3
	bl       BattleStepAdd            ; 0225B5FC fdefffeb
	add      sp, sp, #8               ; 0225B600 08d08de2
	pop      {r4, r5, r6, pc}         ; 0225B604 7080bde8
	.word    0x0225FBF0          ; 0225B608


BattleSub_0225B60C::
; General logic (not yet identified)
; arm at 0x0225B60C, 0x94 bytes
; calls: BattleStepAdd
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225B60C 38402de9
	sub      sp, sp, #8               ; 0225B610 08d04de2
	ldrsh    r2, [r0, #4]             ; 0225B614 f420d0e1
	cmp      r2, #6                   ; 0225B618 060052e3
	bge      .loc_0225B65C            ; 0225B61C 0e0000aa
	mov      r4, #0                   ; 0225B620 0040a0e3
	mov      r5, #0x2d                ; 0225B624 2d50a0e3
	str      r5, [sp]                 ; 0225B628 00508de5
	mov      r1, r4                   ; 0225B62C 0410a0e1
	mov      r3, r4                   ; 0225B630 0430a0e1
	mov      r0, #1                   ; 0225B634 0100a0e3
	mov      r2, #0x12                ; 0225B638 1220a0e3
	str      r4, [sp, #4]             ; 0225B63C 04408de5
	bl       BattleStepAdd            ; 0225B640 ecefffeb
	mov      r1, r4                   ; 0225B644 0410a0e1
	mov      r2, r5                   ; 0225B648 0520a0e1
	mov      r0, #0x1f                ; 0225B64C 1f00a0e3
	bl       BattleStepAdd            ; 0225B650 e8efffeb
	add      sp, sp, #8               ; 0225B654 08d08de2
	pop      {r3, r4, r5, pc}         ; 0225B658 3880bde8
.loc_0225B65C:
	mov      r5, #0                   ; 0225B65C 0050a0e3
	mov      r1, r5                   ; 0225B660 0510a0e1
	mov      r0, #0x21                ; 0225B664 2100a0e3
	bl       BattleStepAdd            ; 0225B668 e2efffeb
	mov      r4, #0x2d                ; 0225B66C 2d40a0e3
	mov      r1, r5                   ; 0225B670 0510a0e1
	mov      r3, r5                   ; 0225B674 0530a0e1
	mov      r0, #1                   ; 0225B678 0100a0e3
	mov      r2, #0x12                ; 0225B67C 1220a0e3
	stm      sp, {r4, r5}             ; 0225B680 30008de8
	bl       BattleStepAdd            ; 0225B684 dbefffeb
	mov      r1, r5                   ; 0225B688 0510a0e1
	mov      r2, r4                   ; 0225B68C 0420a0e1
	mov      r0, #0x1f                ; 0225B690 1f00a0e3
	bl       BattleStepAdd            ; 0225B694 d7efffeb
	add      sp, sp, #8               ; 0225B698 08d08de2
	pop      {r3, r4, r5, pc}         ; 0225B69C 3880bde8


BattleSub_0225B6A0::
; General logic (not yet identified)
; arm at 0x0225B6A0, 0x94 bytes
; calls: BattleStepAdd
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225B6A0 38402de9
	sub      sp, sp, #8               ; 0225B6A4 08d04de2
	ldrsh    r2, [r0, #4]             ; 0225B6A8 f420d0e1
	cmp      r2, #6                   ; 0225B6AC 060052e3
	bge      .loc_0225B6F0            ; 0225B6B0 0e0000aa
	mov      r4, #0                   ; 0225B6B4 0040a0e3
	mov      r5, #0x2d                ; 0225B6B8 2d50a0e3
	str      r5, [sp]                 ; 0225B6BC 00508de5
	mov      r1, r4                   ; 0225B6C0 0410a0e1
	mov      r3, r4                   ; 0225B6C4 0430a0e1
	mov      r0, #1                   ; 0225B6C8 0100a0e3
	mov      r2, #0x24                ; 0225B6CC 2420a0e3
	str      r4, [sp, #4]             ; 0225B6D0 04408de5
	bl       BattleStepAdd            ; 0225B6D4 c7efffeb
	mov      r1, r4                   ; 0225B6D8 0410a0e1
	mov      r2, r5                   ; 0225B6DC 0520a0e1
	mov      r0, #0x1f                ; 0225B6E0 1f00a0e3
	bl       BattleStepAdd            ; 0225B6E4 c3efffeb
	add      sp, sp, #8               ; 0225B6E8 08d08de2
	pop      {r3, r4, r5, pc}         ; 0225B6EC 3880bde8
.loc_0225B6F0:
	mov      r5, #0                   ; 0225B6F0 0050a0e3
	mov      r1, r5                   ; 0225B6F4 0510a0e1
	mov      r0, #0x21                ; 0225B6F8 2100a0e3
	bl       BattleStepAdd            ; 0225B6FC bdefffeb
	mov      r4, #0x2d                ; 0225B700 2d40a0e3
	mov      r1, r5                   ; 0225B704 0510a0e1
	mov      r3, r5                   ; 0225B708 0530a0e1
	mov      r0, #1                   ; 0225B70C 0100a0e3
	mov      r2, #0x24                ; 0225B710 2420a0e3
	stm      sp, {r4, r5}             ; 0225B714 30008de8
	bl       BattleStepAdd            ; 0225B718 b6efffeb
	mov      r1, r5                   ; 0225B71C 0510a0e1
	mov      r2, r4                   ; 0225B720 0420a0e1
	mov      r0, #0x1f                ; 0225B724 1f00a0e3
	bl       BattleStepAdd            ; 0225B728 b2efffeb
	add      sp, sp, #8               ; 0225B72C 08d08de2
	pop      {r3, r4, r5, pc}         ; 0225B730 3880bde8


BattleSub_0225B734::
; Leaf function (calls nothing)
; arm at 0x0225B734, 0x74 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225B734 70402de9
	ldr      r6, [pc, #0x64]          ; 0225B738 64609fe5
	mov      r5, r0                   ; 0225B73C 0050a0e1
	ldr      r2, [r6]                 ; 0225B740 002096e5
	add      r0, r2, #0xf00           ; 0225B744 0f0c82e2
	ldrsh    r1, [r0, #0xbc]          ; 0225B748 fc1bd0e1
	cmp      r1, #0                   ; 0225B74C 000051e3
	strhne   r5, [r0, #0xbe]          ; 0225B750 be5bc011
	ldrne    r0, [r6]                 ; 0225B754 00009615
	movne    r1, #0                   ; 0225B758 0010a013
	strne    r1, [r0, #0xfc8]         ; 0225B75C c81f8015
	popne    {r4, r5, r6, pc}         ; 0225B760 7080bd18
	mov      r4, #0                   ; 0225B764 0040a0e3
	add      r2, r2, #0x3b4           ; 0225B768 ed2f82e2
	mov      r0, r4                   ; 0225B76C 0400a0e1
	mov      r1, r4                   ; 0225B770 0410a0e1
	add      r2, r2, #0xc00           ; 0225B774 032b82e2
	bl       Memset_020CA784          ; 0225B778 01bcf9eb
	ldr      r0, [r6]                 ; 0225B77C 000096e5
	mov      r1, #1                   ; 0225B780 0110a0e3
	add      r0, r0, #0xf00           ; 0225B784 0f0c80e2
	strh     r1, [r0, #0xbc]          ; 0225B788 bc1bc0e1
	ldr      r0, [r6]                 ; 0225B78C 000096e5
	add      r0, r0, #0xf00           ; 0225B790 0f0c80e2
	strh     r5, [r0, #0xbe]          ; 0225B794 be5bc0e1
	ldr      r0, [r6]                 ; 0225B798 000096e5
	str      r4, [r0, #0xfc8]         ; 0225B79C c84f80e5
	pop      {r4, r5, r6, pc}         ; 0225B7A0 7080bde8
	.word    0x0225F900          ; 0225B7A4


BattleSub_0225B7A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225B7A8, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0225B7A8 00c09fe5
	bx       ip                       ; 0225B7AC 1cff2fe1
	; func pointer -> BattleSub_0225B81C
	.word    0x0225B81C          ; 0225B7B0


BattleSub_0225B7B4::
; Leaf function (calls nothing)
; arm at 0x0225B7B4, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0225B7B4 18009fe5
	ldr      r0, [r0]                 ; 0225B7B8 000090e5
	add      r0, r0, #0xf00           ; 0225B7BC 0f0c80e2
	ldrsh    r0, [r0, #0xbe]          ; 0225B7C0 fe0bd0e1
	cmp      r0, #0                   ; 0225B7C4 000050e3
	moveq    r0, #1                   ; 0225B7C8 0100a003
	movne    r0, #0                   ; 0225B7CC 0000a013
	bx       lr                       ; 0225B7D0 1eff2fe1
	.word    0x0225F900          ; 0225B7D4


BattleSub_0225B7D8::
; Leaf function (calls nothing)
; arm at 0x0225B7D8, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225B7D8 38402de9
	ldr      r4, [pc, #0x34]          ; 0225B7DC 34409fe5
	mov      r5, #0                   ; 0225B7E0 0050a0e3
	ldr      r1, [r4]                 ; 0225B7E4 001094e5
	mov      r0, r5                   ; 0225B7E8 0500a0e1
	add      r2, r1, #0x3b4           ; 0225B7EC ed2f81e2
	mov      r1, r5                   ; 0225B7F0 0510a0e1
	add      r2, r2, #0xc00           ; 0225B7F4 032b82e2
	bl       Memset_020CA784          ; 0225B7F8 e1bbf9eb
	ldr      r0, [r4]                 ; 0225B7FC 000094e5
	sub      r1, r5, #1               ; 0225B800 011045e2
	add      r0, r0, #0xf00           ; 0225B804 0f0c80e2
	strh     r5, [r0, #0xbc]          ; 0225B808 bc5bc0e1
	ldr      r0, [r4]                 ; 0225B80C 000094e5
	str      r1, [r0, #0xfb8]         ; 0225B810 b81f80e5
	pop      {r3, r4, r5, pc}         ; 0225B814 3880bde8
	.word    0x0225F900          ; 0225B818


BattleSub_0225B81C::
; Leaf function (calls nothing)
; arm at 0x0225B81C, 0x48 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225B81C 38402de9
	ldr      r4, [pc, #0x38]          ; 0225B820 38409fe5
	mov      r5, #0                   ; 0225B824 0050a0e3
	ldr      r1, [r4]                 ; 0225B828 001094e5
	mov      r0, r5                   ; 0225B82C 0500a0e1
	add      r2, r1, #0x3b4           ; 0225B830 ed2f81e2
	mov      r1, r5                   ; 0225B834 0510a0e1
	add      r2, r2, #0xc00           ; 0225B838 032b82e2
	bl       Sub_020CA888             ; 0225B83C 11bcf9eb
	ldr      r0, [r4]                 ; 0225B840 000094e5
	add      r0, r0, #0xf00           ; 0225B844 0f0c80e2
	strh     r5, [r0, #0xbc]          ; 0225B848 bc5bc0e1
	ldr      r0, [r4]                 ; 0225B84C 000094e5
	add      r0, r0, #0x3b8           ; 0225B850 ee0f80e2
	add      r0, r0, #0xc00           ; 0225B854 030b80e2
	bl       Sub_020CA9D4             ; 0225B858 5dbcf9eb
	pop      {r3, r4, r5, pc}         ; 0225B85C 3880bde8
	.word    0x0225F900          ; 0225B860


BattleSub_0225B864::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225B864, 0x28C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225B864 f8402de9
	sub      sp, sp, #0x60            ; 0225B868 60d04de2
	; ptr 0x0225F2CC
	ldr      r4, [pc, #0x270]         ; 0225B86C 70429fe5
	add      r3, sp, #8               ; 0225B870 08308de2
	mov      r2, #4                   ; 0225B874 0420a0e3
.loc_0225B878:
	ldrh     r0, [r4, #2]             ; 0225B878 b200d4e1
	ldrh     r1, [r4], #4             ; 0225B87C b410d4e0
	subs     r2, r2, #1               ; 0225B880 012052e2
	strh     r0, [r3, #2]             ; 0225B884 b200c3e1
	strh     r1, [r3], #4             ; 0225B888 b410c3e0
	bne      .loc_0225B878            ; 0225B88C f9ffff1a
	ldr      r7, [pc, #0x250]         ; 0225B890 50729fe5
	ldr      r2, [r7]                 ; 0225B894 002097e5
	add      r0, r2, #0xf00           ; 0225B898 0f0c82e2
	ldrsh    r0, [r0, #0xbc]          ; 0225B89C fc0bd0e1
	cmp      r0, #1                   ; 0225B8A0 010050e3
	bne      .loc_0225B8D8            ; 0225B8A4 0b00001a
	add      r3, sp, #8               ; 0225B8A8 08308de2
	mov      r0, #1                   ; 0225B8AC 0100a0e3
	mov      r1, #0xf1                ; 0225B8B0 f110a0e3
	mov      r2, #8                   ; 0225B8B4 0820a0e3
	bl       Sub_0207F60C             ; 0225B8B8 538ff8eb
	ldr      r0, [r7]                 ; 0225B8BC 000097e5
	add      sp, sp, #0x60            ; 0225B8C0 60d08de2
	add      r0, r0, #0xf00           ; 0225B8C4 0f0c80e2
	ldrsh    r1, [r0, #0xbc]          ; 0225B8C8 fc1bd0e1
	add      r1, r1, #1               ; 0225B8CC 011081e2
	strh     r1, [r0, #0xbc]          ; 0225B8D0 bc1bc0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0225B8D4 f880bde8
.loc_0225B8D8:
	cmp      r0, #2                   ; 0225B8D8 020050e3
	bne      .loc_0225B9DC            ; 0225B8DC 3e00001a
	mov      r0, #0x80                ; 0225B8E0 8000a0e3
	mov      r5, #0                   ; 0225B8E4 0050a0e3
	mov      r6, #2                   ; 0225B8E8 0260a0e3
	add      r4, sp, #0x3c            ; 0225B8EC 3c408de2
	str      r0, [sp]                 ; 0225B8F0 00008de5
	mov      ip, #0xc0                ; 0225B8F4 c0c0a0e3
	mov      r0, r4                   ; 0225B8F8 0400a0e1
	mov      r1, r6                   ; 0225B8FC 0610a0e1
	mov      r2, r5                   ; 0225B900 0520a0e1
	mov      r3, r5                   ; 0225B904 0530a0e1
	str      ip, [sp, #4]             ; 0225B908 04c08de5
	bl       Sub_020CA7AC             ; 0225B90C a6bbf9eb
	str      r5, [sp]                 ; 0225B910 00508de5
	str      r4, [sp, #4]             ; 0225B914 04408de5
	ldr      r0, [r7]                 ; 0225B918 000097e5
	mov      r4, #1                   ; 0225B91C 0140a0e3
	add      r0, r0, #0x3b4           ; 0225B920 ed0f80e2
	ldr      r1, [pc, #0x1c0]         ; 0225B924 c0119fe5
	mov      r2, r4                   ; 0225B928 0420a0e1
	add      r0, r0, #0xc00           ; 0225B92C 030b80e2
	mov      r3, #4                   ; 0225B930 0430a0e3
	bl       Sub_020CA7D4             ; 0225B934 a6bbf9eb
	mov      r0, #3                   ; 0225B938 0300a0e3
	mov      r1, #0x90                ; 0225B93C 9010a0e3
	str      r0, [sp, #0x24]          ; 0225B940 24008de5
	mov      r0, #0xb0                ; 0225B944 b000a0e3
	str      r1, [sp, #0x28]          ; 0225B948 28108de5
	mov      r1, #0xf                 ; 0225B94C 0f10a0e3
	str      r0, [sp, #0x2c]          ; 0225B950 2c008de5
	add      r0, sp, #0x18            ; 0225B954 18008de2
	str      r1, [sp, #0x38]          ; 0225B958 38108de5
	str      r4, [sp, #0x18]          ; 0225B95C 18408de5
	str      r4, [sp, #0x1c]          ; 0225B960 1c408de5
	str      r6, [sp, #0x20]          ; 0225B964 20608de5
	str      r5, [sp, #0x30]          ; 0225B968 30508de5
	str      r5, [sp, #0x34]          ; 0225B96C 34508de5
	bl       Sub_0208D780             ; 0225B970 82c7f8eb
	ldr      r2, [r7]                 ; 0225B974 002097e5
	mov      r1, #0xf1                ; 0225B978 f110a0e3
	str      r0, [r2, #0xfb8]         ; 0225B97C b80f82e5
	mov      r0, r4                   ; 0225B980 0400a0e1
	mov      r2, #8                   ; 0225B984 0820a0e3
	add      r3, sp, #8               ; 0225B988 08308de2
	bl       Sub_0207F60C             ; 0225B98C 1e8ff8eb
	ldr      r1, [r7]                 ; 0225B990 001097e5
	mov      r2, r6                   ; 0225B994 0620a0e1
	str      r5, [sp]                 ; 0225B998 00508de5
	add      r0, r1, #0xf00           ; 0225B99C 0f0c81e2
	ldrsh    r0, [r0, #0xbe]          ; 0225B9A0 fe0bd0e1
	add      r3, r1, #0xfc0           ; 0225B9A4 3f3d81e2
	asr      r1, r0, #0x1f            ; 0225B9A8 c01fa0e1
	bl       NumberToText             ; 0225B9AC 0126f9eb
	ldr      r1, [r7]                 ; 0225B9B0 001097e5
	ldr      r0, [r1, #0xfb8]         ; 0225B9B4 b80f91e5
	add      r1, r1, #0xfc0           ; 0225B9B8 3f1d81e2
	bl       Sub_0208D950             ; 0225B9BC e3c7f8eb
	ldr      r0, [r7]                 ; 0225B9C0 000097e5
	add      sp, sp, #0x60            ; 0225B9C4 60d08de2
	add      r0, r0, #0xf00           ; 0225B9C8 0f0c80e2
	ldrsh    r1, [r0, #0xbc]          ; 0225B9CC fc1bd0e1
	add      r1, r1, #1               ; 0225B9D0 011081e2
	strh     r1, [r0, #0xbc]          ; 0225B9D4 bc1bc0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0225B9D8 f880bde8
.loc_0225B9DC:
	cmp      r0, #3                   ; 0225B9DC 030050e3
	addne    sp, sp, #0x60            ; 0225B9E0 60d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 0225B9E4 f880bd18
	ldr      r1, [r2, #0xfc8]         ; 0225B9E8 c81f92e5
	add      r0, r1, #1               ; 0225B9EC 010081e2
	str      r0, [r2, #0xfc8]         ; 0225B9F0 c80f82e5
	cmp      r1, #0x3c                ; 0225B9F4 3c0051e3
	blt      .loc_0225BA20            ; 0225B9F8 080000ba
	ldr      r0, [r7]                 ; 0225B9FC 000097e5
	mov      r1, #0                   ; 0225BA00 0010a0e3
	str      r1, [r0, #0xfc8]         ; 0225BA04 c81f80e5
	ldr      r0, [r7]                 ; 0225BA08 000097e5
	add      r0, r0, #0xf00           ; 0225BA0C 0f0c80e2
	ldrsh    r1, [r0, #0xbe]          ; 0225BA10 fe1bd0e1
	cmp      r1, #0                   ; 0225BA14 000051e3
	subgt    r1, r1, #1               ; 0225BA18 011041c2
	strhgt   r1, [r0, #0xbe]          ; 0225BA1C be1bc0c1
.loc_0225BA20:
	ldr      r4, [pc, #0xc0]          ; 0225BA20 c0409fe5
	ldr      r1, [r4]                 ; 0225BA24 001094e5
	add      r0, r1, #0xf00           ; 0225BA28 0f0c81e2
	ldrsh    r0, [r0, #0xbe]          ; 0225BA2C fe0bd0e1
	cmp      r0, #0                   ; 0225BA30 000050e3
	add      r0, r1, #0x3b4           ; 0225BA34 ed0f81e2
	bge      .loc_0225BA64            ; 0225BA38 090000aa
	add      r0, r0, #0xc00           ; 0225BA3C 030b80e2
	mov      r1, #1                   ; 0225BA40 0110a0e3
	bl       Sub_020CA930             ; 0225BA44 b9bbf9eb
	ldr      r0, [r4]                 ; 0225BA48 000094e5
	mov      r1, #0x90                ; 0225BA4C 9010a0e3
	ldr      r0, [r0, #0xfb8]         ; 0225BA50 b80f90e5
	mov      r2, #0xe0                ; 0225BA54 e020a0e3
	bl       Sub_0208D814             ; 0225BA58 6dc7f8eb
	add      sp, sp, #0x60            ; 0225BA5C 60d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0225BA60 f880bde8
.loc_0225BA64:
	mov      r5, #0                   ; 0225BA64 0050a0e3
	mov      r1, r5                   ; 0225BA68 0510a0e1
	add      r0, r0, #0xc00           ; 0225BA6C 030b80e2
	bl       Sub_020CA930             ; 0225BA70 aebbf9eb
	ldr      r0, [r4]                 ; 0225BA74 000094e5
	mov      r1, #0x90                ; 0225BA78 9010a0e3
	ldr      r0, [r0, #0xfb8]         ; 0225BA7C b80f90e5
	mov      r2, #0xb0                ; 0225BA80 b020a0e3
	bl       Sub_0208D814             ; 0225BA84 62c7f8eb
	ldr      r1, [r4]                 ; 0225BA88 001094e5
	mov      r2, #2                   ; 0225BA8C 0220a0e3
	str      r5, [sp]                 ; 0225BA90 00508de5
	add      r0, r1, #0xf00           ; 0225BA94 0f0c81e2
	ldrsh    r0, [r0, #0xbe]          ; 0225BA98 fe0bd0e1
	add      r3, r1, #0xfc0           ; 0225BA9C 3f3d81e2
	asr      r1, r0, #0x1f            ; 0225BAA0 c01fa0e1
	bl       NumberToText             ; 0225BAA4 c325f9eb
	ldr      r1, [r4]                 ; 0225BAA8 001094e5
	add      r0, r1, #0xf00           ; 0225BAAC 0f0c81e2
	ldrsh    r0, [r0, #0xbe]          ; 0225BAB0 fe0bd0e1
	add      r2, r1, #0xfc0           ; 0225BAB4 3f2d81e2
	cmp      r0, #0xa                 ; 0225BAB8 0a0050e3
	ldr      r0, [r1, #0xfb8]         ; 0225BABC b80f91e5
	bge      .loc_0225BAD4            ; 0225BAC0 030000aa
	mov      r1, #5                   ; 0225BAC4 0510a0e3
	bl       Sub_0208D978             ; 0225BAC8 aac7f8eb
	add      sp, sp, #0x60            ; 0225BACC 60d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0225BAD0 f880bde8
.loc_0225BAD4:
	mov      r1, #1                   ; 0225BAD4 0110a0e3
	bl       Sub_0208D978             ; 0225BAD8 a6c7f8eb
	add      sp, sp, #0x60            ; 0225BADC 60d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0225BAE0 f880bde8
	.word    0x0225F2CC          ; 0225BAE4
	.word    0x0225F900          ; 0225BAE8
	.word    0x00000717          ; 0225BAEC


BattleSub_0225BAF0::
; Leaf function (calls nothing)
; arm at 0x0225BAF0, 0xB0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225BAF0 70402de9
	sub      sp, sp, #8               ; 0225BAF4 08d04de2
	ldr      r0, [pc, #0x94]          ; 0225BAF8 94009fe5
	ldr      r0, [r0]                 ; 0225BAFC 000090e5
	cmp      r0, #0                   ; 0225BB00 000050e3
	addne    sp, sp, #8               ; 0225BB04 08d08d12
	popne    {r4, r5, r6, pc}         ; 0225BB08 7080bd18
	ldr      r0, [pc, #0x84]          ; 0225BB0C 84009fe5
	mov      r1, #0xb4                ; 0225BB10 b410a0e3
	ldr      r0, [r0]                 ; 0225BB14 000090e5
	mov      r2, #4                   ; 0225BB18 0420a0e3
	bl       HeapAlloc                ; 0225BB1C ea32f7eb
	movs     r5, r0                   ; 0225BB20 0050b0e1
	beq      .loc_0225BB2C            ; 0225BB24 0000000a
	bl       AllocCountInc            ; 0225BB28 7a79f8eb
.loc_0225BB2C:
	ldr      r4, [pc, #0x60]          ; 0225BB2C 60409fe5
	mov      r6, #0                   ; 0225BB30 0060a0e3
	mov      r0, r5                   ; 0225BB34 0500a0e1
	mov      r1, r6                   ; 0225BB38 0610a0e1
	mov      r2, #0xb4                ; 0225BB3C b420a0e3
	str      r5, [r4, #4]             ; 0225BB40 045084e5
	bl       MiCpuFill8               ; 0225BB44 0fb1f6eb
	mov      r5, #1                   ; 0225BB48 0150a0e3
	str      r5, [r4]                 ; 0225BB4C 005084e5
	ldr      r0, [r4, #4]             ; 0225BB50 040094e5
	sub      r1, r5, #2               ; 0225BB54 021045e2
	str      r1, [r0, #0xac]          ; 0225BB58 ac1080e5
	ldr      r2, [r4, #4]             ; 0225BB5C 042094e5
	; func pointer
	ldr      r0, [pc, #0x34]          ; 0225BB60 34009fe5
	mov      r1, r6                   ; 0225BB64 0610a0e1
	str      r6, [r2, #0xb0]          ; 0225BB68 b06082e5
	bl       #0x2266f80               ; 0225BB6C 032d00eb
	str      r6, [sp]                 ; 0225BB70 00608de5
	mov      r0, r5                   ; 0225BB74 0500a0e1
	mov      r1, #0xf0                ; 0225BB78 f010a0e3
	mov      r2, #0xb0                ; 0225BB7C b020a0e3
	mov      r3, #0xe                 ; 0225BB80 0e30a0e3
	str      r6, [sp, #4]             ; 0225BB84 04608de5
	bl       #0x2269ff0               ; 0225BB88 183900eb
	add      sp, sp, #8               ; 0225BB8C 08d08de2
	pop      {r4, r5, r6, pc}         ; 0225BB90 7080bde8
	.word    0x022608B8          ; 0225BB94
	.word    0x02173614          ; 0225BB98
	; func pointer -> Sub_0225BBF8
	.word    0x0225BBF8          ; 0225BB9C


BattleSub_0225BBA0::
; Leaf function (calls nothing)
; arm at 0x0225BBA0, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225BBA0 10402de9
	ldr      r0, [pc, #0x44]          ; 0225BBA4 44009fe5
	ldr      r1, [r0]                 ; 0225BBA8 001090e5
	cmp      r1, #0                   ; 0225BBAC 000051e3
	popeq    {r4, pc}                 ; 0225BBB0 1080bd08
	ldr      r4, [r0, #4]             ; 0225BBB4 044090e5
	cmp      r4, #0                   ; 0225BBB8 000054e3
	beq      .loc_0225BBC4            ; 0225BBBC 0000000a
	bl       AllocCountDec            ; 0225BBC0 5a79f8eb
.loc_0225BBC4:
	ldr      r0, [pc, #0x28]          ; 0225BBC4 28009fe5
	mov      r1, r4                   ; 0225BBC8 0410a0e1
	ldr      r0, [r0]                 ; 0225BBCC 000090e5
	bl       HeapFree                 ; 0225BBD0 c932f7eb
	mov      r0, #0                   ; 0225BBD4 0000a0e3
	ldr      r2, [pc, #0x10]          ; 0225BBD8 10209fe5
	mov      r1, r0                   ; 0225BBDC 0010a0e1
	str      r0, [r2]                 ; 0225BBE0 000082e5
	bl       #0x2266f80               ; 0225BBE4 e52c00eb
	bl       #0x226a0c4               ; 0225BBE8 353900eb
	pop      {r4, pc}                 ; 0225BBEC 1080bde8
	.word    0x022608B8          ; 0225BBF0
	.word    0x02173614          ; 0225BBF4


Sub_0225BBF8::
; Leaf function (calls nothing)
; arm at 0x0225BBF8, 0x24 bytes
; called from 0 known site(s)
	.arm
	ldr      r3, [pc, #0x18]          ; 0225BBF8 18309fe5
	ldr      ip, [r3, #4]             ; 0225BBFC 04c093e5
	str      r1, [ip, #0xac]          ; 0225BC00 ac108ce5
	ldr      r1, [r3, #4]             ; 0225BC04 041093e5
	str      r2, [r1, #0xb0]          ; 0225BC08 b02081e5
	ldr      r1, [r3, #4]             ; 0225BC0C 041093e5
	str      r0, [r1, #0xa4]          ; 0225BC10 a40081e5
	bx       lr                       ; 0225BC14 1eff2fe1
	.word    0x022608B8          ; 0225BC18


BattleSub_0225BC1C::
; Leaf function (calls nothing)
; arm at 0x0225BC1C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225BC1C 14009fe5
	ldr      r0, [r0, #4]             ; 0225BC20 040090e5
	ldr      r0, [r0, #0x9c]          ; 0225BC24 9c0090e5
	cmp      r0, #0                   ; 0225BC28 000050e3
	movne    r0, #1                   ; 0225BC2C 0100a013
	moveq    r0, #0                   ; 0225BC30 0000a003
	bx       lr                       ; 0225BC34 1eff2fe1
	.word    0x022608B8          ; 0225BC38


BattleSub_0225BC3C::
; Leaf function (calls nothing)
; arm at 0x0225BC3C, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225BC3C 14009fe5
	ldr      r0, [r0, #4]             ; 0225BC40 040090e5
	ldr      r0, [r0, #0x9c]          ; 0225BC44 9c0090e5
	cmp      r0, #0x3e8               ; 0225BC48 fa0f50e3
	moveq    r0, #1                   ; 0225BC4C 0100a003
	movne    r0, #0                   ; 0225BC50 0000a013
	bx       lr                       ; 0225BC54 1eff2fe1
	.word    0x022608B8          ; 0225BC58


BattleSub_0225BC5C::
; Leaf function (calls nothing)
; arm at 0x0225BC5C, 0x28 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225BC5C 10402de9
	ldr      r4, [pc, #0x18]          ; 0225BC60 18409fe5
	mov      r2, #0x80                ; 0225BC64 8020a0e3
	ldr      r1, [r4, #4]             ; 0225BC68 041094e5
	bl       MiCpuCopy8               ; 0225BC6C 23b1f6eb
	ldr      r0, [r4, #4]             ; 0225BC70 040094e5
	mov      r1, #0x1e                ; 0225BC74 1e10a0e3
	str      r1, [r0, #0x9c]          ; 0225BC78 9c1080e5
	pop      {r4, pc}                 ; 0225BC7C 1080bde8
	.word    0x022608B8          ; 0225BC80


BattleSub_0225BC84::
; Leaf function (calls nothing)
; arm at 0x0225BC84, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 0225BC84 14109fe5
	mov      r3, #0x28                ; 0225BC88 2830a0e3
	ldr      r2, [r1, #4]             ; 0225BC8C 042091e5
	str      r3, [r2, #0x9c]          ; 0225BC90 9c3082e5
	ldr      r1, [r1, #4]             ; 0225BC94 041091e5
	str      r0, [r1, #0xa0]          ; 0225BC98 a00081e5
	bx       lr                       ; 0225BC9C 1eff2fe1
	.word    0x022608B8          ; 0225BCA0


BattleSub_0225BCA4::
; Leaf function (calls nothing)
; arm at 0x0225BCA4, 0x2C bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225BCA4 10402de9
	ldr      r4, [pc, #0x1c]          ; 0225BCA8 1c409fe5
	mov      r2, #0x14                ; 0225BCAC 1420a0e3
	ldr      r1, [r4, #4]             ; 0225BCB0 041094e5
	add      r1, r1, #0x80            ; 0225BCB4 801081e2
	bl       MiCpuCopy8               ; 0225BCB8 10b1f6eb
	ldr      r0, [r4, #4]             ; 0225BCBC 040094e5
	mov      r1, #0x32                ; 0225BCC0 3210a0e3
	str      r1, [r0, #0x9c]          ; 0225BCC4 9c1080e5
	pop      {r4, pc}                 ; 0225BCC8 1080bde8
	.word    0x022608B8          ; 0225BCCC


BattleSub_0225BCD0::
; Leaf function (calls nothing)
; arm at 0x0225BCD0, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 0225BCD0 14109fe5
	mov      r3, #0x3c                ; 0225BCD4 3c30a0e3
	ldr      r2, [r1, #4]             ; 0225BCD8 042091e5
	str      r3, [r2, #0x9c]          ; 0225BCDC 9c3082e5
	ldr      r1, [r1, #4]             ; 0225BCE0 041091e5
	str      r0, [r1, #0xa0]          ; 0225BCE4 a00081e5
	bx       lr                       ; 0225BCE8 1eff2fe1
	.word    0x022608B8          ; 0225BCEC


BattleSub_0225BCF0::
; Leaf function (calls nothing)
; arm at 0x0225BCF0, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 0225BCF0 14109fe5
	mov      r2, #0x46                ; 0225BCF4 4620a0e3
	ldr      r3, [r1, #4]             ; 0225BCF8 043091e5
	str      r0, [r3, #0x94]          ; 0225BCFC 940083e5
	ldr      r0, [r1, #4]             ; 0225BD00 040091e5
	str      r2, [r0, #0x9c]          ; 0225BD04 9c2080e5
	bx       lr                       ; 0225BD08 1eff2fe1
	.word    0x022608B8          ; 0225BD0C


BattleSub_0225BD10::
; Leaf function (calls nothing)
; arm at 0x0225BD10, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 0225BD10 14109fe5
	mov      r3, #0x50                ; 0225BD14 5030a0e3
	ldr      r2, [r1, #4]             ; 0225BD18 042091e5
	str      r3, [r2, #0x9c]          ; 0225BD1C 9c3082e5
	ldr      r1, [r1, #4]             ; 0225BD20 041091e5
	str      r0, [r1, #0xa0]          ; 0225BD24 a00081e5
	bx       lr                       ; 0225BD28 1eff2fe1
	.word    0x022608B8          ; 0225BD2C


BattleSub_0225BD30::
; Leaf function (calls nothing)
; arm at 0x0225BD30, 0xC0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225BD30 f0412de9
	ldr      r4, [pc, #0xb0]          ; 0225BD34 b0409fe5
	mov      r8, r0                   ; 0225BD38 0080a0e1
	ldr      r5, [r4, #4]             ; 0225BD3C 045094e5
	mov      r7, r1                   ; 0225BD40 0170a0e1
	ldr      r0, [r5, #0xa8]          ; 0225BD44 a80095e5
	mov      r6, r2                   ; 0225BD48 0260a0e1
	cmp      r0, #0                   ; 0225BD4C 000050e3
	bne      .loc_0225BD8C            ; 0225BD50 0d00001a
	bl       #0x2266f0c               ; 0225BD54 6c2c00eb
	cmp      r0, #0                   ; 0225BD58 000050e3
	bne      .loc_0225BDE4            ; 0225BD5C 2000001a
	mov      r0, r8                   ; 0225BD60 0800a0e1
	mov      r1, r7                   ; 0225BD64 0710a0e1
	mov      r2, r6                   ; 0225BD68 0620a0e1
	bl       #0x2266ec4               ; 0225BD6C 542c00eb
	ldr      r1, [r4, #4]             ; 0225BD70 041094e5
	str      r0, [r1, #0xa4]          ; 0225BD74 a40081e5
	ldr      r1, [r4, #4]             ; 0225BD78 041094e5
	ldr      r0, [r1, #0xa8]          ; 0225BD7C a80091e5
	add      r0, r0, #1               ; 0225BD80 010080e2
	str      r0, [r1, #0xa8]          ; 0225BD84 a80081e5
	b        .loc_0225BDE4            ; 0225BD88 150000ea
.loc_0225BD8C:
	cmp      r0, #1                   ; 0225BD8C 010050e3
	bne      .loc_0225BDB0            ; 0225BD90 0600001a
	bl       #0x2266f0c               ; 0225BD94 5c2c00eb
	cmp      r0, #0                   ; 0225BD98 000050e3
	ldreq    r1, [r4, #4]             ; 0225BD9C 04109405
	ldreq    r0, [r1, #0xa8]          ; 0225BDA0 a8009105
	addeq    r0, r0, #1               ; 0225BDA4 01008002
	streq    r0, [r1, #0xa8]          ; 0225BDA8 a8008105
	b        .loc_0225BDE4            ; 0225BDAC 0c0000ea
.loc_0225BDB0:
	cmp      r0, #2                   ; 0225BDB0 020050e3
	bne      .loc_0225BDE4            ; 0225BDB4 0a00001a
	bl       #0x2266fe0               ; 0225BDB8 882c00eb
	ldr      r1, [r5, #0xa4]          ; 0225BDBC a41095e5
	cmp      r1, r0                   ; 0225BDC0 000051e1
	bne      .loc_0225BDE4            ; 0225BDC4 0600001a
	mov      r1, #0                   ; 0225BDC8 0010a0e3
	str      r1, [r5, #0xa8]          ; 0225BDCC a81085e5
	ldr      r0, [r4, #4]             ; 0225BDD0 040094e5
	sub      r1, r1, #1               ; 0225BDD4 011041e2
	str      r1, [r0, #0xa4]          ; 0225BDD8 a41080e5
	mov      r0, #1                   ; 0225BDDC 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0225BDE0 f081bde8
.loc_0225BDE4:
	mov      r0, #0                   ; 0225BDE4 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0225BDE8 f081bde8
	.word    0x022608B8          ; 0225BDEC


BattleSub_0225BDF0::
; Leaf function (calls nothing)
; arm at 0x0225BDF0, 0x5C bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225BDF0 10402de9
	ldr      r4, [pc, #0x4c]          ; 0225BDF4 4c409fe5
	ldr      ip, [r4, #4]             ; 0225BDF8 04c094e5
	ldr      r3, [ip, #0xac]          ; 0225BDFC ac309ce5
	cmp      r3, r0                   ; 0225BE00 000053e1
	movne    r0, #0                   ; 0225BE04 0000a013
	popne    {r4, pc}                 ; 0225BE08 1080bd18
	ldr      r0, [ip, #0xb0]          ; 0225BE0C b0009ce5
	bl       MiCpuCopy8               ; 0225BE10 bab0f6eb
	ldr      r0, [r4, #4]             ; 0225BE14 040094e5
	ldr      r0, [r0, #0xa4]          ; 0225BE18 a40090e5
	bl       #0x2266f44               ; 0225BE1C 482c00eb
	ldr      r0, [r4, #4]             ; 0225BE20 040094e5
	mvn      r2, #0                   ; 0225BE24 0020e0e3
	str      r2, [r0, #0xac]          ; 0225BE28 ac2080e5
	ldr      r0, [r4, #4]             ; 0225BE2C 040094e5
	mov      r1, #0                   ; 0225BE30 0010a0e3
	str      r1, [r0, #0xb0]          ; 0225BE34 b01080e5
	ldr      r1, [r4, #4]             ; 0225BE38 041094e5
	mov      r0, #1                   ; 0225BE3C 0100a0e3
	str      r2, [r1, #0xa4]          ; 0225BE40 a42081e5
	pop      {r4, pc}                 ; 0225BE44 1080bde8
	.word    0x022608B8          ; 0225BE48


BattleSub_0225BE4C::
; General logic (not yet identified)
; arm at 0x0225BE4C, 0x188 bytes
; calls: BattleSub_0225BD30, BattleSub_0225BDF0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225BE4C 70402de9
	mov      r4, #0                   ; 0225BE50 0040a0e3
	bl       #0x2266fa8               ; 0225BE54 532c00eb
	cmp      r0, #0                   ; 0225BE58 000050e3
	ldrne    r0, [pc, #0x16c]         ; 0225BE5C 6c019f15
	ldr      r5, [pc, #0x168]         ; 0225BE60 68519fe5
	ldrne    r0, [r0, #4]             ; 0225BE64 04009015
	movne    r1, #0x3e8               ; 0225BE68 fa1fa013
	strne    r1, [r0, #0x9c]          ; 0225BE6C 9c108015
	ldr      r1, [r5, #4]             ; 0225BE70 041095e5
	ldr      r0, [r1, #0x9c]          ; 0225BE74 9c0091e5
	cmp      r0, #0                   ; 0225BE78 000050e3
	popeq    {r4, r5, r6, pc}         ; 0225BE7C 7080bd08
	cmp      r0, #0x3c                ; 0225BE80 3c0050e3
	bgt      .loc_0225BEB0            ; 0225BE84 090000ca
	bge      .loc_0225BF38            ; 0225BE88 2a0000aa
	cmp      r0, #0x28                ; 0225BE8C 280050e3
	bgt      .loc_0225BEA4            ; 0225BE90 030000ca
	bge      .loc_0225BEE4            ; 0225BE94 120000aa
	cmp      r0, #0x1e                ; 0225BE98 1e0050e3
	beq      .loc_0225BEC8            ; 0225BE9C 0900000a
	pop      {r4, r5, r6, pc}         ; 0225BEA0 7080bde8
.loc_0225BEA4:
	cmp      r0, #0x32                ; 0225BEA4 320050e3
	beq      .loc_0225BF18            ; 0225BEA8 1a00000a
	pop      {r4, r5, r6, pc}         ; 0225BEAC 7080bde8
.loc_0225BEB0:
	cmp      r0, #0x50                ; 0225BEB0 500050e3
	popgt    {r4, r5, r6, pc}         ; 0225BEB4 7080bdc8
	bge      .loc_0225BF94            ; 0225BEB8 350000aa
	cmp      r0, #0x46                ; 0225BEBC 460050e3
	beq      .loc_0225BF74            ; 0225BEC0 2b00000a
	pop      {r4, r5, r6, pc}         ; 0225BEC4 7080bde8
.loc_0225BEC8:
	mov      r0, r4                   ; 0225BEC8 0400a0e1
	mov      r2, #0x80                ; 0225BECC 8020a0e3
	bl       BattleSub_0225BD30       ; 0225BED0 96ffffeb
	cmp      r0, #0                   ; 0225BED4 000050e3
	ldrne    r0, [r5, #4]             ; 0225BED8 04009515
	strne    r4, [r0, #0x9c]          ; 0225BEDC 9c408015
	pop      {r4, r5, r6, pc}         ; 0225BEE0 7080bde8
.loc_0225BEE4:
	mov      r6, #0x80                ; 0225BEE4 8060a0e3
	mov      r0, r4                   ; 0225BEE8 0400a0e1
	mov      r2, r6                   ; 0225BEEC 0620a0e1
	bl       BattleSub_0225BDF0       ; 0225BEF0 beffffeb
	cmp      r0, #0                   ; 0225BEF4 000050e3
	popeq    {r4, r5, r6, pc}         ; 0225BEF8 7080bd08
	ldr      r0, [r5, #4]             ; 0225BEFC 040095e5
	mov      r2, r6                   ; 0225BF00 0620a0e1
	ldr      r1, [r0, #0xa0]          ; 0225BF04 a01090e5
	bl       MiCpuCopy8               ; 0225BF08 7cb0f6eb
	ldr      r0, [r5, #4]             ; 0225BF0C 040095e5
	str      r4, [r0, #0x9c]          ; 0225BF10 9c4080e5
	pop      {r4, r5, r6, pc}         ; 0225BF14 7080bde8
.loc_0225BF18:
	add      r1, r1, #0x80            ; 0225BF18 801081e2
	mov      r0, #1                   ; 0225BF1C 0100a0e3
	mov      r2, #0x14                ; 0225BF20 1420a0e3
	bl       BattleSub_0225BD30       ; 0225BF24 81ffffeb
	cmp      r0, #0                   ; 0225BF28 000050e3
	ldrne    r0, [r5, #4]             ; 0225BF2C 04009515
	strne    r4, [r0, #0x9c]          ; 0225BF30 9c408015
	pop      {r4, r5, r6, pc}         ; 0225BF34 7080bde8
.loc_0225BF38:
	mov      r6, #0x14                ; 0225BF38 1460a0e3
	mov      r2, r6                   ; 0225BF3C 0620a0e1
	add      r1, r1, #0x80            ; 0225BF40 801081e2
	mov      r0, #1                   ; 0225BF44 0100a0e3
	bl       BattleSub_0225BDF0       ; 0225BF48 a8ffffeb
	cmp      r0, #0                   ; 0225BF4C 000050e3
	popeq    {r4, r5, r6, pc}         ; 0225BF50 7080bd08
	ldr      r0, [r5, #4]             ; 0225BF54 040095e5
	mov      r2, r6                   ; 0225BF58 0620a0e1
	ldr      r1, [r0, #0xa0]          ; 0225BF5C a01090e5
	add      r0, r0, #0x80            ; 0225BF60 800080e2
	bl       MiCpuCopy8               ; 0225BF64 65b0f6eb
	ldr      r0, [r5, #4]             ; 0225BF68 040095e5
	str      r4, [r0, #0x9c]          ; 0225BF6C 9c4080e5
	pop      {r4, r5, r6, pc}         ; 0225BF70 7080bde8
.loc_0225BF74:
	add      r1, r1, #0x94            ; 0225BF74 941081e2
	mov      r0, #2                   ; 0225BF78 0200a0e3
	mov      r2, #4                   ; 0225BF7C 0420a0e3
	bl       BattleSub_0225BD30       ; 0225BF80 6affffeb
	cmp      r0, #0                   ; 0225BF84 000050e3
	ldrne    r0, [r5, #4]             ; 0225BF88 04009515
	strne    r4, [r0, #0x9c]          ; 0225BF8C 9c408015
	pop      {r4, r5, r6, pc}         ; 0225BF90 7080bde8
.loc_0225BF94:
	mov      r6, #4                   ; 0225BF94 0460a0e3
	mov      r2, r6                   ; 0225BF98 0620a0e1
	add      r1, r1, #0x94            ; 0225BF9C 941081e2
	mov      r0, #2                   ; 0225BFA0 0200a0e3
	bl       BattleSub_0225BDF0       ; 0225BFA4 91ffffeb
	cmp      r0, #0                   ; 0225BFA8 000050e3
	popeq    {r4, r5, r6, pc}         ; 0225BFAC 7080bd08
	ldr      r0, [r5, #4]             ; 0225BFB0 040095e5
	mov      r2, r6                   ; 0225BFB4 0620a0e1
	ldr      r1, [r0, #0xa0]          ; 0225BFB8 a01090e5
	add      r0, r0, #0x94            ; 0225BFBC 940080e2
	bl       MiCpuCopy8               ; 0225BFC0 4eb0f6eb
	ldr      r0, [r5, #4]             ; 0225BFC4 040095e5
	str      r4, [r0, #0x9c]          ; 0225BFC8 9c4080e5
	pop      {r4, r5, r6, pc}         ; 0225BFCC 7080bde8
	.word    0x022608B8          ; 0225BFD0


BattleSub_0225BFD4::
; General logic (not yet identified)
; arm at 0x0225BFD4, 0xA0 bytes
; calls: BattleSub_0225BC3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225BFD4 38402de9
	ldr      r5, [pc, #0x80]          ; 0225BFD8 80509fe5
	ldr      r0, [pc, #0x80]          ; 0225BFDC 80009fe5
	ldrb     r3, [r5]                 ; 0225BFE0 0030d5e5
	ldr      r4, [r0]                 ; 0225BFE4 004090e5
	; ptr 0x0225F5A4
	ldr      r1, [pc, #0x78]          ; 0225BFE8 78109fe5
	lsl      r0, r3, #4               ; 0225BFEC 0302a0e1
	ldrh     r2, [r4, r0]             ; 0225BFF0 b02094e1
	add      r0, r4, r3, lsl #4       ; 0225BFF4 030284e0
	add      r0, r0, #2               ; 0225BFF8 020080e2
	ldr      r1, [r1, r2, lsl #2]     ; 0225BFFC 021191e7
	blx      r1                       ; 0225C000 31ff2fe1
	ldrb     r2, [r5]                 ; 0225C004 0020d5e5
	lsl      r1, r2, #4               ; 0225C008 0212a0e1
	ldrh     r1, [r4, r1]             ; 0225C00C b11094e1
	cmp      r1, #0x25                ; 0225C010 250051e3
	moveq    r0, #1                   ; 0225C014 0100a003
	popeq    {r3, r4, r5, pc}         ; 0225C018 3880bd08
	cmp      r0, #1                   ; 0225C01C 010050e3
	bne      .loc_0225C058            ; 0225C020 0c00001a
	ldr      r0, [pc, #0x40]          ; 0225C024 40009fe5
	add      r3, r2, #1               ; 0225C028 013082e2
	ldr      r1, [r0]                 ; 0225C02C 001090e5
	ldr      r0, [pc, #0x38]          ; 0225C030 38009fe5
	mov      r2, #0                   ; 0225C034 0020a0e3
	strb     r3, [r5]                 ; 0225C038 0030c5e5
	strb     r2, [r0]                 ; 0225C03C 0020c0e5
	cmp      r1, #0                   ; 0225C040 000051e3
	beq      .loc_0225C058            ; 0225C044 0300000a
	bl       BattleSub_0225BC3C       ; 0225C048 fbfeffeb
	cmp      r0, #0                   ; 0225C04C 000050e3
	movne    r0, #1                   ; 0225C050 0100a013
	popne    {r3, r4, r5, pc}         ; 0225C054 3880bd18
.loc_0225C058:
	mov      r0, #0                   ; 0225C058 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0225C05C 3880bde8
	.word    0x0226086E          ; 0225C060
	.word    0x02260874          ; 0225C064
	.word    0x0225F5A4          ; 0225C068
	.word    0x0225FB10          ; 0225C06C
	.word    0x0226086C          ; 0225C070


BattleStep00SkillEffect::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225C074, 0x3B0 bytes
; calls: BattleSub_022453AC, Sub_022444F8, BattleSub_022447CC, BattleSub_02244820, BattleSub_022447F8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225C074 70402de9
	ldr      r1, [pc, #0x39c]         ; 0225C078 9c139fe5
	mov      r5, r0                   ; 0225C07C 0050a0e1
	ldrb     r0, [r1]                 ; 0225C080 0000d1e5
	cmp      r0, #0                   ; 0225C084 000050e3
	bne      .loc_0225C3C0            ; 0225C088 cc00001a
	mov      r0, #3                   ; 0225C08C 0300a0e3
	bl       BattleSub_022453AC       ; 0225C090 c5a4ffeb
	ldrsh    r1, [r5, #2]             ; 0225C094 f210d5e1
	ldrsh    r0, [r5, #4]             ; 0225C098 f400d5e1
	mov      r4, #0                   ; 0225C09C 0040a0e3
	mov      r2, r4                   ; 0225C0A0 0420a0e1
	cmp      r0, #0                   ; 0225C0A4 000050e3
	and      r0, r1, #0xff            ; 0225C0A8 ff0001e2
	bne      .loc_0225C218            ; 0225C0AC 5900001a
	cmp      r0, #0x1f                ; 0225C0B0 1f0050e3
	addls    pc, pc, r0, lsl #2       ; 0225C0B4 00f18f90
	b        .loc_0225C38C            ; 0225C0B8 b30000ea
.loc_0225C0BC:
	b        .loc_0225C38C            ; 0225C0BC b20000ea
.loc_0225C0C0:
	b        .loc_0225C13C            ; 0225C0C0 1d0000ea
.loc_0225C0C4:
	b        .loc_0225C13C            ; 0225C0C4 1c0000ea
.loc_0225C0C8:
	b        .loc_0225C164            ; 0225C0C8 250000ea
.loc_0225C0CC:
	b        .loc_0225C13C            ; 0225C0CC 1a0000ea
.loc_0225C0D0:
	b        .loc_0225C184            ; 0225C0D0 2b0000ea
.loc_0225C0D4:
	b        .loc_0225C164            ; 0225C0D4 220000ea
.loc_0225C0D8:
	b        .loc_0225C1AC            ; 0225C0D8 330000ea
.loc_0225C0DC:
	b        .loc_0225C13C            ; 0225C0DC 160000ea
.loc_0225C0E0:
	b        .loc_0225C38C            ; 0225C0E0 a90000ea
.loc_0225C0E4:
	b        .loc_0225C184            ; 0225C0E4 260000ea
.loc_0225C0E8:
	b        .loc_0225C38C            ; 0225C0E8 a70000ea
.loc_0225C0EC:
	b        .loc_0225C164            ; 0225C0EC 1c0000ea
.loc_0225C0F0:
	b        .loc_0225C38C            ; 0225C0F0 a50000ea
.loc_0225C0F4:
	b        .loc_0225C1AC            ; 0225C0F4 2c0000ea
.loc_0225C0F8:
	b        .loc_0225C1F0            ; 0225C0F8 3c0000ea
.loc_0225C0FC:
	b        .loc_0225C13C            ; 0225C0FC 0e0000ea
.loc_0225C100:
	b        .loc_0225C38C            ; 0225C100 a10000ea
.loc_0225C104:
	b        .loc_0225C38C            ; 0225C104 a00000ea
.loc_0225C108:
	b        .loc_0225C38C            ; 0225C108 9f0000ea
.loc_0225C10C:
	b        .loc_0225C184            ; 0225C10C 1c0000ea
.loc_0225C110:
	b        .loc_0225C1CC            ; 0225C110 2d0000ea
.loc_0225C114:
	b        .loc_0225C38C            ; 0225C114 9c0000ea
.loc_0225C118:
	b        .loc_0225C38C            ; 0225C118 9b0000ea
.loc_0225C11C:
	b        .loc_0225C164            ; 0225C11C 100000ea
.loc_0225C120:
	b        .loc_0225C38C            ; 0225C120 990000ea
.loc_0225C124:
	b        .loc_0225C38C            ; 0225C124 980000ea
.loc_0225C128:
	b        .loc_0225C210            ; 0225C128 380000ea
.loc_0225C12C:
	b        .loc_0225C1AC            ; 0225C12C 1e0000ea
.loc_0225C130:
	b        .loc_0225C38C            ; 0225C130 950000ea
.loc_0225C134:
	b        .loc_0225C1F0            ; 0225C134 2d0000ea
.loc_0225C138:
	b        .loc_0225C214            ; 0225C138 350000ea
.loc_0225C13C:
	mov      r1, #0x58                ; 0225C13C 5810a0e3
	mov      r2, #1                   ; 0225C140 0120a0e3
.loc_0225C144:
	tst      r0, r2, lsl r4           ; 0225C144 120410e1
	bne      .loc_0225C158            ; 0225C148 0200001a
	add      r4, r4, #1               ; 0225C14C 014084e2
	cmp      r4, #4                   ; 0225C150 040054e3
	blt      .loc_0225C144            ; 0225C154 faffffba
.loc_0225C158:
	mul      r0, r4, r1               ; 0225C158 940100e0
	sub      r4, r0, #0x48            ; 0225C15C 484040e2
	b        .loc_0225C1E8            ; 0225C160 200000ea
.loc_0225C164:
	mov      r1, #0x58                ; 0225C164 5810a0e3
	mov      r2, #1                   ; 0225C168 0120a0e3
.loc_0225C16C:
	tst      r0, r2, lsl r4           ; 0225C16C 120410e1
	bne      .loc_0225C180            ; 0225C170 0200001a
	add      r4, r4, #1               ; 0225C174 014084e2
	cmp      r4, #4                   ; 0225C178 040054e3
	blt      .loc_0225C16C            ; 0225C17C faffffba
.loc_0225C180:
	b        .loc_0225C158            ; 0225C180 f4ffffea
.loc_0225C184:
	mov      r1, #0x58                ; 0225C184 5810a0e3
	mov      r2, #1                   ; 0225C188 0120a0e3
.loc_0225C18C:
	tst      r0, r2, lsl r4           ; 0225C18C 120410e1
	bne      .loc_0225C1A0            ; 0225C190 0200001a
	add      r4, r4, #1               ; 0225C194 014084e2
	cmp      r4, #4                   ; 0225C198 040054e3
	blt      .loc_0225C18C            ; 0225C19C faffffba
.loc_0225C1A0:
	mul      r0, r4, r1               ; 0225C1A0 940100e0
	add      r4, r0, #0x10            ; 0225C1A4 104080e2
	b        .loc_0225C1E8            ; 0225C1A8 0e0000ea
.loc_0225C1AC:
	mov      r1, #0x58                ; 0225C1AC 5810a0e3
	mov      r2, #1                   ; 0225C1B0 0120a0e3
.loc_0225C1B4:
	tst      r0, r2, lsl r4           ; 0225C1B4 120410e1
	bne      .loc_0225C1C8            ; 0225C1B8 0200001a
	add      r4, r4, #1               ; 0225C1BC 014084e2
	cmp      r4, #4                   ; 0225C1C0 040054e3
	blt      .loc_0225C1B4            ; 0225C1C4 faffffba
.loc_0225C1C8:
	b        .loc_0225C1A0            ; 0225C1C8 f4ffffea
.loc_0225C1CC:
	mov      r1, #1                   ; 0225C1CC 0110a0e3
.loc_0225C1D0:
	tst      r0, r1, lsl r4           ; 0225C1D0 110410e1
	bne      .loc_0225C1E4            ; 0225C1D4 0200001a
	add      r4, r4, #1               ; 0225C1D8 014084e2
	cmp      r4, #4                   ; 0225C1DC 040054e3
	blt      .loc_0225C1D0            ; 0225C1E0 faffffba
.loc_0225C1E4:
	mov      r4, #0x68                ; 0225C1E4 6840a0e3
.loc_0225C1E8:
	mov      r2, #0x20                ; 0225C1E8 2020a0e3
	b        .loc_0225C38C            ; 0225C1EC 660000ea
.loc_0225C1F0:
	mov      r1, #0x58                ; 0225C1F0 5810a0e3
	mov      r2, #1                   ; 0225C1F4 0120a0e3
.loc_0225C1F8:
	tst      r0, r2, lsl r4           ; 0225C1F8 120410e1
	bne      .loc_0225C20C            ; 0225C1FC 0200001a
	add      r4, r4, #1               ; 0225C200 014084e2
	cmp      r4, #4                   ; 0225C204 040054e3
	blt      .loc_0225C1F8            ; 0225C208 faffffba
.loc_0225C20C:
	b        .loc_0225C1A0            ; 0225C20C e3ffffea
.loc_0225C210:
	b        .loc_0225C1E4            ; 0225C210 f3ffffea
.loc_0225C214:
	b        .loc_0225C1E4            ; 0225C214 f2ffffea
.loc_0225C218:
	cmp      r0, #0x1f                ; 0225C218 1f0050e3
	addls    pc, pc, r0, lsl #2       ; 0225C21C 00f18f90
	b        .loc_0225C38C            ; 0225C220 590000ea
.loc_0225C224:
	b        .loc_0225C38C            ; 0225C224 580000ea
.loc_0225C228:
	b        .loc_0225C2A4            ; 0225C228 1d0000ea
.loc_0225C22C:
	b        .loc_0225C2A4            ; 0225C22C 1c0000ea
.loc_0225C230:
	b        .loc_0225C2D8            ; 0225C230 280000ea
.loc_0225C234:
	b        .loc_0225C2A4            ; 0225C234 1a0000ea
.loc_0225C238:
	b        .loc_0225C2F8            ; 0225C238 2e0000ea
.loc_0225C23C:
	b        .loc_0225C2D8            ; 0225C23C 250000ea
.loc_0225C240:
	b        .loc_0225C32C            ; 0225C240 390000ea
.loc_0225C244:
	b        .loc_0225C2A4            ; 0225C244 160000ea
.loc_0225C248:
	b        .loc_0225C38C            ; 0225C248 4f0000ea
.loc_0225C24C:
	b        .loc_0225C2F8            ; 0225C24C 290000ea
.loc_0225C250:
	b        .loc_0225C38C            ; 0225C250 4d0000ea
.loc_0225C254:
	b        .loc_0225C2D8            ; 0225C254 1f0000ea
.loc_0225C258:
	b        .loc_0225C38C            ; 0225C258 4b0000ea
.loc_0225C25C:
	b        .loc_0225C32C            ; 0225C25C 320000ea
.loc_0225C260:
	b        .loc_0225C350            ; 0225C260 3a0000ea
.loc_0225C264:
	b        .loc_0225C2A4            ; 0225C264 0e0000ea
.loc_0225C268:
	b        .loc_0225C38C            ; 0225C268 470000ea
.loc_0225C26C:
	b        .loc_0225C38C            ; 0225C26C 460000ea
.loc_0225C270:
	b        .loc_0225C38C            ; 0225C270 450000ea
.loc_0225C274:
	b        .loc_0225C2F8            ; 0225C274 1f0000ea
.loc_0225C278:
	b        .loc_0225C34C            ; 0225C278 330000ea
.loc_0225C27C:
	b        .loc_0225C38C            ; 0225C27C 420000ea
.loc_0225C280:
	b        .loc_0225C38C            ; 0225C280 410000ea
.loc_0225C284:
	b        .loc_0225C2D8            ; 0225C284 130000ea
.loc_0225C288:
	b        .loc_0225C38C            ; 0225C288 3f0000ea
.loc_0225C28C:
	b        .loc_0225C38C            ; 0225C28C 3e0000ea
.loc_0225C290:
	b        .loc_0225C370            ; 0225C290 360000ea
.loc_0225C294:
	b        .loc_0225C32C            ; 0225C294 240000ea
.loc_0225C298:
	b        .loc_0225C38C            ; 0225C298 3b0000ea
.loc_0225C29C:
	b        .loc_0225C350            ; 0225C29C 2b0000ea
.loc_0225C2A0:
	b        .loc_0225C374            ; 0225C2A0 330000ea
.loc_0225C2A4:
	mov      r6, #0x30                ; 0225C2A4 3060a0e3
	mov      r1, #1                   ; 0225C2A8 0110a0e3
.loc_0225C2AC:
	tst      r0, r1, lsl r4           ; 0225C2AC 110410e1
	bne      .loc_0225C2C0            ; 0225C2B0 0200001a
	add      r4, r4, #1               ; 0225C2B4 014084e2
	cmp      r4, #5                   ; 0225C2B8 050054e3
	blt      .loc_0225C2AC            ; 0225C2BC faffffba
.loc_0225C2C0:
	mov      r0, #0                   ; 0225C2C0 0000a0e3
	bl       Sub_022444F8             ; 0225C2C4 8ba0ffeb
	mla      r1, r4, r6, r0           ; 0225C2C8 940621e0
	mov      r0, #1                   ; 0225C2CC 0100a0e3
	sub      r4, r1, #0x60            ; 0225C2D0 604041e2
	b        .loc_0225C384            ; 0225C2D4 2a0000ea
.loc_0225C2D8:
	mov      r6, #0x30                ; 0225C2D8 3060a0e3
	mov      r1, #1                   ; 0225C2DC 0110a0e3
.loc_0225C2E0:
	tst      r0, r1, lsl r4           ; 0225C2E0 110410e1
	bne      .loc_0225C2F4            ; 0225C2E4 0200001a
	add      r4, r4, #1               ; 0225C2E8 014084e2
	cmp      r4, #4                   ; 0225C2EC 040054e3
	blt      .loc_0225C2E0            ; 0225C2F0 faffffba
.loc_0225C2F4:
	b        .loc_0225C2C0            ; 0225C2F4 f1ffffea
.loc_0225C2F8:
	mov      r6, #0x30                ; 0225C2F8 3060a0e3
	mov      r1, #1                   ; 0225C2FC 0110a0e3
.loc_0225C300:
	tst      r0, r1, lsl r4           ; 0225C300 110410e1
	bne      .loc_0225C314            ; 0225C304 0200001a
	add      r4, r4, #1               ; 0225C308 014084e2
	cmp      r4, #4                   ; 0225C30C 040054e3
	blt      .loc_0225C300            ; 0225C310 faffffba
.loc_0225C314:
	mov      r0, #0                   ; 0225C314 0000a0e3
	bl       Sub_022444F8             ; 0225C318 76a0ffeb
	mla      r1, r4, r6, r0           ; 0225C31C 940621e0
	mov      r0, #1                   ; 0225C320 0100a0e3
	sub      r4, r1, #0x30            ; 0225C324 304041e2
	b        .loc_0225C384            ; 0225C328 150000ea
.loc_0225C32C:
	mov      r6, #0x30                ; 0225C32C 3060a0e3
	mov      r1, #1                   ; 0225C330 0110a0e3
.loc_0225C334:
	tst      r0, r1, lsl r4           ; 0225C334 110410e1
	bne      .loc_0225C348            ; 0225C338 0200001a
	add      r4, r4, #1               ; 0225C33C 014084e2
	cmp      r4, #4                   ; 0225C340 040054e3
	blt      .loc_0225C334            ; 0225C344 faffffba
.loc_0225C348:
	b        .loc_0225C314            ; 0225C348 f1ffffea
.loc_0225C34C:
	b        .loc_0225C374            ; 0225C34C 080000ea
.loc_0225C350:
	mov      r6, #0x30                ; 0225C350 3060a0e3
	mov      r1, #1                   ; 0225C354 0110a0e3
.loc_0225C358:
	tst      r0, r1, lsl r4           ; 0225C358 110410e1
	bne      .loc_0225C36C            ; 0225C35C 0200001a
	add      r4, r4, #1               ; 0225C360 014084e2
	cmp      r4, #4                   ; 0225C364 040054e3
	blt      .loc_0225C358            ; 0225C368 faffffba
.loc_0225C36C:
	b        .loc_0225C314            ; 0225C36C e8ffffea
.loc_0225C370:
	b        .loc_0225C374            ; 0225C370 ffffffea
.loc_0225C374:
	mov      r0, r4                   ; 0225C374 0400a0e1
	bl       Sub_022444F8             ; 0225C378 5ea0ffeb
	add      r4, r0, #0               ; 0225C37C 004080e2
	mov      r0, #1                   ; 0225C380 0100a0e3
.loc_0225C384:
	bl       Sub_022444F8             ; 0225C384 5ba0ffeb
	mov      r2, r0                   ; 0225C388 0020a0e1
.loc_0225C38C:
	ldrsh    r3, [r5, #4]             ; 0225C38C f430d5e1
	ldrsh    r0, [r5]                 ; 0225C390 f000d5e1
	mov      r1, r4                   ; 0225C394 0410a0e1
	add      r0, r3, r0, lsl #1       ; 0225C398 800083e0
	lsl      r0, r0, #0x10            ; 0225C39C 0008a0e1
	asr      r0, r0, #0x10            ; 0225C3A0 4008a0e1
	bl       MenuSub_0208EBE4         ; 0225C3A4 0ecaf8eb
	bl       BattleSub_022447CC       ; 0225C3A8 07a1ffeb
	ldr      r0, [pc, #0x68]          ; 0225C3AC 68009fe5
	ldrb     r1, [r0]                 ; 0225C3B0 0010d0e5
	add      r1, r1, #1               ; 0225C3B4 011081e2
	strb     r1, [r0]                 ; 0225C3B8 0010c0e5
	b        .loc_0225C414            ; 0225C3BC 140000ea
.loc_0225C3C0:
	cmp      r0, #1                   ; 0225C3C0 010050e3
	bne      .loc_0225C414            ; 0225C3C4 1200001a
	bl       Thunk_0208ECFC           ; 0225C3C8 4bcaf8eb
	lsl      r0, r0, #0x10            ; 0225C3CC 0008a0e1
	lsr      r0, r0, #0x10            ; 0225C3D0 2008a0e1
	bl       BattleSub_02244820       ; 0225C3D4 11a1ffeb
	bl       MenuSub_0208ED1C         ; 0225C3D8 4fcaf8eb
	cmp      r0, #0                   ; 0225C3DC 000050e3
	; ptr 0x0225F63C
	ldrge    r1, [pc, #0x38]          ; 0225C3E0 38109fa5
	lslge    r0, r0, #1               ; 0225C3E4 8000a0a1
	ldrshge  r0, [r1, r0]             ; 0225C3E8 f00091a1
	cmpge    r0, #0                   ; 0225C3EC 000050a3
	blt      .loc_0225C3F8            ; 0225C3F0 000000ba
	bl       SoundEffectPlay          ; 0225C3F4 76bff8eb
.loc_0225C3F8:
	bl       MenuSub_0208EC44         ; 0225C3F8 11caf8eb
	cmp      r0, #0                   ; 0225C3FC 000050e3
	bne      .loc_0225C414            ; 0225C400 0300001a
	bl       Sub_0208C2C8             ; 0225C404 afbff8eb
	bl       BattleSub_022447F8       ; 0225C408 faa0ffeb
	mov      r0, #1                   ; 0225C40C 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0225C410 7080bde8
.loc_0225C414:
	mov      r0, #0                   ; 0225C414 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0225C418 7080bde8
	.word    0x0226086C          ; 0225C41C
	.word    0x0225F63C          ; 0225C420


BattleStep01Banner::
; General logic (not yet identified)
; arm at 0x0225C424, 0x44 bytes
; calls: BattleBannerShow
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225C424 08402de9
	sub      sp, sp, #8               ; 0225C428 08d04de2
	mov      ip, r0                   ; 0225C42C 00c0a0e1
	ldrsh    r2, [ip, #4]             ; 0225C430 f420dce1
	mov      r0, #0x50                ; 0225C434 5000a0e3
	mov      r1, #0x10                ; 0225C438 1010a0e3
	str      r2, [sp]                 ; 0225C43C 00208de5
	ldrsh    r2, [ip, #6]             ; 0225C440 f620dce1
	and      r2, r2, #0xff            ; 0225C444 ff2002e2
	str      r2, [sp, #4]             ; 0225C448 04208de5
	ldrsh    r3, [ip, #2]             ; 0225C44C f230dce1
	ldrsh    r2, [ip]                 ; 0225C450 f020dce1
	and      r3, r3, #0xff            ; 0225C454 ff3003e2
	bl       BattleBannerShow         ; 0225C458 35aaffeb
	mov      r0, #1                   ; 0225C45C 0100a0e3
	add      sp, sp, #8               ; 0225C460 08d08de2
	pop      {r3, pc}                 ; 0225C464 0880bde8


BattleStep02BannerWait::
; General logic (not yet identified)
; arm at 0x0225C468, 0x18 bytes
; calls: BattleBannerBusy
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225C468 08402de9
	bl       BattleBannerBusy         ; 0225C46C 6baaffeb
	cmp      r0, #0                   ; 0225C470 000050e3
	moveq    r0, #1                   ; 0225C474 0100a003
	movne    r0, #0                   ; 0225C478 0000a013
	pop      {r3, pc}                 ; 0225C47C 0880bde8


Sub_0225C480::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225C480, 0xBC bytes
; calls: Sub_02244638, Sub_0224476C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225C480 38402de9
	ldr      r1, [pc, #0xa8]          ; 0225C484 a8109fe5
	ldrb     r1, [r1]                 ; 0225C488 0010d1e5
	cmp      r1, #0                   ; 0225C48C 000051e3
	bne      .loc_0225C514            ; 0225C490 1f00001a
	mov      r1, #0                   ; 0225C494 0010a0e3
	ldr      lr, [pc, #0x98]          ; 0225C498 98e09fe5
	mov      r5, r1                   ; 0225C49C 0150a0e1
	mov      ip, #1                   ; 0225C4A0 01c0a0e3
	mov      r3, #0x114               ; 0225C4A4 453fa0e3
.loc_0225C4A8:
	mla      r4, r5, r3, lr           ; 0225C4A8 95e324e0
	ldr      r2, [r4, #0x6ac]         ; 0225C4AC ac2694e5
	cmp      r2, #0                   ; 0225C4B0 000052e3
	addne    r2, r4, #0x600           ; 0225C4B4 062c8412
	ldrsbne  r2, [r2, #0xe6]          ; 0225C4B8 d62ed211
	lslne    r2, ip, r2               ; 0225C4BC 1c22a011
	andne    r2, r2, #0xff            ; 0225C4C0 ff200212
	orrne    r1, r1, r2               ; 0225C4C4 02108111
	add      r2, r5, #1               ; 0225C4C8 012085e2
	lsl      r2, r2, #0x10            ; 0225C4CC 0228a0e1
	lsr      r5, r2, #0x10            ; 0225C4D0 2258a0e1
	cmp      r5, #5                   ; 0225C4D4 050055e3
	blo      .loc_0225C4A8            ; 0225C4D8 f2ffff3a
	ldrsh    r3, [r0, #2]             ; 0225C4DC f230d0e1
	ldrsh    r2, [r0, #4]             ; 0225C4E0 f420d0e1
	and      r0, r3, #0xff            ; 0225C4E4 ff0003e2
	cmp      r2, #0                   ; 0225C4E8 000052e3
	bne      .loc_0225C4F8            ; 0225C4EC 0100001a
	mov      r2, #0                   ; 0225C4F0 0020a0e3
	b        .loc_0225C4FC            ; 0225C4F4 000000ea
.loc_0225C4F8:
	mov      r2, #1                   ; 0225C4F8 0120a0e3
.loc_0225C4FC:
	bl       Sub_02244638             ; 0225C4FC 4da0ffeb
	ldr      r0, [pc, #0x2c]          ; 0225C500 2c009fe5
	ldrb     r1, [r0]                 ; 0225C504 0010d0e5
	add      r1, r1, #1               ; 0225C508 011081e2
	strb     r1, [r0]                 ; 0225C50C 0010c0e5
	b        .loc_0225C52C            ; 0225C510 050000ea
.loc_0225C514:
	cmp      r1, #1                   ; 0225C514 010051e3
	bne      .loc_0225C52C            ; 0225C518 0300001a
	bl       Sub_0224476C             ; 0225C51C 92a0ffeb
	cmp      r0, #0                   ; 0225C520 000050e3
	movne    r0, #1                   ; 0225C524 0100a013
	popne    {r3, r4, r5, pc}         ; 0225C528 3880bd18
.loc_0225C52C:
	mov      r0, #0                   ; 0225C52C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0225C530 3880bde8
	.word    0x0226086C          ; 0225C534
	.word    0x0225FB7C          ; 0225C538


Sub_0225C53C::
; Contains a loop
; arm at 0x0225C53C, 0x90 bytes
; calls: Sub_022472C8, UnitPanelsBusy
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225C53C 10402de9
	ldrsh    r0, [r0]                 ; 0225C540 f000d0e1
	cmp      r0, #0                   ; 0225C544 000050e3
	beq      .loc_0225C590            ; 0225C548 1000000a
	ldr      r4, [pc, #0x74]          ; 0225C54C 74409fe5
	ldrb     r0, [r4]                 ; 0225C550 0000d4e5
	cmp      r0, #0                   ; 0225C554 000050e3
	bne      .loc_0225C574            ; 0225C558 0500001a
	mov      r0, #0x12c               ; 0225C55C 4b0fa0e3
.loc_0225C560:
	bl       Sub_022472C8             ; 0225C560 58abffeb
	ldrb     r0, [r4]                 ; 0225C564 0000d4e5
	add      r0, r0, #1               ; 0225C568 010080e2
	strb     r0, [r4]                 ; 0225C56C 0000c4e5
	b        .loc_0225C5C0            ; 0225C570 120000ea
.loc_0225C574:
	cmp      r0, #1                   ; 0225C574 010050e3
	bne      .loc_0225C5C0            ; 0225C578 1000001a
	bl       UnitPanelsBusy           ; 0225C57C 6aadffeb
	cmp      r0, #0                   ; 0225C580 000050e3
	bne      .loc_0225C5C0            ; 0225C584 0d00001a
	mov      r0, #1                   ; 0225C588 0100a0e3
	pop      {r4, pc}                 ; 0225C58C 1080bde8
.loc_0225C590:
	ldr      r4, [pc, #0x30]          ; 0225C590 30409fe5
	ldrb     r0, [r4]                 ; 0225C594 0000d4e5
	cmp      r0, #0                   ; 0225C598 000050e3
	bne      .loc_0225C5A8            ; 0225C59C 0100001a
	mov      r0, #0x190               ; 0225C5A0 190ea0e3
	b        .loc_0225C560            ; 0225C5A4 edffffea
.loc_0225C5A8:
	cmp      r0, #1                   ; 0225C5A8 010050e3
	bne      .loc_0225C5C0            ; 0225C5AC 0300001a
	bl       UnitPanelsBusy           ; 0225C5B0 5dadffeb
	cmp      r0, #0                   ; 0225C5B4 000050e3
	moveq    r0, #1                   ; 0225C5B8 0100a003
	popeq    {r4, pc}                 ; 0225C5BC 1080bd08
.loc_0225C5C0:
	mov      r0, #0                   ; 0225C5C0 0000a0e3
	pop      {r4, pc}                 ; 0225C5C4 1080bde8
	.word    0x0226086C          ; 0225C5C8


Sub_0225C5CC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225C5CC, 0x1D8 bytes
; calls: BattleFindUnitIndex, BattleCountLiving, Sub_0224513C, Sub_022452A4, Sub_02245350, Sub_02247A28, Memcpy_022427E8, Strlen_02247AEC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225C5CC f84f2de9
	ldr      r1, [pc, #0x1c0]         ; 0225C5D0 c0119fe5
	mov      sl, r0                   ; 0225C5D4 00a0a0e1
	ldrb     r0, [r1]                 ; 0225C5D8 0000d1e5
	mov      r5, #0                   ; 0225C5DC 0050a0e3
	cmp      r0, #0                   ; 0225C5E0 000050e3
	bne      .loc_0225C71C            ; 0225C5E4 4c00001a
	ldr      r0, [pc, #0x1ac]         ; 0225C5E8 ac019fe5
	mov      r6, r5                   ; 0225C5EC 0560a0e1
	mov      r8, r6                   ; 0225C5F0 0680a0e1
	sub      fp, r0, #0x1e            ; 0225C5F4 1eb040e2
	mov      r4, #1                   ; 0225C5F8 0140a0e3
.loc_0225C5FC:
	and      r0, r8, #0xff            ; 0225C5FC ff0008e2
	mov      r1, #1                   ; 0225C600 0110a0e3
	bl       BattleFindUnitIndex      ; 0225C604 14d0ffeb
	cmp      r0, #0                   ; 0225C608 000050e3
	blt      .loc_0225C638            ; 0225C60C 090000ba
	and      r0, r8, #0xff            ; 0225C610 ff0008e2
	mov      r1, #1                   ; 0225C614 0110a0e3
	bl       BattleFindUnitIndex      ; 0225C618 0fd0ffeb
	ldr      r1, [pc, #0x17c]         ; 0225C61C 7c119fe5
	mov      r2, #0x114               ; 0225C620 452fa0e3
	smlabb   r0, r0, r2, r1           ; 0225C624 801200e1
	ldr      r0, [r0, #0x34]          ; 0225C628 340090e5
	cmp      r0, #0                   ; 0225C62C 000050e3
	lsleq    r0, r8, #1               ; 0225C630 8800a001
	strheq   r5, [sl, r0]             ; 0225C634 b0508a01
.loc_0225C638:
	lsl      r0, r8, #1               ; 0225C638 8800a0e1
	ldrsh    r1, [sl, r0]             ; 0225C63C f0109ae1
	ldr      r0, [pc, #0x154]         ; 0225C640 54019fe5
	cmp      r1, r0                   ; 0225C644 000051e1
	bne      .loc_0225C65C            ; 0225C648 0300001a
	bl       BattleCountLiving        ; 0225C64C 50cfffeb
	cmp      r0, #1                   ; 0225C650 010050e3
	lsleq    r0, r8, #1               ; 0225C654 8800a001
	strheq   r5, [sl, r0]             ; 0225C658 b0508a01
.loc_0225C65C:
	lsl      r1, r8, #1               ; 0225C65C 8810a0e1
	ldrsh    r0, [sl, r1]             ; 0225C660 f1009ae1
	cmp      r0, fp                   ; 0225C664 0b0050e1
	strheq   r5, [sl, r1]             ; 0225C668 b1508a01
	lsl      r0, r8, #1               ; 0225C66C 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225C670 f0009ae1
	cmp      r0, #0                   ; 0225C674 000050e3
	ble      .loc_0225C6E4            ; 0225C678 190000da
	and      r0, r8, #0xff            ; 0225C67C ff0008e2
	mov      r1, r4                   ; 0225C680 0410a0e1
	bl       BattleFindUnitIndex      ; 0225C684 f4cfffeb
	ldr      r1, [pc, #0x110]         ; 0225C688 10119fe5
	mov      r2, #0x114               ; 0225C68C 452fa0e3
	smlabb   r0, r0, r2, r1           ; 0225C690 801200e1
	ldrsb    r7, [r0, #0x6e]          ; 0225C694 de76d0e1
	mov      r1, #2                   ; 0225C698 0210a0e3
	lsl      sb, r4, r7               ; 0225C69C 1497a0e1
	and      r0, sb, #0xff            ; 0225C6A0 ff0009e2
	bl       Sub_0224513C             ; 0225C6A4 a4a2ffeb
	and      r0, sb, #0xff            ; 0225C6A8 ff0009e2
	mov      r1, #4                   ; 0225C6AC 0410a0e3
	bl       Sub_022452A4             ; 0225C6B0 fba2ffeb
	and      r0, sb, #0xff            ; 0225C6B4 ff0009e2
	bl       Sub_02245350             ; 0225C6B8 24a3ffeb
	and      r0, r7, #0xff            ; 0225C6BC ff0007e2
	mov      r1, r4                   ; 0225C6C0 0410a0e1
	bl       Sub_02247A28             ; 0225C6C4 d7acffeb
	and      r0, r8, #0xff            ; 0225C6C8 ff0008e2
	mov      r1, r4                   ; 0225C6CC 0410a0e1
	bl       BattleFindUnitIndex      ; 0225C6D0 e1cfffeb
	bl       Memcpy_022427E8          ; 0225C6D4 4398ffeb
	add      r0, r6, #1               ; 0225C6D8 010086e2
	lsl      r0, r0, #0x10            ; 0225C6DC 0008a0e1
	lsr      r6, r0, #0x10            ; 0225C6E0 2068a0e1
.loc_0225C6E4:
	add      r0, r8, #1               ; 0225C6E4 010088e2
	lsl      r0, r0, #0x10            ; 0225C6E8 0008a0e1
	lsr      r8, r0, #0x10            ; 0225C6EC 2088a0e1
	cmp      r8, #5                   ; 0225C6F0 050058e3
	blo      .loc_0225C5FC            ; 0225C6F4 c0ffff3a
	cmp      r6, #0                   ; 0225C6F8 000056e3
	beq      .loc_0225C708            ; 0225C6FC 0100000a
	mov      r0, #0x19                ; 0225C700 1900a0e3
	bl       SoundEffectPlay          ; 0225C704 b2bef8eb
.loc_0225C708:
	ldr      r0, [pc, #0x88]          ; 0225C708 88009fe5
	ldrb     r1, [r0]                 ; 0225C70C 0010d0e5
	add      r1, r1, #1               ; 0225C710 011081e2
	strb     r1, [r0]                 ; 0225C714 0010c0e5
	b        .loc_0225C790            ; 0225C718 1c0000ea
.loc_0225C71C:
	cmp      r0, #1                   ; 0225C71C 010050e3
	bne      .loc_0225C790            ; 0225C720 1a00001a
	bl       Strlen_02247AEC          ; 0225C724 f0acffeb
	cmp      r0, #0                   ; 0225C728 000050e3
	bne      .loc_0225C790            ; 0225C72C 1700001a
	ldr      r4, [pc, #0x68]          ; 0225C730 68409fe5
	mov      r7, r5                   ; 0225C734 0570a0e1
	mov      r6, #1                   ; 0225C738 0160a0e3
	mov      r8, #0x114               ; 0225C73C 458fa0e3
.loc_0225C740:
	lsl      r0, r7, #1               ; 0225C740 8700a0e1
	ldrsh    r0, [sl, r0]             ; 0225C744 f0009ae1
	cmp      r0, #0                   ; 0225C748 000050e3
	ble      .loc_0225C774            ; 0225C74C 080000da
	mov      r1, r6                   ; 0225C750 0610a0e1
	and      r0, r7, #0xff            ; 0225C754 ff0007e2
	bl       BattleFindUnitIndex      ; 0225C758 bfcfffeb
	smlabb   r0, r0, r8, r4           ; 0225C75C 804800e1
	ldrsb    r0, [r0, #0x6e]          ; 0225C760 de06d0e1
	mov      r1, r5                   ; 0225C764 0510a0e1
	lsl      r0, r6, r0               ; 0225C768 1600a0e1
	and      r0, r0, #0xff            ; 0225C76C ff0000e2
	bl       Sub_0224513C             ; 0225C770 71a2ffeb
.loc_0225C774:
	add      r0, r7, #1               ; 0225C774 010087e2
	lsl      r0, r0, #0x10            ; 0225C778 0008a0e1
	lsr      r7, r0, #0x10            ; 0225C77C 2078a0e1
	cmp      r7, #5                   ; 0225C780 050057e3
	blo      .loc_0225C740            ; 0225C784 edffff3a
	mov      r0, #1                   ; 0225C788 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225C78C f88fbde8
.loc_0225C790:
	mov      r0, #0                   ; 0225C790 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225C794 f88fbde8
	.word    0x0226086C          ; 0225C798
	.word    0x0000272E          ; 0225C79C
	.word    0x0225FB7C          ; 0225C7A0


BattleStep06Hits::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225C7A4, 0x1D0 bytes
; calls: BattleSignCreate, UnitShowNumber, BattleFindUnitIndex, UnitClampHpMp, BattleHpMpBarRetarget, BattleHpMpBarRetargetB, BattleDrawHpTextA, UnitNumbersBusy ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225C7A4 f84f2de9
	ldr      r1, [pc, #0x1b4]         ; 0225C7A8 b4119fe5
	mov      sl, r0                   ; 0225C7AC 00a0a0e1
	ldrb     r0, [r1]                 ; 0225C7B0 0000d1e5
	mov      r6, #0                   ; 0225C7B4 0060a0e3
	cmp      r0, #0                   ; 0225C7B8 000050e3
	bne      .loc_0225C938            ; 0225C7BC 5d00001a
	ldr      fp, [pc, #0x1a0]         ; 0225C7C0 a0b19fe5
	mov      sb, r6                   ; 0225C7C4 0690a0e1
	sub      r4, fp, #0x2b            ; 0225C7C8 2b404be2
	sub      r5, fp, #0x2a            ; 0225C7CC 2a504be2
.loc_0225C7D0:
	lsl      r0, sb, #1               ; 0225C7D0 8900a0e1
	ldrsh    r1, [sl, r0]             ; 0225C7D4 f0109ae1
	cmp      r1, r5                   ; 0225C7D8 050051e1
	blt      .loc_0225C7F4            ; 0225C7DC 040000ba
	and      r0, sb, #0xff            ; 0225C7E0 ff0009e2
	mov      r2, r6                   ; 0225C7E4 0620a0e1
	mov      r3, r6                   ; 0225C7E8 0630a0e1
	bl       BattleSignCreate         ; 0225C7EC d89dffeb
	b        .loc_0225C908            ; 0225C7F0 440000ea
.loc_0225C7F4:
	cmp      r1, #0                   ; 0225C7F4 000051e3
	beq      .loc_0225C908            ; 0225C7F8 4200000a
	and      r0, sb, #0xff            ; 0225C7FC ff0009e2
	mov      r2, r6                   ; 0225C800 0620a0e1
	bl       UnitShowNumber           ; 0225C804 91aaffeb
	and      r0, sb, #0xff            ; 0225C808 ff0009e2
	mov      r1, #1                   ; 0225C80C 0110a0e3
	bl       BattleFindUnitIndex      ; 0225C810 91cfffeb
	cmp      r0, #0                   ; 0225C814 000050e3
	blt      .loc_0225C908            ; 0225C818 3a0000ba
	ldr      r1, [pc, #0x148]         ; 0225C81C 48119fe5
	mov      r2, #0x114               ; 0225C820 452fa0e3
	smlabb   r8, r0, r2, r1           ; 0225C824 801208e1
	lsl      r1, sb, #1               ; 0225C828 8910a0e1
	ldrsh    r1, [sl, r1]             ; 0225C82C f1109ae1
	ldr      r2, [r8, #0x34]          ; 0225C830 342098e5
	sub      r1, r2, r1               ; 0225C834 011042e0
	str      r1, [r8, #0x34]          ; 0225C838 341088e5
	bl       UnitClampHpMp            ; 0225C83C aad1ffeb
	lsl      r0, sb, #1               ; 0225C840 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225C844 f0009ae1
	cmp      r0, #0                   ; 0225C848 000050e3
	ldrshge  r0, [sl, #0xa]           ; 0225C84C fa00daa1
	cmpge    r0, #0                   ; 0225C850 000050a3
	bne      .loc_0225C8CC            ; 0225C854 1c00001a
	ldr      r0, [pc, #0x110]         ; 0225C858 10019fe5
	ldrsh    r0, [r0, #2]             ; 0225C85C f200d0e1
	bl       SkillGetRecord           ; 0225C860 f03ff9eb
	movs     r7, r0                   ; 0225C864 0070b0e1
	beq      .loc_0225C8CC            ; 0225C868 1700000a
	ldr      r1, [r7]                 ; 0225C86C 001097e5
	ldrsb    r0, [r8, #0xae]          ; 0225C870 de0ad8e1
	ldrsb    r1, [r1, #4]             ; 0225C874 d410d1e1
	cmp      r1, r0                   ; 0225C878 000051e1
	ldrsbne  r0, [r8, #0xaf]          ; 0225C87C df0ad811
	cmpne    r1, r0                   ; 0225C880 00005111
	bne      .loc_0225C89C            ; 0225C884 0400001a
	and      r0, sb, #0xff            ; 0225C888 ff0009e2
	mov      r1, fp                   ; 0225C88C 0b10a0e1
	mov      r2, r6                   ; 0225C890 0620a0e1
	mov      r3, r6                   ; 0225C894 0630a0e1
	bl       BattleSignCreate         ; 0225C898 ad9dffeb
.loc_0225C89C:
	ldr      r1, [r7]                 ; 0225C89C 001097e5
	ldrsb    r0, [r8, #0xb0]          ; 0225C8A0 d00bd8e1
	ldrsb    r1, [r1, #4]             ; 0225C8A4 d410d1e1
	cmp      r1, r0                   ; 0225C8A8 000051e1
	ldrsbne  r0, [r8, #0xb1]          ; 0225C8AC d10bd811
	cmpne    r1, r0                   ; 0225C8B0 00005111
	bne      .loc_0225C8CC            ; 0225C8B4 0400001a
	and      r0, sb, #0xff            ; 0225C8B8 ff0009e2
	add      r1, fp, #1               ; 0225C8BC 01108be2
	mov      r2, r6                   ; 0225C8C0 0620a0e1
	mov      r3, r6                   ; 0225C8C4 0630a0e1
	bl       BattleSignCreate         ; 0225C8C8 a19dffeb
.loc_0225C8CC:
	ldr      r0, [r8, #0x34]          ; 0225C8CC 340098e5
	cmp      r0, #0                   ; 0225C8D0 000050e3
	beq      .loc_0225C8E4            ; 0225C8D4 0200000a
	ldrb     r0, [r8, #0x74]          ; 0225C8D8 7400d8e5
	cmp      r0, #3                   ; 0225C8DC 030050e3
	strbeq   r6, [r8, #0x74]          ; 0225C8E0 7460c805
.loc_0225C8E4:
	lsl      r0, sb, #1               ; 0225C8E4 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225C8E8 f0009ae1
	cmp      r0, #0                   ; 0225C8EC 000050e3
	ble      .loc_0225C904            ; 0225C8F0 030000da
	cmp      r0, r4                   ; 0225C8F4 040050e1
	ldrble   r0, [r8, #0x74]          ; 0225C8F8 7400d8d5
	cmple    r0, #5                   ; 0225C8FC 050050d3
	strbeq   r6, [r8, #0x74]          ; 0225C900 7460c805
.loc_0225C904:
	bl       BattleHpMpBarRetarget    ; 0225C904 4a97ffeb
.loc_0225C908:
	add      r0, sb, #1               ; 0225C908 010089e2
	lsl      r0, r0, #0x10            ; 0225C90C 0008a0e1
	asr      sb, r0, #0x10            ; 0225C910 4098a0e1
	cmp      sb, #5                   ; 0225C914 050059e3
	blt      .loc_0225C7D0            ; 0225C918 acffffba
	bl       BattleHpMpBarRetargetB   ; 0225C91C 9eacffeb
	bl       BattleDrawHpTextA        ; 0225C920 c97cffeb
	ldr      r0, [pc, #0x38]          ; 0225C924 38009fe5
	ldrb     r1, [r0]                 ; 0225C928 0010d0e5
	add      r1, r1, #1               ; 0225C92C 011081e2
	strb     r1, [r0]                 ; 0225C930 0010c0e5
	b        .loc_0225C95C            ; 0225C934 080000ea
.loc_0225C938:
	cmp      r0, #1                   ; 0225C938 010050e3
	bne      .loc_0225C95C            ; 0225C93C 0600001a
	bl       UnitNumbersBusy          ; 0225C940 51aaffeb
	cmp      r0, #0                   ; 0225C944 000050e3
	bne      .loc_0225C95C            ; 0225C948 0300001a
	bl       BattleSignsBusy          ; 0225C94C 119effeb
	cmp      r0, #0                   ; 0225C950 000050e3
	moveq    r0, #1                   ; 0225C954 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225C958 f88fbd08
.loc_0225C95C:
	mov      r0, #0                   ; 0225C95C 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225C960 f88fbde8
	.word    0x0226086C          ; 0225C964
	.word    0x0000273A          ; 0225C968
	.word    0x0225FB7C          ; 0225C96C
	.word    0x0225FB32          ; 0225C970


Sub_0225C974::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225C974, 0xD4 bytes
; calls: UnitShowNumber, BattleFindUnitIndex, UnitClampHpMp, BattleHpMpBarRetarget, BattleHpMpBarRetargetB, BattleDrawHpTextA, UnitNumbersBusy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225C974 f8432de9
	ldr      r1, [pc, #0xc0]          ; 0225C978 c0109fe5
	mov      r8, r0                   ; 0225C97C 0080a0e1
	ldrb     r0, [r1]                 ; 0225C980 0000d1e5
	cmp      r0, #0                   ; 0225C984 000050e3
	bne      .loc_0225CA20            ; 0225C988 2400001a
	mov      r7, #0                   ; 0225C98C 0070a0e3
	ldr      r4, [pc, #0xac]          ; 0225C990 ac409fe5
	mov      r6, r7                   ; 0225C994 0760a0e1
	mov      r5, #1                   ; 0225C998 0150a0e3
	mov      sb, #0x114               ; 0225C99C 459fa0e3
.loc_0225C9A0:
	lsl      r0, r7, #1               ; 0225C9A0 8700a0e1
	ldrsh    r1, [r8, r0]             ; 0225C9A4 f01098e1
	cmp      r1, #0                   ; 0225C9A8 000051e3
	beq      .loc_0225C9F0            ; 0225C9AC 0f00000a
	mov      r2, r6                   ; 0225C9B0 0620a0e1
	and      r0, r7, #0xff            ; 0225C9B4 ff0007e2
	bl       UnitShowNumber           ; 0225C9B8 24aaffeb
	mov      r1, r5                   ; 0225C9BC 0510a0e1
	and      r0, r7, #0xff            ; 0225C9C0 ff0007e2
	bl       BattleFindUnitIndex      ; 0225C9C4 24cfffeb
	cmp      r0, #0                   ; 0225C9C8 000050e3
	blt      .loc_0225C9F0            ; 0225C9CC 070000ba
	smlabb   r3, r0, sb, r4           ; 0225C9D0 804903e1
	lsl      r1, r7, #1               ; 0225C9D4 8710a0e1
	ldrsh    r2, [r3, #0x3c]          ; 0225C9D8 fc23d3e1
	ldrsh    r1, [r8, r1]             ; 0225C9DC f11098e1
	sub      r1, r2, r1               ; 0225C9E0 011042e0
	strh     r1, [r3, #0x3c]          ; 0225C9E4 bc13c3e1
	bl       UnitClampHpMp            ; 0225C9E8 3fd1ffeb
	bl       BattleHpMpBarRetarget    ; 0225C9EC 1097ffeb
.loc_0225C9F0:
	add      r0, r7, #1               ; 0225C9F0 010087e2
	lsl      r0, r0, #0x10            ; 0225C9F4 0008a0e1
	asr      r7, r0, #0x10            ; 0225C9F8 4078a0e1
	cmp      r7, #5                   ; 0225C9FC 050057e3
	blt      .loc_0225C9A0            ; 0225CA00 e6ffffba
	bl       BattleHpMpBarRetargetB   ; 0225CA04 64acffeb
	bl       BattleDrawHpTextA        ; 0225CA08 8f7cffeb
	ldr      r0, [pc, #0x2c]          ; 0225CA0C 2c009fe5
	ldrb     r1, [r0]                 ; 0225CA10 0010d0e5
	add      r1, r1, #1               ; 0225CA14 011081e2
	strb     r1, [r0]                 ; 0225CA18 0010c0e5
	b        .loc_0225CA38            ; 0225CA1C 050000ea
.loc_0225CA20:
	cmp      r0, #1                   ; 0225CA20 010050e3
	bne      .loc_0225CA38            ; 0225CA24 0300001a
	bl       UnitNumbersBusy          ; 0225CA28 17aaffeb
	cmp      r0, #0                   ; 0225CA2C 000050e3
	moveq    r0, #1                   ; 0225CA30 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225CA34 f883bd08
.loc_0225CA38:
	mov      r0, #0                   ; 0225CA38 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225CA3C f883bde8
	.word    0x0226086C          ; 0225CA40
	.word    0x0225FB7C          ; 0225CA44


BattleStep08StatChange::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225CA48, 0x334 bytes
; calls: BattleSignCreate, BattleFindUnitIndex, UnitClampHpMp, BattleSignsBusy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225CA48 f84f2de9
	sub      sp, sp, #0x18            ; 0225CA4C 18d04de2
	ldr      r1, [pc, #0x30c]         ; 0225CA50 0c139fe5
	mov      sl, r0                   ; 0225CA54 00a0a0e1
	ldrsh    r0, [r1, #2]             ; 0225CA58 f200d1e1
	mov      r4, #1                   ; 0225CA5C 0140a0e3
	mov      r5, #0                   ; 0225CA60 0050a0e3
	bl       SkillGetRecord           ; 0225CA64 6f3ff9eb
	ldr      r1, [pc, #0x2f8]         ; 0225CA68 f8129fe5
	mov      r7, r0                   ; 0225CA6C 0070a0e1
	ldrb     r0, [r1]                 ; 0225CA70 0000d1e5
	cmp      r0, #0                   ; 0225CA74 000050e3
	bne      .loc_0225CD3C            ; 0225CA78 af00001a
	ldr      r0, [pc, #0x2e8]         ; 0225CA7C e8029fe5
	ldr      fp, [pc, #0x2e8]         ; 0225CA80 e8b29fe5
	sub      r0, r0, #1               ; 0225CA84 010040e2
	str      r0, [sp, #0x10]          ; 0225CA88 10008de5
	ldr      r0, [pc, #0x2d8]         ; 0225CA8C d8029fe5
	mov      r8, r5                   ; 0225CA90 0580a0e1
	sub      r0, r0, #4               ; 0225CA94 040040e2
	str      r0, [sp, #0xc]           ; 0225CA98 0c008de5
	ldr      r0, [pc, #0x2c8]         ; 0225CA9C c8029fe5
	sub      r0, r0, #5               ; 0225CAA0 050040e2
	str      r0, [sp, #8]             ; 0225CAA4 08008de5
	ldr      r0, [pc, #0x2bc]         ; 0225CAA8 bc029fe5
	sub      r0, r0, #6               ; 0225CAAC 060040e2
	str      r0, [sp, #4]             ; 0225CAB0 04008de5
	ldr      r0, [pc, #0x2b0]         ; 0225CAB4 b0029fe5
	sub      r0, r0, #7               ; 0225CAB8 070040e2
	str      r0, [sp]                 ; 0225CABC 00008de5
	ldr      r0, [pc, #0x2a4]         ; 0225CAC0 a4029fe5
	sub      r0, r0, #0xc             ; 0225CAC4 0c0040e2
	str      r0, [sp, #0x14]          ; 0225CAC8 14008de5
.loc_0225CACC:
	lsl      r0, r8, #1               ; 0225CACC 8800a0e1
	ldrsh    r1, [sl, r0]             ; 0225CAD0 f0109ae1
	ldr      r0, [sp, #0x14]          ; 0225CAD4 14009de5
	cmp      r1, r0                   ; 0225CAD8 000051e1
	blt      .loc_0225CAF4            ; 0225CADC 040000ba
	and      r0, r8, #0xff            ; 0225CAE0 ff0008e2
	mov      r2, r5                   ; 0225CAE4 0520a0e1
	mov      r3, r5                   ; 0225CAE8 0530a0e1
	bl       BattleSignCreate         ; 0225CAEC 189dffeb
	b        .loc_0225CD14            ; 0225CAF0 870000ea
.loc_0225CAF4:
	cmp      r1, #0                   ; 0225CAF4 000051e3
	beq      .loc_0225CD14            ; 0225CAF8 8500000a
	and      r0, r8, #0xff            ; 0225CAFC ff0008e2
	mov      r1, r4                   ; 0225CB00 0410a0e1
	bl       BattleFindUnitIndex      ; 0225CB04 d4ceffeb
	movs     r6, r0                   ; 0225CB08 0060b0e1
	bmi      .loc_0225CD14            ; 0225CB0C 8000004a
	ldr      r0, [pc, #0x25c]         ; 0225CB10 5c029fe5
	mov      r1, #0x114               ; 0225CB14 451fa0e3
	mla      sb, r6, r1, r0           ; 0225CB18 960129e0
	ldr      r0, [sb, #0x34]          ; 0225CB1C 340099e5
	cmp      r0, #0                   ; 0225CB20 000050e3
	lsleq    r0, r8, #1               ; 0225CB24 8800a001
	strheq   r5, [sl, r0]             ; 0225CB28 b0508a01
	ldrsh    r0, [sl, #0xa]           ; 0225CB2C fa00dae1
	cmp      r0, #0                   ; 0225CB30 000050e3
	beq      .loc_0225CB4C            ; 0225CB34 0400000a
	cmp      r0, #1                   ; 0225CB38 010050e3
	beq      .loc_0225CBD8            ; 0225CB3C 2500000a
	cmp      r0, #2                   ; 0225CB40 020050e3
	beq      .loc_0225CC64            ; 0225CB44 4600000a
	b        .loc_0225CD0C            ; 0225CB48 6f0000ea
.loc_0225CB4C:
	lsl      r0, r8, #1               ; 0225CB4C 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225CB50 f0009ae1
	bl       FloatFromS32             ; 0225CB54 551cf7eb
	mov      r1, fp                   ; 0225CB58 0b10a0e1
	bl       FloatDiv                 ; 0225CB5C 8220f7eb
	mov      r1, r0                   ; 0225CB60 0010a0e1
	ldr      r0, [sb, #0x84]          ; 0225CB64 840099e5
	bl       FloatMul                 ; 0225CB68 da1ef7eb
	mov      r1, r0                   ; 0225CB6C 0010a0e1
	ldr      r0, [sb, #0x84]          ; 0225CB70 840099e5
	bl       FloatAdd                 ; 0225CB74 4f1ff7eb
	str      r0, [sb, #0x84]          ; 0225CB78 840089e5
	cmp      r7, #0                   ; 0225CB7C 000057e3
	beq      .loc_0225CB9C            ; 0225CB80 0500000a
	ldrsh    r0, [sb, #0xa4]          ; 0225CB84 f40ad9e1
	cmp      r0, #0                   ; 0225CB88 000050e3
	ldreq    r0, [r7]                 ; 0225CB8C 00009705
	ldrbeq   r0, [r0, #0x10]          ; 0225CB90 1000d005
	addeq    r0, r0, #1               ; 0225CB94 01008002
	strheq   r0, [sb, #0xa4]          ; 0225CB98 b40ac901
.loc_0225CB9C:
	lsl      r0, r8, #1               ; 0225CB9C 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225CBA0 f0009ae1
	cmp      r0, #0                   ; 0225CBA4 000050e3
	ble      .loc_0225CBC0            ; 0225CBA8 040000da
	mov      r0, #0x11                ; 0225CBAC 1100a0e3
	bl       SoundEffectPlay          ; 0225CBB0 87bdf8eb
	and      r0, r8, #0xff            ; 0225CBB4 ff0008e2
	ldr      r1, [sp]                 ; 0225CBB8 00109de5
	b        .loc_0225CD00            ; 0225CBBC 4f0000ea
.loc_0225CBC0:
	bge      .loc_0225CD0C            ; 0225CBC0 510000aa
	mov      r0, #0x12                ; 0225CBC4 1200a0e3
	bl       SoundEffectPlay          ; 0225CBC8 81bdf8eb
	and      r0, r8, #0xff            ; 0225CBCC ff0008e2
	ldr      r1, [sp, #4]             ; 0225CBD0 04109de5
	b        .loc_0225CD00            ; 0225CBD4 490000ea
.loc_0225CBD8:
	lsl      r0, r8, #1               ; 0225CBD8 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225CBDC f0009ae1
	bl       FloatFromS32             ; 0225CBE0 321cf7eb
	mov      r1, fp                   ; 0225CBE4 0b10a0e1
	bl       FloatDiv                 ; 0225CBE8 5f20f7eb
	mov      r1, r0                   ; 0225CBEC 0010a0e1
	ldr      r0, [sb, #0x88]          ; 0225CBF0 880099e5
	bl       FloatMul                 ; 0225CBF4 b71ef7eb
	mov      r1, r0                   ; 0225CBF8 0010a0e1
	ldr      r0, [sb, #0x88]          ; 0225CBFC 880099e5
	bl       FloatAdd                 ; 0225CC00 2c1ff7eb
	str      r0, [sb, #0x88]          ; 0225CC04 880089e5
	cmp      r7, #0                   ; 0225CC08 000057e3
	beq      .loc_0225CC28            ; 0225CC0C 0500000a
	ldrsh    r0, [sb, #0xa6]          ; 0225CC10 f60ad9e1
	cmp      r0, #0                   ; 0225CC14 000050e3
	ldreq    r0, [r7]                 ; 0225CC18 00009705
	ldrbeq   r0, [r0, #0x10]          ; 0225CC1C 1000d005
	addeq    r0, r0, #1               ; 0225CC20 01008002
	strheq   r0, [sb, #0xa6]          ; 0225CC24 b60ac901
.loc_0225CC28:
	lsl      r0, r8, #1               ; 0225CC28 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225CC2C f0009ae1
	cmp      r0, #0                   ; 0225CC30 000050e3
	ble      .loc_0225CC4C            ; 0225CC34 040000da
	mov      r0, #0x11                ; 0225CC38 1100a0e3
	bl       SoundEffectPlay          ; 0225CC3C 64bdf8eb
	and      r0, r8, #0xff            ; 0225CC40 ff0008e2
	ldr      r1, [sp, #8]             ; 0225CC44 08109de5
	b        .loc_0225CD00            ; 0225CC48 2c0000ea
.loc_0225CC4C:
	bge      .loc_0225CD0C            ; 0225CC4C 2e0000aa
	mov      r0, #0x12                ; 0225CC50 1200a0e3
	bl       SoundEffectPlay          ; 0225CC54 5ebdf8eb
	and      r0, r8, #0xff            ; 0225CC58 ff0008e2
	ldr      r1, [sp, #0xc]           ; 0225CC5C 0c109de5
	b        .loc_0225CD00            ; 0225CC60 260000ea
.loc_0225CC64:
	lsl      r0, r8, #1               ; 0225CC64 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225CC68 f0009ae1
	cmp      r0, #0                   ; 0225CC6C 000050e3
	ldrne    r0, [pc, #0x100]         ; 0225CC70 00019f15
	strbne   r4, [r0]                 ; 0225CC74 0040c015
	lsl      r0, r8, #1               ; 0225CC78 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225CC7C f0009ae1
	bl       FloatFromS32             ; 0225CC80 0a1cf7eb
	mov      r1, fp                   ; 0225CC84 0b10a0e1
	bl       FloatDiv                 ; 0225CC88 3720f7eb
	mov      r1, r0                   ; 0225CC8C 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 0225CC90 8c0099e5
	bl       FloatMul                 ; 0225CC94 8f1ef7eb
	mov      r1, r0                   ; 0225CC98 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 0225CC9C 8c0099e5
	bl       FloatAdd                 ; 0225CCA0 041ff7eb
	str      r0, [sb, #0x8c]          ; 0225CCA4 8c0089e5
	cmp      r7, #0                   ; 0225CCA8 000057e3
	beq      .loc_0225CCC8            ; 0225CCAC 0500000a
	ldrsh    r0, [sb, #0xa8]          ; 0225CCB0 f80ad9e1
	cmp      r0, #0                   ; 0225CCB4 000050e3
	ldreq    r0, [r7]                 ; 0225CCB8 00009705
	ldrbeq   r0, [r0, #0x10]          ; 0225CCBC 1000d005
	addeq    r0, r0, #1               ; 0225CCC0 01008002
	strheq   r0, [sb, #0xa8]          ; 0225CCC4 b80ac901
.loc_0225CCC8:
	lsl      r0, r8, #1               ; 0225CCC8 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225CCCC f0009ae1
	cmp      r0, #0                   ; 0225CCD0 000050e3
	ble      .loc_0225CCEC            ; 0225CCD4 040000da
	mov      r0, #0x11                ; 0225CCD8 1100a0e3
	bl       SoundEffectPlay          ; 0225CCDC 3cbdf8eb
	and      r0, r8, #0xff            ; 0225CCE0 ff0008e2
	ldr      r1, [sp, #0x10]          ; 0225CCE4 10109de5
	b        .loc_0225CD00            ; 0225CCE8 040000ea
.loc_0225CCEC:
	bge      .loc_0225CD0C            ; 0225CCEC 060000aa
	mov      r0, #0x12                ; 0225CCF0 1200a0e3
	bl       SoundEffectPlay          ; 0225CCF4 36bdf8eb
	ldr      r1, [pc, #0x6c]          ; 0225CCF8 6c109fe5
	and      r0, r8, #0xff            ; 0225CCFC ff0008e2
.loc_0225CD00:
	mov      r2, r5                   ; 0225CD00 0520a0e1
	mov      r3, r4                   ; 0225CD04 0430a0e1
	bl       BattleSignCreate         ; 0225CD08 919cffeb
.loc_0225CD0C:
	mov      r0, r6                   ; 0225CD0C 0600a0e1
	bl       UnitClampHpMp            ; 0225CD10 75d0ffeb
.loc_0225CD14:
	add      r0, r8, #1               ; 0225CD14 010088e2
	lsl      r0, r0, #0x10            ; 0225CD18 0008a0e1
	asr      r8, r0, #0x10            ; 0225CD1C 4088a0e1
	cmp      r8, #5                   ; 0225CD20 050058e3
	blt      .loc_0225CACC            ; 0225CD24 68ffffba
	ldr      r0, [pc, #0x38]          ; 0225CD28 38009fe5
	ldrb     r1, [r0]                 ; 0225CD2C 0010d0e5
	add      r1, r1, #1               ; 0225CD30 011081e2
	strb     r1, [r0]                 ; 0225CD34 0010c0e5
	b        .loc_0225CD58            ; 0225CD38 060000ea
.loc_0225CD3C:
	cmp      r0, #1                   ; 0225CD3C 010050e3
	bne      .loc_0225CD58            ; 0225CD40 0400001a
	bl       BattleSignsBusy          ; 0225CD44 139dffeb
	cmp      r0, #0                   ; 0225CD48 000050e3
	addeq    sp, sp, #0x18            ; 0225CD4C 18d08d02
	moveq    r0, r4                   ; 0225CD50 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225CD54 f88fbd08
.loc_0225CD58:
	mov      r0, #0                   ; 0225CD58 0000a0e3
	add      sp, sp, #0x18            ; 0225CD5C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225CD60 f88fbde8
	.word    0x0225FB32          ; 0225CD64
	.word    0x0226086C          ; 0225CD68
	.word    0x0000271C          ; 0225CD6C
	.word    0x42C80000          ; 0225CD70
	.word    0x0225FB7C          ; 0225CD74
	.word    0x0226086D          ; 0225CD78


BattleStep09Counter::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225CD7C, 0x114 bytes
; calls: BattleFindUnitIndex, BattleSignCreate, UnitClampHpMp, BattleSignsBusy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225CD7C f84f2de9
	ldr      r1, [pc, #0xf8]          ; 0225CD80 f8109fe5
	mov      sl, r0                   ; 0225CD84 00a0a0e1
	ldrb     r0, [r1]                 ; 0225CD88 0000d1e5
	cmp      r0, #0                   ; 0225CD8C 000050e3
	bne      .loc_0225CE60            ; 0225CD90 3200001a
	ldr      r5, [pc, #0xe8]          ; 0225CD94 e8509fe5
	ldr      r7, [pc, #0xe8]          ; 0225CD98 e8709fe5
	ldr      r6, [pc, #0xe8]          ; 0225CD9C e8609fe5
	mov      sb, #0                   ; 0225CDA0 0090a0e3
	add      r4, r5, #0x1f            ; 0225CDA4 1f4085e2
	mov      fp, #0x114               ; 0225CDA8 45bfa0e3
.loc_0225CDAC:
	lsl      r0, sb, #1               ; 0225CDAC 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225CDB0 f0009ae1
	cmp      r0, #0                   ; 0225CDB4 000050e3
	beq      .loc_0225CE38            ; 0225CDB8 1e00000a
	mov      r1, #1                   ; 0225CDBC 0110a0e3
	and      r0, sb, #0xff            ; 0225CDC0 ff0009e2
	bl       BattleFindUnitIndex      ; 0225CDC4 24ceffeb
	movs     r8, r0                   ; 0225CDC8 0080b0e1
	bmi      .loc_0225CE38            ; 0225CDCC 1900004a
	lsl      r0, sb, #1               ; 0225CDD0 8900a0e1
	ldrsh    r1, [sl, r0]             ; 0225CDD4 f0109ae1
	cmp      r1, r5                   ; 0225CDD8 050051e1
	bne      .loc_0225CDF0            ; 0225CDDC 0300001a
	smlabb   r0, r8, fp, r7           ; 0225CDE0 887b00e1
	ldr      r0, [r0, #0x34]          ; 0225CDE4 340090e5
	cmp      r0, #0                   ; 0225CDE8 000050e3
	ble      .loc_0225CE38            ; 0225CDEC 110000da
.loc_0225CDF0:
	mov      r2, #0                   ; 0225CDF0 0020a0e3
	mov      r3, r2                   ; 0225CDF4 0230a0e1
	and      r0, sb, #0xff            ; 0225CDF8 ff0009e2
	bl       BattleSignCreate         ; 0225CDFC 549cffeb
	mov      r0, r8                   ; 0225CE00 0800a0e1
	bl       UnitClampHpMp            ; 0225CE04 38d0ffeb
	lsl      r0, sb, #1               ; 0225CE08 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225CE0C f0009ae1
	cmp      r0, r4                   ; 0225CE10 040050e1
	bne      .loc_0225CE38            ; 0225CE14 0700001a
	ldrsh    r0, [r6, #2]             ; 0225CE18 f200d6e1
	bl       SkillGetRecord           ; 0225CE1C 813ef9eb
	ldr      r1, [r0]                 ; 0225CE20 001090e5
	mov      r0, #0x114               ; 0225CE24 450fa0e3
	ldrb     r1, [r1, #0x10]          ; 0225CE28 1010d1e5
	smlabb   r0, r8, r0, r7           ; 0225CE2C 887000e1
	add      r1, r1, #1               ; 0225CE30 011081e2
	strb     r1, [r0, #0x79]          ; 0225CE34 7910c0e5
.loc_0225CE38:
	add      r0, sb, #1               ; 0225CE38 010089e2
	lsl      r0, r0, #0x10            ; 0225CE3C 0008a0e1
	asr      sb, r0, #0x10            ; 0225CE40 4098a0e1
	cmp      sb, #5                   ; 0225CE44 050059e3
	blt      .loc_0225CDAC            ; 0225CE48 d7ffffba
	ldr      r0, [pc, #0x2c]          ; 0225CE4C 2c009fe5
	ldrb     r1, [r0]                 ; 0225CE50 0010d0e5
	add      r1, r1, #1               ; 0225CE54 011081e2
	strb     r1, [r0]                 ; 0225CE58 0010c0e5
	b        .loc_0225CE78            ; 0225CE5C 050000ea
.loc_0225CE60:
	cmp      r0, #1                   ; 0225CE60 010050e3
	bne      .loc_0225CE78            ; 0225CE64 0300001a
	bl       BattleSignsBusy          ; 0225CE68 ca9cffeb
	cmp      r0, #0                   ; 0225CE6C 000050e3
	moveq    r0, #1                   ; 0225CE70 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225CE74 f88fbd08
.loc_0225CE78:
	mov      r0, #0                   ; 0225CE78 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225CE7C f88fbde8
	.word    0x0226086C          ; 0225CE80
	.word    0x00002714          ; 0225CE84
	.word    0x0225FB7C          ; 0225CE88
	.word    0x0225FB32          ; 0225CE8C


BattleStep0aStatus::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225CE90, 0x2E4 bytes
; calls: BattleFindUnitIndex, BattleCountLiving, BattleSignCreate, BattleSub_02250E94, BattleHpMpBarRetarget, BattleHpMpBarRetargetB, BattleSignsBusy, BattleSub_022420F8 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225CE90 f04f2de9
	sub      sp, sp, #0x14            ; 0225CE94 14d04de2
	ldr      r6, [pc, #0x2c4]         ; 0225CE98 c4629fe5
	mov      sb, r0                   ; 0225CE9C 0090a0e1
	ldrb     r0, [r6]                 ; 0225CEA0 0000d6e5
	mov      r5, #1                   ; 0225CEA4 0150a0e3
	mov      r4, #0                   ; 0225CEA8 0040a0e3
	cmp      r0, #0                   ; 0225CEAC 000050e3
	bne      .loc_0225D0D8            ; 0225CEB0 8800001a
	ldr      r0, [pc, #0x2ac]         ; 0225CEB4 ac029fe5
	mov      r6, r4                   ; 0225CEB8 0460a0e1
	add      r0, r0, #1               ; 0225CEBC 010080e2
	str      r0, [sp, #0xc]           ; 0225CEC0 0c008de5
	ldr      r0, [pc, #0x29c]         ; 0225CEC4 9c029fe5
	str      r6, [sp]                 ; 0225CEC8 00608de5
	add      sl, r0, #2               ; 0225CECC 02a080e2
	sub      fp, r0, #0x1a            ; 0225CED0 1ab040e2
	rsb      r0, r0, #0               ; 0225CED4 000060e2
	str      r0, [sp, #4]             ; 0225CED8 04008de5
	ldr      r0, [pc, #0x284]         ; 0225CEDC 84029fe5
	mov      r7, r6                   ; 0225CEE0 0670a0e1
	sub      r0, r0, #0x1a            ; 0225CEE4 1a0040e2
	str      r0, [sp, #8]             ; 0225CEE8 08008de5
	ldr      r0, [pc, #0x274]         ; 0225CEEC 74029fe5
	add      r0, r0, #2               ; 0225CEF0 020080e2
	str      r0, [sp, #0x10]          ; 0225CEF4 10008de5
.loc_0225CEF8:
	lsl      r0, r7, #1               ; 0225CEF8 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225CEFC f00099e1
	cmp      r0, #0                   ; 0225CF00 000050e3
	beq      .loc_0225D074            ; 0225CF04 5a00000a
	and      r0, r7, #0xff            ; 0225CF08 ff0007e2
	mov      r1, r5                   ; 0225CF0C 0510a0e1
	bl       BattleFindUnitIndex      ; 0225CF10 d1cdffeb
	cmp      r0, #0                   ; 0225CF14 000050e3
	blt      .loc_0225D074            ; 0225CF18 550000ba
	ldr      r1, [pc, #0x248]         ; 0225CF1C 48129fe5
	mov      r2, #0x114               ; 0225CF20 452fa0e3
	mla      r8, r0, r2, r1           ; 0225CF24 901228e0
	ldr      r0, [r8, #0x34]          ; 0225CF28 340098e5
	cmp      r0, #0                   ; 0225CF2C 000050e3
	beq      .loc_0225D074            ; 0225CF30 4f00000a
	lsl      r0, r7, #1               ; 0225CF34 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225CF38 f00099e1
	cmp      r0, sl                   ; 0225CF3C 0a0050e1
	bne      .loc_0225CF58            ; 0225CF40 0400001a
	bl       BattleCountLiving        ; 0225CF44 12cdffeb
	cmp      r0, #1                   ; 0225CF48 010050e3
	lsleq    r0, r7, #1               ; 0225CF4C 8700a001
	strheq   r4, [sb, r0]             ; 0225CF50 b0408901
	beq      .loc_0225D074            ; 0225CF54 4600000a
.loc_0225CF58:
	lsl      r0, r7, #1               ; 0225CF58 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225CF5C f00099e1
	cmp      r0, fp                   ; 0225CF60 0b0050e1
	strbeq   r5, [r8, #0x78]          ; 0225CF64 7850c805
	lsl      r0, r7, #1               ; 0225CF68 8700a0e1
	ldrsh    r1, [sb, r0]             ; 0225CF6C f01099e1
	ldr      r0, [sp, #4]             ; 0225CF70 04009de5
	add      r0, r1, r0               ; 0225CF74 000081e0
	lsl      r0, r0, #0x10            ; 0225CF78 0008a0e1
	asr      r0, r0, #0x10            ; 0225CF7C 4008a0e1
	lsl      r0, r0, #0x10            ; 0225CF80 0008a0e1
	lsr      r0, r0, #0x10            ; 0225CF84 2008a0e1
	cmp      r0, #4                   ; 0225CF88 040050e3
	bhi      .loc_0225CFB0            ; 0225CF8C 0700008a
	and      r0, r7, #0xff            ; 0225CF90 ff0007e2
	mov      r2, r4                   ; 0225CF94 0420a0e1
	mov      r3, r5                   ; 0225CF98 0530a0e1
	bl       BattleSignCreate         ; 0225CF9C ec9bffeb
	lsl      r0, r7, #1               ; 0225CFA0 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225CFA4 f00099e1
	str      r0, [sp]                 ; 0225CFA8 00008de5
	b        .loc_0225CFD4            ; 0225CFAC 080000ea
.loc_0225CFB0:
	ldr      r0, [sp, #8]             ; 0225CFB0 08009de5
	mov      r2, r4                   ; 0225CFB4 0420a0e1
	cmp      r1, r0                   ; 0225CFB8 000051e1
	and      r0, r7, #0xff            ; 0225CFBC ff0007e2
	bne      .loc_0225CFCC            ; 0225CFC0 0100001a
	mov      r3, r5                   ; 0225CFC4 0530a0e1
	b        .loc_0225CFD0            ; 0225CFC8 000000ea
.loc_0225CFCC:
	mov      r3, r4                   ; 0225CFCC 0430a0e1
.loc_0225CFD0:
	bl       BattleSignCreate         ; 0225CFD0 df9bffeb
.loc_0225CFD4:
	ldrsh    r0, [sb, #0xa]           ; 0225CFD4 fa00d9e1
	cmp      r0, #0                   ; 0225CFD8 000050e3
	blt      .loc_0225D048            ; 0225CFDC 190000ba
	lsl      r0, r7, #1               ; 0225CFE0 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225CFE4 f00099e1
	ldr      r1, [sp, #0xc]           ; 0225CFE8 0c109de5
	cmp      r0, r1                   ; 0225CFEC 010050e1
	ldrne    r1, [pc, #0x170]         ; 0225CFF0 70119f15
	cmpne    r0, r1                   ; 0225CFF4 01005011
	beq      .loc_0225D01C            ; 0225CFF8 0700000a
	ldr      r1, [pc, #0x16c]         ; 0225CFFC 6c119fe5
	add      r1, r0, r1               ; 0225D000 011080e0
	lsl      r1, r1, #0x10            ; 0225D004 0118a0e1
	asr      r1, r1, #0x10            ; 0225D008 4118a0e1
	lsl      r1, r1, #0x10            ; 0225D00C 0118a0e1
	lsr      r1, r1, #0x10            ; 0225D010 2118a0e1
	cmp      r1, #1                   ; 0225D014 010051e3
	bhi      .loc_0225D054            ; 0225D018 0d00008a
.loc_0225D01C:
	bl       BattleSub_02250E94       ; 0225D01C 9ccfffeb
	ldrb     r1, [r8, #0x74]          ; 0225D020 7410d8e5
	cmp      r1, r0                   ; 0225D024 000051e1
	beq      .loc_0225D054            ; 0225D028 0900000a
	lsl      r0, r7, #1               ; 0225D02C 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225D030 f00099e1
	bl       BattleSub_02250E94       ; 0225D034 96cfffeb
	strb     r0, [r8, #0x74]          ; 0225D038 7400c8e5
	ldrsh    r0, [sb, #0xa]           ; 0225D03C fa00d9e1
	strb     r0, [r8, #0x75]          ; 0225D040 7500c8e5
	b        .loc_0225D054            ; 0225D044 020000ea
.loc_0225D048:
	add      r0, r6, #1               ; 0225D048 010086e2
	lsl      r0, r0, #0x10            ; 0225D04C 0008a0e1
	asr      r6, r0, #0x10            ; 0225D050 4068a0e1
.loc_0225D054:
	lsl      r0, r7, #1               ; 0225D054 8700a0e1
	ldrsh    r1, [sb, r0]             ; 0225D058 f01099e1
	ldr      r0, [sp, #0x10]          ; 0225D05C 10009de5
	cmp      r1, r0                   ; 0225D060 000051e1
	add      r0, r6, #1               ; 0225D064 010086e2
	lsl      r0, r0, #0x10            ; 0225D068 0008a0e1
	streq    r4, [r8, #0x34]          ; 0225D06C 34408805
	asr      r6, r0, #0x10            ; 0225D070 4068a0e1
.loc_0225D074:
	add      r7, r7, #1               ; 0225D074 017087e2
	cmp      r7, #5                   ; 0225D078 050057e3
	blt      .loc_0225CEF8            ; 0225D07C 9dffffba
	cmp      r6, #0                   ; 0225D080 000056e3
	beq      .loc_0225D0BC            ; 0225D084 0c00000a
	ldr      r0, [sp]                 ; 0225D088 00009de5
	sub      r0, r0, #0x32c           ; 0225D08C cb0f40e2
	sub      r0, r0, #0x2400          ; 0225D090 090b40e2
	cmp      r0, #4                   ; 0225D094 040050e3
	addls    pc, pc, r0, lsl #2       ; 0225D098 00f18f90
	b        .loc_0225D0BC            ; 0225D09C 060000ea
.loc_0225D0A0:
	b        .loc_0225D0B4            ; 0225D0A0 030000ea
.loc_0225D0A4:
	b        .loc_0225D0B4            ; 0225D0A4 020000ea
.loc_0225D0A8:
	b        .loc_0225D0B4            ; 0225D0A8 010000ea
.loc_0225D0AC:
	b        .loc_0225D0B4            ; 0225D0AC 000000ea
.loc_0225D0B0:
	b        .loc_0225D0B4            ; 0225D0B0 ffffffea
.loc_0225D0B4:
	mov      r0, #0x12                ; 0225D0B4 1200a0e3
	bl       SoundEffectPlay          ; 0225D0B8 45bcf8eb
.loc_0225D0BC:
	bl       BattleHpMpBarRetarget    ; 0225D0BC 5c95ffeb
	bl       BattleHpMpBarRetargetB   ; 0225D0C0 b5aaffeb
	ldr      r0, [pc, #0x98]          ; 0225D0C4 98009fe5
	ldrb     r1, [r0]                 ; 0225D0C8 0010d0e5
	add      r1, r1, #1               ; 0225D0CC 011081e2
	strb     r1, [r0]                 ; 0225D0D0 0010c0e5
	b        .loc_0225D158            ; 0225D0D4 1f0000ea
.loc_0225D0D8:
	cmp      r0, #1                   ; 0225D0D8 010050e3
	bne      .loc_0225D0F8            ; 0225D0DC 0500001a
	bl       BattleSignsBusy          ; 0225D0E0 2c9cffeb
	cmp      r0, #0                   ; 0225D0E4 000050e3
	bne      .loc_0225D158            ; 0225D0E8 1a00001a
	add      sp, sp, #0x14            ; 0225D0EC 14d08de2
	mov      r0, r5                   ; 0225D0F0 0500a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225D0F4 f08fbde8
.loc_0225D0F8:
	cmp      r0, #2                   ; 0225D0F8 020050e3
	bne      .loc_0225D120            ; 0225D0FC 0700001a
	bl       BattleSignsBusy          ; 0225D100 249cffeb
	cmp      r0, #0                   ; 0225D104 000050e3
	bne      .loc_0225D158            ; 0225D108 1200001a
	bl       BattleSub_022420F8       ; 0225D10C f993ffeb
.loc_0225D110:
	ldrb     r0, [r6]                 ; 0225D110 0000d6e5
	add      r0, r0, #1               ; 0225D114 010080e2
	strb     r0, [r6]                 ; 0225D118 0000c6e5
	b        .loc_0225D158            ; 0225D11C 0d0000ea
.loc_0225D120:
	cmp      r0, #3                   ; 0225D120 030050e3
	bne      .loc_0225D13C            ; 0225D124 0400001a
	bl       TurnPlatesMoving         ; 0225D128 0a94ffeb
	cmp      r0, #0                   ; 0225D12C 000050e3
	bne      .loc_0225D158            ; 0225D130 0800001a
	bl       BattleSub_022501B0       ; 0225D134 1dccffeb
	b        .loc_0225D110            ; 0225D138 f4ffffea
.loc_0225D13C:
	cmp      r0, #4                   ; 0225D13C 040050e3
	bne      .loc_0225D158            ; 0225D140 0400001a
	bl       TurnPlatesMoving         ; 0225D144 0394ffeb
	cmp      r0, #0                   ; 0225D148 000050e3
	addeq    sp, sp, #0x14            ; 0225D14C 14d08d02
	moveq    r0, r5                   ; 0225D150 0500a001
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225D154 f08fbd08
.loc_0225D158:
	mov      r0, #0                   ; 0225D158 0000a0e3
	add      sp, sp, #0x14            ; 0225D15C 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225D160 f08fbde8
	.word    0x0226086C          ; 0225D164
	.word    0x0000272C          ; 0225D168
	.word    0x0225FB7C          ; 0225D16C
	.word    0xFFFFD8D1          ; 0225D170


BattleStep0bCure::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225D174, 0x74 bytes
; calls: BattleFindUnitIndex, BattleHpMpBarRetarget, BattleDrawHpTextA, BattleHpMpBarRetargetB
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225D174 f8432de9
	mov      r7, #0                   ; 0225D178 0070a0e3
	ldr      r4, [pc, #0x60]          ; 0225D17C 60409fe5
	mov      r8, r0                   ; 0225D180 0080a0e1
	mov      r5, r7                   ; 0225D184 0750a0e1
	mov      r6, #1                   ; 0225D188 0160a0e3
	mov      sb, #0x114               ; 0225D18C 459fa0e3
.loc_0225D190:
	mov      r1, r6                   ; 0225D190 0610a0e1
	and      r0, r7, #0xff            ; 0225D194 ff0007e2
	bl       BattleFindUnitIndex      ; 0225D198 2fcdffeb
	cmp      r0, #0                   ; 0225D19C 000050e3
	blt      .loc_0225D1BC            ; 0225D1A0 050000ba
	lsl      r1, r7, #1               ; 0225D1A4 8710a0e1
	ldrsh    r1, [r8, r1]             ; 0225D1A8 f11098e1
	cmp      r1, #0                   ; 0225D1AC 000051e3
	beq      .loc_0225D1BC            ; 0225D1B0 0100000a
	smlabb   r0, r0, sb, r4           ; 0225D1B4 804900e1
	strb     r5, [r0, #0x74]          ; 0225D1B8 7450c0e5
.loc_0225D1BC:
	add      r0, r7, #1               ; 0225D1BC 010087e2
	lsl      r0, r0, #0x10            ; 0225D1C0 0008a0e1
	asr      r7, r0, #0x10            ; 0225D1C4 4078a0e1
	cmp      r7, #5                   ; 0225D1C8 050057e3
	blt      .loc_0225D190            ; 0225D1CC efffffba
	bl       BattleHpMpBarRetarget    ; 0225D1D0 1795ffeb
	bl       BattleDrawHpTextA        ; 0225D1D4 9c7affeb
	bl       BattleHpMpBarRetargetB   ; 0225D1D8 6faaffeb
	mov      r0, #1                   ; 0225D1DC 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D1E0 f883bde8
	.word    0x0225FB7C          ; 0225D1E4


BattleStep0cDeaths::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225D1E8, 0x1AC bytes
; calls: BattleFindUnitIndex, UnitVanish, BattleSub_02242084, TurnPlatesMoving, BattleSub_02250280
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0225D1E8 f0472de9
	ldr      r4, [pc, #0x194]         ; 0225D1EC 94419fe5
	ldrb     r0, [r4]                 ; 0225D1F0 0000d4e5
	cmp      r0, #0                   ; 0225D1F4 000050e3
	bne      .loc_0225D2A0            ; 0225D1F8 2800001a
	ldr      r5, [pc, #0x188]         ; 0225D1FC 88519fe5
	mov      sl, #0                   ; 0225D200 00a0a0e3
	ldr      r8, [pc, #0x184]         ; 0225D204 84819fe5
	strh     sl, [r5]                 ; 0225D208 b0a0c5e1
	mov      r7, #0x3c                ; 0225D20C 3c70a0e3
	mov      r6, #0xc                 ; 0225D210 0c60a0e3
	mov      sb, #1                   ; 0225D214 0190a0e3
	mov      r4, #0x114               ; 0225D218 454fa0e3
.loc_0225D21C:
	mov      r1, sb                   ; 0225D21C 0910a0e1
	and      r0, sl, #0xff            ; 0225D220 ff000ae2
	bl       BattleFindUnitIndex      ; 0225D224 0ccdffeb
	cmp      r0, #0                   ; 0225D228 000050e3
	blt      .loc_0225D264            ; 0225D22C 0c0000ba
	smlabb   r1, r0, r4, r8           ; 0225D230 808401e1
	ldr      r0, [r1, #0x34]          ; 0225D234 340091e5
	cmp      r0, #0                   ; 0225D238 000050e3
	bne      .loc_0225D264            ; 0225D23C 0800001a
	ldrb     r0, [r1, #0x74]          ; 0225D240 7400d1e5
	cmp      r0, #3                   ; 0225D244 030050e3
	beq      .loc_0225D264            ; 0225D248 0500000a
	lsl      r0, sb, sl               ; 0225D24C 190aa0e1
	and      r0, r0, #0xff            ; 0225D250 ff0000e2
	bl       UnitVanish               ; 0225D254 e89fffeb
	mov      r0, r6                   ; 0225D258 0600a0e1
	strh     r7, [r5]                 ; 0225D25C b070c5e1
	bl       SoundEffectPlay          ; 0225D260 dbbbf8eb
.loc_0225D264:
	add      r0, sl, #1               ; 0225D264 01008ae2
	lsl      r0, r0, #0x10            ; 0225D268 0008a0e1
	asr      sl, r0, #0x10            ; 0225D26C 40a8a0e1
	cmp      sl, #5                   ; 0225D270 05005ae3
	blt      .loc_0225D21C            ; 0225D274 e8ffffba
	ldr      r0, [pc, #0x10c]         ; 0225D278 0c019fe5
	ldrsh    r0, [r0]                 ; 0225D27C f000d0e1
	cmp      r0, #0                   ; 0225D280 000050e3
	moveq    r0, #1                   ; 0225D284 0100a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225D288 f087bd08
	ldr      r0, [pc, #0xf4]          ; 0225D28C f4009fe5
	ldrb     r1, [r0]                 ; 0225D290 0010d0e5
	add      r1, r1, #1               ; 0225D294 011081e2
.loc_0225D298:
	strb     r1, [r0]                 ; 0225D298 0010c0e5
	b        .loc_0225D380            ; 0225D29C 370000ea
.loc_0225D2A0:
	cmp      r0, #1                   ; 0225D2A0 010050e3
	bne      .loc_0225D340            ; 0225D2A4 2500001a
	ldr      r0, [pc, #0xdc]          ; 0225D2A8 dc009fe5
	ldrsh    r1, [r0]                 ; 0225D2AC f010d0e1
	sub      r1, r1, #1               ; 0225D2B0 011041e2
	strh     r1, [r0]                 ; 0225D2B4 b010c0e1
	ldrsh    r0, [r0]                 ; 0225D2B8 f000d0e1
	cmp      r0, #0                   ; 0225D2BC 000050e3
	bne      .loc_0225D380            ; 0225D2C0 2e00001a
	ldr      r5, [pc, #0xc4]          ; 0225D2C4 c4509fe5
	mov      r8, #0                   ; 0225D2C8 0080a0e3
	mov      r4, #3                   ; 0225D2CC 0340a0e3
	mov      r6, #1                   ; 0225D2D0 0160a0e3
	mov      sb, #0x114               ; 0225D2D4 459fa0e3
.loc_0225D2D8:
	mov      r1, r6                   ; 0225D2D8 0610a0e1
	and      r0, r8, #0xff            ; 0225D2DC ff0008e2
	bl       BattleFindUnitIndex      ; 0225D2E0 ddccffeb
	cmp      r0, #0                   ; 0225D2E4 000050e3
	mlage    r7, r0, sb, r5           ; 0225D2E8 905927a0
	ldrge    r0, [r7, #0x34]          ; 0225D2EC 340097a5
	cmpge    r0, #0                   ; 0225D2F0 000050a3
	bne      .loc_0225D310            ; 0225D2F4 0500001a
	ldrb     r0, [r7, #0x74]          ; 0225D2F8 7400d7e5
	cmp      r0, #3                   ; 0225D2FC 030050e3
	beq      .loc_0225D310            ; 0225D300 0200000a
	mov      r0, r7                   ; 0225D304 0700a0e1
	bl       BattleSub_02242084       ; 0225D308 5d93ffeb
	strb     r4, [r7, #0x74]          ; 0225D30C 7440c7e5
.loc_0225D310:
	add      r0, r8, #1               ; 0225D310 010088e2
	lsl      r0, r0, #0x10            ; 0225D314 0008a0e1
	asr      r8, r0, #0x10            ; 0225D318 4088a0e1
	cmp      r8, #5                   ; 0225D31C 050058e3
	blt      .loc_0225D2D8            ; 0225D320 ecffffba
	ldr      r0, [pc, #0x5c]          ; 0225D324 5c009fe5
	ldr      r1, [pc, #0x5c]          ; 0225D328 5c109fe5
	ldrb     r2, [r0]                 ; 0225D32C 0020d0e5
	mov      r3, #0x1e                ; 0225D330 1e30a0e3
	strh     r3, [r1]                 ; 0225D334 b030c1e1
	add      r1, r2, #1               ; 0225D338 011082e2
	b        .loc_0225D298            ; 0225D33C d5ffffea
.loc_0225D340:
	cmp      r0, #2                   ; 0225D340 020050e3
	bne      .loc_0225D368            ; 0225D344 0700001a
	bl       TurnPlatesMoving         ; 0225D348 8293ffeb
	cmp      r0, #0                   ; 0225D34C 000050e3
	bne      .loc_0225D380            ; 0225D350 0a00001a
	bl       BattleSub_02250280       ; 0225D354 c9cbffeb
	ldrb     r0, [r4]                 ; 0225D358 0000d4e5
	add      r0, r0, #1               ; 0225D35C 010080e2
	strb     r0, [r4]                 ; 0225D360 0000c4e5
	b        .loc_0225D380            ; 0225D364 050000ea
.loc_0225D368:
	cmp      r0, #3                   ; 0225D368 030050e3
	bne      .loc_0225D380            ; 0225D36C 0300001a
	bl       TurnPlatesMoving         ; 0225D370 7893ffeb
	cmp      r0, #0                   ; 0225D374 000050e3
	moveq    r0, #1                   ; 0225D378 0100a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225D37C f087bd08
.loc_0225D380:
	mov      r0, #0                   ; 0225D380 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225D384 f087bde8
	.word    0x0226086C          ; 0225D388
	.word    0x02260872          ; 0225D38C
	.word    0x0225FB7C          ; 0225D390


BattleStep0dRemoveUnit::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225D394, 0x178 bytes
; calls: BattleFindUnitIndex, UnitVanish, BattleSub_02242084, TurnPlatesMoving, BattleSub_02250280
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225D394 f8432de9
	ldr      r6, [pc, #0x154]         ; 0225D398 54619fe5
	mov      r8, r0                   ; 0225D39C 0080a0e1
	ldrb     r0, [r6]                 ; 0225D3A0 0000d6e5
	cmp      r0, #0                   ; 0225D3A4 000050e3
	bne      .loc_0225D434            ; 0225D3A8 2100001a
	ldr      sb, [pc, #0x144]         ; 0225D3AC 44919fe5
	mov      r7, #0                   ; 0225D3B0 0070a0e3
	strh     r7, [sb]                 ; 0225D3B4 b070c9e1
	mov      r5, #0x3c                ; 0225D3B8 3c50a0e3
	mov      r4, #0x13                ; 0225D3BC 1340a0e3
	mov      r6, #1                   ; 0225D3C0 0160a0e3
.loc_0225D3C4:
	mov      r1, r6                   ; 0225D3C4 0610a0e1
	and      r0, r7, #0xff            ; 0225D3C8 ff0007e2
	bl       BattleFindUnitIndex      ; 0225D3CC a2ccffeb
	cmp      r0, #0                   ; 0225D3D0 000050e3
	ldrshge  r1, [r8]                 ; 0225D3D4 f010d8a1
	cmpge    r0, r1                   ; 0225D3D8 010050a1
	bne      .loc_0225D3F8            ; 0225D3DC 0500001a
	lsl      r0, r6, r7               ; 0225D3E0 1607a0e1
	and      r0, r0, #0xff            ; 0225D3E4 ff0000e2
	bl       UnitVanish               ; 0225D3E8 839fffeb
	mov      r0, r4                   ; 0225D3EC 0400a0e1
	strh     r5, [sb]                 ; 0225D3F0 b050c9e1
	bl       SoundEffectPlay          ; 0225D3F4 76bbf8eb
.loc_0225D3F8:
	add      r0, r7, #1               ; 0225D3F8 010087e2
	lsl      r0, r0, #0x10            ; 0225D3FC 0008a0e1
	asr      r7, r0, #0x10            ; 0225D400 4078a0e1
	cmp      r7, #5                   ; 0225D404 050057e3
	blt      .loc_0225D3C4            ; 0225D408 edffffba
	ldr      r0, [pc, #0xe4]          ; 0225D40C e4009fe5
	ldrsh    r0, [r0]                 ; 0225D410 f000d0e1
	cmp      r0, #0                   ; 0225D414 000050e3
	moveq    r0, #1                   ; 0225D418 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D41C f883bd08
	ldr      r0, [pc, #0xcc]          ; 0225D420 cc009fe5
	ldrb     r1, [r0]                 ; 0225D424 0010d0e5
	add      r1, r1, #1               ; 0225D428 011081e2
	strb     r1, [r0]                 ; 0225D42C 0010c0e5
	b        .loc_0225D4EC            ; 0225D430 2d0000ea
.loc_0225D434:
	cmp      r0, #1                   ; 0225D434 010050e3
	bne      .loc_0225D4B0            ; 0225D438 1c00001a
	ldr      r5, [pc, #0xb4]          ; 0225D43C b4509fe5
	ldrsh    r0, [r5]                 ; 0225D440 f000d5e1
	sub      r0, r0, #1               ; 0225D444 010040e2
	strh     r0, [r5]                 ; 0225D448 b000c5e1
	ldrsh    r0, [r5]                 ; 0225D44C f000d5e1
	cmp      r0, #0                   ; 0225D450 000050e3
	bne      .loc_0225D4EC            ; 0225D454 2400001a
	ldrsh    r0, [r8]                 ; 0225D458 f000d8e1
	ldr      r1, [pc, #0x98]          ; 0225D45C 98109fe5
	mov      r4, #0x114               ; 0225D460 454fa0e3
	smlabb   r0, r0, r4, r1           ; 0225D464 801400e1
	bl       BattleSub_02242084       ; 0225D468 0593ffeb
	ldrsh    r3, [r8]                 ; 0225D46C f030d8e1
	ldrb     r0, [r6]                 ; 0225D470 0000d6e5
	ldr      r2, [pc, #0x84]          ; 0225D474 84209fe5
	mov      r1, #0x1e                ; 0225D478 1e10a0e3
	add      r0, r0, #1               ; 0225D47C 010080e2
	smulbb   r7, r3, r4               ; 0225D480 830467e1
	mov      r4, #3                   ; 0225D484 0340a0e3
	ldr      r3, [pc, #0x74]          ; 0225D488 74309fe5
	strb     r4, [r2, r7]             ; 0225D48C 0740c2e7
	mov      r4, #0x10                ; 0225D490 1040a0e3
	ldr      r2, [pc, #0x6c]          ; 0225D494 6c209fe5
	strb     r4, [r3, r7]             ; 0225D498 0740c3e7
	mov      r3, #0                   ; 0225D49C 0030a0e3
	str      r3, [r2, r7]             ; 0225D4A0 073082e7
	strh     r1, [r5]                 ; 0225D4A4 b010c5e1
.loc_0225D4A8:
	strb     r0, [r6]                 ; 0225D4A8 0000c6e5
	b        .loc_0225D4EC            ; 0225D4AC 0e0000ea
.loc_0225D4B0:
	cmp      r0, #2                   ; 0225D4B0 020050e3
	bne      .loc_0225D4D4            ; 0225D4B4 0600001a
	bl       TurnPlatesMoving         ; 0225D4B8 2693ffeb
	cmp      r0, #0                   ; 0225D4BC 000050e3
	bne      .loc_0225D4EC            ; 0225D4C0 0900001a
	bl       BattleSub_02250280       ; 0225D4C4 6dcbffeb
	ldrb     r0, [r6]                 ; 0225D4C8 0000d6e5
	add      r0, r0, #1               ; 0225D4CC 010080e2
	b        .loc_0225D4A8            ; 0225D4D0 f4ffffea
.loc_0225D4D4:
	cmp      r0, #3                   ; 0225D4D4 030050e3
	bne      .loc_0225D4EC            ; 0225D4D8 0300001a
	bl       TurnPlatesMoving         ; 0225D4DC 1d93ffeb
	cmp      r0, #0                   ; 0225D4E0 000050e3
	moveq    r0, #1                   ; 0225D4E4 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D4E8 f883bd08
.loc_0225D4EC:
	mov      r0, #0                   ; 0225D4EC 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D4F0 f883bde8
	.word    0x0226086C          ; 0225D4F4
	.word    0x02260872          ; 0225D4F8
	.word    0x0225FB7C          ; 0225D4FC
	.word    0x0225FBF0          ; 0225D500
	.word    0x0225FBEA          ; 0225D504
	.word    0x0225FBB0          ; 0225D508


BattleStep0eAppear::
; Contains a loop
; arm at 0x0225D50C, 0xE4 bytes
; calls: UnitAppear, TurnPlatesMoving, BattleSub_02250280
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225D50C f8432de9
	ldr      r4, [pc, #0xd0]          ; 0225D510 d0409fe5
	mov      r8, r0                   ; 0225D514 0080a0e1
	ldrb     r0, [r4]                 ; 0225D518 0000d4e5
	cmp      r0, #0                   ; 0225D51C 000050e3
	bne      .loc_0225D5A0            ; 0225D520 1e00001a
	ldr      sb, [pc, #0xc0]          ; 0225D524 c0909fe5
	mov      r7, #0                   ; 0225D528 0070a0e3
	strh     r7, [sb]                 ; 0225D52C b070c9e1
	mov      r6, #1                   ; 0225D530 0160a0e3
	mov      r5, #0x3c                ; 0225D534 3c50a0e3
	mov      r4, #0xd                 ; 0225D538 0d40a0e3
.loc_0225D53C:
	lsl      r0, r7, #1               ; 0225D53C 8700a0e1
	ldrsh    r0, [r8, r0]             ; 0225D540 f00098e1
	cmp      r0, #0                   ; 0225D544 000050e3
	beq      .loc_0225D564            ; 0225D548 0500000a
	lsl      r0, r6, r7               ; 0225D54C 1607a0e1
	and      r0, r0, #0xff            ; 0225D550 ff0000e2
	bl       UnitAppear               ; 0225D554 359fffeb
	mov      r0, r4                   ; 0225D558 0400a0e1
	strh     r5, [sb]                 ; 0225D55C b050c9e1
	bl       SoundEffectPlay          ; 0225D560 1bbbf8eb
.loc_0225D564:
	add      r0, r7, #1               ; 0225D564 010087e2
	lsl      r0, r0, #0x10            ; 0225D568 0008a0e1
	asr      r7, r0, #0x10            ; 0225D56C 4078a0e1
	cmp      r7, #5                   ; 0225D570 050057e3
	blt      .loc_0225D53C            ; 0225D574 f0ffffba
	ldr      r0, [pc, #0x6c]          ; 0225D578 6c009fe5
	ldrsh    r0, [r0]                 ; 0225D57C f000d0e1
	cmp      r0, #0                   ; 0225D580 000050e3
	moveq    r0, #1                   ; 0225D584 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D588 f883bd08
	ldr      r0, [pc, #0x54]          ; 0225D58C 54009fe5
	ldrb     r1, [r0]                 ; 0225D590 0010d0e5
	add      r1, r1, #1               ; 0225D594 011081e2
	strb     r1, [r0]                 ; 0225D598 0010c0e5
	b        .loc_0225D5E0            ; 0225D59C 0f0000ea
.loc_0225D5A0:
	cmp      r0, #1                   ; 0225D5A0 010050e3
	bne      .loc_0225D5C8            ; 0225D5A4 0700001a
	bl       TurnPlatesMoving         ; 0225D5A8 ea92ffeb
	cmp      r0, #0                   ; 0225D5AC 000050e3
	bne      .loc_0225D5E0            ; 0225D5B0 0a00001a
	bl       BattleSub_02250280       ; 0225D5B4 31cbffeb
	ldrb     r0, [r4]                 ; 0225D5B8 0000d4e5
	add      r0, r0, #1               ; 0225D5BC 010080e2
	strb     r0, [r4]                 ; 0225D5C0 0000c4e5
	b        .loc_0225D5E0            ; 0225D5C4 050000ea
.loc_0225D5C8:
	cmp      r0, #2                   ; 0225D5C8 020050e3
	bne      .loc_0225D5E0            ; 0225D5CC 0300001a
	bl       TurnPlatesMoving         ; 0225D5D0 e092ffeb
	cmp      r0, #0                   ; 0225D5D4 000050e3
	moveq    r0, #1                   ; 0225D5D8 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D5DC f883bd08
.loc_0225D5E0:
	mov      r0, #0                   ; 0225D5E0 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D5E4 f883bde8
	.word    0x0226086C          ; 0225D5E8
	.word    0x02260872          ; 0225D5EC


BattleStep0fFade::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225D5F0, 0x1A0 bytes
; calls: Sub_02244638, Sub_0224476C, UnitVanish, UnitsHide, BattleSub_02245480, UnitsShow, UnitAppear
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225D5F0 f0412de9
	ldr      r4, [pc, #0x188]         ; 0225D5F4 88419fe5
	mov      r7, r0                   ; 0225D5F8 0070a0e1
	ldrb     r0, [r4]                 ; 0225D5FC 0000d4e5
	mov      r6, #1                   ; 0225D600 0160a0e3
	cmp      r0, #0                   ; 0225D604 000050e3
	bne      .loc_0225D644            ; 0225D608 0d00001a
	ldrsh    r2, [r7]                 ; 0225D60C f020d7e1
	mov      r0, #0x114               ; 0225D610 450fa0e3
	ldr      r1, [pc, #0x16c]         ; 0225D614 6c119fe5
	smulbb   r0, r2, r0               ; 0225D618 820060e1
	ldrsb    r0, [r1, r0]             ; 0225D61C d00091e1
	mov      r2, r6                   ; 0225D620 0620a0e1
	lsl      r0, r2, r0               ; 0225D624 1200a0e1
.loc_0225D628:
	and      r0, r0, #0xff            ; 0225D628 ff0000e2
	mov      r1, r0                   ; 0225D62C 0010a0e1
	bl       Sub_02244638             ; 0225D630 009cffeb
	ldrb     r0, [r4]                 ; 0225D634 0000d4e5
	add      r0, r0, #1               ; 0225D638 010080e2
	strb     r0, [r4]                 ; 0225D63C 0000c4e5
	b        .loc_0225D77C            ; 0225D640 4d0000ea
.loc_0225D644:
	cmp      r0, #1                   ; 0225D644 010050e3
	bne      .loc_0225D694            ; 0225D648 1100001a
	bl       Sub_0224476C             ; 0225D64C 469cffeb
	cmp      r0, #0                   ; 0225D650 000050e3
	beq      .loc_0225D77C            ; 0225D654 4800000a
	ldrsh    r2, [r7]                 ; 0225D658 f020d7e1
	mov      r0, #0x114               ; 0225D65C 450fa0e3
	ldr      r1, [pc, #0x120]         ; 0225D660 20119fe5
	smulbb   r0, r2, r0               ; 0225D664 820060e1
	ldrsb    r0, [r1, r0]             ; 0225D668 d00091e1
	lsl      r0, r6, r0               ; 0225D66C 1600a0e1
	and      r0, r0, #0xff            ; 0225D670 ff0000e2
	bl       UnitVanish               ; 0225D674 e09effeb
.loc_0225D678:
	ldrb     r1, [r4]                 ; 0225D678 0010d4e5
	ldr      r0, [pc, #0x108]         ; 0225D67C 08019fe5
	mov      r2, #0x3c                ; 0225D680 3c20a0e3
	add      r1, r1, #1               ; 0225D684 011081e2
	strh     r2, [r0]                 ; 0225D688 b020c0e1
	strb     r1, [r4]                 ; 0225D68C 0010c4e5
	b        .loc_0225D77C            ; 0225D690 390000ea
.loc_0225D694:
	cmp      r0, #2                   ; 0225D694 020050e3
	bne      .loc_0225D704            ; 0225D698 1900001a
	ldr      r0, [pc, #0xe8]          ; 0225D69C e8009fe5
	ldrsh    r1, [r0]                 ; 0225D6A0 f010d0e1
	sub      r1, r1, #1               ; 0225D6A4 011041e2
	strh     r1, [r0]                 ; 0225D6A8 b010c0e1
	ldrsh    r0, [r0]                 ; 0225D6AC f000d0e1
	cmp      r0, #0                   ; 0225D6B0 000050e3
	bne      .loc_0225D77C            ; 0225D6B4 3000001a
	ldrsh    r0, [r7]                 ; 0225D6B8 f000d7e1
	mov      r8, #0x114               ; 0225D6BC 458fa0e3
	ldr      r5, [pc, #0xc0]          ; 0225D6C0 c0509fe5
	smulbb   r0, r0, r8               ; 0225D6C4 800860e1
	ldrsb    r0, [r5, r0]             ; 0225D6C8 d00095e1
	lsl      r0, r6, r0               ; 0225D6CC 1600a0e1
	and      r0, r0, #0xff            ; 0225D6D0 ff0000e2
	bl       UnitsHide                ; 0225D6D4 e29effeb
	ldrsh    r0, [r7]                 ; 0225D6D8 f000d7e1
	ldrsh    r1, [r7, #2]             ; 0225D6DC f210d7e1
	smulbb   r0, r0, r8               ; 0225D6E0 800860e1
	strb     r1, [r5, r0]             ; 0225D6E4 0010c5e7
	bl       BattleSub_02245480       ; 0225D6E8 649fffeb
	ldrsh    r0, [r7]                 ; 0225D6EC f000d7e1
	mov      r2, r6                   ; 0225D6F0 0620a0e1
	smulbb   r0, r0, r8               ; 0225D6F4 800860e1
	ldrsb    r0, [r5, r0]             ; 0225D6F8 d00095e1
	lsl      r0, r6, r0               ; 0225D6FC 1600a0e1
	b        .loc_0225D628            ; 0225D700 c8ffffea
.loc_0225D704:
	cmp      r0, #3                   ; 0225D704 030050e3
	bne      .loc_0225D754            ; 0225D708 1100001a
	bl       Sub_0224476C             ; 0225D70C 169cffeb
	cmp      r0, #0                   ; 0225D710 000050e3
	beq      .loc_0225D77C            ; 0225D714 1800000a
	ldrsh    r0, [r7]                 ; 0225D718 f000d7e1
	mov      r8, #0x114               ; 0225D71C 458fa0e3
	ldr      r5, [pc, #0x60]          ; 0225D720 60509fe5
	smulbb   r0, r0, r8               ; 0225D724 800860e1
	ldrsb    r0, [r5, r0]             ; 0225D728 d00095e1
	lsl      r0, r6, r0               ; 0225D72C 1600a0e1
	and      r0, r0, #0xff            ; 0225D730 ff0000e2
	bl       UnitsShow                ; 0225D734 d19effeb
	ldrsh    r0, [r7]                 ; 0225D738 f000d7e1
	smulbb   r0, r0, r8               ; 0225D73C 800860e1
	ldrsb    r0, [r5, r0]             ; 0225D740 d00095e1
	lsl      r0, r6, r0               ; 0225D744 1600a0e1
	and      r0, r0, #0xff            ; 0225D748 ff0000e2
	bl       UnitAppear               ; 0225D74C b79effeb
	b        .loc_0225D678            ; 0225D750 c8ffffea
.loc_0225D754:
	cmp      r0, #4                   ; 0225D754 040050e3
	bne      .loc_0225D77C            ; 0225D758 0700001a
	ldr      r0, [pc, #0x28]          ; 0225D75C 28009fe5
	ldrsh    r1, [r0]                 ; 0225D760 f010d0e1
	sub      r1, r1, #1               ; 0225D764 011041e2
	strh     r1, [r0]                 ; 0225D768 b010c0e1
	ldrsh    r0, [r0]                 ; 0225D76C f000d0e1
	cmp      r0, #0                   ; 0225D770 000050e3
	moveq    r0, r6                   ; 0225D774 0600a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 0225D778 f081bd08
.loc_0225D77C:
	mov      r0, #0                   ; 0225D77C 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0225D780 f081bde8
	.word    0x0226086C          ; 0225D784
	.word    0x0225FBEA          ; 0225D788
	.word    0x02260872          ; 0225D78C


Sub_0225D790::
; Contains a loop
; arm at 0x0225D790, 0x90 bytes
; calls: Sub_022472C8, UnitPanelsBusy
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225D790 10402de9
	ldrsh    r0, [r0]                 ; 0225D794 f000d0e1
	cmp      r0, #0                   ; 0225D798 000050e3
	beq      .loc_0225D7E4            ; 0225D79C 1000000a
	ldr      r4, [pc, #0x74]          ; 0225D7A0 74409fe5
	ldrb     r0, [r4]                 ; 0225D7A4 0000d4e5
	cmp      r0, #0                   ; 0225D7A8 000050e3
	bne      .loc_0225D7C8            ; 0225D7AC 0500001a
	mov      r0, #0x64                ; 0225D7B0 6400a0e3
.loc_0225D7B4:
	bl       Sub_022472C8             ; 0225D7B4 c3a6ffeb
	ldrb     r0, [r4]                 ; 0225D7B8 0000d4e5
	add      r0, r0, #1               ; 0225D7BC 010080e2
	strb     r0, [r4]                 ; 0225D7C0 0000c4e5
	b        .loc_0225D814            ; 0225D7C4 120000ea
.loc_0225D7C8:
	cmp      r0, #1                   ; 0225D7C8 010050e3
	bne      .loc_0225D814            ; 0225D7CC 1000001a
	bl       UnitPanelsBusy           ; 0225D7D0 d5a8ffeb
	cmp      r0, #0                   ; 0225D7D4 000050e3
	bne      .loc_0225D814            ; 0225D7D8 0d00001a
	mov      r0, #1                   ; 0225D7DC 0100a0e3
	pop      {r4, pc}                 ; 0225D7E0 1080bde8
.loc_0225D7E4:
	ldr      r4, [pc, #0x30]          ; 0225D7E4 30409fe5
	ldrb     r0, [r4]                 ; 0225D7E8 0000d4e5
	cmp      r0, #0                   ; 0225D7EC 000050e3
	bne      .loc_0225D7FC            ; 0225D7F0 0100001a
	mov      r0, #0xc8                ; 0225D7F4 c800a0e3
	b        .loc_0225D7B4            ; 0225D7F8 edffffea
.loc_0225D7FC:
	cmp      r0, #1                   ; 0225D7FC 010050e3
	bne      .loc_0225D814            ; 0225D800 0300001a
	bl       UnitPanelsBusy           ; 0225D804 c8a8ffeb
	cmp      r0, #0                   ; 0225D808 000050e3
	moveq    r0, #1                   ; 0225D80C 0100a003
	popeq    {r4, pc}                 ; 0225D810 1080bd08
.loc_0225D814:
	mov      r0, #0                   ; 0225D814 0000a0e3
	pop      {r4, pc}                 ; 0225D818 1080bde8
	.word    0x0226086C          ; 0225D81C


Sub_0225D820::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225D820, 0x124 bytes
; calls: BattleFindUnitIndex, BattleCountLiving, Sub_02247A28, Memcpy_022427E8, Strlen_02247AEC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225D820 f84f2de9
	ldr      r1, [pc, #0x10c]         ; 0225D824 0c119fe5
	mov      sl, r0                   ; 0225D828 00a0a0e1
	ldrb     r0, [r1]                 ; 0225D82C 0000d1e5
	mov      r6, #0                   ; 0225D830 0060a0e3
	cmp      r0, #0                   ; 0225D834 000050e3
	bne      .loc_0225D918            ; 0225D838 3600001a
	ldr      r0, [pc, #0xf8]          ; 0225D83C f8009fe5
	mov      r7, r6                   ; 0225D840 0670a0e1
	ldr      r5, [pc, #0xf4]          ; 0225D844 f4509fe5
	mov      sb, r7                   ; 0225D848 0790a0e1
	sub      r4, r0, #0x1e            ; 0225D84C 1e4040e2
	mov      fp, #0x114               ; 0225D850 45bfa0e3
.loc_0225D854:
	mov      r1, r6                   ; 0225D854 0610a0e1
	and      r0, sb, #0xff            ; 0225D858 ff0009e2
	bl       BattleFindUnitIndex      ; 0225D85C 7ecbffeb
	movs     r8, r0                   ; 0225D860 0080b0e1
	bmi      .loc_0225D87C            ; 0225D864 0400004a
	smlabb   r0, r8, fp, r5           ; 0225D868 885b00e1
	ldr      r0, [r0, #0x34]          ; 0225D86C 340090e5
	cmp      r0, #0                   ; 0225D870 000050e3
	lsleq    r0, sb, #1               ; 0225D874 8900a001
	strheq   r6, [sl, r0]             ; 0225D878 b0608a01
.loc_0225D87C:
	lsl      r0, sb, #1               ; 0225D87C 8900a0e1
	ldrsh    r1, [sl, r0]             ; 0225D880 f0109ae1
	ldr      r0, [pc, #0xb0]          ; 0225D884 b0009fe5
	cmp      r1, r0                   ; 0225D888 000051e1
	bne      .loc_0225D8A0            ; 0225D88C 0300001a
	bl       BattleCountLiving        ; 0225D890 bfcaffeb
	cmp      r0, #1                   ; 0225D894 010050e3
	lsleq    r0, sb, #1               ; 0225D898 8900a001
	strheq   r6, [sl, r0]             ; 0225D89C b0608a01
.loc_0225D8A0:
	lsl      r1, sb, #1               ; 0225D8A0 8910a0e1
	ldrsh    r0, [sl, r1]             ; 0225D8A4 f1009ae1
	cmp      r0, r4                   ; 0225D8A8 040050e1
	strheq   r6, [sl, r1]             ; 0225D8AC b1608a01
	lsl      r0, sb, #1               ; 0225D8B0 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225D8B4 f0009ae1
	cmp      r0, #0                   ; 0225D8B8 000050e3
	ble      .loc_0225D8E0            ; 0225D8BC 070000da
	mov      r1, r6                   ; 0225D8C0 0610a0e1
	and      r0, sb, #0xff            ; 0225D8C4 ff0009e2
	bl       Sub_02247A28             ; 0225D8C8 56a8ffeb
	mov      r0, r8                   ; 0225D8CC 0800a0e1
	bl       Memcpy_022427E8          ; 0225D8D0 c493ffeb
	add      r0, r7, #1               ; 0225D8D4 010087e2
	lsl      r0, r0, #0x10            ; 0225D8D8 0008a0e1
	lsr      r7, r0, #0x10            ; 0225D8DC 2078a0e1
.loc_0225D8E0:
	add      r0, sb, #1               ; 0225D8E0 010089e2
	lsl      r0, r0, #0x10            ; 0225D8E4 0008a0e1
	lsr      sb, r0, #0x10            ; 0225D8E8 2098a0e1
	cmp      sb, #5                   ; 0225D8EC 050059e3
	blo      .loc_0225D854            ; 0225D8F0 d7ffff3a
	cmp      r7, #0                   ; 0225D8F4 000057e3
	beq      .loc_0225D904            ; 0225D8F8 0100000a
	mov      r0, #0x19                ; 0225D8FC 1900a0e3
	bl       SoundEffectPlay          ; 0225D900 33baf8eb
.loc_0225D904:
	ldr      r0, [pc, #0x2c]          ; 0225D904 2c009fe5
	ldrb     r1, [r0]                 ; 0225D908 0010d0e5
	add      r1, r1, #1               ; 0225D90C 011081e2
	strb     r1, [r0]                 ; 0225D910 0010c0e5
	b        .loc_0225D930            ; 0225D914 050000ea
.loc_0225D918:
	cmp      r0, #1                   ; 0225D918 010050e3
	bne      .loc_0225D930            ; 0225D91C 0300001a
	bl       Strlen_02247AEC          ; 0225D920 71a8ffeb
	cmp      r0, #0                   ; 0225D924 000050e3
	moveq    r0, #1                   ; 0225D928 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225D92C f88fbd08
.loc_0225D930:
	mov      r0, #0                   ; 0225D930 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225D934 f88fbde8
	.word    0x0226086C          ; 0225D938
	.word    0x0000272E          ; 0225D93C
	.word    0x0225FB7C          ; 0225D940


Sub_0225D944::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225D944, 0x1D8 bytes
; calls: BattleSignCreate, UnitShowNumber, BattleFindUnitIndex, UnitClampHpMp, BattleHpMpBarRetarget, BattleHpMpBarRetargetB, BattleDrawHpTextA, UnitNumbersBusy ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225D944 f84f2de9
	ldr      r1, [pc, #0x1bc]         ; 0225D948 bc119fe5
	mov      sl, r0                   ; 0225D94C 00a0a0e1
	ldrb     r0, [r1]                 ; 0225D950 0000d1e5
	mov      r6, #1                   ; 0225D954 0160a0e3
	mov      r5, #0                   ; 0225D958 0050a0e3
	cmp      r0, #0                   ; 0225D95C 000050e3
	bne      .loc_0225DAE0            ; 0225D960 5e00001a
	ldr      r0, [pc, #0x1a4]         ; 0225D964 a4019fe5
	mov      sb, r5                   ; 0225D968 0590a0e1
	sub      fp, r0, #0x2b            ; 0225D96C 2bb040e2
	sub      r4, r0, #0x2a            ; 0225D970 2a4040e2
.loc_0225D974:
	lsl      r0, sb, #1               ; 0225D974 8900a0e1
	ldrsh    r1, [sl, r0]             ; 0225D978 f0109ae1
	cmp      r1, r4                   ; 0225D97C 040051e1
	blt      .loc_0225D998            ; 0225D980 040000ba
	and      r0, sb, #0xff            ; 0225D984 ff0009e2
	mov      r2, r6                   ; 0225D988 0620a0e1
	mov      r3, r5                   ; 0225D98C 0530a0e1
	bl       BattleSignCreate         ; 0225D990 6f99ffeb
	b        .loc_0225DAB0            ; 0225D994 450000ea
.loc_0225D998:
	cmp      r1, #0                   ; 0225D998 000051e3
	beq      .loc_0225DAB0            ; 0225D99C 4300000a
	and      r0, sb, #0xff            ; 0225D9A0 ff0009e2
	mov      r2, r6                   ; 0225D9A4 0620a0e1
	bl       UnitShowNumber           ; 0225D9A8 28a6ffeb
	and      r0, sb, #0xff            ; 0225D9AC ff0009e2
	mov      r1, r5                   ; 0225D9B0 0510a0e1
	bl       BattleFindUnitIndex      ; 0225D9B4 28cbffeb
	cmp      r0, #0                   ; 0225D9B8 000050e3
	blt      .loc_0225DAB0            ; 0225D9BC 3b0000ba
	ldr      r1, [pc, #0x14c]         ; 0225D9C0 4c119fe5
	mov      r2, #0x114               ; 0225D9C4 452fa0e3
	smlabb   r8, r0, r2, r1           ; 0225D9C8 801208e1
	lsl      r1, sb, #1               ; 0225D9CC 8910a0e1
	ldrsh    r1, [sl, r1]             ; 0225D9D0 f1109ae1
	ldr      r2, [r8, #0x34]          ; 0225D9D4 342098e5
	sub      r1, r2, r1               ; 0225D9D8 011042e0
	str      r1, [r8, #0x34]          ; 0225D9DC 341088e5
	bl       UnitClampHpMp            ; 0225D9E0 41cdffeb
	lsl      r0, sb, #1               ; 0225D9E4 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225D9E8 f0009ae1
	cmp      r0, #0                   ; 0225D9EC 000050e3
	ldrshge  r0, [sl, #0xa]           ; 0225D9F0 fa00daa1
	cmpge    r0, #0                   ; 0225D9F4 000050a3
	bne      .loc_0225DA74            ; 0225D9F8 1d00001a
	ldr      r0, [pc, #0x114]         ; 0225D9FC 14019fe5
	ldrsh    r0, [r0, #2]             ; 0225DA00 f200d0e1
	bl       SkillGetRecord           ; 0225DA04 873bf9eb
	movs     r7, r0                   ; 0225DA08 0070b0e1
	beq      .loc_0225DA74            ; 0225DA0C 1800000a
	ldr      r1, [r7]                 ; 0225DA10 001097e5
	ldrsb    r0, [r8, #0xae]          ; 0225DA14 de0ad8e1
	ldrsb    r1, [r1, #4]             ; 0225DA18 d410d1e1
	cmp      r1, r0                   ; 0225DA1C 000051e1
	ldrsbne  r0, [r8, #0xaf]          ; 0225DA20 df0ad811
	cmpne    r1, r0                   ; 0225DA24 00005111
	bne      .loc_0225DA40            ; 0225DA28 0400001a
	ldr      r1, [pc, #0xdc]          ; 0225DA2C dc109fe5
	and      r0, sb, #0xff            ; 0225DA30 ff0009e2
	mov      r2, r6                   ; 0225DA34 0620a0e1
	mov      r3, r5                   ; 0225DA38 0530a0e1
	bl       BattleSignCreate         ; 0225DA3C 4499ffeb
.loc_0225DA40:
	ldr      r1, [r7]                 ; 0225DA40 001097e5
	ldrsb    r0, [r8, #0xb0]          ; 0225DA44 d00bd8e1
	ldrsb    r1, [r1, #4]             ; 0225DA48 d410d1e1
	cmp      r1, r0                   ; 0225DA4C 000051e1
	ldrsbne  r0, [r8, #0xb1]          ; 0225DA50 d10bd811
	cmpne    r1, r0                   ; 0225DA54 00005111
	bne      .loc_0225DA74            ; 0225DA58 0500001a
	ldr      r1, [pc, #0xac]          ; 0225DA5C ac109fe5
	and      r0, sb, #0xff            ; 0225DA60 ff0009e2
	add      r1, r1, #1               ; 0225DA64 011081e2
	mov      r2, r6                   ; 0225DA68 0620a0e1
	mov      r3, r5                   ; 0225DA6C 0530a0e1
	bl       BattleSignCreate         ; 0225DA70 3799ffeb
.loc_0225DA74:
	ldr      r0, [r8, #0x34]          ; 0225DA74 340098e5
	cmp      r0, #0                   ; 0225DA78 000050e3
	beq      .loc_0225DA8C            ; 0225DA7C 0200000a
	ldrb     r0, [r8, #0x74]          ; 0225DA80 7400d8e5
	cmp      r0, #3                   ; 0225DA84 030050e3
	strbeq   r5, [r8, #0x74]          ; 0225DA88 7450c805
.loc_0225DA8C:
	lsl      r0, sb, #1               ; 0225DA8C 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225DA90 f0009ae1
	cmp      r0, #0                   ; 0225DA94 000050e3
	ble      .loc_0225DAAC            ; 0225DA98 030000da
	cmp      r0, fp                   ; 0225DA9C 0b0050e1
	ldrble   r0, [r8, #0x74]          ; 0225DAA0 7400d8d5
	cmple    r0, #5                   ; 0225DAA4 050050d3
	strbeq   r5, [r8, #0x74]          ; 0225DAA8 7450c805
.loc_0225DAAC:
	bl       BattleHpMpBarRetarget    ; 0225DAAC e092ffeb
.loc_0225DAB0:
	add      r0, sb, #1               ; 0225DAB0 010089e2
	lsl      r0, r0, #0x10            ; 0225DAB4 0008a0e1
	asr      sb, r0, #0x10            ; 0225DAB8 4098a0e1
	cmp      sb, #5                   ; 0225DABC 050059e3
	blt      .loc_0225D974            ; 0225DAC0 abffffba
	bl       BattleHpMpBarRetargetB   ; 0225DAC4 34a8ffeb
	bl       BattleDrawHpTextA        ; 0225DAC8 5f78ffeb
	ldr      r0, [pc, #0x38]          ; 0225DACC 38009fe5
	ldrb     r1, [r0]                 ; 0225DAD0 0010d0e5
	add      r1, r1, #1               ; 0225DAD4 011081e2
	strb     r1, [r0]                 ; 0225DAD8 0010c0e5
	b        .loc_0225DB04            ; 0225DADC 080000ea
.loc_0225DAE0:
	cmp      r0, #1                   ; 0225DAE0 010050e3
	bne      .loc_0225DB04            ; 0225DAE4 0600001a
	bl       UnitNumbersBusy          ; 0225DAE8 e7a5ffeb
	cmp      r0, #0                   ; 0225DAEC 000050e3
	bne      .loc_0225DB04            ; 0225DAF0 0300001a
	bl       BattleSignsBusy          ; 0225DAF4 a799ffeb
	cmp      r0, #0                   ; 0225DAF8 000050e3
	moveq    r0, r6                   ; 0225DAFC 0600a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225DB00 f88fbd08
.loc_0225DB04:
	mov      r0, #0                   ; 0225DB04 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225DB08 f88fbde8
	.word    0x0226086C          ; 0225DB0C
	.word    0x0000273A          ; 0225DB10
	.word    0x0225FB7C          ; 0225DB14
	.word    0x0225FB32          ; 0225DB18


Sub_0225DB1C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225DB1C, 0xD4 bytes
; calls: UnitShowNumber, BattleFindUnitIndex, UnitClampHpMp, BattleHpMpBarRetarget, BattleHpMpBarRetargetB, BattleDrawHpTextA, UnitNumbersBusy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225DB1C f8432de9
	ldr      r1, [pc, #0xc0]          ; 0225DB20 c0109fe5
	mov      r8, r0                   ; 0225DB24 0080a0e1
	ldrb     r0, [r1]                 ; 0225DB28 0000d1e5
	cmp      r0, #0                   ; 0225DB2C 000050e3
	bne      .loc_0225DBC8            ; 0225DB30 2400001a
	mov      r7, #0                   ; 0225DB34 0070a0e3
	ldr      r4, [pc, #0xac]          ; 0225DB38 ac409fe5
	mov      r6, #1                   ; 0225DB3C 0160a0e3
	mov      r5, r7                   ; 0225DB40 0750a0e1
	mov      sb, #0x114               ; 0225DB44 459fa0e3
.loc_0225DB48:
	lsl      r0, r7, #1               ; 0225DB48 8700a0e1
	ldrsh    r1, [r8, r0]             ; 0225DB4C f01098e1
	cmp      r1, #0                   ; 0225DB50 000051e3
	beq      .loc_0225DB98            ; 0225DB54 0f00000a
	mov      r2, r6                   ; 0225DB58 0620a0e1
	and      r0, r7, #0xff            ; 0225DB5C ff0007e2
	bl       UnitShowNumber           ; 0225DB60 baa5ffeb
	mov      r1, r5                   ; 0225DB64 0510a0e1
	and      r0, r7, #0xff            ; 0225DB68 ff0007e2
	bl       BattleFindUnitIndex      ; 0225DB6C bacaffeb
	cmp      r0, #0                   ; 0225DB70 000050e3
	blt      .loc_0225DB98            ; 0225DB74 070000ba
	smlabb   r3, r0, sb, r4           ; 0225DB78 804903e1
	lsl      r1, r7, #1               ; 0225DB7C 8710a0e1
	ldrsh    r2, [r3, #0x3c]          ; 0225DB80 fc23d3e1
	ldrsh    r1, [r8, r1]             ; 0225DB84 f11098e1
	sub      r1, r2, r1               ; 0225DB88 011042e0
	strh     r1, [r3, #0x3c]          ; 0225DB8C bc13c3e1
	bl       UnitClampHpMp            ; 0225DB90 d5ccffeb
	bl       BattleHpMpBarRetarget    ; 0225DB94 a692ffeb
.loc_0225DB98:
	add      r0, r7, #1               ; 0225DB98 010087e2
	lsl      r0, r0, #0x10            ; 0225DB9C 0008a0e1
	asr      r7, r0, #0x10            ; 0225DBA0 4078a0e1
	cmp      r7, #5                   ; 0225DBA4 050057e3
	blt      .loc_0225DB48            ; 0225DBA8 e6ffffba
	bl       BattleHpMpBarRetargetB   ; 0225DBAC faa7ffeb
	bl       BattleDrawHpTextA        ; 0225DBB0 2578ffeb
	ldr      r0, [pc, #0x2c]          ; 0225DBB4 2c009fe5
	ldrb     r1, [r0]                 ; 0225DBB8 0010d0e5
	add      r1, r1, #1               ; 0225DBBC 011081e2
	strb     r1, [r0]                 ; 0225DBC0 0010c0e5
	b        .loc_0225DBE0            ; 0225DBC4 050000ea
.loc_0225DBC8:
	cmp      r0, #1                   ; 0225DBC8 010050e3
	bne      .loc_0225DBE0            ; 0225DBCC 0300001a
	bl       UnitNumbersBusy          ; 0225DBD0 ada5ffeb
	cmp      r0, #0                   ; 0225DBD4 000050e3
	moveq    r0, #1                   ; 0225DBD8 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225DBDC f883bd08
.loc_0225DBE0:
	mov      r0, #0                   ; 0225DBE0 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225DBE4 f883bde8
	.word    0x0226086C          ; 0225DBE8
	.word    0x0225FB7C          ; 0225DBEC


BattleStep14StatChangeB::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225DBF0, 0x32C bytes
; calls: BattleSignCreate, BattleFindUnitIndex, UnitClampHpMp, BattleSignsBusy
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225DBF0 f04f2de9
	sub      sp, sp, #0x14            ; 0225DBF4 14d04de2
	ldr      r1, [pc, #0x304]         ; 0225DBF8 04139fe5
	mov      sl, r0                   ; 0225DBFC 00a0a0e1
	ldrsh    r0, [r1, #2]             ; 0225DC00 f200d1e1
	mov      r5, #1                   ; 0225DC04 0150a0e3
	bl       SkillGetRecord           ; 0225DC08 063bf9eb
	ldr      r1, [pc, #0x2f4]         ; 0225DC0C f4129fe5
	mov      r7, r0                   ; 0225DC10 0070a0e1
	ldrb     r0, [r1]                 ; 0225DC14 0000d1e5
	cmp      r0, #0                   ; 0225DC18 000050e3
	bne      .loc_0225DEDC            ; 0225DC1C ae00001a
	ldr      r0, [pc, #0x2e4]         ; 0225DC20 e4029fe5
	ldr      r4, [pc, #0x2e4]         ; 0225DC24 e4429fe5
	sub      r0, r0, #1               ; 0225DC28 010040e2
	str      r0, [sp, #0x10]          ; 0225DC2C 10008de5
	ldr      r0, [pc, #0x2d4]         ; 0225DC30 d4029fe5
	mov      r8, #0                   ; 0225DC34 0080a0e3
	sub      r0, r0, #4               ; 0225DC38 040040e2
	str      r0, [sp, #0xc]           ; 0225DC3C 0c008de5
	ldr      r0, [pc, #0x2c4]         ; 0225DC40 c4029fe5
	sub      r0, r0, #5               ; 0225DC44 050040e2
	str      r0, [sp, #8]             ; 0225DC48 08008de5
	ldr      r0, [pc, #0x2b8]         ; 0225DC4C b8029fe5
	sub      r0, r0, #6               ; 0225DC50 060040e2
	str      r0, [sp, #4]             ; 0225DC54 04008de5
	ldr      r0, [pc, #0x2ac]         ; 0225DC58 ac029fe5
	sub      r0, r0, #7               ; 0225DC5C 070040e2
	str      r0, [sp]                 ; 0225DC60 00008de5
	ldr      r0, [pc, #0x2a0]         ; 0225DC64 a0029fe5
	sub      fp, r0, #0xc             ; 0225DC68 0cb040e2
.loc_0225DC6C:
	lsl      r0, r8, #1               ; 0225DC6C 8800a0e1
	ldrsh    r1, [sl, r0]             ; 0225DC70 f0109ae1
	cmp      r1, fp                   ; 0225DC74 0b0051e1
	blt      .loc_0225DC90            ; 0225DC78 040000ba
	and      r0, r8, #0xff            ; 0225DC7C ff0008e2
	mov      r2, r5                   ; 0225DC80 0520a0e1
	mov      r3, #0                   ; 0225DC84 0030a0e3
	bl       BattleSignCreate         ; 0225DC88 b198ffeb
	b        .loc_0225DEB4            ; 0225DC8C 880000ea
.loc_0225DC90:
	cmp      r1, #0                   ; 0225DC90 000051e3
	beq      .loc_0225DEB4            ; 0225DC94 8600000a
	and      r0, r8, #0xff            ; 0225DC98 ff0008e2
	mov      r1, #0                   ; 0225DC9C 0010a0e3
	bl       BattleFindUnitIndex      ; 0225DCA0 6dcaffeb
	movs     r6, r0                   ; 0225DCA4 0060b0e1
	bmi      .loc_0225DEB4            ; 0225DCA8 8100004a
	ldr      r0, [pc, #0x260]         ; 0225DCAC 60029fe5
	mov      r1, #0x114               ; 0225DCB0 451fa0e3
	mla      sb, r6, r1, r0           ; 0225DCB4 960129e0
	ldr      r0, [sb, #0x34]          ; 0225DCB8 340099e5
	cmp      r0, #0                   ; 0225DCBC 000050e3
	lsleq    r1, r8, #1               ; 0225DCC0 8810a001
	moveq    r0, #0                   ; 0225DCC4 0000a003
	strheq   r0, [sl, r1]             ; 0225DCC8 b1008a01
	ldrsh    r0, [sl, #0xa]           ; 0225DCCC fa00dae1
	cmp      r0, #0                   ; 0225DCD0 000050e3
	beq      .loc_0225DCEC            ; 0225DCD4 0400000a
	cmp      r0, #1                   ; 0225DCD8 010050e3
	beq      .loc_0225DD78            ; 0225DCDC 2500000a
	cmp      r0, #2                   ; 0225DCE0 020050e3
	beq      .loc_0225DE04            ; 0225DCE4 4600000a
	b        .loc_0225DEAC            ; 0225DCE8 6f0000ea
.loc_0225DCEC:
	lsl      r0, r8, #1               ; 0225DCEC 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225DCF0 f0009ae1
	bl       FloatFromS32             ; 0225DCF4 ed17f7eb
	mov      r1, r4                   ; 0225DCF8 0410a0e1
	bl       FloatDiv                 ; 0225DCFC 1a1cf7eb
	mov      r1, r0                   ; 0225DD00 0010a0e1
	ldr      r0, [sb, #0x84]          ; 0225DD04 840099e5
	bl       FloatMul                 ; 0225DD08 721af7eb
	mov      r1, r0                   ; 0225DD0C 0010a0e1
	ldr      r0, [sb, #0x84]          ; 0225DD10 840099e5
	bl       FloatAdd                 ; 0225DD14 e71af7eb
	str      r0, [sb, #0x84]          ; 0225DD18 840089e5
	cmp      r7, #0                   ; 0225DD1C 000057e3
	beq      .loc_0225DD3C            ; 0225DD20 0500000a
	ldrsh    r0, [sb, #0xa4]          ; 0225DD24 f40ad9e1
	cmp      r0, #0                   ; 0225DD28 000050e3
	ldreq    r0, [r7]                 ; 0225DD2C 00009705
	ldrbeq   r0, [r0, #0x10]          ; 0225DD30 1000d005
	addeq    r0, r0, #1               ; 0225DD34 01008002
	strheq   r0, [sb, #0xa4]          ; 0225DD38 b40ac901
.loc_0225DD3C:
	lsl      r0, r8, #1               ; 0225DD3C 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225DD40 f0009ae1
	cmp      r0, #0                   ; 0225DD44 000050e3
	ble      .loc_0225DD60            ; 0225DD48 040000da
	mov      r0, #0x11                ; 0225DD4C 1100a0e3
	bl       SoundEffectPlay          ; 0225DD50 1fb9f8eb
	and      r0, r8, #0xff            ; 0225DD54 ff0008e2
	ldr      r1, [sp]                 ; 0225DD58 00109de5
	b        .loc_0225DEA0            ; 0225DD5C 4f0000ea
.loc_0225DD60:
	bge      .loc_0225DEAC            ; 0225DD60 510000aa
	mov      r0, #0x12                ; 0225DD64 1200a0e3
	bl       SoundEffectPlay          ; 0225DD68 19b9f8eb
	and      r0, r8, #0xff            ; 0225DD6C ff0008e2
	ldr      r1, [sp, #4]             ; 0225DD70 04109de5
	b        .loc_0225DEA0            ; 0225DD74 490000ea
.loc_0225DD78:
	lsl      r0, r8, #1               ; 0225DD78 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225DD7C f0009ae1
	bl       FloatFromS32             ; 0225DD80 ca17f7eb
	mov      r1, r4                   ; 0225DD84 0410a0e1
	bl       FloatDiv                 ; 0225DD88 f71bf7eb
	mov      r1, r0                   ; 0225DD8C 0010a0e1
	ldr      r0, [sb, #0x88]          ; 0225DD90 880099e5
	bl       FloatMul                 ; 0225DD94 4f1af7eb
	mov      r1, r0                   ; 0225DD98 0010a0e1
	ldr      r0, [sb, #0x88]          ; 0225DD9C 880099e5
	bl       FloatAdd                 ; 0225DDA0 c41af7eb
	str      r0, [sb, #0x88]          ; 0225DDA4 880089e5
	cmp      r7, #0                   ; 0225DDA8 000057e3
	beq      .loc_0225DDC8            ; 0225DDAC 0500000a
	ldrsh    r0, [sb, #0xa6]          ; 0225DDB0 f60ad9e1
	cmp      r0, #0                   ; 0225DDB4 000050e3
	ldreq    r0, [r7]                 ; 0225DDB8 00009705
	ldrbeq   r0, [r0, #0x10]          ; 0225DDBC 1000d005
	addeq    r0, r0, #1               ; 0225DDC0 01008002
	strheq   r0, [sb, #0xa6]          ; 0225DDC4 b60ac901
.loc_0225DDC8:
	lsl      r0, r8, #1               ; 0225DDC8 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225DDCC f0009ae1
	cmp      r0, #0                   ; 0225DDD0 000050e3
	ble      .loc_0225DDEC            ; 0225DDD4 040000da
	mov      r0, #0x11                ; 0225DDD8 1100a0e3
	bl       SoundEffectPlay          ; 0225DDDC fcb8f8eb
	and      r0, r8, #0xff            ; 0225DDE0 ff0008e2
	ldr      r1, [sp, #8]             ; 0225DDE4 08109de5
	b        .loc_0225DEA0            ; 0225DDE8 2c0000ea
.loc_0225DDEC:
	bge      .loc_0225DEAC            ; 0225DDEC 2e0000aa
	mov      r0, #0x12                ; 0225DDF0 1200a0e3
	bl       SoundEffectPlay          ; 0225DDF4 f6b8f8eb
	and      r0, r8, #0xff            ; 0225DDF8 ff0008e2
	ldr      r1, [sp, #0xc]           ; 0225DDFC 0c109de5
	b        .loc_0225DEA0            ; 0225DE00 260000ea
.loc_0225DE04:
	lsl      r0, r8, #1               ; 0225DE04 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225DE08 f0009ae1
	cmp      r0, #0                   ; 0225DE0C 000050e3
	ldrne    r0, [pc, #0x100]         ; 0225DE10 00019f15
	strbne   r5, [r0]                 ; 0225DE14 0050c015
	lsl      r0, r8, #1               ; 0225DE18 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225DE1C f0009ae1
	bl       FloatFromS32             ; 0225DE20 a217f7eb
	mov      r1, r4                   ; 0225DE24 0410a0e1
	bl       FloatDiv                 ; 0225DE28 cf1bf7eb
	mov      r1, r0                   ; 0225DE2C 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 0225DE30 8c0099e5
	bl       FloatMul                 ; 0225DE34 271af7eb
	mov      r1, r0                   ; 0225DE38 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 0225DE3C 8c0099e5
	bl       FloatAdd                 ; 0225DE40 9c1af7eb
	str      r0, [sb, #0x8c]          ; 0225DE44 8c0089e5
	cmp      r7, #0                   ; 0225DE48 000057e3
	beq      .loc_0225DE68            ; 0225DE4C 0500000a
	ldrsh    r0, [sb, #0xa8]          ; 0225DE50 f80ad9e1
	cmp      r0, #0                   ; 0225DE54 000050e3
	ldreq    r0, [r7]                 ; 0225DE58 00009705
	ldrbeq   r0, [r0, #0x10]          ; 0225DE5C 1000d005
	addeq    r0, r0, #1               ; 0225DE60 01008002
	strheq   r0, [sb, #0xa8]          ; 0225DE64 b80ac901
.loc_0225DE68:
	lsl      r0, r8, #1               ; 0225DE68 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225DE6C f0009ae1
	cmp      r0, #0                   ; 0225DE70 000050e3
	ble      .loc_0225DE8C            ; 0225DE74 040000da
	mov      r0, #0x11                ; 0225DE78 1100a0e3
	bl       SoundEffectPlay          ; 0225DE7C d4b8f8eb
	and      r0, r8, #0xff            ; 0225DE80 ff0008e2
	ldr      r1, [sp, #0x10]          ; 0225DE84 10109de5
	b        .loc_0225DEA0            ; 0225DE88 040000ea
.loc_0225DE8C:
	bge      .loc_0225DEAC            ; 0225DE8C 060000aa
	mov      r0, #0x12                ; 0225DE90 1200a0e3
	bl       SoundEffectPlay          ; 0225DE94 ceb8f8eb
	ldr      r1, [pc, #0x6c]          ; 0225DE98 6c109fe5
	and      r0, r8, #0xff            ; 0225DE9C ff0008e2
.loc_0225DEA0:
	mov      r2, r5                   ; 0225DEA0 0520a0e1
	mov      r3, r5                   ; 0225DEA4 0530a0e1
	bl       BattleSignCreate         ; 0225DEA8 2998ffeb
.loc_0225DEAC:
	mov      r0, r6                   ; 0225DEAC 0600a0e1
	bl       UnitClampHpMp            ; 0225DEB0 0dccffeb
.loc_0225DEB4:
	add      r0, r8, #1               ; 0225DEB4 010088e2
	lsl      r0, r0, #0x10            ; 0225DEB8 0008a0e1
	asr      r8, r0, #0x10            ; 0225DEBC 4088a0e1
	cmp      r8, #5                   ; 0225DEC0 050058e3
	blt      .loc_0225DC6C            ; 0225DEC4 68ffffba
	ldr      r0, [pc, #0x38]          ; 0225DEC8 38009fe5
	ldrb     r1, [r0]                 ; 0225DECC 0010d0e5
	add      r1, r1, #1               ; 0225DED0 011081e2
	strb     r1, [r0]                 ; 0225DED4 0010c0e5
	b        .loc_0225DEF8            ; 0225DED8 060000ea
.loc_0225DEDC:
	cmp      r0, #1                   ; 0225DEDC 010050e3
	bne      .loc_0225DEF8            ; 0225DEE0 0400001a
	bl       BattleSignsBusy          ; 0225DEE4 ab98ffeb
	cmp      r0, #0                   ; 0225DEE8 000050e3
	addeq    sp, sp, #0x14            ; 0225DEEC 14d08d02
	moveq    r0, r5                   ; 0225DEF0 0500a001
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225DEF4 f08fbd08
.loc_0225DEF8:
	mov      r0, #0                   ; 0225DEF8 0000a0e3
	add      sp, sp, #0x14            ; 0225DEFC 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225DF00 f08fbde8
	.word    0x0225FB32          ; 0225DF04
	.word    0x0226086C          ; 0225DF08
	.word    0x0000271C          ; 0225DF0C
	.word    0x42C80000          ; 0225DF10
	.word    0x0225FB7C          ; 0225DF14
	.word    0x0226086D          ; 0225DF18


BattleStep15CounterB::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225DF1C, 0x114 bytes
; calls: BattleFindUnitIndex, BattleSignCreate, UnitClampHpMp, BattleSignsBusy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225DF1C f84f2de9
	ldr      r1, [pc, #0xf8]          ; 0225DF20 f8109fe5
	mov      sl, r0                   ; 0225DF24 00a0a0e1
	ldrb     r0, [r1]                 ; 0225DF28 0000d1e5
	cmp      r0, #0                   ; 0225DF2C 000050e3
	bne      .loc_0225E000            ; 0225DF30 3200001a
	ldr      r5, [pc, #0xe8]          ; 0225DF34 e8509fe5
	ldr      r7, [pc, #0xe8]          ; 0225DF38 e8709fe5
	ldr      r6, [pc, #0xe8]          ; 0225DF3C e8609fe5
	mov      sb, #0                   ; 0225DF40 0090a0e3
	add      r4, r5, #0x1f            ; 0225DF44 1f4085e2
	mov      fp, #0x114               ; 0225DF48 45bfa0e3
.loc_0225DF4C:
	lsl      r0, sb, #1               ; 0225DF4C 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225DF50 f0009ae1
	cmp      r0, #0                   ; 0225DF54 000050e3
	beq      .loc_0225DFD8            ; 0225DF58 1e00000a
	mov      r1, #0                   ; 0225DF5C 0010a0e3
	and      r0, sb, #0xff            ; 0225DF60 ff0009e2
	bl       BattleFindUnitIndex      ; 0225DF64 bcc9ffeb
	movs     r8, r0                   ; 0225DF68 0080b0e1
	bmi      .loc_0225DFD8            ; 0225DF6C 1900004a
	lsl      r0, sb, #1               ; 0225DF70 8900a0e1
	ldrsh    r1, [sl, r0]             ; 0225DF74 f0109ae1
	cmp      r1, r5                   ; 0225DF78 050051e1
	bne      .loc_0225DF90            ; 0225DF7C 0300001a
	smlabb   r0, r8, fp, r7           ; 0225DF80 887b00e1
	ldr      r0, [r0, #0x34]          ; 0225DF84 340090e5
	cmp      r0, #0                   ; 0225DF88 000050e3
	ble      .loc_0225DFD8            ; 0225DF8C 110000da
.loc_0225DF90:
	mov      r2, #1                   ; 0225DF90 0120a0e3
	and      r0, sb, #0xff            ; 0225DF94 ff0009e2
	mov      r3, #0                   ; 0225DF98 0030a0e3
	bl       BattleSignCreate         ; 0225DF9C ec97ffeb
	mov      r0, r8                   ; 0225DFA0 0800a0e1
	bl       UnitClampHpMp            ; 0225DFA4 d0cbffeb
	lsl      r0, sb, #1               ; 0225DFA8 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225DFAC f0009ae1
	cmp      r0, r4                   ; 0225DFB0 040050e1
	bne      .loc_0225DFD8            ; 0225DFB4 0700001a
	ldrsh    r0, [r6, #2]             ; 0225DFB8 f200d6e1
	bl       SkillGetRecord           ; 0225DFBC 193af9eb
	ldr      r1, [r0]                 ; 0225DFC0 001090e5
	mov      r0, #0x114               ; 0225DFC4 450fa0e3
	ldrb     r1, [r1, #0x10]          ; 0225DFC8 1010d1e5
	smlabb   r0, r8, r0, r7           ; 0225DFCC 887000e1
	add      r1, r1, #1               ; 0225DFD0 011081e2
	strb     r1, [r0, #0x79]          ; 0225DFD4 7910c0e5
.loc_0225DFD8:
	add      r0, sb, #1               ; 0225DFD8 010089e2
	lsl      r0, r0, #0x10            ; 0225DFDC 0008a0e1
	asr      sb, r0, #0x10            ; 0225DFE0 4098a0e1
	cmp      sb, #5                   ; 0225DFE4 050059e3
	blt      .loc_0225DF4C            ; 0225DFE8 d7ffffba
	ldr      r0, [pc, #0x2c]          ; 0225DFEC 2c009fe5
	ldrb     r1, [r0]                 ; 0225DFF0 0010d0e5
	add      r1, r1, #1               ; 0225DFF4 011081e2
	strb     r1, [r0]                 ; 0225DFF8 0010c0e5
	b        .loc_0225E018            ; 0225DFFC 050000ea
.loc_0225E000:
	cmp      r0, #1                   ; 0225E000 010050e3
	bne      .loc_0225E018            ; 0225E004 0300001a
	bl       BattleSignsBusy          ; 0225E008 6298ffeb
	cmp      r0, #0                   ; 0225E00C 000050e3
	moveq    r0, #1                   ; 0225E010 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E014 f88fbd08
.loc_0225E018:
	mov      r0, #0                   ; 0225E018 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E01C f88fbde8
	.word    0x0226086C          ; 0225E020
	.word    0x00002714          ; 0225E024
	.word    0x0225FB7C          ; 0225E028
	.word    0x0225FB32          ; 0225E02C


BattleStep16StatusB::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225E030, 0x300 bytes
; calls: BattleFindUnitIndex, BattleCountLiving, BattleSignCreate, BattleSub_02250E94, BattleHpMpBarRetarget, BattleHpMpBarRetargetB, BattleDrawHpTextA, BattleSignsBusy ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225E030 f04f2de9
	sub      sp, sp, #0x14            ; 0225E034 14d04de2
	ldr      r6, [pc, #0x2e0]         ; 0225E038 e0629fe5
	mov      sb, r0                   ; 0225E03C 0090a0e1
	ldrb     r0, [r6]                 ; 0225E040 0000d6e5
	mov      r5, #0                   ; 0225E044 0050a0e3
	mov      r4, #1                   ; 0225E048 0140a0e3
	cmp      r0, #0                   ; 0225E04C 000050e3
	bne      .loc_0225E294            ; 0225E050 8f00001a
	ldr      r0, [pc, #0x2c8]         ; 0225E054 c8029fe5
	mov      r6, r5                   ; 0225E058 0560a0e1
	sub      sl, r0, #0x1c            ; 0225E05C 1ca040e2
	rsb      fp, r0, #2               ; 0225E060 02b060e2
	sub      r0, r0, #0x1c            ; 0225E064 1c0040e2
	str      r0, [sp, #4]             ; 0225E068 04008de5
	ldr      r0, [pc, #0x2b0]         ; 0225E06C b0029fe5
	str      r6, [sp]                 ; 0225E070 00608de5
	sub      r0, r0, #2               ; 0225E074 020040e2
	str      r0, [sp, #0xc]           ; 0225E078 0c008de5
	ldr      r0, [pc, #0x2a0]         ; 0225E07C a0029fe5
	mov      r7, r6                   ; 0225E080 0670a0e1
	sub      r0, r0, #1               ; 0225E084 010040e2
	str      r0, [sp, #8]             ; 0225E088 08008de5
	ldr      r0, [pc, #0x294]         ; 0225E08C 94029fe5
	rsb      r0, r0, #9               ; 0225E090 090060e2
	str      r0, [sp, #0x10]          ; 0225E094 10008de5
.loc_0225E098:
	lsl      r0, r7, #1               ; 0225E098 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225E09C f00099e1
	cmp      r0, #0                   ; 0225E0A0 000050e3
	beq      .loc_0225E22C            ; 0225E0A4 6000000a
	and      r0, r7, #0xff            ; 0225E0A8 ff0007e2
	mov      r1, r5                   ; 0225E0AC 0510a0e1
	bl       BattleFindUnitIndex      ; 0225E0B0 69c9ffeb
	cmp      r0, #0                   ; 0225E0B4 000050e3
	blt      .loc_0225E22C            ; 0225E0B8 5b0000ba
	ldr      r1, [pc, #0x268]         ; 0225E0BC 68129fe5
	mov      r2, #0x114               ; 0225E0C0 452fa0e3
	mla      r8, r0, r2, r1           ; 0225E0C4 901228e0
	ldr      r0, [r8, #0x34]          ; 0225E0C8 340098e5
	cmp      r0, #0                   ; 0225E0CC 000050e3
	lsl      r0, r7, #1               ; 0225E0D0 8700a0e1
	ldrsh    r1, [sb, r0]             ; 0225E0D4 f01099e1
	beq      .loc_0225E208            ; 0225E0D8 4a00000a
	ldr      r0, [pc, #0x240]         ; 0225E0DC 40029fe5
	cmp      r1, r0                   ; 0225E0E0 000051e1
	bne      .loc_0225E0FC            ; 0225E0E4 0400001a
	bl       BattleCountLiving        ; 0225E0E8 a9c8ffeb
	cmp      r0, #1                   ; 0225E0EC 010050e3
	lsleq    r0, r7, #1               ; 0225E0F0 8700a001
	strheq   r5, [sb, r0]             ; 0225E0F4 b0508901
	beq      .loc_0225E22C            ; 0225E0F8 4b00000a
.loc_0225E0FC:
	lsl      r0, r7, #1               ; 0225E0FC 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225E100 f00099e1
	cmp      r0, sl                   ; 0225E104 0a0050e1
	strbeq   r4, [r8, #0x78]          ; 0225E108 7840c805
	lsl      r0, r7, #1               ; 0225E10C 8700a0e1
	ldrsh    r1, [sb, r0]             ; 0225E110 f01099e1
	add      r0, r1, fp               ; 0225E114 0b0081e0
	lsl      r0, r0, #0x10            ; 0225E118 0008a0e1
	asr      r0, r0, #0x10            ; 0225E11C 4008a0e1
	lsl      r0, r0, #0x10            ; 0225E120 0008a0e1
	lsr      r0, r0, #0x10            ; 0225E124 2008a0e1
	cmp      r0, #4                   ; 0225E128 040050e3
	bhi      .loc_0225E150            ; 0225E12C 0700008a
	and      r0, r7, #0xff            ; 0225E130 ff0007e2
	mov      r2, r4                   ; 0225E134 0420a0e1
	mov      r3, r4                   ; 0225E138 0430a0e1
	bl       BattleSignCreate         ; 0225E13C 8497ffeb
	lsl      r0, r7, #1               ; 0225E140 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225E144 f00099e1
	str      r0, [sp]                 ; 0225E148 00008de5
	b        .loc_0225E174            ; 0225E14C 080000ea
.loc_0225E150:
	ldr      r0, [sp, #4]             ; 0225E150 04009de5
	mov      r2, r4                   ; 0225E154 0420a0e1
	cmp      r1, r0                   ; 0225E158 000051e1
	and      r0, r7, #0xff            ; 0225E15C ff0007e2
	bne      .loc_0225E16C            ; 0225E160 0100001a
	mov      r3, r4                   ; 0225E164 0430a0e1
	b        .loc_0225E170            ; 0225E168 000000ea
.loc_0225E16C:
	mov      r3, r5                   ; 0225E16C 0530a0e1
.loc_0225E170:
	bl       BattleSignCreate         ; 0225E170 7797ffeb
.loc_0225E174:
	ldrsh    r0, [sb, #0xa]           ; 0225E174 fa00d9e1
	cmp      r0, #0                   ; 0225E178 000050e3
	blt      .loc_0225E1E4            ; 0225E17C 180000ba
	lsl      r0, r7, #1               ; 0225E180 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225E184 f00099e1
	ldr      r1, [sp, #8]             ; 0225E188 08109de5
	cmp      r0, r1                   ; 0225E18C 010050e1
	ldrne    r1, [sp, #0xc]           ; 0225E190 0c109d15
	cmpne    r0, r1                   ; 0225E194 01005011
	beq      .loc_0225E1BC            ; 0225E198 0700000a
	ldr      r1, [pc, #0x184]         ; 0225E19C 84119fe5
	add      r1, r0, r1               ; 0225E1A0 011080e0
	lsl      r1, r1, #0x10            ; 0225E1A4 0118a0e1
	asr      r1, r1, #0x10            ; 0225E1A8 4118a0e1
	lsl      r1, r1, #0x10            ; 0225E1AC 0118a0e1
	lsr      r1, r1, #0x10            ; 0225E1B0 2118a0e1
	cmp      r1, #1                   ; 0225E1B4 010051e3
	bhi      .loc_0225E1E4            ; 0225E1B8 0900008a
.loc_0225E1BC:
	bl       BattleSub_02250E94       ; 0225E1BC 34cbffeb
	ldrb     r1, [r8, #0x74]          ; 0225E1C0 7410d8e5
	cmp      r1, r0                   ; 0225E1C4 000051e1
	beq      .loc_0225E1E4            ; 0225E1C8 0500000a
	lsl      r0, r7, #1               ; 0225E1CC 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225E1D0 f00099e1
	bl       BattleSub_02250E94       ; 0225E1D4 2ecbffeb
	strb     r0, [r8, #0x74]          ; 0225E1D8 7400c8e5
	ldrsh    r0, [sb, #0xa]           ; 0225E1DC fa00d9e1
	strb     r0, [r8, #0x75]          ; 0225E1E0 7500c8e5
.loc_0225E1E4:
	lsl      r0, r7, #1               ; 0225E1E4 8700a0e1
	ldrsh    r1, [sb, r0]             ; 0225E1E8 f01099e1
	ldr      r0, [pc, #0x130]         ; 0225E1EC 30019fe5
	cmp      r1, r0                   ; 0225E1F0 000051e1
	add      r0, r6, #1               ; 0225E1F4 010086e2
	lsl      r0, r0, #0x10            ; 0225E1F8 0008a0e1
	streq    r5, [r8, #0x34]          ; 0225E1FC 34508805
	asr      r6, r0, #0x10            ; 0225E200 4068a0e1
	b        .loc_0225E22C            ; 0225E204 080000ea
.loc_0225E208:
	ldr      r0, [sp, #0x10]          ; 0225E208 10009de5
	cmp      r1, r0                   ; 0225E20C 000051e1
	bne      .loc_0225E22C            ; 0225E210 0500001a
	and      r0, r7, #0xff            ; 0225E214 ff0007e2
	mov      r2, r4                   ; 0225E218 0420a0e1
	mov      r3, r5                   ; 0225E21C 0530a0e1
	bl       BattleSignCreate         ; 0225E220 4b97ffeb
	mov      r0, #3                   ; 0225E224 0300a0e3
	strb     r0, [r8, #0x74]          ; 0225E228 7400c8e5
.loc_0225E22C:
	add      r7, r7, #1               ; 0225E22C 017087e2
	cmp      r7, #5                   ; 0225E230 050057e3
	blt      .loc_0225E098            ; 0225E234 97ffffba
	cmp      r6, #0                   ; 0225E238 000056e3
	beq      .loc_0225E274            ; 0225E23C 0c00000a
	ldr      r0, [sp]                 ; 0225E240 00009de5
	sub      r0, r0, #0x32c           ; 0225E244 cb0f40e2
	sub      r0, r0, #0x2400          ; 0225E248 090b40e2
	cmp      r0, #4                   ; 0225E24C 040050e3
	addls    pc, pc, r0, lsl #2       ; 0225E250 00f18f90
	b        .loc_0225E274            ; 0225E254 060000ea
.loc_0225E258:
	b        .loc_0225E26C            ; 0225E258 030000ea
.loc_0225E25C:
	b        .loc_0225E26C            ; 0225E25C 020000ea
.loc_0225E260:
	b        .loc_0225E26C            ; 0225E260 010000ea
.loc_0225E264:
	b        .loc_0225E26C            ; 0225E264 000000ea
.loc_0225E268:
	b        .loc_0225E26C            ; 0225E268 ffffffea
.loc_0225E26C:
	mov      r0, #0x12                ; 0225E26C 1200a0e3
	bl       SoundEffectPlay          ; 0225E270 d7b7f8eb
.loc_0225E274:
	bl       BattleHpMpBarRetarget    ; 0225E274 ee90ffeb
	bl       BattleHpMpBarRetargetB   ; 0225E278 47a6ffeb
	bl       BattleDrawHpTextA        ; 0225E27C 7276ffeb
	ldr      r0, [pc, #0x98]          ; 0225E280 98009fe5
	ldrb     r1, [r0]                 ; 0225E284 0010d0e5
	add      r1, r1, #1               ; 0225E288 011081e2
	strb     r1, [r0]                 ; 0225E28C 0010c0e5
	b        .loc_0225E314            ; 0225E290 1f0000ea
.loc_0225E294:
	cmp      r0, #1                   ; 0225E294 010050e3
	bne      .loc_0225E2B4            ; 0225E298 0500001a
	bl       BattleSignsBusy          ; 0225E29C bd97ffeb
	cmp      r0, #0                   ; 0225E2A0 000050e3
	bne      .loc_0225E314            ; 0225E2A4 1a00001a
	add      sp, sp, #0x14            ; 0225E2A8 14d08de2
	mov      r0, r4                   ; 0225E2AC 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E2B0 f08fbde8
.loc_0225E2B4:
	cmp      r0, #2                   ; 0225E2B4 020050e3
	bne      .loc_0225E2DC            ; 0225E2B8 0700001a
	bl       BattleSignsBusy          ; 0225E2BC b597ffeb
	cmp      r0, #0                   ; 0225E2C0 000050e3
	bne      .loc_0225E314            ; 0225E2C4 1200001a
	bl       BattleSub_022420F8       ; 0225E2C8 8a8fffeb
.loc_0225E2CC:
	ldrb     r0, [r6]                 ; 0225E2CC 0000d6e5
	add      r0, r0, #1               ; 0225E2D0 010080e2
	strb     r0, [r6]                 ; 0225E2D4 0000c6e5
	b        .loc_0225E314            ; 0225E2D8 0d0000ea
.loc_0225E2DC:
	cmp      r0, #3                   ; 0225E2DC 030050e3
	bne      .loc_0225E2F8            ; 0225E2E0 0400001a
	bl       TurnPlatesMoving         ; 0225E2E4 9b8fffeb
	cmp      r0, #0                   ; 0225E2E8 000050e3
	bne      .loc_0225E314            ; 0225E2EC 0800001a
	bl       BattleSub_022501B0       ; 0225E2F0 aec7ffeb
	b        .loc_0225E2CC            ; 0225E2F4 f4ffffea
.loc_0225E2F8:
	cmp      r0, #4                   ; 0225E2F8 040050e3
	bne      .loc_0225E314            ; 0225E2FC 0400001a
	bl       TurnPlatesMoving         ; 0225E300 948fffeb
	cmp      r0, #0                   ; 0225E304 000050e3
	addeq    sp, sp, #0x14            ; 0225E308 14d08d02
	moveq    r0, r4                   ; 0225E30C 0400a001
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E310 f08fbd08
.loc_0225E314:
	mov      r0, #0                   ; 0225E314 0000a0e3
	add      sp, sp, #0x14            ; 0225E318 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E31C f08fbde8
	.word    0x0226086C          ; 0225E320
	.word    0x0000272E          ; 0225E324
	.word    0xFFFFD8D1          ; 0225E328
	.word    0x0225FB7C          ; 0225E32C


BattleStep17CureB::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225E330, 0x70 bytes
; calls: BattleFindUnitIndex, BattleHpMpBarRetarget, BattleDrawHpTextA, BattleHpMpBarRetargetB
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225E330 f0412de9
	mov      r6, #0                   ; 0225E334 0060a0e3
	ldr      r4, [pc, #0x5c]          ; 0225E338 5c409fe5
	mov      r7, r0                   ; 0225E33C 0070a0e1
	mov      r5, r6                   ; 0225E340 0650a0e1
	mov      r8, #0x114               ; 0225E344 458fa0e3
.loc_0225E348:
	mov      r1, r5                   ; 0225E348 0510a0e1
	and      r0, r6, #0xff            ; 0225E34C ff0006e2
	bl       BattleFindUnitIndex      ; 0225E350 c1c8ffeb
	cmp      r0, #0                   ; 0225E354 000050e3
	blt      .loc_0225E374            ; 0225E358 050000ba
	lsl      r1, r6, #1               ; 0225E35C 8610a0e1
	ldrsh    r1, [r7, r1]             ; 0225E360 f11097e1
	cmp      r1, #0                   ; 0225E364 000051e3
	beq      .loc_0225E374            ; 0225E368 0100000a
	smlabb   r0, r0, r8, r4           ; 0225E36C 804800e1
	strb     r5, [r0, #0x74]          ; 0225E370 7450c0e5
.loc_0225E374:
	add      r0, r6, #1               ; 0225E374 010086e2
	lsl      r0, r0, #0x10            ; 0225E378 0008a0e1
	asr      r6, r0, #0x10            ; 0225E37C 4068a0e1
	cmp      r6, #5                   ; 0225E380 050056e3
	blt      .loc_0225E348            ; 0225E384 efffffba
	bl       BattleHpMpBarRetarget    ; 0225E388 a990ffeb
	bl       BattleDrawHpTextA        ; 0225E38C 2e76ffeb
	bl       BattleHpMpBarRetargetB   ; 0225E390 01a6ffeb
	mov      r0, #1                   ; 0225E394 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0225E398 f081bde8
	.word    0x0225FB7C          ; 0225E39C


BattleStep18DeathsB::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225E3A0, 0x108 bytes
; calls: BattleFindUnitIndex, BattleSub_02242084, TurnPlatesMoving, BattleSub_02250280
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225E3A0 f84f2de9
	ldr      r4, [pc, #0xf0]          ; 0225E3A4 f0409fe5
	ldrb     r0, [r4]                 ; 0225E3A8 0000d4e5
	cmp      r0, #0                   ; 0225E3AC 000050e3
	bne      .loc_0225E454            ; 0225E3B0 2700001a
	ldr      r5, [pc, #0xe4]          ; 0225E3B4 e4509fe5
	mov      sb, #0                   ; 0225E3B8 0090a0e3
	ldr      r8, [pc, #0xe0]          ; 0225E3BC e0809fe5
	strh     sb, [r5]                 ; 0225E3C0 b090c5e1
	mov      r7, #3                   ; 0225E3C4 0370a0e3
	mov      r6, #0x1e                ; 0225E3C8 1e60a0e3
	mov      fp, sb                   ; 0225E3CC 09b0a0e1
	mov      r4, #0x114               ; 0225E3D0 454fa0e3
.loc_0225E3D4:
	mov      r1, fp                   ; 0225E3D4 0b10a0e1
	and      r0, sb, #0xff            ; 0225E3D8 ff0009e2
	bl       BattleFindUnitIndex      ; 0225E3DC 9ec8ffeb
	cmp      r0, #0                   ; 0225E3E0 000050e3
	mlage    sl, r0, r4, r8           ; 0225E3E4 90842aa0
	ldrge    r0, [sl, #0x34]          ; 0225E3E8 34009aa5
	cmpge    r0, #0                   ; 0225E3EC 000050a3
	bne      .loc_0225E418            ; 0225E3F0 0800001a
	ldrb     r0, [sl, #0x74]          ; 0225E3F4 7400dae5
	cmp      r0, #3                   ; 0225E3F8 030050e3
	beq      .loc_0225E418            ; 0225E3FC 0500000a
	mov      r0, sl                   ; 0225E400 0a00a0e1
	bl       BattleSub_02242084       ; 0225E404 1e8fffeb
	mov      r0, #0xc                 ; 0225E408 0c00a0e3
	strb     r7, [sl, #0x74]          ; 0225E40C 7470cae5
	strh     r6, [r5]                 ; 0225E410 b060c5e1
	bl       SoundEffectPlay          ; 0225E414 6eb7f8eb
.loc_0225E418:
	add      r0, sb, #1               ; 0225E418 010089e2
	lsl      r0, r0, #0x10            ; 0225E41C 0008a0e1
	asr      sb, r0, #0x10            ; 0225E420 4098a0e1
	cmp      sb, #5                   ; 0225E424 050059e3
	blt      .loc_0225E3D4            ; 0225E428 e9ffffba
	ldr      r0, [pc, #0x6c]          ; 0225E42C 6c009fe5
	ldrsh    r0, [r0]                 ; 0225E430 f000d0e1
	cmp      r0, #0                   ; 0225E434 000050e3
	moveq    r0, #1                   ; 0225E438 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E43C f88fbd08
	ldr      r0, [pc, #0x54]          ; 0225E440 54009fe5
	ldrb     r1, [r0]                 ; 0225E444 0010d0e5
	add      r1, r1, #1               ; 0225E448 011081e2
	strb     r1, [r0]                 ; 0225E44C 0010c0e5
	b        .loc_0225E494            ; 0225E450 0f0000ea
.loc_0225E454:
	cmp      r0, #1                   ; 0225E454 010050e3
	bne      .loc_0225E47C            ; 0225E458 0700001a
	bl       TurnPlatesMoving         ; 0225E45C 3d8fffeb
	cmp      r0, #0                   ; 0225E460 000050e3
	bne      .loc_0225E494            ; 0225E464 0a00001a
	bl       BattleSub_02250280       ; 0225E468 84c7ffeb
	ldrb     r0, [r4]                 ; 0225E46C 0000d4e5
	add      r0, r0, #1               ; 0225E470 010080e2
	strb     r0, [r4]                 ; 0225E474 0000c4e5
	b        .loc_0225E494            ; 0225E478 050000ea
.loc_0225E47C:
	cmp      r0, #2                   ; 0225E47C 020050e3
	bne      .loc_0225E494            ; 0225E480 0300001a
	bl       TurnPlatesMoving         ; 0225E484 338fffeb
	cmp      r0, #0                   ; 0225E488 000050e3
	moveq    r0, #1                   ; 0225E48C 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E490 f88fbd08
.loc_0225E494:
	mov      r0, #0                   ; 0225E494 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E498 f88fbde8
	.word    0x0226086C          ; 0225E49C
	.word    0x02260872          ; 0225E4A0
	.word    0x0225FB7C          ; 0225E4A4


BattleStep19KnockBack::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225E4A8, 0x1A8 bytes
; calls: BattleRandom, BattleSub_022479F4, UnitPanelsBusy, BattleSub_0223C0D0, BattleSub_0223BFF8, BattleSub_0223BC00, BattleHpMpBarRetarget, BattleHpMpBarRetargetB
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0225E4A8 78402de9
	sub      sp, sp, #4               ; 0225E4AC 04d04de2
	ldr      r1, [pc, #0x18c]         ; 0225E4B0 8c119fe5
	mov      r6, r0                   ; 0225E4B4 0060a0e1
	ldrb     r0, [r1]                 ; 0225E4B8 0000d1e5
	cmp      r0, #0                   ; 0225E4BC 000050e3
	bne      .loc_0225E600            ; 0225E4C0 4e00001a
	ldrsh    r0, [r6, #8]             ; 0225E4C4 f800d6e1
	cmp      r0, #0                   ; 0225E4C8 000050e3
	ldrsheq  r0, [r6, #6]             ; 0225E4CC f600d601
	cmpeq    r0, #0                   ; 0225E4D0 00005003
	ldrsheq  r0, [r6, #4]             ; 0225E4D4 f400d601
	cmpeq    r0, #0                   ; 0225E4D8 00005003
	ldrsheq  r0, [r6]                 ; 0225E4DC f000d601
	cmpeq    r0, #0                   ; 0225E4E0 00005003
	ldrsheq  r0, [r6, #2]             ; 0225E4E4 f200d601
	cmpeq    r0, #0                   ; 0225E4E8 00005003
	addeq    sp, sp, #4               ; 0225E4EC 04d08d02
	moveq    r0, #1                   ; 0225E4F0 0100a003
	popeq    {r3, r4, r5, r6, pc}     ; 0225E4F4 7880bd08
	mvn      r0, #0                   ; 0225E4F8 0000e0e3
	strb     r0, [sp, #2]             ; 0225E4FC 0200cde5
	ldrsb    r0, [sp, #2]             ; 0225E500 d200dde1
	mov      r5, #0                   ; 0225E504 0050a0e3
	mov      r4, r5                   ; 0225E508 0540a0e1
	strb     r0, [sp, #1]             ; 0225E50C 0100cde5
	strb     r0, [sp]                 ; 0225E510 0000cde5
.loc_0225E514:
	lsl      r0, r4, #1               ; 0225E514 8400a0e1
	ldrsh    r0, [r6, r0]             ; 0225E518 f00096e1
	cmp      r0, #0                   ; 0225E51C 000050e3
	beq      .loc_0225E5D8            ; 0225E520 2c00000a
	ldr      r3, [pc, #0x11c]         ; 0225E524 1c319fe5
	mov      ip, #0                   ; 0225E528 00c0a0e3
	add      r2, sp, #0               ; 0225E52C 00208de2
	mov      r1, #0x114               ; 0225E530 451fa0e3
.loc_0225E534:
	smlabb   r0, ip, r1, r3           ; 0225E534 8c3100e1
	ldrsb    r0, [r0, #0x6e]          ; 0225E538 de06d0e1
	cmp      r0, #0x10                ; 0225E53C 100050e3
	addge    r0, r5, #1               ; 0225E540 010085a2
	lslge    r0, r0, #0x10            ; 0225E544 0008a0a1
	strbge   ip, [r2, r5]             ; 0225E548 05c0c2a7
	asrge    r5, r0, #0x10            ; 0225E54C 4058a0a1
	add      r0, ip, #1               ; 0225E550 01008ce2
	lsl      r0, r0, #0x10            ; 0225E554 0008a0e1
	asr      ip, r0, #0x10            ; 0225E558 40c8a0e1
	cmp      ip, #6                   ; 0225E55C 06005ce3
	blt      .loc_0225E534            ; 0225E560 f3ffffba
	cmp      r5, #0                   ; 0225E564 000055e3
	beq      .loc_0225E5A0            ; 0225E568 0c00000a
	bl       BattleRandom             ; 0225E56C a5c5ffeb
	mov      r1, r5                   ; 0225E570 0510a0e1
	bl       MathSdivSoft             ; 0225E574 7b16f7eb
	lsl      r0, r1, #0x10            ; 0225E578 0108a0e1
	add      r1, sp, #0               ; 0225E57C 00108de2
	asr      r0, r0, #0x10            ; 0225E580 4008a0e1
	ldrsb    r2, [r1, r0]             ; 0225E584 d02091e1
	ldr      r1, [pc, #0xb8]          ; 0225E588 b8109fe5
	mov      r0, #0x114               ; 0225E58C 450fa0e3
	mla      r0, r2, r0, r1           ; 0225E590 921020e0
	ldrsb    r1, [r0, #0x6e]          ; 0225E594 de16d0e1
	mov      r0, r4                   ; 0225E598 0400a0e1
	b        .loc_0225E5D4            ; 0225E59C 0c0000ea
.loc_0225E5A0:
	bl       BattleRandom             ; 0225E5A0 98c5ffeb
	ldr      r2, [pc, #0xa0]          ; 0225E5A4 a0209fe5
	mov      r3, #3                   ; 0225E5A8 0330a0e3
	smull    r1, ip, r2, r0           ; 0225E5AC 9210cce0
	add      ip, ip, r0, lsr #31      ; 0225E5B0 a0cf8ce0
	smull    r1, r2, r3, ip           ; 0225E5B4 931cc2e0
	sub      ip, r0, r1               ; 0225E5B8 01c040e0
	lsl      r0, ip, #0x10            ; 0225E5BC 0c08a0e1
	asr      r0, r0, #0x10            ; 0225E5C0 4008a0e1
	add      r0, r0, #0x10            ; 0225E5C4 100080e2
	lsl      r1, r0, #0x10            ; 0225E5C8 0018a0e1
	mov      r0, r4                   ; 0225E5CC 0400a0e1
	asr      r1, r1, #0x10            ; 0225E5D0 4118a0e1
.loc_0225E5D4:
	bl       BattleSub_022479F4       ; 0225E5D4 06a5ffeb
.loc_0225E5D8:
	add      r0, r4, #1               ; 0225E5D8 010084e2
	lsl      r0, r0, #0x10            ; 0225E5DC 0008a0e1
	asr      r4, r0, #0x10            ; 0225E5E0 4048a0e1
	cmp      r4, #5                   ; 0225E5E4 050054e3
	blt      .loc_0225E514            ; 0225E5E8 c9ffffba
	ldr      r0, [pc, #0x50]          ; 0225E5EC 50009fe5
	ldrb     r1, [r0]                 ; 0225E5F0 0010d0e5
	add      r1, r1, #1               ; 0225E5F4 011081e2
	strb     r1, [r0]                 ; 0225E5F8 0010c0e5
	b        .loc_0225E638            ; 0225E5FC 0d0000ea
.loc_0225E600:
	cmp      r0, #1                   ; 0225E600 010050e3
	bne      .loc_0225E638            ; 0225E604 0b00001a
	bl       UnitPanelsBusy           ; 0225E608 47a5ffeb
	cmp      r0, #0                   ; 0225E60C 000050e3
	bne      .loc_0225E638            ; 0225E610 0800001a
	bl       BattleSub_0223C0D0       ; 0225E614 ad76ffeb
	bl       BattleSub_0223BFF8       ; 0225E618 7676ffeb
	mov      r0, #0                   ; 0225E61C 0000a0e3
	bl       BattleSub_0223BC00       ; 0225E620 7675ffeb
	bl       BattleHpMpBarRetarget    ; 0225E624 0290ffeb
	bl       BattleHpMpBarRetargetB   ; 0225E628 5ba5ffeb
	add      sp, sp, #4               ; 0225E62C 04d08de2
	mov      r0, #1                   ; 0225E630 0100a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0225E634 7880bde8
.loc_0225E638:
	mov      r0, #0                   ; 0225E638 0000a0e3
	add      sp, sp, #4               ; 0225E63C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0225E640 7880bde8
	.word    0x0226086C          ; 0225E644
	.word    0x0225FB7C          ; 0225E648
	.word    0x55555556          ; 0225E64C


BattleStep1aAddHp::
; Uses multiply instructions
; arm at 0x0225E650, 0x38 bytes
; calls: UnitClampHpMp
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225E650 08402de9
	ldrsh    r3, [r0]                 ; 0225E654 f030d0e1
	mov      r1, #0x114               ; 0225E658 451fa0e3
	ldrsh    r2, [r0, #2]             ; 0225E65C f220d0e1
	smulbb   ip, r3, r1               ; 0225E660 83016ce1
	ldr      lr, [pc, #0x18]          ; 0225E664 18e09fe5
	mov      r0, r3                   ; 0225E668 0300a0e1
	ldr      r1, [lr, ip]             ; 0225E66C 0c109ee7
	add      r1, r1, r2               ; 0225E670 021081e0
	str      r1, [lr, ip]             ; 0225E674 0c108ee7
	bl       UnitClampHpMp            ; 0225E678 1bcaffeb
	mov      r0, #1                   ; 0225E67C 0100a0e3
	pop      {r3, pc}                 ; 0225E680 0880bde8
	.word    0x0225FBB0          ; 0225E684


BattleStep1bAddMp::
; Uses multiply instructions
; arm at 0x0225E688, 0x38 bytes
; calls: UnitClampHpMp
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225E688 08402de9
	ldrsh    r3, [r0]                 ; 0225E68C f030d0e1
	mov      r1, #0x114               ; 0225E690 451fa0e3
	ldrsh    r2, [r0, #2]             ; 0225E694 f220d0e1
	smulbb   ip, r3, r1               ; 0225E698 83016ce1
	ldr      lr, [pc, #0x18]          ; 0225E69C 18e09fe5
	mov      r0, r3                   ; 0225E6A0 0300a0e1
	ldrsh    r1, [lr, ip]             ; 0225E6A4 fc109ee1
	add      r1, r1, r2               ; 0225E6A8 021081e0
	strh     r1, [lr, ip]             ; 0225E6AC bc108ee1
	bl       UnitClampHpMp            ; 0225E6B0 0dcaffeb
	mov      r0, #1                   ; 0225E6B4 0100a0e3
	pop      {r3, pc}                 ; 0225E6B8 0880bde8
	.word    0x0225FBB8          ; 0225E6BC


BattleStep1cUseItem::
; Leaf function (calls nothing)
; arm at 0x0225E6C0, 0x18 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225E6C0 08402de9
	ldrsh    r0, [r0]                 ; 0225E6C4 f000d0e1
	mvn      r1, #0                   ; 0225E6C8 0010e0e3
	bl       InventoryAddItem         ; 0225E6CC 553bf9eb
	mov      r0, #1                   ; 0225E6D0 0100a0e3
	pop      {r3, pc}                 ; 0225E6D4 0880bde8


BattleStep1dRefreshBars::
; General logic (not yet identified)
; arm at 0x0225E6D8, 0x18 bytes
; calls: BattleHpMpBarRetarget, BattleDrawHpTextA, BattleHpMpBarRetargetB
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225E6D8 08402de9
	bl       BattleHpMpBarRetarget    ; 0225E6DC d48fffeb
	bl       BattleDrawHpTextA        ; 0225E6E0 5975ffeb
	bl       BattleHpMpBarRetargetB   ; 0225E6E4 2ca5ffeb
	mov      r0, #1                   ; 0225E6E8 0100a0e3
	pop      {r3, pc}                 ; 0225E6EC 0880bde8


BattleStep1eUpdateTurns::
; Contains a loop
; arm at 0x0225E6F0, 0x138 bytes
; calls: TurnGetCurrentUnit, BattleSub_02250108, TurnOrderBuild, BattleSub_02250070, TurnNext, TurnGetPredictedUnit, BattleSub_022420F8, TurnPlatesMoving ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225E6F0 38402de9
	sub      sp, sp, #0x40            ; 0225E6F4 40d04de2
	ldrsh    r0, [r0]                 ; 0225E6F8 f000d0e1
	ldr      r4, [pc, #0x11c]         ; 0225E6FC 1c419fe5
	cmp      r0, #0                   ; 0225E700 000050e3
	ldrne    r0, [pc, #0x118]         ; 0225E704 18019f15
	ldrbne   r1, [r0]                 ; 0225E708 0010d015
	addne    r1, r1, #1               ; 0225E70C 01108112
	strbne   r1, [r0]                 ; 0225E710 0010c015
	ldrb     r0, [r4]                 ; 0225E714 0000d4e5
	cmp      r0, #0                   ; 0225E718 000050e3
	bne      .loc_0225E7D0            ; 0225E71C 2b00001a
	ldr      r0, [pc, #0xfc]          ; 0225E720 fc009fe5
	ldrb     r0, [r0]                 ; 0225E724 0000d0e5
	cmp      r0, #0                   ; 0225E728 000050e3
	bne      .loc_0225E744            ; 0225E72C 0400001a
	bl       TurnGetCurrentUnit       ; 0225E730 7f8fffeb
	mov      r1, r0                   ; 0225E734 0010a0e1
	add      r0, sp, #0x20            ; 0225E738 20008de2
	bl       BattleSub_02250108       ; 0225E73C 71c6ffeb
	b        .loc_0225E774            ; 0225E740 0b0000ea
.loc_0225E744:
	bl       TurnOrderBuild           ; 0225E744 87c5ffeb
	bl       TurnGetCurrentUnit       ; 0225E748 798fffeb
	bl       BattleSub_02250070       ; 0225E74C 47c6ffeb
	str      r0, [sp, #0x20]          ; 0225E750 20008de5
	mov      r5, #0                   ; 0225E754 0050a0e3
	add      r4, sp, #0x20            ; 0225E758 20408de2
.loc_0225E75C:
	bl       TurnNext                 ; 0225E75C 30c6ffeb
	add      r1, r4, r5, lsl #2       ; 0225E760 051184e0
	add      r5, r5, #1               ; 0225E764 015085e2
	str      r0, [r1, #4]             ; 0225E768 040081e5
	cmp      r5, #6                   ; 0225E76C 060055e3
	blt      .loc_0225E75C            ; 0225E770 f9ffffba
.loc_0225E774:
	add      r4, sp, #0               ; 0225E774 00408de2
	mov      r0, r4                   ; 0225E778 0400a0e1
	bl       TurnGetPredictedUnit     ; 0225E77C 728fffeb
	mov      r3, #0                   ; 0225E780 0030a0e3
	mov      r5, r3                   ; 0225E784 0350a0e1
	add      r2, sp, #0x20            ; 0225E788 20208de2
.loc_0225E78C:
	ldr      r1, [r2, r5, lsl #2]     ; 0225E78C 051192e7
	ldr      r0, [r4, r5, lsl #2]     ; 0225E790 050194e7
	add      r5, r5, #1               ; 0225E794 015085e2
	cmp      r1, r0                   ; 0225E798 000051e1
	addne    r3, r3, #1               ; 0225E79C 01308312
	cmp      r5, #5                   ; 0225E7A0 050055e3
	blt      .loc_0225E78C            ; 0225E7A4 f8ffffba
	cmp      r3, #0                   ; 0225E7A8 000053e3
	addeq    sp, sp, #0x40            ; 0225E7AC 40d08d02
	moveq    r0, #1                   ; 0225E7B0 0100a003
	popeq    {r3, r4, r5, pc}         ; 0225E7B4 3880bd08
	bl       BattleSub_022420F8       ; 0225E7B8 4e8effeb
	ldr      r0, [pc, #0x5c]          ; 0225E7BC 5c009fe5
	ldrb     r1, [r0]                 ; 0225E7C0 0010d0e5
	add      r1, r1, #1               ; 0225E7C4 011081e2
	strb     r1, [r0]                 ; 0225E7C8 0010c0e5
	b        .loc_0225E814            ; 0225E7CC 100000ea
.loc_0225E7D0:
	cmp      r0, #1                   ; 0225E7D0 010050e3
	bne      .loc_0225E7F8            ; 0225E7D4 0700001a
	bl       TurnPlatesMoving         ; 0225E7D8 5e8effeb
	cmp      r0, #0                   ; 0225E7DC 000050e3
	bne      .loc_0225E814            ; 0225E7E0 0b00001a
	bl       BattleSub_022501B0       ; 0225E7E4 71c6ffeb
	ldrb     r0, [r4]                 ; 0225E7E8 0000d4e5
	add      r0, r0, #1               ; 0225E7EC 010080e2
	strb     r0, [r4]                 ; 0225E7F0 0000c4e5
	b        .loc_0225E814            ; 0225E7F4 060000ea
.loc_0225E7F8:
	cmp      r0, #2                   ; 0225E7F8 020050e3
	bne      .loc_0225E814            ; 0225E7FC 0400001a
	bl       TurnPlatesMoving         ; 0225E800 548effeb
	cmp      r0, #0                   ; 0225E804 000050e3
	addeq    sp, sp, #0x40            ; 0225E808 40d08d02
	moveq    r0, #1                   ; 0225E80C 0100a003
	popeq    {r3, r4, r5, pc}         ; 0225E810 3880bd08
.loc_0225E814:
	mov      r0, #0                   ; 0225E814 0000a0e3
	add      sp, sp, #0x40            ; 0225E818 40d08de2
	pop      {r3, r4, r5, pc}         ; 0225E81C 3880bde8
	.word    0x0226086C          ; 0225E820
	.word    0x0226086D          ; 0225E824


BattleStep1fWaitFrames::
; Leaf function (calls nothing)
; arm at 0x0225E828, 0x60 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0x50]          ; 0225E828 50109fe5
	ldrb     r2, [r1]                 ; 0225E82C 0020d1e5
	cmp      r2, #0                   ; 0225E830 000052e3
	bne      .loc_0225E850            ; 0225E834 0500001a
	ldrsh    r3, [r0]                 ; 0225E838 f030d0e1
	ldr      r0, [pc, #0x40]          ; 0225E83C 40009fe5
	add      r2, r2, #1               ; 0225E840 012082e2
	strh     r3, [r0]                 ; 0225E844 b030c0e1
	strb     r2, [r1]                 ; 0225E848 0020c1e5
	b        .loc_0225E878            ; 0225E84C 090000ea
.loc_0225E850:
	cmp      r2, #1                   ; 0225E850 010052e3
	bne      .loc_0225E878            ; 0225E854 0700001a
	ldr      r0, [pc, #0x24]          ; 0225E858 24009fe5
	ldrsh    r1, [r0]                 ; 0225E85C f010d0e1
	sub      r1, r1, #1               ; 0225E860 011041e2
	strh     r1, [r0]                 ; 0225E864 b010c0e1
	ldrsh    r0, [r0]                 ; 0225E868 f000d0e1
	cmp      r0, #0                   ; 0225E86C 000050e3
	moveq    r0, #1                   ; 0225E870 0100a003
	bxeq     lr                       ; 0225E874 1eff2f01
.loc_0225E878:
	mov      r0, #0                   ; 0225E878 0000a0e3
	bx       lr                       ; 0225E87C 1eff2fe1
	.word    0x0226086C          ; 0225E880
	.word    0x02260872          ; 0225E884


Sub_0225E888::
; General logic (not yet identified)
; arm at 0x0225E888, 0x70 bytes
; calls: Sub_022424D0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225E888 10402de9
	ldr      r4, [pc, #0x5c]          ; 0225E88C 5c409fe5
	ldrb     r0, [r4]                 ; 0225E890 0000d4e5
	cmp      r0, #0                   ; 0225E894 000050e3
	bne      .loc_0225E8C0            ; 0225E898 0800001a
	mov      r0, #0                   ; 0225E89C 0000a0e3
	bl       Sub_022424D0             ; 0225E8A0 0a8fffeb
	ldrb     r1, [r4]                 ; 0225E8A4 0010d4e5
	ldr      r0, [pc, #0x44]          ; 0225E8A8 44009fe5
	mov      r2, #0xc                 ; 0225E8AC 0c20a0e3
	add      r1, r1, #1               ; 0225E8B0 011081e2
	strh     r2, [r0]                 ; 0225E8B4 b020c0e1
	strb     r1, [r4]                 ; 0225E8B8 0010c4e5
	b        .loc_0225E8E8            ; 0225E8BC 090000ea
.loc_0225E8C0:
	cmp      r0, #1                   ; 0225E8C0 010050e3
	bne      .loc_0225E8E8            ; 0225E8C4 0700001a
	ldr      r0, [pc, #0x24]          ; 0225E8C8 24009fe5
	ldrsh    r1, [r0]                 ; 0225E8CC f010d0e1
	sub      r1, r1, #1               ; 0225E8D0 011041e2
	strh     r1, [r0]                 ; 0225E8D4 b010c0e1
	ldrsh    r0, [r0]                 ; 0225E8D8 f000d0e1
	cmp      r0, #0                   ; 0225E8DC 000050e3
	moveq    r0, #1                   ; 0225E8E0 0100a003
	popeq    {r4, pc}                 ; 0225E8E4 1080bd08
.loc_0225E8E8:
	mov      r0, #0                   ; 0225E8E8 0000a0e3
	pop      {r4, pc}                 ; 0225E8EC 1080bde8
	.word    0x0226086C          ; 0225E8F0
	.word    0x02260872          ; 0225E8F4


Sub_0225E8F8::
; Uses multiply instructions
; arm at 0x0225E8F8, 0x74 bytes
; calls: Sub_02244638, Sub_0224476C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225E8F8 10402de9
	ldr      r4, [pc, #0x60]          ; 0225E8FC 60409fe5
	ldrb     r1, [r4]                 ; 0225E900 0010d4e5
	cmp      r1, #0                   ; 0225E904 000051e3
	bne      .loc_0225E944            ; 0225E908 0d00001a
	ldrsh    r2, [r0]                 ; 0225E90C f020d0e1
	mov      r0, #0x114               ; 0225E910 450fa0e3
	ldr      r1, [pc, #0x4c]          ; 0225E914 4c109fe5
	smulbb   r0, r2, r0               ; 0225E918 820060e1
	ldrsb    r0, [r1, r0]             ; 0225E91C d00091e1
	mov      r2, #1                   ; 0225E920 0120a0e3
	lsl      r0, r2, r0               ; 0225E924 1200a0e1
	and      r0, r0, #0xff            ; 0225E928 ff0000e2
	mov      r1, r0                   ; 0225E92C 0010a0e1
	bl       Sub_02244638             ; 0225E930 4097ffeb
	ldrb     r0, [r4]                 ; 0225E934 0000d4e5
	add      r0, r0, #1               ; 0225E938 010080e2
	strb     r0, [r4]                 ; 0225E93C 0000c4e5
	b        .loc_0225E95C            ; 0225E940 050000ea
.loc_0225E944:
	cmp      r1, #1                   ; 0225E944 010051e3
	bne      .loc_0225E95C            ; 0225E948 0300001a
	bl       Sub_0224476C             ; 0225E94C 8697ffeb
	cmp      r0, #0                   ; 0225E950 000050e3
	movne    r0, #1                   ; 0225E954 0100a013
	popne    {r4, pc}                 ; 0225E958 1080bd18
.loc_0225E95C:
	mov      r0, #0                   ; 0225E95C 0000a0e3
	pop      {r4, pc}                 ; 0225E960 1080bde8
	.word    0x0226086C          ; 0225E964
	.word    0x0225FBEA          ; 0225E968


Sub_0225E96C::
; Uses multiply instructions
; arm at 0x0225E96C, 0xBC bytes
; calls: Sub_0224513C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225E96C 10402de9
	ldr      r4, [pc, #0xa4]          ; 0225E970 a4409fe5
	ldrb     r1, [r4]                 ; 0225E974 0010d4e5
	cmp      r1, #0                   ; 0225E978 000051e3
	bne      .loc_0225E9C0            ; 0225E97C 0f00001a
	ldrsh    r2, [r0]                 ; 0225E980 f020d0e1
	mov      r0, #0x114               ; 0225E984 450fa0e3
	ldr      r1, [pc, #0x90]          ; 0225E988 90109fe5
	smulbb   r0, r2, r0               ; 0225E98C 820060e1
	ldrsb    r0, [r1, r0]             ; 0225E990 d00091e1
	mov      r1, #1                   ; 0225E994 0110a0e3
	lsl      r0, r1, r0               ; 0225E998 1100a0e1
	and      r0, r0, #0xff            ; 0225E99C ff0000e2
	bl       Sub_0224513C             ; 0225E9A0 e599ffeb
	ldrb     r1, [r4]                 ; 0225E9A4 0010d4e5
	ldr      r0, [pc, #0x74]          ; 0225E9A8 74009fe5
	mov      r2, #0x24                ; 0225E9AC 2420a0e3
	add      r1, r1, #1               ; 0225E9B0 011081e2
	strh     r2, [r0]                 ; 0225E9B4 b020c0e1
	strb     r1, [r4]                 ; 0225E9B8 0010c4e5
	b        .loc_0225EA14            ; 0225E9BC 140000ea
.loc_0225E9C0:
	cmp      r1, #1                   ; 0225E9C0 010051e3
	bne      .loc_0225EA14            ; 0225E9C4 1200001a
	ldr      r1, [pc, #0x54]          ; 0225E9C8 54109fe5
	ldrsh    r2, [r1]                 ; 0225E9CC f020d1e1
	sub      r2, r2, #1               ; 0225E9D0 012042e2
	strh     r2, [r1]                 ; 0225E9D4 b020c1e1
	ldrsh    r1, [r1]                 ; 0225E9D8 f010d1e1
	cmp      r1, #0                   ; 0225E9DC 000051e3
	bne      .loc_0225EA14            ; 0225E9E0 0b00001a
	ldrsh    r2, [r0]                 ; 0225E9E4 f020d0e1
	mov      r0, #0x114               ; 0225E9E8 450fa0e3
	ldr      r1, [pc, #0x2c]          ; 0225E9EC 2c109fe5
	smulbb   r0, r2, r0               ; 0225E9F0 820060e1
	ldrsb    r0, [r1, r0]             ; 0225E9F4 d00091e1
	mov      r4, #1                   ; 0225E9F8 0140a0e3
	mov      r1, #0                   ; 0225E9FC 0010a0e3
	lsl      r0, r4, r0               ; 0225EA00 1400a0e1
	and      r0, r0, #0xff            ; 0225EA04 ff0000e2
	bl       Sub_0224513C             ; 0225EA08 cb99ffeb
	mov      r0, r4                   ; 0225EA0C 0400a0e1
	pop      {r4, pc}                 ; 0225EA10 1080bde8
.loc_0225EA14:
	mov      r0, #0                   ; 0225EA14 0000a0e3
	pop      {r4, pc}                 ; 0225EA18 1080bde8
	.word    0x0226086C          ; 0225EA1C
	.word    0x0225FBEA          ; 0225EA20
	.word    0x02260872          ; 0225EA24


Sub_0225EA28::
; General logic (not yet identified)
; arm at 0x0225EA28, 0x48 bytes
; calls: Sub_022444F8, Sub_0224478C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225EA28 10402de9
	ldr      r0, [pc, #0x38]          ; 0225EA2C 38009fe5
	ldrb     r0, [r0]                 ; 0225EA30 0000d0e5
	cmp      r0, #0                   ; 0225EA34 000050e3
	bne      .loc_0225EA64            ; 0225EA38 0900001a
	mov      r0, #0                   ; 0225EA3C 0000a0e3
	bl       Sub_022444F8             ; 0225EA40 ac96ffeb
	tst      r0, #7                   ; 0225EA44 070010e3
	bne      .loc_0225EA64            ; 0225EA48 0500001a
	mov      r4, #1                   ; 0225EA4C 0140a0e3
	mov      r1, r4                   ; 0225EA50 0410a0e1
	mov      r0, #0x20                ; 0225EA54 2000a0e3
	bl       Sub_0224478C             ; 0225EA58 4b97ffeb
	mov      r0, r4                   ; 0225EA5C 0400a0e1
	pop      {r4, pc}                 ; 0225EA60 1080bde8
.loc_0225EA64:
	mov      r0, #0                   ; 0225EA64 0000a0e3
	pop      {r4, pc}                 ; 0225EA68 1080bde8
	.word    0x0226086C          ; 0225EA6C


Sub_0225EA70::
; General logic (not yet identified)
; arm at 0x0225EA70, 0x18 bytes
; calls: Sub_0224478C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EA70 08402de9
	mov      r0, #0x20                ; 0225EA74 2000a0e3
	mov      r1, #0                   ; 0225EA78 0010a0e3
	bl       Sub_0224478C             ; 0225EA7C 4297ffeb
	mov      r0, #1                   ; 0225EA80 0100a0e3
	pop      {r3, pc}                 ; 0225EA84 0880bde8


BattleStep25End::
; General logic (not yet identified)
; arm at 0x0225EA88, 0x18 bytes
; calls: BattleSub_0224451C, BattleDrawHpTextA
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EA88 08402de9
	mov      r0, #0                   ; 0225EA8C 0000a0e3
	bl       BattleSub_0224451C       ; 0225EA90 a196ffeb
	bl       BattleDrawHpTextA        ; 0225EA94 6c74ffeb
	mov      r0, #1                   ; 0225EA98 0100a0e3
	pop      {r3, pc}                 ; 0225EA9C 0880bde8


UnitSub_0225EAA0::
; Leaf function (calls nothing)
; arm at 0x0225EAA0, 0x5C bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225EAA0 10402de9
	ldr      r1, [pc, #0x4c]          ; 0225EAA4 4c109fe5
	mov      r4, r0                   ; 0225EAA8 0040a0e1
	ldr      r1, [r1]                 ; 0225EAAC 001091e5
	add      r0, r1, #0xf00           ; 0225EAB0 0f0c81e2
	ldrsh    r0, [r0, #0xb0]          ; 0225EAB4 f00bd0e1
	cmp      r0, #2                   ; 0225EAB8 020050e3
	bne      .loc_0225EAD4            ; 0225EABC 0400001a
	add      r0, r1, #0x398           ; 0225EAC0 e60f81e2
	add      r2, r0, #0xc00           ; 0225EAC4 032b80e2
	mov      r0, #0                   ; 0225EAC8 0000a0e3
	mov      r1, #5                   ; 0225EACC 0510a0e3
	bl       Memset_020CA784          ; 0225EAD0 2baff9eb
.loc_0225EAD4:
	ldr      r1, [pc, #0x1c]          ; 0225EAD4 1c109fe5
	mov      r2, #1                   ; 0225EAD8 0120a0e3
	ldr      r0, [r1]                 ; 0225EADC 000091e5
	add      r0, r0, #0xf00           ; 0225EAE0 0f0c80e2
	strh     r2, [r0, #0xb0]          ; 0225EAE4 b02bc0e1
	ldr      r0, [r1]                 ; 0225EAE8 000091e5
	add      r0, r0, #0xf00           ; 0225EAEC 0f0c80e2
	strh     r4, [r0, #0xb2]          ; 0225EAF0 b24bc0e1
	pop      {r4, pc}                 ; 0225EAF4 1080bde8
	.word    0x0225F900          ; 0225EAF8


Sub_0225EAFC::
; Leaf function (calls nothing)
; arm at 0x0225EAFC, 0x24 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0225EAFC 18009fe5
	ldr      r0, [r0]                 ; 0225EB00 000090e5
	add      r0, r0, #0xf00           ; 0225EB04 0f0c80e2
	ldrsh    r1, [r0, #0xb0]          ; 0225EB08 f01bd0e1
	cmp      r1, #2                   ; 0225EB0C 020051e3
	moveq    r1, #3                   ; 0225EB10 0310a003
	strheq   r1, [r0, #0xb0]          ; 0225EB14 b01bc001
	bx       lr                       ; 0225EB18 1eff2fe1
	.word    0x0225F900          ; 0225EB1C


BattleSub_0225EB20::
; Leaf function (calls nothing)
; arm at 0x0225EB20, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x24]          ; 0225EB20 24309fe5
	mov      r0, #0                   ; 0225EB24 0000a0e3
	ldr      r2, [r3]                 ; 0225EB28 002093e5
	; func pointer
	ldr      ip, [pc, #0x1c]          ; 0225EB2C 1cc09fe5
	add      r2, r2, #0xf00           ; 0225EB30 0f2c82e2
	strh     r0, [r2, #0xb0]          ; 0225EB34 b00bc2e1
	ldr      r2, [r3]                 ; 0225EB38 002093e5
	mov      r1, #5                   ; 0225EB3C 0510a0e3
	add      r2, r2, #0x398           ; 0225EB40 e62f82e2
	add      r2, r2, #0xc00           ; 0225EB44 032b82e2
	bx       ip                       ; 0225EB48 1cff2fe1
	.word    0x0225F900          ; 0225EB4C
	.word    0x020CA784          ; 0225EB50


BattleSub_0225EB54::
; Leaf function (calls nothing)
; arm at 0x0225EB54, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225EB54 38402de9
	ldr      r4, [pc, #0x28]          ; 0225EB58 28409fe5
	mov      r5, #0                   ; 0225EB5C 0050a0e3
	ldr      r1, [r4]                 ; 0225EB60 001094e5
	mov      r0, r5                   ; 0225EB64 0500a0e1
	add      r1, r1, #0x398           ; 0225EB68 e61f81e2
	add      r2, r1, #0xc00           ; 0225EB6C 032b81e2
	mov      r1, #5                   ; 0225EB70 0510a0e3
	bl       Sub_020CA888             ; 0225EB74 43aff9eb
	ldr      r0, [r4]                 ; 0225EB78 000094e5
	add      r0, r0, #0xf00           ; 0225EB7C 0f0c80e2
	strh     r5, [r0, #0xb0]          ; 0225EB80 b05bc0e1
	pop      {r3, r4, r5, pc}         ; 0225EB84 3880bde8
	.word    0x0225F900          ; 0225EB88


BattleSub_0225EB8C::
; Leaf function (calls nothing)
; arm at 0x0225EB8C, 0x14 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EB8C 08402de9
	bl       SpeciesGetInfo           ; 0225EB90 1037f9eb
	ldr      r0, [r0]                 ; 0225EB94 000090e5
	ldrsh    r0, [r0, #0x14]          ; 0225EB98 f401d0e1
	pop      {r3, pc}                 ; 0225EB9C 0880bde8


BattleSub_0225EBA0::
; Leaf function (calls nothing)
; arm at 0x0225EBA0, 0x58 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0x34                ; 0225EBA0 340050e3
	blt      .loc_0225EBB4            ; 0225EBA4 020000ba
	cmp      r0, #0x39                ; 0225EBA8 390050e3
	ldrle    r0, [pc, #0x38]          ; 0225EBAC 38009fd5
	bxle     lr                       ; 0225EBB0 1eff2fd1
.loc_0225EBB4:
	cmp      r0, #0x3a                ; 0225EBB4 3a0050e3
	blt      .loc_0225EBC8            ; 0225EBB8 020000ba
	cmp      r0, #0x3f                ; 0225EBBC 3f0050e3
	ldrle    r0, [pc, #0x28]          ; 0225EBC0 28009fd5
	bxle     lr                       ; 0225EBC4 1eff2fd1
.loc_0225EBC8:
	cmp      r0, #0x40                ; 0225EBC8 400050e3
	blt      .loc_0225EBDC            ; 0225EBCC 020000ba
	cmp      r0, #0x45                ; 0225EBD0 450050e3
	ldrle    r0, [pc, #0x18]          ; 0225EBD4 18009fd5
	bxle     lr                       ; 0225EBD8 1eff2fd1
.loc_0225EBDC:
	cmp      r0, #0x46                ; 0225EBDC 460050e3
	ldreq    r0, [pc, #4]             ; 0225EBE0 04009f05
	mvnne    r0, #0                   ; 0225EBE4 0000e013
	bx       lr                       ; 0225EBE8 1eff2fe1
	.word    0x00000711          ; 0225EBEC
	.word    0x00000712          ; 0225EBF0
	.word    0x00000714          ; 0225EBF4


BattleSub_0225EBF8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225EBF8, 0x248 bytes
; calls: BattleListPlayers, BattleSub_0225EB8C, BattleSub_0225EBA0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225EBF8 f84f2de9
	sub      sp, sp, #0x38            ; 0225EBFC 38d04de2
	ldr      r5, [pc, #0x230]         ; 0225EC00 30529fe5
	mov      r6, #0                   ; 0225EC04 0060a0e3
	ldr      r1, [r5]                 ; 0225EC08 001095e5
	add      r0, r1, #0xf00           ; 0225EC0C 0f0c81e2
	ldrsh    r0, [r0, #0xb0]          ; 0225EC10 f00bd0e1
	cmp      r0, #0                   ; 0225EC14 000050e3
	addeq    sp, sp, #0x38            ; 0225EC18 38d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225EC1C f88fbd08
	cmp      r0, #1                   ; 0225EC20 010050e3
	bne      .loc_0225EDF8            ; 0225EC24 7300001a
	add      r0, sp, #0xc             ; 0225EC28 0c008de2
	bl       BattleListPlayers        ; 0225EC2C 3cc7ffeb
	mov      r8, r6                   ; 0225EC30 0680a0e1
	ldr      fp, [pc, #0x200]         ; 0225EC34 00b29fe5
	mov      sb, r8                   ; 0225EC38 0890a0e1
	add      r7, sp, #0x14            ; 0225EC3C 14708de2
	mvn      r4, #0                   ; 0225EC40 0040e0e3
.loc_0225EC44:
	add      r0, sp, #0xc             ; 0225EC44 0c008de2
	ldrsb    r1, [r0, sb]             ; 0225EC48 d91090e1
	add      sl, r0, sb               ; 0225EC4C 09a080e0
	cmp      r1, #0                   ; 0225EC50 000051e3
	movge    r0, #0x114               ; 0225EC54 450fa0a3
	mlage    r0, r1, r0, fp           ; 0225EC58 91b020a0
	ldrge    r1, [r0, #0x34]          ; 0225EC5C 341090a5
	cmpge    r1, #0                   ; 0225EC60 000051a3
	ble      .loc_0225ED0C            ; 0225EC64 280000da
	ldrsb    r2, [sl, #1]             ; 0225EC68 d120dae1
	cmp      r2, #0                   ; 0225EC6C 000052e3
	movge    r1, #0x114               ; 0225EC70 451fa0a3
	mlage    r1, r2, r1, fp           ; 0225EC74 92b121a0
	ldrge    r1, [r1, #0x34]          ; 0225EC78 341091a5
	cmpge    r1, #0                   ; 0225EC7C 000051a3
	ble      .loc_0225ED0C            ; 0225EC80 210000da
	ldrsh    r0, [r0, #0x28]          ; 0225EC84 f802d0e1
	bl       BattleSub_0225EB8C       ; 0225EC88 bfffffeb
	bl       BattleSub_0225EBA0       ; 0225EC8C c3ffffeb
	str      r0, [sp, #8]             ; 0225EC90 08008de5
	cmp      r0, r4                   ; 0225EC94 040050e1
	beq      .loc_0225ED0C            ; 0225EC98 1b00000a
	ldr      r0, [r5]                 ; 0225EC9C 000095e5
	add      r1, sb, #1               ; 0225ECA0 011089e2
	add      r0, r0, #0xf00           ; 0225ECA4 0f0c80e2
	ldrsh    r0, [r0, #0xb2]          ; 0225ECA8 f20bd0e1
	cmp      r0, #0                   ; 0225ECAC 000050e3
	mov      r0, #0x30                ; 0225ECB0 3000a0e3
	mul      r0, r1, r0               ; 0225ECB4 910000e0
	mov      r1, #0x14                ; 0225ECB8 1410a0e3
	str      r0, [sp]                 ; 0225ECBC 00008de5
	bne      .loc_0225ECCC            ; 0225ECC0 0100001a
	mov      r0, #0x68                ; 0225ECC4 6800a0e3
	b        .loc_0225ECD0            ; 0225ECC8 000000ea
.loc_0225ECCC:
	mov      r0, #0x10                ; 0225ECCC 1000a0e3
.loc_0225ECD0:
	str      r0, [sp, #4]             ; 0225ECD0 04008de5
	mov      r0, r7                   ; 0225ECD4 0700a0e1
	mov      r2, r6                   ; 0225ECD8 0620a0e1
	mov      r3, r6                   ; 0225ECDC 0630a0e1
	bl       Sub_020CA7AC             ; 0225ECE0 b1aef9eb
	stm      sp, {r6, r7}             ; 0225ECE4 c0008de8
	ldr      r0, [r5]                 ; 0225ECE8 000095e5
	ldr      r1, [sp, #8]             ; 0225ECEC 08109de5
	add      r0, r0, #0x398           ; 0225ECF0 e60f80e2
	add      r0, r0, #0xc00           ; 0225ECF4 030b80e2
	mov      r2, r6                   ; 0225ECF8 0620a0e1
	add      r0, r0, r8, lsl #2       ; 0225ECFC 080180e0
	mov      r3, #0xf                 ; 0225ED00 0f30a0e3
	bl       Sub_020CA7D4             ; 0225ED04 b2aef9eb
	add      r8, r8, #1               ; 0225ED08 018088e2
.loc_0225ED0C:
	ldrsb    r1, [sl, #1]             ; 0225ED0C d110dae1
	cmp      r1, #0                   ; 0225ED10 000051e3
	movge    r0, #0x114               ; 0225ED14 450fa0a3
	mlage    r0, r1, r0, fp           ; 0225ED18 91b020a0
	ldrge    r1, [r0, #0x34]          ; 0225ED1C 341090a5
	cmpge    r1, #0                   ; 0225ED20 000051a3
	ble      .loc_0225EDCC            ; 0225ED24 280000da
	ldrsb    r2, [sl]                 ; 0225ED28 d020dae1
	cmp      r2, #0                   ; 0225ED2C 000052e3
	movge    r1, #0x114               ; 0225ED30 451fa0a3
	mlage    r1, r2, r1, fp           ; 0225ED34 92b121a0
	ldrge    r1, [r1, #0x34]          ; 0225ED38 341091a5
	cmpge    r1, #0                   ; 0225ED3C 000051a3
	ble      .loc_0225EDCC            ; 0225ED40 210000da
	ldrsh    r0, [r0, #0x28]          ; 0225ED44 f802d0e1
	bl       BattleSub_0225EB8C       ; 0225ED48 8fffffeb
	bl       BattleSub_0225EBA0       ; 0225ED4C 93ffffeb
	mov      sl, r0                   ; 0225ED50 00a0a0e1
	cmp      sl, r4                   ; 0225ED54 04005ae1
	beq      .loc_0225EDCC            ; 0225ED58 1b00000a
	ldr      r0, [r5]                 ; 0225ED5C 000095e5
	mov      r1, #0x14                ; 0225ED60 1410a0e3
	add      r0, r0, #0xf00           ; 0225ED64 0f0c80e2
	ldrsh    r0, [r0, #0xb2]          ; 0225ED68 f20bd0e1
	mov      r3, #1                   ; 0225ED6C 0130a0e3
	cmp      r0, #0                   ; 0225ED70 000050e3
	mov      r0, #0x30                ; 0225ED74 3000a0e3
	mul      r0, sb, r0               ; 0225ED78 990000e0
	add      r0, r0, #0x40            ; 0225ED7C 400080e2
	str      r0, [sp]                 ; 0225ED80 00008de5
	bne      .loc_0225ED90            ; 0225ED84 0100001a
	mov      r0, #0xa8                ; 0225ED88 a800a0e3
	b        .loc_0225ED94            ; 0225ED8C 000000ea
.loc_0225ED90:
	mov      r0, #0x50                ; 0225ED90 5000a0e3
.loc_0225ED94:
	str      r0, [sp, #4]             ; 0225ED94 04008de5
	mov      r0, r7                   ; 0225ED98 0700a0e1
	mov      r2, r6                   ; 0225ED9C 0620a0e1
	bl       Sub_020CA7AC             ; 0225EDA0 81aef9eb
	stm      sp, {r6, r7}             ; 0225EDA4 c0008de8
	ldr      r0, [r5]                 ; 0225EDA8 000095e5
	mov      r1, sl                   ; 0225EDAC 0a10a0e1
	add      r0, r0, #0x398           ; 0225EDB0 e60f80e2
	add      r0, r0, #0xc00           ; 0225EDB4 030b80e2
	mov      r2, r6                   ; 0225EDB8 0620a0e1
	add      r0, r0, r8, lsl #2       ; 0225EDBC 080180e0
	mov      r3, #0xf                 ; 0225EDC0 0f30a0e3
	bl       Sub_020CA7D4             ; 0225EDC4 82aef9eb
	add      r8, r8, #1               ; 0225EDC8 018088e2
.loc_0225EDCC:
	add      sb, sb, #1               ; 0225EDCC 019089e2
	cmp      sb, #4                   ; 0225EDD0 040059e3
	blt      .loc_0225EC44            ; 0225EDD4 9affffba
	ldr      r0, [pc, #0x58]          ; 0225EDD8 58009fe5
	add      sp, sp, #0x38            ; 0225EDDC 38d08de2
	ldr      r0, [r0]                 ; 0225EDE0 000090e5
	add      r0, r0, #0xf00           ; 0225EDE4 0f0c80e2
	ldrsh    r1, [r0, #0xb0]          ; 0225EDE8 f01bd0e1
	add      r1, r1, #1               ; 0225EDEC 011081e2
	strh     r1, [r0, #0xb0]          ; 0225EDF0 b01bc0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225EDF4 f88fbde8
.loc_0225EDF8:
	cmp      r0, #2                   ; 0225EDF8 020050e3
	addeq    sp, sp, #0x38            ; 0225EDFC 38d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225EE00 f88fbd08
	cmp      r0, #3                   ; 0225EE04 030050e3
	addne    sp, sp, #0x38            ; 0225EE08 38d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225EE0C f88fbd18
	add      r1, r1, #0x398           ; 0225EE10 e61f81e2
	add      r2, r1, #0xc00           ; 0225EE14 032b81e2
	mov      r0, r6                   ; 0225EE18 0600a0e1
	mov      r1, #5                   ; 0225EE1C 0510a0e3
	bl       Sub_020CA888             ; 0225EE20 98aef9eb
	ldr      r0, [r5]                 ; 0225EE24 000095e5
	add      r0, r0, #0xf00           ; 0225EE28 0f0c80e2
	strh     r6, [r0, #0xb0]          ; 0225EE2C b06bc0e1
	add      sp, sp, #0x38            ; 0225EE30 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225EE34 f88fbde8
	.word    0x0225F900          ; 0225EE38
	.word    0x0225FB7C          ; 0225EE3C

