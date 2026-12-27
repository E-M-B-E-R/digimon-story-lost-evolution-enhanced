; format/format_0203FE44.s  0x0203FE44-0x02041C9C  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


GamespySub_0203FE44::
; References strings: "gpiProcessOperation was passed an operat"
; Contains a loop
; arm at 0x0203FE44, 0x98 bytes, class: format
; calls: GamespySub_0203CAB8, GamespySub_02041690, GamespySub_020418F4, GamespySub_0203D8DC, GamespySub_020444B4, GamespySub_020445C4, Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0203FE44 38402de9
	mov      r5, r1                   ; 0203FE48 0150a0e1
	ldr      ip, [r5]                 ; 0203FE4C 00c095e5
	mov      r4, #0                   ; 0203FE50 0040a0e3
	cmp      ip, #6                   ; 0203FE54 06005ce3
	addls    pc, pc, ip, lsl #2       ; 0203FE58 0cf18f90
	b        .loc_0203FEB0            ; 0203FE5C 130000ea
.loc_0203FE60:
	b        .loc_0203FE7C            ; 0203FE60 050000ea
.loc_0203FE64:
	b        .loc_0203FE88            ; 0203FE64 070000ea
.loc_0203FE68:
	b        .loc_0203FE98            ; 0203FE68 0a0000ea
.loc_0203FE6C:
	b        .loc_0203FEB0            ; 0203FE6C 0f0000ea
.loc_0203FE70:
	b        .loc_0203FEA0            ; 0203FE70 0a0000ea
.loc_0203FE74:
	b        .loc_0203FE90            ; 0203FE74 050000ea
.loc_0203FE78:
	b        .loc_0203FEA8            ; 0203FE78 0a0000ea
.loc_0203FE7C:
	bl       GamespySub_0203CAB8      ; 0203FE7C 0df3ffeb
.loc_0203FE80:
	mov      r4, r0                   ; 0203FE80 0040a0e1
	b        .loc_0203FEC8            ; 0203FE84 0f0000ea
.loc_0203FE88:
	bl       GamespySub_02041690      ; 0203FE88 000600eb
	b        .loc_0203FE80            ; 0203FE8C fbffffea
.loc_0203FE90:
	bl       GamespySub_020418F4      ; 0203FE90 970600eb
	b        .loc_0203FE80            ; 0203FE94 f9ffffea
.loc_0203FE98:
	bl       GamespySub_0203D8DC      ; 0203FE98 8ff6ffeb
	b        .loc_0203FE80            ; 0203FE9C f7ffffea
.loc_0203FEA0:
	bl       GamespySub_020444B4      ; 0203FEA0 831100eb
	b        .loc_0203FE80            ; 0203FEA4 f5ffffea
.loc_0203FEA8:
	bl       GamespySub_020445C4      ; 0203FEA8 c51100eb
	b        .loc_0203FE80            ; 0203FEAC f3ffffea
