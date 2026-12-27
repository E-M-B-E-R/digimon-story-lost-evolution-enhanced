; format/format_021093BC.s  0x021093BC-0x02109AB4  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_021093BC::
; References strings: "TREE VIEW treeId=%d" | "tgtPos=(%d,%d)" | "moveMode=%s"
; Uses multiply instructions
; arm at 0x021093BC, 0x604 bytes, class: format
; calls: TaskGetCurrent, ScreenEffectIsIdle, Thunk_0207B3A0, TouchGetX, TouchGetY, Sub_0210B1AC, SoundEffectStop, SoundEffectPlay ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 021093BC f84f2de9
	mov      r7, #1                   ; 021093C0 0170a0e3
	mov      fp, #0                   ; 021093C4 00b0a0e3
	bl       TaskGetCurrent           ; 021093C8 5cbffdeb
	mov      r4, r0                   ; 021093CC 0040a0e1
	ldr      r2, [r4, #0x28]          ; 021093D0 282094e5
	mov      r5, fp                   ; 021093D4 0b50a0e1
	mov      r6, r5                   ; 021093D8 0560a0e1
	cmp      r2, #0                   ; 021093DC 000052e3
	beq      .loc_021093FC            ; 021093E0 0500000a
	cmp      r2, #0x3e8               ; 021093E4 fa0f52e3
	beq      .loc_02109414            ; 021093E8 0900000a
	ldr      r1, [pc, #0x5b0]         ; 021093EC b0159fe5
	cmp      r2, r1                   ; 021093F0 010052e1
	beq      .loc_02109988            ; 021093F4 6301000a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021093F8 f88fbde8
.loc_021093FC:
	mov      r0, #3                   ; 021093FC 0300a0e3
	bl       ScreenEffectIsIdle       ; 02109400 46c1fdeb
	cmp      r0, #0                   ; 02109404 000050e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02109408 f88fbd08
	mov      r0, #0x3e8               ; 0210940C fa0fa0e3
	str      r0, [r4, #0x28]          ; 02109410 280084e5
.loc_02109414:
	bl       Thunk_0207B3A0           ; 02109414 e1c7fdeb
	cmp      r0, #0                   ; 02109418 000050e3
	beq      .loc_021094DC            ; 0210941C 2e00000a
	ldr      r0, [r4, #0x40]          ; 02109420 400094e5
	ldr      sb, [r4, #0x44]          ; 02109424 449094e5
	ldr      r7, [r0, #8]             ; 02109428 087090e5
	ldr      r8, [r0, #0xc]           ; 0210942C 0c8090e5
	ldr      sl, [r4, #0x48]          ; 02109430 48a094e5
	bl       TouchGetX                ; 02109434 ddc7fdeb
	sub      r0, r0, #0x80            ; 02109438 800040e2
	add      r7, r7, r0, lsl #12      ; 0210943C 007687e0
	bl       TouchGetY                ; 02109440 dec7fdeb
	sub      r0, r0, #0x60            ; 02109444 600040e2
	add      r2, r4, #0x48            ; 02109448 482084e2
	add      r1, r8, r0, lsl #12      ; 0210944C 001688e0
	str      r2, [sp]                 ; 02109450 00208de5
	mov      r0, r7                   ; 02109454 0700a0e1
	mov      r2, fp                   ; 02109458 0b20a0e1
	add      r3, r4, #0x44            ; 0210945C 443084e2
	bl       Sub_0210B1AC             ; 02109460 510700eb
	cmp      r0, #0                   ; 02109464 000050e3
	streq    fp, [r4, #0x44]          ; 02109468 44b08405
	streq    fp, [r4, #0x48]          ; 0210946C 48b08405
	ldr      r0, [r4, #0x44]          ; 02109470 440094e5
	cmp      sb, r0                   ; 02109474 000059e1
	ldreq    r0, [r4, #0x48]          ; 02109478 48009405
	cmpeq    sl, r0                   ; 0210947C 00005a01
	bne      .loc_02109490            ; 02109480 0200001a
	ldr      r0, [r4, #0x20]          ; 02109484 200094e5
	tst      r0, #4                   ; 02109488 040010e3
	beq      .loc_021094A4            ; 0210948C 0400000a
.loc_02109490:
	mov      r7, #0xfe                ; 02109490 fe70a0e3
	mov      r0, r7                   ; 02109494 0700a0e1
	bl       SoundEffectStop          ; 02109498 8f0bfeeb
	mov      r0, r7                   ; 0210949C 0700a0e1
	bl       SoundEffectPlay          ; 021094A0 4b0bfeeb
.loc_021094A4:
	ldr      r1, [r4, #0x44]          ; 021094A4 441094e5
	ldr      r0, [r4, #0x48]          ; 021094A8 480094e5
	lsl      r1, r1, #0x18            ; 021094AC 011ca0e1
	lsl      r2, r0, #0x18            ; 021094B0 002ca0e1
	ldr      r0, [r4, #0x40]          ; 021094B4 400094e5
	asr      r1, r1, #0x18            ; 021094B8 411ca0e1
	asr      r2, r2, #0x18            ; 021094BC 422ca0e1
	bl       Sub_0210B438             ; 021094C0 dc0700eb
	mov      r0, r4                   ; 021094C4 0400a0e1
	bl       Format_02109AB4          ; 021094C8 790100eb
	ldr      r0, [r4, #0x20]          ; 021094CC 200094e5
	bic      r0, r0, #4               ; 021094D0 0400c0e3
	str      r0, [r4, #0x20]          ; 021094D4 200084e5
	b        .loc_021097D4            ; 021094D8 bd0000ea
.loc_021094DC:
	bl       Thunk_0207B370           ; 021094DC a3c7fdeb
	cmp      r0, #0                   ; 021094E0 000050e3
	beq      .loc_02109588            ; 021094E4 2700000a
	bl       TouchGetX                ; 021094E8 b0c7fdeb
	mov      r8, r0                   ; 021094EC 0080a0e1
	bl       TouchGetY                ; 021094F0 b2c7fdeb
	mov      sb, r0                   ; 021094F4 0090a0e1
	ldr      r0, [r4, #0x2c]          ; 021094F8 2c0094e5
	mov      r1, #0                   ; 021094FC 0010a0e3
	mov      r2, r8                   ; 02109500 0820a0e1
	mov      r3, sb                   ; 02109504 0930a0e1
	bl       CacheMpu_020E00F0        ; 02109508 f85affeb
	cmp      r0, #0                   ; 0210950C 000050e3
	moveq    r6, #1                   ; 02109510 0160a003
	beq      .loc_021097D4            ; 02109514 ae00000a
	ldr      r0, [r4, #0x30]          ; 02109518 300094e5
	cmp      r0, #1                   ; 0210951C 010050e3
	bne      .loc_02109544            ; 02109520 0700001a
	ldr      r0, [r4, #0x2c]          ; 02109524 2c0094e5
	mov      r2, r8                   ; 02109528 0820a0e1
	mov      r3, sb                   ; 0210952C 0930a0e1
	mov      r1, #2                   ; 02109530 0210a0e3
	bl       CacheMpu_020E00F0        ; 02109534 ed5affeb
	cmp      r0, #2                   ; 02109538 020050e3
	bne      .loc_02109544            ; 0210953C 0000001a
	b        .loc_0210967C            ; 02109540 4d0000ea
.loc_02109544:
	ldr      r0, [r4, #0x30]          ; 02109544 300094e5
	cmp      r0, #2                   ; 02109548 020050e3
	bne      .loc_0210957C            ; 0210954C 0a00001a
	ldr      r0, [r4, #0x2c]          ; 02109550 2c0094e5
	mov      r1, r7                   ; 02109554 0710a0e1
	mov      r2, r8                   ; 02109558 0820a0e1
	mov      r3, sb                   ; 0210955C 0930a0e1
	bl       CacheMpu_020E00F0        ; 02109560 e25affeb
	cmp      r0, #1                   ; 02109564 010050e3
	bne      .loc_0210957C            ; 02109568 0300001a
	ldr      r0, [r4, #0x20]          ; 0210956C 200094e5
	tst      r0, #4                   ; 02109570 040010e3
	moveq    r5, r7                   ; 02109574 0750a001
	b        .loc_021097D4            ; 02109578 950000ea
.loc_0210957C:
	str      r8, [r4, #0x4c]          ; 0210957C 4c8084e5
	str      sb, [r4, #0x50]          ; 02109580 509084e5
	b        .loc_021097D4            ; 02109584 920000ea
.loc_02109588:
	bl       TouchGetFlag             ; 02109588 74c7fdeb
	cmp      r0, #0                   ; 0210958C 000050e3
	beq      .loc_02109660            ; 02109590 3200000a
	bl       TouchGetX                ; 02109594 85c7fdeb
	ldr      r1, [r4, #0x4c]          ; 02109598 4c1094e5
	sub      r7, r1, r0               ; 0210959C 007041e0
	bl       TouchGetY                ; 021095A0 86c7fdeb
	ldr      r1, [r4, #0x50]          ; 021095A4 501094e5
	mov      r8, r7                   ; 021095A8 0780a0e1
	cmp      r7, #0                   ; 021095AC 000057e3
	sub      r3, r1, r0               ; 021095B0 003041e0
	ldr      r0, [r4, #0x40]          ; 021095B4 400094e5
	rsblt    r8, r7, #0               ; 021095B8 008067b2
	cmp      r8, #2                   ; 021095BC 020058e3
	movle    r7, #0                   ; 021095C0 0070a0d3
	mov      r8, r3                   ; 021095C4 0380a0e1
	cmp      r3, #0                   ; 021095C8 000053e3
	rsblt    r8, r3, #0               ; 021095CC 008063b2
	cmp      r8, #2                   ; 021095D0 020058e3
	movle    r3, #0                   ; 021095D4 0030a0d3
	ldr      r1, [r0, #8]             ; 021095D8 081090e5
	ldr      r2, [r0, #0xc]           ; 021095DC 0c2090e5
	cmp      r7, #0                   ; 021095E0 000057e3
	bne      .loc_021095F0            ; 021095E4 0100001a
	cmp      r3, #0                   ; 021095E8 000053e3
	beq      .loc_021097D4            ; 021095EC 7800000a
.loc_021095F0:
	add      r1, r7, r1, asr #12      ; 021095F0 411687e0
	cmp      r1, #0x200               ; 021095F4 020c51e3
	movgt    r1, #0x200               ; 021095F8 021ca0c3
	bgt      .loc_02109608            ; 021095FC 010000ca
	cmp      r1, #0                   ; 02109600 000051e3
	movlt    r1, #0                   ; 02109604 0010a0b3
.loc_02109608:
	add      r2, r3, r2, asr #12      ; 02109608 422683e0
	cmp      r2, #0x200               ; 0210960C 020c52e3
	movgt    r2, #0x200               ; 02109610 022ca0c3
	bgt      .loc_02109620            ; 02109614 010000ca
	cmp      r2, #0                   ; 02109618 000052e3
	movlt    r2, #0                   ; 0210961C 0020a0b3
.loc_02109620:
	bl       Sub_0210B4A0             ; 02109620 9e0700eb
	ldr      r0, [r4, #0x20]          ; 02109624 200094e5
	orr      r0, r0, #4               ; 02109628 040080e3
	str      r0, [r4, #0x20]          ; 0210962C 200084e5
	ldr      r0, [r4, #0x60]          ; 02109630 600094e5
	bl       Sub_0208D848             ; 02109634 8310feeb
	bl       TouchGetX                ; 02109638 5cc7fdeb
	str      r0, [r4, #0x4c]          ; 0210963C 4c0084e5
	bl       TouchGetY                ; 02109640 5ec7fdeb
	str      r0, [r4, #0x50]          ; 02109644 500084e5
	ldr      r0, [r4, #0x2c]          ; 02109648 2c0094e5
	mov      r1, #0                   ; 0210964C 0010a0e3
	bl       Sub_020DFF58             ; 02109650 405affeb
	ldr      r0, [r4, #0x5c]          ; 02109654 5c0094e5
	bl       Sub_0208D848             ; 02109658 7a10feeb
	b        .loc_021097D4            ; 0210965C 5c0000ea
.loc_02109660:
	bl       PadGetPressed            ; 02109660 56c3fdeb
	tst      r0, #2                   ; 02109664 020010e3
	movne    r6, #1                   ; 02109668 0160a013
	bne      .loc_021097D4            ; 0210966C 5800001a
	bl       PadGetPressed            ; 02109670 52c3fdeb
	tst      r0, #1                   ; 02109674 010010e3
	beq      .loc_0210968C            ; 02109678 0300000a
.loc_0210967C:
	ldr      r0, [r4, #0x20]          ; 0210967C 200094e5
	tst      r0, #4                   ; 02109680 040010e3
	moveq    r5, #1                   ; 02109684 0150a003
	b        .loc_021097D4            ; 02109688 510000ea
.loc_0210968C:
	bl       PadGetRepeat             ; 0210968C 57c3fdeb
	tst      r0, #0xf0                ; 02109690 f00010e3
	beq      .loc_021097D4            ; 02109694 4e00000a
	ldr      r0, [r4, #0x20]          ; 02109698 200094e5
	tst      r0, #4                   ; 0210969C 040010e3
	beq      .loc_021096F4            ; 021096A0 1300000a
	ldr      r1, [r4, #0x40]          ; 021096A4 401094e5
	add      r0, r4, #0x48            ; 021096A8 480084e2
	str      r0, [sp]                 ; 021096AC 00008de5
	ldr      r0, [r1, #8]             ; 021096B0 080091e5
	ldr      r1, [r1, #0xc]           ; 021096B4 0c1091e5
	mov      r2, fp                   ; 021096B8 0b20a0e1
	add      r3, r4, #0x44            ; 021096BC 443084e2
	bl       Sub_0210B1AC             ; 021096C0 b90600eb
	cmp      r0, #0                   ; 021096C4 000050e3
	mov      r7, #0xfe                ; 021096C8 fe70a0e3
	streq    fp, [r4, #0x44]          ; 021096CC 44b08405
	mov      r0, r7                   ; 021096D0 0700a0e1
	streq    fp, [r4, #0x48]          ; 021096D4 48b08405
	bl       SoundEffectStop          ; 021096D8 ff0afeeb
	mov      r0, r7                   ; 021096DC 0700a0e1
	bl       SoundEffectPlay          ; 021096E0 bb0afeeb
	ldr      r0, [r4, #0x20]          ; 021096E4 200094e5
	bic      r0, r0, #4               ; 021096E8 0400c0e3
	str      r0, [r4, #0x20]          ; 021096EC 200084e5
	b        .loc_021097AC            ; 021096F0 2d0000ea
.loc_021096F4:
	ldr      r7, [r4, #0x44]          ; 021096F4 447094e5
	ldr      r8, [r4, #0x48]          ; 021096F8 488094e5
	bl       PadGetRepeat             ; 021096FC 3bc3fdeb
	tst      r0, #0x40                ; 02109700 400010e3
	ldrne    r0, [r4, #0x48]          ; 02109704 48009415
	subne    r0, r0, #1               ; 02109708 01004012
	strne    r0, [r4, #0x48]          ; 0210970C 48008415
	bl       PadGetRepeat             ; 02109710 36c3fdeb
	tst      r0, #0x80                ; 02109714 800010e3
	ldrne    r0, [r4, #0x48]          ; 02109718 48009415
	addne    r0, r0, #1               ; 0210971C 01008012
	strne    r0, [r4, #0x48]          ; 02109720 48008415
	bl       PadGetRepeat             ; 02109724 31c3fdeb
	tst      r0, #0x20                ; 02109728 200010e3
	ldrne    r0, [r4, #0x44]          ; 0210972C 44009415
	subne    r0, r0, #1               ; 02109730 01004012
	strne    r0, [r4, #0x44]          ; 02109734 44008415
	bl       PadGetRepeat             ; 02109738 2cc3fdeb
	tst      r0, #0x10                ; 0210973C 100010e3
	ldrne    r0, [r4, #0x44]          ; 02109740 44009415
	addne    r0, r0, #1               ; 02109744 01008012
	strne    r0, [r4, #0x44]          ; 02109748 44008415
	ldr      r0, [r4, #0x44]          ; 0210974C 440094e5
	cmp      r0, #4                   ; 02109750 040050e3
	movgt    r0, #4                   ; 02109754 0400a0c3
	strgt    r0, [r4, #0x44]          ; 02109758 440084c5
	bgt      .loc_02109768            ; 0210975C 010000ca
	cmp      r0, #0                   ; 02109760 000050e3
	strlt    fp, [r4, #0x44]          ; 02109764 44b084b5
.loc_02109768:
	ldr      r0, [r4, #0x48]          ; 02109768 480094e5
	cmp      r0, #5                   ; 0210976C 050050e3
	movgt    r0, #5                   ; 02109770 0500a0c3
	strgt    r0, [r4, #0x48]          ; 02109774 480084c5
	bgt      .loc_02109784            ; 02109778 010000ca
	cmp      r0, #0                   ; 0210977C 000050e3
	strlt    fp, [r4, #0x48]          ; 02109780 48b084b5
.loc_02109784:
	ldr      r0, [r4, #0x44]          ; 02109784 440094e5
	cmp      r7, r0                   ; 02109788 000057e1
	ldreq    r0, [r4, #0x48]          ; 0210978C 48009405
	cmpeq    r8, r0                   ; 02109790 00005801
	beq      .loc_021097AC            ; 02109794 0400000a
	mov      r7, #0xfe                ; 02109798 fe70a0e3
	mov      r0, r7                   ; 0210979C 0700a0e1
	bl       SoundEffectStop          ; 021097A0 cd0afeeb
	mov      r0, r7                   ; 021097A4 0700a0e1
	bl       SoundEffectPlay          ; 021097A8 890afeeb
.loc_021097AC:
	ldr      r1, [r4, #0x44]          ; 021097AC 441094e5
	ldr      r0, [r4, #0x48]          ; 021097B0 480094e5
	lsl      r1, r1, #0x18            ; 021097B4 011ca0e1
	lsl      r2, r0, #0x18            ; 021097B8 002ca0e1
	ldr      r0, [r4, #0x40]          ; 021097BC 400094e5
	asr      r1, r1, #0x18            ; 021097C0 411ca0e1
	asr      r2, r2, #0x18            ; 021097C4 422ca0e1
	bl       Sub_0210B438             ; 021097C8 1a0700eb
	mov      r0, r4                   ; 021097CC 0400a0e1
	bl       Format_02109AB4          ; 021097D0 b70000eb
.loc_021097D4:
	cmp      r6, #0                   ; 021097D4 000056e3
	mov      r1, #1                   ; 021097D8 0110a0e3
	mov      r6, #0                   ; 021097DC 0060a0e3
	beq      .loc_021097FC            ; 021097E0 0500000a
	mov      r0, #2                   ; 021097E4 0200a0e3
	str      r1, [r4, #0x38]          ; 021097E8 381084e5
	bl       SoundEffectPlay          ; 021097EC 780afeeb
	ldr      r0, [pc, #0x1ac]         ; 021097F0 ac019fe5
	str      r0, [r4, #0x28]          ; 021097F4 280084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021097F8 f88fbde8
.loc_021097FC:
	cmp      r5, #0                   ; 021097FC 000055e3
	beq      .loc_02109900            ; 02109800 3e00000a
	ldr      r0, [r4, #0x30]          ; 02109804 300094e5
	cmp      r0, #1                   ; 02109808 010050e3
	bne      .loc_0210989C            ; 0210980C 2200001a
	ldr      r0, [r4, #0x24]          ; 02109810 240094e5
	mov      r1, #0x3c                ; 02109814 3c10a0e3
	strh     r6, [r0, #6]             ; 02109818 b660c0e1
	ldr      r0, [r4, #0x3c]          ; 0210981C 3c0094e5
	ldr      r2, [r4, #0x48]          ; 02109820 482094e5
	ldr      r3, [r4, #0x44]          ; 02109824 443094e5
	mla      r0, r2, r1, r0           ; 02109828 920120e0
	mov      r2, #0xc                 ; 0210982C 0c20a0e3
	mla      r0, r3, r2, r0           ; 02109830 930220e0
	ldr      r0, [r0, #0x10]          ; 02109834 100090e5
	ldr      r3, [r4, #0x24]          ; 02109838 243094e5
	ldrsh    r5, [r0, #6]             ; 0210983C f650d0e1
	mov      r0, #0xef                ; 02109840 ef00a0e3
	strh     r5, [r3]                 ; 02109844 b050c3e1
	ldr      r3, [r4, #0x3c]          ; 02109848 3c3094e5
	ldr      r7, [r4, #0x48]          ; 0210984C 487094e5
	ldr      r5, [r4, #0x44]          ; 02109850 445094e5
	mla      r3, r7, r1, r3           ; 02109854 973123e0
	mla      r3, r5, r2, r3           ; 02109858 953223e0
	ldr      r5, [r3, #0x10]          ; 0210985C 105093e5
	ldr      r3, [r4, #0x24]          ; 02109860 243094e5
	ldrsb    r5, [r5, #8]             ; 02109864 d850d5e1
	strh     r5, [r3, #2]             ; 02109868 b250c3e1
	ldr      r7, [r4, #0x3c]          ; 0210986C 3c7094e5
	ldr      r5, [r4, #0x48]          ; 02109870 485094e5
	ldr      r3, [r4, #0x44]          ; 02109874 443094e5
	mla      r1, r5, r1, r7           ; 02109878 957121e0
	mla      r1, r3, r2, r1           ; 0210987C 931221e0
	ldr      r2, [r1, #0x10]          ; 02109880 102091e5
	ldr      r1, [r4, #0x24]          ; 02109884 241094e5
	ldrsb    r2, [r2, #9]             ; 02109888 d920d2e1
	strh     r2, [r1, #4]             ; 0210988C b420c1e1
	bl       SoundEffectPlay          ; 02109890 4f0afeeb
	mov      r1, #3                   ; 02109894 0310a0e3
	b        .loc_021098F4            ; 02109898 150000ea
.loc_0210989C:
	cmp      r0, #2                   ; 0210989C 020050e3
	bne      .loc_02109900            ; 021098A0 1600001a
	ldr      r2, [r4, #0x3c]          ; 021098A4 3c2094e5
	ldr      r1, [r4, #0x48]          ; 021098A8 481094e5
	mov      r0, #0x3c                ; 021098AC 3c00a0e3
	mla      r2, r1, r0, r2           ; 021098B0 912022e0
	ldr      r1, [r4, #0x44]          ; 021098B4 441094e5
	mov      r0, #0xc                 ; 021098B8 0c00a0e3
	mla      r0, r1, r0, r2           ; 021098BC 912020e0
	ldr      r0, [r0, #0x10]          ; 021098C0 100090e5
	ldr      r1, [r4, #0x24]          ; 021098C4 241094e5
	ldrsh    r2, [r0, #4]             ; 021098C8 f420d0e1
	mov      r0, #1                   ; 021098CC 0100a0e3
	strh     r2, [r1, #6]             ; 021098D0 b620c1e1
	ldr      r2, [r4, #0x44]          ; 021098D4 442094e5
	ldr      r1, [r4, #0x24]          ; 021098D8 241094e5
	strh     r2, [r1, #2]             ; 021098DC b220c1e1
	ldr      r2, [r4, #0x48]          ; 021098E0 482094e5
	ldr      r1, [r4, #0x24]          ; 021098E4 241094e5
	strh     r2, [r1, #4]             ; 021098E8 b420c1e1
	bl       SoundEffectPlay          ; 021098EC 380afeeb
	mov      r1, #2                   ; 021098F0 0210a0e3
.loc_021098F4:
	ldr      r0, [pc, #0xa8]          ; 021098F4 a8009fe5
	str      r1, [r4, #0x38]          ; 021098F8 381084e5
	str      r0, [r4, #0x28]          ; 021098FC 280084e5
.loc_02109900:
	ldr      r0, [r4, #0x40]          ; 02109900 400094e5
	bl       Format_0210B2D0          ; 02109904 710600eb
	ldr      r0, [r4, #0x24]          ; 02109908 240094e5
	; string "TREE VIEW treeId=%d"
	ldr      r2, [pc, #0x94]          ; 0210990C 94209fe5
	ldrsh    r3, [r0]                 ; 02109910 f030d0e1
	mov      r0, r6                   ; 02109914 0600a0e1
	mov      r1, r6                   ; 02109918 0610a0e1
	bl       Thunk_0207B40C           ; 0210991C bac6fdeb
	ldr      r3, [r4, #0x40]          ; 02109920 403094e5
	; string "tgtPos=(%d,%d)"
	ldr      r2, [pc, #0x80]          ; 02109924 80209fe5
	ldr      r1, [r3, #0xc]           ; 02109928 0c1093e5
	mov      r0, r6                   ; 0210992C 0600a0e1
	asr      r1, r1, #0xc             ; 02109930 4116a0e1
	str      r1, [sp]                 ; 02109934 00108de5
	ldr      r3, [r3, #8]             ; 02109938 083093e5
	mov      r1, #1                   ; 0210993C 0110a0e3
	asr      r3, r3, #0xc             ; 02109940 4336a0e1
	bl       Thunk_0207B40C           ; 02109944 b0c6fdeb
	ldr      r0, [r4, #0x20]          ; 02109948 200094e5
	; string "moveMode=%s"
	ldr      r2, [pc, #0x5c]          ; 0210994C 5c209fe5
	tst      r0, #4                   ; 02109950 040010e3
	; string "FREE"
	ldrne    r3, [pc, #0x58]          ; 02109954 58309f15
	mov      r0, r6                   ; 02109958 0600a0e1
	; ptr 0x0215B3E4
	ldreq    r3, [pc, #0x54]          ; 0210995C 54309f05
	mov      r1, #2                   ; 02109960 0210a0e3
	bl       Thunk_0207B40C           ; 02109964 a8c6fdeb
	ldr      r0, [r4, #0x48]          ; 02109968 480094e5
	; string "curPos=(%d,%d)"
	ldr      r2, [pc, #0x48]          ; 0210996C 48209fe5
	str      r0, [sp]                 ; 02109970 00008de5
	ldr      r3, [r4, #0x44]          ; 02109974 443094e5
	mov      r0, r6                   ; 02109978 0600a0e1
	mov      r1, #3                   ; 0210997C 0310a0e3
	bl       Thunk_0207B40C           ; 02109980 a1c6fdeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02109984 f88fbde8
.loc_02109988:
	ldr      r1, [r4, #0x38]          ; 02109988 381094e5
	str      r1, [r4, #0x34]          ; 0210998C 341084e5
	ldr      r1, [r4, #0x20]          ; 02109990 201094e5
	tst      r1, #1                   ; 02109994 010011e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02109998 f88fbd08
	bl       TaskDelete               ; 0210999C ddbdfdeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021099A0 f88fbde8
	.word    0x00002328          ; 021099A4
	; ptr to string "TREE VIEW treeId=%d"
	.word    0x0215B3B8          ; 021099A8
	; ptr to string "tgtPos=(%d,%d)"
	.word    0x0215B3CC          ; 021099AC
	; ptr to string "moveMode=%s"
	.word    0x0215B3E8          ; 021099B0
	; ptr to string "FREE"
	.word    0x0215B3DC          ; 021099B4
	.word    0x0215B3E4          ; 021099B8
	; ptr to string "curPos=(%d,%d)"
	.word    0x0215B3F4          ; 021099BC


Sub_021099C0::
; General logic (not yet identified)
; arm at 0x021099C0, 0x20 bytes
; calls: TaskGetCurrent, Sub_02109A8C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 021099C0 08402de9
	bl       TaskGetCurrent           ; 021099C4 ddbdfdeb
	bl       Sub_02109A8C             ; 021099C8 2f0000eb
	ldr      r0, [pc, #8]             ; 021099CC 08009fe5
	mov      r1, #0                   ; 021099D0 0010a0e3
	str      r1, [r0]                 ; 021099D4 001080e5
	pop      {r3, pc}                 ; 021099D8 0880bde8
	.word    0x0223BB70          ; 021099DC


Sub_021099E0::
; General logic (not yet identified)
; arm at 0x021099E0, 0xAC bytes
; calls: Sub_0210A73C, Sub_0210A7F0, Sub_0210B260, Sub_020DFEAC, Sub_020DFF38, Format_02109B98, Format_02109AB4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021099E0 38402de9
	mov      r5, r0                   ; 021099E4 0050a0e1
	ldr      r0, [r5, #0x20]          ; 021099E8 200095e5
	mov      r1, #0                   ; 021099EC 0010a0e3
	tst      r0, #2                   ; 021099F0 020010e3
	ldr      r0, [r5, #0x24]          ; 021099F4 240095e5
	orrne    r1, r1, #1               ; 021099F8 01108113
	ldrsh    r0, [r0]                 ; 021099FC f000d0e1
	bl       Sub_0210A73C             ; 02109A00 4d0300eb
	mov      r4, #0                   ; 02109A04 0040a0e3
	mov      r1, r4                   ; 02109A08 0410a0e1
	str      r0, [r5, #0x3c]          ; 02109A0C 3c0085e5
	bl       Sub_0210A7F0             ; 02109A10 760300eb
	ldr      r2, [r5, #0x24]          ; 02109A14 242095e5
	ldr      r0, [r5, #0x3c]          ; 02109A18 3c0095e5
	ldrsh    r1, [r2, #2]             ; 02109A1C f210d2e1
	ldrsh    r2, [r2, #4]             ; 02109A20 f420d2e1
	lsl      r1, r1, #0x18            ; 02109A24 011ca0e1
	lsl      r2, r2, #0x18            ; 02109A28 022ca0e1
	asr      r1, r1, #0x18            ; 02109A2C 411ca0e1
	asr      r2, r2, #0x18            ; 02109A30 422ca0e1
	bl       Sub_0210B260             ; 02109A34 090600eb
	str      r0, [r5, #0x40]          ; 02109A38 400085e5
	ldrsb    r3, [r0, #4]             ; 02109A3C d430d0e1
	; ptr 0x0215B350
	ldr      r1, [pc, #0x3c]          ; 02109A40 3c109fe5
	mov      r2, #3                   ; 02109A44 0320a0e3
	str      r3, [r5, #0x44]          ; 02109A48 443085e5
	ldrsb    ip, [r0, #5]             ; 02109A4C d5c0d0e1
	mov      r0, r4                   ; 02109A50 0400a0e1
	mov      r3, r4                   ; 02109A54 0430a0e1
	str      ip, [r5, #0x48]          ; 02109A58 48c085e5
	str      r4, [sp]                 ; 02109A5C 00408de5
	bl       Sub_020DFEAC             ; 02109A60 1159ffeb
	; ptr 0x0215B380
	ldr      r1, [pc, #0x1c]          ; 02109A64 1c109fe5
	str      r0, [r5, #0x2c]          ; 02109A68 2c0085e5
	bl       Sub_020DFF38             ; 02109A6C 3159ffeb
	mov      r0, r5                   ; 02109A70 0500a0e1
	bl       Format_02109B98          ; 02109A74 470000eb
	mov      r0, r5                   ; 02109A78 0500a0e1
	bl       Format_02109AB4          ; 02109A7C 0c0000eb
	pop      {r3, r4, r5, pc}         ; 02109A80 3880bde8
	.word    0x0215B350          ; 02109A84
	.word    0x0215B380          ; 02109A88


Sub_02109A8C::
; General logic (not yet identified)
; arm at 0x02109A8C, 0x28 bytes
; calls: Sub_02109F70, Sub_020DFFD8, Sub_0210B404, Sub_0210A7B8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02109A8C 10402de9
	mov      r4, r0                   ; 02109A90 0040a0e1
	bl       Sub_02109F70             ; 02109A94 350100eb
	ldr      r0, [r4, #0x2c]          ; 02109A98 2c0094e5
	bl       Sub_020DFFD8             ; 02109A9C 4d59ffeb
	ldr      r0, [r4, #0x40]          ; 02109AA0 400094e5
	bl       Sub_0210B404             ; 02109AA4 560600eb
	ldr      r0, [r4, #0x3c]          ; 02109AA8 3c0094e5
	bl       Sub_0210A7B8             ; 02109AAC 410300eb
	pop      {r4, pc}                 ; 02109AB0 1080bde8

