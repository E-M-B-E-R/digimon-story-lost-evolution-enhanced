; wifi_hw/wifi_hw_0239C1A4.s  0x0239C1A4-0x0239CEE4  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_0239C1A4::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239C1A4, 0x188 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0239C1A4 08402de9
	; HW: WiFi hardware
	ldr      lr, [pc, #0x168]         ; 0239C1A8 68e19fe5
	mov      r0, #0                   ; 0239C1AC 0000a0e3
	ldr      r3, [pc, #0x164]         ; 0239C1B0 64319fe5
	mov      r2, r0                   ; 0239C1B4 0020a0e1
.loc_0239C1B8:
	sub      r1, r3, #1               ; 0239C1B8 011043e2
	mov      ip, r3                   ; 0239C1BC 03c0a0e1
	lsl      r1, r1, #0x10            ; 0239C1C0 0118a0e1
	add      r2, r2, #2               ; 0239C1C4 022082e2
	cmp      r2, #0x2000              ; 0239C1C8 020a52e3
	lsr      r3, r1, #0x10            ; 0239C1CC 2138a0e1
	; HW: WiFi hardware
	strh     ip, [lr], #2             ; 0239C1D0 b2c0cee0
	blo      .loc_0239C1B8            ; 0239C1D4 f7ffff3a
	; HW: WiFi hardware
	ldr      r2, [pc, #0x138]         ; 0239C1D8 38219fe5
	ldr      r3, [pc, #0x138]         ; 0239C1DC 38319fe5
	mov      ip, #0                   ; 0239C1E0 00c0a0e3
	b        .loc_0239C214            ; 0239C1E4 0a0000ea
.loc_0239C1E8:
	; HW: WiFi hardware
	ldrh     r1, [r2]                 ; 0239C1E8 b010d2e1
	cmp      r1, r3                   ; 0239C1EC 030051e1
	beq      .loc_0239C200            ; 0239C1F0 0200000a
	cmp      r0, #0x20                ; 0239C1F4 200050e3
	add      r0, r0, #1               ; 0239C1F8 010080e2
	bhi      .loc_0239C2F4            ; 0239C1FC 3c00008a
.loc_0239C200:
	sub      r1, r3, #1               ; 0239C200 011043e2
	lsl      r1, r1, #0x10            ; 0239C204 0118a0e1
	add      ip, ip, #2               ; 0239C208 02c08ce2
	; HW: WiFi hardware
	add      r2, r2, #2               ; 0239C20C 022082e2
	lsr      r3, r1, #0x10            ; 0239C210 2138a0e1
.loc_0239C214:
	cmp      ip, #0x2000              ; 0239C214 020a5ce3
	blo      .loc_0239C1E8            ; 0239C218 f2ffff3a
	; HW: WiFi hardware
	ldr      r2, [pc, #0xf4]          ; 0239C21C f4209fe5
	ldr      r3, [pc, #0xf8]          ; 0239C220 f8309fe5
	mov      ip, #0                   ; 0239C224 00c0a0e3
.loc_0239C228:
	mvn      r1, r3                   ; 0239C228 0310e0e1
	add      ip, ip, #2               ; 0239C22C 02c08ce2
	lsl      r1, r1, #0x10            ; 0239C230 0118a0e1
	; HW: WiFi hardware
	strh     r3, [r2], #2             ; 0239C234 b230c2e0
	cmp      ip, #0x2000              ; 0239C238 020a5ce3
	lsr      r3, r1, #0x10            ; 0239C23C 2138a0e1
	blo      .loc_0239C228            ; 0239C240 f8ffff3a
	; HW: WiFi hardware
	ldr      r2, [pc, #0xcc]          ; 0239C244 cc209fe5
	ldr      r3, [pc, #0xd0]          ; 0239C248 d0309fe5
	mov      ip, #0                   ; 0239C24C 00c0a0e3
	b        .loc_0239C280            ; 0239C250 0a0000ea
.loc_0239C254:
	; HW: WiFi hardware
	ldrh     r1, [r2]                 ; 0239C254 b010d2e1
	cmp      r1, r3                   ; 0239C258 030051e1
	beq      .loc_0239C26C            ; 0239C25C 0200000a
	cmp      r0, #0x20                ; 0239C260 200050e3
	add      r0, r0, #1               ; 0239C264 010080e2
	bhi      .loc_0239C2F4            ; 0239C268 2100008a
.loc_0239C26C:
	mvn      r1, r3                   ; 0239C26C 0310e0e1
	lsl      r1, r1, #0x10            ; 0239C270 0118a0e1
	add      ip, ip, #2               ; 0239C274 02c08ce2
	; HW: WiFi hardware
	add      r2, r2, #2               ; 0239C278 022082e2
	lsr      r3, r1, #0x10            ; 0239C27C 2138a0e1
.loc_0239C280:
	cmp      ip, #0x2000              ; 0239C280 020a5ce3
	blo      .loc_0239C254            ; 0239C284 f2ffff3a
	; HW: WiFi hardware
	ldr      r2, [pc, #0x88]          ; 0239C288 88209fe5
	ldr      r3, [pc, #0x90]          ; 0239C28C 90309fe5
	mov      ip, #0                   ; 0239C290 00c0a0e3
.loc_0239C294:
	mvn      r1, r3                   ; 0239C294 0310e0e1
	add      ip, ip, #2               ; 0239C298 02c08ce2
	lsl      r1, r1, #0x10            ; 0239C29C 0118a0e1
	; HW: WiFi hardware
	strh     r3, [r2], #2             ; 0239C2A0 b230c2e0
	cmp      ip, #0x2000              ; 0239C2A4 020a5ce3
	lsr      r3, r1, #0x10            ; 0239C2A8 2138a0e1
	blo      .loc_0239C294            ; 0239C2AC f8ffff3a
	; HW: WiFi hardware
	ldr      r2, [pc, #0x60]          ; 0239C2B0 60209fe5
	ldr      r3, [pc, #0x68]          ; 0239C2B4 68309fe5
	mov      ip, #0                   ; 0239C2B8 00c0a0e3
	b        .loc_0239C2EC            ; 0239C2BC 0a0000ea
.loc_0239C2C0:
	; HW: WiFi hardware
	ldrh     r1, [r2]                 ; 0239C2C0 b010d2e1
	cmp      r1, r3                   ; 0239C2C4 030051e1
	beq      .loc_0239C2D8            ; 0239C2C8 0200000a
	cmp      r0, #0x20                ; 0239C2CC 200050e3
	add      r0, r0, #1               ; 0239C2D0 010080e2
	bhi      .loc_0239C2F4            ; 0239C2D4 0600008a
.loc_0239C2D8:
	mvn      r1, r3                   ; 0239C2D8 0310e0e1
	lsl      r1, r1, #0x10            ; 0239C2DC 0118a0e1
	add      ip, ip, #2               ; 0239C2E0 02c08ce2
	; HW: WiFi hardware
	add      r2, r2, #2               ; 0239C2E4 022082e2
	lsr      r3, r1, #0x10            ; 0239C2E8 2138a0e1
.loc_0239C2EC:
	cmp      ip, #0x2000              ; 0239C2EC 020a5ce3
	blo      .loc_0239C2C0            ; 0239C2F0 f2ffff3a
.loc_0239C2F4:
	cmp      r0, #0                   ; 0239C2F4 000050e3
	ldrne    r0, [pc, #0x28]          ; 0239C2F8 28009f15
	ldrne    r0, [r0]                 ; 0239C2FC 00009015
	addne    r0, r0, #0x300           ; 0239C300 030c8012
	ldrhne   r1, [r0, #0x3e]          ; 0239C304 be13d011
	orrne    r1, r1, #2               ; 0239C308 02108113
	strhne   r1, [r0, #0x3e]          ; 0239C30C be13c011
	pop      {r3, lr}                 ; 0239C310 0840bde8
	bx       lr                       ; 0239C314 1eff2fe1
	; HW: WiFi hardware
	.word    0x04804000          ; 0239C318
	.word    0x0000FFFF          ; 0239C31C
	.word    0x00005A5A          ; 0239C320
	.word    0x0000A5A5          ; 0239C324
	.word    0x0380FFF4          ; 0239C328


WifiHw_0239C32C::
; Contains a loop
; arm at 0x0239C32C, 0x2D8 bytes, class: wifi_hw
; calls: WifiHw_0239B420, WifiHw_0239B3FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0239C32C f84f2de9
	ldr      r0, [pc, #0x2c0]         ; 0239C330 c0029fe5
	mov      fp, #0                   ; 0239C334 00b0a0e3
	ldr      r0, [r0]                 ; 0239C338 000090e5
	ldr      sl, [pc, #0x2b8]         ; 0239C33C b8a29fe5
	add      r0, r0, #0x500           ; 0239C340 050c80e2
	ldrh     r0, [r0, #0xfc]          ; 0239C344 bc0fd0e1
	mov      r5, #0xff                ; 0239C348 ff50a0e3
	cmp      r0, #5                   ; 0239C34C 050050e3
	ldrne    sl, [pc, #0x2a8]         ; 0239C350 a8a29f15
	mov      r7, fp                   ; 0239C354 0b70a0e1
	mov      r6, #0                   ; 0239C358 0060a0e3
	mvn      r4, #0                   ; 0239C35C 0040e0e3
	b        .loc_0239C380            ; 0239C360 060000ea
.loc_0239C364:
	mov      r0, r6                   ; 0239C364 0600a0e1
	mov      r1, r5                   ; 0239C368 0510a0e1
	bl       WifiHw_0239B420          ; 0239C36C 2bfcffeb
	cmp      r0, r4                   ; 0239C370 040050e1
	moveq    r7, #1                   ; 0239C374 0170a003
	beq      .loc_0239C5D4            ; 0239C378 9500000a
	add      r6, r6, #1               ; 0239C37C 016086e2
.loc_0239C380:
	cmp      r6, #0x69                ; 0239C380 690056e3
	blo      .loc_0239C364            ; 0239C384 f6ffff3a
	mov      r5, #0                   ; 0239C388 0050a0e3
	mov      r4, r5                   ; 0239C38C 0540a0e1
	b        .loc_0239C3D0            ; 0239C390 0e0000ea
.loc_0239C394:
	lsl      r0, r4, #1               ; 0239C394 8400a0e1
	ldrh     r0, [sl, r0]             ; 0239C398 b0009ae1
	cmp      r5, r0                   ; 0239C39C 000055e1
	addeq    r4, r4, #1               ; 0239C3A0 01408402
	beq      .loc_0239C3CC            ; 0239C3A4 0800000a
	mov      r0, r5                   ; 0239C3A8 0500a0e1
	bl       WifiHw_0239B3FC          ; 0239C3AC 12fcffeb
	lsl      r0, r0, #0x10            ; 0239C3B0 0008a0e1
	lsr      r0, r0, #0x10            ; 0239C3B4 2008a0e1
	cmp      r0, #0xff                ; 0239C3B8 ff0050e3
	beq      .loc_0239C3CC            ; 0239C3BC 0200000a
	cmp      r7, #0x20                ; 0239C3C0 200057e3
	add      r7, r7, #1               ; 0239C3C4 017087e2
	bhi      .loc_0239C5D4            ; 0239C3C8 8100008a
.loc_0239C3CC:
	add      r5, r5, #1               ; 0239C3CC 015085e2
.loc_0239C3D0:
	cmp      r5, #0x69                ; 0239C3D0 690055e3
	blo      .loc_0239C394            ; 0239C3D4 eeffff3a
	mov      r5, #0                   ; 0239C3D8 0050a0e3
	mov      r4, r5                   ; 0239C3DC 0540a0e1
.loc_0239C3E0:
	mov      r0, r5                   ; 0239C3E0 0500a0e1
	mov      r1, r4                   ; 0239C3E4 0410a0e1
	bl       WifiHw_0239B420          ; 0239C3E8 0cfcffeb
	add      r5, r5, #1               ; 0239C3EC 015085e2
	cmp      r5, #0x69                ; 0239C3F0 690055e3
	blo      .loc_0239C3E0            ; 0239C3F4 f9ffff3a
	mov      r5, r4                   ; 0239C3F8 0450a0e1
	b        .loc_0239C438            ; 0239C3FC 0d0000ea
.loc_0239C400:
	lsl      r0, r5, #1               ; 0239C400 8500a0e1
	ldrh     r0, [sl, r0]             ; 0239C404 b0009ae1
	cmp      r4, r0                   ; 0239C408 000054e1
	addeq    r5, r5, #1               ; 0239C40C 01508502
	beq      .loc_0239C434            ; 0239C410 0700000a
	mov      r0, r4                   ; 0239C414 0400a0e1
	bl       WifiHw_0239B3FC          ; 0239C418 f7fbffeb
	lsl      r0, r0, #0x10            ; 0239C41C 0008a0e1
	lsrs     r0, r0, #0x10            ; 0239C420 2008b0e1
	beq      .loc_0239C434            ; 0239C424 0200000a
	cmp      r7, #0x20                ; 0239C428 200057e3
	add      r7, r7, #1               ; 0239C42C 017087e2
	bhi      .loc_0239C5D4            ; 0239C430 6700008a
.loc_0239C434:
	add      r4, r4, #1               ; 0239C434 014084e2
.loc_0239C438:
	cmp      r4, #0x69                ; 0239C438 690054e3
	blo      .loc_0239C400            ; 0239C43C efffff3a
	mov      r4, #0x55                ; 0239C440 5540a0e3
	mov      r5, #0                   ; 0239C444 0050a0e3
.loc_0239C448:
	mov      r0, r5                   ; 0239C448 0500a0e1
	mov      r1, r4                   ; 0239C44C 0410a0e1
	bl       WifiHw_0239B420          ; 0239C450 f2fbffeb
	mvn      r0, r4                   ; 0239C454 0400e0e1
	add      r5, r5, #1               ; 0239C458 015085e2
	lsl      r0, r0, #0x10            ; 0239C45C 0008a0e1
	cmp      r5, #0x69                ; 0239C460 690055e3
	lsr      r4, r0, #0x10            ; 0239C464 2048a0e1
	blo      .loc_0239C448            ; 0239C468 f6ffff3a
	mov      r4, #0                   ; 0239C46C 0040a0e3
	mov      r6, r4                   ; 0239C470 0460a0e1
	mov      r5, #0x55                ; 0239C474 5550a0e3
	b        .loc_0239C4C0            ; 0239C478 100000ea
.loc_0239C47C:
	lsl      r0, r6, #1               ; 0239C47C 8600a0e1
	ldrh     r0, [sl, r0]             ; 0239C480 b0009ae1
	cmp      r4, r0                   ; 0239C484 000054e1
	addeq    r6, r6, #1               ; 0239C488 01608602
	beq      .loc_0239C4B4            ; 0239C48C 0800000a
	mov      r0, r4                   ; 0239C490 0400a0e1
	bl       WifiHw_0239B3FC          ; 0239C494 d8fbffeb
	lsl      r0, r0, #0x10            ; 0239C498 0008a0e1
	lsr      r0, r0, #0x10            ; 0239C49C 2008a0e1
	cmp      r0, r5                   ; 0239C4A0 050050e1
	beq      .loc_0239C4B4            ; 0239C4A4 0200000a
	cmp      r7, #0x20                ; 0239C4A8 200057e3
	add      r7, r7, #1               ; 0239C4AC 017087e2
	bhi      .loc_0239C5D4            ; 0239C4B0 4700008a
.loc_0239C4B4:
	mvn      r0, r5                   ; 0239C4B4 0500e0e1
	and      r5, r0, #0xff            ; 0239C4B8 ff5000e2
	add      r4, r4, #1               ; 0239C4BC 014084e2
.loc_0239C4C0:
	cmp      r4, #0x69                ; 0239C4C0 690054e3
	blo      .loc_0239C47C            ; 0239C4C4 ecffff3a
	mov      r5, #0xff                ; 0239C4C8 ff50a0e3
	mov      r4, #0                   ; 0239C4CC 0040a0e3
.loc_0239C4D0:
	mov      r0, r4                   ; 0239C4D0 0400a0e1
	mov      r1, r5                   ; 0239C4D4 0510a0e1
	bl       WifiHw_0239B420          ; 0239C4D8 d0fbffeb
	sub      r0, r5, #1               ; 0239C4DC 010045e2
	add      r4, r4, #1               ; 0239C4E0 014084e2
	lsl      r0, r0, #0x10            ; 0239C4E4 0008a0e1
	cmp      r4, #0x69                ; 0239C4E8 690054e3
	lsr      r5, r0, #0x10            ; 0239C4EC 2058a0e1
	blo      .loc_0239C4D0            ; 0239C4F0 f6ffff3a
	mov      r4, #0                   ; 0239C4F4 0040a0e3
	mov      r6, r4                   ; 0239C4F8 0460a0e1
	mov      r5, #0xff                ; 0239C4FC ff50a0e3
	b        .loc_0239C54C            ; 0239C500 110000ea
.loc_0239C504:
	lsl      r0, r6, #1               ; 0239C504 8600a0e1
	ldrh     r0, [sl, r0]             ; 0239C508 b0009ae1
	cmp      r4, r0                   ; 0239C50C 000054e1
	addeq    r6, r6, #1               ; 0239C510 01608602
	beq      .loc_0239C53C            ; 0239C514 0800000a
	mov      r0, r4                   ; 0239C518 0400a0e1
	bl       WifiHw_0239B3FC          ; 0239C51C b6fbffeb
	lsl      r0, r0, #0x10            ; 0239C520 0008a0e1
	lsr      r0, r0, #0x10            ; 0239C524 2008a0e1
	cmp      r0, r5                   ; 0239C528 050050e1
	beq      .loc_0239C53C            ; 0239C52C 0200000a
	cmp      r7, #0x20                ; 0239C530 200057e3
	add      r7, r7, #1               ; 0239C534 017087e2
	bhi      .loc_0239C5D4            ; 0239C538 2500008a
.loc_0239C53C:
	sub      r0, r5, #1               ; 0239C53C 010045e2
	lsl      r0, r0, #0x10            ; 0239C540 0008a0e1
	add      r4, r4, #1               ; 0239C544 014084e2
	lsr      r5, r0, #0x10            ; 0239C548 2058a0e1
.loc_0239C54C:
	cmp      r4, #0x69                ; 0239C54C 690054e3
	blo      .loc_0239C504            ; 0239C550 ebffff3a
	mov      r8, #0                   ; 0239C554 0080a0e3
	mov      sb, r8                   ; 0239C558 0890a0e1
	mov      r4, #1                   ; 0239C55C 0140a0e3
	b        .loc_0239C5CC            ; 0239C560 190000ea
.loc_0239C564:
	lsl      r0, sb, #1               ; 0239C564 8900a0e1
	ldrh     r0, [sl, r0]             ; 0239C568 b0009ae1
	cmp      r8, r0                   ; 0239C56C 000058e1
	addeq    sb, sb, #1               ; 0239C570 01908902
	beq      .loc_0239C5C8            ; 0239C574 1300000a
	mov      r6, r4                   ; 0239C578 0460a0e1
	mov      r5, fp                   ; 0239C57C 0b50a0e1
	b        .loc_0239C5C0            ; 0239C580 0e0000ea
.loc_0239C584:
	mov      r0, r8                   ; 0239C584 0800a0e1
	mov      r1, r6                   ; 0239C588 0610a0e1
	bl       WifiHw_0239B420          ; 0239C58C a3fbffeb
	mov      r0, r8                   ; 0239C590 0800a0e1
	bl       WifiHw_0239B3FC          ; 0239C594 98fbffeb
	lsl      r0, r0, #0x10            ; 0239C598 0008a0e1
	lsr      r0, r0, #0x10            ; 0239C59C 2008a0e1
	cmp      r0, r6                   ; 0239C5A0 060050e1
	beq      .loc_0239C5B4            ; 0239C5A4 0200000a
	cmp      r7, #0x20                ; 0239C5A8 200057e3
	add      r7, r7, #1               ; 0239C5AC 017087e2
	bhi      .loc_0239C5D4            ; 0239C5B0 0700008a
.loc_0239C5B4:
	lsl      r0, r6, #1               ; 0239C5B4 8600a0e1
	and      r6, r0, #0xff            ; 0239C5B8 ff6000e2
	add      r5, r5, #1               ; 0239C5BC 015085e2
.loc_0239C5C0:
	cmp      r5, #9                   ; 0239C5C0 090055e3
	blo      .loc_0239C584            ; 0239C5C4 eeffff3a
.loc_0239C5C8:
	add      r8, r8, #1               ; 0239C5C8 018088e2
.loc_0239C5CC:
	cmp      r8, #0x69                ; 0239C5CC 690058e3
	blo      .loc_0239C564            ; 0239C5D0 e3ffff3a
.loc_0239C5D4:
	cmp      r7, #0                   ; 0239C5D4 000057e3
	ldrne    r0, [pc, #0x18]          ; 0239C5D8 18009f15
	ldrne    r0, [r0]                 ; 0239C5DC 00009015
	addne    r0, r0, #0x300           ; 0239C5E0 030c8012
	ldrhne   r1, [r0, #0x3e]          ; 0239C5E4 be13d011
	orrne    r1, r1, #8               ; 0239C5E8 08108113
	strhne   r1, [r0, #0x3e]          ; 0239C5EC be13c011
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0239C5F0 f84fbde8
	bx       lr                       ; 0239C5F4 1eff2fe1
	.word    0x0380FFF4          ; 0239C5F8
	.word    0x027F60EA          ; 0239C5FC
	.word    0x027F611C          ; 0239C600


WifiHw_0239C604::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239C604, 0x14 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	; HW: WiFi hardware
	ldr      r0, [pc, #8]             ; 0239C604 08009fe5
	mov      r1, #0x800               ; 0239C608 021ba0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 0239C60C b010c0e1
	bx       lr                       ; 0239C610 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808010          ; 0239C614


WifiHw_0239C618::
; Accesses hardware: WiFi hardware
; arm at 0x0239C618, 0x78 bytes, class: wifi_hw
; calls: WifiHw_023A17F4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239C618 10402de9
	ldrh     r1, [r0]                 ; 0239C61C b010d0e1
	mov      r4, #0                   ; 0239C620 0040a0e3
	cmp      r1, #2                   ; 0239C624 020051e3
	bne      .loc_0239C658            ; 0239C628 0a00001a
	; HW: WiFi hardware
	ldr      r2, [pc, #0x54]          ; 0239C62C 54209fe5
	ldr      r3, [r0, #8]             ; 0239C630 083090e5
	ldr      r1, [pc, #0x50]          ; 0239C634 50109fe5
	ldrh     r2, [r2]                 ; 0239C638 b020d2e1
	and      r1, r3, r1               ; 0239C63C 011003e0
	lsr      r1, r1, #1               ; 0239C640 a110a0e1
	orr      r1, r1, #0x8000          ; 0239C644 021981e3
	cmp      r1, r2                   ; 0239C648 020051e1
	movne    r1, #1                   ; 0239C64C 0110a013
	strhne   r1, [r0]                 ; 0239C650 b010c011
	orrne    r4, r4, #1               ; 0239C654 01408413
.loc_0239C658:
	ldrh     r1, [r0]                 ; 0239C658 b010d0e1
	cmp      r1, #1                   ; 0239C65C 010051e3
	bne      .loc_0239C67C            ; 0239C660 0500001a
	ldr      r1, [r0, #8]             ; 0239C664 081090e5
	ldrh     r1, [r1]                 ; 0239C668 b010d1e1
	tst      r1, #1                   ; 0239C66C 010011e3
	beq      .loc_0239C67C            ; 0239C670 0100000a
	bl       WifiHw_023A17F4          ; 0239C674 5e1400eb
	orr      r4, r4, #2               ; 0239C678 024084e3
.loc_0239C67C:
	mov      r0, r4                   ; 0239C67C 0400a0e1
	pop      {r4, lr}                 ; 0239C680 1040bde8
	bx       lr                       ; 0239C684 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808094          ; 0239C688
	.word    0x00003FFF          ; 0239C68C


Sub_0239C690::
; Leaf function (calls nothing)
; arm at 0x0239C690, 0x28 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0239C690 10402de9
	ldr      r1, [pc, #0x18]          ; 0239C694 18109fe5
	mov      r4, #0x1000000           ; 0239C698 0144a0e3
	mov      r0, r4                   ; 0239C69C 0400a0e1
	bl       #0x33abb1c               ; 0239C6A0 1d3d40eb
	mov      r0, r4                   ; 0239C6A4 0400a0e1
	bl       #0x33abc4c               ; 0239C6A8 673d40eb
	pop      {r4, lr}                 ; 0239C6AC 1040bde8
	bx       lr                       ; 0239C6B0 1eff2fe1
	.word    0x037F91D8          ; 0239C6B4


Sub_0239C6B8::
; Leaf function (calls nothing)
; arm at 0x0239C6B8, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0239C6B8 10402de9
	mov      r4, #0x1000000           ; 0239C6BC 0144a0e3
	mov      r0, r4                   ; 0239C6C0 0400a0e1
	bl       #0x33abc84               ; 0239C6C4 6e3d40eb
	mov      r0, r4                   ; 0239C6C8 0400a0e1
	mov      r1, #0                   ; 0239C6CC 0010a0e3
	bl       #0x33abb1c               ; 0239C6D0 113d40eb
	pop      {r4, lr}                 ; 0239C6D4 1040bde8
	bx       lr                       ; 0239C6D8 1eff2fe1


Sub_0239C6DC::
; Contains a loop
; arm at 0x0239C6DC, 0xA8 bytes
; calls: Sub_0239B2AC
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0239C6DC f0412de9
	mov      r8, r0                   ; 0239C6E0 0080a0e1
	ldrh     r0, [r8]                 ; 0239C6E4 b000d8e1
	tst      r0, #1                   ; 0239C6E8 010010e3
	movne    r0, #0                   ; 0239C6EC 0000a013
	bne      .loc_0239C778            ; 0239C6F0 2000001a
	ldr      r4, [pc, #0x84]          ; 0239C6F4 84409fe5
	ldr      r0, [r4]                 ; 0239C6F8 000094e5
	add      r1, r0, #0x500           ; 0239C6FC 051c80e2
	ldrh     r1, [r1, #0x30]          ; 0239C700 b013d1e1
	cmp      r1, #1                   ; 0239C704 010051e3
	bls      .loc_0239C774            ; 0239C708 1900009a
	ldr      r1, [r0, #0x31c]         ; 0239C70C 1c1390e5
	mov      r7, #0                   ; 0239C710 0070a0e3
	add      r5, r1, #0x1c            ; 0239C714 1c5081e2
	mov      r6, #1                   ; 0239C718 0160a0e3
	b        .loc_0239C764            ; 0239C71C 100000ea
.loc_0239C720:
	ldrh     r1, [r5]                 ; 0239C720 b010d5e1
	cmp      r1, #0                   ; 0239C724 000051e3
	beq      .loc_0239C75C            ; 0239C728 0b00000a
	mov      r1, r8                   ; 0239C72C 0810a0e1
	add      r0, r5, #4               ; 0239C730 040085e2
	bl       Sub_0239B2AC             ; 0239C734 dcfaffeb
	cmp      r0, #0                   ; 0239C738 000050e3
	movne    r0, r6                   ; 0239C73C 0600a011
	bne      .loc_0239C778            ; 0239C740 0c00001a
	ldr      r0, [r4]                 ; 0239C744 000094e5
	add      r7, r7, #1               ; 0239C748 017087e2
	add      r1, r0, #0x500           ; 0239C74C 051c80e2
	ldrh     r1, [r1, #0x30]          ; 0239C750 b013d1e1
	cmp      r7, r1                   ; 0239C754 010057e1
	bhs      .loc_0239C774            ; 0239C758 0500002a
.loc_0239C75C:
	add      r6, r6, #1               ; 0239C75C 016086e2
	add      r5, r5, #0x1c            ; 0239C760 1c5085e2
.loc_0239C764:
	add      r1, r0, #0x300           ; 0239C764 031c80e2
	ldrh     r1, [r1, #0x22]          ; 0239C768 b212d1e1
	cmp      r6, r1                   ; 0239C76C 010056e1
	blo      .loc_0239C720            ; 0239C770 eaffff3a
.loc_0239C774:
	mov      r0, #0xff                ; 0239C774 ff00a0e3
.loc_0239C778:
	pop      {r4, r5, r6, r7, r8, lr} ; 0239C778 f041bde8
	bx       lr                       ; 0239C77C 1eff2fe1
	.word    0x0380FFF4          ; 0239C780


WifiHw_0239C784::
; Uses multiply instructions
; Contains a loop
; arm at 0x0239C784, 0x140 bytes, class: wifi_hw
; calls: Sub_0239B2AC, WifiHw_0239D34C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239C784 f0472de9
	ldr      r5, [pc, #0x130]         ; 0239C788 30519fe5
	mov      r4, r0                   ; 0239C78C 0040a0e1
	ldr      r0, [r5]                 ; 0239C790 000095e5
	ldrh     r1, [r4]                 ; 0239C794 b010d4e1
	add      r6, r0, #0x31c           ; 0239C798 c76f80e2
	tst      r1, #1                   ; 0239C79C 010011e3
	movne    r0, #0                   ; 0239C7A0 0000a013
	bne      .loc_0239C8B8            ; 0239C7A4 4300001a
	add      r1, r0, #0x500           ; 0239C7A8 051c80e2
	ldrh     r1, [r1, #0x30]          ; 0239C7AC b013d1e1
	mov      r8, #1                   ; 0239C7B0 0180a0e3
	cmp      r1, #1                   ; 0239C7B4 010051e3
	bls      .loc_0239C834            ; 0239C7B8 1d00009a
	ldr      r1, [r6]                 ; 0239C7BC 001096e5
	mov      sl, #0                   ; 0239C7C0 00a0a0e3
	mov      sb, sl                   ; 0239C7C4 0a90a0e1
	add      r7, r1, #0x1c            ; 0239C7C8 1c7081e2
	b        .loc_0239C820            ; 0239C7CC 130000ea
.loc_0239C7D0:
	ldrh     r1, [r7]                 ; 0239C7D0 b010d7e1
	cmp      r1, #0                   ; 0239C7D4 000051e3
	beq      .loc_0239C810            ; 0239C7D8 0c00000a
	mov      r1, r4                   ; 0239C7DC 0410a0e1
	add      r0, r7, #4               ; 0239C7E0 040087e2
	bl       Sub_0239B2AC             ; 0239C7E4 b0faffeb
	cmp      r0, #0                   ; 0239C7E8 000050e3
	movne    r0, r8                   ; 0239C7EC 0800a011
	bne      .loc_0239C8B8            ; 0239C7F0 3000001a
	ldr      r0, [r5]                 ; 0239C7F4 000095e5
	add      sb, sb, #1               ; 0239C7F8 019089e2
	add      r1, r0, #0x500           ; 0239C7FC 051c80e2
	ldrh     r1, [r1, #0x30]          ; 0239C800 b013d1e1
	cmp      sb, r1                   ; 0239C804 010059e1
	bhs      .loc_0239C82C            ; 0239C808 0700002a
	b        .loc_0239C818            ; 0239C80C 010000ea
.loc_0239C810:
	cmp      sl, #0                   ; 0239C810 00005ae3
	moveq    sl, r8                   ; 0239C814 08a0a001
.loc_0239C818:
	add      r8, r8, #1               ; 0239C818 018088e2
	add      r7, r7, #0x1c            ; 0239C81C 1c7087e2
.loc_0239C820:
	ldrh     r1, [r6, #6]             ; 0239C820 b610d6e1
	cmp      r8, r1                   ; 0239C824 010058e1
	blo      .loc_0239C7D0            ; 0239C828 e8ffff3a
.loc_0239C82C:
	cmp      sl, #0                   ; 0239C82C 00005ae3
	movne    r8, sl                   ; 0239C830 0a80a011
.loc_0239C834:
	add      r0, r0, #0x300           ; 0239C834 030c80e2
	ldrh     r0, [r0, #0x22]          ; 0239C838 b202d0e1
	cmp      r8, r0                   ; 0239C83C 000058e1
	blo      .loc_0239C8A8            ; 0239C840 1800003a
	ldr      r7, [r6]                 ; 0239C844 007096e5
	ldrh     r5, [r6, #6]             ; 0239C848 b650d6e1
	mov      r3, #0x10000             ; 0239C84C 0138a0e3
	mov      r6, #1                   ; 0239C850 0160a0e3
	mov      r8, #0                   ; 0239C854 0080a0e3
	mov      r0, #0x1c                ; 0239C858 1c00a0e3
	b        .loc_0239C894            ; 0239C85C 0c0000ea
.loc_0239C860:
	mul      r2, r6, r0               ; 0239C860 960002e0
	ldrh     r1, [r7, r2]             ; 0239C864 b21097e1
	add      r2, r7, r2               ; 0239C868 022087e0
	cmp      r1, #0x30                ; 0239C86C 300051e3
	bhs      .loc_0239C890            ; 0239C870 0600002a
	ldrh     r1, [r2, #0x16]          ; 0239C874 b611d2e1
	cmp      r1, #0                   ; 0239C878 000051e3
	bne      .loc_0239C890            ; 0239C87C 0300001a
	ldrh     r1, [r2, #0x18]          ; 0239C880 b811d2e1
	cmp      r3, r1                   ; 0239C884 010053e1
	movhi    r3, r1                   ; 0239C888 0130a081
	movhi    r8, r6                   ; 0239C88C 0680a081
.loc_0239C890:
	add      r6, r6, #1               ; 0239C890 016086e2
.loc_0239C894:
	cmp      r6, r5                   ; 0239C894 050056e1
	blo      .loc_0239C860            ; 0239C898 f0ffff3a
	cmp      r8, #0                   ; 0239C89C 000058e3
	moveq    r0, #0xff                ; 0239C8A0 ff00a003
	beq      .loc_0239C8B8            ; 0239C8A4 0300000a
.loc_0239C8A8:
	mov      r0, r8                   ; 0239C8A8 0800a0e1
	mov      r1, r4                   ; 0239C8AC 0410a0e1
	bl       WifiHw_0239D34C          ; 0239C8B0 a50200eb
	mov      r0, r8                   ; 0239C8B4 0800a0e1
.loc_0239C8B8:
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239C8B8 f047bde8
	bx       lr                       ; 0239C8BC 1eff2fe1
	.word    0x0380FFF4          ; 0239C8C0


WifiHw_0239C8C4::
; General logic (not yet identified)
; arm at 0x0239C8C4, 0x5C bytes, class: wifi_hw
; calls: WifiHw_0239CEE4
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239C8C4 f8402de9
	ldr      r2, [pc, #0x4c]          ; 0239C8C8 4c209fe5
	mov      r7, r0                   ; 0239C8CC 0070a0e1
	ldr      r2, [r2]                 ; 0239C8D0 002092e5
	mov      r0, #0x1000000           ; 0239C8D4 0104a0e3
	add      r4, r2, #0x1ac           ; 0239C8D8 6b4f82e2
	mov      r6, r1                   ; 0239C8DC 0160a0e1
	bl       #0x33abc84               ; 0239C8E0 e73c40eb
	ldrh     r1, [r4, #8]             ; 0239C8E4 b810d4e1
	mov      r5, r0                   ; 0239C8E8 0050a0e1
	cmp      r1, #0                   ; 0239C8EC 000051e3
	bne      .loc_0239C8FC            ; 0239C8F0 0100001a
	mov      r0, #0                   ; 0239C8F4 0000a0e3
	bl       WifiHw_0239CEE4          ; 0239C8F8 790100eb
.loc_0239C8FC:
	mov      r0, r7                   ; 0239C8FC 0700a0e1
	mov      r1, r4                   ; 0239C900 0410a0e1
	mov      r2, r6                   ; 0239C904 0620a0e1
	bl       #0x33a87e0               ; 0239C908 b42f40eb
	mov      r0, r5                   ; 0239C90C 0500a0e1
	bl       #0x33abc4c               ; 0239C910 cd3c40eb
	pop      {r3, r4, r5, r6, r7, lr} ; 0239C914 f840bde8
	bx       lr                       ; 0239C918 1eff2fe1
	.word    0x0380FFF4          ; 0239C91C


WifiHw_0239C920::
; Uses multiply instructions
; arm at 0x0239C920, 0x8C bytes, class: wifi_hw
; calls: WifiHw_0239CEE4
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239C920 70402de9
	ldr      r4, [pc, #0x7c]          ; 0239C924 7c409fe5
	ldrh     r5, [r0, #2]             ; 0239C928 b250d0e1
	ldr      r0, [r4]                 ; 0239C92C 000094e5
	mov      r1, #0x1c                ; 0239C930 1c10a0e3
	ldr      r2, [r0, #0x31c]         ; 0239C934 1c2390e5
	mov      r0, #0x1000000           ; 0239C938 0104a0e3
	mla      r6, r5, r1, r2           ; 0239C93C 952126e0
	bl       #0x33abc84               ; 0239C940 cf3c40eb
	ldr      r1, [r4]                 ; 0239C944 001094e5
	mov      r4, r0                   ; 0239C948 0040a0e1
	add      r0, r1, #0x300           ; 0239C94C 030c81e2
	ldrh     r0, [r0, #0x50]          ; 0239C950 b005d0e1
	cmp      r0, #1                   ; 0239C954 010050e3
	ldrheq   r0, [r6, #0x16]          ; 0239C958 b601d601
	cmpeq    r0, #0                   ; 0239C95C 00005003
	bne      .loc_0239C96C            ; 0239C960 0100001a
	mov      r0, r5                   ; 0239C964 0500a0e1
	bl       WifiHw_0239CEE4          ; 0239C968 5d0100eb
.loc_0239C96C:
	ldrh     r1, [r6, #0x16]          ; 0239C96C b611d6e1
	mov      r0, r4                   ; 0239C970 0400a0e1
	add      r1, r1, #1               ; 0239C974 011081e2
	strh     r1, [r6, #0x16]          ; 0239C978 b611c6e1
	bl       #0x33abc4c               ; 0239C97C b23c40eb
	ldr      r0, [pc, #0x20]          ; 0239C980 20009fe5
	mov      r1, #1                   ; 0239C984 0110a0e3
	ldr      r0, [r0]                 ; 0239C988 000090e5
	add      r0, r0, #0x500           ; 0239C98C 050c80e2
	ldrh     r0, [r0, #0x38]          ; 0239C990 b803d0e1
	tst      r0, r1, lsl r5           ; 0239C994 110510e1
	ldrheq   r0, [r6, #0x1a]          ; 0239C998 ba01d601
	strheq   r0, [r6, #0x18]          ; 0239C99C b801c601
	pop      {r4, r5, r6, lr}         ; 0239C9A0 7040bde8
	bx       lr                       ; 0239C9A4 1eff2fe1
	.word    0x0380FFF4          ; 0239C9A8


WifiHw_0239C9AC::
; Uses multiply instructions
; arm at 0x0239C9AC, 0x6C bytes, class: wifi_hw
; calls: WifiHw_0239CF94
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239C9AC 70402de9
	ldr      r4, [pc, #0x5c]          ; 0239C9B0 5c409fe5
	ldrh     r5, [r0, #2]             ; 0239C9B4 b250d0e1
	ldr      r0, [r4]                 ; 0239C9B8 000094e5
	mov      r1, #0x1c                ; 0239C9BC 1c10a0e3
	ldr      r2, [r0, #0x31c]         ; 0239C9C0 1c2390e5
	mov      r0, #0x1000000           ; 0239C9C4 0104a0e3
	mla      r6, r5, r1, r2           ; 0239C9C8 952126e0
	bl       #0x33abc84               ; 0239C9CC ac3c40eb
	ldr      r1, [r4]                 ; 0239C9D0 001094e5
	mov      r4, r0                   ; 0239C9D4 0040a0e1
	add      r0, r1, #0x300           ; 0239C9D8 030c81e2
	ldrh     r0, [r0, #0x50]          ; 0239C9DC b005d0e1
	cmp      r0, #1                   ; 0239C9E0 010050e3
	ldrheq   r0, [r6, #0x16]          ; 0239C9E4 b601d601
	cmpeq    r0, #1                   ; 0239C9E8 01005003
	bne      .loc_0239C9F8            ; 0239C9EC 0100001a
	mov      r0, r5                   ; 0239C9F0 0500a0e1
	bl       WifiHw_0239CF94          ; 0239C9F4 660100eb
.loc_0239C9F8:
	ldrh     r1, [r6, #0x16]          ; 0239C9F8 b611d6e1
	mov      r0, r4                   ; 0239C9FC 0400a0e1
	sub      r1, r1, #1               ; 0239CA00 011041e2
	strh     r1, [r6, #0x16]          ; 0239CA04 b611c6e1
	bl       #0x33abc4c               ; 0239CA08 8f3c40eb
	pop      {r4, r5, r6, lr}         ; 0239CA0C 7040bde8
	bx       lr                       ; 0239CA10 1eff2fe1
	.word    0x0380FFF4          ; 0239CA14


WifiHw_0239CA18::
; Uses multiply instructions
; arm at 0x0239CA18, 0xE4 bytes, class: wifi_hw
; calls: Sub_0239CEA4, WifiHw_0239CD38, Sub_0239CB74
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239CA18 f8402de9
	ldr      r4, [pc, #0xd4]          ; 0239CA1C d4409fe5
	mov      r7, r0                   ; 0239CA20 0070a0e1
	mov      r0, #0x1000000           ; 0239CA24 0104a0e3
	mov      r6, r1                   ; 0239CA28 0160a0e1
	bl       #0x33abc84               ; 0239CA2C 943c40eb
	ldr      r1, [r4]                 ; 0239CA30 001094e5
	mov      r5, r0                   ; 0239CA34 0050a0e1
	cmp      r6, #0x40                ; 0239CA38 400056e3
	mov      r0, #1                   ; 0239CA3C 0100a0e3
	add      r1, r1, #0x500           ; 0239CA40 051c81e2
	bhs      .loc_0239CAA0            ; 0239CA44 1500002a
	ldrh     r2, [r1, #0x34]          ; 0239CA48 b423d1e1
	lsl      r0, r0, r7               ; 0239CA4C 1007a0e1
	lsl      r0, r0, #0x10            ; 0239CA50 0008a0e1
	orr      r2, r2, r0, lsr #16      ; 0239CA54 202882e1
	strh     r2, [r1, #0x34]          ; 0239CA58 b423c1e1
	ldr      r1, [r4]                 ; 0239CA5C 001094e5
	add      r1, r1, #0x500           ; 0239CA60 051c81e2
	ldrh     r2, [r1, #0x36]          ; 0239CA64 b623d1e1
	orr      r0, r2, r0, lsr #16      ; 0239CA68 200882e1
	strh     r0, [r1, #0x36]          ; 0239CA6C b603c1e1
	ldr      r0, [r4]                 ; 0239CA70 000094e5
	add      r0, r0, #0x300           ; 0239CA74 030c80e2
	ldrh     r0, [r0, #0x50]          ; 0239CA78 b005d0e1
	cmp      r0, #1                   ; 0239CA7C 010050e3
	bne      .loc_0239CAD4            ; 0239CA80 1300001a
	mov      r0, r7                   ; 0239CA84 0700a0e1
	bl       Sub_0239CEA4             ; 0239CA88 050100eb
	cmp      r0, #0                   ; 0239CA8C 000050e3
	beq      .loc_0239CAD4            ; 0239CA90 0f00000a
	mov      r0, r7                   ; 0239CA94 0700a0e1
	bl       WifiHw_0239CD38          ; 0239CA98 a60000eb
	b        .loc_0239CAD4            ; 0239CA9C 0c0000ea
.loc_0239CAA0:
	ldrh     r2, [r1, #0x36]          ; 0239CAA0 b623d1e1
	mvn      r0, r0, lsl r7           ; 0239CAA4 1007e0e1
	lsl      r0, r0, #0x10            ; 0239CAA8 0008a0e1
	and      r0, r2, r0, lsr #16      ; 0239CAAC 200802e0
	strh     r0, [r1, #0x36]          ; 0239CAB0 b603c1e1
	ldr      r0, [r4]                 ; 0239CAB4 000094e5
	add      r0, r0, #0x500           ; 0239CAB8 050c80e2
	ldrh     r0, [r0, #0x32]          ; 0239CABC b203d0e1
	asr      r0, r0, r7               ; 0239CAC0 5007a0e1
	tst      r0, #1                   ; 0239CAC4 010010e3
	beq      .loc_0239CAD4            ; 0239CAC8 0100000a
	mov      r0, r7                   ; 0239CACC 0700a0e1
	bl       Sub_0239CB74             ; 0239CAD0 270000eb
.loc_0239CAD4:
	ldr      r2, [r4]                 ; 0239CAD4 002094e5
	mov      r0, #0x1c                ; 0239CAD8 1c00a0e3
	mul      r1, r7, r0               ; 0239CADC 970001e0
	ldr      r2, [r2, #0x31c]         ; 0239CAE0 1c2392e5
	mov      r0, r5                   ; 0239CAE4 0500a0e1
	strh     r6, [r2, r1]             ; 0239CAE8 b16082e1
	bl       #0x33abc4c               ; 0239CAEC 563c40eb
	pop      {r3, r4, r5, r6, r7, lr} ; 0239CAF0 f840bde8
	bx       lr                       ; 0239CAF4 1eff2fe1
	.word    0x0380FFF4          ; 0239CAF8


WifiHw_0239CAFC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CAFC, 0x20 bytes, class: wifi_hw
; called from 3 known site(s)
	.arm
	ldr      r3, [pc, #0x14]          ; 0239CAFC 14309fe5
	mov      r2, #0x1c                ; 0239CB00 1c20a0e3
	ldr      r3, [r3]                 ; 0239CB04 003093e5
	ldr      r3, [r3, #0x31c]         ; 0239CB08 1c3393e5
	mla      r2, r0, r2, r3           ; 0239CB0C 903222e0
	strh     r1, [r2, #0xa]           ; 0239CB10 ba10c2e1
	bx       lr                       ; 0239CB14 1eff2fe1
	.word    0x0380FFF4          ; 0239CB18


WifiHw_0239CB1C::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239CB1C, 0x58 bytes, class: wifi_hw
; called from 5 known site(s)
	.arm
	ldr      r3, [pc, #0x44]          ; 0239CB1C 44309fe5
	mov      r2, #1                   ; 0239CB20 0120a0e3
	ldr      r3, [r3]                 ; 0239CB24 003093e5
	mvn      r2, r2, lsl r0           ; 0239CB28 1220e0e1
	add      ip, r3, #0x530           ; 0239CB2C 53ce83e2
	ldrh     r3, [ip, #2]             ; 0239CB30 b230dce1
	and      r2, r3, r2               ; 0239CB34 022003e0
	orr      r0, r2, r1, lsl r0       ; 0239CB38 110082e1
	strh     r0, [ip, #2]             ; 0239CB3C b200cce1
	ldrh     r0, [ip, #6]             ; 0239CB40 b600dce1
	ldrh     r1, [ip, #2]             ; 0239CB44 b210dce1
	mvn      r0, r0                   ; 0239CB48 0000e0e1
	tst      r1, r0                   ; 0239CB4C 000011e1
	; HW: WiFi hardware
	ldrne    r0, [pc, #0x14]          ; 0239CB50 14009f15
	mov      r1, #8                   ; 0239CB54 0810a0e3
	; HW: WiFi hardware
	strhne   r1, [r0]                 ; 0239CB58 b010c011
	; HW: WiFi hardware
	ldreq    r0, [pc, #0xc]           ; 0239CB5C 0c009f05
	; HW: WiFi hardware
	strheq   r1, [r0]                 ; 0239CB60 b010c001
	bx       lr                       ; 0239CB64 1eff2fe1
	.word    0x0380FFF4          ; 0239CB68
	; HW: WiFi hardware
	.word    0x048080AC          ; 0239CB6C
	; HW: WiFi hardware
	.word    0x048080AE          ; 0239CB70


Sub_0239CB74::
; General logic (not yet identified)
; arm at 0x0239CB74, 0x44 bytes
; calls: Sub_0239CDB8
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0239CB74 10402de9
	mov      r4, r0                   ; 0239CB78 0040a0e1
	bl       Sub_0239CDB8             ; 0239CB7C 8d0000eb
	cmp      r0, #0x40                ; 0239CB80 400050e3
	bne      .loc_0239CBAC            ; 0239CB84 0800001a
	ldr      r1, [pc, #0x24]          ; 0239CB88 24109fe5
	mov      r0, #1                   ; 0239CB8C 0100a0e3
	ldr      r1, [r1]                 ; 0239CB90 001091e5
	mvn      r0, r0, lsl r4           ; 0239CB94 1004e0e1
	add      r1, r1, #0x500           ; 0239CB98 051c81e2
	ldrh     r2, [r1, #0x34]          ; 0239CB9C b423d1e1
	lsl      r0, r0, #0x10            ; 0239CBA0 0008a0e1
	and      r0, r2, r0, lsr #16      ; 0239CBA4 200802e0
	strh     r0, [r1, #0x34]          ; 0239CBA8 b403c1e1
.loc_0239CBAC:
	pop      {r4, lr}                 ; 0239CBAC 1040bde8
	bx       lr                       ; 0239CBB0 1eff2fe1
	.word    0x0380FFF4          ; 0239CBB4


Sub_0239CBB8::
; Leaf function (calls nothing)
; arm at 0x0239CBB8, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x20]          ; 0239CBB8 20209fe5
	mov      r1, #1                   ; 0239CBBC 0110a0e3
	ldr      r2, [r2]                 ; 0239CBC0 002092e5
	lsl      r0, r1, r0               ; 0239CBC4 1100a0e1
	add      r1, r2, #0x500           ; 0239CBC8 051c82e2
	ldrh     r2, [r1, #0x34]          ; 0239CBCC b423d1e1
	lsl      r0, r0, #0x10            ; 0239CBD0 0008a0e1
	orr      r0, r2, r0, lsr #16      ; 0239CBD4 200882e1
	strh     r0, [r1, #0x34]          ; 0239CBD8 b403c1e1
	bx       lr                       ; 0239CBDC 1eff2fe1
	.word    0x0380FFF4          ; 0239CBE0


Sub_0239CBE4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CBE4, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r3, [pc, #0x14]          ; 0239CBE4 14309fe5
	mov      r2, #0x1c                ; 0239CBE8 1c20a0e3
	ldr      r3, [r3]                 ; 0239CBEC 003093e5
	ldr      r3, [r3, #0x31c]         ; 0239CBF0 1c3393e5
	mla      r2, r0, r2, r3           ; 0239CBF4 903222e0
	strh     r1, [r2, #0xc]           ; 0239CBF8 bc10c2e1
	bx       lr                       ; 0239CBFC 1eff2fe1
	.word    0x0380FFF4          ; 0239CC00


Sub_0239CC04::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CC04, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldr      r3, [pc, #0x14]          ; 0239CC04 14309fe5
	mov      r2, #0x1c                ; 0239CC08 1c20a0e3
	ldr      r3, [r3]                 ; 0239CC0C 003093e5
	ldr      r3, [r3, #0x31c]         ; 0239CC10 1c3393e5
	mla      r2, r0, r2, r3           ; 0239CC14 903222e0
	strh     r1, [r2, #0x10]          ; 0239CC18 b011c2e1
	bx       lr                       ; 0239CC1C 1eff2fe1
	.word    0x0380FFF4          ; 0239CC20


Sub_0239CC24::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CC24, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r3, [pc, #0x14]          ; 0239CC24 14309fe5
	mov      r2, #0x1c                ; 0239CC28 1c20a0e3
	ldr      r3, [r3]                 ; 0239CC2C 003093e5
	ldr      r3, [r3, #0x31c]         ; 0239CC30 1c3393e5
	mla      r2, r0, r2, r3           ; 0239CC34 903222e0
	strh     r1, [r2, #0x14]          ; 0239CC38 b411c2e1
	bx       lr                       ; 0239CC3C 1eff2fe1
	.word    0x0380FFF4          ; 0239CC40


Sub_0239CC44::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CC44, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x14]          ; 0239CC44 14309fe5
	mov      r2, #0x1c                ; 0239CC48 1c20a0e3
	ldr      r3, [r3]                 ; 0239CC4C 003093e5
	ldr      r3, [r3, #0x31c]         ; 0239CC50 1c3393e5
	mla      r2, r0, r2, r3           ; 0239CC54 903222e0
	strh     r1, [r2, #0xe]           ; 0239CC58 be10c2e1
	bx       lr                       ; 0239CC5C 1eff2fe1
	.word    0x0380FFF4          ; 0239CC60


Sub_0239CC64::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CC64, 0x24 bytes
; called from 5 known site(s)
	.arm
	ldr      r2, [pc, #0x18]          ; 0239CC64 18209fe5
	mov      r1, #0x1c                ; 0239CC68 1c10a0e3
	ldr      r2, [r2]                 ; 0239CC6C 002092e5
	ldr      r2, [r2, #0x31c]         ; 0239CC70 1c2392e5
	mla      r1, r0, r1, r2           ; 0239CC74 902121e0
	ldrh     r0, [r1, #0x1a]          ; 0239CC78 ba01d1e1
	strh     r0, [r1, #0x18]          ; 0239CC7C b801c1e1
	bx       lr                       ; 0239CC80 1eff2fe1
	.word    0x0380FFF4          ; 0239CC84


WifiHw_0239CC88::
; Uses multiply instructions
; Contains a loop
; arm at 0x0239CC88, 0xB0 bytes, class: wifi_hw
; calls: WifiHw_0239AD24
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239CC88 f8402de9
	ldr      r1, [pc, #0xa0]          ; 0239CC8C a0109fe5
	mov      r7, r0                   ; 0239CC90 0070a0e1
	ldr      r1, [r1]                 ; 0239CC94 001091e5
	mov      r0, #0x1000000           ; 0239CC98 0104a0e3
	add      r4, r1, #0x530           ; 0239CC9C 534e81e2
	bl       #0x33abc84               ; 0239CCA0 f73b40eb
	mov      r6, r0                   ; 0239CCA4 0060a0e1
	mov      r5, #1                   ; 0239CCA8 0150a0e3
	mov      r0, #2                   ; 0239CCAC 0200a0e3
	b        .loc_0239CD18            ; 0239CCB0 180000ea
.loc_0239CCB4:
	ldrh     r1, [r4, #0xe]           ; 0239CCB4 be10d4e1
	tst      r1, r0                   ; 0239CCB8 000011e1
	bne      .loc_0239CD10            ; 0239CCBC 1300001a
	lsl      r0, r0, #0x10            ; 0239CCC0 0008a0e1
	orr      r0, r1, r0, lsr #16      ; 0239CCC4 200881e1
	strh     r0, [r4, #0xe]           ; 0239CCC8 be00c4e1
	ldrh     r0, [r4, #0xc]           ; 0239CCCC bc00d4e1
	add      r0, r0, #1               ; 0239CCD0 010080e2
	strh     r0, [r4, #0xc]           ; 0239CCD4 bc00c4e1
	ldrh     r0, [r4, #0xc]           ; 0239CCD8 bc00d4e1
	cmp      r0, #1                   ; 0239CCDC 010050e3
	bne      .loc_0239CCE8            ; 0239CCE0 0000001a
	bl       WifiHw_0239AD24          ; 0239CCE4 0ef8ffeb
.loc_0239CCE8:
	ldr      r0, [pc, #0x44]          ; 0239CCE8 44009fe5
	mov      r1, #0x1c                ; 0239CCEC 1c10a0e3
	ldr      r2, [r0]                 ; 0239CCF0 002090e5
	mov      r0, r6                   ; 0239CCF4 0600a0e1
	ldr      r2, [r2, #0x31c]         ; 0239CCF8 1c2392e5
	mla      r1, r7, r1, r2           ; 0239CCFC 972121e0
	strh     r5, [r1, #2]             ; 0239CD00 b250c1e1
	bl       #0x33abc4c               ; 0239CD04 d03b40eb
	mov      r0, r5                   ; 0239CD08 0500a0e1
	b        .loc_0239CD2C            ; 0239CD0C 060000ea
.loc_0239CD10:
	add      r5, r5, #1               ; 0239CD10 015085e2
	lsl      r0, r0, #1               ; 0239CD14 8000a0e1
.loc_0239CD18:
	cmp      r5, #0x10                ; 0239CD18 100055e3
	blo      .loc_0239CCB4            ; 0239CD1C e4ffff3a
	mov      r0, r6                   ; 0239CD20 0600a0e1
	bl       #0x33abc4c               ; 0239CD24 c83b40eb
	mov      r0, #0                   ; 0239CD28 0000a0e3
.loc_0239CD2C:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239CD2C f840bde8
	bx       lr                       ; 0239CD30 1eff2fe1
	.word    0x0380FFF4          ; 0239CD34


WifiHw_0239CD38::
; Uses multiply instructions
; arm at 0x0239CD38, 0x80 bytes, class: wifi_hw
; calls: WifiHw_0239CF94, Sub_0239CEA4, WifiHw_0239ACD4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239CD38 70402de9
	ldr      r6, [pc, #0x70]          ; 0239CD3C 70609fe5
	mov      r5, r0                   ; 0239CD40 0050a0e1
	ldr      r4, [r6]                 ; 0239CD44 004096e5
	bl       WifiHw_0239CF94          ; 0239CD48 910000eb
	mov      r0, r5                   ; 0239CD4C 0500a0e1
	bl       Sub_0239CEA4             ; 0239CD50 530000eb
	cmp      r0, #0                   ; 0239CD54 000050e3
	beq      .loc_0239CDAC            ; 0239CD58 1300000a
	ldr      r1, [r6]                 ; 0239CD5C 001096e5
	mov      r2, #1                   ; 0239CD60 0120a0e3
	ldr      r3, [r1, #0x31c]         ; 0239CD64 1c3391e5
	mov      r1, #0x1c                ; 0239CD68 1c10a0e3
	mla      r1, r5, r1, r3           ; 0239CD6C 953121e0
	mov      r3, #0                   ; 0239CD70 0030a0e3
	strh     r3, [r1, #2]             ; 0239CD74 b230c1e1
	add      r1, r4, #0x500           ; 0239CD78 051c84e2
	mvn      r0, r2, lsl r0           ; 0239CD7C 1200e0e1
	ldrh     r2, [r1, #0x3e]          ; 0239CD80 be23d1e1
	lsl      r0, r0, #0x10            ; 0239CD84 0008a0e1
	and      r0, r2, r0, lsr #16      ; 0239CD88 200802e0
	strh     r0, [r1, #0x3e]          ; 0239CD8C be03c1e1
	ldrh     r0, [r1, #0x3c]          ; 0239CD90 bc03d1e1
	sub      r0, r0, #1               ; 0239CD94 010040e2
	strh     r0, [r1, #0x3c]          ; 0239CD98 bc03c1e1
	ldrh     r0, [r1, #0x3c]          ; 0239CD9C bc03d1e1
	cmp      r0, #0                   ; 0239CDA0 000050e3
	bne      .loc_0239CDAC            ; 0239CDA4 0000001a
	bl       WifiHw_0239ACD4          ; 0239CDA8 c9f7ffeb
.loc_0239CDAC:
	pop      {r4, r5, r6, lr}         ; 0239CDAC 7040bde8
	bx       lr                       ; 0239CDB0 1eff2fe1
	.word    0x0380FFF4          ; 0239CDB4


Sub_0239CDB8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CDB8, 0x20 bytes
; called from 15 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 0239CDB8 14209fe5
	mov      r1, #0x1c                ; 0239CDBC 1c10a0e3
	ldr      r2, [r2]                 ; 0239CDC0 002092e5
	mul      r1, r0, r1               ; 0239CDC4 900101e0
	ldr      r0, [r2, #0x31c]         ; 0239CDC8 1c0392e5
	ldrh     r0, [r0, r1]             ; 0239CDCC b10090e1
	bx       lr                       ; 0239CDD0 1eff2fe1
	.word    0x0380FFF4          ; 0239CDD4


Sub_0239CDD8::
; Leaf function (calls nothing)
; arm at 0x0239CDD8, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 0239CDD8 14109fe5
	ldr      r1, [r1]                 ; 0239CDDC 001091e5
	add      r1, r1, #0x500           ; 0239CDE0 051c81e2
	ldrh     r1, [r1, #0x34]          ; 0239CDE4 b413d1e1
	asr      r0, r1, r0               ; 0239CDE8 5100a0e1
	and      r0, r0, #1               ; 0239CDEC 010000e2
	bx       lr                       ; 0239CDF0 1eff2fe1
	.word    0x0380FFF4          ; 0239CDF4


Sub_0239CDF8::
; Leaf function (calls nothing)
; arm at 0x0239CDF8, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 0239CDF8 14109fe5
	ldr      r1, [r1]                 ; 0239CDFC 001091e5
	add      r1, r1, #0x500           ; 0239CE00 051c81e2
	ldrh     r1, [r1, #0x32]          ; 0239CE04 b213d1e1
	asr      r0, r1, r0               ; 0239CE08 5100a0e1
	and      r0, r0, #1               ; 0239CE0C 010000e2
	bx       lr                       ; 0239CE10 1eff2fe1
	.word    0x0380FFF4          ; 0239CE14


Sub_0239CE18::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CE18, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 0239CE18 14209fe5
	mov      r1, #0x1c                ; 0239CE1C 1c10a0e3
	ldr      r2, [r2]                 ; 0239CE20 002092e5
	ldr      r2, [r2, #0x31c]         ; 0239CE24 1c2392e5
	mla      r1, r0, r1, r2           ; 0239CE28 902121e0
	add      r0, r1, #4               ; 0239CE2C 040081e2
	bx       lr                       ; 0239CE30 1eff2fe1
	.word    0x0380FFF4          ; 0239CE34


Sub_0239CE38::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CE38, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 0239CE38 14209fe5
	mov      r1, #0x1c                ; 0239CE3C 1c10a0e3
	ldr      r2, [r2]                 ; 0239CE40 002092e5
	ldr      r2, [r2, #0x31c]         ; 0239CE44 1c2392e5
	mla      r1, r0, r1, r2           ; 0239CE48 902121e0
	ldrh     r0, [r1, #0xe]           ; 0239CE4C be00d1e1
	bx       lr                       ; 0239CE50 1eff2fe1
	.word    0x0380FFF4          ; 0239CE54


Sub_0239CE58::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CE58, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 0239CE58 14209fe5
	mov      r1, #0x1c                ; 0239CE5C 1c10a0e3
	ldr      r2, [r2]                 ; 0239CE60 002092e5
	ldr      r2, [r2, #0x31c]         ; 0239CE64 1c2392e5
	mla      r1, r0, r1, r2           ; 0239CE68 902121e0
	ldrh     r0, [r1, #0x14]          ; 0239CE6C b401d1e1
	bx       lr                       ; 0239CE70 1eff2fe1
	.word    0x0380FFF4          ; 0239CE74


Sub_0239CE78::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CE78, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x20]          ; 0239CE78 20209fe5
	mov      r1, #0x1c                ; 0239CE7C 1c10a0e3
	ldr      r2, [r2]                 ; 0239CE80 002092e5
	ldr      r2, [r2, #0x31c]         ; 0239CE84 1c2392e5
	mla      r1, r0, r1, r2           ; 0239CE88 902121e0
	ldrh     r0, [r1, #0x10]          ; 0239CE8C b001d1e1
	tst      r0, #2                   ; 0239CE90 020010e3
	movne    r0, #0x14                ; 0239CE94 1400a013
	moveq    r0, #0xa                 ; 0239CE98 0a00a003
	bx       lr                       ; 0239CE9C 1eff2fe1
	.word    0x0380FFF4          ; 0239CEA0


Sub_0239CEA4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CEA4, 0x20 bytes
; called from 7 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 0239CEA4 14209fe5
	mov      r1, #0x1c                ; 0239CEA8 1c10a0e3
	ldr      r2, [r2]                 ; 0239CEAC 002092e5
	ldr      r2, [r2, #0x31c]         ; 0239CEB0 1c2392e5
	mla      r1, r0, r1, r2           ; 0239CEB4 902121e0
	ldrh     r0, [r1, #2]             ; 0239CEB8 b200d1e1
	bx       lr                       ; 0239CEBC 1eff2fe1
	.word    0x0380FFF4          ; 0239CEC0


Sub_0239CEC4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239CEC4, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 0239CEC4 14209fe5
	mov      r1, #0x1c                ; 0239CEC8 1c10a0e3
	ldr      r2, [r2]                 ; 0239CECC 002092e5
	ldr      r2, [r2, #0x31c]         ; 0239CED0 1c2392e5
	mla      r1, r0, r1, r2           ; 0239CED4 902121e0
	ldrh     r0, [r1, #0x16]          ; 0239CED8 b601d1e1
	bx       lr                       ; 0239CEDC 1eff2fe1
	.word    0x0380FFF4          ; 0239CEE0

