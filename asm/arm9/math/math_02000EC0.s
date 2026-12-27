; math/math_02000EC0.s  0x02000EC0-0x02001FD0  (math)
; Math helpers (hardware divider/sqrt, BIOS Div/Sqrt, multiply routines). Categories are heuristic.

	.text


Math_02000EC0::
; General logic (not yet identified)
; arm at 0x02000EC0, 0x114 bytes, class: math
; calls: Math_0200144C, Sub_0200136C, Sub_02001330
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02000EC0 f0432de9
	sub      sp, sp, #0x24            ; 02000EC4 24d04de2
	mov      r8, r0                   ; 02000EC8 0080a0e1
	ldr      r4, [r8]                 ; 02000ECC 004098e5
	ldr      r0, [r2]                 ; 02000ED0 000092e5
	mov      r7, r1                   ; 02000ED4 0170a0e1
	sub      r4, r4, r0               ; 02000ED8 004044e0
	ldr      sb, [r8, #4]             ; 02000EDC 049098e5
	ldr      r6, [r2, #4]             ; 02000EE0 046092e5
	ldr      r1, [r8, #8]             ; 02000EE4 081098e5
	sub      sb, sb, r6               ; 02000EE8 069049e0
	ldr      r0, [r2, #8]             ; 02000EEC 080092e5
	add      r5, sp, #0x18            ; 02000EF0 18508de2
	sub      r2, r1, r0               ; 02000EF4 002041e0
	mov      r0, r5                   ; 02000EF8 0500a0e1
	mov      r1, r5                   ; 02000EFC 0510a0e1
	mov      r6, r3                   ; 02000F00 0360a0e1
	str      r4, [sp, #0x18]          ; 02000F04 18408de5
	str      sb, [sp, #0x1c]          ; 02000F08 1c908de5
	str      r2, [sp, #0x20]          ; 02000F0C 20208de5
	bl       Math_0200144C            ; 02000F10 4d0100eb
	add      sb, sp, #0xc             ; 02000F14 0c908de2
	mov      r0, r7                   ; 02000F18 0700a0e1
	mov      r1, r5                   ; 02000F1C 0510a0e1
	mov      r2, sb                   ; 02000F20 0920a0e1
	bl       Sub_0200136C             ; 02000F24 100100eb
	mov      r0, sb                   ; 02000F28 0900a0e1
	mov      r1, sb                   ; 02000F2C 0910a0e1
	bl       Math_0200144C            ; 02000F30 450100eb
	add      r4, sp, #0               ; 02000F34 00408de2
	mov      r0, r5                   ; 02000F38 0500a0e1
	mov      r1, sb                   ; 02000F3C 0910a0e1
	mov      r2, r4                   ; 02000F40 0420a0e1
	bl       Sub_0200136C             ; 02000F44 080100eb
	ldr      r2, [sp, #0xc]           ; 02000F48 0c209de5
	mov      r1, sb                   ; 02000F4C 0910a0e1
	str      r2, [r6]                 ; 02000F50 002086e5
	ldr      r2, [sp]                 ; 02000F54 00209de5
	mov      r0, r8                   ; 02000F58 0800a0e1
	str      r2, [r6, #4]             ; 02000F5C 042086e5
	ldr      r2, [sp, #0x18]          ; 02000F60 18209de5
	str      r2, [r6, #8]             ; 02000F64 082086e5
	ldr      r2, [sp, #0x10]          ; 02000F68 10209de5
	str      r2, [r6, #0xc]           ; 02000F6C 0c2086e5
	ldr      r2, [sp, #4]             ; 02000F70 04209de5
	str      r2, [r6, #0x10]          ; 02000F74 102086e5
	ldr      r2, [sp, #0x1c]          ; 02000F78 1c209de5
	str      r2, [r6, #0x14]          ; 02000F7C 142086e5
	ldr      r2, [sp, #0x14]          ; 02000F80 14209de5
	str      r2, [r6, #0x18]          ; 02000F84 182086e5
	ldr      r2, [sp, #8]             ; 02000F88 08209de5
	str      r2, [r6, #0x1c]          ; 02000F8C 1c2086e5
	ldr      r2, [sp, #0x20]          ; 02000F90 20209de5
	str      r2, [r6, #0x20]          ; 02000F94 202086e5
	bl       Sub_02001330             ; 02000F98 e40000eb
	rsb      r0, r0, #0               ; 02000F9C 000060e2
	str      r0, [r6, #0x24]          ; 02000FA0 240086e5
	mov      r1, r4                   ; 02000FA4 0410a0e1
	mov      r0, r8                   ; 02000FA8 0800a0e1
	bl       Sub_02001330             ; 02000FAC df0000eb
	rsb      r0, r0, #0               ; 02000FB0 000060e2
	str      r0, [r6, #0x28]          ; 02000FB4 280086e5
	mov      r1, r5                   ; 02000FB8 0510a0e1
	mov      r0, r8                   ; 02000FBC 0800a0e1
	bl       Sub_02001330             ; 02000FC0 da0000eb
	rsb      r0, r0, #0               ; 02000FC4 000060e2
	str      r0, [r6, #0x2c]          ; 02000FC8 2c0086e5
	add      sp, sp, #0x24            ; 02000FCC 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02000FD0 f083bde8


Math_02000FD4::
; Accesses hardware: Hardware divider/sqrt
; Uses multiply instructions
; arm at 0x02000FD4, 0x214 bytes, class: math
; calls: Math_02001260, Math_02001208, Sub_02023D50
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02000FD4 f84f2de9
	sub      sp, sp, #0x10            ; 02000FD8 10d04de2
	str      r2, [sp]                 ; 02000FDC 00208de5
	mov      sl, r0                   ; 02000FE0 00a0a0e1
	ldr      r0, [sp]                 ; 02000FE4 00009de5
	mov      r2, r3                   ; 02000FE8 0320a0e1
	sub      r0, r2, r0               ; 02000FEC 000042e0
	ldr      r8, [sp, #0x44]          ; 02000FF0 44809de5
	str      r3, [sp, #4]             ; 02000FF4 04308de5
	mov      fp, r1                   ; 02000FF8 01b0a0e1
	ldr      sb, [sp, #0x40]          ; 02000FFC 40909de5
	bl       Math_02001260            ; 02001000 960000eb
	mov      r5, #0                   ; 02001004 0050a0e3
	str      r5, [r8, #4]             ; 02001008 045088e5
	str      r5, [r8, #8]             ; 0200100C 085088e5
	str      r5, [r8, #0xc]           ; 02001010 0c5088e5
	str      r5, [r8, #0x10]          ; 02001014 105088e5
	str      r5, [r8, #0x18]          ; 02001018 185088e5
	str      r5, [r8, #0x1c]          ; 0200101C 1c5088e5
	str      r5, [r8, #0x20]          ; 02001020 205088e5
	str      r5, [r8, #0x24]          ; 02001024 245088e5
	str      r5, [r8, #0x2c]          ; 02001028 2c5088e5
	str      sb, [r8, #0x3c]          ; 0200102C 3c9088e5
	bl       Math_02001208            ; 02001030 740000eb
	mov      r6, r1                   ; 02001034 0160a0e1
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x1a4]         ; 02001038 a4119fe5
	mov      r4, r0                   ; 0200103C 0040a0e1
	mov      r2, #0x1000              ; 02001040 012aa0e3
	; HW: Hardware divider/sqrt
	str      r5, [r1]                 ; 02001044 005081e5
	sub      r0, sl, fp               ; 02001048 0b004ae0
	; HW: Hardware divider/sqrt
	str      r2, [r1, #4]             ; 0200104C 042081e5
	; HW: Hardware divider/sqrt
	str      r0, [r1, #8]             ; 02001050 080081e5
	mov      r0, r5                   ; 02001054 0500a0e1
	cmp      sb, #0x1000              ; 02001058 010a59e3
	; HW: Hardware divider/sqrt
	str      r0, [r1, #0xc]           ; 0200105C 0c0081e5
	beq      .loc_02001084            ; 02001060 0700000a
	asr      r3, sb, #0x1f            ; 02001064 c93fa0e1
	umull    r0, r1, r4, sb           ; 02001068 940981e0
	mla      r1, r4, r3, r1           ; 0200106C 941321e0
	mla      r1, r6, sb, r1           ; 02001070 961921e0
	mov      r3, r5                   ; 02001074 0530a0e1
	bl       Sub_02023D50             ; 02001078 348b00eb
	mov      r4, r0                   ; 0200107C 0040a0e1
	mov      r6, r1                   ; 02001080 0160a0e1
.loc_02001084:
	lsl      r1, r6, #0xd             ; 02001084 8616a0e1
	mov      r0, #0x80000000          ; 02001088 0201a0e3
	orr      r1, r1, r4, lsr #19      ; 0200108C a41981e1
	adds     r0, r0, r4, lsl #13      ; 02001090 840690e0
	adc      r0, r1, #0               ; 02001094 0000a1e2
	str      r0, [r8]                 ; 02001098 000088e5
	bl       Math_02001208            ; 0200109C 590000eb
	mov      r5, r0                   ; 020010A0 0050a0e1
	mov      r7, r1                   ; 020010A4 0170a0e1
	; HW: Hardware divider/sqrt
	ldr      r3, [pc, #0x134]         ; 020010A8 34319fe5
	mov      r0, #0                   ; 020010AC 0000a0e3
	ldr      ip, [sp, #0x38]          ; 020010B0 38c09de5
	ldr      r1, [sp, #0x3c]          ; 020010B4 3c109de5
	; HW: Hardware divider/sqrt
	str      r0, [r3]                 ; 020010B8 000083e5
	mov      r2, #0x1000              ; 020010BC 012aa0e3
	; HW: Hardware divider/sqrt
	str      r2, [r3, #4]             ; 020010C0 042083e5
	sub      ip, ip, r1               ; 020010C4 01c04ce0
	; HW: Hardware divider/sqrt
	str      ip, [r3, #8]             ; 020010C8 08c083e5
	cmp      sb, #0x1000              ; 020010CC 010a59e3
	; HW: Hardware divider/sqrt
	str      r0, [r3, #0xc]           ; 020010D0 0c0083e5
	beq      .loc_020010F8            ; 020010D4 0700000a
	asr      r3, sb, #0x1f            ; 020010D8 c93fa0e1
	umull    r0, r1, r5, sb           ; 020010DC 950981e0
	mla      r1, r5, r3, r1           ; 020010E0 951321e0
	mla      r1, r7, sb, r1           ; 020010E4 971921e0
	mov      r3, #0                   ; 020010E8 0030a0e3
	bl       Sub_02023D50             ; 020010EC 178b00eb
	mov      r5, r0                   ; 020010F0 0050a0e1
	mov      r7, r1                   ; 020010F4 0170a0e1
.loc_020010F8:
	lsl      r1, r7, #0xd             ; 020010F8 8716a0e1
	mov      r0, #0x80000000          ; 020010FC 0201a0e3
	orr      r1, r1, r5, lsr #19      ; 02001100 a51981e1
	adds     r0, r0, r5, lsl #13      ; 02001104 850690e0
	adc      r0, r1, #0               ; 02001108 0000a1e2
	str      r0, [r8, #0x14]          ; 0200110C 140088e5
	bl       Math_02001208            ; 02001110 3c0000eb
	cmp      sb, #0x1000              ; 02001114 010a59e3
	beq      .loc_0200114C            ; 02001118 0b00000a
	umull    lr, ip, r0, sb           ; 0200111C 90e98ce0
	asr      r2, sb, #0x1f            ; 02001120 c92fa0e1
	str      r2, [sp, #0xc]           ; 02001124 0c208de5
	str      lr, [sp, #8]             ; 02001128 08e08de5
	ldr      lr, [sp, #0xc]           ; 0200112C 0ce09de5
	mov      r3, #0                   ; 02001130 0030a0e3
	mla      ip, r0, lr, ip           ; 02001134 90ce2ce0
	mla      ip, r1, sb, ip           ; 02001138 91c92ce0
	ldr      r0, [sp, #8]             ; 0200113C 08009de5
	mov      r2, #0x1000              ; 02001140 012aa0e3
	mov      r1, ip                   ; 02001144 0c10a0e1
	bl       Sub_02023D50             ; 02001148 008b00eb
.loc_0200114C:
	ldr      r3, [sp, #4]             ; 0200114C 04309de5
	ldr      r2, [sp]                 ; 02001150 00209de5
	add      r2, r3, r2               ; 02001154 022083e0
	rsb      ip, r2, #0               ; 02001158 00c062e2
	add      r2, sl, fp               ; 0200115C 0b208ae0
	rsb      r3, r2, #0               ; 02001160 003062e2
	ldr      sl, [sp, #0x3c]          ; 02001164 3ca09de5
	ldr      r2, [sp, #0x38]          ; 02001168 38209de5
	asr      sb, ip, #0x1f            ; 0200116C cc9fa0e1
	add      r2, sl, r2               ; 02001170 02208ae0
	umull    fp, sl, r4, ip           ; 02001174 94bc8ae0
	mla      sl, r4, sb, sl           ; 02001178 94a92ae0
	mov      r4, #0x80000000          ; 0200117C 0241a0e3
	mla      sl, r6, ip, sl           ; 02001180 96ac2ae0
	adds     r4, r4, r0, lsl #13      ; 02001184 804694e0
	lsl      sb, r1, #0xd             ; 02001188 8196a0e1
	asr      r6, r3, #0x1f            ; 0200118C c36fa0e1
	umull    ip, r4, r5, r3           ; 02001190 95c384e0
	mla      r4, r5, r6, r4           ; 02001194 954624e0
	orr      sb, sb, r0, lsr #19      ; 02001198 a09989e1
	mla      r4, r7, r3, r4           ; 0200119C 974324e0
	adc      r3, sb, #0               ; 020011A0 0030a9e2
	str      r3, [r8, #0x28]          ; 020011A4 283088e5
	adds     r3, fp, #0x80000000      ; 020011A8 02319be2
	adc      r7, sl, #0               ; 020011AC 0070aae2
	adds     r3, ip, #0x80000000      ; 020011B0 02319ce2
	asr      r3, r2, #0x1f            ; 020011B4 c23fa0e1
	umull    r6, r5, r0, r2           ; 020011B8 906285e0
	mla      r5, r0, r3, r5           ; 020011BC 905325e0
	adc      r3, r4, #0               ; 020011C0 0030a4e2
	str      r7, [r8, #0x30]          ; 020011C4 307088e5
	mla      r5, r1, r2, r5           ; 020011C8 915225e0
	adds     r0, r6, #0x80000000      ; 020011CC 020196e2
	str      r3, [r8, #0x34]          ; 020011D0 343088e5
	adc      r0, r5, #0               ; 020011D4 0000a5e2
	str      r0, [r8, #0x38]          ; 020011D8 380088e5
	add      sp, sp, #0x10            ; 020011DC 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020011E0 f88fbde8
	; HW: Hardware divider/sqrt
	.word    0x04000290          ; 020011E4


Math_020011E8::
; General logic (not yet identified)
; arm at 0x020011E8, 0x10 bytes, class: math
; calls: Math_02001290, Math_0200122C
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 020011E8 08402de9
	bl       Math_02001290            ; 020011EC 270000eb
	bl       Math_0200122C            ; 020011F0 0d0000eb
	pop      {r3, pc}                 ; 020011F4 0880bde8


Math_020011F8::
; General logic (not yet identified)
; arm at 0x020011F8, 0x10 bytes, class: math
; calls: Math_02001260, Math_0200122C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020011F8 08402de9
	bl       Math_02001260            ; 020011FC 170000eb
	bl       Math_0200122C            ; 02001200 090000eb
	pop      {r3, pc}                 ; 02001204 0880bde8


Math_02001208::
; Accesses hardware: Hardware divider/sqrt
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02001208, 0x24 bytes, class: math
; called from 1 known site(s)
	.arm
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x14]          ; 02001208 14109fe5
.loc_0200120C:
	; HW: Hardware divider/sqrt
	ldrh     r0, [r1]                 ; 0200120C b000d1e1
	tst      r0, #0x8000              ; 02001210 020910e3
	bne      .loc_0200120C            ; 02001214 fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #8]             ; 02001218 08109fe5
	ldm      r1, {r0, r1}             ; 0200121C 030091e8
	bx       lr                       ; 02001220 1eff2fe1
	; HW: Hardware divider/sqrt
	.word    0x04000280          ; 02001224
	; HW: Hardware divider/sqrt
	.word    0x040002A0          ; 02001228


Math_0200122C::
; Accesses hardware: Hardware divider/sqrt
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200122C, 0x34 bytes, class: math
; called from 2 known site(s)
	.arm
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x24]          ; 0200122C 24109fe5
.loc_02001230:
	; HW: Hardware divider/sqrt
	ldrh     r0, [r1]                 ; 02001230 b000d1e1
	tst      r0, #0x8000              ; 02001234 020910e3
	bne      .loc_02001230            ; 02001238 fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x18]          ; 0200123C 18109fe5
	ldm      r1, {r0, r1}             ; 02001240 030091e8
	adds     r0, r0, #0x80000         ; 02001244 020790e2
	adc      r1, r1, #0               ; 02001248 0010a1e2
	lsr      r0, r0, #0x14            ; 0200124C 200aa0e1
	orr      r0, r0, r1, lsl #12      ; 02001250 010680e1
	bx       lr                       ; 02001254 1eff2fe1
	; HW: Hardware divider/sqrt
	.word    0x04000280          ; 02001258
	; HW: Hardware divider/sqrt
	.word    0x040002A0          ; 0200125C


Math_02001260::
; Accesses hardware: Hardware divider/sqrt
; Leaf function (calls nothing)
; arm at 0x02001260, 0x30 bytes, class: math
; called from 2 known site(s)
	.arm
	; HW: Hardware divider/sqrt
	ldr      r3, [pc, #0x24]          ; 02001260 24309fe5
	mov      r1, #1                   ; 02001264 0110a0e3
	; HW: Hardware divider/sqrt
	strh     r1, [r3]                 ; 02001268 b010c3e1
	mov      r2, #0                   ; 0200126C 0020a0e3
	; HW: Hardware divider/sqrt
	str      r2, [r3, #0x10]          ; 02001270 102083e5
	mov      r1, #0x1000              ; 02001274 011aa0e3
	; HW: Hardware divider/sqrt
	str      r1, [r3, #0x14]          ; 02001278 141083e5
	; HW: Hardware divider/sqrt
	str      r0, [r3, #0x18]          ; 0200127C 180083e5
	mov      r0, r2                   ; 02001280 0200a0e1
	; HW: Hardware divider/sqrt
	str      r0, [r3, #0x1c]          ; 02001284 1c0083e5
	bx       lr                       ; 02001288 1eff2fe1
	; HW: Hardware divider/sqrt
	.word    0x04000280          ; 0200128C


Math_02001290::
; Accesses hardware: Hardware divider/sqrt
; Leaf function (calls nothing)
; arm at 0x02001290, 0x28 bytes, class: math
; called from 1 known site(s)
	.arm
	; HW: Hardware divider/sqrt
	ldr      r3, [pc, #0x1c]          ; 02001290 1c309fe5
	mov      r2, #1                   ; 02001294 0120a0e3
	; HW: Hardware divider/sqrt
	strh     r2, [r3]                 ; 02001298 b020c3e1
	mov      r2, #0                   ; 0200129C 0020a0e3
	; HW: Hardware divider/sqrt
	str      r2, [r3, #0x10]          ; 020012A0 102083e5
	; HW: Hardware divider/sqrt
	str      r0, [r3, #0x14]          ; 020012A4 140083e5
	; HW: Hardware divider/sqrt
	str      r1, [r3, #0x18]          ; 020012A8 181083e5
	; HW: Hardware divider/sqrt
	str      r2, [r3, #0x1c]          ; 020012AC 1c2083e5
	bx       lr                       ; 020012B0 1eff2fe1
	; HW: Hardware divider/sqrt
	.word    0x04000280          ; 020012B4


Math_020012B8::
; Accesses hardware: Hardware divider/sqrt
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020012B8, 0x3C bytes, class: math
; called from 0 known site(s)
	.arm
	; HW: Hardware divider/sqrt
	ldr      r2, [pc, #0x2c]          ; 020012B8 2c209fe5
	mov      r3, #0                   ; 020012BC 0030a0e3
	; HW: Hardware divider/sqrt
	strh     r3, [r2]                 ; 020012C0 b030c2e1
	; HW: Hardware divider/sqrt
	str      r0, [r2, #0x10]          ; 020012C4 100082e5
	; HW: Hardware divider/sqrt
	str      r1, [r2, #0x18]          ; 020012C8 181082e5
	mov      r0, r3                   ; 020012CC 0300a0e1
	; HW: Hardware divider/sqrt
	str      r0, [r2, #0x1c]          ; 020012D0 1c0082e5
.loc_020012D4:
	; HW: Hardware divider/sqrt
	ldrh     r0, [r2]                 ; 020012D4 b000d2e1
	tst      r0, #0x8000              ; 020012D8 020910e3
	bne      .loc_020012D4            ; 020012DC fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r0, [pc, #8]             ; 020012E0 08009fe5
	ldr      r0, [r0]                 ; 020012E4 000090e5
	bx       lr                       ; 020012E8 1eff2fe1
	; HW: Hardware divider/sqrt
	.word    0x04000280          ; 020012EC
	; HW: Hardware divider/sqrt
	.word    0x040002A0          ; 020012F0


Math_020012F4::
; Accesses hardware: Hardware divider/sqrt
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020012F4, 0x3C bytes, class: math
; called from 0 known site(s)
	.arm
	; HW: Hardware divider/sqrt
	ldr      r2, [pc, #0x2c]          ; 020012F4 2c209fe5
	mov      r3, #0                   ; 020012F8 0030a0e3
	; HW: Hardware divider/sqrt
	strh     r3, [r2]                 ; 020012FC b030c2e1
	; HW: Hardware divider/sqrt
	str      r0, [r2, #0x10]          ; 02001300 100082e5
	; HW: Hardware divider/sqrt
	str      r1, [r2, #0x18]          ; 02001304 181082e5
	mov      r0, r3                   ; 02001308 0300a0e1
	; HW: Hardware divider/sqrt
	str      r0, [r2, #0x1c]          ; 0200130C 1c0082e5
.loc_02001310:
	; HW: Hardware divider/sqrt
	ldrh     r0, [r2]                 ; 02001310 b000d2e1
	tst      r0, #0x8000              ; 02001314 020910e3
	bne      .loc_02001310            ; 02001318 fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r0, [pc, #8]             ; 0200131C 08009fe5
	ldr      r0, [r0]                 ; 02001320 000090e5
	bx       lr                       ; 02001324 1eff2fe1
	; HW: Hardware divider/sqrt
	.word    0x04000280          ; 02001328
	; HW: Hardware divider/sqrt
	.word    0x040002A8          ; 0200132C


Sub_02001330::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02001330, 0x3C bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02001330 10402de9
	ldr      r3, [r0, #4]             ; 02001334 043090e5
	ldr      r2, [r1, #4]             ; 02001338 042091e5
	ldr      ip, [r0]                 ; 0200133C 00c090e5
	smull    r4, lr, r3, r2           ; 02001340 9342cee0
	ldr      r2, [r1]                 ; 02001344 002091e5
	ldr      r3, [r0, #8]             ; 02001348 083090e5
	smlal    r4, lr, ip, r2           ; 0200134C 9c42eee0
	ldr      r0, [r1, #8]             ; 02001350 080091e5
	smlal    r4, lr, r3, r0           ; 02001354 9340eee0
	adds     r0, r4, #0x800           ; 02001358 020b94e2
	adc      r1, lr, #0               ; 0200135C 0010aee2
	lsr      r0, r0, #0xc             ; 02001360 2006a0e1
	orr      r0, r0, r1, lsl #20      ; 02001364 010a80e1
	pop      {r4, pc}                 ; 02001368 1080bde8


Sub_0200136C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0200136C, 0x80 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200136C f0412de9
	ldm      r0, {r5, lr}             ; 02001370 204090e8
	ldr      r6, [r1, #8]             ; 02001374 086091e5
	ldr      r0, [r0, #8]             ; 02001378 080090e5
	ldm      r1, {r4, ip}             ; 0200137C 101091e8
	smull    r8, r7, lr, r6           ; 02001380 9e86c7e0
	smull    r3, r1, r0, ip           ; 02001384 903cc1e0
	subs     r3, r8, r3               ; 02001388 033058e0
	sbc      r1, r7, r1               ; 0200138C 0110c7e0
	adds     r3, r3, #0x800           ; 02001390 023b93e2
	smull    r8, r7, r0, r4           ; 02001394 9084c7e0
	smull    r6, r0, r5, r6           ; 02001398 9566c0e0
	adc      r1, r1, #0               ; 0200139C 0010a1e2
	subs     r6, r8, r6               ; 020013A0 066058e0
	lsr      r3, r3, #0xc             ; 020013A4 2336a0e1
	sbc      r7, r7, r0               ; 020013A8 0070c7e0
	adds     r0, r6, #0x800           ; 020013AC 020b96e2
	orr      r3, r3, r1, lsl #20      ; 020013B0 013a83e1
	smull    ip, r6, r5, ip           ; 020013B4 95ccc6e0
	smull    r4, r1, lr, r4           ; 020013B8 9e44c1e0
	adc      r5, r7, #0               ; 020013BC 0050a7e2
	subs     r4, ip, r4               ; 020013C0 04405ce0
	sbc      r1, r6, r1               ; 020013C4 0110c6e0
	lsr      r6, r0, #0xc             ; 020013C8 2066a0e1
	adds     r4, r4, #0x800           ; 020013CC 024b94e2
	orr      r6, r6, r5, lsl #20      ; 020013D0 056a86e1
	adc      r0, r1, #0               ; 020013D4 0000a1e2
	lsr      r1, r4, #0xc             ; 020013D8 2416a0e1
	stm      r2, {r3, r6}             ; 020013DC 480082e8
	orr      r1, r1, r0, lsl #20      ; 020013E0 001a81e1
	str      r1, [r2, #8]             ; 020013E4 081082e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020013E8 f081bde8


Math_020013EC::
; Accesses hardware: Hardware divider/sqrt
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020013EC, 0x60 bytes, class: math
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #4]             ; 020013EC 041090e5
	ldr      r2, [r0]                 ; 020013F0 002090e5
	smull    ip, r3, r1, r1           ; 020013F4 91c1c3e0
	smlal    ip, r3, r2, r2           ; 020013F8 92c2e3e0
	ldr      r0, [r0, #8]             ; 020013FC 080090e5
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x3c]          ; 02001400 3c109fe5
	smlal    ip, r3, r0, r0           ; 02001404 90c0e3e0
	mov      r2, #1                   ; 02001408 0120a0e3
	lsl      r0, r3, #2               ; 0200140C 0301a0e1
	; HW: Hardware divider/sqrt
	strh     r2, [r1]                 ; 02001410 b020c1e1
	lsl      r2, ip, #2               ; 02001414 0c21a0e1
	; HW: Hardware divider/sqrt
	str      r2, [r1, #8]             ; 02001418 082081e5
	orr      r0, r0, ip, lsr #30      ; 0200141C 2c0f80e1
	; HW: Hardware divider/sqrt
	str      r0, [r1, #0xc]           ; 02001420 0c0081e5
.loc_02001424:
	; HW: Hardware divider/sqrt
	ldrh     r0, [r1]                 ; 02001424 b000d1e1
	tst      r0, #0x8000              ; 02001428 020910e3
	bne      .loc_02001424            ; 0200142C fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r0, [pc, #0x10]          ; 02001430 10009fe5
	ldr      r0, [r0]                 ; 02001434 000090e5
	add      r0, r0, #1               ; 02001438 010080e2
	asr      r0, r0, #1               ; 0200143C c000a0e1
	bx       lr                       ; 02001440 1eff2fe1
	; HW: Hardware divider/sqrt
	.word    0x040002B0          ; 02001444
	; HW: Hardware divider/sqrt
	.word    0x040002B4          ; 02001448


Math_0200144C::
; Accesses hardware: Hardware divider/sqrt
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200144C, 0x114 bytes, class: math
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0200144C f84f2de9
	ldr      r2, [r0, #4]             ; 02001450 042090e5
	ldr      r3, [r0]                 ; 02001454 003090e5
	smull    r6, r7, r2, r2           ; 02001458 9262c7e0
	smlal    r6, r7, r3, r3           ; 0200145C 9363e7e0
	ldr      r2, [r0, #8]             ; 02001460 082090e5
	; HW: Hardware divider/sqrt
	ldr      r5, [pc, #0xe8]          ; 02001464 e8509fe5
	smlal    r6, r7, r2, r2           ; 02001468 9262e7e0
	mov      r3, #2                   ; 0200146C 0230a0e3
	; HW: Hardware divider/sqrt
	strh     r3, [r5]                 ; 02001470 b030c5e1
	mov      r4, #0                   ; 02001474 0040a0e3
	; HW: Hardware divider/sqrt
	str      r4, [r5, #0x10]          ; 02001478 104085e5
	mov      r3, #0x1000000           ; 0200147C 0134a0e3
	; HW: Hardware divider/sqrt
	str      r3, [r5, #0x14]          ; 02001480 143085e5
	; HW: Hardware divider/sqrt
	str      r6, [r5, #0x18]          ; 02001484 186085e5
	lsl      r2, r7, #2               ; 02001488 0721a0e1
	; HW: Hardware divider/sqrt
	str      r7, [r5, #0x1c]          ; 0200148C 1c7085e5
	mov      r3, #1                   ; 02001490 0130a0e3
	; HW: Hardware divider/sqrt
	strh     r3, [r5, #0x30]          ; 02001494 b033c5e1
	lsl      r4, r6, #2               ; 02001498 0641a0e1
	; HW: Hardware divider/sqrt
	str      r4, [r5, #0x38]          ; 0200149C 384085e5
	orr      r2, r2, r6, lsr #30      ; 020014A0 262f82e1
	; HW: Hardware divider/sqrt
	str      r2, [r5, #0x3c]          ; 020014A4 3c2085e5
.loc_020014A8:
	; HW: Hardware divider/sqrt
	ldrh     r2, [r5, #0x30]          ; 020014A8 b023d5e1
	tst      r2, #0x8000              ; 020014AC 020912e3
	bne      .loc_020014A8            ; 020014B0 fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r2, [pc, #0x9c]          ; 020014B4 9c209fe5
	; HW: Hardware divider/sqrt
	ldr      ip, [r2]                 ; 020014B8 00c092e5
	sub      r3, r2, #0x34            ; 020014BC 343042e2
.loc_020014C0:
	ldrh     r2, [r3]                 ; 020014C0 b020d3e1
	tst      r2, #0x8000              ; 020014C4 020912e3
	bne      .loc_020014C0            ; 020014C8 fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r7, [pc, #0x88]          ; 020014CC 88709fe5
	ldr      r8, [r0]                 ; 020014D0 008090e5
	; HW: Hardware divider/sqrt
	ldr      r6, [r7]                 ; 020014D4 006097e5
	ldmib    r0, {r5, lr}             ; 020014D8 204090e9
	umull    r3, r2, r6, ip           ; 020014DC 963c82e0
	asr      r0, ip, #0x1f            ; 020014E0 cc0fa0e1
	mla      r2, r6, r0, r2           ; 020014E4 962022e0
	; HW: Hardware divider/sqrt
	ldr      fp, [r7, #4]             ; 020014E8 04b097e5
	umull    sl, sb, r3, r8           ; 020014EC 93a889e0
	asr      r4, r8, #0x1f            ; 020014F0 c84fa0e1
	mla      r2, fp, ip, r2           ; 020014F4 9b2c22e0
	mla      sb, r3, r4, sb           ; 020014F8 939429e0
	mla      sb, r2, r8, sb           ; 020014FC 929829e0
	asr      r0, r5, #0x1f            ; 02001500 c50fa0e1
	umull    r7, r6, r3, r5           ; 02001504 937586e0
	mla      r6, r3, r0, r6           ; 02001508 936026e0
	adds     sl, sl, #0               ; 0200150C 00a09ae2
	adc      r0, sb, #0x1000          ; 02001510 010aa9e2
	asr      r4, r0, #0xd             ; 02001514 c046a0e1
	str      r4, [r1]                 ; 02001518 004081e5
	asr      r0, lr, #0x1f            ; 0200151C ce0fa0e1
	umull    r4, ip, r3, lr           ; 02001520 934e8ce0
	mla      ip, r3, r0, ip           ; 02001524 93c02ce0
	mla      r6, r2, r5, r6           ; 02001528 926526e0
	adds     r0, r7, #0               ; 0200152C 000097e2
	adc      r0, r6, #0x1000          ; 02001530 010aa6e2
	asr      r3, r0, #0xd             ; 02001534 c036a0e1
	mla      ip, r2, lr, ip           ; 02001538 92ce2ce0
	adds     r0, r4, #0               ; 0200153C 000094e2
	adc      r0, ip, #0x1000          ; 02001540 010aace2
	asr      r0, r0, #0xd             ; 02001544 c006a0e1
	str      r3, [r1, #4]             ; 02001548 043081e5
	str      r0, [r1, #8]             ; 0200154C 080081e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02001550 f88fbde8
	; HW: Hardware divider/sqrt
	.word    0x04000280          ; 02001554
	; HW: Hardware divider/sqrt
	.word    0x040002B4          ; 02001558
	; HW: Hardware divider/sqrt
	.word    0x040002A0          ; 0200155C


Math_02001560::
; General logic (not yet identified)
; arm at 0x02001560, 0x198 bytes, class: math
; calls: Math_020011E8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02001560 10402de9
	cmp      r0, #0                   ; 02001564 000050e3
	ble      .loc_020015E4            ; 02001568 1d0000da
	cmp      r1, #0                   ; 0200156C 000051e3
	ble      .loc_020015A4            ; 02001570 0b0000da
	cmp      r1, r0                   ; 02001574 000051e1
	movgt    r2, r0                   ; 02001578 0020a0c1
	movgt    r4, #0                   ; 0200157C 0040a0c3
	movgt    r0, #1                   ; 02001580 0100a0c3
	bgt      .loc_02001678            ; 02001584 3b0000ca
	movlt    r2, r1                   ; 02001588 0120a0b1
	movlt    r1, r0                   ; 0200158C 0010a0b1
	ldrlt    r4, [pc, #0x140]         ; 02001590 40419fb5
	movlt    r0, #0                   ; 02001594 0000a0b3
	blt      .loc_02001678            ; 02001598 360000ba
	ldr      r0, [pc, #0x138]         ; 0200159C 38019fe5
	pop      {r4, pc}                 ; 020015A0 1080bde8
.loc_020015A4:
	bge      .loc_020015DC            ; 020015A4 0c0000aa
	rsb      r1, r1, #0               ; 020015A8 001061e2
	cmp      r1, r0                   ; 020015AC 000051e1
	movlt    r2, r1                   ; 020015B0 0120a0b1
	movlt    r1, r0                   ; 020015B4 0010a0b1
	ldrlt    r4, [pc, #0x118]         ; 020015B8 18419fb5
	movlt    r0, #1                   ; 020015BC 0100a0b3
	blt      .loc_02001678            ; 020015C0 2c0000ba
	movgt    r2, r0                   ; 020015C4 0020a0c1
	ldrgt    r4, [pc, #0x110]         ; 020015C8 10419fc5
	movgt    r0, #0                   ; 020015CC 0000a0c3
	bgt      .loc_02001678            ; 020015D0 280000ca
	ldr      r0, [pc, #0x108]         ; 020015D4 08019fe5
	pop      {r4, pc}                 ; 020015D8 1080bde8
.loc_020015DC:
	ldr      r0, [pc, #0xf4]          ; 020015DC f4009fe5
	pop      {r4, pc}                 ; 020015E0 1080bde8
.loc_020015E4:
	bge      .loc_02001668            ; 020015E4 1f0000aa
	cmp      r1, #0                   ; 020015E8 000051e3
	rsb      r0, r0, #0               ; 020015EC 000060e2
	bge      .loc_02001628            ; 020015F0 0c0000aa
	rsb      r1, r1, #0               ; 020015F4 001061e2
	cmp      r1, r0                   ; 020015F8 000051e1
	movgt    r2, r0                   ; 020015FC 0020a0c1
	ldrgt    r4, [pc, #0xe0]          ; 02001600 e0409fc5
	movgt    r0, #1                   ; 02001604 0100a0c3
	bgt      .loc_02001678            ; 02001608 1a0000ca
	movlt    r2, r1                   ; 0200160C 0120a0b1
	movlt    r1, r0                   ; 02001610 0010a0b1
	ldrlt    r4, [pc, #0xd0]          ; 02001614 d0409fb5
	movlt    r0, #0                   ; 02001618 0000a0b3
	blt      .loc_02001678            ; 0200161C 150000ba
	ldr      r0, [pc, #0xc8]          ; 02001620 c8009fe5
	pop      {r4, pc}                 ; 02001624 1080bde8
.loc_02001628:
	cmp      r1, #0                   ; 02001628 000051e3
	ble      .loc_02001660            ; 0200162C 0b0000da
	cmp      r1, r0                   ; 02001630 000051e1
	movlt    r2, r1                   ; 02001634 0120a0b1
	movlt    r1, r0                   ; 02001638 0010a0b1
	ldrlt    r4, [pc, #0xa8]          ; 0200163C a8409fb5
	movlt    r0, #1                   ; 02001640 0100a0b3
	blt      .loc_02001678            ; 02001644 0b0000ba
	movgt    r4, #0                   ; 02001648 0040a0c3
	movgt    r2, r0                   ; 0200164C 0020a0c1
	movgt    r0, r4                   ; 02001650 0400a0c1
	bgt      .loc_02001678            ; 02001654 070000ca
	mvn      r0, #0xc90               ; 02001658 c90ee0e3
	pop      {r4, pc}                 ; 0200165C 1080bde8
.loc_02001660:
	ldr      r0, [pc, #0x84]          ; 02001660 84009fe5
	pop      {r4, pc}                 ; 02001664 1080bde8
.loc_02001668:
	mov      r0, #0                   ; 02001668 0000a0e3
	cmp      r1, #0                   ; 0200166C 000051e3
	ldrlt    r0, [pc, #0x68]          ; 02001670 68009fb5
	pop      {r4, pc}                 ; 02001674 1080bde8
.loc_02001678:
	cmp      r1, #0                   ; 02001678 000051e3
	moveq    r0, #0                   ; 0200167C 0000a003
	popeq    {r4, pc}                 ; 02001680 1080bd08
	cmp      r0, #0                   ; 02001684 000050e3
	mov      r0, r2                   ; 02001688 0200a0e1
	beq      .loc_020016B4            ; 0200168C 0800000a
	bl       Math_020011E8            ; 02001690 d4feffeb
	asr      r1, r0, #5               ; 02001694 c012a0e1
	; ptr 0x0211B5CC
	ldr      r0, [pc, #0x54]          ; 02001698 54009fe5
	lsl      r1, r1, #1               ; 0200169C 8110a0e1
	ldrsh    r0, [r0, r1]             ; 020016A0 f10090e1
	add      r0, r4, r0               ; 020016A4 000084e0
	lsl      r0, r0, #0x10            ; 020016A8 0008a0e1
	asr      r0, r0, #0x10            ; 020016AC 4008a0e1
	pop      {r4, pc}                 ; 020016B0 1080bde8
.loc_020016B4:
	bl       Math_020011E8            ; 020016B4 cbfeffeb
	asr      r1, r0, #5               ; 020016B8 c012a0e1
	; ptr 0x0211B5CC
	ldr      r0, [pc, #0x30]          ; 020016BC 30009fe5
	lsl      r1, r1, #1               ; 020016C0 8110a0e1
	ldrsh    r0, [r0, r1]             ; 020016C4 f10090e1
	sub      r0, r4, r0               ; 020016C8 000044e0
	lsl      r0, r0, #0x10            ; 020016CC 0008a0e1
	asr      r0, r0, #0x10            ; 020016D0 4008a0e1
	pop      {r4, pc}                 ; 020016D4 1080bde8
	.word    0x00001922          ; 020016D8
	.word    0x00000C91          ; 020016DC
	.word    0x00003244          ; 020016E0
	.word    0x000025B3          ; 020016E4
	.word    0xFFFFCDBC          ; 020016E8
	.word    0xFFFFE6DE          ; 020016EC
	.word    0xFFFFDA4D          ; 020016F0
	.word    0x0211B5CC          ; 020016F4


Thunk_020016F8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020016F8, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 020016F8 1eff2fe1


Memcpy_020016FC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020016FC, 0x80 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020016FC 08402de9
	cmp      r0, #0                   ; 02001700 000050e3
	movge    r2, #0                   ; 02001704 0020a0a3
	movge    r3, #0x400               ; 02001708 013ba0a3
	lsl      r0, r0, #0x10            ; 0200170C 0008a0e1
	movlt    r2, #0x400               ; 02001710 012ba0b3
	movlt    r3, #0x800               ; 02001714 023ba0b3
	cmp      r2, r3                   ; 02001718 030052e1
	asr      lr, r0, #0x10            ; 0200171C 40e8a0e1
	bgt      .loc_02001758            ; 02001720 0c0000ca
	; ptr 0x021175CC
	ldr      r1, [pc, #0x4c]          ; 02001724 4c109fe5
.loc_02001728:
	add      r0, r2, r3               ; 02001728 030082e0
	add      r0, r0, r0, lsr #31      ; 0200172C a00f80e0
	asr      ip, r0, #1               ; 02001730 c0c0a0e1
	add      r0, r1, ip, lsl #2       ; 02001734 0c0181e0
	ldrsh    r0, [r0, #2]             ; 02001738 f200d0e1
	cmp      lr, r0                   ; 0200173C 00005ee1
	beq      .loc_02001758            ; 02001740 0400000a
	cmp      r0, lr                   ; 02001744 0e0050e1
	sublt    r3, ip, #1               ; 02001748 01304cb2
	addge    r2, ip, #1               ; 0200174C 01208ca2
	cmp      r2, r3                   ; 02001750 030052e1
	ble      .loc_02001728            ; 02001754 f3ffffda
.loc_02001758:
	lsl      r0, ip, #1               ; 02001758 8c00a0e1
	add      r0, r0, #1               ; 0200175C 010080e2
	lsl      r1, r0, #0x10            ; 02001760 0018a0e1
	asr      r0, r1, #0xc             ; 02001764 4106a0e1
	add      r0, r1, r0, lsr #19      ; 02001768 a00981e0
	lsl      r0, r0, #3               ; 0200176C 8001a0e1
	lsr      r0, r0, #0x10            ; 02001770 2008a0e1
	pop      {r3, pc}                 ; 02001774 0880bde8
	.word    0x021175CC          ; 02001778


Display_0200177C::
; Accesses hardware: 3D render regs (DISP3DCNT/capture/master bright); Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
; Contains a loop
; arm at 0x0200177C, 0x148 bytes, class: display
; calls: Vram_020046BC, Sub_02004EC4, CacheMpu_020076A4, Memcpy_020077F8, Memset_02007EC4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200177C f8402de9
	; HW: POSTFLG/POWCNT
	ldr      r1, [pc, #0x120]         ; 02001780 20119fe5
	ldr      r4, [pc, #0x120]         ; 02001784 20419fe5
	; HW: POSTFLG/POWCNT
	ldrh     r0, [r1]                 ; 02001788 b000d1e1
	orr      r0, r0, #0x8000          ; 0200178C 020980e3
	; HW: POSTFLG/POWCNT
	strh     r0, [r1]                 ; 02001790 b000c1e1
	; HW: POSTFLG/POWCNT
	ldrh     r0, [r1]                 ; 02001794 b000d1e1
	and      r0, r0, r4               ; 02001798 040000e0
	orr      r0, r0, #0xe             ; 0200179C 0e0080e3
	orr      r0, r0, #0x200           ; 020017A0 020c80e3
	; HW: POSTFLG/POWCNT
	strh     r0, [r1]                 ; 020017A4 b000c1e1
	; HW: POSTFLG/POWCNT
	ldrh     r0, [r1]                 ; 020017A8 b000d1e1
	orr      r0, r0, #1               ; 020017AC 010080e3
	; HW: POSTFLG/POWCNT
	strh     r0, [r1]                 ; 020017B0 b000c1e1
	bl       Vram_020046BC            ; 020017B4 c00b00eb
	; func pointer
	ldr      r5, [pc, #0xf0]          ; 020017B8 f0509fe5
	ldrh     r0, [r5, #2]             ; 020017BC b200d5e1
	cmp      r0, #0                   ; 020017C0 000050e3
	bne      .loc_020017F0            ; 020017C4 0900001a
	add      r4, r4, #0x20c           ; 020017C8 834f84e2
.loc_020017CC:
	bl       Sub_02004EC4             ; 020017CC bc0d00eb
	mov      r6, r0                   ; 020017D0 0060a0e1
	cmp      r6, r4                   ; 020017D4 040056e1
	bne      .loc_020017E0            ; 020017D8 0000001a
	bl       CacheMpu_020076A4        ; 020017DC b01700eb
.loc_020017E0:
	strh     r6, [r5, #2]             ; 020017E0 b260c5e1
	ldrh     r0, [r5, #2]             ; 020017E4 b200d5e1
	cmp      r0, #0                   ; 020017E8 000050e3
	beq      .loc_020017CC            ; 020017EC f6ffff0a
.loc_020017F0:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0xbc]          ; 020017F0 bc009fe5
	mov      r7, #0                   ; 020017F4 0070a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r6, #0x4000000           ; 020017F8 0163a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r7, [r0]                 ; 020017FC b070c0e1
	; ptr 0x021460E0
	ldr      r4, [pc, #0xb0]          ; 02001800 b0409fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r7, [r6]                 ; 02001804 007086e5
	ldr      r0, [r4, #4]             ; 02001808 040094e5
	sub      r1, r6, #0x4000001       ; 0200180C 411346e2
	cmp      r0, r1                   ; 02001810 010050e1
	beq      .loc_02001850            ; 02001814 0d00000a
	mov      r5, #1                   ; 02001818 0150a0e3
	mov      r2, r7                   ; 0200181C 0720a0e1
	str      r5, [sp]                 ; 02001820 00508de5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	add      r1, r6, #8               ; 02001824 081086e2
	mov      r3, #0x60                ; 02001828 6030a0e3
	bl       Memcpy_020077F8          ; 0200182C f11700eb
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	strh     r7, [r6, #0x6c]          ; 02001830 bc76c6e1
	str      r5, [sp]                 ; 02001834 00508de5
	ldr      r0, [r4, #4]             ; 02001838 040094e5
	mov      r2, r7                   ; 0200183C 0720a0e1
	; HW: Engine B display regs
	add      r1, r6, #0x1000          ; 02001840 011a86e2
	mov      r3, #0x70                ; 02001844 7030a0e3
	bl       Memcpy_020077F8          ; 02001848 ea1700eb
	b        .loc_02001874            ; 0200184C 080000ea
.loc_02001850:
	mov      r0, r7                   ; 02001850 0700a0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	add      r1, r6, #8               ; 02001854 081086e2
	mov      r2, #0x60                ; 02001858 6020a0e3
	bl       Memset_02007EC4          ; 0200185C 981900eb
	mov      r0, r7                   ; 02001860 0700a0e1
	; HW: Engine B display regs
	add      r1, r6, #0x1000          ; 02001864 011a86e2
	mov      r2, #0x70                ; 02001868 7020a0e3
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	strh     r7, [r6, #0x6c]          ; 0200186C bc76c6e1
	bl       Memset_02007EC4          ; 02001870 931900eb
.loc_02001874:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x40]          ; 02001874 40009fe5
	mov      r2, #0x100               ; 02001878 012ca0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r2, [r0]                 ; 0200187C b020c0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r2, [r0, #6]             ; 02001880 b620c0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r2, [r0, #0x10]          ; 02001884 b021c0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r2, [r0, #0x16]          ; 02001888 b621c0e1
	; HW: Engine B display regs
	add      r1, r0, #0x1000          ; 0200188C 011a80e2
	; HW: Engine B display regs
	ldr      r0, [pc, #0x28]          ; 02001890 28009fe5
	; HW: Engine B display regs
	strh     r2, [r1]                 ; 02001894 b020c1e1
	; HW: Engine B display regs
	strh     r2, [r0]                 ; 02001898 b020c0e1
	; HW: Engine B display regs
	strh     r2, [r0, #0xa]           ; 0200189C ba20c0e1
	; HW: Engine B display regs
	strh     r2, [r0, #0x10]          ; 020018A0 b021c0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020018A4 f880bde8
	; HW: POSTFLG/POWCNT
	.word    0x04000304          ; 020018A8
	.word    0xFFFFFDF1          ; 020018AC
	; func pointer -> Irq_0215C100
	.word    0x0215C100          ; 020018B0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000004          ; 020018B4
	.word    0x021460E0          ; 020018B8
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000020          ; 020018BC
	; HW: Engine B display regs
	.word    0x04001026          ; 020018C0


Display_020018C4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x020018C4, 0x28 bytes, class: display
; called from 1 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r3, [pc, #0x1c]          ; 020018C4 1c309fe5
	lsl      r1, r0, #0x18            ; 020018C8 001ca0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r2, [r3]                 ; 020018CC b020d3e1
	and      ip, r0, #0x100           ; 020018D0 01cc00e2
	and      r0, r2, #0x3f            ; 020018D4 3f0002e2
	orr      r0, r0, r1, lsr #16      ; 020018D8 210880e1
	orr      r0, r0, ip, asr #1       ; 020018DC cc0080e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r3]                 ; 020018E0 b000c3e1
	bx       lr                       ; 020018E4 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000004          ; 020018E8


Display_020018EC::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x020018EC, 0x38 bytes, class: display
; called from 1 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r3, [pc, #0x28]          ; 020018EC 28309fe5
	cmp      r0, #0                   ; 020018F0 000050e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r3]                 ; 020018F4 b000d3e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrhne   r1, [r3]                 ; 020018F8 b010d311
	and      r0, r0, #8               ; 020018FC 080000e2
	orrne    r1, r1, #8               ; 02001900 08108113
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strhne   r1, [r3]                 ; 02001904 b010c311
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrheq   r2, [r3]                 ; 02001908 b020d301
	ldreq    r1, [pc, #0xc]           ; 0200190C 0c109f05
	andeq    r1, r2, r1               ; 02001910 01100200
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strheq   r1, [r3]                 ; 02001914 b010c301
	bx       lr                       ; 02001918 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000004          ; 0200191C
	.word    0x0000FFF7          ; 02001920


Thunk_02001924::
; Thunk/veneer: forwards control to another routine
; arm at 0x02001924, 0x10 bytes, class: display
; called from 1 known site(s)
	.arm
	; ptr 0x021460E0
	ldr      r0, [pc, #4]             ; 02001924 04009fe5
	ldrh     r0, [r0]                 ; 02001928 b000d0e1
	bx       lr                       ; 0200192C 1eff2fe1
	.word    0x021460E0          ; 02001930


Display_02001934::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x02001934, 0x40 bytes, class: display
; calls: Sub_0200EEB4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02001934 08402de9
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      lr, #0x4000000           ; 02001938 01e3a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      ip, [lr]                 ; 0200193C 00c09ee5
	; ptr 0x021460E0
	ldr      r1, [pc, #0x24]          ; 02001940 24109fe5
	and      r2, ip, #0x30000         ; 02001944 03280ce2
	mov      r3, #0                   ; 02001948 0030a0e3
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0200194C 1c009fe5
	lsr      r2, r2, #0x10            ; 02001950 2228a0e1
	strh     r3, [r1]                 ; 02001954 b030c1e1
	strh     r2, [r0]                 ; 02001958 b020c0e1
	bic      r0, ip, #0x30000         ; 0200195C 0308cce3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [lr]                 ; 02001960 00008ee5
	bl       Sub_0200EEB4             ; 02001964 523500eb
	pop      {r3, pc}                 ; 02001968 0880bde8
	.word    0x021460E0          ; 0200196C
	; func pointer -> Irq_0215C100
	.word    0x0215C100          ; 02001970


Display_02001974::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x02001974, 0x44 bytes, class: display
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      r0, [pc, #0x34]          ; 02001974 34009fe5
	; ptr 0x021460E0
	ldr      r1, [pc, #0x34]          ; 02001978 34109fe5
	ldrh     r2, [r0]                 ; 0200197C b020d0e1
	mov      r0, #1                   ; 02001980 0100a0e3
	strh     r0, [r1]                 ; 02001984 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r1, #0x4000000           ; 02001988 0113a0e3
	cmp      r2, #0                   ; 0200198C 000052e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrne    r0, [r1]                 ; 02001990 00009115
	bicne    r0, r0, #0x30000         ; 02001994 0308c013
	orrne    r0, r0, r2, lsl #16      ; 02001998 02088011
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strne    r0, [r1]                 ; 0200199C 00008115
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldreq    r0, [r1]                 ; 020019A0 00009105
	orreq    r0, r0, #0x10000         ; 020019A4 01088003
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	streq    r0, [r1]                 ; 020019A8 00008105
	bx       lr                       ; 020019AC 1eff2fe1
	; func pointer -> Irq_0215C100
	.word    0x0215C100          ; 020019B0
	.word    0x021460E0          ; 020019B4


Display_020019B8::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x020019B8, 0x68 bytes, class: display
; called from 16 known site(s)
	.arm
	push     {r3, lr}                 ; 020019B8 08402de9
	; ptr 0x021460E0
	ldr      r3, [pc, #0x50]          ; 020019BC 50309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      lr, #0x4000000           ; 020019C0 01e3a0e3
	ldrh     ip, [r3]                 ; 020019C4 b0c0d3e1
	ldr      lr, [lr]                 ; 020019C8 00e09ee5
	; func pointer
	ldr      r3, [pc, #0x44]          ; 020019CC 44309fe5
	cmp      ip, #0                   ; 020019D0 00005ce3
	strh     r0, [r3]                 ; 020019D4 b000c3e1
	ldr      r3, [pc, #0x3c]          ; 020019D8 3c309fe5
	moveq    r0, #0                   ; 020019DC 0000a003
	and      r3, lr, r3               ; 020019E0 03300ee0
	orr      r0, r3, r0, lsl #16      ; 020019E4 000883e1
	orr      r0, r1, r0               ; 020019E8 000081e1
	orr      r1, r0, r2, lsl #3       ; 020019EC 821180e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 020019F0 01c3a0e3
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 020019F4 1c009fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [ip]                 ; 020019F8 00108ce5
	ldrh     r0, [r0]                 ; 020019FC b000d0e1
	cmp      r0, #0                   ; 02001A00 000050e3
	; ptr 0x021460E0
	ldreq    r0, [pc, #8]             ; 02001A04 08009f05
	moveq    r1, #0                   ; 02001A08 0010a003
	strheq   r1, [r0]                 ; 02001A0C b010c001
	pop      {r3, pc}                 ; 02001A10 0880bde8
	.word    0x021460E0          ; 02001A14
	; func pointer -> Irq_0215C100
	.word    0x0215C100          ; 02001A18
	.word    0xFFF0FFF0          ; 02001A1C


Display_02001A20::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x02001A20, 0x1C bytes, class: display
; called from 16 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r2, [pc, #0x10]          ; 02001A20 10209fe5
	; HW: Engine B display regs
	ldr      r1, [r2]                 ; 02001A24 001092e5
	bic      r1, r1, #7               ; 02001A28 0710c1e3
	orr      r0, r1, r0               ; 02001A2C 000081e1
	; HW: Engine B display regs
	str      r0, [r2]                 ; 02001A30 000082e5
	bx       lr                       ; 02001A34 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001000          ; 02001A38


Sub_02001A3C::
; Leaf function (calls nothing)
; arm at 0x02001A3C, 0x28 bytes
; called from 3 known site(s)
	.arm
	cmp      r1, #0                   ; 02001A3C 000051e3
	moveq    r1, #0                   ; 02001A40 0010a003
	strheq   r1, [r0]                 ; 02001A44 b010c001
	bxeq     lr                       ; 02001A48 1eff2f01
	orrgt    r1, r1, #0x4000          ; 02001A4C 011981c3
	strhgt   r1, [r0]                 ; 02001A50 b010c0c1
	rsble    r1, r1, #0               ; 02001A54 001061d2
	orrle    r1, r1, #0x8000          ; 02001A58 021981d3
	strhle   r1, [r0]                 ; 02001A5C b010c0d1
	bx       lr                       ; 02001A60 1eff2fe1


Sub_02001A64::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02001A64, 0xA0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02001A64 f0412de9
	ldr      r4, [sp, #0x1c]          ; 02001A68 1c409de5
	ldr      r5, [r1, #4]             ; 02001A6C 045091e5
	sub      r8, r4, r3               ; 02001A70 038044e0
	ldr      lr, [r1, #0xc]           ; 02001A74 0ce091e5
	mul      r7, r5, r8               ; 02001A78 950807e0
	ldr      r4, [sp, #0x18]          ; 02001A7C 18409de5
	ldr      r6, [r1]                 ; 02001A80 006091e5
	sub      ip, r4, r2               ; 02001A84 02c044e0
	ldr      r4, [r1, #8]             ; 02001A88 084091e5
	mul      r8, lr, r8               ; 02001A8C 9e0808e0
	lsl      r5, r5, #0xc             ; 02001A90 0556a0e1
	mla      r1, r6, ip, r7           ; 02001A94 967c21e0
	asr      r7, r5, #0x10            ; 02001A98 4578a0e1
	lsl      lr, lr, #0xc             ; 02001A9C 0ee6a0e1
	mla      ip, r4, ip, r8           ; 02001AA0 948c2ce0
	lsl      r5, r6, #0xc             ; 02001AA4 0656a0e1
	lsl      r6, r7, #0x10            ; 02001AA8 0768a0e1
	asr      r7, lr, #0x10            ; 02001AAC 4e78a0e1
	asr      r5, r5, #0x10            ; 02001AB0 4558a0e1
	lsr      lr, r6, #0x10            ; 02001AB4 26e8a0e1
	lsl      r4, r4, #0xc             ; 02001AB8 0446a0e1
	lsl      r6, r7, #0x10            ; 02001ABC 0768a0e1
	asr      r7, r4, #0x10            ; 02001AC0 4478a0e1
	lsr      r4, r6, #0x10            ; 02001AC4 2648a0e1
	add      r2, r1, r2, lsl #12      ; 02001AC8 022681e0
	add      r3, ip, r3, lsl #12      ; 02001ACC 03368ce0
	lsl      r1, r5, #0x10            ; 02001AD0 0518a0e1
	lsl      r5, lr, #0x10            ; 02001AD4 0e58a0e1
	orr      r5, r5, r1, lsr #16      ; 02001AD8 215885e1
	lsl      r1, r7, #0x10            ; 02001ADC 0718a0e1
	lsl      r4, r4, #0x10            ; 02001AE0 0448a0e1
	str      r5, [r0]                 ; 02001AE4 005080e5
	orr      r1, r4, r1, lsr #16      ; 02001AE8 211884e1
	str      r1, [r0, #4]             ; 02001AEC 041080e5
	asr      r1, r2, #4               ; 02001AF0 4212a0e1
	str      r1, [r0, #8]             ; 02001AF4 081080e5
	asr      r1, r3, #4               ; 02001AF8 4312a0e1
	str      r1, [r0, #0xc]           ; 02001AFC 0c1080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02001B00 f081bde8


Sub_02001B04::
; Leaf function (calls nothing)
; arm at 0x02001B04, 0x84 bytes
; called from 2 known site(s)
	.arm
	ldr      ip, [sp]                 ; 02001B04 00c09de5
	orr      r1, r1, #0x40            ; 02001B08 401081e3
	orr      r2, r1, r2, lsl #8       ; 02001B0C 022481e1
	orr      r1, r3, ip, lsl #8       ; 02001B10 0c1483e1
	orr      r1, r2, r1, lsl #16      ; 02001B14 011882e1
	str      r1, [r0]                 ; 02001B18 001080e5
	bx       lr                       ; 02001B1C 1eff2fe1
	.word    0xE3520000          ; 02001B20
	.word    0xB38110C0          ; 02001B24
	.word    0xB1C010B0          ; 02001B28
	.word    0xB2621000          ; 02001B2C
	.word    0xB1C010B4          ; 02001B30
	.word    0xA3811080          ; 02001B34
	.word    0xA1C010B0          ; 02001B38
	.word    0xA1C020B4          ; 02001B3C
	.word    0xE12FFF1E          ; 02001B40
	.word    0xE1D030B0          ; 02001B44
	.word    0xE3510000          ; 02001B48
	.word    0xE20320C0          ; 02001B4C
	.word    0xAA000006          ; 02001B50
	.word    0xE3520080          ; 02001B54
	.word    0x03C320C0          ; 02001B58
	.word    0x038220C0          ; 02001B5C
	.word    0x01C020B0          ; 02001B60
	.word    0xE2611000          ; 02001B64
	.word    0xE1C010B4          ; 02001B68
	.word    0xE12FFF1E          ; 02001B6C
	.word    0xE35200C0          ; 02001B70
	.word    0x03C320C0          ; 02001B74
	.word    0x03822080          ; 02001B78
	.word    0x01C020B0          ; 02001B7C
	.word    0xE1C010B4          ; 02001B80
	.word    0xE12FFF1E          ; 02001B84


Gx3d_02001B88::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; arm at 0x02001B88, 0x64 bytes, class: gx3d
; calls: Math_02000FD4, Gx3d_02001C38
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02001B88 10402de9
	sub      sp, sp, #0x50            ; 02001B8C 50d04de2
	ldr      ip, [sp, #0x58]          ; 02001B90 58c09de5
	ldr      lr, [sp, #0x5c]          ; 02001B94 5ce09de5
	str      ip, [sp]                 ; 02001B98 00c08de5
	ldr      r4, [sp, #0x68]          ; 02001B9C 68409de5
	ldr      ip, [sp, #0x60]          ; 02001BA0 60c09de5
	str      lr, [sp, #4]             ; 02001BA4 04e08de5
	cmp      r4, #0                   ; 02001BA8 000054e3
	addeq    r4, sp, #0x10            ; 02001BAC 10408d02
	str      ip, [sp, #8]             ; 02001BB0 08c08de5
	str      r4, [sp, #0xc]           ; 02001BB4 0c408de5
	bl       Math_02000FD4            ; 02001BB8 05fdffeb
	ldr      r0, [sp, #0x64]          ; 02001BBC 64009de5
	cmp      r0, #0                   ; 02001BC0 000050e3
	addeq    sp, sp, #0x50            ; 02001BC4 50d08d02
	popeq    {r4, pc}                 ; 02001BC8 1080bd08
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x14]          ; 02001BCC 14109fe5
	mov      r2, #0                   ; 02001BD0 0020a0e3
	mov      r0, r4                   ; 02001BD4 0400a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 02001BD8 002081e5
	bl       Gx3d_02001C38            ; 02001BDC 150000eb
	add      sp, sp, #0x50            ; 02001BE0 50d08de2
	pop      {r4, pc}                 ; 02001BE4 1080bde8
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000440          ; 02001BE8


Gx3d_02001BEC::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; arm at 0x02001BEC, 0x4C bytes, class: gx3d
; calls: Math_02000EC0, Gx3d_02001C54
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02001BEC 38402de9
	sub      sp, sp, #0x30            ; 02001BF0 30d04de2
	ldr      r4, [sp, #0x40]          ; 02001BF4 40409de5
	mov      r5, r3                   ; 02001BF8 0350a0e1
	cmp      r4, #0                   ; 02001BFC 000054e3
	addeq    r4, sp, #0               ; 02001C00 00408d02
	mov      r3, r4                   ; 02001C04 0430a0e1
	bl       Math_02000EC0            ; 02001C08 acfcffeb
	cmp      r5, #0                   ; 02001C0C 000055e3
	addeq    sp, sp, #0x30            ; 02001C10 30d08d02
	popeq    {r3, r4, r5, pc}         ; 02001C14 3880bd08
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x14]          ; 02001C18 14109fe5
	mov      r2, #2                   ; 02001C1C 0220a0e3
	mov      r0, r4                   ; 02001C20 0400a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 02001C24 002081e5
	bl       Gx3d_02001C54            ; 02001C28 090000eb
	add      sp, sp, #0x30            ; 02001C2C 30d08de2
	pop      {r3, r4, r5, pc}         ; 02001C30 3880bde8
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000440          ; 02001C34


Gx3d_02001C38::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Leaf function (calls nothing)
; arm at 0x02001C38, 0x1C bytes, class: gx3d
; called from 1 known site(s)
	.arm
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0xc]           ; 02001C38 0c109fe5
	mov      r2, #0x16                ; 02001C3C 1620a0e3
	; func pointer
	ldr      ip, [pc, #8]             ; 02001C40 08c09fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 02001C44 002081e5
	bx       ip                       ; 02001C48 1cff2fe1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000400          ; 02001C4C
	; func pointer -> Sub_020046A0
	.word    0x020046A0          ; 02001C50


Gx3d_02001C54::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Leaf function (calls nothing)
; arm at 0x02001C54, 0x1C bytes, class: gx3d
; called from 2 known site(s)
	.arm
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0xc]           ; 02001C54 0c109fe5
	mov      r2, #0x17                ; 02001C58 1720a0e3
	; func pointer
	ldr      ip, [pc, #8]             ; 02001C5C 08c09fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 02001C60 002081e5
	bx       ip                       ; 02001C64 1cff2fe1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000400          ; 02001C68
	; func pointer -> Sub_0200467C
	.word    0x0200467C          ; 02001C6C


Gx3d_02001C70::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT); 3D render regs (DISP3DCNT/capture/master bright); Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Contains a loop
; arm at 0x02001C70, 0x104 bytes, class: gx3d
; calls: Gx3d_02001D74, Gx3d_02001D98, Gx3d_02001E30
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02001C70 70402de9
	bl       Gx3d_02001D74            ; 02001C74 3e0000eb
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [pc, #0xd8]          ; 02001C78 d8009fe5
	mov      r1, #0                   ; 02001C7C 0010a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0]                 ; 02001C80 001080e5
.loc_02001C84:
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [r0, #0xfc]          ; 02001C84 fc1090e5
	tst      r1, #0x8000000           ; 02001C88 020311e3
	bne      .loc_02001C84            ; 02001C8C fcffff1a
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	ldr      r4, [pc, #0xc4]          ; 02001C90 c4409fe5
	mov      r5, #0                   ; 02001C94 0050a0e3
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	strh     r5, [r4]                 ; 02001C98 b050c4e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r5, [r0, #0xfc]          ; 02001C9C fc5080e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r5, [r4, #-0x50]         ; 02001CA0 505004e5
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	ldrh     r2, [r4]                 ; 02001CA4 b020d4e1
	ldr      r6, [pc, #0xb0]          ; 02001CA8 b0609fe5
	ldr      r1, [pc, #0xb0]          ; 02001CAC b0109fe5
	orr      r2, r2, #0x2000          ; 02001CB0 022a82e3
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	strh     r2, [r4]                 ; 02001CB4 b020c4e1
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	ldrh     r2, [r4]                 ; 02001CB8 b020d4e1
	orr      r2, r2, #0x1000          ; 02001CBC 012a82e3
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	strh     r2, [r4]                 ; 02001CC0 b020c4e1
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	ldrh     r2, [r4]                 ; 02001CC4 b020d4e1
	and      r2, r2, r6               ; 02001CC8 062002e0
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	strh     r2, [r4]                 ; 02001CCC b020c4e1
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	ldrh     r2, [r4]                 ; 02001CD0 b020d4e1
	bic      r2, r2, #0x3000          ; 02001CD4 032ac2e3
	orr      r2, r2, #0x10            ; 02001CD8 102082e3
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	strh     r2, [r4]                 ; 02001CDC b020c4e1
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	ldrh     r2, [r4]                 ; 02001CE0 b020d4e1
	and      r1, r2, r1               ; 02001CE4 011002e0
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	strh     r1, [r4]                 ; 02001CE8 b010c4e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [r0, #0xfc]          ; 02001CEC fc1090e5
	orr      r1, r1, #0x8000          ; 02001CF0 021981e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0, #0xfc]          ; 02001CF4 fc1080e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [r0, #0xfc]          ; 02001CF8 fc1090e5
	bic      r1, r1, #0xc0000000      ; 02001CFC 0311c1e3
	orr      r1, r1, #0x80000000      ; 02001D00 021181e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0, #0xfc]          ; 02001D04 fc1080e5
	bl       Gx3d_02001D98            ; 02001D08 220000eb
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r5, [r4, #0x2f0]         ; 02001D0C f05284e5
	lsr      r2, r6, #0x11            ; 02001D10 a628a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	add      r1, r4, #0x2f4           ; 02001D14 bd1f84e2
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [pc, #0x48]          ; 02001D18 48009fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	strh     r2, [r1]                 ; 02001D1C b020c1e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	strh     r5, [r0]                 ; 02001D20 b050c0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r5, [r0, #2]             ; 02001D24 025080e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	strh     r5, [r0, #6]             ; 02001D28 b650c0e1
	sub      r1, r4, #0x58            ; 02001D2C 581044e2
	ldrh     r0, [r1]                 ; 02001D30 b000d1e1
	bic      r0, r0, #3               ; 02001D34 0300c0e3
	strh     r0, [r1]                 ; 02001D38 b000c1e1
	bl       Gx3d_02001E30            ; 02001D3C 3b0000eb
	ldr      r1, [pc, #0x24]          ; 02001D40 24109fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [pc, #0x24]          ; 02001D44 24009fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0]                 ; 02001D48 001080e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r5, [r0, #4]             ; 02001D4C 045080e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r5, [r0, #8]             ; 02001D50 085080e5
	pop      {r4, r5, r6, pc}         ; 02001D54 7080bde8
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000504          ; 02001D58
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	.word    0x04000060          ; 02001D5C
	.word    0xFFFFCFFD          ; 02001D60
	.word    0x0000CFFB          ; 02001D64
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000356          ; 02001D68
	.word    0x001F0080          ; 02001D6C
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x040004A4          ; 02001D70


Gx3d_02001D74::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Contains a loop
; arm at 0x02001D74, 0x24 bytes, class: gx3d
; calls: Sub_02001F3C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02001D74 10402de9
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r4, [pc, #0x14]          ; 02001D78 14409fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	mov      r0, r4                   ; 02001D7C 0400a0e1
	bl       Sub_02001F3C             ; 02001D80 6d0000eb
.loc_02001D84:
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [r4, #0x200]         ; 02001D84 000294e5
	tst      r0, #0x8000000           ; 02001D88 020310e3
	bne      .loc_02001D84            ; 02001D8C fcffff1a
	pop      {r4, pc}                 ; 02001D90 1080bde8
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000400          ; 02001D94


Gx3d_02001D98::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Contains a loop
; arm at 0x02001D98, 0x98 bytes, class: gx3d
; calls: Gx3d_02001EE4, Gx3d_02001F10
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02001D98 10402de9
	sub      sp, sp, #8               ; 02001D9C 08d04de2
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x7c]          ; 02001DA0 7c109fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [r1]                 ; 02001DA4 000091e5
	orr      r0, r0, #0x8000          ; 02001DA8 020980e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 02001DAC 000081e5
	add      r4, sp, #4               ; 02001DB0 04408de2
.loc_02001DB4:
	mov      r0, r4                   ; 02001DB4 0400a0e1
	bl       Gx3d_02001EE4            ; 02001DB8 490000eb
	cmp      r0, #0                   ; 02001DBC 000050e3
	bne      .loc_02001DB4            ; 02001DC0 fbffff1a
	add      r4, sp, #0               ; 02001DC4 00408de2
.loc_02001DC8:
	mov      r0, r4                   ; 02001DC8 0400a0e1
	bl       Gx3d_02001F10            ; 02001DCC 4f0000eb
	cmp      r0, #0                   ; 02001DD0 000050e3
	bne      .loc_02001DC8            ; 02001DD4 fbffff1a
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x48]          ; 02001DD8 48109fe5
	mov      r0, #3                   ; 02001DDC 0300a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 02001DE0 000081e5
	mov      r0, #0                   ; 02001DE4 0000a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #0x14]          ; 02001DE8 140081e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 02001DEC 000081e5
	ldr      r0, [sp]                 ; 02001DF0 00009de5
	mov      r2, #0                   ; 02001DF4 0020a0e3
	cmp      r0, #0                   ; 02001DF8 000050e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	strne    r0, [r1, #8]             ; 02001DFC 08008115
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x24]          ; 02001E00 24109fe5
	mov      r0, #2                   ; 02001E04 0200a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 02001E08 002081e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #-0x14]         ; 02001E0C 140001e5
	ldr      r0, [sp, #4]             ; 02001E10 04009de5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #-0xc]          ; 02001E14 0c0001e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 02001E18 002081e5
	add      sp, sp, #8               ; 02001E1C 08d08de2
	pop      {r4, pc}                 ; 02001E20 1080bde8
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000600          ; 02001E24
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000440          ; 02001E28
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000454          ; 02001E2C


Gx3d_02001E30::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Contains a loop
; arm at 0x02001E30, 0xB4 bytes, class: gx3d
; calls: Irq_02007A4C, Memcpy_020077F8, Memset_02007EC4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02001E30 f0402de9
	sub      sp, sp, #0xc             ; 02001E34 0cd04de2
	; ptr 0x021460E4
	ldr      r4, [pc, #0x98]          ; 02001E38 98409fe5
	ldr      r0, [r4]                 ; 02001E3C 000094e5
	cmn      r0, #1                   ; 02001E40 010070e3
	beq      .loc_02001E8C            ; 02001E44 1000000a
	mov      r7, #0                   ; 02001E48 0070a0e3
	str      r7, [sp]                 ; 02001E4C 00708de5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r5, [pc, #0x84]          ; 02001E50 84509fe5
	str      r7, [sp, #4]             ; 02001E54 04708de5
	mov      r6, #1                   ; 02001E58 0160a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	mov      r1, r5                   ; 02001E5C 0510a0e1
	mov      r2, r7                   ; 02001E60 0720a0e1
	str      r6, [sp, #8]             ; 02001E64 08608de5
	mov      r3, #0x10                ; 02001E68 1030a0e3
	bl       Irq_02007A4C             ; 02001E6C f61600eb
	str      r6, [sp]                 ; 02001E70 00608de5
	ldr      r0, [r4]                 ; 02001E74 000094e5
	mov      r2, r7                   ; 02001E78 0720a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	add      r1, r5, #0x30            ; 02001E7C 301085e2
	mov      r3, #0x60                ; 02001E80 6030a0e3
	bl       Memcpy_020077F8          ; 02001E84 5b1600eb
	b        .loc_02001EB4            ; 02001E88 090000ea
.loc_02001E8C:
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r4, [pc, #0x48]          ; 02001E8C 48409fe5
	mov      r5, #0                   ; 02001E90 0050a0e3
	mov      r0, r5                   ; 02001E94 0500a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	mov      r1, r4                   ; 02001E98 0410a0e1
	mov      r2, #0x10                ; 02001E9C 1020a0e3
	bl       Memset_02007EC4          ; 02001EA0 071800eb
	mov      r0, r5                   ; 02001EA4 0500a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	add      r1, r4, #0x30            ; 02001EA8 301084e2
	mov      r2, #0x60                ; 02001EAC 6020a0e3
	bl       Memset_02007EC4          ; 02001EB0 031800eb
.loc_02001EB4:
	mov      r2, #0                   ; 02001EB4 0020a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [pc, #0x20]          ; 02001EB8 20009fe5
	mov      r1, r2                   ; 02001EBC 0210a0e1
.loc_02001EC0:
	add      r2, r2, #1               ; 02001EC0 012082e2
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0]                 ; 02001EC4 001080e5
	cmp      r2, #0x20                ; 02001EC8 200052e3
	blt      .loc_02001EC0            ; 02001ECC fbffffba
	add      sp, sp, #0xc             ; 02001ED0 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02001ED4 f080bde8
	.word    0x021460E4          ; 02001ED8
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000330          ; 02001EDC
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x040004D0          ; 02001EE0


Gx3d_02001EE4::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Leaf function (calls nothing)
; arm at 0x02001EE4, 0x2C bytes, class: gx3d
; called from 1 known site(s)
	.arm
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r2, [pc, #0x20]          ; 02001EE4 20209fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [r2]                 ; 02001EE8 001092e5
	tst      r1, #0x4000              ; 02001EEC 010911e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldreq    r1, [r2]                 ; 02001EF0 00109205
	mvnne    r0, #0                   ; 02001EF4 0000e013
	andeq    r1, r1, #0x1f00          ; 02001EF8 1f1c0102
	lsreq    r1, r1, #8               ; 02001EFC 2114a001
	streq    r1, [r0]                 ; 02001F00 00108005
	moveq    r0, #0                   ; 02001F04 0000a003
	bx       lr                       ; 02001F08 1eff2fe1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000600          ; 02001F0C


Gx3d_02001F10::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Leaf function (calls nothing)
; arm at 0x02001F10, 0x2C bytes, class: gx3d
; called from 1 known site(s)
	.arm
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r2, [pc, #0x20]          ; 02001F10 20209fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [r2]                 ; 02001F14 001092e5
	tst      r1, #0x4000              ; 02001F18 010911e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldreq    r1, [r2]                 ; 02001F1C 00109205
	mvnne    r0, #0                   ; 02001F20 0000e013
	andeq    r1, r1, #0x2000          ; 02001F24 021a0102
	lsreq    r1, r1, #0xd             ; 02001F28 a116a001
	streq    r1, [r0]                 ; 02001F2C 00108005
	moveq    r0, #0                   ; 02001F30 0000a003
	bx       lr                       ; 02001F34 1eff2fe1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000600          ; 02001F38


Sub_02001F3C::
; Leaf function (calls nothing)
; arm at 0x02001F3C, 0x94 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 02001F3C 0010a0e3
	mov      r2, #0                   ; 02001F40 0020a0e3
	mov      r3, #0                   ; 02001F44 0030a0e3
	mov      ip, #0                   ; 02001F48 00c0a0e3
	stm      r0, {r1, r2, r3, ip}     ; 02001F4C 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F50 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F54 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F58 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F5C 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F60 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F64 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F68 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F6C 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F70 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F74 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F78 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F7C 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F80 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F84 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F88 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F8C 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F90 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F94 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F98 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001F9C 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FA0 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FA4 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FA8 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FAC 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FB0 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FB4 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FB8 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FBC 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FC0 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FC4 0e1080e8
	stm      r0, {r1, r2, r3, ip}     ; 02001FC8 0e1080e8
	bx       lr                       ; 02001FCC 1eff2fe1

