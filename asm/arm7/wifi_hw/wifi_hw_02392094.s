; wifi_hw/wifi_hw_02392094.s  0x02392094-0x02393B50  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_02392094::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Contains a loop
; arm at 0x02392094, 0xB80 bytes, class: wifi_hw
; calls: Sub_02392C4C, Memcpy_02391994, Sub_023917C4, Strlen_02391840, Sub_0239155C, Sub_02391AEC, Sub_02398378, Sub_023988C4 ...
; called from 0 known site(s)
	.arm
	ldrb     r0, [sb, #0x1f]          ; 02392094 1f00d9e5
	bl       Sub_02392C4C             ; 02392098 eb0200eb
	ldr      r2, [pc, #0xa28]         ; 0239209C 282a9fe5
	ldrh     r1, [r2]                 ; 023920A0 b010d2e1
	eor      r0, r0, r1, lsl #1       ; 023920A4 810020e0
	eor      r0, r0, r0, lsr #16      ; 023920A8 200820e0
	strh     r0, [r2]                 ; 023920AC b000c2e1
	ldrh     r0, [r8]                 ; 023920B0 b000d8e1
	cmp      r0, #8                   ; 023920B4 080050e3
	beq      .loc_023920C4            ; 023920B8 0100000a
	cmp      r0, #0xa                 ; 023920BC 0a0050e3
	bne      .loc_02392BDC            ; 023920C0 c502001a
.loc_023920C4:
	ldrh     r1, [r8, #0xba]          ; 023920C4 ba1bd8e1
	ldrh     r0, [sb, #0x44]          ; 023920C8 b404d9e1
	cmp      r1, r0                   ; 023920CC 000051e1
	beq      .loc_0239210C            ; 023920D0 0d00000a
	bl       Memcpy_02391994          ; 023920D4 2efeffeb
	movs     r1, r0                   ; 023920D8 0010b0e1
	moveq    r0, #0                   ; 023920DC 0000a003
	beq      .loc_02392100            ; 023920E0 0600000a
	mov      r0, #0x25                ; 023920E4 2500a0e3
	stm      r1, {r0, r4}             ; 023920E8 110081e8
	ldr      r2, [pc, #0x9dc]         ; 023920EC dc299fe5
	ldr      r0, [pc, #0x9d0]         ; 023920F0 d0099fe5
	str      r2, [r1, #8]             ; 023920F4 082081e5
	mov      r2, #0                   ; 023920F8 0020a0e3
	bl       #0x33acb00               ; 023920FC 7f6a40eb
.loc_02392100:
	cmp      r0, #0                   ; 02392100 000050e3
	bne      .loc_02392BDC            ; 02392104 b402001a
	b        .loc_02392BB4            ; 02392108 a90200ea
.loc_0239210C:
	ldr      r0, [pc, #0x9ac]         ; 0239210C ac099fe5
	ldr      r0, [r0, #0x550]         ; 02392110 500590e5
	ldrh     r0, [r0, #0xc2]          ; 02392114 b20cd0e1
	cmp      r0, #0                   ; 02392118 000050e3
	beq      .loc_02392BDC            ; 0239211C ae02000a
	bl       #0x33b7854               ; 02392120 cb9540eb
	mov      r6, r0                   ; 02392124 0060a0e1
	mov      r0, #0x80                ; 02392128 8000a0e3
	strh     r0, [r6]                 ; 0239212C b000c6e1
	strh     r5, [r6, #2]             ; 02392130 b250c6e1
	mov      r0, #0x10                ; 02392134 1000a0e3
	strh     r0, [r6, #4]             ; 02392138 b400c6e1
	ldrh     r0, [sb, #0x44]          ; 0239213C b404d9e1
	strh     r0, [r6, #6]             ; 02392140 b600c6e1
	ldrh     r0, [r8]                 ; 02392144 b000d8e1
	strh     r0, [r6, #8]             ; 02392148 b800c6e1
	ldrh     r0, [sb, #0x16]          ; 0239214C b601d9e1
	strh     r0, [r6, #0xa]           ; 02392150 ba00c6e1
	cmp      r0, #0x80                ; 02392154 800050e3
	bhi      .loc_02392170            ; 02392158 0400008a
	add      r0, r0, #1               ; 0239215C 010080e2
	bic      r2, r0, #1               ; 02392160 0120c0e3
	add      r0, sb, #0x3c            ; 02392164 3c0089e2
	add      r1, r6, #0xc             ; 02392168 0c1086e2
	bl       #0x33ae620               ; 0239216C 2b7140eb
.loc_02392170:
	mov      r0, r6                   ; 02392170 0600a0e1
	b        .loc_02391C2C            ; 02392174 acfeffea
.loc_02392178:
	ldr      r0, [r8, #0x10]          ; 02392178 100098e5
	cmp      r0, #0                   ; 0239217C 000050e3
	beq      .loc_02392BDC            ; 02392180 9502000a
	ldrb     r0, [sb, #0x1f]          ; 02392184 1f00d9e5
	bl       Sub_02392C4C             ; 02392188 af0200eb
	bl       Sub_023917C4             ; 0239218C 8cfdffeb
	bl       Strlen_02391840          ; 02392190 aafdffeb
	strh     r0, [r8, #0xbc]          ; 02392194 bc0bc8e1
	add      r0, sb, #0x2e            ; 02392198 2e0089e2
	bl       Sub_0239155C             ; 0239219C eefcffeb
	cmp      r0, #1                   ; 023921A0 010050e3
	beq      .loc_02392BDC            ; 023921A4 8c02000a
	ldrh     r1, [sb, #0x16]          ; 023921A8 b611d9e1
	ldr      r0, [pc, #0x920]         ; 023921AC 20099fe5
	cmp      r1, r0                   ; 023921B0 000051e1
	bhi      .loc_02392BDC            ; 023921B4 8802008a
	ldrh     r1, [r8, #0xae]          ; 023921B8 be1ad8e1
	add      r0, sb, #0x10            ; 023921BC 100089e2
	eor      r1, r1, #1               ; 023921C0 011021e2
	strh     r1, [r8, #0xae]          ; 023921C4 be1ac8e1
	ldrh     r2, [r8, #0xae]          ; 023921C8 be2ad8e1
	ldrh     r1, [sb, #0x16]          ; 023921CC b611d9e1
	add      r2, r8, r2, lsl #2       ; 023921D0 022188e0
	ldr      r6, [r2, #0xb0]          ; 023921D4 b06092e5
	add      r1, r1, #0x2d            ; 023921D8 2d1081e2
	bic      r2, r1, #1               ; 023921DC 0120c1e3
	mov      r1, r6                   ; 023921E0 0610a0e1
	bl       #0x33ae748               ; 023921E4 577140eb
	add      r0, sb, #0x28            ; 023921E8 280089e2
	add      r1, r6, #0x18            ; 023921EC 181086e2
	mov      r2, #6                   ; 023921F0 0620a0e3
	bl       #0x33ae748               ; 023921F4 537140eb
	mov      r2, #6                   ; 023921F8 0620a0e3
	add      r0, sb, #0x2e            ; 023921FC 2e0089e2
	add      r1, r6, #0x1e            ; 02392200 1e1086e2
	bl       #0x33ae748               ; 02392204 4f7140eb
	bl       #0x33b7854               ; 02392208 919540eb
	mov      r1, #0x11                ; 0239220C 1110a0e3
	strh     r1, [r0]                 ; 02392210 b010c0e1
	strh     r5, [r0, #2]             ; 02392214 b250c0e1
	mov      r1, #0xf                 ; 02392218 0f10a0e3
	strh     r1, [r0, #4]             ; 0239221C b410c0e1
	str      r6, [r0, #8]             ; 02392220 086080e5
	b        .loc_02391C2C            ; 02392224 80feffea
.loc_02392228:
	ldrb     r0, [sb, #0x1f]          ; 02392228 1f00d9e5
	bl       Sub_02392C4C             ; 0239222C 860200eb
	ldrh     r1, [r8, #0xbe]          ; 02392230 be1bd8e1
	cmp      r1, r0                   ; 02392234 000051e1
	strhhi   r0, [r8, #0xbe]          ; 02392238 be0bc881
	ldr      r0, [r8, #0xc]           ; 0239223C 0c0098e5
	cmp      r0, #0                   ; 02392240 000050e3
	beq      .loc_02392BDC            ; 02392244 6402000a
	ldrh     r0, [r8, #0x60]          ; 02392248 b006d8e1
	cmp      r0, #1                   ; 0239224C 010050e3
	strheq   r5, [r8, #0x60]          ; 02392250 b056c801
	ldrh     r0, [r8, #0x8e]          ; 02392254 be08d8e1
	str      r0, [sp, #0x14]          ; 02392258 14008de5
	ldrh     r0, [r8, #0x70]          ; 0239225C b007d8e1
	eor      r0, r0, #1               ; 02392260 010020e2
	strh     r0, [r8, #0x70]          ; 02392264 b007c8e1
	ldrh     r1, [r8, #0x70]          ; 02392268 b017d8e1
	ldrh     r0, [sb, #0x16]          ; 0239226C b601d9e1
	add      r1, r8, r1, lsl #2       ; 02392270 011188e0
	ldr      r6, [r1, #0x74]          ; 02392274 746091e5
	add      r2, r0, #0x30            ; 02392278 302080e2
	ldrh     r0, [r8, #0x72]          ; 0239227C b207d8e1
	mov      r1, r6                   ; 02392280 0610a0e1
	cmp      r0, r2                   ; 02392284 020050e1
	movlo    r2, r0                   ; 02392288 0020a031
	add      r0, sb, #0x10            ; 0239228C 100089e2
	bl       #0x33ae748               ; 02392290 2c7140eb
	bl       #0x33ae3cc               ; 02392294 4c7040eb
	str      r0, [sp, #0x18]          ; 02392298 18008de5
	ldrh     r0, [r8, #0x84]          ; 0239229C b408d8e1
	mov      fp, #0                   ; 023922A0 00b0a0e3
	cmp      r0, #1                   ; 023922A4 010050e3
	bne      .loc_023922B8            ; 023922A8 0200001a
	mov      fp, #1                   ; 023922AC 01b0a0e3
	ldr      r0, [pc, #0x820]         ; 023922B0 20089fe5
	bl       #0x33adcc8               ; 023922B4 836e40eb
.loc_023922B8:
	mov      r7, #1                   ; 023922B8 0170a0e3
	strh     r7, [r8, #0x84]          ; 023922BC b478c8e1
	ldrh     r0, [r6, #0xa]           ; 023922C0 ba00d6e1
	ldr      lr, [pc, #0x810]         ; 023922C4 10e89fe5
	strh     r0, [r8, #0x82]          ; 023922C8 b208c8e1
	ldrh     sl, [sb, #0x18]          ; 023922CC b8a1d9e1
	mov      r0, #0                   ; 023922D0 0000a0e3
	tst      sl, #0x2000              ; 023922D4 020a1ae3
	moveq    r7, #0                   ; 023922D8 0070a003
	strh     r7, [r8, #0x90]          ; 023922DC b079c8e1
	str      r0, [sp]                 ; 023922E0 00008de5
	ldrh     r2, [r6, #0xa]           ; 023922E4 ba20d6e1
	ldrh     r1, [r6, #0xc]           ; 023922E8 bc10d6e1
	str      r0, [sp, #8]             ; 023922EC 08008de5
	sub      r1, r2, r1               ; 023922F0 011042e0
	lsl      r1, r1, #0x10            ; 023922F4 0118a0e1
	lsr      r1, r1, #0x10            ; 023922F8 2118a0e1
	add      r1, r1, #0x80            ; 023922FC 801081e2
	lsl      r1, r1, #4               ; 02392300 0112a0e1
	asr      ip, r1, #0x1f            ; 02392304 c1cfa0e1
	umull    r3, r2, r1, lr           ; 02392308 913e82e0
	mla      r2, ip, lr, r2           ; 0239230C 9c2e22e0
	lsr      r1, r3, #6               ; 02392310 2313a0e1
	orr      r1, r1, r2, lsl #26      ; 02392314 021d81e1
	lsr      r3, r2, #6               ; 02392318 2233a0e1
	lsr      r1, r1, #0xa             ; 0239231C 2115a0e1
	ldr      r0, [pc, #0x7b0]         ; 02392320 b0079fe5
	lsr      r2, r3, #0xa             ; 02392324 2325a0e1
	orr      r1, r1, r3, lsl #22      ; 02392328 031b81e1
	ldr      r3, [pc, #0x7ac]         ; 0239232C ac379fe5
	bl       #0x33adbe4               ; 02392330 2b6e40eb
	and      r0, sl, #0x6000          ; 02392334 060a0ae2
	cmp      r0, #0x6000              ; 02392338 060a50e3
	moveq    r0, #1                   ; 0239233C 0100a003
	streq    r0, [sp, #8]             ; 02392340 08008d05
	and      r0, sl, #0x400           ; 02392344 010b0ae2
	cmp      r0, #0x400               ; 02392348 010b50e3
	moveq    r0, #1                   ; 0239234C 0100a003
	movne    r0, #0                   ; 02392350 0000a013
	strh     r0, [r8, #0x8e]          ; 02392354 be08c8e1
	ldr      r0, [sp, #8]             ; 02392358 08009de5
	mov      sl, #0xc                 ; 0239235C 0ca0a0e3
	cmp      r0, #0                   ; 02392360 000050e3
	movne    r0, #1                   ; 02392364 0100a013
	moveq    r0, #0                   ; 02392368 0000a003
	strh     r0, [r8, #0x8c]          ; 0239236C bc08c8e1
	cmp      r7, #0                   ; 02392370 000057e3
	beq      .loc_023923B4            ; 02392374 0e00000a
	ldrh     r0, [r6, #0x2c]          ; 02392378 bc02d6e1
	sub      r1, r0, #0x66            ; 0239237C 661040e2
	asr      r0, r1, #1               ; 02392380 c100a0e1
	add      r0, r1, r0, lsr #30      ; 02392384 200f81e0
	asr      r0, r0, #2               ; 02392388 4001a0e1
	subs     r1, r0, #0x20            ; 0239238C 201050e2
	bmi      .loc_023923B4            ; 02392390 0700004a
	ldrh     r0, [r8, #0x32]          ; 02392394 b203d8e1
	cmp      r1, #0x200               ; 02392398 020c51e3
	movgt    r1, #0x200               ; 0239239C 021ca0c3
	cmp      r1, r0                   ; 023923A0 000051e1
	beq      .loc_023923B4            ; 023923A4 0200000a
	lsl      r0, r1, #0x10            ; 023923A8 0108a0e1
	lsr      r0, r0, #0x10            ; 023923AC 2008a0e1
	bl       Sub_02391AEC             ; 023923B0 cdfdffeb
.loc_023923B4:
	ldr      r0, [sp, #0x18]          ; 023923B4 18009de5
	bl       #0x33ae3e0               ; 023923B8 087040eb
	cmp      fp, #0                   ; 023923BC 00005be3
	beq      .loc_02392400            ; 023923C0 0e00000a
	ldr      r0, [sp, #0x14]          ; 023923C4 14009de5
	cmp      r0, #1                   ; 023923C8 010050e3
	bne      .loc_023923DC            ; 023923CC 0200001a
	mov      r0, fp                   ; 023923D0 0b00a0e1
	mov      r1, #0                   ; 023923D4 0010a0e3
	bl       Sub_02398378             ; 023923D8 e61700eb
.loc_023923DC:
	bl       #0x33b7854               ; 023923DC 1c9540eb
	mov      r1, #0xe                 ; 023923E0 0e10a0e3
	strh     r1, [r0]                 ; 023923E4 b010c0e1
	mov      r1, #9                   ; 023923E8 0910a0e3
	strh     r1, [r0, #2]             ; 023923EC b210c0e1
	mov      r1, #0xd                 ; 023923F0 0d10a0e3
	strh     r1, [r0, #4]             ; 023923F4 b410c0e1
	str      r5, [r0, #8]             ; 023923F8 085080e5
	bl       #0x33b7808               ; 023923FC 019540eb
.loc_02392400:
	cmp      r7, #0                   ; 02392400 000057e3
	bne      .loc_0239242C            ; 02392404 0800001a
	ldrh     r0, [r6, #6]             ; 02392408 b600d6e1
	cmp      r0, #2                   ; 0239240C 020050e3
	blo      .loc_02392BDC            ; 02392410 f101003a
	ldrh     r0, [r6, #0x30]          ; 02392414 b003d6e1
	tst      r0, #0x8000              ; 02392418 020910e3
	movne    r0, #1                   ; 0239241C 0100a013
	moveq    r0, #0                   ; 02392420 0000a003
	strh     r0, [r8, #0x5e]          ; 02392424 be05c8e1
	b        .loc_02392BDC            ; 02392428 eb0100ea
.loc_0239242C:
	add      r0, sb, #0x28            ; 0239242C 280089e2
	add      r1, r6, #0x18            ; 02392430 181086e2
	mov      r2, #6                   ; 02392434 0620a0e3
	bl       #0x33ae748               ; 02392438 c27040eb
	mov      r2, #6                   ; 0239243C 0620a0e3
	add      r0, sb, #0x2e            ; 02392440 2e0089e2
	add      r1, r6, #0x1e            ; 02392444 1e1086e2
	bl       #0x33ae748               ; 02392448 be7040eb
	ldrh     r0, [r6, #6]             ; 0239244C b600d6e1
	cmp      r0, #2                   ; 02392450 020050e3
	blo      .loc_023924C4            ; 02392454 1a00003a
	sub      r0, r0, #2               ; 02392458 020040e2
	strh     r0, [r6, #6]             ; 0239245C b600c6e1
	ldrh     r0, [r6, #0x30]          ; 02392460 b003d6e1
	tst      r0, #0x8000              ; 02392464 020910e3
	movne    r0, #1                   ; 02392468 0100a013
	moveq    r0, #0                   ; 0239246C 0000a003
	strh     r0, [r8, #0x5e]          ; 02392470 be05c8e1
	bl       #0x33b7854               ; 02392474 f69440eb
	mov      r1, #0xe                 ; 02392478 0e10a0e3
	strh     r1, [r0]                 ; 0239247C b010c0e1
	strh     r5, [r0, #2]             ; 02392480 b250c0e1
	strh     sl, [r0, #4]             ; 02392484 b4a0c0e1
	str      r6, [r0, #8]             ; 02392488 086080e5
	bl       #0x33b7808               ; 0239248C dd9440eb
	ldrh     r7, [r6, #6]             ; 02392490 b670d6e1
	cmp      r7, #0                   ; 02392494 000057e3
	beq      .loc_023924E8            ; 02392498 1200000a
	ldrb     r0, [sb, #0x1f]          ; 0239249C 1f00d9e5
	bl       Sub_02392C4C             ; 023924A0 e90100eb
	str      r7, [sp]                 ; 023924A4 00708de5
	str      r6, [sp, #4]             ; 023924A8 04608de5
	mov      r3, r0                   ; 023924AC 0030a0e1
	mov      r0, r5                   ; 023924B0 0500a0e1
	ldrh     r1, [r6, #0x30]          ; 023924B4 b013d6e1
	add      r2, r6, #0x32            ; 023924B8 322086e2
	bl       Sub_023988C4             ; 023924BC 001900eb
	b        .loc_023924E8            ; 023924C0 080000ea
.loc_023924C4:
	strh     r5, [r6, #6]             ; 023924C4 b650c6e1
	strh     r5, [r8, #0x5e]          ; 023924C8 be55c8e1
	bl       #0x33b7854               ; 023924CC e09440eb
	mov      r1, #0xe                 ; 023924D0 0e10a0e3
	strh     r1, [r0]                 ; 023924D4 b010c0e1
	strh     r1, [r0, #2]             ; 023924D8 b210c0e1
	strh     sl, [r0, #4]             ; 023924DC b4a0c0e1
	str      r6, [r0, #8]             ; 023924E0 086080e5
	bl       #0x33b7808               ; 023924E4 c79440eb
.loc_023924E8:
	ldr      r0, [r8, #0x7bc]         ; 023924E8 bc0798e5
	ldr      r1, [r8, #0x7b8]         ; 023924EC b81798e5
	cmp      r0, r5                   ; 023924F0 050050e1
	cmpeq    r1, r5                   ; 023924F4 05005101
	beq      .loc_02392BDC            ; 023924F8 b701000a
	bl       #0x33ad924               ; 023924FC 086d40eb
	orr      r1, r1, r5               ; 02392500 051081e1
	orr      r0, r0, #1               ; 02392504 010080e3
	str      r0, [r8, #0x738]         ; 02392508 380788e5
	str      r1, [r8, #0x73c]         ; 0239250C 3c1788e5
	b        .loc_02392BDC            ; 02392510 b10100ea
.loc_02392514:
	mov      r0, #0                   ; 02392514 0000a0e3
	str      r0, [sp, #0x28]          ; 02392518 28008de5
	ldr      r0, [r8, #0xc]           ; 0239251C 0c0098e5
	cmp      r0, #0                   ; 02392520 000050e3
	beq      .loc_02392BDC            ; 02392524 ac01000a
	ldrh     r0, [sb, #0x12]          ; 02392528 b201d9e1
	cmp      r0, #0                   ; 0239252C 000050e3
	bne      .loc_0239254C            ; 02392530 0500001a
	ldrh     r1, [r8, #0x66]          ; 02392534 b616d8e1
	cmp      r1, #1                   ; 02392538 010051e3
	bne      .loc_02392554            ; 0239253C 0400001a
	ldrh     r0, [sb, #0x10]          ; 02392540 b001d9e1
	cmp      r0, #0                   ; 02392544 000050e3
	beq      .loc_02392554            ; 02392548 0100000a
.loc_0239254C:
	bl       Sub_02392C60             ; 0239254C c30100eb
	b        .loc_02392BDC            ; 02392550 a10100ea
.loc_02392554:
	cmp      r1, #0                   ; 02392554 000051e3
	strhne   r5, [r8, #0x66]          ; 02392558 b656c811
	ldrh     r2, [sb, #0x16]          ; 0239255C b621d9e1
	ldrh     r1, [sb, #0x14]          ; 02392560 b411d9e1
	ldrh     r0, [r8, #0x70]          ; 02392564 b007d8e1
	mul      r1, r2, r1               ; 02392568 920101e0
	add      r0, r8, r0, lsl #2       ; 0239256C 000188e0
	ldr      r6, [r0, #0x74]          ; 02392570 746090e5
	add      r2, r1, #0xa             ; 02392574 0a2081e2
	ldrh     r0, [r8, #0x72]          ; 02392578 b207d8e1
	mov      r1, r6                   ; 0239257C 0610a0e1
	cmp      r0, r2                   ; 02392580 020050e1
	movlo    r2, r0                   ; 02392584 0020a031
	add      r0, sb, #0x10            ; 02392588 100089e2
	bl       #0x33ae748               ; 0239258C 6d7040eb
	ldr      r0, [pc, #0x528]         ; 02392590 28059fe5
	ldrh     r1, [r6]                 ; 02392594 b010d6e1
	ldr      r0, [r0, #0x550]         ; 02392598 500590e5
	cmp      r1, #0                   ; 0239259C 000051e3
	ldrh     sl, [r0, #0xbe]          ; 023925A0 beabd0e1
	str      r0, [sp, #0xc]           ; 023925A4 0c008de5
	bne      .loc_023925F4            ; 023925A8 1100001a
	ldrh     r0, [sb, #0x14]          ; 023925AC b401d9e1
	cmp      r0, #1                   ; 023925B0 010050e3
	blo      .loc_023925F4            ; 023925B4 0e00003a
	mov      r7, #0                   ; 023925B8 0070a0e3
	add      fp, sb, #0x1a            ; 023925BC 1ab089e2
	b        .loc_023925E0            ; 023925C0 060000ea
.loc_023925C4:
	ldrh     r1, [sb, #0x16]          ; 023925C4 b611d9e1
	mla      r0, r1, r7, fp           ; 023925C8 91b720e0
	ldrb     r0, [r0, #3]             ; 023925CC 0300d0e5
	bl       Sub_02392C4C             ; 023925D0 9d0100eb
	cmp      r0, sl                   ; 023925D4 0a0050e1
	movlo    sl, r0                   ; 023925D8 00a0a031
	add      r7, r7, #1               ; 023925DC 017087e2
.loc_023925E0:
	ldrh     r0, [sb, #0x14]          ; 023925E0 b401d9e1
	cmp      r7, r0                   ; 023925E4 000057e1
	blt      .loc_023925C4            ; 023925E8 f5ffffba
	ldr      r0, [sp, #0xc]           ; 023925EC 0c009de5
	strh     sl, [r0, #0xbe]          ; 023925F0 beabc0e1
.loc_023925F4:
	bl       #0x33ad924               ; 023925F4 ca6c40eb
	orr      r0, r0, #1               ; 023925F8 010080e3
	str      r0, [sp, #0x20]          ; 023925FC 20008de5
	mov      r0, #0                   ; 02392600 0000a0e3
	str      r0, [sp, #0x2c]          ; 02392604 2c008de5
	ldrh     r0, [r6]                 ; 02392608 b000d6e1
	orr      r1, r1, #0               ; 0239260C 001081e3
	str      r0, [sp, #0x1c]          ; 02392610 1c008de5
	ldr      r0, [pc, #0x4c8]         ; 02392614 c8049fe5
	str      r1, [sp, #0x24]          ; 02392618 24108de5
	rsb      r0, r0, #0x18000         ; 0239261C 060960e2
	add      fp, r6, #0xa             ; 02392620 0ab086e2
	str      r0, [sp, #0x30]          ; 02392624 30008de5
	b        .loc_023927B4            ; 02392628 610000ea
.loc_0239262C:
	ldrh     r7, [fp, #4]             ; 0239262C b470dbe1
	ldrh     sl, [fp]                 ; 02392630 b0a0dbe1
	cmp      r7, #1                   ; 02392634 010057e3
	blo      .loc_02392798            ; 02392638 5600003a
	cmp      r7, #0xf                 ; 0239263C 0f0057e3
	bhi      .loc_02392798            ; 02392640 5400008a
	cmp      sl, #2                   ; 02392644 02005ae3
	blo      .loc_023926C4            ; 02392648 1d00003a
	ldr      r0, [sp, #0x30]          ; 0239264C 30009de5
	cmp      sl, r0                   ; 02392650 00005ae1
	beq      .loc_023926C4            ; 02392654 1a00000a
	sub      r0, sl, #2               ; 02392658 02004ae2
	lsl      r0, r0, #0x10            ; 0239265C 0008a0e1
	lsrs     sl, r0, #0x10            ; 02392660 20a8b0e1
	strh     sl, [fp]                 ; 02392664 b0a0cbe1
	ldrh     r1, [r8, #0x86]          ; 02392668 b618d8e1
	lsl      r0, r4, r7               ; 0239266C 1407a0e1
	lsl      r0, r0, #0x10            ; 02392670 0008a0e1
	orr      r0, r1, r0, lsr #16      ; 02392674 200881e1
	strh     r0, [r8, #0x86]          ; 02392678 b608c8e1
	ldr      r0, [sp, #0x20]          ; 0239267C 20009de5
	add      r1, r8, r7, lsl #3       ; 02392680 871188e0
	str      r0, [r1, #0x738]         ; 02392684 380781e5
	ldr      r0, [sp, #0x24]          ; 02392688 24009de5
	str      r0, [r1, #0x73c]         ; 0239268C 3c0781e5
	beq      .loc_02392798            ; 02392690 4000000a
	ldrh     r0, [fp, #2]             ; 02392694 b200dbe1
	asr      r0, r0, #8               ; 02392698 4004a0e1
	and      r0, r0, #0xff            ; 0239269C ff0000e2
	bl       Sub_02392C4C             ; 023926A0 690100eb
	str      sl, [sp]                 ; 023926A4 00a08de5
	str      r6, [sp, #4]             ; 023926A8 04608de5
	mov      r3, r0                   ; 023926AC 0030a0e1
	mov      r0, r7                   ; 023926B0 0700a0e1
	ldrh     r1, [fp, #8]             ; 023926B4 b810dbe1
	add      r2, fp, #0xa             ; 023926B8 0a208be2
	bl       Sub_023988C4             ; 023926BC 801800eb
	b        .loc_02392798            ; 023926C0 340000ea
.loc_023926C4:
	cmp      sl, #0                   ; 023926C4 00005ae3
	bne      .loc_02392798            ; 023926C8 3200001a
	add      r1, r8, r7, lsl #3       ; 023926CC 871188e0
	ldr      r0, [r1, #0x738]         ; 023926D0 380791e5
	ldr      r3, [r1, #0x73c]         ; 023926D4 3c3791e5
	lsl      r1, r4, r7               ; 023926D8 1417a0e1
	str      r1, [sp, #0x34]          ; 023926DC 34108de5
	ldr      r1, [sp, #0x1c]          ; 023926E0 1c109de5
	ldr      r2, [r8, #0x7b8]         ; 023926E4 b82798e5
	orr      r1, r1, r4, lsl r7       ; 023926E8 141781e1
	str      r1, [sp, #0x1c]          ; 023926EC 1c108de5
	ldr      r1, [r8, #0x7bc]         ; 023926F0 bc1798e5
	cmp      r1, #0                   ; 023926F4 000051e3
	cmpeq    r2, #0                   ; 023926F8 00005203
	beq      .loc_02392798            ; 023926FC 2500000a
	cmp      r3, #0                   ; 02392700 000053e3
	cmpeq    r0, #0                   ; 02392704 00005003
	beq      .loc_02392798            ; 02392708 2200000a
	ldr      sl, [sp, #0x20]          ; 0239270C 20a09de5
	subs     r0, sl, r0               ; 02392710 00005ae0
	ldr      sl, [sp, #0x24]          ; 02392714 24a09de5
	sbc      r3, sl, r3               ; 02392718 0330cae0
	cmp      r3, r1                   ; 0239271C 010053e1
	cmpeq    r0, r2                   ; 02392720 02005001
	bls      .loc_02392798            ; 02392724 1b00009a
	bl       Memcpy_02391994          ; 02392728 99fcffeb
	movs     r1, r0                   ; 0239272C 0010b0e1
	add      r0, r8, r7, lsl #3       ; 02392730 870188e0
	str      r5, [r0, #0x738]         ; 02392734 385780e5
	str      r5, [r0, #0x73c]         ; 02392738 3c5780e5
	moveq    r0, r5                   ; 0239273C 0500a001
	beq      .loc_02392768            ; 02392740 0800000a
	mov      r0, #0x25                ; 02392744 2500a0e3
	str      r0, [r1]                 ; 02392748 000081e5
	ldr      r0, [sp, #0x34]          ; 0239274C 34009de5
	mov      r2, r5                   ; 02392750 0520a0e1
	str      r0, [r1, #4]             ; 02392754 040081e5
	ldr      r0, [pc, #0x384]         ; 02392758 84039fe5
	str      r0, [r1, #8]             ; 0239275C 080081e5
	ldr      r0, [pc, #0x360]         ; 02392760 60039fe5
	bl       #0x33acb00               ; 02392764 e56840eb
.loc_02392768:
	cmp      r0, #0                   ; 02392768 000050e3
	bne      .loc_02392798            ; 0239276C 0900001a
	bl       #0x33b7854               ; 02392770 379440eb
	mov      r1, #0x80                ; 02392774 8010a0e3
	strh     r1, [r0]                 ; 02392778 b010c0e1
	mov      r1, #8                   ; 0239277C 0810a0e3
	strh     r1, [r0, #2]             ; 02392780 b210c0e1
	mov      r1, #0x16                ; 02392784 1610a0e3
	strh     r1, [r0, #4]             ; 02392788 b410c0e1
	mov      r1, #0x25                ; 0239278C 2510a0e3
	strh     r1, [r0, #6]             ; 02392790 b610c0e1
	bl       #0x33b7808               ; 02392794 1b9440eb
.loc_02392798:
	ldr      r0, [sp, #0x2c]          ; 02392798 2c009de5
	add      r0, r0, #1               ; 0239279C 010080e2
	lsl      r0, r0, #0x10            ; 023927A0 0008a0e1
	lsr      r0, r0, #0x10            ; 023927A4 2008a0e1
	str      r0, [sp, #0x2c]          ; 023927A8 2c008de5
	ldrh     r0, [r6, #6]             ; 023927AC b600d6e1
	add      fp, fp, r0               ; 023927B0 00b08be0
.loc_023927B4:
	ldrh     r1, [r6, #4]             ; 023927B4 b410d6e1
	ldr      r0, [sp, #0x2c]          ; 023927B8 2c009de5
	cmp      r0, r1                   ; 023927BC 010050e1
	blo      .loc_0239262C            ; 023927C0 99ffff3a
	ldr      r0, [sp, #0x1c]          ; 023927C4 1c009de5
	mov      sl, #0                   ; 023927C8 00a0a0e3
	lsl      r0, r0, #0x10            ; 023927CC 0008a0e1
	lsr      r1, r0, #0x10            ; 023927D0 2018a0e1
	mov      r0, sl                   ; 023927D4 0a00a0e1
	mov      r7, #0xe                 ; 023927D8 0e70a0e3
	bl       Sub_02398378             ; 023927DC e51600eb
	ldrh     r0, [r6]                 ; 023927E0 b000d6e1
	cmp      r0, #0                   ; 023927E4 000050e3
	movne    r0, #1                   ; 023927E8 0100a013
	strne    r0, [sp, #0x28]          ; 023927EC 28008d15
	bl       #0x33b7854               ; 023927F0 179440eb
	strh     r7, [r0]                 ; 023927F4 b070c0e1
	strh     sl, [r0, #2]             ; 023927F8 b2a0c0e1
	mov      r1, #0xb                 ; 023927FC 0b10a0e3
	strh     r1, [r0, #4]             ; 02392800 b410c0e1
	str      r6, [r0, #8]             ; 02392804 086080e5
	bl       #0x33b7808               ; 02392808 fe9340eb
	ldrh     r0, [r8, #0x70]          ; 0239280C b007d8e1
	eor      r0, r0, #1               ; 02392810 010020e2
	strh     r0, [r8, #0x70]          ; 02392814 b007c8e1
	bl       #0x33ae3cc               ; 02392818 eb6e40eb
	ldr      r1, [sp, #0x28]          ; 0239281C 28109de5
	cmp      r1, #0                   ; 02392820 000051e3
	ldrsheq  r1, [r8, #0x62]          ; 02392824 f216d801
	subeq    r1, r1, #1               ; 02392828 01104102
	strheq   r1, [r8, #0x62]          ; 0239282C b216c801
	ldrsh    r1, [r8, #0x64]          ; 02392830 f416d8e1
	cmp      r1, #0                   ; 02392834 000051e3
	subgt    r1, r1, #1               ; 02392838 011041c2
	strhgt   r1, [r8, #0x64]          ; 0239283C b416c8c1
	ldrsh    r1, [r8, #0x62]          ; 02392840 f216d8e1
	cmp      r1, #0                   ; 02392844 000051e3
	ldrshgt  r1, [r8, #0x64]          ; 02392848 f416d8c1
	cmpgt    r1, #0                   ; 0239284C 000051c3
	movgt    r6, #1                   ; 02392850 0160a0c3
	movle    r6, #0                   ; 02392854 0060a0d3
	bl       #0x33ae3e0               ; 02392858 e06e40eb
	cmp      r6, #0                   ; 0239285C 000056e3
	beq      .loc_02392BDC            ; 02392860 dd00000a
	ldr      r0, [sp, #0x28]          ; 02392864 28009de5
	cmp      r0, #1                   ; 02392868 010050e3
	ldrheq   r6, [sb, #0x10]          ; 0239286C b061d901
	ldrh     r0, [r8, #0x44]          ; 02392870 b404d8e1
	ldrne    r6, [pc, #0x26c]         ; 02392874 6c629f15
	cmp      r0, #0                   ; 02392878 000050e3
	beq      .loc_023928A8            ; 0239287C 0900000a
	ldr      r7, [pc, #0x264]         ; 02392880 64729fe5
	mov      r0, r7                   ; 02392884 0700a0e1
	bl       #0x33adcc8               ; 02392888 0e6d40eb
	str      r6, [sp]                 ; 0239288C 00608de5
	mov      r0, r7                   ; 02392890 0700a0e1
	ldr      r1, [r8, #0x48]          ; 02392894 481098e5
	ldr      r2, [r8, #0x4c]          ; 02392898 4c2098e5
	ldr      r3, [pc, #0x24c]         ; 0239289C 4c329fe5
.loc_023928A0:
	bl       #0x33adbe4               ; 023928A0 cf6c40eb
	b        .loc_02392BDC            ; 023928A4 cc0000ea
.loc_023928A8:
	mov      r0, r6                   ; 023928A8 0600a0e1
	bl       Sub_02392CF4             ; 023928AC 100100eb
	b        .loc_02392BDC            ; 023928B0 c90000ea
.loc_023928B4:
	ldr      r0, [r8, #0xc]           ; 023928B4 0c0098e5
	mov      fp, #0                   ; 023928B8 00b0a0e3
	cmp      r0, #0                   ; 023928BC 000050e3
	beq      .loc_02392BDC            ; 023928C0 c500000a
	ldrh     r0, [sb, #0xe]           ; 023928C4 be00d9e1
	cmp      r0, #0                   ; 023928C8 000050e3
	bne      .loc_02392914            ; 023928CC 1000001a
	; HW: WiFi hardware
	ldr      r1, [pc, #0x21c]         ; 023928D0 1c129fe5
	mov      r7, #1                   ; 023928D4 0170a0e3
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 023928D8 b000d1e1
	; HW: WiFi hardware
	ldrh     r3, [r1, #2]             ; 023928DC b230d1e1
	; HW: WiFi hardware
	ldrh     r2, [r1]                 ; 023928E0 b020d1e1
	cmp      r0, r2                   ; 023928E4 020050e1
	; HW: WiFi hardware
	ldrhhi   r3, [r1, #2]             ; 023928E8 b230d181
	asr      r0, r2, #4               ; 023928EC 4202a0e1
	orr      r0, r0, r3, lsl #12      ; 023928F0 030680e1
	ldrh     r1, [r8, #0x82]          ; 023928F4 b218d8e1
	lsl      r0, r0, #0x10            ; 023928F8 0008a0e1
	rsb      r0, r1, r0, lsr #16      ; 023928FC 200861e0
	lsl      r0, r0, #0x10            ; 02392900 0008a0e1
	asr      r0, r0, #0x10            ; 02392904 4008a0e1
	cmp      r0, #0                   ; 02392908 000050e3
	ble      .loc_02392BDC            ; 0239290C b20000da
	b        .loc_02392918            ; 02392910 000000ea
.loc_02392914:
	mov      r7, fp                   ; 02392914 0b70a0e1
.loc_02392918:
	bl       #0x33ae3cc               ; 02392918 ab6e40eb
	ldrh     r1, [r8, #0x84]          ; 0239291C b418d8e1
	mov      r6, r0                   ; 02392920 0060a0e1
	cmp      r1, #0                   ; 02392924 000051e3
	bne      .loc_02392930            ; 02392928 0000001a
	b        .loc_02391DD0            ; 0239292C 27fdffea
.loc_02392930:
	ldr      r0, [pc, #0x1a0]         ; 02392930 a0019fe5
	strh     r5, [r8, #0x84]          ; 02392934 b458c8e1
	ldrh     sl, [r8, #0x90]          ; 02392938 b0a9d8e1
	bl       #0x33adcc8               ; 0239293C e16c40eb
	mov      r0, r6                   ; 02392940 0600a0e1
	bl       #0x33ae3e0               ; 02392944 a56e40eb
	ldrh     r3, [r8, #0x8c]          ; 02392948 bc38d8e1
	mov      r2, #1                   ; 0239294C 0120a0e3
	cmp      r3, #0                   ; 02392950 000053e3
	beq      .loc_02392978            ; 02392954 0700000a
	cmp      r7, #0                   ; 02392958 000057e3
	bne      .loc_02392974            ; 0239295C 0400001a
	ldrh     r1, [sb, #0x3e]          ; 02392960 be13d9e1
	add      r0, r8, #0x100           ; 02392964 010c88e2
	ldrh     r0, [r0, #0x88]          ; 02392968 b808d0e1
	tst      r1, r2, lsl r0           ; 0239296C 120011e1
	bne      .loc_02392978            ; 02392970 0000001a
.loc_02392974:
	mov      r2, #0                   ; 02392974 0020a0e3
.loc_02392978:
	cmp      r3, #0                   ; 02392978 000053e3
	strhne   r5, [r8, #0x8c]          ; 0239297C bc58c811
	ldrh     r0, [r8, #0x8e]          ; 02392980 be08d8e1
	cmp      r0, #0                   ; 02392984 000050e3
	beq      .loc_023929B0            ; 02392988 0800000a
	mov      r0, #0                   ; 0239298C 0000a0e3
	cmp      r2, #0                   ; 02392990 000052e3
	strh     r0, [r8, #0x8e]          ; 02392994 be08c8e1
	movne    r0, #1                   ; 02392998 0100a013
	lsl      r0, r0, #0x10            ; 0239299C 0008a0e1
	lsr      r1, r0, #0x10            ; 023929A0 2018a0e1
	mov      r0, r7                   ; 023929A4 0700a0e1
	bl       Sub_02398378             ; 023929A8 721600eb
	mov      fp, r0                   ; 023929AC 00b0a0e1
.loc_023929B0:
	cmp      sl, #0                   ; 023929B0 00005ae3
	beq      .loc_02392BDC            ; 023929B4 8800000a
	bl       #0x33b7854               ; 023929B8 a59340eb
	mov      r6, r0                   ; 023929BC 0060a0e1
	mov      r0, #0xe                 ; 023929C0 0e00a0e3
	strh     r0, [r6]                 ; 023929C4 b000c6e1
	cmp      r7, #0                   ; 023929C8 000057e3
	movne    r0, #9                   ; 023929CC 0900a013
	strhne   r0, [r6, #2]             ; 023929D0 b200c611
	bne      .loc_023929F4            ; 023929D4 0600001a
	add      r0, r8, #0x100           ; 023929D8 010c88e2
	ldrh     r1, [sb, #0x3e]          ; 023929DC be13d9e1
	ldrh     r0, [r0, #0x88]          ; 023929E0 b808d0e1
	tst      r1, r4, lsl r0           ; 023929E4 140011e1
	movne    r0, #0xf                 ; 023929E8 0f00a013
	strhne   r0, [r6, #2]             ; 023929EC b200c611
	strheq   r5, [r6, #2]             ; 023929F0 b250c601
.loc_023929F4:
	mov      r0, #0xd                 ; 023929F4 0d00a0e3
	strh     r0, [r6, #4]             ; 023929F8 b400c6e1
	cmp      r7, #0                   ; 023929FC 000057e3
	str      r5, [r6, #8]             ; 02392A00 085086e5
	bne      .loc_02392A50            ; 02392A04 1100001a
	ldrh     r1, [sb, #0x1c]          ; 02392A08 bc11d9e1
	add      r0, sb, #0x28            ; 02392A0C 280089e2
	strh     r1, [r6, #0xc]           ; 02392A10 bc10c6e1
	ldrh     r2, [sb, #0x1e]          ; 02392A14 be21d9e1
	add      r1, r6, #0x10            ; 02392A18 101086e2
	strh     r2, [r6, #0xe]           ; 02392A1C be20c6e1
	mov      r2, #6                   ; 02392A20 0620a0e3
	bl       #0x33ae748               ; 02392A24 476f40eb
	mov      r2, #6                   ; 02392A28 0620a0e3
	add      r0, sb, #0x2e            ; 02392A2C 2e0089e2
	add      r1, r6, #0x16            ; 02392A30 161086e2
	bl       #0x33ae748               ; 02392A34 436f40eb
	ldrh     r0, [sb, #0x3a]          ; 02392A38 ba03d9e1
	strh     r0, [r6, #0x1c]          ; 02392A3C bc01c6e1
	ldrh     r0, [sb, #0x3c]          ; 02392A40 bc03d9e1
	strh     r0, [r6, #0x1e]          ; 02392A44 be01c6e1
	ldrh     r0, [sb, #0x3e]          ; 02392A48 be03d9e1
	strh     r0, [r6, #0x20]          ; 02392A4C b002c6e1
.loc_02392A50:
	mov      r0, r6                   ; 02392A50 0600a0e1
	bl       #0x33b7808               ; 02392A54 6b9340eb
	cmp      sl, #0                   ; 02392A58 00005ae3
	beq      .loc_02392BDC            ; 02392A5C 5e00000a
	cmp      fp, #1                   ; 02392A60 01005be3
	beq      .loc_02392A74            ; 02392A64 0200000a
	ldrh     r0, [r8, #0x5e]          ; 02392A68 be05d8e1
	cmp      r0, #0                   ; 02392A6C 000050e3
	bne      .loc_02392AAC            ; 02392A70 0d00001a
.loc_02392A74:
	ldrh     r0, [r8, #0x46]          ; 02392A74 b604d8e1
	cmp      r0, #0                   ; 02392A78 000050e3
	beq      .loc_02392AA4            ; 02392A7C 0800000a
	ldr      r6, [pc, #0x64]          ; 02392A80 64609fe5
	mov      r0, r6                   ; 02392A84 0600a0e1
	bl       #0x33adcc8               ; 02392A88 8e6c40eb
	str      r5, [sp]                 ; 02392A8C 00508de5
	ldr      r1, [r8, #0x50]          ; 02392A90 501098e5
	ldr      r2, [r8, #0x54]          ; 02392A94 542098e5
	ldr      r3, [pc, #0x58]          ; 02392A98 58309fe5
	mov      r0, r6                   ; 02392A9C 0600a0e1
	b        .loc_023928A0            ; 02392AA0 7effffea
.loc_02392AA4:
	bl       Sub_02392E24             ; 02392AA4 de0000eb
	b        .loc_02392BDC            ; 02392AA8 4b0000ea
.loc_02392AAC:
	strh     r5, [r8, #0x5e]          ; 02392AAC be55c8e1
	strh     r4, [r8, #0x60]          ; 02392AB0 b046c8e1
	strh     r5, [r8, #0x88]          ; 02392AB4 b858c8e1
	b        .loc_02392BDC            ; 02392AB8 470000ea
	.word    0x027F77B4          ; 02392ABC
	.word    0x027F87B4          ; 02392AC0
	.word    0x00000182          ; 02392AC4
	.word    0x027F783C          ; 02392AC8
	.word    0x02FFFF98          ; 02392ACC
	.word    0x00008002          ; 02392AD0
	.word    0x000005E4          ; 02392AD4
	.word    0x0380A43C          ; 02392AD8
	.word    0x000082EA          ; 02392ADC
	.word    0x027E2EA4          ; 02392AE0
	.word    0x00008001          ; 02392AE4
	.word    0x0000FFFF          ; 02392AE8
	.word    0x0380A468          ; 02392AEC
	.word    0x027E2E10          ; 02392AF0
	; HW: WiFi hardware
	.word    0x048080F8          ; 02392AF4
	.word    0x027E2F48          ; 02392AF8
.loc_02392AFC:
	add      r0, r8, #0x700           ; 02392AFC 070c88e2
	ldrh     r0, [r0, #0xcc]          ; 02392B00 bc0cd0e1
	cmp      r0, #1                   ; 02392B04 010050e3
	ldrheq   r0, [sb, #0x10]          ; 02392B08 b001d901
	cmpeq    r0, #0x20                ; 02392B0C 20005003
	bne      .loc_02392B5C            ; 02392B10 1100001a
	bl       #0x33ae3cc               ; 02392B14 2c6e40eb
	mov      r6, r0                   ; 02392B18 0060a0e1
	ldr      r0, [pc, #-0x4c]         ; 02392B1C 4c001fe5
	bl       #0x33adcc8               ; 02392B20 686c40eb
	mov      r0, r6                   ; 02392B24 0600a0e1
	strh     r5, [r8, #0x84]          ; 02392B28 b458c8e1
	bl       #0x33ae3e0               ; 02392B2C 2b6e40eb
	mov      r0, r4                   ; 02392B30 0400a0e1
	mov      r1, r5                   ; 02392B34 0510a0e1
	bl       Sub_02398378             ; 02392B38 0e1600eb
	bl       #0x33b7854               ; 02392B3C 449340eb
	mov      r1, #0x80                ; 02392B40 8010a0e3
	strh     r1, [r0]                 ; 02392B44 b010c0e1
	strh     r5, [r0, #2]             ; 02392B48 b250c0e1
	mov      r1, #0x17                ; 02392B4C 1710a0e3
	strh     r1, [r0, #4]             ; 02392B50 b410c0e1
	strh     r4, [r0, #6]             ; 02392B54 b640c0e1
	b        .loc_02391C2C            ; 02392B58 33fcffea
.loc_02392B5C:
	bl       Memcpy_02391994          ; 02392B5C 8cfbffeb
	movs     r1, r0                   ; 02392B60 0010b0e1
	moveq    r0, #0                   ; 02392B64 0000a003
	beq      .loc_02392BAC            ; 02392B68 0f00000a
	mov      r0, #0x25                ; 02392B6C 2500a0e3
	str      r0, [r1]                 ; 02392B70 000081e5
	ldr      r0, [pc, #0x90]          ; 02392B74 90009fe5
	str      r0, [r1, #8]             ; 02392B78 080081e5
	ldrh     r0, [r8]                 ; 02392B7C b000d8e1
	cmp      r0, #9                   ; 02392B80 090050e3
	cmpne    r0, #7                   ; 02392B84 07005013
	ldreq    r0, [pc, #0x80]          ; 02392B88 80009f05
	streq    r0, [r1, #4]             ; 02392B8C 04008105
	beq      .loc_02392BA0            ; 02392B90 0200000a
	cmp      r0, #0xa                 ; 02392B94 0a0050e3
	cmpne    r0, #8                   ; 02392B98 08005013
	streq    r4, [r1, #4]             ; 02392B9C 04408105
.loc_02392BA0:
	ldr      r0, [pc, #-0xe0]         ; 02392BA0 e0001fe5
	mov      r2, #0                   ; 02392BA4 0020a0e3
	bl       #0x33acb00               ; 02392BA8 d46740eb
.loc_02392BAC:
	cmp      r0, #0                   ; 02392BAC 000050e3
	bne      .loc_02392BDC            ; 02392BB0 0900001a
.loc_02392BB4:
	bl       #0x33b7854               ; 02392BB4 269340eb
	mov      r1, #0x80                ; 02392BB8 8010a0e3
	strh     r1, [r0]                 ; 02392BBC b010c0e1
	mov      r1, #8                   ; 02392BC0 0810a0e3
	strh     r1, [r0, #2]             ; 02392BC4 b210c0e1
	mov      r1, #0x16                ; 02392BC8 1610a0e3
	strh     r1, [r0, #4]             ; 02392BCC b410c0e1
	mov      r1, #0x25                ; 02392BD0 2510a0e3
	strh     r1, [r0, #6]             ; 02392BD4 b610c0e1
.loc_02392BD8:
	bl       #0x33b7808               ; 02392BD8 0a9340eb
.loc_02392BDC:
	mov      r0, sb                   ; 02392BDC 0900a0e1
	bl       Sub_02392C14             ; 02392BE0 0b0000eb
	b        .loc_02391B28            ; 02392BE4 cffbffea
.loc_02392BE8:
	ldr      r0, [pc, #-0x134]        ; 02392BE8 34011fe5
	mov      r1, sb                   ; 02392BEC 0910a0e1
	add      r0, r0, #0x58            ; 02392BF0 580080e2
	mov      r2, #1                   ; 02392BF4 0120a0e3
	bl       #0x33acb00               ; 02392BF8 c06740eb
	b        .loc_02391B28            ; 02392BFC c9fbffea
.loc_02392C00:
	add      sp, sp, #0x44            ; 02392C00 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02392C04 f04fbde8
	bx       lr                       ; 02392C08 1eff2fe1
	.word    0x00008003          ; 02392C0C
	.word    0x00007FFE          ; 02392C10


Sub_02392C14::
; Leaf function (calls nothing)
; arm at 0x02392C14, 0x38 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02392C14 38402de9
	mov      r5, r0                   ; 02392C18 0050a0e1
	bl       #0x33ae3cc               ; 02392C1C ea6d40eb
	ldr      r1, [pc, #0x20]          ; 02392C20 20109fe5
	mov      r4, r0                   ; 02392C24 0040a0e1
	ldr      r0, [r1, #0x544]         ; 02392C28 440591e5
	ldr      r1, [r1, #0x548]         ; 02392C2C 481591e5
	mov      r2, r5                   ; 02392C30 0520a0e1
	bl       #0x33ad2dc               ; 02392C34 a86940eb
	mov      r0, r4                   ; 02392C38 0400a0e1
	bl       #0x33ae3e0               ; 02392C3C e76d40eb
	pop      {r3, r4, r5, lr}         ; 02392C40 3840bde8
	bx       lr                       ; 02392C44 1eff2fe1
	.word    0x027F87B4          ; 02392C48


Sub_02392C4C::
; Leaf function (calls nothing)
; arm at 0x02392C4C, 0x14 bytes
; called from 1 known site(s)
	.arm
	tst      r0, #2                   ; 02392C4C 020010e3
	asr      r0, r0, #2               ; 02392C50 4001a0e1
	addeq    r0, r0, #0x19            ; 02392C54 19008002
	and      r0, r0, #0xff            ; 02392C58 ff0000e2
	bx       lr                       ; 02392C5C 1eff2fe1


Sub_02392C60::
; General logic (not yet identified)
; arm at 0x02392C60, 0x80 bytes
; calls: Memcpy_02391994
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02392C60 10402de9
	ldr      r0, [pc, #0x6c]          ; 02392C64 6c009fe5
	ldr      r4, [r0, #0x550]         ; 02392C68 504590e5
	bl       Memcpy_02391994          ; 02392C6C 48fbffeb
	movs     r1, r0                   ; 02392C70 0010b0e1
	moveq    r0, #0                   ; 02392C74 0000a003
	beq      .loc_02392C98            ; 02392C78 0600000a
	mov      r0, #0x2d                ; 02392C7C 2d00a0e3
	str      r0, [r1]                 ; 02392C80 000081e5
	ldrh     r3, [r4, #0x68]          ; 02392C84 b836d4e1
	ldr      r0, [pc, #0x4c]          ; 02392C88 4c009fe5
	mov      r2, #0                   ; 02392C8C 0020a0e3
	str      r3, [r1, #4]             ; 02392C90 043081e5
	bl       #0x33acb00               ; 02392C94 996740eb
.loc_02392C98:
	cmp      r0, #0                   ; 02392C98 000050e3
	movne    r0, #1                   ; 02392C9C 0100a013
	strhne   r0, [r4, #0x66]          ; 02392CA0 b606c411
	bne      .loc_02392CD0            ; 02392CA4 0900001a
	bl       #0x33b7854               ; 02392CA8 e99240eb
	mov      r1, #0x80                ; 02392CAC 8010a0e3
	strh     r1, [r0]                 ; 02392CB0 b010c0e1
	mov      r1, #8                   ; 02392CB4 0810a0e3
	strh     r1, [r0, #2]             ; 02392CB8 b210c0e1
	mov      r1, #0x16                ; 02392CBC 1610a0e3
	strh     r1, [r0, #4]             ; 02392CC0 b410c0e1
	mov      r1, #0x2d                ; 02392CC4 2d10a0e3
	strh     r1, [r0, #6]             ; 02392CC8 b610c0e1
	bl       #0x33b7808               ; 02392CCC cd9240eb
.loc_02392CD0:
	pop      {r4, lr}                 ; 02392CD0 1040bde8
	bx       lr                       ; 02392CD4 1eff2fe1
	.word    0x027F87B4          ; 02392CD8
	.word    0x027F783C          ; 02392CDC


Sub_02392CE0::
; Leaf function (calls nothing)
; arm at 0x02392CE0, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #8]             ; 02392CE0 08c09fe5
	lsl      r0, r0, #0x10            ; 02392CE4 0008a0e1
	lsr      r0, r0, #0x10            ; 02392CE8 2008a0e1
	bx       ip                       ; 02392CEC 1cff2fe1
	.word    0x027E2E24          ; 02392CF0


Sub_02392CF4::
; General logic (not yet identified)
; arm at 0x02392CF4, 0x80 bytes
; calls: Memcpy_02391994
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02392CF4 38402de9
	mov      r5, r0                   ; 02392CF8 0050a0e1
	bl       Memcpy_02391994          ; 02392CFC 24fbffeb
	movs     r1, r0                   ; 02392D00 0010b0e1
	ldr      r4, [pc, #0x64]          ; 02392D04 64409fe5
	moveq    r0, #0                   ; 02392D08 0000a003
	beq      .loc_02392D28            ; 02392D0C 0500000a
	mov      r0, #0x2b                ; 02392D10 2b00a0e3
	str      r0, [r1]                 ; 02392D14 000081e5
	add      r0, r4, #0x88            ; 02392D18 880084e2
	mov      r2, #0                   ; 02392D1C 0020a0e3
	str      r5, [r1, #4]             ; 02392D20 045081e5
	bl       #0x33acb00               ; 02392D24 756740eb
.loc_02392D28:
	cmp      r0, #0                   ; 02392D28 000050e3
	bne      .loc_02392D68            ; 02392D2C 0d00001a
	add      r0, r4, #0x1000          ; 02392D30 010a84e2
	ldr      r0, [r0, #0x54c]         ; 02392D34 4c0590e5
	cmp      r0, #0                   ; 02392D38 000050e3
	beq      .loc_02392D68            ; 02392D3C 0900000a
	bl       #0x33b7854               ; 02392D40 c39240eb
	mov      r1, #0x80                ; 02392D44 8010a0e3
	strh     r1, [r0]                 ; 02392D48 b010c0e1
	mov      r1, #8                   ; 02392D4C 0810a0e3
	strh     r1, [r0, #2]             ; 02392D50 b210c0e1
	mov      r1, #0x16                ; 02392D54 1610a0e3
	strh     r1, [r0, #4]             ; 02392D58 b410c0e1
	mov      r1, #0x2b                ; 02392D5C 2b10a0e3
	strh     r1, [r0, #6]             ; 02392D60 b610c0e1
	bl       #0x33b7808               ; 02392D64 a79240eb
.loc_02392D68:
	pop      {r3, r4, r5, lr}         ; 02392D68 3840bde8
	bx       lr                       ; 02392D6C 1eff2fe1
	.word    0x027F77B4          ; 02392D70


Sub_02392D74::
; General logic (not yet identified)
; arm at 0x02392D74, 0xA4 bytes
; calls: Sub_02392C14
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02392D74 38402de9
	ldr      r1, [pc, #0x8c]          ; 02392D78 8c109fe5
	mov      r2, #0x40                ; 02392D7C 4020a0e3
	ldr      r0, [r1, #0x544]         ; 02392D80 440591e5
	ldr      r1, [r1, #0x548]         ; 02392D84 481591e5
	ldr      r4, [pc, #0x80]          ; 02392D88 80409fe5
	bl       #0x33ad1c8               ; 02392D8C 0d6940eb
	movs     r5, r0                   ; 02392D90 0050b0e1
	moveq    r0, #0                   ; 02392D94 0000a003
	beq      .loc_02392DB8            ; 02392D98 0600000a
	ldr      r0, [pc, #0x70]          ; 02392D9C 70009fe5
	mov      r1, r5                   ; 02392DA0 0510a0e1
	strh     r0, [r5, #0xc]           ; 02392DA4 bc00c5e1
	mov      r2, #0                   ; 02392DA8 0020a0e3
	add      r0, r4, #0x28            ; 02392DAC 280084e2
	strh     r2, [r5, #0xe]           ; 02392DB0 be20c5e1
	bl       #0x33acb00               ; 02392DB4 516740eb
.loc_02392DB8:
	cmp      r0, #0                   ; 02392DB8 000050e3
	bne      .loc_02392E04            ; 02392DBC 1000001a
	cmp      r5, #0                   ; 02392DC0 000055e3
	beq      .loc_02392DD0            ; 02392DC4 0100000a
	mov      r0, r5                   ; 02392DC8 0500a0e1
	bl       Sub_02392C14             ; 02392DCC 90ffffeb
.loc_02392DD0:
	add      r0, r4, #0x1000          ; 02392DD0 010a84e2
	ldr      r0, [r0, #0x54c]         ; 02392DD4 4c0590e5
	cmp      r0, #0                   ; 02392DD8 000050e3
	beq      .loc_02392E04            ; 02392DDC 0800000a
	bl       #0x33b7854               ; 02392DE0 9b9240eb
	mov      r2, #0x80                ; 02392DE4 8020a0e3
	strh     r2, [r0]                 ; 02392DE8 b020c0e1
	mov      r1, #8                   ; 02392DEC 0810a0e3
	strh     r1, [r0, #2]             ; 02392DF0 b210c0e1
	mov      r1, #0x16                ; 02392DF4 1610a0e3
	strh     r1, [r0, #4]             ; 02392DF8 b410c0e1
	strh     r2, [r0, #6]             ; 02392DFC b620c0e1
	bl       #0x33b7808               ; 02392E00 809240eb
.loc_02392E04:
	pop      {r3, r4, r5, lr}         ; 02392E04 3840bde8
	bx       lr                       ; 02392E08 1eff2fe1
	.word    0x027F87B4          ; 02392E0C
	.word    0x027F77B4          ; 02392E10
	.word    0x00000185          ; 02392E14


Thunk_02392E18::
; Thunk/veneer: forwards control to another routine
; arm at 0x02392E18, 0xC bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc]                 ; 02392E18 00c09fe5
	bx       ip                       ; 02392E1C 1cff2fe1
	.word    0x027E2F54          ; 02392E20


Sub_02392E24::
; General logic (not yet identified)
; arm at 0x02392E24, 0x90 bytes
; calls: Memcpy_02391994
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02392E24 10402de9
	bl       Memcpy_02391994          ; 02392E28 d9faffeb
	ldr      r2, [pc, #0x78]          ; 02392E2C 78209fe5
	movs     r1, r0                   ; 02392E30 0010b0e1
	ldr      r0, [r2, #0x550]         ; 02392E34 500592e5
	mov      r2, #0                   ; 02392E38 0020a0e3
	strh     r2, [r0, #0x5e]          ; 02392E3C be25c0e1
	strh     r2, [r0, #0x60]          ; 02392E40 b026c0e1
	ldr      r4, [pc, #0x64]          ; 02392E44 64409fe5
	strh     r2, [r0, #0x88]          ; 02392E48 b828c0e1
	beq      .loc_02392E64            ; 02392E4C 0400000a
	mov      r3, #0x2c                ; 02392E50 2c30a0e3
	add      r0, r4, #0x88            ; 02392E54 880084e2
	str      r3, [r1]                 ; 02392E58 003081e5
	bl       #0x33acb00               ; 02392E5C 276740eb
	mov      r2, r0                   ; 02392E60 0020a0e1
.loc_02392E64:
	cmp      r2, #0                   ; 02392E64 000052e3
	bne      .loc_02392EA4            ; 02392E68 0d00001a
	add      r0, r4, #0x1000          ; 02392E6C 010a84e2
	ldr      r0, [r0, #0x54c]         ; 02392E70 4c0590e5
	cmp      r0, #0                   ; 02392E74 000050e3
	beq      .loc_02392EA4            ; 02392E78 0900000a
	bl       #0x33b7854               ; 02392E7C 749240eb
	mov      r1, #0x80                ; 02392E80 8010a0e3
	strh     r1, [r0]                 ; 02392E84 b010c0e1
	mov      r1, #8                   ; 02392E88 0810a0e3
	strh     r1, [r0, #2]             ; 02392E8C b210c0e1
	mov      r1, #0x16                ; 02392E90 1610a0e3
	strh     r1, [r0, #4]             ; 02392E94 b410c0e1
	mov      r1, #0x2c                ; 02392E98 2c10a0e3
	strh     r1, [r0, #6]             ; 02392E9C b610c0e1
	bl       #0x33b7808               ; 02392EA0 589240eb
.loc_02392EA4:
	pop      {r4, lr}                 ; 02392EA4 1040bde8
	bx       lr                       ; 02392EA8 1eff2fe1
	.word    0x027F87B4          ; 02392EAC
	.word    0x027F77B4          ; 02392EB0


Sub_02392EB4::
; Leaf function (calls nothing)
; arm at 0x02392EB4, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02392EB4 08402de9
	ldr      r0, [pc, #0x10]          ; 02392EB8 10009fe5
	bl       #0x33adab4               ; 02392EBC fc6a40eb
	ldr      r0, [pc, #0xc]           ; 02392EC0 0c009fe5
	bl       #0x33adab4               ; 02392EC4 fa6a40eb
	pop      {r3, lr}                 ; 02392EC8 0840bde8
	bx       lr                       ; 02392ECC 1eff2fe1
	.word    0x0380A468          ; 02392ED0
	.word    0x0380A43C          ; 02392ED4


Sub_02392ED8::
; Leaf function (calls nothing)
; arm at 0x02392ED8, 0x74 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02392ED8 f84f2de9
	ldr      r0, [pc, #0x84]          ; 02392EDC 84009fe5
	ldr      r8, [pc, #0x84]          ; 02392EE0 84809fe5
	ldr      sb, [r0, #0x550]         ; 02392EE4 509590e5
	ldr      r6, [pc, #0x80]          ; 02392EE8 80609fe5
	ldr      r4, [pc, #0x80]          ; 02392EEC 80409fe5
	add      fp, sp, #0               ; 02392EF0 00b08de2
	mov      r7, #1                   ; 02392EF4 0170a0e3
	mov      r5, #0                   ; 02392EF8 0050a0e3
.loc_02392EFC:
	mov      r1, fp                   ; 02392EFC 0b10a0e1
	mov      r2, #1                   ; 02392F00 0120a0e3
	add      r0, r8, #0x88            ; 02392F04 880088e2
	bl       #0x33acb8c               ; 02392F08 1f6740eb
	ldr      r0, [sp]                 ; 02392F0C 00009de5
	cmp      r0, #0                   ; 02392F10 000050e3
	bne      .loc_02392F20            ; 02392F14 0100001a
	bl       #0x33ac59c               ; 02392F18 9f6540eb
	b        .loc_02392F60            ; 02392F1C 0f0000ea
.loc_02392F20:
	ldrh     sl, [r0]                 ; 02392F20 b0a0d0e1
	tst      sl, #0x8000              ; 02392F24 02091ae3
	andne    sl, sl, r4               ; 02392F28 04a00a10
	cmp      sl, #0x2e                ; 02392F2C 2e005ae3
	bhs      .loc_02392F50            ; 02392F30 0600002a
	str      r7, [sb, #4]             ; 02392F34 047089e5
	strh     sl, [sb, #2]             ; 02392F38 b2a0c9e1
	ldr      r0, [sp]                 ; 02392F3C 00009de5
	ldr      r1, [r6, sl, lsl #2]     ; 02392F40 0a1196e7
	mov      lr, pc                   ; 02392F44 0fe0a0e1
	bx       r1                       ; 02392F48 11ff2fe1


Sub_02392F4C::
; Leaf function (calls nothing)
; arm at 0x02392F4C, 0x2C bytes
; called from 0 known site(s)
	.arm
	str      r5, [sb, #4]             ; 02392F4C 045089e5
.loc_02392F50:
	ldr      r0, [sp]                 ; 02392F50 00009de5
	orr      r1, sl, #0x8000          ; 02392F54 02198ae3
	strh     r1, [r0]                 ; 02392F58 b010c0e1
	b        .loc_02392EFC            ; 02392F5C e6ffffea
.loc_02392F60:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02392F60 f84fbde8
	bx       lr                       ; 02392F64 1eff2fe1
	.word    0x027F87B4          ; 02392F68
	.word    0x027F77B4          ; 02392F6C
	.word    0x027F5D84          ; 02392F70
	.word    0x00007FFF          ; 02392F74


Thunk_02392F78::
; Thunk/veneer: forwards control to another routine
; arm at 0x02392F78, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 02392F78 1eff2fe1


Sub_02392F7C::
; General logic (not yet identified)
; arm at 0x02392F7C, 0x4C bytes
; calls: Sub_02391478
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02392F7C 10402de9
	mov      r3, #0                   ; 02392F80 0030a0e3
	mov      r2, #1                   ; 02392F84 0120a0e3
	strh     r3, [r0]                 ; 02392F88 b030c0e1
	strh     r3, [r0, #2]             ; 02392F8C b230c0e1
	strh     r3, [r0, #4]             ; 02392F90 b430c0e1
	strh     r3, [r0, #6]             ; 02392F94 b630c0e1
	strh     r3, [r0, #8]             ; 02392F98 b830c0e1
	strh     r3, [r0, #0xa]           ; 02392F9C ba30c0e1
	strh     r3, [r0, #0xc]           ; 02392FA0 bc30c0e1
	strh     r2, [r0, #0xe]           ; 02392FA4 be20c0e1
	strh     r1, [r0, #0x10]          ; 02392FA8 b011c0e1
	add      r4, r0, r2, lsl #1       ; 02392FAC 824080e0
	strh     r3, [r4, #0x10]          ; 02392FB0 b031c4e1
	strh     r2, [r4, #0x12]          ; 02392FB4 b221c4e1
	bl       Sub_02391478             ; 02392FB8 2ef9ffeb
	add      r0, r4, #0x10            ; 02392FBC 100084e2
	pop      {r4, lr}                 ; 02392FC0 1040bde8
	bx       lr                       ; 02392FC4 1eff2fe1


Sub_02392FC8::
; General logic (not yet identified)
; arm at 0x02392FC8, 0x58 bytes
; calls: Sub_02391478
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 02392FC8 10402de9
	mov      lr, #0                   ; 02392FCC 00e0a0e3
	mov      ip, #1                   ; 02392FD0 01c0a0e3
	mov      r4, #3                   ; 02392FD4 0340a0e3
	strh     r4, [r0, #0xe]           ; 02392FD8 be40c0e1
	strh     lr, [r0]                 ; 02392FDC b0e0c0e1
	strh     lr, [r0, #2]             ; 02392FE0 b2e0c0e1
	strh     lr, [r0, #4]             ; 02392FE4 b4e0c0e1
	strh     lr, [r0, #6]             ; 02392FE8 b6e0c0e1
	strh     lr, [r0, #8]             ; 02392FEC b8e0c0e1
	strh     lr, [r0, #0xa]           ; 02392FF0 bae0c0e1
	strh     ip, [r0, #0xc]           ; 02392FF4 bcc0c0e1
	strh     r1, [r0, #0x10]          ; 02392FF8 b011c0e1
	strh     r2, [r0, #0x12]          ; 02392FFC b221c0e1
	strh     r3, [r0, #0x14]          ; 02393000 b431c0e1
	add      r4, r0, r4, lsl #1       ; 02393004 844080e0
	strh     ip, [r4, #0x10]          ; 02393008 b0c1c4e1
	strh     ip, [r4, #0x12]          ; 0239300C b2c1c4e1
	bl       Sub_02391478             ; 02393010 18f9ffeb
	add      r0, r4, #0x10            ; 02393014 100084e2
	pop      {r4, lr}                 ; 02393018 1040bde8
	bx       lr                       ; 0239301C 1eff2fe1


Sub_02393020::
; General logic (not yet identified)
; arm at 0x02393020, 0xB4 bytes
; calls: Sub_02391478
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02393020 f8402de9
	mov      r5, r0                   ; 02393024 0050a0e1
	mov      r6, #0                   ; 02393028 0060a0e3
	mov      r4, r1                   ; 0239302C 0140a0e1
	mov      r0, r2                   ; 02393030 0200a0e1
	mov      lr, #2                   ; 02393034 02e0a0e3
	mov      ip, #0x1f                ; 02393038 1fc0a0e3
	add      r1, r5, #0x10            ; 0239303C 101085e2
	mov      r2, #6                   ; 02393040 0620a0e3
	mov      r7, r3                   ; 02393044 0370a0e1
	strh     r6, [r5]                 ; 02393048 b060c5e1
	strh     r6, [r5, #2]             ; 0239304C b260c5e1
	strh     r6, [r5, #4]             ; 02393050 b460c5e1
	strh     r6, [r5, #6]             ; 02393054 b660c5e1
	strh     r6, [r5, #8]             ; 02393058 b860c5e1
	strh     r6, [r5, #0xa]           ; 0239305C ba60c5e1
	strh     lr, [r5, #0xc]           ; 02393060 bce0c5e1
	strh     ip, [r5, #0xe]           ; 02393064 bec0c5e1
	bl       #0x33ae620               ; 02393068 6c6d40eb
	ldr      r0, [sp, #0x18]          ; 0239306C 18009de5
	add      r1, r5, #0x18            ; 02393070 181085e2
	mov      r2, #0x20                ; 02393074 2020a0e3
	strh     r7, [r5, #0x16]          ; 02393078 b671c5e1
	bl       #0x33ae620               ; 0239307C 676d40eb
	ldrh     r1, [sp, #0x1c]          ; 02393080 bc11dde1
	ldr      r0, [sp, #0x20]          ; 02393084 20009de5
	strh     r1, [r5, #0x38]          ; 02393088 b813c5e1
	add      r1, r5, #0x3a            ; 0239308C 3a1085e2
	mov      r2, #0x10                ; 02393090 1020a0e3
	bl       #0x33ae620               ; 02393094 616d40eb
	ldrh     r0, [sp, #0x24]          ; 02393098 b402dde1
	strh     r6, [r5, #0x4c]          ; 0239309C bc64c5e1
	ldrh     r2, [r5, #0xe]           ; 023930A0 be20d5e1
	strh     r0, [r5, #0x4a]          ; 023930A4 ba04c5e1
	lsr      r0, r4, #1               ; 023930A8 a400a0e1
	ldrh     r1, [r5, #0xc]           ; 023930AC bc10d5e1
	add      r4, r5, r2, lsl #1       ; 023930B0 824085e0
	strh     r1, [r4, #0x10]          ; 023930B4 b011c4e1
	sub      r1, r0, #0x2c            ; 023930B8 2c1040e2
	mov      r0, r5                   ; 023930BC 0500a0e1
	strh     r1, [r4, #0x12]          ; 023930C0 b211c4e1
	bl       Sub_02391478             ; 023930C4 ebf8ffeb
	add      r0, r4, #0x10            ; 023930C8 100084e2
	pop      {r3, r4, r5, r6, r7, lr} ; 023930CC f840bde8
	bx       lr                       ; 023930D0 1eff2fe1


Sub_023930D4::
; General logic (not yet identified)
; arm at 0x023930D4, 0x78 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023930D4 38402de9
	mov      r4, r0                   ; 023930D8 0040a0e1
	mov      r3, #0x22                ; 023930DC 2230a0e3
	mov      ip, #0                   ; 023930E0 00c0a0e3
	mov      r5, #3                   ; 023930E4 0350a0e3
	mov      r0, r2                   ; 023930E8 0200a0e1
	strh     r1, [r4, #0x10]          ; 023930EC b011c4e1
	strh     r3, [r4, #0xe]           ; 023930F0 be30c4e1
	strh     r5, [r4, #0xc]           ; 023930F4 bc50c4e1
	add      r1, r4, #0x14            ; 023930F8 141084e2
	mov      r2, #0x44                ; 023930FC 4420a0e3
	strh     ip, [r4]                 ; 02393100 b0c0c4e1
	strh     ip, [r4, #2]             ; 02393104 b2c0c4e1
	strh     ip, [r4, #4]             ; 02393108 b4c0c4e1
	strh     ip, [r4, #6]             ; 0239310C b6c0c4e1
	strh     ip, [r4, #8]             ; 02393110 b8c0c4e1
	strh     ip, [r4, #0xa]           ; 02393114 bac0c4e1
	strh     ip, [r4, #0x12]          ; 02393118 b2c1c4e1
	bl       #0x33ae620               ; 0239311C 3f6d40eb
	ldrh     r1, [r4, #0xe]           ; 02393120 be10d4e1
	ldrh     r0, [r4, #0xc]           ; 02393124 bc00d4e1
	add      r5, r4, r1, lsl #1       ; 02393128 815084e0
	strh     r0, [r5, #0x10]          ; 0239312C b001c5e1
	mov      r1, #5                   ; 02393130 0510a0e3
	mov      r0, r4                   ; 02393134 0400a0e1
	strh     r1, [r5, #0x12]          ; 02393138 b211c5e1
	bl       Sub_02391478             ; 0239313C cdf8ffeb
	add      r0, r5, #0x10            ; 02393140 100085e2
	pop      {r3, r4, r5, lr}         ; 02393144 3840bde8
	bx       lr                       ; 02393148 1eff2fe1


Sub_0239314C::
; General logic (not yet identified)
; arm at 0x0239314C, 0x80 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239314C f8402de9
	mov      r5, r0                   ; 02393150 0050a0e1
	mov      r4, #5                   ; 02393154 0540a0e3
	mov      lr, #0                   ; 02393158 00e0a0e3
	mov      ip, #4                   ; 0239315C 04c0a0e3
	mov      r0, r1                   ; 02393160 0100a0e1
	strh     r4, [r5, #0xe]           ; 02393164 be40c5e1
	mov      r6, #6                   ; 02393168 0660a0e3
	mov      r4, r2                   ; 0239316C 0240a0e1
	mov      r2, r6                   ; 02393170 0620a0e1
	strh     ip, [r5, #0xc]           ; 02393174 bcc0c5e1
	add      r1, r5, #0x10            ; 02393178 101085e2
	mov      r7, r3                   ; 0239317C 0370a0e1
	strh     lr, [r5]                 ; 02393180 b0e0c5e1
	strh     lr, [r5, #2]             ; 02393184 b2e0c5e1
	strh     lr, [r5, #4]             ; 02393188 b4e0c5e1
	strh     lr, [r5, #6]             ; 0239318C b6e0c5e1
	strh     lr, [r5, #8]             ; 02393190 b8e0c5e1
	strh     lr, [r5, #0xa]           ; 02393194 bae0c5e1
	bl       #0x33ae620               ; 02393198 206d40eb
	ldrh     r1, [r5, #0xe]           ; 0239319C be10d5e1
	ldrh     r0, [r5, #0xc]           ; 023931A0 bc00d5e1
	strh     r4, [r5, #0x16]          ; 023931A4 b641c5e1
	strh     r7, [r5, #0x18]          ; 023931A8 b871c5e1
	add      r4, r5, r1, lsl #1       ; 023931AC 814085e0
	strh     r0, [r4, #0x10]          ; 023931B0 b001c4e1
	mov      r0, r5                   ; 023931B4 0500a0e1
	strh     r6, [r4, #0x12]          ; 023931B8 b261c4e1
	bl       Sub_02391478             ; 023931BC adf8ffeb
	add      r0, r4, #0x10            ; 023931C0 100084e2
	pop      {r3, r4, r5, r6, r7, lr} ; 023931C4 f840bde8
	bx       lr                       ; 023931C8 1eff2fe1


Sub_023931CC::
; General logic (not yet identified)
; arm at 0x023931CC, 0x74 bytes
; calls: Sub_02391478
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 023931CC f8402de9
	mov      r4, r0                   ; 023931D0 0040a0e1
	mov      r6, #4                   ; 023931D4 0460a0e3
	mov      r5, #0                   ; 023931D8 0050a0e3
	mov      r3, #5                   ; 023931DC 0530a0e3
	mov      r7, r2                   ; 023931E0 0270a0e1
	mov      r0, r1                   ; 023931E4 0100a0e1
	strh     r6, [r4, #0xe]           ; 023931E8 be60c4e1
	strh     r3, [r4, #0xc]           ; 023931EC bc30c4e1
	add      r1, r4, #0x10            ; 023931F0 101084e2
	mov      r2, #6                   ; 023931F4 0620a0e3
	strh     r5, [r4]                 ; 023931F8 b050c4e1
	strh     r5, [r4, #2]             ; 023931FC b250c4e1
	strh     r5, [r4, #4]             ; 02393200 b450c4e1
	strh     r5, [r4, #6]             ; 02393204 b650c4e1
	strh     r5, [r4, #8]             ; 02393208 b850c4e1
	strh     r5, [r4, #0xa]           ; 0239320C ba50c4e1
	bl       #0x33ae620               ; 02393210 026d40eb
	ldrh     r1, [r4, #0xe]           ; 02393214 be10d4e1
	ldrh     r0, [r4, #0xc]           ; 02393218 bc00d4e1
	strh     r7, [r4, #0x16]          ; 0239321C b671c4e1
	add      r5, r4, r1, lsl #1       ; 02393220 815084e0
	strh     r0, [r5, #0x10]          ; 02393224 b001c5e1
	mov      r0, r4                   ; 02393228 0400a0e1
	strh     r6, [r5, #0x12]          ; 0239322C b261c5e1
	bl       Sub_02391478             ; 02393230 90f8ffeb
	add      r0, r5, #0x10            ; 02393234 100085e2
	pop      {r3, r4, r5, r6, r7, lr} ; 02393238 f840bde8
	bx       lr                       ; 0239323C 1eff2fe1


Sub_02393240::
; General logic (not yet identified)
; arm at 0x02393240, 0x7C bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02393240 70402de9
	mov      r4, r0                   ; 02393244 0040a0e1
	mov      r5, #5                   ; 02393248 0550a0e3
	mov      ip, #0                   ; 0239324C 00c0a0e3
	mov      r6, r2                   ; 02393250 0260a0e1
	mov      r2, #6                   ; 02393254 0620a0e3
	mov      r0, r1                   ; 02393258 0100a0e1
	strh     r5, [r4, #0xe]           ; 0239325C be50c4e1
	strh     r2, [r4, #0xc]           ; 02393260 bc20c4e1
	add      r1, r4, #0x10            ; 02393264 101084e2
	mov      r5, r3                   ; 02393268 0350a0e1
	strh     ip, [r4]                 ; 0239326C b0c0c4e1
	strh     ip, [r4, #2]             ; 02393270 b2c0c4e1
	strh     ip, [r4, #4]             ; 02393274 b4c0c4e1
	strh     ip, [r4, #6]             ; 02393278 b6c0c4e1
	strh     ip, [r4, #8]             ; 0239327C b8c0c4e1
	strh     ip, [r4, #0xa]           ; 02393280 bac0c4e1
	bl       #0x33ae620               ; 02393284 e56c40eb
	ldrh     r1, [r4, #0xe]           ; 02393288 be10d4e1
	ldrh     r0, [r4, #0xc]           ; 0239328C bc00d4e1
	strh     r6, [r4, #0x16]          ; 02393290 b661c4e1
	strh     r5, [r4, #0x18]          ; 02393294 b851c4e1
	add      r5, r4, r1, lsl #1       ; 02393298 815084e0
	strh     r0, [r5, #0x10]          ; 0239329C b001c5e1
	mov      r1, #3                   ; 023932A0 0310a0e3
	mov      r0, r4                   ; 023932A4 0400a0e1
	strh     r1, [r5, #0x12]          ; 023932A8 b211c5e1
	bl       Sub_02391478             ; 023932AC 71f8ffeb
	add      r0, r5, #0x10            ; 023932B0 100085e2
	pop      {r4, r5, r6, lr}         ; 023932B4 7040bde8
	bx       lr                       ; 023932B8 1eff2fe1


Sub_023932BC::
; General logic (not yet identified)
; arm at 0x023932BC, 0xC0 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023932BC 70402de9
	ldrh     r4, [sp, #0x20]          ; 023932C0 b042dde1
	mov      r5, r0                   ; 023932C4 0050a0e1
	add      r0, r4, #1               ; 023932C8 010084e2
	add      r0, r0, r0, lsr #31      ; 023932CC a00f80e0
	asr      r4, r0, #1               ; 023932D0 c040a0e1
	mov      lr, #0                   ; 023932D4 00e0a0e3
	mov      r0, r2                   ; 023932D8 0200a0e1
	strh     r1, [r5, #0x10]          ; 023932DC b011c5e1
	add      r6, r4, #0x17            ; 023932E0 176084e2
	mov      ip, #9                   ; 023932E4 09c0a0e3
	add      r1, r5, #0x12            ; 023932E8 121085e2
	mov      r2, #0x20                ; 023932EC 2020a0e3
	mov      r4, r3                   ; 023932F0 0340a0e1
	strh     lr, [r5]                 ; 023932F4 b0e0c5e1
	strh     lr, [r5, #2]             ; 023932F8 b2e0c5e1
	strh     lr, [r5, #4]             ; 023932FC b4e0c5e1
	strh     lr, [r5, #6]             ; 02393300 b6e0c5e1
	strh     lr, [r5, #8]             ; 02393304 b8e0c5e1
	strh     lr, [r5, #0xa]           ; 02393308 bae0c5e1
	strh     ip, [r5, #0xc]           ; 0239330C bcc0c5e1
	strh     r6, [r5, #0xe]           ; 02393310 be60c5e1
	bl       #0x33ae620               ; 02393314 c16c40eb
	ldrh     r6, [sp, #0x10]          ; 02393318 b061dde1
	ldrh     lr, [sp, #0x14]          ; 0239331C b4e1dde1
	ldrh     ip, [sp, #0x18]          ; 02393320 b8c1dde1
	ldrh     r3, [sp, #0x1c]          ; 02393324 bc31dde1
	ldrh     r2, [sp, #0x20]          ; 02393328 b022dde1
	ldr      r0, [sp, #0x24]          ; 0239332C 24009de5
	strh     r4, [r5, #0x32]          ; 02393330 b243c5e1
	add      r1, r5, #0x3e            ; 02393334 3e1085e2
	strh     r6, [r5, #0x34]          ; 02393338 b463c5e1
	strh     lr, [r5, #0x36]          ; 0239333C b6e3c5e1
	strh     ip, [r5, #0x38]          ; 02393340 b8c3c5e1
	strh     r3, [r5, #0x3a]          ; 02393344 ba33c5e1
	strh     r2, [r5, #0x3c]          ; 02393348 bc23c5e1
	bl       #0x33ae620               ; 0239334C b36c40eb
	ldrh     r1, [r5, #0xe]           ; 02393350 be10d5e1
	ldrh     r0, [r5, #0xc]           ; 02393354 bc00d5e1
	add      r4, r5, r1, lsl #1       ; 02393358 814085e0
	strh     r0, [r4, #0x10]          ; 0239335C b001c4e1
	mov      r1, #1                   ; 02393360 0110a0e3
	mov      r0, r5                   ; 02393364 0500a0e1
	strh     r1, [r4, #0x12]          ; 02393368 b211c4e1
	bl       Sub_02391478             ; 0239336C 41f8ffeb
	add      r0, r4, #0x10            ; 02393370 100084e2
	pop      {r4, r5, r6, lr}         ; 02393374 7040bde8
	bx       lr                       ; 02393378 1eff2fe1


Sub_0239337C::
; General logic (not yet identified)
; arm at 0x0239337C, 0x80 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239337C 38402de9
	mov      r4, r0                   ; 02393380 0040a0e1
	mov      r5, #0xc                 ; 02393384 0c50a0e3
	mov      ip, #0xa                 ; 02393388 0ac0a0e3
	mov      lr, #0                   ; 0239338C 00e0a0e3
	strh     r1, [r4, #0x12]          ; 02393390 b211c4e1
	strh     r2, [r4, #0x14]          ; 02393394 b421c4e1
	ldr      r0, [sp, #0x10]          ; 02393398 10009de5
	strh     r5, [r4, #0xe]           ; 0239339C be50c4e1
	strh     ip, [r4, #0xc]           ; 023933A0 bcc0c4e1
	add      r1, r4, #0x18            ; 023933A4 181084e2
	mov      r2, #0x10                ; 023933A8 1020a0e3
	strh     lr, [r4]                 ; 023933AC b0e0c4e1
	strh     lr, [r4, #2]             ; 023933B0 b2e0c4e1
	strh     lr, [r4, #4]             ; 023933B4 b4e0c4e1
	strh     lr, [r4, #6]             ; 023933B8 b6e0c4e1
	strh     lr, [r4, #8]             ; 023933BC b8e0c4e1
	strh     lr, [r4, #0xa]           ; 023933C0 bae0c4e1
	strh     lr, [r4, #0x10]          ; 023933C4 b0e1c4e1
	strh     r3, [r4, #0x16]          ; 023933C8 b631c4e1
	bl       #0x33ae620               ; 023933CC 936c40eb
	ldrh     r1, [r4, #0xe]           ; 023933D0 be10d4e1
	ldrh     r0, [r4, #0xc]           ; 023933D4 bc00d4e1
	add      r5, r4, r1, lsl #1       ; 023933D8 815084e0
	strh     r0, [r5, #0x10]          ; 023933DC b001c5e1
	mov      r1, #0x12                ; 023933E0 1210a0e3
	mov      r0, r4                   ; 023933E4 0400a0e1
	strh     r1, [r5, #0x12]          ; 023933E8 b211c5e1
	bl       Sub_02391478             ; 023933EC 21f8ffeb
	add      r0, r5, #0x10            ; 023933F0 100085e2
	pop      {r3, r4, r5, lr}         ; 023933F4 3840bde8
	bx       lr                       ; 023933F8 1eff2fe1


Sub_023933FC::
; General logic (not yet identified)
; arm at 0x023933FC, 0xA8 bytes
; calls: Sub_02391478
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023933FC 70402de9
	mov      r4, r0                   ; 02393400 0040a0e1
	mov      r5, #0                   ; 02393404 0050a0e3
	mov      r6, r1                   ; 02393408 0160a0e1
	mov      r1, #0x100               ; 0239340C 011ca0e3
	mov      r0, #0x18                ; 02393410 1800a0e3
	strh     r5, [r4]                 ; 02393414 b050c4e1
	strh     r5, [r4, #2]             ; 02393418 b250c4e1
	strh     r5, [r4, #4]             ; 0239341C b450c4e1
	strh     r5, [r4, #6]             ; 02393420 b650c4e1
	strh     r5, [r4, #8]             ; 02393424 b850c4e1
	strh     r5, [r4, #0xa]           ; 02393428 ba50c4e1
	strh     r1, [r4, #0xc]           ; 0239342C bc10c4e1
	strh     r0, [r4, #0xe]           ; 02393430 be00c4e1
	mov      r0, r6                   ; 02393434 0600a0e1
	add      r1, r4, #0x10            ; 02393438 101084e2
	mov      r2, #0x30                ; 0239343C 3020a0e3
	bl       #0x33ae620               ; 02393440 766c40eb
	strh     r5, [r6, #2]             ; 02393444 b250c6e1
	strh     r5, [r6, #4]             ; 02393448 b450c6e1
	strh     r5, [r6, #8]             ; 0239344C b850c6e1
	strh     r5, [r6, #0xa]           ; 02393450 ba50c6e1
	strh     r5, [r6, #0xc]           ; 02393454 bc50c6e1
	strh     r5, [r6, #0x10]          ; 02393458 b051c6e1
	strh     r5, [r6, #0x12]          ; 0239345C b251c6e1
	strh     r5, [r6, #0x14]          ; 02393460 b451c6e1
	strh     r5, [r6, #0x16]          ; 02393464 b651c6e1
	strh     r5, [r6, #0x24]          ; 02393468 b452c6e1
	strh     r5, [r6, #0x26]          ; 0239346C b652c6e1
	strh     r5, [r6, #0x28]          ; 02393470 b852c6e1
	strh     r5, [r6, #0x2a]          ; 02393474 ba52c6e1
	ldrh     r1, [r4, #0xe]           ; 02393478 be10d4e1
	ldrh     r0, [r4, #0xc]           ; 0239347C bc00d4e1
	add      r5, r4, r1, lsl #1       ; 02393480 815084e0
	strh     r0, [r5, #0x10]          ; 02393484 b001c5e1
	mov      r1, #2                   ; 02393488 0210a0e3
	mov      r0, r4                   ; 0239348C 0400a0e1
	strh     r1, [r5, #0x12]          ; 02393490 b211c5e1
	bl       Sub_02391478             ; 02393494 f7f7ffeb
	add      r0, r5, #0x10            ; 02393498 100085e2
	pop      {r4, r5, r6, lr}         ; 0239349C 7040bde8
	bx       lr                       ; 023934A0 1eff2fe1


Sub_023934A4::
; General logic (not yet identified)
; arm at 0x023934A4, 0x64 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 023934A4 10402de9
	ldr      r4, [pc, #0x54]          ; 023934A8 54409fe5
	mov      lr, #0                   ; 023934AC 00e0a0e3
	strh     r4, [r0, #0xc]           ; 023934B0 bc40c0e1
	ldrh     ip, [r0, #0xc]           ; 023934B4 bcc0d0e1
	mov      r4, #4                   ; 023934B8 0440a0e3
	strh     r4, [r0, #0xe]           ; 023934BC be40c0e1
	strh     r1, [r0, #0x10]          ; 023934C0 b011c0e1
	strh     lr, [r0]                 ; 023934C4 b0e0c0e1
	strh     lr, [r0, #2]             ; 023934C8 b2e0c0e1
	strh     lr, [r0, #4]             ; 023934CC b4e0c0e1
	strh     lr, [r0, #6]             ; 023934D0 b6e0c0e1
	strh     lr, [r0, #8]             ; 023934D4 b8e0c0e1
	strh     lr, [r0, #0xa]           ; 023934D8 bae0c0e1
	strh     r2, [r0, #0x12]          ; 023934DC b221c0e1
	str      r3, [r0, #0x14]          ; 023934E0 143080e5
	add      r4, r0, r4, lsl #1       ; 023934E4 844080e0
	strh     ip, [r4, #0x10]          ; 023934E8 b0c1c4e1
	mov      r1, #1                   ; 023934EC 0110a0e3
	strh     r1, [r4, #0x12]          ; 023934F0 b211c4e1
	bl       Sub_02391478             ; 023934F4 dff7ffeb
	add      r0, r4, #0x10            ; 023934F8 100084e2
	pop      {r4, lr}                 ; 023934FC 1040bde8
	bx       lr                       ; 02393500 1eff2fe1
	.word    0x00000101          ; 02393504


Sub_02393508::
; General logic (not yet identified)
; arm at 0x02393508, 0x94 bytes
; calls: Sub_02391478
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02393508 f0472de9
	ldr      r4, [pc, #0x84]          ; 0239350C 84409fe5
	mov      ip, #0                   ; 02393510 00c0a0e3
	strh     r4, [r0, #0xc]           ; 02393514 bc40c0e1
	ldrh     sb, [sp, #0x20]          ; 02393518 b092dde1
	ldrh     r8, [sp, #0x24]          ; 0239351C b482dde1
	ldrh     r7, [sp, #0x28]          ; 02393520 b872dde1
	ldrh     r6, [sp, #0x2c]          ; 02393524 bc62dde1
	ldrh     r5, [sp, #0x30]          ; 02393528 b053dde1
	ldr      r4, [sp, #0x34]          ; 0239352C 34409de5
	mov      sl, #0xa                 ; 02393530 0aa0a0e3
	strh     r1, [r0, #0x10]          ; 02393534 b011c0e1
	str      r4, [r0, #0x20]          ; 02393538 204080e5
	ldrh     lr, [r0, #0xc]           ; 0239353C bce0d0e1
	strh     sl, [r0, #0xe]           ; 02393540 bea0c0e1
	strh     ip, [r0]                 ; 02393544 b0c0c0e1
	strh     ip, [r0, #2]             ; 02393548 b2c0c0e1
	strh     ip, [r0, #4]             ; 0239354C b4c0c0e1
	strh     ip, [r0, #6]             ; 02393550 b6c0c0e1
	strh     ip, [r0, #8]             ; 02393554 b8c0c0e1
	strh     ip, [r0, #0xa]           ; 02393558 bac0c0e1
	strh     r2, [r0, #0x12]          ; 0239355C b221c0e1
	strh     r3, [r0, #0x14]          ; 02393560 b431c0e1
	strh     sb, [r0, #0x16]          ; 02393564 b691c0e1
	strh     r8, [r0, #0x18]          ; 02393568 b881c0e1
	strh     r7, [r0, #0x1a]          ; 0239356C ba71c0e1
	strh     r6, [r0, #0x1c]          ; 02393570 bc61c0e1
	strh     r5, [r0, #0x1e]          ; 02393574 be51c0e1
	add      r4, r0, sl, lsl #1       ; 02393578 8a4080e0
	strh     lr, [r4, #0x10]          ; 0239357C b0e1c4e1
	mov      r1, #1                   ; 02393580 0110a0e3
	strh     r1, [r4, #0x12]          ; 02393584 b211c4e1
	bl       Sub_02391478             ; 02393588 baf7ffeb
	add      r0, r4, #0x10            ; 0239358C 100084e2
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 02393590 f047bde8
	bx       lr                       ; 02393594 1eff2fe1
	.word    0x00000102          ; 02393598


Sub_0239359C::
; General logic (not yet identified)
; arm at 0x0239359C, 0x54 bytes
; calls: Sub_02391478
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0239359C 10402de9
	mov      r2, #0x104               ; 023935A0 412fa0e3
	strh     r2, [r0, #0xc]           ; 023935A4 bc20c0e1
	mov      r4, #0                   ; 023935A8 0040a0e3
	mov      r3, #1                   ; 023935AC 0130a0e3
	ldrh     r2, [r0, #0xc]           ; 023935B0 bc20d0e1
	strh     r4, [r0]                 ; 023935B4 b040c0e1
	strh     r4, [r0, #2]             ; 023935B8 b240c0e1
	strh     r4, [r0, #4]             ; 023935BC b440c0e1
	strh     r4, [r0, #6]             ; 023935C0 b640c0e1
	strh     r4, [r0, #8]             ; 023935C4 b840c0e1
	strh     r4, [r0, #0xa]           ; 023935C8 ba40c0e1
	strh     r3, [r0, #0xe]           ; 023935CC be30c0e1
	strh     r1, [r0, #0x10]          ; 023935D0 b011c0e1
	add      r4, r0, r3, lsl #1       ; 023935D4 834080e0
	strh     r2, [r4, #0x10]          ; 023935D8 b021c4e1
	strh     r3, [r4, #0x12]          ; 023935DC b231c4e1
	bl       Sub_02391478             ; 023935E0 a4f7ffeb
	add      r0, r4, #0x10            ; 023935E4 100084e2
	pop      {r4, lr}                 ; 023935E8 1040bde8
	bx       lr                       ; 023935EC 1eff2fe1


Sub_023935F0::
; General logic (not yet identified)
; arm at 0x023935F0, 0x54 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 023935F0 10402de9
	mov      r1, #0x200               ; 023935F4 021ca0e3
	strh     r1, [r0, #0xc]           ; 023935F8 bc10c0e1
	mov      r3, #0                   ; 023935FC 0030a0e3
	mov      r2, #0x48                ; 02393600 4820a0e3
	ldrh     r1, [r0, #0xc]           ; 02393604 bc10d0e1
	strh     r3, [r0]                 ; 02393608 b030c0e1
	strh     r3, [r0, #2]             ; 0239360C b230c0e1
	strh     r3, [r0, #4]             ; 02393610 b430c0e1
	strh     r3, [r0, #6]             ; 02393614 b630c0e1
	strh     r3, [r0, #8]             ; 02393618 b830c0e1
	strh     r3, [r0, #0xa]           ; 0239361C ba30c0e1
	strh     r2, [r0, #0xe]           ; 02393620 be20c0e1
	add      r4, r0, r2, lsl #1       ; 02393624 824080e0
	strh     r1, [r4, #0x10]          ; 02393628 b011c4e1
	mov      r1, #1                   ; 0239362C 0110a0e3
	strh     r1, [r4, #0x12]          ; 02393630 b211c4e1
	bl       Sub_02391478             ; 02393634 8ff7ffeb
	add      r0, r4, #0x10            ; 02393638 100084e2
	pop      {r4, lr}                 ; 0239363C 1040bde8
	bx       lr                       ; 02393640 1eff2fe1


Sub_02393644::
; General logic (not yet identified)
; arm at 0x02393644, 0x58 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02393644 10402de9
	ldr      r2, [pc, #0x48]          ; 02393648 48209fe5
	mov      r4, #0                   ; 0239364C 0040a0e3
	strh     r2, [r0, #0xc]           ; 02393650 bc20c0e1
	mov      r3, #1                   ; 02393654 0130a0e3
	ldrh     r2, [r0, #0xc]           ; 02393658 bc20d0e1
	strh     r4, [r0]                 ; 0239365C b040c0e1
	strh     r4, [r0, #2]             ; 02393660 b240c0e1
	strh     r4, [r0, #4]             ; 02393664 b440c0e1
	strh     r4, [r0, #6]             ; 02393668 b640c0e1
	strh     r4, [r0, #8]             ; 0239366C b840c0e1
	strh     r4, [r0, #0xa]           ; 02393670 ba40c0e1
	strh     r3, [r0, #0xe]           ; 02393674 be30c0e1
	strh     r1, [r0, #0x10]          ; 02393678 b011c0e1
	add      r4, r0, r3, lsl #1       ; 0239367C 834080e0
	strh     r2, [r4, #0x10]          ; 02393680 b021c4e1
	strh     r3, [r4, #0x12]          ; 02393684 b231c4e1
	bl       Sub_02391478             ; 02393688 7af7ffeb
	add      r0, r4, #0x10            ; 0239368C 100084e2
	pop      {r4, lr}                 ; 02393690 1040bde8
	bx       lr                       ; 02393694 1eff2fe1
	.word    0x00000207          ; 02393698


Sub_0239369C::
; General logic (not yet identified)
; arm at 0x0239369C, 0x58 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0239369C 10402de9
	ldr      r2, [pc, #0x48]          ; 023936A0 48209fe5
	mov      r4, #0                   ; 023936A4 0040a0e3
	strh     r2, [r0, #0xc]           ; 023936A8 bc20c0e1
	mov      r3, #1                   ; 023936AC 0130a0e3
	ldrh     r2, [r0, #0xc]           ; 023936B0 bc20d0e1
	strh     r4, [r0]                 ; 023936B4 b040c0e1
	strh     r4, [r0, #2]             ; 023936B8 b240c0e1
	strh     r4, [r0, #4]             ; 023936BC b440c0e1
	strh     r4, [r0, #6]             ; 023936C0 b640c0e1
	strh     r4, [r0, #8]             ; 023936C4 b840c0e1
	strh     r4, [r0, #0xa]           ; 023936C8 ba40c0e1
	strh     r3, [r0, #0xe]           ; 023936CC be30c0e1
	strh     r1, [r0, #0x10]          ; 023936D0 b011c0e1
	add      r4, r0, r3, lsl #1       ; 023936D4 834080e0
	strh     r2, [r4, #0x10]          ; 023936D8 b021c4e1
	strh     r3, [r4, #0x12]          ; 023936DC b231c4e1
	bl       Sub_02391478             ; 023936E0 64f7ffeb
	add      r0, r4, #0x10            ; 023936E4 100084e2
	pop      {r4, lr}                 ; 023936E8 1040bde8
	bx       lr                       ; 023936EC 1eff2fe1
	.word    0x0000020B          ; 023936F0


Sub_023936F4::
; General logic (not yet identified)
; arm at 0x023936F4, 0x74 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023936F4 38402de9
	ldr      r3, [pc, #0x64]          ; 023936F8 64309fe5
	mov      r4, r0                   ; 023936FC 0040a0e1
	mov      r5, #0                   ; 02393700 0050a0e3
	mov      r2, #0x10                ; 02393704 1020a0e3
	mov      r0, r1                   ; 02393708 0100a0e1
	strh     r2, [r4, #0xe]           ; 0239370C be20c4e1
	strh     r3, [r4, #0xc]           ; 02393710 bc30c4e1
	add      r1, r4, #0x10            ; 02393714 101084e2
	mov      r2, #0x20                ; 02393718 2020a0e3
	strh     r5, [r4]                 ; 0239371C b050c4e1
	strh     r5, [r4, #2]             ; 02393720 b250c4e1
	strh     r5, [r4, #4]             ; 02393724 b450c4e1
	strh     r5, [r4, #6]             ; 02393728 b650c4e1
	strh     r5, [r4, #8]             ; 0239372C b850c4e1
	strh     r5, [r4, #0xa]           ; 02393730 ba50c4e1
	bl       #0x33ae620               ; 02393734 b96b40eb
	ldrh     r1, [r4, #0xe]           ; 02393738 be10d4e1
	ldrh     r0, [r4, #0xc]           ; 0239373C bc00d4e1
	add      r5, r4, r1, lsl #1       ; 02393740 815084e0
	strh     r0, [r5, #0x10]          ; 02393744 b001c5e1
	mov      r1, #1                   ; 02393748 0110a0e3
	mov      r0, r4                   ; 0239374C 0400a0e1
	strh     r1, [r5, #0x12]          ; 02393750 b211c5e1
	bl       Sub_02391478             ; 02393754 47f7ffeb
	add      r0, r5, #0x10            ; 02393758 100085e2
	pop      {r3, r4, r5, lr}         ; 0239375C 3840bde8
	bx       lr                       ; 02393760 1eff2fe1
	.word    0x0000020D          ; 02393764


Sub_02393768::
; General logic (not yet identified)
; arm at 0x02393768, 0x58 bytes
; calls: Sub_02391478
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02393768 10402de9
	ldr      r2, [pc, #0x48]          ; 0239376C 48209fe5
	mov      r4, #0                   ; 02393770 0040a0e3
	strh     r2, [r0, #0xc]           ; 02393774 bc20c0e1
	mov      r3, #1                   ; 02393778 0130a0e3
	ldrh     r2, [r0, #0xc]           ; 0239377C bc20d0e1
	strh     r4, [r0]                 ; 02393780 b040c0e1
	strh     r4, [r0, #2]             ; 02393784 b240c0e1
	strh     r4, [r0, #4]             ; 02393788 b440c0e1
	strh     r4, [r0, #6]             ; 0239378C b640c0e1
	strh     r4, [r0, #8]             ; 02393790 b840c0e1
	strh     r4, [r0, #0xa]           ; 02393794 ba40c0e1
	strh     r3, [r0, #0xe]           ; 02393798 be30c0e1
	strh     r1, [r0, #0x10]          ; 0239379C b011c0e1
	add      r4, r0, r3, lsl #1       ; 023937A0 834080e0
	strh     r2, [r4, #0x10]          ; 023937A4 b021c4e1
	strh     r3, [r4, #0x12]          ; 023937A8 b231c4e1
	bl       Sub_02391478             ; 023937AC 31f7ffeb
	add      r0, r4, #0x10            ; 023937B0 100084e2
	pop      {r4, lr}                 ; 023937B4 1040bde8
	bx       lr                       ; 023937B8 1eff2fe1
	.word    0x0000020E          ; 023937BC


Sub_023937C0::
; General logic (not yet identified)
; arm at 0x023937C0, 0x64 bytes
; calls: Sub_02391478
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 023937C0 10402de9
	ldr      r4, [pc, #0x54]          ; 023937C4 54409fe5
	mov      lr, #0                   ; 023937C8 00e0a0e3
	strh     r4, [r0, #0xc]           ; 023937CC bc40c0e1
	ldrh     ip, [r0, #0xc]           ; 023937D0 bcc0d0e1
	mov      r4, #3                   ; 023937D4 0340a0e3
	strh     r4, [r0, #0xe]           ; 023937D8 be40c0e1
	strh     r1, [r0, #0x10]          ; 023937DC b011c0e1
	strh     lr, [r0]                 ; 023937E0 b0e0c0e1
	strh     lr, [r0, #2]             ; 023937E4 b2e0c0e1
	strh     lr, [r0, #4]             ; 023937E8 b4e0c0e1
	strh     lr, [r0, #6]             ; 023937EC b6e0c0e1
	strh     lr, [r0, #8]             ; 023937F0 b8e0c0e1
	strh     lr, [r0, #0xa]           ; 023937F4 bae0c0e1
	strh     r2, [r0, #0x12]          ; 023937F8 b221c0e1
	strh     r3, [r0, #0x14]          ; 023937FC b431c0e1
	add      r4, r0, r4, lsl #1       ; 02393800 844080e0
	strh     ip, [r4, #0x10]          ; 02393804 b0c1c4e1
	mov      r1, #1                   ; 02393808 0110a0e3
	strh     r1, [r4, #0x12]          ; 0239380C b211c4e1
	bl       Sub_02391478             ; 02393810 18f7ffeb
	add      r0, r4, #0x10            ; 02393814 100084e2
	pop      {r4, lr}                 ; 02393818 1040bde8
	bx       lr                       ; 0239381C 1eff2fe1
	.word    0x00000211          ; 02393820


Sub_02393824::
; General logic (not yet identified)
; arm at 0x02393824, 0x58 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02393824 10402de9
	ldr      r2, [pc, #0x48]          ; 02393828 48209fe5
	mov      r4, #0                   ; 0239382C 0040a0e3
	strh     r2, [r0, #0xc]           ; 02393830 bc20c0e1
	mov      r3, #1                   ; 02393834 0130a0e3
	ldrh     r2, [r0, #0xc]           ; 02393838 bc20d0e1
	strh     r4, [r0]                 ; 0239383C b040c0e1
	strh     r4, [r0, #2]             ; 02393840 b240c0e1
	strh     r4, [r0, #4]             ; 02393844 b440c0e1
	strh     r4, [r0, #6]             ; 02393848 b640c0e1
	strh     r4, [r0, #8]             ; 0239384C b840c0e1
	strh     r4, [r0, #0xa]           ; 02393850 ba40c0e1
	strh     r3, [r0, #0xe]           ; 02393854 be30c0e1
	strh     r1, [r0, #0x10]          ; 02393858 b011c0e1
	add      r4, r0, r3, lsl #1       ; 0239385C 834080e0
	strh     r2, [r4, #0x10]          ; 02393860 b021c4e1
	strh     r3, [r4, #0x12]          ; 02393864 b231c4e1
	bl       Sub_02391478             ; 02393868 02f7ffeb
	add      r0, r4, #0x10            ; 0239386C 100084e2
	pop      {r4, lr}                 ; 02393870 1040bde8
	bx       lr                       ; 02393874 1eff2fe1
	.word    0x00000212          ; 02393878


Sub_0239387C::
; General logic (not yet identified)
; arm at 0x0239387C, 0x58 bytes
; calls: Sub_02391478
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0239387C 10402de9
	ldr      r2, [pc, #0x48]          ; 02393880 48209fe5
	mov      r4, #0                   ; 02393884 0040a0e3
	strh     r2, [r0, #0xc]           ; 02393888 bc20c0e1
	mov      r3, #1                   ; 0239388C 0130a0e3
	ldrh     r2, [r0, #0xc]           ; 02393890 bc20d0e1
	strh     r4, [r0]                 ; 02393894 b040c0e1
	strh     r4, [r0, #2]             ; 02393898 b240c0e1
	strh     r4, [r0, #4]             ; 0239389C b440c0e1
	strh     r4, [r0, #6]             ; 023938A0 b640c0e1
	strh     r4, [r0, #8]             ; 023938A4 b840c0e1
	strh     r4, [r0, #0xa]           ; 023938A8 ba40c0e1
	strh     r3, [r0, #0xe]           ; 023938AC be30c0e1
	strh     r1, [r0, #0x10]          ; 023938B0 b011c0e1
	add      r4, r0, r3, lsl #1       ; 023938B4 834080e0
	strh     r2, [r4, #0x10]          ; 023938B8 b021c4e1
	strh     r3, [r4, #0x12]          ; 023938BC b231c4e1
	bl       Sub_02391478             ; 023938C0 ecf6ffeb
	add      r0, r4, #0x10            ; 023938C4 100084e2
	pop      {r4, lr}                 ; 023938C8 1040bde8
	bx       lr                       ; 023938CC 1eff2fe1
	.word    0x00000215          ; 023938D0


Sub_023938D4::
; General logic (not yet identified)
; arm at 0x023938D4, 0x58 bytes
; calls: Sub_02391478
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 023938D4 10402de9
	ldr      r2, [pc, #0x48]          ; 023938D8 48209fe5
	mov      r4, #0                   ; 023938DC 0040a0e3
	strh     r2, [r0, #0xc]           ; 023938E0 bc20c0e1
	mov      r3, #1                   ; 023938E4 0130a0e3
	ldrh     r2, [r0, #0xc]           ; 023938E8 bc20d0e1
	strh     r4, [r0]                 ; 023938EC b040c0e1
	strh     r4, [r0, #2]             ; 023938F0 b240c0e1
	strh     r4, [r0, #4]             ; 023938F4 b440c0e1
	strh     r4, [r0, #6]             ; 023938F8 b640c0e1
	strh     r4, [r0, #8]             ; 023938FC b840c0e1
	strh     r4, [r0, #0xa]           ; 02393900 ba40c0e1
	strh     r3, [r0, #0xe]           ; 02393904 be30c0e1
	strh     r1, [r0, #0x10]          ; 02393908 b011c0e1
	add      r4, r0, r3, lsl #1       ; 0239390C 834080e0
	strh     r2, [r4, #0x10]          ; 02393910 b021c4e1
	strh     r3, [r4, #0x12]          ; 02393914 b231c4e1
	bl       Sub_02391478             ; 02393918 d6f6ffeb
	add      r0, r4, #0x10            ; 0239391C 100084e2
	pop      {r4, lr}                 ; 02393920 1040bde8
	bx       lr                       ; 02393924 1eff2fe1
	.word    0x00000216          ; 02393928


Sub_0239392C::
; General logic (not yet identified)
; arm at 0x0239392C, 0x58 bytes
; calls: Sub_02391478
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0239392C 10402de9
	ldr      r2, [pc, #0x48]          ; 02393930 48209fe5
	mov      r4, #0                   ; 02393934 0040a0e3
	strh     r2, [r0, #0xc]           ; 02393938 bc20c0e1
	mov      r3, #1                   ; 0239393C 0130a0e3
	ldrh     r2, [r0, #0xc]           ; 02393940 bc20d0e1
	strh     r4, [r0]                 ; 02393944 b040c0e1
	strh     r4, [r0, #2]             ; 02393948 b240c0e1
	strh     r4, [r0, #4]             ; 0239394C b440c0e1
	strh     r4, [r0, #6]             ; 02393950 b640c0e1
	strh     r4, [r0, #8]             ; 02393954 b840c0e1
	strh     r4, [r0, #0xa]           ; 02393958 ba40c0e1
	strh     r3, [r0, #0xe]           ; 0239395C be30c0e1
	strh     r1, [r0, #0x10]          ; 02393960 b011c0e1
	add      r4, r0, r3, lsl #1       ; 02393964 834080e0
	strh     r2, [r4, #0x10]          ; 02393968 b021c4e1
	strh     r3, [r4, #0x12]          ; 0239396C b231c4e1
	bl       Sub_02391478             ; 02393970 c0f6ffeb
	add      r0, r4, #0x10            ; 02393974 100084e2
	pop      {r4, lr}                 ; 02393978 1040bde8
	bx       lr                       ; 0239397C 1eff2fe1
	.word    0x00000242          ; 02393980


Sub_02393984::
; General logic (not yet identified)
; arm at 0x02393984, 0x88 bytes
; calls: Sub_02391478
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02393984 38402de9
	mov      ip, r1                   ; 02393988 01c0a0e1
	add      r1, ip, #1               ; 0239398C 01108ce2
	add      r1, r1, r1, lsr #31      ; 02393990 a11f81e0
	asr      r1, r1, #1               ; 02393994 c110a0e1
	mov      r4, r0                   ; 02393998 0040a0e1
	ldr      r3, [pc, #0x64]          ; 0239399C 64309fe5
	mov      r5, #0                   ; 023939A0 0050a0e3
	add      r1, r1, #1               ; 023939A4 011081e2
	mov      r0, r2                   ; 023939A8 0200a0e1
	strh     r1, [r4, #0xe]           ; 023939AC be10c4e1
	mov      r2, ip                   ; 023939B0 0c20a0e1
	strh     r3, [r4, #0xc]           ; 023939B4 bc30c4e1
	add      r1, r4, #0x12            ; 023939B8 121084e2
	strh     r5, [r4]                 ; 023939BC b050c4e1
	strh     r5, [r4, #2]             ; 023939C0 b250c4e1
	strh     r5, [r4, #4]             ; 023939C4 b450c4e1
	strh     r5, [r4, #6]             ; 023939C8 b650c4e1
	strh     r5, [r4, #8]             ; 023939CC b850c4e1
	strh     r5, [r4, #0xa]           ; 023939D0 ba50c4e1
	strh     ip, [r4, #0x10]          ; 023939D4 b0c1c4e1
	bl       #0x33ae620               ; 023939D8 106b40eb
	ldrh     r1, [r4, #0xe]           ; 023939DC be10d4e1
	ldrh     r0, [r4, #0xc]           ; 023939E0 bc00d4e1
	add      r5, r4, r1, lsl #1       ; 023939E4 815084e0
	strh     r0, [r5, #0x10]          ; 023939E8 b001c5e1
	mov      r1, #1                   ; 023939EC 0110a0e3
	mov      r0, r4                   ; 023939F0 0400a0e1
	strh     r1, [r5, #0x12]          ; 023939F4 b211c5e1
	bl       Sub_02391478             ; 023939F8 9ef6ffeb
	add      r0, r5, #0x10            ; 023939FC 100085e2
	pop      {r3, r4, r5, lr}         ; 02393A00 3840bde8
	bx       lr                       ; 02393A04 1eff2fe1
	.word    0x00000245          ; 02393A08


Sub_02393A0C::
; Leaf function (calls nothing)
; arm at 0x02393A0C, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02393A0C 08109fe5
	ldr      ip, [pc, #8]             ; 02393A10 08c09fe5
	mov      r2, #4                   ; 02393A14 0420a0e3
	bx       ip                       ; 02393A18 1cff2fe1
	.word    0x00000281          ; 02393A1C
	.word    0x027E3C38          ; 02393A20


Sub_02393A24::
; Leaf function (calls nothing)
; arm at 0x02393A24, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02393A24 08109fe5
	ldr      ip, [pc, #8]             ; 02393A28 08c09fe5
	mov      r2, #3                   ; 02393A2C 0320a0e3
	bx       ip                       ; 02393A30 1cff2fe1
	.word    0x00000283          ; 02393A34
	.word    0x027E3C38          ; 02393A38


Sub_02393A3C::
; Leaf function (calls nothing)
; arm at 0x02393A3C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc, #8]             ; 02393A3C 08c09fe5
	mov      r1, #0x284               ; 02393A40 a11fa0e3
	mov      r2, #2                   ; 02393A44 0220a0e3
	bx       ip                       ; 02393A48 1cff2fe1
	.word    0x027E3C38          ; 02393A4C


Sub_02393A50::
; Leaf function (calls nothing)
; arm at 0x02393A50, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02393A50 08109fe5
	ldr      ip, [pc, #8]             ; 02393A54 08c09fe5
	mov      r2, #1                   ; 02393A58 0120a0e3
	bx       ip                       ; 02393A5C 1cff2fe1
	.word    0x00000301          ; 02393A60
	.word    0x027E3C38          ; 02393A64


Sub_02393A68::
; Leaf function (calls nothing)
; arm at 0x02393A68, 0x18 bytes
; called from 6 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02393A68 08109fe5
	ldr      ip, [pc, #8]             ; 02393A6C 08c09fe5
	mov      r2, #1                   ; 02393A70 0120a0e3
	bx       ip                       ; 02393A74 1cff2fe1
	.word    0x00000302          ; 02393A78
	.word    0x027E3C38          ; 02393A7C


Sub_02393A80::
; Leaf function (calls nothing)
; arm at 0x02393A80, 0x18 bytes
; called from 5 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02393A80 08109fe5
	ldr      ip, [pc, #8]             ; 02393A84 08c09fe5
	mov      r2, #1                   ; 02393A88 0120a0e3
	bx       ip                       ; 02393A8C 1cff2fe1
	.word    0x00000303          ; 02393A90
	.word    0x027E3C38          ; 02393A94


Sub_02393A98::
; Leaf function (calls nothing)
; arm at 0x02393A98, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc, #8]             ; 02393A98 08c09fe5
	mov      r1, #0x304               ; 02393A9C c11fa0e3
	mov      r2, #1                   ; 02393AA0 0120a0e3
	bx       ip                       ; 02393AA4 1cff2fe1
	.word    0x027E3C38          ; 02393AA8


Sub_02393AAC::
; Leaf function (calls nothing)
; arm at 0x02393AAC, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02393AAC 08109fe5
	ldr      ip, [pc, #8]             ; 02393AB0 08c09fe5
	mov      r2, #1                   ; 02393AB4 0120a0e3
	bx       ip                       ; 02393AB8 1cff2fe1
	.word    0x00000305          ; 02393ABC
	.word    0x027E3C38          ; 02393AC0


Sub_02393AC4::
; Leaf function (calls nothing)
; arm at 0x02393AC4, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02393AC4 08109fe5
	ldr      ip, [pc, #8]             ; 02393AC8 08c09fe5
	mov      r2, #9                   ; 02393ACC 0920a0e3
	bx       ip                       ; 02393AD0 1cff2fe1
	.word    0x00000306          ; 02393AD4
	.word    0x027E3C38          ; 02393AD8


Sub_02393ADC::
; Leaf function (calls nothing)
; arm at 0x02393ADC, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02393ADC 08109fe5
	ldr      ip, [pc, #8]             ; 02393AE0 08c09fe5
	mov      r2, #0x5c                ; 02393AE4 5c20a0e3
	bx       ip                       ; 02393AE8 1cff2fe1
	.word    0x00000307          ; 02393AEC
	.word    0x027E3C38          ; 02393AF0


Sub_02393AF4::
; Leaf function (calls nothing)
; arm at 0x02393AF4, 0x14 bytes
; called from 4 known site(s)
	.arm
	ldr      ip, [pc, #8]             ; 02393AF4 08c09fe5
	mov      r1, #0x308               ; 02393AF8 c21fa0e3
	mov      r2, #2                   ; 02393AFC 0220a0e3
	bx       ip                       ; 02393B00 1cff2fe1
	.word    0x027E3C38          ; 02393B04


Sub_02393B08::
; General logic (not yet identified)
; arm at 0x02393B08, 0x48 bytes
; calls: Sub_02391478
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02393B08 10402de9
	strh     r1, [r0, #0xc]           ; 02393B0C bc10c0e1
	mov      r3, #0                   ; 02393B10 0030a0e3
	ldrh     r1, [r0, #0xc]           ; 02393B14 bc10d0e1
	strh     r3, [r0]                 ; 02393B18 b030c0e1
	strh     r3, [r0, #2]             ; 02393B1C b230c0e1
	strh     r3, [r0, #4]             ; 02393B20 b430c0e1
	strh     r3, [r0, #6]             ; 02393B24 b630c0e1
	strh     r3, [r0, #8]             ; 02393B28 b830c0e1
	strh     r3, [r0, #0xa]           ; 02393B2C ba30c0e1
	strh     r3, [r0, #0xe]           ; 02393B30 be30c0e1
	add      r4, r0, r3, lsl #1       ; 02393B34 834080e0
	strh     r1, [r4, #0x10]          ; 02393B38 b011c4e1
	strh     r2, [r4, #0x12]          ; 02393B3C b221c4e1
	bl       Sub_02391478             ; 02393B40 4cf6ffeb
	add      r0, r4, #0x10            ; 02393B44 100084e2
	pop      {r4, lr}                 ; 02393B48 1040bde8
	bx       lr                       ; 02393B4C 1eff2fe1

