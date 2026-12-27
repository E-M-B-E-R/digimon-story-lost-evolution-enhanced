; spi/spi_0238CE68.s  0x0238CE68-0x0238D324  (spi)
; SPI bus (touch screen, firmware, power management chip). Categories are heuristic.

	.text


Spi_0238CE68::
; Accesses hardware: KEYINPUT/KEYCNT; SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238CE68, 0xE4 bytes, class: spi
; calls: Sub_0238708C, Spi_0238CF4C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238CE68 70402de9
	; HW: KEYINPUT/KEYCNT
	ldr      r4, [pc, #0xc0]          ; 0238CE6C c0409fe5
	mov      r0, #0x8000              ; 0238CE70 0209a0e3
	bl       Sub_0238708C             ; 0238CE74 84e8ffeb
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0xb8]          ; 0238CE78 b8209fe5
.loc_0238CE7C:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238CE7C b000d2e1
	tst      r0, #0x80                ; 0238CE80 800010e3
	bne      .loc_0238CE7C            ; 0238CE84 fcffff1a
	ldr      r1, [pc, #0xac]          ; 0238CE88 ac109fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0xac]          ; 0238CE8C ac009fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238CE90 b010c2e1
	mov      r1, #0x84                ; 0238CE94 8410a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238CE98 b010c0e1
	sub      r5, r0, #2               ; 0238CE9C 025040e2
.loc_0238CEA0:
	ldrh     r0, [r5]                 ; 0238CEA0 b000d5e1
	tst      r0, #0x80                ; 0238CEA4 800010e3
	bne      .loc_0238CEA0            ; 0238CEA8 fcffff1a
	bl       Spi_0238CF4C             ; 0238CEAC 260000eb
	ldr      r6, [pc, #0x8c]          ; 0238CEB0 8c609fe5
	strh     r6, [r5]                 ; 0238CEB4 b060c5e1
	bl       Spi_0238CF4C             ; 0238CEB8 230000eb
	ldr      r0, [pc, #0x84]          ; 0238CEBC 84009fe5
	ldrh     r0, [r0]                 ; 0238CEC0 b000d0e1
	cmp      r0, #0                   ; 0238CEC4 000050e3
	bne      .loc_0238CEE0            ; 0238CEC8 0400001a
	; HW: KEYINPUT/KEYCNT
	ldrh     r0, [r4]                 ; 0238CECC b000d4e1
	tst      r0, #0x40                ; 0238CED0 400010e3
	moveq    r0, #1                   ; 0238CED4 0100a003
	movne    r0, #0                   ; 0238CED8 0000a013
	b        .loc_0238CF2C            ; 0238CEDC 120000ea
.loc_0238CEE0:
	; HW: KEYINPUT/KEYCNT
	ldrh     r0, [r4]                 ; 0238CEE0 b000d4e1
	tst      r0, #0x40                ; 0238CEE4 400010e3
	moveq    r0, #1                   ; 0238CEE8 0100a003
	beq      .loc_0238CF2C            ; 0238CEEC 0e00000a
	add      r0, r6, #0x800           ; 0238CEF0 020b86e2
	strh     r0, [r5]                 ; 0238CEF4 b000c5e1
	mov      r0, #0x84                ; 0238CEF8 8400a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4, #0x8c]          ; 0238CEFC bc08c4e1
.loc_0238CF00:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r4, #0x8a]          ; 0238CF00 ba08d4e1
	tst      r0, #0x80                ; 0238CF04 800010e3
	bne      .loc_0238CF00            ; 0238CF08 fcffff1a
	bl       Spi_0238CF4C             ; 0238CF0C 0e0000eb
	ldr      r0, [pc, #0x2c]          ; 0238CF10 2c009fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4, #0x8a]          ; 0238CF14 ba08c4e1
	bl       Spi_0238CF4C             ; 0238CF18 0b0000eb
	; HW: KEYINPUT/KEYCNT
	ldrh     r0, [r4]                 ; 0238CF1C b000d4e1
	tst      r0, #0x40                ; 0238CF20 400010e3
	movne    r0, #0                   ; 0238CF24 0000a013
	moveq    r0, #2                   ; 0238CF28 0200a003
.loc_0238CF2C:
	pop      {r4, r5, r6, lr}         ; 0238CF2C 7040bde8
	bx       lr                       ; 0238CF30 1eff2fe1
	; HW: KEYINPUT/KEYCNT
	.word    0x04000136          ; 0238CF34
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238CF38
	.word    0x00008A01          ; 0238CF3C
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238CF40
	.word    0x00008201          ; 0238CF44
	.word    0x03809CDC          ; 0238CF48


Spi_0238CF4C::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238CF4C, 0x24 bytes, class: spi
; called from 3 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x18]          ; 0238CF4C 18009fe5
	mov      r1, #0                   ; 0238CF50 0010a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238CF54 b010c0e1
	sub      r1, r0, #2               ; 0238CF58 021040e2
.loc_0238CF5C:
	ldrh     r0, [r1]                 ; 0238CF5C b000d1e1
	tst      r0, #0x80                ; 0238CF60 800010e3
	bne      .loc_0238CF5C            ; 0238CF64 fcffff1a
	bx       lr                       ; 0238CF68 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238CF6C


Spi_0238CF70::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238CF70, 0x1E4 bytes, class: spi
; calls: Spi_0238CF4C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0238CF70 f0432de9
	sub      sp, sp, #0x14            ; 0238CF74 14d04de2
	mov      r5, r3                   ; 0238CF78 0350a0e1
	; HW: SPI bus (touch/firmware/power)
	ldr      r3, [pc, #0x1bc]         ; 0238CF7C bc319fe5
	cmp      r2, #0                   ; 0238CF80 000052e3
	moveq    sb, #0xd1                ; 0238CF84 d190a003
	moveq    r4, #1                   ; 0238CF88 0140a003
	add      r8, sp, #0               ; 0238CF8C 00808de2
	mov      r7, r0                   ; 0238CF90 0070a0e1
	mov      r6, r1                   ; 0238CF94 0160a0e1
	mov      r2, #0                   ; 0238CF98 0020a0e3
	movne    sb, #0x91                ; 0238CF9C 9190a013
	movne    r4, #2                   ; 0238CFA0 0240a013
.loc_0238CFA4:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r3]                 ; 0238CFA4 b000d3e1
	tst      r0, #0x80                ; 0238CFA8 800010e3
	bne      .loc_0238CFA4            ; 0238CFAC fcffff1a
	ldr      r1, [pc, #0x18c]         ; 0238CFB0 8c119fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x18c]         ; 0238CFB4 8c019fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r3]                 ; 0238CFB8 b010c3e1
	and      sb, sb, #0xff            ; 0238CFBC ff9009e2
	; HW: SPI bus (touch/firmware/power)
	strh     sb, [r0]                 ; 0238CFC0 b090c0e1
	sub      r1, r0, #2               ; 0238CFC4 021040e2
.loc_0238CFC8:
	ldrh     r0, [r1]                 ; 0238CFC8 b000d1e1
	tst      r0, #0x80                ; 0238CFCC 800010e3
	bne      .loc_0238CFC8            ; 0238CFD0 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r1, [pc, #0x164]         ; 0238CFD4 64119fe5
	lsl      r0, sb, #0x10            ; 0238CFD8 0908a0e1
	ldr      lr, [pc, #0x168]         ; 0238CFDC 68e19fe5
	mov      r3, #0                   ; 0238CFE0 0030a0e3
	lsr      r0, r0, #0x10            ; 0238CFE4 2008a0e1
.loc_0238CFE8:
	; HW: SPI bus (touch/firmware/power)
	strh     r2, [r1, #2]             ; 0238CFE8 b220c1e1
.loc_0238CFEC:
	; HW: SPI bus (touch/firmware/power)
	ldrh     sb, [r1]                 ; 0238CFEC b090d1e1
	tst      sb, #0x80                ; 0238CFF0 800019e3
	bne      .loc_0238CFEC            ; 0238CFF4 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldrh     sb, [r1, #2]             ; 0238CFF8 b290d1e1
	and      sb, sb, #0xff            ; 0238CFFC ff9009e2
	lsl      ip, sb, #0x10            ; 0238D000 09c8a0e1
	lsr      sb, ip, #8               ; 0238D004 2c94a0e1
	str      sb, [r8, r3, lsl #2]     ; 0238D008 039188e7
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r1, #2]             ; 0238D00C b200c1e1
.loc_0238D010:
	; HW: SPI bus (touch/firmware/power)
	ldrh     sb, [r1]                 ; 0238D010 b090d1e1
	tst      sb, #0x80                ; 0238D014 800019e3
	bne      .loc_0238D010            ; 0238D018 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldrh     ip, [r1, #2]             ; 0238D01C b2c0d1e1
	ldr      sb, [r8, r3, lsl #2]     ; 0238D020 039198e7
	and      ip, ip, #0xff            ; 0238D024 ffc00ce2
	lsl      ip, ip, #0x10            ; 0238D028 0cc8a0e1
	orr      sb, sb, ip, lsr #16      ; 0238D02C 2c9889e1
	and      ip, sb, lr               ; 0238D030 0ec009e0
	asr      ip, ip, #3               ; 0238D034 ccc1a0e1
	str      ip, [r8, r3, lsl #2]     ; 0238D038 03c188e7
	add      r3, r3, #1               ; 0238D03C 013083e2
	cmp      r3, #5                   ; 0238D040 050053e3
	blt      .loc_0238CFE8            ; 0238D044 e7ffffba
	ldr      r0, [pc, #0x100]         ; 0238D048 00019fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r1]                 ; 0238D04C b000c1e1
	bl       Spi_0238CF4C             ; 0238D050 bdffffeb
	mov      r3, #0                   ; 0238D054 0030a0e3
	mov      sb, r3                   ; 0238D058 0390a0e1
.loc_0238D05C:
	ldr      r1, [r8, sb, lsl #2]     ; 0238D05C 091198e7
	add      r2, sb, #1               ; 0238D060 012089e2
	b        .loc_0238D080            ; 0238D064 050000ea
.loc_0238D068:
	ldr      r0, [r8, r2, lsl #2]     ; 0238D068 020198e7
	add      r2, r2, #1               ; 0238D06C 012082e2
	subs     r0, r1, r0               ; 0238D070 000051e0
	rsbmi    r0, r0, #0               ; 0238D074 00006042
	cmp      r0, r3                   ; 0238D078 030050e1
	movgt    r3, r0                   ; 0238D07C 0030a0c1
.loc_0238D080:
	cmp      r2, #5                   ; 0238D080 050052e3
	blt      .loc_0238D068            ; 0238D084 f7ffffba
	add      sb, sb, #1               ; 0238D088 019089e2
	cmp      sb, #4                   ; 0238D08C 040059e3
	blt      .loc_0238D05C            ; 0238D090 f1ffffba
	strh     r3, [r5]                 ; 0238D094 b030c5e1
	mov      r5, #0                   ; 0238D098 0050a0e3
	b        .loc_0238D110            ; 0238D09C 1b0000ea
.loc_0238D0A0:
	ldr      r2, [r8, r5, lsl #2]     ; 0238D0A0 052198e7
	add      sb, r5, #1               ; 0238D0A4 019085e2
	b        .loc_0238D104            ; 0238D0A8 150000ea
.loc_0238D0AC:
	ldr      r1, [r8, sb, lsl #2]     ; 0238D0AC 091198e7
	subs     r0, r2, r1               ; 0238D0B0 010052e0
	rsbmi    r0, r0, #0               ; 0238D0B4 00006042
	cmp      r0, r6                   ; 0238D0B8 060050e1
	bgt      .loc_0238D100            ; 0238D0BC 0f0000ca
	add      r0, sb, #1               ; 0238D0C0 010089e2
	b        .loc_0238D0F8            ; 0238D0C4 0b0000ea
.loc_0238D0C8:
	ldr      r3, [r8, r0, lsl #2]     ; 0238D0C8 003198e7
	subs     ip, r2, r3               ; 0238D0CC 03c052e0
	rsbmi    ip, ip, #0               ; 0238D0D0 00c06c42
	cmp      ip, r6                   ; 0238D0D4 06005ce1
	addle    r0, r1, r2, lsl #1       ; 0238D0D8 820081d0
	addle    r0, r3, r0               ; 0238D0DC 000083d0
	asrle    r0, r0, #2               ; 0238D0E0 4001a0d1
	bicle    r0, r0, #7               ; 0238D0E4 0700c0d3
	strhle   r0, [r7]                 ; 0238D0E8 b000c7d1
	movle    r0, #0                   ; 0238D0EC 0000a0d3
	ble      .loc_0238D134            ; 0238D0F0 0f0000da
	add      r0, r0, #1               ; 0238D0F4 010080e2
.loc_0238D0F8:
	cmp      r0, #5                   ; 0238D0F8 050050e3
	blt      .loc_0238D0C8            ; 0238D0FC f1ffffba
.loc_0238D100:
	add      sb, sb, #1               ; 0238D100 019089e2
.loc_0238D104:
	cmp      sb, #4                   ; 0238D104 040059e3
	blt      .loc_0238D0AC            ; 0238D108 e7ffffba
	add      r5, r5, #1               ; 0238D10C 015085e2
.loc_0238D110:
	cmp      r5, #3                   ; 0238D110 030055e3
	blt      .loc_0238D0A0            ; 0238D114 e1ffffba
	ldr      r2, [sp]                 ; 0238D118 00209de5
	ldr      r1, [sp, #0x10]          ; 0238D11C 10109de5
	mov      r0, r4                   ; 0238D120 0400a0e1
	add      r1, r2, r1               ; 0238D124 011082e0
	asr      r1, r1, #1               ; 0238D128 c110a0e1
	bic      r1, r1, #7               ; 0238D12C 0710c1e3
	strh     r1, [r7]                 ; 0238D130 b010c7e1
.loc_0238D134:
	add      sp, sp, #0x14            ; 0238D134 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, lr} ; 0238D138 f043bde8
	bx       lr                       ; 0238D13C 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238D140
	.word    0x00008A01          ; 0238D144
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238D148
	.word    0x00007FF8          ; 0238D14C
	.word    0x00008201          ; 0238D150


Spi_0238D154::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238D154, 0x1D0 bytes, class: spi
; calls: Spi_0238CE68, Spi_0238CF70, Spi_0238CF4C, OsHaltForever
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0238D154 fc472de9
	movs     sb, r1                   ; 0238D158 0190b0e1
	mov      r8, r2                   ; 0238D15C 0280a0e1
	mov      r6, #0                   ; 0238D160 0060a0e3
	ldr      r4, [pc, #0x1a0]         ; 0238D164 a0419fe5
	mov      sl, r0                   ; 0238D168 00a0a0e1
	strh     r6, [r8]                 ; 0238D16C b060c8e1
	rsbmi    sb, sb, #0               ; 0238D170 00906942
	bl       Spi_0238CE68             ; 0238D174 3bffffeb
	movs     r7, r0                   ; 0238D178 0070b0e1
	bne      .loc_0238D1B0            ; 0238D17C 0b00001a
	ldr      r2, [sl]                 ; 0238D180 00209ae5
	mov      r0, #0x1000              ; 0238D184 010aa0e3
	rsb      r0, r0, #0               ; 0238D188 000060e2
	ldr      r1, [pc, #0x17c]         ; 0238D18C 7c119fe5
	and      r0, r2, r0               ; 0238D190 000002e0
	and      r0, r0, r1               ; 0238D194 010000e0
	bic      r0, r0, #0x1000000       ; 0238D198 0104c0e3
	bic      r0, r0, #0x6000000       ; 0238D19C 0604c0e3
	orr      r0, r0, #0x6000000       ; 0238D1A0 060480e3
.loc_0238D1A4:
	str      r0, [sl]                 ; 0238D1A4 00008ae5
	strh     r6, [r4]                 ; 0238D1A8 b060c4e1
	b        .loc_0238D304            ; 0238D1AC 540000ea
.loc_0238D1B0:
	add      r5, sp, #4               ; 0238D1B0 04508de2
	add      r3, sp, #2               ; 0238D1B4 02308de2
	mov      r0, r5                   ; 0238D1B8 0500a0e1
	mov      r1, sb                   ; 0238D1BC 0910a0e1
	mov      r2, r6                   ; 0238D1C0 0620a0e1
	bl       Spi_0238CF70             ; 0238D1C4 69ffffeb
	ldr      r1, [sl]                 ; 0238D1C8 00109ae5
	lsl      r0, r0, #0x1e            ; 0238D1CC 000fa0e1
	bic      r1, r1, #0x6000000       ; 0238D1D0 0614c1e3
	orr      r1, r1, r0, lsr #5       ; 0238D1D4 a01281e1
	str      r1, [sl]                 ; 0238D1D8 00108ae5
	sub      r0, r6, #0x1000          ; 0238D1DC 010a46e2
	and      r3, r1, r0               ; 0238D1E0 003001e0
	ldrh     r2, [sp, #4]             ; 0238D1E4 b420dde1
	ldr      r1, [pc, #0x124]         ; 0238D1E8 24119fe5
	mov      r0, r5                   ; 0238D1EC 0500a0e1
	and      r1, r2, r1               ; 0238D1F0 011002e0
	orr      r5, r3, r1               ; 0238D1F4 015083e1
	str      r5, [sl]                 ; 0238D1F8 00508ae5
	add      r3, sp, #0               ; 0238D1FC 00308de2
	mov      r1, sb                   ; 0238D200 0910a0e1
	mov      r2, #1                   ; 0238D204 0120a0e3
	bl       Spi_0238CF70             ; 0238D208 58ffffeb
	cmp      r0, #2                   ; 0238D20C 020050e3
	ldreq    r1, [sl]                 ; 0238D210 00109a05
	mov      r5, #0                   ; 0238D214 0050a0e3
	lsleq    r0, r1, #5               ; 0238D218 8102a001
	lsreq    r0, r0, #0x1e            ; 0238D21C 200fa001
	orreq    r0, r0, #2               ; 0238D220 02008003
	biceq    r1, r1, #0x6000000       ; 0238D224 0614c103
	lsleq    r0, r0, #0x1e            ; 0238D228 000fa001
	orreq    r0, r1, r0, lsr #5       ; 0238D22C a0028101
	streq    r0, [sl]                 ; 0238D230 00008a05
	ldrh     r1, [sp, #4]             ; 0238D234 b410dde1
	ldr      r2, [sl]                 ; 0238D238 00209ae5
	ldr      r0, [pc, #0xcc]          ; 0238D23C cc009fe5
	lsl      r1, r1, #0x14            ; 0238D240 011aa0e1
	and      r0, r2, r0               ; 0238D244 000002e0
	orr      r2, r0, r1, lsr #8       ; 0238D248 212480e1
	ldr      r1, [pc, #0xc4]          ; 0238D24C c4109fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0xc4]          ; 0238D250 c4009fe5
	str      r2, [sl]                 ; 0238D254 00208ae5
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238D258 b010c0e1
.loc_0238D25C:
	bl       Spi_0238CF4C             ; 0238D25C 3affffeb
	add      r5, r5, #1               ; 0238D260 015085e2
	cmp      r5, #0xc                 ; 0238D264 0c0055e3
	blt      .loc_0238D25C            ; 0238D268 fbffffba
	ldr      r1, [pc, #0xac]          ; 0238D26C ac109fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0xa4]          ; 0238D270 a4009fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238D274 b010c0e1
	bl       Spi_0238CF4C             ; 0238D278 33ffffeb
	cmp      r7, #2                   ; 0238D27C 020057e3
	ldreq    r0, [sl]                 ; 0238D280 00009a05
	biceq    r0, r0, #0x6000000       ; 0238D284 0604c003
	orreq    r0, r0, #0x6000000       ; 0238D288 06048003
	streq    r0, [sl]                 ; 0238D28C 00008a05
	bl       Spi_0238CE68             ; 0238D290 f4feffeb
	cmp      r0, #0                   ; 0238D294 000050e3
	beq      .loc_0238D2F4            ; 0238D298 1500000a
	cmp      r0, #1                   ; 0238D29C 010050e3
	beq      .loc_0238D2C8            ; 0238D2A0 0800000a
	cmp      r0, #2                   ; 0238D2A4 020050e3
	ldreq    r0, [sl]                 ; 0238D2A8 00009a05
	orreq    r0, r0, #0x1000000       ; 0238D2AC 01048003
	biceq    r0, r0, #0x6000000       ; 0238D2B0 0604c003
	orreq    r0, r0, #0x6000000       ; 0238D2B4 06048003
	streq    r0, [sl]                 ; 0238D2B8 00008a05
	strheq   r6, [r4]                 ; 0238D2BC b060c401
	bne      .loc_0238D300            ; 0238D2C0 0e00001a
	b        .loc_0238D304            ; 0238D2C4 0e0000ea
.loc_0238D2C8:
	ldr      r0, [sl]                 ; 0238D2C8 00009ae5
	orr      r0, r0, #0x1000000       ; 0238D2CC 010480e3
	str      r0, [sl]                 ; 0238D2D0 00008ae5
	mov      r0, #1                   ; 0238D2D4 0100a0e3
	strh     r0, [r4]                 ; 0238D2D8 b000c4e1
	ldrh     r0, [sp]                 ; 0238D2DC b000dde1
	ldrh     r1, [sp, #2]             ; 0238D2E0 b210dde1
	cmp      r1, r0                   ; 0238D2E4 000051e1
	movlo    r1, r0                   ; 0238D2E8 0010a031
	strh     r1, [r8]                 ; 0238D2EC b010c8e1
	b        .loc_0238D304            ; 0238D2F0 030000ea
.loc_0238D2F4:
	ldr      r0, [sl]                 ; 0238D2F4 00009ae5
	bic      r0, r0, #0x1000000       ; 0238D2F8 0104c0e3
	b        .loc_0238D1A4            ; 0238D2FC a8ffffea
.loc_0238D300:
	bl       OsHaltForever            ; 0238D300 78e5ffeb
.loc_0238D304:
	pop      {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0238D304 fc47bde8
	bx       lr                       ; 0238D308 1eff2fe1
	.word    0x03809CDC          ; 0238D30C
	.word    0xFF000FFF          ; 0238D310
	.word    0x00000FFF          ; 0238D314
	.word    0x00008A01          ; 0238D318
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238D31C
	.word    0x00008201          ; 0238D320

