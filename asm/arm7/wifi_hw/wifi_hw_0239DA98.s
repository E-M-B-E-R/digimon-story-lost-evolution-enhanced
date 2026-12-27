; wifi_hw/wifi_hw_0239DA98.s  0x0239DA98-0x0239FDF0  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_0239DA98::
; General logic (not yet identified)
; arm at 0x0239DA98, 0xD8 bytes, class: wifi_hw
; calls: WifiHw_0239AE80, Sub_0239E3F4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239DA98 f8402de9
	ldr      r2, [pc, #0xc8]          ; 0239DA9C c8209fe5
	mov      r6, r1                   ; 0239DAA0 0160a0e1
	ldr      r3, [r2]                 ; 0239DAA4 003092e5
	mov      r1, #3                   ; 0239DAA8 0310a0e3
	strh     r1, [r6, #2]             ; 0239DAAC b210c6e1
	add      r1, r3, #0x300           ; 0239DAB0 031c83e2
	ldrh     r2, [r1, #0x2e]          ; 0239DAB4 be22d1e1
	add      r1, r3, #4               ; 0239DAB8 041083e2
	cmp      r2, #3                   ; 0239DABC 030052e3
	mov      r7, r0                   ; 0239DAC0 0070a0e1
	cmpne    r2, #2                   ; 0239DAC4 02005213
	add      r4, r3, #0x344           ; 0239DAC8 d14f83e2
	add      r5, r1, #0x400           ; 0239DACC 015b81e2
	movne    r0, #0xb                 ; 0239DAD0 0b00a013
	bne      .loc_0239DB64            ; 0239DAD4 2200001a
	ldrh     r0, [r4, #8]             ; 0239DAD8 b800d4e1
	cmp      r0, #0x30                ; 0239DADC 300050e3
	movlo    r0, #1                   ; 0239DAE0 0100a033
	blo      .loc_0239DB64            ; 0239DAE4 1e00003a
	ldrh     r0, [r7, #0x10]          ; 0239DAE8 b001d7e1
	tst      r0, #1                   ; 0239DAEC 010010e3
	movne    r0, #5                   ; 0239DAF0 0500a013
	bne      .loc_0239DB64            ; 0239DAF4 1a00001a
	ldrh     r0, [r7, #0x16]          ; 0239DAF8 b601d7e1
	cmp      r0, #0                   ; 0239DAFC 000050e3
	moveq    r0, #5                   ; 0239DB00 0500a003
	beq      .loc_0239DB64            ; 0239DB04 1600000a
	cmp      r0, #0xff                ; 0239DB08 ff0050e3
	movhi    r0, #5                   ; 0239DB0C 0500a083
	bhi      .loc_0239DB64            ; 0239DB10 1300008a
	ldrh     r0, [r7, #0x18]          ; 0239DB14 b801d7e1
	cmp      r0, #0x7d0               ; 0239DB18 7d0e50e3
	movhi    r0, #5                   ; 0239DB1C 0500a083
	bhi      .loc_0239DB64            ; 0239DB20 0f00008a
	cmp      r0, #0xa                 ; 0239DB24 0a0050e3
	movlo    r0, #5                   ; 0239DB28 0500a033
	blo      .loc_0239DB64            ; 0239DB2C 0c00003a
	mov      r0, #0x30                ; 0239DB30 3000a0e3
	bl       #0x33a9004               ; 0239DB34 322d40eb
	bl       WifiHw_0239AE80          ; 0239DB38 d0f4ffeb
	ldrh     r1, [r7, #0x16]          ; 0239DB3C b611d7e1
	mov      r0, #0x50                ; 0239DB40 5000a0e3
	strh     r1, [r4, #0x70]          ; 0239DB44 b017c4e1
	ldrh     r1, [r7, #0x16]          ; 0239DB48 b611d7e1
	strh     r1, [r4, #0x72]          ; 0239DB4C b217c4e1
	str      r7, [r5, #0x18]          ; 0239DB50 187085e5
	str      r6, [r5, #0x1c]          ; 0239DB54 1c6085e5
	strh     r0, [r5]                 ; 0239DB58 b000c5e1
	bl       Sub_0239E3F4             ; 0239DB5C 240200eb
	mov      r0, #0x80                ; 0239DB60 8000a0e3
.loc_0239DB64:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239DB64 f840bde8
	bx       lr                       ; 0239DB68 1eff2fe1
	.word    0x0380FFF4          ; 0239DB6C


Sub_0239DB70::
; General logic (not yet identified)
; arm at 0x0239DB70, 0xC0 bytes
; calls: Sub_0239E4F4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239DB70 08402de9
	ldr      r3, [pc, #0xb0]          ; 0239DB74 b0309fe5
	mov      r2, #3                   ; 0239DB78 0320a0e3
	ldr      ip, [r3]                 ; 0239DB7C 00c093e5
	strh     r2, [r1, #2]             ; 0239DB80 b220c1e1
	add      r2, ip, #0x300           ; 0239DB84 032c8ce2
	ldrh     r3, [r2, #0x2e]          ; 0239DB88 be32d2e1
	add      r2, ip, #4               ; 0239DB8C 04208ce2
	cmp      r3, #3                   ; 0239DB90 030053e3
	cmpne    r3, #2                   ; 0239DB94 02005313
	add      ip, ip, #0x344           ; 0239DB98 d1cf8ce2
	add      lr, r2, #0x400           ; 0239DB9C 01eb82e2
	movne    r0, #0xb                 ; 0239DBA0 0b00a013
	bne      .loc_0239DC24            ; 0239DBA4 1e00001a
	ldrh     r2, [ip, #8]             ; 0239DBA8 b820dce1
	cmp      r2, #0x30                ; 0239DBAC 300052e3
	movlo    r0, #1                   ; 0239DBB0 0100a033
	blo      .loc_0239DC24            ; 0239DBB4 1a00003a
	ldrh     r2, [r0, #0x10]          ; 0239DBB8 b021d0e1
	tst      r2, #1                   ; 0239DBBC 010012e3
	movne    r0, #5                   ; 0239DBC0 0500a013
	bne      .loc_0239DC24            ; 0239DBC4 1600001a
	ldrh     r3, [r0, #0x16]          ; 0239DBC8 b631d0e1
	cmp      r3, #1                   ; 0239DBCC 010053e3
	movlo    r0, #5                   ; 0239DBD0 0500a033
	blo      .loc_0239DC24            ; 0239DBD4 1200003a
	cmp      r3, #0xff                ; 0239DBD8 ff0053e3
	movhi    r0, #5                   ; 0239DBDC 0500a083
	bhi      .loc_0239DC24            ; 0239DBE0 0f00008a
	ldrh     r2, [r0, #0x18]          ; 0239DBE4 b821d0e1
	cmp      r2, #0x7d0               ; 0239DBE8 7d0e52e3
	movhi    r0, #5                   ; 0239DBEC 0500a083
	bhi      .loc_0239DC24            ; 0239DBF0 0b00008a
	cmp      r2, #0xa                 ; 0239DBF4 0a0052e3
	movlo    r0, #5                   ; 0239DBF8 0500a033
	blo      .loc_0239DC24            ; 0239DBFC 0800003a
	strh     r3, [ip, #0x70]          ; 0239DC00 b037cce1
	ldrh     r3, [r0, #0x16]          ; 0239DC04 b631d0e1
	mov      r2, #0x60                ; 0239DC08 6020a0e3
	strh     r3, [ip, #0x72]          ; 0239DC0C b237cce1
	str      r0, [lr, #0x18]          ; 0239DC10 18008ee5
	str      r1, [lr, #0x1c]          ; 0239DC14 1c108ee5
	strh     r2, [lr]                 ; 0239DC18 b020cee1
	bl       Sub_0239E4F4             ; 0239DC1C 340200eb
	mov      r0, #0x80                ; 0239DC20 8000a0e3
.loc_0239DC24:
	pop      {r3, lr}                 ; 0239DC24 0840bde8
	bx       lr                       ; 0239DC28 1eff2fe1
	.word    0x0380FFF4          ; 0239DC2C


Sub_0239DC30::
; General logic (not yet identified)
; arm at 0x0239DC30, 0x108 bytes
; calls: Sub_023A23A8, WifiHw_0239C8C4, Sub_023A0C80, WifiHw_023A1B8C, WifiHw_023A1DA0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239DC30 f8402de9
	ldr      r3, [pc, #0xf8]          ; 0239DC34 f8309fe5
	mov      r6, r1                   ; 0239DC38 0160a0e1
	ldr      r2, [r3]                 ; 0239DC3C 002093e5
	mov      r1, #1                   ; 0239DC40 0110a0e3
	strh     r1, [r6, #2]             ; 0239DC44 b210c6e1
	ldr      r3, [r3]                 ; 0239DC48 003093e5
	add      r1, r2, #4               ; 0239DC4C 041082e2
	add      r2, r3, #0x300           ; 0239DC50 032c83e2
	ldrh     r2, [r2, #0x2e]          ; 0239DC54 be22d2e1
	mov      r7, r0                   ; 0239DC58 0070a0e1
	cmp      r2, #0                   ; 0239DC5C 000052e3
	add      r5, r1, #0x400           ; 0239DC60 015b81e2
	moveq    r0, #0xb                 ; 0239DC64 0b00a003
	beq      .loc_0239DD2C            ; 0239DC68 2f00000a
	cmp      r2, #1                   ; 0239DC6C 010052e3
	beq      .loc_0239DC84            ; 0239DC70 0300000a
	ldrh     r0, [r7, #0x10]          ; 0239DC74 b001d7e1
	tst      r0, #1                   ; 0239DC78 010010e3
	movne    r0, #5                   ; 0239DC7C 0500a013
	bne      .loc_0239DD2C            ; 0239DC80 2900001a
.loc_0239DC84:
	add      r0, r3, #0x300           ; 0239DC84 030c83e2
	ldrh     r0, [r0, #0x4c]          ; 0239DC88 bc04d0e1
	cmp      r0, #0x40                ; 0239DC8C 400050e3
	movne    r0, #1                   ; 0239DC90 0100a013
	bne      .loc_0239DD2C            ; 0239DC94 2400001a
	ldrh     r1, [r7, #0x16]          ; 0239DC98 b611d7e1
	add      r0, r7, #0x10            ; 0239DC9C 100087e2
	bl       Sub_023A23A8             ; 0239DCA0 c01100eb
	movs     r4, r0                   ; 0239DCA4 0040b0e1
	moveq    r0, #8                   ; 0239DCA8 0800a003
	beq      .loc_0239DD2C            ; 0239DCAC 1e00000a
	str      r7, [r5, #0x18]          ; 0239DCB0 187085e5
	str      r6, [r5, #0x1c]          ; 0239DCB4 1c6085e5
	str      r4, [r5, #4]             ; 0239DCB8 044085e5
	mov      r0, #0x71                ; 0239DCBC 7100a0e3
	strh     r0, [r5]                 ; 0239DCC0 b000c5e1
	ldrh     r0, [r7, #0x10]          ; 0239DCC4 b001d7e1
	tst      r0, #1                   ; 0239DCC8 010010e3
	beq      .loc_0239DD18            ; 0239DCCC 1100000a
	ldr      r5, [pc, #0x5c]          ; 0239DCD0 5c509fe5
	sub      r1, r4, #0x10            ; 0239DCD4 101044e2
	ldr      r0, [r5]                 ; 0239DCD8 000095e5
	ldr      r0, [r0, #0x3ec]         ; 0239DCDC ec0390e5
	strh     r0, [r4, #4]             ; 0239DCE0 b400c4e1
	ldr      r0, [r5]                 ; 0239DCE4 000095e5
	add      r0, r0, #0x188           ; 0239DCE8 620f80e2
	bl       WifiHw_0239C8C4          ; 0239DCEC f4faffeb
	ldr      r0, [r5]                 ; 0239DCF0 000095e5
	add      r0, r0, #0x500           ; 0239DCF4 050c80e2
	ldrh     r1, [r0, #0x36]          ; 0239DCF8 b613d0e1
	ldrh     r2, [r0, #0x32]          ; 0239DCFC b223d0e1
	mvn      r0, r1                   ; 0239DD00 0100e0e1
	tst      r2, r0                   ; 0239DD04 000012e1
	bne      .loc_0239DD28            ; 0239DD08 0600001a
	mov      r0, #2                   ; 0239DD0C 0200a0e3
	bl       Sub_023A0C80             ; 0239DD10 da0b00eb
	b        .loc_0239DD28            ; 0239DD14 030000ea
.loc_0239DD18:
	add      r0, r7, #0x10            ; 0239DD18 100087e2
	bl       WifiHw_023A1B8C          ; 0239DD1C 9a0f00eb
	mov      r0, r4                   ; 0239DD20 0400a0e1
	bl       WifiHw_023A1DA0          ; 0239DD24 1d1000eb
.loc_0239DD28:
	mov      r0, #0x80                ; 0239DD28 8000a0e3
.loc_0239DD2C:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239DD2C f840bde8
	bx       lr                       ; 0239DD30 1eff2fe1
	.word    0x0380FFF4          ; 0239DD34


Sub_0239DD38::
; General logic (not yet identified)
; arm at 0x0239DD38, 0x19C bytes
; calls: Sub_0239B2DC, Sub_023A59F4, WifiHw_0239A3D0, WifiHw_0239A438, WifiHw_0239A548, WifiHw_0239A5A0, WifiHw_0239A770, WifiHw_0239A9DC ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239DD38 70402de9
	ldr      r3, [pc, #0x184]         ; 0239DD3C 84319fe5
	mov      r2, #1                   ; 0239DD40 0120a0e3
	ldr      r3, [r3]                 ; 0239DD44 003093e5
	mov      r6, r0                   ; 0239DD48 0060a0e1
	strh     r2, [r1, #2]             ; 0239DD4C b220c1e1
	add      r5, r3, #0x31c           ; 0239DD50 c75f83e2
	ldrh     r0, [r5, #0x12]          ; 0239DD54 b201d5e1
	add      r4, r3, #0x344           ; 0239DD58 d14f83e2
	cmp      r0, #1                   ; 0239DD5C 010050e3
	cmpne    r0, #0                   ; 0239DD60 00005013
	movne    r0, #0xb                 ; 0239DD64 0b00a013
	bne      .loc_0239DEC0            ; 0239DD68 5400001a
	ldrh     r0, [r4, #8]             ; 0239DD6C b800d4e1
	cmp      r0, #0x20                ; 0239DD70 200050e3
	movne    r0, #1                   ; 0239DD74 0100a013
	bne      .loc_0239DEC0            ; 0239DD78 5000001a
	ldrh     r0, [r6, #0x10]          ; 0239DD7C b001d6e1
	cmp      r0, #0x20                ; 0239DD80 200050e3
	movhi    r0, #5                   ; 0239DD84 0500a083
	bhi      .loc_0239DEC0            ; 0239DD88 4c00008a
	cmp      r0, #0                   ; 0239DD8C 000050e3
	moveq    r0, #5                   ; 0239DD90 0500a003
	beq      .loc_0239DEC0            ; 0239DD94 4900000a
	ldrh     r0, [r6, #0x32]          ; 0239DD98 b203d6e1
	cmp      r0, #0xa                 ; 0239DD9C 0a0050e3
	movlo    r0, #5                   ; 0239DDA0 0500a033
	blo      .loc_0239DEC0            ; 0239DDA4 4500003a
	cmp      r0, #0x3e8               ; 0239DDA8 fa0f50e3
	movhi    r0, #5                   ; 0239DDAC 0500a083
	bhi      .loc_0239DEC0            ; 0239DDB0 4200008a
	ldrh     r0, [r6, #0x34]          ; 0239DDB4 b403d6e1
	cmp      r0, #0                   ; 0239DDB8 000050e3
	moveq    r0, #5                   ; 0239DDBC 0500a003
	beq      .loc_0239DEC0            ; 0239DDC0 3e00000a
	cmp      r0, #0xff                ; 0239DDC4 ff0050e3
	movhi    r0, #5                   ; 0239DDC8 0500a083
	bhi      .loc_0239DEC0            ; 0239DDCC 3b00008a
	ldrh     r0, [r6, #0x36]          ; 0239DDD0 b603d6e1
	ldr      r1, [pc, #0xf0]          ; 0239DDD4 f0109fe5
	tst      r0, r1                   ; 0239DDD8 010010e1
	movne    r0, #5                   ; 0239DDDC 0500a013
	bne      .loc_0239DEC0            ; 0239DDE0 3600001a
	bl       Sub_0239B2DC             ; 0239DDE4 3cf5ffeb
	cmp      r0, #0                   ; 0239DDE8 000050e3
	moveq    r0, #5                   ; 0239DDEC 0500a003
	beq      .loc_0239DEC0            ; 0239DDF0 3200000a
	ldrh     r1, [r6, #0x38]          ; 0239DDF4 b813d6e1
	cmp      r1, #0                   ; 0239DDF8 000051e3
	moveq    r0, #5                   ; 0239DDFC 0500a003
	beq      .loc_0239DEC0            ; 0239DE00 2e00000a
	mov      r0, #0x1000              ; 0239DE04 010aa0e3
	rsb      r0, r0, #0               ; 0239DE08 000060e2
	tst      r1, r0                   ; 0239DE0C 000011e1
	movne    r0, #5                   ; 0239DE10 0500a013
	bne      .loc_0239DEC0            ; 0239DE14 2900001a
	ldrh     r1, [r6, #0x3a]          ; 0239DE18 ba13d6e1
	cmp      r1, #0                   ; 0239DE1C 000051e3
	moveq    r0, #5                   ; 0239DE20 0500a003
	beq      .loc_0239DEC0            ; 0239DE24 2500000a
	tst      r1, r0                   ; 0239DE28 000011e1
	movne    r0, #5                   ; 0239DE2C 0500a013
	bne      .loc_0239DEC0            ; 0239DE30 2200001a
	ldrh     r0, [r6, #0x3c]          ; 0239DE34 bc03d6e1
	cmp      r0, #0x80                ; 0239DE38 800050e3
	movhi    r0, #5                   ; 0239DE3C 0500a083
	bhi      .loc_0239DEC0            ; 0239DE40 1e00008a
	mov      r0, #0                   ; 0239DE44 0000a0e3
	bl       Sub_023A59F4             ; 0239DE48 e91e00eb
	cmp      r0, #0                   ; 0239DE4C 000050e3
	movne    r0, #0xe                 ; 0239DE50 0e00a013
	bne      .loc_0239DEC0            ; 0239DE54 1900001a
	ldrh     r0, [r5, #0x12]          ; 0239DE58 b201d5e1
	cmp      r0, #0                   ; 0239DE5C 000050e3
	bne      .loc_0239DE6C            ; 0239DE60 0100001a
	ldr      r0, [pc, #0x64]          ; 0239DE64 64009fe5
	b        .loc_0239DE70            ; 0239DE68 000000ea
.loc_0239DE6C:
	add      r0, r5, #8               ; 0239DE6C 080085e2
.loc_0239DE70:
	bl       WifiHw_0239A3D0          ; 0239DE70 56f1ffeb
	ldrh     r0, [r6, #0x10]          ; 0239DE74 b001d6e1
	add      r1, r6, #0x12            ; 0239DE78 121086e2
	bl       WifiHw_0239A438          ; 0239DE7C 6df1ffeb
	ldrh     r0, [r6, #0x32]          ; 0239DE80 b203d6e1
	bl       WifiHw_0239A548          ; 0239DE84 aff1ffeb
	ldrh     r0, [r6, #0x34]          ; 0239DE88 b403d6e1
	bl       WifiHw_0239A5A0          ; 0239DE8C c3f1ffeb
	mov      r5, #0                   ; 0239DE90 0050a0e3
	ldrh     r0, [r6, #0x36]          ; 0239DE94 b603d6e1
	mov      r1, r5                   ; 0239DE98 0510a0e1
	bl       WifiHw_0239A770          ; 0239DE9C 33f2ffeb
	add      r0, r6, #0x38            ; 0239DEA0 380086e2
	bl       WifiHw_0239A9DC          ; 0239DEA4 ccf2ffeb
	ldrh     r0, [r6, #0x3c]          ; 0239DEA8 bc03d6e1
	add      r1, r6, #0x3e            ; 0239DEAC 3e1086e2
	bl       Sub_0239AD54             ; 0239DEB0 a7f3ffeb
	strh     r5, [r4, #0xa4]          ; 0239DEB4 b45ac4e1
	bl       #0x33a8c24               ; 0239DEB8 592b40eb
	mov      r0, r5                   ; 0239DEBC 0500a0e1
.loc_0239DEC0:
	pop      {r4, r5, r6, lr}         ; 0239DEC0 7040bde8
	bx       lr                       ; 0239DEC4 1eff2fe1
	.word    0x0380FFF4          ; 0239DEC8
	.word    0x0000FFF0          ; 0239DECC
	.word    0x027F5F00          ; 0239DED0


Sub_0239DED4::
; Contains a loop
; arm at 0x0239DED4, 0xE4 bytes
; calls: WifiRamRead8, Sub_0239B2DC, Sub_0239E5EC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0239DED4 f0412de9
	ldr      r2, [pc, #0xd4]          ; 0239DED8 d4209fe5
	mov      r5, r1                   ; 0239DEDC 0150a0e1
	ldr      r3, [r2]                 ; 0239DEE0 003092e5
	mov      r1, #0x12                ; 0239DEE4 1210a0e3
	strh     r1, [r5, #2]             ; 0239DEE8 b210c5e1
	ldr      r2, [r2]                 ; 0239DEEC 002092e5
	add      r1, r3, #4               ; 0239DEF0 041083e2
	add      r2, r2, #0x300           ; 0239DEF4 032c82e2
	ldrh     r2, [r2, #0x4c]          ; 0239DEF8 bc24d2e1
	mov      r6, r0                   ; 0239DEFC 0060a0e1
	cmp      r2, #0x20                ; 0239DF00 200052e3
	add      r4, r1, #0x400           ; 0239DF04 014b81e2
	movne    r0, #1                   ; 0239DF08 0100a013
	bne      .loc_0239DFAC            ; 0239DF0C 2600001a
	ldrh     r0, [r6, #0x12]          ; 0239DF10 b201d6e1
	cmp      r0, #3                   ; 0239DF14 030050e3
	movhi    r0, #5                   ; 0239DF18 0500a083
	bhi      .loc_0239DFAC            ; 0239DF1C 2200008a
	ldrh     r0, [r6, #0x14]          ; 0239DF20 b401d6e1
	cmp      r0, #0x3f                ; 0239DF24 3f0050e3
	movhi    r0, #5                   ; 0239DF28 0500a083
	bhi      .loc_0239DFAC            ; 0239DF2C 1e00008a
	ldrh     r0, [r6, #0x16]          ; 0239DF30 b601d6e1
	cmp      r0, #0                   ; 0239DF34 000050e3
	moveq    r0, #5                   ; 0239DF38 0500a003
	beq      .loc_0239DFAC            ; 0239DF3C 1a00000a
	cmp      r0, #0x3e8               ; 0239DF40 fa0f50e3
	movhi    r0, #5                   ; 0239DF44 0500a083
	bhi      .loc_0239DFAC            ; 0239DF48 1700008a
	mov      r8, #0                   ; 0239DF4C 0080a0e3
	add      r7, r6, #0x18            ; 0239DF50 187086e2
	b        .loc_0239DF7C            ; 0239DF54 080000ea
.loc_0239DF58:
	add      r0, r7, r8               ; 0239DF58 080087e0
	bl       WifiRamRead8             ; 0239DF5C faf6ffeb
	cmp      r0, #0                   ; 0239DF60 000050e3
	beq      .loc_0239DF84            ; 0239DF64 0600000a
	bl       Sub_0239B2DC             ; 0239DF68 dbf4ffeb
	cmp      r0, #0                   ; 0239DF6C 000050e3
	moveq    r0, #5                   ; 0239DF70 0500a003
	beq      .loc_0239DFAC            ; 0239DF74 0c00000a
	add      r8, r8, #1               ; 0239DF78 018088e2
.loc_0239DF7C:
	cmp      r8, #0x10                ; 0239DF7C 100058e3
	blo      .loc_0239DF58            ; 0239DF80 f4ffff3a
.loc_0239DF84:
	cmp      r8, #0                   ; 0239DF84 000058e3
	moveq    r0, #5                   ; 0239DF88 0500a003
	beq      .loc_0239DFAC            ; 0239DF8C 0600000a
	str      r6, [r4, #0x18]          ; 0239DF90 186084e5
	str      r5, [r4, #0x1c]          ; 0239DF94 1c5084e5
	mov      r6, #0x80                ; 0239DF98 8060a0e3
	strh     r6, [r4]                 ; 0239DF9C b060c4e1
	strh     r6, [r5, #4]             ; 0239DFA0 b460c5e1
	bl       Sub_0239E5EC             ; 0239DFA4 900100eb
	mov      r0, r6                   ; 0239DFA8 0600a0e1
.loc_0239DFAC:
	pop      {r4, r5, r6, r7, r8, lr} ; 0239DFAC f041bde8
	bx       lr                       ; 0239DFB0 1eff2fe1
	.word    0x0380FFF4          ; 0239DFB4


Sub_0239DFB8::
; Leaf function (calls nothing)
; arm at 0x0239DFB8, 0x238 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0239DFB8 f8432de9
	ldr      r6, [pc, #0x1c0]         ; 0239DFBC c0619fe5
	mov      r7, #0                   ; 0239DFC0 0070a0e3
	ldr      r2, [r6]                 ; 0239DFC4 002096e5
	mov      r5, #0x15                ; 0239DFC8 1550a0e3
	add      r0, r2, #0x400           ; 0239DFCC 010b82e2
	ldrh     r1, [r0, #4]             ; 0239DFD0 b410d0e1
	add      r0, r2, #4               ; 0239DFD4 040082e2
	sub      r1, r1, #0x10            ; 0239DFD8 101041e2
	cmp      r1, #5                   ; 0239DFDC 050051e3
	add      r8, r0, #0x400           ; 0239DFE0 018b80e2
	add      sb, r2, #0x344           ; 0239DFE4 d19f82e2
	mov      r4, r7                   ; 0239DFE8 0740a0e1
	bhi      .loc_0239E168            ; 0239DFEC 5d00008a
	add      r0, pc, r1, lsl #1       ; 0239DFF0 81008fe0
	ldrh     r0, [r0, #4]             ; 0239DFF4 b400d0e1
	add      pc, pc, r0               ; 0239DFF8 00f08fe0
	.word    0x00780008          ; 0239DFFC
	.word    0x00FC00FC          ; 0239E000
	.word    0x014C0168          ; 0239E004
	.word    0xE3A00020          ; 0239E008
	.word    0xEB402BFC          ; 0239E00C
	.word    0xE3A00002          ; 0239E010
	.word    0xE1C900BC          ; 0239E014
	.word    0xE598001C          ; 0239E018
	.word    0xE1C040B8          ; 0239E01C
	.word    0xE598001C          ; 0239E020
	.word    0xE1C040B6          ; 0239E024
	.word    0xE1C840B6          ; 0239E028
	.word    0xE1C840B8          ; 0239E02C
	.word    0xE5981018          ; 0239E030
	.word    0xE1D103B8          ; 0239E034
	.word    0xE3500000          ; 0239E038
	.word    0xE1D104BA          ; 0239E03C
	.word    0x1A000009          ; 0239E040
	.word    0xE2801003          ; 0239E044
	.word    0xE1A000C1          ; 0239E048
	.word    0xE0810F20          ; 0239E04C
	.word    0xE1A00140          ; 0239E050
	.word    0xE1C800BC          ; 0239E054
	.word    0xE1D800BC          ; 0239E058
	.word    0xE350000A          ; 0239E05C
	.word    0x33A0000A          ; 0239E060
	.word    0x31C800BC          ; 0239E064
	.word    0xEA000000          ; 0239E068
	.word    0xE1C800BC          ; 0239E06C
	.word    0xE598001C          ; 0239E070
	.word    0xE1C070B4          ; 0239E074
	.word    0xE5981018          ; 0239E078
	.word    0xE1D800B6          ; 0239E07C
	.word    0xE281103A          ; 0239E080
	.word    0xE0810000          ; 0239E084
	.word    0xEBFFF6AF          ; 0239E088
	.word    0xE1B06000          ; 0239E08C
	.word    0x01C850B0          ; 0239E090
	.word    0x03A04001          ; 0239E094
	.word    0x0A000032          ; 0239E098
	.word    0xE1D800B6          ; 0239E09C
	.word    0xE2800001          ; 0239E0A0
	.word    0xE1C800B6          ; 0239E0A4
	.word    0xE1C870BA          ; 0239E0A8
	.word    0xE1A00007          ; 0239E0AC
	.word    0xEB001E4F          ; 0239E0B0
	.word    0xE3500000          ; 0239E0B4
	.word    0x1598001C          ; 0239E0B8
	.word    0x13A0100E          ; 0239E0BC
	.word    0x11C010B4          ; 0239E0C0
	.word    0x11C850B0          ; 0239E0C4
	.word    0x13A04001          ; 0239E0C8
	.word    0x1A000025          ; 0239E0CC
	.word    0xE1D800B0          ; 0239E0D0
	.word    0xE1A01007          ; 0239E0D4
	.word    0xE3500010          ; 0239E0D8
	.word    0xE1A00006          ; 0239E0DC
	.word    0x1A000002          ; 0239E0E0
	.word    0xEBFFF1A1          ; 0239E0E4
	.word    0xEB402ACD          ; 0239E0E8
	.word    0xEA000000          ; 0239E0EC
	.word    0xEBFFF19E          ; 0239E0F0
	.word    0xE3A00012          ; 0239E0F4
	.word    0xE1C800B0          ; 0239E0F8
	.word    0xE3A00013          ; 0239E0FC
	.word    0xE1C800B0          ; 0239E100
	.word    0xE5981018          ; 0239E104
	.word    0xE1D103B8          ; 0239E108
	.word    0xE3500000          ; 0239E10C
	.word    0x1A000009          ; 0239E110
	.word    0xE2810010          ; 0239E114
	.word    0xEB0011CF          ; 0239E118
	.word    0xE3500000          ; 0239E11C
	.word    0x0598001C          ; 0239E120
	.word    0x03A01008          ; 0239E124
	.word    0x01C010B4          ; 0239E128
	.word    0x01C850B0          ; 0239E12C
	.word    0x03A04001          ; 0239E130
	.word    0x0A00000B          ; 0239E134
	.word    0xEB000F18          ; 0239E138
	.word    0xE1D800BC          ; 0239E13C
	.word    0xE59F1040          ; 0239E140
	.word    0xEBFFF5EE          ; 0239E144
	.word    0xEA000006          ; 0239E148
	.word    0xE1C840B0          ; 0239E14C
	.word    0xEB402B84          ; 0239E150
	.word    0xE5960000          ; 0239E154
	.word    0xE2800C03          ; 0239E158
	.word    0xE1D002BE          ; 0239E15C
	.word    0xE1C900BC          ; 0239E160
	.word    0xEB0001C9          ; 0239E164
.loc_0239E168:
	cmp      r4, #0                   ; 0239E168 000054e3
	beq      .loc_0239E17C            ; 0239E16C 0200000a
	mov      r0, #2                   ; 0239E170 0200a0e3
	mov      r1, #0                   ; 0239E174 0010a0e3
	bl       #0x33a83f4               ; 0239E178 9d2840eb
.loc_0239E17C:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0239E17C f843bde8
	bx       lr                       ; 0239E180 1eff2fe1
	.word    0x0380FFF4          ; 0239E184
	.word    0x027EE2BC          ; 0239E188
	.word    0xE59F0054          ; 0239E18C
	.word    0xE5900000          ; 0239E190
	.word    0xE2800004          ; 0239E194
	.word    0xE2802B01          ; 0239E198
	.word    0xE1D210BA          ; 0239E19C
	.word    0xE1D200BC          ; 0239E1A0
	.word    0xE0810000          ; 0239E1A4
	.word    0xE1C200BA          ; 0239E1A8
	.word    0xE5920018          ; 0239E1AC
	.word    0xE1D210BA          ; 0239E1B0
	.word    0xE1D004BA          ; 0239E1B4
	.word    0xE1510000          ; 0239E1B8
	.word    0x3A000005          ; 0239E1BC
	.word    0xE1D200B6          ; 0239E1C0
	.word    0xE3500010          ; 0239E1C4
	.word    0x33A00011          ; 0239E1C8
	.word    0x31C200B0          ; 0239E1CC
	.word    0x23A00015          ; 0239E1D0
	.word    0x21C200B0          ; 0239E1D4
	.word    0xE59FC00C          ; 0239E1D8
	.word    0xE3A00002          ; 0239E1DC
	.word    0xE3A01000          ; 0239E1E0
	.word    0xE12FFF1C          ; 0239E1E4
	.word    0x0380FFF4          ; 0239E1E8
	.word    0x037F8524          ; 0239E1EC


Sub_0239E1F0::
; General logic (not yet identified)
; arm at 0x0239E1F0, 0xA0 bytes
; calls: Sub_0239B904, Sub_0239E890
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239E1F0 10402de9
	ldr      r0, [pc, #0x8c]          ; 0239E1F4 8c009fe5
	ldr      r2, [r0]                 ; 0239E1F8 002090e5
	add      r0, r2, #0x400           ; 0239E1FC 010b82e2
	ldrh     r1, [r0, #4]             ; 0239E200 b410d0e1
	add      r0, r2, #4               ; 0239E204 040082e2
	cmp      r1, #0x20                ; 0239E208 200051e3
	add      r4, r0, #0x400           ; 0239E20C 014b80e2
	beq      .loc_0239E220            ; 0239E210 0200000a
	cmp      r1, #0x25                ; 0239E214 250051e3
	beq      .loc_0239E24C            ; 0239E218 0b00000a
	b        .loc_0239E280            ; 0239E21C 170000ea
.loc_0239E220:
	bl       #0x33a8c24               ; 0239E220 7f2a40eb
	mov      r0, #0                   ; 0239E224 0000a0e3
	strh     r0, [r4, #4]             ; 0239E228 b400c4e1
	strh     r0, [r4, #6]             ; 0239E22C b600c4e1
	mov      r0, #0x21                ; 0239E230 2100a0e3
	strh     r0, [r4]                 ; 0239E234 b000c4e1
	ldr      r0, [r4, #0x18]          ; 0239E238 180094e5
	ldr      r1, [pc, #0x48]          ; 0239E23C 48109fe5
	ldrh     r0, [r0, #0x10]          ; 0239E240 b001d0e1
	bl       Sub_0239B904             ; 0239E244 aef5ffeb
	b        .loc_0239E280            ; 0239E248 0c0000ea
.loc_0239E24C:
	ldrh     r1, [r4, #4]             ; 0239E24C b410d4e1
	ldr      r0, [r4, #0x1c]          ; 0239E250 1c0094e5
	strh     r1, [r0, #4]             ; 0239E254 b410c0e1
	ldrh     r1, [r4, #6]             ; 0239E258 b610d4e1
	ldr      r0, [r4, #0x1c]          ; 0239E25C 1c0094e5
	strh     r1, [r0, #6]             ; 0239E260 b610c0e1
	ldrh     r0, [r4, #4]             ; 0239E264 b400d4e1
	cmp      r0, #0                   ; 0239E268 000050e3
	beq      .loc_0239E274            ; 0239E26C 0000000a
	bl       #0x33a8f68               ; 0239E270 3c2b40eb
.loc_0239E274:
	mov      r0, #0                   ; 0239E274 0000a0e3
	strh     r0, [r4]                 ; 0239E278 b000c4e1
	bl       Sub_0239E890             ; 0239E27C 830100eb
.loc_0239E280:
	pop      {r4, lr}                 ; 0239E280 1040bde8
	bx       lr                       ; 0239E284 1eff2fe1
	.word    0x0380FFF4          ; 0239E288
	.word    0x027EE3C0          ; 0239E28C


Sub_0239E290::
; Leaf function (calls nothing)
; arm at 0x0239E290, 0x3C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x2c]          ; 0239E290 2c009fe5
	ldr      ip, [pc, #0x2c]          ; 0239E294 2cc09fe5
	ldr      r2, [r0]                 ; 0239E298 002090e5
	mov      r1, #7                   ; 0239E29C 0710a0e3
	add      r0, r2, #4               ; 0239E2A0 040082e2
	add      r0, r0, #0x400           ; 0239E2A4 010b80e2
	strh     r1, [r0, #4]             ; 0239E2A8 b410c0e1
	mov      r3, #0x25                ; 0239E2AC 2530a0e3
	add      r2, r2, #0x400           ; 0239E2B0 012b82e2
	mov      r0, #2                   ; 0239E2B4 0200a0e3
	mov      r1, #1                   ; 0239E2B8 0110a0e3
	strh     r3, [r2, #4]             ; 0239E2BC b430c2e1
	bx       ip                       ; 0239E2C0 1cff2fe1
	.word    0x0380FFF4          ; 0239E2C4
	.word    0x037F8524          ; 0239E2C8


Sub_0239E2CC::
; General logic (not yet identified)
; arm at 0x0239E2CC, 0xE8 bytes
; calls: Sub_023A2AF0, WifiHw_023A1DA0, Sub_0239B904, WifiHw_023A1A08, WifiHw_023A19A4, WifiHw_023A1D14, Sub_0239E890
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239E2CC 70402de9
	ldr      r0, [pc, #0xd4]          ; 0239E2D0 d4009fe5
	ldr      r2, [r0]                 ; 0239E2D4 002090e5
	add      r0, r2, #0x400           ; 0239E2D8 010b82e2
	ldrh     r1, [r0, #4]             ; 0239E2DC b410d0e1
	add      r0, r2, #4               ; 0239E2E0 040082e2
	cmp      r1, #0x30                ; 0239E2E4 300051e3
	add      r4, r0, #0x400           ; 0239E2E8 014b80e2
	beq      .loc_0239E2FC            ; 0239E2EC 0200000a
	cmp      r1, #0x35                ; 0239E2F0 350051e3
	beq      .loc_0239E378            ; 0239E2F4 1f00000a
	b        .loc_0239E3A4            ; 0239E2F8 290000ea
.loc_0239E2FC:
	ldr      r0, [r4, #0x18]          ; 0239E2FC 180094e5
	mov      r5, #0                   ; 0239E300 0050a0e3
	mov      r1, r5                   ; 0239E304 0510a0e1
	mov      r2, r5                   ; 0239E308 0520a0e1
	add      r0, r0, #0x10            ; 0239E30C 100080e2
	bl       Sub_023A2AF0             ; 0239E310 f61100eb
	cmp      r0, #0                   ; 0239E314 000050e3
	bne      .loc_0239E340            ; 0239E318 0800001a
	ldr      r1, [r4, #0x1c]          ; 0239E31C 1c1094e5
	mov      r2, #8                   ; 0239E320 0820a0e3
	mov      r0, #2                   ; 0239E324 0200a0e3
	strh     r2, [r1, #4]             ; 0239E328 b420c1e1
	mov      r2, #0x35                ; 0239E32C 3520a0e3
	mov      r1, r0                   ; 0239E330 0010a0e1
	strh     r2, [r4]                 ; 0239E334 b020c4e1
	bl       #0x33a83f4               ; 0239E338 2d2840eb
	b        .loc_0239E3A4            ; 0239E33C 180000ea
.loc_0239E340:
	ldr      r1, [r4, #0x18]          ; 0239E340 181094e5
	mov      r2, #1                   ; 0239E344 0120a0e3
	ldrh     r3, [r1, #0x16]          ; 0239E348 b631d1e1
	mov      r1, #0x31                ; 0239E34C 3110a0e3
	strh     r3, [r0, #0x2c]          ; 0239E350 bc32c0e1
	strh     r2, [r0, #0x2e]          ; 0239E354 be22c0e1
	strh     r5, [r0, #0x30]          ; 0239E358 b053c0e1
	strh     r1, [r4]                 ; 0239E35C b010c4e1
	bl       WifiHw_023A1DA0          ; 0239E360 8e0e00eb
	ldr      r0, [r4, #0x18]          ; 0239E364 180094e5
	ldr      r1, [pc, #0x40]          ; 0239E368 40109fe5
	ldrh     r0, [r0, #0x18]          ; 0239E36C b801d0e1
	bl       Sub_0239B904             ; 0239E370 63f5ffeb
	b        .loc_0239E3A4            ; 0239E374 0a0000ea
.loc_0239E378:
	mov      r6, #1                   ; 0239E378 0160a0e3
	mov      r0, r6                   ; 0239E37C 0600a0e1
	bl       WifiHw_023A1A08          ; 0239E380 a00d00eb
	mov      r0, r6                   ; 0239E384 0600a0e1
	bl       WifiHw_023A19A4          ; 0239E388 850d00eb
	mov      r5, #0                   ; 0239E38C 0050a0e3
	mov      r0, r6                   ; 0239E390 0600a0e1
	mov      r1, r5                   ; 0239E394 0510a0e1
	bl       WifiHw_023A1D14          ; 0239E398 5d0e00eb
	strh     r5, [r4]                 ; 0239E39C b050c4e1
	bl       Sub_0239E890             ; 0239E3A0 3a0100eb
.loc_0239E3A4:
	pop      {r4, r5, r6, lr}         ; 0239E3A4 7040bde8
	bx       lr                       ; 0239E3A8 1eff2fe1
	.word    0x0380FFF4          ; 0239E3AC
	.word    0x027EE4E4          ; 0239E3B0


Sub_0239E3B4::
; Leaf function (calls nothing)
; arm at 0x0239E3B4, 0x40 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239E3B4 08402de9
	ldr      r1, [pc, #0x30]          ; 0239E3B8 30109fe5
	mov      r0, #2                   ; 0239E3BC 0200a0e3
	ldr      ip, [r1]                 ; 0239E3C0 00c091e5
	mov      r3, #7                   ; 0239E3C4 0730a0e3
	add      r1, ip, #4               ; 0239E3C8 04108ce2
	ldr      r2, [r1, #0x41c]         ; 0239E3CC 1c2491e5
	mov      r1, r0                   ; 0239E3D0 0010a0e1
	strh     r3, [r2, #4]             ; 0239E3D4 b430c2e1
	add      r2, ip, #0x400           ; 0239E3D8 012b8ce2
	mov      r3, #0x35                ; 0239E3DC 3530a0e3
	strh     r3, [r2, #4]             ; 0239E3E0 b430c2e1
	bl       #0x33a83f4               ; 0239E3E4 022840eb
	pop      {r3, lr}                 ; 0239E3E8 0840bde8
	bx       lr                       ; 0239E3EC 1eff2fe1
	.word    0x0380FFF4          ; 0239E3F0


Sub_0239E3F4::
; General logic (not yet identified)
; arm at 0x0239E3F4, 0xC4 bytes
; calls: Sub_023A2424, WifiHw_023A1DA0, Sub_0239B904, WifiHw_023A1A08, WifiHw_023A19A4, WifiHw_023A1D14, Sub_0239E890
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239E3F4 70402de9
	ldr      r0, [pc, #0xb0]          ; 0239E3F8 b0009fe5
	ldr      r2, [r0]                 ; 0239E3FC 002090e5
	add      r0, r2, #0x400           ; 0239E400 010b82e2
	ldrh     r1, [r0, #4]             ; 0239E404 b410d0e1
	add      r0, r2, #4               ; 0239E408 040082e2
	cmp      r1, #0x50                ; 0239E40C 500051e3
	add      r4, r0, #0x400           ; 0239E410 014b80e2
	beq      .loc_0239E424            ; 0239E414 0200000a
	cmp      r1, #0x53                ; 0239E418 530051e3
	beq      .loc_0239E47C            ; 0239E41C 1600000a
	b        .loc_0239E4A8            ; 0239E420 200000ea
.loc_0239E424:
	ldr      r0, [r4, #0x18]          ; 0239E424 180094e5
	add      r0, r0, #0x10            ; 0239E428 100080e2
	bl       Sub_023A2424             ; 0239E42C fc0f00eb
	cmp      r0, #0                   ; 0239E430 000050e3
	bne      .loc_0239E45C            ; 0239E434 0800001a
	ldr      r0, [r4, #0x1c]          ; 0239E438 1c0094e5
	mov      r1, #8                   ; 0239E43C 0810a0e3
	strh     r1, [r0, #4]             ; 0239E440 b410c0e1
	mov      r2, #0x53                ; 0239E444 5320a0e3
	mov      r0, #2                   ; 0239E448 0200a0e3
	mov      r1, #3                   ; 0239E44C 0310a0e3
	strh     r2, [r4]                 ; 0239E450 b020c4e1
	bl       #0x33a83f4               ; 0239E454 e62740eb
	b        .loc_0239E4A8            ; 0239E458 120000ea
.loc_0239E45C:
	mov      r1, #0x51                ; 0239E45C 5110a0e3
	strh     r1, [r4]                 ; 0239E460 b010c4e1
	bl       WifiHw_023A1DA0          ; 0239E464 4d0e00eb
	ldr      r0, [r4, #0x18]          ; 0239E468 180094e5
	ldr      r1, [pc, #0x40]          ; 0239E46C 40109fe5
	ldrh     r0, [r0, #0x18]          ; 0239E470 b801d0e1
	bl       Sub_0239B904             ; 0239E474 22f5ffeb
	b        .loc_0239E4A8            ; 0239E478 0a0000ea
.loc_0239E47C:
	mov      r6, #1                   ; 0239E47C 0160a0e3
	mov      r0, r6                   ; 0239E480 0600a0e1
	bl       WifiHw_023A1A08          ; 0239E484 5f0d00eb
	mov      r0, r6                   ; 0239E488 0600a0e1
	bl       WifiHw_023A19A4          ; 0239E48C 440d00eb
	mov      r5, #0                   ; 0239E490 0050a0e3
	mov      r0, r6                   ; 0239E494 0600a0e1
	mov      r1, r5                   ; 0239E498 0510a0e1
	bl       WifiHw_023A1D14          ; 0239E49C 1c0e00eb
	strh     r5, [r4]                 ; 0239E4A0 b050c4e1
	bl       Sub_0239E890             ; 0239E4A4 f90000eb
.loc_0239E4A8:
	pop      {r4, r5, r6, lr}         ; 0239E4A8 7040bde8
	bx       lr                       ; 0239E4AC 1eff2fe1
	.word    0x0380FFF4          ; 0239E4B0
	.word    0x027EE5E8          ; 0239E4B4


Sub_0239E4B8::
; Leaf function (calls nothing)
; arm at 0x0239E4B8, 0x3C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x2c]          ; 0239E4B8 2c009fe5
	ldr      ip, [pc, #0x2c]          ; 0239E4BC 2cc09fe5
	ldr      r2, [r0]                 ; 0239E4C0 002090e5
	mov      r1, #7                   ; 0239E4C4 0710a0e3
	add      r0, r2, #4               ; 0239E4C8 040082e2
	ldr      r0, [r0, #0x41c]         ; 0239E4CC 1c0490e5
	mov      r3, #0x53                ; 0239E4D0 5330a0e3
	strh     r1, [r0, #4]             ; 0239E4D4 b410c0e1
	add      r2, r2, #0x400           ; 0239E4D8 012b82e2
	mov      r0, #2                   ; 0239E4DC 0200a0e3
	mov      r1, #3                   ; 0239E4E0 0310a0e3
	strh     r3, [r2, #4]             ; 0239E4E4 b430c2e1
	bx       ip                       ; 0239E4E8 1cff2fe1
	.word    0x0380FFF4          ; 0239E4EC
	.word    0x037F8524          ; 0239E4F0


Sub_0239E4F4::
; General logic (not yet identified)
; arm at 0x0239E4F4, 0xBC bytes
; calls: Sub_023A24CC, WifiHw_023A1DA0, Sub_0239B904, WifiHw_023A19A4, WifiHw_023A1D14, Sub_0239E890
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239E4F4 70402de9
	ldr      r0, [pc, #0xa8]          ; 0239E4F8 a8009fe5
	ldr      r2, [r0]                 ; 0239E4FC 002090e5
	add      r0, r2, #0x400           ; 0239E500 010b82e2
	ldrh     r1, [r0, #4]             ; 0239E504 b410d0e1
	add      r0, r2, #4               ; 0239E508 040082e2
	cmp      r1, #0x60                ; 0239E50C 600051e3
	add      r4, r0, #0x400           ; 0239E510 014b80e2
	beq      .loc_0239E524            ; 0239E514 0200000a
	cmp      r1, #0x63                ; 0239E518 630051e3
	beq      .loc_0239E57C            ; 0239E51C 1600000a
	b        .loc_0239E5A0            ; 0239E520 1e0000ea
.loc_0239E524:
	ldr      r0, [r4, #0x18]          ; 0239E524 180094e5
	add      r0, r0, #0x10            ; 0239E528 100080e2
	bl       Sub_023A24CC             ; 0239E52C e60f00eb
	cmp      r0, #0                   ; 0239E530 000050e3
	bne      .loc_0239E55C            ; 0239E534 0800001a
	ldr      r0, [r4, #0x1c]          ; 0239E538 1c0094e5
	mov      r1, #8                   ; 0239E53C 0810a0e3
	strh     r1, [r0, #4]             ; 0239E540 b410c0e1
	mov      r2, #0x63                ; 0239E544 6320a0e3
	mov      r0, #2                   ; 0239E548 0200a0e3
	mov      r1, #4                   ; 0239E54C 0410a0e3
	strh     r2, [r4]                 ; 0239E550 b020c4e1
	bl       #0x33a83f4               ; 0239E554 a62740eb
	b        .loc_0239E5A0            ; 0239E558 100000ea
.loc_0239E55C:
	mov      r1, #0x61                ; 0239E55C 6110a0e3
	strh     r1, [r4]                 ; 0239E560 b010c4e1
	bl       WifiHw_023A1DA0          ; 0239E564 0d0e00eb
	ldr      r0, [r4, #0x18]          ; 0239E568 180094e5
	ldr      r1, [pc, #0x38]          ; 0239E56C 38109fe5
	ldrh     r0, [r0, #0x18]          ; 0239E570 b801d0e1
	bl       Sub_0239B904             ; 0239E574 e2f4ffeb
	b        .loc_0239E5A0            ; 0239E578 080000ea
.loc_0239E57C:
	mov      r6, #1                   ; 0239E57C 0160a0e3
	mov      r0, r6                   ; 0239E580 0600a0e1
	bl       WifiHw_023A19A4          ; 0239E584 060d00eb
	mov      r5, #0                   ; 0239E588 0050a0e3
	mov      r0, r6                   ; 0239E58C 0600a0e1
	mov      r1, r5                   ; 0239E590 0510a0e1
	bl       WifiHw_023A1D14          ; 0239E594 de0d00eb
	strh     r5, [r4]                 ; 0239E598 b050c4e1
	bl       Sub_0239E890             ; 0239E59C bb0000eb
.loc_0239E5A0:
	pop      {r4, r5, r6, lr}         ; 0239E5A0 7040bde8
	bx       lr                       ; 0239E5A4 1eff2fe1
	.word    0x0380FFF4          ; 0239E5A8
	.word    0x027EE6E0          ; 0239E5AC


Sub_0239E5B0::
; Leaf function (calls nothing)
; arm at 0x0239E5B0, 0x3C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x2c]          ; 0239E5B0 2c009fe5
	ldr      ip, [pc, #0x2c]          ; 0239E5B4 2cc09fe5
	ldr      r2, [r0]                 ; 0239E5B8 002090e5
	mov      r1, #7                   ; 0239E5BC 0710a0e3
	add      r0, r2, #4               ; 0239E5C0 040082e2
	ldr      r0, [r0, #0x41c]         ; 0239E5C4 1c0490e5
	mov      r3, #0x63                ; 0239E5C8 6330a0e3
	strh     r1, [r0, #4]             ; 0239E5CC b410c0e1
	add      r2, r2, #0x400           ; 0239E5D0 012b82e2
	mov      r0, #2                   ; 0239E5D4 0200a0e3
	mov      r1, #4                   ; 0239E5D8 0410a0e3
	strh     r3, [r2, #4]             ; 0239E5DC b430c2e1
	bx       ip                       ; 0239E5E0 1cff2fe1
	.word    0x0380FFF4          ; 0239E5E4
	.word    0x037F8524          ; 0239E5E8


Sub_0239E5EC::
; Leaf function (calls nothing)
; arm at 0x0239E5EC, 0x2A4 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239E5EC f8402de9
	ldr      r5, [pc, #0x23c]         ; 0239E5F0 3c529fe5
	mov      r4, #0                   ; 0239E5F4 0040a0e3
	ldr      r2, [r5]                 ; 0239E5F8 002095e5
	add      r0, r2, #0x400           ; 0239E5FC 010b82e2
	ldrh     r1, [r0, #4]             ; 0239E600 b410d0e1
	add      r0, r2, #4               ; 0239E604 040082e2
	sub      r1, r1, #0x80            ; 0239E608 801041e2
	cmp      r1, #4                   ; 0239E60C 040051e3
	add      r6, r2, #0x344           ; 0239E610 d16f82e2
	add      r7, r0, #0x400           ; 0239E614 017b80e2
	bhi      .loc_0239E814            ; 0239E618 7d00008a
	add      r0, pc, r1, lsl #1       ; 0239E61C 81008fe0
	ldrh     r0, [r0, #4]             ; 0239E620 b400d0e1
	add      pc, pc, r0               ; 0239E624 00f08fe0
	.word    0x00400008          ; 0239E628
	.word    0x011800F0          ; 0239E62C
	.word    0x017E0180          ; 0239E630
	.word    0xE1C741B4          ; 0239E634
	.word    0xE3A00013          ; 0239E638
	.word    0xEBFFF36E          ; 0239E63C
	.word    0xE1C700BE          ; 0239E640
	.word    0xE3A00035          ; 0239E644
	.word    0xEBFFF36B          ; 0239E648
	.word    0xE1C701B0          ; 0239E64C
	.word    0xE5971018          ; 0239E650
	.word    0xE1D101B2          ; 0239E654
	.word    0xE1D111B4          ; 0239E658
	.word    0xEBFFEEC9          ; 0239E65C
	.word    0xE3A00004          ; 0239E660
	.word    0xE1C600BC          ; 0239E664
	.word    0xE1C741B6          ; 0239E668
	.word    0xE5874004          ; 0239E66C
	.word    0xE5874008          ; 0239E670
	.word    0xE5971018          ; 0239E674
	.word    0xE1D701B4          ; 0239E678
	.word    0xE2811018          ; 0239E67C
	.word    0xE0810000          ; 0239E680
	.word    0xEBFFF530          ; 0239E684
	.word    0xE1B05000          ; 0239E688
	.word    0x0A000002          ; 0239E68C
	.word    0xE1D701B4          ; 0239E690
	.word    0xE3500010          ; 0239E694
	.word    0x3A000002          ; 0239E698
	.word    0xE3A00084          ; 0239E69C
	.word    0xE1C700B0          ; 0239E6A0
	.word    0xEA00005A          ; 0239E6A4
	.word    0xE1A00004          ; 0239E6A8
	.word    0xEB001CD0          ; 0239E6AC
	.word    0xE3500000          ; 0239E6B0
	.word    0x13A0000E          ; 0239E6B4
	.word    0x11C701B6          ; 0239E6B8
	.word    0x13A00084          ; 0239E6BC
	.word    0x11C700B0          ; 0239E6C0
	.word    0x1A000052          ; 0239E6C4
	.word    0xE1D700B0          ; 0239E6C8
	.word    0xE1A01004          ; 0239E6CC
	.word    0xE3500080          ; 0239E6D0
	.word    0xE1A00805          ; 0239E6D4
	.word    0xE1A00820          ; 0239E6D8
	.word    0x1A000007          ; 0239E6DC
	.word    0xEBFFF022          ; 0239E6E0
	.word    0xEB40294E          ; 0239E6E4
	.word    0xE59F1148          ; 0239E6E8
	.word    0xE3A00902          ; 0239E6EC
	.word    0xE1D110B0          ; 0239E6F0
	.word    0xE1C710BC          ; 0239E6F4
	.word    0xEBFFF10E          ; 0239E6F8
	.word    0xEA000000          ; 0239E6FC
	.word    0xEBFFF01A          ; 0239E700
	.word    0xE3A00082          ; 0239E704
	.word    0xE1C700B0          ; 0239E708
	.word    0xE5970018          ; 0239E70C
	.word    0xE59F1124          ; 0239E710
	.word    0xE1D001B6          ; 0239E714
	.word    0xEBFFF479          ; 0239E718
	.word    0xE5971004          ; 0239E71C
	.word    0xE59F0118          ; 0239E720
	.word    0xE2811001          ; 0239E724
	.word    0xE5871004          ; 0239E728
	.word    0xE1D000B0          ; 0239E72C
	.word    0xE3100001          ; 0239E730
	.word    0x15970008          ; 0239E734
	.word    0x12800064          ; 0239E738
	.word    0x15870008          ; 0239E73C
	.word    0xEA000033          ; 0239E740
	.word    0xE5971018          ; 0239E744
	.word    0xE1D701B4          ; 0239E748
	.word    0xE2811018          ; 0239E74C
	.word    0xE0810000          ; 0239E750
	.word    0xEBFFF4FC          ; 0239E754
	.word    0xE5971004          ; 0239E758
	.word    0xE1A04000          ; 0239E75C
	.word    0xE3510000          ; 0239E760
	.word    0x15970008          ; 0239E764
	.word    0xE3A02000          ; 0239E768
	.word    0x13500000          ; 0239E76C
	.word    0x0A000003          ; 0239E770
	.word    0xEB4033AF          ; 0239E774
	.word    0xE2802001          ; 0239E778
	.word    0xE3520064          ; 0239E77C
	.word    0x83A02064          ; 0239E780
	.word    0xE597101C          ; 0239E784
	.word    0xE1D701B4          ; 0239E788
	.word    0xE1842402          ; 0239E78C
	.word    0xE0810080          ; 0239E790
	.word    0xE1C020B8          ; 0239E794
	.word    0xE1D711B4          ; 0239E798
	.word    0xE3A00081          ; 0239E79C
	.word    0xE2811001          ; 0239E7A0
	.word    0xE1C711B4          ; 0239E7A4
	.word    0xEAFFFFBC          ; 0239E7A8
	.word    0xEB4029ED          ; 0239E7AC
	.word    0xE5951000          ; 0239E7B0
	.word    0xE3A00013          ; 0239E7B4
	.word    0xE2811C03          ; 0239E7B8
	.word    0xE1D112BE          ; 0239E7BC
	.word    0xE1C610BC          ; 0239E7C0
	.word    0xE1D710BE          ; 0239E7C4
	.word    0xEBFFF314          ; 0239E7C8
	.word    0xE1D711B0          ; 0239E7CC
	.word    0xE3A00035          ; 0239E7D0
	.word    0xEBFFF311          ; 0239E7D4
	.word    0xE1D700BC          ; 0239E7D8
	.word    0xEBFFF0D5          ; 0239E7DC
	.word    0xE1D711B6          ; 0239E7E0
	.word    0xE597001C          ; 0239E7E4
	.word    0xE1C010B4          ; 0239E7E8
	.word    0xE1C740B0          ; 0239E7EC
	.word    0xE1D711B4          ; 0239E7F0
	.word    0xEA000003          ; 0239E7F4
	.word    0xE597001C          ; 0239E7F8
	.word    0xE0800081          ; 0239E7FC
	.word    0xE1C040B8          ; 0239E800
	.word    0xE2811001          ; 0239E804
	.word    0xE3510010          ; 0239E808
	.word    0x3AFFFFF9          ; 0239E80C
	.word    0xEB00001E          ; 0239E810
.loc_0239E814:
	ldrh     r0, [r7]                 ; 0239E814 b000d7e1
	cmp      r0, #0                   ; 0239E818 000050e3
	beq      .loc_0239E82C            ; 0239E81C 0200000a
	mov      r0, #2                   ; 0239E820 0200a0e3
	mov      r1, #5                   ; 0239E824 0510a0e3
	bl       #0x33a83f4               ; 0239E828 f12640eb
.loc_0239E82C:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239E82C f840bde8
	bx       lr                       ; 0239E830 1eff2fe1
	.word    0x0380FFF4          ; 0239E834
	; HW: WiFi hardware
	.word    0x04808040          ; 0239E838
	.word    0x027EE974          ; 0239E83C
	; HW: WiFi hardware
	.word    0x0480819C          ; 0239E840
	.word    0xE59F001C          ; 0239E844
	.word    0xE59FC01C          ; 0239E848
	.word    0xE5901000          ; 0239E84C
	.word    0xE3A03083          ; 0239E850
	.word    0xE2812B01          ; 0239E854
	.word    0xE3A00002          ; 0239E858
	.word    0xE3A01005          ; 0239E85C
	.word    0xE1C230B4          ; 0239E860
	.word    0xE12FFF1C          ; 0239E864
	.word    0x0380FFF4          ; 0239E868
	.word    0x037F8524          ; 0239E86C
	.word    0xE59F0010          ; 0239E870
	.word    0xE59FC010          ; 0239E874
	.word    0xE5900000          ; 0239E878
	.word    0xE28000C6          ; 0239E87C
	.word    0xE2800C03          ; 0239E880
	.word    0xE12FFF1C          ; 0239E884
	.word    0x0380FFF4          ; 0239E888
	.word    0x027EED68          ; 0239E88C


Sub_0239E890::
; Leaf function (calls nothing)
; arm at 0x0239E890, 0x5C bytes
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 0239E890 10402de9
	ldr      r0, [pc, #0x48]          ; 0239E894 48009fe5
	ldr      r1, [pc, #0x48]          ; 0239E898 48109fe5
	ldr      r3, [r0]                 ; 0239E89C 003090e5
	add      r0, r3, #0x24            ; 0239E8A0 240083e2
	add      r2, r0, #0x400           ; 0239E8A4 012b80e2
	ldrh     r0, [r2, #4]             ; 0239E8A8 b400d2e1
	add      r4, r3, #0x17c           ; 0239E8AC 5f4f83e2
	and      r0, r0, r1               ; 0239E8B0 010000e0
	strh     r0, [r2, #4]             ; 0239E8B4 b400c2e1
	ldr      r1, [r3, #0x424]         ; 0239E8B8 241493e5
	add      r0, r4, #0x84            ; 0239E8BC 840084e2
	bl       #0x33a8ba0               ; 0239E8C0 b62840eb
	ldrh     r0, [r4, #0x8c]          ; 0239E8C4 bc08d4e1
	cmp      r0, #0                   ; 0239E8C8 000050e3
	beq      .loc_0239E8DC            ; 0239E8CC 0200000a
	mov      r0, #2                   ; 0239E8D0 0200a0e3
	mov      r1, #0xb                 ; 0239E8D4 0b10a0e3
	bl       #0x33a83f4               ; 0239E8D8 c52640eb
.loc_0239E8DC:
	pop      {r4, lr}                 ; 0239E8DC 1040bde8
	bx       lr                       ; 0239E8E0 1eff2fe1
	.word    0x0380FFF4          ; 0239E8E4
	.word    0x0000FFFE          ; 0239E8E8


Sub_0239E8EC::
; General logic (not yet identified)
; arm at 0x0239E8EC, 0x78 bytes
; calls: Sub_0239BE6C, Sub_0239AF1C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239E8EC f8402de9
	ldr      r5, [pc, #0x68]          ; 0239E8F0 68509fe5
	mov      r6, r1                   ; 0239E8F4 0160a0e1
	ldr      r1, [r5]                 ; 0239E8F8 001095e5
	mov      r7, r0                   ; 0239E8FC 0070a0e1
	add      r0, r1, #0x188           ; 0239E900 620f81e2
	mov      r1, #0x18                ; 0239E904 1810a0e3
	bl       #0x33a86c8               ; 0239E908 6e2740eb
	movs     r4, r0                   ; 0239E90C 0040b0e1
	bne      .loc_0239E924            ; 0239E910 0300001a
	mov      r0, #1                   ; 0239E914 0100a0e3
	bl       Sub_0239BE6C             ; 0239E918 53f5ffeb
	mov      r0, #0                   ; 0239E91C 0000a0e3
	b        .loc_0239E958            ; 0239E920 0c0000ea
.loc_0239E924:
	mov      r0, #0x84                ; 0239E924 8400a0e3
	strh     r0, [r4, #0xc]           ; 0239E928 bc00c4e1
	mov      r0, #4                   ; 0239E92C 0400a0e3
	strh     r0, [r4, #0xe]           ; 0239E930 be00c4e1
	mov      r1, r7                   ; 0239E934 0710a0e1
	add      r0, r4, #0x10            ; 0239E938 100084e2
	bl       Sub_0239AF1C             ; 0239E93C 76f1ffeb
	strh     r6, [r4, #0x16]          ; 0239E940 b661c4e1
	ldr      r0, [r5]                 ; 0239E944 000095e5
	mov      r1, r4                   ; 0239E948 0410a0e1
	add      r0, r0, #0x188           ; 0239E94C 620f80e2
	bl       #0x33a8ba0               ; 0239E950 922840eb
	mov      r0, #1                   ; 0239E954 0100a0e3
.loc_0239E958:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239E958 f840bde8
	bx       lr                       ; 0239E95C 1eff2fe1
	.word    0x0380FFF4          ; 0239E960


Sub_0239E964::
; General logic (not yet identified)
; arm at 0x0239E964, 0x78 bytes
; calls: Sub_0239BE6C, Sub_0239AF1C
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239E964 f8402de9
	ldr      r5, [pc, #0x68]          ; 0239E968 68509fe5
	mov      r6, r1                   ; 0239E96C 0160a0e1
	ldr      r1, [r5]                 ; 0239E970 001095e5
	mov      r7, r0                   ; 0239E974 0070a0e1
	add      r0, r1, #0x188           ; 0239E978 620f81e2
	mov      r1, #0x18                ; 0239E97C 1810a0e3
	bl       #0x33a86c8               ; 0239E980 502740eb
	movs     r4, r0                   ; 0239E984 0040b0e1
	bne      .loc_0239E99C            ; 0239E988 0300001a
	mov      r0, #1                   ; 0239E98C 0100a0e3
	bl       Sub_0239BE6C             ; 0239E990 35f5ffeb
	mov      r0, #0                   ; 0239E994 0000a0e3
	b        .loc_0239E9D0            ; 0239E998 0c0000ea
.loc_0239E99C:
	mov      r0, #0x85                ; 0239E99C 8500a0e3
	strh     r0, [r4, #0xc]           ; 0239E9A0 bc00c4e1
	mov      r0, #4                   ; 0239E9A4 0400a0e3
	strh     r0, [r4, #0xe]           ; 0239E9A8 be00c4e1
	mov      r1, r7                   ; 0239E9AC 0710a0e1
	add      r0, r4, #0x10            ; 0239E9B0 100084e2
	bl       Sub_0239AF1C             ; 0239E9B4 58f1ffeb
	strh     r6, [r4, #0x16]          ; 0239E9B8 b661c4e1
	ldr      r0, [r5]                 ; 0239E9BC 000095e5
	mov      r1, r4                   ; 0239E9C0 0410a0e1
	add      r0, r0, #0x188           ; 0239E9C4 620f80e2
	bl       #0x33a8ba0               ; 0239E9C8 742840eb
	mov      r0, #1                   ; 0239E9CC 0100a0e3
.loc_0239E9D0:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239E9D0 f840bde8
	bx       lr                       ; 0239E9D4 1eff2fe1
	.word    0x0380FFF4          ; 0239E9D8


Sub_0239E9DC::
; Contains a loop
; arm at 0x0239E9DC, 0xF8 bytes
; calls: Sub_0239BE6C, Sub_0239AF1C, WifiRamRead8, WifiRamWrite8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0239E9DC f0412de9
	ldr      r3, [pc, #0xe4]          ; 0239E9E0 e4309fe5
	mov      r5, r1                   ; 0239E9E4 0150a0e1
	ldr      r1, [r3]                 ; 0239E9E8 001093e5
	mov      r7, r0                   ; 0239E9EC 0070a0e1
	add      r0, r1, #0x188           ; 0239E9F0 620f81e2
	mov      r1, #0x3a                ; 0239E9F4 3a10a0e3
	mov      r6, r2                   ; 0239E9F8 0260a0e1
	mov      r8, #0                   ; 0239E9FC 0080a0e3
	bl       #0x33a86c8               ; 0239EA00 302740eb
	movs     r4, r0                   ; 0239EA04 0040b0e1
	bne      .loc_0239EA1C            ; 0239EA08 0300001a
	mov      r0, #1                   ; 0239EA0C 0100a0e3
	bl       Sub_0239BE6C             ; 0239EA10 15f5ffeb
	mov      r0, r8                   ; 0239EA14 0800a0e1
	b        .loc_0239EAC4            ; 0239EA18 290000ea
.loc_0239EA1C:
	mov      r0, #0x86                ; 0239EA1C 8600a0e3
	strh     r0, [r4, #0xc]           ; 0239EA20 bc00c4e1
	mov      r2, #0x15                ; 0239EA24 1520a0e3
	mov      r1, r7                   ; 0239EA28 0710a0e1
	add      r0, r4, #0x10            ; 0239EA2C 100084e2
	strh     r2, [r4, #0xe]           ; 0239EA30 be20c4e1
	bl       Sub_0239AF1C             ; 0239EA34 38f1ffeb
	ldr      r1, [pc, #0x90]          ; 0239EA38 90109fe5
	add      r0, r6, #1               ; 0239EA3C 010086e2
	and      r1, r5, r1               ; 0239EA40 011005e0
	strh     r1, [r4, #0x16]          ; 0239EA44 b611c4e1
	bl       WifiRamRead8             ; 0239EA48 3ff4ffeb
	add      r7, r6, #2               ; 0239EA4C 027086e2
	strh     r0, [r4, #0x18]          ; 0239EA50 b801c4e1
	mov      r5, r8                   ; 0239EA54 0850a0e1
	add      r6, r4, #0x1a            ; 0239EA58 1a6084e2
	b        .loc_0239EA80            ; 0239EA5C 070000ea
.loc_0239EA60:
	cmp      r5, #0x20                ; 0239EA60 200055e3
	bhs      .loc_0239EA8C            ; 0239EA64 0800002a
	add      r0, r7, r5               ; 0239EA68 050087e0
	bl       WifiRamRead8             ; 0239EA6C 36f4ffeb
	mov      r1, r0                   ; 0239EA70 0010a0e1
	add      r0, r6, r5               ; 0239EA74 050086e0
	bl       WifiRamWrite8            ; 0239EA78 28f4ffeb
	add      r5, r5, #1               ; 0239EA7C 015085e2
.loc_0239EA80:
	ldrh     r0, [r4, #0x18]          ; 0239EA80 b801d4e1
	cmp      r5, r0                   ; 0239EA84 000055e1
	blo      .loc_0239EA60            ; 0239EA88 f4ffff3a
.loc_0239EA8C:
	add      r6, r4, #0x1a            ; 0239EA8C 1a6084e2
	b        .loc_0239EAA4            ; 0239EA90 030000ea
.loc_0239EA94:
	mov      r1, r8                   ; 0239EA94 0810a0e1
	add      r0, r6, r5               ; 0239EA98 050086e0
	bl       WifiRamWrite8            ; 0239EA9C 1ff4ffeb
	add      r5, r5, #1               ; 0239EAA0 015085e2
.loc_0239EAA4:
	cmp      r5, #0x20                ; 0239EAA4 200055e3
	blo      .loc_0239EA94            ; 0239EAA8 f9ffff3a
	ldr      r0, [pc, #0x18]          ; 0239EAAC 18009fe5
	mov      r1, r4                   ; 0239EAB0 0410a0e1
	ldr      r0, [r0]                 ; 0239EAB4 000090e5
	add      r0, r0, #0x188           ; 0239EAB8 620f80e2
	bl       #0x33a8ba0               ; 0239EABC 372840eb
	mov      r0, #1                   ; 0239EAC0 0100a0e3
.loc_0239EAC4:
	pop      {r4, r5, r6, r7, r8, lr} ; 0239EAC4 f041bde8
	bx       lr                       ; 0239EAC8 1eff2fe1
	.word    0x0380FFF4          ; 0239EACC
	.word    0x00000FFF          ; 0239EAD0


Sub_0239EAD4::
; Contains a loop
; arm at 0x0239EAD4, 0xEC bytes
; calls: Sub_0239BE6C, Sub_0239AF1C, WifiRamRead8, WifiRamWrite8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0239EAD4 f0412de9
	ldr      r3, [pc, #0xdc]          ; 0239EAD8 dc309fe5
	mov      r5, r1                   ; 0239EADC 0150a0e1
	ldr      r1, [r3]                 ; 0239EAE0 001093e5
	mov      r7, r0                   ; 0239EAE4 0070a0e1
	add      r0, r1, #0x188           ; 0239EAE8 620f81e2
	mov      r1, #0x3a                ; 0239EAEC 3a10a0e3
	mov      r6, r2                   ; 0239EAF0 0260a0e1
	mov      r8, #0                   ; 0239EAF4 0080a0e3
	bl       #0x33a86c8               ; 0239EAF8 f22640eb
	movs     r4, r0                   ; 0239EAFC 0040b0e1
	bne      .loc_0239EB14            ; 0239EB00 0300001a
	mov      r0, #1                   ; 0239EB04 0100a0e3
	bl       Sub_0239BE6C             ; 0239EB08 d7f4ffeb
	mov      r0, r8                   ; 0239EB0C 0800a0e1
	b        .loc_0239EBB4            ; 0239EB10 270000ea
.loc_0239EB14:
	mov      r0, #0x87                ; 0239EB14 8700a0e3
	strh     r0, [r4, #0xc]           ; 0239EB18 bc00c4e1
	mov      r0, #0x15                ; 0239EB1C 1500a0e3
	strh     r0, [r4, #0xe]           ; 0239EB20 be00c4e1
	mov      r1, r7                   ; 0239EB24 0710a0e1
	add      r0, r4, #0x10            ; 0239EB28 100084e2
	bl       Sub_0239AF1C             ; 0239EB2C faf0ffeb
	strh     r5, [r4, #0x16]          ; 0239EB30 b651c4e1
	add      r0, r6, #1               ; 0239EB34 010086e2
	bl       WifiRamRead8             ; 0239EB38 03f4ffeb
	add      r7, r6, #2               ; 0239EB3C 027086e2
	strh     r0, [r4, #0x18]          ; 0239EB40 b801c4e1
	mov      r5, r8                   ; 0239EB44 0850a0e1
	add      r6, r4, #0x1a            ; 0239EB48 1a6084e2
	b        .loc_0239EB70            ; 0239EB4C 070000ea
.loc_0239EB50:
	cmp      r5, #0x20                ; 0239EB50 200055e3
	bhs      .loc_0239EB7C            ; 0239EB54 0800002a
	add      r0, r7, r5               ; 0239EB58 050087e0
	bl       WifiRamRead8             ; 0239EB5C faf3ffeb
	mov      r1, r0                   ; 0239EB60 0010a0e1
	add      r0, r6, r5               ; 0239EB64 050086e0
	bl       WifiRamWrite8            ; 0239EB68 ecf3ffeb
	add      r5, r5, #1               ; 0239EB6C 015085e2
.loc_0239EB70:
	ldrh     r0, [r4, #0x18]          ; 0239EB70 b801d4e1
	cmp      r5, r0                   ; 0239EB74 000055e1
	blo      .loc_0239EB50            ; 0239EB78 f4ffff3a
.loc_0239EB7C:
	add      r6, r4, #0x1a            ; 0239EB7C 1a6084e2
	b        .loc_0239EB94            ; 0239EB80 030000ea
.loc_0239EB84:
	mov      r1, r8                   ; 0239EB84 0810a0e1
	add      r0, r6, r5               ; 0239EB88 050086e0
	bl       WifiRamWrite8            ; 0239EB8C e3f3ffeb
	add      r5, r5, #1               ; 0239EB90 015085e2
.loc_0239EB94:
	cmp      r5, #0x20                ; 0239EB94 200055e3
	blo      .loc_0239EB84            ; 0239EB98 f9ffff3a
	ldr      r0, [pc, #0x18]          ; 0239EB9C 18009fe5
	mov      r1, r4                   ; 0239EBA0 0410a0e1
	ldr      r0, [r0]                 ; 0239EBA4 000090e5
	add      r0, r0, #0x188           ; 0239EBA8 620f80e2
	bl       #0x33a8ba0               ; 0239EBAC fb2740eb
	mov      r0, #1                   ; 0239EBB0 0100a0e3
.loc_0239EBB4:
	pop      {r4, r5, r6, r7, r8, lr} ; 0239EBB4 f041bde8
	bx       lr                       ; 0239EBB8 1eff2fe1
	.word    0x0380FFF4          ; 0239EBBC


Sub_0239EBC0::
; General logic (not yet identified)
; arm at 0x0239EBC0, 0x78 bytes
; calls: Sub_0239BE6C, Sub_0239AF1C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239EBC0 f8402de9
	ldr      r5, [pc, #0x68]          ; 0239EBC4 68509fe5
	mov      r6, r1                   ; 0239EBC8 0160a0e1
	ldr      r1, [r5]                 ; 0239EBCC 001095e5
	mov      r7, r0                   ; 0239EBD0 0070a0e1
	add      r0, r1, #0x188           ; 0239EBD4 620f81e2
	mov      r1, #0x18                ; 0239EBD8 1810a0e3
	bl       #0x33a86c8               ; 0239EBDC b92640eb
	movs     r4, r0                   ; 0239EBE0 0040b0e1
	bne      .loc_0239EBF8            ; 0239EBE4 0300001a
	mov      r0, #1                   ; 0239EBE8 0100a0e3
	bl       Sub_0239BE6C             ; 0239EBEC 9ef4ffeb
	mov      r0, #0                   ; 0239EBF0 0000a0e3
	b        .loc_0239EC2C            ; 0239EBF4 0c0000ea
.loc_0239EBF8:
	mov      r0, #0x88                ; 0239EBF8 8800a0e3
	strh     r0, [r4, #0xc]           ; 0239EBFC bc00c4e1
	mov      r0, #4                   ; 0239EC00 0400a0e3
	strh     r0, [r4, #0xe]           ; 0239EC04 be00c4e1
	mov      r1, r7                   ; 0239EC08 0710a0e1
	add      r0, r4, #0x10            ; 0239EC0C 100084e2
	bl       Sub_0239AF1C             ; 0239EC10 c1f0ffeb
	strh     r6, [r4, #0x16]          ; 0239EC14 b661c4e1
	ldr      r0, [r5]                 ; 0239EC18 000095e5
	mov      r1, r4                   ; 0239EC1C 0410a0e1
	add      r0, r0, #0x188           ; 0239EC20 620f80e2
	bl       #0x33a8ba0               ; 0239EC24 dd2740eb
	mov      r0, #1                   ; 0239EC28 0100a0e3
.loc_0239EC2C:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239EC2C f840bde8
	bx       lr                       ; 0239EC30 1eff2fe1
	.word    0x0380FFF4          ; 0239EC34


Sub_0239EC38::
; General logic (not yet identified)
; arm at 0x0239EC38, 0x70 bytes
; calls: Sub_0239BE6C, Sub_0239AF1C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239EC38 70402de9
	ldr      r5, [pc, #0x60]          ; 0239EC3C 60509fe5
	mov      r6, r0                   ; 0239EC40 0060a0e1
	ldr      r0, [r5]                 ; 0239EC44 000095e5
	mov      r1, #0x16                ; 0239EC48 1610a0e3
	add      r0, r0, #0x188           ; 0239EC4C 620f80e2
	bl       #0x33a86c8               ; 0239EC50 9c2640eb
	movs     r4, r0                   ; 0239EC54 0040b0e1
	bne      .loc_0239EC6C            ; 0239EC58 0300001a
	mov      r0, #1                   ; 0239EC5C 0100a0e3
	bl       Sub_0239BE6C             ; 0239EC60 81f4ffeb
	mov      r0, #0                   ; 0239EC64 0000a0e3
	b        .loc_0239EC9C            ; 0239EC68 0b0000ea
.loc_0239EC6C:
	mov      r0, #0x8b                ; 0239EC6C 8b00a0e3
	strh     r0, [r4, #0xc]           ; 0239EC70 bc00c4e1
	mov      r0, #3                   ; 0239EC74 0300a0e3
	strh     r0, [r4, #0xe]           ; 0239EC78 be00c4e1
	mov      r1, r6                   ; 0239EC7C 0610a0e1
	add      r0, r4, #0x10            ; 0239EC80 100084e2
	bl       Sub_0239AF1C             ; 0239EC84 a4f0ffeb
	ldr      r0, [r5]                 ; 0239EC88 000095e5
	mov      r1, r4                   ; 0239EC8C 0410a0e1
	add      r0, r0, #0x188           ; 0239EC90 620f80e2
	bl       #0x33a8ba0               ; 0239EC94 c12740eb
	mov      r0, #1                   ; 0239EC98 0100a0e3
.loc_0239EC9C:
	pop      {r4, r5, r6, lr}         ; 0239EC9C 7040bde8
	bx       lr                       ; 0239ECA0 1eff2fe1
	.word    0x0380FFF4          ; 0239ECA4


Sub_0239ECA8::
; General logic (not yet identified)
; arm at 0x0239ECA8, 0x5C bytes
; calls: Sub_0239BE6C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239ECA8 10402de9
	ldr      r4, [pc, #0x4c]          ; 0239ECAC 4c409fe5
	mov      r1, #0x10                ; 0239ECB0 1010a0e3
	ldr      r0, [r4]                 ; 0239ECB4 000094e5
	add      r0, r0, #0x188           ; 0239ECB8 620f80e2
	bl       #0x33a86c8               ; 0239ECBC 812640eb
	movs     r1, r0                   ; 0239ECC0 0010b0e1
	bne      .loc_0239ECD8            ; 0239ECC4 0300001a
	mov      r0, #1                   ; 0239ECC8 0100a0e3
	bl       Sub_0239BE6C             ; 0239ECCC 66f4ffeb
	mov      r0, #0                   ; 0239ECD0 0000a0e3
	b        .loc_0239ECF8            ; 0239ECD4 070000ea
.loc_0239ECD8:
	mov      r0, #0x8c                ; 0239ECD8 8c00a0e3
	strh     r0, [r1, #0xc]           ; 0239ECDC bc00c1e1
	mov      r0, #0                   ; 0239ECE0 0000a0e3
	strh     r0, [r1, #0xe]           ; 0239ECE4 be00c1e1
	ldr      r0, [r4]                 ; 0239ECE8 000094e5
	add      r0, r0, #0x188           ; 0239ECEC 620f80e2
	bl       #0x33a8ba0               ; 0239ECF0 aa2740eb
	mov      r0, #1                   ; 0239ECF4 0100a0e3
.loc_0239ECF8:
	pop      {r4, lr}                 ; 0239ECF8 1040bde8
	bx       lr                       ; 0239ECFC 1eff2fe1
	.word    0x0380FFF4          ; 0239ED00


Sub_0239ED04::
; Contains a loop
; arm at 0x0239ED04, 0x11C bytes
; calls: Sub_0239BE6C, WifiRamWrite8, Sub_0239AF1C, WifiRamRead8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239ED04 f8402de9
	ldr      r1, [pc, #0x10c]         ; 0239ED08 0c119fe5
	mov      r6, r0                   ; 0239ED0C 0060a0e1
	ldr      r2, [r1]                 ; 0239ED10 002091e5
	add      r0, r2, #0x300           ; 0239ED14 030c82e2
	ldrh     r1, [r0, #0xe4]          ; 0239ED18 b41ed0e1
	add      r0, r2, #0x188           ; 0239ED1C 620f82e2
	add      r1, r1, #0x3e            ; 0239ED20 3e1081e2
	add      r4, r2, #0x344           ; 0239ED24 d14f82e2
	bl       #0x33a86c8               ; 0239ED28 662640eb
	movs     r5, r0                   ; 0239ED2C 0050b0e1
	bne      .loc_0239ED44            ; 0239ED30 0300001a
	mov      r0, #1                   ; 0239ED34 0100a0e3
	bl       Sub_0239BE6C             ; 0239ED38 4bf4ffeb
	mov      r0, #0                   ; 0239ED3C 0000a0e3
	b        .loc_0239EE14            ; 0239ED40 330000ea
.loc_0239ED44:
	mov      r0, #0x8d                ; 0239ED44 8d00a0e3
	strh     r0, [r5, #0xc]           ; 0239ED48 bc00c5e1
	ldrh     r1, [r4, #0xa0]          ; 0239ED4C b01ad4e1
	add      r0, r5, #0x1f            ; 0239ED50 1f0085e2
	add      r1, r1, #1               ; 0239ED54 011081e2
	add      r1, r1, r1, lsr #31      ; 0239ED58 a11f81e0
	asr      r1, r1, #1               ; 0239ED5C c110a0e1
	add      r1, r1, #0x16            ; 0239ED60 161081e2
	strh     r1, [r5, #0xe]           ; 0239ED64 be10c5e1
	ldrh     r1, [r6, #0x12]          ; 0239ED68 b211d6e1
	and      r1, r1, #0xff            ; 0239ED6C ff1001e2
	bl       WifiRamWrite8            ; 0239ED70 6af3ffeb
	ldrh     r1, [r6, #0xe]           ; 0239ED74 be10d6e1
	add      r0, r5, #0x1e            ; 0239ED78 1e0085e2
	and      r1, r1, #0xff            ; 0239ED7C ff1001e2
	bl       WifiRamWrite8            ; 0239ED80 66f3ffeb
	add      r0, r5, #0x2e            ; 0239ED84 2e0085e2
	add      r1, r6, #0x1e            ; 0239ED88 1e1086e2
	bl       Sub_0239AF1C             ; 0239ED8C 62f0ffeb
	ldrh     r2, [r4, #0xa0]          ; 0239ED90 b02ad4e1
	strh     r2, [r5, #0x16]          ; 0239ED94 b621c5e1
	cmp      r2, #0                   ; 0239ED98 000052e3
	beq      .loc_0239EDFC            ; 0239ED9C 1600000a
	ldrh     r0, [r4, #0xa2]          ; 0239EDA0 b20ad4e1
	tst      r0, #1                   ; 0239EDA4 010010e3
	ldr      r0, [r4, #0x9c]          ; 0239EDA8 9c0094e5
	beq      .loc_0239EDF0            ; 0239EDAC 0f00000a
	add      r7, r5, #0x3c            ; 0239EDB0 3c7085e2
	add      r6, r0, #1               ; 0239EDB4 016080e2
	mov      r4, #0                   ; 0239EDB8 0040a0e3
	b        .loc_0239EDE0            ; 0239EDBC 070000ea
.loc_0239EDC0:
	mov      r0, r6                   ; 0239EDC0 0600a0e1
	bl       WifiRamRead8             ; 0239EDC4 60f3ffeb
	mov      r1, r0                   ; 0239EDC8 0010a0e1
	mov      r0, r7                   ; 0239EDCC 0700a0e1
	bl       WifiRamWrite8            ; 0239EDD0 52f3ffeb
	add      r6, r6, #1               ; 0239EDD4 016086e2
	add      r7, r7, #1               ; 0239EDD8 017087e2
	add      r4, r4, #1               ; 0239EDDC 014084e2
.loc_0239EDE0:
	ldrh     r0, [r5, #0x16]          ; 0239EDE0 b601d5e1
	cmp      r4, r0                   ; 0239EDE4 000054e1
	blo      .loc_0239EDC0            ; 0239EDE8 f4ffff3a
	b        .loc_0239EDFC            ; 0239EDEC 020000ea
.loc_0239EDF0:
	add      r1, r5, #0x3c            ; 0239EDF0 3c1085e2
	add      r2, r2, #1               ; 0239EDF4 012082e2
	bl       #0x33ae620               ; 0239EDF8 083e40eb
.loc_0239EDFC:
	ldr      r0, [pc, #0x18]          ; 0239EDFC 18009fe5
	mov      r1, r5                   ; 0239EE00 0510a0e1
	ldr      r0, [r0]                 ; 0239EE04 000090e5
	add      r0, r0, #0x188           ; 0239EE08 620f80e2
	bl       #0x33a8ba0               ; 0239EE0C 632740eb
	mov      r0, #1                   ; 0239EE10 0100a0e3
.loc_0239EE14:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239EE14 f840bde8
	bx       lr                       ; 0239EE18 1eff2fe1
	.word    0x0380FFF4          ; 0239EE1C


Sub_0239EE20::
; Leaf function (calls nothing)
; arm at 0x0239EE20, 0x28 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 0239EE20 18109fe5
	ldr      ip, [pc, #0x18]          ; 0239EE24 18c09fe5
	ldr      r1, [r1]                 ; 0239EE28 001091e5
	mov      r0, #0                   ; 0239EE2C 0000a0e3
	add      r1, r1, #4               ; 0239EE30 041081e2
	mov      r2, #0x20                ; 0239EE34 2020a0e3
	add      r1, r1, #0x400           ; 0239EE38 011b81e2
	bx       ip                       ; 0239EE3C 1cff2fe1
	.word    0x0380FFF4          ; 0239EE40
	.word    0x037FE738          ; 0239EE44


Sub_0239EE48::
; General logic (not yet identified)
; arm at 0x0239EE48, 0xEC bytes
; calls: WifiHw_02399C64, WifiHw_02399CC0, WifiHw_02399CF0, WifiHw_02399D30, WifiHw_02399DAC, WifiHw_02399DE0, WifiHw_02399E94, WifiHw_02399EB8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239EE48 38402de9
	ldr      r2, [pc, #0xdc]          ; 0239EE4C dc209fe5
	mov      r5, r0                   ; 0239EE50 0050a0e1
	mov      r0, #1                   ; 0239EE54 0100a0e3
	strh     r0, [r1, #2]             ; 0239EE58 b200c1e1
	ldr      r1, [r2]                 ; 0239EE5C 001092e5
	add      r1, r1, #0x300           ; 0239EE60 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239EE64 bc14d1e1
	cmp      r1, #0x10                ; 0239EE68 100051e3
	bne      .loc_0239EF28            ; 0239EE6C 2d00001a
	add      r0, r5, #0x10            ; 0239EE70 100085e2
	bl       WifiHw_02399C64          ; 0239EE74 7aebffeb
	mov      r4, r0                   ; 0239EE78 0040a0e1
	ldrh     r0, [r5, #0x16]          ; 0239EE7C b601d5e1
	bl       WifiHw_02399CC0          ; 0239EE80 8eebffeb
	orr      r4, r4, r0               ; 0239EE84 004084e1
	ldrh     r0, [r5, #0x18]          ; 0239EE88 b801d5e1
	bl       WifiHw_02399CF0          ; 0239EE8C 97ebffeb
	orr      r4, r4, r0               ; 0239EE90 004084e1
	ldrh     r0, [r5, #0x1c]          ; 0239EE94 bc01d5e1
	bl       WifiHw_02399D30          ; 0239EE98 a4ebffeb
	orr      r4, r4, r0               ; 0239EE9C 004084e1
	ldrh     r0, [r5, #0x1e]          ; 0239EEA0 be01d5e1
	bl       WifiHw_02399DAC          ; 0239EEA4 c0ebffeb
	orr      r4, r4, r0               ; 0239EEA8 004084e1
	ldrh     r0, [r5, #0x20]          ; 0239EEAC b002d5e1
	bl       WifiHw_02399DE0          ; 0239EEB0 caebffeb
	orr      r4, r4, r0               ; 0239EEB4 004084e1
	ldrh     r0, [r5, #0x22]          ; 0239EEB8 b202d5e1
	bl       WifiHw_02399E94          ; 0239EEBC f4ebffeb
	orr      r4, r4, r0               ; 0239EEC0 004084e1
	add      r0, r5, #0x24            ; 0239EEC4 240085e2
	bl       WifiHw_02399EB8          ; 0239EEC8 faebffeb
	orr      r4, r4, r0               ; 0239EECC 004084e1
	ldrh     r0, [r5, #0x74]          ; 0239EED0 b407d5e1
	bl       Sub_02399F14             ; 0239EED4 0eecffeb
	orr      r4, r4, r0               ; 0239EED8 004084e1
	ldrh     r0, [r5, #0x76]          ; 0239EEDC b607d5e1
	bl       Sub_02399F4C             ; 0239EEE0 19ecffeb
	orr      r4, r4, r0               ; 0239EEE4 004084e1
	ldrh     r0, [r5, #0x78]          ; 0239EEE8 b807d5e1
	bl       Sub_02399F84             ; 0239EEEC 24ecffeb
	orr      r4, r4, r0               ; 0239EEF0 004084e1
	ldrh     r0, [r5, #0x7a]          ; 0239EEF4 ba07d5e1
	mov      r1, #0                   ; 0239EEF8 0010a0e3
	bl       WifiHw_02399FBC          ; 0239EEFC 2eecffeb
	orr      r4, r4, r0               ; 0239EF00 004084e1
	add      r0, r5, #0x7c            ; 0239EF04 7c0085e2
	bl       WifiHw_0239A074          ; 0239EF08 59ecffeb
	orr      r4, r4, r0               ; 0239EF0C 004084e1
	ldrh     r0, [r5, #0x9c]          ; 0239EF10 bc09d5e1
	bl       WifiHw_0239A0A4          ; 0239EF14 62ecffeb
	orr      r4, r4, r0               ; 0239EF18 004084e1
	ldrh     r0, [r5, #0x9e]          ; 0239EF1C be09d5e1
	bl       WifiHw_0239A164          ; 0239EF20 8fecffeb
	orr      r0, r4, r0               ; 0239EF24 000084e1
.loc_0239EF28:
	pop      {r3, r4, r5, lr}         ; 0239EF28 3840bde8
	bx       lr                       ; 0239EF2C 1eff2fe1
	.word    0x0380FFF4          ; 0239EF30


WifiHw_0239EF34::
; General logic (not yet identified)
; arm at 0x0239EF34, 0x40 bytes, class: wifi_hw
; calls: WifiHw_02399C64
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239EF34 08402de9
	ldr      r2, [pc, #0x30]          ; 0239EF38 30209fe5
	mov      r3, #1                   ; 0239EF3C 0130a0e3
	strh     r3, [r1, #2]             ; 0239EF40 b230c1e1
	ldr      r1, [r2]                 ; 0239EF44 001092e5
	add      r1, r1, #0x300           ; 0239EF48 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239EF4C bc14d1e1
	cmp      r1, #0x10                ; 0239EF50 100051e3
	bne      .loc_0239EF64            ; 0239EF54 0200001a
	add      r0, r0, #0x10            ; 0239EF58 100080e2
	bl       WifiHw_02399C64          ; 0239EF5C 40ebffeb
	mov      r3, r0                   ; 0239EF60 0030a0e1
.loc_0239EF64:
	mov      r0, r3                   ; 0239EF64 0300a0e1
	pop      {r3, lr}                 ; 0239EF68 0840bde8
	bx       lr                       ; 0239EF6C 1eff2fe1
	.word    0x0380FFF4          ; 0239EF70


Sub_0239EF74::
; Leaf function (calls nothing)
; arm at 0x0239EF74, 0x18 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239EF74 0120a0e3
	strh     r2, [r1, #2]             ; 0239EF78 b220c1e1
	ldrh     r0, [r0, #0x10]          ; 0239EF7C b001d0e1
	ldr      ip, [pc]                 ; 0239EF80 00c09fe5
	bx       ip                       ; 0239EF84 1cff2fe1
	.word    0x027E9DF0          ; 0239EF88


Sub_0239EF8C::
; General logic (not yet identified)
; arm at 0x0239EF8C, 0x40 bytes
; calls: WifiHw_02399CF0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239EF8C 08402de9
	ldr      r2, [pc, #0x30]          ; 0239EF90 30209fe5
	mov      r3, #1                   ; 0239EF94 0130a0e3
	strh     r3, [r1, #2]             ; 0239EF98 b230c1e1
	ldr      r1, [r2]                 ; 0239EF9C 001092e5
	add      r1, r1, #0x300           ; 0239EFA0 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239EFA4 bc14d1e1
	cmp      r1, #0x10                ; 0239EFA8 100051e3
	bne      .loc_0239EFBC            ; 0239EFAC 0200001a
	ldrh     r0, [r0, #0x10]          ; 0239EFB0 b001d0e1
	bl       WifiHw_02399CF0          ; 0239EFB4 4debffeb
	mov      r3, r0                   ; 0239EFB8 0030a0e1
.loc_0239EFBC:
	mov      r0, r3                   ; 0239EFBC 0300a0e1
	pop      {r3, lr}                 ; 0239EFC0 0840bde8
	bx       lr                       ; 0239EFC4 1eff2fe1
	.word    0x0380FFF4          ; 0239EFC8


WifiHw_0239EFCC::
; General logic (not yet identified)
; arm at 0x0239EFCC, 0x50 bytes, class: wifi_hw
; calls: WifiHw_02399D30
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239EFCC 08402de9
	ldr      r2, [pc, #0x40]          ; 0239EFD0 40209fe5
	mov      r3, #1                   ; 0239EFD4 0130a0e3
	strh     r3, [r1, #2]             ; 0239EFD8 b230c1e1
	ldr      r1, [r2]                 ; 0239EFDC 001092e5
	add      r1, r1, #0x300           ; 0239EFE0 031c81e2
	ldrh     r2, [r1, #0x4c]          ; 0239EFE4 bc24d1e1
	cmp      r2, #0x20                ; 0239EFE8 200052e3
	movhi    r0, r3                   ; 0239EFEC 0300a081
	bhi      .loc_0239F010            ; 0239EFF0 0600008a
	bne      .loc_0239F008            ; 0239EFF4 0300001a
	ldrh     r1, [r1, #0x56]          ; 0239EFF8 b615d1e1
	cmp      r1, #0                   ; 0239EFFC 000051e3
	movne    r0, r3                   ; 0239F000 0300a011
	bne      .loc_0239F010            ; 0239F004 0100001a
.loc_0239F008:
	ldrh     r0, [r0, #0x10]          ; 0239F008 b001d0e1
	bl       WifiHw_02399D30          ; 0239F00C 47ebffeb
.loc_0239F010:
	pop      {r3, lr}                 ; 0239F010 0840bde8
	bx       lr                       ; 0239F014 1eff2fe1
	.word    0x0380FFF4          ; 0239F018


Sub_0239F01C::
; Leaf function (calls nothing)
; arm at 0x0239F01C, 0x18 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239F01C 0120a0e3
	strh     r2, [r1, #2]             ; 0239F020 b220c1e1
	ldrh     r0, [r0, #0x10]          ; 0239F024 b001d0e1
	ldr      ip, [pc]                 ; 0239F028 00c09fe5
	bx       ip                       ; 0239F02C 1cff2fe1
	.word    0x027E9EDC          ; 0239F030


Sub_0239F034::
; Leaf function (calls nothing)
; arm at 0x0239F034, 0x18 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239F034 0120a0e3
	strh     r2, [r1, #2]             ; 0239F038 b220c1e1
	ldrh     r0, [r0, #0x10]          ; 0239F03C b001d0e1
	ldr      ip, [pc]                 ; 0239F040 00c09fe5
	bx       ip                       ; 0239F044 1cff2fe1
	.word    0x027E9F10          ; 0239F048


Sub_0239F04C::
; Leaf function (calls nothing)
; arm at 0x0239F04C, 0x18 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239F04C 0120a0e3
	strh     r2, [r1, #2]             ; 0239F050 b220c1e1
	ldrh     r0, [r0, #0x10]          ; 0239F054 b001d0e1
	ldr      ip, [pc]                 ; 0239F058 00c09fe5
	bx       ip                       ; 0239F05C 1cff2fe1
	.word    0x027E9FC4          ; 0239F060


Sub_0239F064::
; Leaf function (calls nothing)
; arm at 0x0239F064, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #0xc]           ; 0239F064 0cc09fe5
	mov      r2, #1                   ; 0239F068 0120a0e3
	add      r0, r0, #0x10            ; 0239F06C 100080e2
	strh     r2, [r1, #2]             ; 0239F070 b220c1e1
	bx       ip                       ; 0239F074 1cff2fe1
	.word    0x027E9FE8          ; 0239F078


Sub_0239F07C::
; General logic (not yet identified)
; arm at 0x0239F07C, 0x40 bytes
; calls: Sub_02399F14
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F07C 08402de9
	ldr      r2, [pc, #0x30]          ; 0239F080 30209fe5
	mov      r3, #1                   ; 0239F084 0130a0e3
	strh     r3, [r1, #2]             ; 0239F088 b230c1e1
	ldr      r1, [r2]                 ; 0239F08C 001092e5
	add      r1, r1, #0x300           ; 0239F090 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239F094 bc14d1e1
	cmp      r1, #0x20                ; 0239F098 200051e3
	bhi      .loc_0239F0AC            ; 0239F09C 0200008a
	ldrh     r0, [r0, #0x10]          ; 0239F0A0 b001d0e1
	bl       Sub_02399F14             ; 0239F0A4 9aebffeb
	mov      r3, r0                   ; 0239F0A8 0030a0e1
.loc_0239F0AC:
	mov      r0, r3                   ; 0239F0AC 0300a0e1
	pop      {r3, lr}                 ; 0239F0B0 0840bde8
	bx       lr                       ; 0239F0B4 1eff2fe1
	.word    0x0380FFF4          ; 0239F0B8


Sub_0239F0BC::
; Leaf function (calls nothing)
; arm at 0x0239F0BC, 0x18 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239F0BC 0120a0e3
	strh     r2, [r1, #2]             ; 0239F0C0 b220c1e1
	ldrh     r0, [r0, #0x10]          ; 0239F0C4 b001d0e1
	ldr      ip, [pc]                 ; 0239F0C8 00c09fe5
	bx       ip                       ; 0239F0CC 1cff2fe1
	.word    0x027EA07C          ; 0239F0D0


Sub_0239F0D4::
; Leaf function (calls nothing)
; arm at 0x0239F0D4, 0x18 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239F0D4 0120a0e3
	strh     r2, [r1, #2]             ; 0239F0D8 b220c1e1
	ldrh     r0, [r0, #0x10]          ; 0239F0DC b001d0e1
	ldr      ip, [pc]                 ; 0239F0E0 00c09fe5
	bx       ip                       ; 0239F0E4 1cff2fe1
	.word    0x027EA0B4          ; 0239F0E8


Sub_0239F0EC::
; Leaf function (calls nothing)
; arm at 0x0239F0EC, 0x1C bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239F0EC 0120a0e3
	strh     r2, [r1, #2]             ; 0239F0F0 b220c1e1
	ldrh     r0, [r0, #0x10]          ; 0239F0F4 b001d0e1
	ldr      ip, [pc, #4]             ; 0239F0F8 04c09fe5
	mov      r1, #0                   ; 0239F0FC 0010a0e3
	bx       ip                       ; 0239F100 1cff2fe1
	.word    0x027EA0EC          ; 0239F104


Sub_0239F108::
; Leaf function (calls nothing)
; arm at 0x0239F108, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #0xc]           ; 0239F108 0cc09fe5
	mov      r2, #1                   ; 0239F10C 0120a0e3
	add      r0, r0, #0x10            ; 0239F110 100080e2
	strh     r2, [r1, #2]             ; 0239F114 b220c1e1
	bx       ip                       ; 0239F118 1cff2fe1
	.word    0x027EA1A4          ; 0239F11C


Sub_0239F120::
; Leaf function (calls nothing)
; arm at 0x0239F120, 0x18 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239F120 0120a0e3
	strh     r2, [r1, #2]             ; 0239F124 b220c1e1
	ldrh     r0, [r0, #0x10]          ; 0239F128 b001d0e1
	ldr      ip, [pc]                 ; 0239F12C 00c09fe5
	bx       ip                       ; 0239F130 1cff2fe1
	.word    0x027EA1D4          ; 0239F134


Sub_0239F138::
; Leaf function (calls nothing)
; arm at 0x0239F138, 0x18 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239F138 0120a0e3
	strh     r2, [r1, #2]             ; 0239F13C b220c1e1
	ldrh     r0, [r0, #0x10]          ; 0239F140 b001d0e1
	ldr      ip, [pc]                 ; 0239F144 00c09fe5
	bx       ip                       ; 0239F148 1cff2fe1
	.word    0x027EA294          ; 0239F14C


WifiHw_0239F150::
; General logic (not yet identified)
; arm at 0x0239F150, 0x4C bytes, class: wifi_hw
; calls: WifiHw_0239A188, WifiHw_0239B420
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239F150 38402de9
	mov      r2, #1                   ; 0239F154 0120a0e3
	strh     r2, [r1, #2]             ; 0239F158 b220c1e1
	mov      r5, r0                   ; 0239F15C 0050a0e1
	ldrh     r0, [r5, #0x14]          ; 0239F160 b401d5e1
	cmp      r0, #0x3f                ; 0239F164 3f0050e3
	movhi    r0, #5                   ; 0239F168 0500a083
	bhi      .loc_0239F194            ; 0239F16C 0800008a
	ldrh     r0, [r5, #0x10]          ; 0239F170 b001d5e1
	ldrh     r1, [r5, #0x12]          ; 0239F174 b211d5e1
	bl       WifiHw_0239A188          ; 0239F178 02ecffeb
	movs     r4, r0                   ; 0239F17C 0040b0e1
	bne      .loc_0239F190            ; 0239F180 0200001a
	ldrh     r1, [r5, #0x14]          ; 0239F184 b411d5e1
	mov      r0, #0x2e                ; 0239F188 2e00a0e3
	bl       WifiHw_0239B420          ; 0239F18C a3f0ffeb
.loc_0239F190:
	mov      r0, r4                   ; 0239F190 0400a0e1
.loc_0239F194:
	pop      {r3, r4, r5, lr}         ; 0239F194 3840bde8
	bx       lr                       ; 0239F198 1eff2fe1


Sub_0239F19C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0239F19C, 0x108 bytes
; calls: WifiHw_0239AC70
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239F19C 10402de9
	ldr      ip, [pc, #0xf4]          ; 0239F1A0 f4c09fe5
	mov      r3, #1                   ; 0239F1A4 0130a0e3
	ldr      r2, [ip]                 ; 0239F1A8 00209ce5
	ldr      r2, [r2, #0x31c]         ; 0239F1AC 1c2392e5
	strh     r3, [r1, #2]             ; 0239F1B0 b230c1e1
	ldr      r1, [ip]                 ; 0239F1B4 00109ce5
	ldrh     r4, [r0, #0x10]          ; 0239F1B8 b041d0e1
	add      r1, r1, #0x300           ; 0239F1BC 031c81e2
	ldrh     r1, [r1, #0x22]          ; 0239F1C0 b212d1e1
	cmp      r4, r1                   ; 0239F1C4 010054e1
	blo      .loc_0239F1DC            ; 0239F1C8 0300003a
	rsb      r1, r3, #0x10000         ; 0239F1CC 011863e2
	cmp      r4, r1                   ; 0239F1D0 010054e1
	movne    r0, #5                   ; 0239F1D4 0500a013
	bne      .loc_0239F294            ; 0239F1D8 2d00001a
.loc_0239F1DC:
	ldrh     r3, [r0, #0x14]          ; 0239F1DC b431d0e1
	cmp      r3, #0x3f                ; 0239F1E0 3f0053e3
	bls      .loc_0239F1F8            ; 0239F1E4 0300009a
	ldr      r1, [pc, #0xb0]          ; 0239F1E8 b0109fe5
	cmp      r3, r1                   ; 0239F1EC 010053e1
	movne    r0, #5                   ; 0239F1F0 0500a013
	bne      .loc_0239F294            ; 0239F1F4 2600001a
.loc_0239F1F8:
	ldr      r1, [pc, #0xa0]          ; 0239F1F8 a0109fe5
	cmp      r4, r1                   ; 0239F1FC 010054e1
	bne      .loc_0239F24C            ; 0239F200 1100001a
	ldr      ip, [pc, #0x90]          ; 0239F204 90c09fe5
	mov      r4, #1                   ; 0239F208 0140a0e3
	mov      r3, #0x1c                ; 0239F20C 1c30a0e3
	b        .loc_0239F234            ; 0239F210 070000ea
.loc_0239F214:
	mla      lr, r4, r3, r2           ; 0239F214 94232ee0
	ldrh     r1, [r0, #0x12]          ; 0239F218 b211d0e1
	add      r4, r4, #1               ; 0239F21C 014084e2
	strh     r1, [lr, #0x1a]          ; 0239F220 ba11cee1
	ldrh     r1, [lr, #0x18]          ; 0239F224 b811dee1
	cmp      r1, #0                   ; 0239F228 000051e3
	ldrhne   r1, [r0, #0x12]          ; 0239F22C b211d011
	strhne   r1, [lr, #0x18]          ; 0239F230 b811ce11
.loc_0239F234:
	ldr      r1, [ip]                 ; 0239F234 00109ce5
	add      r1, r1, #0x300           ; 0239F238 031c81e2
	ldrh     r1, [r1, #0x22]          ; 0239F23C b212d1e1
	cmp      r4, r1                   ; 0239F240 010054e1
	blo      .loc_0239F214            ; 0239F244 f2ffff3a
	b        .loc_0239F280            ; 0239F248 0c0000ea
.loc_0239F24C:
	cmp      r4, #0                   ; 0239F24C 000054e3
	beq      .loc_0239F280            ; 0239F250 0a00000a
	mov      r1, #0x1c                ; 0239F254 1c10a0e3
	mla      r3, r4, r1, r2           ; 0239F258 942123e0
	ldrh     lr, [r0, #0x12]          ; 0239F25C b2e1d0e1
	add      ip, r2, #0x18            ; 0239F260 18c082e2
	strh     lr, [r3, #0x1a]          ; 0239F264 bae1c3e1
	ldrh     r2, [r0, #0x10]          ; 0239F268 b021d0e1
	mul      r3, r2, r1               ; 0239F26C 920103e0
	ldrh     r1, [ip, r3]             ; 0239F270 b3109ce1
	cmp      r1, #0                   ; 0239F274 000051e3
	ldrhne   r1, [r0, #0x12]          ; 0239F278 b211d011
	strhne   r1, [ip, r3]             ; 0239F27C b3108c11
.loc_0239F280:
	ldrh     r0, [r0, #0x14]          ; 0239F280 b401d0e1
	cmp      r0, #0                   ; 0239F284 000050e3
	beq      .loc_0239F290            ; 0239F288 0000000a
	bl       WifiHw_0239AC70          ; 0239F28C 77eeffeb
.loc_0239F290:
	mov      r0, #0                   ; 0239F290 0000a0e3
.loc_0239F294:
	pop      {r4, lr}                 ; 0239F294 1040bde8
	bx       lr                       ; 0239F298 1eff2fe1
	.word    0x0380FFF4          ; 0239F29C
	.word    0x0000FFFF          ; 0239F2A0


Sub_0239F2A4::
; Leaf function (calls nothing)
; arm at 0x0239F2A4, 0x58 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [pc, #0x4c]          ; 0239F2A4 4c209fe5
	mov      r3, #1                   ; 0239F2A8 0130a0e3
	strh     r3, [r1, #2]             ; 0239F2AC b230c1e1
	ldr      r1, [r2]                 ; 0239F2B0 001092e5
	add      r1, r1, #0x300           ; 0239F2B4 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239F2B8 bc14d1e1
	cmp      r1, #0x20                ; 0239F2BC 200051e3
	movhi    r0, r3                   ; 0239F2C0 0300a081
	bxhi     lr                       ; 0239F2C4 1eff2f81
	ldrh     r1, [r0, #0x10]          ; 0239F2C8 b011d0e1
	add      r1, r1, #1               ; 0239F2CC 011081e2
	strh     r1, [r0, #0x10]          ; 0239F2D0 b011c0e1
	ldr      r1, [r2]                 ; 0239F2D4 001092e5
	ldrh     r2, [r0, #0x10]          ; 0239F2D8 b021d0e1
	add      r0, r1, #0x300           ; 0239F2DC 030c81e2
	ldrh     r1, [r0, #0x20]          ; 0239F2E0 b012d0e1
	cmp      r2, r1                   ; 0239F2E4 010052e1
	movhi    r0, #5                   ; 0239F2E8 0500a083
	strhls   r2, [r0, #0x22]          ; 0239F2EC b222c091
	movls    r0, #0                   ; 0239F2F0 0000a093
	bx       lr                       ; 0239F2F4 1eff2fe1
	.word    0x0380FFF4          ; 0239F2F8


WifiHw_0239F2FC::
; General logic (not yet identified)
; arm at 0x0239F2FC, 0x40 bytes, class: wifi_hw
; calls: WifiHw_0239A1CC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F2FC 08402de9
	ldr      r2, [pc, #0x30]          ; 0239F300 30209fe5
	mov      r3, #1                   ; 0239F304 0130a0e3
	strh     r3, [r1, #2]             ; 0239F308 b230c1e1
	ldr      r1, [r2]                 ; 0239F30C 001092e5
	add      r1, r1, #0x300           ; 0239F310 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239F314 bc14d1e1
	cmp      r1, #0x10                ; 0239F318 100051e3
	blo      .loc_0239F32C            ; 0239F31C 0200003a
	ldrh     r0, [r0, #0x10]          ; 0239F320 b001d0e1
	bl       WifiHw_0239A1CC          ; 0239F324 a8ebffeb
	mov      r3, r0                   ; 0239F328 0030a0e1
.loc_0239F32C:
	mov      r0, r3                   ; 0239F32C 0300a0e1
	pop      {r3, lr}                 ; 0239F330 0840bde8
	bx       lr                       ; 0239F334 1eff2fe1
	.word    0x0380FFF4          ; 0239F338


WifiHw_0239F33C::
; General logic (not yet identified)
; arm at 0x0239F33C, 0x40 bytes, class: wifi_hw
; calls: WifiHw_0239A234
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F33C 08402de9
	ldr      r2, [pc, #0x30]          ; 0239F340 30209fe5
	mov      r3, r0                   ; 0239F344 0030a0e1
	mov      r0, #1                   ; 0239F348 0100a0e3
	strh     r0, [r1, #2]             ; 0239F34C b200c1e1
	ldr      r1, [r2]                 ; 0239F350 001092e5
	add      r1, r1, #0x300           ; 0239F354 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239F358 bc14d1e1
	cmp      r1, #0x10                ; 0239F35C 100051e3
	blo      .loc_0239F370            ; 0239F360 0200003a
	ldrh     r0, [r3, #0x10]          ; 0239F364 b001d3e1
	ldrh     r1, [r3, #0x12]          ; 0239F368 b211d3e1
	bl       WifiHw_0239A234          ; 0239F36C b0ebffeb
.loc_0239F370:
	pop      {r3, lr}                 ; 0239F370 0840bde8
	bx       lr                       ; 0239F374 1eff2fe1
	.word    0x0380FFF4          ; 0239F378


WifiHw_0239F37C::
; General logic (not yet identified)
; arm at 0x0239F37C, 0x40 bytes, class: wifi_hw
; calls: WifiHw_0239A300
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F37C 08402de9
	ldr      r2, [pc, #0x30]          ; 0239F380 30209fe5
	mov      r3, #1                   ; 0239F384 0130a0e3
	strh     r3, [r1, #2]             ; 0239F388 b230c1e1
	ldr      r1, [r2]                 ; 0239F38C 001092e5
	add      r1, r1, #0x300           ; 0239F390 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239F394 bc14d1e1
	cmp      r1, #0x10                ; 0239F398 100051e3
	blo      .loc_0239F3AC            ; 0239F39C 0200003a
	ldrh     r0, [r0, #0x10]          ; 0239F3A0 b001d0e1
	bl       WifiHw_0239A300          ; 0239F3A4 d5ebffeb
	mov      r3, r0                   ; 0239F3A8 0030a0e1
.loc_0239F3AC:
	mov      r0, r3                   ; 0239F3AC 0300a0e1
	pop      {r3, lr}                 ; 0239F3B0 0840bde8
	bx       lr                       ; 0239F3B4 1eff2fe1
	.word    0x0380FFF4          ; 0239F3B8


WifiHw_0239F3BC::
; General logic (not yet identified)
; arm at 0x0239F3BC, 0x40 bytes, class: wifi_hw
; calls: WifiHw_0239A340
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F3BC 08402de9
	ldr      r2, [pc, #0x30]          ; 0239F3C0 30209fe5
	mov      r3, #1                   ; 0239F3C4 0130a0e3
	strh     r3, [r1, #2]             ; 0239F3C8 b230c1e1
	ldr      r1, [r2]                 ; 0239F3CC 001092e5
	add      r1, r1, #0x300           ; 0239F3D0 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239F3D4 bc14d1e1
	cmp      r1, #0x10                ; 0239F3D8 100051e3
	blo      .loc_0239F3EC            ; 0239F3DC 0200003a
	ldrh     r0, [r0, #0x10]          ; 0239F3E0 b001d0e1
	bl       WifiHw_0239A340          ; 0239F3E4 d5ebffeb
	mov      r3, r0                   ; 0239F3E8 0030a0e1
.loc_0239F3EC:
	mov      r0, r3                   ; 0239F3EC 0300a0e1
	pop      {r3, lr}                 ; 0239F3F0 0840bde8
	bx       lr                       ; 0239F3F4 1eff2fe1
	.word    0x0380FFF4          ; 0239F3F8


Sub_0239F3FC::
; General logic (not yet identified)
; arm at 0x0239F3FC, 0x40 bytes
; calls: WifiHw_0239A390
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F3FC 08402de9
	ldr      r2, [pc, #0x30]          ; 0239F400 30209fe5
	mov      r3, #1                   ; 0239F404 0130a0e3
	strh     r3, [r1, #2]             ; 0239F408 b230c1e1
	ldr      r1, [r2]                 ; 0239F40C 001092e5
	add      r1, r1, #0x300           ; 0239F410 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239F414 bc14d1e1
	cmp      r1, #0x10                ; 0239F418 100051e3
	blo      .loc_0239F42C            ; 0239F41C 0200003a
	ldrh     r0, [r0, #0x10]          ; 0239F420 b001d0e1
	bl       WifiHw_0239A390          ; 0239F424 d9ebffeb
	mov      r3, r0                   ; 0239F428 0030a0e1
.loc_0239F42C:
	mov      r0, r3                   ; 0239F42C 0300a0e1
	pop      {r3, lr}                 ; 0239F430 0840bde8
	bx       lr                       ; 0239F434 1eff2fe1
	.word    0x0380FFF4          ; 0239F438


Sub_0239F43C::
; Leaf function (calls nothing)
; arm at 0x0239F43C, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #0xc]           ; 0239F43C 0cc09fe5
	mov      r2, #1                   ; 0239F440 0120a0e3
	add      r0, r0, #0x10            ; 0239F444 100080e2
	strh     r2, [r1, #2]             ; 0239F448 b220c1e1
	bx       ip                       ; 0239F44C 1cff2fe1
	.word    0x027EA500          ; 0239F450


Sub_0239F454::
; Leaf function (calls nothing)
; arm at 0x0239F454, 0x20 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #1                   ; 0239F454 0120a0e3
	strh     r2, [r1, #2]             ; 0239F458 b220c1e1
	mov      r1, r0                   ; 0239F45C 0010a0e1
	ldrh     r0, [r1, #0x10]          ; 0239F460 b001d1e1
	ldr      ip, [pc, #4]             ; 0239F464 04c09fe5
	add      r1, r1, #0x12            ; 0239F468 121081e2
	bx       ip                       ; 0239F46C 1cff2fe1
	.word    0x027EA568          ; 0239F470


WifiHw_0239F474::
; General logic (not yet identified)
; arm at 0x0239F474, 0x3C bytes, class: wifi_hw
; calls: WifiHw_0239A548
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F474 08402de9
	ldr      r2, [pc, #0x2c]          ; 0239F478 2c209fe5
	mov      r3, #1                   ; 0239F47C 0130a0e3
	strh     r3, [r1, #2]             ; 0239F480 b230c1e1
	ldr      r1, [r2]                 ; 0239F484 001092e5
	add      r1, r1, #0x300           ; 0239F488 031c81e2
	ldrh     r1, [r1, #0x2e]          ; 0239F48C be12d1e1
	cmp      r1, #1                   ; 0239F490 010051e3
	movne    r0, #0xb                 ; 0239F494 0b00a013
	bne      .loc_0239F4A4            ; 0239F498 0100001a
	ldrh     r0, [r0, #0x10]          ; 0239F49C b001d0e1
	bl       WifiHw_0239A548          ; 0239F4A0 28ecffeb
.loc_0239F4A4:
	pop      {r3, lr}                 ; 0239F4A4 0840bde8
	bx       lr                       ; 0239F4A8 1eff2fe1
	.word    0x0380FFF4          ; 0239F4AC


WifiHw_0239F4B0::
; General logic (not yet identified)
; arm at 0x0239F4B0, 0x3C bytes, class: wifi_hw
; calls: WifiHw_0239A5A0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F4B0 08402de9
	ldr      r2, [pc, #0x2c]          ; 0239F4B4 2c209fe5
	mov      r3, #1                   ; 0239F4B8 0130a0e3
	strh     r3, [r1, #2]             ; 0239F4BC b230c1e1
	ldr      r1, [r2]                 ; 0239F4C0 001092e5
	add      r1, r1, #0x300           ; 0239F4C4 031c81e2
	ldrh     r1, [r1, #0x2e]          ; 0239F4C8 be12d1e1
	cmp      r1, #1                   ; 0239F4CC 010051e3
	movne    r0, #0xb                 ; 0239F4D0 0b00a013
	bne      .loc_0239F4E0            ; 0239F4D4 0100001a
	ldrh     r0, [r0, #0x10]          ; 0239F4D8 b001d0e1
	bl       WifiHw_0239A5A0          ; 0239F4DC 2fecffeb
.loc_0239F4E0:
	pop      {r3, lr}                 ; 0239F4E0 0840bde8
	bx       lr                       ; 0239F4E4 1eff2fe1
	.word    0x0380FFF4          ; 0239F4E8


Sub_0239F4EC::
; General logic (not yet identified)
; arm at 0x0239F4EC, 0x40 bytes
; calls: WifiHw_0239A5E4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F4EC 08402de9
	ldr      r2, [pc, #0x30]          ; 0239F4F0 30209fe5
	mov      r3, #1                   ; 0239F4F4 0130a0e3
	strh     r3, [r1, #2]             ; 0239F4F8 b230c1e1
	ldr      r1, [r2]                 ; 0239F4FC 001092e5
	add      r1, r1, #0x300           ; 0239F500 031c81e2
	ldrh     r1, [r1, #0x2e]          ; 0239F504 be12d1e1
	cmp      r1, #2                   ; 0239F508 020051e3
	cmpne    r1, #3                   ; 0239F50C 03005113
	movne    r0, #0xb                 ; 0239F510 0b00a013
	bne      .loc_0239F520            ; 0239F514 0100001a
	ldrh     r0, [r0, #0x10]          ; 0239F518 b001d0e1
	bl       WifiHw_0239A5E4          ; 0239F51C 30ecffeb
.loc_0239F520:
	pop      {r3, lr}                 ; 0239F520 0840bde8
	bx       lr                       ; 0239F524 1eff2fe1
	.word    0x0380FFF4          ; 0239F528


Sub_0239F52C::
; General logic (not yet identified)
; arm at 0x0239F52C, 0x64 bytes
; calls: Sub_0239AD98
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F52C 08402de9
	ldr      r2, [pc, #0x54]          ; 0239F530 54209fe5
	mov      r3, #1                   ; 0239F534 0130a0e3
	strh     r3, [r1, #2]             ; 0239F538 b230c1e1
	ldr      r1, [r2]                 ; 0239F53C 001092e5
	mov      r3, r0                   ; 0239F540 0030a0e1
	add      r0, r1, #0x300           ; 0239F544 030c81e2
	ldrh     r0, [r0, #0x2e]          ; 0239F548 be02d0e1
	cmp      r0, #1                   ; 0239F54C 010050e3
	movne    r0, #0xb                 ; 0239F550 0b00a013
	bne      .loc_0239F584            ; 0239F554 0a00001a
	ldrh     r0, [r3, #0x10]          ; 0239F558 b001d3e1
	ldrh     r2, [r3, #0xe]           ; 0239F55C be20d3e1
	add      r1, r0, #1               ; 0239F560 011080e2
	add      r1, r1, r1, lsr #31      ; 0239F564 a11f81e0
	asr      r1, r1, #1               ; 0239F568 c110a0e1
	add      r1, r1, #1               ; 0239F56C 011081e2
	cmp      r2, r1                   ; 0239F570 010052e1
	movlt    r0, #4                   ; 0239F574 0400a0b3
	blt      .loc_0239F584            ; 0239F578 010000ba
	add      r1, r3, #0x12            ; 0239F57C 121083e2
	bl       Sub_0239AD98             ; 0239F580 04eeffeb
.loc_0239F584:
	pop      {r3, lr}                 ; 0239F584 0840bde8
	bx       lr                       ; 0239F588 1eff2fe1
	.word    0x0380FFF4          ; 0239F58C


Sub_0239F590::
; General logic (not yet identified)
; arm at 0x0239F590, 0x130 bytes
; calls: Sub_0239AF1C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239F590 38402de9
	ldr      r4, [pc, #0x120]         ; 0239F594 20419fe5
	mov      r5, r1                   ; 0239F598 0150a0e1
	mov      r0, #0x21                ; 0239F59C 2100a0e3
	strh     r0, [r5, #2]             ; 0239F5A0 b200c5e1
	ldr      r1, [r4]                 ; 0239F5A4 001094e5
	add      r0, r5, #6               ; 0239F5A8 060085e2
	add      r1, r1, #0x324           ; 0239F5AC c91f81e2
	bl       Sub_0239AF1C             ; 0239F5B0 59eeffeb
	ldr      r0, [r4]                 ; 0239F5B4 000094e5
	add      r1, r5, #0x22            ; 0239F5B8 221085e2
	add      r0, r0, #0x300           ; 0239F5BC 030c80e2
	ldrh     r0, [r0, #0x2a]          ; 0239F5C0 ba02d0e1
	mov      r2, #0x20                ; 0239F5C4 2020a0e3
	strh     r0, [r5, #0xc]           ; 0239F5C8 bc00c5e1
	ldr      r0, [r4]                 ; 0239F5CC 000094e5
	add      r0, r0, #0x300           ; 0239F5D0 030c80e2
	ldrh     r0, [r0, #0x2c]          ; 0239F5D4 bc02d0e1
	strh     r0, [r5, #0xe]           ; 0239F5D8 be00c5e1
	ldr      r0, [r4]                 ; 0239F5DC 000094e5
	add      r0, r0, #0x300           ; 0239F5E0 030c80e2
	ldrh     r0, [r0, #0xbe]          ; 0239F5E4 be0bd0e1
	strh     r0, [r5, #0x10]          ; 0239F5E8 b001c5e1
	ldr      r0, [r4]                 ; 0239F5EC 000094e5
	add      r0, r0, #0x300           ; 0239F5F0 030c80e2
	ldrh     r0, [r0, #0x2e]          ; 0239F5F4 be02d0e1
	strh     r0, [r5, #0x12]          ; 0239F5F8 b201c5e1
	ldr      r0, [r4]                 ; 0239F5FC 000094e5
	add      r0, r0, #0x300           ; 0239F600 030c80e2
	ldrh     r0, [r0, #0x30]          ; 0239F604 b003d0e1
	strh     r0, [r5, #0x14]          ; 0239F608 b401c5e1
	ldr      r0, [r4]                 ; 0239F60C 000094e5
	add      r0, r0, #0x300           ; 0239F610 030c80e2
	ldrh     r0, [r0, #0x34]          ; 0239F614 b403d0e1
	strh     r0, [r5, #0x16]          ; 0239F618 b601c5e1
	ldr      r0, [r4]                 ; 0239F61C 000094e5
	add      r0, r0, #0x300           ; 0239F620 030c80e2
	ldrh     r0, [r0, #0x36]          ; 0239F624 b603d0e1
	strh     r0, [r5, #0x18]          ; 0239F628 b801c5e1
	ldr      r0, [r4]                 ; 0239F62C 000094e5
	add      r0, r0, #0x300           ; 0239F630 030c80e2
	ldrh     r0, [r0, #0x3a]          ; 0239F634 ba03d0e1
	lsl      r0, r0, #0x1f            ; 0239F638 800fa0e1
	lsr      r0, r0, #0x1f            ; 0239F63C a00fa0e1
	strh     r0, [r5, #0x1a]          ; 0239F640 ba01c5e1
	ldr      r0, [r4]                 ; 0239F644 000094e5
	add      r0, r0, #0x300           ; 0239F648 030c80e2
	ldrh     r0, [r0, #0x3a]          ; 0239F64C ba03d0e1
	lsl      r0, r0, #0x1e            ; 0239F650 000fa0e1
	lsr      r0, r0, #0x1f            ; 0239F654 a00fa0e1
	strh     r0, [r5, #0x1c]          ; 0239F658 bc01c5e1
	ldr      r0, [r4]                 ; 0239F65C 000094e5
	add      r0, r0, #0x300           ; 0239F660 030c80e2
	ldrh     r0, [r0, #0xc2]          ; 0239F664 b20cd0e1
	strh     r0, [r5, #0x1e]          ; 0239F668 be01c5e1
	ldr      r0, [r4]                 ; 0239F66C 000094e5
	add      r0, r0, #0x300           ; 0239F670 030c80e2
	ldrh     r0, [r0, #0x3c]          ; 0239F674 bc03d0e1
	strh     r0, [r5, #0x20]          ; 0239F678 b002c5e1
	ldr      r0, [r4]                 ; 0239F67C 000094e5
	add      r0, r0, #0x384           ; 0239F680 e10f80e2
	bl       #0x33ae620               ; 0239F684 e53b40eb
	ldr      r1, [r4]                 ; 0239F688 001094e5
	mov      r0, #0                   ; 0239F68C 0000a0e3
	add      r1, r1, #0x300           ; 0239F690 031c81e2
	ldrh     r1, [r1, #0x3a]          ; 0239F694 ba13d1e1
	lsl      r1, r1, #0x1d            ; 0239F698 811ea0e1
	lsr      r1, r1, #0x1f            ; 0239F69C a11fa0e1
	strh     r1, [r5, #0x42]          ; 0239F6A0 b214c5e1
	ldr      r1, [r4]                 ; 0239F6A4 001094e5
	add      r1, r1, #0x300           ; 0239F6A8 031c81e2
	ldrh     r1, [r1, #0x32]          ; 0239F6AC b213d1e1
	strh     r1, [r5, #0x44]          ; 0239F6B0 b414c5e1
	pop      {r3, r4, r5, lr}         ; 0239F6B4 3840bde8
	bx       lr                       ; 0239F6B8 1eff2fe1
	.word    0x0380FFF4          ; 0239F6BC


Sub_0239F6C0::
; General logic (not yet identified)
; arm at 0x0239F6C0, 0x30 bytes
; calls: Sub_0239AF1C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239F6C0 08402de9
	ldr      r0, [pc, #0x20]          ; 0239F6C4 20009fe5
	mov      r2, #4                   ; 0239F6C8 0420a0e3
	strh     r2, [r1, #2]             ; 0239F6CC b220c1e1
	ldr      r2, [r0]                 ; 0239F6D0 002090e5
	add      r0, r1, #6               ; 0239F6D4 060081e2
	add      r1, r2, #0x324           ; 0239F6D8 c91f82e2
	bl       Sub_0239AF1C             ; 0239F6DC 0eeeffeb
	mov      r0, #0                   ; 0239F6E0 0000a0e3
	pop      {r3, lr}                 ; 0239F6E4 0840bde8
	bx       lr                       ; 0239F6E8 1eff2fe1
	.word    0x0380FFF4          ; 0239F6EC


Sub_0239F6F0::
; Leaf function (calls nothing)
; arm at 0x0239F6F0, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239F6F0 1c009fe5
	mov      r2, #2                   ; 0239F6F4 0220a0e3
	strh     r2, [r1, #2]             ; 0239F6F8 b220c1e1
	ldr      r2, [r0]                 ; 0239F6FC 002090e5
	mov      r0, #0                   ; 0239F700 0000a0e3
	add      r2, r2, #0x300           ; 0239F704 032c82e2
	ldrh     r2, [r2, #0x2a]          ; 0239F708 ba22d2e1
	strh     r2, [r1, #6]             ; 0239F70C b620c1e1
	bx       lr                       ; 0239F710 1eff2fe1
	.word    0x0380FFF4          ; 0239F714


Sub_0239F718::
; Leaf function (calls nothing)
; arm at 0x0239F718, 0x38 bytes
; called from 0 known site(s)
	.arm
	ldr      r3, [pc, #0x2c]          ; 0239F718 2c309fe5
	mov      r0, #3                   ; 0239F71C 0300a0e3
	strh     r0, [r1, #2]             ; 0239F720 b200c1e1
	ldr      r2, [r3]                 ; 0239F724 002093e5
	mov      r0, #0                   ; 0239F728 0000a0e3
	add      r2, r2, #0x300           ; 0239F72C 032c82e2
	ldrh     r2, [r2, #0x2c]          ; 0239F730 bc22d2e1
	strh     r2, [r1, #6]             ; 0239F734 b620c1e1
	ldr      r2, [r3]                 ; 0239F738 002093e5
	add      r2, r2, #0x300           ; 0239F73C 032c82e2
	ldrh     r2, [r2, #0xbe]          ; 0239F740 be2bd2e1
	strh     r2, [r1, #8]             ; 0239F744 b820c1e1
	bx       lr                       ; 0239F748 1eff2fe1
	.word    0x0380FFF4          ; 0239F74C


Sub_0239F750::
; Leaf function (calls nothing)
; arm at 0x0239F750, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239F750 1c009fe5
	mov      r2, #2                   ; 0239F754 0220a0e3
	strh     r2, [r1, #2]             ; 0239F758 b220c1e1
	ldr      r2, [r0]                 ; 0239F75C 002090e5
	mov      r0, #0                   ; 0239F760 0000a0e3
	add      r2, r2, #0x300           ; 0239F764 032c82e2
	ldrh     r2, [r2, #0x2e]          ; 0239F768 be22d2e1
	strh     r2, [r1, #6]             ; 0239F76C b620c1e1
	bx       lr                       ; 0239F770 1eff2fe1
	.word    0x0380FFF4          ; 0239F774


Sub_0239F778::
; Leaf function (calls nothing)
; arm at 0x0239F778, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239F778 1c009fe5
	mov      r2, #2                   ; 0239F77C 0220a0e3
	strh     r2, [r1, #2]             ; 0239F780 b220c1e1
	ldr      r2, [r0]                 ; 0239F784 002090e5
	mov      r0, #0                   ; 0239F788 0000a0e3
	add      r2, r2, #0x300           ; 0239F78C 032c82e2
	ldrh     r2, [r2, #0x30]          ; 0239F790 b023d2e1
	strh     r2, [r1, #6]             ; 0239F794 b620c1e1
	bx       lr                       ; 0239F798 1eff2fe1
	.word    0x0380FFF4          ; 0239F79C


Sub_0239F7A0::
; Leaf function (calls nothing)
; arm at 0x0239F7A0, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239F7A0 1c009fe5
	mov      r2, #2                   ; 0239F7A4 0220a0e3
	strh     r2, [r1, #2]             ; 0239F7A8 b220c1e1
	ldr      r2, [r0]                 ; 0239F7AC 002090e5
	mov      r0, #0                   ; 0239F7B0 0000a0e3
	add      r2, r2, #0x300           ; 0239F7B4 032c82e2
	ldrh     r2, [r2, #0x34]          ; 0239F7B8 b423d2e1
	strh     r2, [r1, #6]             ; 0239F7BC b620c1e1
	bx       lr                       ; 0239F7C0 1eff2fe1
	.word    0x0380FFF4          ; 0239F7C4


Sub_0239F7C8::
; Leaf function (calls nothing)
; arm at 0x0239F7C8, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239F7C8 1c009fe5
	mov      r2, #2                   ; 0239F7CC 0220a0e3
	strh     r2, [r1, #2]             ; 0239F7D0 b220c1e1
	ldr      r2, [r0]                 ; 0239F7D4 002090e5
	mov      r0, #0                   ; 0239F7D8 0000a0e3
	add      r2, r2, #0x300           ; 0239F7DC 032c82e2
	ldrh     r2, [r2, #0x36]          ; 0239F7E0 b623d2e1
	strh     r2, [r1, #6]             ; 0239F7E4 b620c1e1
	bx       lr                       ; 0239F7E8 1eff2fe1
	.word    0x0380FFF4          ; 0239F7EC


Sub_0239F7F0::
; Leaf function (calls nothing)
; arm at 0x0239F7F0, 0x30 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 0239F7F0 24009fe5
	mov      r2, #2                   ; 0239F7F4 0220a0e3
	strh     r2, [r1, #2]             ; 0239F7F8 b220c1e1
	ldr      r2, [r0]                 ; 0239F7FC 002090e5
	mov      r0, #0                   ; 0239F800 0000a0e3
	add      r2, r2, #0x300           ; 0239F804 032c82e2
	ldrh     r2, [r2, #0x3a]          ; 0239F808 ba23d2e1
	lsl      r2, r2, #0x1f            ; 0239F80C 822fa0e1
	lsr      r2, r2, #0x1f            ; 0239F810 a22fa0e1
	strh     r2, [r1, #6]             ; 0239F814 b620c1e1
	bx       lr                       ; 0239F818 1eff2fe1
	.word    0x0380FFF4          ; 0239F81C


Sub_0239F820::
; Leaf function (calls nothing)
; arm at 0x0239F820, 0x30 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 0239F820 24009fe5
	mov      r2, #2                   ; 0239F824 0220a0e3
	strh     r2, [r1, #2]             ; 0239F828 b220c1e1
	ldr      r2, [r0]                 ; 0239F82C 002090e5
	mov      r0, #0                   ; 0239F830 0000a0e3
	add      r2, r2, #0x300           ; 0239F834 032c82e2
	ldrh     r2, [r2, #0x3a]          ; 0239F838 ba23d2e1
	lsl      r2, r2, #0x1e            ; 0239F83C 022fa0e1
	lsr      r2, r2, #0x1f            ; 0239F840 a22fa0e1
	strh     r2, [r1, #6]             ; 0239F844 b620c1e1
	bx       lr                       ; 0239F848 1eff2fe1
	.word    0x0380FFF4          ; 0239F84C


Sub_0239F850::
; Leaf function (calls nothing)
; arm at 0x0239F850, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239F850 1c009fe5
	mov      r2, #2                   ; 0239F854 0220a0e3
	strh     r2, [r1, #2]             ; 0239F858 b220c1e1
	ldr      r2, [r0]                 ; 0239F85C 002090e5
	mov      r0, #0                   ; 0239F860 0000a0e3
	add      r2, r2, #0x300           ; 0239F864 032c82e2
	ldrh     r2, [r2, #0xc2]          ; 0239F868 b22cd2e1
	strh     r2, [r1, #6]             ; 0239F86C b620c1e1
	bx       lr                       ; 0239F870 1eff2fe1
	.word    0x0380FFF4          ; 0239F874


Sub_0239F878::
; Leaf function (calls nothing)
; arm at 0x0239F878, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239F878 1c009fe5
	mov      r2, #2                   ; 0239F87C 0220a0e3
	strh     r2, [r1, #2]             ; 0239F880 b220c1e1
	ldr      r2, [r0]                 ; 0239F884 002090e5
	mov      r0, #0                   ; 0239F888 0000a0e3
	add      r2, r2, #0x300           ; 0239F88C 032c82e2
	ldrh     r2, [r2, #0x3c]          ; 0239F890 bc23d2e1
	strh     r2, [r1, #6]             ; 0239F894 b620c1e1
	bx       lr                       ; 0239F898 1eff2fe1
	.word    0x0380FFF4          ; 0239F89C


Memcpy_0239F8A0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239F8A0, 0x3C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x30]          ; 0239F8A0 30009fe5
	mov      r2, #0x11                ; 0239F8A4 1120a0e3
	strh     r2, [r1, #2]             ; 0239F8A8 b220c1e1
	ldr      r0, [r0]                 ; 0239F8AC 000090e5
	add      r3, r1, #6               ; 0239F8B0 063081e2
	add      r2, r0, #0x384           ; 0239F8B4 e12f80e2
	mov      r1, #0                   ; 0239F8B8 0010a0e3
.loc_0239F8BC:
	ldrh     r0, [r2], #2             ; 0239F8BC b200d2e0
	add      r1, r1, #1               ; 0239F8C0 011081e2
	cmp      r1, #0x10                ; 0239F8C4 100051e3
	strh     r0, [r3], #2             ; 0239F8C8 b200c3e0
	blo      .loc_0239F8BC            ; 0239F8CC faffff3a
	mov      r0, #0                   ; 0239F8D0 0000a0e3
	bx       lr                       ; 0239F8D4 1eff2fe1
	.word    0x0380FFF4          ; 0239F8D8


Sub_0239F8DC::
; Leaf function (calls nothing)
; arm at 0x0239F8DC, 0x30 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 0239F8DC 24009fe5
	mov      r2, #2                   ; 0239F8E0 0220a0e3
	strh     r2, [r1, #2]             ; 0239F8E4 b220c1e1
	ldr      r2, [r0]                 ; 0239F8E8 002090e5
	mov      r0, #0                   ; 0239F8EC 0000a0e3
	add      r2, r2, #0x300           ; 0239F8F0 032c82e2
	ldrh     r2, [r2, #0x3a]          ; 0239F8F4 ba23d2e1
	lsl      r2, r2, #0x1d            ; 0239F8F8 822ea0e1
	lsr      r2, r2, #0x1f            ; 0239F8FC a22fa0e1
	strh     r2, [r1, #6]             ; 0239F900 b620c1e1
	bx       lr                       ; 0239F904 1eff2fe1
	.word    0x0380FFF4          ; 0239F908


Sub_0239F90C::
; Leaf function (calls nothing)
; arm at 0x0239F90C, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239F90C 1c009fe5
	mov      r2, #2                   ; 0239F910 0220a0e3
	strh     r2, [r1, #2]             ; 0239F914 b220c1e1
	ldr      r2, [r0]                 ; 0239F918 002090e5
	mov      r0, #0                   ; 0239F91C 0000a0e3
	add      r2, r2, #0x300           ; 0239F920 032c82e2
	ldrh     r2, [r2, #0x32]          ; 0239F924 b223d2e1
	strh     r2, [r1, #6]             ; 0239F928 b620c1e1
	bx       lr                       ; 0239F92C 1eff2fe1
	.word    0x0380FFF4          ; 0239F930


WifiHw_0239F934::
; General logic (not yet identified)
; arm at 0x0239F934, 0x40 bytes, class: wifi_hw
; calls: WifiHw_0239B3FC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239F934 10402de9
	mov      r4, r1                   ; 0239F938 0140a0e1
	mov      r1, #4                   ; 0239F93C 0410a0e3
	mov      r0, #0x13                ; 0239F940 1300a0e3
	strh     r1, [r4, #2]             ; 0239F944 b210c4e1
	bl       WifiHw_0239B3FC          ; 0239F948 abeeffeb
	strh     r0, [r4, #6]             ; 0239F94C b600c4e1
	mov      r0, #0x35                ; 0239F950 3500a0e3
	bl       WifiHw_0239B3FC          ; 0239F954 a8eeffeb
	strh     r0, [r4, #8]             ; 0239F958 b800c4e1
	mov      r0, #0x2e                ; 0239F95C 2e00a0e3
	bl       WifiHw_0239B3FC          ; 0239F960 a5eeffeb
	strh     r0, [r4, #0xa]           ; 0239F964 ba00c4e1
	mov      r0, #0                   ; 0239F968 0000a0e3
	pop      {r4, lr}                 ; 0239F96C 1040bde8
	bx       lr                       ; 0239F970 1eff2fe1


Sub_0239F974::
; Leaf function (calls nothing)
; arm at 0x0239F974, 0x2C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 0239F974 20009fe5
	mov      r2, #2                   ; 0239F978 0220a0e3
	strh     r2, [r1, #2]             ; 0239F97C b220c1e1
	ldr      r2, [r0]                 ; 0239F980 002090e5
	mov      r0, #0                   ; 0239F984 0000a0e3
	add      r2, r2, #0x300           ; 0239F988 032c82e2
	ldrh     r2, [r2, #0x22]          ; 0239F98C b222d2e1
	sub      r2, r2, #1               ; 0239F990 012042e2
	strh     r2, [r1, #6]             ; 0239F994 b620c1e1
	bx       lr                       ; 0239F998 1eff2fe1
	.word    0x0380FFF4          ; 0239F99C


Sub_0239F9A0::
; Leaf function (calls nothing)
; arm at 0x0239F9A0, 0x3C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x30]          ; 0239F9A0 30009fe5
	mov      r2, #2                   ; 0239F9A4 0220a0e3
	strh     r2, [r1, #2]             ; 0239F9A8 b220c1e1
	ldr      r0, [r0]                 ; 0239F9AC 000090e5
	add      r0, r0, #0x300           ; 0239F9B0 030c80e2
	ldrh     r2, [r0, #0x4c]          ; 0239F9B4 bc24d0e1
	cmp      r2, #0x10                ; 0239F9B8 100052e3
	movlo    r0, #1                   ; 0239F9BC 0100a033
	ldrhhs   r2, [r0, #0x3a]          ; 0239F9C0 ba23d021
	movhs    r0, #0                   ; 0239F9C4 0000a023
	lslhs    r2, r2, #0x1c            ; 0239F9C8 022ea021
	lsrhs    r2, r2, #0x1f            ; 0239F9CC a22fa021
	strhhs   r2, [r1, #6]             ; 0239F9D0 b620c121
	bx       lr                       ; 0239F9D4 1eff2fe1
	.word    0x0380FFF4          ; 0239F9D8


Sub_0239F9DC::
; Leaf function (calls nothing)
; arm at 0x0239F9DC, 0x60 bytes
; called from 0 known site(s)
	.arm
	ldr      r3, [pc, #0x54]          ; 0239F9DC 54309fe5
	mov      r0, #3                   ; 0239F9E0 0300a0e3
	strh     r0, [r1, #2]             ; 0239F9E4 b200c1e1
	ldr      r0, [r3]                 ; 0239F9E8 000093e5
	add      r0, r0, #0x300           ; 0239F9EC 030c80e2
	ldrh     r2, [r0, #0x4c]          ; 0239F9F0 bc24d0e1
	cmp      r2, #0x10                ; 0239F9F4 100052e3
	movlo    r0, #1                   ; 0239F9F8 0100a033
	bxlo     lr                       ; 0239F9FC 1eff2f31
	ldrh     r2, [r0, #0x3a]          ; 0239FA00 ba23d0e1
	mov      r0, #0                   ; 0239FA04 0000a0e3
	lsl      r2, r2, #0x1b            ; 0239FA08 822da0e1
	lsr      r2, r2, #0x1f            ; 0239FA0C a22fa0e1
	strh     r2, [r1, #6]             ; 0239FA10 b620c1e1
	ldr      r2, [r3]                 ; 0239FA14 002093e5
	add      r2, r2, #0x300           ; 0239FA18 032c82e2
	ldrh     r3, [r2, #0x3a]          ; 0239FA1C ba33d2e1
	lsl      r2, r3, #0x1c            ; 0239FA20 032ea0e1
	lsl      r3, r3, #0x1a            ; 0239FA24 033da0e1
	lsr      r2, r2, #0x1f            ; 0239FA28 a22fa0e1
	eor      r2, r2, r3, lsr #31      ; 0239FA2C a32f22e0
	strh     r2, [r1, #8]             ; 0239FA30 b820c1e1
	bx       lr                       ; 0239FA34 1eff2fe1
	.word    0x0380FFF4          ; 0239FA38


Sub_0239FA3C::
; Leaf function (calls nothing)
; arm at 0x0239FA3C, 0x3C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x30]          ; 0239FA3C 30009fe5
	mov      r2, #2                   ; 0239FA40 0220a0e3
	strh     r2, [r1, #2]             ; 0239FA44 b220c1e1
	ldr      r0, [r0]                 ; 0239FA48 000090e5
	add      r0, r0, #0x300           ; 0239FA4C 030c80e2
	ldrh     r2, [r0, #0x4c]          ; 0239FA50 bc24d0e1
	cmp      r2, #0x10                ; 0239FA54 100052e3
	movlo    r0, #1                   ; 0239FA58 0100a033
	ldrhhs   r2, [r0, #0x3a]          ; 0239FA5C ba23d021
	movhs    r0, #0                   ; 0239FA60 0000a023
	lslhs    r2, r2, #0x19            ; 0239FA64 822ca021
	lsrhs    r2, r2, #0x1f            ; 0239FA68 a22fa021
	strhhs   r2, [r1, #6]             ; 0239FA6C b620c121
	bx       lr                       ; 0239FA70 1eff2fe1
	.word    0x0380FFF4          ; 0239FA74


Sub_0239FA78::
; Leaf function (calls nothing)
; arm at 0x0239FA78, 0x3C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x30]          ; 0239FA78 30009fe5
	mov      r2, #2                   ; 0239FA7C 0220a0e3
	strh     r2, [r1, #2]             ; 0239FA80 b220c1e1
	ldr      r0, [r0]                 ; 0239FA84 000090e5
	add      r0, r0, #0x300           ; 0239FA88 030c80e2
	ldrh     r2, [r0, #0x4c]          ; 0239FA8C bc24d0e1
	cmp      r2, #0x10                ; 0239FA90 100052e3
	movlo    r0, #1                   ; 0239FA94 0100a033
	ldrhhs   r2, [r0, #0x3a]          ; 0239FA98 ba23d021
	movhs    r0, #0                   ; 0239FA9C 0000a023
	lslhs    r2, r2, #0x18            ; 0239FAA0 022ca021
	lsrhs    r2, r2, #0x1f            ; 0239FAA4 a22fa021
	strhhs   r2, [r1, #6]             ; 0239FAA8 b620c121
	bx       lr                       ; 0239FAAC 1eff2fe1
	.word    0x0380FFF4          ; 0239FAB0


Sub_0239FAB4::
; Leaf function (calls nothing)
; arm at 0x0239FAB4, 0x3C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x30]          ; 0239FAB4 30009fe5
	mov      r2, #2                   ; 0239FAB8 0220a0e3
	strh     r2, [r1, #2]             ; 0239FABC b220c1e1
	ldr      r0, [r0]                 ; 0239FAC0 000090e5
	add      r0, r0, #0x300           ; 0239FAC4 030c80e2
	ldrh     r2, [r0, #0x4c]          ; 0239FAC8 bc24d0e1
	cmp      r2, #0x10                ; 0239FACC 100052e3
	movlo    r0, #1                   ; 0239FAD0 0100a033
	ldrhhs   r2, [r0, #0x3a]          ; 0239FAD4 ba23d021
	movhs    r0, #0                   ; 0239FAD8 0000a023
	lslhs    r2, r2, #0x17            ; 0239FADC 822ba021
	lsrhs    r2, r2, #0x1f            ; 0239FAE0 a22fa021
	strhhs   r2, [r1, #6]             ; 0239FAE4 b620c121
	bx       lr                       ; 0239FAE8 1eff2fe1
	.word    0x0380FFF4          ; 0239FAEC


Sub_0239FAF0::
; General logic (not yet identified)
; arm at 0x0239FAF0, 0x30 bytes
; calls: Sub_0239AF1C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239FAF0 08402de9
	ldr      r0, [pc, #0x20]          ; 0239FAF4 20009fe5
	mov      r2, #4                   ; 0239FAF8 0420a0e3
	strh     r2, [r1, #2]             ; 0239FAFC b220c1e1
	ldr      r2, [r0]                 ; 0239FB00 002090e5
	add      r0, r1, #6               ; 0239FB04 060081e2
	add      r1, r2, #0x3a8           ; 0239FB08 ea1f82e2
	bl       Sub_0239AF1C             ; 0239FB0C 02edffeb
	mov      r0, #0                   ; 0239FB10 0000a0e3
	pop      {r3, lr}                 ; 0239FB14 0840bde8
	bx       lr                       ; 0239FB18 1eff2fe1
	.word    0x0380FFF4          ; 0239FB1C


Memcpy_0239FB20::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239FB20, 0x4C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	ldr      r2, [pc, #0x40]          ; 0239FB20 40209fe5
	mov      r0, #0x12                ; 0239FB24 1200a0e3
	strh     r0, [r1, #2]             ; 0239FB28 b200c1e1
	ldr      r0, [r2]                 ; 0239FB2C 000092e5
	add      ip, r1, #8               ; 0239FB30 08c081e2
	add      r0, r0, #0x300           ; 0239FB34 030c80e2
	ldrh     r0, [r0, #0x62]          ; 0239FB38 b206d0e1
	mov      r3, #0                   ; 0239FB3C 0030a0e3
	strh     r0, [r1, #6]             ; 0239FB40 b600c1e1
	ldr      r0, [r2]                 ; 0239FB44 000092e5
	add      r1, r0, #0x364           ; 0239FB48 d91f80e2
.loc_0239FB4C:
	ldrh     r0, [r1], #2             ; 0239FB4C b200d1e0
	add      r3, r3, #2               ; 0239FB50 023083e2
	cmp      r3, #0x20                ; 0239FB54 200053e3
	strh     r0, [ip], #2             ; 0239FB58 b200cce0
	blo      .loc_0239FB4C            ; 0239FB5C faffff3a
	mov      r0, #0                   ; 0239FB60 0000a0e3
	bx       lr                       ; 0239FB64 1eff2fe1
	.word    0x0380FFF4          ; 0239FB68


Sub_0239FB6C::
; Leaf function (calls nothing)
; arm at 0x0239FB6C, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239FB6C 1c009fe5
	mov      r2, #2                   ; 0239FB70 0220a0e3
	strh     r2, [r1, #2]             ; 0239FB74 b220c1e1
	ldr      r2, [r0]                 ; 0239FB78 002090e5
	mov      r0, #0                   ; 0239FB7C 0000a0e3
	add      r2, r2, #0x300           ; 0239FB80 032c82e2
	ldrh     r2, [r2, #0xb2]          ; 0239FB84 b22bd2e1
	strh     r2, [r1, #6]             ; 0239FB88 b620c1e1
	bx       lr                       ; 0239FB8C 1eff2fe1
	.word    0x0380FFF4          ; 0239FB90


Sub_0239FB94::
; Leaf function (calls nothing)
; arm at 0x0239FB94, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239FB94 1c009fe5
	mov      r2, #2                   ; 0239FB98 0220a0e3
	strh     r2, [r1, #2]             ; 0239FB9C b220c1e1
	ldr      r2, [r0]                 ; 0239FBA0 002090e5
	mov      r0, #0                   ; 0239FBA4 0000a0e3
	add      r2, r2, #0x300           ; 0239FBA8 032c82e2
	ldrh     r2, [r2, #0xb8]          ; 0239FBAC b82bd2e1
	strh     r2, [r1, #6]             ; 0239FBB0 b620c1e1
	bx       lr                       ; 0239FBB4 1eff2fe1
	.word    0x0380FFF4          ; 0239FBB8


Sub_0239FBBC::
; Leaf function (calls nothing)
; arm at 0x0239FBBC, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0239FBBC 1c009fe5
	mov      r2, #2                   ; 0239FBC0 0220a0e3
	strh     r2, [r1, #2]             ; 0239FBC4 b220c1e1
	ldr      r2, [r0]                 ; 0239FBC8 002090e5
	mov      r0, #0                   ; 0239FBCC 0000a0e3
	add      r2, r2, #0x300           ; 0239FBD0 032c82e2
	ldrh     r2, [r2, #0xb4]          ; 0239FBD4 b42bd2e1
	strh     r2, [r1, #6]             ; 0239FBD8 b620c1e1
	bx       lr                       ; 0239FBDC 1eff2fe1
	.word    0x0380FFF4          ; 0239FBE0


Sub_0239FBE4::
; Contains a loop
; arm at 0x0239FBE4, 0xD8 bytes
; calls: WifiRamRead8, WifiRamWrite8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239FBE4 f8402de9
	mov      r4, r1                   ; 0239FBE8 0140a0e1
	ldrh     r0, [r4, #2]             ; 0239FBEC b200d4e1
	ldr      r1, [pc, #0xc0]          ; 0239FBF0 c0109fe5
	cmp      r0, #1                   ; 0239FBF4 010050e3
	ldrhi    r0, [pc, #0xb8]          ; 0239FBF8 b8009f85
	ldrhi    r0, [r0]                 ; 0239FBFC 00009085
	addhi    r0, r0, #0x300           ; 0239FC00 030c8082
	ldrhhi   r0, [r0, #0xe4]          ; 0239FC04 b40ed081
	strhhi   r0, [r4, #6]             ; 0239FC08 b600c481
	ldrh     r0, [r4, #2]             ; 0239FC0C b200d4e1
	ldr      r3, [r1]                 ; 0239FC10 003091e5
	sub      r1, r0, #2               ; 0239FC14 021040e2
	add      r0, r3, #0x300           ; 0239FC18 030c83e2
	ldrh     r2, [r0, #0xe4]          ; 0239FC1C b42ed0e1
	cmp      r2, r1, lsl #1           ; 0239FC20 810052e1
	movgt    r0, #4                   ; 0239FC24 0400a0c3
	bgt      .loc_0239FCB0            ; 0239FC28 200000ca
	ldrh     r2, [r4, #6]             ; 0239FC2C b620d4e1
	cmp      r2, #0                   ; 0239FC30 000052e3
	beq      .loc_0239FC94            ; 0239FC34 1600000a
	ldrh     r0, [r0, #0xe6]          ; 0239FC38 b60ed0e1
	tst      r0, #1                   ; 0239FC3C 010010e3
	ldr      r0, [r3, #0x3e0]         ; 0239FC40 e00393e5
	beq      .loc_0239FC88            ; 0239FC44 0f00000a
	add      r6, r4, #8               ; 0239FC48 086084e2
	add      r5, r0, #1               ; 0239FC4C 015080e2
	mov      r7, #0                   ; 0239FC50 0070a0e3
	b        .loc_0239FC78            ; 0239FC54 070000ea
.loc_0239FC58:
	mov      r0, r5                   ; 0239FC58 0500a0e1
	bl       WifiRamRead8             ; 0239FC5C baefffeb
	mov      r1, r0                   ; 0239FC60 0010a0e1
	mov      r0, r6                   ; 0239FC64 0600a0e1
	bl       WifiRamWrite8            ; 0239FC68 acefffeb
	add      r6, r6, #1               ; 0239FC6C 016086e2
	add      r5, r5, #1               ; 0239FC70 015085e2
	add      r7, r7, #1               ; 0239FC74 017087e2
.loc_0239FC78:
	ldrh     r0, [r4, #6]             ; 0239FC78 b600d4e1
	cmp      r7, r0                   ; 0239FC7C 000057e1
	blo      .loc_0239FC58            ; 0239FC80 f4ffff3a
	b        .loc_0239FC94            ; 0239FC84 020000ea
.loc_0239FC88:
	add      r1, r4, #8               ; 0239FC88 081084e2
	add      r2, r2, #1               ; 0239FC8C 012082e2
	bl       #0x33ae620               ; 0239FC90 623a40eb
.loc_0239FC94:
	ldrh     r1, [r4, #6]             ; 0239FC94 b610d4e1
	mov      r0, #0                   ; 0239FC98 0000a0e3
	add      r1, r1, #1               ; 0239FC9C 011081e2
	add      r1, r1, r1, lsr #31      ; 0239FCA0 a11f81e0
	asr      r1, r1, #1               ; 0239FCA4 c110a0e1
	add      r1, r1, #2               ; 0239FCA8 021081e2
	strh     r1, [r4, #2]             ; 0239FCAC b210c4e1
.loc_0239FCB0:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239FCB0 f840bde8
	bx       lr                       ; 0239FCB4 1eff2fe1
	.word    0x0380FFF4          ; 0239FCB8


Sub_0239FCBC::
; Leaf function (calls nothing)
; arm at 0x0239FCBC, 0x44 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239FCBC 10402de9
	ldr      r2, [pc, #0x34]          ; 0239FCC0 34209fe5
	mov      r0, #1                   ; 0239FCC4 0100a0e3
	strh     r0, [r1, #2]             ; 0239FCC8 b200c1e1
	ldr      r1, [r2]                 ; 0239FCCC 001092e5
	add      r1, r1, #0x300           ; 0239FCD0 031c81e2
	ldrh     r1, [r1, #0x4c]          ; 0239FCD4 bc14d1e1
	cmp      r1, #0                   ; 0239FCD8 000051e3
	cmpne    r1, #0x10                ; 0239FCDC 10005113
	bne      .loc_0239FCF4            ; 0239FCE0 0300001a
	mov      r4, #0                   ; 0239FCE4 0040a0e3
	mov      r0, r4                   ; 0239FCE8 0400a0e1
	bl       #0x33a9004               ; 0239FCEC c42440eb
	mov      r0, r4                   ; 0239FCF0 0400a0e1
.loc_0239FCF4:
	pop      {r4, lr}                 ; 0239FCF4 1040bde8
	bx       lr                       ; 0239FCF8 1eff2fe1
	.word    0x0380FFF4          ; 0239FCFC


Sub_0239FD00::
; General logic (not yet identified)
; arm at 0x0239FD00, 0x60 bytes
; calls: Sub_023A59F4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239FD00 10402de9
	ldr      r2, [pc, #0x50]          ; 0239FD04 50209fe5
	mov      r0, #1                   ; 0239FD08 0100a0e3
	strh     r0, [r1, #2]             ; 0239FD0C b200c1e1
	ldr      r1, [r2]                 ; 0239FD10 001092e5
	add      r1, r1, #0x300           ; 0239FD14 031c81e2
	ldrh     r2, [r1, #0x4c]          ; 0239FD18 bc24d1e1
	cmp      r2, #0x20                ; 0239FD1C 200052e3
	bhi      .loc_0239FD54            ; 0239FD20 0b00008a
	ldrh     r1, [r1, #0x56]          ; 0239FD24 b615d1e1
	cmp      r1, #0                   ; 0239FD28 000051e3
	bne      .loc_0239FD54            ; 0239FD2C 0800001a
	mov      r4, #0                   ; 0239FD30 0040a0e3
	mov      r0, r4                   ; 0239FD34 0400a0e1
	bl       Sub_023A59F4             ; 0239FD38 2d1700eb
	cmp      r0, #0                   ; 0239FD3C 000050e3
	movne    r0, #0xe                 ; 0239FD40 0e00a013
	bne      .loc_0239FD54            ; 0239FD44 0200001a
	mov      r0, #0x10                ; 0239FD48 1000a0e3
	bl       #0x33a9004               ; 0239FD4C ac2440eb
	mov      r0, r4                   ; 0239FD50 0400a0e1
.loc_0239FD54:
	pop      {r4, lr}                 ; 0239FD54 1040bde8
	bx       lr                       ; 0239FD58 1eff2fe1
	.word    0x0380FFF4          ; 0239FD5C


Sub_0239FD60::
; Leaf function (calls nothing)
; arm at 0x0239FD60, 0x54 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239FD60 08402de9
	ldr      r0, [pc, #0x44]          ; 0239FD64 44009fe5
	mov      r2, #1                   ; 0239FD68 0120a0e3
	strh     r2, [r1, #2]             ; 0239FD6C b220c1e1
	ldr      r0, [r0]                 ; 0239FD70 000090e5
	add      r0, r0, #0x300           ; 0239FD74 030c80e2
	ldrh     r1, [r0, #0x4c]          ; 0239FD78 bc14d0e1
	cmp      r1, #0x10                ; 0239FD7C 100051e3
	beq      .loc_0239FD94            ; 0239FD80 0300000a
	cmp      r1, #0x20                ; 0239FD84 200051e3
	ldrheq   r0, [r0, #0x56]          ; 0239FD88 b605d001
	cmpeq    r0, #0                   ; 0239FD8C 00005003
	bne      .loc_0239FDA4            ; 0239FD90 0300001a
.loc_0239FD94:
	mov      r0, #0x20                ; 0239FD94 2000a0e3
	bl       #0x33a9004               ; 0239FD98 992440eb
	mov      r0, #0                   ; 0239FD9C 0000a0e3
	b        .loc_0239FDA8            ; 0239FDA0 000000ea
.loc_0239FDA4:
	mov      r0, #1                   ; 0239FDA4 0100a0e3
.loc_0239FDA8:
	pop      {r3, lr}                 ; 0239FDA8 0840bde8
	bx       lr                       ; 0239FDAC 1eff2fe1
	.word    0x0380FFF4          ; 0239FDB0


Sub_0239FDB4::
; General logic (not yet identified)
; arm at 0x0239FDB4, 0x3C bytes
; calls: Sub_023997B8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0239FDB4 08402de9
	ldr      r0, [pc, #0x2c]          ; 0239FDB8 2c009fe5
	mov      r2, #1                   ; 0239FDBC 0120a0e3
	strh     r2, [r1, #2]             ; 0239FDC0 b220c1e1
	ldr      r0, [r0]                 ; 0239FDC4 000090e5
	add      r0, r0, #0x300           ; 0239FDC8 030c80e2
	ldrh     r0, [r0, #0x4c]          ; 0239FDCC bc04d0e1
	cmp      r0, #0x20                ; 0239FDD0 200050e3
	blo      .loc_0239FDDC            ; 0239FDD4 0000003a
	bl       #0x33a8f68               ; 0239FDD8 622440eb
.loc_0239FDDC:
	bl       Sub_023997B8             ; 0239FDDC 75e6ffeb
	mov      r0, #0                   ; 0239FDE0 0000a0e3
	pop      {r3, lr}                 ; 0239FDE4 0840bde8
	bx       lr                       ; 0239FDE8 1eff2fe1
	.word    0x0380FFF4          ; 0239FDEC

