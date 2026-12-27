; display/display_02002440.s  0x02002440-0x0200361C  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


SoftSub_02002440::
; General logic (not yet identified)
; arm at 0x02002440, 0x64 bytes
; calls: CacheMpu_020079A4, Memcpy_02007EA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02002440 18402de9
	sub      sp, sp, #4               ; 02002444 04d04de2
	; ptr 0x021460E4
	ldr      r3, [pc, #0x50]          ; 02002448 50309fe5
	mov      r4, r0                   ; 0200244C 0040a0e1
	ldr      r0, [r3]                 ; 02002450 000093e5
	mov      lr, r1                   ; 02002454 01e0a0e1
	mov      r3, r2                   ; 02002458 0230a0e1
	cmn      r0, #1                   ; 0200245C 010070e3
	beq      .loc_02002488            ; 02002460 0800000a
	cmp      r3, #0x1c                ; 02002464 1c0053e3
	bls      .loc_02002488            ; 02002468 0600009a
	mov      ip, #1                   ; 0200246C 01c0a0e3
	mov      r1, r4                   ; 02002470 0410a0e1
	add      r2, lr, #0x5000000       ; 02002474 05248ee2
	str      ip, [sp]                 ; 02002478 00c08de5
	bl       CacheMpu_020079A4        ; 0200247C 481500eb
	add      sp, sp, #4               ; 02002480 04d08de2
	pop      {r3, r4, pc}             ; 02002484 1880bde8
.loc_02002488:
	mov      r0, r4                   ; 02002488 0400a0e1
	mov      r2, r3                   ; 0200248C 0320a0e1
	add      r1, lr, #0x5000000       ; 02002490 05148ee2
	bl       Memcpy_02007EA8          ; 02002494 831600eb
	add      sp, sp, #4               ; 02002498 04d08de2
	pop      {r3, r4, pc}             ; 0200249C 1880bde8
	.word    0x021460E4          ; 020024A0


SoftSub_020024A4::
; General logic (not yet identified)
; arm at 0x020024A4, 0x5C bytes
; calls: CacheMpu_020079A4, Memcpy_02007EA8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020024A4 08402de9
	; ptr 0x021460E4
	ldr      r3, [pc, #0x4c]          ; 020024A8 4c309fe5
	mov      lr, r0                   ; 020024AC 00e0a0e1
	ldr      r0, [r3]                 ; 020024B0 000093e5
	mov      r3, r2                   ; 020024B4 0230a0e1
	cmn      r0, #1                   ; 020024B8 010070e3
	beq      .loc_020024E4            ; 020024BC 0800000a
	cmp      r3, #0x1c                ; 020024C0 1c0053e3
	bls      .loc_020024E4            ; 020024C4 0600009a
	add      r2, r1, #0x400           ; 020024C8 012b81e2
	mov      ip, #1                   ; 020024CC 01c0a0e3
	mov      r1, lr                   ; 020024D0 0e10a0e1
	add      r2, r2, #0x5000000       ; 020024D4 052482e2
	str      ip, [sp]                 ; 020024D8 00c08de5
	bl       CacheMpu_020079A4        ; 020024DC 301500eb
	pop      {r3, pc}                 ; 020024E0 0880bde8
.loc_020024E4:
	add      r1, r1, #0x400           ; 020024E4 011b81e2
	mov      r0, lr                   ; 020024E8 0e00a0e1
	mov      r2, r3                   ; 020024EC 0320a0e1
	add      r1, r1, #0x5000000       ; 020024F0 051481e2
	bl       Memcpy_02007EA8          ; 020024F4 6b1600eb
	pop      {r3, pc}                 ; 020024F8 0880bde8
	.word    0x021460E4          ; 020024FC


Sub_02002500::
; General logic (not yet identified)
; arm at 0x02002500, 0x5C bytes
; calls: CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02002500 08402de9
	; ptr 0x021460E4
	ldr      r3, [pc, #0x4c]          ; 02002504 4c309fe5
	mov      lr, r0                   ; 02002508 00e0a0e1
	ldr      r0, [r3]                 ; 0200250C 000093e5
	mov      r3, r2                   ; 02002510 0230a0e1
	cmn      r0, #1                   ; 02002514 010070e3
	beq      .loc_02002540            ; 02002518 0800000a
	cmp      r3, #0x1c                ; 0200251C 1c0053e3
	bls      .loc_02002540            ; 02002520 0600009a
	add      r2, r1, #0x200           ; 02002524 022c81e2
	mov      ip, #1                   ; 02002528 01c0a0e3
	mov      r1, lr                   ; 0200252C 0e10a0e1
	add      r2, r2, #0x5000000       ; 02002530 052482e2
	str      ip, [sp]                 ; 02002534 00c08de5
	bl       CacheMpu_020079A4        ; 02002538 191500eb
	pop      {r3, pc}                 ; 0200253C 0880bde8
.loc_02002540:
	add      r1, r1, #0x200           ; 02002540 021c81e2
	mov      r0, lr                   ; 02002544 0e00a0e1
	mov      r2, r3                   ; 02002548 0320a0e1
	add      r1, r1, #0x5000000       ; 0200254C 051481e2
	bl       Memcpy_02007EA8          ; 02002550 541600eb
	pop      {r3, pc}                 ; 02002554 0880bde8
	.word    0x021460E4          ; 02002558


Sub_0200255C::
; General logic (not yet identified)
; arm at 0x0200255C, 0x5C bytes
; calls: CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0200255C 08402de9
	; ptr 0x021460E4
	ldr      r3, [pc, #0x4c]          ; 02002560 4c309fe5
	mov      lr, r0                   ; 02002564 00e0a0e1
	ldr      r0, [r3]                 ; 02002568 000093e5
	mov      r3, r2                   ; 0200256C 0230a0e1
	cmn      r0, #1                   ; 02002570 010070e3
	beq      .loc_0200259C            ; 02002574 0800000a
	cmp      r3, #0x1c                ; 02002578 1c0053e3
	bls      .loc_0200259C            ; 0200257C 0600009a
	add      r2, r1, #0x600           ; 02002580 062c81e2
	mov      ip, #1                   ; 02002584 01c0a0e3
	mov      r1, lr                   ; 02002588 0e10a0e1
	add      r2, r2, #0x5000000       ; 0200258C 052482e2
	str      ip, [sp]                 ; 02002590 00c08de5
	bl       CacheMpu_020079A4        ; 02002594 021500eb
	pop      {r3, pc}                 ; 02002598 0880bde8
.loc_0200259C:
	add      r1, r1, #0x600           ; 0200259C 061c81e2
	mov      r0, lr                   ; 020025A0 0e00a0e1
	mov      r2, r3                   ; 020025A4 0320a0e1
	add      r1, r1, #0x5000000       ; 020025A8 051481e2
	bl       Memcpy_02007EA8          ; 020025AC 3d1600eb
	pop      {r3, pc}                 ; 020025B0 0880bde8
	.word    0x021460E4          ; 020025B4


Sub_020025B8::
; General logic (not yet identified)
; arm at 0x020025B8, 0x64 bytes
; calls: CacheMpu_0200787C, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020025B8 18402de9
	sub      sp, sp, #4               ; 020025BC 04d04de2
	; ptr 0x021460E4
	ldr      r3, [pc, #0x50]          ; 020025C0 50309fe5
	mov      r4, r0                   ; 020025C4 0040a0e1
	ldr      r0, [r3]                 ; 020025C8 000093e5
	mov      lr, r1                   ; 020025CC 01e0a0e1
	mov      r3, r2                   ; 020025D0 0230a0e1
	cmn      r0, #1                   ; 020025D4 010070e3
	beq      .loc_02002600            ; 020025D8 0800000a
	cmp      r3, #0x30                ; 020025DC 300053e3
	bls      .loc_02002600            ; 020025E0 0600009a
	mov      ip, #1                   ; 020025E4 01c0a0e3
	mov      r1, r4                   ; 020025E8 0410a0e1
	add      r2, lr, #0x7000000       ; 020025EC 07248ee2
	str      ip, [sp]                 ; 020025F0 00c08de5
	bl       CacheMpu_0200787C        ; 020025F4 a01400eb
	add      sp, sp, #4               ; 020025F8 04d08de2
	pop      {r3, r4, pc}             ; 020025FC 1880bde8
.loc_02002600:
	mov      r0, r4                   ; 02002600 0400a0e1
	mov      r2, r3                   ; 02002604 0320a0e1
	add      r1, lr, #0x7000000       ; 02002608 07148ee2
	bl       Memcpy_02007ED8          ; 0200260C 311600eb
	add      sp, sp, #4               ; 02002610 04d08de2
	pop      {r3, r4, pc}             ; 02002614 1880bde8
	.word    0x021460E4          ; 02002618


Sub_0200261C::
; General logic (not yet identified)
; arm at 0x0200261C, 0x5C bytes
; calls: CacheMpu_0200787C, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0200261C 08402de9
	; ptr 0x021460E4
	ldr      r3, [pc, #0x4c]          ; 02002620 4c309fe5
	mov      lr, r0                   ; 02002624 00e0a0e1
	ldr      r0, [r3]                 ; 02002628 000093e5
	mov      r3, r2                   ; 0200262C 0230a0e1
	cmn      r0, #1                   ; 02002630 010070e3
	beq      .loc_0200265C            ; 02002634 0800000a
	cmp      r3, #0x30                ; 02002638 300053e3
	bls      .loc_0200265C            ; 0200263C 0600009a
	add      r2, r1, #0x400           ; 02002640 012b81e2
	mov      ip, #1                   ; 02002644 01c0a0e3
	mov      r1, lr                   ; 02002648 0e10a0e1
	add      r2, r2, #0x7000000       ; 0200264C 072482e2
	str      ip, [sp]                 ; 02002650 00c08de5
	bl       CacheMpu_0200787C        ; 02002654 881400eb
	pop      {r3, pc}                 ; 02002658 0880bde8
.loc_0200265C:
	add      r1, r1, #0x400           ; 0200265C 011b81e2
	mov      r0, lr                   ; 02002660 0e00a0e1
	mov      r2, r3                   ; 02002664 0320a0e1
	add      r1, r1, #0x7000000       ; 02002668 071481e2
	bl       Memcpy_02007ED8          ; 0200266C 191600eb
	pop      {r3, pc}                 ; 02002670 0880bde8
	.word    0x021460E4          ; 02002674


Sub_02002678::
; General logic (not yet identified)
; arm at 0x02002678, 0x64 bytes
; calls: CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02002678 18402de9
	sub      sp, sp, #4               ; 0200267C 04d04de2
	; ptr 0x021460E4
	ldr      r3, [pc, #0x50]          ; 02002680 50309fe5
	mov      r4, r0                   ; 02002684 0040a0e1
	ldr      r0, [r3]                 ; 02002688 000093e5
	mov      lr, r1                   ; 0200268C 01e0a0e1
	mov      r3, r2                   ; 02002690 0230a0e1
	cmn      r0, #1                   ; 02002694 010070e3
	beq      .loc_020026C0            ; 02002698 0800000a
	cmp      r3, #0x30                ; 0200269C 300053e3
	bls      .loc_020026C0            ; 020026A0 0600009a
	mov      ip, #1                   ; 020026A4 01c0a0e3
	mov      r1, r4                   ; 020026A8 0410a0e1
	add      r2, lr, #0x6400000       ; 020026AC 19258ee2
	str      ip, [sp]                 ; 020026B0 00c08de5
	bl       CacheMpu_0200787C        ; 020026B4 701400eb
	add      sp, sp, #4               ; 020026B8 04d08de2
	pop      {r3, r4, pc}             ; 020026BC 1880bde8
.loc_020026C0:
	mov      r0, r4                   ; 020026C0 0400a0e1
	mov      r2, r3                   ; 020026C4 0320a0e1
	add      r1, lr, #0x6400000       ; 020026C8 19158ee2
	bl       Memcpy_02007ED8          ; 020026CC 011600eb
	add      sp, sp, #4               ; 020026D0 04d08de2
	pop      {r3, r4, pc}             ; 020026D4 1880bde8
	.word    0x021460E4          ; 020026D8


Sub_020026DC::
; General logic (not yet identified)
; arm at 0x020026DC, 0x64 bytes
; calls: CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020026DC 18402de9
	sub      sp, sp, #4               ; 020026E0 04d04de2
	; ptr 0x021460E4
	ldr      r3, [pc, #0x50]          ; 020026E4 50309fe5
	mov      r4, r0                   ; 020026E8 0040a0e1
	ldr      r0, [r3]                 ; 020026EC 000093e5
	mov      lr, r1                   ; 020026F0 01e0a0e1
	mov      r3, r2                   ; 020026F4 0230a0e1
	cmn      r0, #1                   ; 020026F8 010070e3
	beq      .loc_02002724            ; 020026FC 0800000a
	cmp      r3, #0x30                ; 02002700 300053e3
	bls      .loc_02002724            ; 02002704 0600009a
	mov      ip, #1                   ; 02002708 01c0a0e3
	mov      r1, r4                   ; 0200270C 0410a0e1
	add      r2, lr, #0x6600000       ; 02002710 66268ee2
	str      ip, [sp]                 ; 02002714 00c08de5
	bl       CacheMpu_0200787C        ; 02002718 571400eb
	add      sp, sp, #4               ; 0200271C 04d08de2
	pop      {r3, r4, pc}             ; 02002720 1880bde8
.loc_02002724:
	mov      r0, r4                   ; 02002724 0400a0e1
	mov      r2, r3                   ; 02002728 0320a0e1
	add      r1, lr, #0x6600000       ; 0200272C 66168ee2
	bl       Memcpy_02007ED8          ; 02002730 e81500eb
	add      sp, sp, #4               ; 02002734 04d08de2
	pop      {r3, r4, pc}             ; 02002738 1880bde8
	.word    0x021460E4          ; 0200273C


Display_02002740::
; General logic (not yet identified)
; arm at 0x02002740, 0x70 bytes, class: display
; calls: Display_02001FD0, CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002740 78402de9
	sub      sp, sp, #4               ; 02002744 04d04de2
	mov      r6, r0                   ; 02002748 0060a0e1
	mov      r5, r1                   ; 0200274C 0150a0e1
	mov      r4, r2                   ; 02002750 0240a0e1
	bl       Display_02001FD0         ; 02002754 1dfeffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002758 4c109fe5
	mov      lr, r0                   ; 0200275C 00e0a0e1
	ldr      r0, [r1]                 ; 02002760 000091e5
	cmn      r0, #1                   ; 02002764 010070e3
	beq      .loc_02002794            ; 02002768 0900000a
	cmp      r4, #0x1c                ; 0200276C 1c0054e3
	bls      .loc_02002794            ; 02002770 0700009a
	mov      ip, #1                   ; 02002774 01c0a0e3
	mov      r1, r6                   ; 02002778 0610a0e1
	mov      r3, r4                   ; 0200277C 0430a0e1
	add      r2, lr, r5               ; 02002780 05208ee0
	str      ip, [sp]                 ; 02002784 00c08de5
	bl       CacheMpu_020079A4        ; 02002788 851400eb
	add      sp, sp, #4               ; 0200278C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002790 7880bde8
.loc_02002794:
	mov      r0, r6                   ; 02002794 0600a0e1
	mov      r2, r4                   ; 02002798 0420a0e1
	add      r1, lr, r5               ; 0200279C 05108ee0
	bl       Memcpy_02007EA8          ; 020027A0 c01500eb
	add      sp, sp, #4               ; 020027A4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020027A8 7880bde8
	.word    0x021460E4          ; 020027AC


Display_020027B0::
; General logic (not yet identified)
; arm at 0x020027B0, 0x70 bytes, class: display
; calls: Display_02002004, CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020027B0 78402de9
	sub      sp, sp, #4               ; 020027B4 04d04de2
	mov      r6, r0                   ; 020027B8 0060a0e1
	mov      r5, r1                   ; 020027BC 0150a0e1
	mov      r4, r2                   ; 020027C0 0240a0e1
	bl       Display_02002004         ; 020027C4 0efeffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 020027C8 4c109fe5
	mov      lr, r0                   ; 020027CC 00e0a0e1
	ldr      r0, [r1]                 ; 020027D0 000091e5
	cmn      r0, #1                   ; 020027D4 010070e3
	beq      .loc_02002804            ; 020027D8 0900000a
	cmp      r4, #0x1c                ; 020027DC 1c0054e3
	bls      .loc_02002804            ; 020027E0 0700009a
	mov      ip, #1                   ; 020027E4 01c0a0e3
	mov      r1, r6                   ; 020027E8 0610a0e1
	mov      r3, r4                   ; 020027EC 0430a0e1
	add      r2, lr, r5               ; 020027F0 05208ee0
	str      ip, [sp]                 ; 020027F4 00c08de5
	bl       CacheMpu_020079A4        ; 020027F8 691400eb
	add      sp, sp, #4               ; 020027FC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002800 7880bde8
.loc_02002804:
	mov      r0, r6                   ; 02002804 0600a0e1
	mov      r2, r4                   ; 02002808 0420a0e1
	add      r1, lr, r5               ; 0200280C 05108ee0
	bl       Memcpy_02007EA8          ; 02002810 a41500eb
	add      sp, sp, #4               ; 02002814 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002818 7880bde8
	.word    0x021460E4          ; 0200281C


Display_02002820::
; General logic (not yet identified)
; arm at 0x02002820, 0x70 bytes, class: display
; calls: Display_02002024, CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002820 78402de9
	sub      sp, sp, #4               ; 02002824 04d04de2
	mov      r6, r0                   ; 02002828 0060a0e1
	mov      r5, r1                   ; 0200282C 0150a0e1
	mov      r4, r2                   ; 02002830 0240a0e1
	bl       Display_02002024         ; 02002834 fafdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002838 4c109fe5
	mov      lr, r0                   ; 0200283C 00e0a0e1
	ldr      r0, [r1]                 ; 02002840 000091e5
	cmn      r0, #1                   ; 02002844 010070e3
	beq      .loc_02002874            ; 02002848 0900000a
	cmp      r4, #0x1c                ; 0200284C 1c0054e3
	bls      .loc_02002874            ; 02002850 0700009a
	mov      ip, #1                   ; 02002854 01c0a0e3
	mov      r1, r6                   ; 02002858 0610a0e1
	mov      r3, r4                   ; 0200285C 0430a0e1
	add      r2, lr, r5               ; 02002860 05208ee0
	str      ip, [sp]                 ; 02002864 00c08de5
	bl       CacheMpu_020079A4        ; 02002868 4d1400eb
	add      sp, sp, #4               ; 0200286C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002870 7880bde8
.loc_02002874:
	mov      r0, r6                   ; 02002874 0600a0e1
	mov      r2, r4                   ; 02002878 0420a0e1
	add      r1, lr, r5               ; 0200287C 05108ee0
	bl       Memcpy_02007EA8          ; 02002880 881500eb
	add      sp, sp, #4               ; 02002884 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002888 7880bde8
	.word    0x021460E4          ; 0200288C


Display_02002890::
; General logic (not yet identified)
; arm at 0x02002890, 0x70 bytes, class: display
; calls: Display_02002058, CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002890 78402de9
	sub      sp, sp, #4               ; 02002894 04d04de2
	mov      r6, r0                   ; 02002898 0060a0e1
	mov      r5, r1                   ; 0200289C 0150a0e1
	mov      r4, r2                   ; 020028A0 0240a0e1
	bl       Display_02002058         ; 020028A4 ebfdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 020028A8 4c109fe5
	mov      lr, r0                   ; 020028AC 00e0a0e1
	ldr      r0, [r1]                 ; 020028B0 000091e5
	cmn      r0, #1                   ; 020028B4 010070e3
	beq      .loc_020028E4            ; 020028B8 0900000a
	cmp      r4, #0x1c                ; 020028BC 1c0054e3
	bls      .loc_020028E4            ; 020028C0 0700009a
	mov      ip, #1                   ; 020028C4 01c0a0e3
	mov      r1, r6                   ; 020028C8 0610a0e1
	mov      r3, r4                   ; 020028CC 0430a0e1
	add      r2, lr, r5               ; 020028D0 05208ee0
	str      ip, [sp]                 ; 020028D4 00c08de5
	bl       CacheMpu_020079A4        ; 020028D8 311400eb
	add      sp, sp, #4               ; 020028DC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020028E0 7880bde8
.loc_020028E4:
	mov      r0, r6                   ; 020028E4 0600a0e1
	mov      r2, r4                   ; 020028E8 0420a0e1
	add      r1, lr, r5               ; 020028EC 05108ee0
	bl       Memcpy_02007EA8          ; 020028F0 6c1500eb
	add      sp, sp, #4               ; 020028F4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020028F8 7880bde8
	.word    0x021460E4          ; 020028FC


Display_02002900::
; General logic (not yet identified)
; arm at 0x02002900, 0x70 bytes, class: display
; calls: Display_02002078, CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002900 78402de9
	sub      sp, sp, #4               ; 02002904 04d04de2
	mov      r6, r0                   ; 02002908 0060a0e1
	mov      r5, r1                   ; 0200290C 0150a0e1
	mov      r4, r2                   ; 02002910 0240a0e1
	bl       Display_02002078         ; 02002914 d7fdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002918 4c109fe5
	mov      lr, r0                   ; 0200291C 00e0a0e1
	ldr      r0, [r1]                 ; 02002920 000091e5
	cmn      r0, #1                   ; 02002924 010070e3
	beq      .loc_02002954            ; 02002928 0900000a
	cmp      r4, #0x1c                ; 0200292C 1c0054e3
	bls      .loc_02002954            ; 02002930 0700009a
	mov      ip, #1                   ; 02002934 01c0a0e3
	mov      r1, r6                   ; 02002938 0610a0e1
	mov      r3, r4                   ; 0200293C 0430a0e1
	add      r2, lr, r5               ; 02002940 05208ee0
	str      ip, [sp]                 ; 02002944 00c08de5
	bl       CacheMpu_020079A4        ; 02002948 151400eb
	add      sp, sp, #4               ; 0200294C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002950 7880bde8
.loc_02002954:
	mov      r0, r6                   ; 02002954 0600a0e1
	mov      r2, r4                   ; 02002958 0420a0e1
	add      r1, lr, r5               ; 0200295C 05108ee0
	bl       Memcpy_02007EA8          ; 02002960 501500eb
	add      sp, sp, #4               ; 02002964 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002968 7880bde8
	.word    0x021460E4          ; 0200296C


Display_02002970::
; General logic (not yet identified)
; arm at 0x02002970, 0x70 bytes, class: display
; calls: Display_020020FC, CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002970 78402de9
	sub      sp, sp, #4               ; 02002974 04d04de2
	mov      r6, r0                   ; 02002978 0060a0e1
	mov      r5, r1                   ; 0200297C 0150a0e1
	mov      r4, r2                   ; 02002980 0240a0e1
	bl       Display_020020FC         ; 02002984 dcfdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002988 4c109fe5
	mov      lr, r0                   ; 0200298C 00e0a0e1
	ldr      r0, [r1]                 ; 02002990 000091e5
	cmn      r0, #1                   ; 02002994 010070e3
	beq      .loc_020029C4            ; 02002998 0900000a
	cmp      r4, #0x1c                ; 0200299C 1c0054e3
	bls      .loc_020029C4            ; 020029A0 0700009a
	mov      ip, #1                   ; 020029A4 01c0a0e3
	mov      r1, r6                   ; 020029A8 0610a0e1
	mov      r3, r4                   ; 020029AC 0430a0e1
	add      r2, lr, r5               ; 020029B0 05208ee0
	str      ip, [sp]                 ; 020029B4 00c08de5
	bl       CacheMpu_020079A4        ; 020029B8 f91300eb
	add      sp, sp, #4               ; 020029BC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020029C0 7880bde8
.loc_020029C4:
	mov      r0, r6                   ; 020029C4 0600a0e1
	mov      r2, r4                   ; 020029C8 0420a0e1
	add      r1, lr, r5               ; 020029CC 05108ee0
	bl       Memcpy_02007EA8          ; 020029D0 341500eb
	add      sp, sp, #4               ; 020029D4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020029D8 7880bde8
	.word    0x021460E4          ; 020029DC


Display_020029E0::
; General logic (not yet identified)
; arm at 0x020029E0, 0x70 bytes, class: display
; calls: Display_02002170, CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020029E0 78402de9
	sub      sp, sp, #4               ; 020029E4 04d04de2
	mov      r6, r0                   ; 020029E8 0060a0e1
	mov      r5, r1                   ; 020029EC 0150a0e1
	mov      r4, r2                   ; 020029F0 0240a0e1
	bl       Display_02002170         ; 020029F4 ddfdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 020029F8 4c109fe5
	mov      lr, r0                   ; 020029FC 00e0a0e1
	ldr      r0, [r1]                 ; 02002A00 000091e5
	cmn      r0, #1                   ; 02002A04 010070e3
	beq      .loc_02002A34            ; 02002A08 0900000a
	cmp      r4, #0x1c                ; 02002A0C 1c0054e3
	bls      .loc_02002A34            ; 02002A10 0700009a
	mov      ip, #1                   ; 02002A14 01c0a0e3
	mov      r1, r6                   ; 02002A18 0610a0e1
	mov      r3, r4                   ; 02002A1C 0430a0e1
	add      r2, lr, r5               ; 02002A20 05208ee0
	str      ip, [sp]                 ; 02002A24 00c08de5
	bl       CacheMpu_020079A4        ; 02002A28 dd1300eb
	add      sp, sp, #4               ; 02002A2C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002A30 7880bde8
.loc_02002A34:
	mov      r0, r6                   ; 02002A34 0600a0e1
	mov      r2, r4                   ; 02002A38 0420a0e1
	add      r1, lr, r5               ; 02002A3C 05108ee0
	bl       Memcpy_02007EA8          ; 02002A40 181500eb
	add      sp, sp, #4               ; 02002A44 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002A48 7880bde8
	.word    0x021460E4          ; 02002A4C


Display_02002A50::
; General logic (not yet identified)
; arm at 0x02002A50, 0x70 bytes, class: display
; calls: Display_020021F4, CacheMpu_020079A4, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002A50 78402de9
	sub      sp, sp, #4               ; 02002A54 04d04de2
	mov      r6, r0                   ; 02002A58 0060a0e1
	mov      r5, r1                   ; 02002A5C 0150a0e1
	mov      r4, r2                   ; 02002A60 0240a0e1
	bl       Display_020021F4         ; 02002A64 e2fdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002A68 4c109fe5
	mov      lr, r0                   ; 02002A6C 00e0a0e1
	ldr      r0, [r1]                 ; 02002A70 000091e5
	cmn      r0, #1                   ; 02002A74 010070e3
	beq      .loc_02002AA4            ; 02002A78 0900000a
	cmp      r4, #0x1c                ; 02002A7C 1c0054e3
	bls      .loc_02002AA4            ; 02002A80 0700009a
	mov      ip, #1                   ; 02002A84 01c0a0e3
	mov      r1, r6                   ; 02002A88 0610a0e1
	mov      r3, r4                   ; 02002A8C 0430a0e1
	add      r2, lr, r5               ; 02002A90 05208ee0
	str      ip, [sp]                 ; 02002A94 00c08de5
	bl       CacheMpu_020079A4        ; 02002A98 c11300eb
	add      sp, sp, #4               ; 02002A9C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002AA0 7880bde8
.loc_02002AA4:
	mov      r0, r6                   ; 02002AA4 0600a0e1
	mov      r2, r4                   ; 02002AA8 0420a0e1
	add      r1, lr, r5               ; 02002AAC 05108ee0
	bl       Memcpy_02007EA8          ; 02002AB0 fc1400eb
	add      sp, sp, #4               ; 02002AB4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002AB8 7880bde8
	.word    0x021460E4          ; 02002ABC


Display_02002AC0::
; General logic (not yet identified)
; arm at 0x02002AC0, 0x70 bytes, class: display
; calls: Display_02002268, CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002AC0 78402de9
	sub      sp, sp, #4               ; 02002AC4 04d04de2
	mov      r6, r0                   ; 02002AC8 0060a0e1
	mov      r5, r1                   ; 02002ACC 0150a0e1
	mov      r4, r2                   ; 02002AD0 0240a0e1
	bl       Display_02002268         ; 02002AD4 e3fdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002AD8 4c109fe5
	mov      lr, r0                   ; 02002ADC 00e0a0e1
	ldr      r0, [r1]                 ; 02002AE0 000091e5
	cmn      r0, #1                   ; 02002AE4 010070e3
	beq      .loc_02002B14            ; 02002AE8 0900000a
	cmp      r4, #0x30                ; 02002AEC 300054e3
	bls      .loc_02002B14            ; 02002AF0 0700009a
	mov      ip, #1                   ; 02002AF4 01c0a0e3
	mov      r1, r6                   ; 02002AF8 0610a0e1
	mov      r3, r4                   ; 02002AFC 0430a0e1
	add      r2, lr, r5               ; 02002B00 05208ee0
	str      ip, [sp]                 ; 02002B04 00c08de5
	bl       CacheMpu_0200787C        ; 02002B08 5b1300eb
	add      sp, sp, #4               ; 02002B0C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002B10 7880bde8
.loc_02002B14:
	mov      r0, r6                   ; 02002B14 0600a0e1
	mov      r2, r4                   ; 02002B18 0420a0e1
	add      r1, lr, r5               ; 02002B1C 05108ee0
	bl       Memcpy_02007ED8          ; 02002B20 ec1400eb
	add      sp, sp, #4               ; 02002B24 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002B28 7880bde8
	.word    0x021460E4          ; 02002B2C


Display_02002B30::
; General logic (not yet identified)
; arm at 0x02002B30, 0x70 bytes, class: display
; calls: Display_0200229C, CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002B30 78402de9
	sub      sp, sp, #4               ; 02002B34 04d04de2
	mov      r6, r0                   ; 02002B38 0060a0e1
	mov      r5, r1                   ; 02002B3C 0150a0e1
	mov      r4, r2                   ; 02002B40 0240a0e1
	bl       Display_0200229C         ; 02002B44 d4fdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002B48 4c109fe5
	mov      lr, r0                   ; 02002B4C 00e0a0e1
	ldr      r0, [r1]                 ; 02002B50 000091e5
	cmn      r0, #1                   ; 02002B54 010070e3
	beq      .loc_02002B84            ; 02002B58 0900000a
	cmp      r4, #0x30                ; 02002B5C 300054e3
	bls      .loc_02002B84            ; 02002B60 0700009a
	mov      ip, #1                   ; 02002B64 01c0a0e3
	mov      r1, r6                   ; 02002B68 0610a0e1
	mov      r3, r4                   ; 02002B6C 0430a0e1
	add      r2, lr, r5               ; 02002B70 05208ee0
	str      ip, [sp]                 ; 02002B74 00c08de5
	bl       CacheMpu_0200787C        ; 02002B78 3f1300eb
	add      sp, sp, #4               ; 02002B7C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002B80 7880bde8
.loc_02002B84:
	mov      r0, r6                   ; 02002B84 0600a0e1
	mov      r2, r4                   ; 02002B88 0420a0e1
	add      r1, lr, r5               ; 02002B8C 05108ee0
	bl       Memcpy_02007ED8          ; 02002B90 d01400eb
	add      sp, sp, #4               ; 02002B94 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002B98 7880bde8
	.word    0x021460E4          ; 02002B9C


Display_02002BA0::
; General logic (not yet identified)
; arm at 0x02002BA0, 0x70 bytes, class: display
; calls: Display_020022BC, CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002BA0 78402de9
	sub      sp, sp, #4               ; 02002BA4 04d04de2
	mov      r6, r0                   ; 02002BA8 0060a0e1
	mov      r5, r1                   ; 02002BAC 0150a0e1
	mov      r4, r2                   ; 02002BB0 0240a0e1
	bl       Display_020022BC         ; 02002BB4 c0fdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002BB8 4c109fe5
	mov      lr, r0                   ; 02002BBC 00e0a0e1
	ldr      r0, [r1]                 ; 02002BC0 000091e5
	cmn      r0, #1                   ; 02002BC4 010070e3
	beq      .loc_02002BF4            ; 02002BC8 0900000a
	cmp      r4, #0x30                ; 02002BCC 300054e3
	bls      .loc_02002BF4            ; 02002BD0 0700009a
	mov      ip, #1                   ; 02002BD4 01c0a0e3
	mov      r1, r6                   ; 02002BD8 0610a0e1
	mov      r3, r4                   ; 02002BDC 0430a0e1
	add      r2, lr, r5               ; 02002BE0 05208ee0
	str      ip, [sp]                 ; 02002BE4 00c08de5
	bl       CacheMpu_0200787C        ; 02002BE8 231300eb
	add      sp, sp, #4               ; 02002BEC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002BF0 7880bde8
.loc_02002BF4:
	mov      r0, r6                   ; 02002BF4 0600a0e1
	mov      r2, r4                   ; 02002BF8 0420a0e1
	add      r1, lr, r5               ; 02002BFC 05108ee0
	bl       Memcpy_02007ED8          ; 02002C00 b41400eb
	add      sp, sp, #4               ; 02002C04 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002C08 7880bde8
	.word    0x021460E4          ; 02002C0C


Display_02002C10::
; General logic (not yet identified)
; arm at 0x02002C10, 0x70 bytes, class: display
; calls: Display_020022F0, CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002C10 78402de9
	sub      sp, sp, #4               ; 02002C14 04d04de2
	mov      r6, r0                   ; 02002C18 0060a0e1
	mov      r5, r1                   ; 02002C1C 0150a0e1
	mov      r4, r2                   ; 02002C20 0240a0e1
	bl       Display_020022F0         ; 02002C24 b1fdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002C28 4c109fe5
	mov      lr, r0                   ; 02002C2C 00e0a0e1
	ldr      r0, [r1]                 ; 02002C30 000091e5
	cmn      r0, #1                   ; 02002C34 010070e3
	beq      .loc_02002C64            ; 02002C38 0900000a
	cmp      r4, #0x30                ; 02002C3C 300054e3
	bls      .loc_02002C64            ; 02002C40 0700009a
	mov      ip, #1                   ; 02002C44 01c0a0e3
	mov      r1, r6                   ; 02002C48 0610a0e1
	mov      r3, r4                   ; 02002C4C 0430a0e1
	add      r2, lr, r5               ; 02002C50 05208ee0
	str      ip, [sp]                 ; 02002C54 00c08de5
	bl       CacheMpu_0200787C        ; 02002C58 071300eb
	add      sp, sp, #4               ; 02002C5C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002C60 7880bde8
.loc_02002C64:
	mov      r0, r6                   ; 02002C64 0600a0e1
	mov      r2, r4                   ; 02002C68 0420a0e1
	add      r1, lr, r5               ; 02002C6C 05108ee0
	bl       Memcpy_02007ED8          ; 02002C70 981400eb
	add      sp, sp, #4               ; 02002C74 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002C78 7880bde8
	.word    0x021460E4          ; 02002C7C


Display_02002C80::
; General logic (not yet identified)
; arm at 0x02002C80, 0x70 bytes, class: display
; calls: Display_02002310, CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002C80 78402de9
	sub      sp, sp, #4               ; 02002C84 04d04de2
	mov      r6, r0                   ; 02002C88 0060a0e1
	mov      r5, r1                   ; 02002C8C 0150a0e1
	mov      r4, r2                   ; 02002C90 0240a0e1
	bl       Display_02002310         ; 02002C94 9dfdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002C98 4c109fe5
	mov      lr, r0                   ; 02002C9C 00e0a0e1
	ldr      r0, [r1]                 ; 02002CA0 000091e5
	cmn      r0, #1                   ; 02002CA4 010070e3
	beq      .loc_02002CD4            ; 02002CA8 0900000a
	cmp      r4, #0x30                ; 02002CAC 300054e3
	bls      .loc_02002CD4            ; 02002CB0 0700009a
	mov      ip, #1                   ; 02002CB4 01c0a0e3
	mov      r1, r6                   ; 02002CB8 0610a0e1
	mov      r3, r4                   ; 02002CBC 0430a0e1
	add      r2, lr, r5               ; 02002CC0 05208ee0
	str      ip, [sp]                 ; 02002CC4 00c08de5
	bl       CacheMpu_0200787C        ; 02002CC8 eb1200eb
	add      sp, sp, #4               ; 02002CCC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002CD0 7880bde8
.loc_02002CD4:
	mov      r0, r6                   ; 02002CD4 0600a0e1
	mov      r2, r4                   ; 02002CD8 0420a0e1
	add      r1, lr, r5               ; 02002CDC 05108ee0
	bl       Memcpy_02007ED8          ; 02002CE0 7c1400eb
	add      sp, sp, #4               ; 02002CE4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002CE8 7880bde8
	.word    0x021460E4          ; 02002CEC


Display_02002CF0::
; General logic (not yet identified)
; arm at 0x02002CF0, 0x70 bytes, class: display
; calls: Display_02002360, CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002CF0 78402de9
	sub      sp, sp, #4               ; 02002CF4 04d04de2
	mov      r6, r0                   ; 02002CF8 0060a0e1
	mov      r5, r1                   ; 02002CFC 0150a0e1
	mov      r4, r2                   ; 02002D00 0240a0e1
	bl       Display_02002360         ; 02002D04 95fdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002D08 4c109fe5
	mov      lr, r0                   ; 02002D0C 00e0a0e1
	ldr      r0, [r1]                 ; 02002D10 000091e5
	cmn      r0, #1                   ; 02002D14 010070e3
	beq      .loc_02002D44            ; 02002D18 0900000a
	cmp      r4, #0x30                ; 02002D1C 300054e3
	bls      .loc_02002D44            ; 02002D20 0700009a
	mov      ip, #1                   ; 02002D24 01c0a0e3
	mov      r1, r6                   ; 02002D28 0610a0e1
	mov      r3, r4                   ; 02002D2C 0430a0e1
	add      r2, lr, r5               ; 02002D30 05208ee0
	str      ip, [sp]                 ; 02002D34 00c08de5
	bl       CacheMpu_0200787C        ; 02002D38 cf1200eb
	add      sp, sp, #4               ; 02002D3C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002D40 7880bde8
.loc_02002D44:
	mov      r0, r6                   ; 02002D44 0600a0e1
	mov      r2, r4                   ; 02002D48 0420a0e1
	add      r1, lr, r5               ; 02002D4C 05108ee0
	bl       Memcpy_02007ED8          ; 02002D50 601400eb
	add      sp, sp, #4               ; 02002D54 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002D58 7880bde8
	.word    0x021460E4          ; 02002D5C


Display_02002D60::
; General logic (not yet identified)
; arm at 0x02002D60, 0x70 bytes, class: display
; calls: Display_020023A0, CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002D60 78402de9
	sub      sp, sp, #4               ; 02002D64 04d04de2
	mov      r6, r0                   ; 02002D68 0060a0e1
	mov      r5, r1                   ; 02002D6C 0150a0e1
	mov      r4, r2                   ; 02002D70 0240a0e1
	bl       Display_020023A0         ; 02002D74 89fdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002D78 4c109fe5
	mov      lr, r0                   ; 02002D7C 00e0a0e1
	ldr      r0, [r1]                 ; 02002D80 000091e5
	cmn      r0, #1                   ; 02002D84 010070e3
	beq      .loc_02002DB4            ; 02002D88 0900000a
	cmp      r4, #0x30                ; 02002D8C 300054e3
	bls      .loc_02002DB4            ; 02002D90 0700009a
	mov      ip, #1                   ; 02002D94 01c0a0e3
	mov      r1, r6                   ; 02002D98 0610a0e1
	mov      r3, r4                   ; 02002D9C 0430a0e1
	add      r2, lr, r5               ; 02002DA0 05208ee0
	str      ip, [sp]                 ; 02002DA4 00c08de5
	bl       CacheMpu_0200787C        ; 02002DA8 b31200eb
	add      sp, sp, #4               ; 02002DAC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002DB0 7880bde8
.loc_02002DB4:
	mov      r0, r6                   ; 02002DB4 0600a0e1
	mov      r2, r4                   ; 02002DB8 0420a0e1
	add      r1, lr, r5               ; 02002DBC 05108ee0
	bl       Memcpy_02007ED8          ; 02002DC0 441400eb
	add      sp, sp, #4               ; 02002DC4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002DC8 7880bde8
	.word    0x021460E4          ; 02002DCC


Display_02002DD0::
; General logic (not yet identified)
; arm at 0x02002DD0, 0x70 bytes, class: display
; calls: Display_020023F8, CacheMpu_0200787C, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002DD0 78402de9
	sub      sp, sp, #4               ; 02002DD4 04d04de2
	mov      r6, r0                   ; 02002DD8 0060a0e1
	mov      r5, r1                   ; 02002DDC 0150a0e1
	mov      r4, r2                   ; 02002DE0 0240a0e1
	bl       Display_020023F8         ; 02002DE4 83fdffeb
	; ptr 0x021460E4
	ldr      r1, [pc, #0x4c]          ; 02002DE8 4c109fe5
	mov      lr, r0                   ; 02002DEC 00e0a0e1
	ldr      r0, [r1]                 ; 02002DF0 000091e5
	cmn      r0, #1                   ; 02002DF4 010070e3
	beq      .loc_02002E24            ; 02002DF8 0900000a
	cmp      r4, #0x30                ; 02002DFC 300054e3
	bls      .loc_02002E24            ; 02002E00 0700009a
	mov      ip, #1                   ; 02002E04 01c0a0e3
	mov      r1, r6                   ; 02002E08 0610a0e1
	mov      r3, r4                   ; 02002E0C 0430a0e1
	add      r2, lr, r5               ; 02002E10 05208ee0
	str      ip, [sp]                 ; 02002E14 00c08de5
	bl       CacheMpu_0200787C        ; 02002E18 971200eb
	add      sp, sp, #4               ; 02002E1C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002E20 7880bde8
.loc_02002E24:
	mov      r0, r6                   ; 02002E24 0600a0e1
	mov      r2, r4                   ; 02002E28 0420a0e1
	add      r1, lr, r5               ; 02002E2C 05108ee0
	bl       Memcpy_02007ED8          ; 02002E30 281400eb
	add      sp, sp, #4               ; 02002E34 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02002E38 7880bde8
	.word    0x021460E4          ; 02002E3C


GfxMem_02002E40::
; Accesses hardware: VRAM
; arm at 0x02002E40, 0x8C bytes, class: gfx_mem
; calls: Display_02004240
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02002E40 08402de9
	bl       Display_02004240         ; 02002E44 fd0400eb
	; ptr 0x0215C104
	ldr      r1, [pc, #0x6c]          ; 02002E48 6c109fe5
	cmp      r0, #0x20                ; 02002E4C 200050e3
	str      r0, [r1, #0x14]          ; 02002E50 140081e5
	bgt      .loc_02002E80            ; 02002E54 090000ca
	cmp      r0, #0x20                ; 02002E58 200050e3
	bge      .loc_02002EA4            ; 02002E5C 100000aa
	cmp      r0, #0                   ; 02002E60 000050e3
	pople    {r3, pc}                 ; 02002E64 0880bdd8
	cmp      r0, #0x10                ; 02002E68 100050e3
	; HW: VRAM
	ldreq    r2, [pc, #0x4c]          ; 02002E6C 4c209f05
	moveq    r0, #0                   ; 02002E70 0000a003
	streq    r2, [r1, #0x10]          ; 02002E74 10208105
	streq    r0, [r1, #0xc]           ; 02002E78 0c008105
	pop      {r3, pc}                 ; 02002E7C 0880bde8
.loc_02002E80:
	cmp      r0, #0x40                ; 02002E80 400050e3
	bgt      .loc_02002E9C            ; 02002E84 040000ca
	; HW: VRAM
	ldreq    r2, [pc, #0x34]          ; 02002E88 34209f05
	moveq    r0, #0x4000              ; 02002E8C 0109a003
	streq    r2, [r1, #0x10]          ; 02002E90 10208105
	streq    r0, [r1, #0xc]           ; 02002E94 0c008105
	pop      {r3, pc}                 ; 02002E98 0880bde8
.loc_02002E9C:
	cmp      r0, #0x60                ; 02002E9C 600050e3
	popne    {r3, pc}                 ; 02002EA0 0880bd18
.loc_02002EA4:
	; HW: VRAM
	ldr      r2, [pc, #0x1c]          ; 02002EA4 1c209fe5
	; ptr 0x0215C104
	ldr      r0, [pc, #0xc]           ; 02002EA8 0c009fe5
	mov      r1, #0                   ; 02002EAC 0010a0e3
	str      r2, [r0, #0x10]          ; 02002EB0 102080e5
	str      r1, [r0, #0xc]           ; 02002EB4 0c1080e5
	pop      {r3, pc}                 ; 02002EB8 0880bde8
	.word    0x0215C104          ; 02002EBC
	; HW: VRAM
	.word    0x06880000          ; 02002EC0
	; HW: VRAM
	.word    0x06894000          ; 02002EC4
	; HW: VRAM
	.word    0x06890000          ; 02002EC8


Irq_02002ECC::
; General logic (not yet identified)
; arm at 0x02002ECC, 0x74 bytes, class: irq
; calls: Irq_02007B54, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02002ECC 18402de9
	sub      sp, sp, #0xc             ; 02002ED0 0cd04de2
	; ptr 0x0215C104
	ldr      ip, [pc, #0x5c]          ; 02002ED4 5cc09fe5
	; ptr 0x021460E4
	ldr      r3, [pc, #0x5c]          ; 02002ED8 5c309fe5
	ldr      r4, [ip, #0x10]          ; 02002EDC 10409ce5
	ldr      lr, [r3]                 ; 02002EE0 00e093e5
	ldr      ip, [ip, #0xc]           ; 02002EE4 0cc09ce5
	add      r4, r4, r1               ; 02002EE8 014084e0
	mov      r1, r0                   ; 02002EEC 0010a0e1
	mov      r3, r2                   ; 02002EF0 0230a0e1
	cmn      lr, #1                   ; 02002EF4 01007ee3
	sub      r4, r4, ip               ; 02002EF8 0c4044e0
	beq      .loc_02002F28            ; 02002EFC 0900000a
	mov      ip, #0                   ; 02002F00 00c0a0e3
	str      ip, [sp]                 ; 02002F04 00c08de5
	str      ip, [sp, #4]             ; 02002F08 04c08de5
	mov      ip, #1                   ; 02002F0C 01c0a0e3
	mov      r0, lr                   ; 02002F10 0e00a0e1
	mov      r2, r4                   ; 02002F14 0420a0e1
	str      ip, [sp, #8]             ; 02002F18 08c08de5
	bl       Irq_02007B54             ; 02002F1C 0c1300eb
	add      sp, sp, #0xc             ; 02002F20 0cd08de2
	pop      {r3, r4, pc}             ; 02002F24 1880bde8
.loc_02002F28:
	mov      r1, r4                   ; 02002F28 0410a0e1
	bl       Memcpy_02007ED8          ; 02002F2C e91300eb
	add      sp, sp, #0xc             ; 02002F30 0cd08de2
	pop      {r3, r4, pc}             ; 02002F34 1880bde8
	.word    0x0215C104          ; 02002F38
	.word    0x021460E4          ; 02002F3C


Display_02002F40::
; General logic (not yet identified)
; arm at 0x02002F40, 0x40 bytes, class: display
; calls: Sub_02007C50, Display_02003A24
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02002F40 10402de9
	; ptr 0x021460E4
	ldr      r0, [pc, #0x2c]          ; 02002F44 2c009fe5
	ldr      r0, [r0]                 ; 02002F48 000090e5
	cmn      r0, #1                   ; 02002F4C 010070e3
	beq      .loc_02002F58            ; 02002F50 0000000a
	bl       Sub_02007C50             ; 02002F54 3d1300eb
.loc_02002F58:
	; ptr 0x0215C104
	ldr      r4, [pc, #0x1c]          ; 02002F58 1c409fe5
	ldr      r0, [r4, #0x14]          ; 02002F5C 140094e5
	bl       Display_02003A24         ; 02002F60 af0200eb
	mov      r0, #0                   ; 02002F64 0000a0e3
	str      r0, [r4, #0x14]          ; 02002F68 140084e5
	str      r0, [r4, #0x10]          ; 02002F6C 100084e5
	str      r0, [r4, #0xc]           ; 02002F70 0c0084e5
	pop      {r4, pc}                 ; 02002F74 1080bde8
	.word    0x021460E4          ; 02002F78
	.word    0x0215C104          ; 02002F7C


GfxMem_02002F80::
; Accesses hardware: VRAM
; arm at 0x02002F80, 0x48 bytes, class: gfx_mem
; calls: Display_02004264
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02002F80 08402de9
	bl       Display_02004264         ; 02002F84 b60400eb
	; ptr 0x0215C104
	ldr      r1, [pc, #0x2c]          ; 02002F88 2c109fe5
	cmp      r0, #0                   ; 02002F8C 000050e3
	str      r0, [r1, #8]             ; 02002F90 080081e5
	popeq    {r3, pc}                 ; 02002F94 0880bd08
	cmp      r0, #0x20                ; 02002F98 200050e3
	beq      .loc_02002FB0            ; 02002F9C 0300000a
	cmp      r0, #0x40                ; 02002FA0 400050e3
	; HW: VRAM
	ldreq    r0, [pc, #0x14]          ; 02002FA4 14009f05
	streq    r0, [r1, #4]             ; 02002FA8 04008105
	pop      {r3, pc}                 ; 02002FAC 0880bde8
.loc_02002FB0:
	; HW: VRAM
	ldr      r0, [pc, #0xc]           ; 02002FB0 0c009fe5
	str      r0, [r1, #4]             ; 02002FB4 040081e5
	pop      {r3, pc}                 ; 02002FB8 0880bde8
	.word    0x0215C104          ; 02002FBC
	; HW: VRAM
	.word    0x06894000          ; 02002FC0
	; HW: VRAM
	.word    0x06890000          ; 02002FC4


Irq_02002FC8::
; General logic (not yet identified)
; arm at 0x02002FC8, 0x70 bytes, class: irq
; calls: Irq_02007B54, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02002FC8 78402de9
	sub      sp, sp, #0xc             ; 02002FCC 0cd04de2
	; ptr 0x021460E4
	ldr      r3, [pc, #0x58]          ; 02002FD0 58309fe5
	; ptr 0x0215C104
	ldr      ip, [pc, #0x58]          ; 02002FD4 58c09fe5
	ldr      lr, [r3]                 ; 02002FD8 00e093e5
	mov      r6, r0                   ; 02002FDC 0060a0e1
	mov      r5, r1                   ; 02002FE0 0150a0e1
	mov      r3, r2                   ; 02002FE4 0230a0e1
	cmn      lr, #1                   ; 02002FE8 01007ee3
	ldr      r4, [ip, #4]             ; 02002FEC 04409ce5
	beq      .loc_02003020            ; 02002FF0 0a00000a
	mov      r2, #0                   ; 02002FF4 0020a0e3
	str      r2, [sp]                 ; 02002FF8 00208de5
	str      r2, [sp, #4]             ; 02002FFC 04208de5
	mov      ip, #1                   ; 02003000 01c0a0e3
	mov      r0, lr                   ; 02003004 0e00a0e1
	mov      r1, r6                   ; 02003008 0610a0e1
	add      r2, r4, r5               ; 0200300C 052084e0
	str      ip, [sp, #8]             ; 02003010 08c08de5
	bl       Irq_02007B54             ; 02003014 ce1200eb
	add      sp, sp, #0xc             ; 02003018 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0200301C 7880bde8
.loc_02003020:
	add      r1, r4, r5               ; 02003020 051084e0
	bl       Memcpy_02007ED8          ; 02003024 ab1300eb
	add      sp, sp, #0xc             ; 02003028 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0200302C 7880bde8
	.word    0x021460E4          ; 02003030
	.word    0x0215C104          ; 02003034


Display_02003038::
; General logic (not yet identified)
; arm at 0x02003038, 0x3C bytes, class: display
; calls: Sub_02007C50, Display_02003B1C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02003038 10402de9
	; ptr 0x021460E4
	ldr      r0, [pc, #0x28]          ; 0200303C 28009fe5
	ldr      r0, [r0]                 ; 02003040 000090e5
	cmn      r0, #1                   ; 02003044 010070e3
	beq      .loc_02003050            ; 02003048 0000000a
	bl       Sub_02007C50             ; 0200304C ff1200eb
.loc_02003050:
	; ptr 0x0215C104
	ldr      r4, [pc, #0x18]          ; 02003050 18409fe5
	ldr      r0, [r4, #8]             ; 02003054 080094e5
	bl       Display_02003B1C         ; 02003058 af0200eb
	mov      r0, #0                   ; 0200305C 0000a0e3
	str      r0, [r4, #8]             ; 02003060 080084e5
	str      r0, [r4, #4]             ; 02003064 040084e5
	pop      {r4, pc}                 ; 02003068 1080bde8
	.word    0x021460E4          ; 0200306C
	.word    0x0215C104          ; 02003070


Display_02003074::
; General logic (not yet identified)
; arm at 0x02003074, 0x18 bytes, class: display
; calls: Display_020042EC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02003074 08402de9
	bl       Display_020042EC         ; 02003078 9b0400eb
	; ptr 0x0215C104
	ldr      r1, [pc, #4]             ; 0200307C 04109fe5
	str      r0, [r1]                 ; 02003080 000081e5
	pop      {r3, pc}                 ; 02003084 0880bde8
	.word    0x0215C104          ; 02003088


Irq_0200308C::
; General logic (not yet identified)
; arm at 0x0200308C, 0x68 bytes, class: irq
; calls: Irq_02007B54, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0200308C 18402de9
	sub      sp, sp, #0xc             ; 02003090 0cd04de2
	; ptr 0x021460E4
	ldr      r3, [pc, #0x54]          ; 02003094 54309fe5
	mov      r4, r0                   ; 02003098 0040a0e1
	ldr      lr, [r3]                 ; 0200309C 00e093e5
	mov      r3, r2                   ; 020030A0 0230a0e1
	cmn      lr, #1                   ; 020030A4 01007ee3
	beq      .loc_020030DC            ; 020030A8 0b00000a
	mov      ip, #0                   ; 020030AC 00c0a0e3
	add      r2, r1, #0x98000         ; 020030B0 262981e2
	str      ip, [sp]                 ; 020030B4 00c08de5
	str      ip, [sp, #4]             ; 020030B8 04c08de5
	mov      ip, #1                   ; 020030BC 01c0a0e3
	mov      r0, lr                   ; 020030C0 0e00a0e1
	mov      r1, r4                   ; 020030C4 0410a0e1
	add      r2, r2, #0x6800000       ; 020030C8 1a2582e2
	str      ip, [sp, #8]             ; 020030CC 08c08de5
	bl       Irq_02007B54             ; 020030D0 9f1200eb
	add      sp, sp, #0xc             ; 020030D4 0cd08de2
	pop      {r3, r4, pc}             ; 020030D8 1880bde8
.loc_020030DC:
	add      r1, r1, #0x98000         ; 020030DC 261981e2
	add      r1, r1, #0x6800000       ; 020030E0 1a1581e2
	bl       Memcpy_02007ED8          ; 020030E4 7b1300eb
	add      sp, sp, #0xc             ; 020030E8 0cd08de2
	pop      {r3, r4, pc}             ; 020030EC 1880bde8
	.word    0x021460E4          ; 020030F0


Display_020030F4::
; General logic (not yet identified)
; arm at 0x020030F4, 0x38 bytes, class: display
; calls: Sub_02007C50, Display_020040E0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020030F4 10402de9
	; ptr 0x021460E4
	ldr      r0, [pc, #0x24]          ; 020030F8 24009fe5
	ldr      r0, [r0]                 ; 020030FC 000090e5
	cmn      r0, #1                   ; 02003100 010070e3
	beq      .loc_0200310C            ; 02003104 0000000a
	bl       Sub_02007C50             ; 02003108 d01200eb
.loc_0200310C:
	; ptr 0x0215C104
	ldr      r4, [pc, #0x14]          ; 0200310C 14409fe5
	ldr      r0, [r4]                 ; 02003110 000094e5
	bl       Display_020040E0         ; 02003114 f10300eb
	mov      r0, #0                   ; 02003118 0000a0e3
	str      r0, [r4]                 ; 0200311C 000084e5
	pop      {r4, pc}                 ; 02003120 1080bde8
	.word    0x021460E4          ; 02003124
	.word    0x0215C104          ; 02003128


Display_0200312C::
; General logic (not yet identified)
; arm at 0x0200312C, 0x18 bytes, class: display
; calls: Display_02004314
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0200312C 08402de9
	bl       Display_02004314         ; 02003130 770400eb
	; ptr 0x0215C104
	ldr      r1, [pc, #4]             ; 02003134 04109fe5
	str      r0, [r1, #0x18]          ; 02003138 180081e5
	pop      {r3, pc}                 ; 0200313C 0880bde8
	.word    0x0215C104          ; 02003140


Irq_02003144::
; General logic (not yet identified)
; arm at 0x02003144, 0x68 bytes, class: irq
; calls: Irq_02007B54, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02003144 18402de9
	sub      sp, sp, #0xc             ; 02003148 0cd04de2
	; ptr 0x021460E4
	ldr      r3, [pc, #0x54]          ; 0200314C 54309fe5
	mov      r4, r0                   ; 02003150 0040a0e1
	ldr      lr, [r3]                 ; 02003154 00e093e5
	mov      r3, r2                   ; 02003158 0230a0e1
	cmn      lr, #1                   ; 0200315C 01007ee3
	beq      .loc_02003194            ; 02003160 0b00000a
	mov      ip, #0                   ; 02003164 00c0a0e3
	add      r2, r1, #0x8a0000        ; 02003168 8a2881e2
	str      ip, [sp]                 ; 0200316C 00c08de5
	str      ip, [sp, #4]             ; 02003170 04c08de5
	mov      ip, #1                   ; 02003174 01c0a0e3
	mov      r0, lr                   ; 02003178 0e00a0e1
	mov      r1, r4                   ; 0200317C 0410a0e1
	add      r2, r2, #0x6000000       ; 02003180 062482e2
	str      ip, [sp, #8]             ; 02003184 08c08de5
	bl       Irq_02007B54             ; 02003188 711200eb
	add      sp, sp, #0xc             ; 0200318C 0cd08de2
	pop      {r3, r4, pc}             ; 02003190 1880bde8
.loc_02003194:
	add      r1, r1, #0x8a0000        ; 02003194 8a1881e2
	add      r1, r1, #0x6000000       ; 02003198 061481e2
	bl       Memcpy_02007ED8          ; 0200319C 4d1300eb
	add      sp, sp, #0xc             ; 020031A0 0cd08de2
	pop      {r3, r4, pc}             ; 020031A4 1880bde8
	.word    0x021460E4          ; 020031A8


Display_020031AC::
; General logic (not yet identified)
; arm at 0x020031AC, 0x38 bytes, class: display
; calls: Sub_02007C50, Display_02004160
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020031AC 10402de9
	; ptr 0x021460E4
	ldr      r0, [pc, #0x24]          ; 020031B0 24009fe5
	ldr      r0, [r0]                 ; 020031B4 000090e5
	cmn      r0, #1                   ; 020031B8 010070e3
	beq      .loc_020031C4            ; 020031BC 0000000a
	bl       Sub_02007C50             ; 020031C0 a21200eb
.loc_020031C4:
	; ptr 0x0215C104
	ldr      r4, [pc, #0x14]          ; 020031C4 14409fe5
	ldr      r0, [r4, #0x18]          ; 020031C8 180094e5
	bl       Display_02004160         ; 020031CC e30300eb
	mov      r0, #0                   ; 020031D0 0000a0e3
	str      r0, [r4, #0x18]          ; 020031D4 180084e5
	pop      {r4, pc}                 ; 020031D8 1080bde8
	.word    0x021460E4          ; 020031DC
	.word    0x0215C104          ; 020031E0


Sub_020031E4::
; Uses multiply instructions
; arm at 0x020031E4, 0x5C bytes
; calls: Thunk_02004288
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020031E4 08402de9
	bl       Thunk_02004288           ; 020031E8 260400eb
	mov      r1, #6                   ; 020031EC 0610a0e3
	mul      lr, r0, r1               ; 020031F0 90010ee0
	; ptr 0x0211B6E0
	ldr      r2, [pc, #0x34]          ; 020031F4 34209fe5
	; ptr 0x0211B6E2
	ldr      r1, [pc, #0x34]          ; 020031F8 34109fe5
	ldrh     ip, [r2, lr]             ; 020031FC bec092e1
	; ptr 0x0211B6E4
	ldr      r2, [pc, #0x30]          ; 02003200 30209fe5
	ldrh     r3, [r1, lr]             ; 02003204 be3091e1
	; ptr 0x0215C120
	ldr      r1, [pc, #0x2c]          ; 02003208 2c109fe5
	ldrh     r2, [r2, lr]             ; 0200320C be2092e1
	str      r0, [r1, #0x14]          ; 02003210 140081e5
	lsl      r0, ip, #0xc             ; 02003214 0c06a0e1
	str      r0, [r1, #4]             ; 02003218 040081e5
	lsl      r0, r3, #0xc             ; 0200321C 0306a0e1
	str      r0, [r1, #0x18]          ; 02003220 180081e5
	lsl      r0, r2, #0xc             ; 02003224 0206a0e1
	str      r0, [r1, #0x1c]          ; 02003228 1c0081e5
	pop      {r3, pc}                 ; 0200322C 0880bde8
	.word    0x0211B6E0          ; 02003230
	.word    0x0211B6E2          ; 02003234
	.word    0x0211B6E4          ; 02003238
	.word    0x0215C120          ; 0200323C


Irq_02003240::
; General logic (not yet identified)
; arm at 0x02003240, 0x14C bytes, class: irq
; calls: CacheMpu_0200787C, Memcpy_02007ED8, Irq_02007B54
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02003240 f8412de9
	sub      sp, sp, #0xc             ; 02003244 0cd04de2
	; ptr 0x0215C120
	ldr      r3, [pc, #0x134]         ; 02003248 34319fe5
	mov      r7, r0                   ; 0200324C 0070a0e1
	ldr      r4, [r3, #0x18]          ; 02003250 184093e5
	mov      ip, r1                   ; 02003254 01c0a0e1
	cmp      r4, #0                   ; 02003258 000054e3
	ldreq    r0, [r3, #4]             ; 0200325C 04009305
	mov      r6, r2                   ; 02003260 0260a0e1
	addeq    r2, r0, ip               ; 02003264 0c208000
	beq      .loc_02003334            ; 02003268 3100000a
	ldr      r1, [r3, #0x1c]          ; 0200326C 1c1093e5
	add      r0, ip, r6               ; 02003270 06008ce0
	cmp      r0, r1                   ; 02003274 010050e1
	ldrlo    r0, [r3, #4]             ; 02003278 04009335
	addlo    r2, r0, ip               ; 0200327C 0c208030
	blo      .loc_02003334            ; 02003280 2b00003a
	cmp      ip, r1                   ; 02003284 01005ce1
	addhs    r0, r4, ip               ; 02003288 0c008420
	subhs    r2, r0, r1               ; 0200328C 01204020
	bhs      .loc_02003334            ; 02003290 2700002a
	; ptr 0x021460E4
	ldr      r0, [pc, #0xec]          ; 02003294 ec009fe5
	sub      r5, r1, ip               ; 02003298 0c5041e0
	ldr      r0, [r0]                 ; 0200329C 000090e5
	ldr      r8, [r3, #4]             ; 020032A0 048093e5
	cmn      r0, #1                   ; 020032A4 010070e3
	beq      .loc_020032D0            ; 020032A8 0800000a
	cmp      r5, #0x30                ; 020032AC 300055e3
	bls      .loc_020032D0            ; 020032B0 0600009a
	mov      lr, #1                   ; 020032B4 01e0a0e3
	mov      r1, r7                   ; 020032B8 0710a0e1
	mov      r3, r5                   ; 020032BC 0530a0e1
	add      r2, r8, ip               ; 020032C0 0c2088e0
	str      lr, [sp]                 ; 020032C4 00e08de5
	bl       CacheMpu_0200787C        ; 020032C8 6b1100eb
	b        .loc_020032E0            ; 020032CC 030000ea
.loc_020032D0:
	mov      r0, r7                   ; 020032D0 0700a0e1
	mov      r2, r5                   ; 020032D4 0520a0e1
	add      r1, r8, ip               ; 020032D8 0c1088e0
	bl       Memcpy_02007ED8          ; 020032DC fd1200eb
.loc_020032E0:
	; ptr 0x021460E4
	ldr      r0, [pc, #0xa0]          ; 020032E0 a0009fe5
	ldr      r0, [r0]                 ; 020032E4 000090e5
	cmn      r0, #1                   ; 020032E8 010070e3
	beq      .loc_0200331C            ; 020032EC 0a00000a
	mov      r1, #0                   ; 020032F0 0010a0e3
	str      r1, [sp]                 ; 020032F4 00108de5
	mov      r2, r4                   ; 020032F8 0420a0e1
	str      r1, [sp, #4]             ; 020032FC 04108de5
	mov      r4, #1                   ; 02003300 0140a0e3
	add      r1, r7, r5               ; 02003304 051087e0
	sub      r3, r6, r5               ; 02003308 053046e0
	str      r4, [sp, #8]             ; 0200330C 08408de5
	bl       Irq_02007B54             ; 02003310 0f1200eb
	add      sp, sp, #0xc             ; 02003314 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02003318 f881bde8
.loc_0200331C:
	mov      r1, r4                   ; 0200331C 0410a0e1
	add      r0, r7, r5               ; 02003320 050087e0
	sub      r2, r6, r5               ; 02003324 052046e0
	bl       Memcpy_02007ED8          ; 02003328 ea1200eb
	add      sp, sp, #0xc             ; 0200332C 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02003330 f881bde8
.loc_02003334:
	; ptr 0x021460E4
	ldr      r0, [pc, #0x4c]          ; 02003334 4c009fe5
	ldr      r0, [r0]                 ; 02003338 000090e5
	cmn      r0, #1                   ; 0200333C 010070e3
	beq      .loc_0200336C            ; 02003340 0900000a
	mov      r4, #0                   ; 02003344 0040a0e3
	str      r4, [sp]                 ; 02003348 00408de5
	str      r4, [sp, #4]             ; 0200334C 04408de5
	mov      r4, #1                   ; 02003350 0140a0e3
	mov      r1, r7                   ; 02003354 0710a0e1
	mov      r3, r6                   ; 02003358 0630a0e1
	str      r4, [sp, #8]             ; 0200335C 08408de5
	bl       Irq_02007B54             ; 02003360 fb1100eb
	add      sp, sp, #0xc             ; 02003364 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02003368 f881bde8
.loc_0200336C:
	mov      r1, r2                   ; 0200336C 0210a0e1
	mov      r0, r7                   ; 02003370 0700a0e1
	mov      r2, r6                   ; 02003374 0620a0e1
	bl       Memcpy_02007ED8          ; 02003378 d61200eb
	add      sp, sp, #0xc             ; 0200337C 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02003380 f881bde8
	.word    0x0215C120          ; 02003384
	.word    0x021460E4          ; 02003388


Vram_0200338C::
; General logic (not yet identified)
; arm at 0x0200338C, 0x44 bytes, class: vram
; calls: Sub_02007C50, Vram_02003BB8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0200338C 10402de9
	; ptr 0x021460E4
	ldr      r0, [pc, #0x30]          ; 02003390 30009fe5
	ldr      r0, [r0]                 ; 02003394 000090e5
	cmn      r0, #1                   ; 02003398 010070e3
	beq      .loc_020033A4            ; 0200339C 0000000a
	bl       Sub_02007C50             ; 020033A0 2a1200eb
.loc_020033A4:
	; ptr 0x0215C120
	ldr      r4, [pc, #0x20]          ; 020033A4 20409fe5
	ldr      r0, [r4, #0x14]          ; 020033A8 140094e5
	bl       Vram_02003BB8            ; 020033AC 010200eb
	mov      r0, #0                   ; 020033B0 0000a0e3
	str      r0, [r4, #0x1c]          ; 020033B4 1c0084e5
	str      r0, [r4, #0x18]          ; 020033B8 180084e5
	str      r0, [r4, #4]             ; 020033BC 040084e5
	str      r0, [r4, #0x14]          ; 020033C0 140084e5
	pop      {r4, pc}                 ; 020033C4 1080bde8
	.word    0x021460E4          ; 020033C8
	.word    0x0215C120          ; 020033CC


Sub_020033D0::
; General logic (not yet identified)
; arm at 0x020033D0, 0x34 bytes
; calls: Thunk_0200429C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020033D0 08402de9
	bl       Thunk_0200429C           ; 020033D4 b00300eb
	asr      r3, r0, #4               ; 020033D8 4032a0e1
	; ptr 0x0215C120
	ldr      r1, [pc, #0x18]          ; 020033DC 18109fe5
	; ptr 0x0211B6D0
	ldr      r2, [pc, #0x18]          ; 020033E0 18209fe5
	lsl      r3, r3, #1               ; 020033E4 8330a0e1
	ldrh     r2, [r2, r3]             ; 020033E8 b32092e1
	str      r0, [r1, #0xc]           ; 020033EC 0c0081e5
	lsl      r0, r2, #0xc             ; 020033F0 0206a0e1
	str      r0, [r1, #8]             ; 020033F4 080081e5
	pop      {r3, pc}                 ; 020033F8 0880bde8
	.word    0x0215C120          ; 020033FC
	.word    0x0211B6D0          ; 02003400


Irq_02003404::
; General logic (not yet identified)
; arm at 0x02003404, 0x70 bytes, class: irq
; calls: Irq_02007B54, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02003404 78402de9
	sub      sp, sp, #0xc             ; 02003408 0cd04de2
	; ptr 0x021460E4
	ldr      r3, [pc, #0x58]          ; 0200340C 58309fe5
	; ptr 0x0215C120
	ldr      ip, [pc, #0x58]          ; 02003410 58c09fe5
	ldr      lr, [r3]                 ; 02003414 00e093e5
	mov      r6, r0                   ; 02003418 0060a0e1
	mov      r5, r1                   ; 0200341C 0150a0e1
	mov      r3, r2                   ; 02003420 0230a0e1
	cmn      lr, #1                   ; 02003424 01007ee3
	ldr      r4, [ip, #8]             ; 02003428 08409ce5
	beq      .loc_0200345C            ; 0200342C 0a00000a
	mov      r2, #0                   ; 02003430 0020a0e3
	str      r2, [sp]                 ; 02003434 00208de5
	str      r2, [sp, #4]             ; 02003438 04208de5
	mov      ip, #1                   ; 0200343C 01c0a0e3
	mov      r0, lr                   ; 02003440 0e00a0e1
	mov      r1, r6                   ; 02003444 0610a0e1
	add      r2, r4, r5               ; 02003448 052084e0
	str      ip, [sp, #8]             ; 0200344C 08c08de5
	bl       Irq_02007B54             ; 02003450 bf1100eb
	add      sp, sp, #0xc             ; 02003454 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02003458 7880bde8
.loc_0200345C:
	add      r1, r4, r5               ; 0200345C 051084e0
	bl       Memcpy_02007ED8          ; 02003460 9c1200eb
	add      sp, sp, #0xc             ; 02003464 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02003468 7880bde8
	.word    0x021460E4          ; 0200346C
	.word    0x0215C120          ; 02003470


Vram_02003474::
; General logic (not yet identified)
; arm at 0x02003474, 0x3C bytes, class: vram
; calls: Sub_02007C50, Vram_02003D30
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02003474 10402de9
	; ptr 0x021460E4
	ldr      r0, [pc, #0x28]          ; 02003478 28009fe5
	ldr      r0, [r0]                 ; 0200347C 000090e5
	cmn      r0, #1                   ; 02003480 010070e3
	beq      .loc_0200348C            ; 02003484 0000000a
	bl       Sub_02007C50             ; 02003488 f01100eb
.loc_0200348C:
	; ptr 0x0215C120
	ldr      r4, [pc, #0x18]          ; 0200348C 18409fe5
	ldr      r0, [r4, #0xc]           ; 02003490 0c0094e5
	bl       Vram_02003D30            ; 02003494 250200eb
	mov      r0, #0                   ; 02003498 0000a0e3
	str      r0, [r4, #0xc]           ; 0200349C 0c0084e5
	str      r0, [r4, #8]             ; 020034A0 080084e5
	pop      {r4, pc}                 ; 020034A4 1080bde8
	.word    0x021460E4          ; 020034A8
	.word    0x0215C120          ; 020034AC


GfxMem_020034B0::
; Accesses hardware: VRAM
; arm at 0x020034B0, 0x90 bytes, class: gfx_mem
; calls: Thunk_020042B0
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020034B0 08402de9
	bl       Thunk_020042B0           ; 020034B4 7d0300eb
	; ptr 0x0215C120
	ldr      r1, [pc, #0x70]          ; 020034B8 70109fe5
	cmp      r0, #0xc                 ; 020034BC 0c0050e3
	str      r0, [r1]                 ; 020034C0 000081e5
	addls    pc, pc, r0, lsl #2       ; 020034C4 00f18f90
	pop      {r3, pc}                 ; 020034C8 0880bde8
.loc_020034CC:
	pop      {r3, pc}                 ; 020034CC 0880bde8
.loc_020034D0:
	b        .loc_02003518            ; 020034D0 100000ea
.loc_020034D4:
	b        .loc_02003500            ; 020034D4 090000ea
.loc_020034D8:
	b        .loc_02003500            ; 020034D8 080000ea
.loc_020034DC:
	b        .loc_02003524            ; 020034DC 100000ea
.loc_020034E0:
	pop      {r3, pc}                 ; 020034E0 0880bde8
.loc_020034E4:
	pop      {r3, pc}                 ; 020034E4 0880bde8
.loc_020034E8:
	pop      {r3, pc}                 ; 020034E8 0880bde8
.loc_020034EC:
	b        .loc_0200350C            ; 020034EC 060000ea
.loc_020034F0:
	pop      {r3, pc}                 ; 020034F0 0880bde8
.loc_020034F4:
	pop      {r3, pc}                 ; 020034F4 0880bde8
.loc_020034F8:
	pop      {r3, pc}                 ; 020034F8 0880bde8
.loc_020034FC:
	b        .loc_0200350C            ; 020034FC 020000ea
.loc_02003500:
	; HW: VRAM
	mov      r0, #0x6800000           ; 02003500 1a05a0e3
	str      r0, [r1, #0x10]          ; 02003504 100081e5
	pop      {r3, pc}                 ; 02003508 0880bde8
.loc_0200350C:
	; HW: VRAM
	ldr      r0, [pc, #0x20]          ; 0200350C 20009fe5
	str      r0, [r1, #0x10]          ; 02003510 100081e5
	pop      {r3, pc}                 ; 02003514 0880bde8
.loc_02003518:
	; HW: VRAM
	ldr      r0, [pc, #0x18]          ; 02003518 18009fe5
	str      r0, [r1, #0x10]          ; 0200351C 100081e5
	pop      {r3, pc}                 ; 02003520 0880bde8
.loc_02003524:
	; HW: VRAM
	ldr      r0, [pc, #0x10]          ; 02003524 10009fe5
	str      r0, [r1, #0x10]          ; 02003528 100081e5
	pop      {r3, pc}                 ; 0200352C 0880bde8
	.word    0x0215C120          ; 02003530
	; HW: VRAM
	.word    0x06840000          ; 02003534
	; HW: VRAM
	.word    0x067E0000          ; 02003538
	; HW: VRAM
	.word    0x06820000          ; 0200353C


Irq_02003540::
; General logic (not yet identified)
; arm at 0x02003540, 0x6C bytes, class: irq
; calls: Irq_02007B54, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02003540 18402de9
	sub      sp, sp, #0xc             ; 02003544 0cd04de2
	; ptr 0x021460E4
	ldr      r2, [pc, #0x54]          ; 02003548 54209fe5
	; ptr 0x0215C120
	ldr      ip, [pc, #0x54]          ; 0200354C 54c09fe5
	ldr      lr, [r2]                 ; 02003550 00e092e5
	mov      r4, r0                   ; 02003554 0040a0e1
	mov      r3, r1                   ; 02003558 0130a0e1
	cmn      lr, #1                   ; 0200355C 01007ee3
	ldr      r2, [ip, #0x10]          ; 02003560 10209ce5
	beq      .loc_02003590            ; 02003564 0900000a
	mov      ip, #0                   ; 02003568 00c0a0e3
	str      ip, [sp]                 ; 0200356C 00c08de5
	str      ip, [sp, #4]             ; 02003570 04c08de5
	mov      ip, #1                   ; 02003574 01c0a0e3
	mov      r0, lr                   ; 02003578 0e00a0e1
	mov      r1, r4                   ; 0200357C 0410a0e1
	str      ip, [sp, #8]             ; 02003580 08c08de5
	bl       Irq_02007B54             ; 02003584 721100eb
	add      sp, sp, #0xc             ; 02003588 0cd08de2
	pop      {r3, r4, pc}             ; 0200358C 1880bde8
.loc_02003590:
	mov      r1, r2                   ; 02003590 0210a0e1
	mov      r2, r3                   ; 02003594 0320a0e1
	bl       Memcpy_02007ED8          ; 02003598 4e1200eb
	add      sp, sp, #0xc             ; 0200359C 0cd08de2
	pop      {r3, r4, pc}             ; 020035A0 1880bde8
	.word    0x021460E4          ; 020035A4
	.word    0x0215C120          ; 020035A8


Irq_020035AC::
; General logic (not yet identified)
; arm at 0x020035AC, 0x70 bytes, class: irq
; calls: Irq_02007B54, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020035AC 30402de9
	sub      sp, sp, #0xc             ; 020035B0 0cd04de2
	; ptr 0x021460E4
	ldr      r2, [pc, #0x58]          ; 020035B4 58209fe5
	; ptr 0x0215C120
	ldr      ip, [pc, #0x58]          ; 020035B8 58c09fe5
	ldr      lr, [r2]                 ; 020035BC 00e092e5
	mov      r5, r0                   ; 020035C0 0050a0e1
	mov      r3, r1                   ; 020035C4 0130a0e1
	cmn      lr, #1                   ; 020035C8 01007ee3
	ldr      r4, [ip, #0x10]          ; 020035CC 10409ce5
	beq      .loc_02003600            ; 020035D0 0a00000a
	mov      r2, #0                   ; 020035D4 0020a0e3
	str      r2, [sp]                 ; 020035D8 00208de5
	str      r2, [sp, #4]             ; 020035DC 04208de5
	mov      ip, #1                   ; 020035E0 01c0a0e3
	mov      r0, lr                   ; 020035E4 0e00a0e1
	mov      r1, r5                   ; 020035E8 0510a0e1
	add      r2, r4, #0x20000         ; 020035EC 022884e2
	str      ip, [sp, #8]             ; 020035F0 08c08de5
	bl       Irq_02007B54             ; 020035F4 561100eb
	add      sp, sp, #0xc             ; 020035F8 0cd08de2
	pop      {r4, r5, pc}             ; 020035FC 3080bde8
.loc_02003600:
	mov      r2, r3                   ; 02003600 0320a0e1
	add      r1, r4, #0x20000         ; 02003604 021884e2
	bl       Memcpy_02007ED8          ; 02003608 321200eb
	add      sp, sp, #0xc             ; 0200360C 0cd08de2
	pop      {r4, r5, pc}             ; 02003610 3080bde8
	.word    0x021460E4          ; 02003614
	.word    0x0215C120          ; 02003618

