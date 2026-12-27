; cache_mpu/cache_mpu_02027540.s  0x02027540-0x0202CD3C  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


CacheMpu_02027540::
; General logic (not yet identified)
; arm at 0x02027540, 0x30 bytes, class: cache_mpu
; calls: Sub_020274C0, Sub_02008EBC, CacheMpu_020099BC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02027540 38402de9
	mov      r4, r1                   ; 02027544 0140a0e1
	mov      r1, r2                   ; 02027548 0210a0e1
	mov      r5, r0                   ; 0202754C 0050a0e1
	mov      r2, r3                   ; 02027550 0320a0e1
	bl       Sub_020274C0             ; 02027554 d9ffffeb
	mov      r0, r5                   ; 02027558 0500a0e1
	add      r1, r5, r4               ; 0202755C 041085e0
	bl       Sub_02008EBC             ; 02027560 5586ffeb
	mov      r0, r5                   ; 02027564 0500a0e1
	bl       CacheMpu_020099BC        ; 02027568 1389ffeb
	pop      {r3, r4, r5, pc}         ; 0202756C 3880bde8


CacheMpu_02027570::
; General logic (not yet identified)
; arm at 0x02027570, 0x30 bytes, class: cache_mpu
; calls: Sub_020274C0, Sub_02008EDC, CacheMpu_02009A54
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02027570 38402de9
	mov      r4, r1                   ; 02027574 0140a0e1
	mov      r1, r2                   ; 02027578 0210a0e1
	mov      r5, r0                   ; 0202757C 0050a0e1
	mov      r2, r3                   ; 02027580 0320a0e1
	bl       Sub_020274C0             ; 02027584 cdffffeb
	mov      r0, r5                   ; 02027588 0500a0e1
	add      r1, r5, r4               ; 0202758C 041085e0
	bl       Sub_02008EDC             ; 02027590 5186ffeb
	mov      r0, r5                   ; 02027594 0500a0e1
	bl       CacheMpu_02009A54        ; 02027598 2d89ffeb
	pop      {r3, r4, r5, pc}         ; 0202759C 3880bde8


CacheMpu_020275A0::
; General logic (not yet identified)
; arm at 0x020275A0, 0x20 bytes, class: cache_mpu
; calls: Sub_020274C0, CacheMpu_02009A54
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020275A0 10402de9
	mov      r1, r2                   ; 020275A4 0210a0e1
	mov      r4, r0                   ; 020275A8 0040a0e1
	mov      r2, r3                   ; 020275AC 0320a0e1
	bl       Sub_020274C0             ; 020275B0 c2ffffeb
	mov      r0, r4                   ; 020275B4 0400a0e1
	bl       CacheMpu_02009A54        ; 020275B8 2589ffeb
	pop      {r4, pc}                 ; 020275BC 1080bde8


CacheMpu_020275C0::
; General logic (not yet identified)
; arm at 0x020275C0, 0x48 bytes, class: cache_mpu
; calls: Sub_02009CA4, CacheMpu_02009C70, Sub_02008EDC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020275C0 f8402de9
	mov      r5, r2                   ; 020275C4 0250a0e1
	mov      r7, r0                   ; 020275C8 0070a0e1
	mov      r4, r3                   ; 020275CC 0340a0e1
	mov      r6, r1                   ; 020275D0 0160a0e1
	mov      r0, r5                   ; 020275D4 0500a0e1
	mov      r1, r4                   ; 020275D8 0410a0e1
	bl       Sub_02009CA4             ; 020275DC b089ffeb
	cmp      r7, r0                   ; 020275E0 000057e1
	bne      .loc_020275F8            ; 020275E4 0300001a
	mov      r0, r5                   ; 020275E8 0500a0e1
	mov      r1, r4                   ; 020275EC 0410a0e1
	mov      r2, #0                   ; 020275F0 0020a0e3
	bl       CacheMpu_02009C70        ; 020275F4 9d89ffeb
.loc_020275F8:
	mov      r0, r7                   ; 020275F8 0700a0e1
	add      r1, r7, r6               ; 020275FC 061087e0
	bl       Sub_02008EDC             ; 02027600 3586ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02027604 f880bde8


Sub_02027608::
; General logic (not yet identified)
; arm at 0x02027608, 0xC8 bytes
; calls: Sub_02009CA4, Thunk_02009C68, Sub_02026D30, Sub_02026ABC, CacheMpu_02006138, CacheMpu_02009C70
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02027608 f8432de9
	mov      r8, r0                   ; 0202760C 0080a0e1
	mov      r7, r1                   ; 02027610 0170a0e1
	mov      r6, r2                   ; 02027614 0260a0e1
	mov      r5, r3                   ; 02027618 0350a0e1
	bl       Sub_02009CA4             ; 0202761C a089ffeb
	cmp      r0, #0                   ; 02027620 000050e3
	movne    r0, #1                   ; 02027624 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02027628 f883bd18
	mov      r0, r8                   ; 0202762C 0800a0e1
	bl       Thunk_02009C68           ; 02027630 8c89ffeb
	ldr      r1, [r8, #0x38]          ; 02027634 381098e5
	sub      r0, r0, #1               ; 02027638 010040e2
	add      r1, r1, r7               ; 0202763C 071081e0
	add      r1, r8, r1, lsl #2       ; 02027640 011188e0
	cmp      r7, r0                   ; 02027644 000057e1
	ldrlo    r0, [r1, #0x40]          ; 02027648 40009135
	ldr      r4, [r1, #0x3c]          ; 0202764C 3c4091e5
	ldrhs    r0, [r8, #8]             ; 02027650 08009825
	cmp      r5, #0                   ; 02027654 000055e3
	sub      sb, r0, r4               ; 02027658 049040e0
	moveq    r0, #0                   ; 0202765C 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02027660 f883bd08
	; func pointer
	ldr      r2, [pc, #0x60]          ; 02027664 60209fe5
	mov      r0, r5                   ; 02027668 0500a0e1
	mov      r3, r8                   ; 0202766C 0830a0e1
	add      r1, sb, #0x20            ; 02027670 201089e2
	str      r7, [sp]                 ; 02027674 00708de5
	bl       Sub_02026D30             ; 02027678 acfdffeb
	movs     r5, r0                   ; 0202767C 0050b0e1
	moveq    r0, #0                   ; 02027680 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02027684 f883bd08
	mov      r0, r6                   ; 02027688 0600a0e1
	mov      r1, r5                   ; 0202768C 0510a0e1
	mov      r2, sb                   ; 02027690 0920a0e1
	mov      r3, r4                   ; 02027694 0430a0e1
	bl       Sub_02026ABC             ; 02027698 07fdffeb
	cmp      sb, r0                   ; 0202769C 000059e1
	movne    r0, #0                   ; 020276A0 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020276A4 f883bd18
	mov      r0, r5                   ; 020276A8 0500a0e1
	mov      r1, sb                   ; 020276AC 0910a0e1
	bl       CacheMpu_02006138        ; 020276B0 a07affeb
	mov      r0, r8                   ; 020276B4 0800a0e1
	mov      r1, r7                   ; 020276B8 0710a0e1
	mov      r2, r5                   ; 020276BC 0520a0e1
	bl       CacheMpu_02009C70        ; 020276C0 6a89ffeb
	mov      r0, #1                   ; 020276C4 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020276C8 f883bde8
	; func pointer -> CacheMpu_020275C0
	.word    0x020275C0          ; 020276CC


Sub_020276D0::
; Contains a loop
; arm at 0x020276D0, 0xC0 bytes
; calls: Sub_02009A9C, Sub_02009ABC, Sub_02027608
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020276D0 f8472de9
	sub      sp, sp, #0x1c            ; 020276D4 1cd04de2
	mov      r8, r0                   ; 020276D8 0080a0e1
	add      r0, sp, #0               ; 020276DC 00008de2
	mov      r7, r1                   ; 020276E0 0170a0e1
	mov      r6, r2                   ; 020276E4 0260a0e1
	mov      r5, r3                   ; 020276E8 0350a0e1
	ldr      r4, [sp, #0x40]          ; 020276EC 40409de5
	bl       Sub_02009A9C             ; 020276F0 e988ffeb
	ldr      r1, [sp]                 ; 020276F4 00109de5
	ldr      r0, [sp, #4]             ; 020276F8 04009de5
	str      r1, [sp, #8]             ; 020276FC 08108de5
	str      r0, [sp, #0xc]           ; 02027700 0c008de5
	cmp      r7, #0                   ; 02027704 000057e3
	add      r2, sp, #8               ; 02027708 08208de2
	addeq    sp, sp, #0x1c            ; 0202770C 1cd08d02
	moveq    r0, #0                   ; 02027710 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02027714 f887bd08
	add      r1, sp, #0x10            ; 02027718 10108de2
	mov      r0, r7                   ; 0202771C 0700a0e1
	bl       Sub_02009ABC             ; 02027720 e588ffeb
	cmp      r0, #0                   ; 02027724 000050e3
	beq      .loc_02027784            ; 02027728 1500000a
	add      sl, sp, #0x10            ; 0202772C 10a08de2
	add      sb, sp, #8               ; 02027730 08908de2
.loc_02027734:
	ldrb     r0, [sp, #0x10]          ; 02027734 1000dde5
	cmp      r0, #1                   ; 02027738 010050e3
	ldrheq   r0, [sp, #0x14]          ; 0202773C b401dd01
	cmpeq    r6, r0                   ; 02027740 00005601
	bne      .loc_0202776C            ; 02027744 0800001a
	ldrh     r1, [sp, #0x12]          ; 02027748 b211dde1
	mov      r0, r8                   ; 0202774C 0800a0e1
	mov      r2, r5                   ; 02027750 0520a0e1
	mov      r3, r4                   ; 02027754 0430a0e1
	bl       Sub_02027608             ; 02027758 aaffffeb
	cmp      r0, #0                   ; 0202775C 000050e3
	addeq    sp, sp, #0x1c            ; 02027760 1cd08d02
	moveq    r0, #0                   ; 02027764 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02027768 f887bd08
.loc_0202776C:
	mov      r0, r7                   ; 0202776C 0700a0e1
	mov      r1, sl                   ; 02027770 0a10a0e1
	mov      r2, sb                   ; 02027774 0920a0e1
	bl       Sub_02009ABC             ; 02027778 cf88ffeb
	cmp      r0, #0                   ; 0202777C 000050e3
	bne      .loc_02027734            ; 02027780 ebffff1a
.loc_02027784:
	mov      r0, #1                   ; 02027784 0100a0e3
	add      sp, sp, #0x1c            ; 02027788 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0202778C f887bde8


Sub_02027790::
; Contains a loop
; arm at 0x02027790, 0x9C bytes
; calls: Thunk_02026890, Sub_02026A30, Sub_0202585C, Sub_0202587C, Sub_02025894
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02027790 f0412de9
	mov      r4, r0                   ; 02027794 0040a0e1
	bl       Thunk_02026890           ; 02027798 3cfcffeb
	mov      r6, #0                   ; 0202779C 0060a0e3
	mov      r5, r6                   ; 020277A0 0650a0e1
.loc_020277A4:
	mov      r0, r6                   ; 020277A4 0600a0e1
	bl       Sub_02026A30             ; 020277A8 a0fcffeb
	movs     r7, r0                   ; 020277AC 0070b0e1
	beq      .loc_02027818            ; 020277B0 1800000a
	ldrb     r1, [r7]                 ; 020277B4 0010d7e5
	mov      r0, r6                   ; 020277B8 0600a0e1
	bl       Sub_0202585C             ; 020277BC 26f8ffeb
	ldrh     r1, [r7, #2]             ; 020277C0 b210d7e1
	mov      r0, r6                   ; 020277C4 0600a0e1
	bl       Sub_0202587C             ; 020277C8 2bf8ffeb
	ldr      r0, [r7, #4]             ; 020277CC 040097e5
	cmp      r0, #0                   ; 020277D0 000050e3
	cmpne    r4, #0                   ; 020277D4 00005413
	beq      .loc_02027818            ; 020277D8 0e00000a
	ldrb     r0, [r7]                 ; 020277DC 0000d7e5
	mov      r8, r5                   ; 020277E0 0580a0e1
	cmp      r0, #0                   ; 020277E4 000050e3
	ble      .loc_02027818            ; 020277E8 0a0000da
.loc_020277EC:
	ldr      r2, [r7, #4]             ; 020277EC 042097e5
	mov      r0, r6                   ; 020277F0 0600a0e1
	mov      r1, r4                   ; 020277F4 0410a0e1
	bl       Sub_02025894             ; 020277F8 25f8ffeb
	cmp      r0, #0                   ; 020277FC 000050e3
	moveq    r0, #0                   ; 02027800 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02027804 f081bd08
	ldrb     r0, [r7]                 ; 02027808 0000d7e5
	add      r8, r8, #1               ; 0202780C 018088e2
	cmp      r8, r0                   ; 02027810 000058e1
	blt      .loc_020277EC            ; 02027814 f4ffffba
.loc_02027818:
	add      r6, r6, #1               ; 02027818 016086e2
	cmp      r6, #0x20                ; 0202781C 200056e3
	blt      .loc_020277A4            ; 02027820 dfffffba
	mov      r0, #1                   ; 02027824 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02027828 f081bde8


Sub_0202782C::
; General logic (not yet identified)
; arm at 0x0202782C, 0x48 bytes
; calls: Sub_020268A0, Sub_020278F4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202782C 38402de9
	sub      sp, sp, #8               ; 02027830 08d04de2
	mov      r4, r1                   ; 02027834 0140a0e1
	mov      r5, r0                   ; 02027838 0050a0e1
	mov      r0, r4                   ; 0202783C 0400a0e1
	bl       Sub_020268A0             ; 02027840 16fcffeb
	cmp      r0, #0                   ; 02027844 000050e3
	addeq    sp, sp, #8               ; 02027848 08d08d02
	moveq    r0, #0                   ; 0202784C 0000a003
	popeq    {r3, r4, r5, pc}         ; 02027850 3880bd08
	stm      sp, {r0, r4}             ; 02027854 11008de8
	ldrb     r1, [r0, #9]             ; 02027858 0910d0e5
	ldrh     r2, [r0, #4]             ; 0202785C b420d0e1
	ldrb     r3, [r0, #8]             ; 02027860 0830d0e5
	mov      r0, r5                   ; 02027864 0500a0e1
	bl       Sub_020278F4             ; 02027868 210000eb
	add      sp, sp, #8               ; 0202786C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02027870 3880bde8


Sub_02027874::
; General logic (not yet identified)
; arm at 0x02027874, 0x80 bytes
; calls: Sub_02026904, Sub_02026B84, Sub_02027DB0, Sub_020279F0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02027874 f8402de9
	sub      sp, sp, #0x10            ; 02027878 10d04de2
	mov      r6, r1                   ; 0202787C 0160a0e1
	mov      r7, r0                   ; 02027880 0070a0e1
	mov      r0, r6                   ; 02027884 0600a0e1
	mov      r5, r2                   ; 02027888 0250a0e1
	bl       Sub_02026904             ; 0202788C 1cfcffeb
	cmp      r0, #0                   ; 02027890 000050e3
	addeq    sp, sp, #0x10            ; 02027894 10d08d02
	moveq    r0, #0                   ; 02027898 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0202789C f880bd08
	ldr      r0, [r0]                 ; 020278A0 000090e5
	bl       Sub_02026B84             ; 020278A4 b6fcffeb
	movs     r4, r0                   ; 020278A8 0040b0e1
	addeq    sp, sp, #0x10            ; 020278AC 10d08d02
	moveq    r0, #0                   ; 020278B0 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020278B4 f880bd08
	mov      r1, r5                   ; 020278B8 0510a0e1
	bl       Sub_02027DB0             ; 020278BC 3b0100eb
	cmp      r0, #0                   ; 020278C0 000050e3
	addeq    sp, sp, #0x10            ; 020278C4 10d08d02
	moveq    r0, #0                   ; 020278C8 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020278CC f880bd08
	stm      sp, {r0, r4, r6}         ; 020278D0 51008de8
	str      r5, [sp, #0xc]           ; 020278D4 0c508de5
	ldrb     r1, [r0, #9]             ; 020278D8 0910d0e5
	ldrh     r2, [r0, #4]             ; 020278DC b420d0e1
	ldrb     r3, [r0, #8]             ; 020278E0 0830d0e5
	mov      r0, r7                   ; 020278E4 0700a0e1
	bl       Sub_020279F0             ; 020278E8 400000eb
	add      sp, sp, #0x10            ; 020278EC 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020278F0 f880bde8


Sub_020278F4::
; General logic (not yet identified)
; arm at 0x020278F4, 0xFC bytes
; calls: Sub_02025CAC, Sub_02025E14, CacheMpu_02027008, Thunk_02025D44, CacheMpu_02026F84, Sub_02025D50, Sub_020259C8, Sub_020259DC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020278F4 f8412de9
	sub      sp, sp, #0xc             ; 020278F8 0cd04de2
	mov      r8, r2                   ; 020278FC 0280a0e1
	mov      r2, r3                   ; 02027900 0320a0e1
	ldr      r5, [sp, #0x28]          ; 02027904 28509de5
	mov      r6, r0                   ; 02027908 0060a0e1
	mov      r7, r1                   ; 0202790C 0170a0e1
	bl       Sub_02025CAC             ; 02027910 e5f8ffeb
	movs     r4, r0                   ; 02027914 0040b0e1
	addeq    sp, sp, #0xc             ; 02027918 0cd08d02
	moveq    r0, #0                   ; 0202791C 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02027920 f881bd08
	mov      r0, r7                   ; 02027924 0700a0e1
	mov      r1, r4                   ; 02027928 0410a0e1
	bl       Sub_02025E14             ; 0202792C 38f9ffeb
	mov      r7, r0                   ; 02027930 0070a0e1
	add      ip, sp, #4               ; 02027934 04c08de2
	mov      r0, r8                   ; 02027938 0800a0e1
	mov      r2, r7                   ; 0202793C 0720a0e1
	mov      r1, #6                   ; 02027940 0610a0e3
	mov      r3, #0                   ; 02027944 0030a0e3
	str      ip, [sp]                 ; 02027948 00c08de5
	bl       CacheMpu_02027008        ; 0202794C adfdffeb
	cmp      r0, #0                   ; 02027950 000050e3
	beq      .loc_0202796C            ; 02027954 0400000a
	mov      r0, r4                   ; 02027958 0400a0e1
	bl       Thunk_02025D44           ; 0202795C f8f8ffeb
	add      sp, sp, #0xc             ; 02027960 0cd08de2
	mov      r0, #0                   ; 02027964 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02027968 f881bde8
.loc_0202796C:
	ldr      r0, [sp, #0x2c]          ; 0202796C 2c009de5
	add      ip, sp, #8               ; 02027970 08c08de2
	mov      r2, r7                   ; 02027974 0720a0e1
	mov      r1, #1                   ; 02027978 0110a0e3
	mov      r3, #0                   ; 0202797C 0030a0e3
	str      ip, [sp]                 ; 02027980 00c08de5
	bl       CacheMpu_02026F84        ; 02027984 7efdffeb
	cmp      r0, #0                   ; 02027988 000050e3
	beq      .loc_020279A4            ; 0202798C 0400000a
	mov      r0, r4                   ; 02027990 0400a0e1
	bl       Thunk_02025D44           ; 02027994 eaf8ffeb
	add      sp, sp, #0xc             ; 02027998 0cd08de2
	mov      r0, #0                   ; 0202799C 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020279A0 f881bde8
.loc_020279A4:
	ldr      r2, [sp, #8]             ; 020279A4 08209de5
	ldr      r3, [sp, #4]             ; 020279A8 04309de5
	ldr      r1, [r2, #0x18]          ; 020279AC 181092e5
	mov      r0, r4                   ; 020279B0 0400a0e1
	add      r1, r2, r1               ; 020279B4 011082e0
	mov      r2, #0                   ; 020279B8 0020a0e3
	bl       Sub_02025D50             ; 020279BC e3f8ffeb
	ldrb     r1, [r5, #6]             ; 020279C0 0610d5e5
	mov      r0, r6                   ; 020279C4 0600a0e1
	bl       Sub_020259C8             ; 020279C8 fef7ffeb
	ldrb     r1, [r5, #7]             ; 020279CC 0710d5e5
	mov      r0, r6                   ; 020279D0 0600a0e1
	bl       Sub_020259DC             ; 020279D4 00f8ffeb
	ldr      r1, [sp, #0x2c]          ; 020279D8 2c109de5
	mov      r0, r6                   ; 020279DC 0600a0e1
	bl       Sub_02025A1C             ; 020279E0 0df8ffeb
	mov      r0, #1                   ; 020279E4 0100a0e3
	add      sp, sp, #0xc             ; 020279E8 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020279EC f881bde8


Sub_020279F0::
; General logic (not yet identified)
; arm at 0x020279F0, 0xC4 bytes
; calls: Sub_02025CAC, Sub_02025E14, CacheMpu_02027008, Thunk_02025D44, Sub_02025D50, Sub_020259C8, Sub_020259DC, Sub_02025A40
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020279F0 f0412de9
	sub      sp, sp, #8               ; 020279F4 08d04de2
	mov      r7, r2                   ; 020279F8 0270a0e1
	mov      r2, r3                   ; 020279FC 0320a0e1
	ldr      r6, [sp, #0x20]          ; 02027A00 20609de5
	mov      r4, r0                   ; 02027A04 0040a0e1
	mov      r8, r1                   ; 02027A08 0180a0e1
	bl       Sub_02025CAC             ; 02027A0C a6f8ffeb
	movs     r5, r0                   ; 02027A10 0050b0e1
	addeq    sp, sp, #8               ; 02027A14 08d08d02
	moveq    r0, #0                   ; 02027A18 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02027A1C f081bd08
	mov      r0, r8                   ; 02027A20 0800a0e1
	mov      r1, r5                   ; 02027A24 0510a0e1
	bl       Sub_02025E14             ; 02027A28 f9f8ffeb
	add      ip, sp, #4               ; 02027A2C 04c08de2
	mov      r2, r0                   ; 02027A30 0020a0e1
	mov      r0, r7                   ; 02027A34 0700a0e1
	mov      r1, #6                   ; 02027A38 0610a0e3
	mov      r3, #0                   ; 02027A3C 0030a0e3
	str      ip, [sp]                 ; 02027A40 00c08de5
	bl       CacheMpu_02027008        ; 02027A44 6ffdffeb
	cmp      r0, #0                   ; 02027A48 000050e3
	beq      .loc_02027A64            ; 02027A4C 0400000a
	mov      r0, r5                   ; 02027A50 0500a0e1
	bl       Thunk_02025D44           ; 02027A54 baf8ffeb
	add      sp, sp, #8               ; 02027A58 08d08de2
	mov      r0, #0                   ; 02027A5C 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02027A60 f081bde8
.loc_02027A64:
	ldr      ip, [sp, #0x24]          ; 02027A64 24c09de5
	ldr      r2, [r6]                 ; 02027A68 002096e5
	ldr      r1, [ip, #0x18]          ; 02027A6C 18109ce5
	ldr      r3, [sp, #4]             ; 02027A70 04309de5
	mov      r0, r5                   ; 02027A74 0500a0e1
	add      r1, ip, r1               ; 02027A78 01108ce0
	bl       Sub_02025D50             ; 02027A7C b3f8ffeb
	ldrb     r1, [r6, #6]             ; 02027A80 0610d6e5
	mov      r0, r4                   ; 02027A84 0400a0e1
	bl       Sub_020259C8             ; 02027A88 cef7ffeb
	ldrb     r1, [r6, #7]             ; 02027A8C 0710d6e5
	mov      r0, r4                   ; 02027A90 0400a0e1
	bl       Sub_020259DC             ; 02027A94 d0f7ffeb
	ldr      r1, [sp, #0x28]          ; 02027A98 28109de5
	ldr      r2, [sp, #0x2c]          ; 02027A9C 2c209de5
	mov      r0, r4                   ; 02027AA0 0400a0e1
	bl       Sub_02025A40             ; 02027AA4 e5f7ffeb
	mov      r0, #1                   ; 02027AA8 0100a0e3
	add      sp, sp, #8               ; 02027AAC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02027AB0 f081bde8


Sub_02027AB4::
; Contains a loop
; arm at 0x02027AB4, 0x110 bytes
; calls: Sub_02027BF0, Sub_02026150, Sub_02027E64, Sub_02027E30, Sub_020261C0, Sub_02027E7C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02027AB4 f8402de9
	ldr      r7, [pc, #0xfc]          ; 02027AB8 fc709fe5
	; ptr 0x0211B754
	ldr      r4, [pc, #0xfc]          ; 02027ABC fc409fe5
	mov      r5, #0                   ; 02027AC0 0050a0e3
.loc_02027AC4:
	ldr      r1, [r7, #0x118]         ; 02027AC4 181197e5
	lsl      r0, r1, #0x1f            ; 02027AC8 810fa0e1
	asrs     r0, r0, #0x1f            ; 02027ACC c00fb0e1
	beq      .loc_02027BA8            ; 02027AD0 3400000a
	ldr      r0, [r7, #0x11c]         ; 02027AD4 1c0197e5
	cmp      r0, #0                   ; 02027AD8 000050e3
	bne      .loc_02027AEC            ; 02027ADC 0200001a
	mov      r0, r7                   ; 02027AE0 0700a0e1
	bl       Sub_02027BF0             ; 02027AE4 410000eb
	b        .loc_02027BA8            ; 02027AE8 2e0000ea
.loc_02027AEC:
	lsl      r0, r1, #0x1d            ; 02027AEC 810ea0e1
	asrs     r0, r0, #0x1f            ; 02027AF0 c00fb0e1
	ldrne    r0, [r7, #0x120]         ; 02027AF4 20019715
	cmpne    r0, #0                   ; 02027AF8 00005013
	beq      .loc_02027B18            ; 02027AFC 0500000a
	mov      r0, r7                   ; 02027B00 0700a0e1
	bl       Sub_02026150             ; 02027B04 91f9ffeb
	ldr      r0, [r7, #0x118]         ; 02027B08 180197e5
	orr      r0, r0, #2               ; 02027B0C 020080e3
	bic      r0, r0, #4               ; 02027B10 0400c0e3
	str      r0, [r7, #0x118]         ; 02027B14 180187e5
.loc_02027B18:
	ldr      r0, [r7, #0x118]         ; 02027B18 180197e5
	lsl      r0, r0, #0x1e            ; 02027B1C 000fa0e1
	asrs     r0, r0, #0x1f            ; 02027B20 c00fb0e1
	beq      .loc_02027BA8            ; 02027B24 1f00000a
	add      r0, r7, #0xf0            ; 02027B28 f00087e2
	bl       Sub_02027E64             ; 02027B2C cc0000eb
	ldr      r1, [r7, #0x15c]         ; 02027B30 5c1197e5
	add      r0, r7, #0xf0            ; 02027B34 f00087e2
	lsl      r1, r1, #1               ; 02027B38 8110a0e1
	ldrsh    r6, [r4, r1]             ; 02027B3C f16094e1
	bl       Sub_02027E30             ; 02027B40 ba0000eb
	asr      r0, r0, #8               ; 02027B44 4004a0e1
	ldr      r1, [r7, #0x160]         ; 02027B48 601197e5
	lsl      r0, r0, #1               ; 02027B4C 8000a0e1
	lsl      r2, r1, #1               ; 02027B50 8120a0e1
	ldrsh    r1, [r4, r0]             ; 02027B54 f01094e1
	ldrsh    r2, [r4, r2]             ; 02027B58 f22094e1
	ldr      r0, [r7, #0x164]         ; 02027B5C 640197e5
	add      r1, r1, r6               ; 02027B60 061081e0
	add      r6, r2, r1               ; 02027B64 016082e0
	cmp      r6, r0                   ; 02027B68 000056e1
	beq      .loc_02027B80            ; 02027B6C 0300000a
	mov      r0, r7                   ; 02027B70 0700a0e1
	mov      r1, r6                   ; 02027B74 0610a0e1
	bl       Sub_020261C0             ; 02027B78 90f9ffeb
	str      r6, [r7, #0x164]         ; 02027B7C 646187e5
.loc_02027B80:
	ldr      r0, [r7, #0x118]         ; 02027B80 180197e5
	lsl      r0, r0, #0x1c            ; 02027B84 000ea0e1
	asrs     r0, r0, #0x1f            ; 02027B88 c00fb0e1
	beq      .loc_02027BA8            ; 02027B8C 0500000a
	add      r0, r7, #0xf0            ; 02027B90 f00087e2
	bl       Sub_02027E7C             ; 02027B94 b80000eb
	cmp      r0, #0                   ; 02027B98 000050e3
	beq      .loc_02027BA8            ; 02027B9C 0100000a
	mov      r0, r7                   ; 02027BA0 0700a0e1
	bl       Sub_02027BF0             ; 02027BA4 110000eb
.loc_02027BA8:
	add      r5, r5, #1               ; 02027BA8 015085e2
	cmp      r5, #4                   ; 02027BAC 040055e3
	add      r7, r7, #0x17c           ; 02027BB0 5f7f87e2
	blt      .loc_02027AC4            ; 02027BB4 c2ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 02027BB8 f880bde8
	.word    0x02160AF0          ; 02027BBC
	.word    0x0211B754          ; 02027BC0


Sub_02027BC4::
; Leaf function (calls nothing)
; arm at 0x02027BC4, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #0x154]         ; 02027BC4 542190e5
	cmp      r2, #0                   ; 02027BC8 000052e3
	movne    r1, #0                   ; 02027BCC 0010a013
	strne    r1, [r2]                 ; 02027BD0 00108215
	strne    r1, [r0, #0x154]         ; 02027BD4 54118015
	ldr      r1, [r0, #0x118]         ; 02027BD8 181190e5
	bic      r2, r1, #1               ; 02027BDC 0120c1e3
	bic      r1, r2, #4               ; 02027BE0 0410c2e3
	bic      r1, r1, #2               ; 02027BE4 0210c1e3
	str      r1, [r0, #0x118]         ; 02027BE8 181180e5
	bx       lr                       ; 02027BEC 1eff2fe1


Sub_02027BF0::
; General logic (not yet identified)
; arm at 0x02027BF0, 0x98 bytes
; calls: Sub_02005E8C, Sub_020261A4, Sub_02027C88, Thunk_02005EDC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02027BF0 10402de9
	mov      r4, r0                   ; 02027BF4 0040a0e1
	ldr      r0, [pc, #0x80]          ; 02027BF8 80009fe5
	bl       Sub_02005E8C             ; 02027BFC a278ffeb
	ldr      r0, [pc, #0x7c]          ; 02027C00 7c009fe5
	ldr      r0, [r0, #4]             ; 02027C04 040090e5
	cmp      r0, #0                   ; 02027C08 000050e3
	beq      .loc_02027C1C            ; 02027C0C 0200000a
	add      r0, r0, #0xc8            ; 02027C10 c80080e2
	add      r0, r0, #0x1000          ; 02027C14 010a80e2
	bl       Sub_02005E8C             ; 02027C18 9b78ffeb
.loc_02027C1C:
	ldr      r0, [r4, #0x118]         ; 02027C1C 180194e5
	lsl      r0, r0, #0x1e            ; 02027C20 000fa0e1
	asrs     r0, r0, #0x1f            ; 02027C24 c00fb0e1
	beq      .loc_02027C34            ; 02027C28 0100000a
	mov      r0, r4                   ; 02027C2C 0400a0e1
	bl       Sub_020261A4             ; 02027C30 5bf9ffeb
.loc_02027C34:
	ldr      r0, [r4, #0x118]         ; 02027C34 180194e5
	lsl      r0, r0, #0x1f            ; 02027C38 800fa0e1
	asrs     r0, r0, #0x1f            ; 02027C3C c00fb0e1
	beq      .loc_02027C50            ; 02027C40 0200000a
	ldr      r1, [r4, #0x178]         ; 02027C44 781194e5
	mov      r0, r4                   ; 02027C48 0400a0e1
	blx      r1                       ; 02027C4C 31ff2fe1
.loc_02027C50:
	mov      r0, r4                   ; 02027C50 0400a0e1
	bl       Sub_02027C88             ; 02027C54 0b0000eb
	ldr      r0, [pc, #0x20]          ; 02027C58 20009fe5
	bl       Thunk_02005EDC           ; 02027C5C 9e78ffeb
	ldr      r0, [pc, #0x1c]          ; 02027C60 1c009fe5
	ldr      r0, [r0, #4]             ; 02027C64 040090e5
	cmp      r0, #0                   ; 02027C68 000050e3
	popeq    {r4, pc}                 ; 02027C6C 1080bd08
	add      r0, r0, #0xc8            ; 02027C70 c80080e2
	add      r0, r0, #0x1000          ; 02027C74 010a80e2
	bl       Thunk_02005EDC           ; 02027C78 9778ffeb
	pop      {r4, pc}                 ; 02027C7C 1080bde8
	.word    0x021621A8          ; 02027C80
	.word    0x02160AC0          ; 02027C84


Sub_02027C88::
; General logic (not yet identified)
; arm at 0x02027C88, 0x68 bytes
; calls: Sub_02027CF0, Sub_02027D14, Sub_02027BC4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02027C88 10402de9
	mov      r4, r0                   ; 02027C8C 0040a0e1
	ldr      r1, [r4, #0x118]         ; 02027C90 181194e5
	lsl      r1, r1, #0x1f            ; 02027C94 811fa0e1
	asrs     r1, r1, #0x1f            ; 02027C98 c11fb0e1
	popeq    {r4, pc}                 ; 02027C9C 1080bd08
	bl       Sub_02027CF0             ; 02027CA0 120000eb
	ldr      r1, [r4, #0x170]         ; 02027CA4 701194e5
	mov      r0, r4                   ; 02027CA8 0400a0e1
	blx      r1                       ; 02027CAC 31ff2fe1
	ldr      r0, [pc, #0x30]          ; 02027CB0 30009fe5
	mov      r1, r4                   ; 02027CB4 0410a0e1
	bl       Sub_02027D14             ; 02027CB8 150000eb
	ldr      r0, [pc, #0x28]          ; 02027CBC 28009fe5
	ldr      r0, [r0, #4]             ; 02027CC0 040090e5
	cmp      r0, #0                   ; 02027CC4 000050e3
	beq      .loc_02027CDC            ; 02027CC8 0300000a
	add      r0, r0, #0xe0            ; 02027CCC e00080e2
	mov      r1, r4                   ; 02027CD0 0410a0e1
	add      r0, r0, #0x1000          ; 02027CD4 010a80e2
	bl       Sub_02027D14             ; 02027CD8 0d0000eb
.loc_02027CDC:
	mov      r0, r4                   ; 02027CDC 0400a0e1
	bl       Sub_02027BC4             ; 02027CE0 b7ffffeb
	pop      {r4, pc}                 ; 02027CE4 1080bde8
	.word    0x021621C0          ; 02027CE8
	.word    0x02160AC0          ; 02027CEC


Sub_02027CF0::
; General logic (not yet identified)
; arm at 0x02027CF0, 0x24 bytes
; calls: Sub_02026128
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02027CF0 08402de9
	ldr      r1, [r0, #0x128]         ; 02027CF4 281190e5
	cmp      r1, #0                   ; 02027CF8 000051e3
	popeq    {r3, pc}                 ; 02027CFC 0880bd08
	subs     r1, r1, #1               ; 02027D00 011051e2
	str      r1, [r0, #0x128]         ; 02027D04 281180e5
	popne    {r3, pc}                 ; 02027D08 0880bd18
	bl       Sub_02026128             ; 02027D0C 05f9ffeb
	pop      {r3, pc}                 ; 02027D10 0880bde8


Sub_02027D14::
; Contains a loop
; arm at 0x02027D14, 0x70 bytes
; calls: OsDisableIrq, Sub_02028040, Sub_02027FE0, Sub_02027D84, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02027D14 f0412de9
	mov      r8, r0                   ; 02027D18 0080a0e1
	mov      r7, r1                   ; 02027D1C 0170a0e1
	bl       OsDisableIrq             ; 02027D20 737dffeb
	mov      r4, r0                   ; 02027D24 0040a0e1
	mov      r0, r8                   ; 02027D28 0800a0e1
	mov      r1, #0                   ; 02027D2C 0010a0e3
	bl       Sub_02028040             ; 02027D30 c20000eb
	movs     r5, r0                   ; 02027D34 0050b0e1
	beq      .loc_02027D78            ; 02027D38 0e00000a
.loc_02027D3C:
	mov      r0, r8                   ; 02027D3C 0800a0e1
	mov      r1, r5                   ; 02027D40 0510a0e1
	bl       Sub_02028040             ; 02027D44 bd0000eb
	ldr      r1, [r5, #8]             ; 02027D48 081095e5
	mov      r6, r0                   ; 02027D4C 0060a0e1
	cmp      r1, r7                   ; 02027D50 070051e1
	bne      .loc_02027D6C            ; 02027D54 0400001a
	mov      r0, r8                   ; 02027D58 0800a0e1
	mov      r1, r5                   ; 02027D5C 0510a0e1
	bl       Sub_02027FE0             ; 02027D60 9e0000eb
	mov      r0, r5                   ; 02027D64 0500a0e1
	bl       Sub_02027D84             ; 02027D68 050000eb
.loc_02027D6C:
	mov      r5, r6                   ; 02027D6C 0650a0e1
	cmp      r6, #0                   ; 02027D70 000056e3
	bne      .loc_02027D3C            ; 02027D74 f0ffff1a
.loc_02027D78:
	mov      r0, r4                   ; 02027D78 0400a0e1
	bl       OsRestoreIrq             ; 02027D7C 617dffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02027D80 f081bde8


Sub_02027D84::
; General logic (not yet identified)
; arm at 0x02027D84, 0x2C bytes
; calls: OsDisableIrq, Sub_02027ED8, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02027D84 38402de9
	mov      r5, r0                   ; 02027D88 0050a0e1
	bl       OsDisableIrq             ; 02027D8C 587dffeb
	mov      r4, r0                   ; 02027D90 0040a0e1
	ldr      r0, [pc, #0x10]          ; 02027D94 10009fe5
	mov      r1, r5                   ; 02027D98 0510a0e1
	bl       Sub_02027ED8             ; 02027D9C 4d0000eb
	mov      r0, r4                   ; 02027DA0 0400a0e1
	bl       OsRestoreIrq             ; 02027DA4 577dffeb
	pop      {r3, r4, r5, pc}         ; 02027DA8 3880bde8
	.word    0x02160ACC          ; 02027DAC


Sub_02027DB0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02027DB0, 0x40 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 02027DB0 000051e3
	movlt    r0, #0                   ; 02027DB4 0000a0b3
	bxlt     lr                       ; 02027DB8 1eff2fb1
	ldr      r2, [r0, #0x1c]          ; 02027DBC 1c2090e5
	cmp      r1, r2                   ; 02027DC0 020051e1
	movhs    r0, #0                   ; 02027DC4 0000a023
	bxhs     lr                       ; 02027DC8 1eff2f21
	mov      r2, #0xc                 ; 02027DCC 0c20a0e3
	mul      r3, r1, r2               ; 02027DD0 910203e0
	add      ip, r0, #0x20            ; 02027DD4 20c080e2
	ldr      r1, [ip, r3]             ; 02027DD8 03109ce7
	sub      r0, r2, #0xd             ; 02027DDC 0d0042e2
	cmp      r1, r0                   ; 02027DE0 000051e1
	add      r0, ip, r3               ; 02027DE4 03008ce0
	moveq    r0, #0                   ; 02027DE8 0000a003
	bx       lr                       ; 02027DEC 1eff2fe1


Sub_02027DF0::
; Leaf function (calls nothing)
; arm at 0x02027DF0, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 02027DF0 0010a0e3
	str      r1, [r0, #4]             ; 02027DF4 041080e5
	str      r1, [r0]                 ; 02027DF8 001080e5
	str      r1, [r0, #0xc]           ; 02027DFC 0c1080e5
	str      r1, [r0, #8]             ; 02027E00 081080e5
	bx       lr                       ; 02027E04 1eff2fe1


Sub_02027E08::
; General logic (not yet identified)
; arm at 0x02027E08, 0x28 bytes
; calls: Sub_02027E30
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02027E08 70402de9
	mov      r6, r0                   ; 02027E0C 0060a0e1
	mov      r5, r1                   ; 02027E10 0150a0e1
	mov      r4, r2                   ; 02027E14 0240a0e1
	bl       Sub_02027E30             ; 02027E18 040000eb
	stm      r6, {r0, r5}             ; 02027E1C 210086e8
	str      r4, [r6, #0xc]           ; 02027E20 0c4086e5
	mov      r0, #0                   ; 02027E24 0000a0e3
	str      r0, [r6, #8]             ; 02027E28 080086e5
	pop      {r4, r5, r6, pc}         ; 02027E2C 7080bde8


Sub_02027E30::
; Uses multiply instructions
; arm at 0x02027E30, 0x34 bytes
; calls: MathSdivSoft
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02027E30 10402de9
	ldr      r1, [r0, #0xc]           ; 02027E34 0c1090e5
	ldr      r2, [r0, #8]             ; 02027E38 082090e5
	cmp      r2, r1                   ; 02027E3C 010052e1
	ldrge    r0, [r0, #4]             ; 02027E40 040090a5
	popge    {r4, pc}                 ; 02027E44 1080bda8
	ldr      r4, [r0]                 ; 02027E48 004090e5
	ldr      r0, [r0, #4]             ; 02027E4C 040090e5
	sub      r0, r0, r4               ; 02027E50 040040e0
	mul      r0, r2, r0               ; 02027E54 920000e0
	bl       MathSdivSoft             ; 02027E58 42f0ffeb
	add      r0, r4, r0               ; 02027E5C 000084e0
	pop      {r4, pc}                 ; 02027E60 1080bde8


Sub_02027E64::
; Leaf function (calls nothing)
; arm at 0x02027E64, 0x18 bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [r0, #8]             ; 02027E64 082090e5
	ldr      r1, [r0, #0xc]           ; 02027E68 0c1090e5
	cmp      r2, r1                   ; 02027E6C 010052e1
	addlt    r1, r2, #1               ; 02027E70 011082b2
	strlt    r1, [r0, #8]             ; 02027E74 081080b5
	bx       lr                       ; 02027E78 1eff2fe1


Sub_02027E7C::
; Leaf function (calls nothing)
; arm at 0x02027E7C, 0x18 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [r0, #8]             ; 02027E7C 081090e5
	ldr      r0, [r0, #0xc]           ; 02027E80 0c0090e5
	cmp      r1, r0                   ; 02027E84 000051e1
	movge    r0, #1                   ; 02027E88 0100a0a3
	movlt    r0, #0                   ; 02027E8C 0000a0b3
	bx       lr                       ; 02027E90 1eff2fe1


Sub_02027E94::
; Leaf function (calls nothing)
; arm at 0x02027E94, 0x18 bytes
; called from 4 known site(s)
	.arm
	mov      r2, #0                   ; 02027E94 0020a0e3
	str      r2, [r0]                 ; 02027E98 002080e5
	str      r2, [r0, #4]             ; 02027E9C 042080e5
	strh     r2, [r0, #8]             ; 02027EA0 b820c0e1
	strh     r1, [r0, #0xa]           ; 02027EA4 ba10c0e1
	bx       lr                       ; 02027EA8 1eff2fe1


Sub_02027EAC::
; Leaf function (calls nothing)
; arm at 0x02027EAC, 0x2C bytes
; called from 2 known site(s)
	.arm
	ldrh     r3, [r0, #0xa]           ; 02027EAC ba30d0e1
	mov      r2, #0                   ; 02027EB0 0020a0e3
	add      ip, r1, r3               ; 02027EB4 03c081e0
	str      r2, [ip, #4]             ; 02027EB8 04208ce5
	str      r2, [r1, r3]             ; 02027EBC 032081e7
	str      r1, [r0]                 ; 02027EC0 001080e5
	str      r1, [r0, #4]             ; 02027EC4 041080e5
	ldrh     r1, [r0, #8]             ; 02027EC8 b810d0e1
	add      r1, r1, #1               ; 02027ECC 011081e2
	strh     r1, [r0, #8]             ; 02027ED0 b810c0e1
	bx       lr                       ; 02027ED4 1eff2fe1


Sub_02027ED8::
; General logic (not yet identified)
; arm at 0x02027ED8, 0x54 bytes
; calls: Sub_02027EAC
; called from 11 known site(s)
	.arm
	push     {r3, lr}                 ; 02027ED8 08402de9
	ldr      r2, [r0]                 ; 02027EDC 002090e5
	cmp      r2, #0                   ; 02027EE0 000052e3
	bne      .loc_02027EF0            ; 02027EE4 0100001a
	bl       Sub_02027EAC             ; 02027EE8 efffffeb
	pop      {r3, pc}                 ; 02027EEC 0880bde8
.loc_02027EF0:
	ldrh     ip, [r0, #0xa]           ; 02027EF0 bac0d0e1
	ldr      r3, [r0, #4]             ; 02027EF4 043090e5
	mov      r2, #0                   ; 02027EF8 0020a0e3
	str      r3, [r1, ip]             ; 02027EFC 0c3081e7
	add      r3, r1, ip               ; 02027F00 0c3081e0
	str      r2, [r3, #4]             ; 02027F04 042083e5
	ldrh     r2, [r0, #0xa]           ; 02027F08 ba20d0e1
	ldr      r3, [r0, #4]             ; 02027F0C 043090e5
	add      r2, r3, r2               ; 02027F10 022083e0
	str      r1, [r2, #4]             ; 02027F14 041082e5
	str      r1, [r0, #4]             ; 02027F18 041080e5
	ldrh     r1, [r0, #8]             ; 02027F1C b810d0e1
	add      r1, r1, #1               ; 02027F20 011081e2
	strh     r1, [r0, #8]             ; 02027F24 b810c0e1
	pop      {r3, pc}                 ; 02027F28 0880bde8


Sub_02027F2C::
; General logic (not yet identified)
; arm at 0x02027F2C, 0x50 bytes
; calls: Sub_02027EAC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02027F2C 08402de9
	ldr      r2, [r0]                 ; 02027F30 002090e5
	cmp      r2, #0                   ; 02027F34 000052e3
	bne      .loc_02027F44            ; 02027F38 0100001a
	bl       Sub_02027EAC             ; 02027F3C daffffeb
	pop      {r3, pc}                 ; 02027F40 0880bde8
.loc_02027F44:
	ldrh     r3, [r0, #0xa]           ; 02027F44 ba30d0e1
	mov      r2, #0                   ; 02027F48 0020a0e3
	str      r2, [r1, r3]             ; 02027F4C 032081e7
	ldr      r2, [r0]                 ; 02027F50 002090e5
	add      r3, r1, r3               ; 02027F54 033081e0
	str      r2, [r3, #4]             ; 02027F58 042083e5
	ldrh     r2, [r0, #0xa]           ; 02027F5C ba20d0e1
	ldr      r3, [r0]                 ; 02027F60 003090e5
	str      r1, [r3, r2]             ; 02027F64 021083e7
	str      r1, [r0]                 ; 02027F68 001080e5
	ldrh     r1, [r0, #8]             ; 02027F6C b810d0e1
	add      r1, r1, #1               ; 02027F70 011081e2
	strh     r1, [r0, #8]             ; 02027F74 b810c0e1
	pop      {r3, pc}                 ; 02027F78 0880bde8


Sub_02027F7C::
; General logic (not yet identified)
; arm at 0x02027F7C, 0x64 bytes
; calls: Sub_02027ED8, Sub_02027F2C
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02027F7C 08402de9
	cmp      r1, #0                   ; 02027F80 000051e3
	bne      .loc_02027F94            ; 02027F84 0200001a
	mov      r1, r2                   ; 02027F88 0210a0e1
	bl       Sub_02027ED8             ; 02027F8C d1ffffeb
	pop      {r3, pc}                 ; 02027F90 0880bde8
.loc_02027F94:
	ldr      r3, [r0]                 ; 02027F94 003090e5
	cmp      r1, r3                   ; 02027F98 030051e1
	bne      .loc_02027FAC            ; 02027F9C 0200001a
	mov      r1, r2                   ; 02027FA0 0210a0e1
	bl       Sub_02027F2C             ; 02027FA4 e0ffffeb
	pop      {r3, pc}                 ; 02027FA8 0880bde8
.loc_02027FAC:
	ldrh     lr, [r0, #0xa]           ; 02027FAC bae0d0e1
	ldr      r3, [r1, lr]             ; 02027FB0 0e3091e7
	add      ip, r2, lr               ; 02027FB4 0ec082e0
	str      r3, [r2, lr]             ; 02027FB8 0e3082e7
	str      r1, [ip, #4]             ; 02027FBC 04108ce5
	add      r3, r3, lr               ; 02027FC0 0e3083e0
	str      r2, [r3, #4]             ; 02027FC4 042083e5
	ldrh     r3, [r0, #0xa]           ; 02027FC8 ba30d0e1
	str      r2, [r1, r3]             ; 02027FCC 032081e7
	ldrh     r1, [r0, #8]             ; 02027FD0 b810d0e1
	add      r1, r1, #1               ; 02027FD4 011081e2
	strh     r1, [r0, #8]             ; 02027FD8 b810c0e1
	pop      {r3, pc}                 ; 02027FDC 0880bde8


Sub_02027FE0::
; Leaf function (calls nothing)
; arm at 0x02027FE0, 0x60 bytes
; called from 13 known site(s)
	.arm
	push     {r3, lr}                 ; 02027FE0 08402de9
	ldrh     ip, [r0, #0xa]           ; 02027FE4 bac0d0e1
	ldr      r3, [r1, ip]             ; 02027FE8 0c3091e7
	add      lr, r1, ip               ; 02027FEC 0ce081e0
	cmp      r3, #0                   ; 02027FF0 000053e3
	ldreq    r1, [lr, #4]             ; 02027FF4 04109e05
	streq    r1, [r0]                 ; 02027FF8 00108005
	ldrne    r2, [lr, #4]             ; 02027FFC 04209e15
	addne    r1, r3, ip               ; 02028000 0c108310
	strne    r2, [r1, #4]             ; 02028004 04208115
	ldr      r3, [lr, #4]             ; 02028008 04309ee5
	cmp      r3, #0                   ; 0202800C 000053e3
	ldreq    r1, [lr]                 ; 02028010 00109e05
	streq    r1, [r0, #4]             ; 02028014 04108005
	ldrhne   r1, [r0, #0xa]           ; 02028018 ba10d011
	ldrne    r2, [lr]                 ; 0202801C 00209e15
	strne    r2, [r3, r1]             ; 02028020 01208317
	mov      r1, #0                   ; 02028024 0010a0e3
	str      r1, [lr]                 ; 02028028 00108ee5
	str      r1, [lr, #4]             ; 0202802C 04108ee5
	ldrh     r1, [r0, #8]             ; 02028030 b810d0e1
	sub      r1, r1, #1               ; 02028034 011041e2
	strh     r1, [r0, #8]             ; 02028038 b810c0e1
	pop      {r3, pc}                 ; 0202803C 0880bde8


Sub_02028040::
; Leaf function (calls nothing)
; arm at 0x02028040, 0x18 bytes
; called from 15 known site(s)
	.arm
	cmp      r1, #0                   ; 02028040 000051e3
	ldreq    r0, [r0]                 ; 02028044 00009005
	ldrhne   r0, [r0, #0xa]           ; 02028048 ba00d011
	addne    r0, r1, r0               ; 0202804C 00008110
	ldrne    r0, [r0, #4]             ; 02028050 04009015
	bx       lr                       ; 02028054 1eff2fe1


Sub_02028058::
; Leaf function (calls nothing)
; arm at 0x02028058, 0x14 bytes
; called from 3 known site(s)
	.arm
	cmp      r1, #0                   ; 02028058 000051e3
	ldreq    r0, [r0, #4]             ; 0202805C 04009005
	ldrhne   r0, [r0, #0xa]           ; 02028060 ba00d011
	ldrne    r0, [r1, r0]             ; 02028064 00009117
	bx       lr                       ; 02028068 1eff2fe1


Sub_0202806C::
; Contains a loop
; arm at 0x0202806C, 0x68 bytes
; calls: Sub_02028040, Sub_0202806C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0202806C 70402de9
	mov      r5, r1                   ; 02028070 0150a0e1
	mov      r1, #0                   ; 02028074 0010a0e3
	mov      r6, r0                   ; 02028078 0060a0e1
	bl       Sub_02028040             ; 0202807C efffffeb
	movs     r4, r0                   ; 02028080 0040b0e1
	beq      .loc_020280CC            ; 02028084 1000000a
.loc_02028088:
	ldr      r0, [r4, #0x18]          ; 02028088 180094e5
	cmp      r0, r5                   ; 0202808C 050050e1
	bhi      .loc_020280B8            ; 02028090 0800008a
	ldr      r0, [r4, #0x1c]          ; 02028094 1c0094e5
	cmp      r5, r0                   ; 02028098 000055e1
	bhs      .loc_020280B8            ; 0202809C 0500002a
	mov      r1, r5                   ; 020280A0 0510a0e1
	add      r0, r4, #0xc             ; 020280A4 0c0084e2
	bl       Sub_0202806C             ; 020280A8 efffffeb
	cmp      r0, #0                   ; 020280AC 000050e3
	moveq    r0, r4                   ; 020280B0 0400a001
	pop      {r4, r5, r6, pc}         ; 020280B4 7080bde8
.loc_020280B8:
	mov      r0, r6                   ; 020280B8 0600a0e1
	mov      r1, r4                   ; 020280BC 0410a0e1
	bl       Sub_02028040             ; 020280C0 deffffeb
	movs     r4, r0                   ; 020280C4 0040b0e1
	bne      .loc_02028088            ; 020280C8 eeffff1a
.loc_020280CC:
	mov      r0, #0                   ; 020280CC 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020280D0 7080bde8


Sub_020280D4::
; General logic (not yet identified)
; arm at 0x020280D4, 0x28 bytes
; calls: Sub_0202806C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020280D4 10402de9
	ldr      r4, [pc, #0x18]          ; 020280D8 18409fe5
	mov      r1, r0                   ; 020280DC 0010a0e1
	mov      r0, r4                   ; 020280E0 0400a0e1
	bl       Sub_0202806C             ; 020280E4 e0ffffeb
	cmp      r0, #0                   ; 020280E8 000050e3
	addne    r4, r0, #0xc             ; 020280EC 0c408012
	mov      r0, r4                   ; 020280F0 0400a0e1
	pop      {r4, pc}                 ; 020280F4 1080bde8
	.word    0x021621D0          ; 020280F8


Sub_020280FC::
; General logic (not yet identified)
; arm at 0x020280FC, 0x7C bytes
; calls: Sub_02027E94, Sub_020280D4, Sub_02027ED8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020280FC 10402de9
	mov      r4, r0                   ; 02028100 0040a0e1
	ldrh     r0, [sp, #8]             ; 02028104 b800dde1
	str      r1, [r4]                 ; 02028108 001084e5
	mov      ip, #0                   ; 0202810C 00c0a0e3
	str      r2, [r4, #0x18]          ; 02028110 182084e5
	bic      r1, ip, #0xff            ; 02028114 ff10cce3
	and      r0, r0, #0xff            ; 02028118 ff0000e2
	orr      r2, r1, r0               ; 0202811C 002081e1
	str      r3, [r4, #0x1c]          ; 02028120 1c3084e5
	add      r0, r4, #0xc             ; 02028124 0c0084e2
	mov      r1, #4                   ; 02028128 0410a0e3
	str      r2, [r4, #0x20]          ; 0202812C 202084e5
	bl       Sub_02027E94             ; 02028130 57ffffeb
	ldr      r0, [pc, #0x34]          ; 02028134 34009fe5
	ldr      r0, [r0]                 ; 02028138 000090e5
	cmp      r0, #0                   ; 0202813C 000050e3
	bne      .loc_0202815C            ; 02028140 0500001a
	ldr      r0, [pc, #0x28]          ; 02028144 28009fe5
	mov      r1, #4                   ; 02028148 0410a0e3
	bl       Sub_02027E94             ; 0202814C 50ffffeb
	ldr      r0, [pc, #0x18]          ; 02028150 18009fe5
	mov      r1, #1                   ; 02028154 0110a0e3
	str      r1, [r0]                 ; 02028158 001080e5
.loc_0202815C:
	mov      r0, r4                   ; 0202815C 0400a0e1
	bl       Sub_020280D4             ; 02028160 dbffffeb
	mov      r1, r4                   ; 02028164 0410a0e1
	bl       Sub_02027ED8             ; 02028168 5affffeb
	pop      {r4, pc}                 ; 0202816C 1080bde8
	.word    0x021621CC          ; 02028170
	.word    0x021621D0          ; 02028174


Sub_02028178::
; General logic (not yet identified)
; arm at 0x02028178, 0x18 bytes
; calls: Sub_020280D4, Sub_02027FE0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02028178 10402de9
	mov      r4, r0                   ; 0202817C 0040a0e1
	bl       Sub_020280D4             ; 02028180 d3ffffeb
	mov      r1, r4                   ; 02028184 0410a0e1
	bl       Sub_02027FE0             ; 02028188 94ffffeb
	pop      {r4, pc}                 ; 0202818C 1080bde8


HeapSub_02028190::
; Leaf function (calls nothing)
; arm at 0x02028190, 0x2C bytes
; called from 2 known site(s)
	.arm
	ldrh     r2, [r1, #2]             ; 02028190 b220d1e1
	add      r3, r1, #0x10            ; 02028194 103081e2
	asr      r2, r2, #8               ; 02028198 4224a0e1
	and      r2, r2, #0x7f            ; 0202819C 7f2002e2
	lsl      r2, r2, #0x10            ; 020281A0 0228a0e1
	sub      r2, r1, r2, lsr #16      ; 020281A4 222841e0
	str      r2, [r0]                 ; 020281A8 002080e5
	ldr      r1, [r1, #4]             ; 020281AC 041091e5
	add      r1, r1, r3               ; 020281B0 031081e0
	str      r1, [r0, #4]             ; 020281B4 041080e5
	bx       lr                       ; 020281B8 1eff2fe1


HeapSub_020281BC::
; Leaf function (calls nothing)
; arm at 0x020281BC, 0x28 bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [r1, #8]             ; 020281BC 082091e5
	ldr      r1, [r1, #0xc]           ; 020281C0 0c1091e5
	cmp      r2, #0                   ; 020281C4 000052e3
	strne    r1, [r2, #0xc]           ; 020281C8 0c108215
	streq    r1, [r0]                 ; 020281CC 00108005
	cmp      r1, #0                   ; 020281D0 000051e3
	strne    r2, [r1, #8]             ; 020281D4 08208115
	streq    r2, [r0, #4]             ; 020281D8 04208005
	mov      r0, r2                   ; 020281DC 0200a0e1
	bx       lr                       ; 020281E0 1eff2fe1


HeapSub_020281E4::
; Leaf function (calls nothing)
; arm at 0x020281E4, 0x30 bytes
; called from 2 known site(s)
	.arm
	str      r2, [r1, #8]             ; 020281E4 082081e5
	cmp      r2, #0                   ; 020281E8 000052e3
	ldrne    r3, [r2, #0xc]           ; 020281EC 0c309215
	strne    r1, [r2, #0xc]           ; 020281F0 0c108215
	ldreq    r3, [r0]                 ; 020281F4 00309005
	streq    r1, [r0]                 ; 020281F8 00108005
	str      r3, [r1, #0xc]           ; 020281FC 0c3081e5
	cmp      r3, #0                   ; 02028200 000053e3
	strne    r1, [r3, #8]             ; 02028204 08108315
	streq    r1, [r0, #4]             ; 02028208 04108005
	mov      r0, r1                   ; 0202820C 0100a0e1
	bx       lr                       ; 02028210 1eff2fe1


Sub_02028214::
; Leaf function (calls nothing)
; arm at 0x02028214, 0x2C bytes
; called from 3 known site(s)
	.arm
	ldr      r3, [r0]                 ; 02028214 003090e5
	mov      r2, #0                   ; 02028218 0020a0e3
	strh     r1, [r3]                 ; 0202821C b010c3e1
	strh     r2, [r3, #2]             ; 02028220 b220c3e1
	ldr      r1, [r0, #4]             ; 02028224 041090e5
	add      r0, r3, #0x10            ; 02028228 100083e2
	sub      r0, r1, r0               ; 0202822C 000041e0
	stmib    r3, {r0, r2}             ; 02028230 050083e9
	mov      r0, r3                   ; 02028234 0300a0e1
	str      r2, [r3, #0xc]           ; 02028238 0c2083e5
	bx       lr                       ; 0202823C 1eff2fe1


Sub_02028240::
; General logic (not yet identified)
; arm at 0x02028240, 0x74 bytes
; calls: Sub_020280FC, Sub_02028214
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02028240 18402de9
	sub      sp, sp, #0xc             ; 02028244 0cd04de2
	mov      r3, r1                   ; 02028248 0130a0e1
	mov      r4, r0                   ; 0202824C 0040a0e1
	str      r2, [sp]                 ; 02028250 00208de5
	ldr      r1, [pc, #0x50]          ; 02028254 50109fe5
	add      r2, r4, #0x38            ; 02028258 382084e2
	bl       Sub_020280FC             ; 0202825C a6ffffeb
	mov      r0, #0                   ; 02028260 0000a0e3
	strh     r0, [r4, #0x34]          ; 02028264 b403c4e1
	bic      r0, r0, #1               ; 02028268 0100c0e3
	strh     r0, [r4, #0x36]          ; 0202826C b603c4e1
	ldr      r1, [r4, #0x18]          ; 02028270 181094e5
	add      r0, sp, #4               ; 02028274 04008de2
	str      r1, [sp, #4]             ; 02028278 04108de5
	ldr      r2, [r4, #0x1c]          ; 0202827C 1c2094e5
	ldr      r1, [pc, #0x28]          ; 02028280 28109fe5
	str      r2, [sp, #8]             ; 02028284 08208de5
	bl       Sub_02028214             ; 02028288 e1ffffeb
	str      r0, [r4, #0x24]          ; 0202828C 240084e5
	str      r0, [r4, #0x28]          ; 02028290 280084e5
	mov      r1, #0                   ; 02028294 0010a0e3
	str      r1, [r4, #0x2c]          ; 02028298 2c1084e5
	mov      r0, r4                   ; 0202829C 0400a0e1
	str      r1, [r4, #0x30]          ; 020282A0 301084e5
	add      sp, sp, #0xc             ; 020282A4 0cd08de2
	pop      {r3, r4, pc}             ; 020282A8 1880bde8
	.word    0x45585048          ; 020282AC
	.word    0x00004652          ; 020282B0


HeapSub_020282B4::
; General logic (not yet identified)
; arm at 0x020282B4, 0x180 bytes
; calls: HeapSub_02028190, HeapSub_020281BC, Sub_02028214, HeapSub_020281E4, Memset_02007EC4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020282B4 f0412de9
	sub      sp, sp, #0x18            ; 020282B8 18d04de2
	mov      r7, r0                   ; 020282BC 0070a0e1
	add      r0, sp, #0x10            ; 020282C0 10008de2
	mov      r8, r1                   ; 020282C4 0180a0e1
	mov      r6, r2                   ; 020282C8 0260a0e1
	mov      r4, r3                   ; 020282CC 0340a0e1
	bl       HeapSub_02028190         ; 020282D0 aeffffeb
	ldr      r3, [sp, #0x14]          ; 020282D4 14309de5
	sub      r5, r6, #0x10            ; 020282D8 105046e2
	add      r2, r4, r6               ; 020282DC 062084e0
	mov      r0, r7                   ; 020282E0 0700a0e1
	mov      r1, r8                   ; 020282E4 0810a0e1
	str      r5, [sp, #0x14]          ; 020282E8 14508de5
	str      r3, [sp, #0xc]           ; 020282EC 0c308de5
	str      r2, [sp, #8]             ; 020282F0 08208de5
	bl       HeapSub_020281BC         ; 020282F4 b0ffffeb
	ldr      r2, [sp, #0x10]          ; 020282F8 10209de5
	ldr      r1, [sp, #0x14]          ; 020282FC 14109de5
	mov      r4, r0                   ; 02028300 0040a0e1
	sub      r0, r1, r2               ; 02028304 020041e0
	cmp      r0, #0x14                ; 02028308 140050e3
	strlo    r2, [sp, #0x14]          ; 0202830C 14208d35
	blo      .loc_02028334            ; 02028310 0700003a
	ldr      r1, [pc, #0x110]         ; 02028314 10119fe5
	add      r0, sp, #0x10            ; 02028318 10008de2
	bl       Sub_02028214             ; 0202831C bcffffeb
	mov      r1, r0                   ; 02028320 0010a0e1
	mov      r0, r7                   ; 02028324 0700a0e1
	mov      r2, r4                   ; 02028328 0420a0e1
	bl       HeapSub_020281E4         ; 0202832C acffffeb
	mov      r4, r0                   ; 02028330 0040a0e1
.loc_02028334:
	ldr      r1, [sp, #0xc]           ; 02028334 0c109de5
	ldr      r0, [sp, #8]             ; 02028338 08009de5
	sub      r0, r1, r0               ; 0202833C 000041e0
	cmp      r0, #0x14                ; 02028340 140050e3
	strlo    r1, [sp, #8]             ; 02028344 08108d35
	blo      .loc_02028368            ; 02028348 0600003a
	ldr      r1, [pc, #0xd8]          ; 0202834C d8109fe5
	add      r0, sp, #8               ; 02028350 08008de2
	bl       Sub_02028214             ; 02028354 aeffffeb
	mov      r1, r0                   ; 02028358 0010a0e1
	mov      r0, r7                   ; 0202835C 0700a0e1
	mov      r2, r4                   ; 02028360 0420a0e1
	bl       HeapSub_020281E4         ; 02028364 9effffeb
.loc_02028368:
	ldr      r0, [r7, #-4]            ; 02028368 040017e5
	ldr      r1, [sp, #0x14]          ; 0202836C 14109de5
	ldr      r2, [sp, #8]             ; 02028370 08209de5
	and      r0, r0, #0xff            ; 02028374 ff0000e2
	tst      r0, #1                   ; 02028378 010010e3
	sub      r2, r2, r1               ; 0202837C 012042e0
	beq      .loc_0202838C            ; 02028380 0100000a
	mov      r0, #0                   ; 02028384 0000a0e3
	bl       Memset_02007EC4          ; 02028388 cd7effeb
.loc_0202838C:
	ldr      r2, [sp, #8]             ; 0202838C 08209de5
	ldr      r1, [pc, #0x98]          ; 02028390 98109fe5
	add      r0, sp, #0               ; 02028394 00008de2
	str      r5, [sp]                 ; 02028398 00508de5
	str      r2, [sp, #4]             ; 0202839C 04208de5
	bl       Sub_02028214             ; 020283A0 9bffffeb
	mov      r1, r0                   ; 020283A4 0010a0e1
	ldrh     r3, [r1, #2]             ; 020283A8 b230d1e1
	ldrh     r2, [sp, #0x30]          ; 020283AC b023dde1
	add      r0, r7, #8               ; 020283B0 080087e2
	bic      r3, r3, #0x8000          ; 020283B4 0239c3e3
	strh     r3, [r1, #2]             ; 020283B8 b230c1e1
	ldrh     r3, [r1, #2]             ; 020283BC b230d1e1
	lsl      r2, r2, #0x1f            ; 020283C0 822fa0e1
	orr      r2, r3, r2, lsr #16      ; 020283C4 222883e1
	strh     r2, [r1, #2]             ; 020283C8 b220c1e1
	ldrh     r2, [r1, #2]             ; 020283CC b220d1e1
	ldr      r3, [sp, #0x14]          ; 020283D0 14309de5
	bic      r2, r2, #0x7f00          ; 020283D4 7f2cc2e3
	strh     r2, [r1, #2]             ; 020283D8 b220c1e1
	sub      r2, r1, r3               ; 020283DC 032041e0
	lsl      r2, r2, #0x10            ; 020283E0 0228a0e1
	lsr      r2, r2, #0x10            ; 020283E4 2228a0e1
	ldrh     r3, [r1, #2]             ; 020283E8 b230d1e1
	lsl      r2, r2, #0x19            ; 020283EC 822ca0e1
	orr      r2, r3, r2, lsr #17      ; 020283F0 a22883e1
	strh     r2, [r1, #2]             ; 020283F4 b220c1e1
	ldrh     r2, [r1, #2]             ; 020283F8 b220d1e1
	ldrh     r3, [r7, #0x10]          ; 020283FC b031d7e1
	bic      r2, r2, #0xff            ; 02028400 ff20c2e3
	strh     r2, [r1, #2]             ; 02028404 b220c1e1
	ldrh     r2, [r1, #2]             ; 02028408 b220d1e1
	and      r3, r3, #0xff            ; 0202840C ff3003e2
	orr      r2, r2, r3               ; 02028410 032082e1
	strh     r2, [r1, #2]             ; 02028414 b220c1e1
	ldr      r2, [r7, #0xc]           ; 02028418 0c2097e5
	bl       HeapSub_020281E4         ; 0202841C 70ffffeb
	mov      r0, r6                   ; 02028420 0600a0e1
	add      sp, sp, #0x18            ; 02028424 18d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02028428 f081bde8
	.word    0x00004652          ; 0202842C
	.word    0x00005544          ; 02028430


HeapAllocFront::
; Contains a loop
; arm at 0x02028434, 0xB4 bytes
; calls: HeapSub_020282B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02028434 f8432de9
	ldrh     r4, [r0, #0x36]          ; 02028438 b643d0e1
	mov      r3, r1                   ; 0202843C 0130a0e1
	ldr      ip, [r0, #0x24]          ; 02028440 24c090e5
	and      r1, r4, #1               ; 02028444 011004e2
	lsl      r1, r1, #0x10            ; 02028448 0118a0e1
	lsrs     r1, r1, #0x10            ; 0202844C 2118b0e1
	mov      r1, #0                   ; 02028450 0010a0e3
	moveq    r6, #1                   ; 02028454 0160a003
	movne    r6, #0                   ; 02028458 0060a013
	mov      r4, r1                   ; 0202845C 0140a0e1
	cmp      ip, #0                   ; 02028460 00005ce3
	sub      lr, r1, #1               ; 02028464 01e041e2
	beq      .loc_020284C4            ; 02028468 1500000a
	sub      r2, r2, #1               ; 0202846C 012042e2
	mvn      r5, r2                   ; 02028470 0250e0e1
.loc_02028474:
	add      r8, ip, #0x10            ; 02028474 10808ce2
	add      r7, r2, r8               ; 02028478 087082e0
	and      sb, r5, r7               ; 0202847C 079005e0
	sub      r7, sb, r8               ; 02028480 087049e0
	ldr      r8, [ip, #4]             ; 02028484 04809ce5
	add      r7, r3, r7               ; 02028488 077083e0
	cmp      r8, r7                   ; 0202848C 070058e1
	blo      .loc_020284B8            ; 02028490 0800003a
	cmp      lr, r8                   ; 02028494 08005ee1
	bls      .loc_020284B8            ; 02028498 0600009a
	mov      r1, ip                   ; 0202849C 0c10a0e1
	mov      lr, r8                   ; 020284A0 08e0a0e1
	mov      r4, sb                   ; 020284A4 0940a0e1
	cmp      r6, #0                   ; 020284A8 000056e3
	bne      .loc_020284C4            ; 020284AC 0400001a
	cmp      r8, r3                   ; 020284B0 030058e1
	beq      .loc_020284C4            ; 020284B4 0200000a
.loc_020284B8:
	ldr      ip, [ip, #0xc]           ; 020284B8 0cc09ce5
	cmp      ip, #0                   ; 020284BC 00005ce3
	bne      .loc_02028474            ; 020284C0 ebffff1a
.loc_020284C4:
	cmp      r1, #0                   ; 020284C4 000051e3
	moveq    r0, #0                   ; 020284C8 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020284CC f883bd08
	mov      r5, #0                   ; 020284D0 0050a0e3
	mov      r2, r4                   ; 020284D4 0420a0e1
	add      r0, r0, #0x24            ; 020284D8 240080e2
	str      r5, [sp]                 ; 020284DC 00508de5
	bl       HeapSub_020282B4         ; 020284E0 73ffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020284E4 f883bde8


HeapAllocBack::
; Contains a loop
; arm at 0x020284E8, 0xB0 bytes
; calls: HeapSub_020282B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020284E8 f8432de9
	ldrh     r4, [r0, #0x36]          ; 020284EC b643d0e1
	mov      r3, r1                   ; 020284F0 0130a0e1
	ldr      ip, [r0, #0x28]          ; 020284F4 28c090e5
	and      r1, r4, #1               ; 020284F8 011004e2
	lsl      r1, r1, #0x10            ; 020284FC 0118a0e1
	lsrs     r1, r1, #0x10            ; 02028500 2118b0e1
	mov      r1, #0                   ; 02028504 0010a0e3
	moveq    r5, #1                   ; 02028508 0150a003
	movne    r5, #0                   ; 0202850C 0050a013
	mov      r4, r1                   ; 02028510 0140a0e1
	cmp      ip, #0                   ; 02028514 00005ce3
	sub      lr, r1, #1               ; 02028518 01e041e2
	beq      .loc_02028574            ; 0202851C 1400000a
	sub      r2, r2, #1               ; 02028520 012042e2
	mvn      r2, r2                   ; 02028524 0220e0e1
.loc_02028528:
	ldr      r8, [ip, #4]             ; 02028528 04809ce5
	add      sb, ip, #0x10            ; 0202852C 10908ce2
	add      r6, r8, sb               ; 02028530 096088e0
	sub      r6, r6, r3               ; 02028534 036046e0
	and      r7, r2, r6               ; 02028538 067002e0
	subs     r6, r7, sb               ; 0202853C 096057e0
	bmi      .loc_02028568            ; 02028540 0800004a
	cmp      lr, r8                   ; 02028544 08005ee1
	bls      .loc_02028568            ; 02028548 0600009a
	mov      r1, ip                   ; 0202854C 0c10a0e1
	mov      lr, r8                   ; 02028550 08e0a0e1
	mov      r4, r7                   ; 02028554 0740a0e1
	cmp      r5, #0                   ; 02028558 000055e3
	bne      .loc_02028574            ; 0202855C 0400001a
	cmp      r8, r3                   ; 02028560 030058e1
	beq      .loc_02028574            ; 02028564 0200000a
.loc_02028568:
	ldr      ip, [ip, #8]             ; 02028568 08c09ce5
	cmp      ip, #0                   ; 0202856C 00005ce3
	bne      .loc_02028528            ; 02028570 ecffff1a
.loc_02028574:
	cmp      r1, #0                   ; 02028574 000051e3
	moveq    r0, #0                   ; 02028578 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0202857C f883bd08
	mov      r5, #1                   ; 02028580 0150a0e3
	mov      r2, r4                   ; 02028584 0420a0e1
	add      r0, r0, #0x24            ; 02028588 240080e2
	str      r5, [sp]                 ; 0202858C 00508de5
	bl       HeapSub_020282B4         ; 02028590 47ffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02028594 f883bde8


HeapSub_02028598::
; Contains a loop
; arm at 0x02028598, 0xF0 bytes
; calls: HeapSub_020281BC, Sub_02028214, HeapSub_020281E4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02028598 70402de9
	sub      sp, sp, #8               ; 0202859C 08d04de2
	mov      r5, r1                   ; 020285A0 0150a0e1
	ldr      r2, [r5]                 ; 020285A4 002095e5
	ldr      r1, [r5, #4]             ; 020285A8 041095e5
	mov      r6, r0                   ; 020285AC 0060a0e1
	str      r2, [sp]                 ; 020285B0 00208de5
	str      r1, [sp, #4]             ; 020285B4 04108de5
	ldr      r1, [r6]                 ; 020285B8 001096e5
	mov      r4, #0                   ; 020285BC 0040a0e3
	cmp      r1, #0                   ; 020285C0 000051e3
	beq      .loc_0202860C            ; 020285C4 1000000a
	ldr      r0, [r5]                 ; 020285C8 000095e5
.loc_020285CC:
	cmp      r1, r0                   ; 020285CC 000051e1
	movlo    r4, r1                   ; 020285D0 0140a031
	blo      .loc_02028600            ; 020285D4 0900003a
	ldr      r0, [r5, #4]             ; 020285D8 040095e5
	cmp      r1, r0                   ; 020285DC 000051e1
	bne      .loc_0202860C            ; 020285E0 0900001a
	ldr      r2, [r1, #4]             ; 020285E4 042091e5
	add      r0, r1, #0x10            ; 020285E8 100081e2
	add      r2, r2, r0               ; 020285EC 002082e0
	mov      r0, r6                   ; 020285F0 0600a0e1
	str      r2, [sp, #4]             ; 020285F4 04208de5
	bl       HeapSub_020281BC         ; 020285F8 effeffeb
	b        .loc_0202860C            ; 020285FC 020000ea
.loc_02028600:
	ldr      r1, [r1, #0xc]           ; 02028600 0c1091e5
	cmp      r1, #0                   ; 02028604 000051e3
	bne      .loc_020285CC            ; 02028608 efffff1a
.loc_0202860C:
	cmp      r4, #0                   ; 0202860C 000054e3
	beq      .loc_02028640            ; 02028610 0a00000a
	ldr      r2, [r4, #4]             ; 02028614 042094e5
	add      r1, r4, #0x10            ; 02028618 101084e2
	ldr      r0, [r5]                 ; 0202861C 000095e5
	add      r1, r2, r1               ; 02028620 011082e0
	cmp      r1, r0                   ; 02028624 000051e1
	bne      .loc_02028640            ; 02028628 0400001a
	mov      r0, r6                   ; 0202862C 0600a0e1
	mov      r1, r4                   ; 02028630 0410a0e1
	str      r4, [sp]                 ; 02028634 00408de5
	bl       HeapSub_020281BC         ; 02028638 dffeffeb
	mov      r4, r0                   ; 0202863C 0040a0e1
.loc_02028640:
	ldr      r1, [sp, #4]             ; 02028640 04109de5
	ldr      r0, [sp]                 ; 02028644 00009de5
	sub      r0, r1, r0               ; 02028648 000041e0
	cmp      r0, #0x10                ; 0202864C 100050e3
	addlo    sp, sp, #8               ; 02028650 08d08d32
	movlo    r0, #0                   ; 02028654 0000a033
	poplo    {r4, r5, r6, pc}         ; 02028658 7080bd38
	ldr      r1, [pc, #0x20]          ; 0202865C 20109fe5
	add      r0, sp, #0               ; 02028660 00008de2
	bl       Sub_02028214             ; 02028664 eafeffeb
	mov      r1, r0                   ; 02028668 0010a0e1
	mov      r0, r6                   ; 0202866C 0600a0e1
	mov      r2, r4                   ; 02028670 0420a0e1
	bl       HeapSub_020281E4         ; 02028674 dafeffeb
	mov      r0, #1                   ; 02028678 0100a0e3
	add      sp, sp, #8               ; 0202867C 08d08de2
	pop      {r4, r5, r6, pc}         ; 02028680 7080bde8
	.word    0x00004652          ; 02028684


Sub_02028688::
; General logic (not yet identified)
; arm at 0x02028688, 0x38 bytes
; calls: Sub_02028240
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02028688 08402de9
	add      r1, r1, r0               ; 0202868C 001081e0
	add      r0, r0, #3               ; 02028690 030080e2
	bic      r1, r1, #3               ; 02028694 0310c1e3
	bic      r0, r0, #3               ; 02028698 0300c0e3
	cmp      r0, r1                   ; 0202869C 010050e1
	bhi      .loc_020286B0            ; 020286A0 0200008a
	sub      r3, r1, r0               ; 020286A4 003041e0
	cmp      r3, #0x4c                ; 020286A8 4c0053e3
	bhs      .loc_020286B8            ; 020286AC 0100002a
.loc_020286B0:
	mov      r0, #0                   ; 020286B0 0000a0e3
	pop      {r3, pc}                 ; 020286B4 0880bde8
.loc_020286B8:
	bl       Sub_02028240             ; 020286B8 e0feffeb
	pop      {r3, pc}                 ; 020286BC 0880bde8


Thunk_020286C0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020286C0, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020286C0 00c09fe5
	bx       ip                       ; 020286C4 1cff2fe1
	; func pointer -> Sub_02028178
	.word    0x02028178          ; 020286C8


HeapAlloc::
; General logic (not yet identified)
; arm at 0x020286CC, 0x30 bytes
; calls: HeapAllocFront, HeapAllocBack
; called from 116 known site(s)
	.arm
	push     {r3, lr}                 ; 020286CC 08402de9
	cmp      r1, #0                   ; 020286D0 000051e3
	moveq    r1, #1                   ; 020286D4 0110a003
	add      r1, r1, #3               ; 020286D8 031081e2
	cmp      r2, #0                   ; 020286DC 000052e3
	bic      r1, r1, #3               ; 020286E0 0310c1e3
	blt      .loc_020286F0            ; 020286E4 010000ba
	bl       HeapAllocFront           ; 020286E8 51ffffeb
	pop      {r3, pc}                 ; 020286EC 0880bde8
.loc_020286F0:
	rsb      r2, r2, #0               ; 020286F0 002062e2
	bl       HeapAllocBack            ; 020286F4 7bffffeb
	pop      {r3, pc}                 ; 020286F8 0880bde8


HeapFree::
; General logic (not yet identified)
; arm at 0x020286FC, 0x3C bytes
; calls: HeapSub_02028190, HeapSub_020281BC, HeapSub_02028598
; called from 130 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020286FC 38402de9
	sub      sp, sp, #8               ; 02028700 08d04de2
	sub      r4, r1, #0x10            ; 02028704 104041e2
	mov      r5, r0                   ; 02028708 0050a0e1
	add      r0, sp, #0               ; 0202870C 00008de2
	mov      r1, r4                   ; 02028710 0410a0e1
	bl       HeapSub_02028190         ; 02028714 9dfeffeb
	mov      r1, r4                   ; 02028718 0410a0e1
	add      r0, r5, #0x2c            ; 0202871C 2c0085e2
	bl       HeapSub_020281BC         ; 02028720 a5feffeb
	add      r1, sp, #0               ; 02028724 00108de2
	add      r0, r5, #0x24            ; 02028728 240085e2
	bl       HeapSub_02028598         ; 0202872C 99ffffeb
	add      sp, sp, #8               ; 02028730 08d08de2
	pop      {r3, r4, r5, pc}         ; 02028734 3880bde8


Strlen_02028738::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02028738, 0x28 bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #0x24]          ; 02028738 242090e5
	mov      r0, #0                   ; 0202873C 0000a0e3
	cmp      r2, #0                   ; 02028740 000052e3
	bxeq     lr                       ; 02028744 1eff2f01
.loc_02028748:
	ldr      r1, [r2, #4]             ; 02028748 041092e5
	ldr      r2, [r2, #0xc]           ; 0202874C 0c2092e5
	add      r0, r0, r1               ; 02028750 010080e0
	cmp      r2, #0                   ; 02028754 000052e3
	bne      .loc_02028748            ; 02028758 faffff1a
	bx       lr                       ; 0202875C 1eff2fe1


Sub_02028760::
; General logic (not yet identified)
; arm at 0x02028760, 0x48 bytes
; calls: Sub_020280FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02028760 18402de9
	sub      sp, sp, #4               ; 02028764 04d04de2
	mov      r3, r1                   ; 02028768 0130a0e1
	mov      r4, r0                   ; 0202876C 0040a0e1
	str      r2, [sp]                 ; 02028770 00208de5
	ldr      r1, [pc, #0x28]          ; 02028774 28109fe5
	add      r2, r4, #0x30            ; 02028778 302084e2
	bl       Sub_020280FC             ; 0202877C 5efeffeb
	ldr      r0, [r4, #0x18]          ; 02028780 180094e5
	mov      r1, #0                   ; 02028784 0010a0e3
	str      r0, [r4, #0x24]          ; 02028788 240084e5
	ldr      r2, [r4, #0x1c]          ; 0202878C 1c2094e5
	mov      r0, r4                   ; 02028790 0400a0e1
	str      r2, [r4, #0x28]          ; 02028794 282084e5
	str      r1, [r4, #0x2c]          ; 02028798 2c1084e5
	add      sp, sp, #4               ; 0202879C 04d08de2
	pop      {r3, r4, pc}             ; 020287A0 1880bde8
	.word    0x46524D48          ; 020287A4


Sub_020287A8::
; General logic (not yet identified)
; arm at 0x020287A8, 0x5C bytes
; calls: Memset_02007EC4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020287A8 70402de9
	mov      r4, r0                   ; 020287AC 0040a0e1
	ldr      r3, [r4]                 ; 020287B0 003094e5
	sub      r0, r2, #1               ; 020287B4 010042e2
	mvn      r2, r0                   ; 020287B8 0020e0e1
	add      r0, r0, r3               ; 020287BC 030080e0
	and      r5, r2, r0               ; 020287C0 005002e0
	ldr      r0, [r4, #4]             ; 020287C4 040094e5
	add      r6, r1, r5               ; 020287C8 056081e0
	cmp      r6, r0                   ; 020287CC 000056e1
	movhi    r0, #0                   ; 020287D0 0000a083
	pophi    {r4, r5, r6, pc}         ; 020287D4 7080bd88
	ldr      r0, [r4, #-4]            ; 020287D8 040014e5
	sub      r2, r6, r3               ; 020287DC 032046e0
	and      r0, r0, #0xff            ; 020287E0 ff0000e2
	tst      r0, #1                   ; 020287E4 010010e3
	beq      .loc_020287F8            ; 020287E8 0200000a
	mov      r1, r3                   ; 020287EC 0310a0e1
	mov      r0, #0                   ; 020287F0 0000a0e3
	bl       Memset_02007EC4          ; 020287F4 b27dffeb
.loc_020287F8:
	mov      r0, r5                   ; 020287F8 0500a0e1
	str      r6, [r4]                 ; 020287FC 006084e5
	pop      {r4, r5, r6, pc}         ; 02028800 7080bde8


Sub_02028804::
; General logic (not yet identified)
; arm at 0x02028804, 0x58 bytes
; calls: Memset_02007EC4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02028804 38402de9
	mov      r4, r0                   ; 02028808 0040a0e1
	ldr      r3, [r4, #4]             ; 0202880C 043094e5
	sub      r0, r2, #1               ; 02028810 010042e2
	mvn      r2, r0                   ; 02028814 0020e0e1
	sub      r1, r3, r1               ; 02028818 011043e0
	ldr      r0, [r4]                 ; 0202881C 000094e5
	and      r5, r2, r1               ; 02028820 015002e0
	cmp      r5, r0                   ; 02028824 000055e1
	movlo    r0, #0                   ; 02028828 0000a033
	poplo    {r3, r4, r5, pc}         ; 0202882C 3880bd38
	ldr      r0, [r4, #-4]            ; 02028830 040014e5
	sub      r2, r3, r5               ; 02028834 052043e0
	and      r0, r0, #0xff            ; 02028838 ff0000e2
	tst      r0, #1                   ; 0202883C 010010e3
	beq      .loc_02028850            ; 02028840 0200000a
	mov      r1, r5                   ; 02028844 0510a0e1
	mov      r0, #0                   ; 02028848 0000a0e3
	bl       Memset_02007EC4          ; 0202884C 9c7dffeb
.loc_02028850:
	mov      r0, r5                   ; 02028850 0500a0e1
	str      r5, [r4, #4]             ; 02028854 045084e5
	pop      {r3, r4, r5, pc}         ; 02028858 3880bde8


Sub_0202885C::
; Leaf function (calls nothing)
; arm at 0x0202885C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #0x18]          ; 0202885C 182090e5
	mov      r1, #0                   ; 02028860 0010a0e3
	str      r2, [r0, #0x24]          ; 02028864 242080e5
	str      r1, [r0, #0x2c]          ; 02028868 2c1080e5
	bx       lr                       ; 0202886C 1eff2fe1


Memcpy_02028870::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02028870, 0x2C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #0x2c]          ; 02028870 2c2090e5
	cmp      r2, #0                   ; 02028874 000052e3
	beq      .loc_02028890            ; 02028878 0400000a
.loc_0202887C:
	ldr      r1, [r0, #0x1c]          ; 0202887C 1c1090e5
	str      r1, [r2, #8]             ; 02028880 081082e5
	ldr      r2, [r2, #0xc]           ; 02028884 0c2092e5
	cmp      r2, #0                   ; 02028888 000052e3
	bne      .loc_0202887C            ; 0202888C faffff1a
.loc_02028890:
	ldr      r1, [r0, #0x1c]          ; 02028890 1c1090e5
	str      r1, [r0, #0x28]          ; 02028894 281080e5
	bx       lr                       ; 02028898 1eff2fe1


Sub_0202889C::
; General logic (not yet identified)
; arm at 0x0202889C, 0x38 bytes
; calls: Sub_02028760
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0202889C 08402de9
	add      r1, r1, r0               ; 020288A0 001081e0
	add      r0, r0, #3               ; 020288A4 030080e2
	bic      r1, r1, #3               ; 020288A8 0310c1e3
	bic      r0, r0, #3               ; 020288AC 0300c0e3
	cmp      r0, r1                   ; 020288B0 010050e1
	bhi      .loc_020288C4            ; 020288B4 0200008a
	sub      r3, r1, r0               ; 020288B8 003041e0
	cmp      r3, #0x30                ; 020288BC 300053e3
	bhs      .loc_020288CC            ; 020288C0 0100002a
.loc_020288C4:
	mov      r0, #0                   ; 020288C4 0000a0e3
	pop      {r3, pc}                 ; 020288C8 0880bde8
.loc_020288CC:
	bl       Sub_02028760             ; 020288CC a3ffffeb
	pop      {r3, pc}                 ; 020288D0 0880bde8


Thunk_020288D4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020288D4, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020288D4 00c09fe5
	bx       ip                       ; 020288D8 1cff2fe1
	; func pointer -> Sub_02028178
	.word    0x02028178          ; 020288DC


Sub_020288E0::
; General logic (not yet identified)
; arm at 0x020288E0, 0x34 bytes
; calls: Sub_020287A8, Sub_02028804
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020288E0 08402de9
	cmp      r1, #0                   ; 020288E4 000051e3
	moveq    r1, #1                   ; 020288E8 0110a003
	add      r1, r1, #3               ; 020288EC 031081e2
	cmp      r2, #0                   ; 020288F0 000052e3
	bic      r1, r1, #3               ; 020288F4 0310c1e3
	add      r0, r0, #0x24            ; 020288F8 240080e2
	blt      .loc_02028908            ; 020288FC 010000ba
	bl       Sub_020287A8             ; 02028900 a8ffffeb
	pop      {r3, pc}                 ; 02028904 0880bde8
.loc_02028908:
	rsb      r2, r2, #0               ; 02028908 002062e2
	bl       Sub_02028804             ; 0202890C bcffffeb
	pop      {r3, pc}                 ; 02028910 0880bde8


Sub_02028914::
; General logic (not yet identified)
; arm at 0x02028914, 0x2C bytes
; calls: Sub_0202885C, Memcpy_02028870
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02028914 38402de9
	mov      r4, r1                   ; 02028918 0140a0e1
	mov      r5, r0                   ; 0202891C 0050a0e1
	tst      r4, #1                   ; 02028920 010014e3
	beq      .loc_0202892C            ; 02028924 0000000a
	bl       Sub_0202885C             ; 02028928 cbffffeb
.loc_0202892C:
	tst      r4, #2                   ; 0202892C 020014e3
	popeq    {r3, r4, r5, pc}         ; 02028930 3880bd08
	mov      r0, r5                   ; 02028934 0500a0e1
	bl       Memcpy_02028870          ; 02028938 ccffffeb
	pop      {r3, r4, r5, pc}         ; 0202893C 3880bde8


Sub_02028940::
; General logic (not yet identified)
; arm at 0x02028940, 0x50 bytes
; calls: Sub_020287A8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02028940 70402de9
	mov      r6, r0                   ; 02028944 0060a0e1
	ldr      r4, [r6, #0x24]          ; 02028948 244096e5
	mov      r5, r1                   ; 0202894C 0150a0e1
	add      r0, r6, #0x24            ; 02028950 240086e2
	mov      r1, #0x10                ; 02028954 1010a0e3
	mov      r2, #4                   ; 02028958 0420a0e3
	bl       Sub_020287A8             ; 0202895C 91ffffeb
	cmp      r0, #0                   ; 02028960 000050e3
	moveq    r0, #0                   ; 02028964 0000a003
	popeq    {r4, r5, r6, pc}         ; 02028968 7080bd08
	str      r5, [r0]                 ; 0202896C 005080e5
	str      r4, [r0, #4]             ; 02028970 044080e5
	ldr      r1, [r6, #0x28]          ; 02028974 281096e5
	str      r1, [r0, #8]             ; 02028978 081080e5
	ldr      r1, [r6, #0x2c]          ; 0202897C 2c1096e5
	str      r1, [r0, #0xc]           ; 02028980 0c1080e5
	str      r0, [r6, #0x2c]          ; 02028984 2c0086e5
	mov      r0, #1                   ; 02028988 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0202898C 7080bde8


Memcpy_02028990::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02028990, 0x50 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	ldr      r3, [r0, #0x2c]          ; 02028990 2c3090e5
	cmp      r1, #0                   ; 02028994 000051e3
	cmpne    r3, #0                   ; 02028998 00005313
	beq      .loc_020289B4            ; 0202899C 0400000a
.loc_020289A0:
	ldr      r2, [r3]                 ; 020289A0 002093e5
	cmp      r2, r1                   ; 020289A4 010052e1
	ldrne    r3, [r3, #0xc]           ; 020289A8 0c309315
	cmpne    r3, #0                   ; 020289AC 00005313
	bne      .loc_020289A0            ; 020289B0 faffff1a
.loc_020289B4:
	cmp      r3, #0                   ; 020289B4 000053e3
	moveq    r0, #0                   ; 020289B8 0000a003
	bxeq     lr                       ; 020289BC 1eff2f01
	ldr      r1, [r3, #4]             ; 020289C0 041093e5
	str      r1, [r0, #0x24]          ; 020289C4 241080e5
	ldr      r1, [r3, #8]             ; 020289C8 081093e5
	str      r1, [r0, #0x28]          ; 020289CC 281080e5
	ldr      r1, [r3, #0xc]           ; 020289D0 0c1093e5
	str      r1, [r0, #0x2c]          ; 020289D4 2c1080e5
	mov      r0, #1                   ; 020289D8 0100a0e3
	bx       lr                       ; 020289DC 1eff2fe1


Sub_020289E0::
; Leaf function (calls nothing)
; arm at 0x020289E0, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #0x60]          ; 020289E0 603090e5
	mov      ip, #0                   ; 020289E4 00c0a0e3
	ldrh     r2, [r3, #8]             ; 020289E8 b820d3e1
	cmp      r1, r2                   ; 020289EC 020051e1
	bhs      .loc_02028A04            ; 020289F0 0300002a
	add      r1, r3, r1, lsl #3       ; 020289F4 811183e0
	ldr      r2, [r0, #0x64]          ; 020289F8 642090e5
	ldr      r0, [r1, #0xc]           ; 020289FC 0c0091e5
	add      ip, r2, r0               ; 02028A00 00c082e0
.loc_02028A04:
	mov      r0, ip                   ; 02028A04 0c00a0e1
	bx       lr                       ; 02028A08 1eff2fe1


Sub_02028A0C::
; General logic (not yet identified)
; arm at 0x02028A0C, 0x3C bytes
; calls: Strlen_02028E50, Sub_02028A54
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02028A0C 38402de9
	mov      r5, r1                   ; 02028A10 0150a0e1
	ldr      r1, [pc, #0x28]          ; 02028A14 28109fe5
	bl       Strlen_02028E50          ; 02028A18 0c0100eb
	movs     r4, r0                   ; 02028A1C 0040b0e1
	moveq    r0, #0                   ; 02028A20 0000a003
	streq    r0, [r5]                 ; 02028A24 00008505
	popeq    {r3, r4, r5, pc}         ; 02028A28 3880bd08
	add      r0, r4, #8               ; 02028A2C 080084e2
	bl       Sub_02028A54             ; 02028A30 070000eb
	add      r0, r4, #8               ; 02028A34 080084e2
	str      r0, [r5]                 ; 02028A38 000085e5
	mov      r0, #1                   ; 02028A3C 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02028A40 3880bde8
	.word    0x41424E4B          ; 02028A44


Thunk_02028A48::
; Thunk/veneer: forwards control to another routine
; arm at 0x02028A48, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02028A48 00c09fe5
	bx       ip                       ; 02028A4C 1cff2fe1
	; func pointer -> Sub_02028A0C
	.word    0x02028A0C          ; 02028A50


Sub_02028A54::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02028A54, 0x150 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02028A54 f8432de9
	ldr      r1, [r0, #4]             ; 02028A58 041090e5
	mov      ip, #0                   ; 02028A5C 00c0a0e3
	add      r1, r1, r0               ; 02028A60 001081e0
	str      r1, [r0, #4]             ; 02028A64 041080e5
	ldr      r1, [r0, #8]             ; 02028A68 081090e5
	add      r1, r1, r0               ; 02028A6C 001081e0
	str      r1, [r0, #8]             ; 02028A70 081080e5
	ldr      r1, [r0, #0xc]           ; 02028A74 0c1090e5
	add      r6, r1, r0               ; 02028A78 006081e0
	str      r6, [r0, #0xc]           ; 02028A7C 0c6080e5
	ldrh     r1, [r0]                 ; 02028A80 b010d0e1
	ldmib    r0, {r4, r5}             ; 02028A84 300090e9
	cmp      r1, #0                   ; 02028A88 000051e3
	bls      .loc_02028AF8            ; 02028A8C 1900009a
	mov      r1, ip                   ; 02028A90 0c10a0e1
.loc_02028A94:
	add      r2, r4, ip, lsl #4       ; 02028A94 0c2284e0
	ldr      r7, [r2, #0xc]           ; 02028A98 0c7092e5
	lsl      r3, ip, #4               ; 02028A9C 0c32a0e1
	add      r7, r5, r7               ; 02028AA0 077085e0
	str      r7, [r2, #0xc]           ; 02028AA4 0c7082e5
	ldrh     r7, [r4, r3]             ; 02028AA8 b37094e1
	mov      lr, r1                   ; 02028AAC 01e0a0e1
	cmp      r7, #0                   ; 02028AB0 000057e3
	bls      .loc_02028AE0            ; 02028AB4 0900009a
.loc_02028AB8:
	ldr      sb, [r2, #0xc]           ; 02028AB8 0c9092e5
	add      r7, lr, #1               ; 02028ABC 01708ee2
	ldr      r8, [sb, lr, lsl #3]     ; 02028AC0 8e8199e7
	lsl      r7, r7, #0x10            ; 02028AC4 0778a0e1
	add      r8, r6, r8               ; 02028AC8 088086e0
	str      r8, [sb, lr, lsl #3]     ; 02028ACC 8e8189e7
	ldrh     r8, [r4, r3]             ; 02028AD0 b38094e1
	lsr      lr, r7, #0x10            ; 02028AD4 27e8a0e1
	cmp      r8, r7, lsr #16          ; 02028AD8 270858e1
	bhi      .loc_02028AB8            ; 02028ADC f5ffff8a
.loc_02028AE0:
	ldrh     r3, [r0]                 ; 02028AE0 b030d0e1
	add      r2, ip, #1               ; 02028AE4 01208ce2
	lsl      r2, r2, #0x10            ; 02028AE8 0228a0e1
	cmp      r3, r2, lsr #16          ; 02028AEC 220853e1
	lsr      ip, r2, #0x10            ; 02028AF0 22c8a0e1
	bhi      .loc_02028A94            ; 02028AF4 e6ffff8a
.loc_02028AF8:
	ldr      r1, [r0, #0x14]          ; 02028AF8 141090e5
	cmp      r1, #0                   ; 02028AFC 000051e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02028B00 f883bd08
	add      r2, r1, r0               ; 02028B04 002081e0
	str      r2, [r0, #0x14]          ; 02028B08 142080e5
	add      r4, r2, #8               ; 02028B0C 084082e2
	ldr      r1, [r4, #4]             ; 02028B10 041094e5
	mov      r0, #0                   ; 02028B14 0000a0e3
	add      r1, r1, r4               ; 02028B18 041081e0
	str      r1, [r4, #4]             ; 02028B1C 041084e5
	ldrh     r1, [r2, #8]             ; 02028B20 b810d2e1
	cmp      r1, #0                   ; 02028B24 000051e3
	popls    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02028B28 f883bd98
	mov      r3, r0                   ; 02028B2C 0030a0e1
	mov      r7, r0                   ; 02028B30 0070a0e1
.loc_02028B34:
	ldr      r6, [r4, #4]             ; 02028B34 046094e5
	mov      r1, r7                   ; 02028B38 0710a0e1
	add      r2, r6, r3               ; 02028B3C 032086e0
	ldr      r5, [r2, #4]             ; 02028B40 045092e5
	add      r5, r5, r4               ; 02028B44 045085e0
	str      r5, [r2, #4]             ; 02028B48 045082e5
	ldr      r5, [r2, #8]             ; 02028B4C 085092e5
	add      r5, r5, r4               ; 02028B50 045085e0
	str      r5, [r2, #8]             ; 02028B54 085082e5
	ldrh     r5, [r6, r3]             ; 02028B58 b35096e1
	cmp      r5, #0                   ; 02028B5C 000055e3
	bls      .loc_02028B8C            ; 02028B60 0900009a
	mov      r8, r7                   ; 02028B64 0780a0e1
.loc_02028B68:
	ldr      r6, [r2, #8]             ; 02028B68 086092e5
	add      r1, r1, #1               ; 02028B6C 011081e2
	ldr      r5, [r6, r8]             ; 02028B70 085096e7
	add      r5, r5, r4               ; 02028B74 045085e0
	str      r5, [r6, r8]             ; 02028B78 085086e7
	ldrh     r5, [r2]                 ; 02028B7C b050d2e1
	add      r8, r8, #4               ; 02028B80 048088e2
	cmp      r1, r5                   ; 02028B84 050051e1
	blo      .loc_02028B68            ; 02028B88 f6ffff3a
.loc_02028B8C:
	ldrh     r1, [r4]                 ; 02028B8C b010d4e1
	add      r0, r0, #1               ; 02028B90 010080e2
	add      r3, r3, #0xc             ; 02028B94 0c3083e2
	cmp      r0, r1                   ; 02028B98 010050e1
	blo      .loc_02028B34            ; 02028B9C e4ffff3a
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02028BA0 f883bde8


Sub_02028BA4::
; Leaf function (calls nothing)
; arm at 0x02028BA4, 0x18 bytes
; called from 3 known site(s)
	.arm
	ldrh     r2, [r0]                 ; 02028BA4 b020d0e1
	cmp      r2, r1                   ; 02028BA8 010052e1
	ldrhi    r0, [r0, #4]             ; 02028BAC 04009085
	addhi    r0, r0, r1, lsl #4       ; 02028BB0 01028080
	movls    r0, #0                   ; 02028BB4 0000a093
	bx       lr                       ; 02028BB8 1eff2fe1


Sub_02028BBC::
; Leaf function (calls nothing)
; arm at 0x02028BBC, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0, #2]             ; 02028BBC b210d0e1
	tst      r1, #1                   ; 02028BC0 010011e3
	ldrh     r1, [r0]                 ; 02028BC4 b010d0e1
	ldrne    r0, [r0, #4]             ; 02028BC8 04009015
	addne    r0, r0, r1, lsl #4       ; 02028BCC 01028010
	ldreq    r0, [r0, #4]             ; 02028BD0 04009005
	addeq    r0, r0, r1, lsl #3       ; 02028BD4 81018000
	bx       lr                       ; 02028BD8 1eff2fe1


Thunk_02028BDC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02028BDC, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02028BDC 04c09fe5
	add      r0, r0, #8               ; 02028BE0 080080e2
	bx       ip                       ; 02028BE4 1cff2fe1
	; func pointer -> Memcpy_02028E98
	.word    0x02028E98          ; 02028BE8


Sub_02028BEC::
; General logic (not yet identified)
; arm at 0x02028BEC, 0x3C bytes
; calls: Strlen_02028E50, Sub_02028C50
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02028BEC 38402de9
	mov      r5, r1                   ; 02028BF0 0150a0e1
	ldr      r1, [pc, #0x28]          ; 02028BF4 28109fe5
	bl       Strlen_02028E50          ; 02028BF8 940000eb
	movs     r4, r0                   ; 02028BFC 0040b0e1
	moveq    r0, #0                   ; 02028C00 0000a003
	streq    r0, [r5]                 ; 02028C04 00008505
	popeq    {r3, r4, r5, pc}         ; 02028C08 3880bd08
	add      r0, r4, #8               ; 02028C0C 080084e2
	bl       Sub_02028C50             ; 02028C10 0e0000eb
	add      r0, r4, #8               ; 02028C14 080084e2
	str      r0, [r5]                 ; 02028C18 000085e5
	mov      r0, #1                   ; 02028C1C 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02028C20 3880bde8
	.word    0x4345424B          ; 02028C24


Sub_02028C28::
; Leaf function (calls nothing)
; arm at 0x02028C28, 0x28 bytes
; called from 2 known site(s)
	.arm
	ldrh     r2, [r0]                 ; 02028C28 b020d0e1
	cmp      r1, r2                   ; 02028C2C 020051e1
	movhs    r0, #0                   ; 02028C30 0000a023
	bxhs     lr                       ; 02028C34 1eff2f21
	ldrh     r2, [r0, #2]             ; 02028C38 b220d0e1
	ldr      r0, [r0, #4]             ; 02028C3C 040090e5
	tst      r2, #1                   ; 02028C40 010012e3
	addne    r0, r0, r1, lsl #4       ; 02028C44 01028010
	addeq    r0, r0, r1, lsl #3       ; 02028C48 81018000
	bx       lr                       ; 02028C4C 1eff2fe1


Sub_02028C50::
; Contains a loop
; arm at 0x02028C50, 0x9C bytes
; calls: Sub_02028BBC, Sub_02028C28, Thunk_02028BDC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02028C50 70402de9
	mov      r5, r0                   ; 02028C54 0050a0e1
	ldr      r1, [r5, #4]             ; 02028C58 041095e5
	add      r1, r1, r5               ; 02028C5C 051081e0
	str      r1, [r5, #4]             ; 02028C60 041085e5
	bl       Sub_02028BBC             ; 02028C64 d4ffffeb
	ldrh     r1, [r5]                 ; 02028C68 b010d5e1
	mov      r4, r0                   ; 02028C6C 0040a0e1
	mov      r6, #0                   ; 02028C70 0060a0e3
	cmp      r1, #0                   ; 02028C74 000051e3
	bls      .loc_02028CAC            ; 02028C78 0b00009a
.loc_02028C7C:
	mov      r0, r5                   ; 02028C7C 0500a0e1
	mov      r1, r6                   ; 02028C80 0610a0e1
	bl       Sub_02028C28             ; 02028C84 e7ffffeb
	ldr      r2, [r0, #4]             ; 02028C88 042090e5
	add      r1, r6, #1               ; 02028C8C 011086e2
	add      r2, r2, r4               ; 02028C90 042082e0
	str      r2, [r0, #4]             ; 02028C94 042080e5
	lsl      r0, r1, #0x10            ; 02028C98 0108a0e1
	ldrh     r1, [r5]                 ; 02028C9C b010d5e1
	lsr      r6, r0, #0x10            ; 02028CA0 2068a0e1
	cmp      r1, r0, lsr #16          ; 02028CA4 200851e1
	bhi      .loc_02028C7C            ; 02028CA8 f3ffff8a
.loc_02028CAC:
	ldr      r0, [r5, #0xc]           ; 02028CAC 0c0095e5
	cmp      r0, #0                   ; 02028CB0 000050e3
	beq      .loc_02028CD0            ; 02028CB4 0500000a
	add      r1, r0, r5               ; 02028CB8 051080e0
	str      r1, [r5, #0xc]           ; 02028CBC 0c1085e5
	ldr      r0, [r1, #4]             ; 02028CC0 040091e5
	add      r0, r0, r1               ; 02028CC4 010080e0
	str      r0, [r1, #4]             ; 02028CC8 040081e5
	str      r1, [r5, #0xc]           ; 02028CCC 0c1085e5
.loc_02028CD0:
	ldr      r0, [r5, #0x14]          ; 02028CD0 140095e5
	cmp      r0, #0                   ; 02028CD4 000050e3
	popeq    {r4, r5, r6, pc}         ; 02028CD8 7080bd08
	add      r0, r0, r5               ; 02028CDC 050080e0
	str      r0, [r5, #0x14]          ; 02028CE0 140085e5
	bl       Thunk_02028BDC           ; 02028CE4 bcffffeb
	pop      {r4, r5, r6, pc}         ; 02028CE8 7080bde8


Sub_02028CEC::
; General logic (not yet identified)
; arm at 0x02028CEC, 0x3C bytes
; calls: Strlen_02028E50, Sub_02028D28
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02028CEC 38402de9
	mov      r5, r1                   ; 02028CF0 0150a0e1
	ldr      r1, [pc, #0x28]          ; 02028CF4 28109fe5
	bl       Strlen_02028E50          ; 02028CF8 540000eb
	movs     r4, r0                   ; 02028CFC 0040b0e1
	moveq    r0, #0                   ; 02028D00 0000a003
	streq    r0, [r5]                 ; 02028D04 00008505
	popeq    {r3, r4, r5, pc}         ; 02028D08 3880bd08
	add      r0, r4, #8               ; 02028D0C 080084e2
	bl       Sub_02028D28             ; 02028D10 040000eb
	add      r0, r4, #8               ; 02028D14 080084e2
	str      r0, [r5]                 ; 02028D18 000085e5
	mov      r0, #1                   ; 02028D1C 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02028D20 3880bde8
	.word    0x43484152          ; 02028D24


Sub_02028D28::
; Leaf function (calls nothing)
; arm at 0x02028D28, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #0x14]          ; 02028D28 141090e5
	add      r1, r1, r0               ; 02028D2C 001081e0
	str      r1, [r0, #0x14]          ; 02028D30 141080e5
	bx       lr                       ; 02028D34 1eff2fe1


Sub_02028D38::
; General logic (not yet identified)
; arm at 0x02028D38, 0x3C bytes
; calls: Strlen_02028E50, Sub_02028D74
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02028D38 38402de9
	mov      r5, r1                   ; 02028D3C 0150a0e1
	ldr      r1, [pc, #0x28]          ; 02028D40 28109fe5
	bl       Strlen_02028E50          ; 02028D44 410000eb
	movs     r4, r0                   ; 02028D48 0040b0e1
	moveq    r0, #0                   ; 02028D4C 0000a003
	streq    r0, [r5]                 ; 02028D50 00008505
	popeq    {r3, r4, r5, pc}         ; 02028D54 3880bd08
	add      r0, r4, #8               ; 02028D58 080084e2
	bl       Sub_02028D74             ; 02028D5C 040000eb
	add      r0, r4, #8               ; 02028D60 080084e2
	str      r0, [r5]                 ; 02028D64 000085e5
	mov      r0, #1                   ; 02028D68 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02028D6C 3880bde8
	.word    0x43484152          ; 02028D70


Sub_02028D74::
; Leaf function (calls nothing)
; arm at 0x02028D74, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #0x14]          ; 02028D74 141090e5
	add      r1, r1, r0               ; 02028D78 001081e0
	str      r1, [r0, #0x14]          ; 02028D7C 141080e5
	bx       lr                       ; 02028D80 1eff2fe1


Sub_02028D84::
; General logic (not yet identified)
; arm at 0x02028D84, 0x3C bytes
; calls: Strlen_02028E50, Sub_02028E0C
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02028D84 38402de9
	mov      r5, r1                   ; 02028D88 0150a0e1
	ldr      r1, [pc, #0x28]          ; 02028D8C 28109fe5
	bl       Strlen_02028E50          ; 02028D90 2e0000eb
	movs     r4, r0                   ; 02028D94 0040b0e1
	moveq    r0, #0                   ; 02028D98 0000a003
	streq    r0, [r5]                 ; 02028D9C 00008505
	popeq    {r3, r4, r5, pc}         ; 02028DA0 3880bd08
	add      r0, r4, #8               ; 02028DA4 080084e2
	bl       Sub_02028E0C             ; 02028DA8 170000eb
	add      r0, r4, #8               ; 02028DAC 080084e2
	str      r0, [r5]                 ; 02028DB0 000085e5
	mov      r0, #1                   ; 02028DB4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02028DB8 3880bde8
	.word    0x504C5454          ; 02028DBC


Sub_02028DC0::
; General logic (not yet identified)
; arm at 0x02028DC0, 0x3C bytes
; calls: Strlen_02028E50, Sub_02028DFC
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02028DC0 38402de9
	mov      r5, r1                   ; 02028DC4 0150a0e1
	ldr      r1, [pc, #0x28]          ; 02028DC8 28109fe5
	bl       Strlen_02028E50          ; 02028DCC 1f0000eb
	movs     r4, r0                   ; 02028DD0 0040b0e1
	moveq    r0, #0                   ; 02028DD4 0000a003
	streq    r0, [r5]                 ; 02028DD8 00008505
	popeq    {r3, r4, r5, pc}         ; 02028DDC 3880bd08
	add      r0, r4, #8               ; 02028DE0 080084e2
	bl       Sub_02028DFC             ; 02028DE4 040000eb
	add      r0, r4, #8               ; 02028DE8 080084e2
	str      r0, [r5]                 ; 02028DEC 000085e5
	mov      r0, #1                   ; 02028DF0 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02028DF4 3880bde8
	.word    0x50434D50          ; 02028DF8


Sub_02028DFC::
; Leaf function (calls nothing)
; arm at 0x02028DFC, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #4]             ; 02028DFC 041090e5
	add      r1, r1, r0               ; 02028E00 001081e0
	str      r1, [r0, #4]             ; 02028E04 041080e5
	bx       lr                       ; 02028E08 1eff2fe1


Sub_02028E0C::
; Leaf function (calls nothing)
; arm at 0x02028E0C, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #0xc]           ; 02028E0C 0c1090e5
	add      r1, r1, r0               ; 02028E10 001081e0
	str      r1, [r0, #0xc]           ; 02028E14 0c1080e5
	bx       lr                       ; 02028E18 1eff2fe1


Sub_02028E1C::
; General logic (not yet identified)
; arm at 0x02028E1C, 0x34 bytes
; calls: Strlen_02028E50
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02028E1C 10402de9
	mov      r4, r1                   ; 02028E20 0140a0e1
	ldr      r1, [pc, #0x20]          ; 02028E24 20109fe5
	bl       Strlen_02028E50          ; 02028E28 080000eb
	cmp      r0, #0                   ; 02028E2C 000050e3
	moveq    r0, #0                   ; 02028E30 0000a003
	streq    r0, [r4]                 ; 02028E34 00008405
	popeq    {r4, pc}                 ; 02028E38 1080bd08
	add      r0, r0, #8               ; 02028E3C 080080e2
	str      r0, [r4]                 ; 02028E40 000084e5
	mov      r0, #1                   ; 02028E44 0100a0e3
	pop      {r4, pc}                 ; 02028E48 1080bde8
	.word    0x5343524E          ; 02028E4C


Strlen_02028E50::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02028E50, 0x48 bytes, class: strlen
; called from 8 known site(s)
	.arm
	ldrh     r2, [r0, #0xc]           ; 02028E50 bc20d0e1
	ldrh     ip, [r0, #0xe]           ; 02028E54 bec0d0e1
	mov      r3, #0                   ; 02028E58 0030a0e3
	add      r0, r0, r2               ; 02028E5C 020080e0
	cmp      ip, #0                   ; 02028E60 00005ce3
	bls      .loc_02028E90            ; 02028E64 0900009a
.loc_02028E68:
	ldr      r2, [r0]                 ; 02028E68 002090e5
	cmp      r2, r1                   ; 02028E6C 010052e1
	bxeq     lr                       ; 02028E70 1eff2f01
	add      r2, r3, #1               ; 02028E74 012083e2
	lsl      r2, r2, #0x10            ; 02028E78 0228a0e1
	ldr      r3, [r0, #4]             ; 02028E7C 043090e5
	cmp      ip, r2, lsr #16          ; 02028E80 22085ce1
	add      r0, r0, r3               ; 02028E84 030080e0
	lsr      r3, r2, #0x10            ; 02028E88 2238a0e1
	bhi      .loc_02028E68            ; 02028E8C f5ffff8a
.loc_02028E90:
	mov      r0, #0                   ; 02028E90 0000a0e3
	bx       lr                       ; 02028E94 1eff2fe1


Memcpy_02028E98::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02028E98, 0x48 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	ldr      r1, [r0, #4]             ; 02028E98 041090e5
	mov      ip, #0                   ; 02028E9C 00c0a0e3
	add      r1, r1, r0               ; 02028EA0 001081e0
	str      r1, [r0, #4]             ; 02028EA4 041080e5
	ldrh     r1, [r0]                 ; 02028EA8 b010d0e1
	cmp      r1, #0                   ; 02028EAC 000051e3
	bxls     lr                       ; 02028EB0 1eff2f91
.loc_02028EB4:
	ldr      r3, [r0, #4]             ; 02028EB4 043090e5
	add      r1, ip, #1               ; 02028EB8 01108ce2
	ldr      r2, [r3, ip, lsl #2]     ; 02028EBC 0c2193e7
	lsl      r1, r1, #0x10            ; 02028EC0 0118a0e1
	add      r2, r0, r2               ; 02028EC4 022080e0
	str      r2, [r3, ip, lsl #2]     ; 02028EC8 0c2183e7
	ldrh     r2, [r0]                 ; 02028ECC b020d0e1
	lsr      ip, r1, #0x10            ; 02028ED0 21c8a0e1
	cmp      r2, r1, lsr #16          ; 02028ED4 210852e1
	bhi      .loc_02028EB4            ; 02028ED8 f5ffff8a
	bx       lr                       ; 02028EDC 1eff2fe1


Gx3d_02028EE0::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; arm at 0x02028EE0, 0xC8 bytes, class: gx3d
; calls: Gx3d_02001B88, Gx3d_02001BEC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02028EE0 38402de9
	sub      sp, sp, #0x38            ; 02028EE4 38d04de2
	ldr      r2, [pc, #0xa0]          ; 02028EE8 a0209fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0xa0]          ; 02028EEC a0109fe5
	lsl      r0, r2, #6               ; 02028EF0 0203a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 02028EF4 002081e5
	str      r0, [sp]                 ; 02028EF8 00008de5
	mov      r1, #0x400000            ; 02028EFC 0115a0e3
	str      r1, [sp, #4]             ; 02028F00 04108de5
	mov      r0, #0                   ; 02028F04 0000a0e3
	str      r1, [sp, #8]             ; 02028F08 08108de5
	mov      r1, #1                   ; 02028F0C 0110a0e3
	str      r1, [sp, #0xc]           ; 02028F10 0c108de5
	mov      r2, r0                   ; 02028F14 0020a0e1
	mov      r1, #0xc0000             ; 02028F18 0317a0e3
	mov      r3, #0x100000            ; 02028F1C 0136a0e3
	str      r0, [sp, #0x10]          ; 02028F20 10008de5
	bl       Gx3d_02001B88            ; 02028F24 1763ffeb
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x68]          ; 02028F28 68109fe5
	mov      r5, #0                   ; 02028F2C 0050a0e3
	; ptr 0x0211BF5C
	ldr      r0, [pc, #0x64]          ; 02028F30 64009fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r5, [r1]                 ; 02028F34 005081e5
	add      r4, sp, #0x2c            ; 02028F38 2c408de2
	; ptr 0x0211BF68
	ldr      ip, [pc, #0x5c]          ; 02028F3C 5cc09fe5
	add      lr, sp, #0x20            ; 02028F40 20e08de2
	ldm      r0, {r0, r1, r2}         ; 02028F44 070090e8
	stm      lr, {r0, r1, r2}         ; 02028F48 07008ee8
	add      r3, sp, #0x14            ; 02028F4C 14308de2
	ldm      ip, {r0, r1, r2}         ; 02028F50 07009ce8
	stm      r3, {r0, r1, r2}         ; 02028F54 070083e8
	mov      r2, r3                   ; 02028F58 0320a0e1
	str      r5, [r4]                 ; 02028F5C 005084e5
	str      r5, [r4, #4]             ; 02028F60 045084e5
	str      r5, [r4, #8]             ; 02028F64 085084e5
	mov      r0, r4                   ; 02028F68 0400a0e1
	mov      r1, lr                   ; 02028F6C 0e10a0e1
	mov      r3, #1                   ; 02028F70 0130a0e3
	str      r5, [sp]                 ; 02028F74 00508de5
	bl       Gx3d_02001BEC            ; 02028F78 1b63ffeb
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [pc, #0x20]          ; 02028F7C 20009fe5
	mov      r1, #1                   ; 02028F80 0110a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0]                 ; 02028F84 001080e5
	add      sp, sp, #0x38            ; 02028F88 38d08de2
	pop      {r3, r4, r5, pc}         ; 02028F8C 3880bde8
	.word    0xBFFF0000          ; 02028F90
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000580          ; 02028F94
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x0400044C          ; 02028F98
	.word    0x0211BF5C          ; 02028F9C
	.word    0x0211BF68          ; 02028FA0
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000440          ; 02028FA4


Thunk_02028FA8::
; Thunk/veneer: forwards control to another routine
; arm at 0x02028FA8, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02028FA8 04109fe5
	str      r0, [r1, #4]             ; 02028FAC 040081e5
	bx       lr                       ; 02028FB0 1eff2fe1
	.word    0x021621DC          ; 02028FB4


NnsSub_02028FB8::
; General logic (not yet identified)
; arm at 0x02028FB8, 0x114 bytes
; calls: NnsSub_02029354
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02028FB8 10402de9
	mov      r4, r0                   ; 02028FBC 0040a0e1
	ldr      r0, [r4, #0x18]          ; 02028FC0 180094e5
	cmp      r0, #0                   ; 02028FC4 000050e3
	ldreq    r0, [r4, #0x1c]          ; 02028FC8 1c009405
	ldreq    r0, [r0, #8]             ; 02028FCC 08009005
	cmp      r0, #3                   ; 02028FD0 030050e3
	cmpne    r0, #4                   ; 02028FD4 04005013
	bne      .loc_02029054            ; 02028FD8 1d00001a
	ldr      r0, [r4, #8]             ; 02028FDC 080094e5
	eor      r0, r0, #1               ; 02028FE0 010020e2
	str      r0, [r4, #8]             ; 02028FE4 080084e5
	ldr      r1, [r4, #0x1c]          ; 02028FE8 1c1094e5
	ldr      r2, [r4]                 ; 02028FEC 002094e5
	ldrh     r0, [r1, #2]             ; 02028FF0 b200d1e1
	ldr      r1, [r1, #0xc]           ; 02028FF4 0c1091e5
	add      r0, r1, r0, lsl #3       ; 02028FF8 800181e0
	sub      r0, r0, #8               ; 02028FFC 080040e2
	cmp      r2, r0                   ; 02029000 000052e1
	bhi      .loc_0202909C            ; 02029004 2400008a
	ldr      r0, [r4, #0x20]          ; 02029008 200094e5
	cmp      r0, #1                   ; 0202900C 010050e3
	bne      .loc_02029024            ; 02029010 0300001a
	ldr      r0, [r4, #0x24]          ; 02029014 240094e5
	ldr      r1, [r4, #0x10]          ; 02029018 101094e5
	ldr      r2, [r4, #0x28]          ; 0202901C 282094e5
	blx      r2                       ; 02029020 32ff2fe1
.loc_02029024:
	ldr      r0, [r4, #0x18]          ; 02029024 180094e5
	cmp      r0, #0                   ; 02029028 000050e3
	ldreq    r0, [r4, #0x1c]          ; 0202902C 1c009405
	ldreq    r0, [r0, #8]             ; 02029030 08009005
	cmp      r0, #2                   ; 02029034 020050e3
	cmpne    r0, #4                   ; 02029038 04005013
	movne    r0, #0                   ; 0202903C 0000a013
	strne    r0, [r4, #0xc]           ; 02029040 0c008415
	bne      .loc_0202909C            ; 02029044 1400001a
	mov      r0, r4                   ; 02029048 0400a0e1
	bl       NnsSub_02029354          ; 0202904C c00000eb
	b        .loc_0202909C            ; 02029050 110000ea
.loc_02029054:
	ldr      r0, [r4, #0x20]          ; 02029054 200094e5
	cmp      r0, #1                   ; 02029058 010050e3
	bne      .loc_02029070            ; 0202905C 0300001a
	ldr      r0, [r4, #0x24]          ; 02029060 240094e5
	ldr      r1, [r4, #0x10]          ; 02029064 101094e5
	ldr      r2, [r4, #0x28]          ; 02029068 282094e5
	blx      r2                       ; 0202906C 32ff2fe1
.loc_02029070:
	ldr      r0, [r4, #0x18]          ; 02029070 180094e5
	cmp      r0, #0                   ; 02029074 000050e3
	ldreq    r0, [r4, #0x1c]          ; 02029078 1c009405
	ldreq    r0, [r0, #8]             ; 0202907C 08009005
	cmp      r0, #2                   ; 02029080 020050e3
	cmpne    r0, #4                   ; 02029084 04005013
	movne    r0, #0                   ; 02029088 0000a013
	strne    r0, [r4, #0xc]           ; 0202908C 0c008415
	bne      .loc_0202909C            ; 02029090 0100001a
	mov      r0, r4                   ; 02029094 0400a0e1
	bl       NnsSub_02029354          ; 02029098 ad0000eb
.loc_0202909C:
	ldr      r1, [r4, #0x1c]          ; 0202909C 1c1094e5
	ldr      r2, [r4]                 ; 020290A0 002094e5
	ldrh     r0, [r1]                 ; 020290A4 b000d1e1
	ldr      r1, [r1, #0xc]           ; 020290A8 0c1091e5
	add      r0, r1, r0, lsl #3       ; 020290AC 800181e0
	sub      r0, r0, #8               ; 020290B0 080040e2
	cmp      r2, r0                   ; 020290B4 000052e1
	strhi    r0, [r4]                 ; 020290B8 00008485
	pophi    {r4, pc}                 ; 020290BC 1080bd88
	cmp      r2, r1                   ; 020290C0 010052e1
	strlo    r1, [r4]                 ; 020290C4 00108435
	pop      {r4, pc}                 ; 020290C8 1080bde8


Sub_020290CC::
; Leaf function (calls nothing)
; arm at 0x020290CC, 0x38 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #0x1c]          ; 020290CC 1c3090e5
	ldrh     r2, [r3]                 ; 020290D0 b020d3e1
	cmp      r1, r2                   ; 020290D4 020051e1
	bhs      .loc_020290FC            ; 020290D8 0700002a
	ldr      r2, [r3, #0xc]           ; 020290DC 0c2093e5
	add      r2, r2, r1, lsl #3       ; 020290E0 812182e0
	str      r2, [r0]                 ; 020290E4 002080e5
	ldrh     r1, [r2, #4]             ; 020290E8 b410d2e1
	cmp      r1, #0                   ; 020290EC 000051e3
	strne    r2, [r0, #4]             ; 020290F0 04208015
	mov      r0, #1                   ; 020290F4 0100a0e3
	bx       lr                       ; 020290F8 1eff2fe1
.loc_020290FC:
	mov      r0, #0                   ; 020290FC 0000a0e3
	bx       lr                       ; 02029100 1eff2fe1


Thunk_02029104::
; Thunk/veneer: forwards control to another routine
; arm at 0x02029104, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #4]             ; 02029104 040090e5
	ldr      r0, [r0]                 ; 02029108 000090e5
	bx       lr                       ; 0202910C 1eff2fe1


NnsAnimTick::
; NNS cell animation tick: currentTime += frames * controller speed (+0x14);
; advances through frames while currentTime >= frame duration (<< 12).
; arm at 0x02029110, 0x1B4 bytes
; calls: Thunk_0201C338, NnsSub_02028FB8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02029110 f84f2de9
	mov      sl, r0                   ; 02029114 00a0a0e1
	ldr      r0, [sl, #0xc]           ; 02029118 0c009ae5
	mov      sb, #0                   ; 0202911C 0090a0e3
	cmp      r0, #1                   ; 02029120 010050e3
	movne    r0, sb                   ; 02029124 0900a011
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02029128 f88fbd18
	ldr      r0, [sl, #0x14]          ; 0202912C 14009ae5
	smull    r2, r1, r0, r1           ; 02029130 9021c1e0
	adds     r0, r2, #0x800           ; 02029134 020b92e2
	adc      r1, r1, sb               ; 02029138 0910a1e0
	lsr      r0, r0, #0xc             ; 0202913C 2006a0e1
	orr      r0, r0, r1, lsl #20      ; 02029140 010a80e1
	bl       Thunk_0201C338           ; 02029144 7bccffeb
	mov      r4, #1                   ; 02029148 0140a0e3
	ldr      r1, [sl, #0x10]          ; 0202914C 10109ae5
	mov      fp, sb                   ; 02029150 09b0a0e1
	add      r0, r1, r0               ; 02029154 000081e0
	str      r0, [sl, #0x10]          ; 02029158 10008ae5
	mov      r8, r4                   ; 0202915C 0480a0e1
	mov      r7, sb                   ; 02029160 0970a0e1
	mov      r5, sb                   ; 02029164 0950a0e1
	mov      r6, r4                   ; 02029168 0460a0e1
	b        .loc_0202928C            ; 0202916C 460000ea
.loc_02029170:
	ldr      r0, [sl]                 ; 02029170 00009ae5
	ldr      r1, [sl, #0x10]          ; 02029174 10109ae5
	ldrh     r0, [r0, #4]             ; 02029178 b400d0e1
	mov      sb, r8                   ; 0202917C 0890a0e1
	sub      r0, r1, r0, lsl #12      ; 02029180 000641e0
	str      r0, [sl, #0x10]          ; 02029184 10008ae5
	ldr      r0, [sl, #0x14]          ; 02029188 14009ae5
	cmp      r0, #0                   ; 0202918C 000050e3
	movgt    r1, r8                   ; 02029190 0810a0c1
	ldr      r0, [sl, #8]             ; 02029194 08009ae5
	movle    r1, r7                   ; 02029198 0710a0d1
	teq      r1, r0                   ; 0202919C 000031e1
	ldr      r0, [sl]                 ; 020291A0 00009ae5
	addne    r0, r0, #8               ; 020291A4 08008012
	subeq    r0, r0, #8               ; 020291A8 08004002
	str      r0, [sl]                 ; 020291AC 00008ae5
	ldr      r1, [sl, #0x14]          ; 020291B0 14109ae5
	ldr      r0, [sl]                 ; 020291B4 00009ae5
	cmp      r1, #0                   ; 020291B8 000051e3
	movgt    r2, r6                   ; 020291BC 0620a0c1
	ldr      r1, [sl, #8]             ; 020291C0 08109ae5
	movle    r2, r5                   ; 020291C4 0520a0d1
	teq      r2, r1                   ; 020291C8 010032e1
	ldr      r1, [sl, #0x1c]          ; 020291CC 1c109ae5
	ldr      r2, [r1, #0xc]           ; 020291D0 0c2091e5
	beq      .loc_020291F0            ; 020291D4 0500000a
	ldrh     r1, [r1]                 ; 020291D8 b010d1e1
	add      r1, r2, r1, lsl #3       ; 020291DC 811182e0
	cmp      r0, r1                   ; 020291E0 010050e1
	movhs    r0, r4                   ; 020291E4 0400a021
	movlo    r0, fp                   ; 020291E8 0b00a031
	b        .loc_02029208            ; 020291EC 050000ea
.loc_020291F0:
	ldrh     r1, [r1, #2]             ; 020291F0 b210d1e1
	add      r1, r2, r1, lsl #3       ; 020291F4 811182e0
	sub      r1, r1, #8               ; 020291F8 081041e2
	cmp      r0, r1                   ; 020291FC 010050e1
	movls    r0, #1                   ; 02029200 0100a093
	movhi    r0, #0                   ; 02029204 0000a083
.loc_02029208:
	cmp      r0, #0                   ; 02029208 000050e3
	beq      .loc_02029218            ; 0202920C 0100000a
	mov      r0, sl                   ; 02029210 0a00a0e1
	bl       NnsSub_02028FB8          ; 02029214 67ffffeb
.loc_02029218:
	ldr      r1, [sl]                 ; 02029218 00109ae5
	ldrh     r0, [r1, #4]             ; 0202921C b400d1e1
	cmp      r0, #0                   ; 02029220 000050e3
	strne    r1, [sl, #4]             ; 02029224 04108a15
	ldr      r0, [sl, #0x20]          ; 02029228 20009ae5
	cmp      r0, #0                   ; 0202922C 000050e3
	beq      .loc_0202928C            ; 02029230 1500000a
	ldr      r0, [sl, #0x1c]          ; 02029234 1c009ae5
	ldr      r2, [sl, #0x20]          ; 02029238 20209ae5
	ldr      r0, [r0, #0xc]           ; 0202923C 0c0090e5
	cmp      r2, #2                   ; 02029240 020052e3
	ldr      r1, [sl]                 ; 02029244 00109ae5
	sub      r0, r1, r0               ; 02029248 000041e0
	lsl      r0, r0, #0xd             ; 0202924C 8006a0e1
	lsr      r1, r0, #0x10            ; 02029250 2018a0e1
	beq      .loc_02029264            ; 02029254 0200000a
	cmp      r2, #3                   ; 02029258 030052e3
	beq      .loc_02029280            ; 0202925C 0700000a
	b        .loc_0202928C            ; 02029260 090000ea
.loc_02029264:
	ldrh     r0, [sl, #0x2c]          ; 02029264 bc02dae1
	cmp      r1, r0                   ; 02029268 000051e1
	bne      .loc_0202928C            ; 0202926C 0600001a
	ldr      r0, [sl, #0x24]          ; 02029270 24009ae5
	ldr      r2, [sl, #0x28]          ; 02029274 28209ae5
	blx      r2                       ; 02029278 32ff2fe1
	b        .loc_0202928C            ; 0202927C 020000ea
.loc_02029280:
	ldr      r0, [sl, #0x24]          ; 02029280 24009ae5
	ldr      r2, [sl, #0x28]          ; 02029284 28209ae5
	blx      r2                       ; 02029288 32ff2fe1
.loc_0202928C:
	ldr      r0, [sl, #0xc]           ; 0202928C 0c009ae5
	cmp      r0, #0                   ; 02029290 000050e3
	beq      .loc_020292B0            ; 02029294 0500000a
	ldr      r0, [sl]                 ; 02029298 00009ae5
	ldr      r1, [sl, #0x10]          ; 0202929C 10109ae5
	ldrh     r0, [r0, #4]             ; 020292A0 b400d0e1
	cmp      r1, r0, lsl #12          ; 020292A4 000651e1
	movge    r0, #1                   ; 020292A8 0100a0a3
	bge      .loc_020292B4            ; 020292AC 000000aa
.loc_020292B0:
	mov      r0, #0                   ; 020292B0 0000a0e3
.loc_020292B4:
	cmp      r0, #0                   ; 020292B4 000050e3
	bne      .loc_02029170            ; 020292B8 acffff1a
	mov      r0, sb                   ; 020292BC 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020292C0 f88fbde8


Sub_020292C4::
; General logic (not yet identified)
; arm at 0x020292C4, 0x1C bytes
; calls: Sub_020290CC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020292C4 10402de9
	mov      r4, r0                   ; 020292C8 0040a0e1
	bl       Sub_020290CC             ; 020292CC 7effffeb
	cmp      r0, #0                   ; 020292D0 000050e3
	movne    r1, #0                   ; 020292D4 0010a013
	strne    r1, [r4, #0x10]          ; 020292D8 10108415
	pop      {r4, pc}                 ; 020292DC 1080bde8


ObjSub_020292E0::
; Leaf function (calls nothing)
; arm at 0x020292E0, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [r0, #0x1c]          ; 020292E0 1c1090e5
	ldr      r2, [r0]                 ; 020292E4 002090e5
	ldr      r0, [r1, #0xc]           ; 020292E8 0c0091e5
	sub      r0, r2, r0               ; 020292EC 000042e0
	lsl      r0, r0, #0xd             ; 020292F0 8006a0e1
	lsr      r0, r0, #0x10            ; 020292F4 2008a0e1
	bx       lr                       ; 020292F8 1eff2fe1


ObjSub_020292FC::
; General logic (not yet identified)
; arm at 0x020292FC, 0x40 bytes
; calls: ObjSub_0202933C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020292FC 10402de9
	mov      r4, r0                   ; 02029300 0040a0e1
	add      r0, r4, #0x20            ; 02029304 200084e2
	bl       ObjSub_0202933C          ; 02029308 0b0000eb
	mov      r1, #0                   ; 0202930C 0010a0e3
	str      r1, [r4]                 ; 02029310 001084e5
	str      r1, [r4, #4]             ; 02029314 041084e5
	str      r1, [r4, #8]             ; 02029318 081084e5
	mov      r0, #1                   ; 0202931C 0100a0e3
	str      r0, [r4, #0xc]           ; 02029320 0c0084e5
	str      r1, [r4, #0x10]          ; 02029324 101084e5
	mov      r0, #0x1000              ; 02029328 010aa0e3
	str      r0, [r4, #0x14]          ; 0202932C 140084e5
	str      r1, [r4, #0x18]          ; 02029330 181084e5
	str      r1, [r4, #0x1c]          ; 02029334 1c1084e5
	pop      {r4, pc}                 ; 02029338 1080bde8


ObjSub_0202933C::
; Leaf function (calls nothing)
; arm at 0x0202933C, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 0202933C 0010a0e3
	str      r1, [r0]                 ; 02029340 001080e5
	str      r1, [r0, #4]             ; 02029344 041080e5
	str      r1, [r0, #8]             ; 02029348 081080e5
	strh     r1, [r0, #0xc]           ; 0202934C bc10c0e1
	bx       lr                       ; 02029350 1eff2fe1


NnsSub_02029354::
; Leaf function (calls nothing)
; arm at 0x02029354, 0x60 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #0x14]          ; 02029354 141090e5
	cmp      r1, #0                   ; 02029358 000051e3
	movgt    r2, #1                   ; 0202935C 0120a0c3
	ldr      r1, [r0, #8]             ; 02029360 081090e5
	movle    r2, #0                   ; 02029364 0020a0d3
	teq      r2, r1                   ; 02029368 010032e1
	ldr      r2, [r0, #0x1c]          ; 0202936C 1c2090e5
	beq      .loc_02029384            ; 02029370 0300000a
	ldrh     r1, [r2, #2]             ; 02029374 b210d2e1
	ldr      r2, [r2, #0xc]           ; 02029378 0c2092e5
	add      r1, r2, r1, lsl #3       ; 0202937C 811182e0
	b        .loc_02029394            ; 02029380 030000ea
.loc_02029384:
	ldrh     r1, [r2]                 ; 02029384 b010d2e1
	ldr      r2, [r2, #0xc]           ; 02029388 0c2092e5
	add      r1, r2, r1, lsl #3       ; 0202938C 811182e0
	sub      r1, r1, #8               ; 02029390 081041e2
.loc_02029394:
	str      r1, [r0]                 ; 02029394 001080e5
	ldr      r2, [r0]                 ; 02029398 002090e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0202939C 0cc09fe5
	mov      r1, #0                   ; 020293A0 0010a0e3
	str      r2, [r0, #4]             ; 020293A4 042080e5
	str      r1, [r0, #0x10]          ; 020293A8 101080e5
	bx       ip                       ; 020293AC 1cff2fe1
	; func pointer -> NnsAnimTick
	.word    0x02029110          ; 020293B0


ObjSub_020293B4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020293B4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020293B4 04c09fe5
	str      r1, [r0, #0x1c]          ; 020293B8 1c1080e5
	bx       ip                       ; 020293BC 1cff2fe1
	; func pointer -> NnsSub_02029354
	.word    0x02029354          ; 020293C0


Sub_020293C4::
; Leaf function (calls nothing)
; arm at 0x020293C4, 0x14 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 020293C4 08c09fe5
	add      r1, r1, #0x400           ; 020293C8 011b81e2
	add      r1, r1, #0x7000000       ; 020293CC 071481e2
	bx       ip                       ; 020293D0 1cff2fe1
	; func pointer -> Memcpy_02007EA8
	.word    0x02007EA8          ; 020293D4


Thunk_020293D8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020293D8, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020293D8 04c09fe5
	add      r1, r1, #0x7000000       ; 020293DC 071481e2
	bx       ip                       ; 020293E0 1cff2fe1
	; func pointer -> Memcpy_02007EA8
	.word    0x02007EA8          ; 020293E4


Sub_020293E8::
; General logic (not yet identified)
; arm at 0x020293E8, 0xC0 bytes
; calls: Memset_02007E90
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020293E8 08402de9
	ldr      r1, [pc, #0x8c]          ; 020293EC 8c109fe5
	mov      r0, #0xc0                ; 020293F0 c000a0e3
	mov      r2, #0x400               ; 020293F4 012ba0e3
	bl       Memset_02007E90          ; 020293F8 a47affeb
	ldr      r1, [pc, #0x80]          ; 020293FC 80109fe5
	mov      r0, #0xc0                ; 02029400 c000a0e3
	mov      r2, #0x400               ; 02029404 012ba0e3
	bl       Memset_02007E90          ; 02029408 a07affeb
	ldr      r1, [pc, #0x74]          ; 0202940C 74109fe5
	mov      r0, #0xc0                ; 02029410 c000a0e3
	mov      r2, #0x400               ; 02029414 012ba0e3
	bl       Memset_02007E90          ; 02029418 9c7affeb
	ldr      r0, [pc, #0x68]          ; 0202941C 68009fe5
	ldr      r1, [pc, #0x68]          ; 02029420 68109fe5
	mov      r2, #0x100               ; 02029424 012ca0e3
	bl       Memset_02007E90          ; 02029428 987affeb
	ldr      r0, [pc, #0x58]          ; 0202942C 58009fe5
	ldr      r1, [pc, #0x5c]          ; 02029430 5c109fe5
	mov      r2, #0x100               ; 02029434 012ca0e3
	bl       Memset_02007E90          ; 02029438 947affeb
	ldr      r0, [pc, #0x48]          ; 0202943C 48009fe5
	ldr      r1, [pc, #0x50]          ; 02029440 50109fe5
	mov      r2, #0x100               ; 02029444 012ca0e3
	bl       Memset_02007E90          ; 02029448 907affeb
	ldr      r0, [pc, #0x38]          ; 0202944C 38009fe5
	ldr      r1, [pc, #0x44]          ; 02029450 44109fe5
	mov      r2, #0x40                ; 02029454 4020a0e3
	bl       Memset_02007E90          ; 02029458 8c7affeb
	ldr      r0, [pc, #0x28]          ; 0202945C 28009fe5
	ldr      r1, [pc, #0x38]          ; 02029460 38109fe5
	mov      r2, #0x40                ; 02029464 4020a0e3
	bl       Memset_02007E90          ; 02029468 887affeb
	ldr      r0, [pc, #0x18]          ; 0202946C 18009fe5
	ldr      r1, [pc, #0x2c]          ; 02029470 2c109fe5
	mov      r2, #0x40                ; 02029474 4020a0e3
	bl       Memset_02007E90          ; 02029478 847affeb
	pop      {r3, pc}                 ; 0202947C 0880bde8
	.word    0x02162324          ; 02029480
	.word    0x02162864          ; 02029484
	.word    0x02162DA4          ; 02029488
	.word    0x0000FFFF          ; 0202948C
	.word    0x02162224          ; 02029490
	.word    0x02162764          ; 02029494
	.word    0x02162CA4          ; 02029498
	.word    0x02162724          ; 0202949C
	.word    0x02162C64          ; 020294A0
	.word    0x021631A4          ; 020294A4


Sub_020294A8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020294A8, 0x15C bytes
; calls: Memset_02007E90
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020294A8 f0412de9
	ldr      r4, [pc, #0x144]         ; 020294AC 44419fe5
	mov      r5, r3                   ; 020294B0 0350a0e1
	mov      r3, #0x540               ; 020294B4 153da0e3
	mov      r6, r2                   ; 020294B8 0260a0e1
	mla      r4, r5, r3, r4           ; 020294BC 954324e0
	mov      r7, r1                   ; 020294C0 0170a0e1
	sub      r1, r6, #1               ; 020294C4 011046e2
	add      r1, r7, r1               ; 020294C8 011087e0
	lsl      r1, r1, #0x10            ; 020294CC 0118a0e1
	lsr      r2, r1, #0x10            ; 020294D0 2128a0e1
	add      ip, r4, r7, lsl #1       ; 020294D4 87c084e0
	add      r3, r4, r2, lsl #1       ; 020294D8 823084e0
	mov      r8, r0                   ; 020294DC 0080a0e1
	cmp      ip, r3                   ; 020294E0 03005ce1
	bhi      .loc_02029508            ; 020294E4 0700008a
	ldr      r0, [pc, #0x10c]         ; 020294E8 0c019fe5
.loc_020294EC:
	ldrh     r1, [ip]                 ; 020294EC b010dce1
	cmp      r1, r0                   ; 020294F0 000051e1
	movne    r0, #0                   ; 020294F4 0000a013
	bne      .loc_0202950C            ; 020294F8 0300001a
	add      ip, ip, #2               ; 020294FC 02c08ce2
	cmp      ip, r3                   ; 02029500 03005ce1
	bls      .loc_020294EC            ; 02029504 f8ffff9a
.loc_02029508:
	mov      r0, #1                   ; 02029508 0100a0e3
.loc_0202950C:
	cmp      r0, #0                   ; 0202950C 000050e3
	beq      .loc_02029550            ; 02029510 0e00000a
	ldr      r0, [pc, #0xe4]          ; 02029514 e4009fe5
	sub      r1, r2, r7               ; 02029518 071042e0
	ldrh     lr, [r0]                 ; 0202951C b0e0d0e1
	add      r3, r1, #1               ; 02029520 013081e2
	add      r1, r4, r7, lsl #1       ; 02029524 871084e0
	add      ip, lr, #1               ; 02029528 01c08ee2
	strh     ip, [r0]                 ; 0202952C b0c0c0e1
	strh     lr, [r8, #0x10]          ; 02029530 b0e1c8e1
	strh     r7, [r8, #4]             ; 02029534 b470c8e1
	strh     r2, [r8, #6]             ; 02029538 b620c8e1
	strh     r7, [r8, #8]             ; 0202953C b870c8e1
	ldrh     r0, [r8, #0x10]          ; 02029540 b001d8e1
	lsl      r2, r3, #1               ; 02029544 8320a0e1
	bl       Memset_02007E90          ; 02029548 507affeb
	b        .loc_02029558            ; 0202954C 010000ea
.loc_02029550:
	mov      r0, #0                   ; 02029550 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02029554 f081bde8
.loc_02029558:
	lsl      r0, r6, #0xe             ; 02029558 0607a0e1
	lsr      r1, r0, #0x10            ; 0202955C 2018a0e1
	lsl      r0, r7, #0xe             ; 02029560 0707a0e1
	sub      r1, r1, #1               ; 02029564 011041e2
	add      r1, r1, r0, lsr #16      ; 02029568 201881e0
	lsl      r2, r1, #0x10            ; 0202956C 0128a0e1
	lsr      r1, r0, #0x10            ; 02029570 2018a0e1
	add      r4, r4, #0x500           ; 02029574 054c84e2
	lsr      r3, r2, #0x10            ; 02029578 2238a0e1
	add      r7, r4, r1, lsl #1       ; 0202957C 817084e0
	add      r6, r4, r3, lsl #1       ; 02029580 836084e0
	cmp      r7, r6                   ; 02029584 060057e1
	bhi      .loc_020295AC            ; 02029588 0700008a
	ldr      r0, [pc, #0x68]          ; 0202958C 68009fe5
.loc_02029590:
	ldrh     r2, [r7]                 ; 02029590 b020d7e1
	cmp      r2, r0                   ; 02029594 000052e1
	movne    r0, #0                   ; 02029598 0000a013
	bne      .loc_020295B0            ; 0202959C 0300001a
	add      r7, r7, #2               ; 020295A0 027087e2
	cmp      r7, r6                   ; 020295A4 060057e1
	bls      .loc_02029590            ; 020295A8 f8ffff9a
.loc_020295AC:
	mov      r0, #1                   ; 020295AC 0100a0e3
.loc_020295B0:
	cmp      r0, #0                   ; 020295B0 000050e3
	beq      .loc_020295E0            ; 020295B4 0900000a
	strh     r1, [r8, #0xa]           ; 020295B8 ba10c8e1
	strh     r3, [r8, #0xc]           ; 020295BC bc30c8e1
	strh     r1, [r8, #0xe]           ; 020295C0 be10c8e1
	sub      r0, r3, r1               ; 020295C4 010043e0
	add      r2, r0, #1               ; 020295C8 012080e2
	ldrh     r0, [r8, #0x10]          ; 020295CC b001d8e1
	add      r1, r4, r1, lsl #1       ; 020295D0 811084e0
	lsl      r2, r2, #1               ; 020295D4 8220a0e1
	bl       Memset_02007E90          ; 020295D8 2c7affeb
	b        .loc_020295E8            ; 020295DC 010000ea
.loc_020295E0:
	mov      r0, #0                   ; 020295E0 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020295E4 f081bde8
.loc_020295E8:
	mov      r0, #1                   ; 020295E8 0100a0e3
	str      r0, [r8, #0x14]          ; 020295EC 140088e5
	str      r5, [r8]                 ; 020295F0 005088e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020295F4 f081bde8
	.word    0x02162224          ; 020295F8
	.word    0x0000FFFF          ; 020295FC
	.word    0x02162220          ; 02029600


Sub_02029604::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02029604, 0xD0 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02029604 38402de9
	ldrh     ip, [r0, #6]             ; 02029608 b6c0d0e1
	ldrh     r5, [r0, #8]             ; 0202960C b850d0e1
	mov      r4, #0                   ; 02029610 0040a0e3
	add      r3, ip, #1               ; 02029614 01308ce2
	cmp      r5, r3                   ; 02029618 030055e1
	bgt      .loc_0202962C            ; 0202961C 020000ca
	ldrh     r3, [r0, #4]             ; 02029620 b430d0e1
	cmp      r3, ip                   ; 02029624 0c0053e1
	movls    r4, #1                   ; 02029628 0140a093
.loc_0202962C:
	cmp      r4, #0                   ; 0202962C 000054e3
	moveq    r3, #0                   ; 02029630 0030a003
	beq      .loc_02029648            ; 02029634 0300000a
	sub      r3, ip, r5               ; 02029638 05304ce0
	add      r3, r3, #1               ; 0202963C 013083e2
	lsl      r3, r3, #0x10            ; 02029640 0338a0e1
	lsr      r3, r3, #0x10            ; 02029644 2338a0e1
.loc_02029648:
	cmp      r3, r2                   ; 02029648 020053e1
	movhs    r3, #1                   ; 0202964C 0130a023
	movlo    r3, #0                   ; 02029650 0030a033
	cmp      r3, #0                   ; 02029654 000053e3
	beq      .loc_020296C8            ; 02029658 1a00000a
	ldr      lr, [r0]                 ; 0202965C 00e090e5
	ldr      ip, [pc, #0x68]          ; 02029660 68c09fe5
	mov      r3, #0x540               ; 02029664 153da0e3
	mla      ip, lr, r3, ip           ; 02029668 9ec32ce0
	ldrh     r3, [r0, #8]             ; 0202966C b830d0e1
	add      ip, ip, #0x100           ; 02029670 01cc8ce2
	cmp      r2, #0                   ; 02029674 000052e3
	add      r5, ip, r3, lsl #3       ; 02029678 83518ce0
	mov      r4, #0                   ; 0202967C 0040a0e3
	ble      .loc_020296C0            ; 02029680 0e0000da
.loc_02029684:
	ldrh     lr, [r1]                 ; 02029684 b0e0d1e1
	lsl      r3, r4, #3               ; 02029688 8431a0e1
	add      ip, r5, r4, lsl #3       ; 0202968C 84c185e0
	strh     lr, [r5, r3]             ; 02029690 b3e085e1
	ldrh     r3, [r1, #2]             ; 02029694 b230d1e1
	add      r4, r4, #1               ; 02029698 014084e2
	cmp      r4, r2                   ; 0202969C 020054e1
	strh     r3, [ip, #2]             ; 020296A0 b230cce1
	ldrh     r3, [r1, #4]             ; 020296A4 b430d1e1
	add      r1, r1, #8               ; 020296A8 081081e2
	strh     r3, [ip, #4]             ; 020296AC b430cce1
	ldrh     r3, [r0, #8]             ; 020296B0 b830d0e1
	add      r3, r3, #1               ; 020296B4 013083e2
	strh     r3, [r0, #8]             ; 020296B8 b830c0e1
	blt      .loc_02029684            ; 020296BC f0ffffba
.loc_020296C0:
	mov      r0, #1                   ; 020296C0 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020296C4 3880bde8
.loc_020296C8:
	mov      r0, #0                   ; 020296C8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020296CC 3880bde8
	.word    0x02162224          ; 020296D0


Sub_020296D4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020296D4, 0xE4 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020296D4 10402de9
	ldrh     lr, [r0, #6]             ; 020296D8 b6e0d0e1
	ldrh     ip, [r0, #8]             ; 020296DC b8c0d0e1
	mov      r4, #0                   ; 020296E0 0040a0e3
	add      r3, lr, #1               ; 020296E4 01308ee2
	cmp      ip, r3                   ; 020296E8 03005ce1
	bgt      .loc_020296FC            ; 020296EC 020000ca
	ldrh     r3, [r0, #4]             ; 020296F0 b430d0e1
	cmp      r3, lr                   ; 020296F4 0e0053e1
	movls    r4, #1                   ; 020296F8 0140a093
.loc_020296FC:
	cmp      r4, #0                   ; 020296FC 000054e3
	moveq    r3, #0                   ; 02029700 0030a003
	beq      .loc_02029718            ; 02029704 0300000a
	sub      r3, lr, ip               ; 02029708 0c304ee0
	add      r3, r3, #1               ; 0202970C 013083e2
	lsl      r3, r3, #0x10            ; 02029710 0338a0e1
	lsr      r3, r3, #0x10            ; 02029714 2338a0e1
.loc_02029718:
	cmp      r3, #1                   ; 02029718 010053e3
	movhs    r3, #1                   ; 0202971C 0130a023
	movlo    r3, #0                   ; 02029720 0030a033
	cmp      r3, #0                   ; 02029724 000053e3
	beq      .loc_020297A8            ; 02029728 1e00000a
	ldr      r4, [r0]                 ; 0202972C 004090e5
	ldr      ip, [pc, #0x78]          ; 02029730 78c09fe5
	mov      r3, #0x540               ; 02029734 153da0e3
	mla      ip, r4, r3, ip           ; 02029738 94c32ce0
	ldrh     r3, [r0, #8]             ; 0202973C b830d0e1
	add      r4, ip, #0x100           ; 02029740 014c8ce2
	ldrh     ip, [r1]                 ; 02029744 b0c0d1e1
	lsl      lr, r3, #3               ; 02029748 83e1a0e1
	add      r3, r4, r3, lsl #3       ; 0202974C 833184e0
	strh     ip, [r4, lr]             ; 02029750 bec084e1
	ldrh     lr, [r1, #2]             ; 02029754 b2e0d1e1
	ldr      ip, [pc, #0x54]          ; 02029758 54c09fe5
	strh     lr, [r3, #2]             ; 0202975C b2e0c3e1
	ldrh     r1, [r1, #4]             ; 02029760 b410d1e1
	cmp      r2, ip                   ; 02029764 0c0052e1
	strh     r1, [r3, #4]             ; 02029768 b410c3e1
	beq      .loc_02029794            ; 0202976C 0800000a
	ldr      r1, [r3]                 ; 02029770 001093e5
	lsl      ip, r1, #0x16            ; 02029774 01cba0e1
	lsr      ip, ip, #0x1e            ; 02029778 2ccfa0e1
	tst      ip, #1                   ; 0202977C 01001ce3
	beq      .loc_02029794            ; 02029780 0300000a
	bic      ip, r1, #0x3e000000      ; 02029784 3ec4c1e3
	lsl      r1, r2, #0x1b            ; 02029788 821da0e1
	orr      r1, ip, r1, lsr #2       ; 0202978C 21118ce1
	str      r1, [r3]                 ; 02029790 001083e5
.loc_02029794:
	ldrh     r1, [r0, #8]             ; 02029794 b810d0e1
	add      r1, r1, #1               ; 02029798 011081e2
	strh     r1, [r0, #8]             ; 0202979C b810c0e1
	mov      r0, #1                   ; 020297A0 0100a0e3
	pop      {r4, pc}                 ; 020297A4 1080bde8
.loc_020297A8:
	mov      r0, #0                   ; 020297A8 0000a0e3
	pop      {r4, pc}                 ; 020297AC 1080bde8
	.word    0x02162224          ; 020297B0
	.word    0x0000FFFE          ; 020297B4


Sub_020297B8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020297B8, 0xC4 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020297B8 08402de9
	ldrh     lr, [r0, #0xc]           ; 020297BC bce0d0e1
	ldrh     ip, [r0, #0xe]           ; 020297C0 bec0d0e1
	mov      r3, #0                   ; 020297C4 0030a0e3
	add      r2, lr, #1               ; 020297C8 01208ee2
	cmp      ip, r2                   ; 020297CC 02005ce1
	bgt      .loc_020297E0            ; 020297D0 020000ca
	ldrh     r2, [r0, #0xa]           ; 020297D4 ba20d0e1
	cmp      r2, lr                   ; 020297D8 0e0052e1
	movls    r3, #1                   ; 020297DC 0130a093
.loc_020297E0:
	cmp      r3, #0                   ; 020297E0 000053e3
	moveq    r2, #0                   ; 020297E4 0020a003
	beq      .loc_020297FC            ; 020297E8 0300000a
	sub      r2, lr, ip               ; 020297EC 0c204ee0
	add      r2, r2, #1               ; 020297F0 012082e2
	lsl      r2, r2, #0x10            ; 020297F4 0228a0e1
	lsr      r2, r2, #0x10            ; 020297F8 2228a0e1
.loc_020297FC:
	cmp      r2, #1                   ; 020297FC 010052e3
	movhs    r2, #1                   ; 02029800 0120a023
	movlo    r2, #0                   ; 02029804 0020a033
	cmp      r2, #0                   ; 02029808 000052e3
	ldreq    r0, [pc, #0x60]          ; 0202980C 60009f05
	popeq    {r3, pc}                 ; 02029810 0880bd08
	ldr      lr, [r0]                 ; 02029814 00e090e5
	ldr      r3, [pc, #0x58]          ; 02029818 58309fe5
	mov      r2, #0x540               ; 0202981C 152da0e3
	mla      ip, lr, r2, r3           ; 02029820 9e322ce0
	ldr      r3, [r1]                 ; 02029824 003091e5
	ldrh     r2, [r0, #0xe]           ; 02029828 be20d0e1
	add      ip, ip, #0x100           ; 0202982C 01cc8ce2
	asr      r3, r3, #4               ; 02029830 4332a0e1
	add      ip, ip, r2, lsl #5       ; 02029834 82c28ce0
	strh     r3, [ip, #6]             ; 02029838 b630cce1
	ldr      r3, [r1, #4]             ; 0202983C 043091e5
	asr      r3, r3, #4               ; 02029840 4332a0e1
	strh     r3, [ip, #0xe]           ; 02029844 be30cce1
	ldr      r3, [r1, #8]             ; 02029848 083091e5
	asr      r3, r3, #4               ; 0202984C 4332a0e1
	strh     r3, [ip, #0x16]          ; 02029850 b631cce1
	ldr      r1, [r1, #0xc]           ; 02029854 0c1091e5
	asr      r1, r1, #4               ; 02029858 4112a0e1
	strh     r1, [ip, #0x1e]          ; 0202985C be11cce1
	ldrh     r1, [r0, #0xe]           ; 02029860 be10d0e1
	add      r1, r1, #1               ; 02029864 011081e2
	strh     r1, [r0, #0xe]           ; 02029868 be10c0e1
	mov      r0, r2                   ; 0202986C 0200a0e1
	pop      {r3, pc}                 ; 02029870 0880bde8
	.word    0x0000FFFE          ; 02029874
	.word    0x02162224          ; 02029878


CacheMpu_0202987C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202987C, 0x204 bytes, class: cache_mpu
; calls: CacheMpu_02006154, Sub_020025B8, Sub_0200261C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202987C f84f2de9
	mov      r7, r0                   ; 02029880 0070a0e1
	ldr      r0, [r7, #0x14]          ; 02029884 140097e5
	cmp      r0, #0                   ; 02029888 000050e3
	beq      .loc_02029910            ; 0202988C 1f00000a
	ldr      r6, [r7]                 ; 02029890 006097e5
	ldr      r1, [pc, #0x1dc]         ; 02029894 dc119fe5
	mov      r0, #0x540               ; 02029898 150da0e3
	mla      r1, r6, r0, r1           ; 0202989C 961021e0
	ldrh     r3, [r7, #4]             ; 020298A0 b430d7e1
	ldrh     r0, [r7, #6]             ; 020298A4 b600d7e1
	add      r5, r1, #0x100           ; 020298A8 015c81e2
	lsl      r4, r3, #3               ; 020298AC 8341a0e1
	sub      r0, r0, r3               ; 020298B0 030040e0
	add      r0, r0, #1               ; 020298B4 010080e2
	lsl      r0, r0, #0x13            ; 020298B8 8009a0e1
	lsr      r8, r0, #0x10            ; 020298BC 2088a0e1
	lsl      r2, r4, #0x10            ; 020298C0 0428a0e1
	mov      r1, r8                   ; 020298C4 0810a0e1
	add      r0, r5, r3, lsl #3       ; 020298C8 830185e0
	lsr      r7, r2, #0x10            ; 020298CC 2278a0e1
	bl       CacheMpu_02006154        ; 020298D0 1f72ffeb
	cmp      r6, #0                   ; 020298D4 000056e3
	beq      .loc_020298E8            ; 020298D8 0200000a
	cmp      r6, #1                   ; 020298DC 010056e3
	beq      .loc_020298FC            ; 020298E0 0500000a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020298E4 f88fbde8
.loc_020298E8:
	mov      r1, r7                   ; 020298E8 0710a0e1
	mov      r2, r8                   ; 020298EC 0820a0e1
	add      r0, r5, r4               ; 020298F0 040085e0
	bl       Sub_020025B8             ; 020298F4 2f63ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020298F8 f88fbde8
.loc_020298FC:
	mov      r1, r7                   ; 020298FC 0710a0e1
	mov      r2, r8                   ; 02029900 0820a0e1
	add      r0, r5, r4               ; 02029904 040085e0
	bl       Sub_0200261C             ; 02029908 4363ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202990C f88fbde8
.loc_02029910:
	ldr      r0, [r7]                 ; 02029910 000097e5
	ldr      r2, [pc, #0x15c]         ; 02029914 5c219fe5
	mov      r1, #0x540               ; 02029918 151da0e3
	mla      r2, r0, r1, r2           ; 0202991C 902122e0
	ldrh     r5, [r7, #4]             ; 02029920 b450d7e1
	ldrh     r1, [r7, #6]             ; 02029924 b610d7e1
	; ptr 0x0214C140
	ldr      r3, [pc, #0x14c]         ; 02029928 4c319fe5
	add      r4, r2, #0x100           ; 0202992C 014c82e2
	sub      r1, r1, r5               ; 02029930 051041e0
	add      r1, r1, #1               ; 02029934 011081e2
	lsl      r1, r1, #0x10            ; 02029938 0118a0e1
	lsl      r2, r5, #0x13            ; 0202993C 8529a0e1
	add      r6, r4, r5, lsl #3       ; 02029940 856184e0
	lsrs     r5, r1, #0x10            ; 02029944 2158b0e1
	lsr      r4, r2, #0x10            ; 02029948 2248a0e1
	ldr      sb, [r3, r0, lsl #2]     ; 0202994C 009193e7
	mov      sl, #0                   ; 02029950 00a0a0e3
	beq      .loc_02029990            ; 02029954 0d00000a
	mov      r8, #6                   ; 02029958 0680a0e3
.loc_0202995C:
	mov      r0, r6                   ; 0202995C 0600a0e1
	mov      r1, r4                   ; 02029960 0410a0e1
	mov      r2, r8                   ; 02029964 0820a0e1
	blx      sb                       ; 02029968 39ff2fe1
	add      r2, r4, #8               ; 0202996C 082084e2
	add      r0, sl, #1               ; 02029970 01008ae2
	lsl      r1, r0, #0x10            ; 02029974 0018a0e1
	lsl      r0, r2, #0x10            ; 02029978 0208a0e1
	cmp      r5, r1, lsr #16          ; 0202997C 210855e1
	lsr      r4, r0, #0x10            ; 02029980 2048a0e1
	add      r6, r6, #8               ; 02029984 086086e2
	lsr      sl, r1, #0x10            ; 02029988 21a8a0e1
	bhi      .loc_0202995C            ; 0202998C f2ffff8a
.loc_02029990:
	ldrh     r2, [r7, #0xc]           ; 02029990 bc20d7e1
	ldrh     r1, [r7, #0xe]           ; 02029994 be10d7e1
	mov      r3, #0                   ; 02029998 0030a0e3
	add      r0, r2, #1               ; 0202999C 010082e2
	cmp      r1, r0                   ; 020299A0 000051e1
	bgt      .loc_020299B4            ; 020299A4 020000ca
	ldrh     r0, [r7, #0xa]           ; 020299A8 ba00d7e1
	cmp      r0, r2                   ; 020299AC 020050e1
	movls    r3, #1                   ; 020299B0 0130a093
.loc_020299B4:
	cmp      r3, #0                   ; 020299B4 000053e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020299B8 f88fbd08
	ldr      r0, [r7]                 ; 020299BC 000097e5
	ldr      r2, [pc, #0xb0]          ; 020299C0 b0209fe5
	mov      r1, #0x540               ; 020299C4 151da0e3
	mla      r2, r0, r1, r2           ; 020299C8 902122e0
	; ptr 0x0214C140
	ldr      r3, [pc, #0xa8]          ; 020299CC a8309fe5
	ldrh     r5, [r7, #0xa]           ; 020299D0 ba50d7e1
	ldrh     r1, [r7, #0xc]           ; 020299D4 bc10d7e1
	add      r4, r2, #0x100           ; 020299D8 014c82e2
	lsl      r2, r5, #0x15            ; 020299DC 852aa0e1
	sub      r1, r1, r5               ; 020299E0 051041e0
	add      r1, r1, #1               ; 020299E4 011081e2
	lsl      r1, r1, #0x10            ; 020299E8 0118a0e1
	ldr      r6, [r3, r0, lsl #2]     ; 020299EC 006193e7
	add      sl, r4, r5, lsl #5       ; 020299F0 85a284e0
	lsrs     sb, r1, #0x10            ; 020299F4 2198b0e1
	lsr      r8, r2, #0x10            ; 020299F8 2288a0e1
	mov      r7, #0                   ; 020299FC 0070a0e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02029A00 f88fbd08
	mov      r5, #2                   ; 02029A04 0250a0e3
	mov      r4, r5                   ; 02029A08 0540a0e1
	mov      fp, r5                   ; 02029A0C 05b0a0e1
.loc_02029A10:
	mov      r2, r5                   ; 02029A10 0520a0e1
	add      r0, sl, #6               ; 02029A14 06008ae2
	add      r1, r8, #6               ; 02029A18 061088e2
	blx      r6                       ; 02029A1C 36ff2fe1
	mov      r2, r4                   ; 02029A20 0420a0e1
	add      r0, sl, #0xe             ; 02029A24 0e008ae2
	add      r1, r8, #0xe             ; 02029A28 0e1088e2
	blx      r6                       ; 02029A2C 36ff2fe1
	add      r0, sl, #0x16            ; 02029A30 16008ae2
	add      r1, r8, #0x16            ; 02029A34 161088e2
	mov      r2, fp                   ; 02029A38 0b20a0e1
	blx      r6                       ; 02029A3C 36ff2fe1
	add      r0, sl, #0x1e            ; 02029A40 1e008ae2
	add      r1, r8, #0x1e            ; 02029A44 1e1088e2
	mov      r2, #2                   ; 02029A48 0220a0e3
	blx      r6                       ; 02029A4C 36ff2fe1
	add      r0, r8, #0x20            ; 02029A50 200088e2
	lsl      r0, r0, #0x10            ; 02029A54 0008a0e1
	lsr      r8, r0, #0x10            ; 02029A58 2088a0e1
	add      r0, r7, #1               ; 02029A5C 010087e2
	lsl      r0, r0, #0x10            ; 02029A60 0008a0e1
	add      sl, sl, #0x20            ; 02029A64 20a08ae2
	cmp      sb, r0, lsr #16          ; 02029A68 200859e1
	lsr      r7, r0, #0x10            ; 02029A6C 2078a0e1
	bhi      .loc_02029A10            ; 02029A70 e6ffff8a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02029A74 f88fbde8
	.word    0x02162224          ; 02029A78
	.word    0x0214C140          ; 02029A7C


CacheMpu_02029A80::
; Uses multiply instructions
; Contains a loop
; arm at 0x02029A80, 0x144 bytes, class: cache_mpu
; calls: DcacheInvalidateRange, Memcpy_020077F8, Memset_02007EC4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02029A80 78402de9
	sub      sp, sp, #4               ; 02029A84 04d04de2
	mov      r5, r0                   ; 02029A88 0050a0e1
	ldr      r0, [r5, #0x14]          ; 02029A8C 140095e5
	cmp      r0, #0                   ; 02029A90 000050e3
	beq      .loc_02029B50            ; 02029A94 2d00000a
	ldrh     r3, [r5, #6]             ; 02029A98 b630d5e1
	ldrh     r1, [r5, #8]             ; 02029A9C b810d5e1
	mov      r2, #0                   ; 02029AA0 0020a0e3
	add      r0, r3, #1               ; 02029AA4 010083e2
	cmp      r1, r0                   ; 02029AA8 000051e1
	bgt      .loc_02029ABC            ; 02029AAC 020000ca
	ldrh     r0, [r5, #4]             ; 02029AB0 b400d5e1
	cmp      r0, r3                   ; 02029AB4 030050e1
	movls    r2, #1                   ; 02029AB8 0120a093
.loc_02029ABC:
	cmp      r2, #0                   ; 02029ABC 000052e3
	moveq    r4, #0                   ; 02029AC0 0040a003
	beq      .loc_02029ADC            ; 02029AC4 0400000a
	ldrh     r0, [r5, #4]             ; 02029AC8 b400d5e1
	sub      r0, r3, r0               ; 02029ACC 000043e0
	add      r0, r0, #1               ; 02029AD0 010080e2
	lsl      r0, r0, #0x10            ; 02029AD4 0008a0e1
	lsr      r4, r0, #0xd             ; 02029AD8 a046a0e1
.loc_02029ADC:
	ldr      r2, [r5]                 ; 02029ADC 002095e5
	ldr      r1, [pc, #0xd4]          ; 02029AE0 d4109fe5
	mov      r0, #0x540               ; 02029AE4 150da0e3
	mla      r1, r2, r0, r1           ; 02029AE8 921021e0
	add      r2, r1, #0x100           ; 02029AEC 012c81e2
	ldrh     r0, [r5, #4]             ; 02029AF0 b400d5e1
	mov      r1, r4                   ; 02029AF4 0410a0e1
	add      r6, r2, r0, lsl #3       ; 02029AF8 806182e0
	mov      r0, r6                   ; 02029AFC 0600a0e1
	bl       DcacheInvalidateRange    ; 02029B00 8571ffeb
	; ptr 0x021460E4
	ldr      r0, [pc, #0xb4]          ; 02029B04 b4009fe5
	mvn      r1, #0                   ; 02029B08 0010e0e3
	ldr      r0, [r0]                 ; 02029B0C 000090e5
	cmp      r0, #3                   ; 02029B10 030050e3
	mvnhi    r0, #0                   ; 02029B14 0000e083
	cmp      r0, r1                   ; 02029B18 010050e1
	beq      .loc_02029B3C            ; 02029B1C 0600000a
	mov      ip, #1                   ; 02029B20 01c0a0e3
	mov      r1, r6                   ; 02029B24 0610a0e1
	mov      r3, r4                   ; 02029B28 0430a0e1
	mov      r2, #0xc0                ; 02029B2C c020a0e3
	str      ip, [sp]                 ; 02029B30 00c08de5
	bl       Memcpy_020077F8          ; 02029B34 2f77ffeb
	b        .loc_02029BA4            ; 02029B38 190000ea
.loc_02029B3C:
	mov      r1, r6                   ; 02029B3C 0610a0e1
	mov      r2, r4                   ; 02029B40 0420a0e1
	mov      r0, #0xc0                ; 02029B44 c000a0e3
	bl       Memset_02007EC4          ; 02029B48 dd78ffeb
	b        .loc_02029BA4            ; 02029B4C 140000ea
.loc_02029B50:
	ldr      r2, [r5]                 ; 02029B50 002095e5
	ldr      r1, [pc, #0x60]          ; 02029B54 60109fe5
	mov      r0, #0x540               ; 02029B58 150da0e3
	mla      r1, r2, r0, r1           ; 02029B5C 921021e0
	ldrh     r2, [r5, #4]             ; 02029B60 b420d5e1
	ldrh     r0, [r5, #6]             ; 02029B64 b600d5e1
	add      r1, r1, #0x100           ; 02029B68 011c81e2
	add      r3, r1, r2, lsl #3       ; 02029B6C 823181e0
	sub      r0, r0, r2               ; 02029B70 020040e0
	add      r0, r0, #1               ; 02029B74 010080e2
	lsl      r0, r0, #0x10            ; 02029B78 0008a0e1
	lsrs     r2, r0, #0x10            ; 02029B7C 2028b0e1
	mov      r0, #0                   ; 02029B80 0000a0e3
	beq      .loc_02029BA4            ; 02029B84 0600000a
	mov      r1, #0xc0                ; 02029B88 c010a0e3
.loc_02029B8C:
	add      r0, r0, #1               ; 02029B8C 010080e2
	lsl      r0, r0, #0x10            ; 02029B90 0008a0e1
	cmp      r2, r0, lsr #16          ; 02029B94 200852e1
	strh     r1, [r3], #8             ; 02029B98 b810c3e0
	lsr      r0, r0, #0x10            ; 02029B9C 2008a0e1
	bhi      .loc_02029B8C            ; 02029BA0 f9ffff8a
.loc_02029BA4:
	ldrh     r0, [r5, #4]             ; 02029BA4 b400d5e1
	strh     r0, [r5, #8]             ; 02029BA8 b800c5e1
	ldrh     r0, [r5, #0xa]           ; 02029BAC ba00d5e1
	strh     r0, [r5, #0xe]           ; 02029BB0 be00c5e1
	add      sp, sp, #4               ; 02029BB4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02029BB8 7880bde8
	.word    0x02162224          ; 02029BBC
	.word    0x021460E4          ; 02029BC0


Thunk_02029BC4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02029BC4, 0xC bytes
; called from 1 known site(s)
	.arm
	lsl      r1, r1, #1               ; 02029BC4 8110a0e1
	ldrh     r0, [r0, r1]             ; 02029BC8 b10090e1
	bx       lr                       ; 02029BCC 1eff2fe1


Memset_02029BD0::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02029BD0, 0x1C bytes, class: memset
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 02029BD0 0020a0e3
	mvn      r1, #0                   ; 02029BD4 0010e0e3
.loc_02029BD8:
	str      r1, [r0, r2, lsl #2]     ; 02029BD8 021180e7
	add      r2, r2, #1               ; 02029BDC 012082e2
	cmp      r2, #3                   ; 02029BE0 030052e3
	blt      .loc_02029BD8            ; 02029BE4 fbffffba
	bx       lr                       ; 02029BE8 1eff2fe1


Thunk_02029BEC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02029BEC, 0x8 bytes
; called from 1 known site(s)
	.arm
	str      r2, [r0, r1, lsl #2]     ; 02029BEC 012180e7
	bx       lr                       ; 02029BF0 1eff2fe1


Thunk_02029BF4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02029BF4, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, r1, lsl #2]     ; 02029BF4 010190e7
	bx       lr                       ; 02029BF8 1eff2fe1


Sub_02029BFC::
; Leaf function (calls nothing)
; arm at 0x02029BFC, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, r1, lsl #2]     ; 02029BFC 011190e7
	mvn      r0, #0                   ; 02029C00 0000e0e3
	cmp      r1, r0                   ; 02029C04 000051e1
	movne    r0, #1                   ; 02029C08 0100a013
	moveq    r0, #0                   ; 02029C0C 0000a003
	bx       lr                       ; 02029C10 1eff2fe1


Memset_02029C14::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02029C14, 0x20 bytes, class: memset
; called from 1 known site(s)
	.arm
	mov      r3, #0                   ; 02029C14 0030a0e3
	mvn      r2, #0                   ; 02029C18 0020e0e3
.loc_02029C1C:
	add      r1, r0, r3, lsl #2       ; 02029C1C 031180e0
	add      r3, r3, #1               ; 02029C20 013083e2
	str      r2, [r1, #8]             ; 02029C24 082081e5
	cmp      r3, #3                   ; 02029C28 030053e3
	blt      .loc_02029C1C            ; 02029C2C faffffba
	bx       lr                       ; 02029C30 1eff2fe1


Thunk_02029C34::
; Thunk/veneer: forwards control to another routine
; arm at 0x02029C34, 0xC bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, r1, lsl #2       ; 02029C34 010180e0
	str      r2, [r0, #8]             ; 02029C38 082080e5
	bx       lr                       ; 02029C3C 1eff2fe1


Thunk_02029C40::
; Thunk/veneer: forwards control to another routine
; arm at 0x02029C40, 0xC bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, r1, lsl #2       ; 02029C40 010180e0
	ldr      r0, [r0, #8]             ; 02029C44 080090e5
	bx       lr                       ; 02029C48 1eff2fe1


Sub_02029C4C::
; Leaf function (calls nothing)
; arm at 0x02029C4C, 0x1C bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, r1, lsl #2       ; 02029C4C 010180e0
	ldr      r1, [r0, #8]             ; 02029C50 081090e5
	mvn      r0, #0                   ; 02029C54 0000e0e3
	cmp      r1, r0                   ; 02029C58 000051e1
	movne    r0, #1                   ; 02029C5C 0100a013
	moveq    r0, #0                   ; 02029C60 0000a003
	bx       lr                       ; 02029C64 1eff2fe1


Memset_02029C68::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02029C68, 0x1C bytes, class: memset
; called from 3 known site(s)
	.arm
	mov      r2, #0                   ; 02029C68 0020a0e3
	mvn      r1, #0                   ; 02029C6C 0010e0e3
.loc_02029C70:
	str      r1, [r0, r2, lsl #2]     ; 02029C70 021180e7
	add      r2, r2, #1               ; 02029C74 012082e2
	cmp      r2, #3                   ; 02029C78 030052e3
	blt      .loc_02029C70            ; 02029C7C fbffffba
	bx       lr                       ; 02029C80 1eff2fe1


ObjSub_02029C84::
; Thunk/veneer: forwards control to another routine
; arm at 0x02029C84, 0x8 bytes
; called from 1 known site(s)
	.arm
	str      r2, [r0, r1, lsl #2]     ; 02029C84 012180e7
	bx       lr                       ; 02029C88 1eff2fe1


Thunk_02029C8C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02029C8C, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, r1, lsl #2]     ; 02029C8C 010190e7
	bx       lr                       ; 02029C90 1eff2fe1


Sub_02029C94::
; General logic (not yet identified)
; arm at 0x02029C94, 0x160 bytes
; calls: Thunk_02029BEC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02029C94 08402de9
	ldr      lr, [r0, #8]             ; 02029C98 08e090e5
	mov      ip, r1                   ; 02029C9C 01c0a0e1
	cmp      lr, #0                   ; 02029CA0 00005ee3
	ldrh     r1, [r0, #2]             ; 02029CA4 b210d0e1
	bne      .loc_02029DB4            ; 02029CA8 4100001a
	cmp      r1, #0x10                ; 02029CAC 100051e3
	bgt      .loc_02029CE8            ; 02029CB0 0c0000ca
	bge      .loc_02029D14            ; 02029CB4 160000aa
	cmp      r1, #8                   ; 02029CB8 080051e3
	addls    pc, pc, r1, lsl #2       ; 02029CBC 01f18f90
	b        .loc_02029D24            ; 02029CC0 170000ea
.loc_02029CC4:
	b        .loc_02029D24            ; 02029CC4 160000ea
.loc_02029CC8:
	b        .loc_02029CF4            ; 02029CC8 090000ea
.loc_02029CCC:
	b        .loc_02029CFC            ; 02029CCC 0a0000ea
.loc_02029CD0:
	b        .loc_02029D24            ; 02029CD0 130000ea
.loc_02029CD4:
	b        .loc_02029D04            ; 02029CD4 0a0000ea
.loc_02029CD8:
	b        .loc_02029D24            ; 02029CD8 110000ea
.loc_02029CDC:
	b        .loc_02029D24            ; 02029CDC 100000ea
.loc_02029CE0:
	b        .loc_02029D24            ; 02029CE0 0f0000ea
.loc_02029CE4:
	b        .loc_02029D0C            ; 02029CE4 080000ea
.loc_02029CE8:
	cmp      r1, #0x20                ; 02029CE8 200051e3
	beq      .loc_02029D1C            ; 02029CEC 0a00000a
	b        .loc_02029D24            ; 02029CF0 0b0000ea
.loc_02029CF4:
	mov      r1, #0                   ; 02029CF4 0010a0e3
	b        .loc_02029D28            ; 02029CF8 0a0000ea
.loc_02029CFC:
	mov      r1, #1                   ; 02029CFC 0110a0e3
	b        .loc_02029D28            ; 02029D00 080000ea
.loc_02029D04:
	mov      r1, #2                   ; 02029D04 0210a0e3
	b        .loc_02029D28            ; 02029D08 060000ea
.loc_02029D0C:
	mov      r1, #3                   ; 02029D0C 0310a0e3
	b        .loc_02029D28            ; 02029D10 040000ea
.loc_02029D14:
	mov      r1, #4                   ; 02029D14 0410a0e3
	b        .loc_02029D28            ; 02029D18 020000ea
.loc_02029D1C:
	mov      r1, #5                   ; 02029D1C 0510a0e3
	b        .loc_02029D28            ; 02029D20 000000ea
.loc_02029D24:
	mov      r1, #0                   ; 02029D24 0010a0e3
.loc_02029D28:
	str      r1, [r3, #0xc]           ; 02029D28 0c1083e5
	ldrh     r1, [r0]                 ; 02029D2C b010d0e1
	cmp      r1, #0x10                ; 02029D30 100051e3
	bgt      .loc_02029D6C            ; 02029D34 0c0000ca
	bge      .loc_02029D98            ; 02029D38 160000aa
	cmp      r1, #8                   ; 02029D3C 080051e3
	addls    pc, pc, r1, lsl #2       ; 02029D40 01f18f90
	b        .loc_02029DA8            ; 02029D44 170000ea
.loc_02029D48:
	b        .loc_02029DA8            ; 02029D48 160000ea
.loc_02029D4C:
	b        .loc_02029D78            ; 02029D4C 090000ea
.loc_02029D50:
	b        .loc_02029D80            ; 02029D50 0a0000ea
.loc_02029D54:
	b        .loc_02029DA8            ; 02029D54 130000ea
.loc_02029D58:
	b        .loc_02029D88            ; 02029D58 0a0000ea
.loc_02029D5C:
	b        .loc_02029DA8            ; 02029D5C 110000ea
.loc_02029D60:
	b        .loc_02029DA8            ; 02029D60 100000ea
.loc_02029D64:
	b        .loc_02029DA8            ; 02029D64 0f0000ea
.loc_02029D68:
	b        .loc_02029D90            ; 02029D68 080000ea
.loc_02029D6C:
	cmp      r1, #0x20                ; 02029D6C 200051e3
	beq      .loc_02029DA0            ; 02029D70 0a00000a
	b        .loc_02029DA8            ; 02029D74 0b0000ea
.loc_02029D78:
	mov      r1, #0                   ; 02029D78 0010a0e3
	b        .loc_02029DAC            ; 02029D7C 0a0000ea
.loc_02029D80:
	mov      r1, #1                   ; 02029D80 0110a0e3
	b        .loc_02029DAC            ; 02029D84 080000ea
.loc_02029D88:
	mov      r1, #2                   ; 02029D88 0210a0e3
	b        .loc_02029DAC            ; 02029D8C 060000ea
.loc_02029D90:
	mov      r1, #3                   ; 02029D90 0310a0e3
	b        .loc_02029DAC            ; 02029D94 040000ea
.loc_02029D98:
	mov      r1, #4                   ; 02029D98 0410a0e3
	b        .loc_02029DAC            ; 02029D9C 020000ea
.loc_02029DA0:
	mov      r1, #5                   ; 02029DA0 0510a0e3
	b        .loc_02029DAC            ; 02029DA4 000000ea
.loc_02029DA8:
	mov      r1, #0                   ; 02029DA8 0010a0e3
.loc_02029DAC:
	str      r1, [r3, #0x10]          ; 02029DAC 101083e5
	b        .loc_02029DC0            ; 02029DB0 020000ea
.loc_02029DB4:
	str      r1, [r3, #0xc]           ; 02029DB4 0c1083e5
	ldrh     r1, [r0]                 ; 02029DB8 b010d0e1
	str      r1, [r3, #0x10]          ; 02029DBC 101083e5
.loc_02029DC0:
	ldr      lr, [r0, #4]             ; 02029DC0 04e090e5
	mov      r1, r2                   ; 02029DC4 0210a0e1
	str      lr, [r3, #0x14]          ; 02029DC8 14e083e5
	mov      r2, #0                   ; 02029DCC 0020a0e3
	str      r2, [r3, #0x18]          ; 02029DD0 182083e5
	mov      r2, #1                   ; 02029DD4 0120a0e3
	str      r2, [r3, #0x1c]          ; 02029DD8 1c2083e5
	ldr      lr, [r0, #8]             ; 02029DDC 08e090e5
	mov      r0, r3                   ; 02029DE0 0300a0e1
	mov      r2, ip                   ; 02029DE4 0c20a0e1
	str      lr, [r3, #0x20]          ; 02029DE8 20e083e5
	bl       Thunk_02029BEC           ; 02029DEC 7effffeb
	pop      {r3, pc}                 ; 02029DF0 0880bde8


Sub_02029DF4::
; General logic (not yet identified)
; arm at 0x02029DF4, 0x2C bytes
; calls: Thunk_02029C34
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02029DF4 08402de9
	ldr      ip, [r0]                 ; 02029DF8 00c090e5
	mov      lr, r1                   ; 02029DFC 01e0a0e1
	str      ip, [r3]                 ; 02029E00 00c083e5
	ldr      ip, [r0, #4]             ; 02029E04 04c090e5
	mov      r1, r2                   ; 02029E08 0210a0e1
	mov      r0, r3                   ; 02029E0C 0300a0e1
	mov      r2, lr                   ; 02029E10 0e20a0e1
	str      ip, [r3, #4]             ; 02029E14 04c083e5
	bl       Thunk_02029C34           ; 02029E18 85ffffeb
	pop      {r3, pc}                 ; 02029E1C 0880bde8


Sub_02029E20::
; Leaf function (calls nothing)
; arm at 0x02029E20, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0]                 ; 02029E20 003090e5
	cmp      r3, #1                   ; 02029E24 010053e3
	bxne     lr                       ; 02029E28 1eff2f11
	ldrh     r3, [r0, #0x12]          ; 02029E2C b231d0e1
	orr      r3, r3, #8               ; 02029E30 083083e3
	strh     r3, [r0, #0x12]          ; 02029E34 b231c0e1
	strh     r1, [r0, #0xc]           ; 02029E38 bc10c0e1
	strh     r2, [r0, #0xe]           ; 02029E3C be20c0e1
	bx       lr                       ; 02029E40 1eff2fe1


Sub_02029E44::
; Leaf function (calls nothing)
; arm at 0x02029E44, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0]                 ; 02029E44 002090e5
	cmp      r2, #1                   ; 02029E48 010052e3
	bxne     lr                       ; 02029E4C 1eff2f11
	ldrh     r2, [r0, #0x12]          ; 02029E50 b221d0e1
	orr      r2, r2, #4               ; 02029E54 042082e3
	strh     r2, [r0, #0x12]          ; 02029E58 b221c0e1
	strh     r1, [r0, #0x10]          ; 02029E5C b011c0e1
	bx       lr                       ; 02029E60 1eff2fe1


Sub_02029E64::
; Leaf function (calls nothing)
; arm at 0x02029E64, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0]                 ; 02029E64 003090e5
	cmp      r3, #1                   ; 02029E68 010053e3
	bxne     lr                       ; 02029E6C 1eff2f11
	ldrh     r3, [r0, #0x12]          ; 02029E70 b231d0e1
	orr      r3, r3, #2               ; 02029E74 023083e3
	strh     r3, [r0, #0x12]          ; 02029E78 b231c0e1
	stmib    r0, {r1, r2}             ; 02029E7C 060080e9
	bx       lr                       ; 02029E80 1eff2fe1


Thunk_02029E84::
; Thunk/veneer: forwards control to another routine
; arm at 0x02029E84, 0x10 bytes
; called from 3 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02029E84 04c09fe5
	str      r1, [r0]                 ; 02029E88 001080e5
	bx       ip                       ; 02029E8C 1cff2fe1
	; func pointer -> Sub_02029E94
	.word    0x02029E94          ; 02029E90


Sub_02029E94::
; General logic (not yet identified)
; arm at 0x02029E94, 0x28 bytes
; calls: Memset_02007E90
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02029E94 10402de9
	mov      r4, r0                   ; 02029E98 0040a0e1
	add      r1, r4, #4               ; 02029E9C 041084e2
	mov      r0, #0                   ; 02029EA0 0000a0e3
	mov      r2, #0x18                ; 02029EA4 1820a0e3
	bl       Memset_02007E90          ; 02029EA8 f877ffeb
	mov      r0, #0x1000              ; 02029EAC 010aa0e3
	str      r0, [r4, #4]             ; 02029EB0 040084e5
	str      r0, [r4, #8]             ; 02029EB4 080084e5
	pop      {r4, pc}                 ; 02029EB8 1080bde8


Sub_02029EBC::
; General logic (not yet identified)
; arm at 0x02029EBC, 0xF0 bytes
; calls: Thunk_02029104, Sub_02028C28, Thunk_02029E84, Sub_02029E20, Sub_02029E64, Sub_02029E44, Sub_0202B860
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02029EBC f8402de9
	mov      r4, r0                   ; 02029EC0 0040a0e1
	ldr      r1, [r4, #4]             ; 02029EC4 041094e5
	ldrh     r1, [r1, #4]             ; 02029EC8 b410d1e1
	cmp      r1, #0                   ; 02029ECC 000051e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02029ED0 f880bd08
	bl       Thunk_02029104           ; 02029ED4 8afcffeb
	mov      r0, r4                   ; 02029ED8 0400a0e1
	bl       Thunk_02029104           ; 02029EDC 88fcffeb
	mov      r5, r0                   ; 02029EE0 0050a0e1
	ldr      r6, [r4, #0x34]          ; 02029EE4 346094e5
	ldrh     r1, [r5]                 ; 02029EE8 b010d5e1
	mov      r0, r6                   ; 02029EEC 0600a0e1
	bl       Sub_02028C28             ; 02029EF0 4cfbffeb
	str      r0, [r4, #0x30]          ; 02029EF4 300084e5
	ldr      r1, [r4, #0x1c]          ; 02029EF8 1c1094e5
	add      r0, r4, #0x3c            ; 02029EFC 3c0084e2
	ldr      r2, [r1, #4]             ; 02029F00 042091e5
	mov      r1, #1                   ; 02029F04 0110a0e3
	and      r7, r2, #0xff            ; 02029F08 ff7002e2
	bl       Thunk_02029E84           ; 02029F0C dcffffeb
	cmp      r7, #0                   ; 02029F10 000057e3
	beq      .loc_02029F5C            ; 02029F14 1000000a
	cmp      r7, #2                   ; 02029F18 020057e3
	bne      .loc_02029F34            ; 02029F1C 0400001a
	ldrsh    r1, [r5, #4]             ; 02029F20 f410d5e1
	ldrsh    r2, [r5, #6]             ; 02029F24 f620d5e1
	add      r0, r4, #0x3c            ; 02029F28 3c0084e2
	bl       Sub_02029E20             ; 02029F2C bbffffeb
	b        .loc_02029F5C            ; 02029F30 090000ea
.loc_02029F34:
	add      r0, r4, #0x3c            ; 02029F34 3c0084e2
	ldmib    r5, {r1, r2}             ; 02029F38 060095e9
	bl       Sub_02029E64             ; 02029F3C c8ffffeb
	ldrh     r1, [r5, #2]             ; 02029F40 b210d5e1
	add      r0, r4, #0x3c            ; 02029F44 3c0084e2
	bl       Sub_02029E44             ; 02029F48 bdffffeb
	ldrsh    r1, [r5, #0xc]           ; 02029F4C fc10d5e1
	ldrsh    r2, [r5, #0xe]           ; 02029F50 fe20d5e1
	add      r0, r4, #0x3c            ; 02029F54 3c0084e2
	bl       Sub_02029E20             ; 02029F58 b0ffffeb
.loc_02029F5C:
	ldr      r2, [r6, #0xc]           ; 02029F5C 0c2096e5
	cmp      r2, #0                   ; 02029F60 000052e3
	movne    r0, #1                   ; 02029F64 0100a013
	moveq    r0, #0                   ; 02029F68 0000a003
	cmp      r0, #0                   ; 02029F6C 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02029F70 f880bd08
	ldr      r1, [r4, #0x38]          ; 02029F74 381094e5
	mvn      r0, #0                   ; 02029F78 0000e0e3
	cmp      r1, r0                   ; 02029F7C 000051e1
	movne    r0, #1                   ; 02029F80 0100a013
	moveq    r0, #0                   ; 02029F84 0000a003
	cmp      r0, #0                   ; 02029F88 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02029F8C f880bd08
	ldrh     r1, [r5]                 ; 02029F90 b010d5e1
	ldr      r2, [r2, #4]             ; 02029F94 042092e5
	ldr      r0, [r4, #0x38]          ; 02029F98 380094e5
	add      r3, r2, r1, lsl #3       ; 02029F9C 813182e0
	ldm      r3, {r1, r2}             ; 02029FA0 060093e8
	bl       Sub_0202B860             ; 02029FA4 2d0600eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02029FA8 f880bde8


ObjSub_02029FAC::
; General logic (not yet identified)
; arm at 0x02029FAC, 0x3C bytes
; calls: Thunk_02029E84, ObjSub_020292FC, ObjSub_0202A06C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02029FAC 38402de9
	mov      r5, r0                   ; 02029FB0 0050a0e1
	mov      r4, r1                   ; 02029FB4 0140a0e1
	str      r2, [r5, #0x34]          ; 02029FB8 342085e5
	mvn      r2, #0                   ; 02029FBC 0020e0e3
	add      r0, r5, #0x3c            ; 02029FC0 3c0085e2
	mov      r1, #1                   ; 02029FC4 0110a0e3
	str      r2, [r5, #0x38]          ; 02029FC8 382085e5
	bl       Thunk_02029E84           ; 02029FCC acffffeb
	mov      r0, r5                   ; 02029FD0 0500a0e1
	bl       ObjSub_020292FC          ; 02029FD4 c8fcffeb
	mov      r0, r5                   ; 02029FD8 0500a0e1
	mov      r1, r4                   ; 02029FDC 0410a0e1
	bl       ObjSub_0202A06C          ; 02029FE0 210000eb
	pop      {r3, r4, r5, pc}         ; 02029FE4 3880bde8


ObjSub_02029FE8::
; General logic (not yet identified)
; arm at 0x02029FE8, 0x84 bytes
; calls: ObjSub_0202B634, Thunk_02029E84, ObjSub_020292FC, ObjSub_0202A06C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02029FE8 f8402de9
	sub      sp, sp, #0x10            ; 02029FEC 10d04de2
	mov      r4, r2                   ; 02029FF0 0240a0e1
	ldr      r2, [r4, #0xc]           ; 02029FF4 0c2094e5
	mov      r5, r1                   ; 02029FF8 0150a0e1
	ldr      r1, [r2]                 ; 02029FFC 001092e5
	ldr      r2, [sp, #0x34]          ; 0202A000 34209de5
	str      r1, [sp]                 ; 0202A004 00108de5
	ldr      r1, [sp, #0x38]          ; 0202A008 38109de5
	str      r2, [sp, #4]             ; 0202A00C 04208de5
	mov      r6, r3                   ; 0202A010 0360a0e1
	mov      r7, r0                   ; 0202A014 0070a0e1
	ldr      ip, [sp, #0x3c]          ; 0202A018 3cc09de5
	str      r1, [sp, #8]             ; 0202A01C 08108de5
	ldr      r1, [sp, #0x28]          ; 0202A020 28109de5
	ldr      r2, [sp, #0x2c]          ; 0202A024 2c209de5
	ldr      r3, [sp, #0x30]          ; 0202A028 30309de5
	mov      r0, r6                   ; 0202A02C 0600a0e1
	str      ip, [sp, #0xc]           ; 0202A030 0cc08de5
	bl       ObjSub_0202B634          ; 0202A034 7e0500eb
	str      r6, [r7, #0x38]          ; 0202A038 386087e5
	str      r4, [r7, #0x34]          ; 0202A03C 344087e5
	add      r0, r7, #0x3c            ; 0202A040 3c0087e2
	mov      r1, #1                   ; 0202A044 0110a0e3
	str      r6, [r7, #0x38]          ; 0202A048 386087e5
	bl       Thunk_02029E84           ; 0202A04C 8cffffeb
	mov      r0, r7                   ; 0202A050 0700a0e1
	bl       ObjSub_020292FC          ; 0202A054 a8fcffeb
	mov      r0, r7                   ; 0202A058 0700a0e1
	mov      r1, r5                   ; 0202A05C 0510a0e1
	bl       ObjSub_0202A06C          ; 0202A060 010000eb
	add      sp, sp, #0x10            ; 0202A064 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0202A068 f880bde8


ObjSub_0202A06C::
; General logic (not yet identified)
; arm at 0x0202A06C, 0x18 bytes
; calls: ObjSub_020293B4, Sub_02029EBC
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0202A06C 10402de9
	mov      r4, r0                   ; 0202A070 0040a0e1
	bl       ObjSub_020293B4          ; 0202A074 cefcffeb
	mov      r0, r4                   ; 0202A078 0400a0e1
	bl       Sub_02029EBC             ; 0202A07C 8effffeb
	pop      {r4, pc}                 ; 0202A080 1080bde8


ObjSub_0202A084::
; General logic (not yet identified)
; arm at 0x0202A084, 0x20 bytes
; calls: NnsAnimTick, Sub_02029EBC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202A084 10402de9
	mov      r4, r0                   ; 0202A088 0040a0e1
	bl       NnsAnimTick              ; 0202A08C 1ffcffeb
	cmp      r0, #0                   ; 0202A090 000050e3
	popeq    {r4, pc}                 ; 0202A094 1080bd08
	mov      r0, r4                   ; 0202A098 0400a0e1
	bl       Sub_02029EBC             ; 0202A09C 86ffffeb
	pop      {r4, pc}                 ; 0202A0A0 1080bde8


Sub_0202A0A4::
; General logic (not yet identified)
; arm at 0x0202A0A4, 0x20 bytes
; calls: Sub_020292C4, Sub_02029EBC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202A0A4 10402de9
	mov      r4, r0                   ; 0202A0A8 0040a0e1
	bl       Sub_020292C4             ; 0202A0AC 84fcffeb
	cmp      r0, #0                   ; 0202A0B0 000050e3
	popeq    {r4, pc}                 ; 0202A0B4 1080bd08
	mov      r0, r4                   ; 0202A0B8 0400a0e1
	bl       Sub_02029EBC             ; 0202A0BC 7effffeb
	pop      {r4, pc}                 ; 0202A0C0 1080bde8


Sub_0202A0C4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202A0C4, 0xA0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202A0C4 10402de9
	ldr      r0, [pc, #0x7c]          ; 0202A0C8 7c009fe5
	ldr      ip, [r0, #0xc]           ; 0202A0CC 0cc090e5
	ldr      r1, [r0, #4]             ; 0202A0D0 041090e5
	mov      r0, #0x18                ; 0202A0D4 1800a0e3
	mul      r3, ip, r0               ; 0202A0D8 9c0003e0
	cmp      r1, #0                   ; 0202A0DC 000051e3
	beq      .loc_0202A0FC            ; 0202A0E0 0500000a
	ldr      r1, [pc, #0x64]          ; 0202A0E4 64109fe5
	mov      r2, #0                   ; 0202A0E8 0020a0e3
	ldr      r0, [pc, #0x60]          ; 0202A0EC 60009fe5
	str      r2, [r1, r3]             ; 0202A0F0 032081e7
	str      r2, [r0, r3]             ; 0202A0F4 032080e7
	b        .loc_0202A13C            ; 0202A0F8 0f0000ea
.loc_0202A0FC:
	ldr      r1, [pc, #0x54]          ; 0202A0FC 54109fe5
	mov      r2, #0x1000              ; 0202A100 012aa0e3
	str      r2, [r1, r3]             ; 0202A104 032081e7
	add      r4, r1, r3               ; 0202A108 034081e0
	mov      r1, #0                   ; 0202A10C 0010a0e3
	str      r1, [r4, #4]             ; 0202A110 041084e5
	ldr      r0, [pc, #0x40]          ; 0202A114 40009fe5
	str      r1, [r4, #8]             ; 0202A118 081084e5
	str      r2, [r4, #0xc]           ; 0202A11C 0c2084e5
	str      r1, [r4, #0x10]          ; 0202A120 101084e5
	add      lr, r0, r3               ; 0202A124 03e080e0
	str      r1, [r4, #0x14]          ; 0202A128 141084e5
	ldm      r4!, {r0, r1, r2, r3}    ; 0202A12C 0f00b4e8
	stm      lr!, {r0, r1, r2, r3}    ; 0202A130 0f00aee8
	ldm      r4, {r0, r1}             ; 0202A134 030094e8
	stm      lr, {r0, r1}             ; 0202A138 03008ee8
.loc_0202A13C:
	ldr      r0, [pc, #0x1c]          ; 0202A13C 1c009fe5
	mov      r1, #0                   ; 0202A140 0010a0e3
	str      r1, [r0, ip, lsl #2]     ; 0202A144 0c1180e7
	pop      {r4, pc}                 ; 0202A148 1080bde8
	.word    0x021631E4          ; 0202A14C
	.word    0x02163384          ; 0202A150
	.word    0x02163388          ; 0202A154
	.word    0x02163374          ; 0202A158
	.word    0x02163674          ; 0202A15C
	.word    0x021631F4          ; 0202A160


Sub_0202A164::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202A164, 0x144 bytes
; calls: Memcpy_02007EF0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202A164 38402de9
	ldr      r0, [pc, #0x118]         ; 0202A168 18019fe5
	ldr      r1, [pc, #0x118]         ; 0202A16C 18119fe5
	ldr      r0, [r0, #0xc]           ; 0202A170 0c0090e5
	mov      r2, #1                   ; 0202A174 0120a0e3
	lsl      r0, r0, #0x10            ; 0202A178 0008a0e1
	add      r3, r1, r0, lsr #13      ; 0202A17C a03681e0
	ldrh     r0, [r3, #4]             ; 0202A180 b400d3e1
	cmp      r0, #1                   ; 0202A184 010050e3
	cmpne    r0, #2                   ; 0202A188 02005013
	movne    r2, #0                   ; 0202A18C 0020a013
	cmp      r2, #0                   ; 0202A190 000052e3
	popeq    {r3, r4, r5, pc}         ; 0202A194 3880bd08
	ldr      r0, [pc, #0xe8]          ; 0202A198 e8009fe5
	ldrh     r4, [r3, #2]             ; 0202A19C b240d3e1
	ldrh     r5, [r0]                 ; 0202A1A0 b050d0e1
	mov      r2, #0x10                ; 0202A1A4 1020a0e3
	cmp      r5, #0x1f                ; 0202A1A8 1f0055e3
	addlo    r1, r5, #1               ; 0202A1AC 01108532
	strhlo   r1, [r0]                 ; 0202A1B0 b010c031
	ldr      r0, [pc, #0xd4]          ; 0202A1B4 d4009fe5
	strh     r5, [r3]                 ; 0202A1B8 b050c3e1
	add      r0, r0, r5, lsl #5       ; 0202A1BC 850280e0
	add      r1, r0, #0x10            ; 0202A1C0 101080e2
	mvn      r0, #0                   ; 0202A1C4 0000e0e3
	bl       Memcpy_02007EF0          ; 0202A1C8 4877ffeb
	ldr      r0, [pc, #0xb4]          ; 0202A1CC b4009fe5
	ldr      r1, [r0, #4]             ; 0202A1D0 041090e5
	ldr      ip, [r0, #0xc]           ; 0202A1D4 0cc090e5
	cmp      r1, #0                   ; 0202A1D8 000051e3
	ldreq    r1, [pc, #0xb0]          ; 0202A1DC b0109f05
	mov      r0, #0x18                ; 0202A1E0 1800a0e3
	mlaeq    r1, ip, r0, r1           ; 0202A1E4 9c102100
	beq      .loc_0202A210            ; 0202A1E8 0800000a
	mul      r3, ip, r0               ; 0202A1EC 9c0003e0
	ldr      r1, [pc, #0xa0]          ; 0202A1F0 a0109fe5
	; ptr 0x0214C154
	ldr      r0, [pc, #0xa0]          ; 0202A1F4 a0009fe5
	ldr      r2, [r1, r3]             ; 0202A1F8 032091e7
	ldr      r1, [pc, #0x9c]          ; 0202A1FC 9c109fe5
	str      r2, [r0, #0x18]          ; 0202A200 182080e5
	ldr      r2, [r1, r3]             ; 0202A204 032091e7
	; ptr 0x0214C15C
	ldr      r1, [pc, #0x94]          ; 0202A208 94109fe5
	str      r2, [r0, #0x1c]          ; 0202A20C 1c2080e5
.loc_0202A210:
	lsl      r2, ip, #0x10            ; 0202A210 0c28a0e1
	ldr      r0, [pc, #0x70]          ; 0202A214 70009fe5
	lsr      r2, r2, #0xd             ; 0202A218 a226a0e1
	ldrh     ip, [r0, r2]             ; 0202A21C b2c090e1
	ldr      lr, [pc, #0x68]          ; 0202A220 68e09fe5
	ldr      r3, [r1]                 ; 0202A224 003091e5
	ldr      r2, [pc, #0x58]          ; 0202A228 58209fe5
	str      r3, [lr, ip, lsl #5]     ; 0202A22C 8c328ee7
	ldr      r3, [r1, #4]             ; 0202A230 043091e5
	add      ip, lr, ip, lsl #5       ; 0202A234 8cc28ee0
	str      r3, [ip, #4]             ; 0202A238 04308ce5
	ldr      r3, [r1, #8]             ; 0202A23C 083091e5
	ldr      r2, [r2, #0xc]           ; 0202A240 0c2092e5
	str      r3, [ip, #8]             ; 0202A244 08308ce5
	ldr      r3, [r1, #0xc]           ; 0202A248 0c3091e5
	lsl      r1, r2, #0x10            ; 0202A24C 0218a0e1
	str      r3, [ip, #0xc]           ; 0202A250 0c308ce5
	lsrs     lr, r1, #0x10            ; 0202A254 21e8b0e1
	popmi    {r3, r4, r5, pc}         ; 0202A258 3880bd48
	mov      r1, #3                   ; 0202A25C 0310a0e3
.loc_0202A260:
	add      r3, r0, lr, lsl #3       ; 0202A260 8e3180e0
	ldrh     r2, [r3, #2]             ; 0202A264 b220d3e1
	lsl      ip, lr, #3               ; 0202A268 8ec1a0e1
	cmp      r4, r2                   ; 0202A26C 020054e1
	popne    {r3, r4, r5, pc}         ; 0202A270 3880bd18
	strh     r1, [r3, #4]             ; 0202A274 b410c3e1
	strh     r5, [r0, ip]             ; 0202A278 bc5080e1
	subs     lr, lr, #1               ; 0202A27C 01e05ee2
	bpl      .loc_0202A260            ; 0202A280 f6ffff5a
	pop      {r3, r4, r5, pc}         ; 0202A284 3880bde8
	.word    0x021631E4          ; 0202A288
	.word    0x02163274          ; 0202A28C
	.word    0x02163974          ; 0202A290
	.word    0x02163674          ; 0202A294
	.word    0x02163384          ; 0202A298
	.word    0x0214C154          ; 0202A29C
	.word    0x02163388          ; 0202A2A0
	.word    0x0214C15C          ; 0202A2A4


Sub_0202A2A8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202A2A8, 0x114 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0202A2A8 70402de9
	ldr      r2, [pc, #0xf0]          ; 0202A2AC f0209fe5
	mov      r6, r0                   ; 0202A2B0 0060a0e1
	ldr      r0, [r2, #8]             ; 0202A2B4 080092e5
	mov      r5, r1                   ; 0202A2B8 0150a0e1
	ldr      r4, [r0, #0x74]          ; 0202A2BC 744090e5
	ldr      r0, [r4, #0x34]          ; 0202A2C0 340094e5
	cmp      r0, #0                   ; 0202A2C4 000050e3
	beq      .loc_0202A338            ; 0202A2C8 1a00000a
	ldr      r0, [r2, #4]             ; 0202A2CC 040092e5
	cmp      r0, #0                   ; 0202A2D0 000050e3
	ldreq    r2, [r2, #0xc]           ; 0202A2D4 0c209205
	ldreq    r1, [pc, #0xc8]          ; 0202A2D8 c8109f05
	mov      r0, #0x18                ; 0202A2DC 1800a0e3
	mlaeq    r1, r2, r0, r1           ; 0202A2E0 92102100
	beq      .loc_0202A310            ; 0202A2E4 0900000a
	ldr      r1, [r2, #0xc]           ; 0202A2E8 0c1092e5
	mul      r3, r1, r0               ; 0202A2EC 910003e0
	ldr      r1, [pc, #0xb4]          ; 0202A2F0 b4109fe5
	; ptr 0x0214C154
	ldr      r0, [pc, #0xb4]          ; 0202A2F4 b4009fe5
	ldr      r2, [r1, r3]             ; 0202A2F8 032091e7
	ldr      r1, [pc, #0xb0]          ; 0202A2FC b0109fe5
	str      r2, [r0, #0x18]          ; 0202A300 182080e5
	ldr      r2, [r1, r3]             ; 0202A304 032091e7
	; ptr 0x0214C15C
	ldr      r1, [pc, #0xa8]          ; 0202A308 a8109fe5
	str      r2, [r0, #0x1c]          ; 0202A30C 1c2080e5
.loc_0202A310:
	ldr      r3, [r4, #0x34]          ; 0202A310 343094e5
	mov      r0, r5                   ; 0202A314 0500a0e1
	mov      r2, r4                   ; 0202A318 0420a0e1
	blx      r3                       ; 0202A31C 33ff2fe1
	cmp      r0, #0                   ; 0202A320 000050e3
	moveq    r0, #0                   ; 0202A324 0000a003
	streq    r0, [r6, #0x30]          ; 0202A328 30008605
	popeq    {r4, r5, r6, pc}         ; 0202A32C 7080bd08
	mov      r0, #1                   ; 0202A330 0100a0e3
	str      r0, [r6, #0x30]          ; 0202A334 300086e5
.loc_0202A338:
	ldr      r0, [r4, #0x38]          ; 0202A338 380094e5
	cmp      r0, #0                   ; 0202A33C 000050e3
	popeq    {r4, r5, r6, pc}         ; 0202A340 7080bd08
	ldr      r0, [pc, #0x58]          ; 0202A344 58009fe5
	ldr      r1, [r0, #4]             ; 0202A348 041090e5
	cmp      r1, #0                   ; 0202A34C 000051e3
	ldr      r1, [r0, #0xc]           ; 0202A350 0c1090e5
	ldreq    r2, [pc, #0x4c]          ; 0202A354 4c209f05
	mov      r0, #0x18                ; 0202A358 1800a0e3
	mlaeq    r3, r1, r0, r2           ; 0202A35C 91202300
	beq      .loc_0202A388            ; 0202A360 0800000a
	mul      r3, r1, r0               ; 0202A364 910003e0
	ldr      r1, [pc, #0x3c]          ; 0202A368 3c109fe5
	; ptr 0x0214C154
	ldr      r0, [pc, #0x3c]          ; 0202A36C 3c009fe5
	ldr      r2, [r1, r3]             ; 0202A370 032091e7
	ldr      r1, [pc, #0x38]          ; 0202A374 38109fe5
	str      r2, [r0, #0x18]          ; 0202A378 182080e5
	ldr      r1, [r1, r3]             ; 0202A37C 031091e7
	; ptr 0x0214C15C
	ldr      r3, [pc, #0x30]          ; 0202A380 30309fe5
	str      r1, [r0, #0x1c]          ; 0202A384 1c1080e5
.loc_0202A388:
	ldr      r0, [pc, #0x14]          ; 0202A388 14009fe5
	ldr      r6, [r4, #0x38]          ; 0202A38C 386094e5
	ldr      r0, [r0, #8]             ; 0202A390 080090e5
	mov      r1, r4                   ; 0202A394 0410a0e1
	mov      r2, r5                   ; 0202A398 0520a0e1
	blx      r6                       ; 0202A39C 36ff2fe1
	pop      {r4, r5, r6, pc}         ; 0202A3A0 7080bde8
	.word    0x021631E4          ; 0202A3A4
	.word    0x02163374          ; 0202A3A8
	.word    0x02163384          ; 0202A3AC
	.word    0x0214C154          ; 0202A3B0
	.word    0x02163388          ; 0202A3B4
	.word    0x0214C15C          ; 0202A3B8


Sub_0202A3BC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202A3BC, 0x84 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0202A3BC 10402de9
	ldr      r3, [pc, #0x60]          ; 0202A3C0 60309fe5
	mov      r2, r1                   ; 0202A3C4 0120a0e1
	ldr      r0, [r3, #8]             ; 0202A3C8 080093e5
	ldr      r1, [r0, #0x74]          ; 0202A3CC 741090e5
	ldr      r4, [r1, #0x3c]          ; 0202A3D0 3c4091e5
	cmp      r4, #0                   ; 0202A3D4 000054e3
	popeq    {r4, pc}                 ; 0202A3D8 1080bd08
	ldr      r4, [r3, #4]             ; 0202A3DC 044093e5
	ldr      ip, [r3, #0xc]           ; 0202A3E0 0cc093e5
	cmp      r4, #0                   ; 0202A3E4 000054e3
	ldreq    lr, [pc, #0x3c]          ; 0202A3E8 3ce09f05
	mov      r3, #0x18                ; 0202A3EC 1830a0e3
	mlaeq    r3, ip, r3, lr           ; 0202A3F0 9ce32300
	beq      .loc_0202A41C            ; 0202A3F4 0800000a
	mul      r4, ip, r3               ; 0202A3F8 9c0304e0
	ldr      r3, [pc, #0x2c]          ; 0202A3FC 2c309fe5
	; ptr 0x0214C154
	ldr      ip, [pc, #0x2c]          ; 0202A400 2cc09fe5
	ldr      lr, [r3, r4]             ; 0202A404 04e093e7
	ldr      r3, [pc, #0x28]          ; 0202A408 28309fe5
	str      lr, [ip, #0x18]          ; 0202A40C 18e08ce5
	ldr      lr, [r3, r4]             ; 0202A410 04e093e7
	; ptr 0x0214C15C
	ldr      r3, [pc, #0x20]          ; 0202A414 20309fe5
	str      lr, [ip, #0x1c]          ; 0202A418 1ce08ce5
.loc_0202A41C:
	ldr      ip, [r1, #0x3c]          ; 0202A41C 3cc091e5
	blx      ip                       ; 0202A420 3cff2fe1
	pop      {r4, pc}                 ; 0202A424 1080bde8
	.word    0x021631E4          ; 0202A428
	.word    0x02163374          ; 0202A42C
	.word    0x02163384          ; 0202A430
	.word    0x0214C154          ; 0202A434
	.word    0x02163388          ; 0202A438
	.word    0x0214C15C          ; 0202A43C


Sub_0202A440::
; Uses multiply instructions
; arm at 0x0202A440, 0x1EC bytes
; calls: Thunk_0202B4E4, Thunk_02029BC4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0202A440 78402de9
	sub      sp, sp, #4               ; 0202A444 04d04de2
	ldr      r3, [pc, #0x1c4]         ; 0202A448 c4319fe5
	mov      r6, r0                   ; 0202A44C 0060a0e1
	ldr      r0, [r3, #8]             ; 0202A450 080093e5
	mov      r5, r1                   ; 0202A454 0150a0e1
	mov      r4, r2                   ; 0202A458 0240a0e1
	bl       Thunk_0202B4E4           ; 0202A45C 200400eb
	cmp      r0, #0                   ; 0202A460 000050e3
	beq      .loc_0202A490            ; 0202A464 0900000a
	ldrh     r1, [r6, #0x3c]          ; 0202A468 bc13d6e1
	and      r1, r1, #0xf000          ; 0202A46C 0f1a01e2
	lsl      r1, r1, #4               ; 0202A470 0112a0e1
	lsr      r1, r1, #0x10            ; 0202A474 2118a0e1
	bl       Thunk_02029BC4           ; 0202A478 d1fdffeb
	ldr      r1, [r6, #0x3c]          ; 0202A47C 3c1096e5
	lsl      r0, r0, #0x1c            ; 0202A480 000ea0e1
	bic      r1, r1, #0xf000          ; 0202A484 0f1ac1e3
	orr      r0, r1, r0, lsr #16      ; 0202A488 200881e1
	str      r0, [r6, #0x3c]          ; 0202A48C 3c0086e5
.loc_0202A490:
	ldr      r0, [pc, #0x17c]         ; 0202A490 7c019fe5
	ldr      r1, [r0, #8]             ; 0202A494 081090e5
	ldr      r0, [r1, #0x84]          ; 0202A498 840091e5
	cmp      r0, #0                   ; 0202A49C 000050e3
	beq      .loc_0202A59C            ; 0202A4A0 3d00000a
	ldr      r0, [r1, #0x84]          ; 0202A4A4 840091e5
	tst      r0, #1                   ; 0202A4A8 010010e3
	beq      .loc_0202A4C8            ; 0202A4AC 0500000a
	ldrh     r0, [r1, #0x88]          ; 0202A4B0 b808d1e1
	ldr      r1, [r6, #0x3c]          ; 0202A4B4 3c1096e5
	bic      r1, r1, #0xc00           ; 0202A4B8 031bc1e3
	lsl      r0, r0, #0x1e            ; 0202A4BC 000fa0e1
	orr      r0, r1, r0, lsr #20      ; 0202A4C0 200a81e1
	str      r0, [r6, #0x3c]          ; 0202A4C4 3c0086e5
.loc_0202A4C8:
	ldr      r0, [pc, #0x144]         ; 0202A4C8 44019fe5
	ldr      r1, [r0, #8]             ; 0202A4CC 081090e5
	ldr      r0, [r1, #0x84]          ; 0202A4D0 840091e5
	tst      r0, #2                   ; 0202A4D4 020010e3
	beq      .loc_0202A4F4            ; 0202A4D8 0500000a
	ldrh     r0, [r1, #0x8a]          ; 0202A4DC ba08d1e1
	ldr      r1, [r6, #0x3c]          ; 0202A4E0 3c1096e5
	bic      r1, r1, #0xf000          ; 0202A4E4 0f1ac1e3
	lsl      r0, r0, #0x1c            ; 0202A4E8 000ea0e1
	orr      r0, r1, r0, lsr #16      ; 0202A4EC 200881e1
	str      r0, [r6, #0x3c]          ; 0202A4F0 3c0086e5
.loc_0202A4F4:
	ldr      r0, [pc, #0x118]         ; 0202A4F4 18019fe5
	ldr      r1, [r0, #8]             ; 0202A4F8 081090e5
	ldr      r0, [r1, #0x84]          ; 0202A4FC 840091e5
	tst      r0, #0x10                ; 0202A500 100010e3
	beq      .loc_0202A528            ; 0202A504 0700000a
	ldr      r2, [r6, #0x3c]          ; 0202A508 3c2096e5
	ldrh     r0, [r1, #0x94]          ; 0202A50C b409d1e1
	lsl      r1, r2, #0x10            ; 0202A510 0218a0e1
	bic      r2, r2, #0xf000          ; 0202A514 0f2ac2e3
	add      r0, r0, r1, lsr #28      ; 0202A518 210e80e0
	lsl      r0, r0, #0x1c            ; 0202A51C 000ea0e1
	orr      r0, r2, r0, lsr #16      ; 0202A520 200882e1
	str      r0, [r6, #0x3c]          ; 0202A524 3c0086e5
.loc_0202A528:
	ldr      r0, [pc, #0xe4]          ; 0202A528 e4009fe5
	ldr      r1, [r0, #8]             ; 0202A52C 081090e5
	ldr      r0, [r1, #0x84]          ; 0202A530 840091e5
	tst      r0, #4                   ; 0202A534 040010e3
	beq      .loc_0202A558            ; 0202A538 0600000a
	ldr      r0, [r1, #0x90]          ; 0202A53C 900091e5
	cmp      r0, #0                   ; 0202A540 000050e3
	ldr      r0, [r6, #0x38]          ; 0202A544 380096e5
	orrne    r0, r0, #0x1000          ; 0202A548 010a8013
	strne    r0, [r6, #0x38]          ; 0202A54C 38008615
	biceq    r0, r0, #0x1000          ; 0202A550 010ac003
	streq    r0, [r6, #0x38]          ; 0202A554 38008605
.loc_0202A558:
	ldr      r0, [pc, #0xb4]          ; 0202A558 b4009fe5
	ldr      r1, [r0, #8]             ; 0202A55C 081090e5
	ldr      r0, [r1, #0x84]          ; 0202A560 840091e5
	tst      r0, #8                   ; 0202A564 080010e3
	beq      .loc_0202A59C            ; 0202A568 0b00000a
	ldr      r0, [r6, #0x38]          ; 0202A56C 380096e5
	ldrh     r2, [r6, #0x3c]          ; 0202A570 bc23d6e1
	ldr      r1, [r1, #0x8c]          ; 0202A574 8c1091e5
	bic      r0, r0, #0xc00           ; 0202A578 030bc0e3
	orr      r0, r0, r1, lsl #10      ; 0202A57C 010580e1
	str      r0, [r6, #0x38]          ; 0202A580 380086e5
	ldrh     r0, [r6, #0x3c]          ; 0202A584 bc03d6e1
	and      r1, r2, #0xf000          ; 0202A588 0f1a02e2
	asr      r1, r1, #0xc             ; 0202A58C 4116a0e1
	bic      r0, r0, #0xf000          ; 0202A590 0f0ac0e3
	orr      r0, r0, r1, lsl #12      ; 0202A594 010680e1
	strh     r0, [r6, #0x3c]          ; 0202A598 bc03c6e1
.loc_0202A59C:
	ldr      r2, [pc, #0x70]          ; 0202A59C 70209fe5
	ldr      r0, [r2, #8]             ; 0202A5A0 080092e5
	ldr      r1, [r0, #0x74]          ; 0202A5A4 741090e5
	ldr      r3, [r1, #0x40]          ; 0202A5A8 403091e5
	cmp      r3, #0                   ; 0202A5AC 000053e3
	addeq    sp, sp, #4               ; 0202A5B0 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0202A5B4 7880bd08
	ldr      r3, [r2, #4]             ; 0202A5B8 043092e5
	cmp      r3, #0                   ; 0202A5BC 000053e3
	ldr      r3, [r2, #0xc]           ; 0202A5C0 0c3092e5
	ldreq    r6, [pc, #0x4c]          ; 0202A5C4 4c609f05
	mov      r2, #0x18                ; 0202A5C8 1820a0e3
	mlaeq    r6, r3, r2, r6           ; 0202A5CC 93622600
	beq      .loc_0202A5F8            ; 0202A5D0 0800000a
	mul      ip, r3, r2               ; 0202A5D4 93020ce0
	ldr      r3, [pc, #0x3c]          ; 0202A5D8 3c309fe5
	; ptr 0x0214C154
	ldr      r2, [pc, #0x3c]          ; 0202A5DC 3c209fe5
	ldr      r6, [r3, ip]             ; 0202A5E0 0c6093e7
	ldr      r3, [pc, #0x38]          ; 0202A5E4 38309fe5
	str      r6, [r2, #0x18]          ; 0202A5E8 186082e5
	ldr      r3, [r3, ip]             ; 0202A5EC 0c3093e7
	; ptr 0x0214C15C
	ldr      r6, [pc, #0x30]          ; 0202A5F0 30609fe5
	str      r3, [r2, #0x1c]          ; 0202A5F4 1c3082e5
.loc_0202A5F8:
	str      r6, [sp]                 ; 0202A5F8 00608de5
	ldr      r6, [r1, #0x40]          ; 0202A5FC 406091e5
	mov      r2, r5                   ; 0202A600 0520a0e1
	mov      r3, r4                   ; 0202A604 0430a0e1
	blx      r6                       ; 0202A608 36ff2fe1
	add      sp, sp, #4               ; 0202A60C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0202A610 7880bde8
	.word    0x021631E4          ; 0202A614
	.word    0x02163374          ; 0202A618
	.word    0x02163384          ; 0202A61C
	.word    0x0214C154          ; 0202A620
	.word    0x02163388          ; 0202A624
	.word    0x0214C15C          ; 0202A628


Sub_0202A62C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202A62C, 0x94 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202A62C 38402de9
	ldr      lr, [pc, #0x70]          ; 0202A630 70e09fe5
	mov      ip, r1                   ; 0202A634 01c0a0e1
	ldr      r0, [lr, #8]             ; 0202A638 08009ee5
	mov      r3, r2                   ; 0202A63C 0230a0e1
	ldr      r1, [r0, #0x74]          ; 0202A640 741090e5
	ldr      r2, [r1, #0x44]          ; 0202A644 442091e5
	cmp      r2, #0                   ; 0202A648 000052e3
	popeq    {r3, r4, r5, pc}         ; 0202A64C 3880bd08
	ldr      r2, [lr, #4]             ; 0202A650 04209ee5
	cmp      r2, #0                   ; 0202A654 000052e3
	ldreq    lr, [lr, #0xc]           ; 0202A658 0ce09e05
	ldreq    r4, [pc, #0x48]          ; 0202A65C 48409f05
	mov      r2, #0x18                ; 0202A660 1820a0e3
	mlaeq    r5, lr, r2, r4           ; 0202A664 9e422500
	beq      .loc_0202A694            ; 0202A668 0900000a
	ldr      r4, [lr, #0xc]           ; 0202A66C 0c409ee5
	mul      r5, r4, r2               ; 0202A670 940205e0
	ldr      r4, [pc, #0x34]          ; 0202A674 34409fe5
	; ptr 0x0214C154
	ldr      r2, [pc, #0x34]          ; 0202A678 34209fe5
	ldr      lr, [r4, r5]             ; 0202A67C 05e094e7
	ldr      r4, [pc, #0x30]          ; 0202A680 30409fe5
	str      lr, [r2, #0x18]          ; 0202A684 18e082e5
	ldr      r4, [r4, r5]             ; 0202A688 054094e7
	; ptr 0x0214C15C
	ldr      r5, [pc, #0x28]          ; 0202A68C 28509fe5
	str      r4, [r2, #0x1c]          ; 0202A690 1c4082e5
.loc_0202A694:
	str      r5, [sp]                 ; 0202A694 00508de5
	ldr      lr, [r1, #0x44]          ; 0202A698 44e091e5
	mov      r2, ip                   ; 0202A69C 0c20a0e1
	blx      lr                       ; 0202A6A0 3eff2fe1
	pop      {r3, r4, r5, pc}         ; 0202A6A4 3880bde8
	.word    0x021631E4          ; 0202A6A8
	.word    0x02163374          ; 0202A6AC
	.word    0x02163384          ; 0202A6B0
	.word    0x0214C154          ; 0202A6B4
	.word    0x02163388          ; 0202A6B8
	.word    0x0214C15C          ; 0202A6BC


Sub_0202A6C0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202A6C0, 0x440 bytes
; calls: Sub_0202A164, Sub_0202C8C4, Gx3d_0202CB38, Gx3d_0202CA84, Thunk_0202C8DC, Sub_0202C85C, Thunk_0202C8E4, Thunk_0202C850 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202A6C0 f84f2de9
	ldr      r6, [pc, #0x404]         ; 0202A6C4 04649fe5
	mov      sl, r0                   ; 0202A6C8 00a0a0e1
	ldr      r0, [r6, #8]             ; 0202A6CC 080096e5
	ldr      r1, [r0, #0x7c]          ; 0202A6D0 7c1090e5
	str      r0, [sp]                 ; 0202A6D4 00008de5
	ldr      r8, [r0, #0x70]          ; 0202A6D8 708090e5
	tst      r1, #2                   ; 0202A6DC 020011e3
	beq      .loc_0202A8B0            ; 0202A6E0 7200000a
	ldr      r0, [r8, #0x14]          ; 0202A6E4 140098e5
	cmp      r0, #0                   ; 0202A6E8 000050e3
	beq      .loc_0202A820            ; 0202A6EC 4b00000a
	ldr      r0, [r6, #4]             ; 0202A6F0 040096e5
	mov      r1, #0                   ; 0202A6F4 0010a0e3
	cmp      r0, #0                   ; 0202A6F8 000050e3
	bne      .loc_0202A718            ; 0202A6FC 0500001a
	; ptr 0x0214C154
	ldr      r2, [pc, #0x3cc]         ; 0202A700 cc239fe5
	ldr      r0, [pc, #0x3cc]         ; 0202A704 cc039fe5
	ldrh     r2, [r2]                 ; 0202A708 b020d2e1
	cmp      r2, r0                   ; 0202A70C 000052e1
	movne    r0, #1                   ; 0202A710 0100a013
	bne      .loc_0202A71C            ; 0202A714 0000001a
.loc_0202A718:
	mov      r0, #0                   ; 0202A718 0000a0e3
.loc_0202A71C:
	cmp      r0, #0                   ; 0202A71C 000050e3
	beq      .loc_0202A7A4            ; 0202A720 1f00000a
	ldr      r0, [pc, #0x3b0]         ; 0202A724 b0039fe5
	ldr      r1, [r0, #0x404]         ; 0202A728 041490e5
	cmp      r1, #0                   ; 0202A72C 000051e3
	beq      .loc_0202A780            ; 0202A730 1200000a
	ldrh     r1, [r0]                 ; 0202A734 b010d0e1
	ldr      r0, [pc, #0x3a0]         ; 0202A738 a0039fe5
	ldr      r1, [r0, r1, lsl #2]     ; 0202A73C 011190e7
	cmp      r1, #0                   ; 0202A740 000051e3
	bne      .loc_0202A7A4            ; 0202A744 1600001a
	bl       Sub_0202A164             ; 0202A748 85feffeb
	ldr      r0, [pc, #0x37c]         ; 0202A74C 7c039fe5
	ldr      r2, [pc, #0x38c]         ; 0202A750 8c239fe5
	ldr      r0, [r0, #0xc]           ; 0202A754 0c0090e5
	ldr      r1, [pc, #0x37c]         ; 0202A758 7c139fe5
	lsl      r0, r0, #0x10            ; 0202A75C 0008a0e1
	lsr      r0, r0, #0xd             ; 0202A760 a006a0e1
	ldrh     r3, [r2, r0]             ; 0202A764 b03092e1
	ldr      r4, [pc, #0x378]         ; 0202A768 78439fe5
	ldrh     r2, [r1]                 ; 0202A76C b020d1e1
	ldr      r0, [pc, #0x368]         ; 0202A770 68039fe5
	add      r1, r4, r3, lsl #5       ; 0202A774 831284e0
	str      r1, [r0, r2, lsl #2]     ; 0202A778 021180e7
	b        .loc_0202A7A4            ; 0202A77C 080000ea
.loc_0202A780:
	bl       Sub_0202A164             ; 0202A780 77feffeb
	ldr      r0, [pc, #0x344]         ; 0202A784 44039fe5
	ldr      r1, [pc, #0x354]         ; 0202A788 54139fe5
	ldr      r0, [r0, #0xc]           ; 0202A78C 0c0090e5
	ldr      r2, [pc, #0x350]         ; 0202A790 50239fe5
	lsl      r0, r0, #0x10            ; 0202A794 0008a0e1
	lsr      r0, r0, #0xd             ; 0202A798 a006a0e1
	ldrh     r0, [r1, r0]             ; 0202A79C b00091e1
	add      r1, r2, r0, lsl #5       ; 0202A7A0 801282e0
.loc_0202A7A4:
	ldr      r0, [pc, #0x324]         ; 0202A7A4 24039fe5
	ldr      r2, [r0, #4]             ; 0202A7A8 042090e5
	cmp      r2, #0                   ; 0202A7AC 000052e3
	ldr      r2, [r0, #0xc]           ; 0202A7B0 0c2090e5
	ldreq    r3, [pc, #0x330]         ; 0202A7B4 30339f05
	mov      r0, #0x18                ; 0202A7B8 1800a0e3
	mlaeq    r0, r2, r0, r3           ; 0202A7BC 92302000
	beq      .loc_0202A7E8            ; 0202A7C0 0800000a
	mul      r4, r2, r0               ; 0202A7C4 920004e0
	ldr      r0, [pc, #0x320]         ; 0202A7C8 20039fe5
	; ptr 0x0214C154
	ldr      r2, [pc, #0x300]         ; 0202A7CC 00239fe5
	ldr      r3, [r0, r4]             ; 0202A7D0 043090e7
	ldr      r0, [pc, #0x318]         ; 0202A7D4 18039fe5
	str      r3, [r2, #0x18]          ; 0202A7D8 183082e5
	ldr      r3, [r0, r4]             ; 0202A7DC 043090e7
	; ptr 0x0214C15C
	ldr      r0, [pc, #0x310]         ; 0202A7E0 10039fe5
	str      r3, [r2, #0x1c]          ; 0202A7E4 1c3082e5
.loc_0202A7E8:
	bl       Sub_0202C8C4             ; 0202A7E8 350800eb
	; ptr 0x0214C154
	ldr      r1, [pc, #0x2e0]         ; 0202A7EC e0129fe5
	mvn      r0, #0                   ; 0202A7F0 0000e0e3
	ldr      r1, [r1, #4]             ; 0202A7F4 041091e5
	cmp      r1, r0                   ; 0202A7F8 000051e1
	movne    r0, #1                   ; 0202A7FC 0100a013
	moveq    r0, #0                   ; 0202A800 0000a003
	cmp      r0, #0                   ; 0202A804 000050e3
	mov      r0, sl                   ; 0202A808 0a00a0e1
	beq      .loc_0202A818            ; 0202A80C 0100000a
	bl       Gx3d_0202CB38            ; 0202A810 c80800eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202A814 f88fbde8
.loc_0202A818:
	bl       Gx3d_0202CA84            ; 0202A818 990800eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202A81C f88fbde8
.loc_0202A820:
	ldr      r2, [r6, #0xc]           ; 0202A820 0c2096e5
	ldr      r1, [pc, #0x2d0]         ; 0202A824 d0129fe5
	ldr      r0, [sp]                 ; 0202A828 00009de5
	ldr      r1, [r1, r2, lsl #2]     ; 0202A82C 021191e7
	bl       Thunk_0202C8DC           ; 0202A830 290800eb
	mov      r0, r6                   ; 0202A834 0600a0e1
	ldr      r1, [r0, #4]             ; 0202A838 041090e5
	cmp      r1, #0                   ; 0202A83C 000051e3
	ldr      r1, [r0, #0xc]           ; 0202A840 0c1090e5
	ldreq    r2, [pc, #0x2a0]         ; 0202A844 a0229f05
	mov      r0, #0x18                ; 0202A848 1800a0e3
	mlaeq    r0, r1, r0, r2           ; 0202A84C 91202000
	beq      .loc_0202A878            ; 0202A850 0800000a
	mul      r3, r1, r0               ; 0202A854 910003e0
	ldr      r0, [pc, #0x290]         ; 0202A858 90029fe5
	; ptr 0x0214C154
	ldr      r1, [pc, #0x270]         ; 0202A85C 70129fe5
	ldr      r2, [r0, r3]             ; 0202A860 032090e7
	ldr      r0, [pc, #0x288]         ; 0202A864 88029fe5
	str      r2, [r1, #0x18]          ; 0202A868 182081e5
	ldr      r2, [r0, r3]             ; 0202A86C 032090e7
	; ptr 0x0214C15C
	ldr      r0, [pc, #0x280]         ; 0202A870 80029fe5
	str      r2, [r1, #0x1c]          ; 0202A874 1c2081e5
.loc_0202A878:
	bl       Sub_0202C85C             ; 0202A878 f70700eb
	; ptr 0x0214C154
	ldr      r1, [pc, #0x250]         ; 0202A87C 50129fe5
	mvn      r0, #0                   ; 0202A880 0000e0e3
	ldr      r1, [r1, #4]             ; 0202A884 041091e5
	cmp      r1, r0                   ; 0202A888 000051e1
	movne    r0, #1                   ; 0202A88C 0100a013
	moveq    r0, #0                   ; 0202A890 0000a003
	cmp      r0, #0                   ; 0202A894 000050e3
	mov      r0, sl                   ; 0202A898 0a00a0e1
	beq      .loc_0202A8A8            ; 0202A89C 0100000a
	bl       Gx3d_0202CB38            ; 0202A8A0 a40800eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202A8A4 f88fbde8
.loc_0202A8A8:
	bl       Gx3d_0202CA84            ; 0202A8A8 750800eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202A8AC f88fbde8
.loc_0202A8B0:
	cmp      r8, #0                   ; 0202A8B0 000058e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202A8B4 f88fbd08
	ldr      r7, [pc, #0x21c]         ; 0202A8B8 1c729fe5
	ldr      fp, [pc, #0x228]         ; 0202A8BC 28b29fe5
	; ptr 0x0214C154
	ldr      r5, [pc, #0x20c]         ; 0202A8C0 0c529fe5
	mvn      r4, #0                   ; 0202A8C4 0040e0e3
.loc_0202A8C8:
	ldr      r0, [r8, #0x10]          ; 0202A8C8 100098e5
	cmp      r0, #0                   ; 0202A8CC 000050e3
	beq      .loc_0202AAC0            ; 0202A8D0 7a00000a
	ldr      r0, [r8, #0x14]          ; 0202A8D4 140098e5
	ldr      sb, [r6, #8]             ; 0202A8D8 089096e5
	cmp      r0, #0                   ; 0202A8DC 000050e3
	mov      r1, r8                   ; 0202A8E0 0810a0e1
	beq      .loc_0202AA24            ; 0202A8E4 4e00000a
	str      r8, [sb, #0x74]          ; 0202A8E8 748089e5
	mov      r0, sb                   ; 0202A8EC 0900a0e1
	bl       Thunk_0202C8E4           ; 0202A8F0 fb0700eb
	ldr      r1, [r8, #0x28]          ; 0202A8F4 281098e5
	ldr      r2, [r8, #0x2c]          ; 0202A8F8 2c2098e5
	mov      r0, sb                   ; 0202A8FC 0900a0e1
	bl       Thunk_0202C850           ; 0202A900 d20700eb
	mov      r0, sb                   ; 0202A904 0900a0e1
	bl       Gx3d_0202C914            ; 0202A908 010800eb
	ldr      r0, [r6, #4]             ; 0202A90C 040096e5
	mov      r1, #0                   ; 0202A910 0010a0e3
	cmp      r0, #0                   ; 0202A914 000050e3
	bne      .loc_0202A930            ; 0202A918 0400001a
	ldrh     r2, [r5]                 ; 0202A91C b020d5e1
	ldr      r0, [pc, #0x1b0]         ; 0202A920 b0019fe5
	cmp      r2, r0                   ; 0202A924 000052e1
	movne    r0, #1                   ; 0202A928 0100a013
	bne      .loc_0202A934            ; 0202A92C 0000001a
.loc_0202A930:
	mov      r0, #0                   ; 0202A930 0000a0e3
.loc_0202A934:
	cmp      r0, #0                   ; 0202A934 000050e3
	beq      .loc_0202A9AC            ; 0202A938 1b00000a
	ldr      r0, [r7, #0x404]         ; 0202A93C 040497e5
	cmp      r0, #0                   ; 0202A940 000050e3
	beq      .loc_0202A98C            ; 0202A944 1000000a
	ldrh     r0, [r7]                 ; 0202A948 b000d7e1
	add      r0, r7, r0, lsl #2       ; 0202A94C 000187e0
	ldr      r1, [r0, #4]             ; 0202A950 041090e5
	cmp      r1, #0                   ; 0202A954 000051e3
	bne      .loc_0202A9AC            ; 0202A958 1300001a
	bl       Sub_0202A164             ; 0202A95C 00feffeb
	ldr      r0, [r6, #0xc]           ; 0202A960 0c0096e5
	ldrh     r1, [r7]                 ; 0202A964 b010d7e1
	lsl      r0, r0, #0x10            ; 0202A968 0008a0e1
	lsr      r2, r0, #0xd             ; 0202A96C a026a0e1
	ldr      r0, [pc, #0x16c]         ; 0202A970 6c019fe5
	ldrh     r3, [r0, r2]             ; 0202A974 b23090e1
	ldr      r0, [pc, #0x168]         ; 0202A978 68019fe5
	add      r2, r7, r1, lsl #2       ; 0202A97C 012187e0
	add      r1, r0, r3, lsl #5       ; 0202A980 831280e0
	str      r1, [r2, #4]             ; 0202A984 041082e5
	b        .loc_0202A9AC            ; 0202A988 070000ea
.loc_0202A98C:
	bl       Sub_0202A164             ; 0202A98C f4fdffeb
	ldr      r0, [r6, #0xc]           ; 0202A990 0c0096e5
	lsl      r0, r0, #0x10            ; 0202A994 0008a0e1
	lsr      r1, r0, #0xd             ; 0202A998 a016a0e1
	ldr      r0, [pc, #0x140]         ; 0202A99C 40019fe5
	ldrh     r1, [r0, r1]             ; 0202A9A0 b11090e1
	ldr      r0, [pc, #0x13c]         ; 0202A9A4 3c019fe5
	add      r1, r0, r1, lsl #5       ; 0202A9A8 811280e0
.loc_0202A9AC:
	ldr      r0, [r6, #4]             ; 0202A9AC 040096e5
	cmp      r0, #0                   ; 0202A9B0 000050e3
	ldreq    r2, [r6, #0xc]           ; 0202A9B4 0c209605
	moveq    r0, #0x18                ; 0202A9B8 1800a003
	mlaeq    r0, r2, r0, fp           ; 0202A9BC 92b02000
	beq      .loc_0202A9E4            ; 0202A9C0 0700000a
	ldr      r3, [r6, #0xc]           ; 0202A9C4 0c3096e5
	mov      r2, #0x18                ; 0202A9C8 1820a0e3
	mla      sb, r3, r2, fp           ; 0202A9CC 93b229e0
	ldr      r2, [sb, #0x10]          ; 0202A9D0 102099e5
	; ptr 0x0214C15C
	ldr      r0, [pc, #0x11c]         ; 0202A9D4 1c019fe5
	str      r2, [r5, #0x18]          ; 0202A9D8 182085e5
	ldr      r2, [sb, #0x14]          ; 0202A9DC 142099e5
	str      r2, [r5, #0x1c]          ; 0202A9E0 1c2085e5
.loc_0202A9E4:
	bl       Sub_0202C8C4             ; 0202A9E4 b60700eb
	ldr      r1, [r5, #4]             ; 0202A9E8 041095e5
	cmp      r1, r4                   ; 0202A9EC 040051e1
	movne    r0, #1                   ; 0202A9F0 0100a013
	moveq    r0, #0                   ; 0202A9F4 0000a003
	cmp      r0, #0                   ; 0202A9F8 000050e3
	mov      r0, sl                   ; 0202A9FC 0a00a0e1
	beq      .loc_0202AA0C            ; 0202AA00 0100000a
	bl       Gx3d_0202CB38            ; 0202AA04 4b0800eb
	b        .loc_0202AA10            ; 0202AA08 000000ea
.loc_0202AA0C:
	bl       Gx3d_0202CA84            ; 0202AA0C 1c0800eb
.loc_0202AA10:
	ldr      r1, [r6, #8]             ; 0202AA10 081096e5
	mov      r0, #0                   ; 0202AA14 0000a0e3
	str      r0, [r1, #0x74]          ; 0202AA18 740081e5
	bl       Gx3d_0202CA20            ; 0202AA1C ff0700eb
	b        .loc_0202AAC0            ; 0202AA20 260000ea
.loc_0202AA24:
	mov      r0, sb                   ; 0202AA24 0900a0e1
	str      r8, [sb, #0x74]          ; 0202AA28 748089e5
	bl       Thunk_0202C8E4           ; 0202AA2C ac0700eb
	mov      r0, sb                   ; 0202AA30 0900a0e1
	bl       Gx3d_0202C914            ; 0202AA34 b60700eb
	ldr      r2, [r6, #0xc]           ; 0202AA38 0c2096e5
	ldr      r1, [pc, #0xb8]          ; 0202AA3C b8109fe5
	ldr      r0, [sp]                 ; 0202AA40 00009de5
	ldr      r1, [r1, r2, lsl #2]     ; 0202AA44 021191e7
	bl       Thunk_0202C8DC           ; 0202AA48 a30700eb
	ldr      r0, [r6, #4]             ; 0202AA4C 040096e5
	cmp      r0, #0                   ; 0202AA50 000050e3
	ldreq    r1, [r6, #0xc]           ; 0202AA54 0c109605
	moveq    r0, #0x18                ; 0202AA58 1800a003
	mlaeq    r0, r1, r0, fp           ; 0202AA5C 91b02000
	beq      .loc_0202AA84            ; 0202AA60 0700000a
	ldr      r2, [r6, #0xc]           ; 0202AA64 0c2096e5
	mov      r1, #0x18                ; 0202AA68 1810a0e3
	mla      r3, r2, r1, fp           ; 0202AA6C 92b123e0
	ldr      r1, [r3, #0x10]          ; 0202AA70 101093e5
	; ptr 0x0214C15C
	ldr      r0, [pc, #0x7c]          ; 0202AA74 7c009fe5
	str      r1, [r5, #0x18]          ; 0202AA78 181085e5
	ldr      r1, [r3, #0x14]          ; 0202AA7C 141093e5
	str      r1, [r5, #0x1c]          ; 0202AA80 1c1085e5
.loc_0202AA84:
	bl       Sub_0202C85C             ; 0202AA84 740700eb
	ldr      r1, [r5, #4]             ; 0202AA88 041095e5
	cmp      r1, r4                   ; 0202AA8C 040051e1
	movne    r0, #1                   ; 0202AA90 0100a013
	moveq    r0, #0                   ; 0202AA94 0000a003
	cmp      r0, #0                   ; 0202AA98 000050e3
	mov      r0, sl                   ; 0202AA9C 0a00a0e1
	beq      .loc_0202AAAC            ; 0202AAA0 0100000a
	bl       Gx3d_0202CB38            ; 0202AAA4 230800eb
	b        .loc_0202AAB0            ; 0202AAA8 000000ea
.loc_0202AAAC:
	bl       Gx3d_0202CA84            ; 0202AAAC f40700eb
.loc_0202AAB0:
	ldr      r1, [r6, #8]             ; 0202AAB0 081096e5
	mov      r0, #0                   ; 0202AAB4 0000a0e3
	str      r0, [r1, #0x74]          ; 0202AAB8 740081e5
	bl       Gx3d_0202CA20            ; 0202AABC d70700eb
.loc_0202AAC0:
	ldr      r8, [r8, #0x30]          ; 0202AAC0 308098e5
	cmp      r8, #0                   ; 0202AAC4 000058e3
	bne      .loc_0202A8C8            ; 0202AAC8 7effff1a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202AACC f88fbde8
	.word    0x021631E4          ; 0202AAD0
	.word    0x0214C154          ; 0202AAD4
	.word    0x0000FFFE          ; 0202AAD8
	.word    0x02163D74          ; 0202AADC
	.word    0x02163D78          ; 0202AAE0
	.word    0x02163274          ; 0202AAE4
	.word    0x02163974          ; 0202AAE8
	.word    0x02163374          ; 0202AAEC
	.word    0x02163384          ; 0202AAF0
	.word    0x02163388          ; 0202AAF4
	.word    0x0214C15C          ; 0202AAF8
	.word    0x021631F4          ; 0202AAFC


Sub_0202AB00::
; General logic (not yet identified)
; arm at 0x0202AB00, 0x15C bytes
; calls: Sub_0202A6C0, Sub_0202AF00, Sub_0202C8EC, Sub_0202C900, Sub_0202B174, Sub_0202B3C4, Math_0202B270, Sub_0202B124
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202AB00 f8402de9
	mov      r5, r0                   ; 0202AB04 0050a0e1
	ldrh     r0, [r5, #0x4e]          ; 0202AB08 be04d5e1
	ldr      r4, [r5, #0x30]          ; 0202AB0C 304095e5
	cmp      r0, #0                   ; 0202AB10 000050e3
	bne      .loc_0202AB60            ; 0202AB14 1100001a
	ldr      r2, [r5, #0x38]          ; 0202AB18 382095e5
	mvn      r0, #0                   ; 0202AB1C 0000e0e3
	cmp      r2, r0                   ; 0202AB20 000052e1
	movne    r0, #1                   ; 0202AB24 0100a013
	moveq    r0, #0                   ; 0202AB28 0000a003
	cmp      r0, #0                   ; 0202AB2C 000050e3
	beq      .loc_0202AB54            ; 0202AB30 0700000a
	; ptr 0x0214C154
	ldr      r1, [pc, #0x114]         ; 0202AB34 14119fe5
	mov      r0, r4                   ; 0202AB38 0400a0e1
	str      r2, [r1, #4]             ; 0202AB3C 042081e5
	bl       Sub_0202A6C0             ; 0202AB40 defeffeb
	; ptr 0x0214C154
	ldr      r0, [pc, #0x104]         ; 0202AB44 04019fe5
	mvn      r1, #0                   ; 0202AB48 0010e0e3
	str      r1, [r0, #4]             ; 0202AB4C 041080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0202AB50 f880bde8
.loc_0202AB54:
	mov      r0, r4                   ; 0202AB54 0400a0e1
	bl       Sub_0202A6C0             ; 0202AB58 d8feffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0202AB5C f880bde8
.loc_0202AB60:
	bl       Sub_0202AF00             ; 0202AB60 e60000eb
	ldrh     r0, [r5, #0x4e]          ; 0202AB64 be04d5e1
	tst      r0, #8                   ; 0202AB68 080010e3
	beq      .loc_0202ABB0            ; 0202AB6C 0f00000a
	ldr      r0, [pc, #0xdc]          ; 0202AB70 dc009fe5
	ldrsh    r7, [r5, #0x4a]          ; 0202AB74 fa74d5e1
	ldr      r0, [r0, #8]             ; 0202AB78 080090e5
	ldrsh    r6, [r5, #0x48]          ; 0202AB7C f864d5e1
	bl       Sub_0202C8EC             ; 0202AB80 590700eb
	cmp      r0, #0                   ; 0202AB84 000050e3
	ldr      r0, [pc, #0xc4]          ; 0202AB88 c4009fe5
	rsbne    r6, r6, #0               ; 0202AB8C 00606612
	ldr      r0, [r0, #8]             ; 0202AB90 080090e5
	bl       Sub_0202C900             ; 0202AB94 590700eb
	cmp      r0, #0                   ; 0202AB98 000050e3
	rsbne    r7, r7, #0               ; 0202AB9C 00706712
	lsl      r0, r6, #0xc             ; 0202ABA0 0606a0e1
	lsl      r1, r7, #0xc             ; 0202ABA4 0716a0e1
	mov      r2, #0                   ; 0202ABA8 0020a0e3
	bl       Sub_0202B174             ; 0202ABAC 700100eb
.loc_0202ABB0:
	ldrh     r0, [r5, #0x4e]          ; 0202ABB0 be04d5e1
	tst      r0, #4                   ; 0202ABB4 040010e3
	beq      .loc_0202ABE4            ; 0202ABB8 0900000a
	ldrh     r0, [r5, #0x4c]          ; 0202ABBC bc04d5e1
	; ptr 0x021175CC
	ldr      r2, [pc, #0x90]          ; 0202ABC0 90209fe5
	asr      r0, r0, #4               ; 0202ABC4 4002a0e1
	lsl      r1, r0, #1               ; 0202ABC8 8010a0e1
	add      r0, r1, #1               ; 0202ABCC 010081e2
	lsl      r3, r1, #1               ; 0202ABD0 8130a0e1
	lsl      r1, r0, #1               ; 0202ABD4 8010a0e1
	ldrsh    r0, [r2, r3]             ; 0202ABD8 f30092e1
	ldrsh    r1, [r2, r1]             ; 0202ABDC f11092e1
	bl       Sub_0202B3C4             ; 0202ABE0 f70100eb
.loc_0202ABE4:
	ldrh     r0, [r5, #0x4e]          ; 0202ABE4 be04d5e1
	tst      r0, #2                   ; 0202ABE8 020010e3
	beq      .loc_0202AC00            ; 0202ABEC 0300000a
	ldr      r0, [r5, #0x40]          ; 0202ABF0 400095e5
	ldr      r1, [r5, #0x44]          ; 0202ABF4 441095e5
	mov      r2, #0x1000              ; 0202ABF8 012aa0e3
	bl       Math_0202B270            ; 0202ABFC 9b0100eb
.loc_0202AC00:
	ldr      r2, [r5, #0x38]          ; 0202AC00 382095e5
	mvn      r0, #0                   ; 0202AC04 0000e0e3
	cmp      r2, r0                   ; 0202AC08 000052e1
	movne    r0, #1                   ; 0202AC0C 0100a013
	moveq    r0, #0                   ; 0202AC10 0000a003
	cmp      r0, #0                   ; 0202AC14 000050e3
	beq      .loc_0202AC3C            ; 0202AC18 0700000a
	; ptr 0x0214C154
	ldr      r1, [pc, #0x2c]          ; 0202AC1C 2c109fe5
	mov      r0, r4                   ; 0202AC20 0400a0e1
	str      r2, [r1, #4]             ; 0202AC24 042081e5
	bl       Sub_0202A6C0             ; 0202AC28 a4feffeb
	; ptr 0x0214C154
	ldr      r0, [pc, #0x1c]          ; 0202AC2C 1c009fe5
	mvn      r1, #0                   ; 0202AC30 0010e0e3
	str      r1, [r0, #4]             ; 0202AC34 041080e5
	b        .loc_0202AC44            ; 0202AC38 010000ea
.loc_0202AC3C:
	mov      r0, r4                   ; 0202AC3C 0400a0e1
	bl       Sub_0202A6C0             ; 0202AC40 9efeffeb
.loc_0202AC44:
	mov      r0, #1                   ; 0202AC44 0100a0e3
	bl       Sub_0202B124             ; 0202AC48 350100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0202AC4C f880bde8
	.word    0x0214C154          ; 0202AC50
	.word    0x021631E4          ; 0202AC54
	.word    0x021175CC          ; 0202AC58


Sub_0202AC5C::
; Contains a loop
; arm at 0x0202AC5C, 0xBC bytes
; calls: Sub_0202C804, Memcpy_02007EF0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202AC5C f8402de9
	mov      r4, r0                   ; 0202AC60 0040a0e1
	bl       Sub_0202C804             ; 0202AC64 e60600eb
	mov      r6, #0                   ; 0202AC68 0060a0e3
	str      r6, [r4, #0x70]          ; 0202AC6C 706084e5
	str      r6, [r4, #0x74]          ; 0202AC70 746084e5
	str      r6, [r4, #0x78]          ; 0202AC74 786084e5
	str      r6, [r4, #0x7c]          ; 0202AC78 7c6084e5
	str      r6, [r4, #0x80]          ; 0202AC7C 806084e5
	str      r6, [r4, #0x84]          ; 0202AC80 846084e5
	strh     r6, [r4, #0x88]          ; 0202AC84 b868c4e1
	strh     r6, [r4, #0x8a]          ; 0202AC88 ba68c4e1
	str      r6, [r4, #0x8c]          ; 0202AC8C 8c6084e5
	str      r6, [r4, #0x90]          ; 0202AC90 906084e5
	strh     r6, [r4, #0x94]          ; 0202AC94 b469c4e1
	ldr      r1, [pc, #0x64]          ; 0202AC98 64109fe5
	ldr      r2, [pc, #0x64]          ; 0202AC9C 64209fe5
	; ptr 0x0214C154
	ldr      r0, [pc, #0x64]          ; 0202ACA0 64009fe5
	ldr      r7, [pc, #0x64]          ; 0202ACA4 64709fe5
	str      r6, [r1, #0xc]           ; 0202ACA8 0c6081e5
	strh     r2, [r0]                 ; 0202ACAC b020c0e1
	mvn      r5, #0                   ; 0202ACB0 0050e0e3
	mov      r4, #0x10                ; 0202ACB4 1040a0e3
.loc_0202ACB8:
	mov      r0, r5                   ; 0202ACB8 0500a0e1
	mov      r2, r4                   ; 0202ACBC 0420a0e1
	add      r1, r7, #0x10            ; 0202ACC0 101087e2
	bl       Memcpy_02007EF0          ; 0202ACC4 8974ffeb
	add      r6, r6, #1               ; 0202ACC8 016086e2
	cmp      r6, #0x20                ; 0202ACCC 200056e3
	add      r7, r7, #0x20            ; 0202ACD0 207087e2
	blt      .loc_0202ACB8            ; 0202ACD4 f7ffffba
	ldr      r3, [pc, #0x24]          ; 0202ACD8 24309fe5
	mov      r0, #0                   ; 0202ACDC 0000a0e3
	strh     r0, [r3]                 ; 0202ACE0 b000c3e1
	ldr      r1, [pc, #0x28]          ; 0202ACE4 28109fe5
	mov      r2, #0x100               ; 0202ACE8 012ca0e3
	strh     r0, [r3, #2]             ; 0202ACEC b200c3e1
	bl       Memcpy_02007EF0          ; 0202ACF0 7e74ffeb
	ldr      r0, [pc, #8]             ; 0202ACF4 08009fe5
	mov      r1, #0                   ; 0202ACF8 0010a0e3
	str      r1, [r0, #4]             ; 0202ACFC 041080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0202AD00 f880bde8
	.word    0x021631E4          ; 0202AD04
	.word    0x0000FFFE          ; 0202AD08
	.word    0x0214C154          ; 0202AD0C
	.word    0x02163974          ; 0202AD10
	.word    0x02163274          ; 0202AD14


Sub_0202AD18::
; Leaf function (calls nothing)
; arm at 0x0202AD18, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [r0, #0x70]          ; 0202AD18 702090e5
	str      r2, [r1, #0x30]          ; 0202AD1C 302081e5
	str      r1, [r0, #0x70]          ; 0202AD20 701080e5
	bx       lr                       ; 0202AD24 1eff2fe1


Sub_0202AD28::
; General logic (not yet identified)
; arm at 0x0202AD28, 0x5C bytes
; calls: Memset_02007E90
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0202AD28 10402de9
	mov      r4, r0                   ; 0202AD2C 0040a0e1
	mov      r1, r4                   ; 0202AD30 0410a0e1
	mov      r0, #0                   ; 0202AD34 0000a0e3
	mov      r2, #0x48                ; 0202AD38 4820a0e3
	bl       Memset_02007E90          ; 0202AD3C 5374ffeb
	mov      r0, #1                   ; 0202AD40 0100a0e3
	str      r0, [r4, #0x10]          ; 0202AD44 100084e5
	mov      r0, #3                   ; 0202AD48 0300a0e3
	; func pointer
	ldr      r1, [pc, #0x20]          ; 0202AD4C 20109fe5
	str      r0, [r4, #0x14]          ; 0202AD50 140084e5
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0202AD54 1c009fe5
	str      r1, [r4, #0x18]          ; 0202AD58 181084e5
	; func pointer
	ldr      r1, [pc, #0x18]          ; 0202AD5C 18109fe5
	str      r0, [r4, #0x1c]          ; 0202AD60 1c0084e5
	; func pointer
	ldr      r0, [pc, #0x14]          ; 0202AD64 14009fe5
	str      r1, [r4, #0x20]          ; 0202AD68 201084e5
	str      r0, [r4, #0x24]          ; 0202AD6C 240084e5
	pop      {r4, pc}                 ; 0202AD70 1080bde8
	; func pointer -> Sub_0202A2A8
	.word    0x0202A2A8          ; 0202AD74
	; func pointer -> Sub_0202A3BC
	.word    0x0202A3BC          ; 0202AD78
	; func pointer -> Sub_0202A440
	.word    0x0202A440          ; 0202AD7C
	; func pointer -> Sub_0202A62C
	.word    0x0202A62C          ; 0202AD80


Gx3d_0202AD84::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Contains a loop
; arm at 0x0202AD84, 0xA8 bytes, class: gx3d
; calls: Memcpy_02007EF0, Sub_0202A0C4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0202AD84 f0412de9
	ldr      r5, [pc, #0x84]          ; 0202AD88 84509fe5
	mov      r4, #0                   ; 0202AD8C 0040a0e3
	str      r0, [r5, #8]             ; 0202AD90 080085e5
	ldr      r1, [pc, #0x7c]          ; 0202AD94 7c109fe5
	; ptr 0x0214C154
	ldr      r0, [pc, #0x7c]          ; 0202AD98 7c009fe5
	str      r4, [r5, #0xc]           ; 0202AD9C 0c4085e5
	strh     r1, [r0]                 ; 0202ADA0 b010c0e1
	ldrh     r0, [r5]                 ; 0202ADA4 b000d5e1
	cmp      r0, #0                   ; 0202ADA8 000050e3
	ble      .loc_0202ADE0            ; 0202ADAC 0b0000da
	ldr      r8, [pc, #0x68]          ; 0202ADB0 68809fe5
	mvn      r7, #0                   ; 0202ADB4 0070e0e3
	mov      r6, #0x10                ; 0202ADB8 1060a0e3
.loc_0202ADBC:
	mov      r0, r7                   ; 0202ADBC 0700a0e1
	mov      r2, r6                   ; 0202ADC0 0620a0e1
	add      r1, r8, #0x10            ; 0202ADC4 101088e2
	bl       Memcpy_02007EF0          ; 0202ADC8 4874ffeb
	ldrh     r0, [r5]                 ; 0202ADCC b000d5e1
	add      r4, r4, #1               ; 0202ADD0 014084e2
	add      r8, r8, #0x20            ; 0202ADD4 208088e2
	cmp      r4, r0                   ; 0202ADD8 000054e1
	blt      .loc_0202ADBC            ; 0202ADDC f6ffffba
.loc_0202ADE0:
	ldr      r3, [pc, #0x2c]          ; 0202ADE0 2c309fe5
	mov      r0, #0                   ; 0202ADE4 0000a0e3
	strh     r0, [r3]                 ; 0202ADE8 b000c3e1
	ldr      r1, [pc, #0x30]          ; 0202ADEC 30109fe5
	mov      r2, #0x100               ; 0202ADF0 012ca0e3
	strh     r0, [r3, #2]             ; 0202ADF4 b200c3e1
	bl       Memcpy_02007EF0          ; 0202ADF8 3c74ffeb
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [pc, #0x24]          ; 0202ADFC 24009fe5
	mov      r1, #0                   ; 0202AE00 0010a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0]                 ; 0202AE04 001080e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0, #0x10]          ; 0202AE08 101080e5
	bl       Sub_0202A0C4             ; 0202AE0C acfcffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0202AE10 f081bde8
	.word    0x021631E4          ; 0202AE14
	.word    0x0000FFFE          ; 0202AE18
	.word    0x0214C154          ; 0202AE1C
	.word    0x02163974          ; 0202AE20
	.word    0x02163274          ; 0202AE24
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000444          ; 0202AE28


Gx3d_0202AE2C::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; arm at 0x0202AE2C, 0x6C bytes, class: gx3d
; calls: Gx3d_0202CA20
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0202AE2C 08402de9
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x58]          ; 0202AE30 58109fe5
	mov      r2, #1                   ; 0202AE34 0120a0e3
	ldr      r0, [pc, #0x54]          ; 0202AE38 54009fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 0202AE3C 002081e5
	ldr      r3, [r0, #8]             ; 0202AE40 083090e5
	ldr      r2, [r3, #0x7c]          ; 0202AE44 7c2093e5
	cmp      r2, #0                   ; 0202AE48 000052e3
	beq      .loc_0202AE80            ; 0202AE4C 0b00000a
	tst      r2, #1                   ; 0202AE50 010012e3
	movne    r1, #0                   ; 0202AE54 0010a013
	strne    r1, [r0, #4]             ; 0202AE58 04108015
	tst      r2, #2                   ; 0202AE5C 020012e3
	beq      .loc_0202AE70            ; 0202AE60 0200000a
	mov      r0, #0                   ; 0202AE64 0000a0e3
	str      r0, [r3, #0x74]          ; 0202AE68 740083e5
	bl       Gx3d_0202CA20            ; 0202AE6C eb0600eb
.loc_0202AE70:
	ldr      r0, [pc, #0x1c]          ; 0202AE70 1c009fe5
	mov      r1, #0                   ; 0202AE74 0010a0e3
	ldr      r0, [r0, #8]             ; 0202AE78 080090e5
	str      r1, [r0, #0x7c]          ; 0202AE7C 7c1080e5
.loc_0202AE80:
	ldr      r0, [pc, #0xc]           ; 0202AE80 0c009fe5
	mov      r1, #0                   ; 0202AE84 0010a0e3
	str      r1, [r0, #8]             ; 0202AE88 081080e5
	pop      {r3, pc}                 ; 0202AE8C 0880bde8
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000448          ; 0202AE90
	.word    0x021631E4          ; 0202AE94


Sub_0202AE98::
; General logic (not yet identified)
; arm at 0x0202AE98, 0x68 bytes
; calls: Thunk_0202BBC4, Thunk_0202BB90, Thunk_0202BBB4, Sub_0202AB00, Sub_0202BBA0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202AE98 38402de9
	ldr      r1, [pc, #0x58]          ; 0202AE9C 58109fe5
	mov      r5, r0                   ; 0202AEA0 0050a0e1
	ldr      r1, [r1, #8]             ; 0202AEA4 081091e5
	ldr      r1, [r1, #0x80]          ; 0202AEA8 801091e5
	cmp      r1, #0                   ; 0202AEAC 000051e3
	beq      .loc_0202AEF4            ; 0202AEB0 0f00000a
	bl       Thunk_0202BBC4           ; 0202AEB4 420300eb
	mov      r4, r0                   ; 0202AEB8 0040a0e1
	mov      r0, #1                   ; 0202AEBC 0100a0e3
	bl       Thunk_0202BB90           ; 0202AEC0 320300eb
	ldr      r0, [pc, #0x30]          ; 0202AEC4 30009fe5
	ldr      r0, [r0, #8]             ; 0202AEC8 080090e5
	ldr      r0, [r0, #0x80]          ; 0202AECC 800090e5
	bl       Thunk_0202BBB4           ; 0202AED0 370300eb
	mov      r0, r5                   ; 0202AED4 0500a0e1
	bl       Sub_0202AB00             ; 0202AED8 08ffffeb
	mov      r0, #0                   ; 0202AEDC 0000a0e3
	bl       Thunk_0202BB90           ; 0202AEE0 2a0300eb
	mov      r0, r4                   ; 0202AEE4 0400a0e1
	bl       Thunk_0202BBB4           ; 0202AEE8 310300eb
	bl       Sub_0202BBA0             ; 0202AEEC 2b0300eb
	pop      {r3, r4, r5, pc}         ; 0202AEF0 3880bde8
.loc_0202AEF4:
	bl       Sub_0202AB00             ; 0202AEF4 01ffffeb
	pop      {r3, r4, r5, pc}         ; 0202AEF8 3880bde8
	.word    0x021631E4          ; 0202AEFC


Sub_0202AF00::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202AF00, 0x224 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0202AF00 f0472de9
	ldr      r0, [pc, #0x1f8]         ; 0202AF04 f8019fe5
	ldr      r1, [r0, #8]             ; 0202AF08 081090e5
	ldr      r1, [r1, #0x7c]          ; 0202AF0C 7c1091e5
	tst      r1, #1                   ; 0202AF10 010011e3
	bne      .loc_0202B040            ; 0202AF14 4900001a
	ldr      r1, [r0, #0xc]           ; 0202AF18 0c1090e5
	lsl      r0, r1, #0x10            ; 0202AF1C 0108a0e1
	add      r6, r1, #1               ; 0202AF20 016081e2
	cmp      r6, #0x20                ; 0202AF24 200056e3
	lsr      r5, r0, #0x10            ; 0202AF28 2058a0e1
	movlt    r0, #1                   ; 0202AF2C 0100a0b3
	movge    r0, #0                   ; 0202AF30 0000a0a3
	cmp      r0, #0                   ; 0202AF34 000050e3
	beq      .loc_0202AFE0            ; 0202AF38 2800000a
	ldr      r0, [pc, #0x1c0]         ; 0202AF3C c0019fe5
	ldr      r1, [r0, #4]             ; 0202AF40 041090e5
	cmp      r1, #0                   ; 0202AF44 000051e3
	beq      .loc_0202AF84            ; 0202AF48 0d00000a
	ldr      r3, [r0, #0xc]           ; 0202AF4C 0c3090e5
	mov      r0, #0x18                ; 0202AF50 1800a0e3
	mul      r8, r3, r0               ; 0202AF54 930008e0
	ldr      r4, [pc, #0x1a8]         ; 0202AF58 a8419fe5
	ldr      r1, [pc, #0x1a8]         ; 0202AF5C a8119fe5
	mul      r7, r6, r0               ; 0202AF60 960007e0
	ldr      r2, [r4, r8]             ; 0202AF64 082094e7
	ldr      r0, [r1, r3, lsl #2]     ; 0202AF68 030191e7
	ldr      r3, [pc, #0x19c]         ; 0202AF6C 9c319fe5
	str      r2, [r4, r7]             ; 0202AF70 072084e7
	ldr      r2, [r3, r8]             ; 0202AF74 082093e7
	str      r0, [r1, r6, lsl #2]     ; 0202AF78 060181e7
	str      r2, [r3, r7]             ; 0202AF7C 072083e7
	b        .loc_0202AFD8            ; 0202AF80 140000ea
.loc_0202AF84:
	ldr      r4, [r0, #0xc]           ; 0202AF84 0c4090e5
	mov      r0, #0x18                ; 0202AF88 1800a0e3
	mul      lr, r4, r0               ; 0202AF8C 94000ee0
	ldr      r1, [pc, #0x17c]         ; 0202AF90 7c119fe5
	mul      ip, r6, r0               ; 0202AF94 96000ce0
	ldr      r8, [pc, #0x178]         ; 0202AF98 78819fe5
	add      sl, r1, lr               ; 0202AF9C 0ea081e0
	ldr      r7, [pc, #0x164]         ; 0202AFA0 64719fe5
	add      sb, r1, ip               ; 0202AFA4 0c9081e0
	ldm      sl!, {r0, r1, r2, r3}    ; 0202AFA8 0f00bae8
	stm      sb!, {r0, r1, r2, r3}    ; 0202AFAC 0f00a9e8
	ldm      sl, {r0, r1}             ; 0202AFB0 03009ae8
	stm      sb, {r0, r1}             ; 0202AFB4 030089e8
	add      sb, r8, lr               ; 0202AFB8 0e9088e0
	ldr      r4, [r7, r4, lsl #2]     ; 0202AFBC 044197e7
	add      r8, r8, ip               ; 0202AFC0 0c8088e0
	ldm      sb!, {r0, r1, r2, r3}    ; 0202AFC4 0f00b9e8
	stm      r8!, {r0, r1, r2, r3}    ; 0202AFC8 0f00a8e8
	str      r4, [r7, r6, lsl #2]     ; 0202AFCC 064187e7
	ldm      sb, {r0, r1}             ; 0202AFD0 030099e8
	stm      r8, {r0, r1}             ; 0202AFD4 030088e8
.loc_0202AFD8:
	ldr      r0, [pc, #0x124]         ; 0202AFD8 24019fe5
	str      r6, [r0, #0xc]           ; 0202AFDC 0c6080e5
.loc_0202AFE0:
	ldr      r0, [pc, #0x11c]         ; 0202AFE0 1c019fe5
	ldr      r2, [pc, #0x130]         ; 0202AFE4 30219fe5
	ldr      r0, [r0, #0xc]           ; 0202AFE8 0c0090e5
	lsl      r6, r5, #3               ; 0202AFEC 8561a0e1
	lsl      r0, r0, #0x10            ; 0202AFF0 0008a0e1
	add      r4, r2, r5, lsl #3       ; 0202AFF4 854182e0
	lsr      r3, r0, #0x10            ; 0202AFF8 2038a0e1
	lsl      r5, r3, #3               ; 0202AFFC 8351a0e1
	ldrh     r1, [r2, r6]             ; 0202B000 b61092e1
	ldrh     r0, [r4, #2]             ; 0202B004 b200d4e1
	add      r3, r2, r3, lsl #3       ; 0202B008 833182e0
	strh     r1, [r2, r5]             ; 0202B00C b51082e1
	strh     r0, [r3, #2]             ; 0202B010 b200c3e1
	ldrh     r2, [r4, #4]             ; 0202B014 b420d4e1
	ldrh     r0, [r4, #6]             ; 0202B018 b600d4e1
	ldr      r1, [pc, #0xfc]          ; 0202B01C fc109fe5
	strh     r2, [r3, #4]             ; 0202B020 b420c3e1
	strh     r0, [r3, #6]             ; 0202B024 b600c3e1
	ldrh     r0, [r1, r6]             ; 0202B028 b60091e1
	cmp      r0, #1                   ; 0202B02C 010050e3
	moveq    r0, #2                   ; 0202B030 0200a003
	strheq   r0, [r1, r5]             ; 0202B034 b5008101
	strhne   r0, [r1, r5]             ; 0202B038 b5008111
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0202B03C f087bde8
.loc_0202B040:
	ldr      r0, [r0, #0xc]           ; 0202B040 0c0090e5
	add      r4, r0, #1               ; 0202B044 014080e2
	cmp      r4, #0x20                ; 0202B048 200054e3
	movlt    r0, #1                   ; 0202B04C 0100a0b3
	movge    r0, #0                   ; 0202B050 0000a0a3
	cmp      r0, #0                   ; 0202B054 000050e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0202B058 f087bd08
	ldr      r0, [pc, #0xa0]          ; 0202B05C a0009fe5
	ldr      r1, [r0, #4]             ; 0202B060 041090e5
	cmp      r1, #0                   ; 0202B064 000051e3
	beq      .loc_0202B0A4            ; 0202B068 0d00000a
	ldr      r3, [r0, #0xc]           ; 0202B06C 0c3090e5
	mov      r0, #0x18                ; 0202B070 1800a0e3
	mul      r7, r3, r0               ; 0202B074 930007e0
	ldr      r5, [pc, #0x88]          ; 0202B078 88509fe5
	ldr      r1, [pc, #0x88]          ; 0202B07C 88109fe5
	mul      r6, r4, r0               ; 0202B080 940006e0
	ldr      r2, [r5, r7]             ; 0202B084 072095e7
	ldr      r0, [r1, r3, lsl #2]     ; 0202B088 030191e7
	ldr      r3, [pc, #0x7c]          ; 0202B08C 7c309fe5
	str      r2, [r5, r6]             ; 0202B090 062085e7
	ldr      r2, [r3, r7]             ; 0202B094 072093e7
	str      r0, [r1, r4, lsl #2]     ; 0202B098 040181e7
	str      r2, [r3, r6]             ; 0202B09C 062083e7
	b        .loc_0202B0F8            ; 0202B0A0 140000ea
.loc_0202B0A4:
	ldr      sb, [r0, #0xc]           ; 0202B0A4 0c9090e5
	mov      r0, #0x18                ; 0202B0A8 1800a0e3
	mul      lr, sb, r0               ; 0202B0AC 99000ee0
	ldr      r1, [pc, #0x5c]          ; 0202B0B0 5c109fe5
	mul      r8, r4, r0               ; 0202B0B4 940008e0
	ldr      ip, [pc, #0x58]          ; 0202B0B8 58c09fe5
	add      r5, r1, lr               ; 0202B0BC 0e5081e0
	ldr      r6, [pc, #0x44]          ; 0202B0C0 44609fe5
	add      r7, r1, r8               ; 0202B0C4 087081e0
	ldm      r5!, {r0, r1, r2, r3}    ; 0202B0C8 0f00b5e8
	stm      r7!, {r0, r1, r2, r3}    ; 0202B0CC 0f00a7e8
	ldm      r5, {r0, r1}             ; 0202B0D0 030095e8
	ldr      r5, [r6, sb, lsl #2]     ; 0202B0D4 095196e7
	add      lr, ip, lr               ; 0202B0D8 0ee08ce0
	stm      r7, {r0, r1}             ; 0202B0DC 030087e8
	add      ip, ip, r8               ; 0202B0E0 08c08ce0
	ldm      lr!, {r0, r1, r2, r3}    ; 0202B0E4 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0202B0E8 0f00ace8
	ldm      lr, {r0, r1}             ; 0202B0EC 03009ee8
	stm      ip, {r0, r1}             ; 0202B0F0 03008ce8
	str      r5, [r6, r4, lsl #2]     ; 0202B0F4 045186e7
.loc_0202B0F8:
	ldr      r0, [pc, #4]             ; 0202B0F8 04009fe5
	str      r4, [r0, #0xc]           ; 0202B0FC 0c4080e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0202B100 f087bde8
	.word    0x021631E4          ; 0202B104
	.word    0x02163384          ; 0202B108
	.word    0x021631F4          ; 0202B10C
	.word    0x02163388          ; 0202B110
	.word    0x02163374          ; 0202B114
	.word    0x02163674          ; 0202B118
	.word    0x02163274          ; 0202B11C
	.word    0x02163278          ; 0202B120


Sub_0202B124::
; Leaf function (calls nothing)
; arm at 0x0202B124, 0x50 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x3c]          ; 0202B124 3c009fe5
	ldr      r0, [r0, #0xc]           ; 0202B128 0c0090e5
	cmp      r0, #0                   ; 0202B12C 000050e3
	movle    r0, #1                   ; 0202B130 0100a0d3
	movgt    r0, #0                   ; 0202B134 0000a0c3
	cmp      r0, #0                   ; 0202B138 000050e3
	bxne     lr                       ; 0202B13C 1eff2f11
	ldr      r1, [pc, #0x20]          ; 0202B140 20109fe5
	; ptr 0x0214C154
	ldr      r0, [pc, #0x20]          ; 0202B144 20009fe5
	ldr      r3, [r1, #0xc]           ; 0202B148 0c3091e5
	ldrh     r2, [r0]                 ; 0202B14C b020d0e1
	sub      r3, r3, #1               ; 0202B150 013043e2
	str      r3, [r1, #0xc]           ; 0202B154 0c3081e5
	cmp      r2, r3                   ; 0202B158 030052e1
	ldrgt    r1, [pc, #0xc]           ; 0202B15C 0c109fc5
	strhgt   r1, [r0]                 ; 0202B160 b010c0c1
	bx       lr                       ; 0202B164 1eff2fe1
	.word    0x021631E4          ; 0202B168
	.word    0x0214C154          ; 0202B16C
	.word    0x0000FFFE          ; 0202B170


Sub_0202B174::
; Uses multiply instructions
; arm at 0x0202B174, 0xFC bytes
; calls: Sub_0202B4F8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0202B174 70402de9
	sub      sp, sp, #0x18            ; 0202B178 18d04de2
	ldr      r3, [pc, #0xd4]          ; 0202B17C d4309fe5
	mov      r4, r2                   ; 0202B180 0240a0e1
	ldr      r2, [r3, #4]             ; 0202B184 042093e5
	cmp      r2, #0                   ; 0202B188 000052e3
	beq      .loc_0202B1D4            ; 0202B18C 1000000a
	ldr      r2, [r3, #0xc]           ; 0202B190 0c2093e5
	mov      r3, #0x18                ; 0202B194 1830a0e3
	mul      r6, r2, r3               ; 0202B198 920306e0
	ldr      r5, [pc, #0xb8]          ; 0202B19C b8509fe5
	ldr      r3, [pc, #0xb8]          ; 0202B1A0 b8309fe5
	ldr      ip, [r5, r6]             ; 0202B1A4 06c095e7
	ldr      lr, [pc, #0xb4]          ; 0202B1A8 b4e09fe5
	add      r0, ip, r0               ; 0202B1AC 00008ce0
	str      r0, [r5, r6]             ; 0202B1B0 060085e7
	ldr      r0, [r3, r2, lsl #2]     ; 0202B1B4 020193e7
	ldr      ip, [lr, r6]             ; 0202B1B8 06c09ee7
	add      r0, r0, r4               ; 0202B1BC 040080e0
	add      r1, ip, r1               ; 0202B1C0 01108ce0
	str      r0, [r3, r2, lsl #2]     ; 0202B1C4 020183e7
	add      sp, sp, #0x18            ; 0202B1C8 18d08de2
	str      r1, [lr, r6]             ; 0202B1CC 06108ee7
	pop      {r4, r5, r6, pc}         ; 0202B1D0 7080bde8
.loc_0202B1D4:
	mov      ip, #0x1000              ; 0202B1D4 01caa0e3
	mov      r2, #0                   ; 0202B1D8 0020a0e3
	str      r0, [sp, #0x10]          ; 0202B1DC 10008de5
	str      ip, [sp]                 ; 0202B1E0 00c08de5
	str      r2, [sp, #4]             ; 0202B1E4 04208de5
	str      r2, [sp, #8]             ; 0202B1E8 08208de5
	str      ip, [sp, #0xc]           ; 0202B1EC 0cc08de5
	str      r1, [sp, #0x14]          ; 0202B1F0 14108de5
	ldr      r1, [r3, #0xc]           ; 0202B1F4 0c1093e5
	mov      r0, #0x18                ; 0202B1F8 1800a0e3
	mul      r3, r1, r0               ; 0202B1FC 910003e0
	ldr      r2, [pc, #0x60]          ; 0202B200 60209fe5
	add      r0, sp, #0               ; 0202B204 00008de2
	add      r1, r2, r3               ; 0202B208 031082e0
	add      r2, r2, r3               ; 0202B20C 032082e0
	bl       Sub_0202B4F8             ; 0202B210 b80000eb
	ldr      r1, [pc, #0x3c]          ; 0202B214 3c109fe5
	mov      r0, #0x18                ; 0202B218 1800a0e3
	ldr      r1, [r1, #0xc]           ; 0202B21C 0c1091e5
	ldr      r2, [pc, #0x44]          ; 0202B220 44209fe5
	mul      r3, r1, r0               ; 0202B224 910003e0
	add      r1, r2, r3               ; 0202B228 031082e0
	add      r0, sp, #0               ; 0202B22C 00008de2
	add      r2, r2, r3               ; 0202B230 032082e0
	bl       Sub_0202B4F8             ; 0202B234 af0000eb
	ldr      r0, [pc, #0x18]          ; 0202B238 18009fe5
	ldr      r2, [pc, #0x1c]          ; 0202B23C 1c209fe5
	ldr      r1, [r0, #0xc]           ; 0202B240 0c1090e5
	ldr      r0, [r2, r1, lsl #2]     ; 0202B244 010192e7
	add      r0, r0, r4               ; 0202B248 040080e0
	str      r0, [r2, r1, lsl #2]     ; 0202B24C 010182e7
	add      sp, sp, #0x18            ; 0202B250 18d08de2
	pop      {r4, r5, r6, pc}         ; 0202B254 7080bde8
	.word    0x021631E4          ; 0202B258
	.word    0x02163384          ; 0202B25C
	.word    0x021631F4          ; 0202B260
	.word    0x02163388          ; 0202B264
	.word    0x02163374          ; 0202B268
	.word    0x02163674          ; 0202B26C


Math_0202B270::
; Uses multiply instructions
; arm at 0x0202B270, 0x154 bytes, class: math
; calls: Sub_0202B4F8, Math_020011F8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202B270 38402de9
	sub      sp, sp, #0x18            ; 0202B274 18d04de2
	ldr      r2, [pc, #0x12c]         ; 0202B278 2c219fe5
	mov      lr, #0                   ; 0202B27C 00e0a0e3
	ldr      r3, [r2, #0xc]           ; 0202B280 0c3092e5
	mov      r2, #0x18                ; 0202B284 1820a0e3
	mul      ip, r3, r2               ; 0202B288 93020ce0
	mov      r5, r0                   ; 0202B28C 0050a0e1
	mov      r4, r1                   ; 0202B290 0140a0e1
	ldr      r2, [pc, #0x114]         ; 0202B294 14219fe5
	add      r0, sp, #0               ; 0202B298 00008de2
	add      r1, r2, ip               ; 0202B29C 0c1082e0
	add      r2, r2, ip               ; 0202B2A0 0c2082e0
	str      r5, [sp]                 ; 0202B2A4 00508de5
	str      lr, [sp, #4]             ; 0202B2A8 04e08de5
	str      lr, [sp, #8]             ; 0202B2AC 08e08de5
	str      r4, [sp, #0xc]           ; 0202B2B0 0c408de5
	str      lr, [sp, #0x10]          ; 0202B2B4 10e08de5
	str      lr, [sp, #0x14]          ; 0202B2B8 14e08de5
	bl       Sub_0202B4F8             ; 0202B2BC 8d0000eb
	mov      r0, r5                   ; 0202B2C0 0500a0e1
	bl       Math_020011F8            ; 0202B2C4 cb57ffeb
	mov      r1, #0                   ; 0202B2C8 0010a0e3
	str      r0, [sp]                 ; 0202B2CC 00008de5
	mov      r0, r4                   ; 0202B2D0 0400a0e1
	str      r1, [sp, #4]             ; 0202B2D4 04108de5
	str      r1, [sp, #8]             ; 0202B2D8 08108de5
	bl       Math_020011F8            ; 0202B2DC c557ffeb
	mov      ip, #0                   ; 0202B2E0 00c0a0e3
	ldr      r1, [pc, #0xc0]          ; 0202B2E4 c0109fe5
	str      r0, [sp, #0xc]           ; 0202B2E8 0c008de5
	ldr      r1, [r1, #0xc]           ; 0202B2EC 0c1091e5
	mov      r0, #0x18                ; 0202B2F0 1800a0e3
	mul      r3, r1, r0               ; 0202B2F4 910003e0
	ldr      r2, [pc, #0xb4]          ; 0202B2F8 b4209fe5
	add      r0, sp, #0               ; 0202B2FC 00008de2
	add      r1, r2, r3               ; 0202B300 031082e0
	add      r2, r2, r3               ; 0202B304 032082e0
	str      ip, [sp, #0x10]          ; 0202B308 10c08de5
	str      ip, [sp, #0x14]          ; 0202B30C 14c08de5
	bl       Sub_0202B4F8             ; 0202B310 780000eb
	ldr      r0, [pc, #0x90]          ; 0202B314 90009fe5
	ldr      r0, [r0, #4]             ; 0202B318 040090e5
	cmp      r0, #0                   ; 0202B31C 000050e3
	bne      .loc_0202B33C            ; 0202B320 0500001a
	; ptr 0x0214C154
	ldr      r1, [pc, #0x8c]          ; 0202B324 8c109fe5
	ldr      r0, [pc, #0x8c]          ; 0202B328 8c009fe5
	ldrh     r1, [r1]                 ; 0202B32C b010d1e1
	cmp      r1, r0                   ; 0202B330 000051e1
	movne    r0, #1                   ; 0202B334 0100a013
	bne      .loc_0202B340            ; 0202B338 0000001a
.loc_0202B33C:
	mov      r0, #0                   ; 0202B33C 0000a0e3
.loc_0202B340:
	cmp      r0, #0                   ; 0202B340 000050e3
	bne      .loc_0202B358            ; 0202B344 0300001a
	ldr      r1, [pc, #0x5c]          ; 0202B348 5c109fe5
	; ptr 0x0214C154
	ldr      r0, [pc, #0x64]          ; 0202B34C 64009fe5
	ldr      r1, [r1, #0xc]           ; 0202B350 0c1091e5
	strh     r1, [r0]                 ; 0202B354 b010c0e1
.loc_0202B358:
	ldr      r1, [pc, #0x4c]          ; 0202B358 4c109fe5
	ldr      r2, [pc, #0x5c]          ; 0202B35C 5c209fe5
	ldr      r0, [r1, #0xc]           ; 0202B360 0c0091e5
	lsl      r0, r0, #0x10            ; 0202B364 0008a0e1
	add      ip, r2, r0, lsr #13      ; 0202B368 a0c682e0
	ldrh     r0, [ip, #4]             ; 0202B36C b400dce1
	cmp      r0, #3                   ; 0202B370 030050e3
	addls    pc, pc, r0, lsl #2       ; 0202B374 00f18f90
	b        .loc_0202B3A4            ; 0202B378 090000ea
.loc_0202B37C:
	b        .loc_0202B38C            ; 0202B37C 020000ea
.loc_0202B380:
	b        .loc_0202B3A4            ; 0202B380 070000ea
.loc_0202B384:
	b        .loc_0202B38C            ; 0202B384 000000ea
.loc_0202B388:
	b        .loc_0202B38C            ; 0202B388 ffffffea
.loc_0202B38C:
	ldrh     r3, [r1, #2]             ; 0202B38C b230d1e1
	mov      r0, #1                   ; 0202B390 0100a0e3
	add      r2, r3, #1               ; 0202B394 012083e2
	strh     r2, [r1, #2]             ; 0202B398 b220c1e1
	strh     r3, [ip, #2]             ; 0202B39C b230cce1
	strh     r0, [ip, #4]             ; 0202B3A0 b400cce1
.loc_0202B3A4:
	add      sp, sp, #0x18            ; 0202B3A4 18d08de2
	pop      {r3, r4, r5, pc}         ; 0202B3A8 3880bde8
	.word    0x021631E4          ; 0202B3AC
	.word    0x02163374          ; 0202B3B0
	.word    0x02163674          ; 0202B3B4
	.word    0x0214C154          ; 0202B3B8
	.word    0x0000FFFE          ; 0202B3BC
	.word    0x02163274          ; 0202B3C0


Sub_0202B3C4::
; Uses multiply instructions
; arm at 0x0202B3C4, 0x120 bytes
; calls: Sub_0202B4F8
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0202B3C4 08402de9
	sub      sp, sp, #0x18            ; 0202B3C8 18d04de2
	ldr      r2, [pc, #0xf8]          ; 0202B3CC f8209fe5
	mov      lr, #0                   ; 0202B3D0 00e0a0e3
	ldr      r3, [r2, #0xc]           ; 0202B3D4 0c3092e5
	mov      r2, #0x18                ; 0202B3D8 1820a0e3
	mul      ip, r3, r2               ; 0202B3DC 93020ce0
	rsb      r3, r0, #0               ; 0202B3E0 003060e2
	str      r0, [sp, #4]             ; 0202B3E4 04008de5
	ldr      r2, [pc, #0xe0]          ; 0202B3E8 e0209fe5
	add      r0, sp, #0               ; 0202B3EC 00008de2
	str      r1, [sp]                 ; 0202B3F0 00108de5
	str      r1, [sp, #0xc]           ; 0202B3F4 0c108de5
	add      r1, r2, ip               ; 0202B3F8 0c1082e0
	add      r2, r2, ip               ; 0202B3FC 0c2082e0
	str      r3, [sp, #8]             ; 0202B400 08308de5
	str      lr, [sp, #0x10]          ; 0202B404 10e08de5
	str      lr, [sp, #0x14]          ; 0202B408 14e08de5
	bl       Sub_0202B4F8             ; 0202B40C 390000eb
	ldr      r1, [pc, #0xb4]          ; 0202B410 b4109fe5
	mov      r0, #0x18                ; 0202B414 1800a0e3
	ldr      r1, [r1, #0xc]           ; 0202B418 0c1091e5
	ldr      r2, [pc, #0xb0]          ; 0202B41C b0209fe5
	mul      r3, r1, r0               ; 0202B420 910003e0
	add      r1, r2, r3               ; 0202B424 031082e0
	add      r0, sp, #0               ; 0202B428 00008de2
	add      r2, r2, r3               ; 0202B42C 032082e0
	bl       Sub_0202B4F8             ; 0202B430 300000eb
	ldr      r0, [pc, #0x90]          ; 0202B434 90009fe5
	ldr      r0, [r0, #4]             ; 0202B438 040090e5
	cmp      r0, #0                   ; 0202B43C 000050e3
	bne      .loc_0202B45C            ; 0202B440 0500001a
	; ptr 0x0214C154
	ldr      r1, [pc, #0x8c]          ; 0202B444 8c109fe5
	ldr      r0, [pc, #0x8c]          ; 0202B448 8c009fe5
	ldrh     r1, [r1]                 ; 0202B44C b010d1e1
	cmp      r1, r0                   ; 0202B450 000051e1
	movne    r0, #1                   ; 0202B454 0100a013
	bne      .loc_0202B460            ; 0202B458 0000001a
.loc_0202B45C:
	mov      r0, #0                   ; 0202B45C 0000a0e3
.loc_0202B460:
	cmp      r0, #0                   ; 0202B460 000050e3
	bne      .loc_0202B478            ; 0202B464 0300001a
	ldr      r1, [pc, #0x5c]          ; 0202B468 5c109fe5
	; ptr 0x0214C154
	ldr      r0, [pc, #0x64]          ; 0202B46C 64009fe5
	ldr      r1, [r1, #0xc]           ; 0202B470 0c1091e5
	strh     r1, [r0]                 ; 0202B474 b010c0e1
.loc_0202B478:
	ldr      r1, [pc, #0x4c]          ; 0202B478 4c109fe5
	ldr      r2, [pc, #0x5c]          ; 0202B47C 5c209fe5
	ldr      r0, [r1, #0xc]           ; 0202B480 0c0091e5
	lsl      r0, r0, #0x10            ; 0202B484 0008a0e1
	add      ip, r2, r0, lsr #13      ; 0202B488 a0c682e0
	ldrh     r0, [ip, #4]             ; 0202B48C b400dce1
	cmp      r0, #3                   ; 0202B490 030050e3
	addls    pc, pc, r0, lsl #2       ; 0202B494 00f18f90
	b        .loc_0202B4C4            ; 0202B498 090000ea
.loc_0202B49C:
	b        .loc_0202B4AC            ; 0202B49C 020000ea
.loc_0202B4A0:
	b        .loc_0202B4C4            ; 0202B4A0 070000ea
.loc_0202B4A4:
	b        .loc_0202B4AC            ; 0202B4A4 000000ea
.loc_0202B4A8:
	b        .loc_0202B4AC            ; 0202B4A8 ffffffea
.loc_0202B4AC:
	ldrh     r3, [r1, #2]             ; 0202B4AC b230d1e1
	mov      r0, #1                   ; 0202B4B0 0100a0e3
	add      r2, r3, #1               ; 0202B4B4 012083e2
	strh     r2, [r1, #2]             ; 0202B4B8 b220c1e1
	strh     r3, [ip, #2]             ; 0202B4BC b230cce1
	strh     r0, [ip, #4]             ; 0202B4C0 b400cce1
.loc_0202B4C4:
	add      sp, sp, #0x18            ; 0202B4C4 18d08de2
	pop      {r3, pc}                 ; 0202B4C8 0880bde8
	.word    0x021631E4          ; 0202B4CC
	.word    0x02163374          ; 0202B4D0
	.word    0x02163674          ; 0202B4D4
	.word    0x0214C154          ; 0202B4D8
	.word    0x0000FFFE          ; 0202B4DC
	.word    0x02163274          ; 0202B4E0


Thunk_0202B4E4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202B4E4, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0x78]          ; 0202B4E4 780090e5
	bx       lr                       ; 0202B4E8 1eff2fe1


Thunk_0202B4EC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202B4EC, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0202B4EC 00c09fe5
	bx       ip                       ; 0202B4F0 1cff2fe1
	; func pointer -> Thunk_0202C844
	.word    0x0202C844          ; 0202B4F4


Sub_0202B4F8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202B4F8, 0x124 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202B4F8 f8402de9
	sub      sp, sp, #0x18            ; 0202B4FC 18d04de2
	ldr      r4, [r0, #4]             ; 0202B500 044090e5
	ldr      r3, [r1, #8]             ; 0202B504 083091e5
	mov      ip, r2                   ; 0202B508 02c0a0e1
	smull    r6, r5, r4, r3           ; 0202B50C 9463c5e0
	ldr      r4, [r0]                 ; 0202B510 004090e5
	ldr      r3, [r1]                 ; 0202B514 003091e5
	cmp      ip, r1                   ; 0202B518 01005ce1
	smlal    r6, r5, r4, r3           ; 0202B51C 9463e5e0
	lsr      r3, r6, #0xc             ; 0202B520 2636a0e1
	addeq    r2, sp, #0               ; 0202B524 00208d02
	orr      r3, r3, r5, lsl #20      ; 0202B528 053a83e1
	str      r3, [r2]                 ; 0202B52C 003082e5
	ldr      r4, [r0, #4]             ; 0202B530 044090e5
	ldr      r3, [r1, #0xc]           ; 0202B534 0c3091e5
	ldr      r5, [r0]                 ; 0202B538 005090e5
	smull    r7, r6, r4, r3           ; 0202B53C 9473c6e0
	ldr      r3, [r1, #4]             ; 0202B540 043091e5
	add      lr, sp, #0               ; 0202B544 00e08de2
	smlal    r7, r6, r5, r3           ; 0202B548 9573e6e0
	lsr      r3, r7, #0xc             ; 0202B54C 2736a0e1
	orr      r3, r3, r6, lsl #20      ; 0202B550 063a83e1
	str      r3, [r2, #4]             ; 0202B554 043082e5
	ldr      r4, [r0, #0xc]           ; 0202B558 0c4090e5
	ldr      r3, [r1, #8]             ; 0202B55C 083091e5
	ldr      r5, [r0, #8]             ; 0202B560 085090e5
	smull    r7, r6, r4, r3           ; 0202B564 9473c6e0
	ldr      r3, [r1]                 ; 0202B568 003091e5
	cmp      r2, lr                   ; 0202B56C 0e0052e1
	smlal    r7, r6, r5, r3           ; 0202B570 9573e6e0
	lsr      r3, r7, #0xc             ; 0202B574 2736a0e1
	orr      r3, r3, r6, lsl #20      ; 0202B578 063a83e1
	str      r3, [r2, #8]             ; 0202B57C 083082e5
	ldr      r4, [r0, #0xc]           ; 0202B580 0c4090e5
	ldr      r3, [r1, #0xc]           ; 0202B584 0c3091e5
	ldr      r5, [r0, #8]             ; 0202B588 085090e5
	smull    r7, r6, r4, r3           ; 0202B58C 9473c6e0
	ldr      r3, [r1, #4]             ; 0202B590 043091e5
	addne    sp, sp, #0x18            ; 0202B594 18d08d12
	smlal    r7, r6, r5, r3           ; 0202B598 9573e6e0
	lsr      r3, r7, #0xc             ; 0202B59C 2736a0e1
	orr      r3, r3, r6, lsl #20      ; 0202B5A0 063a83e1
	str      r3, [r2, #0xc]           ; 0202B5A4 0c3082e5
	ldr      r4, [r0, #0x14]          ; 0202B5A8 144090e5
	ldr      r3, [r1, #8]             ; 0202B5AC 083091e5
	ldr      r5, [r0, #0x10]          ; 0202B5B0 105090e5
	smull    r7, r6, r4, r3           ; 0202B5B4 9473c6e0
	ldr      r3, [r1]                 ; 0202B5B8 003091e5
	ldr      r4, [r1, #0x10]          ; 0202B5BC 104091e5
	smlal    r7, r6, r5, r3           ; 0202B5C0 9573e6e0
	lsr      r3, r7, #0xc             ; 0202B5C4 2736a0e1
	orr      r3, r3, r6, lsl #20      ; 0202B5C8 063a83e1
	add      r3, r4, r3               ; 0202B5CC 033084e0
	str      r3, [r2, #0x10]          ; 0202B5D0 103082e5
	ldr      r4, [r0, #0x14]          ; 0202B5D4 144090e5
	ldr      r3, [r1, #0xc]           ; 0202B5D8 0c3091e5
	ldr      r5, [r0, #0x10]          ; 0202B5DC 105090e5
	ldr      r0, [r1, #4]             ; 0202B5E0 040091e5
	smull    r6, r3, r4, r3           ; 0202B5E4 9463c3e0
	smlal    r6, r3, r5, r0           ; 0202B5E8 9560e3e0
	lsr      r0, r6, #0xc             ; 0202B5EC 2606a0e1
	ldr      r1, [r1, #0x14]          ; 0202B5F0 141091e5
	orr      r0, r0, r3, lsl #20      ; 0202B5F4 030a80e1
	add      r0, r1, r0               ; 0202B5F8 000081e0
	str      r0, [r2, #0x14]          ; 0202B5FC 140082e5
	popne    {r3, r4, r5, r6, r7, pc} ; 0202B600 f880bd18
	ldm      lr!, {r0, r1, r2, r3}    ; 0202B604 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0202B608 0f00ace8
	ldm      lr, {r0, r1}             ; 0202B60C 03009ee8
	stm      ip, {r0, r1}             ; 0202B610 03008ce8
	add      sp, sp, #0x18            ; 0202B614 18d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0202B618 f880bde8


Sub_0202B61C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202B61C, 0x18 bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 0202B61C 0c209fe5
	mov      r1, #0x30                ; 0202B620 3010a0e3
	ldr      r2, [r2, #8]             ; 0202B624 082092e5
	mla      r0, r1, r0, r2           ; 0202B628 912020e0
	bx       lr                       ; 0202B62C 1eff2fe1
	.word    0x0216417C          ; 0202B630


ObjSub_0202B634::
; Uses multiply instructions
; arm at 0x0202B634, 0xA4 bytes
; calls: Memset_02029C68, ObjSub_02029C84
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202B634 f8402de9
	ldr      ip, [pc, #0x94]          ; 0202B638 94c09fe5
	mov      r4, #0x30                ; 0202B63C 3040a0e3
	ldr      ip, [ip, #8]             ; 0202B640 08c09ce5
	mov      r7, r1                   ; 0202B644 0170a0e1
	mla      r4, r0, r4, ip           ; 0202B648 90c424e0
	mov      r0, r4                   ; 0202B64C 0400a0e1
	mov      r6, r2                   ; 0202B650 0260a0e1
	mov      r5, r3                   ; 0202B654 0350a0e1
	bl       Memset_02029C68          ; 0202B658 82f9ffeb
	mvn      r0, #0                   ; 0202B65C 0000e0e3
	cmp      r7, r0                   ; 0202B660 000057e1
	beq      .loc_0202B678            ; 0202B664 0300000a
	mov      r0, r4                   ; 0202B668 0400a0e1
	mov      r2, r7                   ; 0202B66C 0720a0e1
	mov      r1, #0                   ; 0202B670 0010a0e3
	bl       ObjSub_02029C84          ; 0202B674 82f9ffeb
.loc_0202B678:
	mvn      r0, #0                   ; 0202B678 0000e0e3
	cmp      r6, r0                   ; 0202B67C 000056e1
	beq      .loc_0202B694            ; 0202B680 0300000a
	mov      r0, r4                   ; 0202B684 0400a0e1
	mov      r2, r6                   ; 0202B688 0620a0e1
	mov      r1, #1                   ; 0202B68C 0110a0e3
	bl       ObjSub_02029C84          ; 0202B690 7bf9ffeb
.loc_0202B694:
	mvn      r0, #0                   ; 0202B694 0000e0e3
	cmp      r5, r0                   ; 0202B698 000055e1
	beq      .loc_0202B6B0            ; 0202B69C 0300000a
	mov      r0, r4                   ; 0202B6A0 0400a0e1
	mov      r2, r5                   ; 0202B6A4 0520a0e1
	mov      r1, #2                   ; 0202B6A8 0210a0e3
	bl       ObjSub_02029C84          ; 0202B6AC 74f9ffeb
.loc_0202B6B0:
	ldr      r1, [sp, #0x18]          ; 0202B6B0 18109de5
	ldr      r0, [sp, #0x1c]          ; 0202B6B4 1c009de5
	str      r1, [r4, #0xc]           ; 0202B6B8 0c1084e5
	ldr      r1, [sp, #0x20]          ; 0202B6BC 20109de5
	str      r0, [r4, #0x10]          ; 0202B6C0 100084e5
	ldr      r0, [sp, #0x24]          ; 0202B6C4 24009de5
	str      r1, [r4, #0x14]          ; 0202B6C8 141084e5
	str      r0, [r4, #0x18]          ; 0202B6CC 180084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0202B6D0 f880bde8
	.word    0x0216417C          ; 0202B6D4


Sub_0202B6D8::
; Contains a loop
; arm at 0x0202B6D8, 0x64 bytes
; calls: Memset_02029C68
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202B6D8 f8402de9
	ldr      r3, [pc, #0x54]          ; 0202B6DC 54309fe5
	movs     r6, r1                   ; 0202B6E0 0160b0e1
	mov      r7, r0                   ; 0202B6E4 0070a0e1
	mov      r5, #0                   ; 0202B6E8 0050a0e3
	stm      r3, {r2, r6, r7}         ; 0202B6EC c40083e8
	popeq    {r3, r4, r5, r6, r7, pc} ; 0202B6F0 f880bd08
	mov      r4, r5                   ; 0202B6F4 0540a0e1
.loc_0202B6F8:
	mov      r0, r7                   ; 0202B6F8 0700a0e1
	bl       Memset_02029C68          ; 0202B6FC 59f9ffeb
	str      r4, [r7, #0xc]           ; 0202B700 0c4087e5
	str      r4, [r7, #0x10]          ; 0202B704 104087e5
	str      r4, [r7, #0x14]          ; 0202B708 144087e5
	str      r4, [r7, #0x18]          ; 0202B70C 184087e5
	str      r4, [r7, #0x1c]          ; 0202B710 1c4087e5
	str      r4, [r7, #0x20]          ; 0202B714 204087e5
	str      r4, [r7, #0x24]          ; 0202B718 244087e5
	str      r4, [r7, #0x28]          ; 0202B71C 284087e5
	add      r5, r5, #1               ; 0202B720 015085e2
	str      r4, [r7, #0x2c]          ; 0202B724 2c4087e5
	cmp      r5, r6                   ; 0202B728 060055e1
	add      r7, r7, #0x30            ; 0202B72C 307087e2
	blo      .loc_0202B6F8            ; 0202B730 f0ffff3a
	pop      {r3, r4, r5, r6, r7, pc} ; 0202B734 f880bde8
	.word    0x0216417C          ; 0202B738


Sub_0202B73C::
; Contains a loop
; arm at 0x0202B73C, 0x124 bytes
; calls: Thunk_02029C8C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202B73C f84f2de9
	sub      sp, sp, #8               ; 0202B740 08d04de2
	ldr      r1, [pc, #0x10c]         ; 0202B744 0c119fe5
	mov      r0, #0                   ; 0202B748 0000a0e3
	str      r0, [sp, #4]             ; 0202B74C 04008de5
	ldr      r0, [r1, #4]             ; 0202B750 040091e5
	cmp      r0, #0                   ; 0202B754 000050e3
	addls    sp, sp, #8               ; 0202B758 08d08d92
	popls    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202B75C f88fbd98
	ldr      r0, [sp, #4]             ; 0202B760 04009de5
	str      r0, [sp]                 ; 0202B764 00008de5
.loc_0202B768:
	ldr      r4, [pc, #0xe8]          ; 0202B768 e8409fe5
	ldr      r0, [sp]                 ; 0202B76C 00009de5
	ldr      r1, [r4, #8]             ; 0202B770 081094e5
	add      r8, r1, r0               ; 0202B774 008081e0
	ldr      r0, [r8, #0x1c]          ; 0202B778 1c0098e5
	cmp      r0, #0                   ; 0202B77C 000050e3
	beq      .loc_0202B824            ; 0202B780 2700000a
	mov      r7, #0                   ; 0202B784 0070a0e3
	cmp      r7, #3                   ; 0202B788 030057e3
	bge      .loc_0202B81C            ; 0202B78C 220000aa
	; ptr 0x0211BFA4
	ldr      r5, [pc, #0xc4]          ; 0202B790 c4509fe5
	mov      fp, r7                   ; 0202B794 07b0a0e1
	mov      r6, #1                   ; 0202B798 0160a0e3
.loc_0202B79C:
	ldr      r0, [r8, #0x24]          ; 0202B79C 240098e5
	mov      r1, fp                   ; 0202B7A0 0b10a0e1
	tst      r0, r6, lsl r7           ; 0202B7A4 160710e1
	beq      .loc_0202B7B8            ; 0202B7A8 0200000a
	ldr      r0, [r8, #0x20]          ; 0202B7AC 200098e5
	tst      r0, r6, lsl r7           ; 0202B7B0 160710e1
	movne    r1, r6                   ; 0202B7B4 0610a011
.loc_0202B7B8:
	cmp      r1, #0                   ; 0202B7B8 000051e3
	beq      .loc_0202B810            ; 0202B7BC 1300000a
	cmp      r7, #0                   ; 0202B7C0 000057e3
	ldreq    sl, [r8, #0x14]          ; 0202B7C4 14a09805
	ldr      sb, [r5, r7, lsl #2]     ; 0202B7C8 079195e7
	mov      r0, r8                   ; 0202B7CC 0800a0e1
	mov      r1, r7                   ; 0202B7D0 0710a0e1
	ldrne    sl, [r8, #0x10]          ; 0202B7D4 10a09815
	bl       Thunk_02029C8C           ; 0202B7D8 2bf9ffeb
	ldr      r2, [r8, #0x28]          ; 0202B7DC 282098e5
	mov      r1, r0                   ; 0202B7E0 0010a0e1
	mov      r0, sb                   ; 0202B7E4 0900a0e1
	ldr      r3, [r8, #0x2c]          ; 0202B7E8 2c3098e5
	ldr      sb, [r4]                 ; 0202B7EC 009094e5
	add      r2, sl, r2               ; 0202B7F0 02208ae0
	blx      sb                       ; 0202B7F4 39ff2fe1
	cmp      r0, #0                   ; 0202B7F8 000050e3
	beq      .loc_0202B810            ; 0202B7FC 0300000a
	mvn      r0, r6, lsl r7           ; 0202B800 1607e0e1
	ldr      r1, [r8, #0x24]          ; 0202B804 241098e5
	and      r0, r1, r0               ; 0202B808 000001e0
	str      r0, [r8, #0x24]          ; 0202B80C 240088e5
.loc_0202B810:
	add      r7, r7, #1               ; 0202B810 017087e2
	cmp      r7, #3                   ; 0202B814 030057e3
	blt      .loc_0202B79C            ; 0202B818 dfffffba
.loc_0202B81C:
	mov      r0, #0                   ; 0202B81C 0000a0e3
	str      r0, [r8, #0x20]          ; 0202B820 200088e5
.loc_0202B824:
	ldr      r0, [sp, #4]             ; 0202B824 04009de5
	ldr      r1, [pc, #0x28]          ; 0202B828 28109fe5
	add      r0, r0, #1               ; 0202B82C 010080e2
	str      r0, [sp, #4]             ; 0202B830 04008de5
	ldr      r0, [sp]                 ; 0202B834 00009de5
	ldr      r1, [r1, #4]             ; 0202B838 041091e5
	add      r0, r0, #0x30            ; 0202B83C 300080e2
	str      r0, [sp]                 ; 0202B840 00008de5
	ldr      r0, [sp, #4]             ; 0202B844 04009de5
	cmp      r0, r1                   ; 0202B848 010050e1
	blo      .loc_0202B768            ; 0202B84C c5ffff3a
	add      sp, sp, #8               ; 0202B850 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202B854 f88fbde8
	.word    0x0216417C          ; 0202B858
	.word    0x0211BFA4          ; 0202B85C


Sub_0202B860::
; General logic (not yet identified)
; arm at 0x0202B860, 0x24 bytes
; calls: Sub_0202B61C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202B860 38402de9
	mov      r5, r1                   ; 0202B864 0150a0e1
	mov      r4, r2                   ; 0202B868 0240a0e1
	bl       Sub_0202B61C             ; 0202B86C 6affffeb
	mvn      r1, #0                   ; 0202B870 0010e0e3
	str      r1, [r0, #0x24]          ; 0202B874 241080e5
	str      r5, [r0, #0x28]          ; 0202B878 285080e5
	str      r4, [r0, #0x2c]          ; 0202B87C 2c4080e5
	pop      {r3, r4, r5, pc}         ; 0202B880 3880bde8


ObjSub_0202B884::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202B884, 0x58 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x4c]          ; 0202B884 4c109fe5
	mov      r0, #0                   ; 0202B888 0000a0e3
	ldr      r3, [r1, #4]             ; 0202B88C 043091e5
	cmp      r3, #0                   ; 0202B890 000053e3
	bls      .loc_0202B8D0            ; 0202B894 0d00009a
	ldr      ip, [r1, #8]             ; 0202B898 08c091e5
	mov      r2, ip                   ; 0202B89C 0c20a0e1
.loc_0202B8A0:
	ldr      r1, [r2, #0x1c]          ; 0202B8A0 1c1092e5
	cmp      r1, #1                   ; 0202B8A4 010051e3
	beq      .loc_0202B8C0            ; 0202B8A8 0400000a
	mov      r1, #0x30                ; 0202B8AC 3010a0e3
	mla      r1, r0, r1, ip           ; 0202B8B0 90c121e0
	mov      r2, #1                   ; 0202B8B4 0120a0e3
	str      r2, [r1, #0x1c]          ; 0202B8B8 1c2081e5
	bx       lr                       ; 0202B8BC 1eff2fe1
.loc_0202B8C0:
	add      r0, r0, #1               ; 0202B8C0 010080e2
	cmp      r0, r3                   ; 0202B8C4 030050e1
	add      r2, r2, #0x30            ; 0202B8C8 302082e2
	blo      .loc_0202B8A0            ; 0202B8CC f3ffff3a
.loc_0202B8D0:
	mvn      r0, #0                   ; 0202B8D0 0000e0e3
	bx       lr                       ; 0202B8D4 1eff2fe1
	.word    0x0216417C          ; 0202B8D8


ObjSub_0202B8DC::
; Uses multiply instructions
; arm at 0x0202B8DC, 0x4C bytes
; calls: Memset_02029C68
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202B8DC 10402de9
	ldr      r2, [pc, #0x3c]          ; 0202B8E0 3c209fe5
	mov      r1, #0x30                ; 0202B8E4 3010a0e3
	ldr      r2, [r2, #8]             ; 0202B8E8 082092e5
	mla      r4, r0, r1, r2           ; 0202B8EC 902124e0
	mov      r0, r4                   ; 0202B8F0 0400a0e1
	bl       Memset_02029C68          ; 0202B8F4 dbf8ffeb
	mov      r0, #0                   ; 0202B8F8 0000a0e3
	str      r0, [r4, #0xc]           ; 0202B8FC 0c0084e5
	str      r0, [r4, #0x10]          ; 0202B900 100084e5
	str      r0, [r4, #0x14]          ; 0202B904 140084e5
	str      r0, [r4, #0x18]          ; 0202B908 180084e5
	str      r0, [r4, #0x1c]          ; 0202B90C 1c0084e5
	str      r0, [r4, #0x20]          ; 0202B910 200084e5
	str      r0, [r4, #0x24]          ; 0202B914 240084e5
	str      r0, [r4, #0x28]          ; 0202B918 280084e5
	str      r0, [r4, #0x2c]          ; 0202B91C 2c0084e5
	pop      {r4, pc}                 ; 0202B920 1080bde8
	.word    0x0216417C          ; 0202B924


Gx3d_0202B928::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Leaf function (calls nothing)
; arm at 0x0202B928, 0x268 bytes, class: gx3d
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0202B928 f0412de9
	sub      sp, sp, #8               ; 0202B92C 08d04de2
	mov      r6, r0                   ; 0202B930 0060a0e1
	ldr      r0, [pc, #0x22c]         ; 0202B934 2c029fe5
	ldm      r6, {r4, r5}             ; 0202B938 300096e8
	and      r0, r4, r0               ; 0202B93C 000004e0
	and      r4, r0, #0xc0000000      ; 0202B940 034100e2
	lsr      lr, r4, #0x1e            ; 0202B944 24efa0e1
	and      r0, r0, #0xc000          ; 0202B948 030900e2
	lsl      r5, r5, #0x16            ; 0202B94C 055ba0e1
	asr      ip, r0, #0xe             ; 0202B950 40c7a0e1
	lsr      r5, r5, #0x16            ; 0202B954 255ba0e1
	; ptr 0x0211BF8C
	ldr      r4, [pc, #0x20c]         ; 0202B958 0c429fe5
	lsl      r7, r5, #0x10            ; 0202B95C 0578a0e1
	; ptr 0x0211BF74
	ldr      r0, [pc, #0x208]         ; 0202B960 08029fe5
	add      r5, r4, ip, lsl #3       ; 0202B964 8c5184e0
	lsl      r8, lr, #1               ; 0202B968 8e80a0e1
	add      r4, r0, ip, lsl #3       ; 0202B96C 8c4180e0
	ldrh     r5, [r8, r5]             ; 0202B970 b55098e1
	ldr      r0, [sp, #0x20]          ; 0202B974 20009de5
	ldrh     r4, [r8, r4]             ; 0202B978 b44098e1
	str      r5, [r0, #0x10]          ; 0202B97C 105080e5
	mov      r5, r1                   ; 0202B980 0150a0e1
	str      r4, [r0, #0x14]          ; 0202B984 144080e5
	ldr      r8, [r5, #0x14]          ; 0202B988 148095e5
	mov      r4, r3                   ; 0202B98C 0340a0e1
	cmp      r8, #0                   ; 0202B990 000058e3
	lsr      r1, r7, #0x10            ; 0202B994 2718a0e1
	bne      .loc_0202BA08            ; 0202B998 1a00001a
	ldr      r3, [r5, #8]             ; 0202B99C 083095e5
	ldr      r7, [r5]                 ; 0202B9A0 007095e5
	lsl      r3, r3, #0x1a            ; 0202B9A4 033da0e1
	orr      r2, r3, r2, lsr #3       ; 0202B9A8 a22183e1
	orr      r2, r2, #0x40000000      ; 0202B9AC 012182e3
	orr      r2, r2, r7, lsl #20      ; 0202B9B0 072a82e1
	ldr      r3, [r5, #4]             ; 0202B9B4 043095e5
	ldr      r7, [r5, #0x10]          ; 0202B9B8 107095e5
	orr      r3, r2, r3, lsl #23      ; 0202B9BC 833b82e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r2, [pc, #0x1ac]         ; 0202B9C0 ac219fe5
	orr      r3, r3, r7, lsl #29      ; 0202B9C4 873e83e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r3, [r2]                 ; 0202B9C8 003082e5
	ldr      r2, [r5, #8]             ; 0202B9CC 082095e5
	ldr      r3, [r5]                 ; 0202B9D0 003095e5
	cmp      r2, #4                   ; 0202B9D4 040052e3
	; ptr 0x0211BFC0
	ldr      r2, [pc, #0x198]         ; 0202B9D8 98219fe5
	lsleq    r1, r1, #0xf             ; 0202B9DC 8117a001
	ldr      r2, [r2, r3, lsl #2]     ; 0202B9E0 032192e7
	lsreq    r1, r1, #0x10            ; 0202B9E4 2118a001
	sub      r2, r2, #1               ; 0202B9E8 012042e2
	and      r2, r1, r2               ; 0202B9EC 022001e0
	lsl      r2, r2, #0xf             ; 0202B9F0 8227a0e1
	str      r2, [r0]                 ; 0202B9F4 002080e5
	ldr      r2, [r5]                 ; 0202B9F8 002095e5
	asr      r1, r1, r2               ; 0202B9FC 5112a0e1
	lsl      r1, r1, #0xf             ; 0202BA00 8117a0e1
	b        .loc_0202BA70            ; 0202BA04 190000ea
.loc_0202BA08:
	and      r3, r8, #0x700000        ; 0202BA08 073608e2
	asr      r3, r3, #0x14            ; 0202BA0C 433aa0e1
	add      r7, r3, #5               ; 0202BA10 057083e2
	lsl      r3, ip, #0x10            ; 0202BA14 0c38a0e1
	add      ip, r2, r1, lsl r7       ; 0202BA18 11c782e0
	lsl      r1, lr, #0x10            ; 0202BA1C 0e18a0e1
	lsr      r8, r3, #0x10            ; 0202BA20 2388a0e1
	; ptr 0x0211BFE0
	ldr      r7, [pc, #0x150]         ; 0202BA24 50719fe5
	ldr      lr, [r5, #8]             ; 0202BA28 08e095e5
	lsr      r3, ip, #3               ; 0202BA2C ac31a0e1
	orr      ip, r3, lr, lsl #26      ; 0202BA30 0ecd83e1
	; ptr 0x0211C010
	ldr      r2, [pc, #0x144]         ; 0202BA34 44219fe5
	lsr      lr, r1, #0x10            ; 0202BA38 21e8a0e1
	add      r1, r2, r8, lsl #4       ; 0202BA3C 081282e0
	add      r3, r7, r8, lsl #4       ; 0202BA40 083287e0
	ldr      r2, [r3, lr, lsl #2]     ; 0202BA44 0e2193e7
	orr      r3, ip, #0x40000000      ; 0202BA48 01318ce3
	orr      r2, r3, r2, lsl #20      ; 0202BA4C 022a83e1
	ldr      r1, [r1, lr, lsl #2]     ; 0202BA50 0e1191e7
	ldr      r3, [r5, #0x10]          ; 0202BA54 103095e5
	orr      r2, r2, r1, lsl #23      ; 0202BA58 812b82e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x110]         ; 0202BA5C 10119fe5
	orr      r2, r2, r3, lsl #29      ; 0202BA60 832e82e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 0202BA64 002081e5
	mov      r1, #0                   ; 0202BA68 0010a0e3
	str      r1, [r0]                 ; 0202BA6C 001080e5
.loc_0202BA70:
	str      r1, [r0, #4]             ; 0202BA70 041080e5
	ldr      r2, [r0]                 ; 0202BA74 002090e5
	ldr      r1, [r0, #0x10]          ; 0202BA78 101090e5
	add      r1, r2, r1, lsl #12      ; 0202BA7C 011682e0
	str      r1, [r0, #8]             ; 0202BA80 081080e5
	ldr      r2, [r0, #4]             ; 0202BA84 042090e5
	ldr      r1, [r0, #0x14]          ; 0202BA88 141090e5
	add      r1, r2, r1, lsl #12      ; 0202BA8C 011682e0
	str      r1, [r0, #0xc]           ; 0202BA90 0c1080e5
	ldr      r1, [r6]                 ; 0202BA94 001096e5
	lsl      r2, r1, #2               ; 0202BA98 0121a0e1
	lsl      r1, r1, #3               ; 0202BA9C 8111a0e1
	lsr      ip, r2, #0x1f            ; 0202BAA0 a2cfa0e1
	lsrs     r3, r1, #0x1f            ; 0202BAA4 a13fb0e1
	beq      .loc_0202BABC            ; 0202BAA8 0300000a
	ldr      r2, [r0]                 ; 0202BAAC 002090e5
	ldr      r1, [r0, #8]             ; 0202BAB0 081090e5
	str      r1, [r0]                 ; 0202BAB4 001080e5
	str      r2, [r0, #8]             ; 0202BAB8 082080e5
.loc_0202BABC:
	cmp      ip, #0                   ; 0202BABC 00005ce3
	beq      .loc_0202BAD4            ; 0202BAC0 0300000a
	ldr      r2, [r0, #4]             ; 0202BAC4 042090e5
	ldr      r1, [r0, #0xc]           ; 0202BAC8 0c1090e5
	str      r1, [r0, #4]             ; 0202BACC 041080e5
	str      r2, [r0, #0xc]           ; 0202BAD0 0c2080e5
.loc_0202BAD4:
	ldr      r1, [pc, #0xa8]          ; 0202BAD4 a8109fe5
	ldr      r7, [r1]                 ; 0202BAD8 007091e5
	cmp      r7, #0                   ; 0202BADC 000057e3
	beq      .loc_0202BAFC            ; 0202BAE0 0500000a
	str      r3, [sp]                 ; 0202BAE4 00308de5
	add      r1, r0, #4               ; 0202BAE8 041080e2
	add      r2, r0, #8               ; 0202BAEC 082080e2
	add      r3, r0, #0xc             ; 0202BAF0 0c3080e2
	str      ip, [sp, #4]             ; 0202BAF4 04c08de5
	blx      r7                       ; 0202BAF8 37ff2fe1
.loc_0202BAFC:
	ldr      r0, [r6, #4]             ; 0202BAFC 040096e5
	ldr      r1, [r6]                 ; 0202BB00 001096e5
	lsl      r0, r0, #0x10            ; 0202BB04 0008a0e1
	lsr      r0, r0, #0x1c            ; 0202BB08 200ea0e1
	lsl      r3, r1, #0x12            ; 0202BB0C 0139a0e1
	ldr      r1, [r5, #0xc]           ; 0202BB10 0c1095e5
	lsl      r0, r0, #0x10            ; 0202BB14 0008a0e1
	; ptr 0x0211BFB8
	ldr      r2, [pc, #0x68]          ; 0202BB18 68209fe5
	lsr      r3, r3, #0x1f            ; 0202BB1C a33fa0e1
	cmp      r1, #0                   ; 0202BB20 000051e3
	lsr      r0, r0, #0x10            ; 0202BB24 2008a0e1
	ldr      r1, [r2, r3, lsl #2]     ; 0202BB28 031192e7
	lslne    r0, r0, #9               ; 0202BB2C 8004a011
	bne      .loc_0202BB40            ; 0202BB30 0200001a
	cmp      r1, #4                   ; 0202BB34 040051e3
	moveq    r0, #0                   ; 0202BB38 0000a003
	lslne    r0, r0, #5               ; 0202BB3C 8002a011
.loc_0202BB40:
	cmp      r1, #2                   ; 0202BB40 020051e3
	moveq    r2, #1                   ; 0202BB44 0120a003
	movne    r2, #0                   ; 0202BB48 0020a013
	add      r1, r4, r0               ; 0202BB4C 001084e0
	rsb      r0, r2, #4               ; 0202BB50 040062e2
	lsr      r1, r1, r0               ; 0202BB54 3110a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r0, [pc, #0x2c]          ; 0202BB58 2c009fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r0]                 ; 0202BB5C 001080e5
	add      sp, sp, #8               ; 0202BB60 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0202BB64 f081bde8
	.word    0xC000C000          ; 0202BB68
	.word    0x0211BF8C          ; 0202BB6C
	.word    0x0211BF74          ; 0202BB70
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x040004A8          ; 0202BB74
	.word    0x0211BFC0          ; 0202BB78
	.word    0x0211BFE0          ; 0202BB7C
	.word    0x0211C010          ; 0202BB80
	.word    0x02164188          ; 0202BB84
	.word    0x0211BFB8          ; 0202BB88
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x040004AC          ; 0202BB8C


Thunk_0202BB90::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202BB90, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0202BB90 04109fe5
	str      r0, [r1, #8]             ; 0202BB94 080081e5
	bx       lr                       ; 0202BB98 1eff2fe1
	.word    0x02164188          ; 0202BB9C


Sub_0202BBA0::
; Leaf function (calls nothing)
; arm at 0x0202BBA0, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0202BBA0 08009fe5
	mov      r1, #0                   ; 0202BBA4 0010a0e3
	str      r1, [r0, #4]             ; 0202BBA8 041080e5
	bx       lr                       ; 0202BBAC 1eff2fe1
	.word    0x02164188          ; 0202BBB0


Thunk_0202BBB4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202BBB4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214C174
	ldr      r1, [pc, #4]             ; 0202BBB4 04109fe5
	str      r0, [r1]                 ; 0202BBB8 000081e5
	bx       lr                       ; 0202BBBC 1eff2fe1
	.word    0x0214C174          ; 0202BBC0


Thunk_0202BBC4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202BBC4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214C174
	ldr      r0, [pc, #4]             ; 0202BBC4 04009fe5
	ldr      r0, [r0]                 ; 0202BBC8 000090e5
	bx       lr                       ; 0202BBCC 1eff2fe1
	.word    0x0214C174          ; 0202BBD0


Gx3d_0202BBD4::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; arm at 0x0202BBD4, 0x250 bytes, class: gx3d
; calls: Gx3d_0202B928
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0202BBD4 f0402de9
	sub      sp, sp, #0x1c            ; 0202BBD8 1cd04de2
	add      ip, sp, #4               ; 0202BBDC 04c08de2
	mov      r5, r1                   ; 0202BBE0 0150a0e1
	mov      r4, r2                   ; 0202BBE4 0240a0e1
	mov      r7, r3                   ; 0202BBE8 0370a0e1
	mov      r6, r0                   ; 0202BBEC 0060a0e1
	ldr      r1, [sp, #0x30]          ; 0202BBF0 30109de5
	ldr      r2, [sp, #0x34]          ; 0202BBF4 34209de5
	ldr      r3, [sp, #0x38]          ; 0202BBF8 38309de5
	mov      r0, r7                   ; 0202BBFC 0700a0e1
	str      ip, [sp]                 ; 0202BC00 00c08de5
	bl       Gx3d_0202B928            ; 0202BC04 47ffffeb
	ldr      r2, [r7]                 ; 0202BC08 002097e5
	and      r1, r2, #0x300           ; 0202BC0C 031c02e2
	cmp      r1, #0x100               ; 0202BC10 010c51e3
	cmpne    r1, #0x300               ; 0202BC14 030c5113
	andne    r0, r2, #0x30000000      ; 0202BC18 03020212
	orrne    r1, r1, r0               ; 0202BC1C 00108111
	cmp      r1, #0x300               ; 0202BC20 030c51e3
	bne      .loc_0202BC98            ; 0202BC24 1b00001a
	ldr      r0, [pc, #0x1d8]         ; 0202BC28 d8019fe5
	; ptr 0x0211BF8C
	ldr      r3, [pc, #0x1d8]         ; 0202BC2C d8319fe5
	and      r2, r2, r0               ; 0202BC30 002002e0
	and      r0, r2, #0xc0000000      ; 0202BC34 030102e2
	and      r2, r2, #0xc000          ; 0202BC38 032902e2
	asr      ip, r2, #0xe             ; 0202BC3C 42c7a0e1
	lsr      lr, r0, #0x1e            ; 0202BC40 20efa0e1
	ldr      r1, [pc, #0x1c4]         ; 0202BC44 c4119fe5
	; ptr 0x0211BF74
	ldr      r2, [pc, #0x1c4]         ; 0202BC48 c4219fe5
	ldr      r0, [r1, #8]             ; 0202BC4C 080091e5
	lsl      lr, lr, #1               ; 0202BC50 8ee0a0e1
	cmp      r0, #0                   ; 0202BC54 000050e3
	ldrne    r0, [r1, #4]             ; 0202BC58 04009115
	add      r3, r3, ip, lsl #3       ; 0202BC5C 8c3183e0
	add      r2, r2, ip, lsl #3       ; 0202BC60 8c2182e0
	ldrh     ip, [lr, r3]             ; 0202BC64 b3c09ee1
	ldrh     r3, [lr, r2]             ; 0202BC68 b2309ee1
	addne    r4, r0, r4, lsl #12      ; 0202BC6C 04468010
	add      r2, r6, ip, asr #1       ; 0202BC70 cc2086e0
	add      r0, r5, r3, asr #1       ; 0202BC74 c30085e0
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x198]         ; 0202BC78 98119fe5
	lsl      r2, r2, #0xc             ; 0202BC7C 0226a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 0202BC80 002081e5
	lsl      r0, r0, #0xc             ; 0202BC84 0006a0e1
	lsleq    r4, r4, #0xc             ; 0202BC88 0446a001
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 0202BC8C 000081e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r4, [r1]                 ; 0202BC90 004081e5
	b        .loc_0202BCC8            ; 0202BC94 0b0000ea
.loc_0202BC98:
	ldr      r0, [pc, #0x170]         ; 0202BC98 70019fe5
	ldr      r1, [r0, #8]             ; 0202BC9C 081090e5
	cmp      r1, #0                   ; 0202BCA0 000051e3
	ldrne    r0, [r0, #4]             ; 0202BCA4 04009015
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x168]         ; 0202BCA8 68119fe5
	addne    r2, r0, r4, lsl #12      ; 0202BCAC 04268010
	lsl      r0, r6, #0xc             ; 0202BCB0 0606a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 0202BCB4 000081e5
	lsl      r0, r5, #0xc             ; 0202BCB8 0506a0e1
	lsleq    r2, r4, #0xc             ; 0202BCBC 0426a001
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 0202BCC0 000081e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 0202BCC4 002081e5
.loc_0202BCC8:
	ldr      r0, [sp, #0x14]          ; 0202BCC8 14009de5
	ldr      r2, [sp, #0x18]          ; 0202BCCC 18209de5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x144]         ; 0202BCD0 44119fe5
	lsl      r0, r0, #0xc             ; 0202BCD4 0006a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 0202BCD8 000081e5
	lsl      r0, r2, #0xc             ; 0202BCDC 0206a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 0202BCE0 000081e5
	mov      r0, #0x1000              ; 0202BCE4 010aa0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 0202BCE8 000081e5
	mov      r0, #1                   ; 0202BCEC 0100a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #0x94]          ; 0202BCF0 940081e5
	ldr      r0, [sp, #0x10]          ; 0202BCF4 10009de5
	ldr      r3, [sp, #4]             ; 0202BCF8 04309de5
	lsl      r0, r0, #8               ; 0202BCFC 0004a0e1
	asr      r2, r0, #0x10            ; 0202BD00 4028a0e1
	lsl      r0, r3, #8               ; 0202BD04 0304a0e1
	lsl      r2, r2, #0x10            ; 0202BD08 0228a0e1
	asr      r4, r0, #0x10            ; 0202BD0C 4048a0e1
	lsr      r3, r2, #0x10            ; 0202BD10 2238a0e1
	lsl      r2, r4, #0x10            ; 0202BD14 0428a0e1
	lsl      r3, r3, #0x10            ; 0202BD18 0338a0e1
	orr      r2, r3, r2, lsr #16      ; 0202BD1C 222883e1
	mov      r0, #0x10000             ; 0202BD20 0108a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1, #0x1c]          ; 0202BD24 1c2081e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #0x24]          ; 0202BD28 240081e5
	ldr      r2, [sp, #0x10]          ; 0202BD2C 10209de5
	ldr      r4, [sp, #0xc]           ; 0202BD30 0c409de5
	lsl      r2, r2, #8               ; 0202BD34 0224a0e1
	asr      r3, r2, #0x10            ; 0202BD38 4238a0e1
	lsl      r2, r4, #8               ; 0202BD3C 0424a0e1
	lsl      r3, r3, #0x10            ; 0202BD40 0338a0e1
	asr      r2, r2, #0x10            ; 0202BD44 4228a0e1
	lsr      r3, r3, #0x10            ; 0202BD48 2338a0e1
	lsl      r2, r2, #0x10            ; 0202BD4C 0228a0e1
	lsl      r3, r3, #0x10            ; 0202BD50 0338a0e1
	orr      r2, r3, r2, lsr #16      ; 0202BD54 222883e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1, #0x1c]          ; 0202BD58 1c2081e5
	add      r0, r0, #0x40            ; 0202BD5C 400080e2
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #0x24]          ; 0202BD60 240081e5
	ldr      r0, [sp, #8]             ; 0202BD64 08009de5
	ldr      r3, [sp, #0xc]           ; 0202BD68 0c309de5
	lsl      r0, r0, #8               ; 0202BD6C 0004a0e1
	asr      r2, r0, #0x10            ; 0202BD70 4028a0e1
	lsl      r0, r3, #8               ; 0202BD74 0304a0e1
	lsl      r2, r2, #0x10            ; 0202BD78 0228a0e1
	asr      r0, r0, #0x10            ; 0202BD7C 4008a0e1
	lsr      r2, r2, #0x10            ; 0202BD80 2228a0e1
	lsl      r0, r0, #0x10            ; 0202BD84 0008a0e1
	lsl      r2, r2, #0x10            ; 0202BD88 0228a0e1
	orr      r0, r2, r0, lsr #16      ; 0202BD8C 200882e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #0x1c]          ; 0202BD90 1c0081e5
	mov      r0, #0x40                ; 0202BD94 4000a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #0x24]          ; 0202BD98 240081e5
	ldr      r0, [sp, #8]             ; 0202BD9C 08009de5
	ldr      r3, [sp, #4]             ; 0202BDA0 04309de5
	lsl      r0, r0, #8               ; 0202BDA4 0004a0e1
	asr      r2, r0, #0x10            ; 0202BDA8 4028a0e1
	lsl      r0, r3, #8               ; 0202BDAC 0304a0e1
	lsl      r2, r2, #0x10            ; 0202BDB0 0228a0e1
	asr      r0, r0, #0x10            ; 0202BDB4 4008a0e1
	lsr      r2, r2, #0x10            ; 0202BDB8 2228a0e1
	lsl      r0, r0, #0x10            ; 0202BDBC 0008a0e1
	lsl      r2, r2, #0x10            ; 0202BDC0 0228a0e1
	orr      r0, r2, r0, lsr #16      ; 0202BDC4 200882e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #0x1c]          ; 0202BDC8 1c0081e5
	mov      r0, #0                   ; 0202BDCC 0000a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #0x24]          ; 0202BDD0 240081e5
	ldr      r2, [pc, #0x34]          ; 0202BDD4 34209fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #0x98]          ; 0202BDD8 980081e5
	ldr      r0, [r2, #8]             ; 0202BDDC 080092e5
	cmp      r0, #0                   ; 0202BDE0 000050e3
	addeq    sp, sp, #0x1c            ; 0202BDE4 1cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 0202BDE8 f080bd08
	; ptr 0x0214C174
	ldr      r0, [pc, #0x2c]          ; 0202BDEC 2c009fe5
	ldr      r1, [r2, #4]             ; 0202BDF0 041092e5
	ldr      r0, [r0]                 ; 0202BDF4 000090e5
	add      r0, r1, r0               ; 0202BDF8 000081e0
	str      r0, [r2, #4]             ; 0202BDFC 040082e5
	add      sp, sp, #0x1c            ; 0202BE00 1cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0202BE04 f080bde8
	.word    0xC000C000          ; 0202BE08
	.word    0x0211BF8C          ; 0202BE0C
	.word    0x02164188          ; 0202BE10
	.word    0x0211BF74          ; 0202BE14
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000470          ; 0202BE18
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x0400046C          ; 0202BE1C
	.word    0x0214C174          ; 0202BE20


Sub_0202BE24::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202BE24, 0x2C0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0202BE24 f0412de9
	sub      sp, sp, #0x10            ; 0202BE28 10d04de2
	ldr      r4, [r1]                 ; 0202BE2C 004091e5
	ldr      r3, [pc, #0x290]         ; 0202BE30 90329fe5
	and      r3, r4, r3               ; 0202BE34 033004e0
	lsr      r3, r3, #0x10            ; 0202BE38 2338a0e1
	lsl      r3, r3, #0x10            ; 0202BE3C 0338a0e1
	asr      r3, r3, #0x10            ; 0202BE40 4338a0e1
	cmp      r3, #0xff                ; 0202BE44 ff0053e3
	orrgt    r3, r3, #0xff00          ; 0202BE48 ff3c83c3
	lslgt    r3, r3, #0x10            ; 0202BE4C 0338a0c1
	asrgt    r3, r3, #0x10            ; 0202BE50 4338a0c1
	lsl      r3, r3, #0xc             ; 0202BE54 0336a0e1
	str      r3, [sp, #8]             ; 0202BE58 08308de5
	ldr      r3, [r1]                 ; 0202BE5C 003091e5
	and      r3, r3, #0xff            ; 0202BE60 ff3003e2
	cmp      r3, #0x7f                ; 0202BE64 7f0053e3
	orrgt    r3, r3, #0xff00          ; 0202BE68 ff3c83c3
	lslgt    r3, r3, #0x10            ; 0202BE6C 0338a0c1
	asrgt    r3, r3, #0x10            ; 0202BE70 4338a0c1
	lsl      r3, r3, #0xc             ; 0202BE74 0336a0e1
	str      r3, [sp, #0xc]           ; 0202BE78 0c308de5
	ldr      r5, [r1]                 ; 0202BE7C 005091e5
	and      r4, r5, #0x300           ; 0202BE80 034c05e2
	cmp      r4, #0x100               ; 0202BE84 010c54e3
	cmpne    r4, #0x300               ; 0202BE88 030c5413
	andne    r3, r5, #0x30000000      ; 0202BE8C 03320512
	orrne    r4, r4, r3               ; 0202BE90 03408411
	cmp      r4, #0x300               ; 0202BE94 030c54e3
	bne      .loc_0202BEE8            ; 0202BE98 1200001a
	ldr      r3, [pc, #0x228]         ; 0202BE9C 28329fe5
	; ptr 0x0211BF8C
	ldr      r4, [pc, #0x228]         ; 0202BEA0 28429fe5
	and      r3, r5, r3               ; 0202BEA4 033005e0
	and      r5, r3, #0xc0000000      ; 0202BEA8 035103e2
	and      r3, r3, #0xc000          ; 0202BEAC 033903e2
	lsr      r6, r5, #0x1e            ; 0202BEB0 256fa0e1
	asr      r5, r3, #0xe             ; 0202BEB4 4357a0e1
	; ptr 0x0211BF74
	ldr      r3, [pc, #0x214]         ; 0202BEB8 14329fe5
	lsl      r6, r6, #1               ; 0202BEBC 8660a0e1
	add      r4, r4, r5, lsl #3       ; 0202BEC0 854184e0
	add      r3, r3, r5, lsl #3       ; 0202BEC4 853183e0
	ldrh     r5, [r6, r4]             ; 0202BEC8 b45096e1
	ldr      r7, [sp, #8]             ; 0202BECC 08709de5
	ldrh     r3, [r6, r3]             ; 0202BED0 b33096e1
	ldr      r4, [sp, #0xc]           ; 0202BED4 0c409de5
	add      r5, r7, r5, lsl #11      ; 0202BED8 855587e0
	add      r3, r4, r3, lsl #11      ; 0202BEDC 833584e0
	str      r5, [sp, #8]             ; 0202BEE0 08508de5
	str      r3, [sp, #0xc]           ; 0202BEE4 0c308de5
.loc_0202BEE8:
	ldr      r6, [r0, #8]             ; 0202BEE8 086090e5
	ldr      r4, [sp, #0xc]           ; 0202BEEC 0c409de5
	add      r3, sp, #8               ; 0202BEF0 08308de2
	smull    r4, r7, r6, r4           ; 0202BEF4 9644c7e0
	cmp      r3, r3                   ; 0202BEF8 030053e1
	addeq    r3, sp, #0               ; 0202BEFC 00308d02
	adds     r8, r4, #0x1000          ; 0202BF00 018a94e2
	ldr      r5, [r0]                 ; 0202BF04 005090e5
	ldr      r4, [sp, #8]             ; 0202BF08 08409de5
	adc      r6, r7, #0               ; 0202BF0C 0060a7e2
	smlal    r8, r6, r5, r4           ; 0202BF10 9584e6e0
	lsr      r4, r8, #0xc             ; 0202BF14 2846a0e1
	orr      r4, r4, r6, lsl #20      ; 0202BF18 064a84e1
	str      r4, [r3]                 ; 0202BF1C 004083e5
	ldr      r6, [r0, #0xc]           ; 0202BF20 0c6090e5
	ldr      r4, [sp, #0xc]           ; 0202BF24 0c409de5
	ldr      r5, [r0, #4]             ; 0202BF28 045090e5
	smull    r4, r7, r6, r4           ; 0202BF2C 9644c7e0
	adds     r8, r4, #0x1000          ; 0202BF30 018a94e2
	ldr      r4, [sp, #8]             ; 0202BF34 08409de5
	adc      r6, r7, #0               ; 0202BF38 0060a7e2
	smlal    r8, r6, r5, r4           ; 0202BF3C 9584e6e0
	lsr      r5, r8, #0xc             ; 0202BF40 2856a0e1
	add      r4, sp, #0               ; 0202BF44 00408de2
	orr      r5, r5, r6, lsl #20      ; 0202BF48 065a85e1
	str      r5, [r3, #4]             ; 0202BF4C 045083e5
	cmp      r3, r4                   ; 0202BF50 040053e1
	bne      .loc_0202BF68            ; 0202BF54 0300001a
	ldr      r4, [sp]                 ; 0202BF58 00409de5
	ldr      r3, [sp, #4]             ; 0202BF5C 04309de5
	str      r4, [sp, #8]             ; 0202BF60 08408de5
	str      r3, [sp, #0xc]           ; 0202BF64 0c308de5
.loc_0202BF68:
	ldr      r3, [pc, #0x168]         ; 0202BF68 68319fe5
	ldr      r3, [r3]                 ; 0202BF6C 003093e5
	ldr      r3, [r3, #4]             ; 0202BF70 043093e5
	cmp      r3, #0                   ; 0202BF74 000053e3
	beq      .loc_0202BFB0            ; 0202BF78 0c00000a
	cmp      r3, #2                   ; 0202BF7C 020053e3
	moveq    r5, #0x300               ; 0202BF80 035ca003
	movne    r5, #0x100               ; 0202BF84 015ca013
	ldr      r4, [r1]                 ; 0202BF88 004091e5
	ldr      r3, [pc, #0x148]         ; 0202BF8C 48319fe5
	cmp      r5, #0x100               ; 0202BF90 010c55e3
	andeq    r3, r4, r3               ; 0202BF94 03300400
	orreq    r3, r3, r5               ; 0202BF98 05308301
	streq    r3, [r1]                 ; 0202BF9C 00308105
	beq      .loc_0202BFB0            ; 0202BFA0 0200000a
	and      r3, r4, r3               ; 0202BFA4 033004e0
	orr      r3, r3, r5               ; 0202BFA8 053083e1
	str      r3, [r1]                 ; 0202BFAC 003081e5
.loc_0202BFB0:
	ldr      r6, [r1]                 ; 0202BFB0 006091e5
	; ptr 0x0211BF8C
	ldr      r5, [pc, #0x114]         ; 0202BFB4 14519fe5
	and      r4, r6, #0x300           ; 0202BFB8 034c06e2
	cmp      r4, #0x100               ; 0202BFBC 010c54e3
	cmpne    r4, #0x300               ; 0202BFC0 030c5413
	andne    r3, r6, #0x30000000      ; 0202BFC4 03320612
	orrne    r4, r4, r3               ; 0202BFC8 03408411
	ldr      r3, [pc, #0xf8]          ; 0202BFCC f8309fe5
	; ptr 0x0211BF74
	ldr      r8, [pc, #0xfc]          ; 0202BFD0 fc809fe5
	and      r3, r6, r3               ; 0202BFD4 033006e0
	and      r6, r3, #0xc0000000      ; 0202BFD8 036103e2
	and      r3, r3, #0xc000          ; 0202BFDC 033903e2
	asr      lr, r3, #0xe             ; 0202BFE0 43e7a0e1
	lsr      r6, r6, #0x1e            ; 0202BFE4 266fa0e1
	lsl      r3, r6, #1               ; 0202BFE8 8630a0e1
	add      r5, r5, lr, lsl #3       ; 0202BFEC 8e5185e0
	ldrh     r5, [r3, r5]             ; 0202BFF0 b55093e1
	add      lr, r8, lr, lsl #3       ; 0202BFF4 8ee188e0
	ldrh     r3, [r3, lr]             ; 0202BFF8 be3093e1
	asr      ip, r5, #1               ; 0202BFFC c5c0a0e1
	lsl      r5, ip, #0xc             ; 0202C000 0c56a0e1
	ldr      r6, [r0]                 ; 0202C004 006090e5
	rsb      r7, r5, #0               ; 0202C008 007065e2
	mla      r7, r6, ip, r7           ; 0202C00C 967c27e0
	ldr      r6, [r0, #8]             ; 0202C010 086090e5
	asr      r3, r3, #1               ; 0202C014 c330a0e1
	mla      r7, r6, r3, r7           ; 0202C018 967327e0
	ldr      lr, [sp, #8]             ; 0202C01C 08e09de5
	cmp      r4, #0x300               ; 0202C020 030c54e3
	add      r6, lr, r7               ; 0202C024 07608ee0
	str      r6, [sp, #8]             ; 0202C028 08608de5
	lsl      lr, r3, #0xc             ; 0202C02C 03e6a0e1
	ldr      r6, [r0, #4]             ; 0202C030 046090e5
	rsb      r7, lr, #0               ; 0202C034 00706ee2
	mla      r7, r6, ip, r7           ; 0202C038 967c27e0
	ldr      r0, [r0, #0xc]           ; 0202C03C 0c0090e5
	ldr      r6, [sp, #0xc]           ; 0202C040 0c609de5
	mla      r3, r0, r3, r7           ; 0202C044 907323e0
	add      r0, r6, r3               ; 0202C048 030086e0
	str      r0, [sp, #0xc]           ; 0202C04C 0c008de5
	moveq    r0, #1                   ; 0202C050 0100a003
	movne    r0, #0                   ; 0202C054 0000a013
	cmp      r0, #0                   ; 0202C058 000050e3
	beq      .loc_0202C078            ; 0202C05C 0500000a
	ldr      r3, [sp, #8]             ; 0202C060 08309de5
	ldr      r0, [sp, #0xc]           ; 0202C064 0c009de5
	sub      r3, r3, r5               ; 0202C068 053043e0
	sub      r0, r0, lr               ; 0202C06C 0e0040e0
	str      r3, [sp, #8]             ; 0202C070 08308de5
	str      r0, [sp, #0xc]           ; 0202C074 0c008de5
.loc_0202C078:
	ldr      r4, [sp, #8]             ; 0202C078 08409de5
	ldr      r0, [r2]                 ; 0202C07C 000092e5
	ldr      r3, [sp, #0xc]           ; 0202C080 0c309de5
	add      r4, r4, r0               ; 0202C084 004084e0
	str      r4, [sp, #8]             ; 0202C088 08408de5
	ldr      r0, [r2, #4]             ; 0202C08C 040092e5
	asr      r4, r4, #0xc             ; 0202C090 4446a0e1
	add      r0, r3, r0               ; 0202C094 000083e0
	str      r0, [sp, #0xc]           ; 0202C098 0c008de5
	asr      r2, r0, #0xc             ; 0202C09C 4026a0e1
	ldr      r3, [r1]                 ; 0202C0A0 003091e5
	ldr      r0, [pc, #0x34]          ; 0202C0A4 34009fe5
	and      r2, r2, #0xff            ; 0202C0A8 ff2002e2
	and      r0, r3, r0               ; 0202C0AC 000003e0
	lsl      r3, r4, #0x17            ; 0202C0B0 843ba0e1
	orr      r0, r0, r2               ; 0202C0B4 020080e1
	orr      r0, r0, r3, lsr #7       ; 0202C0B8 a30380e1
	str      r0, [r1]                 ; 0202C0BC 000081e5
	add      sp, sp, #0x10            ; 0202C0C0 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0202C0C4 f081bde8
	.word    0x01FF0000          ; 0202C0C8
	.word    0xC000C000          ; 0202C0CC
	.word    0x0211BF8C          ; 0202C0D0
	.word    0x0211BF74          ; 0202C0D4
	.word    0x021641A4          ; 0202C0D8
	.word    0xC1FFFCFF          ; 0202C0DC
	.word    0xFE00FF00          ; 0202C0E0


Sub_0202C0E4::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202C0E4, 0x41C bytes
; calls: Sub_0202BE24, Sub_0202C8EC, Sub_0202C900
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0202C0E4 f84f2de9
	sub      sp, sp, #0x40            ; 0202C0E8 40d04de2
	ldr      r2, [pc, #0x3f0]         ; 0202C0EC f0239fe5
	mov      r6, r0                   ; 0202C0F0 0060a0e1
	ldr      r4, [r2]                 ; 0202C0F4 004092e5
	ldr      r0, [pc, #0x3e4]         ; 0202C0F8 e4039fe5
	ldr      r5, [r4, #0x2c]          ; 0202C0FC 2c5094e5
	mov      fp, r1                   ; 0202C100 01b0a0e1
	cmp      r5, #0                   ; 0202C104 000055e3
	; ptr 0x0211C048
	ldreq    r5, [pc, #0x3d8]         ; 0202C108 d8539f05
	ldr      r2, [r0]                 ; 0202C10C 002090e5
	ldr      r3, [r5, #0x10]          ; 0202C110 103095e5
	str      r3, [sp, #0x18]          ; 0202C114 18308de5
	ldr      r1, [r5, #0x14]          ; 0202C118 141095e5
	str      r1, [sp, #0x1c]          ; 0202C11C 1c108de5
	ldr      r0, [r6]                 ; 0202C120 000096e5
	sub      r0, r3, r0               ; 0202C124 000043e0
	str      r0, [sp, #0x18]          ; 0202C128 18008de5
	ldr      r0, [r6, #4]             ; 0202C12C 040096e5
	sub      r0, r1, r0               ; 0202C130 000041e0
	str      r0, [sp, #0x1c]          ; 0202C134 1c008de5
	ldr      r1, [r2, #0x24]          ; 0202C138 241092e5
	ldr      r0, [r2, #0x10]          ; 0202C13C 100092e5
	cmp      r1, #0                   ; 0202C140 000051e3
	str      r0, [sp, #0xc]           ; 0202C144 0c008de5
	bne      .loc_0202C160            ; 0202C148 0400001a
	ldr      r0, [r2, #0x28]          ; 0202C14C 280092e5
	cmp      r0, #0                   ; 0202C150 000050e3
	movne    r0, #1                   ; 0202C154 0100a013
	strne    r0, [sp]                 ; 0202C158 00008d15
	bne      .loc_0202C168            ; 0202C15C 0100001a
.loc_0202C160:
	mov      r0, #0                   ; 0202C160 0000a0e3
	str      r0, [sp]                 ; 0202C164 00008de5
.loc_0202C168:
	ldrh     r0, [fp]                 ; 0202C168 b000dbe1
	mov      r8, #0                   ; 0202C16C 0080a0e3
	cmp      r0, #0                   ; 0202C170 000050e3
	addls    sp, sp, #0x40            ; 0202C174 40d08d92
	popls    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202C178 f88fbd98
	mov      r0, #0x400               ; 0202C17C 010ba0e3
	str      r0, [sp, #0x10]          ; 0202C180 10008de5
	ldr      r0, [pc, #0x360]         ; 0202C184 60039fe5
	ldr      r7, [pc, #0x354]         ; 0202C188 54739fe5
	add      r0, r0, #1               ; 0202C18C 010080e2
	str      r0, [sp, #0x14]          ; 0202C190 14008de5
	ldr      r0, [sp, #0x10]          ; 0202C194 10009de5
	rsb      r0, r0, #0               ; 0202C198 000060e2
	str      r0, [sp, #0x10]          ; 0202C19C 10008de5
.loc_0202C1A0:
	mov      r0, #6                   ; 0202C1A0 0600a0e3
	mul      r1, r8, r0               ; 0202C1A4 980001e0
	ldr      r2, [r7]                 ; 0202C1A8 002097e5
	mov      r0, #1                   ; 0202C1AC 0100a0e3
	str      r0, [r2, #0x30]          ; 0202C1B0 300082e5
	ldr      r0, [fp, #4]             ; 0202C1B4 04009be5
	add      r2, r0, r1               ; 0202C1B8 012080e0
	ldrh     r0, [r0, r1]             ; 0202C1BC b10090e1
	strh     r0, [r4, #0x38]          ; 0202C1C0 b803c4e1
	ldrh     r0, [r2, #2]             ; 0202C1C4 b200d2e1
	strh     r0, [r4, #0x3a]          ; 0202C1C8 ba03c4e1
	ldrh     r0, [r2, #4]             ; 0202C1CC b400d2e1
	strh     r0, [r4, #0x3c]          ; 0202C1D0 bc03c4e1
	ldr      r3, [r6, #0x20]          ; 0202C1D4 203096e5
	cmp      r3, #0                   ; 0202C1D8 000053e3
	beq      .loc_0202C1F0            ; 0202C1DC 0300000a
	ldr      r0, [r7]                 ; 0202C1E0 000097e5
	mov      r1, fp                   ; 0202C1E4 0b10a0e1
	mov      r2, r8                   ; 0202C1E8 0820a0e1
	blx      r3                       ; 0202C1EC 33ff2fe1
.loc_0202C1F0:
	ldr      r0, [r7]                 ; 0202C1F0 000097e5
	ldr      r0, [r0, #0x30]          ; 0202C1F4 300090e5
	cmp      r0, #0                   ; 0202C1F8 000050e3
	beq      .loc_0202C4C4            ; 0202C1FC b000000a
	ldr      r0, [sp]                 ; 0202C200 00009de5
	ldr      r1, [r4, #0x3c]          ; 0202C204 3c1094e5
	cmp      r0, #0                   ; 0202C208 000050e3
	ldr      r0, [sp, #0x10]          ; 0202C20C 10009de5
	and      r2, r1, r0               ; 0202C210 002001e0
	ldr      r0, [sp, #0xc]           ; 0202C214 0c009de5
	lsl      r1, r1, #0x16            ; 0202C218 011ba0e1
	add      r1, r0, r1, lsr #22      ; 0202C21C 211b80e0
	ldr      r0, [sp, #0x10]          ; 0202C220 10009de5
	and      r0, r1, r0, lsr #22      ; 0202C224 200b01e0
	orr      r0, r2, r0               ; 0202C228 000082e1
	str      r0, [r4, #0x3c]          ; 0202C22C 3c0084e5
	beq      .loc_0202C334            ; 0202C230 3f00000a
	ldr      r0, [r4, #0x38]          ; 0202C234 380094e5
	ldr      lr, [r7]                 ; 0202C238 00e097e5
	lsl      r1, r0, #2               ; 0202C23C 0011a0e1
	lsl      r0, r0, #3               ; 0202C240 8001a0e1
	lsr      r1, r1, #0x1f            ; 0202C244 a11fa0e1
	lsr      r0, r0, #0x1f            ; 0202C248 a00fa0e1
	orr      sl, r0, r1, lsl #1       ; 0202C24C 81a080e1
	ldr      sb, [lr, #0x28]          ; 0202C250 28909ee5
	ldr      r1, [r6, #0x14]          ; 0202C254 141096e5
	add      r0, sb, sl, lsl #2       ; 0202C258 0a0189e0
	add      r0, r0, r1, lsl #1       ; 0202C25C 810080e0
	ldrh     r1, [r0, #0xe]           ; 0202C260 be10d0e1
	ldr      r0, [sp, #0x14]          ; 0202C264 14009de5
	str      r1, [sp, #8]             ; 0202C268 08108de5
	cmp      r1, r0                   ; 0202C26C 000051e1
	bne      .loc_0202C300            ; 0202C270 2200001a
	cmp      sl, #0                   ; 0202C274 00005ae3
	bne      .loc_0202C290            ; 0202C278 0400001a
	ldr      r1, [lr, #0x20]          ; 0202C27C 20109ee5
	mov      r0, sb                   ; 0202C280 0900a0e1
	blx      r1                       ; 0202C284 31ff2fe1
	str      r0, [sp, #8]             ; 0202C288 08008de5
	b        .loc_0202C2EC            ; 0202C28C 160000ea
.loc_0202C290:
	add      ip, sp, #0x20            ; 0202C290 20c08de2
	ldm      sb, {r0, r1, r2, r3}     ; 0202C294 0f0099e8
	stm      ip, {r0, r1, r2, r3}     ; 0202C298 0f008ce8
	tst      sl, #1                   ; 0202C29C 01001ae3
	beq      .loc_0202C2BC            ; 0202C2A0 0500000a
	ldr      r1, [sp, #0x20]          ; 0202C2A4 20109de5
	ldr      r0, [sp, #0x24]          ; 0202C2A8 24009de5
	rsb      r1, r1, #0               ; 0202C2AC 001061e2
	str      r1, [sp, #0x20]          ; 0202C2B0 20108de5
	rsb      r0, r0, #0               ; 0202C2B4 000060e2
	str      r0, [sp, #0x24]          ; 0202C2B8 24008de5
.loc_0202C2BC:
	tst      sl, #2                   ; 0202C2BC 02001ae3
	beq      .loc_0202C2DC            ; 0202C2C0 0500000a
	ldr      r1, [sp, #0x28]          ; 0202C2C4 28109de5
	ldr      r0, [sp, #0x2c]          ; 0202C2C8 2c009de5
	rsb      r1, r1, #0               ; 0202C2CC 001061e2
	str      r1, [sp, #0x28]          ; 0202C2D0 28108de5
	rsb      r0, r0, #0               ; 0202C2D4 000060e2
	str      r0, [sp, #0x2c]          ; 0202C2D8 2c008de5
.loc_0202C2DC:
	ldr      r1, [lr, #0x20]          ; 0202C2DC 20109ee5
	add      r0, sp, #0x20            ; 0202C2E0 20008de2
	blx      r1                       ; 0202C2E4 31ff2fe1
	str      r0, [sp, #8]             ; 0202C2E8 08008de5
.loc_0202C2EC:
	ldr      r1, [r6, #0x14]          ; 0202C2EC 141096e5
	add      r0, sb, sl, lsl #2       ; 0202C2F0 0a0189e0
	add      r1, r0, r1, lsl #1       ; 0202C2F4 811080e0
	ldr      r0, [sp, #8]             ; 0202C2F8 08009de5
	strh     r0, [r1, #0xe]           ; 0202C2FC be00c1e1
.loc_0202C300:
	ldr      r1, [r5]                 ; 0202C300 001095e5
	add      r0, sp, #0x30            ; 0202C304 30008de2
	str      r1, [sp, #0x30]          ; 0202C308 30108de5
	ldr      r2, [r5, #4]             ; 0202C30C 042095e5
	add      r1, r4, #0x38            ; 0202C310 381084e2
	str      r2, [sp, #0x34]          ; 0202C314 34208de5
	ldr      r3, [r5, #8]             ; 0202C318 083095e5
	add      r2, sp, #0x18            ; 0202C31C 18208de2
	str      r3, [sp, #0x38]          ; 0202C320 38308de5
	ldr      r3, [r5, #0xc]           ; 0202C324 0c3095e5
	str      r3, [sp, #0x3c]          ; 0202C328 3c308de5
	bl       Sub_0202BE24             ; 0202C32C bcfeffeb
	b        .loc_0202C484            ; 0202C330 530000ea
.loc_0202C334:
	ldr      r0, [pc, #0x1b0]         ; 0202C334 b0019fe5
	str      r0, [sp, #8]             ; 0202C338 08008de5
	ldr      r0, [r7]                 ; 0202C33C 000097e5
	ldr      r1, [r0, #0x24]          ; 0202C340 241090e5
	cmp      r1, #0                   ; 0202C344 000051e3
	beq      .loc_0202C43C            ; 0202C348 3b00000a
	ldr      r2, [r4, #0x38]          ; 0202C34C 382094e5
	ldr      r1, [pc, #0x198]         ; 0202C350 98119fe5
	lsl      sl, r2, #3               ; 0202C354 82a1a0e1
	and      sb, r2, r1               ; 0202C358 019002e0
	bl       Sub_0202C8EC             ; 0202C35C 620100eb
	eor      r0, r0, sl, lsr #31      ; 0202C360 aa0f20e0
	ldr      r1, [r4, #0x38]          ; 0202C364 381094e5
	str      r0, [sp, #4]             ; 0202C368 04008de5
	ldr      r0, [r7]                 ; 0202C36C 000097e5
	lsl      sl, r1, #2               ; 0202C370 01a1a0e1
	bl       Sub_0202C900             ; 0202C374 610100eb
	eor      r2, r0, sl, lsr #31      ; 0202C378 aa2f20e0
	ldr      r0, [r4, #0x38]          ; 0202C37C 380094e5
	bic      r1, r0, #0x10000000      ; 0202C380 0112c0e3
	ldr      r0, [sp, #4]             ; 0202C384 04009de5
	orr      r0, r1, r0, lsl #28      ; 0202C388 000e81e1
	bic      r0, r0, #0x20000000      ; 0202C38C 0202c0e3
	orr      r0, r0, r2, lsl #29      ; 0202C390 820e80e1
	str      r0, [r4, #0x38]          ; 0202C394 380084e5
	ldr      r0, [r7]                 ; 0202C398 000097e5
	bl       Sub_0202C8EC             ; 0202C39C 520100eb
	cmp      r0, #0                   ; 0202C3A0 000050e3
	beq      .loc_0202C3EC            ; 0202C3A4 1000000a
	and      r1, sb, #0xc000          ; 0202C3A8 031909e2
	asr      r2, r1, #0xe             ; 0202C3AC 4127a0e1
	; ptr 0x0211BF8C
	ldr      r1, [pc, #0x13c]         ; 0202C3B0 3c119fe5
	and      r3, sb, #0xc0000000      ; 0202C3B4 033109e2
	lsr      r3, r3, #0x1e            ; 0202C3B8 233fa0e1
	add      r2, r1, r2, lsl #3       ; 0202C3BC 822181e0
	lsl      r3, r3, #1               ; 0202C3C0 8330a0e1
	ldr      r0, [r4, #0x38]          ; 0202C3C4 380094e5
	ldr      r1, [pc, #0x128]         ; 0202C3C8 28119fe5
	ldrh     r2, [r3, r2]             ; 0202C3CC b22093e1
	and      r1, r0, r1               ; 0202C3D0 011000e0
	lsl      r0, r0, #7               ; 0202C3D4 8003a0e1
	add      r0, r2, r0, lsr #23      ; 0202C3D8 a00b82e0
	rsb      r0, r0, #0               ; 0202C3DC 000060e2
	lsl      r0, r0, #0x17            ; 0202C3E0 800ba0e1
	orr      r0, r1, r0, lsr #7       ; 0202C3E4 a00381e1
	str      r0, [r4, #0x38]          ; 0202C3E8 380084e5
.loc_0202C3EC:
	ldr      r0, [r7]                 ; 0202C3EC 000097e5
	bl       Sub_0202C900             ; 0202C3F0 420100eb
	cmp      r0, #0                   ; 0202C3F4 000050e3
	beq      .loc_0202C43C            ; 0202C3F8 0f00000a
	and      r1, sb, #0xc000          ; 0202C3FC 031909e2
	asr      r3, r1, #0xe             ; 0202C400 4137a0e1
	and      r1, sb, #0xc0000000      ; 0202C404 031109e2
	lsr      r1, r1, #0x1e            ; 0202C408 211fa0e1
	lsl      r2, r1, #1               ; 0202C40C 8120a0e1
	; ptr 0x0211BF74
	ldr      r1, [pc, #0xe4]          ; 0202C410 e4109fe5
	ldr      r0, [r4, #0x38]          ; 0202C414 380094e5
	add      r1, r1, r3, lsl #3       ; 0202C418 831181e0
	ldrh     r1, [r2, r1]             ; 0202C41C b11092e1
	bic      r2, r0, #0xff            ; 0202C420 ff20c0e3
	lsl      r0, r0, #0x18            ; 0202C424 000ca0e1
	add      r0, r1, r0, lsr #24      ; 0202C428 200c81e0
	rsb      r0, r0, #0               ; 0202C42C 000060e2
	and      r0, r0, #0xff            ; 0202C430 ff0000e2
	orr      r0, r2, r0               ; 0202C434 000082e1
	str      r0, [r4, #0x38]          ; 0202C438 380084e5
.loc_0202C43C:
	ldr      r2, [r4, #0x38]          ; 0202C43C 382094e5
	ldr      r0, [pc, #0xb0]          ; 0202C440 b0009fe5
	ldr      r1, [sp, #0x18]          ; 0202C444 18109de5
	and      r3, r2, r0               ; 0202C448 003002e0
	lsl      r2, r2, #7               ; 0202C44C 8223a0e1
	asr      r0, r1, #0xc             ; 0202C450 4106a0e1
	add      r0, r0, r2, lsr #23      ; 0202C454 a20b80e0
	lsl      r0, r0, #0x17            ; 0202C458 800ba0e1
	orr      r0, r3, r0, lsr #7       ; 0202C45C a00383e1
	str      r0, [r4, #0x38]          ; 0202C460 380084e5
	bic      r2, r0, #0xff            ; 0202C464 ff20c0e3
	lsl      r1, r0, #0x18            ; 0202C468 001ca0e1
	ldr      r0, [sp, #0x1c]          ; 0202C46C 1c009de5
	asr      r0, r0, #0xc             ; 0202C470 4006a0e1
	add      r0, r0, r1, lsr #24      ; 0202C474 210c80e0
	and      r0, r0, #0xff            ; 0202C478 ff0000e2
	orr      r0, r2, r0               ; 0202C47C 000082e1
	str      r0, [r4, #0x38]          ; 0202C480 380084e5
.loc_0202C484:
	ldr      r3, [r7]                 ; 0202C484 003097e5
	ldr      r1, [sp, #8]             ; 0202C488 08109de5
	ldr      r3, [r3, #0x1c]          ; 0202C48C 1c3093e5
	add      r0, r4, #0x38            ; 0202C490 380084e2
	mov      r2, #0                   ; 0202C494 0020a0e3
	blx      r3                       ; 0202C498 33ff2fe1
	cmp      r0, #1                   ; 0202C49C 010050e3
	addne    sp, sp, #0x40            ; 0202C4A0 40d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202C4A4 f88fbd18
	ldr      r3, [r6, #0x24]          ; 0202C4A8 243096e5
	cmp      r3, #0                   ; 0202C4AC 000053e3
	beq      .loc_0202C4C4            ; 0202C4B0 0300000a
	ldr      r0, [r7]                 ; 0202C4B4 000097e5
	mov      r1, fp                   ; 0202C4B8 0b10a0e1
	mov      r2, r8                   ; 0202C4BC 0820a0e1
	blx      r3                       ; 0202C4C0 33ff2fe1
.loc_0202C4C4:
	add      r0, r8, #1               ; 0202C4C4 010088e2
	lsl      r0, r0, #0x10            ; 0202C4C8 0008a0e1
	lsr      r8, r0, #0x10            ; 0202C4CC 2088a0e1
	ldrh     r1, [fp]                 ; 0202C4D0 b010dbe1
	cmp      r1, r0, lsr #16          ; 0202C4D4 200851e1
	bhi      .loc_0202C1A0            ; 0202C4D8 30ffff8a
	add      sp, sp, #0x40            ; 0202C4DC 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202C4E0 f88fbde8
	.word    0x021641A4          ; 0202C4E4
	.word    0x0211C048          ; 0202C4E8
	.word    0x0000FFFE          ; 0202C4EC
	.word    0xC000C000          ; 0202C4F0
	.word    0x0211BF8C          ; 0202C4F4
	.word    0xFE00FFFF          ; 0202C4F8
	.word    0x0211BF74          ; 0202C4FC


Gx3d_0202C500::
; General logic (not yet identified)
; arm at 0x0202C500, 0x23C bytes, class: gx3d
; calls: Gx3d_02001C54, Sub_0202C8EC, Sub_0202C900, Gx3d_0202BBD4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0202C500 f8412de9
	sub      sp, sp, #0xc             ; 0202C504 0cd04de2
	ldr      r1, [pc, #0x21c]         ; 0202C508 1c129fe5
	mov      r7, r0                   ; 0202C50C 0070a0e1
	ldr      r0, [r1]                 ; 0202C510 000091e5
	add      r0, r0, #0x40            ; 0202C514 400080e2
	bl       Gx3d_02001C54            ; 0202C518 cd55ffeb
	ldr      r0, [pc, #0x208]         ; 0202C51C 08029fe5
	ldr      r0, [r0]                 ; 0202C520 000090e5
	ldr      r1, [r0, #0x24]          ; 0202C524 241090e5
	cmp      r1, #0                   ; 0202C528 000051e3
	beq      .loc_0202C6BC            ; 0202C52C 6200000a
	ldr      r2, [r7]                 ; 0202C530 002097e5
	ldr      r1, [pc, #0x1f4]         ; 0202C534 f4119fe5
	and      r4, r2, r1               ; 0202C538 014002e0
	bl       Sub_0202C8EC             ; 0202C53C ea0000eb
	cmp      r0, #0                   ; 0202C540 000050e3
	ldr      r0, [r7]                 ; 0202C544 000097e5
	lsl      r0, r0, #7               ; 0202C548 8003a0e1
	beq      .loc_0202C590            ; 0202C54C 0f00000a
	lsr      r5, r0, #0x17            ; 0202C550 a05ba0e1
	cmp      r5, #0xff                ; 0202C554 ff0055e3
	orrgt    r0, r5, #0xff00          ; 0202C558 ff0c85c3
	lslgt    r0, r0, #0x10            ; 0202C55C 0008a0c1
	asrgt    r5, r0, #0x10            ; 0202C560 4058a0c1
	and      r1, r4, #0xc000          ; 0202C564 031904e2
	and      r0, r4, #0xc0000000      ; 0202C568 030104e2
	; ptr 0x0211BF8C
	ldr      r2, [pc, #0x1c0]         ; 0202C56C c0219fe5
	lsr      r0, r0, #0x1e            ; 0202C570 200fa0e1
	asr      r3, r1, #0xe             ; 0202C574 4137a0e1
	lsl      r1, r0, #1               ; 0202C578 8010a0e1
	add      r0, r2, r3, lsl #3       ; 0202C57C 830182e0
	ldrh     r0, [r1, r0]             ; 0202C580 b00091e1
	add      r0, r5, r0               ; 0202C584 000085e0
	rsb      r0, r0, #0               ; 0202C588 000060e2
	b        .loc_0202C5A4            ; 0202C58C 040000ea
.loc_0202C590:
	lsr      r0, r0, #0x17            ; 0202C590 a00ba0e1
	cmp      r0, #0xff                ; 0202C594 ff0050e3
	orrgt    r0, r0, #0xff00          ; 0202C598 ff0c80c3
	lslgt    r0, r0, #0x10            ; 0202C59C 0008a0c1
	asrgt    r0, r0, #0x10            ; 0202C5A0 4008a0c1
.loc_0202C5A4:
	lsl      r0, r0, #0x10            ; 0202C5A4 0008a0e1
	lsr      r1, r0, #0x10            ; 0202C5A8 2018a0e1
	ldr      r0, [pc, #0x178]         ; 0202C5AC 78019fe5
	lsl      r1, r1, #0x10            ; 0202C5B0 0118a0e1
	ldr      r0, [r0]                 ; 0202C5B4 000090e5
	asr      r5, r1, #0x10            ; 0202C5B8 4158a0e1
	bl       Sub_0202C900             ; 0202C5BC cf0000eb
	cmp      r0, #0                   ; 0202C5C0 000050e3
	ldr      r0, [r7]                 ; 0202C5C4 000097e5
	lsl      r0, r0, #0x18            ; 0202C5C8 000ca0e1
	beq      .loc_0202C610            ; 0202C5CC 0f00000a
	lsr      r6, r0, #0x18            ; 0202C5D0 206ca0e1
	cmp      r6, #0x7f                ; 0202C5D4 7f0056e3
	orrgt    r0, r6, #0xff00          ; 0202C5D8 ff0c86c3
	lslgt    r0, r0, #0x10            ; 0202C5DC 0008a0c1
	asrgt    r6, r0, #0x10            ; 0202C5E0 4068a0c1
	and      r1, r4, #0xc000          ; 0202C5E4 031904e2
	and      r0, r4, #0xc0000000      ; 0202C5E8 030104e2
	; ptr 0x0211BF74
	ldr      r2, [pc, #0x144]         ; 0202C5EC 44219fe5
	lsr      r0, r0, #0x1e            ; 0202C5F0 200fa0e1
	asr      r3, r1, #0xe             ; 0202C5F4 4137a0e1
	lsl      r1, r0, #1               ; 0202C5F8 8010a0e1
	add      r0, r2, r3, lsl #3       ; 0202C5FC 830182e0
	ldrh     r0, [r1, r0]             ; 0202C600 b00091e1
	add      r0, r6, r0               ; 0202C604 000086e0
	rsb      r0, r0, #0               ; 0202C608 000060e2
	b        .loc_0202C624            ; 0202C60C 040000ea
.loc_0202C610:
	lsr      r0, r0, #0x18            ; 0202C610 200ca0e1
	cmp      r0, #0x7f                ; 0202C614 7f0050e3
	orrgt    r0, r0, #0xff00          ; 0202C618 ff0c80c3
	lslgt    r0, r0, #0x10            ; 0202C61C 0008a0c1
	asrgt    r0, r0, #0x10            ; 0202C620 4008a0c1
.loc_0202C624:
	lsl      r0, r0, #0x10            ; 0202C624 0008a0e1
	lsr      r4, r0, #0x10            ; 0202C628 2048a0e1
	ldr      r0, [pc, #0xf8]          ; 0202C62C f8009fe5
	ldr      r1, [r7]                 ; 0202C630 001097e5
	ldr      r0, [r0]                 ; 0202C634 000090e5
	lsl      r6, r1, #3               ; 0202C638 8161a0e1
	bl       Sub_0202C8EC             ; 0202C63C aa0000eb
	ldr      r2, [r7]                 ; 0202C640 002097e5
	ldr      r1, [pc, #0xe0]          ; 0202C644 e0109fe5
	eor      r6, r0, r6, lsr #31      ; 0202C648 a66f20e0
	ldr      r0, [r1]                 ; 0202C64C 000091e5
	lsl      r8, r2, #2               ; 0202C650 0281a0e1
	bl       Sub_0202C900             ; 0202C654 a90000eb
	ldr      r1, [r7]                 ; 0202C658 001097e5
	eor      r3, r0, r8, lsr #31      ; 0202C65C a83f20e0
	bic      r2, r1, #0x10000000      ; 0202C660 0122c1e3
	orr      r2, r2, r6, lsl #28      ; 0202C664 062e82e1
	bic      r2, r2, #0x20000000      ; 0202C668 0222c2e3
	lsl      r1, r4, #0x10            ; 0202C66C 0418a0e1
	orr      r3, r2, r3, lsl #29      ; 0202C670 833e82e1
	str      r2, [r7]                 ; 0202C674 002087e5
	str      r3, [r7]                 ; 0202C678 003087e5
	ldr      r2, [pc, #0xa8]          ; 0202C67C a8209fe5
	mov      r0, r5                   ; 0202C680 0500a0e1
	ldr      r5, [r2]                 ; 0202C684 005092e5
	asr      r1, r1, #0x10            ; 0202C688 4118a0e1
	ldr      r4, [r5, #8]             ; 0202C68C 084095e5
	mov      r3, r7                   ; 0202C690 0730a0e1
	add      r4, r4, #0xc             ; 0202C694 0c4084e2
	str      r4, [sp]                 ; 0202C698 00408de5
	ldr      r4, [r5, #0x14]          ; 0202C69C 144095e5
	mvn      r2, #0                   ; 0202C6A0 0020e0e3
	str      r4, [sp, #4]             ; 0202C6A4 04408de5
	ldr      r4, [r5, #0x18]          ; 0202C6A8 184095e5
	str      r4, [sp, #8]             ; 0202C6AC 08408de5
	bl       Gx3d_0202BBD4            ; 0202C6B0 47fdffeb
	add      sp, sp, #0xc             ; 0202C6B4 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0202C6B8 f881bde8
.loc_0202C6BC:
	ldr      r2, [pc, #0x68]          ; 0202C6BC 68209fe5
	ldr      r0, [r7]                 ; 0202C6C0 000097e5
	ldr      r5, [r2]                 ; 0202C6C4 005092e5
	lsl      r0, r0, #7               ; 0202C6C8 8003a0e1
	ldr      r1, [r7]                 ; 0202C6CC 001097e5
	ldr      r4, [r5, #8]             ; 0202C6D0 084095e5
	lsr      r0, r0, #0x17            ; 0202C6D4 a00ba0e1
	cmp      r0, #0xff                ; 0202C6D8 ff0050e3
	orrgt    r0, r0, #0xff00          ; 0202C6DC ff0c80c3
	lsl      r1, r1, #0x18            ; 0202C6E0 011ca0e1
	add      r4, r4, #0xc             ; 0202C6E4 0c4084e2
	lslgt    r0, r0, #0x10            ; 0202C6E8 0008a0c1
	str      r4, [sp]                 ; 0202C6EC 00408de5
	ldr      r4, [r5, #0x14]          ; 0202C6F0 144095e5
	lsr      r1, r1, #0x18            ; 0202C6F4 211ca0e1
	asrgt    r0, r0, #0x10            ; 0202C6F8 4008a0c1
	cmp      r1, #0x7f                ; 0202C6FC 7f0051e3
	orrgt    r1, r1, #0xff00          ; 0202C700 ff1c81c3
	lslgt    r1, r1, #0x10            ; 0202C704 0118a0c1
	str      r4, [sp, #4]             ; 0202C708 04408de5
	ldr      r4, [r5, #0x18]          ; 0202C70C 184095e5
	asrgt    r1, r1, #0x10            ; 0202C710 4118a0c1
	mov      r3, r7                   ; 0202C714 0730a0e1
	mvn      r2, #0                   ; 0202C718 0020e0e3
	str      r4, [sp, #8]             ; 0202C71C 08408de5
	bl       Gx3d_0202BBD4            ; 0202C720 2bfdffeb
	add      sp, sp, #0xc             ; 0202C724 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0202C728 f881bde8
	.word    0x021641A4          ; 0202C72C
	.word    0xC000C000          ; 0202C730
	.word    0x0211BF8C          ; 0202C734
	.word    0x0211BF74          ; 0202C738


Gx3d_0202C73C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0202C73C, 0xC8 bytes, class: gx3d
; calls: Gx3d_0202C500
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0202C73C f0472de9
	mov      sb, r1                   ; 0202C740 0190a0e1
	ldr      r5, [pc, #0xb4]          ; 0202C744 b4509fe5
	ldrh     r1, [sb]                 ; 0202C748 b010d9e1
	ldr      r7, [r5]                 ; 0202C74C 007095e5
	mov      sl, r0                   ; 0202C750 00a0a0e1
	mov      r8, #0                   ; 0202C754 0080a0e3
	cmp      r1, #0                   ; 0202C758 000051e3
	popls    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0202C75C f087bd98
	mov      r6, #1                   ; 0202C760 0160a0e3
	mov      r4, #6                   ; 0202C764 0640a0e3
.loc_0202C768:
	mul      r1, r8, r4               ; 0202C768 980401e0
	ldr      r0, [r5]                 ; 0202C76C 000095e5
	str      r6, [r0, #0x30]          ; 0202C770 306080e5
	ldr      r2, [sb, #4]             ; 0202C774 042099e5
	ldrh     r0, [r2, r1]             ; 0202C778 b10092e1
	add      r1, r2, r1               ; 0202C77C 011082e0
	strh     r0, [r7, #0x38]          ; 0202C780 b803c7e1
	ldrh     r0, [r1, #2]             ; 0202C784 b200d1e1
	strh     r0, [r7, #0x3a]          ; 0202C788 ba03c7e1
	ldrh     r0, [r1, #4]             ; 0202C78C b400d1e1
	strh     r0, [r7, #0x3c]          ; 0202C790 bc03c7e1
	ldr      r3, [sl, #0x20]          ; 0202C794 20309ae5
	cmp      r3, #0                   ; 0202C798 000053e3
	beq      .loc_0202C7B0            ; 0202C79C 0300000a
	ldr      r0, [r5]                 ; 0202C7A0 000095e5
	mov      r1, sb                   ; 0202C7A4 0910a0e1
	mov      r2, r8                   ; 0202C7A8 0820a0e1
	blx      r3                       ; 0202C7AC 33ff2fe1
.loc_0202C7B0:
	ldr      r0, [r5]                 ; 0202C7B0 000095e5
	ldr      r0, [r0, #0x30]          ; 0202C7B4 300090e5
	cmp      r0, #0                   ; 0202C7B8 000050e3
	beq      .loc_0202C7C8            ; 0202C7BC 0100000a
	add      r0, r7, #0x38            ; 0202C7C0 380087e2
	bl       Gx3d_0202C500            ; 0202C7C4 4dffffeb
.loc_0202C7C8:
	ldr      r3, [sl, #0x24]          ; 0202C7C8 24309ae5
	cmp      r3, #0                   ; 0202C7CC 000053e3
	beq      .loc_0202C7E4            ; 0202C7D0 0300000a
	ldr      r0, [r5]                 ; 0202C7D4 000095e5
	mov      r1, sb                   ; 0202C7D8 0910a0e1
	mov      r2, r8                   ; 0202C7DC 0820a0e1
	blx      r3                       ; 0202C7E0 33ff2fe1
.loc_0202C7E4:
	ldrh     r1, [sb]                 ; 0202C7E4 b010d9e1
	add      r0, r8, #1               ; 0202C7E8 010088e2
	lsl      r0, r0, #0x10            ; 0202C7EC 0008a0e1
	cmp      r1, r0, lsr #16          ; 0202C7F0 200851e1
	lsr      r8, r0, #0x10            ; 0202C7F4 2088a0e1
	bhi      .loc_0202C768            ; 0202C7F8 daffff8a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0202C7FC f087bde8
	.word    0x021641A4          ; 0202C800


Sub_0202C804::
; General logic (not yet identified)
; arm at 0x0202C804, 0x40 bytes
; calls: Memset_02007E90
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202C804 10402de9
	mov      r4, r0                   ; 0202C808 0040a0e1
	mov      r1, r4                   ; 0202C80C 0410a0e1
	mov      r0, #0                   ; 0202C810 0000a0e3
	mov      r2, #0x70                ; 0202C814 7020a0e3
	bl       Memset_02007E90          ; 0202C818 9c6dffeb
	mov      r1, #0                   ; 0202C81C 0010a0e3
	str      r1, [r4]                 ; 0202C820 001084e5
	mov      r0, #2                   ; 0202C824 0200a0e3
	stmib    r4, {r0, r1}             ; 0202C828 030084e9
	str      r1, [r4, #0xc]           ; 0202C82C 0c1084e5
	str      r1, [r4, #0x24]          ; 0202C830 241084e5
	mov      r0, #1                   ; 0202C834 0100a0e3
	str      r0, [r4, #0x30]          ; 0202C838 300084e5
	str      r1, [r4, #0x28]          ; 0202C83C 281084e5
	pop      {r4, pc}                 ; 0202C840 1080bde8


Thunk_0202C844::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202C844, 0xC bytes
; called from 0 known site(s)
	.arm
	str      r1, [r0, #8]             ; 0202C844 081080e5
	str      r2, [r0, #0xc]           ; 0202C848 0c2080e5
	bx       lr                       ; 0202C84C 1eff2fe1


Thunk_0202C850::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202C850, 0xC bytes
; called from 1 known site(s)
	.arm
	str      r1, [r0, #0x1c]          ; 0202C850 1c1080e5
	str      r2, [r0, #0x20]          ; 0202C854 202080e5
	bx       lr                       ; 0202C858 1eff2fe1


Sub_0202C85C::
; Leaf function (calls nothing)
; arm at 0x0202C85C, 0x68 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x5c]          ; 0202C85C 5c109fe5
	mov      r3, #0                   ; 0202C860 0030a0e3
	ldr      ip, [r1]                 ; 0202C864 00c091e5
	mov      r1, #0x1000              ; 0202C868 011aa0e3
	str      r0, [ip, #0x2c]          ; 0202C86C 2c008ce5
	ldr      r2, [r0]                 ; 0202C870 002090e5
	str      r2, [ip, #0x40]          ; 0202C874 40208ce5
	ldr      r2, [r0, #4]             ; 0202C878 042090e5
	str      r2, [ip, #0x44]          ; 0202C87C 44208ce5
	str      r3, [ip, #0x48]          ; 0202C880 48308ce5
	ldr      r2, [r0, #8]             ; 0202C884 082090e5
	str      r2, [ip, #0x4c]          ; 0202C888 4c208ce5
	ldr      r2, [r0, #0xc]           ; 0202C88C 0c2090e5
	str      r2, [ip, #0x50]          ; 0202C890 50208ce5
	str      r3, [ip, #0x54]          ; 0202C894 54308ce5
	str      r3, [ip, #0x58]          ; 0202C898 58308ce5
	str      r3, [ip, #0x5c]          ; 0202C89C 5c308ce5
	str      r1, [ip, #0x60]          ; 0202C8A0 60108ce5
	ldr      r1, [r0, #0x10]          ; 0202C8A4 101090e5
	str      r1, [ip, #0x64]          ; 0202C8A8 64108ce5
	ldr      r0, [r0, #0x14]          ; 0202C8AC 140090e5
	str      r0, [ip, #0x68]          ; 0202C8B0 68008ce5
	ldr      r0, [ip, #0x34]          ; 0202C8B4 34009ce5
	str      r0, [ip, #0x6c]          ; 0202C8B8 6c008ce5
	bx       lr                       ; 0202C8BC 1eff2fe1
	.word    0x021641A4          ; 0202C8C0


Sub_0202C8C4::
; Leaf function (calls nothing)
; arm at 0x0202C8C4, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 0202C8C4 0c209fe5
	ldr      r2, [r2]                 ; 0202C8C8 002092e5
	str      r0, [r2, #0x2c]          ; 0202C8CC 2c0082e5
	str      r1, [r2, #0x28]          ; 0202C8D0 281082e5
	bx       lr                       ; 0202C8D4 1eff2fe1
	.word    0x021641A4          ; 0202C8D8


Thunk_0202C8DC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202C8DC, 0x8 bytes
; called from 1 known site(s)
	.arm
	str      r1, [r0, #0x34]          ; 0202C8DC 341080e5
	bx       lr                       ; 0202C8E0 1eff2fe1


Thunk_0202C8E4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202C8E4, 0x8 bytes
; called from 1 known site(s)
	.arm
	str      r1, [r0]                 ; 0202C8E4 001080e5
	bx       lr                       ; 0202C8E8 1eff2fe1


Sub_0202C8EC::
; Leaf function (calls nothing)
; arm at 0x0202C8EC, 0x14 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [r0, #0x24]          ; 0202C8EC 240090e5
	tst      r0, #1                   ; 0202C8F0 010010e3
	movne    r0, #1                   ; 0202C8F4 0100a013
	moveq    r0, #0                   ; 0202C8F8 0000a003
	bx       lr                       ; 0202C8FC 1eff2fe1


Sub_0202C900::
; Leaf function (calls nothing)
; arm at 0x0202C900, 0x14 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [r0, #0x24]          ; 0202C900 240090e5
	tst      r0, #2                   ; 0202C904 020010e3
	movne    r0, #1                   ; 0202C908 0100a013
	moveq    r0, #0                   ; 0202C90C 0000a003
	bx       lr                       ; 0202C910 1eff2fe1


Gx3d_0202C914::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; arm at 0x0202C914, 0x10C bytes, class: gx3d
; calls: Sub_02029BFC, Thunk_02029BF4, Sub_02029C4C, Thunk_02029C40
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202C914 38402de9
	ldr      r2, [pc, #0xf8]          ; 0202C918 f8209fe5
	mov      r4, r0                   ; 0202C91C 0040a0e1
	str      r4, [r2]                 ; 0202C920 004082e5
	ldr      r0, [r4]                 ; 0202C924 000094e5
	ldr      r5, [r0, #0x14]          ; 0202C928 145090e5
	cmp      r5, #0                   ; 0202C92C 000055e3
	bne      .loc_0202C9CC            ; 0202C930 2500001a
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      lr, [pc, #0xe0]          ; 0202C934 e0e09fe5
	mov      r1, #0                   ; 0202C938 0010a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [lr]                 ; 0202C93C 00108ee5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [lr, #4]             ; 0202C940 04108ee5
	ldr      ip, [r4]                 ; 0202C944 00c094e5
	mov      r0, #1                   ; 0202C948 0100a0e3
	ldm      ip, {r3, ip}             ; 0202C94C 08109ce8
	rsb      r3, r3, #0               ; 0202C950 003063e2
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r3, [lr, #0x30]          ; 0202C954 30308ee5
	rsb      r3, ip, #0               ; 0202C958 00306ce2
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r3, [lr, #0x30]          ; 0202C95C 30308ee5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [lr, #0x30]          ; 0202C960 30108ee5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [lr]                 ; 0202C964 00008ee5
	ldr      r0, [r2]                 ; 0202C968 000092e5
	ldr      r5, [r0, #8]             ; 0202C96C 085090e5
	mov      r0, r5                   ; 0202C970 0500a0e1
	bl       Sub_02029BFC             ; 0202C974 a0f4ffeb
	cmp      r0, #0                   ; 0202C978 000050e3
	moveq    r0, #0                   ; 0202C97C 0000a003
	beq      .loc_0202C990            ; 0202C980 0200000a
	mov      r0, r5                   ; 0202C984 0500a0e1
	mov      r1, #0                   ; 0202C988 0010a0e3
	bl       Thunk_02029BF4           ; 0202C98C 98f4ffeb
.loc_0202C990:
	ldr      r1, [pc, #0x80]          ; 0202C990 80109fe5
	str      r0, [r4, #0x14]          ; 0202C994 140084e5
	ldr      r0, [r1]                 ; 0202C998 000091e5
	mov      r1, #0                   ; 0202C99C 0010a0e3
	ldr      r5, [r0, #0xc]           ; 0202C9A0 0c5090e5
	mov      r0, r5                   ; 0202C9A4 0500a0e1
	bl       Sub_02029C4C             ; 0202C9A8 a7f4ffeb
	cmp      r0, #0                   ; 0202C9AC 000050e3
	moveq    r0, #0                   ; 0202C9B0 0000a003
	beq      .loc_0202C9C4            ; 0202C9B4 0200000a
	mov      r0, r5                   ; 0202C9B8 0500a0e1
	mov      r1, #0                   ; 0202C9BC 0010a0e3
	bl       Thunk_02029C40           ; 0202C9C0 9ef4ffeb
.loc_0202C9C4:
	str      r0, [r4, #0x18]          ; 0202C9C4 180084e5
	pop      {r3, r4, r5, pc}         ; 0202C9C8 3880bde8
.loc_0202C9CC:
	ldr      r4, [r4, #8]             ; 0202C9CC 084094e5
	mov      r1, r5                   ; 0202C9D0 0510a0e1
	mov      r0, r4                   ; 0202C9D4 0400a0e1
	bl       Sub_02029BFC             ; 0202C9D8 87f4ffeb
	cmp      r0, #0                   ; 0202C9DC 000050e3
	moveq    r1, #0                   ; 0202C9E0 0010a003
	beq      .loc_0202CA08            ; 0202C9E4 0700000a
	mov      r0, r4                   ; 0202C9E8 0400a0e1
	mov      r1, r5                   ; 0202C9EC 0510a0e1
	bl       Thunk_02029BF4           ; 0202C9F0 7ff4ffeb
	ldr      r1, [r4, #0x20]          ; 0202C9F4 201094e5
	and      r1, r1, #0x700000        ; 0202C9F8 071601e2
	asr      r1, r1, #0x14            ; 0202C9FC 411aa0e1
	add      r1, r1, #5               ; 0202CA00 051081e2
	lsr      r1, r0, r1               ; 0202CA04 3011a0e1
.loc_0202CA08:
	ldr      r0, [pc, #8]             ; 0202CA08 08009fe5
	ldr      r0, [r0]                 ; 0202CA0C 000090e5
	str      r1, [r0, #0x10]          ; 0202CA10 101080e5
	pop      {r3, r4, r5, pc}         ; 0202CA14 3880bde8
	.word    0x021641A4          ; 0202CA18
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000440          ; 0202CA1C


Gx3d_0202CA20::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Leaf function (calls nothing)
; arm at 0x0202CA20, 0x64 bytes, class: gx3d
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x54]          ; 0202CA20 54009fe5
	ldr      r3, [r0]                 ; 0202CA24 003090e5
	ldr      r1, [r3]                 ; 0202CA28 001093e5
	ldr      r1, [r1, #0x14]          ; 0202CA2C 141091e5
	cmp      r1, #0                   ; 0202CA30 000051e3
	bne      .loc_0202CA54            ; 0202CA34 0600001a
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x40]          ; 0202CA38 40109fe5
	mov      r0, #0                   ; 0202CA3C 0000a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 0202CA40 000081e5
	mov      r0, #1                   ; 0202CA44 0100a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1, #8]             ; 0202CA48 080081e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r1]                 ; 0202CA4C 000081e5
	b        .loc_0202CA6C            ; 0202CA50 050000ea
.loc_0202CA54:
	mov      r2, #0                   ; 0202CA54 0020a0e3
	str      r2, [r3, #0x10]          ; 0202CA58 102083e5
	ldr      r1, [r0]                 ; 0202CA5C 001090e5
	str      r2, [r1, #0x2c]          ; 0202CA60 2c2081e5
	ldr      r0, [r0]                 ; 0202CA64 000090e5
	str      r2, [r0, #0x28]          ; 0202CA68 282080e5
.loc_0202CA6C:
	ldr      r0, [pc, #8]             ; 0202CA6C 08009fe5
	mov      r1, #0                   ; 0202CA70 0010a0e3
	str      r1, [r0]                 ; 0202CA74 001080e5
	bx       lr                       ; 0202CA78 1eff2fe1
	.word    0x021641A4          ; 0202CA7C
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000440          ; 0202CA80


Gx3d_0202CA84::
; General logic (not yet identified)
; arm at 0x0202CA84, 0xB4 bytes, class: gx3d
; calls: Gx3d_0202C73C, Sub_0202C0E4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202CA84 38402de9
	ldr      r1, [pc, #0xa4]          ; 0202CA88 a4109fe5
	mov      r5, r0                   ; 0202CA8C 0050a0e1
	ldr      r2, [r1]                 ; 0202CA90 002091e5
	ldr      r4, [r2]                 ; 0202CA94 004092e5
	ldr      r0, [r4, #0x10]          ; 0202CA98 100094e5
	cmp      r0, #0                   ; 0202CA9C 000050e3
	popeq    {r3, r4, r5, pc}         ; 0202CAA0 3880bd08
	mov      r0, #1                   ; 0202CAA4 0100a0e3
	str      r0, [r2, #0x30]          ; 0202CAA8 300082e5
	ldr      r2, [r4, #0x18]          ; 0202CAAC 182094e5
	cmp      r2, #0                   ; 0202CAB0 000052e3
	beq      .loc_0202CAC4            ; 0202CAB4 0200000a
	ldr      r0, [r1]                 ; 0202CAB8 000091e5
	mov      r1, r5                   ; 0202CABC 0510a0e1
	blx      r2                       ; 0202CAC0 32ff2fe1
.loc_0202CAC4:
	ldr      r0, [pc, #0x68]          ; 0202CAC4 68009fe5
	ldr      r0, [r0]                 ; 0202CAC8 000090e5
	ldr      r0, [r0, #0x30]          ; 0202CACC 300090e5
	cmp      r0, #0                   ; 0202CAD0 000050e3
	beq      .loc_0202CB14            ; 0202CAD4 0e00000a
	ldr      r0, [r4, #0x14]          ; 0202CAD8 140094e5
	cmp      r0, #3                   ; 0202CADC 030050e3
	addls    pc, pc, r0, lsl #2       ; 0202CAE0 00f18f90
	b        .loc_0202CB14            ; 0202CAE4 0a0000ea
.loc_0202CAE8:
	b        .loc_0202CAF8            ; 0202CAE8 020000ea
.loc_0202CAEC:
	b        .loc_0202CB08            ; 0202CAEC 050000ea
.loc_0202CAF0:
	b        .loc_0202CB08            ; 0202CAF0 040000ea
.loc_0202CAF4:
	b        .loc_0202CB14            ; 0202CAF4 060000ea
.loc_0202CAF8:
	mov      r0, r4                   ; 0202CAF8 0400a0e1
	mov      r1, r5                   ; 0202CAFC 0510a0e1
	bl       Gx3d_0202C73C            ; 0202CB00 0dffffeb
	b        .loc_0202CB14            ; 0202CB04 020000ea
.loc_0202CB08:
	mov      r0, r4                   ; 0202CB08 0400a0e1
	mov      r1, r5                   ; 0202CB0C 0510a0e1
	bl       Sub_0202C0E4             ; 0202CB10 73fdffeb
.loc_0202CB14:
	ldr      r2, [r4, #0x1c]          ; 0202CB14 1c2094e5
	cmp      r2, #0                   ; 0202CB18 000052e3
	popeq    {r3, r4, r5, pc}         ; 0202CB1C 3880bd08
	ldr      r0, [pc, #0xc]           ; 0202CB20 0c009fe5
	mov      r1, r5                   ; 0202CB24 0510a0e1
	ldr      r0, [r0]                 ; 0202CB28 000090e5
	blx      r2                       ; 0202CB2C 32ff2fe1
	pop      {r3, r4, r5, pc}         ; 0202CB30 3880bde8
	.word    0x021641A4          ; 0202CB34


Gx3d_0202CB38::
; General logic (not yet identified)
; arm at 0x0202CB38, 0xE8 bytes, class: gx3d
; calls: Sub_0202B61C, Gx3d_0202C73C, Sub_0202C0E4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0202CB38 70402de9
	ldr      r2, [pc, #0xd8]          ; 0202CB3C d8209fe5
	mov      r6, r0                   ; 0202CB40 0060a0e1
	ldr      r3, [r2]                 ; 0202CB44 003092e5
	mov      r4, r1                   ; 0202CB48 0140a0e1
	ldr      r5, [r3]                 ; 0202CB4C 005093e5
	ldr      r0, [r5, #0x10]          ; 0202CB50 100095e5
	cmp      r0, #0                   ; 0202CB54 000050e3
	popeq    {r4, r5, r6, pc}         ; 0202CB58 7080bd08
	mov      r0, #1                   ; 0202CB5C 0100a0e3
	str      r0, [r3, #0x30]          ; 0202CB60 300083e5
	ldr      r3, [r5, #0x18]          ; 0202CB64 183095e5
	cmp      r3, #0                   ; 0202CB68 000053e3
	beq      .loc_0202CB7C            ; 0202CB6C 0200000a
	ldr      r0, [r2]                 ; 0202CB70 000092e5
	mov      r1, r6                   ; 0202CB74 0610a0e1
	blx      r3                       ; 0202CB78 33ff2fe1
.loc_0202CB7C:
	ldr      r0, [pc, #0x98]          ; 0202CB7C 98009fe5
	ldr      r0, [r0]                 ; 0202CB80 000090e5
	ldr      r0, [r0, #0x30]          ; 0202CB84 300090e5
	cmp      r0, #0                   ; 0202CB88 000050e3
	beq      .loc_0202CBFC            ; 0202CB8C 1a00000a
	mvn      r0, #0                   ; 0202CB90 0000e0e3
	cmp      r4, r0                   ; 0202CB94 000054e1
	beq      .loc_0202CBC0            ; 0202CB98 0800000a
	mov      r0, r4                   ; 0202CB9C 0400a0e1
	ldr      r4, [r5, #0x14]          ; 0202CBA0 144095e5
	bl       Sub_0202B61C             ; 0202CBA4 9cfaffeb
	mov      r3, #1                   ; 0202CBA8 0130a0e3
	mvn      r1, r3, lsl r4           ; 0202CBAC 1314e0e1
	ldr      r2, [r0, #0x20]          ; 0202CBB0 202090e5
	and      r1, r2, r1               ; 0202CBB4 011002e0
	orr      r1, r1, r3, lsl r4       ; 0202CBB8 131481e1
	str      r1, [r0, #0x20]          ; 0202CBBC 201080e5
.loc_0202CBC0:
	ldr      r0, [r5, #0x14]          ; 0202CBC0 140095e5
	cmp      r0, #3                   ; 0202CBC4 030050e3
	addls    pc, pc, r0, lsl #2       ; 0202CBC8 00f18f90
	b        .loc_0202CBFC            ; 0202CBCC 0a0000ea
.loc_0202CBD0:
	b        .loc_0202CBE0            ; 0202CBD0 020000ea
.loc_0202CBD4:
	b        .loc_0202CBF0            ; 0202CBD4 050000ea
.loc_0202CBD8:
	b        .loc_0202CBF0            ; 0202CBD8 040000ea
.loc_0202CBDC:
	b        .loc_0202CBFC            ; 0202CBDC 060000ea
.loc_0202CBE0:
	mov      r0, r5                   ; 0202CBE0 0500a0e1
	mov      r1, r6                   ; 0202CBE4 0610a0e1
	bl       Gx3d_0202C73C            ; 0202CBE8 d3feffeb
	b        .loc_0202CBFC            ; 0202CBEC 020000ea
.loc_0202CBF0:
	mov      r0, r5                   ; 0202CBF0 0500a0e1
	mov      r1, r6                   ; 0202CBF4 0610a0e1
	bl       Sub_0202C0E4             ; 0202CBF8 39fdffeb
.loc_0202CBFC:
	ldr      r2, [r5, #0x1c]          ; 0202CBFC 1c2095e5
	cmp      r2, #0                   ; 0202CC00 000052e3
	popeq    {r4, r5, r6, pc}         ; 0202CC04 7080bd08
	ldr      r0, [pc, #0xc]           ; 0202CC08 0c009fe5
	mov      r1, r6                   ; 0202CC0C 0610a0e1
	ldr      r0, [r0]                 ; 0202CC10 000090e5
	blx      r2                       ; 0202CC14 32ff2fe1
	pop      {r4, r5, r6, pc}         ; 0202CC18 7080bde8
	.word    0x021641A4          ; 0202CC1C


Sub_0202CC20::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202CC20, 0xC8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0202CC20 08402de9
	ldrh     r3, [r0, #4]             ; 0202CC24 b430d0e1
	ldr      r2, [pc, #0xb4]          ; 0202CC28 b4209fe5
	cmp      r3, #0                   ; 0202CC2C 000053e3
	beq      .loc_0202CC48            ; 0202CC30 0400000a
	cmp      r3, #1                   ; 0202CC34 010053e3
	beq      .loc_0202CC64            ; 0202CC38 0900000a
	cmp      r3, #2                   ; 0202CC3C 020053e3
	beq      .loc_0202CC78            ; 0202CC40 0c00000a
	b        .loc_0202CCDC            ; 0202CC44 240000ea
.loc_0202CC48:
	ldrh     r2, [r0]                 ; 0202CC48 b020d0e1
	ldrh     r3, [r0, #0xc]           ; 0202CC4C bc30d0e1
	sub      r0, r1, r2               ; 0202CC50 020041e0
	add      r0, r3, r0               ; 0202CC54 000083e0
	lsl      r0, r0, #0x10            ; 0202CC58 0008a0e1
	lsr      r2, r0, #0x10            ; 0202CC5C 2028a0e1
	b        .loc_0202CCDC            ; 0202CC60 1d0000ea
.loc_0202CC64:
	ldrh     r2, [r0]                 ; 0202CC64 b020d0e1
	sub      r1, r1, r2               ; 0202CC68 021041e0
	add      r0, r0, r1, lsl #1       ; 0202CC6C 810080e0
	ldrh     r2, [r0, #0xc]           ; 0202CC70 bc20d0e1
	b        .loc_0202CCDC            ; 0202CC74 180000ea
.loc_0202CC78:
	ldrh     r3, [r0, #0xc]           ; 0202CC78 bc30d0e1
	add      ip, r0, #0xe             ; 0202CC7C 0ec080e2
	sub      r0, r3, #1               ; 0202CC80 010043e2
	add      lr, ip, r0, lsl #2       ; 0202CC84 00e18ce0
	cmp      ip, lr                   ; 0202CC88 0e005ce1
	bhi      .loc_0202CCDC            ; 0202CC8C 1200008a
.loc_0202CC90:
	sub      r3, lr, ip               ; 0202CC90 0c304ee0
	asr      r0, r3, #1               ; 0202CC94 c300a0e1
	add      r0, r3, r0, lsr #30      ; 0202CC98 200f83e0
	asr      r0, r0, #2               ; 0202CC9C 4001a0e1
	add      r0, r0, r0, lsr #31      ; 0202CCA0 a00f80e0
	asr      r3, r0, #1               ; 0202CCA4 c030a0e1
	lsl      r0, r3, #2               ; 0202CCA8 0301a0e1
	ldrh     r0, [ip, r0]             ; 0202CCAC b0009ce1
	add      r3, ip, r3, lsl #2       ; 0202CCB0 03318ce0
	cmp      r0, r1                   ; 0202CCB4 010050e1
	addlo    ip, r3, #4               ; 0202CCB8 04c08332
	blo      .loc_0202CCD4            ; 0202CCBC 0400003a
	cmp      r1, r0                   ; 0202CCC0 000051e1
	sublo    lr, r3, #4               ; 0202CCC4 04e04332
	blo      .loc_0202CCD4            ; 0202CCC8 0100003a
	ldrh     r2, [r3, #2]             ; 0202CCCC b220d3e1
	b        .loc_0202CCDC            ; 0202CCD0 010000ea
.loc_0202CCD4:
	cmp      ip, lr                   ; 0202CCD4 0e005ce1
	bls      .loc_0202CC90            ; 0202CCD8 ecffff9a
.loc_0202CCDC:
	mov      r0, r2                   ; 0202CCDC 0200a0e1
	pop      {r3, pc}                 ; 0202CCE0 0880bde8
	.word    0x0000FFFF          ; 0202CCE4


ResourceSub_0202CCE8::
; General logic (not yet identified)
; arm at 0x0202CCE8, 0x30 bytes, class: cache_mpu
; calls: CacheMpu_0202E698
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0202CCE8 10402de9
	mov      r4, r0                   ; 0202CCEC 0040a0e1
	mov      r0, r1                   ; 0202CCF0 0100a0e1
	mov      r1, r4                   ; 0202CCF4 0410a0e1
	bl       CacheMpu_0202E698        ; 0202CCF8 660600eb
	ldr      r1, [r4]                 ; 0202CCFC 001094e5
	; ptr 0x0211C060
	ldr      r0, [pc, #0xc]           ; 0202CD00 0c009fe5
	ldrb     r1, [r1, #7]             ; 0202CD04 0710d1e5
	ldr      r0, [r0, r1, lsl #2]     ; 0202CD08 010190e7
	str      r0, [r4, #4]             ; 0202CD0C 040084e5
	pop      {r4, pc}                 ; 0202CD10 1080bde8
	.word    0x0211C060          ; 0202CD14


CacheMpu_0202CD18::
; General logic (not yet identified)
; arm at 0x0202CD18, 0x24 bytes, class: cache_mpu
; calls: CacheMpu_0202E698
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0202CD18 10402de9
	mov      r4, r0                   ; 0202CD1C 0040a0e1
	mov      r0, r1                   ; 0202CD20 0100a0e1
	mov      r1, r4                   ; 0202CD24 0410a0e1
	bl       CacheMpu_0202E698        ; 0202CD28 5a0600eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0202CD2C 04009fe5
	str      r0, [r4, #4]             ; 0202CD30 040084e5
	pop      {r4, pc}                 ; 0202CD34 1080bde8
	; func pointer -> Sub_0202E9A0
	.word    0x0202E9A0          ; 0202CD38

