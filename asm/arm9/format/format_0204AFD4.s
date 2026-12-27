; format/format_0204AFD4.s  0x0204AFD4-0x0204BEBC  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_0204AFD4::
; References strings: "Negotiate Socket: %d\n"
; arm at 0x0204AFD4, 0x13C bytes, class: format
; calls: Gamespy_0204AF38, Sub_0204A4BC, Sub_02035304, Sub_0204A54C, Format_0204A91C, Sub_02035488, Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0204AFD4 f0412de9
	sub      sp, sp, #0x10            ; 0204AFD8 10d04de2
	ldr      r4, [pc, #0x124]         ; 0204AFDC 24419fe5
	mov      r8, r0                   ; 0204AFE0 0080a0e1
	ldr      r0, [r4]                 ; 0204AFE4 000094e5
	mov      r7, r1                   ; 0204AFE8 0170a0e1
	cmp      r0, #1                   ; 0204AFEC 010050e3
	mov      r4, r2                   ; 0204AFF0 0240a0e1
	mov      r5, r3                   ; 0204AFF4 0350a0e1
	addne    sp, sp, #0x10            ; 0204AFF8 10d08d12
	movne    r0, #2                   ; 0204AFFC 0200a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0204B000 f081bd18
	bl       Gamespy_0204AF38         ; 0204B004 cbffffeb
	cmp      r0, #0                   ; 0204B008 000050e3
	addeq    sp, sp, #0x10            ; 0204B00C 10d08d02
	moveq    r0, #3                   ; 0204B010 0300a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0204B014 f081bd08
	bl       Sub_0204A4BC             ; 0204B018 27fdffeb
	movs     r6, r0                   ; 0204B01C 0060b0e1
	addeq    sp, sp, #0x10            ; 0204B020 10d08d02
	moveq    r0, #1                   ; 0204B024 0100a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0204B028 f081bd08
	str      r8, [r6, #4]             ; 0204B02C 048086e5
	str      r4, [r6, #0xc]           ; 0204B030 0c4086e5
	str      r7, [r6, #8]             ; 0204B034 087086e5
	str      r5, [r6, #0x38]          ; 0204B038 385086e5
	ldr      r0, [sp, #0x28]          ; 0204B03C 28009de5
	mov      r4, #2                   ; 0204B040 0240a0e3
	mov      r5, #0                   ; 0204B044 0050a0e3
	str      r0, [r6, #0x3c]          ; 0204B048 3c0086e5
	ldr      r3, [sp, #0x2c]          ; 0204B04C 2c309de5
	mov      r0, r4                   ; 0204B050 0400a0e1
	mov      r1, r4                   ; 0204B054 0410a0e1
	mov      r2, r5                   ; 0204B058 0520a0e1
	str      r3, [r6, #0x40]          ; 0204B05C 403086e5
	bl       Sub_02035304             ; 0204B060 a7a8ffeb
	str      r0, [r6]                 ; 0204B064 000086e5
	str      r5, [r6, #0x24]          ; 0204B068 245086e5
	strb     r5, [r6, #0x36]          ; 0204B06C 3650c6e5
	strb     r5, [r6, #0x37]          ; 0204B070 3750c6e5
	str      r5, [r6, #0x30]          ; 0204B074 305086e5
	strh     r5, [r6, #0x34]          ; 0204B078 b453c6e1
	mov      r2, #5                   ; 0204B07C 0520a0e3
	str      r5, [r6, #0x28]          ; 0204B080 285086e5
	sub      r1, r2, #6               ; 0204B084 061042e2
	cmp      r0, r1                   ; 0204B088 010050e1
	str      r2, [r6, #0x44]          ; 0204B08C 442086e5
	mov      r0, r6                   ; 0204B090 0600a0e1
	bne      .loc_0204B0A8            ; 0204B094 0300001a
	bl       Sub_0204A54C             ; 0204B098 2bfdffeb
	add      sp, sp, #0x10            ; 0204B09C 10d08de2
	mov      r0, r4                   ; 0204B0A0 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0204B0A4 f081bde8
.loc_0204B0A8:
	bl       Format_0204A91C          ; 0204B0A8 1bfeffeb
	mov      r4, #8                   ; 0204B0AC 0840a0e3
	str      r4, [sp, #4]             ; 0204B0B0 04408de5
	ldr      r0, [r6]                 ; 0204B0B4 000096e5
	add      r1, sp, #8               ; 0204B0B8 08108de2
	add      r2, sp, #4               ; 0204B0BC 04208de2
	bl       Sub_02035488             ; 0204B0C0 f0a8ffeb
	ldrh     r6, [sp, #0xa]           ; 0204B0C4 ba60dde1
	; string "Negotiate Socket: %d\n"
	ldr      r3, [pc, #0x3c]          ; 0204B0C8 3c309fe5
	mov      r1, r5                   ; 0204B0CC 0510a0e1
	asr      r0, r6, #8               ; 0204B0D0 4604a0e1
	and      r2, r0, #0xff            ; 0204B0D4 ff2000e2
	lsl      r0, r6, #8               ; 0204B0D8 0604a0e1
	and      r0, r0, #0xff00          ; 0204B0DC ff0c00e2
	orr      r0, r2, r0               ; 0204B0E0 000082e1
	lsl      r0, r0, #0x10            ; 0204B0E4 0008a0e1
	lsr      r6, r0, #0x10            ; 0204B0E8 2068a0e1
	mov      r2, r4                   ; 0204B0EC 0420a0e1
	mov      r0, #7                   ; 0204B0F0 0700a0e3
	str      r6, [sp]                 ; 0204B0F4 00608de5
	bl       Sub_02035E3C             ; 0204B0F8 4fabffeb
	mov      r0, r5                   ; 0204B0FC 0500a0e1
	add      sp, sp, #0x10            ; 0204B100 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0204B104 f081bde8
	.word    0x021642EC          ; 0204B108
	; ptr to string "Negotiate Socket: %d\n"
	.word    0x0214E460          ; 0204B10C


Format_0204B110::
; General logic (not yet identified)
; arm at 0x0204B110, 0x34 bytes, class: format
; calls: Sub_0204A458, Sub_02035318
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 0204B110 10402de9
	bl       Sub_0204A458             ; 0204B114 cffcffeb
	movs     r4, r0                   ; 0204B118 0040b0e1
	popeq    {r4, pc}                 ; 0204B11C 1080bd08
	ldr      r0, [r4]                 ; 0204B120 000094e5
	cmn      r0, #1                   ; 0204B124 010070e3
	beq      .loc_0204B130            ; 0204B128 0000000a
	bl       Sub_02035318             ; 0204B12C 79a8ffeb
.loc_0204B130:
	mvn      r0, #0                   ; 0204B130 0000e0e3
	str      r0, [r4]                 ; 0204B134 000084e5
	mov      r0, #4                   ; 0204B138 0400a0e3
	str      r0, [r4, #0x10]          ; 0204B13C 100084e5
	pop      {r4, pc}                 ; 0204B140 1080bde8


Format_0204B144::
; References strings: "Removing canceled negotiator\n" | "RECV SOCKET ERROR: %d\n" | "RETRY FAILED...\n"
; Contains a loop
; arm at 0x0204B144, 0x358 bytes, class: format
; calls: Timer_0204ADB8, Sub_02035E3C, Sub_0204A54C, Sub_0203567C, Sub_020353F0, Thunk_020354D0, Format_0204B9F4, Timer_020358B4 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204B144 f04f2de9
	sub      sp, sp, #0x1c            ; 0204B148 1cd04de2
	ldr      r6, [pc, #0x328]         ; 0204B14C 28639fe5
	mov      fp, #8                   ; 0204B150 08b0a0e3
	ldr      r1, [r6, #0x1c]          ; 0204B154 1c1096e5
	mov      sl, r0                   ; 0204B158 00a0a0e1
	str      fp, [sp, #0x10]          ; 0204B15C 10b08de5
	cmp      r1, #0                   ; 0204B160 000051e3
	mov      r5, #0                   ; 0204B164 0050a0e3
	beq      .loc_0204B188            ; 0204B168 0600000a
	; ptr 0x0214E318
	ldr      r4, [pc, #0x30c]         ; 0204B16C 0c439fe5
	ldr      r0, [r4, #8]             ; 0204B170 080094e5
	bl       Timer_0204ADB8           ; 0204B174 0fffffeb
	str      r0, [r6, #0x1c]          ; 0204B178 1c0086e5
	ldr      r0, [r4, #4]             ; 0204B17C 040094e5
	bl       Timer_0204ADB8           ; 0204B180 0cffffeb
	str      r0, [r6, #0x1c]          ; 0204B184 1c0086e5
.loc_0204B188:
	cmp      sl, #0                   ; 0204B188 00005ae3
	addeq    sp, sp, #0x1c            ; 0204B18C 1cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204B190 f08fbd08
	ldr      r0, [sl, #0x10]          ; 0204B194 10009ae5
	cmp      r0, #4                   ; 0204B198 040050e3
	bne      .loc_0204B1C4            ; 0204B19C 0800001a
	; string "Removing canceled negotiator\n"
	ldr      r3, [pc, #0x2dc]         ; 0204B1A0 dc329fe5
	mov      r0, #7                   ; 0204B1A4 0700a0e3
	mov      r1, #2                   ; 0204B1A8 0210a0e3
	mov      r2, #8                   ; 0204B1AC 0820a0e3
	bl       Sub_02035E3C             ; 0204B1B0 21abffeb
	mov      r0, sl                   ; 0204B1B4 0a00a0e1
	bl       Sub_0204A54C             ; 0204B1B8 e3fcffeb
	add      sp, sp, #0x1c            ; 0204B1BC 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204B1C0 f08fbde8
.loc_0204B1C4:
	ldr      r0, [sl]                 ; 0204B1C4 00009ae5
	mvn      r4, #0                   ; 0204B1C8 0040e0e3
	cmp      r0, r4                   ; 0204B1CC 040050e1
	beq      .loc_0204B268            ; 0204B1D0 2400000a
	bl       Sub_0203567C             ; 0204B1D4 28a9ffeb
	cmp      r0, #0                   ; 0204B1D8 000050e3
	beq      .loc_0204B268            ; 0204B1DC 2100000a
	ldr      r7, [pc, #0x2a0]         ; 0204B1E0 a0729fe5
	add      sb, sp, #0x14            ; 0204B1E4 14908de2
	add      r8, sp, #0x10            ; 0204B1E8 10808de2
	mov      r6, #0x200               ; 0204B1EC 026ca0e3
.loc_0204B1F0:
	str      sb, [sp]                 ; 0204B1F0 00908de5
	str      r8, [sp, #4]             ; 0204B1F4 04808de5
	ldr      r0, [sl]                 ; 0204B1F8 00009ae5
	mov      r1, r7                   ; 0204B1FC 0710a0e1
	mov      r2, r6                   ; 0204B200 0620a0e1
	mov      r3, r5                   ; 0204B204 0530a0e1
	bl       Sub_020353F0             ; 0204B208 78a8ffeb
	mov      r1, r0                   ; 0204B20C 0010a0e1
	cmp      r1, r4                   ; 0204B210 040051e1
	bne      .loc_0204B23C            ; 0204B214 0800001a
	ldr      r0, [sl]                 ; 0204B218 00009ae5
	bl       Thunk_020354D0           ; 0204B21C aba8ffeb
	str      r0, [sp]                 ; 0204B220 00008de5
	; string "RECV SOCKET ERROR: %d\n"
	ldr      r3, [pc, #0x260]         ; 0204B224 60329fe5
	mov      r1, r5                   ; 0204B228 0510a0e1
	mov      r0, #7                   ; 0204B22C 0700a0e3
	mov      r2, #8                   ; 0204B230 0820a0e3
	bl       Sub_02035E3C             ; 0204B234 00abffeb
	b        .loc_0204B268            ; 0204B238 0a0000ea
.loc_0204B23C:
	mov      r0, r7                   ; 0204B23C 0700a0e1
	mov      r2, sb                   ; 0204B240 0920a0e1
	bl       Format_0204B9F4          ; 0204B244 ea0100eb
	ldr      r0, [sl, #0x10]          ; 0204B248 10009ae5
	cmp      r0, #4                   ; 0204B24C 040050e3
	ldrne    r0, [sl]                 ; 0204B250 00009a15
	cmpne    r0, r4                   ; 0204B254 04005011
	beq      .loc_0204B268            ; 0204B258 0200000a
	bl       Sub_0203567C             ; 0204B25C 06a9ffeb
	cmp      r0, #0                   ; 0204B260 000050e3
	bne      .loc_0204B1F0            ; 0204B264 e1ffff1a
.loc_0204B268:
	ldr      r0, [sl, #0x10]          ; 0204B268 10009ae5
	cmp      r0, #0                   ; 0204B26C 000050e3
	beq      .loc_0204B27C            ; 0204B270 0100000a
	cmp      r0, #2                   ; 0204B274 020050e3
	bne      .loc_0204B320            ; 0204B278 2800001a
.loc_0204B27C:
	bl       Timer_020358B4           ; 0204B27C 8ca9ffeb
	ldr      r1, [sl, #0x2c]          ; 0204B280 2c109ae5
	cmp      r0, r1                   ; 0204B284 010050e1
	bls      .loc_0204B320            ; 0204B288 2400009a
	ldr      r1, [sl, #0x24]          ; 0204B28C 24109ae5
	ldr      r0, [sl, #0x28]          ; 0204B290 28009ae5
	cmp      r1, r0                   ; 0204B294 000051e1
	ble      .loc_0204B2E8            ; 0204B298 120000da
	; string "RETRY FAILED...\n"
	ldr      r3, [pc, #0x1ec]         ; 0204B29C ec319fe5
	mov      r1, r5                   ; 0204B2A0 0510a0e1
	mov      r0, #7                   ; 0204B2A4 0700a0e3
	mov      r2, #8                   ; 0204B2A8 0820a0e3
	bl       Sub_02035E3C             ; 0204B2AC e2aaffeb
	ldr      r0, [sl, #0x10]          ; 0204B2B0 10009ae5
	cmp      r0, #0                   ; 0204B2B4 000050e3
	bne      .loc_0204B2D4            ; 0204B2B8 0500001a
	mov      r1, #2                   ; 0204B2BC 0210a0e3
	mov      r0, sl                   ; 0204B2C0 0a00a0e1
	mov      r3, r5                   ; 0204B2C4 0530a0e1
	sub      r2, r1, #3               ; 0204B2C8 032041e2
.loc_0204B2CC:
	bl       Format_0204A87C          ; 0204B2CC 6afdffeb
	b        .loc_0204B320            ; 0204B2D0 120000ea
.loc_0204B2D4:
	mov      r1, #3                   ; 0204B2D4 0310a0e3
	mov      r0, sl                   ; 0204B2D8 0a00a0e1
	mov      r3, r5                   ; 0204B2DC 0530a0e1
	sub      r2, r1, #4               ; 0204B2E0 042041e2
	b        .loc_0204B2CC            ; 0204B2E4 f8ffffea
.loc_0204B2E8:
	ldr      r0, [sl, #0x10]          ; 0204B2E8 10009ae5
	add      r1, r1, #1               ; 0204B2EC 011081e2
	cmp      r0, #0                   ; 0204B2F0 000050e3
	str      r1, [sl, #0x24]          ; 0204B2F4 24108ae5
	mov      r0, sl                   ; 0204B2F8 0a00a0e1
	bne      .loc_0204B308            ; 0204B2FC 0100001a
	bl       Format_0204A91C          ; 0204B300 85fdffeb
	b        .loc_0204B30C            ; 0204B304 000000ea
.loc_0204B308:
	bl       Format_0204AC60          ; 0204B308 54feffeb
.loc_0204B30C:
	; string "[retry]\n"
	ldr      r3, [pc, #0x180]         ; 0204B30C 80319fe5
	mov      r0, #7                   ; 0204B310 0700a0e3
	mov      r1, #0                   ; 0204B314 0010a0e3
	mov      r2, #8                   ; 0204B318 0820a0e3
	bl       Sub_02035E3C             ; 0204B31C c6aaffeb
.loc_0204B320:
	ldr      r0, [sl, #0x10]          ; 0204B320 10009ae5
	cmp      r0, #3                   ; 0204B324 030050e3
	bne      .loc_0204B390            ; 0204B328 1800001a
	bl       Timer_020358B4           ; 0204B32C 60a9ffeb
	ldr      r1, [sl, #0x2c]          ; 0204B330 2c109ae5
	cmp      r0, r1                   ; 0204B334 010050e1
	bls      .loc_0204B390            ; 0204B338 1400009a
	mov      r0, #2                   ; 0204B33C 0200a0e3
	strb     r0, [sp, #9]             ; 0204B340 0900cde5
	ldrh     r1, [sl, #0x34]          ; 0204B344 b413dae1
	sub      r0, r0, #3               ; 0204B348 030040e2
	add      r3, sp, #8               ; 0204B34C 08308de2
	asr      r2, r1, #8               ; 0204B350 4124a0e1
	lsl      r1, r1, #8               ; 0204B354 0114a0e1
	and      r2, r2, #0xff            ; 0204B358 ff2002e2
	and      r1, r1, #0xff00          ; 0204B35C ff1c01e2
	orr      r1, r2, r1               ; 0204B360 011082e1
	strh     r1, [sp, #0xa]           ; 0204B364 ba10cde1
	ldr      r1, [sl, #0x30]          ; 0204B368 30109ae5
	str      r1, [sp, #0xc]           ; 0204B36C 0c108de5
	ldr      r2, [sl, #4]             ; 0204B370 04209ae5
	mov      r1, #0                   ; 0204B374 0010a0e3
	cmp      r2, r0                   ; 0204B378 000052e1
	bne      .loc_0204B388            ; 0204B37C 0100001a
	ldr      r2, [sl]                 ; 0204B380 00209ae5
	b        .loc_0204B388            ; 0204B384 ffffffea
.loc_0204B388:
	mov      r0, sl                   ; 0204B388 0a00a0e1
	bl       Format_0204A87C          ; 0204B38C 3afdffeb
.loc_0204B390:
	ldr      r0, [sl, #0x10]          ; 0204B390 10009ae5
	cmp      r0, #1                   ; 0204B394 010050e3
	bne      .loc_0204B3C0            ; 0204B398 0800001a
	bl       Timer_020358B4           ; 0204B39C 44a9ffeb
	ldr      r1, [sl, #0x2c]          ; 0204B3A0 2c109ae5
	cmp      r0, r1                   ; 0204B3A4 010050e1
	bls      .loc_0204B3C0            ; 0204B3A8 0400009a
	mov      r1, #1                   ; 0204B3AC 0110a0e3
	mov      r0, sl                   ; 0204B3B0 0a00a0e1
	sub      r2, r1, #2               ; 0204B3B4 022041e2
	mov      r3, #0                   ; 0204B3B8 0030a0e3
	bl       Format_0204A87C          ; 0204B3BC 2efdffeb
.loc_0204B3C0:
	ldr      r0, [sl, #0x10]          ; 0204B3C0 10009ae5
	cmp      r0, #5                   ; 0204B3C4 050050e3
	addne    sp, sp, #0x1c            ; 0204B3C8 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204B3CC f08fbd18
	bl       Timer_020358B4           ; 0204B3D0 37a9ffeb
	ldr      r1, [sl, #0x2c]          ; 0204B3D4 2c109ae5
	cmp      r0, r1                   ; 0204B3D8 010050e1
	addls    sp, sp, #0x1c            ; 0204B3DC 1cd08d92
	popls    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204B3E0 f08fbd98
	ldr      r1, [sl, #0x24]          ; 0204B3E4 24109ae5
	ldr      r0, [sl, #0x28]          ; 0204B3E8 28009ae5
	cmp      r1, r0                   ; 0204B3EC 000051e1
	ble      .loc_0204B440            ; 0204B3F0 120000da
	; string "REPORT retry FAILED...\n"
	ldr      r3, [pc, #0x9c]          ; 0204B3F4 9c309fe5
	mov      r2, fp                   ; 0204B3F8 0b20a0e1
	mov      r0, #7                   ; 0204B3FC 0700a0e3
	mov      r1, #0                   ; 0204B400 0010a0e3
	bl       Sub_02035E3C             ; 0204B404 8caaffeb
	ldr      r0, [sl, #0x44]          ; 0204B408 44009ae5
	ldr      r1, [sl, #0x48]          ; 0204B40C 48109ae5
	ldr      r3, [sl, #0x40]          ; 0204B410 40309ae5
	ldr      r4, [sl, #0x3c]          ; 0204B414 3c409ae5
	add      r2, sl, #0x4c            ; 0204B418 4c208ae2
	blx      r4                       ; 0204B41C 34ff2fe1
	ldr      r1, [sl, #4]             ; 0204B420 04109ae5
	sub      r0, fp, #9               ; 0204B424 09004be2
	cmp      r1, r0                   ; 0204B428 000051e1
	streq    r0, [sl]                 ; 0204B42C 00008a05
	ldr      r0, [sl, #8]             ; 0204B430 08009ae5
	bl       Format_0204B110          ; 0204B434 35ffffeb
	add      sp, sp, #0x1c            ; 0204B438 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204B43C f08fbde8
.loc_0204B440:
	mov      r0, sl                   ; 0204B440 0a00a0e1
	bl       Format_0204A6E8          ; 0204B444 a7fcffeb
	ldr      r0, [sl, #0x24]          ; 0204B448 24009ae5
	add      r0, r0, #1               ; 0204B44C 010080e2
	str      r0, [sl, #0x24]          ; 0204B450 24008ae5
	bl       Timer_020358B4           ; 0204B454 16a9ffeb
	add      r4, r0, #0x3e8           ; 0204B458 fa4f80e2
	; string "[retry]\n"
	ldr      r3, [pc, #0x30]          ; 0204B45C 30309fe5
	mov      r0, #7                   ; 0204B460 0700a0e3
	mov      r1, #0                   ; 0204B464 0010a0e3
	mov      r2, #8                   ; 0204B468 0820a0e3
	str      r4, [sl, #0x2c]          ; 0204B46C 2c408ae5
	bl       Sub_02035E3C             ; 0204B470 71aaffeb
	add      sp, sp, #0x1c            ; 0204B474 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204B478 f08fbde8
	.word    0x02164AD8          ; 0204B47C
	.word    0x0214E318          ; 0204B480
	; ptr to string "Removing canceled negotiator\n"
	.word    0x0214E478          ; 0204B484
	.word    0x02164BDC          ; 0204B488
	; ptr to string "RECV SOCKET ERROR: %d\n"
	.word    0x0214E498          ; 0204B48C
	; ptr to string "RETRY FAILED...\n"
	.word    0x0214E4B0          ; 0204B490
	; ptr to string "[retry]\n"
	.word    0x0214E4C4          ; 0204B494
	; ptr to string "REPORT retry FAILED...\n"
	.word    0x0214E4D0          ; 0204B498


Format_0204B49C::
; Contains a loop
; arm at 0x0204B49C, 0x5C bytes, class: format
; calls: ArrayGetCount, Format_0204B144, ArrayGetElement
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204B49C 38402de9
	ldr      r4, [pc, #0x4c]          ; 0204B4A0 4c409fe5
	ldr      r0, [r4]                 ; 0204B4A4 000094e5
	cmp      r0, #0                   ; 0204B4A8 000050e3
	beq      .loc_0204B4BC            ; 0204B4AC 0200000a
	bl       ArrayGetCount            ; 0204B4B0 cea1ffeb
	cmp      r0, #0                   ; 0204B4B4 000050e3
	bne      .loc_0204B4C8            ; 0204B4B8 0200001a
.loc_0204B4BC:
	mov      r0, #0                   ; 0204B4BC 0000a0e3
	bl       Format_0204B144          ; 0204B4C0 1fffffeb
	pop      {r3, r4, r5, pc}         ; 0204B4C4 3880bde8
.loc_0204B4C8:
	ldr      r0, [r4]                 ; 0204B4C8 000094e5
	bl       ArrayGetCount            ; 0204B4CC c7a1ffeb
	subs     r5, r0, #1               ; 0204B4D0 015050e2
	popmi    {r3, r4, r5, pc}         ; 0204B4D4 3880bd48
.loc_0204B4D8:
	ldr      r0, [r4]                 ; 0204B4D8 000094e5
	mov      r1, r5                   ; 0204B4DC 0510a0e1
	bl       ArrayGetElement          ; 0204B4E0 c4a1ffeb
	bl       Format_0204B144          ; 0204B4E4 16ffffeb
	subs     r5, r5, #1               ; 0204B4E8 015055e2
	bpl      .loc_0204B4D8            ; 0204B4EC f9ffff5a
	pop      {r3, r4, r5, pc}         ; 0204B4F0 3880bde8
	.word    0x02164AD8          ; 0204B4F4


Format_0204B4F8::
; References strings: "Sending connect ack...\n"
; arm at 0x0204B4F8, 0xF0 bytes, class: format
; calls: Sub_02035E3C, Sub_0204A5FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0204B4F8 f8432de9
	sub      sp, sp, #0x50            ; 0204B4FC 50d04de2
	; ptr 0x0214E324
	ldr      r2, [pc, #0xd8]          ; 0204B500 d8209fe5
	mov      r3, #3                   ; 0204B504 0330a0e3
	ldrb     sb, [r2]                 ; 0204B508 0090d2e5
	ldrb     r8, [r2, #1]             ; 0204B50C 0180d2e5
	add      r4, sp, #4               ; 0204B510 04408de2
	ldrb     r7, [r2, #2]             ; 0204B514 0270d2e5
	ldrb     lr, [r2, #3]             ; 0204B518 03e0d2e5
	ldrb     r5, [r2, #4]             ; 0204B51C 0450d2e5
	ldrb     ip, [r2, #5]             ; 0204B520 05c0d2e5
	mov      r2, #6                   ; 0204B524 0620a0e3
	strb     r5, [r4, #4]             ; 0204B528 0450c4e5
	strb     r3, [sp, #0xa]           ; 0204B52C 0a30cde5
	mov      r6, r0                   ; 0204B530 0060a0e1
	strb     sb, [r4]                 ; 0204B534 0090c4e5
	strb     r8, [r4, #1]             ; 0204B538 0180c4e5
	strb     r7, [r4, #2]             ; 0204B53C 0270c4e5
	strb     lr, [r4, #3]             ; 0204B540 03e0c4e5
	strb     r2, [sp, #0xb]           ; 0204B544 0b20cde5
	strb     ip, [r4, #5]             ; 0204B548 05c0c4e5
	ldr      ip, [r6, #8]             ; 0204B54C 08c096e5
	mov      r5, r1                   ; 0204B550 0150a0e1
	lsr      r1, ip, #0x18            ; 0204B554 2c1ca0e1
	lsr      r0, ip, #8               ; 0204B558 2c04a0e1
	lsl      r2, ip, #8               ; 0204B55C 0c24a0e1
	and      r1, r1, #0xff            ; 0204B560 ff1001e2
	and      r0, r0, #0xff00          ; 0204B564 ff0c00e2
	lsl      ip, ip, #0x18            ; 0204B568 0ccca0e1
	orr      r0, r1, r0               ; 0204B56C 000081e1
	and      r2, r2, #0xff0000        ; 0204B570 ff2802e2
	orr      r0, r2, r0               ; 0204B574 000082e1
	and      r1, ip, #0xff000000      ; 0204B578 ff140ce2
	orr      r0, r1, r0               ; 0204B57C 000081e1
	str      r0, [sp, #0xc]           ; 0204B580 0c008de5
	ldr      r1, [r6, #0xc]           ; 0204B584 0c1096e5
	; string "Sending connect ack...\n"
	ldr      r3, [pc, #0x54]          ; 0204B588 54309fe5
	strb     r1, [sp, #0x11]          ; 0204B58C 1110cde5
	mov      r0, #7                   ; 0204B590 0700a0e3
	mov      r1, #0                   ; 0204B594 0010a0e3
	mov      r2, #8                   ; 0204B598 0820a0e3
	bl       Sub_02035E3C             ; 0204B59C 26aaffeb
	ldrh     r2, [r5, #2]             ; 0204B5A0 b220d5e1
	mov      r0, #0x15                ; 0204B5A4 1500a0e3
	mov      r3, r4                   ; 0204B5A8 0430a0e1
	str      r0, [sp]                 ; 0204B5AC 00008de5
	asr      r1, r2, #8               ; 0204B5B0 4214a0e1
	lsl      r0, r2, #8               ; 0204B5B4 0204a0e1
	and      r1, r1, #0xff            ; 0204B5B8 ff1001e2
	and      r0, r0, #0xff00          ; 0204B5BC ff0c00e2
	orr      r0, r1, r0               ; 0204B5C0 000081e1
	lsl      r2, r0, #0x10            ; 0204B5C4 0028a0e1
	ldr      r0, [r6]                 ; 0204B5C8 000096e5
	ldr      r1, [r5, #4]             ; 0204B5CC 041095e5
	lsr      r2, r2, #0x10            ; 0204B5D0 2228a0e1
	bl       Sub_0204A5FC             ; 0204B5D4 08fcffeb
	add      sp, sp, #0x50            ; 0204B5D8 50d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204B5DC f883bde8
	.word    0x0214E324          ; 0204B5E0
	; ptr to string "Sending connect ack...\n"
	.word    0x0214E4E8          ; 0204B5E4


Format_0204B5E8::
; References strings: "Got connect packet (finish code: %d), gu"
; arm at 0x0204B5E8, 0x118 bytes, class: format
; calls: Sub_02073C60, Sub_02035E3C, Format_0204B4F8, Format_0204A87C, Format_0204AC60
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0204B5E8 f0402de9
	sub      sp, sp, #0xc             ; 0204B5EC 0cd04de2
	mov      r5, r1                   ; 0204B5F0 0150a0e1
	ldrh     r7, [r5, #0x10]          ; 0204B5F4 b071d5e1
	mov      r6, r0                   ; 0204B5F8 0060a0e1
	ldr      r0, [r5, #0xc]           ; 0204B5FC 0c0095e5
	mov      r4, r2                   ; 0204B600 0240a0e1
	bl       Sub_02073C60             ; 0204B604 95a100eb
	asr      r2, r7, #8               ; 0204B608 4724a0e1
	lsl      r1, r7, #8               ; 0204B60C 0714a0e1
	ldrb     r3, [r5, #0x13]          ; 0204B610 1330d5e5
	and      r2, r2, #0xff            ; 0204B614 ff2002e2
	and      r1, r1, #0xff00          ; 0204B618 ff1c01e2
	orr      r1, r2, r1               ; 0204B61C 011082e1
	str      r3, [sp]                 ; 0204B620 00308de5
	lsl      r1, r1, #0x10            ; 0204B624 0118a0e1
	str      r0, [sp, #4]             ; 0204B628 04008de5
	lsr      r0, r1, #0x10            ; 0204B62C 2108a0e1
	; string "Got connect packet (finish code: %d), guess: %s:"
	ldr      r3, [pc, #0xc4]          ; 0204B630 c4309fe5
	str      r0, [sp, #8]             ; 0204B634 08008de5
	mov      r0, #7                   ; 0204B638 0700a0e3
	mov      r1, #0                   ; 0204B63C 0010a0e3
	mov      r2, #8                   ; 0204B640 0820a0e3
	bl       Sub_02035E3C             ; 0204B644 fca9ffeb
	ldrb     r0, [r5, #0x13]          ; 0204B648 1300d5e5
	cmp      r0, #0                   ; 0204B64C 000050e3
	bne      .loc_0204B660            ; 0204B650 0200001a
	mov      r0, r6                   ; 0204B654 0600a0e1
	mov      r1, r4                   ; 0204B658 0410a0e1
	bl       Format_0204B4F8          ; 0204B65C a5ffffeb
.loc_0204B660:
	ldr      r0, [r6, #0x10]          ; 0204B660 100096e5
	cmp      r0, #2                   ; 0204B664 020050e3
	addge    sp, sp, #0xc             ; 0204B668 0cd08da2
	popge    {r4, r5, r6, r7, pc}     ; 0204B66C f080bda8
	ldrb     r0, [r5, #0x13]          ; 0204B670 1300d5e5
	cmp      r0, #0                   ; 0204B674 000050e3
	beq      .loc_0204B6AC            ; 0204B678 0b00000a
	mov      r1, #4                   ; 0204B67C 0410a0e3
	cmp      r0, #1                   ; 0204B680 010050e3
	moveq    r1, #1                   ; 0204B684 0110a003
	beq      .loc_0204B694            ; 0204B688 0100000a
	cmp      r0, #2                   ; 0204B68C 020050e3
	moveq    r1, #2                   ; 0204B690 0210a003
.loc_0204B694:
	mov      r0, r6                   ; 0204B694 0600a0e1
	mvn      r2, #0                   ; 0204B698 0020e0e3
	mov      r3, #0                   ; 0204B69C 0030a0e3
	bl       Format_0204A87C          ; 0204B6A0 75fcffeb
	add      sp, sp, #0xc             ; 0204B6A4 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0204B6A8 f080bde8
.loc_0204B6AC:
	ldr      r0, [r5, #0xc]           ; 0204B6AC 0c0095e5
	ldr      r1, [r6, #0x40]          ; 0204B6B0 401096e5
	str      r0, [r6, #0x30]          ; 0204B6B4 300086e5
	ldrh     r2, [r5, #0x10]          ; 0204B6B8 b021d5e1
	mov      r3, #0                   ; 0204B6BC 0030a0e3
	mov      r0, #2                   ; 0204B6C0 0200a0e3
	asr      r4, r2, #8               ; 0204B6C4 4244a0e1
	lsl      r2, r2, #8               ; 0204B6C8 0224a0e1
	and      r4, r4, #0xff            ; 0204B6CC ff4004e2
	and      r2, r2, #0xff00          ; 0204B6D0 ff2c02e2
	orr      r4, r4, r2               ; 0204B6D4 024084e1
	ldr      r2, [r6, #0x38]          ; 0204B6D8 382096e5
	strh     r4, [r6, #0x34]          ; 0204B6DC b443c6e1
	str      r3, [r6, #0x24]          ; 0204B6E0 243086e5
	str      r0, [r6, #0x10]          ; 0204B6E4 100086e5
	blx      r2                       ; 0204B6E8 32ff2fe1
	mov      r0, r6                   ; 0204B6EC 0600a0e1
	bl       Format_0204AC60          ; 0204B6F0 5afdffeb
	add      sp, sp, #0xc             ; 0204B6F4 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0204B6F8 f080bde8
	; ptr to string "Got connect packet (finish code: %d), guess: %s:"
	.word    0x0214E500          ; 0204B6FC


Format_0204B700::
; References strings: "Got ping from: %s:%d (gotmydata: %d, fin" | "CONNECT FINISHED\n"
; arm at 0x0204B700, 0x148 bytes, class: format
; calls: Sub_02073C60, Sub_02035E3C, Format_0204AC60, Timer_020358B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0204B700 f8432de9
	sub      sp, sp, #0x10            ; 0204B704 10d04de2
	mov      sb, r0                   ; 0204B708 0090a0e1
	ldr      r0, [sb, #0x10]          ; 0204B70C 100099e5
	mov      r8, r1                   ; 0204B710 0180a0e1
	cmp      r0, #2                   ; 0204B714 020050e3
	mov      r7, r2                   ; 0204B718 0270a0e1
	addlt    sp, sp, #0x10            ; 0204B71C 10d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204B720 f883bdb8
	ldrh     r4, [r7, #2]             ; 0204B724 b240d7e1
	ldr      r0, [r7, #4]             ; 0204B728 040097e5
	bl       Sub_02073C60             ; 0204B72C 4ba100eb
	asr      r2, r4, #8               ; 0204B730 4424a0e1
	lsl      r1, r4, #8               ; 0204B734 0414a0e1
	and      r2, r2, #0xff            ; 0204B738 ff2002e2
	and      r1, r1, #0xff00          ; 0204B73C ff1c01e2
	orr      r1, r2, r1               ; 0204B740 011082e1
	lsl      r1, r1, #0x10            ; 0204B744 0118a0e1
	str      r0, [sp]                 ; 0204B748 00008de5
	lsr      r0, r1, #0x10            ; 0204B74C 2108a0e1
	str      r0, [sp, #4]             ; 0204B750 04008de5
	ldrb     r0, [r8, #0x12]          ; 0204B754 1200d8e5
	mov      r6, #7                   ; 0204B758 0760a0e3
	mov      r5, #0                   ; 0204B75C 0050a0e3
	str      r0, [sp, #8]             ; 0204B760 08008de5
	ldrb     r2, [r8, #0x13]          ; 0204B764 1320d8e5
	mov      r4, #8                   ; 0204B768 0840a0e3
	; string "Got ping from: %s:%d (gotmydata: %d, finished: %"
	ldr      r3, [pc, #0xcc]          ; 0204B76C cc309fe5
	mov      r0, r6                   ; 0204B770 0600a0e1
	mov      r1, r5                   ; 0204B774 0510a0e1
	str      r2, [sp, #0xc]           ; 0204B778 0c208de5
	mov      r2, r4                   ; 0204B77C 0420a0e1
	bl       Sub_02035E3C             ; 0204B780 ada9ffeb
	ldr      r1, [r7, #4]             ; 0204B784 041097e5
	mov      r0, #1                   ; 0204B788 0100a0e3
	str      r1, [sb, #0x30]          ; 0204B78C 301089e5
	ldrh     r1, [r7, #2]             ; 0204B790 b210d7e1
	asr      r2, r1, #8               ; 0204B794 4124a0e1
	lsl      r1, r1, #8               ; 0204B798 0114a0e1
	and      r2, r2, #0xff            ; 0204B79C ff2002e2
	and      r1, r1, #0xff00          ; 0204B7A0 ff1c01e2
	orr      r1, r2, r1               ; 0204B7A4 011082e1
	strh     r1, [sb, #0x34]          ; 0204B7A8 b413c9e1
	strb     r0, [sb, #0x36]          ; 0204B7AC 3600c9e5
	ldrb     r0, [r8, #0x12]          ; 0204B7B0 1200d8e5
	cmp      r0, #0                   ; 0204B7B4 000050e3
	bne      .loc_0204B7CC            ; 0204B7B8 0300001a
	mov      r0, sb                   ; 0204B7BC 0900a0e1
	bl       Format_0204AC60          ; 0204B7C0 26fdffeb
	add      sp, sp, #0x10            ; 0204B7C4 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204B7C8 f883bde8
.loc_0204B7CC:
	ldr      r0, [sb, #0x10]          ; 0204B7CC 100099e5
	cmp      r0, #2                   ; 0204B7D0 020050e3
	bne      .loc_0204B820            ; 0204B7D4 1100001a
	; string "CONNECT FINISHED\n"
	ldr      r3, [pc, #0x64]          ; 0204B7D8 64309fe5
	mov      r0, r6                   ; 0204B7DC 0600a0e1
	mov      r1, r5                   ; 0204B7E0 0510a0e1
	mov      r2, r4                   ; 0204B7E4 0420a0e1
	bl       Sub_02035E3C             ; 0204B7E8 93a9ffeb
	ldrb     r0, [sb, #0x37]          ; 0204B7EC 3700d9e5
	cmp      r0, #0                   ; 0204B7F0 000050e3
	bne      .loc_0204B800            ; 0204B7F4 0100001a
	mov      r0, sb                   ; 0204B7F8 0900a0e1
	bl       Format_0204AC60          ; 0204B7FC 17fdffeb
.loc_0204B800:
	mov      r0, #3                   ; 0204B800 0300a0e3
	str      r0, [sb, #0x10]          ; 0204B804 100089e5
	bl       Timer_020358B4           ; 0204B808 29a8ffeb
	add      r0, r0, #0x388           ; 0204B80C e20f80e2
	add      r0, r0, #0x1000          ; 0204B810 010a80e2
	add      sp, sp, #0x10            ; 0204B814 10d08de2
	str      r0, [sb, #0x2c]          ; 0204B818 2c0089e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204B81C f883bde8
.loc_0204B820:
	ldrb     r0, [r8, #0x13]          ; 0204B820 1300d8e5
	cmp      r0, #0                   ; 0204B824 000050e3
	addne    sp, sp, #0x10            ; 0204B828 10d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204B82C f883bd18
	mov      r0, sb                   ; 0204B830 0900a0e1
	bl       Format_0204AC60          ; 0204B834 09fdffeb
	add      sp, sp, #0x10            ; 0204B838 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204B83C f883bde8
	; ptr to string "Got ping from: %s:%d (gotmydata: %d, finished: %"
	.word    0x0214E534          ; 0204B840
	; ptr to string "CONNECT FINISHED\n"
	.word    0x0214E568          ; 0204B844


Format_0204B848::
; References strings: "Got init ack for port %d\n" | "Got ERT\n" | "Got REPORT ACK\n"
; arm at 0x0204B848, 0x1AC bytes, class: format
; calls: Sub_02035E3C, Timer_020358B4, Sub_0204A5FC, Format_0204B110
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0204B848 78402de9
	sub      sp, sp, #4               ; 0204B84C 04d04de2
	mov      r5, r1                   ; 0204B850 0150a0e1
	ldrb     r1, [r5, #7]             ; 0204B854 0710d5e5
	mov      r6, r0                   ; 0204B858 0060a0e1
	mov      r4, r2                   ; 0204B85C 0240a0e1
	cmp      r1, #1                   ; 0204B860 010051e3
	beq      .loc_0204B880            ; 0204B864 0500000a
	cmp      r1, #2                   ; 0204B868 020051e3
	beq      .loc_0204B938            ; 0204B86C 3100000a
	cmp      r1, #0xe                 ; 0204B870 0e0051e3
	beq      .loc_0204B994            ; 0204B874 4600000a
	add      sp, sp, #4               ; 0204B878 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204B87C 7880bde8
.loc_0204B880:
	ldrb     r0, [r5, #0xc]           ; 0204B880 0c00d5e5
	cmp      r0, #3                   ; 0204B884 030050e3
	addhi    sp, sp, #4               ; 0204B888 04d08d82
	pophi    {r3, r4, r5, r6, pc}     ; 0204B88C 7880bd88
	; string "Got init ack for port %d\n"
	ldr      r3, [pc, #0x150]         ; 0204B890 50319fe5
	str      r0, [sp]                 ; 0204B894 00008de5
	mov      r0, #7                   ; 0204B898 0700a0e3
	mov      r1, #0                   ; 0204B89C 0010a0e3
	mov      r2, #8                   ; 0204B8A0 0820a0e3
	bl       Sub_02035E3C             ; 0204B8A4 64a9ffeb
	ldrb     r0, [r5, #0xc]           ; 0204B8A8 0c00d5e5
	mov      r2, #1                   ; 0204B8AC 0120a0e3
	add      r0, r6, r0, lsl #2       ; 0204B8B0 000186e0
	str      r2, [r0, #0x14]          ; 0204B8B4 142080e5
	ldr      r0, [r6, #0x10]          ; 0204B8B8 100096e5
	cmp      r0, #0                   ; 0204B8BC 000050e3
	addne    sp, sp, #4               ; 0204B8C0 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 0204B8C4 7880bd18
	ldr      r0, [r6, #0x18]          ; 0204B8C8 180096e5
	cmp      r0, #0                   ; 0204B8CC 000050e3
	ldrne    r0, [r6, #0x1c]          ; 0204B8D0 1c009615
	cmpne    r0, #0                   ; 0204B8D4 00005013
	ldrne    r0, [r6, #0x20]          ; 0204B8D8 20009615
	cmpne    r0, #0                   ; 0204B8DC 00005013
	addeq    sp, sp, #4               ; 0204B8E0 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0204B8E4 7880bd08
	ldr      r1, [r6, #4]             ; 0204B8E8 041096e5
	sub      r0, r2, #2               ; 0204B8EC 020042e2
	cmp      r1, r0                   ; 0204B8F0 000051e1
	beq      .loc_0204B908            ; 0204B8F4 0300000a
	ldr      r0, [r6, #0x14]          ; 0204B8F8 140096e5
	cmp      r0, #0                   ; 0204B8FC 000050e3
	addeq    sp, sp, #4               ; 0204B900 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0204B904 7880bd08
.loc_0204B908:
	mov      r0, #1                   ; 0204B908 0100a0e3
	str      r0, [r6, #0x10]          ; 0204B90C 100086e5
	bl       Timer_020358B4           ; 0204B910 e7a7ffeb
	add      r0, r0, #0x710           ; 0204B914 710e80e2
	add      r3, r0, #0x2000          ; 0204B918 023a80e2
	ldr      r0, [r6, #0x10]          ; 0204B91C 100096e5
	ldr      r1, [r6, #0x40]          ; 0204B920 401096e5
	ldr      r2, [r6, #0x38]          ; 0204B924 382096e5
	str      r3, [r6, #0x2c]          ; 0204B928 2c3086e5
	blx      r2                       ; 0204B92C 32ff2fe1
	add      sp, sp, #4               ; 0204B930 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204B934 7880bde8
.loc_0204B938:
	; string "Got ERT\n"
	ldr      r3, [pc, #0xac]          ; 0204B938 ac309fe5
	mov      r0, #7                   ; 0204B93C 0700a0e3
	mov      r1, #0                   ; 0204B940 0010a0e3
	mov      r2, #8                   ; 0204B944 0820a0e3
	bl       Sub_02035E3C             ; 0204B948 3ba9ffeb
	mov      r0, #3                   ; 0204B94C 0300a0e3
	strb     r0, [r5, #7]             ; 0204B950 0700c5e5
	ldrh     r2, [r4, #2]             ; 0204B954 b220d4e1
	mov      r0, #0x15                ; 0204B958 1500a0e3
	mov      r3, r5                   ; 0204B95C 0530a0e1
	str      r0, [sp]                 ; 0204B960 00008de5
	asr      r1, r2, #8               ; 0204B964 4214a0e1
	lsl      r0, r2, #8               ; 0204B968 0204a0e1
	and      r1, r1, #0xff            ; 0204B96C ff1001e2
	and      r0, r0, #0xff00          ; 0204B970 ff0c00e2
	orr      r0, r1, r0               ; 0204B974 000081e1
	lsl      r2, r0, #0x10            ; 0204B978 0028a0e1
	ldr      r0, [r6]                 ; 0204B97C 000096e5
	ldr      r1, [r4, #4]             ; 0204B980 041094e5
	lsr      r2, r2, #0x10            ; 0204B984 2228a0e1
	bl       Sub_0204A5FC             ; 0204B988 1bfbffeb
	add      sp, sp, #4               ; 0204B98C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204B990 7880bde8
.loc_0204B994:
	; string "Got REPORT ACK\n"
	ldr      r3, [pc, #0x54]          ; 0204B994 54309fe5
	mov      r0, #7                   ; 0204B998 0700a0e3
	mov      r1, #0                   ; 0204B99C 0010a0e3
	mov      r2, #8                   ; 0204B9A0 0820a0e3
	bl       Sub_02035E3C             ; 0204B9A4 24a9ffeb
	mov      r5, #6                   ; 0204B9A8 0650a0e3
	ldr      r0, [r6, #0x44]          ; 0204B9AC 440096e5
	ldr      r1, [r6, #0x48]          ; 0204B9B0 481096e5
	ldr      r3, [r6, #0x40]          ; 0204B9B4 403096e5
	ldr      r4, [r6, #0x3c]          ; 0204B9B8 3c4096e5
	add      r2, r6, #0x4c            ; 0204B9BC 4c2086e2
	str      r5, [r6, #0x10]          ; 0204B9C0 105086e5
	blx      r4                       ; 0204B9C4 34ff2fe1
	ldr      r1, [r6, #4]             ; 0204B9C8 041096e5
	sub      r0, r5, #7               ; 0204B9CC 070045e2
	cmp      r1, r0                   ; 0204B9D0 000051e1
	streq    r0, [r6]                 ; 0204B9D4 00008605
	ldr      r0, [r6, #8]             ; 0204B9D8 080096e5
	bl       Format_0204B110          ; 0204B9DC cbfdffeb
	add      sp, sp, #4               ; 0204B9E0 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204B9E4 7880bde8
	; ptr to string "Got init ack for port %d\n"
	.word    0x0214E57C          ; 0204B9E8
	; ptr to string "Got ERT\n"
	.word    0x0214E598          ; 0204B9EC
	; ptr to string "Got REPORT ACK\n"
	.word    0x0214E5A4          ; 0204B9F0


Format_0204B9F4::
; References strings: "Process data, packet type: %d, %d bytes "
; Contains a loop
; arm at 0x0204B9F4, 0x1A8 bytes, class: format
; calls: Sub_0204A5D8, Sub_02073C60, Sub_02035E3C, Sub_0204A458, Format_0204B5E8, Format_0204B700, Format_0204B848
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0204B9F4 f8412de9
	sub      sp, sp, #0x5c            ; 0204B9F8 5cd04de2
	mov      r7, r0                   ; 0204B9FC 0070a0e1
	mov      r6, r1                   ; 0204BA00 0160a0e1
	mov      r5, r2                   ; 0204BA04 0250a0e1
	bl       Sub_0204A5D8             ; 0204BA08 f2faffeb
	cmp      r0, #0                   ; 0204BA0C 000050e3
	addeq    sp, sp, #0x5c            ; 0204BA10 5cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0204BA14 f881bd08
	ldrh     r8, [r5, #2]             ; 0204BA18 b280d5e1
	ldrb     r4, [r7, #7]             ; 0204BA1C 0740d7e5
	ldr      r0, [r5, #4]             ; 0204BA20 040095e5
	bl       Sub_02073C60             ; 0204BA24 8da000eb
	stm      sp, {r4, r6}             ; 0204BA28 50008de8
	asr      r2, r8, #8               ; 0204BA2C 4824a0e1
	lsl      r1, r8, #8               ; 0204BA30 0814a0e1
	str      r0, [sp, #8]             ; 0204BA34 08008de5
	and      r0, r1, #0xff00          ; 0204BA38 ff0c01e2
	and      r2, r2, #0xff            ; 0204BA3C ff2002e2
	orr      r0, r2, r0               ; 0204BA40 000082e1
	lsl      r0, r0, #0x10            ; 0204BA44 0008a0e1
	lsr      ip, r0, #0x10            ; 0204BA48 20c8a0e1
	; string "Process data, packet type: %d, %d bytes (%s:%d)\n"
	ldr      r3, [pc, #0x144]         ; 0204BA4C 44319fe5
	mov      r0, #7                   ; 0204BA50 0700a0e3
	mov      r1, #0                   ; 0204BA54 0010a0e3
	mov      r2, #8                   ; 0204BA58 0820a0e3
	str      ip, [sp, #0xc]           ; 0204BA5C 0cc08de5
	bl       Sub_02035E3C             ; 0204BA60 f5a8ffeb
	cmp      r4, #5                   ; 0204BA64 050054e3
	beq      .loc_0204BA74            ; 0204BA68 0100000a
	cmp      r4, #7                   ; 0204BA6C 070054e3
	bne      .loc_0204BB0C            ; 0204BA70 2500001a
.loc_0204BA74:
	cmp      r6, #0x14                ; 0204BA74 140056e3
	addlt    sp, sp, #0x5c            ; 0204BA78 5cd08db2
	poplt    {r3, r4, r5, r6, r7, r8, pc} ; 0204BA7C f881bdb8
	add      r3, sp, #0x10            ; 0204BA80 10308de2
	mov      r2, #0xa                 ; 0204BA84 0a20a0e3
.loc_0204BA88:
	ldrb     r1, [r7]                 ; 0204BA88 0010d7e5
	ldrb     r0, [r7, #1]             ; 0204BA8C 0100d7e5
	add      r7, r7, #2               ; 0204BA90 027087e2
	subs     r2, r2, #1               ; 0204BA94 012052e2
	strb     r0, [r3, #1]             ; 0204BA98 0100c3e5
	strb     r1, [r3], #2             ; 0204BA9C 0210c3e4
	bne      .loc_0204BA88            ; 0204BAA0 f8ffff1a
	ldr      r3, [sp, #0x18]          ; 0204BAA4 18309de5
	lsr      r1, r3, #0x18            ; 0204BAA8 231ca0e1
	lsr      r0, r3, #8               ; 0204BAAC 2304a0e1
	lsl      r2, r3, #8               ; 0204BAB0 0324a0e1
	and      r1, r1, #0xff            ; 0204BAB4 ff1001e2
	and      r0, r0, #0xff00          ; 0204BAB8 ff0c00e2
	lsl      r3, r3, #0x18            ; 0204BABC 033ca0e1
	orr      r0, r1, r0               ; 0204BAC0 000081e1
	and      r2, r2, #0xff0000        ; 0204BAC4 ff2802e2
	and      r1, r3, #0xff000000      ; 0204BAC8 ff1403e2
	orr      r0, r2, r0               ; 0204BACC 000082e1
	orr      r0, r1, r0               ; 0204BAD0 000081e1
	bl       Sub_0204A458             ; 0204BAD4 5ffaffeb
	cmp      r0, #0                   ; 0204BAD8 000050e3
	addeq    sp, sp, #0x5c            ; 0204BADC 5cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0204BAE0 f881bd08
	cmp      r4, #5                   ; 0204BAE4 050054e3
	add      r1, sp, #0x10            ; 0204BAE8 10108de2
	mov      r2, r5                   ; 0204BAEC 0520a0e1
	bne      .loc_0204BB00            ; 0204BAF0 0200001a
	bl       Format_0204B5E8          ; 0204BAF4 bbfeffeb
	add      sp, sp, #0x5c            ; 0204BAF8 5cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0204BAFC f881bde8
.loc_0204BB00:
	bl       Format_0204B700          ; 0204BB00 fefeffeb
	add      sp, sp, #0x5c            ; 0204BB04 5cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0204BB08 f881bde8
.loc_0204BB0C:
	cmp      r6, #0x15                ; 0204BB0C 150056e3
	addlt    sp, sp, #0x5c            ; 0204BB10 5cd08db2
	poplt    {r3, r4, r5, r6, r7, r8, pc} ; 0204BB14 f881bdb8
	add      r3, sp, #0x10            ; 0204BB18 10308de2
	mov      r2, #0xa                 ; 0204BB1C 0a20a0e3
.loc_0204BB20:
	ldrb     r1, [r7]                 ; 0204BB20 0010d7e5
	ldrb     r0, [r7, #1]             ; 0204BB24 0100d7e5
	add      r7, r7, #2               ; 0204BB28 027087e2
	subs     r2, r2, #1               ; 0204BB2C 012052e2
	strb     r0, [r3, #1]             ; 0204BB30 0100c3e5
	strb     r1, [r3], #2             ; 0204BB34 0210c3e4
	bne      .loc_0204BB20            ; 0204BB38 f8ffff1a
	ldrb     r0, [r7]                 ; 0204BB3C 0000d7e5
	strb     r0, [r3]                 ; 0204BB40 0000c3e5
	ldr      r3, [sp, #0x18]          ; 0204BB44 18309de5
	lsr      r1, r3, #0x18            ; 0204BB48 231ca0e1
	lsr      r0, r3, #8               ; 0204BB4C 2304a0e1
	lsl      r2, r3, #8               ; 0204BB50 0324a0e1
	and      r1, r1, #0xff            ; 0204BB54 ff1001e2
	and      r0, r0, #0xff00          ; 0204BB58 ff0c00e2
	lsl      r3, r3, #0x18            ; 0204BB5C 033ca0e1
	orr      r0, r1, r0               ; 0204BB60 000081e1
	and      r2, r2, #0xff0000        ; 0204BB64 ff2802e2
	and      r1, r3, #0xff000000      ; 0204BB68 ff1403e2
	orr      r0, r2, r0               ; 0204BB6C 000082e1
	orr      r0, r1, r0               ; 0204BB70 000081e1
	bl       Sub_0204A458             ; 0204BB74 37faffeb
	cmp      r0, #0                   ; 0204BB78 000050e3
	addeq    sp, sp, #0x5c            ; 0204BB7C 5cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0204BB80 f881bd08
	add      r1, sp, #0x10            ; 0204BB84 10108de2
	mov      r2, r5                   ; 0204BB88 0520a0e1
	bl       Format_0204B848          ; 0204BB8C 2dffffeb
	add      sp, sp, #0x5c            ; 0204BB90 5cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0204BB94 f881bde8
	; ptr to string "Process data, packet type: %d, %d bytes (%s:%d)\n"
	.word    0x0214E5B4          ; 0204BB98


Gamespy_0204BB9C::
; References strings: "%s.master.gs.nintendowifi.net"
; Uses multiply instructions
; Contains a loop
; arm at 0x0204BB9C, 0x26C bytes, class: wifi_net
; calls: Sub_02035E3C, Sub_02035FB4, Timer_020358B4, Thunk_0201E944, Sub_0201EA14, Sub_0201E910, Sub_0201C62C, GamespySub_0204C370 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0204BB9C f8432de9
	sub      sp, sp, #0x48            ; 0204BBA0 48d04de2
	mov      r7, r3                   ; 0204BBA4 0370a0e1
	mov      sb, r0                   ; 0204BBA8 0090a0e1
	mov      r5, r2                   ; 0204BBAC 0250a0e1
	mov      r4, #4                   ; 0204BBB0 0440a0e3
	mov      r8, r1                   ; 0204BBB4 0180a0e1
	; ptr 0x0214F380
	ldr      r3, [pc, #0x224]         ; 0204BBB8 24329fe5
	mov      r1, r4                   ; 0204BBBC 0410a0e1
	mov      r0, #3                   ; 0204BBC0 0300a0e3
	mov      r2, #0x40                ; 0204BBC4 4020a0e3
	bl       Sub_02035E3C             ; 0204BBC8 9ba8ffeb
	cmp      sb, #0                   ; 0204BBCC 000059e3
	; ptr 0x0214E5EC
	ldreq    r6, [pc, #0x210]         ; 0204BBD0 10629f05
	beq      .loc_0204BBE8            ; 0204BBD4 0300000a
	add      r0, r4, #0xd90           ; 0204BBD8 d90e84e2
	bl       Sub_02035FB4             ; 0204BBDC f4a8ffeb
	mov      r6, r0                   ; 0204BBE0 0060a0e1
	str      r6, [sb]                 ; 0204BBE4 006089e5
.loc_0204BBE8:
	bl       Timer_020358B4           ; 0204BBE8 31a7ffeb
	bl       Thunk_0201E944           ; 0204BBEC 544bffeb
	mov      r1, r7                   ; 0204BBF0 0710a0e1
	add      r0, r6, #4               ; 0204BBF4 040086e2
	bl       Sub_0201EA14             ; 0204BBF8 854bffeb
	ldr      r1, [sp, #0x68]          ; 0204BBFC 68109de5
	add      r0, r6, #0x44            ; 0204BC00 440086e2
	bl       Sub_0201EA14             ; 0204BC04 824bffeb
	str      r5, [r6, #0xc0]          ; 0204BC08 c05086e5
	mov      r5, #0                   ; 0204BC0C 0050a0e3
	str      r5, [r6, #0xac]          ; 0204BC10 ac5086e5
	str      r5, [r6, #0xb0]          ; 0204BC14 b05086e5
	str      r8, [r6]                 ; 0204BC18 008086e5
	mov      r1, #1                   ; 0204BC1C 0110a0e3
	str      r1, [r6, #0xb8]          ; 0204BC20 b81086e5
	ldr      r0, [sp, #0x8c]          ; 0204BC24 8c009de5
	ldr      r1, [sp, #0x74]          ; 0204BC28 74109de5
	str      r0, [r6, #0x10c]         ; 0204BC2C 0c0186e5
	str      r1, [r6, #0x88]          ; 0204BC30 881086e5
	ldr      r0, [sp, #0x78]          ; 0204BC34 78009de5
	ldr      r1, [sp, #0x7c]          ; 0204BC38 7c109de5
	str      r0, [r6, #0x8c]          ; 0204BC3C 8c0086e5
	str      r1, [r6, #0x90]          ; 0204BC40 901086e5
	ldr      r0, [sp, #0x80]          ; 0204BC44 80009de5
	ldr      r1, [sp, #0x84]          ; 0204BC48 84109de5
	str      r0, [r6, #0x94]          ; 0204BC4C 940086e5
	ldr      r0, [sp, #0x88]          ; 0204BC50 88009de5
	str      r1, [r6, #0x98]          ; 0204BC54 981086e5
	str      r0, [r6, #0x9c]          ; 0204BC58 9c0086e5
	str      r5, [r6, #0xa0]          ; 0204BC5C a05086e5
	str      r5, [r6, #0xa4]          ; 0204BC60 a45086e5
	ldr      r0, [sp, #0x6c]          ; 0204BC64 6c009de5
	str      r5, [r6, #0xd4]          ; 0204BC68 d45086e5
	str      r0, [r6, #0xbc]          ; 0204BC6C bc0086e5
	ldr      r0, [sp, #0x70]          ; 0204BC70 70009de5
	str      r5, [r6, #0xc4]          ; 0204BC74 c45086e5
	str      r0, [r6, #0xc8]          ; 0204BC78 c80086e5
	str      r5, [r6, #0x104]         ; 0204BC7C 045186e5
	add      r0, r6, #0x100           ; 0204BC80 010c86e2
	strh     r5, [r0, #8]             ; 0204BC84 b850c0e1
	str      r5, [r6, #0xa8]          ; 0204BC88 a85086e5
	str      r5, [r6, #0xb4]          ; 0204BC8C b45086e5
	ldr      r4, [pc, #0x154]         ; 0204BC90 54419fe5
	strb     r5, [r6, #0x110]         ; 0204BC94 1051c6e5
	mov      r8, #0xff                ; 0204BC98 ff80a0e3
.loc_0204BC9C:
	bl       Sub_0201E910             ; 0204BC9C 1b4bffeb
	smull    r1, r2, r4, r0           ; 0204BCA0 9410c2e0
	add      r3, r6, r5               ; 0204BCA4 053086e0
	add      r5, r5, #1               ; 0204BCA8 015085e2
	add      r2, r0, r2               ; 0204BCAC 022080e0
	lsr      r1, r0, #0x1f            ; 0204BCB0 a01fa0e1
	add      r2, r1, r2, asr #7       ; 0204BCB4 c22381e0
	smull    r1, r2, r8, r2           ; 0204BCB8 9812c2e0
	sub      r2, r0, r1               ; 0204BCBC 012040e0
	strb     r2, [r3, #0x84]          ; 0204BCC0 8420c3e5
	cmp      r5, #4                   ; 0204BCC4 040055e3
	blt      .loc_0204BC9C            ; 0204BCC8 f3ffffba
	mov      r2, #0                   ; 0204BCCC 0020a0e3
	mvn      r1, #0                   ; 0204BCD0 0010e0e3
.loc_0204BCD4:
	add      r0, r6, r2, lsl #2       ; 0204BCD4 020186e0
	add      r2, r2, #1               ; 0204BCD8 012082e2
	str      r1, [r0, #0xd8]          ; 0204BCDC d81080e5
	cmp      r2, #0xa                 ; 0204BCE0 0a0052e3
	blt      .loc_0204BCD4            ; 0204BCE4 faffffba
	mov      r1, #0                   ; 0204BCE8 0010a0e3
	add      r0, r6, #0x114           ; 0204BCEC 450f86e2
	mov      r2, #0xc80               ; 0204BCF0 322da0e3
	str      r1, [r6, #0x100]         ; 0204BCF4 001186e5
	bl       Sub_0201C62C             ; 0204BCF8 4b42ffeb
	bl       GamespySub_0204C370      ; 0204BCFC 9b0100eb
	ldr      r0, [sp, #0x6c]          ; 0204BD00 6c009de5
	cmp      r0, #0                   ; 0204BD04 000050e3
	beq      .loc_0204BDAC            ; 0204BD08 2700000a
	ldr      r0, [pc, #0xdc]          ; 0204BD0C dc009fe5
	ldrsb    r5, [r0]                 ; 0204BD10 d050d0e1
	cmp      r5, #0                   ; 0204BD14 000055e3
	bne      .loc_0204BD2C            ; 0204BD18 0300001a
	; string "%s.master.gs.nintendowifi.net"
	ldr      r1, [pc, #0xd0]          ; 0204BD1C d0109fe5
	add      r0, sp, #8               ; 0204BD20 08008de2
	mov      r2, r7                   ; 0204BD24 0720a0e1
	bl       Sub_02004F4C             ; 0204BD28 87e4feeb
.loc_0204BD2C:
	ldr      r0, [pc, #0xbc]          ; 0204BD2C bc009fe5
	ldr      r1, [pc, #0xc0]          ; 0204BD30 c0109fe5
	cmp      r5, #0                   ; 0204BD34 000055e3
	addeq    r0, sp, #8               ; 0204BD38 08008d02
	add      r2, r6, #0xcc            ; 0204BD3C cc2086e2
	mov      r3, #0                   ; 0204BD40 0030a0e3
	bl       GamespySub_0204C3E0      ; 0204BD44 a50100eb
	mov      r4, r0                   ; 0204BD48 0040a0e1
	cmp      r4, #1                   ; 0204BD4C 010054e3
	bne      .loc_0204BD84            ; 0204BD50 0b00001a
	cmp      r5, #0                   ; 0204BD54 000055e3
	ldrne    r5, [pc, #0x90]          ; 0204BD58 90509f15
	ldr      r0, [r6, #0xd0]          ; 0204BD5C d00096e5
	addeq    r5, sp, #8               ; 0204BD60 08508d02
	bl       Sub_02073C60             ; 0204BD64 bd9f00eb
	str      r5, [sp]                 ; 0204BD68 00508de5
	str      r0, [sp, #4]             ; 0204BD6C 04008de5
	; ptr 0x0214F3B4
	ldr      r3, [pc, #0x84]          ; 0204BD70 84309fe5
	mov      r0, #3                   ; 0204BD74 0300a0e3
	mov      r1, #0                   ; 0204BD78 0010a0e3
	mov      r2, #0x10                ; 0204BD7C 1020a0e3
	b        .loc_0204BDA4            ; 0204BD80 070000ea
.loc_0204BD84:
	cmp      r5, #0                   ; 0204BD84 000055e3
	ldrne    r5, [pc, #0x60]          ; 0204BD88 60509f15
	; ptr 0x0214F3C8
	ldr      r3, [pc, #0x6c]          ; 0204BD8C 6c309fe5
	addeq    r5, sp, #8               ; 0204BD90 08508d02
	mov      r0, #3                   ; 0204BD94 0300a0e3
	mov      r1, #0                   ; 0204BD98 0010a0e3
	mov      r2, #1                   ; 0204BD9C 0120a0e3
	str      r5, [sp]                 ; 0204BDA0 00508de5
.loc_0204BDA4:
	bl       Sub_02035E3C             ; 0204BDA4 24a8ffeb
	b        .loc_0204BDB0            ; 0204BDA8 000000ea
.loc_0204BDAC:
	mov      r4, #1                   ; 0204BDAC 0140a0e3
.loc_0204BDB0:
	cmp      r4, #0                   ; 0204BDB0 000054e3
	addne    sp, sp, #0x48            ; 0204BDB4 48d08d12
	movne    r0, #0                   ; 0204BDB8 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204BDBC f883bd18
	mov      r4, #3                   ; 0204BDC0 0340a0e3
	; ptr 0x0214F3E8
	ldr      r3, [pc, #0x38]          ; 0204BDC4 38309fe5
	mov      r0, r4                   ; 0204BDC8 0400a0e1
	mov      r1, #4                   ; 0204BDCC 0410a0e3
	mov      r2, #1                   ; 0204BDD0 0120a0e3
	bl       Sub_02035E3C             ; 0204BDD4 18a8ffeb
	mov      r0, r4                   ; 0204BDD8 0400a0e1
	add      sp, sp, #0x48            ; 0204BDDC 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204BDE0 f883bde8
	.word    0x0214F380          ; 0204BDE4
	.word    0x0214E5EC          ; 0204BDE8
	.word    0x80808081          ; 0204BDEC
	.word    0x02164DF4          ; 0204BDF0
	; ptr to string "%s.master.gs.nintendowifi.net"
	.word    0x0214F394          ; 0204BDF4
	.word    0x00006CFC          ; 0204BDF8
	.word    0x0214F3B4          ; 0204BDFC
	.word    0x0214F3C8          ; 0204BE00
	.word    0x0214F3E8          ; 0204BE04


Sub_0204BE08::
; General logic (not yet identified)
; arm at 0x0204BE08, 0x3C bytes
; calls: Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204BE08 38402de9
	; ptr 0x0214F418
	ldr      r3, [pc, #0x28]          ; 0204BE0C 28309fe5
	mov      r5, r0                   ; 0204BE10 0050a0e1
	mov      r4, r1                   ; 0204BE14 0140a0e1
	mov      r0, #3                   ; 0204BE18 0300a0e3
	mov      r1, #4                   ; 0204BE1C 0410a0e3
	mov      r2, #0x40                ; 0204BE20 4020a0e3
	bl       Sub_02035E3C             ; 0204BE24 04a8ffeb
	cmp      r5, #0                   ; 0204BE28 000055e3
	; ptr 0x0214E5E8
	ldreq    r0, [pc, #0xc]           ; 0204BE2C 0c009f05
	ldreq    r5, [r0]                 ; 0204BE30 00509005
	str      r4, [r5, #0xa0]          ; 0204BE34 a04085e5
	pop      {r3, r4, r5, pc}         ; 0204BE38 3880bde8
	.word    0x0214F418          ; 0204BE3C
	.word    0x0214E5E8          ; 0204BE40


Sub_0204BE44::
; General logic (not yet identified)
; arm at 0x0204BE44, 0x3C bytes
; calls: Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204BE44 38402de9
	; ptr 0x0214F43C
	ldr      r3, [pc, #0x28]          ; 0204BE48 28309fe5
	mov      r5, r0                   ; 0204BE4C 0050a0e1
	mov      r4, r1                   ; 0204BE50 0140a0e1
	mov      r0, #3                   ; 0204BE54 0300a0e3
	mov      r1, #4                   ; 0204BE58 0410a0e3
	mov      r2, #0x40                ; 0204BE5C 4020a0e3
	bl       Sub_02035E3C             ; 0204BE60 f5a7ffeb
	cmp      r5, #0                   ; 0204BE64 000055e3
	; ptr 0x0214E5E8
	ldreq    r0, [pc, #0xc]           ; 0204BE68 0c009f05
	ldreq    r5, [r0]                 ; 0204BE6C 00509005
	str      r4, [r5, #0xa4]          ; 0204BE70 a44085e5
	pop      {r3, r4, r5, pc}         ; 0204BE74 3880bde8
	.word    0x0214F43C          ; 0204BE78
	.word    0x0214E5E8          ; 0204BE7C


Sub_0204BE80::
; General logic (not yet identified)
; arm at 0x0204BE80, 0x3C bytes
; calls: Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204BE80 38402de9
	; ptr 0x0214F464
	ldr      r3, [pc, #0x28]          ; 0204BE84 28309fe5
	mov      r5, r0                   ; 0204BE88 0050a0e1
	mov      r4, r1                   ; 0204BE8C 0140a0e1
	mov      r0, #3                   ; 0204BE90 0300a0e3
	mov      r1, #4                   ; 0204BE94 0410a0e3
	mov      r2, #0x40                ; 0204BE98 4020a0e3
	bl       Sub_02035E3C             ; 0204BE9C e6a7ffeb
	cmp      r5, #0                   ; 0204BEA0 000055e3
	; ptr 0x0214E5E8
	ldreq    r0, [pc, #0xc]           ; 0204BEA4 0c009f05
	ldreq    r5, [r0]                 ; 0204BEA8 00509005
	str      r4, [r5, #0xa8]          ; 0204BEAC a84085e5
	pop      {r3, r4, r5, pc}         ; 0204BEB0 3880bde8
	.word    0x0214F464          ; 0204BEB4
	.word    0x0214E5E8          ; 0204BEB8

