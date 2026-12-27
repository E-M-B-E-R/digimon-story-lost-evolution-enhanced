; format/format_0226C914.s  0x0226C914-0x0226DD38  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_0226C914::
; General logic (not yet identified)
; arm at 0x0226C914, 0x10 bytes, class: format
; calls: NetStepWlA
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0226C914 08402de9
	bl       TaskGetCurrent           ; 0226C918 0832f8eb
	bl       NetStepWlA               ; 0226C91C 200000eb
	pop      {r3, pc}                 ; 0226C920 0880bde8


Format_0226C924::
; General logic (not yet identified)
; arm at 0x0226C924, 0x80 bytes, class: format
; calls: Sub_02266B3C, Sub_0226A0C4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226C924 38402de9
	bl       TaskGetCurrent           ; 0226C928 0432f8eb
	mov      r4, r0                   ; 0226C92C 0040a0e1
	ldr      r5, [r4, #0x60]          ; 0226C930 605094e5
	cmp      r5, #0                   ; 0226C934 000055e3
	beq      .loc_0226C95C            ; 0226C938 0700000a
	beq      .loc_0226C944            ; 0226C93C 0000000a
	bl       AllocCountDec            ; 0226C940 fa35f8eb
.loc_0226C944:
	ldr      r0, [pc, #0x50]          ; 0226C944 50009fe5
	mov      r1, r5                   ; 0226C948 0510a0e1
	ldr      r0, [r0]                 ; 0226C94C 000090e5
	bl       HeapFree                 ; 0226C950 69eff6eb
	mov      r0, #0                   ; 0226C954 0000a0e3
	str      r0, [r4, #0x60]          ; 0226C958 600084e5
.loc_0226C95C:
	ldr      r0, [r4, #0x34]          ; 0226C95C 340094e5
	cmp      r0, #2                   ; 0226C960 020050e3
	bne      .loc_0226C978            ; 0226C964 0300001a
	mov      r0, #0                   ; 0226C968 0000a0e3
	mov      r1, r0                   ; 0226C96C 0010a0e1
	sub      r2, r0, #1               ; 0226C970 012040e2
	bl       Sub_02266B3C             ; 0226C974 70e8ffeb
.loc_0226C978:
	bl       Sub_0226A0C4             ; 0226C978 d1f5ffeb
	bl       Display_02083B54         ; 0226C97C 745cf8eb
	ldr      r2, [r4, #0x34]          ; 0226C980 342094e5
	ldr      r1, [r4, #0x38]          ; 0226C984 381094e5
	ldr      r0, [pc, #0x10]          ; 0226C988 10009fe5
	str      r2, [r1]                 ; 0226C98C 002081e5
	mov      r1, #0                   ; 0226C990 0010a0e3
	str      r1, [r0]                 ; 0226C994 001080e5
	pop      {r3, r4, r5, pc}         ; 0226C998 3880bde8
	.word    0x02173614          ; 0226C99C
	.word    0x02278364          ; 0226C9A0


NetStepWlA::
; References strings: "wlStep=%d"
; Contains a loop
; arm at 0x0226C9A4, 0xFE4 bytes, class: format
; calls: Sub_0226AFE8, Sub_0226A11C, NetSub_02266C1C, NetSub_02266C5C, NetSub_0226AF08, NetSub_02266CA8, Sub_0226AE7C, NetSub_02266D6C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0226C9A4 f04f2de9
	sub      sp, sp, #0xbc            ; 0226C9A8 bcd04de2
	; ptr 0x022747F0
	ldr      r1, [pc, #0xf80]         ; 0226C9AC 801f9fe5
	add      r3, sp, #0xc             ; 0226C9B0 0c308de2
	mov      sl, r0                   ; 0226C9B4 00a0a0e1
	ldm      r1, {r0, r1, r2}         ; 0226C9B8 070091e8
	stm      r3, {r0, r1, r2}         ; 0226C9BC 070083e8
	mov      sb, #0                   ; 0226C9C0 0090a0e3
	mov      r8, #0x14                ; 0226C9C4 1480a0e3
	ldr      r3, [sl, #0x1c]          ; 0226C9C8 1c309ae5
	; string "wlStep=%d"
	ldr      r2, [pc, #0xf64]         ; 0226C9CC 642f9fe5
	mov      r0, sb                   ; 0226C9D0 0900a0e1
	mov      r1, r8                   ; 0226C9D4 0810a0e1
	mov      r5, #2                   ; 0226C9D8 0250a0e3
	mov      r7, #1                   ; 0226C9DC 0170a0e3
	bl       Thunk_0207B40C           ; 0226C9E0 893af8eb
	ldr      r0, [sl, #0x1c]          ; 0226C9E4 1c009ae5
	add      r1, r8, #0xc80           ; 0226C9E8 321d88e2
	cmp      r0, r1                   ; 0226C9EC 010050e1
	bgt      .loc_0226CB1C            ; 0226C9F0 490000ca
	cmp      r0, r1                   ; 0226C9F4 010050e1
	mov      r6, #3                   ; 0226C9F8 0360a0e3
	ldrge    r4, [pc, #0xf38]         ; 0226C9FC 384f9fa5
	bge      .loc_0226D374            ; 0226CA00 5b0200aa
	cmp      r0, #0x7d0               ; 0226CA04 7d0e50e3
	mov      fp, #0x3e8               ; 0226CA08 fabfa0e3
	bgt      .loc_0226CA80            ; 0226CA0C 1b0000ca
	cmp      r0, #0x7d0               ; 0226CA10 7d0e50e3
	ldr      r4, [pc, #0xf24]         ; 0226CA14 244f9fe5
	bge      .loc_0226CFDC            ; 0226CA18 6f0100aa
	cmp      r0, #0x3fc               ; 0226CA1C ff0f50e3
	bgt      .loc_0226CA50            ; 0226CA20 0a0000ca
	bge      .loc_0226CEFC            ; 0226CA24 340100aa
	cmp      r0, #0x3e8               ; 0226CA28 fa0f50e3
	bgt      .loc_0226CA40            ; 0226CA2C 030000ca
	bge      .loc_0226CD54            ; 0226CA30 c70000aa
	cmp      r0, #0                   ; 0226CA34 000050e3
	beq      .loc_0226CC38            ; 0226CA38 7e00000a
	b        .loc_0226D928            ; 0226CA3C b90300ea
.loc_0226CA40:
	ldr      r1, [pc, #0xefc]         ; 0226CA40 fc1e9fe5
	cmp      r0, r1                   ; 0226CA44 010050e1
	beq      .loc_0226CD90            ; 0226CA48 d000000a
	b        .loc_0226D928            ; 0226CA4C b50300ea
.loc_0226CA50:
	rsb      r1, r8, #0x460           ; 0226CA50 461e68e2
	cmp      r0, r1                   ; 0226CA54 010050e1
	bgt      .loc_0226CA70            ; 0226CA58 040000ca
	bge      .loc_0226CF80            ; 0226CA5C 470100aa
	ldr      r1, [pc, #0xee0]         ; 0226CA60 e01e9fe5
	cmp      r0, r1                   ; 0226CA64 010050e1
	beq      .loc_0226CF28            ; 0226CA68 2e01000a
	b        .loc_0226D928            ; 0226CA6C ad0300ea
.loc_0226CA70:
	ldr      r1, [pc, #0xed4]         ; 0226CA70 d41e9fe5
	cmp      r0, r1                   ; 0226CA74 010050e1
	beq      .loc_0226CFC8            ; 0226CA78 5201000a
	b        .loc_0226D928            ; 0226CA7C a90300ea
.loc_0226CA80:
	rsb      r1, r8, #0xbe0           ; 0226CA80 be1e68e2
	cmp      r0, r1                   ; 0226CA84 010050e1
	bgt      .loc_0226CACC            ; 0226CA88 0f0000ca
	cmp      r0, r1                   ; 0226CA8C 010050e1
	ldr      r6, [pc, #0xea4]         ; 0226CA90 a46e9fe5
	mov      r4, fp                   ; 0226CA94 0b40a0e1
	bge      .loc_0226D118            ; 0226CA98 9e0100aa
	ldr      r6, [pc, #0xeac]         ; 0226CA9C ac6e9fe5
	cmp      r0, r6                   ; 0226CAA0 060050e1
	bgt      .loc_0226CABC            ; 0226CAA4 040000ca
	bge      .loc_0226D0A8            ; 0226CAA8 7e0100aa
	ldr      r1, [pc, #0xea0]         ; 0226CAAC a01e9fe5
	cmp      r0, r1                   ; 0226CAB0 010050e1
	beq      .loc_0226D084            ; 0226CAB4 7201000a
	b        .loc_0226D928            ; 0226CAB8 9a0300ea
.loc_0226CABC:
	add      r1, r6, #0xa             ; 0226CABC 0a1086e2
	cmp      r0, r1                   ; 0226CAC0 010050e1
	beq      .loc_0226D0EC            ; 0226CAC4 8801000a
	b        .loc_0226D928            ; 0226CAC8 960300ea
.loc_0226CACC:
	ldr      r4, [pc, #0xe84]         ; 0226CACC 844e9fe5
	cmp      r0, r4                   ; 0226CAD0 040050e1
	bgt      .loc_0226CAF4            ; 0226CAD4 060000ca
	cmp      r0, r4                   ; 0226CAD8 040050e1
	ldr      r6, [pc, #0xe58]         ; 0226CADC 586e9fe5
	bge      .loc_0226D218            ; 0226CAE0 cc0100aa
	sub      r1, r4, #0xa             ; 0226CAE4 0a1044e2
	cmp      r0, r1                   ; 0226CAE8 010050e1
	beq      .loc_0226D160            ; 0226CAEC 9b01000a
	b        .loc_0226D928            ; 0226CAF0 8c0300ea
.loc_0226CAF4:
	cmp      r0, #0xc80               ; 0226CAF4 320d50e3
	ldr      r8, [pc, #0xe40]         ; 0226CAF8 408e9fe5
	bgt      .loc_0226CB0C            ; 0226CAFC 020000ca
	cmp      r0, #0xc80               ; 0226CB00 320d50e3
	beq      .loc_0226D23C            ; 0226CB04 cc01000a
	b        .loc_0226D928            ; 0226CB08 860300ea
.loc_0226CB0C:
	add      r1, r4, #0x64            ; 0226CB0C 641084e2
	cmp      r0, r1                   ; 0226CB10 010050e1
	beq      .loc_0226D2F0            ; 0226CB14 f501000a
	b        .loc_0226D928            ; 0226CB18 820300ea
.loc_0226CB1C:
	ldr      r4, [pc, #0xe38]         ; 0226CB1C 384e9fe5
	mov      fp, #0x3e8               ; 0226CB20 fabfa0e3
	cmp      r0, r4                   ; 0226CB24 040050e1
	bgt      .loc_0226CBA4            ; 0226CB28 1d0000ca
	cmp      r0, r4                   ; 0226CB2C 040050e1
	mov      r6, fp                   ; 0226CB30 0b60a0e1
	bge      .loc_0226D6C0            ; 0226CB34 e10200aa
	sub      r1, r4, #0x64            ; 0226CB38 641044e2
	cmp      r0, r1                   ; 0226CB3C 010050e1
	bgt      .loc_0226CB74            ; 0226CB40 0b0000ca
	bge      .loc_0226D60C            ; 0226CB44 b00200aa
	sub      r1, r4, #0xc8            ; 0226CB48 c81044e2
	cmp      r0, r1                   ; 0226CB4C 010050e1
	bgt      .loc_0226CB64            ; 0226CB50 030000ca
	bge      .loc_0226D3C0            ; 0226CB54 190200aa
	cmp      r0, #0xfa0               ; 0226CB58 fa0e50e3
	beq      .loc_0226D3AC            ; 0226CB5C 1202000a
	b        .loc_0226D928            ; 0226CB60 700300ea
.loc_0226CB64:
	sub      r1, r4, #0x6e            ; 0226CB64 6e1044e2
	cmp      r0, r1                   ; 0226CB68 010050e1
	beq      .loc_0226D408            ; 0226CB6C 2502000a
	b        .loc_0226D928            ; 0226CB70 6c0300ea
.loc_0226CB74:
	sub      r1, r4, #0x14            ; 0226CB74 141044e2
	cmp      r0, r1                   ; 0226CB78 010050e1
	bgt      .loc_0226CB94            ; 0226CB7C 040000ca
	bge      .loc_0226D670            ; 0226CB80 ba0200aa
	sub      r1, r4, #0x5a            ; 0226CB84 5a1044e2
	cmp      r0, r1                   ; 0226CB88 010050e1
	beq      .loc_0226D630            ; 0226CB8C a702000a
	b        .loc_0226D928            ; 0226CB90 640300ea
.loc_0226CB94:
	sub      r1, r4, #0xa             ; 0226CB94 0a1044e2
	cmp      r0, r1                   ; 0226CB98 010050e1
	beq      .loc_0226D690            ; 0226CB9C bb02000a
	b        .loc_0226D928            ; 0226CBA0 600300ea
.loc_0226CBA4:
	add      r1, r4, #0x64            ; 0226CBA4 641084e2
	cmp      r0, r1                   ; 0226CBA8 010050e1
	bgt      .loc_0226CBF0            ; 0226CBAC 0f0000ca
	ldr      r6, [pc, #0xd84]         ; 0226CBB0 846d9fe5
	cmp      r0, r1                   ; 0226CBB4 010050e1
	add      fp, r6, #0x3e8           ; 0226CBB8 fabf86e2
	bge      .loc_0226D82C            ; 0226CBBC 1a0300aa
	add      r1, r4, #0xa             ; 0226CBC0 0a1084e2
	cmp      r0, r1                   ; 0226CBC4 010050e1
	bgt      .loc_0226CBE0            ; 0226CBC8 040000ca
	bge      .loc_0226D71C            ; 0226CBCC d20200aa
	add      r1, r4, #5               ; 0226CBD0 051084e2
	cmp      r0, r1                   ; 0226CBD4 010050e1
	beq      .loc_0226D6EC            ; 0226CBD8 c302000a
	b        .loc_0226D928            ; 0226CBDC 510300ea
.loc_0226CBE0:
	add      r1, r4, #0x5a            ; 0226CBE0 5a1084e2
	cmp      r0, r1                   ; 0226CBE4 010050e1
	beq      .loc_0226D7E4            ; 0226CBE8 fd02000a
	b        .loc_0226D928            ; 0226CBEC 4d0300ea
.loc_0226CBF0:
	add      r1, r4, #0x320           ; 0226CBF0 321e84e2
	cmp      r0, r1                   ; 0226CBF4 010050e1
	ldr      r6, [pc, #0xd40]         ; 0226CBF8 406d9fe5
	bgt      .loc_0226CC18            ; 0226CBFC 050000ca
	cmp      r0, r1                   ; 0226CC00 010050e1
	sub      r4, r6, #0x3e8           ; 0226CC04 fa4f46e2
	bge      .loc_0226D8AC            ; 0226CC08 270300aa
	cmp      r0, r4                   ; 0226CC0C 040050e1
	beq      .loc_0226D840            ; 0226CC10 0a03000a
	b        .loc_0226D928            ; 0226CC14 430300ea
.loc_0226CC18:
	cmp      r0, r6                   ; 0226CC18 060050e1
	bgt      .loc_0226CC28            ; 0226CC1C 010000ca
	beq      .loc_0226D8BC            ; 0226CC20 2503000a
	b        .loc_0226D928            ; 0226CC24 3f0300ea
.loc_0226CC28:
	add      r1, r6, #0xa             ; 0226CC28 0a1086e2
	cmp      r0, r1                   ; 0226CC2C 010050e1
	beq      .loc_0226D8D4            ; 0226CC30 2703000a
	b        .loc_0226D928            ; 0226CC34 3b0300ea
.loc_0226CC38:
	add      r0, sp, #0xc             ; 0226CC38 0c008de2
	mov      r1, r0                   ; 0226CC3C 0010a0e1
	bl       Sub_021061D0             ; 0226CC40 6265faeb
	ldr      r1, [sl, #0x30]          ; 0226CC44 30109ae5
	str      r0, [sl, #0x20]          ; 0226CC48 20008ae5
	cmp      r1, #6                   ; 0226CC4C 060051e3
	bne      .loc_0226CC74            ; 0226CC50 0700001a
	mov      r0, r7                   ; 0226CC54 0700a0e1
	; ptr 0x02274784
	ldr      r1, [pc, #0xd00]         ; 0226CC58 001d9fe5
	mov      r3, r0                   ; 0226CC5C 0030a0e1
	str      sb, [sp]                 ; 0226CC60 00908de5
	mov      r2, r6                   ; 0226CC64 0620a0e1
	bl       Sub_020DFEAC             ; 0226CC68 8fccf9eb
	str      r0, [sl, #0x44]          ; 0226CC6C 44008ae5
	b        .loc_0226CCF4            ; 0226CC70 1f0000ea
.loc_0226CC74:
	; ptr 0x022747B4
	ldr      r1, [pc, #0xce8]         ; 0226CC74 e81c9fe5
	mov      r0, r7                   ; 0226CC78 0700a0e1
	mov      r2, r6                   ; 0226CC7C 0620a0e1
	mov      r3, r7                   ; 0226CC80 0730a0e1
	str      sb, [sp]                 ; 0226CC84 00908de5
	bl       Sub_020DFEAC             ; 0226CC88 87ccf9eb
	str      r0, [sl, #0x44]          ; 0226CC8C 44008ae5
	sub      r4, r6, #4               ; 0226CC90 044046e2
	ldr      r0, [sl, #0x2c]          ; 0226CC94 2c009ae5
	mov      r1, r4                   ; 0226CC98 0410a0e1
	bl       Sub_0226AFE8             ; 0226CC9C d1f8ffeb
	movs     r2, r0                   ; 0226CCA0 0020b0e1
	ldr      r0, [sl, #0x44]          ; 0226CCA4 44009ae5
	mov      r1, r7                   ; 0226CCA8 0710a0e1
	bpl      .loc_0226CCBC            ; 0226CCAC 0200005a
	mov      r2, sb                   ; 0226CCB0 0920a0e1
	bl       Sub_020E01E0             ; 0226CCB4 49cdf9eb
	b        .loc_0226CCC4            ; 0226CCB8 010000ea
.loc_0226CCBC:
	mov      r3, r4                   ; 0226CCBC 0430a0e1
	bl       Sub_020E0288             ; 0226CCC0 70cdf9eb
.loc_0226CCC4:
	ldr      r0, [sl, #0x2c]          ; 0226CCC4 2c009ae5
	ldr      r1, [sl, #0x30]          ; 0226CCC8 30109ae5
	bl       Sub_0226AFE8             ; 0226CCCC c5f8ffeb
	movs     r2, r0                   ; 0226CCD0 0020b0e1
	mov      r1, #2                   ; 0226CCD4 0210a0e3
	ldr      r0, [sl, #0x44]          ; 0226CCD8 44009ae5
	bpl      .loc_0226CCEC            ; 0226CCDC 0200005a
	mov      r2, #0                   ; 0226CCE0 0020a0e3
	bl       Sub_020E01E0             ; 0226CCE4 3dcdf9eb
	b        .loc_0226CCF4            ; 0226CCE8 010000ea
.loc_0226CCEC:
	sub      r3, r1, #3               ; 0226CCEC 033041e2
	bl       Sub_020E0288             ; 0226CCF0 64cdf9eb
.loc_0226CCF4:
	mov      r0, #0                   ; 0226CCF4 0000a0e3
	mov      r4, r0                   ; 0226CCF8 0040a0e1
	; ptr 0x022747FC
	ldr      r1, [pc, #0xc64]         ; 0226CCFC 641c9fe5
	mov      r3, r7                   ; 0226CD00 0730a0e1
	mov      r2, #7                   ; 0226CD04 0720a0e3
	str      r4, [sp]                 ; 0226CD08 00408de5
	bl       Sub_020DFEAC             ; 0226CD0C 66ccf9eb
	; ptr 0x0227486C
	ldr      r1, [pc, #0xc54]         ; 0226CD10 541c9fe5
	str      r0, [sl, #0x40]          ; 0226CD14 40008ae5
	bl       Sub_020DFF38             ; 0226CD18 86ccf9eb
	sub      r4, r7, #2               ; 0226CD1C 024047e2
	ldr      r0, [sl, #0x40]          ; 0226CD20 40009ae5
	mov      r1, r4                   ; 0226CD24 0410a0e1
	mov      r2, #0                   ; 0226CD28 0020a0e3
	bl       Sub_020E01E0             ; 0226CD2C 2bcdf9eb
	mov      r0, #0                   ; 0226CD30 0000a0e3
	mov      r1, #0                   ; 0226CD34 0010a0e3
	str      r0, [sl, #0x48]          ; 0226CD38 48008ae5
	mov      r3, r4                   ; 0226CD3C 0430a0e1
	mov      r0, #3                   ; 0226CD40 0300a0e3
	mov      r2, r1                   ; 0226CD44 0120a0e1
	bl       ScreenEffectStart        ; 0226CD48 a732f8eb
	mov      r0, #0x3e8               ; 0226CD4C fa0fa0e3
.loc_0226CD50:
	b        .loc_0226D0E4            ; 0226CD50 e30000ea
.loc_0226CD54:
	mov      r0, r6                   ; 0226CD54 0600a0e1
	bl       ScreenEffectIsIdle       ; 0226CD58 f032f8eb
	cmp      r0, #0                   ; 0226CD5C 000050e3
	beq      .loc_0226D928            ; 0226CD60 f002000a
	ldr      r0, [sl, #0x40]          ; 0226CD64 40009ae5
	mov      r1, r7                   ; 0226CD68 0710a0e1
	bl       Sub_020DFF58             ; 0226CD6C 79ccf9eb
	ldr      r1, [sl, #0x48]          ; 0226CD70 48109ae5
	ldr      r0, [sl, #0x40]          ; 0226CD74 40009ae5
	add      r1, r1, #0xa             ; 0226CD78 0a1081e2
	bl       Sub_020DFF58             ; 0226CD7C 75ccf9eb
	mov      r0, sb                   ; 0226CD80 0900a0e1
	bl       Sub_0226A11C             ; 0226CD84 e4f4ffeb
	ldr      r0, [pc, #0xbb4]         ; 0226CD88 b40b9fe5
	b        .loc_0226CD50            ; 0226CD8C efffffea
.loc_0226CD90:
	mov      r5, sb                   ; 0226CD90 0950a0e1
	ldr      r4, [sl, #0x48]          ; 0226CD94 48409ae5
	bl       Thunk_0207B370           ; 0226CD98 7439f8eb
	cmp      r0, #0                   ; 0226CD9C 000050e3
	beq      .loc_0226CDF0            ; 0226CDA0 1200000a
	bl       TouchGetX                ; 0226CDA4 8139f8eb
	mov      r6, r0                   ; 0226CDA8 0060a0e1
	bl       TouchGetY                ; 0226CDAC 8339f8eb
	sub      r1, r8, #0x15            ; 0226CDB0 151048e2
	mov      r2, r6                   ; 0226CDB4 0620a0e1
	mov      r3, r0                   ; 0226CDB8 0030a0e1
	ldr      r0, [sl, #0x40]          ; 0226CDBC 40009ae5
	bl       CacheMpu_020E00F0        ; 0226CDC0 caccf9eb
	cmp      r0, #0                   ; 0226CDC4 000050e3
	blt      .loc_0226CE98            ; 0226CDC8 320000ba
	moveq    r5, r7                   ; 0226CDCC 0750a001
	cmp      r0, #1                   ; 0226CDD0 010050e3
	moveq    r4, #0                   ; 0226CDD4 0040a003
	cmp      r0, #2                   ; 0226CDD8 020050e3
	ldr      r0, [sl, #0x48]          ; 0226CDDC 48009ae5
	moveq    r4, #1                   ; 0226CDE0 0140a003
	cmp      r4, r0                   ; 0226CDE4 000054e1
	moveq    sb, #1                   ; 0226CDE8 0190a003
	b        .loc_0226CE98            ; 0226CDEC 290000ea
.loc_0226CDF0:
	bl       Thunk_0207A3E0           ; 0226CDF0 7a35f8eb
	and      r0, r0, #0x40            ; 0226CDF4 400000e2
	cmp      r0, #0x40                ; 0226CDF8 400050e3
	bne      .loc_0226CE20            ; 0226CDFC 0700001a
	cmp      r4, #0                   ; 0226CE00 000054e3
	movne    r0, r7                   ; 0226CE04 0700a011
	bne      .loc_0226CE24            ; 0226CE08 0500001a
	bl       PadGetPressed            ; 0226CE0C 6b35f8eb
	and      r0, r0, #0x40            ; 0226CE10 400000e2
	cmp      r0, #0x40                ; 0226CE14 400050e3
	moveq    r0, r7                   ; 0226CE18 0700a001
	beq      .loc_0226CE24            ; 0226CE1C 0000000a
.loc_0226CE20:
	mov      r0, #0                   ; 0226CE20 0000a0e3
.loc_0226CE24:
	cmp      r0, #0                   ; 0226CE24 000050e3
	addne    r0, r4, #1               ; 0226CE28 01008412
	lsrne    r1, r0, #0x1f            ; 0226CE2C a01fa011
	rsbne    r0, r1, r0, lsl #31      ; 0226CE30 800f6110
	addne    r4, r1, r0, ror #31      ; 0226CE34 e04f8110
	bl       Thunk_0207A3E0           ; 0226CE38 6835f8eb
	and      r0, r0, #0x80            ; 0226CE3C 800000e2
	cmp      r0, #0x80                ; 0226CE40 800050e3
	bne      .loc_0226CE68            ; 0226CE44 0700001a
	cmp      r4, #1                   ; 0226CE48 010054e3
	movne    r0, #1                   ; 0226CE4C 0100a013
	bne      .loc_0226CE6C            ; 0226CE50 0500001a
	bl       PadGetPressed            ; 0226CE54 5935f8eb
	and      r0, r0, #0x80            ; 0226CE58 800000e2
	cmp      r0, #0x80                ; 0226CE5C 800050e3
	moveq    r0, #1                   ; 0226CE60 0100a003
	beq      .loc_0226CE6C            ; 0226CE64 0000000a
.loc_0226CE68:
	mov      r0, #0                   ; 0226CE68 0000a0e3
.loc_0226CE6C:
	cmp      r0, #0                   ; 0226CE6C 000050e3
	addne    r0, r4, #3               ; 0226CE70 03008412
	lsrne    r1, r0, #0x1f            ; 0226CE74 a01fa011
	rsbne    r0, r1, r0, lsl #31      ; 0226CE78 800f6110
	addne    r4, r1, r0, ror #31      ; 0226CE7C e04f8110
	bl       PadGetPressed            ; 0226CE80 4e35f8eb
	tst      r0, #1                   ; 0226CE84 010010e3
	movne    sb, #1                   ; 0226CE88 0190a013
	bl       PadGetPressed            ; 0226CE8C 4b35f8eb
	tst      r0, #2                   ; 0226CE90 020010e3
	movne    r5, #1                   ; 0226CE94 0150a013
.loc_0226CE98:
	cmp      r5, #0                   ; 0226CE98 000055e3
	beq      .loc_0226CEB0            ; 0226CE9C 0300000a
	mov      r0, #2                   ; 0226CEA0 0200a0e3
	bl       SoundEffectPlay          ; 0226CEA4 ca7cf8eb
	mov      r0, #0x7d0               ; 0226CEA8 7d0ea0e3
	b        .loc_0226CD50            ; 0226CEAC a7ffffea
.loc_0226CEB0:
	cmp      sb, #0                   ; 0226CEB0 000059e3
	beq      .loc_0226CEC8            ; 0226CEB4 0300000a
	mov      r0, #1                   ; 0226CEB8 0100a0e3
	bl       SoundEffectPlay          ; 0226CEBC c47cf8eb
	mov      r0, #0x3fc               ; 0226CEC0 ff0fa0e3
	b        .loc_0226CD50            ; 0226CEC4 a1ffffea
.loc_0226CEC8:
	ldr      r0, [sl, #0x48]          ; 0226CEC8 48009ae5
	cmp      r4, r0                   ; 0226CECC 000054e1
	beq      .loc_0226D928            ; 0226CED0 9402000a
	mov      r0, #0                   ; 0226CED4 0000a0e3
	str      r4, [sl, #0x48]          ; 0226CED8 48408ae5
	bl       SoundEffectStop          ; 0226CEDC fe7cf8eb
	mov      r0, #0                   ; 0226CEE0 0000a0e3
	bl       SoundEffectPlay          ; 0226CEE4 ba7cf8eb
	ldr      r1, [sl, #0x48]          ; 0226CEE8 48109ae5
	ldr      r0, [sl, #0x40]          ; 0226CEEC 40009ae5
	add      r1, r1, #0xa             ; 0226CEF0 0a1081e2
.loc_0226CEF4:
	bl       Sub_020DFF58             ; 0226CEF4 17ccf9eb
	b        .loc_0226D928            ; 0226CEF8 8a0200ea
.loc_0226CEFC:
	mov      r0, r7                   ; 0226CEFC 0700a0e1
	mov      r1, sb                   ; 0226CF00 0910a0e1
	bl       NetSub_02266C1C          ; 0226CF04 44e7ffeb
	cmp      r0, #0                   ; 0226CF08 000050e3
	rsbeq    r0, r8, #0x460           ; 0226CF0C 460e6802
	streq    r0, [sl, #0x1c]          ; 0226CF10 1c008a05
	beq      .loc_0226D928            ; 0226CF14 8302000a
	mov      r0, r7                   ; 0226CF18 0700a0e1
	bl       Sub_0226A11C             ; 0226CF1C 7ef4ffeb
	ldr      r0, [pc, #0xa20]         ; 0226CF20 200a9fe5
	b        .loc_0226CD50            ; 0226CF24 89ffffea
.loc_0226CF28:
	bl       NetSub_02266C5C          ; 0226CF28 4be7ffeb
	cmp      r0, #1                   ; 0226CF2C 010050e3
	bne      .loc_0226D928            ; 0226CF30 7c02001a
	add      r7, sp, #0x18            ; 0226CF34 18708de2
	mov      r0, r7                   ; 0226CF38 0700a0e1
	bl       NetSub_0226AF08          ; 0226CF3C f1f7ffeb
	mov      r0, r7                   ; 0226CF40 0700a0e1
	bl       NetSub_02266CA8          ; 0226CF44 57e7ffeb
	mov      r6, #0x58                ; 0226CF48 5860a0e3
	ldr      r1, [sl, #0x24]          ; 0226CF4C 24109ae5
	mov      r0, r7                   ; 0226CF50 0700a0e1
	mov      r2, r6                   ; 0226CF54 0620a0e1
	bl       MiCpuCopy8               ; 0226CF58 686cf6eb
	ldr      r0, [sl, #0x48]          ; 0226CF5C 48009ae5
	cmp      r0, #0                   ; 0226CF60 000050e3
	addeq    r0, r6, #0xb60           ; 0226CF64 b60e8602
	streq    r0, [sl, #0x1c]          ; 0226CF68 1c008a05
	beq      .loc_0226D928            ; 0226CF6C 6d02000a
	cmp      r0, #1                   ; 0226CF70 010050e3
	moveq    r0, #0xfa0               ; 0226CF74 fa0ea003
	streq    r0, [sl, #0x1c]          ; 0226CF78 1c008a05
	b        .loc_0226CFD0            ; 0226CF7C 130000ea
.loc_0226CF80:
	ldr      r0, [sl, #0x40]          ; 0226CF80 40009ae5
	mov      r1, sb                   ; 0226CF84 0910a0e1
	mov      r2, sb                   ; 0226CF88 0920a0e1
	bl       Sub_020E01E0             ; 0226CF8C 93ccf9eb
	bl       Sub_02111110             ; 0226CF90 5e90faeb
	; ptr 0x02274780
	ldr      r0, [pc, #0x9d4]         ; 0226CF94 d4099fe5
	bl       Sub_02111140             ; 0226CF98 6890faeb
	mov      r0, r8                   ; 0226CF9C 0800a0e1
	bl       Sub_0226AE7C             ; 0226CFA0 b5f7ffeb
	str      r0, [sp]                 ; 0226CFA4 00008de5
	mov      r0, sb                   ; 0226CFA8 0900a0e1
	mov      r1, sb                   ; 0226CFAC 0910a0e1
	mov      r2, sb                   ; 0226CFB0 0920a0e1
	ldr      r4, [pc, #0x9b8]         ; 0226CFB4 b8499fe5
	mov      r3, r4                   ; 0226CFB8 0430a0e1
	bl       Sub_021111B0             ; 0226CFBC 7b90faeb
	sub      r0, r4, #0xab            ; 0226CFC0 ab0044e2
	b        .loc_0226CD50            ; 0226CFC4 61ffffea
.loc_0226CFC8:
	bl       Sub_02111304             ; 0226CFC8 cd90faeb
	cmp      r0, #0                   ; 0226CFCC 000050e3
.loc_0226CFD0:
	strne    r5, [sl, #0x34]          ; 0226CFD0 34508a15
	strne    r4, [sl, #0x1c]          ; 0226CFD4 1c408a15
	b        .loc_0226D928            ; 0226CFD8 520200ea
.loc_0226CFDC:
	ldr      r0, [sl, #0x30]          ; 0226CFDC 30009ae5
	cmp      r0, #6                   ; 0226CFE0 060050e3
	ldreq    r0, [pc, #0x968]         ; 0226CFE4 68099f05
	streq    sb, [sl, #0x3c]          ; 0226CFE8 3c908a05
	streq    r0, [sl, #0x1c]          ; 0226CFEC 1c008a05
	beq      .loc_0226D928            ; 0226CFF0 4c02000a
	mov      r0, #0xb                 ; 0226CFF4 0b00a0e3
	bl       Sub_0226AE7C             ; 0226CFF8 9ff7ffeb
	mov      r4, r0                   ; 0226CFFC 0040a0e1
	mov      r0, #0xc                 ; 0226D000 0c00a0e3
	bl       Sub_0226AE7C             ; 0226D004 9cf7ffeb
	mov      r6, #0xd                 ; 0226D008 0d60a0e3
	str      r0, [sp, #4]             ; 0226D00C 04008de5
	mov      r0, r6                   ; 0226D010 0600a0e1
	bl       Sub_0226AE7C             ; 0226D014 98f7ffeb
	sub      r1, r6, #0xe             ; 0226D018 0e1046e2
	str      r0, [sp, #8]             ; 0226D01C 08008de5
	add      r0, sl, #0x3c            ; 0226D020 3c008ae2
	str      r1, [sp, #0x78]          ; 0226D024 78108de5
	str      r0, [sp, #0x94]          ; 0226D028 94008de5
	strb     r5, [sp, #0x7e]          ; 0226D02C 7e50cde5
	add      r0, sp, #0x70            ; 0226D030 70008de2
	mov      r1, r4                   ; 0226D034 0410a0e1
	str      sb, [sp, #0x70]          ; 0226D038 70908de5
	str      sb, [sp, #0x74]          ; 0226D03C 74908de5
	strb     sb, [sp, #0x7c]          ; 0226D040 7c90cde5
	strb     r7, [sp, #0x7d]          ; 0226D044 7d70cde5
	str      sb, [sp, #0x80]          ; 0226D048 80908de5
	str      r7, [sp, #0x84]          ; 0226D04C 84708de5
	str      r7, [sp, #0x98]          ; 0226D050 98708de5
	str      sb, [sp, #0x9c]          ; 0226D054 9c908de5
	add      r2, sp, #4               ; 0226D058 04208de2
	bl       MsgWindowOpen            ; 0226D05C 97aff8eb
	ldr      r0, [sl, #0x40]          ; 0226D060 40009ae5
	mov      r1, r7                   ; 0226D064 0710a0e1
	bl       Sub_020DFF58             ; 0226D068 bacbf9eb
	ldr      r0, [sl, #0x40]          ; 0226D06C 40009ae5
	mov      r1, sb                   ; 0226D070 0910a0e1
	mov      r2, sb                   ; 0226D074 0920a0e1
	bl       Sub_020E01E0             ; 0226D078 58ccf9eb
	ldr      r0, [pc, #0x8d0]         ; 0226D07C d0089fe5
	b        .loc_0226CD50            ; 0226D080 32ffffea
.loc_0226D084:
	bl       MsgWindowIsClosed        ; 0226D084 b7b6f8eb
	cmp      r0, #0                   ; 0226D088 000050e3
	beq      .loc_0226D928            ; 0226D08C 2502000a
	ldr      r0, [sl, #0x3c]          ; 0226D090 3c009ae5
	cmp      r0, #1                   ; 0226D094 010050e3
	streq    r4, [sl, #0x1c]          ; 0226D098 1c408a05
	lslne    r0, r6, #1               ; 0226D09C 8600a011
	strne    r5, [sl, #0x34]          ; 0226D0A0 34508a15
	b        .loc_0226D838            ; 0226D0A4 e30100ea
.loc_0226D0A8:
	bl       Sub_02111110             ; 0226D0A8 1890faeb
	; ptr 0x02274780
	ldr      r0, [pc, #0x8bc]         ; 0226D0AC bc089fe5
	bl       Sub_02111140             ; 0226D0B0 2290faeb
	mov      r0, #0x17                ; 0226D0B4 1700a0e3
	bl       Sub_0226AE7C             ; 0226D0B8 6ff7ffeb
	str      r0, [sp]                 ; 0226D0BC 00008de5
	mov      r0, sb                   ; 0226D0C0 0900a0e1
	mov      r1, sb                   ; 0226D0C4 0910a0e1
	mov      r2, sb                   ; 0226D0C8 0920a0e1
	mov      r3, sb                   ; 0226D0CC 0930a0e1
	bl       Sub_021111B0             ; 0226D0D0 3690faeb
	mov      r1, sb                   ; 0226D0D4 0910a0e1
	ldr      r0, [sl, #0x40]          ; 0226D0D8 40009ae5
	bl       Sub_020DFF58             ; 0226D0DC 9dcbf9eb
.loc_0226D0E0:
	add      r0, r6, #0xa             ; 0226D0E0 0a0086e2
.loc_0226D0E4:
	str      r0, [sl, #0x1c]          ; 0226D0E4 1c008ae5
	b        .loc_0226D928            ; 0226D0E8 0e0200ea
.loc_0226D0EC:
	bl       SaveSub_02111320         ; 0226D0EC 8b90faeb
	cmp      r0, #0                   ; 0226D0F0 000050e3
	bne      .loc_0226D928            ; 0226D0F4 0b02001a
	bl       NetSub_02266C5C          ; 0226D0F8 d7e6ffeb
	cmp      r0, #3                   ; 0226D0FC 030050e3
	beq      .loc_0226D110            ; 0226D100 0200000a
	mov      r1, sb                   ; 0226D104 0910a0e1
	mov      r0, #3                   ; 0226D108 0300a0e3
	bl       NetSub_02266C1C          ; 0226D10C c2e6ffeb
.loc_0226D110:
	ldr      r0, [pc, #0x860]         ; 0226D110 60089fe5
	b        .loc_0226CD50            ; 0226D114 0dffffea
.loc_0226D118:
	bl       NetSub_02266C5C          ; 0226D118 cfe6ffeb
	cmp      r0, #0xe                 ; 0226D11C 0e0050e3
	bne      .loc_0226D14C            ; 0226D120 0900001a
.loc_0226D124:
	bl       Sub_0211129C             ; 0226D124 5c90faeb
	mov      r0, r5                   ; 0226D128 0500a0e1
	mov      r1, sb                   ; 0226D12C 0910a0e1
	bl       NetSub_02266C1C          ; 0226D130 b9e6ffeb
	ldr      r0, [sl, #0x40]          ; 0226D134 40009ae5
	mov      r2, sb                   ; 0226D138 0920a0e1
	sub      r1, r5, #3               ; 0226D13C 031045e2
.loc_0226D140:
	bl       Sub_020E01E0             ; 0226D140 26ccf9eb
	str      r6, [sl, #0x1c]          ; 0226D144 1c608ae5
	b        .loc_0226D928            ; 0226D148 f60100ea
.loc_0226D14C:
	bl       NetSub_02266C5C          ; 0226D14C c2e6ffeb
	cmp      r0, #3                   ; 0226D150 030050e3
	rsbeq    r0, r8, #0xc30           ; 0226D154 c30e6802
	streq    r0, [sl, #0x1c]          ; 0226D158 1c008a05
	b        .loc_0226D928            ; 0226D15C f10100ea
.loc_0226D160:
	bl       NetSub_02266C5C          ; 0226D160 bde6ffeb
	cmp      r0, #0xe                 ; 0226D164 0e0050e3
	bne      .loc_0226D170            ; 0226D168 0000001a
	b        .loc_0226D124            ; 0226D16C ecffffea
.loc_0226D170:
	bl       NetSub_02266C5C          ; 0226D170 b9e6ffeb
	cmp      r0, #5                   ; 0226D174 050050e3
	bne      .loc_0226D190            ; 0226D178 0400001a
	bl       Sub_0211129C             ; 0226D17C 4690faeb
	mov      r0, #0x1b                ; 0226D180 1b00a0e3
	bl       SoundEffectPlay          ; 0226D184 127cf8eb
	mov      r0, #0xc80               ; 0226D188 320da0e3
	b        .loc_0226CD50            ; 0226D18C effeffea
.loc_0226D190:
	bl       Thunk_0207B370           ; 0226D190 7638f8eb
	cmp      r0, #0                   ; 0226D194 000050e3
	beq      .loc_0226D1C8            ; 0226D198 0a00000a
	bl       TouchGetX                ; 0226D19C 8338f8eb
	mov      r4, r0                   ; 0226D1A0 0040a0e1
	bl       TouchGetY                ; 0226D1A4 8538f8eb
	mov      r3, r0                   ; 0226D1A8 0030a0e1
	ldr      r0, [sl, #0x40]          ; 0226D1AC 40009ae5
	sub      r1, r8, #0x15            ; 0226D1B0 151048e2
	mov      r2, r4                   ; 0226D1B4 0420a0e1
	bl       CacheMpu_020E00F0        ; 0226D1B8 cccbf9eb
	cmp      r0, #0                   ; 0226D1BC 000050e3
	moveq    sb, r7                   ; 0226D1C0 0790a001
	b        .loc_0226D1D4            ; 0226D1C4 020000ea
.loc_0226D1C8:
	bl       PadGetPressed            ; 0226D1C8 7c34f8eb
	tst      r0, #2                   ; 0226D1CC 020010e3
	movne    sb, r7                   ; 0226D1D0 0790a011
.loc_0226D1D4:
	cmp      sb, #0                   ; 0226D1D4 000059e3
	beq      .loc_0226D928            ; 0226D1D8 d201000a
	mov      r0, r5                   ; 0226D1DC 0500a0e1
	bl       SoundEffectPlay          ; 0226D1E0 fb7bf8eb
	bl       Sub_0211129C             ; 0226D1E4 2c90faeb
	mov      r0, #0                   ; 0226D1E8 0000a0e3
	bl       Sub_0226A11C             ; 0226D1EC caf3ffeb
	mov      r2, #0                   ; 0226D1F0 0020a0e3
	mov      r1, r2                   ; 0226D1F4 0210a0e1
	ldr      r0, [sl, #0x40]          ; 0226D1F8 40009ae5
	sub      r1, r1, #1               ; 0226D1FC 011041e2
	bl       Sub_020E01E0             ; 0226D200 f6cbf9eb
	mov      r0, r5                   ; 0226D204 0500a0e1
	mov      r1, #0                   ; 0226D208 0010a0e3
	bl       NetSub_02266C1C          ; 0226D20C 82e6ffeb
	ldr      r0, [pc, #0x740]         ; 0226D210 40079fe5
	b        .loc_0226D624            ; 0226D214 020100ea
.loc_0226D218:
	bl       NetSub_02266C5C          ; 0226D218 8fe6ffeb
	cmp      r0, #0                   ; 0226D21C 000050e3
	bne      .loc_0226D928            ; 0226D220 c001001a
	ldr      r0, [sl, #0x50]          ; 0226D224 50009ae5
	sub      r0, r0, #1               ; 0226D228 010040e2
	cmp      r0, #0                   ; 0226D22C 000050e3
	str      r0, [sl, #0x50]          ; 0226D230 50008ae5
	strle    fp, [sl, #0x1c]          ; 0226D234 1cb08ad5
	b        .loc_0226D928            ; 0226D238 ba0100ea
.loc_0226D23C:
	ldr      r1, [sl, #0x28]          ; 0226D23C 28109ae5
	mov      r0, sb                   ; 0226D240 0900a0e1
	bl       NetSub_02266D6C          ; 0226D244 c8e6ffeb
	ldr      r1, [sl, #0x28]          ; 0226D248 28109ae5
	mov      r0, sb                   ; 0226D24C 0900a0e1
	add      r1, r1, #0x18            ; 0226D250 181081e2
	bl       MsgNameSlotSet           ; 0226D254 b8dff8eb
	mov      r0, #0x18                ; 0226D258 1800a0e3
	bl       Sub_0226AE7C             ; 0226D25C 06f7ffeb
	ldr      r1, [sl, #0x60]          ; 0226D260 60109ae5
	mov      r2, #0x3c                ; 0226D264 3c20a0e3
	bl       MsgExpandEscapes         ; 0226D268 b4ddf8eb
	ldr      r8, [sl, #0x60]          ; 0226D26C 60809ae5
	mov      r0, #0x19                ; 0226D270 1900a0e3
	bl       Sub_0226AE7C             ; 0226D274 00f7ffeb
	mov      r4, #0x1a                ; 0226D278 1a40a0e3
	str      r0, [sp, #4]             ; 0226D27C 04008de5
	mov      r0, r4                   ; 0226D280 0400a0e1
	bl       Sub_0226AE7C             ; 0226D284 fcf6ffeb
	str      r0, [sp, #8]             ; 0226D288 08008de5
	orr      r0, r7, #0x8000000       ; 0226D28C 020387e3
	str      r0, [sp, #0x98]          ; 0226D290 98008de5
	sub      r0, r4, #0x1b            ; 0226D294 1b0044e2
	str      r0, [sp, #0x78]          ; 0226D298 78008de5
	add      r0, sl, #0x3c            ; 0226D29C 3c008ae2
	str      r0, [sp, #0x94]          ; 0226D2A0 94008de5
	strb     r5, [sp, #0x7e]          ; 0226D2A4 7e50cde5
	strh     r6, [sp, #0xb4]          ; 0226D2A8 b46bcde1
	mov      r1, r8                   ; 0226D2AC 0810a0e1
	str      sb, [sp, #0x70]          ; 0226D2B0 70908de5
	str      sb, [sp, #0x74]          ; 0226D2B4 74908de5
	strb     sb, [sp, #0x7c]          ; 0226D2B8 7c90cde5
	strb     r7, [sp, #0x7d]          ; 0226D2BC 7d70cde5
	str      sb, [sp, #0x80]          ; 0226D2C0 80908de5
	str      sb, [sp, #0x84]          ; 0226D2C4 84908de5
	str      sb, [sp, #0x9c]          ; 0226D2C8 9c908de5
	add      r0, sp, #0x70            ; 0226D2CC 70008de2
	add      r2, sp, #4               ; 0226D2D0 04208de2
	bl       MsgWindowOpen            ; 0226D2D4 f9aef8eb
	ldr      r0, [sl, #0x40]          ; 0226D2D8 40009ae5
	mov      r1, sb                   ; 0226D2DC 0910a0e1
	mov      r2, sb                   ; 0226D2E0 0920a0e1
	bl       Sub_020E01E0             ; 0226D2E4 bdcbf9eb
	add      r0, r4, #0xc70           ; 0226D2E8 c70e84e2
	b        .loc_0226CD50            ; 0226D2EC 97feffea
.loc_0226D2F0:
	bl       NetSub_02266C5C          ; 0226D2F0 59e6ffeb
	cmp      r0, #3                   ; 0226D2F4 030050e3
	beq      .loc_0226D308            ; 0226D2F8 0200000a
	bl       NetSub_02266C5C          ; 0226D2FC 56e6ffeb
	cmp      r0, #0xe                 ; 0226D300 0e0050e3
	bne      .loc_0226D324            ; 0226D304 0600001a
.loc_0226D308:
	bl       Thunk_0209AB34           ; 0226D308 09b6f8eb
	ldr      r0, [sl, #0x40]          ; 0226D30C 40009ae5
	mvn      r1, #0                   ; 0226D310 0010e0e3
	mov      r2, #0                   ; 0226D314 0020a0e3
	bl       Sub_020E01E0             ; 0226D318 b0cbf9eb
	ldr      r0, [pc, #0x658]         ; 0226D31C 58069fe5
	b        .loc_0226CD50            ; 0226D320 8afeffea
.loc_0226D324:
	bl       MsgWindowIsClosed        ; 0226D324 0fb6f8eb
	cmp      r0, #0                   ; 0226D328 000050e3
	beq      .loc_0226D928            ; 0226D32C 7d01000a
	ldr      r0, [sl, #0x3c]          ; 0226D330 3c009ae5
	mov      r1, sb                   ; 0226D334 0910a0e1
	cmp      r0, #1                   ; 0226D338 010050e3
	bne      .loc_0226D360            ; 0226D33C 0700001a
	mov      r0, #6                   ; 0226D340 0600a0e3
	bl       NetSub_02266C1C          ; 0226D344 34e6ffeb
	ldr      r0, [sl, #0x40]          ; 0226D348 40009ae5
	mov      r1, sb                   ; 0226D34C 0910a0e1
	mov      r2, r7                   ; 0226D350 0720a0e1
	bl       Sub_020E01E0             ; 0226D354 a1cbf9eb
	sub      r0, r4, #0x6e            ; 0226D358 6e0044e2
	b        .loc_0226CD50            ; 0226D35C 7bfeffea
.loc_0226D360:
	mov      r0, #5                   ; 0226D360 0500a0e3
	bl       NetSub_02266C1C          ; 0226D364 2ce6ffeb
	str      r7, [sl, #0x34]          ; 0226D368 34708ae5
	str      r8, [sl, #0x1c]          ; 0226D36C 1c808ae5
	b        .loc_0226D928            ; 0226D370 6c0100ea
.loc_0226D374:
	bl       MsgWindowIsClosed        ; 0226D374 fbb5f8eb
	cmp      r0, #0                   ; 0226D378 000050e3
	beq      .loc_0226D928            ; 0226D37C 6901000a
	ldr      r0, [sl, #0x40]          ; 0226D380 40009ae5
	mov      r2, sb                   ; 0226D384 0920a0e1
	sub      r1, r8, #0x15            ; 0226D388 151048e2
	bl       Sub_020E01E0             ; 0226D38C 93cbf9eb
	mov      r1, sb                   ; 0226D390 0910a0e1
	mov      r0, r5                   ; 0226D394 0500a0e1
	bl       NetSub_02266C1C          ; 0226D398 1fe6ffeb
	mov      r0, sb                   ; 0226D39C 0900a0e1
	bl       Sub_0226A11C             ; 0226D3A0 5df3ffeb
.loc_0226D3A4:
	str      r4, [sl, #0x1c]          ; 0226D3A4 1c408ae5
	b        .loc_0226D928            ; 0226D3A8 5e0100ea
.loc_0226D3AC:
	mov      r1, sb                   ; 0226D3AC 0910a0e1
	mov      r0, #4                   ; 0226D3B0 0400a0e3
	bl       NetSub_02266C1C          ; 0226D3B4 18e6ffeb
	sub      r0, r4, #0xc8            ; 0226D3B8 c80044e2
	b        .loc_0226CD50            ; 0226D3BC 63feffea
.loc_0226D3C0:
	bl       NetSub_02266C5C          ; 0226D3C0 25e6ffeb
	cmp      r0, #7                   ; 0226D3C4 070050e3
	bne      .loc_0226D928            ; 0226D3C8 5601001a
	ldr      r0, [sl, #0x40]          ; 0226D3CC 40009ae5
	mov      r1, r5                   ; 0226D3D0 0510a0e1
	bl       Sub_020DFF58             ; 0226D3D4 dfcaf9eb
	ldr      r1, [sl, #0x4c]          ; 0226D3D8 4c109ae5
	ldr      r0, [sl, #0x40]          ; 0226D3DC 40009ae5
	add      r1, r1, #0x14            ; 0226D3E0 141081e2
	bl       Sub_020DFF58             ; 0226D3E4 dbcaf9eb
	mov      r0, sl                   ; 0226D3E8 0a00a0e1
	bl       NetSub_0226D988          ; 0226D3EC 650100eb
	mov      r0, sl                   ; 0226D3F0 0a00a0e1
	bl       NetSub_0226DAD0          ; 0226D3F4 b50100eb
	sub      r1, r5, #3               ; 0226D3F8 031045e2
	sub      r0, r4, #0x6e            ; 0226D3FC 6e0044e2
	str      r1, [sl, #0x5c]          ; 0226D400 5c108ae5
	b        .loc_0226CD50            ; 0226D404 51feffea
.loc_0226D408:
	mov      r0, sb                   ; 0226D408 0900a0e1
	mov      r4, sb                   ; 0226D40C 0940a0e1
	bl       NetSub_02266DAC          ; 0226D410 65e6ffeb
	cmp      r0, #1                   ; 0226D414 010050e3
	beq      .loc_0226D42C            ; 0226D418 0300000a
	bl       NetSub_02266D34          ; 0226D41C 44e6ffeb
	ldr      r1, [sl, #0x5c]          ; 0226D420 5c109ae5
	cmp      r1, r0                   ; 0226D424 000051e1
	beq      .loc_0226D43C            ; 0226D428 0300000a
.loc_0226D42C:
	mov      r0, sl                   ; 0226D42C 0a00a0e1
	bl       NetSub_0226DAD0          ; 0226D430 a60100eb
	bl       NetSub_02266D34          ; 0226D434 3ee6ffeb
	str      r0, [sl, #0x5c]          ; 0226D438 5c008ae5
.loc_0226D43C:
	ldr      r6, [sl, #0x4c]          ; 0226D43C 4c609ae5
	bl       Thunk_0207B370           ; 0226D440 ca37f8eb
	cmp      r0, #0                   ; 0226D444 000050e3
	beq      .loc_0226D4AC            ; 0226D448 1700000a
	bl       TouchGetX                ; 0226D44C d737f8eb
	mov      r7, r0                   ; 0226D450 0070a0e1
	bl       TouchGetY                ; 0226D454 d937f8eb
	mov      r3, r0                   ; 0226D458 0030a0e1
	ldr      r0, [sl, #0x40]          ; 0226D45C 40009ae5
	mov      r2, r7                   ; 0226D460 0720a0e1
	mvn      r1, #0                   ; 0226D464 0010e0e3
	bl       CacheMpu_020E00F0        ; 0226D468 20cbf9eb
	cmp      r0, #0                   ; 0226D46C 000050e3
	moveq    r4, #1                   ; 0226D470 0140a003
	beq      .loc_0226D584            ; 0226D474 4200000a
	bl       TouchGetX                ; 0226D478 cc37f8eb
	mov      r6, r0                   ; 0226D47C 0060a0e1
	bl       TouchGetY                ; 0226D480 ce37f8eb
	mov      r1, r0                   ; 0226D484 0010a0e1
	mov      r0, r6                   ; 0226D488 0600a0e1
	bl       NetSub_0226C6F8          ; 0226D48C 99fcffeb
	movs     r6, r0                   ; 0226D490 0060b0e1
	ldrmi    r6, [sl, #0x4c]          ; 0226D494 4c609a45
	bmi      .loc_0226D584            ; 0226D498 3900004a
	ldr      r0, [sl, #0x4c]          ; 0226D49C 4c009ae5
	cmp      r6, r0                   ; 0226D4A0 000056e1
	moveq    sb, #1                   ; 0226D4A4 0190a003
	b        .loc_0226D584            ; 0226D4A8 350000ea
.loc_0226D4AC:
	bl       TouchGetFlag             ; 0226D4AC ab37f8eb
	cmp      r0, #0                   ; 0226D4B0 000050e3
	beq      .loc_0226D4DC            ; 0226D4B4 0800000a
	bl       TouchGetX                ; 0226D4B8 bc37f8eb
	mov      r6, r0                   ; 0226D4BC 0060a0e1
	bl       TouchGetY                ; 0226D4C0 be37f8eb
	mov      r1, r0                   ; 0226D4C4 0010a0e1
	mov      r0, r6                   ; 0226D4C8 0600a0e1
	bl       NetSub_0226C6F8          ; 0226D4CC 89fcffeb
	movs     r6, r0                   ; 0226D4D0 0060b0e1
	ldrmi    r6, [sl, #0x4c]          ; 0226D4D4 4c609a45
	b        .loc_0226D584            ; 0226D4D8 290000ea
.loc_0226D4DC:
	bl       Thunk_0207A3E0           ; 0226D4DC bf33f8eb
	and      r0, r0, #0x40            ; 0226D4E0 400000e2
	cmp      r0, #0x40                ; 0226D4E4 400050e3
	bne      .loc_0226D50C            ; 0226D4E8 0700001a
	cmp      r6, #0                   ; 0226D4EC 000056e3
	movne    r0, #1                   ; 0226D4F0 0100a013
	bne      .loc_0226D510            ; 0226D4F4 0500001a
	bl       PadGetPressed            ; 0226D4F8 b033f8eb
	and      r0, r0, #0x40            ; 0226D4FC 400000e2
	cmp      r0, #0x40                ; 0226D500 400050e3
	moveq    r0, #1                   ; 0226D504 0100a003
	beq      .loc_0226D510            ; 0226D508 0000000a
.loc_0226D50C:
	mov      r0, #0                   ; 0226D50C 0000a0e3
.loc_0226D510:
	cmp      r0, #0                   ; 0226D510 000050e3
	addne    r0, r6, #3               ; 0226D514 03008612
	lsrne    r1, r0, #0x1f            ; 0226D518 a01fa011
	rsbne    r0, r1, r0, lsl #30      ; 0226D51C 000f6110
	addne    r6, r1, r0, ror #30      ; 0226D520 606f8110
	bl       Thunk_0207A3E0           ; 0226D524 ad33f8eb
	and      r0, r0, #0x80            ; 0226D528 800000e2
	cmp      r0, #0x80                ; 0226D52C 800050e3
	bne      .loc_0226D554            ; 0226D530 0700001a
	cmp      r6, #3                   ; 0226D534 030056e3
	movne    r0, #1                   ; 0226D538 0100a013
	bne      .loc_0226D558            ; 0226D53C 0500001a
	bl       PadGetPressed            ; 0226D540 9e33f8eb
	and      r0, r0, #0x80            ; 0226D544 800000e2
	cmp      r0, #0x80                ; 0226D548 800050e3
	moveq    r0, #1                   ; 0226D54C 0100a003
	beq      .loc_0226D558            ; 0226D550 0000000a
.loc_0226D554:
	mov      r0, #0                   ; 0226D554 0000a0e3
.loc_0226D558:
	cmp      r0, #0                   ; 0226D558 000050e3
	addne    r0, r6, #5               ; 0226D55C 05008612
	lsrne    r1, r0, #0x1f            ; 0226D560 a01fa011
	rsbne    r0, r1, r0, lsl #30      ; 0226D564 000f6110
	addne    r6, r1, r0, ror #30      ; 0226D568 606f8110
	bl       PadGetPressed            ; 0226D56C 9333f8eb
	tst      r0, #1                   ; 0226D570 010010e3
	movne    sb, #1                   ; 0226D574 0190a013
	bl       PadGetPressed            ; 0226D578 9033f8eb
	tst      r0, #2                   ; 0226D57C 020010e3
	movne    r4, #1                   ; 0226D580 0140a013
.loc_0226D584:
	cmp      r4, #0                   ; 0226D584 000054e3
	beq      .loc_0226D5B0            ; 0226D588 0800000a
	mov      r0, r5                   ; 0226D58C 0500a0e1
	bl       SoundEffectPlay          ; 0226D590 0f7bf8eb
	mov      r0, sl                   ; 0226D594 0a00a0e1
	bl       NetSub_0226DC94          ; 0226D598 bd0100eb
	ldr      r0, [sl, #0x40]          ; 0226D59C 40009ae5
	sub      r1, r5, #3               ; 0226D5A0 031045e2
	mov      r2, #0                   ; 0226D5A4 0020a0e3
	bl       Sub_020E01E0             ; 0226D5A8 0ccbf9eb
	b        .loc_0226D7DC            ; 0226D5AC 8a0000ea
.loc_0226D5B0:
	cmp      sb, #0                   ; 0226D5B0 000059e3
	ldrne    r1, [sl, #0x4c]          ; 0226D5B4 4c109a15
	ldrne    r0, [sl, #0x5c]          ; 0226D5B8 5c009a15
	cmpne    r1, r0                   ; 0226D5BC 00005111
	bge      .loc_0226D5DC            ; 0226D5C0 050000aa
	mov      r0, #1                   ; 0226D5C4 0100a0e3
	bl       SoundEffectPlay          ; 0226D5C8 017bf8eb
	mov      r0, sl                   ; 0226D5CC 0a00a0e1
	bl       NetSub_0226DAD0          ; 0226D5D0 3e0100eb
	ldr      r0, [pc, #0x3a4]         ; 0226D5D4 a4039fe5
	b        .loc_0226CD50            ; 0226D5D8 dcfdffea
.loc_0226D5DC:
	ldr      r0, [sl, #0x4c]          ; 0226D5DC 4c009ae5
	cmp      r6, r0                   ; 0226D5E0 000056e1
	beq      .loc_0226D928            ; 0226D5E4 cf00000a
	mov      r0, #0                   ; 0226D5E8 0000a0e3
	str      r6, [sl, #0x4c]          ; 0226D5EC 4c608ae5
	bl       SoundEffectStop          ; 0226D5F0 397bf8eb
	mov      r0, #0                   ; 0226D5F4 0000a0e3
	bl       SoundEffectPlay          ; 0226D5F8 f57af8eb
	ldr      r1, [sl, #0x4c]          ; 0226D5FC 4c109ae5
	ldr      r0, [sl, #0x40]          ; 0226D600 40009ae5
	add      r1, r1, #0x14            ; 0226D604 141081e2
	b        .loc_0226CEF4            ; 0226D608 39feffea
.loc_0226D60C:
	mov      r1, sb                   ; 0226D60C 0910a0e1
	mov      r0, r5                   ; 0226D610 0500a0e1
	bl       NetSub_02266C1C          ; 0226D614 80e5ffeb
	mov      r0, sb                   ; 0226D618 0900a0e1
	bl       Sub_0226A11C             ; 0226D61C bef2ffeb
	sub      r0, r4, #0x5a            ; 0226D620 5a0044e2
.loc_0226D624:
	mov      r1, #0x1e                ; 0226D624 1e10a0e3
	str      r1, [sl, #0x50]          ; 0226D628 50108ae5
	b        .loc_0226CD50            ; 0226D62C c7fdffea
.loc_0226D630:
	bl       NetSub_02266C5C          ; 0226D630 89e5ffeb
	cmp      r0, #0xe                 ; 0226D634 0e0050e3
	bne      .loc_0226D64C            ; 0226D638 0300001a
	mov      r1, sb                   ; 0226D63C 0910a0e1
	mov      r0, r5                   ; 0226D640 0500a0e1
	bl       NetSub_02266C1C          ; 0226D644 74e5ffeb
	b        .loc_0226D928            ; 0226D648 b60000ea
.loc_0226D64C:
	bl       NetSub_02266C5C          ; 0226D64C 82e5ffeb
	cmp      r0, #0                   ; 0226D650 000050e3
	bne      .loc_0226D928            ; 0226D654 b300001a
	ldr      r0, [sl, #0x50]          ; 0226D658 50009ae5
	sub      r0, r0, #1               ; 0226D65C 010040e2
	cmp      r0, #0                   ; 0226D660 000050e3
	str      r0, [sl, #0x50]          ; 0226D664 50008ae5
	strle    r6, [sl, #0x1c]          ; 0226D668 1c608ad5
	b        .loc_0226D928            ; 0226D66C ad0000ea
.loc_0226D670:
	mov      r0, sl                   ; 0226D670 0a00a0e1
	bl       NetSub_0226DC94          ; 0226D674 860100eb
	ldr      r0, [sl, #0x40]          ; 0226D678 40009ae5
	mov      r2, sb                   ; 0226D67C 0920a0e1
	sub      r1, r8, #0x15            ; 0226D680 151048e2
	bl       Sub_020E01E0             ; 0226D684 d5caf9eb
	sub      r0, r4, #0xa             ; 0226D688 0a0044e2
	b        .loc_0226CD50            ; 0226D68C affdffea
.loc_0226D690:
	bl       Sub_02111110             ; 0226D690 9e8efaeb
	; ptr 0x02274780
	ldr      r0, [pc, #0x2d4]         ; 0226D694 d4029fe5
	bl       Sub_02111140             ; 0226D698 a88efaeb
	mov      r0, #0x1d                ; 0226D69C 1d00a0e3
	bl       Sub_0226AE7C             ; 0226D6A0 f5f5ffeb
	str      r0, [sp]                 ; 0226D6A4 00008de5
	mov      r0, sb                   ; 0226D6A8 0900a0e1
	mov      r1, sb                   ; 0226D6AC 0910a0e1
	mov      r2, sb                   ; 0226D6B0 0920a0e1
	mov      r3, sb                   ; 0226D6B4 0930a0e1
	bl       Sub_021111B0             ; 0226D6B8 bc8efaeb
	b        .loc_0226D3A4            ; 0226D6BC 38ffffea
.loc_0226D6C0:
	bl       SaveSub_02111320         ; 0226D6C0 168ffaeb
	cmp      r0, #0                   ; 0226D6C4 000050e3
	bne      .loc_0226D928            ; 0226D6C8 9600001a
	ldr      r1, [sl, #0x4c]          ; 0226D6CC 4c109ae5
	mov      r0, #5                   ; 0226D6D0 0500a0e3
	bl       NetSub_02266C1C          ; 0226D6D4 50e5ffeb
	ldr      r0, [sl, #0x4c]          ; 0226D6D8 4c009ae5
	ldr      r1, [sl, #0x28]          ; 0226D6DC 28109ae5
	bl       NetSub_02266D6C          ; 0226D6E0 a1e5ffeb
	add      r0, r4, #5               ; 0226D6E4 050084e2
	b        .loc_0226CD50            ; 0226D6E8 98fdffea
.loc_0226D6EC:
	bl       NetSub_02266C5C          ; 0226D6EC 5ae5ffeb
	cmp      r0, #0xa                 ; 0226D6F0 0a0050e3
	blt      .loc_0226D70C            ; 0226D6F4 040000ba
	ldr      r0, [sl, #0x40]          ; 0226D6F8 40009ae5
	mov      r1, sb                   ; 0226D6FC 0910a0e1
	bl       Sub_020DFF58             ; 0226D700 14caf9eb
.loc_0226D704:
	add      r0, r4, #0xa             ; 0226D704 0a0084e2
	b        .loc_0226D0E4            ; 0226D708 75feffea
.loc_0226D70C:
	bl       NetSub_02266C5C          ; 0226D70C 52e5ffeb
	cmp      r0, #7                   ; 0226D710 070050e3
	bne      .loc_0226D928            ; 0226D714 8300001a
	b        .loc_0226D778            ; 0226D718 160000ea
.loc_0226D71C:
	bl       NetSub_02266C5C          ; 0226D71C 4ee5ffeb
	cmp      r0, #0xe                 ; 0226D720 0e0050e3
	bne      .loc_0226D750            ; 0226D724 0900001a
	bl       Sub_0211129C             ; 0226D728 db8efaeb
	mov      r0, r5                   ; 0226D72C 0500a0e1
	mov      r1, sb                   ; 0226D730 0910a0e1
	bl       NetSub_02266C1C          ; 0226D734 38e5ffeb
	mov      r0, sb                   ; 0226D738 0900a0e1
	bl       Sub_0226A11C             ; 0226D73C 76f2ffeb
	ldr      r0, [sl, #0x40]          ; 0226D740 40009ae5
	sub      r1, r5, #3               ; 0226D744 031045e2
	mov      r2, sb                   ; 0226D748 0920a0e1
	b        .loc_0226D140            ; 0226D74C 7bfeffea
.loc_0226D750:
	bl       NetSub_02266C5C          ; 0226D750 41e5ffeb
	cmp      r0, #0xb                 ; 0226D754 0b0050e3
	bne      .loc_0226D76C            ; 0226D758 0300001a
	bl       Sub_0211129C             ; 0226D75C ce8efaeb
	str      r7, [sl, #0x34]          ; 0226D760 34708ae5
	str      fp, [sl, #0x1c]          ; 0226D764 1cb08ae5
	b        .loc_0226D928            ; 0226D768 6e0000ea
.loc_0226D76C:
	bl       NetSub_02266C5C          ; 0226D76C 3ae5ffeb
	cmp      r0, #7                   ; 0226D770 070050e3
	bne      .loc_0226D784            ; 0226D774 0200001a
.loc_0226D778:
	bl       Sub_0211129C             ; 0226D778 c78efaeb
	add      r0, r4, #0x5a            ; 0226D77C 5a0084e2
	b        .loc_0226CD50            ; 0226D780 72fdffea
.loc_0226D784:
	bl       Thunk_0207B370           ; 0226D784 f936f8eb
	cmp      r0, #0                   ; 0226D788 000050e3
	beq      .loc_0226D7BC            ; 0226D78C 0a00000a
	bl       TouchGetX                ; 0226D790 0637f8eb
	mov      r4, r0                   ; 0226D794 0040a0e1
	bl       TouchGetY                ; 0226D798 0837f8eb
	mov      r3, r0                   ; 0226D79C 0030a0e1
	ldr      r0, [sl, #0x40]          ; 0226D7A0 40009ae5
	sub      r1, r8, #0x15            ; 0226D7A4 151048e2
	mov      r2, r4                   ; 0226D7A8 0420a0e1
	bl       CacheMpu_020E00F0        ; 0226D7AC 4fcaf9eb
	cmp      r0, #0                   ; 0226D7B0 000050e3
	moveq    sb, r7                   ; 0226D7B4 0790a001
	b        .loc_0226D7C8            ; 0226D7B8 020000ea
.loc_0226D7BC:
	bl       PadGetPressed            ; 0226D7BC ff32f8eb
	tst      r0, #2                   ; 0226D7C0 020010e3
	movne    sb, r7                   ; 0226D7C4 0790a011
.loc_0226D7C8:
	cmp      sb, #0                   ; 0226D7C8 000059e3
	beq      .loc_0226D928            ; 0226D7CC 5500000a
	mov      r0, #2                   ; 0226D7D0 0200a0e3
	bl       SoundEffectPlay          ; 0226D7D4 7e7af8eb
	bl       Sub_0211129C             ; 0226D7D8 af8efaeb
.loc_0226D7DC:
	ldr      r0, [pc, #0x1a0]         ; 0226D7DC a0019fe5
	b        .loc_0226CD50            ; 0226D7E0 5afdffea
.loc_0226D7E4:
	bl       Sub_02111110             ; 0226D7E4 498efaeb
	; ptr 0x02274780
	ldr      r0, [pc, #0x180]         ; 0226D7E8 80019fe5
	bl       Sub_02111140             ; 0226D7EC 538efaeb
	mov      r5, #0x1f                ; 0226D7F0 1f50a0e3
	mov      r0, r5                   ; 0226D7F4 0500a0e1
	bl       Sub_0226AE7C             ; 0226D7F8 9ff5ffeb
	rsb      r3, r5, #0x520           ; 0226D7FC 523e65e2
	str      r0, [sp]                 ; 0226D800 00008de5
	mov      r0, sb                   ; 0226D804 0900a0e1
	mov      r1, sb                   ; 0226D808 0910a0e1
	mov      r2, sb                   ; 0226D80C 0920a0e1
	bl       Sub_021111B0             ; 0226D810 668efaeb
	ldr      r0, [sl, #0x40]          ; 0226D814 40009ae5
	mov      r1, sb                   ; 0226D818 0910a0e1
	mov      r2, sb                   ; 0226D81C 0920a0e1
	bl       Sub_020E01E0             ; 0226D820 6ecaf9eb
	add      r0, r4, #0x64            ; 0226D824 640084e2
	b        .loc_0226CD50            ; 0226D828 48fdffea
.loc_0226D82C:
	bl       Sub_02111304             ; 0226D82C b48efaeb
	cmp      r0, #0                   ; 0226D830 000050e3
	subne    r0, r4, #0xc8            ; 0226D834 c8004412
.loc_0226D838:
	strne    r0, [sl, #0x1c]          ; 0226D838 1c008a15
	b        .loc_0226D928            ; 0226D83C 390000ea
.loc_0226D840:
	bl       NetSub_02266C5C          ; 0226D840 05e5ffeb
	cmp      r0, #0                   ; 0226D844 000050e3
	bne      .loc_0226D928            ; 0226D848 3600001a
	mov      r6, #0x1e                ; 0226D84C 1e60a0e3
	mov      r0, r6                   ; 0226D850 0600a0e1
	bl       Sub_0226AE7C             ; 0226D854 88f5ffeb
	sub      r8, r6, #0x1f            ; 0226D858 1f8046e2
	str      r0, [sp, #4]             ; 0226D85C 04008de5
	add      r6, sl, #0x3c            ; 0226D860 3c608ae2
	mov      r3, #0x10                ; 0226D864 1030a0e3
	add      r0, sp, #0x70            ; 0226D868 70008de2
	add      r2, sp, #4               ; 0226D86C 04208de2
	mov      r1, sb                   ; 0226D870 0910a0e1
	str      r8, [sp, #0x78]          ; 0226D874 78808de5
	str      sb, [sp, #8]             ; 0226D878 08908de5
	str      sb, [sp, #0x70]          ; 0226D87C 70908de5
	str      sb, [sp, #0x74]          ; 0226D880 74908de5
	strb     sb, [sp, #0x7c]          ; 0226D884 7c90cde5
	strb     r7, [sp, #0x7d]          ; 0226D888 7d70cde5
	strb     r5, [sp, #0x7e]          ; 0226D88C 7e50cde5
	str      sb, [sp, #0x80]          ; 0226D890 80908de5
	str      r7, [sp, #0x84]          ; 0226D894 84708de5
	str      r6, [sp, #0x94]          ; 0226D898 94608de5
	str      r3, [sp, #0x98]          ; 0226D89C 98308de5
	str      sb, [sp, #0x9c]          ; 0226D8A0 9c908de5
	bl       MsgWindowOpen            ; 0226D8A4 85adf8eb
	b        .loc_0226D704            ; 0226D8A8 95ffffea
.loc_0226D8AC:
	bl       MsgWindowIsClosed        ; 0226D8AC adb4f8eb
	cmp      r0, #0                   ; 0226D8B0 000050e3
	strne    fp, [sl, #0x1c]          ; 0226D8B4 1cb08a15
	b        .loc_0226D928            ; 0226D8B8 1a0000ea
.loc_0226D8BC:
	mov      r1, r7                   ; 0226D8BC 0710a0e1
	mov      r2, sb                   ; 0226D8C0 0920a0e1
	sub      r3, r1, #2               ; 0226D8C4 023041e2
	mov      r0, #3                   ; 0226D8C8 0300a0e3
	bl       ScreenEffectStart        ; 0226D8CC c62ff8eb
	b        .loc_0226D0E0            ; 0226D8D0 02feffea
.loc_0226D8D4:
	mov      r0, #3                   ; 0226D8D4 0300a0e3
	bl       ScreenEffectIsIdle       ; 0226D8D8 1030f8eb
	cmp      r0, #0                   ; 0226D8DC 000050e3
	beq      .loc_0226D928            ; 0226D8E0 1000000a
	ldr      r0, [sl, #0x40]          ; 0226D8E4 40009ae5
	cmp      r0, #0                   ; 0226D8E8 000050e3
	blt      .loc_0226D900            ; 0226D8EC 030000ba
	bl       Sub_020DFFD8             ; 0226D8F0 b8c9f9eb
	mov      r0, #3                   ; 0226D8F4 0300a0e3
	sub      r0, r0, #4               ; 0226D8F8 040040e2
	str      r0, [sl, #0x40]          ; 0226D8FC 40008ae5
.loc_0226D900:
	ldr      r0, [sl, #0x44]          ; 0226D900 44009ae5
	cmp      r0, #0                   ; 0226D904 000050e3
	blt      .loc_0226D918            ; 0226D908 020000ba
	bl       Sub_020DFFD8             ; 0226D90C b1c9f9eb
	mvn      r0, #0                   ; 0226D910 0000e0e3
	str      r0, [sl, #0x44]          ; 0226D914 44008ae5
.loc_0226D918:
	ldr      r0, [sl, #0x20]          ; 0226D918 20009ae5
	bl       Sub_02106358             ; 0226D91C 8d62faeb
	mov      r0, sl                   ; 0226D920 0a00a0e1
	bl       TaskDelete               ; 0226D924 fb2df8eb
.loc_0226D928:
	mov      r0, #1                   ; 0226D928 0100a0e3
	add      sp, sp, #0xbc            ; 0226D92C bcd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226D930 f08fbde8
	.word    0x022747F0          ; 0226D934
	; ptr to string "wlStep=%d"
	.word    0x02275924          ; 0226D938
	.word    0x00001388          ; 0226D93C
	.word    0x00001770          ; 0226D940
	.word    0x000003F2          ; 0226D944
	.word    0x00000406          ; 0226D948
	.word    0x00000456          ; 0226D94C
	.word    0x00000BB8          ; 0226D950
	.word    0x000007DA          ; 0226D954
	.word    0x00000C26          ; 0226D958
	.word    0x00001072          ; 0226D95C
	.word    0x02274784          ; 0226D960
	.word    0x022747B4          ; 0226D964
	.word    0x022747FC          ; 0226D968
	.word    0x0227486C          ; 0226D96C
	.word    0x02274780          ; 0226D970
	.word    0x00000501          ; 0226D974
	.word    0x00000BCC          ; 0226D978
	.word    0x00000C94          ; 0226D97C
	.word    0x0000105E          ; 0226D980
	.word    0x0000100E          ; 0226D984


NetSub_0226D988::
; General logic (not yet identified)
; arm at 0x0226D988, 0x148 bytes
; calls: Sub_0226AE7C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0226D988 f8432de9
	sub      sp, sp, #0x38            ; 0226D98C 38d04de2
	ldr      r1, [pc, #0x134]         ; 0226D990 34119fe5
	mov      sb, r0                   ; 0226D994 0090a0e1
	ldr      r0, [r1]                 ; 0226D998 000091e5
	mov      r1, #0xa0                ; 0226D99C a010a0e3
	mov      r2, #4                   ; 0226D9A0 0420a0e3
	bl       HeapAlloc                ; 0226D9A4 48ebf6eb
	movs     r4, r0                   ; 0226D9A8 0040b0e1
	beq      .loc_0226D9B4            ; 0226D9AC 0000000a
	bl       AllocCountInc            ; 0226D9B0 d831f8eb
.loc_0226D9B4:
	mov      r8, #6                   ; 0226D9B4 0680a0e3
	mov      r0, r8                   ; 0226D9B8 0800a0e1
	str      r4, [sb, #0x58]          ; 0226D9BC 584089e5
	bl       ResourceRefAcquire       ; 0226D9C0 d96cf8eb
	mov      r7, #0                   ; 0226D9C4 0070a0e3
	mov      r0, r7                   ; 0226D9C8 0700a0e1
	bl       ResourceRefAcquire       ; 0226D9CC d66cf8eb
	mov      r5, #2                   ; 0226D9D0 0250a0e3
	mov      r6, #1                   ; 0226D9D4 0160a0e3
	mov      r0, #4                   ; 0226D9D8 0400a0e3
	str      r0, [sp, #0x18]          ; 0226D9DC 18008de5
	mov      r0, #0x20                ; 0226D9E0 2000a0e3
	add      r4, sp, #8               ; 0226D9E4 08408de2
	str      r7, [sp, #8]             ; 0226D9E8 08708de5
	str      r5, [sp, #0xc]           ; 0226D9EC 0c508de5
	str      r8, [sp, #0x10]          ; 0226D9F0 10808de5
	str      r8, [sp, #0x14]          ; 0226D9F4 14808de5
	str      r6, [sp, #0x1c]          ; 0226D9F8 1c608de5
	str      r7, [sp, #0x20]          ; 0226D9FC 20708de5
	str      r6, [sp, #0x24]          ; 0226DA00 24608de5
	strh     r5, [sp, #0x2a]          ; 0226DA04 ba52cde1
	strh     r7, [sp, #0x2c]          ; 0226DA08 bc72cde1
	strh     r5, [sp, #0x2e]          ; 0226DA0C be52cde1
	strh     r5, [sp, #0x30]          ; 0226DA10 b053cde1
	strh     r0, [sp, #0x28]          ; 0226DA14 b802cde1
	ldr      r0, [sb, #0x58]          ; 0226DA18 580099e5
	mov      r1, r4                   ; 0226DA1C 0410a0e1
	bl       Thunk_02088E5C           ; 0226DA20 0d6df8eb
	mov      r8, #0x16                ; 0226DA24 1680a0e3
	mov      r0, r8                   ; 0226DA28 0800a0e1
	bl       Sub_0226AE7C             ; 0226DA2C 12f5ffeb
	sub      r2, r8, #0x17            ; 0226DA30 172048e2
	ldr      r8, [sb, #0x58]          ; 0226DA34 588099e5
	mov      r1, r7                   ; 0226DA38 0710a0e1
	str      r2, [sp]                 ; 0226DA3C 00208de5
	str      r0, [sp, #4]             ; 0226DA40 04008de5
	mov      r0, r8                   ; 0226DA44 0800a0e1
	mov      r2, r7                   ; 0226DA48 0720a0e1
	mov      r3, r7                   ; 0226DA4C 0730a0e1
	bl       CanvasDrawText           ; 0226DA50 096ef8eb
	mov      r0, r8                   ; 0226DA54 0800a0e1
	bl       CanvasUpload             ; 0226DA58 116ef8eb
	ldr      r0, [sb, #0x58]          ; 0226DA5C 580099e5
	mov      r2, #5                   ; 0226DA60 0520a0e3
	ldrh     r3, [r0, #0x3e]          ; 0226DA64 be33d0e1
	mov      r1, r4                   ; 0226DA68 0410a0e1
	add      r0, r0, #0x50            ; 0226DA6C 500080e2
	str      r2, [sp, #0x18]          ; 0226DA70 18208de5
	add      r2, r3, #1               ; 0226DA74 012083e2
	lsl      r2, r2, #0x10            ; 0226DA78 0228a0e1
	lsr      r2, r2, #0x10            ; 0226DA7C 2228a0e1
	str      r2, [sp, #0x24]          ; 0226DA80 24208de5
	mov      r2, #3                   ; 0226DA84 0320a0e3
	str      r2, [sp, #0x1c]          ; 0226DA88 1c208de5
	strh     r2, [sp, #0x2c]          ; 0226DA8C bc22cde1
	mov      r2, #0x1c                ; 0226DA90 1c20a0e3
	strh     r2, [sp, #0x28]          ; 0226DA94 b822cde1
	mov      r2, #8                   ; 0226DA98 0820a0e3
	strh     r2, [sp, #0x2a]          ; 0226DA9C ba22cde1
	mov      r2, #0xa                 ; 0226DAA0 0a20a0e3
	str      r5, [sp, #0xc]           ; 0226DAA4 0c508de5
	str      r6, [sp, #0x14]          ; 0226DAA8 14608de5
	str      r7, [sp, #8]             ; 0226DAAC 08708de5
	str      r7, [sp, #0x10]          ; 0226DAB0 10708de5
	str      r7, [sp, #0x20]          ; 0226DAB4 20708de5
	strh     r7, [sp, #0x30]          ; 0226DAB8 b073cde1
	strh     r2, [sp, #0x2e]          ; 0226DABC be22cde1
	bl       Thunk_02088E5C           ; 0226DAC0 e56cf8eb
	add      sp, sp, #0x38            ; 0226DAC4 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226DAC8 f883bde8
	.word    0x02173614          ; 0226DACC


NetSub_0226DAD0::
; Contains a loop
; arm at 0x0226DAD0, 0x1C4 bytes
; calls: NetSub_02266D34, NetSub_02266D6C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0226DAD0 f84f2de9
	sub      sp, sp, #0x70            ; 0226DAD4 70d04de2
	mov      r7, r0                   ; 0226DAD8 0070a0e1
	ldr      r0, [r7, #0x58]          ; 0226DADC 580097e5
	add      r0, r0, #0x50            ; 0226DAE0 500080e2
	bl       CanvasClear              ; 0226DAE4 f96df8eb
	bl       NetSub_02266D34          ; 0226DAE8 91e4ffeb
	mov      fp, r0                   ; 0226DAEC 00b0a0e1
	cmp      fp, #0                   ; 0226DAF0 00005be3
	mov      r5, #0                   ; 0226DAF4 0050a0e3
	ble      .loc_0226DBCC            ; 0226DAF8 330000da
	add      r4, sp, #0x30            ; 0226DAFC 30408de2
	mvn      sl, #0                   ; 0226DB00 00a0e0e3
	mov      sb, r5                   ; 0226DB04 0590a0e1
.loc_0226DB08:
	mov      r0, r5                   ; 0226DB08 0500a0e1
	add      r1, sp, #0x18            ; 0226DB0C 18108de2
	bl       NetSub_02266D6C          ; 0226DB10 95e4ffeb
	cmp      r0, #0                   ; 0226DB14 000050e3
	beq      .loc_0226DBC0            ; 0226DB18 2800000a
	ldr      r3, [r4, #0x14]          ; 0226DB1C 143094e5
	; ptr 0x02275930
	ldr      r2, [pc, #0x168]         ; 0226DB20 68219fe5
	add      r0, sp, #8               ; 0226DB24 08008de2
	mov      r1, #0xe                 ; 0226DB28 0e10a0e3
	bl       Sub_020E9FC8             ; 0226DB2C 25f1f9eb
	ldr      r8, [r7, #0x58]          ; 0226DB30 588097e5
	lsl      r6, r5, #4               ; 0226DB34 0562a0e1
	str      sl, [sp]                 ; 0226DB38 00a08de5
	add      r0, r8, #0x50            ; 0226DB3C 500088e2
	mov      r1, sb                   ; 0226DB40 0910a0e1
	mov      r2, r6                   ; 0226DB44 0620a0e1
	mov      r3, sb                   ; 0226DB48 0930a0e1
	str      r4, [sp, #4]             ; 0226DB4C 04408de5
	bl       CanvasDrawText           ; 0226DB50 c96df8eb
	add      r0, r8, #0x50            ; 0226DB54 500088e2
	bl       CanvasUpload             ; 0226DB58 d16df8eb
	ldrh     r0, [r4, #0x18]          ; 0226DB5C b801d4e1
	add      r0, r0, #0x55            ; 0226DB60 550080e2
	add      r0, r0, #0xa00           ; 0226DB64 0a0c80e2
	bl       MsgGetStringBank7        ; 0226DB68 4162faeb
	ldr      r8, [r7, #0x58]          ; 0226DB6C 588097e5
	mov      r1, #0x40                ; 0226DB70 4010a0e3
	str      sl, [sp]                 ; 0226DB74 00a08de5
	str      r0, [sp, #4]             ; 0226DB78 04008de5
	add      r0, r8, #0x50            ; 0226DB7C 500088e2
	mov      r2, r6                   ; 0226DB80 0620a0e1
	mov      r3, sb                   ; 0226DB84 0930a0e1
	bl       CanvasDrawText           ; 0226DB88 bb6df8eb
	add      r0, r8, #0x50            ; 0226DB8C 500088e2
	bl       CanvasUpload             ; 0226DB90 c36df8eb
	mov      r2, r6                   ; 0226DB94 0620a0e1
	ldr      r6, [r7, #0x58]          ; 0226DB98 586097e5
	add      r0, sp, #8               ; 0226DB9C 08008de2
	str      sl, [sp]                 ; 0226DBA0 00a08de5
	str      r0, [sp, #4]             ; 0226DBA4 04008de5
	mov      r1, #0xa8                ; 0226DBA8 a810a0e3
	add      r0, r6, #0x50            ; 0226DBAC 500086e2
	mov      r3, sb                   ; 0226DBB0 0930a0e1
	bl       CanvasDrawText           ; 0226DBB4 b06df8eb
	add      r0, r6, #0x50            ; 0226DBB8 500086e2
	bl       CanvasUpload             ; 0226DBBC b86df8eb
.loc_0226DBC0:
	add      r5, r5, #1               ; 0226DBC0 015085e2
	cmp      r5, fp                   ; 0226DBC4 0b0055e1
	blt      .loc_0226DB08            ; 0226DBC8 ceffffba
.loc_0226DBCC:
	cmp      r5, #4                   ; 0226DBCC 040055e3
	addge    sp, sp, #0x70            ; 0226DBD0 70d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226DBD4 f88fbda8
	mov      r4, #0x39                ; 0226DBD8 3940a0e3
	mvn      sl, #0                   ; 0226DBDC 00a0e0e3
	mov      sb, #0                   ; 0226DBE0 0090a0e3
	mov      fp, #0x3e                ; 0226DBE4 3eb0a0e3
.loc_0226DBE8:
	mov      r0, r4                   ; 0226DBE8 0400a0e1
	bl       MsgGetStringBank7        ; 0226DBEC 2062faeb
	ldr      r8, [r7, #0x58]          ; 0226DBF0 588097e5
	lsl      r6, r5, #4               ; 0226DBF4 0562a0e1
	str      sl, [sp]                 ; 0226DBF8 00a08de5
	str      r0, [sp, #4]             ; 0226DBFC 04008de5
	add      r0, r8, #0x50            ; 0226DC00 500088e2
	mov      r1, sb                   ; 0226DC04 0910a0e1
	mov      r2, r6                   ; 0226DC08 0620a0e1
	mov      r3, sb                   ; 0226DC0C 0930a0e1
	bl       CanvasDrawText           ; 0226DC10 996df8eb
	add      r0, r8, #0x50            ; 0226DC14 500088e2
	bl       CanvasUpload             ; 0226DC18 a16df8eb
	mov      r0, fp                   ; 0226DC1C 0b00a0e1
	bl       MsgGetStringBank7        ; 0226DC20 1362faeb
	ldr      r8, [r7, #0x58]          ; 0226DC24 588097e5
	mov      r1, #0x40                ; 0226DC28 4010a0e3
	str      sl, [sp]                 ; 0226DC2C 00a08de5
	str      r0, [sp, #4]             ; 0226DC30 04008de5
	add      r0, r8, #0x50            ; 0226DC34 500088e2
	mov      r2, r6                   ; 0226DC38 0620a0e1
	mov      r3, sb                   ; 0226DC3C 0930a0e1
	bl       CanvasDrawText           ; 0226DC40 8d6df8eb
	add      r0, r8, #0x50            ; 0226DC44 500088e2
	bl       CanvasUpload             ; 0226DC48 956df8eb
	mov      r0, #0x3a                ; 0226DC4C 3a00a0e3
	bl       MsgGetStringBank7        ; 0226DC50 0762faeb
	mov      r2, r6                   ; 0226DC54 0620a0e1
	ldr      r6, [r7, #0x58]          ; 0226DC58 586097e5
	mov      r1, #0xa8                ; 0226DC5C a810a0e3
	str      sl, [sp]                 ; 0226DC60 00a08de5
	str      r0, [sp, #4]             ; 0226DC64 04008de5
	add      r0, r6, #0x50            ; 0226DC68 500086e2
	mov      r3, sb                   ; 0226DC6C 0930a0e1
	bl       CanvasDrawText           ; 0226DC70 816df8eb
	add      r0, r6, #0x50            ; 0226DC74 500086e2
	bl       CanvasUpload             ; 0226DC78 896df8eb
	add      r5, r5, #1               ; 0226DC7C 015085e2
	cmp      r5, #4                   ; 0226DC80 040055e3
	blt      .loc_0226DBE8            ; 0226DC84 d7ffffba
	add      sp, sp, #0x70            ; 0226DC88 70d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226DC8C f88fbde8
	.word    0x02275930          ; 0226DC90


NetSub_0226DC94::
; Leaf function (calls nothing)
; arm at 0x0226DC94, 0xA4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0226DC94 f0402de9
	sub      sp, sp, #0xc             ; 0226DC98 0cd04de2
	mov      r5, #0                   ; 0226DC9C 0050a0e3
	mov      r6, #0x20                ; 0226DCA0 2060a0e3
	mov      r4, #2                   ; 0226DCA4 0240a0e3
	mov      r7, r0                   ; 0226DCA8 0070a0e1
	mov      r0, r5                   ; 0226DCAC 0500a0e1
	mov      r1, r4                   ; 0226DCB0 0410a0e1
	mov      r2, r5                   ; 0226DCB4 0520a0e1
	mov      r3, r5                   ; 0226DCB8 0530a0e1
	str      r6, [sp]                 ; 0226DCBC 00608de5
	bl       Sub_0207B7B0             ; 0226DCC0 ba36f8eb
	str      r6, [sp]                 ; 0226DCC4 00608de5
	mov      r0, #0x18                ; 0226DCC8 1800a0e3
	str      r0, [sp, #4]             ; 0226DCCC 04008de5
	mov      r0, r5                   ; 0226DCD0 0500a0e1
	mov      r1, r4                   ; 0226DCD4 0410a0e1
	mov      r2, r5                   ; 0226DCD8 0520a0e1
	mov      r3, r5                   ; 0226DCDC 0530a0e1
	str      r5, [sp, #8]             ; 0226DCE0 08508de5
	bl       GfxDrawClipped           ; 0226DCE4 023ef8eb
	ldr      r0, [r7, #0x58]          ; 0226DCE8 580097e5
	bl       GfxResourceFree          ; 0226DCEC 496df8eb
	ldr      r0, [r7, #0x58]          ; 0226DCF0 580097e5
	add      r0, r0, #0x50            ; 0226DCF4 500080e2
	bl       GfxResourceFree          ; 0226DCF8 466df8eb
	mov      r0, r5                   ; 0226DCFC 0500a0e1
	bl       ResourceRefRelease       ; 0226DD00 276cf8eb
	mov      r0, #6                   ; 0226DD04 0600a0e3
	bl       ResourceRefRelease       ; 0226DD08 256cf8eb
	ldr      r4, [r7, #0x58]          ; 0226DD0C 584097e5
	cmp      r4, #0                   ; 0226DD10 000054e3
	beq      .loc_0226DD1C            ; 0226DD14 0000000a
	bl       AllocCountDec            ; 0226DD18 0431f8eb
.loc_0226DD1C:
	ldr      r0, [pc, #0x10]          ; 0226DD1C 10009fe5
	mov      r1, r4                   ; 0226DD20 0410a0e1
	ldr      r0, [r0]                 ; 0226DD24 000090e5
	bl       HeapFree                 ; 0226DD28 73eaf6eb
	add      sp, sp, #0xc             ; 0226DD2C 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0226DD30 f080bde8
	.word    0x02173614          ; 0226DD34

