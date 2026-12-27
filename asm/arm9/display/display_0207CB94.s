; display/display_0207CB94.s  0x0207CB94-0x0207D174  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_0207CB94::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; arm at 0x0207CB94, 0x204 bytes, class: display
; calls: Thunk_02004548, Thunk_02004558
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0207CB94 f8432de9
	sub      sp, sp, #0x18            ; 0207CB98 18d04de2
	movs     sb, r0                   ; 0207CB9C 0090b0e1
	mov      r8, r1                   ; 0207CBA0 0180a0e1
	mvn      r5, #0                   ; 0207CBA4 0050e0e3
	bne      .loc_0207CBD8            ; 0207CBA8 0a00001a
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 0207CBAC 0103a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r0]                 ; 0207CBB0 001090e5
	mov      r7, #1                   ; 0207CBB4 0170a0e3
	lsl      r0, r1, #0x1c            ; 0207CBB8 010ea0e1
	lsl      r1, r1, #0x1d            ; 0207CBBC 811ea0e1
	lsr      r0, r0, #0x1f            ; 0207CBC0 a00fa0e1
	cmp      r0, #1                   ; 0207CBC4 010050e3
	lsr      r4, r1, #0x1d            ; 0207CBC8 a14ea0e1
	movne    r7, #0                   ; 0207CBCC 0070a013
	bl       Thunk_02004548           ; 0207CBD0 5c1efeeb
	b        .loc_0207CBF0            ; 0207CBD4 050000ea