.loc_0203FEB0:
	mov      r0, #1                   ; 0203FEB0 0100a0e3
	; string "gpiProcessOperation was passed an operation with"
	ldr      r3, [pc, #0x1c]          ; 0203FEB4 1c309fe5
	mov      r2, r0                   ; 0203FEB8 0020a0e1
	mov      r1, #4                   ; 0203FEBC 0410a0e3
	str      ip, [sp]                 ; 0203FEC0 00c08de5
	bl       Sub_02035E3C             ; 0203FEC4 dcd7ffeb
.loc_0203FEC8:
	cmp      r4, #0                   ; 0203FEC8 000054e3
	strne    r4, [r5, #0x1c]          ; 0203FECC 1c408515
	mov      r0, r4                   ; 0203FED0 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0203FED4 3880bde8
	; ptr to string "gpiProcessOperation was passed an operation with"
	.word    0x0214D748          ; 0203FED8


Format_0203FEDC::
; References strings: "Got the peer signature for profileid: %d" | "Error connecting to a peer." | "\auth\"
; Contains a loop
; arm at 0x0203FEDC, 0x32C bytes, class: format
; calls: Sub_02035E3C, Sub_02040D74, UdpEngine_02036F94, Sub_020418B8, Sub_02044AEC, TextDrawCstr, Sub_0203B0CC, Sub_02035FE4 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0203FEDC f8412de9
	sub      sp, sp, #0x14            ; 0203FEE0 14d04de2
	mov      r8, r0                   ; 0203FEE4 0080a0e1
	ldr      r5, [r8]                 ; 0203FEE8 005098e5
	movs     r7, r1                   ; 0203FEEC 0170b0e1
	mov      r4, #0                   ; 0203FEF0 0040a0e3
	addeq    sp, sp, #0x14            ; 0203FEF4 14d08d02
	mov      r1, r4                   ; 0203FEF8 0410a0e1
	moveq    r0, #3                   ; 0203FEFC 0300a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0203FF00 f881bd08
	ldr      r0, [r7]                 ; 0203FF04 000097e5
	cmp      r0, #0x6a                ; 0203FF08 6a0050e3
	cmpne    r0, #0x64                ; 0203FF0C 64005013
	addeq    sp, sp, #0x14            ; 0203FF10 14d08d02
	moveq    r0, #3                   ; 0203FF14 0300a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0203FF18 f881bd08
	sub      r0, r0, #0x65            ; 0203FF1C 650040e2
	cmp      r0, #3                   ; 0203FF20 030050e3
	addls    pc, pc, r0, lsl #2       ; 0203FF24 00f18f90
	b        .loc_0204018C            ; 0203FF28 970000ea
.loc_0203FF2C:
	b        .loc_0204018C            ; 0203FF2C 960000ea
.loc_0203FF30:
	b        .loc_0203FF3C            ; 0203FF30 010000ea
.loc_0203FF34:
	b        .loc_0203FF74            ; 0203FF34 0e0000ea
.loc_0203FF38:
	b        .loc_020400C8            ; 0203FF38 620000ea
.loc_0203FF3C:
	ldr      r4, [r7, #0x10]          ; 0203FF3C 104097e5
	; string "Got the peer signature for profileid: %d\n"
	ldr      r3, [pc, #0x294]         ; 0203FF40 94329fe5
	mov      r0, #1                   ; 0203FF44 0100a0e3
	mov      r1, #3                   ; 0203FF48 0310a0e3
	mov      r2, #0x1f                ; 0203FF4C 1f20a0e3
	str      r4, [sp]                 ; 0203FF50 00408de5
	bl       Sub_02035E3C             ; 0203FF54 b8d7ffeb
	mov      r0, r8                   ; 0203FF58 0800a0e1
	mov      r1, r7                   ; 0203FF5C 0710a0e1
	bl       Sub_02040D74             ; 0203FF60 830300eb
	cmp      r0, #0                   ; 0203FF64 000050e3
	beq      .loc_0204018C            ; 0203FF68 8700000a
	add      sp, sp, #0x14            ; 0203FF6C 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0203FF70 f881bde8
.loc_0203FF74:
	ldrh     r1, [r7, #0xc]           ; 0203FF74 bc10d7e1
	ldr      r0, [r7, #8]             ; 0203FF78 080097e5
	add      r2, sp, #8               ; 0203FF7C 08208de2
	bl       UdpEngine_02036F94       ; 0203FF80 03dcffeb
	ldr      r0, [sp, #8]             ; 0203FF84 08009de5
	cmp      r0, #1                   ; 0203FF88 010050e3
	bne      .loc_0204018C            ; 0203FF8C 7e00001a
	ldr      r1, [r7, #0x10]          ; 0203FF90 101097e5
	add      r2, sp, #0xc             ; 0203FF94 0c208de2
	mov      r0, r8                   ; 0203FF98 0800a0e1
	mov      r6, #1                   ; 0203FF9C 0160a0e3
	bl       Sub_020418B8             ; 0203FFA0 440600eb
	cmp      r0, #0                   ; 0203FFA4 000050e3
	bne      .loc_0203FFC4            ; 0203FFA8 0500001a
	; string "Error connecting to a peer."
	ldr      r1, [pc, #0x22c]         ; 0203FFAC 2c129fe5
	mov      r0, r8                   ; 0203FFB0 0800a0e1
	bl       Sub_02044AEC             ; 0203FFB4 cc1200eb
	add      sp, sp, #0x14            ; 0203FFB8 14d08de2
	mov      r0, #3                   ; 0203FFBC 0300a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0203FFC0 f881bde8
.loc_0203FFC4:
	; string "\auth\"
	ldr      r2, [pc, #0x218]         ; 0203FFC4 18229fe5
	mov      r0, r8                   ; 0203FFC8 0800a0e1
	add      r1, r7, #0x2c            ; 0203FFCC 2c1087e2
	bl       TextDrawCstr             ; 0203FFD0 31ecffeb
	; string "\pid\"
	ldr      r2, [pc, #0x20c]         ; 0203FFD4 0c229fe5
	mov      r0, r8                   ; 0203FFD8 0800a0e1
	add      r1, r7, #0x2c            ; 0203FFDC 2c1087e2
	bl       TextDrawCstr             ; 0203FFE0 2decffeb
	ldr      r2, [r5, #0x1a0]         ; 0203FFE4 a02195e5
	mov      r0, r8                   ; 0203FFE8 0800a0e1
	add      r1, r7, #0x2c            ; 0203FFEC 2c1087e2
	bl       Sub_0203B0CC             ; 0203FFF0 35ecffeb
	; string "\nick\"
	ldr      r2, [pc, #0x1f0]         ; 0203FFF4 f0219fe5
	mov      r0, r8                   ; 0203FFF8 0800a0e1
	add      r1, r7, #0x2c            ; 0203FFFC 2c1087e2
	bl       TextDrawCstr             ; 02040000 25ecffeb
	mov      r0, r8                   ; 02040004 0800a0e1
	add      r1, r7, #0x2c            ; 02040008 2c1087e2
	add      r2, r5, #0x110           ; 0204000C 112e85e2
	bl       TextDrawCstr             ; 02040010 21ecffeb
	; string "\sig\"
	ldr      r2, [pc, #0x1d4]         ; 02040014 d4219fe5
	mov      r0, r8                   ; 02040018 0800a0e1
	add      r1, r7, #0x2c            ; 0204001C 2c1087e2
	bl       TextDrawCstr             ; 02040020 1decffeb
	ldr      r2, [sp, #0xc]           ; 02040024 0c209de5
	mov      r0, r8                   ; 02040028 0800a0e1
	ldr      r2, [r2, #0x1c]          ; 0204002C 1c2092e5
	add      r1, r7, #0x2c            ; 02040030 2c1087e2
	bl       TextDrawCstr             ; 02040034 18ecffeb
	; string "\final\"
	ldr      r2, [pc, #0x1b4]         ; 02040038 b4219fe5
	mov      r0, r8                   ; 0204003C 0800a0e1
	add      r1, r7, #0x2c            ; 02040040 2c1087e2
	bl       TextDrawCstr             ; 02040044 14ecffeb
	ldr      r1, [r5, #0x5d4]         ; 02040048 d41595e5
	cmp      r1, #0                   ; 0204004C 000051e3
	beq      .loc_02040084            ; 02040050 0b00000a
	ldr      r2, [r7, #0x10]          ; 02040054 102097e5
.loc_02040058:
	ldr      r0, [r1, #0x10]          ; 02040058 100091e5
	cmp      r0, r2                   ; 0204005C 020050e1
	bne      .loc_02040078            ; 02040060 0400001a
	cmp      r1, r7                   ; 02040064 070051e1
	beq      .loc_02040078            ; 02040068 0200000a
	ldr      r0, [r1]                 ; 0204006C 000091e5
	cmp      r0, #0x67                ; 02040070 670050e3
	movle    r6, r4                   ; 02040074 0460a0d1
.loc_02040078:
	ldr      r1, [r1, #0x4c]          ; 02040078 4c1091e5
	cmp      r1, #0                   ; 0204007C 000051e3
	bne      .loc_02040058            ; 02040080 f4ffff1a
.loc_02040084:
	cmp      r6, #0                   ; 02040084 000056e3
	beq      .loc_020400BC            ; 02040088 0b00000a
	ldr      r0, [sp, #0xc]           ; 0204008C 0c009de5
	ldr      r0, [r0, #0x1c]          ; 02040090 1c0090e5
	bl       Sub_02035FE4             ; 02040094 d2d7ffeb
	ldr      r0, [sp, #0xc]           ; 02040098 0c009de5
	str      r4, [r0, #0x1c]          ; 0204009C 1c4080e5
	ldr      r0, [sp, #0xc]           ; 020400A0 0c009de5
	bl       Sub_02041C5C             ; 020400A4 ec0600eb
	cmp      r0, #0                   ; 020400A8 000050e3
	beq      .loc_020400BC            ; 020400AC 0200000a
	ldr      r1, [sp, #0xc]           ; 020400B0 0c109de5
	mov      r0, r8                   ; 020400B4 0800a0e1
	bl       Sub_02041A40             ; 020400B8 600600eb
.loc_020400BC:
	mov      r0, #0x68                ; 020400BC 6800a0e3
	str      r0, [r7]                 ; 020400C0 000087e5
	b        .loc_0204018C            ; 020400C4 300000ea
.loc_020400C8:
	ldr      r0, [r7, #0x1c]          ; 020400C8 1c0097e5
	cmp      r0, #0                   ; 020400CC 000050e3
	beq      .loc_020400E0            ; 020400D0 0200000a
	; string "\final\"
	ldr      r1, [pc, #0x118]         ; 020400D4 18119fe5
	bl       Memcpy_0201ECDC          ; 020400D8 ff7affeb
	mov      r1, r0                   ; 020400DC 0010a0e1
.loc_020400E0:
	cmp      r1, #0                   ; 020400E0 000051e3
	beq      .loc_0204018C            ; 020400E4 2800000a
	strb     r4, [r1]                 ; 020400E8 0040c1e5
	ldr      r5, [r7, #0x1c]          ; 020400EC 1c5097e5
	; string "\anack\"
	ldr      r1, [pc, #0x100]         ; 020400F0 00119fe5
	mov      r0, r5                   ; 020400F4 0500a0e1
	mov      r2, #7                   ; 020400F8 0720a0e3
	bl       Strlen_0201EC70          ; 020400FC db7affeb
	cmp      r0, #0                   ; 02040100 000050e3
	bne      .loc_02040150            ; 02040104 1100001a
	ldr      r0, [r7, #0x18]          ; 02040108 180097e5
	add      r0, r0, #1               ; 0204010C 010080e2
	str      r0, [r7, #0x18]          ; 02040110 180087e5
	cmp      r0, #1                   ; 02040114 010050e3
	ble      .loc_02040134            ; 02040118 050000da
	; string "Error getting buddy authorization."
	ldr      r1, [pc, #0xd8]          ; 0204011C d8109fe5
	mov      r0, r8                   ; 02040120 0800a0e1
	bl       Sub_02044AEC             ; 02040124 701200eb
	add      sp, sp, #0x14            ; 02040128 14d08de2
	mov      r0, #3                   ; 0204012C 0300a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02040130 f881bde8
.loc_02040134:
	mov      r0, r8                   ; 02040134 0800a0e1
	mov      r1, r7                   ; 02040138 0710a0e1
	bl       Sub_02040D0C             ; 0204013C f20200eb
	cmp      r0, #0                   ; 02040140 000050e3
	beq      .loc_02040180            ; 02040144 0d00000a
	add      sp, sp, #0x14            ; 02040148 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0204014C f881bde8
.loc_02040150:
	; string "\aack\"
	ldr      r1, [pc, #0xa8]          ; 02040150 a8109fe5
	mov      r0, r5                   ; 02040154 0500a0e1
	mov      r2, #6                   ; 02040158 0620a0e3
	bl       Strlen_0201EC70          ; 0204015C c37affeb
	cmp      r0, #0                   ; 02040160 000050e3
	beq      .loc_02040180            ; 02040164 0500000a
	; string "Error parsing buddy message."
	ldr      r1, [pc, #0x94]          ; 02040168 94109fe5
	mov      r0, r8                   ; 0204016C 0800a0e1
	bl       Sub_02044AEC             ; 02040170 5d1200eb
	add      sp, sp, #0x14            ; 02040174 14d08de2
	mov      r0, #3                   ; 02040178 0300a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0204017C f881bde8
.loc_02040180:
	mov      r0, #0x69                ; 02040180 6900a0e3
	str      r0, [r7]                 ; 02040184 000087e5
	str      r4, [r7, #0x24]          ; 02040188 244087e5
.loc_0204018C:
	ldr      r0, [r7, #0x34]          ; 0204018C 340097e5
	cmp      r0, #0                   ; 02040190 000050e3
	ble      .loc_020401D0            ; 02040194 0d0000da
	add      r1, sp, #0x10            ; 02040198 10108de2
	mov      r0, #1                   ; 0204019C 0100a0e3
	str      r1, [sp]                 ; 020401A0 00108de5
	str      r0, [sp, #4]             ; 020401A4 04008de5
	ldrh     r2, [r7, #0xc]           ; 020401A8 bc20d7e1
	ldr      r1, [r7, #8]             ; 020401AC 081097e5
	mov      r0, r8                   ; 020401B0 0800a0e1
	add      r3, r7, #0x2c            ; 020401B4 2c3087e2
	bl       WifiNet_0203B6AC         ; 020401B8 3bedffeb
	ldr      r1, [sp, #0x10]          ; 020401BC 10109de5
	cmp      r1, #0                   ; 020401C0 000051e3
	cmpeq    r0, #0                   ; 020401C4 00005003
	movne    r0, #0x6a                ; 020401C8 6a00a013
	strne    r0, [r7]                 ; 020401CC 00008715
.loc_020401D0:
	mov      r0, #0                   ; 020401D0 0000a0e3
	add      sp, sp, #0x14            ; 020401D4 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020401D8 f881bde8
	; ptr to string "Got the peer signature for profileid: %d\n"
	.word    0x0214D790          ; 020401DC
	; ptr to string "Error connecting to a peer."
	.word    0x0214D7BC          ; 020401E0
	; ptr to string "\auth\"
	.word    0x0214D7D8          ; 020401E4
	; ptr to string "\pid\"
	.word    0x0214D7E0          ; 020401E8
	; ptr to string "\nick\"
	.word    0x0214D7E8          ; 020401EC
	; ptr to string "\sig\"
	.word    0x0214D7F0          ; 020401F0
	; ptr to string "\final\"
	.word    0x0214D7F8          ; 020401F4
	; ptr to string "\anack\"
	.word    0x0214D800          ; 020401F8
	; ptr to string "Error getting buddy authorization."
	.word    0x0214D808          ; 020401FC
	; ptr to string "\aack\"
	.word    0x0214D82C          ; 02040200
	; ptr to string "Error parsing buddy message."
	.word    0x0214D834          ; 02040204


Gamespy_02040208::
; References strings: "\final\" | "\auth\" | "\pid\"
; arm at 0x02040208, 0x240 bytes, class: format
; calls: UdpEngine_02036F94, Memcpy_0201ECDC, Strlen_0201EC70, Sub_020447D0, Sub_020201C0, Sub_02004F4C, Strlen, GamespySub_02035298 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02040208 f04f2de9
	sub      sp, sp, #0x184           ; 0204020C 61df4de2
	mov      r4, r1                   ; 02040210 0140a0e1
	ldr      r1, [r4]                 ; 02040214 001094e5
	mov      r5, r0                   ; 02040218 0050a0e1
	cmp      r1, #0x68                ; 0204021C 680051e3
	ldr      r6, [r5]                 ; 02040220 006095e5
	mov      r8, #0x6a                ; 02040224 6a80a0e3
	addne    sp, sp, #0x184           ; 02040228 61df8d12
	movne    r0, #3                   ; 0204022C 0300a013
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040230 f08fbd18
	ldrh     r1, [r4, #0xc]           ; 02040234 bc10d4e1
	ldr      r0, [r4, #8]             ; 02040238 080094e5
	add      r2, sp, #0xc             ; 0204023C 0c208de2
	bl       UdpEngine_02036F94       ; 02040240 53dbffeb
	ldr      r0, [sp, #0xc]           ; 02040244 0c009de5
	cmp      r0, #3                   ; 02040248 030050e3
	addeq    sp, sp, #0x184           ; 0204024C 61df8d02
	streq    r8, [r4]                 ; 02040250 00808405
	moveq    r0, #0                   ; 02040254 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040258 f08fbd08
	; string "\final\"
	ldr      sl, [pc, #0x1c4]         ; 0204025C c4a19fe5
	ldr      r0, [r4, #0x1c]          ; 02040260 1c0094e5
	mov      r1, sl                   ; 02040264 0a10a0e1
	bl       Memcpy_0201ECDC          ; 02040268 9b7affeb
	cmp      r0, #0                   ; 0204026C 000050e3
	beq      .loc_0204041C            ; 02040270 6900000a
	mov      sb, #0                   ; 02040274 0090a0e3
	strb     sb, [r0]                 ; 02040278 0090c0e5
	ldr      r7, [r4, #0x1c]          ; 0204027C 1c7094e5
	; string "\auth\"
	ldr      r1, [pc, #0x1a4]         ; 02040280 a4119fe5
	mov      r0, r7                   ; 02040284 0700a0e1
	mov      r2, #6                   ; 02040288 0620a0e3
	bl       Strlen_0201EC70          ; 0204028C 777affeb
	cmp      r0, #0                   ; 02040290 000050e3
	bne      .loc_02040408            ; 02040294 5b00001a
	add      r8, sp, #0x71            ; 02040298 71808de2
	; string "\pid\"
	ldr      r1, [pc, #0x18c]         ; 0204029C 8c119fe5
	mov      r0, r7                   ; 020402A0 0700a0e1
	mov      r2, r8                   ; 020402A4 0820a0e1
	mov      r3, #0x10                ; 020402A8 1030a0e3
	bl       Sub_020447D0             ; 020402AC 471100eb
	cmp      r0, #0                   ; 020402B0 000050e3
	moveq    r1, #0x6a                ; 020402B4 6a10a003
	addeq    sp, sp, #0x184           ; 020402B8 61df8d02
	moveq    r0, sb                   ; 020402BC 0900a001
	streq    r1, [r4]                 ; 020402C0 00108405
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020402C4 f08fbd08
	mov      r0, r8                   ; 020402C8 0800a0e1
	bl       Sub_020201C0             ; 020402CC bb7fffeb
	mov      r8, r0                   ; 020402D0 0080a0e1
	ldr      r0, [r4, #0x1c]          ; 020402D4 1c0094e5
	; string "\nick\"
	ldr      r1, [pc, #0x154]         ; 020402D8 54119fe5
	add      r2, sp, #0x52            ; 020402DC 52208de2
	mov      r3, #0x1f                ; 020402E0 1f30a0e3
	bl       Sub_020447D0             ; 020402E4 391100eb
	cmp      r0, #0                   ; 020402E8 000050e3
	moveq    r1, #0x6a                ; 020402EC 6a10a003
	addeq    sp, sp, #0x184           ; 020402F0 61df8d02
	moveq    r0, sb                   ; 020402F4 0900a001
	streq    r1, [r4]                 ; 020402F8 00108405
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020402FC f08fbd08
	add      fp, sp, #0x31            ; 02040300 31b08de2
	ldr      r0, [r4, #0x1c]          ; 02040304 1c0094e5
	; string "\sig\"
	ldr      r1, [pc, #0x128]         ; 02040308 28119fe5
	mov      r2, fp                   ; 0204030C 0b20a0e1
	mov      r3, #0x21                ; 02040310 2130a0e3
	bl       Sub_020447D0             ; 02040314 2d1100eb
	cmp      r0, #0                   ; 02040318 000050e3
	moveq    r1, #0x6a                ; 0204031C 6a10a003
	addeq    sp, sp, #0x184           ; 02040320 61df8d02
	moveq    r0, sb                   ; 02040324 0900a001
	streq    r1, [r4]                 ; 02040328 00108405
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204032C f08fbd08
	str      r8, [sp]                 ; 02040330 00808de5
	add      r7, sp, #0x81            ; 02040334 81708de2
	add      r2, r6, #0x77            ; 02040338 772086e2
	ldr      r3, [r6, #0x1a0]         ; 0204033C a03196e5
	; string "%s%d%d"
	ldr      r1, [pc, #0xf4]          ; 02040340 f4109fe5
	mov      r0, r7                   ; 02040344 0700a0e1
	add      r2, r2, #0x100           ; 02040348 012c82e2
	bl       Sub_02004F4C             ; 0204034C fe12ffeb
	mov      r0, r7                   ; 02040350 0700a0e1
	bl       Strlen                   ; 02040354 a779ffeb
	add      r6, sp, #0x10            ; 02040358 10608de2
	mov      r1, r0                   ; 0204035C 0010a0e1
	mov      r0, r7                   ; 02040360 0700a0e1
	mov      r2, r6                   ; 02040364 0620a0e1
	bl       GamespySub_02035298      ; 02040368 cad3ffeb
	mov      r0, fp                   ; 0204036C 0b00a0e1
	mov      r1, r6                   ; 02040370 0610a0e1
	bl       Sub_0201EB5C             ; 02040374 f879ffeb
	cmp      r0, #0                   ; 02040378 000050e3
	beq      .loc_020403D8            ; 0204037C 1500000a
	; string "\anack\"
	ldr      r2, [pc, #0xb8]          ; 02040380 b8209fe5
	mov      r0, r5                   ; 02040384 0500a0e1
	add      r1, r4, #0x2c            ; 02040388 2c1084e2
	bl       TextDrawCstr             ; 0204038C 42ebffeb
	mov      r0, r5                   ; 02040390 0500a0e1
	mov      r2, sl                   ; 02040394 0a20a0e1
	add      r1, r4, #0x2c            ; 02040398 2c1084e2
	bl       TextDrawCstr             ; 0204039C 3eebffeb
	add      r1, sp, #8               ; 020403A0 08108de2
	mov      r0, #1                   ; 020403A4 0100a0e3
	str      r1, [sp]                 ; 020403A8 00108de5
	str      r0, [sp, #4]             ; 020403AC 04008de5
	ldrh     r2, [r4, #0xc]           ; 020403B0 bc20d4e1
	ldr      r1, [r4, #8]             ; 020403B4 081094e5
	mov      r0, r5                   ; 020403B8 0500a0e1
	add      r3, r4, #0x2c            ; 020403BC 2c3084e2
	bl       WifiNet_0203B6AC         ; 020403C0 b9ecffeb
	mov      r1, #0x6a                ; 020403C4 6a10a0e3
	add      sp, sp, #0x184           ; 020403C8 61df8de2
	mov      r0, sb                   ; 020403CC 0900a0e1
	str      r1, [r4]                 ; 020403D0 001084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020403D4 f08fbde8
.loc_020403D8:
	; string "\aack\"
	ldr      r2, [pc, #0x64]          ; 020403D8 64209fe5
	mov      r0, r5                   ; 020403DC 0500a0e1
	add      r1, r4, #0x2c            ; 020403E0 2c1084e2
	bl       TextDrawCstr             ; 020403E4 2cebffeb
	mov      r0, r5                   ; 020403E8 0500a0e1
	mov      r2, sl                   ; 020403EC 0a20a0e1
	add      r1, r4, #0x2c            ; 020403F0 2c1084e2
	bl       TextDrawCstr             ; 020403F4 28ebffeb
	mov      r0, #0x69                ; 020403F8 6900a0e3
	str      r0, [r4]                 ; 020403FC 000084e5
	str      r8, [r4, #0x10]          ; 02040400 108084e5
	b        .loc_02040418            ; 02040404 030000ea
.loc_02040408:
	add      sp, sp, #0x184           ; 02040408 61df8de2
	mov      r0, sb                   ; 0204040C 0900a0e1
	str      r8, [r4]                 ; 02040410 008084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040414 f08fbde8
.loc_02040418:
	str      sb, [r4, #0x24]          ; 02040418 249084e5
.loc_0204041C:
	mov      r0, #0                   ; 0204041C 0000a0e3
	add      sp, sp, #0x184           ; 02040420 61df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040424 f08fbde8
	; ptr to string "\final\"
	.word    0x0214D7F8          ; 02040428
	; ptr to string "\auth\"
	.word    0x0214D7D8          ; 0204042C
	; ptr to string "\pid\"
	.word    0x0214D7E0          ; 02040430
	; ptr to string "\nick\"
	.word    0x0214D7E8          ; 02040434
	; ptr to string "\sig\"
	.word    0x0214D7F0          ; 02040438
	; ptr to string "%s%d%d"
	.word    0x0214D854          ; 0204043C
	; ptr to string "\anack\"
	.word    0x0214D800          ; 02040440
	; ptr to string "\aack\"
	.word    0x0214D82C          ; 02040444


WifiNet_02040448::
; Contains a loop
; arm at 0x02040448, 0xCC bytes, class: wifi_net
; calls: ArrayGetCount, ArrayGetElement, WifiNet_0203B6AC, Sub_02033D6C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02040448 f8412de9
	sub      sp, sp, #0xc             ; 0204044C 0cd04de2
	movs     r5, r1                   ; 02040450 0150b0e1
	mov      r6, r0                   ; 02040454 0060a0e1
	addeq    sp, sp, #0xc             ; 02040458 0cd08d02
	moveq    r0, #3                   ; 0204045C 0300a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02040460 f881bd08
	ldr      r0, [r5, #0x34]          ; 02040464 340095e5
	cmp      r0, #0                   ; 02040468 000050e3
	addne    sp, sp, #0xc             ; 0204046C 0cd08d12
	movne    r0, #0                   ; 02040470 0000a013
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02040474 f881bd18
	ldr      r0, [r5, #0x3c]          ; 02040478 3c0095e5
	bl       ArrayGetCount            ; 0204047C dbcdffeb
	cmp      r0, #0                   ; 02040480 000050e3
	beq      .loc_02040508            ; 02040484 1f00000a
	mov      r4, #0                   ; 02040488 0040a0e3
	add      r7, sp, #8               ; 0204048C 08708de2
.loc_02040490:
	ldr      r0, [r5, #0x3c]          ; 02040490 3c0095e5
	mov      r1, r4                   ; 02040494 0410a0e1
	bl       ArrayGetElement          ; 02040498 d6cdffeb
	mov      r8, r0                   ; 0204049C 0080a0e1
	str      r7, [sp]                 ; 020404A0 00708de5
	str      r4, [sp, #4]             ; 020404A4 04408de5
	ldrh     r2, [r5, #0xc]           ; 020404A8 bc20d5e1
	ldr      r1, [r5, #8]             ; 020404AC 081095e5
	mov      r0, r6                   ; 020404B0 0600a0e1
	mov      r3, r8                   ; 020404B4 0830a0e1
	bl       WifiNet_0203B6AC         ; 020404B8 7becffeb
	ldr      r1, [sp, #8]             ; 020404BC 08109de5
	cmp      r1, #0                   ; 020404C0 000051e3
	cmpeq    r0, #0                   ; 020404C4 00005003
	movne    r0, #0x6a                ; 020404C8 6a00a013
	strne    r0, [r5]                 ; 020404CC 00008515
	addne    sp, sp, #0xc             ; 020404D0 0cd08d12
	movne    r0, #0                   ; 020404D4 0000a013
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 020404D8 f881bd18
	ldr      r1, [r8, #0xc]           ; 020404DC 0c1098e5
	ldr      r0, [r8, #8]             ; 020404E0 080098e5
	cmp      r1, r0                   ; 020404E4 000051e1
	bne      .loc_02040508            ; 020404E8 0600001a
	ldr      r0, [r5, #0x3c]          ; 020404EC 3c0095e5
	mov      r1, r4                   ; 020404F0 0410a0e1
	bl       Sub_02033D6C             ; 020404F4 1cceffeb
	ldr      r0, [r5, #0x3c]          ; 020404F8 3c0095e5
	bl       ArrayGetCount            ; 020404FC bbcdffeb
	cmp      r0, #0                   ; 02040500 000050e3
	bne      .loc_02040490            ; 02040504 e1ffff1a
.loc_02040508:
	mov      r0, #0                   ; 02040508 0000a0e3
	add      sp, sp, #0xc             ; 0204050C 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02040510 f881bde8


Sub_02040514::
; References strings: "Out of memory."
; Contains a loop
; arm at 0x02040514, 0x370 bytes
; calls: WifiNet_0203B6AC, WifiNet_02040448, Timer_02035804, Sub_0203B814, Sub_02035FB4, Sub_02044AEC, Sub_02035838, Sub_0203BA2C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02040514 f04f2de9
	sub      sp, sp, #0x2c            ; 02040518 2cd04de2
	mov      r7, r0                   ; 0204051C 0070a0e1
	ldr      r5, [r7]                 ; 02040520 005097e5
	movs     r6, r1                   ; 02040524 0160b0e1
	mov      sb, #0                   ; 02040528 0090a0e3
	addeq    sp, sp, #0x2c            ; 0204052C 2cd08d02
	moveq    r0, #3                   ; 02040530 0300a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040534 f08fbd08
	ldr      r1, [r6, #0x34]          ; 02040538 341096e5
	cmp      r1, #0                   ; 0204053C 000051e3
	beq      .loc_02040584            ; 02040540 0f00000a
	add      r2, sp, #0x24            ; 02040544 24208de2
	mov      r1, #1                   ; 02040548 0110a0e3
	str      r2, [sp]                 ; 0204054C 00208de5
	str      r1, [sp, #4]             ; 02040550 04108de5
	ldrh     r2, [r6, #0xc]           ; 02040554 bc20d6e1
	ldr      r1, [r6, #8]             ; 02040558 081096e5
	add      r3, r6, #0x2c            ; 0204055C 2c3086e2
	bl       WifiNet_0203B6AC         ; 02040560 51ecffeb
	ldr      r1, [sp, #0x24]          ; 02040564 24109de5
	cmp      r1, #0                   ; 02040568 000051e3
	cmpeq    r0, #0                   ; 0204056C 00005003
	movne    r0, #0x6a                ; 02040570 6a00a013
	strne    r0, [r6]                 ; 02040574 00008615
	addne    sp, sp, #0x2c            ; 02040578 2cd08d12
	movne    r0, #0                   ; 0204057C 0000a013
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040580 f08fbd18
.loc_02040584:
	ldr      r0, [r6, #0x34]          ; 02040584 340096e5
	cmp      r0, #0                   ; 02040588 000050e3
	bne      .loc_020405BC            ; 0204058C 0a00001a
	mov      r0, r7                   ; 02040590 0700a0e1
	mov      r1, r6                   ; 02040594 0610a0e1
	bl       WifiNet_02040448         ; 02040598 aaffffeb
	cmp      r0, #0                   ; 0204059C 000050e3
	addne    sp, sp, #0x2c            ; 020405A0 2cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020405A4 f08fbd18
	ldr      r0, [r6]                 ; 020405A8 000096e5
	cmp      r0, #0x6a                ; 020405AC 6a0050e3
	addeq    sp, sp, #0x2c            ; 020405B0 2cd08d02
	moveq    r0, #0                   ; 020405B4 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020405B8 f08fbd08
.loc_020405BC:
	ldr      r0, [r6, #0x24]          ; 020405BC 240096e5
	cmp      r0, #0                   ; 020405C0 000050e3
	ble      .loc_020405DC            ; 020405C4 040000da
	mov      r0, #0                   ; 020405C8 0000a0e3
	bl       Timer_02035804           ; 020405CC 8cd4ffeb
	add      r0, r0, #0x710           ; 020405D0 710e80e2
	add      r0, r0, #0x2000          ; 020405D4 020a80e2
	str      r0, [r6, #0x14]          ; 020405D8 140086e5
.loc_020405DC:
	mov      fp, #2                   ; 020405DC 02b0a0e3
	add      sl, sp, #0x1c            ; 020405E0 1ca08de2
	add      r4, sp, #0x10            ; 020405E4 10408de2
.loc_020405E8:
	mov      r0, r7                   ; 020405E8 0700a0e1
	add      r1, r6, #0x1c            ; 020405EC 1c1086e2
	add      r2, sp, #0x18            ; 020405F0 18208de2
	add      r3, sp, #0x14            ; 020405F4 14308de2
	str      r4, [sp]                 ; 020405F8 00408de5
	bl       Sub_0203B814             ; 020405FC 84ecffeb
	cmp      r0, #0                   ; 02040600 000050e3
	addne    sp, sp, #0x2c            ; 02040604 2cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040608 f08fbd18
	ldr      r2, [sp, #0x18]          ; 0204060C 18209de5
	cmp      r2, #0                   ; 02040610 000052e3
	beq      .loc_02040844            ; 02040614 8a00000a
	ldr      r1, [sp, #0x14]          ; 02040618 14109de5
	cmp      r1, #0x69                ; 0204061C 690051e3
	bgt      .loc_02040668            ; 02040620 100000ca
	cmp      r1, #0x68                ; 02040624 680051e3
	blt      .loc_0204063C            ; 02040628 030000ba
	beq      .loc_020407E0            ; 0204062C 6b00000a
	cmp      r1, #0x69                ; 02040630 690051e3
	beq      .loc_020407FC            ; 02040634 7000000a
	b        .loc_02040838            ; 02040638 7e0000ea
.loc_0204063C:
	cmp      r1, #5                   ; 0204063C 050051e3
	bgt      .loc_0204065C            ; 02040640 050000ca
	cmp      r1, #1                   ; 02040644 010051e3
	blt      .loc_02040838            ; 02040648 7a0000ba
	beq      .loc_020406AC            ; 0204064C 1600000a
	cmp      r1, #5                   ; 02040650 050051e3
	beq      .loc_02040730            ; 02040654 3500000a
	b        .loc_02040838            ; 02040658 760000ea
.loc_0204065C:
	cmp      r1, #0x66                ; 0204065C 660051e3
	beq      .loc_020407C0            ; 02040660 5600000a
	b        .loc_02040838            ; 02040664 730000ea
.loc_02040668:
	cmp      r1, #0xc9                ; 02040668 c90051e3
	bgt      .loc_02040680            ; 0204066C 030000ca
	bge      .loc_02040818            ; 02040670 680000aa
	cmp      r1, #0xc8                ; 02040674 c80051e3
	beq      .loc_02040818            ; 02040678 6600000a
	b        .loc_02040838            ; 0204067C 6d0000ea
.loc_02040680:
	sub      r0, r1, #0xca            ; 02040680 ca0041e2
	cmp      r0, #6                   ; 02040684 060050e3
	addls    pc, pc, r0, lsl #2       ; 02040688 00f18f90
	b        .loc_02040838            ; 0204068C 690000ea
.loc_02040690:
	b        .loc_02040818            ; 02040690 600000ea
.loc_02040694:
	b        .loc_02040818            ; 02040694 5f0000ea
.loc_02040698:
	b        .loc_02040818            ; 02040698 5e0000ea
.loc_0204069C:
	b        .loc_02040818            ; 0204069C 5d0000ea
.loc_020406A0:
	b        .loc_02040818            ; 020406A0 5c0000ea
.loc_020406A4:
	b        .loc_02040818            ; 020406A4 5b0000ea
.loc_020406A8:
	b        .loc_02040818            ; 020406A8 5a0000ea
.loc_020406AC:
	ldr      r1, [r5, #0x1c0]         ; 020406AC c01195e5
	ldr      r0, [r5, #0x1c4]         ; 020406B0 c40195e5
	str      r1, [sp, #0x1c]          ; 020406B4 1c108de5
	str      r0, [sp, #0x20]          ; 020406B8 20008de5
	cmp      r1, #0                   ; 020406BC 000051e3
	beq      .loc_02040838            ; 020406C0 5c00000a
	mov      r0, #0xc                 ; 020406C4 0c00a0e3
	bl       Sub_02035FB4             ; 020406C8 39d6ffeb
	movs     r8, r0                   ; 020406CC 0080b0e1
	bne      .loc_020406EC            ; 020406D0 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x1a0]         ; 020406D4 a0119fe5
	mov      r0, r7                   ; 020406D8 0700a0e1
	bl       Sub_02044AEC             ; 020406DC 021100eb
	add      sp, sp, #0x2c            ; 020406E0 2cd08de2
	mov      r0, #1                   ; 020406E4 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020406E8 f08fbde8
.loc_020406EC:
	ldr      r0, [r6, #0x10]          ; 020406EC 100096e5
	str      r0, [r8]                 ; 020406F0 000088e5
	ldr      r0, [sp, #0x18]          ; 020406F4 18009de5
	bl       Sub_02035838             ; 020406F8 4ed4ffeb
	str      r0, [r8, #8]             ; 020406FC 080088e5
	mov      r0, sb                   ; 02040700 0900a0e1
	bl       Timer_02035804           ; 02040704 3ed4ffeb
	str      r0, [r8, #4]             ; 02040708 040088e5
	mov      r3, r8                   ; 0204070C 0830a0e1
	mov      r0, r7                   ; 02040710 0700a0e1
	stm      sp, {sb, fp}             ; 02040714 000a8de8
	ldm      sl, {r1, r2}             ; 02040718 06009ae8
	bl       Sub_0203BA2C             ; 0204071C c2ecffeb
	cmp      r0, #0                   ; 02040720 000050e3
	beq      .loc_02040838            ; 02040724 4300000a
	add      sp, sp, #0x2c            ; 02040728 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204072C f08fbde8
.loc_02040730:
	ldr      r1, [r5, #0x1c8]         ; 02040730 c81195e5
	ldr      r0, [r5, #0x1cc]         ; 02040734 cc0195e5
	str      r1, [sp, #8]             ; 02040738 08108de5
	str      r0, [sp, #0xc]           ; 0204073C 0c008de5
	cmp      r1, #0                   ; 02040740 000051e3
	beq      .loc_02040838            ; 02040744 3b00000a
	mov      r0, #0xc                 ; 02040748 0c00a0e3
	bl       Sub_02035FB4             ; 0204074C 18d6ffeb
	movs     r8, r0                   ; 02040750 0080b0e1
	bne      .loc_02040770            ; 02040754 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x11c]         ; 02040758 1c119fe5
	mov      r0, r7                   ; 0204075C 0700a0e1
	bl       Sub_02044AEC             ; 02040760 e11000eb
	add      sp, sp, #0x2c            ; 02040764 2cd08de2
	mov      r0, #1                   ; 02040768 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204076C f08fbde8
.loc_02040770:
	ldr      r0, [r6, #0x10]          ; 02040770 100096e5
	str      r0, [r8]                 ; 02040774 000088e5
	ldr      r0, [sp, #0x18]          ; 02040778 18009de5
	bl       Sub_02035838             ; 0204077C 2dd4ffeb
	str      r0, [r8, #8]             ; 02040780 080088e5
	mov      r0, sb                   ; 02040784 0900a0e1
	bl       Timer_02035804           ; 02040788 1dd4ffeb
	str      r0, [r8, #4]             ; 0204078C 040088e5
	add      r1, sp, #8               ; 02040790 08108de2
	str      sb, [sp]                 ; 02040794 00908de5
	mov      r0, #2                   ; 02040798 0200a0e3
	str      r0, [sp, #4]             ; 0204079C 04008de5
	mov      r3, r8                   ; 020407A0 0830a0e1
	mov      r0, r7                   ; 020407A4 0700a0e1
	ldm      r1, {r1, r2}             ; 020407A8 060091e8
	bl       Sub_0203BA2C             ; 020407AC 9eecffeb
	cmp      r0, #0                   ; 020407B0 000050e3
	beq      .loc_02040838            ; 020407B4 1f00000a
	add      sp, sp, #0x2c            ; 020407B8 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020407BC f08fbde8
.loc_020407C0:
	str      sb, [sp]                 ; 020407C0 00908de5
	str      sb, [sp, #4]             ; 020407C4 04908de5
	ldr      r1, [r6, #0x10]          ; 020407C8 101096e5
	; ptr 0x0214D86C
	ldr      r3, [pc, #0xac]          ; 020407CC ac309fe5
	mov      r0, r7                   ; 020407D0 0700a0e1
	mov      r2, #0x67                ; 020407D4 6720a0e3
	bl       Sub_0203A5F8             ; 020407D8 86e7ffeb
	b        .loc_02040838            ; 020407DC 150000ea
.loc_020407E0:
	mov      r0, r7                   ; 020407E0 0700a0e1
	mov      r1, r6                   ; 020407E4 0610a0e1
	bl       Format_0203A764          ; 020407E8 dde7ffeb
	cmp      r0, #0                   ; 020407EC 000050e3
	beq      .loc_02040838            ; 020407F0 1000000a
	add      sp, sp, #0x2c            ; 020407F4 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020407F8 f08fbde8
.loc_020407FC:
	mov      r0, r7                   ; 020407FC 0700a0e1
	mov      r1, r6                   ; 02040800 0610a0e1
	bl       Sub_0203A7F8             ; 02040804 fbe7ffeb
	cmp      r0, #0                   ; 02040808 000050e3
	beq      .loc_02040838            ; 0204080C 0900000a
	add      sp, sp, #0x2c            ; 02040810 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040814 f08fbde8
.loc_02040818:
	str      r2, [sp]                 ; 02040818 00208de5
	mov      r2, r1                   ; 0204081C 0120a0e1
	ldr      r1, [sp, #0x10]          ; 02040820 10109de5
	mov      r0, r7                   ; 02040824 0700a0e1
	str      r1, [sp, #4]             ; 02040828 04108de5
	mov      r1, r6                   ; 0204082C 0610a0e1
	ldr      r3, [r6, #0x1c]          ; 02040830 1c3096e5
	bl       Format_02044428          ; 02040834 fb0e00eb
.loc_02040838:
	mov      r0, r7                   ; 02040838 0700a0e1
	add      r1, r6, #0x1c            ; 0204083C 1c1086e2
	bl       Sub_0203B958             ; 02040840 44ecffeb
.loc_02040844:
	ldr      r0, [sp, #0x18]          ; 02040844 18009de5
	cmp      r0, #0                   ; 02040848 000050e3
	bne      .loc_020405E8            ; 0204084C 65ffff1a
	ldrh     r1, [r6, #0xc]           ; 02040850 bc10d6e1
	ldr      r0, [r6, #8]             ; 02040854 080096e5
	add      r2, sp, #0x28            ; 02040858 28208de2
	bl       UdpEngine_02036F94       ; 0204085C ccd9ffeb
	ldr      r0, [sp, #0x28]          ; 02040860 28009de5
	cmp      r0, #3                   ; 02040864 030050e3
	moveq    r0, #0x6a                ; 02040868 6a00a003
	streq    r0, [r6]                 ; 0204086C 00008605
	mov      r0, #0                   ; 02040870 0000a0e3
	add      sp, sp, #0x2c            ; 02040874 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040878 f08fbde8
	; ptr to string "Out of memory."
	.word    0x0214D85C          ; 0204087C
	.word    0x0214D86C          ; 02040880


Sub_02040884::
; References strings: "Peer operation timed out"
; Contains a loop
; arm at 0x02040884, 0xF0 bytes
; calls: Timer_020358B4, Sub_02035FB4, Sub_0203BA2C, Sub_02035E3C, Sub_0204142C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02040884 f84f2de9
	sub      sp, sp, #0x10            ; 02040888 10d04de2
	movs     sb, r1                   ; 0204088C 0190b0e1
	ldr      r8, [sb, #0x44]          ; 02040890 448099e5
	mov      sl, r0                   ; 02040894 00a0a0e1
	addeq    sp, sp, #0x10            ; 02040898 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204089C f88fbd08
	mov      r7, #0x10                ; 020408A0 1070a0e3
	mov      r6, #0                   ; 020408A4 0060a0e3
	add      r5, sp, #8               ; 020408A8 08508de2
	mov      r4, #1                   ; 020408AC 0140a0e3
	mov      fp, #4                   ; 020408B0 04b0a0e3
	b        .loc_02040950            ; 020408B4 250000ea
.loc_020408B8:
	ldr      r0, [r8]                 ; 020408B8 000098e5
	cmp      r0, #2                   ; 020408BC 020050e3
	beq      .loc_0204094C            ; 020408C0 2100000a
	bl       Timer_020358B4           ; 020408C4 fad3ffeb
	ldr      r1, [r8, #0x14]          ; 020408C8 141098e5
	cmp      r0, r1                   ; 020408CC 010050e1
	bls      .loc_0204094C            ; 020408D0 1d00009a
	ldr      r0, [r8, #8]             ; 020408D4 080098e5
	cmp      r0, #0                   ; 020408D8 000050e3
	beq      .loc_0204094C            ; 020408DC 1a00000a
	ldr      r0, [r8, #0x10]          ; 020408E0 100098e5
	cmp      r0, #0x68                ; 020408E4 680050e3
	bne      .loc_0204092C            ; 020408E8 0f00001a
	mov      r0, r7                   ; 020408EC 0700a0e1
	bl       Sub_02035FB4             ; 020408F0 afd5ffeb
	mov      r3, r0                   ; 020408F4 0030a0e1
	ldmib    r8, {r0, r1}             ; 020408F8 030098e9
	str      r6, [r3, #4]             ; 020408FC 046083e5
	str      r6, [r3, #0xc]           ; 02040900 0c6083e5
	str      r0, [sp, #0xc]           ; 02040904 0c008de5
	str      r6, [r3, #8]             ; 02040908 086083e5
	str      r1, [sp, #8]             ; 0204090C 08108de5
	ldr      r1, [sb, #0x10]          ; 02040910 101099e5
	mov      r0, sl                   ; 02040914 0a00a0e1
	str      r1, [r3]                 ; 02040918 001083e5
	str      r6, [sp]                 ; 0204091C 00608de5
	str      r6, [sp, #4]             ; 02040920 04608de5
	ldm      r5, {r1, r2}             ; 02040924 060095e8
	bl       Sub_0203BA2C             ; 02040928 3fecffeb
.loc_0204092C:
	; string "Peer operation timed out"
	ldr      r3, [pc, #0x3c]          ; 0204092C 3c309fe5
	mov      r0, r4                   ; 02040930 0400a0e1
	mov      r1, fp                   ; 02040934 0b10a0e1
	mov      r2, #8                   ; 02040938 0820a0e3
	bl       Sub_02035E3C             ; 0204093C 3ed5ffeb
	mov      r0, sb                   ; 02040940 0900a0e1
	mov      r1, r8                   ; 02040944 0810a0e1
	bl       Sub_0204142C             ; 02040948 b70200eb
.loc_0204094C:
	ldr      r8, [r8, #0xc]           ; 0204094C 0c8098e5
.loc_02040950:
	cmp      r8, #0                   ; 02040950 000058e3
	addeq    sp, sp, #0x10            ; 02040954 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040958 f88fbd08
	ldr      r0, [sb, #0x48]          ; 0204095C 480099e5
	cmp      r8, r0                   ; 02040960 000058e1
	bne      .loc_020408B8            ; 02040964 d3ffff1a
	add      sp, sp, #0x10            ; 02040968 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204096C f88fbde8
	; ptr to string "Peer operation timed out"
	.word    0x0214D870          ; 02040970


Format_02040974::
; General logic (not yet identified)
; arm at 0x02040974, 0x78 bytes, class: format
; calls: Format_0203FEDC, Gamespy_02040208, Sub_02040514, Sub_02040884
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02040974 70402de9
	mov      r5, r1                   ; 02040978 0150a0e1
	ldr      r2, [r5]                 ; 0204097C 002095e5
	mov      r6, r0                   ; 02040980 0060a0e1
	cmp      r2, #0x64                ; 02040984 640052e3
	mov      r4, #0                   ; 02040988 0040a0e3
	moveq    r0, #3                   ; 0204098C 0300a003
	popeq    {r4, r5, r6, pc}         ; 02040990 7080bd08
	cmp      r2, #0x69                ; 02040994 690052e3
	beq      .loc_020409B8            ; 02040998 0600000a
	ldr      r2, [r5, #4]             ; 0204099C 042095e5
	cmp      r2, #0                   ; 020409A0 000052e3
	beq      .loc_020409B0            ; 020409A4 0100000a
	bl       Format_0203FEDC          ; 020409A8 4bfdffeb
	b        .loc_020409B4            ; 020409AC 000000ea
.loc_020409B0:
	bl       Gamespy_02040208         ; 020409B0 14feffeb
.loc_020409B4:
	mov      r4, r0                   ; 020409B4 0040a0e1
.loc_020409B8:
	cmp      r4, #0                   ; 020409B8 000054e3
	ldreq    r0, [r5]                 ; 020409BC 00009505
	cmpeq    r0, #0x69                ; 020409C0 69005003
	bne      .loc_020409E4            ; 020409C4 0600001a
	mov      r0, r6                   ; 020409C8 0600a0e1
	mov      r1, r5                   ; 020409CC 0510a0e1
	bl       Sub_02040514             ; 020409D0 cffeffeb
	mov      r4, r0                   ; 020409D4 0040a0e1
	mov      r0, r6                   ; 020409D8 0600a0e1
	mov      r1, r5                   ; 020409DC 0510a0e1
	bl       Sub_02040884             ; 020409E0 a7ffffeb
.loc_020409E4:
	mov      r0, r4                   ; 020409E4 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020409E8 7080bde8


Sub_020409EC::
; General logic (not yet identified)
; arm at 0x020409EC, 0x44 bytes
; calls: Sub_02035FE4, Sub_02033BA8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020409EC 38402de9
	mov      r5, r1                   ; 020409F0 0150a0e1
	ldr      r0, [r5, #0x1c]          ; 020409F4 1c0095e5
	bl       Sub_02035FE4             ; 020409F8 79d5ffeb
	mov      r4, #0                   ; 020409FC 0040a0e3
	ldr      r0, [r5, #0x2c]          ; 02040A00 2c0095e5
	str      r4, [r5, #0x1c]          ; 02040A04 1c4085e5
	bl       Sub_02035FE4             ; 02040A08 75d5ffeb
	ldr      r0, [r5, #0x3c]          ; 02040A0C 3c0095e5
	str      r4, [r5, #0x2c]          ; 02040A10 2c4085e5
	cmp      r0, #0                   ; 02040A14 000050e3
	beq      .loc_02040A24            ; 02040A18 0100000a
	bl       Sub_02033BA8             ; 02040A1C 61ccffeb
	str      r4, [r5, #0x3c]          ; 02040A20 3c4085e5
.loc_02040A24:
	mov      r0, r5                   ; 02040A24 0500a0e1
	bl       Sub_02035FE4             ; 02040A28 6dd5ffeb
	pop      {r3, r4, r5, pc}         ; 02040A2C 3880bde8


Sub_02040A30::
; References strings: "Tried to remove peer not in list."
; Contains a loop
; arm at 0x02040A30, 0xE8 bytes
; calls: Sub_02035E3C, ArrayGetCount, ArrayGetElement, Gamespy_0203A518, Sub_02033D6C, Sub_020409EC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02040A30 f8402de9
	mov      r5, r0                   ; 02040A34 0050a0e1
	movs     r4, r1                   ; 02040A38 0140b0e1
	ldr      r1, [r5]                 ; 02040A3C 001095e5
	ldrne    r2, [r1, #0x5d4]         ; 02040A40 d4259115
	cmpne    r2, #0                   ; 02040A44 00005213
	popeq    {r3, r4, r5, r6, r7, pc} ; 02040A48 f880bd08
	cmp      r2, r4                   ; 02040A4C 040052e1
	ldreq    r0, [r4, #0x4c]          ; 02040A50 4c009405
	streq    r0, [r1, #0x5d4]         ; 02040A54 d4058105
	beq      .loc_02040AA0            ; 02040A58 1000000a
	ldr      r0, [r2, #0x4c]          ; 02040A5C 4c0092e5
	cmp      r0, r4                   ; 02040A60 040050e1
	beq      .loc_02040A98            ; 02040A64 0b00000a
.loc_02040A68:
	cmp      r0, #0                   ; 02040A68 000050e3
	bne      .loc_02040A88            ; 02040A6C 0500001a
	mov      r0, #1                   ; 02040A70 0100a0e3
	; string "Tried to remove peer not in list."
	ldr      r3, [pc, #0x98]          ; 02040A74 98309fe5
	mov      r2, r0                   ; 02040A78 0020a0e1
	mov      r1, #4                   ; 02040A7C 0410a0e3
	bl       Sub_02035E3C             ; 02040A80 edd4ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02040A84 f880bde8
.loc_02040A88:
	mov      r2, r0                   ; 02040A88 0020a0e1
	ldr      r0, [r0, #0x4c]          ; 02040A8C 4c0090e5
	cmp      r0, r4                   ; 02040A90 040050e1
	bne      .loc_02040A68            ; 02040A94 f3ffff1a
.loc_02040A98:
	ldr      r0, [r4, #0x4c]          ; 02040A98 4c0094e5
	str      r0, [r2, #0x4c]          ; 02040A9C 4c0082e5
.loc_02040AA0:
	ldr      r0, [r4, #0x3c]          ; 02040AA0 3c0094e5
	bl       ArrayGetCount            ; 02040AA4 51ccffeb
	cmp      r0, #0                   ; 02040AA8 000050e3
	beq      .loc_02040B04            ; 02040AAC 1400000a
	mov      r6, #0                   ; 02040AB0 0060a0e3
	mov      r7, r6                   ; 02040AB4 0670a0e1
.loc_02040AB8:
	ldr      r0, [r4, #0x3c]          ; 02040AB8 3c0094e5
	mov      r1, r7                   ; 02040ABC 0710a0e1
	bl       ArrayGetElement          ; 02040AC0 4cccffeb
	ldr      r2, [r0, #0x10]          ; 02040AC4 102090e5
	cmp      r2, #0x64                ; 02040AC8 640052e3
	bge      .loc_02040AE8            ; 02040ACC 050000aa
	ldr      ip, [r0]                 ; 02040AD0 00c090e5
	ldr      r3, [r0, #0x14]          ; 02040AD4 143090e5
	ldr      r1, [r4, #0x10]          ; 02040AD8 101094e5
	mov      r0, r5                   ; 02040ADC 0500a0e1
	add      r3, ip, r3               ; 02040AE0 03308ce0
	bl       Gamespy_0203A518         ; 02040AE4 8be6ffeb
.loc_02040AE8:
	ldr      r0, [r4, #0x3c]          ; 02040AE8 3c0094e5
	mov      r1, r6                   ; 02040AEC 0610a0e1
	bl       Sub_02033D6C             ; 02040AF0 9dccffeb
	ldr      r0, [r4, #0x3c]          ; 02040AF4 3c0094e5
	bl       ArrayGetCount            ; 02040AF8 3cccffeb
	cmp      r0, #0                   ; 02040AFC 000050e3
	bne      .loc_02040AB8            ; 02040B00 ecffff1a
.loc_02040B04:
	mov      r0, r5                   ; 02040B04 0500a0e1
	mov      r1, r4                   ; 02040B08 0410a0e1
	bl       Sub_020409EC             ; 02040B0C b6ffffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02040B10 f880bde8
	; ptr to string "Tried to remove peer not in list."
	.word    0x0214D88C          ; 02040B14


Format_02040B18::
; References strings: "Peer disconnected, pid: %d"
; Contains a loop
; arm at 0x02040B18, 0xCC bytes, class: format
; calls: UdpEngine_02037470, Format_02040974, Timer_02035804, Sub_02035E3C, Sub_02040A30
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02040B18 f84f2de9
	mov      sl, r0                   ; 02040B1C 00a0a0e1
	ldr      r4, [sl]                 ; 02040B20 00409ae5
	bl       UdpEngine_02037470       ; 02040B24 51daffeb
	ldr      sb, [r4, #0x5d4]         ; 02040B28 d49594e5
	cmp      sb, #0                   ; 02040B2C 000059e3
	beq      .loc_02040BD8            ; 02040B30 2800000a
	; string "Peer disconnected, pid: %d"
	ldr      r4, [pc, #0xa4]          ; 02040B34 a4409fe5
	mov      fp, #0                   ; 02040B38 00b0a0e3
	mov      r7, #1                   ; 02040B3C 0170a0e3
	mov      r6, #4                   ; 02040B40 0460a0e3
	mov      r5, #8                   ; 02040B44 0850a0e3
.loc_02040B48:
	ldr      r0, [sb]                 ; 02040B48 000099e5
	ldr      r8, [sb, #0x4c]          ; 02040B4C 4c8099e5
	cmp      r0, #0x6a                ; 02040B50 6a0050e3
	bne      .loc_02040B70            ; 02040B54 0500001a
	ldr      r2, [sb, #0x10]          ; 02040B58 102099e5
	mov      r0, r7                   ; 02040B5C 0700a0e1
	mov      r1, r6                   ; 02040B60 0610a0e1
	str      r2, [sp]                 ; 02040B64 00208de5
	mov      r2, r5                   ; 02040B68 0520a0e1
	b        .loc_02040BB8            ; 02040B6C 110000ea
.loc_02040B70:
	mov      r0, sl                   ; 02040B70 0a00a0e1
	mov      r1, sb                   ; 02040B74 0910a0e1
	bl       Format_02040974          ; 02040B78 7dffffeb
	ldr      r1, [sb]                 ; 02040B7C 001099e5
	cmp      r1, #0x6a                ; 02040B80 6a0051e3
	beq      .loc_02040BA4            ; 02040B84 0600000a
	cmp      r0, #0                   ; 02040B88 000050e3
	bne      .loc_02040BA4            ; 02040B8C 0400001a
	mov      r0, fp                   ; 02040B90 0b00a0e1
	bl       Timer_02035804           ; 02040B94 1ad3ffeb
	ldr      r1, [sb, #0x14]          ; 02040B98 141099e5
	cmp      r0, r1                   ; 02040B9C 010050e1
	ble      .loc_02040BCC            ; 02040BA0 090000da
.loc_02040BA4:
	ldr      r2, [sb, #0x10]          ; 02040BA4 102099e5
	mov      r0, #1                   ; 02040BA8 0100a0e3
	str      r2, [sp]                 ; 02040BAC 00208de5
	mov      r1, #4                   ; 02040BB0 0410a0e3
	mov      r2, #8                   ; 02040BB4 0820a0e3
.loc_02040BB8:
	mov      r3, r4                   ; 02040BB8 0430a0e1
	bl       Sub_02035E3C             ; 02040BBC 9ed4ffeb
	mov      r0, sl                   ; 02040BC0 0a00a0e1
	mov      r1, sb                   ; 02040BC4 0910a0e1
	bl       Sub_02040A30             ; 02040BC8 98ffffeb
.loc_02040BCC:
	mov      sb, r8                   ; 02040BCC 0890a0e1
	cmp      r8, #0                   ; 02040BD0 000058e3
	bne      .loc_02040B48            ; 02040BD4 dbffff1a
.loc_02040BD8:
	mov      r0, #0                   ; 02040BD8 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02040BDC f88fbde8
	; ptr to string "Peer disconnected, pid: %d"
	.word    0x0214D8B0          ; 02040BE0


Strlen_02040BE4::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02040BE4, 0x30 bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldr      r0, [r0]                 ; 02040BE4 000090e5
	ldr      r0, [r0, #0x5d4]         ; 02040BE8 d40590e5
	cmp      r0, #0                   ; 02040BEC 000050e3
	beq      .loc_02040C0C            ; 02040BF0 0500000a
.loc_02040BF4:
	ldr      r2, [r0, #0x10]          ; 02040BF4 102090e5
	cmp      r2, r1                   ; 02040BF8 010052e1
	bxeq     lr                       ; 02040BFC 1eff2f01
	ldr      r0, [r0, #0x4c]          ; 02040C00 4c0090e5
	cmp      r0, #0                   ; 02040C04 000050e3
	bne      .loc_02040BF4            ; 02040C08 f9ffff1a
.loc_02040C0C:
	mov      r0, #0                   ; 02040C0C 0000a0e3
	bx       lr                       ; 02040C10 1eff2fe1


Strlen_02040C14::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02040C14, 0x4C bytes, class: strlen
; called from 3 known site(s)
	.arm
	ldr      r0, [r0]                 ; 02040C14 000090e5
	cmp      r1, #0                   ; 02040C18 000051e3
	cmpeq    r2, #0                   ; 02040C1C 00005203
	moveq    r0, #0                   ; 02040C20 0000a003
	bxeq     lr                       ; 02040C24 1eff2f01
	ldr      r0, [r0, #0x5d4]         ; 02040C28 d40590e5
	cmp      r0, #0                   ; 02040C2C 000050e3
	beq      .loc_02040C58            ; 02040C30 0800000a
.loc_02040C34:
	ldr      r3, [r0, #8]             ; 02040C34 083090e5
	cmp      r3, r1                   ; 02040C38 010053e1
	bne      .loc_02040C4C            ; 02040C3C 0200001a
	ldrh     r3, [r0, #0xc]           ; 02040C40 bc30d0e1
	cmp      r3, r2                   ; 02040C44 020053e1
	bxeq     lr                       ; 02040C48 1eff2f01
.loc_02040C4C:
	ldr      r0, [r0, #0x4c]          ; 02040C4C 4c0090e5
	cmp      r0, #0                   ; 02040C50 000050e3
	bne      .loc_02040C34            ; 02040C54 f6ffff1a
.loc_02040C58:
	mov      r0, #0                   ; 02040C58 0000a0e3
	bx       lr                       ; 02040C5C 1eff2fe1


Sub_02040C60::
; General logic (not yet identified)
; arm at 0x02040C60, 0x1C bytes
; calls: Sub_02035FE4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02040C60 10402de9
	mov      r4, r0                   ; 02040C64 0040a0e1
	ldr      r0, [r4]                 ; 02040C68 000094e5
	bl       Sub_02035FE4             ; 02040C6C dcd4ffeb
	mov      r0, #0                   ; 02040C70 0000a0e3
	str      r0, [r4]                 ; 02040C74 000084e5
	pop      {r4, pc}                 ; 02040C78 1080bde8


Timer_02040C7C::
; General logic (not yet identified)
; arm at 0x02040C7C, 0x90 bytes, class: timer
; calls: Sub_02035FB4, Sub_0201C62C, Timer_02035804, Sub_02033B54
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02040C7C f8432de9
	mov      r7, #0x50                ; 02040C80 5070a0e3
	ldr      r4, [r0]                 ; 02040C84 004090e5
	mov      r0, r7                   ; 02040C88 0700a0e1
	mov      sb, r1                   ; 02040C8C 0190a0e1
	mov      r8, r2                   ; 02040C90 0280a0e1
	bl       Sub_02035FB4             ; 02040C94 c6d4ffeb
	movs     r6, r0                   ; 02040C98 0060b0e1
	moveq    r0, #0                   ; 02040C9C 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02040CA0 f883bd08
	mov      r5, #0                   ; 02040CA4 0050a0e3
	mov      r1, r5                   ; 02040CA8 0510a0e1
	mov      r2, r7                   ; 02040CAC 0720a0e1
	bl       Sub_0201C62C             ; 02040CB0 5d6effeb
	mov      r0, #0x64                ; 02040CB4 6400a0e3
	stm      r6, {r0, r8}             ; 02040CB8 010186e8
	mov      r0, r5                   ; 02040CBC 0500a0e1
	str      sb, [r6, #0x10]          ; 02040CC0 109086e5
	bl       Timer_02035804           ; 02040CC4 ced2ffeb
	add      r0, r0, #0x710           ; 02040CC8 710e80e2
	add      r0, r0, #0x2000          ; 02040CCC 020a80e2
	str      r0, [r6, #0x14]          ; 02040CD0 140086e5
	ldr      r0, [r4, #0x5d4]         ; 02040CD4 d40594e5
	; func pointer
	ldr      r2, [pc, #0x28]          ; 02040CD8 28209fe5
	str      r0, [r6, #0x4c]          ; 02040CDC 4c0086e5
	mov      r1, r5                   ; 02040CE0 0510a0e1
	mov      r0, #0x18                ; 02040CE4 1800a0e3
	bl       Sub_02033B54             ; 02040CE8 99cbffeb
	str      r0, [r6, #0x3c]          ; 02040CEC 3c0086e5
	str      r6, [r4, #0x5d4]         ; 02040CF0 d46584e5
	str      r5, [r6, #0x44]          ; 02040CF4 445086e5
	str      r5, [r6, #0x48]          ; 02040CF8 485086e5
	mov      r0, r6                   ; 02040CFC 0600a0e1
	str      r5, [r6, #0x40]          ; 02040D00 405086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02040D04 f883bde8
	; func pointer -> Sub_02040C60
	.word    0x02040C60          ; 02040D08


Sub_02040D0C::
; General logic (not yet identified)
; arm at 0x02040D0C, 0x68 bytes
; calls: Sub_0203FC40, Gamespy_0203EF40
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02040D0C 70402de9
	sub      sp, sp, #0x10            ; 02040D10 10d04de2
	mov      r4, #0                   ; 02040D14 0040a0e3
	str      r4, [sp]                 ; 02040D18 00408de5
	mov      r5, r1                   ; 02040D1C 0150a0e1
	str      r4, [sp, #4]             ; 02040D20 04408de5
	add      r3, sp, #0xc             ; 02040D24 0c308de2
	mov      r2, r4                   ; 02040D28 0420a0e1
	mov      r1, #2                   ; 02040D2C 0210a0e3
	mov      r6, r0                   ; 02040D30 0060a0e1
	str      r4, [sp, #8]             ; 02040D34 08408de5
	bl       Sub_0203FC40             ; 02040D38 c0fbffeb
	cmp      r0, #0                   ; 02040D3C 000050e3
	addne    sp, sp, #0x10            ; 02040D40 10d08d12
	popne    {r4, r5, r6, pc}         ; 02040D44 7080bd18
	ldr      r0, [sp, #0xc]           ; 02040D48 0c009de5
	ldr      r1, [r5, #0x10]          ; 02040D4C 101095e5
	ldr      r2, [r0, #0x18]          ; 02040D50 182090e5
	mov      r0, r6                   ; 02040D54 0600a0e1
	bl       Gamespy_0203EF40         ; 02040D58 78f8ffeb
	cmp      r0, #0                   ; 02040D5C 000050e3
	moveq    r1, #0x65                ; 02040D60 6510a003
	moveq    r0, r4                   ; 02040D64 0400a001
	streq    r1, [r5]                 ; 02040D68 00108505
	add      sp, sp, #0x10            ; 02040D6C 10d08de2
	pop      {r4, r5, r6, pc}         ; 02040D70 7080bde8


Sub_02040D74::
; References strings: "Error connecting to a peer." | "There was an error starting communicatio"
; arm at 0x02040D74, 0x108 bytes
; calls: Sub_020418B8, Sub_02044AEC, UdpEngine_02036F94, UdpEngine_02037050, Sub_02044AC8, Sub_0203B9A8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02040D74 70402de9
	sub      sp, sp, #8               ; 02040D78 08d04de2
	mov      r5, r1                   ; 02040D7C 0150a0e1
	ldr      r1, [r5, #0x10]          ; 02040D80 101095e5
	mov      r6, r0                   ; 02040D84 0060a0e1
	add      r2, sp, #4               ; 02040D88 04208de2
	ldr      r4, [r6]                 ; 02040D8C 004096e5
	bl       Sub_020418B8             ; 02040D90 c80200eb
	cmp      r0, #0                   ; 02040D94 000050e3
	bne      .loc_02040DB4            ; 02040D98 0500001a
	; string "Error connecting to a peer."
	ldr      r1, [pc, #0xcc]          ; 02040D9C cc109fe5
	mov      r0, r6                   ; 02040DA0 0600a0e1
	bl       Sub_02044AEC             ; 02040DA4 500f00eb
	add      sp, sp, #8               ; 02040DA8 08d08de2
	mov      r0, #3                   ; 02040DAC 0300a0e3
	pop      {r4, r5, r6, pc}         ; 02040DB0 7080bde8
.loc_02040DB4:
	ldr      r0, [sp, #4]             ; 02040DB4 04009de5
	ldr      r0, [r0, #0xc]           ; 02040DB8 0c0090e5
	cmp      r0, #0                   ; 02040DBC 000050e3
	beq      .loc_02040E5C            ; 02040DC0 2500000a
	ldrh     r1, [r0, #0x20]          ; 02040DC4 b012d0e1
	ldr      r0, [r0, #0x1c]          ; 02040DC8 1c0090e5
	add      r2, sp, #0               ; 02040DCC 00208de2
	bl       UdpEngine_02036F94       ; 02040DD0 6fd8ffeb
	ldr      r0, [sp]                 ; 02040DD4 00009de5
	cmp      r0, #1                   ; 02040DD8 010050e3
	bne      .loc_02040DE8            ; 02040DDC 0100001a
	cmp      r0, #0                   ; 02040DE0 000050e3
	beq      .loc_02040E3C            ; 02040DE4 1400000a
.loc_02040DE8:
	ldr      r0, [sp, #4]             ; 02040DE8 04009de5
	ldr      r3, [pc, #0x80]          ; 02040DEC 80309fe5
	ldr      r0, [r0, #0xc]           ; 02040DF0 0c0090e5
	add      r2, r4, #0x220           ; 02040DF4 222e84e2
	ldrh     r1, [r0, #0x20]          ; 02040DF8 b012d0e1
	ldr      r0, [r0, #0x1c]          ; 02040DFC 1c0090e5
	bl       UdpEngine_02037050       ; 02040E00 92d8ffeb
	cmp      r0, #5                   ; 02040E04 050050e3
	beq      .loc_02040E3C            ; 02040E08 0b00000a
	; string "There was an error starting communication with a"
	ldr      r2, [pc, #0x64]          ; 02040E0C 64209fe5
	mov      r0, r6                   ; 02040E10 0600a0e1
	mov      r1, #5                   ; 02040E14 0510a0e3
	bl       Sub_02044AC8             ; 02040E18 2a0f00eb
	mov      r4, #3                   ; 02040E1C 0340a0e3
	mov      r0, r6                   ; 02040E20 0600a0e1
	mov      r1, r4                   ; 02040E24 0410a0e1
	mov      r2, #0                   ; 02040E28 0020a0e3
	bl       Sub_0203B9A8             ; 02040E2C ddeaffeb
	add      sp, sp, #8               ; 02040E30 08d08de2
	mov      r0, r4                   ; 02040E34 0400a0e1
	pop      {r4, r5, r6, pc}         ; 02040E38 7080bde8
.loc_02040E3C:
	ldr      r0, [sp, #4]             ; 02040E3C 04009de5
	ldr      r0, [r0, #0xc]           ; 02040E40 0c0090e5
	ldr      r0, [r0, #0x1c]          ; 02040E44 1c0090e5
	str      r0, [r5, #8]             ; 02040E48 080085e5
	ldr      r0, [sp, #4]             ; 02040E4C 04009de5
	ldr      r0, [r0, #0xc]           ; 02040E50 0c0090e5
	ldrh     r0, [r0, #0x20]          ; 02040E54 b002d0e1
	strh     r0, [r5, #0xc]           ; 02040E58 bc00c5e1
.loc_02040E5C:
	mov      r0, #0x67                ; 02040E5C 6700a0e3
	str      r0, [r5]                 ; 02040E60 000085e5
	mov      r0, #0                   ; 02040E64 0000a0e3
	add      sp, sp, #8               ; 02040E68 08d08de2
	pop      {r4, r5, r6, pc}         ; 02040E6C 7080bde8
	; ptr to string "Error connecting to a peer."
	.word    0x0214D7BC          ; 02040E70
	.word    0x00002710          ; 02040E74
	; ptr to string "There was an error starting communication with a"
	.word    0x0214D8CC          ; 02040E78


Sub_02040E7C::
; References strings: "\len\" | "\msg\\n"
; arm at 0x02040E7C, 0x16C bytes
; calls: Strlen, TextDrawCstr, Sub_0203B0CC, TextDrawN, Sub_0203AF7C, Sub_02033C24, Timer_02035804
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02040E7C f0472de9
	sub      sp, sp, #0x18            ; 02040E80 18d04de2
	movs     r4, r1                   ; 02040E84 0140b0e1
	mov      r5, r0                   ; 02040E88 0050a0e1
	mov      sl, r2                   ; 02040E8C 02a0a0e1
	mov      sb, r3                   ; 02040E90 0390a0e1
	addeq    sp, sp, #0x18            ; 02040E94 18d08d02
	moveq    r0, #3                   ; 02040E98 0300a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040E9C f087bd08
	cmp      sb, #0                   ; 02040EA0 000059e3
	addeq    sp, sp, #0x18            ; 02040EA4 18d08d02
	moveq    r0, #3                   ; 02040EA8 0300a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040EAC f087bd08
	mov      r0, sb                   ; 02040EB0 0900a0e1
	bl       Strlen                   ; 02040EB4 cf76ffeb
	add      r7, sp, #0               ; 02040EB8 00708de2
	mov      r6, #0                   ; 02040EBC 0060a0e3
	mov      r8, r0                   ; 02040EC0 0080a0e1
	str      r6, [r7, #0x10]          ; 02040EC4 106087e5
	; ptr 0x0214D904
	ldr      r2, [pc, #0x10c]         ; 02040EC8 0c219fe5
	mov      r0, r5                   ; 02040ECC 0500a0e1
	mov      r1, r7                   ; 02040ED0 0710a0e1
	str      r6, [r7]                 ; 02040ED4 006087e5
	str      r6, [r7, #4]             ; 02040ED8 046087e5
	str      r6, [r7, #8]             ; 02040EDC 086087e5
	str      r6, [r7, #0xc]           ; 02040EE0 0c6087e5
	str      r6, [r7, #0x14]          ; 02040EE4 146087e5
	str      sl, [sp, #0x10]          ; 02040EE8 10a08de5
	bl       TextDrawCstr             ; 02040EEC 6ae8ffeb
	cmp      r0, #0                   ; 02040EF0 000050e3
	addne    sp, sp, #0x18            ; 02040EF4 18d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040EF8 f087bd18
	mov      r0, r5                   ; 02040EFC 0500a0e1
	mov      r1, r7                   ; 02040F00 0710a0e1
	mov      r2, sl                   ; 02040F04 0a20a0e1
	bl       Sub_0203B0CC             ; 02040F08 6fe8ffeb
	cmp      r0, #0                   ; 02040F0C 000050e3
	addne    sp, sp, #0x18            ; 02040F10 18d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040F14 f087bd18
	; string "\len\"
	ldr      r2, [pc, #0xc0]          ; 02040F18 c0209fe5
	mov      r0, r5                   ; 02040F1C 0500a0e1
	mov      r1, r7                   ; 02040F20 0710a0e1
	bl       TextDrawCstr             ; 02040F24 5ce8ffeb
	cmp      r0, #0                   ; 02040F28 000050e3
	addne    sp, sp, #0x18            ; 02040F2C 18d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040F30 f087bd18
	mov      r0, r5                   ; 02040F34 0500a0e1
	mov      r1, r7                   ; 02040F38 0710a0e1
	mov      r2, r8                   ; 02040F3C 0820a0e1
	bl       Sub_0203B0CC             ; 02040F40 61e8ffeb
	cmp      r0, #0                   ; 02040F44 000050e3
	addne    sp, sp, #0x18            ; 02040F48 18d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040F4C f087bd18
	; string "\msg\\n"
	ldr      r2, [pc, #0x8c]          ; 02040F50 8c209fe5
	mov      r0, r5                   ; 02040F54 0500a0e1
	mov      r1, r7                   ; 02040F58 0710a0e1
	bl       TextDrawCstr             ; 02040F5C 4ee8ffeb
	cmp      r0, #0                   ; 02040F60 000050e3
	addne    sp, sp, #0x18            ; 02040F64 18d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040F68 f087bd18
	ldr      ip, [sp, #8]             ; 02040F6C 08c09de5
	mov      r0, r5                   ; 02040F70 0500a0e1
	mov      r1, r7                   ; 02040F74 0710a0e1
	mov      r2, sb                   ; 02040F78 0920a0e1
	mov      r3, r8                   ; 02040F7C 0830a0e1
	str      ip, [sp, #0x14]          ; 02040F80 14c08de5
	bl       TextDrawN                ; 02040F84 1be8ffeb
	cmp      r0, #0                   ; 02040F88 000050e3
	addne    sp, sp, #0x18            ; 02040F8C 18d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040F90 f087bd18
	mov      r0, r5                   ; 02040F94 0500a0e1
	mov      r1, r7                   ; 02040F98 0710a0e1
	mov      r2, r6                   ; 02040F9C 0620a0e1
	bl       Sub_0203AF7C             ; 02040FA0 f5e7ffeb
	cmp      r0, #0                   ; 02040FA4 000050e3
	addne    sp, sp, #0x18            ; 02040FA8 18d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040FAC f087bd18
	ldr      r0, [r4, #0x3c]          ; 02040FB0 3c0094e5
	mov      r1, r7                   ; 02040FB4 0710a0e1
	bl       Sub_02033C24             ; 02040FB8 19cbffeb
	mov      r0, r6                   ; 02040FBC 0600a0e1
	bl       Timer_02035804           ; 02040FC0 0fd2ffeb
	add      r0, r0, #0x710           ; 02040FC4 710e80e2
	add      r1, r0, #0x2000          ; 02040FC8 021a80e2
	mov      r0, r6                   ; 02040FCC 0600a0e1
	str      r1, [r4, #0x14]          ; 02040FD0 141084e5
	add      sp, sp, #0x18            ; 02040FD4 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02040FD8 f087bde8
	.word    0x0214D904          ; 02040FDC
	; ptr to string "\len\"
	.word    0x0214D908          ; 02040FE0
	; ptr to string "\msg\\n"
	.word    0x0214D910          ; 02040FE4


Format_02040FE8::
; References strings: "\m\%d\xfer\%d %u %u"
; arm at 0x02040FE8, 0x60 bytes, class: format
; calls: Sub_02004F4C, WifiNet_0203B380
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02040FE8 70402de9
	sub      sp, sp, #0x48            ; 02040FEC 48d04de2
	mov      r6, r0                   ; 02040FF0 0060a0e1
	cmp      r3, #0                   ; 02040FF4 000053e3
	ldmib    r3, {r0, ip}             ; 02040FF8 011093e9
	mov      r5, r1                   ; 02040FFC 0150a0e1
	addeq    sp, sp, #0x48            ; 02041000 48d08d02
	ldr      lr, [r3]                 ; 02041004 00e093e5
	moveq    r0, #3                   ; 02041008 0300a003
	popeq    {r4, r5, r6, pc}         ; 0204100C 7080bd08
	add      r4, sp, #8               ; 02041010 08408de2
	str      r0, [sp]                 ; 02041014 00008de5
	; string "\m\%d\xfer\%d %u %u"
	ldr      r1, [pc, #0x24]          ; 02041018 24109fe5
	mov      r0, r4                   ; 0204101C 0400a0e1
	mov      r3, lr                   ; 02041020 0e30a0e1
	str      ip, [sp, #4]             ; 02041024 04c08de5
	bl       Sub_02004F4C             ; 02041028 c70fffeb
	mov      r0, r6                   ; 0204102C 0600a0e1
	mov      r1, r5                   ; 02041030 0510a0e1
	mov      r2, r4                   ; 02041034 0420a0e1
	bl       WifiNet_0203B380         ; 02041038 d0e8ffeb
	add      sp, sp, #0x48            ; 0204103C 48d08de2
	pop      {r4, r5, r6, pc}         ; 02041040 7080bde8
	; ptr to string "\m\%d\xfer\%d %u %u"
	.word    0x0214D918          ; 02041044


Format_02041048::
; References strings: "\len\%d\msg\\n"
; arm at 0x02041048, 0xD8 bytes, class: format
; calls: Strlen, Sub_02004F4C, WifiNet_0203B380, WifiNet_0203B27C, Thunk_0203B274, Timer_02035804
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02041048 f0412de9
	sub      sp, sp, #0x20            ; 0204104C 20d04de2
	movs     r7, r1                   ; 02041050 0170b0e1
	mov      r8, r0                   ; 02041054 0080a0e1
	mov      r6, r2                   ; 02041058 0260a0e1
	mov      r5, r3                   ; 0204105C 0350a0e1
	addeq    sp, sp, #0x20            ; 02041060 20d08d02
	moveq    r0, #3                   ; 02041064 0300a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02041068 f081bd08
	cmp      r6, #0                   ; 0204106C 000056e3
	; ptr 0x0214D92C
	ldreq    r6, [pc, #0xa0]          ; 02041070 a0609f05
	cmn      r5, #1                   ; 02041074 010075e3
	bne      .loc_02041088            ; 02041078 0200001a
	mov      r0, r6                   ; 0204107C 0600a0e1
	bl       Strlen                   ; 02041080 5c76ffeb
	mov      r5, r0                   ; 02041084 0050a0e1
.loc_02041088:
	add      r4, sp, #0               ; 02041088 00408de2
	; string "\len\%d\msg\\n"
	ldr      r1, [pc, #0x88]          ; 0204108C 88109fe5
	mov      r0, r4                   ; 02041090 0400a0e1
	mov      r2, r5                   ; 02041094 0520a0e1
	bl       Sub_02004F4C             ; 02041098 ab0fffeb
	mov      r0, r8                   ; 0204109C 0800a0e1
	mov      r1, r7                   ; 020410A0 0710a0e1
	mov      r2, r4                   ; 020410A4 0420a0e1
	bl       WifiNet_0203B380         ; 020410A8 b4e8ffeb
	cmp      r0, #0                   ; 020410AC 000050e3
	addne    sp, sp, #0x20            ; 020410B0 20d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020410B4 f081bd18
	mov      r0, r8                   ; 020410B8 0800a0e1
	mov      r1, r7                   ; 020410BC 0710a0e1
	mov      r2, r6                   ; 020410C0 0620a0e1
	mov      r3, r5                   ; 020410C4 0530a0e1
	bl       WifiNet_0203B27C         ; 020410C8 6be8ffeb
	cmp      r0, #0                   ; 020410CC 000050e3
	addne    sp, sp, #0x20            ; 020410D0 20d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020410D4 f081bd18
	mov      r4, #0                   ; 020410D8 0040a0e3
	mov      r0, r8                   ; 020410DC 0800a0e1
	mov      r1, r7                   ; 020410E0 0710a0e1
	mov      r2, r4                   ; 020410E4 0420a0e1
	bl       Thunk_0203B274           ; 020410E8 61e8ffeb
	cmp      r0, #0                   ; 020410EC 000050e3
	addne    sp, sp, #0x20            ; 020410F0 20d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020410F4 f081bd18
	mov      r0, r4                   ; 020410F8 0400a0e1
	bl       Timer_02035804           ; 020410FC c0d1ffeb
	add      r0, r0, #0x710           ; 02041100 710e80e2
	add      r1, r0, #0x2000          ; 02041104 021a80e2
	mov      r0, r4                   ; 02041108 0400a0e1
	str      r1, [r7, #0x14]          ; 0204110C 141087e5
	add      sp, sp, #0x20            ; 02041110 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02041114 f081bde8
	.word    0x0214D92C          ; 02041118
	; ptr to string "\len\%d\msg\\n"
	.word    0x0214D930          ; 0204111C


Format_02041120::
; References strings: "Peer left: addr: %s:%d, profile: %d\n"
; arm at 0x02041120, 0x68 bytes, class: format
; calls: Strlen_02040C14, Sub_02073C60, Sub_02035E3C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02041120 70402de9
	sub      sp, sp, #0x10            ; 02041124 10d04de2
	mov      r6, r0                   ; 02041128 0060a0e1
	mov      r5, r1                   ; 0204112C 0150a0e1
	mov      r0, r3                   ; 02041130 0300a0e1
	mov      r1, r6                   ; 02041134 0610a0e1
	mov      r2, r5                   ; 02041138 0520a0e1
	bl       Strlen_02040C14          ; 0204113C b4feffeb
	movs     r4, r0                   ; 02041140 0040b0e1
	addeq    sp, sp, #0x10            ; 02041144 10d08d02
	popeq    {r4, r5, r6, pc}         ; 02041148 7080bd08
	mov      r0, r6                   ; 0204114C 0600a0e1
	bl       Sub_02073C60             ; 02041150 c2ca00eb
	stm      sp, {r0, r5}             ; 02041154 21008de8
	ldr      ip, [r4, #0x10]          ; 02041158 10c094e5
	; string "Peer left: addr: %s:%d, profile: %d\n"
	ldr      r3, [pc, #0x20]          ; 0204115C 20309fe5
	mov      r0, #1                   ; 02041160 0100a0e3
	mov      r1, #0                   ; 02041164 0010a0e3
	mov      r2, #8                   ; 02041168 0820a0e3
	str      ip, [sp, #8]             ; 0204116C 08c08de5
	bl       Sub_02035E3C             ; 02041170 31d3ffeb
	mov      r0, #0x6a                ; 02041174 6a00a0e3
	str      r0, [r4]                 ; 02041178 000084e5
	add      sp, sp, #0x10            ; 0204117C 10d08de2
	pop      {r4, r5, r6, pc}         ; 02041180 7080bde8
	; ptr to string "Peer left: addr: %s:%d, profile: %d\n"
	.word    0x0214D940          ; 02041184


Format_02041188::
; References strings: "gpiPeerMessageCallback: out of memory wh" | "gpiPeerMessageCallback: out of memory wh" | "Out of memory."
; arm at 0x02041188, 0x15C bytes, class: format
; calls: Strlen_02040C14, Timer_02040C7C, Sub_02073C60, Sub_02035E3C, Sub_02035FCC, Sub_02035FE4, Sub_02044AEC, Sub_0203B9A8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02041188 f84f2de9
	sub      sp, sp, #0x10            ; 0204118C 10d04de2
	ldr      r4, [sp, #0x3c]          ; 02041190 3c409de5
	mov      sl, r0                   ; 02041194 00a0a0e1
	mov      sb, r1                   ; 02041198 0190a0e1
	str      r2, [sp, #8]             ; 0204119C 08208de5
	mov      r0, r4                   ; 020411A0 0400a0e1
	mov      r1, sl                   ; 020411A4 0a10a0e1
	mov      r2, sb                   ; 020411A8 0920a0e1
	mov      r8, r3                   ; 020411AC 0380a0e1
	bl       Strlen_02040C14          ; 020411B0 97feffeb
	movs     r5, r0                   ; 020411B4 0050b0e1
	bne      .loc_02041210            ; 020411B8 1400001a
	mov      r0, r4                   ; 020411BC 0400a0e1
	mvn      r1, #0                   ; 020411C0 0010e0e3
	mov      r2, #0                   ; 020411C4 0020a0e3
	bl       Timer_02040C7C           ; 020411C8 abfeffeb
	movs     r5, r0                   ; 020411CC 0050b0e1
	movne    r0, #0x68                ; 020411D0 6800a013
	strne    r0, [r5]                 ; 020411D4 00008515
	strne    sl, [r5, #8]             ; 020411D8 08a08515
	strhne   sb, [r5, #0xc]           ; 020411DC bc90c511
	bne      .loc_02041210            ; 020411E0 0a00001a
	mov      r0, sl                   ; 020411E4 0a00a0e1
	bl       Sub_02073C60             ; 020411E8 9cca00eb
	str      r0, [sp]                 ; 020411EC 00008de5
	mov      r0, #1                   ; 020411F0 0100a0e3
	; string "gpiPeerMessageCallback: out of memory when alloc"
	ldr      r3, [pc, #0xdc]          ; 020411F4 dc309fe5
	mov      r2, r0                   ; 020411F8 0020a0e1
	mov      r1, #2                   ; 020411FC 0210a0e3
	str      sb, [sp, #4]             ; 02041200 04908de5
	bl       Sub_02035E3C             ; 02041204 0cd3ffeb
	add      sp, sp, #0x10            ; 02041208 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204120C f88fbde8
.loc_02041210:
	ldr      r7, [r5, #0x24]          ; 02041210 247095e5
	ldr      fp, [r5, #0x20]          ; 02041214 20b095e5
	ldr      r6, [r5, #0x1c]          ; 02041218 1c6095e5
	sub      r0, fp, r7               ; 0204121C 07004be0
	cmp      r8, r0                   ; 02041220 000058e1
	ble      .loc_020412A4            ; 02041224 1e0000da
	mov      r0, #0x800               ; 02041228 020ba0e3
	cmp      r8, #0x800               ; 0204122C 020b58e3
	movge    r0, r8                   ; 02041230 0800a0a1
	add      fp, r7, r0               ; 02041234 00b087e0
	mov      r0, r6                   ; 02041238 0600a0e1
	add      r1, fp, #1               ; 0204123C 01108be2
	bl       Sub_02035FCC             ; 02041240 61d3ffeb
	cmp      r0, #0                   ; 02041244 000050e3
	bne      .loc_020412A0            ; 02041248 1400001a
	mov      r0, sl                   ; 0204124C 0a00a0e1
	bl       Sub_02073C60             ; 02041250 82ca00eb
	mov      r5, #1                   ; 02041254 0150a0e3
	str      r0, [sp]                 ; 02041258 00008de5
	; string "gpiPeerMessageCallback: out of memory when reall"
	ldr      r3, [pc, #0x78]          ; 0204125C 78309fe5
	mov      r0, r5                   ; 02041260 0500a0e1
	mov      r2, r5                   ; 02041264 0520a0e1
	mov      r1, #2                   ; 02041268 0210a0e3
	str      sb, [sp, #4]             ; 0204126C 04908de5
	bl       Sub_02035E3C             ; 02041270 f1d2ffeb
	mov      r0, r6                   ; 02041274 0600a0e1
	bl       Sub_02035FE4             ; 02041278 59d3ffeb
	; string "Out of memory."
	ldr      r1, [pc, #0x5c]          ; 0204127C 5c109fe5
	mov      r0, r4                   ; 02041280 0400a0e1
	bl       Sub_02044AEC             ; 02041284 180e00eb
	mov      r0, r4                   ; 02041288 0400a0e1
	mov      r1, r5                   ; 0204128C 0510a0e1
	mov      r2, #0                   ; 02041290 0020a0e3
	bl       Sub_0203B9A8             ; 02041294 c3e9ffeb
	add      sp, sp, #0x10            ; 02041298 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204129C f88fbde8
.loc_020412A0:
	mov      r6, r0                   ; 020412A0 0060a0e1
.loc_020412A4:
	ldr      r1, [sp, #8]             ; 020412A4 08109de5
	mov      r2, r8                   ; 020412A8 0820a0e1
	add      r0, r6, r7               ; 020412AC 070086e0
	bl       Memcpy_0201C5C0          ; 020412B0 c26cffeb
	str      r6, [r5, #0x1c]          ; 020412B4 1c6085e5
	ldr      r1, [r5, #0x24]          ; 020412B8 241095e5
	mov      r0, #0                   ; 020412BC 0000a0e3
	add      r1, r1, r8               ; 020412C0 081081e0
	str      r1, [r5, #0x24]          ; 020412C4 241085e5
	str      fp, [r5, #0x20]          ; 020412C8 20b085e5
	strb     r0, [r6, r1]             ; 020412CC 0100c6e7
	add      sp, sp, #0x10            ; 020412D0 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020412D4 f88fbde8
	; ptr to string "gpiPeerMessageCallback: out of memory when alloc"
	.word    0x0214D968          ; 020412D8
	; ptr to string "gpiPeerMessageCallback: out of memory when reall"
	.word    0x0214D9B0          ; 020412DC
	; ptr to string "Out of memory."
	.word    0x0214D85C          ; 020412E0


Format_020412E4::
; References strings: "Peer does not exist: ip-port: %s:%d\n" | "Peer Connection rejected: ip-port: %s:%d" | "Peer Connection accepted: ip-port: %s:%d"
; arm at 0x020412E4, 0xC8 bytes, class: format
; calls: Strlen_02040C14, Sub_02073C60, Sub_02035E3C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020412E4 78402de9
	sub      sp, sp, #0xc             ; 020412E8 0cd04de2
	mov      r6, r0                   ; 020412EC 0060a0e1
	mov      r5, r1                   ; 020412F0 0150a0e1
	ldr      r0, [sp, #0x20]          ; 020412F4 20009de5
	mov      r1, r6                   ; 020412F8 0610a0e1
	mov      r2, r5                   ; 020412FC 0520a0e1
	mov      r4, r3                   ; 02041300 0340a0e1
	bl       Strlen_02040C14          ; 02041304 42feffeb
	cmp      r0, #0                   ; 02041308 000050e3
	bne      .loc_02041338            ; 0204130C 0900001a
	mov      r0, r6                   ; 02041310 0600a0e1
	bl       Sub_02073C60             ; 02041314 51ca00eb
	str      r0, [sp]                 ; 02041318 00008de5
	mov      r0, #1                   ; 0204131C 0100a0e3
	; string "Peer does not exist: ip-port: %s:%d\n"
	ldr      r3, [pc, #0x78]          ; 02041320 78309fe5
	mov      r2, r0                   ; 02041324 0020a0e1
	mov      r1, #0                   ; 02041328 0010a0e3
	str      r5, [sp, #4]             ; 0204132C 04508de5
	bl       Sub_02035E3C             ; 02041330 c1d2ffeb
	b        .loc_02041374            ; 02041334 0e0000ea
.loc_02041338:
	cmp      r4, #0                   ; 02041338 000054e3
	beq      .loc_02041374            ; 0204133C 0c00000a
	mov      r1, #0x6a                ; 02041340 6a10a0e3
	str      r1, [r0]                 ; 02041344 001080e5
	mov      r0, r6                   ; 02041348 0600a0e1
	bl       Sub_02073C60             ; 0204134C 43ca00eb
	str      r0, [sp]                 ; 02041350 00008de5
	; string "Peer Connection rejected: ip-port: %s:%d\n"
	ldr      r3, [pc, #0x48]          ; 02041354 48309fe5
	mov      r0, #1                   ; 02041358 0100a0e3
	mov      r1, #0                   ; 0204135C 0010a0e3
	mov      r2, #8                   ; 02041360 0820a0e3
	str      r5, [sp, #4]             ; 02041364 04508de5
	bl       Sub_02035E3C             ; 02041368 b3d2ffeb
	add      sp, sp, #0xc             ; 0204136C 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02041370 7880bde8
.loc_02041374:
	mov      r0, r6                   ; 02041374 0600a0e1
	bl       Sub_02073C60             ; 02041378 38ca00eb
	str      r0, [sp]                 ; 0204137C 00008de5
	; string "Peer Connection accepted: ip-port: %s:%d\n"
	ldr      r3, [pc, #0x20]          ; 02041380 20309fe5
	mov      r0, #1                   ; 02041384 0100a0e3
	mov      r1, #0                   ; 02041388 0010a0e3
	mov      r2, #8                   ; 0204138C 0820a0e3
	str      r5, [sp, #4]             ; 02041390 04508de5
	bl       Sub_02035E3C             ; 02041394 a8d2ffeb
	add      sp, sp, #0xc             ; 02041398 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204139C 7880bde8
	; ptr to string "Peer does not exist: ip-port: %s:%d\n"
	.word    0x0214D9FC          ; 020413A0
	; ptr to string "Peer Connection rejected: ip-port: %s:%d\n"
	.word    0x0214DA24          ; 020413A4
	; ptr to string "Peer Connection accepted: ip-port: %s:%d\n"
	.word    0x0214DA50          ; 020413A8


Thunk_020413AC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020413AC, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020413AC 1eff2fe1


Sub_020413B0::
; References strings: "Peer operation not added" | "Peer Operation Added"
; arm at 0x020413B0, 0x7C bytes
; calls: Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020413B0 08402de9
	cmp      r0, #0                   ; 020413B4 000050e3
	cmpne    r1, #0                   ; 020413B8 00005113
	bne      .loc_020413D8            ; 020413BC 0500001a
	; string "Peer operation not added"
	ldr      r3, [pc, #0x5c]          ; 020413C0 5c309fe5
	mov      r0, #1                   ; 020413C4 0100a0e3
	mov      r1, #4                   ; 020413C8 0410a0e3
	mov      r2, #2                   ; 020413CC 0220a0e3
	bl       Sub_02035E3C             ; 020413D0 99d2ffeb
	pop      {r3, pc}                 ; 020413D4 0880bde8
.loc_020413D8:
	ldr      r2, [r0, #0x40]          ; 020413D8 402090e5
	cmp      r2, #0                   ; 020413DC 000052e3
	streq    r1, [r0, #0x44]          ; 020413E0 44108005
	streq    r1, [r0, #0x48]          ; 020413E4 48108005
	streq    r1, [r0, #0x40]          ; 020413E8 40108005
	beq      .loc_0204140C            ; 020413EC 0600000a
	ldr      r3, [r0, #0x48]          ; 020413F0 483090e5
	ldr      r2, [r0, #0x44]          ; 020413F4 442090e5
	cmp      r2, r3                   ; 020413F8 030052e1
	streq    r1, [r2, #0xc]           ; 020413FC 0c108205
	streq    r1, [r0, #0x48]          ; 02041400 48108005
	strne    r1, [r3, #0xc]           ; 02041404 0c108315
	strne    r1, [r0, #0x48]          ; 02041408 48108015
.loc_0204140C:
	; string "Peer Operation Added"
	ldr      r3, [pc, #0x14]          ; 0204140C 14309fe5
	mov      r0, #1                   ; 02041410 0100a0e3
	mov      r1, #4                   ; 02041414 0410a0e3
	mov      r2, #8                   ; 02041418 0820a0e3
	bl       Sub_02035E3C             ; 0204141C 86d2ffeb
	pop      {r3, pc}                 ; 02041420 0880bde8
	; ptr to string "Peer operation not added"
	.word    0x0214DA7C          ; 02041424
	; ptr to string "Peer Operation Added"
	.word    0x0214DA98          ; 02041428


Sub_0204142C::
; References strings: "Peer operation not removed" | "Tried to remove peer operation not in li" | "Peer operation removed"
; Contains a loop
; arm at 0x0204142C, 0xF8 bytes
; calls: Sub_02035E3C, Sub_02035FE4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0204142C 10402de9
	mov      r4, r1                   ; 02041430 0140a0e1
	cmp      r0, #0                   ; 02041434 000050e3
	cmpne    r4, #0                   ; 02041438 00005413
	bne      .loc_02041458            ; 0204143C 0500001a
	; string "Peer operation not removed"
	ldr      r3, [pc, #0xd0]          ; 02041440 d0309fe5
	mov      r0, #1                   ; 02041444 0100a0e3
	mov      r1, #4                   ; 02041448 0410a0e3
	mov      r2, #2                   ; 0204144C 0220a0e3
	bl       Sub_02035E3C             ; 02041450 79d2ffeb
	pop      {r4, pc}                 ; 02041454 1080bde8
.loc_02041458:
	ldr      r1, [r0, #0x40]          ; 02041458 401090e5
	cmp      r1, #0                   ; 0204145C 000051e3
	bne      .loc_0204147C            ; 02041460 0500001a
	; string "Peer operation not removed"
	ldr      r3, [pc, #0xac]          ; 02041464 ac309fe5
	mov      r0, #1                   ; 02041468 0100a0e3
	mov      r1, #4                   ; 0204146C 0410a0e3
	mov      r2, #2                   ; 02041470 0220a0e3
	bl       Sub_02035E3C             ; 02041474 70d2ffeb
	pop      {r4, pc}                 ; 02041478 1080bde8
.loc_0204147C:
	ldr      r2, [r0, #0x44]          ; 0204147C 442090e5
	ldr      r1, [r0, #0x48]          ; 02041480 481090e5
	cmp      r2, r1                   ; 02041484 010052e1
	cmpeq    r2, r4                   ; 02041488 04005201
	ldreq    r1, [r4, #0xc]           ; 0204148C 0c109405
	streq    r1, [r0, #0x48]          ; 02041490 48108005
	streq    r1, [r0, #0x44]          ; 02041494 44108005
	streq    r1, [r0, #0x40]          ; 02041498 40108005
	beq      .loc_020414F8            ; 0204149C 1500000a
	cmp      r2, r4                   ; 020414A0 040052e1
	ldreq    r1, [r2, #0xc]           ; 020414A4 0c109205
	streq    r1, [r0, #0x44]          ; 020414A8 44108005
	streq    r1, [r0, #0x40]          ; 020414AC 40108005
	beq      .loc_020414F8            ; 020414B0 1000000a
	ldr      r0, [r2, #0xc]           ; 020414B4 0c0092e5
	cmp      r0, r4                   ; 020414B8 040050e1
	beq      .loc_020414F0            ; 020414BC 0b00000a
.loc_020414C0:
	cmp      r0, #0                   ; 020414C0 000050e3
	bne      .loc_020414E0            ; 020414C4 0500001a
	mov      r0, #1                   ; 020414C8 0100a0e3
	; string "Tried to remove peer operation not in list."
	ldr      r3, [pc, #0x48]          ; 020414CC 48309fe5
	mov      r2, r0                   ; 020414D0 0020a0e1
	mov      r1, #4                   ; 020414D4 0410a0e3
	bl       Sub_02035E3C             ; 020414D8 57d2ffeb
	pop      {r4, pc}                 ; 020414DC 1080bde8
.loc_020414E0:
	mov      r2, r0                   ; 020414E0 0020a0e1
	ldr      r0, [r0, #0xc]           ; 020414E4 0c0090e5
	cmp      r0, r4                   ; 020414E8 040050e1
	bne      .loc_020414C0            ; 020414EC f3ffff1a
.loc_020414F0:
	ldr      r0, [r4, #0xc]           ; 020414F0 0c0094e5
	str      r0, [r2, #0xc]           ; 020414F4 0c0082e5
.loc_020414F8:
	; string "Peer operation removed"
	ldr      r3, [pc, #0x20]          ; 020414F8 20309fe5
	mov      r0, #1                   ; 020414FC 0100a0e3
	mov      r1, #4                   ; 02041500 0410a0e3
	mov      r2, #8                   ; 02041504 0820a0e3
	bl       Sub_02035E3C             ; 02041508 4bd2ffeb
	mov      r0, r4                   ; 0204150C 0400a0e1
	bl       Sub_02035FE4             ; 02041510 b3d2ffeb
	pop      {r4, pc}                 ; 02041514 1080bde8
	; ptr to string "Peer operation not removed"
	.word    0x0214DAB0          ; 02041518
	; ptr to string "Tried to remove peer operation not in list."
	.word    0x0214DACC          ; 0204151C
	; ptr to string "Peer operation removed"
	.word    0x0214DAF8          ; 02041520


Sub_02041524::
; General logic (not yet identified)
; arm at 0x02041524, 0x14 bytes
; calls: MathSdivSoft
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02041524 08402de9
	ldr      r0, [r0]                 ; 02041528 000090e5
	bl       MathSdivSoft             ; 0204152C 8d8affeb
	mov      r0, r1                   ; 02041530 0100a0e1
	pop      {r3, pc}                 ; 02041534 0880bde8


Sub_02041538::
; Leaf function (calls nothing)
; arm at 0x02041538, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [r0]                 ; 02041538 002090e5
	ldr      r0, [r1]                 ; 0204153C 000091e5
	sub      r0, r2, r0               ; 02041540 000042e0
	bx       lr                       ; 02041544 1eff2fe1


Sub_02041548::
; General logic (not yet identified)
; arm at 0x02041548, 0xF8 bytes
; calls: Sub_02035FE4, Sub_02033BA8, Sub_0203F250
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02041548 38402de9
	mov      r5, r0                   ; 0204154C 0050a0e1
	ldr      r0, [r5, #8]             ; 02041550 080095e5
	cmp      r0, #0                   ; 02041554 000050e3
	beq      .loc_02041590            ; 02041558 0c00000a
	ldr      r0, [r0, #8]             ; 0204155C 080090e5
	bl       Sub_02035FE4             ; 02041560 9fd2ffeb
	ldr      r0, [r5, #8]             ; 02041564 080095e5
	mov      r4, #0                   ; 02041568 0040a0e3
	str      r4, [r0, #8]             ; 0204156C 084080e5
	ldr      r0, [r5, #8]             ; 02041570 080095e5
	ldr      r0, [r0, #0xc]           ; 02041574 0c0090e5
	bl       Sub_02035FE4             ; 02041578 99d2ffeb
	ldr      r0, [r5, #8]             ; 0204157C 080095e5
	str      r4, [r0, #0xc]           ; 02041580 0c4080e5
	ldr      r0, [r5, #8]             ; 02041584 080095e5
	bl       Sub_02035FE4             ; 02041588 95d2ffeb
	str      r4, [r5, #8]             ; 0204158C 084085e5
.loc_02041590:
	ldr      r0, [r5, #0xc]           ; 02041590 0c0095e5
	cmp      r0, #0                   ; 02041594 000050e3
	beq      .loc_02041618            ; 02041598 1e00000a
	ldr      r0, [r0, #8]             ; 0204159C 080090e5
	bl       Sub_02035FE4             ; 020415A0 8fd2ffeb
	ldr      r0, [r5, #0xc]           ; 020415A4 0c0095e5
	mov      r4, #0                   ; 020415A8 0040a0e3
	str      r4, [r0, #8]             ; 020415AC 084080e5
	ldr      r0, [r5, #0xc]           ; 020415B0 0c0095e5
	ldr      r0, [r0, #0xc]           ; 020415B4 0c0090e5
	bl       Sub_02035FE4             ; 020415B8 89d2ffeb
	ldr      r0, [r5, #0xc]           ; 020415BC 0c0095e5
	str      r4, [r0, #0xc]           ; 020415C0 0c4080e5
	ldr      r0, [r5, #0xc]           ; 020415C4 0c0095e5
	ldr      r0, [r0, #0x10]          ; 020415C8 100090e5
	bl       Sub_02035FE4             ; 020415CC 84d2ffeb
	ldr      r0, [r5, #0xc]           ; 020415D0 0c0095e5
	str      r4, [r0, #0x10]          ; 020415D4 104080e5
	ldr      r0, [r5, #0xc]           ; 020415D8 0c0095e5
	ldr      r0, [r0, #0x14]          ; 020415DC 140090e5
	bl       Sub_02035FE4             ; 020415E0 7fd2ffeb
	ldr      r0, [r5, #0xc]           ; 020415E4 0c0095e5
	str      r4, [r0, #0x14]          ; 020415E8 144080e5
	ldr      r0, [r5, #0xc]           ; 020415EC 0c0095e5
	ldr      r0, [r0, #0x38]          ; 020415F0 380090e5
	cmp      r0, #0                   ; 020415F4 000050e3
	beq      .loc_02041608            ; 020415F8 0200000a
	bl       Sub_02033BA8             ; 020415FC 69c9ffeb
	ldr      r0, [r5, #0xc]           ; 02041600 0c0095e5
	str      r4, [r0, #0x38]          ; 02041604 384080e5
.loc_02041608:
	ldr      r0, [r5, #0xc]           ; 02041608 0c0095e5
	bl       Sub_02035FE4             ; 0204160C 74d2ffeb
	mov      r0, #0                   ; 02041610 0000a0e3
	str      r0, [r5, #0xc]           ; 02041614 0c0085e5
.loc_02041618:
	mov      r0, r5                   ; 02041618 0500a0e1
	bl       Sub_0203F250             ; 0204161C 0bf7ffeb
	ldr      r0, [r5, #0x14]          ; 02041620 140095e5
	bl       Sub_02035FE4             ; 02041624 6ed2ffeb
	mov      r4, #0                   ; 02041628 0040a0e3
	ldr      r0, [r5, #0x1c]          ; 0204162C 1c0095e5
	str      r4, [r5, #0x14]          ; 02041630 144085e5
	bl       Sub_02035FE4             ; 02041634 6ad2ffeb
	str      r4, [r5, #0x1c]          ; 02041638 1c4085e5
	pop      {r3, r4, r5, pc}         ; 0204163C 3880bde8


Sub_02041640::
; General logic (not yet identified)
; arm at 0x02041640, 0x50 bytes
; calls: Sub_02034000
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02041640 38402de9
	ldr      r4, [r0]                 ; 02041644 004090e5
	mov      r5, #0                   ; 02041648 0050a0e3
	str      r5, [r4, #0x5d0]         ; 0204164C d05584e5
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 02041650 2c009fe5
	str      r5, [r4, #0x5cc]         ; 02041654 cc5584e5
	str      r0, [sp]                 ; 02041658 00008de5
	; func pointer
	ldr      r2, [pc, #0x24]          ; 0204165C 24209fe5
	; func pointer
	ldr      r3, [pc, #0x24]          ; 02041660 24309fe5
	mov      r0, #0x20                ; 02041664 2000a0e3
	mov      r1, #4                   ; 02041668 0410a0e3
	bl       Sub_02034000             ; 0204166C 63caffeb
	cmp      r0, #0                   ; 02041670 000050e3
	movne    r5, #1                   ; 02041674 0150a013
	str      r0, [r4, #0x5c8]         ; 02041678 c80584e5
	mov      r0, r5                   ; 0204167C 0500a0e1
	pop      {r3, r4, r5, pc}         ; 02041680 3880bde8
	; func pointer -> Sub_02041548
	.word    0x02041548          ; 02041684
	; func pointer -> Sub_02041524
	.word    0x02041524          ; 02041688
	; func pointer -> Sub_02041538
	.word    0x02041538          ; 0204168C


GamespySub_02041690::
; References strings: "\npr\" | "Unexpected data was received from the se" | "\profileid\"
; arm at 0x02041690, 0x170 bytes, class: filesys
; calls: Sub_020446F4, Strlen_0201EC70, Sub_02044AC8, Sub_0203B9A8, Sub_020447D0, Sub_020201C0, Sub_02035FB4, Sub_02044AEC ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02041690 f0412de9
	sub      sp, sp, #0x20            ; 02041694 20d04de2
	mov      r8, r2                   ; 02041698 0280a0e1
	mov      r4, #1                   ; 0204169C 0140a0e3
	mov      r5, r1                   ; 020416A0 0150a0e1
	mov      r1, r8                   ; 020416A4 0810a0e1
	mov      r2, r4                   ; 020416A8 0420a0e1
	mov      r6, r0                   ; 020416AC 0060a0e1
	bl       Sub_020446F4             ; 020416B0 0f0c00eb
	cmp      r0, #0                   ; 020416B4 000050e3
	addne    sp, sp, #0x20            ; 020416B8 20d08d12
	movne    r0, #4                   ; 020416BC 0400a013
	popne    {r4, r5, r6, r7, r8, pc} ; 020416C0 f081bd18
	; string "\npr\"
	ldr      r1, [pc, #0x124]         ; 020416C4 24119fe5
	mov      r0, r8                   ; 020416C8 0800a0e1
	mov      r2, #5                   ; 020416CC 0520a0e3
	bl       Strlen_0201EC70          ; 020416D0 6675ffeb
	cmp      r0, #0                   ; 020416D4 000050e3
	beq      .loc_0204170C            ; 020416D8 0b00000a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0x110]         ; 020416DC 10219fe5
	mov      r0, r6                   ; 020416E0 0600a0e1
	mov      r1, r4                   ; 020416E4 0410a0e1
	bl       Sub_02044AC8             ; 020416E8 f60c00eb
	mov      r5, #3                   ; 020416EC 0350a0e3
	mov      r0, r6                   ; 020416F0 0600a0e1
	mov      r1, r5                   ; 020416F4 0510a0e1
	mov      r2, r4                   ; 020416F8 0420a0e1
	bl       Sub_0203B9A8             ; 020416FC a9e8ffeb
	add      sp, sp, #0x20            ; 02041700 20d08de2
	mov      r0, r5                   ; 02041704 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02041708 f081bde8
.loc_0204170C:
	add      r7, sp, #0x10            ; 0204170C 10708de2
	; string "\profileid\"
	ldr      r1, [pc, #0xe0]          ; 02041710 e0109fe5
	mov      r0, r8                   ; 02041714 0800a0e1
	mov      r2, r7                   ; 02041718 0720a0e1
	mov      r3, #0x10                ; 0204171C 1030a0e3
	bl       Sub_020447D0             ; 02041720 2a0c00eb
	cmp      r0, #0                   ; 02041724 000050e3
	bne      .loc_0204175C            ; 02041728 0b00001a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0xc0]          ; 0204172C c0209fe5
	mov      r0, r6                   ; 02041730 0600a0e1
	mov      r1, r4                   ; 02041734 0410a0e1
	bl       Sub_02044AC8             ; 02041738 e20c00eb
	mov      r5, #3                   ; 0204173C 0350a0e3
	mov      r0, r6                   ; 02041740 0600a0e1
	mov      r1, r5                   ; 02041744 0510a0e1
	mov      r2, r4                   ; 02041748 0420a0e1
	bl       Sub_0203B9A8             ; 0204174C 95e8ffeb
	add      sp, sp, #0x20            ; 02041750 20d08de2
	mov      r0, r5                   ; 02041754 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02041758 f081bde8
.loc_0204175C:
	mov      r0, r7                   ; 0204175C 0700a0e1
	bl       Sub_020201C0             ; 02041760 967affeb
	ldr      r2, [r5, #0xc]           ; 02041764 0c2095e5
	ldr      r1, [r5, #0x10]          ; 02041768 101095e5
	mov      r8, r0                   ; 0204176C 0080a0e1
	str      r2, [sp, #8]             ; 02041770 08208de5
	str      r1, [sp, #0xc]           ; 02041774 0c108de5
	cmp      r2, #0                   ; 02041778 000052e3
	add      r7, sp, #8               ; 0204177C 08708de2
	beq      .loc_020417D8            ; 02041780 1400000a
	mov      r0, #8                   ; 02041784 0800a0e3
	bl       Sub_02035FB4             ; 02041788 09d2ffeb
	movs     r3, r0                   ; 0204178C 0030b0e1
	bne      .loc_020417AC            ; 02041790 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x60]          ; 02041794 60109fe5
	mov      r0, r6                   ; 02041798 0600a0e1
	bl       Sub_02044AEC             ; 0204179C d20c00eb
	add      sp, sp, #0x20            ; 020417A0 20d08de2
	mov      r0, r4                   ; 020417A4 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020417A8 f081bde8
.loc_020417AC:
	str      r8, [r3, #4]             ; 020417AC 048083e5
	mov      r1, #0                   ; 020417B0 0010a0e3
	str      r1, [r3]                 ; 020417B4 001083e5
	str      r5, [sp]                 ; 020417B8 00508de5
	str      r1, [sp, #4]             ; 020417BC 04108de5
	mov      r0, r6                   ; 020417C0 0600a0e1
	ldm      r7, {r1, r2}             ; 020417C4 060097e8
	bl       Sub_0203BA2C             ; 020417C8 97e8ffeb
	cmp      r0, #0                   ; 020417CC 000050e3
	addne    sp, sp, #0x20            ; 020417D0 20d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020417D4 f081bd18
.loc_020417D8:
	mov      r0, r6                   ; 020417D8 0600a0e1
	mov      r1, r5                   ; 020417DC 0510a0e1
	bl       Sub_0203FD6C             ; 020417E0 61f9ffeb
	mov      r0, #0                   ; 020417E4 0000a0e3
	add      sp, sp, #0x20            ; 020417E8 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020417EC f081bde8
	; ptr to string "\npr\"
	.word    0x0214DB10          ; 020417F0
	; ptr to string "Unexpected data was received from the server."
	.word    0x0214DB18          ; 020417F4
	; ptr to string "\profileid\"
	.word    0x0214DB48          ; 020417F8
	; ptr to string "Out of memory."
	.word    0x0214DB54          ; 020417FC


GamespySub_02041800::
; General logic (not yet identified)
; arm at 0x02041800, 0xB8 bytes
; calls: Sub_020418B8, Sub_0203413C
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02041800 f8412de9
	sub      sp, sp, #0x24            ; 02041804 24d04de2
	mov      r8, r0                   ; 02041808 0080a0e1
	mov      r7, r1                   ; 0204180C 0170a0e1
	cmp      r7, #0                   ; 02041810 000057e3
	ldr      r5, [r8]                 ; 02041814 005098e5
	addle    sp, sp, #0x24            ; 02041818 24d08dd2
	movle    r0, #0                   ; 0204181C 0000a0d3
	pople    {r3, r4, r5, r6, r7, r8, pc} ; 02041820 f881bdd8
	add      r4, sp, #0               ; 02041824 00408de2
	mov      r2, r4                   ; 02041828 0420a0e1
	bl       Sub_020418B8             ; 0204182C 210000eb
	cmp      r0, #0                   ; 02041830 000050e3
	ldrne    r0, [sp]                 ; 02041834 00009d15
	addne    sp, sp, #0x24            ; 02041838 24d08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 0204183C f881bd18
	mov      r6, #0                   ; 02041840 0060a0e3
	add      r3, sp, #4               ; 02041844 04308de2
	mov      r2, r3                   ; 02041848 0320a0e1
	mov      r0, r6                   ; 0204184C 0600a0e1
	mov      r1, r6                   ; 02041850 0610a0e1
	stm      r2!, {r0, r1}            ; 02041854 0300a2e8
	stm      r2!, {r0, r1}            ; 02041858 0300a2e8
	stm      r2!, {r0, r1}            ; 0204185C 0300a2e8
	stm      r2, {r0, r1}             ; 02041860 030082e8
	str      r7, [sp, #4]             ; 02041864 04708de5
	str      r6, [sp, #8]             ; 02041868 08608de5
	str      r6, [sp, #0x14]          ; 0204186C 14608de5
	str      r6, [sp, #0x18]          ; 02041870 18608de5
	str      r6, [sp, #0x20]          ; 02041874 20608de5
	str      r6, [sp, #0x1c]          ; 02041878 1c608de5
	ldr      r0, [r5, #0x5c8]         ; 0204187C c80595e5
	mov      r1, r3                   ; 02041880 0310a0e1
	bl       Sub_0203413C             ; 02041884 2ccaffeb
	ldr      r1, [r5, #0x5cc]         ; 02041888 cc1595e5
	mov      r0, r8                   ; 0204188C 0800a0e1
	add      r3, r1, #1               ; 02041890 013081e2
	mov      r1, r7                   ; 02041894 0710a0e1
	mov      r2, r4                   ; 02041898 0420a0e1
	str      r3, [r5, #0x5cc]         ; 0204189C cc3585e5
	bl       Sub_020418B8             ; 020418A0 040000eb
	cmp      r0, #0                   ; 020418A4 000050e3
	ldrne    r6, [sp]                 ; 020418A8 00609d15
	mov      r0, r6                   ; 020418AC 0600a0e1
	add      sp, sp, #0x24            ; 020418B0 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020418B4 f881bde8


Sub_020418B8::
; General logic (not yet identified)
; arm at 0x020418B8, 0x3C bytes
; calls: Sub_0203421C
; called from 13 known site(s)
	.arm
	push     {r4, lr}                 ; 020418B8 10402de9
	sub      sp, sp, #0x20            ; 020418BC 20d04de2
	ldr      r0, [r0]                 ; 020418C0 000090e5
	mov      r4, r2                   ; 020418C4 0240a0e1
	str      r1, [sp]                 ; 020418C8 00108de5
	ldr      r0, [r0, #0x5c8]         ; 020418CC c80590e5
	add      r1, sp, #0               ; 020418D0 00108de2
	bl       Sub_0203421C             ; 020418D4 50caffeb
	cmp      r4, #0                   ; 020418D8 000054e3
	strne    r0, [r4]                 ; 020418DC 00008415
	cmp      r0, #0                   ; 020418E0 000050e3
	movne    r0, #1                   ; 020418E4 0100a013
	moveq    r0, #0                   ; 020418E8 0000a003
	add      sp, sp, #0x20            ; 020418EC 20d08de2
	pop      {r4, pc}                 ; 020418F0 1080bde8


GamespySub_020418F4::
; References strings: "\dpr\" | "Unexpected data was received from the se" | "Out of memory."
; arm at 0x020418F4, 0x118 bytes, class: filesys
; calls: Sub_020446F4, Strlen_0201EC70, Sub_02044AC8, Sub_0203B9A8, Sub_02035FB4, Sub_02044AEC, Sub_0203BA2C, Sub_0203FD6C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020418F4 f0412de9
	sub      sp, sp, #0x10            ; 020418F8 10d04de2
	mov      r5, r0                   ; 020418FC 0050a0e1
	mov      r6, r2                   ; 02041900 0260a0e1
	mov      r7, #1                   ; 02041904 0170a0e3
	mov      r4, r1                   ; 02041908 0140a0e1
	mov      r1, r6                   ; 0204190C 0610a0e1
	mov      r2, r7                   ; 02041910 0720a0e1
	ldr      r8, [r5]                 ; 02041914 008095e5
	bl       Sub_020446F4             ; 02041918 750b00eb
	cmp      r0, #0                   ; 0204191C 000050e3
	addne    sp, sp, #0x10            ; 02041920 10d08d12
	movne    r0, #4                   ; 02041924 0400a013
	popne    {r4, r5, r6, r7, r8, pc} ; 02041928 f081bd18
	; string "\dpr\"
	ldr      r1, [pc, #0xcc]          ; 0204192C cc109fe5
	mov      r0, r6                   ; 02041930 0600a0e1
	mov      r2, #5                   ; 02041934 0520a0e3
	bl       Strlen_0201EC70          ; 02041938 cc74ffeb
	cmp      r0, #0                   ; 0204193C 000050e3
	beq      .loc_02041974            ; 02041940 0b00000a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0xb8]          ; 02041944 b8209fe5
	mov      r0, r5                   ; 02041948 0500a0e1
	mov      r1, r7                   ; 0204194C 0710a0e1
	bl       Sub_02044AC8             ; 02041950 5c0c00eb
	mov      r4, #3                   ; 02041954 0340a0e3
	mov      r0, r5                   ; 02041958 0500a0e1
	mov      r1, r4                   ; 0204195C 0410a0e1
	mov      r2, r7                   ; 02041960 0720a0e1
	bl       Sub_0203B9A8             ; 02041964 0fe8ffeb
	add      sp, sp, #0x10            ; 02041968 10d08de2
	mov      r0, r4                   ; 0204196C 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02041970 f081bde8
.loc_02041974:
	ldr      r1, [r4, #0xc]           ; 02041974 0c1094e5
	ldr      r0, [r4, #0x10]          ; 02041978 100094e5
	str      r1, [sp, #8]             ; 0204197C 08108de5
	str      r0, [sp, #0xc]           ; 02041980 0c008de5
	cmp      r1, #0                   ; 02041984 000051e3
	add      r6, sp, #8               ; 02041988 08608de2
	beq      .loc_020419E8            ; 0204198C 1500000a
	mov      r0, #8                   ; 02041990 0800a0e3
	bl       Sub_02035FB4             ; 02041994 86d1ffeb
	movs     r3, r0                   ; 02041998 0030b0e1
	bne      .loc_020419B8            ; 0204199C 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x60]          ; 020419A0 60109fe5
	mov      r0, r5                   ; 020419A4 0500a0e1
	bl       Sub_02044AEC             ; 020419A8 4f0c00eb
	add      sp, sp, #0x10            ; 020419AC 10d08de2
	mov      r0, r7                   ; 020419B0 0700a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020419B4 f081bde8
.loc_020419B8:
	ldr      r0, [r8, #0x1a0]         ; 020419B8 a00198e5
	mov      r1, #0                   ; 020419BC 0010a0e3
	str      r0, [r3, #4]             ; 020419C0 040083e5
	str      r1, [r3]                 ; 020419C4 001083e5
	str      r4, [sp]                 ; 020419C8 00408de5
	str      r1, [sp, #4]             ; 020419CC 04108de5
	mov      r0, r5                   ; 020419D0 0500a0e1
	ldm      r6, {r1, r2}             ; 020419D4 060096e8
	bl       Sub_0203BA2C             ; 020419D8 13e8ffeb
	cmp      r0, #0                   ; 020419DC 000050e3
	addne    sp, sp, #0x10            ; 020419E0 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020419E4 f081bd18
.loc_020419E8:
	mov      r0, r5                   ; 020419E8 0500a0e1
	mov      r1, r4                   ; 020419EC 0410a0e1
	bl       Sub_0203FD6C             ; 020419F0 ddf8ffeb
	mov      r0, #0                   ; 020419F4 0000a0e3
	add      sp, sp, #0x10            ; 020419F8 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020419FC f081bde8
	; ptr to string "\dpr\"
	.word    0x0214DB64          ; 02041A00
	; ptr to string "Unexpected data was received from the server."
	.word    0x0214DB18          ; 02041A04
	; ptr to string "Out of memory."
	.word    0x0214DB54          ; 02041A08


GamespySub_02041A0C::
; General logic (not yet identified)
; arm at 0x02041A0C, 0x34 bytes
; calls: Sub_020418B8, Sub_020341AC
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02041A0C 18402de9
	sub      sp, sp, #4               ; 02041A10 04d04de2
	add      r2, sp, #0               ; 02041A14 00208de2
	ldr      r4, [r0]                 ; 02041A18 004090e5
	bl       Sub_020418B8             ; 02041A1C a5ffffeb
	cmp      r0, #0                   ; 02041A20 000050e3
	addeq    sp, sp, #4               ; 02041A24 04d08d02
	popeq    {r3, r4, pc}             ; 02041A28 1880bd08
	ldr      r0, [r4, #0x5c8]         ; 02041A2C c80594e5
	ldr      r1, [sp]                 ; 02041A30 00109de5
	bl       Sub_020341AC             ; 02041A34 dcc9ffeb
	add      sp, sp, #4               ; 02041A38 04d08de2
	pop      {r3, r4, pc}             ; 02041A3C 1880bde8


Sub_02041A40::
; Leaf function (calls nothing)
; arm at 0x02041A40, 0x14 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [r0]                 ; 02041A40 000090e5
	; func pointer
	ldr      ip, [pc, #4]             ; 02041A44 04c09fe5
	ldr      r0, [r0, #0x5c8]         ; 02041A48 c80590e5
	bx       ip                       ; 02041A4C 1cff2fe1
	; func pointer -> Sub_020341AC
	.word    0x020341AC          ; 02041A50


Sub_02041A54::
; General logic (not yet identified)
; arm at 0x02041A54, 0x60 bytes
; calls: Sub_0201EB5C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02041A54 70402de9
	mov      r6, r1                   ; 02041A58 0160a0e1
	ldr      r4, [r6, #0x10]          ; 02041A5C 104096e5
	mov      r5, r2                   ; 02041A60 0250a0e1
	cmp      r4, #0                   ; 02041A64 000054e3
	beq      .loc_02041AAC            ; 02041A68 0f00000a
	ldr      r0, [r5]                 ; 02041A6C 000095e5
	ldr      r1, [r4]                 ; 02041A70 001094e5
	bl       Sub_0201EB5C             ; 02041A74 3874ffeb
	cmp      r0, #0                   ; 02041A78 000050e3
	bne      .loc_02041AAC            ; 02041A7C 0a00001a
	ldr      r0, [r5, #4]             ; 02041A80 040095e5
	ldr      r1, [r4, #8]             ; 02041A84 081094e5
	bl       Sub_0201EB5C             ; 02041A88 3374ffeb
	cmp      r0, #0                   ; 02041A8C 000050e3
	bne      .loc_02041AAC            ; 02041A90 0500001a
	ldr      r1, [r5, #8]             ; 02041A94 081095e5
	mov      r0, #1                   ; 02041A98 0100a0e3
	str      r6, [r1]                 ; 02041A9C 006081e5
	str      r0, [r5, #0xc]           ; 02041AA0 0c0085e5
	mov      r0, #0                   ; 02041AA4 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02041AA8 7080bde8
.loc_02041AAC:
	mov      r0, #1                   ; 02041AAC 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02041AB0 7080bde8


GamespySub_02041AB4::
; General logic (not yet identified)
; arm at 0x02041AB4, 0x48 bytes
; calls: Sub_02041B18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02041AB4 38402de9
	sub      sp, sp, #0x10            ; 02041AB8 10d04de2
	str      r1, [sp]                 ; 02041ABC 00108de5
	mov      r4, #0                   ; 02041AC0 0040a0e3
	str      r2, [sp, #4]             ; 02041AC4 04208de5
	mov      r5, r3                   ; 02041AC8 0350a0e1
	; func pointer
	ldr      r1, [pc, #0x24]          ; 02041ACC 24109fe5
	add      r2, sp, #0               ; 02041AD0 00208de2
	str      r4, [sp, #0xc]           ; 02041AD4 0c408de5
	str      r5, [sp, #8]             ; 02041AD8 08508de5
	bl       Sub_02041B18             ; 02041ADC 0d0000eb
	ldr      r0, [sp, #0xc]           ; 02041AE0 0c009de5
	cmp      r0, #0                   ; 02041AE4 000050e3
	streq    r4, [r5]                 ; 02041AE8 00408505
	mov      r0, #0                   ; 02041AEC 0000a0e3
	add      sp, sp, #0x10            ; 02041AF0 10d08de2
	pop      {r3, r4, r5, pc}         ; 02041AF4 3880bde8
	; func pointer -> Sub_02041A54
	.word    0x02041A54          ; 02041AF8


Sub_02041AFC::
; Leaf function (calls nothing)
; arm at 0x02041AFC, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02041AFC 08402de9
	mov      ip, r0                   ; 02041B00 00c0a0e1
	ldr      r2, [r1, #8]             ; 02041B04 082091e5
	ldm      r1, {r0, r3}             ; 02041B08 090091e8
	mov      r1, ip                   ; 02041B0C 0c10a0e1
	blx      r3                       ; 02041B10 33ff2fe1
	pop      {r3, pc}                 ; 02041B14 0880bde8


Sub_02041B18::
; General logic (not yet identified)
; arm at 0x02041B18, 0x40 bytes
; calls: Sub_020342D4
; called from 5 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02041B18 00402de9
	sub      sp, sp, #0xc             ; 02041B1C 0cd04de2
	ldr      r3, [r0]                 ; 02041B20 003090e5
	str      r1, [sp, #4]             ; 02041B24 04108de5
	str      r2, [sp, #8]             ; 02041B28 08208de5
	str      r0, [sp]                 ; 02041B2C 00008de5
	ldr      r0, [r3, #0x5c8]         ; 02041B30 c80593e5
	; func pointer
	ldr      r1, [pc, #0x18]          ; 02041B34 18109fe5
	add      r2, sp, #0               ; 02041B38 00208de2
	bl       Sub_020342D4             ; 02041B3C e4c9ffeb
	cmp      r0, #0                   ; 02041B40 000050e3
	moveq    r0, #1                   ; 02041B44 0100a003
	movne    r0, #0                   ; 02041B48 0000a013
	add      sp, sp, #0xc             ; 02041B4C 0cd08de2
	ldm      sp!, {pc}                ; 02041B50 0080bde8
	; func pointer -> Sub_02041AFC
	.word    0x02041AFC          ; 02041B54


Sub_02041B58::
; Leaf function (calls nothing)
; arm at 0x02041B58, 0x50 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r1, #8]             ; 02041B58 080091e5
	cmp      r0, #0                   ; 02041B5C 000050e3
	beq      .loc_02041B7C            ; 02041B60 0500000a
	ldr      r3, [r2]                 ; 02041B64 003092e5
	ldr      r0, [r0]                 ; 02041B68 000090e5
	cmp      r3, r0                   ; 02041B6C 000053e1
	streq    r1, [r2, #4]             ; 02041B70 04108205
	moveq    r0, #0                   ; 02041B74 0000a003
	bxeq     lr                       ; 02041B78 1eff2f01
.loc_02041B7C:
	ldr      r0, [r1, #0xc]           ; 02041B7C 0c0091e5
	cmp      r0, #0                   ; 02041B80 000050e3
	beq      .loc_02041BA0            ; 02041B84 0500000a
	ldr      r3, [r2]                 ; 02041B88 003092e5
	ldr      r0, [r0]                 ; 02041B8C 000090e5
	cmp      r3, r0                   ; 02041B90 000053e1
	streq    r1, [r2, #4]             ; 02041B94 04108205
	moveq    r0, #0                   ; 02041B98 0000a003
	bxeq     lr                       ; 02041B9C 1eff2f01
.loc_02041BA0:
	mov      r0, #1                   ; 02041BA0 0100a0e3
	bx       lr                       ; 02041BA4 1eff2fe1


Sub_02041BA8::
; General logic (not yet identified)
; arm at 0x02041BA8, 0x30 bytes
; calls: Sub_02041B18
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02041BA8 08402de9
	sub      sp, sp, #8               ; 02041BAC 08d04de2
	str      r1, [sp]                 ; 02041BB0 00108de5
	mov      r3, #0                   ; 02041BB4 0030a0e3
	; func pointer
	ldr      r1, [pc, #0x14]          ; 02041BB8 14109fe5
	add      r2, sp, #0               ; 02041BBC 00208de2
	str      r3, [sp, #4]             ; 02041BC0 04308de5
	bl       Sub_02041B18             ; 02041BC4 d3ffffeb
	ldr      r0, [sp, #4]             ; 02041BC8 04009de5
	add      sp, sp, #8               ; 02041BCC 08d08de2
	pop      {r3, pc}                 ; 02041BD0 0880bde8
	; func pointer -> Sub_02041B58
	.word    0x02041B58          ; 02041BD4


GamespySub_02041BD8::
; General logic (not yet identified)
; arm at 0x02041BD8, 0x30 bytes
; calls: Sub_02035FE4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02041BD8 38402de9
	mov      r5, r0                   ; 02041BDC 0050a0e1
	ldr      r0, [r5, #0xc]           ; 02041BE0 0c0095e5
	bl       Sub_02035FE4             ; 02041BE4 fed0ffeb
	mov      r4, #0                   ; 02041BE8 0040a0e3
	ldr      r0, [r5, #8]             ; 02041BEC 080095e5
	str      r4, [r5, #0xc]           ; 02041BF0 0c4085e5
	bl       Sub_02035FE4             ; 02041BF4 fad0ffeb
	mov      r0, r5                   ; 02041BF8 0500a0e1
	str      r4, [r5, #8]             ; 02041BFC 084085e5
	bl       Sub_02035FE4             ; 02041C00 f7d0ffeb
	pop      {r3, r4, r5, pc}         ; 02041C04 3880bde8


GamespySub_02041C08::
; General logic (not yet identified)
; arm at 0x02041C08, 0x54 bytes
; calls: Sub_02035FE4, Sub_02033BA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02041C08 38402de9
	mov      r5, r0                   ; 02041C0C 0050a0e1
	ldr      r0, [r5, #8]             ; 02041C10 080095e5
	bl       Sub_02035FE4             ; 02041C14 f2d0ffeb
	mov      r4, #0                   ; 02041C18 0040a0e3
	ldr      r0, [r5, #0xc]           ; 02041C1C 0c0095e5
	str      r4, [r5, #8]             ; 02041C20 084085e5
	bl       Sub_02035FE4             ; 02041C24 eed0ffeb
	ldr      r0, [r5, #0x10]          ; 02041C28 100095e5
	str      r4, [r5, #0xc]           ; 02041C2C 0c4085e5
	bl       Sub_02035FE4             ; 02041C30 ebd0ffeb
	ldr      r0, [r5, #0x14]          ; 02041C34 140095e5
	str      r4, [r5, #0x10]          ; 02041C38 104085e5
	bl       Sub_02035FE4             ; 02041C3C e8d0ffeb
	ldr      r0, [r5, #0x38]          ; 02041C40 380095e5
	str      r4, [r5, #0x14]          ; 02041C44 144085e5
	bl       Sub_02033BA8             ; 02041C48 d6c7ffeb
	mov      r0, r5                   ; 02041C4C 0500a0e1
	str      r4, [r5, #0x38]          ; 02041C50 384085e5
	bl       Sub_02035FE4             ; 02041C54 e2d0ffeb
	pop      {r3, r4, r5, pc}         ; 02041C58 3880bde8


Sub_02041C5C::
; Leaf function (calls nothing)
; arm at 0x02041C5C, 0x40 bytes
; called from 4 known site(s)
	.arm
	cmp      r0, #0                   ; 02041C5C 000050e3
	beq      .loc_02041C94            ; 02041C60 0b00000a
	ldr      r1, [r0, #0x10]          ; 02041C64 101090e5
	cmp      r1, #0                   ; 02041C68 000051e3
	ldreq    r1, [r0, #8]             ; 02041C6C 08109005
	cmpeq    r1, #0                   ; 02041C70 00005103
	ldreq    r1, [r0, #0xc]           ; 02041C74 0c109005
	cmpeq    r1, #0                   ; 02041C78 00005103
	ldreq    r1, [r0, #0x1c]          ; 02041C7C 1c109005
	cmpeq    r1, #0                   ; 02041C80 00005103
	ldreq    r0, [r0, #0x14]          ; 02041C84 14009005
	cmpeq    r0, #0                   ; 02041C88 00005003
	moveq    r0, #1                   ; 02041C8C 0100a003
	bxeq     lr                       ; 02041C90 1eff2f01
.loc_02041C94:
	mov      r0, #0                   ; 02041C94 0000a0e3
	bx       lr                       ; 02041C98 1eff2fe1

