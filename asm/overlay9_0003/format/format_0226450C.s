; format/format_0226450C.s  0x0226450C-0x02265114  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


WhSub_0226450C::
; General logic (not yet identified)
; arm at 0x0226450C, 0x90 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226450C 38402de9
	sub      sp, sp, #8               ; 02264510 08d04de2
	ldr      r4, [pc, #0x70]          ; 02264514 70409fe5
	ldr      r0, [r4, #0x4c]          ; 02264518 4c0094e5
	cmp      r0, #4                   ; 0226451C 040050e3
	cmpne    r0, #6                   ; 02264520 06005013
	cmpne    r0, #5                   ; 02264524 05005013
	addeq    sp, sp, #8               ; 02264528 08d08d02
	moveq    r0, #1                   ; 0226452C 0100a003
	popeq    {r3, r4, r5, pc}         ; 02264530 3880bd08
	mov      r0, #4                   ; 02264534 0400a0e3
	bl       WhLogStateTransition     ; 02264538 01ffffeb
	ldr      r0, [r4, #0x18]          ; 0226453C 180094e5
	mov      r5, #1                   ; 02264540 0150a0e3
	lsl      r0, r0, #0x10            ; 02264544 0008a0e1
	lsr      r0, r0, #0x10            ; 02264548 2008a0e1
	stm      sp, {r0, r5}             ; 0226454C 21008de8
	ldr      r1, [r4, #0x10]          ; 02264550 101094e5
	; func pointer
	ldr      r0, [pc, #0x34]          ; 02264554 34009fe5
	lsl      r2, r1, #0x10            ; 02264558 0128a0e1
	ldr      r1, [pc, #0x30]          ; 0226455C 30109fe5
	ldr      r3, [pc, #0x30]          ; 02264560 30309fe5
	lsr      r2, r2, #0x10            ; 02264564 2228a0e1
	bl       Sub_02012DE8             ; 02264568 1ebaf6eb
	cmp      r0, #2                   ; 0226456C 020050e3
	addeq    sp, sp, #8               ; 02264570 08d08d02
	moveq    r0, r5                   ; 02264574 0500a001
	popeq    {r3, r4, r5, pc}         ; 02264578 3880bd08
	bl       Format_022641C4          ; 0226457C 10ffffeb
	mov      r0, #0                   ; 02264580 0000a0e3
	add      sp, sp, #8               ; 02264584 08d08de2
	pop      {r3, r4, r5, pc}         ; 02264588 3880bde8
	.word    0x022759C0          ; 0226458C
	; func pointer -> WHStateInStartParentKeyShare
	.word    0x0226459C          ; 02264590
	.word    0x02275CE0          ; 02264594
	.word    0x02275BC0          ; 02264598


WHStateInStartParentKeyShare::
; References strings: "WH_StateInStartParentKeyShare failed\n" | "unknown indicate, state = %d\n"
; arm at 0x0226459C, 0x154 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition, WhSub_022646F0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226459C 38402de9
	mov      r4, r0                   ; 022645A0 0040a0e1
	ldrh     r0, [r4, #2]             ; 022645A4 b200d4e1
	cmp      r0, #0                   ; 022645A8 000050e3
	beq      .loc_022645C0            ; 022645AC 0300000a
	bl       Format_022641C4          ; 022645B0 03ffffeb
	mov      r0, #9                   ; 022645B4 0900a0e3
	bl       WhLogStateTransition     ; 022645B8 e1feffeb
	pop      {r3, r4, r5, pc}         ; 022645BC 3880bde8
.loc_022645C0:
	ldrh     r0, [r4, #4]             ; 022645C0 b400d4e1
	sub      r0, r0, #0xa             ; 022645C4 0a0040e2
	cmp      r0, #3                   ; 022645C8 030050e3
	addls    pc, pc, r0, lsl #2       ; 022645CC 00f18f90
	b        .loc_022646BC            ; 022645D0 390000ea
.loc_022645D4:
	b        .loc_022645E4            ; 022645D4 020000ea
.loc_022645D8:
	pop      {r3, r4, r5, pc}         ; 022645D8 3880bde8
.loc_022645DC:
	b        .loc_022646BC            ; 022645DC 360000ea
.loc_022645E0:
	b        .loc_022646BC            ; 022645E0 350000ea
.loc_022645E4:
	ldr      r5, [pc, #0xf0]          ; 022645E4 f0509fe5
	ldr      r0, [r5, #0x34]          ; 022645E8 340095e5
	cmp      r0, #2                   ; 022645EC 020050e3
	bne      .loc_02264638            ; 022645F0 1000001a
	ldr      r0, [r5, #0x4c]          ; 022645F4 4c0095e5
	cmp      r0, #4                   ; 022645F8 040050e3
	bne      .loc_0226462C            ; 022645FC 0a00001a
	bl       WhSub_022646F0           ; 02264600 3a0000eb
	cmp      r0, #0                   ; 02264604 000050e3
	popne    {r3, r4, r5, pc}         ; 02264608 3880bd18
	ldr      r1, [r5, #0x24]          ; 0226460C 241095e5
	cmp      r1, #0                   ; 02264610 000051e3
	beq      .loc_02264620            ; 02264614 0100000a
	; string "WH_StateInStartParentKeyShare failed\n"
	ldr      r0, [pc, #0xc0]          ; 02264618 c0009fe5
	blx      r1                       ; 0226461C 31ff2fe1
.loc_02264620:
	mov      r0, #9                   ; 02264620 0900a0e3
	bl       WhLogStateTransition     ; 02264624 c6feffeb
	pop      {r3, r4, r5, pc}         ; 02264628 3880bde8
.loc_0226462C:
	cmp      r0, #6                   ; 0226462C 060050e3
	bne      .loc_02264698            ; 02264630 1800001a
	pop      {r3, r4, r5, pc}         ; 02264634 3880bde8
.loc_02264638:
	cmp      r0, #4                   ; 02264638 040050e3
	bne      .loc_02264698            ; 0226463C 1500001a
	; ptr 0x02274BA0
	ldr      r1, [pc, #0x9c]          ; 02264640 9c109fe5
	ldr      r0, [pc, #0x9c]          ; 02264644 9c009fe5
	ldr      ip, [r1]                 ; 02264648 00c091e5
	mov      r2, #3                   ; 0226464C 0320a0e3
	mov      r1, #0xd                 ; 02264650 0d10a0e3
	mov      r3, #0x80                ; 02264654 8030a0e3
	str      ip, [sp]                 ; 02264658 00c08de5
	bl       Sub_020131E8             ; 0226465C e1baf6eb
	cmp      r0, #0                   ; 02264660 000050e3
	beq      .loc_02264678            ; 02264664 0300000a
	bl       Format_022641C4          ; 02264668 d5feffeb
	mov      r0, #9                   ; 0226466C 0900a0e3
	bl       WhLogStateTransition     ; 02264670 b3feffeb
	pop      {r3, r4, r5, pc}         ; 02264674 3880bde8
.loc_02264678:
	mov      r0, #5                   ; 02264678 0500a0e3
	bl       WhLogStateTransition     ; 0226467C b0feffeb
	ldr      r1, [r5, #0x3c]          ; 02264680 3c1095e5
	cmp      r1, #0                   ; 02264684 000051e3
	popeq    {r3, r4, r5, pc}         ; 02264688 3880bd08
	mov      r0, r4                   ; 0226468C 0400a0e1
	blx      r1                       ; 02264690 31ff2fe1
	pop      {r3, r4, r5, pc}         ; 02264694 3880bde8
.loc_02264698:
	mov      r0, #4                   ; 02264698 0400a0e3
	bl       WhLogStateTransition     ; 0226469C a8feffeb
	ldr      r0, [pc, #0x34]          ; 022646A0 34009fe5
	ldr      r1, [r0, #0x3c]          ; 022646A4 3c1090e5
	cmp      r1, #0                   ; 022646A8 000051e3
	popeq    {r3, r4, r5, pc}         ; 022646AC 3880bd08
	mov      r0, r4                   ; 022646B0 0400a0e1
	blx      r1                       ; 022646B4 31ff2fe1
	pop      {r3, r4, r5, pc}         ; 022646B8 3880bde8
.loc_022646BC:
	ldr      r0, [pc, #0x18]          ; 022646BC 18009fe5
	ldr      r2, [r0, #0x24]          ; 022646C0 242090e5
	cmp      r2, #0                   ; 022646C4 000052e3
	popeq    {r3, r4, r5, pc}         ; 022646C8 3880bd08
	ldrh     r1, [r4, #4]             ; 022646CC b410d4e1
	; string "unknown indicate, state = %d\n"
	ldr      r0, [pc, #0x14]          ; 022646D0 14009fe5
	blx      r2                       ; 022646D4 32ff2fe1
	pop      {r3, r4, r5, pc}         ; 022646D8 3880bde8
	.word    0x022759C0          ; 022646DC
	; ptr to string "WH_StateInStartParentKeyShare failed\n"
	.word    0x02275344          ; 022646E0
	.word    0x02274BA0          ; 022646E4
	.word    0x02276B80          ; 022646E8
	; ptr to string "unknown indicate, state = %d\n"
	.word    0x0227536C          ; 022646EC


WhSub_022646F0::
; General logic (not yet identified)
; arm at 0x022646F0, 0x34 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022646F0 08402de9
	mov      r0, #6                   ; 022646F4 0600a0e3
	bl       WhLogStateTransition     ; 022646F8 91feffeb
	ldr      r0, [pc, #0x1c]          ; 022646FC 1c009fe5
	mov      r1, #0xd                 ; 02264700 0d10a0e3
	bl       Sub_02013D38             ; 02264704 8bbdf6eb
	cmp      r0, #0                   ; 02264708 000050e3
	moveq    r0, #1                   ; 0226470C 0100a003
	popeq    {r3, pc}                 ; 02264710 0880bd08
	bl       Format_022641C4          ; 02264714 aafeffeb
	mov      r0, #0                   ; 02264718 0000a0e3
	pop      {r3, pc}                 ; 0226471C 0880bde8
	.word    0x02276360          ; 02264720


WHStateInEndParentMP::
; References strings: "WH_StateInEndParentMP failed\n"
; arm at 0x02264724, 0x64 bytes, class: format
; calls: Format_022641C4, WhSub_02264788, Format_02265D98
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02264724 08402de9
	ldr      r0, [pc, #0x4c]          ; 02264728 4c009fe5
	bl       Thunk_02013D54           ; 0226472C 88bdf6eb
	cmp      r0, #0                   ; 02264730 000050e3
	beq      .loc_02264744            ; 02264734 0200000a
	bl       Format_022641C4          ; 02264738 a1feffeb
	mov      r0, #0                   ; 0226473C 0000a0e3
	pop      {r3, pc}                 ; 02264740 0880bde8
.loc_02264744:
	bl       WhSub_02264788           ; 02264744 0f0000eb
	cmp      r0, #0                   ; 02264748 000050e3
	bne      .loc_02264774            ; 0226474C 0800001a
	ldr      r0, [pc, #0x28]          ; 02264750 28009fe5
	ldr      r1, [r0, #0x24]          ; 02264754 241090e5
	cmp      r1, #0                   ; 02264758 000051e3
	beq      .loc_02264768            ; 0226475C 0100000a
	; string "WH_StateInEndParentMP failed\n"
	ldr      r0, [pc, #0x1c]          ; 02264760 1c009fe5
	blx      r1                       ; 02264764 31ff2fe1
.loc_02264768:
	bl       Format_02265D98          ; 02264768 8a0500eb
	mov      r0, #0                   ; 0226476C 0000a0e3
	pop      {r3, pc}                 ; 02264770 0880bde8
.loc_02264774:
	mov      r0, #1                   ; 02264774 0100a0e3
	pop      {r3, pc}                 ; 02264778 0880bde8
	.word    0x02276360          ; 0226477C
	.word    0x022759C0          ; 02264780
	; ptr to string "WH_StateInEndParentMP failed\n"
	.word    0x0227538C          ; 02264784


WhSub_02264788::
; General logic (not yet identified)
; arm at 0x02264788, 0x30 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02264788 08402de9
	mov      r0, #3                   ; 0226478C 0300a0e3
	bl       WhLogStateTransition     ; 02264790 6bfeffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02264794 18009fe5
	bl       Sub_02012F88             ; 02264798 fab9f6eb
	cmp      r0, #2                   ; 0226479C 020050e3
	moveq    r0, #1                   ; 022647A0 0100a003
	popeq    {r3, pc}                 ; 022647A4 0880bd08
	bl       Format_022641C4          ; 022647A8 85feffeb
	mov      r0, #0                   ; 022647AC 0000a0e3
	pop      {r3, pc}                 ; 022647B0 0880bde8
	; func pointer -> WHStateInEndParent
	.word    0x022647B8          ; 022647B4


WHStateInEndParent::
; References strings: "WH_StateInEndParent failed\n"
; arm at 0x022647B8, 0x50 bytes, class: format
; calls: Format_022641C4, Format_02265D98, WhSub_02264808
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022647B8 08402de9
	ldrh     r0, [r0, #2]             ; 022647BC b200d0e1
	cmp      r0, #0                   ; 022647C0 000050e3
	beq      .loc_022647D4            ; 022647C4 0200000a
	bl       Format_022641C4          ; 022647C8 7dfeffeb
	bl       Format_02265D98          ; 022647CC 710500eb
	pop      {r3, pc}                 ; 022647D0 0880bde8
.loc_022647D4:
	bl       WhSub_02264808           ; 022647D4 0b0000eb
	cmp      r0, #0                   ; 022647D8 000050e3
	popne    {r3, pc}                 ; 022647DC 0880bd18
	ldr      r0, [pc, #0x18]          ; 022647E0 18009fe5
	ldr      r1, [r0, #0x24]          ; 022647E4 241090e5
	cmp      r1, #0                   ; 022647E8 000051e3
	beq      .loc_022647F8            ; 022647EC 0100000a
	; string "WH_StateInEndParent failed\n"
	ldr      r0, [pc, #0xc]           ; 022647F0 0c009fe5
	blx      r1                       ; 022647F4 31ff2fe1
.loc_022647F8:
	bl       Format_02265D98          ; 022647F8 660500eb
	pop      {r3, pc}                 ; 022647FC 0880bde8
	.word    0x022759C0          ; 02264800
	; ptr to string "WH_StateInEndParent failed\n"
	.word    0x022753AC          ; 02264804


WhSub_02264808::
; General logic (not yet identified)
; arm at 0x02264808, 0x28 bytes, class: format
; calls: Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02264808 08402de9
	; func pointer
	ldr      r0, [pc, #0x18]          ; 0226480C 18009fe5
	bl       Sub_02012830             ; 02264810 06b8f6eb
	cmp      r0, #2                   ; 02264814 020050e3
	moveq    r0, #1                   ; 02264818 0100a003
	popeq    {r3, pc}                 ; 0226481C 0880bd08
	bl       Format_022641C4          ; 02264820 67feffeb
	mov      r0, #0                   ; 02264824 0000a0e3
	pop      {r3, pc}                 ; 02264828 0880bde8
	; func pointer -> Format_02264830
	.word    0x02264830          ; 0226482C


Format_02264830::
; General logic (not yet identified)
; arm at 0x02264830, 0x24 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02264830 08402de9
	ldrh     r0, [r0, #2]             ; 02264834 b200d0e1
	cmp      r0, #0                   ; 02264838 000050e3
	beq      .loc_02264848            ; 0226483C 0100000a
	bl       Format_022641C4          ; 02264840 5ffeffeb
	pop      {r3, pc}                 ; 02264844 0880bde8
.loc_02264848:
	mov      r0, #1                   ; 02264848 0100a0e3
	bl       WhLogStateTransition     ; 0226484C 3cfeffeb
	pop      {r3, pc}                 ; 02264850 0880bde8


NetSub_02264854::
; General logic (not yet identified)
; arm at 0x02264854, 0xAC bytes, class: format
; calls: WhLogStateTransition, Format_02264900
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02264854 70402de9
	ldr      r3, [pc, #0x94]          ; 02264858 94309fe5
	mov      r5, r0                   ; 0226485C 0050a0e1
	ldr      r0, [r3, #0x4c]          ; 02264860 4c0093e5
	mov      r4, r1                   ; 02264864 0140a0e1
	mov      r6, r2                   ; 02264868 0260a0e1
	cmp      r0, #1                   ; 0226486C 010050e3
	beq      .loc_02264878            ; 02264870 0000000a
	bl       CacheMpu_020076A4        ; 02264874 8a8bf6eb
.loc_02264878:
	mov      r0, #2                   ; 02264878 0200a0e3
	bl       WhLogStateTransition     ; 0226487C 30feffeb
	ldr      r1, [pc, #0x6c]          ; 02264880 6c109fe5
	ldr      r0, [pc, #0x6c]          ; 02264884 6c009fe5
	str      r5, [r1, #0x30]          ; 02264888 305081e5
	strh     r6, [r1, #0xe]           ; 0226488C be60c1e1
	mov      r2, #1                   ; 02264890 0120a0e3
	strh     r2, [r0, #6]             ; 02264894 b620c0e1
	mov      r2, #0                   ; 02264898 0020a0e3
	strh     r2, [r1, #4]             ; 0226489C b420c1e1
	cmp      r4, #0                   ; 022648A0 000054e3
	beq      .loc_022648C4            ; 022648A4 0600000a
	ldrh     r3, [r4, #4]             ; 022648A8 b430d4e1
	ldrh     r2, [r4, #2]             ; 022648AC b220d4e1
	ldrh     r1, [r4]                 ; 022648B0 b010d4e1
	strh     r3, [r0, #0xe]           ; 022648B4 be30c0e1
	strh     r2, [r0, #0xc]           ; 022648B8 bc20c0e1
	strh     r1, [r0, #0xa]           ; 022648BC ba10c0e1
	b        .loc_022648D4            ; 022648C0 030000ea
.loc_022648C4:
	ldr      r0, [pc, #0x30]          ; 022648C4 30009fe5
	mov      r1, #0xff                ; 022648C8 ff10a0e3
	mov      r2, #6                   ; 022648CC 0620a0e3
	bl       MiCpuFill8               ; 022648D0 ac8df6eb
.loc_022648D4:
	bl       Format_02264900          ; 022648D4 090000eb
	cmp      r0, #0                   ; 022648D8 000050e3
	movne    r0, #1                   ; 022648DC 0100a013
	popne    {r4, r5, r6, pc}         ; 022648E0 7080bd18
	mov      r0, #9                   ; 022648E4 0900a0e3
	bl       WhLogStateTransition     ; 022648E8 15feffeb
	mov      r0, #0                   ; 022648EC 0000a0e3
	pop      {r4, r5, r6, pc}         ; 022648F0 7080bde8
	.word    0x022759C0          ; 022648F4
	.word    0x02275AA0          ; 022648F8
	.word    0x02275AAA          ; 022648FC


Format_02264900::
; Contains a loop
; arm at 0x02264900, 0x12C bytes, class: format
; calls: Format_022641C4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02264900 70402de9
	ldr      r0, [pc, #0x10c]         ; 02264904 0c019fe5
	ldr      r0, [r0, #0x4c]          ; 02264908 4c0090e5
	cmp      r0, #2                   ; 0226490C 020050e3
	beq      .loc_02264918            ; 02264910 0000000a
	bl       CacheMpu_020076A4        ; 02264914 628bf6eb
.loc_02264918:
	bl       CacheMpu_020120A0        ; 02264918 e0b5f6eb
	cmp      r0, #0x8000              ; 0226491C 020950e3
	bne      .loc_02264934            ; 02264920 0300001a
	mov      r0, #3                   ; 02264924 0300a0e3
	bl       Format_022641C4          ; 02264928 25feffeb
	mov      r0, #0                   ; 0226492C 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02264930 7080bde8
.loc_02264934:
	cmp      r0, #0                   ; 02264934 000050e3
	bne      .loc_0226494C            ; 02264938 0300001a
	mov      r0, #0x16                ; 0226493C 1600a0e3
	bl       Format_022641C4          ; 02264940 1ffeffeb
	mov      r0, #0                   ; 02264944 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02264948 7080bde8
.loc_0226494C:
	ldr      r1, [pc, #0xc4]          ; 0226494C c4109fe5
	ldrh     r1, [r1, #0xe]           ; 02264950 be10d1e1
	cmp      r1, #0                   ; 02264954 000051e3
	bne      .loc_022649A4            ; 02264958 1100001a
	ldr      r1, [pc, #0xb8]          ; 0226495C b8109fe5
	ldrh     r1, [r1, #6]             ; 02264960 b610d1e1
	mvn      r2, r1                   ; 02264964 0120e0e1
	sub      r1, r1, #1               ; 02264968 011041e2
	and      r1, r2, r1               ; 0226496C 011002e0
	clz      r1, r1                   ; 02264970 111f6fe1
	rsb      r1, r1, #0x20            ; 02264974 201061e2
	mov      r3, #1                   ; 02264978 0130a0e3
	add      r4, r1, #1               ; 0226497C 014081e2
	mov      r2, r3                   ; 02264980 0320a0e1
.loc_02264984:
	add      r4, r4, #1               ; 02264984 014084e2
	cmp      r4, #0x10                ; 02264988 100054e3
	movhi    r4, r3                   ; 0226498C 0340a081
	sub      r1, r4, #1               ; 02264990 011044e2
	tst      r0, r2, lsl r1           ; 02264994 120110e1
	lsl      r1, r2, r1               ; 02264998 1211a0e1
	beq      .loc_02264984            ; 0226499C f8ffff0a
	b        .loc_022649B0            ; 022649A0 020000ea
.loc_022649A4:
	sub      r0, r1, #1               ; 022649A4 010041e2
	mov      r1, #1                   ; 022649A8 0110a0e3
	lsl      r1, r1, r0               ; 022649AC 1110a0e1
.loc_022649B0:
	ldr      r0, [pc, #0x64]          ; 022649B0 64009fe5
	strh     r1, [r0, #6]             ; 022649B4 b610c0e1
	bl       Sub_020121E8             ; 022649B8 0ab6f6eb
	ldr      r4, [pc, #0x58]          ; 022649BC 58409fe5
	ldr      r1, [pc, #0x58]          ; 022649C0 58109fe5
	strh     r0, [r4, #8]             ; 022649C4 b800c4e1
	str      r1, [r4]                 ; 022649C8 001084e5
	mov      r0, #0x400               ; 022649CC 010ba0e3
	strh     r0, [r4, #4]             ; 022649D0 b400c4e1
	mov      r6, #1                   ; 022649D4 0160a0e3
	ldr      r0, [pc, #0x44]          ; 022649D8 44009fe5
	strh     r6, [r4, #0x10]          ; 022649DC b061c4e1
	mov      r5, #0                   ; 022649E0 0050a0e3
	mov      r1, #0xff                ; 022649E4 ff10a0e3
	mov      r2, #0x20                ; 022649E8 2020a0e3
	strh     r5, [r4, #0x12]          ; 022649EC b251c4e1
	bl       MiCpuFill8               ; 022649F0 648df6eb
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 022649F4 2c009fe5
	mov      r1, r4                   ; 022649F8 0410a0e1
	bl       Sub_02012874             ; 022649FC 9cb7f6eb
	cmp      r0, #2                   ; 02264A00 020050e3
	moveq    r0, r6                   ; 02264A04 0600a001
	popeq    {r4, r5, r6, pc}         ; 02264A08 7080bd08
	bl       Format_022641C4          ; 02264A0C ecfdffeb
	mov      r0, r5                   ; 02264A10 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02264A14 7080bde8
	.word    0x022759C0          ; 02264A18
	.word    0x02275AA0          ; 02264A1C
	.word    0x02275F60          ; 02264A20
	.word    0x02275AB4          ; 02264A24
	; func pointer -> WHStateOutStartScan
	.word    0x02264A2C          ; 02264A28


WHStateOutStartScan::
; References strings: "WH_StateOutStartScan : bssDescCount=%d\n" | "pictochat parent find\n" | " parent: MAC=%02x%02x%02x%02x%02x%02x "
; Contains a loop
; arm at 0x02264A2C, 0x2C8 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition, WhSub_02264D28, Format_02264900
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02264A2C f84f2de9
	sub      sp, sp, #0x10            ; 02264A30 10d04de2
	mov      sl, r0                   ; 02264A34 00a0a0e1
	ldrh     r0, [sl, #2]             ; 02264A38 b200dae1
	ldr      r5, [pc, #0x288]         ; 02264A3C 88529fe5
	cmp      r0, #0                   ; 02264A40 000050e3
	beq      .loc_02264A5C            ; 02264A44 0400000a
	bl       Format_022641C4          ; 02264A48 ddfdffeb
	mov      r0, #9                   ; 02264A4C 0900a0e3
	bl       WhLogStateTransition     ; 02264A50 bbfdffeb
	add      sp, sp, #0x10            ; 02264A54 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02264A58 f88fbde8
.loc_02264A5C:
	ldr      r0, [r5, #0x4c]          ; 02264A5C 4c0095e5
	cmp      r0, #2                   ; 02264A60 020050e3
	beq      .loc_02264A90            ; 02264A64 0900000a
	mov      r0, #0                   ; 02264A68 0000a0e3
	strh     r0, [r5, #4]             ; 02264A6C b400c5e1
	bl       WhSub_02264D28           ; 02264A70 ac0000eb
	cmp      r0, #0                   ; 02264A74 000050e3
	addne    sp, sp, #0x10            ; 02264A78 10d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02264A7C f88fbd18
	mov      r0, #9                   ; 02264A80 0900a0e3
	bl       WhLogStateTransition     ; 02264A84 aefdffeb
	add      sp, sp, #0x10            ; 02264A88 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02264A8C f88fbde8
.loc_02264A90:
	ldrh     r0, [sl, #8]             ; 02264A90 b800dae1
	cmp      r0, #4                   ; 02264A94 040050e3
	beq      .loc_02264CAC            ; 02264A98 8300000a
	cmp      r0, #5                   ; 02264A9C 050050e3
	bne      .loc_02264CAC            ; 02264AA0 8100001a
	ldr      r2, [r5, #0x24]          ; 02264AA4 242095e5
	cmp      r2, #0                   ; 02264AA8 000052e3
	beq      .loc_02264ABC            ; 02264AAC 0200000a
	ldrh     r1, [sl, #0xe]           ; 02264AB0 be10dae1
	; string "WH_StateOutStartScan : bssDescCount=%d\n"
	ldr      r0, [pc, #0x214]         ; 02264AB4 14029fe5
	blx      r2                       ; 02264AB8 32ff2fe1
.loc_02264ABC:
	ldrh     r0, [sl, #0xe]           ; 02264ABC be00dae1
	cmp      r0, #0                   ; 02264AC0 000050e3
	beq      .loc_02264AD4            ; 02264AC4 0200000a
	ldr      r0, [pc, #0x204]         ; 02264AC8 04029fe5
	mov      r1, #0x400               ; 02264ACC 011ba0e3
	bl       DcacheInvalidateRange    ; 02264AD0 9185f6eb
.loc_02264AD4:
	mov      r8, #0                   ; 02264AD4 0080a0e3
	str      r8, [sp, #0xc]           ; 02264AD8 0c808de5
	; string "pictochat parent find\n"
	ldr      r6, [pc, #0x1f4]         ; 02264ADC f4619fe5
	; string " parent: MAC=%02x%02x%02x%02x%02x%02x "
	ldr      r7, [pc, #0x1f4]         ; 02264AE0 f4719fe5
	mov      fp, #1                   ; 02264AE4 01b0a0e3
	ldr      r4, [pc, #0x1f0]         ; 02264AE8 f0419fe5
	b        .loc_02264C50            ; 02264AEC 570000ea
.loc_02264AF0:
	ldr      r0, [r5, #0x24]          ; 02264AF0 240095e5
	add      r1, sl, r8, lsl #2       ; 02264AF4 08118ae0
	cmp      r0, #0                   ; 02264AF8 000050e3
	ldr      sb, [r1, #0x10]          ; 02264AFC 109091e5
	beq      .loc_02264B34            ; 02264B00 0b00000a
	ldrb     r1, [sb, #7]             ; 02264B04 0710d9e5
	mov      r0, r7                   ; 02264B08 0700a0e1
	str      r1, [sp]                 ; 02264B0C 00108de5
	ldrb     r1, [sb, #8]             ; 02264B10 0810d9e5
	str      r1, [sp, #4]             ; 02264B14 04108de5
	ldrb     r1, [sb, #9]             ; 02264B18 0910d9e5
	str      r1, [sp, #8]             ; 02264B1C 08108de5
	ldrb     r1, [sb, #4]             ; 02264B20 0410d9e5
	ldrb     r2, [sb, #5]             ; 02264B24 0520d9e5
	ldrb     r3, [sb, #6]             ; 02264B28 0630d9e5
	ldr      ip, [r5, #0x24]          ; 02264B2C 24c095e5
	blx      ip                       ; 02264B30 3cff2fe1
.loc_02264B34:
	ldr      r0, [r5, #0x28]          ; 02264B34 280095e5
	cmp      r0, #0                   ; 02264B38 000050e3
	beq      .loc_02264B7C            ; 02264B3C 0e00000a
	mov      r0, sb                   ; 02264B40 0900a0e1
	bl       CacheMpu_0201AB9C        ; 02264B44 14d8f6eb
	cmp      r0, #0                   ; 02264B48 000050e3
	beq      .loc_02264B7C            ; 02264B4C 0a00000a
	ldr      r1, [r5, #0x24]          ; 02264B50 241095e5
	cmp      r1, #0                   ; 02264B54 000051e3
	beq      .loc_02264B64            ; 02264B58 0100000a
	mov      r0, r6                   ; 02264B5C 0600a0e1
	blx      r1                       ; 02264B60 31ff2fe1
.loc_02264B64:
	ldr      r1, [r5, #0x30]          ; 02264B64 301095e5
	cmp      r1, #0                   ; 02264B68 000051e3
	beq      .loc_02264C4C            ; 02264B6C 3600000a
	mov      r0, sb                   ; 02264B70 0900a0e1
.loc_02264B74:
	blx      r1                       ; 02264B74 31ff2fe1
	b        .loc_02264C4C            ; 02264B78 330000ea
.loc_02264B7C:
	ldrh     r1, [sb, #0x3c]          ; 02264B7C bc13d9e1
	mov      r2, #0                   ; 02264B80 0020a0e3
	mov      r3, r2                   ; 02264B84 0230a0e1
	cmp      r1, #0x10                ; 02264B88 100051e3
	mov      r0, r2                   ; 02264B8C 0200a0e1
	blo      .loc_02264B9C            ; 02264B90 0100003a
	cmp      r1, #0x80                ; 02264B94 800051e3
	movls    r0, fp                   ; 02264B98 0b00a091
.loc_02264B9C:
	cmp      r0, #0                   ; 02264B9C 000050e3
	beq      .loc_02264BB4            ; 02264BA0 0300000a
	ldrb     r0, [sb, #0x4a]          ; 02264BA4 4a00d9e5
	add      r0, r0, #0x10            ; 02264BA8 100080e2
	cmp      r1, r0                   ; 02264BAC 000051e1
	moveq    r3, #1                   ; 02264BB0 0130a003
.loc_02264BB4:
	cmp      r3, #0                   ; 02264BB4 000053e3
	beq      .loc_02264BC8            ; 02264BB8 0200000a
	ldrh     r0, [sb, #0x40]          ; 02264BBC b004d9e1
	cmp      r0, #1                   ; 02264BC0 010050e3
	moveq    r2, #1                   ; 02264BC4 0120a003
.loc_02264BC8:
	cmp      r2, #0                   ; 02264BC8 000052e3
	beq      .loc_02264BE0            ; 02264BCC 0300000a
	ldr      r1, [sb, #0x44]          ; 02264BD0 441099e5
	ldr      r0, [r4, #8]             ; 02264BD4 080094e5
	cmp      r1, r0                   ; 02264BD8 000051e1
	beq      .loc_02264BF4            ; 02264BDC 0400000a
.loc_02264BE0:
	ldr      r1, [r5, #0x24]          ; 02264BE0 241095e5
	cmp      r1, #0                   ; 02264BE4 000051e3
	beq      .loc_02264C4C            ; 02264BE8 1700000a
	; string "not my parent ggid \n"
	ldr      r0, [pc, #0xf0]          ; 02264BEC f0009fe5
	b        .loc_02264B74            ; 02264BF0 dfffffea
.loc_02264BF4:
	ldrb     r0, [sb, #0x4b]          ; 02264BF4 4b00d9e5
	and      r0, r0, #3               ; 02264BF8 030000e2
	cmp      r0, #1                   ; 02264BFC 010050e3
	beq      .loc_02264C18            ; 02264C00 0400000a
	ldr      r1, [r5, #0x24]          ; 02264C04 241095e5
	cmp      r1, #0                   ; 02264C08 000051e3
	beq      .loc_02264C4C            ; 02264C0C 0e00000a
	; string "not recieve entry\n"
	ldr      r0, [pc, #0xd0]          ; 02264C10 d0009fe5
	b        .loc_02264B74            ; 02264C14 d6ffffea
.loc_02264C18:
	ldr      r0, [pc, #0xac]          ; 02264C18 ac009fe5
	ldr      r1, [r0, #0x24]          ; 02264C1C 241090e5
	cmp      r1, #0                   ; 02264C20 000051e3
	beq      .loc_02264C30            ; 02264C24 0100000a
	; string "parent find\n"
	ldr      r0, [pc, #0xbc]          ; 02264C28 bc009fe5
	blx      r1                       ; 02264C2C 31ff2fe1
.loc_02264C30:
	ldr      r1, [pc, #0xb8]          ; 02264C30 b8109fe5
	mov      r0, sb                   ; 02264C34 0900a0e1
	mov      r2, #0xc0                ; 02264C38 c020a0e3
	bl       MiCpuCopy8               ; 02264C3C 2f8df6eb
	mov      r0, #1                   ; 02264C40 0100a0e3
	str      r0, [sp, #0xc]           ; 02264C44 0c008de5
	b        .loc_02264C5C            ; 02264C48 030000ea
.loc_02264C4C:
	add      r8, r8, #1               ; 02264C4C 018088e2
.loc_02264C50:
	ldrh     r0, [sl, #0xe]           ; 02264C50 be00dae1
	cmp      r8, r0                   ; 02264C54 000058e1
	blt      .loc_02264AF0            ; 02264C58 a4ffffba
.loc_02264C5C:
	ldr      r0, [sp, #0xc]           ; 02264C5C 0c009de5
	ldr      r4, [pc, #0x64]          ; 02264C60 64409fe5
	cmp      r0, #0                   ; 02264C64 000050e3
	beq      .loc_02264CAC            ; 02264C68 0f00000a
	ldr      r1, [r4, #0x30]          ; 02264C6C 301094e5
	cmp      r1, #0                   ; 02264C70 000051e3
	beq      .loc_02264C80            ; 02264C74 0100000a
	ldr      r0, [pc, #0x70]          ; 02264C78 70009fe5
	blx      r1                       ; 02264C7C 31ff2fe1
.loc_02264C80:
	ldrh     r0, [r4, #4]             ; 02264C80 b400d4e1
	cmp      r0, #0                   ; 02264C84 000050e3
	beq      .loc_02264CAC            ; 02264C88 0700000a
	bl       WhSub_02264D28           ; 02264C8C 250000eb
	cmp      r0, #0                   ; 02264C90 000050e3
	addne    sp, sp, #0x10            ; 02264C94 10d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02264C98 f88fbd18
	mov      r0, #9                   ; 02264C9C 0900a0e3
	bl       WhLogStateTransition     ; 02264CA0 27fdffeb
	add      sp, sp, #0x10            ; 02264CA4 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02264CA8 f88fbde8
.loc_02264CAC:
	bl       Format_02264900          ; 02264CAC 13ffffeb
	cmp      r0, #0                   ; 02264CB0 000050e3
	addne    sp, sp, #0x10            ; 02264CB4 10d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02264CB8 f88fbd18
	mov      r0, #9                   ; 02264CBC 0900a0e3
	bl       WhLogStateTransition     ; 02264CC0 1ffdffeb
	add      sp, sp, #0x10            ; 02264CC4 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02264CC8 f88fbde8
	.word    0x022759C0          ; 02264CCC
	; ptr to string "WH_StateOutStartScan : bssDescCount=%d\n"
	.word    0x022753C8          ; 02264CD0
	.word    0x02275F60          ; 02264CD4
	; ptr to string "pictochat parent find\n"
	.word    0x02275418          ; 02264CD8
	; ptr to string " parent: MAC=%02x%02x%02x%02x%02x%02x "
	.word    0x022753F0          ; 02264CDC
	.word    0x02275A60          ; 02264CE0
	; ptr to string "not my parent ggid \n"
	.word    0x02275430          ; 02264CE4
	; ptr to string "not recieve entry\n"
	.word    0x02275448          ; 02264CE8
	; ptr to string "parent find\n"
	.word    0x0227545C          ; 02264CEC
	.word    0x02275B00          ; 02264CF0


Format_02264CF4::
; General logic (not yet identified)
; arm at 0x02264CF4, 0x34 bytes, class: format
; calls: WhLogStateTransition
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02264CF4 08402de9
	ldr      r1, [pc, #0x24]          ; 02264CF8 24109fe5
	ldr      r0, [r1, #0x4c]          ; 02264CFC 4c0091e5
	cmp      r0, #2                   ; 02264D00 020050e3
	movne    r0, #0                   ; 02264D04 0000a013
	popne    {r3, pc}                 ; 02264D08 0880bd18
	mov      r2, #0                   ; 02264D0C 0020a0e3
	mov      r0, #3                   ; 02264D10 0300a0e3
	strh     r2, [r1, #4]             ; 02264D14 b420c1e1
	bl       WhLogStateTransition     ; 02264D18 09fdffeb
	mov      r0, #1                   ; 02264D1C 0100a0e3
	pop      {r3, pc}                 ; 02264D20 0880bde8
	.word    0x022759C0          ; 02264D24


WhSub_02264D28::
; General logic (not yet identified)
; arm at 0x02264D28, 0x28 bytes, class: format
; calls: Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02264D28 08402de9
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02264D2C 18009fe5
	bl       Sub_020129C4             ; 02264D30 23b7f6eb
	cmp      r0, #2                   ; 02264D34 020050e3
	moveq    r0, #1                   ; 02264D38 0100a003
	popeq    {r3, pc}                 ; 02264D3C 0880bd08
	bl       Format_022641C4          ; 02264D40 1ffdffeb
	mov      r0, #0                   ; 02264D44 0000a0e3
	pop      {r3, pc}                 ; 02264D48 0880bde8
	; func pointer -> WHStateOutEndScan
	.word    0x02264D50          ; 02264D4C


WHStateOutEndScan::
; References strings: "WH_StateOutEndScan : startchild failed\n"
; arm at 0x02264D50, 0x90 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition, WhSub_02264DE0, WHStateInStartChild
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02264D50 10402de9
	ldrh     r0, [r0, #2]             ; 02264D54 b200d0e1
	cmp      r0, #0                   ; 02264D58 000050e3
	beq      .loc_02264D68            ; 02264D5C 0100000a
	bl       Format_022641C4          ; 02264D60 17fdffeb
	pop      {r4, pc}                 ; 02264D64 1080bde8
.loc_02264D68:
	mov      r0, #1                   ; 02264D68 0100a0e3
	bl       WhLogStateTransition     ; 02264D6C f4fcffeb
	ldr      r4, [pc, #0x60]          ; 02264D70 60409fe5
	ldrh     r0, [r4, #4]             ; 02264D74 b400d4e1
	cmp      r0, #0                   ; 02264D78 000050e3
	popeq    {r4, pc}                 ; 02264D7C 1080bd08
	mov      r0, #0                   ; 02264D80 0000a0e3
	strh     r0, [r4, #4]             ; 02264D84 b400c4e1
	ldr      r0, [r4, #0x1c]          ; 02264D88 1c0094e5
	cmp      r0, #0                   ; 02264D8C 000050e3
	beq      .loc_02264DAC            ; 02264D90 0500000a
	bl       WhSub_02264DE0           ; 02264D94 110000eb
	cmp      r0, #0                   ; 02264D98 000050e3
	popne    {r4, pc}                 ; 02264D9C 1080bd18
	mov      r0, #9                   ; 02264DA0 0900a0e3
	bl       WhLogStateTransition     ; 02264DA4 e6fcffeb
	pop      {r4, pc}                 ; 02264DA8 1080bde8
.loc_02264DAC:
	bl       WHStateInStartChild      ; 02264DAC 3a0000eb
	cmp      r0, #0                   ; 02264DB0 000050e3
	popne    {r4, pc}                 ; 02264DB4 1080bd18
	ldr      r1, [r4, #0x24]          ; 02264DB8 241094e5
	cmp      r1, #0                   ; 02264DBC 000051e3
	beq      .loc_02264DCC            ; 02264DC0 0100000a
	; string "WH_StateOutEndScan : startchild failed\n"
	ldr      r0, [pc, #0x10]          ; 02264DC4 10009fe5
	blx      r1                       ; 02264DC8 31ff2fe1
.loc_02264DCC:
	mov      r0, #9                   ; 02264DCC 0900a0e3
	bl       WhLogStateTransition     ; 02264DD0 dbfcffeb
	pop      {r4, pc}                 ; 02264DD4 1080bde8
	.word    0x022759C0          ; 02264DD8
	; ptr to string "WH_StateOutEndScan : startchild failed\n"
	.word    0x0227546C          ; 02264DDC


WhSub_02264DE0::
; General logic (not yet identified)
; arm at 0x02264DE0, 0x64 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02264DE0 10402de9
	mov      r0, #3                   ; 02264DE4 0300a0e3
	bl       WhLogStateTransition     ; 02264DE8 d5fcffeb
	ldr      r0, [pc, #0x40]          ; 02264DEC 40009fe5
	ldr      r4, [pc, #0x40]          ; 02264DF0 40409fe5
	ldr      r2, [r0, #0x1c]          ; 02264DF4 1c2090e5
	ldr      r1, [pc, #0x3c]          ; 02264DF8 3c109fe5
	mov      r0, r4                   ; 02264DFC 0400a0e1
	blx      r2                       ; 02264E00 32ff2fe1
	mov      r1, r0                   ; 02264E04 0010a0e1
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02264E08 30009fe5
	mov      r2, r4                   ; 02264E0C 0420a0e1
	bl       CacheMpu_02013D60        ; 02264E10 d2bbf6eb
	cmp      r0, #2                   ; 02264E14 020050e3
	moveq    r0, #1                   ; 02264E18 0100a003
	popeq    {r4, pc}                 ; 02264E1C 1080bd08
	bl       Format_022641C4          ; 02264E20 e7fcffeb
	mov      r0, #9                   ; 02264E24 0900a0e3
	bl       WhLogStateTransition     ; 02264E28 c5fcffeb
	mov      r0, #0                   ; 02264E2C 0000a0e3
	pop      {r4, pc}                 ; 02264E30 1080bde8
	.word    0x022759C0          ; 02264E34
	.word    0x02275A20          ; 02264E38
	.word    0x02275B00          ; 02264E3C
	; func pointer -> WHStateOutSetChildWEPKey
	.word    0x02264E44          ; 02264E40


WHStateOutSetChildWEPKey::
; References strings: "WH_StateOutSetChildWEPKey : startchild f"
; arm at 0x02264E44, 0x58 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition, WHStateInStartChild
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02264E44 08402de9
	ldrh     r0, [r0, #2]             ; 02264E48 b200d0e1
	cmp      r0, #0                   ; 02264E4C 000050e3
	beq      .loc_02264E64            ; 02264E50 0300000a
	bl       Format_022641C4          ; 02264E54 dafcffeb
	mov      r0, #9                   ; 02264E58 0900a0e3
	bl       WhLogStateTransition     ; 02264E5C b8fcffeb
	pop      {r3, pc}                 ; 02264E60 0880bde8
.loc_02264E64:
	bl       WHStateInStartChild      ; 02264E64 0c0000eb
	cmp      r0, #0                   ; 02264E68 000050e3
	popne    {r3, pc}                 ; 02264E6C 0880bd18
	ldr      r0, [pc, #0x1c]          ; 02264E70 1c009fe5
	ldr      r1, [r0, #0x24]          ; 02264E74 241090e5
	cmp      r1, #0                   ; 02264E78 000051e3
	beq      .loc_02264E88            ; 02264E7C 0100000a
	; string "WH_StateOutSetChildWEPKey : startchild failed\n"
	ldr      r0, [pc, #0x10]          ; 02264E80 10009fe5
	blx      r1                       ; 02264E84 31ff2fe1
.loc_02264E88:
	mov      r0, #9                   ; 02264E88 0900a0e3
	bl       WhLogStateTransition     ; 02264E8C acfcffeb
	pop      {r3, pc}                 ; 02264E90 0880bde8
	.word    0x022759C0          ; 02264E94
	; ptr to string "WH_StateOutSetChildWEPKey : startchild failed\n"
	.word    0x02275494          ; 02264E98


WHStateInStartChild::
; References strings: "WH_StateInStartChild : already connected"
; arm at 0x02264E9C, 0xB8 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 3 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02264E9C 18402de9
	sub      sp, sp, #4               ; 02264EA0 04d04de2
	ldr      r4, [pc, #0x94]          ; 02264EA4 94409fe5
	ldr      r0, [r4, #0x4c]          ; 02264EA8 4c0094e5
	cmp      r0, #4                   ; 02264EAC 040050e3
	cmpne    r0, #6                   ; 02264EB0 06005013
	beq      .loc_02264EC0            ; 02264EB4 0100000a
	cmp      r0, #5                   ; 02264EB8 050050e3
	bne      .loc_02264EE4            ; 02264EBC 0800001a
.loc_02264EC0:
	ldr      r0, [pc, #0x78]          ; 02264EC0 78009fe5
	ldr      r1, [r0, #0x24]          ; 02264EC4 241090e5
	cmp      r1, #0                   ; 02264EC8 000051e3
	beq      .loc_02264ED8            ; 02264ECC 0100000a
	; string "WH_StateInStartChild : already connected?\n"
	ldr      r0, [pc, #0x6c]          ; 02264ED0 6c009fe5
	blx      r1                       ; 02264ED4 31ff2fe1
.loc_02264ED8:
	add      sp, sp, #4               ; 02264ED8 04d08de2
	mov      r0, #1                   ; 02264EDC 0100a0e3
	pop      {r3, r4, pc}             ; 02264EE0 1880bde8
.loc_02264EE4:
	mov      r0, #3                   ; 02264EE4 0300a0e3
	bl       WhLogStateTransition     ; 02264EE8 95fcffeb
	ldr      r0, [r4, #0x1c]          ; 02264EEC 1c0094e5
	mov      r4, #1                   ; 02264EF0 0140a0e3
	cmp      r0, #0                   ; 02264EF4 000050e3
	movne    r0, #1                   ; 02264EF8 0100a013
	moveq    r0, #0                   ; 02264EFC 0000a003
	lsl      r0, r0, #0x10            ; 02264F00 0008a0e1
	lsr      ip, r0, #0x10            ; 02264F04 20c8a0e1
	; func pointer
	ldr      r0, [pc, #0x38]          ; 02264F08 38009fe5
	ldr      r1, [pc, #0x38]          ; 02264F0C 38109fe5
	ldr      r2, [pc, #0x38]          ; 02264F10 38209fe5
	mov      r3, r4                   ; 02264F14 0430a0e1
	str      ip, [sp]                 ; 02264F18 00c08de5
	bl       Sub_02012A08             ; 02264F1C b9b6f6eb
	cmp      r0, #2                   ; 02264F20 020050e3
	addeq    sp, sp, #4               ; 02264F24 04d08d02
	moveq    r0, r4                   ; 02264F28 0400a001
	popeq    {r3, r4, pc}             ; 02264F2C 1880bd08
	bl       Format_022641C4          ; 02264F30 a3fcffeb
	mov      r0, #0                   ; 02264F34 0000a0e3
	add      sp, sp, #4               ; 02264F38 04d08de2
	pop      {r3, r4, pc}             ; 02264F3C 1880bde8
	.word    0x022759C0          ; 02264F40
	; ptr to string "WH_StateInStartChild : already connected?\n"
	.word    0x022754C4          ; 02264F44
	; func pointer -> WHStateInStartChildMP
	.word    0x02264F54          ; 02264F48
	.word    0x02275B00          ; 02264F4C
	.word    0x02275A34          ; 02264F50


WHStateInStartChildMP::
; References strings: "Connect to Parent\n" | "WH_StateInStartChildMP failed\n" | "Disconnected from Parent\n"
; arm at 0x02264F54, 0x154 bytes, class: filesys
; calls: Format_022641C4, WhLogStateTransition, WhSub_022650A8, WhSub_02264128
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02264F54 38402de9
	mov      r5, r0                   ; 02264F58 0050a0e1
	ldrh     r0, [r5, #2]             ; 02264F5C b200d5e1
	ldr      r4, [pc, #0x12c]         ; 02264F60 2c419fe5
	cmp      r0, #0                   ; 02264F64 000050e3
	beq      .loc_02264FBC            ; 02264F68 1300000a
	bl       Format_022641C4          ; 02264F6C 94fcffeb
	ldrh     r0, [r5, #2]             ; 02264F70 b200d5e1
	cmp      r0, #0xc                 ; 02264F74 0c0050e3
	bne      .loc_02264F88            ; 02264F78 0200001a
	mov      r0, #9                   ; 02264F7C 0900a0e3
	bl       WhLogStateTransition     ; 02264F80 6ffcffeb
	pop      {r3, r4, r5, pc}         ; 02264F84 3880bde8
.loc_02264F88:
	cmp      r0, #0xb                 ; 02264F88 0b0050e3
	bne      .loc_02264F9C            ; 02264F8C 0200001a
	mov      r0, #9                   ; 02264F90 0900a0e3
	bl       WhLogStateTransition     ; 02264F94 6afcffeb
	pop      {r3, r4, r5, pc}         ; 02264F98 3880bde8
.loc_02264F9C:
	cmp      r0, #1                   ; 02264F9C 010050e3
	bne      .loc_02264FB0            ; 02264FA0 0200001a
	mov      r0, #8                   ; 02264FA4 0800a0e3
	bl       WhLogStateTransition     ; 02264FA8 65fcffeb
	pop      {r3, r4, r5, pc}         ; 02264FAC 3880bde8
.loc_02264FB0:
	mov      r0, #9                   ; 02264FB0 0900a0e3
	bl       WhLogStateTransition     ; 02264FB4 62fcffeb
	pop      {r3, r4, r5, pc}         ; 02264FB8 3880bde8
.loc_02264FBC:
	ldrh     r0, [r5, #8]             ; 02264FBC b800d5e1
	cmp      r0, #8                   ; 02264FC0 080050e3
	popeq    {r3, r4, r5, pc}         ; 02264FC4 3880bd08
	cmp      r0, #7                   ; 02264FC8 070050e3
	bne      .loc_02265024            ; 02264FCC 1400001a
	ldr      r1, [r4, #0x24]          ; 02264FD0 241094e5
	cmp      r1, #0                   ; 02264FD4 000051e3
	beq      .loc_02264FE4            ; 02264FD8 0100000a
	; string "Connect to Parent\n"
	ldr      r0, [pc, #0xb4]          ; 02264FDC b4009fe5
	blx      r1                       ; 02264FE0 31ff2fe1
.loc_02264FE4:
	mov      r0, #4                   ; 02264FE4 0400a0e3
	bl       WhLogStateTransition     ; 02264FE8 55fcffeb
	bl       WhSub_022650A8           ; 02264FEC 2d0000eb
	cmp      r0, #0                   ; 02264FF0 000050e3
	bne      .loc_02265018            ; 02264FF4 0700001a
	ldr      r1, [r4, #0x24]          ; 02264FF8 241094e5
	cmp      r1, #0                   ; 02264FFC 000051e3
	beq      .loc_0226500C            ; 02265000 0100000a
	; string "WH_StateInStartChildMP failed\n"
	ldr      r0, [pc, #0x90]          ; 02265004 90009fe5
	blx      r1                       ; 02265008 31ff2fe1
.loc_0226500C:
	mov      r0, #3                   ; 0226500C 0300a0e3
	bl       WhLogStateTransition     ; 02265010 4bfcffeb
	pop      {r3, r4, r5, pc}         ; 02265014 3880bde8
.loc_02265018:
	ldrh     r0, [r5, #0xa]           ; 02265018 ba00d5e1
	strh     r0, [r4]                 ; 0226501C b000c4e1
	pop      {r3, r4, r5, pc}         ; 02265020 3880bde8
.loc_02265024:
	cmp      r0, #6                   ; 02265024 060050e3
	popeq    {r3, r4, r5, pc}         ; 02265028 3880bd08
	cmp      r0, #9                   ; 0226502C 090050e3
	bne      .loc_0226505C            ; 02265030 0900001a
	ldr      r1, [r4, #0x24]          ; 02265034 241094e5
	cmp      r1, #0                   ; 02265038 000051e3
	beq      .loc_02265048            ; 0226503C 0100000a
	; string "Disconnected from Parent\n"
	ldr      r0, [pc, #0x58]          ; 02265040 58009fe5
	blx      r1                       ; 02265044 31ff2fe1
.loc_02265048:
	mov      r0, #0x14                ; 02265048 1400a0e3
	bl       Format_022641C4          ; 0226504C 5cfcffeb
	mov      r0, #9                   ; 02265050 0900a0e3
	bl       WhLogStateTransition     ; 02265054 3afcffeb
	pop      {r3, r4, r5, pc}         ; 02265058 3880bde8
.loc_0226505C:
	cmp      r0, #0x1a                ; 0226505C 1a0050e3
	popeq    {r3, r4, r5, pc}         ; 02265060 3880bd08
	ldr      r1, [r4, #0x24]          ; 02265064 241094e5
	cmp      r1, #0                   ; 02265068 000051e3
	beq      .loc_02265088            ; 0226506C 0500000a
	bl       WhSub_02264128           ; 02265070 2cfcffeb
	mov      r2, r0                   ; 02265074 0020a0e1
	ldrh     r1, [r5, #8]             ; 02265078 b810d5e1
	ldr      r3, [r4, #0x24]          ; 0226507C 243094e5
	; string "unknown state %d, %s\n"
	ldr      r0, [pc, #0x1c]          ; 02265080 1c009fe5
	blx      r3                       ; 02265084 33ff2fe1
.loc_02265088:
	mov      r0, #9                   ; 02265088 0900a0e3
	bl       WhLogStateTransition     ; 0226508C 2cfcffeb
	pop      {r3, r4, r5, pc}         ; 02265090 3880bde8
	.word    0x022759C0          ; 02265094
	; ptr to string "Connect to Parent\n"
	.word    0x022754F0          ; 02265098
	; ptr to string "WH_StateInStartChildMP failed\n"
	.word    0x02275504          ; 0226509C
	; ptr to string "Disconnected from Parent\n"
	.word    0x02275524          ; 022650A0
	; ptr to string "unknown state %d, %s\n"
	.word    0x02275540          ; 022650A4


WhSub_022650A8::
; General logic (not yet identified)
; arm at 0x022650A8, 0x6C bytes
; calls: Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022650A8 10402de9
	sub      sp, sp, #8               ; 022650AC 08d04de2
	ldr      r2, [pc, #0x4c]          ; 022650B0 4c209fe5
	mov      r4, #1                   ; 022650B4 0140a0e3
	ldr      r1, [r2, #0x18]          ; 022650B8 181092e5
	; func pointer
	ldr      r0, [pc, #0x44]          ; 022650BC 44009fe5
	lsl      r1, r1, #0x10            ; 022650C0 0118a0e1
	lsr      r1, r1, #0x10            ; 022650C4 2118a0e1
	stm      sp, {r1, r4}             ; 022650C8 12008de8
	ldr      r2, [r2, #0x10]          ; 022650CC 102092e5
	ldr      r1, [pc, #0x34]          ; 022650D0 34109fe5
	lsl      r2, r2, #0x10            ; 022650D4 0228a0e1
	ldr      r3, [pc, #0x30]          ; 022650D8 30309fe5
	lsr      r2, r2, #0x10            ; 022650DC 2228a0e1
	bl       Sub_02012DE8             ; 022650E0 40b7f6eb
	cmp      r0, #2                   ; 022650E4 020050e3
	addeq    sp, sp, #8               ; 022650E8 08d08d02
	moveq    r0, r4                   ; 022650EC 0400a001
	popeq    {r4, pc}                 ; 022650F0 1080bd08
	bl       Format_022641C4          ; 022650F4 32fcffeb
	mov      r0, #0                   ; 022650F8 0000a0e3
	add      sp, sp, #8               ; 022650FC 08d08de2
	pop      {r4, pc}                 ; 02265100 1080bde8
	.word    0x022759C0          ; 02265104
	; func pointer -> WHStateInStartChildKeyShare
	.word    0x02265114          ; 02265108
	.word    0x02275CE0          ; 0226510C
	.word    0x02275BC0          ; 02265110