.loc_0207CBD8:
	; HW: Engine B display regs
	ldr      r0, [pc, #0x19c]         ; 0207CBD8 9c019fe5
	mov      r7, #0                   ; 0207CBDC 0070a0e3
	ldr      r0, [r0]                 ; 0207CBE0 000090e5
	lsl      r0, r0, #0x1d            ; 0207CBE4 800ea0e1
	lsr      r4, r0, #0x1d            ; 0207CBE8 a04ea0e1
	bl       Thunk_02004558           ; 0207CBEC 591efeeb
.loc_0207CBF0:
	mov      r6, r0                   ; 0207CBF0 0060a0e1
	cmp      r8, #3                   ; 0207CBF4 030058e3
	addls    pc, pc, r8, lsl #2       ; 0207CBF8 08f18f90
	b        .loc_0207CD70            ; 0207CBFC 5b0000ea
.loc_0207CC00:
	b        .loc_0207CC10            ; 0207CC00 020000ea
.loc_0207CC04:
	b        .loc_0207CC4C            ; 0207CC04 100000ea
.loc_0207CC08:
	b        .loc_0207CC8C            ; 0207CC08 1f0000ea
.loc_0207CC0C:
	b        .loc_0207CCFC            ; 0207CC0C 3a0000ea
.loc_0207CC10:
	cmp      r4, #6                   ; 0207CC10 060054e3
	beq      .loc_0207CD70            ; 0207CC14 5500000a
	cmp      r7, #0                   ; 0207CC18 000057e3
	bne      .loc_0207CD70            ; 0207CC1C 5300001a
	; ptr 0x02151B04
	ldr      r0, [pc, #0x158]         ; 0207CC20 58019fe5
	ldr      r0, [r0, sb, lsl #2]     ; 0207CC24 090190e7
	blx      r0                       ; 0207CC28 30ff2fe1
	strh     r0, [sp, #6]             ; 0207CC2C b600cde1
	ldrh     r1, [sp, #6]             ; 0207CC30 b610dde1
	lsl      r0, r1, #0x18            ; 0207CC34 010ca0e1
	lsrs     r0, r0, #0x1f            ; 0207CC38 a00fb0e1
	strh     r1, [sp, #0xe]           ; 0207CC3C be10cde1
	moveq    r5, #0                   ; 0207CC40 0050a003
	beq      .loc_0207CD70            ; 0207CC44 4900000a
	b        .loc_0207CC7C            ; 0207CC48 0b0000ea
.loc_0207CC4C:
	cmp      r4, #6                   ; 0207CC4C 060054e3
	beq      .loc_0207CD70            ; 0207CC50 4600000a
	; ptr 0x02151AFC
	ldr      r0, [pc, #0x128]         ; 0207CC54 28019fe5
	ldr      r0, [r0, sb, lsl #2]     ; 0207CC58 090190e7
	blx      r0                       ; 0207CC5C 30ff2fe1
	strh     r0, [sp, #4]             ; 0207CC60 b400cde1
	ldrh     r1, [sp, #4]             ; 0207CC64 b410dde1
	lsl      r0, r1, #0x18            ; 0207CC68 010ca0e1
	lsrs     r0, r0, #0x1f            ; 0207CC6C a00fb0e1
	strh     r1, [sp, #0xc]           ; 0207CC70 bc10cde1
	moveq    r5, #0                   ; 0207CC74 0050a003
	beq      .loc_0207CD70            ; 0207CC78 3c00000a
.loc_0207CC7C:
	cmp      r6, #0                   ; 0207CC7C 000056e3
	moveq    r5, #1                   ; 0207CC80 0150a003
	movne    r5, #2                   ; 0207CC84 0250a013
	b        .loc_0207CD70            ; 0207CC88 380000ea
.loc_0207CC8C:
	cmp      r4, #0                   ; 0207CC8C 000054e3
	cmpne    r4, #1                   ; 0207CC90 01005413
	beq      .loc_0207CCA0            ; 0207CC94 0100000a
	cmp      r4, #3                   ; 0207CC98 030054e3
	bne      .loc_0207CCDC            ; 0207CC9C 0e00001a
.loc_0207CCA0:
	; ptr 0x02151AEC
	ldr      r0, [pc, #0xe0]          ; 0207CCA0 e0009fe5
	ldr      r0, [r0, sb, lsl #2]     ; 0207CCA4 090190e7
	blx      r0                       ; 0207CCA8 30ff2fe1
	strh     r0, [sp, #2]             ; 0207CCAC b200cde1
	ldrh     r1, [sp, #2]             ; 0207CCB0 b210dde1
	lsl      r0, r1, #0x18            ; 0207CCB4 010ca0e1
	lsrs     r0, r0, #0x1f            ; 0207CCB8 a00fb0e1
	strh     r1, [sp, #0xa]           ; 0207CCBC ba10cde1
	moveq    r5, #0                   ; 0207CCC0 0050a003
	beq      .loc_0207CD70            ; 0207CCC4 2900000a
	mov      r0, #1                   ; 0207CCC8 0100a0e3
	cmp      r6, #0                   ; 0207CCCC 000056e3
	add      sp, sp, #0x18            ; 0207CCD0 18d08de2
	movne    r0, #2                   ; 0207CCD4 0200a013
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207CCD8 f883bde8
.loc_0207CCDC:
	cmp      r4, #2                   ; 0207CCDC 020054e3
	cmpne    r4, #4                   ; 0207CCE0 04005413
	moveq    r5, #3                   ; 0207CCE4 0350a003
	beq      .loc_0207CD70            ; 0207CCE8 2000000a
	cmp      r4, #5                   ; 0207CCEC 050054e3
	bne      .loc_0207CD70            ; 0207CCF0 1e00001a
	; ptr 0x02151AF4
	ldr      r0, [pc, #0x90]          ; 0207CCF4 90009fe5
	b        .loc_0207CD60            ; 0207CCF8 180000ea
.loc_0207CCFC:
	cmp      r4, #0                   ; 0207CCFC 000054e3
	bne      .loc_0207CD40            ; 0207CD00 0e00001a
	; ptr 0x02151ACC
	ldr      r0, [pc, #0x84]          ; 0207CD04 84009fe5
	ldr      r0, [r0, sb, lsl #2]     ; 0207CD08 090190e7
	blx      r0                       ; 0207CD0C 30ff2fe1
	strh     r0, [sp]                 ; 0207CD10 b000cde1
	ldrh     r1, [sp]                 ; 0207CD14 b010dde1
	lsl      r0, r1, #0x18            ; 0207CD18 010ca0e1
	lsrs     r0, r0, #0x1f            ; 0207CD1C a00fb0e1
	strh     r1, [sp, #8]             ; 0207CD20 b810cde1
	moveq    r5, #0                   ; 0207CD24 0050a003
	beq      .loc_0207CD70            ; 0207CD28 1000000a
	mov      r0, #1                   ; 0207CD2C 0100a0e3
	cmp      r6, #0                   ; 0207CD30 000056e3
	add      sp, sp, #0x18            ; 0207CD34 18d08de2
	movne    r0, #2                   ; 0207CD38 0200a013
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207CD3C f883bde8
.loc_0207CD40:
	sub      r0, r4, #1               ; 0207CD40 010044e2
	cmp      r0, #1                   ; 0207CD44 010050e3
	movls    r5, #3                   ; 0207CD48 0350a093
	bls      .loc_0207CD70            ; 0207CD4C 0700009a
	sub      r0, r4, #3               ; 0207CD50 030044e2
	cmp      r0, #2                   ; 0207CD54 020050e3
	bhi      .loc_0207CD70            ; 0207CD58 0400008a
	; ptr 0x02151AD4
	ldr      r0, [pc, #0x30]          ; 0207CD5C 30009fe5
.loc_0207CD60:
	ldr      r0, [r0, sb, lsl #2]     ; 0207CD60 090190e7
	blx      r0                       ; 0207CD64 30ff2fe1
	cmp      r0, #0                   ; 0207CD68 000050e3
	moveq    r5, #4                   ; 0207CD6C 0450a003
.loc_0207CD70:
	mov      r0, r5                   ; 0207CD70 0500a0e1
	add      sp, sp, #0x18            ; 0207CD74 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207CD78 f883bde8
	; HW: Engine B display regs
	.word    0x04001000          ; 0207CD7C
	.word    0x02151B04          ; 0207CD80
	.word    0x02151AFC          ; 0207CD84
	.word    0x02151AEC          ; 0207CD88
	.word    0x02151AF4          ; 0207CD8C
	.word    0x02151ACC          ; 0207CD90
	.word    0x02151AD4          ; 0207CD94


Display_0207CD98::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0207CD98, 0x1E0 bytes, class: display
; calls: Display_0207CB94
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207CD98 f8402de9
	sub      sp, sp, #0x20            ; 0207CD9C 20d04de2
	movs     r7, r0                   ; 0207CDA0 0070b0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	moveq    r0, #0x4000000           ; 0207CDA4 0103a003
	ldreq    r0, [r0]                 ; 0207CDA8 00009005
	mov      r6, r1                   ; 0207CDAC 0160a0e1
	andeq    r0, r0, #0x7000000       ; 0207CDB0 07040002
	mov      r5, #0                   ; 0207CDB4 0050a0e3
	lsreq    r0, r0, #0x18            ; 0207CDB8 200ca001
	lsleq    r5, r0, #0x10            ; 0207CDBC 0058a001
	mov      r0, r7                   ; 0207CDC0 0700a0e1
	mov      r1, r6                   ; 0207CDC4 0610a0e1
	mvn      r4, #0                   ; 0207CDC8 0040e0e3
	bl       Display_0207CB94         ; 0207CDCC 70ffffeb
	cmp      r6, #3                   ; 0207CDD0 030056e3
	addls    pc, pc, r6, lsl #2       ; 0207CDD4 06f18f90
	b        .loc_0207CF4C            ; 0207CDD8 5b0000ea
.loc_0207CDDC:
	b        .loc_0207CDEC            ; 0207CDDC 020000ea
.loc_0207CDE0:
	b        .loc_0207CE18            ; 0207CDE0 0c0000ea
.loc_0207CDE4:
	b        .loc_0207CE44            ; 0207CDE4 160000ea
.loc_0207CDE8:
	b        .loc_0207CEC8            ; 0207CDE8 360000ea
.loc_0207CDEC:
	cmp      r0, #0                   ; 0207CDEC 000050e3
	bne      .loc_0207CF4C            ; 0207CDF0 5500001a
	; ptr 0x02151B04
	ldr      r0, [pc, #0x15c]         ; 0207CDF4 5c019fe5
	ldr      r0, [r0, r7, lsl #2]     ; 0207CDF8 070190e7
	blx      r0                       ; 0207CDFC 30ff2fe1
	strh     r0, [sp, #0xe]           ; 0207CE00 be00cde1
	ldrh     r1, [sp, #0xe]           ; 0207CE04 be10dde1
	lsl      r0, r1, #0x1a            ; 0207CE08 010da0e1
	lsr      r0, r0, #0x1c            ; 0207CE0C 200ea0e1
	strh     r1, [sp, #0x1e]          ; 0207CE10 be11cde1
	b        .loc_0207CF48            ; 0207CE14 4b0000ea
.loc_0207CE18:
	cmp      r0, #0                   ; 0207CE18 000050e3
	bne      .loc_0207CF4C            ; 0207CE1C 4a00001a
	; ptr 0x02151AFC
	ldr      r0, [pc, #0x134]         ; 0207CE20 34019fe5
	ldr      r0, [r0, r7, lsl #2]     ; 0207CE24 070190e7
	blx      r0                       ; 0207CE28 30ff2fe1
	strh     r0, [sp, #0xc]           ; 0207CE2C bc00cde1
	ldrh     r1, [sp, #0xc]           ; 0207CE30 bc10dde1
	lsl      r0, r1, #0x1a            ; 0207CE34 010da0e1
	lsr      r0, r0, #0x1c            ; 0207CE38 200ea0e1
	strh     r1, [sp, #0x1c]          ; 0207CE3C bc11cde1
	b        .loc_0207CF48            ; 0207CE40 400000ea
.loc_0207CE44:
	cmp      r0, #2                   ; 0207CE44 020050e3
	bhi      .loc_0207CE70            ; 0207CE48 0800008a
	; ptr 0x02151AEC
	ldr      r0, [pc, #0x10c]         ; 0207CE4C 0c019fe5
	ldr      r0, [r0, r7, lsl #2]     ; 0207CE50 070190e7
	blx      r0                       ; 0207CE54 30ff2fe1
	strh     r0, [sp, #0xa]           ; 0207CE58 ba00cde1
	ldrh     r1, [sp, #0xa]           ; 0207CE5C ba10dde1
	lsl      r0, r1, #0x1a            ; 0207CE60 010da0e1
	lsr      r0, r0, #0x1c            ; 0207CE64 200ea0e1
	strh     r1, [sp, #0x1a]          ; 0207CE68 ba11cde1
	b        .loc_0207CF48            ; 0207CE6C 350000ea
.loc_0207CE70:
	cmp      r0, #3                   ; 0207CE70 030050e3
	bne      .loc_0207CE9C            ; 0207CE74 0800001a
	; ptr 0x02151AE4
	ldr      r0, [pc, #0xe4]          ; 0207CE78 e4009fe5
	ldr      r0, [r0, r7, lsl #2]     ; 0207CE7C 070190e7
	blx      r0                       ; 0207CE80 30ff2fe1
	strh     r0, [sp, #8]             ; 0207CE84 b800cde1
	ldrh     r1, [sp, #8]             ; 0207CE88 b810dde1
	lsl      r0, r1, #0x1a            ; 0207CE8C 010da0e1
	lsr      r0, r0, #0x1c            ; 0207CE90 200ea0e1
	strh     r1, [sp, #0x18]          ; 0207CE94 b811cde1
	b        .loc_0207CF48            ; 0207CE98 2a0000ea
.loc_0207CE9C:
	cmp      r0, #4                   ; 0207CE9C 040050e3
	bne      .loc_0207CF4C            ; 0207CEA0 2900001a
	; ptr 0x02151ADC
	ldr      r0, [pc, #0xbc]          ; 0207CEA4 bc009fe5
	ldr      r0, [r0, r7, lsl #2]     ; 0207CEA8 070190e7
	blx      r0                       ; 0207CEAC 30ff2fe1
	strh     r0, [sp, #6]             ; 0207CEB0 b600cde1
	ldrh     r1, [sp, #6]             ; 0207CEB4 b610dde1
	lsl      r0, r1, #0x1a            ; 0207CEB8 010da0e1
	lsr      r0, r0, #0x1c            ; 0207CEBC 200ea0e1
	strh     r1, [sp, #0x16]          ; 0207CEC0 b611cde1
	b        .loc_0207CF48            ; 0207CEC4 1f0000ea
.loc_0207CEC8:
	cmp      r0, #2                   ; 0207CEC8 020050e3
	bhi      .loc_0207CEF4            ; 0207CECC 0800008a
	; ptr 0x02151ACC
	ldr      r0, [pc, #0x94]          ; 0207CED0 94009fe5
	ldr      r0, [r0, r7, lsl #2]     ; 0207CED4 070190e7
	blx      r0                       ; 0207CED8 30ff2fe1
	strh     r0, [sp, #4]             ; 0207CEDC b400cde1
	ldrh     r1, [sp, #4]             ; 0207CEE0 b410dde1
	lsl      r0, r1, #0x1a            ; 0207CEE4 010da0e1
	lsr      r0, r0, #0x1c            ; 0207CEE8 200ea0e1
	strh     r1, [sp, #0x14]          ; 0207CEEC b411cde1
	b        .loc_0207CF48            ; 0207CEF0 140000ea
.loc_0207CEF4:
	cmp      r0, #3                   ; 0207CEF4 030050e3
	bne      .loc_0207CF20            ; 0207CEF8 0800001a
	; ptr 0x02151AC4
	ldr      r0, [pc, #0x6c]          ; 0207CEFC 6c009fe5
	ldr      r0, [r0, r7, lsl #2]     ; 0207CF00 070190e7
	blx      r0                       ; 0207CF04 30ff2fe1
	strh     r0, [sp, #2]             ; 0207CF08 b200cde1
	ldrh     r1, [sp, #2]             ; 0207CF0C b210dde1
	lsl      r0, r1, #0x1a            ; 0207CF10 010da0e1
	lsr      r0, r0, #0x1c            ; 0207CF14 200ea0e1
	strh     r1, [sp, #0x12]          ; 0207CF18 b211cde1
	b        .loc_0207CF48            ; 0207CF1C 090000ea
.loc_0207CF20:
	cmp      r0, #4                   ; 0207CF20 040050e3
	bne      .loc_0207CF4C            ; 0207CF24 0800001a
	; ptr 0x02151ABC
	ldr      r0, [pc, #0x44]          ; 0207CF28 44009fe5
	ldr      r0, [r0, r7, lsl #2]     ; 0207CF2C 070190e7
	blx      r0                       ; 0207CF30 30ff2fe1
	strh     r0, [sp]                 ; 0207CF34 b000cde1
	ldrh     r1, [sp]                 ; 0207CF38 b010dde1
	lsl      r0, r1, #0x1a            ; 0207CF3C 010da0e1
	lsr      r0, r0, #0x1c            ; 0207CF40 200ea0e1
	strh     r1, [sp, #0x10]          ; 0207CF44 b011cde1
.loc_0207CF48:
	add      r4, r5, r0, lsl #14      ; 0207CF48 004785e0
.loc_0207CF4C:
	mov      r0, r4                   ; 0207CF4C 0400a0e1
	add      sp, sp, #0x20            ; 0207CF50 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0207CF54 f880bde8
	.word    0x02151B04          ; 0207CF58
	.word    0x02151AFC          ; 0207CF5C
	.word    0x02151AEC          ; 0207CF60
	.word    0x02151AE4          ; 0207CF64
	.word    0x02151ADC          ; 0207CF68
	.word    0x02151ACC          ; 0207CF6C
	.word    0x02151AC4          ; 0207CF70
	.word    0x02151ABC          ; 0207CF74


Display_0207CF78::
; Contains a loop
; arm at 0x0207CF78, 0x1FC bytes, class: display
; calls: Display_0207CB94
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207CF78 f8402de9
	sub      sp, sp, #0x20            ; 0207CF7C 20d04de2
	mov      r7, r1                   ; 0207CF80 0170a0e1
	mov      r5, r0                   ; 0207CF84 0050a0e1
	mvn      r6, #0                   ; 0207CF88 0060e0e3
	bl       Display_0207CB94         ; 0207CF8C 00ffffeb
	mov      r4, r0                   ; 0207CF90 0040a0e1
	cmp      r7, #3                   ; 0207CF94 030057e3
	addls    pc, pc, r7, lsl #2       ; 0207CF98 07f18f90
	b        .loc_0207D13C            ; 0207CF9C 660000ea
.loc_0207CFA0:
	b        .loc_0207CFB0            ; 0207CFA0 020000ea
.loc_0207CFA4:
	b        .loc_0207CFE4            ; 0207CFA4 0e0000ea
.loc_0207CFA8:
	b        .loc_0207D014            ; 0207CFA8 190000ea
.loc_0207CFAC:
	b        .loc_0207D0A8            ; 0207CFAC 3d0000ea
.loc_0207CFB0:
	cmp      r4, #0                   ; 0207CFB0 000054e3
	bne      .loc_0207D13C            ; 0207CFB4 6000001a
	; ptr 0x02151B04
	ldr      r0, [pc, #0x188]         ; 0207CFB8 88019fe5
	ldr      r0, [r0, r5, lsl #2]     ; 0207CFBC 050190e7
	blx      r0                       ; 0207CFC0 30ff2fe1
	strh     r0, [sp, #0xe]           ; 0207CFC4 be00cde1
	ldrh     r2, [sp, #0xe]           ; 0207CFC8 be20dde1
	; ptr 0x0211D110
	ldr      r0, [pc, #0x178]         ; 0207CFCC 78019fe5
	lsl      r1, r2, #0x10            ; 0207CFD0 0218a0e1
	lsr      r1, r1, #0x1e            ; 0207CFD4 211fa0e1
	strh     r2, [sp, #0x1e]          ; 0207CFD8 be21cde1
.loc_0207CFDC:
	ldr      r6, [r0, r1, lsl #2]     ; 0207CFDC 016190e7
	b        .loc_0207D13C            ; 0207CFE0 550000ea
.loc_0207CFE4:
	cmp      r4, #0                   ; 0207CFE4 000054e3
	bne      .loc_0207D13C            ; 0207CFE8 5300001a
	; ptr 0x02151AFC
	ldr      r0, [pc, #0x15c]         ; 0207CFEC 5c019fe5
	ldr      r0, [r0, r5, lsl #2]     ; 0207CFF0 050190e7
	blx      r0                       ; 0207CFF4 30ff2fe1
	strh     r0, [sp, #0xc]           ; 0207CFF8 bc00cde1
	ldrh     r2, [sp, #0xc]           ; 0207CFFC bc20dde1
	; ptr 0x0211D110
	ldr      r0, [pc, #0x144]         ; 0207D000 44019fe5
	lsl      r1, r2, #0x10            ; 0207D004 0218a0e1
	lsr      r1, r1, #0x1e            ; 0207D008 211fa0e1
	strh     r2, [sp, #0x1c]          ; 0207D00C bc21cde1
	b        .loc_0207CFDC            ; 0207D010 f1ffffea
.loc_0207D014:
	cmp      r4, #2                   ; 0207D014 020054e3
	bhi      .loc_0207D048            ; 0207D018 0a00008a
	; ptr 0x02151AEC
	ldr      r0, [pc, #0x130]         ; 0207D01C 30019fe5
	ldr      r0, [r0, r5, lsl #2]     ; 0207D020 050190e7
	blx      r0                       ; 0207D024 30ff2fe1
	strh     r0, [sp, #0xa]           ; 0207D028 ba00cde1
	ldrh     r3, [sp, #0xa]           ; 0207D02C ba30dde1
	; ptr 0x0211D110
	ldr      r2, [pc, #0x114]         ; 0207D030 14219fe5
	lsl      r0, r3, #0x10            ; 0207D034 0308a0e1
	lsr      r1, r0, #0x1e            ; 0207D038 201fa0e1
	add      r0, r2, r4, lsl #4       ; 0207D03C 040282e0
	strh     r3, [sp, #0x1a]          ; 0207D040 ba31cde1
	b        .loc_0207CFDC            ; 0207D044 e4ffffea
.loc_0207D048:
	cmp      r4, #3                   ; 0207D048 030054e3
	bne      .loc_0207D078            ; 0207D04C 0900001a
	; ptr 0x02151AE4
	ldr      r0, [pc, #0x100]         ; 0207D050 00019fe5
	ldr      r0, [r0, r5, lsl #2]     ; 0207D054 050190e7
	blx      r0                       ; 0207D058 30ff2fe1
	strh     r0, [sp, #8]             ; 0207D05C b800cde1
	ldrh     r2, [sp, #8]             ; 0207D060 b820dde1
	; ptr 0x0211D140
	ldr      r0, [pc, #0xf0]          ; 0207D064 f0009fe5
	lsl      r1, r2, #0x10            ; 0207D068 0218a0e1
	lsr      r1, r1, #0x1e            ; 0207D06C 211fa0e1
	strh     r2, [sp, #0x18]          ; 0207D070 b821cde1
	b        .loc_0207CFDC            ; 0207D074 d8ffffea
.loc_0207D078:
	cmp      r4, #4                   ; 0207D078 040054e3
	bne      .loc_0207D13C            ; 0207D07C 2e00001a
	; ptr 0x02151ADC
	ldr      r0, [pc, #0xd8]          ; 0207D080 d8009fe5
	ldr      r0, [r0, r5, lsl #2]     ; 0207D084 050190e7
	blx      r0                       ; 0207D088 30ff2fe1
	strh     r0, [sp, #6]             ; 0207D08C b600cde1
	ldrh     r2, [sp, #6]             ; 0207D090 b620dde1
	; ptr 0x0211D150
	ldr      r0, [pc, #0xc8]          ; 0207D094 c8009fe5
	lsl      r1, r2, #0x10            ; 0207D098 0218a0e1
	lsr      r1, r1, #0x1e            ; 0207D09C 211fa0e1
	strh     r2, [sp, #0x16]          ; 0207D0A0 b621cde1
	b        .loc_0207CFDC            ; 0207D0A4 ccffffea
.loc_0207D0A8:
	cmp      r4, #2                   ; 0207D0A8 020054e3
	bhi      .loc_0207D0DC            ; 0207D0AC 0a00008a
	; ptr 0x02151ACC
	ldr      r0, [pc, #0xb0]          ; 0207D0B0 b0009fe5
	ldr      r0, [r0, r5, lsl #2]     ; 0207D0B4 050190e7
	blx      r0                       ; 0207D0B8 30ff2fe1
	strh     r0, [sp, #4]             ; 0207D0BC b400cde1
	ldrh     r3, [sp, #4]             ; 0207D0C0 b430dde1
	; ptr 0x0211D110
	ldr      r2, [pc, #0x80]          ; 0207D0C4 80209fe5
	lsl      r0, r3, #0x10            ; 0207D0C8 0308a0e1
	lsr      r1, r0, #0x1e            ; 0207D0CC 201fa0e1
	add      r0, r2, r4, lsl #4       ; 0207D0D0 040282e0
	strh     r3, [sp, #0x14]          ; 0207D0D4 b431cde1
	b        .loc_0207CFDC            ; 0207D0D8 bfffffea
.loc_0207D0DC:
	cmp      r4, #3                   ; 0207D0DC 030054e3
	bne      .loc_0207D10C            ; 0207D0E0 0900001a
	; ptr 0x02151AC4
	ldr      r0, [pc, #0x80]          ; 0207D0E4 80009fe5
	ldr      r0, [r0, r5, lsl #2]     ; 0207D0E8 050190e7
	blx      r0                       ; 0207D0EC 30ff2fe1
	strh     r0, [sp, #2]             ; 0207D0F0 b200cde1
	ldrh     r2, [sp, #2]             ; 0207D0F4 b220dde1
	; ptr 0x0211D140
	ldr      r0, [pc, #0x5c]          ; 0207D0F8 5c009fe5
	lsl      r1, r2, #0x10            ; 0207D0FC 0218a0e1
	lsr      r1, r1, #0x1e            ; 0207D100 211fa0e1
	strh     r2, [sp, #0x12]          ; 0207D104 b221cde1
	b        .loc_0207CFDC            ; 0207D108 b3ffffea
.loc_0207D10C:
	cmp      r4, #4                   ; 0207D10C 040054e3
	bne      .loc_0207D13C            ; 0207D110 0900001a
	; ptr 0x02151ABC
	ldr      r0, [pc, #0x54]          ; 0207D114 54009fe5
	ldr      r0, [r0, r5, lsl #2]     ; 0207D118 050190e7
	blx      r0                       ; 0207D11C 30ff2fe1
	strh     r0, [sp]                 ; 0207D120 b000cde1
	ldrh     r2, [sp]                 ; 0207D124 b020dde1
	; ptr 0x0211D150
	ldr      r0, [pc, #0x34]          ; 0207D128 34009fe5
	lsl      r1, r2, #0x10            ; 0207D12C 0218a0e1
	lsr      r1, r1, #0x1e            ; 0207D130 211fa0e1
	ldr      r6, [r0, r1, lsl #2]     ; 0207D134 016190e7
	strh     r2, [sp, #0x10]          ; 0207D138 b021cde1
.loc_0207D13C:
	mov      r0, r6                   ; 0207D13C 0600a0e1
	add      sp, sp, #0x20            ; 0207D140 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0207D144 f880bde8
	.word    0x02151B04          ; 0207D148
	.word    0x0211D110          ; 0207D14C
	.word    0x02151AFC          ; 0207D150
	.word    0x02151AEC          ; 0207D154
	.word    0x02151AE4          ; 0207D158
	.word    0x0211D140          ; 0207D15C
	.word    0x02151ADC          ; 0207D160
	.word    0x0211D150          ; 0207D164
	.word    0x02151ACC          ; 0207D168
	.word    0x02151AC4          ; 0207D16C
	.word    0x02151ABC          ; 0207D170

