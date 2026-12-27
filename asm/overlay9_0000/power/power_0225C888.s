; power/power_0225C888.s  0x0225C888-0x0225E900  (power)
; Power control. Categories are heuristic.

	.text


Power_0225C888::
; Accesses hardware: POSTFLG/POWCNT
; Contains a loop
; arm at 0x0225C888, 0xBB4 bytes, class: power
; calls: Sub_0225D43C, Sub_0225C640, Sub_0225C61C, Sub_0225C4D8, Sub_02254124, Sub_02254F78, Thunk_02256558, Sub_02254C6C ...
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0225C888 f8472de9
	sub      sp, sp, #0x94            ; 0225C88C 94d04de2
	mov      r4, r0                   ; 0225C890 0040a0e1
	ldr      r1, [r4]                 ; 0225C894 001094e5
	ldr      r0, [pc, #0xb88]         ; 0225C898 880b9fe5
	mov      r8, #1                   ; 0225C89C 0180a0e3
	cmp      r1, r0                   ; 0225C8A0 000051e1
	mvn      r5, #0                   ; 0225C8A4 0050e0e3
	mov      r6, #0                   ; 0225C8A8 0060a0e3
	mov      r7, r8                   ; 0225C8AC 0870a0e1
	bne      .loc_0225C8C0            ; 0225C8B0 0200001a
	ldr      r0, [r4, #4]             ; 0225C8B4 040094e5
	tst      r0, #1                   ; 0225C8B8 010010e3
	beq      .loc_0225C8CC            ; 0225C8BC 0200000a
.loc_0225C8C0:
	add      sp, sp, #0x94            ; 0225C8C0 94d08de2
	mov      r0, #0                   ; 0225C8C4 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225C8C8 f887bde8
.loc_0225C8CC:
	ldr      r0, [r4, #0x10]          ; 0225C8CC 100094e5
	cmp      r0, #0                   ; 0225C8D0 000050e3
	subne    r0, r0, #1               ; 0225C8D4 01004012
	strne    r0, [r4, #0x10]          ; 0225C8D8 10008415
	cmpne    r0, #1                   ; 0225C8DC 01005013
	addgt    sp, sp, #0x94            ; 0225C8E0 94d08dc2
	movgt    r0, r7                   ; 0225C8E4 0700a0c1
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225C8E8 f887bdc8
	ldr      r1, [r4, #4]             ; 0225C8EC 041094e5
	tst      r1, #4                   ; 0225C8F0 040011e3
	beq      .loc_0225C904            ; 0225C8F4 0200000a
	mov      r0, r4                   ; 0225C8F8 0400a0e1
	bl       Sub_0225D43C             ; 0225C8FC ce0200eb
	b        .loc_0225D404            ; 0225C900 bf0200ea
.loc_0225C904:
	ldr      r2, [r4, #8]             ; 0225C904 082094e5
	ldr      r3, [r4, #0xc]           ; 0225C908 0c3094e5
	add      r0, r2, #1               ; 0225C90C 010082e2
	str      r0, [r4, #8]             ; 0225C910 080084e5
	ldr      r2, [r3, r2, lsl #2]     ; 0225C914 022193e7
	str      r2, [r4, #0x14]          ; 0225C918 142084e5
	cmp      r2, #0x2a                ; 0225C91C 2a0052e3
	addls    pc, pc, r2, lsl #2       ; 0225C920 02f18f90
	b        .loc_0225D404            ; 0225C924 b60200ea
.loc_0225C928:
	b        .loc_0225CA00            ; 0225C928 340000ea
.loc_0225C92C:
	b        .loc_0225CA50            ; 0225C92C 470000ea
.loc_0225C930:
	b        .loc_0225CB4C            ; 0225C930 850000ea
.loc_0225C934:
	b        .loc_0225CBE0            ; 0225C934 a90000ea
.loc_0225C938:
	b        .loc_0225C9D4            ; 0225C938 250000ea
.loc_0225C93C:
	b        .loc_0225CB64            ; 0225C93C 880000ea
.loc_0225C940:
	b        .loc_0225D404            ; 0225C940 af0200ea
.loc_0225C944:
	b        .loc_0225CBF4            ; 0225C944 aa0000ea
.loc_0225C948:
	b        .loc_0225CC2C            ; 0225C948 b70000ea
.loc_0225C94C:
	b        .loc_0225CBFC            ; 0225C94C aa0000ea
.loc_0225C950:
	b        .loc_0225CC78            ; 0225C950 c80000ea
.loc_0225C954:
	b        .loc_0225CCC0            ; 0225C954 d90000ea
.loc_0225C958:
	b        .loc_0225CCEC            ; 0225C958 e30000ea
.loc_0225C95C:
	b        .loc_0225CD08            ; 0225C95C e90000ea
.loc_0225C960:
	b        .loc_0225CD20            ; 0225C960 ee0000ea
.loc_0225C964:
	b        .loc_0225D0F0            ; 0225C964 e10100ea
.loc_0225C968:
	b        .loc_0225D108            ; 0225C968 e60100ea
.loc_0225C96C:
	b        .loc_0225D0C0            ; 0225C96C d30100ea
.loc_0225C970:
	b        .loc_0225D0D4            ; 0225C970 d70100ea
.loc_0225C974:
	b        .loc_0225D140            ; 0225C974 f10100ea
.loc_0225C978:
	b        .loc_0225D168            ; 0225C978 fa0100ea
.loc_0225C97C:
	b        .loc_0225D17C            ; 0225C97C fe0100ea
.loc_0225C980:
	b        .loc_0225D194            ; 0225C980 030200ea
.loc_0225C984:
	b        .loc_0225D1A0            ; 0225C984 050200ea
.loc_0225C988:
	b        .loc_0225D1B8            ; 0225C988 0a0200ea
.loc_0225C98C:
	b        .loc_0225D1E8            ; 0225C98C 150200ea
.loc_0225C990:
	b        .loc_0225D20C            ; 0225C990 1d0200ea
.loc_0225C994:
	b        .loc_0225D234            ; 0225C994 260200ea
.loc_0225C998:
	b        .loc_0225D23C            ; 0225C998 270200ea
.loc_0225C99C:
	b        .loc_0225D244            ; 0225C99C 280200ea
.loc_0225C9A0:
	b        .loc_0225D258            ; 0225C9A0 2c0200ea
.loc_0225C9A4:
	b        .loc_0225CD98            ; 0225C9A4 fb0000ea
.loc_0225C9A8:
	b        .loc_0225CE8C            ; 0225C9A8 370100ea
.loc_0225C9AC:
	b        .loc_0225CEE8            ; 0225C9AC 4d0100ea
.loc_0225C9B0:
	b        .loc_0225CF78            ; 0225C9B0 700100ea
.loc_0225C9B4:
	b        .loc_0225CF1C            ; 0225C9B4 580100ea
.loc_0225C9B8:
	b        .loc_0225CF54            ; 0225C9B8 650100ea
.loc_0225C9BC:
	b        .loc_0225D088            ; 0225C9BC b10100ea
.loc_0225C9C0:
	b        .loc_0225D0A8            ; 0225C9C0 b80100ea
.loc_0225C9C4:
	b        .loc_0225D2F0            ; 0225C9C4 490200ea
.loc_0225C9C8:
	b        .loc_0225D380            ; 0225C9C8 6c0200ea
.loc_0225C9CC:
	b        .loc_0225D3DC            ; 0225C9CC 820200ea
.loc_0225C9D0:
	b        .loc_0225D2A4            ; 0225C9D0 330200ea
.loc_0225C9D4:
	bl       Sub_0225C640             ; 0225C9D4 19ffffeb
	cmp      r0, #0                   ; 0225C9D8 000050e3
	ldreq    r0, [r4, #4]             ; 0225C9DC 04009405
	orreq    r0, r0, #1               ; 0225C9E0 01008003
	streq    r0, [r4, #4]             ; 0225C9E4 04008405
	beq      .loc_0225D404            ; 0225C9E8 8502000a
	bl       Sub_0225C61C             ; 0225C9EC 0affffeb
	ldr      r0, [r4, #8]             ; 0225C9F0 080094e5
	sub      r0, r0, #1               ; 0225C9F4 010040e2
.loc_0225C9F8:
	str      r0, [r4, #8]             ; 0225C9F8 080084e5
	b        .loc_0225D404            ; 0225C9FC 800200ea
.loc_0225CA00:
	add      r1, r0, #1               ; 0225CA00 011080e2
	str      r1, [r4, #8]             ; 0225CA04 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225CA08 000193e7
	add      r5, r1, #1               ; 0225CA0C 015081e2
	str      r5, [r4, #8]             ; 0225CA10 085084e5
	ldr      r1, [r3, r1, lsl #2]     ; 0225CA14 011193e7
	add      r2, r5, #1               ; 0225CA18 012085e2
	str      r2, [r4, #8]             ; 0225CA1C 082084e5
	ldr      r2, [r3, r5, lsl #2]     ; 0225CA20 052193e7
	str      r0, [sp, #0x6c]          ; 0225CA24 6c008de5
	str      r1, [sp, #0x70]          ; 0225CA28 70108de5
	str      r2, [sp, #0x74]          ; 0225CA2C 74208de5
	tst      r2, #8                   ; 0225CA30 080012e3
	orr      r3, r2, #0x20            ; 0225CA34 203082e3
	beq      .loc_0225CA48            ; 0225CA38 0200000a
	mvn      r2, #0                   ; 0225CA3C 0020e0e3
.loc_0225CA40:
	bl       Sub_0225C4D8             ; 0225CA40 a4feffeb
	b        .loc_0225D404            ; 0225CA44 6e0200ea
.loc_0225CA48:
	mov      r2, #0x78                ; 0225CA48 7820a0e3
	b        .loc_0225CA40            ; 0225CA4C fbffffea
.loc_0225CA50:
	add      r1, r0, #1               ; 0225CA50 011080e2
	str      r1, [r4, #8]             ; 0225CA54 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225CA58 000193e7
	add      r2, r1, #1               ; 0225CA5C 012081e2
	str      r2, [r4, #8]             ; 0225CA60 082084e5
	ldr      r8, [r3, r1, lsl #2]     ; 0225CA64 018193e7
	add      r1, r2, #1               ; 0225CA68 011082e2
	str      r1, [r4, #8]             ; 0225CA6C 081084e5
	ldr      sb, [r3, r2, lsl #2]     ; 0225CA70 029193e7
	add      sl, r1, #1               ; 0225CA74 01a081e2
	str      sl, [r4, #8]             ; 0225CA78 08a084e5
	ldr      r2, [r3, r1, lsl #2]     ; 0225CA7C 012193e7
	add      r1, sl, #1               ; 0225CA80 01108ae2
	str      r1, [r4, #8]             ; 0225CA84 081084e5
	ldr      r1, [r3, sl, lsl #2]     ; 0225CA88 0a1193e7
	str      r0, [sp, #0x6c]          ; 0225CA8C 6c008de5
	str      r8, [sp, #0x70]          ; 0225CA90 70808de5
	str      sb, [sp, #0x74]          ; 0225CA94 74908de5
	str      r2, [sp, #0x78]          ; 0225CA98 78208de5
	str      r1, [sp, #0x7c]          ; 0225CA9C 7c108de5
	tst      sb, #0x40                ; 0225CAA0 400019e3
	bne      .loc_0225CB48            ; 0225CAA4 2700001a
	cmp      r8, #0                   ; 0225CAA8 000058e3
	beq      .loc_0225CB28            ; 0225CAAC 1d00000a
	ldr      r0, [r4, #0x6c]          ; 0225CAB0 6c0094e5
	cmp      r0, r5                   ; 0225CAB4 050050e1
	beq      .loc_0225CAC8            ; 0225CAB8 0200000a
	bl       Sub_02086C78             ; 0225CABC 6da8f8eb
	ldr      r0, [r4, #0x68]          ; 0225CAC0 680094e5
	bl       Sub_020869F4             ; 0225CAC4 caa7f8eb
.loc_0225CAC8:
	ldr      r0, [sp, #0x6c]          ; 0225CAC8 6c009de5
	bl       Sub_020869A0             ; 0225CACC b3a7f8eb
	str      r0, [r4, #0x68]          ; 0225CAD0 680084e5
	mov      ip, #0x100               ; 0225CAD4 01cca0e3
	mov      sl, #0xc0                ; 0225CAD8 c0a0a0e3
	ldr      r5, [pc, #0x948]         ; 0225CADC 48599fe5
	ldr      r1, [pc, #0x948]         ; 0225CAE0 48199fe5
	str      r0, [sp, #0x4c]          ; 0225CAE4 4c008de5
	mov      r3, #0xa                 ; 0225CAE8 0a30a0e3
	mov      r2, #0x1f                ; 0225CAEC 1f20a0e3
	add      r0, sp, #0x4c            ; 0225CAF0 4c008de2
	strh     r6, [sp, #0x50]          ; 0225CAF4 b065cde1
	strh     r6, [sp, #0x52]          ; 0225CAF8 b265cde1
	strh     ip, [sp, #0x54]          ; 0225CAFC b4c5cde1
	strh     sl, [sp, #0x56]          ; 0225CB00 b6a5cde1
	strh     ip, [sp, #0x58]          ; 0225CB04 b8c5cde1
	strh     sl, [sp, #0x5a]          ; 0225CB08 baa5cde1
	str      r5, [sp, #0x5c]          ; 0225CB0C 5c508de5
	str      r6, [sp, #0x60]          ; 0225CB10 60608de5
	strb     r3, [sp, #0x64]          ; 0225CB14 6430cde5
	strb     r2, [sp, #0x68]          ; 0225CB18 6820cde5
	strh     r1, [sp, #0x66]          ; 0225CB1C b616cde1
	bl       Sub_02086A3C             ; 0225CB20 c5a7f8eb
	str      r0, [r4, #0x6c]          ; 0225CB24 6c0084e5
.loc_0225CB28:
	ldr      r1, [sp, #0x78]          ; 0225CB28 78109de5
	ldr      r0, [sp, #0x7c]          ; 0225CB2C 7c009de5
	mov      r2, #0xc8                ; 0225CB30 c820a0e3
	str      r2, [r4, #0x74]          ; 0225CB34 742084e5
	str      r8, [r4, #0x78]          ; 0225CB38 788084e5
	str      sb, [r4, #0x7c]          ; 0225CB3C 7c9084e5
	str      r1, [r4, #0x80]          ; 0225CB40 801084e5
	str      r0, [r4, #0xb4]          ; 0225CB44 b40084e5
.loc_0225CB48:
	b        .loc_0225D158            ; 0225CB48 820100ea
.loc_0225CB4C:
	add      r1, r0, #1               ; 0225CB4C 011080e2
	str      r1, [r4, #8]             ; 0225CB50 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225CB54 000193e7
	str      r0, [sp, #0x6c]          ; 0225CB58 6c008de5
	str      r0, [r4, #0x10]          ; 0225CB5C 100084e5
	b        .loc_0225D404            ; 0225CB60 270200ea
.loc_0225CB64:
	add      r1, r0, #1               ; 0225CB64 011080e2
	str      r1, [r4, #8]             ; 0225CB68 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225CB6C 000193e7
	str      r0, [sp, #0x6c]          ; 0225CB70 6c008de5
	bl       Thunk_0207B370           ; 0225CB74 fd79f8eb
	cmp      r0, #0                   ; 0225CB78 000050e3
	bne      .loc_0225CB8C            ; 0225CB7C 0200001a
	ldr      r0, [r4, #0x70]          ; 0225CB80 700094e5
	cmp      r0, #0                   ; 0225CB84 000050e3
	bne      .loc_0225CBAC            ; 0225CB88 0700001a
.loc_0225CB8C:
	mov      r0, r8                   ; 0225CB8C 0800a0e1
	bl       SoundEffectPlay          ; 0225CB90 8fbdf8eb
	ldr      r1, [r4, #4]             ; 0225CB94 041094e5
	sub      r0, r8, #2               ; 0225CB98 020048e2
	bic      r1, r1, #8               ; 0225CB9C 0810c1e3
	str      r1, [r4, #4]             ; 0225CBA0 041084e5
	str      r0, [r4, #0x70]          ; 0225CBA4 700084e5
	b        .loc_0225D404            ; 0225CBA8 150200ea
.loc_0225CBAC:
	ldr      r1, [r4, #4]             ; 0225CBAC 041094e5
	tst      r1, #8                   ; 0225CBB0 080011e3
	ldreq    r0, [sp, #0x6c]          ; 0225CBB4 6c009d05
	orreq    r1, r1, #8               ; 0225CBB8 08108103
	streq    r0, [r4, #0x70]          ; 0225CBBC 70008405
	ldr      r0, [r4, #0x70]          ; 0225CBC0 700094e5
	streq    r1, [r4, #4]             ; 0225CBC4 04108405
	cmp      r0, #0                   ; 0225CBC8 000050e3
	subgt    r0, r0, #1               ; 0225CBCC 010040c2
	strgt    r0, [r4, #0x70]          ; 0225CBD0 700084c5
	ldr      r0, [r4, #8]             ; 0225CBD4 080094e5
	sub      r0, r0, #2               ; 0225CBD8 020040e2
	b        .loc_0225C9F8            ; 0225CBDC 85ffffea
.loc_0225CBE0:
	bl       Sub_0225C640             ; 0225CBE0 96feffeb
	cmp      r0, #0                   ; 0225CBE4 000050e3
	ldrne    r0, [r4, #8]             ; 0225CBE8 08009415
	subne    r0, r0, #1               ; 0225CBEC 01004012
	b        .loc_0225D3D4            ; 0225CBF0 f70100ea
.loc_0225CBF4:
	bl       Sub_0225C61C             ; 0225CBF4 88feffeb
	b        .loc_0225D404            ; 0225CBF8 010200ea
.loc_0225CBFC:
	; HW: POSTFLG/POWCNT
	ldr      r1, [pc, #0x830]         ; 0225CBFC 30189fe5
	; HW: POSTFLG/POWCNT
	ldrh     r0, [r1]                 ; 0225CC00 b000d1e1
	and      r0, r0, #0x8000          ; 0225CC04 020900e2
	asr      r0, r0, #0xf             ; 0225CC08 c007a0e1
	cmp      r0, #1                   ; 0225CC0C 010050e3
	; HW: POSTFLG/POWCNT
	ldrheq   r0, [r1]                 ; 0225CC10 b000d101
	biceq    r0, r0, #0x8000          ; 0225CC14 0209c003
	; HW: POSTFLG/POWCNT
	strheq   r0, [r1]                 ; 0225CC18 b000c101
	; HW: POSTFLG/POWCNT
	ldrhne   r0, [r1]                 ; 0225CC1C b000d111
	orrne    r0, r0, #0x8000          ; 0225CC20 02098013
	; HW: POSTFLG/POWCNT
	strhne   r0, [r1]                 ; 0225CC24 b000c111
	b        .loc_0225D404            ; 0225CC28 f50100ea
.loc_0225CC2C:
	add      r5, r0, #1               ; 0225CC2C 015080e2
	str      r5, [r4, #8]             ; 0225CC30 085084e5
	ldr      r6, [r3, r0, lsl #2]     ; 0225CC34 006193e7
	add      r2, r5, #1               ; 0225CC38 012085e2
	str      r2, [r4, #8]             ; 0225CC3C 082084e5
	ldr      r5, [r3, r5, lsl #2]     ; 0225CC40 055193e7
	add      r0, r2, #1               ; 0225CC44 010082e2
	str      r0, [r4, #8]             ; 0225CC48 080084e5
	ldr      r2, [r3, r2, lsl #2]     ; 0225CC4C 022193e7
	; HW: POSTFLG/POWCNT
	orr      r0, r1, #4               ; 0225CC50 040081e3
	mov      r1, #0xc8                ; 0225CC54 c810a0e3
	str      r6, [sp, #0x6c]          ; 0225CC58 6c608de5
	str      r5, [sp, #0x70]          ; 0225CC5C 70508de5
	str      r2, [sp, #0x74]          ; 0225CC60 74208de5
	str      r1, [r4, #0x74]          ; 0225CC64 741084e5
	str      r6, [r4, #0x7c]          ; 0225CC68 7c6084e5
	str      r5, [r4, #0x80]          ; 0225CC6C 805084e5
	str      r2, [r4, #0x78]          ; 0225CC70 782084e5
	b        .loc_0225D160            ; 0225CC74 390100ea
.loc_0225CC78:
	; HW: POSTFLG/POWCNT
	add      r1, r0, #1               ; 0225CC78 011080e2
	str      r1, [r4, #8]             ; 0225CC7C 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225CC80 000193e7
	; HW: POSTFLG/POWCNT
	add      r2, r1, #1               ; 0225CC84 012081e2
	str      r2, [r4, #8]             ; 0225CC88 082084e5
	ldr      r1, [r3, r1, lsl #2]     ; 0225CC8C 011193e7
	; HW: POSTFLG/POWCNT
	add      r6, r2, #1               ; 0225CC90 016082e2
	str      r6, [r4, #8]             ; 0225CC94 086084e5
	ldr      r2, [r3, r2, lsl #2]     ; 0225CC98 022193e7
	; HW: POSTFLG/POWCNT
	add      r5, r6, #1               ; 0225CC9C 015086e2
	str      r5, [r4, #8]             ; 0225CCA0 085084e5
	ldr      r3, [r3, r6, lsl #2]     ; 0225CCA4 063193e7
	str      r0, [sp, #0x6c]          ; 0225CCA8 6c008de5
	str      r1, [sp, #0x70]          ; 0225CCAC 70108de5
	str      r2, [sp, #0x74]          ; 0225CCB0 74208de5
	str      r3, [sp, #0x78]          ; 0225CCB4 78308de5
	bl       Sub_02254124             ; 0225CCB8 19ddffeb
	b        .loc_0225CB48            ; 0225CCBC a1ffffea
.loc_0225CCC0:
	add      r1, r0, #1               ; 0225CCC0 011080e2
	str      r1, [r4, #8]             ; 0225CCC4 081084e5
	ldr      r5, [r3, r0, lsl #2]     ; 0225CCC8 005193e7
	mov      r0, r5                   ; 0225CCCC 0500a0e1
	str      r5, [sp, #0x6c]          ; 0225CCD0 6c508de5
	bl       ScriptSub_0208BE60       ; 0225CCD4 61bcf8eb
	cmp      r0, #0                   ; 0225CCD8 000050e3
	beq      .loc_0225D404            ; 0225CCDC c801000a
	mov      r0, r5                   ; 0225CCE0 0500a0e1
	bl       SoundEffectPlay          ; 0225CCE4 3abdf8eb
	b        .loc_0225D404            ; 0225CCE8 c50100ea
.loc_0225CCEC:
	add      r1, r0, #1               ; 0225CCEC 011080e2
	str      r1, [r4, #8]             ; 0225CCF0 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225CCF4 000193e7
	str      r0, [sp, #0x6c]          ; 0225CCF8 6c008de5
	bl       SoundEffectIsPlaying     ; 0225CCFC afbdf8eb
	cmp      r0, #0                   ; 0225CD00 000050e3
	b        .loc_0225D3CC            ; 0225CD04 b00100ea
.loc_0225CD08:
	add      r1, r0, #1               ; 0225CD08 011080e2
	str      r1, [r4, #8]             ; 0225CD0C 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225CD10 000193e7
	str      r0, [sp, #0x6c]          ; 0225CD14 6c008de5
	bl       SoundEffectStop          ; 0225CD18 6fbdf8eb
	b        .loc_0225D404            ; 0225CD1C b80100ea
.loc_0225CD20:
	add      r1, r0, #1               ; 0225CD20 011080e2
	str      r1, [r4, #8]             ; 0225CD24 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225CD28 000193e7
	add      r2, r1, #1               ; 0225CD2C 012081e2
	str      r2, [r4, #8]             ; 0225CD30 082084e5
	ldr      r1, [r3, r1, lsl #2]     ; 0225CD34 011193e7
	add      r6, r2, #1               ; 0225CD38 016082e2
	str      r6, [r4, #8]             ; 0225CD3C 086084e5
	ldr      r2, [r3, r2, lsl #2]     ; 0225CD40 022193e7
	add      r5, r6, #1               ; 0225CD44 015086e2
	str      r5, [r4, #8]             ; 0225CD48 085084e5
	ldr      sb, [r3, r6, lsl #2]     ; 0225CD4C 069193e7
	add      r8, r5, #1               ; 0225CD50 018085e2
	str      r8, [r4, #8]             ; 0225CD54 088084e5
	ldr      r6, [r3, r5, lsl #2]     ; 0225CD58 056193e7
	add      r5, r8, #1               ; 0225CD5C 015088e2
	str      r5, [r4, #8]             ; 0225CD60 085084e5
	ldr      r5, [r3, r8, lsl #2]     ; 0225CD64 085193e7
	mov      r3, #0xf                 ; 0225CD68 0f30a0e3
	str      sb, [sp]                 ; 0225CD6C 00908de5
	str      r6, [sp, #4]             ; 0225CD70 04608de5
	str      r0, [sp, #0x6c]          ; 0225CD74 6c008de5
	str      r1, [sp, #0x70]          ; 0225CD78 70108de5
	str      r2, [sp, #0x74]          ; 0225CD7C 74208de5
	str      sb, [sp, #0x78]          ; 0225CD80 78908de5
	str      r6, [sp, #0x7c]          ; 0225CD84 7c608de5
	str      r5, [sp, #0x80]          ; 0225CD88 80508de5
	str      r5, [sp, #8]             ; 0225CD8C 08508de5
	bl       Sub_02254F78             ; 0225CD90 78e0ffeb
	b        .loc_0225D404            ; 0225CD94 9a0100ea
.loc_0225CD98:
	add      r2, r0, #1               ; 0225CD98 012080e2
	str      r2, [r4, #8]             ; 0225CD9C 082084e5
	ldr      lr, [r3, r0, lsl #2]     ; 0225CDA0 00e193e7
	add      r1, r2, #1               ; 0225CDA4 011082e2
	str      r1, [r4, #8]             ; 0225CDA8 081084e5
	ldr      ip, [r3, r2, lsl #2]     ; 0225CDAC 02c193e7
	add      r0, r1, #1               ; 0225CDB0 010081e2
	str      r0, [r4, #8]             ; 0225CDB4 080084e5
	ldr      sb, [r3, r1, lsl #2]     ; 0225CDB8 019193e7
	add      r1, r0, #1               ; 0225CDBC 011080e2
	str      r1, [r4, #8]             ; 0225CDC0 081084e5
	ldr      r8, [r3, r0, lsl #2]     ; 0225CDC4 008193e7
	add      r0, r1, #1               ; 0225CDC8 010081e2
	str      r0, [r4, #8]             ; 0225CDCC 080084e5
	ldr      r6, [r3, r1, lsl #2]     ; 0225CDD0 016193e7
	add      r1, r0, #1               ; 0225CDD4 011080e2
	str      r1, [r4, #8]             ; 0225CDD8 081084e5
	ldr      r2, [r3, r0, lsl #2]     ; 0225CDDC 002193e7
	add      r0, r1, #1               ; 0225CDE0 010081e2
	str      r0, [r4, #8]             ; 0225CDE4 080084e5
	ldr      r1, [r3, r1, lsl #2]     ; 0225CDE8 011193e7
	add      sl, r0, #1               ; 0225CDEC 01a080e2
	str      sl, [r4, #8]             ; 0225CDF0 08a084e5
	ldr      r3, [r3, r0, lsl #2]     ; 0225CDF4 003193e7
	add      sl, r4, lr, lsl #2       ; 0225CDF8 0ea184e0
	ldr      r0, [sl, #0x20]          ; 0225CDFC 20009ae5
	str      lr, [sp, #0x6c]          ; 0225CE00 6ce08de5
	str      ip, [sp, #0x70]          ; 0225CE04 70c08de5
	str      sb, [sp, #0x74]          ; 0225CE08 74908de5
	str      r8, [sp, #0x78]          ; 0225CE0C 78808de5
	str      r6, [sp, #0x7c]          ; 0225CE10 7c608de5
	str      r2, [sp, #0x80]          ; 0225CE14 80208de5
	str      r1, [sp, #0x84]          ; 0225CE18 84108de5
	str      r3, [sp, #0x88]          ; 0225CE1C 88308de5
	cmp      r0, r5                   ; 0225CE20 050050e1
	beq      .loc_0225CE2C            ; 0225CE24 0000000a
	bl       ObjDestroy               ; 0225CE28 dd9ff8eb
.loc_0225CE2C:
	ldr      ip, [sp, #0x78]          ; 0225CE2C 78c09de5
	ldr      sb, [sp, #0x7c]          ; 0225CE30 7c909de5
	ldr      r8, [sp, #0x74]          ; 0225CE34 74809de5
	ldr      r6, [sp, #0x80]          ; 0225CE38 80609de5
	ldr      r3, [sp, #0x84]          ; 0225CE3C 84309de5
	ldr      r2, [sp, #0x88]          ; 0225CE40 88209de5
	ldr      lr, [pc, #0x5ec]         ; 0225CE44 ece59fe5
	strb     r3, [sp, #0x41]          ; 0225CE48 4130cde5
	ldr      r0, [sp, #0x70]          ; 0225CE4C 70009de5
	ldr      r1, [sp, #0x6c]          ; 0225CE50 6c109de5
	add      r5, sp, #0x28            ; 0225CE54 28508de2
	str      lr, [sp, #0x28]          ; 0225CE58 28e08de5
	str      ip, [sp, #0x2c]          ; 0225CE5C 2cc08de5
	str      sb, [sp, #0x30]          ; 0225CE60 30908de5
	str      r8, [sp, #0x38]          ; 0225CE64 38808de5
	strb     r6, [sp, #0x40]          ; 0225CE68 4060cde5
	and      r2, r2, #0xff            ; 0225CE6C ff2002e2
	mov      r3, #0                   ; 0225CE70 0030a0e3
	str      r5, [sp]                 ; 0225CE74 00508de5
	bl       ObjCreate                ; 0225CE78 cb9ef8eb
	ldr      r1, [sp, #0x6c]          ; 0225CE7C 6c109de5
	add      r1, r4, r1, lsl #2       ; 0225CE80 011184e0
	str      r0, [r1, #0x20]          ; 0225CE84 200081e5
	b        .loc_0225D404            ; 0225CE88 5d0100ea
.loc_0225CE8C:
	add      r1, r0, #1               ; 0225CE8C 011080e2
	str      r1, [r4, #8]             ; 0225CE90 081084e5
	ldr      r8, [r3, r0, lsl #2]     ; 0225CE94 008193e7
	add      r0, r1, #1               ; 0225CE98 010081e2
	str      r0, [r4, #8]             ; 0225CE9C 080084e5
	ldr      r1, [r3, r1, lsl #2]     ; 0225CEA0 011193e7
	add      r6, r0, #1               ; 0225CEA4 016080e2
	str      r6, [r4, #8]             ; 0225CEA8 086084e5
	ldr      r2, [r3, r0, lsl #2]     ; 0225CEAC 002193e7
	add      r0, r6, #1               ; 0225CEB0 010086e2
	str      r0, [r4, #8]             ; 0225CEB4 080084e5
	ldr      r3, [r3, r6, lsl #2]     ; 0225CEB8 063193e7
	add      r0, r4, r8, lsl #2       ; 0225CEBC 080184e0
	str      r8, [r4, #0x5c]          ; 0225CEC0 5c8084e5
	ldr      r0, [r0, #0x20]          ; 0225CEC4 200090e5
	str      r8, [sp, #0x6c]          ; 0225CEC8 6c808de5
	str      r1, [sp, #0x70]          ; 0225CECC 70108de5
	str      r2, [sp, #0x74]          ; 0225CED0 74208de5
	str      r3, [sp, #0x78]          ; 0225CED4 78308de5
	cmp      r0, r5                   ; 0225CED8 050050e1
	beq      .loc_0225D404            ; 0225CEDC 4801000a
	bl       ObjMoveTo                ; 0225CEE0 8da0f8eb
	b        .loc_0225CB48            ; 0225CEE4 17ffffea
.loc_0225CEE8:
	add      r1, r0, #1               ; 0225CEE8 011080e2
	str      r1, [r4, #8]             ; 0225CEEC 081084e5
	ldr      r1, [r3, r0, lsl #2]     ; 0225CEF0 001193e7
	add      r0, r4, r1, lsl #2       ; 0225CEF4 010184e0
	ldr      r0, [r0, #0x20]          ; 0225CEF8 200090e5
	str      r1, [sp, #0x6c]          ; 0225CEFC 6c108de5
	cmp      r0, r5                   ; 0225CF00 050050e1
	beq      .loc_0225D404            ; 0225CF04 3e01000a
	bl       ObjDestroy               ; 0225CF08 a59ff8eb
	ldr      r0, [sp, #0x6c]          ; 0225CF0C 6c009de5
	add      r0, r4, r0, lsl #2       ; 0225CF10 000184e0
	str      r5, [r0, #0x20]          ; 0225CF14 205080e5
	b        .loc_0225D404            ; 0225CF18 390100ea
.loc_0225CF1C:
	add      r1, r0, #1               ; 0225CF1C 011080e2
	str      r1, [r4, #8]             ; 0225CF20 081084e5
	ldr      r2, [r3, r0, lsl #2]     ; 0225CF24 002193e7
	add      r0, r1, #1               ; 0225CF28 010081e2
	str      r0, [r4, #8]             ; 0225CF2C 080084e5
	add      r0, r4, r2, lsl #2       ; 0225CF30 020184e0
	ldr      r1, [r3, r1, lsl #2]     ; 0225CF34 011193e7
	ldr      r0, [r0, #0x20]          ; 0225CF38 200090e5
	str      r2, [sp, #0x6c]          ; 0225CF3C 6c208de5
	str      r1, [sp, #0x70]          ; 0225CF40 70108de5
	cmp      r0, r5                   ; 0225CF44 050050e1
	beq      .loc_0225D404            ; 0225CF48 2d01000a
	bl       ObjSetAnim               ; 0225CF4C eb9ff8eb
	b        .loc_0225D404            ; 0225CF50 2b0100ea
.loc_0225CF54:
	add      r1, r0, #1               ; 0225CF54 011080e2
	str      r1, [r4, #8]             ; 0225CF58 081084e5
	ldr      r1, [r3, r0, lsl #2]     ; 0225CF5C 001193e7
	add      r0, r4, r1, lsl #2       ; 0225CF60 010184e0
	ldr      r0, [r0, #0x20]          ; 0225CF64 200090e5
	str      r1, [sp, #0x6c]          ; 0225CF68 6c108de5
	bl       ObjGetFlags              ; 0225CF6C 59a0f8eb
	tst      r0, #0x40                ; 0225CF70 400010e3
	b        .loc_0225D224            ; 0225CF74 aa0000ea
.loc_0225CF78:
	add      r1, r0, #1               ; 0225CF78 011080e2
	str      r1, [r4, #8]             ; 0225CF7C 081084e5
	ldr      r8, [r3, r0, lsl #2]     ; 0225CF80 008193e7
	add      r0, r1, #1               ; 0225CF84 010081e2
	str      r0, [r4, #8]             ; 0225CF88 080084e5
	ldr      r6, [r3, r1, lsl #2]     ; 0225CF8C 016193e7
	add      r1, r0, #1               ; 0225CF90 011080e2
	str      r1, [r4, #8]             ; 0225CF94 081084e5
	ldr      r2, [r3, r0, lsl #2]     ; 0225CF98 002193e7
	add      r0, r1, #1               ; 0225CF9C 010081e2
	str      r0, [r4, #8]             ; 0225CFA0 080084e5
	ldr      r1, [r3, r1, lsl #2]     ; 0225CFA4 011193e7
	add      ip, r0, #1               ; 0225CFA8 01c080e2
	str      ip, [r4, #8]             ; 0225CFAC 08c084e5
	ldr      sb, [r3, r0, lsl #2]     ; 0225CFB0 009193e7
	add      r0, ip, #1               ; 0225CFB4 01008ce2
	str      r0, [r4, #8]             ; 0225CFB8 080084e5
	ldr      r3, [r3, ip, lsl #2]     ; 0225CFBC 0c3193e7
	add      r0, r4, r8, lsl #2       ; 0225CFC0 080184e0
	str      r8, [r4, #0x5c]          ; 0225CFC4 5c8084e5
	ldr      r0, [r0, #0x20]          ; 0225CFC8 200090e5
	str      r8, [sp, #0x6c]          ; 0225CFCC 6c808de5
	str      r6, [sp, #0x70]          ; 0225CFD0 70608de5
	str      r2, [sp, #0x74]          ; 0225CFD4 74208de5
	str      r1, [sp, #0x78]          ; 0225CFD8 78108de5
	str      sb, [sp, #0x7c]          ; 0225CFDC 7c908de5
	str      r3, [sp, #0x80]          ; 0225CFE0 80308de5
	cmp      r0, r5                   ; 0225CFE4 050050e1
	beq      .loc_0225D404            ; 0225CFE8 0501000a
	add      r1, sp, #0x10            ; 0225CFEC 10108de2
	add      r2, sp, #0x14            ; 0225CFF0 14208de2
	bl       ObjGetPosition           ; 0225CFF4 a69ff8eb
	mov      r5, r6                   ; 0225CFF8 0650a0e1
	ldr      r3, [sp, #0x74]          ; 0225CFFC 74309de5
	ldr      r2, [sp, #0x78]          ; 0225D000 78209de5
	ldr      r6, [sp, #0x80]          ; 0225D004 80609de5
	mov      r8, sb                   ; 0225D008 0980a0e1
	str      r5, [sp, #0x18]          ; 0225D00C 18508de5
	str      r3, [sp, #0x1c]          ; 0225D010 1c308de5
	str      r2, [sp, #0x20]          ; 0225D014 20208de5
	str      r8, [sp, #0x24]          ; 0225D018 24808de5
	cmp      r6, #0                   ; 0225D01C 000056e3
	bge      .loc_0225D054            ; 0225D020 0b0000aa
	ldr      r1, [sp, #0x10]          ; 0225D024 10109de5
	ldr      r0, [sp, #0x14]          ; 0225D028 14009de5
	add      r5, r5, r1               ; 0225D02C 015085e0
	add      r3, r3, r0               ; 0225D030 003083e0
	add      r2, r2, r1               ; 0225D034 012082e0
	add      r1, r8, r0               ; 0225D038 001088e0
	rsb      r0, r6, #0               ; 0225D03C 000066e2
	str      r5, [sp, #0x18]          ; 0225D040 18508de5
	str      r3, [sp, #0x1c]          ; 0225D044 1c308de5
	str      r2, [sp, #0x20]          ; 0225D048 20208de5
	str      r1, [sp, #0x24]          ; 0225D04C 24108de5
	str      r0, [sp, #0x80]          ; 0225D050 80008de5
.loc_0225D054:
	add      r0, r4, #0x2c            ; 0225D054 2c0084e2
	sub      r8, sp, #0xc             ; 0225D058 0c804de2
	add      r6, sp, #0x10            ; 0225D05C 10608de2
	str      r0, [sp, #0xc]           ; 0225D060 0c008de5
	mov      r5, r8                   ; 0225D064 0850a0e1
	ldm      r6!, {r0, r1, r2, r3}    ; 0225D068 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225D06C 0f00a5e8
	ldm      r6, {r0, r1}             ; 0225D070 030096e8
	stm      r5, {r0, r1}             ; 0225D074 030085e8
	ldr      r0, [sp, #0x80]          ; 0225D078 80009de5
	ldm      r8, {r1, r2, r3}         ; 0225D07C 0e0098e8
	bl       CurveInit                ; 0225D080 2aeaf8eb
	b        .loc_0225CB48            ; 0225D084 affeffea
.loc_0225D088:
	mov      r0, #0                   ; 0225D088 0000a0e3
	mov      r5, #3                   ; 0225D08C 0350a0e3
	mov      r1, r0                   ; 0225D090 0010a0e1
	mov      r2, #1                   ; 0225D094 0120a0e3
	mov      r3, #2                   ; 0225D098 0230a0e3
.loc_0225D09C:
	str      r5, [sp]                 ; 0225D09C 00508de5
	bl       BgSetPriorities          ; 0225D0A0 fc8af8eb
	b        .loc_0225D404            ; 0225D0A4 d60000ea
.loc_0225D0A8:
	mov      r0, #0                   ; 0225D0A8 0000a0e3
	mov      r5, #3                   ; 0225D0AC 0350a0e3
	mov      r3, r0                   ; 0225D0B0 0030a0e1
	mov      r1, #1                   ; 0225D0B4 0110a0e3
	mov      r2, #2                   ; 0225D0B8 0220a0e3
	b        .loc_0225D09C            ; 0225D0BC f6ffffea
.loc_0225D0C0:
	bl       Thunk_02256558           ; 0225D0C0 24e5ffeb
	ldr      r1, [r0, #0x1c]          ; 0225D0C4 1c1090e5
	orr      r1, r1, #0x20            ; 0225D0C8 201081e3
	str      r1, [r0, #0x1c]          ; 0225D0CC 1c1080e5
	b        .loc_0225D404            ; 0225D0D0 cb0000ea
.loc_0225D0D4:
	bl       Thunk_02256558           ; 0225D0D4 1fe5ffeb
	ldr      r0, [r0, #0x1c]          ; 0225D0D8 1c0090e5
	tst      r0, #0x20                ; 0225D0DC 200010e3
	ldreq    r0, [r4, #4]             ; 0225D0E0 04009405
	orreq    r0, r0, #1               ; 0225D0E4 01008003
	streq    r0, [r4, #4]             ; 0225D0E8 04008405
	b        .loc_0225D404            ; 0225D0EC c40000ea
.loc_0225D0F0:
	add      r1, r0, #1               ; 0225D0F0 011080e2
	str      r1, [r4, #8]             ; 0225D0F4 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225D0F8 000193e7
	str      r0, [sp, #0x6c]          ; 0225D0FC 6c008de5
	blx      r0                       ; 0225D100 30ff2fe1
	b        .loc_0225D404            ; 0225D104 be0000ea
.loc_0225D108:
	add      r2, r0, #1               ; 0225D108 012080e2
	str      r2, [r4, #8]             ; 0225D10C 082084e5
	ldr      r1, [r3, r0, lsl #2]     ; 0225D110 001193e7
	add      r0, r2, #1               ; 0225D114 010082e2
	str      r0, [r4, #8]             ; 0225D118 080084e5
	ldr      r0, [r3, r2, lsl #2]     ; 0225D11C 020193e7
	str      r1, [sp, #0x6c]          ; 0225D120 6c108de5
	str      r0, [sp, #0x70]          ; 0225D124 70008de5
	blx      r1                       ; 0225D128 31ff2fe1
	ldr      r1, [sp, #0x70]          ; 0225D12C 70109de5
	cmp      r1, r0                   ; 0225D130 000051e1
	ldrne    r0, [r4, #8]             ; 0225D134 08009415
	subne    r0, r0, #3               ; 0225D138 03004012
	b        .loc_0225D3D4            ; 0225D13C a40000ea
.loc_0225D140:
	bl       Sub_02254C6C             ; 0225D140 c9deffeb
	tst      r0, #1                   ; 0225D144 010010e3
	beq      .loc_0225D404            ; 0225D148 ad00000a
	bl       Sub_02256624             ; 0225D14C 34e5ffeb
	mov      r0, #0                   ; 0225D150 0000a0e3
.loc_0225D154:
	bl       Sub_02254BC4             ; 0225D154 9adeffeb
.loc_0225D158:
	ldr      r0, [r4, #4]             ; 0225D158 040094e5
	orr      r0, r0, #4               ; 0225D15C 040080e3
.loc_0225D160:
	str      r0, [r4, #4]             ; 0225D160 040084e5
	b        .loc_0225D404            ; 0225D164 a60000ea
.loc_0225D168:
	bl       Sub_02254C6C             ; 0225D168 bfdeffeb
	tst      r0, #1                   ; 0225D16C 010010e3
	bne      .loc_0225D404            ; 0225D170 a300001a
	mov      r0, #1                   ; 0225D174 0100a0e3
	b        .loc_0225D154            ; 0225D178 f5ffffea
.loc_0225D17C:
	add      r1, r0, #1               ; 0225D17C 011080e2
	str      r1, [r4, #8]             ; 0225D180 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225D184 000193e7
	str      r0, [sp, #0x6c]          ; 0225D188 6c008de5
	bl       MusicPlay                ; 0225D18C 93bbf8eb
	b        .loc_0225D404            ; 0225D190 9b0000ea
.loc_0225D194:
	mvn      r0, #0                   ; 0225D194 0000e0e3
	bl       MusicStop                ; 0225D198 ccbbf8eb
	b        .loc_0225D404            ; 0225D19C 980000ea
.loc_0225D1A0:
	add      r1, r0, #1               ; 0225D1A0 011080e2
	str      r1, [r4, #8]             ; 0225D1A4 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225D1A8 000193e7
	str      r0, [sp, #0x6c]          ; 0225D1AC 6c008de5
	bl       MusicSetVolume           ; 0225D1B0 a0bcf8eb
	b        .loc_0225D404            ; 0225D1B4 920000ea
.loc_0225D1B8:
	add      r2, r0, #1               ; 0225D1B8 012080e2
	str      r2, [r4, #8]             ; 0225D1BC 082084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225D1C0 000193e7
	add      r1, r2, #1               ; 0225D1C4 011082e2
	str      r1, [r4, #8]             ; 0225D1C8 081084e5
	ldr      r3, [r3, r2, lsl #2]     ; 0225D1CC 023193e7
	mov      r1, #0                   ; 0225D1D0 0010a0e3
	mov      r2, r1                   ; 0225D1D4 0120a0e1
.loc_0225D1D8:
	str      r0, [sp, #0x6c]          ; 0225D1D8 6c008de5
	str      r3, [sp, #0x70]          ; 0225D1DC 70308de5
	bl       ScreenEffectStart        ; 0225D1E0 8171f8eb
	b        .loc_0225D404            ; 0225D1E4 860000ea
.loc_0225D1E8:
	add      r2, r0, #1               ; 0225D1E8 012080e2
	str      r2, [r4, #8]             ; 0225D1EC 082084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225D1F0 000193e7
	add      r1, r2, #1               ; 0225D1F4 011082e2
	str      r1, [r4, #8]             ; 0225D1F8 081084e5
	ldr      r3, [r3, r2, lsl #2]     ; 0225D1FC 023193e7
	mov      r1, #1                   ; 0225D200 0110a0e3
	mov      r2, #0                   ; 0225D204 0020a0e3
	b        .loc_0225D1D8            ; 0225D208 f2ffffea
.loc_0225D20C:
	add      r1, r0, #1               ; 0225D20C 011080e2
	str      r1, [r4, #8]             ; 0225D210 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225D214 000193e7
	str      r0, [sp, #0x6c]          ; 0225D218 6c008de5
	bl       ScreenEffectIsIdle       ; 0225D21C bf71f8eb
	cmp      r0, #0                   ; 0225D220 000050e3
.loc_0225D224:
	ldreq    r0, [r4, #8]             ; 0225D224 08009405
	subeq    r0, r0, #2               ; 0225D228 02004002
	streq    r0, [r4, #8]             ; 0225D22C 08008405
	b        .loc_0225D404            ; 0225D230 730000ea
.loc_0225D234:
	bl       Sub_02256624             ; 0225D234 fae4ffeb
	b        .loc_0225D404            ; 0225D238 710000ea
.loc_0225D23C:
	bl       Sub_022565C8             ; 0225D23C e1e4ffeb
	b        .loc_0225D404            ; 0225D240 6f0000ea
.loc_0225D244:
	add      r1, r0, #1               ; 0225D244 011080e2
	str      r1, [r4, #8]             ; 0225D248 081084e5
	ldr      r0, [r3, r0, lsl #2]     ; 0225D24C 000193e7
	str      r0, [sp, #0x6c]          ; 0225D250 6c008de5
	b        .loc_0225D298            ; 0225D254 0f0000ea
.loc_0225D258:
	add      r1, r0, #1               ; 0225D258 011080e2
	str      r1, [r4, #8]             ; 0225D25C 081084e5
	ldr      r5, [r3, r0, lsl #2]     ; 0225D260 005193e7
	add      r2, r1, #1               ; 0225D264 012081e2
	str      r2, [r4, #8]             ; 0225D268 082084e5
	ldr      r1, [r3, r1, lsl #2]     ; 0225D26C 011193e7
	add      r0, r2, #1               ; 0225D270 010082e2
	str      r0, [r4, #8]             ; 0225D274 080084e5
	ldr      r0, [r3, r2, lsl #2]     ; 0225D278 020193e7
	str      r1, [sp, #0x70]          ; 0225D27C 70108de5
	str      r5, [sp, #0x6c]          ; 0225D280 6c508de5
	str      r0, [sp, #0x74]          ; 0225D284 74008de5
	blx      r5                       ; 0225D288 35ff2fe1
	cmp      r0, #0                   ; 0225D28C 000050e3
	ldrne    r0, [sp, #0x70]          ; 0225D290 70009d15
	ldreq    r0, [sp, #0x74]          ; 0225D294 74009d05
.loc_0225D298:
	str      r0, [r4, #0xc]           ; 0225D298 0c0084e5
	str      r6, [r4, #8]             ; 0225D29C 086084e5
	b        .loc_0225D404            ; 0225D2A0 570000ea
.loc_0225D2A4:
	add      r1, r0, #1               ; 0225D2A4 011080e2
	str      r1, [r4, #8]             ; 0225D2A8 081084e5
	ldr      r5, [r3, r0, lsl #2]     ; 0225D2AC 005193e7
	add      r2, r1, #1               ; 0225D2B0 012081e2
	str      r2, [r4, #8]             ; 0225D2B4 082084e5
	ldr      r1, [r3, r1, lsl #2]     ; 0225D2B8 011193e7
	add      r0, r2, #1               ; 0225D2BC 010082e2
	str      r0, [r4, #8]             ; 0225D2C0 080084e5
	ldr      r0, [r3, r2, lsl #2]     ; 0225D2C4 020193e7
	str      r1, [sp, #0x70]          ; 0225D2C8 70108de5
	str      r5, [sp, #0x6c]          ; 0225D2CC 6c508de5
	str      r0, [sp, #0x74]          ; 0225D2D0 74008de5
	blx      r5                       ; 0225D2D4 35ff2fe1
	ldr      r1, [sp, #0x70]          ; 0225D2D8 70109de5
	cmp      r1, r0                   ; 0225D2DC 000051e1
	ldreq    r0, [sp, #0x74]          ; 0225D2E0 74009d05
	streq    r6, [r4, #8]             ; 0225D2E4 08608405
	streq    r0, [r4, #0xc]           ; 0225D2E8 0c008405
	b        .loc_0225D404            ; 0225D2EC 440000ea
.loc_0225D2F0:
	mov      r5, #0                   ; 0225D2F0 0050a0e3
	add      r0, sp, #0x6c            ; 0225D2F4 6c008de2
.loc_0225D2F8:
	ldr      r1, [r4, #8]             ; 0225D2F8 081094e5
	add      r2, r1, #1               ; 0225D2FC 012081e2
	mov      r3, r1                   ; 0225D300 0130a0e1
	ldr      r1, [r4, #0xc]           ; 0225D304 0c1094e5
	str      r2, [r4, #8]             ; 0225D308 082084e5
	ldr      r1, [r1, r3, lsl #2]     ; 0225D30C 031191e7
	str      r1, [r0, r5, lsl #2]     ; 0225D310 051180e7
	add      r5, r5, #1               ; 0225D314 015085e2
	cmp      r5, #8                   ; 0225D318 080055e3
	blt      .loc_0225D2F8            ; 0225D31C f5ffffba
	ldr      r0, [sp, #0x6c]          ; 0225D320 6c009de5
	ldr      r1, [sp, #0x78]          ; 0225D324 78109de5
	cmp      r0, #1                   ; 0225D328 010050e3
	ldreq    r0, [sp, #0x88]          ; 0225D32C 88009d05
	lsl      r3, r1, #0x10            ; 0225D330 0138a0e1
	orreq    r0, r0, #2               ; 0225D334 02008003
	streq    r0, [sp, #0x88]          ; 0225D338 88008d05
	ldr      r0, [sp, #0x7c]          ; 0225D33C 7c009de5
	ldr      r5, [sp, #0x84]          ; 0225D340 84509de5
	lsl      r0, r0, #0x10            ; 0225D344 0008a0e1
	lsr      r2, r0, #0x10            ; 0225D348 2028a0e1
	str      r2, [sp]                 ; 0225D34C 00208de5
	ldr      r0, [sp, #0x80]          ; 0225D350 80009de5
	ldr      r1, [sp, #0x70]          ; 0225D354 70109de5
	str      r0, [sp, #4]             ; 0225D358 04008de5
	ldr      r0, [sp, #0x88]          ; 0225D35C 88009de5
	ldr      r2, [sp, #0x74]          ; 0225D360 74209de5
	lsr      r3, r3, #0x10            ; 0225D364 2338a0e1
	str      r5, [sp, #8]             ; 0225D368 08508de5
	bl       PaletteFlashStart        ; 0225D36C d3b6f8eb
	ldr      r1, [sp, #0x6c]          ; 0225D370 6c109de5
	add      r1, r4, r1, lsl #2       ; 0225D374 011184e0
	str      r0, [r1, #0x60]          ; 0225D378 600081e5
	b        .loc_0225D404            ; 0225D37C 200000ea
.loc_0225D380:
	add      r1, r0, #1               ; 0225D380 011080e2
	str      r1, [r4, #8]             ; 0225D384 081084e5
	ldr      r1, [r3, r0, lsl #2]     ; 0225D388 001193e7
	add      r0, r4, r1, lsl #2       ; 0225D38C 010184e0
	ldr      r0, [r0, #0x60]          ; 0225D390 600090e5
	str      r1, [sp, #0x6c]          ; 0225D394 6c108de5
	cmp      r0, #0                   ; 0225D398 000050e3
	beq      .loc_0225D404            ; 0225D39C 1800000a
	bl       Sub_0208AF98             ; 0225D3A0 fcb6f8eb
	cmp      r0, #0                   ; 0225D3A4 000050e3
	bne      .loc_0225D404            ; 0225D3A8 1500001a
	ldr      r0, [sp, #0x6c]          ; 0225D3AC 6c009de5
	add      r0, r4, r0, lsl #2       ; 0225D3B0 000184e0
	ldr      r0, [r0, #0x60]          ; 0225D3B4 600090e5
	bl       PaletteAnimIsRunning     ; 0225D3B8 e3b6f8eb
	cmp      r0, #0                   ; 0225D3BC 000050e3
	ldreq    r0, [sp, #0x6c]          ; 0225D3C0 6c009d05
	addeq    r0, r4, r0, lsl #2       ; 0225D3C4 00018400
	streq    r6, [r0, #0x60]          ; 0225D3C8 60608005
.loc_0225D3CC:
	ldrne    r0, [r4, #8]             ; 0225D3CC 08009415
	subne    r0, r0, #2               ; 0225D3D0 02004012
.loc_0225D3D4:
	strne    r0, [r4, #8]             ; 0225D3D4 08008415
	b        .loc_0225D404            ; 0225D3D8 090000ea
.loc_0225D3DC:
	add      r1, r0, #1               ; 0225D3DC 011080e2
	str      r1, [r4, #8]             ; 0225D3E0 081084e5
	ldr      r1, [r3, r0, lsl #2]     ; 0225D3E4 001193e7
	add      r0, r4, r1, lsl #2       ; 0225D3E8 010184e0
	ldr      r0, [r0, #0x60]          ; 0225D3EC 600090e5
	str      r1, [sp, #0x6c]          ; 0225D3F0 6c108de5
	cmp      r0, #0                   ; 0225D3F4 000050e3
	beq      .loc_0225D404            ; 0225D3F8 0100000a
	mov      r1, #0                   ; 0225D3FC 0010a0e3
	bl       Sub_0208AF64             ; 0225D400 d7b6f8eb
.loc_0225D404:
	ldr      r0, [r4, #4]             ; 0225D404 040094e5
	tst      r0, #1                   ; 0225D408 010010e3
	beq      .loc_0225D41C            ; 0225D40C 0200000a
	mov      r0, r4                   ; 0225D410 0400a0e1
	bl       Sub_0225DE4C             ; 0225D414 8c0200eb
	mov      r7, #0                   ; 0225D418 0070a0e3
.loc_0225D41C:
	mov      r0, r7                   ; 0225D41C 0700a0e1
	add      sp, sp, #0x94            ; 0225D420 94d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0225D424 f887bde8
	.word    0x52535054          ; 0225D428
	.word    0x000003E7          ; 0225D42C
	.word    0x00007FFF          ; 0225D430
	; HW: POSTFLG/POWCNT
	.word    0x04000304          ; 0225D434
	.word    0x00020065          ; 0225D438


Sub_0225D43C::
; General logic (not yet identified)
; arm at 0x0225D43C, 0xA10 bytes
; calls: Sub_02254C18, Sub_0225E900, Sub_02254670, Sub_0225EB0C, Sub_0225EB4C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0225D43C f0432de9
	sub      sp, sp, #0x34            ; 0225D440 34d04de2
	mov      r4, r0                   ; 0225D444 0040a0e1
	ldr      r0, [r4, #0x14]          ; 0225D448 140094e5
	mov      r6, #3                   ; 0225D44C 0360a0e3
	cmp      r0, #0x13                ; 0225D450 130050e3
	mov      sb, #0                   ; 0225D454 0090a0e3
	mov      r8, #1                   ; 0225D458 0180a0e3
	bgt      .loc_0225D4A8            ; 0225D45C 110000ca
	cmp      r0, #0x13                ; 0225D460 130050e3
	bge      .loc_0225D4D4            ; 0225D464 1a0000aa
	cmp      r0, #1                   ; 0225D468 010050e3
	bgt      .loc_0225D47C            ; 0225D46C 020000ca
	beq      .loc_0225D908            ; 0225D470 2401000a
	add      sp, sp, #0x34            ; 0225D474 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D478 f083bde8
.loc_0225D47C:
	cmp      r0, #0xa                 ; 0225D47C 0a0050e3
	addgt    sp, sp, #0x34            ; 0225D480 34d08dc2
	popgt    {r4, r5, r6, r7, r8, sb, pc} ; 0225D484 f083bdc8
	cmp      r0, #8                   ; 0225D488 080050e3
	addlt    sp, sp, #0x34            ; 0225D48C 34d08db2
	poplt    {r4, r5, r6, r7, r8, sb, pc} ; 0225D490 f083bdb8
	beq      .loc_0225D560            ; 0225D494 3100000a
	cmp      r0, #0xa                 ; 0225D498 0a0050e3
	beq      .loc_0225D544            ; 0225D49C 2800000a
	add      sp, sp, #0x34            ; 0225D4A0 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D4A4 f083bde8
.loc_0225D4A8:
	cmp      r0, #0x20                ; 0225D4A8 200050e3
	bgt      .loc_0225D4C4            ; 0225D4AC 040000ca
	bge      .loc_0225DDA4            ; 0225D4B0 3b0200aa
	cmp      r0, #0x14                ; 0225D4B4 140050e3
	beq      .loc_0225D50C            ; 0225D4B8 1300000a
	add      sp, sp, #0x34            ; 0225D4BC 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D4C0 f083bde8
.loc_0225D4C4:
	cmp      r0, #0x22                ; 0225D4C4 220050e3
	beq      .loc_0225DDDC            ; 0225D4C8 4302000a
	add      sp, sp, #0x34            ; 0225D4CC 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D4D0 f083bde8
.loc_0225D4D4:
	bl       Sub_02254C18             ; 0225D4D4 cfddffeb
	cmp      r0, #3                   ; 0225D4D8 030050e3
	addne    sp, sp, #0x34            ; 0225D4DC 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0225D4E0 f083bd18
	bl       Sub_0225E900             ; 0225D4E4 050500eb
	tst      r0, #0x100               ; 0225D4E8 010c10e3
	beq      .loc_0225D4F8            ; 0225D4EC 0100000a
	mov      r0, #0xe7                ; 0225D4F0 e700a0e3
	bl       SoundEffectPlay          ; 0225D4F4 36bbf8eb
.loc_0225D4F8:
	ldr      r0, [r4, #4]             ; 0225D4F8 040094e5
	add      sp, sp, #0x34            ; 0225D4FC 34d08de2
	bic      r0, r0, #4               ; 0225D500 0400c0e3
	str      r0, [r4, #4]             ; 0225D504 040084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D508 f083bde8
.loc_0225D50C:
	bl       Sub_02254C18             ; 0225D50C c1ddffeb
	cmp      r0, #3                   ; 0225D510 030050e3
	addne    sp, sp, #0x34            ; 0225D514 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0225D518 f083bd18
	bl       Sub_0225E900             ; 0225D51C f70400eb
	tst      r0, #0x100               ; 0225D520 010c10e3
	beq      .loc_0225D530            ; 0225D524 0100000a
	mov      r0, #0xe7                ; 0225D528 e700a0e3
	bl       SoundEffectStop          ; 0225D52C 6abbf8eb
.loc_0225D530:
	ldr      r0, [r4, #4]             ; 0225D530 040094e5
	add      sp, sp, #0x34            ; 0225D534 34d08de2
	bic      r0, r0, #4               ; 0225D538 0400c0e3
	str      r0, [r4, #4]             ; 0225D53C 040084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D540 f083bde8
.loc_0225D544:
	bl       Sub_02254670             ; 0225D544 49dcffeb
	cmp      r0, #0                   ; 0225D548 000050e3
	ldrne    r0, [r4, #4]             ; 0225D54C 04009415
	add      sp, sp, #0x34            ; 0225D550 34d08de2
	bicne    r0, r0, #4               ; 0225D554 0400c013
	strne    r0, [r4, #4]             ; 0225D558 04008415
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D55C f083bde8
.loc_0225D560:
	ldr      r0, [r4, #0x74]          ; 0225D560 740094e5
	cmp      r0, #0x190               ; 0225D564 190e50e3
	bgt      .loc_0225D59C            ; 0225D568 0b0000ca
	bge      .loc_0225D6E8            ; 0225D56C 5d0000aa
	cmp      r0, #0xc9                ; 0225D570 c90050e3
	addgt    sp, sp, #0x34            ; 0225D574 34d08dc2
	popgt    {r4, r5, r6, r7, r8, sb, pc} ; 0225D578 f083bdc8
	cmp      r0, #0xc8                ; 0225D57C c80050e3
	addlt    sp, sp, #0x34            ; 0225D580 34d08db2
	poplt    {r4, r5, r6, r7, r8, sb, pc} ; 0225D584 f083bdb8
	beq      .loc_0225D5C4            ; 0225D588 0d00000a
	cmp      r0, #0xc9                ; 0225D58C c90050e3
	beq      .loc_0225D6A4            ; 0225D590 4300000a
	add      sp, sp, #0x34            ; 0225D594 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D598 f083bde8
.loc_0225D59C:
	cmp      r0, #0x258               ; 0225D59C 960f50e3
	bgt      .loc_0225D5B0            ; 0225D5A0 020000ca
	beq      .loc_0225D820            ; 0225D5A4 9d00000a
	add      sp, sp, #0x34            ; 0225D5A8 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D5AC f083bde8
.loc_0225D5B0:
	ldr      r5, [pc, #0x85c]         ; 0225D5B0 5c589fe5
	cmp      r0, r5                   ; 0225D5B4 050050e1
	beq      .loc_0225D888            ; 0225D5B8 b200000a
	add      sp, sp, #0x34            ; 0225D5BC 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D5C0 f083bde8
.loc_0225D5C4:
	mov      r7, #2                   ; 0225D5C4 0270a0e3
	mov      r0, sb                   ; 0225D5C8 0900a0e1
	mov      r1, sb                   ; 0225D5CC 0910a0e1
	mov      r2, r8                   ; 0225D5D0 0820a0e1
	mov      r3, r7                   ; 0225D5D4 0730a0e1
	str      r6, [sp]                 ; 0225D5D8 00608de5
	bl       BgSetPriorities          ; 0225D5DC ad89f8eb
	mov      r6, #0x65                ; 0225D5E0 6560a0e3
	mov      r1, #0x80                ; 0225D5E4 8010a0e3
	mov      r0, #0x128               ; 0225D5E8 4a0fa0e3
	str      r1, [sp, #0x14]          ; 0225D5EC 14108de5
	add      r5, sp, #0x10            ; 0225D5F0 10508de2
	str      r6, [sp, #0x10]          ; 0225D5F4 10608de5
	str      sb, [sp, #0x20]          ; 0225D5F8 20908de5
	str      r0, [sp, #0x18]          ; 0225D5FC 18008de5
	strb     r8, [sp, #0x28]          ; 0225D600 2880cde5
	strb     sb, [sp, #0x29]          ; 0225D604 2990cde5
	str      r5, [sp]                 ; 0225D608 00508de5
	ldr      r0, [r4, #0x7c]          ; 0225D60C 7c0094e5
	mov      r1, r7                   ; 0225D610 0710a0e1
	mov      r2, sb                   ; 0225D614 0920a0e1
	mov      r3, sb                   ; 0225D618 0930a0e1
	bl       ObjCreate                ; 0225D61C e29cf8eb
	str      r0, [r4, #0x18]          ; 0225D620 180084e5
	rsb      r0, r6, #0x4c0           ; 0225D624 130d66e2
	mov      r2, #0x40                ; 0225D628 4020a0e3
	str      r2, [sp, #0x14]          ; 0225D62C 14208de5
	str      r8, [sp, #0x20]          ; 0225D630 20808de5
	str      r6, [sp, #0x10]          ; 0225D634 10608de5
	str      r0, [sp, #0x18]          ; 0225D638 18008de5
	strb     sb, [sp, #0x28]          ; 0225D63C 2890cde5
	strb     sb, [sp, #0x29]          ; 0225D640 2990cde5
	str      r5, [sp]                 ; 0225D644 00508de5
	ldr      r0, [r4, #0x7c]          ; 0225D648 7c0094e5
	mov      r1, r7                   ; 0225D64C 0710a0e1
	mov      r2, sb                   ; 0225D650 0920a0e1
	mov      r3, sb                   ; 0225D654 0930a0e1
	bl       ObjCreate                ; 0225D658 d39cf8eb
	sub      r7, sp, #0xc             ; 0225D65C 0c704de2
	str      r0, [r4, #0x1c]          ; 0225D660 1c0084e5
	add      r0, r4, #0x84            ; 0225D664 840084e2
	; ptr 0x02262758
	ldr      r6, [pc, #0x7a8]         ; 0225D668 a8679fe5
	str      r0, [sp, #0xc]           ; 0225D66C 0c008de5
	mov      r5, r7                   ; 0225D670 0750a0e1
	ldm      r6!, {r0, r1, r2, r3}    ; 0225D674 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225D678 0f00a5e8
	ldm      r6, {r0, r1}             ; 0225D67C 030096e8
	stm      r5, {r0, r1}             ; 0225D680 030085e8
	mov      r0, #0x20                ; 0225D684 2000a0e3
	ldm      r7, {r1, r2, r3}         ; 0225D688 0e0097e8
	bl       CurveInit                ; 0225D68C a7e8f8eb
	ldr      r0, [r4, #0x74]          ; 0225D690 740094e5
	add      sp, sp, #0x34            ; 0225D694 34d08de2
	add      r0, r0, #1               ; 0225D698 010080e2
	str      r0, [r4, #0x74]          ; 0225D69C 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D6A0 f083bde8
.loc_0225D6A4:
	add      r0, r4, #0x84            ; 0225D6A4 840084e2
	bl       CurveStep                ; 0225D6A8 dde8f8eb
	cmp      r0, #0                   ; 0225D6AC 000050e3
	bne      .loc_0225D6D0            ; 0225D6B0 0600001a
	mov      r5, #0xf3                ; 0225D6B4 f350a0e3
	mov      r0, r5                   ; 0225D6B8 0500a0e1
	bl       ScriptSub_0208BE60       ; 0225D6BC e7b9f8eb
	mov      r0, r5                   ; 0225D6C0 0500a0e1
	bl       SoundEffectPlay          ; 0225D6C4 c2baf8eb
	mov      r0, #0x190               ; 0225D6C8 190ea0e3
	str      r0, [r4, #0x74]          ; 0225D6CC 740084e5
.loc_0225D6D0:
	ldr      r0, [r4, #0x18]          ; 0225D6D0 180094e5
	ldr      r1, [r4, #0xa4]          ; 0225D6D4 a41094e5
	ldr      r2, [r4, #0xa8]          ; 0225D6D8 a82094e5
	bl       ObjSetPosition           ; 0225D6DC e09df8eb
	add      sp, sp, #0x34            ; 0225D6E0 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D6E4 f083bde8
.loc_0225D6E8:
	bl       PadGetPressed            ; 0225D6E8 3473f8eb
	mov      r8, r0                   ; 0225D6EC 0080a0e1
	bl       TouchGetX                ; 0225D6F0 2e77f8eb
	mov      r5, r0                   ; 0225D6F4 0050a0e1
	bl       TouchGetY                ; 0225D6F8 3077f8eb
	mov      r6, r0                   ; 0225D6FC 0060a0e1
	tst      r8, #0x40                ; 0225D700 400018e3
	ldr      r7, [r4, #0x80]          ; 0225D704 807094e5
	bne      .loc_0225D734            ; 0225D708 0900001a
	bl       TouchGetFlag             ; 0225D70C 1377f8eb
	cmp      r0, #0                   ; 0225D710 000050e3
	beq      .loc_0225D73C            ; 0225D714 0800000a
	cmp      r6, #0x70                ; 0225D718 700056e3
	blo      .loc_0225D73C            ; 0225D71C 0600003a
	cmp      r5, #0xff                ; 0225D720 ff0055e3
	cmpls    r6, #0x87                ; 0225D724 87005693
	bhi      .loc_0225D73C            ; 0225D728 0300008a
	cmp      r7, #1                   ; 0225D72C 010057e3
	bne      .loc_0225D73C            ; 0225D730 0100001a
.loc_0225D734:
	mov      r7, #0                   ; 0225D734 0070a0e3
	b        .loc_0225D7E8            ; 0225D738 2a0000ea
.loc_0225D73C:
	tst      r8, #0x80                ; 0225D73C 800018e3
	bne      .loc_0225D76C            ; 0225D740 0900001a
	bl       TouchGetFlag             ; 0225D744 0577f8eb
	cmp      r0, #0                   ; 0225D748 000050e3
	beq      .loc_0225D774            ; 0225D74C 0800000a
	cmp      r6, #0x90                ; 0225D750 900056e3
	blo      .loc_0225D774            ; 0225D754 0600003a
	cmp      r5, #0xff                ; 0225D758 ff0055e3
	cmpls    r6, #0xa7                ; 0225D75C a7005693
	bhi      .loc_0225D774            ; 0225D760 0300008a
	cmp      r7, #0                   ; 0225D764 000057e3
	bne      .loc_0225D774            ; 0225D768 0100001a
.loc_0225D76C:
	mov      r7, #1                   ; 0225D76C 0170a0e3
	b        .loc_0225D7E8            ; 0225D770 1c0000ea
.loc_0225D774:
	tst      r8, #1                   ; 0225D774 010018e3
	bne      .loc_0225D7CC            ; 0225D778 1300001a
	bl       Thunk_0207B370           ; 0225D77C fb76f8eb
	cmp      r0, #0                   ; 0225D780 000050e3
	beq      .loc_0225D7A4            ; 0225D784 0600000a
	cmp      r6, #0x70                ; 0225D788 700056e3
	blo      .loc_0225D7A4            ; 0225D78C 0400003a
	cmp      r5, #0xff                ; 0225D790 ff0055e3
	cmpls    r6, #0x87                ; 0225D794 87005693
	bhi      .loc_0225D7A4            ; 0225D798 0100008a
	cmp      r7, #0                   ; 0225D79C 000057e3
	beq      .loc_0225D7CC            ; 0225D7A0 0900000a
.loc_0225D7A4:
	bl       Thunk_0207B370           ; 0225D7A4 f176f8eb
	cmp      r0, #0                   ; 0225D7A8 000050e3
	beq      .loc_0225D7E8            ; 0225D7AC 0d00000a
	cmp      r6, #0x90                ; 0225D7B0 900056e3
	blo      .loc_0225D7E8            ; 0225D7B4 0b00003a
	cmp      r5, #0xff                ; 0225D7B8 ff0055e3
	cmpls    r6, #0xa7                ; 0225D7BC a7005693
	bhi      .loc_0225D7E8            ; 0225D7C0 0800008a
	cmp      r7, #1                   ; 0225D7C4 010057e3
	bne      .loc_0225D7E8            ; 0225D7C8 0600001a
.loc_0225D7CC:
	ldr      r0, [r4, #0x1c]          ; 0225D7CC 1c0094e5
	mov      r1, #3                   ; 0225D7D0 0310a0e3
	bl       ObjSetAnim               ; 0225D7D4 c99df8eb
	mov      r0, #1                   ; 0225D7D8 0100a0e3
	bl       SoundEffectPlay          ; 0225D7DC 7cbaf8eb
	mov      r0, #0x258               ; 0225D7E0 960fa0e3
	str      r0, [r4, #0x74]          ; 0225D7E4 740084e5
.loc_0225D7E8:
	ldr      r0, [r4, #0x80]          ; 0225D7E8 800094e5
	cmp      r7, r0                   ; 0225D7EC 000057e1
	beq      .loc_0225D800            ; 0225D7F0 0200000a
	mov      r0, #0                   ; 0225D7F4 0000a0e3
	str      r7, [r4, #0x80]          ; 0225D7F8 807084e5
	bl       SoundEffectPlay          ; 0225D7FC 74baf8eb
.loc_0225D800:
	ldr      r1, [r4, #0x80]          ; 0225D800 801094e5
	ldr      r0, [r4, #0x1c]          ; 0225D804 1c0094e5
	lsl      r1, r1, #5               ; 0225D808 8112a0e1
	add      r2, r1, #0x74            ; 0225D80C 742081e2
	mov      r1, #0x40                ; 0225D810 4010a0e3
	bl       ObjSetPosition           ; 0225D814 929df8eb
	add      sp, sp, #0x34            ; 0225D818 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D81C f083bde8
.loc_0225D820:
	mov      r0, r8                   ; 0225D820 0800a0e1
	bl       SoundEffectIsPlaying     ; 0225D824 e5baf8eb
	cmp      r0, #0                   ; 0225D828 000050e3
	addne    sp, sp, #0x34            ; 0225D82C 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0225D830 f083bd18
	add      r0, r4, #0x84            ; 0225D834 840084e2
	sub      r7, sp, #0xc             ; 0225D838 0c704de2
	; ptr 0x02262680
	ldr      r6, [pc, #0x5d8]         ; 0225D83C d8659fe5
	str      r0, [sp, #0xc]           ; 0225D840 0c008de5
	mov      r5, r7                   ; 0225D844 0750a0e1
	ldm      r6!, {r0, r1, r2, r3}    ; 0225D848 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225D84C 0f00a5e8
	ldm      r6, {r0, r1}             ; 0225D850 030096e8
	stm      r5, {r0, r1}             ; 0225D854 030085e8
	mov      r0, #0x20                ; 0225D858 2000a0e3
	ldm      r7, {r1, r2, r3}         ; 0225D85C 0e0097e8
	bl       CurveInit                ; 0225D860 32e8f8eb
	ldr      r0, [r4, #0x1c]          ; 0225D864 1c0094e5
	ldr      r2, [pc, #0x5b0]         ; 0225D868 b0259fe5
	mov      r1, #0x40                ; 0225D86C 4010a0e3
	bl       ObjSetPosition           ; 0225D870 7b9df8eb
	ldr      r0, [r4, #0x74]          ; 0225D874 740094e5
	add      sp, sp, #0x34            ; 0225D878 34d08de2
	add      r0, r0, #1               ; 0225D87C 010080e2
	str      r0, [r4, #0x74]          ; 0225D880 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D884 f083bde8
.loc_0225D888:
	add      r0, r4, #0x84            ; 0225D888 840084e2
	bl       CurveStep                ; 0225D88C 64e8f8eb
	cmp      r0, #0                   ; 0225D890 000050e3
	ldr      r0, [r4, #0x18]          ; 0225D894 180094e5
	beq      .loc_0225D8B0            ; 0225D898 0400000a
	ldr      r1, [r4, #0xa4]          ; 0225D89C a41094e5
	ldr      r2, [r4, #0xa8]          ; 0225D8A0 a82094e5
	bl       ObjSetPosition           ; 0225D8A4 6e9df8eb
	add      sp, sp, #0x34            ; 0225D8A8 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D8AC f083bde8
.loc_0225D8B0:
	bl       ObjDestroy               ; 0225D8B0 3b9df8eb
	rsb      r5, r5, #0x258           ; 0225D8B4 965f65e2
	ldr      r0, [r4, #0x1c]          ; 0225D8B8 1c0094e5
	str      r5, [r4, #0x18]          ; 0225D8BC 185084e5
	bl       ObjDestroy               ; 0225D8C0 379df8eb
	mov      r0, sb                   ; 0225D8C4 0900a0e1
	str      r5, [r4, #0x1c]          ; 0225D8C8 1c5084e5
	mov      r3, r0                   ; 0225D8CC 0030a0e1
	str      r6, [sp]                 ; 0225D8D0 00608de5
	mov      r1, r8                   ; 0225D8D4 0810a0e1
	mov      r2, #2                   ; 0225D8D8 0220a0e3
	bl       BgSetPriorities          ; 0225D8DC ed88f8eb
	ldr      r0, [r4, #0x80]          ; 0225D8E0 800094e5
	add      sp, sp, #0x34            ; 0225D8E4 34d08de2
	cmp      r0, #1                   ; 0225D8E8 010050e3
	ldreq    r0, [r4, #4]             ; 0225D8EC 04009405
	orreq    r0, r0, #1               ; 0225D8F0 01008003
	streq    r0, [r4, #4]             ; 0225D8F4 04008405
	ldr      r0, [r4, #4]             ; 0225D8F8 040094e5
	bic      r0, r0, #4               ; 0225D8FC 0400c0e3
	str      r0, [r4, #4]             ; 0225D900 040084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D904 f083bde8
.loc_0225D908:
	ldr      r1, [r4, #0x74]          ; 0225D908 741094e5
	ldr      r5, [pc, #0x510]         ; 0225D90C 10559fe5
	cmp      r1, r5                   ; 0225D910 050051e1
	bgt      .loc_0225D954            ; 0225D914 0e0000ca
	bge      .loc_0225DB90            ; 0225D918 9c0000aa
	cmp      r1, #0xc9                ; 0225D91C c90051e3
	bgt      .loc_0225D944            ; 0225D920 070000ca
	cmp      r1, #0xc8                ; 0225D924 c80051e3
	addlt    sp, sp, #0x34            ; 0225D928 34d08db2
	poplt    {r4, r5, r6, r7, r8, sb, pc} ; 0225D92C f083bdb8
	beq      .loc_0225D9B0            ; 0225D930 1e00000a
	cmp      r1, #0xc9                ; 0225D934 c90051e3
	beq      .loc_0225DAF8            ; 0225D938 6e00000a
	add      sp, sp, #0x34            ; 0225D93C 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D940 f083bde8
.loc_0225D944:
	cmp      r1, #0x190               ; 0225D944 190e51e3
	beq      .loc_0225DB3C            ; 0225D948 7b00000a
	add      sp, sp, #0x34            ; 0225D94C 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D950 f083bde8
.loc_0225D954:
	add      r0, r5, #0xc9            ; 0225D954 c90085e2
	cmp      r1, r0                   ; 0225D958 000051e1
	bgt      .loc_0225D994            ; 0225D95C 0c0000ca
	add      r0, r5, #0xc8            ; 0225D960 c80085e2
	cmp      r1, r0                   ; 0225D964 000051e1
	blt      .loc_0225D984            ; 0225D968 050000ba
	beq      .loc_0225DD38            ; 0225D96C f100000a
	add      r0, r5, #0xc9            ; 0225D970 c90085e2
	cmp      r1, r0                   ; 0225D974 000051e1
	beq      .loc_0225DD64            ; 0225D978 f900000a
	add      sp, sp, #0x34            ; 0225D97C 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D980 f083bde8
.loc_0225D984:
	cmp      r1, #0x258               ; 0225D984 960f51e3
	beq      .loc_0225DC1C            ; 0225D988 a300000a
	add      sp, sp, #0x34            ; 0225D98C 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D990 f083bde8
.loc_0225D994:
	ldr      r0, [pc, #0x48c]         ; 0225D994 8c049fe5
	add      sp, sp, #0x34            ; 0225D998 34d08de2
	cmp      r1, r0                   ; 0225D99C 000051e1
	ldreq    r0, [r4, #4]             ; 0225D9A0 04009405
	biceq    r0, r0, #4               ; 0225D9A4 0400c003
	streq    r0, [r4, #4]             ; 0225D9A8 04008405
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225D9AC f083bde8
.loc_0225D9B0:
	mov      r0, sb                   ; 0225D9B0 0900a0e1
	mov      r1, r0                   ; 0225D9B4 0010a0e1
	str      r6, [sp]                 ; 0225D9B8 00608de5
	mov      r2, r8                   ; 0225D9BC 0820a0e1
	mov      r3, #2                   ; 0225D9C0 0230a0e3
	bl       BgSetPriorities          ; 0225D9C4 b388f8eb
	ldr      r0, [r4, #0x78]          ; 0225D9C8 780094e5
	cmp      r0, #0                   ; 0225D9CC 000050e3
	moveq    r0, #0x190               ; 0225D9D0 190ea003
	addeq    sp, sp, #0x34            ; 0225D9D4 34d08d02
	streq    r0, [r4, #0x74]          ; 0225D9D8 74008405
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 0225D9DC f083bd08
	cmp      r0, #1                   ; 0225D9E0 010050e3
	bne      .loc_0225DA2C            ; 0225D9E4 1000001a
	add      r0, r4, #0x84            ; 0225D9E8 840084e2
	sub      r7, sp, #0xc             ; 0225D9EC 0c704de2
	; ptr 0x02262728
	ldr      r6, [pc, #0x434]         ; 0225D9F0 34649fe5
	str      r0, [sp, #0xc]           ; 0225D9F4 0c008de5
	mov      r5, r7                   ; 0225D9F8 0750a0e1
	ldm      r6!, {r0, r1, r2, r3}    ; 0225D9FC 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225DA00 0f00a5e8
	ldm      r6, {r0, r1}             ; 0225DA04 030096e8
	stm      r5, {r0, r1}             ; 0225DA08 030085e8
	ldr      r0, [r4, #0xb4]          ; 0225DA0C b40094e5
	ldm      r7, {r1, r2, r3}         ; 0225DA10 0e0097e8
	bl       CurveInit                ; 0225DA14 c5e7f8eb
	ldr      r0, [r4, #0x74]          ; 0225DA18 740094e5
	add      sp, sp, #0x34            ; 0225DA1C 34d08de2
	add      r0, r0, #1               ; 0225DA20 010080e2
	str      r0, [r4, #0x74]          ; 0225DA24 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DA28 f083bde8
.loc_0225DA2C:
	cmp      r0, #2                   ; 0225DA2C 020050e3
	bne      .loc_0225DA78            ; 0225DA30 1000001a
	add      r0, r4, #0x84            ; 0225DA34 840084e2
	sub      r7, sp, #0xc             ; 0225DA38 0c704de2
	; ptr 0x022626E0
	ldr      r6, [pc, #0x3ec]         ; 0225DA3C ec639fe5
	str      r0, [sp, #0xc]           ; 0225DA40 0c008de5
	mov      r5, r7                   ; 0225DA44 0750a0e1
	ldm      r6!, {r0, r1, r2, r3}    ; 0225DA48 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225DA4C 0f00a5e8
	ldm      r6, {r0, r1}             ; 0225DA50 030096e8
	stm      r5, {r0, r1}             ; 0225DA54 030085e8
	ldr      r0, [r4, #0xb4]          ; 0225DA58 b40094e5
	ldm      r7, {r1, r2, r3}         ; 0225DA5C 0e0097e8
	bl       CurveInit                ; 0225DA60 b2e7f8eb
	ldr      r0, [r4, #0x74]          ; 0225DA64 740094e5
	add      sp, sp, #0x34            ; 0225DA68 34d08de2
	add      r0, r0, #1               ; 0225DA6C 010080e2
	str      r0, [r4, #0x74]          ; 0225DA70 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DA74 f083bde8
.loc_0225DA78:
	cmp      r0, #3                   ; 0225DA78 030050e3
	bne      .loc_0225DAC4            ; 0225DA7C 1000001a
	add      r0, r4, #0x84            ; 0225DA80 840084e2
	sub      r7, sp, #0xc             ; 0225DA84 0c704de2
	; ptr 0x02262698
	ldr      r6, [pc, #0x3a4]         ; 0225DA88 a4639fe5
	str      r0, [sp, #0xc]           ; 0225DA8C 0c008de5
	mov      r5, r7                   ; 0225DA90 0750a0e1
	ldm      r6!, {r0, r1, r2, r3}    ; 0225DA94 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225DA98 0f00a5e8
	ldm      r6, {r0, r1}             ; 0225DA9C 030096e8
	stm      r5, {r0, r1}             ; 0225DAA0 030085e8
	ldr      r0, [r4, #0xb4]          ; 0225DAA4 b40094e5
	ldm      r7, {r1, r2, r3}         ; 0225DAA8 0e0097e8
	bl       CurveInit                ; 0225DAAC 9fe7f8eb
	ldr      r0, [r4, #0x74]          ; 0225DAB0 740094e5
	add      sp, sp, #0x34            ; 0225DAB4 34d08de2
	add      r0, r0, #1               ; 0225DAB8 010080e2
	str      r0, [r4, #0x74]          ; 0225DABC 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DAC0 f083bde8
.loc_0225DAC4:
	ldr      r0, [r4, #0x7c]          ; 0225DAC4 7c0094e5
	mov      r1, #0                   ; 0225DAC8 0010a0e3
	tst      r0, #0x20                ; 0225DACC 200010e3
	ldrne    r0, [r4, #4]             ; 0225DAD0 04009415
	mov      r2, r1                   ; 0225DAD4 0120a0e1
	bicne    r0, r0, #4               ; 0225DAD8 0400c013
	strne    r0, [r4, #4]             ; 0225DADC 04008415
	ldr      r0, [r4, #0x6c]          ; 0225DAE0 6c0094e5
	bl       Sub_02086CB0             ; 0225DAE4 71a4f8eb
	mov      r0, #0x190               ; 0225DAE8 190ea0e3
	add      sp, sp, #0x34            ; 0225DAEC 34d08de2
	str      r0, [r4, #0x74]          ; 0225DAF0 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DAF4 f083bde8
.loc_0225DAF8:
	add      r0, r4, #0x84            ; 0225DAF8 840084e2
	bl       CurveStep                ; 0225DAFC c8e7f8eb
	cmp      r0, #0                   ; 0225DB00 000050e3
	bne      .loc_0225DB24            ; 0225DB04 0600001a
	ldr      r0, [r4, #0x7c]          ; 0225DB08 7c0094e5
	tst      r0, #0x20                ; 0225DB0C 200010e3
	ldrne    r0, [r4, #4]             ; 0225DB10 04009415
	bicne    r0, r0, #4               ; 0225DB14 0400c013
	strne    r0, [r4, #4]             ; 0225DB18 04008415
	mov      r0, #0x190               ; 0225DB1C 190ea0e3
	str      r0, [r4, #0x74]          ; 0225DB20 740084e5
.loc_0225DB24:
	ldr      r0, [r4, #0x6c]          ; 0225DB24 6c0094e5
	ldr      r1, [r4, #0xa4]          ; 0225DB28 a41094e5
	ldr      r2, [r4, #0xa8]          ; 0225DB2C a82094e5
	bl       Sub_02086CB0             ; 0225DB30 5ea4f8eb
	add      sp, sp, #0x34            ; 0225DB34 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DB38 f083bde8
.loc_0225DB3C:
	ldr      r0, [r4, #0x7c]          ; 0225DB3C 7c0094e5
	cmp      r0, #0                   ; 0225DB40 000050e3
	beq      .loc_0225DB50            ; 0225DB44 0100000a
	tst      r0, #0x20                ; 0225DB48 200010e3
	beq      .loc_0225DB60            ; 0225DB4C 0300000a
.loc_0225DB50:
	mov      r0, #0x258               ; 0225DB50 960fa0e3
	add      sp, sp, #0x34            ; 0225DB54 34d08de2
	str      r0, [r4, #0x74]          ; 0225DB58 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DB5C f083bde8
.loc_0225DB60:
	tst      r0, #8                   ; 0225DB60 080010e3
	beq      .loc_0225DB7C            ; 0225DB64 0400000a
	ldr      r1, [r4, #4]             ; 0225DB68 041094e5
	mov      r0, r8                   ; 0225DB6C 0800a0e1
	orr      r1, r1, #8               ; 0225DB70 081081e3
	str      r1, [r4, #4]             ; 0225DB74 041084e5
	bl       Sub_0225EB0C             ; 0225DB78 e30300eb
.loc_0225DB7C:
	ldr      r0, [r4, #0x74]          ; 0225DB7C 740094e5
	add      sp, sp, #0x34            ; 0225DB80 34d08de2
	add      r0, r0, #1               ; 0225DB84 010080e2
	str      r0, [r4, #0x74]          ; 0225DB88 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DB8C f083bde8
.loc_0225DB90:
	ldr      r0, [r4, #0x7c]          ; 0225DB90 7c0094e5
	tst      r0, #8                   ; 0225DB94 080010e3
	beq      .loc_0225DBA8            ; 0225DB98 0200000a
	bl       Thunk_0207B370           ; 0225DB9C f375f8eb
	cmp      r0, #0                   ; 0225DBA0 000050e3
	bne      .loc_0225DBE8            ; 0225DBA4 0f00001a
.loc_0225DBA8:
	ldr      r0, [r4, #0x7c]          ; 0225DBA8 7c0094e5
	tst      r0, #4                   ; 0225DBAC 040010e3
	beq      .loc_0225DBC4            ; 0225DBB0 0300000a
	bl       PadGetPressed            ; 0225DBB4 0172f8eb
	ldr      r1, [pc, #0x278]         ; 0225DBB8 78129fe5
	tst      r0, r1                   ; 0225DBBC 010010e1
	bne      .loc_0225DBE8            ; 0225DBC0 0800001a
.loc_0225DBC4:
	ldr      r0, [r4, #0x7c]          ; 0225DBC4 7c0094e5
	tst      r0, #0x10                ; 0225DBC8 100010e3
	addeq    sp, sp, #0x34            ; 0225DBCC 34d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 0225DBD0 f083bd08
	mvn      r0, #0                   ; 0225DBD4 0000e0e3
	bl       SoundEffectIsPlaying     ; 0225DBD8 f8b9f8eb
	cmp      r0, #0                   ; 0225DBDC 000050e3
	addne    sp, sp, #0x34            ; 0225DBE0 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0225DBE4 f083bd18
.loc_0225DBE8:
	mov      r0, r8                   ; 0225DBE8 0800a0e1
	bl       SoundEffectPlay          ; 0225DBEC 78b9f8eb
	ldr      r0, [r4, #4]             ; 0225DBF0 040094e5
	tst      r0, #8                   ; 0225DBF4 080010e3
	beq      .loc_0225DC0C            ; 0225DBF8 0300000a
	bic      r1, r0, #8               ; 0225DBFC 0810c0e3
	mov      r0, r8                   ; 0225DC00 0800a0e1
	str      r1, [r4, #4]             ; 0225DC04 041084e5
	bl       Sub_0225EB4C             ; 0225DC08 cf0300eb
.loc_0225DC0C:
	mov      r0, #0x258               ; 0225DC0C 960fa0e3
	add      sp, sp, #0x34            ; 0225DC10 34d08de2
	str      r0, [r4, #0x74]          ; 0225DC14 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DC18 f083bde8
.loc_0225DC1C:
	ldr      r0, [r4, #0x80]          ; 0225DC1C 800094e5
	cmp      r0, #0                   ; 0225DC20 000050e3
	ldreq    r0, [pc, #0x1fc]         ; 0225DC24 fc019f05
	addeq    sp, sp, #0x34            ; 0225DC28 34d08d02
	streq    r0, [r4, #0x74]          ; 0225DC2C 74008405
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 0225DC30 f083bd08
	cmp      r0, #1                   ; 0225DC34 010050e3
	bne      .loc_0225DC80            ; 0225DC38 1000001a
	add      r0, r4, #0x84            ; 0225DC3C 840084e2
	sub      r7, sp, #0xc             ; 0225DC40 0c704de2
	; ptr 0x022626B0
	ldr      r6, [pc, #0x1f0]         ; 0225DC44 f0619fe5
	str      r0, [sp, #0xc]           ; 0225DC48 0c008de5
	mov      r5, r7                   ; 0225DC4C 0750a0e1
	ldm      r6!, {r0, r1, r2, r3}    ; 0225DC50 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225DC54 0f00a5e8
	ldm      r6, {r0, r1}             ; 0225DC58 030096e8
	stm      r5, {r0, r1}             ; 0225DC5C 030085e8
	mov      r0, #0x20                ; 0225DC60 2000a0e3
	ldm      r7, {r1, r2, r3}         ; 0225DC64 0e0097e8
	bl       CurveInit                ; 0225DC68 30e7f8eb
	ldr      r0, [r4, #0x74]          ; 0225DC6C 740094e5
	add      sp, sp, #0x34            ; 0225DC70 34d08de2
	add      r0, r0, #1               ; 0225DC74 010080e2
	str      r0, [r4, #0x74]          ; 0225DC78 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DC7C f083bde8
.loc_0225DC80:
	cmp      r0, #2                   ; 0225DC80 020050e3
	bne      .loc_0225DCCC            ; 0225DC84 1000001a
	add      r0, r4, #0x84            ; 0225DC88 840084e2
	sub      r7, sp, #0xc             ; 0225DC8C 0c704de2
	; ptr 0x02262710
	ldr      r6, [pc, #0x1a8]         ; 0225DC90 a8619fe5
	str      r0, [sp, #0xc]           ; 0225DC94 0c008de5
	mov      r5, r7                   ; 0225DC98 0750a0e1
	ldm      r6!, {r0, r1, r2, r3}    ; 0225DC9C 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225DCA0 0f00a5e8
	ldm      r6, {r0, r1}             ; 0225DCA4 030096e8
	stm      r5, {r0, r1}             ; 0225DCA8 030085e8
	mov      r0, #0x20                ; 0225DCAC 2000a0e3
	ldm      r7, {r1, r2, r3}         ; 0225DCB0 0e0097e8
	bl       CurveInit                ; 0225DCB4 1de7f8eb
	ldr      r0, [r4, #0x74]          ; 0225DCB8 740094e5
	add      sp, sp, #0x34            ; 0225DCBC 34d08de2
	add      r0, r0, #1               ; 0225DCC0 010080e2
	str      r0, [r4, #0x74]          ; 0225DCC4 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DCC8 f083bde8
.loc_0225DCCC:
	cmp      r0, #4                   ; 0225DCCC 040050e3
	bne      .loc_0225DD18            ; 0225DCD0 1000001a
	add      r0, r4, #0x84            ; 0225DCD4 840084e2
	sub      r7, sp, #0xc             ; 0225DCD8 0c704de2
	; ptr 0x022626C8
	ldr      r6, [pc, #0x160]         ; 0225DCDC 60619fe5
	str      r0, [sp, #0xc]           ; 0225DCE0 0c008de5
	mov      r5, r7                   ; 0225DCE4 0750a0e1
	ldm      r6!, {r0, r1, r2, r3}    ; 0225DCE8 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225DCEC 0f00a5e8
	ldm      r6, {r0, r1}             ; 0225DCF0 030096e8
	stm      r5, {r0, r1}             ; 0225DCF4 030085e8
	mov      r0, #0x20                ; 0225DCF8 2000a0e3
	ldm      r7, {r1, r2, r3}         ; 0225DCFC 0e0097e8
	bl       CurveInit                ; 0225DD00 0ae7f8eb
	ldr      r0, [r4, #0x74]          ; 0225DD04 740094e5
	add      sp, sp, #0x34            ; 0225DD08 34d08de2
	add      r0, r0, #1               ; 0225DD0C 010080e2
	str      r0, [r4, #0x74]          ; 0225DD10 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DD14 f083bde8
.loc_0225DD18:
	ldr      r0, [r4, #0x6c]          ; 0225DD18 6c0094e5
	ldr      r1, [pc, #0x124]         ; 0225DD1C 24119fe5
	mov      r2, sb                   ; 0225DD20 0920a0e1
	bl       Sub_02086CB0             ; 0225DD24 e1a3f8eb
	add      r0, r5, #0xc9            ; 0225DD28 c90085e2
	add      sp, sp, #0x34            ; 0225DD2C 34d08de2
	str      r0, [r4, #0x74]          ; 0225DD30 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DD34 f083bde8
.loc_0225DD38:
	add      r0, r4, #0x84            ; 0225DD38 840084e2
	bl       CurveStep                ; 0225DD3C 38e7f8eb
	cmp      r0, #0                   ; 0225DD40 000050e3
	addeq    r0, r5, #0xc9            ; 0225DD44 c9008502
	streq    r0, [r4, #0x74]          ; 0225DD48 74008405
	ldr      r0, [r4, #0x6c]          ; 0225DD4C 6c0094e5
	ldr      r1, [r4, #0xa4]          ; 0225DD50 a41094e5
	ldr      r2, [r4, #0xa8]          ; 0225DD54 a82094e5
	bl       Sub_02086CB0             ; 0225DD58 d4a3f8eb
	add      sp, sp, #0x34            ; 0225DD5C 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DD60 f083bde8
.loc_0225DD64:
	ldr      r0, [r4, #0x6c]          ; 0225DD64 6c0094e5
	bl       Sub_02086C78             ; 0225DD68 c2a3f8eb
	ldr      r0, [r4, #0x68]          ; 0225DD6C 680094e5
	bl       Sub_020869F4             ; 0225DD70 1fa3f8eb
	rsb      r1, r5, #0x190           ; 0225DD74 191e65e2
	str      r1, [r4, #0x6c]          ; 0225DD78 6c1084e5
	mov      r0, sb                   ; 0225DD7C 0900a0e1
	mov      r3, r0                   ; 0225DD80 0030a0e1
	mov      r1, r8                   ; 0225DD84 0810a0e1
	mov      r2, #2                   ; 0225DD88 0220a0e3
	str      r6, [sp]                 ; 0225DD8C 00608de5
	bl       BgSetPriorities          ; 0225DD90 c087f8eb
	ldr      r0, [pc, #0x8c]          ; 0225DD94 8c009fe5
	add      sp, sp, #0x34            ; 0225DD98 34d08de2
	str      r0, [r4, #0x74]          ; 0225DD9C 740084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DDA0 f083bde8
.loc_0225DDA4:
	ldr      r0, [r4, #0x5c]          ; 0225DDA4 5c0094e5
	add      r0, r4, r0, lsl #2       ; 0225DDA8 000184e0
	ldr      r0, [r0, #0x20]          ; 0225DDAC 200090e5
	cmn      r0, #1                   ; 0225DDB0 010070e3
	beq      .loc_0225DDC8            ; 0225DDB4 0300000a
	bl       ObjGetFlags              ; 0225DDB8 c69cf8eb
	tst      r0, #0x30                ; 0225DDBC 300010e3
	addne    sp, sp, #0x34            ; 0225DDC0 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0225DDC4 f083bd18
.loc_0225DDC8:
	ldr      r0, [r4, #4]             ; 0225DDC8 040094e5
	add      sp, sp, #0x34            ; 0225DDCC 34d08de2
	bic      r0, r0, #4               ; 0225DDD0 0400c0e3
	str      r0, [r4, #4]             ; 0225DDD4 040084e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DDD8 f083bde8
.loc_0225DDDC:
	add      r0, r4, #0x2c            ; 0225DDDC 2c0084e2
	bl       CurveStep                ; 0225DDE0 0fe7f8eb
	cmp      r0, #0                   ; 0225DDE4 000050e3
	ldreq    r0, [r4, #4]             ; 0225DDE8 04009405
	ldr      r1, [r4, #0x4c]          ; 0225DDEC 4c1094e5
	biceq    r0, r0, #4               ; 0225DDF0 0400c003
	streq    r0, [r4, #4]             ; 0225DDF4 04008405
	ldr      r0, [r4, #0x5c]          ; 0225DDF8 5c0094e5
	ldr      r2, [r4, #0x50]          ; 0225DDFC 502094e5
	add      r0, r4, r0, lsl #2       ; 0225DE00 000184e0
	ldr      r0, [r0, #0x20]          ; 0225DE04 200090e5
	bl       ObjSetPosition           ; 0225DE08 159cf8eb
	add      sp, sp, #0x34            ; 0225DE0C 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0225DE10 f083bde8
	.word    0x00000259          ; 0225DE14
	.word    0x02262758          ; 0225DE18
	.word    0x02262680          ; 0225DE1C
	.word    0x0000045B          ; 0225DE20
	.word    0x00000191          ; 0225DE24
	.word    0x00002710          ; 0225DE28
	.word    0x02262728          ; 0225DE2C
	.word    0x022626E0          ; 0225DE30
	.word    0x02262698          ; 0225DE34
	.word    0x00002F0F          ; 0225DE38
	.word    0x022626B0          ; 0225DE3C
	.word    0x02262710          ; 0225DE40
	.word    0x022626C8          ; 0225DE44
	.word    0x000003E7          ; 0225DE48


Sub_0225DE4C::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225DE4C, 0xF0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225DE4C 70402de9
	mov      r4, r0                   ; 0225DE50 0040a0e1
	ldr      r1, [r4]                 ; 0225DE54 001094e5
	ldr      r0, [pc, #0xd4]          ; 0225DE58 d4009fe5
	cmp      r1, r0                   ; 0225DE5C 000051e1
	popne    {r4, r5, r6, pc}         ; 0225DE60 7080bd18
	ldr      r0, [r4, #0x6c]          ; 0225DE64 6c0094e5
	mvn      r5, #0                   ; 0225DE68 0050e0e3
	cmp      r0, r5                   ; 0225DE6C 050050e1
	beq      .loc_0225DE84            ; 0225DE70 0300000a
	bl       Sub_02086C78             ; 0225DE74 7fa3f8eb
	ldr      r0, [r4, #0x68]          ; 0225DE78 680094e5
	bl       Sub_020869F4             ; 0225DE7C dca2f8eb
	str      r5, [r4, #0x6c]          ; 0225DE80 6c5084e5
.loc_0225DE84:
	mov      r6, #0                   ; 0225DE84 0060a0e3
	mov      r5, r6                   ; 0225DE88 0650a0e1
.loc_0225DE8C:
	add      r0, r4, r6, lsl #2       ; 0225DE8C 060184e0
	ldr      r0, [r0, #0x60]          ; 0225DE90 600090e5
	cmp      r0, #0                   ; 0225DE94 000050e3
	beq      .loc_0225DEA8            ; 0225DE98 0200000a
	bl       PaletteAnimStop          ; 0225DE9C 47b4f8eb
	add      r0, r4, r6, lsl #2       ; 0225DEA0 060184e0
	str      r5, [r0, #0x60]          ; 0225DEA4 605080e5
.loc_0225DEA8:
	add      r6, r6, #1               ; 0225DEA8 016086e2
	cmp      r6, #2                   ; 0225DEAC 020056e3
	blt      .loc_0225DE8C            ; 0225DEB0 f5ffffba
	mov      r6, #0                   ; 0225DEB4 0060a0e3
	mvn      r5, #0                   ; 0225DEB8 0050e0e3
.loc_0225DEBC:
	add      r0, r4, r6, lsl #2       ; 0225DEBC 060184e0
	ldr      r0, [r0, #0x20]          ; 0225DEC0 200090e5
	cmp      r0, r5                   ; 0225DEC4 050050e1
	beq      .loc_0225DED8            ; 0225DEC8 0200000a
	bl       ObjDestroy               ; 0225DECC b49bf8eb
	add      r0, r4, r6, lsl #2       ; 0225DED0 060184e0
	str      r5, [r0, #0x20]          ; 0225DED4 205080e5
.loc_0225DED8:
	add      r6, r6, #1               ; 0225DED8 016086e2
	cmp      r6, #3                   ; 0225DEDC 030056e3
	blt      .loc_0225DEBC            ; 0225DEE0 f5ffffba
	ldr      r0, [r4, #0x18]          ; 0225DEE4 180094e5
	mvn      r5, #0                   ; 0225DEE8 0050e0e3
	cmp      r0, r5                   ; 0225DEEC 050050e1
	beq      .loc_0225DF08            ; 0225DEF0 0400000a
	bl       ObjDestroy               ; 0225DEF4 aa9bf8eb
	ldr      r0, [r4, #0x1c]          ; 0225DEF8 1c0094e5
	bl       ObjDestroy               ; 0225DEFC a89bf8eb
	str      r5, [r4, #0x18]          ; 0225DF00 185084e5
	str      r5, [r4, #0x1c]          ; 0225DF04 1c5084e5
.loc_0225DF08:
	ldr      r0, [r4, #4]             ; 0225DF08 040094e5
	tst      r0, #2                   ; 0225DF0C 020010e3
	popeq    {r4, r5, r6, pc}         ; 0225DF10 7080bd08
	cmp      r4, #0                   ; 0225DF14 000054e3
	beq      .loc_0225DF20            ; 0225DF18 0000000a
	bl       AllocCountDec            ; 0225DF1C 8370f8eb
.loc_0225DF20:
	ldr      r0, [pc, #0x10]          ; 0225DF20 10009fe5
	mov      r1, r4                   ; 0225DF24 0410a0e1
	ldr      r0, [r0]                 ; 0225DF28 000090e5
	bl       HeapFree                 ; 0225DF2C f229f7eb
	pop      {r4, r5, r6, pc}         ; 0225DF30 7080bde8
	.word    0x52535054          ; 0225DF34
	.word    0x02173614          ; 0225DF38


Sub_0225DF3C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225DF3C, 0xF8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225DF3C f8402de9
	ldr      r4, [pc, #0xd8]          ; 0225DF40 d8409fe5
	mov      r7, r0                   ; 0225DF44 0070a0e1
	ldr      r0, [r4]                 ; 0225DF48 000094e5
	mov      r6, r1                   ; 0225DF4C 0160a0e1
	mov      r5, r2                   ; 0225DF50 0250a0e1
	mov      r4, r3                   ; 0225DF54 0340a0e1
	cmp      r0, #0                   ; 0225DF58 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0225DF5C f880bd18
	ldr      r0, [pc, #0xbc]          ; 0225DF60 bc009fe5
	cmp      r7, r0                   ; 0225DF64 000057e1
	movge    r7, r0                   ; 0225DF68 0070a0a1
	bge      .loc_0225DF78            ; 0225DF6C 010000aa
	cmp      r7, #0                   ; 0225DF70 000057e3
	movle    r7, #0                   ; 0225DF74 0070a0d3
.loc_0225DF78:
	ldr      r0, [pc, #0xa8]          ; 0225DF78 a8009fe5
	cmp      r6, r0                   ; 0225DF7C 000056e1
	movge    r6, r0                   ; 0225DF80 0060a0a1
	bge      .loc_0225DF90            ; 0225DF84 010000aa
	cmp      r6, #0                   ; 0225DF88 000056e3
	movle    r6, #0                   ; 0225DF8C 0060a0d3
.loc_0225DF90:
	; func pointer
	ldr      r0, [pc, #0x94]          ; 0225DF90 94009fe5
	mov      r1, #0x200               ; 0225DF94 021ca0e3
	bl       TaskCreate               ; 0225DF98 236cf8eb
	mov      r1, #0x3c                ; 0225DF9C 3c10a0e3
	; func pointer
	ldr      r2, [pc, #0x88]          ; 0225DFA0 88209fe5
	mov      ip, #0                   ; 0225DFA4 00c0a0e3
	str      r2, [r0, #0x10]          ; 0225DFA8 102080e5
	mul      r1, r7, r1               ; 0225DFAC 970101e0
	str      ip, [r0, #0x20]          ; 0225DFB0 20c080e5
	sub      r3, ip, #1               ; 0225DFB4 01304ce2
	str      r3, [r0, #0x24]          ; 0225DFB8 243080e5
	mov      r2, #0x20                ; 0225DFBC 2020a0e3
	str      r2, [r0, #0x1c]          ; 0225DFC0 1c2080e5
	str      r1, [r0, #0x54]          ; 0225DFC4 541080e5
	str      r1, [r0, #0x50]          ; 0225DFC8 501080e5
	str      r1, [r0, #0x58]          ; 0225DFCC 581080e5
	str      ip, [r0, #0x5c]          ; 0225DFD0 5cc080e5
	str      r5, [r0, #0x64]          ; 0225DFD4 645080e5
	str      r6, [r0, #0x60]          ; 0225DFD8 606080e5
	str      r3, [r0, #0x68]          ; 0225DFDC 683080e5
	str      r4, [r0, #0x6c]          ; 0225DFE0 6c4080e5
	str      ip, [r0, #0x70]          ; 0225DFE4 70c080e5
	str      r3, [r0, #0x2c]          ; 0225DFE8 2c3080e5
	str      r3, [r0, #0x30]          ; 0225DFEC 303080e5
	str      r3, [r0, #0x34]          ; 0225DFF0 343080e5
	str      r3, [r0, #0x38]          ; 0225DFF4 383080e5
	str      r3, [r0, #0x3c]          ; 0225DFF8 3c3080e5
.loc_0225DFFC:
	add      r1, r0, ip, lsl #2       ; 0225DFFC 0c1180e0
	add      ip, ip, #1               ; 0225E000 01c08ce2
	str      r3, [r1, #0x40]          ; 0225E004 403081e5
	cmp      ip, #3                   ; 0225E008 03005ce3
	blt      .loc_0225DFFC            ; 0225E00C faffffba
	ldr      r1, [pc, #8]             ; 0225E010 08109fe5
	str      r3, [r0, #0x4c]          ; 0225E014 4c3080e5
	str      r0, [r1]                 ; 0225E018 000081e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0225E01C f880bde8
	.word    0x02263EA4          ; 0225E020
	.word    0x000003E7          ; 0225E024
	.word    0x0000270F          ; 0225E028
	; func pointer -> Sub_0225E034
	.word    0x0225E034          ; 0225E02C
	; func pointer -> Sub_0225E488
	.word    0x0225E488          ; 0225E030


Sub_0225E034::
; Contains a loop
; arm at 0x0225E034, 0x148 bytes
; calls: Sub_0225EAD0, Sub_0225E17C, Sub_0225E588, Sub_0225C0BC, Sub_0225C68C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225E034 10402de9
	bl       TaskGetCurrent           ; 0225E038 406cf8eb
	mov      r4, r0                   ; 0225E03C 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 0225E040 1c0094e5
	tst      r0, #0x200               ; 0225E044 020c10e3
	beq      .loc_0225E0A8            ; 0225E048 1600000a
	tst      r0, #1                   ; 0225E04C 010010e3
	beq      .loc_0225E070            ; 0225E050 0600000a
	mov      r0, #0xc8                ; 0225E054 c800a0e3
	str      r0, [r4, #0x24]          ; 0225E058 240084e5
	ldr      r1, [r4, #0x1c]          ; 0225E05C 1c1094e5
	ldr      r0, [pc, #0x108]         ; 0225E060 08019fe5
	and      r0, r1, r0               ; 0225E064 000001e0
.loc_0225E068:
	str      r0, [r4, #0x1c]          ; 0225E068 1c0084e5
	b        .loc_0225E0A8            ; 0225E06C 0d0000ea
.loc_0225E070:
	tst      r0, #2                   ; 0225E070 020010e3
	beq      .loc_0225E090            ; 0225E074 0500000a
	ldr      r0, [pc, #0xf4]          ; 0225E078 f4009fe5
	str      r0, [r4, #0x24]          ; 0225E07C 240084e5
	bl       Sub_0225EAD0             ; 0225E080 920200eb
	ldr      r0, [r4, #0x1c]          ; 0225E084 1c0094e5
	bic      r0, r0, #2               ; 0225E088 0200c0e3
	b        .loc_0225E068            ; 0225E08C f5ffffea
.loc_0225E090:
	tst      r0, #4                   ; 0225E090 040010e3
	ldrne    r0, [pc, #0xdc]          ; 0225E094 dc009f15
	strne    r0, [r4, #0x24]          ; 0225E098 24008415
	ldrne    r0, [r4, #0x1c]          ; 0225E09C 1c009415
	bicne    r0, r0, #4               ; 0225E0A0 0400c013
	strne    r0, [r4, #0x1c]          ; 0225E0A4 1c008415
.loc_0225E0A8:
	ldr      r1, [r4, #0x24]          ; 0225E0A8 241094e5
	mvn      r0, #0                   ; 0225E0AC 0000e0e3
	cmp      r1, r0                   ; 0225E0B0 000051e1
	beq      .loc_0225E0E4            ; 0225E0B4 0a00000a
	str      r1, [r4, #0x20]          ; 0225E0B8 201084e5
	str      r0, [r4, #0x24]          ; 0225E0BC 240084e5
	cmp      r1, #0xc8                ; 0225E0C0 c80051e3
	ldrne    r0, [pc, #0xa8]          ; 0225E0C4 a8009f15
	cmpne    r1, r0                   ; 0225E0C8 00005111
	ldreq    r0, [r4, #0x1c]          ; 0225E0CC 1c009405
	orreq    r0, r0, #0x200           ; 0225E0D0 020c8003
	streq    r0, [r4, #0x1c]          ; 0225E0D4 1c008405
	ldrne    r0, [r4, #0x1c]          ; 0225E0D8 1c009415
	bicne    r0, r0, #0x200           ; 0225E0DC 020cc013
	strne    r0, [r4, #0x1c]          ; 0225E0E0 1c008415
.loc_0225E0E4:
	ldr      r2, [r4, #0x20]          ; 0225E0E4 202094e5
	cmp      r2, #0xc8                ; 0225E0E8 c80052e3
	bgt      .loc_0225E100            ; 0225E0EC 030000ca
	bge      .loc_0225E144            ; 0225E0F0 130000aa
	cmp      r2, #0                   ; 0225E0F4 000052e3
	beq      .loc_0225E128            ; 0225E0F8 0a00000a
	b        .loc_0225E15C            ; 0225E0FC 160000ea
.loc_0225E100:
	ldr      r1, [pc, #0x70]          ; 0225E100 70109fe5
	cmp      r2, r1                   ; 0225E104 010052e1
	bgt      .loc_0225E15C            ; 0225E108 130000ca
	sub      r0, r1, #1               ; 0225E10C 010041e2
	cmp      r2, r0                   ; 0225E110 000052e1
	blt      .loc_0225E15C            ; 0225E114 100000ba
	beq      .loc_0225E15C            ; 0225E118 0f00000a
	cmp      r2, r1                   ; 0225E11C 010052e1
	beq      .loc_0225E154            ; 0225E120 0b00000a
	b        .loc_0225E15C            ; 0225E124 0c0000ea
.loc_0225E128:
	bl       Sub_0225E17C             ; 0225E128 130000eb
	ldr      r1, [r4, #0x1c]          ; 0225E12C 1c1094e5
	ldr      r0, [pc, #0x3c]          ; 0225E130 3c009fe5
	orr      r1, r1, #0x1000          ; 0225E134 011a81e3
	str      r1, [r4, #0x1c]          ; 0225E138 1c1084e5
	str      r0, [r4, #0x24]          ; 0225E13C 240084e5
	b        .loc_0225E15C            ; 0225E140 050000ea
.loc_0225E144:
	mov      r0, r4                   ; 0225E144 0400a0e1
	mov      r1, #0                   ; 0225E148 0010a0e3
	bl       Sub_0225E588             ; 0225E14C 0d0100eb
	b        .loc_0225E15C            ; 0225E150 010000ea
.loc_0225E154:
	mov      r0, r4                   ; 0225E154 0400a0e1
	bl       TaskDelete               ; 0225E158 ee6bf8eb
.loc_0225E15C:
	mov      r0, r4                   ; 0225E15C 0400a0e1
	bl       Sub_0225C0BC             ; 0225E160 d5f7ffeb
	mov      r0, r4                   ; 0225E164 0400a0e1
	bl       Sub_0225C68C             ; 0225E168 47f9ffeb
	pop      {r4, pc}                 ; 0225E16C 1080bde8
	.word    0xFFFFEFDE          ; 0225E170
	.word    0x0000270F          ; 0225E174
	.word    0x00002710          ; 0225E178


Sub_0225E17C::
; General logic (not yet identified)
; arm at 0x0225E17C, 0x248 bytes
; calls: Sub_0225B728, Sub_0225E3C4, Sub_0225BF14
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225E17C f84f2de9
	sub      sp, sp, #0x30            ; 0225E180 30d04de2
	bl       TaskGetCurrent           ; 0225E184 ed6bf8eb
	ldr      r1, [pc, #0x22c]         ; 0225E188 2c129fe5
	mov      sl, r0                   ; 0225E18C 00a0a0e1
	ldr      r0, [r1]                 ; 0225E190 000091e5
	mov      r1, #0x104               ; 0225E194 411fa0e3
	mov      r2, #4                   ; 0225E198 0420a0e3
	bl       HeapAlloc                ; 0225E19C 4a29f7eb
	movs     r4, r0                   ; 0225E1A0 0040b0e1
	beq      .loc_0225E1AC            ; 0225E1A4 0000000a
	bl       AllocCountInc            ; 0225E1A8 da6ff8eb
.loc_0225E1AC:
	ldr      r0, [pc, #0x208]         ; 0225E1AC 08029fe5
	str      r4, [sl, #0x74]          ; 0225E1B0 74408ae5
	ldr      r0, [r0]                 ; 0225E1B4 000090e5
	mov      r1, #0x174               ; 0225E1B8 5d1fa0e3
	mov      r2, #4                   ; 0225E1BC 0420a0e3
	bl       HeapAlloc                ; 0225E1C0 4129f7eb
	movs     r5, r0                   ; 0225E1C4 0050b0e1
	beq      .loc_0225E1D0            ; 0225E1C8 0000000a
	bl       AllocCountInc            ; 0225E1CC d16ff8eb
.loc_0225E1D0:
	mov      r4, #4                   ; 0225E1D0 0440a0e3
	mov      r0, r4                   ; 0225E1D4 0400a0e1
	str      r5, [sl, #0x78]          ; 0225E1D8 78508ae5
	bl       ResourceRefAcquire       ; 0225E1DC d2aaf8eb
	mov      sb, #0x65                ; 0225E1E0 6590a0e3
	mov      r0, sb                   ; 0225E1E4 0900a0e1
	bl       ImageLoad                ; 0225E1E8 cea7f8eb
	mov      r0, #0x62                ; 0225E1EC 6200a0e3
	bl       ImageLoad                ; 0225E1F0 cca7f8eb
	mov      r7, #1                   ; 0225E1F4 0170a0e3
	mov      r8, #0                   ; 0225E1F8 0080a0e3
	str      r8, [sp]                 ; 0225E1FC 00808de5
	str      r8, [sp, #4]             ; 0225E200 04808de5
	mov      fp, #3                   ; 0225E204 03b0a0e3
	str      r8, [sp, #8]             ; 0225E208 08808de5
	mov      r0, r7                   ; 0225E20C 0700a0e1
	mov      r1, fp                   ; 0225E210 0b10a0e1
	mov      r2, sb                   ; 0225E214 0920a0e1
	mov      r3, r7                   ; 0225E218 0730a0e1
	bl       Sub_02087A48             ; 0225E21C 09a6f8eb
	ldr      r0, [sl, #0x78]          ; 0225E220 78009ae5
	bl       Sub_0225B728             ; 0225E224 3ff5ffeb
	mov      r0, sl                   ; 0225E228 0a00a0e1
	bl       Sub_0225E3C4             ; 0225E22C 640000eb
	mov      r6, #0x48                ; 0225E230 4860a0e3
	mov      r5, #0x39                ; 0225E234 3950a0e3
	mov      r1, #0x7e                ; 0225E238 7e10a0e3
	rsb      r0, r4, #0x9c0           ; 0225E23C 270d64e2
	strb     r1, [sp, #0x24]          ; 0225E240 2410cde5
	str      sb, [sp, #0xc]           ; 0225E244 0c908de5
	str      r8, [sp, #0x1c]          ; 0225E248 1c808de5
	strb     r7, [sp, #0x25]          ; 0225E24C 2570cde5
	str      r6, [sp, #0x10]          ; 0225E250 10608de5
	str      r5, [sp, #0x14]          ; 0225E254 14508de5
	add      r4, sp, #0xc             ; 0225E258 0c408de2
	mov      r1, r7                   ; 0225E25C 0710a0e1
	str      r4, [sp]                 ; 0225E260 00408de5
	mov      r2, r7                   ; 0225E264 0720a0e1
	mov      r3, r8                   ; 0225E268 0830a0e1
	bl       ObjCreate                ; 0225E26C ce99f8eb
	str      r0, [sl, #0x34]          ; 0225E270 34008ae5
	mov      r1, #0x50                ; 0225E274 5010a0e3
	str      r1, [sp, #0x10]          ; 0225E278 10108de5
	mov      r1, #0x40                ; 0225E27C 4010a0e3
	str      r1, [sp, #0x14]          ; 0225E280 14108de5
	mov      r1, #0x7d                ; 0225E284 7d10a0e3
	strb     r1, [sp, #0x24]          ; 0225E288 2410cde5
	str      sb, [sp, #0xc]           ; 0225E28C 0c908de5
	str      r8, [sp, #0x1c]          ; 0225E290 1c808de5
	strb     r7, [sp, #0x25]          ; 0225E294 2570cde5
	rsb      r0, sb, #0xa20           ; 0225E298 a20e69e2
	str      r4, [sp]                 ; 0225E29C 00408de5
	mov      r1, r7                   ; 0225E2A0 0710a0e1
	mov      r2, #5                   ; 0225E2A4 0520a0e3
	mov      r3, r8                   ; 0225E2A8 0830a0e1
	bl       ObjCreate                ; 0225E2AC be99f8eb
	str      r0, [sl, #0x30]          ; 0225E2B0 30008ae5
	str      r5, [sp, #0x14]          ; 0225E2B4 14508de5
	str      r6, [sp, #0x10]          ; 0225E2B8 10608de5
	mov      r6, #0x61                ; 0225E2BC 6160a0e3
	mov      r0, #0x7c                ; 0225E2C0 7c00a0e3
	ldr      r5, [pc, #0xf4]          ; 0225E2C4 f4509fe5
	strb     r0, [sp, #0x24]          ; 0225E2C8 2400cde5
	strb     r7, [sp, #0x25]          ; 0225E2CC 2570cde5
	str      r6, [sp, #0xc]           ; 0225E2D0 0c608de5
	mov      r1, r7                   ; 0225E2D4 0710a0e1
	mov      r0, r5                   ; 0225E2D8 0500a0e1
	mov      r2, r8                   ; 0225E2DC 0820a0e1
	mov      r3, r8                   ; 0225E2E0 0830a0e1
	str      r4, [sp]                 ; 0225E2E4 00408de5
	bl       ObjCreate                ; 0225E2E8 af99f8eb
	mov      sb, #2                   ; 0225E2EC 0290a0e3
	mov      r1, sb                   ; 0225E2F0 0910a0e1
	str      r0, [sl, #0x2c]          ; 0225E2F4 2c008ae5
	bl       ObjFlagsSet              ; 0225E2F8 619bf8eb
	mov      r0, #0xd8                ; 0225E2FC d800a0e3
	str      r0, [sp, #0x10]          ; 0225E300 10008de5
	mov      r0, #0x98                ; 0225E304 9800a0e3
	sub      r5, r5, #0xe             ; 0225E308 0e5045e2
	str      r0, [sp, #0x14]          ; 0225E30C 14008de5
	str      r6, [sp, #0xc]           ; 0225E310 0c608de5
	strb     fp, [sp, #0x25]          ; 0225E314 25b0cde5
	strb     r8, [sp, #0x24]          ; 0225E318 2480cde5
	mov      r0, r5                   ; 0225E31C 0500a0e1
	mov      r1, sb                   ; 0225E320 0910a0e1
	mov      r2, r8                   ; 0225E324 0820a0e1
	mov      r3, r8                   ; 0225E328 0830a0e1
	str      r4, [sp]                 ; 0225E32C 00408de5
	bl       ObjCreate                ; 0225E330 9d99f8eb
	mov      r1, sb                   ; 0225E334 0910a0e1
	str      r0, [sl, #0x38]          ; 0225E338 38008ae5
	bl       ObjFlagsSet              ; 0225E33C 509bf8eb
	mov      r2, #0xf0                ; 0225E340 f020a0e3
	str      r2, [sp, #0x10]          ; 0225E344 10208de5
	mov      r2, #0xa8                ; 0225E348 a820a0e3
	str      r2, [sp, #0x14]          ; 0225E34C 14208de5
	strb     r8, [sp, #0x25]          ; 0225E350 2580cde5
	mov      r0, r5                   ; 0225E354 0500a0e1
	mov      r1, r7                   ; 0225E358 0710a0e1
	mov      r3, r8                   ; 0225E35C 0830a0e1
	mov      r2, #0xe                 ; 0225E360 0e20a0e3
	str      r4, [sp]                 ; 0225E364 00408de5
	bl       ObjCreate                ; 0225E368 8f99f8eb
	mov      r1, sb                   ; 0225E36C 0910a0e1
	str      r0, [sl, #0x3c]          ; 0225E370 3c008ae5
	bl       ObjFlagsSet              ; 0225E374 429bf8eb
	mov      r0, sl                   ; 0225E378 0a00a0e1
	bl       Sub_0225BF14             ; 0225E37C e4f6ffeb
	mov      r0, #0xf3                ; 0225E380 f300a0e3
	bl       SoundMark                ; 0225E384 bfb6f8eb
	mov      r0, #0xd3                ; 0225E388 d300a0e3
	bl       SoundMark                ; 0225E38C bdb6f8eb
	mov      r0, #0xd4                ; 0225E390 d400a0e3
	bl       SoundMark                ; 0225E394 bbb6f8eb
	mov      r0, #0xd5                ; 0225E398 d500a0e3
	bl       SoundMark                ; 0225E39C b9b6f8eb
	mov      r0, #0xd6                ; 0225E3A0 d600a0e3
	bl       SoundMark                ; 0225E3A4 b7b6f8eb
	mov      r0, #0xd9                ; 0225E3A8 d900a0e3
	bl       SoundMark                ; 0225E3AC b5b6f8eb
	bl       SoundLoadMarked          ; 0225E3B0 bfb6f8eb
	add      sp, sp, #0x30            ; 0225E3B4 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E3B8 f88fbde8
	.word    0x02173614          ; 0225E3BC
	.word    0x000009BA          ; 0225E3C0


Sub_0225E3C4::
; Contains a loop
; arm at 0x0225E3C4, 0xC4 bytes
; calls: Sub_0225E588
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225E3C4 f84f2de9
	sub      sp, sp, #0x28            ; 0225E3C8 28d04de2
	; ptr 0x02262674
	ldr      r7, [pc, #0xa8]          ; 0225E3CC a8709fe5
	mov      sl, r0                   ; 0225E3D0 00a0a0e1
	mov      sb, #0                   ; 0225E3D4 0090a0e3
	mov      r8, #0x61                ; 0225E3D8 6180a0e3
	mov      fp, #8                   ; 0225E3DC 08b0a0e3
	mov      r6, #0x7e                ; 0225E3E0 7e60a0e3
	mov      r5, #1                   ; 0225E3E4 0150a0e3
	add      r4, sp, #4               ; 0225E3E8 04408de2
.loc_0225E3EC:
	ldr      r2, [r7, sb, lsl #2]     ; 0225E3EC 092197e7
	ldr      r0, [pc, #0x88]          ; 0225E3F0 88009fe5
	str      r2, [sp, #8]             ; 0225E3F4 08208de5
	mov      r1, r5                   ; 0225E3F8 0510a0e1
	mov      r2, #2                   ; 0225E3FC 0220a0e3
	str      r8, [sp, #4]             ; 0225E400 04808de5
	str      fp, [sp, #0xc]           ; 0225E404 0cb08de5
	strb     r6, [sp, #0x1c]          ; 0225E408 1c60cde5
	strb     r5, [sp, #0x1d]          ; 0225E40C 1d50cde5
	mov      r3, #0                   ; 0225E410 0030a0e3
	str      r4, [sp]                 ; 0225E414 00408de5
	bl       ObjCreate                ; 0225E418 6399f8eb
	add      r1, sl, sb, lsl #2       ; 0225E41C 09118ae0
	add      sb, sb, #1               ; 0225E420 019089e2
	str      r0, [r1, #0x40]          ; 0225E424 400081e5
	cmp      sb, #3                   ; 0225E428 030059e3
	blt      .loc_0225E3EC            ; 0225E42C eeffffba
	mov      r0, #0xa0                ; 0225E430 a000a0e3
	str      r0, [sp, #8]             ; 0225E434 08008de5
	mov      r0, #0                   ; 0225E438 0000a0e3
	str      r0, [sp, #0xc]           ; 0225E43C 0c008de5
	str      r8, [sp, #4]             ; 0225E440 04808de5
	strb     r6, [sp, #0x1c]          ; 0225E444 1c60cde5
	strb     r5, [sp, #0x1d]          ; 0225E448 1d50cde5
	ldr      r0, [pc, #0x30]          ; 0225E44C 30009fe5
	mov      r1, r5                   ; 0225E450 0510a0e1
	mov      r2, r5                   ; 0225E454 0520a0e1
	mov      r3, #0                   ; 0225E458 0030a0e3
	str      r4, [sp]                 ; 0225E45C 00408de5
	bl       ObjCreate                ; 0225E460 5199f8eb
	str      r0, [sl, #0x4c]          ; 0225E464 4c008ae5
	mov      r0, sl                   ; 0225E468 0a00a0e1
	mov      r1, r5                   ; 0225E46C 0510a0e1
	bl       Sub_0225E588             ; 0225E470 440000eb
	add      sp, sp, #0x28            ; 0225E474 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225E478 f88fbde8
	.word    0x02262674          ; 0225E47C
	.word    0x000009BE          ; 0225E480
	.word    0x000009BD          ; 0225E484


Sub_0225E488::
; General logic (not yet identified)
; arm at 0x0225E488, 0x100 bytes
; calls: Sub_0225B898, Sub_0225C07C
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0225E488 30402de9
	sub      sp, sp, #0xc             ; 0225E48C 0cd04de2
	bl       TaskGetCurrent           ; 0225E490 2a6bf8eb
	mov      r1, #0x20                ; 0225E494 2010a0e3
	str      r1, [sp]                 ; 0225E498 00108de5
	mov      r2, #0                   ; 0225E49C 0020a0e3
	mov      r4, r0                   ; 0225E4A0 0040a0e1
	str      r1, [sp, #4]             ; 0225E4A4 04108de5
	mov      r3, r2                   ; 0225E4A8 0230a0e1
	mov      r0, #1                   ; 0225E4AC 0100a0e3
	mov      r1, #3                   ; 0225E4B0 0310a0e3
	str      r2, [sp, #8]             ; 0225E4B4 08208de5
	bl       GfxDrawClipped           ; 0225E4B8 0d7cf8eb
	mov      r0, #0x62                ; 0225E4BC 6200a0e3
	bl       ImageFree                ; 0225E4C0 20a7f8eb
	mov      r0, #0x65                ; 0225E4C4 6500a0e3
	bl       ImageFree                ; 0225E4C8 1ea7f8eb
	mov      r0, #4                   ; 0225E4CC 0400a0e3
	bl       ResourceRefRelease       ; 0225E4D0 33aaf8eb
	ldr      r0, [r4, #0x78]          ; 0225E4D4 780094e5
	bl       Sub_0225B898             ; 0225E4D8 eef4ffeb
	mov      r0, r4                   ; 0225E4DC 0400a0e1
	bl       Sub_0225C07C             ; 0225E4E0 e5f6ffeb
	ldr      r0, [r4, #0x38]          ; 0225E4E4 380094e5
	bl       ObjDestroy               ; 0225E4E8 2d9af8eb
	ldr      r0, [r4, #0x3c]          ; 0225E4EC 3c0094e5
	bl       ObjDestroy               ; 0225E4F0 2b9af8eb
	ldr      r0, [r4, #0x2c]          ; 0225E4F4 2c0094e5
	bl       ObjDestroy               ; 0225E4F8 299af8eb
	ldr      r0, [r4, #0x30]          ; 0225E4FC 300094e5
	bl       ObjDestroy               ; 0225E500 279af8eb
	ldr      r0, [r4, #0x34]          ; 0225E504 340094e5
	bl       ObjDestroy               ; 0225E508 259af8eb
	ldr      r0, [r4, #0x40]          ; 0225E50C 400094e5
	bl       ObjDestroy               ; 0225E510 239af8eb
	ldr      r0, [r4, #0x44]          ; 0225E514 440094e5
	bl       ObjDestroy               ; 0225E518 219af8eb
	ldr      r0, [r4, #0x48]          ; 0225E51C 480094e5
	bl       ObjDestroy               ; 0225E520 1f9af8eb
	ldr      r0, [r4, #0x4c]          ; 0225E524 4c0094e5
	bl       ObjDestroy               ; 0225E528 1d9af8eb
	ldr      r5, [r4, #0x74]          ; 0225E52C 745094e5
	cmp      r5, #0                   ; 0225E530 000055e3
	beq      .loc_0225E53C            ; 0225E534 0000000a
	bl       AllocCountDec            ; 0225E538 fc6ef8eb
.loc_0225E53C:
	ldr      r0, [pc, #0x3c]          ; 0225E53C 3c009fe5
	mov      r1, r5                   ; 0225E540 0510a0e1
	ldr      r0, [r0]                 ; 0225E544 000090e5
	bl       HeapFree                 ; 0225E548 6b28f7eb
	ldr      r4, [r4, #0x78]          ; 0225E54C 784094e5
	cmp      r4, #0                   ; 0225E550 000054e3
	beq      .loc_0225E55C            ; 0225E554 0000000a
	bl       AllocCountDec            ; 0225E558 f46ef8eb
.loc_0225E55C:
	ldr      r0, [pc, #0x1c]          ; 0225E55C 1c009fe5
	mov      r1, r4                   ; 0225E560 0410a0e1
	ldr      r0, [r0]                 ; 0225E564 000090e5
	bl       HeapFree                 ; 0225E568 6328f7eb
	ldr      r0, [pc, #0x10]          ; 0225E56C 10009fe5
	mov      r1, #0                   ; 0225E570 0010a0e3
	str      r1, [r0]                 ; 0225E574 001080e5
	add      sp, sp, #0xc             ; 0225E578 0cd08de2
	pop      {r4, r5, pc}             ; 0225E57C 3080bde8
	.word    0x02173614          ; 0225E580
	.word    0x02263EA4          ; 0225E584


Sub_0225E588::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225E588, 0x244 bytes
; calls: Strlen_0225BBBC, Sub_0225BBF0, Sub_0225B9D8, Sub_0225BEB0, Memcpy_0225B8AC
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225E588 f8432de9
	mov      sb, r0                   ; 0225E58C 0090a0e1
	ands     r8, r1, #1               ; 0225E590 018011e2
	mov      r4, #2                   ; 0225E594 0240a0e3
	bne      .loc_0225E5E8            ; 0225E598 1200001a
	ldr      r0, [sb, #0x1c]          ; 0225E59C 1c0099e5
	tst      r0, #0x820               ; 0225E5A0 820e10e3
	bne      .loc_0225E5E8            ; 0225E5A4 0f00001a
	ldr      r0, [sb, #0x50]          ; 0225E5A8 500099e5
	cmp      r0, #0                   ; 0225E5AC 000050e3
	subgt    r0, r0, #1               ; 0225E5B0 010040c2
	strgt    r0, [sb, #0x50]          ; 0225E5B4 500089c5
	ldr      r0, [sb, #0x50]          ; 0225E5B8 500099e5
	cmp      r0, #0                   ; 0225E5BC 000050e3
	bne      .loc_0225E5E8            ; 0225E5C0 0800001a
	ldr      r0, [sb, #0x1c]          ; 0225E5C4 1c0099e5
	tst      r0, #0x10                ; 0225E5C8 100010e3
	bne      .loc_0225E5E8            ; 0225E5CC 0500001a
	mov      r0, sb                   ; 0225E5D0 0900a0e1
	bl       Strlen_0225BBBC          ; 0225E5D4 78f5ffeb
	cmp      r0, #0                   ; 0225E5D8 000050e3
	ldrne    r0, [sb, #0x1c]          ; 0225E5DC 1c009915
	orrne    r0, r0, #0x10            ; 0225E5E0 10008013
	strne    r0, [sb, #0x1c]          ; 0225E5E4 1c008915
.loc_0225E5E8:
	ldr      r0, [sb, #0x1c]          ; 0225E5E8 1c0099e5
	tst      r0, #0x800               ; 0225E5EC 020b10e3
	bne      .loc_0225E764            ; 0225E5F0 5b00001a
	ldr      r5, [sb, #0x54]          ; 0225E5F4 545099e5
	ldr      r2, [pc, #0x1bc]         ; 0225E5F8 bc219fe5
	lsl      r1, r5, #1               ; 0225E5FC 8510a0e1
	smull    r0, r3, r2, r1           ; 0225E600 9201c3e0
	ldr      r0, [sb, #0x50]          ; 0225E604 500099e5
	add      r3, r3, r1, lsr #31      ; 0225E608 a13f83e0
	cmp      r0, r3                   ; 0225E60C 030050e1
	movge    r7, #0                   ; 0225E610 0070a0a3
	movge    r6, r7                   ; 0225E614 0760a0a1
	bge      .loc_0225E638            ; 0225E618 060000aa
	smull    r1, r3, r2, r5           ; 0225E61C 9215c3e0
	add      r3, r3, r5, lsr #31      ; 0225E620 a53f83e0
	cmp      r0, r3                   ; 0225E624 030050e1
	movgt    r7, #1                   ; 0225E628 0170a0c3
	movgt    r6, #0xa                 ; 0225E62C 0a60a0c3
	movle    r7, #2                   ; 0225E630 0270a0d3
	movle    r6, #0x14                ; 0225E634 1460a0d3
.loc_0225E638:
	ldr      r3, [pc, #0x180]         ; 0225E638 80319fe5
	lsr      r1, r0, #0x1f            ; 0225E63C a01fa0e1
	smull    r2, r5, r3, r0           ; 0225E640 9320c5e0
	add      r5, r0, r5               ; 0225E644 055080e0
	add      r5, r1, r5, asr #5       ; 0225E648 c55281e0
	cmp      r5, #0x64                ; 0225E64C 640055e3
	ldr      r0, [sb, #0x40]          ; 0225E650 400099e5
	mov      r1, #2                   ; 0225E654 0210a0e3
	blt      .loc_0225E680            ; 0225E658 080000ba
	bl       ObjFlagsClear            ; 0225E65C 929af8eb
	ldr      r2, [pc, #0x15c]         ; 0225E660 5c219fe5
	lsr      r0, r5, #0x1f            ; 0225E664 a50fa0e1
	smull    r1, r3, r2, r5           ; 0225E668 9215c3e0
	add      r3, r0, r3, asr #5       ; 0225E66C c33280e0
	ldr      r0, [sb, #0x40]          ; 0225E670 400099e5
	add      r1, r3, r6               ; 0225E674 061083e0
	bl       ObjSetAnim               ; 0225E678 209af8eb
	b        .loc_0225E684            ; 0225E67C 000000ea
.loc_0225E680:
	bl       ObjFlagsSet              ; 0225E680 7f9af8eb
.loc_0225E684:
	cmp      r5, #0xa                 ; 0225E684 0a0055e3
	ldr      r0, [sb, #0x44]          ; 0225E688 440099e5
	mov      r1, #2                   ; 0225E68C 0210a0e3
	blt      .loc_0225E6D4            ; 0225E690 0f0000ba
	bl       ObjFlagsClear            ; 0225E694 849af8eb
	ldr      r2, [pc, #0x124]         ; 0225E698 24219fe5
	lsr      r0, r5, #0x1f            ; 0225E69C a50fa0e1
	smull    r1, r3, r2, r5           ; 0225E6A0 9215c3e0
	add      r3, r0, r3, asr #5       ; 0225E6A4 c33280e0
	mov      r2, #0x64                ; 0225E6A8 6420a0e3
	smull    r0, r1, r2, r3           ; 0225E6AC 9203c1e0
	sub      r3, r5, r0               ; 0225E6B0 003045e0
	ldr      r2, [pc, #0x10c]         ; 0225E6B4 0c219fe5
	lsr      r0, r3, #0x1f            ; 0225E6B8 a30fa0e1
	smull    r1, r3, r2, r3           ; 0225E6BC 9213c3e0
	add      r3, r0, r3, asr #2       ; 0225E6C0 433180e0
	ldr      r0, [sb, #0x44]          ; 0225E6C4 440099e5
	add      r1, r3, r6               ; 0225E6C8 061083e0
	bl       ObjSetAnim               ; 0225E6CC 0b9af8eb
	b        .loc_0225E6D8            ; 0225E6D0 000000ea
.loc_0225E6D4:
	bl       ObjFlagsSet              ; 0225E6D4 6a9af8eb
.loc_0225E6D8:
	ldr      r2, [pc, #0xe8]          ; 0225E6D8 e8209fe5
	lsr      r0, r5, #0x1f            ; 0225E6DC a50fa0e1
	smull    r1, r3, r2, r5           ; 0225E6E0 9215c3e0
	add      r3, r0, r3, asr #2       ; 0225E6E4 433180e0
	mov      r2, #0xa                 ; 0225E6E8 0a20a0e3
	smull    r0, r1, r2, r3           ; 0225E6EC 9203c1e0
	sub      r3, r5, r0               ; 0225E6F0 003045e0
	ldr      r0, [sb, #0x48]          ; 0225E6F4 480099e5
	add      r1, r3, r6               ; 0225E6F8 061083e0
	bl       ObjSetAnim               ; 0225E6FC ff99f8eb
	ldr      r0, [sb, #0x48]          ; 0225E700 480099e5
	mov      r1, #2                   ; 0225E704 0210a0e3
	bl       ObjFlagsClear            ; 0225E708 679af8eb
	cmp      r8, #0                   ; 0225E70C 000058e3
	mov      r0, sb                   ; 0225E710 0900a0e1
	bne      .loc_0225E72C            ; 0225E714 0400001a
	bl       Sub_0225BBF0             ; 0225E718 34f5ffeb
	mov      r0, sb                   ; 0225E71C 0900a0e1
	mov      r1, r7                   ; 0225E720 0710a0e1
	bl       Sub_0225B9D8             ; 0225E724 abf4ffeb
	b        .loc_0225E730            ; 0225E728 000000ea
.loc_0225E72C:
	bl       Sub_0225BEB0             ; 0225E72C dff5ffeb
.loc_0225E730:
	ldr      r0, [sb, #0x4c]          ; 0225E730 4c0099e5
	mov      r1, r4                   ; 0225E734 0410a0e1
	bl       ObjFlagsClear            ; 0225E738 5b9af8eb
	ldr      r0, [sb, #0x30]          ; 0225E73C 300099e5
	sub      r1, r4, #3               ; 0225E740 031044e2
	cmp      r0, r1                   ; 0225E744 010050e1
	beq      .loc_0225E7B0            ; 0225E748 1800000a
	mov      r1, r4                   ; 0225E74C 0410a0e1
	bl       ObjFlagsClear            ; 0225E750 559af8eb
	ldr      r0, [sb, #0x34]          ; 0225E754 340099e5
	mov      r1, r4                   ; 0225E758 0410a0e1
	bl       ObjFlagsClear            ; 0225E75C 529af8eb
	b        .loc_0225E7B0            ; 0225E760 120000ea
.loc_0225E764:
	mov      r5, #0                   ; 0225E764 0050a0e3
.loc_0225E768:
	add      r0, sb, r5, lsl #2       ; 0225E768 050189e0
	ldr      r0, [r0, #0x40]          ; 0225E76C 400090e5
	mov      r1, r4                   ; 0225E770 0410a0e1
	bl       ObjFlagsSet              ; 0225E774 429af8eb
	add      r5, r5, #1               ; 0225E778 015085e2
	cmp      r5, #3                   ; 0225E77C 030055e3
	blt      .loc_0225E768            ; 0225E780 f8ffffba
	ldr      r0, [sb, #0x4c]          ; 0225E784 4c0099e5
	mov      r1, r4                   ; 0225E788 0410a0e1
	bl       ObjFlagsSet              ; 0225E78C 3c9af8eb
	ldr      r0, [sb, #0x30]          ; 0225E790 300099e5
	mov      r1, r4                   ; 0225E794 0410a0e1
	bl       ObjFlagsSet              ; 0225E798 399af8eb
	ldr      r0, [sb, #0x34]          ; 0225E79C 340099e5
	mov      r1, r4                   ; 0225E7A0 0410a0e1
	bl       ObjFlagsSet              ; 0225E7A4 369af8eb
	ldr      r0, [sb, #0x78]          ; 0225E7A8 780099e5
	bl       Memcpy_0225B8AC          ; 0225E7AC 3ef4ffeb
.loc_0225E7B0:
	ldr      r0, [sb, #0x50]          ; 0225E7B0 500099e5
	str      r0, [sb, #0x58]          ; 0225E7B4 580089e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225E7B8 f883bde8
	.word    0x55555556          ; 0225E7BC
	.word    0x88888889          ; 0225E7C0
	.word    0x51EB851F          ; 0225E7C4
	.word    0x66666667          ; 0225E7C8


Display_0225E7CC::
; General logic (not yet identified)
; arm at 0x0225E7CC, 0x24 bytes, class: display
; calls: Thunk_02256558, Sub_0225B168, Display_0225E7F0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225E7CC 08402de9
	bl       Thunk_02256558           ; 0225E7D0 60dfffeb
	ldr      r0, [r0, #0x64]          ; 0225E7D4 640090e5
	bl       Sub_0225B168             ; 0225E7D8 62f2ffeb
	ldr      r0, [pc, #8]             ; 0225E7DC 08009fe5
	ldr      r0, [r0]                 ; 0225E7E0 000090e5
	bl       Display_0225E7F0         ; 0225E7E4 010000eb
	pop      {r3, pc}                 ; 0225E7E8 0880bde8
	.word    0x02263EA4          ; 0225E7EC


Display_0225E7F0::
; Accesses hardware: Engine B display regs
; arm at 0x0225E7F0, 0x64 bytes, class: display
; calls: Sub_0225E588
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0225E7F0 18402de9
	sub      sp, sp, #0xc             ; 0225E7F4 0cd04de2
	ldr      r1, [r0, #0x1c]          ; 0225E7F8 1c1090e5
	mov      r4, #1                   ; 0225E7FC 0140a0e3
	orr      r2, r1, #0x800           ; 0225E800 022b81e3
	mov      r1, r4                   ; 0225E804 0410a0e1
	str      r2, [r0, #0x1c]          ; 0225E808 1c2080e5
	bl       Sub_0225E588             ; 0225E80C 5dffffeb
	mov      ip, #0                   ; 0225E810 00c0a0e3
	str      ip, [sp]                 ; 0225E814 00c08de5
	str      ip, [sp, #4]             ; 0225E818 04c08de5
	mov      r0, r4                   ; 0225E81C 0400a0e1
	mov      r3, r4                   ; 0225E820 0430a0e1
	mov      r1, #3                   ; 0225E824 0310a0e3
	mov      r2, #0x62                ; 0225E828 6220a0e3
	str      ip, [sp, #8]             ; 0225E82C 08c08de5
	bl       Sub_02087A48             ; 0225E830 84a4f8eb
	; HW: Engine B display regs
	ldr      r1, [pc, #0x14]          ; 0225E834 14109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 0225E838 000091e5
	bic      r0, r0, #0x1f00          ; 0225E83C 1f0cc0e3
	orr      r0, r0, #0x1900          ; 0225E840 190c80e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 0225E844 000081e5
	add      sp, sp, #0xc             ; 0225E848 0cd08de2
	pop      {r3, r4, pc}             ; 0225E84C 1880bde8
	; HW: Engine B display regs
	.word    0x04001000          ; 0225E850


Display_0225E854::
; Leaf function (calls nothing)
; arm at 0x0225E854, 0x18 bytes, class: display
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0225E854 08009fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 0225E858 08c09fe5
	ldr      r0, [r0]                 ; 0225E85C 000090e5
	bx       ip                       ; 0225E860 1cff2fe1
	.word    0x02263EA4          ; 0225E864
	; func pointer -> Display_0225E86C
	.word    0x0225E86C          ; 0225E868


Display_0225E86C::
; Accesses hardware: Engine B display regs
; Uses multiply instructions
; arm at 0x0225E86C, 0x94 bytes, class: display
; calls: Thunk_02256558, Sub_0225E9B4, Sub_0225E9E8, Sub_0225E588, Sub_0225C68C
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0225E86C 30402de9
	sub      sp, sp, #0xc             ; 0225E870 0cd04de2
	mov      r5, r0                   ; 0225E874 0050a0e1
	bl       Thunk_02256558           ; 0225E878 36dfffeb
	ldr      r4, [r0, #0x64]          ; 0225E87C 644090e5
	mov      r0, #0x3c                ; 0225E880 3c00a0e3
	ldrsh    r1, [r4, #0x1e]          ; 0225E884 fe11d4e1
	smulbb   r0, r1, r0               ; 0225E888 810060e1
	bl       Sub_0225E9B4             ; 0225E88C 480000eb
	ldr      r0, [r4, #0x2c]          ; 0225E890 2c0094e5
	bl       Sub_0225E9E8             ; 0225E894 530000eb
	ldr      r1, [r5, #0x1c]          ; 0225E898 1c1095e5
	mov      r0, r5                   ; 0225E89C 0500a0e1
	bic      r1, r1, #0x800           ; 0225E8A0 021bc1e3
	str      r1, [r5, #0x1c]          ; 0225E8A4 1c1085e5
	mov      r4, #1                   ; 0225E8A8 0140a0e3
	mov      r1, r4                   ; 0225E8AC 0410a0e1
	bl       Sub_0225E588             ; 0225E8B0 34ffffeb
	mov      r0, r5                   ; 0225E8B4 0500a0e1
	bl       Sub_0225C68C             ; 0225E8B8 73f7ffeb
	mov      r0, #0                   ; 0225E8BC 0000a0e3
	str      r0, [sp]                 ; 0225E8C0 00008de5
	str      r0, [sp, #4]             ; 0225E8C4 04008de5
	str      r0, [sp, #8]             ; 0225E8C8 08008de5
	mov      r0, r4                   ; 0225E8CC 0400a0e1
	mov      r3, r4                   ; 0225E8D0 0430a0e1
	mov      r1, #3                   ; 0225E8D4 0310a0e3
	mov      r2, #0x65                ; 0225E8D8 6520a0e3
	bl       Sub_02087A48             ; 0225E8DC 59a4f8eb
	; HW: Engine B display regs
	ldr      r1, [pc, #0x14]          ; 0225E8E0 14109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 0225E8E4 000091e5
	bic      r0, r0, #0x1f00          ; 0225E8E8 1f0cc0e3
	orr      r0, r0, #0x1f00          ; 0225E8EC 1f0c80e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 0225E8F0 000081e5
	add      sp, sp, #0xc             ; 0225E8F4 0cd08de2
	pop      {r4, r5, pc}             ; 0225E8F8 3080bde8
	; HW: Engine B display regs
	.word    0x04001000          ; 0225E8FC

