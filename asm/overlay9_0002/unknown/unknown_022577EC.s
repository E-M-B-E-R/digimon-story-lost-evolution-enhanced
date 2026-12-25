; unknown/unknown_022577EC.s  0x022577EC-0x0225EE3C  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_022577EC::
; Uses multiply instructions
; arm at 0x022577EC, 0x2C bytes
; calls: Sub_02257818
; called from 1 known site(s)
	.arm
	cmp      r3, #0                   ; 022577EC 000053e3
	beq      Sub_02257818             ; 022577F0 0800000a
	ldrsb    r3, [sb, #9]             ; 022577F4 d930d9e1
	cmp      r3, #0                   ; 022577F8 000053e3
	blt      Sub_02257818             ; 022577FC 050000ba
	ldrsh    r0, [sb, #4]             ; 02257800 f400d9e1
	ldr      r2, [pc, #0xdf0]         ; 02257804 f02d9fe5
	smulbb   r1, r0, r7               ; 02257808 800761e1
	ldrsb    r0, [r2, r1]             ; 0225780C d10092e1
	str      r0, [sp, #0x10]          ; 02257810 10008de5
	strb     r3, [r2, r1]             ; 02257814 0130c2e7


Sub_02257818::
; General logic (not yet identified)
; arm at 0x02257818, 0x4 bytes
; called from 1 known site(s)
	.arm
	mov      r4, #0                   ; 02257818 0040a0e3


Sub_0225781C::
; Uses multiply instructions
; arm at 0x0225781C, 0x18 bytes
; calls: Sub_02257834, Sub_02251E1C
; called from 1 known site(s)
	.arm
	smlabb   r0, r4, r7, r8           ; 0225781C 848700e1
	ldrsh    r0, [r0, #0x28]          ; 02257820 f802d0e1
	cmp      r0, #0                   ; 02257824 000050e3
	blt      Sub_02257834             ; 02257828 010000ba
	mov      r0, r4                   ; 0225782C 0400a0e1
	bl       Sub_02251E1C             ; 02257830 79e9ffeb


Sub_02257834::
; General logic (not yet identified)
; arm at 0x02257834, 0xC0 bytes
; calls: Sub_0225781C, Sub_022578F4, Sub_022575F8
; called from 1 known site(s)
	.arm
	add      r0, r4, #1               ; 02257834 010084e2
	lsl      r0, r0, #0x10            ; 02257838 0008a0e1
	asr      r4, r0, #0x10            ; 0225783C 4048a0e1
	cmp      r4, #0xb                 ; 02257840 0b0054e3
	blt      Sub_0225781C             ; 02257844 f4ffffba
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
	beq      Sub_022578F4             ; 02257870 1f00000a
	ldrb     r0, [sb, #7]             ; 02257874 0700d9e5
	mov      r4, #0x2d                ; 02257878 2d40a0e3
	mov      r7, #0xf                 ; 0225787C 0f70a0e3
	cmp      r0, #0                   ; 02257880 000050e3
	mov      r8, #0x1f                ; 02257884 1f80a0e3
	bne      Sub_022578F4             ; 02257888 1900001a
	ldrsb    r0, [sb, #9]             ; 0225788C d900d9e1
	cmp      r0, #0                   ; 02257890 000050e3
	blt      Sub_022578F4             ; 02257894 160000ba
	mov      r0, r8                   ; 02257898 0800a0e1
	mov      r1, r5                   ; 0225789C 0510a0e1
	mov      r2, r7                   ; 022578A0 0720a0e1
	bl       Sub_022575F8             ; 022578A4 53ffffeb
	mov      r0, #1                   ; 022578A8 0100a0e3
	mov      r1, r5                   ; 022578AC 0510a0e1
	mov      r3, r0                   ; 022578B0 0030a0e1
	stm      sp, {r4, r5}             ; 022578B4 30008de8
	mov      r2, #0xd                 ; 022578B8 0d20a0e3
	bl       Sub_022575F8             ; 022578BC 4dffffeb
	mov      r2, r4                   ; 022578C0 0420a0e1
	mov      r0, r8                   ; 022578C4 0800a0e1
	mov      r1, r5                   ; 022578C8 0510a0e1
	bl       Sub_022575F8             ; 022578CC 49ffffeb
	ldrsh    r2, [sb, #4]             ; 022578D0 f420d9e1
	ldrsb    r3, [sb, #9]             ; 022578D4 d930d9e1
	mov      r0, r7                   ; 022578D8 0700a0e1
	mov      r1, r5                   ; 022578DC 0510a0e1
	bl       Sub_022575F8             ; 022578E0 44ffffeb
	mov      r0, r8                   ; 022578E4 0800a0e1
	mov      r2, r7                   ; 022578E8 0720a0e1
	mov      r1, r5                   ; 022578EC 0510a0e1
	bl       Sub_022575F8             ; 022578F0 40ffffeb


Sub_022578F4::
; General logic (not yet identified)
; arm at 0x022578F4, 0x110 bytes
; calls: Sub_0223ED44, Sub_022575F8, Sub_0223EC9C
; called from 1 known site(s)
	.arm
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
	bl       Sub_022575F8             ; 02257944 2bffffeb
	str      sl, [sp]                 ; 02257948 00a08de5
	ldrsh    r2, [sb, #2]             ; 0225794C f220d9e1
	ldrb     r3, [sb, #6]             ; 02257950 0630d9e5
	mov      r1, sl                   ; 02257954 0a10a0e1
	mov      r0, #3                   ; 02257958 0300a0e3
	bl       Sub_022575F8             ; 0225795C 25ffffeb
	mov      r0, r4                   ; 02257960 0400a0e1
	mov      r1, sl                   ; 02257964 0a10a0e1
	mov      r2, #5                   ; 02257968 0520a0e3
	bl       Sub_022575F8             ; 0225796C 21ffffeb
	stm      sp, {r6, fp}             ; 02257970 40088de8
	ldrsh    r2, [sb, #2]             ; 02257974 f220d9e1
	mov      r0, fp                   ; 02257978 0b00a0e1
	mov      r1, sl                   ; 0225797C 0a10a0e1
	mov      r3, fp                   ; 02257980 0b30a0e1
	bl       Sub_022575F8             ; 02257984 1bffffeb
	mov      r0, r4                   ; 02257988 0400a0e1
	mov      r2, r7                   ; 0225798C 0720a0e1
	mov      r1, sl                   ; 02257990 0a10a0e1
	bl       Sub_022575F8             ; 02257994 17ffffeb
	ldrsh    r0, [sb, #4]             ; 02257998 f400d9e1
	ldrsh    r1, [sb, #2]             ; 0225799C f210d9e1
	bl       Sub_0223EC9C             ; 022579A0 bd9cffeb
	rsb      r0, r0, #0               ; 022579A4 000060e2
	lsl      r0, r0, #0x10            ; 022579A8 0008a0e1
	asr      r3, r0, #0x10            ; 022579AC 4038a0e1
	ldrsh    r2, [sb, #4]             ; 022579B0 f420d9e1
	mov      r0, #0x1b                ; 022579B4 1b00a0e3
	mov      r1, sl                   ; 022579B8 0a10a0e1
	bl       Sub_022575F8             ; 022579BC 0dffffeb
	mov      r0, #0x1d                ; 022579C0 1d00a0e3
	mov      r1, sl                   ; 022579C4 0a10a0e1
	bl       Sub_022575F8             ; 022579C8 0affffeb
	str      sl, [sp]                 ; 022579CC 00a08de5
	ldrsh    r2, [sb, #2]             ; 022579D0 f220d9e1
	ldrb     r3, [sb, #6]             ; 022579D4 0630d9e5
	mov      r0, sl                   ; 022579D8 0a00a0e1
	mov      r1, sl                   ; 022579DC 0a10a0e1
	bl       Sub_022575F8             ; 022579E0 04ffffeb
	mov      r2, fp                   ; 022579E4 0b20a0e1
	mov      r0, #4                   ; 022579E8 0400a0e3
	mov      r1, sl                   ; 022579EC 0a10a0e1
	bl       Sub_022575F8             ; 022579F0 00ffffeb
	mov      r6, fp                   ; 022579F4 0b60a0e1
	mov      r5, #0xc                 ; 022579F8 0c50a0e3
	mov      r4, sl                   ; 022579FC 0a40a0e1
	mov      fp, #0x18                ; 02257A00 18b0a0e3


Sub_02257A04::
; General logic (not yet identified)
; arm at 0x02257A04, 0x134 bytes
; calls: Sub_0223EC18, Sub_0223EC44, Sub_0223EC70, Sub_02258B98, Sub_022575F8, Sub_02257A04, Sub_0223EC9C
; called from 1 known site(s)
	.arm
	ldrsh    r0, [sb, #2]             ; 02257A04 f200d9e1
	mov      r1, sl                   ; 02257A08 0a10a0e1
	bl       Sub_0223EC18             ; 02257A0C 819cffeb
	mov      r8, r0                   ; 02257A10 0080a0e1
	ldrsh    r0, [sb, #2]             ; 02257A14 f200d9e1
	mov      r1, sl                   ; 02257A18 0a10a0e1
	bl       Sub_0223EC44             ; 02257A1C 889cffeb
	mov      r7, r0                   ; 02257A20 0070a0e1
	ldrsh    r0, [sb, #2]             ; 02257A24 f200d9e1
	mov      r1, sl                   ; 02257A28 0a10a0e1
	bl       Sub_0223EC70             ; 02257A2C 8f9cffeb
	mov      r1, r8                   ; 02257A30 0810a0e1
	mov      r2, r7                   ; 02257A34 0720a0e1
	str      r6, [sp]                 ; 02257A38 00608de5
	mov      r3, r0                   ; 02257A3C 0030a0e1
	mov      r0, sb                   ; 02257A40 0900a0e1
	bl       Sub_02258B98             ; 02257A44 530400eb
	mov      r0, r5                   ; 02257A48 0500a0e1
	mov      r1, r4                   ; 02257A4C 0410a0e1
	bl       Sub_022575F8             ; 02257A50 e8feffeb
	mov      r0, fp                   ; 02257A54 0b00a0e1
	mov      r1, r4                   ; 02257A58 0410a0e1
	bl       Sub_022575F8             ; 02257A5C e5feffeb
	add      r0, sl, #1               ; 02257A60 01008ae2
	lsl      r0, r0, #0x10            ; 02257A64 0008a0e1
	asr      sl, r0, #0x10            ; 02257A68 40a8a0e1
	cmp      sl, #2                   ; 02257A6C 02005ae3
	blt      Sub_02257A04             ; 02257A70 e3ffffba
	mov      r1, r4                   ; 02257A74 0410a0e1
	mov      r2, r4                   ; 02257A78 0420a0e1
	b        .loc_02257E98            ; 02257A7C 050100ea
.loc_02257A80:
	mov      r5, #0                   ; 02257A80 0050a0e3
	mov      r1, r5                   ; 02257A84 0510a0e1
	mov      r0, #0x23                ; 02257A88 2300a0e3
	bl       Sub_022575F8             ; 02257A8C d9feffeb
	mov      r0, r4                   ; 02257A90 0400a0e1
	mov      r1, r5                   ; 02257A94 0510a0e1
	mov      r2, r7                   ; 02257A98 0720a0e1
	bl       Sub_022575F8             ; 02257A9C d5feffeb
	stm      sp, {r6, fp}             ; 02257AA0 40088de8
	ldrsh    r2, [sb, #2]             ; 02257AA4 f220d9e1
	mov      r0, fp                   ; 02257AA8 0b00a0e1
	mov      r1, r5                   ; 02257AAC 0510a0e1
	mov      r3, fp                   ; 02257AB0 0b30a0e1
	bl       Sub_022575F8             ; 02257AB4 cffeffeb
	mov      r0, r4                   ; 02257AB8 0400a0e1
	mov      r2, r7                   ; 02257ABC 0720a0e1
	mov      r1, r5                   ; 02257AC0 0510a0e1
	bl       Sub_022575F8             ; 02257AC4 cbfeffeb
	mov      r0, #0x20                ; 02257AC8 2000a0e3
	mov      r1, r5                   ; 02257ACC 0510a0e1
	bl       Sub_022575F8             ; 02257AD0 c8feffeb
	ldrsh    r0, [sb, #4]             ; 02257AD4 f400d9e1
	ldrsh    r1, [sb, #2]             ; 02257AD8 f210d9e1
	bl       Sub_0223EC9C             ; 02257ADC 6e9cffeb
	rsb      r0, r0, #0               ; 02257AE0 000060e2
	lsl      r0, r0, #0x10            ; 02257AE4 0008a0e1
	asr      r3, r0, #0x10            ; 02257AE8 4038a0e1
	ldrsh    r2, [sb, #4]             ; 02257AEC f420d9e1
	mov      r0, #0x1b                ; 02257AF0 1b00a0e3
	mov      r1, r5                   ; 02257AF4 0510a0e1
	bl       Sub_022575F8             ; 02257AF8 befeffeb
	mov      r0, #0x1d                ; 02257AFC 1d00a0e3
	mov      r1, r5                   ; 02257B00 0510a0e1
	bl       Sub_022575F8             ; 02257B04 bbfeffeb
	mov      r0, #0x10                ; 02257B08 1000a0e3
	mov      r1, r5                   ; 02257B0C 0510a0e1
	mov      r2, fp                   ; 02257B10 0b20a0e1
	bl       Sub_022575F8             ; 02257B14 b7feffeb
	str      fp, [sp]                 ; 02257B18 00b08de5
	ldrsh    r2, [sb, #2]             ; 02257B1C f220d9e1
	ldrb     r3, [sb, #6]             ; 02257B20 0630d9e5
	mov      r0, r5                   ; 02257B24 0500a0e1
	mov      r1, r5                   ; 02257B28 0510a0e1
	bl       Sub_022575F8             ; 02257B2C b1feffeb
	mov      r4, r5                   ; 02257B30 0540a0e1
	mov      r6, fp                   ; 02257B34 0b60a0e1


Sub_02257B38::
; Uses multiply instructions
; arm at 0x02257B38, 0x178 bytes
; calls: Sub_0223EC18, Sub_0223EC44, Sub_0223EC70, Sub_02258B98, Sub_02257B38, Sub_022575F8, Sub_0223ED44, Sub_0223EC9C
; called from 1 known site(s)
	.arm
	ldrsh    r0, [sb, #2]             ; 02257B38 f200d9e1
	mov      r1, r5                   ; 02257B3C 0510a0e1
	bl       Sub_0223EC18             ; 02257B40 349cffeb
	mov      r8, r0                   ; 02257B44 0080a0e1
	ldrsh    r0, [sb, #2]             ; 02257B48 f200d9e1
	mov      r1, r5                   ; 02257B4C 0510a0e1
	bl       Sub_0223EC44             ; 02257B50 3b9cffeb
	mov      r7, r0                   ; 02257B54 0070a0e1
	ldrsh    r0, [sb, #2]             ; 02257B58 f200d9e1
	mov      r1, r5                   ; 02257B5C 0510a0e1
	bl       Sub_0223EC70             ; 02257B60 429cffeb
	mov      r3, r0                   ; 02257B64 0030a0e1
	mov      r1, r8                   ; 02257B68 0810a0e1
	mov      r2, r7                   ; 02257B6C 0720a0e1
	mov      r0, sb                   ; 02257B70 0900a0e1
	str      r6, [sp]                 ; 02257B74 00608de5
	bl       Sub_02258B98             ; 02257B78 060400eb
	add      r0, r5, #1               ; 02257B7C 010085e2
	lsl      r0, r0, #0x10            ; 02257B80 0008a0e1
	asr      r5, r0, #0x10            ; 02257B84 4058a0e1
	cmp      r5, #2                   ; 02257B88 020055e3
	blt      Sub_02257B38             ; 02257B8C e9ffffba
	mov      r1, r4                   ; 02257B90 0410a0e1
	mov      r2, r4                   ; 02257B94 0420a0e1
	mov      r0, #0x10                ; 02257B98 1000a0e3
	bl       Sub_022575F8             ; 02257B9C 95feffeb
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
	bl       Sub_022575F8             ; 02257BC4 8bfeffeb
	mov      r1, r5                   ; 02257BC8 0510a0e1
	mov      r0, #0x20                ; 02257BCC 2000a0e3
	bl       Sub_022575F8             ; 02257BD0 88feffeb
	ldrsh    r2, [sb, #4]             ; 02257BD4 f420d9e1
	mov      r0, #0x21                ; 02257BD8 2100a0e3
	mov      r1, r5                   ; 02257BDC 0510a0e1
	bl       Sub_022575F8             ; 02257BE0 84feffeb
	mov      r0, r4                   ; 02257BE4 0400a0e1
	mov      r1, r5                   ; 02257BE8 0510a0e1
	mov      r2, r7                   ; 02257BEC 0720a0e1
	bl       Sub_022575F8             ; 02257BF0 80feffeb
	mov      r0, fp                   ; 02257BF4 0b00a0e1
	str      r6, [sp]                 ; 02257BF8 00608de5
	str      r0, [sp, #4]             ; 02257BFC 04008de5
	ldrsh    r2, [sb, #2]             ; 02257C00 f220d9e1
	mov      r1, r5                   ; 02257C04 0510a0e1
	mov      r3, r0                   ; 02257C08 0030a0e1
	bl       Sub_022575F8             ; 02257C0C 79feffeb
	mov      r0, r4                   ; 02257C10 0400a0e1
	mov      r2, r7                   ; 02257C14 0720a0e1
	mov      r1, r5                   ; 02257C18 0510a0e1
	bl       Sub_022575F8             ; 02257C1C 75feffeb
	ldrsh    r0, [sb, #4]             ; 02257C20 f400d9e1
	ldr      r1, [pc, #0x9d8]         ; 02257C24 d8199fe5
	smulbb   r2, r0, r8               ; 02257C28 800862e1
	ldrb     r1, [r1, r2]             ; 02257C2C 0210d1e7
	tst      r1, #1                   ; 02257C30 010011e3
	bne      .loc_02257C5C            ; 02257C34 0800001a
	ldrsh    r1, [sb, #2]             ; 02257C38 f210d9e1
	bl       Sub_0223EC9C             ; 02257C3C 169cffeb
	rsb      r0, r0, #0               ; 02257C40 000060e2
	lsl      r0, r0, #0x10            ; 02257C44 0008a0e1
	asr      r3, r0, #0x10            ; 02257C48 4038a0e1
	ldrsh    r2, [sb, #4]             ; 02257C4C f420d9e1
	mov      r1, r5                   ; 02257C50 0510a0e1
	mov      r0, #0x1b                ; 02257C54 1b00a0e3
	bl       Sub_022575F8             ; 02257C58 66feffeb
.loc_02257C5C:
	mov      r4, #0                   ; 02257C5C 0040a0e3
	mov      r1, r4                   ; 02257C60 0410a0e1
	mov      r0, #0x1d                ; 02257C64 1d00a0e3
	bl       Sub_022575F8             ; 02257C68 62feffeb
	mov      r6, #1                   ; 02257C6C 0160a0e3
	mov      r1, r4                   ; 02257C70 0410a0e1
	mov      r2, r6                   ; 02257C74 0620a0e1
	mov      r0, #0x10                ; 02257C78 1000a0e3
	bl       Sub_022575F8             ; 02257C7C 5dfeffeb
	ldrsh    r2, [sb, #4]             ; 02257C80 f420d9e1
	mov      r0, #0x22                ; 02257C84 2200a0e3
	mov      r1, r4                   ; 02257C88 0410a0e1
	bl       Sub_022575F8             ; 02257C8C 59feffeb
	str      r6, [sp]                 ; 02257C90 00608de5
	ldrsh    r2, [sb, #2]             ; 02257C94 f220d9e1
	ldrb     r3, [sb, #6]             ; 02257C98 0630d9e5
	mov      r0, r4                   ; 02257C9C 0400a0e1
	mov      r1, r4                   ; 02257CA0 0410a0e1
	bl       Sub_022575F8             ; 02257CA4 53feffeb
	mov      r7, #0x18                ; 02257CA8 1870a0e3
	mov      r6, #0xc                 ; 02257CAC 0c60a0e3


Sub_02257CB0::
; Uses multiply instructions
; arm at 0x02257CB0, 0x188 bytes
; calls: Sub_0223EC18, Sub_0223EC44, Sub_0223EC70, Sub_02258B98, Sub_022575F8, Sub_02257CB0, Sub_0223EC9C
; called from 1 known site(s)
	.arm
	ldrsh    r0, [sb, #2]             ; 02257CB0 f200d9e1
	mov      r1, r4                   ; 02257CB4 0410a0e1
	bl       Sub_0223EC18             ; 02257CB8 d69bffeb
	mov      sl, r0                   ; 02257CBC 00a0a0e1
	ldrsh    r0, [sb, #2]             ; 02257CC0 f200d9e1
	mov      r1, r4                   ; 02257CC4 0410a0e1
	bl       Sub_0223EC44             ; 02257CC8 dd9bffeb
	mov      r8, r0                   ; 02257CCC 0080a0e1
	ldrsh    r0, [sb, #2]             ; 02257CD0 f200d9e1
	mov      r1, r4                   ; 02257CD4 0410a0e1
	bl       Sub_0223EC70             ; 02257CD8 e49bffeb
	mov      r1, sl                   ; 02257CDC 0a10a0e1
	mov      r2, r8                   ; 02257CE0 0820a0e1
	str      r5, [sp]                 ; 02257CE4 00508de5
	mov      r3, r0                   ; 02257CE8 0030a0e1
	mov      r0, sb                   ; 02257CEC 0900a0e1
	bl       Sub_02258B98             ; 02257CF0 a80300eb
	mov      r0, r7                   ; 02257CF4 0700a0e1
	mov      r1, r5                   ; 02257CF8 0510a0e1
	bl       Sub_022575F8             ; 02257CFC 3dfeffeb
	mov      r0, r6                   ; 02257D00 0600a0e1
	mov      r1, r5                   ; 02257D04 0510a0e1
	bl       Sub_022575F8             ; 02257D08 3afeffeb
	add      r0, r4, #1               ; 02257D0C 010084e2
	lsl      r0, r0, #0x10            ; 02257D10 0008a0e1
	asr      r4, r0, #0x10            ; 02257D14 4048a0e1
	cmp      r4, #2                   ; 02257D18 020054e3
	blt      Sub_02257CB0             ; 02257D1C e3ffffba
	mov      r1, r5                   ; 02257D20 0510a0e1
	mov      r2, r5                   ; 02257D24 0520a0e1
	mov      r0, #0x10                ; 02257D28 1000a0e3
	b        .loc_02257BA8            ; 02257D2C 9dffffea
.loc_02257D30:
	bl       Sub_022575F8             ; 02257D30 30feffeb
	mov      r1, r5                   ; 02257D34 0510a0e1
	mov      r0, #0x20                ; 02257D38 2000a0e3
	bl       Sub_022575F8             ; 02257D3C 2dfeffeb
	ldrsh    r2, [sb, #4]             ; 02257D40 f420d9e1
	mov      r0, #0x21                ; 02257D44 2100a0e3
	mov      r1, r5                   ; 02257D48 0510a0e1
	bl       Sub_022575F8             ; 02257D4C 29feffeb
	mov      r0, r4                   ; 02257D50 0400a0e1
	mov      r1, r5                   ; 02257D54 0510a0e1
	mov      r2, r7                   ; 02257D58 0720a0e1
	bl       Sub_022575F8             ; 02257D5C 25feffeb
	mov      r0, fp                   ; 02257D60 0b00a0e1
	str      r6, [sp]                 ; 02257D64 00608de5
	str      r0, [sp, #4]             ; 02257D68 04008de5
	ldrsh    r2, [sb, #2]             ; 02257D6C f220d9e1
	mov      r1, r5                   ; 02257D70 0510a0e1
	mov      r3, r0                   ; 02257D74 0030a0e1
	bl       Sub_022575F8             ; 02257D78 1efeffeb
	mov      r0, r4                   ; 02257D7C 0400a0e1
	mov      r1, r5                   ; 02257D80 0510a0e1
	mov      r2, r7                   ; 02257D84 0720a0e1
	bl       Sub_022575F8             ; 02257D88 1afeffeb
	ldrsh    r2, [sb, #4]             ; 02257D8C f420d9e1
	mov      r0, #0x22                ; 02257D90 2200a0e3
	mov      r1, r5                   ; 02257D94 0510a0e1
	bl       Sub_022575F8             ; 02257D98 16feffeb
	str      r5, [sp]                 ; 02257D9C 00508de5
	ldrsh    r2, [sb, #2]             ; 02257DA0 f220d9e1
	ldrb     r3, [sb, #6]             ; 02257DA4 0630d9e5
	mov      r0, #3                   ; 02257DA8 0300a0e3
	mov      r1, r5                   ; 02257DAC 0510a0e1
	bl       Sub_022575F8             ; 02257DB0 10feffeb
	mov      r0, r4                   ; 02257DB4 0400a0e1
	mov      r2, r7                   ; 02257DB8 0720a0e1
	mov      r1, r5                   ; 02257DBC 0510a0e1
	bl       Sub_022575F8             ; 02257DC0 0cfeffeb
	ldrsh    r0, [sb, #4]             ; 02257DC4 f400d9e1
	ldr      r1, [pc, #0x834]         ; 02257DC8 34189fe5
	smulbb   r2, r0, r8               ; 02257DCC 800862e1
	ldrb     r1, [r1, r2]             ; 02257DD0 0210d1e7
	tst      r1, #1                   ; 02257DD4 010011e3
	bne      .loc_02257E00            ; 02257DD8 0800001a
	ldrsh    r1, [sb, #2]             ; 02257DDC f210d9e1
	bl       Sub_0223EC9C             ; 02257DE0 ad9bffeb
	rsb      r0, r0, #0               ; 02257DE4 000060e2
	lsl      r0, r0, #0x10            ; 02257DE8 0008a0e1
	asr      r3, r0, #0x10            ; 02257DEC 4038a0e1
	ldrsh    r2, [sb, #4]             ; 02257DF0 f420d9e1
	mov      r1, r5                   ; 02257DF4 0510a0e1
	mov      r0, #0x1b                ; 02257DF8 1b00a0e3
	bl       Sub_022575F8             ; 02257DFC fdfdffeb
.loc_02257E00:
	mov      r7, #0                   ; 02257E00 0070a0e3
	mov      r1, r7                   ; 02257E04 0710a0e1
	mov      r0, #0x1d                ; 02257E08 1d00a0e3
	bl       Sub_022575F8             ; 02257E0C f9fdffeb
	str      r7, [sp]                 ; 02257E10 00708de5
	ldrsh    r2, [sb, #2]             ; 02257E14 f220d9e1
	ldrb     r3, [sb, #6]             ; 02257E18 0630d9e5
	mov      r0, r7                   ; 02257E1C 0700a0e1
	mov      r1, r7                   ; 02257E20 0710a0e1
	bl       Sub_022575F8             ; 02257E24 f3fdffeb
	mov      r1, r7                   ; 02257E28 0710a0e1
	mov      r0, #4                   ; 02257E2C 0400a0e3
	mov      r2, #1                   ; 02257E30 0120a0e3
	bl       Sub_022575F8             ; 02257E34 effdffeb


Sub_02257E38::
; General logic (not yet identified)
; arm at 0x02257E38, 0x168 bytes
; calls: Sub_0223EC18, Sub_0223EC44, Sub_0223EC70, Sub_02258B98, Sub_02257E38, Sub_022575F8, Sub_0223EEE8, Sub_0223EE84 ...
; called from 1 known site(s)
	.arm
	ldrsh    r0, [sb, #2]             ; 02257E38 f200d9e1
	mov      r1, r7                   ; 02257E3C 0710a0e1
	bl       Sub_0223EC18             ; 02257E40 749bffeb
	mov      r6, r0                   ; 02257E44 0060a0e1
	ldrsh    r0, [sb, #2]             ; 02257E48 f200d9e1
	mov      r1, r7                   ; 02257E4C 0710a0e1
	bl       Sub_0223EC44             ; 02257E50 7b9bffeb
	mov      r4, r0                   ; 02257E54 0040a0e1
	ldrsh    r0, [sb, #2]             ; 02257E58 f200d9e1
	mov      r1, r7                   ; 02257E5C 0710a0e1
	bl       Sub_0223EC70             ; 02257E60 829bffeb
	mov      r1, r6                   ; 02257E64 0610a0e1
	mov      r2, r4                   ; 02257E68 0420a0e1
	str      r5, [sp]                 ; 02257E6C 00508de5
	mov      r3, r0                   ; 02257E70 0030a0e1
	mov      r0, sb                   ; 02257E74 0900a0e1
	bl       Sub_02258B98             ; 02257E78 460300eb
	add      r0, r7, #1               ; 02257E7C 010087e2
	lsl      r0, r0, #0x10            ; 02257E80 0008a0e1
	asr      r7, r0, #0x10            ; 02257E84 4078a0e1
	cmp      r7, #2                   ; 02257E88 020057e3
	blt      Sub_02257E38             ; 02257E8C e9ffffba
	mov      r1, r5                   ; 02257E90 0510a0e1
	mov      r2, r5                   ; 02257E94 0520a0e1
.loc_02257E98:
	mov      r0, #4                   ; 02257E98 0400a0e3
.loc_02257E9C:
	bl       Sub_022575F8             ; 02257E9C d5fdffeb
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
	bl       Sub_022575F8             ; 02257EC0 ccfdffeb
	mov      r0, #0x2d                ; 02257EC4 2d00a0e3
	str      r0, [sp]                 ; 02257EC8 00008de5
	mov      r0, #2                   ; 02257ECC 0200a0e3
	str      r0, [sp, #4]             ; 02257ED0 04008de5
	ldrsh    r2, [sb, #2]             ; 02257ED4 f220d9e1
	mov      r0, fp                   ; 02257ED8 0b00a0e1
	mov      r1, r5                   ; 02257EDC 0510a0e1
	mov      r3, fp                   ; 02257EE0 0b30a0e1
	bl       Sub_022575F8             ; 02257EE4 c3fdffeb
	mov      r7, #0xf                 ; 02257EE8 0f70a0e3
	mov      r0, r4                   ; 02257EEC 0400a0e1
	mov      r1, r5                   ; 02257EF0 0510a0e1
	mov      r2, r7                   ; 02257EF4 0720a0e1
	bl       Sub_022575F8             ; 02257EF8 befdffeb
	mov      r0, #0x10                ; 02257EFC 1000a0e3
	mov      r1, r5                   ; 02257F00 0510a0e1
	mov      r2, fp                   ; 02257F04 0b20a0e1
	bl       Sub_022575F8             ; 02257F08 bafdffeb
	mov      r0, #0x23                ; 02257F0C 2300a0e3
	mov      r1, r5                   ; 02257F10 0510a0e1
	bl       Sub_022575F8             ; 02257F14 b7fdffeb
	mov      r0, r4                   ; 02257F18 0400a0e1
	mov      r2, r7                   ; 02257F1C 0720a0e1
	mov      r1, r5                   ; 02257F20 0510a0e1
	bl       Sub_022575F8             ; 02257F24 b3fdffeb
	ldrsh    r0, [sb, #2]             ; 02257F28 f200d9e1
	bl       Sub_0223EEE8             ; 02257F2C ed9bffeb
	str      fp, [sp]                 ; 02257F30 00b08de5
	mov      r2, r0                   ; 02257F34 0020a0e1
	ldrb     r3, [sb, #6]             ; 02257F38 0630d9e5
	mov      r0, r5                   ; 02257F3C 0500a0e1
	mov      r1, r5                   ; 02257F40 0510a0e1
	bl       Sub_022575F8             ; 02257F44 abfdffeb
	strh     r5, [sp, #0x1c]          ; 02257F48 bc51cde1
	ldrsh    r1, [sp, #0x1c]          ; 02257F4C fc11dde1
	ldrsh    r0, [sb, #2]             ; 02257F50 f200d9e1
	strh     r1, [sp, #0x1a]          ; 02257F54 ba11cde1
	strh     r1, [sp, #0x18]          ; 02257F58 b811cde1
	strh     r1, [sp, #0x16]          ; 02257F5C b611cde1
	strh     r1, [sp, #0x14]          ; 02257F60 b411cde1
	bl       Sub_0223EE84             ; 02257F64 c69bffeb
	cmp      r0, #9                   ; 02257F68 090050e3
	mov      r0, r5                   ; 02257F6C 0500a0e1
	bne      .loc_02257F7C            ; 02257F70 0100001a
	mov      r1, fp                   ; 02257F74 0b10a0e1
	b        .loc_02257F80            ; 02257F78 000000ea
.loc_02257F7C:
	mov      r1, r5                   ; 02257F7C 0510a0e1
.loc_02257F80:
	bl       Sub_022503F4             ; 02257F80 1be1ffeb
	mov      r8, r0                   ; 02257F84 0080a0e1
	ldrsh    r0, [sb, #2]             ; 02257F88 f200d9e1
	mov      r4, #1                   ; 02257F8C 0140a0e3
	bl       Sub_0223EEAC             ; 02257F90 c59bffeb
	cmp      r0, #0                   ; 02257F94 000050e3
	bne      .loc_02257FE4            ; 02257F98 1100001a
	mov      r5, #0                   ; 02257F9C 0050a0e3


Sub_02257FA0::
; General logic (not yet identified)
; arm at 0x02257FA0, 0x50 bytes
; calls: Sub_0223EECC, Sub_02257FA0
; called from 1 known site(s)
	.arm
	ldrb     r0, [sb, #6]             ; 02257FA0 0600d9e5
	tst      r0, r4, lsl r5           ; 02257FA4 140510e1
	beq      .loc_02257FCC            ; 02257FA8 0700000a
	tst      r8, r4, lsl r5           ; 02257FAC 140518e1
	beq      .loc_02257FCC            ; 02257FB0 0500000a
	ldrsh    r0, [sb, #2]             ; 02257FB4 f200d9e1
	bl       Sub_0223EECC             ; 02257FB8 c39bffeb
	rsb      r2, r0, #0               ; 02257FBC 002060e2
	lsl      r1, r5, #1               ; 02257FC0 8510a0e1
	add      r0, sp, #0x14            ; 02257FC4 14008de2
	strh     r2, [r0, r1]             ; 02257FC8 b12080e1
.loc_02257FCC:
	add      r0, r5, #1               ; 02257FCC 010085e2
	lsl      r0, r0, #0x10            ; 02257FD0 0008a0e1
	asr      r5, r0, #0x10            ; 02257FD4 4058a0e1
	cmp      r5, #5                   ; 02257FD8 050055e3
	blt      Sub_02257FA0             ; 02257FDC efffffba
	b        .loc_022580CC            ; 02257FE0 390000ea
.loc_02257FE4:
	ldr      sl, [pc, #0x60c]         ; 02257FE4 0ca69fe5
	ldr      fp, [pc, #0x618]         ; 02257FE8 18b69fe5
	mov      r7, #0                   ; 02257FEC 0070a0e3


Sub_02257FF0::
; Uses multiply instructions
; Contains a loop
; arm at 0x02257FF0, 0x804 bytes
; calls: Sub_0223EE84, Sub_0223EECC, Sub_02257FF0, Sub_022575F8, Sub_02250A94, Sub_02252914
; called from 1 known site(s)
	.arm
	ldrb     r0, [sb, #6]             ; 02257FF0 0600d9e5
	tst      r0, r4, lsl r7           ; 02257FF4 140710e1
	beq      .loc_022580B8            ; 02257FF8 2e00000a
	tst      r8, r4, lsl r7           ; 02257FFC 140718e1
	beq      .loc_022580B8            ; 02258000 2c00000a
	ldr      r0, [pc, #0x5e0]         ; 02258004 e0059fe5
	lsl      r1, r7, #1               ; 02258008 8710a0e1
	ldrsh    r5, [r0, r1]             ; 0225800C f15090e1
	ldrsh    r0, [sb, #2]             ; 02258010 f200d9e1
	bl       Sub_0223EE84             ; 02258014 9a9bffeb
	cmp      r0, #1                   ; 02258018 010050e3
	ldrsh    r0, [sb, #2]             ; 0225801C f200d9e1
	bne      .loc_02258050            ; 02258020 0a00001a
.loc_02258024:
	bl       Sub_0223EECC             ; 02258024 a89bffeb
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
	bl       Sub_0223EE84             ; 02258050 8b9bffeb
	cmp      r0, #2                   ; 02258054 020050e3
	ldrsh    r0, [sb, #2]             ; 02258058 f200d9e1
	bne      .loc_02258088            ; 0225805C 0900001a
	bl       Sub_0223EECC             ; 02258060 999bffeb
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
	bl       Sub_0223EE84             ; 02258088 7d9bffeb
	cmp      r0, #9                   ; 0225808C 090050e3
	ldrsh    r0, [sb, #2]             ; 02258090 f200d9e1
	bne      .loc_0225809C            ; 02258094 0000001a
	b        .loc_02258024            ; 02258098 e1ffffea
.loc_0225809C:
	bl       Sub_0223EE84             ; 0225809C 789bffeb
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
	blt      Sub_02257FF0             ; 022580C8 c8ffffba
.loc_022580CC:
	ldrsh    r0, [sb, #2]             ; 022580CC f200d9e1
	ldr      sl, [pc, #0x520]         ; 022580D0 20a59fe5
	ldr      r5, [pc, #0x510]         ; 022580D4 10559fe5
	add      r6, sp, #0x14            ; 022580D8 14608de2
	mov      r4, #0x114               ; 022580DC 454fa0e3
	mov      r8, #1                   ; 022580E0 0180a0e3
	mov      r7, #0                   ; 022580E4 0070a0e3
	bl       Sub_0223EE84             ; 022580E8 659bffeb
	cmp      r0, #0xb                 ; 022580EC 0b0050e3
	addls    pc, pc, r0, lsl #2       ; 022580F0 00f18f90
	b        .loc_02258550            ; 022580F4 150100ea
	.word    0xEA000114          ; 022580F8
	.word    0xEA000009          ; 022580FC
	.word    0xEA000014          ; 02258100
	.word    0xEA00009B          ; 02258104
	.word    0xEA000088          ; 02258108
	.word    0xEA0000AB          ; 0225810C
	.word    0xEA0000BC          ; 02258110
	.word    0xEA0000CD          ; 02258114
	.word    0xEA000019          ; 02258118
	.word    0xEA00005F          ; 0225811C
	.word    0xEA00010A          ; 02258120
	.word    0xEA0000DB          ; 02258124
	.word    0xE1DD21F8          ; 02258128
	.word    0xE1DD11FA          ; 0225812C
	.word    0xE1DD01FC          ; 02258130
	.word    0xE58D2000          ; 02258134
	.word    0xE58D1004          ; 02258138
	.word    0xE58D0008          ; 0225813C
	.word    0xE1DD21F4          ; 02258140
	.word    0xE1DD31F6          ; 02258144
	.word    0xE1A01007          ; 02258148
	.word    0xE3A00012          ; 0225814C
	.word    0xE58D800C          ; 02258150
	.word    0xEA0000F8          ; 02258154
	.word    0xE1DD11F8          ; 02258158
	.word    0xE1DD01FA          ; 0225815C
	.word    0xE1DD41FC          ; 02258160
	.word    0xE58D1000          ; 02258164
	.word    0xE58D0004          ; 02258168
	.word    0xE1DD21F4          ; 0225816C
	.word    0xE1DD31F6          ; 02258170
	.word    0xE1A01007          ; 02258174
	.word    0xE3A00013          ; 02258178
	.word    0xE58D4008          ; 0225817C
	.word    0xEA0000ED          ; 02258180
	.word    0xE59F4484          ; 02258184
	.word    0xE3A0B01B          ; 02258188
	.word    0xE1A0A007          ; 0225818C
	.word    0xE1A08007          ; 02258190
	.word    0xE1A0108A          ; 02258194
	.word    0xE19600F1          ; 02258198
	.word    0xE3500000          ; 0225819C
	.word    0x118640B1          ; 022581A0
	.word    0xE1A0008A          ; 022581A4
	.word    0xE19630F0          ; 022581A8
	.word    0xE19520F0          ; 022581AC
	.word    0xE1A0000B          ; 022581B0
	.word    0xE1A01008          ; 022581B4
	.word    0xE2633000          ; 022581B8
	.word    0xEBFFFD0D          ; 022581BC
	.word    0xE28A0001          ; 022581C0
	.word    0xE1A00800          ; 022581C4
	.word    0xE1A0A840          ; 022581C8
	.word    0xE35A0005          ; 022581CC
	.word    0xBAFFFFEF          ; 022581D0
	.word    0xE1DD21F8          ; 022581D4
	.word    0xE1DD11FA          ; 022581D8
	.word    0xE1DD01FC          ; 022581DC
	.word    0xE58D2000          ; 022581E0
	.word    0xE58D1004          ; 022581E4
	.word    0xE58D0008          ; 022581E8
	.word    0xE3A05001          ; 022581EC
	.word    0xE1DD21F4          ; 022581F0
	.word    0xE1DD31F6          ; 022581F4
	.word    0xE1A01008          ; 022581F8
	.word    0xE58D500C          ; 022581FC
	.word    0xE3A00012          ; 02258200
	.word    0xE3A06F45          ; 02258204
	.word    0xE3A04000          ; 02258208
	.word    0xEBFFFCF9          ; 0225820C
	.word    0xE5D9A006          ; 02258210
	.word    0xE59F13D0          ; 02258214
	.word    0xE59F03D8          ; 02258218
	.word    0xE28D2014          ; 0225821C
	.word    0xE1A03088          ; 02258220
	.word    0xE18240B3          ; 02258224
	.word    0xE11A0815          ; 02258228
	.word    0x0A000005          ; 0225822C
	.word    0xE191B0F3          ; 02258230
	.word    0xE10B068B          ; 02258234
	.word    0xE5DBB074          ; 02258238
	.word    0xE35B0000          ; 0225823C
	.word    0x135B0003          ; 02258240
	.word    0x118250B3          ; 02258244
	.word    0xE2883001          ; 02258248
	.word    0xE1A03803          ; 0225824C
	.word    0xE1A08843          ; 02258250
	.word    0xE3580005          ; 02258254
	.word    0xBAFFFFF0          ; 02258258
	.word    0xE1DD11F8          ; 0225825C
	.word    0xE1DD01FA          ; 02258260
	.word    0xE1DD51FC          ; 02258264
	.word    0xE58D1000          ; 02258268
	.word    0xE58D0004          ; 0225826C
	.word    0xE3A04000          ; 02258270
	.word    0xE1DD21F4          ; 02258274
	.word    0xE1DD31F6          ; 02258278
	.word    0xE1A01004          ; 0225827C
	.word    0xE3A00017          ; 02258280
	.word    0xE58D5008          ; 02258284
	.word    0xEBFFFCDA          ; 02258288
	.word    0xE1A01004          ; 0225828C
	.word    0xE3A0001D          ; 02258290
	.word    0xEBFFFCD7          ; 02258294
	.word    0xE1A01004          ; 02258298
	.word    0xEA0000A8          ; 0225829C
	.word    0xE1A0100A          ; 022582A0
	.word    0xE1A03007          ; 022582A4
	.word    0xE5D90006          ; 022582A8
	.word    0xE1100318          ; 022582AC
	.word    0x0A000005          ; 022582B0
	.word    0xE1A00083          ; 022582B4
	.word    0xE19500F0          ; 022582B8
	.word    0xE1021480          ; 022582BC
	.word    0xE5D20074          ; 022582C0
	.word    0xE3500003          ; 022582C4
	.word    0x05C27074          ; 022582C8
	.word    0xE2830001          ; 022582CC
	.word    0xE1A00800          ; 022582D0
	.word    0xE1A03840          ; 022582D4
	.word    0xE3530005          ; 022582D8
	.word    0xE3A06001          ; 022582DC
	.word    0xBAFFFFF0          ; 022582E0
	.word    0xE1DD21F8          ; 022582E4
	.word    0xE1DD11FA          ; 022582E8
	.word    0xE1DD01FC          ; 022582EC
	.word    0xE58D2000          ; 022582F0
	.word    0xE58D1004          ; 022582F4
	.word    0xE58D0008          ; 022582F8
	.word    0xE1DD21F4          ; 022582FC
	.word    0xE1DD31F6          ; 02258300
	.word    0xE1A01007          ; 02258304
	.word    0xE3A00012          ; 02258308
	.word    0xE58D600C          ; 0225830C
	.word    0xEBFFFCB8          ; 02258310
	.word    0xE1A01007          ; 02258314
	.word    0xE3A0001D          ; 02258318
	.word    0xEBFFFCB5          ; 0225831C
	.word    0xE1A01007          ; 02258320
	.word    0xE1A02006          ; 02258324
	.word    0xE3A0001E          ; 02258328
	.word    0xEA000086          ; 0225832C
	.word    0xE5D90006          ; 02258330
	.word    0xE1A0200A          ; 02258334
	.word    0xE1A0A007          ; 02258338
	.word    0xE1A0308A          ; 0225833C
	.word    0xE18670B3          ; 02258340
	.word    0xE1100A18          ; 02258344
	.word    0x0A000004          ; 02258348
	.word    0xE19510F3          ; 0225834C
	.word    0xE1012481          ; 02258350
	.word    0xE5D11074          ; 02258354
	.word    0xE3510004          ; 02258358
	.word    0x018680B3          ; 0225835C
	.word    0xE28A1001          ; 02258360
	.word    0xE1A01801          ; 02258364
	.word    0xE1A0A841          ; 02258368
	.word    0xE35A0005          ; 0225836C
	.word    0xBAFFFFF1          ; 02258370
	.word    0xEAFFFFB8          ; 02258374
	.word    0xE5D90006          ; 02258378
	.word    0xE1A0200A          ; 0225837C
	.word    0xE1A0A007          ; 02258380
	.word    0xE1A0308A          ; 02258384
	.word    0xE18670B3          ; 02258388
	.word    0xE1100A18          ; 0225838C
	.word    0x0A000004          ; 02258390
	.word    0xE19510F3          ; 02258394
	.word    0xE1012481          ; 02258398
	.word    0xE5D11074          ; 0225839C
	.word    0xE3510002          ; 022583A0
	.word    0x018680B3          ; 022583A4
	.word    0xE28A1001          ; 022583A8
	.word    0xE1A01801          ; 022583AC
	.word    0xE1A0A841          ; 022583B0
	.word    0xE35A0005          ; 022583B4
	.word    0xBAFFFFF1          ; 022583B8
	.word    0xEAFFFFA6          ; 022583BC
	.word    0xE5D90006          ; 022583C0
	.word    0xE1A0200A          ; 022583C4
	.word    0xE1A0A007          ; 022583C8
	.word    0xE1A0308A          ; 022583CC
	.word    0xE18670B3          ; 022583D0
	.word    0xE1100A18          ; 022583D4
	.word    0x0A000004          ; 022583D8
	.word    0xE19510F3          ; 022583DC
	.word    0xE1012481          ; 022583E0
	.word    0xE5D11074          ; 022583E4
	.word    0xE3510001          ; 022583E8
	.word    0x018680B3          ; 022583EC
	.word    0xE28A1001          ; 022583F0
	.word    0xE1A01801          ; 022583F4
	.word    0xE1A0A841          ; 022583F8
	.word    0xE35A0005          ; 022583FC
	.word    0xBAFFFFF1          ; 02258400
	.word    0xEAFFFF94          ; 02258404
	.word    0xE5D90006          ; 02258408
	.word    0xE1A0200A          ; 0225840C
	.word    0xE1A0A007          ; 02258410
	.word    0xE1A0308A          ; 02258414
	.word    0xE18670B3          ; 02258418
	.word    0xE1100A18          ; 0225841C
	.word    0x0A000004          ; 02258420
	.word    0xE19510F3          ; 02258424
	.word    0xE1012481          ; 02258428
	.word    0xE5D11074          ; 0225842C
	.word    0xE3510005          ; 02258430
	.word    0x018680B3          ; 02258434
	.word    0xE28A1001          ; 02258438
	.word    0xE1A01801          ; 0225843C
	.word    0xE1A0A841          ; 02258440
	.word    0xE35A0005          ; 02258444
	.word    0xBAFFFFF1          ; 02258448
	.word    0xEAFFFF82          ; 0225844C
	.word    0xE5D90006          ; 02258450
	.word    0xE1A03007          ; 02258454
	.word    0xE1A02083          ; 02258458
	.word    0xE18670B2          ; 0225845C
	.word    0xE1100318          ; 02258460
	.word    0x0A000005          ; 02258464
	.word    0xE19510F2          ; 02258468
	.word    0xE101A481          ; 0225846C
	.word    0xE5D11074          ; 02258470
	.word    0xE3510000          ; 02258474
	.word    0x13510003          ; 02258478
	.word    0x118680B2          ; 0225847C
	.word    0xE2831001          ; 02258480
	.word    0xE1A01801          ; 02258484
	.word    0xE1A03841          ; 02258488
	.word    0xE3530005          ; 0225848C
	.word    0xBAFFFFF0          ; 02258490
	.word    0xEAFFFF70          ; 02258494
	.word    0xE1A02007          ; 02258498
	.word    0xE1A00082          ; 0225849C
	.word    0xE19610F0          ; 022584A0
	.word    0xE3510000          ; 022584A4
	.word    0x0A000005          ; 022584A8
	.word    0xE59F0160          ; 022584AC
	.word    0xE2611000          ; 022584B0
	.word    0xE5902000          ; 022584B4
	.word    0xE0821001          ; 022584B8
	.word    0xE5801000          ; 022584BC
	.word    0xEA000004          ; 022584C0
	.word    0xE2820001          ; 022584C4
	.word    0xE1A00800          ; 022584C8
	.word    0xE1A02840          ; 022584CC
	.word    0xE3520005          ; 022584D0
	.word    0xBAFFFFF0          ; 022584D4
	.word    0xE5D93006          ; 022584D8
	.word    0xE59F1134          ; 022584DC
	.word    0xE3A04000          ; 022584E0
	.word    0xE1130418          ; 022584E4
	.word    0x11A02084          ; 022584E8
	.word    0x119600F2          ; 022584EC
	.word    0x13500000          ; 022584F0
	.word    0xE2840001          ; 022584F4
	.word    0xE1A00800          ; 022584F8
	.word    0xE1A04840          ; 022584FC
	.word    0x118610B2          ; 02258500
	.word    0xE3540005          ; 02258504
	.word    0xBAFFFFF5          ; 02258508
	.word    0xE1DD21F8          ; 0225850C
	.word    0xE1DD11FA          ; 02258510
	.word    0xE1DD01FC          ; 02258514
	.word    0xE58D2000          ; 02258518
	.word    0xE58D1004          ; 0225851C
	.word    0xE58D0008          ; 02258520
	.word    0xE3E04000          ; 02258524
	.word    0xE1DD21F4          ; 02258528
	.word    0xE1DD31F6          ; 0225852C
	.word    0xE1A01007          ; 02258530
	.word    0xE3A00016          ; 02258534
	.word    0xE58D400C          ; 02258538
	.word    0xEBFFFC2D          ; 0225853C
	.word    0xE1A01007          ; 02258540
	.word    0xE3A0001F          ; 02258544
	.word    0xE3A0201E          ; 02258548
	.word    0xEBFFFC29          ; 0225854C
.loc_02258550:
	mov      r1, r7                   ; 02258550 0710a0e1
	mov      r0, #0x24                ; 02258554 2400a0e3
	bl       Sub_022575F8             ; 02258558 26fcffeb
	mov      r1, r7                   ; 0225855C 0710a0e1
	mov      r2, r7                   ; 02258560 0720a0e1
	mov      r0, #0x10                ; 02258564 1000a0e3
	bl       Sub_022575F8             ; 02258568 22fcffeb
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
	bl       Sub_02250A94             ; 022585AC 38e1ffeb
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
	bl       Sub_022575F8             ; 022585D8 06fcffeb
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
	bl       Sub_022575F8             ; 02258654 e7fbffeb
	mov      r8, #2                   ; 02258658 0280a0e3
	mov      r0, r8                   ; 0225865C 0800a0e1
	mov      r1, r5                   ; 02258660 0510a0e1
	bl       Sub_022575F8             ; 02258664 e3fbffeb
	mov      r7, #0x3c                ; 02258668 3c70a0e3
	str      r7, [sp]                 ; 0225866C 00708de5
	mov      r0, fp                   ; 02258670 0b00a0e1
	mov      r1, r5                   ; 02258674 0510a0e1
	mov      r2, #5                   ; 02258678 0520a0e3
	mov      r3, fp                   ; 0225867C 0b30a0e1
	str      r5, [sp, #4]             ; 02258680 04508de5
	bl       Sub_022575F8             ; 02258684 dbfbffeb
	mov      r0, r4                   ; 02258688 0400a0e1
	mov      r1, r5                   ; 0225868C 0510a0e1
	mov      r2, r6                   ; 02258690 0620a0e1
	bl       Sub_022575F8             ; 02258694 d7fbffeb
	str      r7, [sp]                 ; 02258698 00708de5
	mov      r0, fp                   ; 0225869C 0b00a0e1
	mov      r1, r5                   ; 022586A0 0510a0e1
	mov      r2, #6                   ; 022586A4 0620a0e3
	mov      r3, fp                   ; 022586A8 0b30a0e1
	str      r5, [sp, #4]             ; 022586AC 04508de5
	bl       Sub_022575F8             ; 022586B0 d0fbffeb
	mov      r0, r4                   ; 022586B4 0400a0e1
	mov      r1, r5                   ; 022586B8 0510a0e1
	mov      r2, r6                   ; 022586BC 0620a0e1
	bl       Sub_022575F8             ; 022586C0 ccfbffeb
	str      r6, [sp]                 ; 022586C4 00608de5
	mov      r0, fp                   ; 022586C8 0b00a0e1
	mov      r1, r5                   ; 022586CC 0510a0e1
	mov      r2, #7                   ; 022586D0 0720a0e3
	mov      r3, fp                   ; 022586D4 0b30a0e1
	str      r5, [sp, #4]             ; 022586D8 04508de5
	bl       Sub_022575F8             ; 022586DC c5fbffeb
	mov      r0, r8                   ; 022586E0 0800a0e1
	mov      r1, r5                   ; 022586E4 0510a0e1
	bl       Sub_022575F8             ; 022586E8 c2fbffeb
	bl       Sub_02252914             ; 022586EC 88e8ffeb
	cmp      r0, #0                   ; 022586F0 000050e3
	str      sl, [sp]                 ; 022586F4 00a08de5
	mov      r0, fp                   ; 022586F8 0b00a0e1
	mov      r1, r5                   ; 022586FC 0510a0e1
	mov      r3, r5                   ; 02258700 0530a0e1
	beq      .loc_02258734            ; 02258704 0a00000a
	mov      r2, #9                   ; 02258708 0920a0e3
	str      r5, [sp, #4]             ; 0225870C 04508de5
	bl       Sub_022575F8             ; 02258710 b8fbffeb
	mov      r0, r8                   ; 02258714 0800a0e1
	mov      r1, r5                   ; 02258718 0510a0e1
	bl       Sub_022575F8             ; 0225871C b5fbffeb
	ldr      r0, [pc, #-0x108]        ; 02258720 08011fe5
	ldr      r1, [r0]                 ; 02258724 001090e5
	orr      r1, r1, #1               ; 02258728 011081e3
	str      r1, [r0]                 ; 0225872C 001080e5
	b        .loc_0225874C            ; 02258730 050000ea
.loc_02258734:
	mov      r2, #8                   ; 02258734 0820a0e3
	str      r5, [sp, #4]             ; 02258738 04508de5
	bl       Sub_022575F8             ; 0225873C adfbffeb
	mov      r0, r8                   ; 02258740 0800a0e1
	mov      r1, r5                   ; 02258744 0510a0e1
	bl       Sub_022575F8             ; 02258748 aafbffeb
.loc_0225874C:
	b        .loc_02257EA0            ; 0225874C d3fdffea
.loc_02258750:
	ldrsh    r2, [sb, #4]             ; 02258750 f420d9e1
	mov      r1, r5                   ; 02258754 0510a0e1
	mov      r0, #0x21                ; 02258758 2100a0e3
	bl       Sub_022575F8             ; 0225875C a5fbffeb
	mov      r1, r5                   ; 02258760 0510a0e1
	mov      r0, r4                   ; 02258764 0400a0e1
	mov      r2, #0xf                 ; 02258768 0f20a0e3
	bl       Sub_022575F8             ; 0225876C a1fbffeb
	mov      r0, #0x3c                ; 02258770 3c00a0e3
	str      r0, [sp]                 ; 02258774 00008de5
	mov      r1, r5                   ; 02258778 0510a0e1
	mov      r3, r5                   ; 0225877C 0530a0e1
	mov      r0, fp                   ; 02258780 0b00a0e1
	mov      r2, #0x1b                ; 02258784 1b20a0e3
	str      r5, [sp, #4]             ; 02258788 04508de5
	bl       Sub_022575F8             ; 0225878C 99fbffeb
	mov      r0, #2                   ; 02258790 0200a0e3
	mov      r1, r5                   ; 02258794 0510a0e1
	bl       Sub_022575F8             ; 02258798 96fbffeb
	ldrsh    r2, [sb, #4]             ; 0225879C f420d9e1
	mov      r0, #0xd                 ; 022587A0 0d00a0e3
	mov      r1, r5                   ; 022587A4 0510a0e1
.loc_022587A8:
	bl       Sub_022575F8             ; 022587A8 92fbffeb
	mov      r1, r5                   ; 022587AC 0510a0e1
.loc_022587B0:
	mov      r0, #0x25                ; 022587B0 2500a0e3
.loc_022587B4:
	bl       Sub_022575F8             ; 022587B4 8ffbffeb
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


Sub_022587F4::
; Leaf function (calls nothing)
; arm at 0x022587F4, 0xA0 bytes
; called from 0 known site(s)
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


Sub_02258894::
; Contains a loop
; arm at 0x02258894, 0x304 bytes
; calls: Sub_02251478, Sub_022510A8, Sub_02251784, Sub_02250E04, Sub_02258894
; called from 1 known site(s)
	.arm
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
	bl       Sub_02251478             ; 022588BC ede2ffeb
	lsl      r1, sl, #1               ; 022588C0 8a10a0e1
	strh     r0, [r6, r1]             ; 022588C4 b10086e1
	ldr      r0, [pc, #0x2c0]         ; 022588C8 c0029fe5
	b        .loc_022588EC            ; 022588CC 060000ea
.loc_022588D0:
	ldr      r1, [pc, #0x2bc]         ; 022588D0 bc129fe5
	ldrsh    r1, [r1, r2]             ; 022588D4 f21091e1
	mov      r2, r7                   ; 022588D8 0720a0e1
	bl       Sub_02251478             ; 022588DC e5e2ffeb
	lsl      r1, sl, #1               ; 022588E0 8a10a0e1
	strh     r0, [r6, r1]             ; 022588E4 b10086e1
	ldr      r0, [pc, #0x2a4]         ; 022588E8 a4029fe5
.loc_022588EC:
	ldrsh    r1, [r0, r1]             ; 022588EC f11090e1
	mov      r0, r8                   ; 022588F0 0800a0e1
	mov      r2, r7                   ; 022588F4 0720a0e1
	bl       Sub_022510A8             ; 022588F8 eae1ffeb
	str      r0, [r5, sl, lsl #2]     ; 022588FC 0a0185e7
	mov      r0, #0                   ; 02258900 0000a0e3
	str      r0, [r4, sl, lsl #2]     ; 02258904 0a0184e7
	mov      r0, r8                   ; 02258908 0800a0e1
	mov      r1, r7                   ; 0225890C 0710a0e1
	bl       Sub_02251784             ; 02258910 9be3ffeb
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
	bl       Sub_02250E04             ; 0225895C 28e1ffeb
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
	bl       Sub_02250E04             ; 02258990 1be1ffeb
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
	blt      Sub_02258894             ; 022589FC a4ffffba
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
	bl       Sub_02251478             ; 02258A40 8ce2ffeb
	lsl      r1, sl, #1               ; 02258A44 8a10a0e1
	strh     r0, [r6, r1]             ; 02258A48 b10086e1
	ldr      r0, [pc, #0x13c]         ; 02258A4C 3c019fe5
	b        .loc_02258A70            ; 02258A50 060000ea
.loc_02258A54:
	ldr      r1, [pc, #0x138]         ; 02258A54 38119fe5
	ldrsh    r1, [r1, r2]             ; 02258A58 f21091e1
	mov      r2, r7                   ; 02258A5C 0720a0e1
	bl       Sub_02251478             ; 02258A60 84e2ffeb
	lsl      r1, sl, #1               ; 02258A64 8a10a0e1
	strh     r0, [r6, r1]             ; 02258A68 b10086e1
	ldr      r0, [pc, #0x120]         ; 02258A6C 20019fe5
.loc_02258A70:
	ldrsh    r1, [r0, r1]             ; 02258A70 f11090e1
	mov      r0, r8                   ; 02258A74 0800a0e1
	mov      r2, r7                   ; 02258A78 0720a0e1
	bl       Sub_022510A8             ; 02258A7C 89e1ffeb
	str      r0, [r5, sl, lsl #2]     ; 02258A80 0a0185e7
	mov      r0, #0                   ; 02258A84 0000a0e3
	str      r0, [r4, sl, lsl #2]     ; 02258A88 0a0184e7
	mov      r0, r8                   ; 02258A8C 0800a0e1
	mov      r1, r7                   ; 02258A90 0710a0e1
	bl       Sub_02251784             ; 02258A94 3ae3ffeb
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
	bl       Sub_02250E04             ; 02258AE0 c7e0ffeb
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
	bl       Sub_02250E04             ; 02258B14 bae0ffeb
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


Sub_02258B98::
; Leaf function (calls nothing)
; arm at 0x02258B98, 0x3C bytes
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02258B98 f04f2de9
	sub      sp, sp, #0xb4            ; 02258B9C b4d04de2
	mov      r8, r0                   ; 02258BA0 0080a0e1
	ldrsh    r0, [r8, #2]             ; 02258BA4 f200d8e1
	mov      r7, r1                   ; 02258BA8 0170a0e1
	mov      r6, r3                   ; 02258BAC 0360a0e1
	str      r2, [sp, #0x40]          ; 02258BB0 40208de5
	ldr      r5, [sp, #0xd8]          ; 02258BB4 d8509de5
	bl       Sub_020AC828             ; 02258BB8 1a4ff9eb
	mov      fp, #0                   ; 02258BBC 00b0a0e3
	str      r0, [sp, #0x1c]          ; 02258BC0 1c008de5
	mov      r4, fp                   ; 02258BC4 0b40a0e1
	add      r3, sp, #0x94            ; 02258BC8 94308de2
	add      r1, sp, #0x9e            ; 02258BCC 9e108de2
	add      ip, sp, #0x58            ; 02258BD0 58c08de2


Sub_02258BD4::
; General logic (not yet identified)
; arm at 0x02258BD4, 0x2588 bytes
; calls: Sub_02258BD4, Sub_022575F8
; called from 1 known site(s)
	.arm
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
	blt      Sub_02258BD4             ; 02258C10 efffffba
	cmp      r7, #0x10                ; 02258C14 100057e3
	addls    pc, pc, r7, lsl #2       ; 02258C18 07f18f90
	b        .loc_0225B124            ; 02258C1C 400900ea
	.word    0xEA00000F          ; 02258C20
	.word    0xEA000304          ; 02258C24
	.word    0xEA00045C          ; 02258C28
	.word    0xEA000595          ; 02258C2C
	.word    0xEA000594          ; 02258C30
	.word    0xEA000593          ; 02258C34
	.word    0xEA000605          ; 02258C38
	.word    0xEA000655          ; 02258C3C
	.word    0xEA000654          ; 02258C40
	.word    0xEA000653          ; 02258C44
	.word    0xEA000652          ; 02258C48
	.word    0xEA000651          ; 02258C4C
	.word    0xEA00076D          ; 02258C50
	.word    0xEA0007E8          ; 02258C54
	.word    0xEA0008FD          ; 02258C58
	.word    0xEA000845          ; 02258C5C
	.word    0xEA0008C8          ; 02258C60
	.word    0xE1A00005          ; 02258C64
	.word    0xE1A01004          ; 02258C68
	.word    0xE28DA080          ; 02258C6C
	.word    0xE3A09000          ; 02258C70
	.word    0xEBFFDDDE          ; 02258C74
	.word    0xE28D1080          ; 02258C78
	.word    0xE58D1000          ; 02258C7C
	.word    0xE28D106C          ; 02258C80
	.word    0xE58D1004          ; 02258C84
	.word    0xE5D8100B          ; 02258C88
	.word    0xE28D30A8          ; 02258C8C
	.word    0xE58D1008          ; 02258C90
	.word    0xE5D86006          ; 02258C94
	.word    0xE1D810F4          ; 02258C98
	.word    0xE1D820F2          ; 02258C9C
	.word    0xE0000006          ; 02258CA0
	.word    0xE20000FF          ; 02258CA4
	.word    0xEBFFFED1          ; 02258CA8
	.word    0xE59F6E4C          ; 02258CAC
	.word    0xE59F1E4C          ; 02258CB0
	.word    0xE1A02004          ; 02258CB4
	.word    0xE79A0102          ; 02258CB8
	.word    0xE28D706C          ; 02258CBC
	.word    0xE3500000          ; 02258CC0
	.word    0xE2820001          ; 02258CC4
	.word    0xE1A00800          ; 02258CC8
	.word    0x07819102          ; 02258CCC
	.word    0xE1A02840          ; 02258CD0
	.word    0xE3520005          ; 02258CD4
	.word    0xBAFFFFF6          ; 02258CD8
	.word    0xE3550000          ; 02258CDC
	.word    0x0A00012B          ; 02258CE0
	.word    0xE1DD2BF0          ; 02258CE4
	.word    0xE3520000          ; 02258CE8
	.word    0x01DD0AFE          ; 02258CEC
	.word    0x03500000          ; 02258CF0
	.word    0x01DD0AFC          ; 02258CF4
	.word    0x03500000          ; 02258CF8
	.word    0x01DD0AF8          ; 02258CFC
	.word    0x03500000          ; 02258D00
	.word    0x01DD0AFA          ; 02258D04
	.word    0x03500000          ; 02258D08
	.word    0x0A000009          ; 02258D0C
	.word    0xE1DD3AFC          ; 02258D10
	.word    0xE3A00005          ; 02258D14
	.word    0xE3A01000          ; 02258D18
	.word    0xE58D3000          ; 02258D1C
	.word    0xE1DD3AFE          ; 02258D20
	.word    0xE58D3004          ; 02258D24
	.word    0xE58D2008          ; 02258D28
	.word    0xE1DD2AF8          ; 02258D2C
	.word    0xE1DD3AFA          ; 02258D30
	.word    0xEBFFFA2F          ; 02258D34
	.word    0xE59D007C          ; 02258D38
	.word    0xE3A0100A          ; 02258D3C
	.word    0xE3500000          ; 02258D40
	.word    0x059D0078          ; 02258D44
	.word    0xE59F2DB8          ; 02258D48
	.word    0x03500000          ; 02258D4C
	.word    0x059D0074          ; 02258D50
	.word    0x03500000          ; 02258D54
	.word    0x059D006C          ; 02258D58
	.word    0x03500000          ; 02258D5C
	.word    0x1A000002          ; 02258D60
	.word    0xE59D0070          ; 02258D64
	.word    0xE3500000          ; 02258D68
	.word    0x0A000015          ; 02258D6C
	.word    0xE596000C          ; 02258D70
	.word    0xE1C010B0          ; 02258D74
	.word    0xE3A00000          ; 02258D78
	.word    0xE596100C          ; 02258D7C
	.word    0xE0811080          ; 02258D80
	.word    0xE1C190B2          ; 02258D84
	.word    0xE7971100          ; 02258D88
	.word    0xE3510000          ; 02258D8C
	.word    0x1596100C          ; 02258D90
	.word    0x10811080          ; 02258D94
	.word    0xE2800001          ; 02258D98
	.word    0xE1A00800          ; 02258D9C
	.word    0x11C120B2          ; 02258DA0
	.word    0xE1A00840          ; 02258DA4
	.word    0xE3500005          ; 02258DA8
	.word    0xE59F1D4C          ; 02258DAC
	.word    0xBAFFFFF1          ; 02258DB0
	.word    0xE591000C          ; 02258DB4
	.word    0xE1C090BC          ; 02258DB8
	.word    0xE591000C          ; 02258DBC
	.word    0xE2800010          ; 02258DC0
	.word    0xE581000C          ; 02258DC4
	.word    0xE1DD0AFC          ; 02258DC8
	.word    0xE3A0A000          ; 02258DCC
	.word    0xE1A0100A          ; 02258DD0
	.word    0xE58D0000          ; 02258DD4
	.word    0xE1DD2AFE          ; 02258DD8
	.word    0xE3A00006          ; 02258DDC
	.word    0xE28D90A8          ; 02258DE0
	.word    0xE58D2004          ; 02258DE4
	.word    0xE1DD2BF0          ; 02258DE8
	.word    0xE58D2008          ; 02258DEC
	.word    0xE58DA00C          ; 02258DF0
	.word    0xE1DD2AF8          ; 02258DF4
	.word    0xE1DD3AFA          ; 02258DF8
	.word    0xEBFFF9FD          ; 02258DFC
	.word    0xE1A0100A          ; 02258E00
	.word    0xE3A00018          ; 02258E04
	.word    0xEBFFF9FA          ; 02258E08
	.word    0xE1A0100A          ; 02258E0C
	.word    0xE3A0000C          ; 02258E10
	.word    0xEBFFF9F7          ; 02258E14
	.word    0xE59F0CEC          ; 02258E18
	.word    0xE59F7CEC          ; 02258E1C
	.word    0xE59FBCEC          ; 02258E20
	.word    0xE1CDA9BA          ; 02258E24
	.word    0xE1CDA9B8          ; 02258E28
	.word    0xE1CDAAB4          ; 02258E2C
	.word    0xE1CDA9B6          ; 02258E30
	.word    0xE1CDA9B4          ; 02258E34
	.word    0xE1CDA9BC          ; 02258E38
	.word    0xE1CDAAB6          ; 02258E3C
	.word    0xE1CDAAB2          ; 02258E40
	.word    0xE1CDAAB0          ; 02258E44
	.word    0xE1CDA9BE          ; 02258E48
	.word    0xE58DA068          ; 02258E4C
	.word    0xE58DA064          ; 02258E50
	.word    0xE58DA060          ; 02258E54
	.word    0xE58DA05C          ; 02258E58
	.word    0xE58DA058          ; 02258E5C
	.word    0xE2406004          ; 02258E60
	.word    0xE1A0008A          ; 02258E64
	.word    0xE19920F0          ; 02258E68
	.word    0xE3520000          ; 02258E6C
	.word    0xDA000016          ; 02258E70
	.word    0xE1520006          ; 02258E74
	.word    0xAA000014          ; 02258E78
	.word    0xE19B10F0          ; 02258E7C
	.word    0xE3A00F45          ; 02258E80
	.word    0xE1017081          ; 02258E84
	.word    0xE5910034          ; 02258E88
	.word    0xE0500002          ; 02258E8C
	.word    0x4A00000E          ; 02258E90
	.word    0xE1D107D9          ; 02258E94
	.word    0xE3500000          ; 02258E98
	.word    0x0A00000B          ; 02258E9C
	.word    0xEBFFE3CD          ; 02258EA0
	.word    0xE3500001          ; 02258EA4
	.word    0x1A000008          ; 02258EA8
	.word    0xE59F1C58          ; 02258EAC
	.word    0xE1A0208A          ; 02258EB0
	.word    0xE28D0094          ; 02258EB4
	.word    0xE18010B2          ; 02258EB8
	.word    0xE19920F2          ; 02258EBC
	.word    0xE3A01001          ; 02258EC0
	.word    0xE28D0044          ; 02258EC4
	.word    0xE780110A          ; 02258EC8
	.word    0xE0844002          ; 02258ECC
	.word    0xE28A0001          ; 02258ED0
	.word    0xE1A00800          ; 02258ED4
	.word    0xE1A0A840          ; 02258ED8
	.word    0xE35A0005          ; 02258EDC
	.word    0xBAFFFFDF          ; 02258EE0
	.word    0xE3540000          ; 02258EE4
	.word    0xE28D609E          ; 02258EE8
	.word    0xE3E09000          ; 02258EEC
	.word    0xE3A07F45          ; 02258EF0
	.word    0xE3A0B001          ; 02258EF4
	.word    0x0A00003E          ; 02258EF8
	.word    0xE1DD29F8          ; 02258EFC
	.word    0xE1DD19FA          ; 02258F00
	.word    0xE1DD09FC          ; 02258F04
	.word    0xE58D2000          ; 02258F08
	.word    0xE58D1004          ; 02258F0C
	.word    0xE58D0008          ; 02258F10
	.word    0xE1DD29F4          ; 02258F14
	.word    0xE1DD39F6          ; 02258F18
	.word    0xE3A01000          ; 02258F1C
	.word    0xE3A00009          ; 02258F20
	.word    0xE58D900C          ; 02258F24
	.word    0xEBFFF9B2          ; 02258F28
	.word    0xE3A01000          ; 02258F2C
	.word    0xE1A0200B          ; 02258F30
	.word    0xE3A00010          ; 02258F34
	.word    0xEBFFF9AE          ; 02258F38
	.word    0xE1D800F4          ; 02258F3C
	.word    0xE59F1BD0          ; 02258F40
	.word    0xE1620780          ; 02258F44
	.word    0xE1A00004          ; 02258F48
	.word    0xE7D14002          ; 02258F4C
	.word    0xEBF72B56          ; 02258F50
	.word    0xE1A01000          ; 02258F54
	.word    0xE59F0BBC          ; 02258F58
	.word    0xEBF72DDD          ; 02258F5C
	.word    0xEBF72CFC          ; 02258F60
	.word    0xE1A01084          ; 02258F64
	.word    0xE18600B1          ; 02258F68
	.word    0xE19600F1          ; 02258F6C
	.word    0xE28D209E          ; 02258F70
	.word    0xE1A03084          ; 02258F74
	.word    0xE3500000          ; 02258F78
	.word    0xD186B0B1          ; 02258F7C
	.word    0xE19210F3          ; 02258F80
	.word    0xE59F0B94          ; 02258F84
	.word    0xE1510000          ; 02258F88
	.word    0xC18200B3          ; 02258F8C
	.word    0xE1DD7AF2          ; 02258F90
	.word    0xE1DD9AF0          ; 02258F94
	.word    0xE1DDA9FE          ; 02258F98
	.word    0xE1DD6AF4          ; 02258F9C
	.word    0xE58D7000          ; 02258FA0
	.word    0xE1DD4AF6          ; 02258FA4
	.word    0xE58D6004          ; 02258FA8
	.word    0xE3A01000          ; 02258FAC
	.word    0xE1A0200A          ; 02258FB0
	.word    0xE1A03009          ; 02258FB4
	.word    0xE58D4008          ; 02258FB8
	.word    0xE3A00011          ; 02258FBC
	.word    0xEBFFF98C          ; 02258FC0
	.word    0xE58D7000          ; 02258FC4
	.word    0xE58D6004          ; 02258FC8
	.word    0xE58D4008          ; 02258FCC
	.word    0xE3A01000          ; 02258FD0
	.word    0xE1A0200A          ; 02258FD4
	.word    0xE1A03009          ; 02258FD8
	.word    0xE3A00012          ; 02258FDC
	.word    0xE58DB00C          ; 02258FE0
	.word    0xEBFFF983          ; 02258FE4
	.word    0xE3A01000          ; 02258FE8
	.word    0xE1A02001          ; 02258FEC
	.word    0xE3A00010          ; 02258FF0
	.word    0xEBFFF97F          ; 02258FF4
	.word    0xE1D800F2          ; 02258FF8
	.word    0xE3A0A000          ; 02258FFC
	.word    0xE1CDA9BC          ; 02259000
	.word    0xE1CDA9BA          ; 02259004
	.word    0xE1CDA9B8          ; 02259008
	.word    0xE1CDA9B6          ; 0225900C
	.word    0xE1CDA9B4          ; 02259010
	.word    0xEBFF9753          ; 02259014
	.word    0xE3500000          ; 02259018
	.word    0xDA000840          ; 0225901C
	.word    0xE59F7AEC          ; 02259020
	.word    0xE59F6AE4          ; 02259024
	.word    0xE59FBAF4          ; 02259028
	.word    0xE59F0AF4          ; 0225902C
	.word    0xE1A0900A          ; 02259030
	.word    0xE5900000          ; 02259034
	.word    0xE3500000          ; 02259038
	.word    0x0A000003          ; 0225903C
	.word    0xE3550000          ; 02259040
	.word    0x026A0004          ; 02259044
	.word    0x01A00800          ; 02259048
	.word    0x01A09840          ; 0225904C
	.word    0xE1A01089          ; 02259050
	.word    0xE28D00A8          ; 02259054
	.word    0xE19000F1          ; 02259058
	.word    0xE3500000          ; 0225905C
	.word    0x128D0080          ; 02259060
	.word    0x17900109          ; 02259064
	.word    0x13500000          ; 02259068
	.word    0x0A000020          ; 0225906C
	.word    0xE1D800F2          ; 02259070
	.word    0xEBFF973B          ; 02259074
	.word    0xE1A01089          ; 02259078
	.word    0xE19720F1          ; 0225907C
	.word    0xE3A01F45          ; 02259080
	.word    0xE1016182          ; 02259084
	.word    0xE1D11DFE          ; 02259088
	.word    0xE3510064          ; 0225908C
	.word    0xA3A00000          ; 02259090
	.word    0xE2611064          ; 02259094
	.word    0xE0010190          ; 02259098
	.word    0xE0C2019B          ; 0225909C
	.word    0xE1A00FA1          ; 022590A0
	.word    0xE08022C2          ; 022590A4
	.word    0xE1A04802          ; 022590A8
	.word    0xEBFFDAD5          ; 022590AC
	.word    0xE0C2109B          ; 022590B0
	.word    0xE1A01FA0          ; 022590B4
	.word    0xE08122C2          ; 022590B8
	.word    0xE3A01064          ; 022590BC
	.word    0xE0C32291          ; 022590C0
	.word    0xE0402002          ; 022590C4
	.word    0xE1520844          ; 022590C8
	.word    0xAA000008          ; 022590CC
	.word    0xE1A02089          ; 022590D0
	.word    0xE19710F2          ; 022590D4
	.word    0xE3A00F45          ; 022590D8
	.word    0xE1006081          ; 022590DC
	.word    0xE1D007D8          ; 022590E0
	.word    0xE3500000          ; 022590E4
	.word    0x059F1A3C          ; 022590E8
	.word    0x028D0094          ; 022590EC
	.word    0x018010B2          ; 022590F0
	.word    0xE28A0001          ; 022590F4
	.word    0xE1A00800          ; 022590F8
	.word    0xE1A0A840          ; 022590FC
	.word    0xE35A0005          ; 02259100
	.word    0xBAFFFFC8          ; 02259104
	.word    0xE1DD49FC          ; 02259108
	.word    0xE3A05000          ; 0225910C
	.word    0xE3540000          ; 02259110
	.word    0x01DD09FA          ; 02259114
	.word    0x03500000          ; 02259118
	.word    0x01DD09F8          ; 0225911C
	.word    0x03500000          ; 02259120
	.word    0x01DD09F4          ; 02259124
	.word    0x03500000          ; 02259128
	.word    0x1A000002          ; 0225912C
	.word    0xE1DD09F6          ; 02259130
	.word    0xE3500000          ; 02259134
	.word    0x0A0007F9          ; 02259138
	.word    0xE1DD79F8          ; 0225913C
	.word    0xE1DD69FA          ; 02259140
	.word    0xE1DD89F6          ; 02259144
	.word    0xE1DD99F4          ; 02259148
	.word    0xE58D7000          ; 0225914C
	.word    0xE58D6004          ; 02259150
	.word    0xE1A01005          ; 02259154
	.word    0xE1A02009          ; 02259158
	.word    0xE1A03008          ; 0225915C
	.word    0xE58D4008          ; 02259160
	.word    0xE3A00005          ; 02259164
	.word    0xEBFFF922          ; 02259168
	.word    0xE58D7000          ; 0225916C
	.word    0xE58D6004          ; 02259170
	.word    0xE58D4008          ; 02259174
	.word    0xE2454001          ; 02259178
	.word    0xE1A01005          ; 0225917C
	.word    0xE1A02009          ; 02259180
	.word    0xE1A03008          ; 02259184
	.word    0xE3A0000A          ; 02259188
	.word    0xE58D400C          ; 0225918C
	.word    0xEA00043B          ; 02259190
	.word    0xE1DD2BF0          ; 02259194
	.word    0xE3520000          ; 02259198
	.word    0x01DD0AFE          ; 0225919C
	.word    0x03500000          ; 022591A0
	.word    0x01DD0AFC          ; 022591A4
	.word    0x03500000          ; 022591A8
	.word    0x01DD0AF8          ; 022591AC
	.word    0x03500000          ; 022591B0
	.word    0x01DD0AFA          ; 022591B4
	.word    0x03500000          ; 022591B8
	.word    0x0A000009          ; 022591BC
	.word    0xE1DD3AFC          ; 022591C0
	.word    0xE3A00011          ; 022591C4
	.word    0xE3A01000          ; 022591C8
	.word    0xE58D3000          ; 022591CC
	.word    0xE1DD3AFE          ; 022591D0
	.word    0xE58D3004          ; 022591D4
	.word    0xE58D2008          ; 022591D8
	.word    0xE1DD2AF8          ; 022591DC
	.word    0xE1DD3AFA          ; 022591E0
	.word    0xEBFFF903          ; 022591E4
	.word    0xE59D007C          ; 022591E8
	.word    0xE59F2914          ; 022591EC
	.word    0xE3500000          ; 022591F0
	.word    0x059D0078          ; 022591F4
	.word    0xE3A01016          ; 022591F8
	.word    0x03500000          ; 022591FC
	.word    0x059D0074          ; 02259200
	.word    0x03500000          ; 02259204
	.word    0x059D006C          ; 02259208
	.word    0x03500000          ; 0225920C
	.word    0x1A000002          ; 02259210
	.word    0xE59D0070          ; 02259214
	.word    0xE3500000          ; 02259218
	.word    0x0A000015          ; 0225921C
	.word    0xE596000C          ; 02259220
	.word    0xE1C010B0          ; 02259224
	.word    0xE3A00000          ; 02259228
	.word    0xE596100C          ; 0225922C
	.word    0xE0811080          ; 02259230
	.word    0xE1C190B2          ; 02259234
	.word    0xE7971100          ; 02259238
	.word    0xE3510000          ; 0225923C
	.word    0x1596100C          ; 02259240
	.word    0x10811080          ; 02259244
	.word    0xE2800001          ; 02259248
	.word    0xE1A00800          ; 0225924C
	.word    0x11C120B2          ; 02259250
	.word    0xE1A00840          ; 02259254
	.word    0xE3500005          ; 02259258
	.word    0xE59F189C          ; 0225925C
	.word    0xBAFFFFF1          ; 02259260
	.word    0xE591000C          ; 02259264
	.word    0xE1C090BC          ; 02259268
	.word    0xE591000C          ; 0225926C
	.word    0xE2800010          ; 02259270
	.word    0xE581000C          ; 02259274
	.word    0xE1DD0AFC          ; 02259278
	.word    0xE3A09000          ; 0225927C
	.word    0xE1A01009          ; 02259280
	.word    0xE58D0000          ; 02259284
	.word    0xE1DD2AFE          ; 02259288
	.word    0xE3A00012          ; 0225928C
	.word    0xE28D70A8          ; 02259290
	.word    0xE58D2004          ; 02259294
	.word    0xE1DD2BF0          ; 02259298
	.word    0xE58D2008          ; 0225929C
	.word    0xE58D900C          ; 022592A0
	.word    0xE1DD2AF8          ; 022592A4
	.word    0xE1DD3AFA          ; 022592A8
	.word    0xEBFFF8D1          ; 022592AC
	.word    0xE1A01009          ; 022592B0
	.word    0xE3A00018          ; 022592B4
	.word    0xEBFFF8CE          ; 022592B8
	.word    0xE1A01009          ; 022592BC
	.word    0xE3A0000C          ; 022592C0
	.word    0xEBFFF8CB          ; 022592C4
	.word    0xE59F083C          ; 022592C8
	.word    0xE59FB83C          ; 022592CC
	.word    0xE1CD99BA          ; 022592D0
	.word    0xE1CD99B8          ; 022592D4
	.word    0xE1CD9AB4          ; 022592D8
	.word    0xE1CD99B6          ; 022592DC
	.word    0xE1CD99B4          ; 022592E0
	.word    0xE1CD99BC          ; 022592E4
	.word    0xE1CD9AB6          ; 022592E8
	.word    0xE1CD9AB2          ; 022592EC
	.word    0xE1CD9AB0          ; 022592F0
	.word    0xE1CD99BE          ; 022592F4
	.word    0xE58D9068          ; 022592F8
	.word    0xE58D9064          ; 022592FC
	.word    0xE58D9060          ; 02259300
	.word    0xE58D905C          ; 02259304
	.word    0xE58D9058          ; 02259308
	.word    0xE2406004          ; 0225930C
	.word    0xE59F0810          ; 02259310
	.word    0xE1A0A009          ; 02259314
	.word    0xE5900000          ; 02259318
	.word    0xE3500000          ; 0225931C
	.word    0x0A000003          ; 02259320
	.word    0xE3550000          ; 02259324
	.word    0x02690004          ; 02259328
	.word    0x01A00800          ; 0225932C
	.word    0x01A0A840          ; 02259330
	.word    0xE1A0208A          ; 02259334
	.word    0xE19700F2          ; 02259338
	.word    0xE3500000          ; 0225933C
	.word    0xDA000017          ; 02259340
	.word    0xE1500006          ; 02259344
	.word    0xAA000015          ; 02259348
	.word    0xE59F17DC          ; 0225934C
	.word    0xE19120F2          ; 02259350
	.word    0xE3A01F45          ; 02259354
	.word    0xE102B182          ; 02259358
	.word    0xE5921034          ; 0225935C
	.word    0xE0510000          ; 02259360
	.word    0x4A00000E          ; 02259364
	.word    0xE1D207D9          ; 02259368
	.word    0xE3500000          ; 0225936C
	.word    0x0A00000B          ; 02259370
	.word    0xEBFFE298          ; 02259374
	.word    0xE3500001          ; 02259378
	.word    0x1A000008          ; 0225937C
	.word    0xE3A01001          ; 02259380
	.word    0xE28D0058          ; 02259384
	.word    0xE780110A          ; 02259388
	.word    0xE59F1778          ; 0225938C
	.word    0xE1A0208A          ; 02259390
	.word    0xE28D0094          ; 02259394
	.word    0xE18010B2          ; 02259398
	.word    0xE19700F2          ; 0225939C
	.word    0xE0844000          ; 022593A0
	.word    0xE2890001          ; 022593A4
	.word    0xE1A00800          ; 022593A8
	.word    0xE1A09840          ; 022593AC
	.word    0xE3590005          ; 022593B0
	.word    0xBAFFFFD5          ; 022593B4
	.word    0xE3540000          ; 022593B8
	.word    0xE3E06000          ; 022593BC
	.word    0xE3A0B000          ; 022593C0
	.word    0x0A000042          ; 022593C4
	.word    0xE1DD29F8          ; 022593C8
	.word    0xE1DD19FA          ; 022593CC
	.word    0xE1DD09FC          ; 022593D0
	.word    0xE58D2000          ; 022593D4
	.word    0xE58D1004          ; 022593D8
	.word    0xE58D0008          ; 022593DC
	.word    0xE1DD29F4          ; 022593E0
	.word    0xE1DD39F6          ; 022593E4
	.word    0xE1A0100B          ; 022593E8
	.word    0xE3A00015          ; 022593EC
	.word    0xE58D600C          ; 022593F0
	.word    0xEBFFF87F          ; 022593F4
	.word    0xE1A0100B          ; 022593F8
	.word    0xE3A00004          ; 022593FC
	.word    0xE3A02001          ; 02259400
	.word    0xEBFFF87B          ; 02259404
	.word    0xE1D830F4          ; 02259408
	.word    0xE3A01F45          ; 0225940C
	.word    0xE59F2700          ; 02259410
	.word    0xE1610183          ; 02259414
	.word    0xE1A00004          ; 02259418
	.word    0xE7D24001          ; 0225941C
	.word    0xEBF72A22          ; 02259420
	.word    0xE1A01000          ; 02259424
	.word    0xE59F06EC          ; 02259428
	.word    0xEBF72CA9          ; 0225942C
	.word    0xEBF72BC8          ; 02259430
	.word    0xE1A02084          ; 02259434
	.word    0xE28D109E          ; 02259438
	.word    0xE18100B2          ; 0225943C
	.word    0xE19100F2          ; 02259440
	.word    0xE1A03084          ; 02259444
	.word    0xE3500000          ; 02259448
	.word    0xD3A00001          ; 0225944C
	.word    0xD18100B2          ; 02259450
	.word    0xE28D209E          ; 02259454
	.word    0xE19210F3          ; 02259458
	.word    0xE59F06BC          ; 0225945C
	.word    0xE1510000          ; 02259460
	.word    0xC18200B3          ; 02259464
	.word    0xE1DD7AF2          ; 02259468
	.word    0xE1DD9AF0          ; 0225946C
	.word    0xE1DDA9FE          ; 02259470
	.word    0xE1DD6AF4          ; 02259474
	.word    0xE58D7000          ; 02259478
	.word    0xE1DD4AF6          ; 0225947C
	.word    0xE58D6004          ; 02259480
	.word    0xE3A00005          ; 02259484
	.word    0xE58D4008          ; 02259488
	.word    0xE1A0100B          ; 0225948C
	.word    0xE1A0200A          ; 02259490
	.word    0xE1A03009          ; 02259494
	.word    0xEBFFF856          ; 02259498
	.word    0xE58D7000          ; 0225949C
	.word    0xE58D6004          ; 022594A0
	.word    0xE58D4008          ; 022594A4
	.word    0xE3A00001          ; 022594A8
	.word    0xE58D000C          ; 022594AC
	.word    0xE1A0200A          ; 022594B0
	.word    0xE1A03009          ; 022594B4
	.word    0xE3A00006          ; 022594B8
	.word    0xE1A0100B          ; 022594BC
	.word    0xEBFFF84C          ; 022594C0
	.word    0xE3A00004          ; 022594C4
	.word    0xE1A0100B          ; 022594C8
	.word    0xE1A0200B          ; 022594CC
	.word    0xEBFFF848          ; 022594D0
	.word    0xE1D800F2          ; 022594D4
	.word    0xE3A09000          ; 022594D8
	.word    0xE1CD99BC          ; 022594DC
	.word    0xE1CD99BA          ; 022594E0
	.word    0xE1CD99B8          ; 022594E4
	.word    0xE1CD99B6          ; 022594E8
	.word    0xE1CD99B4          ; 022594EC
	.word    0xEBFF961C          ; 022594F0
	.word    0xE3500000          ; 022594F4
	.word    0xDA00005B          ; 022594F8
	.word    0xE59F762C          ; 022594FC
	.word    0xE59F6608          ; 02259500
	.word    0xE59FB618          ; 02259504
	.word    0xE59F0618          ; 02259508
	.word    0xE1A0A009          ; 0225950C
	.word    0xE5900000          ; 02259510
	.word    0xE3500000          ; 02259514
	.word    0x0A000003          ; 02259518
	.word    0xE3550000          ; 0225951C
	.word    0x02690004          ; 02259520
	.word    0x01A00800          ; 02259524
	.word    0x01A0A840          ; 02259528
	.word    0xE1A0108A          ; 0225952C
	.word    0xE28D00A8          ; 02259530
	.word    0xE19000F1          ; 02259534
	.word    0xE3500000          ; 02259538
	.word    0x128D0080          ; 0225953C
	.word    0x1790010A          ; 02259540
	.word    0x13500000          ; 02259544
	.word    0x0A000020          ; 02259548
	.word    0xE1D800F2          ; 0225954C
	.word    0xEBFF9604          ; 02259550
	.word    0xE1A0108A          ; 02259554
	.word    0xE19720F1          ; 02259558
	.word    0xE3A01F45          ; 0225955C
	.word    0xE1016182          ; 02259560
	.word    0xE1D11DFE          ; 02259564
	.word    0xE3510064          ; 02259568
	.word    0xA3A00000          ; 0225956C
	.word    0xE2611064          ; 02259570
	.word    0xE0010190          ; 02259574
	.word    0xE0C2019B          ; 02259578
	.word    0xE1A00FA1          ; 0225957C
	.word    0xE08022C2          ; 02259580
	.word    0xE1A04802          ; 02259584
	.word    0xEBFFD99E          ; 02259588
	.word    0xE0C2109B          ; 0225958C
	.word    0xE1A01FA0          ; 02259590
	.word    0xE08122C2          ; 02259594
	.word    0xE3A01064          ; 02259598
	.word    0xE0C32291          ; 0225959C
	.word    0xE0402002          ; 022595A0
	.word    0xE1520844          ; 022595A4
	.word    0xAA000008          ; 022595A8
	.word    0xE1A0208A          ; 022595AC
	.word    0xE19710F2          ; 022595B0
	.word    0xE3A00F45          ; 022595B4
	.word    0xE1006081          ; 022595B8
	.word    0xE1D007D8          ; 022595BC
	.word    0xE3500000          ; 022595C0
	.word    0x059F1560          ; 022595C4
	.word    0x028D0094          ; 022595C8
	.word    0x018010B2          ; 022595CC
	.word    0xE2890001          ; 022595D0
	.word    0xE1A00800          ; 022595D4
	.word    0xE1A09840          ; 022595D8
	.word    0xE3590005          ; 022595DC
	.word    0xBAFFFFC8          ; 022595E0
	.word    0xE1DD49FC          ; 022595E4
	.word    0xE3A05000          ; 022595E8
	.word    0xE3540000          ; 022595EC
	.word    0x01DD09FA          ; 022595F0
	.word    0x03500000          ; 022595F4
	.word    0x01DD09F8          ; 022595F8
	.word    0x03500000          ; 022595FC
	.word    0x01DD09F4          ; 02259600
	.word    0x03500000          ; 02259604
	.word    0x01DD09F6          ; 02259608
	.word    0x03500000          ; 0225960C
	.word    0x0A000015          ; 02259610
	.word    0xE1DD79F8          ; 02259614
	.word    0xE1DD69FA          ; 02259618
	.word    0xE1DD99F6          ; 0225961C
	.word    0xE1DDA9F4          ; 02259620
	.word    0xE58D7000          ; 02259624
	.word    0xE58D6004          ; 02259628
	.word    0xE1A01005          ; 0225962C
	.word    0xE58D4008          ; 02259630
	.word    0xE3A00011          ; 02259634
	.word    0xE1A0200A          ; 02259638
	.word    0xE1A03009          ; 0225963C
	.word    0xEBFFF7EC          ; 02259640
	.word    0xE58D7000          ; 02259644
	.word    0xE58D6004          ; 02259648
	.word    0xE58D4008          ; 0225964C
	.word    0xE2450001          ; 02259650
	.word    0xE58D000C          ; 02259654
	.word    0xE1A0200A          ; 02259658
	.word    0xE1A03009          ; 0225965C
	.word    0xE1A01005          ; 02259660
	.word    0xE3A00016          ; 02259664
	.word    0xEBFFF7E2          ; 02259668
	.word    0xE59F04B4          ; 0225966C
	.word    0xE5900000          ; 02259670
	.word    0xE3500000          ; 02259674
	.word    0x1A0006A9          ; 02259678
	.word    0xE1D800F2          ; 0225967C
	.word    0xEBFF95BF          ; 02259680
	.word    0xE3500000          ; 02259684
	.word    0x0A0006A5          ; 02259688
	.word    0xE3A09000          ; 0225968C
	.word    0xE1A00009          ; 02259690
	.word    0xE1A01009          ; 02259694
	.word    0xEBFFDB55          ; 02259698
	.word    0xE3A0101F          ; 0225969C
	.word    0xEBFFDDC6          ; 022596A0
	.word    0xE3500001          ; 022596A4
	.word    0xDA00069D          ; 022596A8
	.word    0xE28DB09E          ; 022596AC
	.word    0xEBFFDCD3          ; 022596B0
	.word    0xE3500000          ; 022596B4
	.word    0x0A000699          ; 022596B8
	.word    0xE1CD9AB6          ; 022596BC
	.word    0xE1DD0AF6          ; 022596C0
	.word    0xE59F4468          ; 022596C4
	.word    0xE59F7434          ; 022596C8
	.word    0xE1A0A009          ; 022596CC
	.word    0xE1CD0AB4          ; 022596D0
	.word    0xE1CD0AB2          ; 022596D4
	.word    0xE1CD0AB0          ; 022596D8
	.word    0xE1CD09BE          ; 022596DC
	.word    0xE28D6058          ; 022596E0
	.word    0xE797010A          ; 022596E4
	.word    0xE3500001          ; 022596E8
	.word    0x1A000026          ; 022596EC
	.word    0xE1A0108A          ; 022596F0
	.word    0xE28D00A8          ; 022596F4
	.word    0xE19000F1          ; 022596F8
	.word    0xE3500000          ; 022596FC
	.word    0x0A000021          ; 02259700
	.word    0xE796010A          ; 02259704
	.word    0xE3500000          ; 02259708
	.word    0x1A00001E          ; 0225970C
	.word    0xE1D800F2          ; 02259710
	.word    0xEBFF959A          ; 02259714
	.word    0xE1A05000          ; 02259718
	.word    0xEBFFD939          ; 0225971C
	.word    0xE59F23FC          ; 02259720
	.word    0xE0C13092          ; 02259724
	.word    0xE1A02FA0          ; 02259728
	.word    0xE08212C1          ; 0225972C
	.word    0xE3A02064          ; 02259730
	.word    0xE0C31192          ; 02259734
	.word    0xE0401001          ; 02259738
	.word    0xE1550001          ; 0225973C
	.word    0xDA000011          ; 02259740
	.word    0xE3590000          ; 02259744
	.word    0x1A00000F          ; 02259748
	.word    0xE59F13DC          ; 0225974C
	.word    0xE1A0008A          ; 02259750
	.word    0xE19130F0          ; 02259754
	.word    0xE59F13B0          ; 02259758
	.word    0xE3A02F45          ; 0225975C
	.word    0xE1011283          ; 02259760
	.word    0xE5911034          ; 02259764
	.word    0xE3510000          ; 02259768
	.word    0xDA000006          ; 0225976C
	.word    0xE18B40B0          ; 02259770
	.word    0xE59F03BC          ; 02259774
	.word    0xE3A01001          ; 02259778
	.word    0xE780110A          ; 0225977C
	.word    0xE2890001          ; 02259780
	.word    0xE1A00800          ; 02259784
	.word    0xE1A09840          ; 02259788
	.word    0xE28A0001          ; 0225978C
	.word    0xE1A00800          ; 02259790
	.word    0xE1A0A840          ; 02259794
	.word    0xE35A0005          ; 02259798
	.word    0xBAFFFFD0          ; 0225979C
	.word    0xE1DD4AF6          ; 022597A0
	.word    0xE3E00000          ; 022597A4
	.word    0xE3A05000          ; 022597A8
	.word    0xE3540000          ; 022597AC
	.word    0x01DD1AF4          ; 022597B0
	.word    0x03510000          ; 022597B4
	.word    0x01DD1AF2          ; 022597B8
	.word    0x03510000          ; 022597BC
	.word    0x01DD19FE          ; 022597C0
	.word    0x03510000          ; 022597C4
	.word    0x1A000002          ; 022597C8
	.word    0xE1DD1AF0          ; 022597CC
	.word    0xE3510000          ; 022597D0
	.word    0x0A000652          ; 022597D4
	.word    0xE1DD7AF2          ; 022597D8
	.word    0xE1DD6AF4          ; 022597DC
	.word    0xE1DD8AF0          ; 022597E0
	.word    0xE58D7000          ; 022597E4
	.word    0xE1DD99FE          ; 022597E8
	.word    0xE58D6004          ; 022597EC
	.word    0xE58D4008          ; 022597F0
	.word    0xE58D000C          ; 022597F4
	.word    0xE1A01005          ; 022597F8
	.word    0xE1A02009          ; 022597FC
	.word    0xE1A03008          ; 02259800
	.word    0xE3A00016          ; 02259804
	.word    0xEBFFF77A          ; 02259808
	.word    0xE58D7000          ; 0225980C
	.word    0xE58D6004          ; 02259810
	.word    0xE1A01005          ; 02259814
	.word    0xE1A02009          ; 02259818
	.word    0xE1A03008          ; 0225981C
	.word    0xE3A00019          ; 02259820
	.word    0xE58D4008          ; 02259824
	.word    0xEBFFF772          ; 02259828
	.word    0xE1A01005          ; 0225982C
	.word    0xE3A0001E          ; 02259830
	.word    0xE3A02001          ; 02259834
	.word    0xEA000291          ; 02259838
	.word    0xE1A00005          ; 0225983C
	.word    0xE1A01004          ; 02259840
	.word    0xE28DA0A8          ; 02259844
	.word    0xE3A07000          ; 02259848
	.word    0xEBFFDAE8          ; 0225984C
	.word    0xE28D1080          ; 02259850
	.word    0xE58D1000          ; 02259854
	.word    0xE28D106C          ; 02259858
	.word    0xE58D1004          ; 0225985C
	.word    0xE5D8100B          ; 02259860
	.word    0xE1A0300A          ; 02259864
	.word    0xE58D1008          ; 02259868
	.word    0xE5D86006          ; 0225986C
	.word    0xE1D810F4          ; 02259870
	.word    0xE1D820F2          ; 02259874
	.word    0xE0000006          ; 02259878
	.word    0xE20000FF          ; 0225987C
	.word    0xEBFFFBDB          ; 02259880
	.word    0xE59F62A4          ; 02259884
	.word    0xE59F1274          ; 02259888
	.word    0xE28D2080          ; 0225988C
	.word    0xE7920104          ; 02259890
	.word    0xE59F9278          ; 02259894
	.word    0xE3500000          ; 02259898
	.word    0xE2840001          ; 0225989C
	.word    0xE1A00800          ; 022598A0
	.word    0x07817104          ; 022598A4
	.word    0xE1A04840          ; 022598A8
	.word    0xE3540005          ; 022598AC
	.word    0xBAFFFFF6          ; 022598B0
	.word    0xE3550000          ; 022598B4
	.word    0xE59F5240          ; 022598B8
	.word    0xE28D4080          ; 022598BC
	.word    0x0A00009E          ; 022598C0
	.word    0xE1DD0AFC          ; 022598C4
	.word    0xE3A05000          ; 022598C8
	.word    0xE1A01005          ; 022598CC
	.word    0xE58D0000          ; 022598D0
	.word    0xE1DD2AFE          ; 022598D4
	.word    0xE3A00005          ; 022598D8
	.word    0xE58D2004          ; 022598DC
	.word    0xE1DD2BF0          ; 022598E0
	.word    0xE58D2008          ; 022598E4
	.word    0xE1DD2AF8          ; 022598E8
	.word    0xE1DD3AFA          ; 022598EC
	.word    0xEBFFF740          ; 022598F0
	.word    0xE59D006C          ; 022598F4
	.word    0xE3500000          ; 022598F8
	.word    0x0A000017          ; 022598FC
	.word    0xE59F21F8          ; 02259900
	.word    0xE59F31FC          ; 02259904
	.word    0xE592100C          ; 02259908
	.word    0xE3A0900A          ; 0225990C
	.word    0xE28D006C          ; 02259910
	.word    0xE1C190B0          ; 02259914
	.word    0xE592100C          ; 02259918
	.word    0xE0811085          ; 0225991C
	.word    0xE1C170B2          ; 02259920
	.word    0xE7901105          ; 02259924
	.word    0xE3510000          ; 02259928
	.word    0x1592100C          ; 0225992C
	.word    0x10811085          ; 02259930
	.word    0x11C130B2          ; 02259934
	.word    0xE2851001          ; 02259938
	.word    0xE1A01801          ; 0225993C
	.word    0xE1A05841          ; 02259940
	.word    0xE3550005          ; 02259944
	.word    0xBAFFFFF2          ; 02259948
	.word    0xE592000C          ; 0225994C
	.word    0xE1C070BC          ; 02259950
	.word    0xE592000C          ; 02259954
	.word    0xE2800010          ; 02259958
	.word    0xE582000C          ; 0225995C
	.word    0xE1DD0AFC          ; 02259960
	.word    0xE3A05000          ; 02259964
	.word    0xE1A01005          ; 02259968
	.word    0xE58D0000          ; 0225996C
	.word    0xE1DD2AFE          ; 02259970
	.word    0xE3A00006          ; 02259974
	.word    0xE58D2004          ; 02259978
	.word    0xE1DD2BF0          ; 0225997C
	.word    0xE58D2008          ; 02259980
	.word    0xE58D500C          ; 02259984
	.word    0xE1DD2AF8          ; 02259988
	.word    0xE1DD3AFA          ; 0225998C
	.word    0xEBFFF718          ; 02259990
	.word    0xE1D820F4          ; 02259994
	.word    0xE1A03005          ; 02259998
	.word    0xE28D1094          ; 0225999C
	.word    0xE1A00083          ; 022599A0
	.word    0xE19600F0          ; 022599A4
	.word    0xE1520000          ; 022599A8
	.word    0xE2830001          ; 022599AC
	.word    0xE1A00800          ; 022599B0
	.word    0x020350FF          ; 022599B4
	.word    0xE1A03840          ; 022599B8
	.word    0xE3530005          ; 022599BC
	.word    0xBAFFFFF6          ; 022599C0
	.word    0xE3A09000          ; 022599C4
	.word    0xE1A02009          ; 022599C8
	.word    0xE7940102          ; 022599CC
	.word    0xE3500000          ; 022599D0
	.word    0x11A00082          ; 022599D4
	.word    0x119A00F0          ; 022599D8
	.word    0x10899000          ; 022599DC
	.word    0xE2820001          ; 022599E0
	.word    0xE1A00800          ; 022599E4
	.word    0xE1A02840          ; 022599E8
	.word    0xE3520005          ; 022599EC
	.word    0xBAFFFFF5          ; 022599F0
	.word    0xE3590000          ; 022599F4
	.word    0x0A0005C9          ; 022599F8
	.word    0xE59F2138          ; 022599FC
	.word    0xE3A0B000          ; 02259A00
	.word    0xE1A0308B          ; 02259A04
	.word    0xE19A00F3          ; 02259A08
	.word    0xE3500000          ; 02259A0C
	.word    0x0A000002          ; 02259A10
	.word    0xE794010B          ; 02259A14
	.word    0xE3500001          ; 02259A18
	.word    0x018120B3          ; 02259A1C
	.word    0xE28B0001          ; 02259A20
	.word    0xE1A00800          ; 02259A24
	.word    0xE1A0B840          ; 02259A28
	.word    0xE35B0005          ; 02259A2C
	.word    0xE28D80A8          ; 02259A30
	.word    0xE3A06001          ; 02259A34
	.word    0xBAFFFFF1          ; 02259A38
	.word    0xE1DD29F8          ; 02259A3C
	.word    0xE1DD19FA          ; 02259A40
	.word    0xE1DD09FC          ; 02259A44
	.word    0xE58D2000          ; 02259A48
	.word    0xE58D1004          ; 02259A4C
	.word    0xE58D0008          ; 02259A50
	.word    0xE3E04000          ; 02259A54
	.word    0xE1DD29F4          ; 02259A58
	.word    0xE1DD39F6          ; 02259A5C
	.word    0xE1A01007          ; 02259A60
	.word    0xE3A00009          ; 02259A64
	.word    0xE58D400C          ; 02259A68
	.word    0xEBFFF6E1          ; 02259A6C
	.word    0xE1A01007          ; 02259A70
	.word    0xE3A00010          ; 02259A74
	.word    0xE1A02006          ; 02259A78
	.word    0xEBFFF6DD          ; 02259A7C
	.word    0xE59F0098          ; 02259A80
	.word    0xE1CD7BB0          ; 02259A84
	.word    0xE1590000          ; 02259A88
	.word    0xC1A09000          ; 02259A8C
	.word    0xE1DD0BF0          ; 02259A90
	.word    0xE3590002          ; 02259A94
	.word    0xB3A09002          ; 02259A98
	.word    0xE1CD0ABE          ; 02259A9C
	.word    0xE1CD0ABC          ; 02259AA0
	.word    0xE1CD0ABA          ; 02259AA4
	.word    0xE1CD0AB8          ; 02259AA8
	.word    0xE0890FA9          ; 02259AAC
	.word    0xE1A000C0          ; 02259AB0
	.word    0xE2601000          ; 02259AB4
	.word    0xE1A00085          ; 02259AB8
	.word    0xE18810B0          ; 02259ABC
	.word    0xE1DD0AFC          ; 02259AC0
	.word    0xE1A01007          ; 02259AC4
	.word    0xE58D0000          ; 02259AC8
	.word    0xE1DD2AFE          ; 02259ACC
	.word    0xE3A00012          ; 02259AD0
	.word    0xE58D2004          ; 02259AD4
	.word    0xE1DD2BF0          ; 02259AD8
	.word    0xE58D2008          ; 02259ADC
	.word    0xE58D600C          ; 02259AE0
	.word    0xE1DD2AF8          ; 02259AE4
	.word    0xE1DD3AFA          ; 02259AE8
	.word    0xEBFFF6C1          ; 02259AEC
	.word    0xE1A01007          ; 02259AF0
	.word    0xE1A02007          ; 02259AF4
	.word    0xE3A00010          ; 02259AF8
	.word    0xEA0001E0          ; 02259AFC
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
	.word    0xE1DD2BF0          ; 02259B40
	.word    0xE3520000          ; 02259B44
	.word    0x01DD0AFE          ; 02259B48
	.word    0x03500000          ; 02259B4C
	.word    0x01DD0AFC          ; 02259B50
	.word    0x03500000          ; 02259B54
	.word    0x01DD0AF8          ; 02259B58
	.word    0x03500000          ; 02259B5C
	.word    0x01DD0AFA          ; 02259B60
	.word    0x03500000          ; 02259B64
	.word    0x0A000009          ; 02259B68
	.word    0xE1DD3AFC          ; 02259B6C
	.word    0xE3A00011          ; 02259B70
	.word    0xE3A01000          ; 02259B74
	.word    0xE58D3000          ; 02259B78
	.word    0xE1DD3AFE          ; 02259B7C
	.word    0xE58D3004          ; 02259B80
	.word    0xE58D2008          ; 02259B84
	.word    0xE1DD2AF8          ; 02259B88
	.word    0xE1DD3AFA          ; 02259B8C
	.word    0xEBFFF698          ; 02259B90
	.word    0xE59D006C          ; 02259B94
	.word    0xE51F3098          ; 02259B98
	.word    0xE3500000          ; 02259B9C
	.word    0xE3A02016          ; 02259BA0
	.word    0xE28D006C          ; 02259BA4
	.word    0x0A000014          ; 02259BA8
	.word    0xE595100C          ; 02259BAC
	.word    0xE1C120B0          ; 02259BB0
	.word    0xE3A01000          ; 02259BB4
	.word    0xE595200C          ; 02259BB8
	.word    0xE0822081          ; 02259BBC
	.word    0xE1C270B2          ; 02259BC0
	.word    0xE7902101          ; 02259BC4
	.word    0xE3520000          ; 02259BC8
	.word    0x1595200C          ; 02259BCC
	.word    0x10822081          ; 02259BD0
	.word    0xE2811001          ; 02259BD4
	.word    0xE1A01801          ; 02259BD8
	.word    0xE1A01841          ; 02259BDC
	.word    0x11C230B2          ; 02259BE0
	.word    0xE3510005          ; 02259BE4
	.word    0xBAFFFFF2          ; 02259BE8
	.word    0xE595000C          ; 02259BEC
	.word    0xE1C070BC          ; 02259BF0
	.word    0xE595000C          ; 02259BF4
	.word    0xE2800010          ; 02259BF8
	.word    0xE585000C          ; 02259BFC
	.word    0xE1DD0AFC          ; 02259C00
	.word    0xE3A05000          ; 02259C04
	.word    0xE1A01005          ; 02259C08
	.word    0xE58D0000          ; 02259C0C
	.word    0xE1DD2AFE          ; 02259C10
	.word    0xE3A00012          ; 02259C14
	.word    0xE58D2004          ; 02259C18
	.word    0xE1DD2BF0          ; 02259C1C
	.word    0xE58D2008          ; 02259C20
	.word    0xE58D500C          ; 02259C24
	.word    0xE1DD2AF8          ; 02259C28
	.word    0xE1DD3AFA          ; 02259C2C
	.word    0xEBFFF670          ; 02259C30
	.word    0xE1D820F4          ; 02259C34
	.word    0xE1A03005          ; 02259C38
	.word    0xE28D1094          ; 02259C3C
	.word    0xE1A00083          ; 02259C40
	.word    0xE19900F0          ; 02259C44
	.word    0xE1520000          ; 02259C48
	.word    0xE2830001          ; 02259C4C
	.word    0xE1A00800          ; 02259C50
	.word    0x020350FF          ; 02259C54
	.word    0xE1A03840          ; 02259C58
	.word    0xE3530005          ; 02259C5C
	.word    0xBAFFFFF6          ; 02259C60
	.word    0xE3A09000          ; 02259C64
	.word    0xE1A02009          ; 02259C68
	.word    0xE7940102          ; 02259C6C
	.word    0xE3500000          ; 02259C70
	.word    0x11A00082          ; 02259C74
	.word    0x119A00F0          ; 02259C78
	.word    0x10899000          ; 02259C7C
	.word    0xE2820001          ; 02259C80
	.word    0xE1A00800          ; 02259C84
	.word    0xE1A02840          ; 02259C88
	.word    0xE3520005          ; 02259C8C
	.word    0xBAFFFFF5          ; 02259C90
	.word    0xE3590000          ; 02259C94
	.word    0x0A000521          ; 02259C98
	.word    0xE51F2168          ; 02259C9C
	.word    0xE3A0B000          ; 02259CA0
	.word    0xE1A0308B          ; 02259CA4
	.word    0xE19A00F3          ; 02259CA8
	.word    0xE3500000          ; 02259CAC
	.word    0x0A000002          ; 02259CB0
	.word    0xE794010B          ; 02259CB4
	.word    0xE3500001          ; 02259CB8
	.word    0x018120B3          ; 02259CBC
	.word    0xE28B0001          ; 02259CC0
	.word    0xE1A00800          ; 02259CC4
	.word    0xE1A0B840          ; 02259CC8
	.word    0xE35B0005          ; 02259CCC
	.word    0xE28D80A8          ; 02259CD0
	.word    0xE3A06001          ; 02259CD4
	.word    0xBAFFFFF1          ; 02259CD8
	.word    0xE1DD29F8          ; 02259CDC
	.word    0xE1DD19FA          ; 02259CE0
	.word    0xE1DD09FC          ; 02259CE4
	.word    0xE58D2000          ; 02259CE8
	.word    0xE58D1004          ; 02259CEC
	.word    0xE58D0008          ; 02259CF0
	.word    0xE3E04000          ; 02259CF4
	.word    0xE1DD29F4          ; 02259CF8
	.word    0xE1DD39F6          ; 02259CFC
	.word    0xE1A01007          ; 02259D00
	.word    0xE3A00015          ; 02259D04
	.word    0xE58D400C          ; 02259D08
	.word    0xEBFFF639          ; 02259D0C
	.word    0xE1A01007          ; 02259D10
	.word    0xE3A00004          ; 02259D14
	.word    0xE1A02006          ; 02259D18
	.word    0xEBFFF635          ; 02259D1C
	.word    0xE51F0208          ; 02259D20
	.word    0xE1CD7BB0          ; 02259D24
	.word    0xE1590000          ; 02259D28
	.word    0xC1A09000          ; 02259D2C
	.word    0xE1DD0BF0          ; 02259D30
	.word    0xE3590002          ; 02259D34
	.word    0xB3A09002          ; 02259D38
	.word    0xE1CD0ABE          ; 02259D3C
	.word    0xE1CD0ABC          ; 02259D40
	.word    0xE1CD0ABA          ; 02259D44
	.word    0xE1CD0AB8          ; 02259D48
	.word    0xE0890FA9          ; 02259D4C
	.word    0xE1A000C0          ; 02259D50
	.word    0xE2601000          ; 02259D54
	.word    0xE1A00085          ; 02259D58
	.word    0xE18810B0          ; 02259D5C
	.word    0xE1DD0AFC          ; 02259D60
	.word    0xE1A01007          ; 02259D64
	.word    0xE58D0000          ; 02259D68
	.word    0xE1DD2AFE          ; 02259D6C
	.word    0xE3A00006          ; 02259D70
	.word    0xE58D2004          ; 02259D74
	.word    0xE1DD2BF0          ; 02259D78
	.word    0xE58D2008          ; 02259D7C
	.word    0xE58D600C          ; 02259D80
	.word    0xE1DD2AF8          ; 02259D84
	.word    0xE1DD3AFA          ; 02259D88
	.word    0xEBFFF619          ; 02259D8C
	.word    0xE1A01007          ; 02259D90
	.word    0xE1A02007          ; 02259D94
	.word    0xE3A00004          ; 02259D98
	.word    0xEA000138          ; 02259D9C
	.word    0xE1A00005          ; 02259DA0
	.word    0xE1A01004          ; 02259DA4
	.word    0xE28D60A8          ; 02259DA8
	.word    0xE3A07000          ; 02259DAC
	.word    0xEBFFD98F          ; 02259DB0
	.word    0xE28D1080          ; 02259DB4
	.word    0xE58D1000          ; 02259DB8
	.word    0xE28D106C          ; 02259DBC
	.word    0xE58D1004          ; 02259DC0
	.word    0xE5D8100B          ; 02259DC4
	.word    0xE1A03006          ; 02259DC8
	.word    0xE58D1008          ; 02259DCC
	.word    0xE5D89006          ; 02259DD0
	.word    0xE1D810F4          ; 02259DD4
	.word    0xE1D820F2          ; 02259DD8
	.word    0xE0000009          ; 02259DDC
	.word    0xE20000FF          ; 02259DE0
	.word    0xEBFFFA82          ; 02259DE4
	.word    0xE51F12EC          ; 02259DE8
	.word    0xE28D9080          ; 02259DEC
	.word    0xE7990104          ; 02259DF0
	.word    0xE51FA2FC          ; 02259DF4
	.word    0xE3500000          ; 02259DF8
	.word    0xE2840001          ; 02259DFC
	.word    0xE1A00800          ; 02259E00
	.word    0x07817104          ; 02259E04
	.word    0xE1A04840          ; 02259E08
	.word    0xE3540005          ; 02259E0C
	.word    0xBAFFFFF6          ; 02259E10
	.word    0xE3550000          ; 02259E14
	.word    0xE28D5094          ; 02259E18
	.word    0x0A000082          ; 02259E1C
	.word    0xE1DD0AFC          ; 02259E20
	.word    0xE3A04000          ; 02259E24
	.word    0xE1A01004          ; 02259E28
	.word    0xE58D0000          ; 02259E2C
	.word    0xE1DD2AFE          ; 02259E30
	.word    0xE3A00005          ; 02259E34
	.word    0xE58D2004          ; 02259E38
	.word    0xE1DD2BF0          ; 02259E3C
	.word    0xE58D2008          ; 02259E40
	.word    0xE1DD2AF8          ; 02259E44
	.word    0xE1DD3AFA          ; 02259E48
	.word    0xEBFFF5E9          ; 02259E4C
	.word    0xE59D006C          ; 02259E50
	.word    0xE3500000          ; 02259E54
	.word    0x0A000016          ; 02259E58
	.word    0xE59A000C          ; 02259E5C
	.word    0xE3A0300A          ; 02259E60
	.word    0xE51F1364          ; 02259E64
	.word    0xE28D206C          ; 02259E68
	.word    0xE1C030B0          ; 02259E6C
	.word    0xE59A000C          ; 02259E70
	.word    0xE0800084          ; 02259E74
	.word    0xE1C070B2          ; 02259E78
	.word    0xE7920104          ; 02259E7C
	.word    0xE3500000          ; 02259E80
	.word    0x159A000C          ; 02259E84
	.word    0x10800084          ; 02259E88
	.word    0x11C010B2          ; 02259E8C
	.word    0xE2840001          ; 02259E90
	.word    0xE1A00800          ; 02259E94
	.word    0xE1A04840          ; 02259E98
	.word    0xE3540005          ; 02259E9C
	.word    0xBAFFFFF2          ; 02259EA0
	.word    0xE59A000C          ; 02259EA4
	.word    0xE1C070BC          ; 02259EA8
	.word    0xE59A000C          ; 02259EAC
	.word    0xE2800010          ; 02259EB0
	.word    0xE58A000C          ; 02259EB4
	.word    0xE1DD0AFC          ; 02259EB8
	.word    0xE3A0A000          ; 02259EBC
	.word    0xE1A0100A          ; 02259EC0
	.word    0xE58D0000          ; 02259EC4
	.word    0xE1DD2AFE          ; 02259EC8
	.word    0xE3A00006          ; 02259ECC
	.word    0xE28D5094          ; 02259ED0
	.word    0xE58D2004          ; 02259ED4
	.word    0xE1DD2BF0          ; 02259ED8
	.word    0xE58D2008          ; 02259EDC
	.word    0xE58DA00C          ; 02259EE0
	.word    0xE1DD2AF8          ; 02259EE4
	.word    0xE1DD3AFA          ; 02259EE8
	.word    0xEBFFF5C1          ; 02259EEC
	.word    0xE51F13BC          ; 02259EF0
	.word    0xE1A0208A          ; 02259EF4
	.word    0xE19600F2          ; 02259EF8
	.word    0xE3500000          ; 02259EFC
	.word    0x0A000002          ; 02259F00
	.word    0xE799010A          ; 02259F04
	.word    0xE3500001          ; 02259F08
	.word    0x018510B2          ; 02259F0C
	.word    0xE28A0001          ; 02259F10
	.word    0xE1A00800          ; 02259F14
	.word    0xE1A0A840          ; 02259F18
	.word    0xE35A0005          ; 02259F1C
	.word    0xE28DB080          ; 02259F20
	.word    0xE51F43FC          ; 02259F24
	.word    0xBAFFFFF1          ; 02259F28
	.word    0xE1DD29F8          ; 02259F2C
	.word    0xE1DD19FA          ; 02259F30
	.word    0xE1DD09FC          ; 02259F34
	.word    0xE58D2000          ; 02259F38
	.word    0xE58D1004          ; 02259F3C
	.word    0xE3A09000          ; 02259F40
	.word    0xE58D0008          ; 02259F44
	.word    0xE3E00000          ; 02259F48
	.word    0xE58D000C          ; 02259F4C
	.word    0xE1DD29F4          ; 02259F50
	.word    0xE1DD39F6          ; 02259F54
	.word    0xE1A01009          ; 02259F58
	.word    0xE3A00009          ; 02259F5C
	.word    0xEBFFF5A4          ; 02259F60
	.word    0xE1D820F4          ; 02259F64
	.word    0xE51F1450          ; 02259F68
	.word    0xE1A03009          ; 02259F6C
	.word    0xE3A05010          ; 02259F70
	.word    0xE1A00083          ; 02259F74
	.word    0xE19400F0          ; 02259F78
	.word    0xE1520000          ; 02259F7C
	.word    0xE2830001          ; 02259F80
	.word    0xE1A00800          ; 02259F84
	.word    0x020390FF          ; 02259F88
	.word    0xE1A03840          ; 02259F8C
	.word    0xE3530005          ; 02259F90
	.word    0xBAFFFFF6          ; 02259F94
	.word    0xE3A00000          ; 02259F98
	.word    0xE1A03000          ; 02259F9C
	.word    0xE79B2103          ; 02259FA0
	.word    0xE3520000          ; 02259FA4
	.word    0x11A02083          ; 02259FA8
	.word    0x119620F2          ; 02259FAC
	.word    0x10800002          ; 02259FB0
	.word    0xE2832001          ; 02259FB4
	.word    0xE1A02802          ; 02259FB8
	.word    0xE1A03842          ; 02259FBC
	.word    0xE3530005          ; 02259FC0
	.word    0xBAFFFFF5          ; 02259FC4
	.word    0xE1CD7BB0          ; 02259FC8
	.word    0xE1500001          ; 02259FCC
	.word    0xC1A00001          ; 02259FD0
	.word    0xE1DD1BF0          ; 02259FD4
	.word    0xE3500000          ; 02259FD8
	.word    0xE1CD1ABE          ; 02259FDC
	.word    0xE1CD1ABC          ; 02259FE0
	.word    0xE1CD1ABA          ; 02259FE4
	.word    0xE1CD1AB8          ; 02259FE8
	.word    0x0A00044C          ; 02259FEC
	.word    0xE3500002          ; 02259FF0
	.word    0xB3A00002          ; 02259FF4
	.word    0xE0800FA0          ; 02259FF8
	.word    0xE1A000C0          ; 02259FFC
	.word    0xE2603000          ; 0225A000
	.word    0xE1A02089          ; 0225A004
	.word    0xE18630B2          ; 0225A008
	.word    0xE1A00005          ; 0225A00C
	.word    0xE1A01007          ; 0225A010
	.word    0xE3A02001          ; 0225A014
	.word    0xEBFFF576          ; 0225A018
	.word    0xE1DD2AFC          ; 0225A01C
	.word    0xE1A01007          ; 0225A020
	.word    0xE3A00013          ; 0225A024
	.word    0xEA00008A          ; 0225A028
	.word    0xE1DD2BF0          ; 0225A02C
	.word    0xE3520000          ; 0225A030
	.word    0x01DD0AFE          ; 0225A034
	.word    0x03500000          ; 0225A038
	.word    0x01DD0AFC          ; 0225A03C
	.word    0x03500000          ; 0225A040
	.word    0x01DD0AF8          ; 0225A044
	.word    0x03500000          ; 0225A048
	.word    0x01DD0AFA          ; 0225A04C
	.word    0x03500000          ; 0225A050
	.word    0x0A000009          ; 0225A054
	.word    0xE1DD3AFC          ; 0225A058
	.word    0xE3A00011          ; 0225A05C
	.word    0xE3A01000          ; 0225A060
	.word    0xE58D3000          ; 0225A064
	.word    0xE1DD3AFE          ; 0225A068
	.word    0xE58D3004          ; 0225A06C
	.word    0xE58D2008          ; 0225A070
	.word    0xE1DD2AF8          ; 0225A074
	.word    0xE1DD3AFA          ; 0225A078
	.word    0xEBFFF55D          ; 0225A07C
	.word    0xE59D006C          ; 0225A080
	.word    0xE51F3584          ; 0225A084
	.word    0xE3500000          ; 0225A088
	.word    0xE3A02016          ; 0225A08C
	.word    0xE28D006C          ; 0225A090
	.word    0x0A000014          ; 0225A094
	.word    0xE59A100C          ; 0225A098
	.word    0xE1C120B0          ; 0225A09C
	.word    0xE3A01000          ; 0225A0A0
	.word    0xE59A200C          ; 0225A0A4
	.word    0xE0822081          ; 0225A0A8
	.word    0xE1C270B2          ; 0225A0AC
	.word    0xE7902101          ; 0225A0B0
	.word    0xE3520000          ; 0225A0B4
	.word    0x159A200C          ; 0225A0B8
	.word    0x10822081          ; 0225A0BC
	.word    0xE2811001          ; 0225A0C0
	.word    0xE1A01801          ; 0225A0C4
	.word    0xE1A01841          ; 0225A0C8
	.word    0x11C230B2          ; 0225A0CC
	.word    0xE3510005          ; 0225A0D0
	.word    0xBAFFFFF2          ; 0225A0D4
	.word    0xE59A000C          ; 0225A0D8
	.word    0xE1C070BC          ; 0225A0DC
	.word    0xE59A000C          ; 0225A0E0
	.word    0xE2800010          ; 0225A0E4
	.word    0xE58A000C          ; 0225A0E8
	.word    0xE1DD0AFC          ; 0225A0EC
	.word    0xE3A0A000          ; 0225A0F0
	.word    0xE1A0100A          ; 0225A0F4
	.word    0xE58D0000          ; 0225A0F8
	.word    0xE1DD2AFE          ; 0225A0FC
	.word    0xE3A00012          ; 0225A100
	.word    0xE58D2004          ; 0225A104
	.word    0xE1DD2BF0          ; 0225A108
	.word    0xE58D2008          ; 0225A10C
	.word    0xE58DA00C          ; 0225A110
	.word    0xE1DD2AF8          ; 0225A114
	.word    0xE1DD3AFA          ; 0225A118
	.word    0xEBFFF535          ; 0225A11C
	.word    0xE51F15EC          ; 0225A120
	.word    0xE1A0208A          ; 0225A124
	.word    0xE19600F2          ; 0225A128
	.word    0xE3500000          ; 0225A12C
	.word    0x0A000002          ; 0225A130
	.word    0xE799010A          ; 0225A134
	.word    0xE3500001          ; 0225A138
	.word    0x018510B2          ; 0225A13C
	.word    0xE28A0001          ; 0225A140
	.word    0xE1A00800          ; 0225A144
	.word    0xE1A0A840          ; 0225A148
	.word    0xE35A0005          ; 0225A14C
	.word    0xE28DB080          ; 0225A150
	.word    0xE51F4648          ; 0225A154
	.word    0xBAFFFFF1          ; 0225A158
	.word    0xE1DD29F8          ; 0225A15C
	.word    0xE1DD19FA          ; 0225A160
	.word    0xE1DD09FC          ; 0225A164
	.word    0xE58D2000          ; 0225A168
	.word    0xE58D1004          ; 0225A16C
	.word    0xE3A09000          ; 0225A170
	.word    0xE58D0008          ; 0225A174
	.word    0xE3E00000          ; 0225A178
	.word    0xE58D000C          ; 0225A17C
	.word    0xE1DD29F4          ; 0225A180
	.word    0xE1DD39F6          ; 0225A184
	.word    0xE1A01009          ; 0225A188
	.word    0xE3A00015          ; 0225A18C
	.word    0xEBFFF518          ; 0225A190
	.word    0xE1D820F4          ; 0225A194
	.word    0xE51F1680          ; 0225A198
	.word    0xE1A03009          ; 0225A19C
	.word    0xE3A05004          ; 0225A1A0
	.word    0xE1A00083          ; 0225A1A4
	.word    0xE19400F0          ; 0225A1A8
	.word    0xE1520000          ; 0225A1AC
	.word    0xE2830001          ; 0225A1B0
	.word    0xE1A00800          ; 0225A1B4
	.word    0x020390FF          ; 0225A1B8
	.word    0xE1A03840          ; 0225A1BC
	.word    0xE3530005          ; 0225A1C0
	.word    0xBAFFFFF6          ; 0225A1C4
	.word    0xE3A00000          ; 0225A1C8
	.word    0xE1A03000          ; 0225A1CC
	.word    0xE79B2103          ; 0225A1D0
	.word    0xE3520000          ; 0225A1D4
	.word    0x11A02083          ; 0225A1D8
	.word    0x119620F2          ; 0225A1DC
	.word    0x10800002          ; 0225A1E0
	.word    0xE2832001          ; 0225A1E4
	.word    0xE1A02802          ; 0225A1E8
	.word    0xE1A03842          ; 0225A1EC
	.word    0xE3530005          ; 0225A1F0
	.word    0xBAFFFFF5          ; 0225A1F4
	.word    0xE1CD7BB0          ; 0225A1F8
	.word    0xE1500001          ; 0225A1FC
	.word    0xC1A00001          ; 0225A200
	.word    0xE1DD1BF0          ; 0225A204
	.word    0xE3500000          ; 0225A208
	.word    0xE1CD1ABE          ; 0225A20C
	.word    0xE1CD1ABC          ; 0225A210
	.word    0xE1CD1ABA          ; 0225A214
	.word    0xE1CD1AB8          ; 0225A218
	.word    0x0A0003C0          ; 0225A21C
	.word    0xE3500002          ; 0225A220
	.word    0xB3A00002          ; 0225A224
	.word    0xE0800FA0          ; 0225A228
	.word    0xE1A000C0          ; 0225A22C
	.word    0xE2603000          ; 0225A230
	.word    0xE1A02089          ; 0225A234
	.word    0xE18630B2          ; 0225A238
	.word    0xE1A00005          ; 0225A23C
	.word    0xE1A01007          ; 0225A240
	.word    0xE3A02001          ; 0225A244
	.word    0xEBFFF4EA          ; 0225A248
	.word    0xE1DD2AFC          ; 0225A24C
	.word    0xE1A01007          ; 0225A250
	.word    0xE3A00007          ; 0225A254
	.word    0xE58D2000          ; 0225A258
	.word    0xE1DD2AFE          ; 0225A25C
	.word    0xE58D2004          ; 0225A260
	.word    0xE1DD2BF0          ; 0225A264
	.word    0xE58D2008          ; 0225A268
	.word    0xE1DD2AF8          ; 0225A26C
	.word    0xE1DD3AFA          ; 0225A270
	.word    0xEBFFF4DF          ; 0225A274
	.word    0xE1A00005          ; 0225A278
	.word    0xE1A01007          ; 0225A27C
	.word    0xE1A02007          ; 0225A280
	.word    0xEA0003A5          ; 0225A284
	.word    0xE3560000          ; 0225A288
	.word    0xB2255001          ; 0225A28C
	.word    0xE3A0A000          ; 0225A290
	.word    0xE3A00001          ; 0225A294
	.word    0xE3550000          ; 0225A298
	.word    0x13A00000          ; 0225A29C
	.word    0xE1A0100A          ; 0225A2A0
	.word    0xE20000FF          ; 0225A2A4
	.word    0xEBFFD851          ; 0225A2A8
	.word    0xE5D81006          ; 0225A2AC
	.word    0xE1A0400A          ; 0225A2B0
	.word    0xE24A8001          ; 0225A2B4
	.word    0xE000C001          ; 0225A2B8
	.word    0xE28D30A8          ; 0225A2BC
	.word    0xE3A0E001          ; 0225A2C0
	.word    0xE3E02000          ; 0225A2C4
	.word    0xE1A00084          ; 0225A2C8
	.word    0xE3A01000          ; 0225A2CC
	.word    0xE11C041E          ; 0225A2D0
	.word    0xE18310B0          ; 0225A2D4
	.word    0x0A000020          ; 0225A2D8
	.word    0xE51F17AC          ; 0225A2DC
	.word    0xE7911104          ; 0225A2E0
	.word    0xE3510000          ; 0225A2E4
	.word    0x1A00001C          ; 0225A2E8
	.word    0xE59D1040          ; 0225A2EC
	.word    0xE3510000          ; 0225A2F0
	.word    0x0A000018          ; 0225A2F4
	.word    0xE51F17D0          ; 0225A2F8
	.word    0xE3550000          ; 0225A2FC
	.word    0x051F17F4          ; 0225A300
	.word    0xE19190F0          ; 0225A304
	.word    0xE3590000          ; 0225A308
	.word    0xBA000012          ; 0225A30C
	.word    0xE51F0808          ; 0225A310
	.word    0xE3A01F45          ; 0225A314
	.word    0xE1000189          ; 0225A318
	.word    0xE1D006DF          ; 0225A31C
	.word    0xE3A0B001          ; 0225A320
	.word    0xE3500002          ; 0225A324
	.word    0xBA000002          ; 0225A328
	.word    0xE1590008          ; 0225A32C
	.word    0x11590002          ; 0225A330
	.word    0x03A0B000          ; 0225A334
	.word    0xE35B0000          ; 0225A338
	.word    0x151F0840          ; 0225A33C
	.word    0x17900104          ; 0225A340
	.word    0x13500000          ; 0225A344
	.word    0x11A00084          ; 0225A348
	.word    0x118360B0          ; 0225A34C
	.word    0x128A0001          ; 0225A350
	.word    0x11A00800          ; 0225A354
	.word    0x11A0A840          ; 0225A358
	.word    0xE1A08009          ; 0225A35C
	.word    0xE2840001          ; 0225A360
	.word    0xE1A00800          ; 0225A364
	.word    0xE1A04840          ; 0225A368
	.word    0xE3540005          ; 0225A36C
	.word    0xBAFFFFD4          ; 0225A370
	.word    0xE3A08000          ; 0225A374
	.word    0xE3570003          ; 0225A378
	.word    0x01A04008          ; 0225A37C
	.word    0xE3570004          ; 0225A380
	.word    0x03A04001          ; 0225A384
	.word    0xE3570005          ; 0225A388
	.word    0x03A04002          ; 0225A38C
	.word    0xE3A09010          ; 0225A390
	.word    0xE3A06004          ; 0225A394
	.word    0xE35A0000          ; 0225A398
	.word    0x0A000360          ; 0225A39C
	.word    0xE3550000          ; 0225A3A0
	.word    0xE3A02001          ; 0225A3A4
	.word    0x0A000010          ; 0225A3A8
	.word    0xE1A00009          ; 0225A3AC
	.word    0xE1A01008          ; 0225A3B0
	.word    0xEBFFF48F          ; 0225A3B4
	.word    0xE1DD2AFC          ; 0225A3B8
	.word    0xE1A01008          ; 0225A3BC
	.word    0xE3A00014          ; 0225A3C0
	.word    0xE58D2000          ; 0225A3C4
	.word    0xE1DD2AFE          ; 0225A3C8
	.word    0xE58D2004          ; 0225A3CC
	.word    0xE1DD2BF0          ; 0225A3D0
	.word    0xE58D2008          ; 0225A3D4
	.word    0xE58D400C          ; 0225A3D8
	.word    0xE1DD2AF8          ; 0225A3DC
	.word    0xE1DD3AFA          ; 0225A3E0
	.word    0xEBFFF483          ; 0225A3E4
	.word    0xE1A00009          ; 0225A3E8
	.word    0xEA00000F          ; 0225A3EC
	.word    0xE1A00006          ; 0225A3F0
	.word    0xE1A01008          ; 0225A3F4
	.word    0xEBFFF47E          ; 0225A3F8
	.word    0xE1DD2AFC          ; 0225A3FC
	.word    0xE1A01008          ; 0225A400
	.word    0xE3A00008          ; 0225A404
	.word    0xE58D2000          ; 0225A408
	.word    0xE1DD2AFE          ; 0225A40C
	.word    0xE58D2004          ; 0225A410
	.word    0xE1DD2BF0          ; 0225A414
	.word    0xE58D2008          ; 0225A418
	.word    0xE58D400C          ; 0225A41C
	.word    0xE1DD2AF8          ; 0225A420
	.word    0xE1DD3AFA          ; 0225A424
	.word    0xEBFFF472          ; 0225A428
	.word    0xE1A00006          ; 0225A42C
	.word    0xE1A01008          ; 0225A430
	.word    0xE1A02008          ; 0225A434
	.word    0xEBFFF46E          ; 0225A438
	.word    0xE3570005          ; 0225A43C
	.word    0x1A000337          ; 0225A440
	.word    0xE3A01000          ; 0225A444
	.word    0xE1A02001          ; 0225A448
	.word    0xE3A0001E          ; 0225A44C
	.word    0xEAFFFF8B          ; 0225A450
	.word    0xE3A06001          ; 0225A454
	.word    0xE3550000          ; 0225A458
	.word    0x01A04006          ; 0225A45C
	.word    0xE3A0A000          ; 0225A460
	.word    0xE1A0100A          ; 0225A464
	.word    0xE20400FF          ; 0225A468
	.word    0xE51FB960          ; 0225A46C
	.word    0xE51F7948          ; 0225A470
	.word    0xEBFFD7DE          ; 0225A474
	.word    0xE5D83006          ; 0225A478
	.word    0xE59F2CB8          ; 0225A47C
	.word    0xE28D1094          ; 0225A480
	.word    0xE1A0408A          ; 0225A484
	.word    0xE3550000          ; 0225A488
	.word    0x119790F4          ; 0225A48C
	.word    0x019B90F4          ; 0225A490
	.word    0xE1130A16          ; 0225A494
	.word    0x0A00000A          ; 0225A498
	.word    0xE1100A16          ; 0225A49C
	.word    0x0A000008          ; 0225A4A0
	.word    0xE3590000          ; 0225A4A4
	.word    0xBA000006          ; 0225A4A8
	.word    0xE51F49A4          ; 0225A4AC
	.word    0xE3A08F45          ; 0225A4B0
	.word    0xE1044889          ; 0225A4B4
	.word    0xE5944034          ; 0225A4B8
	.word    0xE3540000          ; 0225A4BC
	.word    0x11A0408A          ; 0225A4C0
	.word    0x118120B4          ; 0225A4C4
	.word    0xE28A4001          ; 0225A4C8
	.word    0xE1A04804          ; 0225A4CC
	.word    0xE1A0A844          ; 0225A4D0
	.word    0xE35A0005          ; 0225A4D4
	.word    0xBAFFFFE9          ; 0225A4D8
	.word    0xE3550000          ; 0225A4DC
	.word    0xE3A07010          ; 0225A4E0
	.word    0xE3A04004          ; 0225A4E4
	.word    0xE3A05001          ; 0225A4E8
	.word    0xE3A06000          ; 0225A4EC
	.word    0x0A000012          ; 0225A4F0
	.word    0xE1A00007          ; 0225A4F4
	.word    0xE1A01006          ; 0225A4F8
	.word    0xE1A02005          ; 0225A4FC
	.word    0xEBFFF43C          ; 0225A500
	.word    0xE1DD29F8          ; 0225A504
	.word    0xE1DD19FA          ; 0225A508
	.word    0xE1DD09FC          ; 0225A50C
	.word    0xE58D2000          ; 0225A510
	.word    0xE58D1004          ; 0225A514
	.word    0xE58D0008          ; 0225A518
	.word    0xE2454002          ; 0225A51C
	.word    0xE1DD29F4          ; 0225A520
	.word    0xE1DD39F6          ; 0225A524
	.word    0xE1A01006          ; 0225A528
	.word    0xE3A00015          ; 0225A52C
	.word    0xE58D400C          ; 0225A530
	.word    0xEBFFF42F          ; 0225A534
	.word    0xE1A00007          ; 0225A538
	.word    0xEA000011          ; 0225A53C
	.word    0xE1A00004          ; 0225A540
	.word    0xE1A01006          ; 0225A544
	.word    0xE1A02005          ; 0225A548
	.word    0xEBFFF429          ; 0225A54C
	.word    0xE1DD29F8          ; 0225A550
	.word    0xE1DD19FA          ; 0225A554
	.word    0xE1DD09FC          ; 0225A558
	.word    0xE58D2000          ; 0225A55C
	.word    0xE58D1004          ; 0225A560
	.word    0xE58D0008          ; 0225A564
	.word    0xE2455002          ; 0225A568
	.word    0xE1DD29F4          ; 0225A56C
	.word    0xE1DD39F6          ; 0225A570
	.word    0xE1A01006          ; 0225A574
	.word    0xE3A00009          ; 0225A578
	.word    0xE58D500C          ; 0225A57C
	.word    0xEBFFF41C          ; 0225A580
	.word    0xE1A00004          ; 0225A584
	.word    0xE1A01006          ; 0225A588
	.word    0xE1A02006          ; 0225A58C
	.word    0xEBFFF418          ; 0225A590
	.word    0xEA0002DF          ; 0225A594
	.word    0xE59D001C          ; 0225A598
	.word    0xE3E02000          ; 0225A59C
	.word    0xE5901000          ; 0225A5A0
	.word    0xE1A00005          ; 0225A5A4
	.word    0xE5D13010          ; 0225A5A8
	.word    0xE1A01004          ; 0225A5AC
	.word    0xE58D2010          ; 0225A5B0
	.word    0xE2832001          ; 0225A5B4
	.word    0xE1A02802          ; 0225A5B8
	.word    0xE1A02842          ; 0225A5BC
	.word    0xE58D2020          ; 0225A5C0
	.word    0xEBFFD78A          ; 0225A5C4
	.word    0xE58D4014          ; 0225A5C8
	.word    0xE58D0018          ; 0225A5CC
	.word    0xE59D0010          ; 0225A5D0
	.word    0xE58D0034          ; 0225A5D4
	.word    0xE280BFFA          ; 0225A5D8
	.word    0xE59F0B5C          ; 0225A5DC
	.word    0xE2400001          ; 0225A5E0
	.word    0xE58D0024          ; 0225A5E4
	.word    0xE59F0B50          ; 0225A5E8
	.word    0xE2800003          ; 0225A5EC
	.word    0xE58D0028          ; 0225A5F0
	.word    0xE59F0B44          ; 0225A5F4
	.word    0xE2800002          ; 0225A5F8
	.word    0xE58D002C          ; 0225A5FC
	.word    0xE59F0B38          ; 0225A600
	.word    0xE2800001          ; 0225A604
	.word    0xE58D0030          ; 0225A608
	.word    0xE59D0010          ; 0225A60C
	.word    0xE2800FFA          ; 0225A610
	.word    0xE58D0038          ; 0225A614
	.word    0xE59D0010          ; 0225A618
	.word    0xE2800FFA          ; 0225A61C
	.word    0xE58D003C          ; 0225A620
	.word    0xE51F0B04          ; 0225A624
	.word    0xE59DA014          ; 0225A628
	.word    0xE5900000          ; 0225A62C
	.word    0xE3500000          ; 0225A630
	.word    0x0A000004          ; 0225A634
	.word    0xE3550000          ; 0225A638
	.word    0x01A0000A          ; 0225A63C
	.word    0x02600004          ; 0225A640
	.word    0x01A00800          ; 0225A644
	.word    0x01A0A840          ; 0225A648
	.word    0xE51F0B54          ; 0225A64C
	.word    0xE590100C          ; 0225A650
	.word    0xE1A0008A          ; 0225A654
	.word    0xE081208A          ; 0225A658
	.word    0xE3A01000          ; 0225A65C
	.word    0xE1C210B2          ; 0225A660
	.word    0xE5D82006          ; 0225A664
	.word    0xE59D1018          ; 0225A668
	.word    0xE0012002          ; 0225A66C
	.word    0xE3A01001          ; 0225A670
	.word    0xE1120A11          ; 0225A674
	.word    0x0A000096          ; 0225A678
	.word    0xE51F1B4C          ; 0225A67C
	.word    0xE791110A          ; 0225A680
	.word    0xE3510000          ; 0225A684
	.word    0x1A000092          ; 0225A688
	.word    0xE51F1B80          ; 0225A68C
	.word    0xE3550000          ; 0225A690
	.word    0x051F1B6C          ; 0225A694
	.word    0xE19190F0          ; 0225A698
	.word    0xE3590000          ; 0225A69C
	.word    0xBA00008C          ; 0225A6A0
	.word    0xE51F0B9C          ; 0225A6A4
	.word    0xE3A01F45          ; 0225A6A8
	.word    0xE0230199          ; 0225A6AC
	.word    0xE1D306DF          ; 0225A6B0
	.word    0xE3A0C001          ; 0225A6B4
	.word    0xE3500002          ; 0225A6B8
	.word    0xBA000004          ; 0225A6BC
	.word    0xE59D0010          ; 0225A6C0
	.word    0xE1590000          ; 0225A6C4
	.word    0x159D0034          ; 0225A6C8
	.word    0x11590000          ; 0225A6CC
	.word    0x03A0C000          ; 0225A6D0
	.word    0xE59D001C          ; 0225A6D4
	.word    0xE1D8E0F4          ; 0225A6D8
	.word    0xE5900000          ; 0225A6DC
	.word    0xE3A01F45          ; 0225A6E0
	.word    0xE5D02010          ; 0225A6E4
	.word    0xE51F0BE0          ; 0225A6E8
	.word    0xE100018E          ; 0225A6EC
	.word    0xE2821001          ; 0225A6F0
	.word    0xE1A01801          ; 0225A6F4
	.word    0xE1A01841          ; 0225A6F8
	.word    0xE58D1020          ; 0225A6FC
	.word    0xE1D01EF0          ; 0225A700
	.word    0xE3510000          ; 0225A704
	.word    0x159D0020          ; 0225A708
	.word    0x10800001          ; 0225A70C
	.word    0x11A00800          ; 0225A710
	.word    0x11A00840          ; 0225A714
	.word    0x158D0020          ; 0225A718
	.word    0xE35C0000          ; 0225A71C
	.word    0x0A00006C          ; 0225A720
	.word    0xE3570009          ; 0225A724
	.word    0xE3A01000          ; 0225A728
	.word    0x1A000008          ; 0225A72C
	.word    0xE2830C01          ; 0225A730
	.word    0xE1D010F8          ; 0225A734
	.word    0xE1D32DF4          ; 0225A738
	.word    0xE5D30074          ; 0225A73C
	.word    0xE0821001          ; 0225A740
	.word    0xE3500001          ; 0225A744
	.word    0xE1A00801          ; 0225A748
	.word    0xE1A01840          ; 0225A74C
	.word    0x01A0100B          ; 0225A750
	.word    0xE3570008          ; 0225A754
	.word    0x1A000008          ; 0225A758
	.word    0xE2830C01          ; 0225A75C
	.word    0xE1D010FA          ; 0225A760
	.word    0xE1D32DF6          ; 0225A764
	.word    0xE5D30074          ; 0225A768
	.word    0xE0821001          ; 0225A76C
	.word    0xE3500002          ; 0225A770
	.word    0xE1A00801          ; 0225A774
	.word    0xE1A01840          ; 0225A778
	.word    0x01A0100B          ; 0225A77C
	.word    0xE357000B          ; 0225A780
	.word    0x1A000008          ; 0225A784
	.word    0xE2830C01          ; 0225A788
	.word    0xE1D011F0          ; 0225A78C
	.word    0xE1D32DFC          ; 0225A790
	.word    0xE5D30074          ; 0225A794
	.word    0xE0821001          ; 0225A798
	.word    0xE3500005          ; 0225A79C
	.word    0xE1A00801          ; 0225A7A0
	.word    0xE1A01840          ; 0225A7A4
	.word    0x01A0100B          ; 0225A7A8
	.word    0xE357000A          ; 0225A7AC
	.word    0x1A000008          ; 0225A7B0
	.word    0xE2830C01          ; 0225A7B4
	.word    0xE1D010FE          ; 0225A7B8
	.word    0xE1D32DFA          ; 0225A7BC
	.word    0xE5D30074          ; 0225A7C0
	.word    0xE0821001          ; 0225A7C4
	.word    0xE3500004          ; 0225A7C8
	.word    0xE1A00801          ; 0225A7CC
	.word    0xE1A01840          ; 0225A7D0
	.word    0x01A0100B          ; 0225A7D4
	.word    0xE3570007          ; 0225A7D8
	.word    0x1A000005          ; 0225A7DC
	.word    0xE1D31DF8          ; 0225A7E0
	.word    0xE2830C01          ; 0225A7E4
	.word    0xE1D000FC          ; 0225A7E8
	.word    0xE0810000          ; 0225A7EC
	.word    0xE1A00800          ; 0225A7F0
	.word    0xE1A01840          ; 0225A7F4
	.word    0xE59D0038          ; 0225A7F8
	.word    0xE1510000          ; 0225A7FC
	.word    0xAA000035          ; 0225A800
	.word    0xE59D003C          ; 0225A804
	.word    0xE0400001          ; 0225A808
	.word    0xE1620086          ; 0225A80C
	.word    0xE59F092C          ; 0225A810
	.word    0xE0C31290          ; 0225A814
	.word    0xE0823003          ; 0225A818
	.word    0xE1A00FA2          ; 0225A81C
	.word    0xE08034C3          ; 0225A820
	.word    0xE1A00803          ; 0225A824
	.word    0xE1A06840          ; 0225A828
	.word    0xEBFFD4F5          ; 0225A82C
	.word    0xE59F2910          ; 0225A830
	.word    0xE0C13092          ; 0225A834
	.word    0xE1A02FA0          ; 0225A838
	.word    0xE0821341          ; 0225A83C
	.word    0xE3A02FFA          ; 0225A840
	.word    0xE0C31192          ; 0225A844
	.word    0xE0401001          ; 0225A848
	.word    0xE1A00801          ; 0225A84C
	.word    0xE1560840          ; 0225A850
	.word    0xDA00001F          ; 0225A854
	.word    0xE51F0D5C          ; 0225A858
	.word    0xE790010A          ; 0225A85C
	.word    0xE3500000          ; 0225A860
	.word    0x0A00001B          ; 0225A864
	.word    0xE3570008          ; 0225A868
	.word    0x059F18CC          ; 0225A86C
	.word    0x01A0208A          ; 0225A870
	.word    0x028D0094          ; 0225A874
	.word    0x018010B2          ; 0225A878
	.word    0xE3570009          ; 0225A87C
	.word    0x059D1024          ; 0225A880
	.word    0x01A0208A          ; 0225A884
	.word    0x028D0094          ; 0225A888
	.word    0x018010B2          ; 0225A88C
	.word    0xE357000B          ; 0225A890
	.word    0x059D1028          ; 0225A894
	.word    0x01A0208A          ; 0225A898
	.word    0x028D0094          ; 0225A89C
	.word    0x018010B2          ; 0225A8A0
	.word    0xE357000A          ; 0225A8A4
	.word    0x059D102C          ; 0225A8A8
	.word    0x01A0208A          ; 0225A8AC
	.word    0x028D0094          ; 0225A8B0
	.word    0x018010B2          ; 0225A8B4
	.word    0xE3570007          ; 0225A8B8
	.word    0x059D1030          ; 0225A8BC
	.word    0x01A0208A          ; 0225A8C0
	.word    0x028D0094          ; 0225A8C4
	.word    0x018010B2          ; 0225A8C8
	.word    0xE2840001          ; 0225A8CC
	.word    0xE1A00800          ; 0225A8D0
	.word    0xE1A04840          ; 0225A8D4
	.word    0xE58D9010          ; 0225A8D8
	.word    0xE59D0014          ; 0225A8DC
	.word    0xE2800001          ; 0225A8E0
	.word    0xE1A00800          ; 0225A8E4
	.word    0xE1A00840          ; 0225A8E8
	.word    0xE58D0014          ; 0225A8EC
	.word    0xE3500005          ; 0225A8F0
	.word    0xBAFFFF4A          ; 0225A8F4
	.word    0xE3540000          ; 0225A8F8
	.word    0xE3A06000          ; 0225A8FC
	.word    0x0A000207          ; 0225A900
	.word    0xE3550000          ; 0225A904
	.word    0x0A00001F          ; 0225A908
	.word    0xE1DD89F8          ; 0225A90C
	.word    0xE1DD59FA          ; 0225A910
	.word    0xE1DD99F6          ; 0225A914
	.word    0xE1DDA9F4          ; 0225A918
	.word    0xE58D8000          ; 0225A91C
	.word    0xE1DD49FC          ; 0225A920
	.word    0xE58D5004          ; 0225A924
	.word    0xE1A01006          ; 0225A928
	.word    0xE1A0200A          ; 0225A92C
	.word    0xE1A03009          ; 0225A930
	.word    0xE58D4008          ; 0225A934
	.word    0xE3A00005          ; 0225A938
	.word    0xEBFFF32D          ; 0225A93C
	.word    0xE58D8000          ; 0225A940
	.word    0xE58D5004          ; 0225A944
	.word    0xE58D4008          ; 0225A948
	.word    0xE59D4020          ; 0225A94C
	.word    0xE1A01006          ; 0225A950
	.word    0xE1A0200A          ; 0225A954
	.word    0xE1A03009          ; 0225A958
	.word    0xE3A0000A          ; 0225A95C
	.word    0xE58D400C          ; 0225A960
	.word    0xEBFFF323          ; 0225A964
	.word    0xE3570007          ; 0225A968
	.word    0x1A000005          ; 0225A96C
	.word    0xE1A01006          ; 0225A970
	.word    0xE3A0000C          ; 0225A974
	.word    0xEBFFF31E          ; 0225A978
	.word    0xE1A01006          ; 0225A97C
	.word    0xE3A00018          ; 0225A980
	.word    0xEBFFF31B          ; 0225A984
	.word    0xEA0001E2          ; 0225A988
	.word    0xE1DD89F8          ; 0225A98C
	.word    0xE1DD59FA          ; 0225A990
	.word    0xE1DD99F6          ; 0225A994
	.word    0xE1DDA9F4          ; 0225A998
	.word    0xE58D8000          ; 0225A99C
	.word    0xE1DD49FC          ; 0225A9A0
	.word    0xE58D5004          ; 0225A9A4
	.word    0xE1A01006          ; 0225A9A8
	.word    0xE1A0200A          ; 0225A9AC
	.word    0xE1A03009          ; 0225A9B0
	.word    0xE58D4008          ; 0225A9B4
	.word    0xE3A00011          ; 0225A9B8
	.word    0xEBFFF30D          ; 0225A9BC
	.word    0xE58D8000          ; 0225A9C0
	.word    0xE58D5004          ; 0225A9C4
	.word    0xE58D4008          ; 0225A9C8
	.word    0xE59D4020          ; 0225A9CC
	.word    0xE1A01006          ; 0225A9D0
	.word    0xE1A0200A          ; 0225A9D4
	.word    0xE1A03009          ; 0225A9D8
	.word    0xE3A00016          ; 0225A9DC
	.word    0xE58D400C          ; 0225A9E0
	.word    0xEBFFF303          ; 0225A9E4
	.word    0xE3570007          ; 0225A9E8
	.word    0x1A000005          ; 0225A9EC
	.word    0xE1A01006          ; 0225A9F0
	.word    0xE3A0000C          ; 0225A9F4
	.word    0xEBFFF2FE          ; 0225A9F8
	.word    0xE1A01006          ; 0225A9FC
	.word    0xE3A00018          ; 0225AA00
	.word    0xEBFFF2FB          ; 0225AA04
	.word    0xEA0001C2          ; 0225AA08
	.word    0xE59D0040          ; 0225AA0C
	.word    0xE51FEEE8          ; 0225AA10
	.word    0xE3500000          ; 0225AA14
	.word    0xE51F0F10          ; 0225AA18
	.word    0xE3A03F45          ; 0225AA1C
	.word    0xE28DA0A8          ; 0225AA20
	.word    0x1A000028          ; 0225AA24
	.word    0xE2661000          ; 0225AA28
	.word    0xE1A01801          ; 0225AA2C
	.word    0xE51F2F14          ; 0225AA30
	.word    0xE1A0C841          ; 0225AA34
	.word    0xE3550000          ; 0225AA38
	.word    0x11A01084          ; 0225AA3C
	.word    0x119E70F1          ; 0225AA40
	.word    0x051F1F38          ; 0225AA44
	.word    0x01A06084          ; 0225AA48
	.word    0x019170F6          ; 0225AA4C
	.word    0xE5D86006          ; 0225AA50
	.word    0xE3A01001          ; 0225AA54
	.word    0xE1160411          ; 0225AA58
	.word    0x0A000014          ; 0225AA5C
	.word    0xE3570000          ; 0225AA60
	.word    0xBA000012          ; 0225AA64
	.word    0xE1010387          ; 0225AA68
	.word    0xE5911034          ; 0225AA6C
	.word    0xE3510000          ; 0225AA70
	.word    0xDA00000E          ; 0225AA74
	.word    0xE1A0B084          ; 0225AA78
	.word    0xE18AC0BB          ; 0225AA7C
	.word    0xE1D810F4          ; 0225AA80
	.word    0xE1010381          ; 0225AA84
	.word    0xE1D11EFE          ; 0225AA88
	.word    0xE3510000          ; 0225AA8C
	.word    0x0A000007          ; 0225AA90
	.word    0xE19A90FB          ; 0225AA94
	.word    0xE1660189          ; 0225AA98
	.word    0xE0C71692          ; 0225AA9C
	.word    0xE1A01FA6          ; 0225AAA0
	.word    0xE08172C7          ; 0225AAA4
	.word    0xE1A01807          ; 0225AAA8
	.word    0xE0891841          ; 0225AAAC
	.word    0xE18A10BB          ; 0225AAB0
	.word    0xE2841001          ; 0225AAB4
	.word    0xE1A01801          ; 0225AAB8
	.word    0xE1A04841          ; 0225AABC
	.word    0xE3540005          ; 0225AAC0
	.word    0xBAFFFFDB          ; 0225AAC4
	.word    0xEA000031          ; 0225AAC8
	.word    0xE59FE678          ; 0225AACC
	.word    0xE59FC678          ; 0225AAD0
	.word    0xE59FB678          ; 0225AAD4
	.word    0xE59F1678          ; 0225AAD8
	.word    0xE28D90A8          ; 0225AADC
	.word    0xE1A00084          ; 0225AAE0
	.word    0xE3550000          ; 0225AAE4
	.word    0x119C00F0          ; 0225AAE8
	.word    0xE5D82006          ; 0225AAEC
	.word    0x019E00F0          ; 0225AAF0
	.word    0xE20030FF          ; 0225AAF4
	.word    0xE3A00001          ; 0225AAF8
	.word    0xE1120410          ; 0225AAFC
	.word    0x0A00001E          ; 0225AB00
	.word    0xE3530000          ; 0225AB04
	.word    0xBA00001C          ; 0225AB08
	.word    0xE3A00F45          ; 0225AB0C
	.word    0xE102B083          ; 0225AB10
	.word    0xE5920034          ; 0225AB14
	.word    0xE3500000          ; 0225AB18
	.word    0xDA000017          ; 0225AB1C
	.word    0xE5920038          ; 0225AB20
	.word    0xE1A0A084          ; 0225AB24
	.word    0xE0030096          ; 0225AB28
	.word    0xE0C02391          ; 0225AB2C
	.word    0xE1A02FA3          ; 0225AB30
	.word    0xE08202C0          ; 0225AB34
	.word    0xE1A00800          ; 0225AB38
	.word    0xE1A00840          ; 0225AB3C
	.word    0xE2600000          ; 0225AB40
	.word    0xE18900BA          ; 0225AB44
	.word    0xE1D820F4          ; 0225AB48
	.word    0xE3A00F45          ; 0225AB4C
	.word    0xE100B082          ; 0225AB50
	.word    0xE1D00EFE          ; 0225AB54
	.word    0xE3500000          ; 0225AB58
	.word    0x0A000007          ; 0225AB5C
	.word    0xE19970FA          ; 0225AB60
	.word    0xE1620087          ; 0225AB64
	.word    0xE0C30291          ; 0225AB68
	.word    0xE1A00FA2          ; 0225AB6C
	.word    0xE08032C3          ; 0225AB70
	.word    0xE1A00803          ; 0225AB74
	.word    0xE0870840          ; 0225AB78
	.word    0xE18900BA          ; 0225AB7C
	.word    0xE2840001          ; 0225AB80
	.word    0xE1A00800          ; 0225AB84
	.word    0xE1A04840          ; 0225AB88
	.word    0xE3540005          ; 0225AB8C
	.word    0xBAFFFFD2          ; 0225AB90
	.word    0xE3550000          ; 0225AB94
	.word    0xE3A03001          ; 0225AB98
	.word    0xE3A04000          ; 0225AB9C
	.word    0x0A000002          ; 0225ABA0
	.word    0xE1DD1AFC          ; 0225ABA4
	.word    0xE3A00012          ; 0225ABA8
	.word    0xEA000001          ; 0225ABAC
	.word    0xE1DD1AFC          ; 0225ABB0
	.word    0xE3A00006          ; 0225ABB4
	.word    0xE58D1000          ; 0225ABB8
	.word    0xE1DD2AFE          ; 0225ABBC
	.word    0xE1A01004          ; 0225ABC0
	.word    0xE58D2004          ; 0225ABC4
	.word    0xE1DD2BF0          ; 0225ABC8
	.word    0xE58D2008          ; 0225ABCC
	.word    0xE58D300C          ; 0225ABD0
	.word    0xE1DD2AF8          ; 0225ABD4
	.word    0xE1DD3AFA          ; 0225ABD8
	.word    0xEBFFF285          ; 0225ABDC
	.word    0xE1A01004          ; 0225ABE0
	.word    0xE3A0001D          ; 0225ABE4
	.word    0xEBFFF282          ; 0225ABE8
	.word    0xE1A01004          ; 0225ABEC
	.word    0xE3A0001F          ; 0225ABF0
	.word    0xE3A0201E          ; 0225ABF4
	.word    0xEA000148          ; 0225ABF8
	.word    0xE3A09001          ; 0225ABFC
	.word    0xE3550000          ; 0225AC00
	.word    0xE3A07000          ; 0225AC04
	.word    0x01A04009          ; 0225AC08
	.word    0xE1A0A000          ; 0225AC0C
	.word    0xE1A01007          ; 0225AC10
	.word    0xE20400FF          ; 0225AC14
	.word    0xEBFFD5F5          ; 0225AC18
	.word    0xE59D1040          ; 0225AC1C
	.word    0xE3510000          ; 0225AC20
	.word    0x1A00001C          ; 0225AC24
	.word    0xE2661000          ; 0225AC28
	.word    0xE1A01801          ; 0225AC2C
	.word    0xE59F4518          ; 0225AC30
	.word    0xE59F2518          ; 0225AC34
	.word    0xE59F350C          ; 0225AC38
	.word    0xE1A01841          ; 0225AC3C
	.word    0xE5D86006          ; 0225AC40
	.word    0xE1160719          ; 0225AC44
	.word    0x0A00000D          ; 0225AC48
	.word    0xE1100719          ; 0225AC4C
	.word    0x0A00000B          ; 0225AC50
	.word    0xE1A06087          ; 0225AC54
	.word    0xE3550000          ; 0225AC58
	.word    0x1194B0F6          ; 0225AC5C
	.word    0x0193B0F6          ; 0225AC60
	.word    0xE35B0000          ; 0225AC64
	.word    0xBA000005          ; 0225AC68
	.word    0xE3A06F45          ; 0225AC6C
	.word    0xE106268B          ; 0225AC70
	.word    0xE5966034          ; 0225AC74
	.word    0xE3560000          ; 0225AC78
	.word    0xC1A06087          ; 0225AC7C
	.word    0xC18A10B6          ; 0225AC80
	.word    0xE2876001          ; 0225AC84
	.word    0xE1A06806          ; 0225AC88
	.word    0xE1A07846          ; 0225AC8C
	.word    0xE3570005          ; 0225AC90
	.word    0xBAFFFFE9          ; 0225AC94
	.word    0xEA000024          ; 0225AC98
	.word    0xE59FA4A8          ; 0225AC9C
	.word    0xE59FB4A8          ; 0225ACA0
	.word    0xE59FE4A8          ; 0225ACA4
	.word    0xE3A0C001          ; 0225ACA8
	.word    0xE5D81006          ; 0225ACAC
	.word    0xE111071C          ; 0225ACB0
	.word    0x0A000018          ; 0225ACB4
	.word    0xE110071C          ; 0225ACB8
	.word    0x0A000016          ; 0225ACBC
	.word    0xE1A01087          ; 0225ACC0
	.word    0xE3550000          ; 0225ACC4
	.word    0x119B20F1          ; 0225ACC8
	.word    0x019A20F1          ; 0225ACCC
	.word    0xE3520000          ; 0225ACD0
	.word    0xBA000010          ; 0225ACD4
	.word    0xE3A01F45          ; 0225ACD8
	.word    0xE102E182          ; 0225ACDC
	.word    0xE5921034          ; 0225ACE0
	.word    0xE3510000          ; 0225ACE4
	.word    0xDA00000B          ; 0225ACE8
	.word    0xE1D213FE          ; 0225ACEC
	.word    0xE1A03087          ; 0225ACF0
	.word    0xE0040196          ; 0225ACF4
	.word    0xE59F1458          ; 0225ACF8
	.word    0xE0C92491          ; 0225ACFC
	.word    0xE1A01FA4          ; 0225AD00
	.word    0xE08192C9          ; 0225AD04
	.word    0xE1A01809          ; 0225AD08
	.word    0xE1A01841          ; 0225AD0C
	.word    0xE2612000          ; 0225AD10
	.word    0xE28D10A8          ; 0225AD14
	.word    0xE18120B3          ; 0225AD18
	.word    0xE2871001          ; 0225AD1C
	.word    0xE1A01801          ; 0225AD20
	.word    0xE1A07841          ; 0225AD24
	.word    0xE3570005          ; 0225AD28
	.word    0xBAFFFFDE          ; 0225AD2C
	.word    0xE3550000          ; 0225AD30
	.word    0xE3A04000          ; 0225AD34
	.word    0x0A000002          ; 0225AD38
	.word    0xE1DD2AFC          ; 0225AD3C
	.word    0xE3A00013          ; 0225AD40
	.word    0xEA000001          ; 0225AD44
	.word    0xE1DD2AFC          ; 0225AD48
	.word    0xE3A00007          ; 0225AD4C
	.word    0xE58D2000          ; 0225AD50
	.word    0xE1DD2AFE          ; 0225AD54
	.word    0xE1A01004          ; 0225AD58
	.word    0xE58D2004          ; 0225AD5C
	.word    0xE1DD2BF0          ; 0225AD60
	.word    0xE58D2008          ; 0225AD64
	.word    0xE1DD2AF8          ; 0225AD68
	.word    0xE1DD3AFA          ; 0225AD6C
	.word    0xEBFFF220          ; 0225AD70
	.word    0xEAFFFF99          ; 0225AD74
	.word    0xE3A0A001          ; 0225AD78
	.word    0xE3550000          ; 0225AD7C
	.word    0x01A0400A          ; 0225AD80
	.word    0xE1A09000          ; 0225AD84
	.word    0xE20400FF          ; 0225AD88
	.word    0xE3A01001          ; 0225AD8C
	.word    0xE3A07F45          ; 0225AD90
	.word    0xEBFFD596          ; 0225AD94
	.word    0xE59D1040          ; 0225AD98
	.word    0xE3510000          ; 0225AD9C
	.word    0x1A00001A          ; 0225ADA0
	.word    0xE2661000          ; 0225ADA4
	.word    0xE1A01801          ; 0225ADA8
	.word    0xE59F439C          ; 0225ADAC
	.word    0xE59F239C          ; 0225ADB0
	.word    0xE59F3390          ; 0225ADB4
	.word    0xE3A06000          ; 0225ADB8
	.word    0xE1A01841          ; 0225ADBC
	.word    0xE1A0B086          ; 0225ADC0
	.word    0xE3550000          ; 0225ADC4
	.word    0x1194C0FB          ; 0225ADC8
	.word    0x0193C0FB          ; 0225ADCC
	.word    0xE5D8B006          ; 0225ADD0
	.word    0xE11B061A          ; 0225ADD4
	.word    0x0A000006          ; 0225ADD8
	.word    0xE110061A          ; 0225ADDC
	.word    0x0A000004          ; 0225ADE0
	.word    0xE10B278C          ; 0225ADE4
	.word    0xE59BB034          ; 0225ADE8
	.word    0xE35B0000          ; 0225ADEC
	.word    0x01A0B086          ; 0225ADF0
	.word    0x018910BB          ; 0225ADF4
	.word    0xE2866001          ; 0225ADF8
	.word    0xE1A06806          ; 0225ADFC
	.word    0xE1A06846          ; 0225AE00
	.word    0xE3560005          ; 0225AE04
	.word    0xBAFFFFEC          ; 0225AE08
	.word    0xEA000022          ; 0225AE0C
	.word    0xE59FE338          ; 0225AE10
	.word    0xE3A0C000          ; 0225AE14
	.word    0xE5D81006          ; 0225AE18
	.word    0xE1110C1A          ; 0225AE1C
	.word    0x0A000018          ; 0225AE20
	.word    0xE1100C1A          ; 0225AE24
	.word    0x0A000016          ; 0225AE28
	.word    0xE3550000          ; 0225AE2C
	.word    0x11A0108C          ; 0225AE30
	.word    0x119E10F1          ; 0225AE34
	.word    0x01A0208C          ; 0225AE38
	.word    0x059F1308          ; 0225AE3C
	.word    0x019110F2          ; 0225AE40
	.word    0xE20120FF          ; 0225AE44
	.word    0xE59F1304          ; 0225AE48
	.word    0xE1021782          ; 0225AE4C
	.word    0xE5921034          ; 0225AE50
	.word    0xE3510000          ; 0225AE54
	.word    0x1A00000A          ; 0225AE58
	.word    0xE5921038          ; 0225AE5C
	.word    0xE1A0308C          ; 0225AE60
	.word    0xE0040196          ; 0225AE64
	.word    0xE59F12E8          ; 0225AE68
	.word    0xE0CB2491          ; 0225AE6C
	.word    0xE1A01FA4          ; 0225AE70
	.word    0xE081B2CB          ; 0225AE74
	.word    0xE1A0180B          ; 0225AE78
	.word    0xE1A01841          ; 0225AE7C
	.word    0xE2611000          ; 0225AE80
	.word    0xE18910B3          ; 0225AE84
	.word    0xE28C1001          ; 0225AE88
	.word    0xE1A01801          ; 0225AE8C
	.word    0xE1A0C841          ; 0225AE90
	.word    0xE35C0005          ; 0225AE94
	.word    0xBAFFFFDE          ; 0225AE98
	.word    0xE3550000          ; 0225AE9C
	.word    0xE3A0401E          ; 0225AEA0
	.word    0xE3A06001          ; 0225AEA4
	.word    0xE3A05000          ; 0225AEA8
	.word    0x0A000016          ; 0225AEAC
	.word    0xE1DD0AFC          ; 0225AEB0
	.word    0xE1A01005          ; 0225AEB4
	.word    0xE58D0000          ; 0225AEB8
	.word    0xE1DD2AFE          ; 0225AEBC
	.word    0xE3A00012          ; 0225AEC0
	.word    0xE58D2004          ; 0225AEC4
	.word    0xE1DD2BF0          ; 0225AEC8
	.word    0xE58D2008          ; 0225AECC
	.word    0xE58D600C          ; 0225AED0
	.word    0xE1DD2AF8          ; 0225AED4
	.word    0xE1DD3AFA          ; 0225AED8
	.word    0xEBFFF1C5          ; 0225AEDC
	.word    0xE1A01005          ; 0225AEE0
	.word    0xE3A0001D          ; 0225AEE4
	.word    0xEBFFF1C2          ; 0225AEE8
	.word    0xE1A00004          ; 0225AEEC
	.word    0xE1A01005          ; 0225AEF0
	.word    0xE1A02006          ; 0225AEF4
	.word    0xEBFFF1BE          ; 0225AEF8
	.word    0xE1A01005          ; 0225AEFC
	.word    0xE1A02004          ; 0225AF00
	.word    0xE3A0001F          ; 0225AF04
	.word    0xEA000084          ; 0225AF08
	.word    0xE1DD0AFC          ; 0225AF0C
	.word    0xE1A01005          ; 0225AF10
	.word    0xE58D0000          ; 0225AF14
	.word    0xE1DD2AFE          ; 0225AF18
	.word    0xE3A00006          ; 0225AF1C
	.word    0xE58D2004          ; 0225AF20
	.word    0xE1DD2BF0          ; 0225AF24
	.word    0xE58D2008          ; 0225AF28
	.word    0xE58D600C          ; 0225AF2C
	.word    0xE1DD2AF8          ; 0225AF30
	.word    0xE1DD3AFA          ; 0225AF34
	.word    0xEBFFF1AE          ; 0225AF38
	.word    0xE1DD2AFC          ; 0225AF3C
	.word    0xE1A01005          ; 0225AF40
	.word    0xE3A0000E          ; 0225AF44
	.word    0xE58D2000          ; 0225AF48
	.word    0xE1DD2AFE          ; 0225AF4C
	.word    0xE58D2004          ; 0225AF50
	.word    0xE1DD2BF0          ; 0225AF54
	.word    0xE58D2008          ; 0225AF58
	.word    0xE58D600C          ; 0225AF5C
	.word    0xE1DD2AF8          ; 0225AF60
	.word    0xE1DD3AFA          ; 0225AF64
	.word    0xEBFFF1A2          ; 0225AF68
	.word    0xE1A01005          ; 0225AF6C
	.word    0xE3A0001D          ; 0225AF70
	.word    0xEBFFF19F          ; 0225AF74
	.word    0xE1A00004          ; 0225AF78
	.word    0xE1A02006          ; 0225AF7C
	.word    0xE1A01005          ; 0225AF80
	.word    0xEAFFFFDB          ; 0225AF84
	.word    0xE3A07001          ; 0225AF88
	.word    0xE3550000          ; 0225AF8C
	.word    0xE3A0A000          ; 0225AF90
	.word    0x01A04007          ; 0225AF94
	.word    0xE1A0B000          ; 0225AF98
	.word    0xE1A0100A          ; 0225AF9C
	.word    0xE20400FF          ; 0225AFA0
	.word    0xE59F91A4          ; 0225AFA4
	.word    0xE59F61A4          ; 0225AFA8
	.word    0xEBFFD510          ; 0225AFAC
	.word    0xE59F1194          ; 0225AFB0
	.word    0xE1A0208A          ; 0225AFB4
	.word    0xE3550000          ; 0225AFB8
	.word    0x119930F2          ; 0225AFBC
	.word    0x019130F2          ; 0225AFC0
	.word    0xE5D82006          ; 0225AFC4
	.word    0xE1120A17          ; 0225AFC8
	.word    0x0A000009          ; 0225AFCC
	.word    0xE1100A17          ; 0225AFD0
	.word    0x0A000007          ; 0225AFD4
	.word    0xE3530000          ; 0225AFD8
	.word    0xBA000005          ; 0225AFDC
	.word    0xE3A02F45          ; 0225AFE0
	.word    0xE1026283          ; 0225AFE4
	.word    0xE5D22074          ; 0225AFE8
	.word    0xE3520001          ; 0225AFEC
	.word    0x01A0208A          ; 0225AFF0
	.word    0x018B70B2          ; 0225AFF4
	.word    0xE28A2001          ; 0225AFF8
	.word    0xE1A02802          ; 0225AFFC
	.word    0xE1A0A842          ; 0225B000
	.word    0xE35A0005          ; 0225B004
	.word    0xBAFFFFE9          ; 0225B008
	.word    0xE3550000          ; 0225B00C
	.word    0xE3A04000          ; 0225B010
	.word    0x0A000002          ; 0225B014
	.word    0xE1DD2AFC          ; 0225B018
	.word    0xE3A00017          ; 0225B01C
	.word    0xEA000001          ; 0225B020
	.word    0xE1DD2AFC          ; 0225B024
	.word    0xE3A0000B          ; 0225B028
	.word    0xE58D2000          ; 0225B02C
	.word    0xE1DD2AFE          ; 0225B030
	.word    0xE1A01004          ; 0225B034
	.word    0xE58D2004          ; 0225B038
	.word    0xE1DD2BF0          ; 0225B03C
	.word    0xE58D2008          ; 0225B040
	.word    0xE1DD2AF8          ; 0225B044
	.word    0xE1DD3AFA          ; 0225B048
	.word    0xEBFFF169          ; 0225B04C
	.word    0xEAFFFEE2          ; 0225B050
	.word    0xE3A07001          ; 0225B054
	.word    0xE3550000          ; 0225B058
	.word    0xE3A0A000          ; 0225B05C
	.word    0x01A04007          ; 0225B060
	.word    0xE1A0B000          ; 0225B064
	.word    0xE1A0100A          ; 0225B068
	.word    0xE20400FF          ; 0225B06C
	.word    0xE59F90D8          ; 0225B070
	.word    0xE59F60D8          ; 0225B074
	.word    0xEBFFD4DD          ; 0225B078
	.word    0xE59F10C8          ; 0225B07C
	.word    0xE1A0208A          ; 0225B080
	.word    0xE3550000          ; 0225B084
	.word    0x119930F2          ; 0225B088
	.word    0x019130F2          ; 0225B08C
	.word    0xE5D82006          ; 0225B090
	.word    0xE1120A17          ; 0225B094
	.word    0x0A000009          ; 0225B098
	.word    0xE1100A17          ; 0225B09C
	.word    0x0A000007          ; 0225B0A0
	.word    0xE3530000          ; 0225B0A4
	.word    0xBA000005          ; 0225B0A8
	.word    0xE3A02F45          ; 0225B0AC
	.word    0xE1026283          ; 0225B0B0
	.word    0xE5922034          ; 0225B0B4
	.word    0xE3520000          ; 0225B0B8
	.word    0x11A0208A          ; 0225B0BC
	.word    0x118B70B2          ; 0225B0C0
	.word    0xE28A2001          ; 0225B0C4
	.word    0xE1A02802          ; 0225B0C8
	.word    0xE1A0A842          ; 0225B0CC
	.word    0xE35A0005          ; 0225B0D0
	.word    0xBAFFFFE9          ; 0225B0D4
	.word    0xE3550000          ; 0225B0D8
	.word    0xE3A01000          ; 0225B0DC
	.word    0x0A000002          ; 0225B0E0
	.word    0xE1DD2AFC          ; 0225B0E4
	.word    0xE3A00017          ; 0225B0E8
	.word    0xEA000001          ; 0225B0EC
	.word    0xE1DD2AFC          ; 0225B0F0
	.word    0xE3A0000B          ; 0225B0F4
	.word    0xE58D2000          ; 0225B0F8
	.word    0xE1DD2AFE          ; 0225B0FC
	.word    0xE58D2004          ; 0225B100
	.word    0xE1DD2BF0          ; 0225B104
	.word    0xE58D2008          ; 0225B108
	.word    0xE1DD2AF8          ; 0225B10C
	.word    0xE1DD3AFA          ; 0225B110
	.word    0xEBFFF137          ; 0225B114
	.word    0xE3A0001D          ; 0225B118
	.word    0xE3A01000          ; 0225B11C
	.word    0xEBFFF134          ; 0225B120
.loc_0225B124:
	mov      r1, #0                   ; 0225B124 0010a0e3
	mov      r2, r1                   ; 0225B128 0120a0e1
	mov      r0, #0x1e                ; 0225B12C 1e00a0e3
	bl       Sub_022575F8             ; 0225B130 30f1ffeb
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


Sub_0225B15C::
; Uses multiply instructions
; arm at 0x0225B15C, 0x368 bytes
; calls: Sub_022575F8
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
	bl       Sub_022575F8             ; 0225B1A0 14f1ffeb
	mov      r1, r4                   ; 0225B1A4 0410a0e1
	mov      r0, #0x20                ; 0225B1A8 2000a0e3
	bl       Sub_022575F8             ; 0225B1AC 11f1ffeb
	mov      r1, r4                   ; 0225B1B0 0410a0e1
	mov      r2, sb                   ; 0225B1B4 0920a0e1
	mov      r0, #0x1f                ; 0225B1B8 1f00a0e3
	bl       Sub_022575F8             ; 0225B1BC 0df1ffeb
	mov      r0, #0x10                ; 0225B1C0 1000a0e3
	mov      r1, r4                   ; 0225B1C4 0410a0e1
	mov      r2, r7                   ; 0225B1C8 0720a0e1
	bl       Sub_022575F8             ; 0225B1CC 09f1ffeb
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
	bl       Sub_022575F8             ; 0225B238 eef0ffeb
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
	bl       Sub_022575F8             ; 0225B2C8 caf0ffeb
	str      r7, [sp]                 ; 0225B2CC 00708de5
	str      r6, [sp, #4]             ; 0225B2D0 04608de5
	str      r4, [sp, #8]             ; 0225B2D4 08408de5
	mov      r4, #1                   ; 0225B2D8 0140a0e3
	mov      r1, r5                   ; 0225B2DC 0510a0e1
	mov      r2, sb                   ; 0225B2E0 0920a0e1
	mov      r3, r8                   ; 0225B2E4 0830a0e1
	mov      r0, #0x12                ; 0225B2E8 1200a0e3
	str      r4, [sp, #0xc]           ; 0225B2EC 0c408de5
	bl       Sub_022575F8             ; 0225B2F0 c0f0ffeb
	mov      r1, r5                   ; 0225B2F4 0510a0e1
	mov      r0, #0x18                ; 0225B2F8 1800a0e3
	bl       Sub_022575F8             ; 0225B2FC bdf0ffeb
	mov      r1, r5                   ; 0225B300 0510a0e1
	mov      r2, r5                   ; 0225B304 0520a0e1
	mov      r0, #0x10                ; 0225B308 1000a0e3
	b        .loc_0225B47C            ; 0225B30C 5a0000ea
.loc_0225B310:
	bl       Sub_022575F8             ; 0225B310 b8f0ffeb
	mov      r1, r4                   ; 0225B314 0410a0e1
	mov      r0, #0x20                ; 0225B318 2000a0e3
	bl       Sub_022575F8             ; 0225B31C b5f0ffeb
	mov      r1, r4                   ; 0225B320 0410a0e1
	mov      r2, sb                   ; 0225B324 0920a0e1
	mov      r0, #0x1f                ; 0225B328 1f00a0e3
	bl       Sub_022575F8             ; 0225B32C b1f0ffeb
	mov      r0, #4                   ; 0225B330 0400a0e3
	mov      r1, r4                   ; 0225B334 0410a0e1
	mov      r2, r7                   ; 0225B338 0720a0e1
	bl       Sub_022575F8             ; 0225B33C adf0ffeb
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
	bl       Sub_022575F8             ; 0225B3A8 92f0ffeb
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
	bl       Sub_022575F8             ; 0225B438 6ef0ffeb
	str      r7, [sp]                 ; 0225B43C 00708de5
	str      r6, [sp, #4]             ; 0225B440 04608de5
	str      r4, [sp, #8]             ; 0225B444 08408de5
	mov      r4, #1                   ; 0225B448 0140a0e3
	mov      r1, r5                   ; 0225B44C 0510a0e1
	mov      r2, sb                   ; 0225B450 0920a0e1
	mov      r3, r8                   ; 0225B454 0830a0e1
	mov      r0, #6                   ; 0225B458 0600a0e3
	str      r4, [sp, #0xc]           ; 0225B45C 0c408de5
	bl       Sub_022575F8             ; 0225B460 64f0ffeb
	mov      r1, r5                   ; 0225B464 0510a0e1
	mov      r0, #0xc                 ; 0225B468 0c00a0e3
	bl       Sub_022575F8             ; 0225B46C 61f0ffeb
	mov      r1, r5                   ; 0225B470 0510a0e1
	mov      r2, r5                   ; 0225B474 0520a0e1
	mov      r0, #4                   ; 0225B478 0400a0e3
.loc_0225B47C:
	bl       Sub_022575F8             ; 0225B47C 5df0ffeb
	mov      r0, #0x1f                ; 0225B480 1f00a0e3
	mov      r1, r5                   ; 0225B484 0510a0e1
	mov      r2, #0x1e                ; 0225B488 1e20a0e3
	bl       Sub_022575F8             ; 0225B48C 59f0ffeb
	mov      r1, r5                   ; 0225B490 0510a0e1
	mov      r0, #0x24                ; 0225B494 2400a0e3
	bl       Sub_022575F8             ; 0225B498 56f0ffeb
.loc_0225B49C:
	mov      r1, #0                   ; 0225B49C 0010a0e3
	mov      r2, r1                   ; 0225B4A0 0120a0e1
	mov      r0, #0x1e                ; 0225B4A4 1e00a0e3
	bl       Sub_022575F8             ; 0225B4A8 52f0ffeb
	add      sp, sp, #0x1c            ; 0225B4AC 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225B4B0 f083bde8
	.word    0x0225FBF0          ; 0225B4B4
	.word    0x0225FBEA          ; 0225B4B8
	.word    0x0225FBB4          ; 0225B4BC
	.word    0x66666667          ; 0225B4C0


Sub_0225B4C4::
; Uses multiply instructions
; arm at 0x0225B4C4, 0x148 bytes
; calls: Sub_022575F8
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
	bl       Sub_022575F8             ; 0225B514 37f0ffeb
	mov      r1, r5                   ; 0225B518 0510a0e1
	mov      r2, r6                   ; 0225B51C 0620a0e1
	b        .loc_0225B558            ; 0225B520 0c0000ea
.loc_0225B524:
	mov      r6, #0                   ; 0225B524 0060a0e3
	mov      r1, r6                   ; 0225B528 0610a0e1
	mov      r0, #0x21                ; 0225B52C 2100a0e3
	bl       Sub_022575F8             ; 0225B530 30f0ffeb
	mov      r5, #0x2d                ; 0225B534 2d50a0e3
	mov      r1, r6                   ; 0225B538 0610a0e1
	mov      r3, r6                   ; 0225B53C 0630a0e1
	mov      r0, #1                   ; 0225B540 0100a0e3
	mov      r2, #2                   ; 0225B544 0220a0e3
	stm      sp, {r5, r6}             ; 0225B548 60008de8
	bl       Sub_022575F8             ; 0225B54C 29f0ffeb
	mov      r1, r6                   ; 0225B550 0610a0e1
	mov      r2, r5                   ; 0225B554 0520a0e1
.loc_0225B558:
	mov      r0, #0x1f                ; 0225B558 1f00a0e3
	bl       Sub_022575F8             ; 0225B55C 25f0ffeb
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
	bl       Sub_022575F8             ; 0225B5A8 12f0ffeb
	mov      r1, r4                   ; 0225B5AC 0410a0e1
	mov      r2, r5                   ; 0225B5B0 0520a0e1
	mov      r0, #0x1f                ; 0225B5B4 1f00a0e3
	bl       Sub_022575F8             ; 0225B5B8 0ef0ffeb
	add      sp, sp, #8               ; 0225B5BC 08d08de2
	pop      {r4, r5, r6, pc}         ; 0225B5C0 7080bde8
.loc_0225B5C4:
	mov      r5, #0                   ; 0225B5C4 0050a0e3
	mov      r1, r5                   ; 0225B5C8 0510a0e1
	mov      r0, #0x21                ; 0225B5CC 2100a0e3
	bl       Sub_022575F8             ; 0225B5D0 08f0ffeb
	mov      r4, #0x2d                ; 0225B5D4 2d40a0e3
	mov      r1, r5                   ; 0225B5D8 0510a0e1
	mov      r3, r5                   ; 0225B5DC 0530a0e1
	mov      r0, #1                   ; 0225B5E0 0100a0e3
	mov      r2, #0x11                ; 0225B5E4 1120a0e3
	stm      sp, {r4, r5}             ; 0225B5E8 30008de8
	bl       Sub_022575F8             ; 0225B5EC 01f0ffeb
	mov      r1, r5                   ; 0225B5F0 0510a0e1
	mov      r2, r4                   ; 0225B5F4 0420a0e1
	mov      r0, #0x1f                ; 0225B5F8 1f00a0e3
	bl       Sub_022575F8             ; 0225B5FC fdefffeb
	add      sp, sp, #8               ; 0225B600 08d08de2
	pop      {r4, r5, r6, pc}         ; 0225B604 7080bde8
	.word    0x0225FBF0          ; 0225B608


Sub_0225B60C::
; General logic (not yet identified)
; arm at 0x0225B60C, 0x94 bytes
; calls: Sub_022575F8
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
	bl       Sub_022575F8             ; 0225B640 ecefffeb
	mov      r1, r4                   ; 0225B644 0410a0e1
	mov      r2, r5                   ; 0225B648 0520a0e1
	mov      r0, #0x1f                ; 0225B64C 1f00a0e3
	bl       Sub_022575F8             ; 0225B650 e8efffeb
	add      sp, sp, #8               ; 0225B654 08d08de2
	pop      {r3, r4, r5, pc}         ; 0225B658 3880bde8
.loc_0225B65C:
	mov      r5, #0                   ; 0225B65C 0050a0e3
	mov      r1, r5                   ; 0225B660 0510a0e1
	mov      r0, #0x21                ; 0225B664 2100a0e3
	bl       Sub_022575F8             ; 0225B668 e2efffeb
	mov      r4, #0x2d                ; 0225B66C 2d40a0e3
	mov      r1, r5                   ; 0225B670 0510a0e1
	mov      r3, r5                   ; 0225B674 0530a0e1
	mov      r0, #1                   ; 0225B678 0100a0e3
	mov      r2, #0x12                ; 0225B67C 1220a0e3
	stm      sp, {r4, r5}             ; 0225B680 30008de8
	bl       Sub_022575F8             ; 0225B684 dbefffeb
	mov      r1, r5                   ; 0225B688 0510a0e1
	mov      r2, r4                   ; 0225B68C 0420a0e1
	mov      r0, #0x1f                ; 0225B690 1f00a0e3
	bl       Sub_022575F8             ; 0225B694 d7efffeb
	add      sp, sp, #8               ; 0225B698 08d08de2
	pop      {r3, r4, r5, pc}         ; 0225B69C 3880bde8


Sub_0225B6A0::
; General logic (not yet identified)
; arm at 0x0225B6A0, 0x94 bytes
; calls: Sub_022575F8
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
	bl       Sub_022575F8             ; 0225B6D4 c7efffeb
	mov      r1, r4                   ; 0225B6D8 0410a0e1
	mov      r2, r5                   ; 0225B6DC 0520a0e1
	mov      r0, #0x1f                ; 0225B6E0 1f00a0e3
	bl       Sub_022575F8             ; 0225B6E4 c3efffeb
	add      sp, sp, #8               ; 0225B6E8 08d08de2
	pop      {r3, r4, r5, pc}         ; 0225B6EC 3880bde8
.loc_0225B6F0:
	mov      r5, #0                   ; 0225B6F0 0050a0e3
	mov      r1, r5                   ; 0225B6F4 0510a0e1
	mov      r0, #0x21                ; 0225B6F8 2100a0e3
	bl       Sub_022575F8             ; 0225B6FC bdefffeb
	mov      r4, #0x2d                ; 0225B700 2d40a0e3
	mov      r1, r5                   ; 0225B704 0510a0e1
	mov      r3, r5                   ; 0225B708 0530a0e1
	mov      r0, #1                   ; 0225B70C 0100a0e3
	mov      r2, #0x24                ; 0225B710 2420a0e3
	stm      sp, {r4, r5}             ; 0225B714 30008de8
	bl       Sub_022575F8             ; 0225B718 b6efffeb
	mov      r1, r5                   ; 0225B71C 0510a0e1
	mov      r2, r4                   ; 0225B720 0420a0e1
	mov      r0, #0x1f                ; 0225B724 1f00a0e3
	bl       Sub_022575F8             ; 0225B728 b2efffeb
	add      sp, sp, #8               ; 0225B72C 08d08de2
	pop      {r3, r4, r5, pc}         ; 0225B730 3880bde8


Sub_0225B734::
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
	bl       Sub_020CA784             ; 0225B778 01bcf9eb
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


Thunk_0225B7A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225B7A8, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0225B7A8 00c09fe5
	bx       ip                       ; 0225B7AC 1cff2fe1
	; func pointer -> Sub_0225B81C
	.word    0x0225B81C          ; 0225B7B0


Sub_0225B7B4::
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
	bl       Sub_020CA784             ; 0225B7F8 e1bbf9eb
	ldr      r0, [r4]                 ; 0225B7FC 000094e5
	sub      r1, r5, #1               ; 0225B800 011045e2
	add      r0, r0, #0xf00           ; 0225B804 0f0c80e2
	strh     r5, [r0, #0xbc]          ; 0225B808 bc5bc0e1
	ldr      r0, [r4]                 ; 0225B80C 000094e5
	str      r1, [r0, #0xfb8]         ; 0225B810 b81f80e5
	pop      {r3, r4, r5, pc}         ; 0225B814 3880bde8
	.word    0x0225F900          ; 0225B818


Sub_0225B81C::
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


Sub_0225B864::
; Contains a loop
; arm at 0x0225B864, 0x1BC bytes
; calls: Sub_0225BA20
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
	bl       Sub_020A51B8             ; 0225B9AC 0126f9eb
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
	blt      Sub_0225BA20             ; 0225B9F8 080000ba
	ldr      r0, [r7]                 ; 0225B9FC 000097e5
	mov      r1, #0                   ; 0225BA00 0010a0e3
	str      r1, [r0, #0xfc8]         ; 0225BA04 c81f80e5
	ldr      r0, [r7]                 ; 0225BA08 000097e5
	add      r0, r0, #0xf00           ; 0225BA0C 0f0c80e2
	ldrsh    r1, [r0, #0xbe]          ; 0225BA10 fe1bd0e1
	cmp      r1, #0                   ; 0225BA14 000051e3
	subgt    r1, r1, #1               ; 0225BA18 011041c2
	strhgt   r1, [r0, #0xbe]          ; 0225BA1C be1bc0c1


Sub_0225BA20::
; Leaf function (calls nothing)
; arm at 0x0225BA20, 0xD0 bytes
; called from 1 known site(s)
	.arm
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
	bl       Sub_020A51B8             ; 0225BAA4 c325f9eb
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


Sub_0225BAF0::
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
	; ptr 0x0225BBF8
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
	.word    0x0225BBF8          ; 0225BB9C


Sub_0225BBA0::
; Leaf function (calls nothing)
; arm at 0x0225BBA0, 0x7C bytes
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
	.word    0xE59F3018          ; 0225BBF8
	.word    0xE593C004          ; 0225BBFC
	.word    0xE58C10AC          ; 0225BC00
	.word    0xE5931004          ; 0225BC04
	.word    0xE58120B0          ; 0225BC08
	.word    0xE5931004          ; 0225BC0C
	.word    0xE58100A4          ; 0225BC10
	.word    0xE12FFF1E          ; 0225BC14
	.word    0x022608B8          ; 0225BC18


Sub_0225BC1C::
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


Sub_0225BC3C::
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


Sub_0225BC5C::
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


Sub_0225BC84::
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


Sub_0225BCA4::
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


Sub_0225BCD0::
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


Sub_0225BCF0::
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


Sub_0225BD10::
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


Sub_0225BD30::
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


Sub_0225BDF0::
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


Sub_0225BE4C::
; General logic (not yet identified)
; arm at 0x0225BE4C, 0x188 bytes
; calls: Sub_0225BD30, Sub_0225BDF0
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
	bl       Sub_0225BD30             ; 0225BED0 96ffffeb
	cmp      r0, #0                   ; 0225BED4 000050e3
	ldrne    r0, [r5, #4]             ; 0225BED8 04009515
	strne    r4, [r0, #0x9c]          ; 0225BEDC 9c408015
	pop      {r4, r5, r6, pc}         ; 0225BEE0 7080bde8
.loc_0225BEE4:
	mov      r6, #0x80                ; 0225BEE4 8060a0e3
	mov      r0, r4                   ; 0225BEE8 0400a0e1
	mov      r2, r6                   ; 0225BEEC 0620a0e1
	bl       Sub_0225BDF0             ; 0225BEF0 beffffeb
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
	bl       Sub_0225BD30             ; 0225BF24 81ffffeb
	cmp      r0, #0                   ; 0225BF28 000050e3
	ldrne    r0, [r5, #4]             ; 0225BF2C 04009515
	strne    r4, [r0, #0x9c]          ; 0225BF30 9c408015
	pop      {r4, r5, r6, pc}         ; 0225BF34 7080bde8
.loc_0225BF38:
	mov      r6, #0x14                ; 0225BF38 1460a0e3
	mov      r2, r6                   ; 0225BF3C 0620a0e1
	add      r1, r1, #0x80            ; 0225BF40 801081e2
	mov      r0, #1                   ; 0225BF44 0100a0e3
	bl       Sub_0225BDF0             ; 0225BF48 a8ffffeb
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
	bl       Sub_0225BD30             ; 0225BF80 6affffeb
	cmp      r0, #0                   ; 0225BF84 000050e3
	ldrne    r0, [r5, #4]             ; 0225BF88 04009515
	strne    r4, [r0, #0x9c]          ; 0225BF8C 9c408015
	pop      {r4, r5, r6, pc}         ; 0225BF90 7080bde8
.loc_0225BF94:
	mov      r6, #4                   ; 0225BF94 0460a0e3
	mov      r2, r6                   ; 0225BF98 0620a0e1
	add      r1, r1, #0x94            ; 0225BF9C 941081e2
	mov      r0, #2                   ; 0225BFA0 0200a0e3
	bl       Sub_0225BDF0             ; 0225BFA4 91ffffeb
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


Sub_0225BFD4::
; General logic (not yet identified)
; arm at 0x0225BFD4, 0xA0 bytes
; calls: Sub_0225BC3C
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
	bl       Sub_0225BC3C             ; 0225C048 fbfeffeb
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


Sub_0225C074::
; General logic (not yet identified)
; arm at 0x0225C074, 0x384 bytes
; calls: Sub_022453AC, Sub_022447CC, Sub_02244820, Sub_0225C3F8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225C074 70402de9
	ldr      r1, [pc, #0x39c]         ; 0225C078 9c139fe5
	mov      r5, r0                   ; 0225C07C 0050a0e1
	ldrb     r0, [r1]                 ; 0225C080 0000d1e5
	cmp      r0, #0                   ; 0225C084 000050e3
	bne      .loc_0225C3C0            ; 0225C088 cc00001a
	mov      r0, #3                   ; 0225C08C 0300a0e3
	bl       Sub_022453AC             ; 0225C090 c5a4ffeb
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
	.word    0xEA0000B2          ; 0225C0BC
	.word    0xEA00001D          ; 0225C0C0
	.word    0xEA00001C          ; 0225C0C4
	.word    0xEA000025          ; 0225C0C8
	.word    0xEA00001A          ; 0225C0CC
	.word    0xEA00002B          ; 0225C0D0
	.word    0xEA000022          ; 0225C0D4
	.word    0xEA000033          ; 0225C0D8
	.word    0xEA000016          ; 0225C0DC
	.word    0xEA0000A9          ; 0225C0E0
	.word    0xEA000026          ; 0225C0E4
	.word    0xEA0000A7          ; 0225C0E8
	.word    0xEA00001C          ; 0225C0EC
	.word    0xEA0000A5          ; 0225C0F0
	.word    0xEA00002C          ; 0225C0F4
	.word    0xEA00003C          ; 0225C0F8
	.word    0xEA00000E          ; 0225C0FC
	.word    0xEA0000A1          ; 0225C100
	.word    0xEA0000A0          ; 0225C104
	.word    0xEA00009F          ; 0225C108
	.word    0xEA00001C          ; 0225C10C
	.word    0xEA00002D          ; 0225C110
	.word    0xEA00009C          ; 0225C114
	.word    0xEA00009B          ; 0225C118
	.word    0xEA000010          ; 0225C11C
	.word    0xEA000099          ; 0225C120
	.word    0xEA000098          ; 0225C124
	.word    0xEA000038          ; 0225C128
	.word    0xEA00001E          ; 0225C12C
	.word    0xEA000095          ; 0225C130
	.word    0xEA00002D          ; 0225C134
	.word    0xEA000035          ; 0225C138
	.word    0xE3A01058          ; 0225C13C
	.word    0xE3A02001          ; 0225C140
	.word    0xE1100412          ; 0225C144
	.word    0x1A000002          ; 0225C148
	.word    0xE2844001          ; 0225C14C
	.word    0xE3540004          ; 0225C150
	.word    0xBAFFFFFA          ; 0225C154
	.word    0xE0000194          ; 0225C158
	.word    0xE2404048          ; 0225C15C
	.word    0xEA000020          ; 0225C160
	.word    0xE3A01058          ; 0225C164
	.word    0xE3A02001          ; 0225C168
	.word    0xE1100412          ; 0225C16C
	.word    0x1A000002          ; 0225C170
	.word    0xE2844001          ; 0225C174
	.word    0xE3540004          ; 0225C178
	.word    0xBAFFFFFA          ; 0225C17C
	.word    0xEAFFFFF4          ; 0225C180
	.word    0xE3A01058          ; 0225C184
	.word    0xE3A02001          ; 0225C188
	.word    0xE1100412          ; 0225C18C
	.word    0x1A000002          ; 0225C190
	.word    0xE2844001          ; 0225C194
	.word    0xE3540004          ; 0225C198
	.word    0xBAFFFFFA          ; 0225C19C
	.word    0xE0000194          ; 0225C1A0
	.word    0xE2804010          ; 0225C1A4
	.word    0xEA00000E          ; 0225C1A8
	.word    0xE3A01058          ; 0225C1AC
	.word    0xE3A02001          ; 0225C1B0
	.word    0xE1100412          ; 0225C1B4
	.word    0x1A000002          ; 0225C1B8
	.word    0xE2844001          ; 0225C1BC
	.word    0xE3540004          ; 0225C1C0
	.word    0xBAFFFFFA          ; 0225C1C4
	.word    0xEAFFFFF4          ; 0225C1C8
	.word    0xE3A01001          ; 0225C1CC
	.word    0xE1100411          ; 0225C1D0
	.word    0x1A000002          ; 0225C1D4
	.word    0xE2844001          ; 0225C1D8
	.word    0xE3540004          ; 0225C1DC
	.word    0xBAFFFFFA          ; 0225C1E0
	.word    0xE3A04068          ; 0225C1E4
	.word    0xE3A02020          ; 0225C1E8
	.word    0xEA000066          ; 0225C1EC
	.word    0xE3A01058          ; 0225C1F0
	.word    0xE3A02001          ; 0225C1F4
	.word    0xE1100412          ; 0225C1F8
	.word    0x1A000002          ; 0225C1FC
	.word    0xE2844001          ; 0225C200
	.word    0xE3540004          ; 0225C204
	.word    0xBAFFFFFA          ; 0225C208
	.word    0xEAFFFFE3          ; 0225C20C
	.word    0xEAFFFFF3          ; 0225C210
	.word    0xEAFFFFF2          ; 0225C214
.loc_0225C218:
	cmp      r0, #0x1f                ; 0225C218 1f0050e3
	addls    pc, pc, r0, lsl #2       ; 0225C21C 00f18f90
	b        .loc_0225C38C            ; 0225C220 590000ea
	.word    0xEA000058          ; 0225C224
	.word    0xEA00001D          ; 0225C228
	.word    0xEA00001C          ; 0225C22C
	.word    0xEA000028          ; 0225C230
	.word    0xEA00001A          ; 0225C234
	.word    0xEA00002E          ; 0225C238
	.word    0xEA000025          ; 0225C23C
	.word    0xEA000039          ; 0225C240
	.word    0xEA000016          ; 0225C244
	.word    0xEA00004F          ; 0225C248
	.word    0xEA000029          ; 0225C24C
	.word    0xEA00004D          ; 0225C250
	.word    0xEA00001F          ; 0225C254
	.word    0xEA00004B          ; 0225C258
	.word    0xEA000032          ; 0225C25C
	.word    0xEA00003A          ; 0225C260
	.word    0xEA00000E          ; 0225C264
	.word    0xEA000047          ; 0225C268
	.word    0xEA000046          ; 0225C26C
	.word    0xEA000045          ; 0225C270
	.word    0xEA00001F          ; 0225C274
	.word    0xEA000033          ; 0225C278
	.word    0xEA000042          ; 0225C27C
	.word    0xEA000041          ; 0225C280
	.word    0xEA000013          ; 0225C284
	.word    0xEA00003F          ; 0225C288
	.word    0xEA00003E          ; 0225C28C
	.word    0xEA000036          ; 0225C290
	.word    0xEA000024          ; 0225C294
	.word    0xEA00003B          ; 0225C298
	.word    0xEA00002B          ; 0225C29C
	.word    0xEA000033          ; 0225C2A0
	.word    0xE3A06030          ; 0225C2A4
	.word    0xE3A01001          ; 0225C2A8
	.word    0xE1100411          ; 0225C2AC
	.word    0x1A000002          ; 0225C2B0
	.word    0xE2844001          ; 0225C2B4
	.word    0xE3540005          ; 0225C2B8
	.word    0xBAFFFFFA          ; 0225C2BC
	.word    0xE3A00000          ; 0225C2C0
	.word    0xEBFFA08B          ; 0225C2C4
	.word    0xE0210694          ; 0225C2C8
	.word    0xE3A00001          ; 0225C2CC
	.word    0xE2414060          ; 0225C2D0
	.word    0xEA00002A          ; 0225C2D4
	.word    0xE3A06030          ; 0225C2D8
	.word    0xE3A01001          ; 0225C2DC
	.word    0xE1100411          ; 0225C2E0
	.word    0x1A000002          ; 0225C2E4
	.word    0xE2844001          ; 0225C2E8
	.word    0xE3540004          ; 0225C2EC
	.word    0xBAFFFFFA          ; 0225C2F0
	.word    0xEAFFFFF1          ; 0225C2F4
	.word    0xE3A06030          ; 0225C2F8
	.word    0xE3A01001          ; 0225C2FC
	.word    0xE1100411          ; 0225C300
	.word    0x1A000002          ; 0225C304
	.word    0xE2844001          ; 0225C308
	.word    0xE3540004          ; 0225C30C
	.word    0xBAFFFFFA          ; 0225C310
	.word    0xE3A00000          ; 0225C314
	.word    0xEBFFA076          ; 0225C318
	.word    0xE0210694          ; 0225C31C
	.word    0xE3A00001          ; 0225C320
	.word    0xE2414030          ; 0225C324
	.word    0xEA000015          ; 0225C328
	.word    0xE3A06030          ; 0225C32C
	.word    0xE3A01001          ; 0225C330
	.word    0xE1100411          ; 0225C334
	.word    0x1A000002          ; 0225C338
	.word    0xE2844001          ; 0225C33C
	.word    0xE3540004          ; 0225C340
	.word    0xBAFFFFFA          ; 0225C344
	.word    0xEAFFFFF1          ; 0225C348
	.word    0xEA000008          ; 0225C34C
	.word    0xE3A06030          ; 0225C350
	.word    0xE3A01001          ; 0225C354
	.word    0xE1100411          ; 0225C358
	.word    0x1A000002          ; 0225C35C
	.word    0xE2844001          ; 0225C360
	.word    0xE3540004          ; 0225C364
	.word    0xBAFFFFFA          ; 0225C368
	.word    0xEAFFFFE8          ; 0225C36C
	.word    0xEAFFFFFF          ; 0225C370
	.word    0xE1A00004          ; 0225C374
	.word    0xEBFFA05E          ; 0225C378
	.word    0xE2804000          ; 0225C37C
	.word    0xE3A00001          ; 0225C380
	.word    0xEBFFA05B          ; 0225C384
	.word    0xE1A02000          ; 0225C388
.loc_0225C38C:
	ldrsh    r3, [r5, #4]             ; 0225C38C f430d5e1
	ldrsh    r0, [r5]                 ; 0225C390 f000d5e1
	mov      r1, r4                   ; 0225C394 0410a0e1
	add      r0, r3, r0, lsl #1       ; 0225C398 800083e0
	lsl      r0, r0, #0x10            ; 0225C39C 0008a0e1
	asr      r0, r0, #0x10            ; 0225C3A0 4008a0e1
	bl       Sub_0208EBE4             ; 0225C3A4 0ecaf8eb
	bl       Sub_022447CC             ; 0225C3A8 07a1ffeb
	ldr      r0, [pc, #0x68]          ; 0225C3AC 68009fe5
	ldrb     r1, [r0]                 ; 0225C3B0 0010d0e5
	add      r1, r1, #1               ; 0225C3B4 011081e2
	strb     r1, [r0]                 ; 0225C3B8 0010c0e5
	b        .loc_0225C414            ; 0225C3BC 140000ea
.loc_0225C3C0:
	cmp      r0, #1                   ; 0225C3C0 010050e3
	bne      .loc_0225C414            ; 0225C3C4 1200001a
	bl       #0x208ecfc               ; 0225C3C8 4bcaf8eb
	lsl      r0, r0, #0x10            ; 0225C3CC 0008a0e1
	lsr      r0, r0, #0x10            ; 0225C3D0 2008a0e1
	bl       Sub_02244820             ; 0225C3D4 11a1ffeb
	bl       Sub_0208ED1C             ; 0225C3D8 4fcaf8eb
	cmp      r0, #0                   ; 0225C3DC 000050e3
	; ptr 0x0225F63C
	ldrge    r1, [pc, #0x38]          ; 0225C3E0 38109fa5
	lslge    r0, r0, #1               ; 0225C3E4 8000a0a1
	ldrshge  r0, [r1, r0]             ; 0225C3E8 f00091a1
	cmpge    r0, #0                   ; 0225C3EC 000050a3
	blt      Sub_0225C3F8             ; 0225C3F0 000000ba
	bl       Sub_0208C1D4             ; 0225C3F4 76bff8eb


Sub_0225C3F8::
; General logic (not yet identified)
; arm at 0x0225C3F8, 0x2C bytes
; calls: Sub_022447F8
; called from 1 known site(s)
	.arm
	bl       Sub_0208EC44             ; 0225C3F8 11caf8eb
	cmp      r0, #0                   ; 0225C3FC 000050e3
	bne      .loc_0225C414            ; 0225C400 0300001a
	bl       Sub_0208C2C8             ; 0225C404 afbff8eb
	bl       Sub_022447F8             ; 0225C408 faa0ffeb
	mov      r0, #1                   ; 0225C40C 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0225C410 7080bde8
.loc_0225C414:
	mov      r0, #0                   ; 0225C414 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0225C418 7080bde8
	.word    0x0226086C          ; 0225C41C
	.word    0x0225F63C          ; 0225C420


Sub_0225C424::
; General logic (not yet identified)
; arm at 0x0225C424, 0x44 bytes
; calls: Sub_02246D34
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
	bl       Sub_02246D34             ; 0225C458 35aaffeb
	mov      r0, #1                   ; 0225C45C 0100a0e3
	add      sp, sp, #8               ; 0225C460 08d08de2
	pop      {r3, pc}                 ; 0225C464 0880bde8


Sub_0225C468::
; General logic (not yet identified)
; arm at 0x0225C468, 0x18 bytes
; calls: Sub_02246E20
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225C468 08402de9
	bl       Sub_02246E20             ; 0225C46C 6baaffeb
	cmp      r0, #0                   ; 0225C470 000050e3
	moveq    r0, #1                   ; 0225C474 0100a003
	movne    r0, #0                   ; 0225C478 0000a013
	pop      {r3, pc}                 ; 0225C47C 0880bde8


Sub_0225C480::
; Leaf function (calls nothing)
; arm at 0x0225C480, 0x28 bytes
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


Sub_0225C4A8::
; Uses multiply instructions
; arm at 0x0225C4A8, 0x94 bytes
; calls: Sub_0225C4A8, Sub_02244638, Sub_0224476C
; called from 1 known site(s)
	.arm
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
	blo      Sub_0225C4A8             ; 0225C4D8 f2ffff3a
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
; calls: Sub_022472C8, Sub_02247B2C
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
	bl       Sub_02247B2C             ; 0225C57C 6aadffeb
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
	bl       Sub_02247B2C             ; 0225C5B0 5dadffeb
	cmp      r0, #0                   ; 0225C5B4 000050e3
	moveq    r0, #1                   ; 0225C5B8 0100a003
	popeq    {r4, pc}                 ; 0225C5BC 1080bd08
.loc_0225C5C0:
	mov      r0, #0                   ; 0225C5C0 0000a0e3
	pop      {r4, pc}                 ; 0225C5C4 1080bde8
	.word    0x0226086C          ; 0225C5C8


Sub_0225C5CC::
; Leaf function (calls nothing)
; arm at 0x0225C5CC, 0x30 bytes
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


Sub_0225C5FC::
; Uses multiply instructions
; arm at 0x0225C5FC, 0x3C bytes
; calls: BattleFindUnitIndex, Sub_0225C638
; called from 1 known site(s)
	.arm
	and      r0, r8, #0xff            ; 0225C5FC ff0008e2
	mov      r1, #1                   ; 0225C600 0110a0e3
	bl       BattleFindUnitIndex      ; 0225C604 14d0ffeb
	cmp      r0, #0                   ; 0225C608 000050e3
	blt      Sub_0225C638             ; 0225C60C 090000ba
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


Sub_0225C638::
; Uses multiply instructions
; arm at 0x0225C638, 0xAC bytes
; calls: Sub_02250394, Sub_0225C6E4, BattleFindUnitIndex, Sub_0224513C, Sub_022452A4, Sub_02245350, Sub_02247A28, Sub_022427E8
; called from 1 known site(s)
	.arm
	lsl      r0, r8, #1               ; 0225C638 8800a0e1
	ldrsh    r1, [sl, r0]             ; 0225C63C f0109ae1
	ldr      r0, [pc, #0x154]         ; 0225C640 54019fe5
	cmp      r1, r0                   ; 0225C644 000051e1
	bne      .loc_0225C65C            ; 0225C648 0300001a
	bl       Sub_02250394             ; 0225C64C 50cfffeb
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
	ble      Sub_0225C6E4             ; 0225C678 190000da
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
	bl       Sub_022427E8             ; 0225C6D4 4398ffeb
	add      r0, r6, #1               ; 0225C6D8 010086e2
	lsl      r0, r0, #0x10            ; 0225C6DC 0008a0e1
	lsr      r6, r0, #0x10            ; 0225C6E0 2068a0e1


Sub_0225C6E4::
; General logic (not yet identified)
; arm at 0x0225C6E4, 0x5C bytes
; calls: Sub_0225C5FC, Sub_02247AEC
; called from 1 known site(s)
	.arm
	add      r0, r8, #1               ; 0225C6E4 010088e2
	lsl      r0, r0, #0x10            ; 0225C6E8 0008a0e1
	lsr      r8, r0, #0x10            ; 0225C6EC 2088a0e1
	cmp      r8, #5                   ; 0225C6F0 050058e3
	blo      Sub_0225C5FC             ; 0225C6F4 c0ffff3a
	cmp      r6, #0                   ; 0225C6F8 000056e3
	beq      .loc_0225C708            ; 0225C6FC 0100000a
	mov      r0, #0x19                ; 0225C700 1900a0e3
	bl       Sub_0208C1D4             ; 0225C704 b2bef8eb
.loc_0225C708:
	ldr      r0, [pc, #0x88]          ; 0225C708 88009fe5
	ldrb     r1, [r0]                 ; 0225C70C 0010d0e5
	add      r1, r1, #1               ; 0225C710 011081e2
	strb     r1, [r0]                 ; 0225C714 0010c0e5
	b        .loc_0225C790            ; 0225C718 1c0000ea
.loc_0225C71C:
	cmp      r0, #1                   ; 0225C71C 010050e3
	bne      .loc_0225C790            ; 0225C720 1a00001a
	bl       Sub_02247AEC             ; 0225C724 f0acffeb
	cmp      r0, #0                   ; 0225C728 000050e3
	bne      .loc_0225C790            ; 0225C72C 1700001a
	ldr      r4, [pc, #0x68]          ; 0225C730 68409fe5
	mov      r7, r5                   ; 0225C734 0570a0e1
	mov      r6, #1                   ; 0225C738 0160a0e3
	mov      r8, #0x114               ; 0225C73C 458fa0e3


Sub_0225C740::
; Uses multiply instructions
; arm at 0x0225C740, 0x34 bytes
; calls: Sub_0225C774, BattleFindUnitIndex, Sub_0224513C
; called from 1 known site(s)
	.arm
	lsl      r0, r7, #1               ; 0225C740 8700a0e1
	ldrsh    r0, [sl, r0]             ; 0225C744 f0009ae1
	cmp      r0, #0                   ; 0225C748 000050e3
	ble      Sub_0225C774             ; 0225C74C 080000da
	mov      r1, r6                   ; 0225C750 0610a0e1
	and      r0, r7, #0xff            ; 0225C754 ff0007e2
	bl       BattleFindUnitIndex      ; 0225C758 bfcfffeb
	smlabb   r0, r0, r8, r4           ; 0225C75C 804800e1
	ldrsb    r0, [r0, #0x6e]          ; 0225C760 de06d0e1
	mov      r1, r5                   ; 0225C764 0510a0e1
	lsl      r0, r6, r0               ; 0225C768 1600a0e1
	and      r0, r0, #0xff            ; 0225C76C ff0000e2
	bl       Sub_0224513C             ; 0225C770 71a2ffeb


Sub_0225C774::
; General logic (not yet identified)
; arm at 0x0225C774, 0x30 bytes
; calls: Sub_0225C740
; called from 1 known site(s)
	.arm
	add      r0, r7, #1               ; 0225C774 010087e2
	lsl      r0, r0, #0x10            ; 0225C778 0008a0e1
	lsr      r7, r0, #0x10            ; 0225C77C 2078a0e1
	cmp      r7, #5                   ; 0225C780 050057e3
	blo      Sub_0225C740             ; 0225C784 edffff3a
	mov      r0, #1                   ; 0225C788 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225C78C f88fbde8
.loc_0225C790:
	mov      r0, #0                   ; 0225C790 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225C794 f88fbde8
	.word    0x0226086C          ; 0225C798
	.word    0x0000272E          ; 0225C79C
	.word    0x0225FB7C          ; 0225C7A0


Sub_0225C7A4::
; Leaf function (calls nothing)
; arm at 0x0225C7A4, 0x2C bytes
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


Sub_0225C7D0::
; General logic (not yet identified)
; arm at 0x0225C7D0, 0x24 bytes
; calls: Sub_0225C7F4, Sub_02243F54
; called from 1 known site(s)
	.arm
	lsl      r0, sb, #1               ; 0225C7D0 8900a0e1
	ldrsh    r1, [sl, r0]             ; 0225C7D4 f0109ae1
	cmp      r1, r5                   ; 0225C7D8 050051e1
	blt      Sub_0225C7F4             ; 0225C7DC 040000ba
	and      r0, sb, #0xff            ; 0225C7E0 ff0009e2
	mov      r2, r6                   ; 0225C7E4 0620a0e1
	mov      r3, r6                   ; 0225C7E8 0630a0e1
	bl       Sub_02243F54             ; 0225C7EC d89dffeb
	b        Sub_0225C908             ; 0225C7F0 440000ea


Sub_0225C7F4::
; Uses multiply instructions
; arm at 0x0225C7F4, 0x110 bytes
; calls: Sub_02247250, BattleFindUnitIndex, Sub_0225C908, Sub_02250EEC, Sub_02243F54, Sub_0225C904
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 0225C7F4 000051e3
	beq      Sub_0225C908             ; 0225C7F8 4200000a
	and      r0, sb, #0xff            ; 0225C7FC ff0009e2
	mov      r2, r6                   ; 0225C800 0620a0e1
	bl       Sub_02247250             ; 0225C804 91aaffeb
	and      r0, sb, #0xff            ; 0225C808 ff0009e2
	mov      r1, #1                   ; 0225C80C 0110a0e3
	bl       BattleFindUnitIndex      ; 0225C810 91cfffeb
	cmp      r0, #0                   ; 0225C814 000050e3
	blt      Sub_0225C908             ; 0225C818 3a0000ba
	ldr      r1, [pc, #0x148]         ; 0225C81C 48119fe5
	mov      r2, #0x114               ; 0225C820 452fa0e3
	smlabb   r8, r0, r2, r1           ; 0225C824 801208e1
	lsl      r1, sb, #1               ; 0225C828 8910a0e1
	ldrsh    r1, [sl, r1]             ; 0225C82C f1109ae1
	ldr      r2, [r8, #0x34]          ; 0225C830 342098e5
	sub      r1, r2, r1               ; 0225C834 011042e0
	str      r1, [r8, #0x34]          ; 0225C838 341088e5
	bl       Sub_02250EEC             ; 0225C83C aad1ffeb
	lsl      r0, sb, #1               ; 0225C840 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225C844 f0009ae1
	cmp      r0, #0                   ; 0225C848 000050e3
	ldrshge  r0, [sl, #0xa]           ; 0225C84C fa00daa1
	cmpge    r0, #0                   ; 0225C850 000050a3
	bne      .loc_0225C8CC            ; 0225C854 1c00001a
	ldr      r0, [pc, #0x110]         ; 0225C858 10019fe5
	ldrsh    r0, [r0, #2]             ; 0225C85C f200d0e1
	bl       Sub_020AC828             ; 0225C860 f03ff9eb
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
	bl       Sub_02243F54             ; 0225C898 ad9dffeb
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
	bl       Sub_02243F54             ; 0225C8C8 a19dffeb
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
	ble      Sub_0225C904             ; 0225C8F0 030000da
	cmp      r0, r4                   ; 0225C8F4 040050e1
	ldrble   r0, [r8, #0x74]          ; 0225C8F8 7400d8d5
	cmple    r0, #5                   ; 0225C8FC 050050d3
	strbeq   r6, [r8, #0x74]          ; 0225C900 7460c805


Sub_0225C904::
; General logic (not yet identified)
; arm at 0x0225C904, 0x4 bytes
; calls: BattleHpMpBarRetarget
; called from 1 known site(s)
	.arm
	bl       BattleHpMpBarRetarget    ; 0225C904 4a97ffeb


Sub_0225C908::
; General logic (not yet identified)
; arm at 0x0225C908, 0x6C bytes
; calls: Sub_0225C7D0, BattleHpMpBarRetargetB, BattleDrawHpTextA, Thunk_0224728C, Sub_02244198
; called from 1 known site(s)
	.arm
	add      r0, sb, #1               ; 0225C908 010089e2
	lsl      r0, r0, #0x10            ; 0225C90C 0008a0e1
	asr      sb, r0, #0x10            ; 0225C910 4098a0e1
	cmp      sb, #5                   ; 0225C914 050059e3
	blt      Sub_0225C7D0             ; 0225C918 acffffba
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
	bl       Thunk_0224728C           ; 0225C940 51aaffeb
	cmp      r0, #0                   ; 0225C944 000050e3
	bne      .loc_0225C95C            ; 0225C948 0300001a
	bl       Sub_02244198             ; 0225C94C 119effeb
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
; Leaf function (calls nothing)
; arm at 0x0225C974, 0x2C bytes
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


Sub_0225C9A0::
; Uses multiply instructions
; arm at 0x0225C9A0, 0x50 bytes
; calls: Sub_02247250, BattleFindUnitIndex, Sub_0225C9F0, Sub_02250EEC, BattleHpMpBarRetarget
; called from 1 known site(s)
	.arm
	lsl      r0, r7, #1               ; 0225C9A0 8700a0e1
	ldrsh    r1, [r8, r0]             ; 0225C9A4 f01098e1
	cmp      r1, #0                   ; 0225C9A8 000051e3
	beq      Sub_0225C9F0             ; 0225C9AC 0f00000a
	mov      r2, r6                   ; 0225C9B0 0620a0e1
	and      r0, r7, #0xff            ; 0225C9B4 ff0007e2
	bl       Sub_02247250             ; 0225C9B8 24aaffeb
	mov      r1, r5                   ; 0225C9BC 0510a0e1
	and      r0, r7, #0xff            ; 0225C9C0 ff0007e2
	bl       BattleFindUnitIndex      ; 0225C9C4 24cfffeb
	cmp      r0, #0                   ; 0225C9C8 000050e3
	blt      Sub_0225C9F0             ; 0225C9CC 070000ba
	smlabb   r3, r0, sb, r4           ; 0225C9D0 804903e1
	lsl      r1, r7, #1               ; 0225C9D4 8710a0e1
	ldrsh    r2, [r3, #0x3c]          ; 0225C9D8 fc23d3e1
	ldrsh    r1, [r8, r1]             ; 0225C9DC f11098e1
	sub      r1, r2, r1               ; 0225C9E0 011042e0
	strh     r1, [r3, #0x3c]          ; 0225C9E4 bc13c3e1
	bl       Sub_02250EEC             ; 0225C9E8 3fd1ffeb
	bl       BattleHpMpBarRetarget    ; 0225C9EC 1097ffeb


Sub_0225C9F0::
; General logic (not yet identified)
; arm at 0x0225C9F0, 0x58 bytes
; calls: Sub_0225C9A0, BattleHpMpBarRetargetB, BattleDrawHpTextA, Thunk_0224728C
; called from 1 known site(s)
	.arm
	add      r0, r7, #1               ; 0225C9F0 010087e2
	lsl      r0, r0, #0x10            ; 0225C9F4 0008a0e1
	asr      r7, r0, #0x10            ; 0225C9F8 4078a0e1
	cmp      r7, #5                   ; 0225C9FC 050057e3
	blt      Sub_0225C9A0             ; 0225CA00 e6ffffba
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
	bl       Thunk_0224728C           ; 0225CA28 17aaffeb
	cmp      r0, #0                   ; 0225CA2C 000050e3
	moveq    r0, #1                   ; 0225CA30 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225CA34 f883bd08
.loc_0225CA38:
	mov      r0, #0                   ; 0225CA38 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225CA3C f883bde8
	.word    0x0226086C          ; 0225CA40
	.word    0x0225FB7C          ; 0225CA44


Sub_0225CA48::
; Leaf function (calls nothing)
; arm at 0x0225CA48, 0x84 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225CA48 f84f2de9
	sub      sp, sp, #0x18            ; 0225CA4C 18d04de2
	ldr      r1, [pc, #0x30c]         ; 0225CA50 0c139fe5
	mov      sl, r0                   ; 0225CA54 00a0a0e1
	ldrsh    r0, [r1, #2]             ; 0225CA58 f200d1e1
	mov      r4, #1                   ; 0225CA5C 0140a0e3
	mov      r5, #0                   ; 0225CA60 0050a0e3
	bl       Sub_020AC828             ; 0225CA64 6f3ff9eb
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


Sub_0225CACC::
; General logic (not yet identified)
; arm at 0x0225CACC, 0x28 bytes
; calls: Sub_0225CAF4, Sub_02243F54
; called from 1 known site(s)
	.arm
	lsl      r0, r8, #1               ; 0225CACC 8800a0e1
	ldrsh    r1, [sl, r0]             ; 0225CAD0 f0109ae1
	ldr      r0, [sp, #0x14]          ; 0225CAD4 14009de5
	cmp      r1, r0                   ; 0225CAD8 000051e1
	blt      Sub_0225CAF4             ; 0225CADC 040000ba
	and      r0, r8, #0xff            ; 0225CAE0 ff0008e2
	mov      r2, r5                   ; 0225CAE4 0520a0e1
	mov      r3, r5                   ; 0225CAE8 0530a0e1
	bl       Sub_02243F54             ; 0225CAEC 189dffeb
	b        .loc_0225CD14            ; 0225CAF0 870000ea


Sub_0225CAF4::
; Uses multiply instructions
; arm at 0x0225CAF4, 0xCC bytes
; calls: BattleFindUnitIndex, Sub_0225CBC0
; called from 1 known site(s)
	.arm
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
	bl       Sub_02023CB0             ; 0225CB54 551cf7eb
	mov      r1, fp                   ; 0225CB58 0b10a0e1
	bl       Sub_02024D6C             ; 0225CB5C 8220f7eb
	mov      r1, r0                   ; 0225CB60 0010a0e1
	ldr      r0, [sb, #0x84]          ; 0225CB64 840099e5
	bl       Sub_020246D8             ; 0225CB68 da1ef7eb
	mov      r1, r0                   ; 0225CB6C 0010a0e1
	ldr      r0, [sb, #0x84]          ; 0225CB70 840099e5
	bl       Sub_020248B8             ; 0225CB74 4f1ff7eb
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
	ble      Sub_0225CBC0             ; 0225CBA8 040000da
	mov      r0, #0x11                ; 0225CBAC 1100a0e3
	bl       Sub_0208C1D4             ; 0225CBB0 87bdf8eb
	and      r0, r8, #0xff            ; 0225CBB4 ff0008e2
	ldr      r1, [sp]                 ; 0225CBB8 00109de5
	b        .loc_0225CD00            ; 0225CBBC 4f0000ea


Sub_0225CBC0::
; General logic (not yet identified)
; arm at 0x0225CBC0, 0x8C bytes
; calls: Sub_0225CC4C
; called from 1 known site(s)
	.arm
	bge      .loc_0225CD0C            ; 0225CBC0 510000aa
	mov      r0, #0x12                ; 0225CBC4 1200a0e3
	bl       Sub_0208C1D4             ; 0225CBC8 81bdf8eb
	and      r0, r8, #0xff            ; 0225CBCC ff0008e2
	ldr      r1, [sp, #4]             ; 0225CBD0 04109de5
	b        .loc_0225CD00            ; 0225CBD4 490000ea
.loc_0225CBD8:
	lsl      r0, r8, #1               ; 0225CBD8 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225CBDC f0009ae1
	bl       Sub_02023CB0             ; 0225CBE0 321cf7eb
	mov      r1, fp                   ; 0225CBE4 0b10a0e1
	bl       Sub_02024D6C             ; 0225CBE8 5f20f7eb
	mov      r1, r0                   ; 0225CBEC 0010a0e1
	ldr      r0, [sb, #0x88]          ; 0225CBF0 880099e5
	bl       Sub_020246D8             ; 0225CBF4 b71ef7eb
	mov      r1, r0                   ; 0225CBF8 0010a0e1
	ldr      r0, [sb, #0x88]          ; 0225CBFC 880099e5
	bl       Sub_020248B8             ; 0225CC00 2c1ff7eb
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
	ble      Sub_0225CC4C             ; 0225CC34 040000da
	mov      r0, #0x11                ; 0225CC38 1100a0e3
	bl       Sub_0208C1D4             ; 0225CC3C 64bdf8eb
	and      r0, r8, #0xff            ; 0225CC40 ff0008e2
	ldr      r1, [sp, #8]             ; 0225CC44 08109de5
	b        .loc_0225CD00            ; 0225CC48 2c0000ea


Sub_0225CC4C::
; General logic (not yet identified)
; arm at 0x0225CC4C, 0xA0 bytes
; calls: Sub_0225CCEC
; called from 1 known site(s)
	.arm
	bge      .loc_0225CD0C            ; 0225CC4C 2e0000aa
	mov      r0, #0x12                ; 0225CC50 1200a0e3
	bl       Sub_0208C1D4             ; 0225CC54 5ebdf8eb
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
	bl       Sub_02023CB0             ; 0225CC80 0a1cf7eb
	mov      r1, fp                   ; 0225CC84 0b10a0e1
	bl       Sub_02024D6C             ; 0225CC88 3720f7eb
	mov      r1, r0                   ; 0225CC8C 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 0225CC90 8c0099e5
	bl       Sub_020246D8             ; 0225CC94 8f1ef7eb
	mov      r1, r0                   ; 0225CC98 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 0225CC9C 8c0099e5
	bl       Sub_020248B8             ; 0225CCA0 041ff7eb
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
	ble      Sub_0225CCEC             ; 0225CCD4 040000da
	mov      r0, #0x11                ; 0225CCD8 1100a0e3
	bl       Sub_0208C1D4             ; 0225CCDC 3cbdf8eb
	and      r0, r8, #0xff            ; 0225CCE0 ff0008e2
	ldr      r1, [sp, #0x10]          ; 0225CCE4 10109de5
	b        .loc_0225CD00            ; 0225CCE8 040000ea


Sub_0225CCEC::
; General logic (not yet identified)
; arm at 0x0225CCEC, 0x90 bytes
; calls: Sub_02243F54, Sub_02250EEC, Sub_0225CACC, Sub_02244198
; called from 1 known site(s)
	.arm
	bge      .loc_0225CD0C            ; 0225CCEC 060000aa
	mov      r0, #0x12                ; 0225CCF0 1200a0e3
	bl       Sub_0208C1D4             ; 0225CCF4 36bdf8eb
	ldr      r1, [pc, #0x6c]          ; 0225CCF8 6c109fe5
	and      r0, r8, #0xff            ; 0225CCFC ff0008e2
.loc_0225CD00:
	mov      r2, r5                   ; 0225CD00 0520a0e1
	mov      r3, r4                   ; 0225CD04 0430a0e1
	bl       Sub_02243F54             ; 0225CD08 919cffeb
.loc_0225CD0C:
	mov      r0, r6                   ; 0225CD0C 0600a0e1
	bl       Sub_02250EEC             ; 0225CD10 75d0ffeb
.loc_0225CD14:
	add      r0, r8, #1               ; 0225CD14 010088e2
	lsl      r0, r0, #0x10            ; 0225CD18 0008a0e1
	asr      r8, r0, #0x10            ; 0225CD1C 4088a0e1
	cmp      r8, #5                   ; 0225CD20 050058e3
	blt      Sub_0225CACC             ; 0225CD24 68ffffba
	ldr      r0, [pc, #0x38]          ; 0225CD28 38009fe5
	ldrb     r1, [r0]                 ; 0225CD2C 0010d0e5
	add      r1, r1, #1               ; 0225CD30 011081e2
	strb     r1, [r0]                 ; 0225CD34 0010c0e5
	b        .loc_0225CD58            ; 0225CD38 060000ea
.loc_0225CD3C:
	cmp      r0, #1                   ; 0225CD3C 010050e3
	bne      .loc_0225CD58            ; 0225CD40 0400001a
	bl       Sub_02244198             ; 0225CD44 139dffeb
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


Sub_0225CD7C::
; Leaf function (calls nothing)
; arm at 0x0225CD7C, 0x30 bytes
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


Sub_0225CDAC::
; Uses multiply instructions
; arm at 0x0225CDAC, 0x8C bytes
; calls: BattleFindUnitIndex, Sub_0225CE38, Sub_02243F54, Sub_02250EEC
; called from 1 known site(s)
	.arm
	lsl      r0, sb, #1               ; 0225CDAC 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225CDB0 f0009ae1
	cmp      r0, #0                   ; 0225CDB4 000050e3
	beq      Sub_0225CE38             ; 0225CDB8 1e00000a
	mov      r1, #1                   ; 0225CDBC 0110a0e3
	and      r0, sb, #0xff            ; 0225CDC0 ff0009e2
	bl       BattleFindUnitIndex      ; 0225CDC4 24ceffeb
	movs     r8, r0                   ; 0225CDC8 0080b0e1
	bmi      Sub_0225CE38             ; 0225CDCC 1900004a
	lsl      r0, sb, #1               ; 0225CDD0 8900a0e1
	ldrsh    r1, [sl, r0]             ; 0225CDD4 f0109ae1
	cmp      r1, r5                   ; 0225CDD8 050051e1
	bne      .loc_0225CDF0            ; 0225CDDC 0300001a
	smlabb   r0, r8, fp, r7           ; 0225CDE0 887b00e1
	ldr      r0, [r0, #0x34]          ; 0225CDE4 340090e5
	cmp      r0, #0                   ; 0225CDE8 000050e3
	ble      Sub_0225CE38             ; 0225CDEC 110000da
.loc_0225CDF0:
	mov      r2, #0                   ; 0225CDF0 0020a0e3
	mov      r3, r2                   ; 0225CDF4 0230a0e1
	and      r0, sb, #0xff            ; 0225CDF8 ff0009e2
	bl       Sub_02243F54             ; 0225CDFC 549cffeb
	mov      r0, r8                   ; 0225CE00 0800a0e1
	bl       Sub_02250EEC             ; 0225CE04 38d0ffeb
	lsl      r0, sb, #1               ; 0225CE08 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225CE0C f0009ae1
	cmp      r0, r4                   ; 0225CE10 040050e1
	bne      Sub_0225CE38             ; 0225CE14 0700001a
	ldrsh    r0, [r6, #2]             ; 0225CE18 f200d6e1
	bl       Sub_020AC828             ; 0225CE1C 813ef9eb
	ldr      r1, [r0]                 ; 0225CE20 001090e5
	mov      r0, #0x114               ; 0225CE24 450fa0e3
	ldrb     r1, [r1, #0x10]          ; 0225CE28 1010d1e5
	smlabb   r0, r8, r0, r7           ; 0225CE2C 887000e1
	add      r1, r1, #1               ; 0225CE30 011081e2
	strb     r1, [r0, #0x79]          ; 0225CE34 7910c0e5


Sub_0225CE38::
; General logic (not yet identified)
; arm at 0x0225CE38, 0x58 bytes
; calls: Sub_0225CDAC, Sub_02244198
; called from 1 known site(s)
	.arm
	add      r0, sb, #1               ; 0225CE38 010089e2
	lsl      r0, r0, #0x10            ; 0225CE3C 0008a0e1
	asr      sb, r0, #0x10            ; 0225CE40 4098a0e1
	cmp      sb, #5                   ; 0225CE44 050059e3
	blt      Sub_0225CDAC             ; 0225CE48 d7ffffba
	ldr      r0, [pc, #0x2c]          ; 0225CE4C 2c009fe5
	ldrb     r1, [r0]                 ; 0225CE50 0010d0e5
	add      r1, r1, #1               ; 0225CE54 011081e2
	strb     r1, [r0]                 ; 0225CE58 0010c0e5
	b        .loc_0225CE78            ; 0225CE5C 050000ea
.loc_0225CE60:
	cmp      r0, #1                   ; 0225CE60 010050e3
	bne      .loc_0225CE78            ; 0225CE64 0300001a
	bl       Sub_02244198             ; 0225CE68 ca9cffeb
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


Sub_0225CE90::
; Leaf function (calls nothing)
; arm at 0x0225CE90, 0x68 bytes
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


Sub_0225CEF8::
; Uses multiply instructions
; arm at 0x0225CEF8, 0x150 bytes
; calls: BattleFindUnitIndex, Sub_0225D074, Sub_02250394, Sub_02243F54, Sub_0225D048, Sub_02250E94
; called from 1 known site(s)
	.arm
	lsl      r0, r7, #1               ; 0225CEF8 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225CEFC f00099e1
	cmp      r0, #0                   ; 0225CF00 000050e3
	beq      Sub_0225D074             ; 0225CF04 5a00000a
	and      r0, r7, #0xff            ; 0225CF08 ff0007e2
	mov      r1, r5                   ; 0225CF0C 0510a0e1
	bl       BattleFindUnitIndex      ; 0225CF10 d1cdffeb
	cmp      r0, #0                   ; 0225CF14 000050e3
	blt      Sub_0225D074             ; 0225CF18 550000ba
	ldr      r1, [pc, #0x248]         ; 0225CF1C 48129fe5
	mov      r2, #0x114               ; 0225CF20 452fa0e3
	mla      r8, r0, r2, r1           ; 0225CF24 901228e0
	ldr      r0, [r8, #0x34]          ; 0225CF28 340098e5
	cmp      r0, #0                   ; 0225CF2C 000050e3
	beq      Sub_0225D074             ; 0225CF30 4f00000a
	lsl      r0, r7, #1               ; 0225CF34 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225CF38 f00099e1
	cmp      r0, sl                   ; 0225CF3C 0a0050e1
	bne      .loc_0225CF58            ; 0225CF40 0400001a
	bl       Sub_02250394             ; 0225CF44 12cdffeb
	cmp      r0, #1                   ; 0225CF48 010050e3
	lsleq    r0, r7, #1               ; 0225CF4C 8700a001
	strheq   r4, [sb, r0]             ; 0225CF50 b0408901
	beq      Sub_0225D074             ; 0225CF54 4600000a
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
	bl       Sub_02243F54             ; 0225CF9C ec9bffeb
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
	bl       Sub_02243F54             ; 0225CFD0 df9bffeb
.loc_0225CFD4:
	ldrsh    r0, [sb, #0xa]           ; 0225CFD4 fa00d9e1
	cmp      r0, #0                   ; 0225CFD8 000050e3
	blt      Sub_0225D048             ; 0225CFDC 190000ba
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
	bl       Sub_02250E94             ; 0225D01C 9ccfffeb
	ldrb     r1, [r8, #0x74]          ; 0225D020 7410d8e5
	cmp      r1, r0                   ; 0225D024 000051e1
	beq      .loc_0225D054            ; 0225D028 0900000a
	lsl      r0, r7, #1               ; 0225D02C 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225D030 f00099e1
	bl       Sub_02250E94             ; 0225D034 96cfffeb
	strb     r0, [r8, #0x74]          ; 0225D038 7400c8e5
	ldrsh    r0, [sb, #0xa]           ; 0225D03C fa00d9e1
	strb     r0, [r8, #0x75]          ; 0225D040 7500c8e5
	b        .loc_0225D054            ; 0225D044 020000ea


Sub_0225D048::
; Leaf function (calls nothing)
; arm at 0x0225D048, 0x2C bytes
; called from 1 known site(s)
	.arm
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


Sub_0225D074::
; Contains a loop
; arm at 0x0225D074, 0x100 bytes
; calls: Sub_0225CEF8, BattleHpMpBarRetarget, BattleHpMpBarRetargetB, Sub_02244198, Sub_022420F8, Sub_02242158, Sub_022501B0
; called from 1 known site(s)
	.arm
	add      r7, r7, #1               ; 0225D074 017087e2
	cmp      r7, #5                   ; 0225D078 050057e3
	blt      Sub_0225CEF8             ; 0225D07C 9dffffba
	cmp      r6, #0                   ; 0225D080 000056e3
	beq      .loc_0225D0BC            ; 0225D084 0c00000a
	ldr      r0, [sp]                 ; 0225D088 00009de5
	sub      r0, r0, #0x32c           ; 0225D08C cb0f40e2
	sub      r0, r0, #0x2400          ; 0225D090 090b40e2
	cmp      r0, #4                   ; 0225D094 040050e3
	addls    pc, pc, r0, lsl #2       ; 0225D098 00f18f90
	b        .loc_0225D0BC            ; 0225D09C 060000ea
	.word    0xEA000003          ; 0225D0A0
	.word    0xEA000002          ; 0225D0A4
	.word    0xEA000001          ; 0225D0A8
	.word    0xEA000000          ; 0225D0AC
	.word    0xEAFFFFFF          ; 0225D0B0
	.word    0xE3A00012          ; 0225D0B4
	.word    0xEBF8BC45          ; 0225D0B8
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
	bl       Sub_02244198             ; 0225D0E0 2c9cffeb
	cmp      r0, #0                   ; 0225D0E4 000050e3
	bne      .loc_0225D158            ; 0225D0E8 1a00001a
	add      sp, sp, #0x14            ; 0225D0EC 14d08de2
	mov      r0, r5                   ; 0225D0F0 0500a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225D0F4 f08fbde8
.loc_0225D0F8:
	cmp      r0, #2                   ; 0225D0F8 020050e3
	bne      .loc_0225D120            ; 0225D0FC 0700001a
	bl       Sub_02244198             ; 0225D100 249cffeb
	cmp      r0, #0                   ; 0225D104 000050e3
	bne      .loc_0225D158            ; 0225D108 1200001a
	bl       Sub_022420F8             ; 0225D10C f993ffeb
.loc_0225D110:
	ldrb     r0, [r6]                 ; 0225D110 0000d6e5
	add      r0, r0, #1               ; 0225D114 010080e2
	strb     r0, [r6]                 ; 0225D118 0000c6e5
	b        .loc_0225D158            ; 0225D11C 0d0000ea
.loc_0225D120:
	cmp      r0, #3                   ; 0225D120 030050e3
	bne      .loc_0225D13C            ; 0225D124 0400001a
	bl       Sub_02242158             ; 0225D128 0a94ffeb
	cmp      r0, #0                   ; 0225D12C 000050e3
	bne      .loc_0225D158            ; 0225D130 0800001a
	bl       Sub_022501B0             ; 0225D134 1dccffeb
	b        .loc_0225D110            ; 0225D138 f4ffffea
.loc_0225D13C:
	cmp      r0, #4                   ; 0225D13C 040050e3
	bne      .loc_0225D158            ; 0225D140 0400001a
	bl       Sub_02242158             ; 0225D144 0394ffeb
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


Sub_0225D174::
; Leaf function (calls nothing)
; arm at 0x0225D174, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225D174 f8432de9
	mov      r7, #0                   ; 0225D178 0070a0e3
	ldr      r4, [pc, #0x60]          ; 0225D17C 60409fe5
	mov      r8, r0                   ; 0225D180 0080a0e1
	mov      r5, r7                   ; 0225D184 0750a0e1
	mov      r6, #1                   ; 0225D188 0160a0e3
	mov      sb, #0x114               ; 0225D18C 459fa0e3


Sub_0225D190::
; Uses multiply instructions
; arm at 0x0225D190, 0x2C bytes
; calls: BattleFindUnitIndex, Sub_0225D1BC
; called from 1 known site(s)
	.arm
	mov      r1, r6                   ; 0225D190 0610a0e1
	and      r0, r7, #0xff            ; 0225D194 ff0007e2
	bl       BattleFindUnitIndex      ; 0225D198 2fcdffeb
	cmp      r0, #0                   ; 0225D19C 000050e3
	blt      Sub_0225D1BC             ; 0225D1A0 050000ba
	lsl      r1, r7, #1               ; 0225D1A4 8710a0e1
	ldrsh    r1, [r8, r1]             ; 0225D1A8 f11098e1
	cmp      r1, #0                   ; 0225D1AC 000051e3
	beq      Sub_0225D1BC             ; 0225D1B0 0100000a
	smlabb   r0, r0, sb, r4           ; 0225D1B4 804900e1
	strb     r5, [r0, #0x74]          ; 0225D1B8 7450c0e5


Sub_0225D1BC::
; General logic (not yet identified)
; arm at 0x0225D1BC, 0x2C bytes
; calls: Sub_0225D190, BattleHpMpBarRetarget, BattleDrawHpTextA, BattleHpMpBarRetargetB
; called from 1 known site(s)
	.arm
	add      r0, r7, #1               ; 0225D1BC 010087e2
	lsl      r0, r0, #0x10            ; 0225D1C0 0008a0e1
	asr      r7, r0, #0x10            ; 0225D1C4 4078a0e1
	cmp      r7, #5                   ; 0225D1C8 050057e3
	blt      Sub_0225D190             ; 0225D1CC efffffba
	bl       BattleHpMpBarRetarget    ; 0225D1D0 1795ffeb
	bl       BattleDrawHpTextA        ; 0225D1D4 9c7affeb
	bl       BattleHpMpBarRetargetB   ; 0225D1D8 6faaffeb
	mov      r0, #1                   ; 0225D1DC 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D1E0 f883bde8
	.word    0x0225FB7C          ; 0225D1E4


Sub_0225D1E8::
; Leaf function (calls nothing)
; arm at 0x0225D1E8, 0x34 bytes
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


Sub_0225D21C::
; Uses multiply instructions
; arm at 0x0225D21C, 0x48 bytes
; calls: BattleFindUnitIndex, Sub_0225D264, Sub_022451FC
; called from 1 known site(s)
	.arm
	mov      r1, sb                   ; 0225D21C 0910a0e1
	and      r0, sl, #0xff            ; 0225D220 ff000ae2
	bl       BattleFindUnitIndex      ; 0225D224 0ccdffeb
	cmp      r0, #0                   ; 0225D228 000050e3
	blt      Sub_0225D264             ; 0225D22C 0c0000ba
	smlabb   r1, r0, r4, r8           ; 0225D230 808401e1
	ldr      r0, [r1, #0x34]          ; 0225D234 340091e5
	cmp      r0, #0                   ; 0225D238 000050e3
	bne      Sub_0225D264             ; 0225D23C 0800001a
	ldrb     r0, [r1, #0x74]          ; 0225D240 7400d1e5
	cmp      r0, #3                   ; 0225D244 030050e3
	beq      Sub_0225D264             ; 0225D248 0500000a
	lsl      r0, sb, sl               ; 0225D24C 190aa0e1
	and      r0, r0, #0xff            ; 0225D250 ff0000e2
	bl       Sub_022451FC             ; 0225D254 e89fffeb
	mov      r0, r6                   ; 0225D258 0600a0e1
	strh     r7, [r5]                 ; 0225D25C b070c5e1
	bl       Sub_0208C1D4             ; 0225D260 dbbbf8eb


Sub_0225D264::
; General logic (not yet identified)
; arm at 0x0225D264, 0x74 bytes
; calls: Sub_0225D21C
; called from 1 known site(s)
	.arm
	add      r0, sl, #1               ; 0225D264 01008ae2
	lsl      r0, r0, #0x10            ; 0225D268 0008a0e1
	asr      sl, r0, #0x10            ; 0225D26C 40a8a0e1
	cmp      sl, #5                   ; 0225D270 05005ae3
	blt      Sub_0225D21C             ; 0225D274 e8ffffba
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


Sub_0225D2D8::
; Uses multiply instructions
; arm at 0x0225D2D8, 0xBC bytes
; calls: BattleFindUnitIndex, Sub_02242084, Sub_0225D2D8, Sub_02242158, Sub_02250280
; called from 1 known site(s)
	.arm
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
	bl       Sub_02242084             ; 0225D308 5d93ffeb
	strb     r4, [r7, #0x74]          ; 0225D30C 7440c7e5
.loc_0225D310:
	add      r0, r8, #1               ; 0225D310 010088e2
	lsl      r0, r0, #0x10            ; 0225D314 0008a0e1
	asr      r8, r0, #0x10            ; 0225D318 4088a0e1
	cmp      r8, #5                   ; 0225D31C 050058e3
	blt      Sub_0225D2D8             ; 0225D320 ecffffba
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
	bl       Sub_02242158             ; 0225D348 8293ffeb
	cmp      r0, #0                   ; 0225D34C 000050e3
	bne      .loc_0225D380            ; 0225D350 0a00001a
	bl       Sub_02250280             ; 0225D354 c9cbffeb
	ldrb     r0, [r4]                 ; 0225D358 0000d4e5
	add      r0, r0, #1               ; 0225D35C 010080e2
	strb     r0, [r4]                 ; 0225D360 0000c4e5
	b        .loc_0225D380            ; 0225D364 050000ea
.loc_0225D368:
	cmp      r0, #3                   ; 0225D368 030050e3
	bne      .loc_0225D380            ; 0225D36C 0300001a
	bl       Sub_02242158             ; 0225D370 7893ffeb
	cmp      r0, #0                   ; 0225D374 000050e3
	moveq    r0, #1                   ; 0225D378 0100a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225D37C f087bd08
.loc_0225D380:
	mov      r0, #0                   ; 0225D380 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225D384 f087bde8
	.word    0x0226086C          ; 0225D388
	.word    0x02260872          ; 0225D38C
	.word    0x0225FB7C          ; 0225D390


Sub_0225D394::
; Leaf function (calls nothing)
; arm at 0x0225D394, 0x30 bytes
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


Sub_0225D3C4::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225D3C4, 0x148 bytes
; calls: BattleFindUnitIndex, Sub_022451FC, Sub_0225D3C4, Sub_02242084, Sub_02242158, Sub_02250280
; called from 1 known site(s)
	.arm
	mov      r1, r6                   ; 0225D3C4 0610a0e1
	and      r0, r7, #0xff            ; 0225D3C8 ff0007e2
	bl       BattleFindUnitIndex      ; 0225D3CC a2ccffeb
	cmp      r0, #0                   ; 0225D3D0 000050e3
	ldrshge  r1, [r8]                 ; 0225D3D4 f010d8a1
	cmpge    r0, r1                   ; 0225D3D8 010050a1
	bne      .loc_0225D3F8            ; 0225D3DC 0500001a
	lsl      r0, r6, r7               ; 0225D3E0 1607a0e1
	and      r0, r0, #0xff            ; 0225D3E4 ff0000e2
	bl       Sub_022451FC             ; 0225D3E8 839fffeb
	mov      r0, r4                   ; 0225D3EC 0400a0e1
	strh     r5, [sb]                 ; 0225D3F0 b050c9e1
	bl       Sub_0208C1D4             ; 0225D3F4 76bbf8eb
.loc_0225D3F8:
	add      r0, r7, #1               ; 0225D3F8 010087e2
	lsl      r0, r0, #0x10            ; 0225D3FC 0008a0e1
	asr      r7, r0, #0x10            ; 0225D400 4078a0e1
	cmp      r7, #5                   ; 0225D404 050057e3
	blt      Sub_0225D3C4             ; 0225D408 edffffba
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
	bl       Sub_02242084             ; 0225D468 0593ffeb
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
	bl       Sub_02242158             ; 0225D4B8 2693ffeb
	cmp      r0, #0                   ; 0225D4BC 000050e3
	bne      .loc_0225D4EC            ; 0225D4C0 0900001a
	bl       Sub_02250280             ; 0225D4C4 6dcbffeb
	ldrb     r0, [r6]                 ; 0225D4C8 0000d6e5
	add      r0, r0, #1               ; 0225D4CC 010080e2
	b        .loc_0225D4A8            ; 0225D4D0 f4ffffea
.loc_0225D4D4:
	cmp      r0, #3                   ; 0225D4D4 030050e3
	bne      .loc_0225D4EC            ; 0225D4D8 0300001a
	bl       Sub_02242158             ; 0225D4DC 1d93ffeb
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


Sub_0225D50C::
; Leaf function (calls nothing)
; arm at 0x0225D50C, 0x30 bytes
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


Sub_0225D53C::
; General logic (not yet identified)
; arm at 0x0225D53C, 0xB4 bytes
; calls: Sub_02245230, Sub_0225D53C, Sub_02242158, Sub_02250280
; called from 1 known site(s)
	.arm
	lsl      r0, r7, #1               ; 0225D53C 8700a0e1
	ldrsh    r0, [r8, r0]             ; 0225D540 f00098e1
	cmp      r0, #0                   ; 0225D544 000050e3
	beq      .loc_0225D564            ; 0225D548 0500000a
	lsl      r0, r6, r7               ; 0225D54C 1607a0e1
	and      r0, r0, #0xff            ; 0225D550 ff0000e2
	bl       Sub_02245230             ; 0225D554 359fffeb
	mov      r0, r4                   ; 0225D558 0400a0e1
	strh     r5, [sb]                 ; 0225D55C b050c9e1
	bl       Sub_0208C1D4             ; 0225D560 1bbbf8eb
.loc_0225D564:
	add      r0, r7, #1               ; 0225D564 010087e2
	lsl      r0, r0, #0x10            ; 0225D568 0008a0e1
	asr      r7, r0, #0x10            ; 0225D56C 4078a0e1
	cmp      r7, #5                   ; 0225D570 050057e3
	blt      Sub_0225D53C             ; 0225D574 f0ffffba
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
	bl       Sub_02242158             ; 0225D5A8 ea92ffeb
	cmp      r0, #0                   ; 0225D5AC 000050e3
	bne      .loc_0225D5E0            ; 0225D5B0 0a00001a
	bl       Sub_02250280             ; 0225D5B4 31cbffeb
	ldrb     r0, [r4]                 ; 0225D5B8 0000d4e5
	add      r0, r0, #1               ; 0225D5BC 010080e2
	strb     r0, [r4]                 ; 0225D5C0 0000c4e5
	b        .loc_0225D5E0            ; 0225D5C4 050000ea
.loc_0225D5C8:
	cmp      r0, #2                   ; 0225D5C8 020050e3
	bne      .loc_0225D5E0            ; 0225D5CC 0300001a
	bl       Sub_02242158             ; 0225D5D0 e092ffeb
	cmp      r0, #0                   ; 0225D5D4 000050e3
	moveq    r0, #1                   ; 0225D5D8 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D5DC f883bd08
.loc_0225D5E0:
	mov      r0, #0                   ; 0225D5E0 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D5E4 f883bde8
	.word    0x0226086C          ; 0225D5E8
	.word    0x02260872          ; 0225D5EC


Sub_0225D5F0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225D5F0, 0x1A0 bytes
; calls: Sub_02244638, Sub_0224476C, Sub_022451FC, Sub_02245264, Sub_02245480, Sub_02245280, Sub_02245230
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
	bl       Sub_022451FC             ; 0225D674 e09effeb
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
	bl       Sub_02245264             ; 0225D6D4 e29effeb
	ldrsh    r0, [r7]                 ; 0225D6D8 f000d7e1
	ldrsh    r1, [r7, #2]             ; 0225D6DC f210d7e1
	smulbb   r0, r0, r8               ; 0225D6E0 800860e1
	strb     r1, [r5, r0]             ; 0225D6E4 0010c5e7
	bl       Sub_02245480             ; 0225D6E8 649fffeb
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
	bl       Sub_02245280             ; 0225D734 d19effeb
	ldrsh    r0, [r7]                 ; 0225D738 f000d7e1
	smulbb   r0, r0, r8               ; 0225D73C 800860e1
	ldrsb    r0, [r5, r0]             ; 0225D740 d00095e1
	lsl      r0, r6, r0               ; 0225D744 1600a0e1
	and      r0, r0, #0xff            ; 0225D748 ff0000e2
	bl       Sub_02245230             ; 0225D74C b79effeb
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
; calls: Sub_022472C8, Sub_02247B2C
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
	bl       Sub_02247B2C             ; 0225D7D0 d5a8ffeb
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
	bl       Sub_02247B2C             ; 0225D804 c8a8ffeb
	cmp      r0, #0                   ; 0225D808 000050e3
	moveq    r0, #1                   ; 0225D80C 0100a003
	popeq    {r4, pc}                 ; 0225D810 1080bd08
.loc_0225D814:
	mov      r0, #0                   ; 0225D814 0000a0e3
	pop      {r4, pc}                 ; 0225D818 1080bde8
	.word    0x0226086C          ; 0225D81C


Sub_0225D820::
; Leaf function (calls nothing)
; arm at 0x0225D820, 0x34 bytes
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


Sub_0225D854::
; Uses multiply instructions
; arm at 0x0225D854, 0x8C bytes
; calls: BattleFindUnitIndex, Sub_02250394, Sub_0225D8E0, Sub_02247A28, Sub_022427E8
; called from 1 known site(s)
	.arm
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
	bl       Sub_02250394             ; 0225D890 bfcaffeb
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
	ble      Sub_0225D8E0             ; 0225D8BC 070000da
	mov      r1, r6                   ; 0225D8C0 0610a0e1
	and      r0, sb, #0xff            ; 0225D8C4 ff0009e2
	bl       Sub_02247A28             ; 0225D8C8 56a8ffeb
	mov      r0, r8                   ; 0225D8CC 0800a0e1
	bl       Sub_022427E8             ; 0225D8D0 c493ffeb
	add      r0, r7, #1               ; 0225D8D4 010087e2
	lsl      r0, r0, #0x10            ; 0225D8D8 0008a0e1
	lsr      r7, r0, #0x10            ; 0225D8DC 2078a0e1


Sub_0225D8E0::
; General logic (not yet identified)
; arm at 0x0225D8E0, 0x64 bytes
; calls: Sub_0225D854, Sub_02247AEC
; called from 1 known site(s)
	.arm
	add      r0, sb, #1               ; 0225D8E0 010089e2
	lsl      r0, r0, #0x10            ; 0225D8E4 0008a0e1
	lsr      sb, r0, #0x10            ; 0225D8E8 2098a0e1
	cmp      sb, #5                   ; 0225D8EC 050059e3
	blo      Sub_0225D854             ; 0225D8F0 d7ffff3a
	cmp      r7, #0                   ; 0225D8F4 000057e3
	beq      .loc_0225D904            ; 0225D8F8 0100000a
	mov      r0, #0x19                ; 0225D8FC 1900a0e3
	bl       Sub_0208C1D4             ; 0225D900 33baf8eb
.loc_0225D904:
	ldr      r0, [pc, #0x2c]          ; 0225D904 2c009fe5
	ldrb     r1, [r0]                 ; 0225D908 0010d0e5
	add      r1, r1, #1               ; 0225D90C 011081e2
	strb     r1, [r0]                 ; 0225D910 0010c0e5
	b        .loc_0225D930            ; 0225D914 050000ea
.loc_0225D918:
	cmp      r0, #1                   ; 0225D918 010050e3
	bne      .loc_0225D930            ; 0225D91C 0300001a
	bl       Sub_02247AEC             ; 0225D920 71a8ffeb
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
; Leaf function (calls nothing)
; arm at 0x0225D944, 0x30 bytes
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


Sub_0225D974::
; General logic (not yet identified)
; arm at 0x0225D974, 0x24 bytes
; calls: Sub_0225D998, Sub_02243F54
; called from 1 known site(s)
	.arm
	lsl      r0, sb, #1               ; 0225D974 8900a0e1
	ldrsh    r1, [sl, r0]             ; 0225D978 f0109ae1
	cmp      r1, r4                   ; 0225D97C 040051e1
	blt      Sub_0225D998             ; 0225D980 040000ba
	and      r0, sb, #0xff            ; 0225D984 ff0009e2
	mov      r2, r6                   ; 0225D988 0620a0e1
	mov      r3, r5                   ; 0225D98C 0530a0e1
	bl       Sub_02243F54             ; 0225D990 6f99ffeb
	b        Sub_0225DAB0             ; 0225D994 450000ea


Sub_0225D998::
; Uses multiply instructions
; arm at 0x0225D998, 0x114 bytes
; calls: Sub_02247250, BattleFindUnitIndex, Sub_0225DAB0, Sub_02250EEC, Sub_02243F54, Sub_0225DAAC
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 0225D998 000051e3
	beq      Sub_0225DAB0             ; 0225D99C 4300000a
	and      r0, sb, #0xff            ; 0225D9A0 ff0009e2
	mov      r2, r6                   ; 0225D9A4 0620a0e1
	bl       Sub_02247250             ; 0225D9A8 28a6ffeb
	and      r0, sb, #0xff            ; 0225D9AC ff0009e2
	mov      r1, r5                   ; 0225D9B0 0510a0e1
	bl       BattleFindUnitIndex      ; 0225D9B4 28cbffeb
	cmp      r0, #0                   ; 0225D9B8 000050e3
	blt      Sub_0225DAB0             ; 0225D9BC 3b0000ba
	ldr      r1, [pc, #0x14c]         ; 0225D9C0 4c119fe5
	mov      r2, #0x114               ; 0225D9C4 452fa0e3
	smlabb   r8, r0, r2, r1           ; 0225D9C8 801208e1
	lsl      r1, sb, #1               ; 0225D9CC 8910a0e1
	ldrsh    r1, [sl, r1]             ; 0225D9D0 f1109ae1
	ldr      r2, [r8, #0x34]          ; 0225D9D4 342098e5
	sub      r1, r2, r1               ; 0225D9D8 011042e0
	str      r1, [r8, #0x34]          ; 0225D9DC 341088e5
	bl       Sub_02250EEC             ; 0225D9E0 41cdffeb
	lsl      r0, sb, #1               ; 0225D9E4 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225D9E8 f0009ae1
	cmp      r0, #0                   ; 0225D9EC 000050e3
	ldrshge  r0, [sl, #0xa]           ; 0225D9F0 fa00daa1
	cmpge    r0, #0                   ; 0225D9F4 000050a3
	bne      .loc_0225DA74            ; 0225D9F8 1d00001a
	ldr      r0, [pc, #0x114]         ; 0225D9FC 14019fe5
	ldrsh    r0, [r0, #2]             ; 0225DA00 f200d0e1
	bl       Sub_020AC828             ; 0225DA04 873bf9eb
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
	bl       Sub_02243F54             ; 0225DA3C 4499ffeb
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
	bl       Sub_02243F54             ; 0225DA70 3799ffeb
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
	ble      Sub_0225DAAC             ; 0225DA98 030000da
	cmp      r0, fp                   ; 0225DA9C 0b0050e1
	ldrble   r0, [r8, #0x74]          ; 0225DAA0 7400d8d5
	cmple    r0, #5                   ; 0225DAA4 050050d3
	strbeq   r5, [r8, #0x74]          ; 0225DAA8 7450c805


Sub_0225DAAC::
; General logic (not yet identified)
; arm at 0x0225DAAC, 0x4 bytes
; calls: BattleHpMpBarRetarget
; called from 1 known site(s)
	.arm
	bl       BattleHpMpBarRetarget    ; 0225DAAC e092ffeb


Sub_0225DAB0::
; General logic (not yet identified)
; arm at 0x0225DAB0, 0x6C bytes
; calls: Sub_0225D974, BattleHpMpBarRetargetB, BattleDrawHpTextA, Thunk_0224728C, Sub_02244198
; called from 1 known site(s)
	.arm
	add      r0, sb, #1               ; 0225DAB0 010089e2
	lsl      r0, r0, #0x10            ; 0225DAB4 0008a0e1
	asr      sb, r0, #0x10            ; 0225DAB8 4098a0e1
	cmp      sb, #5                   ; 0225DABC 050059e3
	blt      Sub_0225D974             ; 0225DAC0 abffffba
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
	bl       Thunk_0224728C           ; 0225DAE8 e7a5ffeb
	cmp      r0, #0                   ; 0225DAEC 000050e3
	bne      .loc_0225DB04            ; 0225DAF0 0300001a
	bl       Sub_02244198             ; 0225DAF4 a799ffeb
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
; Leaf function (calls nothing)
; arm at 0x0225DB1C, 0x2C bytes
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


Sub_0225DB48::
; Uses multiply instructions
; arm at 0x0225DB48, 0x50 bytes
; calls: Sub_02247250, BattleFindUnitIndex, Sub_0225DB98, Sub_02250EEC, BattleHpMpBarRetarget
; called from 1 known site(s)
	.arm
	lsl      r0, r7, #1               ; 0225DB48 8700a0e1
	ldrsh    r1, [r8, r0]             ; 0225DB4C f01098e1
	cmp      r1, #0                   ; 0225DB50 000051e3
	beq      Sub_0225DB98             ; 0225DB54 0f00000a
	mov      r2, r6                   ; 0225DB58 0620a0e1
	and      r0, r7, #0xff            ; 0225DB5C ff0007e2
	bl       Sub_02247250             ; 0225DB60 baa5ffeb
	mov      r1, r5                   ; 0225DB64 0510a0e1
	and      r0, r7, #0xff            ; 0225DB68 ff0007e2
	bl       BattleFindUnitIndex      ; 0225DB6C bacaffeb
	cmp      r0, #0                   ; 0225DB70 000050e3
	blt      Sub_0225DB98             ; 0225DB74 070000ba
	smlabb   r3, r0, sb, r4           ; 0225DB78 804903e1
	lsl      r1, r7, #1               ; 0225DB7C 8710a0e1
	ldrsh    r2, [r3, #0x3c]          ; 0225DB80 fc23d3e1
	ldrsh    r1, [r8, r1]             ; 0225DB84 f11098e1
	sub      r1, r2, r1               ; 0225DB88 011042e0
	strh     r1, [r3, #0x3c]          ; 0225DB8C bc13c3e1
	bl       Sub_02250EEC             ; 0225DB90 d5ccffeb
	bl       BattleHpMpBarRetarget    ; 0225DB94 a692ffeb


Sub_0225DB98::
; General logic (not yet identified)
; arm at 0x0225DB98, 0x58 bytes
; calls: Sub_0225DB48, BattleHpMpBarRetargetB, BattleDrawHpTextA, Thunk_0224728C
; called from 1 known site(s)
	.arm
	add      r0, r7, #1               ; 0225DB98 010087e2
	lsl      r0, r0, #0x10            ; 0225DB9C 0008a0e1
	asr      r7, r0, #0x10            ; 0225DBA0 4078a0e1
	cmp      r7, #5                   ; 0225DBA4 050057e3
	blt      Sub_0225DB48             ; 0225DBA8 e6ffffba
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
	bl       Thunk_0224728C           ; 0225DBD0 ada5ffeb
	cmp      r0, #0                   ; 0225DBD4 000050e3
	moveq    r0, #1                   ; 0225DBD8 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225DBDC f883bd08
.loc_0225DBE0:
	mov      r0, #0                   ; 0225DBE0 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225DBE4 f883bde8
	.word    0x0226086C          ; 0225DBE8
	.word    0x0225FB7C          ; 0225DBEC


Sub_0225DBF0::
; Leaf function (calls nothing)
; arm at 0x0225DBF0, 0x7C bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225DBF0 f04f2de9
	sub      sp, sp, #0x14            ; 0225DBF4 14d04de2
	ldr      r1, [pc, #0x304]         ; 0225DBF8 04139fe5
	mov      sl, r0                   ; 0225DBFC 00a0a0e1
	ldrsh    r0, [r1, #2]             ; 0225DC00 f200d1e1
	mov      r5, #1                   ; 0225DC04 0150a0e3
	bl       Sub_020AC828             ; 0225DC08 063bf9eb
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


Sub_0225DC6C::
; General logic (not yet identified)
; arm at 0x0225DC6C, 0x24 bytes
; calls: Sub_0225DC90, Sub_02243F54
; called from 1 known site(s)
	.arm
	lsl      r0, r8, #1               ; 0225DC6C 8800a0e1
	ldrsh    r1, [sl, r0]             ; 0225DC70 f0109ae1
	cmp      r1, fp                   ; 0225DC74 0b0051e1
	blt      Sub_0225DC90             ; 0225DC78 040000ba
	and      r0, r8, #0xff            ; 0225DC7C ff0008e2
	mov      r2, r5                   ; 0225DC80 0520a0e1
	mov      r3, #0                   ; 0225DC84 0030a0e3
	bl       Sub_02243F54             ; 0225DC88 b198ffeb
	b        .loc_0225DEB4            ; 0225DC8C 880000ea


Sub_0225DC90::
; Uses multiply instructions
; arm at 0x0225DC90, 0xD0 bytes
; calls: BattleFindUnitIndex, Sub_0225DD60
; called from 1 known site(s)
	.arm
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
	bl       Sub_02023CB0             ; 0225DCF4 ed17f7eb
	mov      r1, r4                   ; 0225DCF8 0410a0e1
	bl       Sub_02024D6C             ; 0225DCFC 1a1cf7eb
	mov      r1, r0                   ; 0225DD00 0010a0e1
	ldr      r0, [sb, #0x84]          ; 0225DD04 840099e5
	bl       Sub_020246D8             ; 0225DD08 721af7eb
	mov      r1, r0                   ; 0225DD0C 0010a0e1
	ldr      r0, [sb, #0x84]          ; 0225DD10 840099e5
	bl       Sub_020248B8             ; 0225DD14 e71af7eb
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
	ble      Sub_0225DD60             ; 0225DD48 040000da
	mov      r0, #0x11                ; 0225DD4C 1100a0e3
	bl       Sub_0208C1D4             ; 0225DD50 1fb9f8eb
	and      r0, r8, #0xff            ; 0225DD54 ff0008e2
	ldr      r1, [sp]                 ; 0225DD58 00109de5
	b        .loc_0225DEA0            ; 0225DD5C 4f0000ea


Sub_0225DD60::
; General logic (not yet identified)
; arm at 0x0225DD60, 0x8C bytes
; calls: Sub_0225DDEC
; called from 1 known site(s)
	.arm
	bge      .loc_0225DEAC            ; 0225DD60 510000aa
	mov      r0, #0x12                ; 0225DD64 1200a0e3
	bl       Sub_0208C1D4             ; 0225DD68 19b9f8eb
	and      r0, r8, #0xff            ; 0225DD6C ff0008e2
	ldr      r1, [sp, #4]             ; 0225DD70 04109de5
	b        .loc_0225DEA0            ; 0225DD74 490000ea
.loc_0225DD78:
	lsl      r0, r8, #1               ; 0225DD78 8800a0e1
	ldrsh    r0, [sl, r0]             ; 0225DD7C f0009ae1
	bl       Sub_02023CB0             ; 0225DD80 ca17f7eb
	mov      r1, r4                   ; 0225DD84 0410a0e1
	bl       Sub_02024D6C             ; 0225DD88 f71bf7eb
	mov      r1, r0                   ; 0225DD8C 0010a0e1
	ldr      r0, [sb, #0x88]          ; 0225DD90 880099e5
	bl       Sub_020246D8             ; 0225DD94 4f1af7eb
	mov      r1, r0                   ; 0225DD98 0010a0e1
	ldr      r0, [sb, #0x88]          ; 0225DD9C 880099e5
	bl       Sub_020248B8             ; 0225DDA0 c41af7eb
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
	ble      Sub_0225DDEC             ; 0225DDD4 040000da
	mov      r0, #0x11                ; 0225DDD8 1100a0e3
	bl       Sub_0208C1D4             ; 0225DDDC fcb8f8eb
	and      r0, r8, #0xff            ; 0225DDE0 ff0008e2
	ldr      r1, [sp, #8]             ; 0225DDE4 08109de5
	b        .loc_0225DEA0            ; 0225DDE8 2c0000ea


Sub_0225DDEC::
; General logic (not yet identified)
; arm at 0x0225DDEC, 0xA0 bytes
; calls: Sub_0225DE8C
; called from 1 known site(s)
	.arm
	bge      .loc_0225DEAC            ; 0225DDEC 2e0000aa
	mov      r0, #0x12                ; 0225DDF0 1200a0e3
	bl       Sub_0208C1D4             ; 0225DDF4 f6b8f8eb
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
	bl       Sub_02023CB0             ; 0225DE20 a217f7eb
	mov      r1, r4                   ; 0225DE24 0410a0e1
	bl       Sub_02024D6C             ; 0225DE28 cf1bf7eb
	mov      r1, r0                   ; 0225DE2C 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 0225DE30 8c0099e5
	bl       Sub_020246D8             ; 0225DE34 271af7eb
	mov      r1, r0                   ; 0225DE38 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 0225DE3C 8c0099e5
	bl       Sub_020248B8             ; 0225DE40 9c1af7eb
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
	ble      Sub_0225DE8C             ; 0225DE74 040000da
	mov      r0, #0x11                ; 0225DE78 1100a0e3
	bl       Sub_0208C1D4             ; 0225DE7C d4b8f8eb
	and      r0, r8, #0xff            ; 0225DE80 ff0008e2
	ldr      r1, [sp, #0x10]          ; 0225DE84 10109de5
	b        .loc_0225DEA0            ; 0225DE88 040000ea


Sub_0225DE8C::
; General logic (not yet identified)
; arm at 0x0225DE8C, 0x90 bytes
; calls: Sub_02243F54, Sub_02250EEC, Sub_0225DC6C, Sub_02244198
; called from 1 known site(s)
	.arm
	bge      .loc_0225DEAC            ; 0225DE8C 060000aa
	mov      r0, #0x12                ; 0225DE90 1200a0e3
	bl       Sub_0208C1D4             ; 0225DE94 ceb8f8eb
	ldr      r1, [pc, #0x6c]          ; 0225DE98 6c109fe5
	and      r0, r8, #0xff            ; 0225DE9C ff0008e2
.loc_0225DEA0:
	mov      r2, r5                   ; 0225DEA0 0520a0e1
	mov      r3, r5                   ; 0225DEA4 0530a0e1
	bl       Sub_02243F54             ; 0225DEA8 2998ffeb
.loc_0225DEAC:
	mov      r0, r6                   ; 0225DEAC 0600a0e1
	bl       Sub_02250EEC             ; 0225DEB0 0dccffeb
.loc_0225DEB4:
	add      r0, r8, #1               ; 0225DEB4 010088e2
	lsl      r0, r0, #0x10            ; 0225DEB8 0008a0e1
	asr      r8, r0, #0x10            ; 0225DEBC 4088a0e1
	cmp      r8, #5                   ; 0225DEC0 050058e3
	blt      Sub_0225DC6C             ; 0225DEC4 68ffffba
	ldr      r0, [pc, #0x38]          ; 0225DEC8 38009fe5
	ldrb     r1, [r0]                 ; 0225DECC 0010d0e5
	add      r1, r1, #1               ; 0225DED0 011081e2
	strb     r1, [r0]                 ; 0225DED4 0010c0e5
	b        .loc_0225DEF8            ; 0225DED8 060000ea
.loc_0225DEDC:
	cmp      r0, #1                   ; 0225DEDC 010050e3
	bne      .loc_0225DEF8            ; 0225DEE0 0400001a
	bl       Sub_02244198             ; 0225DEE4 ab98ffeb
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


Sub_0225DF1C::
; Leaf function (calls nothing)
; arm at 0x0225DF1C, 0x30 bytes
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


Sub_0225DF4C::
; Uses multiply instructions
; arm at 0x0225DF4C, 0x8C bytes
; calls: BattleFindUnitIndex, Sub_0225DFD8, Sub_02243F54, Sub_02250EEC
; called from 1 known site(s)
	.arm
	lsl      r0, sb, #1               ; 0225DF4C 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225DF50 f0009ae1
	cmp      r0, #0                   ; 0225DF54 000050e3
	beq      Sub_0225DFD8             ; 0225DF58 1e00000a
	mov      r1, #0                   ; 0225DF5C 0010a0e3
	and      r0, sb, #0xff            ; 0225DF60 ff0009e2
	bl       BattleFindUnitIndex      ; 0225DF64 bcc9ffeb
	movs     r8, r0                   ; 0225DF68 0080b0e1
	bmi      Sub_0225DFD8             ; 0225DF6C 1900004a
	lsl      r0, sb, #1               ; 0225DF70 8900a0e1
	ldrsh    r1, [sl, r0]             ; 0225DF74 f0109ae1
	cmp      r1, r5                   ; 0225DF78 050051e1
	bne      .loc_0225DF90            ; 0225DF7C 0300001a
	smlabb   r0, r8, fp, r7           ; 0225DF80 887b00e1
	ldr      r0, [r0, #0x34]          ; 0225DF84 340090e5
	cmp      r0, #0                   ; 0225DF88 000050e3
	ble      Sub_0225DFD8             ; 0225DF8C 110000da
.loc_0225DF90:
	mov      r2, #1                   ; 0225DF90 0120a0e3
	and      r0, sb, #0xff            ; 0225DF94 ff0009e2
	mov      r3, #0                   ; 0225DF98 0030a0e3
	bl       Sub_02243F54             ; 0225DF9C ec97ffeb
	mov      r0, r8                   ; 0225DFA0 0800a0e1
	bl       Sub_02250EEC             ; 0225DFA4 d0cbffeb
	lsl      r0, sb, #1               ; 0225DFA8 8900a0e1
	ldrsh    r0, [sl, r0]             ; 0225DFAC f0009ae1
	cmp      r0, r4                   ; 0225DFB0 040050e1
	bne      Sub_0225DFD8             ; 0225DFB4 0700001a
	ldrsh    r0, [r6, #2]             ; 0225DFB8 f200d6e1
	bl       Sub_020AC828             ; 0225DFBC 193af9eb
	ldr      r1, [r0]                 ; 0225DFC0 001090e5
	mov      r0, #0x114               ; 0225DFC4 450fa0e3
	ldrb     r1, [r1, #0x10]          ; 0225DFC8 1010d1e5
	smlabb   r0, r8, r0, r7           ; 0225DFCC 887000e1
	add      r1, r1, #1               ; 0225DFD0 011081e2
	strb     r1, [r0, #0x79]          ; 0225DFD4 7910c0e5


Sub_0225DFD8::
; General logic (not yet identified)
; arm at 0x0225DFD8, 0x58 bytes
; calls: Sub_0225DF4C, Sub_02244198
; called from 1 known site(s)
	.arm
	add      r0, sb, #1               ; 0225DFD8 010089e2
	lsl      r0, r0, #0x10            ; 0225DFDC 0008a0e1
	asr      sb, r0, #0x10            ; 0225DFE0 4098a0e1
	cmp      sb, #5                   ; 0225DFE4 050059e3
	blt      Sub_0225DF4C             ; 0225DFE8 d7ffffba
	ldr      r0, [pc, #0x2c]          ; 0225DFEC 2c009fe5
	ldrb     r1, [r0]                 ; 0225DFF0 0010d0e5
	add      r1, r1, #1               ; 0225DFF4 011081e2
	strb     r1, [r0]                 ; 0225DFF8 0010c0e5
	b        .loc_0225E018            ; 0225DFFC 050000ea
.loc_0225E000:
	cmp      r0, #1                   ; 0225E000 010050e3
	bne      .loc_0225E018            ; 0225E004 0300001a
	bl       Sub_02244198             ; 0225E008 6298ffeb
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


Sub_0225E030::
; Leaf function (calls nothing)
; arm at 0x0225E030, 0x68 bytes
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


Sub_0225E098::
; Uses multiply instructions
; arm at 0x0225E098, 0x14C bytes
; calls: BattleFindUnitIndex, Sub_0225E22C, Sub_02250394, Sub_02243F54, Sub_0225E1E4, Sub_02250E94
; called from 1 known site(s)
	.arm
	lsl      r0, r7, #1               ; 0225E098 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225E09C f00099e1
	cmp      r0, #0                   ; 0225E0A0 000050e3
	beq      Sub_0225E22C             ; 0225E0A4 6000000a
	and      r0, r7, #0xff            ; 0225E0A8 ff0007e2
	mov      r1, r5                   ; 0225E0AC 0510a0e1
	bl       BattleFindUnitIndex      ; 0225E0B0 69c9ffeb
	cmp      r0, #0                   ; 0225E0B4 000050e3
	blt      Sub_0225E22C             ; 0225E0B8 5b0000ba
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
	bl       Sub_02250394             ; 0225E0E8 a9c8ffeb
	cmp      r0, #1                   ; 0225E0EC 010050e3
	lsleq    r0, r7, #1               ; 0225E0F0 8700a001
	strheq   r5, [sb, r0]             ; 0225E0F4 b0508901
	beq      Sub_0225E22C             ; 0225E0F8 4b00000a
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
	bl       Sub_02243F54             ; 0225E13C 8497ffeb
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
	bl       Sub_02243F54             ; 0225E170 7797ffeb
.loc_0225E174:
	ldrsh    r0, [sb, #0xa]           ; 0225E174 fa00d9e1
	cmp      r0, #0                   ; 0225E178 000050e3
	blt      Sub_0225E1E4             ; 0225E17C 180000ba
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
	bhi      Sub_0225E1E4             ; 0225E1B8 0900008a
.loc_0225E1BC:
	bl       Sub_02250E94             ; 0225E1BC 34cbffeb
	ldrb     r1, [r8, #0x74]          ; 0225E1C0 7410d8e5
	cmp      r1, r0                   ; 0225E1C4 000051e1
	beq      Sub_0225E1E4             ; 0225E1C8 0500000a
	lsl      r0, r7, #1               ; 0225E1CC 8700a0e1
	ldrsh    r0, [sb, r0]             ; 0225E1D0 f00099e1
	bl       Sub_02250E94             ; 0225E1D4 2ecbffeb
	strb     r0, [r8, #0x74]          ; 0225E1D8 7400c8e5
	ldrsh    r0, [sb, #0xa]           ; 0225E1DC fa00d9e1
	strb     r0, [r8, #0x75]          ; 0225E1E0 7500c8e5


Sub_0225E1E4::
; General logic (not yet identified)
; arm at 0x0225E1E4, 0x48 bytes
; calls: Sub_02243F54
; called from 1 known site(s)
	.arm
	lsl      r0, r7, #1               ; 0225E1E4 8700a0e1
	ldrsh    r1, [sb, r0]             ; 0225E1E8 f01099e1
	ldr      r0, [pc, #0x130]         ; 0225E1EC 30019fe5
	cmp      r1, r0                   ; 0225E1F0 000051e1
	add      r0, r6, #1               ; 0225E1F4 010086e2
	lsl      r0, r0, #0x10            ; 0225E1F8 0008a0e1
	streq    r5, [r8, #0x34]          ; 0225E1FC 34508805
	asr      r6, r0, #0x10            ; 0225E200 4068a0e1
	b        Sub_0225E22C             ; 0225E204 080000ea
.loc_0225E208:
	ldr      r0, [sp, #0x10]          ; 0225E208 10009de5
	cmp      r1, r0                   ; 0225E20C 000051e1
	bne      Sub_0225E22C             ; 0225E210 0500001a
	and      r0, r7, #0xff            ; 0225E214 ff0007e2
	mov      r2, r4                   ; 0225E218 0420a0e1
	mov      r3, r5                   ; 0225E21C 0530a0e1
	bl       Sub_02243F54             ; 0225E220 4b97ffeb
	mov      r0, #3                   ; 0225E224 0300a0e3
	strb     r0, [r8, #0x74]          ; 0225E228 7400c8e5


Sub_0225E22C::
; Contains a loop
; arm at 0x0225E22C, 0x104 bytes
; calls: Sub_0225E098, BattleHpMpBarRetarget, BattleHpMpBarRetargetB, BattleDrawHpTextA, Sub_02244198, Sub_022420F8, Sub_02242158, Sub_022501B0
; called from 1 known site(s)
	.arm
	add      r7, r7, #1               ; 0225E22C 017087e2
	cmp      r7, #5                   ; 0225E230 050057e3
	blt      Sub_0225E098             ; 0225E234 97ffffba
	cmp      r6, #0                   ; 0225E238 000056e3
	beq      .loc_0225E274            ; 0225E23C 0c00000a
	ldr      r0, [sp]                 ; 0225E240 00009de5
	sub      r0, r0, #0x32c           ; 0225E244 cb0f40e2
	sub      r0, r0, #0x2400          ; 0225E248 090b40e2
	cmp      r0, #4                   ; 0225E24C 040050e3
	addls    pc, pc, r0, lsl #2       ; 0225E250 00f18f90
	b        .loc_0225E274            ; 0225E254 060000ea
	.word    0xEA000003          ; 0225E258
	.word    0xEA000002          ; 0225E25C
	.word    0xEA000001          ; 0225E260
	.word    0xEA000000          ; 0225E264
	.word    0xEAFFFFFF          ; 0225E268
	.word    0xE3A00012          ; 0225E26C
	.word    0xEBF8B7D7          ; 0225E270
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
	bl       Sub_02244198             ; 0225E29C bd97ffeb
	cmp      r0, #0                   ; 0225E2A0 000050e3
	bne      .loc_0225E314            ; 0225E2A4 1a00001a
	add      sp, sp, #0x14            ; 0225E2A8 14d08de2
	mov      r0, r4                   ; 0225E2AC 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E2B0 f08fbde8
.loc_0225E2B4:
	cmp      r0, #2                   ; 0225E2B4 020050e3
	bne      .loc_0225E2DC            ; 0225E2B8 0700001a
	bl       Sub_02244198             ; 0225E2BC b597ffeb
	cmp      r0, #0                   ; 0225E2C0 000050e3
	bne      .loc_0225E314            ; 0225E2C4 1200001a
	bl       Sub_022420F8             ; 0225E2C8 8a8fffeb
.loc_0225E2CC:
	ldrb     r0, [r6]                 ; 0225E2CC 0000d6e5
	add      r0, r0, #1               ; 0225E2D0 010080e2
	strb     r0, [r6]                 ; 0225E2D4 0000c6e5
	b        .loc_0225E314            ; 0225E2D8 0d0000ea
.loc_0225E2DC:
	cmp      r0, #3                   ; 0225E2DC 030050e3
	bne      .loc_0225E2F8            ; 0225E2E0 0400001a
	bl       Sub_02242158             ; 0225E2E4 9b8fffeb
	cmp      r0, #0                   ; 0225E2E8 000050e3
	bne      .loc_0225E314            ; 0225E2EC 0800001a
	bl       Sub_022501B0             ; 0225E2F0 aec7ffeb
	b        .loc_0225E2CC            ; 0225E2F4 f4ffffea
.loc_0225E2F8:
	cmp      r0, #4                   ; 0225E2F8 040050e3
	bne      .loc_0225E314            ; 0225E2FC 0400001a
	bl       Sub_02242158             ; 0225E300 948fffeb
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


Sub_0225E330::
; Leaf function (calls nothing)
; arm at 0x0225E330, 0x18 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225E330 f0412de9
	mov      r6, #0                   ; 0225E334 0060a0e3
	ldr      r4, [pc, #0x5c]          ; 0225E338 5c409fe5
	mov      r7, r0                   ; 0225E33C 0070a0e1
	mov      r5, r6                   ; 0225E340 0650a0e1
	mov      r8, #0x114               ; 0225E344 458fa0e3


Sub_0225E348::
; Uses multiply instructions
; arm at 0x0225E348, 0x2C bytes
; calls: BattleFindUnitIndex, Sub_0225E374
; called from 1 known site(s)
	.arm
	mov      r1, r5                   ; 0225E348 0510a0e1
	and      r0, r6, #0xff            ; 0225E34C ff0006e2
	bl       BattleFindUnitIndex      ; 0225E350 c1c8ffeb
	cmp      r0, #0                   ; 0225E354 000050e3
	blt      Sub_0225E374             ; 0225E358 050000ba
	lsl      r1, r6, #1               ; 0225E35C 8610a0e1
	ldrsh    r1, [r7, r1]             ; 0225E360 f11097e1
	cmp      r1, #0                   ; 0225E364 000051e3
	beq      Sub_0225E374             ; 0225E368 0100000a
	smlabb   r0, r0, r8, r4           ; 0225E36C 804800e1
	strb     r5, [r0, #0x74]          ; 0225E370 7450c0e5


Sub_0225E374::
; General logic (not yet identified)
; arm at 0x0225E374, 0x2C bytes
; calls: Sub_0225E348, BattleHpMpBarRetarget, BattleDrawHpTextA, BattleHpMpBarRetargetB
; called from 1 known site(s)
	.arm
	add      r0, r6, #1               ; 0225E374 010086e2
	lsl      r0, r0, #0x10            ; 0225E378 0008a0e1
	asr      r6, r0, #0x10            ; 0225E37C 4068a0e1
	cmp      r6, #5                   ; 0225E380 050056e3
	blt      Sub_0225E348             ; 0225E384 efffffba
	bl       BattleHpMpBarRetarget    ; 0225E388 a990ffeb
	bl       BattleDrawHpTextA        ; 0225E38C 2e76ffeb
	bl       BattleHpMpBarRetargetB   ; 0225E390 01a6ffeb
	mov      r0, #1                   ; 0225E394 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0225E398 f081bde8
	.word    0x0225FB7C          ; 0225E39C


Sub_0225E3A0::
; Leaf function (calls nothing)
; arm at 0x0225E3A0, 0x34 bytes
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


Sub_0225E3D4::
; Uses multiply instructions
; arm at 0x0225E3D4, 0xD4 bytes
; calls: BattleFindUnitIndex, Sub_02242084, Sub_0225E3D4, Sub_02242158, Sub_02250280
; called from 1 known site(s)
	.arm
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
	bl       Sub_02242084             ; 0225E404 1e8fffeb
	mov      r0, #0xc                 ; 0225E408 0c00a0e3
	strb     r7, [sl, #0x74]          ; 0225E40C 7470cae5
	strh     r6, [r5]                 ; 0225E410 b060c5e1
	bl       Sub_0208C1D4             ; 0225E414 6eb7f8eb
.loc_0225E418:
	add      r0, sb, #1               ; 0225E418 010089e2
	lsl      r0, r0, #0x10            ; 0225E41C 0008a0e1
	asr      sb, r0, #0x10            ; 0225E420 4098a0e1
	cmp      sb, #5                   ; 0225E424 050059e3
	blt      Sub_0225E3D4             ; 0225E428 e9ffffba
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
	bl       Sub_02242158             ; 0225E45C 3d8fffeb
	cmp      r0, #0                   ; 0225E460 000050e3
	bne      .loc_0225E494            ; 0225E464 0a00001a
	bl       Sub_02250280             ; 0225E468 84c7ffeb
	ldrb     r0, [r4]                 ; 0225E46C 0000d4e5
	add      r0, r0, #1               ; 0225E470 010080e2
	strb     r0, [r4]                 ; 0225E474 0000c4e5
	b        .loc_0225E494            ; 0225E478 050000ea
.loc_0225E47C:
	cmp      r0, #2                   ; 0225E47C 020050e3
	bne      .loc_0225E494            ; 0225E480 0300001a
	bl       Sub_02242158             ; 0225E484 338fffeb
	cmp      r0, #0                   ; 0225E488 000050e3
	moveq    r0, #1                   ; 0225E48C 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E490 f88fbd08
.loc_0225E494:
	mov      r0, #0                   ; 0225E494 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E498 f88fbde8
	.word    0x0226086C          ; 0225E49C
	.word    0x02260872          ; 0225E4A0
	.word    0x0225FB7C          ; 0225E4A4


Sub_0225E4A8::
; Leaf function (calls nothing)
; arm at 0x0225E4A8, 0x6C bytes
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


Sub_0225E514::
; Leaf function (calls nothing)
; arm at 0x0225E514, 0x20 bytes
; called from 1 known site(s)
	.arm
	lsl      r0, r4, #1               ; 0225E514 8400a0e1
	ldrsh    r0, [r6, r0]             ; 0225E518 f00096e1
	cmp      r0, #0                   ; 0225E51C 000050e3
	beq      .loc_0225E5D8            ; 0225E520 2c00000a
	ldr      r3, [pc, #0x11c]         ; 0225E524 1c319fe5
	mov      ip, #0                   ; 0225E528 00c0a0e3
	add      r2, sp, #0               ; 0225E52C 00208de2
	mov      r1, #0x114               ; 0225E530 451fa0e3


Sub_0225E534::
; Uses multiply instructions
; arm at 0x0225E534, 0x11C bytes
; calls: Sub_0225E534, Sub_0224FC08, Sub_022479F4, Sub_0225E514, Sub_02247B2C, Sub_0223C0D0, Sub_0223BFF8, Sub_0223BC00 ...
; called from 1 known site(s)
	.arm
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
	blt      Sub_0225E534             ; 0225E560 f3ffffba
	cmp      r5, #0                   ; 0225E564 000055e3
	beq      .loc_0225E5A0            ; 0225E568 0c00000a
	bl       Sub_0224FC08             ; 0225E56C a5c5ffeb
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
	bl       Sub_0224FC08             ; 0225E5A0 98c5ffeb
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
	bl       Sub_022479F4             ; 0225E5D4 06a5ffeb
.loc_0225E5D8:
	add      r0, r4, #1               ; 0225E5D8 010084e2
	lsl      r0, r0, #0x10            ; 0225E5DC 0008a0e1
	asr      r4, r0, #0x10            ; 0225E5E0 4048a0e1
	cmp      r4, #5                   ; 0225E5E4 050054e3
	blt      Sub_0225E514             ; 0225E5E8 c9ffffba
	ldr      r0, [pc, #0x50]          ; 0225E5EC 50009fe5
	ldrb     r1, [r0]                 ; 0225E5F0 0010d0e5
	add      r1, r1, #1               ; 0225E5F4 011081e2
	strb     r1, [r0]                 ; 0225E5F8 0010c0e5
	b        .loc_0225E638            ; 0225E5FC 0d0000ea
.loc_0225E600:
	cmp      r0, #1                   ; 0225E600 010050e3
	bne      .loc_0225E638            ; 0225E604 0b00001a
	bl       Sub_02247B2C             ; 0225E608 47a5ffeb
	cmp      r0, #0                   ; 0225E60C 000050e3
	bne      .loc_0225E638            ; 0225E610 0800001a
	bl       Sub_0223C0D0             ; 0225E614 ad76ffeb
	bl       Sub_0223BFF8             ; 0225E618 7676ffeb
	mov      r0, #0                   ; 0225E61C 0000a0e3
	bl       Sub_0223BC00             ; 0225E620 7675ffeb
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


Sub_0225E650::
; Uses multiply instructions
; arm at 0x0225E650, 0x38 bytes
; calls: Sub_02250EEC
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
	bl       Sub_02250EEC             ; 0225E678 1bcaffeb
	mov      r0, #1                   ; 0225E67C 0100a0e3
	pop      {r3, pc}                 ; 0225E680 0880bde8
	.word    0x0225FBB0          ; 0225E684


Sub_0225E688::
; Uses multiply instructions
; arm at 0x0225E688, 0x38 bytes
; calls: Sub_02250EEC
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
	bl       Sub_02250EEC             ; 0225E6B0 0dcaffeb
	mov      r0, #1                   ; 0225E6B4 0100a0e3
	pop      {r3, pc}                 ; 0225E6B8 0880bde8
	.word    0x0225FBB8          ; 0225E6BC


Sub_0225E6C0::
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


Sub_0225E6D8::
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


Sub_0225E6F0::
; General logic (not yet identified)
; arm at 0x0225E6F0, 0x6C bytes
; calls: Sub_02242534, Sub_02250108, Sub_0224FD68, Sub_02250070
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
	bl       Sub_02242534             ; 0225E730 7f8fffeb
	mov      r1, r0                   ; 0225E734 0010a0e1
	add      r0, sp, #0x20            ; 0225E738 20008de2
	bl       Sub_02250108             ; 0225E73C 71c6ffeb
	b        .loc_0225E774            ; 0225E740 0b0000ea
.loc_0225E744:
	bl       Sub_0224FD68             ; 0225E744 87c5ffeb
	bl       Sub_02242534             ; 0225E748 798fffeb
	bl       Sub_02250070             ; 0225E74C 47c6ffeb
	str      r0, [sp, #0x20]          ; 0225E750 20008de5
	mov      r5, #0                   ; 0225E754 0050a0e3
	add      r4, sp, #0x20            ; 0225E758 20408de2


Sub_0225E75C::
; General logic (not yet identified)
; arm at 0x0225E75C, 0x30 bytes
; calls: Sub_02250024, Sub_0225E75C, Sub_0224254C
; called from 1 known site(s)
	.arm
	bl       Sub_02250024             ; 0225E75C 30c6ffeb
	add      r1, r4, r5, lsl #2       ; 0225E760 051184e0
	add      r5, r5, #1               ; 0225E764 015085e2
	str      r0, [r1, #4]             ; 0225E768 040081e5
	cmp      r5, #6                   ; 0225E76C 060055e3
	blt      Sub_0225E75C             ; 0225E770 f9ffffba
.loc_0225E774:
	add      r4, sp, #0               ; 0225E774 00408de2
	mov      r0, r4                   ; 0225E778 0400a0e1
	bl       Sub_0224254C             ; 0225E77C 728fffeb
	mov      r3, #0                   ; 0225E780 0030a0e3
	mov      r5, r3                   ; 0225E784 0350a0e1
	add      r2, sp, #0x20            ; 0225E788 20208de2


Sub_0225E78C::
; General logic (not yet identified)
; arm at 0x0225E78C, 0xFC bytes
; calls: Sub_0225E78C, Sub_022420F8, Sub_02242158, Sub_022501B0
; called from 1 known site(s)
	.arm
	ldr      r1, [r2, r5, lsl #2]     ; 0225E78C 051192e7
	ldr      r0, [r4, r5, lsl #2]     ; 0225E790 050194e7
	add      r5, r5, #1               ; 0225E794 015085e2
	cmp      r1, r0                   ; 0225E798 000051e1
	addne    r3, r3, #1               ; 0225E79C 01308312
	cmp      r5, #5                   ; 0225E7A0 050055e3
	blt      Sub_0225E78C             ; 0225E7A4 f8ffffba
	cmp      r3, #0                   ; 0225E7A8 000053e3
	addeq    sp, sp, #0x40            ; 0225E7AC 40d08d02
	moveq    r0, #1                   ; 0225E7B0 0100a003
	popeq    {r3, r4, r5, pc}         ; 0225E7B4 3880bd08
	bl       Sub_022420F8             ; 0225E7B8 4e8effeb
	ldr      r0, [pc, #0x5c]          ; 0225E7BC 5c009fe5
	ldrb     r1, [r0]                 ; 0225E7C0 0010d0e5
	add      r1, r1, #1               ; 0225E7C4 011081e2
	strb     r1, [r0]                 ; 0225E7C8 0010c0e5
	b        .loc_0225E814            ; 0225E7CC 100000ea
.loc_0225E7D0:
	cmp      r0, #1                   ; 0225E7D0 010050e3
	bne      .loc_0225E7F8            ; 0225E7D4 0700001a
	bl       Sub_02242158             ; 0225E7D8 5e8effeb
	cmp      r0, #0                   ; 0225E7DC 000050e3
	bne      .loc_0225E814            ; 0225E7E0 0b00001a
	bl       Sub_022501B0             ; 0225E7E4 71c6ffeb
	ldrb     r0, [r4]                 ; 0225E7E8 0000d4e5
	add      r0, r0, #1               ; 0225E7EC 010080e2
	strb     r0, [r4]                 ; 0225E7F0 0000c4e5
	b        .loc_0225E814            ; 0225E7F4 060000ea
.loc_0225E7F8:
	cmp      r0, #2                   ; 0225E7F8 020050e3
	bne      .loc_0225E814            ; 0225E7FC 0400001a
	bl       Sub_02242158             ; 0225E800 548effeb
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
	.word    0xE59F1050          ; 0225E828
	.word    0xE5D12000          ; 0225E82C
	.word    0xE3520000          ; 0225E830
	.word    0x1A000005          ; 0225E834
	.word    0xE1D030F0          ; 0225E838
	.word    0xE59F0040          ; 0225E83C
	.word    0xE2822001          ; 0225E840
	.word    0xE1C030B0          ; 0225E844
	.word    0xE5C12000          ; 0225E848
	.word    0xEA000009          ; 0225E84C
	.word    0xE3520001          ; 0225E850
	.word    0x1A000007          ; 0225E854
	.word    0xE59F0024          ; 0225E858
	.word    0xE1D010F0          ; 0225E85C
	.word    0xE2411001          ; 0225E860
	.word    0xE1C010B0          ; 0225E864
	.word    0xE1D000F0          ; 0225E868
	.word    0xE3500000          ; 0225E86C
	.word    0x03A00001          ; 0225E870
	.word    0x012FFF1E          ; 0225E874
	.word    0xE3A00000          ; 0225E878
	.word    0xE12FFF1E          ; 0225E87C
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


Sub_0225EA88::
; General logic (not yet identified)
; arm at 0x0225EA88, 0x18 bytes
; calls: Sub_0224451C, BattleDrawHpTextA
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EA88 08402de9
	mov      r0, #0                   ; 0225EA8C 0000a0e3
	bl       Sub_0224451C             ; 0225EA90 a196ffeb
	bl       BattleDrawHpTextA        ; 0225EA94 6c74ffeb
	mov      r0, #1                   ; 0225EA98 0100a0e3
	pop      {r3, pc}                 ; 0225EA9C 0880bde8


Sub_0225EAA0::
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
	bl       Sub_020CA784             ; 0225EAD0 2baff9eb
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
; called from 3 known site(s)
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


Sub_0225EB54::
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


Sub_0225EB8C::
; Leaf function (calls nothing)
; arm at 0x0225EB8C, 0x14 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0225EB8C 08402de9
	bl       SpeciesGetInfo           ; 0225EB90 1037f9eb
	ldr      r0, [r0]                 ; 0225EB94 000090e5
	ldrsh    r0, [r0, #0x14]          ; 0225EB98 f401d0e1
	pop      {r3, pc}                 ; 0225EB9C 0880bde8


Sub_0225EBA0::
; General logic (not yet identified)
; arm at 0x0225EBA0, 0x14 bytes
; calls: Sub_0225EBB4
; called from 2 known site(s)
	.arm
	cmp      r0, #0x34                ; 0225EBA0 340050e3
	blt      Sub_0225EBB4             ; 0225EBA4 020000ba
	cmp      r0, #0x39                ; 0225EBA8 390050e3
	ldrle    r0, [pc, #0x38]          ; 0225EBAC 38009fd5
	bxle     lr                       ; 0225EBB0 1eff2fd1


Sub_0225EBB4::
; General logic (not yet identified)
; arm at 0x0225EBB4, 0x14 bytes
; calls: Sub_0225EBC8
; called from 1 known site(s)
	.arm
	cmp      r0, #0x3a                ; 0225EBB4 3a0050e3
	blt      Sub_0225EBC8             ; 0225EBB8 020000ba
	cmp      r0, #0x3f                ; 0225EBBC 3f0050e3
	ldrle    r0, [pc, #0x28]          ; 0225EBC0 28009fd5
	bxle     lr                       ; 0225EBC4 1eff2fd1


Sub_0225EBC8::
; General logic (not yet identified)
; arm at 0x0225EBC8, 0x14 bytes
; calls: Sub_0225EBDC
; called from 1 known site(s)
	.arm
	cmp      r0, #0x40                ; 0225EBC8 400050e3
	blt      Sub_0225EBDC             ; 0225EBCC 020000ba
	cmp      r0, #0x45                ; 0225EBD0 450050e3
	ldrle    r0, [pc, #0x18]          ; 0225EBD4 18009fd5
	bxle     lr                       ; 0225EBD8 1eff2fd1


Sub_0225EBDC::
; Leaf function (calls nothing)
; arm at 0x0225EBDC, 0x1C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0x46                ; 0225EBDC 460050e3
	ldreq    r0, [pc, #4]             ; 0225EBE0 04009f05
	mvnne    r0, #0                   ; 0225EBE4 0000e013
	bx       lr                       ; 0225EBE8 1eff2fe1
	.word    0x00000711          ; 0225EBEC
	.word    0x00000712          ; 0225EBF0
	.word    0x00000714          ; 0225EBF4


Sub_0225EBF8::
; General logic (not yet identified)
; arm at 0x0225EBF8, 0x4C bytes
; calls: Sub_02250924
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
	bl       Sub_02250924             ; 0225EC2C 3cc7ffeb
	mov      r8, r6                   ; 0225EC30 0680a0e1
	ldr      fp, [pc, #0x200]         ; 0225EC34 00b29fe5
	mov      sb, r8                   ; 0225EC38 0890a0e1
	add      r7, sp, #0x14            ; 0225EC3C 14708de2
	mvn      r4, #0                   ; 0225EC40 0040e0e3


Sub_0225EC44::
; Uses multiply instructions
; arm at 0x0225EC44, 0xC8 bytes
; calls: Sub_0225ED0C, Sub_0225EB8C, Sub_0225EBA0
; called from 1 known site(s)
	.arm
	add      r0, sp, #0xc             ; 0225EC44 0c008de2
	ldrsb    r1, [r0, sb]             ; 0225EC48 d91090e1
	add      sl, r0, sb               ; 0225EC4C 09a080e0
	cmp      r1, #0                   ; 0225EC50 000051e3
	movge    r0, #0x114               ; 0225EC54 450fa0a3
	mlage    r0, r1, r0, fp           ; 0225EC58 91b020a0
	ldrge    r1, [r0, #0x34]          ; 0225EC5C 341090a5
	cmpge    r1, #0                   ; 0225EC60 000051a3
	ble      Sub_0225ED0C             ; 0225EC64 280000da
	ldrsb    r2, [sl, #1]             ; 0225EC68 d120dae1
	cmp      r2, #0                   ; 0225EC6C 000052e3
	movge    r1, #0x114               ; 0225EC70 451fa0a3
	mlage    r1, r2, r1, fp           ; 0225EC74 92b121a0
	ldrge    r1, [r1, #0x34]          ; 0225EC78 341091a5
	cmpge    r1, #0                   ; 0225EC7C 000051a3
	ble      Sub_0225ED0C             ; 0225EC80 210000da
	ldrsh    r0, [r0, #0x28]          ; 0225EC84 f802d0e1
	bl       Sub_0225EB8C             ; 0225EC88 bfffffeb
	bl       Sub_0225EBA0             ; 0225EC8C c3ffffeb
	str      r0, [sp, #8]             ; 0225EC90 08008de5
	cmp      r0, r4                   ; 0225EC94 040050e1
	beq      Sub_0225ED0C             ; 0225EC98 1b00000a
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


Sub_0225ED0C::
; Uses multiply instructions
; arm at 0x0225ED0C, 0xC0 bytes
; calls: Sub_0225EDCC, Sub_0225EB8C, Sub_0225EBA0
; called from 1 known site(s)
	.arm
	ldrsb    r1, [sl, #1]             ; 0225ED0C d110dae1
	cmp      r1, #0                   ; 0225ED10 000051e3
	movge    r0, #0x114               ; 0225ED14 450fa0a3
	mlage    r0, r1, r0, fp           ; 0225ED18 91b020a0
	ldrge    r1, [r0, #0x34]          ; 0225ED1C 341090a5
	cmpge    r1, #0                   ; 0225ED20 000051a3
	ble      Sub_0225EDCC             ; 0225ED24 280000da
	ldrsb    r2, [sl]                 ; 0225ED28 d020dae1
	cmp      r2, #0                   ; 0225ED2C 000052e3
	movge    r1, #0x114               ; 0225ED30 451fa0a3
	mlage    r1, r2, r1, fp           ; 0225ED34 92b121a0
	ldrge    r1, [r1, #0x34]          ; 0225ED38 341091a5
	cmpge    r1, #0                   ; 0225ED3C 000051a3
	ble      Sub_0225EDCC             ; 0225ED40 210000da
	ldrsh    r0, [r0, #0x28]          ; 0225ED44 f802d0e1
	bl       Sub_0225EB8C             ; 0225ED48 8fffffeb
	bl       Sub_0225EBA0             ; 0225ED4C 93ffffeb
	mov      sl, r0                   ; 0225ED50 00a0a0e1
	cmp      sl, r4                   ; 0225ED54 04005ae1
	beq      Sub_0225EDCC             ; 0225ED58 1b00000a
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


Sub_0225EDCC::
; General logic (not yet identified)
; arm at 0x0225EDCC, 0x70 bytes
; calls: Sub_0225EC44
; called from 1 known site(s)
	.arm
	add      sb, sb, #1               ; 0225EDCC 019089e2
	cmp      sb, #4                   ; 0225EDD0 040059e3
	blt      Sub_0225EC44             ; 0225EDD4 9affffba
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

