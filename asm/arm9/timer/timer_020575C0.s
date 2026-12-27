; timer/timer_020575C0.s  0x020575C0-0x0205C8AC  (timer)
; Hardware timers. Categories are heuristic.

	.text


Sub_020575C0::
; Leaf function (calls nothing)
; arm at 0x020575C0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldrb     r0, [r0, #0xd0b]         ; 020575C0 0b0dd0e5
	lsl      r0, r0, #0x1e            ; 020575C4 000fa0e1
	lsr      r0, r0, #0x1e            ; 020575C8 200fa0e1
	cmp      r0, #1                   ; 020575CC 010050e3
	moveq    r0, #0x30000             ; 020575D0 0308a003
	movne    r0, #0x20000             ; 020575D4 0208a013
	bx       lr                       ; 020575D8 1eff2fe1


Sub_020575DC::
; Leaf function (calls nothing)
; arm at 0x020575DC, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldrb     r0, [r0, #0xd0b]         ; 020575DC 0b0dd0e5
	lsl      r0, r0, #0x1c            ; 020575E0 000ea0e1
	lsr      r0, r0, #0x1e            ; 020575E4 200fa0e1
	cmp      r0, #1                   ; 020575E8 010050e3
	moveq    r0, #0xc0000             ; 020575EC 0307a003
	movne    r0, #0x80000             ; 020575F0 0207a013
	bx       lr                       ; 020575F4 1eff2fe1


Sub_020575F8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020575F8, 0xE4 bytes
; calls: MiCpuCopy8, Thunk_02059FB4, WifiNet_02059F14
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020575F8 10402de9
	mov      r4, r2                   ; 020575FC 0240a0e1
	cmp      r1, #9                   ; 02057600 090051e3
	addls    pc, pc, r1, lsl #2       ; 02057604 01f18f90
	b        .loc_020576C8            ; 02057608 2e0000ea
.loc_0205760C:
	b        .loc_0205763C            ; 0205760C 0a0000ea
.loc_02057610:
	b        .loc_02057638            ; 02057610 080000ea
.loc_02057614:
	b        .loc_02057634            ; 02057614 060000ea
.loc_02057618:
	b        .loc_02057668            ; 02057618 120000ea
.loc_0205761C:
	b        .loc_02057664            ; 0205761C 100000ea
.loc_02057620:
	b        .loc_02057660            ; 02057620 0e0000ea
.loc_02057624:
	b        .loc_0205767C            ; 02057624 140000ea
.loc_02057628:
	b        .loc_020576A4            ; 02057628 1d0000ea
.loc_0205762C:
	b        .loc_020576C8            ; 0205762C 250000ea
.loc_02057630:
	b        .loc_020576C8            ; 02057630 240000ea
.loc_02057634:
	add      r0, r0, #0x100           ; 02057634 010c80e2
.loc_02057638:
	add      r0, r0, #0x100           ; 02057638 010c80e2
.loc_0205763C:
	ldrb     r2, [r0, #0xe6]          ; 0205763C e620d0e5
	add      r0, r0, #0x80            ; 02057640 800080e2
	add      r1, r4, #2               ; 02057644 021084e2
	lsl      r2, r2, #0x1e            ; 02057648 022fa0e1
	lsr      r3, r2, #0x1e            ; 0205764C 223fa0e1
	mov      r2, #0x10                ; 02057650 1020a0e3
.loc_02057654:
	strb     r3, [r4]                 ; 02057654 0030c4e5
	bl       MiCpuCopy8               ; 02057658 a8c2feeb
	b        .loc_020576C8            ; 0205765C 190000ea
.loc_02057660:
	add      r0, r0, #0x100           ; 02057660 010c80e2
.loc_02057664:
	add      r0, r0, #0x100           ; 02057664 010c80e2
.loc_02057668:
	mov      r3, #1                   ; 02057668 0130a0e3
	add      r0, r0, #0xd1            ; 0205766C d10080e2
	add      r1, r4, #2               ; 02057670 021084e2
	mov      r2, #5                   ; 02057674 0520a0e3
	b        .loc_02057654            ; 02057678 f5ffffea
.loc_0205767C:
	mov      r1, #2                   ; 0205767C 0210a0e3
	strb     r1, [r4]                 ; 02057680 0010c4e5
	ldrb     r1, [r0, #0xd13]         ; 02057684 131dd0e5
	add      r0, r0, #0x7c            ; 02057688 7c0080e2
	add      r2, r0, #0x400           ; 0205768C 012b80e2
	mov      r0, #0xc0                ; 02057690 c000a0e3
	mla      r0, r1, r0, r2           ; 02057694 912020e0
	add      r1, r4, #2               ; 02057698 021084e2
	bl       Thunk_02059FB4           ; 0205769C 440a00eb
	b        .loc_020576C8            ; 020576A0 080000ea
.loc_020576A4:
	mov      r1, #2                   ; 020576A4 0210a0e3
	strb     r1, [r4]                 ; 020576A8 0010c4e5
	ldrb     r1, [r0, #0xd13]         ; 020576AC 131dd0e5
	add      r0, r0, #0x7c            ; 020576B0 7c0080e2
	add      r2, r0, #0x400           ; 020576B4 012b80e2
	mov      r0, #0xc0                ; 020576B8 c000a0e3
	mla      r0, r1, r0, r2           ; 020576BC 912020e0
	add      r1, r4, #2               ; 020576C0 021084e2
	bl       WifiNet_02059F14         ; 020576C4 120a00eb
.loc_020576C8:
	ldrb     r0, [r4]                 ; 020576C8 0000d4e5
	cmp      r0, #0                   ; 020576CC 000050e3
	movne    r0, #1                   ; 020576D0 0100a013
	moveq    r0, #0                   ; 020576D4 0000a003
	pop      {r4, pc}                 ; 020576D8 1080bde8


Sub_020576DC::
; General logic (not yet identified)
; arm at 0x020576DC, 0x1C8 bytes
; calls: Memset_02007EC4, Sub_02057C24, Sub_0205F6F0, Thunk_0204DD40, Sub_02057CD8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020576DC f84f2de9
	mov      sl, r0                   ; 020576E0 00a0a0e1
	mov      sb, #1                   ; 020576E4 0190a0e3
	mov      r5, #0xcc                ; 020576E8 cc50a0e3
	ldr      r2, [sl]                 ; 020576EC 00209ae5
	mov      r0, sb                   ; 020576F0 0900a0e1
	mov      r1, r5                   ; 020576F4 0510a0e1
	blx      r2                       ; 020576F8 32ff2fe1
	ldr      r4, [pc, #0x198]         ; 020576FC 98419fe5
	mov      r1, r0                   ; 02057700 0010a0e1
	mov      r8, #0                   ; 02057704 0080a0e3
	mov      r0, r8                   ; 02057708 0800a0e1
	mov      r2, r5                   ; 0205770C 0520a0e1
	str      r1, [r4, #0xc]           ; 02057710 0c1084e5
	bl       Memset_02007EC4          ; 02057714 eac1feeb
	ldr      r3, [r4, #0xc]           ; 02057718 0c3094e5
	ldr      r1, [sl]                 ; 0205771C 00109ae5
	ldr      r7, [pc, #0x178]         ; 02057720 78719fe5
	str      r1, [r3]                 ; 02057724 001083e5
	ldr      r2, [sl, #4]             ; 02057728 04209ae5
	mov      r0, #0x10                ; 0205772C 1000a0e3
	str      r2, [r3, #4]             ; 02057730 042083e5
	strb     sb, [r3, #9]             ; 02057734 0990c3e5
	strb     sb, [r3, #0x16]          ; 02057738 1690c3e5
	mov      r1, r7                   ; 0205773C 0710a0e1
	strb     sb, [r3, #8]             ; 02057740 0890c3e5
	bl       Sub_02057C24             ; 02057744 360100eb
	mov      r6, #0x2300              ; 02057748 236ca0e3
	str      r0, [r4, #0x10]          ; 0205774C 100084e5
	mov      r0, #2                   ; 02057750 0200a0e3
	mov      r1, r6                   ; 02057754 0610a0e1
	bl       Sub_02057C24             ; 02057758 310100eb
	mov      r5, #0x58                ; 0205775C 5850a0e3
	str      r0, [r4]                 ; 02057760 000084e5
	mov      r0, #4                   ; 02057764 0400a0e3
	mov      r1, r5                   ; 02057768 0510a0e1
	bl       Sub_02057C24             ; 0205776C 2c0100eb
	mov      fp, #0xc                 ; 02057770 0cb0a0e3
	str      r0, [r4, #4]             ; 02057774 040084e5
	mov      r0, #8                   ; 02057778 0800a0e3
	mov      r1, fp                   ; 0205777C 0b10a0e1
	bl       Sub_02057C24             ; 02057780 270100eb
	str      r0, [r4, #8]             ; 02057784 080084e5
	ldr      r1, [r4, #0x10]          ; 02057788 101094e5
	mov      r2, r7                   ; 0205778C 0720a0e1
	mov      r0, r8                   ; 02057790 0800a0e1
	bl       Memset_02007EC4          ; 02057794 cac1feeb
	ldr      r1, [r4]                 ; 02057798 001094e5
	mov      r0, r8                   ; 0205779C 0800a0e1
	mov      r2, r6                   ; 020577A0 0620a0e1
	bl       Memset_02007EC4          ; 020577A4 c6c1feeb
	ldr      r1, [r4, #4]             ; 020577A8 041094e5
	mov      r2, r5                   ; 020577AC 0520a0e1
	mov      r0, r8                   ; 020577B0 0800a0e1
	bl       Memset_02007EC4          ; 020577B4 c2c1feeb
	ldr      r1, [r4, #8]             ; 020577B8 081094e5
	mov      r2, fp                   ; 020577BC 0b20a0e1
	mov      r0, r8                   ; 020577C0 0800a0e1
	bl       Memset_02007EC4          ; 020577C4 bec1feeb
	ldrb     r1, [sl, #8]             ; 020577C8 0810dae5
	ldr      r0, [r4, #0x10]          ; 020577CC 100094e5
	strb     r1, [r0, #0xd0a]         ; 020577D0 0a1dc0e5
	ldrb     r2, [r0, #0xd0b]         ; 020577D4 0b2dd0e5
	ldrb     r1, [sl, #9]             ; 020577D8 0910dae5
	bic      r2, r2, #3               ; 020577DC 0320c2e3
	and      r1, r1, #3               ; 020577E0 031001e2
	orr      r1, r2, r1               ; 020577E4 011082e1
	strb     r1, [r0, #0xd0b]         ; 020577E8 0b1dc0e5
	ldr      r1, [sl, #0xc]           ; 020577EC 0c109ae5
	str      r1, [r0, #0xd18]         ; 020577F0 181d80e5
	ldrb     r1, [sl, #0x10]          ; 020577F4 1010dae5
	strb     r1, [r0, #0xd1c]         ; 020577F8 1c1dc0e5
	ldr      r2, [r4, #8]             ; 020577FC 082094e5
	ldr      r1, [sl]                 ; 02057800 00109ae5
	str      r1, [r2]                 ; 02057804 001082e5
	ldr      r1, [sl, #4]             ; 02057808 04109ae5
	stmib    r2, {r1, r8}             ; 0205780C 020182e9
	ldrb     r2, [r0, #0xd0c]         ; 02057810 0c2dd0e5
	ldrb     r1, [sl, #0xa]           ; 02057814 0a10dae5
	bic      r2, r2, #0xf             ; 02057818 0f20c2e3
	and      r1, r1, #0xf             ; 0205781C 0f1001e2
	orr      r1, r2, r1               ; 02057820 011082e1
	strb     r1, [r0, #0xd0c]         ; 02057824 0c1dc0e5
	and      r1, r1, #0xff            ; 02057828 ff1001e2
	bic      r2, r1, #0x10            ; 0205782C 1020c1e3
	ldrb     r1, [sl, #0xb]           ; 02057830 0b10dae5
	lsl      r1, r1, #0x1c            ; 02057834 011ea0e1
	lsr      r1, r1, #0x1c            ; 02057838 211ea0e1
	lsl      r1, r1, #0x1f            ; 0205783C 811fa0e1
	orr      r1, r2, r1, lsr #27      ; 02057840 a11d82e1
	strb     r1, [r0, #0xd0c]         ; 02057844 0c1dc0e5
	and      r1, r1, #0xff            ; 02057848 ff1001e2
	bic      r2, r1, #0x20            ; 0205784C 2020c1e3
	ldrb     r1, [sl, #0xb]           ; 02057850 0b10dae5
	lsl      r1, r1, #0x18            ; 02057854 011ca0e1
	lsr      r1, r1, #0x1c            ; 02057858 211ea0e1
	lsl      r1, r1, #0x1f            ; 0205785C 811fa0e1
	orr      r1, r2, r1, lsr #26      ; 02057860 211d82e1
	strb     r1, [r0, #0xd0c]         ; 02057864 0c1dc0e5
	bl       Sub_0205F6F0             ; 02057868 a01f00eb
	ldr      r0, [r4]                 ; 0205786C 000094e5
	mov      r1, r6                   ; 02057870 0610a0e1
	bl       Thunk_0204DD40           ; 02057874 31d9ffeb
	cmp      r0, #1                   ; 02057878 010050e3
	beq      .loc_02057888            ; 0205787C 0100000a
	cmp      r0, #4                   ; 02057880 040050e3
	ble      .loc_02057894            ; 02057884 020000da
.loc_02057888:
	bl       Sub_02057CD8             ; 02057888 120100eb
	mov      r0, #0                   ; 0205788C 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02057890 f88fbde8
.loc_02057894:
	mov      r0, sb                   ; 02057894 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02057898 f88fbde8
	.word    0x02167144          ; 0205789C
	.word    0x00000D28          ; 020578A0


Sub_020578A4::
; Contains a loop
; arm at 0x020578A4, 0xEC bytes
; calls: Sub_02057EA8, Thunk_020580C4, Thunk_020580CC, Sub_0205A484, Sub_02057EC8, OsDisableIrq, Sub_020593C4, Sub_02057E48 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020578A4 38402de9
	bl       Sub_02057EA8             ; 020578A8 7e0100eb
	mov      r5, r0                   ; 020578AC 0050a0e1
	cmp      r5, #1                   ; 020578B0 010055e3
	bne      .loc_020578EC            ; 020578B4 0c00001a
	bl       Thunk_020580C4           ; 020578B8 010200eb
	cmp      r0, #0                   ; 020578BC 000050e3
	beq      .loc_020578E0            ; 020578C0 0600000a
	bl       Thunk_020580CC           ; 020578C4 000200eb
	cmp      r0, #0                   ; 020578C8 000050e3
	beq      .loc_020578D8            ; 020578CC 0100000a
	bl       Sub_0205A484             ; 020578D0 eb0a00eb
.loc_020578D4:
	b        .loc_02057950            ; 020578D4 1d0000ea
.loc_020578D8:
	mov      r0, #8                   ; 020578D8 0800a0e3
	b        .loc_020578E4            ; 020578DC 000000ea
.loc_020578E0:
	mov      r0, #7                   ; 020578E0 0700a0e3
.loc_020578E4:
	bl       Sub_02057EC8             ; 020578E4 770100eb
	b        .loc_0205794C            ; 020578E8 170000ea
.loc_020578EC:
	cmp      r5, #7                   ; 020578EC 070055e3
	bhs      .loc_02057914            ; 020578F0 0700002a
	bl       OsDisableIrq             ; 020578F4 7ebefeeb
	mov      r4, r0                   ; 020578F8 0040a0e1
	bl       Sub_020593C4             ; 020578FC b00600eb
	mov      r5, r0                   ; 02057900 0050a0e1
	bl       Sub_02057E48             ; 02057904 4f0100eb
	mov      r0, r4                   ; 02057908 0400a0e1
	bl       OsRestoreIrq             ; 0205790C 7dbefeeb
	b        .loc_02057954            ; 02057910 0f0000ea
.loc_02057914:
	cmp      r5, #9                   ; 02057914 090055e3
	bhs      .loc_02057924            ; 02057918 0100002a
	bl       WifiNet_020571A0         ; 0205791C 1ffeffeb
	b        .loc_020578D4            ; 02057920 ebffffea
.loc_02057924:
	cmp      r5, #0xa                 ; 02057924 0a0055e3
	bhs      .loc_02057934            ; 02057928 0100002a
	bl       Sub_020592F0             ; 0205792C 6f0600eb
	b        .loc_020578D4            ; 02057930 e7ffffea
.loc_02057934:
	cmp      r5, #0x10                ; 02057934 100055e3
	bhs      .loc_02057944            ; 02057938 0100002a
	bl       Sub_0205A50C             ; 0205793C f20a00eb
	b        .loc_020578D4            ; 02057940 e3ffffea
.loc_02057944:
	cmp      r5, #0x11                ; 02057944 110055e3
	bne      .loc_02057954            ; 02057948 0100001a
.loc_0205794C:
	bl       Sub_02058814             ; 0205794C b00300eb
.loc_02057950:
	mov      r5, r0                   ; 02057950 0050a0e1
.loc_02057954:
	mov      r0, r5                   ; 02057954 0500a0e1
	bl       Sub_02057E48             ; 02057958 3a0100eb
	cmp      r5, #0x10                ; 0205795C 100055e3
	bne      .loc_02057978            ; 02057960 0400001a
	bl       Sub_02058024             ; 02057964 ae0100eb
	mov      r4, r0                   ; 02057968 0040a0e1
	bl       Sub_02057FF0             ; 0205796C 9f0100eb
	mov      r0, r4                   ; 02057970 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02057974 3880bde8
.loc_02057978:
	cmp      r5, #0x12                ; 02057978 120055e3
	movne    r0, #0                   ; 0205797C 0000a013
	popne    {r3, r4, r5, pc}         ; 02057980 3880bd18
	bl       Sub_02057FF0             ; 02057984 990100eb
	mvn      r0, #0                   ; 02057988 0000e0e3
	pop      {r3, r4, r5, pc}         ; 0205798C 3880bde8


Sub_02057990::
; General logic (not yet identified)
; arm at 0x02057990, 0x6C bytes
; calls: Sub_02057EA8, Sub_02058838
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02057990 08402de9
	bl       Sub_02057EA8             ; 02057994 430100eb
	cmp      r0, #1                   ; 02057998 010050e3
	movls    r0, #0                   ; 0205799C 0000a093
	popls    {r3, pc}                 ; 020579A0 0880bd98
	cmp      r0, #7                   ; 020579A4 070050e3
	movlo    r0, #1                   ; 020579A8 0100a033
	poplo    {r3, pc}                 ; 020579AC 0880bd38
	cmp      r0, #9                   ; 020579B0 090050e3
	moveq    r0, #4                   ; 020579B4 0400a003
	popeq    {r3, pc}                 ; 020579B8 0880bd08
	cmp      r0, #0xa                 ; 020579BC 0a0050e3
	movlo    r0, #2                   ; 020579C0 0200a033
	poplo    {r3, pc}                 ; 020579C4 0880bd38
	cmp      r0, #0xb                 ; 020579C8 0b0050e3
	moveq    r0, #4                   ; 020579CC 0400a003
	popeq    {r3, pc}                 ; 020579D0 0880bd08
	cmp      r0, #0x10                ; 020579D4 100050e3
	movlo    r0, #3                   ; 020579D8 0300a033
	poplo    {r3, pc}                 ; 020579DC 0880bd38
	moveq    r0, #5                   ; 020579E0 0500a003
	popeq    {r3, pc}                 ; 020579E4 0880bd08
	cmp      r0, #0x11                ; 020579E8 110050e3
	moveq    r0, #4                   ; 020579EC 0400a003
	popeq    {r3, pc}                 ; 020579F0 0880bd08
	bl       Sub_02058838             ; 020579F4 8f0300eb
	pop      {r3, pc}                 ; 020579F8 0880bde8


Sub_020579FC::
; General logic (not yet identified)
; arm at 0x020579FC, 0x30 bytes
; calls: Sub_02057EA8
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 020579FC 10402de9
	mov      r4, #0xff                ; 02057A00 ff40a0e3
	bl       Sub_02057EA8             ; 02057A04 270100eb
	cmp      r0, #0xa                 ; 02057A08 0a0050e3
	blo      .loc_02057A20            ; 02057A0C 0300003a
	cmp      r0, #0x10                ; 02057A10 100050e3
	ldrls    r0, [pc, #0xc]           ; 02057A14 0c009f95
	ldrls    r0, [r0, #0xc]           ; 02057A18 0c009095
	ldrbls   r4, [r0, #0x17]          ; 02057A1C 1740d095
.loc_02057A20:
	mov      r0, r4                   ; 02057A20 0400a0e1
	pop      {r4, pc}                 ; 02057A24 1080bde8
	.word    0x02167144          ; 02057A28


Sub_02057A2C::
; General logic (not yet identified)
; arm at 0x02057A2C, 0x58 bytes
; calls: Sub_02057EA8, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02057A2C 38402de9
	mov      r5, r0                   ; 02057A30 0050a0e1
	mov      r4, #0                   ; 02057A34 0040a0e3
	bl       Sub_02057EA8             ; 02057A38 1a0100eb
	cmp      r0, #0xa                 ; 02057A3C 0a0050e3
	blo      .loc_02057A78            ; 02057A40 0c00003a
	cmp      r0, #0x10                ; 02057A44 100050e3
	bhi      .loc_02057A78            ; 02057A48 0a00008a
	ldr      r0, [pc, #0x2c]          ; 02057A4C 2c009fe5
	ldr      r2, [r0, #0xc]           ; 02057A50 0c2090e5
	ldrb     r0, [r2, #0x17]          ; 02057A54 1700d2e5
	cmp      r0, #4                   ; 02057A58 040050e3
	cmpne    r0, #8                   ; 02057A5C 08005013
	bne      .loc_02057A78            ; 02057A60 0400001a
	mov      r1, r5                   ; 02057A64 0510a0e1
	add      r0, r2, #0x18            ; 02057A68 180082e2
	mov      r2, #0xa                 ; 02057A6C 0a20a0e3
	bl       MiCpuCopy8               ; 02057A70 a2c1feeb
	mov      r4, #1                   ; 02057A74 0140a0e3
.loc_02057A78:
	mov      r0, r4                   ; 02057A78 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02057A7C 3880bde8
	.word    0x02167144          ; 02057A80


Sub_02057A84::
; General logic (not yet identified)
; arm at 0x02057A84, 0x3C bytes
; calls: Sub_02057EA8, Sub_02057CD8, Sub_02057048, Sub_02057E48
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02057A84 08402de9
	bl       Sub_02057EA8             ; 02057A88 060100eb
	strb     r0, [sp]                 ; 02057A8C 0000cde5
	ands     r0, r0, #0xff            ; 02057A90 ff0010e2
	cmpne    r0, #0x12                ; 02057A94 12005013
	bne      .loc_02057AA8            ; 02057A98 0200001a
	bl       Sub_02057CD8             ; 02057A9C 8d0000eb
	mov      r0, #1                   ; 02057AA0 0100a0e3
	pop      {r3, pc}                 ; 02057AA4 0880bde8
.loc_02057AA8:
	add      r0, sp, #0               ; 02057AA8 00008de2
	bl       Sub_02057048             ; 02057AAC 65fdffeb
	ldrb     r0, [sp]                 ; 02057AB0 0000dde5
	bl       Sub_02057E48             ; 02057AB4 e30000eb
	mov      r0, #0                   ; 02057AB8 0000a0e3
	pop      {r3, pc}                 ; 02057ABC 0880bde8


Sub_02057AC0::
; General logic (not yet identified)
; arm at 0x02057AC0, 0x68 bytes
; calls: Sub_02057E00, MiCpuCopy8, MiCpuFill8, Sub_02057B28
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02057AC0 f8402de9
	mov      r7, r0                   ; 02057AC4 0070a0e1
	mov      r0, #1                   ; 02057AC8 0100a0e3
	mov      r6, r1                   ; 02057ACC 0160a0e1
	mov      r5, r2                   ; 02057AD0 0250a0e1
	bl       Sub_02057E00             ; 02057AD4 c90000eb
	mov      r4, r0                   ; 02057AD8 0040a0e1
	mov      r0, #0x10                ; 02057ADC 1000a0e3
	bl       Sub_02057E00             ; 02057AE0 c60000eb
	ldr      r0, [sp, #0x18]          ; 02057AE4 18009de5
	mov      r2, #0xa                 ; 02057AE8 0a20a0e3
	cmp      r0, #0                   ; 02057AEC 000050e3
	beq      .loc_02057B00            ; 02057AF0 0200000a
	add      r1, r4, #0x18            ; 02057AF4 181084e2
	bl       MiCpuCopy8               ; 02057AF8 80c1feeb
	b        .loc_02057B0C            ; 02057AFC 020000ea
.loc_02057B00:
	add      r0, r4, #0x18            ; 02057B00 180084e2
	mov      r1, #0                   ; 02057B04 0010a0e3
	bl       MiCpuFill8               ; 02057B08 1ec1feeb
.loc_02057B0C:
	ldr      r3, [sp, #0x1c]          ; 02057B0C 1c309de5
	mov      r0, r7                   ; 02057B10 0700a0e1
	mov      r1, r6                   ; 02057B14 0610a0e1
	mov      r2, r5                   ; 02057B18 0520a0e1
	strb     r3, [r4, #0x22]          ; 02057B1C 2230c4e5
	bl       Sub_02057B28             ; 02057B20 000000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02057B24 f880bde8


Sub_02057B28::
; Contains a loop
; arm at 0x02057B28, 0xB4 bytes
; calls: Sub_02057E00, MiCpuFill8, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02057B28 f0412de9
	mov      r8, r0                   ; 02057B2C 0080a0e1
	mov      r0, #0x10                ; 02057B30 1000a0e3
	mov      r7, r1                   ; 02057B34 0170a0e1
	mov      r6, r2                   ; 02057B38 0260a0e1
	bl       Sub_02057E00             ; 02057B3C af0000eb
	mov      r4, r0                   ; 02057B40 0040a0e1
	ldrb     r2, [r4, #0xd0c]         ; 02057B44 0c2dd4e5
	mov      r5, #0                   ; 02057B48 0050a0e3
	mov      r1, r5                   ; 02057B4C 0510a0e1
	bic      r2, r2, #0xf             ; 02057B50 0f20c2e3
	orr      r3, r2, #1               ; 02057B54 013082e3
	mov      r2, #0xf0                ; 02057B58 f020a0e3
	strb     r3, [r4, #0xd0c]         ; 02057B5C 0c3dc4e5
	bl       MiCpuFill8               ; 02057B60 08c1feeb
.loc_02057B64:
	ldrb     r1, [r8, r5]             ; 02057B64 0510d8e7
	cmp      r1, #0                   ; 02057B68 000051e3
	beq      .loc_02057B84            ; 02057B6C 0400000a
	add      r0, r4, r5               ; 02057B70 050084e0
	add      r5, r5, #1               ; 02057B74 015085e2
	strb     r1, [r0, #0x40]          ; 02057B78 4010c0e5
	cmp      r5, #0x20                ; 02057B7C 200055e3
	blt      .loc_02057B64            ; 02057B80 f7ffffba
.loc_02057B84:
	cmp      r7, #0                   ; 02057B84 000057e3
	cmpne    r6, #0                   ; 02057B88 00005613
	ldrbeq   r0, [r4, #0xe6]          ; 02057B8C e600d405
	biceq    r0, r0, #3               ; 02057B90 0300c003
	strbeq   r0, [r4, #0xe6]          ; 02057B94 e600c405
	popeq    {r4, r5, r6, r7, r8, pc} ; 02057B98 f081bd08
	cmp      r6, #1                   ; 02057B9C 010056e3
	moveq    r2, #5                   ; 02057BA0 0520a003
	beq      .loc_02057BB4            ; 02057BA4 0200000a
	mov      r2, #0xd                 ; 02057BA8 0d20a0e3
	cmp      r6, #2                   ; 02057BAC 020056e3
	movne    r2, #0x10                ; 02057BB0 1020a013
.loc_02057BB4:
	mov      r0, r7                   ; 02057BB4 0700a0e1
	add      r1, r4, #0x80            ; 02057BB8 801084e2
	bl       MiCpuCopy8               ; 02057BBC 4fc1feeb
	ldrb     r1, [r4, #0xe6]          ; 02057BC0 e610d4e5
	and      r0, r6, #0xff            ; 02057BC4 ff0006e2
	and      r0, r0, #3               ; 02057BC8 030000e2
	bic      r1, r1, #3               ; 02057BCC 0310c1e3
	orr      r0, r1, r0               ; 02057BD0 000081e1
	strb     r0, [r4, #0xe6]          ; 02057BD4 e600c4e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02057BD8 f081bde8


Sub_02057BDC::
; General logic (not yet identified)
; arm at 0x02057BDC, 0x2C bytes
; calls: Sub_02057E00, Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02057BDC 38402de9
	mov      r5, r0                   ; 02057BE0 0050a0e1
	mov      r0, #0x10                ; 02057BE4 1000a0e3
	mov      r4, r1                   ; 02057BE8 0140a0e1
	bl       Sub_02057E00             ; 02057BEC 830000eb
	mov      r1, r0                   ; 02057BF0 0010a0e1
	mov      r0, r4                   ; 02057BF4 0400a0e1
	add      r1, r1, r5, lsl #8       ; 02057BF8 051481e0
	mov      r2, #0xf0                ; 02057BFC f020a0e3
	bl       Memcpy_02007ED8          ; 02057C00 b4c0feeb
	pop      {r3, r4, r5, pc}         ; 02057C04 3880bde8


Sub_02057C08::
; General logic (not yet identified)
; arm at 0x02057C08, 0x1C bytes
; calls: Sub_02057E00
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02057C08 08402de9
	mov      r0, #0x10                ; 02057C0C 1000a0e3
	bl       Sub_02057E00             ; 02057C10 7a0000eb
	ldrb     r1, [r0, #0xd0c]         ; 02057C14 0c1dd0e5
	bic      r1, r1, #0x80            ; 02057C18 8010c1e3
	strb     r1, [r0, #0xd0c]         ; 02057C1C 0c1dc0e5
	pop      {r3, pc}                 ; 02057C20 0880bde8


Sub_02057C24::
; General logic (not yet identified)
; arm at 0x02057C24, 0x48 bytes
; calls: Sub_02057E00
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02057C24 70402de9
	mov      r4, #1                   ; 02057C28 0140a0e3
	mov      r6, r0                   ; 02057C2C 0060a0e1
	mov      r0, r4                   ; 02057C30 0400a0e1
	mov      r5, r1                   ; 02057C34 0150a0e1
	bl       Sub_02057E00             ; 02057C38 700000eb
	ldrb     r2, [r0, #8]             ; 02057C3C 0820d0e5
	tst      r2, r6                   ; 02057C40 060012e1
	movne    r0, #0                   ; 02057C44 0000a013
	popne    {r4, r5, r6, pc}         ; 02057C48 7080bd18
	and      r1, r6, #0xff            ; 02057C4C ff1006e2
	orr      r1, r2, r1               ; 02057C50 011082e1
	strb     r1, [r0, #8]             ; 02057C54 0810c0e5
	ldr      r2, [r0]                 ; 02057C58 002090e5
	mov      r0, r4                   ; 02057C5C 0400a0e1
	mov      r1, r5                   ; 02057C60 0510a0e1
	blx      r2                       ; 02057C64 32ff2fe1
	pop      {r4, r5, r6, pc}         ; 02057C68 7080bde8


Sub_02057C6C::
; General logic (not yet identified)
; arm at 0x02057C6C, 0x6C bytes
; calls: Sub_02057E00
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02057C6C f8402de9
	mov      r4, #1                   ; 02057C70 0140a0e3
	mov      r7, r0                   ; 02057C74 0070a0e1
	mov      r0, r4                   ; 02057C78 0400a0e1
	mov      r6, r1                   ; 02057C7C 0160a0e1
	mov      r5, r2                   ; 02057C80 0250a0e1
	bl       Sub_02057E00             ; 02057C84 5d0000eb
	cmp      r0, #0                   ; 02057C88 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02057C8C f880bd08
	ldrb     r2, [r0, #8]             ; 02057C90 0820d0e5
	tst      r2, r7                   ; 02057C94 070012e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02057C98 f880bd08
	mvn      r1, r7                   ; 02057C9C 0710e0e1
	and      r1, r1, #0xff            ; 02057CA0 ff1001e2
	and      r1, r2, r1               ; 02057CA4 011002e0
	strb     r1, [r0, #8]             ; 02057CA8 0810c0e5
	ldr      r3, [r0, #4]             ; 02057CAC 043090e5
	mov      r0, r4                   ; 02057CB0 0400a0e1
	mov      r1, r6                   ; 02057CB4 0610a0e1
	mov      r2, r5                   ; 02057CB8 0520a0e1
	blx      r3                       ; 02057CBC 33ff2fe1
	cmp      r7, #1                   ; 02057CC0 010057e3
	ldreq    r0, [pc, #8]             ; 02057CC4 08009f05
	moveq    r1, #0                   ; 02057CC8 0010a003
	streq    r1, [r0, #0xc]           ; 02057CCC 0c108005
	pop      {r3, r4, r5, r6, r7, pc} ; 02057CD0 f880bde8
	.word    0x02167144          ; 02057CD4


Sub_02057CD8::
; General logic (not yet identified)
; arm at 0x02057CD8, 0x128 bytes
; calls: Sub_02057E00
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02057CD8 38402de9
	mov      r5, #1                   ; 02057CDC 0150a0e3
	mov      r0, r5                   ; 02057CE0 0500a0e1
	bl       Sub_02057E00             ; 02057CE4 450000eb
	movs     r4, r0                   ; 02057CE8 0040b0e1
	popeq    {r3, r4, r5, pc}         ; 02057CEC 3880bd08
	ldrb     r0, [r4, #8]             ; 02057CF0 0800d4e5
	tst      r0, #0x10                ; 02057CF4 100010e3
	beq      .loc_02057D24            ; 02057CF8 0900000a
	mov      r0, #0x10                ; 02057CFC 1000a0e3
	bl       Sub_02057E00             ; 02057D00 3e0000eb
	ldrb     r3, [r4, #8]             ; 02057D04 0830d4e5
	mov      r1, r0                   ; 02057D08 0010a0e1
	ldr      r2, [pc, #0xe4]          ; 02057D0C e4209fe5
	and      r0, r3, #0xef            ; 02057D10 ef0003e2
	strb     r0, [r4, #8]             ; 02057D14 0800c4e5
	ldr      r3, [r4, #4]             ; 02057D18 043094e5
	mov      r0, r5                   ; 02057D1C 0500a0e1
	blx      r3                       ; 02057D20 33ff2fe1
.loc_02057D24:
	ldrb     r0, [r4, #8]             ; 02057D24 0800d4e5
	tst      r0, #8                   ; 02057D28 080010e3
	beq      .loc_02057D58            ; 02057D2C 0900000a
	mov      r0, #8                   ; 02057D30 0800a0e3
	bl       Sub_02057E00             ; 02057D34 310000eb
	ldrb     r2, [r4, #8]             ; 02057D38 0820d4e5
	mov      r1, r0                   ; 02057D3C 0010a0e1
	mov      r0, #1                   ; 02057D40 0100a0e3
	and      r2, r2, #0xf7            ; 02057D44 f72002e2
	strb     r2, [r4, #8]             ; 02057D48 0820c4e5
	ldr      r3, [r4, #4]             ; 02057D4C 043094e5
	mov      r2, #0xc                 ; 02057D50 0c20a0e3
	blx      r3                       ; 02057D54 33ff2fe1
.loc_02057D58:
	ldrb     r0, [r4, #8]             ; 02057D58 0800d4e5
	tst      r0, #4                   ; 02057D5C 040010e3
	beq      .loc_02057D8C            ; 02057D60 0900000a
	mov      r0, #4                   ; 02057D64 0400a0e3
	bl       Sub_02057E00             ; 02057D68 240000eb
	ldrb     r2, [r4, #8]             ; 02057D6C 0820d4e5
	mov      r1, r0                   ; 02057D70 0010a0e1
	mov      r0, #1                   ; 02057D74 0100a0e3
	and      r2, r2, #0xfb            ; 02057D78 fb2002e2
	strb     r2, [r4, #8]             ; 02057D7C 0820c4e5
	ldr      r3, [r4, #4]             ; 02057D80 043094e5
	mov      r2, #0x58                ; 02057D84 5820a0e3
	blx      r3                       ; 02057D88 33ff2fe1
.loc_02057D8C:
	ldrb     r0, [r4, #8]             ; 02057D8C 0800d4e5
	tst      r0, #2                   ; 02057D90 020010e3
	beq      .loc_02057DC0            ; 02057D94 0900000a
	mov      r0, #2                   ; 02057D98 0200a0e3
	bl       Sub_02057E00             ; 02057D9C 170000eb
	ldrb     r2, [r4, #8]             ; 02057DA0 0820d4e5
	mov      r1, r0                   ; 02057DA4 0010a0e1
	mov      r0, #1                   ; 02057DA8 0100a0e3
	and      r2, r2, #0xfd            ; 02057DAC fd2002e2
	strb     r2, [r4, #8]             ; 02057DB0 0820c4e5
	ldr      r3, [r4, #4]             ; 02057DB4 043094e5
	mov      r2, #0x2300              ; 02057DB8 232ca0e3
	blx      r3                       ; 02057DBC 33ff2fe1
.loc_02057DC0:
	ldrb     r0, [r4, #8]             ; 02057DC0 0800d4e5
	tst      r0, #1                   ; 02057DC4 010010e3
	popeq    {r3, r4, r5, pc}         ; 02057DC8 3880bd08
	and      r0, r0, #0xfe            ; 02057DCC fe0000e2
	strb     r0, [r4, #8]             ; 02057DD0 0800c4e5
	ldr      r3, [r4, #4]             ; 02057DD4 043094e5
	mov      r1, r4                   ; 02057DD8 0410a0e1
	mov      r0, #1                   ; 02057DDC 0100a0e3
	mov      r2, #0xcc                ; 02057DE0 cc20a0e3
	blx      r3                       ; 02057DE4 33ff2fe1
	ldr      r0, [pc, #0xc]           ; 02057DE8 0c009fe5
	mov      r1, #0                   ; 02057DEC 0010a0e3
	str      r1, [r0, #0xc]           ; 02057DF0 0c1080e5
	pop      {r3, r4, r5, pc}         ; 02057DF4 3880bde8
	.word    0x00000D28          ; 02057DF8
	.word    0x02167144          ; 02057DFC


Sub_02057E00::
; Leaf function (calls nothing)
; arm at 0x02057E00, 0x48 bytes
; called from 31 known site(s)
	.arm
	ldr      r1, [pc, #0x3c]          ; 02057E00 3c109fe5
	tst      r0, #1                   ; 02057E04 010010e3
	ldrne    r0, [r1, #0xc]           ; 02057E08 0c009115
	bxne     lr                       ; 02057E0C 1eff2f11
	tst      r0, #2                   ; 02057E10 020010e3
	ldrne    r0, [r1]                 ; 02057E14 00009115
	bxne     lr                       ; 02057E18 1eff2f11
	tst      r0, #4                   ; 02057E1C 040010e3
	ldrne    r0, [r1, #4]             ; 02057E20 04009115
	bxne     lr                       ; 02057E24 1eff2f11
	tst      r0, #8                   ; 02057E28 080010e3
	ldrne    r0, [r1, #8]             ; 02057E2C 08009115
	bxne     lr                       ; 02057E30 1eff2f11
	tst      r0, #0x10                ; 02057E34 100010e3
	ldrne    r0, [r1, #0x10]          ; 02057E38 10009115
	moveq    r0, #0                   ; 02057E3C 0000a003
	bx       lr                       ; 02057E40 1eff2fe1
	.word    0x02167144          ; 02057E44


Sub_02057E48::
; General logic (not yet identified)
; arm at 0x02057E48, 0x60 bytes
; calls: Sub_02057E00, Sub_02057FE0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02057E48 70402de9
	mov      r6, r0                   ; 02057E4C 0060a0e1
	mov      r0, #1                   ; 02057E50 0100a0e3
	bl       Sub_02057E00             ; 02057E54 e9ffffeb
	mov      r5, r0                   ; 02057E58 0050a0e1
	mov      r0, #0x10                ; 02057E5C 1000a0e3
	bl       Sub_02057E00             ; 02057E60 e6ffffeb
	mov      r4, r0                   ; 02057E64 0040a0e1
	strb     r6, [r5, #9]             ; 02057E68 0960c5e5
	cmp      r6, #0x10                ; 02057E6C 100056e3
	pophs    {r4, r5, r6, pc}         ; 02057E70 7080bd28
	ldrb     r0, [r5, #0x16]          ; 02057E74 1600d5e5
	cmp      r6, r0                   ; 02057E78 000056e1
	strbhi   r6, [r5, #0x16]          ; 02057E7C 1660c585
	cmphi    r6, #7                   ; 02057E80 07005683
	popls    {r4, r5, r6, pc}         ; 02057E84 7080bd98
	ldrb     r0, [r4, #0xd0d]         ; 02057E88 0d0dd4e5
	bl       Sub_02057FE0             ; 02057E8C 530000eb
	strb     r0, [r5, #0x15]          ; 02057E90 1500c5e5
	ldrb     r0, [r4, #0xd13]         ; 02057E94 130dd4e5
	add      r0, r4, r0, lsl #2       ; 02057E98 000184e0
	ldrb     r0, [r0, #0x444]         ; 02057E9C 4404d0e5
	strb     r0, [r5, #0x14]          ; 02057EA0 1400c5e5
	pop      {r4, r5, r6, pc}         ; 02057EA4 7080bde8


Sub_02057EA8::
; Leaf function (calls nothing)
; arm at 0x02057EA8, 0x20 bytes
; called from 10 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02057EA8 14009fe5
	ldr      r0, [r0, #0xc]           ; 02057EAC 0c0090e5
	cmp      r0, #0                   ; 02057EB0 000050e3
	ldrbne   r0, [r0, #9]             ; 02057EB4 0900d015
	moveq    r0, #0                   ; 02057EB8 0000a003
	and      r0, r0, #0xff            ; 02057EBC ff0000e2
	bx       lr                       ; 02057EC0 1eff2fe1
	.word    0x02167144          ; 02057EC4


Sub_02057EC8::
; General logic (not yet identified)
; arm at 0x02057EC8, 0x24 bytes
; calls: Sub_02057E00, Sub_02057EA8
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02057EC8 38402de9
	mov      r5, r0                   ; 02057ECC 0050a0e1
	mov      r0, #1                   ; 02057ED0 0100a0e3
	bl       Sub_02057E00             ; 02057ED4 c9ffffeb
	mov      r4, r0                   ; 02057ED8 0040a0e1
	str      r5, [r4, #0xc]           ; 02057EDC 0c5084e5
	bl       Sub_02057EA8             ; 02057EE0 f0ffffeb
	strb     r0, [r4, #0xa]           ; 02057EE4 0a00c4e5
	pop      {r3, r4, r5, pc}         ; 02057EE8 3880bde8


Sub_02057EEC::
; Leaf function (calls nothing)
; arm at 0x02057EEC, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02057EEC 08009fe5
	ldr      r0, [r0, #0xc]           ; 02057EF0 0c0090e5
	ldr      r0, [r0, #0xc]           ; 02057EF4 0c0090e5
	bx       lr                       ; 02057EF8 1eff2fe1
	.word    0x02167144          ; 02057EFC


Sub_02057F00::
; Contains a loop
; arm at 0x02057F00, 0xA0 bytes
; calls: Sub_02057FE0, Sub_0204F124, DcacheInvalidateRange, WifiNet_02059F40, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02057F00 38402de9
	ldr      r1, [pc, #0x90]          ; 02057F04 90109fe5
	ldr      r1, [r1, #0xc]           ; 02057F08 0c1091e5
	ldrb     r2, [r1, #0x22]          ; 02057F0C 2220d1e5
	cmp      r2, #0                   ; 02057F10 000052e3
	bne      .loc_02057F20            ; 02057F14 0100001a
	bl       Sub_02057FE0             ; 02057F18 300000eb
	mov      r2, r0                   ; 02057F1C 0020a0e1
.loc_02057F20:
	ldr      r4, [pc, #0x74]          ; 02057F20 74409fe5
	mov      r0, #0                   ; 02057F24 0000a0e3
	ldr      r1, [r4, #0xc]           ; 02057F28 0c1094e5
	strb     r2, [r1, #0x17]          ; 02057F2C 1720c1e5
	bl       Sub_0204F124             ; 02057F30 7bdcffeb
	movs     r5, r0                   ; 02057F34 0050b0e1
	beq      .loc_02057F54            ; 02057F38 0500000a
	mov      r1, #0x20                ; 02057F3C 2010a0e3
	bl       DcacheInvalidateRange    ; 02057F40 75b8feeb
	ldr      r1, [r4, #0xc]           ; 02057F44 0c1094e5
	mov      r0, r5                   ; 02057F48 0500a0e1
	add      r1, r1, #0x18            ; 02057F4C 181081e2
	bl       WifiNet_02059F40         ; 02057F50 fa0700eb
.loc_02057F54:
	ldr      r0, [pc, #0x40]          ; 02057F54 40009fe5
	mov      r1, #0                   ; 02057F58 0010a0e3
	ldr      r2, [r0, #0xc]           ; 02057F5C 0c2090e5
.loc_02057F60:
	add      r0, r2, r1               ; 02057F60 010082e0
	ldrsb    r0, [r0, #0x18]          ; 02057F64 d801d0e1
	cmp      r0, #0x20                ; 02057F68 200050e3
	blt      .loc_02057F78            ; 02057F6C 010000ba
	cmp      r0, #0x7e                ; 02057F70 7e0050e3
	ble      .loc_02057F8C            ; 02057F74 040000da
.loc_02057F78:
	add      r0, r2, #0x18            ; 02057F78 180082e2
	mov      r1, #0                   ; 02057F7C 0010a0e3
	mov      r2, #0xa                 ; 02057F80 0a20a0e3
	bl       MiCpuFill8               ; 02057F84 ffbffeeb
	pop      {r3, r4, r5, pc}         ; 02057F88 3880bde8
.loc_02057F8C:
	add      r1, r1, #1               ; 02057F8C 011081e2
	cmp      r1, #0xa                 ; 02057F90 0a0051e3
	blt      .loc_02057F60            ; 02057F94 f1ffffba
	pop      {r3, r4, r5, pc}         ; 02057F98 3880bde8
	.word    0x02167144          ; 02057F9C


Sub_02057FA0::
; General logic (not yet identified)
; arm at 0x02057FA0, 0x40 bytes
; calls: Sub_02057E00, Sub_02057FE0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02057FA0 70402de9
	mov      r6, r0                   ; 02057FA4 0060a0e1
	mov      r0, #1                   ; 02057FA8 0100a0e3
	bl       Sub_02057E00             ; 02057FAC 93ffffeb
	mov      r5, r0                   ; 02057FB0 0050a0e1
	mov      r0, #0x10                ; 02057FB4 1000a0e3
	bl       Sub_02057E00             ; 02057FB8 90ffffeb
	mov      r4, r0                   ; 02057FBC 0040a0e1
	mov      r0, r6                   ; 02057FC0 0600a0e1
	bl       Sub_02057FE0             ; 02057FC4 050000eb
	add      r0, r4, r0, lsl #8       ; 02057FC8 000484e0
	ldrb     r0, [r0, #0xe6]          ; 02057FCC e600d0e5
	lsl      r0, r0, #0x1e            ; 02057FD0 000fa0e1
	lsr      r0, r0, #0x1e            ; 02057FD4 200fa0e1
	strb     r0, [r5, #0x23]          ; 02057FD8 2300c5e5
	pop      {r4, r5, r6, pc}         ; 02057FDC 7080bde8


Sub_02057FE0::
; Leaf function (calls nothing)
; arm at 0x02057FE0, 0x10 bytes
; called from 6 known site(s)
	.arm
	cmp      r0, #2                   ; 02057FE0 020050e3
	subhi    r0, r0, #3               ; 02057FE4 03004082
	andhi    r0, r0, #0xff            ; 02057FE8 ff000082
	bx       lr                       ; 02057FEC 1eff2fe1


Sub_02057FF0::
; General logic (not yet identified)
; arm at 0x02057FF0, 0x34 bytes
; calls: Sub_02057C6C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02057FF0 38402de9
	ldr      r4, [pc, #0x24]          ; 02057FF4 24409fe5
	mov      r5, #8                   ; 02057FF8 0850a0e3
	ldr      r1, [r4, #8]             ; 02057FFC 081094e5
	mov      r0, r5                   ; 02058000 0500a0e1
	mov      r2, #0xc                 ; 02058004 0c20a0e3
	bl       Sub_02057C6C             ; 02058008 17ffffeb
	ldr      r1, [r4, #0x10]          ; 0205800C 101094e5
	add      r2, r5, #0xd20           ; 02058010 d22e85e2
	mov      r0, #0x10                ; 02058014 1000a0e3
	bl       Sub_02057C6C             ; 02058018 13ffffeb
	pop      {r3, r4, r5, pc}         ; 0205801C 3880bde8
	.word    0x02167144          ; 02058020


Sub_02058024::
; Uses multiply instructions
; Contains a loop
; arm at 0x02058024, 0xA0 bytes
; calls: Strlen_0201EC70
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02058024 f0472de9
	ldr      r0, [pc, #0x90]          ; 02058028 90009fe5
	mov      r1, #0xc0                ; 0205802C c010a0e3
	ldr      r8, [r0, #0x10]          ; 02058030 108090e5
	ldrb     r7, [r8, #0xd13]         ; 02058034 137dd8e5
	ldrb     r2, [r8, #0xd0d]         ; 02058038 0d2dd8e5
	add      r0, r8, #0x74            ; 0205803C 740088e2
	smulbb   r4, r7, r1               ; 02058040 870164e1
	add      r5, r0, #0x400           ; 02058044 015b80e2
	cmp      r2, #6                   ; 02058048 060052e3
	movhs    r0, #1                   ; 0205804C 0100a023
	pophs    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02058050 f087bd28
	ldrb     sb, [r8, #0xd12]         ; 02058054 129dd8e5
	mov      r6, #0                   ; 02058058 0060a0e3
	cmp      sb, #0                   ; 0205805C 000059e3
	bls      .loc_020580B8            ; 02058060 1400009a
	mov      sl, r1                   ; 02058064 01a0a0e1
.loc_02058068:
	cmp      r6, r7                   ; 02058068 070056e1
	beq      .loc_020580A8            ; 0205806C 0d00000a
	add      r0, r8, r6, lsl #2       ; 02058070 060188e0
	ldrb     r0, [r0, #0x445]         ; 02058074 4504d0e5
	cmp      r0, #6                   ; 02058078 060050e3
	bhs      .loc_020580A8            ; 0205807C 0900002a
	mul      r1, r6, sl               ; 02058080 960a01e0
	add      r0, r8, r1               ; 02058084 010088e0
	add      r0, r0, #0x400           ; 02058088 010b80e2
	ldrh     r2, [r0, #0x7a]          ; 0205808C ba27d0e1
	add      r0, r5, r4               ; 02058090 040085e0
	add      r1, r5, r1               ; 02058094 011085e0
	bl       Strlen_0201EC70          ; 02058098 f41affeb
	cmp      r0, #0                   ; 0205809C 000050e3
	moveq    r0, #2                   ; 020580A0 0200a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020580A4 f087bd08
.loc_020580A8:
	add      r0, r6, #1               ; 020580A8 010086e2
	and      r6, r0, #0xff            ; 020580AC ff6000e2
	cmp      r6, sb                   ; 020580B0 090056e1
	blo      .loc_02058068            ; 020580B4 ebffff3a
.loc_020580B8:
	mov      r0, #1                   ; 020580B8 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020580BC f087bde8
	.word    0x02167144          ; 020580C0


Thunk_020580C4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020580C4, 0x8 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #1                   ; 020580C4 0100a0e3
	bx       lr                       ; 020580C8 1eff2fe1


Thunk_020580CC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020580CC, 0x8 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #1                   ; 020580CC 0100a0e3
	bx       lr                       ; 020580D0 1eff2fe1


Sub_020580D4::
; General logic (not yet identified)
; arm at 0x020580D4, 0x64 bytes
; calls: MiCpuFill8, Thunk_0207412C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020580D4 f0412de9
	ldr      r4, [pc, #0x54]          ; 020580D8 54409fe5
	mov      r8, r0                   ; 020580DC 0080a0e1
	ldr      r2, [r4, #4]             ; 020580E0 042094e5
	mov      r7, r1                   ; 020580E4 0170a0e1
	mov      r6, r3                   ; 020580E8 0360a0e1
	cmp      r2, #0                   ; 020580EC 000052e3
	popne    {r4, r5, r6, r7, r8, pc} ; 020580F0 f081bd18
	mov      r5, #0                   ; 020580F4 0050a0e3
	mov      r1, r5                   ; 020580F8 0510a0e1
	mov      r2, #0x68                ; 020580FC 6820a0e3
	bl       MiCpuFill8               ; 02058100 a0bffeeb
	mov      r1, #1                   ; 02058104 0110a0e3
	mov      r0, r6                   ; 02058108 0600a0e1
	strh     r7, [r8, #8]             ; 0205810C b870c8e1
	strh     r1, [r8, #0xa]           ; 02058110 ba10c8e1
	strh     r1, [r8, #4]             ; 02058114 b410c8e1
	strh     r5, [r8, #6]             ; 02058118 b650c8e1
	strb     r5, [r8, #0x11]          ; 0205811C 1150c8e5
	str      r5, [r8, #0x14]          ; 02058120 145088e5
	strb     r5, [r8, #0x10]          ; 02058124 1050c8e5
	str      r8, [r4, #4]             ; 02058128 048084e5
	bl       Thunk_0207412C           ; 0205812C fe6f00eb
	pop      {r4, r5, r6, r7, r8, pc} ; 02058130 f081bde8
	.word    0x02167158          ; 02058134


Sub_02058138::
; Leaf function (calls nothing)
; arm at 0x02058138, 0x18 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #0xc]           ; 02058138 0cc09fe5
	mov      r1, #3                   ; 0205813C 0310a0e3
	mov      r2, #1                   ; 02058140 0120a0e3
	mov      r3, #0x14                ; 02058144 1430a0e3
	bx       ip                       ; 02058148 1cff2fe1
	; func pointer -> Sub_020580D4
	.word    0x020580D4          ; 0205814C


Sub_02058150::
; Leaf function (calls nothing)
; arm at 0x02058150, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 02058150 0c109fe5
	ldr      r1, [r1, #4]             ; 02058154 041091e5
	cmp      r1, #0                   ; 02058158 000051e3
	cmpne    r0, #0x10c0              ; 0205815C 430d5013
	bx       lr                       ; 02058160 1eff2fe1
	.word    0x02167158          ; 02058164


Sub_02058168::
; General logic (not yet identified)
; arm at 0x02058168, 0xC4 bytes
; calls: MiCpuFill8, Sub_020576DC, Sub_020610DC
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02058168 30402de9
	sub      sp, sp, #0x14            ; 0205816C 14d04de2
	ldr      r4, [pc, #0xa4]          ; 02058170 a4409fe5
	ldr      r0, [r4, #4]             ; 02058174 040094e5
	cmp      r0, #0                   ; 02058178 000050e3
	beq      .loc_02058208            ; 0205817C 2100000a
	ldrh     r0, [r0, #4]             ; 02058180 b400d0e1
	cmp      r0, #1                   ; 02058184 010050e3
	addne    sp, sp, #0x14            ; 02058188 14d08d12
	popne    {r4, r5, pc}             ; 0205818C 3080bd18
	add      r5, sp, #0               ; 02058190 00508de2
	mov      r1, #0                   ; 02058194 0010a0e3
	mov      r0, r5                   ; 02058198 0500a0e1
	mov      r2, #0x14                ; 0205819C 1420a0e3
	bl       MiCpuFill8               ; 020581A0 78bffeeb
	ldr      ip, [r4, #4]             ; 020581A4 04c094e5
	; func pointer
	ldr      r3, [pc, #0x70]          ; 020581A8 70309fe5
	ldrh     r1, [ip, #8]             ; 020581AC b810dce1
	; func pointer
	ldr      r2, [pc, #0x6c]          ; 020581B0 6c209fe5
	mov      r0, r5                   ; 020581B4 0500a0e1
	strb     r1, [sp, #8]             ; 020581B8 0810cde5
	ldrh     r4, [ip, #0xa]           ; 020581BC ba40dce1
	mov      r1, #2                   ; 020581C0 0210a0e3
	strb     r4, [sp, #9]             ; 020581C4 0940cde5
	ldr      r4, [ip, #0xc]           ; 020581C8 0c409ce5
	str      r4, [sp, #0xc]           ; 020581CC 0c408de5
	str      r3, [sp]                 ; 020581D0 00308de5
	str      r2, [sp, #4]             ; 020581D4 04208de5
	ldrb     r2, [ip, #0x10]          ; 020581D8 1020dce5
	strb     r2, [sp, #0x10]          ; 020581DC 1020cde5
	strh     r1, [ip, #4]             ; 020581E0 b410cce1
	bl       Sub_020576DC             ; 020581E4 3cfdffeb
	cmp      r0, #0                   ; 020581E8 000050e3
	addne    sp, sp, #0x14            ; 020581EC 14d08d12
	popne    {r4, r5, pc}             ; 020581F0 3080bd18
	ldr      r1, [pc, #0x2c]          ; 020581F4 2c109fe5
	mov      r0, #9                   ; 020581F8 0900a0e3
	bl       Sub_020610DC             ; 020581FC b62300eb
	add      sp, sp, #0x14            ; 02058200 14d08de2
	pop      {r4, r5, pc}             ; 02058204 3080bde8
.loc_02058208:
	ldr      r1, [pc, #0x18]          ; 02058208 18109fe5
	mov      r0, #9                   ; 0205820C 0900a0e3
	bl       Sub_020610DC             ; 02058210 b12300eb
	add      sp, sp, #0x14            ; 02058214 14d08de2
	pop      {r4, r5, pc}             ; 02058218 3080bde8
	.word    0x02167158          ; 0205821C
	; func pointer -> Thunk_020612F4
	.word    0x020612F4          ; 02058220
	; func pointer -> Sub_02061338
	.word    0x02061338          ; 02058224
	.word    0xFFFF3BE9          ; 02058228


Sub_0205822C::
; General logic (not yet identified)
; arm at 0x0205822C, 0x70 bytes
; calls: Sub_02058168, Sub_02058430, Sub_02057AC0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205822C f8402de9
	sub      sp, sp, #8               ; 02058230 08d04de2
	mov      r7, r0                   ; 02058234 0070a0e1
	mov      r6, r1                   ; 02058238 0160a0e1
	mov      r5, r2                   ; 0205823C 0250a0e1
	mov      r4, r3                   ; 02058240 0340a0e1
	bl       Sub_02058168             ; 02058244 c7ffffeb
	ldr      r0, [pc, #0x48]          ; 02058248 48009fe5
	ldr      r1, [r0, #4]             ; 0205824C 041090e5
	cmp      r1, #0                   ; 02058250 000051e3
	movne    r0, #1                   ; 02058254 0100a013
	strbne   r0, [r1, #0x11]          ; 02058258 1100c115
	bl       Sub_02058430             ; 0205825C 730000eb
	cmp      r0, #2                   ; 02058260 020050e3
	addne    sp, sp, #8               ; 02058264 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 02058268 f880bd18
	ldr      r0, [sp, #0x20]          ; 0205826C 20009de5
	ldr      ip, [sp, #0x24]          ; 02058270 24c09de5
	str      r0, [sp]                 ; 02058274 00008de5
	mov      r0, r7                   ; 02058278 0700a0e1
	mov      r1, r6                   ; 0205827C 0610a0e1
	mov      r2, r5                   ; 02058280 0520a0e1
	mov      r3, r4                   ; 02058284 0430a0e1
	str      ip, [sp, #4]             ; 02058288 04c08de5
	bl       Sub_02057AC0             ; 0205828C 0bfeffeb
	add      sp, sp, #8               ; 02058290 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02058294 f880bde8
	.word    0x02167158          ; 02058298


Sub_0205829C::
; General logic (not yet identified)
; arm at 0x0205829C, 0x54 bytes
; calls: Sub_02058430
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0205829C 10402de9
	ldr      r4, [pc, #0x44]          ; 020582A0 44409fe5
	ldr      r1, [r4, #4]             ; 020582A4 041094e5
	cmp      r1, #0                   ; 020582A8 000051e3
	moveq    r0, #0                   ; 020582AC 0000a003
	popeq    {r4, pc}                 ; 020582B0 1080bd08
	ldr      r0, [r1]                 ; 020582B4 000091e5
	cmp      r0, #0                   ; 020582B8 000050e3
	beq      .loc_020582E4            ; 020582BC 0800000a
	mov      r0, #3                   ; 020582C0 0300a0e3
	strh     r0, [r1, #4]             ; 020582C4 b400c1e1
	bl       Sub_02058430             ; 020582C8 580000eb
	ldr      r0, [r4, #4]             ; 020582CC 040094e5
	ldrb     r0, [r0, #0x11]          ; 020582D0 1100d0e5
	cmp      r0, #0                   ; 020582D4 000050e3
	movne    r0, #1                   ; 020582D8 0100a013
	moveq    r0, #0                   ; 020582DC 0000a003
	pop      {r4, pc}                 ; 020582E0 1080bde8
.loc_020582E4:
	mov      r0, #0                   ; 020582E4 0000a0e3
	pop      {r4, pc}                 ; 020582E8 1080bde8
	.word    0x02167158          ; 020582EC


Sub_020582F0::
; General logic (not yet identified)
; arm at 0x020582F0, 0x140 bytes
; calls: Sub_02058F04, Sub_02059204, Sub_0205822C, Sub_02057C08, Sub_020578A4, Sub_0204E570
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020582F0 10402de9
	sub      sp, sp, #8               ; 020582F4 08d04de2
	ldr      r4, [pc, #0x12c]         ; 020582F8 2c419fe5
	ldr      r1, [r4, #4]             ; 020582FC 041094e5
	cmp      r1, #0                   ; 02058300 000051e3
	addeq    sp, sp, #8               ; 02058304 08d08d02
	popeq    {r4, pc}                 ; 02058308 1080bd08
	ldr      r0, [r1, #0x14]          ; 0205830C 140091e5
	cmp      r0, #5                   ; 02058310 050050e3
	addls    pc, pc, r0, lsl #2       ; 02058314 00f18f90
	b        .loc_020583B8            ; 02058318 260000ea
.loc_0205831C:
	b        .loc_020583B8            ; 0205831C 250000ea
.loc_02058320:
	b        .loc_02058334            ; 02058320 030000ea
.loc_02058324:
	b        .loc_02058350            ; 02058324 090000ea
.loc_02058328:
	b        .loc_02058394            ; 02058328 190000ea
.loc_0205832C:
	b        .loc_020583B0            ; 0205832C 1f0000ea
.loc_02058330:
	b        .loc_020583B0            ; 02058330 1e0000ea
.loc_02058334:
	mov      r0, #0                   ; 02058334 0000a0e3
	str      r0, [r1]                 ; 02058338 000081e5
	bl       Sub_02058F04             ; 0205833C f00200eb
	ldr      r1, [r4, #4]             ; 02058340 041094e5
	add      sp, sp, #8               ; 02058344 08d08de2
	str      r0, [r1, #0x14]          ; 02058348 140081e5
	pop      {r4, pc}                 ; 0205834C 1080bde8
.loc_02058350:
	bl       Sub_02059204             ; 02058350 ab0300eb
	ldr      ip, [r4, #4]             ; 02058354 04c094e5
	mov      r0, #8                   ; 02058358 0800a0e3
	add      r1, ip, #0x5e            ; 0205835C 5e108ce2
	str      r1, [sp]                 ; 02058360 00108de5
	str      r0, [sp, #4]             ; 02058364 04008de5
	ldrh     r3, [ip, #0x5c]          ; 02058368 bc35dce1
	ldr      r2, [ip, #0x58]          ; 0205836C 58209ce5
	add      r0, ip, #0x18            ; 02058370 18008ce2
	add      r1, ip, #0x38            ; 02058374 38108ce2
	bl       Sub_0205822C             ; 02058378 abffffeb
	bl       Sub_02057C08             ; 0205837C 21feffeb
	ldr      r0, [r4, #4]             ; 02058380 040094e5
	mov      r1, #0                   ; 02058384 0010a0e3
	str      r1, [r0, #0x14]          ; 02058388 141080e5
	add      sp, sp, #8               ; 0205838C 08d08de2
	pop      {r4, pc}                 ; 02058390 1080bde8
.loc_02058394:
	bl       Sub_02059204             ; 02058394 9a0300eb
	ldr      r0, [r4, #4]             ; 02058398 040094e5
	mvn      r1, #0                   ; 0205839C 0010e0e3
	str      r1, [r0]                 ; 020583A0 001080e5
	ldr      r0, [r4, #4]             ; 020583A4 040094e5
	mov      r1, #1                   ; 020583A8 0110a0e3
	strb     r1, [r0, #0x11]          ; 020583AC 1110c0e5
.loc_020583B0:
	add      sp, sp, #8               ; 020583B0 08d08de2
	pop      {r4, pc}                 ; 020583B4 1080bde8
.loc_020583B8:
	ldrh     r0, [r1, #4]             ; 020583B8 b400d1e1
	cmp      r0, #2                   ; 020583BC 020050e3
	bne      .loc_020583DC            ; 020583C0 0500001a
	bl       Sub_020578A4             ; 020583C4 36fdffeb
	ldr      r1, [pc, #0x5c]          ; 020583C8 5c109fe5
	add      sp, sp, #8               ; 020583CC 08d08de2
	ldr      r1, [r1, #4]             ; 020583D0 041091e5
	str      r0, [r1]                 ; 020583D4 000081e5
	pop      {r4, pc}                 ; 020583D8 1080bde8
.loc_020583DC:
	cmp      r0, #4                   ; 020583DC 040050e3
	addne    sp, sp, #8               ; 020583E0 08d08d12
	popne    {r4, pc}                 ; 020583E4 1080bd18
	ldrh     r0, [r1, #6]             ; 020583E8 b600d1e1
	cmp      r0, #0                   ; 020583EC 000050e3
	addeq    sp, sp, #8               ; 020583F0 08d08d02
	popeq    {r4, pc}                 ; 020583F4 1080bd08
	bl       Sub_0204E570             ; 020583F8 5cd8ffeb
	cmp      r0, #9                   ; 020583FC 090050e3
	addeq    sp, sp, #8               ; 02058400 08d08d02
	popeq    {r4, pc}                 ; 02058404 1080bd08
	ldr      r0, [pc, #0x1c]          ; 02058408 1c009fe5
	mov      r3, #0                   ; 0205840C 0030a0e3
	ldr      r2, [r0, #4]             ; 02058410 042090e5
	mov      r1, #6                   ; 02058414 0610a0e3
	strh     r3, [r2, #6]             ; 02058418 b630c2e1
	ldr      r0, [r0, #4]             ; 0205841C 040090e5
	strh     r1, [r0, #4]             ; 02058420 b410c0e1
	add      sp, sp, #8               ; 02058424 08d08de2
	pop      {r4, pc}                 ; 02058428 1080bde8
	.word    0x02167158          ; 0205842C


Sub_02058430::
; General logic (not yet identified)
; arm at 0x02058430, 0x1FC bytes
; calls: Sub_020582F0, Sub_020610DC, Sub_02057990, Thunk_0207411C, Sub_0205862C, Sub_020580D4, Sub_02058150, Sub_02058EA4
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02058430 f84f2de9
	ldr      r4, [pc, #0x1e4]         ; 02058434 e4419fe5
	mov      r5, #1                   ; 02058438 0150a0e3
	ldr      r1, [r4, #4]             ; 0205843C 041094e5
	cmp      r1, #0                   ; 02058440 000051e3
	moveq    r0, #0                   ; 02058444 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02058448 f88fbd08
	ldr      r0, [r1, #0x14]          ; 0205844C 140091e5
	cmp      r0, #5                   ; 02058450 050050e3
	addls    pc, pc, r0, lsl #2       ; 02058454 00f18f90
	b        .loc_020584C0            ; 02058458 180000ea
.loc_0205845C:
	b        .loc_020584C0            ; 0205845C 170000ea
.loc_02058460:
	b        .loc_02058474            ; 02058460 030000ea
.loc_02058464:
	b        .loc_0205847C            ; 02058464 040000ea
.loc_02058468:
	b        .loc_02058484            ; 02058468 050000ea
.loc_0205846C:
	b        .loc_020584B0            ; 0205846C 0f0000ea
.loc_02058470:
	b        .loc_020584B8            ; 02058470 100000ea
.loc_02058474:
	mov      r0, #2                   ; 02058474 0200a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02058478 f88fbde8
.loc_0205847C:
	mov      r0, #2                   ; 0205847C 0200a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02058480 f88fbde8
.loc_02058484:
	bl       Sub_020582F0             ; 02058484 99ffffeb
	ldr      r1, [r4]                 ; 02058488 001094e5
	mov      r0, #5                   ; 0205848C 0500a0e3
	bl       Sub_020610DC             ; 02058490 112300eb
	ldr      r1, [r4, #4]             ; 02058494 041094e5
	mov      r0, #7                   ; 02058498 0700a0e3
	strh     r0, [r1, #4]             ; 0205849C b400c1e1
	ldr      r1, [r4, #4]             ; 020584A0 041094e5
	mov      r2, #4                   ; 020584A4 0420a0e3
	str      r2, [r1, #0x14]          ; 020584A8 142081e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020584AC f88fbde8
.loc_020584B0:
	mov      r0, #7                   ; 020584B0 0700a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020584B4 f88fbde8
.loc_020584B8:
	mov      r0, #5                   ; 020584B8 0500a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020584BC f88fbde8
.loc_020584C0:
	ldrh     r0, [r1, #4]             ; 020584C0 b400d1e1
	cmp      r0, #1                   ; 020584C4 010050e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020584C8 f88fbd08
	bl       Sub_02057990             ; 020584CC 2ffdffeb
	mov      r6, r0                   ; 020584D0 0060a0e1
	cmp      r6, #5                   ; 020584D4 050056e3
	bne      .loc_020584FC            ; 020584D8 0700001a
	ldr      r1, [r4, #4]             ; 020584DC 041094e5
	mov      r0, #4                   ; 020584E0 0400a0e3
	strh     r0, [r1, #4]             ; 020584E4 b400c1e1
	ldr      r1, [r4, #4]             ; 020584E8 041094e5
	strh     r5, [r1, #6]             ; 020584EC b650c1e1
	ldr      r1, [r4, #4]             ; 020584F0 041094e5
	strb     r5, [r1, #0x11]          ; 020584F4 1150c1e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020584F8 f88fbde8
.loc_020584FC:
	cmp      r6, #0                   ; 020584FC 000056e3
	bge      .loc_02058618            ; 02058500 440000aa
	cmn      r6, #0xa                 ; 02058504 0a0076e3
	blt      .loc_02058530            ; 02058508 080000ba
	ldr      r0, [r4, #4]             ; 0205850C 040094e5
	ldr      r1, [pc, #0x10c]         ; 02058510 0c119fe5
	strb     r5, [r0, #0x11]          ; 02058514 1150c0e5
	mov      r0, #9                   ; 02058518 0900a0e3
	bl       Sub_020610DC             ; 0205851C ee2200eb
	ldr      r1, [r4, #4]             ; 02058520 041094e5
	mov      r0, #8                   ; 02058524 0800a0e3
	strh     r0, [r1, #4]             ; 02058528 b400c1e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205852C f88fbde8
.loc_02058530:
	ldr      r0, [pc, #0xf0]          ; 02058530 f0009fe5
	cmp      r6, r0                   ; 02058534 000056e1
	subne    r0, r0, #0x64            ; 02058538 64004012
	cmpne    r6, r0                   ; 0205853C 00005611
	bne      .loc_02058568            ; 02058540 0800001a
	ldr      r0, [r4, #4]             ; 02058544 040094e5
	mov      r1, r6                   ; 02058548 0610a0e1
	strb     r5, [r0, #0x11]          ; 0205854C 1150c0e5
	mov      r0, #5                   ; 02058550 0500a0e3
	bl       Sub_020610DC             ; 02058554 e02200eb
	ldr      r1, [r4, #4]             ; 02058558 041094e5
	mov      r0, #7                   ; 0205855C 0700a0e3
	strh     r0, [r1, #4]             ; 02058560 b400c1e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02058564 f88fbde8
.loc_02058568:
	ldr      sl, [r4, #4]             ; 02058568 04a094e5
	ldrb     r0, [sl, #0x11]          ; 0205856C 1100dae5
	cmp      r0, #0                   ; 02058570 000050e3
	bne      .loc_020585F0            ; 02058574 1d00001a
	ldrh     r7, [sl, #8]             ; 02058578 b870dae1
	bl       Thunk_0207411C           ; 0205857C e66e00eb
	ldr      r1, [r4, #4]             ; 02058580 041094e5
	mov      fp, r0                   ; 02058584 00b0a0e1
	ldrb     r8, [r1, #0x10]          ; 02058588 1080d1e5
	ldr      sb, [r1, #0xc]           ; 0205858C 0c9091e5
	str      r6, [r4]                 ; 02058590 006084e5
	bl       Sub_0205862C             ; 02058594 240000eb
	lsl      r2, fp, #0x10            ; 02058598 0b28a0e1
	lsr      r3, r2, #0x10            ; 0205859C 2238a0e1
	mov      r0, sl                   ; 020585A0 0a00a0e1
	mov      r1, r7                   ; 020585A4 0710a0e1
	mov      r2, #1                   ; 020585A8 0120a0e3
	bl       Sub_020580D4             ; 020585AC c8feffeb
	ldr      r0, [r4, #4]             ; 020585B0 040094e5
	cmp      sb, #0                   ; 020585B4 000059e3
	strb     r8, [r0, #0x10]          ; 020585B8 1080c0e5
	beq      .loc_020585C8            ; 020585BC 0100000a
	mov      r0, sb                   ; 020585C0 0900a0e1
	bl       Sub_02058150             ; 020585C4 e1feffeb
.loc_020585C8:
	ldr      r0, [r4, #4]             ; 020585C8 040094e5
	add      r0, r0, #0x18            ; 020585CC 180080e2
	bl       Sub_02058EA4             ; 020585D0 330200eb
	ldr      r0, [r4, #4]             ; 020585D4 040094e5
	mov      r1, #0                   ; 020585D8 0010a0e3
	str      r5, [r0, #0x14]          ; 020585DC 145080e5
	ldr      r0, [r4, #4]             ; 020585E0 040094e5
	str      r1, [r0]                 ; 020585E4 001080e5
	mov      r0, #2                   ; 020585E8 0200a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020585EC f88fbde8
.loc_020585F0:
	ldr      r0, [r4]                 ; 020585F0 000094e5
	cmp      r0, r6                   ; 020585F4 060050e1
	movlt    r6, r0                   ; 020585F8 0060a0b1
	mov      r1, r6                   ; 020585FC 0610a0e1
	mov      r0, #5                   ; 02058600 0500a0e3
	bl       Sub_020610DC             ; 02058604 b42200eb
	ldr      r1, [r4, #4]             ; 02058608 041094e5
	mov      r0, #7                   ; 0205860C 0700a0e3
	strh     r0, [r1, #4]             ; 02058610 b400c1e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02058614 f88fbde8
.loc_02058618:
	mov      r0, #2                   ; 02058618 0200a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205861C f88fbde8
	.word    0x02167158          ; 02058620
	.word    0xFFFF3BE9          ; 02058624
	.word    0xFFFF3A59          ; 02058628


Sub_0205862C::
; Contains a loop
; arm at 0x0205862C, 0x8C bytes
; calls: Sub_020591E8, Sub_02058F04, Sub_02059204, Sub_02057A84, Sub_02005934
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205862C 10402de9
	ldr      r0, [pc, #0x7c]          ; 02058630 7c009fe5
	ldr      r1, [r0, #4]             ; 02058634 041090e5
	cmp      r1, #0                   ; 02058638 000051e3
	popeq    {r4, pc}                 ; 0205863C 1080bd08
	ldrh     r0, [r1, #4]             ; 02058640 b400d1e1
	cmp      r0, #1                   ; 02058644 010050e3
	bne      .loc_02058680            ; 02058648 0c00001a
	ldr      r0, [r1, #0x14]          ; 0205864C 140091e5
	cmp      r0, #1                   ; 02058650 010050e3
	bne      .loc_02058670            ; 02058654 0500001a
	bl       Sub_020591E8             ; 02058658 e20200eb
.loc_0205865C:
	bl       Sub_02058F04             ; 0205865C 280200eb
	sub      r0, r0, #2               ; 02058660 020040e2
	cmp      r0, #2                   ; 02058664 020050e3
	bhi      .loc_0205865C            ; 02058668 fbffff8a
	bl       Sub_02059204             ; 0205866C e40200eb
.loc_02058670:
	ldr      r0, [pc, #0x3c]          ; 02058670 3c009fe5
	mov      r1, #0                   ; 02058674 0010a0e3
	str      r1, [r0, #4]             ; 02058678 041080e5
	pop      {r4, pc}                 ; 0205867C 1080bde8
.loc_02058680:
	bl       Sub_02057A84             ; 02058680 fffcffeb
	cmp      r0, #0                   ; 02058684 000050e3
	bne      .loc_020586A4            ; 02058688 0500001a
	mov      r4, #0xa                 ; 0205868C 0a40a0e3
.loc_02058690:
	mov      r0, r4                   ; 02058690 0400a0e1
	bl       Sub_02005934             ; 02058694 a6b4feeb
	bl       Sub_02057A84             ; 02058698 f9fcffeb
	cmp      r0, #0                   ; 0205869C 000050e3
	beq      .loc_02058690            ; 020586A0 faffff0a
.loc_020586A4:
	ldr      r0, [pc, #8]             ; 020586A4 08009fe5
	mov      r1, #0                   ; 020586A8 0010a0e3
	str      r1, [r0, #4]             ; 020586AC 041080e5
	pop      {r4, pc}                 ; 020586B0 1080bde8
	.word    0x02167158          ; 020586B4


Sub_020586B8::
; General logic (not yet identified)
; arm at 0x020586B8, 0xB4 bytes
; calls: Sub_020591E8, Sub_02058F04, Sub_02059204, Sub_02057A84
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020586B8 38402de9
	ldr      r4, [pc, #0xa4]          ; 020586BC a4409fe5
	mov      r5, #0                   ; 020586C0 0050a0e3
	ldr      r1, [r4, #4]             ; 020586C4 041094e5
	cmp      r1, #0                   ; 020586C8 000051e3
	moveq    r0, #1                   ; 020586CC 0100a003
	popeq    {r3, r4, r5, pc}         ; 020586D0 3880bd08
	ldrh     r0, [r1, #4]             ; 020586D4 b400d1e1
	cmp      r0, #8                   ; 020586D8 080050e3
	moveq    r0, #1                   ; 020586DC 0100a003
	popeq    {r3, r4, r5, pc}         ; 020586E0 3880bd08
	cmp      r0, #1                   ; 020586E4 010050e3
	bne      .loc_02058748            ; 020586E8 1600001a
	ldr      r0, [r1, #0x14]          ; 020586EC 140091e5
	cmp      r0, #1                   ; 020586F0 010050e3
	bne      .loc_02058710            ; 020586F4 0500001a
	bl       Sub_020591E8             ; 020586F8 ba0200eb
	ldr      r0, [r4, #4]             ; 020586FC 040094e5
	mov      r1, #5                   ; 02058700 0510a0e3
	str      r1, [r0, #0x14]          ; 02058704 141080e5
	mov      r0, r5                   ; 02058708 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0205870C 3880bde8
.loc_02058710:
	cmp      r0, #5                   ; 02058710 050050e3
	bne      .loc_02058738            ; 02058714 0700001a
	bl       Sub_02058F04             ; 02058718 f90100eb
	cmp      r0, #1                   ; 0205871C 010050e3
	moveq    r0, r5                   ; 02058720 0500a001
	popeq    {r3, r4, r5, pc}         ; 02058724 3880bd08
	sub      r0, r0, #2               ; 02058728 020040e2
	cmp      r0, #2                   ; 0205872C 020050e3
	bhi      .loc_02058738            ; 02058730 0000008a
	bl       Sub_02059204             ; 02058734 b20200eb
.loc_02058738:
	ldr      r0, [pc, #0x28]          ; 02058738 28009fe5
	str      r5, [r0, #4]             ; 0205873C 045080e5
	mov      r0, #1                   ; 02058740 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02058744 3880bde8
.loc_02058748:
	mov      r0, #5                   ; 02058748 0500a0e3
	strh     r0, [r1, #4]             ; 0205874C b400c1e1
	bl       Sub_02057A84             ; 02058750 cbfcffeb
	cmp      r0, #0                   ; 02058754 000050e3
	movne    r0, #1                   ; 02058758 0100a013
	strne    r5, [r4, #4]             ; 0205875C 04508415
	moveq    r0, r5                   ; 02058760 0500a001
	pop      {r3, r4, r5, pc}         ; 02058764 3880bde8
	.word    0x02167158          ; 02058768


Sub_0205876C::
; Leaf function (calls nothing)
; arm at 0x0205876C, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 0205876C 20009fe5
	ldr      r0, [r0, #4]             ; 02058770 040090e5
	cmp      r0, #0                   ; 02058774 000050e3
	beq      .loc_0205878C            ; 02058778 0300000a
	ldrh     r0, [r0, #4]             ; 0205877C b400d0e1
	cmp      r0, #6                   ; 02058780 060050e3
	moveq    r0, #1                   ; 02058784 0100a003
	bxeq     lr                       ; 02058788 1eff2f01
.loc_0205878C:
	mov      r0, #0                   ; 0205878C 0000a0e3
	bx       lr                       ; 02058790 1eff2fe1
	.word    0x02167158          ; 02058794


Thunk_02058798::
; Thunk/veneer: forwards control to another routine
; arm at 0x02058798, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02058798 00c09fe5
	bx       ip                       ; 0205879C 1cff2fe1
	; func pointer -> Sub_0204F390
	.word    0x0204F390          ; 020587A0


Sub_020587A4::
; General logic (not yet identified)
; arm at 0x020587A4, 0x70 bytes
; calls: Sub_020582F0, Sub_0205876C, Sub_020579FC, Sub_0204E570, Sub_020610DC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020587A4 10402de9
	bl       Sub_020582F0             ; 020587A8 d0feffeb
	bl       Sub_0205876C             ; 020587AC eeffffeb
	cmp      r0, #0                   ; 020587B0 000050e3
	beq      .loc_02058804            ; 020587B4 1200000a
	bl       Sub_020579FC             ; 020587B8 8ffcffeb
	mov      r4, r0                   ; 020587BC 0040a0e1
	cmp      r4, #0xff                ; 020587C0 ff0054e3
	beq      .loc_020587D0            ; 020587C4 0100000a
	cmp      r4, #0x63                ; 020587C8 630054e3
	bls      .loc_020587D4            ; 020587CC 0000009a
.loc_020587D0:
	mov      r4, #0x63                ; 020587D0 6340a0e3
.loc_020587D4:
	bl       Sub_0204E570             ; 020587D4 65d7ffeb
	cmp      r0, #0xb                 ; 020587D8 0b0050e3
	bne      .loc_020587EC            ; 020587DC 0200001a
	ldr      r1, [pc, #0x24]          ; 020587E0 24109fe5
	mov      r0, #9                   ; 020587E4 0900a0e3
	b        .loc_020587F4            ; 020587E8 010000ea
.loc_020587EC:
	ldr      r1, [pc, #0x1c]          ; 020587EC 1c109fe5
	mov      r0, #8                   ; 020587F0 0800a0e3
.loc_020587F4:
	sub      r1, r1, r4               ; 020587F4 041041e0
	bl       Sub_020610DC             ; 020587F8 372200eb
	mov      r0, #1                   ; 020587FC 0100a0e3
	pop      {r4, pc}                 ; 02058800 1080bde8
.loc_02058804:
	mov      r0, #0                   ; 02058804 0000a0e3
	pop      {r4, pc}                 ; 02058808 1080bde8
	.word    0xFFFF298C          ; 0205880C
	.word    0xFFFF2D10          ; 02058810


Sub_02058814::
; General logic (not yet identified)
; arm at 0x02058814, 0x24 bytes
; calls: Sub_02057E00, Sub_02057048
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02058814 08402de9
	mov      r0, #1                   ; 02058818 0100a0e3
	bl       Sub_02057E00             ; 0205881C 77fdffeb
	add      r0, r0, #0xa             ; 02058820 0a0080e2
	bl       Sub_02057048             ; 02058824 07faffeb
	cmp      r0, #1                   ; 02058828 010050e3
	moveq    r0, #0x12                ; 0205882C 1200a003
	movne    r0, #0x11                ; 02058830 1100a013
	pop      {r3, pc}                 ; 02058834 0880bde8


Sub_02058838::
; General logic (not yet identified)
; arm at 0x02058838, 0x70 bytes
; calls: Sub_02057E00, Sub_02057EEC, Sub_020588A8, Thunk_020588EC, Sub_020588F4, Sub_02058914
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02058838 10402de9
	mov      r0, #1                   ; 0205883C 0100a0e3
	bl       Sub_02057E00             ; 02058840 6efdffeb
	mov      r4, r0                   ; 02058844 0040a0e1
	bl       Sub_02057EEC             ; 02058848 a7fdffeb
	cmp      r0, #4                   ; 0205884C 040050e3
	bge      .loc_0205885C            ; 02058850 010000aa
	bl       Sub_020588A8             ; 02058854 130000eb
	pop      {r4, pc}                 ; 02058858 1080bde8
.loc_0205885C:
	cmp      r0, #5                   ; 0205885C 050050e3
	bge      .loc_0205886C            ; 02058860 010000aa
	bl       Thunk_020588EC           ; 02058864 200000eb
	pop      {r4, pc}                 ; 02058868 1080bde8
.loc_0205886C:
	bne      .loc_0205887C            ; 0205886C 0200001a
	mov      r0, r4                   ; 02058870 0400a0e1
	bl       Sub_020588F4             ; 02058874 1e0000eb
	pop      {r4, pc}                 ; 02058878 1080bde8
.loc_0205887C:
	cmp      r0, #7                   ; 0205887C 070050e3
	ldreq    r0, [pc, #0x18]          ; 02058880 18009f05
	popeq    {r4, pc}                 ; 02058884 1080bd08
	cmp      r0, #8                   ; 02058888 080050e3
	ldreq    r0, [pc, #0x10]          ; 0205888C 10009f05
	popeq    {r4, pc}                 ; 02058890 1080bd08
	mov      r0, r4                   ; 02058894 0400a0e1
	bl       Sub_02058914             ; 02058898 1d0000eb
	pop      {r4, pc}                 ; 0205889C 1080bde8
	.word    0xFFFF3A59          ; 020588A0
	.word    0xFFFF39F5          ; 020588A4


Sub_020588A8::
; Leaf function (calls nothing)
; arm at 0x020588A8, 0x44 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #3                   ; 020588A8 030050e3
	addls    pc, pc, r0, lsl #2       ; 020588AC 00f18f90
	b        .loc_020588E4            ; 020588B0 0b0000ea
.loc_020588B4:
	b        .loc_020588CC            ; 020588B4 040000ea
.loc_020588B8:
	b        .loc_020588C4            ; 020588B8 010000ea
.loc_020588BC:
	b        .loc_020588D4            ; 020588BC 040000ea
.loc_020588C0:
	b        .loc_020588DC            ; 020588C0 050000ea
.loc_020588C4:
	mvn      r0, #8                   ; 020588C4 0800e0e3
	bx       lr                       ; 020588C8 1eff2fe1
.loc_020588CC:
	mvn      r0, #9                   ; 020588CC 0900e0e3
	bx       lr                       ; 020588D0 1eff2fe1
.loc_020588D4:
	mvn      r0, #7                   ; 020588D4 0700e0e3
	bx       lr                       ; 020588D8 1eff2fe1
.loc_020588DC:
	mvn      r0, #6                   ; 020588DC 0600e0e3
	bx       lr                       ; 020588E0 1eff2fe1
.loc_020588E4:
	mov      r0, #0                   ; 020588E4 0000a0e3
	bx       lr                       ; 020588E8 1eff2fe1


Thunk_020588EC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020588EC, 0x8 bytes
; called from 1 known site(s)
	.arm
	mvn      r0, #5                   ; 020588EC 0500e0e3
	bx       lr                       ; 020588F0 1eff2fe1


Sub_020588F4::
; Leaf function (calls nothing)
; arm at 0x020588F4, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldrb     r0, [r0, #0xb]           ; 020588F4 0b00d0e5
	lsl      r0, r0, #0x1c            ; 020588F8 000ea0e1
	lsrs     r0, r0, #0x1c            ; 020588FC 200eb0e1
	ldreq    r0, [pc, #4]             ; 02058900 04009f05
	ldrne    r0, [pc, #4]             ; 02058904 04009f15
	bx       lr                       ; 02058908 1eff2fe1
	.word    0xFFFF3C4D          ; 0205890C
	.word    0xFFFF3865          ; 02058910


Sub_02058914::
; Leaf function (calls nothing)
; arm at 0x02058914, 0x134 bytes
; called from 1 known site(s)
	.arm
	ldrb     r1, [r0, #0x22]          ; 02058914 2210d0e5
	ldrb     r2, [r0, #0x16]          ; 02058918 1620d0e5
	cmp      r1, #0                   ; 0205891C 000051e3
	ldrbeq   r1, [r0, #0x15]          ; 02058920 1510d005
	cmp      r2, #0xa                 ; 02058924 0a0052e3
	and      r1, r1, #0xff            ; 02058928 ff1001e2
	bhs      .loc_02058960            ; 0205892C 0b00002a
	ldrb     r0, [r0, #0x14]          ; 02058930 1400d0e5
	cmp      r0, #3                   ; 02058934 030050e3
	ldreq    r0, [pc, #0xdc]          ; 02058938 dc009f05
	subeq    r3, r0, r1               ; 0205893C 01304000
	beq      .loc_02058A14            ; 02058940 3300000a
	cmp      r0, #4                   ; 02058944 040050e3
	moveq    r0, #0xc800              ; 02058948 320ba003
	rsbeq    r0, r0, #0               ; 0205894C 00006002
	subeq    r3, r0, r1               ; 02058950 01304000
	ldrne    r0, [pc, #0xc4]          ; 02058954 c4009f15
	subne    r3, r0, r1               ; 02058958 01304010
	b        .loc_02058A14            ; 0205895C 2c0000ea
.loc_02058960:
	cmp      r2, #0xd                 ; 02058960 0d0052e3
	ldrlo    r0, [pc, #0xb8]          ; 02058964 b8009f35
	sublo    r3, r0, r1               ; 02058968 01304030
	blo      .loc_02058A14            ; 0205896C 2800003a
	ldr      r3, [r0, #0x10]          ; 02058970 103090e5
	cmp      r3, #0                   ; 02058974 000053e3
	ldreq    r0, [pc, #0xa8]          ; 02058978 a8009f05
	subeq    r3, r0, r1               ; 0205897C 01304000
	beq      .loc_02058A14            ; 02058980 2300000a
	ldrb     r0, [r0, #0xb]           ; 02058984 0b00d0e5
	lsl      r0, r0, #0x18            ; 02058988 000ca0e1
	lsr      r0, r0, #0x1c            ; 0205898C 200ea0e1
	cmp      r0, #1                   ; 02058990 010050e3
	ldreq    r0, [pc, #0x90]          ; 02058994 90009f05
	subeq    r3, r0, r1               ; 02058998 01304000
	beq      .loc_02058A14            ; 0205899C 1c00000a
	mvn      r2, #0                   ; 020589A0 0020e0e3
	cmp      r3, r2                   ; 020589A4 020053e1
	ldreq    r0, [pc, #0x80]          ; 020589A8 80009f05
	subeq    r3, r0, r1               ; 020589AC 01304000
	beq      .loc_02058A14            ; 020589B0 1700000a
	sub      r0, r2, #1               ; 020589B4 010042e2
	cmp      r3, r0                   ; 020589B8 000053e1
	ldreq    r0, [pc, #0x70]          ; 020589BC 70009f05
	subeq    r3, r0, r1               ; 020589C0 01304000
	beq      .loc_02058A14            ; 020589C4 1200000a
	sub      r0, r2, #2               ; 020589C8 020042e2
	cmp      r3, r0                   ; 020589CC 000053e1
	ldreq    r0, [pc, #0x60]          ; 020589D0 60009f05
	subeq    r3, r0, r1               ; 020589D4 01304000
	beq      .loc_02058A14            ; 020589D8 0d00000a
	sub      r0, r2, #3               ; 020589DC 030042e2
	cmp      r3, r0                   ; 020589E0 000053e1
	ldreq    r0, [pc, #0x50]          ; 020589E4 50009f05
	subeq    r3, r0, r1               ; 020589E8 01304000
	beq      .loc_02058A14            ; 020589EC 0800000a
	sub      r0, r2, #4               ; 020589F0 040042e2
	cmp      r3, r0                   ; 020589F4 000053e1
	ldreq    r0, [pc, #0x40]          ; 020589F8 40009f05
	subeq    r3, r0, r1               ; 020589FC 01304000
	beq      .loc_02058A14            ; 02058A00 0300000a
	sub      r0, r2, #5               ; 02058A04 050042e2
	cmp      r3, r0                   ; 02058A08 000053e1
	ldreq    r0, [pc, #0x30]          ; 02058A0C 30009f05
	subeq    r3, r0, r1               ; 02058A10 01304000
.loc_02058A14:
	mov      r0, r3                   ; 02058A14 0300a0e1
	bx       lr                       ; 02058A18 1eff2fe1
	.word    0xFFFF3864          ; 02058A1C
	.word    0xFFFF379C          ; 02058A20
	.word    0xFFFF34E0          ; 02058A24
	.word    0xFFFF3CB0          ; 02058A28
	.word    0xFFFF3224          ; 02058A2C
	.word    0xFFFF347C          ; 02058A30
	.word    0xFFFF3418          ; 02058A34
	.word    0xFFFF33B4          ; 02058A38
	.word    0xFFFF30F8          ; 02058A3C
	.word    0xFFFF3094          ; 02058A40
	.word    0xFFFF3030          ; 02058A44


Sub_02058A48::
; General logic (not yet identified)
; arm at 0x02058A48, 0xB0 bytes
; calls: Sub_02057E00, Memset_02007EC4, Sub_02058B88, Memcpy_02058DD8, Strlen_02058E60, Sub_02058BE8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02058A48 38402de9
	mov      r4, r0                   ; 02058A4C 0040a0e1
	mov      r0, #0x10                ; 02058A50 1000a0e3
	bl       Sub_02057E00             ; 02058A54 e9fcffeb
	mov      r5, r0                   ; 02058A58 0050a0e1
	cmp      r4, #0                   ; 02058A5C 000054e3
	beq      .loc_02058A78            ; 02058A60 0400000a
	cmp      r4, #1                   ; 02058A64 010054e3
	beq      .loc_02058A98            ; 02058A68 0a00000a
	cmp      r4, #2                   ; 02058A6C 020054e3
	beq      .loc_02058AC0            ; 02058A70 1200000a
	b        .loc_02058AF0            ; 02058A74 1d0000ea
.loc_02058A78:
	add      r1, r5, #0x300           ; 02058A78 031c85e2
	mov      r0, #0                   ; 02058A7C 0000a0e3
	mov      r2, #0x144               ; 02058A80 512fa0e3
	bl       Memset_02007EC4          ; 02058A84 0ebdfeeb
	mov      r0, r5                   ; 02058A88 0500a0e1
	bl       Sub_02058B88             ; 02058A8C 3d0000eb
	strb     r0, [r5, #0xd10]         ; 02058A90 100dc5e5
	b        .loc_02058AF0            ; 02058A94 150000ea
.loc_02058A98:
	bl       Memcpy_02058DD8          ; 02058A98 ce0000eb
	strb     r0, [r5, #0xd10]         ; 02058A9C 100dc5e5
	mov      r0, r5                   ; 02058AA0 0500a0e1
	bl       Strlen_02058E60          ; 02058AA4 ed0000eb
	strb     r0, [r5, #0xd0f]         ; 02058AA8 0f0dc5e5
	ldrb     r0, [r5, #0xd10]         ; 02058AAC 100dd5e5
	cmp      r0, #0                   ; 02058AB0 000050e3
	bne      .loc_02058AF0            ; 02058AB4 0d00001a
	mov      r0, #0                   ; 02058AB8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02058ABC 3880bde8
.loc_02058AC0:
	mov      r4, #0                   ; 02058AC0 0040a0e3
	mov      r0, r4                   ; 02058AC4 0400a0e1
	add      r1, r5, #0x300           ; 02058AC8 031c85e2
	mov      r2, #0x144               ; 02058ACC 512fa0e3
	bl       Memset_02007EC4          ; 02058AD0 fbbcfeeb
	mov      r0, r5                   ; 02058AD4 0500a0e1
	strb     r4, [r5, #0xd0f]         ; 02058AD8 0f4dc5e5
	bl       Sub_02058BE8             ; 02058ADC 410000eb
	strb     r0, [r5, #0xd10]         ; 02058AE0 100dc5e5
	tst      r0, #0xff                ; 02058AE4 ff0010e3
	moveq    r0, r4                   ; 02058AE8 0400a001
	popeq    {r3, r4, r5, pc}         ; 02058AEC 3880bd08
.loc_02058AF0:
	mov      r0, #1                   ; 02058AF0 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02058AF4 3880bde8


Sub_02058AF8::
; References strings: "FREESPOTNINTENDOWFC"
; arm at 0x02058AF8, 0x54 bytes
; calls: Sub_02057E00, Strlen_0201EC70
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02058AF8 38402de9
	mov      r5, r0                   ; 02058AFC 0050a0e1
	mov      r0, #0x10                ; 02058B00 1000a0e3
	bl       Sub_02057E00             ; 02058B04 bdfcffeb
	ldrb     r0, [r0, #0xd0c]         ; 02058B08 0c0dd0e5
	lsl      r0, r0, #0x1c            ; 02058B0C 000ea0e1
	lsrs     r0, r0, #0x1c            ; 02058B10 200eb0e1
	beq      .loc_02058B20            ; 02058B14 0100000a
	cmp      r0, #6                   ; 02058B18 060050e3
	bne      .loc_02058B40            ; 02058B1C 0700001a
.loc_02058B20:
	mov      r4, #8                   ; 02058B20 0840a0e3
	; string "FREESPOTNINTENDOWFC"
	ldr      r1, [pc, #0x1c]          ; 02058B24 1c109fe5
	mov      r2, r4                   ; 02058B28 0420a0e1
	add      r0, r5, #0xc             ; 02058B2C 0c0085e2
	bl       Strlen_0201EC70          ; 02058B30 4e18ffeb
	cmp      r0, #0                   ; 02058B34 000050e3
	moveq    r0, r4                   ; 02058B38 0400a001
	popeq    {r3, r4, r5, pc}         ; 02058B3C 3880bd08
.loc_02058B40:
	mov      r0, #0                   ; 02058B40 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02058B44 3880bde8
	; ptr to string "FREESPOTNINTENDOWFC"
	.word    0x0211C2EC          ; 02058B48


Sub_02058B4C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02058B4C, 0x3C bytes
; calls: Sub_02057E00
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02058B4C 08402de9
	mov      r0, #0x10                ; 02058B50 1000a0e3
	bl       Sub_02057E00             ; 02058B54 a9fcffeb
	mov      r3, #0                   ; 02058B58 0030a0e3
	mov      r1, #0x24                ; 02058B5C 2410a0e3
.loc_02058B60:
	mla      r2, r3, r1, r0           ; 02058B60 930122e0
	ldrb     r2, [r2, #0x303]         ; 02058B64 0323d2e5
	cmp      r2, #0                   ; 02058B68 000052e3
	beq      .loc_02058B80            ; 02058B6C 0300000a
	add      r2, r3, #1               ; 02058B70 012083e2
	and      r3, r2, #0xff            ; 02058B74 ff3002e2
	cmp      r3, #9                   ; 02058B78 090053e3
	blo      .loc_02058B60            ; 02058B7C f7ffff3a
.loc_02058B80:
	mov      r0, r3                   ; 02058B80 0300a0e1
	pop      {r3, pc}                 ; 02058B84 0880bde8


Sub_02058B88::
; References strings: "FREESPOTNINTENDOWFC"
; Uses multiply instructions
; arm at 0x02058B88, 0x60 bytes
; calls: Sub_02058CD4, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02058B88 70402de9
	mov      r5, r0                   ; 02058B8C 0050a0e1
	add      r4, r5, #0x300           ; 02058B90 034c85e2
	bl       Sub_02058CD4             ; 02058B94 4e0000eb
	ldrb     r1, [r5, #0xd0c]         ; 02058B98 0c1dd5e5
	mov      r6, r0                   ; 02058B9C 0060a0e1
	mov      r0, #0x24                ; 02058BA0 2400a0e3
	mla      r4, r6, r0, r4           ; 02058BA4 964024e0
	lsl      r1, r1, #0x1c            ; 02058BA8 011ea0e1
	lsrs     r0, r1, #0x1c            ; 02058BAC 210eb0e1
	cmpne    r0, #6                   ; 02058BB0 06005013
	bne      .loc_02058BDC            ; 02058BB4 0800001a
	mov      r5, #8                   ; 02058BB8 0850a0e3
	; string "FREESPOTNINTENDOWFC"
	ldr      r0, [pc, #0x20]          ; 02058BBC 20009fe5
	mov      r2, r5                   ; 02058BC0 0520a0e1
	add      r1, r4, #4               ; 02058BC4 041084e2
	bl       MiCpuCopy8               ; 02058BC8 4cbdfeeb
	strb     r5, [r4, #3]             ; 02058BCC 0350c4e5
	add      r0, r6, #1               ; 02058BD0 010086e2
	strb     r5, [r4, #1]             ; 02058BD4 0150c4e5
	and      r6, r0, #0xff            ; 02058BD8 ff6000e2
.loc_02058BDC:
	mov      r0, r6                   ; 02058BDC 0600a0e1
	pop      {r4, r5, r6, pc}         ; 02058BE0 7080bde8
	; ptr to string "FREESPOTNINTENDOWFC"
	.word    0x0211C2EC          ; 02058BE4


Sub_02058BE8::
; References strings: "NWCUSBAP" | "Wayport2FREESPOTNINTENDOWFC" | "NINTENDOWFC"
; Uses multiply instructions
; arm at 0x02058BE8, 0xEC bytes
; calls: Sub_02058CD4, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02058BE8 f8402de9
	mov      r6, r0                   ; 02058BEC 0060a0e1
	add      r5, r6, #0x300           ; 02058BF0 035c86e2
	bl       Sub_02058CD4             ; 02058BF4 360000eb
	ldrb     r1, [r6, #0xd0c]         ; 02058BF8 0c1dd6e5
	mov      r4, r0                   ; 02058BFC 0040a0e1
	mov      r0, #0x24                ; 02058C00 2400a0e3
	mla      r5, r4, r0, r5           ; 02058C04 945025e0
	lsl      r1, r1, #0x1c            ; 02058C08 011ea0e1
	lsrs     r0, r1, #0x1c            ; 02058C0C 210eb0e1
	cmpne    r0, #4                   ; 02058C10 04005013
	bne      .loc_02058C44            ; 02058C14 0a00001a
	mov      r7, #8                   ; 02058C18 0870a0e3
	; string "NWCUSBAP"
	ldr      r0, [pc, #0xa4]          ; 02058C1C a4009fe5
	mov      r2, r7                   ; 02058C20 0720a0e1
	add      r1, r5, #4               ; 02058C24 041085e2
	bl       MiCpuCopy8               ; 02058C28 34bdfeeb
	add      r0, r4, #1               ; 02058C2C 010084e2
	strb     r7, [r5, #3]             ; 02058C30 0370c5e5
	mov      r1, #6                   ; 02058C34 0610a0e3
	strb     r1, [r5, #1]             ; 02058C38 0110c5e5
	and      r4, r0, #0xff            ; 02058C3C ff4000e2
	add      r5, r5, #0x24            ; 02058C40 245085e2
.loc_02058C44:
	ldrb     r0, [r6, #0xd0c]         ; 02058C44 0c0dd6e5
	lsl      r0, r0, #0x1c            ; 02058C48 000ea0e1
	lsrs     r0, r0, #0x1c            ; 02058C4C 200eb0e1
	cmpne    r0, #7                   ; 02058C50 07005013
	bne      .loc_02058C84            ; 02058C54 0a00001a
	mov      r7, #8                   ; 02058C58 0870a0e3
	; string "Wayport2FREESPOTNINTENDOWFC"
	ldr      r0, [pc, #0x68]          ; 02058C5C 68009fe5
	mov      r2, r7                   ; 02058C60 0720a0e1
	add      r1, r5, #4               ; 02058C64 041085e2
	bl       MiCpuCopy8               ; 02058C68 24bdfeeb
	add      r0, r4, #1               ; 02058C6C 010084e2
	strb     r7, [r5, #3]             ; 02058C70 0370c5e5
	mov      r1, #9                   ; 02058C74 0910a0e3
	strb     r1, [r5, #1]             ; 02058C78 0110c5e5
	and      r4, r0, #0xff            ; 02058C7C ff4000e2
	add      r5, r5, #0x24            ; 02058C80 245085e2
.loc_02058C84:
	ldrb     r0, [r6, #0xd0c]         ; 02058C84 0c0dd6e5
	lsl      r0, r0, #0x1c            ; 02058C88 000ea0e1
	lsrs     r0, r0, #0x1c            ; 02058C8C 200eb0e1
	cmpne    r0, #8                   ; 02058C90 08005013
	bne      .loc_02058CC0            ; 02058C94 0900001a
	mov      r6, #0xb                 ; 02058C98 0b60a0e3
	; string "NINTENDOWFC"
	ldr      r0, [pc, #0x2c]          ; 02058C9C 2c009fe5
	mov      r2, r6                   ; 02058CA0 0620a0e1
	add      r1, r5, #4               ; 02058CA4 041085e2
	bl       MiCpuCopy8               ; 02058CA8 14bdfeeb
	add      r0, r4, #1               ; 02058CAC 010084e2
	strb     r6, [r5, #3]             ; 02058CB0 0360c5e5
	mov      r1, #0xa                 ; 02058CB4 0a10a0e3
	strb     r1, [r5, #1]             ; 02058CB8 0110c5e5
	and      r4, r0, #0xff            ; 02058CBC ff4000e2
.loc_02058CC0:
	mov      r0, r4                   ; 02058CC0 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02058CC4 f880bde8
	; ptr to string "NWCUSBAP"
	.word    0x021500A8          ; 02058CC8
	; ptr to string "Wayport2FREESPOTNINTENDOWFC"
	.word    0x0211C2E4          ; 02058CCC
	; ptr to string "NINTENDOWFC"
	.word    0x0211C2F4          ; 02058CD0


Sub_02058CD4::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02058CD4, 0x104 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02058CD4 70402de9
	mov      r2, #0                   ; 02058CD8 0020a0e3
	mov      r3, r0                   ; 02058CDC 0030a0e1
	mov      r1, r2                   ; 02058CE0 0210a0e1
	add      ip, r0, #0x300           ; 02058CE4 03cc80e2
.loc_02058CE8:
	ldrb     r4, [r0, #0xd0c]         ; 02058CE8 0c4dd0e5
	lsl      r4, r4, #0x1c            ; 02058CEC 044ea0e1
	lsrs     r5, r4, #0x1c            ; 02058CF0 245eb0e1
	beq      .loc_02058D04            ; 02058CF4 0200000a
	add      r4, r1, #1               ; 02058CF8 014081e2
	cmp      r5, r4                   ; 02058CFC 040055e1
	bne      .loc_02058DC0            ; 02058D00 2e00001a
.loc_02058D04:
	ldrb     r4, [r3, #0xe7]          ; 02058D04 e740d3e5
	cmp      r4, #0xff                ; 02058D08 ff0054e3
	beq      .loc_02058DC0            ; 02058D0C 2b00000a
	mov      r6, #0                   ; 02058D10 0060a0e3
.loc_02058D14:
	add      r4, r3, r6               ; 02058D14 064083e0
	ldrb     lr, [r4, #0x40]          ; 02058D18 40e0d4e5
	cmp      lr, #0                   ; 02058D1C 00005ee3
	beq      .loc_02058D3C            ; 02058D20 0500000a
	add      r4, r6, #1               ; 02058D24 014086e2
	add      r5, ip, r6               ; 02058D28 06508ce0
	and      r6, r4, #0xff            ; 02058D2C ff6004e2
	strb     lr, [r5, #4]             ; 02058D30 04e0c5e5
	cmp      r6, #0x20                ; 02058D34 200056e3
	blo      .loc_02058D14            ; 02058D38 f5ffff3a
.loc_02058D3C:
	cmp      r6, #0                   ; 02058D3C 000056e3
	strbne   r6, [ip, #3]             ; 02058D40 0360cc15
	movne    r4, #1                   ; 02058D44 0140a013
	strbne   r1, [ip, #1]             ; 02058D48 0110cc15
	moveq    r4, #0                   ; 02058D4C 0040a003
	cmp      r4, #0                   ; 02058D50 000054e3
	addne    r2, r2, #1               ; 02058D54 01208212
	ldrb     r4, [r3, #0xe7]          ; 02058D58 e740d3e5
	andne    r2, r2, #0xff            ; 02058D5C ff200212
	addne    ip, ip, #0x24            ; 02058D60 24c08c12
	cmp      r4, #1                   ; 02058D64 010054e3
	bne      .loc_02058DC0            ; 02058D68 1400001a
	mov      r6, #0                   ; 02058D6C 0060a0e3
.loc_02058D70:
	add      r4, r3, r6               ; 02058D70 064083e0
	ldrb     r5, [r4, #0x60]          ; 02058D74 6050d4e5
	cmp      r5, #0                   ; 02058D78 000055e3
	beq      .loc_02058D98            ; 02058D7C 0500000a
	add      lr, r6, #1               ; 02058D80 01e086e2
	add      r4, ip, r6               ; 02058D84 06408ce0
	and      r6, lr, #0xff            ; 02058D88 ff600ee2
	strb     r5, [r4, #4]             ; 02058D8C 0450c4e5
	cmp      r6, #0x20                ; 02058D90 200056e3
	blo      .loc_02058D70            ; 02058D94 f5ffff3a
.loc_02058D98:
	cmp      r6, #0                   ; 02058D98 000056e3
	movne    r4, #1                   ; 02058D9C 0140a013
	strbne   r6, [ip, #3]             ; 02058DA0 0360cc15
	addne    lr, r1, #3               ; 02058DA4 03e08112
	moveq    r4, #0                   ; 02058DA8 0040a003
	strbne   lr, [ip, #1]             ; 02058DAC 01e0cc15
	cmp      r4, #0                   ; 02058DB0 000054e3
	addne    r2, r2, #1               ; 02058DB4 01208212
	andne    r2, r2, #0xff            ; 02058DB8 ff200212
	addne    ip, ip, #0x24            ; 02058DBC 24c08c12
.loc_02058DC0:
	add      r1, r1, #1               ; 02058DC0 011081e2
	cmp      r1, #3                   ; 02058DC4 030051e3
	add      r3, r3, #0x100           ; 02058DC8 013c83e2
	blt      .loc_02058CE8            ; 02058DCC c5ffffba
	mov      r0, r2                   ; 02058DD0 0200a0e1
	pop      {r4, r5, r6, pc}         ; 02058DD4 7080bde8


Memcpy_02058DD8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02058DD8, 0x88 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02058DD8 38402de9
	ldrb     r1, [r0, #0xd12]         ; 02058DDC 121dd0e5
	mov      r2, #0                   ; 02058DE0 0020a0e3
	mov      r3, r2                   ; 02058DE4 0230a0e1
	cmp      r1, #0                   ; 02058DE8 000051e3
	ble      .loc_02058E58            ; 02058DEC 190000da
	add      r1, r0, #0x47            ; 02058DF0 471080e2
	add      r1, r1, #0x400           ; 02058DF4 011b81e2
	mov      ip, #0xc0                ; 02058DF8 c0c0a0e3
.loc_02058DFC:
	add      r4, r0, r3, lsl #2       ; 02058DFC 034180e0
	ldrb     r4, [r4, #0x444]         ; 02058E00 4444d4e5
	cmp      r4, #0                   ; 02058E04 000054e3
	bne      .loc_02058E3C            ; 02058E08 0b00001a
	mla      r4, r3, ip, r0           ; 02058E0C 930c24e0
	add      lr, r4, #0x400           ; 02058E10 01eb84e2
	ldrh     r4, [lr, #0xa6]          ; 02058E14 b64adee1
	ldrb     lr, [r1, r3, lsl #2]     ; 02058E18 03e1d1e7
	sub      r5, r4, #1               ; 02058E1C 015044e2
	lsl      r4, lr, #0x19            ; 02058E20 8e4ca0e1
	cmp      r5, r4, lsr #25          ; 02058E24 a40c55e1
	bicne    lr, lr, #0x80            ; 02058E28 80e0ce13
	addne    r2, r2, #1               ; 02058E2C 01208212
	strbne   lr, [r1, r3, lsl #2]     ; 02058E30 03e1c117
	andne    r2, r2, #0xff            ; 02058E34 ff200212
	bne      .loc_02058E48            ; 02058E38 0200001a
.loc_02058E3C:
	ldrb     lr, [r1, r3, lsl #2]     ; 02058E3C 03e1d1e7
	orr      lr, lr, #0x80            ; 02058E40 80e08ee3
	strb     lr, [r1, r3, lsl #2]     ; 02058E44 03e1c1e7
.loc_02058E48:
	ldrb     lr, [r0, #0xd12]         ; 02058E48 12edd0e5
	add      r3, r3, #1               ; 02058E4C 013083e2
	cmp      r3, lr                   ; 02058E50 0e0053e1
	blt      .loc_02058DFC            ; 02058E54 e8ffffba
.loc_02058E58:
	mov      r0, r2                   ; 02058E58 0200a0e1
	pop      {r3, r4, r5, pc}         ; 02058E5C 3880bde8


Strlen_02058E60::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02058E60, 0x44 bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldrb     ip, [r0, #0xd12]         ; 02058E60 12cdd0e5
	mov      r3, #0                   ; 02058E64 0030a0e3
	mov      r2, r3                   ; 02058E68 0320a0e1
	cmp      ip, #0                   ; 02058E6C 00005ce3
	bls      .loc_02058E9C            ; 02058E70 0900009a
.loc_02058E74:
	add      r1, r0, r2, lsl #2       ; 02058E74 021180e0
	ldrb     r1, [r1, #0x447]         ; 02058E78 4714d1e5
	lsl      r1, r1, #0x18            ; 02058E7C 011ca0e1
	lsrs     r1, r1, #0x1f            ; 02058E80 a11fb0e1
	moveq    r3, r2                   ; 02058E84 0230a001
	beq      .loc_02058E9C            ; 02058E88 0300000a
	add      r1, r2, #1               ; 02058E8C 011082e2
	and      r2, r1, #0xff            ; 02058E90 ff2001e2
	cmp      r2, ip                   ; 02058E94 0c0052e1
	blo      .loc_02058E74            ; 02058E98 f5ffff3a
.loc_02058E9C:
	mov      r0, r3                   ; 02058E9C 0300a0e1
	bx       lr                       ; 02058EA0 1eff2fe1


Sub_02058EA4::
; General logic (not yet identified)
; arm at 0x02058EA4, 0x60 bytes
; calls: Thunk_02056554, Thunk_020612F4, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02058EA4 f8402de9
	mov      r7, r0                   ; 02058EA8 0070a0e1
	bl       Thunk_02056554           ; 02058EAC a8f5ffeb
	mov      r6, #1                   ; 02058EB0 0160a0e3
	mov      r1, r0                   ; 02058EB4 0010a0e1
	mov      r0, r6                   ; 02058EB8 0600a0e1
	bl       Thunk_020612F4           ; 02058EBC 0c2100eb
	ldr      r4, [pc, #0x38]          ; 02058EC0 38409fe5
	mov      r5, #0x790               ; 02058EC4 795ea0e3
	str      r0, [r4, #4]             ; 02058EC8 040084e5
	mov      r0, r6                   ; 02058ECC 0600a0e1
	mov      r1, r5                   ; 02058ED0 0510a0e1
	bl       Thunk_020612F4           ; 02058ED4 062100eb
	mov      r2, r5                   ; 02058ED8 0520a0e1
	str      r0, [r4]                 ; 02058EDC 000084e5
	mov      r5, #0                   ; 02058EE0 0050a0e3
	mov      r1, r5                   ; 02058EE4 0510a0e1
	bl       MiCpuFill8               ; 02058EE8 26bcfeeb
	mov      r0, r6                   ; 02058EEC 0600a0e1
	ldr      r1, [r4]                 ; 02058EF0 001094e5
	str      r7, [r1]                 ; 02058EF4 007081e5
	str      r5, [r4, #8]             ; 02058EF8 085084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02058EFC f880bde8
	.word    0x02167160          ; 02058F00


Sub_02058F04::
; Uses multiply instructions
; Contains a loop
; arm at 0x02058F04, 0x2E4 bytes
; calls: Sub_02056560, Sub_02056624, OsGetTick, Thunk_02023F00, Sub_020566DC, Sub_020567B0, Strlen_02059258, Sub_020565E4 ...
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02058F04 f8432de9
	ldr      r5, [pc, #0x2b8]         ; 02058F08 b8529fe5
	ldr      r0, [r5, #4]             ; 02058F0C 040095e5
	cmp      r0, #0                   ; 02058F10 000050e3
	ldrne    r2, [r5]                 ; 02058F14 00209515
	cmpne    r2, #0                   ; 02058F18 00005213
	moveq    r0, #3                   ; 02058F1C 0300a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02058F20 f883bd08
	ldr      r1, [r5, #8]             ; 02058F24 081095e5
	mov      r6, #1                   ; 02058F28 0160a0e3
	cmp      r1, #0xb                 ; 02058F2C 0b0051e3
	addls    pc, pc, r1, lsl #2       ; 02058F30 01f18f90
	b        .loc_020591C0            ; 02058F34 a10000ea
.loc_02058F38:
	b        .loc_02058F68            ; 02058F38 0a0000ea
.loc_02058F3C:
	b        .loc_020591C0            ; 02058F3C 9f0000ea
.loc_02058F40:
	b        .loc_02058F7C            ; 02058F40 0d0000ea
.loc_02058F44:
	b        .loc_020591C0            ; 02058F44 9d0000ea
.loc_02058F48:
	b        .loc_02058FC8            ; 02058F48 1e0000ea
.loc_02058F4C:
	b        .loc_02059014            ; 02058F4C 300000ea
.loc_02058F50:
	b        .loc_020591C0            ; 02058F50 9a0000ea
.loc_02058F54:
	b        .loc_02059030            ; 02058F54 350000ea
.loc_02058F58:
	b        .loc_020591C0            ; 02058F58 980000ea
.loc_02058F5C:
	b        .loc_020590F4            ; 02058F5C 640000ea
.loc_02058F60:
	b        .loc_0205919C            ; 02058F60 8d0000ea
.loc_02058F64:
	b        .loc_020591BC            ; 02058F64 940000ea
.loc_02058F68:
	; func pointer
	ldr      r1, [pc, #0x25c]         ; 02058F68 5c129fe5
	mov      r2, #0                   ; 02058F6C 0020a0e3
	str      r6, [r5, #8]             ; 02058F70 086085e5
	bl       Sub_02056560             ; 02058F74 79f5ffeb
	b        .loc_020591AC            ; 02058F78 8b0000ea
.loc_02058F7C:
	; func pointer
	ldr      r0, [pc, #0x24c]         ; 02058F7C 4c029fe5
	mov      r1, #3                   ; 02058F80 0310a0e3
	str      r1, [r5, #8]             ; 02058F84 081085e5
	bl       Sub_02056624             ; 02058F88 a5f5ffeb
	cmp      r0, #0                   ; 02058F8C 000050e3
	bne      .loc_02058FBC            ; 02058F90 0900001a
	ldr      r1, [r5]                 ; 02058F94 001095e5
	ldr      r0, [r1, #8]             ; 02058F98 080091e5
	ldr      r2, [r1, #4]             ; 02058F9C 042091e5
	cmp      r0, #0                   ; 02058FA0 000050e3
	cmpeq    r2, #0                   ; 02058FA4 00005203
	bne      .loc_020591C0            ; 02058FA8 8400001a
	bl       OsGetTick                ; 02058FAC a2b6feeb
	ldr      r2, [r5]                 ; 02058FB0 002095e5
	stmib    r2, {r0, r1}             ; 02058FB4 030082e9
	b        .loc_020591C0            ; 02058FB8 800000ea
.loc_02058FBC:
	mov      r0, #0xa                 ; 02058FBC 0a00a0e3
	str      r0, [r5, #8]             ; 02058FC0 080085e5
	b        .loc_020591C0            ; 02058FC4 7d0000ea
.loc_02058FC8:
	bl       OsGetTick                ; 02058FC8 9bb6feeb
	ldr      r4, [r5]                 ; 02058FCC 004095e5
	mov      r3, #0                   ; 02058FD0 0030a0e3
	ldmib    r4, {r2, r4}             ; 02058FD4 140094e9
	subs     r7, r0, r2               ; 02058FD8 027050e0
	sbc      r0, r1, r4               ; 02058FDC 0400c1e0
	lsl      r1, r0, #6               ; 02058FE0 0013a0e1
	ldr      r2, [pc, #0x1e8]         ; 02058FE4 e8219fe5
	orr      r1, r1, r7, lsr #26      ; 02058FE8 271d81e1
	lsl      r0, r7, #6               ; 02058FEC 0703a0e1
	bl       Thunk_02023F00           ; 02058FF0 c22bffeb
	ldr      r2, [pc, #0x1dc]         ; 02058FF4 dc219fe5
	cmp      r1, #0                   ; 02058FF8 000051e3
	cmpeq    r0, r2                   ; 02058FFC 02005001
	movlo    r0, #2                   ; 02059000 0200a033
	strlo    r0, [r5, #8]             ; 02059004 08008535
	movhs    r0, #5                   ; 02059008 0500a023
	strhs    r0, [r5, #8]             ; 0205900C 08008525
	b        .loc_020591C0            ; 02059010 6a0000ea
.loc_02059014:
	; func pointer
	ldr      r0, [pc, #0x1c0]         ; 02059014 c0019fe5
	mov      r1, #6                   ; 02059018 0610a0e3
	str      r1, [r5, #8]             ; 0205901C 081085e5
	bl       Sub_020566DC             ; 02059020 adf5ffeb
	cmp      r0, #0                   ; 02059024 000050e3
	movne    r0, #0xa                 ; 02059028 0a00a013
	b        .loc_020591B4            ; 0205902C 600000ea
.loc_02059030:
	add      r0, r2, #0xc             ; 02059030 0c0082e2
	bl       Sub_020567B0             ; 02059034 ddf5ffeb
	cmp      r0, #0                   ; 02059038 000050e3
	movne    r0, #0xa                 ; 0205903C 0a00a013
	mov      r4, #0                   ; 02059040 0040a0e3
	strne    r0, [r5, #8]             ; 02059044 08008515
	ldr      sb, [pc, #0x178]         ; 02059048 78919fe5
	sub      r1, r4, #1               ; 0205904C 011044e2
	ldr      r0, [sb]                 ; 02059050 000099e5
	mov      r5, r4                   ; 02059054 0450a0e1
	str      r1, [r0, #0x78c]         ; 02059058 8c1780e5
	mov      r8, #0x78                ; 0205905C 7880a0e3
.loc_02059060:
	mul      r7, r4, r8               ; 02059060 940807e0
	ldr      r2, [sb]                 ; 02059064 002099e5
	add      r1, r2, r7               ; 02059068 071082e0
	ldr      r0, [r1, #0xc]           ; 0205906C 0c0091e5
	cmp      r0, #0                   ; 02059070 000050e3
	beq      .loc_020590C4            ; 02059074 1200000a
	ldrb     r0, [r1, #0x78]          ; 02059078 7800d1e5
	tst      r0, #2                   ; 0205907C 020010e3
	beq      .loc_020590C4            ; 02059080 0f00000a
	ldrb     r0, [r1, #0x77]          ; 02059084 7700d1e5
	cmp      r0, #3                   ; 02059088 030050e3
	bhi      .loc_020590C4            ; 0205908C 0c00008a
	add      r0, r2, #0x32            ; 02059090 320082e2
	add      r0, r0, r7               ; 02059094 070080e0
	bl       Strlen_02059258          ; 02059098 6e0000eb
	cmp      r0, #0                   ; 0205909C 000050e3
	beq      .loc_020590C4            ; 020590A0 0700000a
	ldr      r1, [sb]                 ; 020590A4 001099e5
	add      r0, r1, r7               ; 020590A8 070081e0
	ldrh     r0, [r0, #0x10]          ; 020590AC b001d0e1
	cmp      r0, r5                   ; 020590B0 050050e1
	strhs    r4, [r1, #0x78c]         ; 020590B4 8c478125
	ldrhs    r0, [sb]                 ; 020590B8 00009925
	addhs    r0, r0, r7               ; 020590BC 07008020
	ldrhhs   r5, [r0, #0x10]          ; 020590C0 b051d021
.loc_020590C4:
	add      r4, r4, #1               ; 020590C4 014084e2
	cmp      r4, #0x10                ; 020590C8 100054e3
	blt      .loc_02059060            ; 020590CC e3ffffba
	ldr      r4, [pc, #0xf0]          ; 020590D0 f0409fe5
	mov      r1, #8                   ; 020590D4 0810a0e3
	; func pointer
	ldr      r0, [pc, #0x100]         ; 020590D8 00019fe5
	str      r1, [r4, #8]             ; 020590DC 081084e5
	bl       Sub_020565E4             ; 020590E0 3ff5ffeb
	cmp      r0, #0                   ; 020590E4 000050e3
	movne    r0, #0xb                 ; 020590E8 0b00a013
	strne    r0, [r4, #8]             ; 020590EC 08008415
	b        .loc_020591C0            ; 020590F0 320000ea
.loc_020590F4:
	ldr      r1, [r2, #0x78c]         ; 020590F4 8c1792e5
	cmp      r1, #0                   ; 020590F8 000051e3
	movlt    r0, #0xb                 ; 020590FC 0b00a0b3
	strlt    r0, [r5, #8]             ; 02059100 080085b5
	blt      .loc_020591C0            ; 02059104 2d0000ba
	add      r0, r2, #0x12            ; 02059108 120082e2
	mov      r4, #0x78                ; 0205910C 7840a0e3
	mla      r0, r1, r4, r0           ; 02059110 910420e0
	mov      r6, #0x20                ; 02059114 2060a0e3
	ldr      r1, [r2]                 ; 02059118 001092e5
	mov      r2, r6                   ; 0205911C 0620a0e1
	bl       MiCpuCopy8               ; 02059120 f6bbfeeb
	ldr      r0, [r5]                 ; 02059124 000095e5
	mov      r2, r6                   ; 02059128 0620a0e1
	ldr      r1, [r0]                 ; 0205912C 001090e5
	ldr      r3, [r0, #0x78c]         ; 02059130 8c3790e5
	add      r0, r0, #0x56            ; 02059134 560080e2
	mla      r0, r3, r4, r0           ; 02059138 930420e0
	add      r1, r1, #0x20            ; 0205913C 201081e2
	bl       MiCpuCopy8               ; 02059140 eebbfeeb
	ldr      r1, [r5]                 ; 02059144 001095e5
	mov      r2, #0xa                 ; 02059148 0a20a0e3
	ldr      r3, [r1, #0x78c]         ; 0205914C 8c3791e5
	ldr      r0, [r1]                 ; 02059150 000091e5
	mla      r1, r3, r4, r1           ; 02059154 931421e0
	ldrb     r1, [r1, #0x77]          ; 02059158 7710d1e5
	str      r1, [r0, #0x40]          ; 0205915C 401080e5
	ldr      r1, [r5]                 ; 02059160 001095e5
	ldr      r3, [r1, #0x78c]         ; 02059164 8c3791e5
	ldr      r0, [r1]                 ; 02059168 000091e5
	mla      r1, r3, r4, r1           ; 0205916C 931421e0
	ldrh     r1, [r1, #0x7e]          ; 02059170 be17d1e1
	strh     r1, [r0, #0x44]          ; 02059174 b414c0e1
	ldr      r0, [r5]                 ; 02059178 000095e5
	ldr      r1, [r0]                 ; 0205917C 001090e5
	ldr      r3, [r0, #0x78c]         ; 02059180 8c3790e5
	add      r0, r0, #0x32            ; 02059184 320080e2
	mla      r0, r3, r4, r0           ; 02059188 930420e0
	add      r1, r1, #0x46            ; 0205918C 461081e2
	bl       MiCpuCopy8               ; 02059190 dabbfeeb
	mov      r6, #2                   ; 02059194 0260a0e3
	b        .loc_020591C0            ; 02059198 080000ea
.loc_0205919C:
	; func pointer
	ldr      r0, [pc, #0x40]          ; 0205919C 40009fe5
	mov      r1, #8                   ; 020591A0 0810a0e3
	str      r1, [r5, #8]             ; 020591A4 081085e5
	bl       Sub_020565E4             ; 020591A8 0df5ffeb
.loc_020591AC:
	cmp      r0, #0                   ; 020591AC 000050e3
	movne    r0, #0xb                 ; 020591B0 0b00a013
.loc_020591B4:
	strne    r0, [r5, #8]             ; 020591B4 08008515
	b        .loc_020591C0            ; 020591B8 000000ea
.loc_020591BC:
	mov      r6, #3                   ; 020591BC 0360a0e3
.loc_020591C0:
	mov      r0, r6                   ; 020591C0 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020591C4 f883bde8
	.word    0x02167160          ; 020591C8
	; func pointer -> Sub_0205928C
	.word    0x0205928C          ; 020591CC
	; func pointer -> Sub_020592A0
	.word    0x020592A0          ; 020591D0
	.word    0x000082EA          ; 020591D4
	.word    0x00000BB8          ; 020591D8
	; func pointer -> Sub_020592B4
	.word    0x020592B4          ; 020591DC
	; func pointer -> Sub_020592C8
	.word    0x020592C8          ; 020591E0
	; func pointer -> Sub_020592DC
	.word    0x020592DC          ; 020591E4


Sub_020591E8::
; Leaf function (calls nothing)
; arm at 0x020591E8, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020591E8 10009fe5
	ldr      r1, [r0, #8]             ; 020591EC 081090e5
	cmp      r1, #4                   ; 020591F0 040051e3
	moveq    r1, #5                   ; 020591F4 0510a003
	streq    r1, [r0, #8]             ; 020591F8 08108005
	bx       lr                       ; 020591FC 1eff2fe1
	.word    0x02167160          ; 02059200


Sub_02059204::
; General logic (not yet identified)
; arm at 0x02059204, 0x54 bytes
; calls: Sub_02061338
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02059204 38402de9
	ldr      r4, [pc, #0x44]          ; 02059208 44409fe5
	ldr      r1, [r4, #4]             ; 0205920C 041094e5
	cmp      r1, #0                   ; 02059210 000051e3
	beq      .loc_0205922C            ; 02059214 0400000a
	mov      r5, #0                   ; 02059218 0050a0e3
	mov      r2, r5                   ; 0205921C 0520a0e1
	mov      r0, #1                   ; 02059220 0100a0e3
	bl       Sub_02061338             ; 02059224 432000eb
	str      r5, [r4, #4]             ; 02059228 045084e5
.loc_0205922C:
	ldr      r4, [pc, #0x20]          ; 0205922C 20409fe5
	ldr      r1, [r4]                 ; 02059230 001094e5
	cmp      r1, #0                   ; 02059234 000051e3
	popeq    {r3, r4, r5, pc}         ; 02059238 3880bd08
	mov      r5, #0                   ; 0205923C 0050a0e3
	mov      r2, r5                   ; 02059240 0520a0e1
	mov      r0, #1                   ; 02059244 0100a0e3
	bl       Sub_02061338             ; 02059248 3a2000eb
	str      r5, [r4]                 ; 0205924C 005084e5
	pop      {r3, r4, r5, pc}         ; 02059250 3880bde8
	.word    0x02167160          ; 02059254


Strlen_02059258::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02059258, 0x34 bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 02059258 0020a0e3
.loc_0205925C:
	ldrb     r1, [r0, r2]             ; 0205925C 0210d0e7
	cmp      r1, #0x20                ; 02059260 200051e3
	blo      .loc_02059270            ; 02059264 0100003a
	cmp      r1, #0x7e                ; 02059268 7e0051e3
	bls      .loc_02059278            ; 0205926C 0100009a
.loc_02059270:
	mov      r0, #0                   ; 02059270 0000a0e3
	bx       lr                       ; 02059274 1eff2fe1
.loc_02059278:
	add      r2, r2, #1               ; 02059278 012082e2
	cmp      r2, #0xa                 ; 0205927C 0a0052e3
	blt      .loc_0205925C            ; 02059280 f5ffffba
	mov      r0, #1                   ; 02059284 0100a0e3
	bx       lr                       ; 02059288 1eff2fe1


Sub_0205928C::
; Leaf function (calls nothing)
; arm at 0x0205928C, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0205928C 08009fe5
	mov      r1, #2                   ; 02059290 0210a0e3
	str      r1, [r0, #8]             ; 02059294 081080e5
	bx       lr                       ; 02059298 1eff2fe1
	.word    0x02167160          ; 0205929C


Sub_020592A0::
; Leaf function (calls nothing)
; arm at 0x020592A0, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020592A0 08009fe5
	mov      r1, #4                   ; 020592A4 0410a0e3
	str      r1, [r0, #8]             ; 020592A8 081080e5
	bx       lr                       ; 020592AC 1eff2fe1
	.word    0x02167160          ; 020592B0


Sub_020592B4::
; Leaf function (calls nothing)
; arm at 0x020592B4, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020592B4 08009fe5
	mov      r1, #7                   ; 020592B8 0710a0e3
	str      r1, [r0, #8]             ; 020592BC 081080e5
	bx       lr                       ; 020592C0 1eff2fe1
	.word    0x02167160          ; 020592C4


Sub_020592C8::
; Leaf function (calls nothing)
; arm at 0x020592C8, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020592C8 08009fe5
	mov      r1, #9                   ; 020592CC 0910a0e3
	str      r1, [r0, #8]             ; 020592D0 081080e5
	bx       lr                       ; 020592D4 1eff2fe1
	.word    0x02167160          ; 020592D8


Sub_020592DC::
; Leaf function (calls nothing)
; arm at 0x020592DC, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020592DC 08009fe5
	mov      r1, #0xb                 ; 020592E0 0b10a0e3
	str      r1, [r0, #8]             ; 020592E4 081080e5
	bx       lr                       ; 020592E8 1eff2fe1
	.word    0x02167160          ; 020592EC


Sub_020592F0::
; General logic (not yet identified)
; arm at 0x020592F0, 0xD4 bytes
; calls: Sub_02057E00, Sub_0204E570, Timer_02059524, Timer_0204E140, Timer_0204E390, Timer_0204E454, Sub_02057EC8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020592F0 38402de9
	mov      r0, #0x10                ; 020592F4 1000a0e3
	bl       Sub_02057E00             ; 020592F8 c0faffeb
	mov      r4, r0                   ; 020592FC 0040a0e1
	mov      r5, #9                   ; 02059300 0950a0e3
	bl       Sub_0204E570             ; 02059304 99d4ffeb
	cmp      r0, #0xc                 ; 02059308 0c0050e3
	addls    pc, pc, r0, lsl #2       ; 0205930C 00f18f90
	b        .loc_020593BC            ; 02059310 290000ea
.loc_02059314:
	b        .loc_020593BC            ; 02059314 280000ea
.loc_02059318:
	b        .loc_020593BC            ; 02059318 270000ea
.loc_0205931C:
	b        .loc_020593BC            ; 0205931C 260000ea
.loc_02059320:
	b        .loc_02059348            ; 02059320 080000ea
.loc_02059324:
	b        .loc_020593BC            ; 02059324 240000ea
.loc_02059328:
	b        .loc_020593BC            ; 02059328 230000ea
.loc_0205932C:
	b        .loc_02059394            ; 0205932C 180000ea
.loc_02059330:
	b        .loc_020593BC            ; 02059330 210000ea
.loc_02059334:
	b        .loc_020593BC            ; 02059334 200000ea
.loc_02059338:
	b        .loc_0205939C            ; 02059338 170000ea
.loc_0205933C:
	b        .loc_020593BC            ; 0205933C 1e0000ea
.loc_02059340:
	b        .loc_020593B0            ; 02059340 1a0000ea
.loc_02059344:
	b        .loc_020593A4            ; 02059344 160000ea
.loc_02059348:
	ldrb     r0, [r4, #0xd0c]         ; 02059348 0c0dd4e5
	ldrb     r5, [r4, #0xd0e]         ; 0205934C 0e5dd4e5
	lsl      r0, r0, #0x19            ; 02059350 800ca0e1
	lsr      r0, r0, #0x1f            ; 02059354 a00fa0e1
	cmp      r0, #1                   ; 02059358 010050e3
	bne      .loc_02059378            ; 0205935C 0500001a
	ldrb     r0, [r4, #0xd13]         ; 02059360 130dd4e5
	mov      r1, #0                   ; 02059364 0010a0e3
	mov      r5, #7                   ; 02059368 0750a0e3
	add      r0, r4, r0, lsl #2       ; 0205936C 000184e0
	strb     r1, [r0, #0x444]         ; 02059370 4414c0e5
	b        .loc_020593BC            ; 02059374 100000ea
.loc_02059378:
	cmp      r5, #3                   ; 02059378 030055e3
	blo      .loc_020593BC            ; 0205937C 0e00003a
	cmp      r5, #5                   ; 02059380 050055e3
	bhi      .loc_020593BC            ; 02059384 0c00008a
	mov      r0, r5                   ; 02059388 0500a0e1
	bl       Timer_02059524           ; 0205938C 640000eb
	b        .loc_020593BC            ; 02059390 090000ea
.loc_02059394:
	bl       Timer_0204E140           ; 02059394 69d3ffeb
	b        .loc_020593BC            ; 02059398 070000ea
.loc_0205939C:
	bl       Timer_0204E390           ; 0205939C fbd3ffeb
	b        .loc_020593BC            ; 020593A0 050000ea
.loc_020593A4:
	bl       Timer_0204E454           ; 020593A4 2ad4ffeb
	mov      r0, #4                   ; 020593A8 0400a0e3
	b        .loc_020593B4            ; 020593AC 000000ea
.loc_020593B0:
	mov      r0, #0                   ; 020593B0 0000a0e3
.loc_020593B4:
	bl       Sub_02057EC8             ; 020593B4 c3faffeb
	mov      r5, #0x11                ; 020593B8 1150a0e3
.loc_020593BC:
	mov      r0, r5                   ; 020593BC 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020593C0 3880bde8


Sub_020593C4::
; Contains a loop
; arm at 0x020593C4, 0x124 bytes
; calls: Sub_02057E00, Sub_02057EA8, Sub_0204E570, Sub_0204E63C, Timer_02059674, Timer_02059B4C, Sub_02059720, Sub_020597E0 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020593C4 38402de9
	mov      r0, #0x10                ; 020593C8 1000a0e3
	bl       Sub_02057E00             ; 020593CC 8bfaffeb
	mov      r4, r0                   ; 020593D0 0040a0e1
	bl       Sub_02057EA8             ; 020593D4 b3faffeb
	mov      r5, r0                   ; 020593D8 0050a0e1
	bl       Sub_0204E570             ; 020593DC 63d4ffeb
	cmp      r5, #2                   ; 020593E0 020055e3
	cmpeq    r0, #3                   ; 020593E4 03005003
	bne      .loc_02059438            ; 020593E8 1200001a
	bl       Sub_0204E63C             ; 020593EC 92d4ffeb
	mov      r2, #0                   ; 020593F0 0020a0e3
	mov      r1, #0x1000              ; 020593F4 011aa0e3
.loc_020593F8:
	tst      r0, r1, asr r2           ; 020593F8 510210e1
	bne      .loc_0205940C            ; 020593FC 0200001a
	add      r2, r2, #1               ; 02059400 012082e2
	cmp      r2, #0xc                 ; 02059404 0c0052e3
	ble      .loc_020593F8            ; 02059408 faffffda
.loc_0205940C:
	rsb      r0, r2, #0xd             ; 0205940C 0d0062e2
	add      r1, r4, #0xd00           ; 02059410 0d1c84e2
	strh     r0, [r1, #0x1e]          ; 02059414 be01c1e1
	mov      r2, #0x12c               ; 02059418 4b2fa0e3
	mov      r0, r4                   ; 0205941C 0400a0e1
	strh     r2, [r1, #0x22]          ; 02059420 b222c1e1
	mov      r2, #0x96                ; 02059424 9620a0e3
	strh     r2, [r1, #0x24]          ; 02059428 b422c1e1
	bl       Timer_02059674           ; 0205942C 900000eb
.loc_02059430:
	mov      r5, r0                   ; 02059430 0050a0e1
	b        .loc_020594E0            ; 02059434 290000ea
.loc_02059438:
	cmp      r5, #6                   ; 02059438 060055e3
	bne      .loc_02059450            ; 0205943C 0300001a
	mov      r0, r4                   ; 02059440 0400a0e1
	mov      r1, r5                   ; 02059444 0510a0e1
	bl       Timer_02059B4C           ; 02059448 bf0100eb
	b        .loc_02059430            ; 0205944C f7ffffea
.loc_02059450:
	cmp      r0, #3                   ; 02059450 030050e3
	beq      .loc_02059460            ; 02059454 0100000a
	cmp      r0, #6                   ; 02059458 060050e3
	bne      .loc_020594B4            ; 0205945C 1400001a
.loc_02059460:
	mov      r0, r4                   ; 02059460 0400a0e1
	mov      r1, r5                   ; 02059464 0510a0e1
	bl       Timer_02059B4C           ; 02059468 b70100eb
	mov      r5, r0                   ; 0205946C 0050a0e1
	cmp      r5, #7                   ; 02059470 070055e3
	beq      .loc_020594E0            ; 02059474 1900000a
	cmp      r5, #3                   ; 02059478 030055e3
	bne      .loc_0205948C            ; 0205947C 0200001a
	mov      r0, r4                   ; 02059480 0400a0e1
	bl       Sub_02059720             ; 02059484 a50000eb
	b        .loc_02059430            ; 02059488 e8ffffea
.loc_0205948C:
	cmp      r5, #4                   ; 0205948C 040055e3
	bne      .loc_020594A0            ; 02059490 0200001a
	mov      r0, r4                   ; 02059494 0400a0e1
	bl       Sub_020597E0             ; 02059498 d00000eb
	b        .loc_02059430            ; 0205949C e3ffffea
.loc_020594A0:
	cmp      r5, #5                   ; 020594A0 050055e3
	bne      .loc_020594E0            ; 020594A4 0d00001a
	mov      r0, r4                   ; 020594A8 0400a0e1
	bl       Sub_02059968             ; 020594AC 2d0100eb
	b        .loc_02059430            ; 020594B0 deffffea
.loc_020594B4:
	cmp      r0, #0xb                 ; 020594B4 0b0050e3
	bne      .loc_020594CC            ; 020594B8 0300001a
	mov      r0, #0                   ; 020594BC 0000a0e3
	bl       Sub_02057EC8             ; 020594C0 80faffeb
	mov      r0, #0x11                ; 020594C4 1100a0e3
	pop      {r3, r4, r5, pc}         ; 020594C8 3880bde8
.loc_020594CC:
	ble      .loc_020594E0            ; 020594CC 030000da
	mov      r0, #4                   ; 020594D0 0400a0e3
	bl       Sub_02057EC8             ; 020594D4 7bfaffeb
	mov      r0, #0x11                ; 020594D8 1100a0e3
	pop      {r3, r4, r5, pc}         ; 020594DC 3880bde8
.loc_020594E0:
	mov      r0, r5                   ; 020594E0 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020594E4 3880bde8


Sub_020594E8::
; General logic (not yet identified)
; arm at 0x020594E8, 0x3C bytes
; calls: Sub_02057E00
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020594E8 10402de9
	mov      r4, r0                   ; 020594EC 0040a0e1
	mov      r0, #0x10                ; 020594F0 1000a0e3
	bl       Sub_02057E00             ; 020594F4 41faffeb
	add      r1, r0, #0xd00           ; 020594F8 0d1c80e2
	ldrh     r1, [r1, #0x1e]          ; 020594FC be11d1e1
	add      r0, r0, #0xd00           ; 02059500 0d0c80e2
	ldrh     r3, [r0, #0x16]          ; 02059504 b631d0e1
	cmp      r4, r1                   ; 02059508 010054e1
	movhi    r4, r1                   ; 0205950C 0140a081
	sub      r1, r4, #1               ; 02059510 011044e2
	mov      r2, #1                   ; 02059514 0120a0e3
	orr      r1, r3, r2, lsl r1       ; 02059518 121183e1
	strh     r1, [r0, #0x16]          ; 0205951C b611c0e1
	pop      {r4, pc}                 ; 02059520 1080bde8


Timer_02059524::
; Uses multiply instructions
; arm at 0x02059524, 0x150 bytes, class: timer
; calls: Sub_02057E00, OsGetTick, Timer_0204E0B0, Sub_0204E63C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02059524 70402de9
	mov      r5, r0                   ; 02059528 0050a0e1
	mov      r0, #0x10                ; 0205952C 1000a0e3
	bl       Sub_02057E00             ; 02059530 32faffeb
	mov      r4, r0                   ; 02059534 0040a0e1
	cmp      r5, #3                   ; 02059538 030055e3
	beq      .loc_02059554            ; 0205953C 0400000a
	cmp      r5, #4                   ; 02059540 040055e3
	beq      .loc_02059584            ; 02059544 0e00000a
	cmp      r5, #5                   ; 02059548 050055e3
	beq      .loc_0205962C            ; 0205954C 3600000a
	pop      {r4, r5, r6, pc}         ; 02059550 7080bde8
.loc_02059554:
	bl       OsGetTick                ; 02059554 38b5feeb
	str      r0, [r4, #0xcb0]         ; 02059558 b00c84e5
	str      r1, [r4, #0xcb4]         ; 0205955C b41c84e5
	add      r0, r4, #0xd00           ; 02059560 0d0c84e2
	ldrsb    r2, [r0, #0x11]          ; 02059564 d121d0e1
	; ptr 0x0211C300
	ldr      r1, [pc, #0xf8]          ; 02059568 f8109fe5
	; ptr 0x0211C2AC
	ldr      r0, [pc, #0xf8]          ; 0205956C f8009fe5
	ldr      r2, [r1, r2, lsl #2]     ; 02059570 022191e7
	; ptr 0x0211C2B4
	ldr      r1, [pc, #0xf4]          ; 02059574 f4109fe5
	orr      r2, r2, #0x200000        ; 02059578 022682e3
	bl       Timer_0204E0B0           ; 0205957C cbd2ffeb
	pop      {r4, r5, r6, pc}         ; 02059580 7080bde8
.loc_02059584:
	ldrb     r1, [r4, #0xd0f]         ; 02059584 0f1dd4e5
	mov      r0, #0xc0                ; 02059588 c000a0e3
	mov      r5, #1                   ; 0205958C 0150a0e3
	mla      r0, r1, r0, r4           ; 02059590 914020e0
	add      r0, r0, #0x400           ; 02059594 010b80e2
	ldrh     r0, [r0, #0xa6]          ; 02059598 b60ad0e1
	sub      r0, r0, #1               ; 0205959C 010040e2
	lsl      r0, r5, r0               ; 020595A0 1500a0e1
	lsl      r6, r0, #0x10            ; 020595A4 0068a0e1
	bl       Sub_0204E63C             ; 020595A8 23d4ffeb
	tst      r0, r6, lsr #16          ; 020595AC 260810e1
	moveq    r5, #0                   ; 020595B0 0050a003
	cmp      r5, #1                   ; 020595B4 010055e3
	bne      .loc_02059610            ; 020595B8 1400001a
	bl       OsGetTick                ; 020595BC 1eb5feeb
	str      r0, [r4, #0xcb0]         ; 020595C0 b00c84e5
	str      r1, [r4, #0xcb4]         ; 020595C4 b41c84e5
	ldrb     r2, [r4, #0xd0f]         ; 020595C8 0f2dd4e5
	mov      r0, #0xc0                ; 020595CC c000a0e3
	add      r1, r4, #0x74            ; 020595D0 741084e2
	smulbb   r5, r2, r0               ; 020595D4 820065e1
	add      r0, r4, r5               ; 020595D8 050084e0
	add      r0, r0, #0x400           ; 020595DC 010b80e2
	ldrh     r2, [r0, #0xa6]          ; 020595E0 b62ad0e1
	add      r0, r4, #0x7c            ; 020595E4 7c0084e2
	add      r4, r1, #0x400           ; 020595E8 014b81e2
	sub      r1, r2, #1               ; 020595EC 011042e2
	orr      r1, r1, #0x300000        ; 020595F0 031681e3
	add      r3, r0, #0x400           ; 020595F4 013b80e2
	lsl      r2, r1, #0x10            ; 020595F8 0128a0e1
	add      r0, r4, r5               ; 020595FC 050084e0
	add      r1, r3, r5               ; 02059600 051083e0
	lsr      r2, r2, #0x10            ; 02059604 2228a0e1
	bl       Timer_0204E0B0           ; 02059608 a8d2ffeb
	pop      {r4, r5, r6, pc}         ; 0205960C 7080bde8
.loc_02059610:
	ldrb     r1, [r4, #0xd0f]         ; 02059610 0f1dd4e5
	add      r0, r4, #0x47            ; 02059614 470084e2
	add      r2, r0, #0x400           ; 02059618 012b80e2
	ldrb     r0, [r2, r1, lsl #2]     ; 0205961C 0101d2e7
	orr      r0, r0, #0x80            ; 02059620 800080e3
	strb     r0, [r2, r1, lsl #2]     ; 02059624 0101c2e7
	pop      {r4, r5, r6, pc}         ; 02059628 7080bde8
.loc_0205962C:
	bl       OsGetTick                ; 0205962C 02b5feeb
	str      r0, [r4, #0xcb0]         ; 02059630 b00c84e5
	str      r1, [r4, #0xcb4]         ; 02059634 b41c84e5
	add      r2, r4, #0xd00           ; 02059638 0d2c84e2
	ldrb     r3, [r4, #0xd0f]         ; 0205963C 0f3dd4e5
	add      r1, r4, #0x304           ; 02059640 c11f84e2
	mov      r0, #0x24                ; 02059644 2400a0e3
	mla      r1, r3, r0, r1           ; 02059648 931021e0
	ldrsb    r3, [r2, #0x11]          ; 0205964C d131d2e1
	; ptr 0x0211C300
	ldr      r2, [pc, #0x10]          ; 02059650 10209fe5
	; ptr 0x0211C2AC
	ldr      r0, [pc, #0x10]          ; 02059654 10009fe5
	ldr      r2, [r2, r3, lsl #2]     ; 02059658 032192e7
	orr      r2, r2, #0x300000        ; 0205965C 032682e3
	bl       Timer_0204E0B0           ; 02059660 92d2ffeb
	pop      {r4, r5, r6, pc}         ; 02059664 7080bde8
	.word    0x0211C300          ; 02059668
	.word    0x0211C2AC          ; 0205966C
	.word    0x0211C2B4          ; 02059670


Timer_02059674::
; General logic (not yet identified)
; arm at 0x02059674, 0x60 bytes, class: timer
; calls: OsGetTick, Sub_02059CEC, Timer_0204E0B0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02059674 10402de9
	mov      r4, r0                   ; 02059678 0040a0e1
	bl       OsGetTick                ; 0205967C eeb4feeb
	str      r0, [r4, #0xcb0]         ; 02059680 b00c84e5
	mov      r0, #0                   ; 02059684 0000a0e3
	str      r1, [r4, #0xcb4]         ; 02059688 b41c84e5
	bl       Sub_02059CEC             ; 0205968C 960100eb
	strb     r0, [r4, #0xd11]         ; 02059690 110dc4e5
	bl       OsGetTick                ; 02059694 e8b4feeb
	add      r2, r4, #0xd00           ; 02059698 0d2c84e2
	str      r0, [r4, #0xcb0]         ; 0205969C b00c84e5
	str      r1, [r4, #0xcb4]         ; 020596A0 b41c84e5
	ldrsb    r2, [r2, #0x11]          ; 020596A4 d121d2e1
	; ptr 0x0211C300
	ldr      r1, [pc, #0x18]          ; 020596A8 18109fe5
	; ptr 0x0211C2AC
	ldr      r0, [pc, #0x18]          ; 020596AC 18009fe5
	ldr      r2, [r1, r2, lsl #2]     ; 020596B0 022191e7
	; ptr 0x0211C2B4
	ldr      r1, [pc, #0x14]          ; 020596B4 14109fe5
	orr      r2, r2, #0x200000        ; 020596B8 022682e3
	bl       Timer_0204E0B0           ; 020596BC 7bd2ffeb
	mov      r0, #3                   ; 020596C0 0300a0e3
	pop      {r4, pc}                 ; 020596C4 1080bde8
	.word    0x0211C300          ; 020596C8
	.word    0x0211C2AC          ; 020596CC
	.word    0x0211C2B4          ; 020596D0


Sub_020596D4::
; General logic (not yet identified)
; arm at 0x020596D4, 0x4C bytes
; calls: Sub_02058A48, Sub_02059CEC
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020596D4 10402de9
	mov      r4, r0                   ; 020596D8 0040a0e1
	ldrb     r2, [r4, #0xd0b]         ; 020596DC 0b2dd4e5
	mov      r0, #0                   ; 020596E0 0000a0e3
	strb     r0, [r4, #0xd15]         ; 020596E4 150dc4e5
	lsl      r1, r2, #0x18            ; 020596E8 021ca0e1
	lsr      r1, r1, #0x1c            ; 020596EC 211ea0e1
	add      r1, r1, #1               ; 020596F0 011081e2
	and      r1, r1, #0xff            ; 020596F4 ff1001e2
	bic      r2, r2, #0xf0            ; 020596F8 f020c2e3
	lsl      r1, r1, #0x1c            ; 020596FC 011ea0e1
	orr      r1, r2, r1, lsr #24      ; 02059700 211c82e1
	strb     r1, [r4, #0xd0b]         ; 02059704 0b1dc4e5
	bl       Sub_02058A48             ; 02059708 cefcffeb
	mov      r0, #1                   ; 0205970C 0100a0e3
	bl       Sub_02059CEC             ; 02059710 750100eb
	strb     r0, [r4, #0xd11]         ; 02059714 110dc4e5
	mov      r0, #3                   ; 02059718 0300a0e3
	pop      {r4, pc}                 ; 0205971C 1080bde8


Sub_02059720::
; General logic (not yet identified)
; arm at 0x02059720, 0xC0 bytes
; calls: OsGetTick, Thunk_02023F00, Sub_02059D90, Timer_02059A98, Timer_0204E0B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02059720 38402de9
	mov      r4, r0                   ; 02059724 0040a0e1
	bl       OsGetTick                ; 02059728 c3b4feeb
	ldr      r2, [r4, #0xcb0]         ; 0205972C b02c94e5
	mov      r5, #0                   ; 02059730 0050a0e3
	subs     ip, r0, r2               ; 02059734 02c050e0
	ldr      r0, [r4, #0xcb4]         ; 02059738 b40c94e5
	ldr      r2, [pc, #0x8c]          ; 0205973C 8c209fe5
	sbc      r0, r1, r0               ; 02059740 0000c1e0
	lsl      r1, r0, #6               ; 02059744 0013a0e1
	mov      r3, r5                   ; 02059748 0530a0e1
	orr      r1, r1, ip, lsr #26      ; 0205974C 2c1d81e1
	lsl      r0, ip, #6               ; 02059750 0c03a0e1
	bl       Thunk_02023F00           ; 02059754 e929ffeb
	add      r2, r4, #0xd00           ; 02059758 0d2c84e2
	ldrh     r3, [r2, #0x22]          ; 0205975C b232d2e1
	cmp      r1, r3, asr #31          ; 02059760 c30f51e1
	cmpeq    r0, r3                   ; 02059764 03005001
	blo      .loc_020597C8            ; 02059768 1600003a
	ldrsb    r0, [r2, #0x11]          ; 0205976C d101d2e1
	bl       Sub_02059D90             ; 02059770 860100eb
	strb     r0, [r4, #0xd11]         ; 02059774 110dc4e5
	add      r0, r4, #0xd00           ; 02059778 0d0c84e2
	ldrsb    r1, [r0, #0x11]          ; 0205977C d111d0e1
	sub      r0, r5, #1               ; 02059780 010045e2
	cmp      r1, r0                   ; 02059784 000051e1
	bne      .loc_0205979C            ; 02059788 0300001a
	mov      r0, r4                   ; 0205978C 0400a0e1
	mov      r1, #3                   ; 02059790 0310a0e3
	bl       Timer_02059A98           ; 02059794 bf0000eb
	pop      {r3, r4, r5, pc}         ; 02059798 3880bde8
.loc_0205979C:
	bl       OsGetTick                ; 0205979C a6b4feeb
	add      r2, r4, #0xd00           ; 020597A0 0d2c84e2
	ldrsb    r3, [r2, #0x11]          ; 020597A4 d131d2e1
	; ptr 0x0211C300
	ldr      r2, [pc, #0x24]          ; 020597A8 24209fe5
	str      r0, [r4, #0xcb0]         ; 020597AC b00c84e5
	ldr      r2, [r2, r3, lsl #2]     ; 020597B0 032192e7
	str      r1, [r4, #0xcb4]         ; 020597B4 b41c84e5
	; ptr 0x0211C2AC
	ldr      r0, [pc, #0x18]          ; 020597B8 18009fe5
	; ptr 0x0211C2B4
	ldr      r1, [pc, #0x18]          ; 020597BC 18109fe5
	orr      r2, r2, #0x200000        ; 020597C0 022682e3
	bl       Timer_0204E0B0           ; 020597C4 39d2ffeb
.loc_020597C8:
	mov      r0, #3                   ; 020597C8 0300a0e3
	pop      {r3, r4, r5, pc}         ; 020597CC 3880bde8
	.word    0x000082EA          ; 020597D0
	.word    0x0211C300          ; 020597D4
	.word    0x0211C2AC          ; 020597D8
	.word    0x0211C2B4          ; 020597DC


Sub_020597E0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020597E0, 0x188 bytes
; calls: OsGetTick, Thunk_02023F00, Timer_02059A98, Sub_0204E63C, Timer_0204E0B0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020597E0 70402de9
	mov      r4, r0                   ; 020597E4 0040a0e1
	bl       OsGetTick                ; 020597E8 93b4feeb
	ldr      r2, [r4, #0xcb0]         ; 020597EC b02c94e5
	ldr      r3, [r4, #0xcb4]         ; 020597F0 b43c94e5
	subs     r5, r0, r2               ; 020597F4 025050e0
	sbc      r0, r1, r3               ; 020597F8 0300c1e0
	lsl      r1, r0, #6               ; 020597FC 0013a0e1
	ldr      r2, [pc, #0x15c]         ; 02059800 5c219fe5
	orr      r1, r1, r5, lsr #26      ; 02059804 251d81e1
	lsl      r0, r5, #6               ; 02059808 0503a0e1
	mov      r3, #0                   ; 0205980C 0030a0e3
	bl       Thunk_02023F00           ; 02059810 ba29ffeb
	add      r2, r4, #0xd00           ; 02059814 0d2c84e2
	ldrh     r2, [r2, #0x24]          ; 02059818 b422d2e1
	cmp      r1, r2, asr #31          ; 0205981C c20f51e1
	cmpeq    r0, r2                   ; 02059820 02005001
	bhs      .loc_02059844            ; 02059824 0600002a
	ldrb     r0, [r4, #0xd0f]         ; 02059828 0f0dd4e5
	add      r0, r4, r0, lsl #2       ; 0205982C 000184e0
	ldrb     r0, [r0, #0x447]         ; 02059830 4704d0e5
	lsl      r0, r0, #0x18            ; 02059834 000ca0e1
	lsr      r0, r0, #0x1f            ; 02059838 a00fa0e1
	cmp      r0, #1                   ; 0205983C 010050e3
	bne      .loc_0205995C            ; 02059840 4500001a
.loc_02059844:
	ldrb     r1, [r4, #0xd0f]         ; 02059844 0f1dd4e5
	add      r0, r4, #0x47            ; 02059848 470084e2
	add      r2, r0, #0x400           ; 0205984C 012b80e2
	ldrb     r0, [r2, r1, lsl #2]     ; 02059850 0101d2e7
	orr      r0, r0, #0x80            ; 02059854 800080e3
	strb     r0, [r2, r1, lsl #2]     ; 02059858 0101c2e7
	ldrb     r2, [r4, #0xd12]         ; 0205985C 122dd4e5
	ldrb     r1, [r4, #0xd0f]         ; 02059860 0f1dd4e5
	cmp      r1, r2                   ; 02059864 020051e1
	bhs      .loc_0205989C            ; 02059868 0b00002a
.loc_0205986C:
	add      r0, r4, r1, lsl #2       ; 0205986C 010184e0
	ldrb     r0, [r0, #0x447]         ; 02059870 4704d0e5
	lsl      r0, r0, #0x18            ; 02059874 000ca0e1
	lsrs     r0, r0, #0x1f            ; 02059878 a00fb0e1
	beq      .loc_0205989C            ; 0205987C 0600000a
	ldrb     r0, [r4, #0xd0f]         ; 02059880 0f0dd4e5
	ldrb     r2, [r4, #0xd12]         ; 02059884 122dd4e5
	add      r0, r0, #1               ; 02059888 010080e2
	and      r1, r0, #0xff            ; 0205988C ff1000e2
	strb     r0, [r4, #0xd0f]         ; 02059890 0f0dc4e5
	cmp      r1, r2                   ; 02059894 020051e1
	blo      .loc_0205986C            ; 02059898 f3ffff3a
.loc_0205989C:
	cmp      r2, r1                   ; 0205989C 010052e1
	bhi      .loc_020598BC            ; 020598A0 0500008a
	mov      r2, #0                   ; 020598A4 0020a0e3
	mov      r0, r4                   ; 020598A8 0400a0e1
	mov      r1, #4                   ; 020598AC 0410a0e3
	strb     r2, [r4, #0xd0f]         ; 020598B0 0f2dc4e5
	bl       Timer_02059A98           ; 020598B4 770000eb
	pop      {r4, r5, r6, pc}         ; 020598B8 7080bde8
.loc_020598BC:
	mov      r0, #0xc0                ; 020598BC c000a0e3
	mla      r0, r1, r0, r4           ; 020598C0 914020e0
	add      r0, r0, #0x400           ; 020598C4 010b80e2
	ldrh     r0, [r0, #0xa6]          ; 020598C8 b60ad0e1
	mov      r6, #1                   ; 020598CC 0160a0e3
	sub      r0, r0, #1               ; 020598D0 010040e2
	lsl      r0, r6, r0               ; 020598D4 1600a0e1
	lsl      r5, r0, #0x10            ; 020598D8 0058a0e1
	bl       Sub_0204E63C             ; 020598DC 56d3ffeb
	tst      r0, r5, lsr #16          ; 020598E0 250810e1
	moveq    r6, #0                   ; 020598E4 0060a003
	cmp      r6, #1                   ; 020598E8 010056e3
	bne      .loc_02059944            ; 020598EC 1400001a
	bl       OsGetTick                ; 020598F0 51b4feeb
	ldrb     r5, [r4, #0xd0f]         ; 020598F4 0f5dd4e5
	mov      r2, #0xc0                ; 020598F8 c020a0e3
	add      r3, r4, #0x74            ; 020598FC 743084e2
	smulbb   r2, r5, r2               ; 02059900 850262e1
	add      r5, r4, r2               ; 02059904 025084e0
	str      r0, [r4, #0xcb0]         ; 02059908 b00c84e5
	str      r1, [r4, #0xcb4]         ; 0205990C b41c84e5
	add      r0, r5, #0x400           ; 02059910 010b85e2
	ldrh     r1, [r0, #0xa6]          ; 02059914 b61ad0e1
	add      r0, r4, #0x7c            ; 02059918 7c0084e2
	add      r5, r3, #0x400           ; 0205991C 015b83e2
	sub      r1, r1, #1               ; 02059920 011041e2
	orr      r1, r1, #0x300000        ; 02059924 031681e3
	add      r4, r0, #0x400           ; 02059928 014b80e2
	lsl      r3, r1, #0x10            ; 0205992C 0138a0e1
	add      r0, r5, r2               ; 02059930 020085e0
	add      r1, r4, r2               ; 02059934 021084e0
	lsr      r2, r3, #0x10            ; 02059938 2328a0e1
	bl       Timer_0204E0B0           ; 0205993C dbd1ffeb
	b        .loc_0205995C            ; 02059940 050000ea
.loc_02059944:
	ldrb     r1, [r4, #0xd0f]         ; 02059944 0f1dd4e5
	add      r0, r4, #0x47            ; 02059948 470084e2
	add      r2, r0, #0x400           ; 0205994C 012b80e2
	ldrb     r0, [r2, r1, lsl #2]     ; 02059950 0101d2e7
	orr      r0, r0, #0x80            ; 02059954 800080e3
	strb     r0, [r2, r1, lsl #2]     ; 02059958 0101c2e7
.loc_0205995C:
	mov      r0, #4                   ; 0205995C 0400a0e3
	pop      {r4, r5, r6, pc}         ; 02059960 7080bde8
	.word    0x000082EA          ; 02059964


Sub_02059968::
; Uses multiply instructions
; arm at 0x02059968, 0x130 bytes
; calls: OsGetTick, Thunk_02023F00, Sub_02059E28, Timer_02059A98, Timer_0204E0B0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02059968 10402de9
	mov      r4, r0                   ; 0205996C 0040a0e1
	bl       OsGetTick                ; 02059970 31b4feeb
	ldr      r2, [r4, #0xcb0]         ; 02059974 b02c94e5
	ldr      r3, [r4, #0xcb4]         ; 02059978 b43c94e5
	subs     ip, r0, r2               ; 0205997C 02c050e0
	sbc      r0, r1, r3               ; 02059980 0300c1e0
	lsl      r1, r0, #6               ; 02059984 0013a0e1
	ldr      r2, [pc, #0xfc]          ; 02059988 fc209fe5
	orr      r1, r1, ip, lsr #26      ; 0205998C 2c1d81e1
	lsl      r0, ip, #6               ; 02059990 0c03a0e1
	mov      r3, #0                   ; 02059994 0030a0e3
	bl       Thunk_02023F00           ; 02059998 5829ffeb
	add      r2, r4, #0xd00           ; 0205999C 0d2c84e2
	ldrh     r2, [r2, #0x24]          ; 020599A0 b422d2e1
	cmp      r1, r2, asr #31          ; 020599A4 c20f51e1
	cmpeq    r0, r2                   ; 020599A8 02005001
	bhs      .loc_020599D0            ; 020599AC 0700002a
	ldrb     r1, [r4, #0xd0f]         ; 020599B0 0f1dd4e5
	mov      r0, #0x24                ; 020599B4 2400a0e3
	mla      r0, r1, r0, r4           ; 020599B8 914020e0
	ldrb     r0, [r0, #0x300]         ; 020599BC 0003d0e5
	lsl      r0, r0, #0x1c            ; 020599C0 000ea0e1
	lsr      r0, r0, #0x1c            ; 020599C4 200ea0e1
	cmp      r0, #1                   ; 020599C8 010050e3
	bne      .loc_02059A84            ; 020599CC 2c00001a
.loc_020599D0:
	ldrb     r1, [r4, #0xd0f]         ; 020599D0 0f1dd4e5
	mov      r0, #0x24                ; 020599D4 2400a0e3
	add      r2, r4, #0x300           ; 020599D8 032c84e2
	smulbb   r1, r1, r0               ; 020599DC 810061e1
	ldrb     r0, [r2, r1]             ; 020599E0 0100d2e7
	bic      r0, r0, #0xf             ; 020599E4 0f00c0e3
	strb     r0, [r2, r1]             ; 020599E8 0100c2e7
	ldrb     r0, [r4, #0xd0f]         ; 020599EC 0f0dd4e5
	ldrb     r1, [r4, #0xd10]         ; 020599F0 101dd4e5
	add      r2, r0, #1               ; 020599F4 012080e2
	and      r0, r2, #0xff            ; 020599F8 ff0002e2
	strb     r2, [r4, #0xd0f]         ; 020599FC 0f2dc4e5
	cmp      r1, r0                   ; 02059A00 000051e1
	bhi      .loc_02059A24            ; 02059A04 0600008a
	ldrb     r1, [r4, #0xd15]         ; 02059A08 151dd4e5
	mov      r0, #0                   ; 02059A0C 0000a0e3
	strb     r0, [r4, #0xd0f]         ; 02059A10 0f0dc4e5
	add      r0, r1, #1               ; 02059A14 010081e2
	strb     r0, [r4, #0xd15]         ; 02059A18 150dc4e5
	bl       Sub_02059E28             ; 02059A1C 010100eb
	strb     r0, [r4, #0xd11]         ; 02059A20 110dc4e5
.loc_02059A24:
	add      r0, r4, #0xd00           ; 02059A24 0d0c84e2
	ldrsb    r0, [r0, #0x11]          ; 02059A28 d101d0e1
	cmp      r0, #0                   ; 02059A2C 000050e3
	bge      .loc_02059A4C            ; 02059A30 050000aa
	mov      r2, #0                   ; 02059A34 0020a0e3
	mov      r0, r4                   ; 02059A38 0400a0e1
	mov      r1, #5                   ; 02059A3C 0510a0e3
	strb     r2, [r4, #0xd15]         ; 02059A40 152dc4e5
	bl       Timer_02059A98           ; 02059A44 130000eb
	pop      {r4, pc}                 ; 02059A48 1080bde8
.loc_02059A4C:
	bl       OsGetTick                ; 02059A4C fab3feeb
	add      r3, r4, #0xd00           ; 02059A50 0d3c84e2
	ldrb     ip, [r4, #0xd0f]         ; 02059A54 0fcdd4e5
	add      lr, r4, #0x304           ; 02059A58 c1ef84e2
	mov      r2, #0x24                ; 02059A5C 2420a0e3
	str      r1, [r4, #0xcb4]         ; 02059A60 b41c84e5
	str      r0, [r4, #0xcb0]         ; 02059A64 b00c84e5
	mla      r1, ip, r2, lr           ; 02059A68 9ce221e0
	ldrsb    r3, [r3, #0x11]          ; 02059A6C d131d3e1
	; ptr 0x0211C300
	ldr      r2, [pc, #0x18]          ; 02059A70 18209fe5
	; ptr 0x0211C2AC
	ldr      r0, [pc, #0x18]          ; 02059A74 18009fe5
	ldr      r2, [r2, r3, lsl #2]     ; 02059A78 032192e7
	orr      r2, r2, #0x300000        ; 02059A7C 032682e3
	bl       Timer_0204E0B0           ; 02059A80 8ad1ffeb
.loc_02059A84:
	mov      r0, #5                   ; 02059A84 0500a0e3
	pop      {r4, pc}                 ; 02059A88 1080bde8
	.word    0x000082EA          ; 02059A8C
	.word    0x0211C300          ; 02059A90
	.word    0x0211C2AC          ; 02059A94


Timer_02059A98::
; Contains a loop
; arm at 0x02059A98, 0xB4 bytes, class: timer
; calls: Sub_02058A48, Timer_02059C6C, Sub_020596D4, Timer_02059524
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02059A98 38402de9
	mov      r4, r1                   ; 02059A9C 0140a0e1
	mov      r5, r0                   ; 02059AA0 0050a0e1
	cmp      r4, #3                   ; 02059AA4 030054e3
	beq      .loc_02059AC0            ; 02059AA8 0400000a
	cmp      r4, #4                   ; 02059AAC 040054e3
	beq      .loc_02059B18            ; 02059AB0 1800000a
	cmp      r4, #5                   ; 02059AB4 050054e3
	beq      .loc_02059B1C            ; 02059AB8 1700000a
	b        .loc_02059B3C            ; 02059ABC 1e0000ea
.loc_02059AC0:
	ldrb     r1, [r5, #0xd12]         ; 02059AC0 121dd5e5
	cmp      r1, #0                   ; 02059AC4 000051e3
	bne      .loc_02059ADC            ; 02059AC8 0300001a
	add      r1, r5, #0xd00           ; 02059ACC 0d1c85e2
	ldrh     r1, [r1, #0x16]          ; 02059AD0 b611d1e1
	cmp      r1, #0                   ; 02059AD4 000051e3
	beq      .loc_02059AFC            ; 02059AD8 0700000a
.loc_02059ADC:
	mov      r0, #1                   ; 02059ADC 0100a0e3
	bl       Sub_02058A48             ; 02059AE0 d8fbffeb
	cmp      r0, #1                   ; 02059AE4 010050e3
	moveq    r4, #4                   ; 02059AE8 0440a003
	beq      .loc_02059B3C            ; 02059AEC 1200000a
	mov      r0, r5                   ; 02059AF0 0500a0e1
.loc_02059AF4:
	bl       Timer_02059C6C           ; 02059AF4 5c0000eb
	b        .loc_02059B38            ; 02059AF8 0e0000ea
.loc_02059AFC:
	ldrb     r1, [r5, #0xd0b]         ; 02059AFC 0b1dd5e5
	lsl      r1, r1, #0x18            ; 02059B00 011ca0e1
	lsr      r1, r1, #0x1c            ; 02059B04 211ea0e1
	cmp      r1, #1                   ; 02059B08 010051e3
	movhs    r4, #6                   ; 02059B0C 0640a023
	bhs      .loc_02059B3C            ; 02059B10 0900002a
	b        .loc_02059B34            ; 02059B14 060000ea
.loc_02059B18:
	b        .loc_02059AF4            ; 02059B18 f5ffffea
.loc_02059B1C:
	ldrb     r1, [r5, #0xd0b]         ; 02059B1C 0b1dd5e5
	lsl      r1, r1, #0x18            ; 02059B20 011ca0e1
	lsr      r1, r1, #0x1c            ; 02059B24 211ea0e1
	cmp      r1, #1                   ; 02059B28 010051e3
	movhs    r4, #6                   ; 02059B2C 0640a023
	bhs      .loc_02059B3C            ; 02059B30 0100002a
.loc_02059B34:
	bl       Sub_020596D4             ; 02059B34 e6feffeb
.loc_02059B38:
	mov      r4, r0                   ; 02059B38 0040a0e1
.loc_02059B3C:
	mov      r0, r4                   ; 02059B3C 0400a0e1
	bl       Timer_02059524           ; 02059B40 77feffeb
	mov      r0, r4                   ; 02059B44 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02059B48 3880bde8


Timer_02059B4C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02059B4C, 0x120 bytes, class: timer
; calls: Sub_02057EC8, Thunk_02056A54, Timer_0204E140
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02059B4C 70402de9
	mov      r5, r1                   ; 02059B50 0150a0e1
	mov      r6, r0                   ; 02059B54 0060a0e1
	cmp      r5, #0x11                ; 02059B58 110055e3
	moveq    r0, r5                   ; 02059B5C 0500a001
	popeq    {r4, r5, r6, pc}         ; 02059B60 7080bd08
	ldrb     r1, [r6, #0xd12]         ; 02059B64 121dd6e5
	mov      r4, #0                   ; 02059B68 0040a0e3
	cmp      r1, #0                   ; 02059B6C 000051e3
	bls      .loc_02059B94            ; 02059B70 0700009a
.loc_02059B74:
	add      r0, r6, r4, lsl #2       ; 02059B74 040186e0
	ldrb     r0, [r0, #0x444]         ; 02059B78 4404d0e5
	cmp      r0, #0                   ; 02059B7C 000050e3
	beq      .loc_02059B94            ; 02059B80 0300000a
	add      r0, r4, #1               ; 02059B84 010084e2
	and      r4, r0, #0xff            ; 02059B88 ff4000e2
	cmp      r4, r1                   ; 02059B8C 010054e1
	blo      .loc_02059B74            ; 02059B90 f7ffff3a
.loc_02059B94:
	cmp      r5, #6                   ; 02059B94 060055e3
	bne      .loc_02059BC4            ; 02059B98 0900001a
	cmp      r1, r4                   ; 02059B9C 040051e1
	bne      .loc_02059C50            ; 02059BA0 2a00001a
	cmp      r4, #0                   ; 02059BA4 000054e3
	bne      .loc_02059BB4            ; 02059BA8 0100001a
	mov      r0, #5                   ; 02059BAC 0500a0e3
	b        .loc_02059BB8            ; 02059BB0 000000ea
.loc_02059BB4:
	mov      r0, #6                   ; 02059BB4 0600a0e3
.loc_02059BB8:
	bl       Sub_02057EC8             ; 02059BB8 c2f8ffeb
	mov      r0, #0x11                ; 02059BBC 1100a0e3
	pop      {r4, r5, r6, pc}         ; 02059BC0 7080bde8
.loc_02059BC4:
	cmp      r1, #0                   ; 02059BC4 000051e3
	moveq    r0, r5                   ; 02059BC8 0500a001
	popeq    {r4, r5, r6, pc}         ; 02059BCC 7080bd08
	cmp      r1, r4                   ; 02059BD0 040051e1
	moveq    r0, r5                   ; 02059BD4 0500a001
	popeq    {r4, r5, r6, pc}         ; 02059BD8 7080bd08
	ldrb     r0, [r6, #0xd0c]         ; 02059BDC 0c0dd6e5
	lsl      r0, r0, #0x1a            ; 02059BE0 000da0e1
	lsr      r0, r0, #0x1f            ; 02059BE4 a00fa0e1
	cmp      r0, #1                   ; 02059BE8 010050e3
	bne      .loc_02059C04            ; 02059BEC 0400001a
	add      r0, r6, r4, lsl #2       ; 02059BF0 040186e0
	ldrb     r0, [r0, #0x446]         ; 02059BF4 4604d0e5
	cmp      r0, #0x14                ; 02059BF8 140050e3
	movlo    r0, r5                   ; 02059BFC 0500a031
	poplo    {r4, r5, r6, pc}         ; 02059C00 7080bd38
.loc_02059C04:
	add      r0, r6, r4, lsl #2       ; 02059C04 040186e0
	ldrb     r0, [r0, #0x445]         ; 02059C08 4504d0e5
	cmp      r0, #7                   ; 02059C0C 070050e3
	blo      .loc_02059C20            ; 02059C10 0200003a
	cmp      r0, #0xa                 ; 02059C14 0a0050e3
	movls    r0, r5                   ; 02059C18 0500a091
	popls    {r4, r5, r6, pc}         ; 02059C1C 7080bd98
.loc_02059C20:
	ldrb     r0, [r6, #0xd0c]         ; 02059C20 0c0dd6e5
	lsl      r0, r0, #0x18            ; 02059C24 000ca0e1
	lsr      r0, r0, #0x1f            ; 02059C28 a00fa0e1
	cmp      r0, #1                   ; 02059C2C 010050e3
	bne      .loc_02059C50            ; 02059C30 0600001a
	add      r1, r6, #0x470           ; 02059C34 471e86e2
	mov      r0, #0xc0                ; 02059C38 c000a0e3
	mla      r0, r4, r0, r1           ; 02059C3C 941020e0
	bl       Thunk_02056A54           ; 02059C40 83f3ffeb
	cmp      r0, #0                   ; 02059C44 000050e3
	moveq    r0, r5                   ; 02059C48 0500a001
	popeq    {r4, r5, r6, pc}         ; 02059C4C 7080bd08
.loc_02059C50:
	strb     r4, [r6, #0xd13]         ; 02059C50 134dc6e5
	bl       Timer_0204E140           ; 02059C54 39d1ffeb
	cmp      r0, #1                   ; 02059C58 010050e3
	strbne   r5, [r6, #0xd0e]         ; 02059C5C 0e5dc615
	movne    r5, #7                   ; 02059C60 0750a013
	mov      r0, r5                   ; 02059C64 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02059C68 7080bde8


Timer_02059C6C::
; General logic (not yet identified)
; arm at 0x02059C6C, 0x80 bytes, class: timer
; calls: Sub_02058A48, Sub_02059E28, Timer_02059A98, Sub_020596D4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02059C6C 10402de9
	mov      r4, r0                   ; 02059C70 0040a0e1
	add      r0, r4, #0xd00           ; 02059C74 0d0c84e2
	ldrh     r0, [r0, #0x16]          ; 02059C78 b601d0e1
	cmp      r0, #0                   ; 02059C7C 000050e3
	beq      .loc_02059CC8            ; 02059C80 1000000a
	mov      r0, #2                   ; 02059C84 0200a0e3
	bl       Sub_02058A48             ; 02059C88 6efbffeb
	cmp      r0, #1                   ; 02059C8C 010050e3
	bne      .loc_02059CC8            ; 02059C90 0c00001a
	bl       Sub_02059E28             ; 02059C94 630000eb
	strb     r0, [r4, #0xd11]         ; 02059C98 110dc4e5
	add      r0, r4, #0xd00           ; 02059C9C 0d0c84e2
	ldrsb    r0, [r0, #0x11]          ; 02059CA0 d101d0e1
	cmp      r0, #0                   ; 02059CA4 000050e3
	movge    r0, #5                   ; 02059CA8 0500a0a3
	popge    {r4, pc}                 ; 02059CAC 1080bda8
	mov      r2, #0                   ; 02059CB0 0020a0e3
	mov      r0, r4                   ; 02059CB4 0400a0e1
	mov      r1, #5                   ; 02059CB8 0510a0e3
	strb     r2, [r4, #0xd15]         ; 02059CBC 152dc4e5
	bl       Timer_02059A98           ; 02059CC0 74ffffeb
	pop      {r4, pc}                 ; 02059CC4 1080bde8
.loc_02059CC8:
	ldrb     r0, [r4, #0xd0b]         ; 02059CC8 0b0dd4e5
	lsl      r0, r0, #0x18            ; 02059CCC 000ca0e1
	lsr      r0, r0, #0x1c            ; 02059CD0 200ea0e1
	cmp      r0, #1                   ; 02059CD4 010050e3
	movhs    r0, #6                   ; 02059CD8 0600a023
	pophs    {r4, pc}                 ; 02059CDC 1080bd28
	mov      r0, r4                   ; 02059CE0 0400a0e1
	bl       Sub_020596D4             ; 02059CE4 7afeffeb
	pop      {r4, pc}                 ; 02059CE8 1080bde8


Sub_02059CEC::
; Contains a loop
; arm at 0x02059CEC, 0xA4 bytes
; calls: Sub_02057E00, Sub_0204E63C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02059CEC f0472de9
	mov      sl, r0                   ; 02059CF0 00a0a0e1
	mov      r0, #0x10                ; 02059CF4 1000a0e3
	bl       Sub_02057E00             ; 02059CF8 40f8ffeb
	cmp      sl, #0                   ; 02059CFC 00005ae3
	mov      r7, r0                   ; 02059D00 0070a0e1
	add      r4, r7, #0xd00           ; 02059D04 0d4c87e2
	moveq    r8, #0                   ; 02059D08 0080a003
	moveq    sb, #1                   ; 02059D0C 0190a003
	ldrh     r0, [r4, #0x1e]          ; 02059D10 be01d4e1
	movne    r8, #1                   ; 02059D14 0180a013
	movne    sb, #2                   ; 02059D18 0290a013
	cmp      r8, r0                   ; 02059D1C 000058e1
	bgt      .loc_02059D5C            ; 02059D20 0d0000ca
	mov      r5, #0                   ; 02059D24 0050a0e3
	mov      r6, #1                   ; 02059D28 0160a0e3
.loc_02059D2C:
	bl       Sub_0204E63C             ; 02059D2C 42d2ffeb
	tst      r0, sb                   ; 02059D30 090010e1
	movne    r0, r6                   ; 02059D34 0600a011
	moveq    r0, r5                   ; 02059D38 0500a001
	cmp      r0, #1                   ; 02059D3C 010050e3
	beq      .loc_02059D5C            ; 02059D40 0500000a
	ldrh     r1, [r4, #0x1e]          ; 02059D44 be11d4e1
	lsl      r0, sb, #0x12            ; 02059D48 0909a0e1
	add      r8, r8, #2               ; 02059D4C 028088e2
	cmp      r8, r1                   ; 02059D50 010058e1
	lsr      sb, r0, #0x10            ; 02059D54 2098a0e1
	ble      .loc_02059D2C            ; 02059D58 f3ffffda
.loc_02059D5C:
	add      r0, r7, #0xd00           ; 02059D5C 0d0c87e2
	ldrh     r0, [r0, #0x1e]          ; 02059D60 be01d0e1
	cmp      r8, r0                   ; 02059D64 000058e1
	ble      .loc_02059D84            ; 02059D68 050000da
	mov      r0, #1                   ; 02059D6C 0100a0e3
	cmp      sl, #0                   ; 02059D70 00005ae3
	moveq    r0, #0                   ; 02059D74 0000a003
	lsl      r0, r0, #0x18            ; 02059D78 000ca0e1
	asr      r0, r0, #0x18            ; 02059D7C 400ca0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02059D80 f087bde8
.loc_02059D84:
	lsl      r0, r8, #0x18            ; 02059D84 080ca0e1
	asr      r0, r0, #0x18            ; 02059D88 400ca0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02059D8C f087bde8


Sub_02059D90::
; Contains a loop
; arm at 0x02059D90, 0x98 bytes
; calls: Sub_02057E00, Sub_0204E63C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02059D90 f8432de9
	mov      sb, r0                   ; 02059D94 0090a0e1
	mov      r0, #0x10                ; 02059D98 1000a0e3
	bl       Sub_02057E00             ; 02059D9C 17f8ffeb
	add      r1, sb, #2               ; 02059DA0 021089e2
	mov      r7, r0                   ; 02059DA4 0070a0e1
	lsl      r0, r1, #0x18            ; 02059DA8 010ca0e1
	add      r4, r7, #0xd00           ; 02059DAC 0d4c87e2
	ldrh     r2, [r4, #0x1e]          ; 02059DB0 be21d4e1
	asr      sb, r0, #0x18            ; 02059DB4 409ca0e1
	mov      r1, #1                   ; 02059DB8 0110a0e3
	lsl      r1, r1, sb               ; 02059DBC 1119a0e1
	lsl      r1, r1, #0x10            ; 02059DC0 0118a0e1
	cmp      r2, r0, asr #24          ; 02059DC4 400c52e1
	lsr      r8, r1, #0x10            ; 02059DC8 2188a0e1
	blt      .loc_02059E10            ; 02059DCC 0f0000ba
	mov      r5, #0                   ; 02059DD0 0050a0e3
	mov      r6, #1                   ; 02059DD4 0160a0e3
.loc_02059DD8:
	bl       Sub_0204E63C             ; 02059DD8 17d2ffeb
	tst      r0, r8                   ; 02059DDC 080010e1
	movne    r0, r6                   ; 02059DE0 0600a011
	moveq    r0, r5                   ; 02059DE4 0500a001
	cmp      r0, #1                   ; 02059DE8 010050e3
	beq      .loc_02059E10            ; 02059DEC 0700000a
	ldrh     r2, [r4, #0x1e]          ; 02059DF0 be21d4e1
	add      r0, sb, #2               ; 02059DF4 020089e2
	lsl      r1, r0, #0x18            ; 02059DF8 001ca0e1
	lsl      r0, r8, #0x12            ; 02059DFC 0809a0e1
	cmp      r2, r1, asr #24          ; 02059E00 410c52e1
	lsr      r8, r0, #0x10            ; 02059E04 2088a0e1
	asr      sb, r1, #0x18            ; 02059E08 419ca0e1
	bge      .loc_02059DD8            ; 02059E0C f1ffffaa
.loc_02059E10:
	add      r0, r7, #0xd00           ; 02059E10 0d0c87e2
	ldrh     r0, [r0, #0x1e]          ; 02059E14 be01d0e1
	cmp      sb, r0                   ; 02059E18 000059e1
	mvngt    sb, #0                   ; 02059E1C 0090e0c3
	mov      r0, sb                   ; 02059E20 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02059E24 f883bde8


Sub_02059E28::
; Contains a loop
; arm at 0x02059E28, 0xB0 bytes
; calls: Sub_02057E00, Sub_0204E63C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02059E28 f84f2de9
	mov      r5, #0x10                ; 02059E2C 1050a0e3
	mov      r0, r5                   ; 02059E30 0500a0e1
	bl       Sub_02057E00             ; 02059E34 f1f7ffeb
	mov      r6, r0                   ; 02059E38 0060a0e1
	add      r4, r6, #0xd00           ; 02059E3C 0d4c86e2
	ldrh     sb, [r4, #0x16]          ; 02059E40 b691d4e1
	cmp      sb, #0                   ; 02059E44 000059e3
	subeq    r0, r5, #0x11            ; 02059E48 11004502
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02059E4C f88fbd08
	ldrh     r0, [r4, #0x1e]          ; 02059E50 be01d4e1
	mov      r7, #0                   ; 02059E54 0070a0e3
	mov      r8, r7                   ; 02059E58 0780a0e1
	cmp      r0, #0                   ; 02059E5C 000050e3
	ble      .loc_02059ED0            ; 02059E60 1a0000da
	mov      fp, r7                   ; 02059E64 07b0a0e1
	mov      r5, #1                   ; 02059E68 0150a0e3
.loc_02059E6C:
	tst      sb, r5, lsl r7           ; 02059E6C 150719e1
	lsl      sl, r5, r7               ; 02059E70 15a7a0e1
	beq      .loc_02059EBC            ; 02059E74 1000000a
	ldrb     r0, [r6, #0xd15]         ; 02059E78 150dd6e5
	cmp      r8, r0                   ; 02059E7C 000058e1
	bne      .loc_02059EB4            ; 02059E80 0b00001a
	bl       Sub_0204E63C             ; 02059E84 ecd1ffeb
	lsl      r1, sl, #0x10            ; 02059E88 0a18a0e1
	tst      r0, r1, lsr #16          ; 02059E8C 210810e1
	movne    r0, r5                   ; 02059E90 0500a011
	moveq    r0, fp                   ; 02059E94 0b00a001
	cmp      r0, #1                   ; 02059E98 010050e3
	lsleq    r0, r7, #0x18            ; 02059E9C 070ca001
	asreq    r0, r0, #0x18            ; 02059EA0 400ca001
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02059EA4 f88fbd08
	ldrb     r0, [r6, #0xd15]         ; 02059EA8 150dd6e5
	add      r0, r0, #1               ; 02059EAC 010080e2
	strb     r0, [r6, #0xd15]         ; 02059EB0 150dc6e5
.loc_02059EB4:
	add      r0, r8, #1               ; 02059EB4 010088e2
	and      r8, r0, #0xff            ; 02059EB8 ff8000e2
.loc_02059EBC:
	ldrh     r0, [r4, #0x1e]          ; 02059EBC be01d4e1
	add      r1, r7, #1               ; 02059EC0 011087e2
	and      r7, r1, #0xff            ; 02059EC4 ff7001e2
	cmp      r7, r0                   ; 02059EC8 000057e1
	blt      .loc_02059E6C            ; 02059ECC e6ffffba
.loc_02059ED0:
	mvn      r0, #0                   ; 02059ED0 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02059ED4 f88fbde8


WifiNet_02059ED8::
; References strings: "NDWCSHAP"
; arm at 0x02059ED8, 0x3C bytes, class: wifi_net
; calls: Sub_02059FC4, Strlen_0201C66C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02059ED8 10402de9
	sub      sp, sp, #0x18            ; 02059EDC 18d04de2
	add      r4, sp, #0               ; 02059EE0 00408de2
	mov      r1, r4                   ; 02059EE4 0410a0e1
	bl       Sub_02059FC4             ; 02059EE8 350000eb
	; string "NDWCSHAP"
	ldr      r1, [pc, #0x1c]          ; 02059EEC 1c109fe5
	mov      r0, r4                   ; 02059EF0 0400a0e1
	mov      r2, #8                   ; 02059EF4 0820a0e3
	bl       Strlen_0201C66C          ; 02059EF8 db09ffeb
	cmp      r0, #0                   ; 02059EFC 000050e3
	moveq    r0, #1                   ; 02059F00 0100a003
	movne    r0, #0                   ; 02059F04 0000a013
	add      sp, sp, #0x18            ; 02059F08 18d08de2
	pop      {r4, pc}                 ; 02059F0C 1080bde8
	; ptr to string "NDWCSHAP"
	.word    0x0215011C          ; 02059F10


WifiNet_02059F14::
; General logic (not yet identified)
; arm at 0x02059F14, 0x2C bytes, class: wifi_net
; calls: Sub_02059FC4, Sub_0205A0C0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02059F14 38402de9
	sub      sp, sp, #0x18            ; 02059F18 18d04de2
	add      r4, sp, #0               ; 02059F1C 00408de2
	mov      r5, r1                   ; 02059F20 0150a0e1
	mov      r1, r4                   ; 02059F24 0410a0e1
	bl       Sub_02059FC4             ; 02059F28 250000eb
	mov      r0, r4                   ; 02059F2C 0400a0e1
	mov      r1, r5                   ; 02059F30 0510a0e1
	bl       Sub_0205A0C0             ; 02059F34 610000eb
	add      sp, sp, #0x18            ; 02059F38 18d08de2
	pop      {r3, r4, r5, pc}         ; 02059F3C 3880bde8


WifiNet_02059F40::
; References strings: "NDWCSHAP"
; arm at 0x02059F40, 0x50 bytes, class: wifi_net
; calls: Sub_02059FC4, Strlen_0201C66C, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02059F40 38402de9
	sub      sp, sp, #0x18            ; 02059F44 18d04de2
	add      r4, sp, #0               ; 02059F48 00408de2
	mov      r5, r1                   ; 02059F4C 0150a0e1
	mov      r1, r4                   ; 02059F50 0410a0e1
	bl       Sub_02059FC4             ; 02059F54 1a0000eb
	; string "NDWCSHAP"
	ldr      r1, [pc, #0x2c]          ; 02059F58 2c109fe5
	mov      r0, r4                   ; 02059F5C 0400a0e1
	mov      r2, #8                   ; 02059F60 0820a0e3
	bl       Strlen_0201C66C          ; 02059F64 c009ffeb
	cmp      r0, #0                   ; 02059F68 000050e3
	addne    sp, sp, #0x18            ; 02059F6C 18d08d12
	popne    {r3, r4, r5, pc}         ; 02059F70 3880bd18
	add      r0, sp, #8               ; 02059F74 08008de2
	mov      r1, r5                   ; 02059F78 0510a0e1
	mov      r2, #0xa                 ; 02059F7C 0a20a0e3
	bl       MiCpuCopy8               ; 02059F80 5eb8feeb
	add      sp, sp, #0x18            ; 02059F84 18d08de2
	pop      {r3, r4, r5, pc}         ; 02059F88 3880bde8
	; ptr to string "NDWCSHAP"
	.word    0x0215011C          ; 02059F8C


Sub_02059F90::
; References strings: "NWCUSBAP"
; arm at 0x02059F90, 0x24 bytes
; calls: Strlen_0201C66C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02059F90 08402de9
	; string "NWCUSBAP"
	ldr      r1, [pc, #0x14]          ; 02059F94 14109fe5
	mov      r2, #8                   ; 02059F98 0820a0e3
	bl       Strlen_0201C66C          ; 02059F9C b209ffeb
	cmp      r0, #0                   ; 02059FA0 000050e3
	moveq    r0, #1                   ; 02059FA4 0100a003
	movne    r0, #0                   ; 02059FA8 0000a013
	pop      {r3, pc}                 ; 02059FAC 0880bde8
	; ptr to string "NWCUSBAP"
	.word    0x02150128          ; 02059FB0


Thunk_02059FB4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02059FB4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02059FB4 04c09fe5
	add      r0, r0, #0xc             ; 02059FB8 0c0080e2
	bx       ip                       ; 02059FBC 1cff2fe1
	; func pointer -> Sub_0205A110
	.word    0x0205A110          ; 02059FC0


Sub_02059FC4::
; Contains a loop
; arm at 0x02059FC4, 0xFC bytes
; calls: Sub_0205A32C
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02059FC4 70402de9
	sub      sp, sp, #0x18            ; 02059FC8 18d04de2
	; ptr 0x0211C354
	ldr      lr, [pc, #0xe4]          ; 02059FCC e4e09fe5
	add      ip, sp, #0               ; 02059FD0 00c08de2
	mov      r4, r1                   ; 02059FD4 0140a0e1
	mov      r3, #0xc                 ; 02059FD8 0c30a0e3
.loc_02059FDC:
	ldrb     r1, [lr, #1]             ; 02059FDC 0110dee5
	ldrb     r2, [lr], #2             ; 02059FE0 0220dee4
	subs     r3, r3, #1               ; 02059FE4 013053e2
	strb     r1, [ip, #1]             ; 02059FE8 0110cce5
	strb     r2, [ip], #2             ; 02059FEC 0220cce4
	bne      .loc_02059FDC            ; 02059FF0 f9ffff1a
	mov      r1, r4                   ; 02059FF4 0410a0e1
	mov      r2, #0x20                ; 02059FF8 2020a0e3
	mov      r3, #0x18                ; 02059FFC 1830a0e3
	bl       Sub_0205A32C             ; 0205A000 c90000eb
	; ptr 0x021500B4
	ldr      r0, [pc, #0xb0]          ; 0205A004 b0009fe5
	mov      r3, #0                   ; 0205A008 0030a0e3
.loc_0205A00C:
	ldr      r1, [r0, #8]             ; 0205A00C 081090e5
	ldrb     r2, [r4, r3]             ; 0205A010 0320d4e7
	ldrsb    r1, [r1, r3]             ; 0205A014 d31091e1
	eor      r1, r2, r1               ; 0205A018 011022e0
	strb     r1, [r4, r3]             ; 0205A01C 0310c4e7
	add      r3, r3, #1               ; 0205A020 013083e2
	cmp      r3, #0x18                ; 0205A024 180053e3
	blt      .loc_0205A00C            ; 0205A028 f7ffffba
	mov      r6, #0                   ; 0205A02C 0060a0e3
	add      ip, sp, #0               ; 0205A030 00c08de2
	mov      r1, #0xff                ; 0205A034 ff10a0e3
.loc_0205A038:
	and      r2, r6, #0xff            ; 0205A038 ff2006e2
	ldrb     r0, [ip, r2]             ; 0205A03C 0200dce7
	mov      lr, r2                   ; 0205A040 02e0a0e1
	ldrb     r5, [r4, r6]             ; 0205A044 0650d4e7
	cmp      r0, #0xff                ; 0205A048 ff0050e3
	beq      .loc_0205A07C            ; 0205A04C 0a00000a
.loc_0205A050:
	add      r0, ip, lr               ; 0205A050 0e008ce0
	ldrb     lr, [ip, lr]             ; 0205A054 0ee0dce7
	ldrb     r2, [ip, r2]             ; 0205A058 0220dce7
	ldrb     r3, [r4, lr]             ; 0205A05C 0e30d4e7
	strb     r1, [r0]                 ; 0205A060 0010c0e5
	ldrb     r0, [ip, lr]             ; 0205A064 0e00dce7
	strb     r5, [r4, r2]             ; 0205A068 0250c4e7
	mov      r2, lr                   ; 0205A06C 0e20a0e1
	mov      r5, r3                   ; 0205A070 0350a0e1
	cmp      r0, #0xff                ; 0205A074 ff0050e3
	bne      .loc_0205A050            ; 0205A078 f4ffff1a
.loc_0205A07C:
	add      r6, r6, #1               ; 0205A07C 016086e2
	cmp      r6, #0x18                ; 0205A080 180056e3
	blt      .loc_0205A038            ; 0205A084 ebffffba
	; ptr 0x021500B4
	ldr      r0, [pc, #0x2c]          ; 0205A088 2c009fe5
	mov      r3, #0                   ; 0205A08C 0030a0e3
.loc_0205A090:
	ldr      r1, [r0]                 ; 0205A090 001090e5
	ldrb     r2, [r4, r3]             ; 0205A094 0320d4e7
	ldrsb    r1, [r1, r3]             ; 0205A098 d31091e1
	eor      r1, r2, r1               ; 0205A09C 011022e0
	strb     r1, [r4, r3]             ; 0205A0A0 0310c4e7
	add      r3, r3, #1               ; 0205A0A4 013083e2
	cmp      r3, #0x18                ; 0205A0A8 180053e3
	blt      .loc_0205A090            ; 0205A0AC f7ffffba
	add      sp, sp, #0x18            ; 0205A0B0 18d08de2
	pop      {r4, r5, r6, pc}         ; 0205A0B4 7080bde8
	.word    0x0211C354          ; 0205A0B8
	.word    0x021500B4          ; 0205A0BC


Sub_0205A0C0::
; General logic (not yet identified)
; arm at 0x0205A0C0, 0x50 bytes
; calls: Sub_02019C18, Sub_02019C5C, Sub_02019D24, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0205A0C0 78402de9
	sub      sp, sp, #0x6c            ; 0205A0C4 6cd04de2
	add      r4, sp, #0x14            ; 0205A0C8 14408de2
	mov      r6, r0                   ; 0205A0CC 0060a0e1
	mov      r0, r4                   ; 0205A0D0 0400a0e1
	mov      r5, r1                   ; 0205A0D4 0150a0e1
	bl       Sub_02019C18             ; 0205A0D8 cefefeeb
	mov      r0, r4                   ; 0205A0DC 0400a0e1
	mov      r1, r6                   ; 0205A0E0 0610a0e1
	mov      r2, #0x18                ; 0205A0E4 1820a0e3
	bl       Sub_02019C5C             ; 0205A0E8 dbfefeeb
	add      r1, sp, #0               ; 0205A0EC 00108de2
	mov      r0, r4                   ; 0205A0F0 0400a0e1
	bl       Sub_02019D24             ; 0205A0F4 0afffeeb
	add      r0, sp, #3               ; 0205A0F8 03008de2
	mov      r1, r5                   ; 0205A0FC 0510a0e1
	mov      r2, #0xd                 ; 0205A100 0d20a0e3
	bl       MiCpuCopy8               ; 0205A104 fdb7feeb
	add      sp, sp, #0x6c            ; 0205A108 6cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0205A10C 7880bde8


Sub_0205A110::
; Uses multiply instructions
; Contains a loop
; arm at 0x0205A110, 0x1AC bytes
; calls: MiCpuCopy8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205A110 38402de9
	sub      sp, sp, #0x10            ; 0205A114 10d04de2
	ldr      lr, [pc, #0x18c]         ; 0205A118 8ce19fe5
	mov      r4, r1                   ; 0205A11C 0140a0e1
	mov      r1, #0                   ; 0205A120 0010a0e3
	mov      ip, #7                   ; 0205A124 07c0a0e3
.loc_0205A128:
	smull    r2, r3, lr, r1           ; 0205A128 9e21c3e0
	add      r3, r1, r3               ; 0205A12C 033081e0
	lsr      r2, r1, #0x1f            ; 0205A130 a12fa0e1
	add      r3, r2, r3, asr #2       ; 0205A134 433182e0
	smull    r2, r3, ip, r3           ; 0205A138 9c23c3e0
	sub      r3, r1, r2               ; 0205A13C 023041e0
	add      r2, r0, r3               ; 0205A140 032080e0
	ldrb     r3, [r0, r1]             ; 0205A144 0130d0e7
	ldrb     r2, [r2, #0xd]           ; 0205A148 0d20d2e5
	eor      r2, r3, r2               ; 0205A14C 022023e0
	strb     r2, [r4, r1]             ; 0205A150 0120c4e7
	add      r1, r1, #1               ; 0205A154 011081e2
	cmp      r1, #0xd                 ; 0205A158 0d0051e3
	blt      .loc_0205A128            ; 0205A15C f1ffffba
	mov      r5, #0                   ; 0205A160 0050a0e3
.loc_0205A164:
	add      r3, r4, r5               ; 0205A164 053084e0
	add      r1, r0, r5               ; 0205A168 051080e0
	ldrb     r2, [r3, #3]             ; 0205A16C 0320d3e5
	ldrb     r1, [r1, #0xd]           ; 0205A170 0d10d1e5
	add      r5, r5, #1               ; 0205A174 015085e2
	cmp      r5, #7                   ; 0205A178 070055e3
	eor      r1, r2, r1               ; 0205A17C 011022e0
	strb     r1, [r3, #3]             ; 0205A180 0310c3e5
	blt      .loc_0205A164            ; 0205A184 f6ffffba
	; ptr 0x021500B4
	ldr      r0, [pc, #0x120]         ; 0205A188 20019fe5
	mov      r3, #0                   ; 0205A18C 0030a0e3
.loc_0205A190:
	ldr      r1, [r0, #4]             ; 0205A190 041090e5
	ldrb     r2, [r4, r3]             ; 0205A194 0320d4e7
	ldrsb    r1, [r1, r3]             ; 0205A198 d31091e1
	eor      r1, r2, r1               ; 0205A19C 011022e0
	strb     r1, [r4, r3]             ; 0205A1A0 0310c4e7
	add      r3, r3, #1               ; 0205A1A4 013083e2
	cmp      r3, #0xd                 ; 0205A1A8 0d0053e3
	blt      .loc_0205A190            ; 0205A1AC f7ffffba
	add      r5, sp, #0               ; 0205A1B0 00508de2
	mov      r0, r4                   ; 0205A1B4 0400a0e1
	mov      r1, r5                   ; 0205A1B8 0510a0e1
	mov      r2, #0xd                 ; 0205A1BC 0d20a0e3
	bl       MiCpuCopy8               ; 0205A1C0 ceb7feeb
	; ptr 0x0211C334
	ldr      r1, [pc, #0xe8]          ; 0205A1C4 e8109fe5
	mov      r3, #0                   ; 0205A1C8 0030a0e3
.loc_0205A1CC:
	ldrb     r2, [r5, r3]             ; 0205A1CC 0320d5e7
	ldrb     r0, [r1, r3]             ; 0205A1D0 0300d1e7
	add      r3, r3, #1               ; 0205A1D4 013083e2
	cmp      r3, #0xd                 ; 0205A1D8 0d0053e3
	strb     r2, [r4, r0]             ; 0205A1DC 0020c4e7
	blt      .loc_0205A1CC            ; 0205A1E0 f9ffffba
	; ptr 0x021500B4
	ldr      r0, [pc, #0xc4]          ; 0205A1E4 c4009fe5
	mov      r3, #0                   ; 0205A1E8 0030a0e3
.loc_0205A1EC:
	ldr      r1, [r0, #0xc]           ; 0205A1EC 0c1090e5
	ldrb     r2, [r4, r3]             ; 0205A1F0 0320d4e7
	ldrsb    r1, [r1, r3]             ; 0205A1F4 d31091e1
	eor      r1, r2, r1               ; 0205A1F8 011022e0
	strb     r1, [r4, r3]             ; 0205A1FC 0310c4e7
	add      r3, r3, #1               ; 0205A200 013083e2
	cmp      r3, #0xd                 ; 0205A204 0d0053e3
	blt      .loc_0205A1EC            ; 0205A208 f7ffffba
	; ptr 0x0211C341
	ldr      r2, [pc, #0xa4]          ; 0205A20C a4209fe5
	mov      r5, #0                   ; 0205A210 0050a0e3
.loc_0205A214:
	ldrb     r3, [r4, r5]             ; 0205A214 0530d4e7
	asr      r0, r3, #4               ; 0205A218 4302a0e1
	and      r1, r0, #0xf             ; 0205A21C 0f1000e2
	and      r0, r3, #0xf             ; 0205A220 0f0003e2
	ldrb     r1, [r2, r1]             ; 0205A224 0110d2e7
	ldrb     r0, [r2, r0]             ; 0205A228 0000d2e7
	orr      r0, r0, r1, lsl #4       ; 0205A22C 010280e1
	strb     r0, [r4, r5]             ; 0205A230 0500c4e7
	add      r5, r5, #1               ; 0205A234 015085e2
	cmp      r5, #0xd                 ; 0205A238 0d0055e3
	blt      .loc_0205A214            ; 0205A23C f4ffffba
	mov      r1, #0                   ; 0205A240 0010a0e3
.loc_0205A244:
	add      r0, r4, r1               ; 0205A244 010084e0
	ldrb     r3, [r4, r1]             ; 0205A248 0130d4e7
	ldrb     r2, [r0, #6]             ; 0205A24C 0620d0e5
	eor      r2, r3, r2               ; 0205A250 022023e0
	strb     r2, [r4, r1]             ; 0205A254 0120c4e7
	ldrb     r3, [r0, #3]             ; 0205A258 0330d0e5
	ldrb     r2, [r0, #9]             ; 0205A25C 0920d0e5
	eor      r2, r3, r2               ; 0205A260 022023e0
	strb     r2, [r0, #3]             ; 0205A264 0320c0e5
	ldrb     r3, [r0, #6]             ; 0205A268 0630d0e5
	and      r2, r2, #0xff            ; 0205A26C ff2002e2
	eor      r2, r3, r2               ; 0205A270 022023e0
	strb     r2, [r0, #6]             ; 0205A274 0620c0e5
	ldrb     r3, [r0, #9]             ; 0205A278 0930d0e5
	ldrb     r2, [r4, r1]             ; 0205A27C 0120d4e7
	eor      r2, r3, r2               ; 0205A280 022023e0
	strb     r2, [r0, #9]             ; 0205A284 0920c0e5
	ldrb     r0, [r4, r1]             ; 0205A288 0100d4e7
	ldrb     r2, [r4, #0xc]           ; 0205A28C 0c20d4e5
	add      r1, r1, #1               ; 0205A290 011081e2
	cmp      r1, #3                   ; 0205A294 030051e3
	eor      r0, r2, r0               ; 0205A298 000022e0
	strb     r0, [r4, #0xc]           ; 0205A29C 0c00c4e5
	blt      .loc_0205A244            ; 0205A2A0 e7ffffba
	add      sp, sp, #0x10            ; 0205A2A4 10d08de2
	pop      {r3, r4, r5, pc}         ; 0205A2A8 3880bde8
	.word    0x92492493          ; 0205A2AC
	.word    0x021500B4          ; 0205A2B0
	.word    0x0211C334          ; 0205A2B4
	.word    0x0211C341          ; 0205A2B8


Sub_0205A2BC::
; Leaf function (calls nothing)
; arm at 0x0205A2BC, 0x70 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0x41                ; 0205A2BC 410050e3
	blo      .loc_0205A2D0            ; 0205A2C0 0200003a
	cmp      r0, #0x5a                ; 0205A2C4 5a0050e3
	subls    r0, r0, #0x41            ; 0205A2C8 41004092
	bxls     lr                       ; 0205A2CC 1eff2f91
.loc_0205A2D0:
	cmp      r0, #0x61                ; 0205A2D0 610050e3
	blo      .loc_0205A2E8            ; 0205A2D4 0300003a
	cmp      r0, #0x7a                ; 0205A2D8 7a0050e3
	subls    r0, r0, #0x61            ; 0205A2DC 61004092
	addls    r0, r0, #0x1a            ; 0205A2E0 1a008092
	bxls     lr                       ; 0205A2E4 1eff2f91
.loc_0205A2E8:
	cmp      r0, #0x30                ; 0205A2E8 300050e3
	blo      .loc_0205A300            ; 0205A2EC 0300003a
	cmp      r0, #0x39                ; 0205A2F0 390050e3
	subls    r0, r0, #0x30            ; 0205A2F4 30004092
	addls    r0, r0, #0x34            ; 0205A2F8 34008092
	bxls     lr                       ; 0205A2FC 1eff2f91
.loc_0205A300:
	cmp      r0, #0x2b                ; 0205A300 2b0050e3
	moveq    r0, #0x3e                ; 0205A304 3e00a003
	bxeq     lr                       ; 0205A308 1eff2f01
	cmp      r0, #0x2f                ; 0205A30C 2f0050e3
	moveq    r0, #0x3f                ; 0205A310 3f00a003
	bxeq     lr                       ; 0205A314 1eff2f01
	cmp      r0, #0x3d                ; 0205A318 3d0050e3
	movne    r0, #1                   ; 0205A31C 0100a013
	moveq    r0, #0                   ; 0205A320 0000a003
	rsb      r0, r0, #0               ; 0205A324 000060e2
	bx       lr                       ; 0205A328 1eff2fe1


Sub_0205A32C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0205A32C, 0x158 bytes
; calls: Sub_0205A2BC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0205A32C f04f2de9
	sub      sp, sp, #0x14            ; 0205A330 14d04de2
	add      r4, r2, r2, lsl #1       ; 0205A334 824082e0
	str      r0, [sp]                 ; 0205A338 00008de5
	cmp      r3, r4, lsr #2           ; 0205A33C 240153e1
	lsr      r0, r4, #2               ; 0205A340 2401a0e1
	andhs    r7, r2, #3               ; 0205A344 03700222
	str      r1, [sp, #4]             ; 0205A348 04108de5
	str      r0, [sp, #8]             ; 0205A34C 08008de5
	subhs    fp, r2, r7               ; 0205A350 07b04220
	bhs      .loc_0205A364            ; 0205A354 0200002a
	add      sp, sp, #0x14            ; 0205A358 14d08de2
	mvn      r0, #0                   ; 0205A35C 0000e0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205A360 f08fbde8
.loc_0205A364:
	cmp      fp, #0                   ; 0205A364 00005be3
	mov      r8, #0                   ; 0205A368 0080a0e3
	ble      .loc_0205A3EC            ; 0205A36C 1e0000da
	add      r5, sp, #0x10            ; 0205A370 10508de2
	mov      r4, #6                   ; 0205A374 0640a0e3
.loc_0205A378:
	ldr      r0, [sp]                 ; 0205A378 00009de5
	mov      r6, #0                   ; 0205A37C 0060a0e3
	mov      sb, r6                   ; 0205A380 0690a0e1
	add      sl, r0, r8               ; 0205A384 08a080e0
.loc_0205A388:
	ldrb     r0, [sl, sb]             ; 0205A388 0900dae7
	bl       Sub_0205A2BC             ; 0205A38C caffffeb
	rsb      r1, sb, #3               ; 0205A390 031069e2
	mul      r2, r1, r4               ; 0205A394 910402e0
	orr      r6, r6, r0, lsl r2       ; 0205A398 106286e1
	add      sb, sb, #1               ; 0205A39C 019089e2
	cmp      sb, #4                   ; 0205A3A0 040059e3
	blt      .loc_0205A388            ; 0205A3A4 f7ffffba
	asr      r0, r8, #1               ; 0205A3A8 c800a0e1
	add      r0, r8, r0, lsr #30      ; 0205A3AC 200f88e0
	asr      r0, r0, #2               ; 0205A3B0 4001a0e1
	add      r1, r0, r0, lsl #1       ; 0205A3B4 801080e0
	ldr      r0, [sp, #4]             ; 0205A3B8 04009de5
	mov      r2, #0                   ; 0205A3BC 0020a0e3
	str      r6, [sp, #0x10]          ; 0205A3C0 10608de5
	add      r1, r0, r1               ; 0205A3C4 011080e0
.loc_0205A3C8:
	rsb      r0, r2, #2               ; 0205A3C8 020062e2
	ldrb     r0, [r5, r0]             ; 0205A3CC 0000d5e7
	strb     r0, [r1, r2]             ; 0205A3D0 0200c1e7
	add      r2, r2, #1               ; 0205A3D4 012082e2
	cmp      r2, #3                   ; 0205A3D8 030052e3
	blt      .loc_0205A3C8            ; 0205A3DC f9ffffba
	add      r8, r8, #4               ; 0205A3E0 048088e2
	cmp      r8, fp                   ; 0205A3E4 0b0058e1
	blt      .loc_0205A378            ; 0205A3E8 e2ffffba
.loc_0205A3EC:
	cmp      r7, #0                   ; 0205A3EC 000057e3
	beq      .loc_0205A478            ; 0205A3F0 2000000a
	mov      r5, #0                   ; 0205A3F4 0050a0e3
	mov      r6, r5                   ; 0205A3F8 0560a0e1
	str      r5, [sp, #0xc]           ; 0205A3FC 0c508de5
	ble      .loc_0205A43C            ; 0205A400 0d0000da
	ldr      r0, [sp]                 ; 0205A404 00009de5
	mov      sb, r5                   ; 0205A408 0590a0e1
	add      r4, r0, fp               ; 0205A40C 0b4080e0
	mov      r8, #6                   ; 0205A410 0680a0e3
.loc_0205A414:
	ldrb     r0, [r4, r6]             ; 0205A414 0600d4e7
	bl       Sub_0205A2BC             ; 0205A418 a7ffffeb
	rsb      r1, r6, #3               ; 0205A41C 031066e2
	mul      r2, r1, r8               ; 0205A420 910802e0
	orr      r5, r5, r0, lsl r2       ; 0205A424 105285e1
	add      r6, r6, #1               ; 0205A428 016086e2
	cmp      r6, r7                   ; 0205A42C 070056e1
	orr      sb, sb, r5               ; 0205A430 059089e1
	blt      .loc_0205A414            ; 0205A434 f6ffffba
	str      sb, [sp, #0xc]           ; 0205A438 0c908de5
.loc_0205A43C:
	cmp      r7, #0                   ; 0205A43C 000057e3
	mov      r3, #0                   ; 0205A440 0030a0e3
	ble      .loc_0205A478            ; 0205A444 0b0000da
	add      r1, fp, fp, lsl #1       ; 0205A448 8b108be0
	asr      r0, r1, #1               ; 0205A44C c100a0e1
	add      r1, r1, r0, lsr #30      ; 0205A450 201f81e0
	ldr      r0, [sp, #4]             ; 0205A454 04009de5
	add      r2, r0, r1, asr #2       ; 0205A458 412180e0
	add      r1, sp, #0xc             ; 0205A45C 0c108de2
.loc_0205A460:
	rsb      r0, r3, #2               ; 0205A460 020063e2
	ldrb     r0, [r1, r0]             ; 0205A464 0000d1e7
	strb     r0, [r2, r3]             ; 0205A468 0300c2e7
	add      r3, r3, #1               ; 0205A46C 013083e2
	cmp      r3, r7                   ; 0205A470 070053e1
	blt      .loc_0205A460            ; 0205A474 f9ffffba
.loc_0205A478:
	ldr      r0, [sp, #8]             ; 0205A478 08009de5
	add      sp, sp, #0x14            ; 0205A47C 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205A480 f08fbde8


Sub_0205A484::
; General logic (not yet identified)
; arm at 0x0205A484, 0x88 bytes
; calls: Sub_0204E570, Sub_02057E00, Sub_02058A48, Sub_0204DF4C, Sub_02057EC8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205A484 10402de9
	sub      sp, sp, #0x10            ; 0205A488 10d04de2
	bl       Sub_0204E570             ; 0205A48C 37d0ffeb
	mov      r4, r0                   ; 0205A490 0040a0e1
	mov      r0, #0x10                ; 0205A494 1000a0e3
	bl       Sub_02057E00             ; 0205A498 58f6ffeb
	cmp      r4, #1                   ; 0205A49C 010054e3
	bne      .loc_0205A4F0            ; 0205A4A0 1200001a
	ldrb     r1, [r0, #0xd0a]         ; 0205A4A4 0a1dd0e5
	mov      r0, #0                   ; 0205A4A8 0000a0e3
	str      r1, [sp]                 ; 0205A4AC 00108de5
	str      r0, [sp, #4]             ; 0205A4B0 04008de5
	str      r0, [sp, #8]             ; 0205A4B4 08008de5
	str      r0, [sp, #0xc]           ; 0205A4B8 0c008de5
	bl       Sub_02058A48             ; 0205A4BC 61f9ffeb
	; func pointer
	ldr      r1, [pc, #0x40]          ; 0205A4C0 40109fe5
	add      r0, sp, #0               ; 0205A4C4 00008de2
	bl       Sub_0204DF4C             ; 0205A4C8 9fceffeb
	cmp      r0, #1                   ; 0205A4CC 010050e3
	beq      .loc_0205A4DC            ; 0205A4D0 0100000a
	cmp      r0, #4                   ; 0205A4D4 040050e3
	blt      .loc_0205A4FC            ; 0205A4D8 070000ba
.loc_0205A4DC:
	mov      r0, #1                   ; 0205A4DC 0100a0e3
	bl       Sub_02057EC8             ; 0205A4E0 78f6ffeb
	add      sp, sp, #0x10            ; 0205A4E4 10d08de2
	mov      r0, #0x11                ; 0205A4E8 1100a0e3
	pop      {r4, pc}                 ; 0205A4EC 1080bde8
.loc_0205A4F0:
	add      sp, sp, #0x10            ; 0205A4F0 10d08de2
	mov      r0, #1                   ; 0205A4F4 0100a0e3
	pop      {r4, pc}                 ; 0205A4F8 1080bde8
.loc_0205A4FC:
	mov      r0, #2                   ; 0205A4FC 0200a0e3
	add      sp, sp, #0x10            ; 0205A500 10d08de2
	pop      {r4, pc}                 ; 0205A504 1080bde8
	; func pointer -> Sub_02056FBC
	.word    0x02056FBC          ; 0205A508


Sub_0205A50C::
; Contains a loop
; arm at 0x0205A50C, 0xD4 bytes
; calls: Sub_02057EA8, Sub_02057E00, Sub_0204E570, Sub_0205A5E0, Timer_0205A644, Sub_0205A6D4, Sub_0205A700, Sub_0205A790 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205A50C 38402de9
	bl       Sub_02057EA8             ; 0205A510 64f6ffeb
	mov      r4, r0                   ; 0205A514 0040a0e1
	mov      r0, #0x10                ; 0205A518 1000a0e3
	bl       Sub_02057E00             ; 0205A51C 37f6ffeb
	mov      r5, r0                   ; 0205A520 0050a0e1
	bl       Sub_0204E570             ; 0205A524 11d0ffeb
	cmp      r0, #9                   ; 0205A528 090050e3
	bne      .loc_0205A59C            ; 0205A52C 1a00001a
	sub      r0, r4, #0xa             ; 0205A530 0a0044e2
	cmp      r0, #5                   ; 0205A534 050050e3
	addls    pc, pc, r0, lsl #2       ; 0205A538 00f18f90
	b        .loc_0205A5D8            ; 0205A53C 250000ea
.loc_0205A540:
	b        .loc_0205A558            ; 0205A540 040000ea
.loc_0205A544:
	b        .loc_0205A590            ; 0205A544 110000ea
.loc_0205A548:
	b        .loc_0205A564            ; 0205A548 050000ea
.loc_0205A54C:
	b        .loc_0205A570            ; 0205A54C 070000ea
.loc_0205A550:
	b        .loc_0205A578            ; 0205A550 080000ea
.loc_0205A554:
	b        .loc_0205A584            ; 0205A554 0a0000ea
.loc_0205A558:
	mov      r0, r5                   ; 0205A558 0500a0e1
	bl       Sub_0205A5E0             ; 0205A55C 1f0000eb
.loc_0205A560:
	b        .loc_0205A594            ; 0205A560 0b0000ea
.loc_0205A564:
	mov      r0, r5                   ; 0205A564 0500a0e1
	bl       Timer_0205A644           ; 0205A568 350000eb
	b        .loc_0205A560            ; 0205A56C fbffffea
.loc_0205A570:
	bl       Sub_0205A6D4             ; 0205A570 570000eb
	b        .loc_0205A560            ; 0205A574 f9ffffea
.loc_0205A578:
	mov      r0, r5                   ; 0205A578 0500a0e1
	bl       Sub_0205A700             ; 0205A57C 5f0000eb
	b        .loc_0205A560            ; 0205A580 f6ffffea
.loc_0205A584:
	mov      r0, r5                   ; 0205A584 0500a0e1
	bl       Sub_0205A790             ; 0205A588 800000eb
	b        .loc_0205A594            ; 0205A58C 000000ea
.loc_0205A590:
	bl       Sub_0205A7B0             ; 0205A590 860000eb
.loc_0205A594:
	mov      r4, r0                   ; 0205A594 0040a0e1
	b        .loc_0205A5D8            ; 0205A598 0e0000ea
.loc_0205A59C:
	cmp      r4, #0xb                 ; 0205A59C 0b0054e3
	beq      .loc_0205A5B8            ; 0205A5A0 0400000a
	cmp      r4, #0xe                 ; 0205A5A4 0e0054e3
	beq      .loc_0205A5BC            ; 0205A5A8 0300000a
	cmp      r4, #0xf                 ; 0205A5AC 0f0054e3
	bne      .loc_0205A5C4            ; 0205A5B0 0300001a
	b        .loc_0205A584            ; 0205A5B4 f2ffffea
.loc_0205A5B8:
	b        .loc_0205A590            ; 0205A5B8 f4ffffea
.loc_0205A5BC:
	bl       Sub_0205E0B4             ; 0205A5BC bc0e00eb
	bl       Sub_0205DFE4             ; 0205A5C0 870e00eb
.loc_0205A5C4:
	ldrb     r0, [r5, #0xd13]         ; 0205A5C4 130dd5e5
	mov      r1, #2                   ; 0205A5C8 0210a0e3
	mov      r4, #0xb                 ; 0205A5CC 0b40a0e3
	add      r0, r5, r0, lsl #2       ; 0205A5D0 000185e0
	strb     r1, [r0, #0x444]         ; 0205A5D4 4414c0e5
.loc_0205A5D8:
	mov      r0, r4                   ; 0205A5D8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0205A5DC 3880bde8


Sub_0205A5E0::
; General logic (not yet identified)
; arm at 0x0205A5E0, 0x64 bytes
; calls: Sub_02057E00, Sub_0205A7DC, Sub_02073AC0, Sub_02057EC8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205A5E0 f8402de9
	mov      r7, r0                   ; 0205A5E4 0070a0e1
	mov      r0, #1                   ; 0205A5E8 0100a0e3
	bl       Sub_02057E00             ; 0205A5EC 03f6ffeb
	mov      r5, #4                   ; 0205A5F0 0450a0e3
	mov      r6, r0                   ; 0205A5F4 0060a0e1
	mov      r0, r5                   ; 0205A5F8 0500a0e1
	bl       Sub_02057E00             ; 0205A5FC fff5ffeb
	mov      r4, r0                   ; 0205A600 0040a0e1
	mov      r0, r6                   ; 0205A604 0600a0e1
	mov      r1, r7                   ; 0205A608 0710a0e1
	mov      r2, r4                   ; 0205A60C 0420a0e1
	bl       Sub_0205A7DC             ; 0205A610 710000eb
	ldr      r1, [pc, #0x24]          ; 0205A614 24109fe5
	mov      r0, r4                   ; 0205A618 0400a0e1
	str      r5, [r1]                 ; 0205A61C 005081e5
	bl       Sub_02073AC0             ; 0205A620 266500eb
	cmp      r0, #0                   ; 0205A624 000050e3
	moveq    r0, #0xc                 ; 0205A628 0c00a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205A62C f880bd08
	mov      r0, #2                   ; 0205A630 0200a0e3
	bl       Sub_02057EC8             ; 0205A634 23f6ffeb
	mov      r0, #0x11                ; 0205A638 1100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0205A63C f880bde8
	.word    0x02169890          ; 0205A640


Timer_0205A644::
; General logic (not yet identified)
; arm at 0x0205A644, 0x90 bytes, class: timer
; calls: Sub_02073974, Sub_0205A94C, OsGetTick, Thunk_02023F00
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205A644 10402de9
	mov      r4, r0                   ; 0205A648 0040a0e1
	bl       Sub_02073974             ; 0205A64C c86400eb
	cmp      r0, #0                   ; 0205A650 000050e3
	beq      .loc_0205A67C            ; 0205A654 0800000a
	mov      r0, r4                   ; 0205A658 0400a0e1
	bl       Sub_0205A94C             ; 0205A65C ba0000eb
	ldrb     r0, [r4, #0xd0c]         ; 0205A660 0c0dd4e5
	lsl      r0, r0, #0x1b            ; 0205A664 800da0e1
	lsr      r0, r0, #0x1f            ; 0205A668 a00fa0e1
	cmp      r0, #1                   ; 0205A66C 010050e3
	moveq    r0, #0xf                 ; 0205A670 0f00a003
	movne    r0, #0xd                 ; 0205A674 0d00a013
	pop      {r4, pc}                 ; 0205A678 1080bde8
.loc_0205A67C:
	bl       OsGetTick                ; 0205A67C eeb0feeb
	ldr      r2, [r4, #0xcb0]         ; 0205A680 b02c94e5
	mov      r3, #0                   ; 0205A684 0030a0e3
	subs     ip, r0, r2               ; 0205A688 02c050e0
	ldr      r0, [r4, #0xcb4]         ; 0205A68C b40c94e5
	ldr      r2, [pc, #0x38]          ; 0205A690 38209fe5
	sbc      r0, r1, r0               ; 0205A694 0000c1e0
	lsl      r1, r0, #6               ; 0205A698 0013a0e1
	orr      r1, r1, ip, lsr #26      ; 0205A69C 2c1d81e1
	lsl      r0, ip, #6               ; 0205A6A0 0c03a0e1
	bl       Thunk_02023F00           ; 0205A6A4 1526ffeb
	cmp      r1, #0                   ; 0205A6A8 000051e3
	cmpeq    r0, #0xa                 ; 0205A6AC 0a005003
	movlo    r0, #0xc                 ; 0205A6B0 0c00a033
	poplo    {r4, pc}                 ; 0205A6B4 1080bd38
	ldrb     r1, [r4, #0xd13]         ; 0205A6B8 131dd4e5
	mov      r2, #1                   ; 0205A6BC 0120a0e3
	mov      r0, #0xb                 ; 0205A6C0 0b00a0e3
	add      r1, r4, r1, lsl #2       ; 0205A6C4 011184e0
	strb     r2, [r1, #0x444]         ; 0205A6C8 4424c1e5
	pop      {r4, pc}                 ; 0205A6CC 1080bde8
	.word    0x01FF6210          ; 0205A6D0


Sub_0205A6D4::
; General logic (not yet identified)
; arm at 0x0205A6D4, 0x2C bytes
; calls: Sub_02057E00, Sub_0205DF14, Sub_02057EC8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0205A6D4 08402de9
	mov      r0, #8                   ; 0205A6D8 0800a0e3
	bl       Sub_02057E00             ; 0205A6DC c7f5ffeb
	bl       Sub_0205DF14             ; 0205A6E0 0b0e00eb
	cmp      r0, #0                   ; 0205A6E4 000050e3
	moveq    r0, #0xe                 ; 0205A6E8 0e00a003
	popeq    {r3, pc}                 ; 0205A6EC 0880bd08
	mov      r0, #3                   ; 0205A6F0 0300a0e3
	bl       Sub_02057EC8             ; 0205A6F4 f3f5ffeb
	mov      r0, #0x11                ; 0205A6F8 1100a0e3
	pop      {r3, pc}                 ; 0205A6FC 0880bde8


Sub_0205A700::
; General logic (not yet identified)
; arm at 0x0205A700, 0x90 bytes
; calls: Sub_02057E00, Sub_0205E134, Sub_02057FE0, Sub_0205E170, Sub_0205DFE4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205A700 70402de9
	mov      r6, r0                   ; 0205A704 0060a0e1
	mov      r0, #1                   ; 0205A708 0100a0e3
	bl       Sub_02057E00             ; 0205A70C bbf5ffeb
	mov      r4, r0                   ; 0205A710 0040a0e1
	bl       Sub_0205E134             ; 0205A714 860e00eb
	movs     r5, r0                   ; 0205A718 0050b0e1
	beq      .loc_0205A784            ; 0205A71C 1800000a
	ldrb     r0, [r6, #0xd0d]         ; 0205A720 0d0dd6e5
	bl       Sub_02057FE0             ; 0205A724 2df6ffeb
	ldrb     r1, [r4, #0x15]          ; 0205A728 1510d4e5
	cmp      r1, r0                   ; 0205A72C 000051e1
	bne      .loc_0205A73C            ; 0205A730 0100001a
	bl       Sub_0205E170             ; 0205A734 8d0e00eb
	str      r0, [r4, #0x10]          ; 0205A738 100084e5
.loc_0205A73C:
	bl       Sub_0205DFE4             ; 0205A73C 280e00eb
	cmp      r5, #0xb                 ; 0205A740 0b0055e3
	beq      .loc_0205A77C            ; 0205A744 0c00000a
	ldrb     r1, [r6, #0xd13]         ; 0205A748 131dd6e5
	mov      r2, #1                   ; 0205A74C 0120a0e3
	ldr      r0, [pc, #0x34]          ; 0205A750 34009fe5
	add      r1, r6, r1, lsl #2       ; 0205A754 011186e0
	strb     r2, [r1, #0x444]         ; 0205A758 4424c1e5
	ldr      r0, [r0]                 ; 0205A75C 000090e5
	cmp      r0, #4                   ; 0205A760 040050e3
	ldrb     r0, [r4, #0xb]           ; 0205A764 0b00d4e5
	bic      r0, r0, #0xf0            ; 0205A768 f000c0e3
	orreq    r0, r0, #0x10            ; 0205A76C 10008003
	strb     r0, [r4, #0xb]           ; 0205A770 0b00c4e5
	mov      r0, #0xb                 ; 0205A774 0b00a0e3
	pop      {r4, r5, r6, pc}         ; 0205A778 7080bde8
.loc_0205A77C:
	mov      r0, #0xf                 ; 0205A77C 0f00a0e3
	pop      {r4, r5, r6, pc}         ; 0205A780 7080bde8
.loc_0205A784:
	mov      r0, #0xe                 ; 0205A784 0e00a0e3
	pop      {r4, r5, r6, pc}         ; 0205A788 7080bde8
	.word    0x02164FD4          ; 0205A78C


Sub_0205A790::
; General logic (not yet identified)
; arm at 0x0205A790, 0x20 bytes
; calls: Sub_02057F00, Sub_02057FA0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205A790 10402de9
	mov      r4, r0                   ; 0205A794 0040a0e1
	ldrb     r0, [r4, #0xd0d]         ; 0205A798 0d0dd4e5
	bl       Sub_02057F00             ; 0205A79C d7f5ffeb
	ldrb     r0, [r4, #0xd0d]         ; 0205A7A0 0d0dd4e5
	bl       Sub_02057FA0             ; 0205A7A4 fdf5ffeb
	mov      r0, #0x10                ; 0205A7A8 1000a0e3
	pop      {r4, pc}                 ; 0205A7AC 1080bde8


Sub_0205A7B0::
; General logic (not yet identified)
; arm at 0x0205A7B0, 0x2C bytes
; calls: Sub_02072F24, Thunk_02073C54
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0205A7B0 08402de9
	bl       Sub_02072F24             ; 0205A7B4 da6100eb
	cmp      r0, #0                   ; 0205A7B8 000050e3
	movne    r0, #0xb                 ; 0205A7BC 0b00a013
	popne    {r3, pc}                 ; 0205A7C0 0880bd18
	bl       Thunk_02073C54           ; 0205A7C4 226500eb
	cmp      r0, #0                   ; 0205A7C8 000050e3
	cmnne    r0, #0x27                ; 0205A7CC 27007013
	moveq    r0, #9                   ; 0205A7D0 0900a003
	movne    r0, #0xb                 ; 0205A7D4 0b00a013
	pop      {r3, pc}                 ; 0205A7D8 0880bde8


Sub_0205A7DC::
; General logic (not yet identified)
; arm at 0x0205A7DC, 0xC8 bytes
; calls: MiCpuCopy8, Sub_02057FE0, Sub_0205A8A4, Sub_0205A8F8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205A7DC 70402de9
	mov      r6, r0                   ; 0205A7E0 0060a0e1
	mov      r4, r2                   ; 0205A7E4 0240a0e1
	mov      r5, r1                   ; 0205A7E8 0150a0e1
	; ptr 0x0211C36C
	ldr      r0, [pc, #0xac]          ; 0205A7EC ac009fe5
	mov      r1, r4                   ; 0205A7F0 0410a0e1
	mov      r2, #0x58                ; 0205A7F4 5820a0e3
	bl       MiCpuCopy8               ; 0205A7F8 40b6feeb
	ldr      r0, [r6]                 ; 0205A7FC 000096e5
	str      r0, [r4, #4]             ; 0205A800 040084e5
	ldr      r0, [r6, #4]             ; 0205A804 040096e5
	str      r0, [r4, #8]             ; 0205A808 080084e5
	ldrb     r0, [r5, #0xd0d]         ; 0205A80C 0d0dd5e5
	cmp      r0, #6                   ; 0205A810 060050e3
	pophs    {r4, r5, r6, pc}         ; 0205A814 7080bd28
	bl       Sub_02057FE0             ; 0205A818 f0f5ffeb
	add      r5, r5, r0, lsl #8       ; 0205A81C 005485e0
	ldrb     r0, [r5, #0xc0]          ; 0205A820 c000d5e5
	cmp      r0, #0                   ; 0205A824 000050e3
	mov      r0, #0                   ; 0205A828 0000a0e3
	beq      .loc_0205A870            ; 0205A82C 0f00000a
	str      r0, [r4, #0xc]           ; 0205A830 0c0084e5
	add      r0, r5, #0xc0            ; 0205A834 c00085e2
	bl       Sub_0205A8A4             ; 0205A838 190000eb
	str      r0, [r4, #0x10]          ; 0205A83C 100084e5
	ldrb     r0, [r5, #0xd0]          ; 0205A840 d000d5e5
	bl       Sub_0205A8F8             ; 0205A844 2b0000eb
	str      r0, [r4, #0x14]          ; 0205A848 140084e5
	add      r0, r5, #0xc4            ; 0205A84C c40085e2
	bl       Sub_0205A8A4             ; 0205A850 130000eb
	str      r0, [r4, #0x18]          ; 0205A854 180084e5
	add      r0, r5, #0xc8            ; 0205A858 c80085e2
	bl       Sub_0205A8A4             ; 0205A85C 100000eb
	str      r0, [r4, #0x1c]          ; 0205A860 1c0084e5
	add      r0, r5, #0xcc            ; 0205A864 cc0085e2
	bl       Sub_0205A8A4             ; 0205A868 0d0000eb
	b        .loc_0205A888            ; 0205A86C 050000ea
.loc_0205A870:
	mov      r1, #1                   ; 0205A870 0110a0e3
	str      r1, [r4, #0xc]           ; 0205A874 0c1084e5
	str      r0, [r4, #0x10]          ; 0205A878 100084e5
	str      r0, [r4, #0x14]          ; 0205A87C 140084e5
	str      r0, [r4, #0x18]          ; 0205A880 180084e5
	str      r0, [r4, #0x1c]          ; 0205A884 1c0084e5
.loc_0205A888:
	str      r0, [r4, #0x20]          ; 0205A888 200084e5
	mov      r1, #0x240               ; 0205A88C 091da0e3
	mov      r0, #0                   ; 0205A890 0000a0e3
	str      r1, [r4, #0x2c]          ; 0205A894 2c1084e5
	str      r0, [r4, #0x30]          ; 0205A898 300084e5
	pop      {r4, r5, r6, pc}         ; 0205A89C 7080bde8
	.word    0x0211C36C          ; 0205A8A0


Sub_0205A8A4::
; Leaf function (calls nothing)
; arm at 0x0205A8A4, 0x54 bytes
; called from 2 known site(s)
	.arm
	ldrb     r3, [r0]                 ; 0205A8A4 0030d0e5
	ldrb     r2, [r0, #1]             ; 0205A8A8 0120d0e5
	ldrb     r1, [r0, #2]             ; 0205A8AC 0210d0e5
	lsl      r3, r3, #0x18            ; 0205A8B0 033ca0e1
	orr      r3, r3, #0               ; 0205A8B4 003083e3
	orr      r2, r3, r2, lsl #16      ; 0205A8B8 022883e1
	ldrb     r0, [r0, #3]             ; 0205A8BC 0300d0e5
	orr      r1, r2, r1, lsl #8       ; 0205A8C0 011482e1
	orr      r3, r1, r0               ; 0205A8C4 003081e1
	lsr      r1, r3, #0x18            ; 0205A8C8 231ca0e1
	lsr      r0, r3, #8               ; 0205A8CC 2304a0e1
	lsl      r2, r3, #8               ; 0205A8D0 0324a0e1
	lsl      r3, r3, #0x18            ; 0205A8D4 033ca0e1
	and      r1, r1, #0xff            ; 0205A8D8 ff1001e2
	and      r0, r0, #0xff00          ; 0205A8DC ff0c00e2
	and      r2, r2, #0xff0000        ; 0205A8E0 ff2802e2
	orr      r0, r1, r0               ; 0205A8E4 000081e1
	and      r1, r3, #0xff000000      ; 0205A8E8 ff1403e2
	orr      r0, r2, r0               ; 0205A8EC 000082e1
	orr      r0, r1, r0               ; 0205A8F0 000081e1
	bx       lr                       ; 0205A8F4 1eff2fe1


Sub_0205A8F8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0205A8F8, 0x54 bytes
; called from 1 known site(s)
	.arm
	rsb      r1, r0, #0x20            ; 0205A8F8 201060e2
	cmp      r1, #0                   ; 0205A8FC 000051e3
	mvn      r3, #0                   ; 0205A900 0030e0e3
	mov      r0, #0                   ; 0205A904 0000a0e3
	ble      .loc_0205A91C            ; 0205A908 030000da
.loc_0205A90C:
	add      r0, r0, #1               ; 0205A90C 010080e2
	cmp      r0, r1                   ; 0205A910 010050e1
	lsl      r3, r3, #1               ; 0205A914 8330a0e1
	blt      .loc_0205A90C            ; 0205A918 fbffffba
.loc_0205A91C:
	lsr      r1, r3, #0x18            ; 0205A91C 231ca0e1
	lsr      r0, r3, #8               ; 0205A920 2304a0e1
	lsl      r2, r3, #8               ; 0205A924 0324a0e1
	lsl      r3, r3, #0x18            ; 0205A928 033ca0e1
	and      r1, r1, #0xff            ; 0205A92C ff1001e2
	and      r0, r0, #0xff00          ; 0205A930 ff0c00e2
	and      r2, r2, #0xff0000        ; 0205A934 ff2802e2
	orr      r0, r1, r0               ; 0205A938 000081e1
	and      r1, r3, #0xff000000      ; 0205A93C ff1403e2
	orr      r0, r2, r0               ; 0205A940 000082e1
	orr      r0, r1, r0               ; 0205A944 000081e1
	bx       lr                       ; 0205A948 1eff2fe1


Sub_0205A94C::
; General logic (not yet identified)
; arm at 0x0205A94C, 0x88 bytes
; calls: Sub_02057FE0, Sub_0205A8A4, Sub_020739AC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205A94C 10402de9
	sub      sp, sp, #8               ; 0205A950 08d04de2
	mov      r4, r0                   ; 0205A954 0040a0e1
	ldrb     r0, [r4, #0xd0d]         ; 0205A958 0d0dd4e5
	cmp      r0, #6                   ; 0205A95C 060050e3
	addhs    sp, sp, #8               ; 0205A960 08d08d22
	pophs    {r4, pc}                 ; 0205A964 1080bd28
	bl       Sub_02057FE0             ; 0205A968 9cf5ffeb
	add      r4, r4, r0, lsl #8       ; 0205A96C 004484e0
	ldrb     r0, [r4, #0xc0]          ; 0205A970 c000d4e5
	ldrb     r2, [r4, #0xc8]          ; 0205A974 c820d4e5
	ldrb     r1, [r4, #0xc9]          ; 0205A978 c910d4e5
	cmp      r0, #0                   ; 0205A97C 000050e3
	ldrb     r3, [r4, #0xca]          ; 0205A980 ca30d4e5
	add      r1, r2, r1               ; 0205A984 011082e0
	ldrb     r2, [r4, #0xcb]          ; 0205A988 cb20d4e5
	add      r1, r3, r1               ; 0205A98C 011083e0
	addne    sp, sp, #8               ; 0205A990 08d08d12
	add      r0, r2, r1               ; 0205A994 010082e0
	popne    {r4, pc}                 ; 0205A998 1080bd18
	cmp      r0, #0                   ; 0205A99C 000050e3
	addeq    sp, sp, #8               ; 0205A9A0 08d08d02
	popeq    {r4, pc}                 ; 0205A9A4 1080bd08
	add      r0, r4, #0xc8            ; 0205A9A8 c80084e2
	bl       Sub_0205A8A4             ; 0205A9AC bcffffeb
	str      r0, [sp, #4]             ; 0205A9B0 04008de5
	add      r0, r4, #0xcc            ; 0205A9B4 cc0084e2
	bl       Sub_0205A8A4             ; 0205A9B8 b9ffffeb
	str      r0, [sp]                 ; 0205A9BC 00008de5
	add      r0, sp, #4               ; 0205A9C0 04008de2
	add      r1, sp, #0               ; 0205A9C4 00108de2
	bl       Sub_020739AC             ; 0205A9C8 f76300eb
	add      sp, sp, #8               ; 0205A9CC 08d08de2
	pop      {r4, pc}                 ; 0205A9D0 1080bde8


Sub_0205A9D4::
; Leaf function (calls nothing)
; arm at 0x0205A9D4, 0x2C bytes
; called from 1 known site(s)
	.arm
	mvn      ip, r3                   ; 0205A9D4 03c0e0e1
	tst      r1, ip                   ; 0205A9D8 0c0011e1
	movne    r0, #0                   ; 0205A9DC 0000a013
	bxne     lr                       ; 0205A9E0 1eff2f11
	mvn      r3, r3, lsl r2           ; 0205A9E4 1332e0e1
	ldr      ip, [r0]                 ; 0205A9E8 00c090e5
	and      r3, ip, r3               ; 0205A9EC 03300ce0
	orr      r1, r3, r1, lsl r2       ; 0205A9F0 111283e1
	str      r1, [r0]                 ; 0205A9F4 001080e5
	mov      r0, #1                   ; 0205A9F8 0100a0e3
	bx       lr                       ; 0205A9FC 1eff2fe1


Sub_0205AA00::
; Leaf function (calls nothing)
; arm at 0x0205AA00, 0x20 bytes
; called from 5 known site(s)
	.arm
	ldr      r2, [r0]                 ; 0205AA00 002090e5
	ldr      r1, [pc, #0x10]          ; 0205AA04 10109fe5
	ldr      r0, [r0, #4]             ; 0205AA08 040090e5
	and      r1, r2, r1               ; 0205AA0C 011002e0
	orr      r1, r1, #0               ; 0205AA10 001081e3
	orr      r0, r0, #0               ; 0205AA14 000080e3
	bx       lr                       ; 0205AA18 1eff2fe1
	.word    0x000007FF          ; 0205AA1C


Thunk_0205AA20::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205AA20, 0x8 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [r0, #8]             ; 0205AA20 080090e5
	bx       lr                       ; 0205AA24 1eff2fe1


Sub_0205AA28::
; Leaf function (calls nothing)
; arm at 0x0205AA28, 0x14 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [r0, #8]             ; 0205AA28 081090e5
	ldr      r0, [r0, #4]             ; 0205AA2C 040090e5
	orr      r1, r1, #0               ; 0205AA30 001081e3
	orr      r0, r0, #0               ; 0205AA34 000080e3
	bx       lr                       ; 0205AA38 1eff2fe1


Thunk_0205AA3C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205AA3C, 0x8 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [r0, #4]             ; 0205AA3C 040090e5
	bx       lr                       ; 0205AA40 1eff2fe1


Sub_0205AA44::
; General logic (not yet identified)
; arm at 0x0205AA44, 0x28 bytes
; calls: Sub_0205A9D4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205AA44 38402de9
	ldr      r3, [pc, #0x18]          ; 0205AA48 18309fe5
	mov      r4, r1                   ; 0205AA4C 0140a0e1
	mov      r1, r2                   ; 0205AA50 0210a0e1
	mov      r2, #0                   ; 0205AA54 0020a0e3
	mov      r5, r0                   ; 0205AA58 0050a0e1
	bl       Sub_0205A9D4             ; 0205AA5C dcffffeb
	str      r4, [r5, #4]             ; 0205AA60 044085e5
	pop      {r3, r4, r5, pc}         ; 0205AA64 3880bde8
	.word    0x000007FF          ; 0205AA68


Thunk_0205AA6C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205AA6C, 0x8 bytes
; called from 2 known site(s)
	.arm
	str      r1, [r0, #8]             ; 0205AA6C 081080e5
	bx       lr                       ; 0205AA70 1eff2fe1


Thunk_0205AA74::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205AA74, 0x8 bytes
; called from 1 known site(s)
	.arm
	stmib    r0, {r1, r2}             ; 0205AA74 060080e9
	bx       lr                       ; 0205AA78 1eff2fe1


Thunk_0205AA7C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205AA7C, 0x8 bytes
; called from 2 known site(s)
	.arm
	str      r1, [r0, #4]             ; 0205AA7C 041080e5
	bx       lr                       ; 0205AA80 1eff2fe1


Sub_0205AA84::
; Leaf function (calls nothing)
; arm at 0x0205AA84, 0x14 bytes
; called from 9 known site(s)
	.arm
	ldr      r1, [r0]                 ; 0205AA84 001090e5
	ldr      r0, [pc, #4]             ; 0205AA88 04009fe5
	and      r0, r0, r1, lsr #11      ; 0205AA8C a10500e0
	bx       lr                       ; 0205AA90 1eff2fe1
	.word    0x001FFFFF          ; 0205AA94


Sub_0205AA98::
; General logic (not yet identified)
; arm at 0x0205AA98, 0x10 bytes
; calls: Sub_0205AA84
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 0205AA98 08402de9
	bl       Sub_0205AA84             ; 0205AA9C f8ffffeb
	and      r0, r0, #3               ; 0205AAA0 030000e2
	pop      {r3, pc}                 ; 0205AAA4 0880bde8


Sub_0205AAA8::
; General logic (not yet identified)
; arm at 0x0205AAA8, 0x30 bytes
; calls: Sub_0205AAD8, Sub_0205AB10
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 0205AAA8 10402de9
	mov      r4, r0                   ; 0205AAAC 0040a0e1
	bl       Sub_0205AAD8             ; 0205AAB0 080000eb
	cmp      r0, #0                   ; 0205AAB4 000050e3
	beq      .loc_0205AAD0            ; 0205AAB8 0400000a
	mov      r0, r4                   ; 0205AABC 0400a0e1
	bl       Sub_0205AB10             ; 0205AAC0 120000eb
	cmp      r0, #0                   ; 0205AAC4 000050e3
	movne    r0, #1                   ; 0205AAC8 0100a013
	popne    {r4, pc}                 ; 0205AACC 1080bd18
.loc_0205AAD0:
	mov      r0, #0                   ; 0205AAD0 0000a0e3
	pop      {r4, pc}                 ; 0205AAD4 1080bde8


Sub_0205AAD8::
; General logic (not yet identified)
; arm at 0x0205AAD8, 0x38 bytes
; calls: Sub_0205AA98, Sub_0205AA84
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 0205AAD8 10402de9
	mov      r4, r0                   ; 0205AADC 0040a0e1
	bl       Sub_0205AA98             ; 0205AAE0 ecffffeb
	cmp      r0, #3                   ; 0205AAE4 030050e3
	bne      .loc_0205AB08            ; 0205AAE8 0600001a
	mov      r0, r4                   ; 0205AAEC 0400a0e1
	bl       Sub_0205AA84             ; 0205AAF0 e3ffffeb
	and      r0, r0, #4               ; 0205AAF4 040000e2
	cmp      r0, #4                   ; 0205AAF8 040050e3
	moveq    r0, #1                   ; 0205AAFC 0100a003
	movne    r0, #0                   ; 0205AB00 0000a013
	pop      {r4, pc}                 ; 0205AB04 1080bde8
.loc_0205AB08:
	mov      r0, #0                   ; 0205AB08 0000a0e3
	pop      {r4, pc}                 ; 0205AB0C 1080bde8


Sub_0205AB10::
; General logic (not yet identified)
; arm at 0x0205AB10, 0x1C bytes
; calls: Sub_0205AA84
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0205AB10 08402de9
	bl       Sub_0205AA84             ; 0205AB14 daffffeb
	and      r0, r0, #8               ; 0205AB18 080000e2
	cmp      r0, #8                   ; 0205AB1C 080050e3
	moveq    r0, #1                   ; 0205AB20 0100a003
	movne    r0, #0                   ; 0205AB24 0000a013
	pop      {r3, pc}                 ; 0205AB28 0880bde8


Sub_0205AB2C::
; General logic (not yet identified)
; arm at 0x0205AB2C, 0x1C bytes
; calls: Sub_0205AA84
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0205AB2C 08402de9
	bl       Sub_0205AA84             ; 0205AB30 d3ffffeb
	and      r0, r0, #0x20            ; 0205AB34 200000e2
	cmp      r0, #0x20                ; 0205AB38 200050e3
	moveq    r0, #1                   ; 0205AB3C 0100a003
	movne    r0, #0                   ; 0205AB40 0000a013
	pop      {r3, pc}                 ; 0205AB44 0880bde8


Thunk_0205AB48::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205AB48, 0xC bytes
; called from 7 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0205AB48 00c09fe5
	bx       ip                       ; 0205AB4C 1cff2fe1
	; func pointer -> Sub_0205AA98
	.word    0x0205AA98          ; 0205AB50


Sub_0205AB54::
; Leaf function (calls nothing)
; arm at 0x0205AB54, 0x18 bytes
; called from 5 known site(s)
	.arm
	ldr      r3, [pc, #8]             ; 0205AB54 08309fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 0205AB58 08c09fe5
	mov      r2, #0xb                 ; 0205AB5C 0b20a0e3
	bx       ip                       ; 0205AB60 1cff2fe1
	.word    0x001FFFFF          ; 0205AB64
	; func pointer -> Sub_0205A9D4
	.word    0x0205A9D4          ; 0205AB68


Sub_0205AB6C::
; General logic (not yet identified)
; arm at 0x0205AB6C, 0x24 bytes
; calls: Sub_0205AA84, Sub_0205AB54
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205AB6C 38402de9
	mov      r5, r0                   ; 0205AB70 0050a0e1
	mov      r4, r1                   ; 0205AB74 0140a0e1
	bl       Sub_0205AA84             ; 0205AB78 c1ffffeb
	bic      r1, r0, #3               ; 0205AB7C 0310c0e3
	mov      r0, r5                   ; 0205AB80 0500a0e1
	orr      r1, r1, r4               ; 0205AB84 041081e1
	bl       Sub_0205AB54             ; 0205AB88 f1ffffeb
	pop      {r3, r4, r5, pc}         ; 0205AB8C 3880bde8


Sub_0205AB90::
; General logic (not yet identified)
; arm at 0x0205AB90, 0x2C bytes
; calls: Sub_0205AA98, Sub_0205AA84, Sub_0205AB54
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 0205AB90 10402de9
	mov      r4, r0                   ; 0205AB94 0040a0e1
	bl       Sub_0205AA98             ; 0205AB98 beffffeb
	cmp      r0, #3                   ; 0205AB9C 030050e3
	popne    {r4, pc}                 ; 0205ABA0 1080bd18
	mov      r0, r4                   ; 0205ABA4 0400a0e1
	bl       Sub_0205AA84             ; 0205ABA8 b5ffffeb
	orr      r1, r0, #4               ; 0205ABAC 041080e3
	mov      r0, r4                   ; 0205ABB0 0400a0e1
	bl       Sub_0205AB54             ; 0205ABB4 e6ffffeb
	pop      {r4, pc}                 ; 0205ABB8 1080bde8


Sub_0205ABBC::
; General logic (not yet identified)
; arm at 0x0205ABBC, 0x30 bytes
; calls: Sub_0205AA84, Sub_0205AB54
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 0205ABBC 10402de9
	mov      r4, r0                   ; 0205ABC0 0040a0e1
	cmp      r1, #0                   ; 0205ABC4 000051e3
	beq      .loc_0205ABD8            ; 0205ABC8 0200000a
	bl       Sub_0205AA84             ; 0205ABCC acffffeb
	orr      r1, r0, #8               ; 0205ABD0 081080e3
	b        .loc_0205ABE0            ; 0205ABD4 010000ea
.loc_0205ABD8:
	bl       Sub_0205AA84             ; 0205ABD8 a9ffffeb
	bic      r1, r0, #8               ; 0205ABDC 0810c0e3
.loc_0205ABE0:
	mov      r0, r4                   ; 0205ABE0 0400a0e1
	bl       Sub_0205AB54             ; 0205ABE4 daffffeb
	pop      {r4, pc}                 ; 0205ABE8 1080bde8


Sub_0205ABEC::
; General logic (not yet identified)
; arm at 0x0205ABEC, 0x30 bytes
; calls: Sub_0205AA84, Sub_0205AB54
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 0205ABEC 10402de9
	mov      r4, r0                   ; 0205ABF0 0040a0e1
	cmp      r1, #0                   ; 0205ABF4 000051e3
	beq      .loc_0205AC08            ; 0205ABF8 0200000a
	bl       Sub_0205AA84             ; 0205ABFC a0ffffeb
	orr      r1, r0, #0x10            ; 0205AC00 101080e3
	b        .loc_0205AC10            ; 0205AC04 010000ea
.loc_0205AC08:
	bl       Sub_0205AA84             ; 0205AC08 9dffffeb
	bic      r1, r0, #0x10            ; 0205AC0C 1010c0e3
.loc_0205AC10:
	mov      r0, r4                   ; 0205AC10 0400a0e1
	bl       Sub_0205AB54             ; 0205AC14 ceffffeb
	pop      {r4, pc}                 ; 0205AC18 1080bde8


Sub_0205AC1C::
; General logic (not yet identified)
; arm at 0x0205AC1C, 0x30 bytes
; calls: Sub_0205AA84, Sub_0205AB54
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0205AC1C 10402de9
	mov      r4, r0                   ; 0205AC20 0040a0e1
	cmp      r1, #0                   ; 0205AC24 000051e3
	beq      .loc_0205AC38            ; 0205AC28 0200000a
	bl       Sub_0205AA84             ; 0205AC2C 94ffffeb
	orr      r1, r0, #0x20            ; 0205AC30 201080e3
	b        .loc_0205AC40            ; 0205AC34 010000ea
.loc_0205AC38:
	bl       Sub_0205AA84             ; 0205AC38 91ffffeb
	bic      r1, r0, #0x20            ; 0205AC3C 2010c0e3
.loc_0205AC40:
	mov      r0, r4                   ; 0205AC40 0400a0e1
	bl       Sub_0205AB54             ; 0205AC44 c2ffffeb
	pop      {r4, pc}                 ; 0205AC48 1080bde8


Sub_0205AC4C::
; General logic (not yet identified)
; arm at 0x0205AC4C, 0x84 bytes
; calls: Memcpy_0201A3F4, Sub_0201A56C, Sub_02019C18, Sub_02019C5C, Sub_02019D24
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205AC4C 38402de9
	sub      sp, sp, #0x170           ; 0205AC50 17de4de2
	mov      r5, r0                   ; 0205AC54 0050a0e1
	str      r5, [sp]                 ; 0205AC58 00508de5
	str      r1, [sp, #4]             ; 0205AC5C 04108de5
	cmp      r2, #0                   ; 0205AC60 000052e3
	bne      .loc_0205AC8C            ; 0205AC64 0800001a
	add      r4, sp, #0x70            ; 0205AC68 70408de2
	mov      r1, #7                   ; 0205AC6C 0710a0e3
	mov      r0, r4                   ; 0205AC70 0400a0e1
	bl       Memcpy_0201A3F4          ; 0205AC74 defdfeeb
	add      r1, sp, #0               ; 0205AC78 00108de2
	mov      r0, r4                   ; 0205AC7C 0400a0e1
	mov      r2, #8                   ; 0205AC80 0820a0e3
	bl       Sub_0201A56C             ; 0205AC84 38fefeeb
	b        .loc_0205ACBC            ; 0205AC88 0b0000ea
.loc_0205AC8C:
	add      r4, sp, #0x18            ; 0205AC8C 18408de2
	mov      r0, r4                   ; 0205AC90 0400a0e1
	bl       Sub_02019C18             ; 0205AC94 dffbfeeb
	add      r1, sp, #0               ; 0205AC98 00108de2
	mov      r0, r4                   ; 0205AC9C 0400a0e1
	mov      r2, #8                   ; 0205ACA0 0820a0e3
	bl       Sub_02019C5C             ; 0205ACA4 ecfbfeeb
	add      r1, sp, #8               ; 0205ACA8 08108de2
	mov      r0, r4                   ; 0205ACAC 0400a0e1
	bl       Sub_02019D24             ; 0205ACB0 1bfcfeeb
	ldrb     r0, [sp, #8]             ; 0205ACB4 0800dde5
	asr      r0, r0, #1               ; 0205ACB8 c000a0e1
.loc_0205ACBC:
	and      r0, r0, #0x7f            ; 0205ACBC 7f0000e2
	orr      r1, r0, #0               ; 0205ACC0 001080e3
	orr      r0, r5, #0               ; 0205ACC4 000085e3
	add      sp, sp, #0x170           ; 0205ACC8 17de8de2
	pop      {r3, r4, r5, pc}         ; 0205ACCC 3880bde8


Sub_0205ACD0::
; Leaf function (calls nothing)
; arm at 0x0205ACD0, 0x20 bytes
; called from 0 known site(s)
	.arm
	mov      r3, r0                   ; 0205ACD0 0030a0e1
	mov      r0, r1                   ; 0205ACD4 0100a0e1
	mov      r1, r2                   ; 0205ACD8 0210a0e1
	ldr      r2, [r3, #0x24]          ; 0205ACDC 242093e5
	; func pointer
	ldr      ip, [pc, #4]             ; 0205ACE0 04c09fe5
	mov      r3, #1                   ; 0205ACE4 0130a0e3
	bx       ip                       ; 0205ACE8 1cff2fe1
	; func pointer -> Sub_0205ACF0
	.word    0x0205ACF0          ; 0205ACEC


Sub_0205ACF0::
; General logic (not yet identified)
; arm at 0x0205ACF0, 0x44 bytes
; calls: Sub_0205AC4C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205ACF0 70402de9
	mov      r4, #0                   ; 0205ACF4 0040a0e3
	mov      r6, r0                   ; 0205ACF8 0060a0e1
	sub      r0, r4, #1               ; 0205ACFC 010044e2
	and      r0, r6, r0               ; 0205AD00 000006e0
	cmp      r0, #0                   ; 0205AD04 000050e3
	mov      r5, r1                   ; 0205AD08 0150a0e1
	movle    r0, r4                   ; 0205AD0C 0400a0d1
	pople    {r4, r5, r6, pc}         ; 0205AD10 7080bdd8
	mov      r1, r2                   ; 0205AD14 0210a0e1
	mov      r2, r3                   ; 0205AD18 0320a0e1
	bl       Sub_0205AC4C             ; 0205AD1C caffffeb
	cmp      r5, r1                   ; 0205AD20 010055e1
	cmpeq    r6, r0                   ; 0205AD24 00005601
	moveq    r4, #1                   ; 0205AD28 0140a003
	mov      r0, r4                   ; 0205AD2C 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0205AD30 7080bde8


Sub_0205AD34::
; Contains a loop
; arm at 0x0205AD34, 0x50 bytes
; calls: Sub_0205ACF0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205AD34 f8402de9
	mov      r7, r0                   ; 0205AD38 0070a0e1
	mov      r6, r1                   ; 0205AD3C 0160a0e1
	mov      r5, r2                   ; 0205AD40 0250a0e1
	mov      r4, #0                   ; 0205AD44 0040a0e3
.loc_0205AD48:
	mov      r0, r7                   ; 0205AD48 0700a0e1
	mov      r1, r6                   ; 0205AD4C 0610a0e1
	mov      r2, r5                   ; 0205AD50 0520a0e1
	mov      r3, r4                   ; 0205AD54 0430a0e1
	bl       Sub_0205ACF0             ; 0205AD58 e4ffffeb
	cmp      r0, #0                   ; 0205AD5C 000050e3
	movne    r0, #0                   ; 0205AD60 0000a013
	subne    r0, r0, #1               ; 0205AD64 01004012
	andne    r0, r7, r0               ; 0205AD68 00000710
	popne    {r3, r4, r5, r6, r7, pc} ; 0205AD6C f880bd18
	add      r4, r4, #1               ; 0205AD70 014084e2
	cmp      r4, #2                   ; 0205AD74 020054e3
	blt      .loc_0205AD48            ; 0205AD78 f2ffffba
	mov      r0, #0                   ; 0205AD7C 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0205AD80 f880bde8


Sub_0205AD84::
; References strings: "%012llu"
; arm at 0x0205AD84, 0x20 bytes
; calls: Sub_02004F8C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0205AD84 08402de9
	str      r2, [sp]                 ; 0205AD88 00208de5
	mov      r3, r1                   ; 0205AD8C 0130a0e1
	; string "%012llu"
	ldr      r2, [pc, #8]             ; 0205AD90 08209fe5
	mov      r1, #0xd                 ; 0205AD94 0d10a0e3
	bl       Sub_02004F8C             ; 0205AD98 7ba8feeb
	pop      {r3, pc}                 ; 0205AD9C 0880bde8
	; ptr to string "%012llu"
	.word    0x02150140          ; 0205ADA0


Memcpy_0205ADA4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; References strings: "0123456789abcdefghijklmnopqrstuv"
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0205ADA4, 0x6C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205ADA4 70402de9
	ldr      lr, [pc, #0x58]          ; 0205ADA8 58e09fe5
	add      r4, r2, #4               ; 0205ADAC 044082e2
	smull    ip, r2, lr, r4           ; 0205ADB0 9ec4c2e0
	lsr      ip, r4, #0x1f            ; 0205ADB4 a4cfa0e1
	add      r2, ip, r2, asr #1       ; 0205ADB8 c2208ce0
	cmp      r2, #0                   ; 0205ADBC 000052e3
	; string "0123456789abcdefghijklmnopqrstuv"
	ldr      r6, [pc, #0x44]          ; 0205ADC0 44609fe5
	mov      r5, #0                   ; 0205ADC4 0050a0e3
	ble      .loc_0205ADFC            ; 0205ADC8 0b0000da
	add      r4, r3, r2               ; 0205ADCC 024083e0
	sub      lr, r4, #1               ; 0205ADD0 01e044e2
.loc_0205ADD4:
	and      r4, r0, #0x1f            ; 0205ADD4 1f4000e2
	ldrsb    r4, [r6, r4]             ; 0205ADD8 d44096e1
	lsr      r0, r0, #5               ; 0205ADDC a002a0e1
	lsr      ip, r1, #5               ; 0205ADE0 a1c2a0e1
	strb     r4, [lr, -r5]            ; 0205ADE4 05404ee7
	add      r5, r5, #1               ; 0205ADE8 015085e2
	orr      r0, r0, r1, lsl #27      ; 0205ADEC 810d80e1
	mov      r1, ip                   ; 0205ADF0 0c10a0e1
	cmp      r5, r2                   ; 0205ADF4 020055e1
	blt      .loc_0205ADD4            ; 0205ADF8 f5ffffba
.loc_0205ADFC:
	mov      r0, #0                   ; 0205ADFC 0000a0e3
	strb     r0, [r3, r2]             ; 0205AE00 0200c3e7
	pop      {r4, r5, r6, pc}         ; 0205AE04 7080bde8
	.word    0x66666667          ; 0205AE08
	; ptr to string "0123456789abcdefghijklmnopqrstuv"
	.word    0x02150148          ; 0205AE0C


Format_0205AE10::
; References strings: "%s%c%c%c%c%s"
; arm at 0x0205AE10, 0x94 bytes, class: format
; calls: Sub_0205AA00, Memcpy_0205ADA4, Thunk_0205AA20, Sub_02004F8C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205AE10 f8402de9
	sub      sp, sp, #0x40            ; 0205AE14 40d04de2
	mov      r4, r0                   ; 0205AE18 0040a0e1
	mov      r5, r1                   ; 0205AE1C 0150a0e1
	mov      r7, r2                   ; 0205AE20 0270a0e1
	bl       Sub_0205AA00             ; 0205AE24 f5feffeb
	add      r6, sp, #0x29            ; 0205AE28 29608de2
	mov      r2, #0x2b                ; 0205AE2C 2b20a0e3
	mov      r3, r6                   ; 0205AE30 0630a0e1
	bl       Memcpy_0205ADA4          ; 0205AE34 daffffeb
	mov      r0, r4                   ; 0205AE38 0400a0e1
	bl       Thunk_0205AA20           ; 0205AE3C f7feffeb
	add      r4, sp, #0x14            ; 0205AE40 14408de2
	mov      r1, #0                   ; 0205AE44 0010a0e3
	mov      r2, #0x20                ; 0205AE48 2020a0e3
	mov      r3, r4                   ; 0205AE4C 0430a0e1
	bl       Memcpy_0205ADA4          ; 0205AE50 d3ffffeb
	lsr      r1, r5, #0x18            ; 0205AE54 251ca0e1
	and      r1, r1, #0xff            ; 0205AE58 ff1001e2
	str      r1, [sp]                 ; 0205AE5C 00108de5
	lsr      r1, r5, #0x10            ; 0205AE60 2518a0e1
	and      r1, r1, #0xff            ; 0205AE64 ff1001e2
	str      r1, [sp, #4]             ; 0205AE68 04108de5
	lsr      r1, r5, #8               ; 0205AE6C 2514a0e1
	and      r1, r1, #0xff            ; 0205AE70 ff1001e2
	str      r1, [sp, #8]             ; 0205AE74 08108de5
	and      r1, r5, #0xff            ; 0205AE78 ff1005e2
	str      r1, [sp, #0xc]           ; 0205AE7C 0c108de5
	; string "%s%c%c%c%c%s"
	ldr      r2, [pc, #0x18]          ; 0205AE80 18209fe5
	mov      r0, r7                   ; 0205AE84 0700a0e1
	mov      r3, r6                   ; 0205AE88 0630a0e1
	mov      r1, #0x15                ; 0205AE8C 1510a0e3
	str      r4, [sp, #0x10]          ; 0205AE90 10408de5
	bl       Sub_02004F8C             ; 0205AE94 3ca8feeb
	add      sp, sp, #0x40            ; 0205AE98 40d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0205AE9C f880bde8
	; ptr to string "%s%c%c%c%c%s"
	.word    0x0215016C          ; 0205AEA0


Sub_0205AEA4::
; General logic (not yet identified)
; arm at 0x0205AEA4, 0x80 bytes
; calls: MiCpuFill8, Sub_0205AF24, Sub_0205AB6C, Memcpy_0201A4F0, Sub_0201A5BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205AEA4 f8402de9
	sub      sp, sp, #0x400           ; 0205AEA8 01db4de2
	mov      r4, #0x40                ; 0205AEAC 4040a0e3
	mov      r5, #0                   ; 0205AEB0 0050a0e3
	mov      r6, r1                   ; 0205AEB4 0160a0e1
	mov      r7, r0                   ; 0205AEB8 0070a0e1
	mov      r1, r5                   ; 0205AEBC 0510a0e1
	mov      r2, r4                   ; 0205AEC0 0420a0e1
	bl       MiCpuFill8               ; 0205AEC4 2fb4feeb
	add      r0, r7, #4               ; 0205AEC8 040087e2
	str      r4, [r7]                 ; 0205AECC 004087e5
	str      r5, [r7, #0x1c]          ; 0205AED0 1c5087e5
	str      r6, [r7, #0x24]          ; 0205AED4 246087e5
	bl       Sub_0205AF24             ; 0205AED8 110000eb
	mov      r1, r5                   ; 0205AEDC 0510a0e1
	add      r0, r7, #0x10            ; 0205AEE0 100087e2
	bl       Sub_0205AB6C             ; 0205AEE4 20ffffeb
	add      r4, sp, #0               ; 0205AEE8 00408de2
	ldr      r1, [pc, #0x2c]          ; 0205AEEC 2c109fe5
	mov      r0, r4                   ; 0205AEF0 0400a0e1
	bl       Memcpy_0201A4F0          ; 0205AEF4 7dfdfeeb
	mov      r0, r4                   ; 0205AEF8 0400a0e1
	mov      r1, r7                   ; 0205AEFC 0710a0e1
	mov      r2, #0x3c                ; 0205AF00 3c20a0e3
	bl       Sub_0201A5BC             ; 0205AF04 acfdfeeb
	str      r0, [r7, #0x3c]          ; 0205AF08 3c0087e5
	ldr      r0, [r7, #0x20]          ; 0205AF0C 200097e5
	orr      r0, r0, #1               ; 0205AF10 010080e3
	str      r0, [r7, #0x20]          ; 0205AF14 200087e5
	add      sp, sp, #0x400           ; 0205AF18 01db8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0205AF1C f880bde8
	.word    0xEDB88320          ; 0205AF20


Sub_0205AF24::
; Uses multiply instructions
; Contains a loop
; arm at 0x0205AF24, 0xBC bytes
; calls: Display_020075D8, Sub_02060C28, Sub_0205AA44, Thunk_0205AA6C, Sub_0205AB6C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0205AF24 78402de9
	sub      sp, sp, #0x34            ; 0205AF28 34d04de2
	add      r4, sp, #0               ; 0205AF2C 00408de2
	mov      r6, r0                   ; 0205AF30 0060a0e1
	mov      r0, r4                   ; 0205AF34 0400a0e1
	bl       Display_020075D8         ; 0205AF38 a6b1feeb
	mov      r2, #1                   ; 0205AF3C 0120a0e3
.loc_0205AF40:
	add      r0, r4, r2, lsl #2       ; 0205AF40 020184e0
	ldr      r1, [r4, r2, lsl #2]     ; 0205AF44 021194e7
	ldr      r0, [r0, #-4]            ; 0205AF48 040010e5
	eor      r0, r1, r0               ; 0205AF4C 000021e0
	str      r0, [r4, r2, lsl #2]     ; 0205AF50 020184e7
	add      r2, r2, #1               ; 0205AF54 012082e2
	cmp      r2, #8                   ; 0205AF58 080052e3
	blo      .loc_0205AF40            ; 0205AF5C f7ffff3a
	add      r0, sp, #0x20            ; 0205AF60 20008de2
	ldr      r5, [sp, #0x1c]          ; 0205AF64 1c509de5
	mov      r4, #0                   ; 0205AF68 0040a0e3
	bl       Sub_02060C28             ; 0205AF6C 2d1700eb
	ldr      r0, [sp, #0x30]          ; 0205AF70 30009de5
	cmp      r0, #0                   ; 0205AF74 000050e3
	beq      .loc_0205AF88            ; 0205AF78 0200000a
	ldr      r1, [sp, #0x20]          ; 0205AF7C 20109de5
	ldr      r2, [sp, #0x24]          ; 0205AF80 24209de5
	b        .loc_0205AF90            ; 0205AF84 010000ea
.loc_0205AF88:
	ldr      r1, [sp, #0x28]          ; 0205AF88 28109de5
	ldr      r2, [sp, #0x2c]          ; 0205AF8C 2c209de5
.loc_0205AF90:
	mov      r0, r6                   ; 0205AF90 0600a0e1
	bl       Sub_0205AA44             ; 0205AF94 aafeffeb
	ldr      r0, [pc, #0x34]          ; 0205AF98 34009fe5
	ldr      r1, [pc, #0x34]          ; 0205AF9C 34109fe5
	umull    r3, r2, r5, r0           ; 0205AFA0 953082e0
	mla      r2, r5, r1, r2           ; 0205AFA4 952122e0
	ldr      r1, [pc, #0x2c]          ; 0205AFA8 2c109fe5
	mla      r2, r4, r0, r2           ; 0205AFAC 942022e0
	adds     r0, r3, r1               ; 0205AFB0 010093e0
	mov      r0, r6                   ; 0205AFB4 0600a0e1
	adc      r1, r2, #0               ; 0205AFB8 0010a2e2
	bl       Thunk_0205AA6C           ; 0205AFBC aafeffeb
	mov      r0, r6                   ; 0205AFC0 0600a0e1
	mov      r1, #1                   ; 0205AFC4 0110a0e3
	bl       Sub_0205AB6C             ; 0205AFC8 e7feffeb
	add      sp, sp, #0x34            ; 0205AFCC 34d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0205AFD0 7880bde8
	.word    0x6C078965          ; 0205AFD4
	.word    0x5D588B65          ; 0205AFD8
	.word    0x00269EC3          ; 0205AFDC


Sub_0205AFE0::
; General logic (not yet identified)
; arm at 0x0205AFE0, 0x6C bytes
; calls: Sub_02060C28, Sub_0205AA00
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0205AFE0 18402de9
	sub      sp, sp, #0x14            ; 0205AFE4 14d04de2
	mov      r4, r0                   ; 0205AFE8 0040a0e1
	add      r0, sp, #0               ; 0205AFEC 00008de2
	bl       Sub_02060C28             ; 0205AFF0 0c1700eb
	ldr      r0, [sp, #0x10]          ; 0205AFF4 10009de5
	cmp      r0, #0                   ; 0205AFF8 000050e3
	mov      r0, r4                   ; 0205AFFC 0400a0e1
	beq      .loc_0205B028            ; 0205B000 0800000a
	bl       Sub_0205AA00             ; 0205B004 7dfeffeb
	ldr      r2, [sp, #4]             ; 0205B008 04209de5
	ldr      ip, [sp]                 ; 0205B00C 00c09de5
	cmp      r2, r1                   ; 0205B010 010052e1
	cmpeq    ip, r0                   ; 0205B014 00005c01
	moveq    r0, #1                   ; 0205B018 0100a003
	add      sp, sp, #0x14            ; 0205B01C 14d08de2
	movne    r0, #0                   ; 0205B020 0000a013
	pop      {r3, r4, pc}             ; 0205B024 1880bde8
.loc_0205B028:
	bl       Sub_0205AA00             ; 0205B028 74feffeb
	ldr      r2, [sp, #0xc]           ; 0205B02C 0c209de5
	ldr      ip, [sp, #8]             ; 0205B030 08c09de5
	cmp      r2, r1                   ; 0205B034 010052e1
	cmpeq    ip, r0                   ; 0205B038 00005c01
	moveq    r0, #1                   ; 0205B03C 0100a003
	movne    r0, #0                   ; 0205B040 0000a013
	add      sp, sp, #0x14            ; 0205B044 14d08de2
	pop      {r3, r4, pc}             ; 0205B048 1880bde8


Sub_0205B04C::
; General logic (not yet identified)
; arm at 0x0205B04C, 0x18 bytes
; calls: Sub_0205AA98
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0205B04C 08402de9
	bl       Sub_0205AA98             ; 0205B050 90feffeb
	cmp      r0, #1                   ; 0205B054 010050e3
	moveq    r0, #1                   ; 0205B058 0100a003
	movne    r0, #0                   ; 0205B05C 0000a013
	pop      {r3, pc}                 ; 0205B060 0880bde8


Thunk_0205B064::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205B064, 0x10 bytes
; called from 3 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0205B064 04c09fe5
	add      r0, r0, #0x10            ; 0205B068 100080e2
	bx       ip                       ; 0205B06C 1cff2fe1
	; func pointer -> Sub_0205B04C
	.word    0x0205B04C          ; 0205B070


Sub_0205B074::
; General logic (not yet identified)
; arm at 0x0205B074, 0x18 bytes
; calls: Sub_0205AA98
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0205B074 08402de9
	bl       Sub_0205AA98             ; 0205B078 86feffeb
	cmp      r0, #0                   ; 0205B07C 000050e3
	movne    r0, #1                   ; 0205B080 0100a013
	moveq    r0, #0                   ; 0205B084 0000a003
	pop      {r3, pc}                 ; 0205B088 0880bde8


Thunk_0205B08C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205B08C, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0205B08C 00c09fe5
	bx       ip                       ; 0205B090 1cff2fe1
	; func pointer -> Sub_0205B074
	.word    0x0205B074          ; 0205B094


Sub_0205B098::
; General logic (not yet identified)
; arm at 0x0205B098, 0x1C bytes
; calls: Thunk_02061294, Sub_0205AEA4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0205B098 10402de9
	mov      r4, r0                   ; 0205B09C 0040a0e1
	bl       Thunk_02061294           ; 0205B0A0 7b1800eb
	mov      r1, r0                   ; 0205B0A4 0010a0e1
	mov      r0, r4                   ; 0205B0A8 0400a0e1
	bl       Sub_0205AEA4             ; 0205B0AC 7cffffeb
	pop      {r4, pc}                 ; 0205B0B0 1080bde8


Sub_0205B0B4::
; General logic (not yet identified)
; arm at 0x0205B0B4, 0x48 bytes
; calls: Memcpy_0201A4F0, Sub_0201A5BC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205B0B4 38402de9
	sub      sp, sp, #0x400           ; 0205B0B8 01db4de2
	add      r4, sp, #0               ; 0205B0BC 00408de2
	mov      r5, r0                   ; 0205B0C0 0050a0e1
	ldr      r1, [pc, #0x2c]          ; 0205B0C4 2c109fe5
	mov      r0, r4                   ; 0205B0C8 0400a0e1
	bl       Memcpy_0201A4F0          ; 0205B0CC 07fdfeeb
	mov      r0, r4                   ; 0205B0D0 0400a0e1
	mov      r1, r5                   ; 0205B0D4 0510a0e1
	mov      r2, #0x3c                ; 0205B0D8 3c20a0e3
	bl       Sub_0201A5BC             ; 0205B0DC 36fdfeeb
	ldr      r1, [r5, #0x3c]          ; 0205B0E0 3c1095e5
	cmp      r0, r1                   ; 0205B0E4 010050e1
	moveq    r0, #1                   ; 0205B0E8 0100a003
	movne    r0, #0                   ; 0205B0EC 0000a013
	add      sp, sp, #0x400           ; 0205B0F0 01db8de2
	pop      {r3, r4, r5, pc}         ; 0205B0F4 3880bde8
	.word    0xEDB88320          ; 0205B0F8


Sub_0205B0FC::
; General logic (not yet identified)
; arm at 0x0205B0FC, 0x68 bytes
; calls: Sub_0205AA98, Sub_02060C28, Sub_0205AA00
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0205B0FC 18402de9
	sub      sp, sp, #0x14            ; 0205B100 14d04de2
	mov      r4, r0                   ; 0205B104 0040a0e1
	add      r0, r4, #0x10            ; 0205B108 100084e2
	bl       Sub_0205AA98             ; 0205B10C 61feffeb
	cmp      r0, #0                   ; 0205B110 000050e3
	addeq    sp, sp, #0x14            ; 0205B114 14d08d02
	moveq    r0, #1                   ; 0205B118 0100a003
	popeq    {r3, r4, pc}             ; 0205B11C 1880bd08
	add      r0, sp, #0               ; 0205B120 00008de2
	bl       Sub_02060C28             ; 0205B124 bf1600eb
	ldr      r0, [sp, #0x10]          ; 0205B128 10009de5
	cmp      r0, #0                   ; 0205B12C 000050e3
	addeq    sp, sp, #0x14            ; 0205B130 14d08d02
	moveq    r0, #0                   ; 0205B134 0000a003
	popeq    {r3, r4, pc}             ; 0205B138 1880bd08
	add      r0, r4, #0x10            ; 0205B13C 100084e2
	bl       Sub_0205AA00             ; 0205B140 2efeffeb
	ldr      r2, [sp, #4]             ; 0205B144 04209de5
	ldr      ip, [sp]                 ; 0205B148 00c09de5
	cmp      r2, r1                   ; 0205B14C 010052e1
	cmpeq    ip, r0                   ; 0205B150 00005c01
	moveq    r0, #1                   ; 0205B154 0100a003
	movne    r0, #0                   ; 0205B158 0000a013
	add      sp, sp, #0x14            ; 0205B15C 14d08de2
	pop      {r3, r4, pc}             ; 0205B160 1880bde8


Sub_0205B164::
; General logic (not yet identified)
; arm at 0x0205B164, 0x28 bytes
; calls: Sub_0205B04C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0205B164 10402de9
	mov      r4, r0                   ; 0205B168 0040a0e1
	add      r0, r4, #0x10            ; 0205B16C 100084e2
	bl       Sub_0205B04C             ; 0205B170 b5ffffeb
	cmp      r0, #0                   ; 0205B174 000050e3
	ldrne    r0, [r4, #0x1c]          ; 0205B178 1c009415
	cmpne    r0, #0                   ; 0205B17C 00005013
	movgt    r0, #1                   ; 0205B180 0100a0c3
	movle    r0, #0                   ; 0205B184 0000a0d3
	pop      {r4, pc}                 ; 0205B188 1080bde8


Sub_0205B18C::
; General logic (not yet identified)
; arm at 0x0205B18C, 0x5C bytes
; calls: Memcpy_0201A4F0, Sub_0201A5BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205B18C 38402de9
	sub      sp, sp, #0x400           ; 0205B190 01db4de2
	mov      r5, r0                   ; 0205B194 0050a0e1
	add      r3, r5, #0x10            ; 0205B198 103085e2
	mov      ip, r2                   ; 0205B19C 02c0a0e1
	ldm      r1, {r0, r1, r2}         ; 0205B1A0 070091e8
	stm      r3, {r0, r1, r2}         ; 0205B1A4 070083e8
	add      r4, sp, #0               ; 0205B1A8 00408de2
	ldr      r1, [pc, #0x30]          ; 0205B1AC 30109fe5
	mov      r0, r4                   ; 0205B1B0 0400a0e1
	str      ip, [r5, #0x1c]          ; 0205B1B4 1cc085e5
	bl       Memcpy_0201A4F0          ; 0205B1B8 ccfcfeeb
	mov      r0, r4                   ; 0205B1BC 0400a0e1
	mov      r1, r5                   ; 0205B1C0 0510a0e1
	mov      r2, #0x3c                ; 0205B1C4 3c20a0e3
	bl       Sub_0201A5BC             ; 0205B1C8 fbfcfeeb
	ldr      r1, [r5, #0x20]          ; 0205B1CC 201095e5
	str      r0, [r5, #0x3c]          ; 0205B1D0 3c0085e5
	orr      r0, r1, #1               ; 0205B1D4 010081e3
	str      r0, [r5, #0x20]          ; 0205B1D8 200085e5
	add      sp, sp, #0x400           ; 0205B1DC 01db8de2
	pop      {r3, r4, r5, pc}         ; 0205B1E0 3880bde8
	.word    0xEDB88320          ; 0205B1E4


Thunk_0205B1E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205B1E8, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0205B1E8 00c09fe5
	bx       ip                       ; 0205B1EC 1cff2fe1
	; func pointer -> Sub_0205B1F4
	.word    0x0205B1F4          ; 0205B1F0


Sub_0205B1F4::
; Leaf function (calls nothing)
; arm at 0x0205B1F4, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0, #0x20]          ; 0205B1F4 200090e5
	and      r0, r0, #1               ; 0205B1F8 010000e2
	cmp      r0, #1                   ; 0205B1FC 010050e3
	moveq    r0, #1                   ; 0205B200 0100a003
	movne    r0, #0                   ; 0205B204 0000a013
	bx       lr                       ; 0205B208 1eff2fe1


Thunk_0205B20C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205B20C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0205B20C 00c09fe5
	bx       ip                       ; 0205B210 1cff2fe1
	; func pointer -> Sub_0205B218
	.word    0x0205B218          ; 0205B214


Sub_0205B218::
; General logic (not yet identified)
; arm at 0x0205B218, 0x48 bytes
; calls: Memcpy_0201A4F0, Sub_0201A5BC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205B218 38402de9
	sub      sp, sp, #0x400           ; 0205B21C 01db4de2
	mov      r5, r0                   ; 0205B220 0050a0e1
	ldr      r0, [r5, #0x20]          ; 0205B224 200095e5
	add      r4, sp, #0               ; 0205B228 00408de2
	bic      r2, r0, #1               ; 0205B22C 0120c0e3
	ldr      r1, [pc, #0x24]          ; 0205B230 24109fe5
	mov      r0, r4                   ; 0205B234 0400a0e1
	str      r2, [r5, #0x20]          ; 0205B238 202085e5
	bl       Memcpy_0201A4F0          ; 0205B23C abfcfeeb
	mov      r0, r4                   ; 0205B240 0400a0e1
	mov      r1, r5                   ; 0205B244 0510a0e1
	mov      r2, #0x3c                ; 0205B248 3c20a0e3
	bl       Sub_0201A5BC             ; 0205B24C dafcfeeb
	str      r0, [r5, #0x3c]          ; 0205B250 3c0085e5
	add      sp, sp, #0x400           ; 0205B254 01db8de2
	pop      {r3, r4, r5, pc}         ; 0205B258 3880bde8
	.word    0xEDB88320          ; 0205B25C


Sub_0205B260::
; General logic (not yet identified)
; arm at 0x0205B260, 0x60 bytes
; calls: Sub_0205AA98, Sub_0205AA28, Sub_0205AD34, Thunk_0205AA3C
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205B260 38402de9
	mov      r4, r1                   ; 0205B264 0140a0e1
	mov      r5, r0                   ; 0205B268 0050a0e1
	mov      r0, r4                   ; 0205B26C 0400a0e1
	bl       Sub_0205AA98             ; 0205B270 08feffeb
	cmp      r0, #1                   ; 0205B274 010050e3
	beq      .loc_0205B2B0            ; 0205B278 0c00000a
	cmp      r0, #2                   ; 0205B27C 020050e3
	beq      .loc_0205B290            ; 0205B280 0200000a
	cmp      r0, #3                   ; 0205B284 030050e3
	beq      .loc_0205B2A4            ; 0205B288 0500000a
	b        .loc_0205B2B8            ; 0205B28C 090000ea
.loc_0205B290:
	mov      r0, r4                   ; 0205B290 0400a0e1
	bl       Sub_0205AA28             ; 0205B294 e3fdffeb
	ldr      r2, [r5, #0x24]          ; 0205B298 242095e5
	bl       Sub_0205AD34             ; 0205B29C a4feffeb
	pop      {r3, r4, r5, pc}         ; 0205B2A0 3880bde8
.loc_0205B2A4:
	mov      r0, r4                   ; 0205B2A4 0400a0e1
	bl       Thunk_0205AA3C           ; 0205B2A8 e3fdffeb
	pop      {r3, r4, r5, pc}         ; 0205B2AC 3880bde8
.loc_0205B2B0:
	mvn      r0, #0                   ; 0205B2B0 0000e0e3
	pop      {r3, r4, r5, pc}         ; 0205B2B4 3880bde8
.loc_0205B2B8:
	mov      r0, #0                   ; 0205B2B8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0205B2BC 3880bde8


Sub_0205B2C0::
; General logic (not yet identified)
; arm at 0x0205B2C0, 0x34 bytes
; calls: Sub_0205AC4C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0205B2C0 08402de9
	mov      r3, r0                   ; 0205B2C4 0030a0e1
	ldr      r0, [r3, #0x1c]          ; 0205B2C8 1c0093e5
	mov      r2, #0                   ; 0205B2CC 0020a0e3
	mov      r1, r2                   ; 0205B2D0 0210a0e1
	cmp      r0, #0                   ; 0205B2D4 000050e3
	beq      .loc_0205B2EC            ; 0205B2D8 0300000a
	ldr      r1, [r3, #0x24]          ; 0205B2DC 241093e5
	mov      r2, #1                   ; 0205B2E0 0120a0e3
	bl       Sub_0205AC4C             ; 0205B2E4 58feffeb
	mov      r2, r0                   ; 0205B2E8 0020a0e1
.loc_0205B2EC:
	mov      r0, r2                   ; 0205B2EC 0200a0e1
	pop      {r3, pc}                 ; 0205B2F0 0880bde8


Sub_0205B2F4::
; General logic (not yet identified)
; arm at 0x0205B2F4, 0x3C bytes
; calls: MiCpuFill8, Thunk_0205AA74, Sub_0205AB6C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205B2F4 70402de9
	mov      r5, r1                   ; 0205B2F8 0150a0e1
	mov      r4, r2                   ; 0205B2FC 0240a0e1
	mov      r6, r0                   ; 0205B300 0060a0e1
	mov      r1, #0                   ; 0205B304 0010a0e3
	mov      r2, #0xc                 ; 0205B308 0c20a0e3
	bl       MiCpuFill8               ; 0205B30C 1db3feeb
	mov      r0, r6                   ; 0205B310 0600a0e1
	mov      r1, r5                   ; 0205B314 0510a0e1
	mov      r2, r4                   ; 0205B318 0420a0e1
	bl       Thunk_0205AA74           ; 0205B31C d4fdffeb
	mov      r0, r6                   ; 0205B320 0600a0e1
	mov      r1, #2                   ; 0205B324 0210a0e3
	bl       Sub_0205AB6C             ; 0205B328 0ffeffeb
	pop      {r4, r5, r6, pc}         ; 0205B32C 7080bde8


Sub_0205B330::
; General logic (not yet identified)
; arm at 0x0205B330, 0x54 bytes
; calls: MiCpuFill8, Thunk_0205B064, Thunk_0205AA7C, Sub_0205AB6C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205B330 38402de9
	mov      r4, r1                   ; 0205B334 0140a0e1
	mov      r5, r0                   ; 0205B338 0050a0e1
	mov      r0, r4                   ; 0205B33C 0400a0e1
	mov      r1, #0                   ; 0205B340 0010a0e3
	mov      r2, #0xc                 ; 0205B344 0c20a0e3
	bl       MiCpuFill8               ; 0205B348 0eb3feeb
	mov      r0, r5                   ; 0205B34C 0500a0e1
	bl       Thunk_0205B064           ; 0205B350 43ffffeb
	cmp      r0, #0                   ; 0205B354 000050e3
	addeq    r0, r5, #4               ; 0205B358 04008502
	ldmeq    r0, {r0, r1, r2}         ; 0205B35C 07009008
	stmeq    r4, {r0, r1, r2}         ; 0205B360 07008408
	popeq    {r3, r4, r5, pc}         ; 0205B364 3880bd08
	ldr      r1, [r5, #0x1c]          ; 0205B368 1c1095e5
	mov      r0, r4                   ; 0205B36C 0400a0e1
	bl       Thunk_0205AA7C           ; 0205B370 c1fdffeb
	mov      r0, r4                   ; 0205B374 0400a0e1
	mov      r1, #3                   ; 0205B378 0310a0e3
	bl       Sub_0205AB6C             ; 0205B37C fafdffeb
	pop      {r3, r4, r5, pc}         ; 0205B380 3880bde8


Sub_0205B384::
; General logic (not yet identified)
; arm at 0x0205B384, 0x34 bytes
; calls: MiCpuFill8, Thunk_0205AA7C, Sub_0205AB6C
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205B384 38402de9
	mov      r4, r1                   ; 0205B388 0140a0e1
	mov      r5, r0                   ; 0205B38C 0050a0e1
	mov      r1, #0                   ; 0205B390 0010a0e3
	mov      r2, #0xc                 ; 0205B394 0c20a0e3
	bl       MiCpuFill8               ; 0205B398 fab2feeb
	mov      r0, r5                   ; 0205B39C 0500a0e1
	mov      r1, r4                   ; 0205B3A0 0410a0e1
	bl       Thunk_0205AA7C           ; 0205B3A4 b4fdffeb
	mov      r0, r5                   ; 0205B3A8 0500a0e1
	mov      r1, #3                   ; 0205B3AC 0310a0e3
	bl       Sub_0205AB6C             ; 0205B3B0 edfdffeb
	pop      {r3, r4, r5, pc}         ; 0205B3B4 3880bde8


Sub_0205B3B8::
; Leaf function (calls nothing)
; arm at 0x0205B3B8, 0x18 bytes
; called from 3 known site(s)
	.arm
	mov      r3, r0                   ; 0205B3B8 0030a0e1
	mov      r0, r1                   ; 0205B3BC 0100a0e1
	ldr      r1, [r3, #0x24]          ; 0205B3C0 241093e5
	; func pointer
	ldr      ip, [pc]                 ; 0205B3C4 00c09fe5
	bx       ip                       ; 0205B3C8 1cff2fe1
	; func pointer -> Format_0205AE10
	.word    0x0205AE10          ; 0205B3CC


Sub_0205B3D0::
; General logic (not yet identified)
; arm at 0x0205B3D0, 0xE4 bytes
; calls: Sub_0205AA98, Thunk_0205AA3C, Sub_0205AA00, Thunk_0205AA20, Sub_0205AA28
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205B3D0 f8402de9
	mov      r4, r1                   ; 0205B3D4 0140a0e1
	mov      r7, r0                   ; 0205B3D8 0070a0e1
	bl       Sub_0205AA98             ; 0205B3DC adfdffeb
	mov      r5, r0                   ; 0205B3E0 0050a0e1
	mov      r0, r4                   ; 0205B3E4 0400a0e1
	bl       Sub_0205AA98             ; 0205B3E8 aafdffeb
	cmp      r5, r0                   ; 0205B3EC 000055e1
	movne    r0, #0                   ; 0205B3F0 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205B3F4 f880bd18
	cmp      r5, #3                   ; 0205B3F8 030055e3
	bne      .loc_0205B424            ; 0205B3FC 0800001a
	mov      r0, r7                   ; 0205B400 0700a0e1
	bl       Thunk_0205AA3C           ; 0205B404 8cfdffeb
	mov      r5, r0                   ; 0205B408 0050a0e1
	mov      r0, r4                   ; 0205B40C 0400a0e1
	bl       Thunk_0205AA3C           ; 0205B410 89fdffeb
	cmp      r5, r0                   ; 0205B414 000055e1
	moveq    r0, #1                   ; 0205B418 0100a003
	movne    r0, #0                   ; 0205B41C 0000a013
	pop      {r3, r4, r5, r6, r7, pc} ; 0205B420 f880bde8
.loc_0205B424:
	cmp      r5, #1                   ; 0205B424 010055e3
	bne      .loc_0205B478            ; 0205B428 1200001a
	mov      r0, r7                   ; 0205B42C 0700a0e1
	bl       Sub_0205AA00             ; 0205B430 72fdffeb
	mov      r5, r0                   ; 0205B434 0050a0e1
	mov      r6, r1                   ; 0205B438 0160a0e1
	mov      r0, r4                   ; 0205B43C 0400a0e1
	bl       Sub_0205AA00             ; 0205B440 6efdffeb
	cmp      r6, r1                   ; 0205B444 010056e1
	cmpeq    r5, r0                   ; 0205B448 00005501
	bne      .loc_0205B470            ; 0205B44C 0700001a
	mov      r0, r7                   ; 0205B450 0700a0e1
	bl       Thunk_0205AA20           ; 0205B454 71fdffeb
	mov      r5, r0                   ; 0205B458 0050a0e1
	mov      r0, r4                   ; 0205B45C 0400a0e1
	bl       Thunk_0205AA20           ; 0205B460 6efdffeb
	cmp      r5, r0                   ; 0205B464 000055e1
	moveq    r0, #1                   ; 0205B468 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205B46C f880bd08
.loc_0205B470:
	mov      r0, #0                   ; 0205B470 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0205B474 f880bde8
.loc_0205B478:
	cmp      r5, #2                   ; 0205B478 020055e3
	bne      .loc_0205B4AC            ; 0205B47C 0a00001a
	mov      r0, r7                   ; 0205B480 0700a0e1
	bl       Sub_0205AA28             ; 0205B484 67fdffeb
	mov      r5, r0                   ; 0205B488 0050a0e1
	mov      r6, r1                   ; 0205B48C 0160a0e1
	mov      r0, r4                   ; 0205B490 0400a0e1
	bl       Sub_0205AA28             ; 0205B494 63fdffeb
	cmp      r6, r1                   ; 0205B498 010056e1
	cmpeq    r5, r0                   ; 0205B49C 00005501
	moveq    r0, #1                   ; 0205B4A0 0100a003
	movne    r0, #0                   ; 0205B4A4 0000a013
	pop      {r3, r4, r5, r6, r7, pc} ; 0205B4A8 f880bde8
.loc_0205B4AC:
	mov      r0, #0                   ; 0205B4AC 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0205B4B0 f880bde8


Sub_0205B4B4::
; General logic (not yet identified)
; arm at 0x0205B4B4, 0x88 bytes
; calls: Sub_0205AA98, Sub_0205AAA8, Sub_0205AA28, Sub_0205AD84, Format_0205AE10
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0205B4B4 30402de9
	sub      sp, sp, #0x24            ; 0205B4B8 24d04de2
	mov      r4, r1                   ; 0205B4BC 0140a0e1
	mov      r5, r0                   ; 0205B4C0 0050a0e1
	mov      r0, r4                   ; 0205B4C4 0400a0e1
	bl       Sub_0205AA98             ; 0205B4C8 72fdffeb
	cmp      r0, #3                   ; 0205B4CC 030050e3
	mov      r0, r4                   ; 0205B4D0 0400a0e1
	bne      .loc_0205B4E4            ; 0205B4D4 0200001a
	bl       Sub_0205AAA8             ; 0205B4D8 72fdffeb
	add      sp, sp, #0x24            ; 0205B4DC 24d08de2
	pop      {r4, r5, pc}             ; 0205B4E0 3080bde8
.loc_0205B4E4:
	bl       Sub_0205AA98             ; 0205B4E4 6bfdffeb
	cmp      r0, #2                   ; 0205B4E8 020050e3
	mov      r0, r4                   ; 0205B4EC 0400a0e1
	bne      .loc_0205B514            ; 0205B4F0 0700001a
	bl       Sub_0205AA28             ; 0205B4F4 4bfdffeb
	mov      r3, r0                   ; 0205B4F8 0030a0e1
	mov      r2, r1                   ; 0205B4FC 0120a0e1
	add      r0, sp, #0x15            ; 0205B500 15008de2
	mov      r1, r3                   ; 0205B504 0310a0e1
	bl       Sub_0205AD84             ; 0205B508 1dfeffeb
	add      sp, sp, #0x24            ; 0205B50C 24d08de2
	pop      {r4, r5, pc}             ; 0205B510 3080bde8
.loc_0205B514:
	bl       Sub_0205AA98             ; 0205B514 5ffdffeb
	cmp      r0, #1                   ; 0205B518 010050e3
	addne    sp, sp, #0x24            ; 0205B51C 24d08d12
	popne    {r4, r5, pc}             ; 0205B520 3080bd18
	ldr      r1, [r5, #0x24]          ; 0205B524 241095e5
	add      r2, sp, #0               ; 0205B528 00208de2
	mov      r0, r4                   ; 0205B52C 0400a0e1
	bl       Format_0205AE10          ; 0205B530 36feffeb
	add      sp, sp, #0x24            ; 0205B534 24d08de2
	pop      {r4, r5, pc}             ; 0205B538 3080bde8


Sub_0205B53C::
; General logic (not yet identified)
; arm at 0x0205B53C, 0x20 bytes
; calls: Sub_0205B4B4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0205B53C 10402de9
	mov      r4, r0                   ; 0205B540 0040a0e1
	add      r1, r4, #4               ; 0205B544 041084e2
	bl       Sub_0205B4B4             ; 0205B548 d9ffffeb
	mov      r0, r4                   ; 0205B54C 0400a0e1
	add      r1, r4, #0x10            ; 0205B550 101084e2
	bl       Sub_0205B4B4             ; 0205B554 d6ffffeb
	pop      {r4, pc}                 ; 0205B558 1080bde8


GamespySub_0205B55C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205B55C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02150180
	ldr      r1, [pc, #4]             ; 0205B55C 04109fe5
	str      r0, [r1]                 ; 0205B560 000081e5
	bx       lr                       ; 0205B564 1eff2fe1
	.word    0x02150180          ; 0205B568


Thunk_0205B56C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205B56C, 0x10 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02150180
	ldr      r0, [pc, #4]             ; 0205B56C 04009fe5
	ldr      r0, [r0]                 ; 0205B570 000090e5
	bx       lr                       ; 0205B574 1eff2fe1
	.word    0x02150180          ; 0205B578


WifiNet_0205B57C::
; Contains a loop
; arm at 0x0205B57C, 0x114 bytes, class: wifi_net
; calls: MiCpuFill8, Gamespy_0205B948, Sub_0205B690
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0205B57C f0412de9
	ldr      r6, [pc, #0xfc]          ; 0205B580 fc609fe5
	mov      r5, r0                   ; 0205B584 0050a0e1
	ldr      r0, [r6, #4]             ; 0205B588 040096e5
	mov      r4, r1                   ; 0205B58C 0140a0e1
	cmp      r0, #0                   ; 0205B590 000050e3
	ldr      r2, [r5, #0x40]          ; 0205B594 402095e5
	movne    r0, #2                   ; 0205B598 0200a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0205B59C f081bd18
	ldr      r7, [pc, #0xe0]          ; 0205B5A0 e0709fe5
	mov      r8, #0                   ; 0205B5A4 0080a0e3
	mov      r0, r8                   ; 0205B5A8 0800a0e1
	mov      r1, r7                   ; 0205B5AC 0710a0e1
	blx      r2                       ; 0205B5B0 32ff2fe1
	str      r0, [r6, #4]             ; 0205B5B4 040086e5
	cmp      r0, #0                   ; 0205B5B8 000050e3
	moveq    r0, #2                   ; 0205B5BC 0200a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0205B5C0 f081bd08
	mov      r1, r8                   ; 0205B5C4 0810a0e1
	mov      r2, r7                   ; 0205B5C8 0720a0e1
	bl       MiCpuFill8               ; 0205B5CC 6db2feeb
	ldr      r0, [r6, #4]             ; 0205B5D0 040096e5
	mov      r1, r8                   ; 0205B5D4 0810a0e1
	add      r0, r0, #0x1000          ; 0205B5D8 010a80e2
	str      r4, [r0, #0x314]         ; 0205B5DC 144380e5
	str      r8, [r6, #8]             ; 0205B5E0 088086e5
	ldr      r0, [r6, #4]             ; 0205B5E4 040096e5
	mov      r2, #0x1c4               ; 0205B5E8 712fa0e3
	add      r0, r0, #8               ; 0205B5EC 080080e2
	add      r0, r0, #0x1000          ; 0205B5F0 010a80e2
	bl       MiCpuFill8               ; 0205B5F4 63b2feeb
	ldr      r0, [r6, #4]             ; 0205B5F8 040096e5
	ldr      r1, [pc, #0x88]          ; 0205B5FC 88109fe5
	add      r0, r0, #0x1000          ; 0205B600 010a80e2
	str      r1, [r0, #8]             ; 0205B604 081080e5
	ldr      r7, [r6, #4]             ; 0205B608 047096e5
	mov      r4, #4                   ; 0205B60C 0440a0e3
	add      r0, r7, #0x1cc           ; 0205B610 730f87e2
	add      r6, r0, #0x1000          ; 0205B614 016a80e2
.loc_0205B618:
	ldm      r5!, {r0, r1, r2, r3}    ; 0205B618 0f00b5e8
	stm      r6!, {r0, r1, r2, r3}    ; 0205B61C 0f00a6e8
	subs     r4, r4, #1               ; 0205B620 014054e2
	bne      .loc_0205B618            ; 0205B624 fbffff1a
	ldm      r5, {r0, r1}             ; 0205B628 030095e8
	stm      r6, {r0, r1}             ; 0205B62C 030086e8
	add      r0, r7, #0x1100          ; 0205B630 110c87e2
	mov      r4, #0                   ; 0205B634 0040a0e3
	strh     r4, [r0, #0xfe]          ; 0205B638 be4fc0e1
	ldr      r5, [pc, #0x40]          ; 0205B63C 40509fe5
	mov      r0, #1                   ; 0205B640 0100a0e3
	ldr      r1, [r5, #4]             ; 0205B644 041095e5
	add      r1, r1, #0x1000          ; 0205B648 011a81e2
	strb     r4, [r1, #0x20b]         ; 0205B64C 0b42c1e5
	bl       Gamespy_0205B948         ; 0205B650 bc0000eb
	ldr      r1, [r5, #4]             ; 0205B654 041095e5
	add      r1, r1, #0x1000          ; 0205B658 011a81e2
	str      r0, [r1, #4]             ; 0205B65C 040081e5
	ldr      r0, [r5, #4]             ; 0205B660 040095e5
	add      r0, r0, #0x1000          ; 0205B664 010a80e2
	ldr      r0, [r0, #4]             ; 0205B668 040090e5
	cmp      r0, #0                   ; 0205B66C 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0205B670 f081bd18
	str      r4, [r5]                 ; 0205B674 004085e5
	bl       Sub_0205B690             ; 0205B678 040000eb
	mov      r0, r4                   ; 0205B67C 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0205B680 f081bde8
	.word    0x0216716C          ; 0205B684
	.word    0x000013F4          ; 0205B688
	.word    0x00004E84          ; 0205B68C


Sub_0205B690::
; General logic (not yet identified)
; arm at 0x0205B690, 0xAC bytes
; calls: Sub_02005E68, Sub_02005698, Sub_020053CC, Sub_02005764
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205B690 10402de9
	sub      sp, sp, #8               ; 0205B694 08d04de2
	ldr      r4, [pc, #0x90]          ; 0205B698 90409fe5
	ldr      r0, [r4, #4]             ; 0205B69C 040094e5
	add      r0, r0, #0x3d8           ; 0205B6A0 f60f80e2
	add      r0, r0, #0x1000          ; 0205B6A4 010a80e2
	bl       Sub_02005E68             ; 0205B6A8 eea9feeb
	ldr      r0, [r4, #4]             ; 0205B6AC 040094e5
	mov      r1, #0                   ; 0205B6B0 0010a0e3
	add      r0, r0, #0x1000          ; 0205B6B4 010a80e2
	str      r1, [r0, #0x3f0]         ; 0205B6B8 f01380e5
	ldr      r1, [r4, #4]             ; 0205B6BC 041094e5
	add      r0, r1, #0x1000          ; 0205B6C0 010a81e2
	ldr      r0, [r0, #0x384]         ; 0205B6C4 840390e5
	cmp      r0, #0                   ; 0205B6C8 000050e3
	beq      .loc_0205B6E8            ; 0205B6CC 0500000a
	add      r0, r1, #0x318           ; 0205B6D0 c60f81e2
	add      r0, r0, #0x1000          ; 0205B6D4 010a80e2
	bl       Sub_02005698             ; 0205B6D8 eea7feeb
	cmp      r0, #0                   ; 0205B6DC 000050e3
	addeq    sp, sp, #8               ; 0205B6E0 08d08d02
	popeq    {r4, pc}                 ; 0205B6E4 1080bd08
.loc_0205B6E8:
	ldr      r4, [pc, #0x40]          ; 0205B6E8 40409fe5
	mov      r0, #0x1000              ; 0205B6EC 010aa0e3
	ldr      ip, [r4, #4]             ; 0205B6F0 04c094e5
	mov      r3, #0x10                ; 0205B6F4 1030a0e3
	str      r0, [sp]                 ; 0205B6F8 00008de5
	add      r0, ip, #0x318           ; 0205B6FC c60f8ce2
	; func pointer
	ldr      r1, [pc, #0x2c]          ; 0205B700 2c109fe5
	ldr      r2, [pc, #0x2c]          ; 0205B704 2c209fe5
	str      r3, [sp, #4]             ; 0205B708 04308de5
	add      r0, r0, #0x1000          ; 0205B70C 010a80e2
	add      r3, ip, #0x1000          ; 0205B710 013a8ce2
	bl       Sub_020053CC             ; 0205B714 2ca7feeb
	ldr      r0, [r4, #4]             ; 0205B718 040094e5
	add      r0, r0, #0x318           ; 0205B71C c60f80e2
	add      r0, r0, #0x1000          ; 0205B720 010a80e2
	bl       Sub_02005764             ; 0205B724 0ea8feeb
	add      sp, sp, #8               ; 0205B728 08d08de2
	pop      {r4, pc}                 ; 0205B72C 1080bde8
	.word    0x0216716C          ; 0205B730
	; func pointer -> Sub_0205BA50
	.word    0x0205BA50          ; 0205B734
	.word    0x02167170          ; 0205B738


Sub_0205B73C::
; General logic (not yet identified)
; arm at 0x0205B73C, 0x9C bytes
; calls: Sub_02005E8C, Thunk_02005EDC, Sub_0205CE68, Sub_02005698, Sub_0200565C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0205B73C 10402de9
	ldr      r4, [pc, #0x8c]          ; 0205B740 8c409fe5
	ldr      r0, [r4, #4]             ; 0205B744 040094e5
	cmp      r0, #0                   ; 0205B748 000050e3
	popeq    {r4, pc}                 ; 0205B74C 1080bd08
	add      r0, r0, #0x3d8           ; 0205B750 f60f80e2
	add      r0, r0, #0x1000          ; 0205B754 010a80e2
	bl       Sub_02005E8C             ; 0205B758 cba9feeb
	ldr      r0, [r4, #4]             ; 0205B75C 040094e5
	mov      r1, #1                   ; 0205B760 0110a0e3
	add      r0, r0, #0x1000          ; 0205B764 010a80e2
	str      r1, [r0, #0x3f0]         ; 0205B768 f01380e5
	ldr      r0, [r4, #4]             ; 0205B76C 040094e5
	add      r0, r0, #0x3d8           ; 0205B770 f60f80e2
	add      r0, r0, #0x1000          ; 0205B774 010a80e2
	bl       Thunk_02005EDC           ; 0205B778 d7a9feeb
	ldr      r0, [r4, #4]             ; 0205B77C 040094e5
	add      r0, r0, #0x1000          ; 0205B780 010a80e2
	ldr      r0, [r0, #0x314]         ; 0205B784 140390e5
	cmp      r0, #0                   ; 0205B788 000050e3
	beq      .loc_0205B794            ; 0205B78C 0000000a
	bl       Sub_0205CE68             ; 0205B790 b40500eb
.loc_0205B794:
	ldr      r4, [pc, #0x38]          ; 0205B794 38409fe5
	ldr      r1, [r4, #4]             ; 0205B798 041094e5
	add      r0, r1, #0x1000          ; 0205B79C 010a81e2
	ldr      r0, [r0, #0x384]         ; 0205B7A0 840390e5
	cmp      r0, #0                   ; 0205B7A4 000050e3
	popeq    {r4, pc}                 ; 0205B7A8 1080bd08
	add      r0, r1, #0x318           ; 0205B7AC c60f81e2
	add      r0, r0, #0x1000          ; 0205B7B0 010a80e2
	bl       Sub_02005698             ; 0205B7B4 b7a7feeb
	cmp      r0, #0                   ; 0205B7B8 000050e3
	popne    {r4, pc}                 ; 0205B7BC 1080bd18
	ldr      r0, [r4, #4]             ; 0205B7C0 040094e5
	add      r0, r0, #0x318           ; 0205B7C4 c60f80e2
	add      r0, r0, #0x1000          ; 0205B7C8 010a80e2
	bl       Sub_0200565C             ; 0205B7CC a2a7feeb
	pop      {r4, pc}                 ; 0205B7D0 1080bde8
	.word    0x0216716C          ; 0205B7D4


Sub_0205B7D8::
; General logic (not yet identified)
; arm at 0x0205B7D8, 0x50 bytes
; calls: Sub_0205D388
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205B7D8 70402de9
	ldr      r0, [pc, #0x40]          ; 0205B7DC 40009fe5
	ldr      r0, [r0, #4]             ; 0205B7E0 040090e5
	cmp      r0, #0                   ; 0205B7E4 000050e3
	popeq    {r4, r5, r6, pc}         ; 0205B7E8 7080bd08
	add      r1, r0, #0x1000          ; 0205B7EC 011a80e2
	ldr      r0, [r1, #0x314]         ; 0205B7F0 140391e5
	ldr      r6, [r1, #0x210]         ; 0205B7F4 106291e5
	cmp      r0, #0                   ; 0205B7F8 000050e3
	beq      .loc_0205B804            ; 0205B7FC 0000000a
	bl       Sub_0205D388             ; 0205B800 e00600eb
.loc_0205B804:
	ldr      r4, [pc, #0x18]          ; 0205B804 18409fe5
	mov      r5, #0                   ; 0205B808 0050a0e3
	ldr      r1, [r4, #4]             ; 0205B80C 041094e5
	mov      r0, r5                   ; 0205B810 0500a0e1
	mov      r2, r5                   ; 0205B814 0520a0e1
	blx      r6                       ; 0205B818 36ff2fe1
	str      r5, [r4, #4]             ; 0205B81C 045084e5
	pop      {r4, r5, r6, pc}         ; 0205B820 7080bde8
	.word    0x0216716C          ; 0205B824


GamespySub_0205B828::
; General logic (not yet identified)
; arm at 0x0205B828, 0x48 bytes
; calls: Sub_02005698, Sub_0200565C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205B828 10402de9
	ldr      r4, [pc, #0x38]          ; 0205B82C 38409fe5
	ldr      r1, [r4, #4]             ; 0205B830 041094e5
	add      r0, r1, #0x1000          ; 0205B834 010a81e2
	ldr      r0, [r0, #0x384]         ; 0205B838 840390e5
	cmp      r0, #0                   ; 0205B83C 000050e3
	popeq    {r4, pc}                 ; 0205B840 1080bd08
	add      r0, r1, #0x318           ; 0205B844 c60f81e2
	add      r0, r0, #0x1000          ; 0205B848 010a80e2
	bl       Sub_02005698             ; 0205B84C 91a7feeb
	cmp      r0, #0                   ; 0205B850 000050e3
	popne    {r4, pc}                 ; 0205B854 1080bd18
	ldr      r0, [r4, #4]             ; 0205B858 040094e5
	add      r0, r0, #0x318           ; 0205B85C c60f80e2
	add      r0, r0, #0x1000          ; 0205B860 010a80e2
	bl       Sub_0200565C             ; 0205B864 7ca7feeb
	pop      {r4, pc}                 ; 0205B868 1080bde8
	.word    0x0216716C          ; 0205B86C


Sub_0205B870::
; General logic (not yet identified)
; arm at 0x0205B870, 0x48 bytes
; calls: Sub_02005E8C, Thunk_02005EDC
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0205B870 10402de9
	ldr      r4, [pc, #0x38]          ; 0205B874 38409fe5
	ldr      r0, [r4, #4]             ; 0205B878 040094e5
	cmp      r0, #0                   ; 0205B87C 000050e3
	moveq    r0, #0x16                ; 0205B880 1600a003
	popeq    {r4, pc}                 ; 0205B884 1080bd08
	add      r0, r0, #0x3d8           ; 0205B888 f60f80e2
	add      r0, r0, #0x1000          ; 0205B88C 010a80e2
	bl       Sub_02005E8C             ; 0205B890 7da9feeb
	ldr      r1, [r4, #4]             ; 0205B894 041094e5
	add      r0, r1, #0x3d8           ; 0205B898 f60f81e2
	add      r1, r1, #0x1000          ; 0205B89C 011a81e2
	add      r0, r0, #0x1000          ; 0205B8A0 010a80e2
	ldr      r4, [r1, #4]             ; 0205B8A4 044091e5
	bl       Thunk_02005EDC           ; 0205B8A8 8ba9feeb
	mov      r0, r4                   ; 0205B8AC 0400a0e1
	pop      {r4, pc}                 ; 0205B8B0 1080bde8
	.word    0x0216716C          ; 0205B8B4


Sub_0205B8B8::
; General logic (not yet identified)
; arm at 0x0205B8B8, 0x90 bytes
; calls: MiCpuFill8, MiCpuCopy8
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0205B8B8 10402de9
	ldr      r1, [pc, #0x70]          ; 0205B8BC 70109fe5
	mov      r4, r0                   ; 0205B8C0 0040a0e1
	ldr      r1, [r1, #4]             ; 0205B8C4 041091e5
	cmp      r1, #0                   ; 0205B8C8 000051e3
	bne      .loc_0205B8DC            ; 0205B8CC 0200001a
	mov      r1, #0                   ; 0205B8D0 0010a0e3
	mov      r2, #0x1c4               ; 0205B8D4 712fa0e3
	bl       MiCpuFill8               ; 0205B8D8 aab1feeb
.loc_0205B8DC:
	ldr      r0, [pc, #0x50]          ; 0205B8DC 50009fe5
	mov      r1, r4                   ; 0205B8E0 0410a0e1
	ldr      r0, [r0, #4]             ; 0205B8E4 040090e5
	mov      r2, #0x1c4               ; 0205B8E8 712fa0e3
	add      r0, r0, #8               ; 0205B8EC 080080e2
	add      r0, r0, #0x1000          ; 0205B8F0 010a80e2
	bl       MiCpuCopy8               ; 0205B8F4 01b2feeb
	ldr      r1, [r4]                 ; 0205B8F8 001094e5
	ldr      r0, [pc, #0x34]          ; 0205B8FC 34009fe5
	cmp      r1, r0                   ; 0205B900 000051e1
	blt      .loc_0205B914            ; 0205B904 020000ba
	ldr      r0, [pc, #0x2c]          ; 0205B908 2c009fe5
	cmp      r1, r0                   ; 0205B90C 000051e1
	blt      .loc_0205B91C            ; 0205B910 010000ba
.loc_0205B914:
	ldr      r0, [pc, #0x24]          ; 0205B914 24009fe5
	str      r0, [r4]                 ; 0205B918 000084e5
.loc_0205B91C:
	ldr      r1, [r4]                 ; 0205B91C 001094e5
	ldr      r0, [pc, #0x1c]          ; 0205B920 1c009fe5
	cmp      r1, r0                   ; 0205B924 000051e1
	rsbge    r0, r1, #0               ; 0205B928 000061a2
	strge    r0, [r4]                 ; 0205B92C 000084a5
	pop      {r4, pc}                 ; 0205B930 1080bde8
	.word    0x0216716C          ; 0205B934
	.word    0x00004E20          ; 0205B938
	.word    0x00007530          ; 0205B93C
	.word    0x00005206          ; 0205B940
	.word    0x00004E84          ; 0205B944


Gamespy_0205B948::
; References strings: "https://nas.nintendowifi.net/ac"
; arm at 0x0205B948, 0x108 bytes, class: wifi_net
; calls: Sub_0201EB5C, WifiNet_0205CC00, Sub_0205F704, GamespySub_0205C128, Sub_0205CD10, Thunk_0200592C, Sub_0205CDAC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205B948 38402de9
	; ptr 0x02150180
	ldr      r5, [pc, #0xe4]          ; 0205B94C e4509fe5
	mov      r4, r0                   ; 0205B950 0040a0e1
	ldr      r0, [r5]                 ; 0205B954 000095e5
	; string "https://nas.nintendowifi.net/ac"
	ldr      r1, [pc, #0xdc]          ; 0205B958 dc109fe5
	bl       Sub_0201EB5C             ; 0205B95C 7e0cffeb
	cmp      r0, #0                   ; 0205B960 000050e3
	movne    r0, #1                   ; 0205B964 0100a013
	strne    r0, [r5, #0x14]          ; 0205B968 14008515
	ldr      r0, [pc, #0xcc]          ; 0205B96C cc009fe5
	; ptr 0x02150180
	ldr      r2, [pc, #0xc0]          ; 0205B970 c0209fe5
	ldr      r0, [r0, #4]             ; 0205B974 040090e5
	; ptr 0x02150180
	ldr      r1, [pc, #0xc4]          ; 0205B978 c4109fe5
	add      r0, r0, #0x1000          ; 0205B97C 010a80e2
	ldr      r3, [r0, #0x20c]         ; 0205B980 0c3290e5
	str      r3, [r2, #0xc]           ; 0205B984 0c3082e5
	ldr      r3, [r0, #0x210]         ; 0205B988 103290e5
	str      r3, [r2, #0x10]          ; 0205B98C 103082e5
	ldr      r0, [r0, #0x314]         ; 0205B990 140390e5
	bl       WifiNet_0205CC00         ; 0205B994 990400eb
	cmp      r0, #0                   ; 0205B998 000050e3
	movne    r0, #4                   ; 0205B99C 0400a013
	popne    {r3, r4, r5, pc}         ; 0205B9A0 3880bd18
	cmp      r4, #1                   ; 0205B9A4 010054e3
	bne      .loc_0205B9B4            ; 0205B9A8 0100001a
	ldr      r0, [pc, #0x94]          ; 0205B9AC 94009fe5
	bl       Sub_0205F704             ; 0205B9B0 530f00eb
.loc_0205B9B4:
	ldr      r4, [pc, #0x84]          ; 0205B9B4 84409fe5
	ldr      r1, [r4, #4]             ; 0205B9B8 041094e5
	add      r0, r1, #0x1000          ; 0205B9BC 010a81e2
	add      r2, r1, #0x1cc           ; 0205B9C0 732f81e2
	ldr      r0, [r0, #0x314]         ; 0205B9C4 140390e5
	add      r1, r1, #0x1200          ; 0205B9C8 121c81e2
	add      r2, r2, #0x1000          ; 0205B9CC 012a82e2
	bl       GamespySub_0205C128      ; 0205B9D0 d40100eb
	ldr      r1, [r4, #4]             ; 0205B9D4 041094e5
	add      r1, r1, #0x1000          ; 0205B9D8 011a81e2
	str      r0, [r1, #4]             ; 0205B9DC 040081e5
	ldr      r0, [r4, #4]             ; 0205B9E0 040094e5
	add      r0, r0, #0x1000          ; 0205B9E4 010a80e2
	ldr      r1, [r0, #4]             ; 0205B9E8 041090e5
	cmp      r1, #0                   ; 0205B9EC 000051e3
	movne    r0, #4                   ; 0205B9F0 0400a013
	popne    {r3, r4, r5, pc}         ; 0205B9F4 3880bd18
	ldr      r0, [r0, #0x314]         ; 0205B9F8 140390e5
	bl       Sub_0205CD10             ; 0205B9FC c30400eb
	cmp      r0, #0                   ; 0205BA00 000050e3
	movne    r0, #4                   ; 0205BA04 0400a013
	popne    {r3, r4, r5, pc}         ; 0205BA08 3880bd18
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x38]          ; 0205BA0C 38009fe5
	ldr      r0, [r0, #4]             ; 0205BA10 040090e5
	bl       Thunk_0200592C           ; 0205BA14 c4a7feeb
	ldr      r1, [r4, #4]             ; 0205BA18 041094e5
	mov      r2, r0                   ; 0205BA1C 0020a0e1
	add      r0, r1, #0x1000          ; 0205BA20 010a81e2
	ldr      r0, [r0, #0x314]         ; 0205BA24 140390e5
	sub      r1, r2, #1               ; 0205BA28 011042e2
	bl       Sub_0205CDAC             ; 0205BA2C de0400eb
	mov      r0, #0                   ; 0205BA30 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0205BA34 3880bde8
	.word    0x02150180          ; 0205BA38
	; ptr to string "https://nas.nintendowifi.net/ac"
	.word    0x0215019C          ; 0205BA3C
	.word    0x0216716C          ; 0205BA40
	.word    0x02150180          ; 0205BA44
	.word    0x02167178          ; 0205BA48
	.word    0x0215C1E0          ; 0205BA4C


Sub_0205BA50::
; Contains a loop
; arm at 0x0205BA50, 0x2A8 bytes
; calls: Sub_02005698, Sub_0200565C, Sub_0205C2DC, Sub_0205BD0C, OsGetTick, Thunk_02023F00, Sub_02005E8C, Thunk_02005EDC ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0205BA50 f84f2de9
	mov      r8, #0                   ; 0205BA54 0080a0e3
.loc_0205BA58:
	ldr      r0, [pc, #0x29c]         ; 0205BA58 9c029fe5
	ldr      r0, [r0, #4]             ; 0205BA5C 040090e5
	add      r0, r0, #0x1000          ; 0205BA60 010a80e2
	ldr      r1, [r0, #0x314]         ; 0205BA64 141390e5
	add      r0, r1, #0x1000          ; 0205BA68 010a81e2
	ldr      r0, [r0, #0xbe0]         ; 0205BA6C e00b90e5
	cmp      r0, #0                   ; 0205BA70 000050e3
	beq      .loc_0205BAA8            ; 0205BA74 0b00000a
	add      r0, r1, #0x374           ; 0205BA78 dd0f81e2
	add      r0, r0, #0x1800          ; 0205BA7C 060b80e2
	bl       Sub_02005698             ; 0205BA80 04a7feeb
	cmp      r0, #0                   ; 0205BA84 000050e3
	bne      .loc_0205BAA8            ; 0205BA88 0600001a
	ldr      r0, [pc, #0x268]         ; 0205BA8C 68029fe5
	ldr      r0, [r0, #4]             ; 0205BA90 040090e5
	add      r0, r0, #0x1000          ; 0205BA94 010a80e2
	ldr      r0, [r0, #0x314]         ; 0205BA98 140390e5
	add      r0, r0, #0x374           ; 0205BA9C dd0f80e2
	add      r0, r0, #0x1800          ; 0205BAA0 060b80e2
	bl       Sub_0200565C             ; 0205BAA4 eca6feeb
.loc_0205BAA8:
	ldr      r0, [pc, #0x24c]         ; 0205BAA8 4c029fe5
	ldr      r0, [r0, #4]             ; 0205BAAC 040090e5
	add      r0, r0, #0x1000          ; 0205BAB0 010a80e2
	ldr      r1, [r0, #0x314]         ; 0205BAB4 141390e5
	add      r1, r1, #0x1000          ; 0205BAB8 011a81e2
	ldr      r1, [r1, #0x20]          ; 0205BABC 201091e5
	cmp      r1, #8                   ; 0205BAC0 080051e3
	beq      .loc_0205BB3C            ; 0205BAC4 1c00000a
	ldr      r1, [pc, #0x230]         ; 0205BAC8 30129fe5
	str      r1, [r0, #8]             ; 0205BACC 081080e5
	ldr      r0, [pc, #0x224]         ; 0205BAD0 24029fe5
	ldr      r0, [r0, #4]             ; 0205BAD4 040090e5
	add      r0, r0, #0x1000          ; 0205BAD8 010a80e2
	ldr      r0, [r0, #0x314]         ; 0205BADC 140390e5
	add      r0, r0, #0x1000          ; 0205BAE0 010a80e2
	ldr      r0, [r0, #0x20]          ; 0205BAE4 200090e5
	cmp      r0, #7                   ; 0205BAE8 070050e3
	bne      .loc_0205BAFC            ; 0205BAEC 0200001a
	mov      r0, #0x14                ; 0205BAF0 1400a0e3
	bl       Sub_0205C2DC             ; 0205BAF4 f80100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BAF8 f88fbde8
.loc_0205BAFC:
	cmp      r8, #2                   ; 0205BAFC 020058e3
	ble      .loc_0205BB38            ; 0205BB00 0c0000da
	cmp      r0, #2                   ; 0205BB04 020050e3
	bne      .loc_0205BB18            ; 0205BB08 0200001a
	mov      r0, #9                   ; 0205BB0C 0900a0e3
	bl       Sub_0205C2DC             ; 0205BB10 f10100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BB14 f88fbde8
.loc_0205BB18:
	cmp      r0, #3                   ; 0205BB18 030050e3
	bne      .loc_0205BB2C            ; 0205BB1C 0200001a
	mov      r0, #0xb                 ; 0205BB20 0b00a0e3
	bl       Sub_0205C2DC             ; 0205BB24 ec0100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BB28 f88fbde8
.loc_0205BB2C:
	mov      r0, #0xd                 ; 0205BB2C 0d00a0e3
	bl       Sub_0205C2DC             ; 0205BB30 e90100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BB34 f88fbde8
.loc_0205BB38:
	b        .loc_0205BB9C            ; 0205BB38 170000ea
.loc_0205BB3C:
	bl       Sub_0205BD0C             ; 0205BB3C 720000eb
	cmp      r0, #0x10                ; 0205BB40 100050e3
	beq      .loc_0205BB64            ; 0205BB44 0600000a
	cmp      r0, #0x11                ; 0205BB48 110050e3
	beq      .loc_0205BB84            ; 0205BB4C 0c00000a
	cmp      r0, #0x15                ; 0205BB50 150050e3
	bne      .loc_0205BB8C            ; 0205BB54 0c00001a
	mov      r0, #0x15                ; 0205BB58 1500a0e3
	bl       Sub_0205C2DC             ; 0205BB5C de0100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BB60 f88fbde8
.loc_0205BB64:
	cmp      r8, #2                   ; 0205BB64 020058e3
	ble      .loc_0205BB78            ; 0205BB68 020000da
	mov      r0, #0x10                ; 0205BB6C 1000a0e3
	bl       Sub_0205C2DC             ; 0205BB70 d90100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BB74 f88fbde8
.loc_0205BB78:
	add      r8, r8, #1               ; 0205BB78 018088e2
	mov      fp, #0                   ; 0205BB7C 00b0a0e3
	b        .loc_0205BBA4            ; 0205BB80 070000ea
.loc_0205BB84:
	bl       Sub_0205C2DC             ; 0205BB84 d40100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BB88 f88fbde8
.loc_0205BB8C:
	cmp      r8, #2                   ; 0205BB8C 020058e3
	blt      .loc_0205BB9C            ; 0205BB90 010000ba
	bl       Sub_0205C2DC             ; 0205BB94 d00100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BB98 f88fbde8
.loc_0205BB9C:
	add      r8, r8, #1               ; 0205BB9C 018088e2
	mov      fp, #1                   ; 0205BBA0 01b0a0e3
.loc_0205BBA4:
	bl       OsGetTick                ; 0205BBA4 a4abfeeb
	mov      sb, r0                   ; 0205BBA8 0090a0e1
	mov      sl, r1                   ; 0205BBAC 01a0a0e1
	bl       OsGetTick                ; 0205BBB0 a1abfeeb
	subs     r2, r0, sb               ; 0205BBB4 092050e0
	sbc      r0, r1, sl               ; 0205BBB8 0a00c1e0
	lsl      r1, r0, #6               ; 0205BBBC 0013a0e1
	ldr      r7, [pc, #0x13c]         ; 0205BBC0 3c719fe5
	orr      r1, r1, r2, lsr #26      ; 0205BBC4 221d81e1
	lsl      r0, r2, #6               ; 0205BBC8 0203a0e1
	mov      r3, #0                   ; 0205BBCC 0030a0e3
	mov      r2, r7                   ; 0205BBD0 0720a0e1
	bl       Thunk_02023F00           ; 0205BBD4 c920ffeb
	ldr      r6, [pc, #0x128]         ; 0205BBD8 28619fe5
	cmp      r1, #0                   ; 0205BBDC 000051e3
	cmpeq    r0, r6                   ; 0205BBE0 06005001
	bhs      .loc_0205BC80            ; 0205BBE4 2500002a
	ldr      r4, [pc, #0x10c]         ; 0205BBE8 0c419fe5
	mov      r5, #0                   ; 0205BBEC 0050a0e3
.loc_0205BBF0:
	ldr      r0, [r4, #4]             ; 0205BBF0 040094e5
	add      r0, r0, #0x3d8           ; 0205BBF4 f60f80e2
	add      r0, r0, #0x1000          ; 0205BBF8 010a80e2
	bl       Sub_02005E8C             ; 0205BBFC a2a8feeb
	ldr      r2, [r4, #4]             ; 0205BC00 042094e5
	add      r0, r2, #0x1000          ; 0205BC04 010a82e2
	ldr      r1, [r0, #0x3f0]         ; 0205BC08 f01390e5
	cmp      r1, #1                   ; 0205BC0C 010051e3
	bne      .loc_0205BC3C            ; 0205BC10 0900001a
	ldr      r2, [pc, #0xe4]          ; 0205BC14 e4209fe5
	ldr      r1, [pc, #0xdc]          ; 0205BC18 dc109fe5
	str      r2, [r0, #8]             ; 0205BC1C 082080e5
	ldr      r0, [r1, #4]             ; 0205BC20 040091e5
	add      r0, r0, #0x3d8           ; 0205BC24 f60f80e2
	add      r0, r0, #0x1000          ; 0205BC28 010a80e2
	bl       Thunk_02005EDC           ; 0205BC2C aaa8feeb
	mov      r0, #0x14                ; 0205BC30 1400a0e3
	bl       Sub_0205C2DC             ; 0205BC34 a80100eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BC38 f88fbde8
.loc_0205BC3C:
	add      r0, r2, #0x3d8           ; 0205BC3C f60f82e2
	add      r0, r0, #0x1000          ; 0205BC40 010a80e2
	bl       Thunk_02005EDC           ; 0205BC44 a4a8feeb
	mov      r0, r6                   ; 0205BC48 0600a0e1
	bl       Sub_02005934             ; 0205BC4C 38a7feeb
	bl       OsGetTick                ; 0205BC50 79abfeeb
	subs     r2, r0, sb               ; 0205BC54 092050e0
	sbc      r0, r1, sl               ; 0205BC58 0a00c1e0
	lsl      r1, r0, #6               ; 0205BC5C 0013a0e1
	orr      r1, r1, r2, lsr #26      ; 0205BC60 221d81e1
	lsl      r0, r2, #6               ; 0205BC64 0203a0e1
	mov      r2, r7                   ; 0205BC68 0720a0e1
	mov      r3, r5                   ; 0205BC6C 0530a0e1
	bl       Thunk_02023F00           ; 0205BC70 a220ffeb
	cmp      r1, #0                   ; 0205BC74 000051e3
	cmpeq    r0, r6                   ; 0205BC78 06005001
	blo      .loc_0205BBF0            ; 0205BC7C dbffff3a
.loc_0205BC80:
	ldr      r4, [pc, #0x74]          ; 0205BC80 74409fe5
	ldr      r0, [r4, #4]             ; 0205BC84 040094e5
	add      r0, r0, #0x1000          ; 0205BC88 010a80e2
	ldr      r0, [r0, #0x314]         ; 0205BC8C 140390e5
	bl       Sub_0205D388             ; 0205BC90 bc0500eb
	ldr      r0, [r4, #4]             ; 0205BC94 040094e5
	add      r0, r0, #0x3d8           ; 0205BC98 f60f80e2
	add      r0, r0, #0x1000          ; 0205BC9C 010a80e2
	bl       Sub_02005E8C             ; 0205BCA0 79a8feeb
	mov      r0, fp                   ; 0205BCA4 0b00a0e1
	bl       Gamespy_0205B948         ; 0205BCA8 26ffffeb
	ldr      r1, [r4, #4]             ; 0205BCAC 041094e5
	add      r1, r1, #0x1000          ; 0205BCB0 011a81e2
	str      r0, [r1, #4]             ; 0205BCB4 040081e5
	ldr      r2, [r4, #4]             ; 0205BCB8 042094e5
	add      r0, r2, #0x1000          ; 0205BCBC 010a82e2
	ldr      r1, [r0, #4]             ; 0205BCC0 041090e5
	cmp      r1, #0                   ; 0205BCC4 000051e3
	beq      .loc_0205BCE8            ; 0205BCC8 0600000a
	ldr      r1, [pc, #0x2c]          ; 0205BCCC 2c109fe5
	str      r1, [r0, #8]             ; 0205BCD0 081080e5
	ldr      r0, [r4, #4]             ; 0205BCD4 040094e5
	add      r0, r0, #0x3d8           ; 0205BCD8 f60f80e2
	add      r0, r0, #0x1000          ; 0205BCDC 010a80e2
	bl       Thunk_02005EDC           ; 0205BCE0 7da8feeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BCE4 f88fbde8
.loc_0205BCE8:
	add      r0, r2, #0x3d8           ; 0205BCE8 f60f82e2
	add      r0, r0, #0x1000          ; 0205BCEC 010a80e2
	bl       Thunk_02005EDC           ; 0205BCF0 79a8feeb
	b        .loc_0205BA58            ; 0205BCF4 57ffffea


Sub_0205BCF8::
; General logic (not yet identified)
; arm at 0x0205BCF8, 0x14 bytes
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205BCF8 f88fbde8
	.word    0x0216716C          ; 0205BCFC
	.word    0x00004E84          ; 0205BD00
	.word    0x000082EA          ; 0205BD04
	.word    0x00001388          ; 0205BD08


Sub_0205BD0C::
; General logic (not yet identified)
; arm at 0x0205BD0C, 0x19C bytes
; calls: WifiNet_0205DB18, WifiNet_0205BEA8, Sub_02060A44, Sub_02060A94, Sub_020609FC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0205BD0C f0412de9
	ldr      r4, [pc, #0x180]         ; 0205BD10 80419fe5
	mov      r6, #0                   ; 0205BD14 0060a0e3
	ldr      r0, [r4, #4]             ; 0205BD18 040094e5
	mov      r1, r6                   ; 0205BD1C 0610a0e1
	add      r2, r0, #0x1000          ; 0205BD20 012a80e2
	ldr      r0, [r2, #0x314]         ; 0205BD24 140392e5
	ldr      r7, [r2, #0x20c]         ; 0205BD28 0c7292e5
	ldr      r8, [r2, #0x210]         ; 0205BD2C 108292e5
	bl       WifiNet_0205DB18         ; 0205BD30 780700eb
	cmp      r0, #1                   ; 0205BD34 010050e3
	beq      .loc_0205BD54            ; 0205BD38 0500000a
	ldr      r0, [r4, #4]             ; 0205BD3C 040094e5
	ldr      r1, [pc, #0x154]         ; 0205BD40 54119fe5
	add      r0, r0, #0x1000          ; 0205BD44 010a80e2
	str      r1, [r0, #8]             ; 0205BD48 081080e5
	mov      r0, #0xe                 ; 0205BD4C 0e00a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205BD50 f081bde8
.loc_0205BD54:
	bl       WifiNet_0205BEA8         ; 0205BD54 530000eb
	cmp      r0, #0                   ; 0205BD58 000050e3
	movne    r0, #0xe                 ; 0205BD5C 0e00a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0205BD60 f081bd18
	ldr      r0, [r4, #4]             ; 0205BD64 040094e5
	ldr      r5, [pc, #0x12c]         ; 0205BD68 2c519fe5
	add      r0, r0, #0x1000          ; 0205BD6C 010a80e2
	ldr      r1, [r0, #8]             ; 0205BD70 081090e5
	cmp      r1, r5                   ; 0205BD74 050051e1
	bge      .loc_0205BDF4            ; 0205BD78 1d0000aa
	sub      r0, r5, #0x62            ; 0205BD7C 620045e2
	cmp      r1, r0                   ; 0205BD80 000051e1
	bne      .loc_0205BDEC            ; 0205BD84 1800001a
	ldr      r1, [pc, #0x110]         ; 0205BD88 10119fe5
	mov      r0, r6                   ; 0205BD8C 0600a0e1
	blx      r7                       ; 0205BD90 37ff2fe1
	movs     r7, r0                   ; 0205BD94 0070b0e1
	ldreq    r1, [r4, #4]             ; 0205BD98 04109405
	moveq    r0, #2                   ; 0205BD9C 0200a003
	addeq    r1, r1, #0x1000          ; 0205BDA0 011a8102
	streq    r5, [r1, #8]             ; 0205BDA4 08508105
	popeq    {r4, r5, r6, r7, r8, pc} ; 0205BDA8 f081bd08
	add      r1, r7, #0x1f            ; 0205BDAC 1f1087e2
	ldr      r0, [pc, #0xec]          ; 0205BDB0 ec009fe5
	bic      r1, r1, #0x1f            ; 0205BDB4 1f10c1e3
	bl       Sub_02060A44             ; 0205BDB8 211300eb
	cmp      r0, #1                   ; 0205BDBC 010050e3
	mov      r0, r6                   ; 0205BDC0 0600a0e1
	mov      r1, r7                   ; 0205BDC4 0710a0e1
	mov      r2, r6                   ; 0205BDC8 0620a0e1
	beq      .loc_0205BDE8            ; 0205BDCC 0500000a
	blx      r8                       ; 0205BDD0 38ff2fe1
	ldr      r1, [r4, #4]             ; 0205BDD4 041094e5
	mov      r0, #0xf                 ; 0205BDD8 0f00a0e3
	add      r1, r1, #0x1000          ; 0205BDDC 011a81e2
	str      r5, [r1, #8]             ; 0205BDE0 085081e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0205BDE4 f081bde8
.loc_0205BDE8:
	blx      r8                       ; 0205BDE8 38ff2fe1
.loc_0205BDEC:
	mov      r0, #0x15                ; 0205BDEC 1500a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205BDF0 f081bde8
.loc_0205BDF4:
	add      r0, r5, #4               ; 0205BDF4 040085e2
	cmp      r1, r0                   ; 0205BDF8 000051e1
	beq      .loc_0205BE10            ; 0205BDFC 0300000a
	add      r0, r5, #8               ; 0205BE00 080085e2
	cmp      r1, r0                   ; 0205BE04 000051e1
	beq      .loc_0205BE30            ; 0205BE08 0800000a
	b        .loc_0205BE90            ; 0205BE0C 1f0000ea
.loc_0205BE10:
	ldr      r0, [pc, #0x8c]          ; 0205BE10 8c009fe5
	bl       Sub_02060A94             ; 0205BE14 1e1300eb
	ldr      r0, [r4, #4]             ; 0205BE18 040094e5
	add      r1, r5, #4               ; 0205BE1C 041085e2
	add      r0, r0, #0x1000          ; 0205BE20 010a80e2
	str      r1, [r0, #8]             ; 0205BE24 081080e5
	mov      r0, #0x10                ; 0205BE28 1000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205BE2C f081bde8
.loc_0205BE30:
	mov      r0, r6                   ; 0205BE30 0600a0e1
	mov      r1, #0x700               ; 0205BE34 071ca0e3
	blx      r7                       ; 0205BE38 37ff2fe1
	movs     r7, r0                   ; 0205BE3C 0070b0e1
	bne      .loc_0205BE5C            ; 0205BE40 0500001a
	ldr      r0, [r4, #4]             ; 0205BE44 040094e5
	add      r1, r5, #8               ; 0205BE48 081085e2
	add      r0, r0, #0x1000          ; 0205BE4C 010a80e2
	str      r1, [r0, #8]             ; 0205BE50 081080e5
	mov      r0, #0x11                ; 0205BE54 1100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205BE58 f081bde8
.loc_0205BE5C:
	add      r0, r7, #0x1f            ; 0205BE5C 1f0087e2
	bic      r0, r0, #0x1f            ; 0205BE60 1f00c0e3
	bl       Sub_020609FC             ; 0205BE64 e41200eb
	mov      r0, r6                   ; 0205BE68 0600a0e1
	mov      r1, r7                   ; 0205BE6C 0710a0e1
	mov      r2, r6                   ; 0205BE70 0620a0e1
	blx      r8                       ; 0205BE74 38ff2fe1
	ldr      r0, [r4, #4]             ; 0205BE78 040094e5
	add      r1, r5, #8               ; 0205BE7C 081085e2
	add      r0, r0, #0x1000          ; 0205BE80 010a80e2
	str      r1, [r0, #8]             ; 0205BE84 081080e5
	mov      r0, #0x11                ; 0205BE88 1100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205BE8C f081bde8
.loc_0205BE90:
	mov      r0, #0x12                ; 0205BE90 1200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205BE94 f081bde8
	.word    0x0216716C          ; 0205BE98
	.word    0x00004E84          ; 0205BE9C
	.word    0x0000071F          ; 0205BEA0
	.word    0x02167178          ; 0205BEA4


WifiNet_0205BEA8::
; References strings: "Date" | "httpresult" | "returncd"
; arm at 0x0205BEA8, 0x280 bytes, class: wifi_net
; calls: Sub_0205DDBC, Sub_02070B74, Sub_020201C0, Sub_0205DE10, Sub_020200FC, Strlen, Sub_0205DE5C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205BEA8 f8402de9
	ldr      r0, [pc, #0x244]         ; 0205BEAC 44029fe5
	mov      r1, #0                   ; 0205BEB0 0010a0e3
	ldr      r0, [r0, #4]             ; 0205BEB4 040090e5
	str      r1, [sp]                 ; 0205BEB8 00108de5
	add      r0, r0, #0x1000          ; 0205BEBC 010a80e2
	ldr      r0, [r0, #0x314]         ; 0205BEC0 140390e5
	; string "Date"
	ldr      r1, [pc, #0x230]         ; 0205BEC4 30129fe5
	bl       Sub_0205DDBC             ; 0205BEC8 bb0700eb
	str      r0, [sp]                 ; 0205BECC 00008de5
	cmp      r0, #0                   ; 0205BED0 000050e3
	beq      .loc_0205BEDC            ; 0205BED4 0000000a
	bl       Sub_02070B74             ; 0205BED8 255300eb
.loc_0205BEDC:
	ldr      r4, [pc, #0x214]         ; 0205BEDC 14429fe5
	mov      r6, #0                   ; 0205BEE0 0060a0e3
	ldr      r0, [r4, #4]             ; 0205BEE4 040094e5
	ldr      r5, [pc, #0x210]         ; 0205BEE8 10529fe5
	str      r6, [sp]                 ; 0205BEEC 00608de5
	str      r6, [r5]                 ; 0205BEF0 006085e5
	add      r0, r0, #0x1000          ; 0205BEF4 010a80e2
	ldr      r0, [r0, #0x314]         ; 0205BEF8 140390e5
	; string "httpresult"
	ldr      r1, [pc, #0x200]         ; 0205BEFC 00129fe5
	bl       Sub_0205DDBC             ; 0205BF00 ad0700eb
	bl       Sub_020201C0             ; 0205BF04 ad10ffeb
	ldr      r1, [r5]                 ; 0205BF08 001095e5
	cmp      r1, #0x22                ; 0205BF0C 220051e3
	bne      .loc_0205BF2C            ; 0205BF10 0500001a
	ldr      r0, [r4, #4]             ; 0205BF14 040094e5
	ldr      r1, [pc, #0x1e8]         ; 0205BF18 e8119fe5
	add      r0, r0, #0x1000          ; 0205BF1C 010a80e2
	str      r1, [r0, #8]             ; 0205BF20 081080e5
	mov      r0, #0xc                 ; 0205BF24 0c00a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0205BF28 f880bde8
.loc_0205BF2C:
	cmp      r0, #0xc8                ; 0205BF2C c80050e3
	beq      .loc_0205BF50            ; 0205BF30 0600000a
	ldr      r1, [r4, #4]             ; 0205BF34 041094e5
	add      r0, r0, #0x1d8           ; 0205BF38 760f80e2
	add      r2, r0, #0x5800          ; 0205BF3C 162b80e2
	add      r0, r1, #0x1000          ; 0205BF40 010a81e2
	str      r2, [r0, #8]             ; 0205BF44 082080e5
	mov      r0, #0x12                ; 0205BF48 1200a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0205BF4C f880bde8
.loc_0205BF50:
	ldr      r2, [r4, #4]             ; 0205BF50 042094e5
	; string "returncd"
	ldr      r1, [pc, #0x1b0]         ; 0205BF54 b0119fe5
	add      r0, r2, #0x1000          ; 0205BF58 010a82e2
	add      r2, r2, #0xc             ; 0205BF5C 0c2082e2
	ldr      r0, [r0, #0x314]         ; 0205BF60 140390e5
	add      r2, r2, #0x1000          ; 0205BF64 012a82e2
	mov      r3, #4                   ; 0205BF68 0430a0e3
	bl       Sub_0205DE10             ; 0205BF6C a70700eb
	cmp      r0, #0                   ; 0205BF70 000050e3
	ldr      r0, [r4, #4]             ; 0205BF74 040094e5
	ldrle    r1, [pc, #0x188]         ; 0205BF78 88119fd5
	addle    r0, r0, #0x1000          ; 0205BF7C 010a80d2
	strle    r1, [r0, #8]             ; 0205BF80 081080d5
	movle    r0, #0xe                 ; 0205BF84 0e00a0d3
	pople    {r3, r4, r5, r6, r7, pc} ; 0205BF88 f880bdd8
	add      r0, r0, #0xc             ; 0205BF8C 0c0080e2
	add      r1, sp, #0               ; 0205BF90 00108de2
	add      r0, r0, #0x1000          ; 0205BF94 010a80e2
	mov      r2, #0xa                 ; 0205BF98 0a20a0e3
	bl       Sub_020200FC             ; 0205BF9C 5610ffeb
	ldr      r7, [r4, #4]             ; 0205BFA0 047094e5
	mov      r5, r0                   ; 0205BFA4 0050a0e1
	add      r0, r7, #0xc             ; 0205BFA8 0c0087e2
	add      r0, r0, #0x1000          ; 0205BFAC 010a80e2
	bl       Strlen                   ; 0205BFB0 900affeb
	add      r1, r7, #0xc             ; 0205BFB4 0c1087e2
	add      r1, r1, #0x1000          ; 0205BFB8 011a81e2
	ldr      r2, [sp]                 ; 0205BFBC 00209de5
	add      r0, r1, r0               ; 0205BFC0 000081e0
	cmp      r2, r0                   ; 0205BFC4 000052e1
	ldrne    r1, [pc, #0x138]         ; 0205BFC8 38119f15
	addne    r0, r7, #0x1000          ; 0205BFCC 010a8712
	strne    r1, [r0, #8]             ; 0205BFD0 08108015
	movne    r0, #0xc                 ; 0205BFD4 0c00a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205BFD8 f880bd18
	add      r0, r5, #0xe20           ; 0205BFDC e20e85e2
	add      r1, r0, #0x4000          ; 0205BFE0 011980e2
	add      r0, r7, #0x1000          ; 0205BFE4 010a87e2
	str      r1, [r0, #8]             ; 0205BFE8 081080e5
	cmp      r5, #0x64                ; 0205BFEC 640055e3
	bge      .loc_0205C0F0            ; 0205BFF0 3e0000aa
	ldr      r0, [r4, #4]             ; 0205BFF4 040094e5
	; string "token"
	ldr      r1, [pc, #0x110]         ; 0205BFF8 10119fe5
	add      r0, r0, #0x1000          ; 0205BFFC 010a80e2
	strb     r6, [r0, #0x52]          ; 0205C000 5260c0e5
	ldr      r0, [r4, #4]             ; 0205C004 040094e5
	ldr      r3, [pc, #0x104]         ; 0205C008 04319fe5
	add      r0, r0, #0x1000          ; 0205C00C 010a80e2
	strb     r6, [r0, #0x1f]          ; 0205C010 1f60c0e5
	ldr      r0, [r4, #4]             ; 0205C014 040094e5
	add      r0, r0, #0x1000          ; 0205C018 010a80e2
	strb     r6, [r0, #0x17f]         ; 0205C01C 7f61c0e5
	ldr      r0, [r4, #4]             ; 0205C020 040094e5
	add      r0, r0, #0x1000          ; 0205C024 010a80e2
	strb     r6, [r0, #0x10]          ; 0205C028 1060c0e5
	ldr      r0, [r4, #4]             ; 0205C02C 040094e5
	add      r0, r0, #0x1000          ; 0205C030 010a80e2
	strb     r6, [r0, #0x188]         ; 0205C034 8861c0e5
	ldr      r2, [r4, #4]             ; 0205C038 042094e5
	add      r0, r2, #0x1000          ; 0205C03C 010a82e2
	add      r2, r2, #0x52            ; 0205C040 522082e2
	ldr      r0, [r0, #0x314]         ; 0205C044 140390e5
	add      r2, r2, #0x1000          ; 0205C048 012a82e2
	bl       Sub_0205DE10             ; 0205C04C 6f0700eb
	ldr      r2, [r4, #4]             ; 0205C050 042094e5
	; string "locator"
	ldr      r1, [pc, #0xbc]          ; 0205C054 bc109fe5
	add      r0, r2, #0x1000          ; 0205C058 010a82e2
	add      r2, r2, #0x1f            ; 0205C05C 1f2082e2
	ldr      r0, [r0, #0x314]         ; 0205C060 140390e5
	add      r2, r2, #0x1000          ; 0205C064 012a82e2
	mov      r3, #0x33                ; 0205C068 3330a0e3
	bl       Sub_0205DE10             ; 0205C06C 670700eb
	ldr      r2, [r4, #4]             ; 0205C070 042094e5
	; string "challenge"
	ldr      r1, [pc, #0xa0]          ; 0205C074 a0109fe5
	add      r0, r2, #0x1000          ; 0205C078 010a82e2
	add      r2, r2, #0x7f            ; 0205C07C 7f2082e2
	ldr      r0, [r0, #0x314]         ; 0205C080 140390e5
	add      r2, r2, #0x1100          ; 0205C084 112c82e2
	mov      r3, #9                   ; 0205C088 0930a0e3
	bl       Sub_0205DE10             ; 0205C08C 5f0700eb
	ldr      r2, [r4, #4]             ; 0205C090 042094e5
	; string "datetime"
	ldr      r1, [pc, #0x84]          ; 0205C094 84109fe5
	add      r0, r2, #0x1000          ; 0205C098 010a82e2
	add      r2, r2, #0x10            ; 0205C09C 102082e2
	ldr      r0, [r0, #0x314]         ; 0205C0A0 140390e5
	add      r2, r2, #0x1000          ; 0205C0A4 012a82e2
	mov      r3, #0xf                 ; 0205C0A8 0f30a0e3
	bl       Sub_0205DE10             ; 0205C0AC 570700eb
	ldr      r2, [r4, #4]             ; 0205C0B0 042094e5
	; string "Set-Cookie"
	ldr      r1, [pc, #0x68]          ; 0205C0B4 68109fe5
	add      r0, r2, #0x1000          ; 0205C0B8 010a82e2
	add      r2, r2, #0x188           ; 0205C0BC 622f82e2
	ldr      r0, [r0, #0x314]         ; 0205C0C0 140390e5
	add      r2, r2, #0x1000          ; 0205C0C4 012a82e2
	mov      r3, #0x41                ; 0205C0C8 4130a0e3
	bl       Sub_0205DE5C             ; 0205C0CC 620700eb
	ldr      r0, [r4, #4]             ; 0205C0D0 040094e5
	cmp      r5, #0x28                ; 0205C0D4 280055e3
	add      r0, r0, #0x1000          ; 0205C0D8 010a80e2
	strb     r6, [r0, #0x1b3]         ; 0205C0DC b361c0e5
	movne    r0, #1                   ; 0205C0E0 0100a013
	strne    r0, [r4, #8]             ; 0205C0E4 08008415
	moveq    r0, #2                   ; 0205C0E8 0200a003
	streq    r0, [r4, #8]             ; 0205C0EC 08008405
.loc_0205C0F0:
	mov      r0, #0                   ; 0205C0F0 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0205C0F4 f880bde8
	.word    0x0216716C          ; 0205C0F8
	; ptr to string "Date"
	.word    0x021501BC          ; 0205C0FC
	.word    0x02160034          ; 0205C100
	; ptr to string "httpresult"
	.word    0x021501C4          ; 0205C104
	.word    0x00004E85          ; 0205C108
	; ptr to string "returncd"
	.word    0x021501D0          ; 0205C10C
	; ptr to string "token"
	.word    0x021501DC          ; 0205C110
	.word    0x0000012D          ; 0205C114
	; ptr to string "locator"
	.word    0x021501E4          ; 0205C118
	; ptr to string "challenge"
	.word    0x021501EC          ; 0205C11C
	; ptr to string "datetime"
	.word    0x021501F8          ; 0205C120
	; ptr to string "Set-Cookie"
	.word    0x02150204          ; 0205C124


GamespySub_0205C128::
; References strings: "acctcreate" | "action" | "login"
; arm at 0x0205C128, 0x1B4 bytes
; calls: Strlen, Format_0205D5D0, Sub_0205C60C, WifiNet_0205C8AC, Strlen_020201D4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0205C128 f0402de9
	sub      sp, sp, #0x94            ; 0205C12C 94d04de2
	ldr      r3, [pc, #0x17c]         ; 0205C130 7c319fe5
	mov      r5, r0                   ; 0205C134 0050a0e1
	ldr      r0, [r3, #0x10]          ; 0205C138 100093e5
	ldr      r6, [r3, #0xc]           ; 0205C13C 0c6093e5
	cmp      r0, #0                   ; 0205C140 000050e3
	mov      r7, r1                   ; 0205C144 0170a0e1
	mov      r4, r2                   ; 0205C148 0240a0e1
	cmpeq    r6, #0                   ; 0205C14C 00005603
	bne      .loc_0205C188            ; 0205C150 0c00001a
	; string "acctcreate"
	ldr      r6, [pc, #0x15c]         ; 0205C154 5c619fe5
	mov      r0, r6                   ; 0205C158 0600a0e1
	bl       Strlen                   ; 0205C15C 250affeb
	mov      r3, r0                   ; 0205C160 0030a0e1
	; string "action"
	ldr      r1, [pc, #0x150]         ; 0205C164 50119fe5
	mov      r0, r5                   ; 0205C168 0500a0e1
	mov      r2, r6                   ; 0205C16C 0620a0e1
	bl       Format_0205D5D0          ; 0205C170 160500eb
	cmp      r0, #0                   ; 0205C174 000050e3
	beq      .loc_0205C1E4            ; 0205C178 1900000a
	add      sp, sp, #0x94            ; 0205C17C 94d08de2
	mov      r0, #8                   ; 0205C180 0800a0e3
	pop      {r4, r5, r6, r7, pc}     ; 0205C184 f080bde8
.loc_0205C188:
	; string "login"
	ldr      r6, [pc, #0x130]         ; 0205C188 30619fe5
	mov      r0, r6                   ; 0205C18C 0600a0e1
	bl       Strlen                   ; 0205C190 180affeb
	mov      r3, r0                   ; 0205C194 0030a0e1
	; string "action"
	ldr      r1, [pc, #0x11c]         ; 0205C198 1c119fe5
	mov      r0, r5                   ; 0205C19C 0500a0e1
	mov      r2, r6                   ; 0205C1A0 0620a0e1
	bl       Format_0205D5D0          ; 0205C1A4 090500eb
	cmp      r0, #0                   ; 0205C1A8 000050e3
	addne    sp, sp, #0x94            ; 0205C1AC 94d08d12
	movne    r0, #8                   ; 0205C1B0 0800a013
	popne    {r4, r5, r6, r7, pc}     ; 0205C1B4 f080bd18
	mov      r0, r7                   ; 0205C1B8 0700a0e1
	bl       Strlen                   ; 0205C1BC 0d0affeb
	mov      r3, r0                   ; 0205C1C0 0030a0e1
	; string "gsbrcd"
	ldr      r1, [pc, #0xf8]          ; 0205C1C4 f8109fe5
	mov      r0, r5                   ; 0205C1C8 0500a0e1
	mov      r2, r7                   ; 0205C1CC 0720a0e1
	bl       Format_0205D5D0          ; 0205C1D0 fe0400eb
	cmp      r0, #0                   ; 0205C1D4 000050e3
	addne    sp, sp, #0x94            ; 0205C1D8 94d08d12
	movne    r0, #8                   ; 0205C1DC 0800a013
	popne    {r4, r5, r6, r7, pc}     ; 0205C1E0 f080bd18
.loc_0205C1E4:
	add      r6, sp, #0               ; 0205C1E4 00608de2
	ldr      r1, [pc, #0xd8]          ; 0205C1E8 d8109fe5
	mov      r0, r6                   ; 0205C1EC 0600a0e1
	bl       Sub_0205C60C             ; 0205C1F0 050100eb
	cmp      r0, #0                   ; 0205C1F4 000050e3
	addeq    sp, sp, #0x94            ; 0205C1F8 94d08d02
	moveq    r0, #5                   ; 0205C1FC 0500a003
	popeq    {r4, r5, r6, r7, pc}     ; 0205C200 f080bd08
	ldr      r1, [pc, #0xc0]          ; 0205C204 c0109fe5
	mov      r0, r5                   ; 0205C208 0500a0e1
	ldr      r2, [r1]                 ; 0205C20C 002091e5
	mov      r1, r6                   ; 0205C210 0610a0e1
	bl       WifiNet_0205C8AC         ; 0205C214 a40100eb
	cmp      r0, #0                   ; 0205C218 000050e3
	addeq    sp, sp, #0x94            ; 0205C21C 94d08d02
	moveq    r0, #8                   ; 0205C220 0800a003
	popeq    {r4, r5, r6, r7, pc}     ; 0205C224 f080bd08
	ldr      r0, [pc, #0x84]          ; 0205C228 84009fe5
	ldr      r0, [r0]                 ; 0205C22C 000090e5
	cmp      r0, #1                   ; 0205C230 010050e3
	bne      .loc_0205C268            ; 0205C234 0b00001a
	; ptr 0x02150234
	ldr      r6, [pc, #0x90]          ; 0205C238 90609fe5
	mov      r0, r6                   ; 0205C23C 0600a0e1
	bl       Strlen                   ; 0205C240 ec09ffeb
	mov      r3, r0                   ; 0205C244 0030a0e1
	; string "iswfc"
	ldr      r1, [pc, #0x84]          ; 0205C248 84109fe5
	mov      r0, r5                   ; 0205C24C 0500a0e1
	mov      r2, r6                   ; 0205C250 0620a0e1
	bl       Format_0205D5D0          ; 0205C254 dd0400eb
	cmp      r0, #0                   ; 0205C258 000050e3
	addne    sp, sp, #0x94            ; 0205C25C 94d08d12
	movne    r0, #8                   ; 0205C260 0800a013
	popne    {r4, r5, r6, r7, pc}     ; 0205C264 f080bd18
.loc_0205C268:
	mov      r0, r4                   ; 0205C268 0400a0e1
	bl       Strlen_020201D4          ; 0205C26C d80fffeb
	cmp      r0, #0                   ; 0205C270 000050e3
	beq      .loc_0205C2A8            ; 0205C274 0b00000a
	mov      r0, r4                   ; 0205C278 0400a0e1
	bl       Strlen_020201D4          ; 0205C27C d40fffeb
	mov      r3, r0                   ; 0205C280 0030a0e1
	; string "ingamesn"
	ldr      r1, [pc, #0x4c]          ; 0205C284 4c109fe5
	mov      r0, r5                   ; 0205C288 0500a0e1
	mov      r2, r4                   ; 0205C28C 0420a0e1
	lsl      r3, r3, #1               ; 0205C290 8330a0e1
	bl       Format_0205D5D0          ; 0205C294 cd0400eb
	cmp      r0, #0                   ; 0205C298 000050e3
	addne    sp, sp, #0x94            ; 0205C29C 94d08d12
	movne    r0, #8                   ; 0205C2A0 0800a013
	popne    {r4, r5, r6, r7, pc}     ; 0205C2A4 f080bd18
.loc_0205C2A8:
	mov      r0, #0                   ; 0205C2A8 0000a0e3
	add      sp, sp, #0x94            ; 0205C2AC 94d08de2
	pop      {r4, r5, r6, r7, pc}     ; 0205C2B0 f080bde8
	.word    0x0216716C          ; 0205C2B4
	; ptr to string "acctcreate"
	.word    0x02150210          ; 0205C2B8
	; ptr to string "action"
	.word    0x0215021C          ; 0205C2BC
	; ptr to string "login"
	.word    0x02150224          ; 0205C2C0
	; ptr to string "gsbrcd"
	.word    0x0215022C          ; 0205C2C4
	.word    0x02167178          ; 0205C2C8
	.word    0x02168E58          ; 0205C2CC
	.word    0x02150234          ; 0205C2D0
	; ptr to string "iswfc"
	.word    0x02150238          ; 0205C2D4
	; ptr to string "ingamesn"
	.word    0x02150240          ; 0205C2D8


Sub_0205C2DC::
; General logic (not yet identified)
; arm at 0x0205C2DC, 0x40 bytes
; calls: Sub_02005E8C, Thunk_02005EDC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205C2DC 38402de9
	ldr      r4, [pc, #0x30]          ; 0205C2E0 30409fe5
	mov      r5, r0                   ; 0205C2E4 0050a0e1
	ldr      r0, [r4, #4]             ; 0205C2E8 040094e5
	add      r0, r0, #0x3d8           ; 0205C2EC f60f80e2
	add      r0, r0, #0x1000          ; 0205C2F0 010a80e2
	bl       Sub_02005E8C             ; 0205C2F4 e4a6feeb
	ldr      r0, [r4, #4]             ; 0205C2F8 040094e5
	add      r0, r0, #0x1000          ; 0205C2FC 010a80e2
	str      r5, [r0, #4]             ; 0205C300 045080e5
	ldr      r0, [r4, #4]             ; 0205C304 040094e5
	add      r0, r0, #0x3d8           ; 0205C308 f60f80e2
	add      r0, r0, #0x1000          ; 0205C30C 010a80e2
	bl       Thunk_02005EDC           ; 0205C310 f1a6feeb
	pop      {r3, r4, r5, pc}         ; 0205C314 3880bde8
	.word    0x0216716C          ; 0205C318


Gamespy_0205C31C::
; References strings: "https://nas.test.nintendowifi.net/ac" | "https://nas.dev.nintendowifi.net/ac" | "https://nas.nintendowifi.net/ac"
; Contains a loop
; arm at 0x0205C31C, 0x58 bytes, class: wifi_net
; calls: GamespySub_0205B55C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0205C31C 08402de9
	cmp      r0, #0                   ; 0205C320 000050e3
	beq      .loc_0205C33C            ; 0205C324 0400000a
	cmp      r0, #1                   ; 0205C328 010050e3
	beq      .loc_0205C350            ; 0205C32C 0700000a
	cmp      r0, #2                   ; 0205C330 020050e3
	beq      .loc_0205C348            ; 0205C334 0300000a
	b        .loc_0205C358            ; 0205C338 060000ea
.loc_0205C33C:
	; string "https://nas.test.nintendowifi.net/ac"
	ldr      r0, [pc, #0x24]          ; 0205C33C 24009fe5
.loc_0205C340:
	bl       GamespySub_0205B55C      ; 0205C340 85fcffeb
	b        .loc_0205C360            ; 0205C344 050000ea
.loc_0205C348:
	; string "https://nas.dev.nintendowifi.net/ac"
	ldr      r0, [pc, #0x1c]          ; 0205C348 1c009fe5
	b        .loc_0205C340            ; 0205C34C fbffffea
.loc_0205C350:
	; string "https://nas.nintendowifi.net/ac"
	ldr      r0, [pc, #0x18]          ; 0205C350 18009fe5
	b        .loc_0205C340            ; 0205C354 f9ffffea
.loc_0205C358:
	mov      r0, #0                   ; 0205C358 0000a0e3
	pop      {r3, pc}                 ; 0205C35C 0880bde8
.loc_0205C360:
	mov      r0, #1                   ; 0205C360 0100a0e3
	pop      {r3, pc}                 ; 0205C364 0880bde8
	; ptr to string "https://nas.test.nintendowifi.net/ac"
	.word    0x0215024C          ; 0205C368
	; ptr to string "https://nas.dev.nintendowifi.net/ac"
	.word    0x02150274          ; 0205C36C
	; ptr to string "https://nas.nintendowifi.net/ac"
	.word    0x02150298          ; 0205C370


Sub_0205C374::
; Leaf function (calls nothing)
; arm at 0x0205C374, 0x34 bytes
; called from 2 known site(s)
	.arm
	ldr      r3, [pc, #0x1c]          ; 0205C374 1c309fe5
	mov      r1, #0                   ; 0205C378 0010a0e3
	str      r1, [r3]                 ; 0205C37C 001083e5
	str      r1, [r3, #8]             ; 0205C380 081083e5
	ldr      r0, [pc, #0x10]          ; 0205C384 10009fe5
	ldr      r2, [pc, #0x10]          ; 0205C388 10209fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0205C38C 10c09fe5
	str      r1, [r3, #4]             ; 0205C390 041083e5
	bx       ip                       ; 0205C394 1cff2fe1
	.word    0x0216718C          ; 0205C398
	.word    0x021671F0          ; 0205C39C
	.word    0x00001C50          ; 0205C3A0
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 0205C3A4


Sub_0205C3A8::
; General logic (not yet identified)
; arm at 0x0205C3A8, 0x90 bytes
; calls: Sub_0205C374, MiCpuCopy8, OsGetTick, WifiNet_0205B57C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0205C3A8 f0412de9
	mov      r8, r0                   ; 0205C3AC 0080a0e1
	mov      r7, r1                   ; 0205C3B0 0170a0e1
	mov      r5, r2                   ; 0205C3B4 0250a0e1
	mov      r6, r3                   ; 0205C3B8 0360a0e1
	bl       Sub_0205C374             ; 0205C3BC ecffffeb
	ldr      r4, [pc, #0x60]          ; 0205C3C0 60409fe5
	mov      r0, r8                   ; 0205C3C4 0800a0e1
	mov      r1, r4                   ; 0205C3C8 0410a0e1
	mov      r2, #0x34                ; 0205C3CC 3420a0e3
	bl       MiCpuCopy8               ; 0205C3D0 4aaffeeb
	ldr      r1, [pc, #0x50]          ; 0205C3D4 50109fe5
	mov      r0, r7                   ; 0205C3D8 0700a0e1
	mov      r2, #0xc                 ; 0205C3DC 0c20a0e3
	bl       MiCpuCopy8               ; 0205C3E0 46affeeb
	ldr      r1, [sp, #0x18]          ; 0205C3E4 18109de5
	ldr      r0, [sp, #0x1c]          ; 0205C3E8 1c009de5
	str      r1, [r4, #0x40]          ; 0205C3EC 401084e5
	str      r0, [r4, #0x44]          ; 0205C3F0 440084e5
	bl       OsGetTick                ; 0205C3F4 90a9feeb
	ldr      r2, [pc, #0x30]          ; 0205C3F8 30209fe5
	str      r0, [r2, #0x14]          ; 0205C3FC 140082e5
	str      r1, [r2, #0x18]          ; 0205C400 181082e5
	str      r5, [r2, #0xc]           ; 0205C404 0c5082e5
	ldr      r1, [pc, #0x24]          ; 0205C408 24109fe5
	mov      r0, r4                   ; 0205C40C 0400a0e1
	str      r6, [r2, #0x10]          ; 0205C410 106082e5
	bl       WifiNet_0205B57C         ; 0205C414 58fcffeb
	cmp      r0, #0                   ; 0205C418 000050e3
	moveq    r0, #1                   ; 0205C41C 0100a003
	movne    r0, #0                   ; 0205C420 0000a013
	pop      {r4, r5, r6, r7, r8, pc} ; 0205C424 f081bde8
	.word    0x021671A8          ; 0205C428
	.word    0x021671DC          ; 0205C42C
	.word    0x0216718C          ; 0205C430
	.word    0x021671F0          ; 0205C434


Sub_0205C438::
; General logic (not yet identified)
; arm at 0x0205C438, 0x10 bytes
; calls: Sub_0205B73C, Sub_0205B7D8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0205C438 08402de9
	bl       Sub_0205B73C             ; 0205C43C befcffeb
	bl       Sub_0205B7D8             ; 0205C440 e4fcffeb
	pop      {r3, pc}                 ; 0205C444 0880bde8


Sub_0205C448::
; General logic (not yet identified)
; arm at 0x0205C448, 0xBC bytes
; calls: Sub_0205B870, Sub_0205B8B8, Sub_0205B7D8, Sub_0205C374, WifiNet_0205B57C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0205C448 08402de9
	sub      sp, sp, #0x388           ; 0205C44C e2df4de2
	bl       Sub_0205B870             ; 0205C450 06fdffeb
	cmp      r0, #0x15                ; 0205C454 150050e3
	bne      .loc_0205C4B4            ; 0205C458 1500001a
	add      r0, sp, #0x1c4           ; 0205C45C 710f8de2
	bl       Sub_0205B8B8             ; 0205C460 14fdffeb
	ldr      r1, [sp, #0x1c4]         ; 0205C464 c4119de5
	ldr      r0, [pc, #0x80]          ; 0205C468 80009fe5
	cmp      r1, r0                   ; 0205C46C 000051e1
	bne      .loc_0205C49C            ; 0205C470 0900001a
	bl       Sub_0205B7D8             ; 0205C474 d7fcffeb
	bl       Sub_0205C374             ; 0205C478 bdffffeb
	ldr      r0, [pc, #0x70]          ; 0205C47C 70009fe5
	ldr      r1, [pc, #0x70]          ; 0205C480 70109fe5
	bl       WifiNet_0205B57C         ; 0205C484 3cfcffeb
	cmp      r0, #0                   ; 0205C488 000050e3
	addeq    sp, sp, #0x388           ; 0205C48C e2df8d02
	popeq    {r3, pc}                 ; 0205C490 0880bd08
	ldr      r2, [pc, #0x60]          ; 0205C494 60209fe5
	b        .loc_0205C4D0            ; 0205C498 0c0000ea
.loc_0205C49C:
	ldr      r0, [pc, #0x5c]          ; 0205C49C 5c009fe5
	mov      r1, #1                   ; 0205C4A0 0110a0e3
	str      r1, [r0]                 ; 0205C4A4 001080e5
	str      r1, [r0, #8]             ; 0205C4A8 081080e5
	add      sp, sp, #0x388           ; 0205C4AC e2df8de2
	pop      {r3, pc}                 ; 0205C4B0 0880bde8
.loc_0205C4B4:
	cmp      r0, #0                   ; 0205C4B4 000050e3
	addeq    sp, sp, #0x388           ; 0205C4B8 e2df8d02
	popeq    {r3, pc}                 ; 0205C4BC 0880bd08
	add      r0, sp, #0               ; 0205C4C0 00008de2
	bl       Sub_0205B8B8             ; 0205C4C4 fbfcffeb
	bl       Sub_0205B7D8             ; 0205C4C8 c2fcffeb
	ldr      r2, [sp]                 ; 0205C4CC 00209de5
.loc_0205C4D0:
	ldr      r0, [pc, #0x28]          ; 0205C4D0 28009fe5
	mov      r1, #1                   ; 0205C4D4 0110a0e3
	str      r1, [r0]                 ; 0205C4D8 001080e5
	mov      r1, #0                   ; 0205C4DC 0010a0e3
	str      r1, [r0, #8]             ; 0205C4E0 081080e5
	str      r2, [r0, #4]             ; 0205C4E4 042080e5
	add      sp, sp, #0x388           ; 0205C4E8 e2df8de2
	pop      {r3, pc}                 ; 0205C4EC 0880bde8
	.word    0x00004E22          ; 0205C4F0
	.word    0x021671A8          ; 0205C4F4
	.word    0x021671F0          ; 0205C4F8
	.word    0xFFFFB17C          ; 0205C4FC
	.word    0x0216718C          ; 0205C500


Thunk_0205C504::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205C504, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0205C504 04009fe5
	ldr      r0, [r0]                 ; 0205C508 000090e5
	bx       lr                       ; 0205C50C 1eff2fe1
	.word    0x0216718C          ; 0205C510


Thunk_0205C514::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205C514, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0205C514 04009fe5
	ldr      r0, [r0, #8]             ; 0205C518 080090e5
	bx       lr                       ; 0205C51C 1eff2fe1
	.word    0x0216718C          ; 0205C520


Thunk_0205C524::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205C524, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0205C524 04009fe5
	ldr      r0, [r0, #4]             ; 0205C528 040090e5
	bx       lr                       ; 0205C52C 1eff2fe1
	.word    0x0216718C          ; 0205C530


Sub_0205C534::
; General logic (not yet identified)
; arm at 0x0205C534, 0x54 bytes
; calls: Sub_0205B8B8, Memcpy_0201EADC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0205C534 78402de9
	sub      sp, sp, #0x1c4           ; 0205C538 71df4de2
	mov      r6, r0                   ; 0205C53C 0060a0e1
	add      r0, sp, #0               ; 0205C540 00008de2
	mov      r5, r1                   ; 0205C544 0150a0e1
	bl       Sub_0205B8B8             ; 0205C548 dafcffeb
	ldr      r2, [pc, #0x30]          ; 0205C54C 30209fe5
	add      r1, sp, #0x4a            ; 0205C550 4a108de2
	mov      r0, r6                   ; 0205C554 0600a0e1
	bl       Memcpy_0201EADC          ; 0205C558 5f09ffeb
	add      r1, sp, #0x100           ; 0205C55C 011c8de2
	mov      r4, #0                   ; 0205C560 0040a0e3
	add      r1, r1, #0x77            ; 0205C564 771081e2
	mov      r0, r5                   ; 0205C568 0500a0e1
	mov      r2, #9                   ; 0205C56C 0920a0e3
	strb     r4, [r6, #0x12c]         ; 0205C570 2c41c6e5
	bl       Memcpy_0201EADC          ; 0205C574 5809ffeb
	strb     r4, [r5, #8]             ; 0205C578 0840c5e5
	add      sp, sp, #0x1c4           ; 0205C57C 71df8de2
	pop      {r3, r4, r5, r6, pc}     ; 0205C580 7880bde8
	.word    0x0000012D          ; 0205C584


Thunk_0205C588::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205C588, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0205C588 00c09fe5
	bx       ip                       ; 0205C58C 1cff2fe1
	; func pointer -> Sub_0205B7D8
	.word    0x0205B7D8          ; 0205C590


Sub_0205C594::
; General logic (not yet identified)
; arm at 0x0205C594, 0x30 bytes
; calls: Sub_02060C28
; called from 2 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0205C594 00402de9
	sub      sp, sp, #0x14            ; 0205C598 14d04de2
	add      r0, sp, #0               ; 0205C59C 00008de2
	bl       Sub_02060C28             ; 0205C5A0 a01100eb
	ldr      r0, [sp, #0x10]          ; 0205C5A4 10009de5
	cmp      r0, #0                   ; 0205C5A8 000050e3
	ldrne    r0, [sp]                 ; 0205C5AC 00009d15
	ldrne    r1, [sp, #4]             ; 0205C5B0 04109d15
	ldreq    r0, [sp, #8]             ; 0205C5B4 08009d05
	ldreq    r1, [sp, #0xc]           ; 0205C5B8 0c109d05
	add      sp, sp, #0x14            ; 0205C5BC 14d08de2
	ldm      sp!, {pc}                ; 0205C5C0 0080bde8


Sub_0205C5C4::
; General logic (not yet identified)
; arm at 0x0205C5C4, 0x1C bytes
; calls: Sub_02060C28
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0205C5C4 00402de9
	sub      sp, sp, #0x14            ; 0205C5C8 14d04de2
	add      r0, sp, #0               ; 0205C5CC 00008de2
	bl       Sub_02060C28             ; 0205C5D0 941100eb
	ldr      r0, [sp, #0x10]          ; 0205C5D4 10009de5
	add      sp, sp, #0x14            ; 0205C5D8 14d08de2
	ldm      sp!, {pc}                ; 0205C5DC 0080bde8


Sub_0205C5E0::
; General logic (not yet identified)
; arm at 0x0205C5E0, 0x2C bytes
; calls: Sub_0205F704, Sub_0205C60C
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0205C5E0 30402de9
	sub      sp, sp, #0x14            ; 0205C5E4 14d04de2
	add      r4, sp, #0               ; 0205C5E8 00408de2
	mov      r5, r0                   ; 0205C5EC 0050a0e1
	mov      r0, r4                   ; 0205C5F0 0400a0e1
	bl       Sub_0205F704             ; 0205C5F4 420c00eb
	mov      r0, r5                   ; 0205C5F8 0500a0e1
	mov      r1, r4                   ; 0205C5FC 0410a0e1
	bl       Sub_0205C60C             ; 0205C600 010000eb
	add      sp, sp, #0x14            ; 0205C604 14d08de2
	pop      {r4, r5, pc}             ; 0205C608 3080bde8


Sub_0205C60C::
; References strings: "%013llu" | "%03u" | "%02x"
; Contains a loop
; arm at 0x0205C60C, 0x2A0 bytes
; calls: MiCpuFill8, Sub_02004F8C, CacheMpu_020076A4, MiCpuCopy8, Sub_0200747C, Sub_02004F4C, Sub_02007498, Sub_0200F108 ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0205C60C f0432de9
	sub      sp, sp, #0x8c            ; 0205C610 8cd04de2
	mov      r2, #0                   ; 0205C614 0020a0e3
	mov      r6, r1                   ; 0205C618 0160a0e1
	mov      r1, r2                   ; 0205C61C 0210a0e1
	mov      r2, #0x94                ; 0205C620 9420a0e3
	mov      r5, r0                   ; 0205C624 0050a0e1
	bl       MiCpuFill8               ; 0205C628 56aefeeb
	ldm      r6, {r3, r4}             ; 0205C62C 180096e8
	cmp      r4, #0                   ; 0205C630 000054e3
	cmpeq    r3, #0                   ; 0205C634 00005303
	mov      r1, #0xe                 ; 0205C638 0e10a0e3
	beq      .loc_0205C644            ; 0205C63C 0000000a
	b        .loc_0205C64C            ; 0205C640 010000ea
.loc_0205C644:
	ldr      r3, [r6, #8]             ; 0205C644 083096e5
	ldr      r4, [r6, #0xc]           ; 0205C648 0c4096e5
.loc_0205C64C:
	; string "%013llu"
	ldr      r2, [pc, #0x238]         ; 0205C64C 38229fe5
	mov      r0, r5                   ; 0205C650 0500a0e1
	str      r4, [sp]                 ; 0205C654 00408de5
	bl       Sub_02004F8C             ; 0205C658 4ba2feeb
	ldrh     r3, [r6, #0x10]          ; 0205C65C b031d6e1
	; string "%03u"
	ldr      r2, [pc, #0x228]         ; 0205C660 28229fe5
	add      r0, r5, #0xe             ; 0205C664 0e0085e2
	mov      r1, #7                   ; 0205C668 0710a0e3
	bl       Sub_02004F8C             ; 0205C66C 46a2feeb
	ldr      r0, [pc, #0x21c]         ; 0205C670 1c029fe5
	ldrb     r0, [r0]                 ; 0205C674 0000d0e5
	cmp      r0, #0                   ; 0205C678 000050e3
	bne      .loc_0205C684            ; 0205C67C 0000001a
	bl       CacheMpu_020076A4        ; 0205C680 07acfeeb
.loc_0205C684:
	ldr      r4, [pc, #0x208]         ; 0205C684 08429fe5
	add      r1, r5, #0x15            ; 0205C688 151085e2
	mov      r0, r4                   ; 0205C68C 0400a0e1
	mov      r2, #4                   ; 0205C690 0420a0e3
	bl       MiCpuCopy8               ; 0205C694 99aefeeb
	ldrb     r0, [r4, #4]             ; 0205C698 0400d4e5
	cmp      r0, #0                   ; 0205C69C 000050e3
	bne      .loc_0205C6A8            ; 0205C6A0 0000001a
	bl       CacheMpu_020076A4        ; 0205C6A4 feabfeeb
.loc_0205C6A8:
	ldr      r0, [pc, #0x1e8]         ; 0205C6A8 e8019fe5
	add      r1, r5, #0x1a            ; 0205C6AC 1a1085e2
	mov      r2, #2                   ; 0205C6B0 0220a0e3
	bl       MiCpuCopy8               ; 0205C6B4 91aefeeb
	add      r7, sp, #0x16            ; 0205C6B8 16708de2
	mov      r1, #0x30                ; 0205C6BC 3010a0e3
	mov      r0, r7                   ; 0205C6C0 0700a0e1
	strb     r1, [r5, #0x1d]          ; 0205C6C4 1d10c5e5
	bl       Sub_0200747C             ; 0205C6C8 6babfeeb
	; string "%02x"
	ldr      r4, [pc, #0x1c8]         ; 0205C6CC c8419fe5
	mov      r8, #0                   ; 0205C6D0 0080a0e3
	add      r6, r5, #0x1f            ; 0205C6D4 1f6085e2
.loc_0205C6D8:
	ldrb     r2, [r7, r8]             ; 0205C6D8 0820d7e7
	mov      r1, r4                   ; 0205C6DC 0410a0e1
	add      r0, r6, r8, lsl #1       ; 0205C6E0 880086e0
	bl       Sub_02004F4C             ; 0205C6E4 18a2feeb
	add      r8, r8, #1               ; 0205C6E8 018088e2
	cmp      r8, #6                   ; 0205C6EC 060058e3
	blt      .loc_0205C6D8            ; 0205C6F0 f8ffffba
	add      r0, sp, #0x38            ; 0205C6F4 38008de2
	bl       Sub_02007498             ; 0205C6F8 66abfeeb
	ldrb     r0, [sp, #0x38]          ; 0205C6FC 3800dde5
	; string "%02x"
	ldr      r4, [pc, #0x194]         ; 0205C700 94419fe5
	mov      r1, #3                   ; 0205C704 0310a0e3
	cmp      r0, #8                   ; 0205C708 080050e3
	movhs    r0, #1                   ; 0205C70C 0100a023
	strbhs   r0, [sp, #0x38]          ; 0205C710 3800cd25
	ldrb     r3, [sp, #0x38]          ; 0205C714 3830dde5
	mov      r2, r4                   ; 0205C718 0420a0e1
	add      r0, r5, #0x2c            ; 0205C71C 2c0085e2
	bl       Sub_02004F8C             ; 0205C720 19a2feeb
	add      r0, sp, #0x3c            ; 0205C724 3c008de2
	add      r1, r5, #0x7e            ; 0205C728 7e1085e2
	mov      r2, #0x14                ; 0205C72C 1420a0e3
	bl       MiCpuCopy8               ; 0205C730 72aefeeb
	ldrb     r1, [sp, #0x3b]          ; 0205C734 3b10dde5
	; string "%02x%02x"
	ldr      r2, [pc, #0x160]         ; 0205C738 60219fe5
	add      r0, r5, #0x2f            ; 0205C73C 2f0085e2
	str      r1, [sp]                 ; 0205C740 00108de5
	ldrb     r3, [sp, #0x3a]          ; 0205C744 3a30dde5
	mov      r1, #5                   ; 0205C748 0510a0e3
	bl       Sub_02004F8C             ; 0205C74C 0ea2feeb
	add      r0, sp, #0x28            ; 0205C750 28008de2
	add      r1, sp, #0x1c            ; 0205C754 1c108de2
	bl       Sub_0200F108             ; 0205C758 6acafeeb
	cmp      r0, #0                   ; 0205C75C 000050e3
	addne    sp, sp, #0x8c            ; 0205C760 8cd08d12
	movne    r0, #0                   ; 0205C764 0000a013
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0205C768 f083bd18
	ldr      r0, [sp, #0x2c]          ; 0205C76C 2c009de5
	; string "%02d%02d%02d%02d%02d%02d"
	ldr      r2, [pc, #0x12c]         ; 0205C770 2c219fe5
	str      r0, [sp]                 ; 0205C774 00008de5
	ldr      r1, [sp, #0x30]          ; 0205C778 30109de5
	add      r0, r5, #0x34            ; 0205C77C 340085e2
	str      r1, [sp, #4]             ; 0205C780 04108de5
	ldr      r3, [sp, #0x1c]          ; 0205C784 1c309de5
	mov      r1, #0xd                 ; 0205C788 0d10a0e3
	str      r3, [sp, #8]             ; 0205C78C 08308de5
	ldr      r3, [sp, #0x20]          ; 0205C790 20309de5
	str      r3, [sp, #0xc]           ; 0205C794 0c308de5
	ldr      r3, [sp, #0x24]          ; 0205C798 24309de5
	str      r3, [sp, #0x10]          ; 0205C79C 10308de5
	ldr      r3, [sp, #0x28]          ; 0205C7A0 28309de5
	bl       Sub_02004F8C             ; 0205C7A4 f8a1feeb
	bl       OsDisableIrq             ; 0205C7A8 d1aafeeb
	mov      r7, r0                   ; 0205C7AC 0070a0e1
	bl       Sub_0204F0E0             ; 0205C7B0 4acaffeb
	mov      r8, r0                   ; 0205C7B4 0080a0e1
	mov      r1, #6                   ; 0205C7B8 0610a0e3
	bl       DcacheInvalidateRange    ; 0205C7BC 56a6feeb
	cmp      r8, #0                   ; 0205C7C0 000058e3
	bne      .loc_0205C7DC            ; 0205C7C4 0400001a
	mov      r0, r7                   ; 0205C7C8 0700a0e1
	bl       OsRestoreIrq             ; 0205C7CC cdaafeeb
	add      sp, sp, #0x8c            ; 0205C7D0 8cd08de2
	mov      r0, #0                   ; 0205C7D4 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0205C7D8 f083bde8
.loc_0205C7DC:
	mov      sb, #0                   ; 0205C7DC 0090a0e3
	add      r6, r5, #0x41            ; 0205C7E0 416085e2
.loc_0205C7E4:
	ldrb     r2, [r8, sb]             ; 0205C7E4 0920d8e7
	mov      r1, r4                   ; 0205C7E8 0410a0e1
	add      r0, r6, sb, lsl #1       ; 0205C7EC 890086e0
	bl       Sub_02004F4C             ; 0205C7F0 d5a1feeb
	add      sb, sb, #1               ; 0205C7F4 019089e2
	cmp      sb, #6                   ; 0205C7F8 060059e3
	blt      .loc_0205C7E4            ; 0205C7FC f8ffffba
	bl       Sub_020579FC             ; 0205C800 7decffeb
	mov      r3, r0                   ; 0205C804 0030a0e1
	cmp      r3, #0xff                ; 0205C808 ff0053e3
	beq      .loc_0205C818            ; 0205C80C 0100000a
	cmp      r3, #0x63                ; 0205C810 630053e3
	bls      .loc_0205C81C            ; 0205C814 0000009a
.loc_0205C818:
	mov      r3, #0x63                ; 0205C818 6330a0e3
.loc_0205C81C:
	; string "%02d:0000000-00"
	ldr      r2, [pc, #0x84]          ; 0205C81C 84209fe5
	add      r0, r5, #0x6f            ; 0205C820 6f0085e2
	mov      r1, #0xe                 ; 0205C824 0e10a0e3
	bl       Sub_02004F8C             ; 0205C828 d7a1feeb
	add      r0, sp, #0x14            ; 0205C82C 14008de2
	bl       Sub_0204F124             ; 0205C830 3bcaffeb
	mov      r4, #0x20                ; 0205C834 2040a0e3
	mov      r6, r0                   ; 0205C838 0060a0e1
	mov      r1, r4                   ; 0205C83C 0410a0e1
	bl       DcacheInvalidateRange    ; 0205C840 35a6feeb
	cmp      r6, #0                   ; 0205C844 000056e3
	bne      .loc_0205C860            ; 0205C848 0400001a
	mov      r0, r7                   ; 0205C84C 0700a0e1
	bl       OsRestoreIrq             ; 0205C850 acaafeeb
	add      sp, sp, #0x8c            ; 0205C854 8cd08de2
	mov      r0, #0                   ; 0205C858 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0205C85C f083bde8
.loc_0205C860:
	mov      r0, r6                   ; 0205C860 0600a0e1
	mov      r2, r4                   ; 0205C864 0420a0e1
	add      r1, r5, #0x4e            ; 0205C868 4e1085e2
	bl       MiCpuCopy8               ; 0205C86C 23aefeeb
	add      r0, r5, #0x72            ; 0205C870 720085e2
	bl       Sub_02057A2C             ; 0205C874 6cecffeb
	mov      r0, r7                   ; 0205C878 0700a0e1
	bl       OsRestoreIrq             ; 0205C87C a1aafeeb
	mov      r0, #1                   ; 0205C880 0100a0e3
	add      sp, sp, #0x8c            ; 0205C884 8cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0205C888 f083bde8
	; ptr to string "%013llu"
	.word    0x021502B8          ; 0205C88C
	; ptr to string "%03u"
	.word    0x021502C0          ; 0205C890
	.word    0x02FFFE0C          ; 0205C894
	.word    0x02FFFE10          ; 0205C898
	; ptr to string "%02x"
	.word    0x021502C8          ; 0205C89C
	; ptr to string "%02x%02x"
	.word    0x021502D0          ; 0205C8A0
	; ptr to string "%02d%02d%02d%02d%02d%02d"
	.word    0x021502DC          ; 0205C8A4
	; ptr to string "%02d:0000000-00"
	.word    0x021502F8          ; 0205C8A8

