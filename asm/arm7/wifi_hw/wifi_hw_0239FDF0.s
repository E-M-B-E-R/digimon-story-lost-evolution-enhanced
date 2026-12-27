; wifi_hw/wifi_hw_0239FDF0.s  0x0239FDF0-0x023A16E8  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_0239FDF0::
; General logic (not yet identified)
; arm at 0x0239FDF0, 0x38 bytes, class: wifi_hw
; calls: WifiHw_0239AFB8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239FDF0 08402de9
	ldr      r0, [pc, #0x28]          ; 0239FDF4 28009fe5
	ldr      r0, [r0]                 ; 0239FDF8 000090e5
	add      r0, r0, #0x300           ; 0239FDFC 030c80e2
	ldrh     r0, [r0, #0x4c]          ; 0239FE00 bc04d0e1
	cmp      r0, #0                   ; 0239FE04 000050e3
	mov      r0, #1                   ; 0239FE08 0100a0e3
	beq      .loc_0239FE1C            ; 0239FE0C 0200000a
	strh     r0, [r1, #2]             ; 0239FE10 b200c1e1
	bl       WifiHw_0239AFB8          ; 0239FE14 67ecffeb
	mov      r0, #0                   ; 0239FE18 0000a0e3
.loc_0239FE1C:
	pop      {r3, lr}                 ; 0239FE1C 0840bde8
	bx       lr                       ; 0239FE20 1eff2fe1
	.word    0x0380FFF4          ; 0239FE24


WifiHw_0239FE28::
; Accesses hardware: WiFi hardware
; arm at 0x0239FE28, 0xA4 bytes, class: wifi_hw
; calls: WifiHw_0239B3FC, Sub_0239B470
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239FE28 10402de9
	ldr      r0, [pc, #0x88]          ; 0239FE2C 88009fe5
	mov      r4, r1                   ; 0239FE30 0140a0e1
	mov      r3, #9                   ; 0239FE34 0930a0e3
	add      r1, r4, #6               ; 0239FE38 061084e2
	mov      r2, #8                   ; 0239FE3C 0820a0e3
	strh     r3, [r4, #2]             ; 0239FE40 b230c4e1
	bl       #0x33ae620               ; 0239FE44 f53940eb
	; HW: WiFi hardware
	ldr      r1, [pc, #0x70]          ; 0239FE48 70109fe5
	ldr      r0, [pc, #0x70]          ; 0239FE4C 70009fe5
	ldrh     r1, [r1]                 ; 0239FE50 b010d1e1
	strh     r1, [r4, #0xe]           ; 0239FE54 be10c4e1
	ldr      r0, [r0]                 ; 0239FE58 000090e5
	add      r0, r0, #0x600           ; 0239FE5C 060c80e2
	ldrh     r0, [r0, #0x94]          ; 0239FE60 b409d0e1
	tst      r0, #0x8000              ; 0239FE64 020910e3
	moveq    r1, #0x6d                ; 0239FE68 6d10a003
	ldreq    r0, [pc, #0x54]          ; 0239FE6C 54009f05
	strheq   r1, [r4, #0x10]          ; 0239FE70 b011c401
	beq      .loc_0239FE88            ; 0239FE74 0300000a
	mov      r0, #0                   ; 0239FE78 0000a0e3
	bl       WifiHw_0239B3FC          ; 0239FE7C 5eedffeb
	strh     r0, [r4, #0x10]          ; 0239FE80 b001c4e1
	bl       Sub_0239B470             ; 0239FE84 79edffeb
.loc_0239FE88:
	strh     r0, [r4, #0x12]          ; 0239FE88 b201c4e1
	ldr      r0, [pc, #0x30]          ; 0239FE8C 30009fe5
	ldr      r1, [r0]                 ; 0239FE90 001090e5
	add      r0, r1, #0x600           ; 0239FE94 060c81e2
	ldrh     r0, [r0, #0x94]          ; 0239FE98 b409d0e1
	tst      r0, #0x4000              ; 0239FE9C 010910e3
	addne    r0, r1, #0x500           ; 0239FEA0 050c8112
	ldrhne   r0, [r0, #0xfc]          ; 0239FEA4 bc0fd011
	moveq    r0, #2                   ; 0239FEA8 0200a003
	strh     r0, [r4, #0x14]          ; 0239FEAC b401c4e1
	mov      r0, #0                   ; 0239FEB0 0000a0e3
	pop      {r4, lr}                 ; 0239FEB4 1040bde8
	bx       lr                       ; 0239FEB8 1eff2fe1
	.word    0x027F6478          ; 0239FEBC
	; HW: WiFi hardware
	.word    0x04808000          ; 0239FEC0
	.word    0x0380FFF4          ; 0239FEC4
	.word    0x0000933D          ; 0239FEC8


WifiHw_0239FECC::
; General logic (not yet identified)
; arm at 0x0239FECC, 0x54 bytes, class: wifi_hw
; calls: WifiHw_0239AFE4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239FECC 38402de9
	ldr      r4, [pc, #0x44]          ; 0239FED0 44409fe5
	mov      r5, r1                   ; 0239FED4 0150a0e1
	ldr      r0, [r4]                 ; 0239FED8 000094e5
	add      r0, r0, #0x300           ; 0239FEDC 030c80e2
	ldrh     r0, [r0, #0x4c]          ; 0239FEE0 bc04d0e1
	cmp      r0, #0                   ; 0239FEE4 000050e3
	moveq    r0, #1                   ; 0239FEE8 0100a003
	beq      .loc_0239FF14            ; 0239FEEC 0800000a
	mov      r0, #0x5c                ; 0239FEF0 5c00a0e3
	strh     r0, [r5, #2]             ; 0239FEF4 b200c5e1
	bl       WifiHw_0239AFE4          ; 0239FEF8 39ecffeb
	ldr      r0, [r4]                 ; 0239FEFC 000094e5
	add      r1, r5, #8               ; 0239FF00 081085e2
	add      r0, r0, #0x540           ; 0239FF04 150d80e2
	mov      r2, #0xb4                ; 0239FF08 b420a0e3
	bl       #0x33ae650               ; 0239FF0C cf3940eb
	mov      r0, #0                   ; 0239FF10 0000a0e3
.loc_0239FF14:
	pop      {r3, r4, r5, lr}         ; 0239FF14 3840bde8
	bx       lr                       ; 0239FF18 1eff2fe1
	.word    0x0380FFF4          ; 0239FF1C


WifiHw_0239FF20::
; Leaf function (calls nothing)
; arm at 0x0239FF20, 0x28 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239FF20 1c009fe5
	mov      r2, #2                   ; 0239FF24 0220a0e3
	strh     r2, [r1, #2]             ; 0239FF28 b220c1e1
	ldr      r2, [r0]                 ; 0239FF2C 002090e5
	mov      r0, #0                   ; 0239FF30 0000a0e3
	add      r2, r2, #0x300           ; 0239FF34 032c82e2
	ldrh     r2, [r2, #0x4c]          ; 0239FF38 bc24d2e1
	strh     r2, [r1, #6]             ; 0239FF3C b620c1e1
	bx       lr                       ; 0239FF40 1eff2fe1
	.word    0x0380FFF4          ; 0239FF44


WifiHw_0239FF48::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x0239FF48, 0x33C bytes, class: wifi_hw
; calls: Sub_023A59F4, Sub_023A5B30, WifiHw_0239B3FC, WifiHw_0239B420, Thunk_0239B7CC, WifiHw_0239A770, Sub_0239B85C
; called from 0 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0239FF48 fc472de9
	ldr      r2, [pc, #0x2fc]         ; 0239FF4C fc229fe5
	mov      r7, r0                   ; 0239FF50 0070a0e1
	ldr      r2, [r2]                 ; 0239FF54 002092e5
	mov      r0, #1                   ; 0239FF58 0100a0e3
	add      sb, r2, #0x344           ; 0239FF5C d19f82e2
	strh     r0, [r1, #2]             ; 0239FF60 b200c1e1
	ldrh     r1, [sb, #8]             ; 0239FF64 b810d9e1
	mov      r4, #6                   ; 0239FF68 0640a0e3
	and      r1, r1, #0xf0            ; 0239FF6C f01001e2
	cmp      r1, #0x10                ; 0239FF70 100051e3
	mov      r6, #0                   ; 0239FF74 0060a0e3
	mov      r8, #2                   ; 0239FF78 0280a0e3
	mov      r5, r0                   ; 0239FF7C 0050a0e1
	bne      .loc_023A0248            ; 0239FF80 b000001a
	ldrh     r0, [r7, #0x10]          ; 0239FF84 b001d7e1
	cmp      r0, #1                   ; 0239FF88 010050e3
	movhi    r0, #5                   ; 0239FF8C 0500a083
	bhi      .loc_023A0248            ; 0239FF90 ac00008a
	ldrh     r0, [r7, #0x14]          ; 0239FF94 b401d7e1
	cmp      r0, #0xa                 ; 0239FF98 0a0050e3
	cmpne    r0, #0x14                ; 0239FF9C 14005013
	movne    r0, #5                   ; 0239FFA0 0500a013
	bne      .loc_023A0248            ; 0239FFA4 a700001a
	ldrh     r0, [r7, #0x12]          ; 0239FFA8 b201d7e1
	cmp      r0, #4                   ; 0239FFAC 040050e3
	movhi    r0, #5                   ; 0239FFB0 0500a083
	bhi      .loc_023A0248            ; 0239FFB4 a300008a
	mov      r0, r6                   ; 0239FFB8 0600a0e1
	bl       Sub_023A59F4             ; 0239FFBC 8c1600eb
	cmp      r0, #0                   ; 0239FFC0 000050e3
	movne    r0, #0xe                 ; 0239FFC4 0e00a013
	bne      .loc_023A0248            ; 0239FFC8 9e00001a
	ldrh     r0, [r7, #0x10]          ; 0239FFCC b001d7e1
	cmp      r0, #0                   ; 0239FFD0 000050e3
	beq      .loc_023A01CC            ; 0239FFD4 7c00000a
	cmp      r0, #1                   ; 0239FFD8 010050e3
	bne      .loc_023A0244            ; 0239FFDC 9800001a
	ldrh     r0, [sb, #8]             ; 0239FFE0 b800d9e1
	cmp      r0, #0x10                ; 0239FFE4 100050e3
	movne    r0, #1                   ; 0239FFE8 0100a013
	bne      .loc_023A0248            ; 0239FFEC 9500001a
	add      r2, sp, #0               ; 0239FFF0 00208de2
	mov      r1, r5                   ; 0239FFF4 0510a0e1
	mov      r0, #0x65                ; 0239FFF8 6500a0e3
	str      r6, [sp]                 ; 0239FFFC 00608de5
	bl       Sub_023A5B30             ; 023A0000 ca1600eb
	ldr      r6, [sp]                 ; 023A0004 00609de5
	mov      r0, r5                   ; 023A0008 0500a0e1
	bl       WifiHw_0239B3FC          ; 023A000C faecffeb
	cmp      r6, r0                   ; 023A0010 000056e1
	beq      .loc_023A002C            ; 023A0014 0400000a
	mov      r0, r5                   ; 023A0018 0500a0e1
	mov      r1, r6                   ; 023A001C 0610a0e1
	bl       WifiHw_0239B420          ; 023A0020 feecffeb
	ldr      r0, [pc, #0x228]         ; 023A0024 28029fe5
	bl       Thunk_0239B7CC           ; 023A0028 e7edffeb
.loc_023A002C:
	ldrh     r0, [r7, #0x12]          ; 023A002C b201d7e1
	cmp      r0, #4                   ; 023A0030 040050e3
	bhi      .loc_023A0244            ; 023A0034 8200008a
	add      r0, pc, r0, lsl #1       ; 023A0038 80008fe0
	ldrh     r0, [r0, #4]             ; 023A003C b400d0e1
	add      pc, pc, r0               ; 023A0040 00f08fe0
	.word    0x00080008          ; 023A0044
	.word    0x009C0008          ; 023A0048
	.word    0x009A009C          ; 023A004C
.loc_023A0050:
	mov      r0, #0x11                ; 023A0050 1100a0e3
	strh     r0, [sb, #8]             ; 023A0054 b800c9e1
	ldrh     r0, [r7, #0x16]          ; 023A0058 b601d7e1
	mov      r1, #1                   ; 023A005C 0110a0e3
	bl       WifiHw_0239A770          ; 023A0060 c2e9ffeb
	; HW: WiFi hardware
	ldr      r1, [pc, #0x1ec]         ; 023A0064 ec119fe5
	mov      r2, #0x8000              ; 023A0068 0229a0e3
	ldr      r0, [pc, #0x1e8]         ; 023A006C e8019fe5
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 023A0070 b020c1e1
	bl       Thunk_0239B7CC           ; 023A0074 d4edffeb
	ldrh     r1, [r7, #0x14]          ; 023A0078 b411d7e1
	mov      r0, #2                   ; 023A007C 0200a0e3
	strh     r1, [sb, #0x16]          ; 023A0080 b611c9e1
	bl       WifiHw_0239B3FC          ; 023A0084 dcecffeb
	str      r0, [sp]                 ; 023A0088 00008de5
	ldrh     r1, [r7, #0x12]          ; 023A008C b211d7e1
	; HW: WiFi hardware
	ldr      r2, [pc, #0x1c8]         ; 023A0090 c8219fe5
	cmp      r1, #1                   ; 023A0094 010051e3
	orrls    r0, r0, #0x10            ; 023A0098 10008093
	strls    r0, [sp]                 ; 023A009C 00008d95
	ldrh     r0, [r7, #0x14]          ; 023A00A0 b401d7e1
	; HW: WiFi hardware
	strh     r0, [r2]                 ; 023A00A4 b000c2e1
	ldrh     r0, [r7, #0x12]          ; 023A00A8 b201d7e1
	cmp      r0, #1                   ; 023A00AC 010050e3
	ldreq    r1, [sp]                 ; 023A00B0 00109d05
	moveq    r0, #3                   ; 023A00B4 0300a003
	orreq    r1, r1, #0x20            ; 023A00B8 20108103
	streq    r1, [sp]                 ; 023A00BC 00108d05
	; HW: WiFi hardware
	strheq   r0, [r2, #-2]            ; 023A00C0 b2004201
	; HW: WiFi hardware
	strhne   r0, [r2, #-2]            ; 023A00C4 b2004211
	ldr      r1, [sp]                 ; 023A00C8 00109de5
	mov      r0, #2                   ; 023A00CC 0200a0e3
	bl       WifiHw_0239B420          ; 023A00D0 d2ecffeb
	ldr      r1, [pc, #0x188]         ; 023A00D4 88119fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x188]         ; 023A00D8 88019fe5
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023A00DC b010c0e1
	b        .loc_023A0244            ; 023A00E0 570000ea
.loc_023A00E4:
	ldr      r0, [pc, #0x164]         ; 023A00E4 64019fe5
	ldr      r0, [r0]                 ; 023A00E8 000090e5
	add      r6, r0, #0x344           ; 023A00EC d16f80e2
	bl       #0x33a8c24               ; 023A00F0 cb2240eb
	bl       #0x33a8f68               ; 023A00F4 9b2340eb
	mov      r0, r4                   ; 023A00F8 0400a0e1
	bl       WifiHw_0239B3FC          ; 023A00FC beecffeb
	strh     r0, [r6, #0xac]          ; 023A0100 bc0ac6e1
	ldrh     r0, [r7, #0x12]          ; 023A0104 b201d7e1
	cmp      r0, #4                   ; 023A0108 040050e3
	bne      .loc_023A011C            ; 023A010C 0200001a
	mov      r0, r4                   ; 023A0110 0400a0e1
	mov      r1, #0                   ; 023A0114 0010a0e3
	bl       WifiHw_0239B420          ; 023A0118 c0ecffeb
.loc_023A011C:
	; HW: WiFi hardware
	ldr      sb, [pc, #0x148]         ; 023A011C 48919fe5
	mov      sl, #0                   ; 023A0120 00a0a0e3
	mov      r0, sl                   ; 023A0124 0a00a0e1
	; HW: WiFi hardware
	mov      r1, sb                   ; 023A0128 0910a0e1
	mov      r2, #0xc                 ; 023A012C 0c20a0e3
	bl       #0x33ae608               ; 023A0130 343940eb
	mov      r0, #0x14                ; 023A0134 1400a0e3
	; HW: WiFi hardware
	strh     r0, [sb, #8]             ; 023A0138 b800c9e1
	mov      r0, #0x7d0               ; 023A013C 7d0ea0e3
	; HW: WiFi hardware
	strh     r0, [sb, #0xa]           ; 023A0140 ba00c9e1
	ldr      r1, [pc, #0x124]         ; 023A0144 24119fe5
	ldr      r0, [pc, #0x124]         ; 023A0148 24019fe5
	; HW: WiFi hardware
	add      r2, sb, #0xc             ; 023A014C 0c2089e2
.loc_023A0150:
	add      sl, sl, #2               ; 023A0150 02a08ae2
	cmp      sl, r0                   ; 023A0154 00005ae1
	; HW: WiFi hardware
	strh     r1, [r2], #2             ; 023A0158 b210c2e0
	blo      .loc_023A0150            ; 023A015C fbffff3a
	; HW: WiFi hardware
	ldr      sl, [pc, #0x104]         ; 023A0160 04a19fe5
	mov      r0, #8                   ; 023A0164 0800a0e3
	; HW: WiFi hardware
	strh     r0, [sl, #0xc]           ; 023A0168 bc00cae1
	; HW: WiFi hardware
	ldr      sb, [pc, #0x104]         ; 023A016C 04919fe5
	mov      r0, #0x12                ; 023A0170 1200a0e3
	; HW: WiFi hardware
	strh     r4, [sb]                 ; 023A0174 b040c9e1
	strh     r0, [r6, #8]             ; 023A0178 b800c6e1
	strh     r5, [r6, #0x18]          ; 023A017C b851c6e1
	ldrh     r0, [r7, #0x16]          ; 023A0180 b601d7e1
	mov      r1, r5                   ; 023A0184 0510a0e1
	bl       WifiHw_0239A770          ; 023A0188 78e9ffeb
	ldr      r0, [pc, #0xc8]          ; 023A018C c8009fe5
	sub      r1, sb, #0x154           ; 023A0190 551f49e2
	mov      r2, #0x8000              ; 023A0194 0229a0e3
	strh     r2, [r1]                 ; 023A0198 b020c1e1
	bl       Thunk_0239B7CC           ; 023A019C 8aedffeb
	; HW: WiFi hardware
	ldr      r1, [pc, #0xd4]          ; 023A01A0 d4109fe5
	rsb      r0, r5, #0x4000          ; 023A01A4 010965e2
	; HW: WiFi hardware
	strh     r8, [r1]                 ; 023A01A8 b080c1e1
	and      r0, sl, r0               ; 023A01AC 00000ae0
	; HW: WiFi hardware
	strh     r5, [r1, #-0xe]          ; 023A01B0 be5041e1
	lsl      r0, r0, #0xf             ; 023A01B4 8007a0e1
	lsr      r0, r0, #0x10            ; 023A01B8 2008a0e1
	; HW: WiFi hardware
	strh     r5, [r1, #0x9c]          ; 023A01BC bc59c1e1
	orr      r0, r0, #0x8000          ; 023A01C0 020980e3
	; HW: WiFi hardware
	strh     r0, [r1, #0x8e]          ; 023A01C4 be08c1e1
	b        .loc_023A0244            ; 023A01C8 1d0000ea
.loc_023A01CC:
	; HW: WiFi hardware
	ldrh     r0, [sb, #8]             ; 023A01CC b800d9e1
	cmp      r0, #0x11                ; 023A01D0 110050e3
	bne      .loc_023A020C            ; 023A01D4 0c00001a
	bl       Sub_0239B85C             ; 023A01D8 9fedffeb
	; HW: WiFi hardware
	ldr      r0, [pc, #0x84]          ; 023A01DC 84009fe5
	; HW: WiFi hardware
	strh     r6, [r0]                 ; 023A01E0 b060c0e1
	; HW: WiFi hardware
	strh     r5, [r0, #2]             ; 023A01E4 b250c0e1
	sub      r1, r0, #0x160           ; 023A01E8 161e40e2
	mov      r0, r8                   ; 023A01EC 0800a0e1
	strh     r6, [r1]                 ; 023A01F0 b060c1e1
	bl       WifiHw_0239B3FC          ; 023A01F4 80ecffeb
	bic      r1, r0, #0x30            ; 023A01F8 3010c0e3
	str      r1, [sp]                 ; 023A01FC 00108de5
	mov      r0, r8                   ; 023A0200 0800a0e1
.loc_023A0204:
	bl       WifiHw_0239B420          ; 023A0204 85ecffeb
	b        .loc_023A023C            ; 023A0208 0b0000ea
.loc_023A020C:
	cmp      r0, #0x12                ; 023A020C 120050e3
	bne      .loc_023A0234            ; 023A0210 0700001a
	; HW: WiFi hardware
	ldr      r1, [pc, #0x64]          ; 023A0214 64109fe5
	; HW: WiFi hardware
	strh     r6, [sb, #0x18]          ; 023A0218 b861c9e1
.loc_023A021C:
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 023A021C b000d1e1
	cmp      r0, #0                   ; 023A0220 000050e3
	bne      .loc_023A021C            ; 023A0224 fcffff1a
	; HW: WiFi hardware
	ldrh     r1, [sb, #0xac]          ; 023A0228 bc1ad9e1
	mov      r0, #6                   ; 023A022C 0600a0e3
	b        .loc_023A0204            ; 023A0230 f3ffffea
.loc_023A0234:
	mov      r0, #1                   ; 023A0234 0100a0e3
	b        .loc_023A0248            ; 023A0238 020000ea
.loc_023A023C:
	mov      r0, #0x10                ; 023A023C 1000a0e3
	; HW: WiFi hardware
	strh     r0, [sb, #8]             ; 023A0240 b800c9e1
.loc_023A0244:
	mov      r0, #0                   ; 023A0244 0000a0e3
.loc_023A0248:
	pop      {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 023A0248 fc47bde8
	bx       lr                       ; 023A024C 1eff2fe1
	.word    0x0380FFF4          ; 023A0250
	.word    0x00001388          ; 023A0254
	; HW: WiFi hardware
	.word    0x04808040          ; 023A0258
	.word    0x000005DC          ; 023A025C
	; HW: WiFi hardware
	.word    0x048081A4          ; 023A0260
	.word    0x00000823          ; 023A0264
	; HW: WiFi hardware
	.word    0x048081A0          ; 023A0268
	; HW: WiFi hardware
	.word    0x04804000          ; 023A026C
	.word    0x00005555          ; 023A0270
	.word    0x000007EC          ; 023A0274
	; HW: WiFi hardware
	.word    0x04808194          ; 023A0278
	; HW: WiFi hardware
	.word    0x04808012          ; 023A027C
	; HW: WiFi hardware
	.word    0x04808004          ; 023A0280


WifiHw_023A0284::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x023A0284, 0x7C bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x64]          ; 023A0284 64009fe5
	ldr      r0, [r0]                 ; 023A0288 000090e5
	add      r0, r0, #0x300           ; 023A028C 030c80e2
	ldrh     r0, [r0, #0x5c]          ; 023A0290 bc05d0e1
	cmp      r0, #0                   ; 023A0294 000050e3
	beq      .loc_023A02C0            ; 023A0298 0800000a
	; HW: WiFi hardware
	ldr      r0, [pc, #0x50]          ; 023A029C 50009fe5
	mov      r2, #0                   ; 023A02A0 0020a0e3
	; HW: WiFi hardware
	strh     r2, [r0]                 ; 023A02A4 b020c0e1
	; HW: WiFi hardware
	ldr      r1, [pc, #0x48]          ; 023A02A8 48109fe5
	; HW: WiFi hardware
	strh     r2, [r0, #4]             ; 023A02AC b420c0e1
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 023A02B0 b000d1e1
	orr      r0, r0, #0x8000          ; 023A02B4 020980e3
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 023A02B8 b000c1e1
	bx       lr                       ; 023A02BC 1eff2fe1
.loc_023A02C0:
	; HW: WiFi hardware
	ldr      r2, [pc, #0x34]          ; 023A02C0 34209fe5
	mov      r3, #1                   ; 023A02C4 0130a0e3
	; HW: WiFi hardware
	strh     r3, [r2]                 ; 023A02C8 b030c2e1
	mov      r1, #0                   ; 023A02CC 0010a0e3
	; HW: WiFi hardware
	strh     r1, [r2, #-0xa8]         ; 023A02D0 b81a42e1
	mov      r0, #2                   ; 023A02D4 0200a0e3
	; HW: WiFi hardware
	strh     r0, [r2, #-0x9a]         ; 023A02D8 ba0942e1
	rsb      r0, r3, #0x10000         ; 023A02DC 010863e2
	; HW: WiFi hardware
	strh     r0, [r2, #-0x9c]         ; 023A02E0 bc0942e1
	; HW: WiFi hardware
	strh     r1, [r2, #0xe8]          ; 023A02E4 b81ec2e1
	; HW: WiFi hardware
	strh     r1, [r2, #-0x6c]         ; 023A02E8 bc1642e1
	bx       lr                       ; 023A02EC 1eff2fe1
	.word    0x0380FFF4          ; 023A02F0
	; HW: WiFi hardware
	.word    0x04804000          ; 023A02F4
	; HW: WiFi hardware
	.word    0x048080A0          ; 023A02F8
	; HW: WiFi hardware
	.word    0x048080AC          ; 023A02FC


WifiHw_023A0300::
; General logic (not yet identified)
; arm at 0x023A0300, 0xAC bytes, class: wifi_hw
; calls: WifiHw_0239A770, WifiHw_0239AB38
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023A0300 38402de9
	ldr      r2, [pc, #0x9c]          ; 023A0304 9c209fe5
	mov      r3, #1                   ; 023A0308 0130a0e3
	ldr      r2, [r2]                 ; 023A030C 002092e5
	mov      r5, #0                   ; 023A0310 0050a0e3
	strh     r3, [r1, #2]             ; 023A0314 b230c1e1
	add      r4, r2, #0x344           ; 023A0318 d14f82e2
	ldrh     r2, [r4, #8]             ; 023A031C b820d4e1
	and      r1, r2, #0xf0            ; 023A0320 f01002e2
	cmp      r1, #0x10                ; 023A0324 100051e3
	movne    r0, r3                   ; 023A0328 0300a011
	bne      .loc_023A03A0            ; 023A032C 1b00001a
	ldrh     r1, [r0, #0x10]          ; 023A0330 b011d0e1
	cmp      r1, #0                   ; 023A0334 000051e3
	beq      .loc_023A0374            ; 023A0338 0d00000a
	cmp      r1, #1                   ; 023A033C 010051e3
	bne      .loc_023A039C            ; 023A0340 1500001a
	cmp      r2, #0x10                ; 023A0344 100052e3
	movne    r0, r3                   ; 023A0348 0300a011
	bne      .loc_023A03A0            ; 023A034C 1300001a
	ldrh     r0, [r0, #0x12]          ; 023A0350 b201d0e1
	mov      r1, r3                   ; 023A0354 0310a0e1
	bl       WifiHw_0239A770          ; 023A0358 04e9ffeb
	strh     r5, [r4, #0xc]           ; 023A035C bc50c4e1
	bl       #0x33a8c24               ; 023A0360 2f2240eb
	mov      r0, #0x8000              ; 023A0364 0209a0e3
	bl       WifiHw_0239AB38          ; 023A0368 f2e9ffeb
	mov      r0, #0x11                ; 023A036C 1100a0e3
	b        .loc_023A0398            ; 023A0370 080000ea
.loc_023A0374:
	cmp      r2, #0x11                ; 023A0374 110052e3
	bne      .loc_023A038C            ; 023A0378 0300001a
	mov      r0, r5                   ; 023A037C 0500a0e1
	bl       WifiHw_0239AB38          ; 023A0380 ece9ffeb
	bl       #0x33a8f68               ; 023A0384 f72240eb
	b        .loc_023A0394            ; 023A0388 010000ea
.loc_023A038C:
	mov      r0, r3                   ; 023A038C 0300a0e1
	b        .loc_023A03A0            ; 023A0390 020000ea
.loc_023A0394:
	mov      r0, #0x10                ; 023A0394 1000a0e3
.loc_023A0398:
	strh     r0, [r4, #8]             ; 023A0398 b800c4e1
.loc_023A039C:
	mov      r0, #0                   ; 023A039C 0000a0e3
.loc_023A03A0:
	pop      {r3, r4, r5, lr}         ; 023A03A0 3840bde8
	bx       lr                       ; 023A03A4 1eff2fe1
	.word    0x0380FFF4          ; 023A03A8


WifiHw_023A03AC::
; General logic (not yet identified)
; arm at 0x023A03AC, 0x198 bytes, class: wifi_hw
; calls: Sub_0239C6DC, Sub_0239CDB8, Sub_0239CE78, Sub_0239AF1C, WifiHw_0239C8C4, WifiHw_0239C920, Sub_023A0C80
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 023A03AC f0472de9
	ldr      r5, [pc, #0x184]         ; 023A03B0 84519fe5
	mov      sb, r0                   ; 023A03B4 0090a0e1
	ldr      r4, [r5]                 ; 023A03B8 004095e5
	ldrh     r1, [sb, #0x16]          ; 023A03BC b611d9e1
	ldr      r0, [pc, #0x178]         ; 023A03C0 78019fe5
	add      r6, r4, #0x344           ; 023A03C4 d16f84e2
	cmp      r1, r0                   ; 023A03C8 000051e1
	add      r7, r4, #0x31c           ; 023A03CC c77f84e2
	mov      sl, #0                   ; 023A03D0 00a0a0e3
	movhi    r0, #5                   ; 023A03D4 0500a083
	bhi      .loc_023A0534            ; 023A03D8 5500008a
	ldrh     r0, [r7, #0x12]          ; 023A03DC b201d7e1
	cmp      r0, #1                   ; 023A03E0 010050e3
	bne      .loc_023A0410            ; 023A03E4 0900001a
	add      r0, sb, #0x28            ; 023A03E8 280089e2
	bl       Sub_0239C6DC             ; 023A03EC baf0ffeb
	mov      r8, r0                   ; 023A03F0 0080a0e1
	cmp      r8, #0xff                ; 023A03F4 ff0058e3
	beq      .loc_023A0408            ; 023A03F8 0200000a
	bl       Sub_0239CDB8             ; 023A03FC 6df2ffeb
	cmp      r0, #0x40                ; 023A0400 400050e3
	beq      .loc_023A0414            ; 023A0404 0200000a
.loc_023A0408:
	mov      r0, #0xa                 ; 023A0408 0a00a0e3
	b        .loc_023A0534            ; 023A040C 480000ea
.loc_023A0410:
	ldrh     r8, [r6, #0x88]          ; 023A0410 b888d6e1
.loc_023A0414:
	strh     r8, [sb, #0x12]          ; 023A0414 b281c9e1
	ldr      r1, [r5]                 ; 023A0418 001095e5
	ldrh     r0, [sb, #0x1e]          ; 023A041C be01d9e1
	ldr      r1, [r1, #0x3ec]         ; 023A0420 ec1391e5
	tst      r0, #0xff                ; 023A0424 ff0010e3
	strh     r1, [sb, #0x14]          ; 023A0428 b411c9e1
	strhne   r0, [sb, #0x20]          ; 023A042C b002c911
	strhne   sl, [sb, #0x1e]          ; 023A0430 bea1c911
	bne      .loc_023A0444            ; 023A0434 0200001a
	mov      r0, r8                   ; 023A0438 0800a0e1
	bl       Sub_0239CE78             ; 023A043C 8df2ffeb
	strh     r0, [sb, #0x20]          ; 023A0440 b002c9e1
.loc_023A0444:
	ldrh     r1, [sb, #0x16]          ; 023A0444 b611d9e1
	cmp      r1, #0                   ; 023A0448 000051e3
	ldrheq   r1, [r6, #0x8a]          ; 023A044C ba18d601
	moveq    r0, #0x1c                ; 023A0450 1c00a003
	orreq    r1, r1, #0x40            ; 023A0454 40108103
	biceq    r1, r1, #0x4000          ; 023A0458 0119c103
	strheq   r1, [sb, #0x24]          ; 023A045C b412c901
	strheq   r0, [sb, #0x22]          ; 023A0460 b202c901
	beq      .loc_023A0488            ; 023A0464 0700000a
	ldrh     r0, [r6, #0x8a]          ; 023A0468 ba08d6e1
	strh     r0, [sb, #0x24]          ; 023A046C b402c9e1
	ldrh     r0, [r7, #0x18]          ; 023A0470 b801d7e1
	cmp      r0, #0                   ; 023A0474 000050e3
	addeq    r0, r1, #0x1c            ; 023A0478 1c008102
	strheq   r0, [sb, #0x22]          ; 023A047C b202c901
	addne    r0, r1, #0x24            ; 023A0480 24008112
	strhne   r0, [sb, #0x22]          ; 023A0484 b202c911
.loc_023A0488:
	ldrh     r0, [r7, #0x12]          ; 023A0488 b201d7e1
	cmp      r0, #1                   ; 023A048C 010050e3
	beq      .loc_023A04A4            ; 023A0490 0300000a
	cmp      r0, #2                   ; 023A0494 020050e3
	cmpne    r0, #3                   ; 023A0498 03005013
	beq      .loc_023A04F8            ; 023A049C 1500000a
	b        .loc_023A0530            ; 023A04A0 220000ea
.loc_023A04A4:
	add      r0, sb, #0x34            ; 023A04A4 340089e2
	add      r1, sb, #0x2e            ; 023A04A8 2e1089e2
	bl       Sub_0239AF1C             ; 023A04AC 9aeaffeb
	add      r0, sb, #0x2e            ; 023A04B0 2e0089e2
	add      r1, r6, #0x64            ; 023A04B4 641086e2
	bl       Sub_0239AF1C             ; 023A04B8 97eaffeb
	cmp      r8, #0                   ; 023A04BC 000058e3
	bne      .loc_023A04F4            ; 023A04C0 0b00001a
	mov      r1, sb                   ; 023A04C4 0910a0e1
	add      r0, r4, #0x200           ; 023A04C8 020c84e2
	bl       WifiHw_0239C8C4          ; 023A04CC fcf0ffeb
	ldr      r0, [r5]                 ; 023A04D0 000095e5
	add      r0, r0, #0x500           ; 023A04D4 050c80e2
	ldrh     r1, [r0, #0x36]          ; 023A04D8 b613d0e1
	ldrh     r2, [r0, #0x32]          ; 023A04DC b223d0e1
	mvn      r0, r1                   ; 023A04E0 0100e0e1
	tst      r2, r0                   ; 023A04E4 000012e1
	bne      .loc_023A0530            ; 023A04E8 1000001a
	mov      r0, #2                   ; 023A04EC 0200a0e3
	b        .loc_023A052C            ; 023A04F0 0d0000ea
.loc_023A04F4:
	b        .loc_023A0510            ; 023A04F4 050000ea
.loc_023A04F8:
	add      r0, sb, #0x34            ; 023A04F8 340089e2
	add      r1, sb, #0x28            ; 023A04FC 281089e2
	bl       Sub_0239AF1C             ; 023A0500 85eaffeb
	add      r0, sb, #0x28            ; 023A0504 280089e2
	add      r1, r6, #0x64            ; 023A0508 641086e2
	bl       Sub_0239AF1C             ; 023A050C 82eaffeb
.loc_023A0510:
	add      r0, sb, #0x10            ; 023A0510 100089e2
	bl       WifiHw_0239C920          ; 023A0514 01f1ffeb
	mov      r2, sb                   ; 023A0518 0920a0e1
	add      r0, r4, #0x200           ; 023A051C 020c84e2
	add      r1, r4, #0x194           ; 023A0520 651f84e2
	bl       #0x33a87e0               ; 023A0524 ad2040eb
	mov      r0, #0                   ; 023A0528 0000a0e3
.loc_023A052C:
	bl       Sub_023A0C80             ; 023A052C d30100eb
.loc_023A0530:
	mov      r0, #0x81                ; 023A0530 8100a0e3
.loc_023A0534:
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 023A0534 f047bde8
	bx       lr                       ; 023A0538 1eff2fe1
	.word    0x0380FFF4          ; 023A053C
	.word    0x000005E4          ; 023A0540


WifiHw_023A0544::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; arm at 0x023A0544, 0x1A4 bytes, class: wifi_hw
; calls: Sub_0239AF6C, WifiHw_0239AFE4, Sub_0239BA78, WifiHw_0239AED4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A0544 f84f2de9
	ldr      r2, [pc, #0x180]         ; 023A0548 80219fe5
	mov      sl, r0                   ; 023A054C 00a0a0e1
	ldr      r2, [r2]                 ; 023A0550 002092e5
	mov      sb, #1                   ; 023A0554 0190a0e3
	add      r0, r2, #0x600           ; 023A0558 060c82e2
	ldrh     r6, [r0, #0x94]          ; 023A055C b469d0e1
	add      r4, r2, #0x31c           ; 023A0560 c74f82e2
	strh     sb, [r1, #2]             ; 023A0564 b290c1e1
	ldrh     r1, [r4, #0x12]          ; 023A0568 b211d4e1
	add      r0, r2, #0x2c            ; 023A056C 2c0082e2
	cmp      r1, #2                   ; 023A0570 020051e3
	add      r5, r0, #0x400           ; 023A0574 015b80e2
	mov      r1, #0                   ; 023A0578 0010a0e3
	movne    r0, #0xb                 ; 023A057C 0b00a013
	bne      .loc_023A06C8            ; 023A0580 5000001a
	ldrh     r0, [sl, #0x10]          ; 023A0584 b001dae1
	cmp      r0, #0x204               ; 023A0588 810f50e3
	movhi    r0, #5                   ; 023A058C 0500a083
	bhi      .loc_023A06C8            ; 023A0590 4c00008a
	ldrh     r0, [r5, #0x50]          ; 023A0594 b005d5e1
	add      fp, r5, #0x50            ; 023A0598 50b085e2
	cmp      r0, #0                   ; 023A059C 000050e3
	moveq    sb, r1                   ; 023A05A0 0190a001
	mov      r0, #0x14                ; 023A05A4 1400a0e3
	mul      r8, sb, r0               ; 023A05A8 990008e0
	ldrh     r3, [fp, r8]             ; 023A05AC b8309be1
	cmp      r3, #0                   ; 023A05B0 000053e3
	movne    r0, #8                   ; 023A05B4 0800a013
	bne      .loc_023A06C8            ; 023A05B8 4200001a
	; HW: WiFi hardware
	ldr      r3, [pc, #0x110]         ; 023A05BC 10319fe5
	ldrh     r3, [r3]                 ; 023A05C0 b030d3e1
	tst      r3, #0x8000              ; 023A05C4 020913e3
	movne    r0, #8                   ; 023A05C8 0800a013
	bne      .loc_023A06C8            ; 023A05CC 3d00001a
	add      r3, r5, r8               ; 023A05D0 083085e0
	ldr      r7, [r3, #0x58]          ; 023A05D4 587093e5
	ldr      r3, [pc, #0xf8]          ; 023A05D8 f8309fe5
	strh     r1, [r7]                 ; 023A05DC b010c7e1
	strh     r1, [r7, #4]             ; 023A05E0 b410c7e1
	strh     r0, [r7, #8]             ; 023A05E4 b800c7e1
	ldrh     r0, [sl, #0x10]          ; 023A05E8 b001dae1
	add      r1, r2, #0x3a8           ; 023A05EC ea1f82e2
	add      r0, r0, #0x1e            ; 023A05F0 1e0080e2
	strh     r0, [r7, #0xa]           ; 023A05F4 ba00c7e1
	mov      r0, #0x118               ; 023A05F8 460fa0e3
	strh     r0, [r7, #0xc]           ; 023A05FC bc00c7e1
	add      r0, r7, #0x10            ; 023A0600 100087e2
	add      r2, r4, #8               ; 023A0604 082084e2
	bl       Sub_0239AF6C             ; 023A0608 57eaffeb
	ldrh     r0, [sl, #0x12]          ; 023A060C b201dae1
	strh     r0, [r7, #0x24]          ; 023A0610 b402c7e1
	ldrh     r0, [sl, #0x10]          ; 023A0614 b001dae1
	cmp      r0, #0                   ; 023A0618 000050e3
	beq      .loc_023A063C            ; 023A061C 0600000a
	cmp      sb, #0                   ; 023A0620 000059e3
	bne      .loc_023A062C            ; 023A0624 0000001a
	bl       WifiHw_0239AFE4          ; 023A0628 6deaffeb
.loc_023A062C:
	ldr      r1, [sl, #0x14]          ; 023A062C 14109ae5
	ldrh     r2, [sl, #0x10]          ; 023A0630 b021dae1
	add      r0, r7, #0x26            ; 023A0634 260087e2
	bl       Sub_0239BA78             ; 023A0638 0eedffeb
.loc_023A063C:
	tst      r6, #4                   ; 023A063C 040016e3
	beq      .loc_023A066C            ; 023A0640 0900000a
	ldrh     r0, [sl, #0x10]          ; 023A0644 b001dae1
	add      r1, r7, #0x24            ; 023A0648 241087e2
	add      r0, r0, #2               ; 023A064C 020080e2
	add      r0, r1, r0               ; 023A0650 000081e0
	add      r0, r0, #3               ; 023A0654 030080e2
	ldr      r1, [pc, #0x7c]          ; 023A0658 7c109fe5
	bic      r2, r0, #3               ; 023A065C 0320c0e3
	ldr      r0, [pc, #0x78]          ; 023A0660 78009fe5
	strh     r1, [r2]                 ; 023A0664 b010c2e1
	strh     r0, [r2, #2]             ; 023A0668 b200c2e1
.loc_023A066C:
	mov      r0, #0x1000000           ; 023A066C 0104a0e3
	bl       #0x33abc84               ; 023A0670 832d40eb
	mov      r2, #2                   ; 023A0674 0220a0e3
	ldr      r1, [pc, #0x64]          ; 023A0678 64109fe5
	strh     r2, [fp, r8]             ; 023A067C b8208be1
	add      r5, r5, #0x52            ; 023A0680 525085e2
	ldrh     r2, [r5, r8]             ; 023A0684 b82095e1
	and      r1, r7, r1               ; 023A0688 011007e0
	add      r3, r2, #1               ; 023A068C 013082e2
	lsr      r2, r1, #1               ; 023A0690 a120a0e1
	; HW: WiFi hardware
	ldr      r1, [pc, #0x38]          ; 023A0694 38109fe5
	strh     r3, [r5, r8]             ; 023A0698 b83085e1
	orr      r2, r2, #0x8000          ; 023A069C 022982e3
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 023A06A0 b020c1e1
	ldrh     r1, [r4, #0x1e]          ; 023A06A4 be11d4e1
	mov      r4, r0                   ; 023A06A8 0040a0e1
	lsl      r0, r1, #0x18            ; 023A06AC 010ca0e1
	lsrs     r0, r0, #0x1f            ; 023A06B0 a00fb0e1
	bne      .loc_023A06BC            ; 023A06B4 0000001a
	bl       WifiHw_0239AED4          ; 023A06B8 05eaffeb
.loc_023A06BC:
	mov      r0, r4                   ; 023A06BC 0400a0e1
	bl       #0x33abc4c               ; 023A06C0 612d40eb
	mov      r0, #0                   ; 023A06C4 0000a0e3
.loc_023A06C8:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A06C8 f84fbde8
	bx       lr                       ; 023A06CC 1eff2fe1
	.word    0x0380FFF4          ; 023A06D0
	; HW: WiFi hardware
	.word    0x04808094          ; 023A06D4
	.word    0x027F5F08          ; 023A06D8
	.word    0x0000B6B8          ; 023A06DC
	.word    0x00001D46          ; 023A06E0
	.word    0x00003FFF          ; 023A06E4


WifiHw_023A06E8::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Contains a loop
; arm at 0x023A06E8, 0x4B4 bytes, class: wifi_hw
; calls: Sub_0239AF6C, WifiHw_0239AFE4, Sub_0239BA78
; called from 0 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A06E8 fe4f2de9
	ldr      r2, [pc, #0x484]         ; 023A06EC 84249fe5
	mov      sl, r0                   ; 023A06F0 00a0a0e1
	ldr      r4, [r2]                 ; 023A06F4 004092e5
	mov      sb, #1                   ; 023A06F8 0190a0e3
	add      r0, r4, #0x600           ; 023A06FC 060c84e2
	ldrh     r0, [r0, #0x94]          ; 023A0700 b409d0e1
	add      r7, r4, #0x31c           ; 023A0704 c77f84e2
	strh     sb, [r1, #2]             ; 023A0708 b290c1e1
	ldrh     r1, [r7, #0x12]          ; 023A070C b211d7e1
	str      r0, [sp, #4]             ; 023A0710 04008de5
	add      r0, r4, #0x2c            ; 023A0714 2c0084e2
	add      r6, r0, #0x400           ; 023A0718 016b80e2
	cmp      r1, #1                   ; 023A071C 010051e3
	movne    r0, #0xb                 ; 023A0720 0b00a013
	bne      .loc_023A0B70            ; 023A0724 1101001a
	ldrh     r0, [r6, #0x3c]          ; 023A0728 bc03d6e1
	cmp      r0, #0                   ; 023A072C 000050e3
	movne    r0, #8                   ; 023A0730 0800a013
	bne      .loc_023A0B70            ; 023A0734 0d01001a
	ldrh     r0, [sl, #0x10]          ; 023A0738 b001dae1
	ldr      r5, [r6, #0x44]          ; 023A073C 445096e5
	tst      r0, #0x8000              ; 023A0740 020910e3
	beq      .loc_023A0788            ; 023A0744 0f00000a
	tst      r0, #2                   ; 023A0748 020010e3
	ldrheq   r0, [r6, #0x94]          ; 023A074C b409d601
	strheq   r0, [sl, #0x14]          ; 023A0750 b401ca01
	ldrh     r0, [sl, #0x10]          ; 023A0754 b001dae1
	tst      r0, #4                   ; 023A0758 040010e3
	ldrheq   r0, [r6, #0xa0]          ; 023A075C b00ad601
	strheq   r0, [sl, #0x16]          ; 023A0760 b601ca01
	ldrh     r0, [sl, #0x10]          ; 023A0764 b001dae1
	tst      r0, #8                   ; 023A0768 080010e3
	ldrheq   r0, [r6, #0x96]          ; 023A076C b609d601
	strheq   r0, [sl, #0x18]          ; 023A0770 b801ca01
	ldrh     r0, [sl, #0x10]          ; 023A0774 b001dae1
	tst      r0, #0x10                ; 023A0778 100010e3
	ldrheq   r0, [r6, #0x9c]          ; 023A077C bc09d601
	moveq    sb, #0                   ; 023A0780 0090a003
	strheq   r0, [sl, #0x1c]          ; 023A0784 bc01ca01
.loc_023A0788:
	ldrh     r0, [sl, #0x1c]          ; 023A0788 bc01dae1
	cmp      r0, #0x204               ; 023A078C 810f50e3
	movhi    r0, #5                   ; 023A0790 0500a083
	bhi      .loc_023A0B70            ; 023A0794 f500008a
	mov      r1, #2                   ; 023A0798 0210a0e3
	mov      r8, #0                   ; 023A079C 0080a0e3
	b        .loc_023A07B8            ; 023A07A0 040000ea
.loc_023A07A4:
	ldrh     r0, [sl, #0x16]          ; 023A07A4 b601dae1
	tst      r0, r1                   ; 023A07A8 010010e1
	lsl      r0, r1, #0x11            ; 023A07AC 8108a0e1
	addne    r8, r8, #1               ; 023A07B0 01808812
	lsr      r1, r0, #0x10            ; 023A07B4 2018a0e1
.loc_023A07B8:
	cmp      r1, #0                   ; 023A07B8 000051e3
	bne      .loc_023A07A4            ; 023A07BC f8ffff1a
	ldrh     r0, [sl, #0x14]          ; 023A07C0 b401dae1
	strh     r0, [r6, #0x94]          ; 023A07C4 b409c6e1
	ldrh     r0, [sl, #0x14]          ; 023A07C8 b401dae1
	tst      r0, #0x8000              ; 023A07CC 020910e3
	beq      .loc_023A0804            ; 023A07D0 0b00000a
	ldr      r1, [pc, #0x3a0]         ; 023A07D4 a0139fe5
	mov      r2, #0xea                ; 023A07D8 ea20a0e3
	and      r0, r0, r1               ; 023A07DC 010000e0
	strh     r0, [sl, #0x14]          ; 023A07E0 b401cae1
	ldrh     r0, [sl, #0x14]          ; 023A07E4 b401dae1
	sub      r0, r0, #0xd0            ; 023A07E8 d00040e2
	lsr      r0, r0, #2               ; 023A07EC 2001a0e1
	strh     r2, [r5, #0xe]           ; 023A07F0 be20c5e1
	cmp      r0, #0x10000             ; 023A07F4 010850e3
	bls      .loc_023A0854            ; 023A07F8 1500009a
	mov      r0, #5                   ; 023A07FC 0500a0e3
	b        .loc_023A0B70            ; 023A0800 da0000ea
.loc_023A0804:
	ldr      r1, [sp, #4]             ; 023A0804 04109de5
	tst      r1, #2                   ; 023A0808 020011e3
	movne    r3, #1                   ; 023A080C 0130a013
	moveq    r3, #0                   ; 023A0810 0030a003
	movne    r1, #2                   ; 023A0814 0210a013
	movne    r2, #6                   ; 023A0818 0620a013
	moveq    r1, r3                   ; 023A081C 0310a001
	moveq    r2, r3                   ; 023A0820 0320a001
	add      r0, r0, r3               ; 023A0824 030080e0
	add      r3, r3, #6               ; 023A0828 063083e2
	add      r3, r3, #0x200           ; 023A082C 023c83e2
	cmp      r0, r3                   ; 023A0830 030050e1
	movhi    r0, #5                   ; 023A0834 0500a083
	bhi      .loc_023A0B70            ; 023A0838 cc00008a
	lsl      r3, r0, #2               ; 023A083C 0031a0e1
	add      r3, r3, #0xd0            ; 023A0840 d03083e2
	add      r1, r1, r3               ; 023A0844 031081e0
	strh     r1, [sl, #0x14]          ; 023A0848 b411cae1
	add      r1, r2, #0xea            ; 023A084C ea1082e2
	strh     r1, [r5, #0xe]           ; 023A0850 be10c5e1
.loc_023A0854:
	add      r0, r0, #9               ; 023A0854 090080e2
	bic      fp, r0, #1               ; 023A0858 01b0c0e3
	mul      r0, fp, r8               ; 023A085C 9b0800e0
	str      r0, [sp]                 ; 023A0860 00008de5
	ldr      r1, [sp]                 ; 023A0864 00109de5
	add      r0, r4, #0x188           ; 023A0868 620f84e2
	add      r1, r1, #0x1a            ; 023A086C 1a1081e2
	bl       #0x33a86c8               ; 023A0870 941f40eb
	str      r0, [r6, #0x90]          ; 023A0874 900086e5
	cmp      r0, #0                   ; 023A0878 000050e3
	moveq    r0, #8                   ; 023A087C 0800a003
	beq      .loc_023A0B70            ; 023A0880 ba00000a
	mov      r0, #1                   ; 023A0884 0100a0e3
	strh     r0, [r6, #0x3c]          ; 023A0888 bc03c6e1
	ldrh     r0, [r6, #0x3e]          ; 023A088C be03d6e1
	add      r3, r7, #8               ; 023A0890 083087e2
	add      r0, r0, #1               ; 023A0894 010080e2
	strh     r0, [r6, #0x3e]          ; 023A0898 be03c6e1
	ldrh     r0, [sl, #0x18]          ; 023A089C b801dae1
	mov      r2, #0x14                ; 023A08A0 1420a0e3
	strh     r0, [r6, #0x96]          ; 023A08A4 b609c6e1
	ldrh     r0, [sl, #0x16]          ; 023A08A8 b601dae1
	mov      r7, #0x228               ; 023A08AC 8a7fa0e3
	strh     r0, [r6, #0x98]          ; 023A08B0 b809c6e1
	mov      r0, #0                   ; 023A08B4 0000a0e3
	strh     r0, [r6, #0x9a]          ; 023A08B8 ba09c6e1
	ldrh     r0, [sl, #0x1c]          ; 023A08BC bc01dae1
	strh     r0, [r6, #0x9c]          ; 023A08C0 bc09c6e1
	ldrh     r1, [sl, #0x12]          ; 023A08C4 b211dae1
	add      r0, r5, #0x10            ; 023A08C8 100085e2
	strh     r1, [r6, #0x9e]          ; 023A08CC be19c6e1
	mov      r1, #0                   ; 023A08D0 0010a0e3
	strh     r1, [r5]                 ; 023A08D4 b010c5e1
	ldrh     ip, [sl, #0x16]          ; 023A08D8 b6c1dae1
	ldr      r1, [pc, #0x29c]         ; 023A08DC 9c129fe5
	strh     ip, [r5, #2]             ; 023A08E0 b2c0c5e1
	mov      ip, #0                   ; 023A08E4 00c0a0e3
	strh     ip, [r5, #4]             ; 023A08E8 b4c0c5e1
	strh     r2, [r5, #8]             ; 023A08EC b820c5e1
	ldrh     ip, [sl, #0x1c]          ; 023A08F0 bcc1dae1
	add      r2, r4, #0x3a8           ; 023A08F4 ea2f84e2
	add      ip, ip, #0x22            ; 023A08F8 22c08ce2
	strh     ip, [r5, #0xa]           ; 023A08FC bac0c5e1
	strh     r7, [r5, #0xc]           ; 023A0900 bc70c5e1
	ldrh     r7, [sl, #0x14]          ; 023A0904 b471dae1
	ldrh     lr, [r5, #0xe]           ; 023A0908 bee0d5e1
	add      r7, r7, #0xa             ; 023A090C 0a7087e2
	mul      ip, r7, r8               ; 023A0910 97080ce0
	lsl      r7, ip, #0x10            ; 023A0914 0c78a0e1
	add      r7, lr, r7, lsr #16      ; 023A0918 27788ee0
	strh     r7, [r5, #0xe]           ; 023A091C be70c5e1
	bl       Sub_0239AF6C             ; 023A0920 91e9ffeb
	ldrh     r0, [sl, #0x10]          ; 023A0924 b001dae1
	tst      r0, #0x8000              ; 023A0928 020910e3
	movne    r0, #1                   ; 023A092C 0100a013
	ldrhne   r1, [r5, #0x22]          ; 023A0930 b212d511
	rsbne    r0, r0, #0x10000         ; 023A0934 01086012
	cmpne    r1, r0                   ; 023A0938 00005111
	ldreq    r0, [pc, #0x240]         ; 023A093C 40029f05
	movne    r7, #0x4000              ; 023A0940 0179a013
	strheq   r0, [r5, #0x22]          ; 023A0944 b202c501
	ldrh     r0, [sl, #0x14]          ; 023A0948 b401dae1
	moveq    r7, #0                   ; 023A094C 0070a003
	strh     r0, [r5, #0x24]          ; 023A0950 b402c5e1
	ldrh     r0, [sl, #0x16]          ; 023A0954 b601dae1
	cmp      sb, #0                   ; 023A0958 000059e3
	strh     r0, [r5, #0x26]          ; 023A095C b602c5e1
	ldrh     r0, [sl, #0x1e]          ; 023A0960 be01dae1
	strh     r0, [r5, #0x28]          ; 023A0964 b802c5e1
	ldrhne   r0, [sl, #0x1c]          ; 023A0968 bc01da11
	cmpne    r0, #0                   ; 023A096C 00005013
	beq      .loc_023A0988            ; 023A0970 0400000a
	bl       WifiHw_0239AFE4          ; 023A0974 9ae9ffeb
	ldr      r1, [sl, #0x20]          ; 023A0978 20109ae5
	add      r0, r5, #0x2a            ; 023A097C 2a0085e2
	ldrh     r2, [sl, #0x1c]          ; 023A0980 bc21dae1
	bl       Sub_0239BA78             ; 023A0984 3becffeb
.loc_023A0988:
	ldr      r0, [sp, #4]             ; 023A0988 04009de5
	tst      r0, #4                   ; 023A098C 040010e3
	beq      .loc_023A09BC            ; 023A0990 0900000a
	ldrh     r0, [sl, #0x1c]          ; 023A0994 bc01dae1
	add      r1, r5, #0x28            ; 023A0998 281085e2
	add      r0, r0, #2               ; 023A099C 020080e2
	add      r0, r1, r0               ; 023A09A0 000081e0
	add      r0, r0, #3               ; 023A09A4 030080e2
	ldr      r1, [pc, #0x1d8]         ; 023A09A8 d8119fe5
	bic      r2, r0, #3               ; 023A09AC 0320c0e3
	ldr      r0, [pc, #0x1d4]         ; 023A09B0 d4019fe5
	strh     r1, [r2]                 ; 023A09B4 b010c2e1
	strh     r0, [r2, #2]             ; 023A09B8 b200c2e1
.loc_023A09BC:
	ldr      r0, [r6, #0x90]          ; 023A09BC 900096e5
	mov      r1, #0x184               ; 023A09C0 611fa0e3
	strh     r1, [r0, #0xc]           ; 023A09C4 bc10c0e1
	ldr      r0, [sp]                 ; 023A09C8 00009de5
	ldr      r1, [r6, #0x90]          ; 023A09CC 901096e5
	add      r0, r0, #0xb             ; 023A09D0 0b0080e2
	lsr      r0, r0, #1               ; 023A09D4 a000a0e1
	strh     r0, [r1, #0xe]           ; 023A09D8 be00c1e1
	ldrh     r1, [sl, #0x16]          ; 023A09DC b611dae1
	ldr      r0, [r6, #0x90]          ; 023A09E0 900096e5
	mov      r2, #1                   ; 023A09E4 0120a0e3
	strh     r1, [r0, #0x10]          ; 023A09E8 b011c0e1
	ldr      r0, [r6, #0x90]          ; 023A09EC 900096e5
	mov      r3, #2                   ; 023A09F0 0230a0e3
	strh     r8, [r0, #0x14]          ; 023A09F4 b481c0e1
	ldr      r0, [r6, #0x90]          ; 023A09F8 900096e5
	strh     fp, [r0, #0x16]          ; 023A09FC b6b1c0e1
	ldr      r1, [r6, #0x90]          ; 023A0A00 901096e5
	mov      r0, #0                   ; 023A0A04 0000a0e3
	strh     r0, [r1, #0x18]          ; 023A0A08 b801c1e1
	ldr      r0, [r6, #0x90]          ; 023A0A0C 900096e5
	add      r1, r0, #0x1a            ; 023A0A10 1a1080e2
	ldr      r0, [pc, #0x168]         ; 023A0A14 68019fe5
	b        .loc_023A0A48            ; 023A0A18 0a0000ea
.loc_023A0A1C:
	ldrh     sb, [sl, #0x16]          ; 023A0A1C b691dae1
	tst      sb, r3                   ; 023A0A20 030019e1
	strhne   r0, [r1]                 ; 023A0A24 b000c111
	movne    sb, #0                   ; 023A0A28 0090a013
	strhne   sb, [r1, #2]             ; 023A0A2C b290c111
	strhne   sb, [r1, #6]             ; 023A0A30 b690c111
	strhne   r2, [r1, #4]             ; 023A0A34 b420c111
	lsl      r3, r3, #0x11            ; 023A0A38 8338a0e1
	addne    r1, r1, fp               ; 023A0A3C 0b108110
	lsr      r3, r3, #0x10            ; 023A0A40 2338a0e1
	add      r2, r2, #1               ; 023A0A44 012082e2
.loc_023A0A48:
	cmp      r3, #0                   ; 023A0A48 000053e3
	bne      .loc_023A0A1C            ; 023A0A4C f2ffff1a
	ldrh     r0, [sl, #0x14]          ; 023A0A50 b401dae1
	; HW: WiFi hardware
	ldr      sb, [pc, #0x134]         ; 023A0A54 34919fe5
	; HW: WiFi hardware
	strh     r0, [sb]                 ; 023A0A58 b000c9e1
	ldrh     r0, [r5, #0xe]           ; 023A0A5C be00d5e1
	; HW: WiFi hardware
	strh     r0, [sb, #-4]            ; 023A0A60 b40049e1
	ldrh     r1, [sl, #0x1a]          ; 023A0A64 ba11dae1
	ldrh     r0, [sl, #0x18]          ; 023A0A68 b801dae1
	rsb      fp, r1, #0x10000         ; 023A0A6C 01b861e2
	cmp      r0, #0                   ; 023A0A70 000050e3
	bne      .loc_023A0AE0            ; 023A0A74 1900001a
	; HW: WiFi hardware
	ldrh     r0, [sb, #-0xc4]         ; 023A0A78 b40c59e1
	ldrh     r1, [sl, #0x1c]          ; 023A0A7C bc11dae1
	cmp      r0, #0x1440              ; 023A0A80 510d50e3
	ldrh     r0, [sl, #0x14]          ; 023A0A84 b401dae1
	add      r1, r1, #0x22            ; 023A0A88 221081e2
	mul      r2, r0, r8               ; 023A0A8C 900802e0
	lsl      r1, r1, #2               ; 023A0A90 0111a0e1
	add      r3, r1, #0x60            ; 023A0A94 603081e2
	addne    r3, r3, #0x3e8           ; 023A0A98 fa3f8312
	add      r0, r2, #0x388           ; 023A0A9C e20f82e2
	add      r0, r3, r0               ; 023A0AA0 000083e0
	mov      r1, #0xa                 ; 023A0AA4 0a10a0e3
	add      r0, r0, #0x32            ; 023A0AA8 320080e2
	bl       #0x33ab638               ; 023A0AAC e12a40eb
	mov      r4, r0                   ; 023A0AB0 0040a0e1
	bl       #0x33ae3cc               ; 023A0AB4 443640eb
	ldr      r1, [pc, #0xd4]          ; 023A0AB8 d4109fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0xd4]          ; 023A0ABC d4209fe5
	and      r1, r5, r1               ; 023A0AC0 011005e0
	lsr      r1, r1, #1               ; 023A0AC4 a110a0e1
	orr      r1, r1, #0x8000          ; 023A0AC8 021981e3
	; HW: WiFi hardware
	strh     r4, [r2]                 ; 023A0ACC b040c2e1
	orr      r1, r1, r7               ; 023A0AD0 071081e1
	; HW: WiFi hardware
	strh     r1, [r2, #-0x88]         ; 023A0AD4 b81842e1
.loc_023A0AD8:
	bl       #0x33ae3e0               ; 023A0AD8 403640eb
	b        .loc_023A0B6C            ; 023A0ADC 220000ea
.loc_023A0AE0:
	bl       #0x33ae3cc               ; 023A0AE0 393640eb
	; HW: WiFi hardware
	ldrh     r1, [sb, #0x34]          ; 023A0AE4 b413d9e1
	mov      r8, r0                   ; 023A0AE8 0080a0e1
	add      r0, fp, r1               ; 023A0AEC 01008be0
	lsl      r0, r0, #0x10            ; 023A0AF0 0008a0e1
	lsr      r0, r0, #0x10            ; 023A0AF4 2008a0e1
	mov      r1, #0xa                 ; 023A0AF8 0a10a0e3
	bl       #0x33ab638               ; 023A0AFC cd2a40eb
	ldrh     r2, [sl, #0x18]          ; 023A0B00 b821dae1
	add      r1, r0, #3               ; 023A0B04 031080e2
	cmp      r1, r2                   ; 023A0B08 020051e1
	bhs      .loc_023A0B3C            ; 023A0B0C 0a00002a
	ldr      r1, [pc, #0x7c]          ; 023A0B10 7c109fe5
	sub      r2, r2, r0               ; 023A0B14 002042e0
	and      r0, r5, r1               ; 023A0B18 010005e0
	sub      r1, r2, #1               ; 023A0B1C 011042e2
	lsr      r0, r0, #1               ; 023A0B20 a000a0e1
	orr      r0, r0, #0x8000          ; 023A0B24 020980e3
	; HW: WiFi hardware
	strh     r1, [sb, #0x54]          ; 023A0B28 b415c9e1
	orr      r1, r0, r7               ; 023A0B2C 071080e1
	mov      r0, r8                   ; 023A0B30 0800a0e1
	; HW: WiFi hardware
	strh     r1, [sb, #-0x34]         ; 023A0B34 b41349e1
	b        .loc_023A0AD8            ; 023A0B38 e6ffffea
.loc_023A0B3C:
	mov      r0, r8                   ; 023A0B3C 0800a0e1
	bl       #0x33ae3e0               ; 023A0B40 263640eb
	ldr      r1, [r6, #0x90]          ; 023A0B44 901096e5
	add      r0, r4, #0x188           ; 023A0B48 620f84e2
	bl       #0x33a8760               ; 023A0B4C 031f40eb
	mov      r0, #0                   ; 023A0B50 0000a0e3
	strh     r0, [r6, #0x3c]          ; 023A0B54 bc03c6e1
	ldrh     r1, [r6, #0x3e]          ; 023A0B58 be13d6e1
	mov      r0, #5                   ; 023A0B5C 0500a0e3
	sub      r1, r1, #1               ; 023A0B60 011041e2
	strh     r1, [r6, #0x3e]          ; 023A0B64 be13c6e1
	b        .loc_023A0B70            ; 023A0B68 000000ea
.loc_023A0B6C:
	mov      r0, #0                   ; 023A0B6C 0000a0e3
.loc_023A0B70:
	pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A0B70 fe4fbde8
	bx       lr                       ; 023A0B74 1eff2fe1
	.word    0x0380FFF4          ; 023A0B78
	.word    0x00007FFF          ; 023A0B7C
	.word    0x027F5F18          ; 023A0B80
	.word    0x0000FFFF          ; 023A0B84
	.word    0x0000B6B8          ; 023A0B88
	.word    0x00001D46          ; 023A0B8C
	; HW: WiFi hardware
	.word    0x048080C4          ; 023A0B90
	.word    0x00003FFF          ; 023A0B94
	; HW: WiFi hardware
	.word    0x04808118          ; 023A0B98


WifiHw_023A0B9C::
; General logic (not yet identified)
; arm at 0x023A0B9C, 0x60 bytes, class: wifi_hw
; calls: WifiHw_0239C920, Sub_023A0C80
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023A0B9C 38402de9
	mov      r2, #1                   ; 023A0BA0 0120a0e3
	strh     r2, [r1, #2]             ; 023A0BA4 b220c1e1
	mov      r5, r0                   ; 023A0BA8 0050a0e1
	ldrh     r1, [r5, #0x16]          ; 023A0BAC b611d5e1
	rsb      r2, r2, #0x10000         ; 023A0BB0 012862e2
	mov      r4, #0                   ; 023A0BB4 0040a0e3
	add      r0, r5, #0x10            ; 023A0BB8 100085e2
	strh     r2, [r5, #0xc]           ; 023A0BBC bc20c5e1
	strh     r4, [r5, #0x12]          ; 023A0BC0 b241c5e1
	strh     r1, [r5, #0x22]          ; 023A0BC4 b212c5e1
	bl       WifiHw_0239C920          ; 023A0BC8 54efffeb
	ldr      r0, [pc, #0x24]          ; 023A0BCC 24009fe5
	mov      r2, r5                   ; 023A0BD0 0520a0e1
	ldr      r1, [r0]                 ; 023A0BD4 001090e5
	add      r0, r1, #0x200           ; 023A0BD8 020c81e2
	add      r1, r1, #0x194           ; 023A0BDC 651f81e2
	bl       #0x33a87e0               ; 023A0BE0 fe1e40eb
	mov      r0, r4                   ; 023A0BE4 0400a0e1
	bl       Sub_023A0C80             ; 023A0BE8 240000eb
	mov      r0, r4                   ; 023A0BEC 0400a0e1
	pop      {r3, r4, r5, lr}         ; 023A0BF0 3840bde8
	bx       lr                       ; 023A0BF4 1eff2fe1
	.word    0x0380FFF4          ; 023A0BF8


WifiHw_023A0BFC::
; General logic (not yet identified)
; arm at 0x023A0BFC, 0x4C bytes, class: wifi_hw
; calls: WifiHw_023A183C, WifiHw_023A18AC, WifiHw_023A1900
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 023A0BFC 10402de9
	mov      r2, #1                   ; 023A0C00 0120a0e3
	strh     r2, [r1, #2]             ; 023A0C04 b220c1e1
	mov      r4, r0                   ; 023A0C08 0040a0e1
	ldrh     r0, [r4, #0x10]          ; 023A0C0C b001d4e1
	tst      r0, #1                   ; 023A0C10 010010e3
	beq      .loc_023A0C1C            ; 023A0C14 0000000a
	bl       WifiHw_023A183C          ; 023A0C18 070300eb
.loc_023A0C1C:
	ldrh     r0, [r4, #0x10]          ; 023A0C1C b001d4e1
	tst      r0, #2                   ; 023A0C20 020010e3
	beq      .loc_023A0C2C            ; 023A0C24 0000000a
	bl       WifiHw_023A18AC          ; 023A0C28 1f0300eb
.loc_023A0C2C:
	ldrh     r0, [r4, #0x10]          ; 023A0C2C b001d4e1
	tst      r0, #4                   ; 023A0C30 040010e3
	beq      .loc_023A0C3C            ; 023A0C34 0000000a
	bl       WifiHw_023A1900          ; 023A0C38 300300eb
.loc_023A0C3C:
	mov      r0, #0                   ; 023A0C3C 0000a0e3
	pop      {r4, lr}                 ; 023A0C40 1040bde8
	bx       lr                       ; 023A0C44 1eff2fe1


Sub_023A0C48::
; Leaf function (calls nothing)
; arm at 0x023A0C48, 0x38 bytes
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 023A0C48 08402de9
	ldrh     r2, [r1, #0xe]           ; 023A0C4C be20d1e1
	mov      r3, #2                   ; 023A0C50 0230a0e3
	add      lr, r1, r2, lsl #1       ; 023A0C54 82e081e0
	ldrh     ip, [lr, #0x10]          ; 023A0C58 b0c1dee1
	mov      r2, #0                   ; 023A0C5C 0020a0e3
	strh     ip, [r1, #0xc]           ; 023A0C60 bcc0c1e1
	strh     r3, [lr, #0x12]          ; 023A0C64 b231cee1
	strh     r2, [lr, #0x14]          ; 023A0C68 b421cee1
	ldrh     r2, [r1, #0x18]          ; 023A0C6C b821d1e1
	strh     r2, [lr, #0x16]          ; 023A0C70 b621cee1
	bl       #0x33a8ba0               ; 023A0C74 c91f40eb
	pop      {r3, lr}                 ; 023A0C78 0840bde8
	bx       lr                       ; 023A0C7C 1eff2fe1


Sub_023A0C80::
; Uses multiply instructions
; arm at 0x023A0C80, 0xD4 bytes
; calls: Sub_023A1004
; called from 9 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A0C80 fe4f2de9
	ldr      r1, [pc, #0x210]         ; 023A0C84 10129fe5
	mov      sl, r0                   ; 023A0C88 00a0a0e1
	ldr      r2, [r1]                 ; 023A0C8C 002091e5
	mov      r0, #0xc                 ; 023A0C90 0c00a0e3
	add      r1, r2, #0x194           ; 023A0C94 651f82e2
	mla      r6, sl, r0, r1           ; 023A0C98 9a1026e0
	add      r0, r2, #0x2c            ; 023A0C9C 2c0082e2
	add      r4, r0, #0x400           ; 023A0CA0 014b80e2
	mov      r0, #0x14                ; 023A0CA4 1400a0e3
	ldrh     r1, [r6, #8]             ; 023A0CA8 b810d6e1
	mla      r5, sl, r0, r4           ; 023A0CAC 9a4025e0
	cmp      r1, #0                   ; 023A0CB0 000051e3
	add      fp, r2, #0x344           ; 023A0CB4 d1bf82e2
	beq      .loc_023A0E94            ; 023A0CB8 7500000a
	mov      r0, #0x1000000           ; 023A0CBC 0104a0e3
	bl       #0x33abc84               ; 023A0CC0 ef2b40eb
	ldrh     r1, [r5]                 ; 023A0CC4 b010d5e1
	str      r0, [sp]                 ; 023A0CC8 00008de5
	cmp      r1, #0                   ; 023A0CCC 000051e3
	beq      .loc_023A0CD8            ; 023A0CD0 0000000a
	b        .loc_023A0E90            ; 023A0CD4 6d0000ea
.loc_023A0CD8:
	ldr      r7, [r6]                 ; 023A0CD8 007096e5
	mvn      r0, #0                   ; 023A0CDC 0000e0e3
	str      r0, [sp, #8]             ; 023A0CE0 08008de5
.loc_023A0CE4:
	ldr      r0, [sp, #8]             ; 023A0CE4 08009de5
	cmp      r7, r0                   ; 023A0CE8 000057e1
	bne      .loc_023A0CF4            ; 023A0CEC 0000001a
	b        .loc_023A0E8C            ; 023A0CF0 650000ea
.loc_023A0CF4:
	mov      r0, r7                   ; 023A0CF4 0700a0e1
	str      r7, [sp, #4]             ; 023A0CF8 04708de5
	bl       #0x33a88d8               ; 023A0CFC f51e40eb
	mov      r1, r7                   ; 023A0D00 0710a0e1
	add      r8, r1, #0x10            ; 023A0D04 108081e2
	mov      r7, r0                   ; 023A0D08 0070a0e1
	ldrh     sb, [r8, #2]             ; 023A0D0C b290d8e1
	mov      r0, r8                   ; 023A0D10 0800a0e1
	bl       Sub_023A1004             ; 023A0D14 ba0000eb
	cmp      r0, #0                   ; 023A0D18 000050e3
	beq      .loc_023A0D58            ; 023A0D1C 0d00000a
	ldrh     r1, [r4, #0xae]          ; 023A0D20 be1ad4e1
	mov      r0, r8                   ; 023A0D24 0800a0e1
	add      r1, r1, #1               ; 023A0D28 011081e2
	strh     r1, [r4, #0xae]          ; 023A0D2C be1ac4e1
	mov      r1, #2                   ; 023A0D30 0210a0e3
	strh     r1, [r8, #8]             ; 023A0D34 b810c8e1
	ldrh     r2, [r5, #4]             ; 023A0D38 b420d5e1
	mov      r1, #0                   ; 023A0D3C 0010a0e3
	add      r2, r2, #1               ; 023A0D40 012082e2
	strh     r2, [r5, #4]             ; 023A0D44 b420c5e1
	ldr      r2, [r5, #0x10]          ; 023A0D48 102095e5
	mov      lr, pc                   ; 023A0D4C 0fe0a0e1
	bx       r2                       ; 023A0D50 12ff2fe1


WifiHw_023A0D54::
; Accesses hardware: WiFi hardware
; arm at 0x023A0D54, 0x154 bytes, class: wifi_hw
; calls: Sub_0239CDB8, Sub_0239CDD8, Sub_023A0C48, WifiHw_0239C9AC, WifiHw_0239AB0C, WifiHw_023A0EA8, Sub_0239CEC4
; called from 0 known site(s)
	.arm
	b        .loc_023A0CE4            ; 023A0D54 e2ffffea
.loc_023A0D58:
	cmp      sl, #0                   ; 023A0D58 00005ae3
	beq      .loc_023A0D78            ; 023A0D5C 0500000a
	cmp      sl, #1                   ; 023A0D60 01005ae3
	bne      .loc_023A0DB8            ; 023A0D64 1300001a
	mov      r0, sb                   ; 023A0D68 0900a0e1
	bl       Sub_0239CDB8             ; 023A0D6C 11f0ffeb
	cmp      r0, #0x40                ; 023A0D70 400050e3
	bne      .loc_023A0DB8            ; 023A0D74 0f00001a
.loc_023A0D78:
	mov      r0, sb                   ; 023A0D78 0900a0e1
	bl       Sub_0239CDD8             ; 023A0D7C 15f0ffeb
	cmp      r0, #0                   ; 023A0D80 000050e3
	beq      .loc_023A0CE4            ; 023A0D84 d6ffff0a
	mov      r0, sb                   ; 023A0D88 0900a0e1
	bl       Sub_0239CDB8             ; 023A0D8C 09f0ffeb
	cmp      r0, #0x40                ; 023A0D90 400050e3
	beq      .loc_023A0DB8            ; 023A0D94 0700000a
	mov      r2, #2                   ; 023A0D98 0220a0e3
	mov      r0, r6                   ; 023A0D9C 0600a0e1
	sub      r1, r8, #0x10            ; 023A0DA0 101048e2
	strh     r2, [r8, #8]             ; 023A0DA4 b820c8e1
	bl       Sub_023A0C48             ; 023A0DA8 a6ffffeb
	mov      r0, r8                   ; 023A0DAC 0800a0e1
	bl       WifiHw_0239C9AC          ; 023A0DB0 fdeeffeb
	b        .loc_023A0CE4            ; 023A0DB4 caffffea
.loc_023A0DB8:
	mov      r0, #1                   ; 023A0DB8 0100a0e3
	strh     r0, [r5]                 ; 023A0DBC b000c5e1
	ldrh     r0, [r5, #2]             ; 023A0DC0 b200d5e1
	add      r0, r0, #1               ; 023A0DC4 010080e2
	strh     r0, [r5, #2]             ; 023A0DC8 b200c5e1
	str      r8, [r5, #0xc]           ; 023A0DCC 0c8085e5
	ldrh     r0, [fp, #0x10]          ; 023A0DD0 b001dbe1
	ldr      r4, [r5, #8]             ; 023A0DD4 084095e5
	cmp      r0, #0                   ; 023A0DD8 000050e3
	bne      .loc_023A0DE8            ; 023A0DDC 0100001a
	mov      r0, #2                   ; 023A0DE0 0200a0e3
	bl       WifiHw_0239AB0C          ; 023A0DE4 48e7ffeb
.loc_023A0DE8:
	ldr      r1, [sp, #4]             ; 023A0DE8 04109de5
	mov      r0, r4                   ; 023A0DEC 0400a0e1
	bl       WifiHw_023A0EA8          ; 023A0DF0 2c0000eb
	ldrh     r0, [fp, #0xc]           ; 023A0DF4 bc00dbe1
	cmp      r0, #1                   ; 023A0DF8 010050e3
	bne      .loc_023A0E38            ; 023A0DFC 0d00001a
	cmp      sb, #0                   ; 023A0E00 000059e3
	bne      .loc_023A0E14            ; 023A0E04 0200001a
	ldrh     r0, [r6, #8]             ; 023A0E08 b800d6e1
	cmp      r0, #1                   ; 023A0E0C 010050e3
	bhi      .loc_023A0E2C            ; 023A0E10 0500008a
.loc_023A0E14:
	cmp      sb, #0                   ; 023A0E14 000059e3
	beq      .loc_023A0E38            ; 023A0E18 0600000a
	mov      r0, sb                   ; 023A0E1C 0900a0e1
	bl       Sub_0239CEC4             ; 023A0E20 27f0ffeb
	cmp      r0, #1                   ; 023A0E24 010050e3
	bls      .loc_023A0E38            ; 023A0E28 0200009a
.loc_023A0E2C:
	ldrh     r0, [r4, #0xc]           ; 023A0E2C bc00d4e1
	orr      r0, r0, #0x2000          ; 023A0E30 020a80e3
	strh     r0, [r4, #0xc]           ; 023A0E34 bc00c4e1
.loc_023A0E38:
	ldr      r1, [pc, #0x60]          ; 023A0E38 60109fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x60]          ; 023A0E3C 60009fe5
	ldrh     r5, [r8, #0x14]          ; 023A0E40 b451d8e1
	and      r2, r4, r1               ; 023A0E44 012004e0
	and      r1, r5, #0xc             ; 023A0E48 0c1005e2
	cmp      r1, #4                   ; 023A0E4C 040051e3
	lsr      r1, r2, #1               ; 023A0E50 a210a0e1
	add      r3, r0, sl, lsl #2       ; 023A0E54 0a3180e0
	lsleq    r0, r1, #0x10            ; 023A0E58 0108a001
	lsreq    r0, r0, #0x10            ; 023A0E5C 2008a001
	orreq    r0, r0, #0xa000          ; 023A0E60 0a0a8003
	strheq   r0, [r3]                 ; 023A0E64 b000c301
	beq      .loc_023A0E8C            ; 023A0E68 0700000a
	and      r0, r5, #0xfc            ; 023A0E6C fc0005e2
	cmp      r0, #0x50                ; 023A0E70 500050e3
	lsl      r0, r1, #0x10            ; 023A0E74 0108a0e1
	lsr      r0, r0, #0x10            ; 023A0E78 2008a0e1
	orreq    r0, r0, #0x9000          ; 023A0E7C 090a8003
	strheq   r0, [r3]                 ; 023A0E80 b000c301
	orrne    r0, r0, #0x8000          ; 023A0E84 02098013
	strhne   r0, [r3]                 ; 023A0E88 b000c311
.loc_023A0E8C:
	ldr      r0, [sp]                 ; 023A0E8C 00009de5
.loc_023A0E90:
	bl       #0x33abc4c               ; 023A0E90 6d2b40eb
.loc_023A0E94:
	pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A0E94 fe4fbde8
	bx       lr                       ; 023A0E98 1eff2fe1
	.word    0x0380FFF4          ; 023A0E9C
	.word    0x00003FFF          ; 023A0EA0
	; HW: WiFi hardware
	.word    0x048080A0          ; 023A0EA4


WifiHw_023A0EA8::
; Accesses hardware: WiFi hardware
; arm at 0x023A0EA8, 0x15C bytes, class: wifi_hw
; calls: WifiHw_0239AFE4, Sub_0239BADC, Sub_0239BA78, Sub_0239BA98
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A0EA8 70402de9
	mov      r5, r1                   ; 023A0EAC 0150a0e1
	ldrh     r1, [r5, #0x24]          ; 023A0EB0 b412d5e1
	ldr      r4, [pc, #0x134]         ; 023A0EB4 34419fe5
	mov      r6, r0                   ; 023A0EB8 0060a0e1
	tst      r1, #0x4000              ; 023A0EBC 010911e3
	beq      .loc_023A0F7C            ; 023A0EC0 2d00000a
	ldr      r0, [r4]                 ; 023A0EC4 000094e5
	add      r0, r0, #0x300           ; 023A0EC8 030c80e2
	ldrh     r0, [r0, #0x50]          ; 023A0ECC b005d0e1
	cmp      r0, #3                   ; 023A0ED0 030050e3
	bne      .loc_023A0EDC            ; 023A0ED4 0000001a
	bl       WifiHw_0239AFE4          ; 023A0ED8 41e8ffeb
.loc_023A0EDC:
	ldrh     r1, [r5, #0xc]           ; 023A0EDC bc10d5e1
	ldr      r0, [pc, #0x10c]         ; 023A0EE0 0c019fe5
	cmp      r1, r0                   ; 023A0EE4 000051e1
	bne      .loc_023A0F00            ; 023A0EE8 0400001a
	ldrh     r3, [r5, #0x16]          ; 023A0EEC b631d5e1
	mov      r0, r6                   ; 023A0EF0 0600a0e1
	add      r1, r5, #0x18            ; 023A0EF4 181085e2
	add      r2, r5, #0x3c            ; 023A0EF8 3c2085e2
	b        .loc_023A0F10            ; 023A0EFC 030000ea
.loc_023A0F00:
	ldr      r2, [r5, #0x3c]          ; 023A0F00 3c2095e5
	ldrh     r3, [r5, #0x16]          ; 023A0F04 b631d5e1
	mov      r0, r6                   ; 023A0F08 0600a0e1
	add      r1, r5, #0x18            ; 023A0F0C 181085e2
.loc_023A0F10:
	bl       Sub_0239BADC             ; 023A0F10 f1eaffeb
	; HW: WiFi hardware
	ldr      r2, [pc, #0xdc]          ; 023A0F14 dc209fe5
	; HW: WiFi hardware
	ldrh     r1, [r2]                 ; 023A0F18 b010d2e1
	; HW: WiFi hardware
	ldrh     r0, [r2]                 ; 023A0F1C b000d2e1
	add      r0, r1, r0, lsl #8       ; 023A0F20 000481e0
	strh     r0, [r6, #0x24]          ; 023A0F24 b402c6e1
	ldr      r0, [r4]                 ; 023A0F28 000094e5
	; HW: WiFi hardware
	ldrh     r1, [r2]                 ; 023A0F2C b010d2e1
	add      r0, r0, #0x300           ; 023A0F30 030c80e2
	ldrh     r0, [r0, #0x36]          ; 023A0F34 b603d0e1
	and      r1, r1, #0xff            ; 023A0F38 ff1001e2
	orr      r0, r1, r0, lsl #14      ; 023A0F3C 000781e1
	strh     r0, [r6, #0x26]          ; 023A0F40 b602c6e1
	ldr      r0, [r4]                 ; 023A0F44 000094e5
	add      r0, r0, #0x600           ; 023A0F48 060c80e2
	ldrh     r0, [r0, #0x94]          ; 023A0F4C b409d0e1
	tst      r0, #8                   ; 023A0F50 080010e3
	beq      .loc_023A0FB0            ; 023A0F54 1500000a
	ldrh     r0, [r5, #0x22]          ; 023A0F58 b202d5e1
	add      r1, r6, #0xc             ; 023A0F5C 0c1086e2
	add      r0, r1, r0               ; 023A0F60 000081e0
	sub      r0, r0, #7               ; 023A0F64 070040e2
	bic      r1, r0, #1               ; 023A0F68 0110c0e3
	mov      r0, #0                   ; 023A0F6C 0000a0e3
	strh     r0, [r1]                 ; 023A0F70 b000c1e1
	strh     r0, [r1, #2]             ; 023A0F74 b200c1e1
	b        .loc_023A0FB0            ; 023A0F78 0c0000ea
.loc_023A0F7C:
	ldrh     r2, [r5, #0xc]           ; 023A0F7C bc20d5e1
	ldr      r1, [pc, #0x6c]          ; 023A0F80 6c109fe5
	cmp      r2, r1                   ; 023A0F84 010052e1
	bne      .loc_023A0FA0            ; 023A0F88 0400001a
	ldrh     r2, [r5, #0x16]          ; 023A0F8C b621d5e1
	add      r1, r5, #0x18            ; 023A0F90 181085e2
	add      r2, r2, #0x24            ; 023A0F94 242082e2
	bl       Sub_0239BA78             ; 023A0F98 b6eaffeb
	b        .loc_023A0FB0            ; 023A0F9C 030000ea
.loc_023A0FA0:
	ldr      r2, [r5, #0x3c]          ; 023A0FA0 3c2095e5
	ldrh     r3, [r5, #0x16]          ; 023A0FA4 b631d5e1
	add      r1, r5, #0x18            ; 023A0FA8 181085e2
	bl       Sub_0239BA98             ; 023A0FAC b9eaffeb
.loc_023A0FB0:
	ldr      r0, [r4]                 ; 023A0FB0 000094e5
	add      r0, r0, #0x600           ; 023A0FB4 060c80e2
	ldrh     r0, [r0, #0x94]          ; 023A0FB8 b409d0e1
	tst      r0, #4                   ; 023A0FBC 040010e3
	beq      .loc_023A0FE8            ; 023A0FC0 0800000a
	ldrh     r0, [r5, #0x22]          ; 023A0FC4 b202d5e1
	add      r1, r6, #0xc             ; 023A0FC8 0c1086e2
	add      r0, r1, r0               ; 023A0FCC 000081e0
	sub      r0, r0, #1               ; 023A0FD0 010040e2
	ldr      r1, [pc, #0x20]          ; 023A0FD4 20109fe5
	bic      r2, r0, #3               ; 023A0FD8 0320c0e3
	ldr      r0, [pc, #0x1c]          ; 023A0FDC 1c009fe5
	strh     r1, [r2]                 ; 023A0FE0 b010c2e1
	strh     r0, [r2, #2]             ; 023A0FE4 b200c2e1
.loc_023A0FE8:
	pop      {r4, r5, r6, lr}         ; 023A0FE8 7040bde8
	bx       lr                       ; 023A0FEC 1eff2fe1
	.word    0x0380FFF4          ; 023A0FF0
	.word    0x0000FFFF          ; 023A0FF4
	; HW: WiFi hardware
	.word    0x04808044          ; 023A0FF8
	.word    0x0000B6B8          ; 023A0FFC
	.word    0x00001D46          ; 023A1000


Sub_023A1004::
; Leaf function (calls nothing)
; arm at 0x023A1004, 0x80 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x74]          ; 023A1004 74109fe5
	ldrh     r2, [r0, #0x14]          ; 023A1008 b421d0e1
	ldr      r3, [r1]                 ; 023A100C 003091e5
	lsl      r1, r2, #0x1c            ; 023A1010 021ea0e1
	add      ip, r3, #0x344           ; 023A1014 d1cf83e2
	ldrh     r3, [ip, #0x8c]          ; 023A1018 bc38dce1
	lsrs     r1, r1, #0x1e            ; 023A101C 211fb0e1
	lsl      r1, r3, #0x13            ; 023A1020 8319a0e1
	lsr      r3, r1, #0x10            ; 023A1024 2138a0e1
	bne      .loc_023A1058            ; 023A1028 0a00001a
	ldrh     r1, [ip, #0xc]           ; 023A102C bc10dce1
	cmp      r1, #1                   ; 023A1030 010051e3
	bne      .loc_023A1060            ; 023A1034 0900001a
	lsl      r1, r2, #0x18            ; 023A1038 021ca0e1
	lsr      r1, r1, #0x1c            ; 023A103C 211ea0e1
	cmp      r1, #1                   ; 023A1040 010051e3
	cmpne    r1, #3                   ; 023A1044 03005113
	beq      .loc_023A1054            ; 023A1048 0100000a
	cmp      r1, #0xb                 ; 023A104C 0b0051e3
	bne      .loc_023A1060            ; 023A1050 0200001a
.loc_023A1054:
	b        .loc_023A1058            ; 023A1054 ffffffea
.loc_023A1058:
	lsl      r1, r3, #0xd             ; 023A1058 8316a0e1
	lsr      r3, r1, #0x10            ; 023A105C 2138a0e1
.loc_023A1060:
	ldr      r1, [ip, #0xa8]          ; 023A1060 a8109ce5
	ldrh     r0, [r0, #4]             ; 023A1064 b400d0e1
	sub      r0, r1, r0               ; 023A1068 000041e0
	lsl      r0, r0, #0x10            ; 023A106C 0008a0e1
	cmp      r3, r0, lsr #16          ; 023A1070 200853e1
	movlo    r0, #1                   ; 023A1074 0100a033
	movhs    r0, #0                   ; 023A1078 0000a023
	bx       lr                       ; 023A107C 1eff2fe1
	.word    0x0380FFF4          ; 023A1080


Sub_023A1084::
; General logic (not yet identified)
; arm at 0x023A1084, 0x160 bytes
; calls: WifiHw_0239C9AC, Sub_023A0C48, Sub_0239CDF8, Sub_0239CB74, Sub_023A0C80, Sub_0239CEC4, WifiHw_0239AB0C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A1084 f8432de9
	ldr      r2, [pc, #0x150]         ; 023A1088 50219fe5
	mov      sb, r0                   ; 023A108C 0090a0e1
	ldr      r4, [r2]                 ; 023A1090 004092e5
	mov      r8, r1                   ; 023A1094 0180a0e1
	add      r5, r4, #0x194           ; 023A1098 655f84e2
	add      r6, r4, #0x344           ; 023A109C d16f84e2
	sub      r7, sb, #0x10            ; 023A10A0 107049e2
	bl       WifiHw_0239C9AC          ; 023A10A4 40eeffeb
	ldrh     r0, [sb, #8]             ; 023A10A8 b800d9e1
	tst      r0, #2                   ; 023A10AC 020010e3
	bne      .loc_023A10FC            ; 023A10B0 1100001a
	ldr      r0, [r4, #0x540]         ; 023A10B4 400594e5
	add      r0, r0, #1               ; 023A10B8 010080e2
	str      r0, [r4, #0x540]         ; 023A10BC 400584e5
	ldrh     r0, [sb, #0x14]          ; 023A10C0 b401d9e1
	lsl      r0, r0, #0x17            ; 023A10C4 800ba0e1
	lsrs     r0, r0, #0x1f            ; 023A10C8 a00fb0e1
	beq      .loc_023A10D8            ; 023A10CC 0100000a
	ldrh     r0, [sb, #0x24]          ; 023A10D0 b402d9e1
	b        .loc_023A10DC            ; 023A10D4 000000ea
.loc_023A10D8:
	ldrh     r0, [sb, #0x18]          ; 023A10D8 b801d9e1
.loc_023A10DC:
	tst      r0, #1                   ; 023A10DC 010010e3
	ldrne    r0, [r4, #0x554]         ; 023A10E0 54059415
	addne    r0, r0, #1               ; 023A10E4 01008012
	strne    r0, [r4, #0x554]         ; 023A10E8 54058415
	ldreq    r0, [r4, #0x550]         ; 023A10EC 50059405
	addeq    r0, r0, #1               ; 023A10F0 01008002
	streq    r0, [r4, #0x550]         ; 023A10F4 50058405
	b        .loc_023A1108            ; 023A10F8 020000ea
.loc_023A10FC:
	ldr      r0, [r4, #0x544]         ; 023A10FC 440594e5
	add      r0, r0, #1               ; 023A1100 010080e2
	str      r0, [r4, #0x544]         ; 023A1104 440584e5
.loc_023A1108:
	ldrh     r0, [sb, #0x14]          ; 023A1108 b401d9e1
	mov      r1, r7                   ; 023A110C 0710a0e1
	lsl      r0, r0, #0x11            ; 023A1110 8008a0e1
	lsrs     r0, r0, #0x1f            ; 023A1114 a00fb0e1
	ldrne    r0, [r4, #0x558]         ; 023A1118 58059415
	addne    r0, r0, #1               ; 023A111C 01008012
	strne    r0, [r4, #0x558]         ; 023A1120 58058415
	mov      r0, r5                   ; 023A1124 0500a0e1
	bl       Sub_023A0C48             ; 023A1128 c6feffeb
	ldr      r0, [pc, #0xac]          ; 023A112C ac009fe5
	mov      r1, #0                   ; 023A1130 0010a0e3
	ldr      r0, [r0]                 ; 023A1134 000090e5
	add      r0, r0, #0x400           ; 023A1138 010b80e2
	strh     r1, [r0, #0x2c]          ; 023A113C bc12c0e1
	ldrh     r0, [sb, #2]             ; 023A1140 b200d9e1
	bl       Sub_0239CDF8             ; 023A1144 2befffeb
	cmp      r0, #0                   ; 023A1148 000050e3
	beq      .loc_023A1164            ; 023A114C 0400000a
	ldrh     r0, [sb, #0x14]          ; 023A1150 b401d9e1
	tst      r0, #0x2000              ; 023A1154 020a10e3
	bne      .loc_023A1164            ; 023A1158 0100001a
	ldrh     r0, [sb, #2]             ; 023A115C b200d9e1
	bl       Sub_0239CB74             ; 023A1160 83eeffeb
.loc_023A1164:
	cmp      r8, #0                   ; 023A1164 000058e3
	beq      .loc_023A11D8            ; 023A1168 1a00000a
	ldrh     r0, [r5, #8]             ; 023A116C b800d5e1
	cmp      r0, #0                   ; 023A1170 000050e3
	beq      .loc_023A1184            ; 023A1174 0200000a
	mov      r0, #0                   ; 023A1178 0000a0e3
	bl       Sub_023A0C80             ; 023A117C bffeffeb
	b        .loc_023A11D8            ; 023A1180 140000ea
.loc_023A1184:
	ldrh     r0, [r6, #0xc]           ; 023A1184 bc00d6e1
	add      r0, r0, #0xfe            ; 023A1188 fe0080e2
	add      r0, r0, #0xff00          ; 023A118C ff0c80e2
	lsl      r0, r0, #0x10            ; 023A1190 0008a0e1
	lsr      r0, r0, #0x10            ; 023A1194 2008a0e1
	cmp      r0, #1                   ; 023A1198 010050e3
	bhi      .loc_023A11D8            ; 023A119C 0d00008a
	ldrh     r0, [r6, #8]             ; 023A11A0 b800d6e1
	cmp      r0, #0x40                ; 023A11A4 400050e3
	bne      .loc_023A11D8            ; 023A11A8 0a00001a
	ldrh     r0, [r6, #0xe]           ; 023A11AC be00d6e1
	cmp      r0, #0                   ; 023A11B0 000050e3
	beq      .loc_023A11D8            ; 023A11B4 0700000a
	ldrh     r0, [r6, #0x88]          ; 023A11B8 b808d6e1
	bl       Sub_0239CEC4             ; 023A11BC 40efffeb
	cmp      r0, #0                   ; 023A11C0 000050e3
	ldrheq   r0, [r6, #0x8e]          ; 023A11C4 be08d601
	cmpeq    r0, #0                   ; 023A11C8 00005003
	bne      .loc_023A11D8            ; 023A11CC 0100001a
	mov      r0, #1                   ; 023A11D0 0100a0e3
	bl       WifiHw_0239AB0C          ; 023A11D4 4ce6ffeb
.loc_023A11D8:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A11D8 f843bde8
	bx       lr                       ; 023A11DC 1eff2fe1
	.word    0x0380FFF4          ; 023A11E0


Sub_023A11E4::
; Contains a loop
; arm at 0x023A11E4, 0x4A0 bytes
; calls: Sub_0239CDF8, Sub_0239CB74, WifiHw_0239CA18, Sub_0239E8EC, Sub_0239CDB8, Sub_0239E9DC, Sub_0239EAD4, WifiHw_0239CD38 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A11E4 f84f2de9
	ldr      fp, [pc, #0x490]         ; 023A11E8 90b49fe5
	mov      r6, r0                   ; 023A11EC 0060a0e1
	ldr      r7, [fp]                 ; 023A11F0 00709be5
	ldrh     r2, [r6, #8]             ; 023A11F4 b820d6e1
	add      r0, r7, #4               ; 023A11F8 040087e2
	ldrh     r4, [r6, #2]             ; 023A11FC b240d6e1
	mov      r5, r1                   ; 023A1200 0150a0e1
	tst      r2, #2                   ; 023A1204 020012e3
	add      r8, r7, #0x344           ; 023A1208 d18f87e2
	add      sb, r0, #0x400           ; 023A120C 019b80e2
	add      sl, r7, #0x1a0           ; 023A1210 1aae87e2
	bne      .loc_023A126C            ; 023A1214 1400001a
	ldr      r0, [r7, #0x540]         ; 023A1218 400597e5
	add      r0, r0, #1               ; 023A121C 010080e2
	str      r0, [r7, #0x540]         ; 023A1220 400587e5
	ldrh     r0, [r6, #0x18]          ; 023A1224 b801d6e1
	tst      r0, #1                   ; 023A1228 010010e3
	ldrne    r0, [r7, #0x554]         ; 023A122C 54059715
	addne    r0, r0, #1               ; 023A1230 01008012
	strne    r0, [r7, #0x554]         ; 023A1234 54058715
	ldreq    r0, [r7, #0x550]         ; 023A1238 50059705
	addeq    r0, r0, #1               ; 023A123C 01008002
	streq    r0, [r7, #0x550]         ; 023A1240 50058705
	mov      r0, r4                   ; 023A1244 0400a0e1
	bl       Sub_0239CDF8             ; 023A1248 eaeeffeb
	cmp      r0, #0                   ; 023A124C 000050e3
	beq      .loc_023A1278            ; 023A1250 0800000a
	ldrh     r0, [r6, #0x14]          ; 023A1254 b401d6e1
	tst      r0, #0x2000              ; 023A1258 020a10e3
	bne      .loc_023A1278            ; 023A125C 0500001a
	mov      r0, r4                   ; 023A1260 0400a0e1
	bl       Sub_0239CB74             ; 023A1264 42eeffeb
	b        .loc_023A1278            ; 023A1268 020000ea
.loc_023A126C:
	ldr      r0, [r7, #0x544]         ; 023A126C 440597e5
	add      r0, r0, #1               ; 023A1270 010080e2
	str      r0, [r7, #0x544]         ; 023A1274 440587e5
.loc_023A1278:
	ldrh     r0, [r6, #0x14]          ; 023A1278 b401d6e1
	lsl      r0, r0, #0x11            ; 023A127C 8008a0e1
	lsrs     r0, r0, #0x1f            ; 023A1280 a00fb0e1
	ldrne    r0, [r7, #0x558]         ; 023A1284 58059715
	addne    r0, r0, #1               ; 023A1288 01008012
	strne    r0, [r7, #0x558]         ; 023A128C 58058715
	ldrh     r0, [r6, #0xc]           ; 023A1290 bc00d6e1
	ldr      r1, [r7, #0x548]         ; 023A1294 481597e5
	and      r0, r0, #0xff            ; 023A1298 ff0000e2
	add      r0, r1, r0               ; 023A129C 000081e0
	str      r0, [r7, #0x548]         ; 023A12A0 480587e5
	ldrh     r0, [r6, #0x14]          ; 023A12A4 b401d6e1
	and      r7, r0, #0xfc            ; 023A12A8 fc7000e2
	cmp      r7, #0xa0                ; 023A12AC a00057e3
	bhi      .loc_023A12D4            ; 023A12B0 0700008a
	bhs      .loc_023A1418            ; 023A12B4 5700002a
	cmp      r7, #0x10                ; 023A12B8 100057e3
	bhi      .loc_023A12C8            ; 023A12BC 0100008a
	beq      .loc_023A135C            ; 023A12C0 2500000a
	b        .loc_023A163C            ; 023A12C4 dc0000ea
.loc_023A12C8:
	cmp      r7, #0x30                ; 023A12C8 300057e3
	beq      .loc_023A135C            ; 023A12CC 2200000a
	b        .loc_023A163C            ; 023A12D0 d90000ea
.loc_023A12D4:
	cmp      r7, #0xb0                ; 023A12D4 b00057e3
	bhi      .loc_023A12E4            ; 023A12D8 0100008a
	beq      .loc_023A12F0            ; 023A12DC 0300000a
	b        .loc_023A163C            ; 023A12E0 d50000ea
.loc_023A12E4:
	cmp      r7, #0xc0                ; 023A12E4 c00057e3
	beq      .loc_023A14FC            ; 023A12E8 8300000a
	b        .loc_023A163C            ; 023A12EC d20000ea
.loc_023A12F0:
	cmp      r4, #0                   ; 023A12F0 000054e3
	beq      .loc_023A163C            ; 023A12F4 d000000a
	ldrh     r0, [r6, #8]             ; 023A12F8 b800d6e1
	tst      r0, #2                   ; 023A12FC 020010e3
	bne      .loc_023A163C            ; 023A1300 cd00001a
	ldrh     r1, [r6, #0x2c]          ; 023A1304 bc12d6e1
	cmp      r1, #0                   ; 023A1308 000051e3
	ldrheq   r0, [r6, #0x2e]          ; 023A130C be02d601
	cmpeq    r0, #2                   ; 023A1310 02005003
	ldrheq   r0, [r6, #0x30]          ; 023A1314 b003d601
	cmpeq    r0, #0                   ; 023A1318 00005003
	bne      .loc_023A1340            ; 023A131C 0700001a
.loc_023A1320:
	lsl      r0, r4, #0x10            ; 023A1320 0408a0e1
	lsr      r0, r0, #0x10            ; 023A1324 2008a0e1
	mov      r1, #0x30                ; 023A1328 3010a0e3
	bl       WifiHw_0239CA18          ; 023A132C b9edffeb
	ldrh     r1, [r6, #0x2c]          ; 023A1330 bc12d6e1
	add      r0, r6, #0x18            ; 023A1334 180086e2
	bl       Sub_0239E8EC             ; 023A1338 6bf5ffeb
	b        .loc_023A163C            ; 023A133C be0000ea
.loc_023A1340:
	cmp      r1, #1                   ; 023A1340 010051e3
	ldrheq   r0, [r6, #0x2e]          ; 023A1344 be02d601
	cmpeq    r0, #4                   ; 023A1348 04005003
	ldrheq   r0, [r6, #0x30]          ; 023A134C b003d601
	cmpeq    r0, #0                   ; 023A1350 00005003
	bne      .loc_023A163C            ; 023A1354 b800001a
	b        .loc_023A1320            ; 023A1358 f0ffffea
.loc_023A135C:
	cmp      r4, #0                   ; 023A135C 000054e3
	beq      .loc_023A163C            ; 023A1360 b500000a
	ldrh     r0, [r6, #8]             ; 023A1364 b800d6e1
	tst      r0, #2                   ; 023A1368 020010e3
	bne      .loc_023A13CC            ; 023A136C 1600001a
	ldrh     r0, [r6, #0x2e]          ; 023A1370 be02d6e1
	cmp      r0, #0                   ; 023A1374 000050e3
	bne      .loc_023A163C            ; 023A1378 af00001a
	mov      r0, r4                   ; 023A137C 0400a0e1
	bl       Sub_0239CDB8             ; 023A1380 8ceeffeb
	cmp      r0, #0x30                ; 023A1384 300050e3
	bne      .loc_023A163C            ; 023A1388 ab00001a
	lsl      r0, r4, #0x10            ; 023A138C 0408a0e1
	lsr      r0, r0, #0x10            ; 023A1390 2008a0e1
	mov      r1, #0x40                ; 023A1394 4010a0e3
	bl       WifiHw_0239CA18          ; 023A1398 9eedffeb
	ldrh     r2, [r6, #0x12]          ; 023A139C b221d6e1
	ldrh     r1, [r6, #0x30]          ; 023A13A0 b013d6e1
	cmp      r7, #0x10                ; 023A13A4 100057e3
	add      r3, r6, #0x14            ; 023A13A8 143086e2
	add      r0, r6, #0x18            ; 023A13AC 180086e2
	bne      .loc_023A13C0            ; 023A13B0 0200001a
	add      r2, r3, r2               ; 023A13B4 022083e0
	bl       Sub_0239E9DC             ; 023A13B8 87f5ffeb
	b        .loc_023A163C            ; 023A13BC 9e0000ea
.loc_023A13C0:
	add      r2, r3, r2               ; 023A13C0 022083e0
	bl       Sub_0239EAD4             ; 023A13C4 c2f5ffeb
	b        .loc_023A163C            ; 023A13C8 9b0000ea
.loc_023A13CC:
	lsl      r0, r4, #0x10            ; 023A13CC 0408a0e1
	lsr      r0, r0, #0x10            ; 023A13D0 2008a0e1
	bl       WifiHw_0239CD38          ; 023A13D4 57eeffeb
	mov      r1, #1                   ; 023A13D8 0110a0e3
	add      r0, r6, #0x18            ; 023A13DC 180086e2
	mov      r2, #0                   ; 023A13E0 0020a0e3
	bl       Sub_023A2BB0             ; 023A13E4 f10500eb
	cmp      r0, #0                   ; 023A13E8 000050e3
	beq      .loc_023A163C            ; 023A13EC 9200000a
	mov      r1, #2                   ; 023A13F0 0210a0e3
	strh     r1, [r0]                 ; 023A13F4 b010c0e1
	cmp      r5, #0                   ; 023A13F8 000055e3
	beq      .loc_023A1410            ; 023A13FC 0300000a
	bl       WifiHw_023A1DB8          ; 023A1400 6c0200eb
	mov      r0, #1                   ; 023A1404 0100a0e3
	bl       Sub_023A0C80             ; 023A1408 1cfeffeb
	b        .loc_023A163C            ; 023A140C 8a0000ea
.loc_023A1410:
	bl       WifiHw_023A1DB8          ; 023A1410 680200eb
	b        .loc_023A163C            ; 023A1414 880000ea
.loc_023A1418:
	ldrh     r0, [r8, #0xc]           ; 023A1418 bc00d8e1
	cmp      r0, #1                   ; 023A141C 010050e3
	bne      .loc_023A14A0            ; 023A1420 1e00001a
	cmp      r4, #0                   ; 023A1424 000054e3
	beq      .loc_023A1450            ; 023A1428 0800000a
	mov      r0, r4                   ; 023A142C 0400a0e1
	bl       Sub_0239CDB8             ; 023A1430 60eeffeb
	cmp      r0, #0x30                ; 023A1434 300050e3
	bls      .loc_023A14B8            ; 023A1438 1e00009a
	lsl      r0, r4, #0x10            ; 023A143C 0408a0e1
	lsr      r0, r0, #0x10            ; 023A1440 2008a0e1
	mov      r1, #0x30                ; 023A1444 3010a0e3
	bl       WifiHw_0239CA18          ; 023A1448 72edffeb
	b        .loc_023A14B8            ; 023A144C 190000ea
.loc_023A1450:
	ldrh     r0, [r6, #0x18]          ; 023A1450 b801d6e1
	tst      r0, #1                   ; 023A1454 010010e3
	beq      .loc_023A14B8            ; 023A1458 1600000a
	mov      r4, #1                   ; 023A145C 0140a0e3
	b        .loc_023A1488            ; 023A1460 080000ea
.loc_023A1464:
	mov      r0, r4                   ; 023A1464 0400a0e1
	bl       Sub_0239CDB8             ; 023A1468 52eeffeb
	cmp      r0, #0x30                ; 023A146C 300050e3
	bls      .loc_023A1484            ; 023A1470 0300009a
	lsl      r0, r4, #0x10            ; 023A1474 0408a0e1
	mov      r1, #0x30                ; 023A1478 3010a0e3
	lsr      r0, r0, #0x10            ; 023A147C 2008a0e1
	bl       WifiHw_0239CA18          ; 023A1480 64edffeb
.loc_023A1484:
	add      r4, r4, #1               ; 023A1484 014084e2
.loc_023A1488:
	ldr      r0, [fp]                 ; 023A1488 00009be5
	add      r0, r0, #0x300           ; 023A148C 030c80e2
	ldrh     r0, [r0, #0x22]          ; 023A1490 b202d0e1
	cmp      r4, r0                   ; 023A1494 000054e1
	blo      .loc_023A1464            ; 023A1498 f1ffff3a
	b        .loc_023A14B8            ; 023A149C 050000ea
.loc_023A14A0:
	ldrh     r0, [r8, #8]             ; 023A14A0 b800d8e1
	cmp      r0, #0x30                ; 023A14A4 300050e3
	bls      .loc_023A14B8            ; 023A14A8 0200009a
	mov      r0, #0x30                ; 023A14AC 3000a0e3
	bl       #0x33a9004               ; 023A14B0 d31e40eb
	bl       WifiHw_0239AE80          ; 023A14B4 71e6ffeb
.loc_023A14B8:
	ldrh     r0, [sb]                 ; 023A14B8 b000d9e1
	cmp      r0, #0x71                ; 023A14BC 710050e3
	ldreq    r0, [sb, #4]             ; 023A14C0 04009905
	cmpeq    r6, r0                   ; 023A14C4 00005601
	bne      .loc_023A163C            ; 023A14C8 5b00001a
	ldrh     r0, [r6, #8]             ; 023A14CC b800d6e1
	tst      r0, #2                   ; 023A14D0 020010e3
	ldreq    r1, [sb, #0x1c]          ; 023A14D4 1c109905
	moveq    r0, #0                   ; 023A14D8 0000a003
	strheq   r0, [r1, #4]             ; 023A14DC b400c101
	ldrne    r0, [sb, #0x1c]          ; 023A14E0 1c009915
	movne    r1, #0xc                 ; 023A14E4 0c10a013
	strhne   r1, [r0, #4]             ; 023A14E8 b410c011
	mov      r0, #0                   ; 023A14EC 0000a0e3
	strh     r0, [sb]                 ; 023A14F0 b000c9e1
	bl       Sub_0239E890             ; 023A14F4 e5f4ffeb
	b        .loc_023A163C            ; 023A14F8 4f0000ea
.loc_023A14FC:
	ldrh     r0, [r8, #0xc]           ; 023A14FC bc00d8e1
	cmp      r0, #1                   ; 023A1500 010050e3
	bne      .loc_023A1584            ; 023A1504 1e00001a
	cmp      r4, #0                   ; 023A1508 000054e3
	beq      .loc_023A1534            ; 023A150C 0800000a
	mov      r0, r4                   ; 023A1510 0400a0e1
	bl       Sub_0239CDB8             ; 023A1514 27eeffeb
	cmp      r0, #0x20                ; 023A1518 200050e3
	bls      .loc_023A159C            ; 023A151C 1e00009a
	lsl      r0, r4, #0x10            ; 023A1520 0408a0e1
	lsr      r0, r0, #0x10            ; 023A1524 2008a0e1
	mov      r1, #0x20                ; 023A1528 2010a0e3
	bl       WifiHw_0239CA18          ; 023A152C 39edffeb
	b        .loc_023A159C            ; 023A1530 190000ea
.loc_023A1534:
	ldrh     r0, [r6, #0x18]          ; 023A1534 b801d6e1
	tst      r0, #1                   ; 023A1538 010010e3
	beq      .loc_023A159C            ; 023A153C 1600000a
	mov      r7, #1                   ; 023A1540 0170a0e3
	b        .loc_023A156C            ; 023A1544 080000ea
.loc_023A1548:
	mov      r0, r7                   ; 023A1548 0700a0e1
	bl       Sub_0239CDB8             ; 023A154C 19eeffeb
	cmp      r0, #0x20                ; 023A1550 200050e3
	bls      .loc_023A1568            ; 023A1554 0300009a
	lsl      r0, r7, #0x10            ; 023A1558 0708a0e1
	lsr      r0, r0, #0x10            ; 023A155C 2008a0e1
	mov      r1, #0x20                ; 023A1560 2010a0e3
	bl       WifiHw_0239CA18          ; 023A1564 2bedffeb
.loc_023A1568:
	add      r7, r7, #1               ; 023A1568 017087e2
.loc_023A156C:
	ldr      r0, [fp]                 ; 023A156C 00009be5
	add      r0, r0, #0x300           ; 023A1570 030c80e2
	ldrh     r0, [r0, #0x22]          ; 023A1574 b202d0e1
	cmp      r7, r0                   ; 023A1578 000057e1
	blo      .loc_023A1548            ; 023A157C f1ffff3a
	b        .loc_023A159C            ; 023A1580 050000ea
.loc_023A1584:
	ldrh     r0, [r8, #8]             ; 023A1584 b800d8e1
	cmp      r0, #0x20                ; 023A1588 200050e3
	bls      .loc_023A159C            ; 023A158C 0200009a
	mov      r0, #0x20                ; 023A1590 2000a0e3
	bl       #0x33a9004               ; 023A1594 9a1e40eb
	bl       WifiHw_0239AE80          ; 023A1598 38e6ffeb
.loc_023A159C:
	ldrh     r0, [sb]                 ; 023A159C b000d9e1
	cmp      r0, #0x41                ; 023A15A0 410050e3
	ldreq    r0, [sb, #4]             ; 023A15A4 04009905
	cmpeq    r6, r0                   ; 023A15A8 00005601
	bne      .loc_023A15DC            ; 023A15AC 0a00001a
	ldrh     r0, [r6, #8]             ; 023A15B0 b800d6e1
	tst      r0, #2                   ; 023A15B4 020010e3
	ldreq    r1, [sb, #0x1c]          ; 023A15B8 1c109905
	moveq    r0, #0                   ; 023A15BC 0000a003
	strheq   r0, [r1, #4]             ; 023A15C0 b400c101
	ldrne    r0, [sb, #0x1c]          ; 023A15C4 1c009915
	movne    r1, #0xc                 ; 023A15C8 0c10a013
	strhne   r1, [r0, #4]             ; 023A15CC b410c011
	mov      r0, #0                   ; 023A15D0 0000a0e3
	strh     r0, [sb]                 ; 023A15D4 b000c9e1
	bl       Sub_0239E890             ; 023A15D8 acf4ffeb
.loc_023A15DC:
	ldrh     r0, [r6]                 ; 023A15DC b000d6e1
	cmp      r0, #1                   ; 023A15E0 010050e3
	bne      .loc_023A1628            ; 023A15E4 0f00001a
	cmp      r4, #0                   ; 023A15E8 000054e3
	beq      .loc_023A161C            ; 023A15EC 0a00000a
	ldr      r0, [fp]                 ; 023A15F0 00009be5
	lsl      r2, r4, #0x10            ; 023A15F4 0428a0e1
	add      r1, r0, #0x500           ; 023A15F8 051c80e2
	mov      r0, #1                   ; 023A15FC 0100a0e3
	mvn      r0, r0, lsl r4           ; 023A1600 1004e0e1
	ldrh     r3, [r1, #0x38]          ; 023A1604 b833d1e1
	lsl      r0, r0, #0x10            ; 023A1608 0008a0e1
	and      r3, r3, r0, lsr #16      ; 023A160C 203803e0
	lsr      r0, r2, #0x10            ; 023A1610 2208a0e1
	strh     r3, [r1, #0x38]          ; 023A1614 b833c1e1
	bl       WifiHw_0239D1E4          ; 023A1618 f1eeffeb
.loc_023A161C:
	add      r0, r6, #0x18            ; 023A161C 180086e2
	mov      r1, #1                   ; 023A1620 0110a0e3
	b        .loc_023A1638            ; 023A1624 030000ea
.loc_023A1628:
	cmp      r0, #2                   ; 023A1628 020050e3
	bne      .loc_023A163C            ; 023A162C 0200001a
	ldrh     r1, [r6, #0x2c]          ; 023A1630 bc12d6e1
	add      r0, r6, #0x18            ; 023A1634 180086e2
.loc_023A1638:
	bl       Sub_0239E964             ; 023A1638 c9f4ffeb
.loc_023A163C:
	mov      r0, r6                   ; 023A163C 0600a0e1
	bl       WifiHw_0239C9AC          ; 023A1640 d9ecffeb
	mov      r0, sl                   ; 023A1644 0a00a0e1
	sub      r1, r6, #0x10            ; 023A1648 101046e2
	bl       #0x33a8760               ; 023A164C 431c40eb
	ldr      r0, [fp]                 ; 023A1650 00009be5
	cmp      r5, #0                   ; 023A1654 000055e3
	add      r1, r0, #0x400           ; 023A1658 011b80e2
	mov      r0, #0                   ; 023A165C 0000a0e3
	strh     r0, [r1, #0x40]          ; 023A1660 b004c1e1
	ldrhne   r0, [sl, #8]             ; 023A1664 b800da11
	cmpne    r0, #0                   ; 023A1668 00005013
	beq      .loc_023A1678            ; 023A166C 0100000a
	mov      r0, #1                   ; 023A1670 0100a0e3
	bl       Sub_023A0C80             ; 023A1674 81fdffeb
.loc_023A1678:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A1678 f84fbde8
	bx       lr                       ; 023A167C 1eff2fe1
	.word    0x0380FFF4          ; 023A1680


Sub_023A1684::
; Leaf function (calls nothing)
; arm at 0x023A1684, 0x64 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [pc, #0x58]          ; 023A1684 58209fe5
	ldrh     r1, [r0, #4]             ; 023A1688 b410d0e1
	ldr      r3, [r2]                 ; 023A168C 003092e5
	and      r1, r1, #0xff            ; 023A1690 ff1001e2
	ldr      r2, [r3, #0x548]         ; 023A1694 482593e5
	add      r1, r2, r1               ; 023A1698 011082e0
	str      r1, [r3, #0x548]         ; 023A169C 481583e5
	ldrh     r0, [r0]                 ; 023A16A0 b000d0e1
	mov      r1, #0                   ; 023A16A4 0010a0e3
	tst      r0, #2                   ; 023A16A8 020010e3
	ldreq    r0, [r3, #0x540]         ; 023A16AC 40059305
	addeq    r0, r0, #1               ; 023A16B0 01008002
	streq    r0, [r3, #0x540]         ; 023A16B4 40058305
	ldreq    r0, [r3, #0x550]         ; 023A16B8 50059305
	addeq    r0, r0, #1               ; 023A16BC 01008002
	streq    r0, [r3, #0x550]         ; 023A16C0 50058305
	ldrne    r0, [r3, #0x544]         ; 023A16C4 44059315
	addne    r0, r0, #1               ; 023A16C8 01008012
	strne    r0, [r3, #0x544]         ; 023A16CC 44058315
	ldr      r0, [pc, #0xc]           ; 023A16D0 0c009fe5
	ldr      r0, [r0]                 ; 023A16D4 000090e5
	add      r0, r0, #0x400           ; 023A16D8 010b80e2
	strh     r1, [r0, #0x54]          ; 023A16DC b415c0e1
	bx       lr                       ; 023A16E0 1eff2fe1
	.word    0x0380FFF4          ; 023A16E4

