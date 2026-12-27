; filesys/filesys_02042208.s  0x02042208-0x020487C0  (filesys)
; ROM file-system access. Categories are heuristic.

	.text


Filesys_02042208::
; References strings: "The search timed out" | "Could not connect to the search manager." | "\search\"
; Uses multiply instructions
; Contains a loop
; arm at 0x02042208, 0x2060 bytes, class: filesys
; calls: Timer_020358B4, Sub_02044AC8, Sub_0203B9A8, Format_0203B5BC, Sub_02044840, TextDrawCstr, Sub_0203B0CC, Sub_02044B00 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02042208 f84f2de9
	sub      sp, sp, #0xc8            ; 0204220C c8d04de2
	sub      sp, sp, #0x400           ; 02042210 01db4de2
	mov      r5, r0                   ; 02042214 0050a0e1
	ldr      r0, [r5]                 ; 02042218 000095e5
	str      r1, [sp, #0x1c]          ; 0204221C 1c108de5
	ldr      r1, [r1, #8]             ; 02042220 081091e5
	str      r0, [sp, #0x2c]          ; 02042224 2c008de5
	ldr      r0, [sp, #0x1c]          ; 02042228 1c009de5
	mov      r7, #1                   ; 0204222C 0170a0e3
	cmp      r1, #0                   ; 02042230 000051e3
	movne    r8, r7                   ; 02042234 0780a011
	moveq    r8, #0                   ; 02042238 0080a003
	ldr      r4, [r0, #4]             ; 0204223C 044090e5
	mov      r6, #3                   ; 02042240 0360a0e3
	cmp      r1, #0                   ; 02042244 000051e3
	bne      .loc_02042298            ; 02042248 1200001a
	bl       Timer_020358B4           ; 0204224C 98cdffeb
	ldr      r2, [r4, #0x148]         ; 02042250 482194e5
	ldr      r1, [pc, #0xcb0]         ; 02042254 b01c9fe5
	sub      r0, r0, r2               ; 02042258 020040e0
	cmp      r0, r1                   ; 0204225C 010050e1
	bls      .loc_02042298            ; 02042260 0c00009a
	ldr      r1, [pc, #0xca4]         ; 02042264 a41c9fe5
	; string "The search timed out"
	ldr      r2, [pc, #0xca4]         ; 02042268 a42c9fe5
	mov      r0, r5                   ; 0204226C 0500a0e1
	str      r7, [r4, #0x144]         ; 02042270 447184e5
	bl       Sub_02044AC8             ; 02042274 130a00eb
	mov      r0, r5                   ; 02042278 0500a0e1
	mov      r1, r6                   ; 0204227C 0610a0e1
	mov      r2, #0                   ; 02042280 0020a0e3
	bl       Sub_0203B9A8             ; 02042284 c7e5ffeb
	add      sp, sp, #0xc8            ; 02042288 c8d08de2
	add      sp, sp, #0x400           ; 0204228C 01db8de2
	mov      r0, r6                   ; 02042290 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042294 f88fbde8
.loc_02042298:
	mov      sb, #1                   ; 02042298 0190a0e3
	; ptr 0x0214DC9C
	ldr      r7, [pc, #0xc74]         ; 0204229C 747c9fe5
	str      sb, [sp]                 ; 020422A0 00908de5
	str      r7, [sp, #4]             ; 020422A4 04708de5
	add      r6, sp, #0x70            ; 020422A8 70608de2
	ldr      r1, [r4, #4]             ; 020422AC 041094e5
	mov      r0, r5                   ; 020422B0 0500a0e1
	mov      r3, r6                   ; 020422B4 0630a0e1
	add      r2, r4, #0x18            ; 020422B8 182084e2
	bl       Format_0203B5BC          ; 020422BC bee4ffeb
	cmp      r0, #0                   ; 020422C0 000050e3
	addne    sp, sp, #0xc8            ; 020422C4 c8d08d12
	addne    sp, sp, #0x400           ; 020422C8 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020422CC f88fbd18
	ldr      r0, [sp, #0x1c]          ; 020422D0 1c009de5
	ldr      r0, [r0, #0x14]          ; 020422D4 140090e5
	cmp      r0, #1                   ; 020422D8 010050e3
	bne      .loc_02042A88            ; 020422DC e901001a
	ldr      r1, [r4, #4]             ; 020422E0 041094e5
	add      r2, sp, #0x84            ; 020422E4 84208de2
	mov      r0, r5                   ; 020422E8 0500a0e1
	bl       Sub_02044840             ; 020422EC 530900eb
	cmp      r0, #0                   ; 020422F0 000050e3
	addne    sp, sp, #0xc8            ; 020422F4 c8d08d12
	addne    sp, sp, #0x400           ; 020422F8 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020422FC f88fbd18
	ldr      r0, [sp, #0x84]          ; 02042300 84009de5
	cmp      r0, #4                   ; 02042304 040050e3
	bne      .loc_02042340            ; 02042308 0c00001a
	; string "Could not connect to the search manager."
	ldr      r2, [pc, #0xc08]         ; 0204230C 082c9fe5
	mov      r0, r5                   ; 02042310 0500a0e1
	add      r1, sb, #0xd00           ; 02042314 0d1c89e2
	bl       Sub_02044AC8             ; 02042318 ea0900eb
	mov      r4, #4                   ; 0204231C 0440a0e3
	mov      r0, r5                   ; 02042320 0500a0e1
	mov      r1, r4                   ; 02042324 0410a0e1
	mov      r2, #0                   ; 02042328 0020a0e3
	bl       Sub_0203B9A8             ; 0204232C 9de5ffeb
	add      sp, sp, #0xc8            ; 02042330 c8d08de2
	add      sp, sp, #0x400           ; 02042334 01db8de2
	mov      r0, r4                   ; 02042338 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204233C f88fbde8
.loc_02042340:
	cmp      r0, #3                   ; 02042340 030050e3
	bne      .loc_020441EC            ; 02042344 a807001a
	ldr      r0, [r4]                 ; 02042348 000094e5
	cmp      r0, #1                   ; 0204234C 010050e3
	bne      .loc_02042528            ; 02042350 7400001a
	; string "\search\"
	ldr      r2, [pc, #0xbc4]         ; 02042354 c42b9fe5
	mov      r0, r5                   ; 02042358 0500a0e1
	add      r1, r4, #0x18            ; 0204235C 181084e2
	bl       TextDrawCstr             ; 02042360 4de3ffeb
	; string "\sesskey\"
	ldr      r2, [pc, #0xbb8]         ; 02042364 b82b9fe5
	mov      r0, r5                   ; 02042368 0500a0e1
	add      r1, r4, #0x18            ; 0204236C 181084e2
	bl       TextDrawCstr             ; 02042370 49e3ffeb
	ldr      r0, [sp, #0x2c]          ; 02042374 2c009de5
	add      r1, r4, #0x18            ; 02042378 181084e2
	ldr      r2, [r0, #0x198]         ; 0204237C 982190e5
	mov      r0, r5                   ; 02042380 0500a0e1
	bl       Sub_0203B0CC             ; 02042384 50e3ffeb
	; string "\profileid\"
	ldr      r2, [pc, #0xb98]         ; 02042388 982b9fe5
	mov      r0, r5                   ; 0204238C 0500a0e1
	add      r1, r4, #0x18            ; 02042390 181084e2
	bl       TextDrawCstr             ; 02042394 40e3ffeb
	ldr      r2, [sp, #0x2c]          ; 02042398 2c209de5
	mov      r0, r5                   ; 0204239C 0500a0e1
	ldr      r2, [r2, #0x1a0]         ; 020423A0 a02192e5
	add      r1, r4, #0x18            ; 020423A4 181084e2
	bl       Sub_0203B0CC             ; 020423A8 47e3ffeb
	; string "\namespaceid\"
	ldr      r2, [pc, #0xb78]         ; 020423AC 782b9fe5
	mov      r0, r5                   ; 020423B0 0500a0e1
	add      r1, r4, #0x18            ; 020423B4 181084e2
	bl       TextDrawCstr             ; 020423B8 37e3ffeb
	ldr      r2, [sp, #0x2c]          ; 020423BC 2c209de5
	mov      r0, r5                   ; 020423C0 0500a0e1
	ldr      r2, [r2, #0x60c]         ; 020423C4 0c2692e5
	add      r1, r4, #0x18            ; 020423C8 181084e2
	bl       Sub_0203B0CC             ; 020423CC 3ee3ffeb
	; string "\partnerid\"
	ldr      r2, [pc, #0xb58]         ; 020423D0 582b9fe5
	mov      r0, r5                   ; 020423D4 0500a0e1
	add      r1, r4, #0x18            ; 020423D8 181084e2
	bl       TextDrawCstr             ; 020423DC 2ee3ffeb
	ldr      r2, [sp, #0x2c]          ; 020423E0 2c209de5
	mov      r0, r5                   ; 020423E4 0500a0e1
	ldr      r2, [r2, #0x1a4]         ; 020423E8 a42192e5
	add      r1, r4, #0x18            ; 020423EC 181084e2
	bl       Sub_0203B0CC             ; 020423F0 35e3ffeb
	ldrsb    r0, [r4, #0x28]          ; 020423F4 d802d4e1
	cmp      r0, #0                   ; 020423F8 000050e3
	beq      .loc_02042420            ; 020423FC 0700000a
	; string "\nick\"
	ldr      r2, [pc, #0xb2c]         ; 02042400 2c2b9fe5
	mov      r0, r5                   ; 02042404 0500a0e1
	add      r1, r4, #0x18            ; 02042408 181084e2
	bl       TextDrawCstr             ; 0204240C 22e3ffeb
	mov      r0, r5                   ; 02042410 0500a0e1
	add      r1, r4, #0x18            ; 02042414 181084e2
	add      r2, r4, #0x28            ; 02042418 282084e2
	bl       TextDrawCstr             ; 0204241C 1ee3ffeb
.loc_02042420:
	ldrsb    r0, [r4, #0x47]          ; 02042420 d704d4e1
	cmp      r0, #0                   ; 02042424 000050e3
	beq      .loc_0204244C            ; 02042428 0700000a
	; string "\uniquenick\"
	ldr      r2, [pc, #0xb04]         ; 0204242C 042b9fe5
	mov      r0, r5                   ; 02042430 0500a0e1
	add      r1, r4, #0x18            ; 02042434 181084e2
	bl       TextDrawCstr             ; 02042438 17e3ffeb
	mov      r0, r5                   ; 0204243C 0500a0e1
	add      r1, r4, #0x18            ; 02042440 181084e2
	add      r2, r4, #0x47            ; 02042444 472084e2
	bl       TextDrawCstr             ; 02042448 13e3ffeb
.loc_0204244C:
	ldrsb    r0, [r4, #0x5c]          ; 0204244C dc05d4e1
	cmp      r0, #0                   ; 02042450 000050e3
	beq      .loc_02042478            ; 02042454 0700000a
	; string "\email\"
	ldr      r2, [pc, #0xadc]         ; 02042458 dc2a9fe5
	mov      r0, r5                   ; 0204245C 0500a0e1
	add      r1, r4, #0x18            ; 02042460 181084e2
	bl       TextDrawCstr             ; 02042464 0ce3ffeb
	mov      r0, r5                   ; 02042468 0500a0e1
	add      r1, r4, #0x18            ; 0204246C 181084e2
	add      r2, r4, #0x5c            ; 02042470 5c2084e2
	bl       TextDrawCstr             ; 02042474 08e3ffeb
.loc_02042478:
	ldrsb    r0, [r4, #0x8f]          ; 02042478 df08d4e1
	cmp      r0, #0                   ; 0204247C 000050e3
	beq      .loc_020424A4            ; 02042480 0700000a
	; string "\firstname\"
	ldr      r2, [pc, #0xab4]         ; 02042484 b42a9fe5
	mov      r0, r5                   ; 02042488 0500a0e1
	add      r1, r4, #0x18            ; 0204248C 181084e2
	bl       TextDrawCstr             ; 02042490 01e3ffeb
	mov      r0, r5                   ; 02042494 0500a0e1
	add      r1, r4, #0x18            ; 02042498 181084e2
	add      r2, r4, #0x8f            ; 0204249C 8f2084e2
	bl       TextDrawCstr             ; 020424A0 fde2ffeb
.loc_020424A4:
	ldrsb    r0, [r4, #0xae]          ; 020424A4 de0ad4e1
	cmp      r0, #0                   ; 020424A8 000050e3
	beq      .loc_020424D0            ; 020424AC 0700000a
	; string "\lastname\"
	ldr      r2, [pc, #0xa8c]         ; 020424B0 8c2a9fe5
	mov      r0, r5                   ; 020424B4 0500a0e1
	add      r1, r4, #0x18            ; 020424B8 181084e2
	bl       TextDrawCstr             ; 020424BC f6e2ffeb
	mov      r0, r5                   ; 020424C0 0500a0e1
	add      r1, r4, #0x18            ; 020424C4 181084e2
	add      r2, r4, #0xae            ; 020424C8 ae2084e2
	bl       TextDrawCstr             ; 020424CC f2e2ffeb
.loc_020424D0:
	ldr      r0, [r4, #0x134]         ; 020424D0 340194e5
	cmp      r0, #0                   ; 020424D4 000050e3
	beq      .loc_020424FC            ; 020424D8 0700000a
	; string "\icquin\"
	ldr      r2, [pc, #0xa64]         ; 020424DC 642a9fe5
	mov      r0, r5                   ; 020424E0 0500a0e1
	add      r1, r4, #0x18            ; 020424E4 181084e2
	bl       TextDrawCstr             ; 020424E8 ebe2ffeb
	ldr      r2, [r4, #0x134]         ; 020424EC 342194e5
	mov      r0, r5                   ; 020424F0 0500a0e1
	add      r1, r4, #0x18            ; 020424F4 181084e2
	bl       Sub_0203B0CC             ; 020424F8 f3e2ffeb
.loc_020424FC:
	ldr      r0, [r4, #0x138]         ; 020424FC 380194e5
	cmp      r0, #0                   ; 02042500 000050e3
	ble      .loc_02042A48            ; 02042504 4f0100da
	; string "\skip\"
	ldr      r2, [pc, #0xa3c]         ; 02042508 3c2a9fe5
	mov      r0, r5                   ; 0204250C 0500a0e1
	add      r1, r4, #0x18            ; 02042510 181084e2
	bl       TextDrawCstr             ; 02042514 e0e2ffeb
	ldr      r2, [r4, #0x138]         ; 02042518 382194e5
.loc_0204251C:
	mov      r0, r5                   ; 0204251C 0500a0e1
	add      r1, r4, #0x18            ; 02042520 181084e2
	b        .loc_02042A44            ; 02042524 460100ea
.loc_02042528:
	cmp      r0, #2                   ; 02042528 020050e3
	bne      .loc_02042584            ; 0204252C 1400001a
	; string "\valid\"
	ldr      r2, [pc, #0xa18]         ; 02042530 182a9fe5
	mov      r0, r5                   ; 02042534 0500a0e1
	add      r1, r4, #0x18            ; 02042538 181084e2
	bl       TextDrawCstr             ; 0204253C d6e2ffeb
	; string "\email\"
	ldr      r2, [pc, #0x9f4]         ; 02042540 f4299fe5
	mov      r0, r5                   ; 02042544 0500a0e1
	add      r1, r4, #0x18            ; 02042548 181084e2
	bl       TextDrawCstr             ; 0204254C d2e2ffeb
	mov      r0, r5                   ; 02042550 0500a0e1
	add      r1, r4, #0x18            ; 02042554 181084e2
	add      r2, r4, #0x5c            ; 02042558 5c2084e2
	bl       TextDrawCstr             ; 0204255C cee2ffeb
.loc_02042560:
	; string "\partnerid\"
	ldr      r2, [pc, #0x9c8]         ; 02042560 c8299fe5
	mov      r0, r5                   ; 02042564 0500a0e1
	add      r1, r4, #0x18            ; 02042568 181084e2
	bl       TextDrawCstr             ; 0204256C cae2ffeb
	ldr      r2, [sp, #0x2c]          ; 02042570 2c209de5
	mov      r0, r5                   ; 02042574 0500a0e1
	ldr      r2, [r2, #0x1a4]         ; 02042578 a42192e5
	add      r1, r4, #0x18            ; 0204257C 181084e2
.loc_02042580:
	b        .loc_02042A44            ; 02042580 2f0100ea
.loc_02042584:
	cmp      r0, #3                   ; 02042584 030050e3
	bne      .loc_02042614            ; 02042588 2100001a
	; string "\nicks\"
	ldr      r2, [pc, #0x9c0]         ; 0204258C c0299fe5
	mov      r0, r5                   ; 02042590 0500a0e1
	add      r1, r4, #0x18            ; 02042594 181084e2
	bl       TextDrawCstr             ; 02042598 bfe2ffeb
	; string "\email\"
	ldr      r2, [pc, #0x998]         ; 0204259C 98299fe5
	mov      r0, r5                   ; 020425A0 0500a0e1
	add      r1, r4, #0x18            ; 020425A4 181084e2
	bl       TextDrawCstr             ; 020425A8 bbe2ffeb
	mov      r0, r5                   ; 020425AC 0500a0e1
	add      r1, r4, #0x18            ; 020425B0 181084e2
	add      r2, r4, #0x5c            ; 020425B4 5c2084e2
	bl       TextDrawCstr             ; 020425B8 b7e2ffeb
	add      r6, sp, #0x98            ; 020425BC 98608de2
	add      r0, r4, #0xcd            ; 020425C0 cd0084e2
	mov      r1, r6                   ; 020425C4 0610a0e1
	bl       Sub_02044B00             ; 020425C8 4c0900eb
	; string "\passenc\"
	ldr      r2, [pc, #0x984]         ; 020425CC 84299fe5
	mov      r0, r5                   ; 020425D0 0500a0e1
	add      r1, r4, #0x18            ; 020425D4 181084e2
	bl       TextDrawCstr             ; 020425D8 afe2ffeb
	mov      r2, r6                   ; 020425DC 0620a0e1
	mov      r0, r5                   ; 020425E0 0500a0e1
	add      r1, r4, #0x18            ; 020425E4 181084e2
	bl       TextDrawCstr             ; 020425E8 abe2ffeb
	; string "\namespaceid\"
	ldr      r2, [pc, #0x938]         ; 020425EC 38299fe5
	mov      r0, r5                   ; 020425F0 0500a0e1
	add      r1, r4, #0x18            ; 020425F4 181084e2
	bl       TextDrawCstr             ; 020425F8 a7e2ffeb
	ldr      r2, [sp, #0x2c]          ; 020425FC 2c209de5
	mov      r0, r5                   ; 02042600 0500a0e1
	ldr      r2, [r2, #0x60c]         ; 02042604 0c2692e5
	add      r1, r4, #0x18            ; 02042608 181084e2
	bl       Sub_0203B0CC             ; 0204260C aee2ffeb
	b        .loc_02042560            ; 02042610 d2ffffea
.loc_02042614:
	cmp      r0, #4                   ; 02042614 040050e3
	bne      .loc_02042694            ; 02042618 1d00001a
	; string "\pmatch\"
	ldr      r2, [pc, #0x938]         ; 0204261C 38299fe5
	mov      r0, r5                   ; 02042620 0500a0e1
	add      r1, r4, #0x18            ; 02042624 181084e2
	bl       TextDrawCstr             ; 02042628 9be2ffeb
	; string "\sesskey\"
	ldr      r2, [pc, #0x8f0]         ; 0204262C f0289fe5
	mov      r0, r5                   ; 02042630 0500a0e1
	add      r1, r4, #0x18            ; 02042634 181084e2
	bl       TextDrawCstr             ; 02042638 97e2ffeb
	ldr      r0, [sp, #0x2c]          ; 0204263C 2c009de5
	add      r1, r4, #0x18            ; 02042640 181084e2
	ldr      r2, [r0, #0x198]         ; 02042644 982190e5
	mov      r0, r5                   ; 02042648 0500a0e1
	bl       Sub_0203B0CC             ; 0204264C 9ee2ffeb
	; string "\profileid\"
	ldr      r2, [pc, #0x8d0]         ; 02042650 d0289fe5
	mov      r0, r5                   ; 02042654 0500a0e1
	add      r1, r4, #0x18            ; 02042658 181084e2
	bl       TextDrawCstr             ; 0204265C 8ee2ffeb
	ldr      r2, [sp, #0x2c]          ; 02042660 2c209de5
	mov      r0, r5                   ; 02042664 0500a0e1
	ldr      r2, [r2, #0x1a0]         ; 02042668 a02192e5
	add      r1, r4, #0x18            ; 0204266C 181084e2
	bl       Sub_0203B0CC             ; 02042670 95e2ffeb
	; string "\productid\"
	ldr      r2, [pc, #0x8e4]         ; 02042674 e4289fe5
	mov      r0, r5                   ; 02042678 0500a0e1
	add      r1, r4, #0x18            ; 0204267C 181084e2
	bl       TextDrawCstr             ; 02042680 85e2ffeb
	mov      r0, r5                   ; 02042684 0500a0e1
	add      r1, r4, #0x18            ; 02042688 181084e2
	ldr      r2, [r4, #0x13c]         ; 0204268C 3c2194e5
	b        .loc_02042580            ; 02042690 baffffea
.loc_02042694:
	cmp      r0, #5                   ; 02042694 050050e3
	bne      .loc_02042744            ; 02042698 2900001a
	; string "\check\"
	ldr      r2, [pc, #0x8c0]         ; 0204269C c0289fe5
	mov      r0, r5                   ; 020426A0 0500a0e1
	add      r1, r4, #0x18            ; 020426A4 181084e2
	bl       TextDrawCstr             ; 020426A8 7be2ffeb
	; string "\nick\"
	ldr      r2, [pc, #0x880]         ; 020426AC 80289fe5
	mov      r0, r5                   ; 020426B0 0500a0e1
	add      r1, r4, #0x18            ; 020426B4 181084e2
	bl       TextDrawCstr             ; 020426B8 77e2ffeb
	mov      r0, r5                   ; 020426BC 0500a0e1
	add      r1, r4, #0x18            ; 020426C0 181084e2
	add      r2, r4, #0x28            ; 020426C4 282084e2
	bl       TextDrawCstr             ; 020426C8 73e2ffeb
	; string "\email\"
	ldr      r2, [pc, #0x868]         ; 020426CC 68289fe5
	mov      r0, r5                   ; 020426D0 0500a0e1
	add      r1, r4, #0x18            ; 020426D4 181084e2
	bl       TextDrawCstr             ; 020426D8 6fe2ffeb
	mov      r0, r5                   ; 020426DC 0500a0e1
	add      r1, r4, #0x18            ; 020426E0 181084e2
	add      r2, r4, #0x5c            ; 020426E4 5c2084e2
	bl       TextDrawCstr             ; 020426E8 6be2ffeb
	; string "\partnerid\"
	ldr      r2, [pc, #0x83c]         ; 020426EC 3c289fe5
	mov      r0, r5                   ; 020426F0 0500a0e1
	add      r1, r4, #0x18            ; 020426F4 181084e2
	bl       TextDrawCstr             ; 020426F8 67e2ffeb
	ldr      r2, [sp, #0x2c]          ; 020426FC 2c209de5
	mov      r0, r5                   ; 02042700 0500a0e1
	ldr      r2, [r2, #0x1a4]         ; 02042704 a42192e5
	add      r1, r4, #0x18            ; 02042708 181084e2
	bl       Sub_0203B0CC             ; 0204270C 6ee2ffeb
	add      r6, sp, #0x98            ; 02042710 98608de2
	add      r0, r4, #0xcd            ; 02042714 cd0084e2
	mov      r1, r6                   ; 02042718 0610a0e1
	bl       Sub_02044B00             ; 0204271C f70800eb
	; string "\passenc\"
	ldr      r2, [pc, #0x830]         ; 02042720 30289fe5
	mov      r0, r5                   ; 02042724 0500a0e1
	add      r1, r4, #0x18            ; 02042728 181084e2
	bl       TextDrawCstr             ; 0204272C 5ae2ffeb
	mov      r2, r6                   ; 02042730 0620a0e1
	mov      r0, r5                   ; 02042734 0500a0e1
	add      r1, r4, #0x18            ; 02042738 181084e2
	bl       TextDrawCstr             ; 0204273C 56e2ffeb
	b        .loc_02042A48            ; 02042740 c00000ea
.loc_02042744:
	cmp      r0, #6                   ; 02042744 060050e3
	bne      .loc_0204287C            ; 02042748 4b00001a
	; string "\newuser\"
	ldr      r2, [pc, #0x814]         ; 0204274C 14289fe5
	mov      r0, r5                   ; 02042750 0500a0e1
	add      r1, r4, #0x18            ; 02042754 181084e2
	bl       TextDrawCstr             ; 02042758 4fe2ffeb
	; string "\nick\"
	ldr      r2, [pc, #0x7d0]         ; 0204275C d0279fe5
	mov      r0, r5                   ; 02042760 0500a0e1
	add      r1, r4, #0x18            ; 02042764 181084e2
	bl       TextDrawCstr             ; 02042768 4be2ffeb
	mov      r0, r5                   ; 0204276C 0500a0e1
	add      r1, r4, #0x18            ; 02042770 181084e2
	add      r2, r4, #0x28            ; 02042774 282084e2
	bl       TextDrawCstr             ; 02042778 47e2ffeb
	; string "\email\"
	ldr      r2, [pc, #0x7b8]         ; 0204277C b8279fe5
	mov      r0, r5                   ; 02042780 0500a0e1
	add      r1, r4, #0x18            ; 02042784 181084e2
	bl       TextDrawCstr             ; 02042788 43e2ffeb
	mov      r0, r5                   ; 0204278C 0500a0e1
	add      r1, r4, #0x18            ; 02042790 181084e2
	add      r2, r4, #0x5c            ; 02042794 5c2084e2
	bl       TextDrawCstr             ; 02042798 3fe2ffeb
	add      r6, sp, #0x98            ; 0204279C 98608de2
	add      r0, r4, #0xcd            ; 020427A0 cd0084e2
	mov      r1, r6                   ; 020427A4 0610a0e1
	bl       Sub_02044B00             ; 020427A8 d40800eb
	; string "\passenc\"
	ldr      r2, [pc, #0x7a4]         ; 020427AC a4279fe5
	mov      r0, r5                   ; 020427B0 0500a0e1
	add      r1, r4, #0x18            ; 020427B4 181084e2
	bl       TextDrawCstr             ; 020427B8 37e2ffeb
	mov      r2, r6                   ; 020427BC 0620a0e1
	mov      r0, r5                   ; 020427C0 0500a0e1
	add      r1, r4, #0x18            ; 020427C4 181084e2
	bl       TextDrawCstr             ; 020427C8 33e2ffeb
	; string "\productID\"
	ldr      r2, [pc, #0x798]         ; 020427CC 98279fe5
	mov      r0, r5                   ; 020427D0 0500a0e1
	add      r1, r4, #0x18            ; 020427D4 181084e2
	bl       TextDrawCstr             ; 020427D8 2fe2ffeb
	ldr      r2, [sp, #0x2c]          ; 020427DC 2c209de5
	mov      r0, r5                   ; 020427E0 0500a0e1
	ldr      r2, [r2, #0x608]         ; 020427E4 082692e5
	add      r1, r4, #0x18            ; 020427E8 181084e2
	bl       Sub_0203B0CC             ; 020427EC 36e2ffeb
	; string "\namespaceid\"
	ldr      r2, [pc, #0x734]         ; 020427F0 34279fe5
	mov      r0, r5                   ; 020427F4 0500a0e1
	add      r1, r4, #0x18            ; 020427F8 181084e2
	bl       TextDrawCstr             ; 020427FC 26e2ffeb
	ldr      r2, [sp, #0x2c]          ; 02042800 2c209de5
	mov      r0, r5                   ; 02042804 0500a0e1
	ldr      r2, [r2, #0x60c]         ; 02042808 0c2692e5
	add      r1, r4, #0x18            ; 0204280C 181084e2
	bl       Sub_0203B0CC             ; 02042810 2de2ffeb
	; string "\uniquenick\"
	ldr      r2, [pc, #0x71c]         ; 02042814 1c279fe5
	mov      r0, r5                   ; 02042818 0500a0e1
	add      r1, r4, #0x18            ; 0204281C 181084e2
	bl       TextDrawCstr             ; 02042820 1de2ffeb
	mov      r0, r5                   ; 02042824 0500a0e1
	add      r1, r4, #0x18            ; 02042828 181084e2
	add      r2, r4, #0x47            ; 0204282C 472084e2
	bl       TextDrawCstr             ; 02042830 19e2ffeb
	ldrsb    r0, [r4, #0xec]          ; 02042834 dc0ed4e1
	cmp      r0, #0                   ; 02042838 000050e3
	beq      .loc_02042860            ; 0204283C 0700000a
	; string "\cdkey\"
	ldr      r2, [pc, #0x728]         ; 02042840 28279fe5
	mov      r0, r5                   ; 02042844 0500a0e1
	add      r1, r4, #0x18            ; 02042848 181084e2
	bl       TextDrawCstr             ; 0204284C 12e2ffeb
	mov      r0, r5                   ; 02042850 0500a0e1
	add      r1, r4, #0x18            ; 02042854 181084e2
	add      r2, r4, #0xec            ; 02042858 ec2084e2
	bl       TextDrawCstr             ; 0204285C 0ee2ffeb
.loc_02042860:
	; string "\partnerid\"
	ldr      r2, [pc, #0x6c8]         ; 02042860 c8269fe5
	mov      r0, r5                   ; 02042864 0500a0e1
	add      r1, r4, #0x18            ; 02042868 181084e2
	bl       TextDrawCstr             ; 0204286C 0ae2ffeb
	ldr      r0, [sp, #0x2c]          ; 02042870 2c009de5
	ldr      r2, [r0, #0x1a4]         ; 02042874 a42190e5
	b        .loc_0204251C            ; 02042878 27ffffea
.loc_0204287C:
	cmp      r0, #7                   ; 0204287C 070050e3
	bne      .loc_020428E0            ; 02042880 1600001a
	; string "\others\"
	ldr      r2, [pc, #0x6e8]         ; 02042884 e8269fe5
	mov      r0, r5                   ; 02042888 0500a0e1
	add      r1, r4, #0x18            ; 0204288C 181084e2
	bl       TextDrawCstr             ; 02042890 01e2ffeb
	; string "\sesskey\"
	ldr      r2, [pc, #0x688]         ; 02042894 88269fe5
	mov      r0, r5                   ; 02042898 0500a0e1
	add      r1, r4, #0x18            ; 0204289C 181084e2
	bl       TextDrawCstr             ; 020428A0 fde1ffeb
	ldr      r0, [sp, #0x2c]          ; 020428A4 2c009de5
	add      r1, r4, #0x18            ; 020428A8 181084e2
	ldr      r2, [r0, #0x198]         ; 020428AC 982190e5
	mov      r0, r5                   ; 020428B0 0500a0e1
	bl       Sub_0203B0CC             ; 020428B4 04e2ffeb
	; string "\profileid\"
	ldr      r2, [pc, #0x668]         ; 020428B8 68269fe5
	mov      r0, r5                   ; 020428BC 0500a0e1
	add      r1, r4, #0x18            ; 020428C0 181084e2
	bl       TextDrawCstr             ; 020428C4 f4e1ffeb
	ldr      r2, [sp, #0x2c]          ; 020428C8 2c209de5
	mov      r0, r5                   ; 020428CC 0500a0e1
	ldr      r2, [r2, #0x1a0]         ; 020428D0 a02192e5
	add      r1, r4, #0x18            ; 020428D4 181084e2
	bl       Sub_0203B0CC             ; 020428D8 fbe1ffeb
	b        .loc_02042A24            ; 020428DC 500000ea
.loc_020428E0:
	cmp      r0, #9                   ; 020428E0 090050e3
	bne      .loc_020429EC            ; 020428E4 4000001a
	; string "\otherslist\"
	ldr      r2, [pc, #0x688]         ; 020428E8 88269fe5
	mov      r0, r5                   ; 020428EC 0500a0e1
	add      r1, r4, #0x18            ; 020428F0 181084e2
	bl       TextDrawCstr             ; 020428F4 e8e1ffeb
	; string "\sesskey\"
	ldr      r2, [pc, #0x624]         ; 020428F8 24269fe5
	mov      r0, r5                   ; 020428FC 0500a0e1
	add      r1, r4, #0x18            ; 02042900 181084e2
	bl       TextDrawCstr             ; 02042904 e4e1ffeb
	ldr      r0, [sp, #0x2c]          ; 02042908 2c009de5
	add      r1, r4, #0x18            ; 0204290C 181084e2
	ldr      r2, [r0, #0x198]         ; 02042910 982190e5
	mov      r0, r5                   ; 02042914 0500a0e1
	bl       Sub_0203B0CC             ; 02042918 ebe1ffeb
	; string "\profileid\"
	ldr      r2, [pc, #0x604]         ; 0204291C 04269fe5
	mov      r0, r5                   ; 02042920 0500a0e1
	add      r1, r4, #0x18            ; 02042924 181084e2
	bl       TextDrawCstr             ; 02042928 dbe1ffeb
	ldr      r2, [sp, #0x2c]          ; 0204292C 2c209de5
	mov      r0, r5                   ; 02042930 0500a0e1
	ldr      r2, [r2, #0x1a0]         ; 02042934 a02192e5
	add      r1, r4, #0x18            ; 02042938 181084e2
	bl       Sub_0203B0CC             ; 0204293C e2e1ffeb
	; string "\numopids\"
	ldr      r2, [pc, #0x634]         ; 02042940 34269fe5
	mov      r0, r5                   ; 02042944 0500a0e1
	add      r1, r4, #0x18            ; 02042948 181084e2
	bl       TextDrawCstr             ; 0204294C d2e1ffeb
	ldr      r2, [r4, #0x150]         ; 02042950 502194e5
	mov      r0, r5                   ; 02042954 0500a0e1
	add      r1, r4, #0x18            ; 02042958 181084e2
	bl       Sub_0203B0CC             ; 0204295C dae1ffeb
	; string "\opids\"
	ldr      r2, [pc, #0x618]         ; 02042960 18269fe5
	mov      r0, r5                   ; 02042964 0500a0e1
	add      r1, r4, #0x18            ; 02042968 181084e2
	bl       TextDrawCstr             ; 0204296C cae1ffeb
	ldr      r0, [r4, #0x14c]         ; 02042970 4c0194e5
	cmp      r0, #0                   ; 02042974 000050e3
	beq      .loc_020429D0            ; 02042978 1400000a
	ldr      r2, [r0]                 ; 0204297C 002090e5
	mov      r0, r5                   ; 02042980 0500a0e1
	add      r1, r4, #0x18            ; 02042984 181084e2
	bl       Sub_0203B0CC             ; 02042988 cfe1ffeb
	ldr      r0, [r4, #0x150]         ; 0204298C 500194e5
	cmp      r0, #1                   ; 02042990 010050e3
	ble      .loc_020429D0            ; 02042994 0d0000da
	; ptr 0x0214DDE4
	ldr      r6, [pc, #0x5e4]         ; 02042998 e4659fe5
.loc_0204299C:
	mov      r0, r5                   ; 0204299C 0500a0e1
	mov      r2, r6                   ; 020429A0 0620a0e1
	add      r1, r4, #0x18            ; 020429A4 181084e2
	bl       TextDrawCstr             ; 020429A8 bbe1ffeb
	ldr      r1, [r4, #0x14c]         ; 020429AC 4c1194e5
	mov      r0, r5                   ; 020429B0 0500a0e1
	ldr      r2, [r1, sb, lsl #2]     ; 020429B4 092191e7
	add      r1, r4, #0x18            ; 020429B8 181084e2
	bl       Sub_0203B0CC             ; 020429BC c2e1ffeb
	ldr      r0, [r4, #0x150]         ; 020429C0 500194e5
	add      sb, sb, #1               ; 020429C4 019089e2
	cmp      sb, r0                   ; 020429C8 000059e1
	blt      .loc_0204299C            ; 020429CC f2ffffba
.loc_020429D0:
	; string "\namespaceid\"
	ldr      r2, [pc, #0x554]         ; 020429D0 54259fe5
	mov      r0, r5                   ; 020429D4 0500a0e1
	add      r1, r4, #0x18            ; 020429D8 181084e2
	bl       TextDrawCstr             ; 020429DC aee1ffeb
	ldr      r0, [sp, #0x2c]          ; 020429E0 2c009de5
	ldr      r2, [r0, #0x60c]         ; 020429E4 0c2690e5
	b        .loc_0204251C            ; 020429E8 cbfeffea
.loc_020429EC:
	cmp      r0, #8                   ; 020429EC 080050e3
	bne      .loc_02042A48            ; 020429F0 1400001a
	; string "\uniquesearch\"
	ldr      r2, [pc, #0x58c]         ; 020429F4 8c259fe5
	mov      r0, r5                   ; 020429F8 0500a0e1
	add      r1, r4, #0x18            ; 020429FC 181084e2
	bl       TextDrawCstr             ; 02042A00 a5e1ffeb
	; string "\preferrednick\"
	ldr      r2, [pc, #0x580]         ; 02042A04 80259fe5
	mov      r0, r5                   ; 02042A08 0500a0e1
	add      r1, r4, #0x18            ; 02042A0C 181084e2
	bl       TextDrawCstr             ; 02042A10 a1e1ffeb
	mov      r0, r5                   ; 02042A14 0500a0e1
	add      r1, r4, #0x18            ; 02042A18 181084e2
	add      r2, r4, #0x47            ; 02042A1C 472084e2
	bl       TextDrawCstr             ; 02042A20 9de1ffeb
.loc_02042A24:
	; string "\namespaceid\"
	ldr      r2, [pc, #0x500]         ; 02042A24 00259fe5
	mov      r0, r5                   ; 02042A28 0500a0e1
	add      r1, r4, #0x18            ; 02042A2C 181084e2
	bl       TextDrawCstr             ; 02042A30 99e1ffeb
	ldr      r2, [sp, #0x2c]          ; 02042A34 2c209de5
	mov      r0, r5                   ; 02042A38 0500a0e1
	ldr      r2, [r2, #0x60c]         ; 02042A3C 0c2692e5
	add      r1, r4, #0x18            ; 02042A40 181084e2
.loc_02042A44:
	bl       Sub_0203B0CC             ; 02042A44 a0e1ffeb
.loc_02042A48:
	; string "\gamename\"
	ldr      r2, [pc, #0x540]         ; 02042A48 40259fe5
	mov      r0, r5                   ; 02042A4C 0500a0e1
	add      r1, r4, #0x18            ; 02042A50 181084e2
	bl       TextDrawCstr             ; 02042A54 90e1ffeb
	ldr      r2, [pc, #0x534]         ; 02042A58 34259fe5
	mov      r0, r5                   ; 02042A5C 0500a0e1
	add      r1, r4, #0x18            ; 02042A60 181084e2
	bl       TextDrawCstr             ; 02042A64 8ce1ffeb
	; string "\final\"
	ldr      r2, [pc, #0x528]         ; 02042A68 28259fe5
	mov      r0, r5                   ; 02042A6C 0500a0e1
	add      r1, r4, #0x18            ; 02042A70 181084e2
	bl       TextDrawCstr             ; 02042A74 88e1ffeb
	ldr      r0, [sp, #0x1c]          ; 02042A78 1c009de5
	mov      r1, #4                   ; 02042A7C 0410a0e3
	str      r1, [r0, #0x14]          ; 02042A80 141080e5
	b        .loc_020441EC            ; 02042A84 d80500ea
.loc_02042A88:
	cmp      r0, #4                   ; 02042A88 040050e3
	bne      .loc_020441EC            ; 02042A8C d605001a
	stm      sp, {r6, r7}             ; 02042A90 c0008de8
	ldr      r1, [r4, #4]             ; 02042A94 041094e5
	add      r3, sp, #0x74            ; 02042A98 74308de2
	mov      r0, r5                   ; 02042A9C 0500a0e1
	add      r2, r4, #8               ; 02042AA0 082084e2
	bl       Filesys_0203B3B0         ; 02042AA4 41e2ffeb
	cmp      r0, #0                   ; 02042AA8 000050e3
	beq      .loc_02042AF4            ; 02042AAC 1000000a
	cmp      r0, #3                   ; 02042AB0 030050e3
	addne    sp, sp, #0xc8            ; 02042AB4 c8d08d12
	mov      r4, #3                   ; 02042AB8 0340a0e3
	addne    sp, sp, #0x400           ; 02042ABC 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042AC0 f88fbd18
	; string "There was an error reading from the server."
	ldr      r2, [pc, #0x4d0]         ; 02042AC4 d0249fe5
	mov      r0, r5                   ; 02042AC8 0500a0e1
	add      r1, sb, #0xd00           ; 02042ACC 0d1c89e2
	bl       Sub_02044AC8             ; 02042AD0 fc0700eb
	mov      r0, r5                   ; 02042AD4 0500a0e1
	mov      r1, r4                   ; 02042AD8 0410a0e1
	mov      r2, #0                   ; 02042ADC 0020a0e3
	bl       Sub_0203B9A8             ; 02042AE0 b0e3ffeb
	add      sp, sp, #0xc8            ; 02042AE4 c8d08de2
	add      sp, sp, #0x400           ; 02042AE8 01db8de2
	mov      r0, r4                   ; 02042AEC 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042AF0 f88fbde8
.loc_02042AF4:
	ldr      r0, [sp, #0x1c]          ; 02042AF4 1c009de5
	mov      r6, #3                   ; 02042AF8 0360a0e3
	ldr      r0, [r0, #8]             ; 02042AFC 080090e5
	cmp      r0, #0                   ; 02042B00 000050e3
	beq      .loc_02042B54            ; 02042B04 1200000a
	bl       Timer_020358B4           ; 02042B08 69cbffeb
	ldr      r2, [r4, #0x148]         ; 02042B0C 482194e5
	ldr      r1, [pc, #0x3f4]         ; 02042B10 f4139fe5
	sub      r0, r0, r2               ; 02042B14 020040e0
	cmp      r0, r1                   ; 02042B18 010050e1
	bls      .loc_02042B54            ; 02042B1C 0c00009a
	ldr      r1, [pc, #0x3e8]         ; 02042B20 e8139fe5
	; string "The search timed out"
	ldr      r2, [pc, #0x3e8]         ; 02042B24 e8239fe5
	mov      r0, r5                   ; 02042B28 0500a0e1
	str      sb, [r4, #0x144]         ; 02042B2C 449184e5
	bl       Sub_02044AC8             ; 02042B30 e40700eb
	mov      r0, r5                   ; 02042B34 0500a0e1
	mov      r1, r6                   ; 02042B38 0610a0e1
	mov      r2, #0                   ; 02042B3C 0020a0e3
	bl       Sub_0203B9A8             ; 02042B40 98e3ffeb
	add      sp, sp, #0xc8            ; 02042B44 c8d08de2
	add      sp, sp, #0x400           ; 02042B48 01db8de2
	mov      r0, r6                   ; 02042B4C 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042B50 f88fbde8
.loc_02042B54:
	ldr      r0, [r4, #8]             ; 02042B54 080094e5
	; string "\final\"
	ldr      r1, [pc, #0x438]         ; 02042B58 38149fe5
	bl       Memcpy_0201ECDC          ; 02042B5C 5e70ffeb
	cmp      r0, #0                   ; 02042B60 000050e3
	beq      .loc_020441EC            ; 02042B64 a005000a
	mov      fp, #0                   ; 02042B68 00b0a0e3
	ldr      r0, [sp, #0x1c]          ; 02042B6C 1c009de5
	str      fp, [sp, #0x80]          ; 02042B70 80b08de5
	mov      r1, #5                   ; 02042B74 0510a0e3
	str      r1, [r0, #0x14]          ; 02042B78 141080e5
	ldr      r1, [r4, #8]             ; 02042B7C 081094e5
	mov      r0, r5                   ; 02042B80 0500a0e1
	mov      r2, #1                   ; 02042B84 0120a0e3
	bl       Sub_020446F4             ; 02042B88 d90600eb
	cmp      r0, #0                   ; 02042B8C 000050e3
	addne    sp, sp, #0xc8            ; 02042B90 c8d08d12
	movne    r0, #1                   ; 02042B94 0100a013
	strne    r0, [r4, #0x144]         ; 02042B98 44018415
	addne    sp, sp, #0x400           ; 02042B9C 01db8d12
	movne    r0, #4                   ; 02042BA0 0400a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042BA4 f88fbd18
	ldr      r0, [r4]                 ; 02042BA8 000094e5
	add      r7, sp, #0xc5            ; 02042BAC c5708de2
	cmp      r0, #1                   ; 02042BB0 010050e3
	bne      .loc_02042FD4            ; 02042BB4 0601001a
	mov      r0, #1                   ; 02042BB8 0100a0e3
	add      r0, r0, #0x600           ; 02042BBC 060c80e2
	add      r6, sp, #0x200           ; 02042BC0 026c8de2
	add      r6, r6, #0xc5            ; 02042BC4 c56086e2
	str      fp, [sp, #0x88]          ; 02042BC8 88b08de5
	str      fp, [sp, #0x8c]          ; 02042BCC 8cb08de5
	str      fp, [sp, #0x94]          ; 02042BD0 94b08de5
	str      r0, [sp, #0x90]          ; 02042BD4 90008de5
.loc_02042BD8:
	str      r7, [sp]                 ; 02042BD8 00708de5
	ldr      r1, [r4, #8]             ; 02042BDC 081094e5
	mov      r0, r5                   ; 02042BE0 0500a0e1
	add      r2, sp, #0x80            ; 02042BE4 80208de2
	mov      r3, r6                   ; 02042BE8 0630a0e1
	bl       Sub_02044954             ; 02042BEC 580700eb
	cmp      r0, #0                   ; 02042BF0 000050e3
	addne    sp, sp, #0xc8            ; 02042BF4 c8d08d12
	addne    sp, sp, #0x400           ; 02042BF8 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042BFC f88fbd18
	; string "bsrdone"
	ldr      r1, [pc, #0x398]         ; 02042C00 98139fe5
	mov      r0, r6                   ; 02042C04 0600a0e1
	bl       Sub_0201EB5C             ; 02042C08 d36fffeb
	cmp      r0, #0                   ; 02042C0C 000050e3
	bne      .loc_02042C70            ; 02042C10 1600001a
	str      r7, [sp]                 ; 02042C14 00708de5
	ldr      r1, [r4, #8]             ; 02042C18 081094e5
	mov      r0, r5                   ; 02042C1C 0500a0e1
	add      r2, sp, #0x80            ; 02042C20 80208de2
	mov      r3, r6                   ; 02042C24 0630a0e1
	bl       Sub_02044954             ; 02042C28 490700eb
	cmp      r0, #0                   ; 02042C2C 000050e3
	addne    sp, sp, #0xc8            ; 02042C30 c8d08d12
	addne    sp, sp, #0x400           ; 02042C34 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042C38 f88fbd18
	; string "more"
	ldr      r1, [pc, #0x360]         ; 02042C3C 60139fe5
	mov      r0, r6                   ; 02042C40 0600a0e1
	bl       Sub_0201EB5C             ; 02042C44 c46fffeb
	cmp      r0, #0                   ; 02042C48 000050e3
	bne      .loc_02042C68            ; 02042C4C 0500001a
	; ptr 0x0214DE58
	ldr      r1, [pc, #0x350]         ; 02042C50 50139fe5
	mov      r0, r7                   ; 02042C54 0700a0e1
	bl       Sub_0201EB5C             ; 02042C58 bf6fffeb
	cmp      r0, #0                   ; 02042C5C 000050e3
	movne    r0, #0x600               ; 02042C60 060ca013
	strne    r0, [sp, #0x90]          ; 02042C64 90008d15
.loc_02042C68:
	mov      fp, #1                   ; 02042C68 01b0a0e3
	b        .loc_02042E44            ; 02042C6C 740000ea
.loc_02042C70:
	; ptr 0x0214DE5C
	ldr      r1, [pc, #0x334]         ; 02042C70 34139fe5
	mov      r0, r6                   ; 02042C74 0600a0e1
	bl       Sub_0201EB5C             ; 02042C78 b76fffeb
	cmp      r0, #0                   ; 02042C7C 000050e3
	bne      .loc_02042E0C            ; 02042C80 6100001a
	ldr      r1, [sp, #0x8c]          ; 02042C84 8c109de5
	ldr      r0, [sp, #0x94]          ; 02042C88 94009de5
	add      r2, r1, #1               ; 02042C8C 012081e2
	mov      r1, #0xac                ; 02042C90 ac10a0e3
	mul      r1, r2, r1               ; 02042C94 920101e0
	str      r2, [sp, #0x8c]          ; 02042C98 8c208de5
	bl       Sub_02035FCC             ; 02042C9C caccffeb
	movs     r8, r0                   ; 02042CA0 0080b0e1
	str      r8, [sp, #0x94]          ; 02042CA4 94808de5
	bne      .loc_02042CC8            ; 02042CA8 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #0x2fc]         ; 02042CAC fc129fe5
	mov      r0, r5                   ; 02042CB0 0500a0e1
	bl       Sub_02044AEC             ; 02042CB4 8c0700eb
	add      sp, sp, #0xc8            ; 02042CB8 c8d08de2
	add      sp, sp, #0x400           ; 02042CBC 01db8de2
	mov      r0, #1                   ; 02042CC0 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042CC4 f88fbde8
.loc_02042CC8:
	ldr      r0, [sp, #0x8c]          ; 02042CC8 8c009de5
	mov      r1, #0                   ; 02042CCC 0010a0e3
	sub      r2, r0, #1               ; 02042CD0 012040e2
	mov      r0, #0xac                ; 02042CD4 ac00a0e3
	mul      sb, r2, r0               ; 02042CD8 920009e0
	add      sl, r8, sb               ; 02042CDC 09a088e0
	mov      r0, sl                   ; 02042CE0 0a00a0e1
	mov      r2, #0xac                ; 02042CE4 ac20a0e3
	bl       Sub_0201C62C             ; 02042CE8 4f66ffeb
	mov      r0, r7                   ; 02042CEC 0700a0e1
	bl       Sub_020201C0             ; 02042CF0 3275ffeb
	str      r0, [r8, sb]             ; 02042CF4 090088e7
	mov      sb, #0                   ; 02042CF8 0090a0e3
.loc_02042CFC:
	ldr      r8, [sp, #0x80]          ; 02042CFC 80809de5
	mov      r0, r5                   ; 02042D00 0500a0e1
	str      r7, [sp]                 ; 02042D04 00708de5
	ldr      r1, [r4, #8]             ; 02042D08 081094e5
	add      r2, sp, #0x80            ; 02042D0C 80208de2
	mov      r3, r6                   ; 02042D10 0630a0e1
	bl       Sub_02044954             ; 02042D14 0e0700eb
	cmp      r0, #0                   ; 02042D18 000050e3
	addne    sp, sp, #0xc8            ; 02042D1C c8d08d12
	addne    sp, sp, #0x400           ; 02042D20 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042D24 f88fbd18
	; string "nick"
	ldr      r1, [pc, #0x284]         ; 02042D28 84129fe5
	mov      r0, r6                   ; 02042D2C 0600a0e1
	bl       Sub_0201EB5C             ; 02042D30 896fffeb
	cmp      r0, #0                   ; 02042D34 000050e3
	bne      .loc_02042D50            ; 02042D38 0400001a
	add      r0, sl, #4               ; 02042D3C 04008ae2
.loc_02042D40:
	mov      r1, r7                   ; 02042D40 0710a0e1
	mov      r2, #0x1f                ; 02042D44 1f20a0e3
.loc_02042D48:
	bl       Sub_020446D4             ; 02042D48 610600eb
	b        .loc_02042E00            ; 02042D4C 2b0000ea
.loc_02042D50:
	; string "uniquenick"
	ldr      r1, [pc, #0x260]         ; 02042D50 60129fe5
	mov      r0, r6                   ; 02042D54 0600a0e1
	bl       Sub_0201EB5C             ; 02042D58 7f6fffeb
	cmp      r0, #0                   ; 02042D5C 000050e3
	bne      .loc_02042D74            ; 02042D60 0300001a
	add      r0, sl, #0x23            ; 02042D64 23008ae2
	mov      r1, r7                   ; 02042D68 0710a0e1
	mov      r2, #0x15                ; 02042D6C 1520a0e3
	b        .loc_02042D48            ; 02042D70 f4ffffea
.loc_02042D74:
	; string "firstname"
	ldr      r1, [pc, #0x240]         ; 02042D74 40129fe5
	mov      r0, r6                   ; 02042D78 0600a0e1
	bl       Sub_0201EB5C             ; 02042D7C 766fffeb
	cmp      r0, #0                   ; 02042D80 000050e3
	bne      .loc_02042D90            ; 02042D84 0100001a
	add      r0, sl, #0x38            ; 02042D88 38008ae2
	b        .loc_02042D40            ; 02042D8C ebffffea
.loc_02042D90:
	; string "lastname"
	ldr      r1, [pc, #0x228]         ; 02042D90 28129fe5
	mov      r0, r6                   ; 02042D94 0600a0e1
	bl       Sub_0201EB5C             ; 02042D98 6f6fffeb
	cmp      r0, #0                   ; 02042D9C 000050e3
	bne      .loc_02042DAC            ; 02042DA0 0100001a
	add      r0, sl, #0x57            ; 02042DA4 57008ae2
	b        .loc_02042D40            ; 02042DA8 e4ffffea
.loc_02042DAC:
	; string "email"
	ldr      r1, [pc, #0x210]         ; 02042DAC 10129fe5
	mov      r0, r6                   ; 02042DB0 0600a0e1
	bl       Sub_0201EB5C             ; 02042DB4 686fffeb
	cmp      r0, #0                   ; 02042DB8 000050e3
	bne      .loc_02042DD0            ; 02042DBC 0300001a
	add      r0, sl, #0x76            ; 02042DC0 76008ae2
	mov      r1, r7                   ; 02042DC4 0710a0e1
	mov      r2, #0x33                ; 02042DC8 3320a0e3
	b        .loc_02042D48            ; 02042DCC ddffffea
.loc_02042DD0:
	; ptr 0x0214DE5C
	ldr      r1, [pc, #0x1d4]         ; 02042DD0 d4119fe5
	mov      r0, r6                   ; 02042DD4 0600a0e1
	bl       Sub_0201EB5C             ; 02042DD8 5f6fffeb
	cmp      r0, #0                   ; 02042DDC 000050e3
	beq      .loc_02042DF8            ; 02042DE0 0400000a
	; string "bsrdone"
	ldr      r1, [pc, #0x1b4]         ; 02042DE4 b4119fe5
	mov      r0, r6                   ; 02042DE8 0600a0e1
	bl       Sub_0201EB5C             ; 02042DEC 5a6fffeb
	cmp      r0, #0                   ; 02042DF0 000050e3
	bne      .loc_02042E00            ; 02042DF4 0100001a
.loc_02042DF8:
	str      r8, [sp, #0x80]          ; 02042DF8 80808de5
	mov      sb, #1                   ; 02042DFC 0190a0e3
.loc_02042E00:
	cmp      sb, #0                   ; 02042E00 000059e3
	beq      .loc_02042CFC            ; 02042E04 bcffff0a
	b        .loc_02042E44            ; 02042E08 0d0000ea
.loc_02042E0C:
	mov      r6, #1                   ; 02042E0C 0160a0e3
	; string "Error reading from the search server."
	ldr      r2, [pc, #0x1b0]         ; 02042E10 b0219fe5
	mov      r0, r5                   ; 02042E14 0500a0e1
	mov      r1, r6                   ; 02042E18 0610a0e1
	bl       Sub_02044AC8             ; 02042E1C 290700eb
	mov      r4, #3                   ; 02042E20 0340a0e3
	mov      r0, r5                   ; 02042E24 0500a0e1
	mov      r1, r4                   ; 02042E28 0410a0e1
	mov      r2, r6                   ; 02042E2C 0620a0e1
	bl       Sub_0203B9A8             ; 02042E30 dce2ffeb
	add      sp, sp, #0xc8            ; 02042E34 c8d08de2
	add      sp, sp, #0x400           ; 02042E38 01db8de2
	mov      r0, r4                   ; 02042E3C 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042E40 f88fbde8
.loc_02042E44:
	cmp      fp, #0                   ; 02042E44 00005be3
	beq      .loc_02042BD8            ; 02042E48 62ffff0a
	ldr      r0, [sp, #0x1c]          ; 02042E4C 1c009de5
	ldr      r6, [sp, #0x90]          ; 02042E50 90609de5
	ldr      r3, [r0, #0xc]           ; 02042E54 0c3090e5
	ldr      r2, [r0, #0x10]          ; 02042E58 102090e5
	str      r3, [sp, #0x78]          ; 02042E5C 78308de5
	str      r2, [sp, #0x7c]          ; 02042E60 7c208de5
	cmp      r3, #0                   ; 02042E64 000053e3
	mov      r7, #0                   ; 02042E68 0070a0e3
	beq      .loc_02042E7C            ; 02042E6C 0200000a
	add      r1, sp, #0x88            ; 02042E70 88108de2
	mov      r0, r5                   ; 02042E74 0500a0e1
	blx      r3                       ; 02042E78 33ff2fe1
.loc_02042E7C:
	cmp      r6, #0x600               ; 02042E7C 060c56e3
	ldreq    r0, [sp, #0x90]          ; 02042E80 90009d05
	cmpeq    r0, #0x600               ; 02042E84 060c5003
	bne      .loc_02042EFC            ; 02042E88 1b00001a
	add      r0, r4, #0x8f            ; 02042E8C 8f0084e2
	str      r0, [sp]                 ; 02042E90 00008de5
	add      r0, r4, #0xae            ; 02042E94 ae0084e2
	str      r0, [sp, #4]             ; 02042E98 04008de5
	ldr      r1, [r4, #0x134]         ; 02042E9C 341194e5
	mov      r0, r5                   ; 02042EA0 0500a0e1
	str      r1, [sp, #8]             ; 02042EA4 08108de5
	ldr      r3, [sp, #0x8c]          ; 02042EA8 8c309de5
	ldr      r2, [r4, #0x138]         ; 02042EAC 382194e5
	add      r1, r4, #0x28            ; 02042EB0 281084e2
	add      r2, r3, r2               ; 02042EB4 022083e0
	str      r2, [sp, #0xc]           ; 02042EB8 0c208de5
	ldr      r2, [sp, #0x1c]          ; 02042EBC 1c209de5
	ldr      r3, [r2, #8]             ; 02042EC0 083092e5
	add      r2, r4, #0x47            ; 02042EC4 472084e2
	str      r3, [sp, #0x10]          ; 02042EC8 10308de5
	ldr      r3, [sp, #0x1c]          ; 02042ECC 1c309de5
	ldr      r6, [r3, #0xc]           ; 02042ED0 0c6093e5
	add      r3, r4, #0x5c            ; 02042ED4 5c3084e2
	str      r6, [sp, #0x14]          ; 02042ED8 14608de5
	ldr      r6, [sp, #0x1c]          ; 02042EDC 1c609de5
	ldr      r6, [r6, #0x10]          ; 02042EE0 106096e5
	str      r6, [sp, #0x18]          ; 02042EE4 18608de5
	bl       WifiNet_02041FCC         ; 02042EE8 37fcffeb
	cmp      r0, #0                   ; 02042EEC 000050e3
	addne    sp, sp, #0xc8            ; 02042EF0 c8d08d12
	addne    sp, sp, #0x400           ; 02042EF4 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02042EF8 f88fbd18
.loc_02042EFC:
	ldr      r0, [sp, #0x94]          ; 02042EFC 94009de5
	bl       Sub_02035FE4             ; 02042F00 37ccffeb
	str      r7, [sp, #0x94]          ; 02042F04 94708de5
	b        .loc_020441E0            ; 02042F08 b40400ea
	.word    0x0000EA60          ; 02042F0C
	.word    0x00000D02          ; 02042F10
	; ptr to string "The search timed out"
	.word    0x0214DC84          ; 02042F14
	.word    0x0214DC9C          ; 02042F18
	; ptr to string "Could not connect to the search manager."
	.word    0x0214DCA0          ; 02042F1C
	; ptr to string "\search\"
	.word    0x0214DCCC          ; 02042F20
	; ptr to string "\sesskey\"
	.word    0x0214DCD8          ; 02042F24
	; ptr to string "\profileid\"
	.word    0x0214DCE4          ; 02042F28
	; ptr to string "\namespaceid\"
	.word    0x0214DCF0          ; 02042F2C
	; ptr to string "\partnerid\"
	.word    0x0214DD00          ; 02042F30
	; ptr to string "\nick\"
	.word    0x0214DD0C          ; 02042F34
	; ptr to string "\uniquenick\"
	.word    0x0214DD14          ; 02042F38
	; ptr to string "\email\"
	.word    0x0214DD24          ; 02042F3C
	; ptr to string "\firstname\"
	.word    0x0214DD2C          ; 02042F40
	; ptr to string "\lastname\"
	.word    0x0214DD38          ; 02042F44
	; ptr to string "\icquin\"
	.word    0x0214DD44          ; 02042F48
	; ptr to string "\skip\"
	.word    0x0214DD50          ; 02042F4C
	; ptr to string "\valid\"
	.word    0x0214DD58          ; 02042F50
	; ptr to string "\nicks\"
	.word    0x0214DD60          ; 02042F54
	; ptr to string "\passenc\"
	.word    0x0214DD68          ; 02042F58
	; ptr to string "\pmatch\"
	.word    0x0214DD74          ; 02042F5C
	; ptr to string "\productid\"
	.word    0x0214DD80          ; 02042F60
	; ptr to string "\check\"
	.word    0x0214DD8C          ; 02042F64
	; ptr to string "\newuser\"
	.word    0x0214DD94          ; 02042F68
	; ptr to string "\productID\"
	.word    0x0214DDA0          ; 02042F6C
	; ptr to string "\cdkey\"
	.word    0x0214DDAC          ; 02042F70
	; ptr to string "\others\"
	.word    0x0214DDB4          ; 02042F74
	; ptr to string "\otherslist\"
	.word    0x0214DDC0          ; 02042F78
	; ptr to string "\numopids\"
	.word    0x0214DDD0          ; 02042F7C
	; ptr to string "\opids\"
	.word    0x0214DDDC          ; 02042F80
	.word    0x0214DDE4          ; 02042F84
	; ptr to string "\uniquesearch\"
	.word    0x0214DDE8          ; 02042F88
	; ptr to string "\preferrednick\"
	.word    0x0214DDF8          ; 02042F8C
	; ptr to string "\gamename\"
	.word    0x0214DE08          ; 02042F90
	.word    0x021642F0          ; 02042F94
	; ptr to string "\final\"
	.word    0x0214DE14          ; 02042F98
	; ptr to string "There was an error reading from the server."
	.word    0x0214DE1C          ; 02042F9C
	; ptr to string "bsrdone"
	.word    0x0214DE48          ; 02042FA0
	; ptr to string "more"
	.word    0x0214DE50          ; 02042FA4
	.word    0x0214DE58          ; 02042FA8
	.word    0x0214DE5C          ; 02042FAC
	; ptr to string "Out of memory."
	.word    0x0214DBAC          ; 02042FB0
	; ptr to string "nick"
	.word    0x0214DE60          ; 02042FB4
	; ptr to string "uniquenick"
	.word    0x0214DE68          ; 02042FB8
	; ptr to string "firstname"
	.word    0x0214DE74          ; 02042FBC
	; ptr to string "lastname"
	.word    0x0214DE80          ; 02042FC0
	; ptr to string "email"
	.word    0x0214DE8C          ; 02042FC4
	; ptr to string "Error reading from the search server."
	.word    0x0214DE94          ; 02042FC8
	.word    0x0214DEBC          ; 02042FCC
	.word    0x0214DEC0          ; 02042FD0
.loc_02042FD4:
	cmp      r0, #2                   ; 02042FD4 020050e3
	bne      .loc_02043100            ; 02042FD8 4800001a
	ldr      r0, [sp, #0x1c]          ; 02042FDC 1c009de5
	add      r6, sp, #0x200           ; 02042FE0 026c8de2
	ldr      r1, [r0, #0xc]           ; 02042FE4 0c1090e5
	ldr      r0, [r0, #0x10]          ; 02042FE8 100090e5
	str      r1, [sp, #0x30]          ; 02042FEC 30108de5
	str      r0, [sp, #0x34]          ; 02042FF0 34008de5
	cmp      r1, #0                   ; 02042FF4 000051e3
	add      r6, r6, #0xc5            ; 02042FF8 c56086e2
	mov      r0, r7                   ; 02042FFC 0700a0e1
	beq      .loc_020441E0            ; 02043000 7604000a
	str      r0, [sp]                 ; 02043004 00008de5
	ldr      r1, [r4, #8]             ; 02043008 081094e5
	add      r2, sp, #0x80            ; 0204300C 80208de2
	mov      r0, r5                   ; 02043010 0500a0e1
	mov      r3, r6                   ; 02043014 0630a0e1
	bl       Sub_02044954             ; 02043018 4d0600eb
	cmp      r0, #0                   ; 0204301C 000050e3
	addne    sp, sp, #0xc8            ; 02043020 c8d08d12
	addne    sp, sp, #0x400           ; 02043024 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043028 f88fbd18
	; ptr 0x0214DEBC
	ldr      r1, [pc, #-0x68]         ; 0204302C 68101fe5
	mov      r0, r6                   ; 02043030 0600a0e1
	mov      r6, #3                   ; 02043034 0360a0e3
	bl       Sub_0201EB5C             ; 02043038 c76effeb
	cmp      r0, #0                   ; 0204303C 000050e3
	beq      .loc_02043074            ; 02043040 0b00000a
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0x84]         ; 02043044 84201fe5
	mov      r0, r5                   ; 02043048 0500a0e1
	mov      r1, #1                   ; 0204304C 0110a0e3
	bl       Sub_02044AC8             ; 02043050 9c0600eb
	mov      r0, r5                   ; 02043054 0500a0e1
	mov      r1, r6                   ; 02043058 0610a0e1
	mov      r2, #1                   ; 0204305C 0120a0e3
	bl       Sub_0203B9A8             ; 02043060 50e2ffeb
	add      sp, sp, #0xc8            ; 02043064 c8d08de2
	add      sp, sp, #0x400           ; 02043068 01db8de2
	mov      r0, r6                   ; 0204306C 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043070 f88fbde8
.loc_02043074:
	mov      r0, #0x3c                ; 02043074 3c00a0e3
	bl       Sub_02035FB4             ; 02043078 cdcbffeb
	movs     r6, r0                   ; 0204307C 0060b0e1
	bne      .loc_020430A0            ; 02043080 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0xdc]         ; 02043084 dc101fe5
	mov      r0, r5                   ; 02043088 0500a0e1
	bl       Sub_02044AEC             ; 0204308C 960600eb
	add      sp, sp, #0xc8            ; 02043090 c8d08de2
	add      sp, sp, #0x400           ; 02043094 01db8de2
	mov      r0, #1                   ; 02043098 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204309C f88fbde8
.loc_020430A0:
	str      fp, [r6]                 ; 020430A0 00b086e5
	add      r0, r6, #4               ; 020430A4 040086e2
	add      r1, r4, #0x5c            ; 020430A8 5c1084e2
	mov      r2, #0x33                ; 020430AC 3320a0e3
	bl       Sub_020446D4             ; 020430B0 870500eb
	ldrsb    r0, [sp, #0xc5]          ; 020430B4 d50cdde1
	ldr      r1, [sp, #0x1c]          ; 020430B8 1c109de5
	add      r2, sp, #0x30            ; 020430BC 30208de2
	cmp      r0, #0x30                ; 020430C0 300050e3
	streq    fp, [r6, #0x38]          ; 020430C4 38b08605
	movne    r0, #1                   ; 020430C8 0100a013
	strne    r0, [r6, #0x38]          ; 020430CC 38008615
	str      r1, [sp]                 ; 020430D0 00108de5
	mov      r1, #0                   ; 020430D4 0010a0e3
	str      r1, [sp, #4]             ; 020430D8 04108de5
	mov      r0, r5                   ; 020430DC 0500a0e1
	mov      r3, r6                   ; 020430E0 0630a0e1
	ldm      r2, {r1, r2}             ; 020430E4 060092e8
	bl       Sub_0203BA2C             ; 020430E8 4fe2ffeb
	cmp      r0, #0                   ; 020430EC 000050e3
	beq      .loc_020441E0            ; 020430F0 3a04000a
	add      sp, sp, #0xc8            ; 020430F4 c8d08de2
	add      sp, sp, #0x400           ; 020430F8 01db8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020430FC f88fbde8
.loc_02043100:
	cmp      r0, #3                   ; 02043100 030050e3
	bne      .loc_02043408            ; 02043104 bf00001a
	ldr      r0, [sp, #0x1c]          ; 02043108 1c009de5
	add      r7, sp, #0x200           ; 0204310C 027c8de2
	ldr      r1, [r0, #0xc]           ; 02043110 0c1090e5
	ldr      r0, [r0, #0x10]          ; 02043114 100090e5
	str      r1, [sp, #0x38]          ; 02043118 38108de5
	str      r0, [sp, #0x3c]          ; 0204311C 3c008de5
	cmp      r1, #0                   ; 02043120 000051e3
	add      r7, r7, #0xc5            ; 02043124 c57087e2
	add      r8, sp, #0xc5            ; 02043128 c5808de2
	beq      .loc_020441E0            ; 0204312C 2b04000a
	mov      r0, #0x44                ; 02043130 4400a0e3
	bl       Sub_02035FB4             ; 02043134 9ecbffeb
	movs     sb, r0                   ; 02043138 0090b0e1
	bne      .loc_0204315C            ; 0204313C 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0x198]        ; 02043140 98111fe5
	mov      r0, r5                   ; 02043144 0500a0e1
	bl       Sub_02044AEC             ; 02043148 670600eb
	add      sp, sp, #0xc8            ; 0204314C c8d08de2
	add      sp, sp, #0x400           ; 02043150 01db8de2
	mov      r0, #1                   ; 02043154 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043158 f88fbde8
.loc_0204315C:
	str      fp, [sb]                 ; 0204315C 00b089e5
	add      r0, sb, #4               ; 02043160 040089e2
	add      r1, r4, #0x5c            ; 02043164 5c1084e2
	bl       Sub_0201EA14             ; 02043168 296effeb
	str      fp, [sb, #0x38]          ; 0204316C 38b089e5
	str      fp, [sb, #0x3c]          ; 02043170 3cb089e5
	str      fp, [sb, #0x40]          ; 02043174 40b089e5
	str      r8, [sp]                 ; 02043178 00808de5
	ldr      r1, [r4, #8]             ; 0204317C 081094e5
	mov      r0, r5                   ; 02043180 0500a0e1
	add      r2, sp, #0x80            ; 02043184 80208de2
	mov      r3, r7                   ; 02043188 0730a0e1
	bl       Sub_02044954             ; 0204318C f00500eb
	cmp      r0, #0                   ; 02043190 000050e3
	addne    sp, sp, #0xc8            ; 02043194 c8d08d12
	addne    sp, sp, #0x400           ; 02043198 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204319C f88fbd18
	; ptr 0x0214DEC0
	ldr      r1, [pc, #-0x1d8]        ; 020431A0 d8111fe5
	mov      r0, r7                   ; 020431A4 0700a0e1
	bl       Sub_0201EB5C             ; 020431A8 6b6effeb
	cmp      r0, #0                   ; 020431AC 000050e3
	beq      .loc_020431E8            ; 020431B0 0c00000a
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0x1f4]        ; 020431B4 f4211fe5
	mov      r0, r5                   ; 020431B8 0500a0e1
	mov      r1, #1                   ; 020431BC 0110a0e3
	bl       Sub_02044AC8             ; 020431C0 400600eb
	mov      r4, #3                   ; 020431C4 0340a0e3
	mov      r0, r5                   ; 020431C8 0500a0e1
	mov      r1, r4                   ; 020431CC 0410a0e1
	mov      r2, #1                   ; 020431D0 0120a0e3
	bl       Sub_0203B9A8             ; 020431D4 f3e1ffeb
	add      sp, sp, #0xc8            ; 020431D8 c8d08de2
	add      sp, sp, #0x400           ; 020431DC 01db8de2
	mov      r0, r4                   ; 020431E0 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020431E4 f88fbde8
.loc_020431E8:
	mov      r6, #0x1f                ; 020431E8 1f60a0e3
	mov      sl, #0x15                ; 020431EC 15a0a0e3
.loc_020431F0:
	str      r8, [sp]                 ; 020431F0 00808de5
	ldr      r1, [r4, #8]             ; 020431F4 081094e5
	mov      r0, r5                   ; 020431F8 0500a0e1
	add      r2, sp, #0x80            ; 020431FC 80208de2
	mov      r3, r7                   ; 02043200 0730a0e1
	bl       Sub_02044954             ; 02043204 d20500eb
	cmp      r0, #0                   ; 02043208 000050e3
	addne    sp, sp, #0xc8            ; 0204320C c8d08d12
	addne    sp, sp, #0x400           ; 02043210 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043214 f88fbd18
	; string "nick"
	ldr      r1, [pc, #-0x26c]        ; 02043218 6c121fe5
	mov      r0, r7                   ; 0204321C 0700a0e1
	bl       Sub_0201EB5C             ; 02043220 4d6effeb
	cmp      r0, #0                   ; 02043224 000050e3
	bne      .loc_020432C8            ; 02043228 2600001a
	ldr      r0, [sb, #0x3c]          ; 0204322C 3c0099e5
	ldr      r1, [sb, #0x38]          ; 02043230 381099e5
	add      r1, r1, #1               ; 02043234 011081e2
	lsl      r1, r1, #2               ; 02043238 0111a0e1
	bl       Sub_02035FCC             ; 0204323C 62cbffeb
	cmp      r0, #0                   ; 02043240 000050e3
	bne      .loc_02043264            ; 02043244 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0x2a0]        ; 02043248 a0121fe5
	mov      r0, r5                   ; 0204324C 0500a0e1
	bl       Sub_02044AEC             ; 02043250 250600eb
	add      sp, sp, #0xc8            ; 02043254 c8d08de2
	add      sp, sp, #0x400           ; 02043258 01db8de2
	mov      r0, #1                   ; 0204325C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043260 f88fbde8
.loc_02043264:
	str      r0, [sb, #0x3c]          ; 02043264 3c0089e5
	mov      r0, r6                   ; 02043268 0600a0e1
	bl       Sub_02035FB4             ; 0204326C 50cbffeb
	cmp      r0, #0                   ; 02043270 000050e3
	bne      .loc_02043294            ; 02043274 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0x2d0]        ; 02043278 d0121fe5
	mov      r0, r5                   ; 0204327C 0500a0e1
	bl       Sub_02044AEC             ; 02043280 190600eb
	add      sp, sp, #0xc8            ; 02043284 c8d08de2
	add      sp, sp, #0x400           ; 02043288 01db8de2
	mov      r0, #1                   ; 0204328C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043290 f88fbde8
.loc_02043294:
	ldr      r3, [sb, #0x3c]          ; 02043294 3c3099e5
	ldr      r2, [sb, #0x38]          ; 02043298 382099e5
	mov      r1, r8                   ; 0204329C 0810a0e1
	str      r0, [r3, r2, lsl #2]     ; 020432A0 020183e7
	ldr      r3, [sb, #0x3c]          ; 020432A4 3c3099e5
	ldr      r0, [sb, #0x38]          ; 020432A8 380099e5
	mov      r2, r6                   ; 020432AC 0620a0e1
	ldr      r0, [r3, r0, lsl #2]     ; 020432B0 000193e7
	bl       Sub_020446D4             ; 020432B4 060500eb
	ldr      r0, [sb, #0x38]          ; 020432B8 380099e5
	add      r0, r0, #1               ; 020432BC 010080e2
	str      r0, [sb, #0x38]          ; 020432C0 380089e5
	b        .loc_020433C8            ; 020432C4 3f0000ea
.loc_020432C8:
	; string "uniquenick"
	ldr      r1, [pc, #-0x318]        ; 020432C8 18131fe5
	mov      r0, r7                   ; 020432CC 0700a0e1
	bl       Sub_0201EB5C             ; 020432D0 216effeb
	cmp      r0, #0                   ; 020432D4 000050e3
	bne      .loc_02043378            ; 020432D8 2600001a
	ldr      r0, [sb, #0x38]          ; 020432DC 380099e5
	cmp      r0, #0                   ; 020432E0 000050e3
	ble      .loc_020433C8            ; 020432E4 370000da
	lsl      r1, r0, #2               ; 020432E8 0011a0e1
	ldr      r0, [sb, #0x40]          ; 020432EC 400099e5
	bl       Sub_02035FCC             ; 020432F0 35cbffeb
	cmp      r0, #0                   ; 020432F4 000050e3
	bne      .loc_02043318            ; 020432F8 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0x354]        ; 020432FC 54131fe5
	mov      r0, r5                   ; 02043300 0500a0e1
	bl       Sub_02044AEC             ; 02043304 f80500eb
	add      sp, sp, #0xc8            ; 02043308 c8d08de2
	add      sp, sp, #0x400           ; 0204330C 01db8de2
	mov      r0, #1                   ; 02043310 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043314 f88fbde8
.loc_02043318:
	str      r0, [sb, #0x40]          ; 02043318 400089e5
	mov      r0, sl                   ; 0204331C 0a00a0e1
	bl       Sub_02035FB4             ; 02043320 23cbffeb
	cmp      r0, #0                   ; 02043324 000050e3
	bne      .loc_02043348            ; 02043328 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0x384]        ; 0204332C 84131fe5
	mov      r0, r5                   ; 02043330 0500a0e1
	bl       Sub_02044AEC             ; 02043334 ec0500eb
	add      sp, sp, #0xc8            ; 02043338 c8d08de2
	add      sp, sp, #0x400           ; 0204333C 01db8de2
	mov      r0, #1                   ; 02043340 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043344 f88fbde8
.loc_02043348:
	ldr      r3, [sb, #0x40]          ; 02043348 403099e5
	ldr      r2, [sb, #0x38]          ; 0204334C 382099e5
	mov      r1, r8                   ; 02043350 0810a0e1
	add      r2, r3, r2, lsl #2       ; 02043354 022183e0
	str      r0, [r2, #-4]            ; 02043358 040002e5
	ldr      r3, [sb, #0x40]          ; 0204335C 403099e5
	ldr      r0, [sb, #0x38]          ; 02043360 380099e5
	mov      r2, sl                   ; 02043364 0a20a0e1
	add      r0, r3, r0, lsl #2       ; 02043368 000183e0
	ldr      r0, [r0, #-4]            ; 0204336C 040010e5
	bl       Sub_020446D4             ; 02043370 d70400eb
	b        .loc_020433C8            ; 02043374 130000ea
.loc_02043378:
	; string "ndone"
	ldr      r1, [pc, #0xe94]         ; 02043378 941e9fe5
	mov      r0, r7                   ; 0204337C 0700a0e1
	bl       Sub_0201EB5C             ; 02043380 f56dffeb
	cmp      r0, #0                   ; 02043384 000050e3
	moveq    fp, #1                   ; 02043388 01b0a003
	beq      .loc_020433C8            ; 0204338C 0d00000a
	mov      r6, #1                   ; 02043390 0160a0e3
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0x3d4]        ; 02043394 d4231fe5
	mov      r0, r5                   ; 02043398 0500a0e1
	mov      r1, r6                   ; 0204339C 0610a0e1
	bl       Sub_02044AC8             ; 020433A0 c80500eb
	mov      r4, #3                   ; 020433A4 0340a0e3
	mov      r0, r5                   ; 020433A8 0500a0e1
	mov      r1, r4                   ; 020433AC 0410a0e1
	mov      r2, r6                   ; 020433B0 0620a0e1
	bl       Sub_0203B9A8             ; 020433B4 7be1ffeb
	add      sp, sp, #0xc8            ; 020433B8 c8d08de2
	add      sp, sp, #0x400           ; 020433BC 01db8de2
	mov      r0, r4                   ; 020433C0 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020433C4 f88fbde8
.loc_020433C8:
	cmp      fp, #0                   ; 020433C8 00005be3
	beq      .loc_020431F0            ; 020433CC 87ffff0a
	ldr      r1, [sp, #0x1c]          ; 020433D0 1c109de5
	add      r2, sp, #0x38            ; 020433D4 38208de2
	str      r1, [sp]                 ; 020433D8 00108de5
	mov      r1, #3                   ; 020433DC 0310a0e3
	str      r1, [sp, #4]             ; 020433E0 04108de5
	mov      r0, r5                   ; 020433E4 0500a0e1
	mov      r3, sb                   ; 020433E8 0930a0e1
	ldm      r2, {r1, r2}             ; 020433EC 060092e8
	bl       Sub_0203BA2C             ; 020433F0 8de1ffeb
	cmp      r0, #0                   ; 020433F4 000050e3
	beq      .loc_020441E0            ; 020433F8 7803000a
	add      sp, sp, #0xc8            ; 020433FC c8d08de2
	add      sp, sp, #0x400           ; 02043400 01db8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043404 f88fbde8
.loc_02043408:
	cmp      r0, #4                   ; 02043408 040050e3
	bne      .loc_020436AC            ; 0204340C a600001a
	ldr      r0, [sp, #0x1c]          ; 02043410 1c009de5
	ldr      r1, [r0, #0xc]           ; 02043414 0c1090e5
	ldr      r0, [r0, #0x10]          ; 02043418 100090e5
	str      r1, [sp, #0x40]          ; 0204341C 40108de5
	str      r0, [sp, #0x44]          ; 02043420 44008de5
	cmp      r1, #0                   ; 02043424 000051e3
	beq      .loc_020441E0            ; 02043428 6c03000a
	mov      r0, #0x10                ; 0204342C 1000a0e3
	bl       Sub_02035FB4             ; 02043430 dfcaffeb
	str      r0, [sp, #0x28]          ; 02043434 28008de5
	cmp      r0, #0                   ; 02043438 000050e3
	bne      .loc_0204345C            ; 0204343C 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0x498]        ; 02043440 98141fe5
	mov      r0, r5                   ; 02043444 0500a0e1
	bl       Sub_02044AEC             ; 02043448 a70500eb
	add      sp, sp, #0xc8            ; 0204344C c8d08de2
	add      sp, sp, #0x400           ; 02043450 01db8de2
	mov      r0, #1                   ; 02043454 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043458 f88fbde8
.loc_0204345C:
	ldr      r1, [r4, #0x13c]         ; 0204345C 3c1194e5
	add      r6, sp, #0x200           ; 02043460 026c8de2
	str      r1, [r0, #4]             ; 02043464 041080e5
	str      fp, [r0]                 ; 02043468 00b080e5
	str      fp, [r0, #8]             ; 0204346C 08b080e5
	str      fp, [r0, #0xc]           ; 02043470 0cb080e5
	add      r6, r6, #0xc5            ; 02043474 c56086e2
.loc_02043478:
	str      r7, [sp]                 ; 02043478 00708de5
	ldr      r1, [r4, #8]             ; 0204347C 081094e5
	mov      r0, r5                   ; 02043480 0500a0e1
	add      r2, sp, #0x80            ; 02043484 80208de2
	mov      r3, r6                   ; 02043488 0630a0e1
	bl       Sub_02044954             ; 0204348C 300500eb
	cmp      r0, #0                   ; 02043490 000050e3
	addne    sp, sp, #0xc8            ; 02043494 c8d08d12
	addne    sp, sp, #0x400           ; 02043498 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204349C f88fbd18
	; string "psrdone"
	ldr      r1, [pc, #0xd70]         ; 020434A0 701d9fe5
	mov      r0, r6                   ; 020434A4 0600a0e1
	bl       Sub_0201EB5C             ; 020434A8 ab6dffeb
	cmp      r0, #0                   ; 020434AC 000050e3
	moveq    fp, #1                   ; 020434B0 01b0a003
	beq      .loc_0204366C            ; 020434B4 6c00000a
	; ptr 0x0214DED4
	ldr      r1, [pc, #0xd5c]         ; 020434B8 5c1d9fe5
	mov      r0, r6                   ; 020434BC 0600a0e1
	bl       Sub_0201EB5C             ; 020434C0 a56dffeb
	cmp      r0, #0                   ; 020434C4 000050e3
	bne      .loc_02043634            ; 020434C8 5900001a
	ldr      r0, [sp, #0x28]          ; 020434CC 28009de5
	ldr      r0, [r0, #8]             ; 020434D0 080090e5
	add      r2, r0, #1               ; 020434D4 012080e2
	ldr      r0, [sp, #0x28]          ; 020434D8 28009de5
	str      r2, [r0, #8]             ; 020434DC 082080e5
	mov      r0, #0x128               ; 020434E0 4a0fa0e3
	mul      r1, r2, r0               ; 020434E4 920001e0
	ldr      r0, [sp, #0x28]          ; 020434E8 28009de5
	ldr      r0, [r0, #0xc]           ; 020434EC 0c0090e5
	bl       Sub_02035FCC             ; 020434F0 b5caffeb
	ldr      r1, [sp, #0x28]          ; 020434F4 28109de5
	movs     sb, r0                   ; 020434F8 0090b0e1
	str      r0, [r1, #0xc]           ; 020434FC 0c0081e5
	bne      .loc_02043520            ; 02043500 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0x55c]        ; 02043504 5c151fe5
	mov      r0, r5                   ; 02043508 0500a0e1
	bl       Sub_02044AEC             ; 0204350C 760500eb
	add      sp, sp, #0xc8            ; 02043510 c8d08de2
	add      sp, sp, #0x400           ; 02043514 01db8de2
	mov      r0, #1                   ; 02043518 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204351C f88fbde8
.loc_02043520:
	mov      r0, r1                   ; 02043520 0100a0e1
	ldr      r0, [r0, #8]             ; 02043524 080090e5
	mov      r1, #0                   ; 02043528 0010a0e3
	sub      r2, r0, #1               ; 0204352C 012040e2
	mov      r0, #0x128               ; 02043530 4a0fa0e3
	mul      sl, r2, r0               ; 02043534 92000ae0
	add      r8, sb, sl               ; 02043538 0a8089e0
	mov      r0, r8                   ; 0204353C 0800a0e1
	mov      r2, #0x128               ; 02043540 4a2fa0e3
	bl       Sub_0201C62C             ; 02043544 3864ffeb
	mov      r0, #1                   ; 02043548 0100a0e3
	str      r0, [r8, #0x24]          ; 0204354C 240088e5
	mov      r0, r7                   ; 02043550 0700a0e1
	bl       Sub_020201C0             ; 02043554 1973ffeb
	str      r0, [sb, sl]             ; 02043558 0a0089e7
	mov      sb, #0                   ; 0204355C 0090a0e3
.loc_02043560:
	ldr      sl, [sp, #0x80]          ; 02043560 80a09de5
	mov      r0, r5                   ; 02043564 0500a0e1
	str      r7, [sp]                 ; 02043568 00708de5
	ldr      r1, [r4, #8]             ; 0204356C 081094e5
	add      r2, sp, #0x80            ; 02043570 80208de2
	mov      r3, r6                   ; 02043574 0630a0e1
	bl       Sub_02044954             ; 02043578 f50400eb
	cmp      r0, #0                   ; 0204357C 000050e3
	addne    sp, sp, #0xc8            ; 02043580 c8d08d12
	addne    sp, sp, #0x400           ; 02043584 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043588 f88fbd18
	; string "status"
	ldr      r1, [pc, #0xc8c]         ; 0204358C 8c1c9fe5
	mov      r0, r6                   ; 02043590 0600a0e1
	bl       Sub_0201EB5C             ; 02043594 706dffeb
	cmp      r0, #0                   ; 02043598 000050e3
	bne      .loc_020435B0            ; 0204359C 0300001a
	add      r0, r8, #0x28            ; 020435A0 280088e2
	mov      r1, r7                   ; 020435A4 0710a0e1
	mov      r2, #0x100               ; 020435A8 012ca0e3
	b        .loc_020435D0            ; 020435AC 070000ea
.loc_020435B0:
	; string "nick"
	ldr      r1, [pc, #-0x604]        ; 020435B0 04161fe5
	mov      r0, r6                   ; 020435B4 0600a0e1
	bl       Sub_0201EB5C             ; 020435B8 676dffeb
	cmp      r0, #0                   ; 020435BC 000050e3
	bne      .loc_020435D4            ; 020435C0 0300001a
	add      r0, r8, #4               ; 020435C4 040088e2
	mov      r1, r7                   ; 020435C8 0710a0e1
	mov      r2, #0x1f                ; 020435CC 1f20a0e3
.loc_020435D0:
	bl       Sub_020446D4             ; 020435D0 3f0400eb
.loc_020435D4:
	; string "statuscode"
	ldr      r1, [pc, #0xc48]         ; 020435D4 481c9fe5
	mov      r0, r6                   ; 020435D8 0600a0e1
	bl       Sub_0201EB5C             ; 020435DC 5e6dffeb
	cmp      r0, #0                   ; 020435E0 000050e3
	bne      .loc_020435F8            ; 020435E4 0300001a
	mov      r0, r7                   ; 020435E8 0700a0e1
	bl       Sub_020201C0             ; 020435EC f372ffeb
	str      r0, [r8, #0x24]          ; 020435F0 240088e5
	b        .loc_02043628            ; 020435F4 0b0000ea
.loc_020435F8:
	; ptr 0x0214DED4
	ldr      r1, [pc, #0xc1c]         ; 020435F8 1c1c9fe5
	mov      r0, r6                   ; 020435FC 0600a0e1
	bl       Sub_0201EB5C             ; 02043600 556dffeb
	cmp      r0, #0                   ; 02043604 000050e3
	beq      .loc_02043620            ; 02043608 0400000a
	; string "psrdone"
	ldr      r1, [pc, #0xc04]         ; 0204360C 041c9fe5
	mov      r0, r6                   ; 02043610 0600a0e1
	bl       Sub_0201EB5C             ; 02043614 506dffeb
	cmp      r0, #0                   ; 02043618 000050e3
	bne      .loc_02043628            ; 0204361C 0100001a
.loc_02043620:
	str      sl, [sp, #0x80]          ; 02043620 80a08de5
	mov      sb, #1                   ; 02043624 0190a0e3
.loc_02043628:
	cmp      sb, #0                   ; 02043628 000059e3
	beq      .loc_02043560            ; 0204362C cbffff0a
	b        .loc_0204366C            ; 02043630 0d0000ea
.loc_02043634:
	mov      r6, #1                   ; 02043634 0160a0e3
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0x678]        ; 02043638 78261fe5
	mov      r0, r5                   ; 0204363C 0500a0e1
	mov      r1, r6                   ; 02043640 0610a0e1
	bl       Sub_02044AC8             ; 02043644 1f0500eb
	mov      r4, #3                   ; 02043648 0340a0e3
	mov      r0, r5                   ; 0204364C 0500a0e1
	mov      r1, r4                   ; 02043650 0410a0e1
	mov      r2, r6                   ; 02043654 0620a0e1
	bl       Sub_0203B9A8             ; 02043658 d2e0ffeb
	add      sp, sp, #0xc8            ; 0204365C c8d08de2
	add      sp, sp, #0x400           ; 02043660 01db8de2
	mov      r0, r4                   ; 02043664 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043668 f88fbde8
.loc_0204366C:
	cmp      fp, #0                   ; 0204366C 00005be3
	beq      .loc_02043478            ; 02043670 80ffff0a
	ldr      r1, [sp, #0x1c]          ; 02043674 1c109de5
	ldr      r3, [sp, #0x28]          ; 02043678 28309de5
	str      r1, [sp]                 ; 0204367C 00108de5
	mov      r1, #4                   ; 02043680 0410a0e3
	add      r2, sp, #0x40            ; 02043684 40208de2
	str      r1, [sp, #4]             ; 02043688 04108de5
	mov      r0, r5                   ; 0204368C 0500a0e1
	ldm      r2, {r1, r2}             ; 02043690 060092e8
	bl       Sub_0203BA2C             ; 02043694 e4e0ffeb
	cmp      r0, #0                   ; 02043698 000050e3
	beq      .loc_020441E0            ; 0204369C cf02000a
	add      sp, sp, #0xc8            ; 020436A0 c8d08de2
	add      sp, sp, #0x400           ; 020436A4 01db8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020436A8 f88fbde8
.loc_020436AC:
	add      r6, sp, #0x200           ; 020436AC 026c8de2
	cmp      r0, #5                   ; 020436B0 050050e3
	add      r6, r6, #0xc5            ; 020436B4 c56086e2
	bne      .loc_02043820            ; 020436B8 5800001a
	ldr      r0, [sp, #0x1c]          ; 020436BC 1c009de5
	ldr      r1, [r0, #0xc]           ; 020436C0 0c1090e5
	ldr      r0, [r0, #0x10]          ; 020436C4 100090e5
	str      r1, [sp, #0x48]          ; 020436C8 48108de5
	str      r0, [sp, #0x4c]          ; 020436CC 4c008de5
	cmp      r1, #0                   ; 020436D0 000051e3
	beq      .loc_020441E0            ; 020436D4 c102000a
	str      r7, [sp]                 ; 020436D8 00708de5
	ldr      r1, [r4, #8]             ; 020436DC 081094e5
	add      r2, sp, #0x80            ; 020436E0 80208de2
	mov      r0, r5                   ; 020436E4 0500a0e1
	mov      r3, r6                   ; 020436E8 0630a0e1
	bl       Sub_02044954             ; 020436EC 980400eb
	cmp      r0, #0                   ; 020436F0 000050e3
	addne    sp, sp, #0xc8            ; 020436F4 c8d08d12
	addne    sp, sp, #0x400           ; 020436F8 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020436FC f88fbd18
	; ptr 0x0214DEEC
	ldr      r1, [pc, #0xb20]         ; 02043700 201b9fe5
	mov      r0, r6                   ; 02043704 0600a0e1
	mov      r6, #3                   ; 02043708 0360a0e3
	bl       Sub_0201EB5C             ; 0204370C 126dffeb
	cmp      r0, #0                   ; 02043710 000050e3
	beq      .loc_02043748            ; 02043714 0b00000a
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0x758]        ; 02043718 58271fe5
	mov      r0, r5                   ; 0204371C 0500a0e1
	mov      r1, #1                   ; 02043720 0110a0e3
	bl       Sub_02044AC8             ; 02043724 e70400eb
	mov      r0, r5                   ; 02043728 0500a0e1
	mov      r1, r6                   ; 0204372C 0610a0e1
	mov      r2, #1                   ; 02043730 0120a0e3
	bl       Sub_0203B9A8             ; 02043734 9be0ffeb
	add      sp, sp, #0xc8            ; 02043738 c8d08de2
	add      sp, sp, #0x400           ; 0204373C 01db8de2
	mov      r0, r6                   ; 02043740 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043744 f88fbde8
.loc_02043748:
	mov      r0, r7                   ; 02043748 0700a0e1
	bl       Sub_020201C0             ; 0204374C 9b72ffeb
	movs     r8, r0                   ; 02043750 0080b0e1
	ldrne    r0, [sp, #0x2c]          ; 02043754 2c009d15
	strne    r8, [r0, #0x5b8]         ; 02043758 b8858015
	bne      .loc_020437BC            ; 0204375C 1600001a
	ldr      r0, [r4, #8]             ; 02043760 080094e5
	; string "\pid\"
	ldr      r1, [pc, #0xac0]         ; 02043764 c01a9fe5
	mov      r2, r7                   ; 02043768 0720a0e1
	mov      r3, #0x200               ; 0204376C 023ca0e3
	bl       Sub_020447D0             ; 02043770 160400eb
	cmp      r0, #0                   ; 02043774 000050e3
	bne      .loc_020437B0            ; 02043778 0c00001a
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0x7bc]        ; 0204377C bc271fe5
	mov      r0, r5                   ; 02043780 0500a0e1
	mov      r1, #1                   ; 02043784 0110a0e3
	bl       Sub_02044AC8             ; 02043788 ce0400eb
	mov      r4, r6                   ; 0204378C 0640a0e1
	mov      r0, r5                   ; 02043790 0500a0e1
	mov      r1, r4                   ; 02043794 0410a0e1
	mov      r2, #1                   ; 02043798 0120a0e3
	bl       Sub_0203B9A8             ; 0204379C 81e0ffeb
	add      sp, sp, #0xc8            ; 020437A0 c8d08de2
	add      sp, sp, #0x400           ; 020437A4 01db8de2
	mov      r0, r4                   ; 020437A8 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020437AC f88fbde8
.loc_020437B0:
	mov      r0, r7                   ; 020437B0 0700a0e1
	bl       Sub_020201C0             ; 020437B4 8172ffeb
	mov      fp, r0                   ; 020437B8 00b0a0e1
.loc_020437BC:
	mov      r0, #8                   ; 020437BC 0800a0e3
	mov      r6, #0                   ; 020437C0 0060a0e3
	bl       Sub_02035FB4             ; 020437C4 fac9ffeb
	movs     r3, r0                   ; 020437C8 0030b0e1
	bne      .loc_020437EC            ; 020437CC 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0x828]        ; 020437D0 28181fe5
	mov      r0, r5                   ; 020437D4 0500a0e1
	bl       Sub_02044AEC             ; 020437D8 c30400eb
	add      sp, sp, #0xc8            ; 020437DC c8d08de2
	add      sp, sp, #0x400           ; 020437E0 01db8de2
	mov      r0, #1                   ; 020437E4 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020437E8 f88fbde8
.loc_020437EC:
	stm      r3, {r8, fp}             ; 020437EC 000983e8
	ldr      r0, [sp, #0x1c]          ; 020437F0 1c009de5
	add      r1, sp, #0x48            ; 020437F4 48108de2
	str      r0, [sp]                 ; 020437F8 00008de5
	mov      r0, r5                   ; 020437FC 0500a0e1
	str      r6, [sp, #4]             ; 02043800 04608de5
	ldm      r1, {r1, r2}             ; 02043804 060091e8
	bl       Sub_0203BA2C             ; 02043808 87e0ffeb
	cmp      r0, #0                   ; 0204380C 000050e3
	beq      .loc_020441E0            ; 02043810 7202000a
	add      sp, sp, #0xc8            ; 02043814 c8d08de2
	add      sp, sp, #0x400           ; 02043818 01db8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204381C f88fbde8
.loc_02043820:
	cmp      r0, #6                   ; 02043820 060050e3
	bne      .loc_020439A0            ; 02043824 5d00001a
	ldr      r0, [sp, #0x1c]          ; 02043828 1c009de5
	ldr      r1, [r0, #0xc]           ; 0204382C 0c1090e5
	ldr      r0, [r0, #0x10]          ; 02043830 100090e5
	str      r1, [sp, #0x50]          ; 02043834 50108de5
	str      r0, [sp, #0x54]          ; 02043838 54008de5
	cmp      r1, #0                   ; 0204383C 000051e3
	beq      .loc_020441E0            ; 02043840 6602000a
	str      r7, [sp]                 ; 02043844 00708de5
	ldr      r1, [r4, #8]             ; 02043848 081094e5
	add      r2, sp, #0x80            ; 0204384C 80208de2
	mov      r0, r5                   ; 02043850 0500a0e1
	mov      r3, r6                   ; 02043854 0630a0e1
	bl       Sub_02044954             ; 02043858 3d0400eb
	cmp      r0, #0                   ; 0204385C 000050e3
	addne    sp, sp, #0xc8            ; 02043860 c8d08d12
	addne    sp, sp, #0x400           ; 02043864 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043868 f88fbd18
	; ptr 0x0214DEF8
	ldr      r1, [pc, #0x9bc]         ; 0204386C bc199fe5
	mov      r0, r6                   ; 02043870 0600a0e1
	mov      r8, r7                   ; 02043874 0780a0e1
	mov      r6, #3                   ; 02043878 0360a0e3
	bl       Sub_0201EB5C             ; 0204387C b66cffeb
	cmp      r0, #0                   ; 02043880 000050e3
	beq      .loc_020438B8            ; 02043884 0b00000a
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0x8c8]        ; 02043888 c8281fe5
	mov      r0, r5                   ; 0204388C 0500a0e1
	mov      r1, #1                   ; 02043890 0110a0e3
	bl       Sub_02044AC8             ; 02043894 8b0400eb
	mov      r0, r5                   ; 02043898 0500a0e1
	mov      r1, r6                   ; 0204389C 0610a0e1
	mov      r2, #1                   ; 020438A0 0120a0e3
	bl       Sub_0203B9A8             ; 020438A4 3fe0ffeb
	add      sp, sp, #0xc8            ; 020438A8 c8d08de2
	add      sp, sp, #0x400           ; 020438AC 01db8de2
	mov      r0, r6                   ; 020438B0 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020438B4 f88fbde8
.loc_020438B8:
	mov      r0, r7                   ; 020438B8 0700a0e1
	bl       Sub_020201C0             ; 020438BC 3f72ffeb
	movs     r6, r0                   ; 020438C0 0060b0e1
	ldrne    r0, [sp, #0x2c]          ; 020438C4 2c009d15
	; string "\pid\"
	ldr      r1, [pc, #0x95c]         ; 020438C8 5c199fe5
	strne    r6, [r0, #0x5b8]         ; 020438CC b8658015
	ldr      r0, [r4, #8]             ; 020438D0 080094e5
	mov      r2, r8                   ; 020438D4 0820a0e1
	mov      r3, #0x200               ; 020438D8 023ca0e3
	bl       Sub_020447D0             ; 020438DC bb0300eb
	cmp      r0, #0                   ; 020438E0 000050e3
	bne      .loc_02043930            ; 020438E4 1100001a
	cmp      r6, #0                   ; 020438E8 000056e3
	mov      r7, #3                   ; 020438EC 0370a0e3
	mov      r8, #1                   ; 020438F0 0180a0e3
	bne      .loc_02043928            ; 020438F4 0b00001a
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0x938]        ; 020438F8 38291fe5
	mov      r0, r5                   ; 020438FC 0500a0e1
	mov      r1, r8                   ; 02043900 0810a0e1
	bl       Sub_02044AC8             ; 02043904 6f0400eb
	mov      r0, r5                   ; 02043908 0500a0e1
	mov      r1, r7                   ; 0204390C 0710a0e1
	mov      r2, r8                   ; 02043910 0820a0e1
	bl       Sub_0203B9A8             ; 02043914 23e0ffeb
	add      sp, sp, #0xc8            ; 02043918 c8d08de2
	add      sp, sp, #0x400           ; 0204391C 01db8de2
	mov      r0, r7                   ; 02043920 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043924 f88fbde8
.loc_02043928:
	mov      r8, #0                   ; 02043928 0080a0e3
	b        .loc_0204393C            ; 0204392C 020000ea
.loc_02043930:
	mov      r0, r8                   ; 02043930 0800a0e1
	bl       Sub_020201C0             ; 02043934 2172ffeb
	mov      r8, r0                   ; 02043938 0080a0e1
.loc_0204393C:
	mov      r0, #8                   ; 0204393C 0800a0e3
	mov      r7, #0                   ; 02043940 0070a0e3
	bl       Sub_02035FB4             ; 02043944 9ac9ffeb
	movs     r3, r0                   ; 02043948 0030b0e1
	bne      .loc_0204396C            ; 0204394C 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0x9a8]        ; 02043950 a8191fe5
	mov      r0, r5                   ; 02043954 0500a0e1
	bl       Sub_02044AEC             ; 02043958 630400eb
	add      sp, sp, #0xc8            ; 0204395C c8d08de2
	add      sp, sp, #0x400           ; 02043960 01db8de2
	mov      r0, #1                   ; 02043964 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043968 f88fbde8
.loc_0204396C:
	stm      r3, {r6, r8}             ; 0204396C 400183e8
	ldr      r0, [sp, #0x1c]          ; 02043970 1c009de5
	add      r1, sp, #0x50            ; 02043974 50108de2
	str      r0, [sp]                 ; 02043978 00008de5
	mov      r0, r5                   ; 0204397C 0500a0e1
	str      r7, [sp, #4]             ; 02043980 04708de5
	ldm      r1, {r1, r2}             ; 02043984 060091e8
	bl       Sub_0203BA2C             ; 02043988 27e0ffeb
	cmp      r0, #0                   ; 0204398C 000050e3
	beq      .loc_020441E0            ; 02043990 1202000a
	add      sp, sp, #0xc8            ; 02043994 c8d08de2
	add      sp, sp, #0x400           ; 02043998 01db8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204399C f88fbde8
.loc_020439A0:
	cmp      r0, #7                   ; 020439A0 070050e3
	bne      .loc_02043CE4            ; 020439A4 ce00001a
	ldr      r0, [sp, #0x1c]          ; 020439A8 1c009de5
	ldr      r1, [r0, #0xc]           ; 020439AC 0c1090e5
	ldr      r0, [r0, #0x10]          ; 020439B0 100090e5
	str      r1, [sp, #0x58]          ; 020439B4 58108de5
	str      r0, [sp, #0x5c]          ; 020439B8 5c008de5
	cmp      r1, #0                   ; 020439BC 000051e3
	beq      .loc_020441E0            ; 020439C0 0602000a
	mov      r0, #0xc                 ; 020439C4 0c00a0e3
	bl       Sub_02035FB4             ; 020439C8 79c9ffeb
	str      r0, [sp, #0x24]          ; 020439CC 24008de5
	cmp      r0, #0                   ; 020439D0 000050e3
	bne      .loc_020439F4            ; 020439D4 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0xa30]        ; 020439D8 301a1fe5
	mov      r0, r5                   ; 020439DC 0500a0e1
	bl       Sub_02044AEC             ; 020439E0 410400eb
	add      sp, sp, #0xc8            ; 020439E4 c8d08de2
	add      sp, sp, #0x400           ; 020439E8 01db8de2
	mov      r0, #1                   ; 020439EC 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020439F0 f88fbde8
.loc_020439F4:
	str      fp, [r0]                 ; 020439F4 00b080e5
	str      fp, [r0, #4]             ; 020439F8 04b080e5
	str      fp, [r0, #8]             ; 020439FC 08b080e5
	str      r7, [sp]                 ; 02043A00 00708de5
	ldr      r1, [r4, #8]             ; 02043A04 081094e5
	mov      r0, r5                   ; 02043A08 0500a0e1
	add      r2, sp, #0x80            ; 02043A0C 80208de2
	mov      r3, r6                   ; 02043A10 0630a0e1
	bl       Sub_02044954             ; 02043A14 ce0300eb
	cmp      r0, #0                   ; 02043A18 000050e3
	addne    sp, sp, #0xc8            ; 02043A1C c8d08d12
	addne    sp, sp, #0x400           ; 02043A20 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043A24 f88fbd18
	; string "others"
	ldr      r1, [pc, #0x804]         ; 02043A28 04189fe5
	mov      r0, r6                   ; 02043A2C 0600a0e1
	bl       Sub_0201EB5C             ; 02043A30 496cffeb
	cmp      r0, #0                   ; 02043A34 000050e3
	beq      .loc_02043A70            ; 02043A38 0c00000a
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0xa7c]        ; 02043A3C 7c2a1fe5
	mov      r0, r5                   ; 02043A40 0500a0e1
	mov      r1, #1                   ; 02043A44 0110a0e3
	bl       Sub_02044AC8             ; 02043A48 1e0400eb
	mov      r4, #3                   ; 02043A4C 0340a0e3
	mov      r0, r5                   ; 02043A50 0500a0e1
	mov      r1, r4                   ; 02043A54 0410a0e1
	mov      r2, #1                   ; 02043A58 0120a0e3
	bl       Sub_0203B9A8             ; 02043A5C d1dfffeb
	add      sp, sp, #0xc8            ; 02043A60 c8d08de2
	add      sp, sp, #0x400           ; 02043A64 01db8de2
	mov      r0, r4                   ; 02043A68 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043A6C f88fbde8
.loc_02043A70:
	str      r7, [sp]                 ; 02043A70 00708de5
	ldr      r1, [r4, #8]             ; 02043A74 081094e5
	mov      r0, r5                   ; 02043A78 0500a0e1
	add      r2, sp, #0x80            ; 02043A7C 80208de2
	mov      r3, r6                   ; 02043A80 0630a0e1
	bl       Sub_02044954             ; 02043A84 b20300eb
	cmp      r0, #0                   ; 02043A88 000050e3
	addne    sp, sp, #0xc8            ; 02043A8C c8d08d12
	addne    sp, sp, #0x400           ; 02043A90 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043A94 f88fbd18
	; string "odone"
	ldr      r1, [pc, #0x798]         ; 02043A98 98179fe5
	mov      r0, r6                   ; 02043A9C 0600a0e1
	bl       Sub_0201EB5C             ; 02043AA0 2d6cffeb
	cmp      r0, #0                   ; 02043AA4 000050e3
	moveq    fp, #1                   ; 02043AA8 01b0a003
	beq      .loc_02043CA4            ; 02043AAC 7c00000a
	; ptr 0x0214DF0C
	ldr      r1, [pc, #0x784]         ; 02043AB0 84179fe5
	mov      r0, r6                   ; 02043AB4 0600a0e1
	bl       Sub_0201EB5C             ; 02043AB8 276cffeb
	cmp      r0, #0                   ; 02043ABC 000050e3
	bne      .loc_02043C6C            ; 02043AC0 6900001a
	ldr      r1, [sp, #0x24]          ; 02043AC4 24109de5
	ldr      r0, [sp, #0x24]          ; 02043AC8 24009de5
	ldr      r1, [r1, #4]             ; 02043ACC 041091e5
	ldr      r0, [r0, #8]             ; 02043AD0 080090e5
	add      r2, r1, #1               ; 02043AD4 012081e2
	mov      r1, #0xac                ; 02043AD8 ac10a0e3
	mul      r1, r2, r1               ; 02043ADC 920101e0
	bl       Sub_02035FCC             ; 02043AE0 39c9ffeb
	cmp      r0, #0                   ; 02043AE4 000050e3
	bne      .loc_02043B08            ; 02043AE8 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0xb44]        ; 02043AEC 441b1fe5
	mov      r0, r5                   ; 02043AF0 0500a0e1
	bl       Sub_02044AEC             ; 02043AF4 fc0300eb
	add      sp, sp, #0xc8            ; 02043AF8 c8d08de2
	add      sp, sp, #0x400           ; 02043AFC 01db8de2
	mov      r0, #1                   ; 02043B00 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043B04 f88fbde8
.loc_02043B08:
	ldr      r1, [sp, #0x24]          ; 02043B08 24109de5
	mov      sb, r0                   ; 02043B0C 0090a0e1
	str      r0, [r1, #8]             ; 02043B10 080081e5
	mov      r0, r1                   ; 02043B14 0100a0e1
	ldr      r2, [r0, #4]             ; 02043B18 042090e5
	mov      r0, #0xac                ; 02043B1C ac00a0e3
	mul      sl, r2, r0               ; 02043B20 92000ae0
	add      r8, sb, sl               ; 02043B24 0a8089e0
	mov      r1, #0                   ; 02043B28 0010a0e3
	mov      r0, r8                   ; 02043B2C 0800a0e1
	mov      r2, #0xac                ; 02043B30 ac20a0e3
	bl       Sub_0201C62C             ; 02043B34 bc62ffeb
	ldr      r0, [sp, #0x24]          ; 02043B38 24009de5
	ldr      r1, [r0, #4]             ; 02043B3C 041090e5
	mov      r0, r7                   ; 02043B40 0700a0e1
	add      r2, r1, #1               ; 02043B44 012081e2
	ldr      r1, [sp, #0x24]          ; 02043B48 24109de5
	str      r2, [r1, #4]             ; 02043B4C 042081e5
	bl       Sub_020201C0             ; 02043B50 9a71ffeb
	str      r0, [sb, sl]             ; 02043B54 0a0089e7
	mov      sb, #0                   ; 02043B58 0090a0e3
.loc_02043B5C:
	ldr      sl, [sp, #0x80]          ; 02043B5C 80a09de5
	mov      r0, r5                   ; 02043B60 0500a0e1
	str      r7, [sp]                 ; 02043B64 00708de5
	ldr      r1, [r4, #8]             ; 02043B68 081094e5
	add      r2, sp, #0x80            ; 02043B6C 80208de2
	mov      r3, r6                   ; 02043B70 0630a0e1
	bl       Sub_02044954             ; 02043B74 760300eb
	cmp      r0, #0                   ; 02043B78 000050e3
	addne    sp, sp, #0xc8            ; 02043B7C c8d08d12
	addne    sp, sp, #0x400           ; 02043B80 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043B84 f88fbd18
	; string "nick"
	ldr      r1, [pc, #-0xbdc]        ; 02043B88 dc1b1fe5
	mov      r0, r6                   ; 02043B8C 0600a0e1
	bl       Sub_0201EB5C             ; 02043B90 f16bffeb
	cmp      r0, #0                   ; 02043B94 000050e3
	bne      .loc_02043BB0            ; 02043B98 0400001a
	add      r0, r8, #4               ; 02043B9C 040088e2
.loc_02043BA0:
	mov      r1, r7                   ; 02043BA0 0710a0e1
	mov      r2, #0x1f                ; 02043BA4 1f20a0e3
.loc_02043BA8:
	bl       Sub_020446D4             ; 02043BA8 c90200eb
	b        .loc_02043C60            ; 02043BAC 2b0000ea
.loc_02043BB0:
	; string "uniquenick"
	ldr      r1, [pc, #-0xc00]        ; 02043BB0 001c1fe5
	mov      r0, r6                   ; 02043BB4 0600a0e1
	bl       Sub_0201EB5C             ; 02043BB8 e76bffeb
	cmp      r0, #0                   ; 02043BBC 000050e3
	bne      .loc_02043BD4            ; 02043BC0 0300001a
	add      r0, r8, #0x23            ; 02043BC4 230088e2
	mov      r1, r7                   ; 02043BC8 0710a0e1
	mov      r2, #0x15                ; 02043BCC 1520a0e3
	b        .loc_02043BA8            ; 02043BD0 f4ffffea
.loc_02043BD4:
	; string "first"
	ldr      r1, [pc, #0x664]         ; 02043BD4 64169fe5
	mov      r0, r6                   ; 02043BD8 0600a0e1
	bl       Sub_0201EB5C             ; 02043BDC de6bffeb
	cmp      r0, #0                   ; 02043BE0 000050e3
	bne      .loc_02043BF0            ; 02043BE4 0100001a
	add      r0, r8, #0x38            ; 02043BE8 380088e2
	b        .loc_02043BA0            ; 02043BEC ebffffea
.loc_02043BF0:
	; string "last"
	ldr      r1, [pc, #0x64c]         ; 02043BF0 4c169fe5
	mov      r0, r6                   ; 02043BF4 0600a0e1
	bl       Sub_0201EB5C             ; 02043BF8 d76bffeb
	cmp      r0, #0                   ; 02043BFC 000050e3
	bne      .loc_02043C0C            ; 02043C00 0100001a
	add      r0, r8, #0x57            ; 02043C04 570088e2
	b        .loc_02043BA0            ; 02043C08 e4ffffea
.loc_02043C0C:
	; string "email"
	ldr      r1, [pc, #-0xc50]        ; 02043C0C 501c1fe5
	mov      r0, r6                   ; 02043C10 0600a0e1
	bl       Sub_0201EB5C             ; 02043C14 d06bffeb
	cmp      r0, #0                   ; 02043C18 000050e3
	bne      .loc_02043C30            ; 02043C1C 0300001a
	add      r0, r8, #0x76            ; 02043C20 760088e2
	mov      r1, r7                   ; 02043C24 0710a0e1
	mov      r2, #0x33                ; 02043C28 3320a0e3
	b        .loc_02043BA8            ; 02043C2C ddffffea
.loc_02043C30:
	; ptr 0x0214DF0C
	ldr      r1, [pc, #0x604]         ; 02043C30 04169fe5
	mov      r0, r6                   ; 02043C34 0600a0e1
	bl       Sub_0201EB5C             ; 02043C38 c76bffeb
	cmp      r0, #0                   ; 02043C3C 000050e3
	beq      .loc_02043C58            ; 02043C40 0400000a
	; string "odone"
	ldr      r1, [pc, #0x5ec]         ; 02043C44 ec159fe5
	mov      r0, r6                   ; 02043C48 0600a0e1
	bl       Sub_0201EB5C             ; 02043C4C c26bffeb
	cmp      r0, #0                   ; 02043C50 000050e3
	bne      .loc_02043C60            ; 02043C54 0100001a
.loc_02043C58:
	str      sl, [sp, #0x80]          ; 02043C58 80a08de5
	mov      sb, #1                   ; 02043C5C 0190a0e3
.loc_02043C60:
	cmp      sb, #0                   ; 02043C60 000059e3
	beq      .loc_02043B5C            ; 02043C64 bcffff0a
	b        .loc_02043CA4            ; 02043C68 0d0000ea
.loc_02043C6C:
	mov      r6, #1                   ; 02043C6C 0160a0e3
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0xcb0]        ; 02043C70 b02c1fe5
	mov      r0, r5                   ; 02043C74 0500a0e1
	mov      r1, r6                   ; 02043C78 0610a0e1
	bl       Sub_02044AC8             ; 02043C7C 910300eb
	mov      r4, #3                   ; 02043C80 0340a0e3
	mov      r0, r5                   ; 02043C84 0500a0e1
	mov      r1, r4                   ; 02043C88 0410a0e1
	mov      r2, r6                   ; 02043C8C 0620a0e1
	bl       Sub_0203B9A8             ; 02043C90 44dfffeb
	add      sp, sp, #0xc8            ; 02043C94 c8d08de2
	add      sp, sp, #0x400           ; 02043C98 01db8de2
	mov      r0, r4                   ; 02043C9C 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043CA0 f88fbde8
.loc_02043CA4:
	cmp      fp, #0                   ; 02043CA4 00005be3
	beq      .loc_02043A70            ; 02043CA8 70ffff0a
	ldr      r1, [sp, #0x1c]          ; 02043CAC 1c109de5
	ldr      r3, [sp, #0x24]          ; 02043CB0 24309de5
	str      r1, [sp]                 ; 02043CB4 00108de5
	mov      r1, #8                   ; 02043CB8 0810a0e3
	add      r2, sp, #0x58            ; 02043CBC 58208de2
	str      r1, [sp, #4]             ; 02043CC0 04108de5
	mov      r0, r5                   ; 02043CC4 0500a0e1
	ldm      r2, {r1, r2}             ; 02043CC8 060092e8
	bl       Sub_0203BA2C             ; 02043CCC 56dfffeb
	cmp      r0, #0                   ; 02043CD0 000050e3
	beq      .loc_020441E0            ; 02043CD4 4101000a
	add      sp, sp, #0xc8            ; 02043CD8 c8d08de2
	add      sp, sp, #0x400           ; 02043CDC 01db8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043CE0 f88fbde8
.loc_02043CE4:
	cmp      r0, #9                   ; 02043CE4 090050e3
	bne      .loc_02043FB4            ; 02043CE8 b100001a
	ldr      r0, [sp, #0x1c]          ; 02043CEC 1c009de5
	ldr      r1, [r0, #0xc]           ; 02043CF0 0c1090e5
	ldr      r0, [r0, #0x10]          ; 02043CF4 100090e5
	str      r1, [sp, #0x60]          ; 02043CF8 60108de5
	str      r0, [sp, #0x64]          ; 02043CFC 64008de5
	cmp      r1, #0                   ; 02043D00 000051e3
	beq      .loc_020441E0            ; 02043D04 3501000a
	mov      r0, #0xc                 ; 02043D08 0c00a0e3
	bl       Sub_02035FB4             ; 02043D0C a8c8ffeb
	str      r0, [sp, #0x20]          ; 02043D10 20008de5
	cmp      r0, #0                   ; 02043D14 000050e3
	bne      .loc_02043D38            ; 02043D18 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0xd74]        ; 02043D1C 741d1fe5
	mov      r0, r5                   ; 02043D20 0500a0e1
	bl       Sub_02044AEC             ; 02043D24 700300eb
	add      sp, sp, #0xc8            ; 02043D28 c8d08de2
	add      sp, sp, #0x400           ; 02043D2C 01db8de2
	mov      r0, #1                   ; 02043D30 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043D34 f88fbde8
.loc_02043D38:
	str      fp, [r0]                 ; 02043D38 00b080e5
	str      fp, [r0, #4]             ; 02043D3C 04b080e5
	str      fp, [r0, #8]             ; 02043D40 08b080e5
	str      r7, [sp]                 ; 02043D44 00708de5
	ldr      r1, [r4, #8]             ; 02043D48 081094e5
	mov      r0, r5                   ; 02043D4C 0500a0e1
	add      r2, sp, #0x80            ; 02043D50 80208de2
	mov      r3, r6                   ; 02043D54 0630a0e1
	bl       Sub_02044954             ; 02043D58 fd0200eb
	cmp      r0, #0                   ; 02043D5C 000050e3
	addne    sp, sp, #0xc8            ; 02043D60 c8d08d12
	addne    sp, sp, #0x400           ; 02043D64 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043D68 f88fbd18
	; string "otherslist"
	ldr      r1, [pc, #0x4d4]         ; 02043D6C d4149fe5
	mov      r0, r6                   ; 02043D70 0600a0e1
	bl       Sub_0201EB5C             ; 02043D74 786bffeb
	cmp      r0, #0                   ; 02043D78 000050e3
	beq      .loc_02043DB4            ; 02043D7C 0c00000a
	; string "Error reading from the search server."
	ldr      r2, [pc, #-0xdc0]        ; 02043D80 c02d1fe5
	mov      r0, r5                   ; 02043D84 0500a0e1
	mov      r1, #1                   ; 02043D88 0110a0e3
	bl       Sub_02044AC8             ; 02043D8C 4d0300eb
	mov      r4, #3                   ; 02043D90 0340a0e3
	mov      r0, r5                   ; 02043D94 0500a0e1
	mov      r1, r4                   ; 02043D98 0410a0e1
	mov      r2, #1                   ; 02043D9C 0120a0e3
	bl       Sub_0203B9A8             ; 02043DA0 00dfffeb
	add      sp, sp, #0xc8            ; 02043DA4 c8d08de2
	add      sp, sp, #0x400           ; 02043DA8 01db8de2
	mov      r0, r4                   ; 02043DAC 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043DB0 f88fbde8
.loc_02043DB4:
	str      r7, [sp]                 ; 02043DB4 00708de5
	ldr      r1, [r4, #8]             ; 02043DB8 081094e5
	mov      r0, r5                   ; 02043DBC 0500a0e1
	add      r2, sp, #0x80            ; 02043DC0 80208de2
	mov      r3, r6                   ; 02043DC4 0630a0e1
	bl       Sub_02044954             ; 02043DC8 e10200eb
	cmp      r0, #0                   ; 02043DCC 000050e3
	addne    sp, sp, #0xc8            ; 02043DD0 c8d08d12
	addne    sp, sp, #0x400           ; 02043DD4 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043DD8 f88fbd18
	; string "oldone"
	ldr      r1, [pc, #0x468]         ; 02043DDC 68149fe5
	mov      r0, r6                   ; 02043DE0 0600a0e1
	bl       Sub_0201EB5C             ; 02043DE4 5c6bffeb
	cmp      r0, #0                   ; 02043DE8 000050e3
	moveq    fp, #1                   ; 02043DEC 01b0a003
	beq      .loc_02043F74            ; 02043DF0 5f00000a
	; ptr 0x0214DF0C
	ldr      r1, [pc, #0x440]         ; 02043DF4 40149fe5
	mov      r0, r6                   ; 02043DF8 0600a0e1
	bl       Sub_0201EB5C             ; 02043DFC 566bffeb
	cmp      r0, #0                   ; 02043E00 000050e3
	bne      .loc_02043F3C            ; 02043E04 4c00001a
	ldr      r1, [sp, #0x20]          ; 02043E08 20109de5
	ldr      r0, [sp, #0x20]          ; 02043E0C 20009de5
	ldr      r1, [r1, #4]             ; 02043E10 041091e5
	ldr      r0, [r0, #8]             ; 02043E14 080090e5
	add      r2, r1, #1               ; 02043E18 012081e2
	mov      r1, #0x1c                ; 02043E1C 1c10a0e3
	mul      r1, r2, r1               ; 02043E20 920101e0
	bl       Sub_02035FCC             ; 02043E24 68c8ffeb
	cmp      r0, #0                   ; 02043E28 000050e3
	bne      .loc_02043E4C            ; 02043E2C 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #-0xe88]        ; 02043E30 881e1fe5
	mov      r0, r5                   ; 02043E34 0500a0e1
	bl       Sub_02044AEC             ; 02043E38 2b0300eb
	add      sp, sp, #0xc8            ; 02043E3C c8d08de2
	add      sp, sp, #0x400           ; 02043E40 01db8de2
	mov      r0, #1                   ; 02043E44 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043E48 f88fbde8
.loc_02043E4C:
	ldr      r1, [sp, #0x20]          ; 02043E4C 20109de5
	mov      r2, #7                   ; 02043E50 0720a0e3
	str      r0, [r1, #8]             ; 02043E54 080081e5
	ldr      r3, [r1, #4]             ; 02043E58 043091e5
	mov      r1, #0x1c                ; 02043E5C 1c10a0e3
	mla      r8, r3, r1, r0           ; 02043E60 930128e0
	mov      r1, r8                   ; 02043E64 0810a0e1
.loc_02043E68:
	mov      r0, #0                   ; 02043E68 0000a0e3
	strb     r0, [r1]                 ; 02043E6C 0000c1e5
	strb     r0, [r1, #1]             ; 02043E70 0100c1e5
	strb     r0, [r1, #2]             ; 02043E74 0200c1e5
	strb     r0, [r1, #3]             ; 02043E78 0300c1e5
	add      r1, r1, #4               ; 02043E7C 041081e2
	subs     r2, r2, #1               ; 02043E80 012052e2
	bne      .loc_02043E68            ; 02043E84 f7ffff1a
	ldr      r0, [sp, #0x20]          ; 02043E88 20009de5
	ldr      r1, [r0, #4]             ; 02043E8C 041090e5
	mov      r0, r7                   ; 02043E90 0700a0e1
	add      r2, r1, #1               ; 02043E94 012081e2
	ldr      r1, [sp, #0x20]          ; 02043E98 20109de5
	str      r2, [r1, #4]             ; 02043E9C 042081e5
	bl       Sub_020201C0             ; 02043EA0 c670ffeb
	str      r0, [r8]                 ; 02043EA4 000088e5
	mov      sb, #0                   ; 02043EA8 0090a0e3
.loc_02043EAC:
	ldr      sl, [sp, #0x80]          ; 02043EAC 80a09de5
	mov      r0, r5                   ; 02043EB0 0500a0e1
	str      r7, [sp]                 ; 02043EB4 00708de5
	ldr      r1, [r4, #8]             ; 02043EB8 081094e5
	add      r2, sp, #0x80            ; 02043EBC 80208de2
	mov      r3, r6                   ; 02043EC0 0630a0e1
	bl       Sub_02044954             ; 02043EC4 a20200eb
	cmp      r0, #0                   ; 02043EC8 000050e3
	addne    sp, sp, #0xc8            ; 02043ECC c8d08d12
	addne    sp, sp, #0x400           ; 02043ED0 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043ED4 f88fbd18
	; string "uniquenick"
	ldr      r1, [pc, #0x370]         ; 02043ED8 70139fe5
	mov      r0, r6                   ; 02043EDC 0600a0e1
	bl       Sub_0201EB5C             ; 02043EE0 1d6bffeb
	cmp      r0, #0                   ; 02043EE4 000050e3
	bne      .loc_02043F00            ; 02043EE8 0400001a
	add      r0, r8, #4               ; 02043EEC 040088e2
	mov      r1, r7                   ; 02043EF0 0710a0e1
	mov      r2, #0x15                ; 02043EF4 1520a0e3
	bl       Sub_020446D4             ; 02043EF8 f50100eb
	b        .loc_02043F30            ; 02043EFC 0b0000ea
.loc_02043F00:
	; ptr 0x0214DF0C
	ldr      r1, [pc, #0x334]         ; 02043F00 34139fe5
	mov      r0, r6                   ; 02043F04 0600a0e1
	bl       Sub_0201EB5C             ; 02043F08 136bffeb
	cmp      r0, #0                   ; 02043F0C 000050e3
	beq      .loc_02043F28            ; 02043F10 0400000a
	; string "oldone"
	ldr      r1, [pc, #0x330]         ; 02043F14 30139fe5
	mov      r0, r6                   ; 02043F18 0600a0e1
	bl       Sub_0201EB5C             ; 02043F1C 0e6bffeb
	cmp      r0, #0                   ; 02043F20 000050e3
	bne      .loc_02043F30            ; 02043F24 0100001a
.loc_02043F28:
	str      sl, [sp, #0x80]          ; 02043F28 80a08de5
	mov      sb, #1                   ; 02043F2C 0190a0e3
.loc_02043F30:
	cmp      sb, #0                   ; 02043F30 000059e3
	beq      .loc_02043EAC            ; 02043F34 dcffff0a
	b        .loc_02043F74            ; 02043F38 0d0000ea
.loc_02043F3C:
	mov      r6, #1                   ; 02043F3C 0160a0e3
	; string "Error reading from the search server."
	ldr      r2, [pc, #0x30c]         ; 02043F40 0c239fe5
	mov      r0, r5                   ; 02043F44 0500a0e1
	mov      r1, r6                   ; 02043F48 0610a0e1
	bl       Sub_02044AC8             ; 02043F4C dd0200eb
	mov      r4, #3                   ; 02043F50 0340a0e3
	mov      r0, r5                   ; 02043F54 0500a0e1
	mov      r1, r4                   ; 02043F58 0410a0e1
	mov      r2, r6                   ; 02043F5C 0620a0e1
	bl       Sub_0203B9A8             ; 02043F60 90deffeb
	add      sp, sp, #0xc8            ; 02043F64 c8d08de2
	add      sp, sp, #0x400           ; 02043F68 01db8de2
	mov      r0, r4                   ; 02043F6C 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043F70 f88fbde8
.loc_02043F74:
	cmp      fp, #0                   ; 02043F74 00005be3
	beq      .loc_02043DB4            ; 02043F78 8dffff0a
	ldr      r1, [sp, #0x1c]          ; 02043F7C 1c109de5
	ldr      r3, [sp, #0x20]          ; 02043F80 20309de5
	str      r1, [sp]                 ; 02043F84 00108de5
	mov      r1, #0xd                 ; 02043F88 0d10a0e3
	add      r2, sp, #0x60            ; 02043F8C 60208de2
	str      r1, [sp, #4]             ; 02043F90 04108de5
	mov      r0, r5                   ; 02043F94 0500a0e1
	ldm      r2, {r1, r2}             ; 02043F98 060092e8
	bl       Sub_0203BA2C             ; 02043F9C a2deffeb
	cmp      r0, #0                   ; 02043FA0 000050e3
	beq      .loc_020441E0            ; 02043FA4 8d00000a
	add      sp, sp, #0xc8            ; 02043FA8 c8d08de2
	add      sp, sp, #0x400           ; 02043FAC 01db8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02043FB0 f88fbde8
.loc_02043FB4:
	cmp      r0, #8                   ; 02043FB4 080050e3
	bne      .loc_020441E0            ; 02043FB8 8800001a
	ldr      r0, [sp, #0x1c]          ; 02043FBC 1c009de5
	ldr      r1, [r0, #0xc]           ; 02043FC0 0c1090e5
	ldr      r0, [r0, #0x10]          ; 02043FC4 100090e5
	str      r1, [sp, #0x68]          ; 02043FC8 68108de5
	str      r0, [sp, #0x6c]          ; 02043FCC 6c008de5
	cmp      r1, #0                   ; 02043FD0 000051e3
	beq      .loc_020441E0            ; 02043FD4 8100000a
	mov      r0, #0xc                 ; 02043FD8 0c00a0e3
	bl       Sub_02035FB4             ; 02043FDC f4c7ffeb
	movs     r8, r0                   ; 02043FE0 0080b0e1
	bne      .loc_02044004            ; 02043FE4 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #0x268]         ; 02043FE8 68129fe5
	mov      r0, r5                   ; 02043FEC 0500a0e1
	bl       Sub_02044AEC             ; 02043FF0 bd0200eb
	add      sp, sp, #0xc8            ; 02043FF4 c8d08de2
	add      sp, sp, #0x400           ; 02043FF8 01db8de2
	mov      r0, #1                   ; 02043FFC 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02044000 f88fbde8
.loc_02044004:
	str      fp, [r8]                 ; 02044004 00b088e5
	str      fp, [r8, #4]             ; 02044008 04b088e5
	str      fp, [r8, #8]             ; 0204400C 08b088e5
	str      r7, [sp]                 ; 02044010 00708de5
	ldr      r1, [r4, #8]             ; 02044014 081094e5
	mov      r0, r5                   ; 02044018 0500a0e1
	add      r2, sp, #0x80            ; 0204401C 80208de2
	mov      r3, r6                   ; 02044020 0630a0e1
	bl       Sub_02044954             ; 02044024 4a0200eb
	cmp      r0, #0                   ; 02044028 000050e3
	addne    sp, sp, #0xc8            ; 0204402C c8d08d12
	addne    sp, sp, #0x400           ; 02044030 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02044034 f88fbd18
	; ptr 0x0214DF34
	ldr      r1, [pc, #0x21c]         ; 02044038 1c129fe5
	mov      r0, r6                   ; 0204403C 0600a0e1
	bl       Sub_0201EB5C             ; 02044040 c56affeb
	cmp      r0, #0                   ; 02044044 000050e3
	beq      .loc_02044080            ; 02044048 0c00000a
	; string "Error reading from the search server."
	ldr      r2, [pc, #0x200]         ; 0204404C 00229fe5
	mov      r0, r5                   ; 02044050 0500a0e1
	mov      r1, #1                   ; 02044054 0110a0e3
	bl       Sub_02044AC8             ; 02044058 9a0200eb
	mov      r4, #3                   ; 0204405C 0340a0e3
	mov      r0, r5                   ; 02044060 0500a0e1
	mov      r1, r4                   ; 02044064 0410a0e1
	mov      r2, #1                   ; 02044068 0120a0e3
	bl       Sub_0203B9A8             ; 0204406C 4ddeffeb
	add      sp, sp, #0xc8            ; 02044070 c8d08de2
	add      sp, sp, #0x400           ; 02044074 01db8de2
	mov      r0, r4                   ; 02044078 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204407C f88fbde8
.loc_02044080:
	mov      r0, r7                   ; 02044080 0700a0e1
	bl       Sub_020201C0             ; 02044084 4d70ffeb
	str      r0, [r8, #4]             ; 02044088 040088e5
	lsl      r0, r0, #2               ; 0204408C 0001a0e1
	bl       Sub_02035FB4             ; 02044090 c7c7ffeb
	str      r0, [r8, #8]             ; 02044094 080088e5
	cmp      r0, #0                   ; 02044098 000050e3
	bne      .loc_020440BC            ; 0204409C 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #0x1b0]         ; 020440A0 b0119fe5
	mov      r0, r5                   ; 020440A4 0500a0e1
	bl       Sub_02044AEC             ; 020440A8 8f0200eb
	add      sp, sp, #0xc8            ; 020440AC c8d08de2
	add      sp, sp, #0x400           ; 020440B0 01db8de2
	mov      r0, #1                   ; 020440B4 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020440B8 f88fbde8
.loc_020440BC:
	mov      sb, fp                   ; 020440BC 0b90a0e1
	mov      sl, #0x15                ; 020440C0 15a0a0e3
.loc_020440C4:
	str      r7, [sp]                 ; 020440C4 00708de5
	ldr      r1, [r4, #8]             ; 020440C8 081094e5
	mov      r0, r5                   ; 020440CC 0500a0e1
	add      r2, sp, #0x80            ; 020440D0 80208de2
	mov      r3, r6                   ; 020440D4 0630a0e1
	bl       Sub_02044954             ; 020440D8 1d0200eb
	cmp      r0, #0                   ; 020440DC 000050e3
	addne    sp, sp, #0xc8            ; 020440E0 c8d08d12
	addne    sp, sp, #0x400           ; 020440E4 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020440E8 f88fbd18
	; string "nick"
	ldr      r1, [pc, #0x16c]         ; 020440EC 6c119fe5
	mov      r0, r6                   ; 020440F0 0600a0e1
	bl       Sub_0201EB5C             ; 020440F4 986affeb
	cmp      r0, #0                   ; 020440F8 000050e3
	bne      .loc_02044150            ; 020440FC 1300001a
	mov      r0, sl                   ; 02044100 0a00a0e1
	bl       Sub_02035FB4             ; 02044104 aac7ffeb
	ldr      r1, [r8, #8]             ; 02044108 081098e5
	str      r0, [r1, fp, lsl #2]     ; 0204410C 0b0181e7
	ldr      r0, [r8, #8]             ; 02044110 080098e5
	ldr      r0, [r0, fp, lsl #2]     ; 02044114 0b0190e7
	cmp      r0, #0                   ; 02044118 000050e3
	bne      .loc_0204413C            ; 0204411C 0600001a
	; string "Out of memory."
	ldr      r1, [pc, #0x130]         ; 02044120 30119fe5
	mov      r0, r5                   ; 02044124 0500a0e1
	bl       Sub_02044AEC             ; 02044128 6f0200eb
	add      sp, sp, #0xc8            ; 0204412C c8d08de2
	add      sp, sp, #0x400           ; 02044130 01db8de2
	mov      r0, #1                   ; 02044134 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02044138 f88fbde8
.loc_0204413C:
	mov      r1, r7                   ; 0204413C 0710a0e1
	mov      r2, sl                   ; 02044140 0a20a0e1
	bl       Sub_020446D4             ; 02044144 620100eb
	add      fp, fp, #1               ; 02044148 01b08be2
	b        .loc_020441A4            ; 0204414C 140000ea
.loc_02044150:
	; string "usdone"
	ldr      r1, [pc, #0x10c]         ; 02044150 0c119fe5
	mov      r0, r6                   ; 02044154 0600a0e1
	bl       Sub_0201EB5C             ; 02044158 7f6affeb
	cmp      r0, #0                   ; 0204415C 000050e3
	moveq    sb, #1                   ; 02044160 0190a003
	streq    fp, [r8, #4]             ; 02044164 04b08805
	beq      .loc_020441A4            ; 02044168 0d00000a
	mov      r6, #1                   ; 0204416C 0160a0e3
	; string "Error reading from the search server."
	ldr      r2, [pc, #0xdc]          ; 02044170 dc209fe5
	mov      r0, r5                   ; 02044174 0500a0e1
	mov      r1, r6                   ; 02044178 0610a0e1
	bl       Sub_02044AC8             ; 0204417C 510200eb
	mov      r4, #3                   ; 02044180 0340a0e3
	mov      r0, r5                   ; 02044184 0500a0e1
	mov      r1, r4                   ; 02044188 0410a0e1
	mov      r2, r6                   ; 0204418C 0620a0e1
	bl       Sub_0203B9A8             ; 02044190 04deffeb
	add      sp, sp, #0xc8            ; 02044194 c8d08de2
	add      sp, sp, #0x400           ; 02044198 01db8de2
	mov      r0, r4                   ; 0204419C 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020441A0 f88fbde8
.loc_020441A4:
	cmp      sb, #0                   ; 020441A4 000059e3
	beq      .loc_020440C4            ; 020441A8 c5ffff0a
	ldr      r1, [sp, #0x1c]          ; 020441AC 1c109de5
	add      r2, sp, #0x68            ; 020441B0 68208de2
	str      r1, [sp]                 ; 020441B4 00108de5
	mov      r1, #9                   ; 020441B8 0910a0e3
	str      r1, [sp, #4]             ; 020441BC 04108de5
	mov      r0, r5                   ; 020441C0 0500a0e1
	mov      r3, r8                   ; 020441C4 0830a0e1
	ldm      r2, {r1, r2}             ; 020441C8 060092e8
	bl       Sub_0203BA2C             ; 020441CC 16deffeb
	cmp      r0, #0                   ; 020441D0 000050e3
	addne    sp, sp, #0xc8            ; 020441D4 c8d08d12
	addne    sp, sp, #0x400           ; 020441D8 01db8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020441DC f88fbd18
.loc_020441E0:
	mov      r0, #1                   ; 020441E0 0100a0e3
	str      r0, [r4, #0x144]         ; 020441E4 440184e5
	mov      r8, #0                   ; 020441E8 0080a0e3
.loc_020441EC:
	cmp      r8, #0                   ; 020441EC 000058e3
	beq      .loc_020441FC            ; 020441F0 0100000a
	mov      r0, #0xa                 ; 020441F4 0a00a0e3
	bl       Thunk_020358DC           ; 020441F8 b7c5ffeb
.loc_020441FC:
	cmp      r8, #0                   ; 020441FC 000058e3
	bne      .loc_02042298            ; 02044200 24f8ff1a
	mov      r0, #0                   ; 02044204 0000a0e3
	add      sp, sp, #0xc8            ; 02044208 c8d08de2
	add      sp, sp, #0x400           ; 0204420C 01db8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02044210 f88fbde8
	; ptr to string "ndone"
	.word    0x0214DEC4          ; 02044214
	; ptr to string "psrdone"
	.word    0x0214DECC          ; 02044218
	.word    0x0214DED4          ; 0204421C
	; ptr to string "status"
	.word    0x0214DED8          ; 02044220
	; ptr to string "statuscode"
	.word    0x0214DEE0          ; 02044224
	.word    0x0214DEEC          ; 02044228
	; ptr to string "\pid\"
	.word    0x0214DEF0          ; 0204422C
	.word    0x0214DEF8          ; 02044230
	; ptr to string "others"
	.word    0x0214DEFC          ; 02044234
	; ptr to string "odone"
	.word    0x0214DF04          ; 02044238
	.word    0x0214DF0C          ; 0204423C
	; ptr to string "first"
	.word    0x0214DF10          ; 02044240
	; ptr to string "last"
	.word    0x0214DF18          ; 02044244
	; ptr to string "otherslist"
	.word    0x0214DF20          ; 02044248
	; ptr to string "oldone"
	.word    0x0214DF2C          ; 0204424C
	; ptr to string "uniquenick"
	.word    0x0214DE68          ; 02044250
	; ptr to string "Error reading from the search server."
	.word    0x0214DE94          ; 02044254
	; ptr to string "Out of memory."
	.word    0x0214DBAC          ; 02044258
	.word    0x0214DF34          ; 0204425C
	; ptr to string "nick"
	.word    0x0214DE60          ; 02044260
	; ptr to string "usdone"
	.word    0x0214DF38          ; 02044264


Sub_02044268::
; References strings: "Out of memory."
; Contains a loop
; arm at 0x02044268, 0x114 bytes
; calls: Sub_02035FB4, Sub_02044AEC, Filesys_02042208, Sub_0203FD6C, Sub_02035FE4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02044268 f0412de9
	mov      r7, r0                   ; 0204426C 0070a0e1
	ldr      r6, [r7]                 ; 02044270 006097e5
	mov      r8, #0                   ; 02044274 0080a0e3
	ldr      r0, [r6, #0x238]         ; 02044278 380296e5
	mov      r5, r8                   ; 0204427C 0850a0e1
	cmp      r0, #0                   ; 02044280 000050e3
	ble      .loc_02044370            ; 02044284 390000da
	lsl      r0, r0, #2               ; 02044288 0001a0e1
	bl       Sub_02035FB4             ; 0204428C 48c7ffeb
	movs     r4, r0                   ; 02044290 0040b0e1
	bne      .loc_020442AC            ; 02044294 0400001a
	; string "Out of memory."
	ldr      r1, [pc, #0xd8]          ; 02044298 d8109fe5
	mov      r0, r7                   ; 0204429C 0700a0e1
	bl       Sub_02044AEC             ; 020442A0 110200eb
	mov      r0, #1                   ; 020442A4 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020442A8 f081bde8
.loc_020442AC:
	ldr      r2, [r6, #0x5c4]         ; 020442AC c42596e5
	cmp      r2, #0                   ; 020442B0 000052e3
	beq      .loc_020442FC            ; 020442B4 1000000a
	mov      r1, #1                   ; 020442B8 0110a0e3
.loc_020442BC:
	ldr      r0, [r2]                 ; 020442BC 000092e5
	cmp      r0, #3                   ; 020442C0 030050e3
	bne      .loc_020442F0            ; 020442C4 0900001a
	ldr      r0, [r2, #0x14]          ; 020442C8 140092e5
	cmp      r0, #5                   ; 020442CC 050050e3
	beq      .loc_020442F0            ; 020442D0 0600000a
	ldr      r0, [r2, #4]             ; 020442D4 040092e5
	ldr      r0, [r0, #0x140]         ; 020442D8 400190e5
	cmp      r0, #0                   ; 020442DC 000050e3
	streq    r2, [r4, r5, lsl #2]     ; 020442E0 05218407
	ldreq    r0, [r2, #4]             ; 020442E4 04009205
	addeq    r5, r5, #1               ; 020442E8 01508502
	streq    r1, [r0, #0x140]         ; 020442EC 40118005
.loc_020442F0:
	ldr      r2, [r2, #0x20]          ; 020442F0 202092e5
	cmp      r2, #0                   ; 020442F4 000052e3
	bne      .loc_020442BC            ; 020442F8 efffff1a
.loc_020442FC:
	cmp      r5, #0                   ; 020442FC 000055e3
	mov      r6, #0                   ; 02044300 0060a0e3
	ble      .loc_0204432C            ; 02044304 080000da
.loc_02044308:
	ldr      r1, [r4, r6, lsl #2]     ; 02044308 061194e7
	mov      r0, r7                   ; 0204430C 0700a0e1
	bl       Filesys_02042208         ; 02044310 bcf7ffeb
	cmp      r0, #0                   ; 02044314 000050e3
	ldrne    r1, [r4, r6, lsl #2]     ; 02044318 06119417
	add      r6, r6, #1               ; 0204431C 016086e2
	strne    r0, [r1, #0x1c]          ; 02044320 1c008115
	cmp      r6, r5                   ; 02044324 050056e1
	blt      .loc_02044308            ; 02044328 f6ffffba
.loc_0204432C:
	cmp      r5, #0                   ; 0204432C 000055e3
	mov      r6, #0                   ; 02044330 0060a0e3
	ble      .loc_02044368            ; 02044334 0b0000da
.loc_02044338:
	ldr      r0, [r4, r6, lsl #2]     ; 02044338 060194e7
	ldr      r0, [r0, #4]             ; 0204433C 040090e5
	str      r8, [r0, #0x140]         ; 02044340 408180e5
	ldr      r0, [r0, #0x144]         ; 02044344 440190e5
	cmp      r0, #0                   ; 02044348 000050e3
	beq      .loc_0204435C            ; 0204434C 0200000a
	ldr      r1, [r4, r6, lsl #2]     ; 02044350 061194e7
	mov      r0, r7                   ; 02044354 0700a0e1
	bl       Sub_0203FD6C             ; 02044358 83eeffeb
.loc_0204435C:
	add      r6, r6, #1               ; 0204435C 016086e2
	cmp      r6, r5                   ; 02044360 050056e1
	blt      .loc_02044338            ; 02044364 f3ffffba
.loc_02044368:
	mov      r0, r4                   ; 02044368 0400a0e1
	bl       Sub_02035FE4             ; 0204436C 1cc7ffeb
.loc_02044370:
	mov      r0, #0                   ; 02044370 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02044374 f081bde8
	; ptr to string "Out of memory."
	.word    0x0214DBAC          ; 02044378


Format_0204437C::
; References strings: "\version\%d\result\%d"
; arm at 0x0204437C, 0xAC bytes, class: format
; calls: Format_02040FE8, Sub_02004F4C, WifiNet_0203B380, Format_02041048
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0204437C f0412de9
	sub      sp, sp, #0x20            ; 02044380 20d04de2
	ldr      r5, [sp, #0x38]          ; 02044384 38509de5
	mov      r8, r2                   ; 02044388 0280a0e1
	mov      r4, r0                   ; 0204438C 0040a0e1
	cmp      r5, #0                   ; 02044390 000055e3
	; ptr 0x0214DF40
	ldreq    r0, [pc, #0x84]          ; 02044394 84009f05
	mov      r6, r1                   ; 02044398 0160a0e1
	mov      r7, r3                   ; 0204439C 0370a0e1
	streq    r0, [sp, #0x38]          ; 020443A0 38008d05
	mov      r0, r4                   ; 020443A4 0400a0e1
	mov      r1, r8                   ; 020443A8 0810a0e1
	mov      r3, r6                   ; 020443AC 0630a0e1
	mov      r2, #0xc9                ; 020443B0 c920a0e3
	bl       Format_02040FE8          ; 020443B4 0bf3ffeb
	cmp      r0, #0                   ; 020443B8 000050e3
	addne    sp, sp, #0x20            ; 020443BC 20d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020443C0 f081bd18
	add      r6, sp, #0               ; 020443C4 00608de2
	mov      r5, #1                   ; 020443C8 0150a0e3
	; string "\version\%d\result\%d"
	ldr      r1, [pc, #0x50]          ; 020443CC 50109fe5
	mov      r0, r6                   ; 020443D0 0600a0e1
	mov      r2, r5                   ; 020443D4 0520a0e1
	mov      r3, r7                   ; 020443D8 0730a0e1
	bl       Sub_02004F4C             ; 020443DC da02ffeb
	mov      r0, r4                   ; 020443E0 0400a0e1
	mov      r1, r8                   ; 020443E4 0810a0e1
	mov      r2, r6                   ; 020443E8 0620a0e1
	bl       WifiNet_0203B380         ; 020443EC e3dbffeb
	cmp      r0, #0                   ; 020443F0 000050e3
	addne    sp, sp, #0x20            ; 020443F4 20d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020443F8 f081bd18
	ldr      r2, [sp, #0x38]          ; 020443FC 38209de5
	mov      r0, r4                   ; 02044400 0400a0e1
	mov      r1, r8                   ; 02044404 0810a0e1
	sub      r3, r5, #2               ; 02044408 023045e2
	bl       Format_02041048          ; 0204440C 0df3ffeb
	cmp      r0, #0                   ; 02044410 000050e3
	moveq    r0, #0                   ; 02044414 0000a003
	add      sp, sp, #0x20            ; 02044418 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0204441C f081bde8
	.word    0x0214DF40          ; 02044420
	; ptr to string "\version\%d\result\%d"
	.word    0x0214DF44          ; 02044424


Format_02044428::
; References strings: "\xfer\" | "%d %u %u"
; arm at 0x02044428, 0x8C bytes, class: format
; calls: Sub_020447D0, Sub_0201AF44, Format_0204437C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02044428 f8402de9
	sub      sp, sp, #0x50            ; 0204442C 50d04de2
	add      r5, sp, #0x10            ; 02044430 10508de2
	mov      r6, r1                   ; 02044434 0160a0e1
	mov      r7, r0                   ; 02044438 0070a0e1
	mov      r0, r3                   ; 0204443C 0300a0e1
	; string "\xfer\"
	ldr      r1, [pc, #0x64]          ; 02044440 64109fe5
	mov      r2, r5                   ; 02044444 0520a0e1
	mov      r3, #0x40                ; 02044448 4030a0e3
	bl       Sub_020447D0             ; 0204444C df0000eb
	cmp      r0, #0                   ; 02044450 000050e3
	addeq    sp, sp, #0x50            ; 02044454 50d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02044458 f880bd08
	add      r4, sp, #4               ; 0204445C 04408de2
	add      ip, sp, #0xc             ; 02044460 0cc08de2
	; string "%d %u %u"
	ldr      r1, [pc, #0x44]          ; 02044464 44109fe5
	add      r3, sp, #8               ; 02044468 08308de2
	mov      r0, r5                   ; 0204446C 0500a0e1
	mov      r2, r4                   ; 02044470 0420a0e1
	str      ip, [sp]                 ; 02044474 00c08de5
	bl       Sub_0201AF44             ; 02044478 b15affeb
	cmp      r0, #3                   ; 0204447C 030050e3
	addne    sp, sp, #0x50            ; 02044480 50d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 02044484 f880bd18
	mov      ip, #0                   ; 02044488 00c0a0e3
	mov      r0, r7                   ; 0204448C 0700a0e1
	mov      r1, r4                   ; 02044490 0410a0e1
	mov      r2, r6                   ; 02044494 0620a0e1
	mov      r3, #2                   ; 02044498 0230a0e3
	str      ip, [sp]                 ; 0204449C 00c08de5
	bl       Format_0204437C          ; 020444A0 b5ffffeb
	add      sp, sp, #0x50            ; 020444A4 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020444A8 f880bde8
	; ptr to string "\xfer\"
	.word    0x0214DF5C          ; 020444AC
	; ptr to string "%d %u %u"
	.word    0x0214DF64          ; 020444B0


GamespySub_020444B4::
; References strings: "\rn\" | "Unexpected data was received from the se" | "Out of memory."
; arm at 0x020444B4, 0x110 bytes, class: filesys
; calls: Sub_020446F4, Strlen_0201EC70, Sub_02044AC8, Sub_0203B9A8, Sub_02035FB4, Sub_02044AEC, Sub_0203BA2C, Sub_0203FD6C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020444B4 f0412de9
	sub      sp, sp, #0x10            ; 020444B8 10d04de2
	mov      r7, r2                   ; 020444BC 0270a0e1
	mov      r4, #1                   ; 020444C0 0140a0e3
	mov      r5, r1                   ; 020444C4 0150a0e1
	mov      r1, r7                   ; 020444C8 0710a0e1
	mov      r2, r4                   ; 020444CC 0420a0e1
	mov      r6, r0                   ; 020444D0 0060a0e1
	bl       Sub_020446F4             ; 020444D4 860000eb
	cmp      r0, #0                   ; 020444D8 000050e3
	addne    sp, sp, #0x10            ; 020444DC 10d08d12
	movne    r0, #4                   ; 020444E0 0400a013
	popne    {r4, r5, r6, r7, r8, pc} ; 020444E4 f081bd18
	mov      r8, #4                   ; 020444E8 0480a0e3
	; string "\rn\"
	ldr      r1, [pc, #0xc4]          ; 020444EC c4109fe5
	mov      r0, r7                   ; 020444F0 0700a0e1
	mov      r2, r8                   ; 020444F4 0820a0e1
	bl       Strlen_0201EC70          ; 020444F8 dc69ffeb
	cmp      r0, #0                   ; 020444FC 000050e3
	beq      .loc_02044534            ; 02044500 0b00000a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0xb0]          ; 02044504 b0209fe5
	mov      r0, r6                   ; 02044508 0600a0e1
	mov      r1, r4                   ; 0204450C 0410a0e1
	bl       Sub_02044AC8             ; 02044510 6c0100eb
	mov      r5, #3                   ; 02044514 0350a0e3
	mov      r0, r6                   ; 02044518 0600a0e1
	mov      r1, r5                   ; 0204451C 0510a0e1
	mov      r2, r4                   ; 02044520 0420a0e1
	bl       Sub_0203B9A8             ; 02044524 1fddffeb
	add      sp, sp, #0x10            ; 02044528 10d08de2
	mov      r0, r5                   ; 0204452C 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02044530 f081bde8
.loc_02044534:
	ldr      r1, [r5, #0xc]           ; 02044534 0c1095e5
	ldr      r0, [r5, #0x10]          ; 02044538 100095e5
	str      r1, [sp, #8]             ; 0204453C 08108de5
	str      r0, [sp, #0xc]           ; 02044540 0c008de5
	cmp      r1, #0                   ; 02044544 000051e3
	add      r7, sp, #8               ; 02044548 08708de2
	beq      .loc_020445A0            ; 0204454C 1300000a
	mov      r0, r8                   ; 02044550 0800a0e1
	bl       Sub_02035FB4             ; 02044554 96c6ffeb
	movs     r3, r0                   ; 02044558 0030b0e1
	bne      .loc_02044578            ; 0204455C 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x58]          ; 02044560 58109fe5
	mov      r0, r6                   ; 02044564 0600a0e1
	bl       Sub_02044AEC             ; 02044568 5f0100eb
	add      sp, sp, #0x10            ; 0204456C 10d08de2
	mov      r0, r4                   ; 02044570 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02044574 f081bde8
.loc_02044578:
	mov      r1, #0                   ; 02044578 0010a0e3
	str      r1, [r3]                 ; 0204457C 001083e5
	str      r5, [sp]                 ; 02044580 00508de5
	str      r1, [sp, #4]             ; 02044584 04108de5
	mov      r0, r6                   ; 02044588 0600a0e1
	ldm      r7, {r1, r2}             ; 0204458C 060097e8
	bl       Sub_0203BA2C             ; 02044590 25ddffeb
	cmp      r0, #0                   ; 02044594 000050e3
	addne    sp, sp, #0x10            ; 02044598 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0204459C f081bd18
.loc_020445A0:
	mov      r0, r6                   ; 020445A0 0600a0e1
	mov      r1, r5                   ; 020445A4 0510a0e1
	bl       Sub_0203FD6C             ; 020445A8 efedffeb
	mov      r0, #0                   ; 020445AC 0000a0e3
	add      sp, sp, #0x10            ; 020445B0 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020445B4 f081bde8
	; ptr to string "\rn\"
	.word    0x0214DF70          ; 020445B8
	; ptr to string "Unexpected data was received from the server."
	.word    0x0214DF78          ; 020445BC
	; ptr to string "Out of memory."
	.word    0x0214DFA8          ; 020445C0


GamespySub_020445C4::
; References strings: "\rc\" | "Unexpected data was received from the se" | "Out of memory."
; arm at 0x020445C4, 0x110 bytes, class: filesys
; calls: Sub_020446F4, Strlen_0201EC70, Sub_02044AC8, Sub_0203B9A8, Sub_02035FB4, Sub_02044AEC, Sub_0203BA2C, Sub_0203FD6C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020445C4 f0412de9
	sub      sp, sp, #0x10            ; 020445C8 10d04de2
	mov      r7, r2                   ; 020445CC 0270a0e1
	mov      r4, #1                   ; 020445D0 0140a0e3
	mov      r5, r1                   ; 020445D4 0150a0e1
	mov      r1, r7                   ; 020445D8 0710a0e1
	mov      r2, r4                   ; 020445DC 0420a0e1
	mov      r6, r0                   ; 020445E0 0060a0e1
	bl       Sub_020446F4             ; 020445E4 420000eb
	cmp      r0, #0                   ; 020445E8 000050e3
	addne    sp, sp, #0x10            ; 020445EC 10d08d12
	movne    r0, #4                   ; 020445F0 0400a013
	popne    {r4, r5, r6, r7, r8, pc} ; 020445F4 f081bd18
	mov      r8, #4                   ; 020445F8 0480a0e3
	; string "\rc\"
	ldr      r1, [pc, #0xc4]          ; 020445FC c4109fe5
	mov      r0, r7                   ; 02044600 0700a0e1
	mov      r2, r8                   ; 02044604 0820a0e1
	bl       Strlen_0201EC70          ; 02044608 9869ffeb
	cmp      r0, #0                   ; 0204460C 000050e3
	beq      .loc_02044644            ; 02044610 0b00000a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0xb0]          ; 02044614 b0209fe5
	mov      r0, r6                   ; 02044618 0600a0e1
	mov      r1, r4                   ; 0204461C 0410a0e1
	bl       Sub_02044AC8             ; 02044620 280100eb
	mov      r5, #3                   ; 02044624 0350a0e3
	mov      r0, r6                   ; 02044628 0600a0e1
	mov      r1, r5                   ; 0204462C 0510a0e1
	mov      r2, r4                   ; 02044630 0420a0e1
	bl       Sub_0203B9A8             ; 02044634 dbdcffeb
	add      sp, sp, #0x10            ; 02044638 10d08de2
	mov      r0, r5                   ; 0204463C 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02044640 f081bde8
.loc_02044644:
	ldr      r1, [r5, #0xc]           ; 02044644 0c1095e5
	ldr      r0, [r5, #0x10]          ; 02044648 100095e5
	str      r1, [sp, #8]             ; 0204464C 08108de5
	str      r0, [sp, #0xc]           ; 02044650 0c008de5
	cmp      r1, #0                   ; 02044654 000051e3
	add      r7, sp, #8               ; 02044658 08708de2
	beq      .loc_020446B0            ; 0204465C 1300000a
	mov      r0, r8                   ; 02044660 0800a0e1
	bl       Sub_02035FB4             ; 02044664 52c6ffeb
	movs     r3, r0                   ; 02044668 0030b0e1
	bne      .loc_02044688            ; 0204466C 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x58]          ; 02044670 58109fe5
	mov      r0, r6                   ; 02044674 0600a0e1
	bl       Sub_02044AEC             ; 02044678 1b0100eb
	add      sp, sp, #0x10            ; 0204467C 10d08de2
	mov      r0, r4                   ; 02044680 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02044684 f081bde8
.loc_02044688:
	mov      r1, #0                   ; 02044688 0010a0e3
	str      r1, [r3]                 ; 0204468C 001083e5
	str      r5, [sp]                 ; 02044690 00508de5
	str      r1, [sp, #4]             ; 02044694 04108de5
	mov      r0, r6                   ; 02044698 0600a0e1
	ldm      r7, {r1, r2}             ; 0204469C 060097e8
	bl       Sub_0203BA2C             ; 020446A0 e1dcffeb
	cmp      r0, #0                   ; 020446A4 000050e3
	addne    sp, sp, #0x10            ; 020446A8 10d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020446AC f081bd18
.loc_020446B0:
	mov      r0, r6                   ; 020446B0 0600a0e1
	mov      r1, r5                   ; 020446B4 0510a0e1
	bl       Sub_0203FD6C             ; 020446B8 abedffeb
	mov      r0, #0                   ; 020446BC 0000a0e3
	add      sp, sp, #0x10            ; 020446C0 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020446C4 f081bde8
	; ptr to string "\rc\"
	.word    0x0214DFB8          ; 020446C8
	; ptr to string "Unexpected data was received from the server."
	.word    0x0214DF78          ; 020446CC
	; ptr to string "Out of memory."
	.word    0x0214DFA8          ; 020446D0


Sub_020446D4::
; General logic (not yet identified)
; arm at 0x020446D4, 0x20 bytes
; calls: Memcpy_0201EADC
; called from 12 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020446D4 38402de9
	mov      r5, r0                   ; 020446D8 0050a0e1
	mov      r4, r2                   ; 020446DC 0240a0e1
	bl       Memcpy_0201EADC          ; 020446E0 fd68ffeb
	add      r0, r5, r4               ; 020446E4 040085e0
	mov      r1, #0                   ; 020446E8 0010a0e3
	strb     r1, [r0, #-1]            ; 020446EC 011040e5
	pop      {r3, r4, r5, pc}         ; 020446F0 3880bde8


Sub_020446F4::
; References strings: "\error\" | "\err\" | "\errmsg\"
; arm at 0x020446F4, 0xDC bytes
; calls: Strlen_0201EC70, Sub_020447D0, Sub_020201C0, Memcpy_0201ECDC, Sub_0203B9A8
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020446F4 f0412de9
	sub      sp, sp, #0x10            ; 020446F8 10d04de2
	mov      r7, r1                   ; 020446FC 0170a0e1
	mov      r8, r0                   ; 02044700 0080a0e1
	mov      r6, r2                   ; 02044704 0260a0e1
	; string "\error\"
	ldr      r1, [pc, #0xb0]          ; 02044708 b0109fe5
	mov      r0, r7                   ; 0204470C 0700a0e1
	mov      r2, #7                   ; 02044710 0720a0e3
	ldr      r5, [r8]                 ; 02044714 005098e5
	bl       Strlen_0201EC70          ; 02044718 5469ffeb
	cmp      r0, #0                   ; 0204471C 000050e3
	bne      .loc_020447B4            ; 02044720 2300001a
	add      r4, sp, #0               ; 02044724 00408de2
	; string "\err\"
	ldr      r1, [pc, #0x94]          ; 02044728 94109fe5
	mov      r0, r7                   ; 0204472C 0700a0e1
	mov      r2, r4                   ; 02044730 0420a0e1
	mov      r3, #0x10                ; 02044734 1030a0e3
	bl       Sub_020447D0             ; 02044738 240000eb
	cmp      r0, #0                   ; 0204473C 000050e3
	beq      .loc_02044750            ; 02044740 0200000a
	mov      r0, r4                   ; 02044744 0400a0e1
	bl       Sub_020201C0             ; 02044748 9c6effeb
	str      r0, [r5, #0x5b8]         ; 0204474C b80585e5
.loc_02044750:
	; string "\errmsg\"
	ldr      r1, [pc, #0x70]          ; 02044750 70109fe5
	mov      r0, r7                   ; 02044754 0700a0e1
	mov      r2, r5                   ; 02044758 0520a0e1
	mov      r3, #0x100               ; 0204475C 013ca0e3
	bl       Sub_020447D0             ; 02044760 1a0000eb
	cmp      r0, #0                   ; 02044764 000050e3
	moveq    r0, #0                   ; 02044768 0000a003
	strbeq   r0, [r5]                 ; 0204476C 0000c505
	cmp      r6, #0                   ; 02044770 000056e3
	beq      .loc_020447A8            ; 02044774 0b00000a
	; string "\fatal\"
	ldr      r1, [pc, #0x4c]          ; 02044778 4c109fe5
	mov      r0, r7                   ; 0204477C 0700a0e1
	bl       Memcpy_0201ECDC          ; 02044780 5569ffeb
	cmp      r0, #0                   ; 02044784 000050e3
	movne    r0, #1                   ; 02044788 0100a013
	moveq    r0, #0                   ; 0204478C 0000a003
	cmp      r0, #0                   ; 02044790 000050e3
	mov      r2, #1                   ; 02044794 0120a0e3
	moveq    r2, #0                   ; 02044798 0020a003
	mov      r0, r8                   ; 0204479C 0800a0e1
	mov      r1, #4                   ; 020447A0 0410a0e3
	bl       Sub_0203B9A8             ; 020447A4 7fdcffeb
.loc_020447A8:
	add      sp, sp, #0x10            ; 020447A8 10d08de2
	mov      r0, #1                   ; 020447AC 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020447B0 f081bde8
.loc_020447B4:
	mov      r0, #0                   ; 020447B4 0000a0e3
	add      sp, sp, #0x10            ; 020447B8 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020447BC f081bde8
	; ptr to string "\error\"
	.word    0x0214DFC0          ; 020447C0
	; ptr to string "\err\"
	.word    0x0214DFC8          ; 020447C4
	; ptr to string "\errmsg\"
	.word    0x0214DFD0          ; 020447C8
	; ptr to string "\fatal\"
	.word    0x0214DFDC          ; 020447CC


Sub_020447D0::
; Contains a loop
; arm at 0x020447D0, 0x70 bytes
; calls: Memcpy_0201ECDC, Strlen
; called from 11 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020447D0 f0412de9
	mov      r8, r1                   ; 020447D4 0180a0e1
	ldrsb    r6, [r8]                 ; 020447D8 d060d8e1
	mov      r4, r2                   ; 020447DC 0240a0e1
	mov      r7, r3                   ; 020447E0 0370a0e1
	bl       Memcpy_0201ECDC          ; 020447E4 3c69ffeb
	movs     r5, r0                   ; 020447E8 0050b0e1
	moveq    r0, #0                   ; 020447EC 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 020447F0 f081bd08
	mov      r0, r8                   ; 020447F4 0800a0e1
	bl       Strlen                   ; 020447F8 7e68ffeb
	add      r1, r5, r0               ; 020447FC 001085e0
	mov      r3, #0                   ; 02044800 0030a0e3
	sub      r0, r7, #1               ; 02044804 010047e2
	b        .loc_02044814            ; 02044808 010000ea
.loc_0204480C:
	strb     r2, [r4, r3]             ; 0204480C 0320c4e7
	add      r3, r3, #1               ; 02044810 013083e2
.loc_02044814:
	cmp      r3, r0                   ; 02044814 000053e1
	bge      .loc_02044830            ; 02044818 040000aa
	ldrsb    r2, [r1, r3]             ; 0204481C d32091e1
	cmp      r2, #0                   ; 02044820 000052e3
	beq      .loc_02044830            ; 02044824 0100000a
	cmp      r2, r6                   ; 02044828 060052e1
	bne      .loc_0204480C            ; 0204482C f6ffff1a
.loc_02044830:
	mov      r0, #0                   ; 02044830 0000a0e3
	strb     r0, [r4, r3]             ; 02044834 0300c4e7
	mov      r0, #1                   ; 02044838 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204483C f081bde8


Sub_02044840::
; References strings: "Error connecting\n" | "There was an error checking for a comple" | "Connection rejected\n"
; arm at 0x02044840, 0x114 bytes
; calls: Sub_020354E0, Sub_02035E3C, Sub_02044AC8, Sub_0203B9A8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02044840 70402de9
	sub      sp, sp, #8               ; 02044844 08d04de2
	mov      r4, #0                   ; 02044848 0040a0e3
	mov      r5, r2                   ; 0204484C 0250a0e1
	mov      r6, r0                   ; 02044850 0060a0e1
	mov      r0, r1                   ; 02044854 0100a0e1
	add      r2, sp, #4               ; 02044858 04208de2
	add      r3, sp, #0               ; 0204485C 00308de2
	mov      r1, r4                   ; 02044860 0410a0e1
	str      r4, [sp, #4]             ; 02044864 04408de5
	str      r4, [sp]                 ; 02044868 00408de5
	bl       Sub_020354E0             ; 0204486C 1bc3ffeb
	sub      r1, r4, #1               ; 02044870 011044e2
	cmp      r0, r1                   ; 02044874 010050e1
	bne      .loc_020448C4            ; 02044878 1100001a
	mov      r5, #1                   ; 0204487C 0150a0e3
	; string "Error connecting\n"
	ldr      r3, [pc, #0xbc]          ; 02044880 bc309fe5
	mov      r0, r5                   ; 02044884 0500a0e1
	mov      r1, r4                   ; 02044888 0410a0e1
	mov      r2, r5                   ; 0204488C 0520a0e1
	bl       Sub_02035E3C             ; 02044890 69c5ffeb
	; string "There was an error checking for a completed conn"
	ldr      r2, [pc, #0xac]          ; 02044894 ac209fe5
	mov      r0, r6                   ; 02044898 0600a0e1
	mov      r1, #5                   ; 0204489C 0510a0e3
	bl       Sub_02044AC8             ; 020448A0 880000eb
	mov      r4, #3                   ; 020448A4 0340a0e3
	mov      r0, r6                   ; 020448A8 0600a0e1
	mov      r1, r4                   ; 020448AC 0410a0e1
	mov      r2, r5                   ; 020448B0 0520a0e1
	bl       Sub_0203B9A8             ; 020448B4 3bdcffeb
	add      sp, sp, #8               ; 020448B8 08d08de2
	mov      r0, r4                   ; 020448BC 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020448C0 7080bde8
.loc_020448C4:
	cmp      r0, #0                   ; 020448C4 000050e3
	ble      .loc_02044934            ; 020448C8 190000da
	ldr      r0, [sp]                 ; 020448CC 00009de5
	cmp      r0, #0                   ; 020448D0 000050e3
	beq      .loc_02044900            ; 020448D4 0900000a
	mov      r0, #1                   ; 020448D8 0100a0e3
	; string "Connection rejected\n"
	ldr      r3, [pc, #0x68]          ; 020448DC 68309fe5
	mov      r1, r4                   ; 020448E0 0410a0e1
	mov      r2, r0                   ; 020448E4 0020a0e1
	bl       Sub_02035E3C             ; 020448E8 53c5ffeb
	mov      r1, #4                   ; 020448EC 0410a0e3
	add      sp, sp, #8               ; 020448F0 08d08de2
	mov      r0, r4                   ; 020448F4 0400a0e1
	str      r1, [r5]                 ; 020448F8 001085e5
	pop      {r4, r5, r6, pc}         ; 020448FC 7080bde8
.loc_02044900:
	ldr      r0, [sp, #4]             ; 02044900 04009de5
	cmp      r0, #0                   ; 02044904 000050e3
	beq      .loc_02044934            ; 02044908 0900000a
	; string "Connection accepted\n"
	ldr      r3, [pc, #0x3c]          ; 0204490C 3c309fe5
	mov      r1, r4                   ; 02044910 0410a0e1
	mov      r0, #1                   ; 02044914 0100a0e3
	mov      r2, #8                   ; 02044918 0820a0e3
	bl       Sub_02035E3C             ; 0204491C 46c5ffeb
	mov      r1, #3                   ; 02044920 0310a0e3
	add      sp, sp, #8               ; 02044924 08d08de2
	mov      r0, r4                   ; 02044928 0400a0e1
	str      r1, [r5]                 ; 0204492C 001085e5
	pop      {r4, r5, r6, pc}         ; 02044930 7080bde8
.loc_02044934:
	mov      r0, #0                   ; 02044934 0000a0e3
	str      r0, [r5]                 ; 02044938 000085e5
	add      sp, sp, #8               ; 0204493C 08d08de2
	pop      {r4, r5, r6, pc}         ; 02044940 7080bde8
	; ptr to string "Error connecting\n"
	.word    0x0214DFE4          ; 02044944
	; ptr to string "There was an error checking for a completed conn"
	.word    0x0214DFF8          ; 02044948
	; ptr to string "Connection rejected\n"
	.word    0x0214E030          ; 0204494C
	; ptr to string "Connection accepted\n"
	.word    0x0214E048          ; 02044950


Sub_02044954::
; References strings: "Parse Error."
; Contains a loop
; arm at 0x02044954, 0x174 bytes
; calls: Sub_02044AC8, Sub_0203B9A8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02044954 70402de9
	ldr      r6, [r2]                 ; 02044958 006092e5
	mov      r4, r0                   ; 0204495C 0040a0e1
	ldrsb    r5, [r1, r6]             ; 02044960 d65091e1
	add      lr, r1, r6               ; 02044964 06e081e0
	ldr      ip, [sp, #0x10]          ; 02044968 10c09de5
	cmp      r5, #0x5c                ; 0204496C 5c0055e3
	beq      .loc_020449A0            ; 02044970 0a00000a
	mov      r6, #1                   ; 02044974 0160a0e3
	; string "Parse Error."
	ldr      r2, [pc, #0x140]         ; 02044978 40219fe5
	mov      r1, r6                   ; 0204497C 0610a0e1
	bl       Sub_02044AC8             ; 02044980 500000eb
	mov      r5, #3                   ; 02044984 0350a0e3
	mov      r0, r4                   ; 02044988 0400a0e1
	mov      r1, r5                   ; 0204498C 0510a0e1
	mov      r2, r6                   ; 02044990 0620a0e1
	bl       Sub_0203B9A8             ; 02044994 03dcffeb
	mov      r0, r5                   ; 02044998 0500a0e1
	pop      {r4, r5, r6, pc}         ; 0204499C 7080bde8
.loc_020449A0:
	ldrsb    r5, [lr, #1]             ; 020449A0 d150dee1
	add      r1, lr, #2               ; 020449A4 02108ee2
	mov      r6, #0                   ; 020449A8 0060a0e3
	cmp      r5, #0x5c                ; 020449AC 5c0055e3
	beq      .loc_02044A3C            ; 020449B0 2100000a
	ldr      r0, [pc, #0x108]         ; 020449B4 08019fe5
.loc_020449B8:
	cmp      r5, #0                   ; 020449B8 000055e3
	bne      .loc_020449F0            ; 020449BC 0b00001a
	mov      r6, #1                   ; 020449C0 0160a0e3
	; string "Parse Error."
	ldr      r2, [pc, #0xf4]          ; 020449C4 f4209fe5
	mov      r0, r4                   ; 020449C8 0400a0e1
	mov      r1, r6                   ; 020449CC 0610a0e1
	bl       Sub_02044AC8             ; 020449D0 3c0000eb
	mov      r5, #3                   ; 020449D4 0350a0e3
	mov      r0, r4                   ; 020449D8 0400a0e1
	mov      r1, r5                   ; 020449DC 0510a0e1
	mov      r2, r6                   ; 020449E0 0620a0e1
	bl       Sub_0203B9A8             ; 020449E4 efdbffeb
	mov      r0, r5                   ; 020449E8 0500a0e1
	pop      {r4, r5, r6, pc}         ; 020449EC 7080bde8
.loc_020449F0:
	cmp      r6, r0                   ; 020449F0 000056e1
	bne      .loc_02044A28            ; 020449F4 0b00001a
	mov      r6, #1                   ; 020449F8 0160a0e3
	; string "Parse Error."
	ldr      r2, [pc, #0xbc]          ; 020449FC bc209fe5
	mov      r0, r4                   ; 02044A00 0400a0e1
	mov      r1, r6                   ; 02044A04 0610a0e1
	bl       Sub_02044AC8             ; 02044A08 2e0000eb
	mov      r5, #3                   ; 02044A0C 0350a0e3
	mov      r0, r4                   ; 02044A10 0400a0e1
	mov      r1, r5                   ; 02044A14 0510a0e1
	mov      r2, r6                   ; 02044A18 0620a0e1
	bl       Sub_0203B9A8             ; 02044A1C e1dbffeb
	mov      r0, r5                   ; 02044A20 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02044A24 7080bde8
.loc_02044A28:
	strb     r5, [r3], #1             ; 02044A28 0150c3e4
	ldrsb    r5, [r1], #1             ; 02044A2C d150d1e0
	add      r6, r6, #1               ; 02044A30 016086e2
	cmp      r5, #0x5c                ; 02044A34 5c0055e3
	bne      .loc_020449B8            ; 02044A38 deffff1a
.loc_02044A3C:
	mov      r5, #0                   ; 02044A3C 0050a0e3
	strb     r5, [r3]                 ; 02044A40 0050c3e5
	ldr      r0, [pc, #0x78]          ; 02044A44 78009fe5
	b        .loc_02044A8C            ; 02044A48 0f0000ea
.loc_02044A4C:
	cmp      r5, r0                   ; 02044A4C 000055e1
	bne      .loc_02044A84            ; 02044A50 0b00001a
	mov      r6, #1                   ; 02044A54 0160a0e3
	; string "Parse Error."
	ldr      r2, [pc, #0x60]          ; 02044A58 60209fe5
	mov      r0, r4                   ; 02044A5C 0400a0e1
	mov      r1, r6                   ; 02044A60 0610a0e1
	bl       Sub_02044AC8             ; 02044A64 170000eb
	mov      r5, #3                   ; 02044A68 0350a0e3
	mov      r0, r4                   ; 02044A6C 0400a0e1
	mov      r1, r5                   ; 02044A70 0510a0e1
	mov      r2, r6                   ; 02044A74 0620a0e1
	bl       Sub_0203B9A8             ; 02044A78 cadbffeb
	mov      r0, r5                   ; 02044A7C 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02044A80 7080bde8
.loc_02044A84:
	strb     r3, [ip], #1             ; 02044A84 0130cce4
	add      r5, r5, #1               ; 02044A88 015085e2
.loc_02044A8C:
	ldrsb    r3, [r1], #1             ; 02044A8C d130d1e0
	cmp      r3, #0x5c                ; 02044A90 5c0053e3
	beq      .loc_02044AA0            ; 02044A94 0100000a
	cmp      r3, #0                   ; 02044A98 000053e3
	bne      .loc_02044A4C            ; 02044A9C eaffff1a
.loc_02044AA0:
	mov      r0, #0                   ; 02044AA0 0000a0e3
	strb     r0, [ip]                 ; 02044AA4 0000cce5
	sub      r1, r1, lr               ; 02044AA8 0e1041e0
	ldr      r3, [r2]                 ; 02044AAC 003092e5
	sub      r1, r1, #1               ; 02044AB0 011041e2
	add      r1, r3, r1               ; 02044AB4 011083e0
	str      r1, [r2]                 ; 02044AB8 001082e5
	pop      {r4, r5, r6, pc}         ; 02044ABC 7080bde8
	; ptr to string "Parse Error."
	.word    0x0214E060          ; 02044AC0
	.word    0x000001FF          ; 02044AC4


Sub_02044AC8::
; General logic (not yet identified)
; arm at 0x02044AC8, 0x24 bytes
; calls: Sub_020446D4
; called from 18 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02044AC8 38402de9
	ldr      r4, [r0]                 ; 02044ACC 004090e5
	mov      r5, r1                   ; 02044AD0 0150a0e1
	mov      r1, r2                   ; 02044AD4 0210a0e1
	mov      r0, r4                   ; 02044AD8 0400a0e1
	mov      r2, #0x100               ; 02044ADC 012ca0e3
	bl       Sub_020446D4             ; 02044AE0 fbfeffeb
	str      r5, [r4, #0x5b8]         ; 02044AE4 b85584e5
	pop      {r3, r4, r5, pc}         ; 02044AE8 3880bde8


Sub_02044AEC::
; Leaf function (calls nothing)
; arm at 0x02044AEC, 0x14 bytes
; called from 50 known site(s)
	.arm
	ldr      r0, [r0]                 ; 02044AEC 000090e5
	; func pointer
	ldr      ip, [pc, #4]             ; 02044AF0 04c09fe5
	mov      r2, #0x100               ; 02044AF4 012ca0e3
	bx       ip                       ; 02044AF8 1cff2fe1
	; func pointer -> Sub_020446D4
	.word    0x020446D4          ; 02044AFC


Sub_02044B00::
; Contains a loop
; arm at 0x02044B00, 0x88 bytes
; calls: Strlen, Sub_02035948, Sub_02035964, Sub_02035C48
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02044B00 f0472de9
	sub      sp, sp, #0x20            ; 02044B04 20d04de2
	mov      sl, r0                   ; 02044B08 00a0a0e1
	mov      sb, r1                   ; 02044B0C 0190a0e1
	bl       Strlen                   ; 02044B10 b867ffeb
	mov      r8, r0                   ; 02044B14 0080a0e1
	ldr      r0, [pc, #0x64]          ; 02044B18 64009fe5
	bl       Sub_02035948             ; 02044B1C 89c3ffeb
	cmp      r8, #0                   ; 02044B20 000058e3
	mov      r7, #0                   ; 02044B24 0070a0e3
	bls      .loc_02044B60            ; 02044B28 0c00009a
	mov      r6, r7                   ; 02044B2C 0760a0e1
	mov      r5, #0xff                ; 02044B30 ff50a0e3
	add      r4, sp, #0               ; 02044B34 00408de2
.loc_02044B38:
	mov      r0, r6                   ; 02044B38 0600a0e1
	mov      r1, r5                   ; 02044B3C 0510a0e1
	bl       Sub_02035964             ; 02044B40 87c3ffeb
	ldrsb    r1, [sl, r7]             ; 02044B44 d7109ae1
	lsl      r0, r0, #0x18            ; 02044B48 000ca0e1
	eor      r0, r1, r0, asr #24      ; 02044B4C 400c21e0
	strb     r0, [r4, r7]             ; 02044B50 0700c4e7
	add      r7, r7, #1               ; 02044B54 017087e2
	cmp      r7, r8                   ; 02044B58 080057e1
	blo      .loc_02044B38            ; 02044B5C f5ffff3a
.loc_02044B60:
	add      r0, sp, #0               ; 02044B60 00008de2
	mov      r4, #0                   ; 02044B64 0040a0e3
	mov      r1, sb                   ; 02044B68 0910a0e1
	mov      r2, r8                   ; 02044B6C 0820a0e1
	mov      r3, #1                   ; 02044B70 0130a0e3
	strb     r4, [r0, r7]             ; 02044B74 0740c0e7
	bl       Sub_02035C48             ; 02044B78 32c4ffeb
	add      sp, sp, #0x20            ; 02044B7C 20d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02044B80 f087bde8
	.word    0x79707367          ; 02044B84


Sub_02044B88::
; General logic (not yet identified)
; arm at 0x02044B88, 0x78 bytes
; calls: Sub_02035838, Sub_02044FF4, Sub_0203413C, Sub_02045088, Sub_02045068
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02044B88 f8412de9
	sub      sp, sp, #0x14            ; 02044B8C 14d04de2
	movs     r8, r0                   ; 02044B90 0080b0e1
	ldreq    r0, [pc, #0x60]          ; 02044B94 60009f05
	mov      r7, r1                   ; 02044B98 0170a0e1
	ldreq    r8, [r0]                 ; 02044B9C 00809005
	mov      r0, r7                   ; 02044BA0 0700a0e1
	mov      r6, r2                   ; 02044BA4 0260a0e1
	mov      r5, r3                   ; 02044BA8 0350a0e1
	bl       Sub_02035838             ; 02044BAC 21c3ffeb
	mov      r3, #0                   ; 02044BB0 0030a0e3
	mov      r2, #1                   ; 02044BB4 0120a0e3
	add      r4, sp, #0               ; 02044BB8 00408de2
	str      r0, [sp]                 ; 02044BBC 00008de5
	mov      r0, r4                   ; 02044BC0 0400a0e1
	mov      r1, r5                   ; 02044BC4 0510a0e1
	str      r6, [sp, #4]             ; 02044BC8 04608de5
	str      r3, [sp, #0xc]           ; 02044BCC 0c308de5
	str      r2, [sp, #8]             ; 02044BD0 08208de5
	bl       Sub_02044FF4             ; 02044BD4 060100eb
	ldr      r0, [r8]                 ; 02044BD8 000098e5
	mov      r1, r4                   ; 02044BDC 0410a0e1
	bl       Sub_0203413C             ; 02044BE0 55bdffeb
	mov      r0, r8                   ; 02044BE4 0800a0e1
	mov      r1, r7                   ; 02044BE8 0710a0e1
	bl       Sub_02045088             ; 02044BEC 250100eb
	bl       Sub_02045068             ; 02044BF0 1c0100eb
	add      sp, sp, #0x14            ; 02044BF4 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02044BF8 f881bde8
	.word    0x0216440C          ; 02044BFC


Sub_02044C00::
; General logic (not yet identified)
; arm at 0x02044C00, 0x2C bytes
; calls: Sub_02045088, Sub_02044FF4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02044C00 10402de9
	mov      r4, r2                   ; 02044C04 0240a0e1
	bl       Sub_02045088             ; 02044C08 1e0100eb
	cmp      r0, #0                   ; 02044C0C 000050e3
	moveq    r0, #0                   ; 02044C10 0000a003
	popeq    {r4, pc}                 ; 02044C14 1080bd08
	mov      r2, #0                   ; 02044C18 0020a0e3
	mov      r1, r4                   ; 02044C1C 0410a0e1
	str      r2, [r0, #8]             ; 02044C20 082080e5
	bl       Sub_02044FF4             ; 02044C24 f20000eb
	pop      {r4, pc}                 ; 02044C28 1080bde8


Sub_02044C2C::
; General logic (not yet identified)
; arm at 0x02044C2C, 0x94 bytes
; calls: Sub_02045088, Sub_02045068, Sub_02044F90, Sub_02044FF4, Sub_02022B90, Sub_02044FA8, Sub_02044E48
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02044C2C f8402de9
	mov      r7, r0                   ; 02044C30 0070a0e1
	mov      r6, r1                   ; 02044C34 0160a0e1
	mov      r5, r2                   ; 02044C38 0250a0e1
	bl       Sub_02045088             ; 02044C3C 110100eb
	movs     r4, r0                   ; 02044C40 0040b0e1
	moveq    r0, #0                   ; 02044C44 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02044C48 f880bd08
	ldr      r1, [r4, #4]             ; 02044C4C 041094e5
	cmp      r1, #0                   ; 02044C50 000051e3
	bne      .loc_02044C7C            ; 02044C54 0800001a
	bl       Sub_02045068             ; 02044C58 020100eb
	ldr      r1, [r5]                 ; 02044C5C 001095e5
	ldr      r0, [r0]                 ; 02044C60 000090e5
	add      r0, r1, r0               ; 02044C64 000081e0
	bl       Sub_02044F90             ; 02044C68 c80000eb
	mov      r1, r0                   ; 02044C6C 0010a0e1
	mov      r0, r4                   ; 02044C70 0400a0e1
	bl       Sub_02044FF4             ; 02044C74 de0000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02044C78 f880bde8
.loc_02044C7C:
	cmp      r1, #1                   ; 02044C7C 010051e3
	bne      .loc_02044CAC            ; 02044C80 0900001a
	bl       Sub_02045068             ; 02044C84 f70000eb
	mov      r3, r0                   ; 02044C88 0030a0e1
	ldm      r5, {r0, r1}             ; 02044C8C 030095e8
	ldm      r3, {r2, r3}             ; 02044C90 0c0093e8
	bl       Sub_02022B90             ; 02044C94 bd77ffeb
	bl       Sub_02044FA8             ; 02044C98 c20000eb
	mov      r1, r0                   ; 02044C9C 0010a0e1
	mov      r0, r4                   ; 02044CA0 0400a0e1
	bl       Sub_02044FF4             ; 02044CA4 d20000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02044CA8 f880bde8
.loc_02044CAC:
	mov      r0, r7                   ; 02044CAC 0700a0e1
	mov      r1, r6                   ; 02044CB0 0610a0e1
	mov      r2, r5                   ; 02044CB4 0520a0e1
	bl       Sub_02044E48             ; 02044CB8 620000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02044CBC f880bde8


Sub_02044CC0::
; General logic (not yet identified)
; arm at 0x02044CC0, 0x84 bytes
; calls: Sub_02045088, Sub_02045068, Sub_02044F90, Sub_02044FF4, Sub_02022EC0, Sub_02044FA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02044CC0 38402de9
	mov      r5, r2                   ; 02044CC4 0250a0e1
	bl       Sub_02045088             ; 02044CC8 ee0000eb
	movs     r4, r0                   ; 02044CCC 0040b0e1
	moveq    r0, #0                   ; 02044CD0 0000a003
	popeq    {r3, r4, r5, pc}         ; 02044CD4 3880bd08
	ldr      r1, [r4, #4]             ; 02044CD8 041094e5
	cmp      r1, #0                   ; 02044CDC 000051e3
	bne      .loc_02044D08            ; 02044CE0 0800001a
	bl       Sub_02045068             ; 02044CE4 df0000eb
	ldr      r1, [r0]                 ; 02044CE8 001090e5
	ldr      r0, [r5]                 ; 02044CEC 000095e5
	sub      r0, r1, r0               ; 02044CF0 000041e0
	bl       Sub_02044F90             ; 02044CF4 a50000eb
	mov      r1, r0                   ; 02044CF8 0010a0e1
	mov      r0, r4                   ; 02044CFC 0400a0e1
	bl       Sub_02044FF4             ; 02044D00 bb0000eb
	pop      {r3, r4, r5, pc}         ; 02044D04 3880bde8
.loc_02044D08:
	cmp      r1, #1                   ; 02044D08 010051e3
	bne      .loc_02044D3C            ; 02044D0C 0a00001a
	bl       Sub_02045068             ; 02044D10 d40000eb
	ldr      ip, [r0]                 ; 02044D14 00c090e5
	ldr      r1, [r0, #4]             ; 02044D18 041090e5
	mov      r0, ip                   ; 02044D1C 0c00a0e1
	ldm      r5, {r2, r3}             ; 02044D20 0c0095e8
	bl       Sub_02022EC0             ; 02044D24 6578ffeb
	bl       Sub_02044FA8             ; 02044D28 9e0000eb
	mov      r1, r0                   ; 02044D2C 0010a0e1
	mov      r0, r4                   ; 02044D30 0400a0e1
	bl       Sub_02044FF4             ; 02044D34 ae0000eb
	pop      {r3, r4, r5, pc}         ; 02044D38 3880bde8
.loc_02044D3C:
	bl       Sub_02045068             ; 02044D3C c90000eb
	pop      {r3, r4, r5, pc}         ; 02044D40 3880bde8


Sub_02044D44::
; Uses multiply instructions
; arm at 0x02044D44, 0x80 bytes
; calls: Sub_02045088, Sub_02045068, Sub_02044F90, Sub_02044FF4, Sub_02023274, Sub_02044FA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02044D44 38402de9
	mov      r5, r2                   ; 02044D48 0250a0e1
	bl       Sub_02045088             ; 02044D4C cd0000eb
	movs     r4, r0                   ; 02044D50 0040b0e1
	moveq    r0, #0                   ; 02044D54 0000a003
	popeq    {r3, r4, r5, pc}         ; 02044D58 3880bd08
	ldr      r1, [r4, #4]             ; 02044D5C 041094e5
	cmp      r1, #0                   ; 02044D60 000051e3
	bne      .loc_02044D8C            ; 02044D64 0800001a
	bl       Sub_02045068             ; 02044D68 be0000eb
	ldr      r1, [r5]                 ; 02044D6C 001095e5
	ldr      r0, [r0]                 ; 02044D70 000090e5
	mul      r0, r1, r0               ; 02044D74 910000e0
	bl       Sub_02044F90             ; 02044D78 840000eb
	mov      r1, r0                   ; 02044D7C 0010a0e1
	mov      r0, r4                   ; 02044D80 0400a0e1
	bl       Sub_02044FF4             ; 02044D84 9a0000eb
	pop      {r3, r4, r5, pc}         ; 02044D88 3880bde8
.loc_02044D8C:
	cmp      r1, #1                   ; 02044D8C 010051e3
	bne      .loc_02044DBC            ; 02044D90 0900001a
	bl       Sub_02045068             ; 02044D94 b30000eb
	mov      r3, r0                   ; 02044D98 0030a0e1
	ldm      r5, {r0, r1}             ; 02044D9C 030095e8
	ldm      r3, {r2, r3}             ; 02044DA0 0c0093e8
	bl       Sub_02023274             ; 02044DA4 3279ffeb
	bl       Sub_02044FA8             ; 02044DA8 7e0000eb
	mov      r1, r0                   ; 02044DAC 0010a0e1
	mov      r0, r4                   ; 02044DB0 0400a0e1
	bl       Sub_02044FF4             ; 02044DB4 8e0000eb
	pop      {r3, r4, r5, pc}         ; 02044DB8 3880bde8
.loc_02044DBC:
	bl       Sub_02045068             ; 02044DBC a90000eb
	pop      {r3, r4, r5, pc}         ; 02044DC0 3880bde8


Sub_02044DC4::
; General logic (not yet identified)
; arm at 0x02044DC4, 0x84 bytes
; calls: Sub_02045088, Sub_02045068, MathSdivSoft, Sub_02044F90, Sub_02044FF4, Sub_0202513C, Sub_02044FA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02044DC4 38402de9
	mov      r5, r2                   ; 02044DC8 0250a0e1
	bl       Sub_02045088             ; 02044DCC ad0000eb
	movs     r4, r0                   ; 02044DD0 0040b0e1
	moveq    r0, #0                   ; 02044DD4 0000a003
	popeq    {r3, r4, r5, pc}         ; 02044DD8 3880bd08
	ldr      r1, [r4, #4]             ; 02044DDC 041094e5
	cmp      r1, #0                   ; 02044DE0 000051e3
	bne      .loc_02044E0C            ; 02044DE4 0800001a
	bl       Sub_02045068             ; 02044DE8 9e0000eb
	ldr      r0, [r0]                 ; 02044DEC 000090e5
	ldr      r1, [r5]                 ; 02044DF0 001095e5
	bl       MathSdivSoft             ; 02044DF4 5b7cffeb
	bl       Sub_02044F90             ; 02044DF8 640000eb
	mov      r1, r0                   ; 02044DFC 0010a0e1
	mov      r0, r4                   ; 02044E00 0400a0e1
	bl       Sub_02044FF4             ; 02044E04 7a0000eb
	pop      {r3, r4, r5, pc}         ; 02044E08 3880bde8
.loc_02044E0C:
	cmp      r1, #1                   ; 02044E0C 010051e3
	bne      .loc_02044E40            ; 02044E10 0a00001a
	bl       Sub_02045068             ; 02044E14 930000eb
	ldr      ip, [r0]                 ; 02044E18 00c090e5
	ldr      r1, [r0, #4]             ; 02044E1C 041090e5
	mov      r0, ip                   ; 02044E20 0c00a0e1
	ldm      r5, {r2, r3}             ; 02044E24 0c0095e8
	bl       Sub_0202513C             ; 02044E28 c380ffeb
	bl       Sub_02044FA8             ; 02044E2C 5d0000eb
	mov      r1, r0                   ; 02044E30 0010a0e1
	mov      r0, r4                   ; 02044E34 0400a0e1
	bl       Sub_02044FF4             ; 02044E38 6d0000eb
	pop      {r3, r4, r5, pc}         ; 02044E3C 3880bde8
.loc_02044E40:
	bl       Sub_02045068             ; 02044E40 880000eb
	pop      {r3, r4, r5, pc}         ; 02044E44 3880bde8


Sub_02044E48::
; General logic (not yet identified)
; arm at 0x02044E48, 0x74 bytes
; calls: Sub_02045088, Sub_02045068, Strlen, Sub_02035FB4, Sub_0201EA14, Memcpy_0201EB2C, Sub_02044FF4, Sub_02035FE4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02044E48 f8402de9
	mov      r7, r2                   ; 02044E4C 0270a0e1
	bl       Sub_02045088             ; 02044E50 8c0000eb
	movs     r6, r0                   ; 02044E54 0060b0e1
	moveq    r0, #0                   ; 02044E58 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02044E5C f880bd08
	bl       Sub_02045068             ; 02044E60 800000eb
	mov      r5, r0                   ; 02044E64 0050a0e1
	bl       Strlen                   ; 02044E68 e266ffeb
	mov      r4, r0                   ; 02044E6C 0040a0e1
	mov      r0, r7                   ; 02044E70 0700a0e1
	bl       Strlen                   ; 02044E74 df66ffeb
	add      r0, r4, r0               ; 02044E78 000084e0
	add      r0, r0, #1               ; 02044E7C 010080e2
	bl       Sub_02035FB4             ; 02044E80 4bc4ffeb
	mov      r4, r0                   ; 02044E84 0040a0e1
	mov      r1, r5                   ; 02044E88 0510a0e1
	bl       Sub_0201EA14             ; 02044E8C e066ffeb
	mov      r0, r4                   ; 02044E90 0400a0e1
	mov      r1, r7                   ; 02044E94 0710a0e1
	bl       Memcpy_0201EB2C          ; 02044E98 2367ffeb
	mov      r0, r6                   ; 02044E9C 0600a0e1
	mov      r1, r4                   ; 02044EA0 0410a0e1
	bl       Sub_02044FF4             ; 02044EA4 520000eb
	mov      r0, r4                   ; 02044EA8 0400a0e1
	bl       Sub_02035FE4             ; 02044EAC 4cc4ffeb
	mov      r0, r6                   ; 02044EB0 0600a0e1
	bl       Sub_02045068             ; 02044EB4 6b0000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02044EB8 f880bde8


Sub_02044EBC::
; Uses multiply instructions
; arm at 0x02044EBC, 0xD4 bytes
; calls: Sub_02045088, Sub_02045068, MathSdivSoft, Sub_02044F90, Sub_02044FF4, Sub_020236DC, Sub_02023274, Sub_02022B90 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02044EBC f8402de9
	mov      r7, r2                   ; 02044EC0 0270a0e1
	bl       Sub_02045088             ; 02044EC4 6f0000eb
	movs     r4, r0                   ; 02044EC8 0040b0e1
	moveq    r0, #0                   ; 02044ECC 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02044ED0 f880bd08
	ldr      r1, [r4, #4]             ; 02044ED4 041094e5
	cmp      r1, #0                   ; 02044ED8 000051e3
	bne      .loc_02044F14            ; 02044EDC 0c00001a
	bl       Sub_02045068             ; 02044EE0 600000eb
	ldr      r1, [r4, #8]             ; 02044EE4 081094e5
	add      r1, r1, #1               ; 02044EE8 011081e2
	str      r1, [r4, #8]             ; 02044EEC 081084e5
	ldr      r2, [r7]                 ; 02044EF0 002097e5
	ldr      r0, [r0]                 ; 02044EF4 000090e5
	mla      r0, r1, r0, r2           ; 02044EF8 912020e0
	bl       MathSdivSoft             ; 02044EFC 197cffeb
	bl       Sub_02044F90             ; 02044F00 220000eb
	mov      r1, r0                   ; 02044F04 0010a0e1
	mov      r0, r4                   ; 02044F08 0400a0e1
	bl       Sub_02044FF4             ; 02044F0C 380000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02044F10 f880bde8
.loc_02044F14:
	cmp      r1, #1                   ; 02044F14 010051e3
	bne      .loc_02044F88            ; 02044F18 1a00001a
	bl       Sub_02045068             ; 02044F1C 510000eb
	ldr      r1, [r4, #8]             ; 02044F20 081094e5
	mov      r5, r0                   ; 02044F24 0050a0e1
	add      r6, r1, #1               ; 02044F28 016081e2
	mov      r0, r6                   ; 02044F2C 0600a0e1
	str      r6, [r4, #8]             ; 02044F30 086084e5
	bl       Sub_020236DC             ; 02044F34 e879ffeb
	ldm      r5, {r2, r3}             ; 02044F38 0c0095e8
	bl       Sub_02023274             ; 02044F3C cc78ffeb
	mov      r2, r0                   ; 02044F40 0020a0e1
	mov      r3, r1                   ; 02044F44 0130a0e1
	ldm      r7, {r0, r1}             ; 02044F48 030097e8
	bl       Sub_02022B90             ; 02044F4C 0f77ffeb
	mov      r5, r0                   ; 02044F50 0050a0e1
	mov      r0, r6                   ; 02044F54 0600a0e1
	mov      r6, r1                   ; 02044F58 0160a0e1
	bl       Sub_020236DC             ; 02044F5C de79ffeb
	mov      r2, r0                   ; 02044F60 0020a0e1
	mov      r3, r1                   ; 02044F64 0130a0e1
	mov      r0, r5                   ; 02044F68 0500a0e1
	mov      r1, r6                   ; 02044F6C 0610a0e1
	bl       Sub_0202513C             ; 02044F70 7180ffeb
	bl       Sub_02044FA8             ; 02044F74 0b0000eb
	mov      r1, r0                   ; 02044F78 0010a0e1
	mov      r0, r4                   ; 02044F7C 0400a0e1
	bl       Sub_02044FF4             ; 02044F80 1b0000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02044F84 f880bde8
.loc_02044F88:
	bl       Sub_02045068             ; 02044F88 360000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02044F8C f880bde8


Sub_02044F90::
; Leaf function (calls nothing)
; arm at 0x02044F90, 0x18 bytes
; called from 5 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02044F90 08109fe5
	str      r0, [r1, #4]             ; 02044F94 040081e5
	ldr      r0, [pc, #4]             ; 02044F98 04009fe5
	bx       lr                       ; 02044F9C 1eff2fe1
	.word    0x0216440C          ; 02044FA0
	.word    0x02164410          ; 02044FA4


Sub_02044FA8::
; Leaf function (calls nothing)
; arm at 0x02044FA8, 0x1C bytes
; called from 5 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 02044FA8 0c209fe5
	str      r0, [r2, #8]             ; 02044FAC 080082e5
	ldr      r0, [pc, #8]             ; 02044FB0 08009fe5
	str      r1, [r2, #0xc]           ; 02044FB4 0c1082e5
	bx       lr                       ; 02044FB8 1eff2fe1
	.word    0x0216440C          ; 02044FBC
	.word    0x02164414          ; 02044FC0


Memcpy_02044FC4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02044FC4, 0x30 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldrsb    r3, [r0]                 ; 02044FC4 d030d0e1
	mov      r2, r0                   ; 02044FC8 0020a0e1
	cmp      r3, #0                   ; 02044FCC 000053e3
	beq      .loc_02044FEC            ; 02044FD0 0500000a
	mov      r1, #0x2f                ; 02044FD4 2f10a0e3
.loc_02044FD8:
	cmp      r3, #0x5c                ; 02044FD8 5c0053e3
	strbeq   r1, [r0]                 ; 02044FDC 0010c005
	ldrsb    r3, [r0, #1]!            ; 02044FE0 d130f0e1
	cmp      r3, #0                   ; 02044FE4 000053e3
	bne      .loc_02044FD8            ; 02044FE8 faffff1a
.loc_02044FEC:
	mov      r0, r2                   ; 02044FEC 0200a0e1
	bx       lr                       ; 02044FF0 1eff2fe1


Sub_02044FF4::
; General logic (not yet identified)
; arm at 0x02044FF4, 0x74 bytes
; calls: Sub_02035FE4, Sub_02035838, Memcpy_02044FC4, Sub_02045068
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02044FF4 38402de9
	mov      r5, r0                   ; 02044FF8 0050a0e1
	ldr      r0, [r5, #4]             ; 02044FFC 040095e5
	mov      r4, r1                   ; 02045000 0140a0e1
	cmp      r0, #0                   ; 02045004 000050e3
	ldreq    r0, [r4]                 ; 02045008 00009405
	streq    r0, [r5, #0xc]           ; 0204500C 0c008505
	beq      .loc_0204505C            ; 02045010 1100000a
	cmp      r0, #1                   ; 02045014 010050e3
	ldmeq    r4, {r0, r1}             ; 02045018 03009408
	streq    r0, [r5, #0xc]           ; 0204501C 0c008505
	streq    r1, [r5, #0x10]          ; 02045020 10108505
	beq      .loc_0204505C            ; 02045024 0c00000a
	cmp      r0, #2                   ; 02045028 020050e3
	bne      .loc_0204505C            ; 0204502C 0a00001a
	ldr      r0, [r5, #0xc]           ; 02045030 0c0095e5
	cmp      r0, #0                   ; 02045034 000050e3
	beq      .loc_02045040            ; 02045038 0000000a
	bl       Sub_02035FE4             ; 0204503C e8c3ffeb
.loc_02045040:
	cmp      r4, #0                   ; 02045040 000054e3
	moveq    r0, #0                   ; 02045044 0000a003
	beq      .loc_02045058            ; 02045048 0200000a
	mov      r0, r4                   ; 0204504C 0400a0e1
	bl       Sub_02035838             ; 02045050 f8c1ffeb
	bl       Memcpy_02044FC4          ; 02045054 daffffeb
.loc_02045058:
	str      r0, [r5, #0xc]           ; 02045058 0c0085e5
.loc_0204505C:
	mov      r0, r5                   ; 0204505C 0500a0e1
	bl       Sub_02045068             ; 02045060 000000eb
	pop      {r3, r4, r5, pc}         ; 02045064 3880bde8


Sub_02045068::
; Leaf function (calls nothing)
; arm at 0x02045068, 0x20 bytes
; called from 8 known site(s)
	.arm
	cmp      r0, #0                   ; 02045068 000050e3
	moveq    r0, #0                   ; 0204506C 0000a003
	bxeq     lr                       ; 02045070 1eff2f01
	ldr      r1, [r0, #4]             ; 02045074 041090e5
	cmp      r1, #2                   ; 02045078 020051e3
	ldreq    r0, [r0, #0xc]           ; 0204507C 0c009005
	addne    r0, r0, #0xc             ; 02045080 0c008012
	bx       lr                       ; 02045084 1eff2fe1


Sub_02045088::
; General logic (not yet identified)
; arm at 0x02045088, 0x30 bytes
; calls: Sub_0203421C
; called from 8 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02045088 00402de9
	sub      sp, sp, #0x14            ; 0204508C 14d04de2
	cmp      r0, #0                   ; 02045090 000050e3
	ldreq    r0, [pc, #0x18]          ; 02045094 18009f05
	str      r1, [sp]                 ; 02045098 00108de5
	ldreq    r0, [r0]                 ; 0204509C 00009005
	add      r1, sp, #0               ; 020450A0 00108de2
	ldr      r0, [r0]                 ; 020450A4 000090e5
	bl       Sub_0203421C             ; 020450A8 5bbcffeb
	add      sp, sp, #0x14            ; 020450AC 14d08de2
	ldm      sp!, {pc}                ; 020450B0 0080bde8
	.word    0x0216440C          ; 020450B4


Sub_020450B8::
; General logic (not yet identified)
; arm at 0x020450B8, 0x64 bytes
; calls: Sub_0203532C, Sub_02035318, Sub_020459CC, Sub_02035FE4
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 020450B8 10402de9
	; ptr 0x0214E070
	ldr      r4, [pc, #0x50]          ; 020450BC 50409fe5
	ldr      r0, [r4, #4]             ; 020450C0 040094e5
	cmn      r0, #1                   ; 020450C4 010070e3
	beq      .loc_020450DC            ; 020450C8 0300000a
	mov      r1, #2                   ; 020450CC 0210a0e3
	bl       Sub_0203532C             ; 020450D0 95c0ffeb
	ldr      r0, [r4, #4]             ; 020450D4 040094e5
	bl       Sub_02035318             ; 020450D8 8ec0ffeb
.loc_020450DC:
	; ptr 0x0214E070
	ldr      r0, [pc, #0x30]          ; 020450DC 30009fe5
	mvn      r1, #0                   ; 020450E0 0010e0e3
	str      r1, [r0, #4]             ; 020450E4 041080e5
	bl       Sub_020459CC             ; 020450E8 370200eb
	ldr      r4, [pc, #0x24]          ; 020450EC 24409fe5
	ldr      r0, [r4, #0x28]          ; 020450F0 280094e5
	cmp      r0, #0                   ; 020450F4 000050e3
	popeq    {r4, pc}                 ; 020450F8 1080bd08
	bl       Sub_02035FE4             ; 020450FC b8c3ffeb
	mov      r0, #0                   ; 02045100 0000a0e3
	str      r0, [r4, #0x28]          ; 02045104 280084e5
	str      r0, [r4, #0x18]          ; 02045108 180084e5
	str      r0, [r4, #8]             ; 0204510C 080084e5
	pop      {r4, pc}                 ; 02045110 1080bde8
	.word    0x0214E070          ; 02045114
	.word    0x0216441C          ; 02045118


Sub_0204511C::
; Leaf function (calls nothing)
; arm at 0x0204511C, 0x1C bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214E070
	ldr      r0, [pc, #0x10]          ; 0204511C 10009fe5
	ldr      r0, [r0, #4]             ; 02045120 040090e5
	cmn      r0, #1                   ; 02045124 010070e3
	movne    r0, #1                   ; 02045128 0100a013
	moveq    r0, #0                   ; 0204512C 0000a003
	bx       lr                       ; 02045130 1eff2fe1
	.word    0x0214E070          ; 02045134


Sub_02045138::
; Contains a loop
; arm at 0x02045138, 0x138 bytes
; calls: Thunk_020453A0, Sub_02035FCC, Sub_020353DC, Sub_020450B8, Sub_0204584C, Memcpy_0201C5E0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02045138 f0412de9
	; ptr 0x0214E070
	ldr      r7, [pc, #0x124]         ; 0204513C 24719fe5
	mov      r4, #0                   ; 02045140 0040a0e3
	ldr      r0, [r7, #4]             ; 02045144 040097e5
	cmn      r0, #1                   ; 02045148 010070e3
	moveq    r0, r4                   ; 0204514C 0400a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 02045150 f081bd08
	ldr      r6, [pc, #0x110]         ; 02045154 10619fe5
	ldr      r1, [r6, #0x2c]          ; 02045158 2c1096e5
	cmp      r1, #5                   ; 0204515C 050051e3
	movne    r0, r4                   ; 02045160 0400a011
	popne    {r4, r5, r6, r7, r8, pc} ; 02045164 f081bd18
	bl       Thunk_020453A0           ; 02045168 8c0000eb
	cmp      r0, #0                   ; 0204516C 000050e3
	beq      .loc_02045250            ; 02045170 3600000a
	mov      r5, #0x100               ; 02045174 015ca0e3
.loc_02045178:
	ldr      r1, [r6, #0x18]          ; 02045178 181096e5
	ldr      r0, [r6, #8]             ; 0204517C 080096e5
	sub      r0, r1, r0               ; 02045180 000041e0
	cmp      r0, #0x80                ; 02045184 800050e3
	bge      .loc_020451BC            ; 02045188 0b0000aa
	cmp      r1, #0x100               ; 0204518C 010c51e3
	movlt    r1, r5                   ; 02045190 0510a0b1
	strlt    r5, [r6, #0x18]          ; 02045194 185086b5
	lslge    r1, r1, #1               ; 02045198 8110a0a1
	strge    r1, [r6, #0x18]          ; 0204519C 181086a5
	ldr      r0, [r6, #0x28]          ; 020451A0 280096e5
	add      r1, r1, #1               ; 020451A4 011081e2
	bl       Sub_02035FCC             ; 020451A8 87c3ffeb
	str      r0, [r6, #0x28]          ; 020451AC 280086e5
	cmp      r0, #0                   ; 020451B0 000050e3
	moveq    r0, #0                   ; 020451B4 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 020451B8 f081bd08
.loc_020451BC:
	ldr      r8, [r6, #8]             ; 020451BC 088096e5
	ldr      r1, [r6, #0x28]          ; 020451C0 281096e5
	ldr      r2, [r6, #0x18]          ; 020451C4 182096e5
	ldr      r0, [r7, #4]             ; 020451C8 040097e5
	mov      r3, r4                   ; 020451CC 0430a0e1
	add      r1, r1, r8               ; 020451D0 081081e0
	sub      r2, r2, r8               ; 020451D4 082042e0
	bl       Sub_020353DC             ; 020451D8 7fc0ffeb
	cmp      r0, #0                   ; 020451DC 000050e3
	bgt      .loc_020451F0            ; 020451E0 020000ca
	bl       Sub_020450B8             ; 020451E4 b3ffffeb
	mov      r0, r4                   ; 020451E8 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020451EC f081bde8
.loc_020451F0:
	ldr      r1, [r6, #8]             ; 020451F0 081096e5
	add      r1, r1, r0               ; 020451F4 001081e0
	str      r1, [r6, #8]             ; 020451F8 081086e5
	ldr      r0, [r6, #0x28]          ; 020451FC 280096e5
	strb     r4, [r0, r1]             ; 02045200 0140c0e7
	ldr      r0, [r6, #0x28]          ; 02045204 280096e5
	ldr      r1, [r6, #8]             ; 02045208 081096e5
	bl       Sub_0204584C             ; 0204520C 8e0100eb
	ldr      r1, [r6, #8]             ; 02045210 081096e5
	mov      r8, r0                   ; 02045214 0080a0e1
	cmp      r8, r1                   ; 02045218 010058e1
	streq    r4, [r6, #8]             ; 0204521C 08408605
	beq      .loc_02045240            ; 02045220 0600000a
	ldr      r0, [r6, #0x28]          ; 02045224 280096e5
	sub      r2, r1, r8               ; 02045228 082041e0
	add      r1, r0, r8               ; 0204522C 081080e0
	bl       Memcpy_0201C5E0          ; 02045230 ea5cffeb
	ldr      r0, [r6, #8]             ; 02045234 080096e5
	sub      r0, r0, r8               ; 02045238 080040e0
	str      r0, [r6, #8]             ; 0204523C 080086e5
.loc_02045240:
	ldr      r0, [r7, #4]             ; 02045240 040097e5
	bl       Thunk_020453A0           ; 02045244 550000eb
	cmp      r0, #0                   ; 02045248 000050e3
	bne      .loc_02045178            ; 0204524C c9ffff1a
.loc_02045250:
	; ptr 0x0214E070
	ldr      r0, [pc, #0x10]          ; 02045250 10009fe5
	ldr      r0, [r0, #4]             ; 02045254 040090e5
	cmn      r0, #1                   ; 02045258 010070e3
	moveq    r0, #0                   ; 0204525C 0000a003
	movne    r0, #1                   ; 02045260 0100a013
	pop      {r4, r5, r6, r7, r8, pc} ; 02045264 f081bde8
	.word    0x0214E070          ; 02045268
	.word    0x0216441C          ; 0204526C


Memcpy_02045270::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02045270, 0x48 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02045270 10402de9
	; ptr 0x0214E070
	ldr      r2, [pc, #0x38]          ; 02045274 38209fe5
	cmp      r1, #0                   ; 02045278 000051e3
	ldr      r4, [r2]                 ; 0204527C 004092e5
	mov      lr, #0                   ; 02045280 00e0a0e3
	pople    {r4, pc}                 ; 02045284 1080bdd8
.loc_02045288:
	ldrsb    ip, [r0, lr]             ; 02045288 dec090e1
	ldrsb    r3, [r4]                 ; 0204528C d030d4e1
	eor      r3, ip, r3               ; 02045290 03302ce0
	strb     r3, [r0, lr]             ; 02045294 0e30c0e7
	ldrsb    r3, [r4, #1]!            ; 02045298 d130f4e1
	add      lr, lr, #1               ; 0204529C 01e08ee2
	cmp      r3, #0                   ; 020452A0 000053e3
	ldreq    r4, [r2]                 ; 020452A4 00409205
	cmp      lr, r1                   ; 020452A8 01005ee1
	blt      .loc_02045288            ; 020452AC f5ffffba
	pop      {r4, pc}                 ; 020452B0 1080bde8
	.word    0x0214E070          ; 020452B4


Sub_020452B8::
; Contains a loop
; arm at 0x020452B8, 0xD0 bytes
; calls: Memcpy_0201EB2C, Memcpy_0201ECDC, Strlen
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020452B8 70402de9
	sub      sp, sp, #0x100           ; 020452BC 01dc4de2
	; ptr 0x0211C1A4
	ldr      r6, [pc, #0xb0]          ; 020452C0 b0609fe5
	add      r5, sp, #0               ; 020452C4 00508de2
	mov      r4, r0                   ; 020452C8 0040a0e1
	mov      r3, #0x80                ; 020452CC 8030a0e3
.loc_020452D0:
	ldrb     r0, [r6, #1]             ; 020452D0 0100d6e5
	ldrb     r2, [r6], #2             ; 020452D4 0220d6e4
	subs     r3, r3, #1               ; 020452D8 013053e2
	strb     r0, [r5, #1]             ; 020452DC 0100c5e5
	strb     r2, [r5], #2             ; 020452E0 0220c5e4
	bne      .loc_020452D0            ; 020452E4 f9ffff1a
	ldr      r5, [pc, #0x8c]          ; 020452E8 8c509fe5
	add      r6, sp, #0               ; 020452EC 00608de2
	ldr      r2, [r5, #0x20]          ; 020452F0 202095e5
	mov      r0, r6                   ; 020452F4 0600a0e1
	eor      r2, r2, #1               ; 020452F8 012022e2
	str      r2, [r5, #0x20]          ; 020452FC 202085e5
	bl       Memcpy_0201EB2C          ; 02045300 0966ffeb
	; ptr 0x0214E13C
	ldr      r1, [pc, #0x74]          ; 02045304 74109fe5
	mov      r0, r6                   ; 02045308 0600a0e1
	bl       Memcpy_0201EB2C          ; 0204530C 0666ffeb
	mov      r0, r4                   ; 02045310 0400a0e1
	mov      r1, r6                   ; 02045314 0610a0e1
	bl       Memcpy_0201ECDC          ; 02045318 6f66ffeb
	movs     r4, r0                   ; 0204531C 0040b0e1
	addeq    sp, sp, #0x100           ; 02045320 01dc8d02
	moveq    r0, #0                   ; 02045324 0000a003
	popeq    {r4, r5, r6, pc}         ; 02045328 7080bd08
	mov      r0, r6                   ; 0204532C 0600a0e1
	bl       Strlen                   ; 02045330 b065ffeb
	ldr      r1, [r5, #0x20]          ; 02045334 201095e5
	ldr      r2, [pc, #0x44]          ; 02045338 44209fe5
	add      r3, r4, r0               ; 0204533C 003084e0
	add      r0, r2, r1, lsl #8       ; 02045340 010482e0
	mov      r2, r0                   ; 02045344 0020a0e1
	b        .loc_02045354            ; 02045348 010000ea
.loc_0204534C:
	ldrsb    r1, [r3], #1             ; 0204534C d110d3e0
	strb     r1, [r2], #1             ; 02045350 0110c2e4
.loc_02045354:
	ldrsb    r1, [r3]                 ; 02045354 d010d3e1
	cmp      r1, #0                   ; 02045358 000051e3
	beq      .loc_02045368            ; 0204535C 0100000a
	cmp      r1, #0x5c                ; 02045360 5c0051e3
	bne      .loc_0204534C            ; 02045364 f8ffff1a
.loc_02045368:
	mov      r1, #0                   ; 02045368 0010a0e3
	strb     r1, [r2]                 ; 0204536C 0010c2e5
	add      sp, sp, #0x100           ; 02045370 01dc8de2
	pop      {r4, r5, r6, pc}         ; 02045374 7080bde8
	.word    0x0211C1A4          ; 02045378
	.word    0x0216441C          ; 0204537C
	.word    0x0214E13C          ; 02045380
	.word    0x02164658          ; 02045384


Sub_02045388::
; General logic (not yet identified)
; arm at 0x02045388, 0x18 bytes
; calls: Sub_020452B8
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 02045388 08402de9
	bl       Sub_020452B8             ; 0204538C c9ffffeb
	cmp      r0, #0                   ; 02045390 000050e3
	; ptr 0x0214E138
	ldreq    r0, [pc]                 ; 02045394 00009f05
	pop      {r3, pc}                 ; 02045398 0880bde8
	.word    0x0214E138          ; 0204539C


Thunk_020453A0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020453A0, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020453A0 00c09fe5
	bx       ip                       ; 020453A4 1cff2fe1
	; func pointer -> Sub_0203567C
	.word    0x0203567C          ; 020453A8


Strlen_020453AC::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020453AC, 0x68 bytes, class: strlen
; called from 1 known site(s)
	.arm
	sub      r3, r1, #6               ; 020453AC 063041e2
	mov      r2, r0                   ; 020453B0 0020a0e1
	cmp      r3, #0                   ; 020453B4 000053e3
	ble      .loc_0204540C            ; 020453B8 130000da
.loc_020453BC:
	ldrsb    r1, [r2]                 ; 020453BC d010d2e1
	cmp      r1, #0x5c                ; 020453C0 5c0051e3
	ldrsbeq  r1, [r2, #1]             ; 020453C4 d110d201
	cmpeq    r1, #0x66                ; 020453C8 66005103
	ldrsbeq  r1, [r2, #2]             ; 020453CC d210d201
	cmpeq    r1, #0x69                ; 020453D0 69005103
	ldrsbeq  r1, [r2, #3]             ; 020453D4 d310d201
	cmpeq    r1, #0x6e                ; 020453D8 6e005103
	ldrsbeq  r1, [r2, #4]             ; 020453DC d410d201
	cmpeq    r1, #0x61                ; 020453E0 61005103
	ldrsbeq  r1, [r2, #5]             ; 020453E4 d510d201
	cmpeq    r1, #0x6c                ; 020453E8 6c005103
	ldrsbeq  r1, [r2, #6]             ; 020453EC d610d201
	cmpeq    r1, #0x5c                ; 020453F0 5c005103
	moveq    r0, r2                   ; 020453F4 0200a001
	bxeq     lr                       ; 020453F8 1eff2f01
	add      r2, r2, #1               ; 020453FC 012082e2
	sub      r1, r2, r0               ; 02045400 001042e0
	cmp      r1, r3                   ; 02045404 030051e1
	blt      .loc_020453BC            ; 02045408 ebffffba
.loc_0204540C:
	mov      r0, #0                   ; 0204540C 0000a0e3
	bx       lr                       ; 02045410 1eff2fe1


Sub_02045414::
; Contains a loop
; arm at 0x02045414, 0x80 bytes
; calls: ArrayGetCount, ArrayGetElement
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02045414 f0412de9
	ldr      r8, [pc, #0x70]          ; 02045418 70809fe5
	mov      r7, r0                   ; 0204541C 0070a0e1
	ldr      r0, [r8, #0x14]          ; 02045420 140098e5
	mov      r6, r1                   ; 02045424 0160a0e1
	cmp      r0, #0                   ; 02045428 000050e3
	mov      r5, r2                   ; 0204542C 0250a0e1
	mvneq    r0, #0                   ; 02045430 0000e003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02045434 f081bd08
	mov      r4, #0                   ; 02045438 0040a0e3
	bl       ArrayGetCount            ; 0204543C ebb9ffeb
	cmp      r0, #0                   ; 02045440 000050e3
	ble      .loc_02045488            ; 02045444 0f0000da
.loc_02045448:
	ldr      r0, [r8, #0x14]          ; 02045448 140098e5
	mov      r1, r4                   ; 0204544C 0410a0e1
	bl       ArrayGetElement          ; 02045450 e8b9ffeb
	ldr      r1, [r0]                 ; 02045454 001090e5
	cmp      r1, r7                   ; 02045458 070051e1
	ldreq    r1, [r0, #4]             ; 0204545C 04109005
	cmpeq    r1, r6                   ; 02045460 06005101
	ldreq    r0, [r0, #8]             ; 02045464 08009005
	cmpeq    r0, r5                   ; 02045468 05005001
	moveq    r0, r4                   ; 0204546C 0400a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 02045470 f081bd08
	ldr      r0, [r8, #0x14]          ; 02045474 140098e5
	add      r4, r4, #1               ; 02045478 014084e2
	bl       ArrayGetCount            ; 0204547C dbb9ffeb
	cmp      r4, r0                   ; 02045480 000054e1
	blt      .loc_02045448            ; 02045484 efffffba
.loc_02045488:
	mvn      r0, #0                   ; 02045488 0000e0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204548C f081bde8
	.word    0x0216441C          ; 02045490


Sub_02045494::
; References strings: "pauthr" | "errmsg"
; arm at 0x02045494, 0xA8 bytes
; calls: Sub_02045388, Sub_020201C0, Sub_02045414, ArrayGetElement, Sub_020458D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02045494 f8402de9
	; string "pauthr"
	ldr      r1, [pc, #0x8c]          ; 02045498 8c109fe5
	mov      r6, r0                   ; 0204549C 0060a0e1
	bl       Sub_02045388             ; 020454A0 b8ffffeb
	bl       Sub_020201C0             ; 020454A4 456bffeb
	mov      r5, r0                   ; 020454A8 0050a0e1
	; ptr 0x0214E148
	ldr      r1, [pc, #0x7c]          ; 020454AC 7c109fe5
	mov      r0, r6                   ; 020454B0 0600a0e1
	bl       Sub_02045388             ; 020454B4 b3ffffeb
	bl       Sub_020201C0             ; 020454B8 406bffeb
	mov      r4, r0                   ; 020454BC 0040a0e1
	; string "errmsg"
	ldr      r1, [pc, #0x6c]          ; 020454C0 6c109fe5
	mov      r0, r6                   ; 020454C4 0600a0e1
	bl       Sub_02045388             ; 020454C8 aeffffeb
	mov      r7, #0                   ; 020454CC 0070a0e3
	mov      r6, r0                   ; 020454D0 0060a0e1
	mov      r1, r4                   ; 020454D4 0410a0e1
	mov      r0, r7                   ; 020454D8 0700a0e1
	mov      r2, r7                   ; 020454DC 0720a0e1
	bl       Sub_02045414             ; 020454E0 cbffffeb
	mov      r4, r0                   ; 020454E4 0040a0e1
	sub      r0, r7, #1               ; 020454E8 010047e2
	cmp      r4, r0                   ; 020454EC 000054e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 020454F0 f880bd08
	ldr      r0, [pc, #0x3c]          ; 020454F4 3c009fe5
	mov      r1, r4                   ; 020454F8 0410a0e1
	ldr      r0, [r0, #0x14]          ; 020454FC 140090e5
	bl       ArrayGetElement          ; 02045500 bcb9ffeb
	cmp      r5, #0                   ; 02045504 000055e3
	movgt    r7, #1                   ; 02045508 0170a0c3
	str      r5, [r0, #8]             ; 0204550C 085080e5
	mov      r2, #0                   ; 02045510 0020a0e3
	mov      r0, r4                   ; 02045514 0400a0e1
	mov      r1, r7                   ; 02045518 0710a0e1
	mov      r3, r6                   ; 0204551C 0630a0e1
	str      r2, [sp]                 ; 02045520 00208de5
	bl       Sub_020458D4             ; 02045524 ea0000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02045528 f880bde8
	; ptr to string "pauthr"
	.word    0x0214E140          ; 0204552C
	.word    0x0214E148          ; 02045530
	; ptr to string "errmsg"
	.word    0x0214E14C          ; 02045534
	.word    0x0216441C          ; 02045538


Sub_0204553C::
; References strings: "getpidr"
; arm at 0x0204553C, 0x9C bytes
; calls: Sub_02045388, Sub_020201C0, Sub_02045414, ArrayGetElement, Sub_020458D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0204553C 78402de9
	sub      sp, sp, #4               ; 02045540 04d04de2
	; string "getpidr"
	ldr      r1, [pc, #0x80]          ; 02045544 80109fe5
	mov      r5, r0                   ; 02045548 0050a0e1
	bl       Sub_02045388             ; 0204554C 8dffffeb
	bl       Sub_020201C0             ; 02045550 1a6bffeb
	mov      r4, r0                   ; 02045554 0040a0e1
	; ptr 0x0214E148
	ldr      r1, [pc, #0x70]          ; 02045558 70109fe5
	mov      r0, r5                   ; 0204555C 0500a0e1
	bl       Sub_02045388             ; 02045560 88ffffeb
	bl       Sub_020201C0             ; 02045564 156bffeb
	mov      r6, #0                   ; 02045568 0060a0e3
	mov      r1, r0                   ; 0204556C 0010a0e1
	mov      r2, r6                   ; 02045570 0620a0e1
	mov      r0, #3                   ; 02045574 0300a0e3
	bl       Sub_02045414             ; 02045578 a5ffffeb
	mov      r5, r0                   ; 0204557C 0050a0e1
	sub      r0, r6, #1               ; 02045580 010046e2
	cmp      r5, r0                   ; 02045584 000055e1
	addeq    sp, sp, #4               ; 02045588 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0204558C 7880bd08
	ldr      r0, [pc, #0x3c]          ; 02045590 3c009fe5
	mov      r1, r5                   ; 02045594 0510a0e1
	ldr      r0, [r0, #0x14]          ; 02045598 140090e5
	bl       ArrayGetElement          ; 0204559C 95b9ffeb
	cmp      r4, #0                   ; 020455A0 000054e3
	movgt    r6, #1                   ; 020455A4 0160a0c3
	mov      r2, #0                   ; 020455A8 0020a0e3
	str      r4, [r0, #8]             ; 020455AC 084080e5
	mov      r0, r5                   ; 020455B0 0500a0e1
	mov      r1, r6                   ; 020455B4 0610a0e1
	mov      r3, r2                   ; 020455B8 0230a0e1
	str      r2, [sp]                 ; 020455BC 00208de5
	bl       Sub_020458D4             ; 020455C0 c30000eb
	add      sp, sp, #4               ; 020455C4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020455C8 7880bde8
	; ptr to string "getpidr"
	.word    0x0214E154          ; 020455CC
	.word    0x0214E148          ; 020455D0
	.word    0x0216441C          ; 020455D4


Sub_020455D8::
; References strings: "getpdr" | "length" | "\data\"
; arm at 0x020455D8, 0xE8 bytes
; calls: Sub_02045388, Sub_020201C0, Sub_02045414, Memcpy_0201ECDC, Sub_020458D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020455D8 f8412de9
	sub      sp, sp, #4               ; 020455DC 04d04de2
	; string "getpdr"
	ldr      r1, [pc, #0xbc]          ; 020455E0 bc109fe5
	mov      r4, r0                   ; 020455E4 0040a0e1
	bl       Sub_02045388             ; 020455E8 66ffffeb
	bl       Sub_020201C0             ; 020455EC f36affeb
	mov      r7, r0                   ; 020455F0 0070a0e1
	; ptr 0x0214E148
	ldr      r1, [pc, #0xac]          ; 020455F4 ac109fe5
	mov      r0, r4                   ; 020455F8 0400a0e1
	bl       Sub_02045388             ; 020455FC 61ffffeb
	bl       Sub_020201C0             ; 02045600 ee6affeb
	mov      r6, r0                   ; 02045604 0060a0e1
	; ptr 0x0214E164
	ldr      r1, [pc, #0x9c]          ; 02045608 9c109fe5
	mov      r0, r4                   ; 0204560C 0400a0e1
	bl       Sub_02045388             ; 02045610 5cffffeb
	bl       Sub_020201C0             ; 02045614 e96affeb
	mov      r5, r0                   ; 02045618 0050a0e1
	; ptr 0x0214E168
	ldr      r1, [pc, #0x8c]          ; 0204561C 8c109fe5
	mov      r0, r4                   ; 02045620 0400a0e1
	bl       Sub_02045388             ; 02045624 57ffffeb
	bl       Sub_020201C0             ; 02045628 e46affeb
	mov      r2, r5                   ; 0204562C 0520a0e1
	mov      r5, #1                   ; 02045630 0150a0e3
	mov      r8, r0                   ; 02045634 0080a0e1
	mov      r1, r6                   ; 02045638 0610a0e1
	mov      r0, r5                   ; 0204563C 0500a0e1
	bl       Sub_02045414             ; 02045640 73ffffeb
	mov      r6, r0                   ; 02045644 0060a0e1
	sub      r0, r5, #2               ; 02045648 020045e2
	cmp      r6, r0                   ; 0204564C 000056e1
	addeq    sp, sp, #4               ; 02045650 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02045654 f881bd08
	; string "length"
	ldr      r1, [pc, #0x54]          ; 02045658 54109fe5
	mov      r0, r4                   ; 0204565C 0400a0e1
	bl       Sub_02045388             ; 02045660 48ffffeb
	bl       Sub_020201C0             ; 02045664 d56affeb
	mov      r5, r0                   ; 02045668 0050a0e1
	; string "\data\"
	ldr      r1, [pc, #0x44]          ; 0204566C 44109fe5
	mov      r0, r4                   ; 02045670 0400a0e1
	bl       Memcpy_0201ECDC          ; 02045674 9865ffeb
	cmp      r0, #0                   ; 02045678 000050e3
	; ptr 0x0214E138
	ldreq    r3, [pc, #0x38]          ; 0204567C 38309f05
	moveq    r5, #0                   ; 02045680 0050a003
	addne    r3, r0, #6               ; 02045684 06308012
	mov      r0, r6                   ; 02045688 0600a0e1
	mov      r1, r7                   ; 0204568C 0710a0e1
	mov      r2, r8                   ; 02045690 0820a0e1
	str      r5, [sp]                 ; 02045694 00508de5
	bl       Sub_020458D4             ; 02045698 8d0000eb
	add      sp, sp, #4               ; 0204569C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020456A0 f881bde8
	; ptr to string "getpdr"
	.word    0x0214E15C          ; 020456A4
	.word    0x0214E148          ; 020456A8
	.word    0x0214E164          ; 020456AC
	.word    0x0214E168          ; 020456B0
	; ptr to string "length"
	.word    0x0214E16C          ; 020456B4
	; ptr to string "\data\"
	.word    0x0214E174          ; 020456B8
	.word    0x0214E138          ; 020456BC


Sub_020456C0::
; References strings: "setpdr"
; arm at 0x020456C0, 0x9C bytes
; calls: Sub_02045388, Sub_020201C0, Sub_02045414, Sub_020458D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020456C0 f8402de9
	; string "setpdr"
	ldr      r1, [pc, #0x80]          ; 020456C4 80109fe5
	mov      r7, r0                   ; 020456C8 0070a0e1
	bl       Sub_02045388             ; 020456CC 2dffffeb
	bl       Sub_020201C0             ; 020456D0 ba6affeb
	mov      r6, r0                   ; 020456D4 0060a0e1
	; ptr 0x0214E164
	ldr      r1, [pc, #0x70]          ; 020456D8 70109fe5
	mov      r0, r7                   ; 020456DC 0700a0e1
	bl       Sub_02045388             ; 020456E0 28ffffeb
	bl       Sub_020201C0             ; 020456E4 b56affeb
	mov      r5, r0                   ; 020456E8 0050a0e1
	; ptr 0x0214E148
	ldr      r1, [pc, #0x60]          ; 020456EC 60109fe5
	mov      r0, r7                   ; 020456F0 0700a0e1
	bl       Sub_02045388             ; 020456F4 23ffffeb
	bl       Sub_020201C0             ; 020456F8 b06affeb
	mov      r4, r0                   ; 020456FC 0040a0e1
	; ptr 0x0214E168
	ldr      r1, [pc, #0x50]          ; 02045700 50109fe5
	mov      r0, r7                   ; 02045704 0700a0e1
	bl       Sub_02045388             ; 02045708 1effffeb
	bl       Sub_020201C0             ; 0204570C ab6affeb
	mov      r1, r4                   ; 02045710 0410a0e1
	mov      r2, r5                   ; 02045714 0520a0e1
	mov      r4, #2                   ; 02045718 0240a0e3
	mov      r5, r0                   ; 0204571C 0050a0e1
	mov      r0, r4                   ; 02045720 0400a0e1
	bl       Sub_02045414             ; 02045724 3affffeb
	sub      r1, r4, #3               ; 02045728 031044e2
	cmp      r0, r1                   ; 0204572C 010050e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02045730 f880bd08
	mov      r3, #0                   ; 02045734 0030a0e3
	mov      r1, r6                   ; 02045738 0610a0e1
	mov      r2, r5                   ; 0204573C 0520a0e1
	str      r3, [sp]                 ; 02045740 00308de5
	bl       Sub_020458D4             ; 02045744 620000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02045748 f880bde8
	; ptr to string "setpdr"
	.word    0x0214E17C          ; 0204574C
	.word    0x0214E164          ; 02045750
	.word    0x0214E148          ; 02045754
	.word    0x0214E168          ; 02045758


Sub_0204575C::
; References strings: "\pauthr\" | "\getpidr\" | "\getpdr\"
; arm at 0x0204575C, 0xF0 bytes
; calls: Strlen_0201EC70, Sub_02045494, Sub_0204553C, Sub_020455D8, Sub_020456C0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0204575C f0412de9
	mov      r7, r1                   ; 02045760 0170a0e1
	mov      r6, #8                   ; 02045764 0860a0e3
	; string "\pauthr\"
	ldr      r1, [pc, #0xcc]          ; 02045768 cc109fe5
	mov      r8, r0                   ; 0204576C 0080a0e1
	mov      r3, #0                   ; 02045770 0030a0e3
	mov      r2, r6                   ; 02045774 0620a0e1
	strb     r3, [r8, r7]             ; 02045778 0730c8e7
	bl       Strlen_0201EC70          ; 0204577C 3b65ffeb
	cmp      r0, #0                   ; 02045780 000050e3
	bne      .loc_02045798            ; 02045784 0300001a
	mov      r0, r8                   ; 02045788 0800a0e1
	mov      r1, r7                   ; 0204578C 0710a0e1
	bl       Sub_02045494             ; 02045790 3fffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02045794 f081bde8
.loc_02045798:
	; string "\getpidr\"
	ldr      r5, [pc, #0xa0]          ; 02045798 a0509fe5
	mov      r4, #9                   ; 0204579C 0940a0e3
	mov      r0, r8                   ; 020457A0 0800a0e1
	mov      r1, r5                   ; 020457A4 0510a0e1
	mov      r2, r4                   ; 020457A8 0420a0e1
	bl       Strlen_0201EC70          ; 020457AC 2f65ffeb
	cmp      r0, #0                   ; 020457B0 000050e3
	mov      r0, r8                   ; 020457B4 0800a0e1
	bne      .loc_020457C8            ; 020457B8 0200001a
	mov      r1, r7                   ; 020457BC 0710a0e1
	bl       Sub_0204553C             ; 020457C0 5dffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 020457C4 f081bde8
.loc_020457C8:
	mov      r1, r5                   ; 020457C8 0510a0e1
	mov      r2, r4                   ; 020457CC 0420a0e1
	bl       Strlen_0201EC70          ; 020457D0 2665ffeb
	cmp      r0, #0                   ; 020457D4 000050e3
	bne      .loc_020457EC            ; 020457D8 0300001a
	mov      r0, r8                   ; 020457DC 0800a0e1
	mov      r1, r7                   ; 020457E0 0710a0e1
	bl       Sub_0204553C             ; 020457E4 54ffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 020457E8 f081bde8
.loc_020457EC:
	; string "\getpdr\"
	ldr      r1, [pc, #0x50]          ; 020457EC 50109fe5
	mov      r0, r8                   ; 020457F0 0800a0e1
	mov      r2, r6                   ; 020457F4 0620a0e1
	bl       Strlen_0201EC70          ; 020457F8 1c65ffeb
	cmp      r0, #0                   ; 020457FC 000050e3
	bne      .loc_02045814            ; 02045800 0300001a
	mov      r0, r8                   ; 02045804 0800a0e1
	mov      r1, r7                   ; 02045808 0710a0e1
	bl       Sub_020455D8             ; 0204580C 71ffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02045810 f081bde8
.loc_02045814:
	; string "\setpdr\"
	ldr      r1, [pc, #0x2c]          ; 02045814 2c109fe5
	mov      r0, r8                   ; 02045818 0800a0e1
	mov      r2, r6                   ; 0204581C 0620a0e1
	bl       Strlen_0201EC70          ; 02045820 1265ffeb
	cmp      r0, #0                   ; 02045824 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 02045828 f081bd18
	mov      r0, r8                   ; 0204582C 0800a0e1
	mov      r1, r7                   ; 02045830 0710a0e1
	bl       Sub_020456C0             ; 02045834 a1ffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02045838 f081bde8
	; ptr to string "\pauthr\"
	.word    0x0214E184          ; 0204583C
	; ptr to string "\getpidr\"
	.word    0x0214E190          ; 02045840
	; ptr to string "\getpdr\"
	.word    0x0214E19C          ; 02045844
	; ptr to string "\setpdr\"
	.word    0x0214E1A8          ; 02045848


Sub_0204584C::
; Contains a loop
; arm at 0x0204584C, 0x88 bytes
; calls: Strlen_020453AC, Memcpy_02045270, Sub_0204575C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0204584C f0472de9
	mov      sb, r1                   ; 02045850 0190a0e1
	mov      sl, r0                   ; 02045854 00a0a0e1
	mov      r7, sb                   ; 02045858 0970a0e1
	bl       Strlen_020453AC          ; 0204585C d2feffeb
	mov      r6, r0                   ; 02045860 0060a0e1
	; ptr 0x0214E098
	ldr      r5, [pc, #0x60]          ; 02045864 60509fe5
	; ptr 0x0214E070
	ldr      r4, [pc, #0x60]          ; 02045868 60409fe5
	b        .loc_020458B4            ; 0204586C 100000ea
.loc_02045870:
	sub      r8, r6, sl               ; 02045870 0a8046e0
	mov      r0, sl                   ; 02045874 0a00a0e1
	mov      r1, r8                   ; 02045878 0810a0e1
	str      r5, [r4]                 ; 0204587C 005084e5
	bl       Memcpy_02045270          ; 02045880 7afeffeb
	mov      r0, sl                   ; 02045884 0a00a0e1
	mov      r1, r8                   ; 02045888 0810a0e1
	bl       Sub_0204575C             ; 0204588C b2ffffeb
	add      r0, r8, #7               ; 02045890 070088e2
	sub      sb, sb, r0               ; 02045894 009049e0
	cmp      sb, #0                   ; 02045898 000059e3
	add      sl, r6, #7               ; 0204589C 07a086e2
	ble      .loc_020458B4            ; 020458A0 030000da
	mov      r0, sl                   ; 020458A4 0a00a0e1
	mov      r1, sb                   ; 020458A8 0910a0e1
	bl       Strlen_020453AC          ; 020458AC befeffeb
	mov      r6, r0                   ; 020458B0 0060a0e1
.loc_020458B4:
	cmp      sb, #0                   ; 020458B4 000059e3
	ble      .loc_020458C4            ; 020458B8 010000da
	cmp      r6, #0                   ; 020458BC 000056e3
	bne      .loc_02045870            ; 020458C0 eaffff1a
.loc_020458C4:
	sub      r0, r7, sb               ; 020458C4 090047e0
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020458C8 f087bde8
	.word    0x0214E098          ; 020458CC
	.word    0x0214E070          ; 020458D0


Sub_020458D4::
; General logic (not yet identified)
; arm at 0x020458D4, 0xF8 bytes
; calls: ArrayGetCount, ArrayGetElement, Sub_02033D6C
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020458D4 f8412de9
	sub      sp, sp, #0x14            ; 020458D8 14d04de2
	movs     r7, r0                   ; 020458DC 0070b0e1
	mov      r6, r1                   ; 020458E0 0160a0e1
	mov      r5, r2                   ; 020458E4 0250a0e1
	mov      r4, r3                   ; 020458E8 0340a0e1
	addmi    sp, sp, #0x14            ; 020458EC 14d08d42
	popmi    {r3, r4, r5, r6, r7, r8, pc} ; 020458F0 f881bd48
	ldr      r8, [pc, #0xcc]          ; 020458F4 cc809fe5
	ldr      r0, [r8, #0x14]          ; 020458F8 140098e5
	bl       ArrayGetCount            ; 020458FC bbb8ffeb
	cmp      r7, r0                   ; 02045900 000057e1
	addge    sp, sp, #0x14            ; 02045904 14d08da2
	popge    {r3, r4, r5, r6, r7, r8, pc} ; 02045908 f881bda8
	ldr      r0, [r8, #0x14]          ; 0204590C 140098e5
	mov      r1, r7                   ; 02045910 0710a0e1
	bl       ArrayGetElement          ; 02045914 b7b8ffeb
	mov      r3, r0                   ; 02045918 0030a0e1
	ldr      ip, [r3, #0x18]          ; 0204591C 18c093e5
	cmp      ip, #0                   ; 02045920 00005ce3
	beq      .loc_020459B0            ; 02045924 2100000a
	ldr      r0, [r3]                 ; 02045928 000093e5
	cmp      r0, #3                   ; 0204592C 030050e3
	addls    pc, pc, r0, lsl #2       ; 02045930 00f18f90
	b        .loc_020459B0            ; 02045934 1d0000ea
.loc_02045938:
	b        .loc_02045948            ; 02045938 020000ea
.loc_0204593C:
	b        .loc_02045960            ; 0204593C 070000ea
.loc_02045940:
	b        .loc_02045980            ; 02045940 0e0000ea
.loc_02045944:
	b        .loc_020459A0            ; 02045944 150000ea
.loc_02045948:
	ldr      r0, [r3, #0x14]          ; 02045948 140093e5
	mov      r2, r6                   ; 0204594C 0620a0e1
	str      r0, [sp]                 ; 02045950 00008de5
	ldmib    r3, {r0, r1}             ; 02045954 030093e9
	mov      r3, r4                   ; 02045958 0430a0e1
	b        .loc_020459AC            ; 0204595C 120000ea
.loc_02045960:
	str      r6, [sp]                 ; 02045960 00608de5
	str      r5, [sp, #4]             ; 02045964 04508de5
	ldr      r0, [sp, #0x30]          ; 02045968 30009de5
	str      r4, [sp, #8]             ; 0204596C 08408de5
	str      r0, [sp, #0xc]           ; 02045970 0c008de5
	ldr      r0, [r3, #0x14]          ; 02045974 140093e5
	str      r0, [sp, #0x10]          ; 02045978 10008de5
	b        .loc_02045990            ; 0204597C 030000ea
.loc_02045980:
	str      r6, [sp]                 ; 02045980 00608de5
	str      r5, [sp, #4]             ; 02045984 04508de5
	ldr      r0, [r3, #0x14]          ; 02045988 140093e5
	str      r0, [sp, #8]             ; 0204598C 08008de5
.loc_02045990:
	ldmib    r3, {r0, r1}             ; 02045990 030093e9
	ldr      r2, [r3, #0xc]           ; 02045994 0c2093e5
	ldr      r3, [r3, #0x10]          ; 02045998 103093e5
	b        .loc_020459AC            ; 0204599C 020000ea
.loc_020459A0:
	ldmib    r3, {r0, r1}             ; 020459A0 030093e9
	ldr      r3, [r3, #0x14]          ; 020459A4 143093e5
	mov      r2, r6                   ; 020459A8 0620a0e1
.loc_020459AC:
	blx      ip                       ; 020459AC 3cff2fe1
.loc_020459B0:
	ldr      r0, [pc, #0x10]          ; 020459B0 10009fe5
	mov      r1, r7                   ; 020459B4 0710a0e1
	ldr      r0, [r0, #0x14]          ; 020459B8 140090e5
	bl       Sub_02033D6C             ; 020459BC eab8ffeb
	add      sp, sp, #0x14            ; 020459C0 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020459C4 f881bde8
	.word    0x0216441C          ; 020459C8


Sub_020459CC::
; Contains a loop
; arm at 0x020459CC, 0xE0 bytes
; calls: ArrayGetCount, Memcpy_02045270, Sub_020458D4, Sub_02033BA8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020459CC f0432de9
	sub      sp, sp, #0x24            ; 020459D0 24d04de2
	ldr      r0, [pc, #0xc0]          ; 020459D4 c0009fe5
	ldr      r0, [r0, #0x14]          ; 020459D8 140090e5
	cmp      r0, #0                   ; 020459DC 000050e3
	addeq    sp, sp, #0x24            ; 020459E0 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 020459E4 f083bd08
	bl       ArrayGetCount            ; 020459E8 80b8ffeb
	subs     r4, r0, #1               ; 020459EC 014050e2
	bmi      .loc_02045A80            ; 020459F0 2200004a
	; ptr 0x0211C194
	ldr      r5, [pc, #0xa4]          ; 020459F4 a4509fe5
	add      r3, sp, #4               ; 020459F8 04308de2
	mov      r2, #8                   ; 020459FC 0820a0e3
.loc_02045A00:
	ldrb     r0, [r5, #1]             ; 02045A00 0100d5e5
	ldrb     r1, [r5], #2             ; 02045A04 0210d5e4
	subs     r2, r2, #1               ; 02045A08 012052e2
	strb     r0, [r3, #1]             ; 02045A0C 0100c3e5
	strb     r1, [r3], #2             ; 02045A10 0210c3e4
	bne      .loc_02045A00            ; 02045A14 f9ffff1a
	; ptr 0x0214E0A8
	ldr      sb, [pc, #0x84]          ; 02045A18 84909fe5
	; ptr 0x0214E070
	ldr      r5, [pc, #0x84]          ; 02045A1C 84509fe5
	add      r8, sp, #0x14            ; 02045A20 14808de2
	mov      r7, #0xf                 ; 02045A24 0f70a0e3
	mov      r6, #0                   ; 02045A28 0060a0e3
.loc_02045A2C:
	add      ip, sp, #4               ; 02045A2C 04c08de2
	add      r3, sp, #0x14            ; 02045A30 14308de2
	mov      r2, #8                   ; 02045A34 0820a0e3
.loc_02045A38:
	ldrb     r0, [ip, #1]             ; 02045A38 0100dce5
	ldrb     r1, [ip], #2             ; 02045A3C 0210dce4
	subs     r2, r2, #1               ; 02045A40 012052e2
	strb     r0, [r3, #1]             ; 02045A44 0100c3e5
	strb     r1, [r3], #2             ; 02045A48 0210c3e4
	bne      .loc_02045A38            ; 02045A4C f9ffff1a
	mov      r0, r8                   ; 02045A50 0800a0e1
	mov      r1, r7                   ; 02045A54 0710a0e1
	str      sb, [r5]                 ; 02045A58 009085e5
	bl       Memcpy_02045270          ; 02045A5C 03feffeb
	mov      r0, r4                   ; 02045A60 0400a0e1
	mov      r1, r6                   ; 02045A64 0610a0e1
	mov      r2, r6                   ; 02045A68 0620a0e1
	mov      r3, r8                   ; 02045A6C 0830a0e1
	str      r6, [sp]                 ; 02045A70 00608de5
	bl       Sub_020458D4             ; 02045A74 96ffffeb
	subs     r4, r4, #1               ; 02045A78 014054e2
	bpl      .loc_02045A2C            ; 02045A7C eaffff5a
.loc_02045A80:
	ldr      r4, [pc, #0x14]          ; 02045A80 14409fe5
	ldr      r0, [r4, #0x14]          ; 02045A84 140094e5
	bl       Sub_02033BA8             ; 02045A88 46b8ffeb
	mov      r0, #0                   ; 02045A8C 0000a0e3
	str      r0, [r4, #0x14]          ; 02045A90 140084e5
	add      sp, sp, #0x24            ; 02045A94 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02045A98 f083bde8
	.word    0x0216441C          ; 02045A9C
	.word    0x0211C194          ; 02045AA0
	.word    0x0214E0A8          ; 02045AA4
	.word    0x0214E070          ; 02045AA8


Sub_02045AAC::
; General logic (not yet identified)
; arm at 0x02045AAC, 0x30 bytes
; calls: ArrayGetElement
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02045AAC 08402de9
	cmp      r0, #0                   ; 02045AB0 000050e3
	ldreq    r0, [pc, #0x1c]          ; 02045AB4 1c009f05
	ldreq    r0, [r0, #0xc]           ; 02045AB8 0c009005
	cmp      r0, #0                   ; 02045ABC 000050e3
	moveq    r0, r1                   ; 02045AC0 0100a001
	popeq    {r3, pc}                 ; 02045AC4 0880bd08
	ldr      r0, [r0, #0x20]          ; 02045AC8 200090e5
	bl       ArrayGetElement          ; 02045ACC 49b8ffeb
	ldr      r0, [r0]                 ; 02045AD0 000090e5
	pop      {r3, pc}                 ; 02045AD4 0880bde8
	.word    0x0216441C          ; 02045AD8


Sub_02045ADC::
; General logic (not yet identified)
; arm at 0x02045ADC, 0x30 bytes
; calls: ArrayGetElement
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02045ADC 08402de9
	cmp      r0, #0                   ; 02045AE0 000050e3
	ldreq    r0, [pc, #0x1c]          ; 02045AE4 1c009f05
	ldreq    r0, [r0, #0xc]           ; 02045AE8 0c009005
	cmp      r0, #0                   ; 02045AEC 000050e3
	moveq    r0, r1                   ; 02045AF0 0100a001
	popeq    {r3, pc}                 ; 02045AF4 0880bd08
	ldr      r0, [r0, #0x1c]          ; 02045AF8 1c0090e5
	bl       ArrayGetElement          ; 02045AFC 3db8ffeb
	ldr      r0, [r0]                 ; 02045B00 000090e5
	pop      {r3, pc}                 ; 02045B04 0880bde8
	.word    0x0216441C          ; 02045B08


Sub_02045B0C::
; General logic (not yet identified)
; arm at 0x02045B0C, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02045B0C 0f002de9


Sub_02045B10::
; General logic (not yet identified)
; arm at 0x02045B10, 0x68 bytes
; calls: Sub_02044B88
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02045B10 70402de9
	movs     r6, r0                   ; 02045B14 0060b0e1
	ldreq    r0, [pc, #0x54]          ; 02045B18 54009f05
	mov      r5, r1                   ; 02045B1C 0150a0e1
	ldreq    r6, [r0, #0xc]           ; 02045B20 0c609005
	mov      r3, r2                   ; 02045B24 0230a0e1
	cmp      r6, #0                   ; 02045B28 000056e3
	addeq    r0, sp, #0x1c            ; 02045B2C 1c008d02
	beq      .loc_02045B64            ; 02045B30 0b00000a
	add      r4, sp, #0x1c            ; 02045B34 1c408de2
	ldr      r0, [r6, #0xc]           ; 02045B38 0c0096e5
	mov      r1, r5                   ; 02045B3C 0510a0e1
	mov      r2, r4                   ; 02045B40 0420a0e1
	blx      r3                       ; 02045B44 33ff2fe1
	cmp      r0, #0                   ; 02045B48 000050e3
	bne      .loc_02045B64            ; 02045B4C 0400001a
	ldr      r0, [r6, #0xc]           ; 02045B50 0c0096e5
	mov      r1, r5                   ; 02045B54 0510a0e1
	mov      r3, r4                   ; 02045B58 0430a0e1
	mov      r2, #0                   ; 02045B5C 0020a0e3
	bl       Sub_02044B88             ; 02045B60 08fcffeb
.loc_02045B64:
	ldr      r0, [r0]                 ; 02045B64 000090e5
	pop      {r4, r5, r6, lr}         ; 02045B68 7040bde8
	add      sp, sp, #0x10            ; 02045B6C 10d08de2
	bx       lr                       ; 02045B70 1eff2fe1
	.word    0x0216441C          ; 02045B74


Sub_02045B78::
; General logic (not yet identified)
; arm at 0x02045B78, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02045B78 0f002de9


Sub_02045B7C::
; General logic (not yet identified)
; arm at 0x02045B7C, 0x70 bytes
; calls: Sub_02044B88
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02045B7C 70402de9
	movs     r6, r0                   ; 02045B80 0060b0e1
	ldreq    r0, [pc, #0x5c]          ; 02045B84 5c009f05
	mov      r5, r1                   ; 02045B88 0150a0e1
	ldreq    r6, [r0, #0xc]           ; 02045B8C 0c609005
	mov      r3, r2                   ; 02045B90 0230a0e1
	cmp      r6, #0                   ; 02045B94 000056e3
	addeq    r0, sp, #0x1c            ; 02045B98 1c008d02
	beq      .loc_02045BD0            ; 02045B9C 0b00000a
	add      r4, sp, #0x1c            ; 02045BA0 1c408de2
	ldr      r0, [r6, #0xc]           ; 02045BA4 0c0096e5
	mov      r1, r5                   ; 02045BA8 0510a0e1
	mov      r2, r4                   ; 02045BAC 0420a0e1
	blx      r3                       ; 02045BB0 33ff2fe1
	cmp      r0, #0                   ; 02045BB4 000050e3
	bne      .loc_02045BD0            ; 02045BB8 0400001a
	ldr      r0, [r6, #0xc]           ; 02045BBC 0c0096e5
	mov      r1, r5                   ; 02045BC0 0510a0e1
	mov      r3, r4                   ; 02045BC4 0430a0e1
	mov      r2, #1                   ; 02045BC8 0120a0e3
	bl       Sub_02044B88             ; 02045BCC edfbffeb
.loc_02045BD0:
	ldr      r2, [r0]                 ; 02045BD0 002090e5
	ldr      r1, [r0, #4]             ; 02045BD4 041090e5
	mov      r0, r2                   ; 02045BD8 0200a0e1
	pop      {r4, r5, r6, lr}         ; 02045BDC 7040bde8
	add      sp, sp, #0x10            ; 02045BE0 10d08de2
	bx       lr                       ; 02045BE4 1eff2fe1
	.word    0x0216441C          ; 02045BE8


Sub_02045BEC::
; General logic (not yet identified)
; arm at 0x02045BEC, 0x5C bytes
; calls: Sub_02044B88
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02045BEC 70402de9
	movs     r6, r0                   ; 02045BF0 0060b0e1
	ldreq    r0, [pc, #0x48]          ; 02045BF4 48009f05
	mov      r5, r1                   ; 02045BF8 0150a0e1
	ldreq    r6, [r0, #0xc]           ; 02045BFC 0c609005
	mov      r4, r3                   ; 02045C00 0340a0e1
	cmp      r6, #0                   ; 02045C04 000056e3
	mov      ip, r2                   ; 02045C08 02c0a0e1
	moveq    r0, r4                   ; 02045C0C 0400a001
	popeq    {r4, r5, r6, pc}         ; 02045C10 7080bd08
	ldr      r0, [r6, #0xc]           ; 02045C14 0c0096e5
	mov      r1, r5                   ; 02045C18 0510a0e1
	mov      r2, r4                   ; 02045C1C 0420a0e1
	blx      ip                       ; 02045C20 3cff2fe1
	cmp      r0, #0                   ; 02045C24 000050e3
	popne    {r4, r5, r6, pc}         ; 02045C28 7080bd18
	ldr      r0, [r6, #0xc]           ; 02045C2C 0c0096e5
	mov      r1, r5                   ; 02045C30 0510a0e1
	mov      r3, r4                   ; 02045C34 0430a0e1
	mov      r2, #2                   ; 02045C38 0220a0e3
	bl       Sub_02044B88             ; 02045C3C d1fbffeb
	pop      {r4, r5, r6, pc}         ; 02045C40 7080bde8
	.word    0x0216441C          ; 02045C44


Format_02045C48::
; References strings: "%s_t%d"
; arm at 0x02045C48, 0x60 bytes, class: format
; calls: Sub_02045AAC, Sub_02004F4C, Sub_02045B0C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02045C48 f8412de9
	sub      sp, sp, #0x44            ; 02045C4C 44d04de2
	mov      r7, r1                   ; 02045C50 0170a0e1
	ldr      r1, [sp, #0x60]          ; 02045C54 60109de5
	mov      r8, r0                   ; 02045C58 0080a0e1
	mov      r6, r2                   ; 02045C5C 0260a0e1
	mov      r5, r3                   ; 02045C60 0350a0e1
	bl       Sub_02045AAC             ; 02045C64 90ffffeb
	add      r4, sp, #4               ; 02045C68 04408de2
	mov      r3, r0                   ; 02045C6C 0030a0e1
	; string "%s_t%d"
	ldr      r1, [pc, #0x2c]          ; 02045C70 2c109fe5
	mov      r2, r7                   ; 02045C74 0720a0e1
	mov      r0, r4                   ; 02045C78 0400a0e1
	bl       Sub_02004F4C             ; 02045C7C b2fcfeeb
	ldr      ip, [sp, #0x60]          ; 02045C80 60c09de5
	mov      r0, r8                   ; 02045C84 0800a0e1
	mov      r1, r4                   ; 02045C88 0410a0e1
	mov      r2, r6                   ; 02045C8C 0620a0e1
	mov      r3, r5                   ; 02045C90 0530a0e1
	str      ip, [sp]                 ; 02045C94 00c08de5
	bl       Sub_02045B0C             ; 02045C98 9bffffeb
	add      sp, sp, #0x44            ; 02045C9C 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02045CA0 f881bde8
	; ptr to string "%s_t%d"
	.word    0x0214E1B4          ; 02045CA4


Format_02045CA8::
; References strings: "%s_t%d"
; arm at 0x02045CA8, 0x64 bytes, class: format
; calls: Sub_02045AAC, Sub_02004F4C, Sub_02045B78
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02045CA8 f8432de9
	sub      sp, sp, #0x48            ; 02045CAC 48d04de2
	mov      r8, r1                   ; 02045CB0 0180a0e1
	ldr      r1, [sp, #0x6c]          ; 02045CB4 6c109de5
	mov      sb, r0                   ; 02045CB8 0090a0e1
	mov      r7, r2                   ; 02045CBC 0270a0e1
	mov      r6, r3                   ; 02045CC0 0360a0e1
	ldr      r5, [sp, #0x68]          ; 02045CC4 68509de5
	bl       Sub_02045AAC             ; 02045CC8 77ffffeb
	add      r4, sp, #8               ; 02045CCC 08408de2
	mov      r3, r0                   ; 02045CD0 0030a0e1
	; string "%s_t%d"
	ldr      r1, [pc, #0x2c]          ; 02045CD4 2c109fe5
	mov      r2, r8                   ; 02045CD8 0820a0e1
	mov      r0, r4                   ; 02045CDC 0400a0e1
	bl       Sub_02004F4C             ; 02045CE0 99fcfeeb
	ldr      ip, [sp, #0x6c]          ; 02045CE4 6cc09de5
	mov      r3, r6                   ; 02045CE8 0630a0e1
	mov      r0, sb                   ; 02045CEC 0900a0e1
	mov      r1, r4                   ; 02045CF0 0410a0e1
	mov      r2, r7                   ; 02045CF4 0720a0e1
	stm      sp, {r5, ip}             ; 02045CF8 20108de8
	bl       Sub_02045B78             ; 02045CFC 9dffffeb
	add      sp, sp, #0x48            ; 02045D00 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02045D04 f883bde8
	; ptr to string "%s_t%d"
	.word    0x0214E1B4          ; 02045D08


Format_02045D0C::
; References strings: "%s_t%d"
; arm at 0x02045D0C, 0x60 bytes, class: format
; calls: Sub_02045AAC, Sub_02004F4C, Sub_02045BEC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02045D0C f8412de9
	sub      sp, sp, #0x44            ; 02045D10 44d04de2
	mov      r7, r1                   ; 02045D14 0170a0e1
	ldr      r1, [sp, #0x60]          ; 02045D18 60109de5
	mov      r8, r0                   ; 02045D1C 0080a0e1
	mov      r6, r2                   ; 02045D20 0260a0e1
	mov      r5, r3                   ; 02045D24 0350a0e1
	bl       Sub_02045AAC             ; 02045D28 5fffffeb
	add      r4, sp, #4               ; 02045D2C 04408de2
	mov      r3, r0                   ; 02045D30 0030a0e1
	; string "%s_t%d"
	ldr      r1, [pc, #0x2c]          ; 02045D34 2c109fe5
	mov      r2, r7                   ; 02045D38 0720a0e1
	mov      r0, r4                   ; 02045D3C 0400a0e1
	bl       Sub_02004F4C             ; 02045D40 81fcfeeb
	ldr      ip, [sp, #0x60]          ; 02045D44 60c09de5
	mov      r0, r8                   ; 02045D48 0800a0e1
	mov      r1, r4                   ; 02045D4C 0410a0e1
	mov      r2, r6                   ; 02045D50 0620a0e1
	mov      r3, r5                   ; 02045D54 0530a0e1
	str      ip, [sp]                 ; 02045D58 00c08de5
	bl       Sub_02045BEC             ; 02045D5C a2ffffeb
	add      sp, sp, #0x44            ; 02045D60 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02045D64 f881bde8
	; ptr to string "%s_t%d"
	.word    0x0214E1B4          ; 02045D68


Format_02045D6C::
; References strings: "%s_%d"
; arm at 0x02045D6C, 0x60 bytes, class: format
; calls: Sub_02045ADC, Sub_02004F4C, Sub_02045B0C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02045D6C f8412de9
	sub      sp, sp, #0x44            ; 02045D70 44d04de2
	mov      r7, r1                   ; 02045D74 0170a0e1
	ldr      r1, [sp, #0x60]          ; 02045D78 60109de5
	mov      r8, r0                   ; 02045D7C 0080a0e1
	mov      r6, r2                   ; 02045D80 0260a0e1
	mov      r5, r3                   ; 02045D84 0350a0e1
	bl       Sub_02045ADC             ; 02045D88 53ffffeb
	add      r4, sp, #4               ; 02045D8C 04408de2
	mov      r3, r0                   ; 02045D90 0030a0e1
	; string "%s_%d"
	ldr      r1, [pc, #0x2c]          ; 02045D94 2c109fe5
	mov      r2, r7                   ; 02045D98 0720a0e1
	mov      r0, r4                   ; 02045D9C 0400a0e1
	bl       Sub_02004F4C             ; 02045DA0 69fcfeeb
	ldr      ip, [sp, #0x60]          ; 02045DA4 60c09de5
	mov      r0, r8                   ; 02045DA8 0800a0e1
	mov      r1, r4                   ; 02045DAC 0410a0e1
	mov      r2, r6                   ; 02045DB0 0620a0e1
	mov      r3, r5                   ; 02045DB4 0530a0e1
	str      ip, [sp]                 ; 02045DB8 00c08de5
	bl       Sub_02045B0C             ; 02045DBC 52ffffeb
	add      sp, sp, #0x44            ; 02045DC0 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02045DC4 f881bde8
	; ptr to string "%s_%d"
	.word    0x0214E1BC          ; 02045DC8


Format_02045DCC::
; References strings: "%s_%d"
; arm at 0x02045DCC, 0x64 bytes, class: format
; calls: Sub_02045ADC, Sub_02004F4C, Sub_02045B78
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02045DCC f8432de9
	sub      sp, sp, #0x48            ; 02045DD0 48d04de2
	mov      r8, r1                   ; 02045DD4 0180a0e1
	ldr      r1, [sp, #0x6c]          ; 02045DD8 6c109de5
	mov      sb, r0                   ; 02045DDC 0090a0e1
	mov      r7, r2                   ; 02045DE0 0270a0e1
	mov      r6, r3                   ; 02045DE4 0360a0e1
	ldr      r5, [sp, #0x68]          ; 02045DE8 68509de5
	bl       Sub_02045ADC             ; 02045DEC 3affffeb
	add      r4, sp, #8               ; 02045DF0 08408de2
	mov      r3, r0                   ; 02045DF4 0030a0e1
	; string "%s_%d"
	ldr      r1, [pc, #0x2c]          ; 02045DF8 2c109fe5
	mov      r2, r8                   ; 02045DFC 0820a0e1
	mov      r0, r4                   ; 02045E00 0400a0e1
	bl       Sub_02004F4C             ; 02045E04 50fcfeeb
	ldr      ip, [sp, #0x6c]          ; 02045E08 6cc09de5
	mov      r3, r6                   ; 02045E0C 0630a0e1
	mov      r0, sb                   ; 02045E10 0900a0e1
	mov      r1, r4                   ; 02045E14 0410a0e1
	mov      r2, r7                   ; 02045E18 0720a0e1
	stm      sp, {r5, ip}             ; 02045E1C 20108de8
	bl       Sub_02045B78             ; 02045E20 54ffffeb
	add      sp, sp, #0x48            ; 02045E24 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02045E28 f883bde8
	; ptr to string "%s_%d"
	.word    0x0214E1BC          ; 02045E2C


Format_02045E30::
; References strings: "%s_%d"
; arm at 0x02045E30, 0x60 bytes, class: format
; calls: Sub_02045ADC, Sub_02004F4C, Sub_02045BEC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02045E30 f8412de9
	sub      sp, sp, #0x44            ; 02045E34 44d04de2
	mov      r7, r1                   ; 02045E38 0170a0e1
	ldr      r1, [sp, #0x60]          ; 02045E3C 60109de5
	mov      r8, r0                   ; 02045E40 0080a0e1
	mov      r6, r2                   ; 02045E44 0260a0e1
	mov      r5, r3                   ; 02045E48 0350a0e1
	bl       Sub_02045ADC             ; 02045E4C 22ffffeb
	add      r4, sp, #4               ; 02045E50 04408de2
	mov      r3, r0                   ; 02045E54 0030a0e1
	; string "%s_%d"
	ldr      r1, [pc, #0x2c]          ; 02045E58 2c109fe5
	mov      r2, r7                   ; 02045E5C 0720a0e1
	mov      r0, r4                   ; 02045E60 0400a0e1
	bl       Sub_02004F4C             ; 02045E64 38fcfeeb
	ldr      ip, [sp, #0x60]          ; 02045E68 60c09de5
	mov      r0, r8                   ; 02045E6C 0800a0e1
	mov      r1, r4                   ; 02045E70 0410a0e1
	mov      r2, r6                   ; 02045E74 0620a0e1
	mov      r3, r5                   ; 02045E78 0530a0e1
	str      ip, [sp]                 ; 02045E7C 00c08de5
	bl       Sub_02045BEC             ; 02045E80 59ffffeb
	add      sp, sp, #0x44            ; 02045E84 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02045E88 f881bde8
	; ptr to string "%s_%d"
	.word    0x0214E1BC          ; 02045E8C


Memcpy_02045E90::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02045E90, 0x9C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02045E90 f0472de9
	ldrb     r5, [r0]                 ; 02045E94 0050d0e5
	mov      lr, #0                   ; 02045E98 00e0a0e3
	mov      r4, #1                   ; 02045E9C 0140a0e3
	and      r6, r5, #1               ; 02045EA0 016005e2
	mov      r3, lr                   ; 02045EA4 0e30a0e1
	mov      ip, r4                   ; 02045EA8 04c0a0e1
	mov      r1, lr                   ; 02045EAC 0e10a0e1
	mov      r2, r4                   ; 02045EB0 0420a0e1
.loc_02045EB4:
	add      r7, r0, r4               ; 02045EB4 047080e0
	ldrb     sl, [r7, #-1]            ; 02045EB8 01a057e5
	mov      r8, ip                   ; 02045EBC 0c80a0e1
	mov      sb, r2                   ; 02045EC0 0290a0e1
	cmp      sl, r5                   ; 02045EC4 05005ae1
	eor      sl, r4, sl               ; 02045EC8 0aa024e0
	and      sl, sl, #1               ; 02045ECC 01a00ae2
	eor      sl, lr, sl               ; 02045ED0 0aa02ee0
	movhs    r8, r3                   ; 02045ED4 0380a021
	cmp      r5, #0x4f                ; 02045ED8 4f0055e3
	movhs    sb, r1                   ; 02045EDC 0190a021
	eor      sl, r6, sl               ; 02045EE0 0aa026e0
	eor      sb, sl, sb               ; 02045EE4 09902ae0
	eors     lr, sb, r8               ; 02045EE8 08e039e0
	beq      .loc_02045EFC            ; 02045EEC 0200000a
	ldrb     r8, [r7]                 ; 02045EF0 0080d7e5
	tst      r8, #1                   ; 02045EF4 010018e3
	beq      .loc_02045F10            ; 02045EF8 0400000a
.loc_02045EFC:
	cmp      lr, #0                   ; 02045EFC 00005ee3
	ldrbeq   r7, [r7]                 ; 02045F00 0070d705
	andeq    r7, r7, #1               ; 02045F04 01700702
	cmpeq    r7, #1                   ; 02045F08 01005703
	bne      .loc_02045F18            ; 02045F0C 0100001a
.loc_02045F10:
	mov      r0, #0                   ; 02045F10 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02045F14 f087bde8
.loc_02045F18:
	add      r4, r4, #1               ; 02045F18 014084e2
	cmp      r4, #0x20                ; 02045F1C 200054e3
	blt      .loc_02045EB4            ; 02045F20 e3ffffba
	mov      r0, #1                   ; 02045F24 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02045F28 f087bde8


Timer_02045F2C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02045F2C, 0xF8 bytes, class: timer
; calls: Timer_020358B4, Thunk_0201E944, Sub_0201E910
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02045F2C f84f2de9
	mov      sl, r0                   ; 02045F30 00a0a0e1
	bl       Timer_020358B4           ; 02045F34 5ebeffeb
	bl       Thunk_0201E944           ; 02045F38 8162ffeb
	bl       Sub_0201E910             ; 02045F3C 7362ffeb
	ldr      r5, [pc, #0xd8]          ; 02045F40 d8509fe5
	lsr      r1, r0, #0x1f            ; 02045F44 a01fa0e1
	smull    r2, r4, r5, r0           ; 02045F48 9520c4e0
	mov      r8, #0                   ; 02045F4C 0080a0e3
	mov      r7, #1                   ; 02045F50 0170a0e3
	add      r4, r1, r4, asr #4       ; 02045F54 444281e0
	mov      r3, #0x5d                ; 02045F58 5d30a0e3
	smull    r1, r2, r3, r4           ; 02045F5C 9314c2e0
	sub      r4, r0, r1               ; 02045F60 014040e0
	add      r0, r4, #0x21            ; 02045F64 210084e2
	strb     r0, [sl]                 ; 02045F68 0000cae5
	mov      fp, r8                   ; 02045F6C 08b0a0e1
	mov      r6, r7                   ; 02045F70 0760a0e1
	mov      r4, r3                   ; 02045F74 0340a0e1
.loc_02045F78:
	add      sb, sl, r7               ; 02045F78 07908ae0
	ldrb     r3, [sb, #-1]            ; 02045F7C 013059e5
	ldrb     r0, [sl]                 ; 02045F80 0000dae5
	mov      r1, r6                   ; 02045F84 0610a0e1
	mov      r2, #1                   ; 02045F88 0120a0e3
	cmp      r3, r0                   ; 02045F8C 000053e1
	eor      r3, r7, r3               ; 02045F90 033027e0
	and      r3, r3, #1               ; 02045F94 013003e2
	movhs    r1, fp                   ; 02045F98 0b10a021
	cmp      r0, #0x4f                ; 02045F9C 4f0050e3
	and      r0, r0, #1               ; 02045FA0 010000e2
	eor      r3, r8, r3               ; 02045FA4 033028e0
	movhs    r2, #0                   ; 02045FA8 0020a023
	eor      r0, r0, r3               ; 02045FAC 030020e0
	eor      r0, r0, r2               ; 02045FB0 020020e0
	eor      r8, r0, r1               ; 02045FB4 018020e0
	bl       Sub_0201E910             ; 02045FB8 5462ffeb
	smull    r2, r3, r5, r0           ; 02045FBC 9520c3e0
	lsr      r1, r0, #0x1f            ; 02045FC0 a01fa0e1
	add      r3, r1, r3, asr #4       ; 02045FC4 433281e0
	smull    r1, r2, r4, r3           ; 02045FC8 9413c2e0
	sub      r3, r0, r1               ; 02045FCC 013040e0
	add      r0, r3, #0x21            ; 02045FD0 210083e2
	cmp      r8, #0                   ; 02045FD4 000058e3
	strb     r0, [sb]                 ; 02045FD8 0000c9e5
	beq      .loc_02045FEC            ; 02045FDC 0200000a
	ldrb     r0, [sb]                 ; 02045FE0 0000d9e5
	tst      r0, #1                   ; 02045FE4 010010e3
	beq      .loc_02046000            ; 02045FE8 0400000a
.loc_02045FEC:
	cmp      r8, #0                   ; 02045FEC 000058e3
	ldrbeq   r0, [sb]                 ; 02045FF0 0000d905
	andeq    r0, r0, #1               ; 02045FF4 01000002
	cmpeq    r0, #1                   ; 02045FF8 01005003
	bne      .loc_0204600C            ; 02045FFC 0200001a
.loc_02046000:
	ldrb     r0, [sb]                 ; 02046000 0000d9e5
	add      r0, r0, #1               ; 02046004 010080e2
	strb     r0, [sb]                 ; 02046008 0000c9e5
.loc_0204600C:
	add      r7, r7, #1               ; 0204600C 017087e2
	cmp      r7, #0x20                ; 02046010 200057e3
	blt      .loc_02045F78            ; 02046014 d7ffffba
	mov      r0, sl                   ; 02046018 0a00a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204601C f88fbde8
	.word    0x2C0B02C1          ; 02046020


Sub_02046024::
; References strings: "3b8dd8995f7c40a9a5c5b7dd5b481341"
; Uses multiply instructions
; Contains a loop
; arm at 0x02046024, 0x108 bytes
; calls: Strlen, Memcpy_02045E90, Sub_0201E910, MathSdivSoft, Thunk_0201C338
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02046024 f84f2de9
	mov      sl, r0                   ; 02046028 00a0a0e1
	; string "3b8dd8995f7c40a9a5c5b7dd5b481341"
	ldr      r0, [pc, #0xec]          ; 0204602C ec009fe5
	mov      sb, r1                   ; 02046030 0190a0e1
	bl       Strlen                   ; 02046034 6f62ffeb
	mov      r5, r0                   ; 02046038 0050a0e1
	mov      r0, sb                   ; 0204603C 0900a0e1
	bl       Memcpy_02045E90          ; 02046040 92ffffeb
	mov      fp, r0                   ; 02046044 00b0a0e1
	mov      r7, #0                   ; 02046048 0070a0e3
.loc_0204604C:
	cmp      fp, #0                   ; 0204604C 00005be3
	cmpne    r7, #0                   ; 02046050 00005713
	cmpne    r7, #0xd                 ; 02046054 0d005713
	bne      .loc_02046084            ; 02046058 0900001a
	bl       Sub_0201E910             ; 0204605C 2b62ffeb
	ldr      r1, [pc, #0xbc]          ; 02046060 bc109fe5
	lsr      r2, r0, #0x1f            ; 02046064 a02fa0e1
	smull    r3, r4, r1, r0           ; 02046068 9130c4e0
	add      r4, r2, r4, asr #4       ; 0204606C 444282e0
	mov      r1, #0x5d                ; 02046070 5d10a0e3
	smull    r2, r3, r1, r4           ; 02046074 9124c3e0
	sub      r4, r0, r2               ; 02046078 024040e0
	add      r0, r4, #0x21            ; 0204607C 210084e2
	b        .loc_02046108            ; 02046080 200000ea
.loc_02046084:
	cmp      r7, #1                   ; 02046084 010057e3
	cmpne    r7, #0xe                 ; 02046088 0e005713
	ldrsbeq  r4, [sb, r7]             ; 0204608C d7409901
	addne    r0, sb, r7               ; 02046090 07008910
	ldrb     r6, [sb, r7]             ; 02046094 0760d9e7
	ldrsbne  r4, [r0, #-1]            ; 02046098 d1405011
	mov      r1, r5                   ; 0204609C 0510a0e1
	add      r0, r7, r6               ; 020460A0 060087e0
	bl       MathSdivSoft             ; 020460A4 af77ffeb
	ldr      r0, [pc, #0x78]          ; 020460A8 78009fe5
	mov      r8, r1                   ; 020460AC 0180a0e1
	mul      r0, r7, r0               ; 020460B0 970000e0
	mul      r0, r4, r0               ; 020460B4 940000e0
	mov      r1, r5                   ; 020460B8 0510a0e1
	bl       MathSdivSoft             ; 020460BC a977ffeb
	; string "3b8dd8995f7c40a9a5c5b7dd5b481341"
	ldr      r0, [pc, #0x58]          ; 020460C0 58009fe5
	ldrsb    r3, [r0, r8]             ; 020460C4 d83090e1
	ldrsb    r2, [r0, r1]             ; 020460C8 d12090e1
	mla      r0, r7, r6, r3           ; 020460CC 973620e0
	lsr      r1, r0, #0x1f            ; 020460D0 a01fa0e1
	rsb      r0, r1, r0, lsl #27      ; 020460D4 800d61e0
	add      r0, r1, r0, ror #27      ; 020460D8 e00d81e0
	ldrb     r0, [sb, r0]             ; 020460DC 0000d9e7
	eor      r0, r0, r2               ; 020460E0 020020e0
	bl       Thunk_0201C338           ; 020460E4 9358ffeb
	ldr      r1, [pc, #0x34]          ; 020460E8 34109fe5
	smull    r2, r3, r1, r0           ; 020460EC 9120c3e0
	lsr      r1, r0, #0x1f            ; 020460F0 a01fa0e1
	add      r3, r1, r3, asr #4       ; 020460F4 433281e0
	mov      r1, #0x5d                ; 020460F8 5d10a0e3
	smull    r2, r3, r1, r3           ; 020460FC 9123c3e0
	sub      r3, r0, r2               ; 02046100 023040e0
	add      r0, r3, #0x21            ; 02046104 210083e2
.loc_02046108:
	strb     r0, [sl, r7]             ; 02046108 0700cae7
	add      r7, r7, #1               ; 0204610C 017087e2
	cmp      r7, #0x20                ; 02046110 200057e3
	blt      .loc_0204604C            ; 02046114 ccffffba
	mov      r0, sl                   ; 02046118 0a00a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204611C f88fbde8
	; ptr to string "3b8dd8995f7c40a9a5c5b7dd5b481341"
	.word    0x0214E1C4          ; 02046120
	.word    0x2C0B02C1          ; 02046124
	.word    0x00004647          ; 02046128


Strlen_0204612C::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0204612C, 0x34 bytes, class: strlen
; called from 2 known site(s)
	.arm
	mov      ip, #0                   ; 0204612C 00c0a0e3
.loc_02046130:
	cmp      ip, #0                   ; 02046130 00005ce3
	cmpne    ip, #0xd                 ; 02046134 0d005c13
	ldrbne   r3, [r0, ip]             ; 02046138 0c30d017
	ldrbne   r2, [r1, ip]             ; 0204613C 0c20d117
	cmpne    r3, r2                   ; 02046140 02005311
	movne    r0, #0                   ; 02046144 0000a013
	bxne     lr                       ; 02046148 1eff2f11
	add      ip, ip, #1               ; 0204614C 01c08ce2
	cmp      ip, #0x20                ; 02046150 20005ce3
	blt      .loc_02046130            ; 02046154 f5ffffba
	mov      r0, #1                   ; 02046158 0100a0e3
	bx       lr                       ; 0204615C 1eff2fe1


Sub_02046160::
; General logic (not yet identified)
; arm at 0x02046160, 0x2C bytes
; calls: Sub_02035FB4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02046160 38402de9
	mov      r4, r1                   ; 02046164 0140a0e1
	mov      r5, r0                   ; 02046168 0050a0e1
	mov      r0, r4                   ; 0204616C 0400a0e1
	bl       Sub_02035FB4             ; 02046170 8fbfffeb
	cmp      r0, #0                   ; 02046174 000050e3
	str      r0, [r5]                 ; 02046178 000085e5
	moveq    r0, #0                   ; 0204617C 0000a003
	strne    r4, [r5, #4]             ; 02046180 04408515
	movne    r0, #1                   ; 02046184 0100a013
	pop      {r3, r4, r5, pc}         ; 02046188 3880bde8


Sub_0204618C::
; Leaf function (calls nothing)
; arm at 0x0204618C, 0x10 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [r0, #4]             ; 0204618C 041090e5
	ldr      r0, [r0, #8]             ; 02046190 080090e5
	sub      r0, r1, r0               ; 02046194 000041e0
	bx       lr                       ; 02046198 1eff2fe1


Sub_0204619C::
; Leaf function (calls nothing)
; arm at 0x0204619C, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [r0, #8]             ; 0204619C 08c090e5
	ldr      r2, [r0]                 ; 020461A0 002090e5
	add      r3, ip, #1               ; 020461A4 01308ce2
	str      r3, [r0, #8]             ; 020461A8 083080e5
	strb     r1, [r2, ip]             ; 020461AC 0c10c2e7
	bx       lr                       ; 020461B0 1eff2fe1


Sub_020461B4::
; Leaf function (calls nothing)
; arm at 0x020461B4, 0x30 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [r0, #8]             ; 020461B4 08c090e5
	ldr      r2, [r0]                 ; 020461B8 002090e5
	add      r3, ip, #1               ; 020461BC 01308ce2
	str      r3, [r0, #8]             ; 020461C0 083080e5
	asr      r3, r1, #8               ; 020461C4 4134a0e1
	strb     r3, [r2, ip]             ; 020461C8 0c30c2e7
	ldr      ip, [r0, #8]             ; 020461CC 08c090e5
	ldr      r2, [r0]                 ; 020461D0 002090e5
	add      r3, ip, #1               ; 020461D4 01308ce2
	str      r3, [r0, #8]             ; 020461D8 083080e5
	strb     r1, [r2, ip]             ; 020461DC 0c10c2e7
	bx       lr                       ; 020461E0 1eff2fe1


Sub_020461E4::
; General logic (not yet identified)
; arm at 0x020461E4, 0x54 bytes
; calls: Strlen, Memcpy_0201C5C0
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020461E4 70402de9
	movs     r5, r1                   ; 020461E8 0150b0e1
	mov      r4, r2                   ; 020461EC 0240a0e1
	mov      r6, r0                   ; 020461F0 0060a0e1
	cmpne    r4, #0                   ; 020461F4 00005413
	popeq    {r4, r5, r6, pc}         ; 020461F8 7080bd08
	cmn      r4, #1                   ; 020461FC 010074e3
	bne      .loc_02046210            ; 02046200 0200001a
	mov      r0, r5                   ; 02046204 0500a0e1
	bl       Strlen                   ; 02046208 fa61ffeb
	mov      r4, r0                   ; 0204620C 0040a0e1
.loc_02046210:
	ldr      r3, [r6]                 ; 02046210 003096e5
	ldr      r0, [r6, #8]             ; 02046214 080096e5
	mov      r1, r5                   ; 02046218 0510a0e1
	mov      r2, r4                   ; 0204621C 0420a0e1
	add      r0, r3, r0               ; 02046220 000083e0
	bl       Memcpy_0201C5C0          ; 02046224 e558ffeb
	ldr      r0, [r6, #8]             ; 02046228 080096e5
	add      r0, r0, r4               ; 0204622C 040080e0
	str      r0, [r6, #8]             ; 02046230 080086e5
	pop      {r4, r5, r6, pc}         ; 02046234 7080bde8


Sub_02046238::
; General logic (not yet identified)
; arm at 0x02046238, 0x44 bytes
; calls: Memcpy_0201C5E0
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02046238 38402de9
	mov      r4, r0                   ; 0204623C 0040a0e1
	cmn      r1, #1                   ; 02046240 010071e3
	mov      r5, r2                   ; 02046244 0250a0e1
	ldreq    r0, [r4, #8]             ; 02046248 08009405
	ldr      r2, [r4, #8]             ; 0204624C 082094e5
	subeq    r1, r0, r5               ; 02046250 05104000
	ldr      r0, [r4]                 ; 02046254 000094e5
	sub      r2, r2, r1               ; 02046258 012042e0
	add      r0, r0, r1               ; 0204625C 010080e0
	add      r1, r0, r5               ; 02046260 051080e0
	sub      r2, r2, r5               ; 02046264 052042e0
	bl       Memcpy_0201C5E0          ; 02046268 dc58ffeb
	ldr      r0, [r4, #8]             ; 0204626C 080094e5
	sub      r0, r0, r5               ; 02046270 050040e0
	str      r0, [r4, #8]             ; 02046274 080084e5
	pop      {r3, r4, r5, pc}         ; 02046278 3880bde8


Sub_0204627C::
; General logic (not yet identified)
; arm at 0x0204627C, 0x68 bytes
; calls: Sub_020493B8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204627C 10402de9
	movs     r4, r0                   ; 02046280 0040b0e1
	moveq    r0, #1                   ; 02046284 0100a003
	popeq    {r4, pc}                 ; 02046288 1080bd08
	ldr      r2, [r4, #0x24]          ; 0204628C 242094e5
	cmp      r2, #0                   ; 02046290 000052e3
	moveq    r0, #1                   ; 02046294 0100a003
	popeq    {r4, pc}                 ; 02046298 1080bd08
	ldr      r1, [r4, #0x1c]          ; 0204629C 1c1094e5
	add      r1, r1, #1               ; 020462A0 011081e2
	str      r1, [r4, #0x1c]          ; 020462A4 1c1084e5
	blx      r2                       ; 020462A8 32ff2fe1
	ldr      r1, [r4, #0x1c]          ; 020462AC 1c1094e5
	ldr      r0, [r4, #0x14]          ; 020462B0 140094e5
	sub      r1, r1, #1               ; 020462B4 011041e2
	str      r1, [r4, #0x1c]          ; 020462B8 1c1084e5
	cmp      r0, #0                   ; 020462BC 000050e3
	beq      .loc_020462DC            ; 020462C0 0500000a
	cmp      r1, #0                   ; 020462C4 000051e3
	bne      .loc_020462DC            ; 020462C8 0300001a
	mov      r0, r4                   ; 020462CC 0400a0e1
	bl       Sub_020493B8             ; 020462D0 380c00eb
	mov      r0, #0                   ; 020462D4 0000a0e3
	pop      {r4, pc}                 ; 020462D8 1080bde8
.loc_020462DC:
	mov      r0, #1                   ; 020462DC 0100a0e3
	pop      {r4, pc}                 ; 020462E0 1080bde8


Sub_020462E4::
; General logic (not yet identified)
; arm at 0x020462E4, 0xE0 bytes
; calls: Sub_020493B8
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020462E4 30402de9
	sub      sp, sp, #0xc             ; 020462E8 0cd04de2
	mov      r4, r1                   ; 020462EC 0140a0e1
	movs     r5, r0                   ; 020462F0 0050b0e1
	cmpne    r4, #0                   ; 020462F4 00005413
	addeq    sp, sp, #0xc             ; 020462F8 0cd08d02
	moveq    r0, #1                   ; 020462FC 0100a003
	popeq    {r4, r5, pc}             ; 02046300 3080bd08
	ldr      r0, [r5, #0x20]          ; 02046304 200095e5
	cmp      r0, #0                   ; 02046308 000050e3
	addeq    sp, sp, #0xc             ; 0204630C 0cd08d02
	moveq    r0, #1                   ; 02046310 0100a003
	popeq    {r4, r5, pc}             ; 02046314 3080bd08
	ldr      r1, [r5, #0x1c]          ; 02046318 1c1095e5
	ldr      r0, [sp, #0x20]          ; 0204631C 20009de5
	add      r1, r1, #1               ; 02046320 011081e2
	cmp      r0, #0                   ; 02046324 000050e3
	ldrne    r0, [sp, #0x1c]          ; 02046328 1c009d15
	str      r1, [r5, #0x1c]          ; 0204632C 1c1085e5
	ldr      ip, [r4, #0x24]          ; 02046330 24c094e5
	cmpne    r0, #0                   ; 02046334 00005013
	moveq    r0, #0                   ; 02046338 0000a003
	streq    r0, [sp, #0x1c]          ; 0204633C 1c008d05
	streq    r0, [sp, #0x20]          ; 02046340 20008d05
	add      ip, ip, #1               ; 02046344 01c08ce2
	ldr      r0, [sp, #0x18]          ; 02046348 18009de5
	str      ip, [r4, #0x24]          ; 0204634C 24c084e5
	str      r0, [sp]                 ; 02046350 00008de5
	ldr      r1, [sp, #0x1c]          ; 02046354 1c109de5
	ldr      r0, [sp, #0x20]          ; 02046358 20009de5
	str      r1, [sp, #4]             ; 0204635C 04108de5
	str      r0, [sp, #8]             ; 02046360 08008de5
	ldr      ip, [r5, #0x20]          ; 02046364 20c095e5
	mov      r0, r5                   ; 02046368 0500a0e1
	mov      r1, r4                   ; 0204636C 0410a0e1
	blx      ip                       ; 02046370 3cff2fe1
	ldr      r0, [r5, #0x1c]          ; 02046374 1c0095e5
	sub      r0, r0, #1               ; 02046378 010040e2
	str      r0, [r5, #0x1c]          ; 0204637C 1c0085e5
	ldr      r0, [r4, #0x24]          ; 02046380 240094e5
	sub      r0, r0, #1               ; 02046384 010040e2
	str      r0, [r4, #0x24]          ; 02046388 240084e5
	ldr      r0, [r5, #0x14]          ; 0204638C 140095e5
	cmp      r0, #0                   ; 02046390 000050e3
	beq      .loc_020463B8            ; 02046394 0700000a
	ldr      r0, [r5, #0x1c]          ; 02046398 1c0095e5
	cmp      r0, #0                   ; 0204639C 000050e3
	bne      .loc_020463B8            ; 020463A0 0400001a
	mov      r0, r5                   ; 020463A4 0500a0e1
	bl       Sub_020493B8             ; 020463A8 020c00eb
	add      sp, sp, #0xc             ; 020463AC 0cd08de2
	mov      r0, #0                   ; 020463B0 0000a0e3
	pop      {r4, r5, pc}             ; 020463B4 3080bde8
.loc_020463B8:
	mov      r0, #1                   ; 020463B8 0100a0e3
	add      sp, sp, #0xc             ; 020463BC 0cd08de2
	pop      {r4, r5, pc}             ; 020463C0 3080bde8


Sub_020463C4::
; General logic (not yet identified)
; arm at 0x020463C4, 0xA8 bytes
; calls: Sub_020493B8
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 020463C4 10402de9
	movs     r4, r0                   ; 020463C8 0040b0e1
	moveq    r0, #1                   ; 020463CC 0100a003
	popeq    {r4, pc}                 ; 020463D0 1080bd08
	ldr      r0, [r4, #0x28]          ; 020463D4 280094e5
	str      r1, [r4, #0x18]          ; 020463D8 181084e5
	cmp      r0, #0                   ; 020463DC 000050e3
	moveq    r0, #1                   ; 020463E0 0100a003
	popeq    {r4, pc}                 ; 020463E4 1080bd08
	ldr      r0, [r4, #0x24]          ; 020463E8 240094e5
	cmp      r3, #0                   ; 020463EC 000053e3
	add      r0, r0, #1               ; 020463F0 010080e2
	str      r0, [r4, #0x24]          ; 020463F4 240084e5
	ldr      lr, [r4, #8]             ; 020463F8 08e094e5
	cmpne    r2, #0                   ; 020463FC 00005213
	ldr      ip, [lr, #0x1c]          ; 02046400 1cc09ee5
	moveq    r2, #0                   ; 02046404 0020a003
	add      ip, ip, #1               ; 02046408 01c08ce2
	str      ip, [lr, #0x1c]          ; 0204640C 1cc08ee5
	ldr      ip, [r4, #0x28]          ; 02046410 28c094e5
	moveq    r3, r2                   ; 02046414 0230a001
	mov      r0, r4                   ; 02046418 0400a0e1
	blx      ip                       ; 0204641C 3cff2fe1
	ldr      r0, [r4, #0x24]          ; 02046420 240094e5
	ldr      r1, [r4, #8]             ; 02046424 081094e5
	sub      r0, r0, #1               ; 02046428 010040e2
	str      r0, [r4, #0x24]          ; 0204642C 240084e5
	ldr      r0, [r1, #0x1c]          ; 02046430 1c0091e5
	sub      r0, r0, #1               ; 02046434 010040e2
	str      r0, [r1, #0x1c]          ; 02046438 1c0081e5
	ldr      r0, [r4, #8]             ; 0204643C 080094e5
	ldr      r1, [r0, #0x14]          ; 02046440 141090e5
	cmp      r1, #0                   ; 02046444 000051e3
	beq      .loc_02046464            ; 02046448 0500000a
	ldr      r1, [r0, #0x1c]          ; 0204644C 1c1090e5
	cmp      r1, #0                   ; 02046450 000051e3
	bne      .loc_02046464            ; 02046454 0200001a
	bl       Sub_020493B8             ; 02046458 d60b00eb
	mov      r0, #0                   ; 0204645C 0000a0e3
	pop      {r4, pc}                 ; 02046460 1080bde8
.loc_02046464:
	mov      r0, #1                   ; 02046464 0100a0e3
	pop      {r4, pc}                 ; 02046468 1080bde8


Sub_0204646C::
; General logic (not yet identified)
; arm at 0x0204646C, 0xA4 bytes
; calls: Sub_020493B8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0204646C 10402de9
	movs     r4, r0                   ; 02046470 0040b0e1
	moveq    r0, #1                   ; 02046474 0100a003
	popeq    {r4, pc}                 ; 02046478 1080bd08
	ldr      r0, [r4, #0x2c]          ; 0204647C 2c0094e5
	cmp      r0, #0                   ; 02046480 000050e3
	moveq    r0, #1                   ; 02046484 0100a003
	popeq    {r4, pc}                 ; 02046488 1080bd08
	ldr      r0, [r4, #0x24]          ; 0204648C 240094e5
	cmp      r2, #0                   ; 02046490 000052e3
	add      r0, r0, #1               ; 02046494 010080e2
	str      r0, [r4, #0x24]          ; 02046498 240084e5
	ldr      lr, [r4, #8]             ; 0204649C 08e094e5
	cmpne    r1, #0                   ; 020464A0 00005113
	ldr      ip, [lr, #0x1c]          ; 020464A4 1cc09ee5
	moveq    r1, #0                   ; 020464A8 0010a003
	add      ip, ip, #1               ; 020464AC 01c08ce2
	str      ip, [lr, #0x1c]          ; 020464B0 1cc08ee5
	ldr      ip, [r4, #0x2c]          ; 020464B4 2cc094e5
	moveq    r2, r1                   ; 020464B8 0120a001
	mov      r0, r4                   ; 020464BC 0400a0e1
	blx      ip                       ; 020464C0 3cff2fe1
	ldr      r0, [r4, #0x24]          ; 020464C4 240094e5
	ldr      r1, [r4, #8]             ; 020464C8 081094e5
	sub      r0, r0, #1               ; 020464CC 010040e2
	str      r0, [r4, #0x24]          ; 020464D0 240084e5
	ldr      r0, [r1, #0x1c]          ; 020464D4 1c0091e5
	sub      r0, r0, #1               ; 020464D8 010040e2
	str      r0, [r1, #0x1c]          ; 020464DC 1c0081e5
	ldr      r0, [r4, #8]             ; 020464E0 080094e5
	ldr      r1, [r0, #0x14]          ; 020464E4 141090e5
	cmp      r1, #0                   ; 020464E8 000051e3
	beq      .loc_02046508            ; 020464EC 0500000a
	ldr      r1, [r0, #0x1c]          ; 020464F0 1c1090e5
	cmp      r1, #0                   ; 020464F4 000051e3
	bne      .loc_02046508            ; 020464F8 0200001a
	bl       Sub_020493B8             ; 020464FC ad0b00eb
	mov      r0, #0                   ; 02046500 0000a0e3
	pop      {r4, pc}                 ; 02046504 1080bde8
.loc_02046508:
	mov      r0, #1                   ; 02046508 0100a0e3
	pop      {r4, pc}                 ; 0204650C 1080bde8


Sub_02046510::
; General logic (not yet identified)
; arm at 0x02046510, 0x90 bytes
; calls: Sub_020493B8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02046510 10402de9
	movs     r4, r0                   ; 02046514 0040b0e1
	moveq    r0, #1                   ; 02046518 0100a003
	popeq    {r4, pc}                 ; 0204651C 1080bd08
	ldr      r2, [r4, #0x30]          ; 02046520 302094e5
	cmp      r2, #0                   ; 02046524 000052e3
	moveq    r0, #1                   ; 02046528 0100a003
	popeq    {r4, pc}                 ; 0204652C 1080bd08
	ldr      r2, [r4, #0x24]          ; 02046530 242094e5
	ldr      r3, [r4, #8]             ; 02046534 083094e5
	add      r2, r2, #1               ; 02046538 012082e2
	str      r2, [r4, #0x24]          ; 0204653C 242084e5
	ldr      r2, [r3, #0x1c]          ; 02046540 1c2093e5
	add      r2, r2, #1               ; 02046544 012082e2
	str      r2, [r3, #0x1c]          ; 02046548 1c2083e5
	ldr      r2, [r4, #0x30]          ; 0204654C 302094e5
	blx      r2                       ; 02046550 32ff2fe1
	ldr      r0, [r4, #0x24]          ; 02046554 240094e5
	ldr      r1, [r4, #8]             ; 02046558 081094e5
	sub      r0, r0, #1               ; 0204655C 010040e2
	str      r0, [r4, #0x24]          ; 02046560 240084e5
	ldr      r0, [r1, #0x1c]          ; 02046564 1c0091e5
	sub      r0, r0, #1               ; 02046568 010040e2
	str      r0, [r1, #0x1c]          ; 0204656C 1c0081e5
	ldr      r0, [r4, #8]             ; 02046570 080094e5
	ldr      r1, [r0, #0x14]          ; 02046574 141090e5
	cmp      r1, #0                   ; 02046578 000051e3
	beq      .loc_02046598            ; 0204657C 0500000a
	ldr      r1, [r0, #0x1c]          ; 02046580 1c1090e5
	cmp      r1, #0                   ; 02046584 000051e3
	bne      .loc_02046598            ; 02046588 0200001a
	bl       Sub_020493B8             ; 0204658C 890b00eb
	mov      r0, #0                   ; 02046590 0000a0e3
	pop      {r4, pc}                 ; 02046594 1080bde8
.loc_02046598:
	mov      r0, #1                   ; 02046598 0100a0e3
	pop      {r4, pc}                 ; 0204659C 1080bde8


Sub_020465A0::
; General logic (not yet identified)
; arm at 0x020465A0, 0x90 bytes
; calls: Sub_020493B8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020465A0 10402de9
	movs     r4, r0                   ; 020465A4 0040b0e1
	moveq    r0, #1                   ; 020465A8 0100a003
	popeq    {r4, pc}                 ; 020465AC 1080bd08
	ldr      r2, [r4, #0x34]          ; 020465B0 342094e5
	cmp      r2, #0                   ; 020465B4 000052e3
	moveq    r0, #1                   ; 020465B8 0100a003
	popeq    {r4, pc}                 ; 020465BC 1080bd08
	ldr      r2, [r4, #0x24]          ; 020465C0 242094e5
	ldr      r3, [r4, #8]             ; 020465C4 083094e5
	add      r2, r2, #1               ; 020465C8 012082e2
	str      r2, [r4, #0x24]          ; 020465CC 242084e5
	ldr      r2, [r3, #0x1c]          ; 020465D0 1c2093e5
	add      r2, r2, #1               ; 020465D4 012082e2
	str      r2, [r3, #0x1c]          ; 020465D8 1c2083e5
	ldr      r2, [r4, #0x34]          ; 020465DC 342094e5
	blx      r2                       ; 020465E0 32ff2fe1
	ldr      r0, [r4, #0x24]          ; 020465E4 240094e5
	ldr      r1, [r4, #8]             ; 020465E8 081094e5
	sub      r0, r0, #1               ; 020465EC 010040e2
	str      r0, [r4, #0x24]          ; 020465F0 240084e5
	ldr      r0, [r1, #0x1c]          ; 020465F4 1c0091e5
	sub      r0, r0, #1               ; 020465F8 010040e2
	str      r0, [r1, #0x1c]          ; 020465FC 1c0081e5
	ldr      r0, [r4, #8]             ; 02046600 080094e5
	ldr      r1, [r0, #0x14]          ; 02046604 141090e5
	cmp      r1, #0                   ; 02046608 000051e3
	beq      .loc_02046628            ; 0204660C 0500000a
	ldr      r1, [r0, #0x1c]          ; 02046610 1c1090e5
	cmp      r1, #0                   ; 02046614 000051e3
	bne      .loc_02046628            ; 02046618 0200001a
	bl       Sub_020493B8             ; 0204661C 650b00eb
	mov      r0, #0                   ; 02046620 0000a0e3
	pop      {r4, pc}                 ; 02046624 1080bde8
.loc_02046628:
	mov      r0, #1                   ; 02046628 0100a0e3
	pop      {r4, pc}                 ; 0204662C 1080bde8


Sub_02046630::
; General logic (not yet identified)
; arm at 0x02046630, 0xC8 bytes
; calls: ArrayGetElement, Sub_020493B8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02046630 f8402de9
	movs     r7, r0                   ; 02046634 0070b0e1
	mov      r6, r1                   ; 02046638 0160a0e1
	mov      r5, r2                   ; 0204663C 0250a0e1
	mov      r4, r3                   ; 02046640 0340a0e1
	moveq    r0, #1                   ; 02046644 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02046648 f880bd08
	ldr      r0, [r7, #0x98]          ; 0204664C 980097e5
	bl       ArrayGetElement          ; 02046650 68b5ffeb
	cmp      r0, #0                   ; 02046654 000050e3
	moveq    r0, #1                   ; 02046658 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0204665C f880bd08
	ldr      r1, [r7, #0x24]          ; 02046660 241097e5
	cmp      r4, #0                   ; 02046664 000054e3
	add      r1, r1, #1               ; 02046668 011081e2
	str      r1, [r7, #0x24]          ; 0204666C 241087e5
	ldr      r3, [r7, #8]             ; 02046670 083097e5
	cmpne    r5, #0                   ; 02046674 00005513
	ldr      r2, [r3, #0x1c]          ; 02046678 1c2093e5
	ldr      r1, [sp, #0x18]          ; 0204667C 18109de5
	add      r2, r2, #1               ; 02046680 012082e2
	str      r2, [r3, #0x1c]          ; 02046684 1c2083e5
	moveq    r5, #0                   ; 02046688 0050a003
	str      r1, [sp]                 ; 0204668C 00108de5
	moveq    r4, r5                   ; 02046690 0540a001
	ldr      ip, [r0]                 ; 02046694 00c090e5
	mov      r0, r7                   ; 02046698 0700a0e1
	mov      r1, r6                   ; 0204669C 0610a0e1
	mov      r2, r5                   ; 020466A0 0520a0e1
	mov      r3, r4                   ; 020466A4 0430a0e1
	blx      ip                       ; 020466A8 3cff2fe1
	ldr      r0, [r7, #0x24]          ; 020466AC 240097e5
	ldr      r1, [r7, #8]             ; 020466B0 081097e5
	sub      r0, r0, #1               ; 020466B4 010040e2
	str      r0, [r7, #0x24]          ; 020466B8 240087e5
	ldr      r0, [r1, #0x1c]          ; 020466BC 1c0091e5
	sub      r0, r0, #1               ; 020466C0 010040e2
	str      r0, [r1, #0x1c]          ; 020466C4 1c0081e5
	ldr      r0, [r7, #8]             ; 020466C8 080097e5
	ldr      r1, [r0, #0x14]          ; 020466CC 141090e5
	cmp      r1, #0                   ; 020466D0 000051e3
	beq      .loc_020466F0            ; 020466D4 0500000a
	ldr      r1, [r0, #0x1c]          ; 020466D8 1c1090e5
	cmp      r1, #0                   ; 020466DC 000051e3
	bne      .loc_020466F0            ; 020466E0 0200001a
	bl       Sub_020493B8             ; 020466E4 330b00eb
	mov      r0, #0                   ; 020466E8 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020466EC f880bde8
.loc_020466F0:
	mov      r0, #1                   ; 020466F0 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020466F4 f880bde8


Sub_020466F8::
; General logic (not yet identified)
; arm at 0x020466F8, 0xC8 bytes
; calls: ArrayGetElement, Sub_020493B8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020466F8 f8402de9
	movs     r7, r0                   ; 020466FC 0070b0e1
	mov      r6, r1                   ; 02046700 0160a0e1
	mov      r5, r2                   ; 02046704 0250a0e1
	mov      r4, r3                   ; 02046708 0340a0e1
	moveq    r0, #1                   ; 0204670C 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02046710 f880bd08
	ldr      r0, [r7, #0x9c]          ; 02046714 9c0097e5
	bl       ArrayGetElement          ; 02046718 36b5ffeb
	cmp      r0, #0                   ; 0204671C 000050e3
	moveq    r0, #1                   ; 02046720 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02046724 f880bd08
	ldr      r1, [r7, #0x24]          ; 02046728 241097e5
	cmp      r4, #0                   ; 0204672C 000054e3
	add      r1, r1, #1               ; 02046730 011081e2
	str      r1, [r7, #0x24]          ; 02046734 241087e5
	ldr      r3, [r7, #8]             ; 02046738 083097e5
	cmpne    r5, #0                   ; 0204673C 00005513
	ldr      r2, [r3, #0x1c]          ; 02046740 1c2093e5
	ldr      r1, [sp, #0x18]          ; 02046744 18109de5
	add      r2, r2, #1               ; 02046748 012082e2
	str      r2, [r3, #0x1c]          ; 0204674C 1c2083e5
	moveq    r5, #0                   ; 02046750 0050a003
	str      r1, [sp]                 ; 02046754 00108de5
	moveq    r4, r5                   ; 02046758 0540a001
	ldr      ip, [r0]                 ; 0204675C 00c090e5
	mov      r0, r7                   ; 02046760 0700a0e1
	mov      r1, r6                   ; 02046764 0610a0e1
	mov      r2, r5                   ; 02046768 0520a0e1
	mov      r3, r4                   ; 0204676C 0430a0e1
	blx      ip                       ; 02046770 3cff2fe1
	ldr      r0, [r7, #0x24]          ; 02046774 240097e5
	ldr      r1, [r7, #8]             ; 02046778 081097e5
	sub      r0, r0, #1               ; 0204677C 010040e2
	str      r0, [r7, #0x24]          ; 02046780 240087e5
	ldr      r0, [r1, #0x1c]          ; 02046784 1c0091e5
	sub      r0, r0, #1               ; 02046788 010040e2
	str      r0, [r1, #0x1c]          ; 0204678C 1c0081e5
	ldr      r0, [r7, #8]             ; 02046790 080097e5
	ldr      r1, [r0, #0x14]          ; 02046794 141090e5
	cmp      r1, #0                   ; 02046798 000051e3
	beq      .loc_020467B8            ; 0204679C 0500000a
	ldr      r1, [r0, #0x1c]          ; 020467A0 1c1090e5
	cmp      r1, #0                   ; 020467A4 000051e3
	bne      .loc_020467B8            ; 020467A8 0200001a
	bl       Sub_020493B8             ; 020467AC 010b00eb
	mov      r0, #0                   ; 020467B0 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020467B4 f880bde8
.loc_020467B8:
	mov      r0, #1                   ; 020467B8 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020467BC f880bde8


Sub_020467C0::
; General logic (not yet identified)
; arm at 0x020467C0, 0xEC bytes
; calls: Sub_020493B8
; called from 4 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020467C0 30402de9
	sub      sp, sp, #0xc             ; 020467C4 0cd04de2
	movs     r5, r0                   ; 020467C8 0050b0e1
	mov      r4, r1                   ; 020467CC 0140a0e1
	addeq    sp, sp, #0xc             ; 020467D0 0cd08d02
	moveq    r0, #1                   ; 020467D4 0100a003
	popeq    {r4, r5, pc}             ; 020467D8 3080bd08
	ldr      r0, [sp, #0x24]          ; 020467DC 24009de5
	cmp      r0, #0                   ; 020467E0 000050e3
	ldrne    ip, [r5, #0x28]          ; 020467E4 28c09515
	ldreq    ip, [r5, #0x2c]          ; 020467E8 2cc09505
	cmp      ip, #0                   ; 020467EC 00005ce3
	addeq    sp, sp, #0xc             ; 020467F0 0cd08d02
	moveq    r0, #1                   ; 020467F4 0100a003
	popeq    {r4, r5, pc}             ; 020467F8 3080bd08
	ldr      r0, [sp, #0x20]          ; 020467FC 20009de5
	ldr      r1, [sp, #0x18]          ; 02046800 18109de5
	cmp      r0, #0                   ; 02046804 000050e3
	ldrne    r0, [sp, #0x1c]          ; 02046808 1c009d15
	cmpne    r0, #0                   ; 0204680C 00005013
	moveq    r0, #0                   ; 02046810 0000a003
	streq    r0, [sp, #0x20]          ; 02046814 20008d05
	streq    r0, [sp, #0x1c]          ; 02046818 1c008d05
	ldr      r0, [r5, #0x1c]          ; 0204681C 1c0095e5
	cmp      r4, #0                   ; 02046820 000054e3
	add      r0, r0, #1               ; 02046824 010080e2
	str      r0, [r5, #0x1c]          ; 02046828 1c0085e5
	ldrne    r0, [r4, #0x24]          ; 0204682C 24009415
	ldr      lr, [sp, #0x20]          ; 02046830 20e09de5
	addne    r0, r0, #1               ; 02046834 01008012
	strne    r0, [r4, #0x24]          ; 02046838 24008415
	str      r1, [sp]                 ; 0204683C 00108de5
	ldr      r0, [sp, #0x1c]          ; 02046840 1c009de5
	mov      r1, r4                   ; 02046844 0410a0e1
	str      r0, [sp, #4]             ; 02046848 04008de5
	mov      r0, r5                   ; 0204684C 0500a0e1
	str      lr, [sp, #8]             ; 02046850 08e08de5
	blx      ip                       ; 02046854 3cff2fe1
	ldr      r0, [r5, #0x1c]          ; 02046858 1c0095e5
	cmp      r4, #0                   ; 0204685C 000054e3
	sub      r0, r0, #1               ; 02046860 010040e2
	str      r0, [r5, #0x1c]          ; 02046864 1c0085e5
	ldrne    r0, [r4, #0x24]          ; 02046868 24009415
	subne    r0, r0, #1               ; 0204686C 01004012
	strne    r0, [r4, #0x24]          ; 02046870 24008415
	ldr      r0, [r5, #0x14]          ; 02046874 140095e5
	cmp      r0, #0                   ; 02046878 000050e3
	beq      .loc_020468A0            ; 0204687C 0700000a
	ldr      r0, [r5, #0x1c]          ; 02046880 1c0095e5
	cmp      r0, #0                   ; 02046884 000050e3
	bne      .loc_020468A0            ; 02046888 0400001a
	mov      r0, r5                   ; 0204688C 0500a0e1
	bl       Sub_020493B8             ; 02046890 c80a00eb
	add      sp, sp, #0xc             ; 02046894 0cd08de2
	mov      r0, #0                   ; 02046898 0000a0e3
	pop      {r4, r5, pc}             ; 0204689C 3080bde8
.loc_020468A0:
	mov      r0, #1                   ; 020468A0 0100a0e3
	add      sp, sp, #0xc             ; 020468A4 0cd08de2
	pop      {r4, r5, pc}             ; 020468A8 3080bde8


Sub_020468AC::
; General logic (not yet identified)
; arm at 0x020468AC, 0x9C bytes
; calls: Sub_020493B8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020468AC 38402de9
	ldr      r4, [sp, #0x14]          ; 020468B0 14409de5
	movs     r5, r0                   ; 020468B4 0050b0e1
	mov      r0, #0                   ; 020468B8 0000a0e3
	str      r0, [r4]                 ; 020468BC 000084e5
	moveq    r0, #1                   ; 020468C0 0100a003
	popeq    {r3, r4, r5, pc}         ; 020468C4 3880bd08
	ldr      r0, [r5, #0x30]          ; 020468C8 300095e5
	cmp      r0, #0                   ; 020468CC 000050e3
	moveq    r0, #1                   ; 020468D0 0100a003
	popeq    {r3, r4, r5, pc}         ; 020468D4 3880bd08
	ldr      r0, [sp, #0x10]          ; 020468D8 10009de5
	ldr      ip, [r5, #0x1c]          ; 020468DC 1cc095e5
	cmp      r0, #0                   ; 020468E0 000050e3
	cmpne    r3, #0                   ; 020468E4 00005313
	moveq    r3, #0                   ; 020468E8 0030a003
	streq    r3, [sp, #0x10]          ; 020468EC 10308d05
	add      ip, ip, #1               ; 020468F0 01c08ce2
	ldr      r0, [sp, #0x10]          ; 020468F4 10009de5
	str      ip, [r5, #0x1c]          ; 020468F8 1cc085e5
	str      r0, [sp]                 ; 020468FC 00008de5
	ldr      ip, [r5, #0x30]          ; 02046900 30c095e5
	mov      r0, r5                   ; 02046904 0500a0e1
	blx      ip                       ; 02046908 3cff2fe1
	str      r0, [r4]                 ; 0204690C 000084e5
	ldr      r1, [r5, #0x1c]          ; 02046910 1c1095e5
	ldr      r0, [r5, #0x14]          ; 02046914 140095e5
	sub      r1, r1, #1               ; 02046918 011041e2
	str      r1, [r5, #0x1c]          ; 0204691C 1c1085e5
	cmp      r0, #0                   ; 02046920 000050e3
	beq      .loc_02046940            ; 02046924 0500000a
	cmp      r1, #0                   ; 02046928 000051e3
	bne      .loc_02046940            ; 0204692C 0300001a
	mov      r0, r5                   ; 02046930 0500a0e1
	bl       Sub_020493B8             ; 02046934 9f0a00eb
	mov      r0, #0                   ; 02046938 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0204693C 3880bde8
.loc_02046940:
	mov      r0, #1                   ; 02046940 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02046944 3880bde8


Sub_02046948::
; General logic (not yet identified)
; arm at 0x02046948, 0x30 bytes
; calls: Sub_02049414
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02046948 10402de9
	mov      r4, r1                   ; 0204694C 0140a0e1
	bl       Sub_02049414             ; 02046950 af0a00eb
	cmp      r0, #0                   ; 02046954 000050e3
	popne    {r4, pc}                 ; 02046958 1080bd18
	ldr      r1, [r4]                 ; 0204695C 001094e5
	mov      r0, #0                   ; 02046960 0000a0e3
	str      r0, [r1, #0xc]           ; 02046964 0c0081e5
	ldr      r1, [r4]                 ; 02046968 001094e5
	mov      r2, #1                   ; 0204696C 0120a0e3
	str      r2, [r1, #0x10]          ; 02046970 102081e5
	pop      {r4, pc}                 ; 02046974 1080bde8


Sub_02046978::
; General logic (not yet identified)
; arm at 0x02046978, 0x30 bytes
; calls: Sub_02049414
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02046978 10402de9
	mov      r4, r1                   ; 0204697C 0140a0e1
	bl       Sub_02049414             ; 02046980 a30a00eb
	cmp      r0, #0                   ; 02046984 000050e3
	popne    {r4, pc}                 ; 02046988 1080bd18
	ldr      r0, [r4]                 ; 0204698C 000094e5
	mov      r1, #2                   ; 02046990 0210a0e3
	str      r1, [r0, #0xc]           ; 02046994 0c1080e5
	ldr      r1, [r4]                 ; 02046998 001094e5
	mov      r0, #0                   ; 0204699C 0000a0e3
	str      r0, [r1, #0x10]          ; 020469A0 100081e5
	pop      {r4, pc}                 ; 020469A4 1080bde8


Sub_020469A8::
; General logic (not yet identified)
; arm at 0x020469A8, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020469A8 0f002de9


Sub_020469AC::
; General logic (not yet identified)
; arm at 0x020469AC, 0xA8 bytes
; calls: Sub_02049C08, Sub_02035FB4, Memcpy_0201C5C0, Timer_02045F2C, Sub_02046024, Timer_020489D8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020469AC 70402de9
	sub      sp, sp, #0x20            ; 020469B0 20d04de2
	mov      r6, r0                   ; 020469B4 0060a0e1
	add      r0, sp, #0x34            ; 020469B8 34008de2
	add      r1, sp, #0x38            ; 020469BC 38108de2
	mov      r5, r3                   ; 020469C0 0350a0e1
	bl       Sub_02049C08             ; 020469C4 8f0c00eb
	ldr      r0, [sp, #0x38]          ; 020469C8 38009de5
	cmp      r0, #0                   ; 020469CC 000050e3
	ble      .loc_02046A08            ; 020469D0 0c0000da
	bl       Sub_02035FB4             ; 020469D4 76bdffeb
	cmp      r0, #0                   ; 020469D8 000050e3
	str      r0, [r6, #0x38]          ; 020469DC 380086e5
	addeq    sp, sp, #0x20            ; 020469E0 20d08d02
	moveq    r0, #1                   ; 020469E4 0100a003
	popeq    {r4, r5, r6, lr}         ; 020469E8 7040bd08
	addeq    sp, sp, #0x10            ; 020469EC 10d08d02
	bxeq     lr                       ; 020469F0 1eff2f01
	ldr      r1, [sp, #0x34]          ; 020469F4 34109de5
	ldr      r2, [sp, #0x38]          ; 020469F8 38209de5
	bl       Memcpy_0201C5C0          ; 020469FC ef56ffeb
	ldr      r0, [sp, #0x38]          ; 02046A00 38009de5
	str      r0, [r6, #0x3c]          ; 02046A04 3c0086e5
.loc_02046A08:
	cmp      r5, #0                   ; 02046A08 000055e3
	addne    r4, r6, #0x28            ; 02046A0C 28408612
	ldmne    r5, {r0, r1, r2, r3}     ; 02046A10 0f009518
	stmne    r4, {r0, r1, r2, r3}     ; 02046A14 0f008418
	add      r4, sp, #0               ; 02046A18 00408de2
	mov      r0, r4                   ; 02046A1C 0400a0e1
	bl       Timer_02045F2C           ; 02046A20 41fdffeb
	mov      r1, r4                   ; 02046A24 0410a0e1
	add      r0, r6, #0x68            ; 02046A28 680086e2
	bl       Sub_02046024             ; 02046A2C 7cfdffeb
	mov      r0, r6                   ; 02046A30 0600a0e1
	mov      r1, r4                   ; 02046A34 0410a0e1
	bl       Timer_020489D8           ; 02046A38 e60700eb
	mov      r0, #0                   ; 02046A3C 0000a0e3
	str      r0, [r6, #0xc]           ; 02046A40 0c0086e5
	add      sp, sp, #0x20            ; 02046A44 20d08de2
	pop      {r4, r5, r6, lr}         ; 02046A48 7040bde8
	add      sp, sp, #0x10            ; 02046A4C 10d08de2
	bx       lr                       ; 02046A50 1eff2fe1


Timer_02046A54::
; General logic (not yet identified)
; arm at 0x02046A54, 0x5C bytes, class: timer
; calls: Timer_02048B60
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02046A54 38402de9
	mov      r5, r0                   ; 02046A58 0050a0e1
	ldr      r2, [r5, #0x14]          ; 02046A5C 142095e5
	mov      r4, r1                   ; 02046A60 0140a0e1
	cmp      r2, #0                   ; 02046A64 000052e3
	movne    r0, #0                   ; 02046A68 0000a013
	strne    r0, [r5, #0x14]          ; 02046A6C 14008515
	popne    {r3, r4, r5, pc}         ; 02046A70 3880bd18
	ldr      r1, [r5, #0xc]           ; 02046A74 0c1095e5
	mov      r2, #0                   ; 02046A78 0020a0e3
	cmp      r1, #4                   ; 02046A7C 040051e3
	str      r2, [r5, #0x14]          ; 02046A80 142085e5
	movne    r0, r2                   ; 02046A84 0200a011
	popne    {r3, r4, r5, pc}         ; 02046A88 3880bd18
	bl       Timer_02048B60           ; 02046A8C 330800eb
	mov      r0, #5                   ; 02046A90 0500a0e3
	cmp      r4, #0                   ; 02046A94 000054e3
	str      r0, [r5, #0xc]           ; 02046A98 0c0085e5
	addne    ip, r5, #0x28            ; 02046A9C 28c08512
	ldmne    r4, {r0, r1, r2, r3}     ; 02046AA0 0f009418
	stmne    ip, {r0, r1, r2, r3}     ; 02046AA4 0f008c18
	mov      r0, #1                   ; 02046AA8 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02046AAC 3880bde8


Timer_02046AB0::
; General logic (not yet identified)
; arm at 0x02046AB0, 0x4 bytes, class: timer
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02046AB0 0f002de9


Timer_02046AB4::
; General logic (not yet identified)
; arm at 0x02046AB4, 0x54 bytes, class: timer
; calls: Sub_02049C08, Timer_02048BC4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02046AB4 10402de9
	mov      r4, r0                   ; 02046AB8 0040a0e1
	ldr      r0, [r4, #0xc]           ; 02046ABC 0c0094e5
	mov      r1, #0                   ; 02046AC0 0010a0e3
	str      r1, [r4, #0x14]          ; 02046AC4 141084e5
	cmp      r0, #4                   ; 02046AC8 040050e3
	popne    {r4, lr}                 ; 02046ACC 1040bd18
	addne    sp, sp, #0x10            ; 02046AD0 10d08d12
	bxne     lr                       ; 02046AD4 1eff2f11
	add      r0, sp, #0xc             ; 02046AD8 0c008de2
	add      r1, sp, #0x10            ; 02046ADC 10108de2
	bl       Sub_02049C08             ; 02046AE0 480c00eb
	ldr      r1, [sp, #0xc]           ; 02046AE4 0c109de5
	ldr      r2, [sp, #0x10]          ; 02046AE8 10209de5
	mov      r0, r4                   ; 02046AEC 0400a0e1
	bl       Timer_02048BC4           ; 02046AF0 330800eb
	mov      r0, #6                   ; 02046AF4 0600a0e3
	str      r0, [r4, #0xc]           ; 02046AF8 0c0084e5
	pop      {r4, lr}                 ; 02046AFC 1040bde8
	add      sp, sp, #0x10            ; 02046B00 10d08de2
	bx       lr                       ; 02046B04 1eff2fe1


Timer_02046B08::
; General logic (not yet identified)
; arm at 0x02046B08, 0x48 bytes, class: timer
; calls: Sub_02049704, Timer_020358B4
; called from 5 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02046B08 18402de9
	sub      sp, sp, #4               ; 02046B0C 04d04de2
	mov      r4, r0                   ; 02046B10 0040a0e1
	str      r2, [sp]                 ; 02046B14 00208de5
	mov      r3, r1                   ; 02046B18 0130a0e1
	ldrh     r2, [r4, #4]             ; 02046B1C b420d4e1
	ldr      r0, [r4, #8]             ; 02046B20 080094e5
	ldr      r1, [r4]                 ; 02046B24 001094e5
	bl       Sub_02049704             ; 02046B28 f50a00eb
	cmp      r0, #0                   ; 02046B2C 000050e3
	addeq    sp, sp, #4               ; 02046B30 04d08d02
	moveq    r0, #0                   ; 02046B34 0000a003
	popeq    {r3, r4, pc}             ; 02046B38 1880bd08
	bl       Timer_020358B4           ; 02046B3C 5cbbffeb
	str      r0, [r4, #0x88]          ; 02046B40 880084e5
	mov      r0, #1                   ; 02046B44 0100a0e3
	add      sp, sp, #4               ; 02046B48 04d08de2
	pop      {r3, r4, pc}             ; 02046B4C 1880bde8


Timer_02046B50::
; General logic (not yet identified)
; arm at 0x02046B50, 0xA4 bytes, class: timer
; calls: Sub_02048F94, Sub_02046D88, Sub_020463C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02046B50 38402de9
	mov      r4, r0                   ; 02046B54 0040a0e1
	ldr      r2, [r4, #0xc]           ; 02046B58 0c2094e5
	cmp      r2, #5                   ; 02046B5C 050052e3
	bge      .loc_02046BE8            ; 02046B60 200000aa
	ldr      r0, [r4, #0x10]          ; 02046B64 100094e5
	mov      r3, #0                   ; 02046B68 0030a0e3
	cmp      r0, #0                   ; 02046B6C 000050e3
	beq      .loc_02046B90            ; 02046B70 0600000a
	ldr      r2, [r4, #0x20]          ; 02046B74 202094e5
	cmp      r2, #0                   ; 02046B78 000052e3
	beq      .loc_02046BAC            ; 02046B7C 0a00000a
	ldr      r0, [r4, #0x1c]          ; 02046B80 1c0094e5
	sub      r0, r1, r0               ; 02046B84 000041e0
	cmp      r0, r2                   ; 02046B88 020050e1
	b        .loc_02046BA8            ; 02046B8C 050000ea
.loc_02046B90:
	cmp      r2, #4                   ; 02046B90 040052e3
	bge      .loc_02046BAC            ; 02046B94 040000aa
	ldr      r2, [r4, #0x1c]          ; 02046B98 1c2094e5
	ldr      r0, [pc, #0x4c]          ; 02046B9C 4c009fe5
	sub      r1, r1, r2               ; 02046BA0 021041e0
	cmp      r1, r0                   ; 02046BA4 000051e1
.loc_02046BA8:
	movhi    r3, #1                   ; 02046BA8 0130a083
.loc_02046BAC:
	cmp      r3, #0                   ; 02046BAC 000053e3
	beq      .loc_02046BE8            ; 02046BB0 0c00000a
	mov      r0, r4                   ; 02046BB4 0400a0e1
	bl       Sub_02048F94             ; 02046BB8 f50800eb
	mov      r0, r4                   ; 02046BBC 0400a0e1
	bl       Sub_02046D88             ; 02046BC0 700000eb
	mov      r5, #0                   ; 02046BC4 0050a0e3
	mov      r0, r4                   ; 02046BC8 0400a0e1
	mov      r2, r5                   ; 02046BCC 0520a0e1
	mov      r3, r5                   ; 02046BD0 0530a0e1
	mov      r1, #6                   ; 02046BD4 0610a0e3
	bl       Sub_020463C4             ; 02046BD8 f9fdffeb
	cmp      r0, #0                   ; 02046BDC 000050e3
	moveq    r0, r5                   ; 02046BE0 0500a001
	popeq    {r3, r4, r5, pc}         ; 02046BE4 3880bd08
.loc_02046BE8:
	mov      r0, #1                   ; 02046BE8 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02046BEC 3880bde8
	.word    0x0000EA60          ; 02046BF0


Timer_02046BF4::
; Contains a loop
; arm at 0x02046BF4, 0x6C bytes, class: timer
; calls: ArrayGetCount, ArrayGetElement, Timer_02049038
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02046BF4 f8402de9
	mov      r7, r0                   ; 02046BF8 0070a0e1
	ldr      r0, [r7, #0x60]          ; 02046BFC 600097e5
	mov      r6, r1                   ; 02046C00 0160a0e1
	bl       ArrayGetCount            ; 02046C04 f9b3ffeb
	mov      r5, r0                   ; 02046C08 0050a0e1
	cmp      r5, #0                   ; 02046C0C 000055e3
	mov      r4, #0                   ; 02046C10 0040a0e3
	ble      .loc_02046C58            ; 02046C14 0f0000da
.loc_02046C18:
	ldr      r0, [r7, #0x60]          ; 02046C18 600097e5
	mov      r1, r4                   ; 02046C1C 0410a0e1
	bl       ArrayGetElement          ; 02046C20 f4b3ffeb
	mov      r1, r0                   ; 02046C24 0010a0e1
	ldr      r0, [r1, #0xc]           ; 02046C28 0c0091e5
	sub      r0, r6, r0               ; 02046C2C 000046e0
	cmp      r0, #0x3e8               ; 02046C30 fa0f50e3
	bls      .loc_02046C4C            ; 02046C34 0400009a
	mov      r0, r7                   ; 02046C38 0700a0e1
	bl       Timer_02049038           ; 02046C3C fd0800eb
	cmp      r0, #0                   ; 02046C40 000050e3
	moveq    r0, #0                   ; 02046C44 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02046C48 f880bd08
.loc_02046C4C:
	add      r4, r4, #1               ; 02046C4C 014084e2
	cmp      r4, r5                   ; 02046C50 050054e1
	blt      .loc_02046C18            ; 02046C54 efffffba
.loc_02046C58:
	mov      r0, #1                   ; 02046C58 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02046C5C f880bde8


Timer_02046C60::
; General logic (not yet identified)
; arm at 0x02046C60, 0x3C bytes, class: timer
; calls: Timer_02048E0C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02046C60 08402de9
	ldr      r2, [r0, #0x90]          ; 02046C64 902090e5
	cmp      r2, #0                   ; 02046C68 000052e3
	moveq    r0, #1                   ; 02046C6C 0100a003
	popeq    {r3, pc}                 ; 02046C70 0880bd08
	ldr      r2, [r0, #0x94]          ; 02046C74 942090e5
	sub      r1, r1, r2               ; 02046C78 021041e0
	cmp      r1, #0x64                ; 02046C7C 640051e3
	bls      .loc_02046C94            ; 02046C80 0300009a
	bl       Timer_02048E0C           ; 02046C84 600800eb
	cmp      r0, #0                   ; 02046C88 000050e3
	moveq    r0, #0                   ; 02046C8C 0000a003
	popeq    {r3, pc}                 ; 02046C90 0880bd08
.loc_02046C94:
	mov      r0, #1                   ; 02046C94 0100a0e3
	pop      {r3, pc}                 ; 02046C98 0880bde8


Timer_02046C9C::
; General logic (not yet identified)
; arm at 0x02046C9C, 0x34 bytes, class: timer
; calls: Timer_02048CA8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02046C9C 08402de9
	ldr      r3, [r0, #0x88]          ; 02046CA0 883090e5
	ldr      r2, [pc, #0x20]          ; 02046CA4 20209fe5
	sub      r1, r1, r3               ; 02046CA8 031041e0
	cmp      r1, r2                   ; 02046CAC 020051e1
	bls      .loc_02046CC4            ; 02046CB0 0300009a
	bl       Timer_02048CA8           ; 02046CB4 fb0700eb
	cmp      r0, #0                   ; 02046CB8 000050e3
	moveq    r0, #0                   ; 02046CBC 0000a003
	popeq    {r3, pc}                 ; 02046CC0 0880bd08
.loc_02046CC4:
	mov      r0, #1                   ; 02046CC4 0100a0e3
	pop      {r3, pc}                 ; 02046CC8 0880bde8
	.word    0x00007530          ; 02046CCC


Timer_02046CD0::
; General logic (not yet identified)
; arm at 0x02046CD0, 0x68 bytes, class: timer
; calls: Timer_02046B50, Timer_02046C9C, Timer_02046BF4, Timer_02046C60
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02046CD0 38402de9
	mov      r5, r0                   ; 02046CD4 0050a0e1
	mov      r4, r1                   ; 02046CD8 0140a0e1
	bl       Timer_02046B50           ; 02046CDC 9bffffeb
	cmp      r0, #0                   ; 02046CE0 000050e3
	moveq    r0, #0                   ; 02046CE4 0000a003
	popeq    {r3, r4, r5, pc}         ; 02046CE8 3880bd08
	mov      r0, r5                   ; 02046CEC 0500a0e1
	mov      r1, r4                   ; 02046CF0 0410a0e1
	bl       Timer_02046C9C           ; 02046CF4 e8ffffeb
	cmp      r0, #0                   ; 02046CF8 000050e3
	moveq    r0, #0                   ; 02046CFC 0000a003
	popeq    {r3, r4, r5, pc}         ; 02046D00 3880bd08
	mov      r0, r5                   ; 02046D04 0500a0e1
	mov      r1, r4                   ; 02046D08 0410a0e1
	bl       Timer_02046BF4           ; 02046D0C b8ffffeb
	cmp      r0, #0                   ; 02046D10 000050e3
	moveq    r0, #0                   ; 02046D14 0000a003
	popeq    {r3, r4, r5, pc}         ; 02046D18 3880bd08
	mov      r0, r5                   ; 02046D1C 0500a0e1
	mov      r1, r4                   ; 02046D20 0410a0e1
	bl       Timer_02046C60           ; 02046D24 cdffffeb
	cmp      r0, #0                   ; 02046D28 000050e3
	movne    r0, #1                   ; 02046D2C 0100a013
	moveq    r0, #0                   ; 02046D30 0000a003
	pop      {r3, r4, r5, pc}         ; 02046D34 3880bde8


Sub_02046D38::
; General logic (not yet identified)
; arm at 0x02046D38, 0x50 bytes
; calls: Sub_02046D88, Sub_02048F94, Sub_02046510, Sub_02049640, Timer_02048C44
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02046D38 10402de9
	mov      r4, r0                   ; 02046D3C 0040a0e1
	cmp      r1, #0                   ; 02046D40 000051e3
	beq      .loc_02046D78            ; 02046D44 0b00000a
	ldr      r1, [r4, #0xc]           ; 02046D48 0c1094e5
	cmp      r1, #7                   ; 02046D4C 070051e3
	popge    {r4, pc}                 ; 02046D50 1080bda8
	bl       Sub_02046D88             ; 02046D54 0b0000eb
	mov      r0, r4                   ; 02046D58 0400a0e1
	bl       Sub_02048F94             ; 02046D5C 8c0800eb
	mov      r0, r4                   ; 02046D60 0400a0e1
	mov      r1, #0                   ; 02046D64 0010a0e3
	bl       Sub_02046510             ; 02046D68 e8fdffeb
	mov      r0, r4                   ; 02046D6C 0400a0e1
	bl       Sub_02049640             ; 02046D70 320a00eb
	pop      {r4, pc}                 ; 02046D74 1080bde8
.loc_02046D78:
	mov      r1, #6                   ; 02046D78 0610a0e3
	str      r1, [r4, #0xc]           ; 02046D7C 0c1084e5
	bl       Timer_02048C44           ; 02046D80 af0700eb
	pop      {r4, pc}                 ; 02046D84 1080bde8


Sub_02046D88::
; General logic (not yet identified)
; arm at 0x02046D88, 0x4 bytes
; called from 5 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02046D88 0f002de9


Sub_02046D8C::
; General logic (not yet identified)
; arm at 0x02046D8C, 0x5C bytes
; calls: Sub_020341AC, Sub_02033C24
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02046D8C 10402de9
	ldr      r1, [sp, #8]             ; 02046D90 08109de5
	ldr      r0, [r1, #0xc]           ; 02046D94 0c0091e5
	cmp      r0, #7                   ; 02046D98 070050e3
	popeq    {r4, lr}                 ; 02046D9C 1040bd08
	addeq    sp, sp, #0x10            ; 02046DA0 10d08d02
	bxeq     lr                       ; 02046DA4 1eff2f01
	mov      r0, #7                   ; 02046DA8 0700a0e3
	str      r0, [r1, #0xc]           ; 02046DAC 0c0081e5
	ldr      r0, [sp, #8]             ; 02046DB0 08009de5
	add      r4, sp, #8               ; 02046DB4 08408de2
	ldr      r0, [r0, #8]             ; 02046DB8 080090e5
	mov      r1, r4                   ; 02046DBC 0410a0e1
	ldr      r0, [r0, #0xc]           ; 02046DC0 0c0090e5
	bl       Sub_020341AC             ; 02046DC4 f8b4ffeb
	ldr      r0, [sp, #8]             ; 02046DC8 08009de5
	mov      r1, r4                   ; 02046DCC 0410a0e1
	ldr      r0, [r0, #8]             ; 02046DD0 080090e5
	ldr      r0, [r0, #0x10]          ; 02046DD4 100090e5
	bl       Sub_02033C24             ; 02046DD8 91b3ffeb
	pop      {r4, lr}                 ; 02046DDC 1040bde8
	add      sp, sp, #0x10            ; 02046DE0 10d08de2
	bx       lr                       ; 02046DE4 1eff2fe1


Sub_02046DE8::
; General logic (not yet identified)
; arm at 0x02046DE8, 0x84 bytes
; calls: Sub_02035FE4, Sub_02033BA8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02046DE8 10402de9
	mov      r4, r0                   ; 02046DEC 0040a0e1
	ldr      r0, [r4, #0x38]          ; 02046DF0 380094e5
	cmp      r0, #0                   ; 02046DF4 000050e3
	beq      .loc_02046E00            ; 02046DF8 0000000a
	bl       Sub_02035FE4             ; 02046DFC 78bcffeb
.loc_02046E00:
	ldr      r0, [r4, #0x44]          ; 02046E00 440094e5
	cmp      r0, #0                   ; 02046E04 000050e3
	beq      .loc_02046E10            ; 02046E08 0000000a
	bl       Sub_02035FE4             ; 02046E0C 74bcffeb
.loc_02046E10:
	ldr      r0, [r4, #0x50]          ; 02046E10 500094e5
	cmp      r0, #0                   ; 02046E14 000050e3
	beq      .loc_02046E20            ; 02046E18 0000000a
	bl       Sub_02035FE4             ; 02046E1C 70bcffeb
.loc_02046E20:
	ldr      r0, [r4, #0x5c]          ; 02046E20 5c0094e5
	cmp      r0, #0                   ; 02046E24 000050e3
	beq      .loc_02046E30            ; 02046E28 0000000a
	bl       Sub_02033BA8             ; 02046E2C 5db3ffeb
.loc_02046E30:
	ldr      r0, [r4, #0x60]          ; 02046E30 600094e5
	cmp      r0, #0                   ; 02046E34 000050e3
	beq      .loc_02046E40            ; 02046E38 0000000a
	bl       Sub_02033BA8             ; 02046E3C 59b3ffeb
.loc_02046E40:
	ldr      r0, [r4, #0x98]          ; 02046E40 980094e5
	cmp      r0, #0                   ; 02046E44 000050e3
	beq      .loc_02046E50            ; 02046E48 0000000a
	bl       Sub_02033BA8             ; 02046E4C 55b3ffeb
.loc_02046E50:
	ldr      r0, [r4, #0x9c]          ; 02046E50 9c0094e5
	cmp      r0, #0                   ; 02046E54 000050e3
	beq      .loc_02046E60            ; 02046E58 0000000a
	bl       Sub_02033BA8             ; 02046E5C 51b3ffeb
.loc_02046E60:
	mov      r0, r4                   ; 02046E60 0400a0e1
	bl       Sub_02035FE4             ; 02046E64 5ebcffeb
	pop      {r4, pc}                 ; 02046E68 1080bde8


Sub_02046E6C::
; General logic (not yet identified)
; arm at 0x02046E6C, 0x24 bytes
; calls: Sub_02049170
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02046E6C 08402de9
	sub      sp, sp, #8               ; 02046E70 08d04de2
	ldr      lr, [sp, #0x10]          ; 02046E74 10e09de5
	mov      ip, #0                   ; 02046E78 00c0a0e3
	str      lr, [sp]                 ; 02046E7C 00e08de5
	str      ip, [sp, #4]             ; 02046E80 04c08de5
	bl       Sub_02049170             ; 02046E84 b90800eb
	add      sp, sp, #8               ; 02046E88 08d08de2
	pop      {r3, pc}                 ; 02046E8C 0880bde8


Sub_02046E90::
; General logic (not yet identified)
; arm at 0x02046E90, 0x18 bytes
; calls: Sub_0204719C, Sub_020493B8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02046E90 10402de9
	mov      r4, r0                   ; 02046E94 0040a0e1
	bl       Sub_0204719C             ; 02046E98 bf0000eb
	mov      r0, r4                   ; 02046E9C 0400a0e1
	bl       Sub_020493B8             ; 02046EA0 440900eb
	pop      {r4, pc}                 ; 02046EA4 1080bde8


Timer_02046EA8::
; General logic (not yet identified)
; arm at 0x02046EA8, 0x30 bytes, class: timer
; calls: Sub_02048638, Timer_02049970, Sub_020499AC
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02046EA8 10402de9
	mov      r4, r0                   ; 02046EAC 0040a0e1
	bl       Sub_02048638             ; 02046EB0 e00500eb
	cmp      r0, #0                   ; 02046EB4 000050e3
	popeq    {r4, pc}                 ; 02046EB8 1080bd08
	mov      r0, r4                   ; 02046EBC 0400a0e1
	bl       Timer_02049970           ; 02046EC0 aa0a00eb
	cmp      r0, #0                   ; 02046EC4 000050e3
	popeq    {r4, pc}                 ; 02046EC8 1080bd08
	mov      r0, r4                   ; 02046ECC 0400a0e1
	bl       Sub_020499AC             ; 02046ED0 b50a00eb
	pop      {r4, pc}                 ; 02046ED4 1080bde8


Thunk_02046ED8::
; Thunk/veneer: forwards control to another routine
; arm at 0x02046ED8, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02046ED8 00c09fe5
	bx       ip                       ; 02046EDC 1cff2fe1
	; func pointer -> Thunk_020493FC
	.word    0x020493FC          ; 02046EE0


Thunk_02046EE4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02046EE4, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02046EE4 00c09fe5
	bx       ip                       ; 02046EE8 1cff2fe1
	; func pointer -> Timer_02046A54
	.word    0x02046A54          ; 02046EEC


Thunk_02046EF0::
; Thunk/veneer: forwards control to another routine
; arm at 0x02046EF0, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02046EF0 00c09fe5
	bx       ip                       ; 02046EF4 1cff2fe1
	; func pointer -> Timer_02046AB0
	.word    0x02046AB0          ; 02046EF8


Sub_02046EFC::
; Contains a loop
; arm at 0x02046EFC, 0x17C bytes
; calls: Sub_02049AC4, Sub_02046948, Sub_020469A8, Sub_02049640, Timer_02046EA8, Thunk_020358DC
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02046EFC f0432de9
	sub      sp, sp, #0xc             ; 02046F00 0cd04de2
	mov      r6, r0                   ; 02046F04 0060a0e1
	mov      r5, r1                   ; 02046F08 0150a0e1
	mov      r0, r2                   ; 02046F0C 0200a0e1
	add      r1, sp, #4               ; 02046F10 04108de2
	add      r2, sp, #0               ; 02046F14 00208de2
	mov      r4, r3                   ; 02046F18 0340a0e1
	bl       Sub_02049AC4             ; 02046F1C e80a00eb
	cmp      r0, #0                   ; 02046F20 000050e3
	ldrne    r2, [sp, #4]             ; 02046F24 04209d15
	cmpne    r2, #0                   ; 02046F28 00005213
	ldrhne   r3, [sp]                 ; 02046F2C b030dd11
	cmpne    r3, #0                   ; 02046F30 00005313
	addeq    sp, sp, #0xc             ; 02046F34 0cd08d02
	moveq    r0, #4                   ; 02046F38 0400a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02046F3C f083bd08
	lsr      r1, r2, #0x18            ; 02046F40 221ca0e1
	lsr      r0, r2, #8               ; 02046F44 2204a0e1
	lsl      r7, r2, #8               ; 02046F48 0274a0e1
	and      r1, r1, #0xff            ; 02046F4C ff1001e2
	and      r0, r0, #0xff00          ; 02046F50 ff0c00e2
	lsl      r8, r2, #0x18            ; 02046F54 028ca0e1
	orr      r0, r1, r0               ; 02046F58 000081e1
	and      r7, r7, #0xff0000        ; 02046F5C ff7807e2
	and      r1, r8, #0xff000000      ; 02046F60 ff1408e2
	orr      r0, r7, r0               ; 02046F64 000087e1
	orr      r0, r1, r0               ; 02046F68 000081e1
	and      r0, r0, #0xe0000000      ; 02046F6C 0e0200e2
	cmp      r0, #0xe0000000          ; 02046F70 0e0250e3
	addeq    sp, sp, #0xc             ; 02046F74 0cd08d02
	moveq    r0, #4                   ; 02046F78 0400a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02046F7C f083bd08
	add      r1, sp, #8               ; 02046F80 08108de2
	mov      r0, r6                   ; 02046F84 0600a0e1
	bl       Sub_02046948             ; 02046F88 6efeffeb
	cmp      r0, #0                   ; 02046F8C 000050e3
	addne    sp, sp, #0xc             ; 02046F90 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 02046F94 f083bd18
	ldr      r1, [sp, #0x2c]          ; 02046F98 2c109de5
	ldr      r0, [sp, #8]             ; 02046F9C 08009de5
	ldr      r2, [sp, #0x28]          ; 02046FA0 28209de5
	str      r1, [r0, #0x20]          ; 02046FA4 201080e5
	ldr      r0, [sp, #8]             ; 02046FA8 08009de5
	ldr      r3, [sp, #0x30]          ; 02046FAC 30309de5
	mov      r1, r4                   ; 02046FB0 0410a0e1
	bl       Sub_020469A8             ; 02046FB4 7bfeffeb
	movs     r4, r0                   ; 02046FB8 0040b0e1
	beq      .loc_02046FD4            ; 02046FBC 0400000a
	ldr      r0, [sp, #8]             ; 02046FC0 08009de5
	bl       Sub_02049640             ; 02046FC4 9d0900eb
	add      sp, sp, #0xc             ; 02046FC8 0cd08de2
	mov      r0, r4                   ; 02046FCC 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02046FD0 f083bde8
.loc_02046FD4:
	ldr      r0, [sp, #0x34]          ; 02046FD4 34009de5
	cmp      r0, #0                   ; 02046FD8 000050e3
	bne      .loc_02046FF8            ; 02046FDC 0500001a
	cmp      r5, #0                   ; 02046FE0 000055e3
	ldrne    r0, [sp, #8]             ; 02046FE4 08009d15
	add      sp, sp, #0xc             ; 02046FE8 0cd08de2
	strne    r0, [r5]                 ; 02046FEC 00008515
	mov      r0, #0                   ; 02046FF0 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02046FF4 f083bde8
.loc_02046FF8:
	ldr      r1, [sp, #8]             ; 02046FF8 08109de5
	mov      r8, #1                   ; 02046FFC 0180a0e3
	ldr      r0, [r1, #0x24]          ; 02047000 240091e5
	mov      r7, #0                   ; 02047004 0070a0e3
	add      r0, r0, #1               ; 02047008 010080e2
	str      r0, [r1, #0x24]          ; 0204700C 240081e5
	mov      r4, r8                   ; 02047010 0840a0e1
.loc_02047014:
	mov      r0, r6                   ; 02047014 0600a0e1
	bl       Timer_02046EA8           ; 02047018 a2ffffeb
	ldr      r0, [sp, #8]             ; 0204701C 08009de5
	mov      sb, r8                   ; 02047020 0890a0e1
	ldr      r0, [r0, #0xc]           ; 02047024 0c0090e5
	cmp      r0, #5                   ; 02047028 050050e3
	movlt    sb, r7                   ; 0204702C 0790a0b1
	cmp      sb, #0                   ; 02047030 000059e3
	bne      .loc_02047040            ; 02047034 0100001a
	mov      r0, r4                   ; 02047038 0400a0e1
	bl       Thunk_020358DC           ; 0204703C 26baffeb
.loc_02047040:
	cmp      sb, #0                   ; 02047040 000059e3
	beq      .loc_02047014            ; 02047044 f2ffff0a
	ldr      r1, [sp, #8]             ; 02047048 08109de5
	ldr      r0, [r1, #0x24]          ; 0204704C 240091e5
	sub      r0, r0, #1               ; 02047050 010040e2
	str      r0, [r1, #0x24]          ; 02047054 240081e5
	ldr      r1, [sp, #8]             ; 02047058 08109de5
	ldr      r0, [r1, #0xc]           ; 0204705C 0c0091e5
	cmp      r0, #5                   ; 02047060 050050e3
	streq    r1, [r5]                 ; 02047064 00108505
	ldr      r0, [sp, #8]             ; 02047068 08009de5
	ldr      r0, [r0, #0x18]          ; 0204706C 180090e5
	add      sp, sp, #0xc             ; 02047070 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02047074 f083bde8


Sub_02047078::
; General logic (not yet identified)
; arm at 0x02047078, 0x4 bytes
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02047078 0f002de9


Timer_0204707C::
; General logic (not yet identified)
; arm at 0x0204707C, 0x100 bytes, class: timer
; calls: Sub_02049C08, ArrayGetCount, Sub_02046630, Timer_020490BC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204707C 38402de9
	sub      sp, sp, #8               ; 02047080 08d04de2
	mov      r5, r0                   ; 02047084 0050a0e1
	ldr      r0, [r5, #0xc]           ; 02047088 0c0095e5
	mov      r4, r3                   ; 0204708C 0340a0e1
	cmp      r0, #5                   ; 02047090 050050e3
	addne    sp, sp, #8               ; 02047094 08d08d12
	movne    r0, #8                   ; 02047098 0800a013
	popne    {r3, r4, r5, lr}         ; 0204709C 3840bd18
	addne    sp, sp, #0x10            ; 020470A0 10d08d12
	bxne     lr                       ; 020470A4 1eff2f11
	add      r0, sp, #0x1c            ; 020470A8 1c008de2
	add      r1, sp, #0x20            ; 020470AC 20108de2
	bl       Sub_02049C08             ; 020470B0 d40a00eb
	cmp      r4, #0                   ; 020470B4 000054e3
	beq      .loc_0204710C            ; 020470B8 1300000a
	ldr      ip, [r5, #8]             ; 020470BC 08c095e5
	ldr      r0, [ip, #0x40]          ; 020470C0 40009ce5
	cmp      r0, #2                   ; 020470C4 020050e3
	bne      .loc_0204710C            ; 020470C8 0f00001a
	ldr      r0, [sp, #0x1c]          ; 020470CC 1c009de5
	add      r3, sp, #4               ; 020470D0 04308de2
	ldrb     r2, [r0]                 ; 020470D4 0020d0e5
	ldrb     r1, [r0, #1]             ; 020470D8 0110d0e5
	ldr      r0, [ip, #0x44]          ; 020470DC 44009ce5
	strb     r2, [r3]                 ; 020470E0 0020c3e5
	strb     r1, [r3, #1]             ; 020470E4 0110c3e5
	ldrh     r1, [sp, #4]             ; 020470E8 b410dde1
	ldr      r2, [sp, #0x20]          ; 020470EC 20209de5
	add      r0, r1, r0               ; 020470F0 000081e0
	cmp      r2, r0                   ; 020470F4 000052e1
	addne    sp, sp, #8               ; 020470F8 08d08d12
	movne    r0, #9                   ; 020470FC 0900a013
	popne    {r3, r4, r5, lr}         ; 02047100 3840bd18
	addne    sp, sp, #0x10            ; 02047104 10d08d12
	bxne     lr                       ; 02047108 1eff2f11
.loc_0204710C:
	ldr      r0, [r5, #0x98]          ; 0204710C 980095e5
	bl       ArrayGetCount            ; 02047110 b6b2ffeb
	cmp      r0, #0                   ; 02047114 000050e3
	beq      .loc_0204714C            ; 02047118 0b00000a
	str      r4, [sp]                 ; 0204711C 00408de5
	mov      r4, #0                   ; 02047120 0040a0e3
	ldr      r2, [sp, #0x1c]          ; 02047124 1c209de5
	ldr      r3, [sp, #0x20]          ; 02047128 20309de5
	mov      r0, r5                   ; 0204712C 0500a0e1
	mov      r1, r4                   ; 02047130 0410a0e1
	bl       Sub_02046630             ; 02047134 3dfdffeb
	add      sp, sp, #8               ; 02047138 08d08de2
	mov      r0, r4                   ; 0204713C 0400a0e1
	pop      {r3, r4, r5, lr}         ; 02047140 3840bde8
	add      sp, sp, #0x10            ; 02047144 10d08de2
	bx       lr                       ; 02047148 1eff2fe1
.loc_0204714C:
	ldr      r1, [sp, #0x1c]          ; 0204714C 1c109de5
	ldr      r2, [sp, #0x20]          ; 02047150 20209de5
	mov      r0, r5                   ; 02047154 0500a0e1
	mov      r3, r4                   ; 02047158 0430a0e1
	bl       Timer_020490BC           ; 0204715C d60700eb
	cmp      r0, #0                   ; 02047160 000050e3
	movne    r0, #0                   ; 02047164 0000a013
	moveq    r0, #0xa                 ; 02047168 0a00a003
	add      sp, sp, #8               ; 0204716C 08d08de2
	pop      {r3, r4, r5, lr}         ; 02047170 3840bde8
	add      sp, sp, #0x10            ; 02047174 10d08de2
	bx       lr                       ; 02047178 1eff2fe1


Thunk_0204717C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204717C, 0x10 bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0204717C 04c09fe5
	mov      r1, #1                   ; 02047180 0110a0e3
	bx       ip                       ; 02047184 1cff2fe1
	; func pointer -> Sub_02046D38
	.word    0x02046D38          ; 02047188


Thunk_0204718C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204718C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0]                 ; 0204718C 000090e5
	; func pointer
	ldr      ip, [pc]                 ; 02047190 00c09fe5
	bx       ip                       ; 02047194 1cff2fe1
	; func pointer -> Thunk_0204717C
	.word    0x0204717C          ; 02047198


Sub_0204719C::
; General logic (not yet identified)
; arm at 0x0204719C, 0x40 bytes
; calls: Sub_0203428C
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204719C 38402de9
	ldr      r4, [pc, #0x2c]          ; 020471A0 2c409fe5
	ldr      r1, [r4]                 ; 020471A4 001094e5
	cmp      r1, #1                   ; 020471A8 010051e3
	popeq    {r3, r4, r5, pc}         ; 020471AC 3880bd08
	mov      r1, #1                   ; 020471B0 0110a0e3
	str      r1, [r4]                 ; 020471B4 001084e5
	mov      r5, #0                   ; 020471B8 0050a0e3
	ldr      r0, [r0, #0xc]           ; 020471BC 0c0090e5
	; func pointer
	ldr      r1, [pc, #0x10]          ; 020471C0 10109fe5
	mov      r2, r5                   ; 020471C4 0520a0e1
	bl       Sub_0203428C             ; 020471C8 2fb4ffeb
	str      r5, [r4]                 ; 020471CC 005084e5
	pop      {r3, r4, r5, pc}         ; 020471D0 3880bde8
	.word    0x02164858          ; 020471D4
	; func pointer -> Thunk_0204718C
	.word    0x0204718C          ; 020471D8


UdpSub_020471DC::
; Leaf function (calls nothing)
; arm at 0x020471DC, 0x28 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [r0, #0xc]           ; 020471DC 0c0090e5
	cmp      r0, #5                   ; 020471E0 050050e3
	movlt    r0, #0                   ; 020471E4 0000a0b3
	bxlt     lr                       ; 020471E8 1eff2fb1
	moveq    r0, #1                   ; 020471EC 0100a003
	bxeq     lr                       ; 020471F0 1eff2f01
	cmp      r0, #6                   ; 020471F4 060050e3
	moveq    r0, #2                   ; 020471F8 0200a003
	movne    r0, #3                   ; 020471FC 0300a013
	bx       lr                       ; 02047200 1eff2fe1


UdpSub_02047204::
; Thunk/veneer: forwards control to another routine
; arm at 0x02047204, 0x8 bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [r0]                 ; 02047204 000090e5
	bx       lr                       ; 02047208 1eff2fe1


UdpSub_0204720C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204720C, 0x8 bytes
; called from 4 known site(s)
	.arm
	ldrh     r0, [r0, #4]             ; 0204720C b400d0e1
	bx       lr                       ; 02047210 1eff2fe1


UdpSub_02047214::
; Thunk/veneer: forwards control to another routine
; arm at 0x02047214, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #4]             ; 02047214 040090e5
	bx       lr                       ; 02047218 1eff2fe1


Thunk_0204721C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204721C, 0x8 bytes
; called from 3 known site(s)
	.arm
	ldrh     r0, [r0, #8]             ; 0204721C b800d0e1
	bx       lr                       ; 02047220 1eff2fe1


UdpSub_02047224::
; Thunk/veneer: forwards control to another routine
; arm at 0x02047224, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0x54]          ; 02047224 540090e5
	bx       lr                       ; 02047228 1eff2fe1


Sub_0204722C::
; Leaf function (calls nothing)
; arm at 0x0204722C, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [r0, #0x54]          ; 0204722C 541090e5
	ldr      r0, [r0, #0x58]          ; 02047230 580090e5
	sub      r0, r1, r0               ; 02047234 000041e0
	bx       lr                       ; 02047238 1eff2fe1


Thunk_0204723C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204723C, 0x8 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [r0]                 ; 0204723C 000090e5
	bx       lr                       ; 02047240 1eff2fe1


Thunk_02047244::
; Thunk/veneer: forwards control to another routine
; arm at 0x02047244, 0x8 bytes
; called from 2 known site(s)
	.arm
	str      r1, [r0, #0x30]          ; 02047244 301080e5
	bx       lr                       ; 02047248 1eff2fe1


Thunk_0204724C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204724C, 0x8 bytes
; called from 2 known site(s)
	.arm
	str      r1, [r0, #0x40]          ; 0204724C 401080e5
	bx       lr                       ; 02047250 1eff2fe1


Thunk_02047254::
; Thunk/veneer: forwards control to another routine
; arm at 0x02047254, 0x8 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [r0, #0x40]          ; 02047254 400090e5
	bx       lr                       ; 02047258 1eff2fe1


Sub_0204725C::
; Leaf function (calls nothing)
; arm at 0x0204725C, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldrb     r2, [r0, r1]             ; 0204725C 0120d0e7
	add      r1, r1, #1               ; 02047260 011081e2
	ldrb     r1, [r0, r1]             ; 02047264 0110d0e7
	lsl      r0, r2, #8               ; 02047268 0204a0e1
	and      r0, r0, #0xff00          ; 0204726C ff0c00e2
	lsl      r0, r0, #0x10            ; 02047270 0008a0e1
	orr      r0, r1, r0, lsr #16      ; 02047274 200881e1
	bx       lr                       ; 02047278 1eff2fe1


Sub_0204727C::
; Leaf function (calls nothing)
; arm at 0x0204727C, 0x14 bytes
; called from 3 known site(s)
	.arm
	asr      r3, r2, #8               ; 0204727C 4234a0e1
	strb     r3, [r0, r1]             ; 02047280 0130c0e7
	add      r1, r1, #1               ; 02047284 011081e2
	strb     r2, [r0, r1]             ; 02047288 0120c0e7
	bx       lr                       ; 0204728C 1eff2fe1


Sub_02047290::
; Leaf function (calls nothing)
; arm at 0x02047290, 0x10 bytes
; called from 4 known site(s)
	.arm
	sub      r0, r0, r1               ; 02047290 010040e0
	lsl      r0, r0, #0x10            ; 02047294 0008a0e1
	asr      r0, r0, #0x10            ; 02047298 4008a0e1
	bx       lr                       ; 0204729C 1eff2fe1


Sub_020472A0::
; General logic (not yet identified)
; arm at 0x020472A0, 0x98 bytes
; calls: Sub_02046D88, Sub_020463C4, Sub_02046510
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020472A0 70402de9
	mov      r6, r0                   ; 020472A4 0060a0e1
	ldr      r3, [r6, #0xc]           ; 020472A8 0c3096e5
	mov      r5, r1                   ; 020472AC 0150a0e1
	mov      r4, r2                   ; 020472B0 0240a0e1
	cmp      r3, #5                   ; 020472B4 050053e3
	bge      .loc_0204730C            ; 020472B8 130000aa
	ldr      r1, [r6, #0x10]          ; 020472BC 101096e5
	cmp      r1, #0                   ; 020472C0 000051e3
	beq      .loc_020472F4            ; 020472C4 0a00000a
	bl       Sub_02046D88             ; 020472C8 aefeffeb
	mov      r4, #0                   ; 020472CC 0040a0e3
	mov      r0, r6                   ; 020472D0 0600a0e1
	mov      r1, r5                   ; 020472D4 0510a0e1
	mov      r2, r4                   ; 020472D8 0420a0e1
	mov      r3, r4                   ; 020472DC 0430a0e1
	bl       Sub_020463C4             ; 020472E0 37fcffeb
	cmp      r0, #0                   ; 020472E4 000050e3
	bne      .loc_02047330            ; 020472E8 1000001a
	mov      r0, r4                   ; 020472EC 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020472F0 7080bde8
.loc_020472F4:
	cmp      r3, #4                   ; 020472F4 040053e3
	moveq    r0, #1                   ; 020472F8 0100a003
	streq    r0, [r6, #0x14]          ; 020472FC 14008605
	mov      r0, r6                   ; 02047300 0600a0e1
	bl       Sub_02046D88             ; 02047304 9ffeffeb
	b        .loc_02047330            ; 02047308 080000ea
.loc_0204730C:
	cmp      r3, #7                   ; 0204730C 070053e3
	beq      .loc_02047330            ; 02047310 0600000a
	bl       Sub_02046D88             ; 02047314 9bfeffeb
	mov      r0, r6                   ; 02047318 0600a0e1
	mov      r1, r4                   ; 0204731C 0410a0e1
	bl       Sub_02046510             ; 02047320 7afcffeb
	cmp      r0, #0                   ; 02047324 000050e3
	moveq    r0, #0                   ; 02047328 0000a003
	popeq    {r4, r5, r6, pc}         ; 0204732C 7080bd08
.loc_02047330:
	mov      r0, #1                   ; 02047330 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02047334 7080bde8


Sub_02047338::
; Leaf function (calls nothing)
; arm at 0x02047338, 0x14 bytes
; called from 9 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 02047338 08c09fe5
	mov      r1, #7                   ; 0204733C 0710a0e3
	mov      r2, #2                   ; 02047340 0220a0e3
	bx       ip                       ; 02047344 1cff2fe1
	; func pointer -> Sub_020472A0
	.word    0x020472A0          ; 02047348


Sub_0204734C::
; General logic (not yet identified)
; arm at 0x0204734C, 0x2C bytes
; calls: Sub_02048F94, Sub_020472A0
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0204734C 10402de9
	mov      r4, r0                   ; 02047350 0040a0e1
	bl       Sub_02048F94             ; 02047354 0e0700eb
	cmp      r0, #0                   ; 02047358 000050e3
	moveq    r0, #0                   ; 0204735C 0000a003
	popeq    {r4, pc}                 ; 02047360 1080bd08
	mov      r0, r4                   ; 02047364 0400a0e1
	mov      r1, #1                   ; 02047368 0110a0e3
	mov      r2, #4                   ; 0204736C 0420a0e3
	bl       Sub_020472A0             ; 02047370 caffffeb
	pop      {r4, pc}                 ; 02047374 1080bde8


Sub_02047378::
; Contains a loop
; arm at 0x02047378, 0xFC bytes
; calls: ArrayGetCount, ArrayGetElement, Sub_02047290, Sub_02033D6C, Sub_02046238
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02047378 f8402de9
	mov      r4, r0                   ; 0204737C 0040a0e1
	ldr      r0, [r4, #0x60]          ; 02047380 600094e5
	mov      r7, r1                   ; 02047384 0170a0e1
	bl       ArrayGetCount            ; 02047388 18b2ffeb
	movs     r5, r0                   ; 0204738C 0050b0e1
	moveq    r0, #1                   ; 02047390 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02047394 f880bd08
	cmp      r5, #0                   ; 02047398 000055e3
	mov      r6, #0                   ; 0204739C 0060a0e3
	ble      .loc_020473D0            ; 020473A0 0a0000da
.loc_020473A4:
	ldr      r0, [r4, #0x60]          ; 020473A4 600094e5
	mov      r1, r6                   ; 020473A8 0610a0e1
	bl       ArrayGetElement          ; 020473AC 11b2ffeb
	ldrh     r0, [r0, #8]             ; 020473B0 b800d0e1
	mov      r1, r7                   ; 020473B4 0710a0e1
	bl       Sub_02047290             ; 020473B8 b4ffffeb
	cmp      r0, #0                   ; 020473BC 000050e3
	bge      .loc_020473D0            ; 020473C0 020000aa
	add      r6, r6, #1               ; 020473C4 016086e2
	cmp      r6, r5                   ; 020473C8 050056e1
	blt      .loc_020473A4            ; 020473CC f4ffffba
.loc_020473D0:
	cmp      r6, #0                   ; 020473D0 000056e3
	moveq    r0, #1                   ; 020473D4 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020473D8 f880bd08
	cmp      r6, #0                   ; 020473DC 000056e3
	sub      r6, r6, #1               ; 020473E0 016046e2
	beq      .loc_02047400            ; 020473E4 0500000a
.loc_020473E8:
	ldr      r0, [r4, #0x60]          ; 020473E8 600094e5
	mov      r1, r6                   ; 020473EC 0610a0e1
	bl       Sub_02033D6C             ; 020473F0 5db2ffeb
	cmp      r6, #0                   ; 020473F4 000056e3
	sub      r6, r6, #1               ; 020473F8 016046e2
	bne      .loc_020473E8            ; 020473FC f9ffff1a
.loc_02047400:
	ldr      r0, [r4, #0x60]          ; 02047400 600094e5
	bl       ArrayGetCount            ; 02047404 f9b1ffeb
	movs     r6, r0                   ; 02047408 0060b0e1
	moveq    r0, #0                   ; 0204740C 0000a003
	streq    r0, [r4, #0x58]          ; 02047410 58008405
	moveq    r0, #1                   ; 02047414 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02047418 f880bd08
	mov      r7, #0                   ; 0204741C 0070a0e3
	ldr      r0, [r4, #0x60]          ; 02047420 600094e5
	mov      r1, r7                   ; 02047424 0710a0e1
	bl       ArrayGetElement          ; 02047428 f2b1ffeb
	cmp      r6, #0                   ; 0204742C 000056e3
	ldr      r5, [r0]                 ; 02047430 005090e5
	ble      .loc_0204745C            ; 02047434 080000da
.loc_02047438:
	ldr      r0, [r4, #0x60]          ; 02047438 600094e5
	mov      r1, r7                   ; 0204743C 0710a0e1
	bl       ArrayGetElement          ; 02047440 ecb1ffeb
	ldr      r1, [r0]                 ; 02047444 001090e5
	add      r7, r7, #1               ; 02047448 017087e2
	sub      r1, r1, r5               ; 0204744C 051041e0
	str      r1, [r0]                 ; 02047450 001080e5
	cmp      r7, r6                   ; 02047454 060057e1
	blt      .loc_02047438            ; 02047458 f6ffffba
.loc_0204745C:
	mov      r2, r5                   ; 0204745C 0520a0e1
	add      r0, r4, #0x50            ; 02047460 500084e2
	mov      r1, #0                   ; 02047464 0010a0e3
	bl       Sub_02046238             ; 02047468 72fbffeb
	mov      r0, #1                   ; 0204746C 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02047470 f880bde8


Sub_02047474::
; General logic (not yet identified)
; arm at 0x02047474, 0x80 bytes
; calls: ArrayGetCount, Sub_020466F8, Sub_0204646C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02047474 f8402de9
	mov      r7, r0                   ; 02047478 0070a0e1
	ldr      r0, [r7, #0xc]           ; 0204747C 0c0097e5
	mov      r6, r1                   ; 02047480 0160a0e1
	cmp      r0, #5                   ; 02047484 050050e3
	cmpne    r0, #6                   ; 02047488 06005013
	mov      r5, r2                   ; 0204748C 0250a0e1
	movne    r0, #1                   ; 02047490 0100a013
	popne    {r3, r4, r5, r6, r7, pc} ; 02047494 f880bd18
	ldr      r0, [r7, #0x9c]          ; 02047498 9c0097e5
	bl       ArrayGetCount            ; 0204749C d3b1ffeb
	cmp      r0, #0                   ; 020474A0 000050e3
	mov      r4, #0                   ; 020474A4 0040a0e3
	mov      r0, r7                   ; 020474A8 0700a0e1
	beq      .loc_020474D4            ; 020474AC 0800000a
	mov      r1, r4                   ; 020474B0 0410a0e1
	mov      r2, r6                   ; 020474B4 0620a0e1
	mov      r3, r5                   ; 020474B8 0530a0e1
	str      r4, [sp]                 ; 020474BC 00408de5
	bl       Sub_020466F8             ; 020474C0 8cfcffeb
	cmp      r0, #0                   ; 020474C4 000050e3
	movne    r4, #1                   ; 020474C8 0140a013
	mov      r0, r4                   ; 020474CC 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020474D0 f880bde8
.loc_020474D4:
	mov      r1, r6                   ; 020474D4 0610a0e1
	mov      r2, r5                   ; 020474D8 0520a0e1
	mov      r3, r4                   ; 020474DC 0430a0e1
	bl       Sub_0204646C             ; 020474E0 e1fbffeb
	cmp      r0, #0                   ; 020474E4 000050e3
	movne    r4, #1                   ; 020474E8 0140a013
	mov      r0, r4                   ; 020474EC 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020474F0 f880bde8


Sub_020474F4::
; General logic (not yet identified)
; arm at 0x020474F4, 0xB0 bytes
; calls: Sub_02047338, ArrayGetCount, Sub_020466F8, Sub_0204646C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020474F4 f8412de9
	sub      sp, sp, #4               ; 020474F8 04d04de2
	mov      r8, r0                   ; 020474FC 0080a0e1
	ldr      r3, [r8, #0xc]           ; 02047500 0c3098e5
	mov      r7, r1                   ; 02047504 0170a0e1
	cmp      r3, #5                   ; 02047508 050053e3
	mov      r6, r2                   ; 0204750C 0260a0e1
	cmpne    r3, #6                   ; 02047510 06005313
	beq      .loc_02047530            ; 02047514 0500000a
	bl       Sub_02047338             ; 02047518 86ffffeb
	cmp      r0, #0                   ; 0204751C 000050e3
	bne      .loc_02047598            ; 02047520 1c00001a
	add      sp, sp, #4               ; 02047524 04d08de2
	mov      r0, #0                   ; 02047528 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0204752C f881bde8
.loc_02047530:
	ldr      r0, [r8, #0x9c]          ; 02047530 9c0098e5
	bl       ArrayGetCount            ; 02047534 adb1ffeb
	cmp      r0, #0                   ; 02047538 000050e3
	beq      .loc_02047574            ; 0204753C 0c00000a
	mov      r4, #0                   ; 02047540 0040a0e3
	mov      r5, #1                   ; 02047544 0150a0e3
	mov      r0, r8                   ; 02047548 0800a0e1
	mov      r1, r4                   ; 0204754C 0410a0e1
	mov      r2, r7                   ; 02047550 0720a0e1
	mov      r3, r6                   ; 02047554 0630a0e1
	str      r5, [sp]                 ; 02047558 00508de5
	bl       Sub_020466F8             ; 0204755C 65fcffeb
	cmp      r0, #0                   ; 02047560 000050e3
	moveq    r5, r4                   ; 02047564 0450a001
	add      sp, sp, #4               ; 02047568 04d08de2
	mov      r0, r5                   ; 0204756C 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02047570 f881bde8
.loc_02047574:
	mov      r0, r8                   ; 02047574 0800a0e1
	mov      r1, r7                   ; 02047578 0710a0e1
	mov      r2, r6                   ; 0204757C 0620a0e1
	mov      r3, #1                   ; 02047580 0130a0e3
	bl       Sub_0204646C             ; 02047584 b8fbffeb
	cmp      r0, #0                   ; 02047588 000050e3
	addeq    sp, sp, #4               ; 0204758C 04d08d02
	moveq    r0, #0                   ; 02047590 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02047594 f881bd08
.loc_02047598:
	mov      r0, #1                   ; 02047598 0100a0e3
	add      sp, sp, #4               ; 0204759C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020475A0 f881bde8


Timer_020475A4::
; General logic (not yet identified)
; arm at 0x020475A4, 0xA0 bytes, class: timer
; calls: Sub_02047338, Sub_02046024, Timer_02045F2C, Timer_02048A54
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020475A4 70402de9
	sub      sp, sp, #0x40            ; 020475A8 40d04de2
	mov      r6, r0                   ; 020475AC 0060a0e1
	ldr      r3, [r6, #0xc]           ; 020475B0 0c3096e5
	cmp      r3, #2                   ; 020475B4 020053e3
	beq      .loc_020475D4            ; 020475B8 0500000a
	bl       Sub_02047338             ; 020475BC 5dffffeb
	cmp      r0, #0                   ; 020475C0 000050e3
	movne    r0, #1                   ; 020475C4 0100a013
	add      sp, sp, #0x40            ; 020475C8 40d08de2
	moveq    r0, #0                   ; 020475CC 0000a003
	pop      {r4, r5, r6, pc}         ; 020475D0 7080bde8
.loc_020475D4:
	cmp      r2, #0x20                ; 020475D4 200052e3
	bge      .loc_020475F4            ; 020475D8 050000aa
	bl       Sub_02047338             ; 020475DC 55ffffeb
	cmp      r0, #0                   ; 020475E0 000050e3
	movne    r0, #1                   ; 020475E4 0100a013
	add      sp, sp, #0x40            ; 020475E8 40d08de2
	moveq    r0, #0                   ; 020475EC 0000a003
	pop      {r4, r5, r6, pc}         ; 020475F0 7080bde8
.loc_020475F4:
	add      r5, sp, #0x20            ; 020475F4 20508de2
	mov      r0, r5                   ; 020475F8 0500a0e1
	bl       Sub_02046024             ; 020475FC 88faffeb
	add      r4, sp, #0               ; 02047600 00408de2
	mov      r0, r4                   ; 02047604 0400a0e1
	bl       Timer_02045F2C           ; 02047608 47faffeb
	mov      r1, r4                   ; 0204760C 0410a0e1
	add      r0, r6, #0x68            ; 02047610 680086e2
	bl       Sub_02046024             ; 02047614 82faffeb
	mov      r0, r6                   ; 02047618 0600a0e1
	mov      r1, r5                   ; 0204761C 0510a0e1
	mov      r2, r4                   ; 02047620 0420a0e1
	bl       Timer_02048A54           ; 02047624 0a0500eb
	cmp      r0, #0                   ; 02047628 000050e3
	moveq    r0, #0                   ; 0204762C 0000a003
	movne    r0, #3                   ; 02047630 0300a013
	strne    r0, [r6, #0xc]           ; 02047634 0c008615
	movne    r0, #1                   ; 02047638 0100a013
	add      sp, sp, #0x40            ; 0204763C 40d08de2
	pop      {r4, r5, r6, pc}         ; 02047640 7080bde8


Sub_02047644::
; General logic (not yet identified)
; arm at 0x02047644, 0xE0 bytes
; calls: Sub_02047338, Strlen_0204612C, Sub_02046024, Timer_02048ADC, Sub_02035FE4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02047644 f8402de9
	sub      sp, sp, #0x20            ; 02047648 20d04de2
	mov      r7, r0                   ; 0204764C 0070a0e1
	ldr      r3, [r7, #0xc]           ; 02047650 0c3097e5
	mov      r6, r1                   ; 02047654 0160a0e1
	cmp      r3, #0                   ; 02047658 000053e3
	mov      r4, #0                   ; 0204765C 0040a0e3
	beq      .loc_0204767C            ; 02047660 0500000a
	bl       Sub_02047338             ; 02047664 33ffffeb
	cmp      r0, #0                   ; 02047668 000050e3
	movne    r0, #1                   ; 0204766C 0100a013
	add      sp, sp, #0x20            ; 02047670 20d08de2
	moveq    r0, r4                   ; 02047674 0400a001
	pop      {r3, r4, r5, r6, r7, pc} ; 02047678 f880bde8
.loc_0204767C:
	cmp      r2, #0x40                ; 0204767C 400052e3
	bge      .loc_0204769C            ; 02047680 050000aa
	bl       Sub_02047338             ; 02047684 2bffffeb
	cmp      r0, #0                   ; 02047688 000050e3
	movne    r0, #1                   ; 0204768C 0100a013
	add      sp, sp, #0x20            ; 02047690 20d08de2
	moveq    r0, r4                   ; 02047694 0400a001
	pop      {r3, r4, r5, r6, r7, pc} ; 02047698 f880bde8
.loc_0204769C:
	mov      r0, r6                   ; 0204769C 0600a0e1
	add      r1, r7, #0x68            ; 020476A0 681087e2
	bl       Strlen_0204612C          ; 020476A4 a0faffeb
	cmp      r0, #0                   ; 020476A8 000050e3
	bne      .loc_020476CC            ; 020476AC 0600001a
	mov      r0, r7                   ; 020476B0 0700a0e1
	bl       Sub_02047338             ; 020476B4 1fffffeb
	cmp      r0, #0                   ; 020476B8 000050e3
	movne    r0, #1                   ; 020476BC 0100a013
	add      sp, sp, #0x20            ; 020476C0 20d08de2
	moveq    r0, r4                   ; 020476C4 0400a001
	pop      {r3, r4, r5, r6, r7, pc} ; 020476C8 f880bde8
.loc_020476CC:
	add      r5, sp, #0               ; 020476CC 00508de2
	add      r1, r6, #0x20            ; 020476D0 201086e2
	mov      r0, r5                   ; 020476D4 0500a0e1
	bl       Sub_02046024             ; 020476D8 51faffeb
	ldr      r2, [r7, #0x38]          ; 020476DC 382097e5
	ldr      r3, [r7, #0x3c]          ; 020476E0 3c3097e5
	mov      r0, r7                   ; 020476E4 0700a0e1
	mov      r1, r5                   ; 020476E8 0510a0e1
	bl       Timer_02048ADC           ; 020476EC fa0400eb
	cmp      r0, #0                   ; 020476F0 000050e3
	addeq    sp, sp, #0x20            ; 020476F4 20d08d02
	moveq    r0, r4                   ; 020476F8 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020476FC f880bd08
	ldr      r0, [r7, #0x38]          ; 02047700 380097e5
	cmp      r0, #0                   ; 02047704 000050e3
	beq      .loc_02047714            ; 02047708 0100000a
	bl       Sub_02035FE4             ; 0204770C 34baffeb
	str      r4, [r7, #0x38]          ; 02047710 384087e5
.loc_02047714:
	mov      r0, #1                   ; 02047714 0100a0e3
	str      r0, [r7, #0xc]           ; 02047718 0c0087e5
	add      sp, sp, #0x20            ; 0204771C 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02047720 f880bde8


Sub_02047724::
; General logic (not yet identified)
; arm at 0x02047724, 0x110 bytes
; calls: Sub_02047338, Strlen_0204612C, Sub_02048F94, Sub_02046D88, Timer_020358B4, Sub_020462E4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02047724 78402de9
	sub      sp, sp, #0xc             ; 02047728 0cd04de2
	mov      r6, r0                   ; 0204772C 0060a0e1
	ldr      r3, [r6, #0xc]           ; 02047730 0c3096e5
	mov      r5, r1                   ; 02047734 0150a0e1
	mov      r4, r2                   ; 02047738 0240a0e1
	cmp      r3, #3                   ; 0204773C 030053e3
	beq      .loc_0204775C            ; 02047740 0500000a
	bl       Sub_02047338             ; 02047744 fbfeffeb
	cmp      r0, #0                   ; 02047748 000050e3
	movne    r0, #1                   ; 0204774C 0100a013
	add      sp, sp, #0xc             ; 02047750 0cd08de2
	moveq    r0, #0                   ; 02047754 0000a003
	pop      {r3, r4, r5, r6, pc}     ; 02047758 7880bde8
.loc_0204775C:
	cmp      r4, #0x20                ; 0204775C 200054e3
	bge      .loc_0204777C            ; 02047760 050000aa
	bl       Sub_02047338             ; 02047764 f3feffeb
	cmp      r0, #0                   ; 02047768 000050e3
	movne    r0, #1                   ; 0204776C 0100a013
	add      sp, sp, #0xc             ; 02047770 0cd08de2
	moveq    r0, #0                   ; 02047774 0000a003
	pop      {r3, r4, r5, r6, pc}     ; 02047778 7880bde8
.loc_0204777C:
	mov      r0, r5                   ; 0204777C 0500a0e1
	add      r1, r6, #0x68            ; 02047780 681086e2
	bl       Strlen_0204612C          ; 02047784 68faffeb
	cmp      r0, #0                   ; 02047788 000050e3
	bne      .loc_020477AC            ; 0204778C 0600001a
	mov      r0, r6                   ; 02047790 0600a0e1
	bl       Sub_02047338             ; 02047794 e7feffeb
	cmp      r0, #0                   ; 02047798 000050e3
	movne    r0, #1                   ; 0204779C 0100a013
	add      sp, sp, #0xc             ; 020477A0 0cd08de2
	moveq    r0, #0                   ; 020477A4 0000a003
	pop      {r3, r4, r5, r6, pc}     ; 020477A8 7880bde8
.loc_020477AC:
	ldr      r0, [r6, #8]             ; 020477AC 080096e5
	ldr      r0, [r0, #0x20]          ; 020477B0 200090e5
	cmp      r0, #0                   ; 020477B4 000050e3
	bne      .loc_020477E8            ; 020477B8 0a00001a
	mov      r0, r6                   ; 020477BC 0600a0e1
	bl       Sub_02048F94             ; 020477C0 f30500eb
	cmp      r0, #0                   ; 020477C4 000050e3
	addeq    sp, sp, #0xc             ; 020477C8 0cd08d02
	moveq    r0, #0                   ; 020477CC 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 020477D0 7880bd08
	mov      r0, r6                   ; 020477D4 0600a0e1
	bl       Sub_02046D88             ; 020477D8 6afdffeb
	add      sp, sp, #0xc             ; 020477DC 0cd08de2
	mov      r0, #1                   ; 020477E0 0100a0e3
	pop      {r3, r4, r5, r6, pc}     ; 020477E4 7880bde8
.loc_020477E8:
	mov      r0, #4                   ; 020477E8 0400a0e3
	str      r0, [r6, #0xc]           ; 020477EC 0c0086e5
	bl       Timer_020358B4           ; 020477F0 2fb8ffeb
	ldr      r2, [r6, #0x8c]          ; 020477F4 8c2096e5
	add      r1, r5, #0x20            ; 020477F8 201085e2
	sub      r0, r0, r2               ; 020477FC 020040e0
	stm      sp, {r0, r1}             ; 02047800 03008de8
	sub      r0, r4, #0x20            ; 02047804 200044e2
	str      r0, [sp, #8]             ; 02047808 08008de5
	ldrh     r3, [r6, #4]             ; 0204780C b430d6e1
	ldr      r0, [r6, #8]             ; 02047810 080096e5
	ldr      r2, [r6]                 ; 02047814 002096e5
	mov      r1, r6                   ; 02047818 0610a0e1
	bl       Sub_020462E4             ; 0204781C b0faffeb
	cmp      r0, #0                   ; 02047820 000050e3
	movne    r0, #1                   ; 02047824 0100a013
	moveq    r0, #0                   ; 02047828 0000a003
	add      sp, sp, #0xc             ; 0204782C 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02047830 7880bde8


Sub_02047834::
; General logic (not yet identified)
; arm at 0x02047834, 0x50 bytes
; calls: Sub_02047338, Sub_020463C4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02047834 10402de9
	ldr      r1, [r0, #0xc]           ; 02047838 0c1090e5
	cmp      r1, #1                   ; 0204783C 010051e3
	beq      .loc_02047858            ; 02047840 0400000a
	bl       Sub_02047338             ; 02047844 bbfeffeb
	cmp      r0, #0                   ; 02047848 000050e3
	movne    r0, #1                   ; 0204784C 0100a013
	moveq    r0, #0                   ; 02047850 0000a003
	pop      {r4, pc}                 ; 02047854 1080bde8
.loc_02047858:
	mov      r4, #0                   ; 02047858 0040a0e3
	mov      ip, #5                   ; 0204785C 05c0a0e3
	mov      r1, r4                   ; 02047860 0410a0e1
	mov      r2, r4                   ; 02047864 0420a0e1
	mov      r3, r4                   ; 02047868 0430a0e1
	str      ip, [r0, #0xc]           ; 0204786C 0cc080e5
	bl       Sub_020463C4             ; 02047870 d3faffeb
	cmp      r0, #0                   ; 02047874 000050e3
	movne    r4, #1                   ; 02047878 0140a013
	mov      r0, r4                   ; 0204787C 0400a0e1
	pop      {r4, pc}                 ; 02047880 1080bde8


Sub_02047884::
; General logic (not yet identified)
; arm at 0x02047884, 0x6C bytes
; calls: Sub_02047338, Sub_02046D88, Sub_02048F94, Sub_020463C4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02047884 70402de9
	mov      r6, r0                   ; 02047888 0060a0e1
	ldr      r3, [r6, #0xc]           ; 0204788C 0c3096e5
	mov      r5, r1                   ; 02047890 0150a0e1
	mov      r4, r2                   ; 02047894 0240a0e1
	cmp      r3, #1                   ; 02047898 010053e3
	beq      .loc_020478B4            ; 0204789C 0400000a
	bl       Sub_02047338             ; 020478A0 a4feffeb
	cmp      r0, #0                   ; 020478A4 000050e3
	movne    r0, #1                   ; 020478A8 0100a013
	moveq    r0, #0                   ; 020478AC 0000a003
	pop      {r4, r5, r6, pc}         ; 020478B0 7080bde8
.loc_020478B4:
	bl       Sub_02046D88             ; 020478B4 33fdffeb
	mov      r0, r6                   ; 020478B8 0600a0e1
	bl       Sub_02048F94             ; 020478BC b40500eb
	cmp      r0, #0                   ; 020478C0 000050e3
	moveq    r0, #0                   ; 020478C4 0000a003
	popeq    {r4, r5, r6, pc}         ; 020478C8 7080bd08
	mov      r0, r6                   ; 020478CC 0600a0e1
	mov      r2, r5                   ; 020478D0 0520a0e1
	mov      r3, r4                   ; 020478D4 0430a0e1
	mov      r1, #2                   ; 020478D8 0210a0e3
	bl       Sub_020463C4             ; 020478DC b8faffeb
	cmp      r0, #0                   ; 020478E0 000050e3
	movne    r0, #1                   ; 020478E4 0100a013
	moveq    r0, #0                   ; 020478E8 0000a003
	pop      {r4, r5, r6, pc}         ; 020478EC 7080bde8


Sub_020478F0::
; General logic (not yet identified)
; arm at 0x020478F0, 0x44 bytes
; calls: Sub_02048F94, Sub_020472A0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020478F0 10402de9
	mov      r4, r0                   ; 020478F4 0040a0e1
	bl       Sub_02048F94             ; 020478F8 a50500eb
	cmp      r0, #0                   ; 020478FC 000050e3
	moveq    r0, #0                   ; 02047900 0000a003
	popeq    {r4, pc}                 ; 02047904 1080bd08
	ldr      r0, [r4, #0xc]           ; 02047908 0c0094e5
	mov      r2, #0                   ; 0204790C 0020a0e3
	cmp      r0, #6                   ; 02047910 060050e3
	movne    r2, #1                   ; 02047914 0120a013
	mov      r0, r4                   ; 02047918 0400a0e1
	mov      r1, #2                   ; 0204791C 0210a0e3
	bl       Sub_020472A0             ; 02047920 5efeffeb
	cmp      r0, #0                   ; 02047924 000050e3
	moveq    r0, #0                   ; 02047928 0000a003
	movne    r0, #1                   ; 0204792C 0100a013
	pop      {r4, pc}                 ; 02047930 1080bde8


Sub_02047934::
; General logic (not yet identified)
; arm at 0x02047934, 0x100 bytes
; calls: Sub_020474F4, Timer_020475A4, Sub_02047644, Sub_02047724, Sub_02047834, Sub_02047884, Sub_020478F0
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02047934 08402de9
	ldrh     ip, [r0, #0x66]          ; 02047938 b6c6d0e1
	cmp      r1, #0                   ; 0204793C 000051e3
	add      ip, ip, #1               ; 02047940 01c08ce2
	strh     ip, [r0, #0x66]          ; 02047944 b6c6c0e1
	bne      .loc_02047968            ; 02047948 0600001a
	mov      r1, r2                   ; 0204794C 0210a0e1
	mov      r2, r3                   ; 02047950 0320a0e1
	bl       Sub_020474F4             ; 02047954 e6feffeb
	cmp      r0, #0                   ; 02047958 000050e3
	bne      .loc_02047A2C            ; 0204795C 3200001a
	mov      r0, #0                   ; 02047960 0000a0e3
	pop      {r3, pc}                 ; 02047964 0880bde8
.loc_02047968:
	cmp      r1, #1                   ; 02047968 010051e3
	bne      .loc_0204798C            ; 0204796C 0600001a
	mov      r1, r2                   ; 02047970 0210a0e1
	mov      r2, r3                   ; 02047974 0320a0e1
	bl       Timer_020475A4           ; 02047978 09ffffeb
	cmp      r0, #0                   ; 0204797C 000050e3
	bne      .loc_02047A2C            ; 02047980 2900001a
	mov      r0, #0                   ; 02047984 0000a0e3
	pop      {r3, pc}                 ; 02047988 0880bde8
.loc_0204798C:
	cmp      r1, #2                   ; 0204798C 020051e3
	bne      .loc_020479B0            ; 02047990 0600001a
	mov      r1, r2                   ; 02047994 0210a0e1
	mov      r2, r3                   ; 02047998 0320a0e1
	bl       Sub_02047644             ; 0204799C 28ffffeb
	cmp      r0, #0                   ; 020479A0 000050e3
	bne      .loc_02047A2C            ; 020479A4 2000001a
	mov      r0, #0                   ; 020479A8 0000a0e3
	pop      {r3, pc}                 ; 020479AC 0880bde8
.loc_020479B0:
	cmp      r1, #3                   ; 020479B0 030051e3
	bne      .loc_020479D4            ; 020479B4 0600001a
	mov      r1, r2                   ; 020479B8 0210a0e1
	mov      r2, r3                   ; 020479BC 0320a0e1
	bl       Sub_02047724             ; 020479C0 57ffffeb
	cmp      r0, #0                   ; 020479C4 000050e3
	bne      .loc_02047A2C            ; 020479C8 1700001a
	mov      r0, #0                   ; 020479CC 0000a0e3
	pop      {r3, pc}                 ; 020479D0 0880bde8
.loc_020479D4:
	cmp      r1, #4                   ; 020479D4 040051e3
	bne      .loc_020479F0            ; 020479D8 0400001a
	bl       Sub_02047834             ; 020479DC 94ffffeb
	cmp      r0, #0                   ; 020479E0 000050e3
	bne      .loc_02047A2C            ; 020479E4 1000001a
	mov      r0, #0                   ; 020479E8 0000a0e3
	pop      {r3, pc}                 ; 020479EC 0880bde8
.loc_020479F0:
	cmp      r1, #5                   ; 020479F0 050051e3
	bne      .loc_02047A14            ; 020479F4 0600001a
	mov      r1, r2                   ; 020479F8 0210a0e1
	mov      r2, r3                   ; 020479FC 0320a0e1
	bl       Sub_02047884             ; 02047A00 9fffffeb
	cmp      r0, #0                   ; 02047A04 000050e3
	bne      .loc_02047A2C            ; 02047A08 0700001a
	mov      r0, #0                   ; 02047A0C 0000a0e3
	pop      {r3, pc}                 ; 02047A10 0880bde8
.loc_02047A14:
	cmp      r1, #6                   ; 02047A14 060051e3
	bne      .loc_02047A2C            ; 02047A18 0300001a
	bl       Sub_020478F0             ; 02047A1C b3ffffeb
	cmp      r0, #0                   ; 02047A20 000050e3
	moveq    r0, #0                   ; 02047A24 0000a003
	popeq    {r3, pc}                 ; 02047A28 0880bd08
.loc_02047A2C:
	mov      r0, #1                   ; 02047A2C 0100a0e3
	pop      {r3, pc}                 ; 02047A30 0880bde8


Sub_02047A34::
; Leaf function (calls nothing)
; arm at 0x02047A34, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldrh     r0, [r0, #0xc]           ; 02047A34 bc00d0e1
	ldrh     r1, [r1, #0xc]           ; 02047A38 bc10d1e1
	; func pointer
	ldr      ip, [pc]                 ; 02047A3C 00c09fe5
	bx       ip                       ; 02047A40 1cff2fe1
	; func pointer -> Sub_02047290
	.word    0x02047290          ; 02047A44


Sub_02047A48::
; Contains a loop
; arm at 0x02047A48, 0x1B0 bytes
; calls: ArrayGetCount, ArrayGetElement, Sub_02047290, Sub_0204618C, Sub_02033CC0, Sub_020461E4, Timer_02048EB4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02047A48 f84f2de9
	sub      sp, sp, #0x10            ; 02047A4C 10d04de2
	mov      sl, r0                   ; 02047A50 00a0a0e1
	ldr      r0, [sl, #0x5c]          ; 02047A54 5c009ae5
	mov      sb, r1                   ; 02047A58 0190a0e1
	mov      r8, r2                   ; 02047A5C 0280a0e1
	mov      r7, r3                   ; 02047A60 0370a0e1
	ldr      r6, [sp, #0x3c]          ; 02047A64 3c609de5
	mov      fp, #0                   ; 02047A68 00b0a0e3
	bl       ArrayGetCount            ; 02047A6C 5fb0ffeb
	mov      r4, r0                   ; 02047A70 0040a0e1
	cmp      r4, #0                   ; 02047A74 000054e3
	mov      r5, fp                   ; 02047A78 0b50a0e1
	ble      .loc_02047AC0            ; 02047A7C 0f0000da
.loc_02047A80:
	ldr      r0, [sl, #0x5c]          ; 02047A80 5c009ae5
	mov      r1, r5                   ; 02047A84 0510a0e1
	bl       ArrayGetElement          ; 02047A88 5ab0ffeb
	ldrh     r0, [r0, #0xc]           ; 02047A8C bc00d0e1
	cmp      r0, r8                   ; 02047A90 080050e1
	addeq    sp, sp, #0x10            ; 02047A94 10d08d02
	streq    fp, [r6]                 ; 02047A98 00b08605
	moveq    r0, #1                   ; 02047A9C 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02047AA0 f88fbd08
	mov      r1, r8                   ; 02047AA4 0810a0e1
	bl       Sub_02047290             ; 02047AA8 f8fdffeb
	cmp      r0, #0                   ; 02047AAC 000050e3
	bgt      .loc_02047AC0            ; 02047AB0 020000ca
	add      r5, r5, #1               ; 02047AB4 015085e2
	cmp      r5, r4                   ; 02047AB8 040055e1
	blt      .loc_02047A80            ; 02047ABC efffffba
.loc_02047AC0:
	add      r0, sl, #0x44            ; 02047AC0 44008ae2
	bl       Sub_0204618C             ; 02047AC4 b0f9ffeb
	ldr      r2, [sp, #0x38]          ; 02047AC8 38209de5
	cmp      r0, r2                   ; 02047ACC 020050e1
	movlt    r0, #1                   ; 02047AD0 0100a0b3
	addlt    sp, sp, #0x10            ; 02047AD4 10d08db2
	strlt    r0, [r6]                 ; 02047AD8 000086b5
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02047ADC f88fbdb8
	ldr      r0, [sl, #0x4c]          ; 02047AE0 4c009ae5
	add      r1, sp, #0               ; 02047AE4 00108de2
	str      r2, [sp, #4]             ; 02047AE8 04208de5
	str      sb, [sp, #8]             ; 02047AEC 08908de5
	strh     r8, [sp, #0xc]           ; 02047AF0 bc80cde1
	str      r0, [sp]                 ; 02047AF4 00008de5
	ldr      r0, [sl, #0x5c]          ; 02047AF8 5c009ae5
	; func pointer
	ldr      r2, [pc, #0xf0]          ; 02047AFC f0209fe5
	bl       Sub_02033CC0             ; 02047B00 6eb0ffeb
	ldr      r0, [sl, #0x5c]          ; 02047B04 5c009ae5
	bl       ArrayGetCount            ; 02047B08 38b0ffeb
	add      r1, r4, #1               ; 02047B0C 011084e2
	cmp      r1, r0                   ; 02047B10 000051e1
	movne    r0, #1                   ; 02047B14 0100a013
	addne    sp, sp, #0x10            ; 02047B18 10d08d12
	strne    r0, [r6]                 ; 02047B1C 00008615
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02047B20 f88fbd18
	ldr      r2, [sp, #0x38]          ; 02047B24 38209de5
	mov      r1, r7                   ; 02047B28 0710a0e1
	add      r0, sl, #0x44            ; 02047B2C 44008ae2
	bl       Sub_020461E4             ; 02047B30 abf9ffeb
	cmp      r4, #0                   ; 02047B34 000054e3
	bne      .loc_02047B68            ; 02047B38 0a00001a
	sub      r0, r8, #1               ; 02047B3C 010048e2
	lsl      r2, r0, #0x10            ; 02047B40 0028a0e1
	ldrh     r1, [sl, #0x66]          ; 02047B44 b616dae1
	mov      r0, sl                   ; 02047B48 0a00a0e1
	lsr      r2, r2, #0x10            ; 02047B4C 2228a0e1
	bl       Timer_02048EB4           ; 02047B50 d70400eb
	cmp      r0, #0                   ; 02047B54 000050e3
	bne      .loc_02047BE0            ; 02047B58 2000001a
	add      sp, sp, #0x10            ; 02047B5C 10d08de2
	mov      r0, #0                   ; 02047B60 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02047B64 f88fbde8
.loc_02047B68:
	ldr      r0, [sl, #0x5c]          ; 02047B68 5c009ae5
	mov      r1, r4                   ; 02047B6C 0410a0e1
	bl       ArrayGetElement          ; 02047B70 20b0ffeb
	ldrh     r0, [r0, #0xc]           ; 02047B74 bc00d0e1
	cmp      r0, r8                   ; 02047B78 080050e1
	bne      .loc_02047BE0            ; 02047B7C 1700001a
	ldr      r0, [sl, #0x5c]          ; 02047B80 5c009ae5
	sub      r1, r4, #1               ; 02047B84 011044e2
	bl       ArrayGetElement          ; 02047B88 1ab0ffeb
	mov      r4, r0                   ; 02047B8C 0040a0e1
	ldrh     r1, [r4, #0xc]           ; 02047B90 bc10d4e1
	mov      r0, r8                   ; 02047B94 0800a0e1
	bl       Sub_02047290             ; 02047B98 bcfdffeb
	lsl      r0, r0, #0x10            ; 02047B9C 0008a0e1
	lsr      r0, r0, #0x10            ; 02047BA0 2008a0e1
	cmp      r0, #1                   ; 02047BA4 010050e3
	bls      .loc_02047BE0            ; 02047BA8 0c00009a
	ldrh     r1, [r4, #0xc]           ; 02047BAC bc10d4e1
	sub      r0, r8, #1               ; 02047BB0 010048e2
	lsl      r2, r0, #0x10            ; 02047BB4 0028a0e1
	add      r0, r1, #1               ; 02047BB8 010081e2
	lsl      r1, r0, #0x10            ; 02047BBC 0018a0e1
	mov      r0, sl                   ; 02047BC0 0a00a0e1
	lsr      r1, r1, #0x10            ; 02047BC4 2118a0e1
	lsr      r2, r2, #0x10            ; 02047BC8 2228a0e1
	bl       Timer_02048EB4           ; 02047BCC b80400eb
	cmp      r0, #0                   ; 02047BD0 000050e3
	addeq    sp, sp, #0x10            ; 02047BD4 10d08d02
	moveq    r0, #0                   ; 02047BD8 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02047BDC f88fbd08
.loc_02047BE0:
	mov      r0, #0                   ; 02047BE0 0000a0e3
	str      r0, [r6]                 ; 02047BE4 000086e5
	mov      r0, #1                   ; 02047BE8 0100a0e3
	add      sp, sp, #0x10            ; 02047BEC 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02047BF0 f88fbde8
	; func pointer -> Sub_02047A34
	.word    0x02047A34          ; 02047BF4


Sub_02047BF8::
; Contains a loop
; arm at 0x02047BF8, 0x84 bytes
; calls: Sub_02033D6C, ArrayGetCount, ArrayGetElement, Sub_02046238
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02047BF8 f8432de9
	mov      sb, r0                   ; 02047BFC 0090a0e1
	ldr      r0, [sb, #0x5c]          ; 02047C00 5c0099e5
	ldm      r1, {r4, r5}             ; 02047C04 300091e8
	mov      r1, r2                   ; 02047C08 0210a0e1
	mov      r8, #0                   ; 02047C0C 0080a0e3
	bl       Sub_02033D6C             ; 02047C10 55b0ffeb
	ldr      r0, [sb, #0x5c]          ; 02047C14 5c0099e5
	bl       ArrayGetCount            ; 02047C18 f4afffeb
	mov      r6, r0                   ; 02047C1C 0060a0e1
	mov      r7, r8                   ; 02047C20 0870a0e1
	cmp      r6, #0                   ; 02047C24 000056e3
	ble      .loc_02047C68            ; 02047C28 0e0000da
.loc_02047C2C:
	ldr      r0, [sb, #0x5c]          ; 02047C2C 5c0099e5
	mov      r1, r7                   ; 02047C30 0710a0e1
	bl       ArrayGetElement          ; 02047C34 efafffeb
	ldr      r1, [r0]                 ; 02047C38 001090e5
	cmp      r1, r4                   ; 02047C3C 040051e1
	ble      .loc_02047C5C            ; 02047C40 050000da
	sub      r1, r1, r5               ; 02047C44 051041e0
	str      r1, [r0]                 ; 02047C48 001080e5
	ldr      r0, [r0, #4]             ; 02047C4C 040090e5
	add      r0, r1, r0               ; 02047C50 000081e0
	cmp      r8, r0                   ; 02047C54 000058e1
	movle    r8, r0                   ; 02047C58 0080a0d1
.loc_02047C5C:
	add      r7, r7, #1               ; 02047C5C 017087e2
	cmp      r7, r6                   ; 02047C60 060057e1
	blt      .loc_02047C2C            ; 02047C64 f0ffffba
.loc_02047C68:
	mov      r1, r4                   ; 02047C68 0410a0e1
	mov      r2, r5                   ; 02047C6C 0520a0e1
	add      r0, sb, #0x44            ; 02047C70 440089e2
	bl       Sub_02046238             ; 02047C74 6ff9ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02047C78 f883bde8


Sub_02047C7C::
; Contains a loop
; arm at 0x02047C7C, 0x80 bytes
; calls: ArrayGetCount, ArrayGetElement, Sub_02047934, Sub_02047BF8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02047C7C 70402de9
	mov      r6, r0                   ; 02047C80 0060a0e1
.loc_02047C84:
	ldr      r0, [r6, #0x5c]          ; 02047C84 5c0096e5
	bl       ArrayGetCount            ; 02047C88 d8afffeb
	subs     r5, r0, #1               ; 02047C8C 015050e2
	bmi      .loc_02047CF4            ; 02047C90 1700004a
.loc_02047C94:
	ldr      r0, [r6, #0x5c]          ; 02047C94 5c0096e5
	mov      r1, r5                   ; 02047C98 0510a0e1
	bl       ArrayGetElement          ; 02047C9C d5afffeb
	mov      r4, r0                   ; 02047CA0 0040a0e1
	ldrh     r1, [r4, #0xc]           ; 02047CA4 bc10d4e1
	ldrh     r0, [r6, #0x66]          ; 02047CA8 b606d6e1
	cmp      r1, r0                   ; 02047CAC 000051e1
	bne      .loc_02047CEC            ; 02047CB0 0d00001a
	ldr      ip, [r6, #0x44]          ; 02047CB4 44c096e5
	ldr      r1, [r4, #8]             ; 02047CB8 081094e5
	ldm      r4, {r2, r3}             ; 02047CBC 0c0094e8
	mov      r0, r6                   ; 02047CC0 0600a0e1
	add      r2, ip, r2               ; 02047CC4 02208ce0
	bl       Sub_02047934             ; 02047CC8 19ffffeb
	cmp      r0, #0                   ; 02047CCC 000050e3
	moveq    r0, #0                   ; 02047CD0 0000a003
	popeq    {r4, r5, r6, pc}         ; 02047CD4 7080bd08
	mov      r0, r6                   ; 02047CD8 0600a0e1
	mov      r1, r4                   ; 02047CDC 0410a0e1
	mov      r2, r5                   ; 02047CE0 0520a0e1
	bl       Sub_02047BF8             ; 02047CE4 c3ffffeb
	b        .loc_02047C84            ; 02047CE8 e5ffffea
.loc_02047CEC:
	subs     r5, r5, #1               ; 02047CEC 015055e2
	bpl      .loc_02047C94            ; 02047CF0 e7ffff5a
.loc_02047CF4:
	mov      r0, #1                   ; 02047CF4 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02047CF8 7080bde8


Timer_02047CFC::
; General logic (not yet identified)
; arm at 0x02047CFC, 0x28 bytes, class: timer
; calls: Timer_020358B4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02047CFC 10402de9
	mov      r4, r0                   ; 02047D00 0040a0e1
	ldr      r0, [r4, #0x90]          ; 02047D04 900094e5
	cmp      r0, #0                   ; 02047D08 000050e3
	popne    {r4, pc}                 ; 02047D0C 1080bd18
	mov      r0, #1                   ; 02047D10 0100a0e3
	str      r0, [r4, #0x90]          ; 02047D14 900084e5
	bl       Timer_020358B4           ; 02047D18 e5b6ffeb
	str      r0, [r4, #0x94]          ; 02047D1C 940084e5
	pop      {r4, pc}                 ; 02047D20 1080bde8


Sub_02047D24::
; General logic (not yet identified)
; arm at 0x02047D24, 0x1B0 bytes
; calls: Sub_02047338, Sub_0204725C, Sub_02047378, Timer_02047CFC, Sub_02047934, Sub_02047C7C, Sub_02047290, Sub_02047A48 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02047D24 f0432de9
	sub      sp, sp, #0xc             ; 02047D28 0cd04de2
	mov      sb, r0                   ; 02047D2C 0090a0e1
	ldr      r4, [sb, #8]             ; 02047D30 084099e5
	mov      r6, r3                   ; 02047D34 0360a0e1
	ldr      r3, [r4, #0x44]          ; 02047D38 443094e5
	mov      r8, r1                   ; 02047D3C 0180a0e1
	add      r5, r3, #7               ; 02047D40 075083e2
	mov      r7, r2                   ; 02047D44 0270a0e1
	cmp      r6, r5                   ; 02047D48 050056e1
	bge      .loc_02047D68            ; 02047D4C 050000aa
	bl       Sub_02047338             ; 02047D50 78fdffeb
	cmp      r0, #0                   ; 02047D54 000050e3
	movne    r0, #1                   ; 02047D58 0100a013
	add      sp, sp, #0xc             ; 02047D5C 0cd08de2
	moveq    r0, #0                   ; 02047D60 0000a003
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02047D64 f083bde8
.loc_02047D68:
	add      r0, r7, r3               ; 02047D68 030087e0
	mov      r1, #3                   ; 02047D6C 0310a0e3
	bl       Sub_0204725C             ; 02047D70 39fdffeb
	ldr      r1, [sb, #8]             ; 02047D74 081099e5
	mov      r4, r0                   ; 02047D78 0040a0e1
	ldr      r0, [r1, #0x44]          ; 02047D7C 440091e5
	mov      r1, #5                   ; 02047D80 0510a0e3
	add      r0, r7, r0               ; 02047D84 000087e0
	bl       Sub_0204725C             ; 02047D88 33fdffeb
	ldr      r2, [sb, #8]             ; 02047D8C 082099e5
	mov      r1, r0                   ; 02047D90 0010a0e1
	ldr      r0, [r2, #0x40]          ; 02047D94 400092e5
	cmp      r0, #2                   ; 02047D98 020050e3
	cmpeq    r8, #0                   ; 02047D9C 00005803
	addne    r7, r7, r5               ; 02047DA0 05708710
	subne    r6, r6, r5               ; 02047DA4 05604610
	bne      .loc_02047DE4            ; 02047DA8 0d00001a
	ldr      r0, [r2, #0x44]          ; 02047DAC 440092e5
	ldrb     r2, [r7]                 ; 02047DB0 0020d7e5
	add      r0, r0, #5               ; 02047DB4 050080e2
	strb     r2, [r7, r0]             ; 02047DB8 0020c7e7
	ldr      r0, [sb, #8]             ; 02047DBC 080099e5
	ldrb     r2, [r7, #1]             ; 02047DC0 0120d7e5
	ldr      r0, [r0, #0x44]          ; 02047DC4 440090e5
	add      r0, r0, #6               ; 02047DC8 060080e2
	strb     r2, [r7, r0]             ; 02047DCC 0020c7e7
	ldr      r0, [sb, #8]             ; 02047DD0 080099e5
	ldr      r0, [r0, #0x44]          ; 02047DD4 440090e5
	sub      r0, r5, r0               ; 02047DD8 000045e0
	add      r7, r7, r0               ; 02047DDC 007087e0
	sub      r6, r6, r0               ; 02047DE0 006046e0
.loc_02047DE4:
	mov      r0, sb                   ; 02047DE4 0900a0e1
	bl       Sub_02047378             ; 02047DE8 62fdffeb
	cmp      r0, #0                   ; 02047DEC 000050e3
	addeq    sp, sp, #0xc             ; 02047DF0 0cd08d02
	moveq    r0, #0                   ; 02047DF4 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02047DF8 f083bd08
	ldrh     r1, [sb, #0x66]          ; 02047DFC b616d9e1
	cmp      r4, r1                   ; 02047E00 010054e1
	bne      .loc_02047E50            ; 02047E04 1100001a
	mov      r0, sb                   ; 02047E08 0900a0e1
	bl       Timer_02047CFC           ; 02047E0C baffffeb
	mov      r0, sb                   ; 02047E10 0900a0e1
	mov      r1, r8                   ; 02047E14 0810a0e1
	mov      r2, r7                   ; 02047E18 0720a0e1
	mov      r3, r6                   ; 02047E1C 0630a0e1
	bl       Sub_02047934             ; 02047E20 c3feffeb
	cmp      r0, #0                   ; 02047E24 000050e3
	addeq    sp, sp, #0xc             ; 02047E28 0cd08d02
	moveq    r0, #0                   ; 02047E2C 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02047E30 f083bd08
	mov      r0, sb                   ; 02047E34 0900a0e1
	bl       Sub_02047C7C             ; 02047E38 8fffffeb
	cmp      r0, #0                   ; 02047E3C 000050e3
	movne    r0, #1                   ; 02047E40 0100a013
	add      sp, sp, #0xc             ; 02047E44 0cd08de2
	moveq    r0, #0                   ; 02047E48 0000a003
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02047E4C f083bde8
.loc_02047E50:
	mov      r0, r4                   ; 02047E50 0400a0e1
	bl       Sub_02047290             ; 02047E54 0dfdffeb
	cmp      r0, #0                   ; 02047E58 000050e3
	bge      .loc_02047E74            ; 02047E5C 040000aa
	mov      r0, sb                   ; 02047E60 0900a0e1
	bl       Timer_02047CFC           ; 02047E64 a4ffffeb
	add      sp, sp, #0xc             ; 02047E68 0cd08de2
	mov      r0, #1                   ; 02047E6C 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02047E70 f083bde8
.loc_02047E74:
	add      r5, sp, #8               ; 02047E74 08508de2
	str      r6, [sp]                 ; 02047E78 00608de5
	mov      r0, sb                   ; 02047E7C 0900a0e1
	mov      r1, r8                   ; 02047E80 0810a0e1
	mov      r2, r4                   ; 02047E84 0420a0e1
	mov      r3, r7                   ; 02047E88 0730a0e1
	str      r5, [sp, #4]             ; 02047E8C 04508de5
	bl       Sub_02047A48             ; 02047E90 ecfeffeb
	cmp      r0, #0                   ; 02047E94 000050e3
	addeq    sp, sp, #0xc             ; 02047E98 0cd08d02
	moveq    r0, #0                   ; 02047E9C 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02047EA0 f083bd08
	ldr      r0, [sp, #8]             ; 02047EA4 08009de5
	cmp      r0, #0                   ; 02047EA8 000050e3
	beq      .loc_02047EC8            ; 02047EAC 0500000a
	mov      r0, sb                   ; 02047EB0 0900a0e1
	bl       Sub_0204734C             ; 02047EB4 24fdffeb
	cmp      r0, #0                   ; 02047EB8 000050e3
	addeq    sp, sp, #0xc             ; 02047EBC 0cd08d02
	moveq    r0, #0                   ; 02047EC0 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02047EC4 f083bd08
.loc_02047EC8:
	mov      r0, #1                   ; 02047EC8 0100a0e3
	add      sp, sp, #0xc             ; 02047ECC 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02047ED0 f083bde8


Sub_02047ED4::
; General logic (not yet identified)
; arm at 0x02047ED4, 0x50 bytes
; calls: Sub_02047338, Sub_0204725C, Sub_02047378
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02047ED4 38402de9
	mov      r5, r0                   ; 02047ED8 0050a0e1
	cmp      r2, #2                   ; 02047EDC 020052e3
	beq      .loc_02047EF8            ; 02047EE0 0400000a
	bl       Sub_02047338             ; 02047EE4 13fdffeb
	cmp      r0, #0                   ; 02047EE8 000050e3
	movne    r0, #1                   ; 02047EEC 0100a013
	moveq    r0, #0                   ; 02047EF0 0000a003
	pop      {r3, r4, r5, pc}         ; 02047EF4 3880bde8
.loc_02047EF8:
	mov      r4, #0                   ; 02047EF8 0040a0e3
	mov      r0, r1                   ; 02047EFC 0100a0e1
	mov      r1, r4                   ; 02047F00 0410a0e1
	bl       Sub_0204725C             ; 02047F04 d4fcffeb
	mov      r1, r0                   ; 02047F08 0010a0e1
	mov      r0, r5                   ; 02047F0C 0500a0e1
	bl       Sub_02047378             ; 02047F10 18fdffeb
	cmp      r0, #0                   ; 02047F14 000050e3
	movne    r4, #1                   ; 02047F18 0140a013
	mov      r0, r4                   ; 02047F1C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02047F20 3880bde8


Sub_02047F24::
; Contains a loop
; arm at 0x02047F24, 0xE0 bytes
; calls: Sub_0204725C, Sub_02047338, ArrayGetCount, ArrayGetElement, Sub_02047290, Timer_02049038
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02047F24 f8432de9
	mov      r8, r1                   ; 02047F28 0180a0e1
	mov      r5, #0                   ; 02047F2C 0050a0e3
	mov      r4, r0                   ; 02047F30 0040a0e1
	mov      r0, r8                   ; 02047F34 0800a0e1
	mov      r1, r5                   ; 02047F38 0510a0e1
	mov      r7, r2                   ; 02047F3C 0270a0e1
	bl       Sub_0204725C             ; 02047F40 c5fcffeb
	mov      r6, r0                   ; 02047F44 0060a0e1
	cmp      r7, #2                   ; 02047F48 020057e3
	moveq    r7, r6                   ; 02047F4C 0670a001
	beq      .loc_02047F88            ; 02047F50 0c00000a
	cmp      r7, #4                   ; 02047F54 040057e3
	bne      .loc_02047F70            ; 02047F58 0400001a
	mov      r0, r8                   ; 02047F5C 0800a0e1
	mov      r1, #2                   ; 02047F60 0210a0e3
	bl       Sub_0204725C             ; 02047F64 bcfcffeb
	mov      r7, r0                   ; 02047F68 0070a0e1
	b        .loc_02047F88            ; 02047F6C 050000ea
.loc_02047F70:
	mov      r0, r4                   ; 02047F70 0400a0e1
	bl       Sub_02047338             ; 02047F74 effcffeb
	cmp      r0, #0                   ; 02047F78 000050e3
	movne    r5, #1                   ; 02047F7C 0150a013
	mov      r0, r5                   ; 02047F80 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02047F84 f883bde8
.loc_02047F88:
	ldr      r0, [r4, #0x60]          ; 02047F88 600094e5
	bl       ArrayGetCount            ; 02047F8C 17afffeb
	mov      r8, r0                   ; 02047F90 0080a0e1
	cmp      r8, #0                   ; 02047F94 000058e3
	mov      sb, #0                   ; 02047F98 0090a0e3
	ble      .loc_02047FFC            ; 02047F9C 160000da
.loc_02047FA0:
	ldr      r0, [r4, #0x60]          ; 02047FA0 600094e5
	mov      r1, sb                   ; 02047FA4 0910a0e1
	bl       ArrayGetElement          ; 02047FA8 12afffeb
	mov      r5, r0                   ; 02047FAC 0050a0e1
	ldrh     r0, [r5, #8]             ; 02047FB0 b800d5e1
	mov      r1, r6                   ; 02047FB4 0610a0e1
	bl       Sub_02047290             ; 02047FB8 b4fcffeb
	cmp      r0, #0                   ; 02047FBC 000050e3
	blt      .loc_02047FF0            ; 02047FC0 0a0000ba
	ldrh     r0, [r5, #8]             ; 02047FC4 b800d5e1
	mov      r1, r7                   ; 02047FC8 0710a0e1
	bl       Sub_02047290             ; 02047FCC affcffeb
	cmp      r0, #0                   ; 02047FD0 000050e3
	bgt      .loc_02047FF0            ; 02047FD4 050000ca
	mov      r0, r4                   ; 02047FD8 0400a0e1
	mov      r1, r5                   ; 02047FDC 0510a0e1
	bl       Timer_02049038           ; 02047FE0 140400eb
	cmp      r0, #0                   ; 02047FE4 000050e3
	moveq    r0, #0                   ; 02047FE8 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02047FEC f883bd08
.loc_02047FF0:
	add      sb, sb, #1               ; 02047FF0 019089e2
	cmp      sb, r8                   ; 02047FF4 080059e1
	blt      .loc_02047FA0            ; 02047FF8 e8ffffba
.loc_02047FFC:
	mov      r0, #1                   ; 02047FFC 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02048000 f883bde8


Thunk_02048004::
; Thunk/veneer: forwards control to another routine
; arm at 0x02048004, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02048004 00c09fe5
	bx       ip                       ; 02048008 1cff2fe1
	; func pointer -> Sub_02048F80
	.word    0x02048F80          ; 0204800C


Timer_02048010::
; References strings: "time"
; arm at 0x02048010, 0x94 bytes, class: timer
; calls: Strlen_0201C66C, Timer_020358B4, Sub_020465A0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02048010 38402de9
	mov      r4, r0                   ; 02048014 0040a0e1
	ldr      r0, [r4, #0x34]          ; 02048018 340094e5
	mov      r5, r1                   ; 0204801C 0150a0e1
	cmp      r0, #0                   ; 02048020 000050e3
	moveq    r0, #1                   ; 02048024 0100a003
	popeq    {r3, r4, r5, pc}         ; 02048028 3880bd08
	cmp      r2, #8                   ; 0204802C 080052e3
	movne    r0, #1                   ; 02048030 0100a013
	popne    {r3, r4, r5, pc}         ; 02048034 3880bd18
	; string "time"
	ldr      r1, [pc, #0x60]          ; 02048038 60109fe5
	mov      r0, r5                   ; 0204803C 0500a0e1
	mov      r2, #4                   ; 02048040 0420a0e3
	bl       Strlen_0201C66C          ; 02048044 8851ffeb
	cmp      r0, #0                   ; 02048048 000050e3
	movne    r0, #1                   ; 0204804C 0100a013
	popne    {r3, r4, r5, pc}         ; 02048050 3880bd18
	ldrb     r3, [r5, #4]             ; 02048054 0430d5e5
	ldrb     r2, [r5, #5]             ; 02048058 0520d5e5
	add      ip, sp, #0               ; 0204805C 00c08de2
	ldrb     r1, [r5, #6]             ; 02048060 0610d5e5
	ldrb     r0, [r5, #7]             ; 02048064 0700d5e5
	strb     r3, [ip]                 ; 02048068 0030cce5
	strb     r2, [ip, #1]             ; 0204806C 0120cce5
	strb     r1, [ip, #2]             ; 02048070 0210cce5
	strb     r0, [ip, #3]             ; 02048074 0300cce5
	bl       Timer_020358B4           ; 02048078 0db6ffeb
	mov      r2, r0                   ; 0204807C 0020a0e1
	ldr      r1, [sp]                 ; 02048080 00109de5
	mov      r0, r4                   ; 02048084 0400a0e1
	sub      r1, r2, r1               ; 02048088 011042e0
	bl       Sub_020465A0             ; 0204808C 43f9ffeb
	cmp      r0, #0                   ; 02048090 000050e3
	movne    r0, #1                   ; 02048094 0100a013
	moveq    r0, #0                   ; 02048098 0000a003
	pop      {r3, r4, r5, pc}         ; 0204809C 3880bde8
	; ptr to string "time"
	.word    0x0214E1E8          ; 020480A0


Sub_020480A4::
; General logic (not yet identified)
; arm at 0x020480A4, 0x38 bytes
; calls: Sub_020472A0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020480A4 08402de9
	ldr      r1, [r0, #0xc]           ; 020480A8 0c1090e5
	cmp      r1, #7                   ; 020480AC 070051e3
	moveq    r0, #1                   ; 020480B0 0100a003
	popeq    {r3, pc}                 ; 020480B4 0880bd08
	mov      r2, #0                   ; 020480B8 0020a0e3
	cmp      r1, #6                   ; 020480BC 060051e3
	movne    r2, #1                   ; 020480C0 0120a013
	mov      r1, #2                   ; 020480C4 0210a0e3
	bl       Sub_020472A0             ; 020480C8 74fcffeb
	cmp      r0, #0                   ; 020480CC 000050e3
	moveq    r0, #0                   ; 020480D0 0000a003
	movne    r0, #1                   ; 020480D4 0100a013
	pop      {r3, pc}                 ; 020480D8 0880bde8


Sub_020480DC::
; General logic (not yet identified)
; arm at 0x020480DC, 0xC4 bytes
; calls: Sub_02047ED4, Sub_02047F24, Thunk_02048004, Timer_02048010, Sub_020480A4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020480DC 08402de9
	ldr      ip, [r0, #8]             ; 020480E0 08c090e5
	cmp      r1, #0x64                ; 020480E4 640051e3
	ldr      ip, [ip, #0x44]          ; 020480E8 44c09ce5
	add      lr, ip, #3               ; 020480EC 03e08ce2
	sub      ip, r3, lr               ; 020480F0 0ec043e0
	bne      .loc_02048114            ; 020480F4 0600001a
	add      r1, r2, lr               ; 020480F8 0e1082e0
	mov      r2, ip                   ; 020480FC 0c20a0e1
	bl       Sub_02047ED4             ; 02048100 73ffffeb
	cmp      r0, #0                   ; 02048104 000050e3
	bne      .loc_02048198            ; 02048108 2200001a
	mov      r0, #0                   ; 0204810C 0000a0e3
	pop      {r3, pc}                 ; 02048110 0880bde8
.loc_02048114:
	cmp      r1, #0x65                ; 02048114 650051e3
	bne      .loc_02048138            ; 02048118 0600001a
	add      r1, r2, lr               ; 0204811C 0e1082e0
	mov      r2, ip                   ; 02048120 0c20a0e1
	bl       Sub_02047F24             ; 02048124 7effffeb
	cmp      r0, #0                   ; 02048128 000050e3
	bne      .loc_02048198            ; 0204812C 1900001a
	mov      r0, #0                   ; 02048130 0000a0e3
	pop      {r3, pc}                 ; 02048134 0880bde8
.loc_02048138:
	cmp      r1, #0x66                ; 02048138 660051e3
	bne      .loc_0204815C            ; 0204813C 0600001a
	mov      r1, r2                   ; 02048140 0210a0e1
	mov      r2, r3                   ; 02048144 0320a0e1
	bl       Thunk_02048004           ; 02048148 adffffeb
	cmp      r0, #0                   ; 0204814C 000050e3
	bne      .loc_02048198            ; 02048150 1000001a
	mov      r0, #0                   ; 02048154 0000a0e3
	pop      {r3, pc}                 ; 02048158 0880bde8
.loc_0204815C:
	cmp      r1, #0x67                ; 0204815C 670051e3
	bne      .loc_02048180            ; 02048160 0600001a
	add      r1, r2, lr               ; 02048164 0e1082e0
	mov      r2, ip                   ; 02048168 0c20a0e1
	bl       Timer_02048010           ; 0204816C a7ffffeb
	cmp      r0, #0                   ; 02048170 000050e3
	bne      .loc_02048198            ; 02048174 0700001a
	mov      r0, #0                   ; 02048178 0000a0e3
	pop      {r3, pc}                 ; 0204817C 0880bde8
.loc_02048180:
	cmp      r1, #0x68                ; 02048180 680051e3
	bne      .loc_02048198            ; 02048184 0300001a
	bl       Sub_020480A4             ; 02048188 c5ffffeb
	cmp      r0, #0                   ; 0204818C 000050e3
	moveq    r0, #0                   ; 02048190 0000a003
	popeq    {r3, pc}                 ; 02048194 0880bd08
.loc_02048198:
	mov      r0, #1                   ; 02048198 0100a0e3
	pop      {r3, pc}                 ; 0204819C 0880bde8


Sub_020481A0::
; General logic (not yet identified)
; arm at 0x020481A0, 0x2F8 bytes
; calls: Sub_02049138, Sub_020467C0, Strlen_0201C66C, Sub_020468AC, Sub_02048FB0, Sub_02046978, Sub_02048F94, Sub_02047474 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020481A0 f84f2de9
	sub      sp, sp, #0x18            ; 020481A4 18d04de2
	mov      sl, r0                   ; 020481A8 00a0a0e1
	ldr      r6, [sp, #0x40]          ; 020481AC 40609de5
	mov      r8, r2                   ; 020481B0 0280a0e1
	ldr      r4, [sl, #0x44]          ; 020481B4 44409ae5
	mov      sb, r1                   ; 020481B8 0190a0e1
	mov      r7, r3                   ; 020481BC 0370a0e1
	mov      r1, r7                   ; 020481C0 0710a0e1
	mov      r2, r6                   ; 020481C4 0620a0e1
	sub      fp, r8, r4               ; 020481C8 04b048e0
	add      r4, sb, r4               ; 020481CC 044089e0
	bl       Sub_02049138             ; 020481D0 d80300eb
	str      r0, [sp, #0x14]          ; 020481D4 14008de5
	ldr      r0, [sl, #0x2c]          ; 020481D8 2c009ae5
	cmp      r0, #0                   ; 020481DC 000050e3
	beq      .loc_02048218            ; 020481E0 0c00000a
	mov      r5, #0                   ; 020481E4 0050a0e3
	stm      sp, {r5, sb}             ; 020481E8 20028de8
	str      r8, [sp, #8]             ; 020481EC 08808de5
	str      r5, [sp, #0xc]           ; 020481F0 0c508de5
	ldr      r1, [sp, #0x14]          ; 020481F4 14109de5
	mov      r0, sl                   ; 020481F8 0a00a0e1
	mov      r2, r7                   ; 020481FC 0720a0e1
	mov      r3, r6                   ; 02048200 0630a0e1
	bl       Sub_020467C0             ; 02048204 6df9ffeb
	cmp      r0, #0                   ; 02048208 000050e3
	addeq    sp, sp, #0x18            ; 0204820C 18d08d02
	moveq    r0, r5                   ; 02048210 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048214 f88fbd08
.loc_02048218:
	cmp      fp, #2                   ; 02048218 02005be3
	ble      .loc_0204823C            ; 0204821C 060000da
	; ptr 0x0214E1F0
	ldr      r1, [pc, #0x26c]         ; 02048220 6c129fe5
	mov      r0, r4                   ; 02048224 0400a0e1
	mov      r2, #2                   ; 02048228 0220a0e3
	bl       Strlen_0201C66C          ; 0204822C 0e51ffeb
	cmp      r0, #0                   ; 02048230 000050e3
	moveq    r5, #1                   ; 02048234 0150a003
	beq      .loc_02048240            ; 02048238 0000000a
.loc_0204823C:
	mov      r5, #0                   ; 0204823C 0050a0e3
.loc_02048240:
	ldr      r0, [sp, #0x14]          ; 02048240 14009de5
	cmp      r0, #0                   ; 02048244 000050e3
	bne      .loc_02048344            ; 02048248 3d00001a
	add      ip, sp, #0x10            ; 0204824C 10c08de2
	mov      r0, sl                   ; 02048250 0a00a0e1
	mov      r1, r7                   ; 02048254 0710a0e1
	mov      r2, r6                   ; 02048258 0620a0e1
	mov      r3, sb                   ; 0204825C 0930a0e1
	stm      sp, {r8, ip}             ; 02048260 00118de8
	bl       Sub_020468AC             ; 02048264 90f9ffeb
	cmp      r0, #0                   ; 02048268 000050e3
	addeq    sp, sp, #0x18            ; 0204826C 18d08d02
	moveq    r0, #0                   ; 02048270 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048274 f88fbd08
	ldr      r0, [sp, #0x10]          ; 02048278 10009de5
	cmp      r0, #0                   ; 0204827C 000050e3
	addne    sp, sp, #0x18            ; 02048280 18d08d12
	movne    r0, #1                   ; 02048284 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048288 f88fbd18
	cmp      r5, #0                   ; 0204828C 000055e3
	beq      .loc_020482A0            ; 02048290 0200000a
	ldrb     r0, [r4, #2]             ; 02048294 0200d4e5
	cmp      r0, #1                   ; 02048298 010050e3
	beq      .loc_020482E0            ; 0204829C 0f00000a
.loc_020482A0:
	cmp      r5, #0                   ; 020482A0 000055e3
	beq      .loc_020482B4            ; 020482A4 0200000a
	ldrb     r0, [r4, #2]             ; 020482A8 0200d4e5
	cmp      r0, #0x68                ; 020482AC 680050e3
	beq      .loc_020482D4            ; 020482B0 0700000a
.loc_020482B4:
	mov      r0, sl                   ; 020482B4 0a00a0e1
	mov      r1, r7                   ; 020482B8 0710a0e1
	mov      r2, r6                   ; 020482BC 0620a0e1
	bl       Sub_02048FB0             ; 020482C0 3a0300eb
	cmp      r0, #0                   ; 020482C4 000050e3
	addeq    sp, sp, #0x18            ; 020482C8 18d08d02
	moveq    r0, #0                   ; 020482CC 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020482D0 f88fbd08
.loc_020482D4:
	add      sp, sp, #0x18            ; 020482D4 18d08de2
	mov      r0, #1                   ; 020482D8 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020482DC f88fbde8
.loc_020482E0:
	ldr      r0, [sl, #0x20]          ; 020482E0 20009ae5
	cmp      r0, #0                   ; 020482E4 000050e3
	addeq    sp, sp, #0x18            ; 020482E8 18d08d02
	moveq    r0, #1                   ; 020482EC 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020482F0 f88fbd08
	add      r1, sp, #0x14            ; 020482F4 14108de2
	mov      r0, sl                   ; 020482F8 0a00a0e1
	mov      r2, r7                   ; 020482FC 0720a0e1
	mov      r3, r6                   ; 02048300 0630a0e1
	bl       Sub_02046978             ; 02048304 9bf9ffeb
	cmp      r0, #0                   ; 02048308 000050e3
	beq      .loc_02048344            ; 0204830C 0c00000a
	cmp      r0, #5                   ; 02048310 050050e3
	beq      .loc_02048338            ; 02048314 0700000a
	mov      r0, sl                   ; 02048318 0a00a0e1
	mov      r1, r7                   ; 0204831C 0710a0e1
	mov      r2, r6                   ; 02048320 0620a0e1
	bl       Sub_02048FB0             ; 02048324 210300eb
	cmp      r0, #0                   ; 02048328 000050e3
	addeq    sp, sp, #0x18            ; 0204832C 18d08d02
	moveq    r0, #0                   ; 02048330 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048334 f88fbd08
.loc_02048338:
	add      sp, sp, #0x18            ; 02048338 18d08de2
	mov      r0, #1                   ; 0204833C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048340 f88fbde8
.loc_02048344:
	ldr      r0, [sp, #0x14]          ; 02048344 14009de5
	ldr      r1, [r0, #0xc]           ; 02048348 0c1090e5
	cmp      r1, #7                   ; 0204834C 070051e3
	bne      .loc_02048388            ; 02048350 0c00001a
	cmp      r5, #0                   ; 02048354 000055e3
	beq      .loc_02048368            ; 02048358 0200000a
	ldrb     r1, [r4, #2]             ; 0204835C 0210d4e5
	cmp      r1, #0x68                ; 02048360 680051e3
	beq      .loc_0204837C            ; 02048364 0400000a
.loc_02048368:
	bl       Sub_02048F94             ; 02048368 090300eb
	cmp      r0, #0                   ; 0204836C 000050e3
	addeq    sp, sp, #0x18            ; 02048370 18d08d02
	moveq    r0, #0                   ; 02048374 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048378 f88fbd08
.loc_0204837C:
	add      sp, sp, #0x18            ; 0204837C 18d08de2
	mov      r0, #1                   ; 02048380 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048384 f88fbde8
.loc_02048388:
	cmp      r5, #0                   ; 02048388 000055e3
	beq      .loc_020483CC            ; 0204838C 0e00000a
	cmp      fp, #4                   ; 02048390 04005be3
	blt      .loc_020483CC            ; 02048394 0c0000ba
	; ptr 0x0214E1F0
	ldr      r1, [pc, #0xf4]          ; 02048398 f4109fe5
	add      r0, r4, #2               ; 0204839C 020084e2
	mov      r2, #2                   ; 020483A0 0220a0e3
	bl       Strlen_0201C66C          ; 020483A4 b050ffeb
	cmp      r0, #0                   ; 020483A8 000050e3
	bne      .loc_020483CC            ; 020483AC 0600001a
	ldrb     r1, [sb, #1]             ; 020483B0 0110d9e5
	ldrb     r0, [sb]                 ; 020483B4 0000d9e5
	add      r4, r4, #2               ; 020483B8 024084e2
	strb     r1, [sb, #3]             ; 020483BC 0310c9e5
	strb     r0, [sb, #2]!            ; 020483C0 0200e9e5
	sub      r8, r8, #2               ; 020483C4 028048e2
	mov      r5, #0                   ; 020483C8 0050a0e3
.loc_020483CC:
	cmp      r5, #0                   ; 020483CC 000055e3
	bne      .loc_02048440            ; 020483D0 1a00001a
	ldr      r0, [sp, #0x14]          ; 020483D4 14009de5
	ldr      r1, [r0, #0xc]           ; 020483D8 0c1090e5
	cmp      r1, #5                   ; 020483DC 050051e3
	bge      .loc_02048418            ; 020483E0 0c0000aa
	add      r4, sp, #0x10            ; 020483E4 10408de2
	str      r8, [sp]                 ; 020483E8 00808de5
	mov      r0, sl                   ; 020483EC 0a00a0e1
	mov      r1, r7                   ; 020483F0 0710a0e1
	mov      r2, r6                   ; 020483F4 0620a0e1
	mov      r3, sb                   ; 020483F8 0930a0e1
	str      r4, [sp, #4]             ; 020483FC 04408de5
	bl       Sub_020468AC             ; 02048400 29f9ffeb
	cmp      r0, #0                   ; 02048404 000050e3
	bne      .loc_02048434            ; 02048408 0900001a
	add      sp, sp, #0x18            ; 0204840C 18d08de2
	mov      r0, #0                   ; 02048410 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048414 f88fbde8
.loc_02048418:
	mov      r1, sb                   ; 02048418 0910a0e1
	mov      r2, r8                   ; 0204841C 0820a0e1
	bl       Sub_02047474             ; 02048420 13fcffeb
	cmp      r0, #0                   ; 02048424 000050e3
	addeq    sp, sp, #0x18            ; 02048428 18d08d02
	moveq    r0, #0                   ; 0204842C 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048430 f88fbd08
.loc_02048434:
	add      sp, sp, #0x18            ; 02048434 18d08de2
	mov      r0, #1                   ; 02048438 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204843C f88fbde8
.loc_02048440:
	ldrb     r1, [r4, #2]             ; 02048440 0210d4e5
	cmp      r1, #8                   ; 02048444 080051e3
	bge      .loc_02048470            ; 02048448 080000aa
	ldr      r0, [sp, #0x14]          ; 0204844C 14009de5
	mov      r2, sb                   ; 02048450 0920a0e1
	mov      r3, r8                   ; 02048454 0830a0e1
	bl       Sub_02047D24             ; 02048458 31feffeb
	cmp      r0, #0                   ; 0204845C 000050e3
	movne    r0, #1                   ; 02048460 0100a013
	add      sp, sp, #0x18            ; 02048464 18d08de2
	moveq    r0, #0                   ; 02048468 0000a003
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204846C f88fbde8
.loc_02048470:
	ldr      r0, [sp, #0x14]          ; 02048470 14009de5
	mov      r2, sb                   ; 02048474 0920a0e1
	mov      r3, r8                   ; 02048478 0830a0e1
	bl       Sub_020480DC             ; 0204847C 16ffffeb
	cmp      r0, #0                   ; 02048480 000050e3
	movne    r0, #1                   ; 02048484 0100a013
	moveq    r0, #0                   ; 02048488 0000a003
	add      sp, sp, #0x18            ; 0204848C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048490 f88fbde8
	.word    0x0214E1F0          ; 02048494


Timer_02048498::
; General logic (not yet identified)
; arm at 0x02048498, 0x100 bytes, class: timer
; calls: Sub_02049138, Sub_020467C0, Timer_020358B4, Sub_020472A0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02048498 f0412de9
	sub      sp, sp, #0x10            ; 0204849C 10d04de2
	mov      r8, r0                   ; 020484A0 0080a0e1
	mov      r7, r1                   ; 020484A4 0170a0e1
	mov      r6, r2                   ; 020484A8 0260a0e1
	mov      r5, #1                   ; 020484AC 0150a0e3
	bl       Sub_02049138             ; 020484B0 200300eb
	ldr      r1, [r8, #0x2c]          ; 020484B4 2c1098e5
	mov      r4, r0                   ; 020484B8 0040a0e1
	cmp      r1, #0                   ; 020484BC 000051e3
	beq      .loc_020484FC            ; 020484C0 0d00000a
	str      r5, [sp]                 ; 020484C4 00508de5
	mov      r5, #0                   ; 020484C8 0050a0e3
	str      r5, [sp, #4]             ; 020484CC 04508de5
	str      r5, [sp, #8]             ; 020484D0 08508de5
	mov      r0, r8                   ; 020484D4 0800a0e1
	mov      r1, r4                   ; 020484D8 0410a0e1
	mov      r2, r7                   ; 020484DC 0720a0e1
	mov      r3, r6                   ; 020484E0 0630a0e1
	str      r5, [sp, #0xc]           ; 020484E4 0c508de5
	bl       Sub_020467C0             ; 020484E8 b4f8ffeb
	cmp      r0, #0                   ; 020484EC 000050e3
	addeq    sp, sp, #0x10            ; 020484F0 10d08d02
	moveq    r0, r5                   ; 020484F4 0500a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 020484F8 f081bd08
.loc_020484FC:
	cmp      r4, #0                   ; 020484FC 000054e3
	addeq    sp, sp, #0x10            ; 02048500 10d08d02
	moveq    r0, #1                   ; 02048504 0100a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02048508 f081bd08
	ldr      r0, [r4, #0xc]           ; 0204850C 0c0094e5
	cmp      r0, #0                   ; 02048510 000050e3
	bne      .loc_0204856C            ; 02048514 1400001a
	ldr      r0, [r4, #0x20]          ; 02048518 200094e5
	cmp      r0, #0                   ; 0204851C 000050e3
	beq      .loc_0204853C            ; 02048520 0500000a
	bl       Timer_020358B4           ; 02048524 e2b4ffeb
	ldr      r2, [r4, #0x1c]          ; 02048528 1c2094e5
	ldr      r1, [r4, #0x20]          ; 0204852C 201094e5
	sub      r0, r0, r2               ; 02048530 020040e0
	cmp      r0, r1                   ; 02048534 010050e1
	bhs      .loc_02048548            ; 02048538 0200002a
.loc_0204853C:
	add      sp, sp, #0x10            ; 0204853C 10d08de2
	mov      r0, #1                   ; 02048540 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02048544 f081bde8
.loc_02048548:
	mov      r0, r4                   ; 02048548 0400a0e1
	mov      r1, #6                   ; 0204854C 0610a0e3
	mov      r2, #1                   ; 02048550 0120a0e3
	bl       Sub_020472A0             ; 02048554 51fbffeb
	cmp      r0, #0                   ; 02048558 000050e3
	bne      .loc_0204858C            ; 0204855C 0a00001a
	add      sp, sp, #0x10            ; 02048560 10d08de2
	mov      r0, #0                   ; 02048564 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02048568 f081bde8
.loc_0204856C:
	mov      r0, r4                   ; 0204856C 0400a0e1
	mov      r1, #2                   ; 02048570 0210a0e3
	mov      r2, #1                   ; 02048574 0120a0e3
	bl       Sub_020472A0             ; 02048578 48fbffeb
	cmp      r0, #0                   ; 0204857C 000050e3
	addeq    sp, sp, #0x10            ; 02048580 10d08d02
	moveq    r0, #0                   ; 02048584 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02048588 f081bd08
.loc_0204858C:
	mov      r0, #1                   ; 0204858C 0100a0e3
	add      sp, sp, #0x10            ; 02048590 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02048594 f081bde8


Sub_02048598::
; General logic (not yet identified)
; arm at 0x02048598, 0xA0 bytes
; calls: Sub_02049138, Sub_020467C0, Sub_020472A0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02048598 f8432de9
	sub      sp, sp, #0x10            ; 0204859C 10d04de2
	mov      r8, r0                   ; 020485A0 0080a0e1
	mov      r7, r1                   ; 020485A4 0170a0e1
	mov      r6, r2                   ; 020485A8 0260a0e1
	mov      r5, r3                   ; 020485AC 0350a0e1
	bl       Sub_02049138             ; 020485B0 e00200eb
	ldr      r1, [r8, #0x2c]          ; 020485B4 2c1098e5
	mov      r4, r0                   ; 020485B8 0040a0e1
	cmp      r1, #0                   ; 020485BC 000051e3
	beq      .loc_02048600            ; 020485C0 0e00000a
	mov      r0, #1                   ; 020485C4 0100a0e3
	str      r0, [sp]                 ; 020485C8 00008de5
	mov      sb, #0                   ; 020485CC 0090a0e3
	str      sb, [sp, #4]             ; 020485D0 04908de5
	str      sb, [sp, #8]             ; 020485D4 08908de5
	mov      r0, r8                   ; 020485D8 0800a0e1
	mov      r1, r4                   ; 020485DC 0410a0e1
	mov      r2, r7                   ; 020485E0 0720a0e1
	mov      r3, r6                   ; 020485E4 0630a0e1
	str      r5, [sp, #0xc]           ; 020485E8 0c508de5
	bl       Sub_020467C0             ; 020485EC 73f8ffeb
	cmp      r0, #0                   ; 020485F0 000050e3
	addeq    sp, sp, #0x10            ; 020485F4 10d08d02
	moveq    r0, sb                   ; 020485F8 0900a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020485FC f883bd08
.loc_02048600:
	cmp      r4, #0                   ; 02048600 000054e3
	addeq    sp, sp, #0x10            ; 02048604 10d08d02
	moveq    r0, #1                   ; 02048608 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204860C f883bd08
	mov      r5, #1                   ; 02048610 0150a0e3
	mov      r0, r4                   ; 02048614 0400a0e1
	mov      r2, r5                   ; 02048618 0520a0e1
	mov      r1, #6                   ; 0204861C 0610a0e3
	bl       Sub_020472A0             ; 02048620 1efbffeb
	cmp      r0, #0                   ; 02048624 000050e3
	moveq    r5, #0                   ; 02048628 0050a003
	mov      r0, r5                   ; 0204862C 0500a0e1
	add      sp, sp, #0x10            ; 02048630 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02048634 f883bde8


Sub_02048638::
; Contains a loop
; arm at 0x02048638, 0x188 bytes
; calls: Sub_0203567C, Sub_020353F0, Thunk_020354D0, Timer_02048498, Sub_02048598, Sub_020499E4, Sub_020481A0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02048638 f84f2de9
	sub      sp, sp, #0x5f0           ; 0204863C 5fde4de2
	mov      sl, r0                   ; 02048640 00a0a0e1
	ldr      r0, [sl]                 ; 02048644 00009ae5
	bl       Sub_0203567C             ; 02048648 0bb4ffeb
	cmp      r0, #0                   ; 0204864C 000050e3
	beq      .loc_020487B0            ; 02048650 5600000a
	mvn      r6, #0xe                 ; 02048654 0e60e0e3
	sub      r5, r6, #8               ; 02048658 085046e2
	sub      r4, r6, #0x14            ; 0204865C 144046e2
	add      r7, r6, #0xe             ; 02048660 0e7086e2
	mov      fp, #8                   ; 02048664 08b0a0e3
	add      sb, sp, #0x14            ; 02048668 14908de2
	mov      r8, #0                   ; 0204866C 0080a0e3
.loc_02048670:
	str      fp, [sp, #8]             ; 02048670 08b08de5
	add      r0, sp, #0xc             ; 02048674 0c008de2
	str      r0, [sp]                 ; 02048678 00008de5
	add      r0, sp, #8               ; 0204867C 08008de2
	str      r0, [sp, #4]             ; 02048680 04008de5
	ldr      r0, [sl]                 ; 02048684 00009ae5
	ldr      r2, [pc, #0x12c]         ; 02048688 2c219fe5
	mov      r1, sb                   ; 0204868C 0910a0e1
	mov      r3, r8                   ; 02048690 0830a0e1
	bl       Sub_020353F0             ; 02048694 55b3ffeb
	mov      r2, r0                   ; 02048698 0020a0e1
	cmp      r2, r7                   ; 0204869C 070052e1
	bne      .loc_0204875C            ; 020486A0 2d00001a
	ldr      r0, [sl]                 ; 020486A4 00009ae5
	bl       Thunk_020354D0           ; 020486A8 88b3ffeb
	cmp      r0, r6                   ; 020486AC 060050e1
	bne      .loc_020486F4            ; 020486B0 0f00001a
	ldrh     ip, [sp, #0xe]           ; 020486B4 bec0dde1
	ldr      r1, [sp, #0x10]          ; 020486B8 10109de5
	mov      r0, sl                   ; 020486BC 0a00a0e1
	asr      r2, ip, #8               ; 020486C0 4c24a0e1
	and      r3, r2, #0xff            ; 020486C4 ff3002e2
	lsl      r2, ip, #8               ; 020486C8 0c24a0e1
	and      r2, r2, #0xff00          ; 020486CC ff2c02e2
	orr      r2, r3, r2               ; 020486D0 022083e1
	lsl      r2, r2, #0x10            ; 020486D4 0228a0e1
	lsr      r2, r2, #0x10            ; 020486D8 2228a0e1
	bl       Timer_02048498           ; 020486DC 6dffffeb
	cmp      r0, #0                   ; 020486E0 000050e3
	bne      .loc_020487A0            ; 020486E4 2d00001a
	add      sp, sp, #0x5f0           ; 020486E8 5fde8de2
	mov      r0, r8                   ; 020486EC 0800a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020486F0 f88fbde8
.loc_020486F4:
	cmp      r0, r5                   ; 020486F4 050050e1
	bne      .loc_02048740            ; 020486F8 1000001a
	ldrh     ip, [sp, #0xe]           ; 020486FC bec0dde1
	ldr      r1, [sp, #0x10]          ; 02048700 10109de5
	mov      r0, sl                   ; 02048704 0a00a0e1
	asr      r2, ip, #8               ; 02048708 4c24a0e1
	and      r3, r2, #0xff            ; 0204870C ff3002e2
	lsl      r2, ip, #8               ; 02048710 0c24a0e1
	and      r2, r2, #0xff00          ; 02048714 ff2c02e2
	orr      r2, r3, r2               ; 02048718 022083e1
	lsl      r2, r2, #0x10            ; 0204871C 0228a0e1
	lsr      r2, r2, #0x10            ; 02048720 2228a0e1
	mov      r3, r8                   ; 02048724 0830a0e1
	bl       Sub_02048598             ; 02048728 9affffeb
	cmp      r0, #0                   ; 0204872C 000050e3
	bne      .loc_020487A0            ; 02048730 1a00001a
	add      sp, sp, #0x5f0           ; 02048734 5fde8de2
	mov      r0, r8                   ; 02048738 0800a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204873C f88fbde8
.loc_02048740:
	cmp      r0, r4                   ; 02048740 040050e1
	beq      .loc_020487A0            ; 02048744 1500000a
	mov      r0, sl                   ; 02048748 0a00a0e1
	bl       Sub_020499E4             ; 0204874C a40400eb
	add      sp, sp, #0x5f0           ; 02048750 5fde8de2
	mov      r0, r8                   ; 02048754 0800a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02048758 f88fbde8
.loc_0204875C:
	ldrh     ip, [sp, #0xe]           ; 0204875C bec0dde1
	mov      r0, sl                   ; 02048760 0a00a0e1
	mov      r1, sb                   ; 02048764 0910a0e1
	asr      r3, ip, #8               ; 02048768 4c34a0e1
	lsl      ip, ip, #8               ; 0204876C 0cc4a0e1
	and      r3, r3, #0xff            ; 02048770 ff3003e2
	and      ip, ip, #0xff00          ; 02048774 ffcc0ce2
	orr      r3, r3, ip               ; 02048778 0c3083e1
	lsl      r3, r3, #0x10            ; 0204877C 0338a0e1
	lsr      r3, r3, #0x10            ; 02048780 2338a0e1
	str      r3, [sp]                 ; 02048784 00308de5
	ldr      r3, [sp, #0x10]          ; 02048788 10309de5
	bl       Sub_020481A0             ; 0204878C 83feffeb
	cmp      r0, #0                   ; 02048790 000050e3
	addeq    sp, sp, #0x5f0           ; 02048794 5fde8d02
	moveq    r0, r8                   ; 02048798 0800a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204879C f88fbd08
.loc_020487A0:
	ldr      r0, [sl]                 ; 020487A0 00009ae5
	bl       Sub_0203567C             ; 020487A4 b4b3ffeb
	cmp      r0, #0                   ; 020487A8 000050e3
	bne      .loc_02048670            ; 020487AC afffff1a
.loc_020487B0:
	mov      r0, #1                   ; 020487B0 0100a0e3
	add      sp, sp, #0x5f0           ; 020487B4 5fde8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020487B8 f88fbde8
	.word    0x000005DC          ; 020487BC

