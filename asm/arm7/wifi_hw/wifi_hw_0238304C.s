; wifi_hw/wifi_hw_0238304C.s  0x0238304C-0x0238414C  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_0238304C::
; Accesses hardware: WiFi hardware
; arm at 0x0238304C, 0x2CC bytes, class: wifi_hw
; calls: Memset_02386A50
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238304C f84f2de9
	ldr      r0, [pc, #0x270]         ; 02383050 70029fe5
	mov      r2, #0xb0                ; 02383054 b020a0e3
	ldr      r6, [r0]                 ; 02383058 006090e5
	mov      r0, #0                   ; 0238305C 0000a0e3
	add      r1, r6, #0x2c            ; 02383060 2c1086e2
	add      r7, r1, #0x400           ; 02383064 017b81e2
	mov      r1, r7                   ; 02383068 0710a0e1
	add      r8, r6, #0x344           ; 0238306C d18f86e2
	add      sb, r6, #0x31c           ; 02383070 c79f86e2
	ldr      sl, [pc, #0x250]         ; 02383074 50a29fe5
	ldr      r5, [pc, #0x250]         ; 02383078 50529fe5
	ldr      fp, [pc, #0x250]         ; 0238307C 50b29fe5
	ldr      r4, [pc, #0x250]         ; 02383080 50429fe5
	bl       Memset_02386A50          ; 02383084 710e00eb
	add      r1, r6, #0x400           ; 02383088 011b86e2
	mov      r0, #0                   ; 0238308C 0000a0e3
	strh     r0, [r1, #0x2c]          ; 02383090 bc02c1e1
	str      r0, [r7, #0xc]           ; 02383094 0c0087e5
	strh     r0, [r7, #0x14]          ; 02383098 b401c7e1
	str      r0, [r7, #0x20]          ; 0238309C 200087e5
	strh     r0, [r7, #0x28]          ; 023830A0 b802c7e1
	ldr      r1, [pc, #0x230]         ; 023830A4 30129fe5
	str      r0, [r7, #0x34]          ; 023830A8 340087e5
	strh     r1, [r7, #0xa2]          ; 023830AC b21ac7e1
	strh     r1, [r7, #0xa4]          ; 023830B0 b41ac7e1
	ldrh     r0, [r8, #0xc]           ; 023830B4 bc00d8e1
	cmp      r0, #3                   ; 023830B8 030050e3
	bhi      .loc_023832AC            ; 023830BC 7a00008a
	add      r0, pc, r0, lsl #1       ; 023830C0 80008fe0
	ldrh     r0, [r0, #4]             ; 023830C4 b400d0e1
	add      pc, pc, r0               ; 023830C8 00f08fe0
	.word    0x00680004          ; 023830CC
	.word    0x017400F4          ; 023830D0
.loc_023830D4:
	; HW: WiFi hardware
	ldr      r2, [pc, #0x204]         ; 023830D4 04229fe5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x204]         ; 023830D8 04129fe5
	str      r2, [r7, #8]             ; 023830DC 082087e5
	sub      r0, r2, #0x148           ; 023830E0 520f42e2
	str      r0, [r7, #0x1c]          ; 023830E4 1c0087e5
	sub      r0, r2, #0x170           ; 023830E8 170e42e2
	str      r0, [r7, #0x30]          ; 023830EC 300087e5
	str      sl, [r7, #0x10]          ; 023830F0 10a087e5
	ldr      r0, [pc, #0x1ec]         ; 023830F4 ec019fe5
	str      fp, [r7, #0x24]          ; 023830F8 24b087e5
	str      r0, [r7, #0x38]          ; 023830FC 380087e5
	sub      r0, r2, #0x14c           ; 02383100 530f42e2
	strh     r5, [r0]                 ; 02383104 b050c0e1
	; HW: WiFi hardware
	strh     r4, [r1]                 ; 02383108 b040c1e1
	; HW: WiFi hardware
	add      r0, r1, #0x148           ; 0238310C 520f81e2
	; HW: WiFi hardware
	strh     r5, [r2, #-4]            ; 02383110 b45042e1
	; HW: WiFi hardware
	strh     r4, [r0]                 ; 02383114 b040c0e1
	; HW: WiFi hardware
	add      r1, r2, #0x620           ; 02383118 621e82e2
	; HW: WiFi hardware
	strh     r5, [r1]                 ; 0238311C b050c1e1
	; HW: WiFi hardware
	ldr      r0, [pc, #0x1c4]         ; 02383120 c4019fe5
	mov      r1, #1                   ; 02383124 0110a0e3
	; HW: WiFi hardware
	strh     r4, [r0]                 ; 02383128 b040c0e1
	mov      r0, #8                   ; 0238312C 0800a0e3
	strh     r0, [r8, #0x8a]          ; 02383130 ba08c8e1
	b        .loc_023832A4            ; 02383134 5a0000ea
.loc_02383138:
	; HW: WiFi hardware
	ldr      r2, [pc, #0x1b0]         ; 02383138 b0219fe5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x1b0]         ; 0238313C b0119fe5
	str      r2, [r7, #8]             ; 02383140 082087e5
	sub      r0, r2, #0x148           ; 02383144 520f42e2
	str      r0, [r7, #0x1c]          ; 02383148 1c0087e5
	str      r1, [r7, #0x30]          ; 0238314C 301087e5
	str      sl, [r7, #0x10]          ; 02383150 10a087e5
	ldr      r0, [pc, #0x19c]         ; 02383154 9c019fe5
	str      fp, [r7, #0x24]          ; 02383158 24b087e5
	str      r0, [r7, #0x38]          ; 0238315C 380087e5
	sub      r0, r1, #0xfc            ; 02383160 fc0041e2
	str      r0, [r7, #0x80]          ; 02383164 800087e5
	sub      r6, r1, #0x334           ; 02383168 cd6f41e2
	str      r6, [r7, #0x44]          ; 0238316C 446087e5
	sub      r6, r1, #0x100           ; 02383170 016c41e2
	strh     r5, [r6]                 ; 02383174 b050c6e1
	; HW: WiFi hardware
	strh     r4, [r1, #-0xfe]         ; 02383178 be4f41e1
	; HW: WiFi hardware
	strh     r5, [r1, #-4]            ; 0238317C b45041e1
	; HW: WiFi hardware
	strh     r4, [r1, #-2]            ; 02383180 b24041e1
	; HW: WiFi hardware
	add      r1, r1, #0x620           ; 02383184 621e81e2
	; HW: WiFi hardware
	ldr      r3, [pc, #0x16c]         ; 02383188 6c319fe5
	; HW: WiFi hardware
	strh     r5, [r1]                 ; 0238318C b050c1e1
	; HW: WiFi hardware
	strh     r4, [r3]                 ; 02383190 b040c3e1
	; HW: WiFi hardware
	strh     r5, [r2, #-4]            ; 02383194 b45042e1
	; HW: WiFi hardware
	add      r1, r3, #0x148           ; 02383198 521f83e2
	; HW: WiFi hardware
	strh     r4, [r1]                 ; 0238319C b040c1e1
	; HW: WiFi hardware
	add      r2, r2, #0x620           ; 023831A0 622e82e2
	; HW: WiFi hardware
	ldr      r1, [pc, #0x154]         ; 023831A4 54119fe5
	; HW: WiFi hardware
	strh     r5, [r2]                 ; 023831A8 b050c2e1
	; HW: WiFi hardware
	strh     r4, [r1]                 ; 023831AC b040c1e1
	mov      r1, #0x208               ; 023831B0 821fa0e3
	strh     r1, [r8, #0x8a]          ; 023831B4 ba18c8e1
	str      r0, [r7, #0x80]          ; 023831B8 800087e5
	bl       #0x137a338               ; 023831BC 5ddcbfeb
	b        .loc_023832AC            ; 023831C0 390000ea
.loc_023831C4:
	; HW: WiFi hardware
	ldr      r0, [pc, #0x138]         ; 023831C4 38019fe5
	; HW: WiFi hardware
	ldr      r3, [pc, #0x138]         ; 023831C8 38319fe5
	str      r0, [r7, #8]             ; 023831CC 080087e5
	sub      r1, r0, #0x148           ; 023831D0 521f40e2
	str      r1, [r7, #0x1c]          ; 023831D4 1c1087e5
	sub      r1, r0, #0x170           ; 023831D8 171e40e2
	str      r1, [r7, #0x30]          ; 023831DC 301087e5
	str      sl, [r7, #0x10]          ; 023831E0 10a087e5
	ldr      r1, [pc, #0xfc]          ; 023831E4 fc109fe5
	str      fp, [r7, #0x24]          ; 023831E8 24b087e5
	str      r1, [r7, #0x38]          ; 023831EC 381087e5
	str      r3, [r7, #0x58]          ; 023831F0 583087e5
	; HW: WiFi hardware
	add      r1, r3, #0x234           ; 023831F4 8d1f83e2
	str      r1, [r7, #0x6c]          ; 023831F8 6c1087e5
	; HW: WiFi hardware
	add      r1, r3, #0x230           ; 023831FC 231e83e2
	; HW: WiFi hardware
	strh     r5, [r1]                 ; 02383200 b050c1e1
	; HW: WiFi hardware
	ldr      r2, [pc, #0x100]         ; 02383204 00219fe5
	sub      r1, r0, #0x174           ; 02383208 5d1f40e2
	; HW: WiFi hardware
	strh     r4, [r2]                 ; 0238320C b040c2e1
	strh     r5, [r1]                 ; 02383210 b050c1e1
	; HW: WiFi hardware
	add      r1, r2, #0x234           ; 02383214 8d1f82e2
	; HW: WiFi hardware
	strh     r4, [r1]                 ; 02383218 b040c1e1
	sub      r1, r0, #0x14c           ; 0238321C 531f40e2
	strh     r5, [r1]                 ; 02383220 b050c1e1
	; HW: WiFi hardware
	add      r1, r2, #0x25c           ; 02383224 971f82e2
	; HW: WiFi hardware
	strh     r4, [r1]                 ; 02383228 b040c1e1
	; HW: WiFi hardware
	strh     r5, [r0, #-4]            ; 0238322C b45040e1
	; HW: WiFi hardware
	add      r1, r2, #0x3a4           ; 02383230 e91f82e2
	; HW: WiFi hardware
	strh     r4, [r1]                 ; 02383234 b040c1e1
	; HW: WiFi hardware
	add      r1, r0, #0x620           ; 02383238 621e80e2
	; HW: WiFi hardware
	ldr      r0, [pc, #0xcc]          ; 0238323C cc009fe5
	b        .loc_02383290            ; 02383240 120000ea
.loc_02383244:
	; HW: WiFi hardware
	ldr      r2, [pc, #0x94]          ; 02383244 94209fe5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x94]          ; 02383248 94109fe5
	str      r2, [r7, #8]             ; 0238324C 082087e5
	sub      r0, r2, #0x148           ; 02383250 520f42e2
	str      r0, [r7, #0x1c]          ; 02383254 1c0087e5
	sub      r0, r2, #0x170           ; 02383258 170e42e2
	str      r0, [r7, #0x30]          ; 0238325C 300087e5
	str      sl, [r7, #0x10]          ; 02383260 10a087e5
	ldr      r0, [pc, #0x7c]          ; 02383264 7c009fe5
	str      fp, [r7, #0x24]          ; 02383268 24b087e5
	str      r0, [r7, #0x38]          ; 0238326C 380087e5
	sub      r0, r2, #0x14c           ; 02383270 530f42e2
	strh     r5, [r0]                 ; 02383274 b050c0e1
	; HW: WiFi hardware
	strh     r4, [r1]                 ; 02383278 b040c1e1
	; HW: WiFi hardware
	add      r0, r1, #0x148           ; 0238327C 520f81e2
	; HW: WiFi hardware
	strh     r5, [r2, #-4]            ; 02383280 b45042e1
	; HW: WiFi hardware
	strh     r4, [r0]                 ; 02383284 b040c0e1
	; HW: WiFi hardware
	ldr      r0, [pc, #0x5c]          ; 02383288 5c009fe5
	; HW: WiFi hardware
	add      r1, r2, #0x620           ; 0238328C 621e82e2
.loc_02383290:
	; HW: WiFi hardware
	strh     r5, [r1]                 ; 02383290 b050c1e1
	; HW: WiFi hardware
	strh     r4, [r0]                 ; 02383294 b040c0e1
	mov      r0, #0x108               ; 02383298 420fa0e3
	strh     r0, [r8, #0x8a]          ; 0238329C ba08c8e1
	mov      r1, #0xd                 ; 023832A0 0d10a0e3
.loc_023832A4:
	; HW: WiFi hardware
	ldr      r0, [pc, #0x68]          ; 023832A4 68009fe5
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023832A8 b010c0e1
.loc_023832AC:
	ldrh     r0, [sb, #0x18]          ; 023832AC b801d9e1
	cmp      r0, #0                   ; 023832B0 000050e3
	ldrhne   r0, [r8, #0x8a]          ; 023832B4 ba08d811
	orrne    r0, r0, #0x4000          ; 023832B8 01098013
	strhne   r0, [r8, #0x8a]          ; 023832BC ba08c811
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023832C0 f84fbde8
	bx       lr                       ; 023832C4 1eff2fe1
	.word    0x0380FFF4          ; 023832C8
	.word    0x027F11B4          ; 023832CC
	.word    0x0000B6B8          ; 023832D0
	.word    0x027F1314          ; 023832D4
	.word    0x00001D46          ; 023832D8
	.word    0x0000FFFF          ; 023832DC
	; HW: WiFi hardware
	.word    0x04804170          ; 023832E0
	; HW: WiFi hardware
	.word    0x04804026          ; 023832E4
	.word    0x027F17B4          ; 023832E8
	; HW: WiFi hardware
	.word    0x04804792          ; 023832EC
	; HW: WiFi hardware
	.word    0x04804AA0          ; 023832F0
	; HW: WiFi hardware
	.word    0x04804334          ; 023832F4
	.word    0x027F1818          ; 023832F8
	; HW: WiFi hardware
	.word    0x04804956          ; 023832FC
	; HW: WiFi hardware
	.word    0x048050C2          ; 02383300
	; HW: WiFi hardware
	.word    0x048045D8          ; 02383304
	; HW: WiFi hardware
	.word    0x04804000          ; 02383308
	; HW: WiFi hardware
	.word    0x04804232          ; 0238330C
	; HW: WiFi hardware
	.word    0x04804BFA          ; 02383310
	; HW: WiFi hardware
	.word    0x048080AE          ; 02383314


WifiHw_02383318::
; Accesses hardware: WiFi hardware
; arm at 0x02383318, 0x114 bytes, class: wifi_hw
; calls: Memset_02386A50
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02383318 f0412de9
	ldr      r5, [pc, #0xe8]          ; 0238331C e8509fe5
	mov      r4, #0x54                ; 02383320 5440a0e3
	ldr      r3, [r5]                 ; 02383324 003095e5
	mov      r2, r4                   ; 02383328 0420a0e1
	add      r0, r3, #0xdc            ; 0238332C dc0083e2
	add      r7, r0, #0x400           ; 02383330 017b80e2
	mov      r1, r7                   ; 02383334 0710a0e1
	mov      r0, #0                   ; 02383338 0000a0e3
	add      r6, r3, #0x344           ; 0238333C d16f83e2
	bl       Memset_02386A50          ; 02383340 c20d00eb
	; HW: WiFi hardware
	ldr      r0, [pc, #0xc4]          ; 02383344 c4009fe5
	mov      r1, #0x8000              ; 02383348 0219a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 0238334C b010c0e1
	ldr      r0, [r5]                 ; 02383350 000095e5
	add      r0, r0, #0x300           ; 02383354 030c80e2
	ldrh     r0, [r0, #0x50]          ; 02383358 b005d0e1
	cmp      r0, #3                   ; 0238335C 030050e3
	bhi      .loc_02383390            ; 02383360 0a00008a
	add      r0, pc, r0, lsl #1       ; 02383364 80008fe0
	ldrh     r0, [r0, #4]             ; 02383368 b400d0e1
	add      pc, pc, r0               ; 0238336C 00f08fe0
	.word    0x00080004          ; 02383370
	.word    0x00180010          ; 02383374
.loc_02383378:
	b        .loc_0238338C            ; 02383378 030000ea
.loc_0238337C:
	ldr      r8, [pc, #0x90]          ; 0238337C 90809fe5
	b        .loc_02383390            ; 02383380 020000ea
.loc_02383384:
	rsb      r8, r4, #0xc50           ; 02383384 c58e64e2
	b        .loc_02383390            ; 02383388 000000ea
.loc_0238338C:
	add      r8, r4, #0x740           ; 0238338C 1d8d84e2
.loc_02383390:
	; HW: WiFi hardware
	ldr      r3, [pc, #0x80]          ; 02383390 80309fe5
	add      r0, r8, #0x4000          ; 02383394 010988e2
	ldr      r1, [pc, #0x7c]          ; 02383398 7c109fe5
	; HW: WiFi hardware
	add      r2, r0, #0x4800000       ; 0238339C 122580e2
	lsl      r0, r8, #0xf             ; 023833A0 8807a0e1
	; HW: WiFi hardware
	strh     r2, [r3]                 ; 023833A4 b020c3e1
	lsr      r0, r0, #0x10            ; 023833A8 2008a0e1
	; HW: WiFi hardware
	strh     r0, [r3, #6]             ; 023833AC b600c3e1
	; HW: WiFi hardware
	strh     r1, [r3, #2]             ; 023833B0 b210c3e1
	; HW: WiFi hardware
	strh     r0, [r3, #0xa]           ; 023833B4 ba00c3e1
	ldr      r2, [pc, #0x60]          ; 023833B8 60209fe5
	strh     r0, [r7, #4]             ; 023833BC b400c7e1
	sub      r0, r1, #0x4000          ; 023833C0 010941e2
	strh     r2, [r7]                 ; 023833C4 b020c7e1
	sub      r0, r0, r8               ; 023833C8 080040e0
	strh     r0, [r6, #0x9a]          ; 023833CC ba09c6e1
	sub      r0, r1, #2               ; 023833D0 020041e2
	; HW: WiFi hardware
	strh     r0, [r3, #0x12]          ; 023833D4 b201c3e1
	rsb      r0, r2, #0x18000         ; 023833D8 060962e2
	; HW: WiFi hardware
	strh     r0, [r3, #-0x20]         ; 023833DC b00243e1
	; HW: WiFi hardware
	add      r0, r3, #0x1fc           ; 023833E0 7f0f83e2
	; HW: WiFi hardware
	ldr      r1, [pc, #0x38]          ; 023833E4 38109fe5
	; HW: WiFi hardware
	strh     r2, [r0]                 ; 023833E8 b020c0e1
	; HW: WiFi hardware
	ldr      r0, [pc, #0x34]          ; 023833EC 34009fe5
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 023833F0 b020c1e1
	; HW: WiFi hardware
	strh     r2, [r0]                 ; 023833F4 b020c0e1
	; HW: WiFi hardware
	strh     r2, [r0, #2]             ; 023833F8 b220c0e1
	; HW: WiFi hardware
	strh     r2, [r0, #0xe]           ; 023833FC be20c0e1
	; HW: WiFi hardware
	strh     r2, [r0, #6]             ; 02383400 b620c0e1
	pop      {r4, r5, r6, r7, r8, lr} ; 02383404 f041bde8
	bx       lr                       ; 02383408 1eff2fe1
	.word    0x0380FFF4          ; 0238340C
	; HW: WiFi hardware
	.word    0x04808030          ; 02383410
	.word    0x000010C4          ; 02383414
	; HW: WiFi hardware
	.word    0x04808050          ; 02383418
	.word    0x00005F60          ; 0238341C
	.word    0x0000FFFF          ; 02383420
	; HW: WiFi hardware
	.word    0x0480824E          ; 02383424
	; HW: WiFi hardware
	.word    0x04805F70          ; 02383428


WifiHw_0238342C::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238342C, 0x2C bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	; HW: WiFi hardware
	ldr      r1, [pc, #0x20]          ; 0238342C 20109fe5
	mov      r2, #0xfa0               ; 02383430 fa2ea0e3
	b        .loc_02383448            ; 02383434 030000ea
.loc_02383438:
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 02383438 b000d1e1
	tst      r0, #0x80                ; 0238343C 800010e3
	bxne     lr                       ; 02383440 1eff2f11
	sub      r2, r2, #1               ; 02383444 012042e2
.loc_02383448:
	cmp      r2, #0                   ; 02383448 000052e3
	bne      .loc_02383438            ; 0238344C f9ffff1a
	bx       lr                       ; 02383450 1eff2fe1
	; HW: WiFi hardware
	.word    0x0480819C          ; 02383454


WifiHw_02383458::
; Uses multiply instructions
; Contains a loop
; arm at 0x02383458, 0x74 bytes, class: wifi_hw
; calls: Thunk_023837F8, Timer_02385FF8
; called from 0 known site(s)
	.arm
	push     {r2, r3, r4, lr}         ; 02383458 1c402de9
	ldr      r2, [pc, #0x60]          ; 0238345C 60209fe5
	mov      ip, #1                   ; 02383460 01c0a0e3
	umull    r3, r2, r0, r2           ; 02383464 903282e0
	lsr      r0, r3, #6               ; 02383468 2303a0e1
	mov      r4, r1                   ; 0238346C 0140a0e1
	lsr      r1, r2, #6               ; 02383470 2213a0e1
	orr      r0, r0, r2, lsl #26      ; 02383474 020d80e1
	mov      r3, #0                   ; 02383478 0030a0e3
	mov      r2, #0x3e8               ; 0238347C fa2fa0e3
	str      ip, [sp, #4]             ; 02383480 04c08de5
	bl       Thunk_023837F8           ; 02383484 db0000eb
	add      r3, sp, #4               ; 02383488 04308de2
	str      r3, [sp]                 ; 0238348C 00308de5
	ldr      r2, [pc, #0x30]          ; 02383490 30209fe5
	mov      r3, r4                   ; 02383494 0430a0e1
	ldr      r2, [r2]                 ; 02383498 002092e5
	add      ip, r2, #0x238           ; 0238349C 8ecf82e2
	mov      r2, r1                   ; 023834A0 0120a0e1
	mov      r1, r0                   ; 023834A4 0010a0e1
	add      r0, ip, #0x400           ; 023834A8 010b8ce2
	bl       Timer_02385FF8           ; 023834AC d10a00eb
.loc_023834B0:
	ldr      r0, [sp, #4]             ; 023834B0 04009de5
	cmp      r0, #0                   ; 023834B4 000050e3
	bne      .loc_023834B0            ; 023834B8 fcffff1a
	pop      {r2, r3, r4, lr}         ; 023834BC 1c40bde8
	bx       lr                       ; 023834C0 1eff2fe1
	.word    0x000082EA          ; 023834C4
	.word    0x0380FFF4          ; 023834C8


WifiHw_023834CC::
; Accesses hardware: IME/IE/IF interrupt regs; WiFi hardware
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x023834CC, 0x6C bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023834CC 38402de9
	; HW: WiFi hardware
	ldr      r1, [pc, #0x58]          ; 023834D0 58109fe5
	; HW: IME/IE/IF interrupt regs
	ldr      lr, [pc, #0x58]          ; 023834D4 58e09fe5
	mov      r5, #1                   ; 023834D8 0150a0e3
	; HW: WiFi hardware
	add      r2, r1, #0x1ec           ; 023834DC 7b2f81e2
	; HW: WiFi hardware
	add      r3, r1, #0x174           ; 023834E0 5d3f81e2
	mov      ip, #0                   ; 023834E4 00c0a0e3
	b        .loc_02383520            ; 023834E8 0c0000ea
.loc_023834EC:
	; HW: IME/IE/IF interrupt regs
	ldrh     r4, [lr]                 ; 023834EC b040dee1
	; HW: IME/IE/IF interrupt regs
	strh     ip, [lr]                 ; 023834F0 b0c0cee1
	; HW: WiFi hardware
	ldrh     r0, [r3]                 ; 023834F4 b000d3e1
	and      r0, r0, #3               ; 023834F8 030000e2
	cmp      r0, #3                   ; 023834FC 030050e3
	; HW: WiFi hardware
	ldrhne   r0, [r2]                 ; 02383500 b000d211
	cmpne    r0, #5                   ; 02383504 05005013
	cmpne    r0, #7                   ; 02383508 07005013
	cmpne    r0, #8                   ; 0238350C 08005013
	; HW: WiFi hardware
	strhne   ip, [r1]                 ; 02383510 b0c0c111
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [lr]                 ; 02383514 b000dee1
	movne    r5, ip                   ; 02383518 0c50a011
	; HW: IME/IE/IF interrupt regs
	strh     r4, [lr]                 ; 0238351C b040cee1
.loc_02383520:
	cmp      r5, #0                   ; 02383520 000055e3
	bne      .loc_023834EC            ; 02383524 f0ffff1a
	pop      {r3, r4, r5, lr}         ; 02383528 3840bde8
	bx       lr                       ; 0238352C 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808028          ; 02383530
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 02383534


WifiHw_02383538::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02383538, 0x34 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	; HW: WiFi hardware
	ldr      r1, [pc, #0x28]          ; 02383538 28109fe5
	mov      r2, #0                   ; 0238353C 0020a0e3
	b        .loc_02383558            ; 02383540 040000ea
.loc_02383544:
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 02383544 b000d1e1
	tst      r0, #1                   ; 02383548 010010e3
	moveq    r0, #0                   ; 0238354C 0000a003
	bxeq     lr                       ; 02383550 1eff2f01
	add      r2, r2, #1               ; 02383554 012082e2
.loc_02383558:
	cmp      r2, #0x2800              ; 02383558 0a0b52e3
	blo      .loc_02383544            ; 0238355C f8ffff3a
	mov      r0, #1                   ; 02383560 0100a0e3
	bx       lr                       ; 02383564 1eff2fe1
	; HW: WiFi hardware
	.word    0x0480815E          ; 02383568


WifiHw_0238356C::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238356C, 0xCC bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	; HW: WiFi hardware
	ldr      r1, [pc, #0x28]          ; 0238356C 28109fe5
	mov      r2, #0                   ; 02383570 0020a0e3
	b        .loc_0238358C            ; 02383574 040000ea
.loc_02383578:
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 02383578 b000d1e1
	tst      r0, #1                   ; 0238357C 010010e3
	moveq    r0, #0                   ; 02383580 0000a003
	bxeq     lr                       ; 02383584 1eff2f01
	add      r2, r2, #1               ; 02383588 012082e2
.loc_0238358C:
	cmp      r2, #0x2800              ; 0238358C 0a0b52e3
	blo      .loc_02383578            ; 02383590 f8ffff3a
	mov      r0, #1                   ; 02383594 0100a0e3
	bx       lr                       ; 02383598 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808180          ; 0238359C
	.word    0x4770DF00          ; 023835A0
	.word    0x4770DF03          ; 023835A4
	.word    0x46944A02          ; 023835A8
	.word    0xDF042200          ; 023835AC
	.word    0x00004770          ; 023835B0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000000          ; 023835B4
	.word    0xDF052200          ; 023835B8
	.word    0xDF064770          ; 023835BC
	.word    0xDF074770          ; 023835C0
	.word    0xDF084770          ; 023835C4
	.word    0x1C014770          ; 023835C8
	.word    0xDF082001          ; 023835CC
	.word    0x1C014770          ; 023835D0
	.word    0xDF082000          ; 023835D4
	.word    0xDF094770          ; 023835D8
	.word    0xDF094770          ; 023835DC
	.word    0x47701C08          ; 023835E0
	.word    0x4770DF0B          ; 023835E4
	.word    0x4770DF0C          ; 023835E8
	.word    0x4770DF0D          ; 023835EC
	.word    0x4770DF0E          ; 023835F0
	.word    0x4770DF0F          ; 023835F4
	.word    0x4770DF10          ; 023835F8
	.word    0x4770DF11          ; 023835FC
	.word    0x4770DF12          ; 02383600
	.word    0x4770DF13          ; 02383604
	.word    0x4770DF14          ; 02383608
	.word    0x4770DF15          ; 0238360C
	.word    0x4770DF1A          ; 02383610
	.word    0x781A4B06          ; 02383614
	.word    0xD3030791          ; 02383618
	.word    0xD20106D1          ; 0238361C
	.word    0x1A404904          ; 02383620
	.word    0x0400DF1B          ; 02383624
	.word    0x47700C00          ; 02383628
	.word    0x4770DF1C          ; 0238362C
	.word    0x03FFFFC8          ; 02383630
	.word    0x0000046A          ; 02383634


Sub_02383638::
; Leaf function (calls nothing)
; arm at 0x02383638, 0x10 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, fp, ip, lr} ; 02383638 f0582de9
	mov      r4, r1                   ; 0238363C 0140a0e1
	orr      r4, r4, #1               ; 02383640 014084e3
	b        .loc_02383658            ; 02383644 030000ea


Sub_02383648::
; Contains a loop
; arm at 0x02383648, 0x170 bytes
; calls: Sub_02383840
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, fp, ip, lr} ; 02383648 f0582de9
	eor      r4, r1, r3               ; 0238364C 034021e0
	asr      r4, r4, #1               ; 02383650 c440a0e1
	lsl      r4, r4, #1               ; 02383654 8440a0e1
.loc_02383658:
	orrs     r5, r3, r2               ; 02383658 025093e1
	bne      .loc_02383668            ; 0238365C 0100001a
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02383660 f058bde8
	bx       lr                       ; 02383664 1eff2fe1
.loc_02383668:
	lsr      r5, r0, #0x1f            ; 02383668 a05fa0e1
	add      r5, r5, r1               ; 0238366C 015085e0
	lsr      r6, r2, #0x1f            ; 02383670 a26fa0e1
	add      r6, r6, r3               ; 02383674 036086e0
	orrs     r6, r5, r6               ; 02383678 066095e1
	bne      .loc_0238369C            ; 0238367C 0600001a
	mov      r1, r2                   ; 02383680 0210a0e1
	bl       Sub_02383840             ; 02383684 6d0000eb
	ands     r4, r4, #1               ; 02383688 014014e2
	movne    r0, r1                   ; 0238368C 0100a011
	asr      r1, r0, #0x1f            ; 02383690 c01fa0e1
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02383694 f058bde8
	bx       lr                       ; 02383698 1eff2fe1
.loc_0238369C:
	cmp      r1, #0                   ; 0238369C 000051e3
	bge      .loc_023836AC            ; 023836A0 010000aa
	rsbs     r0, r0, #0               ; 023836A4 000070e2
	rsc      r1, r1, #0               ; 023836A8 0010e1e2
.loc_023836AC:
	cmp      r3, #0                   ; 023836AC 000053e3
	bge      .loc_023836BC            ; 023836B0 010000aa
	rsbs     r2, r2, #0               ; 023836B4 002072e2
	rsc      r3, r3, #0               ; 023836B8 0030e3e2
.loc_023836BC:
	orrs     r5, r1, r0               ; 023836BC 005091e1
	beq      .loc_023837E0            ; 023836C0 4600000a
	mov      r5, #0                   ; 023836C4 0050a0e3
	mov      r6, #1                   ; 023836C8 0160a0e3
	cmp      r3, #0                   ; 023836CC 000053e3
	bmi      .loc_023836E8            ; 023836D0 0400004a
.loc_023836D4:
	add      r5, r5, #1               ; 023836D4 015085e2
	adds     r2, r2, r2               ; 023836D8 022092e0
	adcs     r3, r3, r3               ; 023836DC 0330b3e0
	bpl      .loc_023836D4            ; 023836E0 fbffff5a
	add      r6, r6, r5               ; 023836E4 056086e0
.loc_023836E8:
	cmp      r1, #0                   ; 023836E8 000051e3
	blt      .loc_02383708            ; 023836EC 050000ba
.loc_023836F0:
	cmp      r6, #1                   ; 023836F0 010056e3
	beq      .loc_02383708            ; 023836F4 0300000a
	sub      r6, r6, #1               ; 023836F8 016046e2
	adds     r0, r0, r0               ; 023836FC 000090e0
	adcs     r1, r1, r1               ; 02383700 0110b1e0
	bpl      .loc_023836F0            ; 02383704 f9ffff5a
.loc_02383708:
	mov      r7, #0                   ; 02383708 0070a0e3
	mov      ip, #0                   ; 0238370C 00c0a0e3
	mov      fp, #0                   ; 02383710 00b0a0e3
	b        .loc_02383730            ; 02383714 050000ea
.loc_02383718:
	orr      ip, ip, #1               ; 02383718 01c08ce3
	subs     r6, r6, #1               ; 0238371C 016056e2
	beq      .loc_02383788            ; 02383720 1800000a
	adds     r0, r0, r0               ; 02383724 000090e0
	adcs     r1, r1, r1               ; 02383728 0110b1e0
	adcs     r7, r7, r7               ; 0238372C 0770b7e0
.loc_02383730:
	subs     r0, r0, r2               ; 02383730 020050e0
	sbcs     r1, r1, r3               ; 02383734 0310d1e0
	sbcs     r7, r7, #0               ; 02383738 0070d7e2
	adds     ip, ip, ip               ; 0238373C 0cc09ce0
	adc      fp, fp, fp               ; 02383740 0bb0abe0
	cmp      r7, #0                   ; 02383744 000057e3
	bge      .loc_02383718            ; 02383748 f2ffffaa
.loc_0238374C:
	subs     r6, r6, #1               ; 0238374C 016056e2
	beq      .loc_02383780            ; 02383750 0a00000a
	adds     r0, r0, r0               ; 02383754 000090e0
	adcs     r1, r1, r1               ; 02383758 0110b1e0
	adc      r7, r7, r7               ; 0238375C 0770a7e0
	adds     r0, r0, r2               ; 02383760 020090e0
	adcs     r1, r1, r3               ; 02383764 0310b1e0
	adc      r7, r7, #0               ; 02383768 0070a7e2
	adds     ip, ip, ip               ; 0238376C 0cc09ce0
	adc      fp, fp, fp               ; 02383770 0bb0abe0
	cmp      r7, #0                   ; 02383774 000057e3
	bge      .loc_02383718            ; 02383778 e6ffffaa
	b        .loc_0238374C            ; 0238377C f2ffffea
.loc_02383780:
	adds     r0, r0, r2               ; 02383780 020090e0
	adc      r1, r1, r3               ; 02383784 0310a1e0
.loc_02383788:
	ands     r7, r4, #1               ; 02383788 017014e2
	moveq    r0, ip                   ; 0238378C 0c00a001
	moveq    r1, fp                   ; 02383790 0b10a001
	beq      .loc_023837C0            ; 02383794 0900000a
	subs     r7, r5, #0x20            ; 02383798 207055e2
	lsrge    r0, r1, r7               ; 0238379C 3107a0a1
	bge      .loc_023837E4            ; 023837A0 0f0000aa
	rsb      r7, r5, #0x20            ; 023837A4 207065e2
	lsr      r0, r0, r5               ; 023837A8 3005a0e1
	orr      r0, r0, r1, lsl r7       ; 023837AC 110780e1
	lsr      r1, r1, r5               ; 023837B0 3115a0e1
	b        .loc_023837C0            ; 023837B4 010000ea


Strlen_023837B8::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x023837B8, 0x40 bytes, class: strlen
; called from 0 known site(s)
	.arm
	lsr      r0, r1, r7               ; 023837B8 3107a0e1
	mov      r1, #0                   ; 023837BC 0010a0e3
.loc_023837C0:
	cmp      r4, #0                   ; 023837C0 000054e3
	blt      .loc_023837D0            ; 023837C4 010000ba
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 023837C8 f058bde8
	bx       lr                       ; 023837CC 1eff2fe1
.loc_023837D0:
	rsbs     r0, r0, #0               ; 023837D0 000070e2
	rsc      r1, r1, #0               ; 023837D4 0010e1e2
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 023837D8 f058bde8
	bx       lr                       ; 023837DC 1eff2fe1
.loc_023837E0:
	mov      r0, #0                   ; 023837E0 0000a0e3
.loc_023837E4:
	mov      r1, #0                   ; 023837E4 0010a0e3
	cmp      r4, #0                   ; 023837E8 000054e3
	blt      .loc_023837D0            ; 023837EC f7ffffba
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 023837F0 f058bde8
	bx       lr                       ; 023837F4 1eff2fe1


Thunk_023837F8::
; Thunk/veneer: forwards control to another routine
; arm at 0x023837F8, 0xC bytes
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, fp, ip, lr} ; 023837F8 f0582de9
	mov      r4, #0                   ; 023837FC 0040a0e3
	b        .loc_0238380C            ; 02383800 010000ea


Sub_02383804::
; General logic (not yet identified)
; arm at 0x02383804, 0x3C bytes
; calls: Sub_02383A54
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, fp, ip, lr} ; 02383804 f0582de9
	mov      r4, #1                   ; 02383808 0140a0e3
.loc_0238380C:
	orrs     r5, r3, r2               ; 0238380C 025093e1
	bne      .loc_0238381C            ; 02383810 0100001a
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02383814 f058bde8
	bx       lr                       ; 02383818 1eff2fe1
.loc_0238381C:
	orrs     r5, r1, r3               ; 0238381C 035091e1
	bne      .loc_023836BC            ; 02383820 a5ffff1a
	mov      r1, r2                   ; 02383824 0210a0e1
	bl       Sub_02383A54             ; 02383828 890000eb
	cmp      r4, #0                   ; 0238382C 000054e3
	movne    r0, r1                   ; 02383830 0100a011
	mov      r1, #0                   ; 02383834 0010a0e3
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02383838 f058bde8
	bx       lr                       ; 0238383C 1eff2fe1


Sub_02383840::
; Leaf function (calls nothing)
; arm at 0x02383840, 0x70 bytes
; called from 5 known site(s)
	.arm
	eor      ip, r0, r1               ; 02383840 01c020e0
	and      ip, ip, #0x80000000      ; 02383844 02c10ce2
	cmp      r0, #0                   ; 02383848 000050e3
	rsblt    r0, r0, #0               ; 0238384C 000060b2
	addlt    ip, ip, #1               ; 02383850 01c08cb2
	cmp      r1, #0                   ; 02383854 000051e3
	rsblt    r1, r1, #0               ; 02383858 001061b2
	beq      .loc_02383A38            ; 0238385C 7500000a
	cmp      r0, r1                   ; 02383860 010050e1
	movlo    r1, r0                   ; 02383864 0010a031
	movlo    r0, #0                   ; 02383868 0000a033
	blo      .loc_02383A38            ; 0238386C 7100003a
	mov      r2, #0x1c                ; 02383870 1c20a0e3
	lsr      r3, r0, #4               ; 02383874 2032a0e1
	cmp      r1, r3, lsr #12          ; 02383878 230651e1
	suble    r2, r2, #0x10            ; 0238387C 102042d2
	lsrle    r3, r3, #0x10            ; 02383880 2338a0d1
	cmp      r1, r3, lsr #4           ; 02383884 230251e1
	suble    r2, r2, #8               ; 02383888 082042d2
	lsrle    r3, r3, #8               ; 0238388C 2334a0d1
	cmp      r1, r3                   ; 02383890 030051e1
	suble    r2, r2, #4               ; 02383894 042042d2
	lsrle    r3, r3, #4               ; 02383898 2332a0d1
	lsl      r0, r0, r2               ; 0238389C 1002a0e1
	rsb      r1, r1, #0               ; 023838A0 001061e2
	adds     r0, r0, r0               ; 023838A4 000090e0
	add      r2, r2, r2, lsl #1       ; 023838A8 822082e0
	add      pc, pc, r2, lsl #2       ; 023838AC 02f18fe0


Sub_023838B0::
; Leaf function (calls nothing)
; arm at 0x023838B0, 0x19C bytes
; called from 0 known site(s)
	.arm
	mov      r0, r0                   ; 023838B0 0000a0e1
	adcs     r3, r1, r3, lsl #1       ; 023838B4 8330b1e0
	sublo    r3, r3, r1               ; 023838B8 01304330
	adcs     r0, r0, r0               ; 023838BC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023838C0 8330b1e0
	sublo    r3, r3, r1               ; 023838C4 01304330
	adcs     r0, r0, r0               ; 023838C8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023838CC 8330b1e0
	sublo    r3, r3, r1               ; 023838D0 01304330
	adcs     r0, r0, r0               ; 023838D4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023838D8 8330b1e0
	sublo    r3, r3, r1               ; 023838DC 01304330
	adcs     r0, r0, r0               ; 023838E0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023838E4 8330b1e0
	sublo    r3, r3, r1               ; 023838E8 01304330
	adcs     r0, r0, r0               ; 023838EC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023838F0 8330b1e0
	sublo    r3, r3, r1               ; 023838F4 01304330
	adcs     r0, r0, r0               ; 023838F8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023838FC 8330b1e0
	sublo    r3, r3, r1               ; 02383900 01304330
	adcs     r0, r0, r0               ; 02383904 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383908 8330b1e0
	sublo    r3, r3, r1               ; 0238390C 01304330
	adcs     r0, r0, r0               ; 02383910 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383914 8330b1e0
	sublo    r3, r3, r1               ; 02383918 01304330
	adcs     r0, r0, r0               ; 0238391C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383920 8330b1e0
	sublo    r3, r3, r1               ; 02383924 01304330
	adcs     r0, r0, r0               ; 02383928 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0238392C 8330b1e0
	sublo    r3, r3, r1               ; 02383930 01304330
	adcs     r0, r0, r0               ; 02383934 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383938 8330b1e0
	sublo    r3, r3, r1               ; 0238393C 01304330
	adcs     r0, r0, r0               ; 02383940 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383944 8330b1e0
	sublo    r3, r3, r1               ; 02383948 01304330
	adcs     r0, r0, r0               ; 0238394C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383950 8330b1e0
	sublo    r3, r3, r1               ; 02383954 01304330
	adcs     r0, r0, r0               ; 02383958 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0238395C 8330b1e0
	sublo    r3, r3, r1               ; 02383960 01304330
	adcs     r0, r0, r0               ; 02383964 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383968 8330b1e0
	sublo    r3, r3, r1               ; 0238396C 01304330
	adcs     r0, r0, r0               ; 02383970 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383974 8330b1e0
	sublo    r3, r3, r1               ; 02383978 01304330
	adcs     r0, r0, r0               ; 0238397C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383980 8330b1e0
	sublo    r3, r3, r1               ; 02383984 01304330
	adcs     r0, r0, r0               ; 02383988 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0238398C 8330b1e0
	sublo    r3, r3, r1               ; 02383990 01304330
	adcs     r0, r0, r0               ; 02383994 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383998 8330b1e0
	sublo    r3, r3, r1               ; 0238399C 01304330
	adcs     r0, r0, r0               ; 023839A0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023839A4 8330b1e0
	sublo    r3, r3, r1               ; 023839A8 01304330
	adcs     r0, r0, r0               ; 023839AC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023839B0 8330b1e0
	sublo    r3, r3, r1               ; 023839B4 01304330
	adcs     r0, r0, r0               ; 023839B8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023839BC 8330b1e0
	sublo    r3, r3, r1               ; 023839C0 01304330
	adcs     r0, r0, r0               ; 023839C4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023839C8 8330b1e0
	sublo    r3, r3, r1               ; 023839CC 01304330
	adcs     r0, r0, r0               ; 023839D0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023839D4 8330b1e0
	sublo    r3, r3, r1               ; 023839D8 01304330
	adcs     r0, r0, r0               ; 023839DC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023839E0 8330b1e0
	sublo    r3, r3, r1               ; 023839E4 01304330
	adcs     r0, r0, r0               ; 023839E8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023839EC 8330b1e0
	sublo    r3, r3, r1               ; 023839F0 01304330
	adcs     r0, r0, r0               ; 023839F4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 023839F8 8330b1e0
	sublo    r3, r3, r1               ; 023839FC 01304330
	adcs     r0, r0, r0               ; 02383A00 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383A04 8330b1e0
	sublo    r3, r3, r1               ; 02383A08 01304330
	adcs     r0, r0, r0               ; 02383A0C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383A10 8330b1e0
	sublo    r3, r3, r1               ; 02383A14 01304330
	adcs     r0, r0, r0               ; 02383A18 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383A1C 8330b1e0
	sublo    r3, r3, r1               ; 02383A20 01304330
	adcs     r0, r0, r0               ; 02383A24 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383A28 8330b1e0
	sublo    r3, r3, r1               ; 02383A2C 01304330
	adcs     r0, r0, r0               ; 02383A30 0000b0e0
	mov      r1, r3                   ; 02383A34 0310a0e1
.loc_02383A38:
	ands     r3, ip, #0x80000000      ; 02383A38 02311ce2
	rsbne    r0, r0, #0               ; 02383A3C 00006012
	ands     r3, ip, #1               ; 02383A40 01301ce2
	rsbne    r1, r1, #0               ; 02383A44 00106112
	bx       lr                       ; 02383A48 1eff2fe1


Sub_02383A4C::
; General logic (not yet identified)
; arm at 0x02383A4C, 0x8 bytes
; called from 2 known site(s)
	.arm
	cmp      r1, #0                   ; 02383A4C 000051e3
	bxeq     lr                       ; 02383A50 1eff2f01


Sub_02383A54::
; Leaf function (calls nothing)
; arm at 0x02383A54, 0x50 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, r1                   ; 02383A54 010050e1
	movlo    r1, r0                   ; 02383A58 0010a031
	movlo    r0, #0                   ; 02383A5C 0000a033
	bxlo     lr                       ; 02383A60 1eff2f31
	mov      r2, #0x1c                ; 02383A64 1c20a0e3
	lsr      r3, r0, #4               ; 02383A68 2032a0e1
	cmp      r1, r3, lsr #12          ; 02383A6C 230651e1
	suble    r2, r2, #0x10            ; 02383A70 102042d2
	lsrle    r3, r3, #0x10            ; 02383A74 2338a0d1
	cmp      r1, r3, lsr #4           ; 02383A78 230251e1
	suble    r2, r2, #8               ; 02383A7C 082042d2
	lsrle    r3, r3, #8               ; 02383A80 2334a0d1
	cmp      r1, r3                   ; 02383A84 030051e1
	suble    r2, r2, #4               ; 02383A88 042042d2
	lsrle    r3, r3, #4               ; 02383A8C 2332a0d1
	lsl      r0, r0, r2               ; 02383A90 1002a0e1
	rsb      r1, r1, #0               ; 02383A94 001061e2
	adds     r0, r0, r0               ; 02383A98 000090e0
	add      r2, r2, r2, lsl #1       ; 02383A9C 822082e0
	add      pc, pc, r2, lsl #2       ; 02383AA0 02f18fe0


Sub_02383AA4::
; Leaf function (calls nothing)
; arm at 0x02383AA4, 0x18C bytes
; called from 0 known site(s)
	.arm
	mov      r0, r0                   ; 02383AA4 0000a0e1
	adcs     r3, r1, r3, lsl #1       ; 02383AA8 8330b1e0
	sublo    r3, r3, r1               ; 02383AAC 01304330
	adcs     r0, r0, r0               ; 02383AB0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383AB4 8330b1e0
	sublo    r3, r3, r1               ; 02383AB8 01304330
	adcs     r0, r0, r0               ; 02383ABC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383AC0 8330b1e0
	sublo    r3, r3, r1               ; 02383AC4 01304330
	adcs     r0, r0, r0               ; 02383AC8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383ACC 8330b1e0
	sublo    r3, r3, r1               ; 02383AD0 01304330
	adcs     r0, r0, r0               ; 02383AD4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383AD8 8330b1e0
	sublo    r3, r3, r1               ; 02383ADC 01304330
	adcs     r0, r0, r0               ; 02383AE0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383AE4 8330b1e0
	sublo    r3, r3, r1               ; 02383AE8 01304330
	adcs     r0, r0, r0               ; 02383AEC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383AF0 8330b1e0
	sublo    r3, r3, r1               ; 02383AF4 01304330
	adcs     r0, r0, r0               ; 02383AF8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383AFC 8330b1e0
	sublo    r3, r3, r1               ; 02383B00 01304330
	adcs     r0, r0, r0               ; 02383B04 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B08 8330b1e0
	sublo    r3, r3, r1               ; 02383B0C 01304330
	adcs     r0, r0, r0               ; 02383B10 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B14 8330b1e0
	sublo    r3, r3, r1               ; 02383B18 01304330
	adcs     r0, r0, r0               ; 02383B1C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B20 8330b1e0
	sublo    r3, r3, r1               ; 02383B24 01304330
	adcs     r0, r0, r0               ; 02383B28 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B2C 8330b1e0
	sublo    r3, r3, r1               ; 02383B30 01304330
	adcs     r0, r0, r0               ; 02383B34 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B38 8330b1e0
	sublo    r3, r3, r1               ; 02383B3C 01304330
	adcs     r0, r0, r0               ; 02383B40 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B44 8330b1e0
	sublo    r3, r3, r1               ; 02383B48 01304330
	adcs     r0, r0, r0               ; 02383B4C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B50 8330b1e0
	sublo    r3, r3, r1               ; 02383B54 01304330
	adcs     r0, r0, r0               ; 02383B58 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B5C 8330b1e0
	sublo    r3, r3, r1               ; 02383B60 01304330
	adcs     r0, r0, r0               ; 02383B64 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B68 8330b1e0
	sublo    r3, r3, r1               ; 02383B6C 01304330
	adcs     r0, r0, r0               ; 02383B70 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B74 8330b1e0
	sublo    r3, r3, r1               ; 02383B78 01304330
	adcs     r0, r0, r0               ; 02383B7C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B80 8330b1e0
	sublo    r3, r3, r1               ; 02383B84 01304330
	adcs     r0, r0, r0               ; 02383B88 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B8C 8330b1e0
	sublo    r3, r3, r1               ; 02383B90 01304330
	adcs     r0, r0, r0               ; 02383B94 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383B98 8330b1e0
	sublo    r3, r3, r1               ; 02383B9C 01304330
	adcs     r0, r0, r0               ; 02383BA0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383BA4 8330b1e0
	sublo    r3, r3, r1               ; 02383BA8 01304330
	adcs     r0, r0, r0               ; 02383BAC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383BB0 8330b1e0
	sublo    r3, r3, r1               ; 02383BB4 01304330
	adcs     r0, r0, r0               ; 02383BB8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383BBC 8330b1e0
	sublo    r3, r3, r1               ; 02383BC0 01304330
	adcs     r0, r0, r0               ; 02383BC4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383BC8 8330b1e0
	sublo    r3, r3, r1               ; 02383BCC 01304330
	adcs     r0, r0, r0               ; 02383BD0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383BD4 8330b1e0
	sublo    r3, r3, r1               ; 02383BD8 01304330
	adcs     r0, r0, r0               ; 02383BDC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383BE0 8330b1e0
	sublo    r3, r3, r1               ; 02383BE4 01304330
	adcs     r0, r0, r0               ; 02383BE8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383BEC 8330b1e0
	sublo    r3, r3, r1               ; 02383BF0 01304330
	adcs     r0, r0, r0               ; 02383BF4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383BF8 8330b1e0
	sublo    r3, r3, r1               ; 02383BFC 01304330
	adcs     r0, r0, r0               ; 02383C00 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383C04 8330b1e0
	sublo    r3, r3, r1               ; 02383C08 01304330
	adcs     r0, r0, r0               ; 02383C0C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383C10 8330b1e0
	sublo    r3, r3, r1               ; 02383C14 01304330
	adcs     r0, r0, r0               ; 02383C18 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02383C1C 8330b1e0
	sublo    r3, r3, r1               ; 02383C20 01304330
	adcs     r0, r0, r0               ; 02383C24 0000b0e0
	mov      r1, r3                   ; 02383C28 0310a0e1
	bx       lr                       ; 02383C2C 1eff2fe1


Irq_02383C30::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02383C30, 0x54 bytes, class: irq
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02383C30 00402de9
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 02383C34 01c3a0e3
	; HW: IME/IE/IF interrupt regs
	add      ip, ip, #0x210           ; 02383C38 21ce8ce2
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [ip, #-8]            ; 02383C3C 08101ce5
	cmp      r1, #0                   ; 02383C40 000051e3
	ldmeq    sp!, {pc}                ; 02383C44 0080bd08
	ldm      ip, {r1, r2}             ; 02383C48 06009ce8
	ands     r1, r1, r2               ; 02383C4C 021011e0
	ldmeq    sp!, {pc}                ; 02383C50 0080bd08
	mov      r3, #1                   ; 02383C54 0130a0e3
	mov      r0, #0                   ; 02383C58 0000a0e3
.loc_02383C5C:
	ands     r2, r1, r3, lsl r0       ; 02383C5C 132011e0
	addeq    r0, r0, #1               ; 02383C60 01008002
	beq      .loc_02383C5C            ; 02383C64 fcffff0a
	str      r2, [ip, #4]             ; 02383C68 04208ce5
	ldr      r1, [pc, #8]             ; 02383C6C 08109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 02383C70 000191e7
	ldr      lr, [pc, #4]             ; 02383C74 04e09fe5
	bx       r0                       ; 02383C78 10ff2fe1
	.word    0x03807AD8          ; 02383C7C
	.word    0x037FB9A0          ; 02383C80


Sub_02383C84::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02383C84, 0xC4 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #0x118]         ; 02383C84 18c19fe5
	mov      r3, #0                   ; 02383C88 0030a0e3
	ldr      ip, [ip]                 ; 02383C8C 00c09ce5
	mov      r2, #1                   ; 02383C90 0120a0e3
	cmp      ip, #0                   ; 02383C94 00005ce3
	beq      .loc_02383CD4            ; 02383C98 0d00000a
.loc_02383C9C:
	str      r2, [ip, #0x48]          ; 02383C9C 48208ce5
	str      r3, [ip, #0x5c]          ; 02383CA0 5c308ce5
	str      r3, [ip, #0x60]          ; 02383CA4 60308ce5
	ldr      r0, [ip, #0x64]          ; 02383CA8 64009ce5
	str      r3, [ip, #0x64]          ; 02383CAC 64308ce5
	mov      ip, r0                   ; 02383CB0 00c0a0e1
	cmp      ip, #0                   ; 02383CB4 00005ce3
	bne      .loc_02383C9C            ; 02383CB8 f7ffff1a
	ldr      ip, [pc, #0xe0]          ; 02383CBC e0c09fe5
	str      r3, [ip]                 ; 02383CC0 00308ce5
	str      r3, [ip, #4]             ; 02383CC4 04308ce5
	ldr      ip, [pc, #0xd8]          ; 02383CC8 d8c09fe5
	mov      r1, #1                   ; 02383CCC 0110a0e3
	strh     r1, [ip]                 ; 02383CD0 b010cce1
.loc_02383CD4:
	ldr      ip, [pc, #0xcc]          ; 02383CD4 ccc09fe5
	ldrh     r1, [ip]                 ; 02383CD8 b010dce1
	cmp      r1, #0                   ; 02383CDC 000051e3
	popeq    {pc}                     ; 02383CE0 04f09d04
	mov      r1, #0                   ; 02383CE4 0010a0e3
	strh     r1, [ip]                 ; 02383CE8 b010cce1
	mov      r3, #0xd2                ; 02383CEC d230a0e3
	msr      cpsr_c, r3               ; 02383CF0 03f021e1
	add      r2, ip, #8               ; 02383CF4 08208ce2
	ldr      r1, [r2]                 ; 02383CF8 001092e5
.loc_02383CFC:
	cmp      r1, #0                   ; 02383CFC 000051e3
	ldrhne   r0, [r1, #0x48]          ; 02383D00 b804d111
	cmpne    r0, #1                   ; 02383D04 01005013
	ldrne    r1, [r1, #0x4c]          ; 02383D08 4c109115
	bne      .loc_02383CFC            ; 02383D0C faffff1a
	cmp      r1, #0                   ; 02383D10 000051e3
	bne      .loc_02383D24            ; 02383D14 0200001a
.loc_02383D18:
	mov      r3, #0x92                ; 02383D18 9230a0e3
	msr      cpsr_c, r3               ; 02383D1C 03f021e1
	pop      {pc}                     ; 02383D20 04f09de4
.loc_02383D24:
	ldr      r0, [ip, #4]             ; 02383D24 04009ce5
	cmp      r1, r0                   ; 02383D28 000051e1
	beq      .loc_02383D18            ; 02383D2C f9ffff0a
	ldr      r3, [ip, #0xc]           ; 02383D30 0c309ce5
	cmp      r3, #0                   ; 02383D34 000053e3
	beq      .loc_02383D4C            ; 02383D38 0300000a
	push     {r0, r1, ip}             ; 02383D3C 03102de9
	mov      lr, pc                   ; 02383D40 0fe0a0e1
	bx       r3                       ; 02383D44 13ff2fe1


Sub_02383D48::
; Leaf function (calls nothing)
; arm at 0x02383D48, 0x64 bytes
; called from 0 known site(s)
	.arm
	pop      {r0, r1, ip}             ; 02383D48 0310bde8
.loc_02383D4C:
	str      r1, [ip, #4]             ; 02383D4C 04108ce5
	mrs      r2, spsr                 ; 02383D50 00204fe1
	str      r2, [r0, #0]!            ; 02383D54 0020a0e5
	ldmib    sp!, {r2, r3}            ; 02383D58 0c00bde9
	stmib    r0!, {r2, r3}            ; 02383D5C 0c00a0e9
	ldmib    sp!, {r2, r3, ip, lr}    ; 02383D60 0c50bde9
	stmib    r0, {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} ^ ; 02383D64 fc7fc0e9
	add      r0, r0, #0x34            ; 02383D68 340080e2
	stmib    r0!, {lr}                ; 02383D6C 0040a0e9
	mov      r3, #0xd3                ; 02383D70 d330a0e3
	msr      cpsr_c, r3               ; 02383D74 03f021e1
	stmib    r0!, {sp}                ; 02383D78 0020a0e9
	ldr      sp, [r1, #0x44]          ; 02383D7C 44d091e5
	mov      r3, #0xd2                ; 02383D80 d230a0e3
	msr      cpsr_c, r3               ; 02383D84 03f021e1
	ldr      r2, [r1, #0]!            ; 02383D88 0020b1e5
	msr      spsr_fc, r2              ; 02383D8C 02f069e1
	ldr      lr, [r1, #0x40]          ; 02383D90 40e091e5
	ldmib    r1, {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} ^ ; 02383D94 ff7fd1e9
	mov      r0, r0                   ; 02383D98 0000a0e1
	stmda    sp!, {r0, r1, r2, r3, ip, lr} ; 02383D9C 0f502de8
	ldm      sp!, {pc}                ; 02383DA0 0080bde8
	.word    0x03807BEC          ; 02383DA4
	.word    0x03807C84          ; 02383DA8


Thunk_02383DAC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02383DAC, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 02383DAC 1eff2fe1


Irq_02383DB0::
; Uses multiply instructions
; arm at 0x02383DB0, 0x8C bytes, class: irq
; calls: IrqDisableMask
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02383DB0 38402de9
	mov      r1, #0xc                 ; 02383DB4 0c10a0e3
	mul      r5, r0, r1               ; 02383DB8 900105e0
	ldr      r2, [pc, #0x64]          ; 02383DBC 64209fe5
	ldr      r3, [pc, #0x64]          ; 02383DC0 64309fe5
	lsl      r4, r0, #1               ; 02383DC4 8040a0e1
	ldr      r1, [r2, r5]             ; 02383DC8 051092e7
	mov      r0, #0                   ; 02383DCC 0000a0e3
	ldrh     r3, [r3, r4]             ; 02383DD0 b43093e1
	mov      r4, #1                   ; 02383DD4 0140a0e3
	str      r0, [r2, r5]             ; 02383DD8 050082e7
	cmp      r1, #0                   ; 02383DDC 000051e3
	lsl      r4, r4, r3               ; 02383DE0 1443a0e1
	beq      .loc_02383DF8            ; 02383DE4 0300000a
	ldr      r0, [pc, #0x40]          ; 02383DE8 40009fe5
	ldr      r0, [r0, r5]             ; 02383DEC 050090e7
	mov      lr, pc                   ; 02383DF0 0fe0a0e1
	bx       r1                       ; 02383DF4 11ff2fe1
.loc_02383DF8:
	ldr      r2, [pc, #0x34]          ; 02383DF8 34209fe5
	ldr      r0, [pc, #0x34]          ; 02383DFC 34009fe5
	ldr      r1, [r2]                 ; 02383E00 001092e5
	orr      r1, r1, r4               ; 02383E04 041081e1
	str      r1, [r2]                 ; 02383E08 001082e5
	ldr      r0, [r0, r5]             ; 02383E0C 050090e7
	cmp      r0, #0                   ; 02383E10 000050e3
	bne      .loc_02383E20            ; 02383E14 0100001a
	mov      r0, r4                   ; 02383E18 0400a0e1
	bl       IrqDisableMask           ; 02383E1C 9d0000eb
.loc_02383E20:
	pop      {r3, r4, r5, lr}         ; 02383E20 3840bde8
	bx       lr                       ; 02383E24 1eff2fe1
	.word    0x03807BF4          ; 02383E28
	.word    0x03807AC4          ; 02383E2C
	.word    0x03807BFC          ; 02383E30
	.word    0x0380FFF8          ; 02383E34
	.word    0x03807BF8          ; 02383E38


Thunk_02383E3C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02383E3C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #4]             ; 02383E3C 04c09fe5
	mov      r0, #0                   ; 02383E40 0000a0e3
	bx       ip                       ; 02383E44 1cff2fe1
	.word    0x037FBACC          ; 02383E48


Thunk_02383E4C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02383E4C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #4]             ; 02383E4C 04c09fe5
	mov      r0, #1                   ; 02383E50 0100a0e3
	bx       ip                       ; 02383E54 1cff2fe1
	.word    0x037FBACC          ; 02383E58


Thunk_02383E5C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02383E5C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #4]             ; 02383E5C 04c09fe5
	mov      r0, #2                   ; 02383E60 0200a0e3
	bx       ip                       ; 02383E64 1cff2fe1
	.word    0x037FBACC          ; 02383E68


Thunk_02383E6C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02383E6C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #4]             ; 02383E6C 04c09fe5
	mov      r0, #3                   ; 02383E70 0300a0e3
	bx       ip                       ; 02383E74 1cff2fe1
	.word    0x037FBACC          ; 02383E78


Thunk_02383E7C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02383E7C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #4]             ; 02383E7C 04c09fe5
	mov      r0, #4                   ; 02383E80 0400a0e3
	bx       ip                       ; 02383E84 1cff2fe1
	.word    0x037FBACC          ; 02383E88


Thunk_02383E8C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02383E8C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #4]             ; 02383E8C 04c09fe5
	mov      r0, #5                   ; 02383E90 0500a0e3
	bx       ip                       ; 02383E94 1cff2fe1
	.word    0x037FBACC          ; 02383E98


Thunk_02383E9C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02383E9C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #4]             ; 02383E9C 04c09fe5
	mov      r0, #6                   ; 02383EA0 0600a0e3
	bx       ip                       ; 02383EA4 1cff2fe1
	.word    0x037FBACC          ; 02383EA8


Thunk_02383EAC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02383EAC, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #4]             ; 02383EAC 04c09fe5
	mov      r0, #7                   ; 02383EB0 0700a0e3
	bx       ip                       ; 02383EB4 1cff2fe1
	.word    0x037FBACC          ; 02383EB8


Sub_02383EBC::
; Leaf function (calls nothing)
; arm at 0x02383EBC, 0x50 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02383EBC 08402de9
	ldr      r2, [pc, #0x38]          ; 02383EC0 38209fe5
	ldr      r0, [pc, #0x38]          ; 02383EC4 38009fe5
	ldr      r1, [r2]                 ; 02383EC8 001092e5
	ldr      r3, [r0, #0x60]          ; 02383ECC 603090e5
	add      r0, r1, #1               ; 02383ED0 010081e2
	str      r0, [r2]                 ; 02383ED4 000082e5
	cmp      r3, #0                   ; 02383ED8 000053e3
	beq      .loc_02383EE8            ; 02383EDC 0100000a
	mov      lr, pc                   ; 02383EE0 0fe0a0e1
	bx       r3                       ; 02383EE4 13ff2fe1
.loc_02383EE8:
	ldr      r1, [pc, #0x18]          ; 02383EE8 18109fe5
	ldr      r0, [r1]                 ; 02383EEC 000091e5
	orr      r0, r0, #1               ; 02383EF0 010080e3
	str      r0, [r1]                 ; 02383EF4 000081e5
	pop      {r3, lr}                 ; 02383EF8 0840bde8
	bx       lr                       ; 02383EFC 1eff2fe1
	.word    0x02FFFC3C          ; 02383F00
	.word    0x03807BF4          ; 02383F04
	.word    0x0380FFF8          ; 02383F08


Sub_02383F0C::
; Leaf function (calls nothing)
; arm at 0x02383F0C, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02383F0C 14009fe5
	mov      r2, #0                   ; 02383F10 0020a0e3
	str      r2, [r0, #4]             ; 02383F14 042080e5
	ldr      r1, [pc, #0xc]           ; 02383F18 0c109fe5
	str      r2, [r0]                 ; 02383F1C 002080e5
	str      r2, [r1]                 ; 02383F20 002081e5
	bx       lr                       ; 02383F24 1eff2fe1
	.word    0x03807BEC          ; 02383F28
	.word    0x02FFFC3C          ; 02383F2C


Memcpy_02383F30::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02383F30, 0x9C bytes, class: memcpy
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02383F30 f0472de9
	ldr      r4, [pc, #0x84]          ; 02383F34 84409fe5
	mov      r8, #0                   ; 02383F38 0080a0e3
	mov      r2, #0xc                 ; 02383F3C 0c20a0e3
	ldr      r5, [pc, #0x7c]          ; 02383F40 7c509fe5
	ldr      r7, [pc, #0x7c]          ; 02383F44 7c709fe5
	mov      lr, r8                   ; 02383F48 08e0a0e1
	mov      sb, r8                   ; 02383F4C 0890a0e1
	mov      ip, #1                   ; 02383F50 01c0a0e3
	mov      r3, r2                   ; 02383F54 0230a0e1
.loc_02383F58:
	tst      r0, #1                   ; 02383F58 010010e3
	beq      .loc_02383FA8            ; 02383F5C 1100000a
	mov      sl, r8                   ; 02383F60 08a0a0e1
	cmp      sb, #8                   ; 02383F64 080059e3
	blt      .loc_02383F7C            ; 02383F68 030000ba
	cmp      sb, #0xb                 ; 02383F6C 0b0059e3
	suble    r6, sb, #8               ; 02383F70 086049d2
	mlale    sl, r6, r3, r7           ; 02383F74 96732ad0
	ble      .loc_02383FA0            ; 02383F78 080000da
.loc_02383F7C:
	cmp      sb, #3                   ; 02383F7C 030059e3
	blt      .loc_02383F94            ; 02383F80 030000ba
	cmp      sb, #6                   ; 02383F84 060059e3
	addle    r6, sb, #1               ; 02383F88 016089d2
	mlale    sl, r6, r2, r7           ; 02383F8C 96722ad0
	ble      .loc_02383FA0            ; 02383F90 020000da
.loc_02383F94:
	cmp      sb, #0                   ; 02383F94 000059e3
	strne    r1, [r4, sb, lsl #2]     ; 02383F98 09118417
	moveq    sl, r5                   ; 02383F9C 05a0a001
.loc_02383FA0:
	cmp      sl, #0                   ; 02383FA0 00005ae3
	stmne    sl, {r1, ip, lr}         ; 02383FA4 02508a18
.loc_02383FA8:
	add      sb, sb, #1               ; 02383FA8 019089e2
	cmp      sb, #0x19                ; 02383FAC 190059e3
	lsr      r0, r0, #1               ; 02383FB0 a000a0e1
	blt      .loc_02383F58            ; 02383FB4 e7ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 02383FB8 f047bde8
	bx       lr                       ; 02383FBC 1eff2fe1
	.word    0x03807AD8          ; 02383FC0
	.word    0x03807C54          ; 02383FC4
	.word    0x03807BF4          ; 02383FC8


Irq_02383FCC::
; Uses multiply instructions
; arm at 0x02383FCC, 0x48 bytes, class: irq
; calls: IrqEnableMask
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02383FCC 38402de9
	mov      r3, #0xc                 ; 02383FD0 0c30a0e3
	mul      r5, r0, r3               ; 02383FD4 900305e0
	ldr      r4, [pc, #0x28]          ; 02383FD8 28409fe5
	ldr      r3, [pc, #0x28]          ; 02383FDC 28309fe5
	str      r1, [r4, r5]             ; 02383FE0 051084e7
	add      r0, r0, #3               ; 02383FE4 030080e2
	mov      r4, #1                   ; 02383FE8 0140a0e3
	lsl      r0, r4, r0               ; 02383FEC 1400a0e1
	str      r2, [r3, r5]             ; 02383FF0 052083e7
	bl       IrqEnableMask            ; 02383FF4 190000eb
	ldr      r0, [pc, #0x10]          ; 02383FF8 10009fe5
	str      r4, [r0, r5]             ; 02383FFC 054080e7
	pop      {r3, r4, r5, lr}         ; 02384000 3840bde8
	bx       lr                       ; 02384004 1eff2fe1
	.word    0x03807C24          ; 02384008
	.word    0x03807C2C          ; 0238400C
	.word    0x03807C28          ; 02384010


Irq_02384014::
; Accesses hardware: IME/IE/IF interrupt regs
; arm at 0x02384014, 0x34 bytes, class: irq
; calls: Irq_02384048
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02384014 10402de9
	mov      r4, r0                   ; 02384018 0040a0e1
	bl       Irq_02384048             ; 0238401C 090000eb
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [pc, #0x1c]          ; 02384020 1c109fe5
	; HW: IME/IE/IF interrupt regs
	ldr      r3, [r1]                 ; 02384024 003091e5
	sub      r2, r1, #8               ; 02384028 082041e2
	; HW: IME/IE/IF interrupt regs
	str      r4, [r1]                 ; 0238402C 004081e5
	ldrh     r1, [r2]                 ; 02384030 b010d2e1
	strh     r0, [r2]                 ; 02384034 b000c2e1
	mov      r0, r3                   ; 02384038 0300a0e1
	pop      {r4, lr}                 ; 0238403C 1040bde8
	bx       lr                       ; 02384040 1eff2fe1
	; HW: IME/IE/IF interrupt regs
	.word    0x04000210          ; 02384044


Irq_02384048::
; Accesses hardware: IME/IE/IF interrupt regs
; Leaf function (calls nothing)
; arm at 0x02384048, 0x18 bytes, class: irq
; called from 4 known site(s)
	.arm
	; HW: IME/IE/IF interrupt regs
	ldr      r2, [pc, #0xc]           ; 02384048 0c209fe5
	mov      r1, #0                   ; 0238404C 0010a0e3
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r2]                 ; 02384050 b000d2e1
	; HW: IME/IE/IF interrupt regs
	strh     r1, [r2]                 ; 02384054 b010c2e1
	bx       lr                       ; 02384058 1eff2fe1
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 0238405C


IrqEnableMask::
; Accesses hardware: IME/IE/IF interrupt regs
; arm at 0x02384060, 0x38 bytes, class: irq
; calls: Irq_02384048
; called from 16 known site(s)
	.arm
	push     {r4, lr}                 ; 02384060 10402de9
	mov      r4, r0                   ; 02384064 0040a0e1
	bl       Irq_02384048             ; 02384068 f6ffffeb
	; HW: IME/IE/IF interrupt regs
	ldr      ip, [pc, #0x20]          ; 0238406C 20c09fe5
	; HW: IME/IE/IF interrupt regs
	ldr      r3, [ip]                 ; 02384070 00309ce5
	sub      r2, ip, #8               ; 02384074 08204ce2
	orr      r1, r3, r4               ; 02384078 041083e1
	; HW: IME/IE/IF interrupt regs
	str      r1, [ip]                 ; 0238407C 00108ce5
	ldrh     r1, [r2]                 ; 02384080 b010d2e1
	strh     r0, [r2]                 ; 02384084 b000c2e1
	mov      r0, r3                   ; 02384088 0300a0e1
	pop      {r4, lr}                 ; 0238408C 1040bde8
	bx       lr                       ; 02384090 1eff2fe1
	; HW: IME/IE/IF interrupt regs
	.word    0x04000210          ; 02384094


IrqDisableMask::
; Accesses hardware: IME/IE/IF interrupt regs
; arm at 0x02384098, 0x3C bytes, class: irq
; calls: Irq_02384048
; called from 14 known site(s)
	.arm
	push     {r4, lr}                 ; 02384098 10402de9
	mov      r4, r0                   ; 0238409C 0040a0e1
	bl       Irq_02384048             ; 023840A0 e8ffffeb
	; HW: IME/IE/IF interrupt regs
	ldr      ip, [pc, #0x24]          ; 023840A4 24c09fe5
	mvn      r1, r4                   ; 023840A8 0410e0e1
	; HW: IME/IE/IF interrupt regs
	ldr      r3, [ip]                 ; 023840AC 00309ce5
	sub      r2, ip, #8               ; 023840B0 08204ce2
	and      r1, r3, r1               ; 023840B4 011003e0
	; HW: IME/IE/IF interrupt regs
	str      r1, [ip]                 ; 023840B8 00108ce5
	ldrh     r1, [r2]                 ; 023840BC b010d2e1
	strh     r0, [r2]                 ; 023840C0 b000c2e1
	mov      r0, r3                   ; 023840C4 0300a0e1
	pop      {r4, lr}                 ; 023840C8 1040bde8
	bx       lr                       ; 023840CC 1eff2fe1
	; HW: IME/IE/IF interrupt regs
	.word    0x04000210          ; 023840D0


Irq_023840D4::
; Accesses hardware: IME/IE/IF interrupt regs
; arm at 0x023840D4, 0x34 bytes, class: irq
; calls: Irq_02384048
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 023840D4 10402de9
	mov      r4, r0                   ; 023840D8 0040a0e1
	bl       Irq_02384048             ; 023840DC d9ffffeb
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [pc, #0x1c]          ; 023840E0 1c109fe5
	; HW: IME/IE/IF interrupt regs
	ldr      r3, [r1]                 ; 023840E4 003091e5
	sub      r2, r1, #0xc             ; 023840E8 0c2041e2
	; HW: IME/IE/IF interrupt regs
	str      r4, [r1]                 ; 023840EC 004081e5
	ldrh     r1, [r2]                 ; 023840F0 b010d2e1
	strh     r0, [r2]                 ; 023840F4 b000c2e1
	mov      r0, r3                   ; 023840F8 0300a0e1
	pop      {r4, lr}                 ; 023840FC 1040bde8
	bx       lr                       ; 02384100 1eff2fe1
	; HW: IME/IE/IF interrupt regs
	.word    0x04000214          ; 02384104


Arm7Sub_02384108::
; Thunk/veneer: forwards control to another routine
; arm at 0x02384108, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02384108 04009fe5
	ldrh     r0, [r0]                 ; 0238410C b000d0e1
	bx       lr                       ; 02384110 1eff2fe1
	.word    0x03807C60          ; 02384114


Sub_02384118::
; General logic (not yet identified)
; arm at 0x02384118, 0x34 bytes
; calls: OsHaltForever
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02384118 08402de9
	and      r0, r1, #0x7f00          ; 0238411C 7f0c01e2
	lsl      r0, r0, #8               ; 02384120 0004a0e1
	lsr      r0, r0, #0x10            ; 02384124 2008a0e1
	cmp      r0, #0x10                ; 02384128 100050e3
	ldreq    r0, [pc, #0x14]          ; 0238412C 14009f05
	moveq    r1, #1                   ; 02384130 0110a003
	strheq   r1, [r0]                 ; 02384134 b010c001
	beq      .loc_02384140            ; 02384138 0000000a
	bl       OsHaltForever            ; 0238413C e90900eb
.loc_02384140:
	pop      {r3, lr}                 ; 02384140 0840bde8
	bx       lr                       ; 02384144 1eff2fe1
	.word    0x03807C60          ; 02384148

